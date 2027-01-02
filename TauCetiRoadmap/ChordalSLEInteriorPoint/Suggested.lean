module

public import Mathlib
public import TauCeti.Probability.Process.Filtration.AmbientNullAugmentation
public import TauCetiRoadmap.ChordalSchrammLoewnerEvolution.Suggested

/-!
# Chordal SLE at an interior point

**This file is not the roadmap.** The README is the definitive specification.
These interfaces use the chordal roadmap import to share its actual ODE lifetime,
normalization, path law and inverse maps. The filtered Brownian conditions
in `diffusion` are spelled out for the inverse clock since the stochastic
calculus prototype is a non-module file. Theorems with `sorry` are targets.
The four forward observations vanish outside the surviving domain.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal NNReal Classical
open TauCetiRoadmap.ChordalSchrammLoewnerEvolution

namespace TauCetiRoadmap.ChordalSLEInteriorPoint

/-- §1.1. Approach from below in physical time, allowing infinite lifetime. -/
def before (W : Driver) (z : ℂ) : Filter ℝ≥0 :=
  Filter.comap (fun t : ℝ≥0 => (t : ℝ≥0∞)) (𝓝[<] (life W z))

/-- §1.1. At infinite lifetime, approaching from below is ordinary divergence in time. -/
theorem before_top {W : Driver} {z : ℂ} (h : life W z = ⊤) :
    before W z = atTop := by
  rw [before, h]
  apply le_antisymm
  · apply tendsto_id'.mp
    rw [← ENNReal.tendsto_coe_nhds_top]
    exact tendsto_comap.mono_right nhdsWithin_le_nhds
  · apply Filter.map_le_iff_le_comap.mp
    apply tendsto_nhdsWithin_iff.mpr
    exact ⟨ENNReal.tendsto_coe_nhds_top.mpr tendsto_id, Eventually.of_forall fun _ =>
      ENNReal.coe_lt_top⟩

/-- §1.1. Centered forward image. -/
def imagePoint (W : Driver) (z : ℂ) (t : ℝ≥0) : ℂ :=
  if z ∈ domain W t then g W t z - W t else 0

/-- §1.1. Viewing angle. -/
def angle (W : Driver) (z : ℂ) (t : ℝ≥0) :=
  if z ∈ domain W t then (imagePoint W z t).arg else 0

/-- §1.1. Half the log loss of height. -/
def heightTime (W : Driver) (z : ℂ) (t : ℝ≥0) : ℝ :=
  if z ∈ domain W t then Real.log (z.im / (imagePoint W z t).im) / 2 else 0

/-- §1.1. Conformal radius, twice the image height divided by the derivative modulus. -/
def conformalRadius (W : Driver) (z : ℂ) (t : ℝ≥0) : ℝ :=
  if z ∈ domain W t then 2 * (imagePoint W z t).im / ‖deriv (g W t) z‖ else 0

/-- §1.1. Borel observations including the survival guards. -/
theorem observations :
    Measurable (fun p : Driver × ℂ × ℝ≥0 =>
      (imagePoint p.1 p.2.1 p.2.2, angle p.1 p.2.1 p.2.2,
       heightTime p.1 p.2.1 p.2.2, conformalRadius p.1 p.2.1 p.2.2)) := by sorry

/-- §1.1. Terminal conformal radius. -/
def lastRadius (W : Driver) (z : ℂ) : ℝ :=
  sInf (conformalRadius W z '' {t | (t : ℝ≥0∞) < life W z})

/-- §1.1. Derivatives in the original time. -/
theorem clock_rates (W : Driver) {z : ℂ} {t : ℝ≥0} (hz : z ∈ domain W t) :
    let Z := imagePoint W z t
    HasDerivWithinAt (fun u : ℝ => heightTime W z u.toNNReal) (‖Z‖ ^ 2)⁻¹ (Ici 0) t ∧
      HasDerivWithinAt (fun u : ℝ => Real.log (conformalRadius W z u.toNNReal))
        (-4 * (Z⁻¹).im ^ 2) (Ici 0) t := by sorry

/-- §1.1. A disk survives throughout the lifetime exactly when the limiting
radius is positive. -/
theorem radius_criterion (W : Driver) {z : ℂ} (hz : z ∈ halfPlane) :
    0 < lastRadius W z ↔
      ∃ δ : ℝ, 0 < δ ∧ ∀ t : ℝ≥0, (t : ℝ≥0∞) < life W z →
        Metric.ball z δ ⊆ domain W t := by sorry

