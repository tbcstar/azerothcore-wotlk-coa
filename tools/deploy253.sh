#!/bin/bash
# ==============================================================================
# deploy253.sh -- single entry point to build, install and restart worldserver
#                on the 253 box (10.10.10.253).
#
# WHY THIS SCRIPT EXISTS / WHAT THIS BOX IS NOT
#   /home/wow/acore/src is NOT a git checkout (no .git anywhere under /home/wow)
#   and the box has NO outbound network (curl to github times out). Code reaches
#   this machine only by human transfer (rsync / tar of a working tree), so there
#   is no automatic build-and-deploy chain, no CI, no cron and no service unit.
#   Everything below makes the manual pipeline explicit, ordered and repeatable.
#
# LOCK SEMANTICS
#   - One exclusive advisory lock on /home/wow/acore/.deploy253.lock via flock(1),
#     held on fd 9 for the whole run.
#   - Non-blocking: when another deploy holds the lock this script exits 3
#     IMMEDIATELY and prints the holder's pid and comm. The holder pid is recorded
#     in /home/wow/acore/.deploy253.lock.owner; fuser(1) on the lock is the
#     fallback when the sidecar is missing or stale.
#   - The lock is released when the process exits (fd 9 closes), including every
#     failure and the rollback path.
#   - ONLY this script participates in the lock. Older ad-hoc scripts in
#     /home/wow/acore (_botclass-*.sh, batch*.sh, a_*.sh, gate-build leftovers)
#     do not know about it, so a hand-driven build/install can still race with a
#     deploy. Run --status before starting and let the other operator finish.
#   - --status therefore also lists any running cmake --build / gmake / ninja process:
#     a hand-driven build takes no lock, so the lock alone would say "free".
#
# ORDER (one deliberate deviation, documented)
#   build -> verify "Built target worldserver" -> BACKUP the binary that is
#   currently in env/dist/bin -> install -> verify the install wrote bin/worldserver
#   and that it carries the fresh build's GNU build-id (byte equality cannot be
#   required: `cmake --install` rewrites the RPATH with patchelf, so md5/sha differ
#   from the build artifact by design)
#   -> restart -> stability watch. The backup is taken BEFORE install on purpose:
#   once install has run, the replaced binary no longer exists. The backup name
#   embeds the old md5, which makes every backup self-verifying:
#       env/dist/bin/worldserver.bak-<UTC>-<md5:0:8>
#
# ROLLBACK
#   Any failed step after the backup restores it with cp -p, verifies its md5,
#   restarts worldserver and prints a ROLLBACK evidence card. The exit code is
#   the one of the failed step, and the first rollback log line names the failing
#   step and the reason, so a silent restore cannot happen.
#
# PROVENANCE
#   Every install writes env/dist/bin/.build-info and env/dist/etc/.build-info:
#   the main-repo commit, the modules/mod-coa-playerbots commit, how many files
#   each tree has dirty, the deploy time and the installed binary's build-id and
#   sha256. When the source tree has no .git the file says source_is_git=0 and
#   main_head=unknown instead of guessing. A rollback repins both files with
#   state=rolled-back so the pin always describes the binary that is running.
#   Answer "which commit is 253 running?" with --status, which prints it.
#
# PORTS ON THIS BOX (measured 2026-12-14)
#   8086 worldserver (NOT 8085), 3724 authserver, 17878 SOAP. SOAP is recorded as
#   non-answering, so the bot count is read from the tmux console instead.
#
# USAGE
#   deploy253.sh                full deploy (build + install + restart + card)
#   deploy253.sh --dry-run      validate prerequisites, print the plan, change nothing
#   deploy253.sh --skip-build   install the current build artifact and restart
#   deploy253.sh --status       print lock / binary / session status, change nothing
#   deploy253.sh --help
# ENV
#   JOBS=8      parallel build jobs
#   KEEP_BAKS=5 how many worldserver.bak-* files to retain (oldest pruned)
#   WAIT_SEC=75 graceful-stop budget and stability-watch duration
#   CONSOLE=... console capture file (default /home/wow/acore/logs/world_console.log)
#
# DATABASE CREDENTIALS
#   No credentials are embedded in this file. The optional corroborating check
#   reads /home/wow/acore/.deploy253.env -- mode 0600, owner-only, three lines:
#       DBU=acore_test
#       DBPW=<secret>
#       DBD=acore_test_characters
#   When that file is missing or unreadable the cross-check is skipped and the
#   evidence card says "db: skipped". The deploy itself never depends on the DB.
#
# SEE ALSO
#   .agents/docs/deploy-253.md -- source sync without git (overlay), the clang PCH
#   mtime pitfall after unpacking a tar, the two 253-only sources, and DB drift.
# ==============================================================================

set -Eeuo pipefail

