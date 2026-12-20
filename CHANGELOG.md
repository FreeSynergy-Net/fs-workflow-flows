# Changelog

## 0.0.1

### English

- Release setup: `packaging/sets.list`, `packaging/stage.sh`, release caller pinned to fs-tool-release main 415ab5be (set kind `workflows`; includes the `packaging/stage.sh` step of the tool release). Written with AI help, Claude Sonnet 5.5.
- Staging: flow files fetched by the full sha 55aca0ac (fs-tool-release main) and verified against the committed digest `packaging/flows.sha256`; the check run repeats the staging. Version 0.0.1 is a working version, only lightly tested, may change; no tag yet.
- Check: job `identity` (author and committer must be the project identity) and a `windows` job that calls the shared `_windows-check.yml` (set mode); Windows stays on in the release caller (`windows-targets: x86_64`).
- Windows: installs the flow files below Program Files\FreeSynergy\workflows (one MSI, built by `fs-blueprint package msi set` from the same staged folder as the RPM). Untried on a real machine until this first tag run. The Windows MSI does not name the dependency on the workflow module (it needs fs-module-workflow 0.0.3 or newer; 0.0.3 reads that folder by default).
