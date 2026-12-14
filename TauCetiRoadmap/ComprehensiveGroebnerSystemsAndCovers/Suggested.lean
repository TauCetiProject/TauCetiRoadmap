module

public import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
public import TauCeti.RingTheory.MvPolynomial.Groebner.Homogeneous
public import TauCeti.RingTheory.MvPolynomial.Groebner.Map

/-!
# Comprehensive Gröbner systems and Gröbner covers: target signatures

The roadmap is `README.md`. This file sketches selected signatures with admitted theorems.
The README specifies the complete API, the gluing statements and the checks.
-/

public section

namespace TauCetiRoadmap.ComprehensiveGroebnerSystemsAndCovers

open MvPolynomial

attribute [local instance] MvPolynomial.gradedAlgebra

variable {A σ : Type*} [CommRing A]

/-- The extension of a polynomial ideal to the residue field of a parameter prime. -/
noncomputable def fiberIdeal (I : Ideal (MvPolynomial σ A)) (p : PrimeSpectrum A) :
    Ideal (MvPolynomial σ p.asIdeal.ResidueField) :=
  I.map (MvPolynomial.map (algebraMap A p.asIdeal.ResidueField))

/-- The leading exponents of the nonzero elements of a fibre ideal. -/
noncomputable def fiberLeadingExponents (m : MonomialOrder σ) (I : Ideal (MvPolynomial σ A))
    (p : PrimeSpectrum A) : Set (σ →₀ ℕ) :=
  m.degree '' {f | f ∈ fiberIdeal I p ∧ f ≠ 0}

/-- A condition given by vanishing on an ideal and nonvanishing of one coefficient. -/
structure BasicCondition (A : Type*) [CommRing A] where
  equations : Ideal A
  inequation : A

def BasicCondition.carrier (c : BasicCondition A) : Set (PrimeSpectrum A) :=
  PrimeSpectrum.zeroLocus (c.equations : Set A) ∩
    (PrimeSpectrum.basicOpen c.inequation : Set (PrimeSpectrum A))

abbrev BasicCondition.coordinateRing (c : BasicCondition A) :=
  Localization.Away (Ideal.Quotient.mk c.equations c.inequation)

noncomputable def BasicCondition.coefficientMap (c : BasicCondition A) :
    A →+* c.coordinateRing :=
  (algebraMap (A ⧸ c.equations) c.coordinateRing).comp (Ideal.Quotient.mk c.equations)

noncomputable def chartIdeal (I : Ideal (MvPolynomial σ A)) (c : BasicCondition A) :
    Ideal (MvPolynomial σ c.coordinateRing) :=
  I.map (MvPolynomial.map c.coefficientMap)

/-- A polynomial list that specializes correctly on its basic condition. -/
structure SystemBranch (m : MonomialOrder σ) (I : Ideal (MvPolynomial σ A)) where
  condition : BasicCondition A
  polynomials : Finset (MvPolynomial σ A)
  subset : (↑polynomials : Set (MvPolynomial σ A)) ⊆ I
  specializes : ∀ p ∈ condition.carrier,
    m.IsGroebnerBasis
      (MvPolynomial.map (algebraMap A p.asIdeal.ResidueField) '' (polynomials : Set _))
      (fiberIdeal I p)

/-- The polynomial list gives a Gröbner basis at every parameter prime. -/
def IsComprehensiveGroebnerBasis (m : MonomialOrder σ) (I : Ideal (MvPolynomial σ A))
    (G : Finset (MvPolynomial σ A)) : Prop :=
  (↑G : Set (MvPolynomial σ A)) ⊆ I ∧
    ∀ p : PrimeSpectrum A, m.IsGroebnerBasis
      (MvPolynomial.map (algebraMap A p.asIdeal.ResidueField) '' (G : Set _)) (fiberIdeal I p)

/-- §2.2, disjoint polynomial branches with constant leading exponents. -/
theorem exists_disjoint_system [IsNoetherianRing A] [Finite σ] (m : MonomialOrder σ)
    (I : Ideal (MvPolynomial σ A)) :
    ∃ (n : ℕ) (branches : Fin n → SystemBranch m I),
      (∀ p : PrimeSpectrum A, ∃ i, p ∈ (branches i).condition.carrier) ∧
      Pairwise (fun i j => Disjoint (branches i).condition.carrier (branches j).condition.carrier) ∧
      ∀ i p q, p ∈ (branches i).condition.carrier → q ∈ (branches i).condition.carrier →
        fiberLeadingExponents m I p = fiberLeadingExponents m I q := by
  sorry

/-- §2.3, a comprehensive Gröbner basis that generates the original ideal. -/
theorem exists_comprehensiveGroebnerBasis [IsNoetherianRing A] [Finite σ] (m : MonomialOrder σ)
    (I : Ideal (MvPolynomial σ A)) :
    ∃ G : Finset (MvPolynomial σ A),
      IsComprehensiveGroebnerBasis m I G ∧ Ideal.span (G : Set _) = I := by
  sorry

/-- §3.2, each homogeneous stratum is locally closed and has reduced bases on basic charts. -/
theorem homogeneous_fiberLeadingExponents_has_chart_bases [IsNoetherianRing A] [Finite σ]
    (m : MonomialOrder σ) (I : Ideal (MvPolynomial σ A))
    (hI : I.IsHomogeneous (homogeneousSubmodule σ A)) (p : PrimeSpectrum A) :
    let S := {q | fiberLeadingExponents m I q = fiberLeadingExponents m I p}
    IsLocallyClosed S ∧
      ∀ q ∈ S, ∃ s : A,
        let c : BasicCondition A := ⟨PrimeSpectrum.vanishingIdeal S, s⟩
        q ∈ c.carrier ∧ c.carrier ⊆ S ∧
          ∃ G : Finset (MvPolynomial σ c.coordinateRing),
            m.IsReducedGroebnerBasis (G : Set _) (chartIdeal I c) := by
  sorry

end TauCetiRoadmap.ComprehensiveGroebnerSystemsAndCovers
