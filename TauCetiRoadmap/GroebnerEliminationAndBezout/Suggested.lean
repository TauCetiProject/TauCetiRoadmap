import Mathlib
import TauCeti.LinearAlgebra.Projectivization.AffineChart
import TauCeti.LinearAlgebra.Projectivization.ZeroLocus
import TauCeti.RingTheory.GradedAlgebra.HilbertSeries.RegularElement
import TauCeti.RingTheory.GradedAlgebra.Homogeneous.Quotient
import TauCeti.RingTheory.GradedAlgebra.Quotient
import TauCeti.RingTheory.MvPolynomial.Dehomogenization
import TauCeti.RingTheory.MvPolynomial.Groebner.Basic
import TauCeti.RingTheory.MvPolynomial.Groebner.Reduced
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.Ideal
import TauCeti.RingTheory.MvPolynomial.ZeroDimensional.Multiplicity

/-!
# Gröbner bases, elimination and Bézout's theorem: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are Buchberger's criterion with `t`-representations
`MonomialOrder.isGroebnerBasis_span_of_forall_hasRepresentationBelowLcm`, the first criterion
`MonomialOrder.isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero` and the second criterion
`MonomialOrder.hasRepresentationBelowLcm_of_degree_le_sup`; the extension theorem
`exists_extension`; the degree of the Hilbert polynomial as a Krull dimension
`ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one` with the vanishing criterion
`hilbertPolynomial_eq_zero_iff`, the projective weak Nullstellensatz
`projectiveZeroLocus_eq_empty_iff` and the dimension theorem
`ringKrullDim_quotient_vanishingIdeal_eq_natDegree_hilbertPolynomial_add_one`; Hermann's bounds
`exists_mulVec_eq_totalDegree_le` and `exists_linearCombination_totalDegree_le`, and the bounds
for reduced Gröbner bases `totalDegree_le_of_isReducedGroebnerBasis_of_isHomogeneous` and
`exists_totalDegree_le_of_isReducedGroebnerBasis`; Bézout's theorem for `n` equations
`finrank_quotient_eq_prod_totalDegree`; and Bézout's theorem for plane curves `bezout_plane` with
the bound `ncard_projectiveZeroLocus_le_mul` over any field. The other statements with `sorry`
support them: the remainder `0` as a `t`-representation (1.1), the Hilbert polynomial of the
polynomial ring (4.1), and the multiplicity
of a projective point in any chart and in any linear chart, with its comparison, for two
relatively prime forms in three variables, with the length of the quotient of the local ring of
the chart by the two dehomogenized equations (6.4).

Eleven statements are proved here; they are API and not targets:
`MonomialOrder.HasTRepresentation.mono`, `MonomialOrder.HasTRepresentation.add`,
`MonomialOrder.HasTRepresentation.monomial_mul`,
`mem_radical_iff_map_rename_some_sup_span_eq_top`, `isReducedGroebnerBasis_singleton_one_iff`,
`hilbertPolynomial_eq_of_eventually_eq`,
`projectiveZeroLocus_span_range_eq_complexProjectiveZeroLocus`,
`mk_mem_projectiveZeroLocus_iff`, `hilbertFunction_sup_span_singleton_add` (the Hilbert
function modulo one regular form), `mem_affineOpen_chartIndex` and
`projectivePointMultiplicity_eq_zero_of_notMem`.

The specialization of a resultant into an algebraically closed field (2.1) is not stated here:
it is consumed from PolynomialRemainderSequencesAndResultants 7.1.

The README's other targets are stated there in prose, each because it is one step from a
Lean-named statement or from a supplier, or because it is a step of a route: the zero
representation and the Gröbner test by disjoint leading monomials of Layer 1; the common root of
two specializations (the form of the consumed statement used in 2.2), the corollary for a
constant leading coefficient and the geometric extension theorem of Layer 2; radical membership
for a generating set and its Gröbner decision in Layer 3; the Hilbert function of the polynomial
ring, Krull dimension by independent variables (a step of the route of 4.3), the affine-cone
form of the
projective weak Nullstellensatz and the vanishing criterion over an algebraically closed field in
Layer 4; the cone families of 5.3 and the extended order, the small weights and the passage to the
reduced basis of 5.4, which are steps of the routes of Layer 5; and, in Layer 6, the degrees
below the degree of a regular form, the regularity of forms with a finite quotient (consumed
from another roadmap), the count with multiplicity, the count of distinct solutions, the Hilbert
function of two relatively prime forms and the affine bound. Three statements of the README are
Tau Ceti's and are cited there, not restated: the existence of the Hilbert polynomial with its
degree bound (`TauCeti.GradedModule.hilbertSerre_field`, 4.1), the powers of the variables in an
ideal without projective zeros (`TauCeti.exists_homogeneous_coordinate_certificate`, 4.4), and
the Hilbert series of a quotient by a weakly regular sequence of forms
(`TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`, 6.1).

After each layer, under a line comment, `#check` pins the Mathlib lemmas, and the lemmas of the
Tau Ceti modules imported here, whose exact form a route of that layer depends on. Tau Ceti lemmas
of modules that no statement of this file needs are named, with their files, in the docstrings of
the statements whose routes use them; among them are the theorems on lengths of quotients by two
equations of `TauCeti/RingTheory/Intersection/Basic.lean`, which are stated for Mathlib's
`Module.length` and define nothing.

Conventions. Polynomials are Mathlib's `MvPolynomial`; leading monomials and coefficients are
those of a Mathlib `MonomialOrder` (`MonomialOrder.degree`, `MonomialOrder.leadingCoeff`),
compared through `MonomialOrder.toSyn`, and the S-polynomial is Mathlib's
`MonomialOrder.sPolynomial`. Remainders and Gröbner bases are Tau Ceti's
`MonomialOrder.IsRemainder` and `MonomialOrder.IsGroebnerBasis`. Gradings are Mathlib's
`MvPolynomial.homogeneousSubmodule`, with the graded-algebra instance
`MvPolynomial.gradedAlgebra` made local; homogeneous ideals are Mathlib's `Ideal.IsHomogeneous`.
Projective space is Mathlib's `Projectivization`, with Tau Ceti's standard affine charts
`Projectivization.affineChart`; a polynomial vanishes at a projective point when it vanishes on
its line, as in Tau Ceti's `TauCeti.complexProjectiveZeroLocus`
(`TauCeti.mem_complexProjectiveZeroLocus`). The definitions carry no `sorry`.

