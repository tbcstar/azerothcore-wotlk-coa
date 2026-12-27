#include "CoAAnticheatMgr.h"

#include "BanMgr.h"
#include "CoAAnticheatRules.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Optional.h"
#include "GridDefines.h"
#include "GridTerrainData.h"
#include "GameObject.h"
#include "Log.h"
#include "Map.h"
#include "MapCollisionData.h"
#include "Object.h"
#include "Opcodes.h"
#include "Player.h"
#include "Spell.h"
#include "SpellAuraDefines.h"
#include "SpellInfo.h"
#include "StringFormat.h"
#include "Timer.h"
#include "UnitDefines.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <string>

namespace
{
constexpr std::uint32_t AnticheatCleanupIntervalMs = 60u * 1000u;
constexpr std::uint32_t AnticheatStateIdleMs = 10u * 60u * 1000u;
constexpr std::size_t AnticheatBotCacheLimit = 8192;
constexpr std::size_t AnticheatAccountBucketLimit = 8192;
constexpr std::size_t AnticheatDetailLimit = 255;
constexpr std::uint32_t AnticheatPowerCostWindowMs = 1500;
// Segments longer than this are treated as teleports/lag gaps by both clip detectors.
constexpr std::uint32_t AnticheatFallbackClipSegmentMs = 2000;
// How far inside a doorway a segment may start before it counts as leaving a door that closed on the player.
constexpr float AnticheatDoorInsidePlaneYards = 0.75f;
// Vertical slack around the door box used when skipping clip checks next to a door object.
constexpr float AnticheatDoorVerticalSlackYards = 1.5f;

std::string ToAsciiLower(std::string value)
{
    for (char& c : value)
        c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
    return value;
}

bool GroundHeightUnder(Player* player, float x, float y, float z, float& ground)
{
    float const height = player->GetMapHeight(x, y, z, false, 10.0f);
    if (height <= INVALID_HEIGHT + 1.0f)
        return false;

    ground = height;
    return true;
}

std::int32_t ReadPowerOfType(Player* player, std::uint32_t powerType)
{
    Powers const power = static_cast<Powers>(powerType);
    if (power == POWER_HEALTH)
        return static_cast<std::int32_t>(player->GetHealth());

    return static_cast<std::int32_t>(player->GetPower(power));
}

bool HasAnyFlightMovementFlag(MovementInfo const& movementInfo)
{
    return movementInfo.HasMovementFlag(MOVEMENTFLAG_CAN_FLY | MOVEMENTFLAG_FLYING | MOVEMENTFLAG_DISABLE_GRAVITY |
                                       MOVEMENTFLAG_HOVER | MOVEMENTFLAG_ASCENDING | MOVEMENTFLAG_DESCENDING);
}
}

namespace CoAAnticheat
{
Manager& Manager::Instance()
{
    static Manager instance;
    return instance;
}

void Manager::LoadConfig()
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    _settings = Settings{};
    LoadSettings(_settings);
    _doorStates.clear();
    _loaded = true;
}

PlayerState& Manager::StateFor(Player* player)
{
    if (!_loaded)
        LoadConfig();

    return _states[player->GetGUID().GetCounter()];
}

bool Manager::IsBotAccount(std::uint32_t accountId) const
{
    auto it = _botAccounts.find(accountId);
    if (it != _botAccounts.end())
        return it->second;

    bool isBot = false;
    if (!_settings.botAccountPrefix.empty())
    {
        QueryResult result = LoginDatabase.Query("SELECT `username` FROM `account` WHERE `id` = {}", accountId);
        if (result)
        {
            std::string const accountName = ToAsciiLower(result->Fetch()[0].Get<std::string>());
            isBot = accountName.rfind(ToAsciiLower(_settings.botAccountPrefix), 0) == 0;
        }
    }

    if (_botAccounts.size() >= AnticheatBotCacheLimit)
        _botAccounts.clear();

    _botAccounts[accountId] = isBot;
    return isBot;
}

bool Manager::IsExempt(Player* player, PlayerState const& state, std::uint32_t now) const
{
    if (!player->IsAlive())
        return true;

    if (_settings.gmImmune && player->IsGameMaster())
        return true;

    if (static_cast<std::int32_t>(state.loginGraceUntil - now) > 0)
        return true;

    if (static_cast<std::int32_t>(state.teleportGraceUntil - now) > 0)
        return true;

    if (player->GetVehicle() != nullptr || player->IsInFlight())
        return true;

    if (!_settings.botDetection)
    {
        WorldSession* session = player->GetSession();
        if (session != nullptr && IsBotAccount(session->GetAccountId()))
            return true;
    }

    return false;
}

void Manager::OnGameObjectStateChanged(GameObject* go, std::uint32_t state)
{
    if (!go || go->GetGoType() != GAMEOBJECT_TYPE_DOOR)
        return;

    std::lock_guard<std::recursive_mutex> guard(_mutex);
    std::uint32_t const now = getMSTime();
    if (_doorStates.size() > 200000)
        _doorStates.clear();

    DoorState& door = _doorStates[go->GetGUID().GetRawValue()];
    door.lastSeenMs = now;
    if (state == GO_STATE_READY)
    {
        door.closed = true;
        door.closedMs = now;
    }
    else
    {
        door.closed = false;
        door.openMs = now;
    }
}

void Manager::RememberSafePosition(PlayerState& state, float x, float y, float z, float o)
{
    state.hasSafePosition = true;
    state.safeX = x;
    state.safeY = y;
    state.safeZ = z;
    state.safeO = o;
}

