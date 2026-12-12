module

public import Mathlib
public import TauCeti.Analysis.Calculus.CoordinateDeriv
public import TauCeti.Analysis.MvPolynomial.Hyperbolic.Garding
public import TauCeti.Analysis.PDE.SymmetricHyperbolic.Basic
public import TauCeti.Analysis.ODE.ExponentialIntegrators.EvolutionFamily
public import TauCeti.Analysis.Semigroups.Generator
public import TauCeti.Analysis.Pseudodifferential.BesselPotentialSpace
public import TauCeti.Analysis.Sobolev.BesselPotential.Inclusion
public import TauCeti.Geometry.RealAlgebraic.Semialgebraic.Basic

/-!
# Linear hyperbolic Cauchy problems: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions).
- Space is `CoordinateSpace n = EuclideanSpace ℝ (Fin n)` (Tau Ceti), and space-time is
  `ℝ × CoordinateSpace n` with `t` first. Layer 1 uses `Fin n → ℝ`, the carrier of Tau Ceti's
  complexification of real-analytic maps.
- `D = −i∂`. A constant-coefficient operator `P(D)` is given by `P : MvPolynomial (Fin d) ℂ`, and
  `constCoeffOp P u = Σ_α c_α (−i)^{|α|} ∂^α u`, with `∂^α` Tau Ceti's `coordinateDeriv`.
- `Hˢ` is Mathlib's `BesselPotentialSpace (CoordinateSpace n) V s 2` for a finite-dimensional
  complex inner product space `V`, and Tau Ceti's `BesselPotentialSpace.inclusion` maps `Hˢ` to
  `Hʳ` for `r ≤ s`. A first-order operator with coefficients in `V →L[ℂ] V` is the quantization
  `quantizeUniformBesselPotentialSpace` of a uniform symbol of order `1` whose coefficient is fixed
  by a hypothesis (`SymmetrizableSystem.IsSymbol`). The symbol of `∂ⱼ` is `iξⱼ`.
- `HasBoundedDerivatives f`: `f` is smooth and each of its derivatives is bounded (`C_b^∞`).

Stated here: the Cauchy–Kovalevskaya theorem and uniqueness (§1.3); Kovalevskaya's example (§1.5);
Holmgren's theorem for `C^m` solutions (§2.2); hyperbolic polynomials, Gårding's lower bound and
the principal part as a hyperbolic polynomial of the library (§3.1); forward solutions (§3.3);
Seidenberg's growth lemma (§4.1); hyperbolicity from a logarithmic bound on the roots (§4.2);
Kreiss' symmetrizer theorem (§5.1); the Cauchy problem for symmetrizable systems in `Hˢ` and its
energy estimate (§§6.2, 6.4); Gårding's inequality for matrix symbols (§8.1); the
Colombini–De Giorgi–Spagnolo growth bounds (§11.2) and the Colombini–Spagnolo coefficient
(§11.3); Kato's evolution family (§12.2) and Duhamel's formula (§12.3).

Partial forms. These declarations state part of their section; the rest of the section is stated
in the README only.
- §3.1: `IsHyperbolicWrt.norm_eval_ge` and `IsHyperbolicWrt.exists_isHyperbolic` are the first two
  statements; the cone and strict hyperbolicity.
- §3.3: `IsHyperbolicWrt.existsUnique_forward` is the first statement, without the formula
  `u = E ∗ f`; the weighted estimate and the Cauchy problem with data on `t = 0`.
- §4.1: `seidenberg_growth` is the first statement; the graph of a supremum over semialgebraic
  fibres.
- §4.2: `isHyperbolicWrt_of_log_bound` is the first statement, the step that uses Seidenberg's
  lemma; Gårding's theorem in both directions.
- §5.1: `uniformBound_iff_exists_symmetrizer` is (a) ⟺ (c) at `t = 1`, which gives every `t` by
  homogeneity, without the homogeneity of `H`; (b), (d) and the bound `K^{−2} ≤ H ≤ K²`.
- §6.2 and §6.4: `energy_estimate` and `exists_solution_besselPotentialSpace` take data and sources
  continuous in time; the backward estimate, integrable sources, the regularity in
  `C^k([0, T], H^{s−k})` and smoothness.
- §8.1: `garding_inequality` is the case `m = 0`, `δ = c/2`.
- §11.2: `cdgs_degenerate` and `cdgs_strict` are the growth bounds in one space dimension; Gevrey
  well-posedness and the coefficients `a^{jk}(t)` in several dimensions.
- §11.3: `colombini_spagnolo` is the coefficient; the failure of `C^∞` well-posedness it implies.
- §12.2: `kato_evolutionFamily` is the existence part, with the growth bound on `[0, T]` and the
  derivatives; uniqueness, the invariance of `Y` under Kato's isomorphism condition, and the
  regularity of mild solutions.

