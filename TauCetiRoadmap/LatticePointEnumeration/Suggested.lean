import Mathlib
import TauCeti.Geometry.Toric.Algebraic.Fan.Basic
import TauCeti.Geometry.Toric.Algebraic.Ray.Primitive
import TauCeti.Geometry.Convex.Cone.LatticePoints

/-!
# Lattice-point enumeration in rational cones and polytopes: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each target with `sorry`: the standard
lattice, triangulations as simplicial fans and EC1 Lemma 4.5.1, and the Möbius function of the face
poset of a triangulation, EC1 Lemma 4.5.2 in the parts (b)–(d) of §1.3 (§§1.1–1.3); the solution
monoid and cone and the decomposition (4.17) (§§2.1–2.2); simplicial monoids, Cor 4.5.8 and Lemma
4.5.12 (§3.1); completely fundamental elements and both halves of Theorem 4.5.11, the leastness
included (§3.2); Lemma 4.5.13, Theorem 4.5.14 and Cor 4.5.16 (§4.1); finiteness of level sets, the
specialized denominator and the pole order (§4.2); rational and lattice polytopes, their counts,
Theorem 4.6.8 in the parts (a)–(c) of §5.3 with the period, the degree and the agreement at `0`,
Theorem 4.6.9, Cor 4.6.11 and the leading coefficient of a full-dimensional lattice polytope
(§§5.1–5.4); magic squares, their monoids, Lemma 4.6.1 and Props 4.6.2 and 4.6.4 (§§6.1–6.2).

Stated only in the README: the relative volume of a polytope of lower dimension (its definition
goes through a `ℤ`-basis of the lattice of the affine span, chosen and then shown irrelevant), and
the Birkhoff polytope of §6.3, which is Mathlib's `doublyStochastic` read in coordinates.

Copied supplier definitions: `MvPowerSeries.IsRational` (HadamardProductsAndDFiniteSeries §2.3),
`invVars`, `laurentMonomial` and `MvPowerSeries.IsRational.frac`
(SymbolicMethodAndCombinatorialClasses §2.4), and `quasipolynomials`
(SymbolicMethodAndCombinatorialClasses §2.8). They stand in for the supplier's declarations and
are deleted when those land.

Every definition below is complete; only theorems carry `sorry`.
-/

noncomputable section

open Polynomial
open scoped Polynomial PowerSeries Pointwise

namespace TauCetiRoadmap.LatticePointEnumeration

/-! ## Copied supplier definitions -/

namespace MvPowerSeries