The declarations live in the namespace `TauCetiRoadmap.GroebnerEliminationAndBezout`; in Tau Ceti
they belong to the namespace `TauCeti`. The Hilbert function, through Tau Ceti's
`TauCeti.GradedAlgebra.quotientPiece`, is a verbatim local copy of the definition of
MacaulayHilbertFunctions (Conventions, item 3). The multiplicity of an affine point is Tau Ceti's
`MvPolynomial.pointMultiplicity`
(`TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.lean`), the definition of
ZeroDimensionalIdeals 2.1. The Hilbert polynomial is that of GroebnerGeometry 4.9, which defines
it in words. This file has no definition of it: the theorems of Layer 4 are stated for every
`P : ℚ[X]` whose values are those of the Hilbert function in all large degrees, and there is at
most one (`hilbertPolynomial_eq_of_eventually_eq`).

Tau Ceti declarations named in the README's *Scope and ownership* and not used here:
`TauCeti.ComplexProjectiveSpace.chartIndex`
(`TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean`), a chart index over `ℂ`
taken by choice; `MonomialOrder.exists_sPolynomialStep_completion`
(`TauCeti/RingTheory/MvPolynomial/Groebner/SPolynomialCompletion.lean`), S-polynomial completion;
`Ideal.homogenization` (`TauCeti/RingTheory/MvPolynomial/Homogenization.lean`), the
homogenization of an ideal at a coordinate; and `MvPolynomial.charpoly_lmul_eq_finprod`
(`TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.lean`), Stickelberger's formula.
-/

noncomputable section

open MvPolynomial
open scoped LinearAlgebra.Projectivization

attribute [local instance] MvPolynomial.gradedAlgebra

universe u

namespace TauCetiRoadmap.GroebnerEliminationAndBezout

/-! ## Local copy of a definition owned by another roadmap -/

section LocalCopies

variable {k : Type*} [Field k] {n : ℕ}

/-- Verbatim copy of the definition of MacaulayHilbertFunctions (Conventions, item 3): the
Hilbert function of `k[X 0, …, X (n-1)] ⧸ I`: the dimension of the image of the homogeneous
polynomials of degree `d` in the quotient. -/
noncomputable def hilbertFunction (I : Ideal (MvPolynomial (Fin n) k)) (d : ℕ) : ℕ :=
  Module.finrank k (TauCeti.GradedAlgebra.quotientPiece (homogeneousSubmodule (Fin n) k) I d)

end LocalCopies

/-! ## Layer 1: Buchberger's criteria -/

namespace MonomialOrder

section CommRing

variable {σ R : Type*} [CommRing R] (m : _root_.MonomialOrder σ)

/-- 1.1 A `t`-representation of `f` with respect to `G`: `f = ∑ q_b b` with finitely many nonzero
`q_b`, and `deg b + deg q_b ≤ t` for every `b` with `q_b ≠ 0`. -/
def HasTRepresentation (G : Set (MvPolynomial σ R)) (t : σ →₀ ℕ) (f : MvPolynomial σ R) :
    Prop :=
  ∃ q : G →₀ MvPolynomial σ R,
    f = Finsupp.linearCombination (MvPolynomial σ R) (fun b : G ↦ (b : MvPolynomial σ R)) q ∧
      ∀ b : G, q b ≠ 0 → m.toSyn (m.degree (b : MvPolynomial σ R) + m.degree (q b)) ≤ m.toSyn t

/-- 1.1 The S-polynomial of `g₁` and `g₂` is `0` or has a `t`-representation with respect to `G`
for some `t` strictly below `lcm(lm g₁, lm g₂)`. -/
def HasRepresentationBelowLcm (G : Set (MvPolynomial σ R)) (g₁ g₂ : MvPolynomial σ R) : Prop :=
  m.sPolynomial g₁ g₂ = 0 ∨
    ∃ t, m.toSyn t < m.toSyn (m.degree g₁ ⊔ m.degree g₂) ∧
      HasTRepresentation m G t (m.sPolynomial g₁ g₂)