void Manager::OnPlayerLogin(Player* player)
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    if (!player || !_settings.enable)
        return;

    std::uint32_t const now = getMSTime();
    PlayerState state;
    state.loginGraceUntil = now + _settings.loginGraceSeconds * 1000u;
    state.lastSeenMs = now;
    _states[player->GetGUID().GetCounter()] = state;
}

void Manager::OnPlayerLogout(Player* player)
{
    if (!player)
        return;

    std::lock_guard<std::recursive_mutex> guard(_mutex);
    _states.erase(player->GetGUID().GetCounter());
}

void Manager::OnPlayerUpdate(Player* player, std::uint32_t /*diff*/)
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    if (!_settings.enable || !player || !player->IsInWorld())
        return;

    std::uint32_t const now = getMSTime();
    PlayerState& state = StateFor(player);
    state.lastSeenMs = now;

    if (state.rollbackPending)
    {
        if (!player->IsAlive())
            state.rollbackPending = false;
        else if (!player->IsBeingTeleported())
        {
            player->NearTeleportTo(state.rollbackX, state.rollbackY, state.rollbackZ, state.rollbackO, false);
            state.rollbackPending = false;
            state.lastX = state.rollbackX;
            state.lastY = state.rollbackY;
            state.lastZ = state.rollbackZ;
            state.lastO = state.rollbackO;
            state.lastServerMs = now;
            state.lastClientMs = 0;
            state.moveFlags = 0;
            state.windowDistance = 0.0f;
            state.windowMs = 0;
            state.hoverStartMs = 0;
            state.hasSafePosition = true;
            state.safeX = state.rollbackX;
            state.safeY = state.rollbackY;
            state.safeZ = state.rollbackZ;
            state.safeO = state.rollbackO;
            LOG_INFO("anticheat", "Rollback player={} guid={} map={} to safe=({:.2f}, {:.2f}, {:.2f})",
                     player->GetName(), player->GetGUID().GetCounter(), player->GetMapId(), state.rollbackX,
                     state.rollbackY, state.rollbackZ);
        }
    }

    if (player->IsBeingTeleported())
        state.teleportGraceUntil = now + _settings.teleportGraceSeconds * 1000u;

    if (IsExempt(player, state, now))
    {
        state.hoverStartMs = 0;
        Cleanup(now);
        return;
    }

    DetectPendingSpellCost(player, state, now);
    DetectHover(player, state, now);
    Cleanup(now);
}

void Manager::OnPlayerSpellCast(Player* player, Spell* spell)
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    if (!_settings.enable || !player || !spell)
        return;

    if (spell->IsTriggered() || spell->GetCaster() != player)
        return;

    SpellInfo const* info = spell->GetSpellInfo();
    if (!info)
        return;

    std::uint32_t const now = getMSTime();
    PlayerState& state = StateFor(player);
    state.lastSeenMs = now;

    if (IsExempt(player, state, now))
        return;

    DetectSpellRate(player, state, now);
    DetectSpellCooldown(player, state, info, now);

    if (_settings.spellNoCost.enabled)
    {
        std::int32_t const cost = spell->GetPowerCost();
        if (cost >= static_cast<std::int32_t>(_settings.spellNoCost.minPowerCost))
        {
            state.pendingCost.active = true;
            state.pendingCost.castMs = now;
            state.pendingCost.before = ReadPowerOfType(player, info->PowerType);
            state.pendingCost.cost = cost;
            state.pendingCost.powerType = info->PowerType;
            state.pendingCost.spellId = info->Id;
        }
    }
}

void Manager::OnPacketReceived(WorldSession* session, WorldPacket const& packet)
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    if (!_settings.enable || !_settings.opcodeFlood.enabled || !session)
        return;

    Player* player = session->GetPlayer();
    if (!player || !player->IsInWorld())
        return;

    std::uint32_t const now = getMSTime();
    RateBucket& bucket = _accountBuckets[session->GetAccountId()];
    if (bucket.windowStart == 0 || getMSTimeDiff(bucket.windowStart, now) >= 1000u)
    {
        bucket.windowStart = now;
        bucket.count = 0;
    }

    ++bucket.count;

    constexpr std::uint32_t minWindowMs = 500;
    constexpr std::uint32_t minPackets = 20;
    std::uint32_t const elapsed = std::max(getMSTimeDiff(bucket.windowStart, now), 1u);
    if (elapsed < minWindowMs || bucket.count < minPackets)
        return;
    if (!Rules::ExceedsRate(bucket.count, elapsed, _settings.opcodeFlood.maxPacketsPerSecond))
        return;

    Report(player, StateFor(player), Kind::OpcodeFlood,
           Acore::StringFormat("packets={} window={}ms lastOpcode={}", bucket.count, elapsed, packet.GetOpcode()),
           1.0);
    bucket.windowStart = now;
    bucket.count = 0;
}

void Manager::SetServerCanFly(Player* player, bool apply)
{
    if (!player)
        return;

    std::lock_guard<std::recursive_mutex> guard(_mutex);
    StateFor(player).serverCanFly = apply;
}

