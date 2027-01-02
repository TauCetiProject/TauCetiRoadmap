module

public import Mathlib
public import TauCetiRoadmap.ChordalSchrammLoewnerEvolution.Suggested
public import TauCetiRoadmap.PlanarGaussianFreeField.Suggested

/-!
# Coupling the planar Gaussian free field and chordal SLE at four

**This file is not the roadmap.** The README is the definitive specification.
The two roadmap imports keep the same driver, filtration, disk distributions
and Dirichlet bases as the supplying constructions. ChordalSLEInteriorPoint
supplies fixed-point survival at four and the side interpretation of the
limiting angle in `fixed_sign`. Both use the existing half-plane coordinates.
Theorems with `sorry` are proposed targets.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal NNReal Classical
open TauCetiRoadmap.ChordalSchrammLoewnerEvolution
open TauCetiRoadmap.PlanarGaussianFreeField

namespace TauCetiRoadmap.GaussianFreeFieldSLE4Coupling

/-- §1.1. All fields live on this one bounded domain. -/
def disk : Set ℂ := Metric.ball 0 1

/-- §1.1. Ambient tests, including those crossing the trace. -/
abbrev DiskTest := Test disk

/-- §1.1. The second coordinate records the centered field. -/
abbrev Sample := Driver × PlanarGaussianFreeField.Dist disk

/-- §1.1. From the disk to the half-plane, sending −1 to zero. -/
def cayley (z : ℂ) : ℂ := Complex.I * (1 + z) / (1 - z)

/-- §1.1. From the half-plane to the disk. -/
def fromHalf (z : ℂ) : ℂ := (z - Complex.I) / (z + Complex.I)

/-- §1.1. The remaining open set in disk coordinates. -/
def remaining (W : Driver) (t : ℝ≥0) : Set ℂ :=
  disk ∩ cayley ⁻¹' (ChordalSchrammLoewnerEvolution.domain W t)

/-- §1.1. Forward half-plane coordinate relative to the driving point. -/
def forward (W : Driver) (t : ℝ≥0) (z : ℂ) := g W t (cayley z) - W t

/-- §1.1. Map of the remaining domain onto the fixed disk. -/
def chart (W : Driver) (t : ℝ≥0) (z : ℂ) := fromHalf (forward W t z)

/-- §1.1. Height with boundary values −π/2 on the negative ray and +π/2 on the positive. -/
def height (W : Driver) (t : ℝ≥0) (z : ℂ) : ℝ :=
  if z ∈ remaining W t then Real.pi / 2 - (forward W t z).arg else 0

/-- §1.1. Unit-log Green kernel, zero outside the slit domain or on the diagonal. -/
def kernelAt (W : Driver) (t : ℝ≥0) (z w : ℂ) : ℝ :=
  if z ∈ remaining W t ∧ w ∈ remaining W t ∧ z ≠ w then
    Real.log (‖forward W t z - star (forward W t w)‖ / ‖forward W t z - forward W t w‖)
  else 0

/-- §1.1. A fixed driver and time give a bounded chart and the correct kernel. -/
theorem chart_spec (W : Driver) (t : ℝ≥0) :
    let U := remaining W t
    IsOpen U ∧ Bornology.IsBounded U ∧ IsSimplyConnected U ∧
      DifferentiableOn ℂ (chart W t) U ∧ BijOn (chart W t) U disk ∧
      ∀ z ∈ U, ∀ w ∈ U, z ≠ w → kernelAt W t z w = green U z w := by sorry

/-- §1.1. The removed set in the open disk is exactly the simple trace there. -/
theorem slit_trace :
    ∀ᵐ W ∂sle 4, ∃ γ : C(ℝ≥0, ℂ), IsTip W γ ∧ Function.Injective γ ∧
      ∀ t : ℝ≥0, disk \ remaining W t = disk ∩ fromHalf '' (γ '' Iic t) := by sorry

/-- §1.1. One null set of area covers all finite hulls. -/
theorem full_area :
    ∀ᵐ W ∂sle 4, ∀ᵐ z ∂volume.restrict disk, ∀ t : ℝ≥0, z ∈ remaining W t := by sorry

/-- §1.2. Integrated height. -/
def meanAt (W : Driver) (t : ℝ≥0) (f : ℂ → ℝ) : ℝ :=
  ∫ z in disk, f z * height W t z

/-- §1.2. Deterministic initial mean. -/
def initial (f : ℂ → ℝ) : ℝ :=
  ∫ z in disk, f z * (Real.pi / 2 - (cayley z).arg)

/-- §1.2. The covariance of two ambient densities in the surviving domain. -/
def formAt (W : Driver) (t : ℝ≥0) (f k : ℂ → ℝ) : ℝ :=
  ∫ z in disk, ∫ w in disk, f z * k w * kernelAt W t z w

