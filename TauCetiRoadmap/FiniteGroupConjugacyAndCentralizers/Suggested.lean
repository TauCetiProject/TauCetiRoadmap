import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Field.ZMod
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
import Mathlib.Tactic.NormNum.Prime

/-!
# Explicit finite groups, conjugacy classes and centralizers: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

The file states, against the pinned Mathlib and each with `sorry`, the finiteness theorem of
README §0.1, the order bounds and the bound on `κ` of §0.3, the dihedral and generalized
quaternion class counts of §0.2, the class numbers of `PSL₂(F_q)` for every finite field
(§1.1) and of `PGL₂(F_q)` for odd `q` (§3.5), and values of `κ` on Mathlib's own carriers.
The one definition they need, `kappa`, has a real body.

Landau's bound `k(G) ≤ Q → |G| ≤ Q ^ 2 ^ (Q - 1)`, which §0.1 uses, is Tau Ceti's
`TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le` and is not restated.

Not stated here: the Frobenius-complement clause of §0.2 case 3, whose
`TauCeti.IsFrobeniusComplement` is Tau Ceti material outside this Mathlib-only file; and the
models given in the README by presentations or by the semilinear quotient `M(9)`, which have no
Mathlib carrier. The README specifies those targets.
-/

namespace TauCetiRoadmap.FiniteGroupConjugacyAndCentralizers

open Matrix

/-- `κ(G) = Σ_[g] k(C_G(g))`, summed over the conjugacy classes of `G` (README, Conventions).
Conjugate representatives have isomorphic centralizers, so the value does not depend on the
chosen representatives. -/
noncomputable def kappa (G : Type*) [Group G] : ℕ :=
  ∑ᶠ c : ConjClasses G,
    Nat.card (ConjClasses (Subgroup.centralizer ({Quotient.out c} : Set G)))

/-! ## Layer 0 -/

/-- README §0.1: for each `K ≥ 1`, the finite groups with at most `K` conjugacy classes form
finitely many isomorphism classes, each of order at most `K ^ 2 ^ (K - 1)`. -/
theorem exists_finite_family_of_card_conjClasses_le (K : ℕ) (hK : 1 ≤ K) :
    ∃ (ι : Type) (_ : Finite ι) (H : ι → Type) (_ : ∀ i, Group (H i)),
      (∀ i, Finite (H i) ∧ Nat.card (ConjClasses (H i)) ≤ K ∧
        Nat.card (H i) ≤ K ^ 2 ^ (K - 1)) ∧
      ∀ (G : Type) [Group G] [Finite G], Nat.card (ConjClasses G) ≤ K →
        ∃! i, Nonempty (G ≃* H i) := by
  sorry

/-- README §0.2 case 4: the dihedral group of order `2n`, `n ≥ 2` even, has `n / 2 + 3`
conjugacy classes. -/
theorem card_conjClasses_dihedralGroup_of_even {n : ℕ} (hn : Even n) (h2 : 2 ≤ n) :
    Nat.card (ConjClasses (DihedralGroup n)) = n / 2 + 3 := by
  sorry

/-- README §0.2 case 4: `κ` of the dihedral group of order `2n`, `n ≥ 2` even. -/
theorem kappa_dihedralGroup_of_even {n : ℕ} (hn : Even n) (h2 : 2 ≤ n) :
    kappa (DihedralGroup n) = n ^ 2 / 2 + 14 := by
  sorry

/-- README §0.2 cases 2 and 4: `κ` of the dihedral group of order `2n`, `n` odd. -/
theorem kappa_dihedralGroup_of_odd {n : ℕ} (hn : Odd n) :
    kappa (DihedralGroup n) = (n ^ 2 + 7) / 2 := by
  sorry

/-- README §0.2 case 5: the generalized quaternion group of order `4n` has `n + 3` conjugacy
classes. -/
theorem card_conjClasses_quaternionGroup (n : ℕ) [NeZero n] :
    Nat.card (ConjClasses (QuaternionGroup n)) = n + 3 := by
  sorry

/-- README §0.2 case 5: `κ` of the generalized quaternion group of order `4n`. -/
theorem kappa_quaternionGroup (n : ℕ) [NeZero n] :
    kappa (QuaternionGroup n) = 2 * n ^ 2 + 14 := by
  sorry

