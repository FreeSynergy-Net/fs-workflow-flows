# Open work - fs-workflow-flows

- [ ] 14.12. Staging before packaging: the reusable fs-tool-release release.yml has no step that runs `packaging/stage.sh`, so `package set` finds no `workflows/` folder. Needs a `stage` input (or a pre-package hook) in fs-tool-release; the alternative, committing a copy of the flow files, breaks "define once".
- [ ] 14.12. Release key: GPG_PRIVATE_KEY / GPG_PASSPHRASE secrets for this repo (organization key, key_ref) must be reachable.
- [ ] 14.12. Test `packaging/stage.sh` against a checkout at the pin and `fs-blueprint package set workflows workflows` (all yaml + tsv).
- [ ] 14.12. First tag v0.0.1 (C5), after the staging step exists and the check run is green.
- [ ] 14.12. Re-pin release.yml to the fs-tool-release head of the next pin round.
