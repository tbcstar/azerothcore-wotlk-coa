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

#include "ArenaTeamMgr.h"
#include "AuctionHouseMgr.h"
#include "Bag.h"
#include "BattlegroundMgr.h"
#include "CellImpl.h"
#include "Channel.h"
#include "CharacterCache.h"
#include "DatabaseEnv.h"
#include "Chat.h"
#include "CommandScript.h"
#include "GridNotifiersImpl.h"
#include "GuildMgr.h"
#include "ItemTemplate.h"
#include "LFGMgr.h"
#include "Language.h"
#include "Log.h"
#include "LootMgr.h"
#include "M2Stores.h"
#include "MapMgr.h"
#include "MapCollisionData.h"
#include "MMapQueryFilter.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "PoolMgr.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "Transport.h"
#include "Warden.h"
#include <algorithm>
#include <fstream>
#include <map>
#include <set>

using namespace Acore::ChatCommands;

class debug_commandscript : public CommandScript
{
public:
    debug_commandscript() : CommandScript("debug_commandscript") { }

    ChatCommandTable GetCommands() const override
    {
        static ChatCommandTable debugPlayCommandTable =
        {
            { "cinematic",      HandleDebugPlayCinematicCommand,       rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "movie",          HandleDebugPlayMovieCommand,           rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "sound",          HandleDebugPlaySoundCommand,           rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "music",          HandleDebugPlayMusicCommand,           rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "visual",         HandleDebugVisualCommand,              rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No }
        };
        static ChatCommandTable debugSendCommandTable =
        {
            { "buyerror",       HandleDebugSendBuyErrorCommand,        rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "channelnotify",  HandleDebugSendChannelNotifyCommand,   rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "chatmessage",    HandleDebugSendChatMsgCommand,         rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "equiperror",     HandleDebugSendEquipErrorCommand,      rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "largepacket",    HandleDebugSendLargePacketCommand,     rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "opcode",         HandleDebugSendOpcodeCommand,          rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "qpartymsg",      HandleDebugSendQuestPartyMsgCommand,   rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "qinvalidmsg",    HandleDebugSendQuestInvalidMsgCommand, rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "sellerror",      HandleDebugSendSellErrorCommand,       rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "setphaseshift",  HandleDebugSendSetPhaseShiftCommand,   rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "spellfail",      HandleDebugSendSpellFailCommand,       rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No }
        };
        static ChatCommandTable debugCommandTable =
        {
            { "setbit",         HandleDebugSet32BitCommand,            rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "threat",         HandleDebugThreatListCommand,          rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "threatinfo",     HandleDebugThreatInfoCommand,          rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "combat",         HandleDebugCombatListCommand,          rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "hostile",        HandleDebugHostileRefListCommand,      rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "anim",           HandleDebugAnimCommand,                rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "arena",          HandleDebugArenaCommand,               rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "bg",             HandleDebugBattlegroundCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::Yes},
            // Temporary observation tool while the battleground lifecycle is being investigated; making it
            // permanent needs its own RBAC permission entry and command documentation.
            { "bginfo",         HandleDebugBattlegroundInfoCommand,    rbac::RBAC_PERM_COMMAND_DEBUG,          Console::Yes},
            { "cooldown",       HandleDebugCooldownCommand,            rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            // Temporary tool for the battleground objective work: it reports whether a world point has a navmesh polygon and whether
            // a path from the executor reaches it, which no other command can answer. Making it permanent needs its own RBAC
            // permission entry and command documentation, like the bginfo tool above.
            { "navprobe",       HandleDebugNavProbeCommand,            rbac::RBAC_PERM_COMMAND_DEBUG,          Console::Yes},
            { "getitemstate",   HandleDebugGetItemStateCommand,        rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "lootrecipient",  HandleDebugGetLootRecipientCommand,    rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "getvalue",       HandleDebugGetValueCommand,            rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "getitemvalue",   HandleDebugGetItemValueCommand,        rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "Mod32Value",     HandleDebugMod32ValueCommand,          rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "play",           debugPlayCommandTable },
            { "send",           debugSendCommandTable },
            { "setaurastate",   HandleDebugSetAuraStateCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "setitemvalue",   HandleDebugSetItemValueCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "setvalue",       HandleDebugSetValueCommand,            rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "spawnvehicle",   HandleDebugSpawnVehicleCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "setvid",         HandleDebugSetVehicleIdCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "entervehicle",   HandleDebugEnterVehicleCommand,        rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "uws",            HandleDebugUpdateWorldStateCommand,    rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "update",         HandleDebugUpdateCommand,              rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "itemexpire",     HandleDebugItemExpireCommand,          rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "areatriggers",   HandleDebugAreaTriggersCommand,        rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "lfg",            HandleDebugDungeonFinderCommand,       rbac::RBAC_PERM_COMMAND_DEBUG,          Console::Yes},
            { "loot",           HandleDebugLootCommand,                rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::Yes},
            { "los",            HandleDebugLoSCommand,                 rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "moveflags",      HandleDebugMoveflagsCommand,           rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "unitstate",      HandleDebugUnitStateCommand,           rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "objectcount",    HandleDebugObjectCountCommand,         rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::Yes},
            { "dummy",          HandleDebugDummyCommand,               rbac::RBAC_PERM_COMMAND_DEBUG,          Console::No },
            { "mapdata",        HandleDebugMapDataCommand,             rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "boundary",       HandleDebugBoundaryCommand,            rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No },
            { "visibilitydata", HandleDebugVisibilityDataCommand,      rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::No },
            { "factionchange",  HandleDebugFactionChangeCommand,       rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::Yes},
            { "zonestats",      HandleDebugZoneStatsCommand,           rbac::RBAC_PERM_COMMAND_DEBUG_INFO,     Console::Yes}
        };
        static ChatCommandTable commandTable =
        {
            { "debug", debugCommandTable },
            { "wpgps", HandleWPGPSCommand, rbac::RBAC_PERM_COMMAND_DEBUG_COSMETIC, Console::No }
        };
        return commandTable;
    }

    // cinematicId - ID from CinematicSequences.dbc
    static bool HandleDebugPlayCinematicCommand(ChatHandler* handler, uint32 cinematicId)
    {
        CinematicSequencesEntry const* cineSeq = sCinematicSequencesStore.LookupEntry(cinematicId);
        if (!cineSeq)
        {
            handler->SendErrorMessage(LANG_CINEMATIC_NOT_EXIST, cinematicId);
            return false;
        }

        // Dump camera locations
        if (std::vector<FlyByCamera> const* flyByCameras = GetFlyByCameras(cineSeq->cinematicCamera))
        {
            handler->PSendSysMessage("路径点：序列 {}，镜头 {}", cinematicId, cineSeq->cinematicCamera);
            uint32 count = 1;
            for (FlyByCamera const& cam : *flyByCameras)
            {
                handler->PSendSysMessage("{} - {} 毫秒 [{}（{} 度）]", count, cam.timeStamp, cam.locations.ToString(), cam.locations.GetOrientation() * (180 / M_PI));
                ++count;
            }
            handler->PSendSysMessage("已导出 {} 个路径点", flyByCameras->size());
        }

        handler->GetPlayer()->GetCinematicMgr().StartCinematic(cinematicId);
        return true;
    }

    // movieId - ID from Movie.dbc
    static bool HandleDebugPlayMovieCommand(ChatHandler* handler, uint32 movieId)
    {
        if (!sMovieStore.LookupEntry(movieId))
        {
            handler->SendErrorMessage(LANG_MOVIE_NOT_EXIST, movieId);
            return false;
        }

        handler->GetPlayer()->SendMovieStart(movieId);
        return true;
    }

    // soundId - ID from SoundEntries.dbc
    static bool HandleDebugPlaySoundCommand(ChatHandler* handler, uint32 soundId)
    {
        if (!sSoundEntriesStore.LookupEntry(soundId))
        {
            handler->SendErrorMessage(LANG_SOUND_NOT_EXIST, soundId);
            return false;
        }

        Player* player = handler->GetPlayer();

        Unit* unit = handler->getSelectedUnit();
        if (!unit)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        if (player->GetTarget())
            unit->PlayDistanceSound(soundId, player);
        else
            unit->PlayDirectSound(soundId, player);

        handler->PSendSysMessage(LANG_YOU_HEAR_SOUND, soundId);
        return true;
    }

    // musicId - ID from SoundEntries.dbc
    static bool HandleDebugPlayMusicCommand(ChatHandler* handler, uint32 musicId)
    {
        if (!sSoundEntriesStore.LookupEntry(musicId))
        {
            handler->SendErrorMessage(LANG_SOUND_NOT_EXIST, musicId);
            return false;
        }

        Player* player = handler->GetPlayer();

        player->PlayDirectMusic(musicId, player);

        handler->PSendSysMessage(LANG_YOU_HEAR_SOUND, musicId);
        return true;
    }

    static bool HandleDebugVisualCommand(ChatHandler* handler, uint32 visualId)
    {
        if (!visualId)
        {
            handler->SendErrorMessage(LANG_BAD_VALUE);
            return false;
        }

        Player* player = handler->GetPlayer();
        Unit* target = handler->getSelectedUnit();

        if (!target)
        {
            player->SendPlaySpellVisual(visualId);
            return true;
        }

        player->SendPlaySpellImpact(target->GetGUID(), visualId);
        return true;
    }

    static bool HandleDebugSendSpellFailCommand(ChatHandler* handler, SpellCastResult result, Optional<uint32> failArg1, Optional<uint32> failArg2)
    {
        WorldPacket data(SMSG_CAST_FAILED, 5);
        data << uint8(0);
        data << uint32(133); // Spell "Fireball"
        data << uint8(result);

        if (failArg1 || failArg2)
        {
            data << uint32(failArg1.value_or(0));
        }

        if (failArg2)
        {
            data << uint32(*failArg2);
        }

        handler->GetSession()->SendPacket(&data);
        return true;
    }

    static bool HandleDebugSendEquipErrorCommand(ChatHandler* handler, InventoryResult error)
    {
        handler->GetPlayer()->SendEquipError(InventoryResult(error), nullptr, nullptr);
        return true;
    }

    static bool HandleDebugSendSellErrorCommand(ChatHandler* handler, SellResult error)
    {
        handler->GetPlayer()->SendSellError(SellResult(error), nullptr, ObjectGuid::Empty, 0);
        return true;
    }

    static bool HandleDebugSendBuyErrorCommand(ChatHandler* handler, BuyResult error)
    {
        handler->GetPlayer()->SendBuyError(BuyResult(error), nullptr, 0, 0);
        return true;
    }

    static bool HandleDebugSendOpcodeCommand(ChatHandler* handler)
    {
        Unit* unit = handler->getSelectedUnit();
        Player* player = nullptr;

        if (!unit || (!unit->IsPlayer()))
        {
            player = handler->GetSession()->GetPlayer();
        }
        else
        {
            player = unit->ToPlayer();
        }

        if (!unit)
        {
            unit = player;
        }

        std::ifstream ifs("opcode.txt");
        if (!ifs.is_open())
        {
            handler->SendErrorMessage(LANG_DEBUG_OPCODE_FILE_MISSING);
            return false;
        }

        // remove comments from file
        std::stringstream parsedStream;
        while (!ifs.eof())
        {
            char commentToken[2];
            ifs.get(commentToken[0]);
            if (commentToken[0] == '/' && !ifs.eof())
            {
                ifs.get(commentToken[1]);
                // /* comment
                if (commentToken[1] == '*')
                {
                    while (!ifs.eof())
                    {
                        ifs.get(commentToken[0]);
                        if (commentToken[0] == '*' && !ifs.eof())
                        {
                            ifs.get(commentToken[1]);
                            if (commentToken[1] == '/')
                                break;
                            else
                                ifs.putback(commentToken[1]);
                        }
                    }
                    continue;
                }
                // line comment
                else if (commentToken[1] == '/')
                {
                    std::string str;
                    getline(ifs, str);
                    continue;
                }
                // regular data
                else
                {
                    ifs.putback(commentToken[1]);
                }
            }

            parsedStream.put(commentToken[0]);
        }

        ifs.close();

        uint32 opcode;
        parsedStream >> opcode;

        WorldPacket data(opcode, 0);

        while (!parsedStream.eof())
        {
            std::string type;
            parsedStream >> type;

            if (type.empty())
                break;

            if (type == "uint8")
            {
                uint16 val1;
                parsedStream >> val1;
                data << uint8(val1);
            }
            else if (type == "uint16")
            {
                uint16 val2;
                parsedStream >> val2;
                data << val2;
            }
            else if (type == "uint32")
            {
                uint32 val3;
                parsedStream >> val3;
                data << val3;
            }
            else if (type == "uint64")
            {
                uint64 val4;
                parsedStream >> val4;
                data << val4;
            }
            else if (type == "float")
            {
                float val5;
                parsedStream >> val5;
                data << val5;
            }
            else if (type == "string")
            {
                std::string val6;
                parsedStream >> val6;
                data << val6;
            }
            else if (type == "appitsguid")
            {
                data << unit->GetPackGUID();
            }
            else if (type == "appmyguid")
            {
                data << player->GetPackGUID();
            }
            else if (type == "appgoguid")
            {
                GameObject* obj = handler->GetNearbyGameObject();
                if (!obj)
                {
                    handler->SendErrorMessage(LANG_COMMAND_OBJNOTFOUND, 0);
                    ifs.close();
                    return false;
                }
                data << obj->GetPackGUID();
            }
            else if (type == "goguid")
            {
                GameObject* obj = handler->GetNearbyGameObject();
                if (!obj)
                {
                    handler->SendErrorMessage(LANG_COMMAND_OBJNOTFOUND, 0);
                    ifs.close();
                    return false;
                }
                data << obj->GetGUID();
            }
            else if (type == "myguid")
            {
                data << player->GetGUID();
            }
            else if (type == "itsguid")
            {
                data << unit->GetGUID();
            }
            else if (type == "itspos")
            {
                data << unit->GetPositionX();
                data << unit->GetPositionY();
                data << unit->GetPositionZ();
            }
            else if (type == "mypos")
            {
                data << player->GetPositionX();
                data << player->GetPositionY();
                data << player->GetPositionZ();
            }
            else
            {
                LOG_ERROR("network.opcode", "发送的操作码类型未知：'{}'", type);
                break;
            }
        }

        data.hexlike();
        player->SendDirectMessage(&data);
        handler->PSendSysMessage(LANG_COMMAND_OPCODESENT, data.GetOpcode(), unit->GetName());
        return true;
    }

    static bool HandleDebugUpdateWorldStateCommand(ChatHandler* handler, uint32 variable, uint32 value)
    {
        handler->GetPlayer()->SendUpdateWorldState(variable, value);
        return true;
    }

    static bool HandleDebugAreaTriggersCommand(ChatHandler* handler)
    {
        Player* player = handler->GetSession()->GetPlayer();
        if (!player->isDebugAreaTriggers)
        {
            handler->PSendSysMessage(LANG_DEBUG_AREATRIGGER_ON);
            player->isDebugAreaTriggers = true;
        }
        else
        {
            handler->PSendSysMessage(LANG_DEBUG_AREATRIGGER_OFF);
            player->isDebugAreaTriggers = false;
        }

        return true;
    }

    static bool HandleDebugSendChannelNotifyCommand(ChatHandler* handler, ChatNotify type)
    {
        WorldPacket data(SMSG_CHANNEL_NOTIFY, (1 + 10));
        data << type;
        data << "test";
        data << uint32(0);
        data << uint32(0);
        handler->GetSession()->SendPacket(&data);
        return true;
    }

    static bool HandleDebugSendChatMsgCommand(ChatHandler* handler, ChatMsg type)
    {
        WorldPacket data;
        ChatHandler::BuildChatPacket(data, type, LANG_UNIVERSAL, handler->GetPlayer(), handler->GetPlayer(), "testtest", 0, "chan");
        handler->GetSession()->SendPacket(&data);
        return true;
    }

    static bool HandleDebugSendQuestPartyMsgCommand(ChatHandler* handler, QuestShareMessages msg)
    {
        handler->GetPlayer()->SendPushToPartyResponse(handler->GetPlayer(), msg);
        return true;
    }

    static bool HandleDebugGetLootRecipientCommand(ChatHandler* handler)
    {
        Creature* target = handler->getSelectedCreature();
        if (!target)
            return false;

        handler->PSendSysMessage("生物 {}（GUID {}，生成ID {}）的拾取者：{}",
            target->GetName(), target->GetGUID().ToString(), target->GetSpawnId(),
            target->hasLootRecipient() ? (target->GetLootRecipient() ? target->GetLootRecipient()->GetName() : "离线") : "没有拾取者");
        return true;
    }

    static bool HandleDebugSendQuestInvalidMsgCommand(ChatHandler* handler, QuestFailedReason msg)
    {
        handler->GetPlayer()->SendCanTakeQuestResponse(msg);
        return true;
    }

    static bool HandleDebugGetItemStateCommand(ChatHandler* handler, std::string itemState)
    {
        ItemUpdateState state = ITEM_UNCHANGED;
        bool listQueue = false;
        bool checkAll = false;

        if (itemState == "unchanged")
            state = ITEM_UNCHANGED;
        else if (itemState == "changed")
            state = ITEM_CHANGED;
        else if (itemState == "new")
            state = ITEM_NEW;
        else if (itemState == "removed")
            state = ITEM_REMOVED;
        else if (itemState == "queue")
            listQueue = true;
        else if (itemState == "check_all")
            checkAll = true;
        else
            return false;

        Player* player = handler->getSelectedPlayer();
        if (!player)
            player = handler->GetPlayer();

        if (!listQueue && !checkAll)
        {
            itemState = "玩家拥有以下 " + itemState + " 件物品：";
            handler->SendSysMessage(itemState.c_str());
            for (uint8 i = PLAYER_SLOT_START; i < PLAYER_SLOT_END; ++i)
            {
                if (i >= BUYBACK_SLOT_START && i < BUYBACK_SLOT_END)
                    continue;

                if (Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, i))
                {
                    if (Bag* bag = item->ToBag())
                    {
                        for (uint8 j = 0; j < bag->GetBagSize(); ++j)
                            if (Item* item2 = bag->GetItemByPos(j))
                                if (item2->GetState() == state)
                                    handler->PSendSysMessage("包裹：255 槽位：{} {} 所有者：{}", item2->GetSlot(), item2->GetGUID().ToString(), item2->GetOwnerGUID().ToString());
                    }
                    else if (item->GetState() == state)
                        handler->PSendSysMessage("包裹：255 槽位：{} {} 所有者：{}", item->GetSlot(), item->GetGUID().ToString(), item->GetOwnerGUID().ToString());
                }
            }
        }

        if (listQueue)
        {
            auto const& updateQueue = player->GetItemUpdateQueue();

            for (auto const& item : updateQueue)
            {
                Bag* container = item->GetContainer();
                uint8 bagSlot = container ? container->GetSlot() : uint8(INVENTORY_SLOT_BAG_0);

                std::string st;
                switch (item->GetState())
                {
                case ITEM_UNCHANGED:
                    st = "unchanged";
                    break;
                case ITEM_CHANGED:
                    st = "changed";
                    break;
                case ITEM_NEW:
                    st = "new";
                    break;
                case ITEM_REMOVED:
                    st = "removed";
                    break;
                }

                handler->PSendSysMessage("包裹：{} 槽位：{} guid：{} - 状态：{}", bagSlot, item->GetSlot(), item->GetGUID().ToString(), st);
            }

            if (updateQueue.empty())
                handler->PSendSysMessage("玩家的更新队列为空");
        }

        if (checkAll)
        {
            bool error = false;
            auto const& updateQueue = player->GetItemUpdateQueue();
            for (uint8 i = PLAYER_SLOT_START; i < PLAYER_SLOT_END; ++i)
            {
                if (i >= BUYBACK_SLOT_START && i < BUYBACK_SLOT_END)
                    continue;

                Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, i);
                if (!item)
                    continue;

                if (item->GetSlot() != i)
                {
                    handler->PSendSysMessage("槽位 {}、guid {} 的物品槽位值不正确：{}", i, item->GetGUID().ToString(), item->GetSlot());
                    error = true;
                    continue;
                }

                if (item->GetOwnerGUID() != player->GetGUID())
                {
                    handler->PSendSysMessage("槽位 {} {} 的物品所有者 guid {} 与 {} 不匹配！", item->GetSlot(), item->GetGUID().ToString(), item->GetOwnerGUID().ToString(), player->GetGUID().ToString());
                    error = true;
                    continue;
                }

                if (Bag* container = item->GetContainer())
                {
                    handler->PSendSysMessage("槽位 {} {} 的物品不应有容器（槽位：{}，{}），却存在！", item->GetSlot(), item->GetGUID().ToString(), container->GetSlot(), container->GetGUID().ToString());
                    error = true;
                    continue;
                }

                if (item->IsInUpdateQueue())
                {
                    uint16 qp = item->GetQueuePos();
                    if (qp > updateQueue.size())
                    {
                        handler->PSendSysMessage("槽位 {}、guid {} 的物品队列位置（{}）超出更新队列长度！", item->GetSlot(), item->GetGUID().ToString(), qp);
                        error = true;
                        continue;
                    }

                    if (!updateQueue[qp])
                    {
                        handler->PSendSysMessage("槽位 {}、guid {} 的物品队列位置（{}）指向队列中的 NULL！", item->GetSlot(), item->GetGUID().ToString(), qp);
                        error = true;
                        continue;
                    }

                    if (updateQueue[qp] != item)
                    {
                        handler->PSendSysMessage("槽位 {}、guid {} 的物品队列位置（{}）指向队列中的另一件物品（包裹：{}，槽位：{}，guid：{}）", item->GetSlot(), item->GetGUID().ToString(), qp, updateQueue[qp]->GetBagSlot(), updateQueue[qp]->GetSlot(), updateQueue[qp]->GetGUID().ToString());
                        error = true;
                        continue;
                    }
                }
                else if (item->GetState() != ITEM_UNCHANGED)
                {
                    handler->PSendSysMessage("槽位 {}、guid {} 的物品不在队列中，但应当在（状态：{}）！", item->GetSlot(), item->GetGUID().ToString(), item->GetState());
                    error = true;
                    continue;
                }

                if (Bag* bag = item->ToBag())
                {
                    for (uint8 j = 0; j < bag->GetBagSize(); ++j)
                    {
                        Item* item2 = bag->GetItemByPos(j);
                        if (!item2)
                            continue;

                        if (item2->GetSlot() != j)
                        {
                            handler->PSendSysMessage("包裹 {}、槽位 {}（guid：{}）中的物品槽位值不正确：{}", bag->GetSlot(), j, item2->GetGUID().ToString(), item2->GetSlot());
                            error = true;
                            continue;
                        }

                        if (item2->GetOwnerGUID() != player->GetGUID())
                        {
                            handler->PSendSysMessage("包裹 {} 槽位 {} 与 {} 的物品，所有者（{}）与玩家（{}）不匹配！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), item2->GetOwnerGUID().ToString(), player->GetGUID().ToString());
                            error = true;
                            continue;
                        }

                        Bag* container = item2->GetContainer();
                        if (!container)
                        {
                            handler->PSendSysMessage("包裹 {} 槽位 {} 的物品 {} 没有容器！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString());
                            error = true;
                            continue;
                        }

                        if (container != bag)
                        {
                            handler->PSendSysMessage("包裹 {} 槽位 {} 的物品 {} 容器不同（槽位 {} {}）！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), container->GetSlot(), container->GetGUID().ToString());
                            error = true;
                            continue;
                        }

                        if (item2->IsInUpdateQueue())
                        {
                            uint16 qp = item2->GetQueuePos();
                            if (qp > updateQueue.size())
                            {
                                handler->PSendSysMessage("包裹 {} 槽位 {}、guid {} 的物品队列位置（{}）超出更新队列长度！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), qp);
                                error = true;
                                continue;
                            }

                            if (!updateQueue[qp])
                            {
                                handler->PSendSysMessage("包裹 {} 槽位 {}、guid {} 的物品队列位置（{}）指向队列中的 NULL！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), qp);
                                error = true;
                                continue;
                            }

                            if (updateQueue[qp] != item2)
                            {
                                handler->PSendSysMessage("包裹 {} 槽位 {}、guid {} 的物品队列位置（{}）指向队列中的另一件物品（包裹：{}，槽位：{}，guid：{}）", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), qp, updateQueue[qp]->GetBagSlot(), updateQueue[qp]->GetSlot(), updateQueue[qp]->GetGUID().ToString());
                                error = true;
                                continue;
                            }
                        }
                        else if (item2->GetState() != ITEM_UNCHANGED)
                        {
                            handler->PSendSysMessage("包裹 {} 槽位 {}、guid {} 的物品不在队列中，但应当在（状态：{}）！", bag->GetSlot(), item2->GetSlot(), item2->GetGUID().ToString(), item2->GetState());
                            error = true;
                            continue;
                        }
                    }
                }
            }

            uint32 index = 0;

            for (auto const& item : updateQueue)
            {
                index++;

                if (item->GetOwnerGUID() != player->GetGUID())
                {
                    handler->SendSysMessage(Acore::StringFormat("队列（{}）：物品 {} 的所有者（{}）与玩家（{}）不匹配！", index, item->GetGUID().ToString(), item->GetOwnerGUID().ToString(), player->GetGUID().ToString()));
                    error = true;
                    continue;
                }

                if (item->GetQueuePos() != index)
                {
                    handler->SendSysMessage(Acore::StringFormat("队列（{}）：物品 {} 的队列位置与它在队列中的实际位置不符！", index, item->GetGUID().ToString()));
                    error = true;
                    continue;
                }

                if (item->GetState() == ITEM_REMOVED)
                    continue;

                Item* test = player->GetItemByPos(item->GetBagSlot(), item->GetSlot());

                if (!test)
                {
                    handler->SendSysMessage(Acore::StringFormat("队列（{}）：{} 的包裹（{}）与槽位（{}）值不正确，玩家在该位置没有任何物品！", index, item->GetBagSlot(), item->GetSlot(), item->GetGUID().ToString()));
                    error = true;
                    continue;
                }

                if (test != item)
                {
                    handler->SendSysMessage(Acore::StringFormat("队列（{}）：{} 的包裹（{}）与槽位（{}）值不正确，该位置实际是 {}！", index, item->GetBagSlot(), item->GetSlot(), item->GetGUID().ToString(), test->GetGUID().ToString()));
                    error = true;
                    continue;
                }
            }

            if (!error)
                handler->SendSysMessage("全部正常！");
        }

        return true;
    }

    static bool HandleDebugDungeonFinderCommand(ChatHandler* /*handler*/)
    {
        sLFGMgr->ToggleTesting();
        return true;
    }

    static bool HandleDebugBattlegroundCommand(ChatHandler* /*handler*/)
    {
        sBattlegroundMgr->ToggleTesting();
        return true;
    }

    // One line per live instance: what it is, how long it has been running, how many players each
    // side holds and what the objective score is. A battleground that never finishes has to be
    // visible as a stuck instance before it can be explained, and a stuck instance is otherwise
    // invisible from inside the game.
    static bool HandleDebugBattlegroundInfoCommand(ChatHandler* handler)
    {
        std::vector<Battleground const*> const activeBattlegrounds = sBattlegroundMgr->GetActiveBattlegrounds();
        handler->PSendSysMessage("战场测试模式：{}，活动实例 {} 个。", sBattlegroundMgr->isTesting() ? "开" : "关",
            uint32(activeBattlegrounds.size()));

        for (Battleground const* bg : activeBattlegrounds)
        {
            handler->PSendSysMessage(
                "战场 {} 实例 {} 地图 {} 分组 {} 状态 {} 已进行 {}s 玩家 {}({})/{}({}) 总数 {} 比分 {}-{} 最少 {} 胜方 {}",
                uint32(bg->GetBgTypeID()), bg->GetInstanceID(), bg->GetMapId(), uint32(bg->GetUniqueBracketId()),
                uint32(bg->GetStatus()), bg->GetStartTime() / IN_MILLISECONDS,
                bg->GetPlayersCountByTeam(TEAM_ALLIANCE), bg->GetInvitedCount(TEAM_ALLIANCE),
                bg->GetPlayersCountByTeam(TEAM_HORDE), bg->GetInvitedCount(TEAM_HORDE),
                bg->GetPlayersSize(), bg->GetTeamScore(TEAM_ALLIANCE), bg->GetTeamScore(TEAM_HORDE),
                bg->GetMinPlayersPerTeam(), uint32(bg->GetWinner()));
        }

        return true;
    }

    // navprobe <x> <y> <z> [map] - reports the navmesh polygon nearest a world point, the gap between that point and the polygon, and
    // whether a path from the executor reaches it. Without a player (console) it takes the map id the same way .debug bginfo does and
    // uses the goal as the path start. Detour keeps world coordinates as (y, z, x), so every array below is built in that order.
    // A scan walks the given step vector, so a doorway can be found in one command instead of one console line per point, and every point is
    // written to the server log as well as the console: the operator's transcript is not the proof, the log line with its scan id is.
    static bool HandleDebugNavProbeCommand(ChatHandler* handler, float x, float y, float z, Optional<uint32> mapId,
        Optional<float> stepX, Optional<float> stepY, Optional<float> stepZ, Optional<uint32> count, Optional<float> fromX,
        Optional<float> fromY, Optional<float> fromZ, Optional<uint32> filterModule)
    {
        Player* player = handler->GetPlayer();
        Map* map = player ? player->GetMap() : nullptr;
        if (!map)
        {
            if (!mapId)
            {
                handler->PSendSysMessage("navprobe: run it in game, or give the map id from the console (navprobe {} {} {} 1682)", x, y, z);
                return true;
            }

            // A battleground map is not reachable through MapMgr: the instance map is created for, and owned by, its
            // Battleground, so FindMap(mapId, 0), FindBaseMap(mapId) and a scan of every registered map are all empty for
            // a running instance. Take the map from the active battleground that runs on this map id instead. It is
            // FindBgMap and not GetBgMap on purpose: GetBgMap asserts m_Map, and a console probe can run before the
            // instance has built its map. Do not turn this back into a MapMgr lookup.
            for (Battleground const* bg : sBattlegroundMgr->GetActiveBattlegrounds())
            {
                if (bg->GetMapId() == *mapId && bg->FindBgMap())
                {
                    map = bg->FindBgMap();
                    break;
                }
            }

            if (!map)
            {
                handler->PSendSysMessage("navprobe: no running battleground instance on map {} (see .debug bginfo)", *mapId);
                return true;
            }
        }

        dtNavMeshQuery const* query = map->GetMapCollisionData().GetMMapData().GetNavMeshQuery();
        if (!query)
        {
            handler->PSendSysMessage("navprobe map {}: no navmesh query for this map", map->GetId());
            return true;
        }

        // filterModule=1 switches to the same filter the bots walk with, so "reachable for the probe but not for the bots" can be shown directly:
        // that filter admits ground only and excludes steep ground, and the whole point of this command is to expose the difference.
        dtQueryFilter filter;
        bool const useModuleFilter = filterModule && *filterModule != 0;
        if (useModuleFilter)
            MMapQueryFilter::Configure(filter, false);

        float const extents[3] = { 5.0f, 20.0f, 5.0f };
        uint32 const points = count ? std::min<uint32>(*count, 64u) : 1;
        float const step[3] = { stepY ? *stepY : 0.0f, stepZ ? *stepZ : 0.0f, stepX ? *stepX : 0.0f };
        bool const executorAsStart = player != nullptr;
        bool const fromAsStart = !executorAsStart && fromX && fromY && fromZ;

        // Where the path starts. With no player and no from point the path starts at the probed point itself, which only shows that a polygon
        // exists at that height; the from point is what turns the scan into a reachability test from where a bot actually stands.
        dtPolyRef startRef = 0;
        float startPt[3] = { 0.0f, 0.0f, 0.0f };
        float startX = 0.0f;
        float startY = 0.0f;
        float startZ = 0.0f;
        char const* startName = "goal";
        if (executorAsStart)
        {
            startX = player->GetPositionX();
            startY = player->GetPositionY();
            startZ = player->GetPositionZ();
            startName = "executor";
        }
        else if (fromAsStart)
        {
            startX = *fromX;
            startY = *fromY;
            startZ = *fromZ;
            startName = "from";
        }

        if (executorAsStart || fromAsStart)
        {
            float const start[3] = { startY, startZ, startX };
            query->findNearestPoly(start, extents, &filter, &startRef, startPt);
            if (!startRef)
            {
                handler->PSendSysMessage("navprobe: the {} point at ({:.1f} {:.1f} {:.1f}) has no polygon itself", startName, startX, startY,
                    startZ);
                return true;
            }
        }

        for (uint32 i = 0; i < points; ++i)
        {
            float const px = x + step[2] * i;
            float const py = y + step[0] * i;
            float const pz = z + step[1] * i;
            float const goal[3] = { py, pz, px };

            dtPolyRef goalRef = 0;
            float goalPt[3] = { 0.0f, 0.0f, 0.0f };
            dtStatus const goalStatus = query->findNearestPoly(goal, extents, &filter, &goalRef, goalPt);
            if (!goalRef)
            {
                handler->PSendSysMessage(
                    "navprobe scan-line map{} x{:.0f} y{:.0f} z{:.0f} n{} pt {}/{}: no polygon within {:.0f} yards (status 0x{:x})",
                    map->GetId(), x, y, z, points, i + 1, points, extents[0], uint32(goalStatus));
                continue;
            }

            float const gapX = goalPt[2] - px;
            float const gapY = goalPt[0] - py;
            float const gapZ = goalPt[1] - pz;
            float const gap = std::sqrt(gapX * gapX + gapY * gapY + gapZ * gapZ);
            uint32 area = 0;
            if (dtNavMesh const* nav = map->GetMapCollisionData().GetMMapData().GetNavMesh())
            {
                dtMeshTile const* tile = nullptr;
                dtPoly const* poly = nullptr;
                if (dtStatusSucceed(nav->getTileAndPolyByRef(goalRef, &tile, &poly)) && poly)
                    area = poly->getArea();
            }

            dtPolyRef pathStart = startRef;
            float pathStartPt[3] = { startPt[0], startPt[1], startPt[2] };
            if (!startRef)
            {
                pathStart = goalRef;
                pathStartPt[0] = goalPt[0];
                pathStartPt[1] = goalPt[1];
                pathStartPt[2] = goalPt[2];
            }

            dtPolyRef polys[256];
            int polyCount = 0;
            dtStatus const pathStatus = query->findPath(pathStart, goalRef, pathStartPt, goalPt, &filter, polys, &polyCount, 256);
            bool const reachesGoal = polyCount > 0 && polys[polyCount - 1] == goalRef;

            handler->PSendSysMessage(
                "navprobe scan-line map{} x{:.0f} y{:.0f} z{:.0f} n{} pt {}/{} at ({:.1f} {:.1f} {:.1f}): poly ({:.1f} {:.1f} {:.1f}) gap {:.1f} area 0x{:x} filter {} path 0x{:x} polys {} reachesGoal {}",
                map->GetId(), x, y, z, points, i + 1, points, px, py, pz, goalPt[2], goalPt[0], goalPt[1], gap,
                area, useModuleFilter ? "module" : "bare", uint32(pathStatus), polyCount, reachesGoal ? 1 : 0);
            LOG_INFO("server.worldserver",
                "navprobe scan-line map{} x{:.0f} y{:.0f} z{:.0f} n{} pt {}/{} at ({:.1f} {:.1f} {:.1f}): poly ({:.1f} {:.1f} {:.1f}) gap {:.1f} area 0x{:x} filter {} path 0x{:x} polys {} reachesGoal {}",
                map->GetId(), x, y, z, points, i + 1, points, px, py, pz, goalPt[2], goalPt[0], goalPt[1], gap,
                area, useModuleFilter ? "module" : "bare", uint32(pathStatus), polyCount, reachesGoal ? 1 : 0);
            handler->PSendSysMessage(
                "navprobe path-summary start ({:.1f} {:.1f} {:.1f}) goal ({:.1f} {:.1f} {:.1f}) status 0x{:x} polys {} reachesGoal {}",
                startRef ? startX : px, startRef ? startY : py, startRef ? startZ : pz, px, py, pz, uint32(pathStatus), polyCount,
                reachesGoal ? 1 : 0);
            LOG_INFO("server.worldserver",
                "navprobe path-summary start ({:.1f} {:.1f} {:.1f}) goal ({:.1f} {:.1f} {:.1f}) status 0x{:x} polys {} reachesGoal {}",
                startRef ? startX : px, startRef ? startY : py, startRef ? startZ : pz, px, py, pz, uint32(pathStatus), polyCount,
                reachesGoal ? 1 : 0);
        }

        return true;
    }

    static bool HandleDebugCooldownCommand(ChatHandler* handler, uint32 spell_id, uint32 end_time, Optional<uint32> item_id)
    {
        Player* player = handler->GetPlayer();

        if (!player || !spell_id || !end_time)
            return false;

        if (!sSpellMgr->GetSpellInfo(spell_id))
            return false;

        if (!item_id)
            item_id = 0;
        else if (!sItemStore.LookupEntry(*item_id))
            return false;

        if (end_time < player->GetSpellCooldownDelay(spell_id))
            player->RemoveSpellCooldown(spell_id, true);

        player->AddSpellCooldown(spell_id, *item_id, end_time, true, false);

        WorldPacket data;
        player->BuildCooldownPacket(data, SPELL_COOLDOWN_FLAG_NONE, spell_id, end_time);
        player->SendDirectMessage(&data);

        return true;
    }

    static bool HandleDebugArenaCommand(ChatHandler* /*handler*/)
    {
        sBattlegroundMgr->ToggleArenaTesting();
        return true;
    }

    static bool HandleDebugThreatListCommand(ChatHandler* handler)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
            target = handler->GetPlayer();

        ThreatManager& mgr = target->GetThreatMgr();
        if (!target->IsAlive())
        {
            handler->PSendSysMessage("{}（{}）没有存活。{}", target->GetName(), target->GetGUID().ToString(), target->IsEngaged() ? "（不过它仍在交战中，奇怪？）" : "");
            return true;
        }

        uint32 count = 0;
        auto const& threatenedByMe = target->GetThreatMgr().GetThreatenedByMeList();
        if (threatenedByMe.empty())
            handler->PSendSysMessage("{}（{}）没有威胁任何单位。", target->GetName(), target->GetGUID().ToString());
        else
        {
            handler->PSendSysMessage("被 {}（{}）威胁的单位列表", target->GetName(), target->GetGUID().ToString());
            for (auto const& pair : threatenedByMe)
            {
                Unit* unit = pair.second->GetOwner();
                handler->PSendSysMessage("   {}.   {}   （{}，生成ID {}）  - 仇恨 {}", ++count, unit->GetName(), unit->GetGUID().ToString(), unit->IsCreature() ? unit->ToCreature()->GetSpawnId() : 0, pair.second->GetThreat());
            }
            handler->SendSysMessage("被威胁单位列表结束。");
        }

        if (mgr.CanHaveThreatList())
        {
            if (!mgr.IsThreatListEmpty(true))
            {
                if (target->IsEngaged())
                    handler->PSendSysMessage("{}（{}，生成ID {}）的仇恨列表：", target->GetName(), target->GetGUID().ToString(), target->IsCreature() ? target->ToCreature()->GetSpawnId() : 0);
                else
                    handler->PSendSysMessage("{}（{}，生成ID {}）并未交战，却仍持有仇恨列表？好吧，它在这里：", target->GetName(), target->GetGUID().ToString(), target->IsCreature() ? target->ToCreature()->GetSpawnId() : 0);

                count = 0;
                Unit* fixateVictim = mgr.GetFixateTarget();
                for (ThreatReference const* ref : mgr.GetSortedThreatList())
                {
                    Unit* unit = ref->GetVictim();
                    char const* onlineStr;
                    switch (ref->GetOnlineState())
                    {
                        case ThreatReference::ONLINE_STATE_SUPPRESSED:
                            onlineStr = " [已抑制]";
                            break;
                        case ThreatReference::ONLINE_STATE_OFFLINE:
                            onlineStr = " [离线]";
                            break;
                        default:
                            onlineStr = "";
                    }
                    char const* tauntStr;
                    if (unit == fixateVictim)
                        tauntStr = " [锁定]";
                    else
                        switch (ref->GetTauntState())
                        {
                            case ThreatReference::TAUNT_STATE_TAUNT:
                                tauntStr = " [嘲讽]";
                                break;
                            case ThreatReference::TAUNT_STATE_DETAUNT:
                                tauntStr = " [消除嘲讽]";
                                break;
                            default:
                                tauntStr = "";
                        }
                    handler->PSendSysMessage("   {}.   {}   （{}）  - 仇恨 {}{}{}", ++count, unit->GetName(), unit->GetGUID().ToString(), ref->GetThreat(), tauntStr, onlineStr);
                }
                handler->SendSysMessage("仇恨列表结束。");
            }
            else if (!target->IsEngaged())
                handler->PSendSysMessage("{}（{}，生成ID {}）当前并未交战。", target->GetName(), target->GetGUID().ToString(), target->IsCreature() ? target->ToCreature()->GetSpawnId() : 0);
            else
                handler->PSendSysMessage("{}（{}，生成ID {}）似乎正在交战，却没有仇恨列表？？", target->GetName(), target->GetGUID().ToString(), target->IsCreature() ? target->ToCreature()->GetSpawnId() : 0);
        }
        else if (target->IsEngaged())
            handler->PSendSysMessage("{}（{}）当前正在交战。（该单位不能持有仇恨列表。）", target->GetName(), target->GetGUID().ToString());
        else
            handler->PSendSysMessage("{}（{}）当前并未交战。（该单位不能持有仇恨列表。）", target->GetName(), target->GetGUID().ToString());

        return true;
    }

    static bool HandleDebugThreatInfoCommand(ChatHandler* handler)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
        {
            handler->SendSysMessage(LANG_SELECT_CHAR_OR_CREATURE);
            handler->SetSentErrorMessage(true);
            return false;
        }

        handler->PSendSysMessage("{}（{}）的仇恨信息：", target->GetName(), target->GetGUID().ToString());

        ThreatManager const& mgr = target->GetThreatMgr();

        // _singleSchoolModifiers
        {
            auto& mods = mgr._singleSchoolModifiers;
            handler->SendSysMessage(" - 单系仇恨修正：");
            handler->PSendSysMessage(" |-- 物理：{:.2f}%", mods[SPELL_SCHOOL_NORMAL] * 100.0f);
            handler->PSendSysMessage(" |-- 神圣    ：{:.2f}%", mods[SPELL_SCHOOL_HOLY] * 100.0f);
            handler->PSendSysMessage(" |-- 火焰    ：{:.2f}%", mods[SPELL_SCHOOL_FIRE] * 100.0f);
            handler->PSendSysMessage(" |-- 自然  ：{:.2f}%", mods[SPELL_SCHOOL_NATURE] * 100.0f);
            handler->PSendSysMessage(" |-- 冰霜   ：{:.2f}%", mods[SPELL_SCHOOL_FROST] * 100.0f);
            handler->PSendSysMessage(" |-- 暗影  ：{:.2f}%", mods[SPELL_SCHOOL_SHADOW] * 100.0f);
            handler->PSendSysMessage(" |-- 奥术  ：{:.2f}%", mods[SPELL_SCHOOL_ARCANE] * 100.0f);
        }

        // _multiSchoolModifiers
        {
            auto& mods = mgr._multiSchoolModifiers;
            handler->PSendSysMessage(" - 多系仇恨修正（{} 条）：", mods.size());
            for (auto const& pair : mods)
                handler->PSendSysMessage(" |-- 掩码 0x{:x}：{:.2f}%", uint32(pair.first), pair.second * 100.0f);
        }

        // _redirectInfo
        {
            auto const& redirectInfo = mgr._redirectInfo;
            if (redirectInfo.empty())
                handler->SendSysMessage(" - 没有应用任何重定向");
            else
            {
                handler->PSendSysMessage(" - 正在应用 {:02} 条重定向：", redirectInfo.size());
                for (auto const& pair : redirectInfo)
                {
                    Unit* unit = ObjectAccessor::GetUnit(*target, pair.first);
                    handler->PSendSysMessage(" |-- {:02}% 转到 {}", pair.second, unit ? unit->GetName() : pair.first.ToString());
                }
            }
        }

        // _redirectRegistry
        {
            auto const& redirectRegistry = mgr._redirectRegistry;
            if (redirectRegistry.empty())
                handler->SendSysMessage(" - 没有注册任何重定向");
            else
            {
                handler->PSendSysMessage(" - {:02} 个法术可能注册了重定向", redirectRegistry.size());
                for (auto const& outerPair : redirectRegistry)
                {
                    SpellInfo const* const spell = sSpellMgr->GetSpellInfo(outerPair.first);
                    handler->PSendSysMessage(" |-- #{:06} {}（{} 条）：", outerPair.first, spell ? spell->SpellName[0] : "<未知>", outerPair.second.size());
                    for (auto const& innerPair : outerPair.second)
                    {
                        Unit* unit = ObjectAccessor::GetUnit(*target, innerPair.first);
                        handler->PSendSysMessage("   |-- {:02}% 转到 {}", innerPair.second, unit ? unit->GetName() : innerPair.first.ToString());
                    }
                }
            }
        }

        return true;
    }

    static bool HandleDebugCombatListCommand(ChatHandler* handler)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
            target = handler->GetPlayer();

        handler->PSendSysMessage("战斗引用：（战斗状态：{} | 管理器状态：{}）", target->IsInCombat(), target->GetCombatManager().HasCombat());
        for (auto const& ref : target->GetCombatManager().GetPvPCombatRefs())
        {
            Unit* unit = ref.second->GetOther(target);
            handler->PSendSysMessage("[PvP] {}（生成ID {}）", unit->GetName(), unit->IsCreature() ? unit->ToCreature()->GetSpawnId() : 0);
        }
        for (auto const& ref : target->GetCombatManager().GetPvECombatRefs())
        {
            Unit* unit = ref.second->GetOther(target);
            handler->PSendSysMessage("[PvE] {}（生成ID {}）", unit->GetName(), unit->IsCreature() ? unit->ToCreature()->GetSpawnId() : 0);
        }
        return true;
    }

