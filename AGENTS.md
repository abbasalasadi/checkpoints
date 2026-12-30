# Checkpoint — Agent Entry

Read this first, whatever tool you are. A tool that wants its own instruction file gets a one-line file pointing here.

## Read, in order
1. `/home/abbas/Documents/project_manager/INDEX.md` — then load only the files it names for this project's profile, at levels up to the current version.
2. `docs/handoff.md` — the exact next action.
3. `docs/status.md` — what is done, running, blocked; current claims.
4. `docs/release.md` — the current version: the only scope.
5. `docs/code-map.md` — what lives where. Read it before searching the code.

Only when planning a version: `docs/versions.md`. Search, never read whole: `docs/decisions.md`, `docs/00_requirements/`, `docs/01_design/`, `docs/audits/`, `docs/releases/`.

## Token economy
Follow `/home/abbas/Documents/project_manager/procedures/token-economy.md` (owner-approved, 2026-12-30). In this project:
- Main chat: Opus 5.6, `low`. Sub-agents: Sonnet 5.6, `low` (`medium` for real implementation); one small task, exact files and lines in the brief, no forks.
- Tests: `make test-brief` (30-line result; `PART=server|web`, `FILE=` to rerun one file). Search `var/test/*.log`, never print it.
- Runs over 5 minutes (parity, runner images, full deploy): start detached, write a result file, end the turn.
- Read line ranges, not whole files; `App.tsx`, `Admin.tsx`, `routes/index.ts` are over 1,000 lines.
- Update `docs/code-map.md` when a version closes.

## Scope test
Before every task: **"Is it in `docs/release.md`?"** If not, do not do it. A new idea goes as one line into `docs/versions.md` (right version) or `docs/later.md`; keep going.

## Laptop and VMs
If it computes (test suites, builds, whole-tree linters, data, training), run it on the project's assigned VM through `make send / verify / run / fetch / clean-task` in `/home/abbas/Documents/project_manager`. If it coordinates, decides, commits or deploys, keep it on the laptop. `clean-task` always runs. Details: `/home/abbas/Documents/project_manager/procedures/compute-delegation.md`.

## Asking the manager
Only this project's **main chat** talks to the manager; sub-agents never do. Use the blocks in `/home/abbas/Documents/project_manager/procedures/working-with-the-manager.md` for machines, ports, problems and releases. This project works alone: it never contacts, tracks or mentions other projects, reads only the shared library, and ignores any session other than the manager and the owner.

## Every change
- Claim your step in `docs/status.md` before starting; clear it when done.
- Run the pre-commit secret scan; never commit `.env*`, `secrets/`, keys or `var/`. Never print a secret value.
- Finish with the result check (`procedures/result-check.md`) and its line in the status.
- Update `docs/status.md`, then **commit and push** (laptop, main chat only).
- Overwrite `docs/handoff.md` at the end of every session.

## Project specifics
Checkpoint tester: Go, JavaScript, Rust, Java. Browser-based exercises for reboot01 students. Deployed at checkpoint.appsyss.com (the old go-/js-/rust- addresses forward there).