void Manager::OnPlayerMove(Player* player, MovementInfo const& movementInfo, std::uint32_t opcode)
{
    std::lock_guard<std::recursive_mutex> guard(_mutex);
    if (!_settings.enable || !player || !player->IsInWorld() || !player->IsAlive())
        return;

    Map* map = player->FindMap();
    if (!map)
        return;

    std::uint32_t const now = getMSTime();
    PlayerState& state = StateFor(player);
    state.lastSeenMs = now;

    float const x = movementInfo.pos.GetPositionX();
    float const y = movementInfo.pos.GetPositionY();
    float const z = movementInfo.pos.GetPositionZ();

    if (player->IsBeingTeleported())
        state.teleportGraceUntil = now + _settings.teleportGraceSeconds * 1000u;

    bool const onTransport = movementInfo.HasMovementFlag(MOVEMENTFLAG_ONTRANSPORT) || player->GetVehicle() != nullptr;
    if (onTransport || IsExempt(player, state, now))
    {
        RememberMove(state, movementInfo, now, x, y, z, opcode);
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        state.windowDistance = 0.0f;
        state.windowMs = 0;
        state.hoverStartMs = 0;
        state.rollbackPending = false;
        return;
    }

    if (state.rollbackPending)
        return;

    if (state.lastServerMs == 0)
    {
        RememberMove(state, movementInfo, now, x, y, z, opcode);
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return;
    }

    std::uint32_t dt = std::max(getMSTimeDiff(state.lastServerMs, now), 1u);
    float const horizontal = Rules::HorizontalDistance(state.lastX, state.lastY, x, y);
    float const dz = z - state.lastZ;
    float const distance = Rules::Distance3D(state.lastX, state.lastY, state.lastZ, x, y, z);

    if (DetectClipping(player, state, map, movementInfo, now, x, y, z, distance, dt))
        return;

    if (dt > _settings.speed.maxGapMs)
    {
        RememberMove(state, movementInfo, now, x, y, z, opcode);
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        state.windowDistance = 0.0f;
        state.windowMs = 0;
        return;
    }

    DetectUnderMap(player, state, map, x, y, z);
    DetectMovementAck(player, state, movementInfo, now);
    DetectFly(player, state, movementInfo, x, y, z);
    DetectWaterWalk(player, state, movementInfo);
    DetectClimb(player, state, movementInfo, dz, horizontal);

    bool const jumped = DetectTeleport(player, state, now, movementInfo, distance, x, y, z);
    if (!jumped)
    {
        state.windowDistance += horizontal;
        state.windowMs += dt;
        if (state.windowMs >= _settings.speed.windowMs)
        {
            DetectSpeed(player, state, movementInfo);
            state.windowDistance = 0.0f;
            state.windowMs = 0;
        }
    }

    RememberMove(state, movementInfo, now, x, y, z, opcode);
    RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
}

void Manager::RememberMove(PlayerState& state, MovementInfo const& movementInfo, std::uint32_t now, float x, float y,
                           float z, std::uint32_t opcode)
{
    state.lastServerMs = now;
    state.lastClientMs = movementInfo.time;
    state.lastX = x;
    state.lastY = y;
    state.lastO = movementInfo.pos.GetOrientation();
    state.lastZ = z;
    state.lastOpcode = opcode;
    state.moveFlags = movementInfo.GetMovementFlags();
}

bool Manager::IsDoorRecentlyOpened(std::uint64_t guid, std::uint32_t now) const
{
    auto it = _doorStates.find(guid);
    if (it == _doorStates.end() || it->second.openMs == 0)
        return false;

    return getMSTimeDiff(it->second.openMs, now) <= _settings.doorClip.openGraceMs;
}

bool Manager::DetectDoorClip(Player* player, PlayerState& state, float fromX, float fromY, float fromZ, float toX,
                             float toY, float toZ, std::uint32_t segmentStartMs, std::uint32_t now,
                             std::string& detail)
{
    float const distance = Rules::Distance3D(fromX, fromY, fromZ, toX, toY, toZ);
    DoorClipSettings const& cfg = _settings.doorClip;
    // The nearest-door search is a 3D distance: a doorway whose base sits above or below the segment must stay in
    // range, otherwise a door crossed at head height is invisible to the check.
    float const searchRange = distance + cfg.halfWidthYards + cfg.belowDoorYards + cfg.aboveDoorYards + 1.0f;
    GameObject* door = player->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_DOOR, searchRange);
    if (!door || !door->IsInWorld() || door->GetMap() != player->GetMap() ||
        (door->GetPhaseMask() & player->GetPhaseMask()) == 0)
        return false;

    if (door->GetGoState() != GO_STATE_READY)
        return false;

    Rules::DoorCross const cross = Rules::CheckDoorCross(fromX, fromY, fromZ, toX, toY, toZ, door->GetPositionX(),
                                                         door->GetPositionY(), door->GetPositionZ(),
                                                         door->GetOrientation(), cfg.halfWidthYards,
                                                         cfg.belowDoorYards, cfg.aboveDoorYards,
                                                         AnticheatDoorInsidePlaneYards);
    if (!cross.crossed || cross.startsInside)
        return false;

    std::uint64_t const guid = door->GetGUID().GetRawValue();
    auto it = _doorStates.find(guid);
    bool const closedAtSegmentStart =
        it == _doorStates.end() || it->second.closedMs == 0 || it->second.closedMs <= segmentStartMs;
    bool const recentlyOpened = IsDoorRecentlyOpened(guid, now);
    if (!Rules::ClosedDoorCrossingFlags(closedAtSegmentStart, recentlyOpened))
        return false;

    detail = Acore::StringFormat(
        "closed door={} entry={} crossZ={:.2f} lateral={:.2f} from=({:.2f},{:.2f},{:.2f}) to=({:.2f},{:.2f},{:.2f})",
        door->GetGUID().GetCounter(), door->GetEntry(), cross.crossZ, cross.lateral, fromX, fromY, fromZ, toX, toY,
        toZ);
    (void)state;
    return true;
}

