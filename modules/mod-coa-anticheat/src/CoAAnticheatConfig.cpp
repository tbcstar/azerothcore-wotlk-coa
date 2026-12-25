#include "CoAAnticheatConfig.h"

#include "Config.h"

#include <algorithm>

namespace CoAAnticheat
{
namespace
{
Action ReadAction(std::string const& key, Action fallback)
{
    std::uint32_t const value = sConfigMgr->GetOption<std::uint32_t>(key, static_cast<std::uint32_t>(fallback));
    if (value >= ActionCount)
        return Action::Log;

    return static_cast<Action>(value);
}

std::uint32_t ClampU32(std::uint32_t value, std::uint32_t low, std::uint32_t high)
{
    return std::clamp(value, low, high);
}

float ClampF(float value, float low, float high)
{
    if (value < low)
        return low;
    if (value > high)
        return high;

    return value;
}

void ClampSettings(Settings& settings)
{
    settings.loginGraceSeconds = ClampU32(settings.loginGraceSeconds, 0, 300);
    settings.teleportGraceSeconds = ClampU32(settings.teleportGraceSeconds, 0, 60);
    settings.reportCooldownSeconds = ClampU32(settings.reportCooldownSeconds, 0, 3600);

    settings.speed.tolerance = ClampF(settings.speed.tolerance, 0.0f, 2.0f);
    settings.speed.windowMs = ClampU32(settings.speed.windowMs, 500, 5000);
    settings.speed.maxGapMs = ClampU32(settings.speed.maxGapMs, 100, 5000);
    settings.speed.consecutiveWindows = ClampU32(settings.speed.consecutiveWindows, 1, 10);

    settings.teleport.minStepYards = ClampF(settings.teleport.minStepYards, 20.0f, 500.0f);
    settings.teleport.burstWindowMs = ClampU32(settings.teleport.burstWindowMs, 500, 10000);
    settings.teleport.minBurstJumps = ClampU32(settings.teleport.minBurstJumps, 1, 20);
    settings.teleport.airHeightYards = ClampF(settings.teleport.airHeightYards, 1.0f, 60.0f);

    settings.fly.minAirHeightYards = ClampF(settings.fly.minAirHeightYards, 1.0f, 50.0f);
    settings.fly.consecutivePackets = ClampU32(settings.fly.consecutivePackets, 2, 10);

    settings.waterWalk.consecutivePackets = ClampU32(settings.waterWalk.consecutivePackets, 2, 10);

    settings.climb.minRiseYards = ClampF(settings.climb.minRiseYards, 0.5f, 20.0f);
    settings.climb.maxHorizontalRatio = ClampF(settings.climb.maxHorizontalRatio, 0.05f, 2.0f);
    settings.climb.consecutivePackets = ClampU32(settings.climb.consecutivePackets, 2, 10);

    settings.hover.minHeightYards = ClampF(settings.hover.minHeightYards, 1.0f, 60.0f);
    settings.hover.sustainMs = ClampU32(settings.hover.sustainMs, 500, 60000);

    settings.underMap.tolerance = ClampF(settings.underMap.tolerance, 0.0f, 5.0f);

    settings.spellRate.maxCastsPerSecond = ClampU32(settings.spellRate.maxCastsPerSecond, 1, 50);

    settings.spellCooldown.minCooldownMs = ClampU32(settings.spellCooldown.minCooldownMs, 0, 60000);
    settings.spellCooldown.factor = ClampF(settings.spellCooldown.factor, 0.1f, 1.0f);
    settings.spellCooldown.consecutiveCasts = ClampU32(settings.spellCooldown.consecutiveCasts, 1, 10);

    settings.spellNoCost.minPowerCost = ClampU32(settings.spellNoCost.minPowerCost, 0, 1000);

    settings.movementAck.timeToleranceMs = ClampU32(settings.movementAck.timeToleranceMs, 200, 5000);
    settings.movementAck.maxMovesPerSecond = ClampU32(settings.movementAck.maxMovesPerSecond, 10, 200);

    settings.opcodeFlood.maxPacketsPerSecond = ClampU32(settings.opcodeFlood.maxPacketsPerSecond, 20, 2000);

    settings.noClip.minSegmentDistance = ClampF(settings.noClip.minSegmentDistance, 0.1f, 10.0f);
    settings.noClip.maxSegmentDistance = ClampF(settings.noClip.maxSegmentDistance, 1.0f, 100.0f);
    settings.noClip.maxSegmentMs = ClampU32(settings.noClip.maxSegmentMs, 100, 10000);
    settings.noClip.rayZOffset = ClampF(settings.noClip.rayZOffset, 0.0f, 3.0f);
    settings.noClip.modifyDistance = ClampF(settings.noClip.modifyDistance, -3.0f, 0.0f);
    settings.noClip.minRemainingDistance = ClampF(settings.noClip.minRemainingDistance, 0.1f, 10.0f);
    settings.noClip.rollbackCooldownMs = ClampU32(settings.noClip.rollbackCooldownMs, 100, 60000);

    settings.doorClip.halfWidthYards = ClampF(settings.doorClip.halfWidthYards, 0.5f, 10.0f);
    settings.doorClip.belowDoorYards = ClampF(settings.doorClip.belowDoorYards, 0.0f, 5.0f);
    settings.doorClip.aboveDoorYards = ClampF(settings.doorClip.aboveDoorYards, 0.5f, 15.0f);
    settings.doorClip.openGraceMs = ClampU32(settings.doorClip.openGraceMs, 0, 60000);
    settings.doorClip.minSegmentDistance = ClampF(settings.doorClip.minSegmentDistance, 0.05f, 5.0f);
    settings.doorClip.maxSegmentDistance = ClampF(settings.doorClip.maxSegmentDistance, 1.0f, 100.0f);
    settings.doorClip.rollbackCooldownMs = ClampU32(settings.doorClip.rollbackCooldownMs, 100, 60000);
}
}

char const* KindName(Kind kind)
{
    switch (kind)
    {
        case Kind::Speed:
            return "Speed";
        case Kind::Teleport:
            return "Teleport";
        case Kind::Fly:
            return "Fly";
        case Kind::WaterWalk:
            return "WaterWalk";
        case Kind::Climb:
            return "Climb";
        case Kind::Hover:
            return "Hover";
        case Kind::UnderMap:
            return "UnderMap";
        case Kind::SpellRate:
            return "SpellRate";
        case Kind::SpellCooldown:
            return "SpellCooldown";
        case Kind::SpellNoCost:
            return "SpellNoCost";
        case Kind::MovementAck:
            return "MovementAck";
        case Kind::OpcodeFlood:
            return "OpcodeFlood";
        case Kind::NoClip:
            return "NoClip";
        case Kind::DoorClip:
            return "DoorClip";
        default:
            return "Unknown";
    }
}

char const* ActionName(Action action)
{
    switch (action)
    {
        case Action::Kick:
            return "kick";
        case Action::Ban:
            return "ban";
        case Action::Rollback:
            return "rollback";
        default:
            return "log";
    }
}

void LoadSettings(Settings& settings)
{
    settings.enable = sConfigMgr->GetOption<bool>("CoA.Anticheat.Enable", settings.enable);
    settings.gmImmune = sConfigMgr->GetOption<bool>("CoA.Anticheat.GMImmune", settings.gmImmune);
    settings.botDetection = sConfigMgr->GetOption<bool>("CoA.Anticheat.BotDetection", settings.botDetection);
    settings.botAccountPrefix = sConfigMgr->GetOption<std::string>("CoA.Anticheat.BotAccountPrefix",
                                                               settings.botAccountPrefix);
    settings.loginGraceSeconds = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.LoginGraceSeconds",
                                                                     settings.loginGraceSeconds);
    settings.teleportGraceSeconds = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.TeleportGraceSeconds",
                                                                       settings.teleportGraceSeconds);
    settings.reportCooldownSeconds = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.ReportCooldownSeconds",
                                                                        settings.reportCooldownSeconds);
    settings.recordToDatabase = sConfigMgr->GetOption<bool>("CoA.Anticheat.RecordToDatabase",
                                                           settings.recordToDatabase);
    settings.punishEnable = sConfigMgr->GetOption<bool>("CoA.Anticheat.Punish.Enable", settings.punishEnable);
    settings.banDuration = sConfigMgr->GetOption<std::string>("CoA.Anticheat.Punish.BanDuration",
                                                             settings.banDuration);

    settings.speed.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.Speed.Enabled", settings.speed.enabled);
    settings.speed.tolerance = sConfigMgr->GetOption<float>("CoA.Anticheat.Speed.Tolerance", settings.speed.tolerance);
    settings.speed.windowMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Speed.WindowMs",
                                                                  settings.speed.windowMs);
    settings.speed.maxGapMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Speed.MaxGapMs",
                                                                  settings.speed.maxGapMs);
    settings.speed.consecutiveWindows = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.Speed.ConsecutiveWindows", settings.speed.consecutiveWindows);
    settings.speed.action = ReadAction("CoA.Anticheat.Speed.Action", settings.speed.action);

    settings.teleport.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.Teleport.Enabled",
                                                           settings.teleport.enabled);
    settings.teleport.minStepYards = sConfigMgr->GetOption<float>("CoA.Anticheat.Teleport.MinStepYards",
                                                                  settings.teleport.minStepYards);
    settings.teleport.burstWindowMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Teleport.BurstWindowMs",
                                                                          settings.teleport.burstWindowMs);
    settings.teleport.minBurstJumps = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Teleport.MinBurstJumps",
                                                                          settings.teleport.minBurstJumps);
    settings.teleport.airHeightYards = sConfigMgr->GetOption<float>("CoA.Anticheat.Teleport.AirHeightYards",
                                                                   settings.teleport.airHeightYards);
    settings.teleport.action = ReadAction("CoA.Anticheat.Teleport.Action", settings.teleport.action);

    settings.fly.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.Fly.Enabled", settings.fly.enabled);
    settings.fly.minAirHeightYards = sConfigMgr->GetOption<float>("CoA.Anticheat.Fly.MinAirHeightYards",
                                                                 settings.fly.minAirHeightYards);
    settings.fly.consecutivePackets = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Fly.ConsecutivePackets",
                                                                          settings.fly.consecutivePackets);
    settings.fly.action = ReadAction("CoA.Anticheat.Fly.Action", settings.fly.action);

    settings.waterWalk.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.WaterWalk.Enabled",
                                                             settings.waterWalk.enabled);
    settings.waterWalk.consecutivePackets = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.WaterWalk.ConsecutivePackets", settings.waterWalk.consecutivePackets);
    settings.waterWalk.action = ReadAction("CoA.Anticheat.WaterWalk.Action", settings.waterWalk.action);

    settings.climb.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.Climb.Enabled", settings.climb.enabled);
    settings.climb.minRiseYards = sConfigMgr->GetOption<float>("CoA.Anticheat.Climb.MinRiseYards",
                                                               settings.climb.minRiseYards);
    settings.climb.maxHorizontalRatio = sConfigMgr->GetOption<float>("CoA.Anticheat.Climb.MaxHorizontalRatio",
                                                                    settings.climb.maxHorizontalRatio);
    settings.climb.consecutivePackets = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Climb.ConsecutivePackets",
                                                                            settings.climb.consecutivePackets);
    settings.climb.action = ReadAction("CoA.Anticheat.Climb.Action", settings.climb.action);

    settings.hover.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.Hover.Enabled", settings.hover.enabled);
    settings.hover.minHeightYards = sConfigMgr->GetOption<float>("CoA.Anticheat.Hover.MinHeightYards",
                                                                 settings.hover.minHeightYards);
    settings.hover.sustainMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.Hover.SustainMs",
                                                                   settings.hover.sustainMs);
    settings.hover.action = ReadAction("CoA.Anticheat.Hover.Action", settings.hover.action);

    settings.underMap.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.UnderMap.Enabled",
                                                            settings.underMap.enabled);
    settings.underMap.tolerance = sConfigMgr->GetOption<float>("CoA.Anticheat.UnderMap.Tolerance",
                                                               settings.underMap.tolerance);
    settings.underMap.action = ReadAction("CoA.Anticheat.UnderMap.Action", settings.underMap.action);

    settings.spellRate.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.SpellRate.Enabled",
                                                             settings.spellRate.enabled);
    settings.spellRate.maxCastsPerSecond = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.SpellRate.MaxCastsPerSecond", settings.spellRate.maxCastsPerSecond);
    settings.spellRate.action = ReadAction("CoA.Anticheat.SpellRate.Action", settings.spellRate.action);

    settings.spellCooldown.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.SpellCooldown.Enabled",
                                                                 settings.spellCooldown.enabled);
    settings.spellCooldown.minCooldownMs = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.SpellCooldown.MinCooldownMs", settings.spellCooldown.minCooldownMs);
    settings.spellCooldown.factor = sConfigMgr->GetOption<float>("CoA.Anticheat.SpellCooldown.Factor",
                                                                 settings.spellCooldown.factor);
    settings.spellCooldown.consecutiveCasts = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.SpellCooldown.ConsecutiveCasts", settings.spellCooldown.consecutiveCasts);
    settings.spellCooldown.action = ReadAction("CoA.Anticheat.SpellCooldown.Action",
                                               settings.spellCooldown.action);

    settings.spellNoCost.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.SpellNoCost.Enabled",
                                                               settings.spellNoCost.enabled);
    settings.spellNoCost.minPowerCost = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.SpellNoCost.MinPowerCost",
                                                                             settings.spellNoCost.minPowerCost);
    settings.spellNoCost.action = ReadAction("CoA.Anticheat.SpellNoCost.Action", settings.spellNoCost.action);

    settings.movementAck.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.MovementAck.Enabled",
                                                               settings.movementAck.enabled);
    settings.movementAck.timeToleranceMs = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.MovementAck.TimeToleranceMs", settings.movementAck.timeToleranceMs);
    settings.movementAck.maxMovesPerSecond = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.MovementAck.MaxMovesPerSecond", settings.movementAck.maxMovesPerSecond);
    settings.movementAck.action = ReadAction("CoA.Anticheat.MovementAck.Action", settings.movementAck.action);

    settings.opcodeFlood.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.OpcodeFlood.Enabled",
                                                               settings.opcodeFlood.enabled);
    settings.opcodeFlood.maxPacketsPerSecond = sConfigMgr->GetOption<std::uint32_t>(
        "CoA.Anticheat.OpcodeFlood.MaxPacketsPerSecond", settings.opcodeFlood.maxPacketsPerSecond);
    settings.opcodeFlood.action = ReadAction("CoA.Anticheat.OpcodeFlood.Action", settings.opcodeFlood.action);

    settings.noClip.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.NoClip.Enabled", settings.noClip.enabled);
    settings.noClip.minSegmentDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.NoClip.MinSegmentDistance",
                                                                      settings.noClip.minSegmentDistance);
    settings.noClip.maxSegmentDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.NoClip.MaxSegmentDistance",
                                                                      settings.noClip.maxSegmentDistance);
    settings.noClip.maxSegmentMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.NoClip.MaxSegmentMs",
                                                                        settings.noClip.maxSegmentMs);
    settings.noClip.rayZOffset = sConfigMgr->GetOption<float>("CoA.Anticheat.NoClip.RayZOffset",
                                                               settings.noClip.rayZOffset);
    settings.noClip.modifyDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.NoClip.ModifyDistance",
                                                                   settings.noClip.modifyDistance);
    settings.noClip.minRemainingDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.NoClip.MinRemainingDistance",
                                                                         settings.noClip.minRemainingDistance);
    settings.noClip.rollbackCooldownMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.NoClip.RollbackCooldownMs",
                                                                              settings.noClip.rollbackCooldownMs);
    settings.noClip.action = ReadAction("CoA.Anticheat.NoClip.Action", settings.noClip.action);

    settings.doorClip.enabled = sConfigMgr->GetOption<bool>("CoA.Anticheat.DoorClip.Enabled", settings.doorClip.enabled);
    settings.doorClip.halfWidthYards = sConfigMgr->GetOption<float>("CoA.Anticheat.DoorClip.HalfWidthYards",
                                                                     settings.doorClip.halfWidthYards);
    settings.doorClip.belowDoorYards = sConfigMgr->GetOption<float>("CoA.Anticheat.DoorClip.BelowDoorYards",
                                                                     settings.doorClip.belowDoorYards);
    settings.doorClip.aboveDoorYards = sConfigMgr->GetOption<float>("CoA.Anticheat.DoorClip.AboveDoorYards",
                                                                     settings.doorClip.aboveDoorYards);
    settings.doorClip.openGraceMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.DoorClip.OpenGraceMs",
                                                                          settings.doorClip.openGraceMs);
    settings.doorClip.minSegmentDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.DoorClip.MinSegmentDistance",
                                                                         settings.doorClip.minSegmentDistance);
    settings.doorClip.maxSegmentDistance = sConfigMgr->GetOption<float>("CoA.Anticheat.DoorClip.MaxSegmentDistance",
                                                                         settings.doorClip.maxSegmentDistance);
    settings.doorClip.rollbackCooldownMs = sConfigMgr->GetOption<std::uint32_t>("CoA.Anticheat.DoorClip.RollbackCooldownMs",
                                                                                 settings.doorClip.rollbackCooldownMs);
    settings.doorClip.action = ReadAction("CoA.Anticheat.DoorClip.Action", settings.doorClip.action);

    ClampSettings(settings);
}
}