/-- §1.2. Inverse half-log-height time after clock exhaustion, with an empty
infimum read as zero. The earlier localization uses extended stopping times. -/
def physicalTime (W : Driver) (z : ℂ) (s : ℝ≥0) : ℝ≥0 :=
  sInf {t : ℝ≥0 | (t : ℝ≥0∞) < life W z ∧ (s : ℝ) ≤ heightTime W z t}

/-- §2.1. Signed coordinate in the height clock. -/
def position (W : Driver) (z : ℂ) (s : ℝ≥0) : ℝ :=
  let Z := imagePoint W z (physicalTime W z s)
  Real.arsinh (Z.re / Z.im)

/-- §1.2. Every positive clock level is reached strictly before collision. -/
theorem clock_exhaustion (κ : ℝ) (hκ : 0 < κ) {z : ℂ} (hz : z ∈ halfPlane) :
    ∀ᵐ W ∂sle κ, Tendsto (heightTime W z) (before W z) atTop ∧
      Tendsto (physicalTime W z) atTop (before W z) ∧
      ∀ s : ℝ≥0, (physicalTime W z s : ℝ≥0∞) < life W z ∧
        heightTime W z (physicalTime W z s) = s := by sorry

/-- §2.1. Brownian increments are independent of the driver history stopped at
the inverse clock. The finite stopping times agree with the clock simultaneously. -/
theorem diffusion (κ : ℝ) (hκ : 0 < κ) {z : ℂ} (hz : z ∈ halfPlane) :
    let F := (Filtration.ambientNullAugmentation (sle κ) brownianFiltration).rightCont
    ∃ (G : Filtration ℝ≥0 (inferInstance : MeasurableSpace Driver)) (B : ℝ≥0 → Driver → ℝ)
      (τ : ℝ≥0 → Driver → ℝ≥0) (hτ : ∀ s, IsStoppingTime F (fun W => (τ s W : WithTop ℝ≥0))),
      Monotone τ ∧ (∀ᵐ W ∂sle κ, ∀ s, τ s W = physicalTime W z s) ∧
      (∀ s, G s = (hτ s).measurableSpace) ∧
      IsBrownianReal B (sle κ) ∧ StronglyAdapted G B ∧
      (∀ s t, s ≤ t → Indep (MeasurableSpace.comap (fun W => B t W - B s W)
        (borel ℝ)) (G s) (sle κ)) ∧
      StronglyAdapted G (fun s W => position W z s) ∧
      ∀ᵐ W ∂sle κ, Continuous (position W z) ∧ ∀ s : ℝ≥0,
        position W z s = Real.arsinh (z.re / z.im) + Real.sqrt κ * B s W +
          (4 - κ / 2) * ∫ u in (0 : ℝ)..(s : ℝ), Real.tanh (position W z u.toNNReal) := by
  sorry

/-- §2.1. Right side of the slit corresponds to angle tending to zero. -/
def toRight (W : Driver) (z : ℂ) : Prop := Tendsto (angle W z) (before W z) (𝓝 0)

/-- §2.1. Normalized scale integral, for 0 < κ < 8. -/
def passageProb (κ : ℝ) (z : ℂ) : ℝ :=
  let w := fun u : ℝ => (1 + u ^ 2) ^ (-4 / κ)
  (∫ u in Iic (z.re / z.im), w u) / (∫ u, w u)

/-- §2.1. Selection of one of two limiting angles. -/
theorem angle_law (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) {z : ℂ} (hz : z ∈ halfPlane) :
    MeasurableSet {W : Driver | toRight W z} ∧
    (∀ᵐ W ∂sle κ, toRight W z ∨ Tendsto (angle W z) (before W z) (𝓝 Real.pi)) ∧
    sle κ {W | toRight W z} = ENNReal.ofReal (passageProb κ z) := by sorry

/-- §2.1. Strict dependence on the ratio, invariant under positive dilations. -/
theorem passage_order (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) {z : ℂ} (hz : z ∈ halfPlane) :
    (∀ w ∈ halfPlane, passageProb κ z < passageProb κ w ↔ z.re / z.im < w.re / w.im) ∧
      ∀ a : ℝ, 0 < a → passageProb κ (a • z) = passageProb κ z := by sorry

