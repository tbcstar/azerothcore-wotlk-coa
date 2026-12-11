# mod-coa-weekend-xp

Weekend experience bonus for Conquest of Azeroth: during a configurable weekly window, experience
awarded to players is multiplied on top of every other rate.

## Why a hook and not `Rate.XP.*`

`ScriptMgr::OnPlayerGiveXP` (`src/server/game/Scripting/ScriptDefines/PlayerScript.cpp`) applies
`Rate.XP.Global` to the amount **before** the player hooks run, then hands the already-scaled value to
`PlayerScript::OnPlayerGiveXP`. Multiplying inside that hook therefore stacks on top of
`Rate.XP.Global = 1.5` instead of replacing it: `1.5 x 2.0 = 3.0` base experience. No `Rate.XP.*`
config value is touched, so the same expression is used for every XP source and nothing else on the
server changes behaviour when the window closes.

## What it does

- One weekly cycle of server-local wall-clock minutes. `CoA.WeekendXP.Days` (0 = Sunday, `tm_wday`
  numbering) selects weekdays; `StartHour`/`EndHour` (0-24, end exclusive) select the daily window.
  A window that ends after midnight spills into the following day and is split at the week boundary,
  so midnight, week rollover and equal start/end hours all behave.
- Only the XP sources enabled by `Kill.Enable` / `Quest.Enable` / `Explore.Enable` /
  `Profession.Enable` / `Other.Enable` are scaled. Battleground experience stays in `Other`, which is
  off by default. Profession experience comes from `Player::RewardProfessionXP` and is only awarded
  for a real skill-up on a non-gray (not yet trivial) node or recipe, so a weekend cannot turn one
  gathering node or one recipe into repeatable experience.
- Bots are exempt by default (`CoA.WeekendXP.ApplyToBots = 0`). A session is treated as a bot when
  `WorldSession::IsBot()` is set or the account name starts with `CoA.WeekendXP.BotAccountPrefix`
  (`rndbot`, the same prefix `src/server/coa/AscensionCompat.cpp` and mod-playerbots use).
- Players keep the `NO_BONUS_EXPERIENCE` challenge: when
  `ScriptMgr::OnPlayerHasNoBonusExperience` is true the bonus is skipped, matching the core's own
  aura multipliers.
- A logged-in player inside the window gets one yellow system message
  (`Player::SendSystemMessage`) per login, and only while the bonus is actually paying; bots never
  receive it. The text is `CoA.WeekendXP.LoginNoticeText` (placeholders `{name}`, `{rate}` and
  `{time}`), switched by `CoA.WeekendXP.LoginNotice.Enable` (default 1; the older
  `CoA.WeekendXP.LoginNotice` key is still read as a fallback). Start/end broadcasts to all online
  players are off unless `CoA.WeekendXP.Broadcast` is set.

## Commands

- `.weekendxp status` (game master and console): shows the switch, the multiplier, the configured
  days and hours, whether the bonus is active right now, how long until the next state change, the
  per-source switches and the bot settings.

## Files

| File | Purpose |
| --- | --- |
| `conf/mod-coa-weekend-xp.conf.dist` | Configuration template, Chinese comments |
| `src/CoAWeekendXpWindow.h` | Weekly window: build intervals, query active time and remaining time |
| `src/CoAWeekendXpMgr.h`, `src/CoAWeekendXpMgr.cpp` | Config snapshot, XP scaling, login notice, broadcast, bots |
| `src/CoAWeekendXpScripts.cpp` | `PlayerScript`, `WorldScript`, `.weekendxp status` command |
| `src/CoAWeekendXp_loader.cpp` | `Addmod_coa_weekend_xpScripts()` entry point |
| `tests/CoAWeekendXpWindowTest.cpp` | GoogleTest for the window arithmetic |
| `tests/CoAWeekendXpSourceTest.cpp` | GoogleTest for source routing and the profession multiplier |
| `tests/CoAWeekendXpLoginNoticeTest.cpp` | GoogleTest for the login notice: window, bots, once-per-login, `{name}` |
| `mod-coa-weekend-xp.cmake` | Registers the test source with the module test target |

## Operator notes

- Enable: add `CONF_DIR/mod-coa-weekend-xp.conf` (copy from `conf/mod-coa-weekend-xp.conf.dist`),
  then `.reload config` — no restart needed.
- Verify: `.weekendxp status` shows the current state and the remaining time; a kill inside the window
  awards the multiplied amount.
- Disable: set `CoA.WeekendXP.Enable = 0` and `.reload config`; or build with
  `-DMODULE_MOD-COA-WEEKEND-XP=disabled`.
