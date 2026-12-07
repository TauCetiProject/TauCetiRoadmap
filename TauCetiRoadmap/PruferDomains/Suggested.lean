import Mathlib

/-!
# Prüfer domains: target signatures

The roadmap is `README.md`; this file is not the roadmap. It defines Prüfer domains and states
the roadmap's characterization theorems against the pinned Mathlib, each with `sorry`.

A Prüfer domain is an integral domain in which every nonzero finitely generated ideal is
invertible, as a fractional ideal in the fraction field. A field is a Prüfer domain, and so is
every Bézout domain; the zero ideal is never invertible, which is why the definition and every
ideal-theoretic statement below exclude it where it matters.
-/

open Polynomial
open scoped nonZeroDivisors

namespace TauCetiRoadmap.PruferDomains

universe u

/-! ## Layer 1: the definition and the local characterization -/

/-- 1.1 A Prüfer domain: an integral domain in which every nonzero finitely generated ideal `I`
is invertible, that is, its image in the fractional ideals of `FractionRing R` is a unit. -/
class IsPruferDomain (R : Type*) [CommRing R] [IsDomain R] : Prop where
  /-- 1.1 Every nonzero finitely generated ideal is an invertible fractional ideal. -/
  isUnit_coeIdeal : ∀ I : Ideal R, I.FG → I ≠ ⊥ →
    IsUnit (I : FractionalIdeal R⁰ (FractionRing R))

section Ideals

variable (R : Type*) [CommRing R] [IsDomain R]

/-- 1.2 A domain is a Prüfer domain exactly when every nonzero ideal with two generators is
invertible. -/
theorem isPruferDomain_iff_span_pair :
    IsPruferDomain R ↔ ∀ a b : R, Ideal.span {a, b} ≠ ⊥ →
      IsUnit ((Ideal.span {a, b} : Ideal R) : FractionalIdeal R⁰ (FractionRing R)) := by
  sorry

/-- 1.3 A domain is a Prüfer domain exactly when its localization at every prime ideal is a
valuation ring, exactly when its localization at every maximal ideal is a valuation ring. The
third condition is the hypothesis of
`Module.Flat.flat_iff_torsion_eq_bot_of_valuationRing_localization_isMaximal`. -/
theorem isPruferDomain_tfae_valuationRing_localization :
    List.TFAE
      [IsPruferDomain R,
        ∀ (P : Ideal R) [P.IsPrime], ValuationRing (Localization.AtPrime P),
        ∀ (P : Ideal R) [P.IsMaximal], ValuationRing (Localization P.primeCompl)] := by
  sorry

/-- 1.4 A domain is a Dedekind domain exactly when it is a Noetherian Prüfer domain. -/
theorem isDedekindDomain_iff_isPruferDomain_and_isNoetherianRing :
    IsDedekindDomain R ↔ IsPruferDomain R ∧ IsNoetherianRing R := by
  sorry

/-! ## Layer 2: ideal arithmetic -/

/-- 2.1 Cancellation. The following are equivalent: `R` is a Prüfer domain; every nonzero
finitely generated ideal `I` can be cancelled, `I * B = I * C → B = C`; every ideal `J`
contained in a finitely generated ideal `I` is a multiple `J = I * K` of it. -/
theorem isPruferDomain_tfae_cancel :
    List.TFAE
      [IsPruferDomain R,
        ∀ I B C : Ideal R, I.FG → I ≠ ⊥ → I * B = I * C → B = C,
        ∀ I J : Ideal R, I.FG → J ≤ I → ∃ K : Ideal R, J = I * K] := by
  sorry

/-- 2.2 Distributivity. The following are equivalent: `R` is a Prüfer domain;
`A * (B ⊓ C) = A * B ⊓ A * C` for all ideals; `A ⊓ (B ⊔ C) = (A ⊓ B) ⊔ (A ⊓ C)` for all
ideals, that is, the lattice of ideals is distributive. -/
theorem isPruferDomain_tfae_distrib :
    List.TFAE
      [IsPruferDomain R,
        ∀ A B C : Ideal R, A * (B ⊓ C) = A * B ⊓ A * C,
        ∀ A B C : Ideal R, A ⊓ (B ⊔ C) = (A ⊓ B) ⊔ (A ⊓ C)] := by
  sorry

