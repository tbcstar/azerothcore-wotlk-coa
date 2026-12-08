#include "AscensionRacialAbilities.h"
#include "CoaCustomRacials.h"
#include "DBCEnums.h"
#include "DBCStores.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellMgr.h"

#include <algorithm>
#include <array>
#include <unordered_set>
#include <vector>

namespace
{
    constexpr std::array<uint32, 12> VanillaRacialSkillLines =
    {
        101, 124, 125, 126, 220, 733, 753, 754, 756, 760, 11125, 11760
    };

    bool IsOnVanillaRacialSkillLine(uint32 spellId)
    {
        auto bounds = sSpellMgr->GetSkillLineAbilityMapBounds(spellId);
        for (auto itr = bounds.first; itr != bounds.second; ++itr)
            if (IsCoaVanillaRacialSkill(itr->second->SkillLine))
                return true;
        return false;
    }

    bool IsOnSkillLine(uint32 spellId, uint32 skillId)
    {
        auto bounds = sSpellMgr->GetSkillLineAbilityMapBounds(spellId);
        for (auto itr = bounds.first; itr != bounds.second; ++itr)
            if (itr->second->SkillLine == skillId)
                return true;
        return false;
    }

    bool RaceKeepsVanillaRacial(SkillLineAbilityEntry const* ability, uint8 raceId, uint8 classId)
    {
        if (!ability || !raceId || !classId)
            return false;
        if (AscensionRacialAbilities::GetRace(ability->SkillLine) != raceId)
            return false;

        return ability->AcquireMethod == SKILL_LINE_ABILITY_LEARNED_ON_SKILL_LEARN &&
            ability->MinSkillLineRank <= 1 && !ability->SupercededBySpell &&
            (!ability->RaceMask || (ability->RaceMask & (uint32(1) << (raceId - 1)))) &&
            (AscensionRacialAbilities::IsClassVariantOutsideDbcMask(ability->Spell, classId) ||
                !ability->ClassMask || (ability->ClassMask & (uint32(1) << (classId - 1))));
    }

    std::unordered_set<uint32> CollectRaceRacials(Player* player, uint8 raceId)
    {
        std::unordered_set<uint32> wanted;

        if (CoaCustomRacial const* own = GetCoaCustomRacial(raceId))
        {
            for (uint32 spellId : own->Spells)
                if (spellId)
                    wanted.insert(spellId);
            return wanted;
        }

        uint8 const classId = player->getClass();
        for (uint32 i = 0; i < sSkillLineAbilityStore.GetNumRows(); ++i)
        {
            SkillLineAbilityEntry const* ability = sSkillLineAbilityStore.LookupEntry(i);
            if (RaceKeepsVanillaRacial(ability, raceId, classId))
                wanted.insert(ability->Spell);
        }
        return wanted;
    }

    uint32 RemoveForeignRacials(Player* player, std::unordered_set<uint32> const& wanted)
    {
        std::vector<uint32> stale;
        for (auto const& [spellId, spell] : player->GetSpellMap())
        {
            if (!spell || spell->State == PLAYERSPELL_REMOVED || wanted.count(spellId))
                continue;
            if (IsCoaManagedRacialSpell(spellId) || IsOnVanillaRacialSkillLine(spellId))
                stale.push_back(spellId);
        }

        for (uint32 spellId : stale)
            player->removeSpell(spellId, SPEC_MASK_ALL, false);

        return uint32(stale.size());
    }

    uint32 GrantMissingRacials(Player* player, std::unordered_set<uint32> const& wanted)
    {
        uint32 learned = 0;
        for (uint32 spellId : wanted)
            if (!player->HasSpell(spellId) && sSpellMgr->GetSpellInfo(spellId))
            {
                player->learnSpell(spellId, false);
                ++learned;
            }
        return learned;
    }

    void SyncVanillaRacialSkillLines(Player* player, std::unordered_set<uint32> const& wanted)
    {
        for (uint32 skillId : VanillaRacialSkillLines)
        {
            bool const owned = std::any_of(wanted.begin(), wanted.end(),
                [skillId](uint32 spellId) { return IsOnSkillLine(spellId, skillId); });
            if (!owned)
            {
                if (player->HasSkill(skillId))
                    player->SetSkill(uint16(skillId), 0, 0, 0);
            }
            else if (!player->GetSkillValue(skillId))
            {
                player->SetSkill(uint16(skillId), 0, 1, 1);
            }
        }
    }

    class CoaRacialSync final : public PlayerScript
    {
    public:
        CoaRacialSync() : PlayerScript("CoaRacialSync", { PLAYERHOOK_ON_LOGIN }) { }

        void OnPlayerLogin(Player* player) override
        {
            uint8 const raceId = player->getRace(true);
            if (!raceId)
                return;

            std::unordered_set<uint32> const wanted = CollectRaceRacials(player, raceId);
            if (wanted.empty() && raceId <= RACE_DRAENEI)
                return;

            uint32 const removed = RemoveForeignRacials(player, wanted);
            uint32 const learned = GrantMissingRacials(player, wanted);
            SyncVanillaRacialSkillLines(player, wanted);

            if (removed || learned)
                LOG_INFO("entities.player", "CoaRacialSync: {} (race {}): wanted {}, removed {}, learned {}",
                    player->GetName(), uint32(raceId), wanted.size(), removed, learned);
        }
    };
}

void AddSC_CoaEsteriaRacials()
{
    LOG_INFO("server.loading", "CoaRacialSyncDIAG: AddSC called");
    new CoaRacialSync();
}
