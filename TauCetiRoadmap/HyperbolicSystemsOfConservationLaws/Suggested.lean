module

public import Mathlib
public import TauCeti.NumericalAnalysis.ConservationLaws.EntropyStableFlux
public import TauCeti.Analysis.BoundedVariation.TotalVariation
public import TauCeti.Analysis.BoundedVariation.Translation
public import TauCeti.Analysis.BoundedVariation.Compactness
public import TauCeti.Analysis.ODE.LocalFlow
public import TauCeti.Analysis.PDE.HeatKernel.Basic
public import TauCeti.Analysis.PDE.HeatKernel.ApproximateIdentity
public import TauCeti.Analysis.Sobolev.WeakDeriv.Basic

/-!
# Hyperbolic systems of conservation laws: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states headlines of `README.md` against the pinned Mathlib and Tau Ceti, with `sorry`
proofs and the definitions they need. These are suggested forms; the README's other statements are
targets of the same standing, stated in prose. Stated in the README only, among others: the
Hugoniot locus and the p-system Riemann problem in the large (§2.2), Lax's entropies (§2.3), the
weak and semilinear invariance of §2.4, the local theory and global existence of §3.1, the lower
bound and Liu's upper bound of §3.2, the strengths of waves and Glimm's functional (§§5.1–5.2, 5.4),
Glimm limits as entropy solutions (§6.3), Liu's construction and the composite wave curves (§8.3),
the semigroups `S` and `S^v` (§§7.3, 9.3), the Chen–Levermore–Liu interlacing (§11.2), the `Hˢ`
theorems of §§10.3 and 11.1 (Kawashima, Hanouzet–Natalini–Yong) and the uniqueness and decay of
§10.4, statable with the Sobolev definitions copied for §§10.4 and 11.4, and Natalini's theorem
(§11.3), which needs a notion of solution of the Jin–Xin system that this file does not define.
Some theorems are narrower than their README sections; their docstrings say how.

Conventions (README, Conventions). Time comes first: a space-time function is `u : ℝ → ℝ → E`,
`u t x`. Layer 1, §2.4 and §6.3 work in a real normed space `E` of states; §2.3 uses
`EuclideanSpace ℝ (Fin 2)`; §§3.1 and 3.3 use the Riemann invariants `w, z : ℝ → ℝ → ℝ` and §§4.3,
8.1–8.2, 10.5 and 11.2 scalar states in `ℝ`; §3.2, Layers 5–7 and 9 use `Fin m → ℝ`, the carrier of
the definitions of FiniteVolumeSchemesAndHyperbolicSystems, whose families are indexed by
`Fin m`; §10.2 uses `Fin N → ℝ` with matrices `Matrix (Fin N) (Fin N) ℝ`; §§10.4 and 11.4 use
`EuclideanSpace ℝ (Fin 3)` and `EuclideanSpace ℝ (Fin 1)` with the Sobolev norms of
CompressibleEulerEquations §4.1. Variations are
Mathlib's `eVariationOn` in `ℝ≥0∞`, and `L¹` distances are lower Lebesgue integrals `∫⁻` of `‖·‖ₑ`.

`IsWeakConservationLaw`, `riemannData` and the definitions of §§8.2 and Layer 9 of the roadmap
FiniteVolumeSchemesAndHyperbolicSystems, and `IsEntropySolution` of the roadmap
HamiltonJacobiAndConservationLaws (§6.1), and the Sobolev definitions of the roadmap
CompressibleEulerEquations (§4.1), are verbatim copies; the docstrings of the copies name
them. Tau Ceti realises `IsWeakConservationLaw` and `riemannData` in
`TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.lean`, which is not at the pinned
revision.
The `#check` lines at the end of the file pin the Mathlib and Tau Ceti declarations
that the README names. Every theorem is a `sorry` target.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set Function
open scoped ENNReal NNReal ContDiff

namespace TauCetiRoadmap.HyperbolicSystemsOfConservationLaws

/-! ## Supplier definitions, copied verbatim -/

section Supplier

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.1.
8.1 A **weak solution** of the system `∂ₜu + ∂ₓf(u) = 0` on `(0, ∞) × ℝ` with datum `u₀`:
measurable and essentially bounded, with the integral identity for every `C¹` test function of
compact support on `[0, ∞) × ℝ`. -/
def IsWeakConservationLaw (f : E → E) (u₀ : ℝ → E) (u : ℝ → ℝ → E) : Prop :=
  LocallyIntegrable u₀ volume ∧
  AEStronglyMeasurable (Function.uncurry u) ((volume.restrict (Ioi 0)).prod volume) ∧
  (∃ M : ℝ, ∀ᵐ z ∂((volume.restrict (Ioi 0)).prod volume), ‖u z.1 z.2‖ ≤ M) ∧
  ∀ φ : ℝ × ℝ → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ →
    (∫ t in Ioi 0, ∫ x, (fderiv ℝ φ (t, x) (1, 0) • u t x + fderiv ℝ φ (t, x) (0, 1) • f (u t x)))
      + ∫ x, φ (0, x) • u₀ x = 0

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.1.
8.1 Riemann data: `a` on `x < 0` and `b` on `x ≥ 0`. -/
def riemannData (a b : E) (x : ℝ) : E := if x < 0 then a else b

end Supplier

section SupplierSystems

