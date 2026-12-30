# Checkpoints — Status

As of: 2026-12-30 · Version: V5 (tag v5.0) + D49 live · Paused · Run mode: economy
Keep this file under 60 lines: when a version closes, move its lines to `docs/releases/status-history.md`.

## Claims
| Step | Agent / role | Since | Branch / worktree |
|---|---|---|---|
| (none) | | | |

## Done (current version)
- V5 Admin view (D36-D48) deployed 2026-11-10, tagged v5.0.
- D49 Rust build-cache cleanup deployed 2026-12-28: 33 GB freed, runs every 6 h.
- 2026-12-30 Token-economy standard applied: code map, `make test-brief`, short status, AGENTS.md rules. Docs and tooling only, no deploy.

## Running
- (none)

## Blocked
- (none)

## Needed from the owner
1. **Leaked secrets in the reference repos:** `/home/abbas/Documents/js-checkpoints`, `/home/abbas/Documents/go-checkpoints` and `/home/abbas/Documents/rust` have `.env` and `.env.vm` tracked in git (Go's STATUS.md says the only secret there is `SESSION_SIGNING_KEY`, which the new app does not use). Rotate every key in them, then remove them from git and its history (about 20 minutes). Not touched by this project.

## Facts
- Local `.env` and production `.env.vm`: cooldowns 15/60 (D19). DEV_LOGIN off in both.
- lan_vm1 is the test machine; ask the manager before a new period of use.
