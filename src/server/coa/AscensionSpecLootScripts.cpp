/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionSpecLoot.h"
#include "AscensionSpecialization.h"
#include "Chat.h"
#include "CommandScript.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "WorldScript.h"
#include <algorithm>
#include <map>
#include <vector>

using namespace Acore::ChatCommands;

namespace
{
char const* RoleName(AscensionSpecLoot::SpecRole role)
{
    switch (role)
    {
        case AscensionSpecLoot::SpecRole::Tank:
            return "坦克";
        case AscensionSpecLoot::SpecRole::Healer:
            return "治疗";
        default:
            return "伤害";
    }
}

char const* ArmorName(uint32 subClass)
{
    switch (subClass)
    {
        case ITEM_SUBCLASS_ARMOR_CLOTH:
            return "布甲";
        case ITEM_SUBCLASS_ARMOR_LEATHER:
            return "皮甲";
        case ITEM_SUBCLASS_ARMOR_MAIL:
            return "锁甲";
        case ITEM_SUBCLASS_ARMOR_PLATE:
            return "板甲";
        default:
            return "任意";
    }
}

class ascension_spec_loot_world : public WorldScript
{
public:
    ascension_spec_loot_world()
        : WorldScript("ascension_spec_loot_world", { WORLDHOOK_ON_STARTUP, WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnStartup() override
    {
        AscensionSpecLoot::LoadProfiles();
    }

    void OnAfterConfigLoad(bool reload) override
    {
        if (reload)
            AscensionSpecLoot::LoadProfiles();
    }
};

class ascension_spec_loot_commands : public CommandScript
{
public:
    ascension_spec_loot_commands() : CommandScript("ascension_spec_loot_commands") { }

    ChatCommandTable GetCommands() const override
    {
        static ChatCommandTable specLootTable =
        {
            { "profile", HandleProfile, SEC_GAMEMASTER, Console::No },
            { "sim", HandleSimulate, SEC_GAMEMASTER, Console::No },
            { "reload", HandleReload, SEC_ADMINISTRATOR, Console::Yes },
        };
        static ChatCommandTable commandTable =
        {
            { "specloot", specLootTable },
        };
        return commandTable;
    }

    static Player* Target(ChatHandler* handler)
    {
        Player* target = handler->getSelectedPlayer();
        return target ? target : handler->GetSession()->GetPlayer();
    }

    static bool HandleProfile(ChatHandler* handler)
    {
        Player* player = Target(handler);
        uint32 const specId = GetAscensionActiveSpecialization(player);
        std::optional<AscensionSpecLoot::Profile> const profile = AscensionSpecLoot::ActiveProfile(player);
        if (!profile)
        {
            handler->PSendSysMessage("{}：专精 {} 没有拾取配置，缓存使用主属性。",
                player->GetName(), specId);
            return true;
        }

        auto const& w = profile->Weights;
        handler->PSendSysMessage("{}：专精 {} 职责 {} 护甲 {} 武器类型 0x{:02X} 属性 {}", player->GetName(),
            specId, RoleName(profile->Role), ArmorName(profile->ArmorSubclass), profile->WeaponStyles,
            profile->UsesSpellPower() ? "法术强度" : "攻击强度");
        handler->PSendSysMessage("力量 {:.2f} 敏捷 {:.2f} 智力 {:.2f} 精神 {:.2f} 耐力 {:.2f} | 法术强度 {:.2f} 攻击强度 {:.2f} "
            "远程攻击强度 {:.2f}",
            w[ITEM_MOD_STRENGTH], w[ITEM_MOD_AGILITY], w[ITEM_MOD_INTELLECT], w[ITEM_MOD_SPIRIT], w[ITEM_MOD_STAMINA],
            w[ITEM_MOD_SPELL_POWER], w[ITEM_MOD_ATTACK_POWER], w[ITEM_MOD_RANGED_ATTACK_POWER]);
        handler->PSendSysMessage("暴击 {:.2f} 命中 {:.2f} 急速 {:.2f} 精准 {:.2f} 护甲穿透 {:.2f} 五秒回蓝 {:.2f} | 防御 {:.2f} "
            "躲闪 {:.2f} 招架 {:.2f} 格挡 {:.2f} 格挡值 {:.2f}",
            w[ITEM_MOD_CRIT_RATING], w[ITEM_MOD_HIT_RATING], w[ITEM_MOD_HASTE_RATING], w[ITEM_MOD_EXPERTISE_RATING],
            w[ITEM_MOD_ARMOR_PENETRATION_RATING], w[ITEM_MOD_MANA_REGENERATION], w[ITEM_MOD_DEFENSE_SKILL_RATING],
            w[ITEM_MOD_DODGE_RATING], w[ITEM_MOD_PARRY_RATING], w[ITEM_MOD_BLOCK_RATING], w[ITEM_MOD_BLOCK_VALUE]);
        return true;
    }

    static bool HandleSimulate(ChatHandler* handler, Optional<uint32> draws)
    {
        Player* player = Target(handler);
        uint32 const count = std::clamp<uint32>(draws.value_or(200), 1, 5000);
        uint32 const level = player->GetLevel();

        std::vector<ItemTemplate const*> pool;
        for (auto const& [entry, item] : *sObjectMgr->GetItemTemplateStore())
        {
            if ((item.Class != ITEM_CLASS_ARMOR && item.Class != ITEM_CLASS_WEAPON) || item.Quality < ITEM_QUALITY_RARE ||
                item.Quality > ITEM_QUALITY_EPIC || item.RequiredLevel > level || item.RequiredLevel + 5 < level ||
                !item.StatsCount || player->CanUseItem(&item) != EQUIP_ERR_OK ||
                (item.GetSkill() && !player->GetSkillValue(item.GetSkill())))
                continue;
            pool.push_back(&item);
        }
        if (pool.empty())
        {
            handler->SendSysMessage("等级区间内没有稀有或史诗装备。");
            return true;
        }

        uint32 spellPower = 0;
        uint32 tank = 0;
        uint32 healer = 0;
        std::map<std::string, uint32> kinds;
        std::map<uint32, uint32> picked;
        for (uint32 draw = 0; draw < count; ++draw)
        {
            std::vector<ItemTemplate const*> const choices = AscensionSpecLoot::PreferSpecialization(player, pool,
                [](ItemTemplate const* item) { return item; });
            ItemTemplate const* item = choices[urand(0, uint32(choices.size() - 1))];
            AscensionSpecLoot::StatList const stats = AscensionSpecLoot::TemplateStats(item);
            spellPower += AscensionSpecLoot::HasSpellPower(stats);
            tank += AscensionSpecLoot::HasTankStats(stats);
            healer += AscensionSpecLoot::HasHealerStats(stats);
            ++picked[item->ItemId];
            if (item->Class == ITEM_CLASS_WEAPON)
                ++kinds["武器"];
            else if (item->SubClass >= ITEM_SUBCLASS_ARMOR_CLOTH && item->SubClass <= ITEM_SUBCLASS_ARMOR_PLATE &&
                item->InventoryType != INVTYPE_CLOAK)
                ++kinds[ArmorName(item->SubClass)];
            else
                ++kinds["其他"];
        }

        auto percent = [count](uint32 value) { return 100.0f * float(value) / float(count); };
        handler->PSendSysMessage("{} 次抽取来自 {} 件稀有/史诗装备（等级 {}-{}）：法术强度 {:.0f}%，坦克属性 {:.0f}%，"
            "精神/五秒回蓝 {:.0f}%", count, pool.size(), level > 5 ? level - 5 : 0, level, percent(spellPower),
            percent(tank), percent(healer));
        std::string kindLine;
        for (auto const& [kind, amount] : kinds)
            kindLine += Acore::StringFormat("{} {:.0f}%  ", kind, percent(amount));
        handler->SendSysMessage(kindLine);

        std::vector<std::pair<uint32, uint32>> top(picked.begin(), picked.end());
        std::sort(top.begin(), top.end(), [](auto const& a, auto const& b) { return a.second > b.second; });
        for (std::size_t index = 0; index < std::min<std::size_t>(top.size(), 8); ++index)
            if (ItemTemplate const* item = sObjectMgr->GetItemTemplate(top[index].first))
                handler->PSendSysMessage("  {}x |cffffffff|Hitem:{}:0:0:0:0:0:0:0:0|h[{}]|h|r", top[index].second,
                    item->ItemId, item->Name1);
        return true;
    }

    static bool HandleReload(ChatHandler* handler)
    {
        AscensionSpecLoot::LoadProfiles();
        handler->SendSysMessage("专精拾取配置已重新加载。");
        return true;
    }
};
}

void AddSC_AscensionSpecLoot()
{
    new ascension_spec_loot_world();
    new ascension_spec_loot_commands();
}