ACORE=/home/wow/acore
BUILD=$ACORE/build
DIST=$ACORE/env/dist
BIN=$DIST/bin/worldserver
ARTIFACT=$BUILD/src/server/apps/worldserver
LOCK=$ACORE/.deploy253.lock
OWNER=$ACORE/.deploy253.lock.owner
LOGDIR=$ACORE/logs
CONSOLE=${CONSOLE:-$LOGDIR/world_console.log}
ERRORS=$DIST/logs/Errors.log
CRASHLOG=$DIST/logs/crash-backtrace.log
SESSION=world
AUTHSESSION=auth
WORLD_PORT=8086
AUTH_PORT=3724
SOAP_PORT=17878
JOBS=${JOBS:-8}
KEEP_BAKS=${KEEP_BAKS:-5}
WAIT_SEC=${WAIT_SEC:-75}
ENVFILE=${ENVFILE:-$ACORE/.deploy253.env}
DBU=${DBU:-acore_test}
DBPW=${DBPW:-}
DBD=${DBD:-acore_test_characters}

MODE=deploy
for arg in "$@"; do
    case "$arg" in
        --dry-run)      MODE=dry-run ;;
        --skip-build)   SKIP_BUILD=1 ;;
        --status)       MODE=status ;;
        --help|-h)      awk 'NR > 1 && /^set -Eeuo pipefail/ { exit } NR > 1' "$0"; exit 0 ;;
        *)              echo "unknown argument: $arg (try --help)" >&2; exit 2 ;;
    esac
done
SKIP_BUILD=${SKIP_BUILD:-0}

utc() { date -u +%Y%m%dT%H%M%SZ; }
log() { printf '[%s] %s\n' "$(date -u +%H:%M:%SZ)" "$*"; }
die() { log "FATAL: $*"; exit 1; }

# ---- binary identity helpers -------------------------------------------------

# build_id <path> -- GNU build-id of a binary, empty when readelf or the note is missing.
# The linker stamps it from the object code, and patchelf changes only the RPATH, so the
# installed copy and the build artifact share it while their md5/sha256 differ.
build_id() {
    [ -f "$1" ] || return 1
    command -v readelf >/dev/null 2>&1 || return 1
    readelf -n "$1" 2>/dev/null | awk '/Build ID:/ { print $3; found = 1 } END { exit !found }'
}

sha256_of() { sha256sum "$1" 2>/dev/null | awk '{ print $1 }'; }

# ---- provenance (build-info) --------------------------------------------------

# git_state <repo dir> -- "1 <branch> <head> <dirty count> <sample>" when the
# directory is a git work tree, "0 - - - -" otherwise. Every field is read with
# a fallback so a broken or absent repository can never abort a deploy.
git_state() {
    local dir=$1 branch head dirty sample
    if ! git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
        printf '0 - unknown - -\n'
        return 0
    fi
    branch=$(git -C "$dir" rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)
    head=$(git -C "$dir" rev-parse HEAD 2>/dev/null || echo unknown)
    dirty=$(git -C "$dir" status --porcelain 2>/dev/null | wc -l | tr -d ' ') || dirty=0
    sample=$(git -C "$dir" status --porcelain 2>/dev/null | head -5 \
        | awk '{ print $NF }' | paste -sd, - 2>/dev/null) || sample=
    printf '1 %s %s %s %s\n' "$branch" "$head" "${dirty:-0}" "${sample:--}"
}

# write_build_info <state> <installed sha256> <installed md5> [build-id]
# Records which source commit the deployed binary came from, in two places:
# env/dist/bin/.build-info (next to the binary) and env/dist/etc/.build-info.
# A hand-rolled rsync deploy leaves no trace; this file is the trace. When the
# source tree has no .git the pin is filled with "unknown"/source_is_git=0
# instead of failing, so a pre-git tree still produces evidence.
write_build_info() { # $1 = state, $2 = sha256, $3 = md5, $4 = build-id
    local state=$1 sha=$2 md5=$3 bid=${4:-}
    local src=$ACORE/src mod=$ACORE/src/modules/mod-coa-playerbots
    local main_is_git main_branch main_head main_dirty main_sample
    local mod_is_git mod_branch mod_head mod_dirty mod_sample script_sha tmp
    read -r main_is_git main_branch main_head main_dirty main_sample <<<"$(git_state "$src")"
    read -r mod_is_git mod_branch mod_head mod_dirty mod_sample <<<"$(git_state "$mod")"
    script_sha=$(sha256_of "$0" || true)
    tmp=$(mktemp "$DIST/bin/.build-info.XXXXXX")
    {
        echo "# .build-info -- which source tree this worldserver was built from."
        echo "# Written by tools/deploy253.sh on every install; do not edit by hand."
        echo "# Pin of the running binary: grep -E '^(main_head|module_head)=' .build-info"
        echo "format=1"
        echo "state=$state"
        echo "written_at_utc=$(utc)"
        echo "deploy_mode=$([ "$SKIP_BUILD" = "1" ] && echo skip-build || echo full)"
        echo "deploy_script_sha256=$script_sha"
        echo "source_root=$src"
        echo "source_is_git=$main_is_git"
        echo "main_branch=$main_branch"
        echo "main_head=$main_head"
        echo "main_dirty_files=$main_dirty"
        echo "main_dirty_sample=$main_sample"
        echo "module_path=$mod"
        echo "module_is_git=$mod_is_git"
        echo "module_branch=$mod_branch"
        echo "module_head=$mod_head"
        echo "module_dirty_files=$mod_dirty"
        echo "module_dirty_sample=$mod_sample"
        echo "binary_path=$BIN"
        echo "binary_build_id=${bid:-none}"
        echo "binary_sha256=$sha"
        echo "binary_md5=$md5"
    } > "$tmp"
    cp -f "$tmp" "$DIST/bin/.build-info"
    mkdir -p "$DIST/etc"
    cp -f "$tmp" "$DIST/etc/.build-info"
    rm -f "$tmp"
    log "build-info: state=$state main_head=$main_head module_head=$mod_head dirty(main=$main_dirty module=$mod_dirty)"
}

