import Mathlib

/-!
# Symmetric chain decompositions, Sperner properties and Dedekind numbers: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file suggests forms for the
roadmap's main definitions and headline theorems against the pinned Mathlib, with `sorry`; it is
not exhaustive, and the README's remaining targets, API lists and Checks are not restated.
Definitions and instances are complete; `sorry` appears only as the proof of a theorem. The order
isomorphism `Finset β ≃o (β → Fin 2)` of 2.5 is a README target and is not restated here.

Orders are graded through `GradeOrder ℕ`. Products of chains are `(i : ι) → Fin (t i + 1)` with the
pointwise order, graded by the coordinate sum. Subsets are `Finset α`, graded by cardinality
through Mathlib's `GradeMinOrder ℕ (Finset α)`.
-/

open Finset

namespace TauCetiRoadmap.SymmetricChainDecompositions

/-! ## Layer 1: symmetric chain decompositions of graded orders -/

section Layer1

variable {α : Type*} [PartialOrder α] [Fintype α] [DecidableEq α] [GradeOrder ℕ α]

/-- 1.1 A finite partition of `α` is a *symmetric chain decomposition of total rank `R`* if every
part is a saturated chain whose least and greatest elements have grades summing to `R`. -/
def IsSymmetricChainDecomposition (P : Finpartition (Finset.univ : Finset α)) (R : ℕ) : Prop :=
  ∀ c ∈ P.parts,
    IsChain (· ≤ ·) (c : Set α) ∧
    (∀ x ∈ c, ∀ y ∈ c, x < y → (∀ z ∈ c, ¬ (x < z ∧ z < y)) → x ⋖ y) ∧
    ∃ x ∈ c, ∃ y ∈ c, (∀ z ∈ c, x ≤ z ∧ z ≤ y) ∧ grade ℕ x + grade ℕ y = R

/-- 1.2 The Sperner property: an order with a symmetric chain decomposition of total rank `R` has
no antichain larger than its middle level. -/
theorem card_le_card_middle_of_isAntichain {P : Finpartition (Finset.univ : Finset α)} {R : ℕ}
    (hP : IsSymmetricChainDecomposition P R) {s : Finset α}
    (hs : IsAntichain (· ≤ ·) (s : Set α)) :
    #s ≤ #{x : α | grade ℕ x = R / 2} := by
  sorry

/-- 1.2 The number of parts of a symmetric chain decomposition is the size of the middle level. -/
theorem card_parts_eq_card_middle {P : Finpartition (Finset.univ : Finset α)} {R : ℕ}
    (hP : IsSymmetricChainDecomposition P R) :
    #P.parts = #{x : α | grade ℕ x = R / 2} := by
  sorry

/-- 1.3 Rank symmetry. -/
theorem card_level_eq_card_level_sub {P : Finpartition (Finset.univ : Finset α)} {R k : ℕ}
    (hP : IsSymmetricChainDecomposition P R) (hk : k ≤ R) :
    #{x : α | grade ℕ x = k} = #{x : α | grade ℕ x = R - k} := by
  sorry

/-- 1.3 Rank unimodality. -/
theorem card_level_le_card_level {P : Finpartition (Finset.univ : Finset α)} {R k l : ℕ}
    (hP : IsSymmetricChainDecomposition P R) (hkl : k ≤ l) (hl : l ≤ R / 2) :
    #{x : α | grade ℕ x = k} ≤ #{x : α | grade ℕ x = l} := by
  sorry

/-- 1.4 The strong Sperner property: a finset containing no chain of `k + 1` elements is no larger
than the `k` largest levels together (for `k ≤ R + 1`, the right-hand side is the size of the `k`
largest levels; for larger `k` it is at least `Fintype.card α`). -/
theorem card_le_sum_levels_of_chain_le {P : Finpartition (Finset.univ : Finset α)} {R k : ℕ}
    (hP : IsSymmetricChainDecomposition P R) {s : Finset α}
    (hs : ∀ c ⊆ s, IsChain (· ≤ ·) (c : Set α) → #c ≤ k) :
    #s ≤ ∑ j ∈ Icc 1 k, #{x : α | grade ℕ x = (R + 1 - j) / 2} := by
  sorry

end Layer1

/-! ## Layer 2: products of chains -/

section Layer2

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 2.1 Finite products of chains are graded by the coordinate sum. -/
instance instGradeOrderPiFin {t : ι → ℕ} : GradeOrder ℕ ((i : ι) → Fin (t i + 1)) where
  grade x := ∑ i, (x i : ℕ)
  grade_strictMono x y hxy := by
    obtain ⟨hle, i, hi⟩ := Pi.lt_def.1 hxy
    show ∑ j, (x j : ℕ) < ∑ j, (y j : ℕ)
    exact sum_lt_sum (fun j _ ↦ Fin.le_def.1 (hle j)) ⟨i, mem_univ i, Fin.lt_def.1 hi⟩
  covBy_grade x y hxy := by
    obtain ⟨i, hi, hj⟩ := Pi.covBy_iff.1 hxy
    rw [Fin.covBy_iff, Nat.covBy_iff_add_one_eq] at hi
    have hs : ∑ j ∈ univ.erase i, (x j : ℕ) = ∑ j ∈ univ.erase i, (y j : ℕ) :=
      sum_congr rfl fun j hj' ↦ by rw [hj j (ne_of_mem_erase hj')]
    have hx := add_sum_erase univ (fun j ↦ (x j : ℕ)) (mem_univ i)
    have hy := add_sum_erase univ (fun j ↦ (y j : ℕ)) (mem_univ i)
    show ∑ j, (x j : ℕ) ⋖ ∑ j, (y j : ℕ)
    rw [Nat.covBy_iff_add_one_eq]
    omega