bool Manager::DetectNoClip(Player* player, Map* map, PlayerState& state, MovementInfo const& movementInfo,
                           float fromX, float fromY, float fromZ, float toX, float toY, float toZ, std::uint32_t dt,
                           std::string& detail) const
{
    (void)state;
    NoClipSettings const& cfg = _settings.noClip;
    if (dt > cfg.maxSegmentMs || player->IsFalling() || HasAnyFlightMovementFlag(movementInfo) ||
        movementInfo.HasMovementFlag(MOVEMENTFLAG_ONTRANSPORT | MOVEMENTFLAG_SWIMMING))
        return false;

    float const startZ = fromZ + cfg.rayZOffset;
    float const endZ = toZ + cfg.rayZOffset;
    MapCollisionData& collision = map->GetMapCollisionData();
    float hitX = toX;
    float hitY = toY;
    float hitZ = endZ;
    bool hit = collision.GetStaticTree().GetObjectHitPos(fromX, fromY, startZ, toX, toY, endZ, hitX, hitY, hitZ,
                                                         cfg.modifyDistance);

    float dynamicX = toX;
    float dynamicY = toY;
    float dynamicZ = endZ;
    bool const dynamicHit = collision.GetDynamicTree().GetObjectHitPos(player->GetPhaseMask(), fromX, fromY, startZ,
                                                                        toX, toY, endZ, dynamicX, dynamicY,
                                                                        dynamicZ, cfg.modifyDistance);
    if (dynamicHit && (!hit || Rules::Distance3D(fromX, fromY, startZ, dynamicX, dynamicY, dynamicZ) <
                                   Rules::Distance3D(fromX, fromY, startZ, hitX, hitY, hitZ)))
    {
        hit = true;
        hitX = dynamicX;
        hitY = dynamicY;
        hitZ = dynamicZ;
    }

    if (!hit)
        return false;

    float const hitDistance = Rules::Distance3D(fromX, fromY, startZ, hitX, hitY, hitZ);
    float const remaining = Rules::Distance3D(hitX, hitY, hitZ, toX, toY, endZ);
    if (hitDistance <= 0.01f || remaining < cfg.minRemainingDistance)
        return false;

    detail = Acore::StringFormat(
        "blocked segment from=({:.2f},{:.2f},{:.2f}) to=({:.2f},{:.2f},{:.2f}) hit=({:.2f},{:.2f},{:.2f}) hitDist={:.2f} remaining={:.2f}",
        fromX, fromY, fromZ, toX, toY, toZ, hitX, hitY, hitZ, hitDistance, remaining);
    return true;
}

bool Manager::HandleClipViolation(Player* player, PlayerState& state, Kind kind, std::string const& detail,
                                  std::uint32_t now, std::uint32_t cooldownMs)
{
    WorldSession* session = player->GetSession();
    bool const bot = session == nullptr || IsBotAccount(session->GetAccountId());
    bool const protect = !bot && ActionFor(kind) == Action::Rollback;
    if (protect)
    {
        state.rollbackPending = true;
        state.rollbackX = state.hasSafePosition ? state.safeX : state.lastX;
        state.rollbackY = state.hasSafePosition ? state.safeY : state.lastY;
        state.rollbackZ = state.hasSafePosition ? state.safeZ : state.lastZ;
        state.rollbackO = state.hasSafePosition ? state.safeO : state.lastO;
    }

    bool const logNow =
        state.lastRollbackLogMs == 0 || getMSTimeDiff(state.lastRollbackLogMs, now) >= cooldownMs;
    if (logNow)
    {
        state.lastRollbackLogMs = now;
        Report(player, state, kind, detail, protect ? 2.0 : 1.0, protect);
    }

    return protect;
}

