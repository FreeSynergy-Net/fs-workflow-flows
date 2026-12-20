# Open work - fs-workflow-flows

- [x] 14.12. Staging before packaging: done 19.12. - the tool runs the optional `packaging/stage.sh` before `package set` (fs-tool-release a6600181); flows by full sha plus committed digest, nothing copied.
- [x] 14.12. Release key: GPG_PRIVATE_KEY / GPG_PASSPHRASE are reachable by this repo (organization secrets visible to it, 19.12.).
- [ ] 14.12. Test `fs-blueprint package set workflows workflows` on the staged folder (stage.sh itself is tested 19.12.: 78 files, digest matches): run 19.12. with fs-blueprint at 7c8d7706, see the report; the first tag run repeats it.
- [ ] 14.12. First tag v0.0.1 (C5), after the staging step exists and the check run is green.
- [x] 14.12. Re-pin release.yml to fs-tool-release main once 7c8d7706 has landed: done 19.12. (main = 7c8d7706). Bump the flow pin + digest (`FS_STAGE_UPDATE_DIGEST=1 packaging/stage.sh`) at each flows round.
- [x] 19.12. Windows package: set MSI exists in the tool (`package msi set`, fs-tool-release main 415ab5be, 20.12.); `windows-targets: x86_64` stays on, release.yml re-pinned. Open: the first tag run proves it on a real runner; the REQUIRES of a set has no MSI equivalent (card below).
- [x] 19.12. Windows check: set mode of the shared `_windows-check.yml` exists (415ab5be); the `windows` job in check.yml is now the shared caller (20.12.).
- [ ] 20.12. The identity job in check.yml is still a copy of the tool job: the shared check.yml has no identity-only caller yet (it is part of the Rust check). Card at the tool: an identity-only reusable workflow, then use it here. Card kept in fs-tool-release CHECKLIST (19.12.).
- [ ] 20.12. TOOL GAP: the `REQUIRES` field of `packaging/sets.list` has no MSI equivalent; the Windows MSI of this package cannot name fs-module-workflow (needs 0.0.3 or newer; stated in README and CHANGELOG). Catalog or installer must name it for Windows.
