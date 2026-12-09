module

public import Mathlib
public import TauCeti.Analysis.Complex.Wirtinger.Basic
public import TauCeti.Analysis.Fredholm.ClosedRange
public import TauCeti.Analysis.Fredholm.CompactPerturbation
public import TauCeti.Analysis.Fredholm.ContinuousFamily
public import TauCeti.Analysis.Holder.Normed
public import TauCeti.Analysis.Sobolev.Wkp.Basic
public import TauCeti.Topology.Algebra.Module.ContinuousLinearMap.Index
public import TauCeti.Topology.Algebra.Module.LinearPMap.Resolvent.Basic
public import TauCeti.Topology.Algebra.Module.LinearPMap.Resolvent.Compact

/-!
# General elliptic boundary problems: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions). `D_t = −i d/dt`. A problem with constant coefficients, frozen at
a boundary point, is described at a tangential frequency `ξ′` by polynomials in the normal dual
variable `τ`: `p = L°(ξ′ + nτ)` for a scalar operator and `q h = B°_h(ξ′ + nτ)` for the boundary
operators. `polyDerivOp p v` is `p(D_t)v`, and a bounded solution is a smooth global solution of
`p(D_t)v = 0` that is bounded on `[0, ∞)`. The tangential space is a real inner product space `E`,
of dimension `d − 1`, as in FunctionSpacesOnDomainsAndBoundaries. A scalar symbol in `d` variables
is an `MvPolynomial (Fin d) ℂ`, and `τ ↦ P(ξ + τζ)` is its `MvPolynomial.aeval` at `ξ + τζ`. The
plane is `ℂ`, with `∂_z̄` Tau Ceti's `TauCeti.conjWirtingerDeriv`.