/-- The grade of 2.1 unfolds to the coordinate sum. This holds by `rfl`; it is a sanity check on
the instance above, not a target. -/
theorem grade_pi_eq_sum {t : ι → ℕ} (x : (i : ι) → Fin (t i + 1)) :
    grade ℕ x = ∑ i, (x i : ℕ) :=
  rfl

/-- 2.3 Every finite product of chains has a symmetric chain decomposition of total rank
`∑ i, t i` (the de Bruijn–Tengbergen–Kruyswijk decomposition of the README). -/
theorem exists_isSymmetricChainDecomposition_pi (t : ι → ℕ) :
    ∃ P : Finpartition (Finset.univ : Finset ((i : ι) → Fin (t i + 1))),
      IsSymmetricChainDecomposition P (∑ i, t i) := by
  sorry

/-- 2.4 de Bruijn–Tengbergen–Kruyswijk: the Sperner property of finite products of chains. -/
theorem card_le_card_middle_pi (t : ι → ℕ) {s : Finset ((i : ι) → Fin (t i + 1))}
    (hs : IsAntichain (· ≤ ·) (s : Set ((i : ι) → Fin (t i + 1)))) :
    #s ≤ #{x : (i : ι) → Fin (t i + 1) | ∑ i, (x i : ℕ) = (∑ i, t i) / 2} := by
  sorry

end Layer2

/-! ## Layer 3: divisors -/

section Layer3

open scoped ArithmeticFunction.Omega

/-- 3.2 Sperner's theorem for divisors (de Bruijn–Tengbergen–Kruyswijk): an antichain of divisors
of `m` under divisibility is no larger than the set of divisors with `Ω d = Ω m / 2`. No hypothesis
on `m` is needed: `Nat.divisors 0 = ∅`, so for `m = 0` both sides are `0`. -/
theorem card_le_of_isAntichain_dvd {m : ℕ} {s : Finset ℕ} (hs : s ⊆ m.divisors)
    (h : IsAntichain (· ∣ ·) (s : Set ℕ)) :
    #s ≤ #{d ∈ m.divisors | Ω d = Ω m / 2} := by
  sorry

end Layer3

/-! ## Layer 4: Dedekind numbers and Hansel's theorem -/

section Layer4

/-- 4.1 The `n`-th Dedekind number: the number of monotone Boolean functions of `n` variables. -/
noncomputable def dedekind (n : ℕ) : ℕ :=
  Nat.card {f : Finset (Fin n) → Bool // Monotone f}

/-- 4.1 Dedekind numbers count antichains of subsets. -/
theorem dedekind_eq_card_antichains (n : ℕ) :
    dedekind n =
      Nat.card {𝒜 : Finset (Finset (Fin n)) // IsAntichain (· ⊆ ·) (𝒜 : Set (Finset (Fin n)))} := by
  sorry

/-- 4.2 The Boolean lattice has a symmetric chain decomposition with Hansel's complement property:
for consecutive `A ⋖ B ⋖ C` in a part `c`, the set `A ∪ (C \ B)` lies in a part with two fewer
elements. -/
theorem exists_isSymmetricChainDecomposition_hansel (n : ℕ) :
    ∃ P : Finpartition (Finset.univ : Finset (Finset (Fin n))),
      IsSymmetricChainDecomposition P n ∧
      ∀ c ∈ P.parts, ∀ A ∈ c, ∀ B ∈ c, ∀ C ∈ c, A ⋖ B → B ⋖ C →
        ∃ c' ∈ P.parts, A ∪ (C \ B) ∈ c' ∧ #c' + 2 = #c := by
  sorry

/-- 4.3 Hansel's theorem, lower bound. -/
theorem two_pow_choose_le_dedekind (n : ℕ) : 2 ^ n.choose (n / 2) ≤ dedekind n := by
  sorry

/-- 4.3 Hansel's theorem, upper bound. -/
theorem dedekind_le_three_pow_choose (n : ℕ) : dedekind n ≤ 3 ^ n.choose (n / 2) := by
  sorry

end Layer4

end TauCetiRoadmap.SymmetricChainDecompositions
