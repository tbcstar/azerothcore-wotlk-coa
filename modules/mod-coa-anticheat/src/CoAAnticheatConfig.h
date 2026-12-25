#ifndef MOD_COA_ANTICHEAT_CONFIG_H
#define MOD_COA_ANTICHEAT_CONFIG_H

#include <cstddef>
#include <cstdint>
#include <string>

namespace CoAAnticheat
{
enum class Action : std::uint8_t
{
    Log = 0,
    Kick = 1,
    Ban = 2,
    Rollback = 3
};

enum class Kind : std::uint8_t
{
    Speed = 0,
    Teleport,
    Fly,
    WaterWalk,
    Climb,
    Hover,
    UnderMap,
    SpellRate,
    SpellCooldown,
    SpellNoCost,
    MovementAck,
    OpcodeFlood,
    NoClip,
    DoorClip,
    Count
};

inline constexpr std::size_t KindCount = static_cast<std::size_t>(Kind::Count);
inline constexpr std::size_t ActionCount = 4;

char const* KindName(Kind kind);
char const* ActionName(Action action);

struct SpeedSettings
{
    bool enabled{true};
    float tolerance{0.35f};
    std::uint32_t windowMs{1000};
    std::uint32_t maxGapMs{2000};
    std::uint32_t consecutiveWindows{2};
    Action action{Action::Log};
};

struct TeleportSettings
{
    bool enabled{true};
    float minStepYards{120.0f};
    std::uint32_t burstWindowMs{10000};
    std::uint32_t minBurstJumps{2};
    float airHeightYards{8.0f};
    Action action{Action::Log};
};

struct FlySettings
{
    bool enabled{true};
    float minAirHeightYards{6.0f};
    std::uint32_t consecutivePackets{2};
    Action action{Action::Log};
};

struct WaterWalkSettings
{
    bool enabled{true};
    std::uint32_t consecutivePackets{3};
    Action action{Action::Log};
};

struct ClimbSettings
{
    bool enabled{true};
    float minRiseYards{2.5f};
    float maxHorizontalRatio{0.6f};
    std::uint32_t consecutivePackets{3};
    Action action{Action::Log};
};

struct HoverSettings
{
    bool enabled{true};
    float minHeightYards{8.0f};
    std::uint32_t sustainMs{4000};
    Action action{Action::Log};
};

struct UnderMapSettings
{
    bool enabled{true};
    float tolerance{2.0f};
    Action action{Action::Log};
};

struct SpellRateSettings
{
    bool enabled{true};
    std::uint32_t maxCastsPerSecond{8};
    Action action{Action::Log};
};

struct SpellCooldownSettings
{
    bool enabled{false};
    std::uint32_t minCooldownMs{5000};
    float factor{0.5f};
    std::uint32_t consecutiveCasts{2};
    Action action{Action::Log};
};

struct SpellNoCostSettings
{
    bool enabled{true};
    std::uint32_t minPowerCost{5};
    Action action{Action::Log};
};

struct MovementAckSettings
{
    bool enabled{true};
    std::uint32_t timeToleranceMs{2000};
    std::uint32_t maxMovesPerSecond{120};
    Action action{Action::Log};
};

struct OpcodeFloodSettings
{
    bool enabled{true};
    std::uint32_t maxPacketsPerSecond{250};
    Action action{Action::Log};
};

struct NoClipSettings
{
    bool enabled{true};
    float minSegmentDistance{0.5f};
    float maxSegmentDistance{35.0f};
    std::uint32_t maxSegmentMs{2000};
    float rayZOffset{1.0f};
    float modifyDistance{-0.5f};
    float minRemainingDistance{1.0f};
    std::uint32_t rollbackCooldownMs{1500};
    Action action{Action::Rollback};
};

struct DoorClipSettings
{
    bool enabled{true};
    float halfWidthYards{2.0f};
    float belowDoorYards{1.0f};
    float aboveDoorYards{4.5f};
    std::uint32_t openGraceMs{8000};
    float minSegmentDistance{0.25f};
    float maxSegmentDistance{35.0f};
    std::uint32_t rollbackCooldownMs{1500};
    Action action{Action::Rollback};
};

struct Settings
{
    bool enable{true};
    bool gmImmune{true};
    bool botDetection{false};
    std::string botAccountPrefix{"rndbot"};
    std::uint32_t loginGraceSeconds{20};
    std::uint32_t teleportGraceSeconds{6};
    std::uint32_t reportCooldownSeconds{30};
    bool recordToDatabase{true};
    bool punishEnable{false};
    std::string banDuration{"1d"};
    SpeedSettings speed;
    TeleportSettings teleport;
    FlySettings fly;
    WaterWalkSettings waterWalk;
    ClimbSettings climb;
    HoverSettings hover;
    UnderMapSettings underMap;
    SpellRateSettings spellRate;
    SpellCooldownSettings spellCooldown;
    SpellNoCostSettings spellNoCost;
    MovementAckSettings movementAck;
    OpcodeFloodSettings opcodeFlood;
    NoClipSettings noClip;
    DoorClipSettings doorClip;
};

void LoadSettings(Settings& settings);
}

#endif
