module

public import Mathlib
public import TauCeti.Analysis.ODE.Maximal
public import TauCeti.Probability.BrownianMotion.WienerMeasure
public import TauCeti.Probability.BrownianMotion.StrongMarkov

/-!
# Chordal Schramm–Loewner evolution

**This file is not the roadmap.** The README is the definitive specification.
These suggested interfaces illustrate the targets. Theorems with `sorry` are targets.
The chain records inverse maps at interior points. The pinned maximal solution
is evaluated backwards from the terminal point to obtain each such map.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal NNReal Classical

namespace TauCetiRoadmap.ChordalSchrammLoewnerEvolution

/-- §1.1. Continuous real drivers with the compact-open topology. -/
abbrev Driver := C(ℝ≥0, ℝ)

/-- §1.1. The ambient complex coordinates used for differentiation. -/
def halfPlane : Set ℂ := {z | 0 < z.im}

/-- §1.1. Extend the driver constantly to negative times. -/
def field (W : Driver) (p : ℝ × ℂ) : ℂ := 2 / (p.2 - W p.1.toNNReal)

/-- §1.1. Remove the singularity even when division is total. -/
def regular (W : Driver) : Set (ℝ × ℂ) := {p | p.2 ≠ (W p.1.toNNReal : ℂ)}

/-- §1.1. The supremum of an empty time set is zero. -/
def life (W : Driver) (z : ℂ) : ℝ≥0∞ :=
  ⨆ (t : ℝ≥0) (_ : (t : ℝ) ∈ TauCeti.odeMaximalInterval (field W) (regular W) 0 z),
    (t : ℝ≥0∞)

/-- §1.1. Forward map used only before the lifetime. -/
def g (W : Driver) (t : ℝ≥0) (z : ℂ) : ℂ :=
  TauCeti.odeMaximalSolution (field W) (regular W) 0 z t

/-- §1.1. Domain remaining at time t. -/
def domain (W : Driver) (t : ℝ≥0) : Set ℂ :=
  {z ∈ halfPlane | (t : ℝ≥0∞) < life W z}

/-- §1.1. Relative hull. -/
def hull (W : Driver) (t : ℝ≥0) : Set ℂ := halfPlane \ domain W t

theorem survives (W : Driver) (t : ℝ≥0) (z : ℂ) :
    (t : ℝ≥0∞) < life W z ↔
      (t : ℝ) ∈ TauCeti.odeMaximalInterval (field W) (regular W) 0 z := by sorry

theorem collision (W : Driver) (z : ℂ) (b : ℝ≥0) (hb : 0 < b) (h : life W z = b) :
    Tendsto (fun t => g W t z) (𝓝[<] b) (𝓝 (W b : ℂ)) := by sorry

theorem open_survival :
    IsOpen {p : Driver × ℝ≥0 × ℂ | (p.2.1 : ℝ≥0∞) < life p.1 p.2.2} := by sorry

/-- §1.2. Uncentered inverse, extended by zero outside the upper half-plane. -/
def invMap (W : Driver) (t : ℝ≥0) (z : ℂ) : ℂ :=
  if z ∈ halfPlane then TauCeti.odeMaximalSolution (field W) (regular W) t z 0 else 0

/-- §1.2. Inverse seen from the driver. -/
def centered (W : Driver) (t : ℝ≥0) (z : ℂ) := invMap W t (z + W t)

/-- §1.2. The vertical limit locally uniformly in time. -/
def IsTip (W : Driver) (γ : C(ℝ≥0, ℂ)) : Prop :=
  ∀ T : ℝ≥0, TendstoUniformlyOn (fun (y : ℝ) (t : ℝ≥0) => centered W t (y * Complex.I))
    γ (𝓝[>] 0) (Iic T)

