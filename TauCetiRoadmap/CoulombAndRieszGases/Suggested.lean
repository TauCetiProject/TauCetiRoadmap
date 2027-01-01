module

public import Mathlib
public import TauCeti.Topology.Semicontinuity.GammaConvergence
public import TauCeti.Probability.LargeDeviations.Basic
public import TauCeti.Probability.Distributions.BetaGas.Basic
public import TauCeti.Probability.Distributions.Arcsine.Basic
public import TauCeti.Probability.Concentration.Poincare.LogSobolev

/-!
# Coulomb and Riesz gases: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, some of the
headlines of the README that carry a Lean name, together with the definitions their statements need.
The README's other targets are given there in prose with their locators or proof routes and are not
stated here. Most are left out by choice, being statable with the definitions of this file and the
pinned libraries: local integrability and regularity of potentials, the Coulomb kernel and the
Laplacian identities (against test functions), spatial means (§1.1); coercivity, the effective
potential, the support bound, the convexity identity, the general form of the passage from
quasi-everywhere to everywhere (at points of upper semicontinuity), the isometry invariance of
energies and the explicit equilibria other than the Checks stated here (§1.2); integrability of the
thermal equilibrium measure (§1.3); the electric energy (§1.4); radial measures, the potentials,
energies and equilibria of spheres, the potentials of uniform balls and their energies for `d ≤ 2`,
Newton's theorem, the polyharmonic case `s = d − 2n`, and radial Coulomb equilibria with a field
that is infinite beyond a radius (§1.5); quadratic growth (§1.6); the tails, boundary layer,
gradient and entropy bounds, the case `d = 2` and the expansion of the thermal approximation (§1.7);
equicoercivity (§2.1); the law of large numbers, the propagation of chaos and the bridge to the
Ginibre ensemble, whose proof uses RandomMatrices §5.4's eigenvalue density (§2.2); the exact laws
for general homogeneous `V` and `W` and the Gaussian factorization of the centre of mass, stated
here for the gas and through the Gaussian factor (§2.3); and the density of the ordered gas, the
optimality for quadratic confinement and the concentration inequalities (§2.4). The others lack a
carrier at the pinned revisions: superharmonicity and the maximum principle off the support (§1.1)
need CapacityAndFinePotentialTheory's `IsSuperharmonicOn`; the fractional Laplacian of the kernel
(§1.4) and the fractional obstacle problem (§1.6) need a fractional Laplacian `(−Δ)^σ` acting on
Schwartz functions, which Mathlib's `fourierMultiplierCLM` does not give since `|2πξ|^{2σ}` is not
smooth at `0`; and the whole-space obstacle problem (§1.6) needs the local Sobolev space `H¹_loc`.

The conventions of the README are used throughout, on a finite-dimensional real inner product space
`E` of dimension `d = finrank ℝ E` with an additive Haar measure `volume` (Lebesgue measure up to a
constant), except for the extension identity and the Fourier form, whose constants depend on the
normalization of Lebesgue measure and which are stated on `EuclideanSpace ℝ (Fin d)`. The
normalization otherwise enters only through densities: those of
`IsThermalEquilibrium.euler_lagrange` (through `f` and `c`), harmlessly, and those of the Checks,
stated on `ℝ` and `ℂ` with their standard measures or normalized by the volume of a ball. The kernel
takes values in `EReal`, with `g(0) = ⊤` for `s ≥ 0`. In Layer 1 the field `V : E → EReal` may take
the value `⊤`; from the thermal section on, potentials are real-valued, as in [S, Theorem 3.3], and
enter Layer 1 through `field`. Energies of probability measures are infima over levels `a` of the
integrals of the kernel truncated below at `a`. Configurations of the gas have `N + 1` points, so
that the empirical measure is a probability measure for every `N`. The definitions carry no `sorry`.
The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Set Topology Module
open scoped ENNReal NNReal ContDiff

namespace TauCetiRoadmap.CoulombAndRieszGases

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasureSpace E] [BorelSpace E] [(volume : Measure E).IsAddHaarMeasure]

/-! ## Layer 1: the macroscopic problems -/

/-- The exponents of Layer 1: `−2 < s < d`. -/
def IsRieszExponent (d : ℕ) (s : ℝ) : Prop :=
  1 ≤ d ∧ -2 < s ∧ s < d

/-- The exponents of the thermal problem and of the leading order: `−1 ≤ s < d`, where `κ_s = 1`. -/
def IsLeadingExponent (d : ℕ) (s : ℝ) : Prop :=
  1 ≤ d ∧ -1 ≤ s ∧ s < d

/-- The Coulomb case `s = d − 2`, `d ≥ 1`. -/
def IsCoulombExponent (d : ℕ) (s : ℝ) : Prop :=
  1 ≤ d ∧ s = (d : ℝ) - 2

open Classical in
/-- The interaction kernel `g(x) = |x|^{−s}/s` for `s ≠ 0` and `g(x) = −log|x|` for `s = 0`, with
`g(0) = ⊤` when `s ≥ 0`. -/
def gasKernel (s : ℝ) (x : E) : EReal :=
  if 0 ≤ s ∧ x = 0 then ⊤
  else if s = 0 then ((-Real.log ‖x‖ : ℝ) : EReal)
  else ((‖x‖ ^ (-s) / s : ℝ) : EReal)

/-- The negative part `g₋ = min(g, 0)`, real-valued. -/
def gasKernelNeg (s : ℝ) (x : E) : ℝ :=
  min (gasKernel s x).toReal 0

/-- The constant `κ_s` of hypothesis (A2): `1` for `s ≥ −1`, `2^{−s−1}` for `s < −1`. -/
def kappa (s : ℝ) : ℝ :=
  max 1 ((2 : ℝ) ^ (-s - 1))

/-- A real-valued potential viewed as a field. -/
abbrev field (V : E → ℝ) : E → EReal :=
  fun x => (V x : EReal)

/-- The integral of a kernel against a finite measure, as the infimum over levels `a` of the
integrals `∫ max(K, a) dμ = ∫ (K − a)₊ dμ + a μ(X)` of the kernel truncated below at `a`; the offset
is weighted by the total mass, so that the zero measure gives `0` and `c • μ` gives `c` times the
integral. -/
def truncatedIntegral {X : Type*} [MeasurableSpace X] (K : X → EReal) (μ : Measure X) : EReal :=
  ⨅ a : ℝ, ((∫⁻ p, (K p - a).toENNReal ∂μ : ℝ≥0∞) : EReal) + ((a * (μ Set.univ).toReal : ℝ) : EReal)

/-- The potential `h^μ = g ∗ μ`. -/
def gasPotential (s : ℝ) (μ : Measure E) (x : E) : EReal :=
  truncatedIntegral (fun y => gasKernel s (x - y)) μ

/-- The interaction `∬ g(x − y) dμ(x) dμ(y)`. -/
def gasInteraction (s : ℝ) (μ : Measure E) : EReal :=
  truncatedIntegral (fun p : E × E => gasKernel s (p.1 - p.2)) (μ.prod μ)

/-- The mutual interaction `∬ g(x − y) dμ(x) dν(y)` of two finite measures. -/
def gasMutualInteraction (s : ℝ) (μ ν : Measure E) : EReal :=
  truncatedIntegral (fun p : E × E => gasKernel s (p.1 - p.2)) (μ.prod ν)

/-- `∬ g d(μ − ν)^{⊗2} = ∬ g dμ dμ + ∬ g dν dν − 2∬ g dμ dν`, meaningful when the three terms are
finite. -/
def gasInteractionDiff (s : ℝ) (μ ν : Measure E) : EReal :=
  gasInteraction s μ + gasInteraction s ν - 2 * gasMutualInteraction s μ ν

/-- The uniform probability measure on the ball `B(0, R)`. -/
def uniformBall (R : ℝ) : Measure E :=
  (volume (Metric.ball (0 : E) R))⁻¹ • volume.restrict (Metric.ball (0 : E) R)

/-- The area `|S^{d−1}| = d|B(0, 1)|` of the unit sphere, for the measure `volume`. -/
def sphereArea : ℝ :=
  finrank ℝ E * (volume (Metric.ball (0 : E) 1)).toReal

/-- The class `P_s`: probability measures with `∫_{|x|>1} |g| dμ < ∞` (no condition for `s > 0`). -/
def HasGasMoment (s : ℝ) (μ : Measure E) : Prop :=
  IsProbabilityMeasure μ ∧
    (0 < s ∨ Integrable (fun x => if s = 0 then Real.log (1 + ‖x‖) else ‖x‖ ^ (-s)) μ)

