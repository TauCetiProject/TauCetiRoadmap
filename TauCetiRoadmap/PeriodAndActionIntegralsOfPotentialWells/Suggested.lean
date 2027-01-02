import Mathlib
import TauCeti.Geometry.Symplectic.Hamiltonian.CentralForce.Oscillation

/-!
# Period and action integrals of potential wells: suggested statements

The roadmap is `README.md`, and it is definitive. This file gives suggested Lean forms of the
statements that carry a Lean name there. It is not an exhaustive checklist: the other statements
of the README are targets as well.

`sublevelPowerIntegral` and `eWellPeriod` have values in `ℝ≥0∞` and are meaningful at every energy.
`wellPeriod` and `wellIntegral` are real Bochner integrals, with the value `0` where the integral
diverges. The two are compared by `ofReal_wellPeriod` where the period is finite. The three
declarations with a proof are interface lemmas, to be moved as they stand. The `#check` lines name
library results that the proof routes use; other results of Tau Ceti are named by module in the
README.
-/

open MeasureTheory Set Filter Topology
open scoped ENNReal

noncomputable section

namespace TauCetiRoadmap.PeriodAndActionIntegralsOfPotentialWells

/-! ## Layer 1: integrals over sublevel sets -/

section Sublevel

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- The sublevel power integral `Γ(α)⁻¹ ∫_{U < E} (E - U)^(α - 1) dμ`, with values in `[0, ∞]`. -/
def sublevelPowerIntegral (α : ℝ) (μ : Measure X) (U : X → ℝ) (E : ℝ) : ℝ≥0∞ :=
  ∫⁻ x in {x | U x < E}, ENNReal.ofReal ((E - U x) ^ (α - 1) / Real.Gamma α) ∂μ

/-- §1.1. The semigroup law. -/
theorem lintegral_sublevelPowerIntegral {α β : ℝ} (hα : 0 < α) (hβ : 0 < β) (μ : Measure X)
    [SFinite μ] {U : X → ℝ} (hU : Measurable U) (E : ℝ) :
    ∫⁻ s in Iio E,
        ENNReal.ofReal ((E - s) ^ (β - 1) / Real.Gamma β) * sublevelPowerIntegral α μ U s =
      sublevelPowerIntegral (α + β) μ U E := by
  sorry

#check @MeasureTheory.lintegral_lintegral_swap
#check @Complex.betaIntegral

/-- §1.1. Sublevel power integrals are lower semicontinuous in the energy. -/
theorem lowerSemicontinuous_sublevelPowerIntegral (α : ℝ) (μ : Measure X) {U : X → ℝ}
    (hU : Measurable U) : LowerSemicontinuous (sublevelPowerIntegral α μ U) := by
  sorry

#check @MeasureTheory.lintegral_liminf_le

/-- §1.2. The integrals of one order determine the measures of the sublevel sets. -/
theorem measure_sublevel_eq_of_sublevelPowerIntegral_eq {α c E₁ : ℝ} (hα : 0 < α)
    {μ : Measure X} {ν : Measure Y} {U : X → ℝ} {V : Y → ℝ} (hU : Measurable U)
    (hV : Measurable V) (hcU : ∀ x, c ≤ U x) (hcV : ∀ y, c ≤ V y)
    (hμ : ∀ z < E₁, μ {x | U x < z} ≠ ⊤) (hν : ∀ z < E₁, ν {y | V y < z} ≠ ⊤)
    (h : ∀ᵐ E ∂volume.restrict (Iio E₁),
      sublevelPowerIntegral α μ U E = sublevelPowerIntegral α ν V E)
    {z : ℝ} (hz : z ≤ E₁) : μ {x | U x < z} = ν {y | V y < z} := by
  sorry

#check @IntervalIntegrable.ae_hasDerivAt_integral
#check @MeasureTheory.Measure.withDensity

end Sublevel

/-! ## Layer 2: wells -/

