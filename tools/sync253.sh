#!/usr/bin/env bash
#
# Make the 253 test box run this repository, not an older hand-copied tree.
#
# The box keeps a real git checkout at /home/wow/acore/src whose HEAD must
# always be a commit of this repository. Module repositories that live beside
# us in modules/ (ignored by the root .gitignore, each its own git repo) are
# shipped as git archive tarballs, because the root history does not contain
# them.
#
#   tools/sync253.sh              sync sources only (no build, no restart)
#   tools/sync253.sh --deploy     sync, then run tools/deploy253.sh (build +
#                                 install + restart + watch) inside that tree
#
# Safety, in this order:
#   - a remote HEAD this clone lacks, or one that is not an ancestor of the
#     local commit, aborts the run: the box holds work the repository does not,
#     and that work has to come back before anything is overwritten;
#   - changed files on the box become a patch plus a file tarball in
#     /home/wow/acore/backups and are then stashed, so nothing is lost quietly;
#   - the box keeps data/sql out of its work tree (a sparse checkout) and a hard
#     reset deletes it: it is archived into the same backup directory first, then
#     re-materialised from the synced commit, so the database updater reads the
#     repository SQL instead of a stale hand-copied tree;
#   - module trees are moved into that backup directory before replacement;
#   - the deploy step runs only inside the synced tree, through the normal
#     deploy253.sh lock, build, install and restart path.
#
# The box needs no outbound network: everything travels over ssh. Key-based
# authentication is expected, so a password prompt fails fast instead of hanging.

set -euo pipefail

HOST=${SYNC253_HOST:-wow@10.10.10.253}
REMOTE_SRC=${SYNC253_SRC:-/home/wow/acore/src}
REMOTE_BACKUPS=${SYNC253_BACKUPS:-/home/wow/acore/backups}
DEPLOY=0
for arg in "$@"; do
    case "$arg" in
        --deploy) DEPLOY=1 ;;
        -h|--help) sed -n "2,23p" "$0" | sed "s/^# \{0,1\}//"; exit 0 ;;
        *) echo "unknown argument: $arg" >&2; exit 2 ;;
    esac
done

cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
UTS=$(date -u +%Y%m%dT%H%M%SZ)

SSH="ssh -n -o BatchMode=yes -o StrictHostKeyChecking=accept-new"
cp_to() { scp -q -o BatchMode=yes -o StrictHostKeyChecking=accept-new "$1" "$HOST:$2"; }
remote() { $SSH "$HOST" "$@"; }

log() { printf '[%s] %s\n' "$(date -u +%H:%M:%SZ)" "$*"; }
die() { printf '[%s] sync253: %s\n' "$(date -u +%H:%M:%SZ)" "$*" >&2; exit 1; }

LOCAL_HEAD=$(git rev-parse HEAD)
LOCAL_BRANCH=$(git rev-parse --abbrev-ref HEAD)
log "local $LOCAL_BRANCH@${LOCAL_HEAD:0:10}"

REMOTE_HEAD=$(remote "git -C '$REMOTE_SRC' rev-parse HEAD") || die "cannot read $REMOTE_SRC on $HOST"
log "remote HEAD ${REMOTE_HEAD:0:10}"

git cat-file -e "$REMOTE_HEAD^{commit}" 2>/dev/null ||
    die "the box has commit ${REMOTE_HEAD:0:10} this clone does not; bring that work back first"
git merge-base --is-ancestor "$REMOTE_HEAD" "$LOCAL_HEAD" ||
    die "the box HEAD is not an ancestor of $LOCAL_BRANCH; syncing would drop its work"

if [ "$REMOTE_HEAD" = "$LOCAL_HEAD" ]; then
    log "sources already at ${LOCAL_HEAD:0:10}"
else
    git bundle create "$TMP/main.bundle" "$LOCAL_BRANCH" --not "$REMOTE_HEAD" >/dev/null
    log "bundle $(du -h "$TMP/main.bundle" | cut -f1)"
    cp_to "$TMP/main.bundle" "/tmp/sync253-main-$UTS.bundle"
    # Quoted heredoc: every $ in this script is expanded on the box, not here.
    # The values travel through the environment so nothing has to be pasted in.
    cat > "$TMP/apply.sh" <<'APPLY'
