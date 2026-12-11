#include "CoAWeekendXpMgr.h"

#include "Chat.h"
#include "CommandScript.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "WorldScript.h"

namespace
{
    char const* const DayNames[7] = { "周日", "周一", "周二", "周三", "周四", "周五", "周六" };

    std::string DayList(uint32 mask)
    {
        std::string result;
        for (uint8 day = 0; day < 7; ++day)
        {
            if (!(mask & (1u << day)))
                continue;

            if (!result.empty())
                result += ",";

            result += DayNames[day];
        }

        return result.empty() ? std::string("无") : result;
    }

    class CoAWeekendXpPlayerScript : public PlayerScript
    {
    public:
        CoAWeekendXpPlayerScript() : PlayerScript("coa_weekend_xp_player", {
            PLAYERHOOK_ON_LOGIN,
            PLAYERHOOK_ON_LOGOUT,
            PLAYERHOOK_ON_GIVE_EXP
        }) { }

        void OnPlayerLogin(Player* player) override
        {
            CoAWeekendXp::Mgr::Instance().OnPlayerLogin(player);
        }

        void OnPlayerLogout(Player* player) override
        {
            CoAWeekendXp::Mgr::Instance().OnPlayerLogout(player);
        }

        void OnPlayerGiveXP(Player* player, uint32& amount, Unit* victim, uint8 xpSource) override
        {
            CoAWeekendXp::Mgr::Instance().OnPlayerGiveXP(player, amount, victim, xpSource);
        }
    };

    class CoAWeekendXpWorldScript : public WorldScript
    {
    public:
        CoAWeekendXpWorldScript() : WorldScript("coa_weekend_xp_world", {
            WORLDHOOK_ON_AFTER_CONFIG_LOAD,
            WORLDHOOK_ON_UPDATE
        }) { }

        void OnAfterConfigLoad(bool /*reload*/) override
        {
            CoAWeekendXp::Mgr::Instance().LoadConfig();
        }

        void OnUpdate(uint32 diff) override
        {
            CoAWeekendXp::Mgr::Instance().OnUpdate(diff);
        }
    };

    class CoAWeekendXpCommandScript : public CommandScript
    {
    public:
        CoAWeekendXpCommandScript() : CommandScript("coa_weekend_xp_commands") { }

        Acore::ChatCommands::ChatCommandTable GetCommands() const override
        {
            using namespace Acore::ChatCommands;
            static ChatCommandTable weekendXpCommands =
            {
                { "status", HandleStatus, SEC_GAMEMASTER, Console::Yes }
            };
            static ChatCommandTable commands =
            {
                { "weekendxp", weekendXpCommands }
            };

            return commands;
        }

        static bool HandleStatus(ChatHandler* handler)
        {
            CoAWeekendXp::Mgr const& mgr = CoAWeekendXp::Mgr::Instance();
            CoAWeekendXp::Settings const settings = mgr.Snapshot();

            handler->PSendSysMessage("周末双倍经验：{}，倍率 x{:.2f}", settings.Enabled ? "开启" : "关闭",
                settings.Multiplier);

            if (settings.Schedule.Empty())
            {
                handler->PSendSysMessage("  生效时间配置无效（CoA.WeekendXP.Days），当前永不生效。");
            }
            else
            {
                handler->PSendSysMessage("  生效时间：{} {:02}:00-{:02}:00（服务器本地时间）",
                    DayList(settings.Schedule.DaysMask()), int32(settings.Schedule.StartHour()),
                    int32(settings.Schedule.EndHour()));
            }

            bool const active = mgr.IsActiveNow();
            uint32 const remaining = mgr.SecondsUntilChange();

            if (active)
                handler->PSendSysMessage("  当前状态：生效中，剩余 {}", CoAWeekendXp::Mgr::FormatDuration(remaining));
            else if (settings.Schedule.Empty() || settings.Multiplier <= 1.0f || !settings.Enabled)
                handler->PSendSysMessage("  当前状态：未生效。");
            else
                handler->PSendSysMessage("  当前状态：未生效，{} 后开始", CoAWeekendXp::Mgr::FormatDuration(remaining));

            handler->PSendSysMessage("  经验来源：击杀 {}，任务 {}，探索 {}，专业 {}，其它 {}",
                settings.Kill ? "开" : "关", settings.Quest ? "开" : "关",
                settings.Explore ? "开" : "关", settings.Profession ? "开" : "关", settings.Other ? "开" : "关");
            handler->PSendSysMessage("  机器人（前缀 \"{}\"）：{}", settings.BotAccountPrefix,
                settings.ApplyToBots ? "同样加成" : "不生效");
            handler->PSendSysMessage("  登录提醒 {}，开始/结束广播 {}", settings.LoginNotice ? "开" : "关",
                settings.Broadcast ? "开" : "关");

            return true;
        }
    };
}

void AddSC_coa_weekend_xp()
{
    new CoAWeekendXpPlayerScript();
    new CoAWeekendXpWorldScript();
    new CoAWeekendXpCommandScript();
}