Stated in the README only, each for the reason given:
- §§1.1–1.2, §1.4, §2.1 and §§2.3–2.4: scales of Banach spaces of holomorphic functions,
  noncharacteristic hypersurfaces, the action of operators on Mathlib's `Distribution` by
  transposition, and families of hypersurfaces are not defined here;
- §3.2, §3.4, §§4.3–4.4 and Layers 7, 9, 10 and 13: fundamental solutions as distributions,
  well-posedness in the sense of Hadamard, supports of solutions, asymptotic solutions and
  operators with variable coefficients of order `m` are not defined here;
- §5.2: its matrix statements are not prototyped here; §§5.3–5.4 need `Lᵖ` and `BV` well-posedness
  of systems, stated through Fourier multipliers;
- §6.1 and §6.3: Friedrichs mollifiers on `Hˢ` and weak solutions are not defined here; §6.5 needs
  the support of an element of `Hˢ`;
- §§8.2–8.3: symbolic symmetrizers and pseudodifferential systems are not prototyped here;
- §11.1: Gevrey classes are not defined here;
- §12.1 and §12.4: stable families as a predicate and time-dependent norms are not defined here.

Suggested home: `TauCeti/Analysis/PDE/LinearHyperbolic/`, with Layer 4's §4.1 in
`TauCeti/Geometry/RealAlgebraic/Semialgebraic/` and Layer 12 in `TauCeti/Analysis/Semigroups/`.

The `#check` lines at the end name the Tau Ceti declarations of the README's contracts that this
file's imports provide; the Mathlib ones are all in `import Mathlib`.
-/

@[expose] public section

noncomputable section

open MeasureTheory Set Metric Filter Function TauCeti
open scoped ContDiff Topology InnerProductSpace ENNReal NNReal

namespace TauCetiRoadmap.LinearHyperbolicCauchyProblems

/-! ### Conventions -/

/-- `f` is smooth and each of its derivatives is bounded (`C_b^∞`). -/
def HasBoundedDerivatives {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f : E → F) : Prop :=
  ContDiff ℝ ∞ f ∧ ∀ k : ℕ, ∃ C : ℝ, ∀ p, ‖iteratedFDeriv ℝ k f p‖ ≤ C

/-! ### Layer 1: the Cauchy–Kovalevskaya theorem -/

section Layer1

variable {n N : ℕ}

/-- **§1.3, the Cauchy–Kovalevskaya theorem.** The quasilinear system
`∂ₜu = Σⱼ Aʲ(t, x, u) ∂ⱼu + b(t, x, u)`, `u(0, ·) = u₀`, with `Aʲ`, `b` and `u₀` real-analytic
near the base point, has a real-analytic solution on a ball around `(0, x₀)`. -/
theorem cauchyKovalevskaya
    (A : Fin n → ℝ × (Fin n → ℝ) × (Fin N → ℝ) → (Fin N → ℝ) →L[ℝ] (Fin N → ℝ))
    (b : ℝ × (Fin n → ℝ) × (Fin N → ℝ) → Fin N → ℝ) (u₀ : (Fin n → ℝ) → Fin N → ℝ)
    (x₀ : Fin n → ℝ) (hA : ∀ j, AnalyticAt ℝ (A j) (0, x₀, u₀ x₀))
    (hb : AnalyticAt ℝ b (0, x₀, u₀ x₀)) (hu₀ : AnalyticAt ℝ u₀ x₀) :
    ∃ ε > 0, ∃ u : ℝ × (Fin n → ℝ) → Fin N → ℝ, AnalyticOnNhd ℝ u (ball (0, x₀) ε) ∧
      (∀ x ∈ ball x₀ ε, u (0, x) = u₀ x) ∧
      ∀ p ∈ ball ((0 : ℝ), x₀) ε, fderiv ℝ u p (1, 0) =
        ∑ j, A j (p.1, p.2, u p) (fderiv ℝ u p (0, Pi.single j 1)) + b (p.1, p.2, u p) := by
  sorry

