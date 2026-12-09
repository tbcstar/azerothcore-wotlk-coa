#ifndef ASCENSION_RESOURCE_QUERY_H
#define ASCENSION_RESOURCE_QUERY_H

/*
 * Read-only compatibility queries over the Ascension custom resource tables
 * (AscensionCustomResourceData.h) and the live player state that drives them.
 *
 * This is a thin projection, not a second rules engine: the data comes from the
 * same arrays that AscensionResourceService::CheckCast/OnSpellCast enforce, so a
 * consumer (for example a bot AI deciding whether it can afford a cast) sees
 * exactly what the server would allow, never an approximation.
 */

#include "AscensionCustomResourceData.h"

#include <cstdint>
#include <vector>

class Player;

namespace AscensionCompatData
{
// One live, queryable resource bar the player owns: either a native power bar
// (Runic Power for Reaper) or an aura-stack resource (Demonfire, Static, ...).
struct ResourceChannel
{
    bool IsNative;
    std::uint8_t NativePowerType;
    std::uint32_t AuraSpellId;
    char const* Name;
};

// Current/maximum of one resource channel. MaximumKnown is false when the
// resource has no table-declared display cap, so callers do not treat a zero
// maximum as "full".
struct ResourceState
{
    std::uint32_t Current;
    std::uint32_t Maximum;
    bool MaximumKnown;
};

// Necromancer-style minion-capacity economy: a live active-summon counter
// rather than an aura stack or a power bar.
struct MinionCapacityState
{
    std::uint32_t Current;
    std::uint32_t Maximum;
};

// One custom-resource requirement of a spell, mirroring ResourceCostRule.
struct ResourceRequirement
{
    std::uint32_t ResourceSpellId;
    std::int32_t Amount;
    ResourceConsumption Consumption;
    std::uint32_t RequiredAuraSpellId;
    std::uint32_t ForbiddenAuraSpellId;
};

// One custom-resource grant of a spell, mirroring ResourceGainRule and
// NativePowerGainRule. A native grant carries NativePowerType and leaves
// ResourceSpellId unused.
struct ResourceGain
{
    bool IsNative;
    std::uint8_t NativePowerType;
    std::uint32_t ResourceSpellId;
    std::int32_t Amount;
    ResourceGainEvent Event;
    std::uint32_t RequiredAuraSpellId;
    std::uint32_t ForbiddenAuraSpellId;
    std::uint8_t ChancePercent;
};

// A pure aura-presence/absence gate of a spell.
struct AuraGate
{
    std::uint32_t AuraSpellId;
    bool RequireAbsent;
};

// Every resource channel the class can have. Returned by reference to a cache
// built once per class.
std::vector<ResourceChannel> const& GetResourceChannels(std::uint8_t classId);

// Spell requirements from ResourceCostRules.
std::vector<ResourceRequirement> QueryAbilityResourceRequirements(std::uint8_t classId, std::uint32_t resolvedSpellId);

// Spell grants from ResourceGainRules and NativePowerGainRules.
std::vector<ResourceGain> QueryAbilityResourceGains(std::uint8_t classId, std::uint32_t resolvedSpellId);

// Aura gates of a spell, taken from its SpellInfo caster-aura restrictions.
std::vector<AuraGate> QueryAbilityAuraGates(std::uint8_t classId, std::uint32_t resolvedSpellId);

// Live aura-stack channel state of one player.
ResourceState QueryAuraResourceState(Player* bot, std::uint32_t auraSpellId);

// Minion-capacity cost of a spell; 0 when the spell costs no capacity.
std::uint32_t QueryMinionCapacityCost(Player* bot, std::uint32_t resolvedSpellId);

// Live minion-capacity state of one player.
MinionCapacityState QueryMinionCapacityState(Player* bot);

} // namespace AscensionCompatData

#endif // ASCENSION_RESOURCE_QUERY_H