/-- `U` has a well on the open interval `I` with bottom `x₀`. -/
structure IsWell (U : ℝ → ℝ) (I : Set ℝ) (x₀ : ℝ) : Prop where
  isOpen : IsOpen I
  ordConnected : I.OrdConnected
  mem : x₀ ∈ I
  continuousOn : ContinuousOn U I
  strictAntiOn : StrictAntiOn U (I ∩ Iic x₀)
  strictMonoOn : StrictMonoOn U (I ∩ Ici x₀)

/-- The energies above the bottom that the potential takes on both sides of the bottom. -/
def wellEnergies (U : ℝ → ℝ) (I : Set ℝ) (x₀ : ℝ) : Set ℝ :=
  {E | U x₀ < E ∧ (∃ l ∈ I, l < x₀ ∧ U l = E) ∧ ∃ r ∈ I, x₀ < r ∧ U r = E}

/-- The left turning point. -/
def turningLeft (U : ℝ → ℝ) (I : Set ℝ) (E : ℝ) : ℝ := sInf {x ∈ I | U x < E}

/-- The right turning point. -/
def turningRight (U : ℝ → ℝ) (I : Set ℝ) (E : ℝ) : ℝ := sSup {x ∈ I | U x < E}

/-- The extended period `√2 ∫_{U < E} dx / √(E - U)`, with values in `[0, ∞]`. -/
def eWellPeriod (U : ℝ → ℝ) (I : Set ℝ) (E : ℝ) : ℝ≥0∞ :=
  ∫⁻ x in {x ∈ I | U x < E}, ENNReal.ofReal (√2 / √(E - U x))

/-- The weighted time integral `√2 ∫_{U < E} f / √(E - U)`, a Bochner integral. -/
def wellIntegral (U : ℝ → ℝ) (I : Set ℝ) (f : ℝ → ℝ) (E : ℝ) : ℝ :=
  √2 * ∫ x in {x ∈ I | U x < E}, f x / √(E - U x)

/-- The period as a real number. It is `0` where `eWellPeriod` is infinite. -/
def wellPeriod (U : ℝ → ℝ) (I : Set ℝ) (E : ℝ) : ℝ := wellIntegral U I (fun _ => 1) E

/-- The action `2 ∫_{U < E} √(2(E - U))`. -/
def wellAction (U : ℝ → ℝ) (I : Set ℝ) (E : ℝ) : ℝ :=
  2 * ∫ x in {x ∈ I | U x < E}, √(2 * (E - U x))

variable {E : ℝ} {U : ℝ → ℝ} {I : Set ℝ} {x₀ : ℝ}

