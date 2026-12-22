/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "CharacterCache.h"
#include "Chat.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "Guild.h"
#include "GuildMgr.h"
#include "Language.h"
#include "Log.h"
#include "ObjectGuid.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "World.h"
#include <set>
#include <string>
#include <vector>

namespace
{
char const* const DEFAULT_STARTER_GUILD_NAME = "机器人服务中心";
char const* const DEFAULT_STARTER_GUILD_LEADER = "王大宝";
char const* const DEFAULT_BOT_ACCOUNT_PREFIX = "rndbot";
char const* const DEFAULT_GUILD_MOTD = "No message set.";

struct StarterGuildSettings
{
    bool enabled = false;
    std::string name = DEFAULT_STARTER_GUILD_NAME;
    std::string leaderName = DEFAULT_STARTER_GUILD_LEADER;
    bool createMissing = true;
    bool bots = true;
    bool welcome = true;
    bool migrateExisting = true;
    std::string botAccountPrefix = DEFAULT_BOT_ACCOUNT_PREFIX;
};

struct GuildMemberState
{
    bool found = false;
    uint32 guildId = 0;
    uint8 rank = 0;
};

StarterGuildSettings starterGuild;
ObjectGuid starterLeaderGuid = ObjectGuid::Empty;

void LoadStarterGuildSettings()
{
    starterGuild.enabled = sConfigMgr->GetOption<bool>("CoA.StarterGuild.Enable", false);
    starterGuild.name = sConfigMgr->GetOption<std::string>("CoA.StarterGuild.Name", DEFAULT_STARTER_GUILD_NAME);
    starterGuild.leaderName = sConfigMgr->GetOption<std::string>("CoA.StarterGuild.LeaderName", DEFAULT_STARTER_GUILD_LEADER);
    starterGuild.createMissing = sConfigMgr->GetOption<bool>("CoA.StarterGuild.CreateMissing", true);
    starterGuild.bots = sConfigMgr->GetOption<bool>("CoA.StarterGuild.Bots", false);
    starterGuild.welcome = sConfigMgr->GetOption<bool>("CoA.StarterGuild.Welcome", true);
    starterGuild.migrateExisting = sConfigMgr->GetOption<bool>("CoA.StarterGuild.MigrateExisting", false);
    starterGuild.botAccountPrefix = sConfigMgr->GetOption<std::string>("CoA.RandomBotAccountPrefix", DEFAULT_BOT_ACCOUNT_PREFIX);

    if (starterGuild.name.empty())
        starterGuild.name = DEFAULT_STARTER_GUILD_NAME;

    if (starterGuild.leaderName.empty())
        starterGuild.leaderName = DEFAULT_STARTER_GUILD_LEADER;

    if (starterGuild.botAccountPrefix.empty())
        starterGuild.botAccountPrefix = DEFAULT_BOT_ACCOUNT_PREFIX;

    if (starterGuild.enabled && !sWorld->getBoolConfig(CONFIG_ALLOW_TWO_SIDE_INTERACTION_GUILD))
        LOG_WARN("coa", "CoA.StarterGuild: 已启用，但 AllowTwoSide.Interaction.Guild = 0，跨阵营成员会被 Guild::AddMember 拒绝。");
}

bool IsBotSession(Player* player)
{
    WorldSession* session = player->GetSession();
    return session && session->IsBot();
}

bool IsLeaderCharacter(Player* player)
{
    return player->GetName() == starterGuild.leaderName;
}

void SendWelcome(Player* player)
{
    if (!starterGuild.welcome || !player->GetSession())
        return;

    ChatHandler(player->GetSession()).SendSysMessage(
        Acore::StringFormat("欢迎来到艾泽拉斯！你已加入跨阵营新人公会「{}」，公会频道用 /g 发言。", starterGuild.name));
}

ObjectGuid FindCharacterGuidByName(std::string const& name)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_CHARACTER_GUID_BY_NAME);
    stmt->SetData(0, name);
    PreparedQueryResult result = CharacterDatabase.Query(stmt);
    if (!result)
        return ObjectGuid::Empty;

    return ObjectGuid::Create<HighGuid::Player>((*result)[0].Get<uint32>());
}

