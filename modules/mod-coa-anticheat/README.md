# mod-coa-anticheat

CoA-side anti-cheat for AzerothCore. The module only observes: every detection writes a log line
(`LOG_INFO("anticheat", ...)`) and a row in `acore_characters.coa_anticheat_log` by default. Kick and ban exist
as per-detector options but stay off until `CoA.Anticheat.Punish.Enable = 1`.

The module covers what the fan-out core hooks already see: the seven passive-anticheat `PlayerScript` hooks, the
`MovementHandlerScript::OnPlayerMove` hook, `PlayerScript::OnPlayerSpellCast` and, when `MOD_PLAYERBOTS` is
enabled, `ServerScript::OnPacketReceived`. It needs no core patch and no core-file edit, so it can be switched
off with a build flag or one config value.

## Detectors

| Key group | Signal | Default |
| --- | --- | --- |
| `Speed` | accumulated ground distance vs. server-side speed, plus latency and tolerance | on, 35%, 1 s window, 2 windows |
| `Teleport` | single-packet step over 120 yards, then a burst or an airborne position | on, log only |
| `Fly` | `FLYING`/`ASCENDING` claimed while the server never granted flight | on, 6 yards above ground, 2 packets |
| `WaterWalk` | `WATERWALKING` without a water-walk aura | on, 3 packets |
| `Climb` | vertical rise with almost no horizontal travel, no jump/fall/swim flags | on, 2.5 yards, 3 packets |
| `Hover` | stationary, no movement flags, sustained 8 yards above ground | on, 4 s |
| `UnderMap` | invalid map coordinate, or Z below the terrain minimum height | on, log only |
| `SpellRate` | more than 8 successful casts per second | on |
| `SpellCooldown` | spell recast inside half of its core cooldown | off, review first |
| `SpellNoCost` | power did not drop by half of the reported cost on the next update | on |
| `MovementAck` | client timestamp goes backwards, or more than 120 move packets per second | on |
| `OpcodeFlood` | more than 250 inbound packets per second per account | on |

Each group has `Enabled`, thresholds and `Action` (`0` log, `1` kick, `2` ban). `Punish.Enable` is the master
switch: while it is `0`, every `Action` degrades to logging.

## Exemptions

- GMs (`GMImmune`, default on), vehicle passengers, transport riders, flight-path passengers.
- Login, resurrection and load: `LoginGraceSeconds` (20 s) without any check.
- Any `Player::IsBeingTeleported()` transition, plus `TeleportGraceSeconds` (6 s) after a detection.
- Flight the server granted: `AnticheatSetCanFlybyServer`, `CAN_FLY`, `DISABLE_GRAVITY`, hover, ghost and the
  flight-speed auras.
- Swim/fall/jump flags for the climb and hover checks; water-walk aura for the water-walk check.
- `mod-playerbots` accounts: not checked at all by default (`BotDetection = 0`). Even when enabled they are only
  recorded, never punished, and they are identified by the `BotAccountPrefix` account-name prefix.

## Install

1. The module directory carries `src/`, so `modules/CMakeLists.txt` collects it automatically. Disable it with
   `-DMODULE_MOD-COA-ANTICHEAT=disabled`.
2. `conf/mod-coa-anticheat.conf.dist` is copied to `configs/modules/mod-coa-anticheat.conf` by the build.
3. Apply `data/sql/updates/pending_db_characters/rev_20261207_01_coa_anticheat_log.sql` (the DB updater picks it
   up from `pending_db_characters`).

## Operating

- Observe: `journalctl`/`worldserver.log` filter `anticheat`, or
  `SELECT * FROM acore_characters.coa_anticheat_log WHERE date > NOW() - INTERVAL 1 HOUR;`.
- Switch one detector to kick: set its `Action = 1` and `CoA.Anticheat.Punish.Enable = 1`, then reload config.
- Roll back: set `CoA.Anticheat.Enable = 0` (checks stop, module stays loaded), or remove the module from the
  build. Nothing in the core or in the schema was modified, and the log table can be dropped independently.