# install_wrote_binary <install log> -- cmake reported writing the worldserver binary
install_wrote_binary() {
    grep -qE "^-- Installing: .*/bin/worldserver$" "$1" 2>/dev/null
}

# rpath_rewritten <install log> -- patchelf rewrote the RPATH, which is why the installed
# bytes legitimately differ from the build artifact
rpath_rewritten() {
    grep -qE "Set (non-toolchain portion of )?runtime path" "$1" 2>/dev/null
}

# ---- process helpers ---------------------------------------------------------

worldserver_pid() {
    # exact process name (not the shell/wrapper that launched the pipe) and the
    # executable must live in env/dist — a replaced binary shows as
    # "/home/wow/acore/env/dist/bin/worldserver (deleted)" for the running proc.
    local p exe
    for p in $(pgrep -x worldserver 2>/dev/null || true); do
        exe=$(readlink -f "/proc/$p/exe" 2>/dev/null || true)
        case "$exe" in
            "$BIN"|"$BIN (deleted)") echo "$p"; return 0 ;;
        esac
    done
    return 1
}

port_listening() {
    ss -ltnH "sport = :$1" 2>/dev/null | grep -q LISTEN
}

report_lock_holder() {
    local pid comm start
    if [ -s "$OWNER" ]; then
        pid=$(head -1 "$OWNER" 2>/dev/null || true)
        if [ -n "${pid:-}" ] && kill -0 "$pid" 2>/dev/null; then
            comm=$(cat "/proc/$pid/comm" 2>/dev/null || echo '?')
            start=$(ps -o lstart= -p "$pid" 2>/dev/null || echo '?')
            echo "deploy253: another deploy is running (lock held)"
            echo "  holder pid : $pid"
            echo "  holder comm: $comm"
            echo "  started    : $start"
            echo "  lock file  : $LOCK"
            return 0
        fi
        echo "deploy253: lock sidecar $OWNER names dead pid ${pid:-?} (stale sidecar, ignored)"
    fi
    if command -v fuser >/dev/null 2>&1; then
        echo "deploy253: lock holder via fuser:"
        fuser -v "$LOCK" 2>&1 || echo "  (fuser: nobody holds the lock right now)"
    fi
}

# ---- evidence collection -----------------------------------------------------

errs_lines() { [ -f "$ERRORS" ] && wc -l < "$ERRORS" || echo 0; }
errs_size()  { [ -f "$ERRORS" ] && stat -c %s "$ERRORS" || echo 0; }
crash_mtime(){ [ -f "$CRASHLOG" ] && stat -c %Y "$CRASHLOG" || echo 0; }

no_new_errors() { # $1 = pre lines, $2 = pre size
    local pre_l=$1 pre_s=$2 now_s now_l delta
    now_s=$(errs_size); now_l=$(errs_lines)
    if [ "$now_s" -lt "$pre_s" ]; then delta=$now_l; else delta=$((now_l - pre_l)); fi
    [ "$delta" -lt 0 ] && delta=0
    printf '%s' "$delta"
}

fatal_new() { # $1 = pre lines, $2 = pre size -> fatal-looking lines written since
    local pre_l=$1 pre_s=$2
    if [ "$(errs_size)" -lt "$pre_s" ]; then
        # Errors.log was truncated/rotated by the new server process: everything
        # in the current file belongs to this startup
        grep -aE 'Segmentation fault|Aborted|SIGSEGV|std::terminate|FATAL|Assertion' \
            "$ERRORS" 2>/dev/null | tail -3 || true
    else
        tail -n "+$((pre_l + 1))" "$ERRORS" 2>/dev/null \
            | grep -aE 'Segmentation fault|Aborted|SIGSEGV|std::terminate|FATAL|Assertion' \
            | tail -3 || true
    fi
}

