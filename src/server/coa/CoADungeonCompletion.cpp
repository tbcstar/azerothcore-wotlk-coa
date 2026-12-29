/*
 * Copyright (C) 2016+ AzerothCore <www.azerothcore.org>, released under GNU AGPL v3 license: https://github.com/azerothcore/azerothcore-wotlk/blob/master/LICENSE-AGPL3
 */

#include "CoADungeonCompletion.h"
#include "CoADungeonCompletionRules.h"
#include "CombatManager.h"
#include "Creature.h"
#include "GameTime.h"
#include "GlobalScript.h"
#include "Log.h"
#include "Map.h"
#include "Player.h"
#include "PlayerScript.h"
#include "UnitScript.h"

namespace
{
std::string const CompletedMapKey = "CoADungeonCompleted";
std::string const CompletedPlayerKey = "CoADungeonCompletedCombat";
std::string const CompletedEnemyKey = "CoADungeonCompletedEnemy";

struct CompletedMapMarker : DataMap::Base
{
};

struct CompletedCombatState : DataMap::Base
{
    Milliseconds lastActivity = 0ms;
};

struct CompletedEnemyState : DataMap::Base
{
    Milliseconds lastActivity = 0ms;
    Milliseconds lastSeen = 0ms;
};

bool IsCompletedDungeon(Map* map)
{
    return map && map->IsNonRaidDungeon() && map->CustomData.Get<CompletedMapMarker>(CompletedMapKey);
}

void MarkCompletedCombat(Player* player)
{
    CompletedCombatState* state = player->CustomData.GetDefault<CompletedCombatState>(CompletedPlayerKey);
    if (state->lastActivity == 0ms)
        state->lastActivity = GameTime::GetGameTimeMS();
}

void NoteCombatActivity(Unit* unit)
{
    if (!unit)
        return;

    Milliseconds const now = GameTime::GetGameTimeMS();
    if (Player* player = unit->GetCharmerOrOwnerPlayerOrPlayerItself())
    {
        if (CompletedCombatState* state = player->CustomData.Get<CompletedCombatState>(CompletedPlayerKey))
            state->lastActivity = now;
        return;
    }

    Creature* creature = unit->ToCreature();
    if (!creature || !IsCompletedDungeon(creature->FindMap()))
        return;

    CompletedEnemyState* state = creature->CustomData.GetDefault<CompletedEnemyState>(CompletedEnemyKey);
    state->lastActivity = now;
    state->lastSeen = now;
}

bool HasGivenUpReaching(Creature* creature)
{
    return creature->IsInEvadeMode() || creature->CanNotReachTarget() || creature->IsNotReachableAndNeedRegen();
}

bool HasFightingEnemy(Unit* unit, Milliseconds now)
{
    Map* map = unit->FindMap();
    for (auto const& itr : unit->GetCombatManager().GetPvECombatRefs())
    {
        CombatReference* reference = itr.second;
        if (!reference || reference->IsSuppressedFor(unit))
            continue;

        Unit* other = reference->GetOther(unit);
        Creature* creature = other ? other->ToCreature() : nullptr;
        if (!creature || creature->FindMap() != map)
            continue;

        CompletedEnemyState* state = creature->CustomData.GetDefault<CompletedEnemyState>(CompletedEnemyKey);
        if (state->lastSeen == 0ms || CoACompletedDungeon::IsNewFight(now - state->lastSeen))
            state->lastActivity = now;
        state->lastSeen = now;

        CoACompletedDungeon::Enemy enemy;
        enemy.alive = creature->IsAlive();
        enemy.striking = creature->GetVictim() != nullptr;
        enemy.resetting = HasGivenUpReaching(creature);
        enemy.quietFor = now - state->lastActivity;
        if (CoACompletedDungeon::StillFights(enemy))
            return true;
    }

    return false;
}

bool HasFightingEnemyWithPets(Player* player, Milliseconds now)
{
    if (HasFightingEnemy(player, now))
        return true;

    for (Unit* controlled : player->m_Controlled)
        if (controlled && HasFightingEnemy(controlled, now))
            return true;

    return false;
}
}

void CoAResurrectDeadPlayers(Map* map)
{
    if (!map)
        return;
    map->DoForAllPlayers([map](Player* player)
    {
        if (player->IsAlive() || !player->IsInWorld())
            return;
        player->ResurrectPlayer(1.0f);
        player->SpawnCorpseBones();
        LOG_INFO("module", "Dungeon complete: {} resurrected on map {} instance {}", player->GetName(), map->GetId(),
            map->GetInstanceId());
    });
}

class CoADungeonCompletion final : public GlobalScript
{
public:
    CoADungeonCompletion() : GlobalScript("CoADungeonCompletion", { GLOBALHOOK_ON_AFTER_UPDATE_ENCOUNTER_STATE }) { }

    void OnAfterUpdateEncounterState(Map* map, EncounterCreditType, uint32, Unit*, Difficulty,
        std::list<DungeonEncounter const*> const*, uint32 dungeonCompleted, bool) override
    {
        if (!dungeonCompleted || !map || !map->IsNonRaidDungeon())
            return;

        CoAResurrectDeadPlayers(map);
        map->CustomData.GetDefault<CompletedMapMarker>(CompletedMapKey);
        map->DoForAllPlayers([](Player* player) { MarkCompletedCombat(player); });
    }
};

class CoADungeonCompletedCombatActivity final : public UnitScript
{
public:
    CoADungeonCompletedCombatActivity()
        : UnitScript("CoADungeonCompletedCombatActivity", true, { UNITHOOK_ON_DAMAGE }) { }

    void OnDamage(Unit* attacker, Unit* victim, uint32&) override
    {
        NoteCombatActivity(attacker);
        NoteCombatActivity(victim);
    }
};

class CoADungeonCompletedCombat final : public PlayerScript
{
public:
    CoADungeonCompletedCombat() : PlayerScript("CoADungeonCompletedCombat", { PLAYERHOOK_ON_UPDATE }) { }

    void OnPlayerUpdate(Player* player, uint32) override
    {
        bool const inCompletedDungeon = IsCompletedDungeon(player->FindMap());
        CompletedCombatState* state = player->CustomData.Get<CompletedCombatState>(CompletedPlayerKey);
        if (!state)
        {
            if (!inCompletedDungeon)
                return;
            MarkCompletedCombat(player);
            state = player->CustomData.Get<CompletedCombatState>(CompletedPlayerKey);
        }

        Milliseconds const now = GameTime::GetGameTimeMS();
        if (!player->IsInCombat())
        {
            if (!inCompletedDungeon)
                player->CustomData.Erase(CompletedPlayerKey);
            else
                state->lastActivity = now;
            return;
        }

        if (now - state->lastActivity < CoACompletedDungeon::PlayerQuietTime)
            return;

        if (!HasFightingEnemyWithPets(player, now))
            player->CombatStopWithPets();
        state->lastActivity = now;
    }
};

void AddSC_CoADungeonCompletion()
{
    new CoADungeonCompletion();
    new CoADungeonCompletedCombatActivity();
    new CoADungeonCompletedCombat();
}