/-- README §0.3: a finite group with nontrivial centre and at most five conjugacy classes has
order at most eight (`ℓ(5) = 8`). -/
theorem card_le_eight_of_nontrivial_center (G : Type*) [Group G] [Finite G]
    (hZ : Nontrivial (Subgroup.center G)) (hk : Nat.card (ConjClasses G) ≤ 5) :
    Nat.card G ≤ 8 := by
  sorry

/-- README §0.3: a finite group with nontrivial centre and at most four conjugacy classes is
commutative, so its order is its class number (`ℓ(j) = j` for `j ≤ 4`). -/
theorem commute_of_nontrivial_center_of_card_conjClasses_le_four (G : Type*) [Group G]
    [Finite G] (hZ : Nontrivial (Subgroup.center G)) (hk : Nat.card (ConjClasses G) ≤ 4)
    (a b : G) : a * b = b * a := by
  sorry

/-- README §0.3: `k(G) ≥ 10 → κ(G) ≥ 3 k(G) + 21`. -/
theorem kappa_ge_of_ten_le (G : Type*) [Group G] [Finite G]
    (hk : 10 ≤ Nat.card (ConjClasses G)) :
    3 * Nat.card (ConjClasses G) + 21 ≤ kappa G := by
  sorry

/-- README §0.3: `κ(G) ≤ 50 → k(G) ≤ 9`. -/
theorem card_conjClasses_le_nine_of_kappa_le (G : Type*) [Group G] [Finite G]
    (h : kappa G ≤ 50) : Nat.card (ConjClasses G) ≤ 9 := by
  sorry

/-! ## Layer 1 -/

/-- README §1.1, odd `q`: `PSL₂(F_q)` has `(q + 5) / 2` conjugacy classes. -/
theorem card_conjClasses_PSL2_of_odd (F : Type*) [Field F] [Fintype F]
    (hq : Odd (Fintype.card F)) :
    Nat.card (ConjClasses (ProjectiveSpecialLinearGroup (Fin 2) F)) =
      (Fintype.card F + 5) / 2 := by
  sorry

/-- README §1.1, even `q`: `PSL₂(F_q)` has `q + 1` conjugacy classes. -/
theorem card_conjClasses_PSL2_of_even (F : Type*) [Field F] [Fintype F]
    (hq : Even (Fintype.card F)) :
    Nat.card (ConjClasses (ProjectiveSpecialLinearGroup (Fin 2) F)) = Fintype.card F + 1 := by
  sorry

/-- README §1.2: `κ(A₇) = 74`. -/
theorem kappa_alternatingGroup_seven : kappa (alternatingGroup (Fin 7)) = 74 := by
  sorry

/-- README §1.1 at `q = 5`: `κ(PSL₂(F₅)) = 22`. -/
theorem kappa_PSL2_five :
    haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 5)) = 22 := by
  sorry

/-- README §1.1 at `q = 7`: `κ(PSL₂(F₇)) = 32`. -/
theorem kappa_PSL2_seven :
    haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
    kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 7)) = 32 := by
  sorry

/-- README §1.1 at `q = 11`: `κ(PSL₂(F₁₁)) = 58`. -/
theorem kappa_PSL2_eleven :
    haveI : Fact (Nat.Prime 11) := ⟨by norm_num⟩
    kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11)) = 58 := by
  sorry

/-- README §1.1 at `q = 13`: `κ(PSL₂(F₁₃)) = 74`. -/
theorem kappa_PSL2_thirteen :
    haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩
    kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 13)) = 74 := by
  sorry

/-! ## Layer 3 -/

/-- `PGL₂(F) = GL₂(F)/F^×`, the quotient by the centre (README §3.5). -/
abbrev PGL2 (F : Type*) [Field F] : Type _ :=
  GL (Fin 2) F ⧸ Subgroup.center (GL (Fin 2) F)

/-- README §3.5, odd `q`: `PGL₂(F_q)` has `q + 2` conjugacy classes. -/
theorem card_conjClasses_PGL2_of_odd (F : Type*) [Field F] [Fintype F]
    (hq : Odd (Fintype.card F)) :
    Nat.card (ConjClasses (PGL2 F)) = Fintype.card F + 2 := by
  sorry

/-- README §3.5 at `q = 7`: `κ(PGL₂(F₇)) = 65`. -/
theorem kappa_PGL2_seven :
    haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
    kappa (PGL2 (ZMod 7)) = 65 := by
  sorry

end TauCetiRoadmap.FiniteGroupConjugacyAndCentralizers
