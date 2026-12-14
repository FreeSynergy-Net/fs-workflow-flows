# fs-workflow-flows

Data package: the FreeSynergy workflow flow files (73 `*.yaml`) and the alias table `workflow-aliases.tsv`, installed flat into `/usr/share/freesynergy/workflows`. It holds no code.

- **Source:** the files are defined once in `fs-tool-release` (`workflows/*.yaml`, `data/workflow-aliases.tsv`). Nothing is copied into this repo: `packaging/stage.sh` stages them from the commit named in `packaging/fs-tool-release.pin`.
- **Package:** one noarch RPM `fs-workflow-flows`, built by `fs-blueprint package set workflows workflows` from `packaging/sets.list`; it requires `fs-module-workflow`. Version = tag of this repo.
- **Owner:** the workflow controller (C1) for the package; the flow content is owned by `fs-tool-release`.
- **Licence:** `MIT OR Apache-2.0` (`LICENSE-MIT`, `LICENSE-APACHE`).

Written with the help of Claude (Anthropic).
