module

public import Erdos1194.Skeleton

@[expose] public section

/-!
# Erdős Problem 1194, upper side: the final theorem

There is a perfect difference set `A` of positive integers with `a_n ≤ C · n^3 / log n` for all
`n ≥ 2`, where `a_n` is the larger element of the unique pair of `A` with difference `n`.

This file has: (1) the final theorem in the definitions of `Erdos1194/FCDefs.lean` (verbatim copies
of the definitions of the formal-conjectures file `FormalConjectures/ErdosProblems/1194.lean` and
of the file that it uses); (2) the same theorem with every definition unfolded (no project
definition in the statement).

`Solution.lean` states the theorem again with the name and the text of `Challenge.lean`.
-/

namespace Erdos1194Final

/- ## 1. The final theorem, in the vocabulary of formal-conjectures

The formal-conjectures file has the variant
`erdos_1194.variants.greedy_upper_bound :
   ∃ A : Set ℕ, IsPerfectDifferenceSetInt A ∧ ∃ C : ℝ, ∀ n : ℕ, 0 < n →
     ∀ a, IsLargerElement A n a → (a : ℝ) ≤ C * (n : ℝ) ^ 3`.
The theorem below has the same shape, with `2 ≤ n` and the bound divided by `Real.log n`. -/

/-- **Erdős 1194, upper side.**  A perfect difference set of positive integers with
`a_n ≤ C · n^3 / log n` for every `n ≥ 2`. -/
theorem erdos_1194_upper_log :
    ∃ A : Set ℕ, Erdos1194.IsPerfectDifferenceSetInt A ∧ ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n →
      ∀ a, Erdos1194.IsLargerElement A n a → (a : ℝ) ≤ C * (n : ℝ) ^ 3 / Real.log n :=
  Erdos1194Log.erdos_1194_upper_log

/- ## 2. The same theorem with all definitions unfolded -/

/-- The final theorem in elementary terms: `A` is a set of natural numbers without `0`; every
non-zero integer `m` is `a - b` for exactly one pair `(a, b)` of elements of `A`; and there is one
real constant `C` such that for every `n ≥ 2` and all `a, b ∈ A` with `a = b + n`:
`a ≤ C · n^3 / log n` (real division, natural logarithm). -/
theorem erdos_1194_upper_log_elementary :
    ∃ A : Set ℕ, 0 ∉ A ∧
      (∀ m : ℤ, m ≠ 0 → ∃! p : ℕ × ℕ, p.1 ∈ A ∧ p.2 ∈ A ∧ (p.1 : ℤ) - (p.2 : ℤ) = m) ∧
      ∃ C : ℝ, ∀ n : ℕ, 2 ≤ n → ∀ a b : ℕ, a ∈ A → b ∈ A → a = b + n →
        (a : ℝ) ≤ C * (n : ℝ) ^ 3 / Real.log n := by
  obtain ⟨A, ⟨h0, hbij⟩, C, hC⟩ := erdos_1194_upper_log
  refine ⟨A, h0, ?_, C, fun n hn a b ha hb hab => hC n hn a ⟨ha, b, hb, hab⟩⟩
  intro m hm
  obtain ⟨⟨a, b⟩, hp, hpm⟩ := hbij.surjOn (show (m : ZMod 0) ∈ {x : ZMod 0 | x ≠ 0} from hm)
  have hpm' : ((a : ℤ) - (b : ℤ)) = m := hpm
  obtain ⟨ha, hb, -⟩ := Set.mem_offDiag.1 hp
  refine ⟨(a, b), ⟨ha, hb, hpm'⟩, ?_⟩
  rintro ⟨c, d⟩ ⟨hc, hd, hcd⟩
  have hcd' : ((c : ℤ) - (d : ℤ)) = m := hcd
  have hne : c ≠ d := by
    rintro rfl
    exact hm (by rw [← hcd']; simp)
  have hq : (c, d) ∈ A.offDiag := Set.mem_offDiag.2 ⟨hc, hd, hne⟩
  have heq : ((c : ℤ) - (d : ℤ)) = (a : ℤ) - (b : ℤ) := by rw [hcd', hpm']
  exact hbij.injOn hq hp heq

end Erdos1194Final
