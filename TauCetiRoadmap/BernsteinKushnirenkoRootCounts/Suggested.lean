import Mathlib
import TauCeti.FieldTheory.FunctionField.Place.Basic

/-!
# Bernstein–Kushnirenko root counts

The roadmap is the README of this folder. This file states its definitions and its headline
theorems against the pinned libraries, together with the results of Layer 2 that their routes
use; all of them are statable there. The objects are mixed volumes of convex polytopes in
`Fin n → ℝ`, normalized so that `mixedVolume` of `n` copies of `P` is `n! · vol P`, and common
zeros on the torus `(kˣ)ⁿ` of Laurent polynomials over a field.

The headline theorems are Bernstein's bound `isolatedTorusRootCount_le_mixedVolume`, the generic
count `exists_generic_torusRootCount_eq_mixedVolume`, Bernstein's non-degeneracy criterion
`isolatedTorusRootCount_eq_mixedVolume_iff` and Kushnirenko's theorem
`isolatedTorusRootCount_le_kushnirenko`, `isolatedTorusRootCount_eq_kushnirenko_iff`. Layer 2
holds the inputs of their routes: initial forms along branches
(`torusEval_initialForm_eq_zero_of_branch`), the existence of branches
(`exists_branch_of_mem_zeroLocus_vanishingIdeal`, `exists_branchWeight_ne_zero_of_infinite`),
multiplicities (`torusMultiplicity_update_mul`), orders on curves
(`length_quotient_eq_finsum_mul_ord`), one-parameter families
(`isolatedTorusRootCount_le_of_branchWeight_eq_zero`,
`exists_isolatedTorusRootCount_lt_of_ratFunc`) and the facet formulas
(`torusRootCount_eq_neg_finsum`, `volume_latticePolytope_eq_neg_finsum`).
-/

open MeasureTheory
open scoped Pointwise ENNReal Polynomial

namespace TauCetiRoadmap.BernsteinKushnirenkoRootCounts

/-! ## Layer 1: mixed volumes of polytopes -/

/-- 1.0 A nonempty convex polytope in `Fin n → ℝ`: the convex hull of a nonempty finite set. -/
def IsNonemptyPolytope {n : ℕ} (P : Set (Fin n → ℝ)) : Prop :=
  ∃ s : Finset (Fin n → ℝ), s.Nonempty ∧ P = convexHull ℝ (s : Set (Fin n → ℝ))

/-- 1.0 The mixed volume of `n` subsets of `Fin n → ℝ`, by inclusion–exclusion over the Minkowski
sums of subfamilies: `∑_I (-1)^(n + |I|) vol(∑_{i ∈ I} P i)`, the empty sum being `{0}`. With
this normalization the mixed volume of `n` copies of a polytope `P` is `n! · vol P`. -/
noncomputable def mixedVolume {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) : ℝ :=
  ∑ I ∈ (Finset.univ : Finset (Fin n)).powerset,
    (-1 : ℝ) ^ (n + I.card) * (volume (∑ i ∈ I, P i)).toReal

/-- 1.1 Polarization: a symmetric function of `n` arguments in a commutative additive monoid that
is additive in each argument is determined by its values on the diagonal. -/
theorem factorial_mul_eq_sum_powerset {n : ℕ} {K : Type*} [AddCommMonoid K]
    (ρ : (Fin n → K) → ℝ) (hsymm : ∀ (σ : Equiv.Perm (Fin n)) (h : Fin n → K), ρ (h ∘ σ) = ρ h)
    (hadd : ∀ (h : Fin n → K) (j : Fin n) (f g : K),
      ρ (Function.update h j (f + g)) = ρ (Function.update h j f) + ρ (Function.update h j g))
    (h : Fin n → K) :
    (n.factorial : ℝ) * ρ h =
      ∑ I ∈ (Finset.univ : Finset (Fin n)).powerset,
        (-1 : ℝ) ^ (n + I.card) * ρ (fun _ ↦ ∑ i ∈ I, h i) := by
  sorry

/-- 1.2 Minkowski's theorem on the volume of a Minkowski combination: for nonempty polytopes
`P 0, …, P (s-1)` and nonnegative reals `c`, `n! · vol(∑ cᵢ Pᵢ)` is the homogeneous polynomial
of degree `n` in `c` whose coefficients are mixed volumes. -/
theorem factorial_mul_volume_sum_smul {n s : ℕ} (P : Fin s → Set (Fin n → ℝ))
    (hP : ∀ i, IsNonemptyPolytope (P i)) (c : Fin s → ℝ) (hc : ∀ i, 0 ≤ c i) :
    (n.factorial : ℝ) * (volume (∑ i, c i • P i)).toReal =
      ∑ w : Fin n → Fin s, (∏ k, c (w k)) * mixedVolume (P ∘ w) := by
  sorry

