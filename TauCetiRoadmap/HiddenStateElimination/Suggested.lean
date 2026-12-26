module

public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.Normed.Algebra.Exponential
public import Mathlib.Analysis.Normed.Operator.Prod
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import TauCeti.Analysis.LaplaceTransform.Basic
public import TauCeti.LinearAlgebra.Matrix.Trace.Partial

/-!
# Hidden-state elimination and memory kernels: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

Every theorem below is a target, stated with `sorry`; the definitions have real bodies.
Each name is the name `README.md` uses for the same statement.

* Layer 1 (§§1.1–1.2): `hidden_variation_of_constants`, `visible_memory_equation`,
  `visible_history_eq_iff_source_eq` and the finite cutoff `source_eq_zero_iff_lt_finrank`.
* Layer 2 (§§2.1–2.2): `hidden_continuous_elimination`, `visible_continuous_memory_equation`,
  `transformed_visible_equation`, `LaplaceBridge.hasLaplace_bounded_exp_comp` and the
  transformed trajectory equation `transformed_trajectory_equation`.
* Layer 3 (§3.1): `irrelevant_part_decomposition`, `density_discrete_memory_equation` and the
  density-matrix memory equation `density_memory_equation`.

Matrices carry the entrywise sup norm (`Matrix.normedAddCommGroup`), installed locally; every
norm on a finite-dimensional space is equivalent, so nothing depends on the choice.

Not stated here: the two finite models of §3.2 are explicit computations with fixed
two-qubit matrices and are recorded in the README as Checks; `RJ = I` closes by `simp` from
`Matrix.partialTraceRight_kronecker` and is a Check, not a target.
-/

@[expose] public section

namespace TauCetiRoadmap.HiddenStateElimination

open scoped BigOperators Kronecker

section Discrete

variable {R X Y : Type*} [Semiring R]
  [AddCommMonoid X] [Module R X] [AddCommMonoid Y] [Module R Y]

/-- The hidden propagation from the visible state at time `j` to time `n` (§1.1). -/
def hiddenHistory (c : X →ₗ[R] Y) (d : Module.End R Y) (x : ℕ → X) (n : ℕ) : Y :=
  ∑ j ∈ Finset.range n, (d ^ (n - 1 - j)) (c (x j))

/-- The kernel `Kₖ = b dᵏ c` at lag `k`, where `k` counts steps spent inside the hidden
sector (§1.1). -/
def memoryKernel (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y) (k : ℕ) :
    Module.End R X :=
  b.comp ((d ^ k).comp c)

/-- The visible forcing `Iₙ = b dⁿ y₀` carried by the initial hidden state (§1.1). -/
def initialSource (b : Y →ₗ[R] X) (d : Module.End R Y) (y₀ : Y) (n : ℕ) : X :=
  b ((d ^ n) y₀)

/-- §1.1: the hidden recurrence unrolled. -/
theorem hidden_variation_of_constants
    (c : X →ₗ[R] Y) (d : Module.End R Y) (x : ℕ → X) (y : ℕ → Y)
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n)) (n : ℕ) :
    y n = (d ^ n) (y 0) + hiddenHistory c d x n := by
  sorry

/-- §1.1: exact discrete elimination of the hidden block. -/
theorem visible_memory_equation
    (a : Module.End R X) (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y)
    (x : ℕ → X) (y : ℕ → Y)
    (hx : ∀ n, x (n + 1) = a (x n) + b (y n))
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n)) (n : ℕ) :
    x (n + 1) = a (x n) + initialSource b d (y 0) n +
      ∑ j ∈ Finset.range n, memoryKernel b c d (n - 1 - j) (x j) := by
  sorry

/-- §1.2: with equal initial visible states and `X` cancellative, the visible histories agree
exactly when the two initial-source sequences agree. -/
theorem visible_history_eq_iff_source_eq [IsCancelAdd X]
    (a : Module.End R X) (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y)
    (x x' : ℕ → X) (y y' : ℕ → Y) (h0 : x 0 = x' 0)
    (hx : ∀ n, x (n + 1) = a (x n) + b (y n))
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n))
    (hx' : ∀ n, x' (n + 1) = a (x' n) + b (y' n))
    (hy' : ∀ n, y' (n + 1) = c (x' n) + d (y' n)) :
    (∀ n, x n = x' n) ↔ ∀ n, initialSource b d (y 0) n = initialSource b d (y' 0) n := by
  sorry

end Discrete

/-- §1.2: the finite cutoff. Over a field with `Y` finite-dimensional, the initial source
vanishes at every step as soon as it vanishes at the steps `k < dim Y`. -/
theorem source_eq_zero_iff_lt_finrank {K X Y : Type*} [Field K]
    [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y] [FiniteDimensional K Y]
    (b : Y →ₗ[K] X) (d : Module.End K Y) (y : Y) :
    (∀ k, b ((d ^ k) y) = 0) ↔ ∀ k < Module.finrank K Y, b ((d ^ k) y) = 0 := by
  sorry

