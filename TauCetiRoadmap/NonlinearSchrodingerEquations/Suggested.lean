module

public import Mathlib

/-!
# Nonlinear Schrödinger equations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and each with `sorry`, the headline theorems of the roadmap, with the few definitions their
statements need. Everything else the roadmap plans, including every API bullet and every Check,
lives in the README.

The conventions are the README's. `E` is a finite-dimensional real inner product space of
dimension `d ≥ 1` with Lebesgue measure, and the Fourier transform is Mathlib's
`𝓕 f (ξ) = ∫ exp(-2πi⟪x, ξ⟫) f(x) dx`, so `Δ` has symbol `-4π²‖ξ‖²` and `e^{itΔ}` has symbol
`exp(-4π² i t ‖ξ‖²)`. The equation is `i ∂ₜu + Δu = μ |u|^α u` with `α > 0`; `μ = 1` is the
defocusing case and `μ = -1` the focusing case. Solutions are forward in time: an `L²`-valued
curve on `[0, T)` that is continuous, lies in `L^q_loc([0, T); L^{α+2})` for the Strichartz
exponent `q = 4(α + 2)/(dα)` of `r = α + 2`, and satisfies the equation against Schwartz test
functions (`IsNLSSolution`). Kinetic energy, momentum and the Sobolev norms are computed through
the `L²` Fourier transform, the variance in physical space.

Stated here:
- Tsutsumi's `L²` theory for `dα < 4`, with global existence, conservation of mass and continuous
  dependence (§4.1);
- the mass-critical `L²` theory with its blow-up criterion, and small-data global existence and
  scattering there (§4.2);
- local well-posedness in `H¹` for `(d - 2)α < 4`, with the blow-up alternative and conservation of
  mass and energy, unconditional uniqueness and continuous dependence (§5.1–§5.3);
- local well-posedness in `H^s` with the blow-up alternative (§6.1);
- conservation of momentum (§7.1);
- global existence in the defocusing case and in the focusing case below the mass-critical power
  (§8.1);
- the virial identity and Glassey's blow-up theorem (§9.1–§9.2);
- small-data global existence and scattering in `H¹` (§10.1);
- scattering in `Σ` for the defocusing equation above the Strauss exponent (§10.3).

Every headline theorem of the README is stated.
-/

@[expose] public section

open MeasureTheory Real FourierTransform Module Set Filter Topology
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform Laplacian

noncomputable section

namespace TauCetiRoadmap.NonlinearSchrodingerEquations

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: the equation and its solutions -/

/-- The **power nonlinearity** `g(z) = μ |z|^α z` (§1.1). -/
def powerNonlinearity (μ α : ℝ) (z : ℂ) : ℂ :=
  ((μ * ‖z‖ ^ α : ℝ) : ℂ) * z

variable (E) in
/-- The **Strichartz time exponent** `q = 4(α + 2)/(dα)` of the space exponent `r = α + 2`, so that
`2/q + d/r = d/2` (§1.2). -/
def strichartzExponent (α : ℝ) : ℝ :=
  4 * (α + 2) / (finrank ℝ E * α)