/-- 1.3 The mixed volume of `n` copies of a nonempty polytope is `n!` times its volume. -/
theorem mixedVolume_const {n : ℕ} {P : Set (Fin n → ℝ)} (hP : IsNonemptyPolytope P) :
    mixedVolume (fun _ : Fin n ↦ P) = (n.factorial : ℝ) * (volume P).toReal := by
  sorry

/-- 1.3 The mixed volume is symmetric in its arguments. -/
theorem mixedVolume_comp_perm {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) (σ : Equiv.Perm (Fin n)) :
    mixedVolume (P ∘ σ) = mixedVolume P := by
  sorry

/-- 1.3 The mixed volume of nonempty polytopes is additive and positively homogeneous in each
argument under Minkowski combinations with nonnegative coefficients. -/
theorem mixedVolume_update_add_smul {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) (j : Fin n)
    (hP : ∀ i, i ≠ j → IsNonemptyPolytope (P i)) {Q R : Set (Fin n → ℝ)}
    (hQ : IsNonemptyPolytope Q) (hR : IsNonemptyPolytope R) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    mixedVolume (Function.update P j (a • Q + b • R)) =
      a * mixedVolume (Function.update P j Q) + b * mixedVolume (Function.update P j R) := by
  sorry

/-- 1.3 The mixed volume of nonempty polytopes is nonnegative. -/
theorem mixedVolume_nonneg {n : ℕ} (P : Fin n → Set (Fin n → ℝ))
    (hP : ∀ i, IsNonemptyPolytope (P i)) : 0 ≤ mixedVolume P := by
  sorry

/-! ## Layer 2: Laurent systems, branches and multiplicities -/

/-! The Newton polytope of a Laurent polynomial. The definition is that of
IrreducibilityCriteriaAndPrimeDivisors 1.4, restated so that the file elaborates. It is empty for
the zero polynomial. -/

noncomputable section

namespace AddMonoidAlgebra

variable {R σ : Type*} [CommSemiring R]

/-- The Newton polytope of a Laurent polynomial in several variables, an element of
`R[σ →₀ ℤ]`: the convex hull of the exponent vectors of its terms. The origin is not adjoined. -/
def newtonPolytope (f : AddMonoidAlgebra R (σ →₀ ℤ)) : Set (σ → ℝ) :=
  convexHull ℝ ((fun d : σ →₀ ℤ ↦ fun i ↦ (d i : ℝ)) '' (f.coeff.support : Set (σ →₀ ℤ)))

end AddMonoidAlgebra

end

section Torus

variable {k : Type*} [Field k] {n : ℕ}

/-- 2.0 The point `(α i)ᵢ` of `Fin n → ℝ` of an exponent `α ∈ ℤⁿ`. -/
def latticePoint (α : Fin n →₀ ℤ) : Fin n → ℝ := fun i ↦ (α i : ℝ)

/-- 2.0 The lattice polytope of a finite set of exponents: the convex hull of its points. -/
noncomputable def latticePolytope (A : Finset (Fin n →₀ ℤ)) : Set (Fin n → ℝ) :=
  convexHull ℝ (latticePoint '' (A : Set (Fin n →₀ ℤ)))

/-- 2.0 Evaluation of Laurent polynomials at a point `x` of the torus `(kˣ)ⁿ`: the algebra map
sending the monomial with exponent `α` to `∏ᵢ (x i) ^ (α i)`. -/
noncomputable def torusEval (x : Fin n → kˣ) : AddMonoidAlgebra k (Fin n →₀ ℤ) →ₐ[k] k :=
  AddMonoidAlgebra.lift (R := k) (M := Fin n →₀ ℤ) (A := k)
    ((Units.coeHom k).comp (AddMonoidHom.toMultiplicativeLeft
      (Finsupp.liftAddHom fun i ↦ zmultiplesHom (Additive kˣ) (Additive.ofMul (x i)))))

/-- 2.0 The maximal ideal of the point `x` of the torus: the kernel of evaluation at `x`. -/
noncomputable def torusIdeal (x : Fin n → kˣ) : Ideal (AddMonoidAlgebra k (Fin n →₀ ℤ)) :=
  RingHom.ker (torusEval x).toRingHom

/-- 2.0 The ideal of a point of the torus is prime. -/
instance (x : Fin n → kˣ) : (torusIdeal x).IsPrime :=
  RingHom.ker_isPrime _

