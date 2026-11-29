module

public import Erdos1194.Main

/-!
# Erdős Problem 1194, upper side: the solution of `Challenge.lean`

The three definitions of the statement (`IsPerfectDifferenceSet`,
`Erdos1194.IsPerfectDifferenceSetInt`, `Erdos1194.IsLargerElement`) are in `Erdos1194/FCDefs.lean`,
with the same text as in `Challenge.lean`.  The proof is `Erdos1194Final.erdos_1194_upper_log`
(`Erdos1194/Main.lean`).
-/

@[expose] public section

namespace Erdos1194

/-- There is a perfect difference set `A` and a real constant `C` such that `a_n ≤ C · n^3 / log n`
for every `n ≥ 2` (real division, natural logarithm; `n ≥ 2` because `log 1 = 0`). -/
theorem erdos_1194.variants.upper_bound_log :
    ∃ A : Set ℕ, IsPerfectDifferenceSetInt A ∧ ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n →
      ∀ a, IsLargerElement A n a → (a : ℝ) ≤ C * (n : ℝ) ^ 3 / Real.log n :=
  Erdos1194Final.erdos_1194_upper_log

end Erdos1194
