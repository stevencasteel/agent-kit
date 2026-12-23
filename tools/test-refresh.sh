#!/bin/sh
# Exercise a disposable project against local Git repositories only.
set -eu
cd "$(dirname "$0")"
base=$(mktemp -d)
base=$(cd "$base" && pwd -P)
export GIT_ALLOW_PROTOCOL=file
export GIT_AUTHOR_NAME=Test GIT_AUTHOR_EMAIL=test@example.invalid
export GIT_COMMITTER_NAME=Test GIT_COMMITTER_EMAIL=test@example.invalid
mkdir "$base/tools"
sed "s|https://github.com/stevencasteel/|file://$base/|" refresh-kits.mjs > "$base/tools/refresh-kits.mjs"
cd "$base"
for name in agent-kit design-kit; do
    git init -q -b main "$name.git"
    echo start > "$name.git/START.md"
    git -C "$name.git" add START.md
    git -C "$name.git" commit -qm initial
done
refresh() { node tools/refresh-kits.mjs; }
refresh
test "$(refresh | grep -c cached)" -eq 2
stamp=kits/design-kit/.git/design-kit-last-refresh
echo updated > design-kit.git/START.md
git -C design-kit.git commit -qam update
echo "$(($(date +%s) - 86400))" > "$stamp"
refresh
grep -q updated kits/design-kit/START.md
echo bad > "$stamp"
mv design-kit.git offline
if refresh 2>err; then exit 1; fi
grep -q 'Fetch failed' err
test "$(cat "$stamp")" = bad
mv offline design-kit.git
echo edit >> kits/agent-kit/START.md
if refresh 2>err; then exit 1; fi
grep -q 'modified checkout' err
grep -q edit kits/agent-kit/START.md
test "$(cat "$stamp")" != bad
git -C kits/agent-kit commit -qam local
echo 0 > kits/agent-kit/.git/agent-kit-last-refresh
if refresh 2>err; then exit 1; fi
grep -q 'Local history preserved' err
echo "Refresh checks passed in $base"
