/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "TC9Sidecar.h"
#include "WorldSocket.h"
#include "AccountMgr.h"
#include "Config.h"
#include "CryptoHash.h"
#include "CryptoRandom.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "HwidTrailer.h"
#include "IPLocation.h"
#include "IpAddress.h"
#include "Opcodes.h"
#include "PacketLog.h"
#include "Random.h"
#include "Realm.h"
#include "ScriptMgr.h"
#include "World.h"
#include "WorldSession.h"
#include "WorldSessionMgr.h"
#include "RBAC.h"
#include "zlib.h"
#include <algorithm>
#include <memory>
#include <optional>
#include <set>

#include "ServerPktHeader.h"

using boost::asio::ip::tcp;

namespace
{
    constexpr std::size_t MIN_SERVER_PACKET_HEADER_SIZE = 4;

    // zlib allocates about 260 KB per stream, so it is kept between packets
    class DeflateStream
    {
    public:
        DeflateStream() = default;
        ~DeflateStream() { Discard(); }

        // zlib keeps a pointer back to the z_stream
        DeflateStream(DeflateStream const&) = delete;
        DeflateStream& operator=(DeflateStream const&) = delete;

        // Makes the stream ready for a new packet
        int Prepare(int level)
        {
            if (_level == level)
                return deflateReset(&Stream);

            Discard();

            int z_res = deflateInit(&Stream, level);
            if (z_res == Z_OK)
                _level = level;

            return z_res;
        }

        void Discard()
        {
            if (!_level)
                return;

            deflateEnd(&Stream);
            _level.reset();
        }

        z_stream Stream{};

    private:
        std::optional<int> _level; // set while Stream is initialized
    };
}

void compressBuff(void* dst, uint32* dst_size, void* src, int src_size)
{
    thread_local DeflateStream stream;
    z_stream& c_stream = stream.Stream;

    // default Z_BEST_SPEED (1)
    int z_res = stream.Prepare(sWorld->getIntConfig(CONFIG_COMPRESSION));
    if (z_res != Z_OK)
    {
        LOG_ERROR("entities.object", "Can't compress update packet (zlib: deflateInit/deflateReset) Error code: {} ({})", z_res, zError(z_res));
        stream.Discard();
        *dst_size = 0;
        return;
    }

    c_stream.next_out = (Bytef*)dst;
    c_stream.avail_out = *dst_size;
    c_stream.next_in = (Bytef*)src;
    c_stream.avail_in = (uInt)src_size;

    z_res = deflate(&c_stream, Z_NO_FLUSH);
    if (z_res != Z_OK)
    {
        LOG_ERROR("entities.object", "Can't compress update packet (zlib: deflate) Error code: {} ({})", z_res, zError(z_res));
        stream.Discard();
        *dst_size = 0;
        return;
    }

    if (c_stream.avail_in != 0)
    {
        LOG_ERROR("entities.object", "Can't compress update packet (zlib: deflate not greedy)");
        stream.Discard();
        *dst_size = 0;
        return;
    }

    z_res = deflate(&c_stream, Z_FINISH);
    if (z_res != Z_STREAM_END)
    {
        LOG_ERROR("entities.object", "Can't compress update packet (zlib: deflate should report Z_STREAM_END instead {} ({})", z_res, zError(z_res));
        stream.Discard();
        *dst_size = 0;
        return;
    }

    *dst_size = c_stream.total_out;
}

void EncryptableAndCompressiblePacket::CompressIfNeeded()
{
    if (!NeedsCompression())
        return;

    uint32 pSize = size();

    uint32 destsize = compressBound(pSize);
    ByteBuffer buf(destsize + sizeof(uint32));
    buf.resize(destsize + sizeof(uint32));

    buf.put<uint32>(0, pSize);
    compressBuff(const_cast<uint8*>(buf.contents()) + sizeof(uint32), &destsize, (void*)contents(), pSize);
    if (destsize == 0)
        return;

    buf.resize(destsize + sizeof(uint32));

    ByteBuffer::operator=(std::move(buf));
    SetOpcode(SMSG_COMPRESSED_UPDATE_OBJECT);
}

WorldSocket::WorldSocket(IoContextTcpSocket&& socket)
    : Socket(std::move(socket)), _OverSpeedPings(0), _worldSession(nullptr), _authed(false), _sendBufferSize(4096),
      _maxRecvQueuePackets(DEFAULT_MAX_RECV_QUEUE_PACKETS), _maxRecvQueueBytes(DEFAULT_MAX_RECV_QUEUE_BYTES),
      _maxSendQueueBytes(DEFAULT_MAX_SEND_QUEUE_BYTES), _loggingPackets(false), _loggedFirstClientHeader(false)
{
    Acore::Crypto::GetRandomBytes(_authSeed);
    _headerBuffer.Resize(sizeof(ClientPktHeader));

    bool const allowAscensionClient = GetRemoteIpAddress().is_loopback() ||
        sConfigMgr->GetOption<bool>("CoA.AllowRemoteClients", false, false);
    _ascensionCompatEnabled = allowAscensionClient &&
        sConfigMgr->GetOption<bool>("CoA.Enable", false, false);

    // Extensions.dll changes the Ascension client's ping period to five seconds.
    // Allow one second of jitter while retaining the ordinary overspeed strike limit.
    if (_ascensionCompatEnabled)
    {
        _minimumPingInterval = std::chrono::seconds(4);
        _firstAscensionExtensionOpcode = sConfigMgr->GetOption<uint32>("CoA.FirstExtensionOpcode", 0x051F);
        _lastAscensionExtensionOpcode = sConfigMgr->GetOption<uint32>("CoA.LastExtensionOpcode", 0x09D3);
    }
}

WorldSocket::~WorldSocket() = default;

void WorldSocket::Start()
{
    std::string ip_address = GetRemoteIpAddress().to_string();

    LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_IP_INFO);
    stmt->SetData(0, ip_address);

    _queryProcessor.AddCallback(LoginDatabase.AsyncQuery(stmt).WithPreparedCallback(std::bind(&WorldSocket::CheckIpCallback, this, std::placeholders::_1)));
}

