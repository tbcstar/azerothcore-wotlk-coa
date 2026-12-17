import argparse
import csv
import datetime
import json
import re
import struct
import subprocess
import sys
import zlib
from pathlib import Path

HEADER = struct.Struct('<4s4I')
RECORD = struct.Struct('<77I')
FIELDS = 76
RECORD_SIZE = 308
PRICE_WORD = 6
ITEM_WORD = 1
TABLE = 'coa_client_vanity_collection'
INSERT_BATCH = 500


def fail(message):
    raise SystemExit(f'error: {message}')


def parse_dbc(path):
    raw = Path(path).read_bytes()
    if len(raw) < HEADER.size:
        fail(f'{path}: file is shorter than a WDBC header')
    magic, records, fields, record_size, string_size = HEADER.unpack_from(raw)
    if magic != b'WDBC':
        fail(f'{path}: expected WDBC magic, found {magic!r}')
    if fields != FIELDS:
        fail(f'{path}: expected {FIELDS} fields, found {fields}')
    if record_size != RECORD_SIZE:
        fail(f'{path}: expected record size {RECORD_SIZE}, found {record_size}')
    expected_size = HEADER.size + records * record_size + string_size
    if expected_size != len(raw):
        fail(f'{path}: header implies {expected_size} bytes, file has {len(raw)}')
    prices = {}
    for index in range(records):
        offset = HEADER.size + index * record_size
        row = RECORD.unpack_from(raw, offset)
        item_id = row[ITEM_WORD]
        if item_id == 0:
            fail(f'{path}: record {index} has item id 0')
        if item_id in prices:
            fail(f'{path}: duplicate item id {item_id}')
        prices[item_id] = row[PRICE_WORD]
    return prices


def load_csv(path):
    prices = {}
    delimiter = '\t' if Path(path).suffix.lower() == '.tsv' else ','
    with open(path, newline='', encoding='utf-8-sig') as handle:
        for row in csv.reader(handle, delimiter=delimiter):
            if not row or row[0].strip().lower() in ('itemid', 'id'):
                continue
            if len(row) < 2:
                fail(f'{path}: row has fewer than two columns: {row!r}')
            item_id, price = int(row[0]), int(row[1])
            prices[item_id] = price
    return prices


def load_mysql(defaults_file, database):
    if not re.fullmatch(r'[A-Za-z0-9_]+', database):
        fail(f'invalid database name: {database!r}')
    query = f'SELECT ItemID, BazaarTokenCost FROM `{database}`.`{TABLE}`'
    result = subprocess.run(['mysql', f'--defaults-file={defaults_file}', '-N', '-B', '-e', query],
                            capture_output=True, text=True)
    if result.returncode:
        fail(f'mysql failed: {result.stderr.strip()}')
    prices = {}
    for line in result.stdout.splitlines():
        if not line.strip():
            continue
        item_id, price = line.split('\t')[:2]
        prices[int(item_id)] = int(price)
    return prices


def load_templates_csv(path):
    entries = set()
    with path.open(encoding='utf-8-sig', newline='') as handle:
        for line in handle:
            text = line.strip()
            if not text:
                continue
            entries.add(int(text.split(',')[0].split('\t')[0]))
    return entries


def load_templates_mysql(defaults_file, database):
    if not re.fullmatch(r'[A-Za-z0-9_]+', database):
        fail(f'invalid database name: {database!r}')
    query = f'SELECT entry FROM `{database}`.`item_template`'
    result = subprocess.run(['mysql', f'--defaults-file={defaults_file}', '-N', '-B', '-e', query],
                            capture_output=True, text=True)
    if result.returncode:
        fail(f'mysql failed: {result.stderr.strip()}')
    return {int(line) for line in result.stdout.splitlines() if line.strip()}


def resolve_zero_policy(dbc, templates):
    missing = {item_id: price for item_id, price in dbc.items() if price and item_id not in templates}
    prices = dict(dbc)
    for item_id in missing:
        prices[item_id] = 0
    return prices, missing


def diff(dbc, current):
    dbc_ids = set(dbc)
    current_ids = set(current)
    common = dbc_ids & current_ids
    repriced = [(item_id, current[item_id], dbc[item_id]) for item_id in common
                if current[item_id] and dbc[item_id] and current[item_id] != dbc[item_id]]
    zeroed = [(item_id, current[item_id]) for item_id in common if current[item_id] and not dbc[item_id]]
    newly_priced = [(item_id, dbc[item_id]) for item_id in common if not current[item_id] and dbc[item_id]]
    return {
        'added': sorted(dbc_ids - current_ids),
        'removed': sorted(current_ids - dbc_ids),
        'repriced': sorted(repriced),
        'zeroed': sorted(zeroed),
        'newly_priced': sorted(newly_priced),
        'same': len([item_id for item_id in common if current[item_id] == dbc[item_id]]),
    }