/-- 2.0 The intersection multiplicity of `f 0, …, f (m-1)` at a point `x` of the torus: the
length of the local ring at `x` modulo the ideal they generate. It is `0` off the common zeros,
finite and positive at isolated common zeros, and `⊤` at the other common zeros. -/
noncomputable def torusMultiplicity {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (x : Fin n → kˣ) : ℕ∞ :=
  Module.length (Localization.AtPrime (torusIdeal x))
    (Localization.AtPrime (torusIdeal x) ⧸
      (Ideal.span (Set.range f)).map (algebraMap _ (Localization.AtPrime (torusIdeal x))))

/-- 2.0 The number of common zeros on the torus counted with multiplicity: the supremum of the
finite partial sums of `torusMultiplicity`. It is `⊤` as soon as one common zero is not
isolated. -/
noncomputable def torusRootCount {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : ℕ∞ :=
  ⨆ s : Finset (Fin n → kˣ), ∑ x ∈ s, torusMultiplicity f x

/-- 2.0 The number of isolated common zeros on the torus counted with multiplicity: the points
of infinite multiplicity are left out. -/
noncomputable def isolatedTorusRootCount {m : ℕ}
    (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : ℕ∞ :=
  ⨆ s : Finset (Fin n → kˣ), ∑ x ∈ s,
    if torusMultiplicity f x = ⊤ then 0 else torusMultiplicity f x

/-- 2.0 The weight `⟨ν, α⟩ = ∑ᵢ νᵢ αᵢ` of an exponent `α` for the integer weight vector `ν`. -/
def weightOf (ν : Fin n → ℤ) (α : Fin n →₀ ℤ) : ℤ := ∑ i, ν i * α i

/-- 2.0 The initial form of `f` for the weight `ν`: the terms of `f` of least weight. -/
noncomputable def initialForm (ν : Fin n → ℤ) (f : AddMonoidAlgebra k (Fin n →₀ ℤ)) :
    AddMonoidAlgebra k (Fin n →₀ ℤ) :=
  letI := Classical.decPred fun α : Fin n →₀ ℤ ↦
    ∀ β ∈ f.coeff.support, weightOf ν α ≤ weightOf ν β
  AddMonoidAlgebra.ofCoeff
    (f.coeff.filter fun α ↦ ∀ β ∈ f.coeff.support, weightOf ν α ≤ weightOf ν β)

/-- 2.0 Bernstein's non-degeneracy condition: for no nonzero weight `ν` do the initial forms
`initialForm ν (f j)` have a common zero on the torus. -/
def IsBKKNondegenerate {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : Prop :=
  ∀ ν : Fin n → ℤ, ν ≠ 0 → ¬ ∃ x : Fin n → kˣ, ∀ j, torusEval x (initialForm ν (f j)) = 0

/-- 2.0 The system with supports `A j` and coefficient vector `c`: `f j = ∑_{α ∈ A j} c_{j,α} x^α`.
-/
noncomputable def sparseSystem {m : ℕ} (A : Fin m → Finset (Fin n →₀ ℤ))
    (c : (Σ j, A j) → k) : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ) :=
  fun j ↦ ∑ α : A j, AddMonoidAlgebra.single (α : Fin n →₀ ℤ) (c ⟨j, α⟩)

/-- 2.0 The variable `xᵢ` of the Laurent ring in `n` variables over a coefficient ring `R`. -/
noncomputable def laurentVar (R : Type*) [CommSemiring R] (i : Fin n) :
    AddMonoidAlgebra R (Fin n →₀ ℤ) :=
  AddMonoidAlgebra.single (Finsupp.single i 1) 1

/-- 2.0 The weight vector of a branch `φ` with values in Laurent series: the orders of the
series `φ (xᵢ)`. -/
noncomputable def branchWeight {R : Type*} [CommRing R] [Algebra k R]
    (φ : AddMonoidAlgebra R (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k) : Fin n → ℤ :=
  fun i ↦ (φ (laurentVar R i)).order

/-- 2.0 The least weight `min_{α ∈ S} ⟨ν, α⟩` of a finite set of exponents; `0` for the empty
set. -/
noncomputable def minWeight (ν : Fin n → ℤ) (S : Finset (Fin n →₀ ℤ)) : ℤ :=
  sInf (weightOf ν '' (S : Set (Fin n →₀ ℤ)))

/-- 2.0 The face of a set on which the linear form `y ↦ ∑ᵢ νᵢ yᵢ` attains its least value; empty
when the least value is not attained. -/
def lowerFace {N : ℕ} (ν : Fin N → ℤ) (S : Set (Fin N → ℝ)) : Set (Fin N → ℝ) :=
  {y | y ∈ S ∧ ∀ z ∈ S, ∑ i, (ν i : ℝ) * y i ≤ ∑ i, (ν i : ℝ) * z i}

/-- 2.0 A primitive integer vector: the greatest common divisor of its entries is `1`. -/
def IsPrimitiveVector {N : ℕ} (ν : Fin N → ℤ) : Prop :=
  Finset.univ.gcd ν = 1

/-- 2.0 The homomorphism of exponent lattices `ℤᴺ → ℤᴹ` given by the integer matrix with rows
`A i`. -/
noncomputable def latticeMap {N M : ℕ} (A : Fin M → Fin N → ℤ) :
    (Fin N →₀ ℤ) →+ (Fin M →₀ ℤ) :=
  ((Finsupp.linearEquivFunOnFinite ℤ ℤ (Fin M)).symm.toLinearMap ∘ₗ
    (Matrix.of A).mulVecLin ∘ₗ
      (Finsupp.linearEquivFunOnFinite ℤ ℤ (Fin N)).toLinearMap).toAddMonoidHom

/-- 2.0 The same integer matrix acting on real points. -/
noncomputable def realLatticeMap {N M : ℕ} (A : Fin M → Fin N → ℤ) :
    (Fin N → ℝ) →ₗ[ℝ] (Fin M → ℝ) :=
  (Matrix.of fun i j ↦ (A i j : ℝ)).mulVecLin

/-- 2.0 Proper non-degeneracy: for every set `J` of indices and every nonzero weight `ν` such
that the face of least weight of `∑_{j ∈ J} NP(f j)` has dimension less than `|J|`, the initial
forms `initialForm ν (f j)`, `j ∈ J`, have no common zero on the torus. -/
def IsProperlyNondegenerate {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : Prop :=
  ∀ (J : Finset (Fin m)) (ν : Fin n → ℤ), ν ≠ 0 →
    Module.finrank ℝ (vectorSpan ℝ (lowerFace ν
      (∑ j ∈ J, AddMonoidAlgebra.newtonPolytope (f j)))) < J.card →
    ¬ ∃ x : Fin n → kˣ, ∀ j ∈ J, torusEval x (initialForm ν (f j)) = 0

/-- 2.1 Initial forms along a branch: if `φ` kills `F`, sends the coefficients to power series
with constant terms `r c`, and `a` is the vector of leading coefficients of the `φ (xᵢ)`, then the
initial form of `r F` for the weight of `φ` vanishes at `a`, provided no term of `F` has smaller
weight than the least weight of `r F`. -/
theorem torusEval_initialForm_eq_zero_of_branch {R : Type*} [CommRing R] [Algebra k R]
    (r : R →ₐ[k] k) (φ : AddMonoidAlgebra R (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k)
    (hφ : ∀ c : R, 0 ≤ (φ (AddMonoidAlgebra.single 0 c)).order ∧
      (φ (AddMonoidAlgebra.single 0 c)).coeff 0 = r c)
    (a : Fin n → kˣ) (ha : ∀ i, (a i : k) = (φ (laurentVar R i)).coeff (branchWeight φ i))
    (F : AddMonoidAlgebra R (Fin n →₀ ℤ))
    (hF : ∀ α ∈ F.coeff.support, ∃ β ∈ (AddMonoidAlgebra.mapAlgHom _ r F).coeff.support,
      weightOf (branchWeight φ) β ≤ weightOf (branchWeight φ) α)
    (hφF : φ F = 0) :
    torusEval a (initialForm (branchWeight φ) (AddMonoidAlgebra.mapAlgHom _ r F)) = 0 := by
  sorry

/-- 2.2 A branch has weight `0` exactly when it is centred in the torus: every Laurent polynomial
is sent to a power series. -/
theorem branchWeight_eq_zero_iff (φ : AddMonoidAlgebra k (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k) :
    branchWeight φ = 0 ↔ ∀ g, 0 ≤ (φ g).order := by
  sorry

/-- 2.2 Curve selection: if `c` lies in the Zariski closure of the set of parameters at which the
specialized system has a common zero on the torus, then a branch of the incidence variety lies
over `c`. -/
theorem exists_branch_of_mem_zeroLocus_vanishingIdeal [IsAlgClosed k] {σ : Type*} [Finite σ]
    {m : ℕ} (F : Fin m → AddMonoidAlgebra (MvPolynomial σ k) (Fin n →₀ ℤ)) (c : σ → k)
    (hc : c ∈ MvPolynomial.zeroLocus k (MvPolynomial.vanishingIdeal k
      {c' : σ → k | ∃ x : Fin n → kˣ, ∀ j,
        torusEval x (AddMonoidAlgebra.mapAlgHom _ (MvPolynomial.aeval c') (F j)) = 0})) :
    ∃ φ : AddMonoidAlgebra (MvPolynomial σ k) (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k,
      (∀ j, φ (F j) = 0) ∧ ∀ s : σ,
        0 ≤ (φ (AddMonoidAlgebra.single 0 (MvPolynomial.X s))).order ∧
        (φ (AddMonoidAlgebra.single 0 (MvPolynomial.X s))).coeff 0 = c s := by
  sorry

/-- 2.2 An infinite common zero set on the torus has a branch centred at infinity. -/
theorem exists_branchWeight_ne_zero_of_infinite [IsAlgClosed k] {m : ℕ}
    (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : {x : Fin n → kˣ | ∀ j, torusEval x (f j) = 0}.Infinite) :
    ∃ φ : AddMonoidAlgebra k (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k,
      (∀ j, φ (f j) = 0) ∧ branchWeight φ ≠ 0 := by
  sorry

/-- 2.3 The multiplicity is `0` exactly off the common zeros. -/
theorem torusMultiplicity_eq_zero_iff {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (x : Fin n → kˣ) : torusMultiplicity f x = 0 ↔ ∃ j, torusEval x (f j) ≠ 0 := by
  sorry

/-- 2.3 If the common zero set is finite, every multiplicity is finite. -/
theorem torusMultiplicity_ne_top_of_finite [IsAlgClosed k] {m : ℕ}
    (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : {x : Fin n → kˣ | ∀ j, torusEval x (f j) = 0}.Finite) (x : Fin n → kˣ) :
    torusMultiplicity f x ≠ ⊤ := by
  sorry

/-- 2.3 For `n` equations in `n` variables the multiplicity is additive under a product in one
slot. -/
theorem torusMultiplicity_update_mul (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (j : Fin n) (g g' : AddMonoidAlgebra k (Fin n →₀ ℤ)) (x : Fin n → kˣ) :
    torusMultiplicity (Function.update f j (g * g')) x =
      torusMultiplicity (Function.update f j g) x +
        torusMultiplicity (Function.update f j g') x := by
  sorry

/-- 2.3 Multiplicities are invariant under an automorphism of the Laurent ring that moves the
point `y` to the point `x`. -/
theorem torusMultiplicity_map_algEquiv {m : ℕ}
    (e : AddMonoidAlgebra k (Fin n →₀ ℤ) ≃ₐ[k] AddMonoidAlgebra k (Fin n →₀ ℤ))
    (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) (x y : Fin n → kˣ)
    (hxy : (torusEval x).comp e.toAlgHom = torusEval y) :
    torusMultiplicity (fun j ↦ e (f j)) x = torusMultiplicity f y := by
  sorry

/-- 2.3 Orders on a curve (Mondal, Theorem C.5): at a maximal ideal `p` of a finitely generated
`k`-algebra at which the ideal `I` cuts out a curve, the length modulo `I` and a non-zero-divisor
`g` is the sum, over the minimal primes `q ⊆ p` of `I`, of the length of `I` at `q` times the sum
of the orders of `g` at the places of the fraction field of `R ⧸ q` centred at `p`. -/
theorem length_quotient_eq_finsum_mul_ord [IsAlgClosed k] {R : Type*} [CommRing R] [Algebra k R]
    [Algebra.FiniteType k R] (I p : Ideal R) [p.IsMaximal] (hIp : I ≤ p)
    (hI : ∀ q ∈ I.minimalPrimes, q ≤ p → ringKrullDim (R ⧸ q) = 1) (g : R)
    (hg : IsSMulRegular (Localization.AtPrime p ⧸ I.map (algebraMap R (Localization.AtPrime p)))
      (algebraMap R (Localization.AtPrime p) g)) :
    Module.length (Localization.AtPrime p) (Localization.AtPrime p ⧸
        (I ⊔ Ideal.span {g}).map (algebraMap R (Localization.AtPrime p))) ≠ ⊤ ∧
    ((Module.length (Localization.AtPrime p) (Localization.AtPrime p ⧸
        (I ⊔ Ideal.span {g}).map (algebraMap R (Localization.AtPrime p)))).toNat : ℤ) =
      ∑ᶠ (q : PrimeSpectrum R) (_ : q.asIdeal ∈ I.minimalPrimes ∧ q.asIdeal ≤ p),
        ((Module.length (Localization.AtPrime q.asIdeal) (Localization.AtPrime q.asIdeal ⧸
          I.map (algebraMap R (Localization.AtPrime q.asIdeal)))).toNat : ℤ) *
        ∑ᶠ (P : TauCeti.Place k (FractionRing (R ⧸ q.asIdeal)))
          (_ : ∀ r : R, P.valuation (algebraMap (R ⧸ q.asIdeal) (FractionRing (R ⧸ q.asIdeal))
              (Ideal.Quotient.mk q.asIdeal r)) ≤ 1 ∧
            (r ∈ p → P.valuation (algebraMap (R ⧸ q.asIdeal) (FractionRing (R ⧸ q.asIdeal))
              (Ideal.Quotient.mk q.asIdeal r)) < 1)),
          P.ord (algebraMap (R ⧸ q.asIdeal) (FractionRing (R ⧸ q.asIdeal))
            (Ideal.Quotient.mk q.asIdeal g)) := by
  sorry

/-- 2.4 A family with no zero escaping to infinity at `t = 0`: if the zero set at `t = 0` is
finite and every branch of the family over `t = 0` has weight `0`, then no member of the family
has more isolated zeros than the member at `t = 0`. -/
theorem isolatedTorusRootCount_le_of_branchWeight_eq_zero [IsAlgClosed k]
    (h : Fin n → AddMonoidAlgebra k[X] (Fin n →₀ ℤ))
    (h₀ : {x : Fin n → kˣ | ∀ j,
      torusEval x (AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval (0 : k)) (h j)) = 0}.Finite)
    (hbr : ∀ φ : AddMonoidAlgebra k[X] (Fin n →₀ ℤ) →ₐ[k] LaurentSeries k,
      (∀ j, φ (h j) = 0) → 0 < (φ (AddMonoidAlgebra.single 0 Polynomial.X)).order →
        branchWeight φ = 0)
    (ε : k) :
    isolatedTorusRootCount (fun j ↦ AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval ε) (h j)) ≤
      torusRootCount
        (fun j ↦ AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval (0 : k)) (h j)) := by
  sorry

/-- 2.4 A rational curve of zeros of a family that passes through an isolated zero and runs to
infinity at `t = 0`: then some member of the family has more isolated zeros than the member at
`t = 0`. -/
theorem exists_isolatedTorusRootCount_lt_of_ratFunc [IsAlgClosed k]
    (h : Fin n → AddMonoidAlgebra k[X] (Fin n →₀ ℤ))
    (ψ : AddMonoidAlgebra k[X] (Fin n →₀ ℤ) →ₐ[k] RatFunc k)
    (hψX : ψ (AddMonoidAlgebra.single 0 Polynomial.X) = RatFunc.X) (hψ : ∀ j, ψ (h j) = 0)
    (hν : ∃ i, ((ψ (laurentVar k[X] i) : RatFunc k) : LaurentSeries k).order ≠ 0)
    (hε₁ : ∃ ε₁ : k, (∀ i, RatFunc.eval (RingHom.id k) ε₁ (ψ (laurentVar k[X] i)) ≠ 0) ∧
      {x : Fin n → kˣ | ∀ j,
        torusEval x (AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval ε₁) (h j)) = 0}.Finite) :
    ∃ ε : k,
      isolatedTorusRootCount
          (fun j ↦ AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval (0 : k)) (h j)) <
        isolatedTorusRootCount
          (fun j ↦ AddMonoidAlgebra.mapAlgHom _ (Polynomial.aeval ε) (h j)) := by
  sorry

/-- 2.5 The facet formula for the number of zeros (Mondal (14)): under the hypotheses on the
initial systems of the last `n` equations, the number of common zeros of `f 0, …, f n` in
`n + 1` variables is `-∑_ν minWeight ν (supp f 0) · N_ν` over primitive `ν`, where `N_ν` is the
number of zeros of the initial forms of `f 1, …, f n` carried to `n` variables by the completion
`A ν` of `ν` to a unimodular matrix. -/
theorem torusRootCount_eq_neg_finsum [IsAlgClosed k]
    (f : Fin (n + 1) → AddMonoidAlgebra k (Fin (n + 1) →₀ ℤ))
    (A : (Fin (n + 1) → ℤ) → Fin n → Fin (n + 1) → ℤ)
    (hA : ∀ ν, IsPrimitiveVector ν → IsUnit (Matrix.of (Fin.cons ν (A ν))).det)
    (h₁ : ∀ ν : Fin (n + 1) → ℤ, ν ≠ 0 →
      Module.finrank ℝ (vectorSpan ℝ (lowerFace ν
        (∑ j : Fin n, AddMonoidAlgebra.newtonPolytope (f j.succ)))) < n →
      ¬ ∃ x : Fin (n + 1) → kˣ, ∀ j : Fin n, torusEval x (initialForm ν (f j.succ)) = 0)
    (h₂ : ∀ ν : Fin (n + 1) → ℤ, ν ≠ 0 →
      Module.finrank ℝ (vectorSpan ℝ (lowerFace ν
        (∑ j : Fin n, AddMonoidAlgebra.newtonPolytope (f j.succ)))) = n →
      ¬ ∃ x : Fin (n + 1) → kˣ, ∀ j, torusEval x (initialForm ν (f j)) = 0) :
    torusRootCount f ≠ ⊤ ∧
      (∀ ν, IsPrimitiveVector ν → torusRootCount (fun j : Fin n ↦
        AddMonoidAlgebra.mapDomainRingHom k (latticeMap (A ν))
          (initialForm ν (f j.succ))) ≠ ⊤) ∧
      {ν | IsPrimitiveVector ν ∧ torusRootCount (fun j : Fin n ↦
        AddMonoidAlgebra.mapDomainRingHom k (latticeMap (A ν))
          (initialForm ν (f j.succ))) ≠ 0}.Finite ∧
      ((torusRootCount f).toNat : ℤ) =
        -∑ᶠ (ν : Fin (n + 1) → ℤ) (_ : IsPrimitiveVector ν),
          minWeight ν (f 0).coeff.support *
            ((torusRootCount fun j : Fin n ↦ AddMonoidAlgebra.mapDomainRingHom k
              (latticeMap (A ν)) (initialForm ν (f j.succ))).toNat : ℤ) := by
  sorry

/-- 2.6 The lattice facet formula for the volume (Mondal, Corollary E.9, written with least
weights): `(n + 1) · vol(conv S) = -∑_ν minWeight ν S · vol(A ν (face_ν))` over primitive `ν`,
where `A ν` completes `ν` to a unimodular matrix. -/
theorem volume_latticePolytope_eq_neg_finsum (S : Finset (Fin (n + 1) →₀ ℤ)) (hS : S.Nonempty)
    (A : (Fin (n + 1) → ℤ) → Fin n → Fin (n + 1) → ℤ)
    (hA : ∀ ν, IsPrimitiveVector ν → IsUnit (Matrix.of (Fin.cons ν (A ν))).det) :
    {ν | IsPrimitiveVector ν ∧
      volume (realLatticeMap (A ν) '' lowerFace ν (latticePolytope S)) ≠ 0}.Finite ∧
    ((n + 1 : ℕ) : ℝ) * (volume (latticePolytope S)).toReal =
      -∑ᶠ (ν : Fin (n + 1) → ℤ) (_ : IsPrimitiveVector ν),
        (minWeight ν S : ℝ) *
          (volume (realLatticeMap (A ν) '' lowerFace ν (latticePolytope S))).toReal := by
  sorry

/-! ## Layer 3: root counts -/

/-- 3.1 Finiteness: a non-degenerate system has finitely many common zeros on the torus. -/
theorem finite_setOf_torusEval_eq_zero [IsAlgClosed k] {m : ℕ}
    {f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)} (hf : IsBKKNondegenerate f) :
    {x : Fin n → kˣ | ∀ j, torusEval x (f j) = 0}.Finite := by
  sorry

/-- 3.2 Non-degeneracy is generic: if `m ≥ n` or the sum of the lattice polytopes has dimension
less than `m`, then outside the zero set of a nonzero polynomial in the coefficients the system
has the prescribed Newton polytopes and is non-degenerate. -/
theorem exists_generic_isBKKNondegenerate [IsAlgClosed k] {m : ℕ}
    (A : Fin m → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (hm : n ≤ m ∨
      Module.finrank ℝ (vectorSpan ℝ (∑ j, latticePolytope (A j))) < m) :
    ∃ D : MvPolynomial (Σ j, A j) k, D ≠ 0 ∧ ∀ c : (Σ j, A j) → k, MvPolynomial.eval c D ≠ 0 →
      (∀ j, AddMonoidAlgebra.newtonPolytope (sparseSystem A c j) = latticePolytope (A j)) ∧
        IsBKKNondegenerate (sparseSystem A c) := by
  sorry

/-- 3.2 Proper non-degeneracy is generic: outside the zero set of a nonzero polynomial in the
coefficients the system has the prescribed Newton polytopes and is properly non-degenerate. -/
theorem exists_generic_isProperlyNondegenerate [IsAlgClosed k] {m : ℕ}
    (A : Fin m → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty) :
    ∃ D : MvPolynomial (Σ j, A j) k, D ≠ 0 ∧ ∀ c : (Σ j, A j) → k, MvPolynomial.eval c D ≠ 0 →
      (∀ j, AddMonoidAlgebra.newtonPolytope (sparseSystem A c j) = latticePolytope (A j)) ∧
        IsProperlyNondegenerate (sparseSystem A c) := by
  sorry

/-- 3.3 Sufficiency of non-degeneracy: a non-degenerate system with Newton polytopes the lattice
polytopes of its supports `A j` has at least as many zeros as any system supported in the
`A j` has isolated zeros. -/
theorem isolatedTorusRootCount_le_torusRootCount [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (f g : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hfA : ∀ j, (f j).coeff.support ⊆ A j)
    (hNP : ∀ j, AddMonoidAlgebra.newtonPolytope (f j) = latticePolytope (A j))
    (hf : IsBKKNondegenerate f) (hgA : ∀ j, (g j).coeff.support ⊆ A j) :
    isolatedTorusRootCount g ≤ torusRootCount f := by
  sorry

/-- 3.3 Bernstein's bound: `n` Laurent polynomials supported in `A 0, …, A (n-1)` have at most
the mixed volume of the lattice polytopes of the `A j` isolated common zeros on the torus,
counted with multiplicity. -/
theorem isolatedTorusRootCount_le_mixedVolume [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, (f j).coeff.support ⊆ A j) :
    (isolatedTorusRootCount f : ℝ≥0∞) ≤
      ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

/-- 3.4 Bernstein's non-degeneracy criterion: if the mixed volume of the Newton polytopes of
nonzero Laurent polynomials `f j` is nonzero, the bound is attained exactly when the system is
non-degenerate. -/
theorem isolatedTorusRootCount_eq_mixedVolume_iff [IsAlgClosed k]
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ)) (hf : ∀ j, f j ≠ 0)
    (hmv : mixedVolume (fun j ↦ AddMonoidAlgebra.newtonPolytope (f j)) ≠ 0) :
    (isolatedTorusRootCount f : ℝ≥0∞) =
        ENNReal.ofReal (mixedVolume fun j ↦ AddMonoidAlgebra.newtonPolytope (f j)) ↔
      IsBKKNondegenerate f := by
  sorry

/-- 3.5 Bernstein's theorem: for coefficients outside the zero set of a nonzero polynomial, a
system with supports `A j` has only isolated common zeros on the torus, and their number with
multiplicity is the mixed volume of the lattice polytopes of the `A j`. -/
theorem exists_generic_torusRootCount_eq_mixedVolume [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty) :
    ∃ D : MvPolynomial (Σ j, A j) k, D ≠ 0 ∧ ∀ c : (Σ j, A j) → k, MvPolynomial.eval c D ≠ 0 →
      torusRootCount (sparseSystem A c) = isolatedTorusRootCount (sparseSystem A c) ∧
        (torusRootCount (sparseSystem A c) : ℝ≥0∞) =
          ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

/-- 3.6 Kushnirenko's bound: `n` Laurent polynomials supported in one set `A` have at most
`n! · vol(conv A)` isolated common zeros on the torus. -/
theorem isolatedTorusRootCount_le_kushnirenko [IsAlgClosed k] (A : Finset (Fin n →₀ ℤ))
    (hA : A.Nonempty) (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, (f j).coeff.support ⊆ A) :
    (isolatedTorusRootCount f : ℝ≥0∞) ≤
      (n.factorial : ℝ≥0∞) * volume (latticePolytope A) := by
  sorry

/-- 3.6 Kushnirenko's criterion: if every `f j` has the full-dimensional Newton polytope `P`, the
bound `n! · vol P` is attained exactly when the system is non-degenerate. -/
theorem isolatedTorusRootCount_eq_kushnirenko_iff [IsAlgClosed k] {P : Set (Fin n → ℝ)}
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, AddMonoidAlgebra.newtonPolytope (f j) = P)
    (hP : volume P ≠ 0) :
    (isolatedTorusRootCount f : ℝ≥0∞) = (n.factorial : ℝ≥0∞) * volume P ↔
      IsBKKNondegenerate f := by
  sorry

/-- 3.7 A common zero of infinite multiplicity, that is, on a positive-dimensional component of
the common zero set, forces a strict inequality in Bernstein's bound when the mixed volume is
nonzero. -/
theorem isolatedTorusRootCount_lt_of_torusMultiplicity_eq_top [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ)) (hf : ∀ j, (f j).coeff.support ⊆ A j)
    (hmv : mixedVolume (fun j ↦ latticePolytope (A j)) ≠ 0)
    {x : Fin n → kˣ} (hx : torusMultiplicity f x = ⊤) :
    (isolatedTorusRootCount f : ℝ≥0∞) <
      ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

end Torus

end TauCetiRoadmap.BernsteinKushnirenkoRootCounts
