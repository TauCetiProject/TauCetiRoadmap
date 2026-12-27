import Mathlib
import TauCeti.Analysis.Convex.FenchelRockafellar
import TauCeti.Data.Matrix.EntropicTransport
import TauCeti.InformationTheory.KullbackLeibler.Projection
import TauCeti.InformationTheory.KullbackLeibler.Variational
import TauCeti.MeasureTheory.Function.Lusin
import TauCeti.MeasureTheory.Measure.LowerSemicontinuousLintegral
import TauCeti.MeasureTheory.OptimalTransport.Compactness
import TauCeti.MeasureTheory.OptimalTransport.Cost.Basic
import TauCeti.MeasureTheory.OptimalTransport.Cost.BoundedBelow
import TauCeti.MeasureTheory.OptimalTransport.Coupling
import TauCeti.MeasureTheory.OptimalTransport.Duality.Basic
import TauCeti.MeasureTheory.OptimalTransport.Entropic.Basic
import TauCeti.MeasureTheory.OptimalTransport.Entropic.Duality
import TauCeti.MeasureTheory.OptimalTransport.Entropic.Dynamic
import TauCeti.MeasureTheory.OptimalTransport.Entropic.ZeroTemperature
import TauCeti.MeasureTheory.OptimalTransport.ProportionalFitting
import TauCeti.MeasureTheory.OptimalTransport.Stability
import TauCeti.Topology.Semicontinuity.GammaConvergence
import TauCeti.MeasureTheory.OptimalTransport.Wasserstein.Basic
import TauCeti.Probability.Process.EmpiricalMeasure
import TauCeti.Analysis.Convex.Polyhedron.Extreme
import TauCetiRoadmap.FirstOrderOptimization.Suggested

/-!
# Regularized optimal transport: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's definitions and
headline results against the pinned Mathlib and Tau Ceti: every statement is a `sorry`-bodied
theorem and every definition has a real body. It is not an exhaustive list of targets.

The hypotheses on the penalty function `h : ℝ → ℝ` are carried separately, as `variable`s
included theorem by theorem; no predicate bundles them. The README's least-penalty optimal plan
`π°` is written `πₘ`, as `°` is not an identifier character.

The carriers are Mathlib's `InformationTheory.klDiv` and `InformationTheory.klFun`, measures with
`Measure.rnDeriv`, `Measure.map`, `Measure.prod`, `Measure.withDensity`, `Measure.support`,
`ProbabilityMeasure` with
its weak topology, `EReal`, and `SimpleGraph.ConnectedComponent`; and
Tau Ceti's couplings `TauCeti.IsCoupling` and `TauCeti.Coupling`, the signed interface
`TauCeti.IntegrableSplitLowerBound`, `TauCeti.planCostBddBelow` and
`TauCeti.transportCostBddBelow`, `TauCeti.transportCost`, optimal couplings
`TauCeti.IsOptimalCoupling`, the dual value `TauCeti.kantorovichDualValue`, the entropic
`TauCeti.entropicTransportCost` and `TauCeti.entropicDualValue`, the dynamic
`TauCeti.dynamicSchroedingerValue`, the finite matrices `Matrix.transportPolytope`,
proportional fitting `MeasureTheory.Measure.fitLaw` and
`MeasureTheory.Measure.proportionalFitting`, and Γ-convergence `TauCeti.TendstoGamma`.

Layers 8–12, §3.5 and §§5.5–5.7 add Mathlib's conditional measure `ProbabilityTheory.cond`,
`essInf`, `StrongConvexOn`, `Metric.diam`, `Metric.infDist`, `Metric.hausdorffDist`,
`convexHull` and `Set.extremePoints`, `ProbabilityTheory.variance`,
`ProbabilityTheory.HasSubgaussianMGF`, `Measure.pi`, `MeasureTheory.Lp`, `eLpNorm`,
`SignedMeasure.totalVariation`, `EuclideanSpace` and `WithLp` (the Euclidean metric of `E × E`,
the metric `(d_X^p + d_Y^p)^{1/p}` of §10.1, and the Hilbert space `WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)`
of §9.1), `LipschitzWith`, `HasFDerivAt` and `HasGradientAt`; Tau Ceti's Wasserstein distance
`TauCeti.wassersteinEDist`, the empirical measure `TauCeti.Probability.empiricalMeasureOfFintype`
and the polyhedra `TauCeti.polyhedron`; and `LipschitzSmoothWith` and `gradientDescent` from the
roadmap file `TauCetiRoadmap.FirstOrderOptimization.Suggested`, which is imported. The README's
proof suppliers of these sections (`TauCeti.Probability.efronStein`, McDiarmid's inequality,
`TauCeti.finite_extremePoints_polyhedron`, `IsCompact.convexHull_extremePoints`) occur in no
statement and are not imported.
-/

open MeasureTheory InformationTheory Set Filter TauCeti
open scoped ENNReal NNReal Topology

noncomputable section

namespace TauCetiRoadmap.RegularizedOptimalTransport

/-! ## Pinned conventions -/

section Definitions

variable {Ω X Y : Type*} [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace Y]

open scoped Classical in
/-- Pinned conventions, §0.2. The penalty functional, the README's body verbatim: when `π ≪ P`,
the integral of the positive part of `h (dπ/dP)` minus the integral of its negative part, with
the truncated subtraction of `ℝ≥0∞` (`-h (…)` elaborates as `-(h (…))`); `∞` otherwise. For
probability measures and a penalty function the subtraction is exact (Jensen's inequality,
`lintegral_ofReal_neg_le`); for other measures the value is junk. -/
def densityPenalty (h : ℝ → ℝ) (π P : Measure Ω) : ℝ≥0∞ :=
  if π ≪ P then
    ∫⁻ z, ENNReal.ofReal (h (π.rnDeriv P z).toReal) ∂P -
      ∫⁻ z, ENNReal.ofReal (-h (π.rnDeriv P z).toReal) ∂P
  else ∞

/-- Pinned conventions, §0.1. The conjugate `h*(s) = sup_{t ≥ 0} (s t - h t)`, a real supremum. -/
def penaltyConj (h : ℝ → ℝ) (s : ℝ) : ℝ :=
  ⨆ t : Set.Ici (0 : ℝ), s * t - h t

/-- Pinned conventions, §0.1. The derivative `(h*)'` of the conjugate. -/
def penaltyConjDeriv (h : ℝ → ℝ) : ℝ → ℝ :=
  deriv (penaltyConj h)

/-- Pinned conventions, §0.1. The quadratic penalty function `(t - 1)²/2`. -/
def quadPenalty (t : ℝ) : ℝ :=
  (t - 1) ^ 2 / 2

/-- Pinned conventions, §0.1. The power penalty function
`(t^p - 1 - p (t - 1))/(p (p - 1))` with the real power. -/
def powPenalty (p : ℝ) (t : ℝ) : ℝ :=
  (t ^ p - 1 - p * (t - 1)) / (p * (p - 1))

/-- Pinned conventions, §1.1. The regularized transport cost
`⨅ π, ∫ c dπ + ε * densityPenalty h π P` in `EReal`, the README's body verbatim (Lean coerces `ε`
through `ℝ≥0∞`); at `ε = 0` the penalty term is `0 * ⊤ = 0`. -/
def regularizedTransportCost (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → EReal) (μ : Measure X)
    (ν : Measure Y) (P : Measure (X × Y)) (lb : IntegrableSplitLowerBound c μ ν) : EReal :=
  ⨅ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν),
    planCostBddBelow π hπ lb + ε * densityPenalty h π P

/-- Pinned conventions, §1.1. An optimal coupling attains the regularized cost; the structure
extends `IsCoupling` as `TauCeti.IsOptimalCoupling` does. -/
structure IsRegularizedOptimal (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → EReal)
    (π : Measure (X × Y)) (μ : Measure X) (ν : Measure Y) (P : Measure (X × Y))
    (lb : IntegrableSplitLowerBound c μ ν) : Prop extends IsCoupling π μ ν where
  /-- An optimal coupling attains the regularized cost. -/
  objective_eq :
    planCostBddBelow π toIsCoupling lb + ε * densityPenalty h π P =
      regularizedTransportCost h ε c μ ν P lb

