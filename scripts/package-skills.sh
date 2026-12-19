#!/usr/bin/env bash
# Zip every skill in skills/ into dist/<name>.zip, ready to upload in
# Claude → Settings → Capabilities → Skills (so Claude Duet can use it too).
# Usage: ./scripts/package-skills.sh            all skills
#        ./scripts/package-skills.sh x-reach    one skill
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"
cd "$root/skills"

names=("$@")
if [ ${#names[@]} -eq 0 ]; then
  names=(*/)
fi

for name in "${names[@]}"; do
  name="${name%/}"
  if [ ! -f "$name/SKILL.md" ]; then
    echo "skip: $name has no SKILL.md" >&2
    continue
  fi
  rm -f "$root/dist/$name.zip"
  zip -qr "$root/dist/$name.zip" "$name"
  echo "dist/$name.zip"
done