void WorldSocket::CheckIpCallback(PreparedQueryResult result)
{
    if (result)
    {
        bool banned = false;
        do
        {
            Field* fields = result->Fetch();
            if (fields[0].Get<uint64>() != 0)
                banned = true;

        } while (result->NextRow());

        if (banned)
        {
            SendAuthResponseError(AUTH_REJECT);
            LOG_ERROR("network", "WorldSocket::CheckIpCallback: Sent Auth Response (IP {} banned).", GetRemoteIpAddress().to_string());
            DelayedCloseSocket();
            return;
        }
    }

    AsyncRead();
    HandleSendAuthSession();
}

bool WorldSocket::Update()
{
    if (IsClosed())
        return false;

    EncryptableAndCompressiblePacket* queued;
    if (_bufferQueue.Dequeue(queued))
    {
        // Allocate buffer only when it's needed but not on every Update() call.
        MessageBuffer buffer(_sendBufferSize);
        std::size_t currentPacketSize;
        do
        {
            _bufferQueueBytes.fetch_sub(queued->size() + MIN_SERVER_PACKET_HEADER_SIZE, std::memory_order_relaxed);
            queued->CompressIfNeeded();
            ServerPktHeader header(queued->size() + 2, queued->GetOpcode());
            if (queued->NeedsEncryption())
                _authCrypt.EncryptSend(header.header, header.getHeaderLength());

            currentPacketSize = queued->size() + header.getHeaderLength();

            if (buffer.GetRemainingSpace() < currentPacketSize && buffer.GetActiveSize() > 0)
            {
                QueuePacket(std::move(buffer));
                if (IsClosed())
                {
                    delete queued;
                    return false;
                }

                buffer.Resize(_sendBufferSize);
            }

            if (buffer.GetRemainingSpace() >= currentPacketSize)
            {
                buffer.Write(header.header, header.getHeaderLength());
                if (!queued->empty())
                    buffer.Write(queued->contents(), queued->size());
            }
            else    // Single packet larger than current buffer size
            {
                // Resize buffer to fit current packet
                buffer.Resize(currentPacketSize);

                // Grow future buffers to current packet size if still below limit
                if (currentPacketSize <= 65536)
                    _sendBufferSize = currentPacketSize;

                buffer.Write(header.header, header.getHeaderLength());
                if (!queued->empty())
                    buffer.Write(queued->contents(), queued->size());
            }

            delete queued;
        } while (_bufferQueue.Dequeue(queued));

        if (buffer.GetActiveSize() > 0)
        {
            QueuePacket(std::move(buffer));
            if (IsClosed())
                return false;
        }
    }

    if (!BaseSocket::Update())
        return false;

    _queryProcessor.ProcessReadyCallbacks();

    return true;
}

void WorldSocket::HandleSendAuthSession()
{
    WorldPacket packet(SMSG_AUTH_CHALLENGE, 40);
    packet << uint32(1);                                    // 1...31
    packet.append(_authSeed);

    packet.append(Acore::Crypto::GetRandomBytes<32>());               // new encryption seeds

    SendPacketAndLogOpcode(packet);
}

/// WoW-Server-Relay support: replaces the relay's address with the player's real
/// one before CMSG_AUTH_SESSION is parsed, so ban checks, last_ip, logs and the
/// in game display all use the real address.
bool WorldSocket::HandleRelayPacket(WorldPacket& recvPacket)
{
    if (_authed)
        return false;

    std::string secret;
    std::string ipAddress;
    recvPacket >> secret;
    recvPacket >> ipAddress;

    if (secret.empty() || secret.size() > 64 || ipAddress.empty() || ipAddress.size() > 46)
        return false;

    // An empty secret (the shipped default) keeps relay support disabled.
    std::string const expectedSecret = sConfigMgr->GetOption<std::string>("RelayServerSecret", "");
    if (expectedSecret.empty() || expectedSecret == "secret" || secret != expectedSecret)
    {
        LOG_ERROR("network", "WorldSocket::HandleRelayPacket: client {} sent an invalid relay secret", GetRemoteIpAddress().to_string());
        return false;
    }

    boost::system::error_code error;
    boost::asio::ip::address const realAddress = Acore::Net::make_address(ipAddress, error);
    if (error || realAddress.is_unspecified())
    {
        LOG_ERROR("network", "WorldSocket::HandleRelayPacket: invalid relayed address '{}'", ipAddress);
        return false;
    }

    std::string const relayAddress = GetRemoteIpAddress().to_string();
    SetRemoteIpAddress(realAddress);

    LOG_INFO("network", "WorldSocket::HandleRelayPacket: relay host {} announced player address {}", relayAddress, realAddress.to_string());

    // The check in Start() only saw the relay address, check the real one as well.
    LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_IP_INFO);
    stmt->SetData(0, realAddress.to_string());

    _queryProcessor.AddCallback(LoginDatabase.AsyncQuery(stmt).WithPreparedCallback(std::bind(&WorldSocket::CheckIpCallbackRelay, this, std::placeholders::_1)));
    return true;
}

void WorldSocket::CheckIpCallbackRelay(PreparedQueryResult result)
{
    if (result)
    {
        bool banned = false;
        do
        {
            Field* fields = result->Fetch();
            if (fields[0].Get<uint64>() != 0)
                banned = true;

        } while (result->NextRow());

        if (banned)
        {
            SendAuthResponseError(AUTH_REJECT);
            LOG_ERROR("network", "WorldSocket::CheckIpCallbackRelay: Sent Auth Response (IP {} banned).", GetRemoteIpAddress().to_string());
            DelayedCloseSocket();
            return;
        }
    }

    AsyncRead();
}

void WorldSocket::OnClose()
{
    {
        std::lock_guard<std::mutex> sessionGuard(_worldSessionLock);
        _worldSession = nullptr;
    }

    ResetPingSpeedCounters();
}