GuildMemberState FindGuildMember(ObjectGuid guid)
{
    GuildMemberState state;
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_GUILD_MEMBER_BY_GUID);
    stmt->SetData(0, guid.GetCounter());
    PreparedQueryResult result = CharacterDatabase.Query(stmt);
    if (!result)
        return state;

    state.found = true;
    state.guildId = (*result)[0].Get<uint32>();
    state.rank = (*result)[1].Get<uint8>();
    return state;
}

void SetGuildMemberRank(ObjectGuid guid, uint8 rank)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_UPD_GUILD_MEMBER_RANK_SYNCH);
    stmt->SetData(0, rank);
    stmt->SetData(1, guid.GetCounter());
    CharacterDatabase.DirectExecute(stmt);
}

void InsertGuildMember(uint32 guildId, ObjectGuid guid, uint8 rank)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_INS_GUILD_MEMBER_SYNCH);
    stmt->SetData(0, guildId);
    stmt->SetData(1, guid.GetCounter());
    stmt->SetData(2, rank);
    stmt->SetData(3, std::string());
    stmt->SetData(4, std::string());
    CharacterDatabase.DirectExecute(stmt);
}

void SetGuildLeader(uint32 guildId, ObjectGuid leaderGuid)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_UPD_GUILD_LEADER_SYNCH);
    stmt->SetData(0, leaderGuid.GetCounter());
    stmt->SetData(1, guildId);
    CharacterDatabase.DirectExecute(stmt);
}

void DeleteGuildMemberRow(ObjectGuid guid)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_DEL_GUILD_MEMBER_SYNCH);
    stmt->SetData(0, guid.GetCounter());
    CharacterDatabase.DirectExecute(stmt);
}

void LogGuildTeardown(Guild* guild)
{
    if (!guild)
        return;

    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_GUILD_BANK_CONTENT_COUNT);
    stmt->SetData(0, guild->GetId());
    stmt->SetData(1, guild->GetId());
    stmt->SetData(2, guild->GetId());
    uint32 items = 0;
    uint32 tabs = 0;
    uint32 rights = 0;
    if (PreparedQueryResult result = CharacterDatabase.Query(stmt))
    {
        items = (*result)[0].Get<uint32>();
        tabs = (*result)[1].Get<uint32>();
        rights = (*result)[2].Get<uint32>();
    }

    LOG_INFO("coa", "CoA.StarterGuild: 公会「{}」（id {}）即将解散，guild_bank_item {} 行、guild_bank_tab {} 行、guild_bank_right {} 行。", guild->GetName(), guild->GetId(), items, tabs, rights);
}

uint32 InsertGuildRow(ObjectGuid leaderGuid)
{
    uint32 guildId = sGuildMgr->GenerateGuildId();
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_INS_GUILD_SYNCH);
    stmt->SetData(0, guildId);
    stmt->SetData(1, starterGuild.name);
    stmt->SetData(2, leaderGuid.GetCounter());
    stmt->SetData(3, std::string());
    stmt->SetData(4, DEFAULT_GUILD_MOTD);
    stmt->SetData(5, uint32(GameTime::GetGameTime().count()));
    stmt->SetData(6, uint32(0));
    stmt->SetData(7, uint32(0));
    stmt->SetData(8, uint32(0));
    stmt->SetData(9, uint32(0));
    stmt->SetData(10, uint32(0));
    stmt->SetData(11, uint64(0));
    CharacterDatabase.DirectExecute(stmt);
    return guildId;
}

void InsertGuildRankRow(uint32 guildId, uint8 rankId, uint32 nameEntry, uint32 rights, LocaleConstant locale)
{
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_INS_GUILD_RANK_SYNCH);
    stmt->SetData(0, guildId);
    stmt->SetData(1, rankId);
    stmt->SetData(2, sObjectMgr->GetAcoreString(nameEntry, locale));
    stmt->SetData(3, rights);
    stmt->SetData(4, uint32(0));
    CharacterDatabase.DirectExecute(stmt);
}