/-- 2.3 A domain is a Prüfer domain exactly when `(I ⊔ J) * (I ⊓ J) = I * J` for all ideals
`I` and `J` (Lombardi–Quitté state it for finitely generated ideals). -/
theorem isPruferDomain_iff_sup_mul_inf :
    IsPruferDomain R ↔ ∀ I J : Ideal R, (I ⊔ J) * (I ⊓ J) = I * J := by
  sorry

/-- 2.4 The content formula. A domain is a Prüfer domain exactly when the content ideal is
multiplicative on `R[X]`: `c(f * g) = c(f) * c(g)` for all polynomials `f` and `g`. -/
theorem isPruferDomain_iff_contentIdeal_mul :
    IsPruferDomain R ↔
      ∀ f g : R[X], (f * g).contentIdeal = f.contentIdeal * g.contentIdeal := by
  sorry

end Ideals

/-! ## Layer 3: flat and projective modules -/

section Modules

variable (R : Type u) [CommRing R] [IsDomain R]

/-- 3.1 The following are equivalent: `R` is a Prüfer domain; every torsion-free `R`-module (in
the universe of `R`) is flat; every finitely generated ideal of `R` is flat. -/
theorem isPruferDomain_tfae_flat :
    List.TFAE
      [IsPruferDomain R,
        ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module.IsTorsionFree R M], Module.Flat R M,
        ∀ I : Ideal R, I.FG → Module.Flat R I] := by
  sorry

/-- 3.2 A domain is a Prüfer domain exactly when every finitely generated torsion-free module
(in the universe of `R`) is projective. -/
theorem isPruferDomain_iff_projective_of_finite_isTorsionFree :
    IsPruferDomain R ↔ ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]
      [Module.IsTorsionFree R M], Module.Projective R M := by
  sorry

end Modules

/-! ## Layer 4: overrings and integral closure -/

section Overrings

variable (R : Type*) [CommRing R] [IsDomain R]

/-- 4.1 Let `R` be an integrally closed local domain with fraction field `K`, and let `u ∈ K` be a
root of a polynomial `p ∈ R[X]` one of whose coefficients is a unit. Then `u` or `u⁻¹` lies in
`R`. -/
theorem isInteger_or_isInteger_inv_of_aeval_eq_zero [IsLocalRing R] [IsIntegrallyClosed R]
    (K : Type*) [Field K] [Algebra R K] [IsFractionRing R K] {p : R[X]} {i : ℕ}
    (hi : IsUnit (p.coeff i)) {u : K} (hu : aeval u p = 0) :
    IsLocalization.IsInteger R u ∨ IsLocalization.IsInteger R u⁻¹ := by
  sorry

/-- 4.2 Overrings. The following are equivalent: `R` is a Prüfer domain; every ring between
`R` and its fraction field is a Prüfer domain; every ring between `R` and its fraction field is
integrally closed. -/
theorem isPruferDomain_tfae_overring :
    List.TFAE
      [IsPruferDomain R,
        ∀ T : Subalgebra R (FractionRing R), IsPruferDomain T,
        ∀ T : Subalgebra R (FractionRing R), IsIntegrallyClosed T] := by
  sorry

/-- 4.3 Krull's theorem. The integral closure of a Prüfer domain `R` in an algebraic extension
`L` of its fraction field `K` is a Prüfer domain. -/
theorem isPruferDomain_integralClosure [IsPruferDomain R] (K L : Type*) [Field K] [Field L]
    [Algebra R K] [IsFractionRing R K] [Algebra K L] [Algebra R L] [IsScalarTower R K L]
    [Algebra.IsAlgebraic K L] :
    IsPruferDomain (integralClosure R L) := by
  sorry

end Overrings

end TauCetiRoadmap.PruferDomains