server_info_probe() { # prints "sessions=<n> in_world=<n>" or nothing
    local cap=/tmp/deploy253_info.$$.txt out
    tmux send-keys -t "$SESSION" '.server info' Enter 2>/dev/null || return 1
    sleep 6
    tmux capture-pane -p -t "$SESSION" -S -2000 > "$cap" 2>/dev/null || return 1
    out=$(python3 - "$cap" <<'PY' 2>/dev/null || true
import re, sys
raw = open(sys.argv[1], 'rb').read().decode('utf-8', 'replace')
pat = re.compile(r'在线玩家：(\d+)。世界中角色数：(\d+)')
m = None
for m in pat.finditer(raw):
    pass
if m:
    print('sessions=%s in_world=%s' % m.groups())
PY
    )
    rm -f "$cap"
    [ -n "${out:-}" ] && printf '%s' "$out"
    return 0
}

load_db_env() {
    # credentials never live in this script; they come from $ENVFILE only
    [ -r "$ENVFILE" ] || return 1
    # shellcheck disable=SC1090
    . "$ENVFILE" || return 1
    [ -n "${DBPW:-}" ] || return 1
    return 0
}

db_online_count() {
    load_db_env || return 1
    command -v mysql >/dev/null 2>&1 || return 1
    MYSQL_PWD="$DBPW" mysql -N -B -u "$DBU" "$DBD" \
        -e "SELECT COUNT(*) FROM characters WHERE online = 1" 2>/dev/null || return 1
}

print_card() { # $1 = title
    local title=$1 w=$2 h=$3 t=$4 pid=$5 pstart=$6 errs=$7 bots=$8 ports=$9
    local line
    line=$(printf '%.0s=' $(seq 1 72))
    echo
    echo "$line"
    echo "  $title   ($(utc))"
    echo "$line"
    printf '  %-18s %s\n' "binary"      "$w"
    printf '  %-18s %s\n' "md5"         "$h"
    printf '  %-18s %s\n' "size"        "$t"
    printf '  %-18s %s\n' "pid"         "$pid"
    printf '  %-18s %s\n' "pid start"   "$pstart"
    printf '  %-18s %s\n' "listening"   "$ports"
    printf '  %-18s %s\n' "Errors.log+" "$errs line(s) since restart"
    printf '  %-18s %s\n' "bots online" "$bots"
    [ -n "${CARD_NOTE:-}" ] && printf '  %-18s %s\n' "note" "$CARD_NOTE"
    echo "$line"
}

# ---- restart -----------------------------------------------------------------

stop_world() {
    local pid i
    if ! pid=$(worldserver_pid); then
        log "worldserver not running, nothing to stop"
        return 0
    fi
    log "stopping worldserver pid=$pid (SIGINT = the console C-c, graceful)"
    kill -INT "$pid" 2>/dev/null || true
    for i in $(seq 1 "$WAIT_SEC"); do
        worldserver_pid >/dev/null 2>&1 || { log "stopped after ${i}s"; return 0; }
        sleep 1
    done
    log "still alive after ${WAIT_SEC}s -> SIGTERM"
    kill -TERM "$pid" 2>/dev/null || true
    for i in $(seq 1 15); do
        worldserver_pid >/dev/null 2>&1 || { log "stopped after SIGTERM+${i}s"; return 0; }
        sleep 1
    done
    log "still alive -> SIGKILL"
    kill -KILL "$pid" 2>/dev/null || true
    sleep 3
    worldserver_pid >/dev/null 2>&1 && { log "process survived SIGKILL"; return 1; }
    return 0
}

start_world() {
    mkdir -p "$LOGDIR"
    tmux kill-session -t "$SESSION" 2>/dev/null || true
    log "starting worldserver in tmux session '$SESSION' (console log $CONSOLE)"
    tmux new-session -d -s "$SESSION" -c "$DIST" \
        "stdbuf -oL ./bin/worldserver 2>&1 | tee -a '$CONSOLE'" 9>&-
    local i
    for i in $(seq 1 30); do
        if worldserver_pid >/dev/null 2>&1; then
            log "worldserver pid=$(worldserver_pid) after ${i}s"
            return 0
        fi
        sleep 1
    done
    # the process is gone; the console log keeps what it printed before it exited
    log "worldserver did not appear within 30s; last console lines:"
    tail -6 "$CONSOLE" 2>/dev/null | sed 's/^/    /' || true
    return 1
}