variable {m : ℕ}

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 **Strict hyperbolicity** on an open set `U` of states, with characteristic speeds
`lam k` (the README's `λ_k`) strictly increasing in `k` and right eigenvectors `r k`; the flux is
`C²` and the speeds and eigenvectors are `C¹` on `U`. -/
def IsStrictlyHyperbolicOn (f : (Fin m → ℝ) → Fin m → ℝ) (U : Set (Fin m → ℝ))
    (lam : Fin m → (Fin m → ℝ) → ℝ) (r : Fin m → (Fin m → ℝ) → Fin m → ℝ) : Prop :=
  IsOpen U ∧ ContDiffOn ℝ 2 f U ∧ (∀ k, ContDiffOn ℝ 1 (lam k) U ∧ ContDiffOn ℝ 1 (r k) U) ∧
    ∀ u ∈ U, StrictMono (fun k => lam k u) ∧
      ∀ k, r k u ≠ 0 ∧ fderiv ℝ f u (r k u) = lam k u • r k u

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 The `k`-th field is **genuinely nonlinear** on `U`, normalized by `∇λ_k · r_k > 0`. -/
def IsGenuinelyNonlinearOn (lam : Fin m → (Fin m → ℝ) → ℝ) (r : Fin m → (Fin m → ℝ) → Fin m → ℝ)
    (k : Fin m) (U : Set (Fin m → ℝ)) : Prop :=
  ∀ u ∈ U, 0 < fderiv ℝ (lam k) u (r k u)

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 The `k`-th field is **linearly degenerate** on `U`: `∇λ_k · r_k = 0`. -/
def IsLinearlyDegenerateOn (lam : Fin m → (Fin m → ℝ) → ℝ) (r : Fin m → (Fin m → ℝ) → Fin m → ℝ)
    (k : Fin m) (U : Set (Fin m → ℝ)) : Prop :=
  ∀ u ∈ U, fderiv ℝ (lam k) u (r k u) = 0

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 A **Lax `k`-shock** from `a` to `b` with speed `s`. -/
def IsLaxShock (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ) (k : Fin m)
    (a b : Fin m → ℝ) (s : ℝ) : Prop :=
  f b - f a = s • (b - a) ∧ lam k b < s ∧ s < lam k a ∧ (∀ i, i < k → lam i a < s) ∧
    ∀ i, k < i → s < lam i b

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 A **`k`-contact discontinuity** from `a` to `b` with speed `s`. -/
def IsContact (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ) (k : Fin m)
    (a b : Fin m → ℝ) (s : ℝ) : Prop :=
  f b - f a = s • (b - a) ∧ lam k a = s ∧ lam k b = s

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 A **`k`-rarefaction fan** on `[σ, τ]`: `λ_k (W ξ) = ξ` and `W' ∥ r_k(W)` there. -/
def IsRarefactionFan (lam : Fin m → (Fin m → ℝ) → ℝ) (r : Fin m → (Fin m → ℝ) → Fin m → ℝ)
    (k : Fin m) (W : ℝ → Fin m → ℝ) (σ τ : ℝ) : Prop :=
  σ < τ ∧ ∀ ξ ∈ Icc σ τ, lam k (W ξ) = ξ ∧ ∃ c : ℝ, HasDerivWithinAt W (c • r k (W ξ)) (Icc σ τ) ξ

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 An **elementary `k`-wave** from `a` to `b` occupying the speeds `[σ, τ]` of the profile
`W`: trivial, a Lax shock or contact at the single speed `σ = τ`, or a rarefaction fan. -/
def IsElementaryWave (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ)
    (r : Fin m → (Fin m → ℝ) → Fin m → ℝ) (k : Fin m) (a b : Fin m → ℝ) (W : ℝ → Fin m → ℝ)
    (σ τ : ℝ) : Prop :=
  (a = b ∧ σ = τ) ∨ (σ = τ ∧ (IsLaxShock f lam k a b σ ∨ IsContact f lam k a b σ)) ∨
    (W σ = a ∧ W τ = b ∧ IsRarefactionFan lam r k W σ τ)

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, §8.2.
8.2 A **Riemann fan** from `a` to `b` with states in `U`: intermediate states
`a = u 0, …, u m = b` separated by elementary waves of the families `1, …, m` (here `0, …, m - 1`)
in increasing order of speed, the profile `W ξ` being constant between waves. -/
def IsRiemannFan (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ)
    (r : Fin m → (Fin m → ℝ) → Fin m → ℝ) (U : Set (Fin m → ℝ)) (a b : Fin m → ℝ)
    (W : ℝ → Fin m → ℝ) : Prop :=
  ∃ (u : Fin (m + 1) → Fin m → ℝ) (σ τ : Fin m → ℝ),
    u 0 = a ∧ u (Fin.last m) = b ∧ (∀ i, u i ∈ U) ∧ (∀ ξ, W ξ ∈ U) ∧
    (∀ k, σ k ≤ τ k) ∧ (∀ k k', k < k' → τ k ≤ σ k') ∧
    (∀ ξ, (∀ k, ξ < σ k) → W ξ = a) ∧ (∀ ξ, (∀ k, τ k < ξ) → W ξ = b) ∧
    (∀ k k' : Fin m, k.val + 1 = k'.val → ∀ ξ, τ k < ξ → ξ < σ k' → W ξ = u k.succ) ∧
    ∀ k, IsElementaryWave f lam r k (u k.castSucc) (u k.succ) W (σ k) (τ k)

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, Layer 9.
9.1 `u` has at `(t, x)` an approximate jump from `a` to `b` with speed `σ`: the mean of
`‖u - U‖` over `[t - ρ, t + ρ] × [x - ρ, x + ρ]`, `U` the jump along `y = x + σ (s - t)`,
tends to `0`. -/
def IsApproxJumpPoint (u : ℝ → ℝ → Fin m → ℝ) (t x : ℝ) (a b : Fin m → ℝ) (σ : ℝ) : Prop :=
  Tendsto (fun ρ : ℝ => (ENNReal.ofReal (ρ ^ 2))⁻¹ * ∫⁻ s in Icc (t - ρ) (t + ρ),
    ∫⁻ y in Icc (x - ρ) (x + ρ), ‖u s y - (if y < x + σ * (s - t) then a else b)‖ₑ)
    (𝓝[>] 0) (𝓝 0)

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, Layer 9.
9.1 **Lax's condition at jumps** (Holden–Risebro, condition B): at every approximate jump
point at a positive time some family `k` has `λ_k(b) ≤ σ ≤ λ_k(a)`. -/
def SatisfiesLaxAtJumps (lam : Fin m → (Fin m → ℝ) → ℝ) (u : ℝ → ℝ → Fin m → ℝ) : Prop :=
  ∀ t > 0, ∀ x a b σ, IsApproxJumpPoint u t x a b σ → a ≠ b → ∃ k, lam k b ≤ σ ∧ σ ≤ lam k a

/-- Copied verbatim from the roadmap FiniteVolumeSchemesAndHyperbolicSystems, Layer 9.
9.1 **Bounded variation along space-like curves** (Holden–Risebro, condition C): along every
positive `β`-Lipschitz curve `t = γ x`, `x ↦ u (γ x) x` has locally bounded variation. -/
def HasBVAlongCurves (u : ℝ → ℝ → Fin m → ℝ) (β : ℝ≥0) : Prop :=
  0 < β ∧ ∀ γ : ℝ → ℝ, LipschitzWith β γ → (∀ x, 0 < γ x) →
    ∀ a b, eVariationOn (fun x => u (γ x) x) (Icc a b) ≠ ⊤

end SupplierSystems

section SupplierScalar

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- Copied verbatim from the roadmap HamiltonJacobiAndConservationLaws, §6.1.
**Kružkov entropy solution** of `∂ₜu + div f(u) = 0` on `(0,T) × E` with datum `u₀`
(§6.1). The spatial pairing `⟪f(u) - f(k), ∇ₓφ⟫` is `fderiv ℝ φ (t, x) (0, f (u t x) - f k)`
and `∂ₜφ` is `fderiv ℝ φ (t, x) (1, 0)`. -/
def IsEntropySolution (f : ℝ → E) (u₀ : E → ℝ) (T : ℝ) (u : ℝ → E → ℝ) : Prop :=
  LocallyIntegrable u₀ volume ∧
  AEStronglyMeasurable (Function.uncurry u) ((volume.restrict (Ioo 0 T)).prod volume) ∧
  (∃ M : ℝ, ∀ᵐ q ∂((volume.restrict (Ioo 0 T)).prod volume), |u q.1 q.2| ≤ M) ∧
  ∀ (k : ℝ) (φ : ℝ × E → ℝ), ContDiff ℝ 1 φ → HasCompactSupport φ → (∀ q, 0 ≤ φ q) →
    (∀ q : ℝ × E, T ≤ q.1 → φ q = 0) →
    0 ≤ (∫ t in Ioo 0 T, ∫ x, (|u t x - k| * fderiv ℝ φ (t, x) (1, 0)
          + (SignType.sign (u t x - k) : ℝ) * fderiv ℝ φ (t, x) (0, f (u t x) - f k)))
        + ∫ x, |u₀ x - k| * φ (0, x)

end SupplierScalar

/-! ## Layer 1: entropies and symmetrization -/

section Entropy

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- 1.1 An **entropy pair** on `U` for the flux `f = (f₁, …, fₙ)`: `η` and the `fⱼ` are
differentiable on `U`, and `Dqⱼ(u) = Dη(u) ∘ Dfⱼ(u)`, the coordinate-free form of
`∇qⱼ = Dfⱼᵀ∇η`. -/
def IsEntropyPair (f : Fin n → E → E) (U : Set E) (η : E → ℝ) (q : Fin n → E → ℝ) : Prop :=
  ∀ u ∈ U, DifferentiableAt ℝ η u ∧ ∀ j, DifferentiableAt ℝ (f j) u ∧
    HasFDerivAt (q j) ((fderiv ℝ η u).comp (fderiv ℝ (f j) u)) u

/-- 1.2 **Friedrichs–Lax.** For an entropy pair with `η` and `f` of class `C²` on an open set,
`D²η(u) Dfⱼ(u)` is symmetric: `D²η(u)(Dfⱼ(u) v, w) = D²η(u)(Dfⱼ(u) w, v)`. The symmetry needs no
convexity; the README's strict convexity enters only the symmetric hyperbolic form. -/
theorem isSymm_hessian_comp_fderiv {f : Fin n → E → E} {U : Set E} {η : E → ℝ}
    {q : Fin n → E → ℝ} (hU : IsOpen U) (hη : ContDiffOn ℝ 2 η U)
    (hf : ∀ j, ContDiffOn ℝ 2 (f j) U) (hpair : IsEntropyPair f U η q) {u : E} (hu : u ∈ U)
    (j : Fin n) (v w : E) :
    fderiv ℝ (fderiv ℝ η) u (fderiv ℝ (f j) u v) w =
      fderiv ℝ (fderiv ℝ η) u (fderiv ℝ (f j) u w) v := by
  sorry

/-- 1.3 A space-time function `u` with datum `u₀` is **admissible** for the entropy pair `(η, q)`
in one space dimension: the entropy inequality `∂ₜη(u) + ∂ₓq(u) ≤ 0` holds in the sense of
distributions on `[0, ∞) × ℝ`, with the initial term. -/
def IsEntropyAdmissible (η q : E → ℝ) (u₀ : ℝ → E) (u : ℝ → ℝ → E) : Prop :=
  ∀ φ : ℝ × ℝ → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → (∀ z, 0 ≤ φ z) →
    0 ≤ (∫ t in Ioi 0, ∫ x, (fderiv ℝ φ (t, x) (1, 0) * η (u t x)
        + fderiv ℝ φ (t, x) (0, 1) * q (u t x))) + ∫ x, φ (0, x) * η (u₀ x)

/-- 1.4 **Weak–strong uniqueness** (one space dimension). An admissible weak solution with values
in a compact convex set `K`, on which `η` is strongly convex, agrees almost everywhere with a `C¹`
solution with bounded gradient and the same datum. This is the case `T = ∞` of the README; `ū` is
given on all of `ℝ²` (a `C¹` extension to `t < 0` with bounded gradient always exists). -/
theorem ae_eq_of_isEntropyAdmissible [CompleteSpace E] {f : E → E} {η q : E → ℝ} {U K : Set E}
    (hU : IsOpen U)
    (hK : IsCompact K) (hKc : Convex ℝ K) (hKU : K ⊆ U) (hf : ContDiffOn ℝ 2 f U)
    (hη : ContDiffOn ℝ 2 η U) {α : ℝ} (hα : 0 < α) (hconv : StrongConvexOn K α η)
    (hpair : IsEntropyPair (fun _ : Fin 1 => f) U η (fun _ => q))
    {u₀ : ℝ → E} {u ū : ℝ → ℝ → E}
    (hu : IsWeakConservationLaw f u₀ u) (hadm : IsEntropyAdmissible η q u₀ u)
    (huK : ∀ᵐ z ∂((volume.restrict (Ioi 0)).prod volume), u z.1 z.2 ∈ K)
    (hū : ContDiff ℝ 1 (Function.uncurry ū)) (hūK : ∀ t ≥ 0, ∀ x, ū t x ∈ K)
    (hūL : ∃ L : ℝ, ∀ z, ‖fderiv ℝ (Function.uncurry ū) z‖ ≤ L)
    (hūeq : ∀ t > 0, ∀ x,
      deriv (fun s => ū s x) t + fderiv ℝ f (ū t x) (deriv (fun y => ū t y) x) = 0)
    (hdata : ∀ᵐ x, ū 0 x = u₀ x) :
    ∀ᵐ z ∂((volume.restrict (Ioi 0)).prod volume), u z.1 z.2 = ū z.1 z.2 := by
  sorry

end Entropy

/-! ## Layer 2: Riemann invariants, systems of two equations and invariant regions -/

section TwoByTwo

local notation "E₂" => EuclideanSpace ℝ (Fin 2)

/-- 2.3 **Strict hyperbolicity for two equations**: at every state of `U` the Jacobian of `f`
has positive discriminant `(tr Df)² − 4 det Df`, so two distinct real eigenvalues. -/
def IsStrictlyHyperbolicTwo (f : E₂ → E₂) (U : Set E₂) : Prop :=
  ∀ u ∈ U, 0 < (LinearMap.trace ℝ E₂ (fderiv ℝ f u : E₂ →ₗ[ℝ] E₂)) ^ 2 -
    4 * LinearMap.det (fderiv ℝ f u : E₂ →ₗ[ℝ] E₂)

/-- 2.3 **A strictly convex entropy near every state.** A strictly hyperbolic system of two
equations has, near each state, a smooth entropy pair whose entropy has positive definite
Hessian at that state. -/
theorem exists_strictConvex_entropy {f : E₂ → E₂} {U : Set E₂} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hhyp : IsStrictlyHyperbolicTwo f U) {u : E₂} (hu : u ∈ U) :
    ∃ V ∈ 𝓝 u, ∃ (η q : E₂ → ℝ), IsEntropyPair (fun _ : Fin 1 => f) V η (fun _ => q) ∧
      ContDiffOn ℝ ∞ η V ∧ ∀ v : E₂, v ≠ 0 → 0 < fderiv ℝ (fderiv ℝ η) u v v := by
  sorry

end TwoByTwo

section InvariantRegion

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {N : ℕ}

/-- 2.4 **Strict invariance** (Chueh–Conley–Smoller), in one space dimension on `ℝ`, with the
eigenvalue `μ i` of `D` independent of the state (the README allows `μ_i(w)` and any `n`). Let
`Σ = {w | ∀ i, G i w ≤ 0}`, the `G i` continuous everywhere and `C²` near `Σ`.
If at every point of `Σ` where `G i` vanishes, `∇G i` is a left
eigenvector of `D` (eigenvalue `μ i ≥ 0`) and of every `M w t x`, `G i` is quasi-convex there
when `μ i > 0`, and `∇G i · F < 0` there, then a bounded classical solution of
`v_t = D v_xx + M(v, t, x) v_x + F(v, t, x)` tending to a constant `vbar` with every `G i vbar < 0`
at spatial infinity, with data where every `G i < 0`, keeps every `G i < 0`. The bounds `hvb` and
`hvxb` are kept to match the README's notion of classical solution; the proof does not use them. -/
theorem mem_of_strict_invariantRegion (D : E →L[ℝ] E) (M : E → ℝ → ℝ → E →L[ℝ] E)
    (F : E → ℝ → ℝ → E) (hM : Continuous (fun p : E × ℝ × ℝ => M p.1 p.2.1 p.2.2))
    (hF : Continuous (fun p : E × ℝ × ℝ => F p.1 p.2.1 p.2.2))
    (G : Fin N → E → ℝ) (hGc : ∀ i, Continuous (G i)) {O : Set E} (hO : IsOpen O)
    (hG : ∀ i, ContDiffOn ℝ 2 (G i) O)
    (hSO : {w | ∀ i, G i w ≤ 0} ⊆ O) (μ : Fin N → ℝ) (hμ : ∀ i, 0 ≤ μ i)
    (hleft : ∀ i, ∀ w ∈ O, G i w = 0 → (∀ i', G i' w ≤ 0) →
      (fderiv ℝ (G i) w).comp D = μ i • fderiv ℝ (G i) w ∧
        ∀ t x, ∃ ν : ℝ, (fderiv ℝ (G i) w).comp (M w t x) = ν • fderiv ℝ (G i) w)
    (hquasi : ∀ i, 0 < μ i → ∀ w ∈ O, G i w = 0 → (∀ i', G i' w ≤ 0) →
      ∀ ζ, fderiv ℝ (G i) w ζ = 0 → 0 ≤ fderiv ℝ (fderiv ℝ (G i)) w ζ ζ)
    (hstrict : ∀ i, ∀ w ∈ O, G i w = 0 → (∀ i', G i' w ≤ 0) →
      ∀ t x, fderiv ℝ (G i) w (F w t x) < 0)
    {T : ℝ} {v : ℝ → ℝ → E} {vbar : E} (hvbar : ∀ i, G i vbar < 0)
    (hvc : ContinuousOn (Function.uncurry v) (Ico 0 T ×ˢ univ))
    (hvb : ∃ C : ℝ, ∀ t x, ‖v t x‖ ≤ C)
    (hvx : ∀ t ∈ Ioo 0 T, ContDiff ℝ 2 (v t))
    (hvxb : ∀ T' < T, ∃ C : ℝ, ∀ t ∈ Ioc 0 T', ∀ x, ‖deriv (v t) x‖ ≤ C)
    (hvinf : ∀ T' < T, ∀ ε > 0, ∃ R : ℝ, ∀ t ∈ Icc 0 T', ∀ x, R ≤ |x| → ‖v t x - vbar‖ ≤ ε)
    (hveq : ∀ t ∈ Ioo 0 T, ∀ x, HasDerivAt (fun s => v s x)
      (D (deriv (deriv (v t)) x) + M (v t x) t x (deriv (v t) x) + F (v t x) t x) t)
    (h0 : ∀ x i, G i (v 0 x) < 0) :
    ∀ t ∈ Ico 0 T, ∀ x i, G i (v t x) < 0 := by
  sorry

end InvariantRegion

/-! ## Layer 3: breakdown of classical solutions -/

section Breakdown

/-- 3.1 A **classical solution** on `[0, T) × ℝ` of the diagonal system
`w_t + λ(w, z) w_x = 0`, `z_t + μ(w, z) z_x = 0`: `C¹`, with derivatives bounded on
`(0, T'] × ℝ` for every `T' < T`. -/
def IsDiagonalClassicalSolution (lam mu : ℝ → ℝ → ℝ) (T : ℝ) (w z : ℝ → ℝ → ℝ) : Prop :=
  ContDiffOn ℝ 1 (Function.uncurry w) (Ico 0 T ×ˢ univ) ∧
  ContDiffOn ℝ 1 (Function.uncurry z) (Ico 0 T ×ˢ univ) ∧
  (∀ T' < T, ∃ C : ℝ, ∀ t ∈ Ioc 0 T', ∀ x,
    ‖fderiv ℝ (Function.uncurry w) (t, x)‖ ≤ C ∧ ‖fderiv ℝ (Function.uncurry z) (t, x)‖ ≤ C) ∧
  ∀ t ∈ Ioo 0 T, ∀ x,
    deriv (fun s => w s x) t + lam (w t x) (z t x) * deriv (w t) x = 0 ∧
    deriv (fun s => z s x) t + mu (w t x) (z t x) * deriv (z t) x = 0

/-- 3.1 **Lax's blow-up bound.** With `∂_z h = ∂_z λ/(λ − μ)` and
`β ≤ e^{−h} ∂_w λ` on the rectangle `R` of values, a classical solution with data in `R` and
`w₀′(x₀) < 0` lives at most until `e^{−h(w₀(x₀), z₀(x₀))}/(β |w₀′(x₀)|)`. -/
theorem lifespan_le_of_deriv_neg {lam mu h : ℝ → ℝ → ℝ} {O : Set (ℝ × ℝ)} (hO : IsOpen O)
    {w₁ w₂ z₁ z₂ : ℝ} (hR : Icc w₁ w₂ ×ˢ Icc z₁ z₂ ⊆ O)
    (hlam : ContDiffOn ℝ 2 (Function.uncurry lam) O)
    (hmu : ContDiffOn ℝ 2 (Function.uncurry mu) O)
    (hsep : ∀ p ∈ O, lam p.1 p.2 < mu p.1 p.2) (hh : ContDiffOn ℝ 1 (Function.uncurry h) O)
    (hhz : ∀ p ∈ O, deriv (fun z => h p.1 z) p.2 =
      deriv (fun z => lam p.1 z) p.2 / (lam p.1 p.2 - mu p.1 p.2))
    {β : ℝ} (hβ : 0 < β) (hβle : ∀ p ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂,
      β ≤ Real.exp (-h p.1 p.2) * deriv (fun w => lam w p.2) p.1)
    {T : ℝ} {w z : ℝ → ℝ → ℝ} (hsol : IsDiagonalClassicalSolution lam mu T w z)
    (hdata : ∀ x, (w 0 x, z 0 x) ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂) {x₀ : ℝ}
    (hx₀ : deriv (w 0) x₀ < 0) :
    T ≤ Real.exp (-h (w 0 x₀) (z 0 x₀)) / (β * |deriv (w 0) x₀|) := by
  sorry

/-- 3.1 **The gradient bound for nondecreasing data.** If `w₀` is nondecreasing and the first
field is genuinely nonlinear on `R`, then `0 ≤ w_x ≤ e^{max h − min h} sup |w₀′|`; with the same
bound for `z` and the local theory of §3.1 this gives global solutions. -/
theorem deriv_le_of_monotone {lam mu h : ℝ → ℝ → ℝ} {O : Set (ℝ × ℝ)} (hO : IsOpen O)
    {w₁ w₂ z₁ z₂ : ℝ} (hR : Icc w₁ w₂ ×ˢ Icc z₁ z₂ ⊆ O)
    (hlam : ContDiffOn ℝ 2 (Function.uncurry lam) O)
    (hmu : ContDiffOn ℝ 2 (Function.uncurry mu) O)
    (hsep : ∀ p ∈ O, lam p.1 p.2 < mu p.1 p.2) (hh : ContDiffOn ℝ 1 (Function.uncurry h) O)
    (hhz : ∀ p ∈ O, deriv (fun z => h p.1 z) p.2 =
      deriv (fun z => lam p.1 z) p.2 / (lam p.1 p.2 - mu p.1 p.2))
    (hgnl : ∀ p ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂, 0 < deriv (fun w => lam w p.2) p.1)
    {H₁ H₂ : ℝ} (hH : ∀ p ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂, H₁ ≤ h p.1 p.2 ∧ h p.1 p.2 ≤ H₂)
    {T : ℝ} {w z : ℝ → ℝ → ℝ} (hsol : IsDiagonalClassicalSolution lam mu T w z)
    (hdata : ∀ x, (w 0 x, z 0 x) ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂)
    (hw₀ : Monotone (w 0)) {C₀ : ℝ} (hC₀ : ∀ x, |deriv (w 0) x| ≤ C₀) :
    ∀ t ∈ Ioo 0 T, ∀ x, 0 ≤ deriv (w t) x ∧ deriv (w t) x ≤ Real.exp (H₂ - H₁) * C₀ := by
  sorry

/-- 3.3 **Two linearly degenerate fields.** If `∂_w λ = 0` and `∂_z μ = 0`, then
`|w_x| ≤ e^{max h − min h} sup |w₀′|` for every classical solution with data in `R`. -/
theorem abs_deriv_le_of_linDeg {lam mu h : ℝ → ℝ → ℝ} {O : Set (ℝ × ℝ)} (hO : IsOpen O)
    {w₁ w₂ z₁ z₂ : ℝ} (hR : Icc w₁ w₂ ×ˢ Icc z₁ z₂ ⊆ O)
    (hlam : ContDiffOn ℝ 2 (Function.uncurry lam) O)
    (hmu : ContDiffOn ℝ 2 (Function.uncurry mu) O)
    (hsep : ∀ p ∈ O, lam p.1 p.2 < mu p.1 p.2) (hh : ContDiffOn ℝ 1 (Function.uncurry h) O)
    (hhz : ∀ p ∈ O, deriv (fun z => h p.1 z) p.2 =
      deriv (fun z => lam p.1 z) p.2 / (lam p.1 p.2 - mu p.1 p.2))
    (hld₁ : ∀ p ∈ O, deriv (fun w => lam w p.2) p.1 = 0)
    (hld₂ : ∀ p ∈ O, deriv (fun z => mu p.1 z) p.2 = 0)
    {H₁ H₂ : ℝ} (hH : ∀ p ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂, H₁ ≤ h p.1 p.2 ∧ h p.1 p.2 ≤ H₂)
    {T : ℝ} {w z : ℝ → ℝ → ℝ} (hsol : IsDiagonalClassicalSolution lam mu T w z)
    (hdata : ∀ x, (w 0 x, z 0 x) ∈ Icc w₁ w₂ ×ˢ Icc z₁ z₂) {C₀ : ℝ}
    (hC₀ : ∀ x, |deriv (w 0) x| ≤ C₀) :
    ∀ t ∈ Ioo 0 T, ∀ x, |deriv (w t) x| ≤ Real.exp (H₂ - H₁) * C₀ := by
  sorry

/-- 3.2 A **classical solution** on `[0, T) × ℝ` of `u_t + f(u)_x = 0` with values in `U`, as in
Layer 3: `C¹`, with derivatives bounded on `(0, T'] × ℝ` for every `T' < T`. -/
def IsClassicalSolution {m : ℕ} (f : (Fin m → ℝ) → Fin m → ℝ) (U : Set (Fin m → ℝ)) (T : ℝ)
    (u : ℝ → ℝ → Fin m → ℝ) : Prop :=
  ContDiffOn ℝ 1 (Function.uncurry u) (Ico 0 T ×ˢ univ) ∧ (∀ t ∈ Ico 0 T, ∀ x, u t x ∈ U) ∧
  (∀ T' < T, ∃ C : ℝ, ∀ t ∈ Ioc 0 T', ∀ x, ‖fderiv ℝ (Function.uncurry u) (t, x)‖ ≤ C) ∧
  ∀ t ∈ Ioo 0 T, ∀ x, deriv (fun s => u s x) t + fderiv ℝ f (u t x) (deriv (u t) x) = 0

/-- 3.2 **John's upper bound.** If every field is genuinely nonlinear on `U ∋ ū`, a classical
solution with datum `ū + εφ`, `φ ∈ C²_c` not `0`, lives at most until `C/ε` for small `ε`. -/
theorem lifespan_le_of_genuinelyNonlinear {m : ℕ} {f : (Fin m → ℝ) → Fin m → ℝ}
    {U : Set (Fin m → ℝ)} {lam : Fin m → (Fin m → ℝ) → ℝ} {r : Fin m → (Fin m → ℝ) → Fin m → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) (hyp : IsStrictlyHyperbolicOn f U lam r)
    (hgnl : ∀ k, IsGenuinelyNonlinearOn lam r k U) {ū : Fin m → ℝ} (hū : ū ∈ U)
    {φ : ℝ → Fin m → ℝ} (hφ : ContDiff ℝ 2 φ) (hφc : HasCompactSupport φ) (hφ0 : φ ≠ 0) :
    ∃ C ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioc 0 ε₀, ∀ T u, IsClassicalSolution f U T u →
      (∀ x, u 0 x = ū + ε • φ x) → T ≤ C / ε := by
  sorry

end Breakdown

/-! ## Layer 4: generalized characteristics -/

section Characteristics

/-- 4.1 **Filippov solutions on the line.** For bounded `a ≤ b`, `a` lower and `b` upper
semicontinuous, through every point there is an `M`-Lipschitz `ξ` with
`a(t, ξ t) ≤ ξ̇(t) ≤ b(t, ξ t)` for almost every `t ∈ [0, T]`. -/
theorem exists_filippov_solution {a b : ℝ → ℝ → ℝ} {T M : ℝ} (hT : 0 < T)
    (ha : LowerSemicontinuous (Function.uncurry a)) (hb : UpperSemicontinuous (Function.uncurry b))
    (hab : ∀ t x, a t x ≤ b t x) (haM : ∀ t x, |a t x| ≤ M) (hbM : ∀ t x, |b t x| ≤ M)
    {t₀ x₀ : ℝ} (ht₀ : t₀ ∈ Icc 0 T) :
    ∃ ξ : ℝ → ℝ, ξ t₀ = x₀ ∧ LipschitzOnWith (Real.toNNReal M) ξ (Icc 0 T) ∧
      ∀ᵐ t ∂(volume.restrict (Icc 0 T)), a t (ξ t) ≤ deriv ξ t ∧ deriv ξ t ≤ b t (ξ t) := by
  sorry

/-- 4.3 **Decay of periodic solutions of scalar convex laws.** For a uniformly convex flux with
constant `θ` and a bounded datum of period `P`, the entropy solution has oscillation at most
`P/(θ t)` at almost every time `t`. -/
theorem oscillation_le_of_periodic {f : ℝ → ℝ} {θ : ℝ} (hθ : 0 < θ) (hf : ContDiff ℝ 2 f)
    (hconv : ∀ v, θ ≤ deriv (deriv f) v) {u₀ : ℝ → ℝ} {P : ℝ} (hP : 0 < P)
    (hper : Periodic u₀ P) (hbdd : ∃ C : ℝ, ∀ x, |u₀ x| ≤ C) {T : ℝ} {u : ℝ → ℝ → ℝ}
    (hu : IsEntropySolution (E := ℝ) f u₀ T u) :
    ∀ᵐ t ∂(volume.restrict (Ioo 0 T)), ∀ᵐ x, ∀ᵐ y, |u t x - u t y| ≤ P / (θ * t) := by
  sorry

end Characteristics

/-! ## Layers 5–7: the Glimm scheme -/

section Glimm

variable {m : ℕ}

/-- 5.3 A **Riemann solver** from `V` into `V'`: for all states `a, b ∈ V`, `W a b` is a Riemann fan
from `a` to `b` with states in `V'`, taken right continuous in the speed (so that its value at the
speed of a shock or contact is the state on its right). -/
def IsRiemannSolver (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ)
    (r : Fin m → (Fin m → ℝ) → Fin m → ℝ) (V V' : Set (Fin m → ℝ))
    (W : (Fin m → ℝ) → (Fin m → ℝ) → ℝ → Fin m → ℝ) : Prop :=
  ∀ a ∈ V, ∀ b ∈ V, IsRiemannFan f lam r V' a b (W a b) ∧
    ∀ ξ, ContinuousWithinAt (W a b) (Ici ξ) ξ

/-- 5.3 **Neighbourhoods for the Glimm scheme** near `ū`: a neighbourhood `V` of `ū` for the data
and the sampled values, a set `V' ⊇ V` for the states of the fans, with compact closure in `U`,
and a Riemann solver from `V` into `V'` (the README's balls `B_{δ₂}(ū)` and `B_{δ₁}(ū)`). -/
def IsGlimmNeighbourhood (f : (Fin m → ℝ) → Fin m → ℝ) (lam : Fin m → (Fin m → ℝ) → ℝ)
    (r : Fin m → (Fin m → ℝ) → Fin m → ℝ) (U V V' : Set (Fin m → ℝ)) (ū : Fin m → ℝ) : Prop :=
  V ∈ 𝓝 ū ∧ V ⊆ V' ∧ IsCompact (closure V') ∧ closure V' ⊆ U ∧
    ∃ W, IsRiemannSolver f lam r V V' W

/-- 5.3 The cell values of the Glimm scheme: at step `n` the cell `i` is
`[(2i + n) h, (2i + n + 2) h)`; the value at step `n + 1` samples the fan between the cells `i`
and `i + 1` of step `n` at the point `θ (n + 1) h` from its centre, after the time `τ`. -/
def glimmCells (W : (Fin m → ℝ) → (Fin m → ℝ) → ℝ → Fin m → ℝ) (h τ : ℝ) (θ : ℕ → ℝ)
    (u₀ : ℝ → Fin m → ℝ) : ℕ → ℤ → Fin m → ℝ
  | 0 => fun i => u₀ ((2 * (i : ℝ) + 1) * h)
  | n + 1 => fun i =>
      W (glimmCells W h τ θ u₀ n i) (glimmCells W h τ θ u₀ n (i + 1)) (θ (n + 1) * h / τ)

/-- 5.3 The **Glimm approximation** with space step `h`, time step `τ` and sampling sequence
`θ`: at the times `nτ` it is piecewise constant on the cells of `glimmCells`, and between them it
is made of the fans `W` centred at the points `(2i + n) h`. -/
def glimmApprox (W : (Fin m → ℝ) → (Fin m → ℝ) → ℝ → Fin m → ℝ) (h τ : ℝ) (θ : ℕ → ℝ)
    (u₀ : ℝ → Fin m → ℝ) (t x : ℝ) : Fin m → ℝ :=
  let n : ℕ := ⌊t / τ⌋₊
  if t = n * τ then glimmCells W h τ θ u₀ n ⌊(x / h - n) / 2⌋
  else
    let i : ℤ := ⌊(x / h - n + 1) / 2⌋
    W (glimmCells W h τ θ u₀ n (i - 1)) (glimmCells W h τ θ u₀ n i)
      ((x - (2 * (i : ℝ) + n) * h) / (t - n * τ))

/-- 6.1 A sampling sequence is **equidistributed** in `(−1, 1)`: its terms `θ 1, θ 2, …` lie in
`(−1, 1)` and visit each interval `[a, b)` with asymptotic frequency `(b − a)/2`. -/
def IsEquidistributed (θ : ℕ → ℝ) : Prop :=
  (∀ n, θ (n + 1) ∈ Ioo (-1) 1) ∧ ∀ a b : ℝ, -1 ≤ a → a < b → b ≤ 1 →
    Tendsto (fun N : ℕ => (((Finset.range N).filter (fun n => θ (n + 1) ∈ Ico a b)).card : ℝ) / N)
      atTop (𝓝 ((b - a) / 2))

/-- 6.2 **Almost every sampling sequence is equidistributed**, for the product of the normalized
Lebesgue measures on `(−1, 1)`. -/
theorem ae_isEquidistributed (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hμ : μ = (2⁻¹ : ℝ≥0∞) • volume.restrict (Ioo (-1) 1)) :
    ∀ᵐ θ ∂(Measure.infinitePi (fun _ : ℕ => μ)), IsEquidistributed θ := by
  sorry

/-- 6.1 `u` is a **limit of Glimm approximations** with mesh ratio `μ = τ/h` and sampling
sequence `θ`: `u` is measurable on `(0, ∞) × ℝ`, and along a sequence of space steps tending to
`0`, `u_h(t) → u(t)` in `L¹_loc` for every `t ≥ 0`. -/
def IsGlimmLimit (W : (Fin m → ℝ) → (Fin m → ℝ) → ℝ → Fin m → ℝ) (μ : ℝ) (θ : ℕ → ℝ)
    (u₀ : ℝ → Fin m → ℝ) (u : ℝ → ℝ → Fin m → ℝ) : Prop :=
  AEStronglyMeasurable (Function.uncurry u) ((volume.restrict (Ioi 0)).prod volume) ∧
  ∃ hs : ℕ → ℝ, (∀ k, 0 < hs k) ∧ Tendsto hs atTop (𝓝 0) ∧
    ∀ t, 0 ≤ t → ∀ R : ℝ, Tendsto (fun k =>
      ∫⁻ x in Icc (-R) R, ‖glimmApprox W (hs k) (μ * hs k) θ u₀ t x - u t x‖ₑ) atTop (𝓝 0)

variable {f : (Fin m → ℝ) → Fin m → ℝ} {U : Set (Fin m → ℝ)} {lam : Fin m → (Fin m → ℝ) → ℝ}
  {r : Fin m → (Fin m → ℝ) → Fin m → ℝ}

/-- 5.1 **Twice differentiable wave curves.** For a smooth flux whose fields are genuinely
nonlinear or linearly degenerate, the wave curves of FiniteVolumeSchemesAndHyperbolicSystems §8.4
have parametrizations `Ψ`, `C²` jointly in `(ε, a)` near `(0, ū)`. (The README also identifies the
rarefaction branch with the flow of `r_k`; that clause is stated there only.) -/
theorem contDiff_two_waveCurve (hhyp : IsStrictlyHyperbolicOn f U lam r) (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) (k : Fin m) :
    ∃ V ∈ 𝓝 ū, ∃ ε₀ > 0, ∃ Ψ : ℝ → (Fin m → ℝ) → Fin m → ℝ,
      ContDiffOn ℝ 2 (Function.uncurry Ψ) (Ioo (-ε₀) ε₀ ×ˢ V) ∧ (∀ a ∈ V, Ψ 0 a = a) ∧
      (∀ a ∈ V, HasDerivAt (fun ε => Ψ ε a) (r k a) 0) ∧
      ∀ a ∈ V, ∀ ε ∈ Ioo (-ε₀) ε₀, Ψ ε a ∈ U ∧
        ∃ (W : ℝ → Fin m → ℝ) (σ τ : ℝ), (∀ ξ ∈ Icc σ τ, W ξ ∈ U) ∧
          IsElementaryWave f lam r k a (Ψ ε a) W σ τ := by
  sorry

/-- 5.4 **Glimm's uniform bounds.** Near `ū` there are Glimm neighbourhoods `V ⊆ V'`, `δ₀ > 0`
and `C` such that for every Riemann solver from `V` into `V'`, every mesh ratio satisfying the
CFL condition on `V'`, every datum of variation at most `δ₀` within `δ₀` of `ū`, every space step
and every sampling sequence, the cell values stay in `V`, the Glimm approximation takes values in
`V'`, and its variation is at most `C` times that of the datum. -/
theorem eVariationOn_glimmApprox_le (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ₀ > 0, ∃ C : ℝ≥0,
      ∀ W, IsRiemannSolver f lam r V V' W →
      ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ₀ → (∀ x, ‖u₀ x - ū‖ ≤ δ₀) →
      ∀ h > 0, ∀ θ : ℕ → ℝ, (∀ n, θ (n + 1) ∈ Ioo (-1) 1) →
        (∀ n i, glimmCells W h (μ * h) θ u₀ n i ∈ V) ∧ ∀ t, 0 ≤ t →
          (∀ x, glimmApprox W h (μ * h) θ u₀ t x ∈ V') ∧
          eVariationOn (glimmApprox W h (μ * h) θ u₀ t) univ ≤ C * eVariationOn u₀ univ := by
  sorry

/-- 5.5 **Compactness.** Under the hypotheses of §5.4, for every sequence of space steps tending to
`0` and every sequence of sampling sequences there are a subsequence and a limit `u`, in `L¹_loc`
at every time `t ≥ 0`, with variation at most `C` times that of the datum. (The README also
states the `L¹` time continuity of the limit.) -/
theorem exists_tendsto_glimmApprox (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ₀ > 0, ∃ C : ℝ≥0,
      ∀ W, IsRiemannSolver f lam r V V' W →
      ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ₀ → (∀ x, ‖u₀ x - ū‖ ≤ δ₀) →
      ∀ hs : ℕ → ℝ, (∀ k, 0 < hs k) → Tendsto hs atTop (𝓝 0) →
      ∀ θs : ℕ → ℕ → ℝ, (∀ k n, θs k (n + 1) ∈ Ioo (-1) 1) →
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ u : ℝ → ℝ → Fin m → ℝ,
          (∀ t, 0 ≤ t → ∀ R : ℝ, Tendsto (fun k => ∫⁻ x in Icc (-R) R,
            ‖glimmApprox W (hs (φ k)) (μ * hs (φ k)) (θs (φ k)) u₀ t x - u t x‖ₑ) atTop (𝓝 0)) ∧
          ∀ t, 0 ≤ t → eVariationOn (u t) univ ≤ C * eVariationOn u₀ univ := by
  sorry

/-- 6.1 **Consistency.** For data of small variation near `ū` and an equidistributed sampling
sequence, every limit of Glimm approximations is a weak solution. -/
theorem isWeakConservationLaw_of_isEquidistributed (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ₀ > 0,
      ∀ W, IsRiemannSolver f lam r V V' W →
      ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ₀ → (∀ x, ‖u₀ x - ū‖ ≤ δ₀) →
      ∀ θ, IsEquidistributed θ → ∀ u, IsGlimmLimit W μ θ u₀ u →
        IsWeakConservationLaw f u₀ u := by
  sorry

/-- 6.3 **Small Lax shocks dissipate.** For an entropy pair with convex `η` near `ū` and a
genuinely nonlinear field `k`, every Lax `k`-shock between states near `ū` dissipates `η`. -/
theorem entropyDissipation_nonpos_of_isLaxShock (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U) {η q : (Fin m → ℝ) → ℝ} (hUc : Convex ℝ U)
    (hη : ContDiffOn ℝ 2 η U) (hconv : ConvexOn ℝ U η)
    (hpair : IsEntropyPair (fun _ : Fin 1 => f) U η (fun _ => q)) {k : Fin m}
    (hk : IsGenuinelyNonlinearOn lam r k U) {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V ∈ 𝓝 ū, ∀ a ∈ V, ∀ b ∈ V, ∀ s : ℝ, IsLaxShock f lam k a b s →
      q b - q a - s * (η b - η a) ≤ 0 := by
  sorry

/-- 7.1 **Lax's condition.** Under the hypotheses of §6.1, every limit of Glimm approximations
along an equidistributed sampling sequence satisfies Lax's condition at its approximate jumps. -/
theorem satisfiesLaxAtJumps_of_glimm (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ₀ > 0,
      ∀ W, IsRiemannSolver f lam r V V' W →
      ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ₀ → (∀ x, ‖u₀ x - ū‖ ≤ δ₀) →
      ∀ θ, IsEquidistributed θ → ∀ u, IsGlimmLimit W μ θ u₀ u →
        SatisfiesLaxAtJumps lam u := by
  sorry

/-- 7.2 **Bounded variation along curves.** For every `β` below the mesh ratio `μ = τ/h`, every
limit of Glimm approximations of §6.1 has a representative of bounded variation along
`β`-Lipschitz curves. -/
theorem hasBVAlongCurves_of_glimm (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ₀ > 0,
      ∀ W, IsRiemannSolver f lam r V V' W →
      ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) → ∀ β : ℝ≥0, 0 < β → (β : ℝ) < μ →
      ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ₀ → (∀ x, ‖u₀ x - ū‖ ≤ δ₀) →
      ∀ θ, IsEquidistributed θ → ∀ u, IsGlimmLimit W μ θ u₀ u →
        ∃ ũ : ℝ → ℝ → Fin m → ℝ, (∀ t, ũ t =ᵐ[volume] u t) ∧ HasBVAlongCurves ũ β := by
  sorry

/-- 7.3 **Convergence of the whole family.** For data of small variation near `ū` with
`u₀ − ū` integrable, the Glimm approximations converge in `L¹_loc` as `h → 0`, for every
equidistributed sampling sequence, to one limit independent of the sequence. In the README the
limit is identified with the trajectory `S_t u₀` of the standard Riemann semigroup, which this
file does not name. -/
theorem tendsto_glimmApprox_semigroup (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧ ∃ δ > 0,
      ∀ W, IsRiemannSolver f lam r V V' W → ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ u₀ : ℝ → Fin m → ℝ, Integrable (fun x => u₀ x - ū) →
      eVariationOn u₀ univ ≤ ENNReal.ofReal δ → (∀ x, ‖u₀ x - ū‖ ≤ δ) →
      ∃ u : ℝ → ℝ → Fin m → ℝ, ∀ θ, IsEquidistributed θ → ∀ t, 0 ≤ t → ∀ R : ℝ,
        Tendsto (fun h => ∫⁻ x in Icc (-R) R, ‖glimmApprox W h (μ * h) θ u₀ t x - u t x‖ₑ)
          (𝓝[>] 0) (𝓝 0) := by
  sorry

/-- 7.4 **Riemann data.** For states `u_L, u_R ∈ V` and every
equidistributed sampling sequence, the Glimm approximations with datum `riemannData u_L u_R`
converge in `L¹_loc` at every time `t > 0` to the Riemann fan `W(x/t)` chosen by the solver. -/
theorem tendsto_glimmApprox_riemann (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U)
    (hfield : ∀ k, IsGenuinelyNonlinearOn lam r k U ∨ IsLinearlyDegenerateOn lam r k U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ V V', IsGlimmNeighbourhood f lam r U V V' ū ∧
      ∀ W, IsRiemannSolver f lam r V V' W → ∀ μ > 0, (∀ k, ∀ v ∈ V', μ * |lam k v| ≤ 1) →
      ∀ uL ∈ V, ∀ uR ∈ V, ∀ θ, IsEquidistributed θ → ∀ t > 0, ∀ R : ℝ,
        Tendsto (fun h => ∫⁻ x in Icc (-R) R,
          ‖glimmApprox W h (μ * h) θ (riemannData uL uR) t x - W uL uR (x / t)‖ₑ)
          (𝓝[>] 0) (𝓝 0) := by
  sorry

end Glimm

/-! ## §6.3 and Layer 8: entropy dissipation and Liu's condition -/

section Dissipation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 6.3 **Dissipation along a Hugoniot curve.** Along a `C¹` curve `H` of states joined to
`a = H 0` by jumps with speed `s ε` satisfying Rankine–Hugoniot, with `η` convex, if `s` is
nondecreasing on `[ε_b, 0]` then the jump to `H ε_b` dissipates:
`q(H ε_b) − q(a) − s(ε_b)(η(H ε_b) − η(a)) ≤ 0`. -/
theorem entropyDissipation_nonpos_of_monotone_speed {f : E → E} {η q : E → ℝ} {U : Set E}
    (hUo : IsOpen U) (hUc : Convex ℝ U) (hη : ConvexOn ℝ U η)
    (hpair : IsEntropyPair (fun _ : Fin 1 => f) U η (fun _ => q))
    {H : ℝ → E} {s : ℝ → ℝ} (hH : ContDiff ℝ 1 H) (hs : ContDiff ℝ 1 s) {εb : ℝ}
    (hεb : εb ≤ 0) (hHU : ∀ ε ∈ Icc εb 0, H ε ∈ U)
    (hRH : ∀ ε ∈ Icc εb 0, f (H ε) - f (H 0) = s ε • (H ε - H 0))
    (hmono : MonotoneOn s (Icc εb 0)) :
    q (H εb) - q (H 0) - s εb * (η (H εb) - η (H 0)) ≤ 0 := by
  sorry

/-- 8.1 The chord slope of a scalar flux from `a`, with the derivative at `ε = 0`; the speed of
the jump from `a` to `a + ε`. -/
def chordSlope (f : ℝ → ℝ) (a ε : ℝ) : ℝ := if ε = 0 then deriv f a else (f (a + ε) - f a) / ε

/-- 8.1 **Liu's condition E** for a jump at parameter `ε_b` on a Hugoniot branch with speeds
`s`: `s ε ≥ s ε_b` for every `ε` between `0` and `ε_b`. -/
def SatisfiesLiuE (s : ℝ → ℝ) (εb : ℝ) : Prop := ∀ ε ∈ uIcc 0 εb, s εb ≤ s ε

/-- 8.1 **Liu's condition E implies the entropy inequality**, in the case `m = 1` (the README
states it on a Hugoniot branch of a system). For a convex entropy
`η` with flux `q′ = η′ f′`, a jump from `a` to `b` satisfying Liu's condition E for the chord
slopes dissipates `η`. -/
theorem entropyDissipation_nonpos_of_liuE {f η q : ℝ → ℝ} (hf : ContDiff ℝ 2 f)
    (hη : ContDiff ℝ 2 η) (hconv : ConvexOn ℝ univ η)
    (hq : ∀ v, HasDerivAt q (deriv η v * deriv f v) v) {a b : ℝ}
    (hE : SatisfiesLiuE (chordSlope f a) (b - a)) :
    q b - q a - chordSlope f a (b - a) * (η b - η a) ≤ 0 := by
  sorry

/-- 8.2 **The scalar Riemann problem with a nonconvex flux.** For `f ∈ C²` the Riemann problem
has a self-similar entropy solution `W(x/t)`, with `W` nondecreasing if `u_L ≤ u_R` and
nonincreasing if `u_R ≤ u_L` (the README gives `W` by the convex or concave envelope). -/
theorem riemann_nonconvex {f : ℝ → ℝ} (hf : ContDiff ℝ 2 f) (uL uR : ℝ) :
    ∃ W : ℝ → ℝ, (uL ≤ uR → Monotone W) ∧ (uR ≤ uL → Antitone W) ∧
      ∀ T > 0, IsEntropySolution (E := ℝ) f (riemannData uL uR) T (fun t x => W (x / t)) := by
  sorry

end Dissipation

/-! ## Layer 9: vanishing viscosity -/

section Viscosity

variable {m : ℕ}

/-- 9.1 A **viscous solution** of `u_t + f(u)_x = ε u_xx` with states in `U`: smooth for `t > 0`,
with values in a compact subset of `U` there, solving the equation, with `u(t) → u₀` in `L¹_loc`
as `t → 0⁺`. -/
def IsViscousSolution (f : (Fin m → ℝ) → Fin m → ℝ) (U : Set (Fin m → ℝ)) (ε : ℝ)
    (u₀ : ℝ → Fin m → ℝ) (u : ℝ → ℝ → Fin m → ℝ) : Prop :=
  ContDiffOn ℝ ∞ (Function.uncurry u) (Ioi 0 ×ˢ univ) ∧
  (∃ K, IsCompact K ∧ K ⊆ U ∧ ∀ t > 0, ∀ x, u t x ∈ K) ∧
  (∀ t > 0, ∀ x, deriv (fun s => u s x) t + deriv (fun y => f (u t y)) x =
    ε • deriv (deriv (u t)) x) ∧
  ∀ R : ℝ, Tendsto (fun t => ∫⁻ x in Icc (-R) R, ‖u t x - u₀ x‖ₑ) (𝓝[>] 0) (𝓝 0)

variable {f : (Fin m → ℝ) → Fin m → ℝ} {U : Set (Fin m → ℝ)} {lam : Fin m → (Fin m → ℝ) → ℝ}
  {r : Fin m → (Fin m → ℝ) → Fin m → ℝ}

/-- 9.2 **Bianchini–Bressan: uniform bounds.** For a strictly hyperbolic smooth flux and data of
small variation near `ū`, the viscous solution exists for all times and every `ε > 0`, is unique,
has variation at most `C` times that of the datum, and two of them stay `L`-Lipschitz close in
`L¹`, uniformly in `ε`. (The README's time-continuity estimate is stated there only.) -/
theorem viscous_uniform_BV (hhyp : IsStrictlyHyperbolicOn f U lam r) (hf : ContDiffOn ℝ ∞ f U)
    {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ δ > 0, ∃ C L : ℝ≥0, ∀ ε > 0, ∀ u₀ v₀ : ℝ → Fin m → ℝ,
      eVariationOn u₀ univ ≤ ENNReal.ofReal δ → (∀ x, ‖u₀ x - ū‖ < δ) →
      eVariationOn v₀ univ ≤ ENNReal.ofReal δ → (∀ x, ‖v₀ x - ū‖ < δ) →
      ∃ u v : ℝ → ℝ → Fin m → ℝ, IsViscousSolution f U ε u₀ u ∧ IsViscousSolution f U ε v₀ v ∧
        (∀ u', IsViscousSolution f U ε u₀ u' → ∀ t > 0, u' t = u t) ∧
        (∀ t > 0, eVariationOn (u t) univ ≤ C * eVariationOn u₀ univ) ∧
        ∀ t > 0, ∫⁻ x, ‖u t x - v t x‖ₑ ≤ L * ∫⁻ x, ‖u₀ x - v₀ x‖ₑ := by
  sorry

/-- 9.3 **The vanishing viscosity limit** (conservation form). For data of small variation near
`ū`, the viscous solutions converge in `L¹_loc` at every time `t > 0` as `ε → 0` to a weak
solution. (The README also identifies the limit with the trajectory of the standard Riemann
semigroup and of the viscosity semigroup `S^v`; this file names neither.) -/
theorem tendsto_viscous_semigroup (hhyp : IsStrictlyHyperbolicOn f U lam r)
    (hf : ContDiffOn ℝ ∞ f U) {ū : Fin m → ℝ} (hū : ū ∈ U) :
    ∃ δ > 0, ∀ u₀ : ℝ → Fin m → ℝ, eVariationOn u₀ univ ≤ ENNReal.ofReal δ →
      (∀ x, ‖u₀ x - ū‖ < δ) → ∃ u : ℝ → ℝ → Fin m → ℝ, IsWeakConservationLaw f u₀ u ∧
        ∀ uv : ℝ → ℝ → ℝ → Fin m → ℝ, (∀ ε > 0, IsViscousSolution f U ε u₀ (uv ε)) →
          ∀ t, 0 < t → ∀ R : ℝ,
            Tendsto (fun ε => ∫⁻ x in Icc (-R) R, ‖uv ε t x - u t x‖ₑ) (𝓝[>] 0) (𝓝 0) := by
  sorry

end Viscosity

/-! ## Layer 10: hyperbolic–parabolic systems -/

section HyperbolicParabolic

variable {N n : ℕ}

/-- 10.2 **The Shizuta–Kawashima equivalence** (the first and third of the README's equivalent
conditions). For `A⁰` positive definite,
symmetric `Aʲ` and positive semidefinite `B(ω) = Σ ω_j ω_l B_{jl}`: no eigenvector of
`(A⁰)⁻¹A(ω)` lies in the kernel of `B(ω)` exactly when every eigenvalue `ν` of
`−(A⁰)⁻¹(i A(ξ) + B(ξ))` has `Re ν ≤ −c|ξ|²/(1 + |ξ|²)`. -/
theorem shizutaKawashima_iff (A0 : Matrix (Fin N) (Fin N) ℝ) (hA0 : A0.PosDef)
    (A : Fin n → Matrix (Fin N) (Fin N) ℝ) (hA : ∀ j, (A j).IsSymm)
    (B : Fin n → Fin n → Matrix (Fin N) (Fin N) ℝ)
    (hB : ∀ σ : Fin n → ℝ, (∑ j, ∑ l, (σ j * σ l) • B j l).PosSemidef) :
    (∀ σ : Fin n → ℝ, σ ≠ 0 → ∀ φ : Fin N → ℝ, φ ≠ 0 →
        (∑ j, ∑ l, (σ j * σ l) • B j l).mulVec φ = 0 →
          ∀ μ : ℝ, (μ • A0 + ∑ j, σ j • A j).mulVec φ ≠ 0) ↔
      ∃ c > 0, ∀ ξ : Fin n → ℝ, ∀ ν : ℂ,
        Module.End.HasEigenvalue (Matrix.toLin' (-((A0.map Complex.ofReal)⁻¹ *
          (Complex.I • ∑ j, (ξ j : ℂ) • (A j).map Complex.ofReal +
            ∑ j, ∑ l, ((ξ j * ξ l : ℝ) : ℂ) • (B j l).map Complex.ofReal)))) ν →
        ν.re ≤ -c * (∑ j, ξ j ^ 2) / (1 + ∑ j, ξ j ^ 2) := by
  sorry

/-- 10.5 **Viscous profiles of scalar laws.** For `u_t + f(u)_x = ε u_xx`, a travelling wave
`Φ(x − st)` from `u_L` to `u_R ≠ u_L` exists exactly when `s` is the Rankine–Hugoniot speed and
Oleinik's condition E holds strictly. -/
theorem exists_viscousProfile_iff {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f) {ε : ℝ} (hε : 0 < ε)
    {uL uR s : ℝ} (hne : uL ≠ uR) :
    (∃ Φ : ℝ → ℝ, ContDiff ℝ 2 Φ ∧ Tendsto Φ atBot (𝓝 uL) ∧ Tendsto Φ atTop (𝓝 uR) ∧
        ∀ y, ε * deriv (deriv Φ) y = deriv (fun y => f (Φ y)) y - s * deriv Φ y) ↔
      f uR - f uL = s * (uR - uL) ∧
        ∀ k, min uL uR < k → k < max uL uR → s < (f k - f uL) / (k - uL) := by
  sorry

end HyperbolicParabolic

/-! ## Layer 11: balance laws and relaxation -/

/-- 11.2 **Linear stability of the Jin–Xin relaxation.** For `f(u) = bu`, every root `ν` of
`εν² + ν + εaξ² + ibξ = 0` has `Re ν ≤ 0` for every `ξ` exactly under the subcharacteristic
condition `b² ≤ a`. A sanity check on the roots of one quadratic, the computation behind the
linear-stability bullet of §11.2. -/
theorem jinXin_dispersion_re_nonpos_iff {ε a b : ℝ} (hε : 0 < ε) (ha : 0 < a) :
    (∀ ξ : ℝ, ∀ ν : ℂ, (ε : ℂ) * ν ^ 2 + ν + ((ε * a * ξ ^ 2 : ℝ) : ℂ) +
        Complex.I * ((b * ξ : ℝ) : ℂ) = 0 → ν.re ≤ 0) ↔ b ^ 2 ≤ a := by
  sorry

/-! ## §11.4: the damped p-system in `H²`, on the Sobolev norms of CompressibleEulerEquations -/

section SobolevTargets

local notation "𝔼" n:max => EuclideanSpace ℝ (Fin n)

variable {n : ℕ}

/-- Copied verbatim from the roadmap CompressibleEulerEquations, §4.1: weak derivatives `∂^α u`. -/
def IsWeakDerivFamily (k : ℕ) (u : 𝔼 n → ℝ) (g : (Fin n → ℕ) → 𝔼 n → ℝ) : Prop :=
  g 0 = u ∧ ∀ (α : Fin n → ℕ) (i : Fin n), ∑ j, α j < k →
    TauCeti.HasWeakLineDerivOn volume ⊤ (g α) (g (α + Pi.single i 1))
      (EuclideanSpace.single i 1)

/-- Copied verbatim from the roadmap CompressibleEulerEquations, §4.1: the squared `Hᵏ` norm. -/
noncomputable def sobolevNormSq (F : Set (𝔼 n)) (k : ℕ) (u : 𝔼 n → ℝ) : ℝ≥0∞ :=
  ⨅ (g : (Fin n → ℕ) → 𝔼 n → ℝ) (_ : IsWeakDerivFamily k u g),
    ∑ m ∈ Finset.range (k + 1), ∑ α ∈ Finset.Nat.antidiagonalTuple n m,
      ∫⁻ x in F, ‖g α x‖ₑ ^ 2

/-- Copied verbatim from the roadmap CompressibleEulerEquations, §4.1: `Hᵏ` norms into `ℝ^N`. -/
noncomputable def sobolevNormSqVec {N : ℕ} (F : Set (𝔼 n)) (k : ℕ) (u : 𝔼 n → Fin N → ℝ) :
    ℝ≥0∞ :=
  ∑ j, sobolevNormSq F k (fun x => u x j)

/-- Copied verbatim from the roadmap CompressibleEulerEquations, §4.1: `U − Ū ∈ C(I; Hᵏ)`. -/
def IsContinuousIn {V : Type*} [AddCommGroup V] (ν : (𝔼 n → V) → ℝ≥0∞) (I : Set ℝ) (Ū : V)
    (U : ℝ × 𝔼 n → V) : Prop :=
  (∀ t ∈ I, ν (fun x => U (t, x) - Ū) < ⊤) ∧
    ∀ t ∈ I, Tendsto (fun t' => ν (fun x => U (t', x) - U (t, x))) (𝓝[I] t) (𝓝 0)

/-- The space derivative `∂ᵢ` of a space-time function, at `q = (t, x)`. -/
noncomputable def spaceDeriv (g : ℝ × 𝔼 n → ℝ) (i : Fin n) (q : ℝ × 𝔼 n) : ℝ :=
  fderiv ℝ (fun y => g (q.1, y)) q.2 (EuclideanSpace.single i 1)

/-- The time derivative `∂ₜ` of a space-time function, at `q = (t, x)`. -/
noncomputable def timeDeriv (g : ℝ × 𝔼 n → ℝ) (q : ℝ × 𝔼 n) : ℝ :=
  deriv (fun s => g (s, q.2)) q.1

/-- 10.4 A **classical solution** `(ρ, v, θ)` on `[0, ∞) × ℝ³` of the Navier–Stokes–Fourier system
in the non-conservative form of the README's route: `C²` up to `t = 0`, with `ρ, θ > 0`. -/
def IsNSFSolution (R cv μ lam κ : ℝ) (ρ₀ θ₀ : 𝔼 3 → ℝ) (v₀ : 𝔼 3 → Fin 3 → ℝ)
    (ρ θ : ℝ × 𝔼 3 → ℝ) (v : ℝ × 𝔼 3 → Fin 3 → ℝ) : Prop :=
  ContDiffOn ℝ 2 ρ (Ici 0 ×ˢ univ) ∧ ContDiffOn ℝ 2 θ (Ici 0 ×ˢ univ) ∧
    ContDiffOn ℝ 2 v (Ici 0 ×ˢ univ) ∧
    (∀ x, ρ (0, x) = ρ₀ x ∧ v (0, x) = v₀ x ∧ θ (0, x) = θ₀ x) ∧
    ∀ q : ℝ × 𝔼 3, 0 ≤ q.1 → 0 < ρ q ∧ 0 < θ q ∧ (0 < q.1 →
      let vi := fun (i : Fin 3) (q' : ℝ × 𝔼 3) => v q' i
      let dv := fun q' => ∑ j, spaceDeriv (vi j) j q'
      timeDeriv ρ q + ∑ j, v q j * spaceDeriv ρ j q + ρ q * dv q = 0 ∧
      (∀ i, ρ q * (timeDeriv (vi i) q + ∑ j, v q j * spaceDeriv (vi i) j q) +
          spaceDeriv (fun q' => R * ρ q' * θ q') i q =
        μ * ∑ j, spaceDeriv (spaceDeriv (vi i) j) j q + (μ + lam) * spaceDeriv dv i q) ∧
      ρ q * cv * (timeDeriv θ q + ∑ j, v q j * spaceDeriv θ j q) + R * ρ q * θ q * dv q =
        κ * ∑ j, spaceDeriv (spaceDeriv θ j) j q +
          μ / 2 * ∑ i, ∑ j, (spaceDeriv (vi j) i q + spaceDeriv (vi i) j q) ^ 2 + lam * dv q ^ 2)

/-- 10.4 **Matsumura–Nishida**, existence for smooth data in every `Hᵏ`, small in `H³` (the README
states it for data in `H³`, with uniqueness and the decay rate). -/
theorem exists_global_navierStokesFourier {R cv μ lam κ : ℝ} (hR : 0 < R) (hcv : 0 < cv)
    (hμ : 0 < μ) (hlam : 0 ≤ 2 * μ + 3 * lam) (hκ : 0 < κ) {ρbar θbar : ℝ} (hρ : 0 < ρbar)
    (hθ : 0 < θbar) :
    ∃ δ > 0, ∀ (ρ₀ θ₀ : 𝔼 3 → ℝ) (v₀ : 𝔼 3 → Fin 3 → ℝ), ContDiff ℝ ∞ ρ₀ → ContDiff ℝ ∞ θ₀ →
      ContDiff ℝ ∞ v₀ →
      (∀ k, sobolevNormSq univ k (fun x => ρ₀ x - ρbar) < ⊤ ∧ sobolevNormSqVec univ k v₀ < ⊤ ∧
        sobolevNormSq univ k (fun x => θ₀ x - θbar) < ⊤) →
      sobolevNormSq univ 3 (fun x => ρ₀ x - ρbar) + sobolevNormSqVec univ 3 v₀ +
          sobolevNormSq univ 3 (fun x => θ₀ x - θbar) ≤ ENNReal.ofReal δ ^ 2 →
      ∃ ρ θ v, IsNSFSolution R cv μ lam κ ρ₀ θ₀ v₀ ρ θ v ∧
        IsContinuousIn (sobolevNormSq univ 3) (Ici 0) ρbar ρ ∧
        IsContinuousIn (sobolevNormSqVec univ 3) (Ici 0) 0 v ∧
        IsContinuousIn (sobolevNormSq univ 3) (Ici 0) θbar θ := by
  sorry

/-- 11.4 A **classical solution** `U = (v, u)` on `[0, ∞) × ℝ` of the damped p-system
`v_t − u_x = 0`, `u_t + p(v)_x = −αu` with datum `U₀`: `C¹` up to `t = 0`, with `v > 0`. -/
def IsDampedPSolution (p : ℝ → ℝ) (α : ℝ) (U₀ : 𝔼 1 → Fin 2 → ℝ) (U : ℝ × 𝔼 1 → Fin 2 → ℝ) :
    Prop :=
  ContDiffOn ℝ 1 U (Ici 0 ×ˢ univ) ∧ (∀ q ∈ Ici (0 : ℝ) ×ˢ (univ : Set (𝔼 1)), 0 < U q 0) ∧
    (∀ x, U (0, x) = U₀ x) ∧ ∀ q ∈ Ici (0 : ℝ) ×ˢ (univ : Set (𝔼 1)),
      fderivWithin ℝ U (Ici 0 ×ˢ univ) q (1, 0) 0 -
          fderivWithin ℝ U (Ici 0 ×ˢ univ) q (0, EuclideanSpace.single 0 1) 1 = 0 ∧
        fderivWithin ℝ U (Ici 0 ×ˢ univ) q (1, 0) 1 + deriv p (U q 0) *
          fderivWithin ℝ U (Ici 0 ×ˢ univ) q (0, EuclideanSpace.single 0 1) 0 = -α * U q 1

/-- 11.4 **Global smooth solutions near rest** (`α > 0`, `p′ < 0`): continuous data with
`‖(v₀ − v̄, u₀)‖_{H²} ≤ δ` have a unique global classical solution in `C([0, ∞); H²)` with
`∫₀^∞ ‖u(τ)‖²_{H²} dτ < ∞` (the bound on `v_x` is in the README only). -/
theorem exists_global_dampedPSystem {p : ℝ → ℝ} (hp : ContDiffOn ℝ ∞ p (Ioi 0))
    (hp' : ∀ v > 0, deriv p v < 0) {α : ℝ} (hα : 0 < α) {vbar : ℝ} (hvbar : 0 < vbar) :
    ∃ δ > 0, ∀ U₀ : 𝔼 1 → Fin 2 → ℝ, Continuous U₀ →
      sobolevNormSqVec univ 2 (fun x => U₀ x - ![vbar, 0]) ≤ ENNReal.ofReal δ ^ 2 →
      ∃ U, IsDampedPSolution p α U₀ U ∧
        IsContinuousIn (sobolevNormSqVec univ 2) (Ici 0) ![vbar, 0] U ∧
        ∫⁻ t in Ioi 0, sobolevNormSq univ 2 (fun x => U (t, x) 1) < ⊤ ∧
        ∀ U', IsDampedPSolution p α U₀ U' →
          IsContinuousIn (sobolevNormSqVec univ 2) (Ici 0) ![vbar, 0] U' →
            EqOn U' U (Ici 0 ×ˢ univ) := by
  sorry

end SobolevTargets

end TauCetiRoadmap.HyperbolicSystemsOfConservationLaws

end

end

/-! ### Supplier declarations named in the README's contracts -/

#check @ODE.exists_contDiffOn_localFlow
#check @TauCeti.entropyFluxPotential
#check @TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le
#check @TauCeti.lintegral_enorm_comp_add_sub_le_mul_totalVariationOn
#check @TauCeti.heatKernel
#check @TauCeti.norm_heatKernel_convolution_le
#check @ContDiffAt.isSymmSndFDerivAt
#check @HasStrictFDerivAt.to_localInverse
#check @HasStrictFDerivAt.implicitFunction
#check @fderiv
#check @ContDiffOn
#check @LipschitzWith
#check @MeasureTheory.tendsto_integral_of_dominated_convergence
#check @MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg
#check @norm_le_gronwallBound_of_norm_deriv_right_le
#check @ContractingWith.fixedPoint
#check @intervalIntegral.integral_hasDerivAt_right
#check @Matrix.IsDiag
#check @Matrix.PosDef
#check @Matrix.IsHermitian
#check @BoundedContinuousFunction.arzela_ascoli
#check @LowerSemicontinuous
#check @UpperSemicontinuous
#check @eVariationOn
#check @ProbabilityTheory.strong_law_ae
#check @MeasureTheory.Measure.infinitePi
#check @ConvexOn
#check @ConcaveOn
#check @StrongConvexOn
#check @TauCeti.HasWeakLineDerivOn
