# Port report: Lean 4.33.1 → Lean 4.35.0, module system, Palomar layout

Date: 2026-11-29. All work was local. Nothing was pushed, published, registered or submitted.

## 1. Result

| item | value |
|---|---|
| audit | **PASS** |
| Lean | `leanprover/lean4:v4.35.0` |
| Mathlib | tag `v4.35.0`, commit `56a005855ea17e0b0958f73ec801ae140b0a1679` (its `lean-toolchain` is `leanprover/lean4:v4.35.0`, an exact match) |
| source of the port | Lean 4.33.1, Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`, 61 modules (git commit 1 of this repository, unchanged copy) |
| Lean files now | 64: 60 in `Erdos1194/`, 2 in `vendor/`, `Challenge.lean`, `Solution.lean`; 22,775 lines; largest file 1,160 lines |
| Palomar minimum | `v4.35.0-rc2` (`PalomarSubmission/toolchains.json`, read 2026-11-29) |

Reason for `v4.35.0`: it is the first stable release at or above the Palomar minimum, Mathlib has a tag
for it, and it is the smallest distance from the audited version.

## 2. What changed (git commit 1 → commit 2)

Counts for `Erdos1194/` and the two vendored Lean files (62 files changed):

| kind of change | count |
|---|---|
| `module` header added | 62 files (all 61 old files and the new `FCDefs.lean`) |
| `import X` → `public import X` | 143 lines |
| `@[expose] public section` added after the imports | 62 files |
| Mathlib rename `Finset.prod_le_prod` → `Finset.prod_le_prod₀` | 2 lines (`Tails.lean`, `Bernstein.lean`) |
| import of formal-conjectures replaced by `Erdos1194.FCDefs` | 1 line (`Defs.lean`) |
| new file `Erdos1194/FCDefs.lean` (the three definitions of the statement) | 1 file, 36 lines |
| `Main.lean`: primed copies of the definitions and `defs_agree` removed; docstring updated | 1 file |
| `Audit.lean`: the line `#print axioms Erdos1194Final.defs_agree` removed; docstring updated | 1 file |
| change notice in the vendored files (3 comment lines each) | 2 files |

New files outside `Erdos1194/`: `Challenge.lean`, `Solution.lean`, `comparator.json`,
`formalization.yaml`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`, `LICENSE`, `README.md`,
`.gitignore`, `scripts/` (3 files of PalomarRegistry/PalomarTemplate, unchanged), `.github/workflows/`
(2 files). The old shell build scripts and `modules.txt` are not in this repository; `lake build`
replaces them.

### Proofs that were rewritten

**None.** No proof needed a non-trivial change. The only change inside a proof is the lemma name
`Finset.prod_le_prod₀` (Mathlib gave the old name to the ordered-monoid lemma on 2026-09-01). The
module system needed no change of a declaration: every file uses `@[expose] public section`, so all
declarations are public and all definition bodies are visible, as before.

### Changes of meaning to note

1. **formal-conjectures is not a dependency any more.** Palomar does not permit it in the imports of the
   Challenge, and it is on Lean 4.33.1. The proof now targets `Erdos1194/FCDefs.lean`. The definitions
   there have the same text as in `Challenge.lean` (verbatim copies of the formal-conjectures
   definitions). The kernel check `defs_agree` (copies = imported definitions) exists only in the
   4.33.1 version (commit 1).
2. The two files in `vendor/` are now modified copies. Each has a notice of the change; `vendor/README.md`
   lists the changes.

### Not changed

- 138 warnings stay (deprecated names `if_pos`, `if_neg`, `if_true`, `if_false`, `dif_pos`, `dif_neg`;
  one deprecated import path in a vendored file; unused-variable linters). They are not errors. A
  rename is possible later; it was not done, to keep the diff against the audited version small.
- No `set_option` is in any Lean file.

## 3. Audit outputs

All commands were run on the committed tree.

| check | command | result |
|---|---|---|
| source rules | `python3 scripts/check-lean-sources.py` | exit 0 (every file is a module; all files ≤ 10,000 lines) |
| clean build | `rm -rf .lake/build; lake build` (6 threads, Mathlib from the cache) | `Build completed successfully (9114 jobs)`; 64 project modules; 66 s wall time, 279 s CPU time; 0 errors |
| `sorry` warnings | build log | exactly one: `Challenge.lean:48:8: declaration uses 'sorry'` (intended) |
| axioms, final theorems | `#print axioms` | see below |
| axioms, all reports | `Erdos1194/Audit.lean` (82 `#print axioms` lines) | all 82: `[propext, Classical.choice, Quot.sound]` |
| kernel replay | `lake env leanchecker <63 modules>` (all modules except Challenge) | exit 0, no output; 356 s |
| text scan | `grep -rnw "sorry\|admit\|axiom\|native_decide\|unsafe\|implemented_by\|extern"` on the Lean files | hits only in comments (the words "no `sorry`") and the one `sorry` of `Challenge.lean` |
| `set_option` | `grep -rn set_option` on the Lean files | no hit |
| privacy scan | the given `grep -rn -i` pattern, without `.lake` and `.git` | empty |
| git identity | `git log --format='%an %ae %cn %ce'` | handle and no-reply address only |
| Comparator | `./scripts/verify-comparator.sh` in a Linux container (Ubuntu 24.04, aarch64) on a clone of commit 2 | exit 0, `Your solution is okay!`; see below |
| metadata, template validator | `ruby scripts/validate-formalization.rb` | exit 1 as intended: 3 `TEMPLATE` values (owner decisions, section 5) |
| metadata, Palomar loader | `load_formalization_metadata` of PalomarSubmission commit `351a8fde` | accepted (structure, licence, classification codes, sources) |
| Challenge limits | `wc` | 53 lines, 2,355 bytes (limits 1,000 lines, 100 KiB); imports only `Mathlib` |