Stated here: the Lopatinskii–Shapiro condition at one frequency for scalar operators
(`IsLopatinskiiShapiroAt`), the bounded solutions and their dimension, the count of roots, the
algebraic form and the invariance under invertible combinations of the boundary operators (§1.2);
the degree and the absence of real roots, and proper ellipticity in `d ≥ 3` and with real
coefficients, for scalar operators (§1.1); Bitsadze's
operator (§1.1's Checks and §1.3); the oblique derivative problem for the Laplacian and the
boundary pairs for the biharmonic operator (§1.3); the kernels of the oblique problem on the disc
for `β = e₁` and for `b = z^w`, `w ≥ 1` (§5.3's Checks); and parameter ellipticity
(`IsParameterEllipticOn`) with its consequence at `λ = 0` (§6.1), and the Dirichlet, oblique and
tangential problems (§6.1's Checks).

Partial forms. `isBoundedHalfLineSolution_iff`,
`exists_linearIndependent_isBoundedHalfLineSolution`, `IsLopatinskiiShapiroAt.upperRootCount_eq`,
`isLopatinskiiShapiroAt_iff_linearIndependent` and `isLopatinskiiShapiroAt_sum_C_mul_iff` state §1.2
for scalar operators at one frequency, the last one for a matrix of numbers;
`natDegree_aeval_add_mul_X`, `eval_aeval_add_mul_X_ne_zero`, `two_mul_upperRootCount_of_three_le`
and `two_mul_upperRootCount_of_im_coeff_eq_zero` state three bullets of §1.1 for scalar operators;
`forall_isLopatinskiiShapiroAt_oblique_iff` states §1.3's oblique example for `a = I`; the parameter
ellipticity statements state §6.1 for scalar problems with constant coefficients; and
`exists_eq_add_mul_im_of_laplacian_eq_zero` and `apply_eq_apply_zero_of_laplacian_eq_zero` state one
inclusion of §5.3's kernels for `w = 0` and `w ≥ 1`, for `C²` functions. Each README item says so.

Stated in the README only, each for the reason given:
- the systems of §1.1, the Douglis–Nirenberg form of §1.2, and the Legendre–Hadamard, Cauchy–Riemann
  and real Bitsadze examples of §1.3: they need matrices of symbols with weights, which this file
  does not define;
- §1.1's change of variables and §1.2's invariance under diffeomorphisms: they need symbols in `d`
  variables with variable coefficients;
- §1.2's uniformity: it needs families of frozen problems over `K × {|ξ′| = 1}`;
- Layer 2: it needs the partial Fourier transform of functions on `ℝ × E` and the Poisson kernels;
- Layers 3 and 4, with the singular integrals, the `C^{k,α}` domains, and the Hölder and `Lᵖ`
  estimates and regularity: they need Hölder and Sobolev spaces on domains with boundary operators;
- Layer 5, with the Fredholm property, its independence of the spaces and necessity, the index and
  its homotopy invariance, and §5.3's index `2 − 2w`, range for `w ≥ 1`, and surjectivity and
  kernel dimension `2 − 2w` for `w ≤ 0`: they need the realizations `𝒜_{l,p}` and `𝒜_{l,α}`
  between those spaces;
- the extra variable and the invariance of §6.1: they need symbols in `d + 1` variables;
- §6.2's estimate, solvability, index and sectoriality: they need the realizations with a parameter
  and the operator `A_B` on `Lᵖ(Ω)^N`;
- Layer 7: it needs real-analytic boundaries and charts;
- Layers 8 and 9: they are problems on domains in those spaces;
- Layer 10, including §10.2's scalar condition `a_1 + a_2 ≠ 0`: it needs a pair of operators on the
  two sides of an interface;
- Layer 11: it needs vector bundles over manifolds with boundary.

The `#check` lines at the end pin the Mathlib and Tau Ceti declarations of the README's supplier
contracts that exist at the pin.

Suggested home: `TauCeti/Analysis/PDE/EllipticBoundary/` for Layers 1–7,
`TauCeti/Analysis/PDE/EllipticBoundary/SecondOrder/` for Layer 8, and
`TauCeti/Analysis/PDE/EllipticBoundary/Applications/` for Layers 9–11.
-/

@[expose] public section

noncomputable section

open Polynomial Complex Set Metric Module
open scoped ComplexConjugate ContDiff Laplacian InnerProductSpace

namespace TauCetiRoadmap.GeneralEllipticBoundaryProblems

/-! ## Layer 1: ellipticity and the Lopatinskii–Shapiro condition -/

/-- `p(D_t)v` for `D_t = −i d/dt`: `Σ_k p_k (−i)^k v⁽ᵏ⁾` (§1.2). -/
def polyDerivOp (p : ℂ[X]) (v : ℝ → ℂ) (t : ℝ) : ℂ :=
  ∑ k ∈ Finset.range (p.natDegree + 1), p.coeff k * (-I) ^ k * iteratedDeriv k v t

/-- The number of roots of `p` in the upper half-plane, counted with multiplicity: `m⁺` of §1.1. -/
def upperRootCount (p : ℂ[X]) : ℕ :=
  Multiset.card (p.roots.filter fun z ↦ 0 < z.im)

/-- The monic factor `M⁺` of `p` whose roots are the roots of `p` in the upper half-plane (§1.2). -/
def plusFactor (p : ℂ[X]) : ℂ[X] :=
  ((p.roots.filter fun z ↦ 0 < z.im).map fun z ↦ X - C z).prod

/-- A bounded solution of `p(D_t)v = 0` on `[0, ∞)`: a smooth global solution bounded on
`[0, ∞)`, an element of `M⁺` (§1.2). -/
def IsBoundedHalfLineSolution (p : ℂ[X]) (v : ℝ → ℂ) : Prop :=
  ContDiff ℝ ∞ v ∧ (∀ t, polyDerivOp p v t = 0) ∧ ∃ M : ℝ, ∀ t ∈ Ici (0 : ℝ), ‖v t‖ ≤ M

/-- §1.2, **dimension**: for an elliptic `p` the bounded solutions are the solutions of
`M⁺(D_t)v = 0`, the exponential polynomials over the roots in the upper half-plane. -/
theorem isBoundedHalfLineSolution_iff {p : ℂ[X]} (hreal : ∀ τ : ℝ, p.eval (τ : ℂ) ≠ 0)
    {v : ℝ → ℂ} :
    IsBoundedHalfLineSolution p v ↔
      ContDiff ℝ ∞ v ∧ ∀ t, polyDerivOp (plusFactor p) v t = 0 := by
  sorry

/-- §1.2, **dimension**: for an elliptic `p` the bounded solutions form a space of dimension
`m⁺`. -/
theorem exists_linearIndependent_isBoundedHalfLineSolution {p : ℂ[X]}
    (hreal : ∀ τ : ℝ, p.eval (τ : ℂ) ≠ 0) :
    ∃ e : Fin (upperRootCount p) → ℝ → ℂ, LinearIndependent ℂ e ∧
      ∀ v, IsBoundedHalfLineSolution p v ↔ v ∈ Submodule.span ℂ (range e) := by
  sorry

/-- **The Lopatinskii–Shapiro condition at one tangential frequency** (§1.2): for every
`c : ι → ℂ` there is exactly one bounded solution `v` of `p(D_t)v = 0` with
`(q h)(D_t)v(0) = c h` for every `h`. -/
def IsLopatinskiiShapiroAt {ι : Type*} (p : ℂ[X]) (q : ι → ℂ[X]) : Prop :=
  ∀ c : ι → ℂ, ∃! v : ℝ → ℂ, IsBoundedHalfLineSolution p v ∧ ∀ h, polyDerivOp (q h) v 0 = c h

/-- §1.2: an elliptic `p` (no real roots, so `p ≠ 0`) satisfying the condition with `m` boundary
operators has exactly `m` roots in the upper half-plane. -/
theorem IsLopatinskiiShapiroAt.upperRootCount_eq {ι : Type*} [Fintype ι] {p : ℂ[X]}
    {q : ι → ℂ[X]} (hreal : ∀ τ : ℝ, p.eval (τ : ℂ) ≠ 0) (h : IsLopatinskiiShapiroAt p q) :
    upperRootCount p = Fintype.card ι := by
  sorry

/-- §1.2, **the algebraic form**: for an elliptic `p` with `m` roots in the upper half-plane and
`m` boundary operators, the condition holds exactly when the remainders of the `q h` modulo
`M⁺ = plusFactor p` are linearly independent. -/
theorem isLopatinskiiShapiroAt_iff_linearIndependent {ι : Type*} [Fintype ι] {p : ℂ[X]}
    {q : ι → ℂ[X]} (hreal : ∀ τ : ℝ, p.eval (τ : ℂ) ≠ 0)
    (hm : upperRootCount p = Fintype.card ι) :
    IsLopatinskiiShapiroAt p q ↔ LinearIndependent ℂ fun h ↦ q h %ₘ plusFactor p := by
  sorry

/-- §1.2, **invariance**: replacing the boundary operators by an invertible combination of them
does not change the condition. -/
theorem isLopatinskiiShapiroAt_sum_C_mul_iff {ι : Type*} [Fintype ι] [DecidableEq ι] {p : ℂ[X]}
    {q : ι → ℂ[X]} {G : Matrix ι ι ℂ} (hG : IsUnit G.det) :
    IsLopatinskiiShapiroAt p (fun h ↦ ∑ k, C (G h k) * q k) ↔ IsLopatinskiiShapiroAt p q := by
  sorry

/-! ## Proper ellipticity of scalar operators (§1.1) -/

/-- §1.1, **no real roots**, for a scalar symbol `P` homogeneous of degree `k`: if `P` is
elliptic, then `τ ↦ P(ξ + τζ)` has degree `k` for linearly independent `ξ, ζ`; its leading
coefficient is `P(ζ) ≠ 0`. -/
theorem natDegree_aeval_add_mul_X {d k : ℕ} {P : MvPolynomial (Fin d) ℂ} (hP : P.IsHomogeneous k)
    (hell : ∀ ξ : Fin d → ℝ, ξ ≠ 0 → MvPolynomial.eval (fun i ↦ (ξ i : ℂ)) P ≠ 0)
    {ξ ζ : Fin d → ℝ} (hξζ : LinearIndependent ℝ ![ξ, ζ]) :
    (MvPolynomial.aeval (fun i ↦ C (ξ i : ℂ) + C (ζ i : ℂ) * X) P).natDegree = k := by
  sorry

/-- §1.1, **no real roots**, for a scalar symbol: if `P` is elliptic, then `τ ↦ P(ξ + τζ)` has
no real root for linearly independent `ξ, ζ`, since `ξ + τζ ≠ 0`. -/
theorem eval_aeval_add_mul_X_ne_zero {d : ℕ} {P : MvPolynomial (Fin d) ℂ}
    (hell : ∀ ξ : Fin d → ℝ, ξ ≠ 0 → MvPolynomial.eval (fun i ↦ (ξ i : ℂ)) P ≠ 0)
    {ξ ζ : Fin d → ℝ} (hξζ : LinearIndependent ℝ ![ξ, ζ]) (τ : ℝ) :
    (MvPolynomial.aeval (fun i ↦ C (ξ i : ℂ) + C (ζ i : ℂ) * X) P).eval (τ : ℂ) ≠ 0 := by
  sorry

/-- §1.1, **dimension three and higher**, for a scalar symbol `P` homogeneous of degree `k`:
if `P` is elliptic and `d ≥ 3`, then `τ ↦ P(ξ + τζ)` has `k / 2` roots in the upper half-plane
for linearly independent `ξ, ζ`; in particular `k` is even. -/
theorem two_mul_upperRootCount_of_three_le {d k : ℕ} (hd : 3 ≤ d) {P : MvPolynomial (Fin d) ℂ}
    (hP : P.IsHomogeneous k)
    (hell : ∀ ξ : Fin d → ℝ, ξ ≠ 0 → MvPolynomial.eval (fun i ↦ (ξ i : ℂ)) P ≠ 0)
    {ξ ζ : Fin d → ℝ} (hξζ : LinearIndependent ℝ ![ξ, ζ]) :
    2 * upperRootCount (MvPolynomial.aeval (fun i ↦ C (ξ i : ℂ) + C (ζ i : ℂ) * X) P) = k := by
  sorry

/-- §1.1, **real coefficients**, for a scalar symbol `P` homogeneous of degree `k`: if `P` is
elliptic with real coefficients, then `τ ↦ P(ξ + τζ)` has `k / 2` roots in the upper half-plane
for linearly independent `ξ, ζ`, in every dimension; in particular `k` is even. -/
theorem two_mul_upperRootCount_of_im_coeff_eq_zero {d k : ℕ} {P : MvPolynomial (Fin d) ℂ}
    (hP : P.IsHomogeneous k) (hcoeff : ∀ γ, (P.coeff γ).im = 0)
    (hell : ∀ ξ : Fin d → ℝ, ξ ≠ 0 → MvPolynomial.eval (fun i ↦ (ξ i : ℂ)) P ≠ 0)
    {ξ ζ : Fin d → ℝ} (hξζ : LinearIndependent ℝ ![ξ, ζ]) :
    2 * upperRootCount (MvPolynomial.aeval (fun i ↦ C (ξ i : ℂ) + C (ζ i : ℂ) * X) P) = k := by
  sorry

/-! ## Bitsadze's operator (§1.1's Checks and §1.3) -/

/-- `L°` of Bitsadze's operator `∂_z̄² = −(D_x + iD_y)²/4` on `ℂ`, with `t = y` and tangential
frequency `ξ`, as a polynomial in `τ`: `(τ − iξ)²/4 = −(ξ + iτ)²/4` (§1.1's Checks). -/
def bitsadzeNormalSymbol (ξ : ℝ) : ℂ[X] :=
  C (1 / 4 : ℂ) * (X - C (I * ξ)) ^ 2

/-- §1.1's Checks: Bitsadze's operator is elliptic. -/
theorem eval_bitsadzeNormalSymbol_ne_zero {ξ τ : ℝ} (h : ξ ≠ 0 ∨ τ ≠ 0) :
    (bitsadzeNormalSymbol ξ).eval (τ : ℂ) ≠ 0 := by
  sorry

/-- §1.1's Checks: Bitsadze's operator is not properly elliptic: the double root `iξ` lies in the
upper half-plane for `ξ > 0` and in the lower one for `ξ < 0`, so `m⁺` is `2` or `0`, never `1`. -/
theorem upperRootCount_bitsadzeNormalSymbol (ξ : ℝ) :
    upperRootCount (bitsadzeNormalSymbol ξ) = if 0 < ξ then 2 else 0 := by
  sorry

/-- §1.3: the functions `(1 − |z|²)zⁿ` solve `∂_z̄²u = 0` and vanish on the unit circle. -/
theorem bitsadze_kernel (n : ℕ) :
    (∀ z : ℂ, TauCeti.conjWirtingerDeriv
        (fun w ↦ TauCeti.conjWirtingerDeriv (fun ζ : ℂ ↦ (1 - ζ * conj ζ) * ζ ^ n) w 1) z 1 = 0) ∧
      ∀ z ∈ sphere (0 : ℂ) 1, (1 - z * conj z) * z ^ n = 0 := by
  sorry

/-- §1.3: the functions `(1 − |z|²)zⁿ` are linearly independent on the closed disc, so the kernel
of Bitsadze's Dirichlet problem on the disc is infinite-dimensional. -/
theorem bitsadze_kernel_linearIndependent :
    LinearIndependent ℂ fun (n : ℕ) (ζ : closedBall (0 : ℂ) 1) ↦
      (1 - (ζ : ℂ) * conj (ζ : ℂ)) * (ζ : ℂ) ^ n := by
  sorry

/-! ## Oblique derivatives and the biharmonic operator (§1.3) -/

section Laplacian

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- `L°(ξ′ + nτ)` for `−Δ`: `τ² + |ξ′|²` (§1.3). -/
def laplaceNormalSymbol (ξ' : E) : ℂ[X] :=
  X ^ 2 + C ((‖ξ'‖ ^ 2 : ℝ) : ℂ)

/-- `B°(ξ′ + nτ)` for the oblique derivative `β · ∇ = iβ · D` with `β = β₀n + β′`, `β′ ∈ E`:
`i(β₀τ + ⟨β′, ξ′⟩)` (§1.3). -/
def obliqueSymbol (β₀ : ℝ) (β' ξ' : E) : ℂ[X] :=
  C I * (C (β₀ : ℂ) * X + C ((⟪β', ξ'⟫_ℝ : ℝ) : ℂ))

/-- §1.3: the oblique derivative problem for the Laplacian satisfies the condition at every
`ξ′ ≠ 0` exactly when `β` is not tangent, or `d = 2` and `β ≠ 0`. -/
theorem forall_isLopatinskiiShapiroAt_oblique_iff [FiniteDimensional ℝ E] [Nontrivial E]
    (β₀ : ℝ) (β' : E) :
    (∀ ξ' : E, ξ' ≠ 0 →
        IsLopatinskiiShapiroAt (laplaceNormalSymbol ξ') fun _ : Unit ↦ obliqueSymbol β₀ β' ξ') ↔
      β₀ ≠ 0 ∨ (finrank ℝ E = 1 ∧ β' ≠ 0) := by
  sorry

/-- §1.3: for `Δ²` at `ξ′ ≠ 0`, with `∂_ν = −∂_t` of symbol `−iτ` and `Δ` of symbol
`−(τ² + |ξ′|²)`: the Dirichlet pair `(u, ∂_ν u)` and the Navier pair `(u, Δu)` satisfy the
condition, and the pair `(Δu, ∂_ν Δu)` does not. -/
theorem isLopatinskiiShapiroAt_biharmonic {ξ' : E} (hξ' : ξ' ≠ 0) :
    IsLopatinskiiShapiroAt (laplaceNormalSymbol ξ' ^ 2) ![1, -(C I * X)] ∧
      IsLopatinskiiShapiroAt (laplaceNormalSymbol ξ' ^ 2) ![1, -laplaceNormalSymbol ξ'] ∧
      ¬ IsLopatinskiiShapiroAt (laplaceNormalSymbol ξ' ^ 2)
          ![-laplaceNormalSymbol ξ', C I * X * laplaceNormalSymbol ξ'] := by
  sorry

end Laplacian

/-! ## The oblique derivative problem on the disc (§5.3) -/

/-- §5.3's Checks, the case `w = 0`: a function harmonic on the unit disc, `C²` up to the circle,
with `∂_x u = 0` on the circle, is `a + c y`. -/
theorem exists_eq_add_mul_im_of_laplacian_eq_zero {u : ℂ → ℝ}
    (hu : ContDiffOn ℝ 2 u (closedBall (0 : ℂ) 1))
    (hΔ : ∀ z ∈ ball (0 : ℂ) 1, Δ u z = 0)
    (hb : ∀ z ∈ sphere (0 : ℂ) 1, fderivWithin ℝ u (closedBall (0 : ℂ) 1) z 1 = 0) :
    ∃ a c : ℝ, ∀ z ∈ closedBall (0 : ℂ) 1, u z = a + c * z.im := by
  sorry

/-- §5.3's Checks, the case `b = z^w` with `w ≥ 1`: a function harmonic on the unit disc, `C²` up
to the circle, with `β · ∇u = 0` on the circle for `β = z^w`, is constant. -/
theorem apply_eq_apply_zero_of_laplacian_eq_zero {w : ℕ} (hw : 1 ≤ w) {u : ℂ → ℝ}
    (hu : ContDiffOn ℝ 2 u (closedBall (0 : ℂ) 1))
    (hΔ : ∀ z ∈ ball (0 : ℂ) 1, Δ u z = 0)
    (hb : ∀ z ∈ sphere (0 : ℂ) 1, fderivWithin ℝ u (closedBall (0 : ℂ) 1) z (z ^ w) = 0) :
    ∀ z ∈ closedBall (0 : ℂ) 1, u z = u 0 := by
  sorry

/-! ## Layer 6: parameter ellipticity -/

section ParameterEllipticity

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Parameter ellipticity in `S`** (§6.1) of a scalar problem with constant coefficients given
by `P ξ′ = L°(ξ′ + nτ)` and `Q h ξ′ = B°_h(ξ′ + nτ)`: `L°(ξ) − z` has no zero for real `ξ` and
`z ∈ S` with `(ξ, z) ≠ 0`, and the Lopatinskii–Shapiro condition holds for `L° − z` at every
`(ξ′, z) ≠ 0` with `z ∈ S`. -/
def IsParameterEllipticOn {ι : Type*} (P : E → ℂ[X]) (Q : ι → E → ℂ[X]) (S : Set ℂ) : Prop :=
  (∀ ξ' : E, ∀ τ : ℝ, ∀ z ∈ S, (ξ' ≠ 0 ∨ τ ≠ 0 ∨ z ≠ 0) → (P ξ' - C z).eval (τ : ℂ) ≠ 0) ∧
    ∀ ξ' : E, ∀ z ∈ S, (ξ' ≠ 0 ∨ z ≠ 0) → IsLopatinskiiShapiroAt (P ξ' - C z) fun h ↦ Q h ξ'

/-- §6.1: parameter ellipticity in a set containing `0` gives the Lopatinskii–Shapiro condition
at every `ξ′ ≠ 0` (take `λ = 0`). -/
theorem IsParameterEllipticOn.isLopatinskiiShapiroAt {ι : Type*} {P : E → ℂ[X]}
    {Q : ι → E → ℂ[X]} {S : Set ℂ} (hP : IsParameterEllipticOn P Q S) (h0 : 0 ∈ S) {ξ' : E}
    (hξ' : ξ' ≠ 0) : IsLopatinskiiShapiroAt (P ξ') fun h ↦ Q h ξ' := by
  sorry

/-- §6.1's Checks: the Dirichlet problem for `−Δ` is parameter-elliptic in every `S` that misses
the positive reals. -/
theorem isParameterEllipticOn_dirichlet {S : Set ℂ} (hS : ∀ z ∈ S, ∀ r : ℝ, 0 < r → z ≠ r) :
    IsParameterEllipticOn laplaceNormalSymbol (fun (_ : Unit) (_ : E) ↦ (1 : ℂ[X])) S := by
  sorry

/-- §6.1's Checks: the oblique derivative problem with `β` not tangent (the Neumann and Robin
problems among them) is parameter-elliptic in every `S` that misses the positive reals. -/
theorem isParameterEllipticOn_oblique {β₀ : ℝ} (hβ₀ : β₀ ≠ 0) (β' : E) {S : Set ℂ}
    (hS : ∀ z ∈ S, ∀ r : ℝ, 0 < r → z ≠ r) :
    IsParameterEllipticOn laplaceNormalSymbol (fun _ : Unit ↦ obliqueSymbol β₀ β') S := by
  sorry

/-- §6.1's Checks: the tangential problem is parameter-elliptic in no `S` with a nonzero point, in
every dimension: at `ξ′ = 0` its symbol is `0`. -/
theorem not_isParameterEllipticOn_tangential (β' : E) {S : Set ℂ} (hS : ∃ z ∈ S, z ≠ 0) :
    ¬ IsParameterEllipticOn laplaceNormalSymbol (fun _ : Unit ↦ obliqueSymbol 0 β') S := by
  sorry

end ParameterEllipticity

/-! ## Supplier contracts at the pin -/

#check @ContinuousLinearMap.IsFredholm
#check @ContinuousLinearMap.index
#check @TauCeti.isFredholm_iff_finite_ker_coker
#check @ContinuousLinearMap.index_add_of_isCompactOperator
#check @Continuous.index_eq_of_preconnectedSpace
#check @LinearPMap.resolventSet
#check @LinearPMap.resolvent
#check @LinearPMap.HasCompactResolvent
#check @TauCeti.HolderSpace
#check @TauCeti.Wkp
#check @TauCeti.conjWirtingerDeriv
#check @Complex.isCoveringMap_exp
#check @MeasureTheory.Lp.fourierTransformₗᵢ
#check @HolderWith
#check @HolderOnWith
#check @AnalyticAt
#check @AnalyticOnNhd
#check @Polynomial.roots
#check @Polynomial.aeval
#check @Matrix.det
#check @iteratedDeriv
#check @InnerProductSpace.instLaplacian

end TauCetiRoadmap.GeneralEllipticBoundaryProblems
