#!/usr/bin/env bash
# Rebuild resources/ and the README index from https://skaleagents.com/resources.md.
set -euo pipefail
cd "$(dirname "$0")/.."
base=https://skaleagents.com
tmp=$(mktemp -d)
curl -fsS "$base/resources.md" -o "$tmp/index.md"
grep -o -E "$base/resources/[a-z0-9-]+\.md" "$tmp/index.md" | sort -u > "$tmp/urls.txt"
count=$(wc -l < "$tmp/urls.txt")
[ "$count" -ge 10 ] || { echo "only $count resources found, refusing to sync" >&2; exit 1; }
mkdir -p "$tmp/resources"
: > "$tmp/list.txt"
while read -r u; do
  slug=$(basename "$u" .md)
  { printf '<!-- Mirror of %s/resources/%s . The site is canonical. -->\n\n' "$base" "$slug"; curl -fsS "$u"; } > "$tmp/resources/$slug.md"
  title=$(sed -n '3p' "$tmp/resources/$slug.md" | sed 's/^# //')
  summary=$(sed -n '5p' "$tmp/resources/$slug.md")
  echo "- [$title](resources/$slug.md): $summary" >> "$tmp/list.txt"
done < "$tmp/urls.txt"
head=$(sed -n '1,/^## Resources$/p' README.md)
tail=$(sed -n '/^## Related$/,$p' README.md)
rm -rf resources && mv "$tmp/resources" resources
printf '%s\n\n%s\n\n%s\n' "$head" "$(cat "$tmp/list.txt")" "$tail" > README.md
rm -rf "$tmp"