/-- Pinned conventions, §2.1. The dual value of bounded measurable potentials `φ`, `ψ` for a
bounded measurable real cost, with `P = μ ⊗ ν`. At `ε = 0` the body is
`∫ φ dμ + ∫ ψ dν` (`x / 0 = 0`), a junk value: `regularizedDualValue_klFun`, `_gauge` and
`_congr_ae` hold for every `ε` and say nothing at `ε = 0`; every other statement assumes
`0 < ε`. -/
def regularizedDualValue (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (φ : X → ℝ) (ψ : Y → ℝ) : ℝ :=
  kantorovichDualValue μ ν φ ψ -
    ε * ∫ z, penaltyConj h ((φ z.1 + ψ z.2 - c z) / ε) ∂(μ.prod ν)

/-- 2.2 The `(c, ε, h)`-transform of `φ`: the value at `y` is the least `t` with
`1 ≤ ∫ (h*)'((φ x + t - c (x, y))/ε) dμ(x)`, the README's pinned body. For regular `h` and
bounded measurable `φ` it is the unique root of `∫ (h*)'(…) dμ = 1`. The transform in the other
variable is the same definition for the swapped cost `c ∘ Prod.swap`. -/
def regularizedTransform (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X)
    (φ : X → ℝ) : Y → ℝ :=
  fun y ↦ sInf {t : ℝ | 1 ≤ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ}

/-- 4.1 The potentials of the generalized Sinkhorn algorithm in the variable `y`: `ψ₀`, then
`ψ_{n+1}` is the `y`-transform of `φ_n`, itself the `x`-transform of `ψ_n`. -/
def sinkhornSecond (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (ψ₀ : Y → ℝ) : ℕ → Y → ℝ
  | 0 => ψ₀
  | n + 1 =>
    regularizedTransform h ε c μ
      (regularizedTransform h ε (c ∘ Prod.swap) ν (sinkhornSecond h ε c μ ν ψ₀ n))

/-- 4.1 The generalized Sinkhorn sequence of pairs `(φ_n, ψ_n)`, `n ≥ 0`: `φ_n` is the transform
of `ψ_n` in the variable `x` (the transform of the swapped cost against `ν`), and `ψ_{n+1}` the
transform of `φ_n` in `y`. -/
def regularizedSinkhorn (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (ψ₀ : Y → ℝ) (n : ℕ) : (X → ℝ) × (Y → ℝ) :=
  (regularizedTransform h ε (c ∘ Prod.swap) ν (sinkhornSecond h ε c μ ν ψ₀ n),
    sinkhornSecond h ε c μ ν ψ₀ n)

/-- 4.1 The candidate coupling `π_n = (μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ - c)/ε))` of a pair of
potentials (the README writes `π_n` and `π'_n` without naming the construction). -/
def potentialPlan (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (φ : X → ℝ) (ψ : Y → ℝ) : Measure (X × Y) :=
  (μ.prod ν).withDensity fun z ↦
    ENNReal.ofReal (penaltyConjDeriv h ((φ z.1 + ψ z.2 - c z) / ε))

/-- Layer 6. The dual value in Nutz's normalization, for potentials `f`, `g` integrable for `μ`
and `ν`, a cost `c`, and the product reference `P = μ' ⊗ ν'`. -/
def quadraticDualValue (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (μ' : Measure X) (ν' : Measure Y) (f : X → ℝ) (g : Y → ℝ) : EReal :=
  (∫ x, f x ∂μ + ∫ y, g y ∂ν : EReal) -
    (1 / (2 * ε)) * ∫⁻ z, ENNReal.ofReal (max (f z.1 + g z.2 - c z) 0 ^ 2) ∂(μ'.prod ν')

/-- 7.1 The path-space regularized cost: the cost of `Q` is that of the coupling `Q.map e`. -/
def dynamicRegularizedTransportCost (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → EReal) (R : Measure Ω)
    (e : Ω → X × Y) (μ : Measure X) (ν : Measure Y) (lb : IntegrableSplitLowerBound c μ ν) :
    EReal :=
  ⨅ (Q : Measure Ω) (hQ : IsCoupling (Q.map e) μ ν),
    planCostBddBelow (Q.map e) hQ lb + ε * densityPenalty h Q R

end Definitions

namespace Matrix

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 3.1 The objective of the finite program at a matrix `π`:
`∑ C_ij π_ij + ε ∑ a_i b_j h(π_ij/(a_i b_j))`. -/
def regularizedObjective (h : ℝ → ℝ) (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ) (a : ι → ℝ)
    (b : κ → ℝ) (π : _root_.Matrix ι κ ℝ) : ℝ :=
  ∑ i, ∑ j, C i j * π i j + ε * ∑ i, ∑ j, a i * b j * h (π i j / (a i * b j))

/-- 3.1 The finite regularized value: the minimum of `regularizedObjective` over the
transportation polytope. Weights are real vectors `a`, `b` and the polytope is Tau Ceti's
`Matrix.transportPolytope a b`, as for `Matrix.entropicTransportValue`. -/
def regularizedValue (h : ℝ → ℝ) (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ) (a : ι → ℝ) (b : κ → ℝ) : ℝ :=
  sInf (regularizedObjective h ε C a b '' _root_.Matrix.transportPolytope a b)

end Matrix

/-- 3.1 The measure on a finite type with weights `a`. -/
def weightMeasure {ι : Type*} [Fintype ι] [MeasurableSpace ι] (a : ι → ℝ) : Measure ι :=
  ∑ i, ENNReal.ofReal (a i) • Measure.dirac i

/-- Layers 2 and 4. A bounded measurable real function, the class of potentials and costs. -/
def IsBoundedMeasurable {α : Type*} [MeasurableSpace α] (f : α → ℝ) : Prop :=
  Measurable f ∧ ∃ C : ℝ, ∀ x, |f x| ≤ C

/-- 2.4 The oscillation `Δ_X(c) = sup_{x, x'} sup_y |c(x, y) - c(x', y)|` of a cost in the first
variable (a real supremum; the cost is bounded where it is used). -/
def oscFst {X Y : Type*} (c : X × Y → ℝ) : ℝ :=
  ⨆ (x : X) (x' : X) (y : Y), |c (x, y) - c (x', y)|

/-- 2.4 The oscillation `Δ_Y(c)` of a cost in the second variable. -/
def oscSnd {X Y : Type*} (c : X × Y → ℝ) : ℝ :=
  ⨆ (x : X) (y : Y) (y' : Y), |c (x, y) - c (x, y')|

/-- Pinned conventions, §0.1. The slope at zero `h'(0) ∈ [-∞, ∞)`, in `EReal`: the infimum of
the difference quotients `(h t - h 0)/t`, `t > 0`, which for a penalty function is their limit as
`t ↓ 0`, the right derivative of `h` at `0`. -/
def penaltyDerivZero (h : ℝ → ℝ) : EReal :=
  ⨅ t : Set.Ioi (0 : ℝ), (((h t - h 0) / t : ℝ) : EReal)

/-! ## Layer 0: penalty functions and the penalty functional -/

section Layer0

variable {Ω Z : Type*} [MeasurableSpace Ω] [MeasurableSpace Z]
variable {h h' : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h)

include hconv hcont h1 hsl in
/-- 0.1 Fenchel–Young: `s t ≤ h t + h*(s)` for `t ≥ 0` and superlinear `h`. -/
theorem fenchelYoung (s t : ℝ) (ht : 0 ≤ t) : s * t ≤ h t + penaltyConj h s := by
  sorry

include hconv hcont h1 hsl in
/-- 0.1 For superlinear `h` the supremum defining `h*(s)` is attained. -/
theorem exists_penaltyConj_eq (s : ℝ) : ∃ t : ℝ, 0 ≤ t ∧ penaltyConj h s = s * t - h t := by
  sorry

include hconv hcont h1 in
/-- 0.1 A penalty function has a subgradient at `1`: a real `a` with `a * (t - 1) ≤ h t` for all
`t ≥ 0` (Pinned conventions), as `1` is an interior point of `[0, ∞)`. -/
theorem exists_subgradient_one : ∃ a : ℝ, ∀ t, 0 ≤ t → a * (t - 1) ≤ h t := by
  sorry

include hconv hcont h1 hsl in
/-- 0.1 `h*` is convex, monotone and continuous, with `h* s ≥ s` and `h* s ≥ -h 0`; and
`h* s = s` exactly when `s` is a subgradient of `h` at `1`. -/
theorem penaltyConj_basic :
    ConvexOn ℝ univ (penaltyConj h) ∧ Monotone (penaltyConj h) ∧ Continuous (penaltyConj h) ∧
      (∀ s, s ≤ penaltyConj h s) ∧ (∀ s, -h 0 ≤ penaltyConj h s) ∧
      ∀ s, penaltyConj h s = s ↔ ∀ t, 0 ≤ t → s * (t - 1) ≤ h t := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 For strictly convex superlinear `h`, `h*` is differentiable on `ℝ`; `(h*)'` is
continuous, monotone and nonnegative, tends to `0` at `-∞` and to `∞` at `∞`; and
`(h*)'(s) = 1` exactly when `s` is a subgradient of `h` at `1`. -/
theorem penaltyConj_differentiable :
    Differentiable ℝ (penaltyConj h) ∧ Continuous (penaltyConjDeriv h) ∧
      Monotone (penaltyConjDeriv h) ∧ (∀ s, 0 ≤ penaltyConjDeriv h s) ∧
      Tendsto (penaltyConjDeriv h) atBot (𝓝 0) ∧ Tendsto (penaltyConjDeriv h) atTop atTop ∧
      ∀ s, penaltyConjDeriv h s = 1 ↔ ∀ t, 0 ≤ t → s * (t - 1) ≤ h t := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 If `h` is differentiable at `1`, then `(h*)'(h'(1)) = 1`. -/
theorem penaltyConjDeriv_deriv_one (hd : DifferentiableAt ℝ h 1) :
    penaltyConjDeriv h (deriv h 1) = 1 := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 Equality in Fenchel–Young holds exactly when `t = (h*)'(s)`. -/
theorem fenchelYoung_eq_iff (s t : ℝ) (ht : 0 ≤ t) :
    s * t = h t + penaltyConj h s ↔ t = penaltyConjDeriv h s := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 `(h*)'(s) = 0` exactly when `s ≤ h'(0)`, read as `(s : EReal) ≤ penaltyDerivZero h`
(Pinned conventions). -/
theorem penaltyConjDeriv_eq_zero_iff (s : ℝ) :
    penaltyConjDeriv h s = 0 ↔ (s : EReal) ≤ penaltyDerivZero h := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 If `h` is also differentiable on `(0, ∞)`, `(h*)'` is strictly increasing where positive
and inverse there to `h'`. -/
theorem penaltyConjDeriv_inverse (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t) :
    StrictMonoOn (penaltyConjDeriv h) {s | 0 < penaltyConjDeriv h s} ∧
      ∀ s, 0 < penaltyConjDeriv h s → deriv h (penaltyConjDeriv h s) = s := by
  sorry

include hconv hcont h1 in
/-- 0.1 For a penalty function the difference quotients `(h t - h 0)/t` are nondecreasing in
`t > 0`. -/
theorem monotoneOn_slope_zero : MonotoneOn (fun t ↦ (h t - h 0) / t) (Ioi 0) := by
  sorry

include hconv hcont h1 in
/-- 0.1 For a penalty function `h'(0) = penaltyDerivZero h` is the limit in `EReal` of the
difference quotients `(h t - h 0)/t` as `t ↓ 0`. -/
theorem tendsto_slope_zero_penaltyDerivZero :
    Tendsto (fun t ↦ (((h t - h 0) / t : ℝ) : EReal)) (𝓝[>] 0) (𝓝 (penaltyDerivZero h)) := by
  sorry

include hconv hcont h1 in
/-- 0.1 For a penalty function with `h'(0) ≠ ⊥`, `h'(0)` is the coercion of the right derivative
`derivWithin h (Set.Ioi 0) 0`. -/
theorem penaltyDerivZero_eq_derivWithin (hne : penaltyDerivZero h ≠ ⊥) :
    penaltyDerivZero h = ((derivWithin h (Ioi 0) 0 : ℝ) : EReal) := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.1 For `h` also differentiable on `(0, ∞)`, `(h*)'` inverts `h'` there:
`(h*)'(h'(t)) = t` for `t > 0`, the composition not stated in `penaltyConjDeriv_inverse`. -/
theorem penaltyConjDeriv_deriv (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t) {t : ℝ}
    (ht : 0 < t) : penaltyConjDeriv h (deriv h t) = t := by
  sorry

include hconv hcont h1 in
/-- 0.1 For a penalty function with `h'(0) ≠ ⊥`, `h` has right derivative `h'(0)` at `0`, so
`penaltyDerivZero_eq_derivWithin` does not hold through the junk value of `derivWithin`. -/
theorem hasDerivWithinAt_penaltyDerivZero (hne : penaltyDerivZero h ≠ ⊥) :
    HasDerivWithinAt h (penaltyDerivZero h).toReal (Ioi 0) 0 := by
  sorry

/-- 0.1 The conjugate of `klFun` is `exp s - 1`, with `(h*)'(s) = exp s`. -/
theorem penaltyConj_klFun (s : ℝ) :
    penaltyConj klFun s = Real.exp s - 1 ∧ penaltyConjDeriv klFun s = Real.exp s := by
  sorry

/-- 0.1 The right derivative of `klFun` at `0` is `-∞`: the difference quotients tend to `-∞`. -/
theorem penaltyDerivZero_klFun : penaltyDerivZero klFun = ⊥ := by
  sorry

/-- 0.1 The conjugate of `quadPenalty`: `s + s²/2` for `s ≥ -1` and `-1/2` for `s ≤ -1`;
`(h*)'(s) = max (1 + s) 0`. -/
theorem penaltyConj_quadPenalty (s : ℝ) :
    penaltyConj quadPenalty s = (if -1 ≤ s then s + s ^ 2 / 2 else -1 / 2) ∧
      penaltyConjDeriv quadPenalty s = max (1 + s) 0 := by
  sorry

/-- 0.1 `h'(0) = -1` for `quadPenalty`. -/
theorem penaltyDerivZero_quadPenalty : penaltyDerivZero quadPenalty = -1 := by
  sorry

/-- 0.1 The conjugate of `powPenalty p`, `1 < p`, with `q = p/(p - 1)`:
`((max (1 + (p - 1) s) 0)^q - 1)/p`, `(h*)'(s) = (max (1 + (p - 1) s) 0)^(q - 1)`. -/
theorem penaltyConj_powPenalty {p : ℝ} (hp : 1 < p) (s : ℝ) :
    penaltyConj (powPenalty p) s =
        ((max (1 + (p - 1) * s) 0) ^ (p / (p - 1)) - 1) / p ∧
      penaltyConjDeriv (powPenalty p) s = (max (1 + (p - 1) * s) 0) ^ (p / (p - 1) - 1) := by
  sorry

/-- 0.1 `h'(0) = -1/(p - 1)` for `powPenalty p`. -/
theorem penaltyDerivZero_powPenalty {p : ℝ} (hp : 1 < p) :
    penaltyDerivZero (powPenalty p) = (((-1 / (p - 1) : ℝ)) : EReal) := by
  sorry

/-- 0.1 `klFun` is a strictly convex superlinear penalty function (superlinearity is the only
condition not already in Mathlib). Its nonnegativity on `[0, ∞)`, an extra property and not part
of being a penalty function, is Mathlib's `InformationTheory.klFun_nonneg`. -/
theorem klFun_superlinear : Tendsto (fun t ↦ klFun t / t) atTop atTop := by
  sorry

/-- 0.1 `quadPenalty` is a strictly convex superlinear penalty function. The fourth conjunct,
nonnegativity on `[0, ∞)`, is an extra property and not part of being a penalty function; it
makes `0` a subgradient at `1`. -/
theorem quadPenalty_isPenalty :
    ConvexOn ℝ (Ici 0) quadPenalty ∧ ContinuousOn quadPenalty (Ici 0) ∧ quadPenalty 1 = 0 ∧
      (∀ t, 0 ≤ t → 0 ≤ quadPenalty t) ∧ Tendsto (fun t ↦ quadPenalty t / t) atTop atTop ∧
      StrictConvexOn ℝ (Ici 0) quadPenalty := by
  sorry

/-- 0.1 `powPenalty p` is a strictly convex superlinear penalty function for `1 < p`, and
`powPenalty 2 = quadPenalty` on `[0, ∞)`. The fourth conjunct, nonnegativity on `[0, ∞)`, is an
extra property and not part of being a penalty function. -/
theorem powPenalty_isPenalty {p : ℝ} (hp : 1 < p) :
    ConvexOn ℝ (Ici 0) (powPenalty p) ∧ ContinuousOn (powPenalty p) (Ici 0) ∧
      powPenalty p 1 = 0 ∧ (∀ t, 0 ≤ t → 0 ≤ powPenalty p t) ∧
      Tendsto (fun t ↦ powPenalty p t / t) atTop atTop ∧
      StrictConvexOn ℝ (Ici 0) (powPenalty p) ∧
      EqOn (powPenalty 2) quadPenalty (Ici 0) := by
  sorry

/-- 0.1 Check: `t log t` is a strictly convex superlinear penalty function, differentiable on
`(0, ∞)` and negative on `(0, 1)`; its conjugate is `exp (s - 1)`, with derivative `exp (s - 1)`;
and its only subgradient at `1` is `1`. -/
theorem mul_log_isPenalty :
    ConvexOn ℝ (Ici 0) (fun t ↦ t * Real.log t) ∧
      ContinuousOn (fun t ↦ t * Real.log t) (Ici 0) ∧ (fun t ↦ t * Real.log t) 1 = 0 ∧
      Tendsto (fun t ↦ t * Real.log t / t) atTop atTop ∧
      StrictConvexOn ℝ (Ici 0) (fun t ↦ t * Real.log t) ∧
      (∀ t, 0 < t → DifferentiableAt ℝ (fun t ↦ t * Real.log t) t) ∧
      (∀ t ∈ Ioo (0 : ℝ) 1, t * Real.log t < 0) ∧
      (∀ s, penaltyConj (fun t ↦ t * Real.log t) s = Real.exp (s - 1) ∧
        penaltyConjDeriv (fun t ↦ t * Real.log t) s = Real.exp (s - 1)) ∧
      ∀ a : ℝ, (∀ t, 0 ≤ t → a * (t - 1) ≤ t * Real.log t) ↔ a = 1 := by
  sorry

/-- 0.1 Check: for `1 < p`, `(t^p - 1)/(p - 1)` (real power) is a strictly convex superlinear
penalty function, differentiable on `(0, ∞)` and negative on `[0, 1)`; its conjugate is
`((p - 1) s₊/p)^(p/(p - 1)) + 1/(p - 1)`, with derivative `((p - 1) s₊/p)^(1/(p - 1))`; and its
only subgradient at `1` is `p/(p - 1)`. -/
theorem rpow_sub_one_div_isPenalty {p : ℝ} (hp : 1 < p) :
    ConvexOn ℝ (Ici 0) (fun t ↦ (t ^ p - 1) / (p - 1)) ∧
      ContinuousOn (fun t ↦ (t ^ p - 1) / (p - 1)) (Ici 0) ∧
      (fun t ↦ (t ^ p - 1) / (p - 1)) 1 = 0 ∧
      Tendsto (fun t ↦ (t ^ p - 1) / (p - 1) / t) atTop atTop ∧
      StrictConvexOn ℝ (Ici 0) (fun t ↦ (t ^ p - 1) / (p - 1)) ∧
      (∀ t, 0 < t → DifferentiableAt ℝ (fun t ↦ (t ^ p - 1) / (p - 1)) t) ∧
      (∀ t ∈ Ico (0 : ℝ) 1, (t ^ p - 1) / (p - 1) < 0) ∧
      (∀ s, penaltyConj (fun t ↦ (t ^ p - 1) / (p - 1)) s =
          ((p - 1) * max s 0 / p) ^ (p / (p - 1)) + 1 / (p - 1) ∧
        penaltyConjDeriv (fun t ↦ (t ^ p - 1) / (p - 1)) s =
          ((p - 1) * max s 0 / p) ^ (1 / (p - 1))) ∧
      ∀ a : ℝ, (∀ t, 0 ≤ t → a * (t - 1) ≤ (t ^ p - 1) / (p - 1)) ↔ a = p / (p - 1) := by
  sorry

/-! ### 0.2 The penalty functional -/

/-- 0.2 Bridge: `densityPenalty klFun π P = klDiv π P` for probability measures `π`, `P`. -/
theorem densityPenalty_klFun (π P : Measure Ω) [IsProbabilityMeasure π] [IsProbabilityMeasure P] :
    densityPenalty klFun π P = klDiv π P := by
  sorry

include hconv hcont h1 in
/-- 0.2 Jensen's inequality in the form the definition needs: for probability measures `π ≪ P`
and a penalty function `h`, the integral of the negative part of `h (dπ/dP)` is finite and at
most that of its positive part, so the truncated subtraction in `densityPenalty` is exact. -/
theorem lintegral_ofReal_neg_le {π P : Measure Ω} [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] (hπ : π ≪ P) :
    ∫⁻ z, ENNReal.ofReal (-h (π.rnDeriv P z).toReal) ∂P ≠ ∞ ∧
      ∫⁻ z, ENNReal.ofReal (-h (π.rnDeriv P z).toReal) ∂P ≤
        ∫⁻ z, ENNReal.ofReal (h (π.rnDeriv P z).toReal) ∂P := by
  sorry

include hconv hcont h1 in
/-- 0.2 The value: for probability measures and a penalty function, the penalty is finite exactly
when `π ≪ P` and `h (dπ/dP)` is `P`-integrable, and then it is `ofReal ∫ h (dπ/dP) dP`, with a
nonnegative integral. -/
theorem densityPenalty_ne_top_iff {π P : Measure Ω} [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] :
    (densityPenalty h π P ≠ ∞ ↔ π ≪ P ∧ Integrable (fun z ↦ h (π.rnDeriv P z).toReal) P) ∧
      (π ≪ P → Integrable (fun z ↦ h (π.rnDeriv P z).toReal) P →
        0 ≤ ∫ z, h (π.rnDeriv P z).toReal ∂P ∧
          densityPenalty h π P = ENNReal.ofReal (∫ z, h (π.rnDeriv P z).toReal ∂P)) := by
  sorry

/-- 0.2 `densityPenalty h P P = 0`. -/
theorem densityPenalty_self (P : Measure Ω) [IsProbabilityMeasure P] (h1 : h 1 = 0) :
    densityPenalty h P P = 0 := by
  sorry

/-- 0.2 The penalty is `∞` when `π` is not absolutely continuous with respect to `P` (true for all
measures; stated for probability measures, as the README's §0.2 is). -/
theorem densityPenalty_of_not_absolutelyContinuous {π P : Measure Ω} [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] (hπ : ¬ π ≪ P) :
    densityPenalty h π P = ∞ := by
  sorry

/-- 0.2 Monotonicity in `h` on `[0, ∞)`. The README states it among penalty functions; it holds
for all `h`, `h'`, since the positive part increases and the negative part decreases. -/
theorem densityPenalty_mono_h {π P : Measure Ω} [IsProbabilityMeasure π] [IsProbabilityMeasure P]
    (hle : ∀ t, 0 ≤ t → h t ≤ h' t) : densityPenalty h π P ≤ densityPenalty h' π P := by
  sorry

include hconv hcont h1 in
/-- 0.2 Additivity in `h`, among penalty functions `h`, `h'` (false without the hypotheses, or for
measures that are not probability measures). -/
theorem densityPenalty_add_h {π P : Measure Ω} [IsProbabilityMeasure π] [IsProbabilityMeasure P]
    (hconv' : ConvexOn ℝ (Ici 0) h') (hcont' : ContinuousOn h' (Ici 0)) (h1' : h' 1 = 0) :
    densityPenalty (fun t ↦ h t + h' t) π P = densityPenalty h π P + densityPenalty h' π P := by
  sorry

/-- 0.2 Homogeneity under multiplication of `h` by a positive constant. It holds for every `h`.
At `r = 0` it is false when `π` is not absolutely continuous with respect to `P` (`∞` on the left,
`0 * ∞ = 0` on the right), so `0 < r` is assumed. -/
theorem densityPenalty_const_mul_h {π P : Measure Ω} [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] {r : ℝ≥0} (hr : 0 < r) :
    densityPenalty (fun t ↦ r * h t) π P = r * densityPenalty h π P := by
  sorry

include hconv hcont h1 hsc in
/-- 0.2 For strictly convex `h`: `densityPenalty h π P = 0 ↔ π = P`. `hconv` follows from
`hsc`. -/
theorem densityPenalty_eq_zero_iff {π P : Measure Ω} [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] : densityPenalty h π P = 0 ↔ π = P := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 0.2 For strictly convex `h`, `π ↦ densityPenalty h π P` is strictly convex on the convex
set of probability measures at which it is finite (convexity with `ℝ≥0` scalars, the scalars of
`Measure Ω`; the set is convex because `a + b = 1`). `hconv` follows from `hsc`, and `hsl` is
not needed. -/
theorem strictConvexOn_densityPenalty (P : Measure Ω) [IsProbabilityMeasure P] :
    StrictConvexOn ℝ≥0 {π : Measure Ω | IsProbabilityMeasure π ∧ densityPenalty h π P ≠ ∞}
      (fun π ↦ densityPenalty h π P) := by
  sorry

include hconv hcont h1 hsl in
/-- 0.2 Uniform integrability (de la Vallée-Poussin): for superlinear `h`, a probability measure
`P` and `K < ∞`, the densities of the probability measures with `densityPenalty h π P ≤ K` are
uniformly integrable. The README's explicit bound with `K + h*(0)` is not stated. -/
theorem unifIntegrable_rnDeriv_of_densityPenalty_le (P : Measure Ω) [IsProbabilityMeasure P]
    {K : ℝ≥0∞} (hK : K ≠ ∞) :
    UnifIntegrable
      (fun π : {π : Measure Ω // IsProbabilityMeasure π ∧ π ≪ P ∧ densityPenalty h π P ≤ K} ↦
        fun z ↦ (π.1.rnDeriv P z).toReal) 1 P := by
  sorry

/-! ### 0.3 The variational formula, lower semicontinuity and images -/

include hconv hcont h1 hsl in
/-- 0.3 The variational formula: for probability measures `π`, `P` and superlinear `h`, in
`ℝ≥0∞`, `densityPenalty h π P = ⨆ g, ENNReal.ofReal (∫ g dπ - ∫ h*(g) dP)`, over bounded
measurable `g` (the form of Tau Ceti's
`klDiv_eq_iSup_boundedContinuousFunction_integral_sub_integral_exp_sub_one`). -/
theorem densityPenalty_eq_iSup (π P : Measure Ω) [IsProbabilityMeasure π]
    [IsProbabilityMeasure P] :
    densityPenalty h π P =
      ⨆ g : {g : Ω → ℝ // IsBoundedMeasurable g},
        ENNReal.ofReal (∫ z, g.1 z ∂π - ∫ z, penaltyConj h (g.1 z) ∂P) := by
  sorry

include hconv hcont h1 hsl in
/-- 0.3 On a Polish space with its Borel σ-algebra the supremum may be taken over
bounded continuous functions. -/
theorem densityPenalty_eq_iSup_boundedContinuous {Ω : Type*} [TopologicalSpace Ω]
    [PolishSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω]
    (π P : Measure Ω) [IsProbabilityMeasure π] [IsProbabilityMeasure P] :
    densityPenalty h π P =
      ⨆ g : BoundedContinuousFunction Ω ℝ,
        ENNReal.ofReal (∫ z, g z ∂π - ∫ z, penaltyConj h (g z) ∂P) := by
  sorry

include hconv hcont h1 hsl in
/-- 0.3 Joint convexity of `(π, P) ↦ densityPenalty h π P` on pairs of probability measures
(convexity with `ℝ≥0` scalars on `Measure Ω × Measure Ω`; the set of pairs of probability
measures is convex because `a + b = 1`). -/
theorem convexOn_densityPenalty :
    ConvexOn ℝ≥0
      {p : Measure Ω × Measure Ω | IsProbabilityMeasure p.1 ∧ IsProbabilityMeasure p.2}
      (fun p ↦ densityPenalty h p.1 p.2) := by
  sorry

include hconv hcont h1 hsl in
/-- 0.3 Joint lower semicontinuity for the weak topology on pairs of probability measures of a
Polish space with its Borel σ-algebra. -/
theorem lowerSemicontinuous_densityPenalty {Ω : Type*} [TopologicalSpace Ω]
    [PolishSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω] :
    LowerSemicontinuous fun p : ProbabilityMeasure Ω × ProbabilityMeasure Ω ↦
      densityPenalty h (p.1 : Measure Ω) (p.2 : Measure Ω) := by
  sorry

include hconv hcont h1 hsl in
/-- 0.3 Behaviour under images: `densityPenalty h (π.map T) (P.map T) ≤ densityPenalty h π P`
for probability measures `π`, `P`. -/
theorem densityPenalty_map_le {T : Ω → Z} (hT : Measurable T) (π P : Measure Ω)
    [IsProbabilityMeasure π] [IsProbabilityMeasure P] :
    densityPenalty h (π.map T) (P.map T) ≤ densityPenalty h π P := by
  sorry

include hconv hcont h1 hsl in
/-- 0.3 Equality for images when `π ≪ P` with `dπ/dP = ρ ∘ T` `P`-almost everywhere for a
measurable `ρ`, in which case `π.map T = (P.map T).withDensity ρ`. -/
theorem densityPenalty_map_eq {T : Ω → Z} (hT : Measurable T) (π P : Measure Ω)
    [IsProbabilityMeasure π] [IsProbabilityMeasure P] (hπ : π ≪ P) {ρ : Z → ℝ≥0∞}
    (hρ : Measurable ρ) (hd : π.rnDeriv P =ᵐ[P] ρ ∘ T) :
    π.map T = (P.map T).withDensity ρ ∧
      densityPenalty h (π.map T) (P.map T) = densityPenalty h π P := by
  sorry

end Layer0

/-! ## Layer 1: the regularized problem -/

section Layer1

variable {X Y Ω : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Ω]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h)

/-- 1.1 The cost of a coupling is at least `∫ lb.fst dμ + ∫ lb.snd dν`. -/
theorem integral_lowerBound_le_planCostBddBelow {c : X × Y → EReal} {μ : Measure X}
    {ν : Measure Y} (lb : IntegrableSplitLowerBound c μ ν) {π : Measure (X × Y)}
    (hπ : IsCoupling π μ ν) :
    ((∫ x, lb.fst x ∂μ + ∫ y, lb.snd y ∂ν : ℝ) : EReal) ≤ planCostBddBelow π hπ lb := by
  sorry

/-- 1.1 For real `0 ≤ t ≤ 1` the mixture `πₜ = ofReal t • π₁ + ofReal (1 - t) • π₂` of two
couplings is a coupling. -/
theorem isCoupling_mixture {μ : Measure X} {ν : Measure Y} {π₁ π₂ : Measure (X × Y)}
    (hπ₁ : IsCoupling π₁ μ ν) (hπ₂ : IsCoupling π₂ μ ν) {t : ℝ} (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    IsCoupling (ENNReal.ofReal t • π₁ + ENNReal.ofReal (1 - t) • π₂) μ ν := by
  sorry

/-- 1.1 The affine identity: for real `0 ≤ t ≤ 1` the cost of the mixture
`πₜ = ofReal t • π₁ + ofReal (1 - t) • π₂` is `t` times that of `π₁` plus `1 - t` times that of
`π₂`; the coupling proof of `πₜ` is a hypothesis, `hmix`; `isCoupling_mixture` provides it. -/
theorem planCostBddBelow_affine {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y}
    (lb : IntegrableSplitLowerBound c μ ν) {π₁ π₂ : Measure (X × Y)}
    (hπ₁ : IsCoupling π₁ μ ν) (hπ₂ : IsCoupling π₂ μ ν) {t : ℝ} (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1)
    (hmix : IsCoupling (ENNReal.ofReal t • π₁ + ENNReal.ofReal (1 - t) • π₂) μ ν) :
    planCostBddBelow (ENNReal.ofReal t • π₁ + ENNReal.ofReal (1 - t) • π₂) hmix lb =
      (t : EReal) * planCostBddBelow π₁ hπ₁ lb +
        ((1 - t : ℝ) : EReal) * planCostBddBelow π₂ hπ₂ lb := by
  sorry

/-- 1.1 The value does not depend on the lower bound. -/
theorem regularizedTransportCost_congr_lowerBound {c : X × Y → EReal} (ε : ℝ≥0)
    {μ : Measure X} {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb lb' : IntegrableSplitLowerBound c μ ν) :
    regularizedTransportCost h ε c μ ν P lb = regularizedTransportCost h ε c μ ν P lb' := by
  sorry

/-- 1.1 The predicate `IsRegularizedOptimal` does not depend on the lower bound. -/
theorem isRegularizedOptimal_congr_lowerBound {c : X × Y → EReal} (ε : ℝ≥0)
    {π : Measure (X × Y)} {μ : Measure X} {ν : Measure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb lb' : IntegrableSplitLowerBound c μ ν) :
    IsRegularizedOptimal h ε c π μ ν P lb ↔ IsRegularizedOptimal h ε c π μ ν P lb' := by
  sorry

/-- 1.1 Bridge to the transport cost: the value at `ε = 0` is
`transportCostBddBelow c μ ν lb`. -/
theorem regularizedTransportCost_zero {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y}
    (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    regularizedTransportCost h 0 c μ ν P lb = transportCostBddBelow c μ ν lb := by
  sorry

/-- 1.1 For a cost `c : X × Y → ℝ≥0∞` the value at `ε = 0` is the coercion of
`TauCeti.transportCost c μ ν`. -/
theorem regularizedTransportCost_zero_coe (c : X × Y → ℝ≥0∞) {μ : Measure X} {ν : Measure Y}
    (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    regularizedTransportCost h 0 (fun z ↦ (c z : EReal)) μ ν P lb =
      ((transportCost c μ ν : ℝ≥0∞) : EReal) := by
  sorry

/-- 1.1 Every coupling bounds the value from above. -/
theorem regularizedTransportCost_le {c : X × Y → EReal} (ε : ℝ≥0) {μ : Measure X}
    {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν)
    {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) :
    regularizedTransportCost h ε c μ ν P lb ≤
      planCostBddBelow π hπ lb + (ε : EReal) * ((densityPenalty h π P : ℝ≥0∞) : EReal) := by
  sorry

/-- 1.1 The value at `ε = 0` is a lower bound: `C₀ ≤ C_ε`. -/
theorem transportCostBddBelow_le_regularizedTransportCost {c : X × Y → EReal} (ε : ℝ≥0)
    {μ : Measure X} {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    transportCostBddBelow c μ ν lb ≤ regularizedTransportCost h ε c μ ν P lb := by
  sorry

/-- 1.1 The value is at least `∫ lb.fst dμ + ∫ lb.snd dν`. -/
theorem integral_lowerBound_le_regularizedTransportCost {c : X × Y → EReal} (ε : ℝ≥0)
    {μ : Measure X} {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    ((∫ x, lb.fst x ∂μ + ∫ y, lb.snd y ∂ν : ℝ) : EReal) ≤
      regularizedTransportCost h ε c μ ν P lb := by
  sorry

/-- 1.1 For a cost `c : X × Y → ℝ≥0∞`, coerced to `EReal`, the value is the coercion of
`⨅ π, ⨅ (_ : IsCoupling π μ ν), ∫⁻ c dπ + ε * densityPenalty h π P`. -/
theorem regularizedTransportCost_coe (c : X × Y → ℝ≥0∞) (ε : ℝ≥0) {μ : Measure X}
    {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν P lb =
      ((⨅ (π : Measure (X × Y)) (_ : IsCoupling π μ ν),
        (∫⁻ z, c z ∂π + ε * densityPenalty h π P) : ℝ≥0∞) : EReal) := by
  sorry

/-- 1.1 Bridge to entropic transport: for probability measures `μ`, `ν` and a cost with values in
`ℝ≥0∞`, the value for `klFun` and `P = μ.prod ν` is the coercion of
`entropicTransportCost c ε μ ν`. -/
theorem regularizedTransportCost_klFun (c : X × Y → ℝ≥0∞) (ε : ℝ≥0) (μ : Measure X)
    (ν : Measure Y) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    regularizedTransportCost klFun ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb =
      ((entropicTransportCost c ε μ ν : ℝ≥0∞) : EReal) := by
  sorry

/-- 1.1 For `ε > 0`, the value is less than `⊤` exactly when some coupling has finite cost and
finite penalty. -/
theorem regularizedTransportCost_lt_top_iff {c : X × Y → EReal} {ε : ℝ≥0} (hε : 0 < ε)
    {μ : Measure X} {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    regularizedTransportCost h ε c μ ν P lb < ⊤ ↔
      ∃ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν),
        planCostBddBelow π hπ lb < ⊤ ∧ densityPenalty h π P ≠ ∞ := by
  sorry

/-- 1.1 For a cost with values in `ℝ≥0∞` and `ε = 0`, `IsRegularizedOptimal` is
`TauCeti.IsOptimalCoupling`. -/
theorem isRegularizedOptimal_zero_iff (c : X × Y → ℝ≥0∞) {π : Measure (X × Y)} {μ : Measure X}
    {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    IsRegularizedOptimal h 0 (fun z ↦ (c z : EReal)) π μ ν P lb ↔ IsOptimalCoupling c π μ ν := by
  sorry

/-- 1.1 An optimal coupling has objective at most that of every coupling, and a coupling with
this property is optimal. -/
theorem isRegularizedOptimal_iff_le {c : X × Y → EReal} {ε : ℝ≥0} {π : Measure (X × Y)}
    {μ : Measure X} {ν : Measure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    IsRegularizedOptimal h ε c π μ ν P lb ↔
      ∃ hπ : IsCoupling π μ ν, ∀ (σ : Measure (X × Y)) (hσ : IsCoupling σ μ ν),
        planCostBddBelow π hπ lb + (ε : EReal) * ((densityPenalty h π P : ℝ≥0∞) : EReal) ≤
          planCostBddBelow σ hσ lb +
            (ε : EReal) * ((densityPenalty h σ P : ℝ≥0∞) : EReal) := by
  sorry

/-- 1.1 For `ε > 0` and value less than `⊤`, an optimal coupling has finite cost and finite
penalty, and is absolutely continuous with respect to `P`. -/
theorem IsRegularizedOptimal.finite {c : X × Y → EReal} {ε : ℝ≥0} (hε : 0 < ε)
    {π : Measure (X × Y)} {μ : Measure X} {ν : Measure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) (hopt : IsRegularizedOptimal h ε c π μ ν P lb)
    (hlt : regularizedTransportCost h ε c μ ν P lb < ⊤) :
    planCostBddBelow π hopt.toIsCoupling lb < ⊤ ∧ densityPenalty h π P ≠ ∞ ∧ π ≪ P := by
  sorry

include h1 in
/-- 1.1 The case `c ≡ 0`: for probability `μ`, `ν` and `P = μ.prod ν` the value is `0` and the
product coupling is optimal. -/
theorem regularizedTransportCost_zero_cost (ε : ℝ≥0) (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun _ : X × Y ↦ (0 : EReal)) μ ν) :
    regularizedTransportCost h ε (fun _ ↦ 0) μ ν (μ.prod ν) lb = 0 ∧
      IsRegularizedOptimal h ε (fun _ ↦ 0) (μ.prod ν) μ ν (μ.prod ν) lb := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 1.2 Uniqueness: for strictly convex superlinear `h`, probability measures `P`, `μ`,
`ν`, `ε > 0` and value less than `⊤`, at most one coupling is optimal. `hconv` follows from
`hsc`, and `hsl` is not needed. -/
theorem IsRegularizedOptimal.unique {c : X × Y → EReal} {ε : ℝ≥0} (hε : 0 < ε)
    {μ : Measure X} {ν : Measure Y} {P : Measure (X × Y)} [IsProbabilityMeasure P]
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound c μ ν)
    (hlt : regularizedTransportCost h ε c μ ν P lb < ⊤) {π₁ π₂ : Measure (X × Y)}
    (h₁ : IsRegularizedOptimal h ε c π₁ μ ν P lb) (h₂ : IsRegularizedOptimal h ε c π₂ μ ν P lb) :
    π₁ = π₂ := by
  sorry

section Polish

variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]

/-- 1.3 The cost `π ↦ planCostBddBelow π hπ lb` is lower semicontinuous on `Coupling μ ν` for a
lower semicontinuous cost, without upper semicontinuity of the split terms. -/
theorem lowerSemicontinuous_planCostBddBelow_of_lowerSemicontinuous
    {c : X × Y → EReal} {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y}
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hc : LowerSemicontinuous c) :
    LowerSemicontinuous fun π : Coupling μ ν ↦
      planCostBddBelow (π.1 : Measure (X × Y)) π.2 lb := by
  sorry

include hconv hcont h1 hsl in
/-- 1.3 Existence on Polish spaces: for a lower semicontinuous cost with lower bound `lb`, a
probability reference `P` and a superlinear penalty function, an optimal coupling exists (the
value is possibly `⊤`). -/
theorem exists_isRegularizedOptimal {c : X × Y → EReal} (ε : ℝ≥0)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure P] (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hc : LowerSemicontinuous c) :
    ∃ π : Measure (X × Y), IsRegularizedOptimal h ε c π μ ν P lb := by
  sorry

end Polish

end Layer1

/-! ## Layer 2: duality and potentials -/

section Layer2

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

/-- 2.1 Bridge to the entropic dual value: for a nonnegative real cost,
`regularizedDualValue klFun ε c μ ν φ ψ = entropicDualValue (ENNReal.ofReal ∘ c) ε μ ν φ ψ`. -/
theorem regularizedDualValue_klFun (c : X × Y → ℝ) (hc : ∀ z, 0 ≤ c z) (ε : ℝ≥0)
    (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (φ : X → ℝ) (ψ : Y → ℝ) :
    regularizedDualValue klFun ε c μ ν φ ψ =
      entropicDualValue (ENNReal.ofReal ∘ c) ε μ ν φ ψ := by
  sorry

/-- 2.1 Gauge invariance of the dual value. -/
theorem regularizedDualValue_gauge (c : X × Y → ℝ) (ε : ℝ≥0) (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (φ : X → ℝ) (ψ : Y → ℝ) (a : ℝ)
    (hφ : Integrable φ μ) (hψ : Integrable ψ ν) :
    regularizedDualValue h ε c μ ν (fun x ↦ φ x + a) (fun y ↦ ψ y - a) =
      regularizedDualValue h ε c μ ν φ ψ := by
  sorry

/-- 2.1 The dual value depends only on the almost-everywhere classes of the potentials. -/
theorem regularizedDualValue_congr_ae (c : X × Y → ℝ) (ε : ℝ≥0) (μ : Measure X) (ν : Measure Y)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {φ φ' : X → ℝ} {ψ ψ' : Y → ℝ} (hφ : φ =ᵐ[μ] φ') (hψ : ψ =ᵐ[ν] ψ') :
    regularizedDualValue h ε c μ ν φ ψ = regularizedDualValue h ε c μ ν φ' ψ' := by
  sorry

include hconv hcont h1 hsl in
/-- 2.1 Weak duality in `EReal`: for bounded measurable potentials and cost, probability
marginals and `ε > 0`, the dual value is at most the objective of every coupling. -/
theorem regularizedDualValue_le_objective {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ)
    (hψ : IsBoundedMeasurable ψ) (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) :
    ((regularizedDualValue h ε c μ ν φ ψ : ℝ) : EReal) ≤
      planCostBddBelow π hπ lb +
        (ε : EReal) * ((densityPenalty h π (μ.prod ν) : ℝ≥0∞) : EReal) := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 2.1 The equality case of weak duality: for a coupling of finite penalty, equality holds
exactly when `π = (μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ - c)/ε))` (Di Marino–Gerolin,
Proposition 3.5). `hconv` follows from `hsc`. It does not say that
`potentialPlan h ε c μ ν φ ψ` is a coupling; `isMax_regularizedDualValue_tfae` (§2.3) does. -/
theorem regularizedDualValue_eq_objective_iff {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ)
    (hψ : IsBoundedMeasurable ψ) (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) (hfin : densityPenalty h π (μ.prod ν) ≠ ∞) :
    ((regularizedDualValue h ε c μ ν φ ψ : ℝ) : EReal) =
        planCostBddBelow π hπ lb +
            (ε : EReal) * ((densityPenalty h π (μ.prod ν) : ℝ≥0∞) : EReal) ↔
      π = potentialPlan h ε c μ ν φ ψ := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 The transform is the root: for regular `h`, bounded measurable `φ` and `y`,
`∫ (h*)'((φ x + t - c (x, y))/ε) dμ(x) = 1` at `t = regularizedTransform h ε c μ φ y`. -/
theorem integral_penaltyConjDeriv_regularizedTransform {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y : Y) :
    ∫ x, penaltyConjDeriv h ((φ x + regularizedTransform h ε c μ φ y - c (x, y)) / ε) ∂μ = 1 := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 The transform is measurable and bounded, with oscillation at most `2M` when `|c| ≤ M`
(Di Marino–Gerolin, Lemma 3.1(i)). -/
theorem regularizedTransform_measurable_bounded {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) {M : ℝ} (hM : ∀ z, |c z| ≤ M) :
    IsBoundedMeasurable (regularizedTransform h ε c μ φ) ∧
      ∀ y y', |regularizedTransform h ε c μ φ y - regularizedTransform h ε c μ φ y'| ≤ 2 * M := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 For fixed `φ` the transform is the unique maximizer of
`ψ ↦ regularizedDualValue h ε c μ ν φ ψ` (their Lemma 3.2), up to `ν`-null sets. -/
theorem regularizedTransform_isMaxOn {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {φ : X → ℝ} (hφ : IsBoundedMeasurable φ) {ψ : Y → ℝ}
    (hψ : IsBoundedMeasurable ψ) :
    regularizedDualValue h ε c μ ν φ ψ ≤
        regularizedDualValue h ε c μ ν φ (regularizedTransform h ε c μ φ) ∧
      (regularizedDualValue h ε c μ ν φ ψ =
          regularizedDualValue h ε c μ ν φ (regularizedTransform h ε c μ φ) →
        ψ =ᵐ[ν] regularizedTransform h ε c μ φ) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 The second marginal of the candidate measure of `(φ, transform of φ)` is `ν`. -/
theorem potentialPlan_snd_regularizedTransform {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {φ : X → ℝ} (hφ : IsBoundedMeasurable φ) :
    (potentialPlan h ε c μ ν φ (regularizedTransform h ε c μ φ)).snd = ν := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 For regular `h`, bounded measurable `φ` and `y`, the function
`F_y t = ∫ (h*)'((φ x + t - c (x, y))/ε) dμ(x)` is continuous and monotone, strictly increasing
where it is positive, and tends to `0` at `-∞` and to `∞` at `∞`. -/
theorem regularizedTransform_root_function {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y : Y) :
    Continuous (fun t ↦ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ) ∧
    Monotone (fun t ↦ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ) ∧
    StrictMonoOn (fun t ↦ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ)
      {t | 0 < ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ} ∧
    Tendsto (fun t ↦ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ) atBot (𝓝 0) ∧
    Tendsto (fun t ↦ ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ) atTop atTop := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 The transform at `y` is the unique root: `F_y t = 1` exactly when `t` is the transform
at `y`. -/
theorem eq_regularizedTransform_iff {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y : Y) (t : ℝ) :
    ∫ x, penaltyConjDeriv h ((φ x + t - c (x, y)) / ε) ∂μ = 1 ↔
      t = regularizedTransform h ε c μ φ y := by
  sorry

/-- 2.2 The transform depends only on the `μ`-almost-everywhere class of `φ`, for every `h`,
`ε` and `c`. -/
theorem regularizedTransform_congr_ae (c : X × Y → ℝ) (ε : ℝ≥0) (μ : Measure X)
    {φ φ' : X → ℝ} (hφ : φ =ᵐ[μ] φ') :
    regularizedTransform h ε c μ φ = regularizedTransform h ε c μ φ' := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 Oscillation of a transform in `y` (Di Marino–Gerolin, Lemma 3.1(ii)):
`|ψ(y) - ψ(y')| ≤ sup_x |c(x, y) - c(x, y')|`. -/
theorem abs_regularizedTransform_sub_le {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y y' : Y) :
    |regularizedTransform h ε c μ φ y - regularizedTransform h ε c μ φ y'| ≤
      ⨆ x, |c (x, y) - c (x, y')| := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 Improvement of a pair (Di Marino–Gerolin, Lemma 3.3, for any value of `h'(1)`): a pair of
transforms, `φ'` the `x`-transform of a translate of `ψ` and `ψ'` the `y`-transform of `φ'`, with
at least the dual value of `(φ, ψ)` and with `φ' - ε h'(1)/2` and `ψ' - ε h'(1)/2` bounded by
`2M`. -/
theorem exists_transform_pair_dualValue_ge {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {M : ℝ} (hM : ∀ z, |c z| ≤ M) {φ : X → ℝ} {ψ : Y → ℝ}
    (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ) :
    ∃ (φ' : X → ℝ) (ψ' : Y → ℝ) (a : ℝ),
      φ' = regularizedTransform h ε (c ∘ Prod.swap) ν (fun y ↦ ψ y + a) ∧
      ψ' = regularizedTransform h ε c μ φ' ∧
      IsBoundedMeasurable φ' ∧ IsBoundedMeasurable ψ' ∧
      regularizedDualValue h ε c μ ν φ ψ ≤ regularizedDualValue h ε c μ ν φ' ψ' ∧
      (∀ x, |φ' x - ε * deriv h 1 / 2| ≤ 2 * M) ∧
      (∀ y, |ψ' y - ε * deriv h 1 / 2| ≤ 2 * M) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 Bounded almost-everywhere convergence: if `φₙ → φ` `μ`-almost everywhere with a uniform
bound, the transforms converge at every `y`. In particular the graph of the transform is closed
under bounded almost-everywhere convergence. -/
theorem tendsto_regularizedTransform {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φs : ℕ → X → ℝ}
    {φ : X → ℝ} (hφs : ∀ n, IsBoundedMeasurable (φs n)) (hφ : IsBoundedMeasurable φ)
    (hbdd : ∃ C, ∀ n x, |φs n x| ≤ C)
    (hlim : ∀ᵐ x ∂μ, Tendsto (fun n ↦ φs n x) atTop (𝓝 (φ x))) (y : Y) :
    Tendsto (fun n ↦ regularizedTransform h ε c μ (φs n) y) atTop
      (𝓝 (regularizedTransform h ε c μ φ y)) := by
  sorry

/-- 2.2 For `klFun` the transform is the soft `c`-transform
`ψ(y) = -ε log ∫ exp((φ(x) - c(x, y))/ε) dμ(x)`. -/
theorem regularizedTransform_klFun {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y : Y) :
    regularizedTransform klFun ε c μ φ y =
      -ε * Real.log (∫ x, Real.exp ((φ x - c (x, y)) / ε) ∂μ) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.3 Strong duality with attainment by bounded measurable potentials (Di Marino–Gerolin,
Theorem 3.4 and 3.6): `C_ε.toReal` is the supremum of the dual value over bounded measurable pairs,
attained by a bounded pair. -/
theorem regularizedTransportCost_toReal_eq_iSup {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal =
        ⨆ p : {p : (X → ℝ) × (Y → ℝ) // IsBoundedMeasurable p.1 ∧ IsBoundedMeasurable p.2},
          regularizedDualValue h ε c μ ν p.1.1 p.1.2 ∧
      ∃ (φ : X → ℝ) (ψ : Y → ℝ), IsBoundedMeasurable φ ∧ IsBoundedMeasurable ψ ∧
        regularizedDualValue h ε c μ ν φ ψ =
          (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.3 For every maximizing bounded measurable pair the optimal coupling is
`(μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ - c)/ε))`. -/
theorem isRegularizedOptimal_potentialPlan {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ) :
    IsRegularizedOptimal h ε (fun z ↦ (c z : EReal)) (potentialPlan h ε c μ ν φ ψ) μ ν (μ.prod ν)
      lb := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.3 The four-way equivalence (Di Marino–Gerolin, Theorem 3.6): a bounded measurable pair
maximizes the dual value; each potential is almost everywhere the transform of the other; the
candidate `potentialPlan h ε c μ ν φ ψ` is a coupling; the dual value equals the regularized
cost. -/
theorem isMax_regularizedDualValue_tfae {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ) :
    List.TFAE
      [∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
          regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ,
        φ =ᵐ[μ] regularizedTransform h ε (c ∘ Prod.swap) ν ψ ∧
          ψ =ᵐ[ν] regularizedTransform h ε c μ φ,
        IsCoupling (potentialPlan h ε c μ ν φ ψ) μ ν,
        ((regularizedDualValue h ε c μ ν φ ψ : ℝ) : EReal) =
          regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb] := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.4 Item 1, full support and uniqueness of potentials: if
`ε (h'(1) - h'(0)) > 2 min {Δ_X(c), Δ_Y(c)}`, read as
`(ε : EReal) * (((deriv h 1 : ℝ) : EReal) - penaltyDerivZero h)` (Pinned conventions; it is `⊤`
when `h'(0) = -∞` and `ε > 0`, in particular for `klFun`), the optimal coupling
`π* = potentialPlan h ε c μ ν φ ψ` is equivalent to `μ ⊗ ν`,
`φ ⊕ ψ = c + ε h'(dπ*/d(μ ⊗ ν))` holds `μ ⊗ ν`-almost everywhere with `h' = deriv h` the
derivative on `(0, ∞)`, and the potentials are unique up to the gauge. -/
theorem potentials_unique_of_two_mul_osc_lt {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν]
    (hosc : ((2 * min (oscFst c) (oscSnd c) : ℝ) : EReal) <
      (ε : EReal) * (((deriv h 1 : ℝ) : EReal) - penaltyDerivZero h))
    {φ φ' : X → ℝ} {ψ ψ' : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hφ' : IsBoundedMeasurable φ') (hψ' : IsBoundedMeasurable ψ')
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ)
    (hmax' : regularizedDualValue h ε c μ ν φ' ψ' = regularizedDualValue h ε c μ ν φ ψ) :
    (potentialPlan h ε c μ ν φ ψ ≪ μ.prod ν ∧ μ.prod ν ≪ potentialPlan h ε c μ ν φ ψ) ∧
      (∀ᵐ z ∂(μ.prod ν), φ z.1 + ψ z.2 =
        c z + ε * deriv h ((potentialPlan h ε c μ ν φ ψ).rnDeriv (μ.prod ν) z).toReal) ∧
      ∃ a : ℝ, φ' =ᵐ[μ] (fun x ↦ φ x + a) ∧ ψ' =ᵐ[ν] (fun y ↦ ψ y - a) := by
  sorry

section Polish

variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]

include hconv hcont h1 hsl hsc hdiff in
/-- 2.2 The transform is continuous when `y ↦ c (x, y)` is continuous for every `x`. -/
theorem continuous_regularizedTransform {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    (hcy : ∀ x, Continuous fun y ↦ c (x, y)) {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X}
    [IsProbabilityMeasure μ] {φ : X → ℝ} (hφ : IsBoundedMeasurable φ) :
    Continuous (regularizedTransform h ε c μ φ) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 2.4 Item 2, connected support (Yang–Zhang, Theorem 14, without dual regularity): for a
continuous cost and a marginal with connected support, the potentials are unique up to the
gauge. -/
theorem potentials_unique_of_isConnected_support {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    (hcc : Continuous c) {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hconn : IsConnected μ.support ∨ IsConnected ν.support)
    {φ φ' : X → ℝ} {ψ ψ' : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hφ' : IsBoundedMeasurable φ') (hψ' : IsBoundedMeasurable ψ')
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ)
    (hmax' : regularizedDualValue h ε c μ ν φ' ψ' = regularizedDualValue h ε c μ ν φ ψ) :
    ∃ a : ℝ, φ' =ᵐ[μ] (fun x ↦ φ x + a) ∧ ψ' =ᵐ[ν] (fun y ↦ ψ y - a) := by
  sorry

end Polish

section Compact

variable {Ω₁ Ω₂ : Type*} [MetricSpace Ω₁] [CompactSpace Ω₁] [MeasurableSpace Ω₁] [BorelSpace Ω₁]
  [MetricSpace Ω₂] [CompactSpace Ω₂] [MeasurableSpace Ω₂] [BorelSpace Ω₂]

include hconv hcont h1 hsl in
/-- 2.5 Lorenz–Mahler, Theorem 3.1 with `P = λ₁ ⊗ λ₂`: for `λ_i` probability measures with
full support, `μ_i ≪ λ_i` probability measures of finite penalty, a continuous cost and `ε > 0`,
the regularized cost of the coerced cost is the supremum over continuous potentials, and the
primal problem has a minimizer when this value is finite. -/
theorem regularizedTransportCost_eq_iSup_continuous (lam₁ : Measure Ω₁) (lam₂ : Measure Ω₂)
    [IsProbabilityMeasure lam₁] [IsProbabilityMeasure lam₂] [lam₁.IsOpenPosMeasure]
    [lam₂.IsOpenPosMeasure]
    (μ : Measure Ω₁) (ν : Measure Ω₂) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : μ ≪ lam₁) (hν : ν ≪ lam₂) (hμh : densityPenalty h μ lam₁ ≠ ∞)
    (hνh : densityPenalty h ν lam₂ ≠ ∞) {c : Ω₁ × Ω₂ → ℝ} (hc : Continuous c) {ε : ℝ≥0}
    (hε : 0 < ε) (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) :
    regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (lam₁.prod lam₂) lb =
        ⨆ α : C(Ω₁, ℝ) × C(Ω₂, ℝ),
          ((∫ x, α.1 x ∂μ + ∫ y, α.2 y ∂ν -
            ε * ∫ z, penaltyConj h ((α.1 z.1 + α.2 z.2 - c z) / ε) ∂(lam₁.prod lam₂) : ℝ) : EReal) ∧
      (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (lam₁.prod lam₂) lb ≠ ⊤ →
        ∃ π : Measure (Ω₁ × Ω₂),
          IsRegularizedOptimal h ε (fun z ↦ (c z : EReal)) π μ ν (lam₁.prod lam₂) lb) := by
  sorry

end Compact

end Layer2

/-! ## Layer 3: finite spaces -/

section Layer3

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [MeasurableSpace ι] [MeasurableSingletonClass ι]
  [MeasurableSpace κ] [MeasurableSingletonClass κ]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

include hconv hcont h1 hsl hsc in
/-- 3.1 The minimum of the finite program is attained at a unique plan `π*(C)`. -/
theorem existsUnique_isMinOn_regularizedObjective {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) :
    ∃! π : _root_.Matrix ι κ ℝ, π ∈ _root_.Matrix.transportPolytope a b ∧
      Matrix.regularizedObjective h ε C a b π = Matrix.regularizedValue h ε C a b := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 3.1 Bridge: with `μ`, `ν` the measures of weights `a`, `b` and `c` the cost
`(i, j) ↦ C_ij` coerced to `EReal`, the finite value is
`(regularizedTransportCost h ε c μ ν (μ.prod ν) lb).toReal`. -/
theorem regularizedValue_eq_toReal {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1)
    (lb : IntegrableSplitLowerBound (fun z : ι × κ ↦ ((C z.1 z.2 : ℝ) : EReal)) (weightMeasure a)
      (weightMeasure b)) :
    Matrix.regularizedValue h ε C a b =
      (regularizedTransportCost h ε (fun z : ι × κ ↦ ((C z.1 z.2 : ℝ) : EReal)) (weightMeasure a)
        (weightMeasure b) ((weightMeasure a).prod (weightMeasure b)) lb).toReal := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 3.1 Bridge for the minimizer: the measure of weights `π*(C)` is the optimal coupling. -/
theorem isRegularizedOptimal_of_isMinOn {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1)
    (lb : IntegrableSplitLowerBound (fun z : ι × κ ↦ ((C z.1 z.2 : ℝ) : EReal)) (weightMeasure a)
      (weightMeasure b))
    {π : _root_.Matrix ι κ ℝ} (hπ : π ∈ _root_.Matrix.transportPolytope a b)
    (hmin : Matrix.regularizedObjective h ε C a b π = Matrix.regularizedValue h ε C a b) :
    IsRegularizedOptimal h ε (fun z : ι × κ ↦ ((C z.1 z.2 : ℝ) : EReal))
      (weightMeasure fun z : ι × κ ↦ π z.1 z.2) (weightMeasure a) (weightMeasure b)
      ((weightMeasure a).prod (weightMeasure b)) lb := by
  sorry

/-- 3.1 Bridge to the finite entropic theory, termwise: for positive weights of mass `1` and `π` in
the polytope, the objective for `klFun` is Tau Ceti's `Matrix.entropicTransportObjective`, at the
real parameter `(ε : ℝ)`. -/
theorem regularizedObjective_klFun (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1)
    {π : _root_.Matrix ι κ ℝ} (hπ : π ∈ _root_.Matrix.transportPolytope a b) :
    Matrix.regularizedObjective klFun ε C a b π =
      _root_.Matrix.entropicTransportObjective C (ε : ℝ) a b π := by
  sorry

/-- 3.1 Bridge to the finite entropic theory: for positive weights of mass `1`, the finite value
for `klFun` is Tau Ceti's `Matrix.entropicTransportValue` at the real parameter `(ε : ℝ)`. -/
theorem regularizedValue_klFun (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) :
    Matrix.regularizedValue klFun ε C a b = _root_.Matrix.entropicTransportValue C (ε : ℝ) a b := by
  sorry

/-- 3.2 The case `s₀ = -∞`: for `θ` injective with no zeros and `w` with nonzero entries, two
admissible pairs `(f, g)`, `(f', g')` for the same `π` differ by the gauge `(f + α, g - α)`. -/
theorem eq_add_gauge_of_admissible [Nonempty ι] [Nonempty κ] (w C π : _root_.Matrix ι κ ℝ)
    (hw : ∀ i j, w i j ≠ 0) {ε : ℝ} (hε : 0 < ε) {θ : ℝ → ℝ} (hθinj : Function.Injective θ)
    (hθ : ∀ s, θ s ≠ 0) {f f' : ι → ℝ} {g g' : κ → ℝ}
    (hfg : ∀ i j, π i j = w i j * θ ((f i + g j - C i j) / ε))
    (hfg' : ∀ i j, π i j = w i j * θ ((f' i + g' j - C i j) / ε)) :
    ∃ α : ℝ, (∀ i, f' i = f i + α) ∧ ∀ j, g' j = g j - α := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 3.4 Dependence on the cost: in the setting of §3.1 (positive weights of mass `1`, `ε > 0`),
`C ↦ regularizedValue h ε C a b` is concave on the space of real matrices. -/
theorem concaveOn_regularizedValue {ε : ℝ≥0} (hε : 0 < ε) {a : ι → ℝ} {b : κ → ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) :
    ConcaveOn ℝ univ fun C : _root_.Matrix ι κ ℝ ↦ Matrix.regularizedValue h ε C a b := by
  sorry

section Gradient

open scoped Matrix.Norms.Frobenius

include hconv hcont h1 hsl hsc in
/-- 3.4 The value is differentiable in the cost, with gradient `π*(C)` for the Frobenius inner
product: `H ↦ ∑ π*_ij(C) H_ij`. -/
theorem hasGradientAt_regularizedValue {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) {π : _root_.Matrix ι κ ℝ} (hπ : π ∈ _root_.Matrix.transportPolytope a b)
    (hmin : Matrix.regularizedObjective h ε C a b π = Matrix.regularizedValue h ε C a b) :
    HasGradientAt (fun D : _root_.Matrix ι κ ℝ ↦ Matrix.regularizedValue h ε D a b) π C := by
  sorry

end Gradient

end Layer3

/-! ### 3.5 The finite dual objective -/

section Layer3Dual

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 3.5 The finite dual objective, the README's body verbatim:
`∑ a_i f_i + ∑ b_j g_j - ε ∑ a_i b_j h*((f_i + g_j - C_ij)/ε)`. -/
def Matrix.regularizedDualObjective (h : ℝ → ℝ) (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ) (a : ι → ℝ)
    (b : κ → ℝ) (f : ι → ℝ) (g : κ → ℝ) : ℝ :=
  ∑ i, a i * f i + ∑ j, b j * g j -
    ε * ∑ i, ∑ j, a i * b j * penaltyConj h ((f i + g j - C i j) / ε)

variable [MeasurableSpace ι] [MeasurableSingletonClass ι] [MeasurableSpace κ]
  [MeasurableSingletonClass κ]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

include hconv hcont h1 hsl in
/-- 3.5 Bridge: for positive weights of mass `1`, the finite dual objective is the dual value of
§2.1 for the measures of weights `a`, `b` and the cost `(i, j) ↦ C_ij`. -/
theorem regularizedDualObjective_eq_regularizedDualValue {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) (f : ι → ℝ) (g : κ → ℝ) :
    Matrix.regularizedDualObjective h ε C a b f g =
      regularizedDualValue h ε (fun z : ι × κ ↦ C z.1 z.2) (weightMeasure a) (weightMeasure b)
        f g := by
  sorry

include hconv hcont h1 hsl in
/-- 3.5 Invariance under the gauge `(f + s, g - s)`. -/
theorem regularizedDualObjective_gauge {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) (f : ι → ℝ) (g : κ → ℝ) (s : ℝ) :
    Matrix.regularizedDualObjective h ε C a b (fun i ↦ f i + s) (fun j ↦ g j - s) =
      Matrix.regularizedDualObjective h ε C a b f g := by
  sorry

include hconv hcont h1 hsl in
/-- 3.5 The finite dual objective is concave in `(f, g)`. -/
theorem concaveOn_regularizedDualObjective {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) :
    ConcaveOn ℝ univ fun p : (ι → ℝ) × (κ → ℝ) ↦
      Matrix.regularizedDualObjective h ε C a b p.1 p.2 := by
  sorry

include hconv hcont h1 hsl in
/-- 3.5 Weak duality: the finite dual objective is at most the objective of every plan in the
polytope (Fenchel–Young). -/
theorem regularizedDualObjective_le_regularizedObjective {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) (f : ι → ℝ) (g : κ → ℝ)
    {π : _root_.Matrix ι κ ℝ} (hπ : π ∈ _root_.Matrix.transportPolytope a b) :
    Matrix.regularizedDualObjective h ε C a b f g ≤ Matrix.regularizedObjective h ε C a b π := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 3.5 For regular `h`, `(f, g)` maximizes the finite dual objective exactly when the matrix
`a_i b_j (h*)'((f_i + g_j - C_ij)/ε)` is the minimizer `π*(C)` of §3.1, and the maximum is
`regularizedValue h ε C a b`. (The README's third equivalent condition, the vanishing of the
partial derivatives, is not restated.) -/
theorem isMaxOn_regularizedDualObjective_iff {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) (f : ι → ℝ) (g : κ → ℝ) :
    ((∀ f' g', Matrix.regularizedDualObjective h ε C a b f' g' ≤
        Matrix.regularizedDualObjective h ε C a b f g) ↔
      ((fun i j ↦ a i * b j * penaltyConjDeriv h ((f i + g j - C i j) / ε)) ∈
          _root_.Matrix.transportPolytope a b ∧
        Matrix.regularizedObjective h ε C a b
            (fun i j ↦ a i * b j * penaltyConjDeriv h ((f i + g j - C i j) / ε)) =
          Matrix.regularizedValue h ε C a b)) ∧
    ⨆ p : (ι → ℝ) × (κ → ℝ), Matrix.regularizedDualObjective h ε C a b p.1 p.2 =
      Matrix.regularizedValue h ε C a b := by
  sorry

end Layer3Dual

/-! ## Layer 4: the generalized Sinkhorn algorithm -/

section Layer4

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

include hconv hcont h1 hsl hsc hdiff in
/-- 4.1 `π_n`, the candidate of `(φ_n, ψ_n)`, has first marginal `μ`, and `π'_n`, the candidate of
`(φ_n, ψ_{n+1})`, has second marginal `ν`, exactly. -/
theorem sinkhorn_marginals {c : X × Y → ℝ} (hc : IsBoundedMeasurable c) {ε : ℝ≥0} (hε : 0 < ε)
    {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {ψ₀ : Y → ℝ} (hψ₀ : IsBoundedMeasurable ψ₀) (n : ℕ) :
    (potentialPlan h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ n).2).fst = μ ∧
      (potentialPlan h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ (n + 1)).2).snd = ν := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 4.1 The dual values are nondecreasing along
`(φ₀, ψ₀), (φ₀, ψ₁), (φ₁, ψ₁), (φ₁, ψ₂), …`. -/
theorem sinkhorn_dualValue_mono {c : X × Y → ℝ} (hc : IsBoundedMeasurable c) {ε : ℝ≥0}
    (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {ψ₀ : Y → ℝ} (hψ₀ : IsBoundedMeasurable ψ₀) (n : ℕ) :
    regularizedDualValue h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ n).2 ≤
      regularizedDualValue h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ (n + 1)).2 ∧
    regularizedDualValue h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ (n + 1)).2 ≤
      regularizedDualValue h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ (n + 1)).1
        (regularizedSinkhorn h ε c μ ν ψ₀ (n + 1)).2 := by
  sorry

section Polish

variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]

include hconv hcont h1 hsl hsc hdiff in
/-- 4.2 The dual values along the Sinkhorn sequence converge to the regularized cost. -/
theorem tendsto_sinkhorn_dualValue {c : X × Y → ℝ} (hc : IsBoundedMeasurable c) {ε : ℝ≥0}
    (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {ψ₀ : Y → ℝ} (hψ₀ : IsBoundedMeasurable ψ₀) :
    Tendsto (fun n ↦ regularizedDualValue h ε c μ ν (regularizedSinkhorn h ε c μ ν ψ₀ n).1
        (regularizedSinkhorn h ε c μ ν ψ₀ n).2) atTop
      (𝓝 (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal) := by
  sorry

end Polish

end Layer4

/-! ## Layer 5: the small-regularization limit -/

section Layer5

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h)

/-- 5.2 Finite-penalty recovery (hypothesis): every coupling is approximated in cost by couplings
of finite penalty against `μ ⊗ ν`. -/
def FinitePenaltyRecovery (h : ℝ → ℝ) (c : X × Y → EReal) (μ : Measure X) (ν : Measure Y)
    (lb : IntegrableSplitLowerBound c μ ν) : Prop :=
  ∀ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν), ∀ δ : ℝ, 0 < δ →
    ∃ (σ : Measure (X × Y)) (hσ : IsCoupling σ μ ν), densityPenalty h σ (μ.prod ν) ≠ ∞ ∧
      planCostBddBelow σ hσ lb ≤ planCostBddBelow π hπ lb + (δ : EReal)

/-- 5.2 Weak recovery (hypothesis), on Polish spaces with their Borel σ-algebras: every coupling
is a weak limit of couplings of finite penalty whose costs have limsup at most its cost. -/
def WeakRecovery [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
    [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]
    (h : ℝ → ℝ) (c : X × Y → EReal) (μ : ProbabilityMeasure X) (ν : ProbabilityMeasure Y)
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y)) : Prop :=
  ∀ (π : ProbabilityMeasure (X × Y)) (hπ : IsCoupling (π : Measure (X × Y)) μ ν),
    ∃ (σ : ℕ → ProbabilityMeasure (X × Y)) (hσ : ∀ k, IsCoupling (σ k : Measure (X × Y)) μ ν),
      (∀ k, densityPenalty h (σ k : Measure (X × Y)) ((μ : Measure X).prod ν) ≠ ∞) ∧
        Tendsto σ atTop (𝓝 π) ∧
        limsup (fun k ↦ planCostBddBelow (σ k : Measure (X × Y)) (hσ k) lb) atTop ≤
          planCostBddBelow (π : Measure (X × Y)) hπ lb

/-- 5.1 Monotonicity in `ε`. -/
theorem regularizedTransportCost_mono_eps {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y}
    (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    Monotone fun ε : ℝ≥0 ↦ regularizedTransportCost h ε c μ ν P lb := by
  sorry

/-- 5.1 The value is less than `⊤` for one `ε > 0` exactly when it is for every `ε > 0`. -/
theorem regularizedTransportCost_lt_top_iff_forall {c : X × Y → EReal} {μ : Measure X}
    {ν : Measure Y} (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    (∃ ε : ℝ≥0, 0 < ε ∧ regularizedTransportCost h ε c μ ν P lb < ⊤) ↔
      ∀ ε : ℝ≥0, 0 < ε → regularizedTransportCost h ε c μ ν P lb < ⊤ := by
  sorry

/-- 5.1 `⨅ ε > 0, C_ε` is the infimum of the cost over the couplings of finite penalty, and
`C_ε` converges to it as `ε ↓ 0`. -/
theorem iInf_regularizedTransportCost {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y}
    (P : Measure (X × Y))
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) :
    ⨅ (ε : ℝ≥0) (_ : 0 < ε), regularizedTransportCost h ε c μ ν P lb =
        ⨅ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν) (_ : densityPenalty h π P ≠ ∞),
          planCostBddBelow π hπ lb ∧
      Tendsto (fun ε : ℝ≥0 ↦ regularizedTransportCost h ε c μ ν P lb) (𝓝[>] 0)
        (𝓝 (⨅ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν) (_ : densityPenalty h π P ≠ ∞),
          planCostBddBelow π hπ lb)) := by
  sorry

/-- 5.2 Block approximation: for measurable maps `p`, `q` to finite types with measurable
singletons and a coupling `π` of probability measures, the cell masses of `π` are absolutely
continuous with respect to those of `μ ⊗ ν` (the hypothesis of Tau Ceti's
`TauCeti.IsCoupling.isCoupling_fitLaw_prodMap`). -/
theorem map_prodMap_absolutelyContinuous {π : Measure (X × Y)} {μ : Measure X}
    {ν : Measure Y} {ι κ : Type*} [MeasurableSpace ι] [MeasurableSpace κ] {p : X → ι} {q : Y → κ}
    [Finite ι] [Finite κ] [MeasurableSingletonClass ι] [MeasurableSingletonClass κ]
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (hπ : IsCoupling π μ ν) (hp : Measurable p)
    (hq : Measurable q) :
    π.map (Prod.map p q) ≪ (μ.prod ν).map (Prod.map p q) := by
  sorry

/-- 5.2 Block approximation: with no absolute-continuity hypothesis, the block approximation
`(μ ⊗ ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))` is a coupling of `μ` and `ν` with the cell
masses of `π`. -/
theorem isCoupling_fitLaw_prodMap_of_finite {π : Measure (X × Y)} {μ : Measure X}
    {ν : Measure Y} {ι κ : Type*} [MeasurableSpace ι] [MeasurableSpace κ] {p : X → ι} {q : Y → κ}
    [Finite ι] [Finite κ] [MeasurableSingletonClass ι] [MeasurableSingletonClass κ]
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (hπ : IsCoupling π μ ν) (hp : Measurable p)
    (hq : Measurable q) :
    IsCoupling ((μ.prod ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))) μ ν ∧
      ((μ.prod ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))).map (Prod.map p q) =
        π.map (Prod.map p q) := by
  sorry

/-- 5.2 Block approximation (Tier B): for measurable maps `p`, `q` to finite types and a coupling
`π`, the block approximation `(μ ⊗ ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))` has finite
penalty for every function `h : ℝ → ℝ`, with no hypothesis on `h` and none of absolute continuity
(generalizing `TauCeti.IsCoupling.exists_isCoupling_klDiv_ne_top_map_prodMap_eq`). -/
theorem densityPenalty_fitLaw_prodMap_ne_top {π : Measure (X × Y)} {μ : Measure X}
    {ν : Measure Y} {ι κ : Type*} [MeasurableSpace ι] [MeasurableSpace κ] {p : X → ι} {q : Y → κ}
    [Finite ι] [Finite κ] [MeasurableSingletonClass ι] [MeasurableSingletonClass κ]
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (hπ : IsCoupling π μ ν) (hp : Measurable p)
    (hq : Measurable q) :
    densityPenalty h ((μ.prod ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))) (μ.prod ν) ≠ ∞ := by
  sorry

/-- 5.2 Finite-penalty recovery holds exactly when `C_ε → C₀` as `ε ↓ 0`. -/
theorem finitePenaltyRecovery_iff_tendsto {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound c μ ν) :
    FinitePenaltyRecovery h c μ ν lb ↔
      Tendsto (fun ε : ℝ≥0 ↦ regularizedTransportCost h ε c μ ν (μ.prod ν) lb) (𝓝[>] 0)
        (𝓝 (transportCostBddBelow c μ ν lb)) := by
  sorry

/-- 5.2 Weak recovery implies finite-penalty recovery, on Polish spaces. -/
theorem WeakRecovery.finitePenaltyRecovery {X Y : Type*}
    [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
    [TopologicalSpace Y] [PolishSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {c : X × Y → EReal} {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y}
    {lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y)}
    (hw : WeakRecovery h c μ ν lb) :
    FinitePenaltyRecovery h c (μ : Measure X) (ν : Measure Y) lb := by
  sorry

/-- 5.2 Regime 1, partition cells: for a real cost such that for every `η > 0` there are
measurable maps `p`, `q` to finite types with `c (x, y) ≤ c (x', y') + η` whenever `p x = p x'` and
`q y = q y'`, finite-penalty recovery holds. -/
theorem finitePenaltyRecovery_of_partition {c : X × Y → ℝ} {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    (hpart : ∀ η : ℝ, 0 < η → ∃ (ι κ : Type) (_ : MeasurableSpace ι) (_ : MeasurableSpace κ)
      (_ : Finite ι) (_ : Finite κ) (p : X → ι) (q : Y → κ), Measurable p ∧ Measurable q ∧
        ∀ x x' y y', p x = p x' → q y = q y' → c (x, y) ≤ c (x', y') + η) :
    FinitePenaltyRecovery h (fun z ↦ (c z : EReal)) μ ν lb := by
  sorry

section Polish

variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]

/-- 5.2 Regime 2, continuous costs dominated by split terms: for a continuous real cost with
`|c (x, y)| ≤ a x + b y` for nonnegative integrable `a`, `b`, weak recovery holds. -/
theorem weakRecovery_of_continuous_le_add {c : X × Y → ℝ} (hc : Continuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} {a : X → ℝ} {b : Y → ℝ}
    (ha : ∀ x, 0 ≤ a x) (hb : ∀ y, 0 ≤ b y) (hai : Integrable a (μ : Measure X))
    (hbi : Integrable b (ν : Measure Y)) (hab : ∀ x y, |c (x, y)| ≤ a x + b y)
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) (μ : Measure X) (ν : Measure Y)) :
    WeakRecovery h (fun z ↦ (c z : EReal)) μ ν lb := by
  sorry

include hconv hcont h1 hsl in
/-- 5.3 Cluster points of optimal couplings are optimal plans: if `C_ε → C₀ < ⊤` and `π_n` is
optimal for `ε_n ↓ 0` with `π_n → π` weakly, then `π` is an optimal plan, for a lower
semicontinuous cost. -/
theorem isRegularizedOptimal_zero_of_tendsto {c : X × Y → EReal} (hc : LowerSemicontinuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hlim : Tendsto (fun ε : ℝ≥0 ↦ regularizedTransportCost h ε c μ ν P lb) (𝓝[>] 0)
      (𝓝 (transportCostBddBelow c μ ν lb)))
    (hfin : transportCostBddBelow c μ ν lb < ⊤) {ε : ℕ → ℝ≥0} (hε : Tendsto ε atTop (𝓝[>] 0))
    {π : ℕ → ProbabilityMeasure (X × Y)} {π₀ : ProbabilityMeasure (X × Y)}
    (hopt : ∀ n, IsRegularizedOptimal h (ε n) c (π n : Measure (X × Y)) μ ν P lb)
    (hπ : Tendsto π atTop (𝓝 π₀)) :
    IsRegularizedOptimal h 0 c (π₀ : Measure (X × Y)) μ ν P lb := by
  sorry

include hconv hcont h1 hsl in
/-- 5.3 Γ-convergence: under weak recovery, for every sequence `ε_n ↓ 0` the functionals
`π ↦ planCostBddBelow π hπ lb + ε_n * densityPenalty h π (μ ⊗ ν)` on `Coupling μ ν` Γ-converge to
`π ↦ planCostBddBelow π hπ lb`, in Tau Ceti's sense. -/
theorem tendstoGamma_regularized {c : X × Y → EReal} (hc : LowerSemicontinuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y}
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hrec : WeakRecovery h c μ ν lb) {ε : ℕ → ℝ≥0} (hε : Tendsto ε atTop (𝓝[>] 0)) :
    TendstoGamma
      (fun n (π : Coupling μ ν) ↦ planCostBddBelow (π.1 : Measure (X × Y)) π.2 lb +
        (ε n : EReal) *
          ((densityPenalty h (π.1 : Measure (X × Y)) ((μ : Measure X).prod ν) : ℝ≥0∞) : EReal))
      (fun π : Coupling μ ν ↦ planCostBddBelow (π.1 : Measure (X × Y)) π.2 lb) := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 5.4 Item 1: if some optimal plan `σ` has finite penalty,
`C₀ ≤ C_ε ≤ C₀ + ε densityPenalty σ`. -/
theorem selection_bounds {c : X × Y → EReal} {μ : Measure X} {ν : Measure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c μ ν) {σ : Measure (X × Y)}
    (hσ : IsRegularizedOptimal h 0 c σ μ ν P lb) (hσP : densityPenalty h σ P ≠ ∞) (ε : ℝ≥0) :
    transportCostBddBelow c μ ν lb ≤ regularizedTransportCost h ε c μ ν P lb ∧
      regularizedTransportCost h ε c μ ν P lb ≤
        transportCostBddBelow c μ ν lb +
          (ε : EReal) * ((densityPenalty h σ P : ℝ≥0∞) : EReal) := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 5.4 Item 2: among optimal plans there is exactly one, `πₘ`, of least penalty, when some
optimal plan has finite penalty (lower semicontinuous cost on Polish spaces). -/
theorem existsUnique_least_penalty_optimalPlan {c : X × Y → EReal} (hc : LowerSemicontinuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hfin : transportCostBddBelow c μ ν lb < ⊤) {σ : Measure (X × Y)}
    (hσ : IsRegularizedOptimal h 0 c σ μ ν P lb) (hσP : densityPenalty h σ P ≠ ∞) :
    ∃! πₘ : Measure (X × Y), IsRegularizedOptimal h 0 c πₘ μ ν P lb ∧
      ∀ π : Measure (X × Y), IsRegularizedOptimal h 0 c π μ ν P lb →
        densityPenalty h πₘ P ≤ densityPenalty h π P := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 5.4 Item 4: the densities of the optimal couplings `π_ε` converge in `L¹(P)` to that of the
least-penalty optimal plan `πₘ`, so `π_ε → πₘ` in total variation. -/
theorem tendsto_rnDeriv_L1_selection {c : X × Y → EReal} (hc : LowerSemicontinuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hfin : transportCostBddBelow c μ ν lb < ⊤) {σ : Measure (X × Y)}
    (hσ : IsRegularizedOptimal h 0 c σ μ ν P lb) (hσP : densityPenalty h σ P ≠ ∞)
    {πₘ : Measure (X × Y)} (hπₘ : IsRegularizedOptimal h 0 c πₘ μ ν P lb)
    (hleast : ∀ π : Measure (X × Y), IsRegularizedOptimal h 0 c π μ ν P lb →
      densityPenalty h πₘ P ≤ densityPenalty h π P)
    {ε : ℕ → ℝ≥0} (hε : Tendsto ε atTop (𝓝[>] 0)) {π : ℕ → Measure (X × Y)}
    (hopt : ∀ n, IsRegularizedOptimal h (ε n) c (π n) μ ν P lb) :
    Tendsto (fun n ↦ ∫⁻ z, ENNReal.ofReal |((π n).rnDeriv P z).toReal - (πₘ.rnDeriv P z).toReal| ∂P)
      atTop (𝓝 0) := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 5.4 Item 5: `(C_ε - C₀)/ε → densityPenalty h πₘ P`. -/
theorem tendsto_selection_quotient {c : X × Y → EReal} (hc : LowerSemicontinuous c)
    {μ : ProbabilityMeasure X} {ν : ProbabilityMeasure Y} {P : Measure (X × Y)}
    [IsProbabilityMeasure P]
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hfin : transportCostBddBelow c μ ν lb < ⊤) {σ : Measure (X × Y)}
    (hσ : IsRegularizedOptimal h 0 c σ μ ν P lb) (hσP : densityPenalty h σ P ≠ ∞)
    {πₘ : Measure (X × Y)} (hπₘ : IsRegularizedOptimal h 0 c πₘ μ ν P lb)
    (hleast : ∀ π : Measure (X × Y), IsRegularizedOptimal h 0 c π μ ν P lb →
      densityPenalty h πₘ P ≤ densityPenalty h π P) :
    Tendsto (fun ε : ℝ≥0 ↦
        (regularizedTransportCost h ε c μ ν P lb - transportCostBddBelow c μ ν lb) /
          (ε : EReal)) (𝓝[>] 0) (𝓝 ((densityPenalty h πₘ P : ℝ≥0∞) : EReal)) := by
  sorry

end Polish

end Layer5

/-! ## Layer 5, continued: block products and rates -/

section Layer5Rates

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- 5.5 The block product of a coupling `σ` for a finite family of cells `C`, the README's body
verbatim: on each cell, `σ` is replaced by `σ (C k)` times the product of the two marginals of
the conditional law `ProbabilityTheory.cond σ (C k)` (the zero measure when `σ (C k) = 0`). -/
def blockProduct {κ : Type*} [Fintype κ] (σ : Measure (X × Y)) (C : κ → Set (X × Y)) :
    Measure (X × Y) :=
  ∑ k, σ (C k) •
    ((ProbabilityTheory.cond σ (C k)).map Prod.fst).prod
      ((ProbabilityTheory.cond σ (C k)).map Prod.snd)

variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)

/-- 5.5 The block product of a coupling for a finite measurable partition is a coupling. The
partition is written as three hypotheses: measurable cells, pairwise disjoint, covering. -/
theorem isCoupling_blockProduct {κ : Type*} [Fintype κ] {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {σ : Measure (X × Y)}
    (hσ : IsCoupling σ μ ν) {C : κ → Set (X × Y)} (hC : ∀ k, MeasurableSet (C k))
    (hdisj : Pairwise (Function.onFun Disjoint C)) (hcov : ⋃ k, C k = univ) :
    IsCoupling (blockProduct σ C) μ ν := by
  sorry

include hconv hcont h1 in
/-- 5.5 The penalty of the block product is at most
`I_h(w) = ∑_k (w_k² h(1/w_k) + w_k (1 - w_k) h(0))`, `w_k = σ(C_k)`, written out; a term with
`w_k = 0` is `0` because `0 ^ 2 * h (1 / 0) = 0` in Lean. -/
theorem densityPenalty_blockProduct_le {κ : Type*} [Fintype κ] {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {σ : Measure (X × Y)}
    (hσ : IsCoupling σ μ ν) {C : κ → Set (X × Y)} (hC : ∀ k, MeasurableSet (C k))
    (hdisj : Pairwise (Function.onFun Disjoint C)) (hcov : ⋃ k, C k = univ) :
    densityPenalty h (blockProduct σ C) (μ.prod ν) ≤
      ENNReal.ofReal (∑ k, ((σ (C k)).toReal ^ 2 * h (1 / (σ (C k)).toReal) +
        (σ (C k)).toReal * (1 - (σ (C k)).toReal) * h 0)) := by
  sorry

/-- 5.5 `I_h(w) = (K - 1)/2` for `quadPenalty`, `K` the number of positive weights. -/
theorem sum_quadPenalty_blockWeights {κ : Type*} [Fintype κ] {w : κ → ℝ} (hw : ∀ k, 0 ≤ w k)
    (hw1 : ∑ k, w k = 1) :
    ∑ k, (w k ^ 2 * quadPenalty (1 / w k) + w k * (1 - w k) * quadPenalty 0) =
      (((Finset.univ.filter fun k ↦ 0 < w k).card : ℝ) - 1) / 2 := by
  sorry

/-- 5.5 `I_h(w) = ∑_k w_k log(1/w_k) ≤ log K` for `klFun`. -/
theorem sum_klFun_blockWeights {κ : Type*} [Fintype κ] {w : κ → ℝ} (hw : ∀ k, 0 ≤ w k)
    (hw1 : ∑ k, w k = 1) :
    ∑ k, (w k ^ 2 * klFun (1 / w k) + w k * (1 - w k) * klFun 0) =
        ∑ k, w k * Real.log (1 / w k) ∧
      ∑ k, w k * Real.log (1 / w k) ≤
        Real.log ((Finset.univ.filter fun k ↦ 0 < w k).card : ℝ) := by
  sorry

/-- 5.5 For the cells `X ×ˢ B j` of a finite measurable partition of `Y` with cell map `q`
(`B j = q ⁻¹' {j}`), the block product is the block approximation of §5.2 taken in the second
variable, `(μ ⊗ ν).fitLaw (Prod.map id q) (σ.map (Prod.map id q))`, and its weights are
`ν (B j)`. -/
theorem blockProduct_prod_eq_fitLaw {ι : Type*} [Fintype ι] [MeasurableSpace ι]
    [MeasurableSingletonClass ι] {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {σ : Measure (X × Y)} (hσ : IsCoupling σ μ ν) {q : Y → ι}
    (hq : Measurable q) :
    blockProduct σ (fun j ↦ univ ×ˢ (q ⁻¹' {j})) =
        (μ.prod ν).fitLaw (Prod.map id q) (σ.map (Prod.map id q)) ∧
      ∀ j, σ (univ ×ˢ (q ⁻¹' {j})) = ν (q ⁻¹' {j}) := by
  sorry


section Lipschitz

variable [MetricSpace Y] [PolishSpace Y] [BorelSpace Y]

include hconv hcont h1 in
/-- 5.6 For a measurable cost with `|c(x, y) - c(x, y')| ≤ L dist(y, y')` and a finite measurable
partition of `Y` with cell map `q` (cells `q ⁻¹' {j}`) whose cells of positive `ν`-measure have
diameter at most `δ`, `C_ε ≤ C₀ + L δ + ε I_h(w)` for every `ε ≥ 0`, `w_j = ν(q ⁻¹' {j})`,
`I_h(w)` written out. -/
theorem regularizedTransportCost_le_add_of_lipschitz {c : X × Y → ℝ} (hc : Measurable c)
    {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {L : ℝ}
    (hL : ∀ x y y', |c (x, y) - c (x, y')| ≤ L * dist y y') {ι : Type*} [Fintype ι]
    [MeasurableSpace ι] [MeasurableSingletonClass ι] {q : Y → ι} (hq : Measurable q) {δ : ℝ}
    (hδ : ∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ)
      (ε : ℝ≥0) :
    regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb ≤
      transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb + ((L * δ : ℝ) : EReal) +
        (ε : EReal) * ((∑ j, ((ν (q ⁻¹' {j})).toReal ^ 2 * h (1 / (ν (q ⁻¹' {j})).toReal) +
          (ν (q ⁻¹' {j})).toReal * (1 - (ν (q ⁻¹' {j})).toReal) * h 0) : ℝ) : EReal) := by
  sorry

/-- 5.6 The rate for `quadPenalty` (Eckstein–Nutz, Theorem 3.3): if for every `δ ∈ (0, δ₀]`
there is a partition as in `regularizedTransportCost_le_add_of_lipschitz` with at most `A δ^{-d}`
cells of positive measure, then `C_ε ≤ C₀ + (L + A/2) ε^{1/(d+1)}` for `0 < ε ≤ δ₀^{d+1}`. The
partitions are indexed by `Fin N`. -/
theorem regularizedTransportCost_quadPenalty_le_rate_of_lipschitz {c : X × Y → ℝ}
    (hc : Measurable c) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {L : ℝ}
    (hL : ∀ x y y', |c (x, y) - c (x, y')| ≤ L * dist y y') {A d δ₀ : ℝ} (hA : 0 < A)
    (hd : 0 < d) (hδ₀ : 0 < δ₀)
    (hcover : ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ → ∃ (N : ℕ) (q : Y → Fin N), Measurable q ∧
      (∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ) ∧
      ((Finset.univ.filter fun j ↦ ν (q ⁻¹' {j}) ≠ 0).card : ℝ) ≤ A * δ ^ (-d))
    (ε : ℝ≥0) (hε : 0 < ε) (hεδ : (ε : ℝ) ≤ δ₀ ^ (d + 1)) :
    regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb ≤
      transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb +
        (((L + A / 2) * (ε : ℝ) ^ (1 / (d + 1)) : ℝ) : EReal) := by
  sorry

/-- 5.6 The rate for `powPenalty p`, `1 < p ≤ 2`:
`C_ε ≤ C₀ + (L + A^{p-1}/(p(p - 1))) ε^{1/((p-1)d+1)}` for `0 < ε ≤ δ₀^{(p-1)d+1}`. -/
theorem regularizedTransportCost_powPenalty_le_rate_of_lipschitz {c : X × Y → ℝ}
    (hc : Measurable c) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {L : ℝ}
    (hL : ∀ x y y', |c (x, y) - c (x, y')| ≤ L * dist y y') {A d δ₀ : ℝ} (hA : 0 < A)
    (hd : 0 < d) (hδ₀ : 0 < δ₀)
    (hcover : ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ → ∃ (N : ℕ) (q : Y → Fin N), Measurable q ∧
      (∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ) ∧
      ((Finset.univ.filter fun j ↦ ν (q ⁻¹' {j}) ≠ 0).card : ℝ) ≤ A * δ ^ (-d))
    {p : ℝ} (hp : 1 < p) (hp2 : p ≤ 2)
    (ε : ℝ≥0) (hε : 0 < ε) (hεδ : (ε : ℝ) ≤ δ₀ ^ ((p - 1) * d + 1)) :
    regularizedTransportCost (powPenalty p) ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb ≤
      transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb +
        (((L + A ^ (p - 1) / (p * (p - 1))) * (ε : ℝ) ^ (1 / ((p - 1) * d + 1)) : ℝ) : EReal) := by
  sorry

/-- 5.6 The rate for `klFun`: `C_ε ≤ C₀ + d ε log(1/ε) + (L + log A) ε` for `0 < ε ≤ δ₀`. -/
theorem regularizedTransportCost_klFun_le_rate_of_lipschitz {c : X × Y → ℝ}
    (hc : Measurable c) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {L : ℝ}
    (hL : ∀ x y y', |c (x, y) - c (x, y')| ≤ L * dist y y') {A d δ₀ : ℝ} (hA : 0 < A)
    (hd : 0 < d) (hδ₀ : 0 < δ₀)
    (hcover : ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ → ∃ (N : ℕ) (q : Y → Fin N), Measurable q ∧
      (∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ) ∧
      ((Finset.univ.filter fun j ↦ ν (q ⁻¹' {j}) ≠ 0).card : ℝ) ≤ A * δ ^ (-d))
    (ε : ℝ≥0) (hε : 0 < ε) (hεδ : (ε : ℝ) ≤ δ₀) :
    regularizedTransportCost klFun ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb ≤
      transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb +
        ((d * ε * Real.log (1 / ε) + (L + Real.log A) * ε : ℝ) : EReal) := by
  sorry

end Lipschitz

/-- 5.6 The covering hypothesis for `ν` carried by the cube `[-R, R]^d` of
`EuclideanSpace ℝ (Fin d)`, with `A = (4R√d)^d` and `δ₀ = 2R√d`. `R > 0` and `d ≥ 1` are added:
for `R = 0` the constant `A` is `0` and no partition has at most `0` cells of positive measure. -/
theorem exists_partition_of_cube {d : ℕ} (hd : 1 ≤ d) {R : ℝ} (hR : 0 < R)
    {ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure ν]
    (hν : ν {y | ∀ i, |y i| ≤ R}ᶜ = 0) {δ : ℝ} (hδ : 0 < δ) (hδ₀ : δ ≤ 2 * R * √d) :
    ∃ (N : ℕ) (q : EuclideanSpace ℝ (Fin d) → Fin N), Measurable q ∧
      (∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ) ∧
      ((Finset.univ.filter fun j ↦ ν (q ⁻¹' {j}) ≠ 0).card : ℝ) ≤
        (4 * R * √d) ^ d * δ ^ (-(d : ℝ)) := by
  sorry

section Quadratic

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

/-- 5.7 Item 1, block products move the quadratic cost to second order: for marginals of finite
second moment, a coupling `σ` and a finite measurable partition `C` of `E × E` whose cells of
positive `σ`-measure have diameter at most `δ` for the Euclidean metric of `WithLp 2 (E × E)`,
`|∫ c d(blockProduct σ C) - ∫ c dσ| ≤ δ²/4`, `c(x, y) = ‖x - y‖²/2`; and hence
`C_ε ≤ ∫ c dσ + δ²/4 + ε I_h(w)`. The first two integrals are Bochner integrals, which are the
README's `∫ c dπ` for this nonnegative cost of finite integral. -/
theorem abs_integral_blockProduct_sub_le {μ ν : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (hμ : MemLp (fun x : EuclideanSpace ℝ (Fin d) ↦ x) 2 μ)
      (hν : MemLp (fun y : EuclideanSpace ℝ (Fin d) ↦ y) 2 ν)
    {σ : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))} (hσ : IsCoupling σ μ ν)
      {κ : Type*} [Fintype κ]
    {C : κ → Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
      (hC : ∀ k, MeasurableSet (C k))
    (hdisj : Pairwise (Function.onFun Disjoint C)) (hcov : ⋃ k, C k = univ) {δ : ℝ}
    (hδ : ∀ k, σ (C k) ≠ 0 →
      Bornology.IsBounded
        (WithLp.toLp 2 '' C k : Set
          (WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)))) ∧
        Metric.diam
          (WithLp.toLp 2 '' C k : Set
            (WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)))) ≤ δ)
    (lb : IntegrableSplitLowerBound
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
        ((‖z.1 - z.2‖ ^ 2 / 2 : ℝ) : EReal)) μ ν)
    (ε : ℝ≥0) :
    |∫ z, ‖z.1 - z.2‖ ^ 2 / 2 ∂(blockProduct σ C) - ∫ z, ‖z.1 - z.2‖ ^ 2 / 2 ∂σ| ≤ δ ^ 2 / 4 ∧
      regularizedTransportCost h ε
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
          ((‖z.1 - z.2‖ ^ 2 / 2 : ℝ) : EReal)) μ ν
          (μ.prod ν) lb ≤
        planCostBddBelow σ hσ lb + ((δ ^ 2 / 4 : ℝ) : EReal) +
          (ε : EReal) * ((∑ k, ((σ (C k)).toReal ^ 2 * h (1 / (σ (C k)).toReal) +
            (σ (C k)).toReal * (1 - (σ (C k)).toReal) * h 0) : ℝ) : EReal) := by
  sorry

/-- 5.7 Item 4, the rate for `quadPenalty` and the quadratic cost: for `μ`, `ν` carried by
`Metric.closedBall 0 R` and `0 < ε ≤ 1`, `C_ε ≤ C₀ + (4dR² + 2^{d-1}) ε^{2/(d+2)}`. -/
theorem regularizedTransportCost_quadPenalty_sq_le_rate (hd : 1 ≤ d) {R : ℝ} (hR : 0 ≤ R)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : μ (Metric.closedBall 0 R)ᶜ = 0) (hν : ν (Metric.closedBall 0 R)ᶜ = 0)
    (lb : IntegrableSplitLowerBound
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
        ((‖z.1 - z.2‖ ^ 2 / 2 : ℝ) : EReal)) μ ν)
    (ε : ℝ≥0) (hε : 0 < ε) (hε1 : ε ≤ 1) :
    regularizedTransportCost quadPenalty ε
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
        ((‖z.1 - z.2‖ ^ 2 / 2 : ℝ) : EReal))
        μ ν (μ.prod ν) lb ≤
      transportCostBddBelow
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
          ((‖z.1 - z.2‖ ^ 2 / 2 : ℝ) : EReal)) μ ν lb +
        (((4 * d * R ^ 2 + 2 ^ (d - 1)) * (ε : ℝ) ^ (2 / ((d : ℝ) + 2)) : ℝ) : EReal) := by
  sorry

end Quadratic

end Layer5Rates

/-! ## Layer 7: path-space formulation -/

section Layer7

variable {Ω X Y : Type*} [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h)

/-- 7.1 The dynamic value does not depend on the lower bound. -/
theorem dynamicRegularizedTransportCost_congr_lowerBound {c : X × Y → EReal} (ε : ℝ≥0)
    (R : Measure Ω) (e : Ω → X × Y) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure R] [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb lb' : IntegrableSplitLowerBound c μ ν) :
    dynamicRegularizedTransportCost h ε c R e μ ν lb =
      dynamicRegularizedTransportCost h ε c R e μ ν lb' := by
  sorry

include hconv hcont h1 hsl in
/-- 7.1 Reduction to the static problem:
`dynamicRegularizedTransportCost h ε c R e μ ν lb` is
`regularizedTransportCost h ε c μ ν (R.map e) lb`. -/
theorem dynamicRegularizedTransportCost_eq {c : X × Y → EReal} (ε : ℝ≥0) (R : Measure Ω)
    [IsProbabilityMeasure R] {e : Ω → X × Y} (he : Measurable e) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound c μ ν) :
    dynamicRegularizedTransportCost h ε c R e μ ν lb =
      regularizedTransportCost h ε c μ ν (R.map e) lb := by
  sorry

include hconv hcont h1 hsl in
/-- 7.1 For `π ≪ R.map e`, the measure `Q_π = R.fitLaw e π` has `Q_π.map e = π` and
`densityPenalty h Q_π R = densityPenalty h π (R.map e)`. -/
theorem fitLaw_map_densityPenalty {R : Measure Ω} [IsProbabilityMeasure R] {e : Ω → X × Y}
    (he : Measurable e) {π : Measure (X × Y)} [IsProbabilityMeasure π] (hπ : π ≪ R.map e) :
    (R.fitLaw e π).map e = π ∧
      densityPenalty h (R.fitLaw e π) R = densityPenalty h π (R.map e) := by
  sorry

include hconv hcont h1 hsl in
/-- 7.1 `Q ↦ Q.map e` sends optimal `Q` to optimal couplings, and `Q_π` is optimal when `π` is. -/
theorem isRegularizedOptimal_map_of_dynamic {c : X × Y → EReal} {ε : ℝ≥0} (R : Measure Ω)
    [IsProbabilityMeasure R] {e : Ω → X × Y} (he : Measurable e) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound c μ ν)
    {Q : Measure Ω} (hQ : IsCoupling (Q.map e) μ ν)
    (hopt : planCostBddBelow (Q.map e) hQ lb +
        (ε : EReal) * ((densityPenalty h Q R : ℝ≥0∞) : EReal) =
      dynamicRegularizedTransportCost h ε c R e μ ν lb) :
    IsRegularizedOptimal h ε c (Q.map e) μ ν (R.map e) lb := by
  sorry

include hconv hcont h1 hsl hsc in
/-- 7.1 For strictly convex `h` and value less than `⊤`, an optimal `Q` is unique, and `Q` is
optimal exactly when `Q = Q_π` for an optimal coupling `π`. -/
theorem dynamic_optimal_iff {c : X × Y → EReal} {ε : ℝ≥0} (hε : 0 < ε) (R : Measure Ω)
    [IsProbabilityMeasure R] {e : Ω → X × Y} (he : Measurable e) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound c μ ν)
    (hlt : dynamicRegularizedTransportCost h ε c R e μ ν lb < ⊤) (Q : Measure Ω) :
    (∃ hQ : IsCoupling (Q.map e) μ ν,
        planCostBddBelow (Q.map e) hQ lb +
            (ε : EReal) * ((densityPenalty h Q R : ℝ≥0∞) : EReal) =
          dynamicRegularizedTransportCost h ε c R e μ ν lb) ↔
      ∃ π : Measure (X × Y), IsRegularizedOptimal h ε c π μ ν (R.map e) lb ∧ Q = R.fitLaw e π := by
  sorry

/-- 7.1 Bridge to relative entropy: for `c ≡ 0`, `klFun` and `ε = 1`, the dynamic value is the
coercion of `TauCeti.dynamicSchroedingerValue R e μ ν`. -/
theorem dynamicRegularizedTransportCost_klFun (R : Measure Ω) (e : Ω → X × Y) (μ : Measure X)
    (ν : Measure Y)
    [IsProbabilityMeasure R] [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun _ : X × Y ↦ (0 : EReal)) μ ν) :
    dynamicRegularizedTransportCost klFun 1 (fun _ ↦ 0) R e μ ν lb =
      ((dynamicSchroedingerValue R e μ ν : ℝ≥0∞) : EReal) := by
  sorry

end Layer7

/-! ## Layer 4, continued: the entropic case -/

section EntropicSinkhorn

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- 4.3 For `klFun` and `ψ₀ = 0`, with `R = (μ ⊗ ν).withDensity (exp (-c/ε))` the Gibbs measure,
`π_n` and `π'_n` are the half-steps of proportional fitting started from `R`:
`π'_n = R.proportionalFitting μ ν (n + 1)` and
`π_n = (R.proportionalFitting μ ν n).fitLaw Prod.fst μ`. -/
theorem potentialPlan_klFun_eq_proportionalFitting {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (n : ℕ) :
    potentialPlan klFun ε c μ ν (regularizedSinkhorn klFun ε c μ ν 0 n).1
        (regularizedSinkhorn klFun ε c μ ν 0 (n + 1)).2 =
      ((μ.prod ν).withDensity fun z ↦ ENNReal.ofReal (Real.exp (-c z / ε))).proportionalFitting μ ν
        (n + 1) ∧
    potentialPlan klFun ε c μ ν (regularizedSinkhorn klFun ε c μ ν 0 n).1
        (regularizedSinkhorn klFun ε c μ ν 0 n).2 =
      (((μ.prod ν).withDensity fun z ↦ ENNReal.ofReal (Real.exp (-c z / ε))).proportionalFitting μ ν
        n).fitLaw Prod.fst μ := by
  sorry

end EntropicSinkhorn

/-! ## Layer 1, continued: stability under varying data -/

section Stability

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)

include hconv hcont h1 hsl in
/-- 1.4 The lower bound under the liminf hypothesis: if along every subsequence and weakly
convergent couplings the cost is lower semicontinuous (the liminf hypothesis, written out), then
`C_ε(μ, ν, P) ≤ liminf C_ε(μs n, νs n, Ps n)`. -/
theorem regularizedTransportCost_le_liminf {c : X × Y → EReal} {ε : ℝ≥0}
    {μs : ℕ → ProbabilityMeasure X} {νs : ℕ → ProbabilityMeasure Y} {μ : ProbabilityMeasure X}
    {ν : ProbabilityMeasure Y} {Ps : ℕ → ProbabilityMeasure (X × Y)}
    {P : ProbabilityMeasure (X × Y)}
    (hμ : Tendsto μs atTop (𝓝 μ)) (hν : Tendsto νs atTop (𝓝 ν)) (hP : Tendsto Ps atTop (𝓝 P))
    (lbs : ∀ n, IntegrableSplitLowerBound c (μs n : Measure X) (νs n : Measure Y))
    (lb : IntegrableSplitLowerBound c (μ : Measure X) (ν : Measure Y))
    (hliminf : ∀ (k : ℕ → ℕ), StrictMono k → ∀ (πs : ℕ → ProbabilityMeasure (X × Y))
      (hπs : ∀ j, IsCoupling (πs j : Measure (X × Y)) (μs (k j)) (νs (k j)))
      (π : ProbabilityMeasure (X × Y)) (hπ : IsCoupling (π : Measure (X × Y)) μ ν),
      Tendsto πs atTop (𝓝 π) →
        planCostBddBelow (π : Measure (X × Y)) hπ lb ≤
          liminf (fun j ↦ planCostBddBelow (πs j : Measure (X × Y)) (hπs j) (lbs (k j))) atTop) :
    regularizedTransportCost h ε c μ ν (P : Measure (X × Y)) lb ≤
      liminf (fun n ↦ regularizedTransportCost h ε c (μs n : Measure X) (νs n : Measure Y)
        (Ps n : Measure (X × Y)) (lbs n)) atTop := by
  sorry

end Stability

/-! ## Layer 6: quadratic regularization -/

section Layer6

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [TopologicalSpace X] [PolishSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [BorelSpace Y]
variable {μ μ' : Measure X} {ν ν' : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure μ']
  [IsProbabilityMeasure ν] [IsProbabilityMeasure ν']
  {c : X × Y → ℝ} {ε : ℝ≥0}
  (hμμ' : μ ≪ μ') (hμ'μ : μ' ≪ μ) (hν : ν ≪ ν') (hν' : ν' ≪ ν)
  (hdμ : MemLp (fun x ↦ (μ.rnDeriv μ' x).toReal) 2 μ')
  (hdμinv : MemLp (fun x ↦ ((μ.rnDeriv μ' x).toReal)⁻¹) ⊤ μ')
  (hdν : MemLp (fun y ↦ (ν.rnDeriv ν' y).toReal) 2 ν')
  (hdνinv : MemLp (fun y ↦ ((ν.rnDeriv ν' y).toReal)⁻¹) ⊤ ν')
  (hcm : Measurable c) (hc2 : MemLp c 2 (μ'.prod ν'))
  (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
  (hlb1 : Integrable lb.fst μ') (hlb2 : Integrable lb.snd ν')

include hμμ' hμ'μ hν hν' hdμ hdμinv hdν hdνinv hcm hc2 hlb1 hlb2 in
/-- 6.1 Weak duality: for `f ∈ L¹(μ)`, `g ∈ L¹(ν)` and every coupling `π`,
`quadraticDualValue ε c μ ν μ' ν' f g ≤ ∫ c dπ + ε densityPenalty quadPenalty π (μ' ⊗ ν') + ε/2`. -/
theorem quadraticDualValue_le_objective (hε : 0 < ε) {f : X → ℝ} {g : Y → ℝ}
    (hf : Integrable f μ) (hg : Integrable g ν) {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) :
    quadraticDualValue ε c μ ν μ' ν' f g ≤
      planCostBddBelow π hπ lb +
        (ε : EReal) * ((densityPenalty quadPenalty π (μ'.prod ν') : ℝ≥0∞) : EReal) +
        ((ε / 2 : ℝ) : EReal) := by
  sorry

/-- 6.1 The identity with `regularizedDualValue quadPenalty` for bounded `f`, `g`, `c`: the
`quadraticDualValue` at `(f, g)` is the `regularizedDualValue` at `(f - ε/2, g - ε/2)` plus `ε/2`,
for the product reference `μ ⊗ ν`. -/
theorem quadraticDualValue_eq_regularizedDualValue (hε : 0 < ε) (hcb : IsBoundedMeasurable c)
    {f : X → ℝ} {g : Y → ℝ} (hf : IsBoundedMeasurable f) (hg : IsBoundedMeasurable g) :
    quadraticDualValue ε c μ ν μ ν f g =
      ((regularizedDualValue quadPenalty ε c μ ν (fun x ↦ f x - ε / 2) (fun y ↦ g y - ε / 2) +
        ε / 2 : ℝ) : EReal) := by
  sorry

include hμμ' hμ'μ hν hν' hdμ hdμinv hdν hdνinv hcm hc2 hlb1 hlb2 in
/-- 6.1 Strong duality (Nutz, Theorem 2.2, with the general `ε` of Remark 2.3):
`C_ε + ε/2 = ⨆ (f, g), quadraticDualValue ε c μ ν μ' ν' f g` over `f ∈ L¹(μ)`, `g ∈ L¹(ν)`. -/
theorem regularizedTransportCost_quad_eq_iSup (hε : 0 < ε) :
    regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ'.prod ν') lb +
        ((ε / 2 : ℝ) : EReal) =
      ⨆ (f : X → ℝ) (_ : Integrable f μ) (g : Y → ℝ) (_ : Integrable g ν),
        quadraticDualValue ε c μ ν μ' ν' f g := by
  sorry

include hμμ' hμ'μ hν hν' hdμ hdμinv hdν hdνinv hcm hc2 hlb1 hlb2 in
/-- 6.1 Existence of measurable potentials attaining the dual supremum. -/
theorem exists_quadratic_potentials (hε : 0 < ε) :
    ∃ (f : X → ℝ) (g : Y → ℝ), Measurable f ∧ Measurable g ∧ Integrable f μ ∧ Integrable g ν ∧
      quadraticDualValue ε c μ ν μ' ν' f g =
        regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ'.prod ν') lb +
          ((ε / 2 : ℝ) : EReal) := by
  sorry

include hμμ' hμ'μ hν hν' hdμ hdμinv hdν hdνinv hcm hc2 hlb1 hlb2 in
/-- 6.1 For measurable `f`, `g` the following are equivalent: `(f ⊕ g - c)₊/ε` is the density of
some coupling, and `(f, g)` satisfies the two marginal equations almost everywhere (Nutz,
Theorem 2.2; the other equivalent conditions of the README are not restated). -/
theorem marginal_equations_iff (hε : 0 < ε) {f : X → ℝ} {g : Y → ℝ} (hf : Measurable f)
    (hg : Measurable g) :
    (∃ π : Measure (X × Y), IsCoupling π μ ν ∧
        π = (μ'.prod ν').withDensity fun z ↦ ENNReal.ofReal (max (f z.1 + g z.2 - c z) 0 / ε)) ↔
      ((∀ᵐ x ∂μ', ∫ y, max (f x + g y - c (x, y)) 0 ∂ν' = ε * (μ.rnDeriv μ' x).toReal) ∧
        ∀ᵐ y ∂ν', ∫ x, max (f x + g y - c (x, y)) 0 ∂μ' = ε * (ν.rnDeriv ν' y).toReal) := by
  sorry

end Layer6

/-! ## Layer 8: quadratic regularization on Euclidean space -/

section Layer8

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- 8.2 The dual gradient of quadratic regularization (PL paper, (9)): the pair
`x ↦ 1 - (1/ε) ∫ (f x + g y - c (x, y))₊ dν(y)` and `y ↦ 1 - (1/ε) ∫ (f x + g y - c (x, y))₊ dμ(x)`,
with the positive part written `max · 0` as in `quadraticDualValue`. -/
def quadraticDualGradient (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (f : X → ℝ) (g : Y → ℝ) : (X → ℝ) × (Y → ℝ) :=
  (fun x ↦ 1 - (1 / (ε : ℝ)) * ∫ y, max (f x + g y - c (x, y)) 0 ∂ν,
    fun y ↦ 1 - (1 / (ε : ℝ)) * ∫ x, max (f x + g y - c (x, y)) 0 ∂μ)


section Euclidean

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

/-- 8.1 Potentials on Euclidean data (González-Sanz–Nutz, stability paper, Proposition 2.2):
for marginals of finite second moment, an `L`-Lipschitz cost for the Euclidean metric of
`WithLp 2 (E × E)` and `ε > 0`: strong duality `QOT_ε = C_ε + ε/2 = sup Γ` over `L²(μ) × L²(ν)`,
`Γ(f, g) = (quadraticDualValue ε c μ ν μ ν f g).toReal`; and there are `L`-Lipschitz potentials
satisfying the first-order conditions at every point, maximizing `Γ`, such that the optimal
coupling has density `(f ⊕ g - c)₊/ε` against `μ ⊗ ν`. -/
theorem exists_lipschitz_quadratic_potentials {μ ν : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (hμ : MemLp (fun x : EuclideanSpace ℝ (Fin d) ↦ x) 2 μ)
      (hν : MemLp (fun y : EuclideanSpace ℝ (Fin d) ↦ y) 2 ν)
    {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0}
      (hc : LipschitzWith L fun z : WithLp 2
        (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c (WithLp.ofLp z))
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {ε : ℝ≥0} (hε : 0 < ε) :
    (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
        ε / 2 =
      ⨆ p :
        {p : (EuclideanSpace ℝ (Fin d) → ℝ) × (EuclideanSpace ℝ (Fin d) → ℝ) // MemLp p.1 2 μ ∧
          MemLp p.2 2 ν},
        (quadraticDualValue ε c μ ν μ ν p.1.1 p.1.2).toReal ∧
    ∃ f g : EuclideanSpace ℝ (Fin d) → ℝ, LipschitzWith L f ∧ LipschitzWith L g ∧
      (∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε) ∧
      (∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε) ∧
      (quadraticDualValue ε c μ ν μ ν f g).toReal =
        (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
          ε / 2 ∧
      ∀ π : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)),
        IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν) lb →
          (fun z ↦ (π.rnDeriv (μ.prod ν) z).toReal) =ᵐ[μ.prod ν]
            fun z ↦ max (f z.1 + g z.2 - c z) 0 / ε := by
  sorry

/-- 8.1 The support of the optimal coupling is the closure of
`{(x, y) ∈ Ω_μ × Ω_ν : f(x) + g(y) > c(x, y)}`, for Lipschitz potentials satisfying the first-order
conditions everywhere. -/
theorem support_eq_closure_of_quadratic_potentials {μ ν : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (hμ : MemLp (fun x : EuclideanSpace ℝ (Fin d) ↦ x) 2 μ)
      (hν : MemLp (fun y : EuclideanSpace ℝ (Fin d) ↦ y) 2 ν)
    {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0}
      (hc : LipschitzWith L fun z : WithLp 2
        (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c (WithLp.ofLp z))
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {ε : ℝ≥0} (hε : 0 < ε)
    {f g : EuclideanSpace ℝ (Fin d) → ℝ} (hf : LipschitzWith L f) (hg : LipschitzWith L g)
    (hfoc₁ : ∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε)
    (hfoc₂ : ∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε)
      {π : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (hπ : IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν) lb) :
    π.support = closure
      {z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) | z.1 ∈ μ.support ∧ z.2 ∈ ν.support ∧
        c z < f z.1 + g z.2} := by
  sorry

/-- 8.1 Under (E), written as hypotheses (item 1: `Ω_μ` convex and compact, `μ ≪ volume` with
density in `[λ, Λ]` almost everywhere on `Ω_μ`; item 2: `Ω_ν` compact; item 3: `c` `L`-Lipschitz
for the Euclidean metric of `E × E`, `L > 0`): Lipschitz potentials with the first-order
conditions are unique up to `(f + a, g - a)` on the supports; a ball constant `δ_μ ∈ (0, 1]`
exists; and `q_ν(r) = inf_{y ∈ Ω_ν} ν(B_r(y)) > 0` for every `r > 0`. -/
theorem quadratic_potentials_unique_and_ball_constant (hd : 1 ≤ d)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {lam Lam : ℝ} (hlam : 0 < lam)
    (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support) (hμcpt : IsCompact μ.support)
    (hμac : μ ≪ volume)
    (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
      lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
    (hνcpt : IsCompact ν.support) {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ}
      {L : ℝ≥0} (hL : 0 < L)
    (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
      (WithLp.ofLp z)) {ε : ℝ≥0} (hε : 0 < ε) :
    (∀ f g f' g' : EuclideanSpace ℝ (Fin d) → ℝ, LipschitzWith L f → LipschitzWith L g →
      LipschitzWith L f' →
      LipschitzWith L g' →
      (∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε) →
      (∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε) →
      (∀ x, ∫ y, max (f' x + g' y - c (x, y)) 0 ∂ν = ε) →
      (∀ y, ∫ x, max (f' x + g' y - c (x, y)) 0 ∂μ = ε) →
      ∃ a : ℝ, (∀ x ∈ μ.support, f' x = f x + a) ∧ ∀ y ∈ ν.support, g' y = g y - a) ∧
    (∃ δμ : ℝ, 0 < δμ ∧ δμ ≤ 1 ∧ ∀ x ∈ μ.support, ∀ r : ℝ, 0 < r →
      δμ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal) ∧
    ∀ r : ℝ, 0 < r → 0 < ⨅ y : ν.support, (ν (Metric.ball ↑y r)).toReal := by
  sorry

/-- 8.3 A nonlocal Poincaré inequality on convex sets (PL paper, Lemma 3.3): for a bounded convex
measurable `Ω ⊆ E`, `ϱ > 0` and `h ∈ L²(Ω)`,
`∫_Ω ∫_Ω (h(x) - h(z))² dz dx ≤ ⌈diam(Ω)/ϱ⌉^{d+2} ∫_Ω ∫_{B_ϱ(x) ∩ Ω} (h(x) - h(z))² dz dx`. -/
theorem integral_sq_sub_le_nonlocal {Ω : Set (EuclideanSpace ℝ (Fin d))}
    (hΩ : Bornology.IsBounded Ω)
    (hΩc : Convex ℝ Ω) (hΩm : MeasurableSet Ω) {ϱ : ℝ} (hϱ : 0 < ϱ)
      {u : EuclideanSpace ℝ (Fin d) → ℝ}
    (hu : MemLp u 2 (volume.restrict Ω)) :
    ∫ x in Ω, ∫ z in Ω, (u x - u z) ^ 2 ≤
      (⌈Metric.diam Ω / ϱ⌉₊ : ℝ) ^ (d + 2) *
        ∫ x in Ω, ∫ z in Metric.ball x ϱ ∩ Ω, (u x - u z) ^ 2 := by
  sorry

/-- 8.4 The error bound and the Polyak–Łojasiewicz inequality (PL paper, Theorem 2.5), under (E)
written as hypotheses, with a ball constant `δ_μ`, Lipschitz potentials `(f*, g*)` with the
first-order conditions, and bounded measurable `f`, `g`: with
`γ_ε = 16 δ_μ⁻¹ max(8L/ε, 1)^d (Λ²/λ²) ⌈8L diam(Ω_μ)/ε⌉^{d+2} / q_ν(ε/(8L))`,
`M = ‖f ⊕ g - f* ⊕ g*‖_{L^∞(μ⊗ν)}` and `‖DΓ(f, g)‖` the norm of `quadraticDualGradient` in
`L²(μ) × L²(ν)`, `‖f ⊕ g - f* ⊕ g*‖_{L²(μ⊗ν)} ≤ γ_ε max(M, ε) ‖DΓ(f, g)‖` and
`‖DΓ(f, g)‖² ≥ (QOT_ε - Γ(f, g))/(γ_ε max(M, ε))`, `QOT_ε = C_ε + ε/2`. -/
theorem quadratic_errorBound_and_polyakLojasiewicz (hd : 1 ≤ d)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {lam Lam : ℝ} (hlam : 0 < lam)
    (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support) (hμcpt : IsCompact μ.support)
    (hμac : μ ≪ volume)
    (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
      lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
    (hνcpt : IsCompact ν.support) {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ}
      {L : ℝ≥0} (hL : 0 < L)
    (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
      (WithLp.ofLp z))
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {ε : ℝ≥0} (hε : 0 < ε)
    {δμ : ℝ} (hδμ : 0 < δμ) (hδμ1 : δμ ≤ 1)
    (hball : ∀ x ∈ μ.support, ∀ r : ℝ, 0 < r → δμ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal)
    {fs gs : EuclideanSpace ℝ (Fin d) → ℝ} (hfs : LipschitzWith L fs) (hgs : LipschitzWith L gs)
    (hfoc₁ : ∀ x, ∫ y, max (fs x + gs y - c (x, y)) 0 ∂ν = ε)
    (hfoc₂ : ∀ y, ∫ x, max (fs x + gs y - c (x, y)) 0 ∂μ = ε)
    {f g : EuclideanSpace ℝ (Fin d) → ℝ} (hf : IsBoundedMeasurable f) (hg : IsBoundedMeasurable g) :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let M : ℝ :=
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ f z.1 + g z.2 -
          (fs z.1 + gs z.2)) ∞ (μ.prod ν)).toReal
    let D : ℝ := √((eLpNorm (quadraticDualGradient ε c μ ν f g).1 2 μ).toReal ^ 2 +
      (eLpNorm (quadraticDualGradient ε c μ ν f g).2 2 ν).toReal ^ 2)
    (eLpNorm
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ f z.1 + g z.2 -
        (fs z.1 + gs z.2)) 2 (μ.prod ν)).toReal ≤
        γ * max M ε * D ∧
      ((regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
          ε / 2 - (quadraticDualValue ε c μ ν μ ν f g).toReal) / (γ * max M ε) ≤ D ^ 2 := by
  sorry

end Euclidean


/-- 8.2 The quadratic bound (PL paper, (50)): for a measurable cost in `L²(μ ⊗ ν)` and `f`, `g`,
`u`, `v` in `L²`, with `DΓ(f, g)(u, v) = ∫ u D₁ dμ + ∫ v D₂ dν`, `(D₁, D₂)` the
`quadraticDualGradient`, `0 ≥ Γ(f + u, g + v) - Γ(f, g) - DΓ(f, g)(u, v) ≥ -(1/ε) ‖(u, v)‖²`,
`‖(u, v)‖² = ‖u‖²_{L²(μ)} + ‖v‖²_{L²(ν)}`. -/
theorem quadraticDualValue_quadratic_bound {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {c : X × Y → ℝ} (hc : Measurable c)
    (hc2 : MemLp c 2 (μ.prod ν)) {ε : ℝ≥0} (hε : 0 < ε) {f u : X → ℝ} {g v : Y → ℝ}
    (hf : MemLp f 2 μ) (hu : MemLp u 2 μ) (hg : MemLp g 2 ν) (hv : MemLp v 2 ν) :
    let Γ : (X → ℝ) → (Y → ℝ) → ℝ := fun f g ↦ (quadraticDualValue ε c μ ν μ ν f g).toReal
    let DΓ : ℝ := ∫ x, u x * (quadraticDualGradient ε c μ ν f g).1 x ∂μ +
      ∫ y, v y * (quadraticDualGradient ε c μ ν f g).2 y ∂ν
    Γ (f + u) (g + v) - Γ f g - DΓ ≤ 0 ∧
      -(1 / (ε : ℝ)) * ((eLpNorm u 2 μ).toReal ^ 2 + (eLpNorm v 2 ν).toReal ^ 2) ≤
        Γ (f + u) (g + v) - Γ f g - DΓ := by
  sorry

/-- 8.2 `Γ` is Fréchet differentiable on `WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)` and its gradient is the
class of `quadraticDualGradient`; it vanishes exactly when the two first-order conditions hold
almost everywhere. -/
theorem hasGradientAt_quadraticDualValue {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {c : X × Y → ℝ} (hc : Measurable c)
    (hc2 : MemLp c 2 (μ.prod ν)) {ε : ℝ≥0} (hε : 0 < ε) {f : X → ℝ} {g : Y → ℝ}
    (hf : MemLp f 2 μ) (hg : MemLp g 2 ν) :
    ∃ (h₁ : MemLp (quadraticDualGradient ε c μ ν f g).1 2 μ)
      (h₂ : MemLp (quadraticDualGradient ε c μ ν f g).2 2 ν),
      HasGradientAt (fun u : WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν) ↦
          (quadraticDualValue ε c μ ν μ ν ((WithLp.ofLp u).1 : X → ℝ)
            ((WithLp.ofLp u).2 : Y → ℝ)).toReal)
        (WithLp.toLp 2 (h₁.toLp _, h₂.toLp _)) (WithLp.toLp 2 (hf.toLp _, hg.toLp _)) ∧
      ((WithLp.toLp 2 (h₁.toLp _, h₂.toLp _) : WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)) = 0 ↔
        (∀ᵐ x ∂μ, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε) ∧
          ∀ᵐ y ∂ν, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε) := by
  sorry

end Layer8

/-! ## Layer 9: algorithms for quadratic regularization -/

section Layer9

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- 9.1 Gradient ascent for quadratic regularization (PL paper, (14)):
`(f_{n+1}, g_{n+1}) = (f_n, g_n) + η · quadraticDualGradient ε c μ ν f_n g_n`. -/
def quadraticGradientAscent (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y) (η : ℝ)
    (f₀ : X → ℝ) (g₀ : Y → ℝ) : ℕ → (X → ℝ) × (Y → ℝ)
  | 0 => (f₀, g₀)
  | n + 1 =>
    quadraticGradientAscent ε c μ ν η f₀ g₀ n +
      η • quadraticDualGradient ε c μ ν (quadraticGradientAscent ε c μ ν η f₀ g₀ n).1
        (quadraticGradientAscent ε c μ ν η f₀ g₀ n).2

/-- 9.3 Coordinate gradient ascent for quadratic regularization (PL paper, (20)):
`f_{n+1} = f_n + η D₁Γ(f_n, g_n)`, then `g_{n+1} = g_n + η D₂Γ(f_{n+1}, g_n)`, with the new first
component in the second update. -/
def quadraticCoordinateGradientAscent (ε : ℝ≥0) (c : X × Y → ℝ) (μ : Measure X) (ν : Measure Y)
    (η : ℝ) (f₀ : X → ℝ) (g₀ : Y → ℝ) : ℕ → (X → ℝ) × (Y → ℝ)
  | 0 => (f₀, g₀)
  | n + 1 =>
    let p := quadraticCoordinateGradientAscent ε c μ ν η f₀ g₀ n
    let f' := p.1 + η • (quadraticDualGradient ε c μ ν p.1 p.2).1
    (f', p.2 + η • (quadraticDualGradient ε c μ ν f' p.2).2)

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 9.6 The semi-dual objective of the finite problem,
`regularizedDualObjective h ε C a b f (T f)`. The README defines `(T f)_j` as the root `t` of
`∑ a_i (h*)'((f_i + t - C_ij)/ε) = 1` and pins no body; as for `regularizedTransform`, the body
here is the least `t` with `1 ≤ ∑ a_i (h*)'((f_i + t - C_ij)/ε)`, which is that root for regular
`h`, `ε > 0` and positive weights of mass `1` (`regularizedSemiDualObjective_transform_eq`). -/
def Matrix.regularizedSemiDualObjective (h : ℝ → ℝ) (ε : ℝ≥0) (C : _root_.Matrix ι κ ℝ)
    (a : ι → ℝ) (b : κ → ℝ) (f : ι → ℝ) : ℝ :=
  Matrix.regularizedDualObjective h ε C a b f fun j ↦
    sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)}


variable [MeasurableSpace ι] [MeasurableSingletonClass ι] [MeasurableSpace κ]
  [MeasurableSingletonClass κ]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

include hconv hcont h1 hsl hsc hdiff in
/-- 9.6 The inner function of `regularizedSemiDualObjective` is the transform of §2.2 for the
measure of weights `a`, and the root of `∑ a_i (h*)'((f_i + t - C_ij)/ε) = 1`. -/
theorem regularizedSemiDualObjective_transform_eq {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} (ha : ∀ i, 0 < a i) (ha1 : ∑ i, a i = 1) (f : ι → ℝ)
    (j : κ) :
    sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)} =
        regularizedTransform h ε (fun z : ι × κ ↦ C z.1 z.2) (weightMeasure a) f j ∧
      ∑ i, a i * penaltyConjDeriv h
          ((f i + sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)} -
            C i j) / ε) = 1 := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.4 For `h` strongly convex on `[0, ∞)` with modulus `m > 0`, `(h*)'` is `(1/m)`-Lipschitz. -/
theorem lipschitzWith_penaltyConjDeriv {m : ℝ} (hm : 0 < m) (hstr : StrongConvexOn (Ici 0) m h) :
    LipschitzWith (Real.toNNReal (1 / m)) (penaltyConjDeriv h) := by
  sorry

section FirstOrder

open TauCetiRoadmap.FirstOrderOptimization

include hconv hcont h1 hsl hsc hdiff in
/-- 9.4 For `h` strongly convex on `[0, ∞)` with modulus `m > 0`, the function
`F(u) = -regularizedDualObjective h ε C a b f g`, `f_i = u_i/√a_i`, `g_j = u_j/√b_j`, on
`EuclideanSpace ℝ (ι ⊕ κ)` is convex and `LipschitzSmoothWith ℝ (2/(m ε))`. The constant is a
real number and `LipschitzSmoothWith` takes an `ℝ≥0`, hence `Real.toNNReal`. -/
theorem lipschitzSmoothWith_neg_regularizedDualObjective {m : ℝ} (hm : 0 < m)
    (hstr : StrongConvexOn (Ici 0) m h) {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) :
    let F : EuclideanSpace ℝ (ι ⊕ κ) → ℝ := fun u ↦
      -Matrix.regularizedDualObjective h ε C a b (fun i ↦ u (Sum.inl i) / √(a i))
        (fun j ↦ u (Sum.inr j) / √(b j))
    ConvexOn ℝ univ F ∧ LipschitzSmoothWith ℝ (Real.toNNReal (2 / (m * ε))) F := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.4 The rate of gradient descent (FirstOrderOptimization §2.2): for `0 < η ≤ m ε/2`, every
minimizer `u⋆` of `F` and `k ≥ 1`, `F(u_k) - F(u⋆) ≤ ‖u₀ - u⋆‖²/(2ηk)` with
`u_k = gradientDescent F η u₀ k`; a minimizer exists and the iterates converge to one. -/
theorem regularizedDualObjective_gradientDescent_rate {m : ℝ} (hm : 0 < m)
    (hstr : StrongConvexOn (Ici 0) m h) {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) {η : ℝ} (hη : 0 < η) (hηm : η ≤ m * ε / 2)
    (u₀ : EuclideanSpace ℝ (ι ⊕ κ)) :
    let F : EuclideanSpace ℝ (ι ⊕ κ) → ℝ := fun u ↦
      -Matrix.regularizedDualObjective h ε C a b (fun i ↦ u (Sum.inl i) / √(a i))
        (fun j ↦ u (Sum.inr j) / √(b j))
    (∀ ustar : EuclideanSpace ℝ (ι ⊕ κ), (∀ u, F ustar ≤ F u) → ∀ k : ℕ, 1 ≤ k →
      F (gradientDescent F η u₀ k) - F ustar ≤ ‖u₀ - ustar‖ ^ 2 / (2 * η * k)) ∧
    ∃ ustar, (∀ u, F ustar ≤ F u) ∧ Tendsto (gradientDescent F η u₀) atTop (𝓝 ustar) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.4 The matrices `a_i b_j (h*)'((f_{k,i} + g_{k,j} - C_ij)/ε)` of the gradient-descent
iterates converge to the optimal plan `π*(C)` of §3.1. -/
theorem tendsto_gradientDescent_plan {m : ℝ} (hm : 0 < m)
    (hstr : StrongConvexOn (Ici 0) m h) {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) {η : ℝ} (hη : 0 < η) (hηm : η ≤ m * ε / 2)
    (u₀ : EuclideanSpace ℝ (ι ⊕ κ)) {π : _root_.Matrix ι κ ℝ}
    (hπ : π ∈ _root_.Matrix.transportPolytope a b)
    (hmin : Matrix.regularizedObjective h ε C a b π = Matrix.regularizedValue h ε C a b) :
    let F : EuclideanSpace ℝ (ι ⊕ κ) → ℝ := fun u ↦
      -Matrix.regularizedDualObjective h ε C a b (fun i ↦ u (Sum.inl i) / √(a i))
        (fun j ↦ u (Sum.inr j) / √(b j))
    Tendsto (fun k : ℕ ↦ fun i j ↦ a i * b j * penaltyConjDeriv h
        ((gradientDescent F η u₀ k (Sum.inl i) / √(a i) +
          gradientDescent F η u₀ k (Sum.inr j) / √(b j) - C i j) / ε)) atTop (𝓝 π) := by
  sorry

/-- 9.1 Bridge to FirstOrderOptimization: for a measurable cost in `L²(μ ⊗ ν)`, `-Γ` is
`LipschitzSmoothWith ℝ (2/ε)` on `WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)`, with
`Γ(f, g) = (quadraticDualValue ε c μ ν μ ν f g).toReal` evaluated at representatives. -/
theorem lipschitzSmoothWith_neg_quadraticDualValue {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {c : X × Y → ℝ} (hc : Measurable c)
    (hc2 : MemLp c 2 (μ.prod ν)) {ε : ℝ≥0} (hε : 0 < ε) :
    LipschitzSmoothWith ℝ (2 / ε) fun u : WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν) ↦
      -(quadraticDualValue ε c μ ν μ ν ((WithLp.ofLp u).1 : X → ℝ)
        ((WithLp.ofLp u).2 : Y → ℝ)).toReal := by
  sorry

/-- 9.1 Bridge to FirstOrderOptimization: the classes of the iterates of
`quadraticGradientAscent` are the iterates of `gradientDescent (-Γ) η` started at the class of
`(f₀, g₀)`. -/
theorem quadraticGradientAscent_eq_gradientDescent {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {c : X × Y → ℝ} (hc : Measurable c)
    (hc2 : MemLp c 2 (μ.prod ν)) {ε : ℝ≥0} (hε : 0 < ε) {f₀ : X → ℝ} {g₀ : Y → ℝ}
    (hf₀ : MemLp f₀ 2 μ) (hg₀ : MemLp g₀ 2 ν) (η : ℝ) (n : ℕ) :
    ∃ (hf : MemLp (quadraticGradientAscent ε c μ ν η f₀ g₀ n).1 2 μ)
      (hg : MemLp (quadraticGradientAscent ε c μ ν η f₀ g₀ n).2 2 ν),
      WithLp.toLp 2 (hf.toLp _, hg.toLp _) =
        gradientDescent (fun u : WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν) ↦
          -(quadraticDualValue ε c μ ν μ ν ((WithLp.ofLp u).1 : X → ℝ)
            ((WithLp.ofLp u).2 : Y → ℝ)).toReal) η (WithLp.toLp 2 (hf₀.toLp _, hg₀.toLp _)) n := by
  sorry

end FirstOrder


/-! ### 9.1–9.3 Linear rates under (E) -/

section Rates

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

variable {μ ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {lam Lam : ℝ}
  {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0} {ε : ℝ≥0} {δμ : ℝ}
    {fs gs : EuclideanSpace ℝ (Fin d) → ℝ}
  (hd : 1 ≤ d) (hlam : 0 < lam) (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support)
  (hμcpt : IsCompact μ.support) (hμac : μ ≪ volume)
  (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
    lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
  (hνcpt : IsCompact ν.support) (hL : 0 < L)
  (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
    (WithLp.ofLp z)) (hε : 0 < ε)
  (hδμ : 0 < δμ) (hδμ1 : δμ ≤ 1)
  (hball : ∀ x ∈ μ.support, ∀ r : ℝ, 0 < r → δμ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal)
  (hfs : LipschitzWith L fs) (hgs : LipschitzWith L gs)
  (hfoc₁ : ∀ x, ∫ y, max (fs x + gs y - c (x, y)) 0 ∂ν = ε)
  (hfoc₂ : ∀ y, ∫ x, max (fs x + gs y - c (x, y)) 0 ∂μ = ε)
  (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)

include hd hlam hlamLam hμconv hμcpt hμac hdens hνcpt hL hc hε hδμ hδμ1 hball hfs hgs hfoc₁ hfoc₂

/-- 9.1 Gradient ascent converges linearly (PL paper, Corollary 2.6): under (E), for bounded
measurable `(f₀, g₀)`, `η ∈ (0, ε)` and `n ≥ 1`, with `M₀ = ‖f₀ ⊕ g₀ - f* ⊕ g*‖_{L^∞(μ⊗ν)}`, the
iterates stay within `2M₀` of the potentials in `L^∞(μ ⊗ ν)`, `Δ_n ≤ (1 - q)^n Δ_0` with
`q = η(1 - η/ε)/(γ_ε max(2M₀, ε))`, and
`‖f_n ⊕ g_n - f* ⊕ g*‖²_{L²} ≤ γ_ε² max(2M₀, ε)² Δ_0 (1 - q)^n/(η(1 - η/ε))`. -/
theorem quadraticGradientAscent_linear_rate {f₀ g₀ : EuclideanSpace ℝ (Fin d) → ℝ}
    (hf₀ : IsBoundedMeasurable f₀)
    (hg₀ : IsBoundedMeasurable g₀) {η : ℝ} (hη : 0 < η) (hηε : η < ε) {n : ℕ} (hn : 1 ≤ n) :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let p : ℕ → (EuclideanSpace ℝ (Fin d) → ℝ) ×
      (EuclideanSpace ℝ (Fin d) → ℝ) := quadraticGradientAscent ε c μ ν η f₀ g₀
    let QOT : ℝ :=
      (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
        ε / 2
    let Δ : ℕ → ℝ := fun k ↦ QOT - (quadraticDualValue ε c μ ν μ ν (p k).1 (p k).2).toReal
    let M₀ : ℝ :=
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ f₀ z.1 + g₀ z.2 -
          (fs z.1 + gs z.2)) ∞ (μ.prod ν)).toReal
    let q : ℝ := η * (1 - η / ε) / (γ * max (2 * M₀) ε)
    (eLpNorm
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ (p n).1 z.1 + (p n).2 z.2 -
        (fs z.1 + gs z.2)) ∞
        (μ.prod ν)).toReal ≤ 2 * M₀ ∧
      Δ n ≤ (1 - q) ^ n * Δ 0 ∧
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ (p n).1 z.1 + (p n).2 z.2 -
          (fs z.1 + gs z.2)) 2
          (μ.prod ν)).toReal ^ 2 ≤
        γ ^ 2 * max (2 * M₀) ε ^ 2 * Δ 0 * (1 - q) ^ n / (η * (1 - η / ε)) := by
  sorry

/-- 9.2 Coordinate ascent is the generalized Sinkhorn algorithm of §4.1 for `quadPenalty`, shifted
by `ε/2`: with `(φ_n, ψ_n) = regularizedSinkhorn quadPenalty ε c μ ν (g₀ - ε/2) n`, the functions
`f_n = φ_n + ε/2`, `g_n = ψ_n + ε/2` satisfy `∫ (f_n(x) + g_n(y) - c(x, y))₊ dν(y) = ε` and
`∫ (f_n(x) + g_{n+1}(y) - c(x, y))₊ dμ(x) = ε` at every point; and, for bounded measurable `g₀`
(PL paper, Corollary 2.7), `‖g_{n+1} - g*‖_{L^∞(ν)} ≤ ‖f_n - f*‖_{L^∞(μ)} ≤ ‖g_n - g*‖_{L^∞(ν)}
≤ ‖g₀ - g*‖_{L^∞(ν)}`, `Δ_n ≤ (1 - q)^n Δ_0` with `q = ε/(2γ_ε max(2‖g₀ - g*‖_{L^∞(ν)}, ε))`, and
`‖f_n ⊕ g_n - f* ⊕ g*‖²_{L²} ≤ 2γ_ε² max(2‖g₀ - g*‖_{L^∞(ν)}, ε)² Δ_0 (1 - q)^n/ε`. -/
theorem coordinateAscent_linear_rate {g₀ : EuclideanSpace ℝ (Fin d) → ℝ}
    (hg₀ : IsBoundedMeasurable g₀) (n : ℕ) :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let F : ℕ → EuclideanSpace ℝ (Fin d) → ℝ := fun k x ↦
      (regularizedSinkhorn quadPenalty ε c μ ν (fun y ↦ g₀ y - ε / 2) k).1 x + ε / 2
    let G : ℕ → EuclideanSpace ℝ (Fin d) → ℝ := fun k y ↦
      (regularizedSinkhorn quadPenalty ε c μ ν (fun y ↦ g₀ y - ε / 2) k).2 y + ε / 2
    let QOT : ℝ :=
      (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
        ε / 2
    let Δ : ℕ → ℝ := fun k ↦ QOT - (quadraticDualValue ε c μ ν μ ν (F k) (G k)).toReal
    let D₀ : ℝ := (eLpNorm (fun y ↦ g₀ y - gs y) ∞ ν).toReal
    let q : ℝ := ε / (2 * γ * max (2 * D₀) ε)
    (∀ x, ∫ y, max (F n x + G n y - c (x, y)) 0 ∂ν = ε) ∧
      (∀ y, ∫ x, max (F n x + G (n + 1) y - c (x, y)) 0 ∂μ = ε) ∧
      (eLpNorm (fun y ↦ G (n + 1) y - gs y) ∞ ν).toReal ≤
        (eLpNorm (fun x ↦ F n x - fs x) ∞ μ).toReal ∧
      (eLpNorm (fun x ↦ F n x - fs x) ∞ μ).toReal ≤ (eLpNorm (fun y ↦ G n y - gs y) ∞ ν).toReal ∧
      (eLpNorm (fun y ↦ G n y - gs y) ∞ ν).toReal ≤ D₀ ∧
      Δ n ≤ (1 - q) ^ n * Δ 0 ∧
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ F n z.1 + G n z.2 -
          (fs z.1 + gs z.2)) 2 (μ.prod ν)).toReal ^ 2 ≤
        2 * γ ^ 2 * max (2 * D₀) ε ^ 2 * Δ 0 * (1 - q) ^ n / ε := by
  sorry

/-- 9.3 Coordinate gradient ascent converges linearly (PL paper, Corollary 2.8): under (E), for
bounded measurable `(f₀, g₀)` and `η ∈ (0, ε/√2)`, the larger of `‖f_n - f*‖_{L^∞(μ)}` and
`‖g_n - g*‖_{L^∞(ν)}` does not increase, `Δ_n ≤ (1 - q)^n Δ_0` with
`q = η(1 - η/(2ε))/(2γ_ε max(2M₀, ε))`, and
`‖f_n ⊕ g_n - f* ⊕ g*‖²_{L²} ≤ 2γ_ε² max(2M₀, ε)² Δ_0 (1 - q)^n/(η(1 - η/(2ε)))`. -/
theorem quadraticCoordinateGradientAscent_linear_rate {f₀ g₀ : EuclideanSpace ℝ (Fin d) → ℝ}
    (hf₀ : IsBoundedMeasurable f₀) (hg₀ : IsBoundedMeasurable g₀) {η : ℝ} (hη : 0 < η)
    (hηε : η < ε / √2) (n : ℕ) :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let p : ℕ → (EuclideanSpace ℝ (Fin d) → ℝ) ×
      (EuclideanSpace ℝ (Fin d) → ℝ) := quadraticCoordinateGradientAscent ε c μ ν η f₀ g₀
    let QOT : ℝ :=
      (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal +
        ε / 2
    let Δ : ℕ → ℝ := fun k ↦ QOT - (quadraticDualValue ε c μ ν μ ν (p k).1 (p k).2).toReal
    let M₀ : ℝ :=
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ f₀ z.1 + g₀ z.2 -
          (fs z.1 + gs z.2)) ∞ (μ.prod ν)).toReal
    let q : ℝ := η * (1 - η / (2 * ε)) / (2 * γ * max (2 * M₀) ε)
    max (eLpNorm (fun x ↦ (p (n + 1)).1 x - fs x) ∞ μ).toReal
        (eLpNorm (fun y ↦ (p (n + 1)).2 y - gs y) ∞ ν).toReal ≤
      max (eLpNorm (fun x ↦ (p n).1 x - fs x) ∞ μ).toReal
        (eLpNorm (fun y ↦ (p n).2 y - gs y) ∞ ν).toReal ∧
      Δ n ≤ (1 - q) ^ n * Δ 0 ∧
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ (p n).1 z.1 + (p n).2 z.2 -
          (fs z.1 + gs z.2)) 2
          (μ.prod ν)).toReal ^ 2 ≤
        2 * γ ^ 2 * max (2 * M₀) ε ^ 2 * Δ 0 * (1 - q) ^ n / (η * (1 - η / (2 * ε))) := by
  sorry

end Rates

/-! ### 9.5 The quadratic transform in closed form -/

/-- 9.5 The formula: for `μ` a probability measure, `c` measurable with `|c| ≤ M`, `φ` bounded
measurable and `ε > 0`, the transform `T(y)` of `quadPenalty` is the least value of
`μ(A)⁻¹ ∫_A (c(x, y) - φ(x)) dμ(x) + ε (μ(A)⁻¹ - 1)` over measurable `A` with `μ(A) > 0`, attained
at `A_y = {x | c(x, y) - φ(x) < T(y) + ε}`. -/
theorem isLeast_regularizedTransform_quadPenalty {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {ε : ℝ≥0} (hε : 0 < ε) {μ : Measure X} [IsProbabilityMeasure μ] {φ : X → ℝ}
    (hφ : IsBoundedMeasurable φ) (y : Y) :
    IsLeast {v : ℝ | ∃ A : Set X, MeasurableSet A ∧ μ A ≠ 0 ∧
        v = ((μ A).toReal)⁻¹ * ∫ x in A, (c (x, y) - φ x) ∂μ + ε * (((μ A).toReal)⁻¹ - 1)}
      (regularizedTransform quadPenalty ε c μ φ y) ∧
    μ {x | c (x, y) - φ x < regularizedTransform quadPenalty ε c μ φ y + ε} ≠ 0 ∧
    regularizedTransform quadPenalty ε c μ φ y =
      ((μ {x | c (x, y) - φ x < regularizedTransform quadPenalty ε c μ φ y + ε}).toReal)⁻¹ *
          ∫ x in {x | c (x, y) - φ x < regularizedTransform quadPenalty ε c μ φ y + ε},
            (c (x, y) - φ x) ∂μ +
        ε * (((μ {x | c (x, y) - φ x <
          regularizedTransform quadPenalty ε c μ φ y + ε}).toReal)⁻¹ - 1) := by
  sorry

/-- 9.5 Bounds and monotonicity: `essInf (c(·, y) - φ) ≤ T(y) ≤ ∫ (c(x, y) - φ(x)) dμ(x)`; `T(y)`
is concave in `φ` on bounded measurable functions; it is nondecreasing in `ε > 0`; and it tends to
the `μ`-essential infimum `essInf (c(·, y) - φ) μ` as `ε ↓ 0`. -/
theorem regularizedTransform_quadPenalty_bounds {c : X × Y → ℝ} (hc : IsBoundedMeasurable c)
    {μ : Measure X} [IsProbabilityMeasure μ] (y : Y) :
    (∀ ε : ℝ≥0, 0 < ε → ∀ φ : X → ℝ, IsBoundedMeasurable φ →
      essInf (fun x ↦ c (x, y) - φ x) μ ≤ regularizedTransform quadPenalty ε c μ φ y ∧
        regularizedTransform quadPenalty ε c μ φ y ≤ ∫ x, (c (x, y) - φ x) ∂μ) ∧
    (∀ ε : ℝ≥0, 0 < ε →
      ConcaveOn ℝ {φ : X → ℝ | IsBoundedMeasurable φ}
        fun φ ↦ regularizedTransform quadPenalty ε c μ φ y) ∧
    ∀ φ : X → ℝ, IsBoundedMeasurable φ →
      MonotoneOn (fun ε : ℝ≥0 ↦ regularizedTransform quadPenalty ε c μ φ y) (Ioi 0) ∧
        Tendsto (fun ε : ℝ≥0 ↦ regularizedTransform quadPenalty ε c μ φ y) (𝓝[>] 0)
          (𝓝 (essInf (fun x ↦ c (x, y) - φ x) μ)) := by
  sorry

/-- 9.5 Finite spaces: for positive weights `a` of mass `1`, `v_i = C_ij - f_i` and
`t(I) = a(I)⁻¹ ∑_{i ∈ I} a_i v_i + ε (a(I)⁻¹ - 1)`, the transform is `min_s t(L_s)` over the
sublevel sets `L_s = {i | v_i ≤ v_s}`; the minimum is attained at every `s` with `G(v_s) < ε` and
`G(v_{s'}) ≥ ε` whenever `v_{s'} > v_s`, `G(u) = ∑ a_i (u - v_i)₊`, and such an `s` exists. -/
theorem regularizedTransform_quadPenalty_finite [Nonempty ι] {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} (ha : ∀ i, 0 < a i) (ha1 : ∑ i, a i = 1) (f : ι → ℝ)
    (j : κ) :
    let v : ι → ℝ := fun i ↦ C i j - f i
    let L : ι → Finset ι := fun s ↦ Finset.univ.filter fun i ↦ v i ≤ v s
    let t : ι → ℝ := fun s ↦ (∑ i ∈ L s, a i)⁻¹ * ∑ i ∈ L s, a i * v i +
      ε * ((∑ i ∈ L s, a i)⁻¹ - 1)
    let G : ℝ → ℝ := fun u ↦ ∑ i, a i * max (u - v i) 0
    regularizedTransform quadPenalty ε (fun z : ι × κ ↦ C z.1 z.2) (weightMeasure a) f j =
        Finset.univ.inf' Finset.univ_nonempty t ∧
      (∀ s, G (v s) < ε → (∀ s', v s < v s' → (ε : ℝ) ≤ G (v s')) →
        regularizedTransform quadPenalty ε (fun z : ι × κ ↦ C z.1 z.2) (weightMeasure a) f j =
          t s) ∧
      ∃ s, G (v s) < ε ∧ ∀ s', v s < v s' → (ε : ℝ) ≤ G (v s') := by
  sorry

/-! ### 9.6 The semi-dual of the finite problem -/

include hconv hcont h1 hsl hsc hdiff in
/-- 9.6 The semi-dual objective is the maximum of `g ↦ regularizedDualObjective h ε C a b f g`,
attained only at `g = T f`. -/
theorem regularizedDualObjective_le_regularizedSemiDualObjective {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) (f : ι → ℝ) (g : κ → ℝ) :
    Matrix.regularizedDualObjective h ε C a b f g ≤
        Matrix.regularizedSemiDualObjective h ε C a b f ∧
      (Matrix.regularizedDualObjective h ε C a b f g =
          Matrix.regularizedSemiDualObjective h ε C a b f ↔
        g = fun j ↦ sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)}) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.6 The semi-dual objective is invariant under `f ↦ f + s` and concave. -/
theorem regularizedSemiDualObjective_add_const_and_concave {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) :
    (∀ (f : ι → ℝ) (s : ℝ), Matrix.regularizedSemiDualObjective h ε C a b (fun i ↦ f i + s) =
      Matrix.regularizedSemiDualObjective h ε C a b f) ∧
    ConcaveOn ℝ univ (Matrix.regularizedSemiDualObjective h ε C a b) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.6 The semi-dual objective is at most `regularizedValue h ε C a b`, with equality exactly
when `(f, T f)` maximizes the finite dual objective (is a pair of potentials, §3.5). -/
theorem regularizedSemiDualObjective_le_regularizedValue {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) (f : ι → ℝ) :
    Matrix.regularizedSemiDualObjective h ε C a b f ≤ Matrix.regularizedValue h ε C a b ∧
      (Matrix.regularizedSemiDualObjective h ε C a b f = Matrix.regularizedValue h ε C a b ↔
        ∀ f' g', Matrix.regularizedDualObjective h ε C a b f' g' ≤
          Matrix.regularizedDualObjective h ε C a b f
            fun j ↦ sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)}) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 9.6 The semi-dual objective is differentiable, with partial derivatives
`a_i (1 - ∑_j b_j (h*)'((f_i + (T f)_j - C_ij)/ε))` (Danskin's theorem for a unique maximizer). The
derivative is written as a combination of the coordinate projections. -/
theorem hasFDerivAt_regularizedSemiDualObjective {ε : ℝ≥0} (hε : 0 < ε)
    (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j)
    (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) (f : ι → ℝ) :
    let T : κ → ℝ := fun j ↦
      sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t - C i j) / ε)}
    HasFDerivAt (Matrix.regularizedSemiDualObjective h ε C a b)
      (∑ i, (a i * (1 - ∑ j, b j * penaltyConjDeriv h ((f i + T j - C i j) / ε))) •
        ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι ↦ ℝ) i) f := by
  sorry

/-- 9.6 For `klFun`, `(T f)_j = -ε log ∑_i a_i exp((f_i - C_ij)/ε)` and the semi-dual objective
is `∑_i a_i f_i + ∑_j b_j (T f)_j`. -/
theorem regularizedSemiDualObjective_klFun {ε : ℝ≥0} (hε : 0 < ε) (C : _root_.Matrix ι κ ℝ)
    {a : ι → ℝ} {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) (f : ι → ℝ) :
    (∀ j, sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv klFun ((f i + t - C i j) / ε)} =
      -ε * Real.log (∑ i, a i * Real.exp ((f i - C i j) / ε))) ∧
    Matrix.regularizedSemiDualObjective klFun ε C a b f =
      ∑ i, a i * f i + ∑ j, b j * (-ε * Real.log (∑ i, a i * Real.exp ((f i - C i j) / ε))) := by
  sorry

end Layer9


/-! ## Layer 10: quantitative stability -/

section Layer10

variable {X Y : Type*} [MetricSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
  [MetricSpace Y] [PolishSpace Y] [MeasurableSpace Y] [BorelSpace Y]
variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)

include hconv hcont h1 hsl in
/-- 10.1 item 2, shadows (Bayraktar–Eckstein–Zhang, Definition 2.4): every coupling `π` of
`(μ, ν)` has a coupling `π̃` of `(μ̃, ν̃)` with `W_p(π, π̃) ≤ W_p((μ, ν), (μ̃, ν̃))` and no larger
penalty against the product reference. `W_p` on `X × Y` is `wassersteinEDist p` of the images
under `WithLp.toLp p`, so that the metric is `(d_X^p + d_Y^p)^{1/p}`; the joint distance is
`(W_p(μ, μ̃)^p + W_p(ν, ν̃)^p)^{1/p}` in `ℝ≥0∞`. Finite `p`-th moments are about points `x₀`,
`y₀`. -/
theorem exists_shadow {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) {μ μ' : Measure X}
    {ν ν' : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure μ'] [IsProbabilityMeasure ν]
    [IsProbabilityMeasure ν'] (x₀ : X) (y₀ : Y)
    (hμ : ∫⁻ x, edist x₀ x ^ p.toReal ∂μ < ∞) (hμ' : ∫⁻ x, edist x₀ x ^ p.toReal ∂μ' < ∞)
    (hν : ∫⁻ y, edist y₀ y ^ p.toReal ∂ν < ∞) (hν' : ∫⁻ y, edist y₀ y ^ p.toReal ∂ν' < ∞)
    {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) :
    ∃ π' : Measure (X × Y), IsCoupling π' μ' ν' ∧
      wassersteinEDist p (π.map (WithLp.toLp p)) (π'.map (WithLp.toLp p)) ≤
        (wassersteinEDist p μ μ' ^ p.toReal + wassersteinEDist p ν ν' ^ p.toReal) ^
          (1 / p.toReal) ∧
      densityPenalty h π' (μ'.prod ν') ≤ densityPenalty h π (μ.prod ν) := by
  sorry


variable {lam₁ lam₂ : ℝ}
  (hC2 : ContDiffOn ℝ 2 h (Ioi 0)) (hlam₁ : 0 ≤ lam₁) (hlam₂ : 0 ≤ lam₂)
  (hh'' : ∀ t, 0 < t → 1 ≤ (lam₁ + lam₂ * t) * deriv (deriv h) t)

include hconv hcont h1 hsl hC2 hlam₁ hlam₂ hh'' in
/-- 10.1 Item 1, strong convexity at the optimizer (Bayraktar–Eckstein–Zhang, Lemma 3.2): for `h`
superlinear, `C²` on `(0, ∞)` with `1 ≤ (λ₁ + λ₂ t) h''(t)` (`h''` written `deriv (deriv h)`),
`π*` optimal, `π` a coupling and `ρ ≥ 0` measurable,
`(∫ ρ d|π - π*|)² ≤ (4 max(λ₁, λ₂)/ε) (∫ ρ² d(μ ⊗ ν + π + π*)) (F(π) - F(π*))`, with
`F(π) = ∫ c dπ + ε densityPenalty h π (μ ⊗ ν)` in `EReal` and `|π - π*|` the total variation of
the signed measure `π - π*`. The instances `IsProbabilityMeasure π`, `IsProbabilityMeasure π*`,
which follow from the coupling property, are needed to form `toSignedMeasure`. -/
theorem lintegral_totalVariation_sq_le {c : X × Y → ℝ} (hc : Continuous c) {μ : Measure X}
    {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {ε : ℝ≥0} (hε : 0 < ε)
    {πs : Measure (X × Y)}
    (hπs : IsRegularizedOptimal h ε (fun z ↦ (c z : EReal)) πs μ ν (μ.prod ν) lb)
    {π : Measure (X × Y)} (hπ : IsCoupling π μ ν) [IsProbabilityMeasure π]
    [IsProbabilityMeasure πs] {ρ : X × Y → ℝ≥0∞} (hρ : Measurable ρ) :
    (((∫⁻ z, ρ z ∂(π.toSignedMeasure - πs.toSignedMeasure).totalVariation) ^ 2 : ℝ≥0∞) :
        EReal) ≤
      ((ENNReal.ofReal (4 * max lam₁ lam₂ / ε) *
          ∫⁻ z, ρ z ^ 2 ∂(μ.prod ν + π + πs) : ℝ≥0∞) : EReal) *
        ((planCostBddBelow π hπ lb + (ε : EReal) * (densityPenalty h π (μ.prod ν) : EReal)) -
          (planCostBddBelow πs hπs.toIsCoupling lb +
            (ε : EReal) * (densityPenalty h πs (μ.prod ν) : EReal))) := by
  sorry

include hconv hcont h1 hsl hC2 hlam₁ hlam₂ hh'' in
/-- 10.1 Item 3, stability of the value (Bayraktar–Eckstein–Zhang, Lemma 2.6): under `(A_L)`,
`|C_ε(μ, ν) - C_ε(μ̃, ν̃)| ≤ L W_p((μ, ν), (μ̃, ν̃))`. For a continuous cost of growth of order `p`
and marginals of finite `p`-th moment the cost of a coupling is a Bochner integral, and `(A_L)`
and the values are written with real numbers (`toReal`). -/
theorem abs_regularizedTransportCost_sub_le {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)
    {μ μ' : Measure X} {ν ν' : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure μ']
    [IsProbabilityMeasure ν] [IsProbabilityMeasure ν'] (x₀ : X) (y₀ : Y)
    (hμ : ∫⁻ x, edist x₀ x ^ p.toReal ∂μ < ∞) (hμ' : ∫⁻ x, edist x₀ x ^ p.toReal ∂μ' < ∞)
    (hν : ∫⁻ y, edist y₀ y ^ p.toReal ∂ν < ∞) (hν' : ∫⁻ y, edist y₀ y ^ p.toReal ∂ν' < ∞)
    {c : X × Y → ℝ} (hc : Continuous c) {K₀ : ℝ}
    (hgrowth : ∀ x y, |c (x, y)| ≤ K₀ * (1 + dist x₀ x ^ p.toReal + dist y₀ y ^ p.toReal))
    {L : ℝ} (hAL : ∀ π π' : Measure (X × Y), IsCoupling π μ ν → IsCoupling π' μ' ν' →
      |∫ z, c z ∂π - ∫ z, c z ∂π'| ≤
        L * (wassersteinEDist p (π.map (WithLp.toLp p)) (π'.map (WithLp.toLp p))).toReal)
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    (lb' : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ' ν') {ε : ℝ≥0} (hε : 0 < ε) :
    |(regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal -
        (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ' ν' (μ'.prod ν') lb').toReal| ≤
      L * ((wassersteinEDist p μ μ' ^ p.toReal + wassersteinEDist p ν ν' ^ p.toReal) ^
        (1 / p.toReal)).toReal := by
  sorry

/-- 10.1 Item 4, weighted total variation (Villani, Proposition 7.10): for probability measures
`σ`, `σ'` on a Polish space with a compatible metric, `z₀` and `q ≥ 1`,
`W_q(σ, σ')^q ≤ 2^{q-1} ∫ d(z₀, ·)^q d|σ - σ'|`. -/
theorem wassersteinEDist_rpow_le_lintegral_totalVariation {Z : Type*} [MetricSpace Z]
    [PolishSpace Z] [MeasurableSpace Z] [BorelSpace Z] {σ σ' : Measure Z}
    [IsProbabilityMeasure σ] [IsProbabilityMeasure σ'] (z₀ : Z) {q : ℝ} (hq : 1 ≤ q) :
    wassersteinEDist (ENNReal.ofReal q) σ σ' ^ q ≤
      2 ^ (q - 1) *
        ∫⁻ z, edist z₀ z ^ q ∂(σ.toSignedMeasure - σ'.toSignedMeasure).totalVariation := by
  sorry

include hconv hcont h1 hsl hC2 hlam₁ hlam₂ hh'' in
/-- 10.1 Item 5, stability of the optimizers (Bayraktar–Eckstein–Zhang, Theorem 3.3): for
`q ∈ [1, p]` and marginals with finite `2q`-th moments, the optimal couplings satisfy
`W_q(π*, π̃*) ≤ 2^{1/q - 1/p} Δ + K (L Δ)^{1/(2q)}`, `Δ = W_p((μ, ν), (μ̃, ν̃))`. "`K` depends
only on `λ₁/ε`, `λ₂/ε` and the `2q`-th moments of `μ` and `ν`" is written as a function `K` of
these four numbers, chosen before the data (the moments are about `x₀`, `y₀`). -/
theorem wassersteinEDist_optimal_le {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hp : p ≠ ∞)
    (hqp : q ≤ p) (x₀ : X) (y₀ : Y) :
    ∃ K : ℝ → ℝ → ℝ≥0∞ → ℝ≥0∞ → ℝ≥0∞, ∀ (μ μ' : Measure X) (ν ν' : Measure Y)
      [IsProbabilityMeasure μ] [IsProbabilityMeasure μ'] [IsProbabilityMeasure ν]
      [IsProbabilityMeasure ν'],
      ∫⁻ x, edist x₀ x ^ p.toReal ∂μ' < ∞ → ∫⁻ y, edist y₀ y ^ p.toReal ∂ν' < ∞ →
      ∫⁻ x, edist x₀ x ^ (2 * q.toReal) ∂μ < ∞ → ∫⁻ y, edist y₀ y ^ (2 * q.toReal) ∂ν < ∞ →
      ∫⁻ x, edist x₀ x ^ p.toReal ∂μ < ∞ → ∫⁻ y, edist y₀ y ^ p.toReal ∂ν < ∞ →
      ∀ (c : X × Y → ℝ), Continuous c → ∀ K₀ : ℝ,
      (∀ x y, |c (x, y)| ≤ K₀ * (1 + dist x₀ x ^ p.toReal + dist y₀ y ^ p.toReal)) →
      ∀ L : ℝ, (∀ π π' : Measure (X × Y), IsCoupling π μ ν → IsCoupling π' μ' ν' →
        |∫ z, c z ∂π - ∫ z, c z ∂π'| ≤
          L * (wassersteinEDist p (π.map (WithLp.toLp p)) (π'.map (WithLp.toLp p))).toReal) →
      ∀ (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
        (lb' : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ' ν') (ε : ℝ≥0), 0 < ε →
      ∀ πs πs' : Measure (X × Y),
        IsRegularizedOptimal h ε (fun z ↦ (c z : EReal)) πs μ ν (μ.prod ν) lb →
        IsRegularizedOptimal h ε (fun z ↦ (c z : EReal)) πs' μ' ν' (μ'.prod ν') lb' →
        wassersteinEDist q (πs.map (WithLp.toLp q)) (πs'.map (WithLp.toLp q)) ≤
          2 ^ (1 / q.toReal - 1 / p.toReal) *
              (wassersteinEDist p μ μ' ^ p.toReal + wassersteinEDist p ν ν' ^ p.toReal) ^
                (1 / p.toReal) +
            K (lam₁ / ε) (lam₂ / ε) (∫⁻ x, edist x₀ x ^ (2 * q.toReal) ∂μ)
                (∫⁻ y, edist y₀ y ^ (2 * q.toReal) ∂ν) *
              (ENNReal.ofReal L * (wassersteinEDist p μ μ' ^ p.toReal +
                wassersteinEDist p ν ν' ^ p.toReal) ^ (1 / p.toReal)) ^ (1 / (2 * q.toReal)) := by
  sorry


section PotentialStability

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

variable {μ ν μ' ν' : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν]
  [IsProbabilityMeasure μ'] [IsProbabilityMeasure ν'] {lam Lam : ℝ}
  {c c' : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0} {ε ε' : ℝ≥0} {δμ : ℝ}
    {f g f' g' : EuclideanSpace ℝ (Fin d) → ℝ}
  (hd : 1 ≤ d) (hlam : 0 < lam) (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support)
  (hμcpt : IsCompact μ.support) (hμac : μ ≪ volume)
  (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
    lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
  (hνcpt : IsCompact ν.support) (hL : 0 < L)
  (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
    (WithLp.ofLp z)) (hε : 0 < ε)
  (hδμ : 0 < δμ) (hδμ1 : δμ ≤ 1)
  (hball : ∀ x ∈ μ.support, ∀ r : ℝ, 0 < r → δμ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal)
  (hf : LipschitzWith L f) (hg : LipschitzWith L g)
  (hfoc₁ : ∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε)
  (hfoc₂ : ∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε)
  (hμ' : MemLp (fun x : EuclideanSpace ℝ (Fin d) ↦ x) 2 μ')
    (hν' : MemLp (fun y : EuclideanSpace ℝ (Fin d) ↦ y) 2 ν')
  (hc' : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c'
    (WithLp.ofLp z)) (hε' : 0 < ε')
  (hf' : LipschitzWith L f') (hg' : LipschitzWith L g')
  (hfoc₁' : ∀ x, ∫ y, max (f' x + g' y - c' (x, y)) 0 ∂ν' = ε')
  (hfoc₂' : ∀ y, ∫ x, max (f' x + g' y - c' (x, y)) 0 ∂μ' = ε')

include hd hlam hlamLam hμconv hμcpt hμac hdens hνcpt hL hc hε hδμ hδμ1 hball hf hg hfoc₁ hfoc₂
  hμ' hν' hc' hε' hf' hg' hfoc₁' hfoc₂'

/-- 10.2 Lipschitz stability of the potentials (González-Sanz–Nutz, stability paper,
Theorem 3.1): for a datum `(μ, ν, c, ε)` satisfying (E) (as hypotheses) with a ball constant
`δ_μ` and potentials `(f, g)`, and a datum `(μ', ν', c', ε')` with finite second moments, an
`L`-Lipschitz cost and potentials `(f', g')` (Lipschitz, with the first-order conditions), with
`h = f ⊕ g`, `h' = f' ⊕ g'`,
`Δ = 2L (W₁(μ, μ')² + W₁(ν, ν')²)^{1/2} + ‖c - c'‖_{L²(μ⊗ν)} + |ε - ε'|`, `W₁` the real value of
`wassersteinEDist 1` on `E`, and `‖·‖_{Ω_μ×Ω_ν}` the supremum over `μ.support ×ˢ ν.support`:
(i) `‖h - h'‖_{L²(μ⊗ν)} ≤ (γ_ε/ε) max(‖h - h'‖_{Ω_μ×Ω_ν}, ε) Δ`; (ii) for `δ > 0`,
`Δ < min(δ, ε) √ϑ_δ/(2γ_ε)` implies `‖h - h'‖_{Ω_μ×Ω_ν} < δ`, with
`ϑ_δ = δ_μ min((δ/(8L))^d, 1) q_ν(δ/(8L))`; (iii) `‖h - h'‖_{L²(μ⊗ν)} ≤ γ_ε Δ` whenever
`Δ < ε √ϑ_ε/(2γ_ε)`. -/
theorem quadratic_potentials_stability :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let ϑ : ℝ → ℝ := fun δ ↦ δμ * min ((δ / (8 * L)) ^ d) 1 *
      ⨅ y : ν.support, (ν (Metric.ball ↑y (δ / (8 * L)))).toReal
    let Δ : ℝ := 2 * L * √((wassersteinEDist 1 μ μ').toReal ^ 2 +
        (wassersteinEDist 1 ν ν').toReal ^ 2) +
      (eLpNorm (fun z ↦ c z - c' z) 2 (μ.prod ν)).toReal + |(ε : ℝ) - ε'|
    let L2 : ℝ :=
      (eLpNorm
        (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦ f z.1 + g z.2 -
          (f' z.1 + g' z.2)) 2 (μ.prod ν)).toReal
    let S : ℝ := ⨆ z ∈ μ.support ×ˢ ν.support, |f z.1 + g z.2 - (f' z.1 + g' z.2)|
    L2 ≤ γ / ε * max S ε * Δ ∧
      (∀ δ : ℝ, 0 < δ → Δ < min δ ε * √(ϑ δ) / (2 * γ) → S < δ) ∧
      (Δ < ε * √(ϑ ε) / (2 * γ) → L2 ≤ γ * Δ) := by
  sorry

/-- 10.2 The uniform estimate (stability paper, Theorem 4.1): for sets `𝒳 ⊇ Ω_μ ∪ Ω_μ'` and
`𝒴 ⊇ Ω_ν ∪ Ω_ν'`, with `Δ_* = 2L (W₁(μ, μ')² + W₁(ν, ν')²)^{1/2} + ‖c - c'‖_{𝒳×𝒴} + |ε - ε'|`,
`q̂_ε = q_ν(ε/(4L))`, `κ̂_ε = δ_μ min((ε/(4L))^d, 1)` and
`η̂_ε = min(ε√ϑ_ε/(2γ_ε), ε q̂_ε/(2(1 + γ_ε)), ε κ̂_ε/(2(1 + γ_ε)))`: if `Δ_* < η̂_ε`, then with
`a = ∫ (g' - g) dν`, `‖f - f' - a‖_𝒳 ≤ (1 + γ_ε) q̂_ε⁻¹ Δ_*`,
`‖g - g' + a‖_𝒴 ≤ (1 + γ_ε) κ̂_ε⁻¹ Δ_*` and `‖h - h'‖_{𝒳×𝒴} ≤ (1 + γ_ε)(q̂_ε⁻¹ + κ̂_ε⁻¹) Δ_*`.
The norms are suprema over the sets. -/
theorem quadratic_potentials_uniform_stability {𝒳 𝒴 : Set (EuclideanSpace ℝ (Fin d))}
    (h𝒳 : μ.support ∪ μ'.support ⊆ 𝒳) (h𝒴 : ν.support ∪ ν'.support ⊆ 𝒴) :
    let γ : ℝ := 16 * δμ⁻¹ * max (8 * L / ε) 1 ^ d * (Lam ^ 2 / lam ^ 2) *
      (⌈8 * L * Metric.diam μ.support / ε⌉₊ : ℝ) ^ (d + 2) /
        ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let ϑε : ℝ := δμ * min ((ε / (8 * L)) ^ d) 1 *
      ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal
    let Δs : ℝ := 2 * L * √((wassersteinEDist 1 μ μ').toReal ^ 2 +
        (wassersteinEDist 1 ν ν').toReal ^ 2) +
      (⨆ z ∈ 𝒳 ×ˢ 𝒴, |c z - c' z|) + |(ε : ℝ) - ε'|
    let qh : ℝ := ⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (4 * L)))).toReal
    let κh : ℝ := δμ * min ((ε / (4 * L)) ^ d) 1
    let ηh : ℝ :=
      min (ε * √ϑε / (2 * γ)) (min (ε * qh / (2 * (1 + γ))) (ε * κh / (2 * (1 + γ))))
    let a : ℝ := ∫ y, (g' y - g y) ∂ν
    Δs < ηh →
      (⨆ x ∈ 𝒳, |f x - f' x - a|) ≤ (1 + γ) * qh⁻¹ * Δs ∧
      (⨆ y ∈ 𝒴, |g y - g' y + a|) ≤ (1 + γ) * κh⁻¹ * Δs ∧
      (⨆ z ∈ 𝒳 ×ˢ 𝒴, |f z.1 + g z.2 - (f' z.1 + g' z.2)|) ≤ (1 + γ) * (qh⁻¹ + κh⁻¹) * Δs := by
  sorry

end PotentialStability

/-- 10.3 Nondegeneracy from concavity (stability paper, Proposition 6.3): under (E) with
Lipschitz potentials `(f, g)` satisfying the first-order conditions, `σ = f ⊕ g - c` and
`Σ = spt π_ε`: if `x ↦ σ(x, y)` is concave on the convex `Ω_μ` for every `y ∈ Ω_ν` and
`diam(Ω_μ) > 0`, then `σ(z) ≤ -a · infDist z Σ` on `(Ω_μ × Ω_ν) \ Σ` with `a = ε/diam(Ω_μ)`, the
distance being that of `WithLp 2 (E × E)`. -/
theorem nondegenerate_of_concaveOn {d : ℕ} (hd : 1 ≤ d)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {lam Lam : ℝ} (hlam : 0 < lam) (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support)
    (hμcpt : IsCompact μ.support) (hμac : μ ≪ volume)
    (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
      lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
    (hνcpt : IsCompact ν.support)
    {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0} (hL : 0 < L)
    (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) ×
      EuclideanSpace ℝ (Fin d)) ↦ c (WithLp.ofLp z))
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {ε : ℝ≥0} (hε : 0 < ε)
    {f g : EuclideanSpace ℝ (Fin d) → ℝ} (hf : LipschitzWith L f) (hg : LipschitzWith L g)
    (hfoc₁ : ∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε)
    (hfoc₂ : ∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε)
    {π : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (hπ : IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν) lb)
    (hconc : ∀ y ∈ ν.support, ConcaveOn ℝ μ.support fun x ↦ f x + g y - c (x, y))
    (hdiam : 0 < Metric.diam μ.support) :
    ∀ z ∈ (μ.support ×ˢ ν.support) \ π.support,
      f z.1 + g z.2 - c z ≤ -(ε / Metric.diam μ.support) *
        Metric.infDist (WithLp.toLp 2 z) (WithLp.toLp 2 '' π.support) := by
  sorry


section ClassD

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

variable {μ ν μ' ν' : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν]
  [IsProbabilityMeasure μ'] [IsProbabilityMeasure ν']
  {c c' : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0}
    {ε ε' ε₀ D lam₀ Lam₀ δ₀ q₀ : ℝ} {f g f' g' : EuclideanSpace ℝ (Fin d) → ℝ}
  (hd : 1 ≤ d) (hL : 0 < L) (hε₀ : 0 < ε₀) (hD : 0 < D) (hlam₀ : 0 < lam₀) (hlamLam₀ : lam₀ ≤ Lam₀)
  (hδ₀ : 0 < δ₀) (hδ₀1 : δ₀ ≤ 1) (hq₀ : 0 < q₀) (hq₀1 : q₀ ≤ 1)
  -- the first datum is in the class `𝔇(ε₀, D, L, λ₀, Λ₀, δ₀, q₀)`
  (hε : ε₀ ≤ ε)
    (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
      (WithLp.ofLp z))
  (hμcpt : IsCompact μ.support) (hμconv : Convex ℝ μ.support)
  (hμdiam : Metric.diam μ.support ≤ D) (hμac : μ ≪ volume)
  (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
    lam₀ ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam₀)
  (hball : ∀ x ∈ μ.support, ∀ r : ℝ, 0 < r → δ₀ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal)
  (hνcpt : IsCompact ν.support)
  (hq : q₀ ≤ ⨅ y : ν.support, (ν (Metric.ball ↑y (ε₀ / (8 * L)))).toReal)
  -- the second datum is in the same class
  (hε' : ε₀ ≤ ε')
    (hc' : LipschitzWith L fun z : WithLp 2
      (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c' (WithLp.ofLp z))
  (hμcpt' : IsCompact μ'.support) (hμconv' : Convex ℝ μ'.support)
  (hμdiam' : Metric.diam μ'.support ≤ D) (hμac' : μ' ≪ volume)
  (hdens' : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ'.support →
    lam₀ ≤ (μ'.rnDeriv volume x).toReal ∧ (μ'.rnDeriv volume x).toReal ≤ Lam₀)
  (hball' : ∀ x ∈ μ'.support, ∀ r : ℝ, 0 < r →
    δ₀ * min (r ^ d) 1 ≤ (μ' (Metric.ball x r)).toReal)
  (hνcpt' : IsCompact ν'.support)
  (hq' : q₀ ≤ ⨅ y : ν'.support, (ν' (Metric.ball ↑y (ε₀ / (8 * L)))).toReal)
  -- potentials of the two data
  (hf : LipschitzWith L f) (hg : LipschitzWith L g)
  (hfoc₁ : ∀ x, ∫ y, max (f x + g y - c (x, y)) 0 ∂ν = ε)
  (hfoc₂ : ∀ y, ∫ x, max (f x + g y - c (x, y)) 0 ∂μ = ε)
  (hf' : LipschitzWith L f') (hg' : LipschitzWith L g')
  (hfoc₁' : ∀ x, ∫ y, max (f' x + g' y - c' (x, y)) 0 ∂ν' = ε')
  (hfoc₂' : ∀ y, ∫ x, max (f' x + g' y - c' (x, y)) 0 ∂μ' = ε')

include hd hL hε₀ hD hlam₀ hlamLam₀ hδ₀ hδ₀1 hq₀ hq₀1 hε hc hμcpt hμconv hμdiam hμac hdens hball
  hνcpt hq hε' hc' hμcpt' hμconv' hμdiam' hμac' hdens' hball' hνcpt' hq' hf hg hfoc₁ hfoc₂ hf' hg'
  hfoc₁' hfoc₂'

/-- 10.2 The uniform forms on the class `𝔇` (stability paper, Corollaries 3.3 and 4.2), the
class conditions written as hypotheses on each datum (no structure): with `γ_𝔇`, `ϑ_𝔇`,
`η_𝔇 = ε₀ √ϑ_𝔇/(2γ_𝔇)`, `κ_𝔇`, `η*_𝔇` and `C_𝔇` as in the README, `Δ`, `Δ'` and `Δ̄` the
quantity `Δ` of `quadratic_potentials_stability` with the norms of `L²(μ ⊗ ν)`, `L²(μ' ⊗ ν')`
and `L²(μ̄)`, `μ̄ = (μ ⊗ ν + μ' ⊗ ν')/2`: if `max(Δ, Δ') < η_𝔇` then
`‖h - h'‖_{L²(μ⊗ν)} ≤ γ_𝔇 Δ`, `‖h - h'‖_{L²(μ'⊗ν')} ≤ γ_𝔇 Δ'`, `‖h - h'‖_{L²(μ̄)} ≤ γ_𝔇 Δ̄`; and if
`Δ_* < η*_𝔇` then `‖h - h'‖_{𝒳×𝒴} ≤ C_𝔇 Δ_*`. -/
theorem quadratic_potentials_stability_classD {𝒳 𝒴 : Set (EuclideanSpace ℝ (Fin d))}
    (h𝒳 : μ.support ∪ μ'.support ⊆ 𝒳) (h𝒴 : ν.support ∪ ν'.support ⊆ 𝒴) :
    let γD : ℝ := 16 * δ₀⁻¹ * max (8 * L / ε₀) 1 ^ d * (Lam₀ ^ 2 / lam₀ ^ 2) *
      (⌈8 * L * D / ε₀⌉₊ : ℝ) ^ (d + 2) / q₀
    let ϑD : ℝ := δ₀ * min ((ε₀ / (8 * L)) ^ d) 1 * q₀
    let ηD : ℝ := ε₀ * √ϑD / (2 * γD)
    let κD : ℝ := δ₀ * min ((ε₀ / (4 * L)) ^ d) 1
    let ηsD : ℝ := min ηD (min (ε₀ * q₀ / (2 * (1 + γD))) (ε₀ * κD / (2 * (1 + γD))))
    let CD : ℝ := (1 + γD) * (q₀⁻¹ + κD⁻¹)
    let W : ℝ := 2 * L * √((wassersteinEDist 1 μ μ').toReal ^ 2 +
      (wassersteinEDist 1 ν ν').toReal ^ 2)
    let μbar : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) := (2 : ℝ≥0∞)⁻¹ •
      (μ.prod ν + μ'.prod ν')
    let Δ : ℝ := W + (eLpNorm (fun z ↦ c z - c' z) 2 (μ.prod ν)).toReal + |ε - ε'|
    let Δ' : ℝ := W + (eLpNorm (fun z ↦ c z - c' z) 2 (μ'.prod ν')).toReal + |ε - ε'|
    let Δbar : ℝ := W + (eLpNorm (fun z ↦ c z - c' z) 2 μbar).toReal + |ε - ε'|
    let Δs : ℝ := W + (⨆ z ∈ 𝒳 ×ˢ 𝒴, |c z - c' z|) + |ε - ε'|
    let H : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ := fun z ↦ f z.1 + g z.2 -
      (f' z.1 + g' z.2)
    (max Δ Δ' < ηD →
      (eLpNorm H 2 (μ.prod ν)).toReal ≤ γD * Δ ∧ (eLpNorm H 2 (μ'.prod ν')).toReal ≤ γD * Δ' ∧
        (eLpNorm H 2 μbar).toReal ≤ γD * Δbar) ∧
      (Δs < ηsD → (⨆ z ∈ 𝒳 ×ˢ 𝒴, |H z|) ≤ CD * Δs) := by
  sorry

/-- 10.3 Stability of the optimal coupling (stability paper, Theorem 5.1): for both data in `𝔇`
with optimal couplings `π`, `π'` and optimal densities `ζ = (h - c)₊/ε`, `ζ' = (h' - c')₊/ε'`: if
`max(Δ, Δ') < η_𝔇` then `‖ζ - ζ'‖_{L²(μ̄)} ≤ Δ̂`, `‖π - π'‖_TV ≤ Δ̂/2 + ((A + A')/2) Δ_TV` and
`W₁(π, π') ≤ D_* Δ̂/2 + √2 ((A + A')/2 + ((√2 + 1) L D_*/4)(1/ε + 1/ε')) Δ_W`, with the README's
`Δ_W`, `Δ_TV`, `A`, `A'`, `D_*` and `Δ̂`; `‖σ - σ'‖_TV = sup_A |σ(A) - σ'(A)|` over measurable
`A`, and `W₁` on `E × E` is taken for the metric of `WithLp 2 (E × E)`. -/
theorem optimal_coupling_stability_classD
    {π π' : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    (lb' : IntegrableSplitLowerBound (fun z ↦ (c' z : EReal)) μ' ν')
    (hπ : IsRegularizedOptimal quadPenalty ε.toNNReal (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν)
      lb)
    (hπ' : IsRegularizedOptimal quadPenalty ε'.toNNReal (fun z ↦ (c' z : EReal)) π' μ' ν'
      (μ'.prod ν') lb') :
    let γD : ℝ := 16 * δ₀⁻¹ * max (8 * L / ε₀) 1 ^ d * (Lam₀ ^ 2 / lam₀ ^ 2) *
      (⌈8 * L * D / ε₀⌉₊ : ℝ) ^ (d + 2) / q₀
    let ϑD : ℝ := δ₀ * min ((ε₀ / (8 * L)) ^ d) 1 * q₀
    let ηD : ℝ := ε₀ * √ϑD / (2 * γD)
    let W : ℝ := √((wassersteinEDist 1 μ μ').toReal ^ 2 + (wassersteinEDist 1 ν ν').toReal ^ 2)
    let μbar : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) := (2 : ℝ≥0∞)⁻¹ •
      (μ.prod ν + μ'.prod ν')
    let Δ : ℝ := 2 * L * W + (eLpNorm (fun z ↦ c z - c' z) 2 (μ.prod ν)).toReal + |ε - ε'|
    let Δ' : ℝ := 2 * L * W + (eLpNorm (fun z ↦ c z - c' z) 2 (μ'.prod ν')).toReal + |ε - ε'|
    let Δbar : ℝ := 2 * L * W + (eLpNorm (fun z ↦ c z - c' z) 2 μbar).toReal + |ε - ε'|
    let TV : Measure (EuclideanSpace ℝ (Fin d)) → Measure (EuclideanSpace ℝ (Fin d)) →
      ℝ := fun σ σ' ↦
      ⨆ (A : Set (EuclideanSpace ℝ (Fin d))) (_ : MeasurableSet A), |(σ A).toReal - (σ' A).toReal|
    let ΔTV : ℝ := TV μ μ' + TV ν ν'
    let G : Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) := (μ.support ∪ μ'.support) ×ˢ
      (ν.support ∪ ν'.support)
    let A : ℝ := 1 + 6 * (⨆ z ∈ G, |c z|) / ε
    let A' : ℝ := 1 + 6 * (⨆ z ∈ G, |c' z|) / ε'
    let Ds : ℝ := Metric.diam (WithLp.toLp 2 '' ((μ.support ×ˢ ν.support) ∪
      (μ'.support ×ˢ ν'.support)) : Set
        (WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))))
    let cL2 : ℝ := (eLpNorm (fun z ↦ c z - c' z) 2 μbar).toReal
    let Δhat : ℝ := min ((γD * Δbar + cL2 + A' * |ε - ε'|) / ε)
      ((γD * Δbar + cL2 + A * |ε - ε'|) / ε')
    max Δ Δ' < ηD →
      (eLpNorm (fun z ↦ max (f z.1 + g z.2 - c z) 0 / ε -
        max (f' z.1 + g' z.2 - c' z) 0 / ε') 2 μbar).toReal ≤ Δhat ∧
      (⨆ (B : Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))) (_ : MeasurableSet B),
        |(π B).toReal - (π' B).toReal|) ≤
        Δhat / 2 + (A + A') / 2 * ΔTV ∧
      (wassersteinEDist 1 (π.map (WithLp.toLp 2)) (π'.map (WithLp.toLp 2))).toReal ≤
        Ds * Δhat / 2 +
          √2 * ((A + A') / 2 + ((√2 + 1) * L * Ds / 4) * (1 / ε + 1 / ε')) * W := by
  sorry

/-- 10.3 Stability of the support (stability paper, Theorem 6.1): for both data in `𝔇`, with
`Σ = spt π`, `Σ' = spt π'`, `σ = h - c`, `σ' = h' - c'` satisfying the exterior nondegeneracy
`σ(z) ≤ -a · infDist z Σ` on `(Ω_μ × Ω_ν) \ Σ` (and the same for the primed data), `a > 0`,
`Δ_Ω = (hausdorffDist Ω_μ Ω_μ'² + hausdorffDist Ω_ν Ω_ν'²)^{1/2}` and
`δ_* = C_𝔇 Δ_* + ‖c - c'‖_{𝒳×𝒴}`: if `Δ_* < η*_𝔇` then
`hausdorffDist Σ Σ' ≤ (1 + (√2 + 1) L/a) Δ_Ω + δ_*/a`. Distances in `E × E` are those of
`WithLp 2 (E × E)`. -/
theorem hausdorffDist_support_le_classD {𝒳 𝒴 : Set (EuclideanSpace ℝ (Fin d))}
    (h𝒳 : μ.support ∪ μ'.support ⊆ 𝒳)
    (h𝒴 : ν.support ∪ ν'.support ⊆ 𝒴)
      {π π' : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    (lb' : IntegrableSplitLowerBound (fun z ↦ (c' z : EReal)) μ' ν')
    (hπ : IsRegularizedOptimal quadPenalty ε.toNNReal (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν)
      lb)
    (hπ' : IsRegularizedOptimal quadPenalty ε'.toNNReal (fun z ↦ (c' z : EReal)) π' μ' ν'
      (μ'.prod ν') lb')
    {a : ℝ} (ha : 0 < a)
    (hnd : ∀ z ∈ (μ.support ×ˢ ν.support) \ π.support, f z.1 + g z.2 - c z ≤
      -a * Metric.infDist (WithLp.toLp 2 z) (WithLp.toLp 2 '' π.support))
    (hnd' : ∀ z ∈ (μ'.support ×ˢ ν'.support) \ π'.support, f' z.1 + g' z.2 - c' z ≤
      -a * Metric.infDist (WithLp.toLp 2 z) (WithLp.toLp 2 '' π'.support)) :
    let γD : ℝ := 16 * δ₀⁻¹ * max (8 * L / ε₀) 1 ^ d * (Lam₀ ^ 2 / lam₀ ^ 2) *
      (⌈8 * L * D / ε₀⌉₊ : ℝ) ^ (d + 2) / q₀
    let ϑD : ℝ := δ₀ * min ((ε₀ / (8 * L)) ^ d) 1 * q₀
    let ηD : ℝ := ε₀ * √ϑD / (2 * γD)
    let κD : ℝ := δ₀ * min ((ε₀ / (4 * L)) ^ d) 1
    let ηsD : ℝ := min ηD (min (ε₀ * q₀ / (2 * (1 + γD))) (ε₀ * κD / (2 * (1 + γD))))
    let CD : ℝ := (1 + γD) * (q₀⁻¹ + κD⁻¹)
    let Δs : ℝ := 2 * L * √((wassersteinEDist 1 μ μ').toReal ^ 2 +
        (wassersteinEDist 1 ν ν').toReal ^ 2) + (⨆ z ∈ 𝒳 ×ˢ 𝒴, |c z - c' z|) + |ε - ε'|
    let ΔΩ : ℝ := √(Metric.hausdorffDist μ.support μ'.support ^ 2 +
      Metric.hausdorffDist ν.support ν'.support ^ 2)
    let δs : ℝ := CD * Δs + ⨆ z ∈ 𝒳 ×ˢ 𝒴, |c z - c' z|
    Δs < ηsD →
      Metric.hausdorffDist
        (WithLp.toLp 2 '' π.support : Set
          (WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))))
          (WithLp.toLp 2 '' π'.support) ≤
        (1 + (√2 + 1) * L / a) * ΔΩ + δs / a := by
  sorry

end ClassD

end Layer10

/-! ## Layer 11: sparsity -/

section Layer11

section Abstract

open scoped RealInnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- 11.1 The threshold (González-Sanz–Nutz, linear programs paper, Theorem 2.5(a)): for
`P = convexHull ℝ S`, `x*` the minimizer of least norm of `⟨c, ·⟩` on `P` and `x^η` the minimizer
of `⟨c, x⟩ + ‖x‖²/η` on `P`, `x^η = x*` exactly when `2 ⟨x*, x* - x⟩ ≤ η ⟨c, x - x*⟩` for every
`x ∈ S`. -/
theorem eq_iff_threshold {S : Finset V} (hS : S.Nonempty) (c : V) {xstar : V}
    (hxstar : xstar ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫) (convexHull ℝ (S : Set V)) xstar)
    (hleast : ∀ x ∈ convexHull ℝ (S : Set V),
      IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x → ‖xstar‖ ≤ ‖x‖)
    {η : ℝ} (hη : 0 < η) {xη : V}
    (hxη : xη ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫ + ‖x‖ ^ 2 / η) (convexHull ℝ (S : Set V)) xη) :
    xη = xstar ↔ ∀ x ∈ S, 2 * ⟪xstar, xstar - x⟫ ≤ η * ⟪c, x - xstar⟫ := by
  sorry

/-- 11.1 `x^η` is unique and is the projection of `-ηc/2` onto `P = convexHull ℝ S`
(González-Sanz–Nutz, linear programs paper, Lemma 2.1). -/
theorem existsUnique_isMinOn_inner_add_sq {S : Finset V} (hS : S.Nonempty) (c : V) {η : ℝ}
    (hη : 0 < η) :
    ∃! x, x ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun y ↦ ⟪c, y⟫ + ‖y‖ ^ 2 / η) (convexHull ℝ (S : Set V)) x ∧
      ∀ y ∈ convexHull ℝ (S : Set V), ‖x - (-(η / 2) • c)‖ ≤ ‖y - (-(η / 2) • c)‖ := by
  sorry

/-- 11.1 `⟨c, x^η - x*⟩ ≤ (‖x*‖² - ‖x^η‖² - ‖x* - x^η‖²)/η` (Lemma 2.2), and
`‖x^η - x₀‖ ≤ ‖c‖ η/2` for `x₀` the projection of `0` onto `P` (Proposition 2.7). -/
theorem inner_sub_le_and_norm_sub_le {S : Finset V} (hS : S.Nonempty) (c : V) {xstar : V}
    (hxstar : xstar ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫) (convexHull ℝ (S : Set V)) xstar)
    (hleast : ∀ x ∈ convexHull ℝ (S : Set V),
      IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x → ‖xstar‖ ≤ ‖x‖)
    {η : ℝ} (hη : 0 < η) {xη : V}
    (hxη : xη ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫ + ‖x‖ ^ 2 / η) (convexHull ℝ (S : Set V)) xη)
    {x₀ : V} (hx₀ : x₀ ∈ convexHull ℝ (S : Set V) ∧ IsMinOn norm (convexHull ℝ (S : Set V)) x₀) :
    ⟪c, xη - xstar⟫ ≤ (‖xstar‖ ^ 2 - ‖xη‖ ^ 2 - ‖xstar - xη‖ ^ 2) / η ∧
      ‖xη - x₀‖ ≤ ‖c‖ * η / 2 := by
  sorry

/-- 11.1 Stationary convergence and the last segment (Lemma 2.4 and Theorem 2.5(b)), for a family
`x η` of the minimizers `x^η`: `η ↦ x^η` is affine on each interval of a finite partition
`0 = t₀ < ⋯ < t_N` of `(0, t_N]` and equal to `x*` from `t_N` on; and if the threshold `η* > 0`
(written through its characterization `x^η = x* ↔ η* ≤ η`, Theorem 2.5(a)), `η₀ < η*` and
`η ↦ x^η` is affine on `[η₀, η*]`, then for `η ∈ [η₀, η*)`,
`⟨c, x^η - x*⟩ ≤ (η* - η) ⟨c, x^{η₀} - x*⟩²/(2 ‖x* - x^{η₀}‖²) ≤ (η* - η) ‖c‖²/2`. -/
theorem piecewiseAffine_and_lastSegment {S : Finset V} (hS : S.Nonempty) (c : V) {xstar : V}
    (hxstar : xstar ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫) (convexHull ℝ (S : Set V)) xstar)
    (hleast : ∀ x ∈ convexHull ℝ (S : Set V),
      IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x → ‖xstar‖ ≤ ‖x‖)
    {x : ℝ → V} (hx : ∀ η, 0 < η → x η ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun y ↦ ⟪c, y⟫ + ‖y‖ ^ 2 / η) (convexHull ℝ (S : Set V)) (x η)) :
    (∃ (N : ℕ) (t : Fin (N + 1) → ℝ), StrictMono t ∧ t 0 = 0 ∧
      (∀ k : Fin N, ∃ u w : V, ∀ η ∈ Icc (t k.castSucc) (t k.succ), 0 < η → x η = u + η • w) ∧
      ∀ η, t (Fin.last N) ≤ η → 0 < η → x η = xstar) ∧
    ∀ ηstar η₀ : ℝ, 0 < ηstar → (∀ η, 0 < η → (x η = xstar ↔ ηstar ≤ η)) → 0 < η₀ →
      η₀ < ηstar → (∃ u w : V, ∀ η ∈ Icc η₀ ηstar, x η = u + η • w) →
      ∀ η ∈ Ico η₀ ηstar,
        ⟪c, x η - xstar⟫ ≤ (ηstar - η) * ⟪c, x η₀ - xstar⟫ ^ 2 / (2 * ‖xstar - x η₀‖ ^ 2) ∧
          (ηstar - η) * ⟪c, x η₀ - xstar⟫ ^ 2 / (2 * ‖xstar - x η₀‖ ^ 2) ≤
            (ηstar - η) * ‖c‖ ^ 2 / 2 := by
  sorry

open scoped Classical in
/-- 11.1 The bound on the threshold (Corollary 2.6): when `S ⊄ M`, `M` the minimizers of
`⟨c, ·⟩` on `P`, `η* = 2 max_{x ∈ S \ M} ⟨x*, x* - x⟩/⟨c, x - x*⟩ ≤ 2BD/Δ`, with
`B = sup_{x ∈ P} ‖x‖`, `D = diam P` and `Δ = min_{x ∈ S \ M} ⟨c, x - x*⟩`. -/
theorem threshold_le {S : Finset V} (c : V) {xstar : V}
    (hxstar : xstar ∈ convexHull ℝ (S : Set V) ∧
      IsMinOn (fun x ↦ ⟪c, x⟫) (convexHull ℝ (S : Set V)) xstar)
    (hleast : ∀ x ∈ convexHull ℝ (S : Set V),
      IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x → ‖xstar‖ ≤ ‖x‖)
    (hSM : (S.filter fun x ↦ ¬ IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x).Nonempty) :
    2 * (S.filter fun x ↦ ¬ IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x).sup' hSM
        (fun x ↦ ⟪xstar, xstar - x⟫ / ⟪c, x - xstar⟫) ≤
      2 * (⨆ x ∈ convexHull ℝ (S : Set V), ‖x‖) * Metric.diam (convexHull ℝ (S : Set V)) /
        (S.filter fun x ↦ ¬ IsMinOn (fun y ↦ ⟪c, y⟫) (convexHull ℝ (S : Set V)) x).inf' hSM
          (fun x ↦ ⟪c, x - xstar⟫) := by
  sorry

end Abstract

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 11.1 The transport polytope is a polyhedron in the sense of `TauCeti.polyhedron`, cut out by
the constraints `π_ij ≥ 0` (index `Sum.inl (i, j)`) and two inequalities for each marginal
equation (index `Sum.inr (k, s)`, `k` a row or a column, `s` the sign). -/
theorem exists_transportPolytope_eq_polyhedron (a : ι → ℝ) (b : κ → ℝ) :
    ∃ (f : (ι × κ) ⊕ ((ι ⊕ κ) × Bool) → Module.Dual ℝ (_root_.Matrix ι κ ℝ))
      (c : (ι × κ) ⊕ ((ι ⊕ κ) × Bool) → ℝ),
      _root_.Matrix.transportPolytope a b = TauCeti.polyhedron f c := by
  sorry

/-- 11.1 For positive weights of mass `1`, the transport polytope is compact and convex, has
finitely many extreme points, and is their convex hull. -/
theorem transportPolytope_eq_convexHull_extremePoints {a : ι → ℝ} {b : κ → ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1) :
    IsCompact (_root_.Matrix.transportPolytope a b) ∧
      Convex ℝ (_root_.Matrix.transportPolytope a b) ∧
      (extremePoints ℝ (_root_.Matrix.transportPolytope a b)).Finite ∧
      convexHull ℝ (extremePoints ℝ (_root_.Matrix.transportPolytope a b)) =
        _root_.Matrix.transportPolytope a b := by
  sorry


/-- 11.1 The finite problem for `quadPenalty` as such a program: on the polytope,
`regularizedObjective quadPenalty ε C a b π = ⟨c, π⟩_w + ‖π‖²_w/η - ε/2` with
`⟨x, y⟩_w = ∑ x_ij y_ij/(a_i b_j)`, `c_ij = a_i b_j C_ij` and `η = 2/ε`, written out in
coordinates (the weighted inner product is not an instance on matrices). -/
theorem regularizedObjective_quadPenalty_eq {ε : ℝ≥0} (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ}
    {b : κ → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1)
    (hb1 : ∑ j, b j = 1) {π : _root_.Matrix ι κ ℝ} (hπ : π ∈ _root_.Matrix.transportPolytope a b) :
    Matrix.regularizedObjective quadPenalty ε C a b π =
      ∑ i, ∑ j, (a i * b j * C i j) * π i j / (a i * b j) +
        (ε / 2) * ∑ i, ∑ j, π i j ^ 2 / (a i * b j) - ε / 2 := by
  sorry

/-- 11.1 The transport statements (extending González-Sanz–Nutz, Proposition 3.1): for positive
weights of mass `1`, `ε > 0` and `π*(C)` the minimizer of §3.1 for `quadPenalty`: `π*(C)` is
optimal for the unregularized problem exactly when it is the optimal plan `x*` of least
`‖·‖_w`; this holds for every `ε > 0` when every extreme point of the polytope is optimal, and
otherwise exactly when `ε ≤ 2/η*` for a threshold `η* > 0`; and
`‖π*(C) - a ⊗ b‖_w ≤ ‖c‖_w/ε`, `‖c‖²_w = ∑ a_i b_j C_ij²`. -/
theorem quadPenalty_sparsity (C : _root_.Matrix ι κ ℝ) {a : ι → ℝ} {b : κ → ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ j, 0 < b j) (ha1 : ∑ i, a i = 1) (hb1 : ∑ j, b j = 1)
    {πs : ℝ≥0 → _root_.Matrix ι κ ℝ}
    (hπs : ∀ ε, 0 < ε → πs ε ∈ _root_.Matrix.transportPolytope a b ∧
      Matrix.regularizedObjective quadPenalty ε C a b (πs ε) =
        Matrix.regularizedValue quadPenalty ε C a b)
    {xstar : _root_.Matrix ι κ ℝ}
    (hxstar : xstar ∈ _root_.Matrix.transportPolytope a b ∧
      IsMinOn (fun π ↦ ∑ i, ∑ j, C i j * π i j) (_root_.Matrix.transportPolytope a b) xstar)
    (hleast : ∀ π ∈ _root_.Matrix.transportPolytope a b,
      IsMinOn (fun π ↦ ∑ i, ∑ j, C i j * π i j) (_root_.Matrix.transportPolytope a b) π →
        ∑ i, ∑ j, xstar i j ^ 2 / (a i * b j) ≤ ∑ i, ∑ j, π i j ^ 2 / (a i * b j)) :
    (∀ ε, 0 < ε →
      (IsMinOn (fun π ↦ ∑ i, ∑ j, C i j * π i j) (_root_.Matrix.transportPolytope a b) (πs ε) ↔
        πs ε = xstar)) ∧
    ((∀ π ∈ extremePoints ℝ (_root_.Matrix.transportPolytope a b),
        IsMinOn (fun π ↦ ∑ i, ∑ j, C i j * π i j) (_root_.Matrix.transportPolytope a b) π) →
      ∀ ε, 0 < ε → πs ε = xstar) ∧
    (¬ (∀ π ∈ extremePoints ℝ (_root_.Matrix.transportPolytope a b),
        IsMinOn (fun π ↦ ∑ i, ∑ j, C i j * π i j) (_root_.Matrix.transportPolytope a b) π) →
      ∃ ηstar : ℝ, 0 < ηstar ∧ ∀ ε, 0 < ε → (πs ε = xstar ↔ (ε : ℝ) ≤ 2 / ηstar)) ∧
    ∀ ε, 0 < ε → √(∑ i, ∑ j, (πs ε i j - a i * b j) ^ 2 / (a i * b j)) ≤
      √(∑ i, ∑ j, a i * b j * C i j ^ 2) / ε := by
  sorry

section Brenier

variable {d : ℕ}

-- In this section the docstrings write `E` for `EuclideanSpace ℝ (Fin d)`.

variable {μ ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {lam Lam : ℝ}
  {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0}
  (hd : 1 ≤ d) (hlam : 0 < lam) (hlamLam : lam ≤ Lam) (hμconv : Convex ℝ μ.support)
  (hμcpt : IsCompact μ.support) (hμac : μ ≪ volume)
  (hdens : ∀ᵐ x ∂(volume : Measure (EuclideanSpace ℝ (Fin d))), x ∈ μ.support →
    lam ≤ (μ.rnDeriv volume x).toReal ∧ (μ.rnDeriv volume x).toReal ≤ Lam)
  (hνcpt : IsCompact ν.support) (hL : 0 < L)
  (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ↦ c
    (WithLp.ofLp z))
  (hcsq : ∀ z ∈ μ.support ×ˢ ν.support, c z = ‖z.1 - z.2‖ ^ 2 / 2)
  (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)

include hd hlam hlamLam hμconv hμcpt hμac hdens hνcpt hL hc hcsq

/-- 11.2 A Kantorovich pair (continuous `φ₀` on `Ω_μ`, `ψ₀` on `Ω_ν`, `φ₀ ⊕ ψ₀ ≤ c` on
`Ω_μ × Ω_ν`, `∫ φ₀ dμ + ∫ ψ₀ dν = C₀`) exists and is unique up to the gauge on the supports. `C₀`
is the real value of `transportCostBddBelow`. -/
theorem existsUnique_kantorovichPair :
    (∃ φ₀ ψ₀ : EuclideanSpace ℝ (Fin d) → ℝ, ContinuousOn φ₀ μ.support ∧ ContinuousOn ψ₀ ν.support ∧
      (∀ x ∈ μ.support, ∀ y ∈ ν.support, φ₀ x + ψ₀ y ≤ c (x, y)) ∧
      ∫ x, φ₀ x ∂μ + ∫ y, ψ₀ y ∂ν = (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal) ∧
    ∀ φ₀ ψ₀ φ₁ ψ₁ : EuclideanSpace ℝ (Fin d) → ℝ, ContinuousOn φ₀ μ.support →
      ContinuousOn ψ₀ ν.support →
      ContinuousOn φ₁ μ.support → ContinuousOn ψ₁ ν.support →
      (∀ x ∈ μ.support, ∀ y ∈ ν.support, φ₀ x + ψ₀ y ≤ c (x, y)) →
      (∀ x ∈ μ.support, ∀ y ∈ ν.support, φ₁ x + ψ₁ y ≤ c (x, y)) →
      ∫ x, φ₀ x ∂μ + ∫ y, ψ₀ y ∂ν = (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal →
      ∫ x, φ₁ x ∂μ + ∫ y, ψ₁ y ∂ν = (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal →
      ∃ a : ℝ, (∀ x ∈ μ.support, φ₁ x = φ₀ x + a) ∧ ∀ y ∈ ν.support, ψ₁ y = ψ₀ y - a := by
  sorry

/-- 11.2 Convergence of the potentials: Lipschitz potentials `(f_ε, g_ε)` with the first-order
conditions, normalized by `f_ε(x₀) = 0` at `x₀ ∈ Ω_μ`, converge uniformly on `Ω_μ` and `Ω_ν` as
`ε ↓ 0` to the Kantorovich pair with `φ₀(x₀) = 0`. -/
theorem tendstoUniformlyOn_quadratic_potentials {x₀ : EuclideanSpace ℝ (Fin d)}
    (hx₀ : x₀ ∈ μ.support)
    {f g : ℝ≥0 → EuclideanSpace ℝ (Fin d) → ℝ} (hf : ∀ ε, 0 < ε → LipschitzWith L (f ε))
    (hg : ∀ ε, 0 < ε → LipschitzWith L (g ε))
    (hfoc₁ : ∀ ε, 0 < ε → ∀ x, ∫ y, max (f ε x + g ε y - c (x, y)) 0 ∂ν = ε)
    (hfoc₂ : ∀ ε, 0 < ε → ∀ y, ∫ x, max (f ε x + g ε y - c (x, y)) 0 ∂μ = ε)
    (hnorm : ∀ ε, 0 < ε → f ε x₀ = 0) {φ₀ ψ₀ : EuclideanSpace ℝ (Fin d) → ℝ}
      (hφ₀ : ContinuousOn φ₀ μ.support)
    (hψ₀ : ContinuousOn ψ₀ ν.support)
    (hle : ∀ x ∈ μ.support, ∀ y ∈ ν.support, φ₀ x + ψ₀ y ≤ c (x, y))
    (hval : ∫ x, φ₀ x ∂μ + ∫ y, ψ₀ y ∂ν =
      (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal) (hφ₀x₀ : φ₀ x₀ = 0) :
    TendstoUniformlyOn f φ₀ (𝓝[>] 0) μ.support ∧ TendstoUniformlyOn g ψ₀ (𝓝[>] 0) ν.support := by
  sorry

/-- 11.2 Outer and inner bounds, and Hausdorff convergence: for optimal couplings `π_ε`, the
optimal plan `π₀` (`IsRegularizedOptimal` at `ε = 0`) and the contact set `Z` of a Kantorovich
pair: every open `U ⊇ Z` contains `spt π_ε` for all small `ε > 0`; every open set meeting
`spt π₀` meets `spt π_ε` for all small `ε > 0`; and if `Z = spt π₀`, the Hausdorff distance of
the supports, for the metric of `WithLp 2 (E × E)`, tends to `0`. -/
theorem support_quadratic_optimal_tendsto
    {π : ℝ≥0 → Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (hπ : ∀ ε, 0 < ε →
      IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) (π ε) μ ν (μ.prod ν) lb)
    {π₀ : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))}
    (hπ₀ : IsRegularizedOptimal quadPenalty 0 (fun z ↦ (c z : EReal)) π₀ μ ν (μ.prod ν) lb)
    {φ₀ ψ₀ : EuclideanSpace ℝ (Fin d) → ℝ} (hφ₀ : ContinuousOn φ₀ μ.support)
      (hψ₀ : ContinuousOn ψ₀ ν.support)
    (hle : ∀ x ∈ μ.support, ∀ y ∈ ν.support, φ₀ x + ψ₀ y ≤ c (x, y))
    (hval : ∫ x, φ₀ x ∂μ + ∫ y, ψ₀ y ∂ν =
      (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal) :
    let Z : Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) :=
      {z | z.1 ∈ μ.support ∧ z.2 ∈ ν.support ∧ φ₀ z.1 + ψ₀ z.2 = c z}
    (∀ U : Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)), IsOpen U → Z ⊆ U →
      ∀ᶠ ε in 𝓝[>] 0, (π ε).support ⊆ U) ∧
      (∀ U : Set (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)), IsOpen U →
        (U ∩ π₀.support).Nonempty →
        ∀ᶠ ε in 𝓝[>] 0, (U ∩ (π ε).support).Nonempty) ∧
      (Z = π₀.support → Tendsto (fun ε ↦ Metric.hausdorffDist
        (WithLp.toLp 2 '' (π ε).support : Set
          (WithLp 2 (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d))))
        (WithLp.toLp 2 '' π₀.support)) (𝓝[>] 0) (𝓝 0)) := by
  sorry

end Brenier

/-- 11.3 Self-transport, concavity (Wiesel–Xu, Lemma 2.2): for `μ = ν` with `μ ≪ volume`,
`spt μ ⊆ closedBall 0 1` and connected interior, `c` `L`-Lipschitz and symmetric with
`c(x, y) = ‖x - y‖²/2` on the closed unit ball, and a potential `f = g` satisfying the
first-order condition at every point, `x ↦ f(x) - ‖x‖²/2` is concave on the closed unit ball. -/
theorem concaveOn_selfTransport_potential {d : ℕ} (hd : 1 ≤ d)
    {μ : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ] (hμac : μ ≪ volume)
    (hμ1 : μ.support ⊆ Metric.closedBall 0 1) (hint : IsConnected (interior μ.support))
    {c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ} {L : ℝ≥0}
    (hc : LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) ×
      EuclideanSpace ℝ (Fin d)) ↦ c (WithLp.ofLp z))
    (hsymm : ∀ x y, c (x, y) = c (y, x))
    (hcsq : ∀ x ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1,
      ∀ y ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, c (x, y) = ‖x - y‖ ^ 2 / 2)
    {ε : ℝ≥0} (hε : 0 < ε) {f : EuclideanSpace ℝ (Fin d) → ℝ} (hf : LipschitzWith L f)
    (hfoc : ∀ x, ∫ y, max (f x + f y - c (x, y)) 0 ∂μ = ε) :
    ConcaveOn ℝ (Metric.closedBall 0 1) fun x ↦ f x - ‖x‖ ^ 2 / 2 := by
  sorry

/-- 11.3 Properties of `δ_ST(ε) = inf {r > 0 : r ρ(√r) > ε}`, `ρ(r) = inf_{x ∈ spt μ} μ(B_r(x))`
(Wiesel–Xu, Lemma 3.2): it is nondecreasing, `δ_ST(ε) ≥ ε`, and
`δ_ST(Cε) ≤ max(C, 1) δ_ST(ε)` for `C > 0`. -/
theorem deltaST_properties {d : ℕ} {μ : Measure (EuclideanSpace ℝ (Fin d))}
    [IsProbabilityMeasure μ] (hμ1 : μ.support ⊆ Metric.closedBall 0 1) :
    let δST : ℝ → ℝ := fun ε ↦ sInf {r : ℝ | 0 < r ∧
      ε < r * ⨅ x : μ.support, (μ (Metric.ball ↑x √r)).toReal}
    MonotoneOn δST (Ioi 0) ∧ (∀ ε, 0 < ε → ε ≤ δST ε) ∧
      ∀ ε C : ℝ, 0 < ε → 0 < C → δST (C * ε) ≤ max C 1 * δST ε := by
  sorry

/-- 11.3 Upper and lower bounds and the explicit rate (Wiesel–Xu, Theorems 3.1 and 3.4): there are
universal constants `C_ub` and `C_lb > 0` (chosen before all data, the dimension included, as the
README's "universal" reads) such that, in the setting of `concaveOn_selfTransport_potential`, the
optimal coupling `π_ε` satisfies `sup_{spt π_ε} ‖x - y‖ ≤ C_ub min(δ_ST(ε)^{1/2}, diam(spt μ))`,
some `(x, y) ∈ spt π_ε` has `‖x - y‖ ≥ √2 C_lb min(δ_ST(ε)^{1/2}, diam(spt μ))`, and, for a
ball constant `δ_μ` and `ε < δ_μ`, `δ_ST(ε) ≤ (ε/δ_μ)^{2/(d+2)}` and
`sup_{spt π_ε} ‖x - y‖ ≤ C_ub (ε/δ_μ)^{1/(d+2)}`. -/
theorem selfTransport_support_bounds :
    ∃ Cub Clb : ℝ, 0 < Clb ∧ ∀ (d : ℕ), 1 ≤ d →
    ∀ (μ : Measure (EuclideanSpace ℝ (Fin d))) [IsProbabilityMeasure μ], μ ≪ volume →
    μ.support ⊆ Metric.closedBall 0 1 → IsConnected (interior μ.support) →
    ∀ (c : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ) (L : ℝ≥0),
    (LipschitzWith L fun z : WithLp 2 (EuclideanSpace ℝ (Fin d) ×
      EuclideanSpace ℝ (Fin d)) ↦ c (WithLp.ofLp z)) →
    (∀ x y, c (x, y) = c (y, x)) →
    (∀ x ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1,
      ∀ y ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1, c (x, y) = ‖x - y‖ ^ 2 / 2) →
    ∀ (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ μ) (ε : ℝ≥0), 0 < ε →
    ∀ π : Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)),
    IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) π μ μ (μ.prod μ) lb →
    let δST : ℝ := sInf {r : ℝ | 0 < r ∧
      (ε : ℝ) < r * ⨅ x : μ.support, (μ (Metric.ball ↑x √r)).toReal}
    (⨆ z ∈ π.support, ‖z.1 - z.2‖) ≤ Cub * min (√δST) (Metric.diam μ.support) ∧
      (∃ z ∈ π.support, √2 * Clb * min (√δST) (Metric.diam μ.support) ≤ ‖z.1 - z.2‖) ∧
      ∀ δμ : ℝ, 0 < δμ → δμ ≤ 1 →
        (∀ x ∈ μ.support, ∀ r : ℝ, 0 < r → δμ * min (r ^ d) 1 ≤ (μ (Metric.ball x r)).toReal) →
        (ε : ℝ) < δμ →
        δST ≤ (ε / δμ) ^ (2 / ((d : ℝ) + 2)) ∧
          (⨆ z ∈ π.support, ‖z.1 - z.2‖) ≤ Cub * (ε / δμ) ^ (1 / ((d : ℝ) + 2)) := by
  sorry

end Layer11

/-! ## Layer 12: sample complexity -/

section Layer12

universe u

variable {X Y : Type u} [MeasurableSpace X] [MeasurableSpace Y]

/-- 12.1 The empirical regularized cost of samples `xs`, `ys` of size `n`, the README's body
verbatim: the finite program of §3.1 on `Fin n × Fin n` with the cost matrix `c (xs i, ys j)` and
uniform weights `1/n`. -/
def empiricalRegularizedCost (h : ℝ → ℝ) (ε : ℝ≥0) (c : X × Y → ℝ) {n : ℕ} (xs : Fin n → X)
    (ys : Fin n → Y) : ℝ :=
  Matrix.regularizedValue h ε (fun i j ↦ c (xs i, ys j)) (fun _ ↦ 1 / n) (fun _ ↦ 1 / n)

variable {h : ℝ → ℝ}
variable (hconv : ConvexOn ℝ (Ici 0) h) (hcont : ContinuousOn h (Ici 0)) (h1 : h 1 = 0)
  (hsl : Tendsto (fun t ↦ h t / t) atTop atTop)
  (hsc : StrictConvexOn ℝ (Ici 0) h) (hdiff : ∀ t, 0 < t → DifferentiableAt ℝ h t)

include hconv hcont h1 hsl hsc hdiff in
/-- 12.1 Bridge: for every sample, repeated points included, the empirical cost is the
regularized cost of the empirical measures `empiricalMeasureOfFintype xs`,
`empiricalMeasureOfFintype ys`, with the product reference and any lower bound. -/
theorem empiricalRegularizedCost_eq_toReal {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {n : ℕ} [NeZero n] (xs : Fin n → X)
    (ys : Fin n → Y)
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal))
      (Probability.empiricalMeasureOfFintype xs : Measure X)
      (Probability.empiricalMeasureOfFintype ys : Measure Y)) :
    empiricalRegularizedCost h ε c xs ys =
      (regularizedTransportCost h ε (fun z ↦ (c z : EReal))
        (Probability.empiricalMeasureOfFintype xs : Measure X)
        (Probability.empiricalMeasureOfFintype ys : Measure Y)
        ((Probability.empiricalMeasureOfFintype xs : Measure X).prod
          (Probability.empiricalMeasureOfFintype ys : Measure Y)) lb).toReal := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.1 The empirical cost is measurable in the sample and lies in `[-M, M]`. -/
theorem measurable_empiricalRegularizedCost {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {n : ℕ} [NeZero n] :
    Measurable (fun p : (Fin n → X) × (Fin n → Y) ↦ empiricalRegularizedCost h ε c p.1 p.2) ∧
      ∀ (xs : Fin n → X) (ys : Fin n → Y), |empiricalRegularizedCost h ε c xs ys| ≤ M := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.3 The variance of the empirical cost under the law of the sample,
`(Measure.pi fun _ ↦ μ).prod (Measure.pi fun _ ↦ ν)`, is at most `4M²/n`. -/
theorem variance_empiricalRegularizedCost_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {n : ℕ} [NeZero n] :
    ProbabilityTheory.variance
        (fun p : (Fin n → X) × (Fin n → Y) ↦ empiricalRegularizedCost h ε c p.1 p.2)
        ((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      4 * M ^ 2 / n := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.5 `Ĉ - E Ĉ` is sub-Gaussian with variance proxy `2M²/n` under the law of the sample,
`(Measure.pi fun _ ↦ μ).prod (Measure.pi fun _ ↦ ν)`: the proxy `∑ i, (c i).toNNReal ^ 2 / 4` of
`TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences` with `c i = 2M/n` on the `2n`
coordinates. -/
theorem hasSubgaussianMGF_empiricalRegularizedCost {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {n : ℕ} [NeZero n] :
    ProbabilityTheory.HasSubgaussianMGF
      (fun p : (Fin n → X) × (Fin n → Y) ↦
        empiricalRegularizedCost h ε c p.1 p.2 -
          ∫ p', empiricalRegularizedCost h ε c p'.1 p'.2
            ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)))
      (Real.toNNReal (2 * M ^ 2 / n))
      ((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) := by
  sorry


include hconv hcont h1 hsl hsc hdiff in
/-- 12.2 The bias (González-Sanz–Nutz–Stromme, Proposition 3.1): with population potentials
`(φ, ψ)` (bounded measurable maximizers of the dual value, normalized as in §2.2 by
`|φ - ε h'(1)/2| ≤ 2M`, `|ψ - ε h'(1)/2| ≤ 2M`) and the optimal density
`ρ = (h*)'((φ ⊕ ψ - c)/ε)`, `0 ≤ E Ĉ - C_ε ≤ 8M (Var_{μ⊗ν}(ρ)/n)^{1/2}`. `E` is the integral
against `(Measure.pi fun _ ↦ μ).prod (Measure.pi fun _ ↦ ν)`, as the README writes it here, and
`C_ε` is the real value `toReal` of the regularized cost. -/
theorem integral_empiricalRegularizedCost_sub_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n]
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ)
    (hφM : ∀ x, |φ x - ε * deriv h 1 / 2| ≤ 2 * M) (hψM : ∀ y, |ψ y - ε * deriv h 1 / 2| ≤ 2 * M) :
    0 ≤ (∫ p, empiricalRegularizedCost h ε c p.1 p.2
          ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν))) -
        (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal ∧
      (∫ p, empiricalRegularizedCost h ε c p.1 p.2
          ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν))) -
        (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal ≤
      8 * M * √(ProbabilityTheory.variance
        (fun z : X × Y ↦ penaltyConjDeriv h ((φ z.1 + ψ z.2 - c z) / ε)) (μ.prod ν) / n) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.4 The mean square error (González-Sanz–Nutz–Stromme, Corollary 3.2, with the constants of
§2.2): `E (Ĉ - C_ε)² ≤ (64 M² Var_{μ⊗ν}(ρ) + 4M²)/n`, in the setting of
`integral_empiricalRegularizedCost_sub_le`. -/
theorem integral_sq_empiricalRegularizedCost_sub_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n]
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ)
    (hφM : ∀ x, |φ x - ε * deriv h 1 / 2| ≤ 2 * M) (hψM : ∀ y, |ψ y - ε * deriv h 1 / 2| ≤ 2 * M) :
    ∫ p, (empiricalRegularizedCost h ε c p.1 p.2 -
          (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal) ^ 2
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (64 * M ^ 2 * ProbabilityTheory.variance
          (fun z : X × Y ↦ penaltyConjDeriv h ((φ z.1 + ψ z.2 - c z) / ε)) (μ.prod ν) +
        4 * M ^ 2) / n := by
  sorry

/-- 12.4 For `quadPenalty`, with potentials normalized as in §2.2, the optimal density
`ρ = (1 + (φ ⊕ ψ - c)/ε)₊` has `Var(ρ) ≤ 5M/ε`; hence
`E (Ĉ - C_ε)² ≤ (320 M³/ε + 4M²)/n`. -/
theorem variance_quadPenalty_density_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n]
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue quadPenalty ε c μ ν φ' ψ' ≤ regularizedDualValue quadPenalty ε c μ ν φ ψ)
    (hφM : ∀ x, |φ x - ε * deriv quadPenalty 1 / 2| ≤ 2 * M)
    (hψM : ∀ y, |ψ y - ε * deriv quadPenalty 1 / 2| ≤ 2 * M) :
    ProbabilityTheory.variance
        (fun z : X × Y ↦ penaltyConjDeriv quadPenalty ((φ z.1 + ψ z.2 - c z) / ε)) (μ.prod ν) ≤
      5 * M / ε ∧
    ∫ p, (empiricalRegularizedCost quadPenalty ε c p.1 p.2 -
          (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν)
            lb).toReal) ^ 2
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (320 * M ^ 3 / ε + 4 * M ^ 2) / n := by
  sorry

/-- 12.6 For `quadPenalty` and the optimal coupling `π_ε` with density `ρ_ε` against `μ ⊗ ν`:
`Var(ρ_ε) = 2 densityPenalty quadPenalty π_ε (μ ⊗ ν) ≤ 2 (C_ε - C₀)/ε`, with `C₀` the real value
of `transportCostBddBelow`. -/
theorem variance_rnDeriv_quadPenalty_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {π : Measure (X × Y)}
    (hπ : IsRegularizedOptimal quadPenalty ε (fun z ↦ (c z : EReal)) π μ ν (μ.prod ν) lb) :
    ProbabilityTheory.variance (fun z ↦ (π.rnDeriv (μ.prod ν) z).toReal) (μ.prod ν) =
        2 * (densityPenalty quadPenalty π (μ.prod ν)).toReal ∧
      ProbabilityTheory.variance (fun z ↦ (π.rnDeriv (μ.prod ν) z).toReal) (μ.prod ν) ≤
        2 * ((regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν)
            lb).toReal - (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal) / ε := by
  sorry

/-- 12.6 The mean square error and the error against `C₀` for `quadPenalty`:
`E (Ĉ_ε - C_ε)² ≤ (128 M² (C_ε - C₀)/ε + 4M²)/n` and
`E |Ĉ_ε - C₀| ≤ (C_ε - C₀) + ((128 M² (C_ε - C₀)/ε + 4M²)/n)^{1/2}`. -/
theorem integral_abs_empiricalRegularizedCost_quadPenalty_sub_le {ε : ℝ≥0} (hε : 0 < ε)
    {c : X × Y → ℝ} (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X}
    {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n] :
    let Cε := (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν)
      lb).toReal
    let C₀ := (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal
    (∫ p, (empiricalRegularizedCost quadPenalty ε c p.1 p.2 - Cε) ^ 2
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (128 * M ^ 2 * (Cε - C₀) / ε + 4 * M ^ 2) / n) ∧
    ∫ p, |empiricalRegularizedCost quadPenalty ε c p.1 p.2 - C₀|
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (Cε - C₀) + √((128 * M ^ 2 * (Cε - C₀) / ε + 4 * M ^ 2) / n) := by
  sorry

/-- 12.6 Tuning: if `C_ε - C₀ ≤ K ε^θ` for `0 < ε ≤ ε₀`, with `K > 0` and `0 < θ ≤ 1`, then for
`n ≥ ε₀^{-(1+θ)}` and `ε_n = n^{-1/(1+θ)}`,
`E |Ĉ_{ε_n} - C₀| ≤ (K + 8√2 M √K) n^{-θ/(1+θ)} + 2M n^{-1/2}`. `ε_n` enters the regularized
cost through `Real.toNNReal`. -/
theorem integral_abs_empiricalRegularizedCost_tuned_le {c : X × Y → ℝ} (hc : Measurable c)
    {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {K θ ε₀ : ℝ} (hK : 0 < K) (hθ : 0 < θ) (hθ1 : θ ≤ 1) (hε₀ : 0 < ε₀)
    (hrate : ∀ ε : ℝ≥0, 0 < ε → (ε : ℝ) ≤ ε₀ →
      (regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal -
          (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal ≤ K * (ε : ℝ) ^ θ)
    {n : ℕ} [NeZero n] (hn : ε₀ ^ (-(1 + θ)) ≤ n) :
    ∫ p, |empiricalRegularizedCost quadPenalty (Real.toNNReal ((n : ℝ) ^ (-(1 / (1 + θ))))) c
          p.1 p.2 - (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal|
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (K + 8 * √2 * M * √K) * (n : ℝ) ^ (-(θ / (1 + θ))) + 2 * M * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
  sorry


include hconv hcont h1 hsl hsc hdiff in
/-- 12.5 Tail bounds by McDiarmid's inequality: under the law `P` of the sample, for `t ≥ 0`,
`P(Ĉ - E Ĉ ≥ t)` and `P(E Ĉ - Ĉ ≥ t)` are at most `exp(-n t²/(4M²))` and
`P(|Ĉ - E Ĉ| ≥ t) ≤ 2 exp(-n t²/(4M²))`. -/
theorem measureReal_empiricalRegularizedCost_tail_le {ε : ℝ≥0} (hε : 0 < ε) {c : X × Y → ℝ}
    (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X} {ν : Measure Y}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {n : ℕ} [NeZero n] {t : ℝ} (ht : 0 ≤ t) :
    let P : Measure ((Fin n → X) × (Fin n → Y)) :=
      (Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)
    let Ĉ : (Fin n → X) × (Fin n → Y) → ℝ := fun ω ↦ empiricalRegularizedCost h ε c ω.1 ω.2
    P.real {ω | t ≤ Ĉ ω - ∫ ω', Ĉ ω' ∂P} ≤ Real.exp (-(n * t ^ 2 / (4 * M ^ 2))) ∧
      P.real {ω | t ≤ (∫ ω', Ĉ ω' ∂P) - Ĉ ω} ≤ Real.exp (-(n * t ^ 2 / (4 * M ^ 2))) ∧
      P.real {ω | t ≤ |Ĉ ω - ∫ ω', Ĉ ω' ∂P|} ≤ 2 * Real.exp (-(n * t ^ 2 / (4 * M ^ 2))) := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.5 With the bias of §12.2, in its setting (population potentials normalized as in §2.2,
`ρ = (h*)'((φ ⊕ ψ - c)/ε)`): `P(Ĉ ≤ C_ε - t) ≤ exp(-n t²/(4M²))`,
`P(Ĉ ≥ C_ε + 8M (Var(ρ)/n)^{1/2} + t) ≤ exp(-n t²/(4M²))` for `t ≥ 0`, and for `0 < δ < 1`, with
probability at least `1 - δ`,
`-2M (log(2/δ)/n)^{1/2} ≤ Ĉ - C_ε ≤ 8M (Var(ρ)/n)^{1/2} + 2M (log(2/δ)/n)^{1/2}`. -/
theorem measureReal_empiricalRegularizedCost_deviation_le {ε : ℝ≥0} (hε : 0 < ε)
    {c : X × Y → ℝ} (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X}
    {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n]
    {φ : X → ℝ} {ψ : Y → ℝ} (hφ : IsBoundedMeasurable φ) (hψ : IsBoundedMeasurable ψ)
    (hmax : ∀ φ' ψ', IsBoundedMeasurable φ' → IsBoundedMeasurable ψ' →
      regularizedDualValue h ε c μ ν φ' ψ' ≤ regularizedDualValue h ε c μ ν φ ψ)
    (hφM : ∀ x, |φ x - ε * deriv h 1 / 2| ≤ 2 * M) (hψM : ∀ y, |ψ y - ε * deriv h 1 / 2| ≤ 2 * M) :
    let P : Measure ((Fin n → X) × (Fin n → Y)) :=
      (Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)
    let Ĉ : (Fin n → X) × (Fin n → Y) → ℝ := fun ω ↦ empiricalRegularizedCost h ε c ω.1 ω.2
    let Cε : ℝ := (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal
    let B : ℝ := 8 * M * √(ProbabilityTheory.variance
      (fun z : X × Y ↦ penaltyConjDeriv h ((φ z.1 + ψ z.2 - c z) / ε)) (μ.prod ν) / n)
    (∀ t : ℝ, 0 ≤ t → P.real {ω | Ĉ ω ≤ Cε - t} ≤ Real.exp (-(n * t ^ 2 / (4 * M ^ 2)))) ∧
      (∀ t : ℝ, 0 ≤ t → P.real {ω | Cε + B + t ≤ Ĉ ω} ≤ Real.exp (-(n * t ^ 2 / (4 * M ^ 2)))) ∧
      ∀ δ : ℝ, 0 < δ → δ < 1 →
        1 - δ ≤ P.real {ω | -(2 * M * √(Real.log (2 / δ) / n)) ≤ Ĉ ω - Cε ∧
          Ĉ ω - Cε ≤ B + 2 * M * √(Real.log (2 / δ) / n)} := by
  sorry

/-- 12.4 For `klFun`, with potentials normalized as in §2.2, `ρ ≤ exp(5M/ε)` and
`E (Ĉ - C_ε)² ≤ (64 M² (exp(5M/ε) - 1) + 4M²)/n`. -/
theorem integral_sq_empiricalRegularizedCost_klFun_sub_le {ε : ℝ≥0} (hε : 0 < ε)
    {c : X × Y → ℝ} (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {μ : Measure X}
    {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {n : ℕ} [NeZero n] :
    ∫ p, (empiricalRegularizedCost klFun ε c p.1 p.2 -
          (regularizedTransportCost klFun ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal) ^ 2
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (64 * M ^ 2 * (Real.exp (5 * M / ε) - 1) + 4 * M ^ 2) / n := by
  sorry

include hconv hcont h1 hsl hsc hdiff in
/-- 12.4 Semi-discrete marginals: if `μ = ∑_{k ≤ N} p_k δ_{x_k}` with `p_k > 0`, then
`E (Ĉ - C_ε)² ≤ (64 M² (N - 1) + 4M²)/n` for every regular `h` and `ε > 0`. -/
theorem integral_sq_empiricalRegularizedCost_semiDiscrete_le {ε : ℝ≥0} (hε : 0 < ε)
    {c : X × Y → ℝ} (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M) {N : ℕ} {xk : Fin N → X}
    {pk : Fin N → ℝ} (hpk : ∀ k, 0 < pk k) {μ : Measure X} [IsProbabilityMeasure μ]
    (hμ : μ = ∑ k, ENNReal.ofReal (pk k) • Measure.dirac (xk k)) {ν : Measure Y}
    [IsProbabilityMeasure ν] (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν)
    {n : ℕ} [NeZero n] :
    ∫ p, (empiricalRegularizedCost h ε c p.1 p.2 -
          (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal) ^ 2
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      (64 * M ^ 2 * (N - 1) + 4 * M ^ 2) / n := by
  sorry


/-- 12.6 Instance, costs Lipschitz in one variable: under the hypotheses of §5.6 with its covering
condition, `θ = 1/(d+1)`, `K = L + A/2` and `ε₀ = δ₀^{d+1}`; for `n ≥ ε₀^{-(1+θ)}` and
`ε_n = n^{-(d+1)/(d+2)}`, `E |Ĉ_{ε_n} - C₀| ≤ (K + 8√2 M √K) n^{-1/(d+2)} + 2M n^{-1/2}`. -/
theorem integral_abs_empiricalRegularizedCost_lipschitz_le [MetricSpace Y] [PolishSpace Y]
    [BorelSpace Y] {c : X × Y → ℝ} (hc : Measurable c) {M : ℝ} (hcM : ∀ z, |c z| ≤ M)
    {μ : Measure X} {ν : Measure Y} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (lb : IntegrableSplitLowerBound (fun z ↦ (c z : EReal)) μ ν) {L : ℝ}
    (hL : ∀ x y y', |c (x, y) - c (x, y')| ≤ L * dist y y') {A d δ₀ : ℝ} (hA : 0 < A)
    (hd : 0 < d) (hδ₀ : 0 < δ₀)
    (hcover : ∀ δ : ℝ, 0 < δ → δ ≤ δ₀ → ∃ (N : ℕ) (q : Y → Fin N), Measurable q ∧
      (∀ j, ν (q ⁻¹' {j}) ≠ 0 → Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ) ∧
      ((Finset.univ.filter fun j ↦ ν (q ⁻¹' {j}) ≠ 0).card : ℝ) ≤ A * δ ^ (-d))
    {n : ℕ} [NeZero n] (hn : (δ₀ ^ (d + 1)) ^ (-(1 + 1 / (d + 1))) ≤ n) :
    ∫ p, |empiricalRegularizedCost quadPenalty
          (Real.toNNReal ((n : ℝ) ^ (-((d + 1) / (d + 2))))) c p.1 p.2 -
          (transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal|
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      ((L + A / 2) + 8 * √2 * M * √(L + A / 2)) * (n : ℝ) ^ (-(1 / (d + 2))) +
        2 * M * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
  sorry

/-- 12.6 Instance, the quadratic cost: for `μ`, `ν` carried by `Metric.closedBall 0 R` in
`EuclideanSpace ℝ (Fin d)` and `c(x, y) = min(‖x - y‖²/2, 2R²)`, so `M = 2R²`, `θ = 2/(d+2)`,
`K = 4dR² + 2^{d-1}` and `ε₀ = 1`: for `ε_n = n^{-(d+2)/(d+4)}`,
`E |Ĉ_{ε_n} - C₀| ≤ (K + 8√2 M √K) n^{-2/(d+4)} + 2M n^{-1/2}`. -/
theorem integral_abs_empiricalRegularizedCost_sq_le {d : ℕ} (hd : 1 ≤ d) {R : ℝ} (hR : 0 < R)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : μ (Metric.closedBall 0 R)ᶜ = 0) (hν : ν (Metric.closedBall 0 R)ᶜ = 0)
    (lb : IntegrableSplitLowerBound
      (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
        ((min (‖z.1 - z.2‖ ^ 2 / 2) (2 * R ^ 2) : ℝ) : EReal)) μ ν)
    {n : ℕ} [NeZero n] :
    ∫ p, |empiricalRegularizedCost quadPenalty
          (Real.toNNReal ((n : ℝ) ^ (-(((d : ℝ) + 2) / ((d : ℝ) + 4)))))
          (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
            min (‖z.1 - z.2‖ ^ 2 / 2) (2 * R ^ 2)) p.1 p.2 -
          (transportCostBddBelow (fun z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) ↦
            ((min (‖z.1 - z.2‖ ^ 2 / 2) (2 * R ^ 2) : ℝ) : EReal)) μ ν lb).toReal|
        ∂((Measure.pi fun _ : Fin n ↦ μ).prod (Measure.pi fun _ : Fin n ↦ ν)) ≤
      ((4 * d * R ^ 2 + 2 ^ (d - 1)) + 8 * √2 * (2 * R ^ 2) * √(4 * d * R ^ 2 + 2 ^ (d - 1))) *
          (n : ℝ) ^ (-(2 / ((d : ℝ) + 4))) +
        2 * (2 * R ^ 2) * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
  sorry

end Layer12


end TauCetiRoadmap.RegularizedOptimalTransport