/-- **§1.3, uniqueness.** Two real-analytic solutions of the system of `cauchyKovalevskaya` on a
ball around `(0, x₀)` with the same initial values agree on the ball. -/
theorem cauchyKovalevskaya_unique
    (A : Fin n → ℝ × (Fin n → ℝ) × (Fin N → ℝ) → (Fin N → ℝ) →L[ℝ] (Fin N → ℝ))
    (b : ℝ × (Fin n → ℝ) × (Fin N → ℝ) → Fin N → ℝ) (u₀ : (Fin n → ℝ) → Fin N → ℝ)
    (x₀ : Fin n → ℝ) (hA : ∀ j, AnalyticAt ℝ (A j) (0, x₀, u₀ x₀))
    (hb : AnalyticAt ℝ b (0, x₀, u₀ x₀)) (hu₀ : AnalyticAt ℝ u₀ x₀) {ε : ℝ}
    {u v : ℝ × (Fin n → ℝ) → Fin N → ℝ}
    (hu : AnalyticOnNhd ℝ u (ball (0, x₀) ε)) (hv : AnalyticOnNhd ℝ v (ball (0, x₀) ε))
    (hu₀' : ∀ x ∈ ball x₀ ε, u (0, x) = u₀ x) (hv₀' : ∀ x ∈ ball x₀ ε, v (0, x) = u₀ x)
    (hueq : ∀ p ∈ ball ((0 : ℝ), x₀) ε, fderiv ℝ u p (1, 0) =
      ∑ j, A j (p.1, p.2, u p) (fderiv ℝ u p (0, Pi.single j 1)) + b (p.1, p.2, u p))
    (hveq : ∀ p ∈ ball ((0 : ℝ), x₀) ε, fderiv ℝ v p (1, 0) =
      ∑ j, A j (p.1, p.2, v p) (fderiv ℝ v p (0, Pi.single j 1)) + b (p.1, p.2, v p)) :
    EqOn u v (ball (0, x₀) ε) := by
  sorry

/-- **§1.5, Kovalevskaya's example.** The heat equation `∂ₜu = ∂ₓ²u` with `u(0, x) = 1/(1 − x)`
has no solution that is real-analytic at the origin. -/
theorem not_exists_analyticAt_heat :
    ¬ ∃ u : ℝ × ℝ → ℝ, AnalyticAt ℝ u (0, 0) ∧ (∀ᶠ x in 𝓝 (0 : ℝ), u (0, x) = 1 / (1 - x)) ∧
      ∀ᶠ p in 𝓝 ((0 : ℝ), (0 : ℝ)),
        fderiv ℝ u p (1, 0) = iteratedFDeriv ℝ 2 u p ![(0, 1), (0, 1)] := by
  sorry

end Layer1

/-! ### Layer 2: Holmgren's theorem -/

section Layer2

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The `k`-linear map `(v₁, …, v_k) ↦ ξ(v₁) ⋯ ξ(v_k)`. A coefficient of order `k` evaluated on
it is the term of order `k` of the symbol at `ξ`. -/
def symbolPower (ξ : E →L[ℝ] ℝ) (k : ℕ) : ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) ℝ :=
  (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin k) ℝ).compContinuousLinearMap fun _ ↦ ξ

/-- **§2.2, Holmgren's theorem.** Let `Pu = Σ_{k ≤ m} a_k(D^k u)` have real-analytic coefficients
on `Ω`, and let the level set `{φ = 0}` of a `C¹` function be noncharacteristic at `x₀`. A `C^m`
solution of `Pu = 0` on `Ω` that vanishes where `φ < 0` vanishes near `x₀`. -/
theorem holmgren {m : ℕ}
    (a : ∀ k : Fin (m + 1), E → ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) ℝ →L[ℝ] ℝ)
    {Ω : Set E} (hΩ : IsOpen Ω) (ha : ∀ k, AnalyticOnNhd ℝ (a k) Ω) {φ : E → ℝ}
    (hφ : ContDiff ℝ 1 φ) {x₀ : E} (hx₀ : x₀ ∈ Ω) (hφx₀ : φ x₀ = 0)
    (hnc : a (Fin.last m) x₀ (symbolPower (fderiv ℝ φ x₀) m) ≠ 0) {u : E → ℝ}
    (hu : ContDiffOn ℝ m u Ω) (hPu : ∀ x ∈ Ω, ∑ k, a k x (iteratedFDeriv ℝ k u x) = 0)
    (hzero : ∀ x ∈ Ω, φ x < 0 → u x = 0) :
    ∀ᶠ x in 𝓝 x₀, u x = 0 := by
  sorry

end Layer2

/-! ### Layer 3: constant coefficients -/

section Layer3

variable {ι : Type*}

/-- The principal part `P_m` of `P`, its homogeneous component of top degree. -/
def principalPart (P : MvPolynomial ι ℂ) : MvPolynomial ι ℂ :=
  MvPolynomial.homogeneousComponent P.totalDegree P

/-- **§3.1, hyperbolic polynomials.** `P(D)`, with `D = −i∂`, is hyperbolic with respect to `θ`:
`P_m(θ) ≠ 0`, and `P(ξ + iτθ) ≠ 0` for real `ξ` and `τ < −τ₀`. -/
def IsHyperbolicWrt (P : MvPolynomial ι ℂ) (θ : ι → ℝ) : Prop :=
  MvPolynomial.eval (fun i ↦ (θ i : ℂ)) (principalPart P) ≠ 0 ∧
    ∃ τ₀ : ℝ, ∀ ξ : ι → ℝ, ∀ τ : ℝ, τ < -τ₀ →
      MvPolynomial.eval (fun i ↦ (ξ i : ℂ) + Complex.I * τ * θ i) P ≠ 0

