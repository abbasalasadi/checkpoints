# Handoff — 2026-11-10

V4 (v4.0) live at checkpoint.appsyss.com; it replaced the three old sites. Data merged 2026-11-05; old subdomains forwarded by DNS (Squarespace, 301).
Old apps fully removed from the production VM on 2026-11-10; archive on the laptop in var/archive/ (git-ignored).
Current release: V5 (v5.0) live. D49 Rust target/ cleanup committed and tested, NOT deployed: next is the owner's go, then make deploy-light at a quiet hour; first sweep runs 2 min after the restart and clears the existing ~33 GB.
Next (when resumed): pick the next version from docs/versions.md with the owner. Small leftovers: remove the obsolete legacy-* make targets and scripts; maintenance page redesigned (installed on the VM, shows at the next deploy).