bool Manager::DetectClipping(Player* player, PlayerState& state, Map* map, MovementInfo const& movementInfo,
                             std::uint32_t now, float x, float y, float z, float distance, std::uint32_t dt)
{
    DoorClipSettings const& doorCfg = _settings.doorClip;
    NoClipSettings const& noClipCfg = _settings.noClip;
    if (!doorCfg.enabled && !noClipCfg.enabled)
    {
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return false;
    }

    float const fromX = state.lastX;
    float const fromY = state.lastY;
    float const fromZ = state.lastZ;
    if (!state.hasSafePosition)
        RememberSafePosition(state, fromX, fromY, fromZ, state.lastO);

    float const maxDistance = std::max(doorCfg.enabled ? doorCfg.maxSegmentDistance : 0.0f,
                                       noClipCfg.enabled ? noClipCfg.maxSegmentDistance : 0.0f);
    if (distance > maxDistance)
    {
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return false;
    }

    bool const transportOrSwim = movementInfo.HasMovementFlag(
        MOVEMENTFLAG_ONTRANSPORT | MOVEMENTFLAG_SWIMMING);
    bool const airborne = movementInfo.HasMovementFlag(
        MOVEMENTFLAG_FLYING | MOVEMENTFLAG_DISABLE_GRAVITY | MOVEMENTFLAG_HOVER | MOVEMENTFLAG_ASCENDING |
        MOVEMENTFLAG_DESCENDING);
    if (transportOrSwim)
    {
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return false;
    }

    // A long gap or a teleport-like jump (Blink, Shadowstep, server relocation) is not a continuous walk;
    // let the teleport/speed detectors own it instead of rolling back a legitimate spell teleport.
    std::uint32_t const maxClipSegmentMs =
        noClipCfg.enabled ? noClipCfg.maxSegmentMs : AnticheatFallbackClipSegmentMs;
    if (dt > maxClipSegmentMs)
    {
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return false;
    }

    WorldSession* session = player->GetSession();
    std::uint32_t const latency = session ? session->GetLatency() : 0u;
    double const allowed = Rules::AllowedDistance(player->GetSpeed(movementInfo.GetSpeedType()), dt,
                                                  _settings.speed.tolerance, latency, 3.0);
    if (distance > static_cast<float>(allowed) * 1.5f + 2.0f)
    {
        RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
        return false;
    }

    std::uint32_t const segmentStartMs = state.lastServerMs;
    bool doorHit = false;
    if (doorCfg.enabled && !airborne && distance >= doorCfg.minSegmentDistance &&
        distance <= doorCfg.maxSegmentDistance)
    {
        std::string detail;
        if (DetectDoorClip(player, state, fromX, fromY, fromZ, x, y, z, segmentStartMs, now, detail))
        {
            doorHit = true;
            if (HandleClipViolation(player, state, Kind::DoorClip, detail, now, doorCfg.rollbackCooldownMs))
                return true;
        }
    }

    if (noClipCfg.enabled && !doorHit && !airborne && !HasAnyFlightMovementFlag(movementInfo) &&
        !player->IsFalling() && distance >= noClipCfg.minSegmentDistance &&
        distance <= noClipCfg.maxSegmentDistance && dt <= noClipCfg.maxSegmentMs)
    {
        bool nearDoor = false;
        if (doorCfg.enabled)
        {
            float const doorSearchRange =
                distance + doorCfg.halfWidthYards + doorCfg.belowDoorYards + doorCfg.aboveDoorYards + 1.0f;
            GameObject* door = player->FindNearestGameObjectOfType(GAMEOBJECT_TYPE_DOOR, doorSearchRange);
            if (door && door->IsInWorld() && door->GetMap() == player->GetMap() &&
                (door->GetPhaseMask() & player->GetPhaseMask()) != 0)
            {
                float const dx = x - fromX;
                float const dy = y - fromY;
                float const len2 = dx * dx + dy * dy;
                if (len2 > 0.0001f)
                {
                    float const t = std::clamp(((door->GetPositionX() - fromX) * dx +
                                                (door->GetPositionY() - fromY) * dy) / len2,
                                               0.0f, 1.0f);
                    float const closestX = fromX + dx * t;
                    float const closestY = fromY + dy * t;
                    float const closestZ = fromZ + (z - fromZ) * t;
                    bool const withinDoorWidth =
                        Rules::HorizontalDistance(closestX, closestY, door->GetPositionX(),
                                                  door->GetPositionY()) <= doorCfg.halfWidthYards + 0.5f;
                    bool const withinDoorHeight =
                        closestZ >= door->GetPositionZ() - doorCfg.belowDoorYards -
                                          AnticheatDoorVerticalSlackYards &&
                        closestZ <= door->GetPositionZ() + doorCfg.aboveDoorYards +
                                          AnticheatDoorVerticalSlackYards;
                    if (withinDoorWidth && withinDoorHeight)
                        nearDoor = true;
                }
            }
        }

        if (!nearDoor)
        {
            std::string detail;
            if (DetectNoClip(player, map, state, movementInfo, fromX, fromY, fromZ, x, y, z, dt, detail) &&
                HandleClipViolation(player, state, Kind::NoClip, detail, now, noClipCfg.rollbackCooldownMs))
                return true;
        }
    }

    RememberSafePosition(state, x, y, z, movementInfo.pos.GetOrientation());
    return false;
}

void Manager::DetectSpeed(Player* player, PlayerState& state, MovementInfo const& movementInfo)
{
    if (!_settings.speed.enabled || state.windowMs == 0)
        return;

    WorldSession* session = player->GetSession();
    std::uint32_t const latency = session ? session->GetLatency() : 0u;
    float const speed = player->GetSpeed(movementInfo.GetSpeedType());
    double const allowed = Rules::AllowedDistance(speed, state.windowMs, _settings.speed.tolerance, latency, 3.0);
    double const travelled = state.windowDistance;
    if (travelled <= allowed)
    {
        state.overspeedWindows = 0;
        return;
    }

    if (++state.overspeedWindows < std::max(_settings.speed.consecutiveWindows, 1u))
        return;

    state.overspeedWindows = 0;
    Report(player, state, Kind::Speed,
           Acore::StringFormat("travelled={:.1f} allowed={:.1f} speed={:.2f} type={} window={}ms latency={}ms",
                               travelled, allowed, speed, static_cast<std::uint32_t>(movementInfo.GetSpeedType()),
                               state.windowMs, latency),
           travelled / std::max(allowed, 1.0));
}

void Manager::DetectUnderMap(Player* player, PlayerState& state, Map* map, float x, float y, float z)
{
    if (!_settings.underMap.enabled)
        return;

    if (!Acore::IsValidMapCoord(x, y, z))
    {
        Report(player, state, Kind::UnderMap,
               Acore::StringFormat("invalidCoord x={:.1f} y={:.1f} z={:.1f}", x, y, z), 1.0);
        return;
    }

    float const minHeight = map->GetMinHeight(x, y);
    if (minHeight <= INVALID_HEIGHT + 1.0f)
        return;

    if (z >= minHeight - _settings.underMap.tolerance)
        return;

    Report(player, state, Kind::UnderMap,
           Acore::StringFormat("z={:.1f} minHeight={:.1f} map={}", z, minHeight, player->GetMapId()),
           static_cast<double>(minHeight) - z);
}

