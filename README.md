# fs-workflow-flows

Data package: the FreeSynergy workflow flow files and the alias table `workflow-aliases.tsv`, installed flat into `/usr/share/freesynergy/workflows`. It holds no code.

- **Source:** the files are defined once in `fs-tool-release` (`workflows/*.yaml`, `data/workflow-aliases.tsv`). Nothing is copied into this repo: `packaging/stage.sh` fetches them by the full sha in `packaging/fs-tool-release.pin` and checks them against the committed digest `packaging/flows.sha256` (a changed pin needs a reviewed digest change).
- **Package:** one noarch RPM `fs-workflow-flows`, built by `fs-blueprint package set workflows workflows` from `packaging/sets.list`; it requires `fs-module-workflow`. Version = tag of this repo.
- **Windows:** one MSI installs the same files below `Program Files\FreeSynergy\workflows` (`fs-blueprint package msi set`). It is untried on a real machine until the first tag run. The MSI does not name the dependency on the workflow module: it needs `fs-module-workflow` 0.0.3 or newer (that version reads this folder by default).
- **Working version:** 0.0.1 is only lightly tested and may change.
- **Owner:** the workflow controller (C1) for the package; the flow content is owned by `fs-tool-release`.
- **Licence:** `MIT OR Apache-2.0` (`LICENSE-MIT`, `LICENSE-APACHE`).

Written with the help of Claude (Anthropic).