/-- §1.2. Initial mean and covariance for all square-integrable disk densities. -/
theorem start (W : Driver) (hw : W 0 = 0) (f k : ℂ → ℝ)
    (hf : MemLp f 2 (volume.restrict disk)) (hk : MemLp k 2 (volume.restrict disk)) :
    meanAt W 0 f = initial f ∧
    formAt W 0 f k = dualCov disk (fun u => ∫ z in disk, f z * u z)
      (fun u => ∫ z in disk, k z * u z) := by sorry

/-- §1.2. Uniform bounds and contraction for all signed square-integrable densities. -/
theorem form_bounds :
    ∃ C : ℝ, 0 < C ∧ ∀ (W : Driver) (s t : ℝ≥0), s ≤ t →
      ∀ (f : ℂ → ℝ) (hf : MemLp f 2 (volume.restrict disk)),
        |meanAt W t f| ≤ Real.pi / 2 * Real.sqrt (volume.real disk) * ‖hf.toLp f‖ ∧
        0 ≤ formAt W t f f ∧ formAt W t f f ≤ formAt W s f f ∧
        formAt W s f f ≤ C * ‖hf.toLp f‖ ^ 2 := by sorry

/-- §1.2. Coefficient of a test density in a transported basis. -/
def amplitude (e : ℕ → DiskTest) (W : Driver) (t : ℝ≥0) (f : ℂ → ℝ) (j : ℕ) : ℝ :=
  ∫ z in remaining W t, f z * e j (chart W t z)

/-- §1.2. Measurable coefficients and Parseval through the moving boundary. -/
theorem transported (e : ℕ → DiskTest) (he : IsDirichletBasis disk e) (f k : ℂ → ℝ)
    (hf : MemLp f 2 (volume.restrict disk)) (hk : MemLp k 2 (volume.restrict disk)) :
    (∀ j, Measurable (fun p : Driver × ℝ≥0 => amplitude e p.1 p.2 f j)) ∧
    ∀ W t, HasSum (fun j => amplitude e W t f j * amplitude e W t k j)
      (formAt W t f k) := by sorry

/-- §2.1. The height is a martingale and the covariance compensates the product. -/
theorem mean_martingales (f k : DiskTest) :
    Martingale (fun t W => meanAt W t f) brownianFiltration (sle 4) ∧
    Martingale (fun t W => meanAt W t f * meanAt W t k + formAt W t f k)
      brownianFiltration (sle 4) ∧
    (∃ C : ℝ, ∀ W t, |meanAt W t f| ≤ C ∧
      |meanAt W t f * meanAt W t k + formAt W t f k| ≤ C) ∧
    IsStronglyProgressive brownianFiltration (fun t W => formAt W 0 f k - formAt W t f k) ∧
    ∀ᵐ W ∂sle 4, Continuous (fun t => meanAt W t f) ∧
      Continuous (fun t => formAt W t f k) := by sorry

/-- §2.2. Conditional characteristic function for the field with boundary data. -/
def observable (W : Driver) (t : ℝ≥0) (f : DiskTest) : ℂ :=
  Complex.exp (Complex.I * (meanAt W t f : ℂ) - (formAt W t f f : ℂ) / 2)

/-- §2.2. Modulus at most one, with almost surely continuous paths. -/
theorem characteristic_martingale (f : DiskTest) :
    Martingale (fun t W => observable W t f) brownianFiltration (sle 4) ∧
      (∀ W t, ‖observable W t f‖ ≤ 1) ∧
      ∀ᵐ W ∂sle 4, Continuous (fun t => observable W t f) := by sorry

/-- §3.1. Pair the shifted field by adding the deterministic initial mean. -/
def pairing (p : Sample) (f : DiskTest) : ℝ := p.2 f + initial f