SocketReadCallbackResult WorldSocket::ReadHandler()
{
    if (!IsOpen())
        return SocketReadCallbackResult::Stop;

    MessageBuffer& packet = GetReadBuffer();
    while (packet.GetActiveSize() > 0)
    {
        if (_headerBuffer.GetRemainingSpace() > 0)
        {
            // need to receive the header
            std::size_t readHeaderSize = std::min(packet.GetActiveSize(), _headerBuffer.GetRemainingSpace());
            _headerBuffer.Write(packet.GetReadPointer(), readHeaderSize);
            packet.ReadCompleted(readHeaderSize);

            if (_headerBuffer.GetRemainingSpace() > 0)
            {
                // Couldn't receive the whole header this time.
                ASSERT(packet.GetActiveSize() == 0);
                break;
            }

            // We just received nice new header
            if (!ReadHeaderHandler())
            {
                CloseSocket();
                return SocketReadCallbackResult::Stop;
            }
        }

        // We have full read header, now check the data payload
        if (_packetBuffer.GetRemainingSpace() > 0)
        {
            // need more data in the payload
            std::size_t readDataSize = std::min(packet.GetActiveSize(), _packetBuffer.GetRemainingSpace());
            _packetBuffer.Write(packet.GetReadPointer(), readDataSize);
            packet.ReadCompleted(readDataSize);

            if (_packetBuffer.GetRemainingSpace() > 0)
            {
                // Couldn't receive the whole data this time.
                ASSERT(packet.GetActiveSize() == 0);
                break;
            }
        }

        // just received fresh new payload
        ReadDataHandlerResult result = ReadDataHandler();
        _headerBuffer.Reset();

        if (result != ReadDataHandlerResult::Ok)
        {
            if (result != ReadDataHandlerResult::WaitingForQuery)
            {
                CloseSocket();
            }

            return SocketReadCallbackResult::Stop;
        }
    }

    return SocketReadCallbackResult::KeepReading;
}

bool WorldSocket::ReadHeaderHandler()
{
    ASSERT(_headerBuffer.GetActiveSize() == sizeof(ClientPktHeader));

    bool const cryptInitialized = _authCrypt.IsInitialized();
    std::string const rawHeader = Acore::Impl::ByteArrayToHexStr(
        _headerBuffer.GetReadPointer(), sizeof(ClientPktHeader));

    if (cryptInitialized)
    {
        _authCrypt.DecryptRecv(_headerBuffer.GetReadPointer(), sizeof(ClientPktHeader));
    }

    ClientPktHeader* header = reinterpret_cast<ClientPktHeader*>(_headerBuffer.GetReadPointer());
    EndianConvertReverse(header->size);
    EndianConvert(header->cmd);

    if (!_loggedFirstClientHeader && GetRemoteIpAddress().is_loopback())
    {
        _loggedFirstClientHeader = true;
        LOG_INFO("coa",
            "First loopback world header: raw={}, cryptInitialized={}, decodedSize={}, decodedOpcode=0x{:04X}",
            rawHeader, cryptInitialized, header->size, header->cmd);
    }

    bool const isAscensionExtension = _ascensionCompatEnabled &&
        header->cmd >= _firstAscensionExtensionOpcode && header->cmd <= _lastAscensionExtensionOpcode;

    if (!header->IsValidSize() || (!header->IsValidOpcode() && !isAscensionExtension))
    {
        LOG_ERROR("network",
            "WorldSocket::ReadHeaderHandler(): client {} sent malformed packet "
            "(raw: {}, cryptInitialized: {}, size: {}, cmd: {})",
            GetRemoteIpAddress().to_string(), rawHeader, cryptInitialized, header->size, header->cmd);

        return false;
    }

    header->size -= sizeof(header->cmd);
    _packetBuffer.Resize(header->size);

    return true;
}

struct ClientAuthSession
{
    uint32 BattlegroupID = 0;
    uint32 LoginServerType = 0;
    uint32 RealmID = 0;
    uint32 Build = 0;
    std::array<uint8, 4> LocalChallenge = {};
    uint32 LoginServerID = 0;
    uint32 RegionID = 0;
    uint64 DosResponse = 0;
    Acore::Crypto::SHA1::Digest Digest = {};
    std::string Account;
    ByteBuffer AddonInfo;
};

struct AccountInfo
{
    uint32 Id;
    ::SessionKey SessionKey;
    std::string LastIP;
    bool IsLockedToIP;
    std::string LockCountry;
    uint8 Expansion;
    uint32 Flags;
    int64 MuteTime;
    LocaleConstant Locale;
    uint32 Recruiter;
    std::string OS;
    bool IsRectuiter;
    AccountTypes Security;
    bool IsBanned;
    uint32 TotalTime;
    std::vector<uint8> HwidSessionHashes;

    explicit AccountInfo(Field* fields)
    {
        //           0             1          2         3               4            5        6          7         8            9    10           11          12
        // SELECT a.id, a.sessionkey, a.last_ip, a.locked, a.lock_country, a.expansion, a.Flags a.mutetime, a.locale, a.recruiter, a.os, a.totaltime, aa.gmLevel,
        //                                                           13    14    15
        // ab.unbandate > UNIX_TIMESTAMP() OR ab.unbandate = ab.bandate, r.id, ahs.hashes
        // FROM account a
        // LEFT JOIN account_access aa ON a.id = aa.AccountID AND aa.RealmID IN (-1, ?)
        // LEFT JOIN account_banned ab ON a.id = ab.id
        // LEFT JOIN account r ON a.id = r.recruiter
        // LEFT JOIN account_hwid_session ahs ON a.id = ahs.account_id
        // WHERE a.username = ? ORDER BY aa.RealmID DESC LIMIT 1
        Id = fields[0].Get<uint32>();
        SessionKey = fields[1].Get<Binary, SESSION_KEY_LENGTH>();
        LastIP = fields[2].Get<std::string>();
        IsLockedToIP = fields[3].Get<bool>();
        LockCountry = fields[4].Get<std::string>();
        Expansion = fields[5].Get<uint8>();
        Flags = fields[6].Get<uint32>();
        MuteTime = fields[7].Get<int64>();
        Locale = LocaleConstant(fields[8].Get<uint8>());
        Recruiter = fields[9].Get<uint32>();
        OS = fields[10].Get<std::string>();
        TotalTime = fields[11].Get<uint32>();
        Security = AccountTypes(fields[12].Get<uint8>());
        IsBanned = fields[13].Get<uint64>() != 0;
        IsRectuiter = fields[14].Get<uint32>() != 0;
        if (!fields[15].IsNull())
            HwidSessionHashes = fields[15].Get<Binary>();

        uint32 world_expansion = sWorld->getIntConfig(CONFIG_EXPANSION);
        if (Expansion > world_expansion)
            Expansion = world_expansion;

        if (Locale >= TOTAL_LOCALES)
            Locale = LOCALE_enUS;
    }
};

