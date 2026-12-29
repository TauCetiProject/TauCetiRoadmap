module

public import Mathlib

/-!
# Semilinear wave and Klein–Gordon equations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and each with `sorry`, the headline theorems of the roadmap, with the few definitions their
statements need. Everything else the roadmap plans, including every API bullet and every Check,
lives in the README.

The conventions are the README's. `E` is a finite-dimensional real inner product space of
dimension `d` with Lebesgue measure, and the Fourier transform is Mathlib's
`𝓕 f (ξ) = ∫ exp(-2πi⟪x, ξ⟫) f(x) dx`, so `D = √(-Δ)` has symbol `2π‖ξ‖`. With `P = ∂ₜ² - Δ`, the
equation is `Pu + m²u + μ|u|^{p-1}u = 0` with `m ≥ 0` and `p > 1`; `μ = 1` is the defocusing case
and `μ = -1` the focusing case. Energy solutions are pairs `(u, v)` of `L²`-valued curves on
`[0, T)`, `u` continuous into `H¹` with derivative `v`, in the space-time Strichartz class for
`d ≥ 3`, satisfying the equation against Schwartz test functions (`IsNLWSolution`); the same class
without the space-time clause, for `Pu = |u|^p`, is `IsSourceSolution`. Classical solutions are
real `C²` functions on `ℝ × E` satisfying the equation for `t ≥ 0` (`IsClassicalSolution`), and weak
solutions of `Pu = F(u)` are real functions `u`, with `u` and `F(u)` locally integrable, satisfying
it against smooth test functions, data terms included (`IsWeakSolution`). The energy-critical
power `(d + 2)/(d - 2)` is `criticalPower E`; for `d ≤ 2`, where the power is unrestricted,
hypotheses read `3 ≤ finrank ℝ E → p ≤ criticalPower E`. The Strauss exponent, for `d ≥ 2`, is
`straussExponent E`.

Stated here:
- local well-posedness below and at the energy-critical power, with uniqueness, maximality and
  the blow-up criteria (§2.1–§2.2);
- conservation of energy and finite speed of propagation for energy solutions (§3.1–§3.2);
- global existence for the defocusing equation below the critical power, and small-data global
  existence with scattering at it (§3.3–§3.4);
- the Morawetz estimate in three dimensions (§4.1);
- non-concentration, global regularity, global well-posedness and three-dimensional scattering
  for the defocusing energy-critical equation (§5.1–§5.4);
- small-data global existence in `d ≥ 4`, and for systems under the null condition in `d = 3`
  (§6.3–§6.4);
- John's dichotomy at `1 + √2` and Kato's blow-up theorem (§7.1–§7.2);
- the decay of free Klein–Gordon waves and small-data global existence for quadratic
  Klein–Gordon equations in three dimensions (§8.1–§8.2);
- the Morawetz estimate in every dimension `d ≥ 3` and decay at and above the conformal power
  (§9.1–§9.2);
- blow-up below and at the Strauss exponent in every dimension `d ≥ 2`, and unique global
  solutions and blow-up in one dimension (§10.2–§10.4);
- small-data global existence above the Strauss exponent: classical solutions in two dimensions
  and weak solutions in `d ≥ 3` up to the conformal power (§11.1, §11.3).

Lindblad and Sogge's thresholds (§2.3), the conformal law (§9.2), Ginibre and Velo's two-power
scattering (§9.3), Morawetz and Strauss's cubic Klein–Gordon scattering (§9.4), the solution
theory, test functions and representation formulas of §10.1, the weighted Strichartz estimates and
their analytic inputs (§11.2), and the weighted bound, the uniqueness and the general
nonlinearities of §11.3 have no Lean statement here and are stated only in the README.
-/

@[expose] public section

open MeasureTheory Real FourierTransform Module Set Filter Topology
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform Laplacian ContDiff
  ComplexOrder

noncomputable section

namespace TauCetiRoadmap.SemilinearWaveEquations

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: solutions, energy and finite speed of propagation -/

/-- The **power nonlinearity** `μ |z|^{p-1} z` (§1.1). -/
def powerNonlinearity (μ p : ℝ) (z : ℂ) : ℂ :=
  ((μ * ‖z‖ ^ (p - 1) : ℝ) : ℂ) * z