theorem conformal (W : Driver) (t : ℝ≥0) :
    DifferentiableOn ℂ (g W t) (domain W t) ∧ DifferentiableOn ℂ (invMap W t) halfPlane ∧
    BijOn (g W t) (domain W t) halfPlane ∧ BijOn (invMap W t) halfPlane (domain W t) ∧
    LeftInvOn (invMap W t) (g W t) (domain W t) ∧ LeftInvOn (g W t) (invMap W t) halfPlane :=
  by sorry

theorem at_infinity (W : Driver) (T : ℝ≥0) :
    ∃ C R : ℝ, 0 < C ∧ 0 < R ∧ ∀ t : ℝ≥0, t ≤ T → ∀ z ∈ halfPlane, R ≤ ‖z‖ →
      z ∈ domain W t ∧ ‖g W t z - z - 2 * (t : ℝ) / z‖ ≤ C / ‖z‖ ^ 2 ∧
        ‖invMap W t z - z + 2 * (t : ℝ) / z‖ ≤ C / ‖z‖ ^ 2 := by sorry

/-- §1.3. Shift the time origin and put the driver back at zero. -/
def restart (W : Driver) (s : ℝ≥0) : Driver :=
  ⟨fun t => W (s + t) - W s, by fun_prop⟩

/-- §1.3. Divide lengths by a and speed up by a². -/
def rescale (a : ℝ≥0) (W : Driver) : Driver :=
  ⟨fun t => W (a ^ 2 * t) / (a : ℝ), by fun_prop⟩

theorem increment (W : Driver) (s t : ℝ≥0) :
    (fun z => g W s z - W s) '' (hull W (s + t) \ hull W s) =
      hull (restart W s) t := by sorry

theorem compose_centered (W : Driver) (s t : ℝ≥0) (z : ℂ) (hz : z ∈ halfPlane) :
    centered W (s + t) z = centered W s (centered (restart W s) t z) := by sorry

theorem dilate (W : Driver) (a : ℝ≥0) (ha : 0 < a) (t : ℝ≥0) :
    hull (rescale a W) t = (fun z : ℂ => z / (a : ℝ)) '' hull W (a ^ 2 * t) := by sorry

/-- §1.3. Check of the time and space conventions. -/
theorem vertical_slit (t : ℝ≥0) :
    hull 0 t = {z ∈ halfPlane | z.re = 0 ∧ z.im ≤ 2 * Real.sqrt t} ∧
    ∀ z ∈ domain 0 t, g 0 t z ^ 2 = z ^ 2 + 4 * (t : ℝ) := by sorry

theorem real_closure (W : Driver) (t : ℝ≥0) (ht : 0 < t) (x : ℝ) :
    (x : ℂ) ∈ closure (hull W t) ↔ life W x ≤ t := by sorry

/-- §2.1. Coordinate σ-algebra on observations of inverse maps. -/
abbrev Observations := ℝ≥0 → ℂ → ℂ

/-- §2.1. Observe all inverse maps through s, with a constant continuation. -/
def history (s : ℝ≥0) (W : Driver) : Observations := fun t => invMap W (min t s)

theorem joint_inverse :
    ContinuousOn (fun p : Driver × ℝ≥0 × ℂ => invMap p.1 p.2.1 p.2.2)
      {p | p.2.2 ∈ halfPlane} ∧ Measurable (invMap : Driver → Observations) := by sorry

theorem inverse_time (W : Driver) (t : ℝ≥0) (ht : 0 < t) (z : ℂ) (hz : z ∈ halfPlane) :
    HasDerivAt (fun r : ℝ => invMap W r.toNNReal z)
      (-2 * deriv (invMap W t) z / (z - W t)) (t : ℝ) := by sorry

theorem recover (s : ℝ≥0) :
    (∃ readAll : Observations → Driver, Measurable readAll ∧
      ∀ W : Driver, readAll (invMap W) = W) ∧
    ∃ readPast : Observations → Driver, Measurable readPast ∧
      ∀ W : Driver, W 0 = 0 → ∀ t : ℝ≥0, readPast (history s W) t = W (min t s) := by sorry