section TransformedSystem

variable {S E F : Type*} [Ring S] [AddCommGroup E] [Module S E] [AddCommGroup F] [Module S F]

/-- §2.2, the algebra: eliminate the hidden equation using a left inverse `k` of the hidden
block. Here `a` and `d` stand for the shifted blocks `zI − a` and `zI − d` of the README. -/
theorem transformed_visible_equation
    (a : Module.End S E) (b : F →ₗ[S] E) (c : E →ₗ[S] F)
    (d k : Module.End S F) (hk : k.comp d = LinearMap.id)
    (x x₀ : E) (y y₀ : F) (hx : a x - b y = x₀) (hy : d y - c x = y₀) :
    (a - b.comp (k.comp c)) x = x₀ + b (k y₀) := by
  sorry

end TransformedSystem

section Continuous

open NormedSpace MeasureTheory

variable {U V : Type*}
  [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- §2.1: variation of constants for the hidden equation. -/
theorem hidden_continuous_elimination (c : U →L[ℝ] V) (d : V →L[ℝ] V)
    (x : ℝ → U) (y : ℝ → V) (hx : Continuous x)
    (hy : ∀ t, HasDerivAt y (c (x t) + d (y t)) t) (t : ℝ) :
    y t = exp (t • d) (y 0) + ∫ s in (0 : ℝ)..t, exp ((t - s) • d) (c (x s)) := by
  sorry

/-- §2.1: the visible equation with its memory kernel `u ↦ b exp(ud) c` and initial source.
Continuity of `x` follows from `hx`, so it is not assumed. -/
theorem visible_continuous_memory_equation [CompleteSpace U]
    (a : U →L[ℝ] U) (b : V →L[ℝ] U) (c : U →L[ℝ] V) (d : V →L[ℝ] V)
    (x : ℝ → U) (y : ℝ → V)
    (hx : ∀ t, HasDerivAt x (a (x t) + b (y t)) t)
    (hy : ∀ t, HasDerivAt y (c (x t) + d (y t)) t) (t : ℝ) :
    HasDerivAt x
      (a (x t) + b (exp (t • d) (y 0)) +
        ∫ s in (0 : ℝ)..t, b (exp ((t - s) • d) (c (x s)))) t := by
  sorry

end Continuous

section Transform

open NormedSpace TauCeti

variable {U V : Type*}
  [NormedAddCommGroup U] [NormedSpace ℂ U] [CompleteSpace U]
  [NormedAddCommGroup V] [NormedSpace ℂ V] [CompleteSpace V]

/-- §2.2: the transformed trajectory equation. With `G` the block operator on `U × V`, both
trajectories have Laplace transforms on `Re z > ‖G‖`, and there the visible transform solves
`(zI − a − b(zI − d)⁻¹c) x̂(z) = x₀ + b(zI − d)⁻¹ y₀`. -/
theorem transformed_trajectory_equation
    (a : U →L[ℂ] U) (b : V →L[ℂ] U) (c : U →L[ℂ] V) (d : V →L[ℂ] V)
    (x : ℝ → U) (y : ℝ → V)
    (hx : ∀ t, HasDerivAt x (a (x t) + b (y t)) t)
    (hy : ∀ t, HasDerivAt y (c (x t) + d (y t)) t)
    {z : ℂ} (hz : ‖(a.coprod b).prod (c.coprod d)‖ < z.re) :
    ∃ (xh : U) (yh : V), HasLaplace x z xh ∧ HasLaplace y z yh ∧
      (z • ContinuousLinearMap.id ℂ U - a - b.comp ((_root_.resolvent d z).comp c)) xh =
        x 0 + b (_root_.resolvent d z (y 0)) := by
  sorry

end Transform

namespace LaplaceBridge

open NormedSpace TauCeti

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]

/-- §2.2: the transform of the kernel. For bounded `D` and `‖D‖ < Re z`, the operator-valued
Laplace integral of `B exp(tD) C` converges in operator norm and equals `B (zI − D)⁻¹ C`. -/
theorem hasLaplace_bounded_exp_comp
    {Y F : Type*} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]
    (D : X →L[ℂ] X) (C : Y →L[ℂ] X) (B : X →L[ℂ] F)
    {z : ℂ} (hz : ‖D‖ < z.re) :
    HasLaplace (fun t : ℝ ↦ (B.comp (exp ((t : ℂ) • D))).comp C) z
      ((B.comp (_root_.resolvent D z)).comp C) := by
  sorry

end LaplaceBridge

section Density