/-- §3.1. Characteristic function tested against the past through a stopping time. -/
def AtStop (J : Measure Sample) {τ : Driver → WithTop ℝ≥0}
    (hτ : IsStoppingTime brownianFiltration τ) : Prop :=
  ∀ f : DiskTest,
    Measurable[hτ.measurableSpace] (fun W => observable W ((τ W).untopD 0) f) ∧
    ∀ A : Set Driver, MeasurableSet[hτ.measurableSpace] A →
      (∫ p in Prod.fst ⁻¹' A, Complex.exp (Complex.I * (pairing p f : ℂ)) ∂J) =
        ∫ W in A, observable W ((τ W).untopD 0) f ∂sle 4

/-- §3.1. A joint law up to a deterministic horizon, recording the entire driver. -/
structure Through (T : ℝ≥0) (J : Measure Sample) : Prop where
  probability : IsProbabilityMeasure J
  driver : J.map Prod.fst = sle 4
  field : IsGFF disk J Prod.snd
  rule : ∀ {τ : Driver → WithTop ℝ≥0} (hτ : IsStoppingTime brownianFiltration τ),
    (∀ᵐ W ∂sle 4, τ W ≤ T) → AtStop J hτ

/-- §3.1. A single finite horizon already covers all earlier stops. -/
theorem finite_horizon (T : ℝ≥0) : ∃ J : Measure Sample, Through T J := by sorry

/-- §3.2. Freeze the path and retain the whole centered distribution. -/
def freeze (T : ℝ≥0) (p : Sample) : Sample :=
  (⟨fun s => p.1 (min s T), by fun_prop⟩, p.2)

/-- §3.2. The stopped joint law is independent of the later construction. -/
theorem consistency {s t : ℝ≥0} (hst : s ≤ t) {J L : Measure Sample}
    (hJ : Through s J) (hL : Through t L) :
    J.map (freeze s) = L.map (freeze s) := by sorry

/-- §3.2. A projective extension with the same distribution in every window. -/
theorem extend_windows (J : ℕ → Measure Sample) (hJ : ∀ n : ℕ, Through n (J n)) :
    ∃! L : Measure Sample, IsProbabilityMeasure L ∧
      ∀ n : ℕ, L.map (freeze n) = (J n).map (freeze n) := by sorry

/-- §4.1. One probability, with a rule at every almost surely finite driver stop. -/
structure IsCoupling (J : Measure Sample) : Prop where
  probability : IsProbabilityMeasure J
  driver : J.map Prod.fst = sle 4
  field : IsGFF disk J Prod.snd
  rule : ∀ {τ : Driver → WithTop ℝ≥0} (hτ : IsStoppingTime brownianFiltration τ),
    (∀ᵐ W ∂sle 4, τ W ≠ ⊤) → AtStop J hτ

/-- §4.1. Existence and uniqueness of the joint law. -/
theorem coupling : ∃! J : Measure Sample, IsCoupling J := by sorry

/-- §4.1. Check that the unbounded-horizon rule supplies every finite one. -/
theorem through_of_coupling {J : Measure Sample} (hJ : IsCoupling J) (t : ℝ≥0) :
    Through t J := by
  refine ⟨hJ.probability, hJ.driver, hJ.field, ?_⟩
  intro τ hτ hfin
  apply hJ.rule hτ
  filter_upwards [hfin] with W hW
  exact ne_top_of_le_ne_top WithTop.coe_ne_top hW

/-- §4.2. Limiting profile. On a full area set this takes values ±π/2. -/
def lastHeight (W : Driver) (z : ℂ) : ℝ :=
  limsup (fun n : ℕ => height W n z) atTop

/-- §4.2. Terminal Green form, obtained by decreasing diagonal forms. -/
def lastForm (W : Driver) (f : DiskTest) : ℝ :=
  sInf (range (fun n : ℕ => formAt W n f f))

/-- §4.2. Polarize the diagonal form to recover mixed covariances. -/
def lastCov (W : Driver) (f k : DiskTest) : ℝ :=
  (lastForm W (f + k) - lastForm W (f - k)) / 4

/-- §4.2. Pointwise limit of the extended Green kernels. -/
def lastKernel (W : Driver) (z w : ℂ) : ℝ :=
  sInf (range (fun n : ℕ => kernelAt W n z w))

/-- §4.2. The full time limits give a positive semidefinite covariance. -/
theorem terminal_cov (W : Driver) :
    (∀ z w, Tendsto (fun t => kernelAt W t z w) atTop (𝓝 (lastKernel W z w))) ∧
    (∀ f, lastCov W f f = lastForm W f) ∧
    (∀ f k : DiskTest, Tendsto (fun t => formAt W t f k) atTop (𝓝 (lastCov W f k)) ∧
      lastCov W f k = ∫ z in disk, ∫ w in disk, f z * k w * lastKernel W z w) ∧
    ∀ (n : ℕ) (f : Fin n → DiskTest),
      (Matrix.of fun i j => lastCov W (f i) (f j)).PosSemidef := by sorry

/-- §4.2. The height limit reads the eventual side of almost every point. -/
theorem height_limit :
    ∀ᵐ W ∂sle 4, ∀ᵐ z ∂volume.restrict disk,
      Tendsto (fun t => height W t z) atTop (𝓝 (lastHeight W z)) ∧
      |lastHeight W z| = Real.pi / 2 := by sorry

/-- §4.2. The positive terminal height at one fixed mark is the angle-zero event. -/
theorem fixed_sign {z : ℂ} (hz : z ∈ disk) :
    sle 4 {W | lastHeight W z = Real.pi / 2} = ENNReal.ofReal (1 - (cayley z).arg / Real.pi) ∧
      ∀ᵐ W ∂sle 4, (∀ t, z ∈ remaining W t) ∧
        (lastHeight W z = Real.pi / 2 ↔ Tendsto (fun t => (forward W t z).arg) atTop (𝓝 0)) := by
  sorry

/-- §4.2. Read the field law given the entire driving path. -/
theorem terminal {J : Measure Sample} (hJ : IsCoupling J) (f : DiskTest)
    {A : Set Driver} (hA : MeasurableSet A) :
    (∫ p in Prod.fst ⁻¹' A, Complex.exp (Complex.I * (pairing p f : ℂ)) ∂J) =
      ∫ W in A, Complex.exp (Complex.I * (↑(∫ z in disk, f z * lastHeight W z) : ℂ) -
        (lastForm W f : ℂ) / 2) ∂sle 4 := by sorry

end TauCetiRoadmap.GaussianFreeFieldSLE4Coupling