bool Manager::DetectTeleport(Player* player, PlayerState& state, std::uint32_t now, MovementInfo const& movementInfo,
                             float distance, float x, float y, float z)
{
    if (!_settings.teleport.enabled)
        return false;

    if (distance < _settings.teleport.minStepYards)
        return false;

    if (player->CanTeleport())
    {
        state.teleportGraceUntil = now + _settings.teleportGraceSeconds * 1000u;
        state.lastTeleportMs = now;
        state.teleportJumps = 0;
        return false;
    }

    bool const withinBurst = state.lastTeleportMs != 0 &&
                             getMSTimeDiff(state.lastTeleportMs, now) <= _settings.teleport.burstWindowMs;
    state.teleportJumps = withinBurst ? state.teleportJumps + 1 : 1;
    state.lastTeleportMs = now;

    bool airborne = false;
    if (!HasAnyFlightMovementFlag(movementInfo))
    {
        float ground = 0.0f;
        airborne = GroundHeightUnder(player, x, y, z, ground) && (z - ground) > _settings.teleport.airHeightYards;
    }

    std::uint32_t const required = std::max(_settings.teleport.minBurstJumps, 1u);
    if (state.teleportJumps < required && !airborne)
        return false;

    Report(player, state, Kind::Teleport,
           Acore::StringFormat("step={:.0f} jumps={} window={}ms airborne={} map={} z={:.1f}", distance,
                               state.teleportJumps, _settings.teleport.burstWindowMs, airborne ? 1 : 0,
                               player->GetMapId(), z),
           distance / std::max(static_cast<double>(_settings.teleport.minStepYards), 1.0));
    state.teleportGraceUntil = now + _settings.teleportGraceSeconds * 1000u;
    state.windowDistance = 0.0f;
    state.windowMs = 0;
    return true;
}

void Manager::DetectFly(Player* player, PlayerState& state, MovementInfo const& movementInfo, float x, float y,
                        float z)
{
    if (!_settings.fly.enabled)
        return;

    if (!movementInfo.HasMovementFlag(MOVEMENTFLAG_FLYING | MOVEMENTFLAG_ASCENDING))
    {
        state.flyWindows = 0;
        return;
    }

    if (state.serverCanFly || player->HasUnitMovementFlag(MOVEMENTFLAG_CAN_FLY) ||
        player->HasAuraType(SPELL_AURA_MOD_INCREASE_MOUNTED_FLIGHT_SPEED) ||
        player->HasAuraType(SPELL_AURA_MOD_FLIGHT_SPEED_ALWAYS) || player->HasAuraType(SPELL_AURA_HOVER) ||
        player->HasAuraType(SPELL_AURA_GHOST) || player->HasUnitMovementFlag(MOVEMENTFLAG_DISABLE_GRAVITY))
    {
        state.flyWindows = 0;
        return;
    }

    float ground = 0.0f;
    if (!GroundHeightUnder(player, x, y, z, ground) || (z - ground) < _settings.fly.minAirHeightYards)
    {
        state.flyWindows = 0;
        return;
    }

    if (++state.flyWindows < std::max(_settings.fly.consecutivePackets, 1u))
        return;

    Report(player, state, Kind::Fly,
           Acore::StringFormat("z={:.1f} ground={:.1f} packets={} map={}", z, ground, state.flyWindows,
                               player->GetMapId()),
           1.0);
    state.flyWindows = 0;
}

void Manager::DetectWaterWalk(Player* player, PlayerState& state, MovementInfo const& movementInfo)
{
    if (!_settings.waterWalk.enabled)
        return;

    if (!movementInfo.HasMovementFlag(MOVEMENTFLAG_WATERWALKING))
    {
        state.waterWalkWindows = 0;
        return;
    }

    if (player->HasAuraType(SPELL_AURA_WATER_WALK) || player->HasAuraType(SPELL_AURA_GHOST) ||
        player->HasUnitMovementFlag(MOVEMENTFLAG_FLYING | MOVEMENTFLAG_CAN_FLY))
    {
        state.waterWalkWindows = 0;
        return;
    }

    if (++state.waterWalkWindows < std::max(_settings.waterWalk.consecutivePackets, 1u))
        return;

    Report(player, state, Kind::WaterWalk,
           Acore::StringFormat("packets={} map={}", state.waterWalkWindows, player->GetMapId()), 1.0);
    state.waterWalkWindows = 0;
}

void Manager::DetectClimb(Player* player, PlayerState& state, MovementInfo const& movementInfo, float dz,
                          float horizontal)
{
    if (!_settings.climb.enabled)
        return;

    std::uint32_t const blockedFlags = MOVEMENTFLAG_SWIMMING | MOVEMENTFLAG_FALLING | MOVEMENTFLAG_FALLING_FAR |
                                       MOVEMENTFLAG_FALLING_SLOW | MOVEMENTFLAG_FLYING | MOVEMENTFLAG_CAN_FLY |
                                       MOVEMENTFLAG_DISABLE_GRAVITY | MOVEMENTFLAG_HOVER;
    if (movementInfo.HasMovementFlag(blockedFlags) || player->IsInWater() || player->IsUnderWater() ||
        player->IsFlying() || state.lastOpcode == MSG_MOVE_JUMP)
    {
        state.climbWindows = 0;
        return;
    }

    if (!Rules::IsVerticalClimb(static_cast<double>(dz), static_cast<double>(horizontal),
                                _settings.climb.minRiseYards, _settings.climb.maxHorizontalRatio))
    {
        state.climbWindows = 0;
        return;
    }

    if (++state.climbWindows < std::max(_settings.climb.consecutivePackets, 1u))
        return;

    Report(player, state, Kind::Climb,
           Acore::StringFormat("dz={:.1f} horizontal={:.1f} packets={} map={}", dz, horizontal, state.climbWindows,
                               player->GetMapId()),
           1.0);
    state.climbWindows = 0;
}

