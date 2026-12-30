# Handoff — 2026-12-30

V4 (v4.0) live at checkpoint.appsyss.com; it replaced the three old sites. Data merged 2026-11-05; old subdomains forwarded by DNS (Squarespace, 301).
Old apps fully removed from the production VM on 2026-11-10; archive on the laptop in var/archive/ (git-ignored).
Current release: V5 + D49 live (Rust target/ cleanup, 6-hourly). Deploy goes through the IAP tunnel. Project paused.
Next (when resumed): pick the next version from docs/versions.md with the owner. First VM run: `make test-brief` in full once (its type-check steps are untested; single test files were checked on 2026-12-30). Small leftover: remove the obsolete legacy-* make targets and scripts.
