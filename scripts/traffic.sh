#!/usr/bin/env sh
set -eu

REPO="${1:-miguelabrador1414-commits/openreplica}"
OUT="${TRAFFIC_FILE:-traffic.log}"

if ! command -v gh >/dev/null 2>&1; then
  printf '%s\n' "gh is required to read GitHub traffic." >&2
  exit 1
fi

DATE=$(date -u +%Y-%m-%dT%H:%M:%SZ)

VIEWS=$(gh api "repos/$REPO/traffic/views" --jq '"views total=\(.count) uniques=\(.uniques)"')
CLONES=$(gh api "repos/$REPO/traffic/clones" --jq '"clones total=\(.count) uniques=\(.uniques)"')
REFS=$(gh api "repos/$REPO/traffic/popular/referrers" --jq '[.[] | .referrer + " (" + (.count|tostring) + ")"] | join(", ")')
PATHS=$(gh api "repos/$REPO/traffic/popular/paths" --jq '[.[] | .path + " (" + (.count|tostring) + ")"] | join(", ")')

LINE="$DATE | $VIEWS | $CLONES | refs: ${REFS:-none} | paths: ${PATHS:-none}"
printf '%s\n' "$LINE" | tee -a "$OUT"
