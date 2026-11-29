# Erdős Problem 1194, upper side: a Lean 4 proof of `a_n ≤ C · n^3 / log n`

A complete formal proof (Lean 4 with Mathlib; no `sorry`, no additional axiom) of:

> There is a perfect difference set `A` of positive integers and a constant `C` such that
> `a_n ≤ C · n^3 / log n` for every `n ≥ 2`, where `a_n` is the larger element of the unique pair of `A`
> with difference `n`.

This does not solve Erdős Problem 1194 (https://www.erdosproblems.com/1194). It improves the bound
`a_n ≤ C · n^3` of the greedy construction by a logarithm.

## The statement

`Challenge.lean` is the statement (with `sorry`); read this file first. `Solution.lean` proves the same
declaration:

```lean
theorem Erdos1194.erdos_1194.variants.upper_bound_log :
    ∃ A : Set ℕ, IsPerfectDifferenceSetInt A ∧ ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n →
      ∀ a, IsLargerElement A n a → (a : ℝ) ≤ C * (n : ℝ) ^ 3 / Real.log n
```

The definitions `IsPerfectDifferenceSet`, `Erdos1194.IsPerfectDifferenceSetInt` and
`Erdos1194.IsLargerElement` are verbatim copies of the definitions of
google-deepmind/formal-conjectures (`FormalConjectures/ErdosProblems/1194.lean` and
`FormalConjecturesForMathlib/Data/ZMod/PerfectDifferenceSet.lean`). `Erdos1194/Main.lean` also has the
theorem with every definition unfolded (`Erdos1194Final.erdos_1194_upper_log_elementary`).

## Origin

This repository is a port of a development that was written and audited with Lean 4.33.1 and Mathlib
commit `0df444a360eaa60ab8c11dca51a86af692955474`. The first git commit is that development, unchanged.
The port changed the toolchain, added Lean's module system to every file, and replaced the import of
formal-conjectures by the file `Erdos1194/FCDefs.lean`. `PORT_REPORT.md` lists every change.

The proof was found and formalized by AI agents. The written proof is not peer reviewed.

## Versions

| component | version |
|---|---|
| Lean | `leanprover/lean4:v4.35.0` (file `lean-toolchain`) |
| Mathlib | tag `v4.35.0`, commit `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| other packages | see `lake-manifest.json` |

## Build

```
python3 scripts/check-lean-sources.py     # every Lean file is a module, at most 10,000 lines
lake exe cache get                        # Mathlib build cache
lake build                                # 63 project modules and Challenge
ruby scripts/validate-formalization.rb    # metadata
./scripts/verify-comparator.sh            # Linux only (needs bwrap): Challenge against Solution
```

`lake build` prints the axiom report of `Erdos1194/Audit.lean`. Each line must show a subset of
`propext`, `Classical.choice`, `Quot.sound`. `Challenge.lean` gives one `sorry` warning; this is
intended.

## Layout

| path | content |
|---|---|
| `Challenge.lean`, `Solution.lean`, `comparator.json`, `formalization.yaml` | the files of the Palomar registry (https://palomar-registry.org) |
| `Erdos1194/FCDefs.lean` | the three definitions of the statement |
| `Erdos1194/Main.lean` | the final theorem and its unfolded form |
| `Erdos1194/Defs.lean`, `Statements.lean`, `ProbStatements.lean`, `ToolStatements.lean`, `STT/Statements.lean`, `T5/Statements.lean` | definitions and the statements of the modules |
| `Erdos1194/Skeleton.lean` | the chain from the module theorems to the main statement |
| `Erdos1194/Schedule.lean`, `FarBlock.lean`, `StageStep.lean`, `Limit.lean` | the reduction of the theorem to the Stage Lemma |
| `Erdos1194/Basics.lean`, `Transversal.lean`, `H0*.lean`, `CommonPartners.lean`, `CommonTriples.lean`, `ConflictSystem.lean` | the conflict system of one stage (deterministic counts) |
| `Erdos1194/Tails.lean`, `Bernstein.lean`, `LemmaT.lean`, `Asymptotics.lean`, `ProbBasics.lean`, `Cover.lean` | probability tools on finite product spaces, asymptotic inequalities |
| `Erdos1194/Thin4*.lean`, `Lemma5Case13.lean`, `T5/` | the random thinning (Lemma 4) and the invariant (Lemma 5) |
| `Erdos1194/CountingFinish.lean`, `STT/` | the Star Transversal Theorem (a nibble argument with a counting finish) |
| `Erdos1194/Application.lean` | the thinned system satisfies the hypotheses of the Star Transversal Theorem |
| `Erdos1194/Audit.lean`, `Sanity.lean`, `Sanity2.lean` | axiom reports; kernel-checked examples and non-vacuity tests |
| `vendor/` | two third-party files (Apache 2.0) with module-system changes; see `vendor/README.md` |
| `scripts/` | check scripts, copied from PalomarRegistry/PalomarTemplate (Apache 2.0) |

Comments in the Lean files name internal working documents (a paper draft with section numbers, notes
such as `FREEZE.md`, `WORKPLAN2.md`). These documents are not part of this repository; the comments are
not needed to check the proof.

## Licence

Apache License 2.0 (`LICENSE`). The files in `vendor/` are third-party files under the same licence
and keep their copyright headers; see `vendor/README.md`. The files in `scripts/` come from
https://github.com/PalomarRegistry/PalomarTemplate (Apache 2.0). Mathlib and the other dependencies
keep their own licences.