def totals(prices):
    return len(prices), sum(1 for price in prices.values() if price), sum(prices.values())


def summarize(label, payload):
    rows, sellable, total = totals(payload)
    return f'{label}: rows {rows}, sellable {sellable}, price sum {total}'


def category(label, payload):
    _, sellable, total = totals(payload)
    return f'{label} {len(payload)} (sellable {sellable}, price sum {total})'


def render_report(dbc, current, changes, limit, missing=None):
    lines = [
        summarize('DBC', dbc),
        summarize('current', current),
        category('added', {i: dbc[i] for i in changes['added']}),
        category('removed', {i: current[i] for i in changes['removed']}),
        f"repriced {len(changes['repriced'])}, zeroed {len(changes['zeroed'])}, "
        f"newly priced {len(changes['newly_priced'])}, unchanged rows {changes['same']}",
    ]
    if missing:
        lines.append(f'DBC sellable ids absent from item_template (prices written as 0): {len(missing)}')
        if limit:
            lines.append('missing item ids: ' + ', '.join(f'{item_id}:{price}' for item_id, price in sorted(missing.items())[:limit]))
    if changes['added'] and limit:
        lines.append('added ids: ' + ', '.join(str(item_id) for item_id in changes['added'][:limit]))
    if changes['removed'] and limit:
        lines.append('removed ids: ' + ', '.join(str(item_id) for item_id in changes['removed'][:limit]))
    if changes['repriced'] and limit:
        lines.append('repriced: ' + ', '.join(f'{item_id}:{old}->{new}' for item_id, old, new in changes['repriced'][:limit]))
    return '\n'.join(lines)


def sql_identifier(name):
    if not re.fullmatch(r'[A-Za-z0-9_]+', name):
        fail(f'invalid SQL identifier: {name!r}')
    return f'`{name}`'


def render_sql(dbc, database, backup_table, procedure, expect_current_rows, commit, zero_ids=()):
    rows, sellable, total = totals(dbc)
    checksum = sum(zlib.crc32(f'{item_id}:{price}'.encode()) for item_id, price in dbc.items())
    guard_rows = rows
    guard_sellable = sellable
    guard_total = total
    guard_checksum = checksum
    guard_backup = f' OR v_backup < {expect_current_rows}' if expect_current_rows else ' OR v_backup = 0'
    out = [
        f'USE {sql_identifier(database)};',
        '',
        f'CREATE TABLE IF NOT EXISTS {sql_identifier(backup_table)} AS SELECT * FROM {sql_identifier(TABLE)};',
        '',
        f'DROP PROCEDURE IF EXISTS {sql_identifier(procedure)};',
        'DELIMITER $$',
        f'CREATE PROCEDURE {sql_identifier(procedure)}(IN p_commit TINYINT)',
        'BEGIN',
        '  DECLARE v_rows INT UNSIGNED;',
        '  DECLARE v_sellable INT UNSIGNED;',
        '  DECLARE v_total BIGINT UNSIGNED;',
        '  DECLARE v_checksum DECIMAL(30,0);',
        '  DECLARE v_backup INT UNSIGNED;',
        '  START TRANSACTION;',
        f'  DELETE FROM {sql_identifier(TABLE)};',
    ]
    items = sorted(dbc.items())
    for start in range(0, len(items), INSERT_BATCH):
        chunk = items[start:start + INSERT_BATCH]
        out.append(f'  INSERT INTO {sql_identifier(TABLE)} '
                   '(`ItemID`, `DonationPointCost`, `SeasonalPointCost`, `BazaarTokenCost`) VALUES')
        out.append(',\n'.join(f'    ({item_id}, 0, 0, {price})' for item_id, price in chunk) + ';')
    if zero_ids:
        ids = sorted(zero_ids)
        groups = [ids[start:start + 1000] for start in range(0, len(ids), 1000)]
        predicate = ' OR '.join(
            '`ItemID` IN (' + ', '.join(str(item_id) for item_id in group) + ')' for group in groups)
        out.append(f'  UPDATE {sql_identifier(TABLE)} SET `BazaarTokenCost` = 0 WHERE ' + predicate + ';')
    out.extend([
        f'  SELECT COUNT(*), SUM(`BazaarTokenCost` > 0), SUM(`BazaarTokenCost`),',
        f'         SUM(CRC32(CONCAT(`ItemID`, \':\', `BazaarTokenCost`))),',
        f'         (SELECT COUNT(*) FROM {sql_identifier(backup_table)})',
        f'    INTO v_rows, v_sellable, v_total, v_checksum, v_backup',
        f'    FROM {sql_identifier(TABLE)};',
        f'  IF v_rows <> {guard_rows} OR v_sellable <> {guard_sellable} OR v_total <> {guard_total}',
        f'     OR v_checksum <> {guard_checksum}{guard_backup} THEN',
        "    ROLLBACK;",
        f"    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'coa vanity rebuild guard failed';",
        '  END IF;',
        '  IF p_commit = 0 THEN',
        "    SELECT 'dry-run' AS mode, v_rows, v_sellable, v_total, v_checksum, v_backup;",
        '    ROLLBACK;',
        '  ELSE',
        '    COMMIT;',
        '  END IF;',
        'END$$',
        'DELIMITER ;',
        f'CALL {sql_identifier(procedure)}({1 if commit else 0});',
        f'DROP PROCEDURE {sql_identifier(procedure)};',
        f'SELECT COUNT(*), SUM(`BazaarTokenCost` > 0), SUM(`BazaarTokenCost`) FROM {sql_identifier(TABLE)};',
    ])
    return '\n'.join(out) + '\n'


