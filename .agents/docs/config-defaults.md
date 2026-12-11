# Config defaults that must not be rolled back

Changing a distributed config default is not a comment change. The Ascension client connects remotely and a few
CoA defaults exist only for it; rolling one back to the upstream value disconnects live players. A second group must
stay at the player-facing value because the convenience value breaks collection gameplay.

## Invariants

| Key | File | Required | Why |
| --- | --- | --- | --- |
| `CoA.Enable` | `src/server/coa/conf/coa.conf.dist` | `1` | Without it `_ascensionCompatEnabled` is false and the Ascension client is handled as a stock client. |
| `CoA.AllowRemoteClients` | `src/server/coa/conf/coa.conf.dist` | `1` | Remote clients lose the Ascension protocol when it is `0`. |

`CoA.AllowRemoteClients = 0` makes `_ascensionCompatEnabled` false for every non-loopback address
(`src/server/game/Server/WorldSocket.cpp:138-141`). Then the extension opcode range `0x051F-0x09D3` is rejected as
`malformed packet` (`WorldSocket.cpp:441-449`) and `_minimumPingInterval` stays at the stock 27 s
(`WorldSocket.cpp:145-150`) while the Ascension client pings every 5 s, so players are kicked for over-speed pings.

## Defaults that must stay in the player-facing mode

Some CoA keys have a convenience value for a private single-player realm. On a normal server that value breaks
collection semantics, so the shipped default must be the player-facing one.

| Key | File | Required | Why |
| --- | --- | --- | --- |
| `CoA.UnlockAllVanity` | `src/server/coa/conf/coa.conf.dist` | `0` | `1` presents the whole `VanityCollection.dbc` (10764 rows) as account-owned: the collections UI's known/owned filter matches everything, so the collection, mount and companion pages all show items the player never obtained, and every purchase is rejected as already owned. |

The C++ fallback in `AscensionCompatConfigData::BuildConfigCache`
(`src/server/coa/AscensionCompat.cpp`, `"CoA.UnlockAllVanity"`) must stay `false` as well, because a missing key in
a deployed `coa.conf` falls back to it. Granting the full collection to one account on request is what
`.localvanityall` is for (`data/sql/updates/pending_db_world/rev_20261011_50_coa_localvanityall_command.sql`), and it
writes `account_vanity_collection`, so the global switch is not needed on a live realm.

## Run it

Before changing a distributed default, and before shipping configs to a server:

```sh
python .agents/scripts/check_config_defaults.py
python .agents/scripts/check_config_defaults.py --conf /srv/acore/env/dist/etc/modules/coa.conf
```

CI runs this script from `.github/workflows/quality.yml`, so a pull request that flips an invariant fails. Run it
locally as well; the rule in `.agents/rules/general.md` points here.

## Deployed file vs distributed default

`make install` copies `.conf.dist` into `<prefix>/etc/modules/`, but the server loads `coa.conf` from the same
directory. Changing only the `.dist` does not change a running server; set the key in the effective `coa.conf` and
restart. `--conf` checks that file.

## When a check fails

Do not restore the upstream value. Upstream does not host Ascension clients, so its default is not a safe CoA
default. Set the key back to the required value in the tables above and say in the commit message that it must not
be rolled back.

## History

On 2026-12-10 the P1 defaults rollback commit `9b8afbdca1` set `CoA.AllowRemoteClients = 0`. The production server
at `154.12.61.195` then kicked remote players: `cmd: 1861` (`0x745`, inside the extension range) showed up as
`malformed packet` while the same players were kicked with `minimum: 27000 ms`. `24cc3b08a6` restored `1`.

On 2026-12-11 players reported that the collections, mount and companion pages showed every item. The shipped
`CoA.UnlockAllVanity = 1` (and the C++ fallback `true`) made the whole vanity catalog account-owned, so the client's
known/owned filter matched everything and purchases were refused as already owned. Both defaults are now `0` /
`false`; `.localvanityall` grants the full collection to one account.
