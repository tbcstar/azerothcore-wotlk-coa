#ifndef _COA_WEEKEND_XP_MGR_H
#define _COA_WEEKEND_XP_MGR_H

#include "CoAWeekendXpWindow.h"
#include "Define.h"
#include "Player.h"

#include <ctime>
#include <limits>
#include <memory>
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

class Player;
class Unit;

namespace CoAWeekendXp
{
    struct Settings
    {
        bool Enabled = true;
        float Multiplier = 2.0f;
        bool Kill = true;
        bool Quest = true;
        bool Explore = true;
        bool Profession = true;
        bool Other = false;
        bool ApplyToBots = false;
        bool LoginNotice = true;
        bool Broadcast = false;
        std::string BotAccountPrefix = "rndbot";
        std::string LoginNoticeText;
        std::string BroadcastStartText;
        std::string BroadcastEndText;
        Window Schedule;
    };

    inline bool SourceEnabled(Settings const& settings, uint8 xpSource)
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
            case PlayerXPSource::XPSOURCE_PROFESSION:
            case PlayerXPSource::XPSOURCE_PROFESSION_SKILL:
                return settings.Profession;
            default:
                return settings.Other;
        }
    }

    inline uint32 ScaleAmount(uint32 amount, float multiplier)
    {
        if (!amount || multiplier <= 1.0f)
            return amount;

        double const scaled = double(amount) * double(multiplier);
        if (scaled >= double(std::numeric_limits<uint32>::max()))
            return std::numeric_limits<uint32>::max();

        return uint32(scaled);
    }

    // Single owner of the loaded configuration and of the "is the bonus on right now" answer.
    // Configuration is replaced as one immutable snapshot, so the map threads that award XP never
    // read a half-written window while the world thread is reloading the config.
    class Mgr
    {
    public:
        static Mgr& Instance();

        void LoadConfig();

        void OnPlayerLogin(Player* player);
        void OnPlayerGiveXP(Player* player, uint32& amount, Unit* victim, uint8 xpSource);
        void OnUpdate(uint32 diff);

        [[nodiscard]] Settings Snapshot() const;
        [[nodiscard]] bool IsActiveNow() const;
        [[nodiscard]] uint32 SecondsUntilChange() const;

        [[nodiscard]] static std::string FormatDuration(uint32 seconds);
        [[nodiscard]] static std::string ExpandText(std::string const& text, float multiplier, uint32 remainingSeconds);

    private:
        Mgr();

        [[nodiscard]] std::shared_ptr<Settings const> Current() const;
        [[nodiscard]] bool IsBotAccount(Player* player, Settings const& settings);

        mutable std::mutex _mutex;
        std::shared_ptr<Settings const> _settings;
        std::unordered_map<uint32, bool> _botAccounts;
        bool _lastActive = false;
        bool _stateKnown = false;
        uint32 _timer = 0;
    };
}

#endif