wait_stable() { # $1 = crash-log floor (the instant the fresh process appeared), $2 = Errors.log lines before, $3 = size before
    local pre_crash=$1 pre_lines=$2 pre_size=$3 pid i
    for i in $(seq 1 "$WAIT_SEC"); do
        sleep 1
        if ! pid=$(worldserver_pid); then
            log "watch: process disappeared at ${i}s (crash or self-kill)"
            return 1
        fi
        if [ "$(crash_mtime)" -gt "$pre_crash" ]; then
            log "watch: $CRASHLOG was written at ${i}s, after the fresh process started (crash backtrace)"
            return 1
        fi
        if [ $((i % 15)) -eq 0 ]; then
            log "watch: pid=$pid alive (${i}s)"
        fi
    done
    port_listening "$WORLD_PORT" || { log "watch: port $WORLD_PORT is not listening"; return 1; }
    port_listening "$AUTH_PORT"  || log "watch: note: port $AUTH_PORT not listening (auth may be down separately)"
    local f
    f=$(fatal_new "$pre_lines" "$pre_size")
    if [ -n "$f" ]; then
        log "watch: fatal-looking lines in Errors.log:"
        printf '%s\n' "$f"
        return 1
    fi
    return 0
}

ports_summary() {
    local out="" p
    for p in "$WORLD_PORT" "$AUTH_PORT" "$SOAP_PORT" 8085; do
        if port_listening "$p"; then out="$out $p=LISTEN"; else out="$out $p=down"; fi
    done
    printf '%s' "${out# }"
}

# ---- rollback ----------------------------------------------------------------

rollback() { # $1 = bak path, $2 = expected old md5, $3 = failing rc, $4 = reason
    local bak=$1 old_md5=$2 rc=$3 reason=${4:-unspecified failure} pid pstart
    echo
    log "ROLLBACK: reason: $reason (failing step exit code $rc)"
    log "ROLLBACK: restoring $bak"
    # cp straight onto a running binary fails with ETXTBSY; rename replaces the directory
    # entry atomically and the running process keeps its old inode.
    if ! cp -p "$bak" "$BIN.rollback.$$" || ! mv -f "$BIN.rollback.$$" "$BIN"; then
        rm -f "$BIN.rollback.$$"
        log "rollback copy failed"
        exit "$rc"
    fi

    local now_md5
    now_md5=$(md5sum "$BIN" | awk '{print $1}')
    if [ "$now_md5" != "$old_md5" ]; then
        log "ROLLBACK: md5 mismatch after copy (want $old_md5 got $now_md5)"
        exit "$rc"
    fi
    # the restored binary is no longer the build that was just installed: repin the
    # provenance files so .build-info always describes the binary that is running.
    write_build_info rolled-back "$(sha256_of "$BIN")" "$now_md5" "$(build_id "$BIN" || true)"
    stop_world || { log "rollback: could not stop the running process"; exit "$rc"; }
    start_world || { log "rollback: could not restart worldserver"; exit "$rc"; }
    pid=$(worldserver_pid || true)
    pstart=$(ps -o lstart= -p "${pid:-0}" 2>/dev/null || true)
    print_card "ROLLBACK OK (restored old binary)" "$BIN" "$now_md5" \
        "$(stat -c %s "$BIN" 2>/dev/null || echo '?')" "${pid:-?}" "${pstart:-?}" \
        "-" "restored $(basename "$bak")" "$(ports_summary)"
    log "rollback complete; exit $rc"
    exit "$rc"
}

# ---- preflight ---------------------------------------------------------------

preflight() {
    [ -d "$ACORE" ]  || die "$ACORE missing"
    [ -f "$BIN" ]    || die "$BIN missing"
    [ -d "$BUILD" ]  || die "$BUILD missing"
    command -v cmake  >/dev/null || die "cmake not found"
    command -v tmux   >/dev/null || die "tmux not found"
    command -v flock  >/dev/null || die "flock not found"
    [ -f "$BUILD/CMakeCache.txt" ] || die "$BUILD is not a configured build tree"
    local prefix free
    prefix=$(grep -E '^CMAKE_INSTALL_PREFIX:' "$BUILD/CMakeCache.txt" | cut -d= -f2-)
    [ "$prefix" = "$DIST" ] || die "install prefix is '$prefix', expected '$DIST' (refusing to install elsewhere)"
    free=$(df -P "$DIST" | awk 'NR==2 {print $4}')
    [ "${free:-0}" -gt 2097152 ] || die "less than 2 GiB free on the install filesystem ($free KiB)"
    # never run from inside the sessions this script is about to kill/restart
    if [ "$MODE" != status ] && [ -n "${TMUX:-}" ]; then
        local cur
        cur=$(tmux display-message -p '#S' 2>/dev/null || true)
        case "$cur" in
            world|auth) die "refusing to run inside tmux session '$cur' (this script restarts it); run from a plain ssh shell" ;;
        esac
    fi
    if tmux has-session -t "$SESSION" 2>/dev/null; then
        log "tmux session '$SESSION' exists (a deploy replaces it)"
    else
        log "no tmux session '$SESSION' (a deploy creates it)"
    fi
}

