import Mathlib

/-! # Jack integral transforms: polynomial Dunkl input
The README is the roadmap. The rational expression below uses actual polynomial,
fraction-field and linear-map carriers. Its unique polynomial lifts and commutation
are pending proofs. Jack eigenfunctions are supplied by MacdonaldPolynomials;
the analytic Dunkl kernel, weighted measure and transform constructions remain
explicit prerequisites for the integral headlines. No opaque kernel is assumed.
` sorry ` goals specify pending proofs. -/
namespace TauCetiRoadmap.JackIntegralTransforms
noncomputable section
open scoped BigOperators

abbrev Poly (n : ℕ) := MvPolynomial (Fin n) ℂ
abbrev Rat (n : ℕ) := FractionRing (Poly n)

/-- The polynomial inclusion in its fraction field. -/
def embed {n : ℕ} (f : Poly n) : Rat n := algebraMap (Poly n) (Rat n) f

/-- Type-A Dunkl expression; the omitted diagonal summand is zero. -/
def dunklFraction {n : ℕ} (k : ℂ) (i : Fin n) (f : Poly n) : Rat n :=
  embed (MvPolynomial.pderiv i f) + algebraMap ℂ (Rat n) k *
    ∑ j : Fin n, if j = i then 0 else
      (embed f - embed (MvPolynomial.rename (Equiv.swap i j) f)) /
        (embed (MvPolynomial.X i) - embed (MvPolynomial.X j))

/-- Actual linear operators whose inclusions equal the explicit Dunkl formula. -/
def DunklCondition {n : ℕ} (k : ℂ) (D : Fin n → Module.End ℂ (Poly n)) : Prop :=
  ∀ i f, embed (D i f) = dunklFraction k i f

/-- Polynomial cancellation constructs a unique family of linear Dunkl operators. -/
theorem exists_unique_dunkl (n : ℕ) (k : ℂ) :
    ∃! D : Fin n → Module.End ℂ (Poly n), DunklCondition k D := by
  sorry

/-- Type-A Dunkl operators commute for every complex multiplicity. -/
theorem dunkl_commute {n : ℕ} (k : ℂ) (D : Fin n → Module.End ℂ (Poly n))
    (hD : DunklCondition k D) (i j : Fin n) (f : Poly n) :
    D i (D j f) = D j (D i f) := by
  sorry

/-- Permuting coordinates conjugates each operator to the correspondingly indexed one. -/
theorem dunkl_equivariant {n : ℕ} (k : ℂ) (D : Fin n → Module.End ℂ (Poly n))
    (hD : DunklCondition k D) (σ : Equiv.Perm (Fin n)) (i : Fin n) (f : Poly n) :
    D (σ i) (MvPolynomial.rename σ f) = MvPolynomial.rename σ (D i f) := by
  sorry
end
end TauCetiRoadmap.JackIntegralTransforms
