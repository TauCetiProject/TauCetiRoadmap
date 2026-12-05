import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Regular.RegularSequence
import Mathlib.RingTheory.Smooth.StandardSmooth
import Mathlib.RingTheory.KrullDimension.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Morphisms.UnderlyingMap
import TauCeti.RingTheory.WeilRestriction.Smooth

/-!
# Jet schemes and arc spaces: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements give Lean forms for headline results; discharging them finishes neither a layer
nor the roadmap.

Conventions (README, Conventions): `R` is the base ring, `A` an `R`-algebra, `T` a test algebra and
`m` the jet order; jets of order `m` take values in `T[u]/(u ^ (m + 1))`, written
`AdjoinRoot (X ^ (m + 1) : T[X])` as in Tau Ceti's `PowerSeries.jet` and `AdjoinRoot.tensorXPowAlgEquiv`.
The jet algebra of order `m` is Tau Ceti's level-`(m + 1)` jet algebra: for a Hopf algebra `H`,
`jetAlgebra R H m` is the algebra of Tau Ceti's `jetHopfAlgebra R H (m + 1)`.

The jet algebra is Tau Ceti's Weil restriction and the Hasse–Schmidt algebras are explicit
quotients, so these are genuine definitions here; everything else is `sorry`.

Stated below: the universal properties of the jet and arc algebras and the Hasse–Schmidt
presentation (1.1, 1.5), the triangular form of jet coordinates in a polynomial ring
(2.2), the identification of first-order jets with the symmetric algebra of Kähler differentials
(2.1), standard smoothness of jet algebras and of the truncations with local triviality (3.3),
the scheme-level jet scheme with its smoothness and surjectivity (4.1, 4.3), and the
complete-intersection criterion (6.2). The group-scheme statements of Layer 5 and Mustaţă's
theorem of Layer 7 are stated in the README only: the first are carried by Tau Ceti's jet Hopf
algebra in Tau Ceti `main`, and the second needs the canonical-singularity vocabulary that Layer 7
constructs.
-/

universe u v

open Polynomial TensorProduct

noncomputable section

namespace TauCetiRoadmap.JetSchemesAndArcSpaces

/-! ## Layer 0: Hasse–Schmidt derivations -/

section HasseSchmidt

variable (R : Type u) (A : Type v) (B : Type*) [CommRing R] [CommRing A] [CommRing B]
  [Algebra R A] [Algebra R B]

/-- **Hasse–Schmidt derivations of order `m`** from `A` to `B` over `R` (README 0.2): `R`-linear
maps `D k : A → B` for `k : ℕ`, vanishing for `k > m`, with `D 0` multiplicative and unital and the
Leibniz rule `D k (a * b) = ∑_{i + j = k} D i a * D j b` for `k ≤ m`; the higher components kill
the image of `R`. -/
structure HasseSchmidtDerivation (m : ℕ) where
  /-- The components `D k`. -/
  toFun : ℕ → A →ₗ[R] B
  map_one_zero : toFun 0 1 = 1
  map_algebraMap_pos : ∀ k, 0 < k → ∀ r : R, toFun k (algebraMap R A r) = 0
  leibniz : ∀ k ≤ m, ∀ a b : A,
    toFun k (a * b) = ∑ p ∈ Finset.antidiagonal k, toFun p.1 a * toFun p.2 b
  eq_zero_of_lt : ∀ k, m < k → toFun k = 0

/-- Hasse–Schmidt derivations of order `m` are the `R`-algebra maps `A → B[u]/(u ^ (m + 1))`,
`a ↦ ∑ₖ D k a • u ^ k` (README 0.2). -/
def HasseSchmidtDerivation.equivAlgHom (m : ℕ) :
    HasseSchmidtDerivation R A B m ≃ (A →ₐ[R] AdjoinRoot (X ^ (m + 1) : B[X])) :=
  sorry

end HasseSchmidt