/-- **§3.1, Gårding's lower bound.** If `P` is hyperbolic with respect to `θ` and
`P(ξ + iτθ) ≠ 0` for all real `ξ` and `τ < −τ₀`, then `|P(ξ + iτθ)| ≥ |P_m(θ)|(−τ − τ₀)^m` for
the same `τ₀`. -/
theorem IsHyperbolicWrt.norm_eval_ge [Fintype ι] {P : MvPolynomial ι ℂ} {θ : ι → ℝ}
    (hP : IsHyperbolicWrt P θ) {τ₀ : ℝ}
    (hτ₀ : ∀ ξ : ι → ℝ, ∀ τ : ℝ, τ < -τ₀ →
      MvPolynomial.eval (fun i ↦ (ξ i : ℂ) + Complex.I * τ * θ i) P ≠ 0)
    (ξ : ι → ℝ) {τ : ℝ} (hτ : τ < -τ₀) :
    ‖MvPolynomial.eval (fun i ↦ (θ i : ℂ)) (principalPart P)‖ * (-τ - τ₀) ^ P.totalDegree ≤
      ‖MvPolynomial.eval (fun i ↦ (ξ i : ℂ) + Complex.I * τ * θ i) P‖ := by
  sorry

/-- **§3.1, the principal part.** If `P` is hyperbolic with respect to `θ`, then `P_m` is
`P_m(θ)` times a real hyperbolic polynomial of degree `m` in the direction `θ`, in the sense of
Tau Ceti's `MvPolynomial.IsHyperbolic`. -/
theorem IsHyperbolicWrt.exists_isHyperbolic [Fintype ι] {P : MvPolynomial ι ℂ} {θ : ι → ℝ}
    (hP : IsHyperbolicWrt P θ) :
    ∃ p : MvPolynomial ι ℝ, p.IsHyperbolic P.totalDegree θ ∧
      principalPart P = MvPolynomial.eval (fun i ↦ (θ i : ℂ)) (principalPart P) •
        MvPolynomial.map (algebraMap ℝ ℂ) p := by
  sorry

/-- The constant-coefficient operator `P(D)u = Σ_α c_α (−i)^{|α|} ∂^α u`, `D = −i∂`. -/
def constCoeffOp {d : ℕ} (P : MvPolynomial (Fin d) ℂ) (u : CoordinateSpace d → ℂ) :
    CoordinateSpace d → ℂ :=
  fun x ↦ ∑ α ∈ P.support,
    P.coeff α * (-Complex.I) ^ α.degree * coordinateDeriv α.toMultiset.toList u x

/-- **§3.3, forward solutions.** If `P` is hyperbolic with respect to `θ`, then for every smooth
`f` supported in the half-space `⟨x, θ⟩ ≥ 0` the equation `P(D)u = f` has exactly one smooth
solution supported in that half-space. -/
theorem IsHyperbolicWrt.existsUnique_forward {d : ℕ} {P : MvPolynomial (Fin d) ℂ}
    {θ : Fin d → ℝ} (hP : IsHyperbolicWrt P θ) {f : CoordinateSpace d → ℂ}
    (hf : ContDiff ℝ ∞ f) (hfs : ∀ x, f x ≠ 0 → 0 ≤ ∑ i, x i * θ i) :
    ∃! u : CoordinateSpace d → ℂ, ContDiff ℝ ∞ u ∧ (∀ x, u x ≠ 0 → 0 ≤ ∑ i, x i * θ i) ∧
      constCoeffOp P u = f := by
  sorry

end Layer3

/-! ### Layer 4: necessary conditions -/

section Layer4

/-- **§4.1, Seidenberg's growth lemma.** A semialgebraic function on a half-line is eventually
`0` or asymptotic to `A t^q` with `A ≠ 0` and `q` rational. -/
theorem seidenberg_growth {f : ℝ → ℝ} {a : ℝ}
    (hf : IsSemialgebraic {p : Fin 2 → ℝ | a < p 0 ∧ p 1 = f (p 0)}) :
    (∀ᶠ t in atTop, f t = 0) ∨
      ∃ A : ℝ, A ≠ 0 ∧ ∃ q : ℚ, Tendsto (fun t ↦ f t / (A * t ^ (q : ℝ))) atTop (𝓝 1) := by
  sorry