/-- The energy `E(μ) = ½∬ g(x − y) dμ dμ + ∫ V dμ`, as the integral of the symmetrized kernel
`½g(x − y) + ½V(x) + ½V(y)`. -/
def gasEnergy (s : ℝ) (V : E → EReal) (μ : Measure E) : EReal :=
  truncatedIntegral
    (fun p : E × E => (2⁻¹ : ℝ) * (gasKernel s (p.1 - p.2) + V p.1 + V p.2)) (μ.prod μ)

/-- `∫ V dμ` in `EReal`, as the difference of the integrals of the positive and negative parts. -/
def potentialIntegral (V : E → EReal) (μ : Measure E) : EReal :=
  ((∫⁻ x, (V x).toENNReal ∂μ : ℝ≥0∞) : EReal) - ((∫⁻ x, (-V x).toENNReal ∂μ : ℝ≥0∞) : EReal)

/-- Hypotheses (A1)–(A2): `V` lower semicontinuous and bounded below, and `κ_s g + V → +∞` at
infinity. -/
structure IsGasConfining (s : ℝ) (V : E → EReal) : Prop where
  lowerSemicontinuous : LowerSemicontinuous V
  bddBelow : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x
  tendsto_top : Tendsto (fun x => (kappa s : EReal) * gasKernel s x + V x) (cocompact E) (𝓝 ⊤)

/-- Hypotheses (A1)–(A3): (A1)–(A2), and `V` finite on a set carrying a probability measure of
finite energy. -/
structure IsGasAdmissible (s : ℝ) (V : E → EReal) : Prop extends IsGasConfining s V where
  exists_finite : ∃ ν : Measure E, HasGasMoment s ν ∧ gasEnergy s V ν < ⊤

/-- `μ` is the equilibrium measure: a measure of the class `P_s` minimizing `E` over it. -/
structure IsGasEquilibrium (s : ℝ) (V : E → EReal) (μ : Measure E) : Prop where
  hasGasMoment : HasGasMoment s μ
  le : ∀ ν : Measure E, HasGasMoment s ν → gasEnergy s V μ ≤ gasEnergy s V ν

/-- A set is polar for the kernel `g` if every probability measure carried by a compact subset of
it has infinite interaction. For `s < 0` only the empty set is polar. -/
def IsGasPolar (s : ℝ) (A : Set E) : Prop :=
  ∀ K ⊆ A, IsCompact K → ∀ ν : Measure E, IsProbabilityMeasure ν → ν Kᶜ = 0 →
    gasInteraction s ν = ⊤

/-- The Frostman constant `c = 2E(μ) − ∫ V dμ`. -/
def gasFrostmanConstant (s : ℝ) (V : E → EReal) (μ : Measure E) : EReal :=
  2 * gasEnergy s V μ - potentialIntegral V μ

/-- The effective potential `ζ = h^{μ} + V − c`. -/
def gasEffectivePotential (s : ℝ) (V : E → EReal) (μ : Measure E) (x : E) : EReal :=
  gasPotential s μ x + V x - gasFrostmanConstant s V μ

section Kernel

/-- **Lower bound for `s < 0`** ([S, (2.1.1)]): `g(x − y) ≥ κ_s(g(x) + g(y))`. -/
theorem kappa_mul_gasKernel_add_le_gasKernel_sub {s : ℝ} (hs : -2 < s) (hs0 : s < 0) (x y : E) :
    (kappa s : EReal) * (gasKernel s x + gasKernel s y) ≤ gasKernel s (x - y) := by
  sorry

/-- **Lower bound for `s = 0`** ([S, (2.1.1)]): `g(x − y) ≥ min(g(x), g(y)) − log 2`. -/
theorem min_gasKernel_sub_log_two_le (x y : E) :
    min (gasKernel 0 x) (gasKernel 0 y) - (Real.log 2 : ℝ) ≤ gasKernel 0 (x - y) := by
  sorry

/-- **Conditional strict positive definiteness for `−2 < s < 0`** ([BHS, Theorem 4.4.8]): for
probability measures `μ, ν` with finite moments of order `−s`, `∬ g d(μ − ν)^{⊗2} ≥ 0`. -/
theorem integral_gasKernel_sub_nonneg {s : ℝ} (hs : -2 < s) (hs0 : s < 0) (μ ν : Measure E)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : Integrable (fun x => ‖x‖ ^ (-s)) μ) (hν : Integrable (fun x => ‖x‖ ^ (-s)) ν) :
    0 ≤ (∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂μ ∂μ) + (∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂ν ∂ν)
      - 2 * ∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂ν ∂μ := by
  sorry

/-- Equality holds only for `μ = ν`. -/
theorem integral_gasKernel_sub_eq_zero_iff {s : ℝ} (hs : -2 < s) (hs0 : s < 0)
    (μ ν : Measure E) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμ : Integrable (fun x => ‖x‖ ^ (-s)) μ) (hν : Integrable (fun x => ‖x‖ ^ (-s)) ν) :
    (∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂μ ∂μ) + (∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂ν ∂ν)
      - 2 * ∫ x, ∫ y, ‖x - y‖ ^ (-s) / s ∂ν ∂μ = 0 ↔ μ = ν := by
  sorry

/-- **The one-dimensional Coulomb kernel**: for `s = −1`,
`∬ −|x − y| d(μ − ν)^{⊗2} = 2∫ (F_μ − F_ν)²`. -/
theorem integral_neg_abs_sub_eq_integral_cdf_sub_sq (μ ν : Measure ℝ) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (hμ : Integrable (fun x => |x|) μ) (hν : Integrable (fun x => |x|) ν) :
    (∫ x, ∫ y, -|x - y| ∂μ ∂μ) + (∫ x, ∫ y, -|x - y| ∂ν ∂ν) - 2 * ∫ x, ∫ y, -|x - y| ∂ν ∂μ
      = 2 * ∫ t, (ProbabilityTheory.cdf μ t - ProbabilityTheory.cdf ν t) ^ 2 := by
  sorry