WorldSocket::ReadDataHandlerResult WorldSocket::ReadDataHandler()
{
    ClientPktHeader* header = reinterpret_cast<ClientPktHeader*>(_headerBuffer.GetReadPointer());
    OpcodeClient opcode = static_cast<OpcodeClient>(header->cmd);

    WorldPacket packet(opcode, std::move(_packetBuffer));
    WorldPacket* packetToQueue;

    // WoW-Server-Relay: the relay announces the player's real address as the very
    // first packet, so it is handled before authentication and before the packet
    // log (which only knows real opcodes).
    if (header->cmd == RELAY_SERVER_CMD_WORLD)
    {
        try
        {
            if (!HandleRelayPacket(packet))
                return ReadDataHandlerResult::Error;

            return ReadDataHandlerResult::WaitingForQuery;
        }
        catch (ByteBufferException const&)
        {
            LOG_ERROR("network", "WorldSocket::ReadDataHandler(): client {} sent a malformed relay packet", GetRemoteIpAddress().to_string());
        }

        return ReadDataHandlerResult::Error;
    }

    if (sPacketLog->CanLogPacket() && IsLoggingPackets())
        sPacketLog->LogPacket(packet, CLIENT_TO_SERVER, GetRemoteIpAddress(), GetRemotePort());

    std::unique_lock<std::mutex> sessionGuard(_worldSessionLock, std::defer_lock);

    switch (opcode)
    {
        case CMSG_PING:
        {
            LogOpcodeText(opcode, sessionGuard);
            try
            {
                return HandlePing(packet) ? ReadDataHandlerResult::Ok : ReadDataHandlerResult::Error;
            }
            catch (ByteBufferException const&)
            {
            }
            LOG_ERROR("network", "WorldSocket::ReadDataHandler(): client {} sent malformed CMSG_PING", GetRemoteIpAddress().to_string());
            return ReadDataHandlerResult::Error;
        }
        case CMSG_AUTH_SESSION:
        {
            LogOpcodeText(opcode, sessionGuard);
            if (_authed)
            {
                // locking just to safely log offending user is probably overkill but we are disconnecting him anyway
                if (sessionGuard.try_lock())
                    LOG_ERROR("network", "WorldSocket::ProcessIncoming: received duplicate CMSG_AUTH_SESSION from {}", _worldSession->GetPlayerInfo());
                return ReadDataHandlerResult::Error;
            }

            try
            {
                HandleAuthSession(packet);
                return ReadDataHandlerResult::WaitingForQuery;
            }
            catch (ByteBufferException const&) { }

            LOG_ERROR("network", "WorldSocket::ReadDataHandler(): client {} sent malformed CMSG_AUTH_SESSION", GetRemoteIpAddress().to_string());
            return ReadDataHandlerResult::Error;
        }
        case CMSG_KEEP_ALIVE: /// @todo: handle this packet in the same way of CMSG_TIME_SYNC_RESP
            sessionGuard.lock();
            LogOpcodeText(opcode, sessionGuard);
            if (_worldSession)
            {
                _worldSession->ResetTimeOutTime(true);
                return ReadDataHandlerResult::Ok;
            }
            LOG_ERROR("network", "WorldSocket::ReadDataHandler: client {} sent CMSG_KEEP_ALIVE without being authenticated", GetRemoteIpAddress().to_string());
            return ReadDataHandlerResult::Error;
        case CMSG_TIME_SYNC_RESP:
            packetToQueue = new WorldPacket(std::move(packet), GameTime::Now());
            break;
        default:
            packetToQueue = new WorldPacket(std::move(packet));
            break;
    }

    sessionGuard.lock();

    LogOpcodeText(opcode, sessionGuard);

    if (!_worldSession)
    {
        LOG_ERROR("network.opcode", "ProcessIncoming: Client not authed opcode = {}", uint32(opcode));
        delete packetToQueue;
        return ReadDataHandlerResult::Error;
    }

    if (!sScriptMgr->CanPacketReceiveEarly(_worldSession, *packetToQueue))
    {
        delete packetToQueue;
        return ReadDataHandlerResult::Ok;
    }

    if (uint32(opcode) >= NUM_OPCODE_HANDLERS)
    {
        LOG_ERROR("network.opcode", "Opcode outside handler table {} sent by {}",
            GetOpcodeNameForLogging(opcode), _worldSession->GetPlayerInfo());
        delete packetToQueue;
        return ReadDataHandlerResult::Error;
    }

    OpcodeHandler const* handler = opcodeTable[opcode];
    if (!handler)
    {
        LOG_ERROR("network.opcode", "No defined handler for opcode {} sent by {}", GetOpcodeNameForLogging(static_cast<OpcodeClient>(packetToQueue->GetOpcode())), _worldSession->GetPlayerInfo());
        delete packetToQueue;
        return ReadDataHandlerResult::Error;
    }

    if (_worldSession->IsRecvQueueExceeded(_maxRecvQueuePackets, _maxRecvQueueBytes, packetToQueue->size()))
    {
        LOG_ERROR("network",
            "WorldSocket::ReadDataHandler: closing connection {} ({}) because receive queue exceeded limit "
            "(packets: {}/{}, bytes: {}+{}/{})",
            GetRemoteIpAddress().to_string(), _worldSession->GetPlayerInfo(),
            _worldSession->GetRecvQueueCount(), _maxRecvQueuePackets,
            _worldSession->GetRecvQueueBytes(), packetToQueue->size(), _maxRecvQueueBytes);
        delete packetToQueue;
        return ReadDataHandlerResult::Error;
    }

    // Our Idle timer will reset on any non PING opcodes on login screen, allowing us to catch people idling.
    if (packetToQueue->GetOpcode() != CMSG_WARDEN_DATA)
    {
        _worldSession->ResetTimeOutTime(false);
    }

    // Copy the packet to the heap before enqueuing
    _worldSession->QueuePacket(packetToQueue);

    return ReadDataHandlerResult::Ok;
}

