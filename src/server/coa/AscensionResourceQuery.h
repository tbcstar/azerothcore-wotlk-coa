#ifndef ASCENSION_RESOURCE_QUERY_H
#define ASCENSION_RESOURCE_QUERY_H

#include "AscensionCustomResourceData.h"

#include <cstdint>
#include <vector>

class Player;

namespace AscensionCompatData
{
struct ResourceChannel
{
    bool IsNative;
    std::uint8_t NativePowerType;
    std::uint32_t AuraSpellId;
    char const* Name;
};

struct ResourceState
{
    std::uint32_t Current;
    std::uint32_t Maximum;
    bool MaximumKnown;
};

struct MinionCapacityState
{
    std::uint32_t Current;
    std::uint32_t Maximum;
};

struct ResourceRequirement
{
    std::uint32_t ResourceSpellId;
    std::int32_t Amount;
    ResourceConsumption Consumption;
    std::uint32_t RequiredAuraSpellId;
    std::uint32_t ForbiddenAuraSpellId;
};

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

struct AuraGate
{
    std::uint32_t AuraSpellId;
    bool RequireAbsent;
};

std::vector<ResourceChannel> const& GetResourceChannels(std::uint8_t classId);

std::vector<ResourceRequirement> QueryAbilityResourceRequirements(std::uint8_t classId, std::uint32_t resolvedSpellId);

std::vector<ResourceGain> QueryAbilityResourceGains(std::uint8_t classId, std::uint32_t resolvedSpellId);

std::vector<AuraGate> QueryAbilityAuraGates(std::uint8_t classId, std::uint32_t resolvedSpellId);

ResourceState QueryAuraResourceState(Player* bot, std::uint32_t auraSpellId);

std::uint32_t QueryMinionCapacityCost(Player* bot, std::uint32_t resolvedSpellId);

MinionCapacityState QueryMinionCapacityState(Player* bot);

}

#endif
