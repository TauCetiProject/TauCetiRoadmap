import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Set.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import TauCeti.NumberTheory.AbcConjecture

/-!
# Ordered blocks of integer radicals

**The definitive document is `README.md`.** This file suggests forms for the main results.
All headline targets are statable at the pinned revisions. They include the
logarithmic support estimate, the gap bound, the least length from a complete set of
three-position collisions, the square cutoff and the conditional existence theorem.
Proofs marked `sorry` are roadmap targets. The proved lemmas and examples check the definitions.
-/

namespace TauCetiRoadmap.RadicalPairs

open UniqueFactorizationMonoid

/-- The ordered radicals of the `k` consecutive integers starting at `n`. -/
def block (k n : ℕ) : Fin k → ℕ :=
  fun i => (n + i.val).primeFactors.prod id

/-- The union of the prime supports of the positive entries, with each prime counted once. -/
def blockSupport (k n : ℕ) : Finset ℕ :=
  Finset.univ.biUnion fun i : Fin k => (n + i.val).primeFactors

variable {x y k X : ℕ}

/-- Sanity check for §1.2. A prime in one common entry divides the gap. -/
theorem dvd_gap_of_block_eq (h : block k x = block k y)
    (i : Fin k) {p : ℕ} (hp : p ∈ (x + i.val).primeFactors) :
    p ∣ y - x := by
  have hd : p ∣ block k x i := Finset.dvd_prod_of_mem id hp
  rw [h] at hd
  have hy : p ∣ y + i.val := hd.trans (Nat.prod_primeFactors_dvd _)
  have hx : p ∣ x + i.val := (Nat.mem_primeFactors.mp hp).2.1
  simpa only [Nat.add_sub_add_right] using Nat.dvd_sub hy hx

/-- Sanity check for §1.1. Extending an equal block tests just its last entry. -/
theorem block_succ_eq_iff :
    block (k + 1) x = block (k + 1) y ↔
      block k x = block k y ∧
        (x + k).primeFactors.prod id = (y + k).primeFactors.prod id := by
  constructor
  · intro h
    exact ⟨funext (fun i => congrFun h i.castSucc), congrFun h (Fin.last k)⟩
  · rintro ⟨h, e⟩
    funext i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · exact e
    · exact congrFun h j

/-- §1.2. The common support lies among the prime divisors of the gap. -/
theorem blockSupport_of_eq (hx : 0 < x) (hxy : x < y) (h : block k x = block k y) :
    blockSupport k x = blockSupport k y ∧
    blockSupport k x ⊆ (y - x).primeFactors ∧
    (blockSupport k x).prod id ∣ y - x := by
  sorry

/-- §1.2. The logarithm of the gap bounds the total logarithmic weight of the support. -/
theorem blockSupport_log_bounds (hx : 0 < x) (hxy : x < y) (h : block k x = block k y) :
    (↑(blockSupport k x).card : ℝ) * Real.log 2 ≤ ∑ p ∈ blockSupport k x, Real.log p ∧
    (∑ p ∈ blockSupport k x, Real.log p) ≤ Real.log (y - x : ℕ) := by
  sorry

