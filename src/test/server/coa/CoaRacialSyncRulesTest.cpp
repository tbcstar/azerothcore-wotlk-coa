/*
 * This file is part of the CoA server component. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 */

#include "EsteriaRacials/CoaPlayerSettingsSource.h"
#include "EsteriaRacials/CoaRacialSyncRules.h"
#include <gtest/gtest.h>

namespace
{
    SkillLineAbilityEntry Ability(uint32 spell, uint32 skillLine, uint32 raceMask, uint32 classMask,
        uint32 minRank = 1, uint32 superseded = 0, uint32 acquire = SKILL_LINE_ABILITY_LEARNED_ON_SKILL_LEARN)
    {
        SkillLineAbilityEntry entry{};
        entry.ID = spell;
        entry.SkillLine = skillLine;
        entry.Spell = spell;
        entry.RaceMask = raceMask;
        entry.ClassMask = classMask;
        entry.MinSkillLineRank = minRank;
        entry.SupercededBySpell = superseded;
        entry.AcquireMethod = acquire;
        return entry;
    }

    constexpr uint32 SKILL_RACIAL_BLOODELF_ID = 756;
    constexpr uint32 SKILL_RACIAL_DRAENEI_ID = 760;
    constexpr uint32 SKILL_RACIAL_ORC_ID = 125;

    // Classic-class characters must keep their own race's racials even though the
    // CoA DBC class masks do not mention those classes at all.
    TEST(CoaRacialSyncRules, ClassicClassKeepsOwnRaceRacialsDespiteClassMask)
    {
        SkillLineAbilityEntry const arcaneAffinity = Ability(28877, SKILL_RACIAL_BLOODELF_ID, 0, 0xfffffa00);
        SkillLineAbilityEntry const arcaneTorrent = Ability(28730, SKILL_RACIAL_BLOODELF_ID, 0, 0x200);
        SkillLineAbilityEntry const energyVariant = Ability(814286, SKILL_RACIAL_BLOODELF_ID, 0, 0x62000);

        EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(arcaneAffinity, RACE_BLOODELF, CLASS_MAGE, false));
        EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(arcaneTorrent, RACE_BLOODELF, CLASS_MAGE, false));
        // A classic class never receives an Ascension class variant.
        EXPECT_FALSE(CoaRacialSyncRules::KeepsVanillaRacial(energyVariant, RACE_BLOODELF, CLASS_MAGE, false));
    }

    // Ascension classes keep the class-mask negotiation, so the wrong variant of a
    // racial cannot be handed out.
    TEST(CoaRacialSyncRules, AscensionClassStillHonoursClassMask)
    {
        SkillLineAbilityEntry const arcaneTorrent = Ability(28730, SKILL_RACIAL_BLOODELF_ID, 0, 0x200);
        SkillLineAbilityEntry const energyVariant = Ability(814286, SKILL_RACIAL_BLOODELF_ID, 0, 0x62000);

        EXPECT_FALSE(CoaRacialSyncRules::KeepsVanillaRacial(arcaneTorrent, RACE_BLOODELF, CLASS_BARBARIAN, true));
        EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(energyVariant, RACE_BLOODELF, CLASS_BARBARIAN, true));
    }

    // Draenei rank-2 entries are not wanted, but they are still own-race spells and
    // must not be removed on login (and then never re-granted).
    TEST(CoaRacialSyncRules, OwnRaceSpellIsProtectedFromForeignRemoval)
    {
        SkillLineAbilityEntry const giftRank2 = Ability(28878, SKILL_RACIAL_DRAENEI_ID, 0, 0x200);

        EXPECT_TRUE(CoaRacialSyncRules::IsOwnRaceAbility(giftRank2, RACE_DRAENEI));
        EXPECT_FALSE(CoaRacialSyncRules::IsOwnRaceAbility(giftRank2, RACE_BLOODELF));
    }

    TEST(CoaRacialSyncRules, OtherRaceSkillLineIsForeign)
    {
        SkillLineAbilityEntry const bloodFury = Ability(20549, SKILL_RACIAL_ORC_ID, 0, 0);

        EXPECT_FALSE(CoaRacialSyncRules::IsOwnRaceAbility(bloodFury, RACE_BLOODELF));
        EXPECT_TRUE(CoaRacialSyncRules::IsOwnRaceAbility(bloodFury, RACE_ORC));
    }

    TEST(CoaRacialSyncRules, RaceMaskExcludesOtherRaces)
    {
        SkillLineAbilityEntry const bloodElfOnly = Ability(822, SKILL_RACIAL_BLOODELF_ID, 1u << (RACE_BLOODELF - 1), 0);

        EXPECT_TRUE(CoaRacialSyncRules::IsOwnRaceAbility(bloodElfOnly, RACE_BLOODELF));
        EXPECT_FALSE(CoaRacialSyncRules::IsOwnRaceAbility(bloodElfOnly, RACE_DRAENEI));
    }

    // Ranked or superseded entries never enter the wanted set, for any class.
    TEST(CoaRacialSyncRules, RankedAndSupersededEntriesAreNotWanted)
    {
        SkillLineAbilityEntry const ranked = Ability(28878, SKILL_RACIAL_DRAENEI_ID, 0, 0, 2);
        SkillLineAbilityEntry const superseded = Ability(59542, SKILL_RACIAL_DRAENEI_ID, 0, 0, 1, 59543);
        SkillLineAbilityEntry const passive = Ability(28875, SKILL_RACIAL_DRAENEI_ID, 0, 0);

        EXPECT_FALSE(CoaRacialSyncRules::KeepsVanillaRacial(ranked, RACE_DRAENEI, CLASS_MAGE, false));
        EXPECT_FALSE(CoaRacialSyncRules::KeepsVanillaRacial(superseded, RACE_DRAENEI, CLASS_MAGE, false));
        EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(passive, RACE_DRAENEI, CLASS_MAGE, false));
    }

    // A second pass over the same entries yields the same wanted set: the login
    // sync becomes idempotent once own-race spells are no longer removed.
    TEST(CoaRacialSyncRules, WantedSetIsStableAcrossRepeatedPasses)
    {
        SkillLineAbilityEntry const arcaneAffinity = Ability(28877, SKILL_RACIAL_BLOODELF_ID, 0, 0xfffffa00);
        SkillLineAbilityEntry const arcaneTorrent = Ability(28730, SKILL_RACIAL_BLOODELF_ID, 0, 0x200);

        for (int pass = 0; pass < 3; ++pass)
        {
            EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(arcaneAffinity, RACE_BLOODELF, CLASS_MAGE, false));
            EXPECT_TRUE(CoaRacialSyncRules::KeepsVanillaRacial(arcaneTorrent, RACE_BLOODELF, CLASS_MAGE, false));
        }
    }
}

// The saddlebag flag gates a one-shot grant. It only survives a relog when the
// settings source is in the mandatory "core." namespace, because
// Player::_LoadCharacterSettings/_SavePlayerSettings skip every other source while
// EnablePlayerSettings is 0 (its default, and the value the servers run with).
TEST(CoaPlayerSettingsSource, EsteriaRacialsSourceSurvivesRelogWithPlayerSettingsDisabled)
{
    EXPECT_TRUE(CoaPlayerSettingsSource::IsMandatory(CoaPlayerSettingsSource::EsteriaRacials));
    EXPECT_FALSE(CoaPlayerSettingsSource::IsMandatory("race_racials"));
    EXPECT_STREQ(CoaPlayerSettingsSource::EsteriaRacials, "core.race_racials");
}