void CreateGuildRankRows(uint32 guildId, LocaleConstant locale)
{
    uint32 const chatRights = GR_RIGHT_GCHATLISTEN | GR_RIGHT_GCHATSPEAK;
    InsertGuildRankRow(guildId, GR_GUILDMASTER, LANG_GUILD_MASTER, GR_RIGHT_ALL, locale);
    InsertGuildRankRow(guildId, GR_OFFICER, LANG_GUILD_OFFICER, GR_RIGHT_ALL, locale);
    InsertGuildRankRow(guildId, GR_VETERAN, LANG_GUILD_VETERAN, chatRights, locale);
    InsertGuildRankRow(guildId, GR_MEMBER, LANG_GUILD_MEMBER, chatRights, locale);
    InsertGuildRankRow(guildId, GR_INITIATE, LANG_GUILD_INITIATE, chatRights, locale);
}

void EnforceStarterGuildLeader(uint32 guildId, ObjectGuid currentLeader)
{
    if (currentLeader != starterLeaderGuid)
    {
        if (!currentLeader.IsEmpty())
        {
            GuildMemberState oldLeader = FindGuildMember(currentLeader);
            if (oldLeader.found && oldLeader.guildId == guildId && oldLeader.rank == GR_GUILDMASTER)
                SetGuildMemberRank(currentLeader, GR_OFFICER);
        }

        SetGuildLeader(guildId, starterLeaderGuid);
        LOG_INFO("coa", "CoA.StarterGuild: 公会「{}」原会长 {} 已改为普通官员，会长改为 {}。", starterGuild.name, currentLeader.ToString(), starterGuild.leaderName);
    }

    GuildMemberState leaderMember = FindGuildMember(starterLeaderGuid);
    if (leaderMember.found && leaderMember.guildId == guildId)
    {
        if (leaderMember.rank != GR_GUILDMASTER)
        {
            SetGuildMemberRank(starterLeaderGuid, GR_GUILDMASTER);
            LOG_INFO("coa", "CoA.StarterGuild: 会长 {} 的公会等级已修正为会长。", starterGuild.leaderName);
        }

        return;
    }

    if (leaderMember.found)
        LOG_WARN("coa", "CoA.StarterGuild: 会长 {} 原属公会 {}，已从该公会迁出。", starterGuild.leaderName, leaderMember.guildId);

    InsertGuildMember(guildId, starterLeaderGuid, GR_GUILDMASTER);
    LOG_INFO("coa", "CoA.StarterGuild: 会长 {} 已加入公会「{}」。", starterGuild.leaderName, starterGuild.name);
}

void PrepareStarterGuild()
{
    starterLeaderGuid = ObjectGuid::Empty;

    if (!starterGuild.enabled)
        return;

    starterLeaderGuid = FindCharacterGuidByName(starterGuild.leaderName);
    if (starterLeaderGuid.IsEmpty())
    {
        LOG_ERROR("coa", "CoA.StarterGuild: characters 表中找不到会长角色「{}」，本次启动不创建公会、不纠正会长。", starterGuild.leaderName);
        return;
    }

    uint32 guildId = 0;
    ObjectGuid currentLeader = ObjectGuid::Empty;
    CharacterDatabasePreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_GUILD_ID_LEADER_BY_NAME);
    stmt->SetData(0, starterGuild.name);
    if (PreparedQueryResult result = CharacterDatabase.Query(stmt))
    {
        guildId = (*result)[0].Get<uint32>();
        currentLeader = ObjectGuid::Create<HighGuid::Player>((*result)[1].Get<uint32>());
    }

    if (!guildId)
    {
        if (!starterGuild.createMissing)
        {
            LOG_INFO("coa", "CoA.StarterGuild: 已启用，公会「{}」不存在，且 CreateMissing = 0。", starterGuild.name);
            return;
        }

        guildId = InsertGuildRow(starterLeaderGuid);
        CreateGuildRankRows(guildId, sWorld->GetDefaultDbcLocale());
        InsertGuildMember(guildId, starterLeaderGuid, GR_GUILDMASTER);
        LOG_INFO("coa", "CoA.StarterGuild: 已创建公会「{}」（id {}，会长 {}）。", starterGuild.name, guildId, starterGuild.leaderName);
        return;
    }

    EnforceStarterGuildLeader(guildId, currentLeader);
    LOG_INFO("coa", "CoA.StarterGuild: 公会「{}」（id {}）就绪，会长 {}。", starterGuild.name, guildId, starterGuild.leaderName);
}