void WorldSocket::LogOpcodeText(OpcodeClient opcode, std::unique_lock<std::mutex> const& guard) const
{
    if (!guard)
    {
        LOG_TRACE("network.opcode", "C->S: {} {}", GetRemoteIpAddress().to_string(), GetOpcodeNameForLogging(opcode));
    }
    else
    {
        LOG_TRACE("network.opcode", "C->S: {} {}", (_worldSession ? _worldSession->GetPlayerInfo() : GetRemoteIpAddress().to_string()),
            GetOpcodeNameForLogging(opcode));
    }
}

void WorldSocket::SendPacketAndLogOpcode(WorldPacket const& packet)
{
    LOG_TRACE("network.opcode", "S->C: {} {}", GetRemoteIpAddress().to_string(), GetOpcodeNameForLogging(static_cast<OpcodeServer>(packet.GetOpcode())));
    SendPacket(packet);
}

void WorldSocket::SendPacket(WorldPacket const& packet)
{
    if (!IsOpen())
        return;

    // Increment before enqueueing so Update() never subtracts before the packet is accounted for.
    std::size_t const packetBytes = packet.size() + MIN_SERVER_PACKET_HEADER_SIZE;
    if (_maxSendQueueBytes > 0)
    {
        std::size_t const prevBufferBytes = _bufferQueueBytes.fetch_add(packetBytes, std::memory_order_relaxed);
        std::size_t const writeQueueBytes = GetWriteQueueBytes();
        if (prevBufferBytes > _maxSendQueueBytes || writeQueueBytes > _maxSendQueueBytes - prevBufferBytes ||
            packetBytes > _maxSendQueueBytes - prevBufferBytes - writeQueueBytes)
        {
            _bufferQueueBytes.fetch_sub(packetBytes, std::memory_order_relaxed);
            if (!_sendQueueLimitLogged.exchange(true, std::memory_order_relaxed))
                LOG_ERROR("network",
                    "WorldSocket::SendPacket: closing connection {} because send queue exceeded limit "
                    "({} + {} + {} > {} bytes)",
                    GetRemoteIpAddress().to_string(), prevBufferBytes, writeQueueBytes, packetBytes,
                    _maxSendQueueBytes);

            CloseSocket();
            return;
        }
    }
    else
        _bufferQueueBytes.fetch_add(packetBytes, std::memory_order_relaxed);

    if (sPacketLog->CanLogPacket() && IsLoggingPackets())
        sPacketLog->LogPacket(packet, SERVER_TO_CLIENT, GetRemoteIpAddress(), GetRemotePort());

    _bufferQueue.Enqueue(new EncryptableAndCompressiblePacket(packet, _authCrypt.IsInitialized()));
}

void WorldSocket::SendPackets(WorldPacket const* const* packets, std::size_t count)
{
    if (!IsOpen() || !count)
        return;

    std::size_t totalBytes = 0;
    for (std::size_t i = 0; i < count; ++i)
        totalBytes += packets[i]->size() + MIN_SERVER_PACKET_HEADER_SIZE;

    if (_maxSendQueueBytes > 0)
    {
        std::size_t const prevBufferBytes = _bufferQueueBytes.fetch_add(totalBytes, std::memory_order_relaxed);
        std::size_t const writeQueueBytes = GetWriteQueueBytes();
        if (prevBufferBytes > _maxSendQueueBytes || writeQueueBytes > _maxSendQueueBytes - prevBufferBytes ||
            totalBytes > _maxSendQueueBytes - prevBufferBytes - writeQueueBytes)
        {
            _bufferQueueBytes.fetch_sub(totalBytes, std::memory_order_relaxed);
            if (!_sendQueueLimitLogged.exchange(true, std::memory_order_relaxed))
                LOG_ERROR("network",
                    "WorldSocket::SendPackets: closing connection {} because send queue exceeded limit "
                    "({} + {} + {} > {} bytes)",
                    GetRemoteIpAddress().to_string(), prevBufferBytes, writeQueueBytes, totalBytes,
                    _maxSendQueueBytes);

            CloseSocket();
            return;
        }
    }
    else
        _bufferQueueBytes.fetch_add(totalBytes, std::memory_order_relaxed);

    if (sPacketLog->CanLogPacket() && IsLoggingPackets())
        for (std::size_t i = 0; i < count; ++i)
            sPacketLog->LogPacket(*packets[i], SERVER_TO_CLIENT, GetRemoteIpAddress(), GetRemotePort());

    bool const encrypt = _authCrypt.IsInitialized();
    for (std::size_t i = 0; i < count; ++i)
    {
        auto* node = new EncryptableAndCompressiblePacket(*packets[i], encrypt);
        _bufferQueue.Enqueue(node);
    }
}

