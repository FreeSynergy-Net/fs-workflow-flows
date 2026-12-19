# Open work - fs-workflow-flows

- [x] 14.12. Staging before packaging: done 19.12. - the tool runs the optional `packaging/stage.sh` before `package set` (fs-tool-release a6600181); flows by full sha plus committed digest, nothing copied.
- [ ] 14.12. Release key: GPG_PRIVATE_KEY / GPG_PASSPHRASE secrets for this repo (organization key, key_ref) must be reachable.
- [ ] 14.12. Test `fs-blueprint package set workflows workflows` on the staged folder (stage.sh itself is tested 19.12.: 78 files, digest matches); `fs-blueprint` not installed on the worker host, the first tag run is the test.
- [ ] 14.12. First tag v0.0.1 (C5), after the staging step exists and the check run is green.
- [ ] 14.12. Re-pin release.yml to fs-tool-release main once 7c8d7706 (unreviewed/neutral-check-index) has landed; bump the flow pin + digest (`FS_STAGE_UPDATE_DIGEST=1 packaging/stage.sh`) at each flows round.