/-- §2.2. Law on the continuous driver space. -/
def sle (κ : ℝ) : Measure Driver :=
  TauCeti.wienerMeasure.map (fun W => Real.sqrt κ • W)

/-- §2.2. The canonical Brownian filtration on the underlying Wiener space. -/
def brownianFiltration : Filtration ℝ≥0 (inferInstance : MeasurableSpace Driver) :=
  Filtration.natural (fun (t : ℝ≥0) (W : Driver) => W t)
    (fun t => (show Continuous (fun W : Driver => W t) by fun_prop).stronglyMeasurable)

theorem symmetries (κ : ℝ) (hκ : 0 ≤ κ) (a : ℝ≥0) (ha : 0 < a) :
    (sle κ).map (rescale a) = sle κ ∧ (sle κ).map (fun W => -W) = sle κ := by sorry

theorem chain_symmetries (κ : ℝ) (hκ : 0 ≤ κ) (a : ℝ≥0) (ha : 0 < a) :
    (sle κ).map (fun W (t : ℝ≥0) (z : ℂ) => invMap W (a ^ 2 * t) ((a : ℝ) * z) / (a : ℝ)) =
      (sle κ).map invMap ∧
    (sle κ).map (fun W t z => -star (invMap W t (-star z))) = (sle κ).map invMap ∧
    (sle κ).map (fun W (t : ℝ≥0) => (fun z : ℂ => z / (a : ℝ)) '' hull W (a ^ 2 * t)) =
      (sle κ).map hull ∧
    (sle κ).map (fun W t => (fun z : ℂ => -star z) '' hull W t) = (sle κ).map hull := by
  sorry

theorem strong_restart (κ : ℝ) (hκ : 0 ≤ κ) {τ : Driver → WithTop ℝ≥0}
    (hτ : IsStoppingTime brownianFiltration τ)
    (hfin : ∀ᵐ W ∂TauCeti.wienerMeasure, τ W ≠ ⊤) :
    let future := fun W : Driver => invMap (restart (Real.sqrt κ • W) (τ W).untopA)
    HasLaw future ((sle κ).map invMap) TauCeti.wienerMeasure ∧
      Indep (MeasurableSpace.comap future inferInstance) hτ.measurableSpace
        TauCeti.wienerMeasure := by sorry

/-- §2.3. Domain Markov and scaling assumptions on the observed chains. -/
structure HasRestartScaling (P : Measure Driver) : Prop where
  start : ∀ᵐ W ∂P, W 0 = 0
  dilation : ∀ a : ℝ≥0, 0 < a → P.map (fun W => invMap (rescale a W)) = P.map invMap
  stationary : ∀ s : ℝ≥0, P.map (fun W => invMap (restart W s)) = P.map invMap
  independent : ∀ s : ℝ≥0, IndepFun (history s) (fun W => invMap (restart W s)) P

theorem schramm (P : Measure Driver) [IsProbabilityMeasure P] :
    HasRestartScaling P ↔ ∃! κ : ℝ, 0 ≤ κ ∧ P = sle κ := by sorry

/-- §3.1. Positive real gap before swallowing, zero from collision on. -/
def gap (x : ℝ) (W : Driver) (t : ℝ≥0) : ℝ :=
  if (t : ℝ≥0∞) < life W x then (g W t x).re - W t else 0

/-- §3.1. First exit of the positive gap from a compactly contained interval. -/
def exitTime (x a c : ℝ) (W : Driver) : ℝ≥0∞ :=
  ⨅ (t : ℝ≥0) (_ : gap x W t ∉ Ioo a c), (t : ℝ≥0∞)

/-- §3.1. Harmonic scale on the positive ray, including the logarithmic case. -/
def scaleFn (κ u : ℝ) : ℝ := if κ = 4 then Real.log u else u ^ (1 - 4/κ)

