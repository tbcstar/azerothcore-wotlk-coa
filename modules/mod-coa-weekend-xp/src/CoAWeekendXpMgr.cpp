#include "CoAWeekendXpMgr.h"

#include "AccountMgr.h"
#include "Chat.h"
#include "Config.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "Timer.h"
#include "WorldSession.h"
#include "WorldSessionMgr.h"

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <limits>

namespace
{
    // How often the world thread re-evaluates the window for the start/end broadcast.
    constexpr uint32 StateCheckInterval = 1000;

    std::tm LocalNow()
    {
        return Acore::Time::TimeBreakdown();
    }

    uint32 WeeklyMinuteOf(std::tm const& now)
    {
        return CoAWeekendXp::WeeklyMinute(uint8(now.tm_wday), uint8(now.tm_hour), uint8(now.tm_min));
    }

    // Seconds until the active window ends, or until the next one starts when it is not active.
    uint32 RemainingSeconds(CoAWeekendXp::Settings const& settings, std::tm const& now)
    {
        uint32 const minute = WeeklyMinuteOf(now);
        uint32 const minutes = settings.Schedule.ContainsMinute(minute)
            ? settings.Schedule.MinutesUntilEnd(minute)
            : settings.Schedule.MinutesUntilStart(minute);

        if (!minutes)
            return 0;

        uint32 const seconds = minutes * 60;
        return seconds > uint32(now.tm_sec) ? seconds - uint32(now.tm_sec) : 0;
    }

    std::string Trim(std::string const& value)
    {
        size_t const first = value.find_first_not_of(" \t");
        if (first == std::string::npos)
            return {};

        size_t const last = value.find_last_not_of(" \t");
        return value.substr(first, last - first + 1);
    }

    std::vector<uint8> ParseDays(std::string const& value)
    {
        std::vector<uint8> days;
        size_t begin = 0;

        while (true)
        {
            size_t const end = value.find(',', begin);
            size_t const length = end == std::string::npos ? std::string::npos : end - begin;
            std::string const piece = Trim(value.substr(begin, length));

            if (!piece.empty())
            {
                char* parsed = nullptr;
                long const day = std::strtol(piece.c_str(), &parsed, 10);
                if (parsed && *parsed == '\0' && parsed != piece.c_str() && day >= 0 && day <= 6)
                    days.push_back(uint8(day));
                else
                    LOG_ERROR("module",
                        "CoA.WeekendXP.Days: invalid entry '{}', expected 0-6 with 0 = Sunday; entry ignored.", piece);
            }

            if (end == std::string::npos)
                break;

            begin = end + 1;
        }

        return days;
    }

    uint8 ParseHour(char const* key, int32 fallback, uint8 maximum)
    {
        int32 const value = sConfigMgr->GetOption<int32>(key, fallback);
        if (value < 0 || value > int32(maximum))
        {
            LOG_ERROR("module", "{} = {} is outside 0..{}; using {}.", key, value, int32(maximum), fallback);
            return uint8(fallback);
        }

        return uint8(value);
    }

    bool SourceEnabled(CoAWeekendXp::Settings const& settings, uint8 xpSource)
    {
        switch (xpSource)
        {
            case PlayerXPSource::XPSOURCE_KILL:
                return settings.Kill;
            case PlayerXPSource::XPSOURCE_QUEST:
            case PlayerXPSource::XPSOURCE_QUEST_DF:
                return settings.Quest;
            case PlayerXPSource::XPSOURCE_EXPLORE:
                return settings.Explore;
            default:
                return settings.Other;
        }
    }
}

namespace CoAWeekendXp
{
    Mgr& Mgr::Instance()
    {
        static Mgr instance;
        return instance;
    }

    Mgr::Mgr()
    {
        // std::make_shared<Settings const> is not portable (std::allocator<const T> is invalid), so
        // build the mutable object and let the shared_ptr convert to the const view instead.
        _settings = std::make_shared<Settings>();
    }

    std::shared_ptr<Settings const> Mgr::Current() const
    {
        std::lock_guard<std::mutex> lock(_mutex);
        return _settings;
    }

    Settings Mgr::Snapshot() const
    {
        return *Current();
    }

