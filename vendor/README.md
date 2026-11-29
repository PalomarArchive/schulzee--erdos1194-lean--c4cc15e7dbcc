# vendor — third-party Lean files

The files in this directory are modified copies of files of another project. They keep their original
licence headers and author lines; the Apache License requires this attribution.

| file here | source path |
|---|---|
| `ErdosProblems/Erdos207/FiniteProbability.lean` | `src/latest/ErdosProblems/Erdos207/FiniteProbability.lean` |
| `ErdosProblems/Erdos207/FiniteRealExpectation.lean` | `src/latest/ErdosProblems/Erdos207/FiniteRealExpectation.lean` |

- Source repository: https://github.com/plby/lean-proofs
- Commit: `8822f7ddef30fadbd92e1c6ab4ed897af356af5e` (commit date 2026-09-15).
- Licence: Apache License, Version 2.0. Each file has the header "Released under Apache 2.0 license as
  described in the file LICENSE" with its copyright and author lines. `LICENSE.upstream` is the file
  `src/latest/LICENSE` of the source repository (it says that some files of the repository are under
  Apache 2.0). `LICENSE-APACHE-2.0` is the full text of the licence.
- Changes (2026-11-29), for Lean's module system; each file has a notice of the change below its header:
  1. the line `module` before the imports;
  2. `import` became `public import`;
  3. the line `@[expose] public section` after the imports.

  No declaration, statement or proof was changed. The first git commit of this repository has the
  unchanged copies (sha256 `f5cc0356f65bb7b5…` and `0483bfc16c26a5a8…`); `git diff <first commit> -- vendor`
  shows the changes.
- The module names are the original ones (`ErdosProblems.Erdos207.FiniteProbability`,
  `ErdosProblems.Erdos207.FiniteRealExpectation`; namespace `Erdos207`).
- Use in this project: the finite probability framework (`FiniteLaw`, `independentBits`, `probability`,
  `expectationReal`, union bound, Markov inequality).