theorem gap_exit (κ x a c : ℝ) (hκ : 0 < κ) (ha : 0 < a) (hax : a < x) (hxc : x < c) :
    Measurable (exitTime x a c) ∧
    (∫⁻ W, exitTime x a c W ∂sle κ) ≤ ENNReal.ofReal (c^2 / (4 + κ)) ∧
    sle κ {W | exitTime x a c W ≠ ⊤ ∧ gap x W (exitTime x a c W).toNNReal = c} =
      ENNReal.ofReal ((scaleFn κ x - scaleFn κ a) / (scaleFn κ c - scaleFn κ a)) := by sorry

theorem mark_lifetime (κ x : ℝ) (hκ : 0 ≤ κ) (hx : x ≠ 0) :
    ∀ᵐ W ∂sle κ, (life W x = ⊤ ↔ κ ≤ 4) := by sorry

theorem which_side (κ x y : ℝ) (hκ : 4 < κ) (hx : 0 < x) (hy : 0 < y) :
    sle κ {W | life W x < life W (-y : ℝ)} =
      betaMeasure (1 - 4/κ) (1 - 4/κ) (Iic (y / (x + y))) := by sorry

/-- §4.1. Backward solution seen from the driver, for s ≤ t. -/
def reverseFlow (W : Driver) (t s : ℝ≥0) (z : ℂ) : ℂ :=
  TauCeti.odeMaximalSolution (field W) (regular W) t (z + W t) ((t - s : ℝ≥0) : ℝ) -
    W (t - s)

theorem reverse_equation (W : Driver) (t s : ℝ≥0) (hs : s ≤ t) (z : ℂ) (hz : z ∈ halfPlane) :
    reverseFlow W t s z = z + (W t : ℂ) - W (t - s) -
      (∫ v in (0 : ℝ)..(s : ℝ), (2 : ℂ) / reverseFlow W t v.toNNReal z) ∧
    deriv (reverseFlow W t t) z = deriv (centered W t) z := by
  sorry