    void Mgr::LoadConfig()
    {
        auto settings = std::make_shared<Settings>();

        settings->Enabled = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Enable", true);
        settings->Multiplier = sConfigMgr->GetOption<float>("CoA.WeekendXP.Multiplier", 2.0f);
        settings->Kill = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Kill.Enable", true);
        settings->Quest = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Quest.Enable", true);
        settings->Explore = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Explore.Enable", true);
        settings->Other = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Other.Enable", false);
        settings->ApplyToBots = sConfigMgr->GetOption<bool>("CoA.WeekendXP.ApplyToBots", false);
        settings->LoginNotice = sConfigMgr->GetOption<bool>("CoA.WeekendXP.LoginNotice", true);
        settings->Broadcast = sConfigMgr->GetOption<bool>("CoA.WeekendXP.Broadcast", false);
        settings->BotAccountPrefix = sConfigMgr->GetOption<std::string>("CoA.WeekendXP.BotAccountPrefix", "rndbot");
        settings->LoginNoticeText = sConfigMgr->GetOption<std::string>("CoA.WeekendXP.LoginNoticeText",
            "周末双倍经验进行中：经验 x{rate}，剩余 {time}。");
        settings->BroadcastStartText = sConfigMgr->GetOption<std::string>("CoA.WeekendXP.BroadcastStartText",
            "周末双倍经验已开始：经验 x{rate}。");
        settings->BroadcastEndText = sConfigMgr->GetOption<std::string>("CoA.WeekendXP.BroadcastEndText",
            "周末双倍经验已结束：经验恢复正常倍率。");

        uint8 const startHour = ParseHour("CoA.WeekendXP.StartHour", 0, 24);
        uint8 const endHour = ParseHour("CoA.WeekendXP.EndHour", 24, 24);
        std::vector<uint8> const days = ParseDays(sConfigMgr->GetOption<std::string>("CoA.WeekendXP.Days", "6,0"));
        settings->Schedule.Configure(days, startHour, endHour);

        if (settings->Multiplier <= 1.0f)
            LOG_WARN("module", "CoA.WeekendXP.Multiplier = {:.2f} does not exceed 1.0; the bonus never applies.",
                settings->Multiplier);

        if (settings->Schedule.Empty())
            LOG_WARN("module", "CoA.WeekendXP.Days is empty or invalid; the bonus never activates.");
        else
            LOG_INFO("module", "CoA weekend XP: {} at x{:.2f}, {:02}:00-{:02}:00 local time, {} day(s) (mask {}).",
                settings->Enabled ? "enabled" : "disabled", settings->Multiplier, int32(startHour), int32(endHour),
                days.size(), settings->Schedule.DaysMask());

        {
            std::lock_guard<std::mutex> lock(_mutex);
            _settings = settings;
            _botAccounts.clear();
        }
    }

    bool Mgr::IsActiveNow() const
    {
        auto const settings = Current();
        if (!settings->Enabled || settings->Multiplier <= 1.0f || settings->Schedule.Empty())
            return false;

        std::tm const now = LocalNow();
        return settings->Schedule.Contains(uint8(now.tm_wday), uint8(now.tm_hour));
    }

    uint32 Mgr::SecondsUntilChange() const
    {
        return RemainingSeconds(*Current(), LocalNow());
    }

    std::string Mgr::FormatDuration(uint32 seconds)
    {
        if (!seconds)
            return "不足 1 分钟";

        uint32 const days = seconds / (24 * 3600);
        seconds %= 24 * 3600;
        uint32 const hours = seconds / 3600;
        uint32 const minutes = (seconds % 3600) / 60;

        if (days)
            return Acore::StringFormat("{} 天 {} 小时", days, hours);

        if (hours)
            return Acore::StringFormat("{} 小时 {} 分钟", hours, minutes);

        return Acore::StringFormat("{} 分钟", std::max<uint32>(1u, minutes));
    }

    std::string Mgr::ExpandText(std::string const& text, float multiplier, uint32 remainingSeconds)
    {
        if (text.empty())
            return text;

        std::string result = text;
        auto const replace = [&result](std::string const& token, std::string const& value)
        {
            size_t position = result.find(token);
            while (position != std::string::npos)
            {
                result.replace(position, token.size(), value);
                position = result.find(token, position + value.size());
            }
        };

        replace("{rate}", Acore::StringFormat("{:.1f}", multiplier));
        replace("{time}", FormatDuration(remainingSeconds));
        return result;
    }