/-- §2.2. The extended period is the sublevel power integral of order one half. -/
theorem eWellPeriod_eq_sublevelPowerIntegral (hI : MeasurableSet I) :
    eWellPeriod U I E =
      ENNReal.ofReal √(2 * Real.pi) * sublevelPowerIntegral (1 / 2) (volume.restrict I) U E := by
  rw [eWellPeriod, sublevelPowerIntegral, Measure.restrict_restrict' hI,
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have hs : {x ∈ I | U x < E} = {x | U x < E} ∩ I := by ext; simp [and_comm]
  rw [hs]
  refine lintegral_congr fun x => ?_
  rw [← ENNReal.ofReal_mul (by positivity)]
  congr 1
  rw [Real.Gamma_one_half_eq, Real.sqrt_mul zero_le_two]
  have hπ : √Real.pi ≠ 0 := (Real.sqrt_pos.2 Real.pi_pos).ne'
  have h : (E - U x) ^ ((1 : ℝ) / 2 - 1) = (√(E - U x))⁻¹ := by
    rcases le_or_gt 0 (E - U x) with h | h
    · rw [Real.sqrt_eq_rpow, ← Real.rpow_neg h]
      norm_num
    · rw [Real.sqrt_eq_zero_of_nonpos h.le, inv_zero, Real.rpow_def_of_neg h,
        show ((1 : ℝ) / 2 - 1) * Real.pi = -(Real.pi / 2) by ring, Real.cos_neg,
        Real.cos_pi_div_two, mul_zero]
  rw [h]
  field_simp

/-- §2.2. The real period from the extended one, at every energy. -/
theorem wellPeriod_eq_toReal (hI : MeasurableSet I) (hU : ContinuousOn U I) :
    wellPeriod U I E = (eWellPeriod U I E).toReal := by
  have hm : AEMeasurable (fun x => √2 / √(E - U x)) (volume.restrict {x ∈ I | U x < E}) := by
    have : AEMeasurable U (volume.restrict I) := hU.aemeasurable hI
    have := this.mono_measure (Measure.restrict_mono (sep_subset I fun x => U x < E) le_rfl)
    fun_prop
  rw [wellPeriod, wellIntegral, ← integral_const_mul, eWellPeriod,
    ← integral_eq_lintegral_of_nonneg_ae (.of_forall fun x => by positivity)
      hm.aestronglyMeasurable]
  simp [div_eq_mul_inv]

/-- §2.2. Where the extended period is finite it is the real one. -/
theorem ofReal_wellPeriod (hI : MeasurableSet I) (hU : ContinuousOn U I)
    (h : eWellPeriod U I E ≠ ⊤) : ENNReal.ofReal (wellPeriod U I E) = eWellPeriod U I E := by
  rw [wellPeriod_eq_toReal hI hU, ENNReal.ofReal_toReal h]

/-- §2.2. The extended period is finite at a regular energy. -/
theorem eWellPeriod_ne_top (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀)
    (hl : deriv U (turningLeft U I E) ≠ 0) (hr : deriv U (turningRight U I E) ≠ 0) :
    eWellPeriod U I E ≠ ⊤ := by
  sorry

/-- §2.2. Differentiability in the energy. -/
theorem contDiffAt_wellIntegral (n : ℕ) (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀)
    (hUl : ContDiffAt ℝ (n + 1) U (turningLeft U I E))
    (hUr : ContDiffAt ℝ (n + 1) U (turningRight U I E)) {f : ℝ → ℝ} (hf : ContinuousOn f I)
    (hfl : ContDiffAt ℝ n f (turningLeft U I E)) (hfr : ContDiffAt ℝ n f (turningRight U I E))
    (hl : deriv U (turningLeft U I E) ≠ 0)
    (hr : deriv U (turningRight U I E) ≠ 0) :
    ContDiffAt ℝ n (wellIntegral U I f) E := by
  sorry

#check @ContDiffAt.toOpenPartialHomeomorph
#check @OpenPartialHomeomorph.analyticAt_symm
#check @intermediate_value_Icc
#check @MeasureTheory.integral_image_eq_integral_abs_deriv_smul
#check @ContDiffOn.parametric_integral
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le

/-- §2.2. Joint differentiability in the energy and a parameter. -/
theorem contDiffAt_wellIntegral_param (n : ℕ) {W F : ℝ → ℝ → ℝ} {b : ℝ → ℝ} {s : ℝ} {S : Set ℝ}
    (hS : IsOpen S) (hs : s ∈ S)
    (hW : ContDiffOn ℝ (n + 1) (fun q : ℝ × ℝ => W q.1 q.2) (S ×ˢ I))
    (hF : ContDiffOn ℝ n (fun q : ℝ × ℝ => F q.1 q.2) (S ×ˢ I))
    (hw : ∀ t ∈ S, IsWell (W t) I (b t)) (hE : E ∈ wellEnergies (W s) I (b s))
    (hl : deriv (W s) (turningLeft (W s) I E) ≠ 0)
    (hr : deriv (W s) (turningRight (W s) I E) ≠ 0) :
    ContDiffAt ℝ n (fun p : ℝ × ℝ => wellIntegral (W p.2) I (F p.2) p.1) (E, s) := by
  sorry

/-- §2.3. The derivative of the action is the period. -/
theorem hasDerivAt_wellAction (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀)
    (hUl : ContDiffAt ℝ 1 U (turningLeft U I E)) (hUr : ContDiffAt ℝ 1 U (turningRight U I E))
    (hl : deriv U (turningLeft U I E) ≠ 0)
    (hr : deriv U (turningRight U I E) ≠ 0) :
    HasDerivAt (wellAction U I) (wellPeriod U I E) E := by
  sorry

#check @MeasureTheory.Measure.prod_apply

/-- §2.3. The derivative of the action with respect to a parameter. -/
theorem hasDerivAt_wellAction_param {W : ℝ → ℝ → ℝ} {b : ℝ → ℝ} {s : ℝ}
    {S : Set ℝ} (hS : IsOpen S) (hs : s ∈ S)
    (hW : ContDiffOn ℝ 1 (fun q : ℝ × ℝ => W q.1 q.2) (S ×ˢ I))
    (hw : ∀ t ∈ S, IsWell (W t) I (b t)) (hE : E ∈ wellEnergies (W s) I (b s))
    (hl : deriv (W s) (turningLeft (W s) I E) ≠ 0)
    (hr : deriv (W s) (turningRight (W s) I E) ≠ 0) :
    HasDerivAt (fun t => wellAction (W t) I E)
      (-wellIntegral (W s) I (fun x => deriv (fun t => W t x) s) E) s := by
  sorry

#check @hasFDerivAt_integral_of_dominated_loc_of_lip'

/-- §2.4. The period is Tau Ceti's radial period of the translated well, for the mass one and the
angular momentum zero. -/
theorem wellPeriod_eq_radialPeriod (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀) (a : ℝ) :
    wellPeriod U I E = TauCeti.radialPeriod 1 (fun r => U (r - a)) 0 E
      (turningLeft U I E + a) (turningRight U I E + a) := by
  sorry

#check @TauCeti.periodic_of_forall_hasDerivAt_effectivePotential
#check @TauCeti.exists_fst_eq_of_forall_hasDerivAt_effectivePotential
#check @TauCeti.exists_mem_Ioo_fst_eq_of_forall_hasDerivAt_effectivePotential
#check @TauCeti.sub_eq_integral_div_absRadialMomentum
#check @TauCeti.intervalIntegrable_div_absRadialMomentum

/-- §2.4. Motions in the well have the least period `wellPeriod`. -/
theorem isLeast_period (hw : IsWell U I x₀) (hU : ContDiffOn ℝ 1 U I)
    (hE : E ∈ wellEnergies U I x₀) (hl : deriv U (turningLeft U I E) ≠ 0)
    (hr : deriv U (turningRight U I E) ≠ 0) {x v : ℝ → ℝ} (hxI : ∀ t, x t ∈ I)
    (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (-deriv U (x t)) t)
    (h0 : v 0 ^ 2 / 2 + U (x 0) = E) :
    IsLeast {T | 0 < T ∧ Function.Periodic x T} (wellPeriod U I E) := by
  sorry

/-! ## Layer 3: the bottom and the separatrix -/

/-- §3.1. The limit of small oscillations. -/
theorem tendsto_wellPeriod_bottom (hw : IsWell U I x₀) (hU : ContDiffAt ℝ 2 U x₀)
    (hk : 0 < iteratedDeriv 2 U x₀) :
    Tendsto (wellPeriod U I) (𝓝[>] (U x₀)) (𝓝 (2 * Real.pi * (√(iteratedDeriv 2 U x₀))⁻¹)) := by
  sorry

/-- §3.1. Above the bottom the period of an analytic well agrees with a function that is analytic at
the bottom, with the limit of small oscillations as its value there. -/
theorem exists_analyticAt_wellPeriod (hw : IsWell U I x₀) (hU : AnalyticAt ℝ U x₀)
    (hk : 0 < iteratedDeriv 2 U x₀) :
    ∃ P : ℝ → ℝ, AnalyticAt ℝ P (U x₀) ∧
      P (U x₀) = 2 * Real.pi * (√(iteratedDeriv 2 U x₀))⁻¹ ∧
      ∀ᶠ E in 𝓝[>] (U x₀), wellPeriod U I E = P E := by
  sorry

#check @HasStrictFDerivAt.toOpenPartialHomeomorph

/-- §3.2. The logarithm and the constant term at a nondegenerate extremum, from both sides. -/
theorem tendsto_integral_inv_sqrt_add_log {V : ℝ → ℝ} {k L : ℝ} (hL : 0 < L) (hk : 0 < k)
    (hV : ContDiffOn ℝ 3 V (Icc 0 L)) (h0 : V 0 = 0) (h1 : derivWithin V (Icc 0 L) 0 = 0)
    (h2 : iteratedDerivWithin 2 V (Icc 0 L) 0 = k) (hpos : ∀ y ∈ Ioc 0 L, 0 < V y) :
    let C := (√(2 * k))⁻¹ * Real.log (2 * k * L ^ 2) +
      ∫ y in (0)..L, ((√(V y))⁻¹ - √(2 / k) / y)
    Tendsto (fun e => (∫ y in {y ∈ Icc 0 L | e < V y}, (√(V y - e))⁻¹) +
        (√(2 * k))⁻¹ * Real.log e) (𝓝[>] 0) (𝓝 C) ∧
      Tendsto (fun e => (∫ y in Icc 0 L, (√(V y + e))⁻¹) +
        (√(2 * k))⁻¹ * Real.log e) (𝓝[>] 0) (𝓝 C) := by
  sorry

#check @Real.arsinh
#check @MeasureTheory.tendsto_integral_filter_of_dominated_convergence

/-- §3.3. The power law at a degenerate extremum. -/
theorem tendsto_integral_inv_sqrt_degenerate {V : ℝ → ℝ} {c p L : ℝ} (hL : 0 < L) (hc : 0 < c)
    (hp : 2 < p) (hV : ContDiffOn ℝ 1 V (Icc 0 L)) (hpos : ∀ y ∈ Ioc 0 L, 0 < V y)
    (hd : Tendsto (fun y => derivWithin V (Icc 0 L) y / y ^ (p - 1)) (𝓝[>] 0) (𝓝 (c * p)))
    (h0 : V 0 = 0) :
    Tendsto (fun e => e ^ (1 / 2 - 1 / p) * ∫ y in {y ∈ Icc 0 L | e < V y}, (√(V y - e))⁻¹)
      (𝓝[>] 0) (𝓝 (c ^ (-1 / p) * √Real.pi * Real.Gamma (1 / 2 - 1 / p) /
        (p * Real.Gamma (1 - 1 / p)))) := by
  sorry

/-! ## Layer 4: the inverse problem -/

/-- §4.1. The width of the well from the extended period. -/
theorem lintegral_eWellPeriod (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀) :
    ∫⁻ s in Ioo (U x₀) E, ENNReal.ofReal (1 / √(E - s)) * eWellPeriod U I s =
      ENNReal.ofReal (Real.pi * √2 * (turningRight U I E - turningLeft U I E)) := by
  sorry

/-- §4.1. The period is finite at almost every energy of the well. -/
theorem ae_eWellPeriod_ne_top (hw : IsWell U I x₀) :
    ∀ᵐ E : ℝ, E ∈ wellEnergies U I x₀ → eWellPeriod U I E ≠ ⊤ := by
  sorry

/-- §4.1. The width of the well from the real period. -/
theorem turningRight_sub_turningLeft (hw : IsWell U I x₀) (hE : E ∈ wellEnergies U I x₀) :
    turningRight U I E - turningLeft U I E =
      (Real.pi * √2)⁻¹ * ∫ s in (U x₀)..E, wellPeriod U I s / √(E - s) := by
  sorry

/-- §4.2. Equality of the real periods almost everywhere, equality of the extended periods
everywhere, and equality of the widths are equivalent. -/
theorem wellPeriod_width_tfae {V : ℝ → ℝ} {J : Set ℝ} {y₀ E₁ : ℝ}
    (hU : IsWell U I x₀) (hV : IsWell V J y₀) (h0 : U x₀ = V y₀)
    (hEU : Ioo (U x₀) E₁ ⊆ wellEnergies U I x₀) (hEV : Ioo (U x₀) E₁ ⊆ wellEnergies V J y₀) :
    List.TFAE [
      ∀ᵐ E ∂volume.restrict (Ioo (U x₀) E₁), wellPeriod U I E = wellPeriod V J E,
      ∀ E ∈ Ioo (U x₀) E₁, eWellPeriod U I E = eWellPeriod V J E,
      ∀ E ∈ Ioo (U x₀) E₁, turningRight U I E - turningLeft U I E =
        turningRight V J E - turningLeft V J E] := by
  sorry

/-- §4.3. Isochronous wells. -/
theorem wellPeriod_const_tfae {T E₁ : ℝ} (hT : 0 < T) (hw : IsWell U I x₀)
    (hE : Ioo (U x₀) E₁ ⊆ wellEnergies U I x₀) :
    List.TFAE [
      ∀ᵐ E ∂volume.restrict (Ioo (U x₀) E₁), wellPeriod U I E = T,
      ∀ E ∈ Ioo (U x₀) E₁, eWellPeriod U I E = ENNReal.ofReal T,
      ∀ E ∈ Ioo (U x₀) E₁,
        turningRight U I E - turningLeft U I E = T / Real.pi * √(2 * (E - U x₀))] := by
  sorry

/-- §4.4. An even well with a prescribed period. -/
theorem exists_even_well {T : ℝ → ℝ} {E₁ : ℝ} (hE₁ : 0 < E₁)
    (hT : ContinuousOn T (Ioo 0 E₁)) (hpos : ∀ s ∈ Ioo 0 E₁, 0 < T s)
    (hmono : MonotoneOn (fun s => √s * T s) (Ioo 0 E₁))
    (hzero : Tendsto (fun s => √s * T s) (𝓝[>] 0) (𝓝 0)) :
    ∃ (V : ℝ → ℝ) (J : Set ℝ), IsWell V J 0 ∧ V 0 = 0 ∧ (∀ x, V (-x) = V x) ∧
      Ioo 0 E₁ ⊆ wellEnergies V J 0 ∧
      ∀ s ∈ Ioo 0 E₁, eWellPeriod V J s = ENNReal.ofReal (T s) := by
  sorry

#check @Real.volume_Ioo

/-! ## Layer 5: integrals over balls -/

/-- §5.1. The integral over a ball is a fractional integral of order `d / 2`. -/
theorem integral_energy_eq {d : ℕ} (hd : 0 < d) {G : ℝ → ℝ} {φ : ℝ} (hφ : 0 < φ)
    (hG : ContinuousOn G (Icc 0 φ)) :
    ∫ v in {v : EuclideanSpace ℝ (Fin d) | ‖v‖ ^ 2 / 2 < φ}, G (φ - ‖v‖ ^ 2 / 2) =
      (2 * Real.pi) ^ ((d : ℝ) / 2) / Real.Gamma ((d : ℝ) / 2) *
        ∫ y in (0)..φ, (φ - y) ^ ((d : ℝ) / 2 - 1) * G y := by
  sorry

#check @MeasureTheory.integral_fun_norm_addHaar
#check @EuclideanSpace.volume_ball

/-- §5.2. The integrals determine the function. -/
theorem eqOn_of_integral_energy_eq {d : ℕ} (hd : 0 < d) {G₁ G₂ : ℝ → ℝ} {ψ : ℝ} (hψ : 0 < ψ)
    (h₁ : ContinuousOn G₁ (Icc 0 ψ)) (h₂ : ContinuousOn G₂ (Icc 0 ψ))
    (h : ∀ φ ∈ Ioo 0 ψ,
      ∫ v in {v : EuclideanSpace ℝ (Fin d) | ‖v‖ ^ 2 / 2 < φ}, G₁ (φ - ‖v‖ ^ 2 / 2) =
      ∫ v in {v : EuclideanSpace ℝ (Fin d) | ‖v‖ ^ 2 / 2 < φ}, G₂ (φ - ‖v‖ ^ 2 / 2)) :
    EqOn G₁ G₂ (Icc 0 ψ) := by
  sorry


end TauCetiRoadmap.PeriodAndActionIntegralsOfPotentialWells