prune_backups() {
    local keep=$1 n=0 f
    for f in $(ls -1t "$DIST"/bin/worldserver.bak-* 2>/dev/null); do
        n=$((n + 1))
        if [ "$n" -gt "$keep" ]; then
            log "pruning old backup $f"
            rm -f -- "$f"
        fi
    done
}

status_mode() {
    preflight \
        && log "status mode: nothing will be changed"
    if ( exec 9>>"$LOCK"; flock -n 9; ) 2>/dev/null; then
        echo "lock: free"
    else
        echo "lock: HELD"
        report_lock_holder
    fi
    printf 'binary     %s  md5=%s  size=%s  mtime=%s\n' "$BIN" \
        "$(md5sum "$BIN" | awk '{print $1}')" "$(stat -c %s "$BIN")" \
        "$(date -u -d "@$(stat -c %Y "$BIN")" +%Y-%m-%dT%H:%M:%SZ)"
    printf 'artifact   %s  md5=%s\n' "$ARTIFACT" "$(md5sum "$ARTIFACT" 2>/dev/null | awk '{print $1}')"
    local bid_i bid_a
    bid_i=$(build_id "$BIN" || true)
    bid_a=$(build_id "$ARTIFACT" || true)
    printf 'build-id   installed=%s\n' "${bid_i:-none}"
    printf 'build-id   artifact =%s\n' "${bid_a:-none}"
    local bi=$DIST/bin/.build-info
    if [ -f "$bi" ]; then
        echo "build-info $bi"
        grep -E '^(state|written_at_utc|deploy_mode|source_is_git|main_branch|main_head|main_dirty_files|module_head|module_dirty_files|binary_build_id|binary_sha256)=' "$bi" \
            | sed 's/^/  /'
    else
        echo "build-info none: $bi missing (installed by hand, or before provenance was recorded)"
    fi
    if [ -n "${bid_i:-}" ] && [ -n "${bid_a:-}" ]; then
        echo "same build as installed? $([ "$bid_i" = "$bid_a" ] && echo YES || echo NO) (build-id)"
    else
        echo "same build as installed? unknown (build-id unavailable; md5 differs by design when patchelf rewrites the RPATH)"
    fi
    if pid=$(worldserver_pid); then
        echo "worldserver pid=$pid  $(ps -o lstart=,etime= -p "$pid" 2>/dev/null)"
    else
        echo "worldserver pid=none"
    fi
    echo "ports: $(ports_summary)"
    echo "backups: $(ls -1 "$DIST"/bin/worldserver.bak-* 2>/dev/null | wc -l) file(s)"
    local busy
    busy=$(ps -eo pid,etime,args 2>/dev/null \
        | grep -E 'cmake --build|gmake|ninja' | grep -v grep | head -3 || true)
    if [ -n "${busy:-}" ]; then
        echo "build/install in progress (older scripts do NOT take this lock):"
        printf '%s\n' "$busy" | sed 's/^/  /'
    else
        echo "build/install in progress: none (no cmake --build / gmake / ninja)"
    fi
    exit 0
}

# ---- main --------------------------------------------------------------------

case "$MODE" in
    status) status_mode ;;
esac

# acquire the lock first: everything below is destructive-ish
exec 9>>"$LOCK"
if ! flock -n 9; then
    report_lock_holder
    exit 3
fi
printf '%s\n' "$$" > "$OWNER"
trap 'rm -f "$OWNER"' EXIT

preflight
log "=== deploy start (mode=$MODE skip_build=$SKIP_BUILD jobs=$JOBS) ==="

DEPLOY_EPOCH=$(date +%s)
OLD_MD5=$(md5sum "$BIN" | awk '{print $1}')
OLD_SIZE=$(stat -c %s "$BIN")
BAK="$DIST/bin/worldserver.bak-$(utc)-${OLD_MD5:0:8}"

log "deploy t0 epoch=$DEPLOY_EPOCH"
log "current binary md5=$OLD_MD5 size=$OLD_SIZE"

if [ "$MODE" = dry-run ]; then
    log "dry-run plan:"
    echo "  1. build      : cmake --build $BUILD -j $JOBS --target worldserver   (unless --skip-build)"
    echo "  2. verify     : 'Built target worldserver' in build log"
    echo "  3. backup     : cp -p $BIN -> $BAK"
    echo "  4. install    : cmake --install $BUILD   (prefix $DIST)"
    echo "  5. verify     : install log names bin/worldserver AND build-id(installed) == build-id($ARTIFACT)"
    echo "  6. restart    : SIGINT worldserver, wait, tmux new-session -d -s $SESSION"
    echo "  7. watch      : process alive ${WAIT_SEC}s, port $WORLD_PORT listening, no crash backtrace"
    echo "  8. card       : md5/size/pid/start/ports/Errors.log delta/bots"
    log "dry-run: no lock contention, nothing built, installed or restarted"
    exit 0