/-- A witness for `Nat.find`. The entry `(y - x) * x + 1` is coprime to the gap. -/
private theorem exists_disagreement (hx : 0 < x) (hxy : x < y) :
    ∃ i : ℕ, (x + i).primeFactors.prod id ≠ (y + i).primeFactors.prod id := by
  let i := (y - x) * x + 1 - x
  have hm : x ≤ (y - x) * x := Nat.le_mul_of_pos_left x (by omega)
  have he : x + i = (y - x) * x + 1 := by unfold i; omega
  obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd (show x + i ≠ 1 by omega)
  refine ⟨i, fun h => ?_⟩
  have hm' : p ∈ (x + i).primeFactors := Nat.mem_primeFactors.mpr ⟨hp, hd, by omega⟩
  have hy : p ∣ y + i :=
    (h ▸ Finset.dvd_prod_of_mem id hm' : p ∣ (y + i).primeFactors.prod id).trans
      (Nat.prod_primeFactors_dvd _)
  have hg : p ∣ y - x := by
    simpa only [Nat.add_sub_add_right] using Nat.dvd_sub hy hd
  rw [he] at hd
  exact hp.not_dvd_one ((Nat.dvd_add_right (dvd_mul_of_dvd_left hg x)).mp hd)

/-- §2.1. Least index of disagreement, with value zero outside the positive ordered domain. -/
def firstDisagreement (x y : ℕ) : ℕ :=
  if h : 0 < x ∧ x < y then Nat.find (exists_disagreement h.1 h.2) else 0

/-- §2.1. The first unequal entry occurs no later than the gap. -/
theorem firstDisagreement_le_gap (hx : 0 < x) (hxy : x < y) :
    firstDisagreement x y ≤ y - x := by
  sorry

/-- §2.1. An equal block must end before the first unequal entry. -/
theorem block_eq_iff_le_firstDisagreement (hx : 0 < x) (hxy : x < y) :
    block k x = block k y ↔ k ≤ firstDisagreement x y := by
  sorry

/-- §2.1. A block longer than the gap distinguishes the two starts. -/
theorem block_ne_of_gap_lt (hx : 0 < x) (hxy : x < y) (hk : y - x < k) :
    block k x ≠ block k y := by
  sorry

/-- §2.2. A block of length `f + 1` includes the first disagreement at index `f`. -/
def leastLength (T : Finset (ℕ × ℕ)) : ℕ :=
  max 3 (T.sup fun z => firstDisagreement z.1 z.2 + 1)

/-- §2.2. A complete finite set of length-three collisions determines the minimum. -/
theorem isLeast_of_complete {T : Finset (ℕ × ℕ)}
    (hT : ∀ a b : ℕ, (a, b) ∈ T ↔ 0 < a ∧ a < b ∧ block 3 a = block 3 b) :
    IsLeast {d : ℕ | Set.InjOn (block d) (Set.Ioi 0)} (leastLength T) := by
  sorry

/-- §2.2. Finiteness of the length-three collisions suffices for existence. -/
theorem exists_isLeast_of_finite
    (h : {z : ℕ × ℕ | 0 < z.1 ∧ z.1 < z.2 ∧ block 3 z.1 = block 3 z.2}.Finite) :
    ∃ d : ℕ, IsLeast {k | Set.InjOn (block k) (Set.Ioi 0)} d := by
  sorry

/-- Each ordered collision with positive starts and larger start at most `X`. -/
def collisions (k X : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (X + 1)) ×ˢ (Finset.range (X + 1))).filter
    (fun z => 0 < z.1 ∧ z.1 < z.2 ∧ block k z.1 = block k z.2)

