/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "ObjectMgr.h"
#include "Player.h"
#include "StringConvert.h"
#include "Tokenize.h"

void PlayerTaxi::InitTaxiNodesForLevel(uint32 race, uint32 chrClass, uint8 level)
{
    // class specific initial known nodes
    switch (chrClass)
    {
        case CLASS_DEATH_KNIGHT:
        {
            for (uint8 i = 0; i < TaxiMaskSize; ++i)
                m_taximask[i] |= sOldContinentsNodesMask[i];
            break;
        }
    }

    // race specific initial known nodes: capital and taxi hub masks
    TeamId const team = Player::TeamIdForRace(race);
    switch (race)
    {
        case RACE_HUMAN:
            SetTaximaskNode(2);
            break;     // Human
        case RACE_ORC:
            SetTaximaskNode(23);
            break;     // Orc
        case RACE_DWARF:
            SetTaximaskNode(6);
            break;     // Dwarf
        case RACE_NIGHTELF:
            SetTaximaskNode(26);
            SetTaximaskNode(27);
            break;     // Night Elf
        case RACE_UNDEAD_PLAYER:
            SetTaximaskNode(11);
            break;// Undead
        case RACE_TAUREN:
            SetTaximaskNode(22);
            break;     // Tauren
        case RACE_GNOME:
            SetTaximaskNode(6);
            break;     // Gnome
        case RACE_TROLL:
            SetTaximaskNode(23);
            break;     // Troll
        case RACE_BLOODELF:
            SetTaximaskNode(82);
            break;     // Blood Elf
        case RACE_DRAENEI:
            SetTaximaskNode(94);
            break;     // Draenei
        // The CoA ported races (ChrRaces rows above RACE_DRAENEI) keep the hub of the zone they
        // start in, plus the second zone their own classes start in when it is a different one.
        case 12:       // Zandalari Troll
        case 20:       // Pandaren (Horde)
        case 49:       // Mag'har Orc
        case 55:       // Eredar (starts in Durotar)
        case 57:       // Alpha Goblin
        case 58:       // Dracthyr (Horde)
        case 74:       // Vulpera
        case 83:       // Gnoll
        case 105:      // Unshackled
        case 104:      // Slime Giant (Durotar)
        case 119:      // Mo'arg (Durotar)
        case 120:      // Nerubian (Durotar)
            SetTaximaskNode(23);
            break;     // Razor Hill
        case 13:       // Worgen
        case 29:       // Pandaren (Alliance)
        case 47:       // Alpha Worgen
        case 79:       // Arakkoa
        case 80:       // Darkfallen
        case 114:      // Stormforged (starts in Elwynn Forest)
            SetTaximaskNode(2);
            break;     // Goldshire
        case 48:       // Dark Iron Dwarf
        case 67:       // Mechagnome
        case 68:       // Earthen
            SetTaximaskNode(6);
            SetTaximaskNode(2);    // their shaman and mage start in Elwynn Forest
            break;     // Kharanos
        case 59:       // Void Elf
        case 71:       // Haranir
            SetTaximaskNode(26);
            SetTaximaskNode(27);
            SetTaximaskNode(2);    // their mage starts in Elwynn Forest
            break;     // Darnassus
        case 14:       // High Elf (starts in Teldrassil)
        case 54:       // Dracthyr (Alliance)
        case 62:       // Lightforged Draenei
        case 86:       // Sureki
        case 99:       // Drakkin (Alliance)
            SetTaximaskNode(26);
            SetTaximaskNode(27);
            break;     // Darnassus
        case 51:       // Thin Human
        case 63:       // Nightborne
        case 81:       // Darkfallen (Horde)
            SetTaximaskNode(11);
            break;     // Brill
        case 66:       // Highmountain Tauren
        case 69:       // Earthen (Horde)
        case 70:       // Haranir (Horde)
            SetTaximaskNode(22);
            SetTaximaskNode(23);   // their paladin starts in Durotar
            break;     // Bloodhoof Village
        // CoA Custom Races V2.0.8 additions (ChrRaces TeamID decides the faction, the
        // starting zone decides the hub and the 99/100 continent node below).
        case 64:       // Dreamtalon
        case 75:       // Centaur (Alliance)
        case 107:      // Kyrian
        case 109:      // Ethereal
        case 110:      // Sylvari
        case 111:      // Sporeling
        case 118:      // Elune's Chosen
        case 125:      // Lost One
            SetTaximaskNode(26);
            SetTaximaskNode(27);
            break;     // Darnassus
        case 103:      // Grummle
        case 126:      // Tortollan
            SetTaximaskNode(6);
            break;     // Ironforge
        case 102:      // Centaur (Horde)
        case 106:      // Mantid
        case 108:      // Quillboar
        case 112:      // Hozen
            SetTaximaskNode(22);
            break;     // Thunder Bluff
        case 101:      // Venthyr
        case 117:      // Satyr
        case 122:      // Lich
            SetTaximaskNode(11);
            break;     // Brill
        case 123:      // Mogu (Horde)
            SetTaximaskNode(23);
            break;     // Razor Hill
        default:
            // A race without start data must not end up with only the 99/100 continent nodes,
            // so fall back to the starter hub of its own faction.
            SetTaximaskNode(team == TEAM_ALLIANCE ? 2 : 23);
            break;
    }

    // new continent starting masks (It will be accessible only at new map)
    switch (team)
    {
        case TEAM_ALLIANCE:
            SetTaximaskNode(100);
            break;
        case TEAM_HORDE:
            SetTaximaskNode(99);
            break;
        default:
            break;
    }
    // level dependent taxi hubs
    if (level >= 68)
        SetTaximaskNode(213);                               //Shattered Sun Staging Area
}