/-! ## Layer 1: jet algebras and arc algebras of affine schemes -/

/-- `R[u]/(u ^ N)` is finite over `R`. Tau Ceti `main` provides this as `AdjoinRoot.finite_X_pow`;
the pinned Tau Ceti does not yet, so it is assumed here. -/
instance finite_X_pow (R : Type u) [CommRing R] (N : ℕ) :
    Module.Finite R (AdjoinRoot (X ^ N : R[X])) :=
  sorry

/-- `R[u]/(u ^ N)` is projective (indeed free) over `R`; Tau Ceti `main`: `AdjoinRoot.free_X_pow`. -/
instance projective_X_pow (R : Type u) [CommRing R] (N : ℕ) :
    Module.Projective R (AdjoinRoot (X ^ N : R[X])) :=
  sorry

section JetAlgebra

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [Algebra R A]

/-- **The jet algebra of order `m`** (README 1.1): the coordinate ring of `J_m(Spec A)`, Tau Ceti's
Weil restriction of `R[u]/(u ^ (m + 1)) ⊗[R] A` along `R[u]/(u ^ (m + 1))`. For a Hopf algebra `H`
it is Tau Ceti's `jetHopfAlgebra R H (m + 1)`. The pinned Tau Ceti's `WeilRestriction` requires a
finitely presented algebra, hence the hypothesis; in Tau Ceti `main` it takes every algebra and the
README's definition has no finiteness hypothesis. -/
abbrev jetAlgebra [Algebra.FinitePresentation R A] (m : ℕ) : Type _ :=
  TauCeti.Algebra.WeilRestriction R (AdjoinRoot (X ^ (m + 1) : R[X]))
    (AdjoinRoot (X ^ (m + 1) : R[X]) ⊗[R] A)

/-- The Hasse–Schmidt relations on the variables `X (a, k)`, standing for the `k`-th
Hasse–Schmidt component of `a` (README 1.1): additivity, `X (r, 0) = r` and `X (r, k) = 0` for
`k > 0` and `r` in the image of `R`, and the Leibniz rule. -/
def hasseSchmidtRelations : Set (MvPolynomial (A × ℕ) R) :=
  {p | (∃ a b : A, ∃ k : ℕ,
      p = MvPolynomial.X (a + b, k) - MvPolynomial.X (a, k) - MvPolynomial.X (b, k)) ∨
    (∃ r : R, p = MvPolynomial.X (algebraMap R A r, 0) - MvPolynomial.C r) ∨
    (∃ r : R, ∃ k : ℕ, 0 < k ∧ p = MvPolynomial.X (algebraMap R A r, k)) ∨
    (∃ a b : A, ∃ k : ℕ, p = MvPolynomial.X (a * b, k) -
      ∑ q ∈ Finset.antidiagonal k, MvPolynomial.X (a, q.1) * MvPolynomial.X (b, q.2))}

/-- **Vojta's algebra of Hasse–Schmidt derivations of order `m`** (README 1.1): the quotient of the
polynomial ring on `X (a, k)` by the Hasse–Schmidt relations and by `X (a, k) = 0` for `k > m`. -/
abbrev hasseSchmidtAlgebra (m : ℕ) : Type _ :=
  MvPolynomial (A × ℕ) R ⧸ Ideal.span (hasseSchmidtRelations R A ∪
    {p | ∃ a : A, ∃ k : ℕ, m < k ∧ p = MvPolynomial.X (a, k)})

/-- **The Hasse–Schmidt presentation of the arc algebra** (README 1.5): the quotient of the
polynomial ring on `X (a, k)` by the Hasse–Schmidt relations alone. -/
abbrev hasseSchmidtArcAlgebra : Type _ :=
  MvPolynomial (A × ℕ) R ⧸ Ideal.span (hasseSchmidtRelations R A)

