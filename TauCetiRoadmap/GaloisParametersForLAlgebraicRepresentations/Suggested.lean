module

import Mathlib.GroupTheory.SemidirectProduct
import TauCeti.GroupTheory.CrossedCocycle.Continuous
import TauCeti.GroupTheory.CrossedCocycle.Splitting
import TauCeti.NumberTheory.GaloisRepresentation.TateTwist
import TauCeti.NumberTheory.Padics.Complex.HodgeTate.Twist
import TauCeti.NumberTheory.Padics.Complex.TateTwist
import TauCeti.RepresentationTheory.PeriodRing.FixedBasis

/-!
# Local conditions on Galois parameters for L-algebraic representations: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`.
This file is for headline statements that can be expressed using the pinned Mathlib
and Tau Ceti, with proofs left as `sorry`. None of the following five statements can
yet be expressed on those carriers.

* **§6.1, association of a Galois section to an automorphic representation.**
  The pin gives `SemidirectProduct`, `TauCeti.CrossedCocycle.semidirectHomEquiv`
  and `TauCeti.CrossedCocycle.continuousSubMulAction`. It lacks the pinned dual with
  its action for a given connected reductive group, hence the Galois-form L-group
  and its localizations of §§1.1–1.2. It also lacks the factored automorphic
  subquotient and the local L-algebraicity predicate of §§2.1–2.2. The conjunction
  needs the actual three relations of §§3.2, 4.2 and 5.2.
* **§7.1, independence of presentation.** The general space of automorphic forms
  with its commuting actions, its irreducible admissible subquotients and their
  restricted tensor presentations are missing. These are the two presentations
  compared by Flath factorization.
* **§7.2, normalized Satake comparison.** This requires the spherical representation
  of a reductive local group, the normalized Satake transform for its hyperspecial
  subgroup, the relative dual torus and the unramified L-parameter of §§3.1–3.2.
  A Hecke eigenvalue alone does not specify the comparison of Weil homomorphisms.
* **§7.3, real packet comparison.** The pin supplies
  `TauCeti.GKModule.IsHarishChandraModule`. The packet relation still needs real
  parabolic induction and the real L-parameter of the group with its involution
  from the parameter dictionary.
* **§7.4, construction of the Hodge–Tate cocharacter by Sen theory.** The pin supplies
  `Representation.periodComparison_surjective_iff_exists_basis` for a regular
  period ring. The comparison also needs the de Rham and Hodge–Tate realizations
  for the finite forms of §5.1, the Sen cocharacter in the algebraic image and
  the labelled infinitesimal class transported to the pinned dual of §1.3.

The global existence assertion of Buzzard–Gee, Conjecture 3.2.1, is outside these targets.

## Hodge–Tate convention for §§5.2 and 7.4

The p-adic cyclotomic character `χ_cyc` has Hodge–Tate weight **+1**. This is
the convention of Buzzard–Gee §2.4 and Tau Ceti's PadicHodgeTheory §4.6.
In weight `m` impose `γ • x = χ_cyc(γ)^m • x` on the original tensor product,
then project to the labelled coefficient factor and take the span. Equivalently,
take invariants after twisting by `−m`. For a de Rham representation the
corresponding graded piece is `gr^(−m) D_dR`.

Thus the Sen cocharacter `t ↦ t^Θ` acts by `t^m` on this piece after extension
of scalars. The predicted labelled class is `μ_j = λ_σ` after the transport in
Buzzard–Gee, corrected Remark 3.2.3. In the convention of Shin, Remark 3.1.3,
the same weight is written `−m` and the cocharacter is precomposed with inversion.
The representation is unchanged. In both conventions geometric Frobenius acts
on the cyclotomic line at a good place away from p by `q_v⁻¹`.
-/

namespace TauCetiRoadmap.GaloisParametersForLAlgebraicRepresentations

/-! ### Sign check for §5.2

