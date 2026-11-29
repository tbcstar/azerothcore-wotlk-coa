# mod-coa-qol

Raises the stack size of profession materials. Configure it in `conf/mod-coa-qol.conf.dist`
(installed as `configs/modules/mod-coa-qol.conf.dist`; rename it to `.conf` to activate it).

At worldserver startup the module raises the stack limit of selected item templates in memory. Nothing
in `item_template` is modified, so disabling the module or the option restores the database values on the
next start.

Ported from upstream pull request
[#7429](https://github.com/Conquest-of-AzerothCore/azerothcore-wotlk-coa/pull/7429). The upstream default
was 2000; this fork ships **200**, which is the configured target. Keep `CoAQol.StackSize.Materials` in one
place: the shipped config and the code default must agree.

- Default: every stackable Trade Goods item (item class 7) stacks to 200. Set
  `CoAQol.StackSize.Materials = 2000` for the larger limit.
- "Profession material" means item class 7 Trade Goods: ore, bars, herbs, leather, cloth, meat, enchanting
  and inscription materials. Gems are class 3 and are not included by default; add `"3,7"` to
  `CoAQol.StackSize.ItemClasses` to include them.
- Stack limits only rise. Non-stackable items, unlimited items and items that already stack higher are
  untouched, so an `item_template` value above the configured size wins.
- `IncludedItems` and `ExcludedItems` override by item ID, and exclusion wins.
- The limit is applied once at startup, so changing it needs a restart. Stacks that already exist stay
  as they are if the limit is lowered later.
- The client caches item data. Clear its Cache folder after the first start with the module and after
  any change, or the old limit is still shown and enforced in the interface.

Every stack path reads the template through `ItemTemplate::GetMaxStackSize`, so bags, bank, mail, auction,
trade and the personal bank follow the new limit without further changes.

## Verification

Build with the module enabled and the unit tests registered:

```
cmake .. -DCMAKE_INSTALL_PREFIX=$HOME/azeroth-server -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DSCRIPTS=static -DMODULES=static
```

Then `python -B tools/verify_all.py --stages source,build,unit --base origin/main`. Reconfigure the build
directory first so CMake discovers the module and its unit tests. Unit tests cover list parsing and stack
planning. They do not replace an in-game check: start with the module, clear the client cache, and loot or
buy a stack of ore past 20, then mail, trade and bank it.

The startup log line `>> CoA QoL: raised the stack size of <n> item templates to 200` is the count of
templates changed by this run; compare it with

```sql
SELECT COUNT(*) FROM `item_template` WHERE `class` = 7 AND `stackable` BETWEEN 2 AND 199;
```

on the same database. The two numbers match when no class-7 item is excluded or already raised.
