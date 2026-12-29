/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_DUNGEON_COMPLETION_RULES_H
#define COA_DUNGEON_COMPLETION_RULES_H

#include <chrono>

namespace CoACompletedDungeon
{
using namespace std::chrono_literals;

constexpr std::chrono::milliseconds PlayerQuietTime = 3s;
constexpr std::chrono::milliseconds EnemyStillFightingQuietTime = 30s;
constexpr std::chrono::milliseconds NextFightGap = 10s;

struct Enemy
{
    bool alive = false;
    bool striking = false;
    bool resetting = false;
    std::chrono::milliseconds quietFor{};
};

constexpr bool StillFights(Enemy const& enemy)
{
    return enemy.alive && enemy.striking && !enemy.resetting && enemy.quietFor < EnemyStillFightingQuietTime;
}

constexpr bool IsNewFight(std::chrono::milliseconds sinceLastSeen)
{
    return sinceLastSeen >= NextFightGap;
}
}

#endif