/-- **§4.2, hyperbolicity from a logarithmic bound.** If `P_m(θ) ≠ 0` and every root
`P(ξ + iτθ) = 0` with real `ξ` has `−τ ≤ C log(2 + ‖ξ‖) + C`, then `P` is hyperbolic with respect
to `θ`. -/
theorem isHyperbolicWrt_of_log_bound {ι : Type*} [Fintype ι] {P : MvPolynomial ι ℂ}
    {θ : ι → ℝ} (hθ : MvPolynomial.eval (fun i ↦ (θ i : ℂ)) (principalPart P) ≠ 0)
    (hlog : ∃ C : ℝ, ∀ ξ : ι → ℝ, ∀ τ : ℝ,
      MvPolynomial.eval (fun i ↦ (ξ i : ℂ) + Complex.I * τ * θ i) P = 0 →
        -τ ≤ C * Real.log (2 + ‖ξ‖) + C) :
    IsHyperbolicWrt P θ := by
  sorry

end Layer4

/-! ### Layer 5: constant-coefficient systems -/

section Layer5

variable {n N : ℕ}

/-- **§5.1, Kreiss' symmetrizer theorem.** The propagators `exp(iA(ξ))`, `A(ξ) = Σⱼ ξⱼAʲ`, of
`∂ₜu = Σⱼ Aʲ∂ⱼu` are bounded uniformly in `ξ` exactly when there is a uniformly bounded and
uniformly positive Hermitian `H(ξ)` with `H(ξ)A(ξ)` Hermitian. -/
theorem uniformBound_iff_exists_symmetrizer
    (A : Fin n → EuclideanSpace ℂ (Fin N) →L[ℂ] EuclideanSpace ℂ (Fin N)) :
    (∃ K : ℝ, ∀ ξ : Fin n → ℝ,
      ‖NormedSpace.exp (Complex.I • ∑ j, (ξ j : ℂ) • A j)‖ ≤ K) ↔
      ∃ c > (0 : ℝ), ∃ C : ℝ,
        ∃ H : (Fin n → ℝ) → EuclideanSpace ℂ (Fin N) →L[ℂ] EuclideanSpace ℂ (Fin N),
          ∀ ξ, IsSelfAdjoint (H ξ) ∧ ‖H ξ‖ ≤ C ∧
            (∀ v, c * ‖v‖ ^ 2 ≤ RCLike.re ⟪H ξ v, v⟫_ℂ) ∧
            IsSelfAdjoint (H ξ * ∑ j, (ξ j : ℂ) • A j) := by
  sorry

end Layer5

/-! ### Layer 6: symmetrizable systems in `Hˢ` -/

section Layer6