Guild* CreateStarterGuildFromLeader(Player* founder)
{
    Guild* guild = new Guild();
    if (!guild->Create(founder, starterGuild.name))
    {
        LOG_ERROR("coa", "CoA.StarterGuild: 创建公会「{}」失败。", starterGuild.name);
        delete guild;
        return nullptr;
    }

    sGuildMgr->AddGuild(guild);
    starterLeaderGuid = founder->GetGUID();
    LOG_INFO("coa", "CoA.StarterGuild: 已创建公会「{}」（id {}，会长 {}）。", starterGuild.name, guild->GetId(), founder->GetName());
    return guild;
}

void JoinStarterGuild(Player* player, bool isBot)
{
    if (!starterGuild.enabled || !player || !player->GetSession())
        return;

    Guild* guild = sGuildMgr->GetGuildByName(starterGuild.name);
    if (!guild)
    {
        if (isBot || !starterGuild.createMissing || !IsLeaderCharacter(player))
        {
            LOG_DEBUG("coa", "CoA.StarterGuild: 公会「{}」不存在，{} 暂不入会。", starterGuild.name, player->GetName());
            return;
        }

        CreateStarterGuildFromLeader(player);
        return;
    }

    if (player->GetGuildId() == guild->GetId())
        return;

    if (!isBot)
    {
        if (player->GetGuildId())
        {
            LOG_DEBUG("coa", "CoA.StarterGuild: 玩家 {} 已在公会 {}，保持不变。", player->GetName(), player->GetGuildId());
            return;
        }

        if (guild->AddMember(player->GetGUID()))
        {
            LOG_INFO("coa", "CoA.StarterGuild: 玩家 {} 加入公会「{}」。", player->GetName(), starterGuild.name);
            SendWelcome(player);
        }

        return;
    }

    if (uint32 currentGuildId = player->GetGuildId())
    {
        if (Guild* current = sGuildMgr->GetGuildById(currentGuildId))
        {
            if (current->GetMemberCount() <= 1)
                LogGuildTeardown(current);

            current->DeleteMember(player->GetGUID(), false, false, true);
            LOG_DEBUG("coa", "CoA.StarterGuild: 机器人 {} 已从公会 {} 迁出。", player->GetName(), currentGuildId);
        }
        else
        {
            DeleteGuildMemberRow(player->GetGUID());
            player->SetInGuild(0);
        }
    }

    if (guild->AddMember(player->GetGUID()))
        LOG_DEBUG("coa", "CoA.StarterGuild: 机器人 {} 加入公会「{}」。", player->GetName(), starterGuild.name);
    else
        LOG_WARN("coa", "CoA.StarterGuild: 机器人 {} 未能加入公会「{}」。", player->GetName(), starterGuild.name);
}