/-- `‖∇f‖₂² = ∫ (2π‖ξ‖)² |𝓕 f(ξ)|² dξ`, finite exactly on `H¹` (§1.1). -/
def gradientNormSq (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * π * ‖ξ‖) ^ 2) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The **potential term** `∫ |f|^{p+1}` (§1.1). It is a Bochner integral, so it is `0` when
`∫ |f|^{p+1} = ∞`; on `H¹` with `p ≤ p*` the integral is finite. -/
def potentialEnergy (p : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ∫ x, ‖(f : E → ℂ) x‖ ^ (p + 1)

/-- The **energy** `½‖g‖₂² + ½‖∇f‖₂² + ½m²‖f‖₂² + μ/(p+1) ∫ |f|^{p+1}` of a position `f` and a
velocity `g` (Conventions, §1.1). -/
def energy (μ m p : ℝ) (f g : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ‖g‖ ^ 2 / 2 + (gradientNormSq f).toReal / 2 + m ^ 2 * ‖f‖ ^ 2 / 2 +
    μ / (p + 1) * potentialEnergy p f

variable (E) in
/-- The **energy-critical power** `p* = (d + 2)/(d - 2)` (Conventions). -/
def criticalPower : ℝ :=
  (finrank ℝ E + 2) / (finrank ℝ E - 2)

variable (E) in
/-- The exponent `2(d + 1)/(d - 2)` of the space-time Strichartz norm of the energy class
(Conventions, §1.1). -/
def strichartzExponent : ℝ :=
  2 * (finrank ℝ E + 1) / (finrank ℝ E - 2)

/-- `(u, v)` is an **energy solution** of `Pu + m²u + μ|u|^{p-1}u = 0` on `[0, T)` (§1.1): `u` is
differentiable in `L²` with derivative `v`, `v` is continuous into `L²`, `u` is continuous into
`H¹` (finite and continuous `‖∇u(t)‖₂`), for `d ≥ 3` it lies in `L^{2(d+1)/(d-2)}([0, T') × E)`
for every `T' < T`, and for every Schwartz `φ` and `t ∈ [0, T)`,
`⟪φ, v(t)⟫ = ⟪φ, v(0)⟫ + ∫₀ᵗ (⟪Δφ, u(s)⟫ - m²⟪φ, u(s)⟫ - ∫ conj(φ) μ|u(s)|^{p-1}u(s) dx) ds`. -/
def IsNLWSolution (μ m p T : ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  (∀ t ∈ Ico 0 T, HasDerivWithinAt u (v t) (Ico 0 T) t) ∧ ContinuousOn v (Ico 0 T) ∧
  (∀ t ∈ Ico 0 T, gradientNormSq (u t) ≠ ⊤) ∧
  ContinuousOn (fun t ↦ (gradientNormSq (u t)).toReal) (Ico 0 T) ∧
  (3 ≤ finrank ℝ E → ∀ T' < T,
    ∫⁻ t in Ico 0 T', ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ strichartzExponent E < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ Ico 0 T,
    ⟪φ.toLp 2, v t⟫_ℂ = ⟪φ.toLp 2, v 0⟫_ℂ +
      ∫ s in Ioc 0 t, (⟪(Δ φ).toLp 2, u s⟫_ℂ - ((m ^ 2 : ℝ) : ℂ) * ⟪φ.toLp 2, u s⟫_ℂ -
        ∫ x, (starRingEnd ℂ) (φ x) * powerNonlinearity μ p ((u s : E → ℂ) x))

/-- The **scattering profiles** `e^{±2πit‖ξ‖}(2π‖ξ‖ 𝓕f(ξ) ± i 𝓕g(ξ))` of a position `f` and a
velocity `g` at time `t`, for `s = ±1` (§1.3). For a free wave they do not depend on `t`, and a
solution scatters in `Ḣ¹ × L²` when both converge in `L²`. -/
def waveProfile (s t : ℝ) (f g : Lp ℂ 2 (volume : Measure E)) (ξ : E) : ℂ :=
  Complex.exp ((s * (2 * π * t * ‖ξ‖) : ℝ) * Complex.I) *
    (((2 * π * ‖ξ‖ : ℝ) : ℂ) * ((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ +
      (s : ℂ) * Complex.I * ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ)

/-! ## Layer 2: local well-posedness -/

/-- `u` is a **classical solution** of `∂ₜ²u - Δu + m²u = F(u, ∂ₜu, ∇u)` for `t ≥ 0`
(§2.4): `u` is `C²` on `ℝ × E` and the equation holds at every `(t, x)` with `t ≥ 0`. -/
def IsClassicalSolution (m : ℝ) (F : ℝ → ℝ → (E →L[ℝ] ℝ) → ℝ) (u : ℝ → E → ℝ) : Prop :=
  ContDiff ℝ 2 (Function.uncurry u) ∧
  ∀ t, 0 ≤ t → ∀ x, deriv (deriv fun s ↦ u s x) t - Δ (u t) x + m ^ 2 * u t x =
    F (u t x) (deriv (fun s ↦ u s x) t) (fderiv ℝ (u t) x)

/-- The data `(εf, εg)` have **global classical solutions of class `C^k` for every small `ε > 0`**
(§2.4, used in Layers 6–8). -/
def HasSmallDataSolutions (k : ℕ∞) (m : ℝ) (F : ℝ → ℝ → (E →L[ℝ] ℝ) → ℝ) (f g : E → ℝ) :
    Prop :=
  ∃ ε₀ > 0, ∀ ε ∈ Ioo 0 ε₀, ∃ u : ℝ → E → ℝ, IsClassicalSolution m F u ∧
    ContDiff ℝ k (Function.uncurry u) ∧ u 0 = ε • f ∧ ∀ x, deriv (fun s ↦ u s x) 0 = ε * g x


/-- **Local well-posedness below the critical power** (§2.1). For `d ≥ 2` and `1 < p < p*`, data
in `H¹ × L²` have a maximal solution, unique among the solutions with the same data, whose
`H¹ × L²` norm tends to `∞` if it stops at a finite time. -/
theorem exists_maximal_isNLWSolution_of_lt_criticalPower (hd : 2 ≤ finrank ℝ E) (μ : ℝ)
    {m p : ℝ} (hm : 0 ≤ m) (hp : 1 < p) (hpc : 3 ≤ finrank ℝ E → p < criticalPower E)
    {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤) :
    ∃ Tmax : ℝ≥0∞, 0 < Tmax ∧ ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T : ℝ, ENNReal.ofReal T < Tmax → IsNLWSolution μ m p T u v) ∧
      (∀ (T : ℝ) (u' v' : ℝ → Lp ℂ 2 (volume : Measure E)), IsNLWSolution μ m p T u' v' →
        u' 0 = f → v' 0 = g → ENNReal.ofReal T ≤ Tmax ∧ EqOn u' u (Ico 0 T)) ∧
      (Tmax ≠ ⊤ → Tendsto (fun t ↦ (gradientNormSq (u t)).toReal + ‖u t‖ ^ 2 + ‖v t‖ ^ 2)
        (𝓝[<] Tmax.toReal) atTop) := by
  sorry

/-- **Local well-posedness at the critical power** (§2.2). For `d ≥ 3` and `p = p*`, data in
`H¹ × L²` have a unique maximal solution; if it stops at a finite time, its space-time norm
`‖u‖_{L^{2(d+1)/(d-2)}}` is infinite. -/
theorem exists_maximal_isNLWSolution_of_criticalPower (hd : 3 ≤ finrank ℝ E) (μ : ℝ) {m : ℝ}
    (hm : 0 ≤ m) {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤) :
    ∃ Tmax : ℝ≥0∞, 0 < Tmax ∧ ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T : ℝ, ENNReal.ofReal T < Tmax → IsNLWSolution μ m (criticalPower E) T u v) ∧
      (∀ (T : ℝ) (u' v' : ℝ → Lp ℂ 2 (volume : Measure E)),
        IsNLWSolution μ m (criticalPower E) T u' v' → u' 0 = f → v' 0 = g →
          ENNReal.ofReal T ≤ Tmax ∧ EqOn u' u (Ico 0 T)) ∧
      (Tmax ≠ ⊤ → ∫⁻ t in Ico 0 Tmax.toReal, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ strichartzExponent E = ⊤) := by
  sorry

/-! ## Layer 3: conservation of energy and global existence -/

/-- **Conservation of energy** (§3.1). For `d ≥ 2` and `1 < p ≤ p*`, energy solutions conserve the
energy. -/
theorem energy_eq_of_isNLWSolution (hd : 2 ≤ finrank ℝ E) (μ : ℝ) {m p T : ℝ} (hm : 0 ≤ m)
    (hp : 1 < p) (hpc : 3 ≤ finrank ℝ E → p ≤ criticalPower E)
    {u v : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsNLWSolution μ m p T u v) {t : ℝ}
    (ht : t ∈ Ico 0 T) :
    energy μ m p (u t) (v t) = energy μ m p (u 0) (v 0) := by
  sorry

/-- **Finite speed of propagation for energy solutions** (§3.2). For either sign of `μ`, two energy
solutions whose data agree on the ball `B(x₀, R)` agree on `B(x₀, R - t)` at time `t`. -/
theorem ae_eq_of_isNLWSolution_of_ae_eq (hd : 2 ≤ finrank ℝ E) (μ : ℝ) {m p T : ℝ} (hm : 0 ≤ m)
    (hp : 1 < p) (hpc : 3 ≤ finrank ℝ E → p ≤ criticalPower E)
    {u v u' v' : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsNLWSolution μ m p T u v)
    (hu' : IsNLWSolution μ m p T u' v') {x₀ : E} {R : ℝ}
    (h₀ : (u 0 : E → ℂ) =ᵐ[volume.restrict (Metric.ball x₀ R)] u' 0)
    (h₁ : (v 0 : E → ℂ) =ᵐ[volume.restrict (Metric.ball x₀ R)] v' 0) {t : ℝ}
    (ht : t ∈ Ico 0 T) :
    (u t : E → ℂ) =ᵐ[volume.restrict (Metric.ball x₀ (R - t))] u' t := by
  sorry

/-- **Global existence below the critical power** (§3.3). For the defocusing equation with
`d ≥ 2` and `1 < p < p*`, data in `H¹ × L²` have a global energy solution, which conserves the
energy. -/
theorem exists_global_isNLWSolution_of_lt_criticalPower (hd : 2 ≤ finrank ℝ E) {m p : ℝ}
    (hm : 0 ≤ m) (hp : 1 < p) (hpc : 3 ≤ finrank ℝ E → p < criticalPower E)
    {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤) :
    ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T, IsNLWSolution 1 m p T u v) ∧
      ∀ t, 0 ≤ t → energy 1 m p (u t) (v t) = energy 1 m p f g := by
  sorry

/-- **Small data at the critical power** (§3.4). For `d ≥ 3`, `p = p*`, `m = 0` and either sign,
data with small `‖∇f‖₂² + ‖g‖₂²` have a global energy solution with finite space-time norm on
`[0, ∞)`, which scatters: both profiles converge in `L²`, to limits `φ ∈ L²`. -/
theorem exists_tendsto_waveProfile_of_small (hd : 3 ≤ finrank ℝ E) (μ : ℝ) :
    ∃ ε > 0, ∀ f g : Lp ℂ 2 (volume : Measure E), gradientNormSq f ≠ ⊤ →
      (gradientNormSq f).toReal + ‖g‖ ^ 2 < ε ^ 2 →
      ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
        (∀ T, IsNLWSolution μ 0 (criticalPower E) T u v) ∧
        (∫⁻ t in Ici 0, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ strichartzExponent E < ⊤) ∧
        ∀ s : ℝ, (s = 1 ∨ s = -1) → ∃ φ : Lp ℂ 2 (volume : Measure E),
          Tendsto (fun t ↦ ∫⁻ ξ, ‖waveProfile s t (u t) (v t) ξ - (φ : E → ℂ) ξ‖ₑ ^ 2) atTop
            (𝓝 0) := by
  sorry

/-! ## Layer 4: the Morawetz estimate -/

/-- **The Morawetz estimate** (§4.1). In three dimensions, energy solutions of the defocusing
equation with `1 < p ≤ 5` satisfy `∫∫ |u|^{p+1}/|x| ≤ (2(p + 1)/(p - 1)) E`. -/
theorem lintegral_rpow_div_norm_le_of_isNLWSolution (hd : finrank ℝ E = 3) {m p T : ℝ}
    (hm : 0 ≤ m) (hp : 1 < p) (hp5 : p ≤ 5) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLWSolution 1 m p T u v) :
    ∫⁻ t in Ico 0 T, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (p + 1) / ‖x‖ₑ ≤
      ENNReal.ofReal (2 * (p + 1) / (p - 1) * energy 1 m p (u 0) (v 0)) := by
  sorry

/-! ## Layer 5: the defocusing energy-critical equation -/

/-- **Non-concentration** (§5.1). For the defocusing energy-critical equation, an energy solution on
`[0, t₀)`, `t₀ > 0`, has `∫_{B(x₀, t₀ - t)} |u(t)|^{2*} → 0` as `t → t₀`, with `2* = p* + 1`. -/
theorem tendsto_lintegral_ball_of_isNLWSolution (hd : 3 ≤ finrank ℝ E) {m t₀ : ℝ} (hm : 0 ≤ m)
    (ht₀ : 0 < t₀) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLWSolution 1 m (criticalPower E) t₀ u v) (x₀ : E) :
    Tendsto (fun t ↦ ∫⁻ x in Metric.ball x₀ (t₀ - t), ‖(u t : E → ℂ) x‖ₑ ^ (criticalPower E + 1))
      (𝓝[<] t₀) (𝓝 0) := by
  sorry

/-- **Global regularity** (§5.2). Smooth compactly supported data have a global smooth solution of
`∂ₜ²u - Δu + m²u + |u|^{p*-1}u = 0`, in three dimensions for every `m ≥ 0` (the power `u⁵`) and in
four dimensions for `m = 0` (the power `u³`). -/
theorem exists_isClassicalSolution_of_critical {m : ℝ}
    (hd : (finrank ℝ E = 3 ∧ 0 ≤ m) ∨ (finrank ℝ E = 4 ∧ m = 0))
    {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) :
    ∃ u : ℝ → E → ℝ,
      IsClassicalSolution m (fun z _ _ ↦ -(|z| ^ (criticalPower E - 1) * z)) u ∧
      ContDiff ℝ ∞ (Function.uncurry u) ∧ u 0 = f ∧ ∀ x, deriv (fun s ↦ u s x) 0 = g x := by
  sorry

/-- **Global well-posedness in the energy space** (§5.3). For `d ≥ 3`, `p = p*` and every
`m ≥ 0`, data in `H¹ × L²` have a unique global energy solution, which conserves the energy. -/
theorem existsUnique_global_isNLWSolution_of_critical (hd : 3 ≤ finrank ℝ E) {m : ℝ}
    (hm : 0 ≤ m) {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤) :
    ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T, IsNLWSolution 1 m (criticalPower E) T u v) ∧
      (∀ t, 0 ≤ t → energy 1 m (criticalPower E) (u t) (v t) =
        energy 1 m (criticalPower E) f g) ∧
      ∀ (T : ℝ) (u' v' : ℝ → Lp ℂ 2 (volume : Measure E)),
        IsNLWSolution 1 m (criticalPower E) T u' v' → u' 0 = f → v' 0 = g → EqOn u' u (Ico 0 T) := by
  sorry

/-- **Scattering in three dimensions** (§5.4). Every global energy solution of the defocusing
quintic wave equation in three dimensions scatters in `Ḣ¹ × L²`: both profiles converge in
`L²`, to limits `φ ∈ L²`. -/
theorem exists_tendsto_waveProfile_of_critical (hd : finrank ℝ E = 3)
    {u v : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : ∀ T, IsNLWSolution 1 0 5 T u v) {s : ℝ}
    (hs : s = 1 ∨ s = -1) :
    ∃ φ : Lp ℂ 2 (volume : Measure E),
      Tendsto (fun t ↦ ∫⁻ ξ, ‖waveProfile s t (u t) (v t) ξ - (φ : E → ℂ) ξ‖ₑ ^ 2) atTop (𝓝 0) := by
  sorry

/-! ## Layer 6: vector fields, small data and the null condition -/

/-- **Small data in four or more dimensions** (§6.3). For `d ≥ 4` and a smooth `F(∂u)` vanishing
to second order, smooth compactly supported data `(εf, εg)` have global smooth solutions of
`Pu = F(∂u)` for every small `ε > 0`. -/
theorem exists_isClassicalSolution_of_four_le_finrank (hd : 4 ≤ finrank ℝ E)
    {F : ℝ × (E →L[ℝ] ℝ) → ℝ} (hF : ContDiff ℝ ∞ F) (hF₀ : F 0 = 0) (hF₁ : fderiv ℝ F 0 = 0)
    {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) :
    HasSmallDataSolutions ⊤ 0 (fun _ τ ξ ↦ F (τ, ξ)) f g := by
  sorry

/-- A bilinear form `B` on `ℝ × E*` satisfies the **null condition** when `B(ζ, ζ) = 0` for every
null covector `ζ = (τ, ξ)`, `τ² = ‖ξ‖²` (§6.4). -/
def IsNullForm (B : (ℝ × (E →L[ℝ] ℝ)) →L[ℝ] (ℝ × (E →L[ℝ] ℝ)) →L[ℝ] ℝ) : Prop :=
  ∀ (τ : ℝ) (ξ : E →L[ℝ] ℝ), τ ^ 2 = ‖ξ‖ ^ 2 → B (τ, ξ) (τ, ξ) = 0

/-- `u = (u¹, …, u^N)` is a **classical solution of the system** `Puⁱ = Fⁱ(u, ∂ₜu, ∇u)` for
`t ≥ 0` (§6.4): `u` is `C²` on `ℝ × E` and every component satisfies its equation. -/
def IsClassicalSystemSolution {N : ℕ}
    (F : (Fin N → ℝ) → (Fin N → ℝ) → (Fin N → E →L[ℝ] ℝ) → Fin N → ℝ)
    (u : ℝ → E → Fin N → ℝ) : Prop :=
  ContDiff ℝ 2 (Function.uncurry u) ∧ ∀ t, 0 ≤ t → ∀ x i,
    deriv (deriv fun s ↦ u s x i) t - Δ (fun y ↦ u t y i) x =
      F (u t x) (fun j ↦ deriv (fun s ↦ u s x j) t) (fun j ↦ fderiv ℝ (fun y ↦ u t y j) x) i

/-- **The null condition** (§6.4). In three dimensions, smooth compactly supported data
`(εf, εg)` have global smooth solutions of the system `Puⁱ = Σ_{j,k} Bⁱⱼₖ(∂uʲ, ∂uᵏ)` for every
small `ε > 0` when every `Bⁱⱼₖ` satisfies the null condition. -/
theorem exists_isClassicalSystemSolution_of_isNullForm (hd : finrank ℝ E = 3) {N : ℕ}
    {B : Fin N → Fin N → Fin N → (ℝ × (E →L[ℝ] ℝ)) →L[ℝ] (ℝ × (E →L[ℝ] ℝ)) →L[ℝ] ℝ}
    (hB : ∀ i j k, IsNullForm (B i j k)) {f g : E → Fin N → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f) (hgc : HasCompactSupport g) :
    ∃ ε₀ > 0, ∀ ε ∈ Ioo 0 ε₀, ∃ u : ℝ → E → Fin N → ℝ,
      IsClassicalSystemSolution (fun _ τ ξ i ↦ ∑ j, ∑ k, B i j k (τ j, ξ j) (τ k, ξ k)) u ∧
      ContDiff ℝ ∞ (Function.uncurry u) ∧ u 0 = ε • f ∧
      ∀ x, deriv (fun s ↦ u s x) 0 = ε • g x := by
  sorry

/-! ## Layer 7: blow-up for small data and the Strauss exponent -/

/-- **John's blow-up theorem** (§7.1). In three dimensions and for `1 < p < 1 + √2`, no nonzero
smooth compactly supported data have a global `C²` solution of `Pu = |u|^p`. -/
theorem not_exists_isClassicalSolution_of_lt_one_add_sqrt_two (hd : finrank ℝ E = 3) {p : ℝ}
    (hp : 1 < p) (hp' : p < 1 + √2) {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hfc : HasCompactSupport f) (hgc : HasCompactSupport g) (hfg : f ≠ 0 ∨ g ≠ 0) :
    ¬∃ u : ℝ → E → ℝ, IsClassicalSolution 0 (fun z _ _ ↦ |z| ^ p) u ∧ u 0 = f ∧
      ∀ x, deriv (fun s ↦ u s x) 0 = g x := by
  sorry

/-- **John's global existence theorem** (§7.1). In three dimensions and for `p > 1 + √2`, smooth
compactly supported data `(εf, εg)` have global `C²` solutions of `Pu = |u|^p` for every small
`ε > 0`. -/
theorem exists_isClassicalSolution_of_one_add_sqrt_two_lt (hd : finrank ℝ E = 3) {p : ℝ}
    (hp : 1 + √2 < p) {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hfc : HasCompactSupport f) (hgc : HasCompactSupport g) :
    HasSmallDataSolutions 2 0 (fun z _ _ ↦ |z| ^ p) f g := by
  sorry

/-- **Kato's blow-up theorem** (§7.2). For `d ≥ 2` and `1 < q ≤ (d + 1)/(d - 1)`, smooth compactly
supported data with `∫ g > 0` have no global `C²` solution of `Pu = |u|^q`. -/
theorem not_exists_isClassicalSolution_of_integral_pos (hd : 2 ≤ finrank ℝ E) {q : ℝ}
    (hq : 1 < q) (hqd : q ≤ (finrank ℝ E + 1) / (finrank ℝ E - 1)) {f g : E → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) (hg₀ : 0 < ∫ x, g x) :
    ¬∃ u : ℝ → E → ℝ, IsClassicalSolution 0 (fun z _ _ ↦ |z| ^ q) u ∧ u 0 = f ∧
      ∀ x, deriv (fun s ↦ u s x) 0 = g x := by
  sorry

/-! ## Layer 8: Klein–Gordon equations -/

/-- `⟨ξ⟩ = (1 + 4π²‖ξ‖²)^{1/2}`, the frequency of the Klein–Gordon equation with mass `1` (§8.1). -/
def japaneseBracket (ξ : E) : ℝ :=
  √(1 + (2 * π * ‖ξ‖) ^ 2)

/-- The **free Klein–Gordon wave** with mass `1` and Schwartz data `(f, g)`, the inverse Fourier
integral of `cos(t⟨ξ⟩) 𝓕f(ξ) + ⟨ξ⟩⁻¹ sin(t⟨ξ⟩) 𝓕g(ξ)` (§8.1). -/
def kleinGordonSolution (f g : 𝓢(E, ℂ)) (t : ℝ) (x : E) : ℂ :=
  ∫ ξ, Complex.exp (2 * π * Complex.I * (⟪x, ξ⟫_ℝ : ℂ)) *
    ((Real.cos (t * japaneseBracket ξ) : ℂ) * 𝓕 (f : E → ℂ) ξ +
      ((Real.sin (t * japaneseBracket ξ) / japaneseBracket ξ : ℝ) : ℂ) * 𝓕 (g : E → ℂ) ξ)

/-- The `W^{k,1}` norm `Σ_{j ≤ k} ∫ ‖Dʲf‖` of a Schwartz function (§8.1). -/
def l1SobolevNorm (k : ℕ) (f : 𝓢(E, ℂ)) : ℝ :=
  ∑ j ∈ Finset.range (k + 1), ∫ x, ‖iteratedFDeriv ℝ j (f : E → ℂ) x‖

/-- **Decay of free Klein–Gordon waves** (§8.1). For `|t| ≥ 1`,
`|u(t, x)| ≤ C|t|^{-d/2}(‖f‖_{W^{(d+3)/2,1}} + ‖g‖_{W^{(d+1)/2,1}})`, with the integer parts of
the orders. -/
theorem norm_kleinGordonSolution_le [Nontrivial E] :
    ∃ C : ℝ, ∀ (f g : 𝓢(E, ℂ)) (t : ℝ) (x : E), 1 ≤ |t| →
      ‖kleinGordonSolution f g t x‖ ≤ C * |t| ^ (-(finrank ℝ E : ℝ) / 2) *
        (l1SobolevNorm ((finrank ℝ E + 3) / 2) f + l1SobolevNorm ((finrank ℝ E + 1) / 2) g) := by
  sorry

/-- **Quadratic Klein–Gordon equations** (§8.2). In three dimensions and for a smooth
`G(u, ∂u)` vanishing to second order, smooth compactly supported data `(εf, εg)` have global
smooth solutions of `(P + 1)u = G(u, ∂u)` for every small `ε > 0`. -/
theorem exists_isClassicalSolution_one_of_quadratic (hd : finrank ℝ E = 3)
    {G : ℝ × ℝ × (E →L[ℝ] ℝ) → ℝ} (hG : ContDiff ℝ ∞ G) (hG₀ : G 0 = 0) (hG₁ : fderiv ℝ G 0 = 0)
    {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) :
    HasSmallDataSolutions ⊤ 1 (fun z τ ξ ↦ G (z, τ, ξ)) f g := by
  sorry

/-! ## Layer 9: the Morawetz estimate in every dimension, decay and scattering -/

/-- **The Morawetz estimate in every dimension** (§9.1). For `d ≥ 3` and `1 < p ≤ p*`, energy
solutions of the defocusing equation satisfy
`∫∫ |u|^{p+1}/|x| ≤ (4(p + 1)/((d - 1)(p - 1))) E`. -/
theorem lintegral_rpow_div_norm_le_of_three_le_finrank (hd : 3 ≤ finrank ℝ E) {m p T : ℝ}
    (hm : 0 ≤ m) (hp : 1 < p) (hpc : p ≤ criticalPower E)
    {u v : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsNLWSolution 1 m p T u v) :
    ∫⁻ t in Ico 0 T, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (p + 1) / ‖x‖ₑ ≤
      ENNReal.ofReal (4 * (p + 1) / ((finrank ℝ E - 1) * (p - 1)) *
        energy 1 m p (u 0) (v 0)) := by
  sorry

/-- **Decay at and above the conformal power** (§9.2). For `d ≥ 3`, `m = 0` and
`(d + 3)/(d - 1) ≤ p < p*`, the global solution of the defocusing wave equation with Schwartz data
satisfies `‖u(t)‖_l ≤ C t^{-(d-1)(1/2-1/l)}` for `t ≥ 1` and `2 ≤ l ≤ 2*`, with `C` depending on
the data. -/
theorem eLpNorm_le_of_conformalPower_le (hd : 3 ≤ finrank ℝ E) {p : ℝ}
    (hp : (finrank ℝ E + 3) / (finrank ℝ E - 1) ≤ p) (hpc : p < criticalPower E)
    (f g : 𝓢(E, ℂ)) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : ∀ T, IsNLWSolution 1 0 p T u v) (hu₀ : u 0 = f.toLp 2) (hv₀ : v 0 = g.toLp 2) :
    ∃ C : ℝ, ∀ l : ℝ, 2 ≤ l → l ≤ criticalPower E + 1 → ∀ t : ℝ, 1 ≤ t →
      eLpNorm (u t : E → ℂ) (ENNReal.ofReal l) volume ≤
        ENNReal.ofReal (C * t ^ (-((finrank ℝ E : ℝ) - 1) * (1 / 2 - 1 / l))) := by
  sorry

/-! ## Layer 10: blow-up below and at the Strauss exponent, and one space dimension -/

variable (E) in
/-- The **Strauss exponent** `p₀(d) = (d + 1 + √(d² + 10d - 7))/(2(d - 1))`, the positive root of
`(d - 1)p² - (d + 1)p - 2` for `d ≥ 2` (Conventions). -/
def straussExponent : ℝ :=
  (finrank ℝ E + 1 + √((finrank ℝ E : ℝ) ^ 2 + 10 * finrank ℝ E - 7)) / (2 * (finrank ℝ E - 1))

/-- `(u, v)` is an **energy solution of `Pu = |u|^p`** on `[0, T)` (§10.1): `u` is differentiable
in `L²` with derivative `v`, `v` is continuous into `L²`, `u` is continuous into `H¹`, and for every
Schwartz `φ` and `t ∈ [0, T)`,
`⟪φ, v(t)⟫ = ⟪φ, v(0)⟫ + ∫₀ᵗ (⟪Δφ, u(s)⟫ + ∫ conj(φ) |u(s)|^p dx) ds`. -/
def IsSourceSolution (p T : ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  (∀ t ∈ Ico 0 T, HasDerivWithinAt u (v t) (Ico 0 T) t) ∧ ContinuousOn v (Ico 0 T) ∧
  (∀ t ∈ Ico 0 T, gradientNormSq (u t) ≠ ⊤) ∧
  ContinuousOn (fun t ↦ (gradientNormSq (u t)).toReal) (Ico 0 T) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ Ico 0 T,
    ⟪φ.toLp 2, v t⟫_ℂ = ⟪φ.toLp 2, v 0⟫_ℂ +
      ∫ s in Ioc 0 t, (⟪(Δ φ).toLp 2, u s⟫_ℂ +
        ∫ x, (starRingEnd ℂ) (φ x) * ((‖(u s : E → ℂ) x‖ ^ p : ℝ) : ℂ))

/-- **Blow-up below the Strauss exponent** (§10.2). For `d ≥ 2` and `1 < p < p₀(d)`, real
nonnegative data in `H¹ × L²` that vanish outside `B(0, R)` and are not both zero have no global
energy solution of `Pu = |u|^p` vanishing outside the cone `{|x| ≤ R + t}`. -/
theorem not_exists_isSourceSolution_of_lt_straussExponent (hd : 2 ≤ finrank ℝ E) {p R : ℝ}
    (hp : 1 < p) (hp₀ : p < straussExponent E) {f g : Lp ℂ 2 (volume : Measure E)}
    (hf : gradientNormSq f ≠ ⊤) (hf₀ : ∀ᵐ x, 0 ≤ (f : E → ℂ) x) (hg₀ : ∀ᵐ x, 0 ≤ (g : E → ℂ) x)
    (hfR : ∀ᵐ x, R < ‖x‖ → (f : E → ℂ) x = 0) (hgR : ∀ᵐ x, R < ‖x‖ → (g : E → ℂ) x = 0)
    (hfg : f ≠ 0 ∨ g ≠ 0) :
    ¬∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T, IsSourceSolution p T u v) ∧
      ∀ t, 0 ≤ t → ∀ᵐ x, R + t < ‖x‖ → (u t : E → ℂ) x = 0 := by
  sorry

/-- **Blow-up at the Strauss exponent in four or more dimensions** (§10.3). For `d ≥ 4` and
`p = p₀(d)`, the conclusion of §10.2 holds. -/
theorem not_exists_isSourceSolution_of_straussExponent (hd : 4 ≤ finrank ℝ E) {R : ℝ}
    {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤)
    (hf₀ : ∀ᵐ x, 0 ≤ (f : E → ℂ) x) (hg₀ : ∀ᵐ x, 0 ≤ (g : E → ℂ) x)
    (hfR : ∀ᵐ x, R < ‖x‖ → (f : E → ℂ) x = 0) (hgR : ∀ᵐ x, R < ‖x‖ → (g : E → ℂ) x = 0)
    (hfg : f ≠ 0 ∨ g ≠ 0) :
    ¬∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T, IsSourceSolution (straussExponent E) T u v) ∧
      ∀ t, 0 ≤ t → ∀ᵐ x, R + t < ‖x‖ → (u t : E → ℂ) x = 0 := by
  sorry

/-- **Schaeffer's theorem** (§10.3). In two and three dimensions and for `p = p₀(d)`, smooth
compactly supported data with `∫ g > 0` have no global `C²` solution of `Pu = |u|^p`. -/
theorem not_exists_isClassicalSolution_of_straussExponent
    (hd : finrank ℝ E = 2 ∨ finrank ℝ E = 3) {f g : E → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f) (hgc : HasCompactSupport g)
    (hg₀ : 0 < ∫ x, g x) :
    ¬∃ u : ℝ → E → ℝ, IsClassicalSolution 0 (fun z _ _ ↦ |z| ^ straussExponent E) u ∧
      u 0 = f ∧ ∀ x, deriv (fun s ↦ u s x) 0 = g x := by
  sorry

/-- **Unique global solutions in one dimension** (§10.4). For `d = 1`, `m ≥ 0` and every `p > 1`,
data in `H¹ × L²` have a unique global energy solution of the defocusing equation, which conserves
the energy. -/
theorem existsUnique_global_isNLWSolution_of_finrank_eq_one (hd : finrank ℝ E = 1) {m p : ℝ}
    (hm : 0 ≤ m) (hp : 1 < p) {f g : Lp ℂ 2 (volume : Measure E)} (hf : gradientNormSq f ≠ ⊤) :
    ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      (∀ T, IsNLWSolution 1 m p T u v) ∧
      (∀ t, 0 ≤ t → energy 1 m p (u t) (v t) = energy 1 m p f g) ∧
      ∀ (T : ℝ) (u' v' : ℝ → Lp ℂ 2 (volume : Measure E)),
        IsNLWSolution 1 m p T u' v' → u' 0 = f → v' 0 = g → EqOn u' u (Ico 0 T) := by
  sorry

/-- **Kato's blow-up theorem in one dimension** (§10.4). For `d = 1` and every `q > 1`, smooth
compactly supported data with `∫ g > 0` have no global `C²` solution of `Pu = |u|^q`. -/
theorem not_exists_isClassicalSolution_of_finrank_eq_one (hd : finrank ℝ E = 1) {q : ℝ}
    (hq : 1 < q) {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hfc : HasCompactSupport f) (hgc : HasCompactSupport g) (hg₀ : 0 < ∫ x, g x) :
    ¬∃ u : ℝ → E → ℝ, IsClassicalSolution 0 (fun z _ _ ↦ |z| ^ q) u ∧ u 0 = f ∧
      ∀ x, deriv (fun s ↦ u s x) 0 = g x := by
  sorry

/-! ## Layer 11: small-data global existence above the Strauss exponent -/

/-- **Glassey's theorem** (§11.1). In two dimensions and for `p > p₀(2) = (3 + √17)/2`, smooth
compactly supported data `(εf, εg)` have global `C²` solutions of `Pu = |u|^p` for every small
`ε > 0`. -/
theorem exists_isClassicalSolution_of_straussExponent_lt (hd : finrank ℝ E = 2) {p : ℝ}
    (hp : straussExponent E < p) {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hfc : HasCompactSupport f) (hgc : HasCompactSupport g) :
    HasSmallDataSolutions 2 0 (fun z _ _ ↦ |z| ^ p) f g := by
  sorry

/-- `u` is a **weak solution** of `Pu = F(u)` on `[0, T)` with data `(f, g)` (§11.3): `u` and
`F(u)` are locally integrable on `[0, T) × E`, and for every smooth compactly supported `φ` on
`ℝ × E` whose support lies in `{t < T}`,
`∫∫_{t ≥ 0} u (∂ₜ²φ - Δφ) = ∫∫_{t ≥ 0} F(u) φ + ∫ g φ(0, ·) - ∫ f ∂ₜφ(0, ·)`. -/
def IsWeakSolution (F : ℝ → ℝ) (T : ℝ) (f g : E → ℝ) (u : ℝ → E → ℝ) : Prop :=
  LocallyIntegrableOn (Function.uncurry u) (Ico (0 : ℝ) T ×ˢ (univ : Set E)) ∧
  LocallyIntegrableOn (fun z : ℝ × E ↦ F (Function.uncurry u z))
    (Ico (0 : ℝ) T ×ˢ (univ : Set E)) ∧
  ∀ φ : ℝ × E → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ → (∀ z ∈ tsupport φ, z.1 < T) →
    ∫ z in Ici (0 : ℝ) ×ˢ (univ : Set E), Function.uncurry u z *
        (deriv (deriv fun s ↦ φ (s, z.2)) z.1 - Δ (fun y ↦ φ (z.1, y)) z.2) =
      (∫ z in Ici (0 : ℝ) ×ˢ (univ : Set E), F (Function.uncurry u z) * φ z) +
        (∫ x, g x * φ (0, x)) - ∫ x, f x * deriv (fun s ↦ φ (s, x)) 0

/-- **Georgiev, Lindblad and Sogge's theorem** (§11.3). For `d ≥ 3` and
`p₀(d) < p ≤ (d + 3)/(d - 1)`, smooth compactly supported data `(εf, εg)` have, for every small
`ε > 0`, a global weak solution of `Pu = |u|^p` with `u ∈ L^{p+1}([0, ∞) × E)`. -/
theorem exists_isWeakSolution_of_straussExponent_lt (hd : 3 ≤ finrank ℝ E) {p : ℝ}
    (hp : straussExponent E < p) (hpc : p ≤ (finrank ℝ E + 3) / (finrank ℝ E - 1))
    {f g : E → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) :
    ∃ ε₀ > 0, ∀ ε ∈ Ioo 0 ε₀, ∃ u : ℝ → E → ℝ,
      (∀ T, IsWeakSolution (fun s ↦ |s| ^ p) T (ε • f) (ε • g) u) ∧
      ∫⁻ z in Ici (0 : ℝ) ×ˢ (univ : Set E), ‖Function.uncurry u z‖ₑ ^ (p + 1) < ⊤ := by
  sorry

end TauCetiRoadmap.SemilinearWaveEquations
