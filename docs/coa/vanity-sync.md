# Client vanity price sync

`coa_client_vanity_collection` is the server's price list for the Ethereal Bazaar vanity store. The client's
`VanityCollection.dbc` is the source of the offered items and prices; the server keeps its own copy so prices
can be changed without shipping a client patch. `tools/coa-vanity-sync.py` compares the two and writes the SQL
that makes the table match a client build again.

`PurchaseVanityItemWithBazaarTokens` sells only what is in this table, at `BazaarTokenCost`. An id that is
missing from the table answers "本服务器不出售该物品"; an id whose `BazaarTokenCost` is 0 answers
"该物品无法用集市代币购买". `DonationPointCost` and `SeasonalPointCost` are read but not used by the bazaar
purchase path, and are written as 0 to keep the current server behaviour.

## When to run it

After any client `patch-*` update that ships a new `DBFilesClient\VanityCollection.dbc`, and before announcing
the new store stock. Rows added by a patch cannot be bought until the table has them.

On the 253 test box the whole alignment is one generated file:

```sh
python tools/coa-vanity-sync.py VanityCollection.dbc \
  --mysql-defaults-file /home/wow/backup/.testdb.cnf --database acore_test_world \
  --zero-missing-item-template --date "$(date +%Y%m%d)" \
  --expect-current-rows "$(mysql --defaults-file=/home/wow/backup/.testdb.cnf -N -B \
    -e 'SELECT COUNT(*) FROM acore_test_world.coa_client_vanity_collection')" \
  --sql --output /tmp/vanity-sync.sql &&
mysql --defaults-file=/home/wow/backup/.testdb.cnf < /tmp/vanity-sync.sql
```

Then restart the worldserver (`deploy253.sh --skip-build`) so the new prices are loaded.

## Inputs

- The new `VanityCollection.dbc`, normally unpacked from the patch MPQ into
  `<client>\DBFilesClient\VanityCollection.dbc`.
- The current table contents, either as a TSV dump (`ItemID<TAB>BazaarTokenCost`) or through a MySQL client
  option file.
- `item_template` entry ids, either as a one-column file or through the same MySQL option file. With
  `--zero-missing-item-template`, sellable DBC ids that have no server item row are written with price 0 instead
  of going on sale as an empty shell.

The DBC layout is checked, not guessed: `WDBC`, 76 fields, 308-byte records, item id in word 1, price in word 6.
A header or size mismatch stops the tool instead of producing a wrong price list.

```sh
python tools/coa-vanity-sync.py path/to/VanityCollection.dbc \
  --mysql-defaults-file /home/wow/backup/.testdb.cnf --database acore_test_world --report
```

On a machine without a MySQL client, dump the table first and pass `--current-csv`:

```sh
mysql --defaults-file=/home/wow/backup/.testdb.cnf -N -B \
  -e 'SELECT ItemID, BazaarTokenCost FROM acore_test_world.coa_client_vanity_collection' > current.tsv
python tools/coa-vanity-sync.py VanityCollection.dbc --current-csv current.tsv --report
```

`--report` lists added, removed, repriced, zeroed and newly priced ids with totals. `--check` prints the same
and exits 1 when the table differs, which is the form to use in CI or a post-patch cron job. `--json` emits the
same data for a script.

The shipped server policy zeroes the price of a DBC offer that has no `item_template` row. Add both flags so the
report, the guard totals and the SQL use the same list:

```sh
python tools/coa-vanity-sync.py VanityCollection.dbc \
  --mysql-defaults-file /home/wow/backup/.testdb.cnf --database acore_test_world \
  --zero-missing-item-template --report
```

Without `--item-template-csv`, the ids come from the same database as the current table, so one option file is
enough. On a machine without a MySQL client, pass `--item-template-csv entries.txt`.

## Generating and applying the SQL

```sh
python tools/coa-vanity-sync.py VanityCollection.dbc \
  --sql --database acore_test_world --date 20261217 \
  --zero-missing-item-template \
  --mysql-defaults-file /home/wow/backup/.testdb.cnf \
  --expect-current-rows 10830 --output rebuild.sql
```

Inserting the batches and zeroing the missing-item ids both happen inside the transaction; the explicit
`UPDATE ... SET BazaarTokenCost = 0 WHERE ItemID IN (...)` keeps the intent visible in the file even though the
inserted rows already carry 0. The guard counts are the totals after that policy, not the raw DBC totals.

The file is one `mysql` client script:

1. `CREATE TABLE IF NOT EXISTS coa_client_vanity_collection_backup_<date> AS SELECT *` copies the current table.
   This is DDL and runs before the transaction because MySQL commits implicitly around `CREATE TABLE`.
2. A temporary procedure opens a transaction, `DELETE`s the table and inserts every DBC row in batches of 500,
   with both point costs at 0 and `BazaarTokenCost` from the DBC.
3. Before committing, the procedure checks row count, sellable count, price sum, a `CRC32(ItemID:price)`
   checksum and that the backup is not smaller than `--expect-current-rows`. Any mismatch rolls back and raises
   `coa vanity rebuild guard failed`; the table keeps its previous rows.
4. On success it commits and drops the procedure.

Add `--dry-run` to generate the same script with `CALL(..., 0)`: the transaction is rolled back after the guard
prints its counts, which is how the change is rehearsed. Run the file with the client so `DELIMITER` is
understood:

```sh
mysql --defaults-file=/home/wow/backup/.testdb.cnf < rebuild.sql
```

Restart the worldserver afterwards, then confirm the loaded shelf:

```sql
SELECT COUNT(*), SUM(BazaarTokenCost > 0), SUM(BazaarTokenCost) FROM coa_client_vanity_collection;
```

## Rolling back

The backup table keeps the pre-sync rows for the date in its name:

```sql
START TRANSACTION;
DELETE FROM coa_client_vanity_collection;
INSERT INTO coa_client_vanity_collection
  (ItemID, DonationPointCost, SeasonalPointCost, BazaarTokenCost)
SELECT ItemID, DonationPointCost, SeasonalPointCost, BazaarTokenCost
FROM coa_client_vanity_collection_backup_20261217;
COMMIT;
```

`account_vanity_collection` (what players already own) is not touched: the two tables have no foreign key or
trigger between them. Removing an id stops future purchases; it does not remove an owned appearance.

`CREATE TABLE IF NOT EXISTS` never overwrites an existing backup. Re-running the sync on the same date keeps the
first backup, which is the state to roll back to, and the guard still checks that it has at least
`--expect-current-rows` rows.

## Reading the report before applying it

- **removed** ids stop being sold. Count how many had a non-zero price; those are the offers players lose.
- **zeroed** ids stay in the table but answer "cannot be bought with bazaar tokens" — use this when the client
  still lists an item the server must not sell.
- **added** ids are new store offers. Check them against `item_template`: the purchase path trusts the DBC and
  the client's appearance data, so an id with no server item row can still be bought and recorded. Confirm the
  client shows it before shipping. With `--zero-missing-item-template` those ids stay in the table at price 0,
  which makes the store answer "cannot be bought" instead of selling a shell.
- **repriced** ids are the only rows whose price changes without changing availability.

The same comparison catches accidental manual price edits: if the table no longer matches the shipped client
build, the next sync will put the DBC price back.
