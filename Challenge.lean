module

public import Mathlib

/-!
# Erdős Problem 1194, upper side: a perfect difference set with `a_n ≤ C · n^3 / log n`

A perfect difference set is a set `A` of positive integers such that every nonzero integer is
`a - b` for exactly one pair `(a, b)` of distinct elements of `A`. For `n ≥ 1`, write `a_n` for the
larger element of the unique pair of `A` with difference `n`.

Erdős asked how fast `a_n / n` must increase
([erdosproblems.com/1194](https://www.erdosproblems.com/1194)). The greedy construction gives a
perfect difference set with `a_n ≤ C · n^3`. The theorem below gives a perfect difference set with
`a_n ≤ C · n^3 / log n` for all `n ≥ 2`. In particular `a_n = o(n^3)`. It does not solve Erdős
Problem 1194.

The three definitions are verbatim copies of the definitions of google-deepmind/formal-conjectures
(`FormalConjecturesForMathlib/Data/ZMod/PerfectDifferenceSet.lean` and
`FormalConjectures/ErdosProblems/1194.lean`).
-/

@[expose] public section

/--
A perfect difference set modulo `n` is a set `D` such that the map `(a, b) ↦ a - b` from
`D.offDiag` to `{x : ZMod n | x ≠ 0}` is a bijection.
-/
def IsPerfectDifferenceSet (D : Set ℕ) (n : ℕ) : Prop :=
  D.offDiag.BijOn (fun (a, b) => (a - b : ZMod n)) {x : ZMod n | x ≠ 0}

namespace Erdos1194

/-- `IsPerfectDifferenceSetInt A` says that `A` is a set of positive integers such that every
nonzero integer is `a - b` for exactly one pair `(a, b)` of distinct elements of `A`
(`ZMod 0 = ℤ`). -/
def IsPerfectDifferenceSetInt (A : Set ℕ) : Prop :=
  0 ∉ A ∧ IsPerfectDifferenceSet A 0

/-- `IsLargerElement A n a` says that `a` is the larger element of a representation `n = a - b`
with `a, b ∈ A`. If `A` is a perfect difference set and `n ≥ 1`, there is exactly one such `a`:
the element `a_n`. -/
def IsLargerElement (A : Set ℕ) (n a : ℕ) : Prop :=
  a ∈ A ∧ ∃ b ∈ A, a = b + n

/-- There is a perfect difference set `A` and a real constant `C` such that `a_n ≤ C · n^3 / log n`
for every `n ≥ 2` (real division, natural logarithm; `n ≥ 2` because `log 1 = 0`). -/
theorem erdos_1194.variants.upper_bound_log :
    ∃ A : Set ℕ, IsPerfectDifferenceSetInt A ∧ ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n →
      ∀ a, IsLargerElement A n a → (a : ℝ) ≤ C * (n : ℝ) ^ 3 / Real.log n := by
  sorry

end Erdos1194
