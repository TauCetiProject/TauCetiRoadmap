module

public import Mathlib.Algebra.DualNumber
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Manifold.Diffeomorph
public import Mathlib.LinearAlgebra.PerfectPairing.Basic
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.MvPolynomial.Basic
public import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic

/-!
# gl(2) link homology and its functoriality: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
These statements test the coefficient algebra of Layer 0 and the diffeomorphism input of
Layer 8 against the pinned Mathlib and Tau Ceti. A completed implementation must prove them
using its actual constructions and also meet the README targets.

* Section 0.1: the specialization `Λ₂ → ℤ[T]`, `e₁ ↦ 0`, `e₂ ↦ −T`.
* Section 0.2: the circle algebra `R[T][X]/(X² − T)` with trace `ε(1) = 0`, `ε(X) = 1` has a
  perfect trace pairing, and its specializations at `T = 0` and `T = 1` are the dual numbers and,
  when `2` is invertible, the split algebra `R × R`.
* Section 8.1: every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a
  smooth diffeotopy.

The other headlines are not statable at the pins, and nothing is stated in their place.

* The tangle complexes, Reidemeister equivalences and the movie functor (Layers 2–6) need the
  gl(N) foam disk categories and monoidal 2-category of the Foams roadmap (its Layers 4 and 7),
  which are not yet in Tau Ceti, together with the bounded homotopy categories of their additive
  envelopes constructed in Layer 1.
* The comparison with ordinary Khovanov homology (Layer 7) additionally needs the formal
  complexes of diagrams with boundary of KhovanovHomology §3.6 and the equivalence of Bar-Natan
  and gl(2) foam disk categories constructed in Layer 7.
* Functoriality in `S³` and the sweep-around move (Layer 8) need the category of collared link
  cobordisms of KhovanovHomology §7.1 and its movie presentation (§7.5).
-/

public section

namespace TauCetiRoadmap.Gl2LinkHomologyFunctoriality

open Polynomial

/-! ## Layer 0: coefficients -/

/-- The integral equivariant ring `Λ₂ = ℤ[e₁, e₂]` of the Foams roadmap at `N = 2`. The variable
`X 0` is `e₁` (degree 2) and `X 1` is `e₂` (degree 4). -/
abbrev EquivariantRing₂ : Type := MvPolynomial (Fin 2) ℤ

/-- Section 0.1. The specialization `Λ₂ → ℤ[T]` with `e₁ ↦ 0` and `e₂ ↦ −T`. Under it the
equivariant circle relation `x² − e₁x + e₂ = 0` becomes `x² = T`. -/
noncomputable def specializeT : EquivariantRing₂ →+* ℤ[X] :=
  MvPolynomial.eval₂Hom (Int.castRingHom ℤ[X]) ![0, -Polynomial.X]

/-- The circle relation `X² − T` over the base `R[T]`, written as a polynomial in `X` with
coefficients in `R[T]`; the inner variable is `T`. -/
noncomputable def circleRelation (R : Type*) [CommRing R] : (R[X])[X] :=
  Polynomial.X ^ 2 - Polynomial.C Polynomial.X

theorem monic_circleRelation (R : Type*) [CommRing R] [Nontrivial R] :
    (circleRelation R).Monic := by
  sorry

/-- The equivariant circle algebra `A_T = R[T][X]/(X² − T)`. -/
abbrev CircleAlgebra (R : Type*) [CommRing R] : Type _ := AdjoinRoot (circleRelation R)

/-- The trace of `A_T`: the coefficient of `X` in the basis `1, X`. The index `1` is below the
dimension `2` of the power basis. -/
noncomputable def circleTrace (R : Type*) [CommRing R] [Nontrivial R] :
    CircleAlgebra R →ₗ[R[X]] R[X] :=
  (AdjoinRoot.powerBasis' (monic_circleRelation R)).basis.coord ⟨1, by sorry⟩

/-- Section 0.2. The trace pairing `(a, b) ↦ ε(ab)` on `A_T` is perfect over `R[T]`, for every
nontrivial commutative ring `R`. Its Gram matrix in the basis `1, X` is `[[0, 1], [1, 0]]`,
of determinant `−1`. Foams §0.8 then supplies the unique Frobenius coalgebra with this counit. -/
theorem isPerfPair_circleTrace (R : Type*) [CommRing R] [Nontrivial R] :
    ((LinearMap.mul R[X] (CircleAlgebra R)).compr₂ (circleTrace R)).IsPerfPair := by
  sorry

open DualNumber in
/-- Section 0.2, the Khovanov specialization `T = 0`: `R[X]/(X²)` is the dual-number algebra
carrying Tau Ceti's Khovanov coalgebra, with `X ↦ ε`. -/
theorem exists_algEquiv_dualNumber (R : Type*) [CommRing R] :
    ∃ e : AdjoinRoot (Polynomial.X ^ 2 : R[X]) ≃ₐ[R] R[ε],
      e (AdjoinRoot.root _) = ε := by
  sorry

/-- Section 0.2, the Lee specialization `T = 1`: when `2` is invertible, `R[X]/(X² − 1)` splits
as `R × R`, with `X ↦ (1, −1)`; the idempotents `(1 ± X)/2` correspond to the two factors.
Over `ℤ` it does not split, since `ℤ[X]/(X² − 1)` has no idempotent other than `0` and `1`. -/
theorem exists_algEquiv_prod (R : Type*) [CommRing R] (h2 : IsUnit (2 : R)) :
    ∃ e : AdjoinRoot (Polynomial.X ^ 2 - 1 : R[X]) ≃ₐ[R] R × R,
      e (AdjoinRoot.root _) = (1, -1) := by
  sorry

/-! ## Layer 8: links in abstract balls and spheres -/

open scoped Manifold ContDiff

/-- Section 8.1. Every orientation-preserving smooth diffeomorphism of `ℝ³` is the time-one map
of a smooth diffeotopy. Translate the origin to its image, deform by `f_t(x) = f(tx)/t` to the
derivative at the origin (smooth at `t = 0` by Hadamard's lemma), and join that derivative to the
identity in `GL⁺(3, ℝ)`. This makes the space of charts of an abstract 3-ball path connected. -/
theorem exists_diffeotopy_final_eq
    (f : EuclideanSpace ℝ (Fin 3) ≃ₘ^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin 3)),
      𝓘(ℝ, EuclideanSpace ℝ (Fin 3))⟯ EuclideanSpace ℝ (Fin 3))
    (hf : ∀ x, 0 < (fderiv ℝ f x).det) :
    ∃ Φ : TauCeti.Diffeotopy 𝓘(ℝ, EuclideanSpace ℝ (Fin 3)) ∞ (EuclideanSpace ℝ (Fin 3)),
      Φ.final = f := by
  sorry

end TauCetiRoadmap.Gl2LinkHomologyFunctoriality

end