#!/bin/bash
set -euo pipefail
cd "$SYNC_SRC"
B="$SYNC_BACKUPS"
UTS="$SYNC_UTS"
BRANCH="$SYNC_BRANCH"
mkdir -p "$B"
git status --porcelain > "$B/pre-sync-status-$UTS.txt"
git diff --output="$B/pre-sync-local-$UTS.patch"
git status --porcelain | awk '{print $2}' | grep -v '^$' > /tmp/pre-sync-files.txt || true
tar -czf "$B/pre-sync-local-files-$UTS.tar.gz" -T /tmp/pre-sync-files.txt 2>/dev/null || true
tar -czf "$B/pre-sync-data-sql-$UTS.tar.gz" data/sql 2>/dev/null || true
if [ -s /tmp/pre-sync-files.txt ]; then
    git stash push -u -m "pre-sync local mods $UTS" || true
fi
git fetch "/tmp/sync253-main-$UTS.bundle" "$BRANCH"
git checkout -f -B main FETCH_HEAD
if grep -q "!/data/sql/" .git/info/sparse-checkout 2>/dev/null; then
    git archive HEAD data/sql | tar -x -C .
    echo "restored data/sql from the synced commit: $(find data/sql -type f | wc -l) files"
fi
echo "HEAD=$(git rev-parse HEAD)"
git status --porcelain | head -5
APPLY
    cp_to "$TMP/apply.sh" "/tmp/sync253-apply-$UTS.sh"
    remote "env SYNC_SRC='$REMOTE_SRC' SYNC_BACKUPS='$REMOTE_BACKUPS' SYNC_UTS='$UTS' SYNC_BRANCH='$LOCAL_BRANCH' bash /tmp/sync253-apply-$UTS.sh"
fi

REMOTE_AFTER=$(remote "git -C '$REMOTE_SRC' rev-parse HEAD")
[ "$REMOTE_AFTER" = "$LOCAL_HEAD" ] || die "remote HEAD is ${REMOTE_AFTER:0:10}, expected ${LOCAL_HEAD:0:10}"

# Module repositories are outside the root history, so they travel as archives.
MODULE_NAMES=""
for dir in modules/*/; do
    [ -e "${dir}.git" ] || continue
    name=$(basename "$dir")
    MODULE_NAMES="$MODULE_NAMES $name"
    git -C "$dir" archive --format=tar.gz -o "$TMP/$name.tar.gz" HEAD
    cp_to "$TMP/$name.tar.gz" "/tmp/sync253-$name-$UTS.tar.gz"
    log "module $name $(du -h "$TMP/$name.tar.gz" | cut -f1)"
done
if [ -n "$MODULE_NAMES" ]; then
    cat > "$TMP/modules.sh" <<'MODULES'
#!/bin/bash
set -euo pipefail
cd "$SYNC_SRC/modules"
B="$SYNC_BACKUPS/old-modules-$SYNC_UTS"
mkdir -p "$B"
for name in $SYNC_MODULES; do
    tar="/tmp/sync253-$name-$SYNC_UTS.tar.gz"
    [ -f "$tar" ] || continue
    if [ -d "$name" ]; then mv "$name" "$B/$name"; fi
    mkdir "$name"
    tar -xzf "$tar" -C "$name"
    echo "module $name replaced"
done
MODULES
    cp_to "$TMP/modules.sh" "/tmp/sync253-modules-$UTS.sh"
    remote "env SYNC_SRC='$REMOTE_SRC' SYNC_BACKUPS='$REMOTE_BACKUPS' SYNC_UTS='$UTS' SYNC_MODULES='$MODULE_NAMES' bash /tmp/sync253-modules-$UTS.sh"
fi

log "sources synced to ${LOCAL_HEAD:0:10}"

if [ "$DEPLOY" = "1" ]; then
    log "deploying (build + install + restart)"
    remote "cd '$REMOTE_SRC' && nohup setsid bash tools/deploy253.sh > '$REMOTE_BACKUPS/deploy-sync-$UTS.log' 2>&1 < /dev/null & sleep 3; tail -3 '$REMOTE_BACKUPS/deploy-sync-$UTS.log'"
    log "deploy log: $REMOTE_BACKUPS/deploy-sync-$UTS.log"
else
    log "sources on the box are now ${LOCAL_HEAD:0:10}; pass --deploy to build, install and restart"
fi