/-- §4.1. End value for arbitrary initial driver position. -/
theorem reverse_end (W : Driver) (t : ℝ≥0) (z : ℂ) (hz : z ∈ halfPlane) :
    reverseFlow W t t z = centered W t z - W 0 := by
  have hz' : z + (W t : ℂ) ∈ halfPlane := by simpa [halfPlane] using hz
  simp [reverseFlow, centered, invMap, hz']

/-- §4.1. Optimizing exponent for the reverse flow. -/
def b (κ : ℝ) : ℝ := 4 / κ + 1 / 2

/-- §4.1. Power on the increasing height. -/
def zeta (κ : ℝ) : ℝ := b κ - κ * b κ ^ 2 / 8

/-- §4.1. Moment after using the deterministic derivative bound. -/
def power (κ : ℝ) : ℝ :=
  b κ * (1 + κ / 4) - κ * b κ ^ 2 / 8 + max (zeta κ) 0

/-- §4.1. Check of the threshold for summability. -/
theorem margin (κ : ℝ) (hκ : 0 < κ) :
    power κ + min (zeta κ) 0 - 2 = (κ - 8)^2 / (16 * κ) := by
  unfold power
  have he : max (zeta κ) 0 + min (zeta κ) 0 = zeta κ := by
    rw [max_add_min, add_zero]
  rw [add_assoc, he]
  unfold zeta b
  field_simp
  ring

theorem derivative_moment (κ : ℝ) (hκ : 0 < κ) (T : ℝ≥0) (A : ℝ) (hA : 0 ≤ A) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ≥0, t ≤ T → ∀ x y : ℝ, 0 < y → y ≤ 1 → |x| ≤ A * y →
      let X := fun W : Driver => ‖deriv (centered W t) (x + y * Complex.I)‖ ^ power κ
      Integrable X (sle κ) ∧ (∫ W, X W ∂sle κ) ≤ C * y ^ min (zeta κ) 0 := by sorry

theorem derivative_bound (κ : ℝ) (hκ : 0 < κ) (hne : κ ≠ 8) :
    ∃ α : ℝ, 0 < α ∧ α < 1 ∧ ∀ᵐ W ∂sle κ, ∀ T : ℝ≥0, ∃ C : ℝ, 0 < C ∧
      ∀ t : ℝ≥0, t ≤ T → ∀ y : ℝ, 0 < y → y ≤ 1 →
        ‖deriv (centered W t) (y * Complex.I)‖ ≤ C * y ^ (-α) := by sorry

theorem measurable_tip (κ : ℝ) (hκ : 0 ≤ κ) (hne : κ ≠ 8) :
    ∃ trace : Driver → C(ℝ≥0, ℂ), Measurable trace ∧ ∀ᵐ W ∂sle κ,
      trace W 0 = 0 ∧ IsTip W (trace W) := by sorry

/-- §5.1. The domain is the unbounded component of the complement in the half-plane. -/
def Generates (W : Driver) (γ : C(ℝ≥0, ℂ)) : Prop :=
  ∀ t : ℝ≥0, ∃ w ∈ domain W t,
    connectedComponentIn (halfPlane \ γ '' Iic t) w = domain W t

theorem short_semicircles (W : Driver) (T : ℝ≥0) (d : ℝ) (hd : 0 < d) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ ε : ℝ, 0 < ε → ε < δ → ∀ s : ℝ≥0, s ≤ T →
      ∃ ρ ∈ Ioo (ε^2) ε, ∀ z ∈ halfPlane, ∀ w ∈ halfPlane, ‖z‖ = ρ → ‖w‖ = ρ →
        dist (centered W s z) (centered W s w) < d := by sorry

theorem generation (W : Driver) (γ : C(ℝ≥0, ℂ)) (h : IsTip W γ) :
    Generates W γ := by sorry

/-- §5.2. Check combining the path and generation targets. -/
theorem continuous_trace (κ : ℝ) (hκ : 0 ≤ κ) (hne : κ ≠ 8) :
    ∃ trace : Driver → C(ℝ≥0, ℂ), Measurable trace ∧ ∀ᵐ W ∂sle κ,
      trace W 0 = 0 ∧ IsTip W (trace W) ∧ Generates W (trace W) := by
  obtain ⟨tr, hm, ht⟩ := measurable_tip κ hκ hne
  refine ⟨tr, hm, ?_⟩
  filter_upwards [ht] with W h
  exact ⟨h.1, h.2, generation W (tr W) h.2⟩

/-- §5.2. Change space and capacity time together. -/
def pathScale (a : ℝ≥0) (γ : C(ℝ≥0, ℂ)) : C(ℝ≥0, ℂ) :=
  ⟨fun t => γ (a^2 * t) / (a : ℝ), by fun_prop⟩

/-- §5.2. Reflection in the imaginary axis. -/
def reflectPath (γ : C(ℝ≥0, ℂ)) : C(ℝ≥0, ℂ) :=
  ⟨fun t => -star (γ t), by fun_prop⟩

theorem trace_symmetries (κ : ℝ) (hκ : 0 ≤ κ) (a : ℝ≥0) (ha : 0 < a)
    (tr : Driver → C(ℝ≥0, ℂ)) (hm : Measurable tr) (ht : ∀ᵐ W ∂sle κ, IsTip W (tr W)) :
    let μ := (sle κ).map tr
    μ.map (pathScale a) = μ ∧ μ.map reflectPath = μ := by sorry

theorem simple (κ : ℝ) (hκ : 0 ≤ κ) (hle : κ ≤ 4) :
    ∀ᵐ W ∂sle κ, ∀ γ : C(ℝ≥0, ℂ), IsTip W γ →
      Function.Injective γ ∧ (∀ t : ℝ≥0, 0 < t → γ t ∈ halfPlane) ∧
        ∀ t : ℝ≥0, hull W t = γ '' Ioc 0 t := by sorry

end TauCetiRoadmap.ChordalSchrammLoewnerEvolution