void WorldSocket::HandleAuthSession(WorldPacket & recvPacket)
{
    std::shared_ptr<ClientAuthSession> authSession = std::make_shared<ClientAuthSession>();

    if (GetRemoteIpAddress().is_loopback())
        LOG_INFO("coa", "Parsing loopback CMSG_AUTH_SESSION with {} payload bytes", recvPacket.size());

    // Read the content of the packet
    recvPacket >> authSession->Build;
    recvPacket >> authSession->LoginServerID;
    recvPacket >> authSession->Account;
    recvPacket >> authSession->LoginServerType;
    recvPacket.read(authSession->LocalChallenge);
    recvPacket >> authSession->RegionID;
    recvPacket >> authSession->BattlegroupID;
    recvPacket >> authSession->RealmID;               // realmId from auth_database.realmlist table
    recvPacket >> authSession->DosResponse;
    recvPacket.read(authSession->Digest);
    authSession->AddonInfo.resize(recvPacket.size() - recvPacket.rpos());
    recvPacket.read(authSession->AddonInfo.contents(), authSession->AddonInfo.size()); // .contents will throw if empty, thats what we want

    if (GetRemoteIpAddress().is_loopback())
    {
        LOG_INFO("coa",
            "Parsed loopback CMSG_AUTH_SESSION: account={}, build={}, realmId={}, addonBytes={}",
            authSession->Account, authSession->Build, authSession->RealmID, authSession->AddonInfo.size());
    }

    // Get the account information from the auth database
    LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_ACCOUNT_INFO_BY_NAME);
    stmt->SetData(0, int32(realm.Id.Realm));
    stmt->SetData(1, authSession->Account);

    _queryProcessor.AddCallback(LoginDatabase.AsyncQuery(stmt).WithPreparedCallback(std::bind(&WorldSocket::HandleAuthSessionCallback, this, authSession, std::placeholders::_1)));
}

void WorldSocket::HandleAuthSessionCallback(std::shared_ptr<ClientAuthSession> authSession, PreparedQueryResult result)
{
    if (GetRemoteIpAddress().is_loopback())
    {
        LOG_INFO("coa",
            "Loopback auth query completed: foundAccount={}, cryptInitializedBeforeCallback={}",
            bool(result), _authCrypt.IsInitialized());
    }

    // Stop if the account is not found
    if (!result)
    {
        // We can not log here, as we do not know the account. Thus, no accountId.
        SendAuthResponseError(AUTH_UNKNOWN_ACCOUNT);
        LOG_ERROR("network", "WorldSocket::HandleAuthSession: Sent Auth Response (unknown account).");
        DelayedCloseSocket();
        return;
    }

    AccountInfo account(result->Fetch());

    // For hook purposes, we get Remoteaddress at this point.
    std::string address = sConfigMgr->GetOption<bool>("AllowLoggingIPAddressesInDatabase", true, true) ? GetRemoteIpAddress().to_string() : "0.0.0.0";

    LoginDatabasePreparedStatement* stmt = nullptr;

    // As we don't know if attempted login process by ip works, we update last_attempt_ip right away
    stmt = LoginDatabase.GetPreparedStatement(LOGIN_UPD_LAST_ATTEMPT_IP);
    stmt->SetData(0, address);
    stmt->SetData(1, authSession->Account);
    LoginDatabase.Execute(stmt);
    // This also allows to check for possible "hack" attempts on account

    if (!sToCloud9Sidecar->ClusterModeEnabled())
        // even if auth credentials are bad, try using the session key we have - client cannot read auth response error without it
        _authCrypt.Init(account.SessionKey);

    // First reject the connection if packet contains invalid data or realm state doesn't allow logging in
    if (sWorld->IsClosed())
    {
        SendAuthResponseError(AUTH_REJECT);
        LOG_ERROR("network", "WorldSocket::HandleAuthSession: World closed, denying client ({}).", GetRemoteIpAddress().to_string());
        DelayedCloseSocket();
        return;
    }

    if (!sToCloud9Sidecar->ClusterModeEnabled() && authSession->RealmID != realm.Id.Realm)
    {
        SendAuthResponseError(REALM_LIST_REALM_NOT_FOUND);
        LOG_ERROR("network", "WorldSocket::HandleAuthSession: Client {} requested connecting with realm id {} but this realm has id {} set in config.",
            GetRemoteIpAddress().to_string(), authSession->RealmID, realm.Id.Realm);
        DelayedCloseSocket();
        return;
    }

    bool wardenActive = sWorld->getBoolConfig(CONFIG_WARDEN_ENABLED);
    if (!sToCloud9Sidecar->ClusterModeEnabled())
    {
        // Must be done before WorldSession is created
        if (wardenActive && account.OS != "Win" && account.OS != "OSX")
        {
            SendAuthResponseError(AUTH_REJECT);
            LOG_ERROR("network", "WorldSocket::HandleAuthSession: Client {} attempted to log in using invalid client OS ({}).", address, account.OS);
            DelayedCloseSocket();
            return;
        }

        // Check that Key and account name are the same on client and server
        uint8 t[4] = { 0x00,0x00,0x00,0x00 };

        Acore::Crypto::SHA1 sha;
        sha.UpdateData(authSession->Account);
        sha.UpdateData(t);
        sha.UpdateData(authSession->LocalChallenge);
        sha.UpdateData(_authSeed);
        sha.UpdateData(account.SessionKey);
        sha.Finalize();

        if (sha.GetDigest() != authSession->Digest)
        {
            SendAuthResponseError(AUTH_FAILED);
            LOG_ERROR("network", "WorldSocket::HandleAuthSession: Authentication failed for account: {} ('{}') address: {}", account.Id, authSession->Account, address);
            DelayedCloseSocket();
            return;
        }

        if (IpLocationRecord const* location = sIPLocation->GetLocationRecord(address))
            _ipCountry = location->CountryCode;

        ///- Re-check ip locking (same check as in auth).
        if (account.IsLockedToIP)
        {
            if (account.LastIP != address)
            {
                SendAuthResponseError(AUTH_FAILED);
                LOG_DEBUG("network", "WorldSocket::HandleAuthSession: Sent Auth Response (Account IP differs. Original IP: {}, new IP: {}).", account.LastIP, address);
                // We could log on hook only instead of an additional db log, however action logger is config based. Better keep DB logging as well
                sScriptMgr->OnFailedAccountLogin(account.Id);
                DelayedCloseSocket();
                return;
            }
        }
        else if (!account.LockCountry.empty() && account.LockCountry != "00" && !_ipCountry.empty())
        {
            if (account.LockCountry != _ipCountry)
            {
                SendAuthResponseError(AUTH_FAILED);
                LOG_DEBUG("network", "WorldSocket::HandleAuthSession: Sent Auth Response (Account country differs. Original country: {}, new country: {}).", account.LockCountry, _ipCountry);
                // We could log on hook only instead of an additional db log, however action logger is config based. Better keep DB logging as well
                sScriptMgr->OnFailedAccountLogin(account.Id);
                DelayedCloseSocket();
                return;
            }
        }

        //! Negative mutetime indicates amount of minutes to be muted effective on next login - which is now.
        if (account.MuteTime < 0)
        {
            account.MuteTime = GameTime::GetGameTime().count() + std::llabs(account.MuteTime);

            auto* stmt = LoginDatabase.GetPreparedStatement(LOGIN_UPD_MUTE_TIME_LOGIN);
            stmt->SetData(0, account.MuteTime);
            stmt->SetData(1, account.Id);
            LoginDatabase.Execute(stmt);
        }

        if (account.IsBanned)
        {
            SendAuthResponseError(AUTH_BANNED);
            LOG_ERROR("network", "WorldSocket::HandleAuthSession: Sent Auth Response (Account banned).");
            sScriptMgr->OnFailedAccountLogin(account.Id);
            DelayedCloseSocket();
            return;
        }

        // Hardware ID bans can be issued after the authserver let the client in
        if (sConfigMgr->GetOption<bool>("HWID.Enabled", true))
        {
            HandleHwidSession(std::move(authSession), std::move(account), std::move(address), wardenActive);
            return;
        }
    }

    CompleteAuthSession(std::move(authSession), std::move(account), std::move(address), wardenActive, {});
}