variable {m} {G : Set (MvPolynomial σ R)} {t t' : σ →₀ ℕ} {f f₁ f₂ : MvPolynomial σ R}

/-- 1.1 A remainder `0` of `f` on division by `G`, in the sense of Tau Ceti's
`MonomialOrder.IsRemainder`, is a representation of degree at most `deg f`. -/
theorem isRemainder_zero_iff_hasTRepresentation :
    m.IsRemainder f G 0 ↔ HasTRepresentation m G (m.degree f) f := by
  sorry

/-- 1.1 A `t`-representation is a `t'`-representation for every `t' ≥ t`. -/
theorem HasTRepresentation.mono (h : HasTRepresentation m G t f)
    (hle : m.toSyn t ≤ m.toSyn t') : HasTRepresentation m G t' f := by
  obtain ⟨q, hq, hdeg⟩ := h
  exact ⟨q, hq, fun b hb ↦ (hdeg b hb).trans hle⟩

/-- 1.1 `t`-representations add. Proved API. -/
theorem HasTRepresentation.add (h₁ : HasTRepresentation m G t f₁)
    (h₂ : HasTRepresentation m G t f₂) : HasTRepresentation m G t (f₁ + f₂) := by
  obtain ⟨q₁, rfl, h₁⟩ := h₁
  obtain ⟨q₂, rfl, h₂⟩ := h₂
  refine ⟨q₁ + q₂, (map_add _ _ _).symm, fun b hb ↦ ?_⟩
  rw [Finsupp.add_apply] at hb ⊢
  by_cases hb₁ : q₁ b = 0
  · rw [hb₁, zero_add] at hb ⊢
    exact h₂ b hb
  by_cases hb₂ : q₂ b = 0
  · rw [hb₂, add_zero]
    exact h₁ b hb₁
  rw [map_add] at *
  refine (add_le_add_right (m.degree_add_le (f := q₁ b) (g := q₂ b)) _).trans ?_
  rcases le_total (m.toSyn (m.degree (q₁ b))) (m.toSyn (m.degree (q₂ b))) with h | h
  · simpa [max_eq_right h] using h₂ b hb₂
  · simpa [max_eq_left h] using h₁ b hb₁

/-- 1.1 Multiplying by a term `c xᵃ` shifts the bound by `a`. Proved API: the proof uses the
inequality `deg(c xᵃ q) ≤ a + deg q` (Mathlib's `MonomialOrder.degree_mul_le` and
`MonomialOrder.degree_monomial_le`), which holds over a ring with zero divisors. -/
theorem HasTRepresentation.monomial_mul (h : HasTRepresentation m G t f) (a : σ →₀ ℕ) (c : R) :
    HasTRepresentation m G (a + t) (monomial a c * f) := by
  obtain ⟨q, rfl, hq⟩ := h
  refine ⟨monomial a c • q, by rw [map_smul, smul_eq_mul], fun b hb ↦ ?_⟩
  rw [Finsupp.smul_apply, smul_eq_mul] at hb ⊢
  have hqb : q b ≠ 0 := fun h0 ↦ hb (by rw [h0, mul_zero])
  have h1 : m.toSyn (m.degree (monomial a c * q b)) ≤ m.toSyn a + m.toSyn (m.degree (q b)) := by
    have h0 := m.degree_mul_le (f := monomial a c) (g := q b)
    rw [map_add] at h0
    exact h0.trans (add_le_add_left (m.degree_monomial_le c) _)
  have h2 := hq b hqb
  rw [map_add] at h2 ⊢
  rw [map_add]
  calc m.toSyn (m.degree (b : MvPolynomial σ R)) + m.toSyn (m.degree (monomial a c * q b))
      ≤ m.toSyn (m.degree (b : MvPolynomial σ R)) + (m.toSyn a + m.toSyn (m.degree (q b))) :=
        add_le_add_right h1 _
    _ = m.toSyn a + (m.toSyn (m.degree (b : MvPolynomial σ R)) + m.toSyn (m.degree (q b))) :=
        add_left_comm _ _ _
    _ ≤ m.toSyn a + m.toSyn t := add_le_add_right h2 _

/-- 1.2 Buchberger's criterion with `t`-representations: if the nonzero members of `G` have unit
leading coefficients and every S-polynomial of two members of `G` is `0` or has a
representation below the lcm of their leading monomials, then `G` is a Gröbner basis of the ideal
it generates, in the sense of Tau Ceti's `MonomialOrder.IsGroebnerBasis`. The route follows Tau
Ceti's proof of `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`
(`TauCeti/RingTheory/MvPolynomial/Groebner/Buchberger.lean`); the converse is Tau Ceti's
`MonomialOrder.IsGroebnerBasis.isRemainder_sPolynomial_zero` in the same file. -/
theorem isGroebnerBasis_span_of_forall_hasRepresentationBelowLcm
    (hG : ∀ g ∈ G, g ≠ 0 → IsUnit (m.leadingCoeff g))
    (h : ∀ g₁ ∈ G, ∀ g₂ ∈ G, HasRepresentationBelowLcm m G g₁ g₂) :
    m.IsGroebnerBasis G (Ideal.span G) := by
  sorry

/-- 1.3 Buchberger's first criterion: over a ring without zero divisors, if the leading monomials
of `g` and `h` are coprime, then `0` is a remainder of `S(g, h)` on division by any set
containing `g` and `h`. -/
theorem isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero [NoZeroDivisors R]
    {g h : MvPolynomial σ R} (hgh : m.degree g ⊓ m.degree h = 0) (hg : g ∈ G) (hh : h ∈ G) :
    m.IsRemainder (m.sPolynomial g h) G 0 := by
  sorry

/-- 1.4 Buchberger's second criterion: if the leading coefficient of `p` is a unit, its leading
monomial divides `lcm(lm g₁, lm g₂)`, and `S(g₁, p)` and `S(p, g₂)` have representations below
their lcms, then so does `S(g₁, g₂)`. -/
theorem hasRepresentationBelowLcm_of_degree_le_sup {g₁ g₂ p : MvPolynomial σ R}
    (hp : IsUnit (m.leadingCoeff p)) (hle : m.degree p ≤ m.degree g₁ ⊔ m.degree g₂)
    (h₁ : HasRepresentationBelowLcm m G g₁ p) (h₂ : HasRepresentationBelowLcm m G p g₂) :
    HasRepresentationBelowLcm m G g₁ g₂ := by
  sorry

end CommRing

end MonomialOrder

-- Route tools of Layer 1: the formula for Mathlib's S-polynomial, the degree of a nonzero
-- S-polynomial, and the leading exponent of a product.
#check @MonomialOrder.sPolynomial_def
#check @MonomialOrder.degree_sPolynomial_lt_sup_degree
#check @MonomialOrder.degree_mul

/-! ## Layer 2: resultants and the extension theorem -/

section Extension

variable {K : Type*} [Field K] [IsAlgClosed K] {n : ℕ}

/-- 2.2 The extension theorem: over an algebraically closed field, a common zero `a` of the first
elimination ideal of `Ideal.span S` at which the leading coefficient in `X 0` of some member of
`S` does not vanish extends to a common zero `(a₀, a)` of `Ideal.span S`. The leading coefficient
in `X 0` is taken through Mathlib's `MvPolynomial.finSuccEquiv`. The route applies the
specialization of Mathlib's `Polynomial.resultant` into an algebraically closed field, which is
7.1 of PolynomialRemainderSequencesAndResultants and is not restated here. -/
theorem exists_extension {S : Set (MvPolynomial (Fin (n + 1)) K)} {a : Fin n → K}
    (ha : ∀ f ∈ (Ideal.span S).comap (rename Fin.succ).toRingHom, eval a f = 0)
    (hc : ∃ f ∈ S, eval a (finSuccEquiv K n f).leadingCoeff ≠ 0) :
    ∃ a₀ : K, ∀ f ∈ Ideal.span S, eval (Fin.cons a₀ a : Fin (n + 1) → K) f = 0 := by
  sorry

end Extension

-- Route tool of Layer 2: the resultant as a combination of the two polynomials.
#check @Polynomial.exists_mul_add_mul_eq_C_resultant

/-! ## Layer 3: radical membership -/

/-- 3.1 Radical membership (Rabinowitsch): over any commutative ring, `f` lies in the radical of
`I` exactly when `I` and `f y - 1`, in one more variable `y = X none`, generate the unit ideal. -/
theorem mem_radical_iff_map_rename_some_sup_span_eq_top {σ R : Type*} [CommRing R]
    {I : Ideal (MvPolynomial σ R)} {f : MvPolynomial σ R} :
    f ∈ I.radical ↔
      I.map (rename (R := R) (σ := σ) some) ⊔ Ideal.span {rename some f * X none - 1} = ⊤ := by
  have h := Ideal.mem_comap_rename_some_map_rename_some_sup_span_iff (I := I) (f := f) (g := 1)
  rw [Ideal.mem_comap, map_one] at h
  simp only [mul_one] at h
  rw [Ideal.eq_top_iff_one, h]
  rfl

/-- 3.2 Over a nontrivial commutative ring, `{1}` is a reduced Gröbner basis of `I`, in the sense
of Tau Ceti's `MonomialOrder.IsReducedGroebnerBasis`, exactly when `I` is the unit ideal. -/
theorem isReducedGroebnerBasis_singleton_one_iff {σ R : Type*} [CommRing R] [Nontrivial R]
    (m : _root_.MonomialOrder σ) {I : Ideal (MvPolynomial σ R)} :
    m.IsReducedGroebnerBasis {1} I ↔ I = ⊤ := by
  refine ⟨fun h ↦ (Ideal.eq_top_iff_one I).2 (h.isGroebnerBasis.subset rfl), ?_⟩
  rintro rfl
  have h1 : m.leadingTerm (1 : MvPolynomial σ R) = 1 := by
    simp [_root_.MonomialOrder.leadingTerm]
  refine ⟨_root_.MonomialOrder.IsGroebnerBasis.mk (Set.subset_univ _) ?_, ?_, ?_, ?_⟩
  · rw [Set.image_singleton, h1, Ideal.span_singleton_one]
    exact (Ideal.eq_top_iff_one _).2 (Ideal.subset_span ⟨1, Submodule.mem_top, h1⟩)
  · rintro g rfl
    exact one_ne_zero
  · rintro g rfl
    exact m.leadingCoeff_one
  · rintro g rfl c - h rfl hne
    exact absurd rfl hne

-- Route tools of Layer 3: the zero localization, for the second reading of the route of 3.1, and
-- the uniqueness of the reduced basis over a field, for the corollary of 3.2.
#check @IsLocalization.subsingleton_iff
#check @MonomialOrder.existsUnique_isReducedGroebnerBasis

/-! ## Layer 4: Hilbert polynomials and dimension -/

section Hilbert

variable {k : Type*} [Field k] {n : ℕ}

/-- 4.1 Uniqueness of the Hilbert polynomial: two polynomials that agree with the Hilbert function
in all large degrees are equal. This holds for every ideal. Proved API. -/
theorem hilbertPolynomial_eq_of_eventually_eq {I : Ideal (MvPolynomial (Fin n) k)}
    {P Q : Polynomial ℚ}
    (hP : ∀ᶠ s in Filter.atTop, (hilbertFunction I s : ℚ) = P.eval (s : ℚ))
    (hQ : ∀ᶠ s in Filter.atTop, (hilbertFunction I s : ℚ) = Q.eval (s : ℚ)) :
    Q = P := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hQ.and hP)
  refine Polynomial.eq_of_infinite_eval_eq _ _
    (Set.infinite_of_injective_forall_mem (f := fun s : ℕ ↦ ((N + s : ℕ) : ℚ)) ?_ ?_)
  · intro a b hab
    simpa using hab
  · intro s
    have hs := hN (N + s) (Nat.le_add_right N s)
    exact hs.1.symm.trans hs.2

/-- 4.1 The Hilbert polynomial of the polynomial ring in `n` variables is Mathlib's Hilbert
polynomial of `1/(1 - X)ⁿ`, `Polynomial.hilbertPoly 1 n`, which is `0` for `n = 0`: its values are
those of the Hilbert function of `⊥` in all large degrees. The route counts the forms of degree
`s` by Tau Ceti's `TauCeti.finrank_homogeneousSubmodule_eq_multichoose`
(`TauCeti/RingTheory/MvPolynomial/Finrank.lean`). -/
theorem hilbertPolynomial_bot (n : ℕ) :
    ∀ᶠ s in Filter.atTop, (hilbertFunction (⊥ : Ideal (MvPolynomial (Fin n) k)) s : ℚ) =
      (Polynomial.hilbertPoly (1 : Polynomial ℚ) n).eval (s : ℚ) := by
  sorry

/-- 4.3 For a homogeneous ideal `I` and a nonzero polynomial `P` whose values are those of the
Hilbert function of `I` in all large degrees (the Hilbert polynomial of `I`), the degree of `P`
is one less than the Krull dimension of the quotient. The route counts standard monomials by Tau
Ceti's `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
(`TauCeti/RingTheory/MvPolynomial/Groebner/Homogeneous.lean`) and compares the count with the
Krull dimension through the prose target of 4.2, whose route uses Tau Ceti's
`AlgebraicIndependent.natCard_le_ringKrullDim` and
`TauCeti.exists_algebraicIndependent_of_le_ringKrullDim`
(`TauCeti/RingTheory/KrullDimension/FiniteType.lean`). -/
theorem ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one
    {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) {P : Polynomial ℚ}
    (hP : ∀ᶠ s in Filter.atTop, (hilbertFunction I s : ℚ) = P.eval (s : ℚ)) (hP0 : P ≠ 0) :
    ringKrullDim (MvPolynomial (Fin n) k ⧸ I) = (P.natDegree + 1 : ℕ) := by
  sorry

/-- 4.3 The Hilbert polynomial `P` of a homogeneous ideal `I` (a polynomial whose values are
those of the Hilbert function of `I` in all large degrees) vanishes exactly when a power of the
ideal of the variables, Mathlib's `MvPolynomial.idealOfVars`, lies in `I`. -/
theorem hilbertPolynomial_eq_zero_iff {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) {P : Polynomial ℚ}
    (hP : ∀ᶠ s in Filter.atTop, (hilbertFunction I s : ℚ) = P.eval (s : ℚ)) :
    P = 0 ↔ ∃ r : ℕ, idealOfVars (Fin n) k ^ r ≤ I := by
  sorry

/-- 4.4 The projective zero set of an ideal: the lines of `k^σ` (Mathlib's
`Projectivization.submodule`) on which every member of `I` vanishes. This is the convention of
Tau Ceti's `TauCeti.complexProjectiveZeroLocus`, over any field and for an ideal; it does not
choose a representative. -/
def projectiveZeroLocus {σ : Type*} (I : Ideal (MvPolynomial σ k)) : Set (ℙ k (σ → k)) :=
  {p | ∀ f ∈ I, ∀ v ∈ p.submodule, eval v f = 0}

/-- 4.4 Over `ℂ`, the projective zero set of the ideal generated by a family is Tau Ceti's zero
locus of the family. -/
theorem projectiveZeroLocus_span_range_eq_complexProjectiveZeroLocus {N : ℕ} {ι : Type*}
    (p : ι → MvPolynomial (Fin N) ℂ) :
    projectiveZeroLocus (Ideal.span (Set.range p)) = TauCeti.complexProjectiveZeroLocus p := by
  ext L
  rw [TauCeti.mem_complexProjectiveZeroLocus]
  refine ⟨fun h i v hv ↦ h (p i) (Ideal.subset_span ⟨i, rfl⟩) v hv, fun h f hf v hv ↦ ?_⟩
  have hker : Ideal.span (Set.range p) ≤ RingHom.ker (eval v) :=
    Ideal.span_le.mpr <| Set.range_subset_iff.mpr fun i ↦ h i v hv
  exact hker hf

/-- 4.4 For a homogeneous ideal, membership does not depend on the representative. Proved
API. -/
theorem mk_mem_projectiveZeroLocus_iff {σ : Type*} {I : Ideal (MvPolynomial σ k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ k)) {v : σ → k} (hv : v ≠ 0) :
    Projectivization.mk k v hv ∈ projectiveZeroLocus I ↔ ∀ f ∈ I, eval v f = 0 := by
  constructor
  · intro h f hf
    exact h f hf v
      (by rw [Projectivization.submodule_mk]; exact Submodule.mem_span_singleton_self v)
  · intro h f hf w hw
    rw [Projectivization.submodule_mk, Submodule.mem_span_singleton] at hw
    obtain ⟨c, rfl⟩ := hw
    rw [← sum_homogeneousComponent f, map_sum]
    refine Finset.sum_eq_zero fun d _ ↦ ?_
    have hd : homogeneousComponent d f ∈ I := by
      have := hI d hf
      exact (decomposition.decompose'_apply f d) ▸ this
    rw [(homogeneousComponent_isHomogeneous d f).eval_smul, h _ hd, mul_zero]

/-- 4.4 The projective weak Nullstellensatz. -/
theorem projectiveZeroLocus_eq_empty_iff [IsAlgClosed k] {σ : Type*} [Finite σ]
    {I : Ideal (MvPolynomial σ k)} (hI : I.IsHomogeneous (homogeneousSubmodule σ k)) :
    projectiveZeroLocus I = ∅ ↔ ∃ r : ℕ, idealOfVars σ k ^ r ≤ I := by
  sorry

/-- 4.5 The dimension theorem: over an algebraically closed field, if `V(I)` is nonempty and `P`
is the Hilbert polynomial of `I` (a polynomial whose values are those of the Hilbert function of
`I` in all large degrees), the coordinate ring of the affine cone has Krull dimension
`deg P + 1`, that is, `dim V(I) = deg P`. Affine zero sets and their ideals are Mathlib's
`MvPolynomial.zeroLocus` and `MvPolynomial.vanishingIdeal`. -/
theorem ringKrullDim_quotient_vanishingIdeal_eq_natDegree_hilbertPolynomial_add_one
    [IsAlgClosed k] {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) {P : Polynomial ℚ}
    (hP : ∀ᶠ s in Filter.atTop, (hilbertFunction I s : ℚ) = P.eval (s : ℚ))
    (hV : (projectiveZeroLocus I).Nonempty) :
    ringKrullDim (MvPolynomial (Fin n) k ⧸ vanishingIdeal k (zeroLocus k I)) =
      (P.natDegree + 1 : ℕ) := by
  sorry

end Hilbert

-- Route tools of Layer 4: the coefficients of `p/(1 - X)^d` as values of Mathlib's Hilbert
-- polynomial, the Nullstellensatz, and the line of a projective point.
#check @Polynomial.coeff_mul_invOneSubPow_eq_hilbertPoly_eval
#check @MvPolynomial.vanishingIdeal_zeroLocus_eq_radical
#check @Projectivization.submodule_mk

/-! ## Layer 5: degree bounds -/

section DegreeBounds

open Matrix

/-- 5.1 Hermann's bound for linear systems: a solvable system `A y = b` over `F[x₁, …, x_N]` with
entries of degree at most `d` and right side of degree at most `D` has a solution of degree at
most `D + (#rows + d + 2) ^ (4 ^ N)`. The product `A *ᵥ y` is Mathlib's `Matrix.mulVec`; over a
finite field the route passes to Mathlib's `AlgebraicClosure`. -/
theorem exists_mulVec_eq_totalDegree_le {F : Type*} [Field F] (N : ℕ) {ι κ : Type*} [Fintype ι]
    [Fintype κ] (A : Matrix ι κ (MvPolynomial (Fin N) F)) (b : ι → MvPolynomial (Fin N) F)
    {d D : ℕ} (hA : ∀ i j, (A i j).totalDegree ≤ d) (hb : ∀ i, (b i).totalDegree ≤ D)
    (hsolv : ∃ y, A *ᵥ y = b) :
    ∃ y, A *ᵥ y = b ∧ ∀ j, (y j).totalDegree ≤ D + (Fintype.card ι + d + 2) ^ (4 ^ N) := by
  sorry

/-- 5.2 Hermann's bound for ideal membership: cofactors of degree at most
`deg f + (d + 2) ^ (8 ^ n)`, whatever the number of generators. -/
theorem exists_linearCombination_totalDegree_le {F : Type*} [Field F] {n d : ℕ}
    {S : Set (MvPolynomial (Fin n) F)} (hS : ∀ b ∈ S, b.totalDegree ≤ d)
    {f : MvPolynomial (Fin n) F} (hf : f ∈ Ideal.span S) :
    ∃ q : S →₀ MvPolynomial (Fin n) F,
      f = Finsupp.linearCombination _ (fun b : S ↦ (b : MvPolynomial (Fin n) F)) q ∧
        ∀ b, (q b).totalDegree ≤ f.totalDegree + (d + 2) ^ (8 ^ n) := by
  sorry

/-- 5.3 The bound by cone decompositions: the reduced Gröbner basis of an ideal generated by forms
of degree at most `d`, for any monomial order, has degrees at most `(d + 2) ^ (3 ^ N)`. The route
uses Tau Ceti's `MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous` and
`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
(`TauCeti/RingTheory/MvPolynomial/Groebner/Homogeneous.lean`). -/
theorem totalDegree_le_of_isReducedGroebnerBasis_of_isHomogeneous {F : Type*} [Field F]
    {N d : ℕ} (m : _root_.MonomialOrder (Fin N)) {S : Set (MvPolynomial (Fin N) F)}
    (hS : ∀ q ∈ S, ∃ e ≤ d, q.IsHomogeneous e) {G : Set (MvPolynomial (Fin N) F)}
    (hG : m.IsReducedGroebnerBasis G (Ideal.span S)) {g : MvPolynomial (Fin N) F} (hg : g ∈ G) :
    g.totalDegree ≤ (d + 2) ^ (3 ^ N) := by
  sorry

/-- 5.4 The doubly exponential bound for reduced Gröbner bases of arbitrary ideals. The route
realizes finitely many comparisons of the order by a weight through Tau Ceti's
`MonomialOrder.exists_pos_weight_lt` (`TauCeti/Data/Finsupp/MonomialOrder/Weight.lean`). -/
theorem exists_totalDegree_le_of_isReducedGroebnerBasis :
    ∃ c : ℕ, ∀ (F : Type u) [Field F] (n d : ℕ) (m : _root_.MonomialOrder (Fin n))
      (S : Set (MvPolynomial (Fin n) F)), (∀ b ∈ S, b.totalDegree ≤ d) →
        ∀ G, m.IsReducedGroebnerBasis G (Ideal.span S) → ∀ g ∈ G,
          g.totalDegree ≤ (d + 2) ^ (c ^ n) := by
  sorry

end DegreeBounds

-- Route tools of Layer 5: reduced bases exist and have minimal leading exponents; a polynomial
-- is the dehomogenization of a form of any degree at least its own, with the same coefficients;
-- Hadamard's bound for a determinant.
#check @MonomialOrder.exists_isReducedGroebnerBasis
#check @MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le
#check @TauCeti.exists_isHomogeneous_dehomogenize_eq
#check @TauCeti.coeff_dehomogenize_of_isHomogeneous
#check @Matrix.det_le

/-! ## Layer 6: Bézout's theorem -/

section Bezout

variable {k : Type*} [Field k] {n : ℕ}

/-- 6.1 One regular form: if `f` is a form of degree `d` regular on `k[x] ⧸ I`, then
`HF_{I + (f)}(d + s) + HF_I(s) = HF_I(d + s)`. Proved API: `k[x] ⧸ I` is graded by Tau Ceti's
`TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece`, the third isomorphism theorem identifies
the pieces of `(k[x] ⧸ I) ⧸ (f̄)` with those of `k[x] ⧸ (I + (f))`
(`TauCeti.GradedAlgebra.map_quotientPiece_quotientPiece`), and Tau Ceti's
`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add` is the exact sequence of
multiplication by `f̄`. The Hilbert series of a quotient by a weakly regular sequence of forms,
used by 6.3 and 6.5, is Tau Ceti's
`TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`
(`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularSequence.lean`); regular sequences are
Mathlib's `RingTheory.Sequence.IsWeaklyRegular`. -/
theorem hilbertFunction_sup_span_singleton_add {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) {f : MvPolynomial (Fin n) k} {d : ℕ}
    (hf : f.IsHomogeneous d) (hreg : IsSMulRegular (MvPolynomial (Fin n) k ⧸ I) f) (s : ℕ) :
    hilbertFunction (I ⊔ Ideal.span {f}) (d + s) + hilbertFunction I s =
      hilbertFunction I (d + s) := by
  classical
  let 𝒜 := homogeneousSubmodule (Fin n) k
  let := TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece 𝒜 I hI
  have hp : Ideal.Quotient.mk I f ∈ TauCeti.GradedAlgebra.quotientPiece 𝒜 I d :=
    TauCeti.GradedAlgebra.mk_mem_quotientPiece 𝒜 I ((mem_homogeneousSubmodule d f).2 hf)
  have hleft : IsLeftRegular (Ideal.Quotient.mk I f) := by
    intro a b hab
    apply hreg
    exact (Algebra.smul_def f a).trans (hab.trans (Algebra.smul_def f b).symm)
  have hstep := TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add
    (TauCeti.GradedAlgebra.quotientPiece 𝒜 I) hp hleft s
  have hdim (m : ℕ) :
      Module.finrank k (TauCeti.GradedAlgebra.quotientPiece
        (TauCeti.GradedAlgebra.quotientPiece 𝒜 I)
        (Ideal.span {Ideal.Quotient.mk I f}) m) = hilbertFunction (I ⊔ Ideal.span {f}) m := by
    have hmap := TauCeti.GradedAlgebra.map_quotientPiece_quotientPiece 𝒜 I (Ideal.span {f}) m
    let e := (DoubleQuot.quotQuotEquivQuotSupₐ k I (Ideal.span {f})).toLinearEquiv
    have h := (e.finrank_map_eq _).symm.trans (congrArg
      (fun q : Submodule k (MvPolynomial (Fin n) k ⧸ (I ⊔ Ideal.span {f})) ↦
        Module.finrank k q) hmap)
    have key : ∀ J, J = (Ideal.span {f}).map (Ideal.Quotient.mk I) →
        Module.finrank k (TauCeti.GradedAlgebra.quotientPiece
          (TauCeti.GradedAlgebra.quotientPiece 𝒜 I) J m) =
            hilbertFunction (I ⊔ Ideal.span {f}) m := by
      rintro _ rfl
      exact h
    exact key _ (by rw [Ideal.map_span, Set.image_singleton])
  rw [hdim] at hstep
  exact hstep

/-- 6.3 Bézout's theorem for `n` equations: if the leading forms of `f₁, …, fₙ` have a
finite-dimensional quotient, so has `f₁, …, fₙ`, of dimension `∏ deg fᵢ`. -/
theorem finrank_quotient_eq_prod_totalDegree {f : Fin n → MvPolynomial (Fin n) k}
    (hlead : Module.Finite k (MvPolynomial (Fin n) k ⧸
      Ideal.span (Set.range fun i ↦ homogeneousComponent (f i).totalDegree (f i)))) :
    Module.Finite k (MvPolynomial (Fin n) k ⧸ Ideal.span (Set.range f)) ∧
      Module.finrank k (MvPolynomial (Fin n) k ⧸ Ideal.span (Set.range f)) =
        ∏ i, (f i).totalDegree := by
  sorry

open scoped Classical in
/-- 6.4 The standard chart of a point of `ℙⁿ`: the first of Tau Ceti's standard affine opens
`Projectivization.affineOpen` that contains it, found by Mathlib's `Fin.find`; one exists by
`Projectivization.exists_mem_affineOpen`. -/
def chartIndex (p : ℙ k (Fin (n + 1) → k)) : Fin (n + 1) :=
  Fin.find (fun i ↦ p ∈ Projectivization.affineOpen i) (Projectivization.exists_mem_affineOpen p)

/-- 6.4 A point lies in the standard affine open of its chart index. -/
theorem mem_affineOpen_chartIndex (p : ℙ k (Fin (n + 1) → k)) :
    p ∈ Projectivization.affineOpen (chartIndex p) := by
  classical
  exact Fin.find_spec (p := fun i ↦ p ∈ Projectivization.affineOpen i) _

/-- 6.4 The multiplicity of a point of `ℙⁿ` for an ideal of `k[x₀, …, xₙ]`: Tau Ceti's
multiplicity `MvPolynomial.pointMultiplicity` of its coordinates in Tau Ceti's standard affine
chart `Projectivization.affineChart`, at the first chart containing the point, for the
dehomogenized ideal. -/
def projectivePointMultiplicity (I : Ideal (MvPolynomial (Fin (n + 1)) k))
    (p : ℙ k (Fin (n + 1) → k)) : ℕ :=
  pointMultiplicity (I.map (TauCeti.dehomogenize (chartIndex p)).toRingHom)
    (Projectivization.affineChart (chartIndex p) p)

/-- 6.4 For a homogeneous ideal the multiplicity may be computed in any chart containing the
point. -/
theorem projectivePointMultiplicity_eq {I : Ideal (MvPolynomial (Fin (n + 1)) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) k)) {v : Fin (n + 1) → k}
    (hv : v ≠ 0) {i : Fin (n + 1)} (hi : v i ≠ 0) :
    projectivePointMultiplicity I (Projectivization.mk k v hv) =
      pointMultiplicity (I.map (TauCeti.dehomogenize i).toRingHom)
        (fun j ↦ v (i.succAbove j) / v i) := by
  sorry

/-- 6.4 For a homogeneous ideal the multiplicity may be computed in the chart `ℓ = 1` of any
linear form `ℓ` that does not vanish at the point, keeping all the variables. -/
theorem projectivePointMultiplicity_eq_pointMultiplicity_sup_span
    {I : Ideal (MvPolynomial (Fin (n + 1)) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) k)) {v : Fin (n + 1) → k}
    (hv : v ≠ 0) {ℓ : MvPolynomial (Fin (n + 1)) k} (hℓ : ℓ.IsHomogeneous 1)
    (hℓv : eval v ℓ ≠ 0) :
    projectivePointMultiplicity I (Projectivization.mk k v hv) =
      pointMultiplicity (I ⊔ Ideal.span {ℓ - 1}) ((eval v ℓ)⁻¹ • v) := by
  sorry

/-- 6.4 The multiplicity vanishes off the projective zero set of a homogeneous ideal. Proved
API: a form of `I` that does not vanish at the point dehomogenizes to a unit of the local ring of
the chart (Tau Ceti's `TauCeti.eval_dehomogenize_div`). -/
theorem projectivePointMultiplicity_eq_zero_of_notMem
    {I : Ideal (MvPolynomial (Fin (n + 1)) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) k)) {p : ℙ k (Fin (n + 1) → k)}
    (hp : p ∉ projectiveZeroLocus I) : projectivePointMultiplicity I p = 0 := by
  have hi := mem_affineOpen_chartIndex p
  induction p using Projectivization.ind with
  | h w hw =>
  rw [Projectivization.mk_mem_affineOpen_iff] at hi
  obtain ⟨f, hf, v, hv, hfv⟩ :
      ∃ f ∈ I, ∃ v ∈ (Projectivization.mk k w hw).submodule, eval v f ≠ 0 := by
    by_contra hcon
    push Not at hcon
    exact hp hcon
  rw [Projectivization.submodule_mk, Submodule.mem_span_singleton] at hv
  obtain ⟨c, rfl⟩ := hv
  obtain ⟨d, hd⟩ : ∃ d, eval w (homogeneousComponent d f) ≠ 0 := by
    by_contra hcon
    push Not at hcon
    refine hfv ?_
    rw [← sum_homogeneousComponent f, map_sum]
    exact Finset.sum_eq_zero fun d _ ↦ by
      rw [(homogeneousComponent_isHomogeneous d f).eval_smul, hcon d, mul_zero]
  have hmem : homogeneousComponent d f ∈ I := (decomposition.decompose'_apply f d) ▸ hI d hf
  set i := chartIndex (Projectivization.mk k w hw) with hidef
  set a : Fin n → k := fun j ↦ w (i.succAbove j) / w i with hadef
  have hg : TauCeti.dehomogenize i (homogeneousComponent d f) ∉
      (vanishingIdeal k {a} : Ideal (MvPolynomial (Fin n) k)) := by
    rw [mem_vanishingIdeal_singleton_iff]
    change ¬ eval a _ = 0
    rw [TauCeti.eval_dehomogenize_div i (homogeneousComponent_isHomogeneous d f) w hi]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero hi)) hd
  have htop : (I.map (TauCeti.dehomogenize i).toRingHom).map (algebraMap (MvPolynomial (Fin n) k)
      (Localization.AtPrime (vanishingIdeal k {a}))) = ⊤ :=
    Ideal.eq_top_of_isUnit_mem _ (Ideal.mem_map_of_mem _ (Ideal.mem_map_of_mem _ hmem))
      (IsLocalization.map_units _
        (⟨_, hg⟩ : (vanishingIdeal k {a} : Ideal (MvPolynomial (Fin n) k)).primeCompl))
  rw [projectivePointMultiplicity, MvPolynomial.pointMultiplicity_def,
    Projectivization.affineChart_mk, ← hidef,
    ← hadef, htop]
  have : Subsingleton (Localization.AtPrime (vanishingIdeal k {a}) ⧸
      (⊤ : Ideal (Localization.AtPrime (vanishingIdeal k {a})))) :=
    Ideal.Quotient.subsingleton_iff.mpr rfl
  exact Module.finrank_zero_of_subsingleton

/-- 6.4 Comparison with lengths. For two relatively prime forms `f`, `g` in three variables
over any field, a vector `v` with `v i ≠ 0` and a localization `R` of `k[x, y]` at the maximal
ideal of the point `(v j / v i)` of the chart of index `i`, the multiplicity of the point of `v`
is the length over `R` of the quotient of `R` by the two dehomogenized equations. That length is
the one of the theorems of Tau Ceti's `TauCeti/RingTheory/Intersection/Basic.lean`, which are
stated for `Module.length R (R ⧸ Ideal.span {f, g})` in a commutative ring `R`
(`TauCeti.exists_nat_length_quotient_span_pair`, `TauCeti.length_quotient_span_pair_comm`,
`TauCeti.ord_eq_length_quotient_span_pair`). The point has coordinates in `k`, so the residue
field of `R` is `k`, and by Tau Ceti's `TauCeti.finrank_eq_length_mul_finrank_residueField`
(`TauCeti/RingTheory/Length.lean`, from Mathlib's `IsLocalRing.length_restrictScalars`) the
dimension over `k` is the length over `R`. Relative
primality makes the dimension finite; without it the left side can be `0` and the right side
`⊤`. -/
theorem projectivePointMultiplicity_span_pair_eq_length {f g : MvPolynomial (Fin 3) k} {m n : ℕ}
    (hf : f.IsHomogeneous m) (hg : g.IsHomogeneous n) (hfg : IsRelPrime f g) {v : Fin 3 → k}
    (hv : v ≠ 0) {i : Fin 3} (hi : v i ≠ 0) (R : Type*) [CommRing R]
    [Algebra (MvPolynomial (Fin 2) k) R]
    [IsLocalization.AtPrime R (vanishingIdeal k {fun j : Fin 2 ↦ v (i.succAbove j) / v i})] :
    (projectivePointMultiplicity (Ideal.span {f, g}) (Projectivization.mk k v hv) : ℕ∞) =
      Module.length R (R ⧸ Ideal.span
        {(algebraMap (MvPolynomial (Fin 2) k) R) (TauCeti.dehomogenize i f),
          (algebraMap (MvPolynomial (Fin 2) k) R) (TauCeti.dehomogenize i g)}) := by
  sorry

/-- 6.5 Two relatively prime plane curves of degrees `m` and `n` meet in finitely many points,
at most `m n` of them, over any field. -/
theorem ncard_projectiveZeroLocus_le_mul {f g : MvPolynomial (Fin 3) k} {m n : ℕ}
    (hf : f.IsHomogeneous m) (hg : g.IsHomogeneous n) (hfg : IsRelPrime f g) :
    (projectiveZeroLocus (Ideal.span {f, g})).Finite ∧
      (projectiveZeroLocus (Ideal.span {f, g})).ncard ≤ m * n := by
  sorry

/-- 6.5 Bézout's theorem for plane curves: over an algebraically closed field, two relatively
prime plane curves of degrees `m` and `n` meet in finitely many points, each of multiplicity at
least one, and the multiplicities add up to `m n`. -/
theorem bezout_plane [IsAlgClosed k] {f g : MvPolynomial (Fin 3) k} {m n : ℕ}
    (hf : f.IsHomogeneous m) (hg : g.IsHomogeneous n) (hfg : IsRelPrime f g) :
    (projectiveZeroLocus (Ideal.span {f, g})).Finite ∧
      (∀ p ∈ projectiveZeroLocus (Ideal.span {f, g}),
        1 ≤ projectivePointMultiplicity (Ideal.span {f, g}) p) ∧
      ∑ᶠ p ∈ projectiveZeroLocus (Ideal.span {f, g}),
        projectivePointMultiplicity (Ideal.span {f, g}) p = m * n := by
  sorry

end Bezout

-- Route tools of Layer 6: the symmetric algebra of a free module as a polynomial ring (6.2), the
-- count of points of a finite-dimensional algebra (6.3), and the evaluation of a dehomogenized
-- polynomial, the membership in a standard affine open, the standard chart in homogeneous
-- coordinates, the length of a module over a field and the length over a local ring and over
-- a local subring (6.4).
#check @SymmetricAlgebra.equivMvPolynomial
#check @card_algHom_le_finrank
#check @TauCeti.aeval_dehomogenize
#check @Projectivization.mk_mem_affineOpen_iff
#check @Projectivization.affineChart_mk
#check @Module.length_eq_finrank
#check @IsLocalRing.length_restrictScalars
#check @MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank
#check @MvPolynomial.pointMultiplicity_pos_of_mem
#check @TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_of_lt
#check @TauCeti.GradedAlgebra.isInternal_quotientPiece

end TauCetiRoadmap.GroebnerEliminationAndBezout
