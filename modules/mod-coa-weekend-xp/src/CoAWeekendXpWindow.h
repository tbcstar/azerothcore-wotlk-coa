#ifndef _COA_WEEKEND_XP_WINDOW_H
#define _COA_WEEKEND_XP_WINDOW_H

#include <algorithm>
#include <array>
#include <cstdint>
#include <utility>
#include <vector>

// The bonus window as one weekly cycle of local wall-clock minutes.
//
// A configured day and hour pair means "this weekday, from StartHour to EndHour". A window that
// ends after midnight spills into the following day, and one that starts on Saturday and spills past
// Sunday 24:00 is split at the week boundary, so no interval ever wraps inside the cycle. That makes
// every query a plain range test and keeps DST out of the model: the cycle describes wall-clock time,
// which is what the config means.
namespace CoAWeekendXp
{
    constexpr uint32_t MinutesPerDay = 24 * 60;
    constexpr uint32_t MinutesPerWeek = 7 * MinutesPerDay;
    constexpr uint32_t HoursPerWeek = 7 * 24;

    struct WeeklyInterval
    {
        uint32_t Begin; // inclusive, weekly minute [0, 10080)
        uint32_t End;   // exclusive, weekly minute (0, 10080]
    };

    // Hours covered by one day's [startHour, endHour) window. EndHour is exclusive and both values
    // are in 0..24, so 0 and 24 are a full day and equal values are also a full day.
    inline uint8_t WindowHours(uint8_t startHour, uint8_t endHour)
    {
        uint32_t const span = (uint32_t(endHour) + 24 - uint32_t(startHour)) % 24;
        return uint8_t(span ? span : 24);
    }

    class Window
    {
    public:
        void Configure(std::vector<uint8_t> const& days, uint8_t startHour, uint8_t endHour)
        {
            _hours.fill(false);
            _intervals.clear();
            _daysMask = 0;
            _startHour = startHour;
            _endHour = endHour;

            uint32_t const lengthMinutes = uint32_t(WindowHours(startHour, endHour)) * 60;

            for (uint8_t day : days)
            {
                if (day > 6 || (_daysMask & (1u << day)))
                    continue;

                _daysMask |= (1u << day);

                uint32_t const begin = uint32_t(day) * MinutesPerDay + uint32_t(startHour) * 60;
                uint32_t const end = begin + lengthMinutes;
                if (end <= MinutesPerWeek)
                    _intervals.push_back({ begin, end });
                else
                {
                    _intervals.push_back({ begin, MinutesPerWeek });
                    _intervals.push_back({ 0, end - MinutesPerWeek });
                }
            }

            std::sort(_intervals.begin(), _intervals.end(),
                [](WeeklyInterval const& left, WeeklyInterval const& right) { return left.Begin < right.Begin; });

            std::vector<WeeklyInterval> merged;
            for (WeeklyInterval const& interval : _intervals)
            {
                if (!merged.empty() && interval.Begin <= merged.back().End)
                    merged.back().End = std::max(merged.back().End, interval.End);
                else
                    merged.push_back(interval);
            }

            _intervals = std::move(merged);

            // Boundaries are hour aligned, so one step per hour covers every bit exactly once.
            for (WeeklyInterval const& interval : _intervals)
                for (uint32_t minute = interval.Begin; minute < interval.End; minute += 60)
                    _hours[(minute / 60) % HoursPerWeek] = true;
        }

        [[nodiscard]] bool Empty() const { return _intervals.empty(); }

        [[nodiscard]] bool Contains(uint8_t weekday, uint8_t hour) const
        {
            if (weekday > 6 || hour > 23)
                return false;

            return _hours[uint32_t(weekday) * 24 + hour];
        }

        [[nodiscard]] bool ContainsMinute(uint32_t weeklyMinute) const
        {
            weeklyMinute %= MinutesPerWeek;
            for (WeeklyInterval const& interval : _intervals)
                if (weeklyMinute >= interval.Begin && weeklyMinute < interval.End)
                    return true;

            return false;
        }

        // Minutes from `weeklyMinute` to the end of the active run; 0 when it is not active. Two
        // intervals that meet at the week boundary (a window that started late on Saturday and the
        // part of it that landed on Sunday) are one continuous run, so the walk continues at 0.
        [[nodiscard]] uint32_t MinutesUntilEnd(uint32_t weeklyMinute) const
        {
            weeklyMinute %= MinutesPerWeek;
            if (!ContainsMinute(weeklyMinute))
                return 0;

            uint32_t total = 0;
            uint32_t cursor = weeklyMinute;

            while (total < MinutesPerWeek)
            {
                WeeklyInterval const* found = nullptr;
                for (WeeklyInterval const& interval : _intervals)
                {
                    if (cursor >= interval.Begin && cursor < interval.End)
                    {
                        found = &interval;
                        break;
                    }
                }

                if (!found)
                    break;

                total += found->End - cursor;
                if (total >= MinutesPerWeek)
                    return MinutesPerWeek;

                if (found->End != MinutesPerWeek)
                    break;

                cursor = 0;
                if (!ContainsMinute(0))
                    break;
            }

            return total;
        }

        // Minutes from `weeklyMinute` to the next interval start; 0 when it is already active or
        // when the window never activates.
        [[nodiscard]] uint32_t MinutesUntilStart(uint32_t weeklyMinute) const
        {
            weeklyMinute %= MinutesPerWeek;
            uint32_t best = 0;
            for (WeeklyInterval const& interval : _intervals)
            {
                if (weeklyMinute >= interval.Begin && weeklyMinute < interval.End)
                    return 0;

                uint32_t const delta = (interval.Begin + MinutesPerWeek - weeklyMinute) % MinutesPerWeek;
                if (delta && (!best || delta < best))
                    best = delta;
            }

            return best;
        }

        [[nodiscard]] uint32_t DaysMask() const { return _daysMask; }
        [[nodiscard]] uint8_t StartHour() const { return _startHour; }
        [[nodiscard]] uint8_t EndHour() const { return _endHour; }
        [[nodiscard]] std::vector<WeeklyInterval> const& Intervals() const { return _intervals; }

    private:
        std::array<bool, HoursPerWeek> _hours{};
        std::vector<WeeklyInterval> _intervals;
        uint32_t _daysMask = 0;
        uint8_t _startHour = 0;
        uint8_t _endHour = 24;
    };

    inline uint32_t WeeklyMinute(uint8_t weekday, uint8_t hour, uint8_t minute)
    {
        return (uint32_t(weekday) * 24 + hour) * 60 + minute;
    }
}

#endif
