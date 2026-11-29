#!/usr/bin/env bash
# Regenerate the tools table in README.md from home/.chezmoidata/tools.toml.
# Descriptions come from the GitHub repo unless overridden in tools.toml.
# Only the text between the BEGIN_TOOLS / END_TOOLS markers is rewritten.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
README="$ROOT/README.md"
BEGIN='<!-- BEGIN_TOOLS -->'
END='<!-- END_TOOLS -->'

for cmd in chezmoi jq gh perl awk; do
  command -v "$cmd" >/dev/null 2>&1 || { echo "update-readme: missing $cmd" >&2; exit 1; }
done
grep -qxF "$BEGIN" "$README" && grep -qxF "$END" "$README" \
  || { echo "update-readme: markers not found in README.md" >&2; exit 1; }

tools="$(chezmoi --source "$ROOT" execute-template '{{ .tools | toJson }}')"

table="$(mktemp)"
out="$(mktemp)"
trap 'rm -f "$table" "$out"' EXIT

{
  echo '| Tool | Repo | Description |'
  echo '|---|---|---|'
  while IFS= read -r t; do
    name="$(jq -r '.name' <<<"$t")"
    repo="$(jq -r '.repo' <<<"$t")"
    path="$(jq -r '.path // ""' <<<"$t")"
    desc="$(jq -r '.description // ""' <<<"$t")"
    url="https://github.com/$repo"
    [ -n "$path" ] && url="$url/$path"
    if [ -z "$desc" ]; then
      desc="$(gh api "repos/$repo" --jq '.description')" \
        || { echo "update-readme: could not fetch description for $repo" >&2; exit 1; }
      # drop emoji/non-ASCII and surrounding whitespace
      desc="$(printf '%s' "$desc" | perl -pe 's/[^\x00-\x7F]//g; s/^\s+|\s+$//g')"
    fi
    desc="${desc//|/\\|}"
    echo "| $name | [$repo]($url) | $desc |"
  done < <(jq -c '.[]' <<<"$tools")
} >"$table"

awk -v b="$BEGIN" -v e="$END" -v f="$table" '
  $0 == b { print; while ((getline l < f) > 0) print l; skip = 1; next }
  $0 == e { skip = 0 }
  !skip   { print }
' "$README" >"$out"

if cmp -s "$out" "$README"; then
  echo "update-readme: README.md already up to date"
else
  cat "$out" >"$README"
  echo "update-readme: README.md updated"
fi
