import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Field.ZMod
import Mathlib.FieldTheory.Finite.GaloisField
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

The file states, against the pinned Mathlib and each with `sorry`, Landau's order bound and the
finiteness theorem of README §0.1, the order bounds and the bound on `κ` of §0.3, the
generalized quaternion class count and the dihedral and quaternion values of `κ` of §0.2, the
class numbers of `PSL₂(F_q)` for every finite field (§1.1) and of `PGL₂(F_q)` for odd `q`
(§3.5), and the values of `κ` of the catalogue models that have a Mathlib carrier: `A₆`, `A₇`,
`PSL₂(F_q)` for `q = 5, 7, 8, 11, 13`, `S₄`, `S₅`, `PGL₂(F₇)`, `SL₂(F₃)` and `GL₂(F₃)`. The one
definition they need, `kappa`, has a real body.

The even dihedral class count `n / 2 + 3` of §0.2 case 4 is Tau Ceti's
`TauCeti.card_conjClasses_dihedralGroup_even` at the pinned commit, and the odd count is
Mathlib's `DihedralGroup.card_conjClasses_odd`; neither is restated.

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

/-- README §0.1, Landau's bound: a group with at most `Q` conjugacy classes has order at most
`Q ^ 2 ^ (Q - 1)`. An infinite group has `Nat.card G = 0`, so no finiteness hypothesis is
needed. -/
theorem natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le {G : Type*} [Group G] {Q : ℕ}
    (hQ : Nat.card (ConjClasses G) ≤ Q) : Nat.card G ≤ Q ^ 2 ^ (Q - 1) := by
  sorry

/-- README §0.1: for each `K ≥ 1`, the finite groups with at most `K` conjugacy classes form
finitely many isomorphism classes, each of order at most `K ^ 2 ^ (K - 1)`. -/
theorem exists_finite_family_of_card_conjClasses_le (K : ℕ) (hK : 1 ≤ K) :
    ∃ (ι : Type) (_ : Finite ι) (H : ι → Type) (_ : ∀ i, Group (H i)),
      (∀ i, Finite (H i) ∧ Nat.card (ConjClasses (H i)) ≤ K ∧
        Nat.card (H i) ≤ K ^ 2 ^ (K - 1)) ∧
      ∀ (G : Type) [Group G] [Finite G], Nat.card (ConjClasses G) ≤ K →
        ∃! i, Nonempty (G ≃* H i) := by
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
theorem card_conjClasses_PSL2_of_odd (F : Type*) [Field F] [Finite F]
    (hq : Odd (Nat.card F)) :
    Nat.card (ConjClasses (ProjectiveSpecialLinearGroup (Fin 2) F)) = (Nat.card F + 5) / 2 := by
  sorry

/-- README §1.1, even `q`: `PSL₂(F_q)` has `q + 1` conjugacy classes. -/
theorem card_conjClasses_PSL2_of_even (F : Type*) [Field F] [Finite F]
    (hq : Even (Nat.card F)) :
    Nat.card (ConjClasses (ProjectiveSpecialLinearGroup (Fin 2) F)) = Nat.card F + 1 := by
  sorry

/-- README §1.1 at `q = 9`, through `A₆ ≅ PSL₂(F₉)`: `κ(A₆) = 44`. -/
theorem kappa_alternatingGroup_six : kappa (alternatingGroup (Fin 6)) = 44 := by
  sorry

/-- README §1.1 at `q = 8`: `κ(PSL₂(F₈)) = 74`. -/
theorem kappa_PSL2_eight : kappa (ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)) = 74 := by
  sorry

/-- README §1.2: `κ(A₇) = 74`. -/
theorem kappa_alternatingGroup_seven : kappa (alternatingGroup (Fin 7)) = 74 := by
  sorry

/-- README §1.1 at `q = 5`: `κ(PSL₂(F₅)) = 22`. -/
theorem kappa_PSL2_five : kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 5)) = 22 := by
  sorry

/-- README §1.1 at `q = 7`: `κ(PSL₂(F₇)) = 32`. -/
theorem kappa_PSL2_seven : kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 7)) = 32 := by
  sorry

/-- README §1.1 at `q = 11`: `κ(PSL₂(F₁₁)) = 58`. -/
theorem kappa_PSL2_eleven : kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11)) = 58 := by
  sorry

/-- README §1.1 at `q = 13`: `κ(PSL₂(F₁₃)) = 74`. -/
theorem kappa_PSL2_thirteen : kappa (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 13)) = 74 := by
  sorry

/-! ## Layer 3 -/

/-- `PGL₂(F) = GL₂(F)/F^×`, the quotient by the centre (README §3.5). -/
abbrev PGL2 (F : Type*) [Field F] : Type _ :=
  GL (Fin 2) F ⧸ Subgroup.center (GL (Fin 2) F)

/-- README §3.5, odd `q`: `PGL₂(F_q)` has `q + 2` conjugacy classes. -/
theorem card_conjClasses_PGL2_of_odd (F : Type*) [Field F] [Finite F]
    (hq : Odd (Nat.card F)) :
    Nat.card (ConjClasses (PGL2 F)) = Nat.card F + 2 := by
  sorry

/-- README §3.3: `κ(S₄) = 21`. -/
theorem kappa_perm_four : kappa (Equiv.Perm (Fin 4)) = 21 := by
  sorry

/-- README §3.3: `κ(S₅) = 39`. -/
theorem kappa_perm_five : kappa (Equiv.Perm (Fin 5)) = 39 := by
  sorry

/-- `7` is prime, so `ZMod 7` is the field `F₇`. -/
instance fact_prime_seven : Fact (Nat.Prime 7) := ⟨by norm_num⟩

/-- README §3.5 at `q = 7`: `κ(PGL₂(F₇)) = 65`. -/
theorem kappa_PGL2_seven : kappa (PGL2 (ZMod 7)) = 65 := by
  sorry

/-- README §3.7, on the determinant-one matrix group over `F₃`: `κ(SL₂(F₃)) = 42`. -/
theorem kappa_SL2_three : kappa (SpecialLinearGroup (Fin 2) (ZMod 3)) = 42 := by
  sorry

/-- README §3.8, on the general linear group over `F₃`: `κ(GL₂(F₃)) = 56`. -/
theorem kappa_GL2_three : kappa (GL (Fin 2) (ZMod 3)) = 56 := by
  sorry

end TauCetiRoadmap.FiniteGroupConjugacyAndCentralizers
