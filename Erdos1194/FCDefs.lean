module

public import Mathlib

@[expose] public section

/-!
# The definitions of the statement

The three definitions are verbatim copies of the definitions of google-deepmind/formal-conjectures
(`FormalConjecturesForMathlib/Data/ZMod/PerfectDifferenceSet.lean` and
`FormalConjectures/ErdosProblems/1194.lean`).  `Challenge.lean` has the same text.
-/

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

end Erdos1194