/-- **The universal property of the jet algebra** (README 1.1): `R`-algebra maps
`jetAlgebra R A m → T` are the `T[u]/(u ^ (m + 1))`-points of `Spec A`. -/
def jetAlgebra.homEquiv [Algebra.FinitePresentation R A] (m : ℕ) (T : Type*) [CommRing T]
    [Algebra R T] :
    (jetAlgebra R A m →ₐ[R] T) ≃ (A →ₐ[R] AdjoinRoot (X ^ (m + 1) : T[X])) :=
  sorry

/-- **The Hasse–Schmidt presentation of the jet algebra** (README 1.1), sending `X (a, k)` to the
`k`-th coefficient of the universal jet at `a`. -/
def jetAlgebra.hasseSchmidtAlgEquiv [Algebra.FinitePresentation R A] (m : ℕ) :
    hasseSchmidtAlgebra R A m ≃ₐ[R] jetAlgebra R A m :=
  sorry

/-- **The universal property of the arc algebra** (README 1.5): its `T`-points are the
`T⟦u⟧`-points of `Spec A`, for every `R`-algebra `T`. -/
def hasseSchmidtArcAlgebra.homEquiv (T : Type*) [CommRing T] [Algebra R T] :
    (hasseSchmidtArcAlgebra R A →ₐ[R] T) ≃ (A →ₐ[R] PowerSeries T) :=
  sorry

variable {R A} [Algebra.FinitePresentation R A]

/-- The jet coordinate `f⁽ᵏ⁾` of `f : A` on `J_m(Spec A)` (README 1.1, 2.2). -/
def jetCoord (m : ℕ) (f : A) (k : ℕ) : jetAlgebra R A m :=
  jetAlgebra.hasseSchmidtAlgEquiv R A m (Ideal.Quotient.mk _ (MvPolynomial.X (f, k)))

variable (R A)

/-- The projection `J_m X → X`, dual to `a ↦ a⁽⁰⁾` (README 1.4). -/
def jetAlgebra.ofBase (m : ℕ) : A →ₐ[R] jetAlgebra R A m :=
  sorry

/-- The truncation `J_(m+1) X → J_m X`, dual to `a⁽ᵏ⁾ ↦ a⁽ᵏ⁾` (README 1.4). -/
def jetAlgebra.truncation (m : ℕ) : jetAlgebra R A m →ₐ[R] jetAlgebra R A (m + 1) :=
  sorry

end JetAlgebra

/-! ## Layer 2: first-order jets and jet coordinates -/

section Differentials

variable (R : Type u) (A : Type u) [CommRing R] [CommRing A] [Algebra R A]
  [Algebra.FinitePresentation R A]

/-- **First-order jets are tangent vectors** (README 2.1): `J_1(Spec A) = Spec Sym_A Ω_{A/R}`, the
equivalence sending `f⁽⁰⁾` to `f` and `f⁽¹⁾` to `df`. -/
theorem jetAlgebra_one_equiv_symmetricAlgebra :
    ∃ e : jetAlgebra R A 1 ≃ₐ[R] SymmetricAlgebra A (Ω[A⁄R]),
      ∀ f : A, e (jetCoord 1 f 0) = algebraMap A _ f ∧
        e (jetCoord 1 f 1) = SymmetricAlgebra.ι A _ (KaehlerDifferential.D R A f) :=
  sorry

/-- **Jets of a polynomial ring** (README 3.1): `J_m(𝔸^σ) = 𝔸^(σ × {0, …, m})`, the coordinate
`X (i, k)` being the jet coordinate `X i⁽ᵏ⁾`. -/
def jetAlgebraMvPolynomialEquiv (σ : Type u) [Finite σ] (m : ℕ) :
    jetAlgebra R (MvPolynomial σ R) m ≃ₐ[R] MvPolynomial (σ × Fin (m + 1)) R :=
  sorry

