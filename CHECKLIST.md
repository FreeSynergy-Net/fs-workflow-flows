# Open work - fs-workflow-flows

- [x] 14.12. Staging before packaging: done 19.12. - the tool runs the optional `packaging/stage.sh` before `package set` (fs-tool-release a6600181); flows by full sha plus committed digest, nothing copied.
- [x] 14.12. Release key: GPG_PRIVATE_KEY / GPG_PASSPHRASE are reachable by this repo (organization secrets visible to it, 19.12.).
- [ ] 14.12. Test `fs-blueprint package set workflows workflows` on the staged folder (stage.sh itself is tested 19.12.: 78 files, digest matches): run 19.12. with fs-blueprint at 7c8d7706, see the report; the first tag run repeats it.
- [ ] 14.12. First tag v0.0.1 (C5), after the staging step exists and the check run is green.
- [x] 14.12. Re-pin release.yml to fs-tool-release main once 7c8d7706 has landed: done 19.12. (main = 7c8d7706). Bump the flow pin + digest (`FS_STAGE_UPDATE_DIGEST=1 packaging/stage.sh`) at each flows round.
- [ ] 19.12. Windows package: Windows stays ON (`windows-targets: x86_64`, fs-module-workflow ships an MSI). TOOL GAP (fs-tool-release): `fs-blueprint package set` writes only the noarch RPM and `package msi data` reads scaffold.toml, so a set repo (packaging/sets.list, no scaffold.toml) gets no Windows MSI; add `package set ... --msi` (same file list as the RPM, WiX layout) and let the release `data` plan use it for a set repo. Until then the first tag run is expected to fail on the Windows leg.
- [ ] 19.12. Windows check: `_windows-check.yml` knows data mode only for scaffold.toml repos; a set repo has no Cargo.toml and no scaffold.toml, so this repo runs its own `windows` job in check.yml (legal Windows names, windows-2022). TOOL CARD: data mode for a set repo (packaging/sets.list) in `_windows-check.yml`, then use the shared caller.