fi

# 1. build
if [ "$SKIP_BUILD" = "1" ]; then
    log "[1/8] build skipped (--skip-build); installed artifact must already exist"
    [ -f "$ARTIFACT" ] || die "no build artifact at $ARTIFACT and --skip-build was given"
else
    log "[1/8] build: cmake --build $BUILD -j $JOBS --target worldserver"
    BUILDLOG="$LOGDIR/deploy-$(utc).build.log"
    rc=0
    cmake --build "$BUILD" -j "$JOBS" --target worldserver > "$BUILDLOG" 2>&1 || rc=$?
    if [ "$rc" -ne 0 ]; then
        log "build FAILED (rc=$rc), see $BUILDLOG and the last lines:"
        tail -30 "$BUILDLOG" || true
        exit 1
    fi
    log "build log: $BUILDLOG"
fi

# 2. verify build marker
log "[2/8] verify build output"
if [ "$SKIP_BUILD" = "1" ]; then
    log "verify skipped for --skip-build (no fresh build log)"
else
    if ! grep -qE 'Built target worldserver|Linking CXX executable worldserver' "$BUILDLOG"; then
        log "build log does not contain 'Built target worldserver'; tail:"
        tail -20 "$BUILDLOG" || true
        exit 1
    fi
    log "build marker OK: $(grep -E 'Built target worldserver' "$BUILDLOG" | tail -1)"
fi
[ -f "$ARTIFACT" ] || die "artifact $ARTIFACT missing after build"
NEW_MD5_EXPECT=$(md5sum "$ARTIFACT" | awk '{print $1}')
log "fresh artifact md5=$NEW_MD5_EXPECT"

# 3. backup the binary that is about to be replaced
log "[3/8] backup old binary -> $BAK"
cp -p "$BIN" "$BAK" || die "backup copy failed"
[ "$(md5sum "$BAK" | awk '{print $1}')" = "$OLD_MD5" ] || die "backup md5 mismatch"
log "backup verified: $(basename "$BAK") ($(stat -c %s "$BAK") bytes)"
prune_backups "$KEEP_BAKS"

# 4. install
log "[4/8] install: cmake --install $BUILD (prefix $DIST)"
INSTALLLOG="$LOGDIR/deploy-$(utc).install.log"
rc=0
cmake --install "$BUILD" > "$INSTALLLOG" 2>&1 || rc=$?
if [ "$rc" -ne 0 ]; then
    log "install FAILED (rc=$rc), see $INSTALLLOG:"
    tail -20 "$INSTALLLOG" || true
    rollback "$BAK" "$OLD_MD5" 4 "cmake --install exited non-zero"
fi
log "install log: $INSTALLLOG"

# 5. verify the install delivered the fresh build
#    Byte equality with the build artifact cannot be required: cmake --install runs patchelf
#    and rewrites the RPATH in the installed ELF, so md5/sha256 differ by design. The GNU
#    build-id is stamped from the object code and survives the RPATH rewrite, so it is the
#    identity that actually proves the installed file is the fresh build.
log "[5/8] verify installed binary"
NEW_MD5=$(md5sum "$BIN" | awk '{print $1}')
NEW_SIZE=$(stat -c %s "$BIN")
NEW_SHA=$(sha256_of "$BIN")
if ! install_wrote_binary "$INSTALLLOG"; then
    # An install over a byte-identical binary is a no-op: cmake -E copy_if_different skips the
    # copy, so the log carries no Installing line for worldserver. That is not a failure when the
    # installed file already is the fresh artifact -- prove it with the build-id.
    BID_NOW=$(build_id "$BIN" || true)
    BID_FRESH=$(build_id "$ARTIFACT" || true)
    if [ -n "${BID_NOW:-}" ] && [ "${BID_NOW:-}" = "${BID_FRESH:-}" ]; then
        INSTALL_NOOP=1
        log "install was a no-op: installed binary already is the fresh artifact (build-id $BID_NOW)"
    else

        log "install log does not report writing $BIN (see $INSTALLLOG)"
        rollback "$BAK" "$OLD_MD5" 5 "install never wrote $BIN"
    fi

fi
BID_BIN=$(build_id "$BIN" || true)
BID_ART=$(build_id "$ARTIFACT" || true)
if [ -n "${BID_BIN:-}" ] && [ -n "${BID_ART:-}" ]; then
    if [ "$BID_BIN" != "$BID_ART" ]; then
        log "installed build-id $BID_BIN != artifact build-id $BID_ART"
        rollback "$BAK" "$OLD_MD5" 5 "installed binary is not the fresh build (build-id mismatch)"
    fi
    log "installed build-id matches the fresh artifact: $BID_BIN"