/-- **Positive definiteness** for `−2 < s < d` ([BHS, Theorems 4.4.5 and 4.4.8]; [L, Theorem
1.15] for `s > 0`; for `s = 0` with logarithmic moments): `∬ g d(μ − ν)^{⊗2} ≥ 0`. -/
theorem gasInteractionDiff_nonneg {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {μ ν : Measure E} (hμ : HasGasMoment s μ) (hν : HasGasMoment s ν)
    (hμf : gasInteraction s μ < ⊤) (hνf : gasInteraction s ν < ⊤) :
    0 ≤ gasInteractionDiff s μ ν := by
  sorry

/-- **Scaling of the potential**: `h^{cμ} = c h^μ` for a finite measure `μ` and `c ≥ 0`. -/
theorem gasPotential_smul (s : ℝ) (μ : Measure E) [IsFiniteMeasure μ] (c : ℝ≥0) (x : E) :
    gasPotential s (c • μ) x = ((c : ℝ) : EReal) * gasPotential s μ x := by
  sorry

/-- **Annulus means at infinity**: for `0 < s < d` and a finite measure `μ`, the mean of `h^μ` over
`{R < |x| < 2R}`, divided by that of `g`, tends to `μ(ℝ^d)`. -/
theorem tendsto_integral_annulus_gasPotential {s : ℝ} (hs : 0 < s) (hsd : s < finrank ℝ E)
    (μ : Measure E) [IsFiniteMeasure μ] :
    Tendsto (fun R : ℝ =>
        (∫ x in {x : E | R < ‖x‖ ∧ ‖x‖ < 2 * R}, (gasPotential s μ x).toReal) /
          ∫ x in {x : E | R < ‖x‖ ∧ ‖x‖ < 2 * R}, (gasKernel s x).toReal) atTop
      (𝓝 (μ Set.univ).toReal) := by
  sorry

end Kernel

section Equilibrium

/-- **Existence and uniqueness of the equilibrium measure** ([S, Theorem 2.1]; [BHS, Theorem
4.4.14]). -/
theorem existsUnique_isGasEquilibrium {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → EReal} (hV : IsGasAdmissible s V) : ∃! μ : Measure E, IsGasEquilibrium s V μ := by
  sorry

/-- The equilibrium measure has compact support and finite energy. -/
theorem IsGasEquilibrium.isCompact_support {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → EReal} (hV : IsGasAdmissible s V) {μ : Measure E} (hμ : IsGasEquilibrium s V μ) :
    IsCompact μ.support ∧ gasEnergy s V μ < ⊤ := by
  sorry

/-- **Minimality over all probability measures** ([BHS, Theorem 4.2.19]): under (A1)–(A3) the
equilibrium measure minimizes `E` over `P(ℝ^d)`, uniquely. -/
theorem IsGasEquilibrium.le_of_isProbabilityMeasure {s : ℝ}
    (hs : IsRieszExponent (finrank ℝ E) s) {V : E → EReal} (hV : IsGasAdmissible s V)
    {μ : Measure E} (hμ : IsGasEquilibrium s V μ) (ν : Measure E) [IsProbabilityMeasure ν] :
    gasEnergy s V μ ≤ gasEnergy s V ν ∧ (gasEnergy s V ν = gasEnergy s V μ → ν = μ) := by
  sorry

/-- **Energy gap**:
`½∬ g d(ν − μ_V)^{⊗2} ≤ E(ν) − E(μ_V)` for `ν ∈ P_s` of finite energy. -/
theorem IsGasEquilibrium.gasInteractionDiff_le_two_mul_sub {s : ℝ}
    (hs : IsRieszExponent (finrank ℝ E) s) {V : E → EReal} (hV : IsGasAdmissible s V)
    {μ : Measure E} (hμ : IsGasEquilibrium s V μ) {ν : Measure E} (hν : HasGasMoment s ν)
    (hνE : gasEnergy s V ν < ⊤) :
    gasInteractionDiff s ν μ ≤ 2 * (gasEnergy s V ν - gasEnergy s V μ) := by
  sorry

/-- **Weak confinement** ([DOSW, Theorems 2.1 and 2.4 (i), (2.9)]):
for `0 < s < d` and `V → V(∞)` finite at infinity with `s|x|^s(V(x) − V(∞)) ≤ −1` for large `|x|`,
the energy has a unique minimizer. -/
theorem existsUnique_isGasEquilibrium_of_weak {s : ℝ} (hs : 0 < s) (hsd : s < finrank ℝ E)
    {V : E → EReal} (hVl : LowerSemicontinuous V) (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x)
    (hfin : ∃ ν : Measure E, HasGasMoment s ν ∧ gasEnergy s V ν < ⊤)
    {V₀ : ℝ} (hlim : Tendsto V (cocompact E) (𝓝 (V₀ : EReal)))
    (hweak : ∀ᶠ x in cocompact E, ((s * ‖x‖ ^ s : ℝ) : EReal) * (V x - V₀) ≤ -1) :
    ∃! μ : Measure E, IsGasEquilibrium s V μ := by
  sorry

/-- Under the strict condition `s|x|^s(V(x) − V(∞)) ≤ −1 − δ`, the support is compact
([DOSW, Remark 2.3 and Theorem 2.4 (ii)]). -/
theorem IsGasEquilibrium.isCompact_support_of_weak {s : ℝ} (hs : 0 < s)
    (hsd : s < finrank ℝ E) {V : E → EReal} (hVl : LowerSemicontinuous V)
    (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x) {V₀ : ℝ}
    (hlim : Tendsto V (cocompact E) (𝓝 (V₀ : EReal))) {δ : ℝ} (hδ : 0 < δ)
    (hweak : ∀ᶠ x in cocompact E, ((s * ‖x‖ ^ s : ℝ) : EReal) * (V x - V₀) ≤ ((-1 - δ : ℝ) : EReal))
    {μ : Measure E} (hμ : IsGasEquilibrium s V μ) : IsCompact μ.support := by
  sorry

/-- **Non-existence** ([DOSW, Theorem 2.4 (iii)]): for `d ≥ 2` and `0 < s`, `d − 2 ≤ s < d`, if
`s(V − V(∞)) ≥ −c|x|^{−s}` with `c < 1`, there is no minimizer. -/
theorem not_exists_isGasEquilibrium_of_weak {s : ℝ} (hd : 2 ≤ finrank ℝ E) (hs : 0 < s)
    (hsd2 : (finrank ℝ E : ℝ) - 2 ≤ s) (hsd : s < finrank ℝ E) {V : E → EReal}
    (hVl : LowerSemicontinuous V) (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x) {V₀ : ℝ}
    (hlim : Tendsto V (cocompact E) (𝓝 (V₀ : EReal))) {c : ℝ} (hc : c < 1)
    (hge : ∀ x : E, x ≠ 0 → ((-c * ‖x‖ ^ (-s) : ℝ) : EReal) ≤ (s : EReal) * (V x - V₀)) :
    ¬ ∃ μ : Measure E, IsGasEquilibrium s V μ := by
  sorry

/-- **Frostman conditions** ([S, (2.1.9)–(2.1.11)]; [BHS, Theorems 4.2.14–4.2.15]), with `V` only
lower semicontinuous and bounded below: a minimizer of finite energy satisfies `h^μ + V ≥ c`
quasi-everywhere and `h^μ + V ≤ c` on its support. -/
theorem IsGasEquilibrium.frostman {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → EReal} (hVl : LowerSemicontinuous V) (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x)
    {μ : Measure E} (hμ : IsGasEquilibrium s V μ) (hfin : gasEnergy s V μ < ⊤) :
    ∃ A : Set E, IsGasPolar s A ∧
      (∀ x ∉ A, gasFrostmanConstant s V μ ≤ gasPotential s μ x + V x) ∧
      ∀ x ∈ μ.support, gasPotential s μ x + V x ≤ gasFrostmanConstant s V μ := by
  sorry

/-- For `s < 0` the lower Frostman inequality holds everywhere, with equality on the support. -/
theorem IsGasEquilibrium.frostman_of_neg {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    (hs0 : s < 0) {V : E → EReal} (hVl : LowerSemicontinuous V)
    (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x) {μ : Measure E} (hμ : IsGasEquilibrium s V μ)
    (hfin : gasEnergy s V μ < ⊤) :
    (∀ x, gasFrostmanConstant s V μ ≤ gasPotential s μ x + V x) ∧
      ∀ x ∈ μ.support, gasPotential s μ x + V x = gasFrostmanConstant s V μ := by
  sorry

/-- **Characterization by the Frostman conditions** ([BHS, Theorem 4.2.16];
[DOSW, Theorem 2.1 (iv)]): with `V` only lower semicontinuous and bounded
below, a measure of `P_s` of finite energy, not necessarily of compact support, satisfying the two
Frostman inequalities with a real constant `C` is the equilibrium measure, and `C` is its Frostman
constant. -/
theorem isGasEquilibrium_of_frostman {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → EReal} (hVl : LowerSemicontinuous V) (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x)
    {μ : Measure E} (hμ : HasGasMoment s μ)
    (hμE : gasEnergy s V μ < ⊤) {C : ℝ} {A : Set E} (hA : IsGasPolar s A)
    (hge : ∀ x ∉ A, (C : EReal) ≤ gasPotential s μ x + V x)
    (hle : ∀ᵐ x ∂μ, gasPotential s μ x + V x ≤ C) :
    IsGasEquilibrium s V μ ∧ gasFrostmanConstant s V μ = C := by
  sorry

/-- **Uniqueness**: two equilibrium measures of finite energy coincide. -/
theorem IsGasEquilibrium.unique {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s) {V : E → EReal}
    (hVl : LowerSemicontinuous V) (hVb : ∃ c : ℝ, ∀ x, (c : EReal) ≤ V x)
    {μ ν : Measure E} (hμ : IsGasEquilibrium s V μ) (hν : IsGasEquilibrium s V ν)
    (hfin : gasEnergy s V μ < ⊤) : μ = ν := by
  sorry

/-- Measurable polar sets are Lebesgue-null. -/
theorem IsGasPolar.volume_eq_zero {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s) {A : Set E}
    (hA : IsGasPolar s A) (hAm : MeasurableSet A) : volume A = 0 := by
  sorry

/-- A measure of `P_s` of finite interaction charges no Borel polar set ([BHS, Lemma 4.2.13]). -/
theorem IsGasPolar.measure_eq_zero {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s) {A : Set E}
    (hA : IsGasPolar s A) (hAm : MeasurableSet A) {ν : Measure E} (hν : HasGasMoment s ν)
    (hνf : gasInteraction s ν < ⊤) : ν A = 0 := by
  sorry

/-- Nonempty open sets are not polar. -/
theorem not_isGasPolar_of_isOpen {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s) {U : Set E}
    (hU : IsOpen U) (hne : U.Nonempty) : ¬ IsGasPolar s U := by
  sorry

/-- **From quasi-everywhere to everywhere**: for a
continuous field, `h^μ + V ≥ C` quasi-everywhere implies the same inequality everywhere. -/
theorem le_gasPotential_add_of_continuous {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : Continuous V) {μ : Measure E} [IsProbabilityMeasure μ]
    (hμc : IsCompact μ.support) {C : ℝ} {A : Set E} (hA : IsGasPolar s A)
    (hge : ∀ x ∉ A, (C : EReal) ≤ gasPotential s μ x + V x) (x : E) :
    (C : EReal) ≤ gasPotential s μ x + V x := by
  sorry

/-- **Rotation invariance**: if `V` is invariant under a linear isometry `T`, so is `μ_V`. -/
theorem IsGasEquilibrium.map_linearIsometryEquiv {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → EReal} (hV : IsGasAdmissible s V) {μ : Measure E} (hμ : IsGasEquilibrium s V μ)
    (T : E ≃ₗᵢ[ℝ] E) (hT : ∀ x, V (T x) = V x) : μ.map T = μ := by
  sorry

/-- **Scaling** for `s ≠ 0`:
`E_{V_λ}(D_λ#μ) = λ^{−s}E_V(μ)` with `V_λ = λ^{−s}V(·/λ)`. -/
theorem gasEnergy_map_smul {s : ℝ} (hs0 : s ≠ 0) {V : E → EReal} {μ : Measure E}
    [IsProbabilityMeasure μ] {t : ℝ} (ht : 0 < t) :
    gasEnergy s (fun x => ((t ^ (-s) : ℝ) : EReal) * V (t⁻¹ • x))
        (μ.map fun x => t • x) =
      ((t ^ (-s) : ℝ) : EReal) * gasEnergy s V μ := by
  sorry

/-- **Scaling** for `s = 0`: `E_{V(·/λ)}(D_λ#μ) = E_V(μ) − ½ log λ`. -/
theorem gasEnergy_zero_map_smul {V : E → EReal} {μ : Measure E} [IsProbabilityMeasure μ]
    {t : ℝ} (ht : 0 < t) :
    gasEnergy 0 (fun x => V (t⁻¹ • x)) (μ.map fun x => t • x) =
      gasEnergy 0 V μ - ((Real.log t / 2 : ℝ) : EReal) := by
  sorry

/-- **Check: the semicircle law** for `d = 1`, `s = 0`, `V = x²/4`. -/
theorem isGasEquilibrium_semicircle :
    IsGasEquilibrium 0 (field fun x : ℝ => x ^ 2 / 4)
      (volume.withDensity fun x => ENNReal.ofReal (Real.sqrt (4 - x ^ 2) / (2 * Real.pi))) := by
  sorry

/-- **Check: the circle law** for `d = 2`, `s = 0`, `V = |x|²/2`. -/
theorem isGasEquilibrium_circle :
    IsGasEquilibrium 0 (field fun z : ℂ => ‖z‖ ^ 2 / 2)
      (ENNReal.ofReal Real.pi⁻¹ • volume.restrict (Metric.closedBall (0 : ℂ) 1)) := by
  sorry

/-- **Check: the one-dimensional Coulomb gas** for `s = −1`, `V = x²/2`. -/
theorem isGasEquilibrium_coulomb_one :
    IsGasEquilibrium (-1) (field fun x : ℝ => x ^ 2 / 2)
      ((2 : ℝ≥0∞)⁻¹ • volume.restrict (Icc (-1) 1)) := by
  sorry

/-- **Check: the Coulomb gas in dimension `d ≥ 3`** with `V = |x|²/2`: the uniform measure on the
unit ball. -/
theorem isGasEquilibrium_coulomb_ball (hd : 3 ≤ finrank ℝ E) :
    IsGasEquilibrium ((finrank ℝ E : ℝ) - 2) (field fun x : E => ‖x‖ ^ 2 / 2)
      ((volume (Metric.ball (0 : E) 1))⁻¹ • volume.restrict (Metric.ball (0 : E) 1)) := by
  sorry

/-- **Check: Dirac equilibrium**: for `−2 < s < 0` and
`V = (γ/|s|)|x|^{−s}` with `γ ≥ 1`, the equilibrium measure is `δ₀`, although (A2) may fail. -/
theorem isGasEquilibrium_dirac {s : ℝ} (hs : -2 < s) (hs0 : s < 0) {γ : ℝ} (hγ : 1 ≤ γ) :
    IsGasEquilibrium s (field fun x : E => γ / (-s) * ‖x‖ ^ (-s)) (Measure.dirac 0) := by
  sorry

/-- **Arcsine law**: for `d = 1`, `s = 0` and `V = 0` on `[a, b]`, `+∞`
elsewhere, the equilibrium measure is the arcsine law of `[a, b]`, with `c = log(4/(b − a))`. -/
theorem isGasEquilibrium_arcsine {a b : ℝ} (hab : a < b) :
    IsGasEquilibrium 0 (fun x : ℝ => if a ≤ x ∧ x ≤ b then (0 : EReal) else ⊤)
        ((TauCeti.Probability.arcsineMeasure).map fun t => a + (b - a) * t) ∧
      gasFrostmanConstant 0 (fun x : ℝ => if a ≤ x ∧ x ≤ b then (0 : EReal) else ⊤)
          ((TauCeti.Probability.arcsineMeasure).map fun t => a + (b - a) * t) =
        ((Real.log (4 / (b - a)) : ℝ) : EReal) := by
  sorry

end Equilibrium

section Thermal

/-- The reference density `ρ = exp(−θ(V + g₋))/ū` of [S, (2.5.2)], as a measure. -/
def thermalReference (s : ℝ) (V : E → ℝ) (θ : ℝ) : Measure E :=
  volume.withDensity fun x =>
    ENNReal.ofReal (Real.exp (-θ * (V x + gasKernelNeg s x)) /
      ∫ y, Real.exp (-θ * (V y + gasKernelNeg s y)))

/-- The thermal energy, defined as in [S, (2.5.3)]: the interaction of the kernel
`g(x − y) − g₋(x) − g₋(y)`, bounded below, plus `θ⁻¹` times the relative entropy with respect to
`ρ`, minus `θ⁻¹ log ū`. It equals `E(μ) + θ⁻¹∫ μ log μ` when `∫ V dμ`, `∫ |g₋| dμ` and `∫ μ log μ`
are finite; in general that split form can read `+∞ − ∞` ([S, Remark 2.17]). -/
def thermalEnergy (s : ℝ) (V : E → ℝ) (θ : ℝ) (μ : Measure E) : EReal :=
  truncatedIntegral
      (fun p : E × E =>
        (2⁻¹ : ℝ) * (gasKernel s (p.1 - p.2) - (gasKernelNeg s p.1 + gasKernelNeg s p.2 : ℝ)))
      (μ.prod μ)
    + (θ⁻¹ : ℝ) * ((InformationTheory.klDiv μ (thermalReference s V θ) : ℝ≥0∞) : EReal)
    - (θ⁻¹ * Real.log (∫ y, Real.exp (-θ * (V y + gasKernelNeg s y))) : ℝ)

/-- `μ` is the thermal equilibrium measure: a probability measure minimizing `E_θ`. -/
structure IsThermalEquilibrium (s : ℝ) (V : E → ℝ) (θ : ℝ) (μ : Measure E) : Prop where
  isProbabilityMeasure : IsProbabilityMeasure μ
  le : ∀ ν : Measure E, IsProbabilityMeasure ν → thermalEnergy s V θ μ ≤ thermalEnergy s V θ ν

/-- Hypothesis (A4): `∫ exp(−θ(V + g₋)) < ∞`. -/
def ThermalIntegrable (s : ℝ) (V : E → ℝ) (θ : ℝ) : Prop :=
  Integrable fun x => Real.exp (-θ * (V x + gasKernelNeg s x))

/-- Hypothesis (A5): `∫ exp(ε|g₋| − θ(V + g₋)) < ∞` for some `ε > 0`. -/
def ThermalIntegrable' (s : ℝ) (V : E → ℝ) (θ : ℝ) : Prop :=
  ∃ ε > 0, Integrable fun x => Real.exp (ε * |gasKernelNeg s x| - θ * (V x + gasKernelNeg s x))

/-- **Existence and uniqueness of the thermal equilibrium measure** ([S, Proposition 2.16]). -/
theorem existsUnique_isThermalEquilibrium {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) {θ : ℝ} (hθ : 0 < θ)
    (hA4 : ThermalIntegrable s V θ) :
    ∃! μ : Measure E, IsThermalEquilibrium s V θ μ := by
  sorry

/-- **Euler–Lagrange equation** ([S, Proposition 2.19]): `μ_θ` has a density `f > 0` a.e. with
`h^{μ_θ} + V + θ⁻¹ log f = c_θ` a.e. -/
theorem IsThermalEquilibrium.euler_lagrange {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) (hVloc : ∀ K, IsCompact K → BddAbove (V '' K))
    {θ : ℝ} (hθ : 0 < θ) (hA5 : ThermalIntegrable' s V θ) {μ : Measure E}
    (hμ : IsThermalEquilibrium s V θ μ) :
    ∃ f : E → ℝ≥0∞, ∃ c : ℝ, μ = volume.withDensity f ∧ (∀ᵐ x, 0 < f x) ∧
      ∀ᵐ x, gasPotential s μ x + V x + (θ⁻¹ * Real.log (f x).toReal : ℝ) = c := by
  sorry

end Thermal

section Radial

/-- **Energy of a uniform ball, Coulomb case `d ≥ 3`**:
`∬ g dλ_R dλ_R = 2dR^{2−d}/((d − 2)(d + 2))`. -/
theorem gasInteraction_uniformBall (hd : 3 ≤ finrank ℝ E) {R : ℝ} (hR : 0 < R) :
    gasInteraction ((finrank ℝ E : ℝ) - 2) (uniformBall R : Measure E) =
      ((2 * finrank ℝ E * R ^ (2 - (finrank ℝ E : ℝ)) /
        (((finrank ℝ E : ℝ) - 2) * ((finrank ℝ E : ℝ) + 2)) : ℝ) : EReal) := by
  sorry

/-- **Radial Coulomb equilibria**: for `V = v(|x|)` with
`v` continuous and bounded below and `w(r) = r^{d−1}v′(r)`, `v′ ≤ 0` on `(0, r₀]`, `w` nondecreasing
on `(r₀, ∞)` with `w(r) → 0` as `r → r₀⁺`, and either `w(R₀) = 1` for some `R₀` or `w → 1` at
infinity, the distribution function of `|x|` under `μ_V` is `w` clamped to `[0, 1]`. No confinement
is assumed. -/
theorem IsGasEquilibrium.measure_closedBall_radial_coulomb {s : ℝ}
    (hs : IsCoulombExponent (finrank ℝ E) s) {v : ℝ → ℝ} (hvc : Continuous v)
    (hvd : DifferentiableOn ℝ v (Ioi 0)) (hvb : BddBelow (range v)) {r₀ : ℝ} (hr₀ : 0 ≤ r₀)
    (hneg : ∀ r ∈ Ioc 0 r₀, deriv v r ≤ 0)
    (hmono : MonotoneOn (fun r => r ^ (finrank ℝ E - 1) * deriv v r) (Ioi r₀))
    (hw₀ : Tendsto (fun r => r ^ (finrank ℝ E - 1) * deriv v r) (𝓝[>] r₀) (𝓝 0))
    (hw₁ : (∃ R₀, r₀ < R₀ ∧ R₀ ^ (finrank ℝ E - 1) * deriv v R₀ = 1) ∨
      Tendsto (fun r => r ^ (finrank ℝ E - 1) * deriv v r) atTop (𝓝 1))
    {μ : Measure E} (hμ : IsGasEquilibrium s (field fun x : E => v ‖x‖) μ) (r : ℝ) (hr : 0 ≤ r) :
    μ (Metric.closedBall 0 r) =
      ENNReal.ofReal (max 0 (min 1 (if r ≤ r₀ then 0 else r ^ (finrank ℝ E - 1) * deriv v r))) := by
  sorry

/-- **Bounded density, Coulomb case** ([S, Proposition 2.15 and (2.1.16)]), stated here for `V` of
class `C²` (the README states it for `C^{1,1}_loc`): `μ_V` is absolutely continuous with density at
most `|S^{d−1}|⁻¹(ΔV)₊`. -/
theorem IsGasEquilibrium.density_le_laplacian {s : ℝ} (hs : IsCoulombExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV2 : ContDiff ℝ 2 V) (hV : IsGasAdmissible s (field V)) {μ : Measure E}
    (hμ : IsGasEquilibrium s (field V) μ) :
    μ ≪ volume ∧
      ∀ᵐ x, (μ.rnDeriv volume x).toReal ≤
        max 0 (Laplacian.laplacian V x) / sphereArea (E := E) := by
  sorry

end Radial

section Extension

/-- The extension constant `c_{d,s} = 2π^{d/2}Γ((s + 2 − d)/2)/Γ(s/2 + 1)` of the
Caffarelli–Silvestre extension, for `d − 2 < s < d`. -/
def extensionConstant (d : ℕ) (s : ℝ) : ℝ :=
  2 * Real.pi ^ ((d : ℝ) / 2) * Real.Gamma ((s + 2 - d) / 2) / Real.Gamma (s / 2 + 1)

/-- The Fourier constant `C_{d,s} = π^{s−d/2}Γ((d − s)/2)/(sΓ(s/2))` of `𝓕g = C_{d,s}|ξ|^{s−d}`,
continued at `s = 0` by `Γ(d/2)/(2π^{d/2})`. -/
def fourierConstant (d : ℕ) (s : ℝ) : ℝ :=
  if s = 0 then Real.Gamma ((d : ℝ) / 2) / (2 * Real.pi ^ ((d : ℝ) / 2))
  else Real.pi ^ (s - (d : ℝ) / 2) * Real.Gamma ((d - s) / 2) / (s * Real.Gamma (s / 2))

/-- The kernel on the extended space `ℝ^d × ℝ`: `G(x, y) = (|x|² + y²)^{−s/2}/s`, and
`−½ log(|x|² + y²)` for `s = 0`. -/
def extendedKernel {d : ℕ} (s : ℝ) (p : EuclideanSpace ℝ (Fin d) × ℝ) : ℝ :=
  if s = 0 then -Real.log (‖p.1‖ ^ 2 + p.2 ^ 2) / 2 else (‖p.1‖ ^ 2 + p.2 ^ 2) ^ (-s / 2) / s

/-- **Caffarelli–Silvestre extension** ([S, (2.2.5)]; [CS07]): for `d − 2 < s < d` and
`γ = s + 1 − d`, `−div(|y|^γ∇G) = c_{d,s}δ₀` in the sense of distributions on `ℝ^{d+1}`, tested
against smooth (`C^∞`, not analytic) functions of compact support. -/
theorem div_weight_grad_gasKernel {d : ℕ} {s : ℝ} (hs : (d : ℝ) - 2 < s) (hsd : s < d)
    {φ : EuclideanSpace ℝ (Fin d) × ℝ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφc : HasCompactSupport φ) :
    ∫ p : EuclideanSpace ℝ (Fin d) × ℝ, |p.2| ^ (s + 1 - d) *
        (inner ℝ (gradient (fun x => extendedKernel s (x, p.2)) p.1)
            (gradient (fun x => φ (x, p.2)) p.1) +
          deriv (fun y => extendedKernel s (p.1, y)) p.2 * deriv (fun y => φ (p.1, y)) p.2) =
      extensionConstant d s * φ 0 := by
  sorry

/-- **Fourier form of the energy, comparison with the supplier** ([S, (2.2.7)]): for `0 < s < d`
and a probability measure of finite energy, `∬ g dμ dμ = C_{d,s}∫|μ̂(ξ)|²|ξ|^{s−d} dξ`, with
`μ̂(ξ) = ∫ e^{−2πi⟨x,ξ⟩} dμ`. This is RieszPotentialTheory §2.1's
`rieszEnergyDiff_eq_integral_fourier` with `μ₂ = 0`, rescaled by `s⁻¹`. -/
theorem gasInteraction_eq_integral_fourier {d : ℕ} {s : ℝ} (hs : 0 < s) (hsd : s < d)
    (μ : Measure (EuclideanSpace ℝ (Fin d))) [IsProbabilityMeasure μ]
    (hμ : gasInteraction s μ < ⊤) :
    gasInteraction s μ =
      ((fourierConstant d s *
          ∫ ξ, ‖charFun μ ((2 * Real.pi) • ξ)‖ ^ 2 * ‖ξ‖ ^ (s - d) : ℝ) : EReal) := by
  sorry

/-- **Fourier form for `−2 < s ≤ 0`** ([S, (2.2.8)]), owned here: for probability measures
`μ, ν` of the class `P_s` with finite interactions,
`∬ g d(μ − ν)^{⊗2} = C_{d,s}∫|μ̂(ξ) − ν̂(ξ)|²|ξ|^{s−d} dξ`. -/
theorem gasInteractionDiff_eq_integral_fourier {d : ℕ} {s : ℝ} (hs : -2 < s) (hs0 : s ≤ 0)
    {μ ν : Measure (EuclideanSpace ℝ (Fin d))} (hμ : HasGasMoment s μ) (hν : HasGasMoment s ν)
    (hμf : gasInteraction s μ < ⊤) (hνf : gasInteraction s ν < ⊤) :
    gasInteractionDiff s μ ν =
      ((fourierConstant d s * ∫ ξ, ‖charFun μ ((2 * Real.pi) • ξ) -
          charFun ν ((2 * Real.pi) • ξ)‖ ^ 2 * ‖ξ‖ ^ (s - d) : ℝ) : EReal) := by
  sorry

end Extension

section Obstacle

/-- The coincidence set `ω = {ζ = 0}` of the obstacle problem. -/
def coincidenceSet (s : ℝ) (V : E → EReal) (μ : Measure E) : Set E :=
  {x | gasEffectivePotential s V μ x = 0}

/-- `f` is `C^{1,1}_loc`: of class `C¹` with locally Lipschitz derivative. -/
def IsC11Loc (f : E → ℝ) : Prop :=
  ContDiff ℝ 1 f ∧ ∀ K : Set E, IsCompact K → ∃ L : ℝ≥0, LipschitzOnWith L (fderiv ℝ f) K

/-- **Coincidence set** ([S], pp. 46–47): for continuous `V`, `h^{μ_V} + V ≥ c` everywhere, the
coincidence set is compact and contains the support of `μ_V`. -/
theorem IsGasEquilibrium.isCompact_coincidenceSet {s : ℝ} (hs : IsRieszExponent (finrank ℝ E) s)
    {V : E → ℝ} (hVc : Continuous V) (hV : IsGasAdmissible s (field V)) {μ : Measure E}
    (hμ : IsGasEquilibrium s (field V) μ) :
    (∀ x, gasFrostmanConstant s (field V) μ ≤ gasPotential s μ x + (V x : EReal)) ∧
      IsCompact (coincidenceSet s (field V) μ) ∧ μ.support ⊆ coincidenceSet s (field V) μ := by
  sorry

/-- **Optimal regularity** ([S], p. 47, after Frehse): in the Coulomb case, if `V` is
`C^{1,1}_loc` then the potential `h^{μ_V}` is finite and `C^{1,1}_loc`. -/
theorem IsGasEquilibrium.isC11Loc_gasPotential {s : ℝ} (hs : IsCoulombExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV11 : IsC11Loc V) (hV : IsGasAdmissible s (field V)) {μ : Measure E}
    (hμ : IsGasEquilibrium s (field V) μ) :
    (∀ x, gasPotential s μ x ≠ ⊤ ∧ gasPotential s μ x ≠ ⊥) ∧
      IsC11Loc fun x => (gasPotential s μ x).toReal := by
  sorry

/-- **The obstacle problem** ([S, Proposition 2.15 and (2.3.4)]): in the Coulomb case, with
`V` of class `C^{1,1}_loc`, `h = h^{μ_V}` satisfies `∫⟨∇h, ∇φ⟩ ≥ 0` for every Lipschitz `φ` with
compact support such that `h + φ ≥ c − V`. -/
theorem IsGasEquilibrium.integral_inner_gradient_nonneg {s : ℝ}
    (hs : IsCoulombExponent (finrank ℝ E) s) {V : E → ℝ} (hV11 : IsC11Loc V)
    (hV : IsGasAdmissible s (field V)) {μ : Measure E} (hμ : IsGasEquilibrium s (field V) μ)
    {φ : E → ℝ} {L : ℝ≥0} (hφ : LipschitzWith L φ) (hφc : HasCompactSupport φ)
    (hφψ : ∀ x, (gasFrostmanConstant s (field V) μ).toReal - V x ≤
      (gasPotential s μ x).toReal + φ x) :
    0 ≤ ∫ x, inner ℝ (gradient (fun y => (gasPotential s μ y).toReal) x) (gradient φ x) := by
  sorry

/-- **Identification** ([S, Proposition 2.15]): in the Coulomb case, if `V` is `C^{1,1}_loc` then
`μ_V = |S^{d−1}|⁻¹ΔV1_ω`. -/
theorem IsGasEquilibrium.eq_withDensity_laplacian {s : ℝ} (hs : IsCoulombExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV11 : IsC11Loc V) (hV : IsGasAdmissible s (field V)) {μ : Measure E}
    (hμ : IsGasEquilibrium s (field V) μ) :
    μ = volume.withDensity fun x => ENNReal.ofReal
      ((coincidenceSet s (field V) μ).indicator
        (fun y => Laplacian.laplacian V y / sphereArea (E := E)) x) := by
  sorry

/-- **Nondegeneracy** (Caffarelli's lemma; [S, (2.5.21)]): in the Coulomb case, if `V` is
`C^{1,1}_loc` and `ΔV ≥ λ > 0` almost everywhere on an open set containing `B(x, r)`, with `x` in
the closure of `{ζ > 0}`, then `ζ ≥ λr²/(2d)` somewhere on `B̄(x, r)`. -/
theorem IsGasEquilibrium.exists_effectivePotential_ge {s : ℝ}
    (hs : IsCoulombExponent (finrank ℝ E) s) {V : E → ℝ} (hV11 : IsC11Loc V)
    (hV : IsGasAdmissible s (field V)) {μ : Measure E} (hμ : IsGasEquilibrium s (field V) μ)
    {U : Set E} (hU : IsOpen U) {l : ℝ} (hl : 0 < l)
    (hΔ : ∀ᵐ y, y ∈ U → l ≤ Laplacian.laplacian V y) {x : E}
    (hx : x ∈ closure {y | 0 < gasEffectivePotential s (field V) μ y}) {r : ℝ} (hr : 0 < r)
    (hxr : Metric.ball x r ⊆ U) :
    ∃ y ∈ Metric.closedBall x r,
      ((l * r ^ 2 / (2 * finrank ℝ E) : ℝ) : EReal) ≤ gasEffectivePotential s (field V) μ y := by
  sorry

end Obstacle

section ThermalApproximation

/-- **Thermal approximation of the equilibrium measure** ([S, Theorem 2.2, (2.5.24), (2.5.26),
(2.5.28)]; [AS22, Theorem 1]), for `d ≥ 3`: under the hypotheses of the README, written here with
the uniform interior and exterior ball condition for `∂Σ`, there is `C` such that for every
`θ > 2` the thermal equilibrium measure has a density `f` and a constant `c_θ` with `f > C⁻¹` on
`Σ`, `|h^{μ_θ} − c_θ − h^{μ_V} + c| ≤ C/θ` and `μ_θ(Σᶜ) ≤ C/√θ`. -/
theorem IsThermalEquilibrium.abs_gasPotential_sub_le {s : ℝ}
    (hd : 3 ≤ finrank ℝ E) (hs : IsCoulombExponent (finrank ℝ E) s) {V : E → ℝ}
    (hV2 : ContDiff ℝ 2 V) (hV : IsGasAdmissible s (field V))
    (hA4 : ∀ θ > 2, ThermalIntegrable s V θ)
    (hTail : Integrable (fun x => Real.exp (-V x)) (volume.restrict {x : E | 1 ≤ ‖x‖}))
    {μV : Measure E} (hμV : IsGasEquilibrium s (field V) μV) {α : ℝ} (hα : 0 < α) {U : Set E}
    (hU : IsOpen U) (hSU : μV.support ⊆ U) (hΔ : ∀ x ∈ U, α ≤ Laplacian.laplacian V x)
    {ρ : ℝ} (hρ : 0 < ρ)
    (hball : ∀ x ∈ frontier μV.support, (∃ a, x ∈ Metric.sphere a ρ ∧
      Metric.ball a ρ ⊆ μV.support) ∧ ∃ b, x ∈ Metric.sphere b ρ ∧ Metric.ball b ρ ⊆ μV.supportᶜ)
    (hζ : ∀ x, ((α * min (Metric.infDist x μV.support ^ 2) 1 : ℝ) : EReal) ≤
      gasEffectivePotential s (field V) μV x) :
    ∃ C : ℝ, 0 < C ∧ ∀ θ : ℝ, 2 < θ → ∀ μ : Measure E, IsThermalEquilibrium s V θ μ →
      ∃ f : E → ℝ, ∃ cθ : ℝ, μ = volume.withDensity (fun x => ENNReal.ofReal (f x)) ∧
        (∀ x ∈ μV.support, C⁻¹ < f x) ∧
        (∀ x, |(gasPotential s μ x).toReal - cθ - (gasPotential s μV x).toReal +
          (gasFrostmanConstant s (field V) μV).toReal| ≤ C / θ) ∧
        (μ μV.supportᶜ).toReal ≤ C / Real.sqrt θ := by
  sorry

end ThermalApproximation

/-! ## Layer 2: leading order -/

section LeadingOrder

/-- The Hamiltonian `H_N(X_N) = ½∑_{i≠j} g(x_i − x_j) + N∑_i V(x_i)` of `N` points. -/
def gasHamiltonian (s : ℝ) (V : E → ℝ) {N : ℕ} (x : Fin N → E) : EReal :=
  (2⁻¹ : ℝ) * ∑ i, ∑ j, (if i = j then 0 else gasKernel s (x i - x j))
    + ((N : ℝ) * ∑ i, V (x i) : ℝ)

/-- The empirical measure `(N + 1)⁻¹∑ δ_{x_i}` of `N + 1` points. -/
def empiricalMeasure {N : ℕ} (x : Fin (N + 1) → E) : ProbabilityMeasure E :=
  ProbabilityMeasure.map
    ⟨ProbabilityTheory.uniformOn (univ : Set (Fin (N + 1))), inferInstance⟩ x

/-- `(N + 1)⁻²H_{N+1}` on `P(E)`: its value at an empirical measure, `⊤` elsewhere
([S, (3.1.2)]). -/
def scaledHamiltonian (s : ℝ) (V : E → ℝ) (N : ℕ) (μ : ProbabilityMeasure E) : EReal :=
  ⨅ x : {x : Fin (N + 1) → E // empiricalMeasure x = μ},
    (((N + 1 : ℝ) ^ 2)⁻¹ : ℝ) * gasHamiltonian s V x.1

/-- **Γ-convergence** ([S, Proposition 3.5]; [SZ, Proposition 2.8]) under (A1)–(A2). -/
theorem tendstoGamma_gasHamiltonian {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s) {V : E → ℝ}
    (hV : IsGasConfining s (field V)) :
    TauCeti.TendstoGamma (scaledHamiltonian s V)
      (fun μ => gasEnergy s (field V) (μ : Measure E)) := by
  sorry

/-- **Minimizers** ([S, Theorem 3.1]): empirical measures of minimizers converge to `μ_V`. -/
theorem tendsto_empiricalMeasure_of_isMinOn {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) {μ : ProbabilityMeasure E}
    (hμ : IsGasEquilibrium s (field V) (μ : Measure E)) (x : ∀ N : ℕ, Fin (N + 1) → E)
    (hx : ∀ N : ℕ, IsMinOn (gasHamiltonian s V) univ (x N)) :
    Tendsto (fun N : ℕ => empiricalMeasure (x N)) atTop (𝓝 μ) ∧
      Tendsto (fun N : ℕ => (((N + 1 : ℝ) ^ 2)⁻¹ : ℝ) * gasHamiltonian s V (x N)) atTop
        (𝓝 (gasEnergy s (field V) (μ : Measure E))) := by
  sorry

/-- The Gibbs weight `exp(−βN^{−s/d}H_N)` of `N + 1` points. -/
def gasWeight (s : ℝ) (V : E → ℝ) (β : ℝ) (N : ℕ) (x : Fin (N + 1) → E) : ℝ≥0∞ :=
  EReal.exp (-(((β * (N + 1 : ℝ) ^ (-s / finrank ℝ E) : ℝ) : EReal) * gasHamiltonian s V x))

/-- The partition function `Z_{N,β}`. -/
def gasPartitionFunction (s : ℝ) (V : E → ℝ) (β : ℝ) (N : ℕ) : ℝ≥0∞ :=
  ∫⁻ x, gasWeight s V β N x

/-- The Gibbs measure `P_{N,β}` of `N + 1` points. -/
def gasMeasure (s : ℝ) (V : E → ℝ) (β : ℝ) (N : ℕ) : Measure (Fin (N + 1) → E) :=
  (gasPartitionFunction s V β N)⁻¹ • volume.withDensity (gasWeight s V β N)

/-- The law of the empirical measure under `P_{N,β}`. -/
def empiricalLaw (s : ℝ) (V : E → ℝ) (β : ℝ) (N : ℕ) : Measure (ProbabilityMeasure E) :=
  (gasMeasure s V β N).map empiricalMeasure

/-- The temperature parameter `θ = βN^{1−s/d}`. -/
def gasTheta (s : ℝ) (β : ℝ) (N : ℕ) : ℝ :=
  β * (N + 1 : ℝ) ^ (1 - s / finrank ℝ E)

/-- The inverse speed `(Nθ)⁻¹`. -/
def gasInverseSpeed (s : ℝ) (β : ℝ) (N : ℕ) : ℝ≥0 :=
  (Real.toNNReal ((N + 1 : ℝ) * gasTheta (E := E) s β N))⁻¹

/-- **Finiteness of the partition function**: under (A4) with `θ`, `Z_{N,β} < ∞` once
`βN^{1−s/d} ≥ θ` (here with `N + 1` points), which covers fixed temperature. -/
theorem gasPartitionFunction_lt_top {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s) {V : E → ℝ}
    (hV : IsGasConfining s (field V)) {θ : ℝ} (hθ : 0 < θ) (hA4 : ThermalIntegrable s V θ)
    {β : ℝ} {N : ℕ} (hβ : θ ≤ β * (N + 1 : ℝ) ^ (-s / finrank ℝ E) * (N + 1)) :
    gasPartitionFunction s V β N < ⊤ := by
  sorry

/-- **Jensen lower bound** ([S, (3.2.9)–(3.2.10)]): for a probability density `ρ`
of finite energy and finite differential entropy `S(ρ) = ∫ −ρ log ρ` (Tau Ceti's
`differentialEntropy`, written out here), `log Z_{N,β} ≥ −NθE(ρ) + (θ/2)∬ g ρ ρ + NS(ρ)` (here with
`N + 1` points). -/
theorem log_gasPartitionFunction_ge {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasConfining s (field V)) {β : ℝ} (hβ : 0 < β) (N : ℕ)
    {ρ : E → ℝ} (hρ0 : ∀ x, 0 ≤ ρ x) (hρ1 : ∫ x, ρ x = 1)
    (hρE : gasEnergy s (field V) (volume.withDensity fun x => ENNReal.ofReal (ρ x)) < ⊤)
    (hρS : Integrable fun x => Real.negMulLog (ρ x)) :
    ((-((N + 1 : ℝ) * gasTheta (E := E) s β N) : ℝ) : EReal) *
          gasEnergy s (field V) (volume.withDensity fun x => ENNReal.ofReal (ρ x))
        + ((gasTheta (E := E) s β N / 2 : ℝ) : EReal) *
          gasInteraction s (volume.withDensity fun x => ENNReal.ofReal (ρ x))
        + (((N + 1 : ℝ) * ∫ x, Real.negMulLog (ρ x) : ℝ) : EReal) ≤
      ENNReal.log (gasPartitionFunction s V β N) := by
  sorry

/-- **Large deviations at low temperature** ([S, Theorem 3.3, (3.2.5)]; [SZ, Theorem 2.3]), for a
continuous potential. -/
theorem hasLDP_gasMeasure_of_tendsto_top {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) (hVc : Continuous V)
    (β : ℕ → ℝ) (hβ : Tendsto (fun N : ℕ => gasTheta (E := E) s (β N) N) atTop atTop)
    (hA5 : ∀ᶠ N in atTop, ThermalIntegrable' s V (gasTheta (E := E) s (β N) N)) :
    TauCeti.Probability.IsGoodRateFunction (fun μ : ProbabilityMeasure E =>
        (gasEnergy s (field V) (μ : Measure E) -
          ⨅ ν : ProbabilityMeasure E, gasEnergy s (field V) (ν : Measure E)).toENNReal) ∧
    TauCeti.Probability.HasLDP atTop (fun N => gasInverseSpeed (E := E) s (β N) N)
        (fun N => empiricalLaw s V (β N) N)
        (fun μ => (gasEnergy s (field V) (μ : Measure E) -
          ⨅ ν : ProbabilityMeasure E, gasEnergy s (field V) (ν : Measure E)).toENNReal) ∧
      Tendsto (fun N : ℕ => ((((N + 1 : ℝ) * gasTheta (E := E) s (β N) N)⁻¹ : ℝ) : EReal) *
          ENNReal.log (gasPartitionFunction s V (β N) N)) atTop
        (𝓝 (-(⨅ ν : ProbabilityMeasure E, gasEnergy s (field V) (ν : Measure E)))) := by
  sorry

/-- **Large deviations at fixed temperature** ([S, Theorem 3.3, (3.2.6)]). -/
theorem hasLDP_gasMeasure_of_fixed {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) {θ : ℝ} (hθ : 0 < θ)
    (hA5 : ThermalIntegrable' s V θ) :
    let β : ℕ → ℝ := fun N : ℕ => θ * (N + 1 : ℝ) ^ (s / finrank ℝ E - 1)
    TauCeti.Probability.IsGoodRateFunction (fun μ : ProbabilityMeasure E =>
        (thermalEnergy s V θ (μ : Measure E) -
          ⨅ ν : ProbabilityMeasure E, thermalEnergy s V θ (ν : Measure E)).toENNReal) ∧
    TauCeti.Probability.HasLDP atTop (fun N => gasInverseSpeed (E := E) s (β N) N)
        (fun N => empiricalLaw s V (β N) N)
        (fun μ => (thermalEnergy s V θ (μ : Measure E) -
          ⨅ ν : ProbabilityMeasure E, thermalEnergy s V θ (ν : Measure E)).toENNReal) ∧
      Tendsto (fun N : ℕ => ((((N + 1 : ℝ) * θ)⁻¹ : ℝ) : EReal) *
          ENNReal.log (gasPartitionFunction s V (β N) N)) atTop
        (𝓝 (-(⨅ ν : ProbabilityMeasure E, thermalEnergy s V θ (ν : Measure E)))) := by
  sorry

/-- **Agreement with the β-ensembles**: for `d = 1`, `s = 0`, the Gibbs measure of `N + 1` points
with potential `V` is Tau Ceti's `betaGasMeasure (N + 1) β (2V)`. -/
theorem gasMeasure_eq_betaGasMeasure (V : ℝ → ℝ) (hV : Measurable V) {β : ℝ} (hβ : 0 < β)
    (N : ℕ) (hZ : 0 < TauCeti.Probability.betaGasPartitionFunction (N + 1) β fun x => 2 * V x) :
    gasMeasure 0 V β N = TauCeti.Probability.betaGasMeasure (N + 1) β fun x => 2 * V x := by
  sorry

/-- **Exchangeability**: `P_{N,β}` is invariant under permutations of the coordinates. -/
theorem gasMeasure_map_perm (s : ℝ) (V : E → ℝ) (β : ℝ) (N : ℕ) (σ : Equiv.Perm (Fin (N + 1))) :
    (gasMeasure s V β N).map (fun x => x ∘ σ) = gasMeasure s V β N := by
  sorry

/-- **Exponential deviations at low temperature**: a closed set of
probability measures not containing `μ_V` has probability at most `e^{−cNθ}` for large `N`. -/
theorem exists_empiricalLaw_le_exp {s : ℝ} (hs : IsLeadingExponent (finrank ℝ E) s)
    {V : E → ℝ} (hV : IsGasAdmissible s (field V)) (hVc : Continuous V)
    (β : ℕ → ℝ) (hβ : Tendsto (fun N : ℕ => gasTheta (E := E) s (β N) N) atTop atTop)
    (hA5 : ∀ᶠ N in atTop, ThermalIntegrable' s V (gasTheta (E := E) s (β N) N))
    {μ : ProbabilityMeasure E} (hμ : IsGasEquilibrium s (field V) (μ : Measure E))
    {F : Set (ProbabilityMeasure E)} (hF : IsClosed F) (hμF : μ ∉ F) :
    ∃ c > 0, ∀ᶠ N in atTop, empiricalLaw s V (β N) N F ≤
      ENNReal.ofReal (Real.exp (-(c * ((N + 1 : ℝ) * gasTheta (E := E) s (β N) N)))) := by
  sorry

end LeadingOrder

/-! ## Layer 2: exact laws of special linear statistics -/

section ExactLaws

open ProbabilityTheory in
/-- **Gaussian factor**: if `Φ` is invariant under the translations along a unit
vector `u`, then under the probability measure of density `∝ e^{−ρ|x|²/2}Φ`, `⟨X, u⟩` has law
`N(0, 1/ρ)` and is independent of `X − ⟨X, u⟩u`. -/
theorem gaussianFactor_of_invariant {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [FiniteDimensional ℝ F] [MeasurableSpace F] [BorelSpace F] (μ₀ : Measure F)
    [μ₀.IsAddHaarMeasure] {ρ : ℝ} (hρ : 0 < ρ) {u : F} (hu : ‖u‖ = 1) {Φ : F → ℝ≥0∞}
    (hΦm : Measurable Φ) (hΦ : ∀ (x : F) (t : ℝ), Φ (x + t • u) = Φ x)
    (hZ0 : ∫⁻ x, ENNReal.ofReal (Real.exp (-(ρ * ‖x‖ ^ 2 / 2))) * Φ x ∂μ₀ ≠ 0)
    (hZ : ∫⁻ x, ENNReal.ofReal (Real.exp (-(ρ * ‖x‖ ^ 2 / 2))) * Φ x ∂μ₀ ≠ ⊤) :
    let P : Measure F := (∫⁻ x, ENNReal.ofReal (Real.exp (-(ρ * ‖x‖ ^ 2 / 2))) * Φ x ∂μ₀)⁻¹ •
      μ₀.withDensity (fun x => ENNReal.ofReal (Real.exp (-(ρ * ‖x‖ ^ 2 / 2))) * Φ x)
    P.map (fun x => inner ℝ x u) = gaussianReal 0 (Real.toNNReal ρ⁻¹) ∧
      IndepFun (fun x => inner ℝ x u) (fun x => x - inner ℝ x u • u) P := by
  sorry

open ProbabilityTheory in
/-- **Gamma law**: for `s = 0` and `V ≥ 0` homogeneous of degree `a > 0`, with
`n = N + 1` points and `d ≥ 1`, `βn∑V(x_i)` has law `Gamma((nd + βn(n − 1)/2)/a, 1)`. -/
theorem gasMeasure_map_sum_eq_gammaMeasure (hE : 0 < finrank ℝ E) {V : E → ℝ} (hVm : Measurable V)
    (hV0 : ∀ x, 0 ≤ V x) {a : ℝ} (ha : 0 < a)
    (hhom : ∀ (t : ℝ) (x : E), 0 < t → V (t • x) = t ^ a * V x)
    {β : ℝ} (hβ : 0 < β) (N : ℕ) (hZ0 : gasPartitionFunction 0 V β N ≠ 0)
    (hZ : gasPartitionFunction 0 V β N ≠ ⊤) :
    (gasMeasure 0 V β N).map (fun x => β * (N + 1 : ℝ) * ∑ i, V (x i)) =
      gammaMeasure (((N + 1 : ℝ) * finrank ℝ E + β * (N + 1 : ℝ) * N / 2) / a) 1 := by
  sorry

open ProbabilityTheory in
/-- **Gaussian law of the centre of mass**: for
`s = 0` and `V = γ|x|²`, `∑x_i` has law `N(0, (2βγ)⁻¹I_d)`, whatever the number of points. -/
theorem gasMeasure_map_sum_eq_stdGaussian (hE : 0 < finrank ℝ E) {γ β : ℝ} (hγ : 0 < γ)
    (hβ : 0 < β) (N : ℕ) :
    (gasMeasure 0 (fun x : E => γ * ‖x‖ ^ 2) β N).map (fun x => ∑ i, x i) =
      (stdGaussian E).map (fun y => (2 * β * γ) ^ (-(1 : ℝ) / 2) • y) := by
  sorry

end ExactLaws

/-! ## Layer 2: functional inequalities for one-dimensional gases -/

section FunctionalInequalities

/-- The ordered gas on the line: the image of `P_{N,β}` (`d = 1`, `N + 1` points) under the
decreasing sort, read on `EuclideanSpace ℝ (Fin (N + 1))`. -/
def orderedGasMeasure (s : ℝ) (V : ℝ → ℝ) (β : ℝ) (N : ℕ) :
    Measure (EuclideanSpace ℝ (Fin (N + 1))) :=
  (gasMeasure s V β N).map (fun x => WithLp.toLp 2 (x ∘ Tuple.sortDesc x))

/-- **Poincaré inequality** (MarkovDiffusionOperators §9.2): for `−1 ≤ s < 1` and `κ`-convex `V`,
the ordered gas satisfies the Poincaré inequality with constant `(βn^{1−s}κ)⁻¹`, `n = N + 1`. -/
theorem orderedGasMeasure_poincare {s : ℝ} (hs₁ : -1 ≤ s) (hs : s < 1) {V : ℝ → ℝ} {κ : ℝ}
    (hκ : 0 < κ) (hV : StrongConvexOn univ κ V) {β : ℝ} (hβ : 0 < β) (N : ℕ)
    (hZ0 : gasPartitionFunction s V β N ≠ 0) (hZ : gasPartitionFunction s V β N ≠ ⊤) :
    (orderedGasMeasure s V β N).PoincareInequality (β * (N + 1 : ℝ) ^ (1 - s) * κ)⁻¹ := by
  sorry

/-- **Logarithmic Sobolev inequality** (MarkovDiffusionOperators §9.2), with the same constant. -/
theorem orderedGasMeasure_logSobolev {s : ℝ} (hs₁ : -1 ≤ s) (hs : s < 1) {V : ℝ → ℝ} {κ : ℝ}
    (hκ : 0 < κ) (hV : StrongConvexOn univ κ V) {β : ℝ} (hβ : 0 < β) (N : ℕ)
    (hZ0 : gasPartitionFunction s V β N ≠ 0) (hZ : gasPartitionFunction s V β N ≠ ⊤) :
    (orderedGasMeasure s V β N).LogSobolevInequality (β * (N + 1 : ℝ) ^ (1 - s) * κ)⁻¹ := by
  sorry

end FunctionalInequalities

end TauCetiRoadmap.CoulombAndRieszGases