/-- Copy of `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3. -/
def IsRational {σ K : Type*} [Field K] (F : MvPowerSeries σ K) : Prop :=
  ∃ P Q : MvPolynomial σ K, Q ≠ 0 ∧ (Q : MvPowerSeries σ K) * F = P

end MvPowerSeries

section Multivariate

variable {σ K : Type*} [Field K]

/-- Substituting `x_i ↦ x_i⁻¹` in a polynomial is injective (SymbolicMethodAndCombinatorialClasses
§2.4): for `n` dominating the exponents of `P`, `x^n · P(1/x)` is a polynomial with the same
coefficients. -/
theorem injective_aeval_inv_X :
    Function.Injective (MvPolynomial.aeval (R := K)
      (fun i : σ => (algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
        (MvPolynomial.X i))⁻¹)) := by
  classical
  set ι := algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
  set g : σ → FractionRing (MvPolynomial σ K) := fun i => (ι (MvPolynomial.X i))⁻¹
  have hι : Function.Injective ι := IsFractionRing.injective _ _
  have hX : ∀ i, ι (MvPolynomial.X i) ≠ 0 := fun i h =>
    MvPolynomial.X_ne_zero (R := K) i (hι (h.trans (map_zero ι).symm))
  have hinv : ∀ d : σ →₀ ℕ,
      ι (MvPolynomial.monomial d 1) * MvPolynomial.aeval g (MvPolynomial.monomial d (1 : K)) =
        1 := by
    intro d
    rw [MvPolynomial.aeval_monomial, (algebraMap K _).map_one, one_mul,
      MvPolynomial.monomial_eq, MvPolynomial.C_1, one_mul, map_finsuppProd, ← Finsupp.prod_mul]
    refine Finset.prod_eq_one fun i _ => ?_
    simp only [map_pow, g]
    rw [← mul_pow, mul_inv_cancel₀ (hX i), one_pow]
  have key : ∀ n d : σ →₀ ℕ, d ≤ n → ∀ c : K,
      ι (MvPolynomial.monomial n 1) * MvPolynomial.aeval g (MvPolynomial.monomial d c) =
        ι (MvPolynomial.monomial (n - d) c) := by
    intro n d hd c
    have h1 : (MvPolynomial.monomial n (1 : K)) =
        MvPolynomial.monomial (n - d) 1 * MvPolynomial.monomial d 1 := by
      rw [MvPolynomial.monomial_mul_monomial, tsub_add_cancel_of_le hd, mul_one]
    have h2 : ∀ e : σ →₀ ℕ, (MvPolynomial.monomial e c : MvPolynomial σ K) =
        MvPolynomial.C c * MvPolynomial.monomial e 1 := fun e => by
      rw [MvPolynomial.C_mul_monomial, mul_one]
    have hC : ι (MvPolynomial.C c) = algebraMap K _ c :=
      (IsScalarTower.algebraMap_apply K (MvPolynomial σ K) _ c).symm
    rw [h1, h2 d, h2 (n - d), map_mul, map_mul, map_mul, MvPolynomial.aeval_C, hC]
    linear_combination (ι (MvPolynomial.monomial (n - d) 1) * algebraMap K _ c) * hinv d
  rw [injective_iff_map_eq_zero]
  intro P hP
  set n := P.support.sup id
  have hle : ∀ d ∈ P.support, d ≤ n := fun d hd => Finset.le_sup (f := id) hd
  set Q : MvPolynomial σ K := ∑ d ∈ P.support, MvPolynomial.monomial (n - d) (P.coeff d)
  have hQ : ι Q = 0 := by
    have : ι (MvPolynomial.monomial n 1) * MvPolynomial.aeval g P = ι Q := by
      conv_lhs => rw [P.as_sum]
      rw [map_sum, Finset.mul_sum, map_sum]
      exact Finset.sum_congr rfl fun d hd => key n d (hle d hd) _
    rw [← this, hP, mul_zero]
  have hQ0 : Q = 0 := hι (hQ.trans (map_zero ι).symm)
  refine MvPolynomial.ext _ _ fun d => ?_
  by_contra hd
  have hd' : P.coeff d ≠ 0 := by simpa using hd
  have hdmem : d ∈ P.support := MvPolynomial.mem_support_iff.2 hd'
  have : Q.coeff (n - d) = P.coeff d := by
    rw [MvPolynomial.coeff_sum, Finset.sum_eq_single d]
    · simp [MvPolynomial.coeff_monomial]
    · intro e he hed
      have hne : n - e ≠ n - d := fun h =>
        hed ((tsub_right_inj (hle e he) (hle d hdmem)).1 h)
      simp [MvPolynomial.coeff_monomial, hne.symm]
    · intro h; exact absurd hdmem h
  simp [hQ0] at this
  exact hd' this.symm

/-- Copy of `invVars` of SymbolicMethodAndCombinatorialClasses §2.4: the inversion
`x_i ↦ x_i⁻¹` on the field of rational functions in the variables `σ`. -/
def invVars : FractionRing (MvPolynomial σ K) →ₐ[K] FractionRing (MvPolynomial σ K) :=
  IsFractionRing.liftAlgHom (R := K) (A := MvPolynomial σ K)
    (K := FractionRing (MvPolynomial σ K))
    (g := MvPolynomial.aeval (R := K)
      (fun i : σ => (algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
        (MvPolynomial.X i))⁻¹))
    injective_aeval_inv_X

/-- Copy of `laurentMonomial` of SymbolicMethodAndCombinatorialClasses §2.4: the Laurent monomial
`x^γ` for `γ : σ →₀ ℤ`. -/
def laurentMonomial (γ : σ →₀ ℤ) : FractionRing (MvPolynomial σ K) :=
  γ.prod fun i k => algebraMap (MvPolynomial σ K) _ (MvPolynomial.X i) ^ k

/-- Copy of `MvPowerSeries.IsRational.frac` of SymbolicMethodAndCombinatorialClasses §2.4: the
value `P / Q` of a rational series, read off from a chosen presentation `Q · F = P`; the supplier
proves that it does not depend on the choice. -/
def MvPowerSeries.IsRational.frac {F : _root_.MvPowerSeries σ K}
    (hF : MvPowerSeries.IsRational F) : FractionRing (MvPolynomial σ K) :=
  algebraMap (MvPolynomial σ K) _ hF.choose /
    algebraMap (MvPolynomial σ K) _ hF.choose_spec.choose

end Multivariate

/-- Copy of `quasipolynomials` of SymbolicMethodAndCombinatorialClasses §2.8: the functions
`g : ℤ → R` with `g n = (c n).eval n` for constituents `c : ZMod N → R[X]`. -/
def quasipolynomials (R : Type*) [CommRing R] (N : ℕ) [NeZero N] : Subalgebra R (ℤ → R) where
  carrier := {g | ∃ c : ZMod N → R[X], ∀ n : ℤ, g n = (c n).eval (n : R)}
  mul_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨c * d, fun n => by simp [hc n, hd n]⟩
  add_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨c + d, fun n => by simp [hc n, hd n]⟩
  algebraMap_mem' r := ⟨fun _ => Polynomial.C r, fun n => by simp⟩

/-! ## Layer 1: cones with a lattice and their triangulations -/

section Cones

open TauCeti.Toric

variable {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]

/-- §1.1: the standard lattice `ℤ^ι ⊆ ℝ^ι` is an integral lattice. -/
theorem isIntegralLattice_intCast (ι : Type*) [Fintype ι] :
    IsIntegralLattice ((Int.castAddHom ℝ).compLeft ι) := by
  sorry

/-- The dimension of a cone: that of its linear span. -/
def coneDim (C : PointedCone ℝ V) : ℕ :=
  Module.finrank ℝ (Submodule.span ℝ (C : Set V))

/-- §1.1: the boundary of a cone, the union of its facets (faces of dimension `dim C − 1`). -/
def coneBoundary (C : PointedCone ℝ V) : Set V :=
  ⋃ (F : PointedCone ℝ V) (_ : F.IsFaceOf C) (_ : coneDim F + 1 = coneDim C), (F : Set V)

/-- §1.2: a fan is a triangulation of the cone `C` when its cones are simplicial and its support
is `C`. -/
def Fan.IsTriangulation {i : N →+ V} (Φ : Fan i) (C : PointedCone ℝ V) : Prop :=
  (∀ σ ∈ Φ.cones, σ.IsSimplicial) ∧ Φ.support = (C : Set V)

/-- §1.2, EC1 Lemma 4.5.1: every toric cone has a triangulation whose rays are its rays; derived
from ConeComplexesAndSubdivisions §8.1 applied to `Fan.ofCone`. -/
theorem exists_isTriangulation {i : N →+ V} (hi : IsIntegralLattice i) {C : PointedCone ℝ V}
    (hC : IsToricCone i C) :
    ∃ Φ : Fan i, Fan.IsTriangulation Φ C ∧ ∀ ρ : PointedCone ℝ V,
      (ρ ∈ Φ.cones ∧ coneDim ρ = 1) ↔ (ρ.IsFaceOf C ∧ coneDim ρ = 1) := by
  sorry

variable {i : N →+ V} {Φ : Fan i} {C : PointedCone ℝ V}
  [LocallyFiniteOrder (WithTop Φ.cones)] [DecidableEq (WithTop Φ.cones)]

/-- §1.3 (b), from EC1 Lemma 4.5.2: in the face poset of a triangulation with a top adjoined,
`μ(σ, τ) = (−1)^(dim τ − dim σ)`. -/
theorem mu_coe_coe (hΦ : Fan.IsTriangulation Φ C) {σ τ : Φ.cones} (h : σ ≤ τ) :
    IncidenceAlgebra.mu ℤ (σ : WithTop Φ.cones) (τ : WithTop Φ.cones) =
      (-1) ^ (coneDim (τ : PointedCone ℝ V) - coneDim (σ : PointedCone ℝ V)) := by
  sorry

/-- §1.3 (c), from EC1 Lemma 4.5.2: `μ(σ, 1̂) = (−1)^(d − dim σ + 1)` for an interior cone `σ`. -/
theorem mu_coe_top_of_interior (hi : IsIntegralLattice i) (hC : IsToricCone i C)
    (hΦ : Fan.IsTriangulation Φ C) {σ : Φ.cones}
    (hσ : ¬ ((σ : PointedCone ℝ V) : Set V) ⊆ coneBoundary C) :
    IncidenceAlgebra.mu ℤ (σ : WithTop Φ.cones) ⊤ =
      (-1) ^ (coneDim C - coneDim (σ : PointedCone ℝ V) + 1) := by
  sorry

/-- §1.3 (d), from EC1 Lemma 4.5.2: `μ(σ, 1̂) = 0` for a boundary cone `σ`. -/
theorem mu_coe_top_of_boundary (hi : IsIntegralLattice i) (hC : IsToricCone i C)
    (hΦ : Fan.IsTriangulation Φ C) {σ : Φ.cones}
    (hσ : ((σ : PointedCone ℝ V) : Set V) ⊆ coneBoundary C) :
    IncidenceAlgebra.mu ℤ (σ : WithTop Φ.cones) ⊤ = 0 := by
  sorry

end Cones

/-! ## Layer 2: linear homogeneous Diophantine systems -/

section Diophantine

variable {κ ι : Type*} [Fintype κ] [Fintype ι] [DecidableEq ι]

/-- §2.1: the monoid `E_Φ` of `ℕ`-solutions of `Φ α = 0`. -/
def solutionMonoid (Φ : Matrix κ ι ℤ) : AddSubmonoid (ι → ℕ) where
  carrier := {α | Φ.mulVec (fun i => (α i : ℤ)) = 0}
  zero_mem' := Matrix.mulVec_zero Φ
  add_mem' := by
    intro a b ha hb
    have ha' : Φ.mulVec (fun i => (a i : ℤ)) = 0 := ha
    have hb' : Φ.mulVec (fun i => (b i : ℤ)) = 0 := hb
    have hab : (fun i => ((a + b) i : ℤ)) = (fun i => (a i : ℤ)) + fun i => (b i : ℤ) := by
      funext i
      simp
    change Φ.mulVec (fun i => ((a + b) i : ℤ)) = 0
    rw [hab, Matrix.mulVec_add, ha', hb', add_zero]

/-- §2.1: the positive solutions `Ē_Φ`. -/
def positiveSolutions (Φ : Matrix κ ι ℤ) : Set (ι → ℕ) :=
  {α | α ∈ solutionMonoid Φ ∧ ∀ i, 0 < α i}

/-- §2.1: the solution cone `C_Φ = {x ∈ ℝ^ι : x ≥ 0, Φ x = 0}`. -/
def solutionCone (Φ : Matrix κ ι ℤ) : PointedCone ℝ (ι → ℝ) where
  carrier := {x | 0 ≤ x ∧ (Φ.map (Int.cast : ℤ → ℝ)).mulVec x = 0}
  zero_mem' := by simp
  add_mem' := by
    rintro a b ⟨ha0, ha⟩ ⟨hb0, hb⟩
    exact ⟨add_nonneg ha0 hb0, by rw [Matrix.mulVec_add, ha, hb, add_zero]⟩
  smul_mem' := by
    rintro c x ⟨hx0, hx⟩
    refine ⟨?_, ?_⟩
    · exact smul_nonneg c.2 hx0
    · change (Φ.map (Int.cast : ℤ → ℝ)).mulVec ((c : ℝ) • x) = 0
      rw [Matrix.mulVec_smul, hx, smul_zero]

/-- §2.1: the solution cone is a toric cone for the standard lattice. -/
theorem isToricCone_solutionCone (Φ : Matrix κ ι ℤ) :
    TauCeti.Toric.IsToricCone ((Int.castAddHom ℝ).compLeft ι) (solutionCone Φ) := by
  sorry

/-- §2.1: the generating function `∑_{α ∈ G} x^α` of a set of vectors, over any commutative
semiring. -/
def genFun (R : Type*) [CommSemiring R] (G : Set (ι → ℕ)) : _root_.MvPowerSeries ι R :=
  fun d => by
    classical
    exact if (Finsupp.equivFunOnFinite d) ∈ G then 1 else 0

/-- §2.1: the dimension `|ι| − rank Φ` of the solution cone of a positive system. -/
theorem finrank_span_solutionCone {Φ : Matrix κ ι ℤ} (hpos : (positiveSolutions Φ).Nonempty) :
    coneDim (solutionCone Φ) = Fintype.card ι - (Φ.map (Int.cast : ℤ → ℚ)).rank := by
  sorry

/-- §2.2: the solutions whose image lies in the cone `σ`, the monoid `E_σ`. -/
def coneSolutions (Φ : Matrix κ ι ℤ) (σ : PointedCone ℝ (ι → ℝ)) : Set (ι → ℕ) :=
  {α | α ∈ solutionMonoid Φ ∧ (fun i => (α i : ℝ)) ∈ σ}

/-- §2.2, EC1 Lemma 4.5.4 (4.17): `E(x) = −∑_σ μ(σ, 1̂) E_σ(x)` for a triangulation of `C_Φ`. -/
theorem genFun_solutionMonoid_eq_sum_mu (R : Type*) [CommRing R] (Φ : Matrix κ ι ℤ)
    {Ψ : TauCeti.Toric.Fan ((Int.castAddHom ℝ).compLeft ι)}
    (hΨ : Fan.IsTriangulation Ψ (solutionCone Φ)) [Fintype Ψ.cones]
    [LocallyFiniteOrder (WithTop Ψ.cones)] [DecidableEq (WithTop Ψ.cones)] :
    genFun R (solutionMonoid Φ : Set (ι → ℕ)) =
      -∑ σ : Ψ.cones, (IncidenceAlgebra.mu ℤ (σ : WithTop Ψ.cones) ⊤ : R) •
        genFun R (coneSolutions Φ (σ : PointedCone ℝ (ι → ℝ))) := by
  sorry

end Diophantine

/-! ## Layer 3: simplicial monoids and the denominator theorem -/

section Simplicial

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- §3.1: the simplicial monoid `M(α)` of a finite family of vectors. -/
def simplicialMonoid (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ n : ℕ, 0 < n ∧ ∃ c : κ → ℕ, n • γ = ∑ k, c k • α k}

/-- §3.1: its interior `M̄(α)`, with all coefficients positive. -/
def simplicialInterior (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ n : ℕ, 0 < n ∧ ∃ c : κ → ℕ, (∀ k, 0 < c k) ∧ n • γ = ∑ k, c k • α k}

/-- §3.1: the half-open parallelepiped `D(α)`, coefficients in `[0, 1)`. -/
def parallelepiped (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ b : κ → ℚ, (∀ k, 0 ≤ b k ∧ b k < 1) ∧
    (fun i => (γ i : ℚ)) = ∑ k, b k • fun i => (α k i : ℚ)}

/-- §3.1: the half-open parallelepiped `D̄(α)`, coefficients in `(0, 1]`. -/
def parallelepipedBar (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ b : κ → ℚ, (∀ k, 0 < b k ∧ b k ≤ 1) ∧
    (fun i => (γ i : ℚ)) = ∑ k, b k • fun i => (α k i : ℚ)}

/-- §3.1: the half-open parallelepiped of every finite family is finite. -/
theorem parallelepiped_finite (α : κ → ι → ℕ) : (parallelepiped α).Finite := by
  sorry

/-- The monomial `x^γ` of a vector `γ : ι → ℕ`, as a power series. -/
def monomialVec (R : Type*) [CommSemiring R] (γ : ι → ℕ) : _root_.MvPowerSeries ι R :=
  _root_.MvPowerSeries.monomial (Finsupp.equivFunOnFinite.symm γ) 1

/-- The monomial `x^γ` of a vector `γ : ι → ℕ`, as a polynomial. -/
def monomialPoly (R : Type*) [CommSemiring R] (γ : ι → ℕ) : MvPolynomial ι R :=
  MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm γ) 1

/-- §3.1, EC1 Cor 4.5.8 (4.24) with the denominator cleared, over every commutative ring. -/
theorem genFun_simplicialMonoid_mul_prod (R : Type*) [CommRing R] {α : κ → ι → ℕ}
    (hα : LinearIndependent ℚ fun k i => (α k i : ℚ)) :
    genFun R (simplicialMonoid α) * ∏ k, (1 - monomialVec R (α k)) =
      ∑ γ ∈ (parallelepiped_finite α).toFinset, monomialVec R γ := by
  sorry

/-- §3.1, EC1 Lemma 4.5.12, for every finite family: `D̄(α) = (∑ α) − D(α)`. -/
theorem parallelepipedBar_eq_image (α : κ → ι → ℕ) :
    parallelepipedBar α = (fun β => (∑ k, α k) - β) '' parallelepiped α := by
  sorry

/-- §3.2: `β` is completely fundamental in `F`: `β ∈ F`, `β ≠ 0`, and whenever
`n • β = a + a'` with `a, a' ∈ F`, then `a = i • β` and `a' = (n − i) • β` for some `i ≤ n`. -/
def IsCompletelyFundamental {M : Type*} [AddMonoid M] (F : Set M) (β : M) : Prop :=
  β ∈ F ∧ β ≠ 0 ∧ ∀ n : ℕ, 0 < n → ∀ a ∈ F, ∀ a' ∈ F, n • β = a + a' →
    ∃ i ≤ n, a = i • β ∧ a' = (n - i) • β