else
    log "build-id unavailable (readelf missing or no .note.gnu.build-id); falling back to the install log and sha256"
    if [ "$NEW_MD5" != "$NEW_MD5_EXPECT" ] && ! rpath_rewritten "$INSTALLLOG"; then
        log "installed md5 $NEW_MD5 != artifact md5 $NEW_MD5_EXPECT and the install log shows no RPATH rewrite"
        rollback "$BAK" "$OLD_MD5" 5 "installed bytes differ from the fresh build without an RPATH rewrite"
    fi
fi
if [ "$NEW_MD5" != "$NEW_MD5_EXPECT" ] && [ "${INSTALL_NOOP:-0}" = "1" ]; then
    log "installed md5 $NEW_MD5 differs from artifact md5 $NEW_MD5_EXPECT because the install was a no-op over a byte-identical binary (same build-id, no RPATH rewrite to perform)"
fi
if [ "$NEW_MD5" != "$NEW_MD5_EXPECT" ] && [ "${INSTALL_NOOP:-0}" != "1" ]; then

    if rpath_rewritten "$INSTALLLOG"; then
        log "installed md5 differs from the artifact by design: cmake --install rewrote the RPATH with patchelf (artifact md5=$NEW_MD5_EXPECT vs installed md5=$NEW_MD5, size $NEW_SIZE)"
    else
        log "installed md5 $NEW_MD5 differs from artifact md5 $NEW_MD5_EXPECT and no RPATH rewrite was logged"
        rollback "$BAK" "$OLD_MD5" 5 "installed bytes differ from the fresh build without an RPATH rewrite"
    fi
fi
printf '%s  %s\n' "$NEW_SHA" "$(basename "$BIN")" > "$DIST/bin/worldserver.installed.sha256"
log "installed sha256=$NEW_SHA recorded in $DIST/bin/worldserver.installed.sha256"
log "installed md5=$NEW_MD5 size=$NEW_SIZE (identity verified against the fresh artifact)"
write_build_info installed "$NEW_SHA" "$NEW_MD5" "$BID_BIN"

# 6. restart
log "[6/8] restart worldserver"
PRE_ERRS_LINES=$(errs_lines)
PRE_ERRS_SIZE=$(errs_size)
PRE_CRASH_MTIME=$(crash_mtime)
log "pre-restart snapshot: Errors.log=$PRE_ERRS_LINES line(s)/$PRE_ERRS_SIZE bytes, crash-log mtime=$PRE_CRASH_MTIME"
stop_world || rollback "$BAK" "$OLD_MD5" 6 "the running worldserver could not be stopped"
if ! start_world; then
    rollback "$BAK" "$OLD_MD5" 6 "the fresh binary did not start"
fi

# The stability watch measures the crash log from the instant the fresh process appeared, not from the pre-restart mtime. SIGINT shutdown
# writes a backtrace for the process being stopped, and that write lands between the pre-restart snapshot and the fresh start: on
# 2026-12-16 the shutdown backtrace of the old pid (mtime 05:41:20.259) was 2 s older than the fresh process (started 05:41:22), so the
# pre-restart comparison reported "written at 1s" for a deploy that was healthy and rolled it back. Only a write after this instant can
# belong to the fresh process. A crash inside the same second is still caught, because a crash also ends the process and the pid check in
# wait_stable returns first.
STABLE_SINCE=$(date +%s)

# 7. stability watch + crash/self-kill detection
log "[7/8] stability watch for ${WAIT_SEC}s"
if ! wait_stable "$STABLE_SINCE" "$PRE_ERRS_LINES" "$PRE_ERRS_SIZE"; then
    rollback "$BAK" "$OLD_MD5" 7 "stability watch failed (crash, exit, port down or fatal log line)"
fi

# 8. evidence card
log "[8/8] evidence"
NEW_PID=$(worldserver_pid)
PID_START=$(ps -o lstart= -p "$NEW_PID" 2>/dev/null | sed 's/^ *//' || echo '?')
ERRS_DELTA=$(no_new_errors "$PRE_ERRS_LINES" "$PRE_ERRS_SIZE")
INFO=$(server_info_probe || true)
BOTS=${INFO:-"unavailable"}
DB_ONLINE=$(db_online_count || true)
if [ -n "${DB_ONLINE:-}" ]; then
    BOTS="$BOTS (db characters.online=1: $DB_ONLINE)"
else
    BOTS="$BOTS | db: skipped"
fi
CARD_NOTE='"在线玩家" counts human sessions only, bots are not sessions (0 here); bot count = "世界中角色数"'
print_card "DEPLOY OK" "$BIN" "$NEW_MD5" "$NEW_SIZE" "$NEW_PID" "${PID_START:-?}" \
    "$ERRS_DELTA" "$BOTS" "$(ports_summary)"

log "deployed md5 $OLD_MD5 -> $NEW_MD5; backup kept at $(basename "$BAK")"
log "rollback command: cp -p $BAK $BIN && then restart (or rerun with --skip-build after restoring)"
log "=== deploy finished OK ==="
