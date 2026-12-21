# Open work - fs-workflow-flows

- [x] 14.12. Staging before packaging: done 19.12. - the tool runs the optional `packaging/stage.sh` before `package set` (fs-tool-release a6600181); flows by full sha plus committed digest, nothing copied.
- [x] 14.12. Release key: GPG_PRIVATE_KEY / GPG_PASSPHRASE are reachable by this repo (organization secrets visible to it, 19.12.).
- [ ] 14.12. Test `fs-blueprint package set workflows workflows` on the staged folder (stage.sh itself is tested 19.12.: 78 files, digest matches): run 19.12. with fs-blueprint at 7c8d7706, see the report; the first tag run repeats it.
- [ ] 14.12. First tag v0.0.1 (C5), after the staging step exists and the check run is green.
- [x] 14.12. Re-pin release.yml to fs-tool-release main once 7c8d7706 has landed: done 19.12. (main = 7c8d7706). Bump the flow pin + digest (`FS_STAGE_UPDATE_DIGEST=1 packaging/stage.sh`) at each flows round.
- [ ] 19.12. Windows package: Windows stays ON (`windows-targets: x86_64`, fs-module-workflow ships an MSI). TOOL GAP (fs-tool-release): `fs-blueprint package set` writes only the noarch RPM and `package msi data` reads scaffold.toml, so a set repo (packaging/sets.list, no scaffold.toml) gets no Windows MSI; add `package set ... --msi` (same file list as the RPM, WiX layout) and let the release `data` plan use it for a set repo. Until then the first tag run is expected to fail on the Windows leg.
- [ ] 19.12. Windows check: `_windows-check.yml` knows data mode only for scaffold.toml repos; a set repo has no Cargo.toml and no scaffold.toml, so this repo runs its own `windows` job in check.yml (legal Windows names, windows-2022). TOOL CARD: data mode for a set repo (packaging/sets.list) in `_windows-check.yml`, then use the shared caller.
- [ ] 21.12. Decision: own check workflow or a set-repo mode in the shared check; and whether to use the current tool pin or wait for the next pin round · the own check covers public text, markdown and file names; the shared check fails on set repos (decision needed)
- [ ] 21.12. Flow count in the README is wrong · the tool repo holds 77 flow files, not 73; the README must state the count generically
- [ ] 21.12. Flows package first tag and release pin · the package set step has not been run on the host; the first tag is open; the release caller must be re-pinned to main after the tool commit lands
- [ ] 21.12. Gates before the flows tag · four checks named in one joint list: committer identity, Windows enabled, a local package-set run, and organisation signing secrets reachable from the release
- [ ] 21.12. Identity job is a copy · The `check.yml` identity job in fs-workflow-flows is a copy and must become the shared caller
- [ ] 21.12. Publish the flow files to origin · Origin repository is empty; the 73 flow files and workflow-aliases.tsv are reported but not visible there
- [ ] 21.12. Release staging gap · the reusable release workflow has no step before packaging that copies the flow files from the tool repo, so a tag would fail
- [ ] 21.12. Verify the 73-workflow demo path · Reported only; no release yet
- [ ] 21.12. Data package spec and local build of 73 flow files plus the alias table · The set kind builds one package into the workflows folder and requires the module; the local build verified the listing; a release-setup branch is pushed (no tag). (started)
- [ ] 21.12. Flows package has no Windows package yet · The package set step makes RPM only and the package msi step needs a scaffold file, so the flows set repo has no Windows package; the first tag is expected to fail on the Windows leg. (decision needed)