void Manager::DetectMovementAck(Player* player, PlayerState& state, MovementInfo const& movementInfo,
                                std::uint32_t now)
{
    if (!_settings.movementAck.enabled)
        return;

    if (Rules::IsClientTimeRegression(state.lastClientMs, movementInfo.time, _settings.movementAck.timeToleranceMs))
    {
        ++state.ackStrikes;
        if (state.ackStrikes >= 2)
        {
            Report(player, state, Kind::MovementAck,
                   Acore::StringFormat("clientTime={} lastClientTime={} serverDelta={}ms", movementInfo.time,
                                       state.lastClientMs, getMSTimeDiff(state.lastServerMs, now)),
                   1.0);
            state.ackStrikes = 0;
        }
    }
    else
    {
        state.ackStrikes = 0;
    }

    if (state.moveBucket.windowStart == 0)
        state.moveBucket.windowStart = now;

    ++state.moveBucket.count;
    std::uint32_t const elapsed = getMSTimeDiff(state.moveBucket.windowStart, now);
    if (elapsed < 1000u)
        return;

    if (Rules::ExceedsRate(state.moveBucket.count, elapsed, _settings.movementAck.maxMovesPerSecond))
    {
        Report(player, state, Kind::MovementAck,
               Acore::StringFormat("moves={} window={}ms limit={}", state.moveBucket.count, elapsed,
                                   _settings.movementAck.maxMovesPerSecond),
               1.0);
    }

    state.moveBucket.windowStart = now;
    state.moveBucket.count = 0;
}

void Manager::DetectHover(Player* player, PlayerState& state, std::uint32_t now)
{
    if (!_settings.hover.enabled)
    {
        state.hoverStartMs = 0;
        return;
    }

    if (player->GetVehicle() != nullptr || player->IsFlying() || player->IsFalling() || player->IsInWater() ||
        player->IsUnderWater() || player->IsInFlight() ||
        player->HasUnitMovementFlag(MOVEMENTFLAG_CAN_FLY | MOVEMENTFLAG_DISABLE_GRAVITY | MOVEMENTFLAG_HOVER |
                                    MOVEMENTFLAG_FALLING | MOVEMENTFLAG_FALLING_FAR | MOVEMENTFLAG_FALLING_SLOW) ||
        player->HasAuraType(SPELL_AURA_HOVER) || player->HasAuraType(SPELL_AURA_FEATHER_FALL) ||
        player->HasAuraType(SPELL_AURA_GHOST))
    {
        state.hoverStartMs = 0;
        return;
    }

    float x = 0.0f;
    float y = 0.0f;
    float z = 0.0f;
    player->GetPosition(x, y, z);

    float ground = 0.0f;
    if (!GroundHeightUnder(player, x, y, z, ground) || (z - ground) < _settings.hover.minHeightYards)
    {
        state.hoverStartMs = 0;
        return;
    }

    if (state.hoverStartMs == 0)
    {
        state.hoverStartMs = now;
        return;
    }

    std::uint32_t const elapsed = getMSTimeDiff(state.hoverStartMs, now);
    if (elapsed < _settings.hover.sustainMs)
        return;

    Report(player, state, Kind::Hover,
           Acore::StringFormat("z={:.1f} ground={:.1f} height={:.1f} sustained={}ms map={}", z, ground, z - ground,
                               elapsed, player->GetMapId()),
           1.0);
    state.hoverStartMs = now;
}

void Manager::DetectSpellRate(Player* player, PlayerState& state, std::uint32_t now)
{
    if (!_settings.spellRate.enabled)
        return;

    if (state.castBucket.windowStart == 0)
        state.castBucket.windowStart = now;

    ++state.castBucket.count;
    std::uint32_t const elapsed = getMSTimeDiff(state.castBucket.windowStart, now);
    if (elapsed < 1000u)
        return;

    if (Rules::ExceedsRate(state.castBucket.count, elapsed, _settings.spellRate.maxCastsPerSecond))
    {
        Report(player, state, Kind::SpellRate,
               Acore::StringFormat("casts={} window={}ms limit={}", state.castBucket.count, elapsed,
                                   _settings.spellRate.maxCastsPerSecond),
               1.0);
    }

    state.castBucket.windowStart = now;
    state.castBucket.count = 0;
}

void Manager::DetectSpellCooldown(Player* player, PlayerState& state, SpellInfo const* info, std::uint32_t now)
{
    if (!_settings.spellCooldown.enabled || info->MaxCharges > 0)
        return;

    if (info->RecoveryTime < _settings.spellCooldown.minCooldownMs)
        return;

    if (state.spellCooldowns.size() >= 256)
        state.spellCooldowns.clear();

    auto const it = state.spellCooldowns.find(info->Id);
    if (it != state.spellCooldowns.end())
    {
        std::uint32_t const sinceLast = getMSTimeDiff(it->second, now);
        double const floorMs = static_cast<double>(info->RecoveryTime) * std::max(_settings.spellCooldown.factor, 0.0f);
        if (static_cast<double>(sinceLast) < floorMs)
        {
            if (++state.cooldownStrikes >= std::max(_settings.spellCooldown.consecutiveCasts, 1u))
            {
                Report(player, state, Kind::SpellCooldown,
                       Acore::StringFormat("spell={} sinceLast={}ms cooldown={}ms", info->Id, sinceLast,
                                           info->RecoveryTime),
                       1.0);
                state.cooldownStrikes = 0;
            }
        }
        else
        {
            state.cooldownStrikes = 0;
        }
    }

    state.spellCooldowns[info->Id] = now;
}