bool PlayerTaxi::LoadTaxiMask(std::string_view data)
{
    bool warn = false;
    std::vector<std::string_view> tokens = Acore::Tokenize(data, ' ', false);

    for (uint8 index = 0; (index < TaxiMaskSize) && (index < tokens.size()); ++index)
    {
        if (Optional<uint32> mask = Acore::StringTo<uint32>(tokens[index]))
        {
            // load and set bits only for existing taxi nodes
            m_taximask[index] = sTaxiNodesMask[index] & *mask;

            if (m_taximask[index] != *mask)
            {
                warn = true;
            }
        }
        else
        {
            m_taximask[index] = 0;
            warn = true;
        }
    }

    return !warn;
}

void PlayerTaxi::AppendTaximaskTo(ByteBuffer& data, bool all)
{
    if (all)
    {
        for (uint8 i = 0; i < TaxiMaskSize; i++)
            data << uint32(sTaxiNodesMask[i]);              // all existed nodes
    }
    else
    {
        for (uint8 i = 0; i < TaxiMaskSize; i++)
            data << uint32(m_taximask[i]);                  // known nodes
    }
}

bool PlayerTaxi::LoadTaxiDestinationsFromString(std::string const& values, TeamId teamId)
{
    ClearTaxiDestinations();

    std::vector<std::string_view> tokens = Acore::Tokenize(values, ' ', false);
    auto itr = tokens.begin();
    if (itr != tokens.end())
    {
        if (Optional<uint32> faction = Acore::StringTo<uint32>(*itr))
        {
            m_flightMasterFactionId = *faction;
        }
        else
        {
            return false;
        }
    }
    else
        return false;

    while ((++itr) != tokens.end())
    {
        if (Optional<uint32> node = Acore::StringTo<uint32>(*itr))
        {
            AddTaxiDestination(*node);
        }
        else
        {
            return false;
        }
    }

    if (m_TaxiDestinations.empty())
    {
        return true;
    }

    // Check integrity
    if (m_TaxiDestinations.size() < 2)
    {
        return false;
    }

    for (std::size_t i = 1; i < m_TaxiDestinations.size(); ++i)
    {
        uint32 cost;
        uint32 path;
        sObjectMgr->GetTaxiPath(m_TaxiDestinations[i - 1], m_TaxiDestinations[i], path, cost);
        if (!path)
        {
            return false;
        }
    }

    // can't load taxi path without mount set (quest taxi path?)
    if (!sObjectMgr->GetTaxiMountDisplayId(GetTaxiSource(), teamId, true))
    {
        return false;
    }

    return true;
}

std::string PlayerTaxi::SaveTaxiDestinationsToString()
{
    if (m_TaxiDestinations.empty())
    {
        return "";
    }

    ASSERT(m_TaxiDestinations.size() >= 2);

    std::ostringstream ss;
    ss << m_flightMasterFactionId << ' ';

    for (std::size_t i = 0; i < m_TaxiDestinations.size(); ++i)
    {
        ss << m_TaxiDestinations[i] << ' ';
    }

    return ss.str();
}

uint32 PlayerTaxi::GetCurrentTaxiPath() const
{
    if (m_TaxiDestinations.size() < 2)
    {
        return 0;
    }

    uint32 path;
    uint32 cost;

    sObjectMgr->GetTaxiPath(m_TaxiDestinations[0], m_TaxiDestinations[1], path, cost);

    return path;
}

bool PlayerTaxi::RequestEarlyLanding()
{
    if (m_TaxiDestinations.size() < 3)
        return false;

    auto const landing = std::find_if(std::next(m_TaxiDestinations.begin()), m_TaxiDestinations.end(),
        [this](uint32 node) { return IsTaximaskNodeKnown(node); });
    if (landing == m_TaxiDestinations.end() || std::next(landing) == m_TaxiDestinations.end())
        return false;

    m_TaxiDestinations.erase(std::next(landing), m_TaxiDestinations.end());
    return true;
}

std::ostringstream& operator<< (std::ostringstream& ss, PlayerTaxi const& taxi)
{
    for (uint8 i = 0; i < TaxiMaskSize; ++i)
        ss << taxi.m_taximask[i] << ' ';
    return ss;
}

FactionTemplateEntry const* PlayerTaxi::GetFlightMasterFactionTemplate() const
{
    return sFactionTemplateStore.LookupEntry(m_flightMasterFactionId);
}