    static bool HandleDebugHostileRefListCommand(ChatHandler* handler)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
            target = handler->GetSession()->GetPlayer();

        uint32 count = 0;

        handler->PSendSysMessage("{}（{}）威胁的单位列表", target->GetName(), target->GetGUID().ToString());

        for (auto const& pair : target->GetThreatMgr().GetThreatenedByMeList())
        {
            ThreatReference const* ref = pair.second;
            Creature* owner = ref->GetOwner();
            if (owner)
            {
                std::string stateStr = "";
                if (ref->IsOffline())
                    stateStr = "[离线] ";
                else if (ref->IsSuppressed())
                    stateStr = "[已抑制] ";

                handler->PSendSysMessage("   {}.   {}{}   （{}）  - 仇恨 {}", ++count, stateStr,
                    owner->GetName(), owner->GetGUID().ToString(), ref->GetThreat());
            }
            else
            {
                handler->PSendSysMessage("   {}.   无所有者  - 仇恨 {}", ++count, ref->GetThreat());
            }
        }

        handler->SendSysMessage("威胁单位列表结束。");

        // Also show combat refs that may not appear in the threat list
        // (e.g. creatures without threat lists like triggers/environmental hazards)
        handler->PSendSysMessage("战斗引用（战斗中：{} | 拥有战斗：{}）", target->IsInCombat(), target->GetCombatManager().HasCombat());
        for (auto const& ref : target->GetCombatManager().GetPvECombatRefs())
        {
            Unit* unit = ref.second->GetOther(target);
            handler->PSendSysMessage("   [PvE] {}（{}）条目：{}", unit->GetName(), unit->GetGUID().ToString(),
                unit->IsCreature() ? unit->ToCreature()->GetEntry() : 0);
        }
        for (auto const& ref : target->GetCombatManager().GetPvPCombatRefs())
        {
            Unit* unit = ref.second->GetOther(target);
            handler->PSendSysMessage("   [PvP] {}（{}）", unit->GetName(), unit->GetGUID().ToString());
        }

