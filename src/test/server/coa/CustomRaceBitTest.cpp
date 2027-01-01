/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "CoACustomRaces.h"
#include <gtest/gtest.h>

namespace
{
    // The 32-bit alias bit every ported race already owned before the shift was made defined.
    // This table is the contract with the client data and the SQL rows that rely on the alias,
    // so a change here has to come with a matching data change.
    struct AliasCase
    {
        uint8 Race;
        uint32 Bit;
    };

    constexpr AliasCase AliasTable[] =
    {
        { 48, 0x00008000u },  // 16
        { 49, 0x00010000u },  // 17
        { 55, 0x00400000u },  // 23
        { 59, 0x04000000u },  // 27
        { 62, 0x20000000u },  // 30
        { 63, 0x40000000u },  // 31
        { 66, 0x00000002u },  // 2
        { 67, 0x00000004u },  // 3
        { 68, 0x00000008u },  // 4
        { 69, 0x00000010u },  // 5
        { 70, 0x00000020u },  // 6
        { 71, 0x00000040u },  // 7
        { 74, 0x00000200u },  // 10
        { 80, 0x00008000u },  // 16
        { 81, 0x00010000u },  // 17
        { 105, 0x00000100u }  // 9
    };

    // Every race id above 32 must land on exactly one bit of the 32-bit mask, never outside it.
    TEST(CustomRaceBit, EveryRaceAboveThirtyTwoStaysInsideThe32BitMask)
    {
        for (uint32 race = 33; race <= 110; ++race)
        {
            uint32 const bit = CoACustomRaces::QuestRaceBit(uint8(race));
            EXPECT_NE(0u, bit) << "race " << race;
            EXPECT_EQ(0u, bit & (bit - 1)) << "race " << race;
            EXPECT_EQ(1u << ((race - 1) % 32), bit) << "race " << race;
        }
    }

    // The ported races keep the alias targets the data was built against.
    TEST(CustomRaceBit, AliasTargetsAreUnchangedForEveryPortedRace)
    {
        for (AliasCase const& alias : AliasTable)
        {
            EXPECT_EQ(alias.Bit, CoACustomRaces::QuestRaceBit(alias.Race)) << "race " << uint32(alias.Race);
            EXPECT_EQ(1u << ((alias.Race - 1) % 32), CoACustomRaces::QuestRaceBit(alias.Race))
                << "race " << uint32(alias.Race);
        }
    }

    // Races that fit the mask keep the plain race - 1 bit.
    TEST(CustomRaceBit, RacesUpToThirtyTwoKeepTheirOwnBit)
    {
        for (uint32 race = 1; race <= 32; ++race)
            EXPECT_EQ(1u << (race - 1), CoACustomRaces::QuestRaceBit(uint8(race))) << "race " << race;
    }

    // A borrowed quest mask must never combine Alliance and Horde bits. The Thalassian Alliance
    // races used to borrow the Blood Elf bit, which let them accept Horde-only quests and both
    // versions of shared faction rewards.
    TEST(CustomRaceQuestMask, NoRaceMixesAllianceAndHordeBits)
    {
        uint32 const allianceBits = CoACustomRaces::QUEST_RACE_HUMAN | CoACustomRaces::QUEST_RACE_DWARF |
            CoACustomRaces::QUEST_RACE_NIGHT_ELF | CoACustomRaces::QUEST_RACE_GNOME | CoACustomRaces::QUEST_RACE_DRAENEI;
        uint32 const hordeBits = CoACustomRaces::QUEST_RACE_ORC | CoACustomRaces::QUEST_RACE_UNDEAD |
            CoACustomRaces::QUEST_RACE_TAUREN | CoACustomRaces::QUEST_RACE_TROLL | CoACustomRaces::QUEST_RACE_BLOOD_ELF;
        for (uint32 race = 1; race <= 126; ++race)
        {
            std::optional<uint32> const mask = CoACustomRaces::QuestRaceMask(uint8(race));
            if (!mask)
                continue;
            EXPECT_FALSE((*mask & allianceBits) && (*mask & hordeBits)) << "race " << race;
        }
    }

    TEST(CustomRaceQuestMask, ThalassianAllianceRacesUseOnlyAllianceBits)
    {
        std::optional<uint32> const highElf = CoACustomRaces::QuestRaceMask(14);
        ASSERT_TRUE(highElf.has_value());
        EXPECT_EQ(CoACustomRaces::QUEST_RACE_HUMAN, *highElf);

        std::optional<uint32> const voidElf = CoACustomRaces::QuestRaceMask(59);
        ASSERT_TRUE(voidElf.has_value());
        EXPECT_EQ(CoACustomRaces::QUEST_RACE_HUMAN | CoACustomRaces::QUEST_RACE_NIGHT_ELF, *voidElf);
    }
}