/-- **Triangular form of jet coordinates** (README 2.2): for `1 ≤ k ≤ m` the jet coordinate `f⁽ᵏ⁾`
of a polynomial `f` is `∑ᵢ (∂f/∂xᵢ)(x⁽⁰⁾) · xᵢ⁽ᵏ⁾` plus a polynomial in the coordinates of order
`< k`. -/
theorem jetCoord_sub_jacobian_mem_adjoin (σ : Type u) [Fintype σ] (m k : ℕ) (hk : 0 < k)
    (hkm : k < m + 1) (f : MvPolynomial σ R) :
    jetAlgebraMvPolynomialEquiv R σ m (jetCoord m f k) -
        ∑ i, MvPolynomial.rename (fun j ↦ (j, (0 : Fin (m + 1)))) (MvPolynomial.pderiv i f) *
          MvPolynomial.X (i, ⟨k, hkm⟩) ∈
      Algebra.adjoin R {p | ∃ i : σ, ∃ j : Fin (m + 1), (j : ℕ) < k ∧ p = MvPolynomial.X (i, j)} :=
  sorry

end Differentials

/-! ## Layer 3: smoothness of jet algebras -/

section Smooth

variable (R : Type u) (A : Type u) [CommRing R] [CommRing A] [Algebra R A]
  [Algebra.FinitePresentation R A]

/-- **Jets of a standard smooth algebra** (README 3.3): if `A` is standard smooth of relative
dimension `d` over `R`, then `J_m` is standard smooth of relative dimension `d * (m + 1)`. -/
theorem jetAlgebra.isStandardSmoothOfRelativeDimension (d m : ℕ)
    [Algebra.IsStandardSmoothOfRelativeDimension d R A] :
    Algebra.IsStandardSmoothOfRelativeDimension (d * (m + 1)) R (jetAlgebra R A m) :=
  sorry

/-- **Jets of a smooth algebra are smooth** (README 3.3). -/
theorem jetAlgebra.smooth (m : ℕ) [Algebra.Smooth R A] : Algebra.Smooth R (jetAlgebra R A m) :=
  sorry

/-- **The truncation of a standard smooth algebra is a trivial affine-space bundle** (README 3.3):
if `A` is standard smooth of relative dimension `d`, then `J_(m+1)(Spec A) ≅ J_m(Spec A) × 𝔸^d`
over `J_m(Spec A)`. -/
theorem jetAlgebra.truncation_trivial (d m : ℕ)
    [Algebra.IsStandardSmoothOfRelativeDimension d R A] :
    ∃ e : MvPolynomial (Fin d) (jetAlgebra R A m) ≃ₐ[R] jetAlgebra R A (m + 1),
      (e : MvPolynomial (Fin d) (jetAlgebra R A m) →ₐ[R] jetAlgebra R A (m + 1)).comp
        (IsScalarTower.toAlgHom R (jetAlgebra R A m) (MvPolynomial (Fin d) (jetAlgebra R A m))) =
        jetAlgebra.truncation R A m :=
  sorry

/-- **Surjectivity of truncation on points** (README 2.3): for formally smooth `A`, every
`T[u]/(u ^ (m + 1))`-point of `Spec A` lifts to a `T[u]/(u ^ (m + 2))`-point. -/
theorem jetAlgebra.homEquiv_truncation_surjective [Algebra.FormallySmooth R A] (m : ℕ)
    (T : Type u) [CommRing T] [Algebra R T] :
    Function.Surjective fun g : jetAlgebra R A (m + 1) →ₐ[R] T ↦
      g.comp (jetAlgebra.truncation R A m) :=
  sorry

end Smooth

/-! ## Layer 4: jet schemes of schemes -/

section Schemes

open AlgebraicGeometry CategoryTheory

variable {X S : Scheme.{u}}

/-- **The jet scheme of order `m`** of an `S`-scheme `X` (README 4.1), representing
`T ↦ Hom_S(T ×_ℤ Spec ℤ[u]/(u ^ (m + 1)), X)` on `S`-schemes. -/
def jetScheme (f : X ⟶ S) (m : ℕ) : Scheme.{u} :=
  sorry

