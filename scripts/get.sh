#!/usr/bin/env sh
set -eu

REPO="https://github.com/miguelabrador1414-commits/openreplica.git"
TMP="${TMPDIR:-/tmp}/openreplica-install.$$"

cleanup() {
  rm -rf "$TMP"
}
trap cleanup EXIT INT TERM

if ! command -v git >/dev/null 2>&1; then
  printf '%s\n' "git is required to install OpenReplica." >&2
  exit 1
fi

if ! git clone --depth 1 "$REPO" "$TMP" >/dev/null 2>&1; then
  printf '%s\n' "Could not clone $REPO" >&2
  exit 1
fi

sh "$TMP/scripts/install.sh" "$@"
