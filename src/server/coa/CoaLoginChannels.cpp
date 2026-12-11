/*
 * Copyright (C) 2016+ AzerothCore <www.azerothcore.org>, released under GNU AGPL v3 license: https://github.com/azerothcore/azerothcore-wotlk/blob/master/LICENSE-AGPL3
 */

#include "Channel.h"
#include "ChannelMgr.h"
#include "DBCStores.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "WorldSession.h"

namespace
{
    class CoaLoginChannels final : public PlayerScript
    {
    public:
        CoaLoginChannels() : PlayerScript("CoaLoginChannels", { PLAYERHOOK_ON_LOGIN }) { }

        void OnPlayerLogin(Player* player) override
        {
            if (!player)
                return;

            WorldSession* session = player->GetSession();
            if (!session || session->IsBot())
                return;

            ChannelMgr* channelMgr = ChannelMgr::forTeam(player->GetTeamId());
            if (!channelMgr)
                return;

            uint32 const localeIndex = uint32(session->GetSessionDbcLocale());
            for (uint32 i = 0; i < sChatChannelsStore.GetNumRows(); ++i)
            {
                ChatChannelsEntry const* entry = sChatChannelsStore.LookupEntry(i);
                if (!entry || !(entry->flags & CHANNEL_DBC_FLAG_GLOBAL))
                    continue;

                char const* name = (localeIndex < 16) ? entry->pattern[localeIndex] : nullptr;
                if (!name || !*name)
                    name = entry->pattern[0];
                if (!name || !*name)
                    continue;

                Channel* channel = channelMgr->GetJoinChannel(name, entry->ChannelID);
                if (channel)
                {
                    channel->JoinChannel(player, "");
                    LOG_INFO("coa", "CoaLoginChannels: {} auto-joined channel {} ({}).", player->GetName(), entry->ChannelID, name);
                }
            }
        }
    };
}

void AddSC_CoaLoginChannels()
{
    new CoaLoginChannels();
}