open Matrix NormedSpace

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- The partial trace over the environment, `R`, as a linear map (Conventions). -/
def traceEnv : Matrix (m × n) (m × n) ℂ →ₗ[ℂ] Matrix m m ℂ where
  toFun := partialTraceRight
  map_add' := partialTraceRight_add
  map_smul' c Y := partialTraceRight_smul c Y

/-- `J(σ) = σ ⊗ τ` for a fixed reference environment state `τ` (Conventions). -/
def attachRef (τ : Matrix n n ℂ) : Matrix m m ℂ →ₗ[ℂ] Matrix (m × n) (m × n) ℂ where
  toFun σ := σ ⊗ₖ τ
  map_add' σ σ' := add_kronecker σ σ' τ
  map_smul' c σ := smul_kronecker c σ τ

/-- `Q = I − JR` (Conventions). -/
def irrelevantProj (τ : Matrix n n ℂ) : Module.End ℂ (Matrix (m × n) (m × n) ℂ) :=
  1 - (attachRef τ).comp traceEnv

/-- The Liouville generator `Lρ = −i[H, ρ]` (ℏ = 1). -/
def liouvillian (H : Matrix (m × n) (m × n) ℂ) : Module.End ℂ (Matrix (m × n) (m × n) ℂ) :=
  -Complex.I • (LinearMap.mulLeft ℂ H - LinearMap.mulRight ℂ H)

/-- A complex-linear map between finite-dimensional complex normed spaces, viewed as a
continuous real-linear map (for real time derivatives). -/
noncomputable def realCLM {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [FiniteDimensional ℝ E] [NormedAddCommGroup F] [NormedSpace ℂ F]
    (f : E →ₗ[ℂ] F) : E →L[ℝ] F :=
  LinearMap.toContinuousLinearMap (f.restrictScalars ℝ)

/-- §3.1: the irrelevant part splits into the initial correlation and the difference between
the actual and the reference environment marginals. -/
theorem irrelevant_part_decomposition (ρ : Matrix (m × n) (m × n) ℂ) (ρE τ : Matrix n n ℂ) :
    irrelevantProj τ ρ =
      (ρ - partialTraceRight ρ ⊗ₖ ρE) + partialTraceRight ρ ⊗ₖ (ρE - τ) := by
  sorry

/-- §3.1, discrete form: for a fixed update `Φ` of the joint matrices, the visible marginal obeys
the §1.1 equation with blocks `RΦJ`, `RΦQ`, `QΦJ`, `QΦQ`. -/
theorem density_discrete_memory_equation (Φ : Module.End ℂ (Matrix (m × n) (m × n) ℂ))
    (τ : Matrix n n ℂ) (hτ : τ.trace = 1) (ρ : ℕ → Matrix (m × n) (m × n) ℂ)
    (hρ : ∀ k, ρ (k + 1) = Φ (ρ k)) (k : ℕ) :
    let Q := irrelevantProj (m := m) τ
    traceEnv (ρ (k + 1)) = traceEnv (Φ (attachRef τ (traceEnv (ρ k)))) +
      traceEnv (Φ (Q (((Q * Φ * Q) ^ k) (Q (ρ 0))))) +
      ∑ j ∈ Finset.range k, traceEnv (Φ (Q (((Q * Φ * Q) ^ (k - 1 - j))
        (Q (Φ (attachRef τ (traceEnv (ρ j)))))))) := by
  sorry

/-- §3.1: the density-matrix memory equation. For `ρ′ = Lρ` with any matrix `H` and
`Tr τ = 1`, the visible marginal `ρ_W = Rρ` satisfies
`ρ_W′(t) = RLJ ρ_W(t) + RLQ exp(t QLQ) Qρ₀ + ∫₀ᵗ RLQ exp((t−s) QLQ) QLJ ρ_W(s) ds`. -/
theorem density_memory_equation (H : Matrix (m × n) (m × n) ℂ) (τ : Matrix n n ℂ)
    (hτ : τ.trace = 1) (ρ : ℝ → Matrix (m × n) (m × n) ℂ)
    (hρ : ∀ t, HasDerivAt ρ (liouvillian H (ρ t)) t) (t : ℝ) :
    let R := realCLM (traceEnv (m := m) (n := n))
    let J := realCLM (attachRef (m := m) τ)
    let L := realCLM (liouvillian H)
    let Q := realCLM (irrelevantProj (m := m) τ)
    HasDerivAt (fun s ↦ R (ρ s))
      (R (L (J (R (ρ t)))) + R (L (Q (exp (t • (Q ∘L L ∘L Q)) (Q (ρ 0))))) +
        ∫ s in (0 : ℝ)..t,
          R (L (Q (exp ((t - s) • (Q ∘L L ∘L Q)) (Q (L (J (R (ρ s))))))))) t := by
  sorry

end Density

end TauCetiRoadmap.HiddenStateElimination

end
