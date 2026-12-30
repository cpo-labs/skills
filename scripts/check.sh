#!/usr/bin/env bash
# Checks every skill's frontmatter and that install.sh copies them all.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
fail=0
for dir in skills/*/; do
  name="$(basename "$dir")"
  file="$dir/SKILL.md"
  [ "$(head -n 1 "$file")" = "---" ] || { echo "$name: no frontmatter"; fail=1; }
  grep -qx "name: $name" "$file" || { echo "$name: name does not match the folder"; fail=1; }
  length="$(sed -n 's/^description: //p' "$file" | head -n 1 | wc -m | tr -d ' ')"
  if [ "$length" -lt 40 ] || [ "$length" -gt 1024 ]; then
    echo "$name: description has $length characters"; fail=1
  fi
  grep -q "skills/$name/SKILL.md" README.md || { echo "$name: missing in README"; fail=1; }
done
home="$(mktemp -d)"
HOME="$home" ./install.sh > /dev/null
diff -r skills "$home/.claude/skills" || fail=1
HOME="$home" ./install.sh | grep -q '^added' && { echo "second install overwrote a skill"; fail=1; }
[ "$fail" = 0 ] && echo "All skills are valid."
exit "$fail"