void MigrateExistingBots()
{
    if (!starterGuild.enabled || !starterGuild.migrateExisting || starterGuild.botAccountPrefix.empty())
        return;

    Guild* guild = sGuildMgr->GetGuildByName(starterGuild.name);
    if (!guild)
    {
        LOG_ERROR("coa", "CoA.StarterGuild: MigrateExisting 已开启，但公会「{}」不存在，跳过启动迁移。", starterGuild.name);
        return;
    }

    std::string const pattern = starterGuild.botAccountPrefix + "%";
    LoginDatabasePreparedStatement* accountStmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_ACCOUNT_IDS_BY_USERNAME_PREFIX);
    accountStmt->SetData(0, pattern);
    PreparedQueryResult accounts = LoginDatabase.Query(accountStmt);
    if (!accounts)
    {
        LOG_INFO("coa", "CoA.StarterGuild: 没有账号前缀为「{}」的机器人账号。", starterGuild.botAccountPrefix);
        return;
    }

    std::vector<uint32> accountIds;
    std::set<uint32> botAccounts;
    do
    {
        uint32 accountId = (*accounts)[0].Get<uint32>();
        accountIds.push_back(accountId);
        botAccounts.insert(accountId);
    } while (accounts->NextRow());

    uint32 const starterGuildId = guild->GetId();
    uint32 migrated = 0;
    uint32 failed = 0;
    uint32 skippedRealGuilds = 0;

    for (uint32 accountId : accountIds)
    {
        CharacterDatabasePreparedStatement* charStmt = CharacterDatabase.GetPreparedStatement(CHAR_SEL_CHAR_GUID_NAME_BY_ACC);
        charStmt->SetData(0, accountId);
        PreparedQueryResult characters = CharacterDatabase.Query(charStmt);
        if (!characters)
            continue;

        do
        {
            ObjectGuid botGuid = ObjectGuid::Create<HighGuid::Player>((*characters)[0].Get<uint32>());
            if (botGuid == starterLeaderGuid)
                continue;

            uint32 currentGuildId = sCharacterCache->GetCharacterGuildIdByGuid(botGuid);
            if (currentGuildId == starterGuildId)
                continue;

            if (Guild* current = currentGuildId ? sGuildMgr->GetGuildById(currentGuildId) : nullptr)
            {
                CharacterCacheEntry const* leaderEntry = sCharacterCache->GetCharacterCacheByGuid(current->GetLeaderGUID());
                if (!leaderEntry || botAccounts.count(leaderEntry->AccountId) == 0)
                {
                    ++skippedRealGuilds;
                    continue;
                }

                if (current->GetMemberCount() <= 1)
                    LogGuildTeardown(current);

                current->DeleteMember(botGuid, false, false, true);
            }
            else if (currentGuildId)
            {
                DeleteGuildMemberRow(botGuid);
                sCharacterCache->UpdateCharacterGuildId(botGuid, 0);
            }

            if (guild->AddMember(botGuid))
                ++migrated;
            else
                ++failed;
        } while (characters->NextRow());
    }

    LOG_INFO("coa", "CoA.StarterGuild: 启动迁移完成，{} 个机器人迁入公会「{}」，{} 个失败，{} 个留在真人工会。", migrated, starterGuild.name, failed, skippedRealGuilds);
}

class coa_starter_guild_world : public WorldScript
{
public:
    coa_starter_guild_world() : WorldScript("coa_starter_guild_world", { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_LOAD_CUSTOM_DATABASE_TABLE, WORLDHOOK_ON_STARTUP }) { }

    void OnAfterConfigLoad(bool) override
    {
        LoadStarterGuildSettings();
    }

    void OnLoadCustomDatabaseTable() override
    {
        PrepareStarterGuild();
    }

    void OnStartup() override
    {
        if (!starterGuild.enabled)
        {
            LOG_INFO("coa", "CoA.StarterGuild: 未启用。");
            return;
        }

        if (Guild* guild = sGuildMgr->GetGuildByName(starterGuild.name))
            LOG_INFO("coa", "CoA.StarterGuild: 已启用，公会「{}」（id {}）现有 {} 名成员，会长 {}。", starterGuild.name, guild->GetId(), guild->GetMemberCount(), starterGuild.leaderName);
        else
            LOG_INFO("coa", "CoA.StarterGuild: 已启用，公会「{}」尚不存在，等待会长 {} 登录时补建。", starterGuild.name, starterGuild.leaderName);

        MigrateExistingBots();
    }
};

class coa_starter_guild_player : public PlayerScript
{
public:
    coa_starter_guild_player() : PlayerScript("coa_starter_guild_player", { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_FIRST_LOGIN }) { }

    void OnPlayerLogin(Player* player) override
    {
        if (!player || !starterGuild.enabled || !starterGuild.bots || !IsBotSession(player))
            return;

        JoinStarterGuild(player, true);
    }

    void OnPlayerFirstLogin(Player* player) override
    {
        if (!player || IsBotSession(player))
            return;

        JoinStarterGuild(player, false);
    }
};
}

void AddSC_CoAStarterGuild()
{
    new coa_starter_guild_world();
    new coa_starter_guild_player();
}
