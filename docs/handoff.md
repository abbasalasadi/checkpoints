# Handoff — 2026-11-10

V4 (v4.0) live at checkpoint.appsyss.com; it replaced the three old sites. Data merged 2026-11-05; old subdomains forwarded by DNS (Squarespace, 301).
Old apps fully removed from the production VM on 2026-11-10; archive on the laptop in var/archive/ (git-ignored).
Current release: V5 + D49 live (Rust target/ cleanup, 6-hourly). Deploy goes through the IAP tunnel. Project paused.
Next (when resumed): pick the next version from docs/versions.md with the owner. Small leftovers: remove the obsolete legacy-* make targets and scripts; maintenance page redesigned (installed on the VM, shows at the next deploy).