`#print axioms`:

```
'Erdos1194.erdos_1194.variants.upper_bound_log' depends on axioms: [propext, Classical.choice, Quot.sound]
'Erdos1194Final.erdos_1194_upper_log' depends on axioms: [propext, Classical.choice, Quot.sound]
'Erdos1194Final.erdos_1194_upper_log_elementary' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Comparator (end of the output):

```
Build completed successfully (9107 jobs).
Exporting #[Quot, Quot.mk, Quot.lift, Quot.ind, Erdos1194.erdos_1194.variants.upper_bound_log, propext, Quot.sound, Classical.choice, ...] from Solution
Running con-ron kernel on solution
con-ron: accepted 31218 declarations (--verified)
con-ron kernel accepts the solution
Running nanoda kernel on solution
nanoda kernel accepts the solution
Running Lean default kernel on solution
Lean default kernel accepts the solution
Your solution is okay!
```

Note on the container: `bwrap` needed a privileged container and an existing directory
`/run/user/<uid>`. This is a property of the local container, not of the project.

Statements against the 4.33.1 originals (text between `theorem` and `:=`):

| declaration | result |
|---|---|
| `Erdos1194Final.erdos_1194_upper_log` (`Erdos1194/Main.lean`) | identical |
| `Erdos1194Final.erdos_1194_upper_log_elementary` (`Erdos1194/Main.lean`) | identical |
| `IsPerfectDifferenceSet`, `IsPerfectDifferenceSetInt`, `IsLargerElement`: `Erdos1194/FCDefs.lean` against `Challenge.lean` | identical, with docstrings (`diff` of the blocks is empty) |
| `Erdos1194.erdos_1194.variants.upper_bound_log`: `Solution.lean` against `Challenge.lean` | identical, with docstring |

`Challenge.lean` is the draft file without change.

## 4. Palomar requirements that are not verified

1. **The full Palomar workflow** (`PalomarSubmission/.github/workflows/submission.yml`, `mode: full`).
   Its preparation step fetches the commit from a public GitHub repository, so it cannot run before the
   repository is public. `.github/workflows/palomar-preflight.yml` calls it (manual start only, pinned
   to PalomarSubmission commit `351a8fde2398f75215fc3e4ada37061d0ef4f151`).
2. **Comparator on Palomar's runner** (x86-64, Palomar's sandbox and resource profile). The local run
   was on aarch64 in a container.
3. **Licence detection with `licensee`.** `LICENSE` is the byte-identical file of PalomarTemplate; the
   tool was not run here.
4. **doc-gen4 build.** The template calls a `docbuild/` project "recommended". It is not in this
   repository. No rule that requires it was found.
5. **The automated editorial review** (research-interest floor, statement review, author fields). It
   runs only after a submission.
6. **MSC codes** `11B13`, `11B34`, `05B10`, `05D40`: Palomar's loader accepted the metadata; that the
   codes are the best choice was not reviewed.
7. **The wording of Problem 1 of Cilleruelo–Nathanson** in `formalization.yaml` was taken from the paper
   repository and not compared with the paper.
8. The policy text was read through a summary for its second half (authorisation, review, registration).

## 5. Steps that only the repository owner can do

1. Decide the three open values in `formalization.yaml` (marked `TEMPLATE`): `project.authors`,
   `project.responsible_maintainers` (human names, public and permanent on the entry), and
   `automation.methods[0].tool_setup` (exact models and agent framework). Commit the change.
   `ruby scripts/validate-formalization.rb` must then exit 0.
2. Create the public GitHub repository and push this history.
3. Start the workflow "Palomar preflight" (it contains the declaration "I am a responsible author or
   maintainer"; start it only if you make this declaration). Continue only after `status: pass`.
4. Submit at https://submit.palomar-registry.org/ with the full 40-character commit SHA and the config
   path `comparator.json`; make the authorisation statement; read the private review; give the
   instruction to register.
5. After registration: put the entry URL into the formal-conjectures patch (outside this repository).