    bool Mgr::IsBotAccount(Player* player, Settings const& settings)
    {
        WorldSession* session = player->GetSession();
        if (!session)
            return false;

        if (session->IsBot())
            return true;

        if (settings.BotAccountPrefix.empty())
            return false;

        uint32 const accountId = session->GetAccountId();
        {
            std::lock_guard<std::mutex> lock(_mutex);
            auto const cached = _botAccounts.find(accountId);
            if (cached != _botAccounts.end())
                return cached->second;
        }

        std::string accountName;
        bool isBot = false;
        if (AccountMgr::GetName(accountId, accountName) && accountName.size() >= settings.BotAccountPrefix.size())
            isBot = std::equal(settings.BotAccountPrefix.begin(), settings.BotAccountPrefix.end(), accountName.begin(),
                [](char left, char right)
                {
                    return std::tolower(uint8(left)) == std::tolower(uint8(right));
                });

        {
            std::lock_guard<std::mutex> lock(_mutex);
            _botAccounts[accountId] = isBot;
        }

        return isBot;
    }

    void Mgr::OnPlayerLogin(Player* player)
    {
        if (!player || !player->GetSession())
            return;

        auto const settings = Current();
        if (!settings->Enabled || !settings->LoginNotice || settings->Multiplier <= 1.0f
            || settings->Schedule.Empty())
            return;

        std::tm const now = LocalNow();
        if (!settings->Schedule.Contains(uint8(now.tm_wday), uint8(now.tm_hour)))
            return;

        if (!settings->ApplyToBots && IsBotAccount(player, *settings))
            return;

        std::string const notice = ExpandText(settings->LoginNoticeText, settings->Multiplier,
            RemainingSeconds(*settings, now));
        if (notice.empty())
            return;

        ChatHandler(player->GetSession()).SendNotification(notice);
    }

    void Mgr::OnPlayerGiveXP(Player* player, uint32& amount, Unit* /*victim*/, uint8 xpSource)
    {
        if (!player || !amount)
            return;

        auto const settings = Current();
        if (!settings->Enabled || settings->Multiplier <= 1.0f || settings->Schedule.Empty())
            return;

        std::tm const now = LocalNow();
        if (!settings->Schedule.Contains(uint8(now.tm_wday), uint8(now.tm_hour)))
            return;

        if (!SourceEnabled(*settings, xpSource))
            return;

        if (!settings->ApplyToBots && IsBotAccount(player, *settings))
            return;

        // The NO_BONUS_EXPERIENCE challenge promises base experience only, and the core's own aura
        // multipliers already honour it.
        if (sScriptMgr->OnPlayerHasNoBonusExperience(player))
            return;

        double const scaled = double(amount) * double(settings->Multiplier);
        if (scaled >= double(std::numeric_limits<uint32>::max()))
            amount = std::numeric_limits<uint32>::max();
        else
            amount = uint32(scaled);
    }

    void Mgr::OnUpdate(uint32 diff)
    {
        _timer += diff;
        if (_timer < StateCheckInterval)
            return;

        _timer = 0;

        auto const settings = Current();
        std::tm const now = LocalNow();
        bool const active = settings->Enabled && settings->Multiplier > 1.0f && !settings->Schedule.Empty()
            && settings->Schedule.Contains(uint8(now.tm_wday), uint8(now.tm_hour));

        if (!_stateKnown)
        {
            _stateKnown = true;
            _lastActive = active;
            return;
        }

        if (active == _lastActive)
            return;

        _lastActive = active;

        LOG_INFO("module", "CoA weekend XP: bonus {}.", active ? "started" : "ended");

        if (!settings->Broadcast)
            return;

        std::string const& text = active ? settings->BroadcastStartText : settings->BroadcastEndText;
        std::string const message = ExpandText(text, settings->Multiplier, RemainingSeconds(*settings, now));
        if (!message.empty())
            sWorldSessionMgr->SendServerMessage(SERVER_MSG_STRING, message);
    }
}
