/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_CUSTOM_RACES_H
#define COA_CUSTOM_RACES_H

#include "Config.h"
#include "Define.h"

#include <optional>

/**
 * Shared switch for the extra playable races of the CoA Custom package
 * (ChrRaces / CharBaseInfo rows above RACE_DRAENEI plus their world SQL and DBCs).
 *
 * The key lives in coa_custom_races.conf (configs/modules) and is read-only here, so the
 * race manager, the character creation hook and any future consumer agree on one value.
 */
namespace CoACustomRaces
{
    /// CoACustomRaces.Enable. Default true since 2026-12-14: the package's world SQL and DBC
    /// overlays ship with the repository, so a server without the key should still offer the
    /// ported races. Set it to 0 only to fall back to upstream behaviour while troubleshooting.
    inline bool IsEnabled()
    {
        return sConfigMgr->GetOption<bool>("CoACustomRaces.Enable", true);
    }

    /// The original Wrath races. Race 9 (goblin) is not playable in 3.3.5a and is not in the enum.
    inline bool IsStockRace(uint8 race)
    {
        return race >= 1 && race <= 11 && race != 9;
    }

    /// CoACustomRaces.AllowVanillaClasses. Default false: with the extra races enabled the
    /// creation screen offers the CoA custom classes only, so the stock Wrath classes, the hero
    /// class and the classic-class toggle are not usable. Set it to 1 to keep both class sets.
    inline bool AllowVanillaClasses()
    {
        return sConfigMgr->GetOption<bool>("CoACustomRaces.AllowVanillaClasses", false);
    }

    /// Class ids below 12 are the stock Wrath classes (the hero class 6 included); the CoA
    /// custom classes the client lists under "CoA Classes" start at CUSTOM_CLASSES_START_INDEX 12.
    inline bool IsCustomClass(uint8 playerClass)
    {
        return playerClass >= 12;
    }

    /// CoACustomRaces.QuestRaceMask. Default true: the ported races answer a quest's AllowableRaces
    /// with the bits of the stock race they are a variant of instead of failing on their own bit.
    /// Turning it off restores the plain Player::getRaceMask() behavior from before the port.
    inline bool UseQuestRaceMask()
    {
        return sConfigMgr->GetOption<bool>("CoACustomRaces.QuestRaceMask", true);
    }

    /// Bit a stock race has in a quest's AllowableRaces (race 1 -> 0x1 ... race 11 -> 0x400).
    constexpr uint32 QuestRaceBit(uint8 race)
    {
        return 1u << ((race - 1) & 31);
    }

    constexpr uint32 QUEST_RACE_HUMAN = QuestRaceBit(1);
    constexpr uint32 QUEST_RACE_ORC = QuestRaceBit(2);
    constexpr uint32 QUEST_RACE_DWARF = QuestRaceBit(3);
    constexpr uint32 QUEST_RACE_NIGHT_ELF = QuestRaceBit(4);
    constexpr uint32 QUEST_RACE_UNDEAD = QuestRaceBit(5);
    constexpr uint32 QUEST_RACE_TAUREN = QuestRaceBit(6);
    constexpr uint32 QUEST_RACE_GNOME = QuestRaceBit(7);
    constexpr uint32 QUEST_RACE_TROLL = QuestRaceBit(8);
    constexpr uint32 QUEST_RACE_BLOOD_ELF = QuestRaceBit(10);
    constexpr uint32 QUEST_RACE_DRAENEI = QuestRaceBit(11);

    /// The race mask a ported race answers quests with, or std::nullopt for a stock race.
    ///
    /// A ported race only has its own alias bit in Player::getRaceMask() (1u << ((race - 1) & 31))
    /// and no stock quest row allows that bit, so every one of them rejects every ported race. Each
    /// race borrows the bit of the stock race it is a variant of, plus the bit of every zone its
    /// classes actually start in: several of them spread the classes over a second zone (48/67/68
    /// shaman and mage in Elwynn, 59 and 71 mage in Elwynn, 66/69/70 paladin in Durotar), and the
    /// quest rows of a zone only allow the races that start there. Bits never leave the race's own
    /// faction. The Thalassian Alliance races 14 and 59 must not borrow the Horde Blood Elf bit:
    /// doing so let them accept every Horde-only quest and both versions of shared quest rewards.
    /// Races 1-8 and 10-11 keep the plain Player::getRaceMask() result.
    ///
    /// The Pandaren follow the client faction, not the older reversed mapping: 20 is Horde and
    /// starts in Durotar, 29 is Alliance and starts in Elwynn. The ported races 9 (goblin), 19
    /// (vulpera) and 55 (eredar) also start in Durotar and answer with the bits of the races that
    /// live there.
    inline std::optional<uint32> QuestRaceMask(uint8 race)
    {
        switch (race)
        {
            case 9: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 12: return QUEST_RACE_TROLL;
            case 13: return QUEST_RACE_HUMAN;
            case 14: return QUEST_RACE_HUMAN;
            case 19: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 20: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 29: return QUEST_RACE_HUMAN;
            case 47: return QUEST_RACE_HUMAN;
            case 48: return QUEST_RACE_DWARF | QUEST_RACE_HUMAN;
            case 49: return QUEST_RACE_ORC;
            case 51: return QUEST_RACE_UNDEAD;
            case 54: return QUEST_RACE_NIGHT_ELF;
            case 55: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 57: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 58: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 59: return QUEST_RACE_NIGHT_ELF | QUEST_RACE_HUMAN;
            case 62: return QUEST_RACE_DRAENEI | QUEST_RACE_NIGHT_ELF;
            case 63: return QUEST_RACE_UNDEAD;
            case 64: return QUEST_RACE_NIGHT_ELF;
            case 66: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 67: return QUEST_RACE_GNOME | QUEST_RACE_HUMAN;
            case 68: return QUEST_RACE_DWARF | QUEST_RACE_HUMAN;
            case 69: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 70: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 71: return QUEST_RACE_NIGHT_ELF | QUEST_RACE_HUMAN;
            case 74: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 75: return QUEST_RACE_NIGHT_ELF | QUEST_RACE_HUMAN;
            case 79: return QUEST_RACE_HUMAN;
            case 80: return QUEST_RACE_HUMAN;
            case 81: return QUEST_RACE_UNDEAD;
            case 83: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 86: return QUEST_RACE_NIGHT_ELF;
            case 99: return QUEST_RACE_NIGHT_ELF;
            case 101: return QUEST_RACE_UNDEAD;
            case 102: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 103: return QUEST_RACE_DWARF | QUEST_RACE_GNOME;
            case 104: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 105: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 106: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 107: return QUEST_RACE_NIGHT_ELF;
            case 108: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 109: return QUEST_RACE_NIGHT_ELF;
            case 110: return QUEST_RACE_NIGHT_ELF;
            case 111: return QUEST_RACE_NIGHT_ELF;
            case 112: return QUEST_RACE_TAUREN | QUEST_RACE_ORC;
            case 114: return QUEST_RACE_HUMAN;
            case 117: return QUEST_RACE_UNDEAD;
            case 118: return QUEST_RACE_NIGHT_ELF;
            case 119: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 120: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 122: return QUEST_RACE_UNDEAD;
            case 123: return QUEST_RACE_ORC | QUEST_RACE_TROLL;
            case 125: return QUEST_RACE_NIGHT_ELF | QUEST_RACE_HUMAN;
            case 126: return QUEST_RACE_DWARF | QUEST_RACE_GNOME;
            default: return std::nullopt;
        }
    }
}

#endif // COA_CUSTOM_RACES_H
