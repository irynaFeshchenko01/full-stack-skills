#!/usr/bin/env bash
# Installs the skills with the `skills` CLI into a temporary home folder and
# compares the result with this checkout.
#
#   scripts/test-install.sh                  install from ./skills
#   scripts/test-install.sh <GitHub link>    install from GitHub, then also test check, update and remove
set -euo pipefail

cd "$(dirname "$0")/.."
source=${1:-./skills}

# Keep this version in sync with scripts/update-notifier.sh.
skills() { npx -y skills@1.12.2 "$@" </dev/null; }
fail() { echo "FAILED: $*" >&2; exit 1; }

# Without this, an empty submodule would match an equally empty installed copy.
if git submodule status | grep -q '^-'; then
  fail "submodules are not checked out. Run: git submodule update --init"
fi

# An empty SKILL.md is a placeholder, so it must not be installed.
expected=()
for file in skills/*/SKILL.md; do
  if [ -s "$file" ]; then expected+=("$(basename "$(dirname "$file")")"); fi
done

HOME=$(mktemp -d)
trap 'rm -rf "$HOME"' EXIT
export HOME DISABLE_TELEMETRY=1 NO_COLOR=1

compare() {
  local dir name
  for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    [ "$(ls "$dir" | sort)" = "$(printf '%s\n' "${expected[@]}" | sort)" ] ||
      fail "$dir should contain only: ${expected[*]}. It contains: $(ls "$dir" | xargs)"
    for name in "${expected[@]}"; do
      diff -r --exclude=.git "skills/$name" "$dir/$name/" || fail "$dir/$name differs from skills/$name"
    done
  done
}

echo "== Install from $source"
skills add "$source" --skill '*' -g -a claude-code -a codex -y
compare

if [ "$source" != ./skills ]; then
  echo "== Check and update"
  # Make the installed copies look old, and damage them so that update has something to restore.
  node -e '
    const fs = require("fs");
    const [file] = process.argv.slice(1);
    const lock = JSON.parse(fs.readFileSync(file, "utf8"));
    for (const skill of Object.values(lock.skills)) skill.skillFolderHash = "0".repeat(40);
    fs.writeFileSync(file, JSON.stringify(lock));
  ' "$HOME/.agents/.skill-lock.json"
  for name in "${expected[@]}"; do echo old > "$HOME/.agents/skills/$name/SKILL.md"; done

  # `skills check` exits with 1 when it finds updates.
  result=$(skills check -g --json || true)
  [ "$(grep -c '"status": "outdated"' <<<"$result")" = "${#expected[@]}" ] ||
    fail "check did not report every skill as outdated: $result"
  skills update -g -y
  compare

  echo "== Remove"
  skills remove -g "${expected[@]}" -y
  for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    [ -z "$(ls "$dir" 2>/dev/null)" ] || fail "$dir is not empty after remove"
  done
fi

echo "OK: ${expected[*]}"
