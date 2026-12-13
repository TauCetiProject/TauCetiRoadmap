import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Set.Card
import Mathlib.Data.Fintype.Pi

/-!
# Ordered blocks of integer radicals

**The definitive document is `README.md`.** These examples suggest interfaces for selected
targets in §§1.1, 1.2 and 3.1. The computation here uses an exhaustive finite product.
It supplies neither an upper bound on all collisions nor a value of the universal length.

The companion classification uses the [OpenAI mathematics release of 12 December
2026](https://github.com/openai/math/blob/main/history.md#december-12-2026).
The examples below depend only on Mathlib.

Adam Henriksson, *Two consecutive radical equalities and
a counting theorem*, §§1 and 4.2 (https://zenodo.org/records/25138645).
-/

namespace TauCeti.RadicalPairs

/-- The radical at each of the `k` consecutive positions starting at `n`. -/
def block (k n : ℕ) : Fin k → ℕ :=
  fun i => (n + i.val).primeFactors.prod id

variable {x y k X : ℕ}

/-- A prime detected at a common position must divide the gap. -/
theorem dvd_gap_of_block_eq (h : block k x = block k y)
    (i : Fin k) {p : ℕ} (hp : p ∈ (x + i.val).primeFactors) :
    p ∣ y - x := by
  have hd : p ∣ block k x i := Finset.dvd_prod_of_mem id hp
  rw [h] at hd
  have hy : p ∣ y + i.val := hd.trans (Nat.prod_primeFactors_dvd _)
  have hx : p ∣ x + i.val := (Nat.mem_primeFactors.mp hp).2.1
  simpa only [Nat.add_sub_add_right] using Nat.dvd_sub hy hx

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

/-- Each ordered collision with positive starts and larger start at most `X`. -/
def collisions (k X : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (X + 1)) ×ˢ (Finset.range (X + 1))).filter
    (fun z => 0 < z.1 ∧ z.1 < z.2 ∧ block k z.1 = block k z.2)

theorem mem_collisions :
    (x, y) ∈ collisions k X ↔ 0 < x ∧ x < y ∧ y ≤ X ∧ block k x = block k y := by
  simp only [collisions, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  constructor
  · rintro ⟨⟨_, hy⟩, hx, hxy, hb⟩
    exact ⟨hx, hxy, by omega, hb⟩
  · rintro ⟨hx, hxy, hy, hb⟩
    exact ⟨⟨by omega, by omega⟩, hx, hxy, hb⟩

theorem collisions_succ (k X : ℕ) :
    collisions (k + 1) X = (collisions k X).filter (fun z =>
      (z.1 + k).primeFactors.prod id = (z.2 + k).primeFactors.prod id) := by
  ext ⟨x, y⟩
  rw [Finset.mem_filter, mem_collisions, mem_collisions, block_succ_eq_iff]
  simp only [and_assoc]

theorem card_collisions (k X : ℕ) :
    (collisions k X).card =
      {z : ℕ × ℕ | 0 < z.1 ∧ z.1 < z.2 ∧ z.2 ≤ X ∧ block k z.1 = block k z.2}.ncard := by
  rw [← Set.ncard_coe_finset]
  apply congrArg Set.ncard
  ext ⟨x, y⟩
  exact mem_collisions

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

end TauCeti.RadicalPairs
