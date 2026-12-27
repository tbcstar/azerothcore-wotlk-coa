#ifndef MOD_COA_ANTICHEAT_MGR_H
#define MOD_COA_ANTICHEAT_MGR_H

#include "CoAAnticheatConfig.h"
#include "ObjectGuid.h"

#include <cstdint>
#include <mutex>
#include <string>
#include <unordered_map>

class Map;
class GameObject;
class Player;
class Spell;
class SpellInfo;
class WorldPacket;
class WorldSession;
struct MovementInfo;

namespace CoAAnticheat
{
struct PendingCost
{
    bool active{false};
    std::uint32_t castMs{0};
    std::int32_t before{0};
    std::int32_t cost{0};
    std::uint32_t powerType{0};
    std::uint32_t spellId{0};
};

struct RateBucket
{
    std::uint32_t windowStart{0};
    std::uint32_t count{0};
};

struct DoorState
{
    bool closed{false};
    std::uint32_t closedMs{0};
    std::uint32_t openMs{0};
    std::uint32_t lastSeenMs{0};
};

struct PlayerState
{
    std::uint32_t lastServerMs{0};
    std::uint32_t lastClientMs{0};
    std::uint32_t lastSeenMs{0};
    std::uint32_t lastOpcode{0};
    std::uint32_t moveFlags{0};
    float lastX{0.0f};
    float lastY{0.0f};
    float lastZ{0.0f};
    float lastO{0.0f};
    float windowDistance{0.0f};
    std::uint32_t windowMs{0};
    std::uint32_t overspeedWindows{0};
    std::uint32_t flyWindows{0};
    std::uint32_t waterWalkWindows{0};
    std::uint32_t climbWindows{0};
    std::uint32_t ackStrikes{0};
    std::uint32_t teleportJumps{0};
    std::uint32_t lastTeleportMs{0};
    std::uint32_t hoverStartMs{0};
    std::uint32_t loginGraceUntil{0};
    std::uint32_t teleportGraceUntil{0};
    std::uint32_t lastReportMs{0};
    std::uint32_t cooldownStrikes{0};
    RateBucket moveBucket;
    RateBucket castBucket;
    std::unordered_map<std::uint32_t, std::uint32_t> spellCooldowns;
    PendingCost pendingCost;
    bool serverCanFly{false};
    bool hasSafePosition{false};
    float safeX{0.0f};
    float safeY{0.0f};
    float safeZ{0.0f};
    float safeO{0.0f};
    bool rollbackPending{false};
    float rollbackX{0.0f};
    float rollbackY{0.0f};
    float rollbackZ{0.0f};
    float rollbackO{0.0f};
    std::uint32_t lastRollbackLogMs{0};
};

class Manager
{
public:
    static Manager& Instance();

    void LoadConfig();

    void OnPlayerLogin(Player* player);
    void OnPlayerLogout(Player* player);
    void OnPlayerUpdate(Player* player, std::uint32_t diff);
    void OnPlayerMove(Player* player, MovementInfo const& movementInfo, std::uint32_t opcode);
    void OnPlayerSpellCast(Player* player, Spell* spell);
    void OnPacketReceived(WorldSession* session, WorldPacket const& packet);
    void SetServerCanFly(Player* player, bool apply);
    void OnGameObjectStateChanged(GameObject* go, std::uint32_t state);

    Settings const& GetSettings() const { return _settings; }

private:
    Manager() = default;

    PlayerState& StateFor(Player* player);
    bool IsExempt(Player* player, PlayerState const& state, std::uint32_t now) const;
    bool IsBotAccount(std::uint32_t accountId) const;
    void Report(Player* player, PlayerState& state, Kind kind, std::string const& detail, double score,
                bool bypassCooldown = false);
    void ApplyAction(Player* player, Kind kind, Action action);
    void RecordToDatabase(Player* player, Kind kind, std::string const& detail, double score, Action action);
    Action ActionFor(Kind kind) const;
    void RememberMove(PlayerState& state, MovementInfo const& movementInfo, std::uint32_t now, float x, float y,
                      float z, std::uint32_t opcode);
    void RememberSafePosition(PlayerState& state, float x, float y, float z, float o);
    bool HandleClipViolation(Player* player, PlayerState& state, Kind kind, std::string const& detail,
                             std::uint32_t now, std::uint32_t cooldownMs);
    bool DetectClipping(Player* player, PlayerState& state, Map* map, MovementInfo const& movementInfo,
                        std::uint32_t now, float x, float y, float z, float distance, std::uint32_t dt);
    bool DetectDoorClip(Player* player, PlayerState& state, float fromX, float fromY, float fromZ, float toX,
                        float toY, float toZ, std::uint32_t segmentStartMs, std::uint32_t now,
                        std::string& detail);
    bool DetectNoClip(Player* player, Map* map, PlayerState& state, MovementInfo const& movementInfo, float fromX,
                      float fromY, float fromZ, float toX, float toY, float toZ, std::uint32_t dt,
                      std::string& detail) const;
    bool IsDoorRecentlyOpened(std::uint64_t guid, std::uint32_t now) const;

    void DetectSpeed(Player* player, PlayerState& state, MovementInfo const& movementInfo);
    void DetectUnderMap(Player* player, PlayerState& state, Map* map, float x, float y, float z);
    bool DetectTeleport(Player* player, PlayerState& state, std::uint32_t now, MovementInfo const& movementInfo,
                        float distance, float x, float y, float z);
    void DetectFly(Player* player, PlayerState& state, MovementInfo const& movementInfo, float x, float y, float z);
    void DetectWaterWalk(Player* player, PlayerState& state, MovementInfo const& movementInfo);
    void DetectClimb(Player* player, PlayerState& state, MovementInfo const& movementInfo, float dz, float horizontal);
    void DetectMovementAck(Player* player, PlayerState& state, MovementInfo const& movementInfo, std::uint32_t now);
    void DetectHover(Player* player, PlayerState& state, std::uint32_t now);
    void DetectSpellRate(Player* player, PlayerState& state, std::uint32_t now);
    void DetectSpellCooldown(Player* player, PlayerState& state, SpellInfo const* info, std::uint32_t now);
    void DetectPendingSpellCost(Player* player, PlayerState& state, std::uint32_t now);
    void Cleanup(std::uint32_t now);

    Settings _settings;
    bool _loaded{false};
    std::uint32_t _lastCleanupMs{0};
    // Script hooks reach this singleton from the map update threads and from the world thread at
    // the same time; every container below is guarded by this lock.
    std::recursive_mutex _mutex;
    std::unordered_map<ObjectGuid::LowType, PlayerState> _states;
    mutable std::unordered_map<std::uint32_t, bool> _botAccounts;
    std::unordered_map<std::uint32_t, RateBucket> _accountBuckets;
    std::unordered_map<std::uint64_t, DoorState> _doorStates;
};
}

#endif
