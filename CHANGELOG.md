# Changelog

## Unreleased

### English

- Release setup: `packaging/sets.list`, `packaging/stage.sh`, release caller pinned to fs-tool-release main 7c8d7706 (set kind `workflows`; includes the `packaging/stage.sh` step of the tool release). Written with AI help, Claude Sonnet 5.5.
- Staging: flow files fetched by the full sha 55aca0ac (fs-tool-release main) and verified against the committed digest `packaging/flows.sha256`; the check run repeats the staging. Version 0.0.1 is a working version, only lightly tested, may change; no tag yet.
- Check: job `identity` (author and committer must be the project identity) and a `windows` job; Windows stays on in the release caller (`windows-targets: x86_64`).
