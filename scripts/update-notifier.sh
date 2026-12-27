#!/bin/bash
# Shows a macOS notification when installed skills from this repo have a newer version.
#
#   scripts/update-notifier.sh install      check every day at 10:00
#   scripts/update-notifier.sh check        check now
#   scripts/update-notifier.sh uninstall    stop checking, and remove the installed files
set -euo pipefail

repo=irynaFeshchenko01/full-stack-skills
label=com.full-stack-skills.update-notifier
dir="$HOME/Library/Application Support/full-stack-skills"
plist="$HOME/Library/LaunchAgents/$label.plist"

log() { echo "$(date '+%Y-%m-%d %H:%M') $*"; }

notify() {
  osascript -e 'on run argv' \
    -e 'display notification (item 1 of argv) with title "Full-stack skills"' \
    -e 'end run' "$1" >/dev/null
}

check() {
  if ! command -v npx >/dev/null || ! command -v node >/dev/null; then
    log "Node.js was not found. Run install again."
    notify "Can't check for updates: Node.js has moved. Run scripts/update-notifier.sh install again."
    return
  fi

  # Pinned, because it runs unattended. Keep in sync with scripts/test-install.sh.
  # It exits with 1 when it finds updates, so the output decides what happened.
  local json names
  json=$(DISABLE_TELEMETRY=1 npx -y skills@1.12.2 check -g --source "$repo" --json </dev/null 2>/dev/null) || true

  if ! names=$(node -e '
    const skills = JSON.parse(process.argv[1]);
    const failed = skills.some((s) => s.status === "failed");
    const outdated = skills.filter((s) => s.status === "outdated").map((s) => s.name);
    if (failed && !outdated.length) process.exit(1);
    console.log(outdated.join(" "));
  ' "$json" 2>/dev/null); then
    log "The check failed. You may be offline."
    return
  fi

  if [ -z "$names" ]; then
    log "No updates."
  else
    log "Updates available: $names. Run: npx skills update -g $names"
    notify "Updates available: $names. Run: npx skills update -g $names"
  fi
}

stop() { launchctl bootout "gui/$UID/$label" 2>/dev/null || true; }

install() {
  local npx
  npx=$(command -v npx) || { echo "Install Node.js 22.20 or later first." >&2; exit 1; }

  mkdir -p "$dir" "$(dirname "$plist")"
  cp "$0" "$dir/update-notifier.sh"

  # launchd does not load nvm, so PATH includes the folder where npx is now.
  cat >"$plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$label</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>$dir/update-notifier.sh</string>
    <string>check</string>
  </array>
  <key>EnvironmentVariables</key>
  <dict><key>PATH</key><string>$(dirname "$npx"):/usr/bin:/bin:/usr/sbin:/sbin</string></dict>
  <key>StartCalendarInterval</key>
  <dict><key>Hour</key><integer>10</integer><key>Minute</key><integer>0</integer></dict>
  <key>StandardOutPath</key><string>$dir/check.log</string>
  <key>StandardErrorPath</key><string>$dir/check.log</string>
</dict>
</plist>
EOF
  plutil -lint -s "$plist"

  stop
  launchctl bootstrap "gui/$UID" "$plist"
  notify "Notifications are on. Skills are checked every day at 10:00."
  echo "On: skills are checked every day at 10:00. Log: $dir/check.log"
  echo "If you saw no notification, allow Script Editor in System Settings > Notifications."
}

uninstall() {
  stop
  rm -f "$plist" "$dir/update-notifier.sh" "$dir/check.log"
  rmdir "$dir" 2>/dev/null || true
  echo "Off: skills are no longer checked."
}

if [ "$(uname)" != Darwin ]; then
  echo "This script only works on macOS." >&2
  exit 1
fi

case "${1:-}" in
  install | check | uninstall) "$1" ;;
  *)
    echo "Usage: $0 install | check | uninstall" >&2
    exit 1
    ;;
esac
