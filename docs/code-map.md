# Code map

One page: what lives where. Line numbers are approximate (2026-12-30); search the name. Update when a version closes.

## Server (`server/src`, Node + TypeScript, SQLite)
| Where | What |
|---|---|
| `main.ts` | entry point: HTTP, WebSocket upgrade, start and stop |
| `config/index.ts` | every setting and its default; `config/paths.ts` repo root |
| `routes/index.ts` (1,150) | all API handlers. Route table 59-175, auth 196, admin 290, preferences 309, dashboard and history 331, vault and report 515, content 602, progress and format 645, snapshots 739, run/submit 803, mock exams 985 |
| `routes/run-socket.ts`, `routes/terminal.ts` | live run output; Rust terminal (PTY) |
| `middleware/http.ts` | error shape, session lookup, login limiter |
| `repositories/index.ts` | the only place with SQL, except the read-only `services/admin.ts` |
| `db/index.ts`, `db/migrations/*.sql` | connection, migration runner, 001-007 |
| `services/admin.ts` | admin totals, students, server samples (`var/metrics`, 31 days) |
| `services/exercises.ts` | loads `content/<lang>/` at startup |
| `services/{auth,exams,marks,preferences}.ts` | sign-in, exam selection, weights, account preferences |
| `services/runs.ts` | adapter from routes to the runner |

### Runner (`services/runner`)
- `dispatcher.ts` one global queue and cooldowns; `settings.ts` env settings; `types.ts` shared shapes.
- `rust.ts` one warm container per student, always local Docker, volume `rc-work-<user>`; idle reap and the 6-hourly `target/` sweep (D49).
- `go.ts`, `js.ts`, `java.ts` one job per container through `ephemeral.ts`, or Cloud Run through `cloudrun.ts` (`RUNNER_BACKEND=cloudrun`, production).
- `docker-stream.ts` Docker helpers; `legacy.ts` facade for the older Rust routes and the terminal.

## Web (`web/src`, React + Vite)
| Where | What |
|---|---|
| `App.tsx` (2,100) | `SignedIn` 183, `Login` 322, `Workbench` 430-1743 (editor, tree, output), small helpers after it, `ExamBar` 2008 |
| `components/Admin.tsx` (2,230) | usage charts 75-480, `OnlineNow` 483, `Users` 691, `UserProfile` 1048, server charts 1431-1590, tabs and page 1595-end |
| `components/` | one file per view or widget: Dashboard, Exams, History, Vault, Settings, Terminal, CommandPalette, ... |
| `lib/api.ts` | all API types and calls |
| `lib/route.ts` | URL parsing and browser history |
| `lib/diagnostics/`, `lib/lint/` | compiler and test output parsing per language; editor hints |
| `styles.css` | theme variables and global styles |

## Content and images
- `content/<lang>/exercises/<slug>/`: README, `meta.json` (marks, level), starter, solution, tests. Rules: `content/README.md`.
- `docker/runner*` runner images; `docker/cloudrun`, `docker/runner-java/cloudrun` Cloud Run wrappers.

## Tests and tools
- `server/tests/unit`, `server/tests/integration/api.test.ts` (node:test); `web/tests` (vitest). Run: `make test-brief`.
- `tools/parity.ts` solution passes and starter fails (`make parity LANG=.. ONLY=..`); `tools/java-*` Java checks.

## Deploy
- `make deploy-light` code only; `make deploy` full, with images. Scripts in `scripts/deploy/`, unit and nginx in `deploy/`.
- `scripts/lib/common.sh` env loading and SSH through the IAP tunnel (public port 22 is closed).
- On the VM: app in `~/checkpoints`, Node in `/opt/node20/bin`, database `var/db/app.db`, settings `/etc/checkpoints/runtime.env`.
