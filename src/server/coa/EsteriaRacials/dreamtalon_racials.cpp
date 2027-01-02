#include "CombatManager.h"
#include "DBCStores.h"
#include "Map.h"
#include "MotionMaster.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "SpellAuraEffects.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include <algorithm>
#include <numbers>

enum DreamtalonRacials
{
    SPELL_CALL_OF_THE_PACK = 15000645,
    SPELL_PACK_FRENZY      = 15000646,
    NPC_AZURE_HATCHLING    = 15000950,
    NPC_VERDANT_HATCHLING  = 15000951,
    HATCHLING_MS           = 30000,
    PROPERTIES_GUARDIAN    = 61,
};

constexpr float HATCHLING_LEASH = 40.0f;

namespace
{
bool HasHatchling(Unit const* owner)
{
    return std::any_of(owner->m_Controlled.begin(), owner->m_Controlled.end(), [](Unit const* unit)
    {
        return unit->IsAlive() && (unit->GetEntry() == NPC_AZURE_HATCHLING || unit->GetEntry() == NPC_VERDANT_HATCHLING);
    });
}

Unit* HatchlingTarget(Creature* baby, Player* player)
{
    auto fits = [&](Unit* enemy)
    {
        return enemy && enemy->IsAlive() && player->IsValidAttackTarget(enemy) && baby->CanCreatureAttack(enemy) &&
            player->IsWithinDistInMap(enemy, HATCHLING_LEASH) && !enemy->HasBreakableByDamageCrowdControlAura();
    };
    if (Unit* victim = player->GetVictim(); fits(victim))
        return victim;
    if (Unit* selected = player->GetSelectedUnit(); fits(selected) && player->IsInCombatWith(selected))
        return selected;
    if (Unit* current = baby->GetVictim(); fits(current))
        return current;
    for (Unit const* defended : { static_cast<Unit const*>(player), static_cast<Unit const*>(baby) })
    {
        for (Unit* attacker : defended->getAttackers())
            if (fits(attacker))
                return attacker;
        for (auto const& [guid, reference] : defended->GetCombatManager().GetPvECombatRefs())
            if (Unit* enemy = reference->GetOther(defended); enemy && enemy->GetVictim() == defended && fits(enemy))
                return enemy;
    }
    return nullptr;
}
}

struct npc_dreamtalon_hatchling : public ScriptedAI
{
    explicit npc_dreamtalon_hatchling(Creature* creature) : ScriptedAI(creature) { }

    void MoveInLineOfSight(Unit*) override { }
    void OwnerAttacked(Unit*) override { _wait = 0; }
    void OwnerAttackedBy(Unit*) override { _wait = 0; }
    void EnterEvadeMode(EvadeReason) override { Follow(); }

    void UpdateAI(uint32 diff) override
    {
        if (_wait > diff)
            _wait -= diff;
        else
        {
            _wait = 250;
            Think();
        }
        if (me->GetVictim())
            DoMeleeAttackIfReady();
    }

private:
    uint32 _wait = 0;

    void Think()
    {
        Player* player = me->GetOwner() ? me->GetOwner()->ToPlayer() : nullptr;
        if (!player || !player->IsInMap(me))
            return;
        if (!me->IsWithinDistInMap(player, HATCHLING_LEASH + 10.0f))
        {
            me->AttackStop();
            me->NearTeleportTo(player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(), player->GetOrientation());
            Follow();
        }
        else if (Unit* target = HatchlingTarget(me, player))
        {
            if (target != me->GetVictim())
                AttackStart(target);
        }
        else if (me->GetVictim() || me->GetMotionMaster()->GetCurrentMovementGeneratorType() != FOLLOW_MOTION_TYPE)
            Follow();
    }

    void Follow()
    {
        me->AttackStop();
        if (Unit* owner = me->GetOwner())
        {
            me->GetMotionMaster()->Clear(false);
            me->GetMotionMaster()->MoveFollow(owner, 1.0f, me->GetEntry() == NPC_AZURE_HATCHLING ? PET_FOLLOW_ANGLE : -PET_FOLLOW_ANGLE);
        }
    }
};

static void SummonHatchling(Player* player, uint32 entry, float angle)
{
    Position const position = player->GetNearPosition(2.0f, angle);
    TempSummon* baby = player->GetMap()->SummonCreature(entry, position,
        sSummonPropertiesStore.LookupEntry(PROPERTIES_GUARDIAN), HATCHLING_MS, player, SPELL_CALL_OF_THE_PACK);
    if (!baby)
        return;
    baby->AIM_Initialize(new npc_dreamtalon_hatchling(baby));
    baby->SetTempSummonType(TEMPSUMMON_TIMED_DESPAWN);
    baby->SetMaxHealth(std::max<uint32>(1, player->CountPctFromMaxHealth(35)));
    baby->SetFullHealth();
    float const power = std::max<float>(player->GetTotalAttackPowerValue(BASE_ATTACK), player->SpellBaseDamageBonusDone(SPELL_SCHOOL_MASK_MAGIC));
    float const bite = 2.0f + player->GetLevel() * 0.8f + std::max(0.0f, power) * 0.1f;
    baby->SetBaseWeaponDamage(BASE_ATTACK, MINDAMAGE, bite * 0.9f);
    baby->SetBaseWeaponDamage(BASE_ATTACK, MAXDAMAGE, bite * 1.1f);
    baby->UpdateDamagePhysical(BASE_ATTACK);
}

class spell_dreamtalon_call : public SpellScript
{
    PrepareSpellScript(spell_dreamtalon_call);

    void HandleDummy(SpellEffIndex)
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return;
        SummonHatchling(player, NPC_AZURE_HATCHLING, std::numbers::pi_v<float> / 2.0f);
        SummonHatchling(player, NPC_VERDANT_HATCHLING, -std::numbers::pi_v<float> / 2.0f);
        if (HasHatchling(player))
            player->CastSpell(player, SPELL_PACK_FRENZY, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_dreamtalon_call::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class spell_dreamtalon_frenzy : public AuraScript
{
    PrepareAuraScript(spell_dreamtalon_frenzy);

    void HandlePeriodic(AuraEffect const*)
    {
        if (!HasHatchling(GetTarget()))
            Remove();
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_dreamtalon_frenzy::HandlePeriodic, EFFECT_2, SPELL_AURA_PERIODIC_DUMMY);
    }
};

void AddSC_dreamtalon_racials()
{
    RegisterSpellScript(spell_dreamtalon_call);
    RegisterSpellScript(spell_dreamtalon_frenzy);
}