        return true;
    }

    static bool HandleDebugSetVehicleIdCommand(ChatHandler* handler, uint32 id)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target || target->IsVehicle())
            return false;

        //target->SetVehicleId(id);
        handler->PSendSysMessage("载具 ID 已设为 {}", id);
        return true;
    }

    static bool HandleDebugEnterVehicleCommand(ChatHandler* handler, uint32 entry, Optional<int8> seatId)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target || !target->IsVehicle())
            return false;

        if (!seatId)
            seatId = -1;

        if (!entry)
            handler->GetPlayer()->EnterVehicle(target, *seatId);
        else
        {
            Creature* passenger = nullptr;
            Acore::AllCreaturesOfEntryInRange check(handler->GetPlayer(), entry, 20.0f);
            Acore::CreatureSearcher<Acore::AllCreaturesOfEntryInRange> searcher(handler->GetPlayer(), passenger, check);
            Cell::VisitObjects(handler->GetPlayer(), searcher, 30.0f);

            if (!passenger || passenger == target)
                return false;

            passenger->EnterVehicle(target, *seatId);
        }

        handler->PSendSysMessage("单位 {} 进入了载具 {:d}", entry, *seatId);
        return true;
    }

    static bool HandleDebugSpawnVehicleCommand(ChatHandler* handler, uint32 entry, Optional<uint32> id)
    {
        float x, y, z, o = handler->GetPlayer()->GetOrientation();
        handler->GetPlayer()->GetClosePoint(x, y, z, handler->GetPlayer()->GetCombatReach());

        if (!id)
            return handler->GetPlayer()->SummonCreature(entry, x, y, z, o) != nullptr;

        CreatureTemplate const* ci = sObjectMgr->GetCreatureTemplate(entry);

        if (!ci)
            return false;

        VehicleEntry const* ve = sVehicleStore.LookupEntry(*id);

        if (!ve)
            return false;

        Creature* v = new Creature();

        Map* map = handler->GetPlayer()->GetMap();

        if (!v->Create(map->GenerateLowGuid<HighGuid::Vehicle>(), map, handler->GetSession()->GetPlayer()->GetPhaseMask(), entry, *id, x, y, z, o))
        {
            delete v;
            return false;
        }

        map->AddToMap(v->ToCreature());

        return true;
    }

    static bool HandleDebugSendLargePacketCommand(ChatHandler* handler)
    {
        std::ostringstream ss;

        while (ss.str().size() < 128000)
            ss << "这是一条用于把数据包大小推过 128000 字节的占位字符串。";

        handler->SendSysMessage(ss.str().c_str());
        return true;
    }

    static bool HandleDebugSendSetPhaseShiftCommand(ChatHandler* handler, uint32 phaseShift)
    {
        handler->GetSession()->SendSetPhaseShift(phaseShift);
        return true;
    }

    static bool HandleDebugGetItemValueCommand(ChatHandler* handler, ObjectGuid::LowType guid, uint32 index)
    {
        Item* i = handler->GetPlayer()->GetItemByGuid(ObjectGuid(HighGuid::Item, 0, guid));

        if (!i)
            return false;

        if (index >= i->GetValuesCount())
            return false;

        uint32 value = i->GetUInt32Value(index);

        handler->PSendSysMessage("物品 {}：在 {} 处的值为 {}", guid, index, value);

        return true;
    }

    static bool HandleDebugSetItemValueCommand(ChatHandler* handler, ObjectGuid::LowType guid, uint32 index, uint32 value)
    {
        Item* i = handler->GetPlayer()->GetItemByGuid(ObjectGuid(HighGuid::Item, 0, guid));

        if (!i)
            return false;

        if (index >= i->GetValuesCount())
            return false;

        i->SetUInt32Value(index, value);

        return true;
    }

    static bool HandleDebugItemExpireCommand(ChatHandler* handler, ObjectGuid::LowType guid)
    {
        Item* i = handler->GetPlayer()->GetItemByGuid(ObjectGuid(HighGuid::Item, guid));

        if (!i)
            return false;

        handler->GetPlayer()->DestroyItem(i->GetBagSlot(), i->GetSlot(), true);
        sScriptMgr->OnItemExpire(handler->GetPlayer(), i->GetTemplate());

        return true;
    }

    // Play emote animation
    static bool HandleDebugAnimCommand(ChatHandler* handler, Emote emote)
    {
        if (Unit* unit = handler->getSelectedUnit())
            unit->HandleEmoteCommand(emote);

        handler->PSendSysMessage("播放表情 {}", EnumUtils::ToConstant(emote));

        return true;
    }

    static bool HandleDebugLoSCommand(ChatHandler* handler)
    {
        if (Unit* unit = handler->getSelectedUnit())
        {
            Player* player = handler->GetSession()->GetPlayer();
            handler->PSendSysMessage("检查视线 {} -> {}：", player->GetName(), unit->GetName());
            handler->PSendSysMessage("    VMAP 视线：{}", player->IsWithinLOSInMap(unit, VMAP::ModelIgnoreFlags::Nothing, LINEOFSIGHT_CHECK_VMAP) ? "通畅" : "受阻");
            handler->PSendSysMessage("    游戏对象视线：{}", player->IsWithinLOSInMap(unit, VMAP::ModelIgnoreFlags::Nothing, LINEOFSIGHT_CHECK_GOBJECT_ALL) ? "通畅" : "受阻");
            handler->PSendSysMessage("{} {}能看到 {}。", unit->GetName(), (player->IsWithinLOSInMap(unit) ? "" : "不"), player->GetName());
            return true;
        }

        return false;
    }

    static bool HandleDebugSetAuraStateCommand(ChatHandler* handler, Optional<AuraStateType> state, bool apply)
    {
        Unit* unit = handler->getSelectedUnit();
        if (!unit)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        if (!state)
        {
            // reset all states
            for (AuraStateType s : EnumUtils::Iterate<AuraStateType>())
                unit->ModifyAuraState(s, false);
            return true;
        }

        unit->ModifyAuraState(*state, apply);
        return true;
    }

    static bool HandleDebugSetValueCommand(ChatHandler* handler, uint32 index, Variant<uint32, float> value)
    {
        WorldObject* target = handler->getSelectedObject();
        if (!target)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        if (index >= target->GetValuesCount())
        {
            handler->PSendSysMessage(LANG_TOO_BIG_INDEX, index, target->GetGUID().ToString(), target->GetValuesCount());
            return false;
        }

        if (value.holds_alternative<uint32>())
        {
            target->SetUInt32Value(index, value.get<uint32>());
            handler->PSendSysMessage(LANG_SET_UINT_FIELD, target->GetGUID().ToString(), uint32(index), uint32(value));
        }
        else if (value.holds_alternative<float>())
        {
            target->SetFloatValue(index, value.get<float>());
            handler->PSendSysMessage(LANG_SET_FLOAT_FIELD, target->GetGUID().ToString(), static_cast<float>(index), uint32(value));
        }

        return true;
    }

    static bool HandleDebugGetValueCommand(ChatHandler* handler, uint32 index, bool isInt)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        ObjectGuid guid = target->GetGUID();

        if (index >= target->GetValuesCount())
        {
            handler->PSendSysMessage(LANG_TOO_BIG_INDEX, index, guid.ToString(), target->GetValuesCount());
            return false;
        }

        if (isInt)
        {
            uint32 value = target->GetUInt32Value(index);
            handler->PSendSysMessage(LANG_GET_UINT_FIELD, guid.ToString(), index, value);
        }
        else
        {
            float value = target->GetFloatValue(index);
            handler->PSendSysMessage(LANG_GET_FLOAT_FIELD, guid.ToString(), index, value);
        }

        return true;
    }

    static bool HandleDebugMod32ValueCommand(ChatHandler* handler, uint32 index, uint32 value)
    {
        if (index >= handler->GetPlayer()->GetValuesCount())
        {
            handler->PSendSysMessage(LANG_TOO_BIG_INDEX, index, handler->GetPlayer()->GetGUID().ToString(), handler->GetPlayer()->GetValuesCount());
            return false;
        }

        uint32 currentValue = handler->GetPlayer()->GetUInt32Value(index);

        currentValue += value;
        handler->GetPlayer()->SetUInt32Value(index, currentValue);

        handler->PSendSysMessage(LANG_CHANGE_32BIT_FIELD, index, currentValue);

        return true;
    }

    static bool HandleDebugUpdateCommand(ChatHandler* handler, uint32 index, Optional<uint32> value)
    {
        Unit* unit = handler->getSelectedUnit();
        if (!unit)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        if (!index)
            return true;

        // check index
        if (unit->IsPlayer())
        {
            if (index >= PLAYER_END)
                return true;
        }
        else if (index >= UNIT_END)
            return true;

        if (!value)
        {
            value = unit->GetUInt32Value(index);

            handler->PSendSysMessage(LANG_UPDATE, unit->GetGUID().ToString(), index, *value);
            return true;
        }

        unit->SetUInt32Value(index, *value);

        handler->PSendSysMessage(LANG_UPDATE_CHANGE, unit->GetGUID().ToString(), index, *value);
        return true;
    }

    static bool HandleDebugSet32BitCommand(ChatHandler* handler, uint32 index, uint8 bit)
    {
        WorldObject* target = handler->getSelectedObject();
        if (!target)
        {
            handler->SendErrorMessage(LANG_SELECT_CHAR_OR_CREATURE);
            return false;
        }

        if (bit > 32) // uint32 = 32 bits
            return false;

        uint32 value = bit ? 1 << (bit - 1) : 0;
        target->SetUInt32Value(index, value);

        handler->PSendSysMessage(LANG_SET_32BIT_FIELD, index, value);
        return true;
    }

    static bool HandleDebugMoveflagsCommand(ChatHandler* handler, Optional<uint32> moveFlags, Optional<uint32> moveFlagsExtra)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
            target = handler->GetPlayer();

        if (!moveFlags)
        {
            //! Display case
            handler->PSendSysMessage(LANG_MOVEFLAGS_GET, target->GetUnitMovementFlags(), target->GetExtraUnitMovementFlags());
        }
        else
        {
            static uint32 const FlagsWithHandlers = MOVEMENTFLAG_MASK_HAS_PLAYER_STATUS_OPCODE |
                MOVEMENTFLAG_WALKING | MOVEMENTFLAG_SWIMMING |
                MOVEMENTFLAG_SPLINE_ENABLED;

            bool unhandledFlag = ((*moveFlags ^ target->GetUnitMovementFlags()) & ~FlagsWithHandlers) != 0;

            target->SetWalk((*moveFlags & MOVEMENTFLAG_WALKING) != 0);
            target->SetDisableGravity((*moveFlags & MOVEMENTFLAG_DISABLE_GRAVITY) != 0);
            target->SetSwim((*moveFlags & MOVEMENTFLAG_SWIMMING) != 0);
            target->SetCanFly((*moveFlags & MOVEMENTFLAG_CAN_FLY) != 0);
            target->SetWaterWalking((*moveFlags & MOVEMENTFLAG_WATERWALKING) != 0);
            target->SetFeatherFall((*moveFlags & MOVEMENTFLAG_FALLING_SLOW) != 0);
            target->SetHover((*moveFlags & MOVEMENTFLAG_HOVER) != 0);

            if (*moveFlags & (MOVEMENTFLAG_DISABLE_GRAVITY | MOVEMENTFLAG_CAN_FLY))
                *moveFlags &= ~MOVEMENTFLAG_FALLING;

            if (*moveFlags & MOVEMENTFLAG_ROOT)
            {
                target->SetControlled(true, UNIT_STATE_ROOT);
                *moveFlags &= ~MOVEMENTFLAG_MASK_MOVING;
            }

            if (target->HasUnitMovementFlag(MOVEMENTFLAG_SPLINE_ENABLED) && !(*moveFlags & MOVEMENTFLAG_SPLINE_ENABLED))
                target->StopMoving();

            if (unhandledFlag)
                target->SetUnitMovementFlags(*moveFlags);

            if (moveFlagsExtra)
            {
                target->SetExtraUnitMovementFlags(*moveFlagsExtra);
            }

            if (moveFlagsExtra || unhandledFlag)
                target->SendMovementFlagUpdate();

            handler->PSendSysMessage(LANG_MOVEFLAGS_SET, target->GetUnitMovementFlags(), target->GetExtraUnitMovementFlags());
        }

        return true;
    }

    static bool HandleDebugUnitStateCommand(ChatHandler* handler, uint32 unitState)
    {
        Unit* target = handler->getSelectedUnit();
        if (!target)
            target = handler->GetSession()->GetPlayer();

        target->ClearUnitState(target->GetUnitState());
        target->AddUnitState(unitState);

        return true;
    }

    static bool HandleWPGPSCommand(ChatHandler* handler, Optional<std::string> type)
    {
        Player* player = handler->GetSession()->GetPlayer();

        if (!type)
        {
            // waypoint_data - id, point, X, Y, Z, O, delay, move_type, action, action_chance, wpguid
            LOG_INFO("sql.dev", "(@PATH, XX, {:.3f}, {:.3f}, {:.5f}, {:.5f}, 0, 0, 0, 100, 0),", player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(), player->GetOrientation());
        }

        if (type == "sai")
        {
            // waypoint (SAI) - entry, pointid, X, Y, Z, O, delay
            LOG_INFO("sql.dev", "(@PATH, XX, {:.3f}, {:.3f}, {:.5f}, {:.5f}, 0),", player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(), player->GetOrientation());
        }

        handler->PSendSysMessage("路径点 SQL 已写入开发者 SQL 日志");
        return true;
    }

    static bool HandleDebugObjectCountCommand(ChatHandler* handler, Optional<uint32> mapId)
    {
        if (mapId)
        {
            sMapMgr->DoForAllMapsWithMapId(mapId.value(),
               [handler](Map* map) -> void
                {
                   HandleDebugObjectCountMap(handler, map);
                }
            );
        }
        else
        {
            sMapMgr->DoForAllMaps(
                [handler](Map* map) -> void
                {
                    HandleDebugObjectCountMap(handler, map);
                }
            );
        }

        return true;
    }

    class CreatureCountWorker
    {
    public:
        CreatureCountWorker() { }

        void Visit(std::unordered_map<ObjectGuid, Creature*>& creatureMap)
        {
            for (auto const& p : creatureMap)
            {
                uint32& count = creatureIds[p.second->GetEntry()];
                ++count;
            }
        }

        template<class T>
        void Visit(std::unordered_map<ObjectGuid, T*>&) { }

        std::vector<std::pair<uint32, uint32>> GetTopCreatureCount(uint32 count)
        {
            auto comp = [](std::pair<uint32, uint32> const& a, std::pair<uint32, uint32> const& b)
            {
                return a.second > b.second;
            };
            std::set<std::pair<uint32, uint32>, decltype(comp)> set(creatureIds.begin(), creatureIds.end(), comp);

            count = std::min(count, uint32(set.size()));
            std::vector<std::pair<uint32, uint32>> result(count);
            std::copy_n(set.begin(), count, result.begin());

            return result;
        }

    private:
        std::unordered_map<uint32, uint32> creatureIds;
    };

    static void HandleDebugObjectCountMap(ChatHandler* handler, Map* map)
    {
        handler->PSendSysMessage("地图 ID：{} 名称：'{}' 实例 ID：{} 生物：{} 游戏对象：{} 更新对象：{}",
                map->GetId(), map->GetMapName(), map->GetInstanceId(),
                uint64(map->GetObjectsStore().Size<Creature>()),
                uint64(map->GetObjectsStore().Size<GameObject>()),
                uint64(map->GetUpdatableObjectsCount()));

        CreatureCountWorker worker;
        TypeContainerVisitor<CreatureCountWorker, MapStoredObjectTypesContainer> visitor(worker);
        visitor.Visit(map->GetObjectsStore());

        handler->PSendSysMessage("生物数量排行：");

        for (auto&& p : worker.GetTopCreatureCount(5))
            handler->PSendSysMessage("条目：{} 数量：{}", p.first, p.second);
    }

    static bool HandleDebugDummyCommand(ChatHandler* handler)
    {
        handler->SendSysMessage("该命令目前不执行任何操作。请修改本地核心（cs_debug.cpp），让它执行你需要的测试。");
        return true;
    }

    static bool HandleDebugMapDataCommand(ChatHandler* handler)
    {
        Cell cell(handler->GetPlayer()->GetPositionX(), handler->GetPlayer()->GetPositionY());
        Map* map = handler->GetPlayer()->GetMap();

        handler->PSendSysMessage("网格X {} 网格Y {}", cell.GridX(), cell.GridY());
        handler->PSendSysMessage("单元格X {} 单元格Y {}", cell.CellX(), cell.CellY());
        handler->PSendSysMessage("已创建网格：{} / {}", map->GetCreatedGridsCount(), MAX_NUMBER_OF_GRIDS * MAX_NUMBER_OF_GRIDS);
        handler->PSendSysMessage("已加载网格：{} / {}", map->GetLoadedGridsCount(), MAX_NUMBER_OF_GRIDS * MAX_NUMBER_OF_GRIDS);
        handler->PSendSysMessage("网格中已创建单元格：{} / {}", map->GetCreatedCellsInGridCount(cell.GridX(), cell.GridY()), MAX_NUMBER_OF_CELLS * MAX_NUMBER_OF_CELLS);
        handler->PSendSysMessage("地图中已创建单元格：{} / {}", map->GetCreatedCellsInMapCount(), TOTAL_NUMBER_OF_CELLS_PER_MAP * TOTAL_NUMBER_OF_CELLS_PER_MAP);
        return true;
    }

    static bool HandleDebugBoundaryCommand(ChatHandler* handler, Optional<uint32> durationArg, Optional<EXACT_SEQUENCE("fill")> fill, Optional<EXACT_SEQUENCE("z")> checkZ)
    {
        Player* player = handler->GetPlayer();
        if (!player)
            return false;

        Creature* target = handler->getSelectedCreature();
        if (!target || !target->IsAIEnabled)
            return false;

        uint32 duration = durationArg.value_or(5 * IN_MILLISECONDS);
        if (duration > 180 * IN_MILLISECONDS) // arbitrary upper limit
            duration = 180 * IN_MILLISECONDS;

        int32 errMsg = target->AI()->VisualizeBoundary(duration, player, fill.has_value(), checkZ.has_value());
        if (errMsg > 0)
            handler->PSendSysMessage(errMsg);

        return true;
    }

    static bool HandleDebugVisibilityDataCommand(ChatHandler* handler)
    {
        Player* player = handler->GetPlayer();
        if (!player)
            return false;

        std::array<uint32, NUM_CLIENT_OBJECT_TYPES> objectByTypeCount = {};

        ObjectVisibilityContainer const& objectVisibilityContainer = player->GetObjectVisibilityContainer();
        for (auto const& kvPair : *objectVisibilityContainer.GetVisibleWorldObjectsMap())
        {
            WorldObject const* obj = kvPair.second;
            ++objectByTypeCount[obj->GetTypeId()];
        }

        uint32 zoneWideVisibleObjectsInZone = 0;
        if (ZoneWideVisibleWorldObjectsSet const* farVisibleSet = player->GetMap()->GetZoneWideVisibleWorldObjectsForZone(player->GetZoneId()))
            zoneWideVisibleObjectsInZone = farVisibleSet->size();

        handler->PSendSysMessage("可见范围：{}", player->GetVisibilityRange());
        handler->PSendSysMessage("可见生物：{}", objectByTypeCount[TYPEID_UNIT]);
        handler->PSendSysMessage("可见玩家：{}", objectByTypeCount[TYPEID_PLAYER]);
        handler->PSendSysMessage("可见游戏对象：{}", objectByTypeCount[TYPEID_GAMEOBJECT]);
        handler->PSendSysMessage("可见动态对象：{}", objectByTypeCount[TYPEID_DYNAMICOBJECT]);
        handler->PSendSysMessage("可见尸体：{}", objectByTypeCount[TYPEID_CORPSE]);
        handler->PSendSysMessage("能看到我们的玩家：{}", objectVisibilityContainer.GetVisiblePlayersMap().size());
        handler->PSendSysMessage("区域内全区域可见对象：{}", zoneWideVisibleObjectsInZone);
        return true;
    }

    static bool HandleDebugZoneStatsCommand(ChatHandler* handler, Optional<PlayerIdentifier> playerTarget)
    {
        if (!playerTarget)
            playerTarget = PlayerIdentifier::FromTargetOrSelf(handler);

        if (!playerTarget)
        {
            handler->SendErrorMessage(LANG_PLAYER_NOT_FOUND);
            return false;
        }

        Player* player = playerTarget->GetConnectedPlayer();

        if (!player)
        {
            handler->SendErrorMessage(LANG_PLAYER_NOT_FOUND);
            return false;
        }

        uint32 zoneId = player->GetZoneId();
        AreaTableEntry const* zoneEntry = sAreaTableStore.LookupEntry(zoneId);
        handler->PSendSysMessage("区域 {}（{}）内的玩家数量：{}。", zoneId, (zoneEntry ? zoneEntry->area_name[LOCALE_enUS] : "<未知>"), player->GetMap()->GetPlayerCountInZone(zoneId));
        return true;
    }

    static std::string GetLootSourceName(std::string const& type, uint32 lootId)
    {
        if (type == "creature" || type == "skinning" || type == "pickpocketing")
        {
            if (CreatureTemplate const* ct = sObjectMgr->GetCreatureTemplate(lootId))
                return ct->Name;
        }
        else if (type == "gameobject")
        {
            if (GameObjectTemplate const* gt = sObjectMgr->GetGameObjectTemplate(lootId))
                return gt->name;
        }
        else if (type == "item" || type == "disenchant" || type == "prospecting" || type == "milling")
        {
            if (ItemTemplate const* it = sObjectMgr->GetItemTemplate(lootId))
                return it->Name1;
        }
        else if (type == "fishing")
        {
            if (AreaTableEntry const* area = sAreaTableStore.LookupEntry(lootId))
                return area->area_name[LOCALE_enUS];
        }

        return "";
    }

    static char const* GetItemQualityName(uint32 quality)
    {
        static char const* const qualityNames[MAX_ITEM_QUALITY] =
        {
            "Poor", "Normal", "Uncommon", "Rare",
            "Epic", "Legendary", "Artifact", "Heirloom"
        };

        if (quality < MAX_ITEM_QUALITY)
            return qualityNames[quality];
        return "Unknown";
    }

    static void GenerateLoot(Loot& loot, LootTemplate const* tab,
        LootStore const& store, Player* player, std::string const& type, uint32 lootId)
    {
        loot.clear();
        loot.items.reserve(MAX_NR_LOOT_ITEMS);
        loot.quest_items.reserve(MAX_NR_QUEST_ITEMS);

        // Filter by the looter's conditions only for loot types that are always personal loot.
        // Creature loot never is, and gameobject and reference loot depend on the looter's group.
        bool personal = type != "creature" && type != "gameobject" && type != "reference";
        tab->Process(loot, store, LOOT_MODE_DEFAULT, player, 0, true, personal);

        if (type == "creature")
        {
            if (CreatureTemplate const* ct = sObjectMgr->GetCreatureTemplate(lootId))
                loot.generateMoneyLoot(ct->mingold, ct->maxgold);
        }
        else if (type == "gameobject")
        {
            if (GameObjectTemplateAddon const* addon = sObjectMgr->GetGameObjectTemplateAddon(lootId))
                loot.generateMoneyLoot(addon->mingold, addon->maxgold);
        }
        else if (type == "item")
        {
            if (ItemTemplate const* it = sObjectMgr->GetItemTemplate(lootId))
                loot.generateMoneyLoot(it->MinMoneyLoot, it->MaxMoneyLoot);
        }
    }

    static bool HandleDebugLootCommand(ChatHandler* handler, std::string type, uint32 lootId, Optional<uint32> count)
    {
        static std::unordered_map<std::string, LootStore*> const lootStoreMap =
        {
            { "creature",       &LootTemplates_Creature },
            { "gameobject",     &LootTemplates_Gameobject },
            { "fishing",        &LootTemplates_Fishing },
            { "item",           &LootTemplates_Item },
            { "pickpocketing",  &LootTemplates_Pickpocketing },
            { "skinning",       &LootTemplates_Skinning },
            { "disenchant",     &LootTemplates_Disenchant },
            { "prospecting",    &LootTemplates_Prospecting },
            { "milling",        &LootTemplates_Milling },
            { "spell",          &LootTemplates_Spell },
            { "reference",      &LootTemplates_Reference },
            { "mail",           &LootTemplates_Mail },
            { "player",         &LootTemplates_Player }
        };

        // Lowercase the type for case-insensitive matching
        std::transform(type.begin(), type.end(), type.begin(), ::tolower);

        auto itr = lootStoreMap.find(type);
        if (itr == lootStoreMap.end())
        {
            handler->SendErrorMessage(LANG_DEBUG_LOOT_INVALID_TYPE, type);
            return false;
        }

        LootStore const* store = itr->second;

        LootTemplate const* tab = store->GetLootFor(lootId);
        if (!tab)
        {
            handler->SendErrorMessage(LANG_DEBUG_LOOT_NO_TEMPLATE, type, lootId);
            return false;
        }

        uint32 iterations = std::min(count.value_or(1), uint32(100));
        if (iterations == 0)
            iterations = 1;

        Player* player = handler->GetPlayer();
        std::string sourceName = GetLootSourceName(type, lootId);

        // Single iteration - original behavior
        if (iterations == 1)
        {
            Loot loot;
            GenerateLoot(loot, tab, *store, player, type, lootId);

            handler->PSendSysMessage(LANG_DEBUG_LOOT_HEADER, type, sourceName, lootId);

            if (loot.items.empty() && loot.quest_items.empty() && loot.gold == 0)
            {
                handler->PSendSysMessage(LANG_DEBUG_LOOT_EMPTY);
                return true;
            }

            for (LootItem const& li : loot.items)
            {
                ItemTemplate const* proto = sObjectMgr->GetItemTemplate(li.itemid);
                std::string name = proto ? proto->Name1 : "Unknown";
                char const* qualityName = GetItemQualityName(proto ? proto->Quality : 0);
                handler->PSendSysMessage(LANG_DEBUG_LOOT_ITEM,
                    li.itemid, uint32(li.count), name, qualityName,
                    li.randomPropertyId, li.randomSuffix);
            }

            for (LootItem const& li : loot.quest_items)
            {
                ItemTemplate const* proto = sObjectMgr->GetItemTemplate(li.itemid);
                std::string name = proto ? proto->Name1 : "Unknown";
                char const* qualityName = GetItemQualityName(proto ? proto->Quality : 0);
                handler->PSendSysMessage(LANG_DEBUG_LOOT_ITEM_QUEST,
                    li.itemid, uint32(li.count), name, qualityName);
            }

            if (loot.gold > 0)
            {
                uint32 gold = loot.gold / 10000;
                uint32 silver = (loot.gold % 10000) / 100;
                uint32 copper = loot.gold % 100;
                handler->PSendSysMessage(LANG_DEBUG_LOOT_GOLD,
                    loot.gold, gold, silver, copper);
            }

            return true;
        }

        // Multi iteration - aggregate results
        struct ItemStats
        {
            uint32 totalCount = 0;
            uint32 timesDropped = 0;
            bool questItem = false;
        };

        std::map<uint32, ItemStats> itemStats;
        uint64 totalGold = 0;

        for (uint32 i = 0; i < iterations; ++i)
        {
            Loot loot;
            GenerateLoot(loot, tab, *store, player, type, lootId);

            std::set<uint32> seenThisRun;

            for (LootItem const& li : loot.items)
            {
                itemStats[li.itemid].totalCount += li.count;
                if (seenThisRun.insert(li.itemid).second)
                    itemStats[li.itemid].timesDropped++;
            }

            for (LootItem const& li : loot.quest_items)
            {
                itemStats[li.itemid].totalCount += li.count;
                itemStats[li.itemid].questItem = true;
                if (seenThisRun.insert(li.itemid).second)
                    itemStats[li.itemid].timesDropped++;
            }

            totalGold += loot.gold;
        }

        handler->PSendSysMessage(LANG_DEBUG_LOOT_HEADER_MULTI,
            type, sourceName, lootId, iterations);

        if (itemStats.empty() && totalGold == 0)
        {
            handler->PSendSysMessage(LANG_DEBUG_LOOT_EMPTY);
            return true;
        }

        for (auto const& [itemId, stats] : itemStats)
        {
            ItemTemplate const* proto = sObjectMgr->GetItemTemplate(itemId);
            std::string name = proto ? proto->Name1 : "Unknown";
            char const* qualityName = GetItemQualityName(proto ? proto->Quality : 0);
            uint32 dropPct = (stats.timesDropped * 10000) / iterations;

            if (stats.questItem)
                handler->PSendSysMessage(LANG_DEBUG_LOOT_ITEM_QUEST_MULTI,
                    itemId, stats.totalCount, name, qualityName,
                    stats.timesDropped, iterations, dropPct / 100, dropPct % 100);
            else
                handler->PSendSysMessage(LANG_DEBUG_LOOT_ITEM_MULTI,
                    itemId, stats.totalCount, name, qualityName,
                    stats.timesDropped, iterations, dropPct / 100, dropPct % 100);
        }

        if (totalGold > 0)
        {
            uint32 avgGold = static_cast<uint32>(totalGold / iterations);
            uint32 gold = avgGold / 10000;
            uint32 silver = (avgGold % 10000) / 100;
            uint32 copper = avgGold % 100;
            handler->PSendSysMessage(LANG_DEBUG_LOOT_GOLD_MULTI,
                avgGold, gold, silver, copper, iterations);
        }

        return true;
    }

    static bool HandleDebugFactionChangeCommand(ChatHandler* handler, Optional<PlayerIdentifier> playerTarget)
    {
        if (!playerTarget)
            playerTarget = PlayerIdentifier::FromTarget(handler);

        if (!playerTarget)
        {
            handler->SendErrorMessage(LANG_PLAYER_NOT_FOUND);
            return false;
        }

        ObjectGuid guid = playerTarget->GetGUID();
        std::string name = playerTarget->GetName();

        CharacterCacheEntry const* playerData = sCharacterCache->GetCharacterCacheByGuid(guid);
        if (!playerData)
        {
            handler->SendErrorMessage(LANG_PLAYER_NOT_FOUND);
            return false;
        }

        // Query at_login flags and money from the database (synchronous)
        CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_CHAR_AT_LOGIN_TITLES_MONEY);
        stmt->SetData(0, guid.GetCounter());
        PreparedQueryResult result = CharacterDatabase.Query(stmt);

        if (!result)
        {
            handler->SendErrorMessage(LANG_PLAYER_NOT_FOUND);
            return false;
        }

        Field* fields = result->Fetch();
        uint32 atLoginFlags = fields[0].Get<uint16>();
        uint32 money = fields[2].Get<uint32>();

        // Header
        handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_HEADER, name, guid.GetCounter());

        // AT_LOGIN flags
        bool hasFactionFlag = (atLoginFlags & AT_LOGIN_CHANGE_FACTION) != 0;
        bool hasRaceFlag = (atLoginFlags & AT_LOGIN_CHANGE_RACE) != 0;

        if (hasFactionFlag)
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_FLAG_FACTION);
        if (hasRaceFlag)
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_FLAG_RACE);
        if (!hasFactionFlag && !hasRaceFlag)
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_FLAG_NONE);

        // Faction-change-only checks (guild, arena captain, mail, auctions)
        if (hasFactionFlag)
        {
            // Guild check
            if (playerData->GuildId && !sWorld->getBoolConfig(CONFIG_ALLOW_TWO_SIDE_INTERACTION_GUILD))
            {
                std::string guildName = sGuildMgr->GetGuildNameById(playerData->GuildId);
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_GUILD_FAIL, guildName);
            }
            else
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_GUILD_OK);

            // Arena team captain check
            if (sArenaTeamMgr->GetArenaTeamByCaptain(guid))
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_ARENA_CAPTAIN_FAIL);
            else
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_ARENA_CAPTAIN_OK);

            // Mail check
            if (playerData->MailCount)
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_MAIL_FAIL, playerData->MailCount);
            else
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_MAIL_OK);

            // Auction check - same check as CharacterHandler.cpp
            if (sAuctionMgr->HasAuctionsBlockingFactionChange(guid, playerData->Race))
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_AUCTION_FAIL);
            else
                handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_AUCTION_OK);
        }
        else
        {
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_NA);
        }

        // Gold limit check
        uint32 maxMoney = sWorld->getIntConfig(CONFIG_CHANGE_FACTION_MAX_MONEY);
        if (maxMoney && money > maxMoney)
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_GOLD_FAIL, money, maxMoney);
        else if (maxMoney)
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_GOLD_OK, money, maxMoney);
        else
            handler->PSendSysMessage(LANG_DEBUG_FACTIONCHANGE_GOLD_NOLIMIT, money);

        return true;
    }
};

void AddSC_debug_commandscript()
{
    new debug_commandscript();
}
