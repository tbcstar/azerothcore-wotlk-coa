# Ascension race/class availability and character creation

Use this reference for changes to race/class availability or starting character data. Reinspect the effective
client and server data for the task; these facts do not establish that a particular installation is current.

## Client and server gates

- The CoA client's native `IsRaceClassValid` reads `CharBaseInfo.dbc`; the Glue wrapper's `CanCreateClass`
  controls the set of classes, not race compatibility. A Lua-only override does not prove that native selection
  or server creation accepts a pair.
- The inspected CoA client uses two byte fields per on-disk CharBaseInfo record, but eight-byte native records.
  Verify the format before editing; do not assume conventional DWORD-per-field DBC records. Preserve existing
  records, ordering, and duplicates; append only the intended missing pairs and update the record count.
- Archive extraction alone does not establish override precedence. Verify the effective loaded table and native
  predicate when doing authorized client validation. A read-only predicate probe is separate from rendered UI
  and actual character-creation testing. Glue UI race index 9 means Blood Elf, not race ID 9.
- `ObjectMgr::LoadPlayerInfo` builds server race/class availability from `playercreateinfo`. Copy the race's
  unambiguous existing start rather than an arbitrary class donor's spawn. Class and race statistics are separate
  tables; verify intended levels and class-wide starter-item gates.
- Racial skills with class-specific variants need an explicit resource/stat mapping for newly opened classes.
  Do not OR every class into every variant, which would grant mutually exclusive racials. Record unresolved
  variants separately from the availability change.

## Known deviations in the author's race data

The CoA custom-race package ships action bars and racial variants that are not correct for the race they are
attached to. Check every copied row against the client tables before reusing it, and keep the replacement
reason with the SQL that deviates.

- `33697` and `33702` are both `血怒` (Blood Fury), the orc racial. The client's `SkillLineAbility.dbc` gives
  `33697` skill line 125 with `raceMask` `0x2`, that is the orc bit only, and `33702` has no `SkillLineAbility`
  row at all, so it is not a race-neutral shaman or warlock slot either.
- The author puts `33697` on the shaman rows of 19 races, so non-orc shamans receive a button that can never be
  used. New pairs get the race's own racial instead (`59752` human, `20594` + `2481` dwarf, `58984` night elf,
  `20577` undead, `20549` tauren, `20589` gnome, `26297` troll, `28730` blood elf, `59542` draenei); pre-existing
  non-orc rows are left for their own change.
- Gift of the Naaru has per-class variants (`59542` generic, `59543` hunter, `59544` priest, `59545` death
  knight, `59547` shaman, `59548` mage, `28880` warrior) but no paladin, rogue, warlock or druid one, so those
  classes reuse `59542`. Record the gap where the row is added.
- Applied where the rows live: `zzzz_rev_20261215_10_coa_stock_race_class_action_bars.sql` and commit
  `7861fe6bc2`. Re-derive the numbers from the client DBCs rather than from an earlier SQL file.