On the Tate line `ℂ_p(r)`, the action is `x ↦ χ_cyc(γ)^r γ(x)`. Its weight-m
eigencondition has a nonzero solution exactly when `m = r`. Indeed, twisting
by `−m` reduces the question to the invariants of `ℂ_p(r − m)`. In particular
the cyclotomic line has weight +1 and its dual has weight −1.
-/

open PadicComplex in
example {p : ℕ} [Fact p.Prime] (K : IntermediateField ℚ_[p] (PadicAlgCl p))
    [FiniteDimensional ℚ_[p] K] (r m : ℤ) :
    (∃ x : ℂ_[p], x ≠ 0 ∧ ∀ γ : PadicAlgCl p ≃ₐ[K] PadicAlgCl p,
      TauCeti.padicComplexTateTwistContinuousRep p K r γ x = twist m γ.toRingEquiv * x) ↔
      m = r := by
  simp only [TauCeti.padicComplexTateTwistContinuousRep_apply, Algebra.smul_def, ← twist_def]
  constructor
  · rintro ⟨x, hx, h⟩
    by_contra hmr
    apply hx
    refine eq_zero_of_forall_cyclotomicCharacter_zpow_mul_smul_eq (K := K)
      (sub_ne_zero.mpr (Ne.symm hmr)) ?_
    intro γ
    rw [← twist_def, sub_eq_add_neg, twist_add, mul_comm (twist r _), mul_assoc, h γ,
      ← mul_assoc, twist_neg_mul_twist, one_mul]
  · rintro rfl
    exact ⟨1, one_ne_zero, fun γ ↦ by simp⟩

/-! ### Reading Tau Ceti's jump index

For a finite-dimensional space of Hodge–Tate maps, `PadicComplex.hodgeTateJump`
returns its dimension. In `PadicComplex.hodgeTateMaps j ρ γ u`, the API uses
`j` for the map of Galois groups and `γ` for the coefficient map. A
`γ`-semilinear map `f` satisfies
`f (ρ g v) = χ_cyc(j g)^(-u) • (j g • f v)` near the identity for each `v`.
So weight `m` of the representation contributes at **jump** `u = -m`.

Here is the check for Tau Ceti's actual cyclotomic line `ℤ_p(1)` over `ℚ_p`.
Its jump is −1, so evaluating the jump multiplicity at `-m` gives 1 precisely
for **weight** `m = +1`. This checks the index only. Section 5.2 needs the
projected subspaces themselves as well as their dimensions.
-/

open PadicComplex TauCeti Filter in
example {p : ℕ} [Fact p.Prime] (m : ℤ) :
    hodgeTateJump (MonoidHom.id _)
      (ContinuousRep.cyclotomicLine p ℚ_[p]).toRepresentation
      ((algebraMap ℚ_[p] ℂ_[p]).comp (algebraMap ℤ_[p] ℚ_[p])) (-m) =
        if m = 1 then 1 else 0 := by
  have h := hasHodgeTateJumps_of_cyclotomic
    (j := MonoidHom.id _)
    (ρ := (ContinuousRep.cyclotomicLine p ℚ_[p]).toRepresentation)
    (γ := (algebraMap ℚ_[p] ℂ_[p]).comp (algebraMap ℤ_[p] ℚ_[p]))
    (by simp) (fun x ↦ Eventually.of_forall fun g ↦
      smul_algebraMap (R := ℚ_[p]) (A := ℂ_[p]) g (x : ℚ_[p]))
    (fun g ↦ (localCyclotomicCharacter p ℚ_[p] g : ℤ_[p])) 1
    (Eventually.of_forall fun g ↦ by
      rw [localCyclotomicCharacter_apply p ℚ_[p] g, twist_def, zpow_one]
      rfl)
    (fun x ↦ Eventually.of_forall fun g ↦ ContinuousRep.cyclotomicLine_apply p ℚ_[p] g x)
  simpa [Multiset.count_singleton] using (hasHodgeTateJumps_iff _ _ _ _).mp h (-m)

end TauCetiRoadmap.GaloisParametersForLAlgebraicRepresentations