/-- §2.1. Reflection swaps the two sides. -/
theorem reflected (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) {z : ℂ} (hz : z ∈ halfPlane) :
    passageProb κ (-star z) = 1 - passageProb κ z := by sorry

/-- §2.1. Check of the symmetric case using reflection. -/
theorem symmetric (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) :
    ∀ z ∈ halfPlane, z.re = 0 → passageProb κ z = 1 / 2 := by
  intro z hz h0
  have he : -star z = z := by apply Complex.ext <;> simp [h0]
  have h := reflected κ hκ hlt hz
  rw [he] at h
  linarith

/-- §2.2. The two thresholds concern different random variables. -/
theorem phases (κ : ℝ) (hκ : 0 < κ) {z : ℂ} (hz : z ∈ halfPlane) :
    ∀ᵐ W ∂sle κ, (life W z = ⊤ ↔ κ ≤ 4) ∧
      (0 < lastRadius W z ↔ κ < 8) ∧ 0 ≤ lastRadius W z := by sorry

/-- §2.2. Check the endpoint consumed by the field coupling. -/
theorem survives_four {z : ℂ} (hz : z ∈ halfPlane) :
    ∀ᵐ W ∂sle 4, life W z = ⊤ := by
  filter_upwards [phases 4 (by norm_num) hz] with W h
  exact h.1.mpr le_rfl

/-- §2.3. Elementary passage formula at four. -/
theorem prob_four {z : ℂ} (hz : z ∈ halfPlane) :
    passageProb 4 z = 1 - z.arg / Real.pi := by sorry

/-- §2.3. Logarithmic loss of conformal radius up to time t. -/
def angleClock (W : Driver) (z : ℂ) (t : ℝ≥0) : ℝ≥0 :=
  (Real.log (2 * z.im / conformalRadius W z t)).toNNReal

/-- §2.3. First time the shifted real path leaves the open angle interval. -/
def exitAngle (z : ℂ) (b : ℝ≥0 → ℝ) : ℝ≥0∞ :=
  ⨅ (s : ℝ≥0) (_ : z.arg + b s ∉ Ioo 0 Real.pi), (s : ℝ≥0∞)

/-- §2.3. Brownian angle clock at four, continued by fresh noise after exit. -/
theorem angle_four {z : ℂ} (hz : z ∈ halfPlane) :
    let P := (sle 4).prod (sle 1)
    ∃ B : ℝ≥0 → Driver × Driver → ℝ, IsBrownianReal B P ∧
      ∀ᵐ p ∂P,
        let A := (Real.log (2 * z.im / lastRadius p.1 z)).toNNReal
        Tendsto (angleClock p.1 z) atTop (𝓝 A) ∧
        exitAngle z (fun s => B s p) = A ∧
        (∀ t, angle p.1 z t = z.arg + B (angleClock p.1 z t) p) ∧
        ∀ s, B (A + s) p = B A p + p.2 s := by sorry

/-- §2.3. Laplace transform of log conformal radius loss. -/
theorem radius_four {z : ℂ} (hz : z ∈ halfPlane) {b : ℝ} (hb : 0 ≤ b) :
    (∫ W, (lastRadius W z / (2 * z.im)) ^ b ∂sle 4) =
      Real.cosh ((z.arg - Real.pi / 2) * Real.sqrt (2 * b)) /
        Real.cosh (Real.pi / 2 * Real.sqrt (2 * b)) := by sorry

/-- §3.1. Positive separation below eight and capture at the endpoint above
or at eight, whenever a trace is available. -/
theorem trace_phases (κ : ℝ) (hκ : 0 < κ) {z : ℂ} (hz : z ∈ halfPlane) :
    ∀ᵐ W ∂sle κ, ∀ γ : C(ℝ≥0, ℂ), IsTip W γ →
      ((κ < 8 → ∃ δ : ℝ, 0 < δ ∧ ∀ t, δ ≤ dist z (γ t)) ∧
       (8 ≤ κ → life W z ≠ ⊤ ∧ γ (life W z).toNNReal = z)) := by sorry