/-- `u` **solves** `i ∂ₜu + Δu = μ |u|^α u` **on `[0, T)`** (§1.2): `u` is continuous from `[0, T)`
to `L²`, lies in `L^q(0, T'; L^{α+2})` for every `T' < T` with `q` the Strichartz exponent of
`α + 2`, and for every Schwartz `φ` and `t ∈ [0, T)`,
`⟪φ, u(t)⟫ = ⟪φ, u(0)⟫ + i (∫₀ᵗ ⟪Δφ, u(s)⟫ ds - ∫₀ᵗ ∫ conj(φ) μ|u(s)|^α u(s) dx ds)`. -/
def IsNLSSolution (μ α T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ContinuousOn u (Ico 0 T) ∧
  (∀ T' < T, ∫⁻ t in Ico 0 T', (∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (α + 2)) ^
      (strichartzExponent E α / (α + 2)) < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ Ico 0 T,
    ⟪φ.toLp 2, u t⟫_ℂ = ⟪φ.toLp 2, u 0⟫_ℂ + Complex.I *
      ((∫ s in Ioc 0 t, ⟪(Δ φ).toLp 2, u s⟫_ℂ) -
        ∫ s in Ioc 0 t, ∫ x, (starRingEnd ℂ) (φ x) * powerNonlinearity μ α ((u s : E → ℂ) x))

/-- The **mass** `M(f) = ‖f‖₂²` (§1.1). -/
def mass (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ‖f‖ ^ 2

/-- The **kinetic energy** `‖∇f‖₂² = ∫ (2π‖ξ‖)² |𝓕 f(ξ)|² dξ`, finite exactly on `H¹` (§1.1). -/
def kineticEnergy (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * π * ‖ξ‖) ^ 2) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The **potential term** `∫ |f|^{α+2}` (§1.1). -/
def potentialEnergy (α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ∫ x, ‖(f : E → ℂ) x‖ ^ (α + 2)

/-- The **energy** `E(f) = ½ ‖∇f‖₂² + μ/(α + 2) ∫ |f|^{α+2}` (§1.1). -/
def energy (μ α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  (kineticEnergy f).toReal / 2 + μ / (α + 2) * potentialEnergy α f

/-- The **momentum** `P(f) = Im ∫ conj(f) ∇f = ∫ 2π |𝓕 f(ξ)|² ξ dξ` (§1.1). -/
def momentum (f : Lp ℂ 2 (volume : Measure E)) : E :=
  ∫ ξ, (2 * π * ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ ^ 2) • ξ

/-- The **variance** `∫ ‖x‖² |f(x)|² dx`, finite exactly when `|x| f ∈ L²` (§1.1). -/
def variance (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ x, ‖x‖ₑ ^ 2 * ‖(f : E → ℂ) x‖ₑ ^ 2

/-- The square of the **Sobolev norm** `‖f‖²_{H^s} = ∫ (1 + ‖ξ‖²)^s |𝓕 f(ξ)|² dξ`, Mathlib's
`MemSobolev s 2` normalization (§1.1). -/
def sobolevNormSq (s : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((1 + ‖ξ‖ ^ 2) ^ s) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The square of the `H¹` distance `‖f - g‖₂² + ‖∇(f - g)‖₂²` (§1.1). -/
def h1DistSq (f g : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ‖f - g‖ₑ ^ 2 + kineticEnergy (f - g)

/-- The **profile** `𝓕(e^{-itΔ} f)(ξ) = exp(4π² i t ‖ξ‖²) 𝓕 f(ξ)` in Fourier variables, whose
convergence as `t → ∞` is scattering (§1.3). -/
def fourierProfile (t : ℝ) (f : Lp ℂ 2 (volume : Measure E)) (ξ : E) : ℂ :=
  Complex.exp (((4 * π ^ 2 * t * ‖ξ‖ ^ 2 : ℝ) : ℂ) * Complex.I) *
    ((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ

/-! ## Layer 4: the `L²` theory -/

/-- **Tsutsumi's theorem** (§4.1). For `dα < 4` every `u₀ ∈ L²` has a unique global solution in
`C([0, ∞); L²) ∩ L^q_loc L^{α+2}`, and it conserves mass. -/
theorem existsUnique_isNLSSolution_of_mul_lt_four [Nontrivial E] (μ : ℝ) {α : ℝ} (hα : 0 < α)
    (hαd : finrank ℝ E * α < 4) (u₀ : Lp ℂ 2 (volume : Measure E)) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ (∀ T, IsNLSSolution μ α T u) ∧
      (∀ t, 0 ≤ t → mass (u t) = mass u₀) ∧
      ∀ (T : ℝ) (v : ℝ → Lp ℂ 2 (volume : Measure E)), IsNLSSolution μ α T v → v 0 = u₀ →
        EqOn v u (Ico 0 T) := by
  sorry

/-- **Continuous dependence in `L²`** (§4.1). For `dα < 4`, if the data of global solutions `uₙ`
converge in `L²` to the data of a global solution `v`, then `uₙ → v` in `L²` uniformly on every
`[0, T]`. -/
theorem tendsto_iSup_enorm_sub_of_mul_lt_four [Nontrivial E] (μ : ℝ) {α : ℝ} (hα : 0 < α)
    (hαd : finrank ℝ E * α < 4) {u : ℕ → ℝ → Lp ℂ 2 (volume : Measure E)}
    {v : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : ∀ n T, IsNLSSolution μ α T (u n))
    (hv : ∀ T, IsNLSSolution μ α T v) (h0 : Tendsto (fun n ↦ u n 0) atTop (𝓝 (v 0))) (T : ℝ) :
    Tendsto (fun n ↦ ⨆ t ∈ Icc 0 T, ‖u n t - v t‖ₑ) atTop (𝓝 0) := by
  sorry

/-- **The mass-critical `L²` theory** (§4.2). At `dα = 4` every `u₀ ∈ L²` has a maximal solution
on `[0, T_max)`, unique in the Strichartz class, conserving mass; if `T_max < ∞`, the space-time
norm `‖u‖_{L^{2+4/d}([0, T_max) × E)}` is infinite. -/
theorem exists_maximal_isNLSSolution_of_mul_eq_four [Nontrivial E] (μ : ℝ)
    (u₀ : Lp ℂ 2 (volume : Measure E)) :
    ∃ Tmax : ℝ≥0∞, 0 < Tmax ∧ ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
      (∀ T : ℝ, ENNReal.ofReal T < Tmax → IsNLSSolution μ (4 / finrank ℝ E) T u) ∧
      (∀ t, 0 ≤ t → ENNReal.ofReal t < Tmax → mass (u t) = mass u₀) ∧
      (∀ (T : ℝ) (v : ℝ → Lp ℂ 2 (volume : Measure E)), ENNReal.ofReal T ≤ Tmax →
        IsNLSSolution μ (4 / finrank ℝ E) T v → v 0 = u₀ → EqOn v u (Ico 0 T)) ∧
      (Tmax ≠ ⊤ → ∫⁻ t in Ico 0 Tmax.toReal,
        ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (2 + 4 / finrank ℝ E : ℝ) = ⊤) := by
  sorry

/-- **Small-data scattering at the mass-critical power** (§4.2). At `dα = 4` there is `ε > 0` such
that every `u₀` with `‖u₀‖₂² < ε` has a global solution with finite `L^{2+4/d}` space-time norm on
`[0, ∞) × E`, which scatters in `L²`: `e^{-itΔ} u(t)` converges in `L²` as `t → ∞`. -/
theorem exists_isNLSSolution_tendsto_of_mass_lt [Nontrivial E] (μ : ℝ) :
    ∃ ε > 0, ∀ u₀ : Lp ℂ 2 (volume : Measure E), mass u₀ < ε →
      ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
        (∀ T, IsNLSSolution μ (4 / finrank ℝ E) T u) ∧
        ∫⁻ t in Ici 0, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (2 + 4 / finrank ℝ E : ℝ) < ⊤ ∧
        ∃ g : Lp ℂ 2 (volume : Measure E), Tendsto (fun t ↦ ∫⁻ ξ, ‖fourierProfile t (u t) ξ -
          ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2) atTop (𝓝 0) := by
  sorry

/-! ## Layer 5: the `H¹` theory -/

/-- **Local well-posedness in `H¹`** (§5.1). For `(d - 2)α < 4` every `u₀ ∈ H¹` has a maximal
solution on `[0, T_max)` that is continuous into `H¹` and conserves mass and energy; if
`T_max < ∞`, then `‖∇u(t)‖₂ → ∞` as `t → T_max`. -/
theorem exists_maximal_isNLSSolution_of_kineticEnergy_ne_top [Nontrivial E] (μ : ℝ) {α : ℝ}
    (hα : 0 < α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : kineticEnergy u₀ ≠ ⊤) :
    ∃ Tmax : ℝ≥0∞, 0 < Tmax ∧ ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
      (∀ T : ℝ, ENNReal.ofReal T < Tmax → IsNLSSolution μ α T u) ∧
      (∀ t, 0 ≤ t → ENNReal.ofReal t < Tmax → kineticEnergy (u t) ≠ ⊤ ∧
        mass (u t) = mass u₀ ∧ energy μ α (u t) = energy μ α u₀) ∧
      ContinuousOn (fun t ↦ kineticEnergy (u t)) {t | 0 ≤ t ∧ ENNReal.ofReal t < Tmax} ∧
      (Tmax ≠ ⊤ → Tendsto (fun t ↦ kineticEnergy (u t)) (𝓝[<] Tmax.toReal) (𝓝 ⊤)) := by
  sorry

/-- **Unconditional uniqueness in `H¹`** (§5.2). For `(d - 2)α < 4`, two solutions on `[0, T)`
with the same initial value that are bounded in `H¹` on each `[0, T']`, `T' < T`, coincide. -/
theorem eqOn_of_isNLSSolution_of_kineticEnergy_le [Nontrivial E] {μ α T : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLSSolution μ α T u) (hv : IsNLSSolution μ α T v) (h0 : u 0 = v 0)
    (hbd : ∀ T' < T, ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ t ∈ Icc 0 T', kineticEnergy (u t) ≤ C ∧ kineticEnergy (v t) ≤ C) :
    EqOn u v (Ico 0 T) := by
  sorry

/-- **Continuous dependence in `H¹`** (§5.3). Let `u` be a solution on `[0, T)` continuous into
`H¹` and `T₁ < T`. If `u₀ₙ → u(0)` in `H¹`, then for large `n` the solutions from `u₀ₙ` exist on
`[0, T₁)` and converge to `u` in `H¹` uniformly on `[0, T₁)`. -/
theorem exists_tendsto_h1DistSq_of_tendsto [Nontrivial E] {μ α T T₁ : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLSSolution μ α T u) (hk : ∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤)
    (hkc : ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ico 0 T)) (hT₁ : T₁ < T)
    {u₀s : ℕ → Lp ℂ 2 (volume : Measure E)}
    (hconv : Tendsto (fun n ↦ h1DistSq (u₀s n) (u 0)) atTop (𝓝 0)) :
    ∃ v : ℕ → ℝ → Lp ℂ 2 (volume : Measure E),
      (∀ᶠ n in atTop, IsNLSSolution μ α T₁ (v n) ∧ v n 0 = u₀s n ∧
        ∀ t ∈ Ico 0 T₁, kineticEnergy (v n t) ≠ ⊤) ∧
      Tendsto (fun n ↦ ⨆ t ∈ Ico 0 T₁, h1DistSq (v n t) (u t)) atTop (𝓝 0) := by
  sorry

/-! ## Layer 6: the `H^s` theory -/

/-- **Local well-posedness in `H^s`** (§6.1). For `0 < s < d/2` and `(d - 2s)α < 4`, and, when `α`
is not an even integer, `⌈s⌉ - 1 < α`, every `u₀ ∈ H^s` has a maximal solution on `[0, T_max)`
continuous into `H^s`; if `T_max < ∞`, then `‖u(t)‖_{H^s} → ∞` as `t → T_max`. The uniqueness class
of §6.1 is a Besov space, which Mathlib does not have, so uniqueness is not stated here. -/
theorem exists_maximal_isNLSSolution_of_sobolevNormSq_ne_top [Nontrivial E] (μ : ℝ) {α s : ℝ}
    (hα : 0 < α) (hs : 0 < s) (hsd : 2 * s < finrank ℝ E)
    (hαs : ((finrank ℝ E : ℝ) - 2 * s) * α < 4)
    (hreg : (∃ k : ℕ, α = 2 * k) ∨ ((⌈s⌉ : ℝ) - 1 < α)) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : sobolevNormSq s u₀ ≠ ⊤) :
    ∃ Tmax : ℝ≥0∞, 0 < Tmax ∧ ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
      (∀ T : ℝ, ENNReal.ofReal T < Tmax → IsNLSSolution μ α T u) ∧
      (∀ t, 0 ≤ t → ENNReal.ofReal t < Tmax → sobolevNormSq s (u t) ≠ ⊤) ∧
      ContinuousOn (fun t ↦ sobolevNormSq s (u t)) {t | 0 ≤ t ∧ ENNReal.ofReal t < Tmax} ∧
      (Tmax ≠ ⊤ → Tendsto (fun t ↦ sobolevNormSq s (u t)) (𝓝[<] Tmax.toReal) (𝓝 ⊤)) := by
  sorry

/-! ## Layer 7: conservation of momentum -/

/-- **Conservation of momentum** (§7.1) for solutions continuous into `H¹`. -/
theorem momentum_eq_of_isNLSSolution [Nontrivial E] {μ α T : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLSSolution μ α T u) (hk : ∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤)
    (hkc : ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ico 0 T)) :
    ∀ t ∈ Ico 0 T, momentum (u t) = momentum (u 0) := by
  sorry

/-! ## Layer 8: global existence -/

/-- **Global existence in the defocusing case** (§8.1). For `μ = 1` and `(d - 2)α < 4` the
solution from `u₀ ∈ H¹` is global and `‖∇u(t)‖₂² ≤ 2E(u₀)`. -/
theorem exists_global_isNLSSolution_of_defocusing [Nontrivial E] {α : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : kineticEnergy u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ (∀ T, IsNLSSolution 1 α T u) ∧
      ∀ t, 0 ≤ t → kineticEnergy (u t) ≤ ENNReal.ofReal (2 * energy 1 α u₀) ∧
        mass (u t) = mass u₀ ∧ energy 1 α (u t) = energy 1 α u₀ := by
  sorry

/-- **Global existence in the focusing case below the mass-critical power** (§8.1). For `μ = -1`
and `dα < 4` the solution from `u₀ ∈ H¹` is global and bounded in `H¹`. -/
theorem exists_global_isNLSSolution_of_focusing [Nontrivial E] {α : ℝ} (hα : 0 < α)
    (hαd : finrank ℝ E * α < 4) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : kineticEnergy u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ (∀ T, IsNLSSolution (-1) α T u) ∧
      ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t, 0 ≤ t → kineticEnergy (u t) ≤ C ∧
        mass (u t) = mass u₀ ∧ energy (-1) α (u t) = energy (-1) α u₀ := by
  sorry

/-! ## Layer 9: the virial identity and blow-up -/

/-- **The virial identity** (§9.1). For a solution continuous into `H¹` with `|x| u(0) ∈ L²`, the
variance `V(t) = ∫ ‖x‖² |u(t)|²` stays finite and is twice differentiable on `(0, T)` with
`V'' = 8 ‖∇u‖₂² + 4dα/(α + 2) μ ∫ |u|^{α+2}`. -/
theorem exists_hasDerivAt_variance [Nontrivial E] {μ α T : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsNLSSolution μ α T u) (hk : ∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤)
    (hkc : ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ico 0 T)) (hV : variance (u 0) ≠ ⊤) :
    (∀ t ∈ Ico 0 T, variance (u t) ≠ ⊤) ∧ ∃ V' : ℝ → ℝ, ∀ t ∈ Ioo 0 T,
      HasDerivAt (fun s ↦ (variance (u s)).toReal) (V' t) t ∧
      HasDerivAt V' (8 * (kineticEnergy (u t)).toReal +
        4 * finrank ℝ E * α / (α + 2) * μ * potentialEnergy α (u t)) t := by
  sorry

/-- **Glassey's blow-up theorem** (§9.2). In the focusing case `μ = -1` with `4 ≤ dα` and
`(d - 2)α < 4`, if `u₀ ∈ H¹`, `|x| u₀ ∈ L²` and `E(u₀) < 0`, then no solution from `u₀` that is
continuous into `H¹` exists beyond a finite time `T₀`. -/
theorem exists_forall_isNLSSolution_le_of_energy_neg [Nontrivial E] {α : ℝ}
    (hα : 4 ≤ finrank ℝ E * α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4)
    {u₀ : Lp ℂ 2 (volume : Measure E)} (hk : kineticEnergy u₀ ≠ ⊤) (hV : variance u₀ ≠ ⊤)
    (hE : energy (-1) α u₀ < 0) :
    ∃ T₀ : ℝ, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)), IsNLSSolution (-1) α T u →
      u 0 = u₀ → (∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤) →
      ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ico 0 T) → T ≤ T₀ := by
  sorry

/-! ## Layer 10: scattering -/

/-- **Small-data global existence and scattering in `H¹`** (§10.1). For `4 ≤ dα` and
`(d - 2)α < 4` there is `ε > 0` such that every `u₀` with `‖u₀‖²_{H¹} < ε` has a global solution,
bounded in `H¹`, that scatters in `H¹`. -/
theorem exists_isNLSSolution_tendsto_of_h1_small [Nontrivial E] (μ : ℝ) {α : ℝ}
    (hα : 4 ≤ finrank ℝ E * α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) :
    ∃ ε > 0, ∀ u₀ : Lp ℂ 2 (volume : Measure E), ‖u₀‖ₑ ^ 2 + kineticEnergy u₀ < ε →
      ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ (∀ T, IsNLSSolution μ α T u) ∧
        (∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t, 0 ≤ t → kineticEnergy (u t) ≤ C) ∧
        ∃ g : Lp ℂ 2 (volume : Measure E), kineticEnergy g ≠ ⊤ ∧
          Tendsto (fun t ↦ ∫⁻ ξ, ENNReal.ofReal (1 + (2 * π * ‖ξ‖) ^ 2) *
            ‖fourierProfile t (u t) ξ - ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2)
            atTop (𝓝 0) := by
  sorry

/-- **Scattering in `Σ` for the defocusing equation** (§10.3). For `μ = 1` and
`α₀(d) < α < 4/(d - 2)`, with `α₀(d) = (2 - d + √(d² + 12d + 4))/(2d)` the Strauss exponent, the
solution from `u₀ ∈ Σ = {f ∈ H¹ : |x| f ∈ L²}` is global and continuous into `Σ`, and scatters in
`Σ`: the `L²` functions `w(t) = e^{-itΔ} u(t)`, described by their Fourier transforms, converge in
`Σ`. Continuity into `Σ` is stated, as for `H¹` elsewhere in this file, by the continuity of the
kinetic energy and the variance along the `L²`-continuous curve. -/
theorem exists_tendsto_sigma_of_defocusing [Nontrivial E] {α : ℝ}
    (hα₀ : (2 - finrank ℝ E + Real.sqrt ((finrank ℝ E : ℝ) ^ 2 + 12 * finrank ℝ E + 4)) /
      (2 * finrank ℝ E) < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hk : kineticEnergy u₀ ≠ ⊤) (hV : variance u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ (∀ T, IsNLSSolution 1 α T u) ∧
      (∀ t, 0 ≤ t → kineticEnergy (u t) ≠ ⊤ ∧ variance (u t) ≠ ⊤) ∧
      ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ici 0) ∧
      ContinuousOn (fun t ↦ variance (u t)) (Ici 0) ∧
      ∃ (g : Lp ℂ 2 (volume : Measure E)) (w : ℝ → Lp ℂ 2 (volume : Measure E)),
        kineticEnergy g ≠ ⊤ ∧ variance g ≠ ⊤ ∧
        (∀ t, ((𝓕 (w t) : Lp ℂ 2 (volume : Measure E)) : E → ℂ) =ᵐ[volume]
          fourierProfile t (u t)) ∧
        Tendsto (fun t ↦ ‖w t - g‖ₑ ^ 2 + kineticEnergy (w t - g) + variance (w t - g))
          atTop (𝓝 0) := by
  sorry

end TauCetiRoadmap.NonlinearSchrodingerEquations