/-- The structure morphism `J_m(X/S) → S`. -/
def jetScheme.toBase (f : X ⟶ S) (m : ℕ) : jetScheme f m ⟶ S :=
  sorry

/-- The projection `J_m(X/S) → X` (README 4.1). -/
def jetScheme.proj (f : X ⟶ S) (m : ℕ) : jetScheme f m ⟶ X :=
  sorry

/-- The truncation `J_(m+1)(X/S) → J_m(X/S)` (README 4.1). -/
def jetScheme.truncation (f : X ⟶ S) (m : ℕ) : jetScheme f (m + 1) ⟶ jetScheme f m :=
  sorry

/-- The projection to `X` is affine (README 4.1). -/
theorem jetScheme.isAffineHom_proj (f : X ⟶ S) (m : ℕ) : IsAffineHom (jetScheme.proj f m) :=
  sorry

/-- **Jets of a smooth morphism** (README 4.3): if `X → S` is smooth of relative dimension `d`,
then `J_m(X/S) → S` is smooth of relative dimension `d * (m + 1)`. -/
theorem jetScheme.smoothOfRelativeDimension_toBase (f : X ⟶ S) (d m : ℕ) [SmoothOfRelativeDimension d f] :
    SmoothOfRelativeDimension (d * (m + 1)) (jetScheme.toBase f m) :=
  sorry

/-- **Truncations of jets of a smooth morphism** (README 4.3): smooth of relative dimension `d`
and surjective. -/
theorem jetScheme.truncation_smooth_surjective (f : X ⟶ S) (d m : ℕ) [SmoothOfRelativeDimension d f] :
    SmoothOfRelativeDimension d (jetScheme.truncation f m) ∧
      Surjective (jetScheme.truncation f m) :=
  sorry

end Schemes

/-! ## Layer 6: jets of complete intersections -/

section CompleteIntersection

variable (K : Type u) [Field K] {σ : Type u} [Fintype σ] {r : ℕ}

/-- The jets `f_j⁽ᵏ⁾`, `j < r`, `k ≤ m`, of a family of polynomials, listed by order and then by
index, in the polynomial ring `J_m(𝔸^σ)` (README 6.1). -/
def jetList (f : Fin r → MvPolynomial σ K) (m : ℕ) : List (MvPolynomial (σ × Fin (m + 1)) K) :=
  (List.finRange (m + 1)).flatMap fun k ↦
    (List.finRange r).map fun j ↦ jetAlgebraMvPolynomialEquiv K σ m (jetCoord m (f j) k)

/-- **The complete-intersection criterion** (README 6.2): if `V(f₁, …, f_r) ⊂ 𝔸^σ` has dimension
`|σ| - r`, then the jets of order `≤ m` of the `f_j` form a regular sequence in the polynomial ring
`J_m(𝔸^σ)` if and only if `J_m(V(f))` has the expected dimension `(m + 1)(|σ| - r)`. -/
theorem jetList_isWeaklyRegular_iff (f : Fin r → MvPolynomial σ K)
    (hr : r ≤ Fintype.card σ)
    (hdim : ringKrullDim (MvPolynomial σ K ⧸ Ideal.span (Set.range f)) =
      ((Fintype.card σ - r : ℕ) : WithBot ℕ∞))
    (m : ℕ) :
    RingTheory.Sequence.IsWeaklyRegular (MvPolynomial (σ × Fin (m + 1)) K) (jetList K f m) ↔
      ringKrullDim (MvPolynomial (σ × Fin (m + 1)) K ⧸ Ideal.ofList (jetList K f m)) =
        (((m + 1) * (Fintype.card σ - r) : ℕ) : WithBot ℕ∞) :=
  sorry

end CompleteIntersection

end TauCetiRoadmap.JetSchemesAndArcSpaces

end