/-- Sanity check for §3.1. The finite product imposes the intended bounds. -/
theorem mem_collisions :
    (x, y) ∈ collisions k X ↔ 0 < x ∧ x < y ∧ y ≤ X ∧ block k x = block k y := by
  simp only [collisions, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  constructor
  · rintro ⟨⟨_, hy⟩, hx, hxy, hb⟩
    exact ⟨hx, hxy, by omega, hb⟩
  · rintro ⟨hx, hxy, hy, hb⟩
    exact ⟨⟨by omega, by omega⟩, hx, hxy, hb⟩

/-- Sanity check for §3.1. One more entry filters the earlier collisions. -/
theorem collisions_succ (k X : ℕ) :
    collisions (k + 1) X = (collisions k X).filter (fun z =>
      (z.1 + k).primeFactors.prod id = (z.2 + k).primeFactors.prod id) := by
  ext ⟨x, y⟩
  rw [Finset.mem_filter, mem_collisions, mem_collisions, block_succ_eq_iff]
  simp only [and_assoc]

/-- Sanity check for §3.1. The finite set and the stated set count the same pairs. -/
theorem card_collisions (k X : ℕ) :
    (collisions k X).card =
      {z : ℕ × ℕ | 0 < z.1 ∧ z.1 < z.2 ∧ z.2 ≤ X ∧ block k z.1 = block k z.2}.ncard := by
  rw [← Set.ncard_coe_finset]
  apply congrArg Set.ncard
  ext ⟨x, y⟩
  exact mem_collisions

/-- §3.2. The cutoff hypothesis makes the bounded set complete. -/
theorem isLeast_of_cutoff
    (hX : ∀ a b : ℕ, 0 < a → a < b → block 3 a = block 3 b → b ≤ X) :
    IsLeast {d : ℕ | Set.InjOn (block d) (Set.Ioi 0)} (leastLength (collisions 3 X)) := by
  sorry

/-- §4.1. The abc conjecture gives a natural multiplier at exponent 3/2. -/
theorem exists_multiplier_of_abc (h : TauCeti.AbcConjecture) :
    ∃ K : ℕ, ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
      (c : ℝ) ≤ K * ((radical (a * b * c) : ℕ) : ℝ) ^ ((3 : ℝ) / 2) := by
  sorry

/-- §4.1. A common multiple of the primes of two neighbours bounds the smaller one. -/
theorem sq_le_of_prime_support {K A D : ℕ}
    (hK : ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
      (c : ℝ) ≤ K * ((radical (a * b * c) : ℕ) : ℝ) ^ ((3 : ℝ) / 2))
    (hA : 0 < A) (hD : 0 < D) (hs : ∀ p : ℕ, p.Prime → p ∣ A * (A + 1) → p ∣ D) :
    A ^ 2 ≤ K ^ 2 * D ^ 3 := by
  sorry

/-- §4.2. The square of the supplied multiplier bounds every larger start. -/
theorem le_sq_of_block_three_eq {K : ℕ}
    (hK : ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
      (c : ℝ) ≤ K * ((radical (a * b * c) : ℕ) : ℝ) ^ ((3 : ℝ) / 2))
    (hx : 0 < x) (hxy : x < y) (h : block 3 x = block 3 y) : y ≤ K ^ 2 := by
  sorry

/-- §4.2. The length obtained at the square cutoff is the least distinguishing length. -/
theorem isLeast_of_multiplier {K : ℕ}
    (hK : ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
      (c : ℝ) ≤ K * ((radical (a * b * c) : ℕ) : ℝ) ^ ((3 : ℝ) / 2)) :
    IsLeast {d : ℕ | Set.InjOn (block d) (Set.Ioi 0)}
      (leastLength (collisions 3 (K ^ 2))) := by
  sorry

/-- §4.2. Under the abc conjecture there is a least distinguishing length. -/
theorem exists_isLeast_of_abc (h : TauCeti.AbcConjecture) :
    ∃ d : ℕ, IsLeast {k | Set.InjOn (block k) (Set.Ioi 0)} d := by
  sorry

/-! ## Checks on small blocks -/

example : block 2 2 = block 2 8 := by
  funext i
  have hi : i.val = 0 ∨ i.val = 1 := by omega
  unfold block
  rcases hi with h | h
  · rw [h, Nat.add_zero, Nat.add_zero, show (8 : ℕ) = 2 ^ 3 by decide,
      Nat.primeFactors_pow _ (by decide : (3 : ℕ) ≠ 0)]
  · rw [h, show (8 : ℕ) + 1 = (2 + 1) ^ 2 by decide,
      Nat.primeFactors_pow _ (by decide : (2 : ℕ) ≠ 0)]

example : block 3 2 ≠ block 3 8 := by
  intro h
  have hn : (5 : ℕ) ∈ (10 : ℕ).primeFactors :=
    Nat.mem_primeFactors.mpr ⟨by decide, by decide, by decide⟩
  have he : (10 : ℕ).primeFactors.prod id = (4 : ℕ).primeFactors.prod id :=
    congrFun h.symm ⟨2, by decide⟩
  have hp : (5 : ℕ) ∣ (10 : ℕ).primeFactors.prod id := Finset.dvd_prod_of_mem id hn
  rw [he] at hp
  exact (by decide : ¬ (5 : ℕ) ∣ 4) (hp.trans (Nat.prod_primeFactors_dvd 4))

example : block 2 2 ≠ block 2 3 := by
  intro h
  have hd : (2 : ℕ) ∣ 3 - 2 :=
    dvd_gap_of_block_eq h ⟨0, by decide⟩ (Nat.mem_primeFactors.mpr
      ⟨Nat.prime_two, by decide, by decide⟩)
  exact (by decide : ¬ (2 : ℕ) ∣ 3 - 2) hd

example : collisions 0 3 = {(1, 2), (1, 3), (2, 3)} := by decide

example : firstDisagreement 0 1 = 0 := by simp [firstDisagreement]

example : firstDisagreement 2 2 = 0 := by simp [firstDisagreement]

example : leastLength ∅ = 3 := by simp [leastLength]

end TauCetiRoadmap.RadicalPairs