void WorldSocket::CompleteAuthSession(std::shared_ptr<ClientAuthSession> authSession, AccountInfo account, std::string address, bool wardenActive,
    std::vector<Acore::Hwid::Component> hardwareIds)
{
    if (!sToCloud9Sidecar->ClusterModeEnabled())
    {
        // Check locked state for server
        AccountTypes allowedAccountType = sWorld->GetPlayerSecurityLimit();
        LOG_DEBUG("network", "Allowed Level: {} Player Level {}", allowedAccountType, account.Security);
        if (allowedAccountType > SEC_PLAYER && account.Security < allowedAccountType)
        {
            SendAuthResponseError(AUTH_UNAVAILABLE);
            LOG_DEBUG("network", "WorldSocket::HandleAuthSession: User tries to login but his security level is not enough");
            sScriptMgr->OnFailedAccountLogin(account.Id);
            DelayedCloseSocket();
            return;
        }

        LOG_DEBUG("network", "WorldSocket::HandleAuthSession: Client '{}' authenticated successfully from {}.", authSession->Account, address);

        // Update the last_ip in the database as it was successful for login
        LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_UPD_LAST_IP);
        stmt->SetData(0, address);
        stmt->SetData(1, authSession->Account);
        LoginDatabase.Execute(stmt);
    }

    // At this point, we can safely hook a successful login
    sScriptMgr->OnAccountLogin(account.Id);

    _authed = true;

    ResetPingSpeedCounters();

    sScriptMgr->OnLastIpUpdate(account.Id, address);

    _worldSession = new WorldSession(account.Id, std::move(authSession->Account), account.Flags, shared_from_this(), account.Security,
        account.Expansion, account.MuteTime, account.Locale, account.Recruiter, account.IsRectuiter, account.Security ? true : false, account.TotalTime);
    _worldSession->SetHardwareIds(std::move(hardwareIds));
    _worldSession->SetAscensionCompatEnabled(_ascensionCompatEnabled);

    _worldSession->ReadAddonsInfo(authSession->AddonInfo);

    // Initialize Warden system only if it is enabled by config
    if (!sToCloud9Sidecar->ClusterModeEnabled() && wardenActive)
    {
        // TODO: move warden outside of a node?
        _worldSession->InitWarden(account.SessionKey, account.OS);
    }

    _worldSession->ValidateAccountFlags();

    sWorldSessionMgr->AddSession(_worldSession);

    AsyncRead();
}