variable {n : ℕ} {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
  [FiniteDimensional ℂ V]

/-- A first-order system `∂ₜu + Σⱼ Aʲ ∂ⱼu + Bu = f` with a candidate symmetrizer `S`. -/
structure SymmetrizableSystem (n : ℕ) (V : Type*) [NormedAddCommGroup V]
    [InnerProductSpace ℂ V] where
  /-- The coefficients of the derivatives `∂ⱼ`. -/
  A : Fin n → ℝ → CoordinateSpace n → V →L[ℂ] V
  /-- The coefficient of order zero. -/
  B : ℝ → CoordinateSpace n → V →L[ℂ] V
  /-- The symmetrizer. -/
  S : ℝ → CoordinateSpace n → V →L[ℂ] V

namespace SymmetrizableSystem

/-- §6, Conventions: the coefficients and the symmetrizer are `C_b^∞` in `(t, x)`, `S` is
Hermitian with `S ≥ c`, and every `S Aʲ` is Hermitian. -/
def IsSymmetrizable (L : SymmetrizableSystem n V) (c : ℝ) : Prop :=
  0 < c ∧ (∀ j, HasBoundedDerivatives (uncurry (L.A j))) ∧ HasBoundedDerivatives (uncurry L.B) ∧
    HasBoundedDerivatives (uncurry L.S) ∧
    ∀ t x, IsSelfAdjoint (L.S t x) ∧ (∀ j, IsSelfAdjoint (L.S t x * L.A j t x)) ∧
      ∀ v, c * ‖v‖ ^ 2 ≤ RCLike.re ⟪L.S t x v, v⟫_ℂ

/-- The uniform symbols `a t` of order `1` are those of `−(Σⱼ Aʲ ∂ⱼ + B)`: their coefficient at
`(x, ξ)` is `−(Σⱼ iξⱼ Aʲ(t, x) + B(t, x))`. -/
def IsSymbol (L : SymmetrizableSystem n V) (a : ℝ → Symbol n V V 1) : Prop :=
  ∀ t, (a t).IsUniform ∧ ∀ x ξ : CoordinateSpace n,
    (a t).coefficient (x, ξ) = -(∑ j, ((ξ j : ℂ) * Complex.I) • L.A j t x + L.B t x)

/-- `u` solves `∂ₜu = −(Σⱼ Aʲ∂ⱼ + B)u + f` on `[0, T]` in `Hˢ⁻¹`, with `u` continuous into
`Hˢ`. -/
def IsSolution (L : SymmetrizableSystem n V) {a : ℝ → Symbol n V V 1} (ha : L.IsSymbol a)
    (s T : ℝ) (u f : ℝ → BesselPotentialSpace (CoordinateSpace n) V s 2) : Prop :=
  ContinuousOn u (Icc 0 T) ∧ ∀ t ∈ Icc 0 T,
    HasDerivWithinAt (fun r ↦ BesselPotentialSpace.inclusion (sub_le_self s zero_le_one) (u r))
      ((a t).quantizeUniformBesselPotentialSpace (ha t).1 s 2 (u t) +
        BesselPotentialSpace.inclusion (sub_le_self s zero_le_one) (f t)) (Icc 0 T) t

/-- **§6.2, the `Hˢ` energy estimate.** -/
theorem energy_estimate {L : SymmetrizableSystem n V} {c : ℝ} (hL : L.IsSymmetrizable c)
    {a : ℝ → Symbol n V V 1} (ha : L.IsSymbol a) (s T : ℝ) :
    ∃ C : ℝ, ∀ u f : ℝ → BesselPotentialSpace (CoordinateSpace n) V s 2,
      ContinuousOn f (Icc 0 T) → L.IsSolution ha s T u f →
        ∀ t ∈ Icc 0 T, ‖u t‖ ≤ C * (‖u 0‖ + ∫ r in (0 : ℝ)..t, ‖f r‖) := by
  sorry

/-- **§6.4, the Cauchy problem in `Hˢ`.** For every real `s`, data in `Hˢ` and a source
continuous into `Hˢ`, there is a solution continuous into `Hˢ`; by `energy_estimate` it is
unique and depends continuously on the data. -/
theorem exists_solution_besselPotentialSpace {L : SymmetrizableSystem n V} {c : ℝ}
    (hL : L.IsSymmetrizable c) {a : ℝ → Symbol n V V 1} (ha : L.IsSymbol a) (s T : ℝ)
    (u₀ : BesselPotentialSpace (CoordinateSpace n) V s 2)
    (f : ℝ → BesselPotentialSpace (CoordinateSpace n) V s 2) (hf : ContinuousOn f (Icc 0 T)) :
    ∃ u : ℝ → BesselPotentialSpace (CoordinateSpace n) V s 2, u 0 = u₀ ∧
      L.IsSolution ha s T u f := by
  sorry

end SymmetrizableSystem

end Layer6

/-! ### Layer 8: Gårding's inequality -/

section Layer8

variable {n : ℕ} {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
  [FiniteDimensional ℂ V]

/-- **§8.1, Gårding's inequality for matrix symbols.** If the Hermitian part of a uniform symbol
`a` of order `0` is at least `c > 0`, then `Re⟨Op(a)u, u⟩ ≥ (c/2)‖u‖² − C‖u‖²_{H^{−1/2}}`. -/
theorem garding_inequality {a : Symbol n V V 0} (ha : a.IsUniform) {c : ℝ} (hc : 0 < c)
    (hpos : ∀ x ξ : CoordinateSpace n, ∀ v : V,
      c * ‖v‖ ^ 2 ≤ RCLike.re ⟪a.coefficient (x, ξ) v, v⟫_ℂ) :
    ∃ C : ℝ, ∀ u : BesselPotentialSpace (CoordinateSpace n) V 0 2,
      c / 2 * ‖u‖ ^ 2 -
          C * ‖BesselPotentialSpace.inclusion (by norm_num : (-1 / 2 : ℝ) ≤ 0) u‖ ^ 2 ≤
        RCLike.re ⟪BesselPotentialSpace.inclusion (sub_zero (0 : ℝ)).ge
          (a.quantizeUniformBesselPotentialSpace ha 0 2 u), u⟫_ℂ := by
  sorry

end Layer8

/-! ### Layer 11: weakly hyperbolic equations -/

section Layer11

/-- **§11.2, Colombini–De Giorgi–Spagnolo, degenerate case.** For `a ≥ 0` Hölder of order
`α ∈ (0, 1]` on `[0, T]`, the solutions of `v″ + a(t)ξ²v = 0` grow at most like
`exp(C|ξ|^{1/(1+α/2)})`. -/
theorem cdgs_degenerate {a : ℝ → ℝ} {T α K : ℝ} (hα : 0 < α) (hα1 : α ≤ 1)
    (ha0 : ∀ t ∈ Icc 0 T, 0 ≤ a t)
    (hHolder : ∀ t ∈ Icc 0 T, ∀ r ∈ Icc 0 T, |a t - a r| ≤ K * |t - r| ^ α) :
    ∃ C : ℝ, ∀ ξ : ℝ, ∀ v w : ℝ → ℂ,
      (∀ t ∈ Icc 0 T, HasDerivWithinAt v (w t) (Icc 0 T) t ∧
        HasDerivWithinAt w (-((a t * ξ ^ 2 : ℝ) : ℂ) * v t) (Icc 0 T) t) →
      ∀ t ∈ Icc 0 T, ‖v t‖ + ‖w t‖ ≤
        C * (1 + |ξ|) * Real.exp (C * |ξ| ^ (1 / (1 + α / 2))) * (‖v 0‖ + ‖w 0‖) := by
  sorry

/-- **§11.2, Colombini–De Giorgi–Spagnolo, strictly hyperbolic case.** For `a ≥ λ > 0` Hölder of
order `α ∈ (0, 1)`, the growth is at most `exp(C|ξ|^{1−α})`. -/
theorem cdgs_strict {a : ℝ → ℝ} {T α K lam : ℝ} (hα : 0 < α) (hα1 : α < 1) (hlam : 0 < lam)
    (ha0 : ∀ t ∈ Icc 0 T, lam ≤ a t)
    (hHolder : ∀ t ∈ Icc 0 T, ∀ r ∈ Icc 0 T, |a t - a r| ≤ K * |t - r| ^ α) :
    ∃ C : ℝ, ∀ ξ : ℝ, ∀ v w : ℝ → ℂ,
      (∀ t ∈ Icc 0 T, HasDerivWithinAt v (w t) (Icc 0 T) t ∧
        HasDerivWithinAt w (-((a t * ξ ^ 2 : ℝ) : ℂ) * v t) (Icc 0 T) t) →
      ∀ t ∈ Icc 0 T, ‖v t‖ + ‖w t‖ ≤
        C * (1 + |ξ|) * Real.exp (C * |ξ| ^ (1 - α)) * (‖v 0‖ + ‖w 0‖) := by
  sorry

/-- **§11.3, Colombini–Spagnolo.** There is a smooth `a ≥ 0` for which the solutions of
`v″ + a(t)ξ²v = 0` on `[0, 1]` admit no polynomial bound in `ξ`: the Cauchy problem for
`∂ₜ²u − a(t)∂ₓ²u = 0` is not well-posed in `C^∞`. -/
theorem colombini_spagnolo :
    ∃ a : ℝ → ℝ, ContDiff ℝ ∞ a ∧ (∀ t, 0 ≤ a t) ∧
      ∀ N : ℕ, ∀ C : ℝ, ∃ ξ : ℝ, 1 ≤ ξ ∧ ∃ v w : ℝ → ℂ,
        (∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt v (w t) (Icc 0 1) t ∧
          HasDerivWithinAt w (-((a t * ξ ^ 2 : ℝ) : ℂ) * v t) (Icc 0 1) t) ∧
        C * ξ ^ N * (‖v 0‖ + ‖w 0‖) < ‖v 1‖ + ‖w 1‖ := by
  sorry

end Layer11

/-! ### Layer 12: evolution families -/

section Layer12

open TauCeti.Semigroups TauCeti.ExponentialIntegrators

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- **§12.2, Kato's theorem.** Let the generators `A(t)` of the semigroups `S t`, `t ∈ [0, T]`,
form a stable family on `X`. Let `Y` embed densely and continuously in `X`, let each `S t` restrict
to a semigroup `SY t` on `Y` with the restrictions stable, and let `Y ⊆ D(A(t))` with `t ↦ A(t)`
continuous into the bounded maps `Y → X`. Then there is an evolution family `U` with
`‖U(t, s)‖ ≤ M e^{ω(t − s)}` on `[0, T]` such that, for `y ∈ Y`, `t ↦ U(t, s)y` has right
derivative `A(s)y` at `t = s` and `∂ₛU(t, s)y = −U(t, s)A(s)y`. Outside `[0, T]` the times are
clamped to `[0, T]`, which is why the rate on all of `ℝ` is `max ω 0`. -/
theorem kato_evolutionFamily {Y : Type*} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    [CompleteSpace Y] (ι : Y →L[ℝ] X) (hι : Injective ι) (hιd : DenseRange ι) {T M w MY wY : ℝ}
    (S : ℝ → StronglyContinuousSemigroup X) (SY : ℝ → StronglyContinuousSemigroup Y)
    (hstab : ∀ (k : ℕ) (t : Fin k → ℝ) (σ : Fin k → ℝ≥0), Antitone t → (∀ j, t j ∈ Icc 0 T) →
      ‖(List.ofFn fun j ↦ S (t j) (σ j)).prod‖ ≤ M * Real.exp (w * ∑ j, (σ j : ℝ)))
    (hstabY : ∀ (k : ℕ) (t : Fin k → ℝ) (σ : Fin k → ℝ≥0), Antitone t → (∀ j, t j ∈ Icc 0 T) →
      ‖(List.ofFn fun j ↦ SY (t j) (σ j)).prod‖ ≤ MY * Real.exp (wY * ∑ j, (σ j : ℝ)))
    (hadm : ∀ t r, ι.comp (SY t r) = (S t r).comp ι) (AY : ℝ → Y →L[ℝ] X)
    (hAY : ∀ t ∈ Icc 0 T, ∀ y, ∃ h : ι y ∈ (S t).generator.domain,
      (S t).generator ⟨ι y, h⟩ = AY t y)
    (hAYc : ContinuousOn AY (Icc 0 T)) :
    ∃ U : ℝ → ℝ → X →L[ℝ] X, IsEvolutionFamily U ∧ HasGrowthBound U M (max w 0) ∧
      (∀ s t, 0 ≤ s → s ≤ t → t ≤ T → ‖U t s‖ ≤ M * Real.exp (w * (t - s))) ∧
      ∀ s ∈ Icc 0 T, ∀ y : Y,
        HasDerivWithinAt (fun r ↦ U r s (ι y)) (AY s y) (Icc s T) s ∧
        ∀ t ∈ Icc s T,
          HasDerivWithinAt (fun r ↦ U t r (ι y)) (-U t s (AY s y)) (Icc 0 t) s := by
  sorry

/-- **§12.3, Duhamel's formula.** Let `U` be an evolution family with a growth bound, and suppose
that for `a ≤ r < t ≤ c` and `v` in a subspace `D r ⊆ D(A(r))` the map `r ↦ U(t, r)v` has
derivative `−U(t, r)A(r)v`. A continuous `u` on `[a, c]` with `u(r) ∈ D r`,
`u′(r) = A(r)u(r) + f(r)` and `f` continuous is a mild solution:
`u(t) = U(t, s)u(s) + ∫ₛᵗ U(t, r)f(r) dr`. -/
theorem IsEvolutionFamily.isMildSolutionOn_of_hasDerivWithinAt
    {U : ℝ → ℝ → X →L[ℝ] X} (hU : IsEvolutionFamily U) {M w : ℝ} (hb : HasGrowthBound U M w)
    {a c : ℝ} (A : ℝ → X →ₗ.[ℝ] X) (D : ℝ → Set X) (hD : ∀ r, D r ⊆ (A r).domain)
    (hback : ∀ r t, a ≤ r → r < t → t ≤ c → ∀ v (hv : v ∈ D r),
      HasDerivWithinAt (fun r' ↦ U t r' v) (-U t r (A r ⟨v, hD r hv⟩)) (Icc a t) r)
    {u f : ℝ → X} (hu : ContinuousOn u (Icc a c)) (hf : ContinuousOn f (Icc a c))
    (huD : ∀ r ∈ Icc a c, u r ∈ D r)
    (hderiv : ∀ r (hr : r ∈ Icc a c),
      HasDerivWithinAt u (A r ⟨u r, hD r (huD r hr)⟩ + f r) (Icc a c) r) :
    IsMildSolutionOn U 1 (fun r _ ↦ f r) u a c := by
  sorry

end Layer12

end TauCetiRoadmap.LinearHyperbolicCauchyProblems

end

end

/-! ### Supplier declarations named in the README's contracts -/

#check @MvPolynomial.IsHyperbolic
#check @MvPolynomial.gardingCone
#check @MvPolynomial.IsHyperbolic.of_mem_gardingCone
#check @MvPolynomial.IsHyperbolic.convex_gardingCone
#check @TauCeti.CoordinateSpace
#check @TauCeti.coordinateDeriv
#check @TauCeti.Symbol
#check @TauCeti.Symbol.IsUniform
#check @TauCeti.Symbol.quantizeUniformBesselPotentialSpace
#check @TauCeti.Symbol.besselPotential
#check @BesselPotentialSpace.inclusion
#check @TauCeti.SymmetricHyperbolic.LinearSystem
#check @TauCeti.SymmetricHyperbolic.LinearSystem.IsSymmetricHyperbolic
#check @TauCeti.SymmetricHyperbolic.LinearSystem.IsPropagationSpeed
#check @TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution
#check @TauCeti.ExponentialIntegrators.IsEvolutionFamily
#check @TauCeti.ExponentialIntegrators.HasGrowthBound
#check @TauCeti.ExponentialIntegrators.IsMildSolutionOn
#check @TauCeti.Semigroups.StronglyContinuousSemigroup
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.generator
#check @TauCeti.IsSemialgebraic
#check @TauCeti.HasSemialgebraicProjections
