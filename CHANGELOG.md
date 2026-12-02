# Changelog

All notable changes to OpenReplica are documented in this file. The format
follows Keep a Changelog and the project uses semantic versioning.

## [1.0.0] - 2026-12-01

### Added

- Eleven opencode-native phase skills with evidence gates.
- `replica` CLI (standard library only) with init, status, mark, gate, doctor,
  capture, extract, imgdiff, parity, contrast, sweep, reviews and listing
  commands.
- Global and per-project installer.
- Pipe-safe bootstrap `scripts/get.sh` for `curl | sh` installs.
- PyPI package `openreplica`, published from GitHub Actions through Trusted
  Publishing; `pip install openreplica` installs the CLI.
- Spanish guides under `docs/es/`.
- GitHub Actions test workflow.

### Notes

- Forked from The Replica skill by Jake Schincariol. MIT. See LICENSE and
  NOTICE.