variable {κ' : Type*} [Fintype κ']

/-- §3.2: a solution monoid has finitely many completely fundamental elements. -/
theorem finite_completelyFundamental (Φ : Matrix κ' ι ℤ) :
    {β | IsCompletelyFundamental (solutionMonoid Φ : Set (ι → ℕ)) β}.Finite := by
  sorry

/-- §3.2, EC1 Theorem 4.5.11: `E(x) · ∏_{β ∈ CF(E)} (1 − x^β)` is a polynomial. -/
theorem exists_genFun_solutionMonoid_mul_prod (R : Type*) [CommRing R] (Φ : Matrix κ' ι ℤ) :
    ∃ P : MvPolynomial ι R,
      genFun R (solutionMonoid Φ : Set (ι → ℕ)) *
          ∏ β ∈ (finite_completelyFundamental Φ).toFinset, (1 - monomialVec R β) =
        (P : _root_.MvPowerSeries ι R) := by
  sorry

/-- §3.2, EC1 Theorem 4.5.11: `Ē(x) · ∏_{β ∈ CF(E)} (1 − x^β)` is a polynomial. -/
theorem exists_genFun_positiveSolutions_mul_prod (R : Type*) [CommRing R] (Φ : Matrix κ' ι ℤ) :
    ∃ P : MvPolynomial ι R,
      genFun R (positiveSolutions Φ) *
          ∏ β ∈ (finite_completelyFundamental Φ).toFinset, (1 - monomialVec R β) =
        (P : _root_.MvPowerSeries ι R) := by
  sorry

/-- §3.2, EC1 Theorem 4.5.11: the denominator `∏_{β ∈ CF(E)} (1 − x^β)` of `E(x)` is the least
one. -/
theorem prod_dvd_of_mul_genFun {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ) {Q P : MvPolynomial ι K}
    (hQ : Q ≠ 0)
    (h : (Q : _root_.MvPowerSeries ι K) * genFun K (solutionMonoid Φ : Set (ι → ℕ)) = P) :
    (∏ β ∈ (finite_completelyFundamental Φ).toFinset, (1 - monomialPoly K β)) ∣ Q := by
  sorry

/-- §3.2, EC1 Theorem 4.5.11: for a positive system the same denominator is the least one of
`Ē(x)`. -/
theorem prod_dvd_of_mul_genFun_positiveSolutions {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ)
    (hpos : (positiveSolutions Φ).Nonempty) {Q P : MvPolynomial ι K} (hQ : Q ≠ 0)
    (h : (Q : _root_.MvPowerSeries ι K) * genFun K (positiveSolutions Φ) = P) :
    (∏ β ∈ (finite_completelyFundamental Φ).toFinset, (1 - monomialPoly K β)) ∣ Q := by
  sorry

/-! ## Layer 4: reciprocity, then specialization -/

/-- §4.1, EC1 Lemma 4.5.13: `M̄(α)(x) = (−1)^#κ M(α)(1/x)` for quasigenerators. -/
theorem frac_simplicialInterior {K : Type*} [Field K] {α : κ → ι → ℕ}
    (hα : LinearIndependent ℚ fun k i => (α k i : ℚ))
    (hM : MvPowerSeries.IsRational (genFun K (simplicialMonoid α)))
    (hM' : MvPowerSeries.IsRational (genFun K (simplicialInterior α))) :
    hM'.frac = (-1) ^ Fintype.card κ * invVars hM.frac := by
  sorry

/-- §4.1, EC1 Theorem 4.5.14: `Ē(x) = (−1)^d E(1/x)` for a positive system, `d = dim C_Φ`. -/
theorem frac_positiveSolutions {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ)
    (hpos : (positiveSolutions Φ).Nonempty)
    (hE : MvPowerSeries.IsRational (genFun K (solutionMonoid Φ : Set (ι → ℕ))))
    (hĒ : MvPowerSeries.IsRational (genFun K (positiveSolutions Φ))) :
    hĒ.frac = (-1) ^ coneDim (solutionCone Φ) * invVars hE.frac := by
  sorry

/-- §4.1, EC1 Cor 4.5.16: `E(1/x) = (−1)^d x^γ E(x)` iff `Ē_Φ = γ + E_Φ`. -/
theorem invVars_frac_eq_iff {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ)
    (hpos : (positiveSolutions Φ).Nonempty)
    (hE : MvPowerSeries.IsRational (genFun K (solutionMonoid Φ : Set (ι → ℕ)))) (γ : ι → ℤ) :
    invVars hE.frac = (-1) ^ coneDim (solutionCone Φ) *
        laurentMonomial (Finsupp.equivFunOnFinite.symm γ) * hE.frac ↔
      positiveSolutions Φ = {β | ∃ α ∈ solutionMonoid Φ,
        (fun i => (β i : ℤ)) = γ + fun i => (α i : ℤ)} := by
  sorry

/-- §4.2: the level `L(α) = ∑ aᵢ αᵢ`. -/
def level (a : ι → ℤ) (α : ι → ℕ) : ℤ := ∑ i, a i * α i

/-- §4.2: the number of elements of `G` of level `r`. -/
def levelCount (a : ι → ℤ) (G : Set (ι → ℕ)) (r : ℕ) : ℕ :=
  Nat.card {α // α ∈ G ∧ level a α = r}

/-- §4.2, the hypothesis of EC1 Lemma 4.5.17: all level sets finite and some positive level
occupied iff the grading is positive and `E_Φ ≠ 0`. -/
theorem finite_level_iff (Φ : Matrix κ' ι ℤ) (a : ι → ℤ) :
    ((∀ r : ℕ, {α | α ∈ solutionMonoid Φ ∧ level a α = r}.Finite) ∧
        ∃ r : ℕ, 0 < r ∧ {α | α ∈ solutionMonoid Φ ∧ level a α = r}.Nonempty) ↔
      (∀ α ∈ solutionMonoid Φ, α ≠ 0 → 0 < level a α) ∧ solutionMonoid Φ ≠ ⊥ := by
  sorry

/-- §4.2: under a positive grading, `G(λ) · ∏_{β ∈ CF} (1 − λ^(L β))` is a polynomial of degree
`< ∑ L(β)`. -/
theorem exists_levelSeries_mul_prod (R : Type*) [CommRing R] (Φ : Matrix κ' ι ℤ) (a : ι → ℤ)
    (ha : ∀ α ∈ solutionMonoid Φ, α ≠ 0 → 0 < level a α) (hne : solutionMonoid Φ ≠ ⊥) :
    ∃ P : R[X], P.natDegree < ∑ β ∈ (finite_completelyFundamental Φ).toFinset,
        (level a β).toNat ∧
      PowerSeries.mk (fun r => (levelCount a (solutionMonoid Φ) r : R)) *
          ∏ β ∈ (finite_completelyFundamental Φ).toFinset,
            ((1 - X ^ (level a β).toNat : R[X]) : R⟦X⟧) = (P : R⟦X⟧) := by
  sorry

/-- §4.2: the reduced denominator of the level series has the root `1` with multiplicity
exactly `dim C_Φ`. -/
theorem rootMultiplicity_one_levelSeries (Φ : Matrix κ' ι ℤ) (a : ι → ℤ)
    (ha : ∀ α ∈ solutionMonoid Φ, α ≠ 0 → 0 < level a α)
    {N D : ℚ[X]} (hND : IsCoprime N D) (hD : D.coeff 0 ≠ 0)
    (h : PowerSeries.mk (fun r => (levelCount a (solutionMonoid Φ) r : ℚ)) * (D : ℚ⟦X⟧) = N) :
    D.rootMultiplicity 1 = coneDim (solutionCone Φ) := by
  sorry

end Simplicial

/-! ## Layer 5: Ehrhart theory of rational polytopes -/

section Ehrhart

variable {ι : Type*} [Fintype ι]

/-- The real vector of a rational vector. -/
def ratVec (q : ι → ℚ) : ι → ℝ := fun i => (q i : ℝ)

/-- §5.1: a rational polytope in `ℝ^ι`: the convex hull of finitely many rational points. -/
def IsRationalPolytope (P : Set (ι → ℝ)) : Prop :=
  ∃ s : Finset (ι → ℚ), convexHull ℝ (ratVec '' (s : Set (ι → ℚ))) = P

/-- §5.1: a lattice polytope: the convex hull of finitely many integer points. -/
def IsLatticePolytope (P : Set (ι → ℝ)) : Prop :=
  ∃ s : Finset (ι → ℤ), convexHull ℝ ((fun z i => (z i : ℝ)) '' (s : Set (ι → ℤ))) = P

/-- §5.1: the dimension of a set, that of the direction of its affine span. -/
def polytopeDim (P : Set (ι → ℝ)) : ℕ :=
  Module.finrank ℝ (affineSpan ℝ P).direction

/-- §5.1: the denominator of a rational vector, the least `q ≥ 1` with `q α` integral. -/
def den (α : ι → ℚ) : ℕ :=
  Finset.univ.lcm fun i => (α i).den

/-- §5.2: `L_P(m)`, the number of integer points of `m P`. -/
def latticeCount (P : Set (ι → ℝ)) (m : ℕ) : ℕ :=
  Nat.card {z : ι → ℤ // (fun i => (z i : ℝ)) ∈ (m : ℝ) • P}

/-- §5.2: `L_(relint P)(m)`, the number of integer points of `m` times the relative interior. -/
def relintLatticeCount (P : Set (ι → ℝ)) (m : ℕ) : ℕ :=
  Nat.card {z : ι → ℤ // (fun i => (z i : ℝ)) ∈ (m : ℝ) • intrinsicInterior ℝ P}

omit [Fintype ι] in
/-- §5.2, a sanity check of `latticeCount` at `m = 0`: the `0`-th dilate of a nonempty set is
`{0}`, with one integer point. -/
theorem latticeCount_zero {P : Set (ι → ℝ)} (hne : P.Nonempty) :
    latticeCount P 0 = 1 := by
  have h : ∀ z : ι → ℤ, (fun i => (z i : ℝ)) ∈ ((0 : ℕ) : ℝ) • P ↔ z = 0 := fun z => by
    simp [Set.zero_smul_set hne, funext_iff]
  simp only [latticeCount, h]
  simp

/-- §5.3 (a), from EC1 Theorem 4.6.8: for `s` the vertex set of `P`, the Ehrhart series times
`∏_{α ∈ s} (1 − λ^(den α))` is a polynomial of degree `< ∑ den α`. -/
theorem exists_ehrhartSeries_mul_prod (s : Finset (ι → ℚ)) (hs : s.Nonempty)
    (hV : ∀ q ∈ s, ratVec q ∈ Set.extremePoints ℝ (convexHull ℝ (ratVec '' (s : Set (ι → ℚ))))) :
    ∃ N : ℤ[X], N.natDegree < ∑ q ∈ s, den q ∧
      PowerSeries.mk (fun m => (latticeCount (convexHull ℝ (ratVec '' (s : Set (ι → ℚ)))) m : ℤ)) *
        ∏ q ∈ s, ((1 - X ^ den q : ℤ[X]) : ℤ⟦X⟧) = (N : ℤ⟦X⟧) := by
  sorry

/-- §5.3 (b), from EC1 Theorem 4.6.8: for `s` the vertex set of `P`, `L_P` agrees at every `m ≥ 0`
with a quasipolynomial whose period divides the denominator of `P` and whose constituents have
degree at most `dim P`, one of them exactly `dim P`. -/
theorem exists_quasipolynomial_latticeCount (s : Finset (ι → ℚ)) (hs : s.Nonempty)
    (hV : ∀ q ∈ s, ratVec q ∈ Set.extremePoints ℝ (convexHull ℝ (ratVec '' (s : Set (ι → ℚ))))) :
    ∃ (N : ℕ) (_ : NeZero N), N ∣ s.lcm den ∧ ∃ c : ZMod N → ℚ[X],
      (∀ a, (c a).natDegree ≤ polytopeDim (convexHull ℝ (ratVec '' (s : Set (ι → ℚ))))) ∧
      (∃ a, (c a).natDegree = polytopeDim (convexHull ℝ (ratVec '' (s : Set (ι → ℚ))))) ∧
      ∀ m : ℕ, (c m).eval (m : ℚ) =
        latticeCount (convexHull ℝ (ratVec '' (s : Set (ι → ℚ)))) m := by
  sorry

/-- §5.3 (c), from EC1 Theorem 4.6.8: the reduced denominator of the Ehrhart series has the root `1`
with multiplicity exactly `dim P + 1`. -/
theorem rootMultiplicity_one_ehrhart {P : Set (ι → ℝ)} (hP : IsRationalPolytope P)
    (hne : P.Nonempty) {N D : ℚ[X]} (hND : IsCoprime N D) (hD : D.coeff 0 ≠ 0)
    (h : PowerSeries.mk (fun m => (latticeCount P m : ℚ)) * (D : ℚ⟦X⟧) = N) :
    D.rootMultiplicity 1 = polytopeDim P + 1 := by
  sorry

/-- §5.3, EC1 Theorem 4.6.9: Ehrhart–Macdonald reciprocity, `L_(relint P)(m) = (−1)^d q(−m)` for
`m ≥ 1`. -/
theorem relintLatticeCount_eq {P : Set (ι → ℝ)} (hP : IsRationalPolytope P) (hne : P.Nonempty)
    {N : ℕ} [NeZero N] {q : ℤ → ℚ} (hq : q ∈ quasipolynomials ℚ N)
    (hqP : ∀ m : ℕ, q m = latticeCount P m) {m : ℕ} (hm : 1 ≤ m) :
    (relintLatticeCount P m : ℚ) = (-1) ^ polytopeDim P * q (-(m : ℤ)) := by
  sorry

/-- §5.4, EC1 Cor 4.6.11 in its correct form: for a lattice polytope, `L_P` is a polynomial of
degree `dim P`, and `L_(relint P)(m) = (−1)^(dim P) L_P(−m)` for `m ≥ 1`. -/
theorem exists_ehrhartPolynomial {P : Set (ι → ℝ)} (hP : IsLatticePolytope P)
    (hne : P.Nonempty) :
    ∃ p : ℚ[X], p.natDegree = polytopeDim P ∧ (∀ m : ℕ, p.eval (m : ℚ) = latticeCount P m) ∧
      ∀ m : ℕ, 1 ≤ m →
        (relintLatticeCount P m : ℚ) = (-1) ^ polytopeDim P * p.eval (-(m : ℚ)) := by
  sorry

/-- §5.4, EC1 Prop 4.6.13 for a full-dimensional lattice polytope: the leading coefficient of the
Ehrhart polynomial is the volume. -/
theorem leadingCoeff_ehrhartPolynomial_of_full {P : Set (ι → ℝ)} (hP : IsLatticePolytope P)
    (hdim : polytopeDim P = Fintype.card ι) {p : ℚ[X]}
    (hp : ∀ m : ℕ, p.eval (m : ℚ) = latticeCount P m) :
    (p.leadingCoeff : ℝ) = MeasureTheory.volume.real P := by
  sorry

end Ehrhart

/-! ## Layer 6: magic squares -/

/-- §6.1: `H_n(r)`, the number of `n × n` matrices over `ℕ` with all line sums `r`. -/
def magicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r}

/-- §6.1: `S_n(r)`, the number of symmetric ones. -/
def symmetricMagicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // A.transpose = A ∧ ∀ i, ∑ j, A i j = r}

/-- §6.1: the monoid `E_n` of magic squares of all line sums. -/
def magicSquares (n : ℕ) : AddSubmonoid (Matrix (Fin n) (Fin n) ℕ) where
  carrier := {A | ∃ r, (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r}
  zero_mem' := ⟨0, by simp, by simp⟩
  add_mem' := by
    rintro A B ⟨r, hr, hr'⟩ ⟨s, hs, hs'⟩
    exact ⟨r + s, fun i => by simp [Finset.sum_add_distrib, hr i, hs i],
      fun j => by simp [Finset.sum_add_distrib, hr' j, hs' j]⟩

/-- §6.1: the monoid `E^s_n` of symmetric magic squares. -/
def symmetricMagicSquares (n : ℕ) : AddSubmonoid (Matrix (Fin n) (Fin n) ℕ) where
  carrier := {A | A.transpose = A ∧ ∃ r, ∀ i, ∑ j, A i j = r}
  zero_mem' := ⟨by simp, 0, by simp⟩
  add_mem' := by
    rintro A B ⟨hA, r, hr⟩ ⟨hB, s, hs⟩
    exact ⟨by rw [Matrix.transpose_add, hA, hB], r + s,
      fun i => by simp [Finset.sum_add_distrib, hr i, hs i]⟩

/-- §6.2, EC1 Lemma 4.6.1: the completely fundamental magic squares are the permutation
matrices. -/
theorem completelyFundamental_magicSquares {n : ℕ} (hn : 1 ≤ n) :
    {β | IsCompletelyFundamental (magicSquares n : Set (Matrix (Fin n) (Fin n) ℕ)) β} =
      Set.range fun σ : Equiv.Perm (Fin n) => σ.permMatrix ℕ := by
  sorry

/-- §6.2, EC1 Prop 4.6.2: `H_n` is a polynomial of degree `(n − 1)²` vanishing at
`−1, …, −(n − 1)` with `H_n(−n − r) = (−1)^(n−1) H_n(r)`. -/
theorem exists_magicCount_polynomial {n : ℕ} (hn : 1 ≤ n) :
    ∃ p : ℚ[X], p.natDegree = (n - 1) ^ 2 ∧ (∀ r : ℕ, p.eval (r : ℚ) = magicCount n r) ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ n - 1 → p.eval (-(k : ℚ)) = 0) ∧
      ∀ r : ℚ, p.eval (-(n : ℚ) - r) = (-1) ^ (n - 1) * p.eval r := by
  sorry

/-- §6.2, EC1 Prop 4.6.4: `S_n(r) = P(r) + (−1)^r Q(r)` with `deg P = C(n, 2)`, and the extension
`S(t) = P(t) + (−1)^t Q(t)` vanishes at `−1, …, −(n − 1)` and satisfies
`S(−n − t) = (−1)^C(n,2) S(t)`. -/
theorem exists_symmetricMagicCount_eq {n : ℕ} (hn : 1 ≤ n) :
    ∃ P Q : ℚ[X], P.natDegree = n.choose 2 ∧
      (∀ r : ℕ, (symmetricMagicCount n r : ℚ) = P.eval (r : ℚ) + (-1) ^ r * Q.eval (r : ℚ)) ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ n - 1 →
        P.eval (-(k : ℚ)) + (-1 : ℚ) ^ (-(k : ℤ)) * Q.eval (-(k : ℚ)) = 0) ∧
      ∀ t : ℤ, P.eval ((-(n : ℤ) - t : ℤ) : ℚ) + (-1 : ℚ) ^ (-(n : ℤ) - t) *
          Q.eval ((-(n : ℤ) - t : ℤ) : ℚ) =
        (-1) ^ n.choose 2 * (P.eval (t : ℚ) + (-1 : ℚ) ^ t * Q.eval (t : ℚ)) := by
  sorry

end TauCetiRoadmap.LatticePointEnumeration