void Manager::DetectPendingSpellCost(Player* player, PlayerState& state, std::uint32_t now)
{
    if (!state.pendingCost.active)
        return;

    std::uint32_t const elapsed = getMSTimeDiff(state.pendingCost.castMs, now);
    if (elapsed > AnticheatPowerCostWindowMs)
    {
        state.pendingCost.active = false;
        return;
    }

    std::int32_t const current = ReadPowerOfType(player, state.pendingCost.powerType);
    std::int32_t const paidThreshold = state.pendingCost.before - state.pendingCost.cost / 2;
    state.pendingCost.active = false;

    if (current <= paidThreshold)
        return;

    Report(player, state, Kind::SpellNoCost,
           Acore::StringFormat("spell={} cost={} before={} after={} power={} window={}ms",
                               state.pendingCost.spellId, state.pendingCost.cost, state.pendingCost.before, current,
                               state.pendingCost.powerType, elapsed),
           1.0);
}

void Manager::Cleanup(std::uint32_t now)
{
    if (_lastCleanupMs != 0 && getMSTimeDiff(_lastCleanupMs, now) < AnticheatCleanupIntervalMs)
        return;

    _lastCleanupMs = now;
    for (auto it = _states.begin(); it != _states.end();)
    {
        if (getMSTimeDiff(it->second.lastSeenMs, now) > AnticheatStateIdleMs)
            it = _states.erase(it);
        else
            ++it;
    }

    if (_accountBuckets.size() > AnticheatAccountBucketLimit)
        _accountBuckets.clear();

    for (auto it = _doorStates.begin(); it != _doorStates.end();)
    {
        if (getMSTimeDiff(it->second.lastSeenMs, now) > AnticheatStateIdleMs)
            it = _doorStates.erase(it);
        else
            ++it;
    }
}

void Manager::Report(Player* player, PlayerState& state, Kind kind, std::string const& detail, double score,
                     bool bypassCooldown)
{
    std::uint32_t const now = getMSTime();
    if (!bypassCooldown && state.lastReportMs != 0 &&
        getMSTimeDiff(state.lastReportMs, now) < _settings.reportCooldownSeconds * 1000u)
        return;

    if (!bypassCooldown)
        state.lastReportMs = now;
    if (!std::isfinite(score))
        score = 0.0;

    WorldSession* session = player->GetSession();
    std::uint32_t const accountId = session ? session->GetAccountId() : 0u;
    bool const bot = session != nullptr && IsBotAccount(accountId);
    Action action = bot ? Action::Log : ActionFor(kind);
    if (!bot && action != Action::Log && action != Action::Rollback && !_settings.punishEnable)
        action = Action::Log;

    LOG_DEBUG("anticheat", "detection={} account={} guid={} name={} map={} score={:.2f} bot={} action={} detail={}",
             KindName(kind), accountId, player->GetGUID().GetCounter(), player->GetName(), player->GetMapId(), score,
             bot ? 1 : 0, ActionName(action), detail);

    if (_settings.recordToDatabase)
        RecordToDatabase(player, kind, detail, score, action);

    if (!bot && action != Action::Log && action != Action::Rollback)
        ApplyAction(player, kind, action);
}

Action Manager::ActionFor(Kind kind) const
{
    switch (kind)
    {
        case Kind::Speed:
            return _settings.speed.action;
        case Kind::Teleport:
            return _settings.teleport.action;
        case Kind::Fly:
            return _settings.fly.action;
        case Kind::WaterWalk:
            return _settings.waterWalk.action;
        case Kind::Climb:
            return _settings.climb.action;
        case Kind::Hover:
            return _settings.hover.action;
        case Kind::UnderMap:
            return _settings.underMap.action;
        case Kind::SpellRate:
            return _settings.spellRate.action;
        case Kind::SpellCooldown:
            return _settings.spellCooldown.action;
        case Kind::SpellNoCost:
            return _settings.spellNoCost.action;
        case Kind::MovementAck:
            return _settings.movementAck.action;
        case Kind::OpcodeFlood:
            return _settings.opcodeFlood.action;
        case Kind::NoClip:
            return _settings.noClip.action;
        case Kind::DoorClip:
            return _settings.doorClip.action;
        default:
            return Action::Log;
    }
}

void Manager::ApplyAction(Player* player, Kind kind, Action action)
{
    switch (action)
    {
        case Action::Kick:
        {
            WorldSession* session = player->GetSession();
            if (session)
                session->KickPlayer(Acore::StringFormat("Anticheat: {}", KindName(kind)));
            break;
        }
        case Action::Ban:
            sBan->BanAccountByPlayerName(player->GetName(), _settings.banDuration,
                                         Acore::StringFormat("Anticheat: {}", KindName(kind)), "coa-anticheat");
            break;
        default:
            break;
    }
}

void Manager::RecordToDatabase(Player* player, Kind kind, std::string const& detail, double score, Action action)
{
    WorldSession* session = player->GetSession();
    std::uint32_t const accountId = session ? session->GetAccountId() : 0u;

    std::string sanitized;
    sanitized.reserve(detail.size());
    for (char const c : detail)
        sanitized.push_back((c == '\'' || c == '"' || c == '\\' || c == '\n' || c == '\r') ? ' ' : c);
    if (sanitized.size() > AnticheatDetailLimit)
        sanitized.resize(AnticheatDetailLimit);

    CharacterDatabase.Execute("INSERT INTO `coa_anticheat_log` (`account`, `guid`, `name`, `detection`, `action`, "
                              "`score`, `detail`) VALUES ({}, {}, '{}', '{}', '{}', {:.2f}, '{}')",
                              accountId, player->GetGUID().GetCounter(), player->GetName(), KindName(kind),
                              ActionName(action), score, sanitized);
}
}