void WorldSocket::HandleHwidSession(std::shared_ptr<ClientAuthSession> authSession, AccountInfo account, std::string address, bool wardenActive)
{
    // No hashes (no session row, Wine without components, or HWID disabled at login): the authserver already applied its rules.
    std::optional<std::vector<Acore::Hwid::Component>> decoded = Acore::Hwid::DecodeSessionHashes(account.HwidSessionHashes);
    if (!decoded || decoded->empty())
    {
        if (!decoded)
            LOG_ERROR("network", "WorldSocket::HandleAuthSession: Hardware ID session of account {} is unreadable (bad length or more than {} records); login allowed without the hardware ban check.",
                account.Id, Acore::Hwid::MaxComponents);

        CompleteAuthSession(std::move(authSession), std::move(account), std::move(address), wardenActive, {});
        return;
    }

    Acore::Hwid::Trailer trailer{ Acore::Hwid::TrailerVersion, 0, std::move(*decoded) };

    std::array<uint8, Acore::Hwid::HashSize> const unusedSlot{};
    LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_HWID_BANNED_MATCH);
    for (uint8 slot = 0; slot < Acore::Hwid::MaxComponents; ++slot)
        stmt->SetData(slot, slot < trailer.components.size() ? trailer.components[slot].hash : unusedSlot);

    _queryProcessor.AddCallback(LoginDatabase.AsyncQuery(stmt).WithPreparedCallback(
        [this, authSession, account, address, wardenActive, trailer = std::move(trailer)](PreparedQueryResult matchResult) mutable
    {
        // Same rule as the authserver (HwidMatchCallback): a hash on more than HWID.CommonHashLimit accounts is ignored.
        uint32 const commonHashLimit = sConfigMgr->GetOption<uint32>("HWID.CommonHashLimit", 0);
        if (!matchResult)
        {
            LOG_ERROR("network", "WorldSocket::HandleAuthSession: Hardware ID ban lookup for account {} failed; login allowed without the hardware ban check.", account.Id);
            CompleteAuthSession(std::move(authSession), std::move(account), std::move(address), wardenActive,
                std::move(trailer.components));
            return;
        }

        std::set<std::array<uint8, Acore::Hwid::HashSize>> bannedHashes;
        do
        {
            Field* fields = matchResult->Fetch();
            if (!fields[0].IsNull() && Acore::Hwid::CountsAsMatch(fields[7].Get<uint64>(), commonHashLimit))
                bannedHashes.insert(fields[1].Get<Binary, Acore::Hwid::HashSize>());
        } while (matchResult->NextRow());

        auto const isBannedHash = [&](Acore::Hwid::Component const& component) { return bannedHashes.contains(component.hash); };
        uint32 const threshold = Acore::Hwid::EffectiveMatchThreshold(sConfigMgr->GetOption<int32>("HWID.MatchThreshold", 2));
        if (Acore::Hwid::IsBanned(trailer, isBannedHash, threshold))
        {
            SendAuthResponseError(AUTH_BANNED);
            LOG_INFO("network", "WorldSocket::HandleAuthSession: Sent Auth Response (hardware ID banned): account {} ({}), {} hardware IDs match.",
                account.Id, address, std::count_if(trailer.components.begin(), trailer.components.end(), isBannedHash));
            sScriptMgr->OnFailedAccountLogin(account.Id);
            DelayedCloseSocket();
            return;
        }

        CompleteAuthSession(std::move(authSession), std::move(account), std::move(address), wardenActive,
            std::move(trailer.components));
    }));
}

void WorldSocket::SendAuthResponseError(uint8 code)
{
    WorldPacket packet(SMSG_AUTH_RESPONSE, 1);
    packet << uint8(code);

    SendPacketAndLogOpcode(packet);
}

void WorldSocket::RecordPingSpeed(bool overspeed)
{
    if (_OverSpeedWindow[_OverSpeedWindowCursor])
        --_OverSpeedWindowCount;

    _OverSpeedWindow[_OverSpeedWindowCursor] = overspeed;

    if (overspeed)
        ++_OverSpeedWindowCount;

    _OverSpeedWindowCursor = (_OverSpeedWindowCursor + 1) % OVER_SPEED_WINDOW_SIZE;
}

void WorldSocket::ResetPingSpeedCounters()
{
    _LastPingTime = TimePoint();
    _OverSpeedRunStart = TimePoint();
    _OverSpeedPings = 0;
    _OverSpeedWindow.fill(false);
    _OverSpeedWindowCursor = 0;
    _OverSpeedWindowCount = 0;
}

bool WorldSocket::HandlePing(WorldPacket& recvPacket)
{
    using namespace std::chrono;

    uint32 ping;
    uint32 latency;

    // Get the ping packet content
    recvPacket >> ping;
    recvPacket >> latency;

    TimePoint const now = steady_clock::now();

    if (_LastPingTime == TimePoint())
    {
        _LastPingTime = now;
    }
    else
    {
        steady_clock::duration diff = now - _LastPingTime;

        _LastPingTime = now;

        bool const overspeed = diff < _minimumPingInterval;
        RecordPingSpeed(overspeed);

        if (overspeed)
        {
            if (_OverSpeedPings == 0)
                _OverSpeedRunStart = now;

            ++_OverSpeedPings;

            uint32 maxAllowed = sWorld->getIntConfig(CONFIG_MAX_OVERSPEED_PINGS);

            // Pings held back by a saturated link or an acceleration relay are drained back to back,
            // so a burst alone reaches the strike limit with intervals of only a few milliseconds.
            // Only a run that keeps over-speeding across a full minimum interval means the client is
            // really pinging too fast; a burst that ends resets the run on its next regular ping.
            bool const sustainedOverspeed = now - _OverSpeedRunStart >= _minimumPingInterval;

            if (maxAllowed && sustainedOverspeed && _OverSpeedPings > maxAllowed)
            {
                std::unique_lock<std::mutex> sessionGuard(_worldSessionLock);

                if (_worldSession && !_worldSession->HasPermission(rbac::RBAC_PERM_SKIP_CHECK_OVERSPEED_PING))
                {
                    LOG_ERROR("network", "WorldSocket::HandlePing: {} kicked for over-speed pings "
                        "(address: {}, interval: {} ms, minimum: {} ms, consecutive over-speed pings: {}, "
                        "over-speed pings in last {} pings: {})",
                        _worldSession->GetPlayerInfo(), GetRemoteIpAddress().to_string(),
                        duration_cast<milliseconds>(diff).count(),
                        duration_cast<milliseconds>(_minimumPingInterval).count(), _OverSpeedPings,
                        OVER_SPEED_WINDOW_SIZE, _OverSpeedWindowCount);

                    return false;
                }
            }
        }
        else
        {
            _OverSpeedPings = 0;
        }
    }

    {
        std::lock_guard<std::mutex> sessionGuard(_worldSessionLock);

        if (_worldSession)
            _worldSession->SetLatency(latency);
        else
        {
            LOG_ERROR("network", "WorldSocket::HandlePing: peer sent CMSG_PING, but is not authenticated or got recently kicked, address = {}", GetRemoteIpAddress().to_string());
            return false;
        }
    }

    WorldPacket packet(SMSG_PONG, 4);
    packet << ping;
    SendPacketAndLogOpcode(packet);

    return true;
}