def main(argv=None):
    parser = argparse.ArgumentParser(description='Align coa_client_vanity_collection with a client VanityCollection.dbc')
    parser.add_argument('dbc', type=Path, help='path to VanityCollection.dbc')
    parser.add_argument('--report', action='store_true', help='print the difference between the DBC and the current table')
    parser.add_argument('--check', action='store_true', help='like --report but exit 1 when the table differs')
    parser.add_argument('--sql', action='store_true', help='write the alignment SQL to stdout')
    parser.add_argument('--output', type=Path, help='write --sql output to this file instead of stdout')
    parser.add_argument('--current-csv', type=Path, help='current table dump as ItemID,BazaarTokenCost')
    parser.add_argument('--mysql-defaults-file', help='MySQL option file used to read the current table')
    parser.add_argument('--database', default='acore_world', help='database holding the table (default acore_world)')
    parser.add_argument('--backup-table', help='backup table name')
    parser.add_argument('--procedure', help='temporary procedure name')
    parser.add_argument('--date', help='backup date stamp, default today')
    parser.add_argument('--expect-current-rows', type=int, default=0, help='refuse to commit when the backup has fewer rows')
    parser.add_argument('--zero-missing-item-template', action='store_true',
                        help='write BazaarTokenCost 0 for sellable ids that have no item_template row')
    parser.add_argument('--item-template-csv', type=Path, help='item_template entry ids, one per line')
    parser.add_argument('--dry-run', action='store_true', help='emit SQL that rolls back after the guard')
    parser.add_argument('--limit', type=int, default=20, help='sample ids per category, 0 disables samples')
    parser.add_argument('--json', action='store_true', help='emit machine-readable JSON')
    args = parser.parse_args(argv)

    dbc = parse_dbc(args.dbc)
    missing = {}
    if args.zero_missing_item_template:
        if args.item_template_csv:
            templates = load_templates_csv(args.item_template_csv)
        elif args.mysql_defaults_file:
            templates = load_templates_mysql(args.mysql_defaults_file, args.database)
        else:
            fail('--zero-missing-item-template needs --item-template-csv or --mysql-defaults-file')
        dbc, missing = resolve_zero_policy(dbc, templates)
    if args.sql:
        stamp = args.date or datetime.date.today().strftime('%Y%m%d')
        backup_table = args.backup_table or f'{TABLE}_backup_{stamp}'
        procedure = args.procedure or f'_coa_vanity_apply_{stamp}'
        sql = render_sql(dbc, args.database, backup_table, procedure,
                         args.expect_current_rows, not args.dry_run, missing)
        if args.output:
            args.output.write_text(sql, encoding='utf-8', newline='\n')
        else:
            sys.stdout.write(sql)
        return 0

    if args.current_csv:
        current = load_csv(args.current_csv)
    elif args.mysql_defaults_file:
        current = load_mysql(args.mysql_defaults_file, args.database)
    else:
        fail('--report/--check need --current-csv or --mysql-defaults-file')

    changes = diff(dbc, current)
    if args.json:
        print(json.dumps({
            'dbc': {'rows': len(dbc), 'sellable': sum(1 for price in dbc.values() if price), 'sum': sum(dbc.values())},
            'current': {'rows': len(current), 'sellable': sum(1 for price in current.values() if price), 'sum': sum(current.values())},
            'added': changes['added'],
            'removed': changes['removed'],
            'repriced': changes['repriced'],
            'zeroed': changes['zeroed'],
            'newly_priced': changes['newly_priced'],
            'unchanged': changes['same'],
            'missing_item_template': sorted(missing),
        }, indent=2))
    else:
        print(render_report(dbc, current, changes, args.limit, missing))
    drift = any(changes[key] for key in ('added', 'removed', 'repriced', 'zeroed', 'newly_priced'))
    return 1 if args.check and drift else 0


if __name__ == '__main__':
    sys.exit(main())
