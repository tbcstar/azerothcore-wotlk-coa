/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionResourceQuery.h"

#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

#include <array>

namespace AscensionCompatData
{
namespace
{
constexpr std::size_t MaxClasses = MAX_CLASSES;

bool MatchesSpellRange(std::uint32_t spellId, std::uint32_t first, std::uint32_t last)
{
    if (!first && !last)
        return false;
    return spellId >= first && spellId <= last;
}

std::vector<ResourceChannel> const& EmptyChannels()
{
    static std::vector<ResourceChannel> const empty;
    return empty;
}

// Native channel beyond the player's primary bar. Ascension's Reaper keeps its
// Runic Power bar at a fixed power type rather than an aura stack.
ResourceChannel const ReaperRunicPowerChannel = {true, std::uint8_t(POWER_RUNIC_POWER), 0, "Runic Power"};
} // namespace

std::vector<ResourceChannel> const& GetResourceChannels(std::uint8_t classId)
{
    static std::array<std::vector<ResourceChannel>, MaxClasses> const channels = []
    {
        std::array<std::vector<ResourceChannel>, MaxClasses> built;
        for (ResourceDisplay const& display : ResourceDisplays)
        {
            if (display.ClassId >= MaxClasses)
                continue;
            built[display.ClassId].push_back(
                {false, 0, display.SpellId, display.Name});
        }

        if (CLASS_REAPER < MaxClasses)
        {
            std::vector<ResourceChannel>& reaper = built[CLASS_REAPER];
            reaper.insert(reaper.begin(), ReaperRunicPowerChannel);
        }

        return built;
    }();

    return classId < MaxClasses ? channels[classId] : EmptyChannels();
}

std::vector<ResourceRequirement> QueryAbilityResourceRequirements(
    std::uint8_t classId, std::uint32_t resolvedSpellId)
{
    std::vector<ResourceRequirement> requirements;
    for (ResourceCostRule const& rule : ResourceCostRules)
    {
        if (rule.ClassId != classId ||
            !MatchesSpellRange(resolvedSpellId, rule.FirstSpellId, rule.LastSpellId))
            continue;

        requirements.push_back({rule.ResourceSpellId, rule.Amount,
            rule.Consumption, 0, 0});
    }
    return requirements;
}

std::vector<ResourceGain> QueryAbilityResourceGains(
    std::uint8_t classId, std::uint32_t resolvedSpellId)
{
    std::vector<ResourceGain> gains;
    for (ResourceGainRule const& rule : ResourceGainRules)
    {
        if (rule.ClassId != classId ||
            !MatchesSpellRange(resolvedSpellId, rule.FirstSpellId, rule.LastSpellId))
            continue;

        gains.push_back({false, 0, rule.ResourceSpellId, rule.Amount,
            rule.Event, rule.RequiredAuraSpellId, rule.ForbiddenAuraSpellId,
            rule.ChancePercent});
    }

    for (NativePowerGainRule const& rule : NativePowerGainRules)
    {
        if (rule.ClassId != classId ||
            !MatchesSpellRange(resolvedSpellId, rule.FirstSpellId, rule.LastSpellId))
            continue;

        gains.push_back({true, rule.PowerType, 0, rule.InternalAmount,
            rule.Event, rule.RequiredAuraSpellId, rule.ForbiddenAuraSpellId,
            100});
    }

    return gains;
}

std::vector<AuraGate> QueryAbilityAuraGates(
    std::uint8_t /*classId*/, std::uint32_t resolvedSpellId)
{
    std::vector<AuraGate> gates;
    SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(resolvedSpellId);
    if (!spellInfo)
        return gates;

    // These are exactly the two caster-aura restrictions Spell::CheckCast already
    // enforces, exposed so a consumer can avoid a cast that is already doomed.
    if (spellInfo->CasterAuraSpell)
        gates.push_back({spellInfo->CasterAuraSpell, false});
    if (spellInfo->ExcludeCasterAuraSpell)
        gates.push_back({spellInfo->ExcludeCasterAuraSpell, true});

    return gates;
}

ResourceState QueryAuraResourceState(Player* bot, std::uint32_t auraSpellId)
{
    ResourceState state{0, 0, false};
    if (!bot || !auraSpellId)
        return state;

    if (Aura* aura = bot->GetAura(auraSpellId))
        state.Current = aura->GetStackAmount();

    for (ResourceDisplay const& display : ResourceDisplays)
    {
        if (display.SpellId != auraSpellId)
            continue;

        state.Maximum = display.DisplayMaximum;
        state.MaximumKnown = display.DisplayMaximum > 0;
        break;
    }

    return state;
}

std::uint32_t QueryMinionCapacityCost(Player* /*bot*/, std::uint32_t /*resolvedSpellId*/)
{
    // This fork's resource tables carry no minion-capacity cost rules; the
    // Necromancer summons limit themselves through their own spell data. Keep the
    // query honest instead of inventing a cost the server does not enforce.
    return 0;
}

MinionCapacityState QueryMinionCapacityState(Player* /*bot*/)
{
    // Advisory only: no summon tracker exists in this fork's core tables, so the
    // consumers must not treat this as a hard gate.
    return {0, 3};
}

} // namespace AscensionCompatData