/-- §3.1. Area zero simultaneously over the whole trace. -/
theorem area_zero (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) :
    ∀ᵐ W ∂sle κ, ∀ γ : C(ℝ≥0, ℂ), IsTip W γ → volume (range γ) = 0 := by sorry

/-- §3.1. At and above eight every interior hull point is traced,
conditional only on existence of the generating tip. -/
theorem no_pockets (κ : ℝ) (hκ : 8 ≤ κ) :
    ∀ᵐ W ∂sle κ, ∀ γ : C(ℝ≥0, ℂ), IsTip W γ →
      ∀ t : ℝ≥0, hull W t = halfPlane ∩ (γ '' Iic t) := by sorry

/-- §3.1. Above eight a trace exists and is dense in the closed upper half-plane. -/
theorem dense_trace (κ : ℝ) (hκ : 8 < κ) :
    ∀ᵐ W ∂sle κ, ∃ γ : C(ℝ≥0, ℂ), IsTip W γ ∧
      closure (range γ) = {z : ℂ | 0 ≤ z.im} := by sorry

/-- §3.2. Continue the tip by a ray in the centered chart. -/
def ray (W : Driver) (t : ℝ≥0) (a : ℝ) : Set ℂ :=
  (fun r : ℝ => centered W t (r * Complex.exp (a * Complex.I))) '' Ioi 0

/-- §3.2. The ray actually starts at the tip and goes to infinity. -/
theorem ray_limits (W : Driver) (γ : C(ℝ≥0, ℂ)) (ht : IsTip W γ)
    (t : ℝ≥0) {a : ℝ} (ha : a ∈ Ioo 0 Real.pi) :
    let η := fun r : ℝ => centered W t (r * Complex.exp (a * Complex.I))
    Tendsto η (𝓝[>] 0) (𝓝 (γ t)) ∧ Tendsto (fun r => ‖η r‖) atTop atTop := by sorry

/-- §3.2. Test the component containing the positive end of the horizontal line
of height one. -/
def onRight (W : Driver) (γ : C(ℝ≥0, ℂ)) (z : ℂ) (a : ℝ) (t : ℝ≥0) : Prop :=
  ∀ᶠ R : ℝ in atTop, R + Complex.I ∈
    connectedComponentIn (halfPlane \ ((γ '' Iic t) ∪ ray W t a)) z

/-- §3.2. Exact finite-time side test before swallowing. -/
theorem side_iff (W : Driver) (γ : C(ℝ≥0, ℂ)) (ht : IsTip W γ)
    {z : ℂ} {t : ℝ≥0} (hz : z ∈ domain W t) {a : ℝ} (ha : a ∈ Ioo 0 Real.pi) :
    onRight W γ z a t ↔ angle W z t < a := by sorry

/-- §3.2. All directions in a compact interior set eventually give the same side. -/
theorem stable_side (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) {z : ℂ} (hz : z ∈ halfPlane) :
    ∀ᵐ W ∂sle κ, ∀ γ : C(ℝ≥0, ℂ), IsTip W γ →
      ∀ K : Set ℝ, IsCompact K → K ⊆ Ioo 0 Real.pi →
        ∀ᶠ t in before W z, ∀ a ∈ K, (onRight W γ z a t ↔ toRight W z) := by sorry

/-- §3.2. The vertical ray gives the hyperbolic geodesic toward infinity. -/
def passesLeft (W : Driver) (γ : C(ℝ≥0, ℂ)) (z : ℂ) : Prop :=
  ∀ᶠ t in before W z, onRight W γ z (Real.pi / 2) t

/-- §3.2. Schramm's probability for the stabilized side of a fixed interior point. -/
theorem passage (κ : ℝ) (hκ : 0 < κ) (hlt : κ < 8) {z : ℂ} (hz : z ∈ halfPlane)
    {tr : Driver → C(ℝ≥0, ℂ)}
    (ht : ∀ᵐ W ∂sle κ, IsTip W (tr W)) :
    NullMeasurableSet {W | passesLeft W (tr W) z} (sle κ) ∧
      sle κ {W | passesLeft W (tr W) z} = ENNReal.ofReal (passageProb κ z) ∧
      ∀ᵐ W ∂sle κ, (passesLeft W (tr W) z ↔ toRight W z) := by sorry

end TauCetiRoadmap.ChordalSLEInteriorPoint
