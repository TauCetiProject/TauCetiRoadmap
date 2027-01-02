module

public import Mathlib
public import TauCeti.MeasureTheory.Measure.CharacteristicFunction.CramerWold
public import TauCeti.Probability.Distributions.Gaussian.MeanVariance
public import TauCeti.Probability.Distributions.Gaussian.Tilted
public import TauCeti.Probability.RandomMeasure.Intensity
public import TauCetiRoadmap.PlanarGaussianFreeField.Suggested

/-!
# Subcritical Liouville quantum gravity area

**This file is not the roadmap.** The README is the definitive specification.
These suggested interfaces are illustrative. The theorems with `sorry` are targets.
The roadmap import keeps the distribution, its circle averages, its Dirichlet
coefficients and pullback on the very same probability space in both roadmaps.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal BoundedContinuousFunction
open TauCetiRoadmap.PlanarGaussianFreeField

namespace TauCetiRoadmap.LiouvilleQuantumGravityArea

variable {Ω : Type*} [MeasurableSpace Ω]

/-- The dyadic radius at step n, beginning at one. -/
def radius (n : ℕ) : ℝ := (2 : ℝ)⁻¹ ^ n

/-- Only use circles whose closed disks lie inside D. -/
def circleDensity (D : Set ℂ) (γ : ℝ) (H : Ω → ℂ → ℝ → ℝ) (n : ℕ) (ω : Ω) (z : ℂ) : ℝ := by
  classical
  exact if valid D z (radius n) then
    radius n ^ (γ ^ 2 / 2) * Real.exp (γ * H ω z (radius n)) else 0

/-- Finite almost surely for each n. -/
def approx (D : Set ℂ) (γ : ℝ) (H : Ω → ℂ → ℝ → ℝ) (n : ℕ) (ω : Ω) : Measure ℂ :=
  volume.withDensity fun z => ENNReal.ofReal (circleDensity D γ H n ω z)

/-- The reference measure retained by the circle normalization. -/
def reference (D : Set ℂ) (γ : ℝ) : Measure ℂ :=
  (volume.restrict D).withDensity fun z => ENNReal.ofReal (crad D z ^ (γ ^ 2 / 2))

/-- The measurable area with the almost sure weak limit on one event. -/
def IsArea (D : Set ℂ) (γ : ℝ) (P : Measure Ω) (H : Ω → ℂ → ℝ → ℝ)
    (M : Ω → FiniteMeasure ℂ) : Prop :=
  Measurable M ∧ (∀ ω, (M ω : Measure ℂ) Dᶜ = 0) ∧
  ∀ᵐ ω ∂P, ∃ hf : ∀ n : ℕ, IsFiniteMeasure (approx D γ H n ω),
    Tendsto (β := FiniteMeasure ℂ) (fun n => (⟨approx D γ H n ω, hf n⟩ : FiniteMeasure ℂ)) atTop (𝓝 (M ω))

/-- Multiplication by the exponential of a potential, allowing infinite total mass. -/
def weight (γ : ℝ) (u : ℂ → ℝ) (μ : Measure ℂ) : Measure ℂ :=
  μ.withDensity fun z => ENNReal.ofReal (Real.exp (γ * u z))

/-- The raw field shift at the level of circles. -/
def shift (H : Ω → ℂ → ℝ → ℝ) (u : ℂ → ℝ) (ω : Ω) (z : ℂ) (r : ℝ) : ℝ :=
  H ω z r + Real.circleAverage u z r

/-- The coefficient of the logarithmic Jacobian in a quantum coordinate change. -/
def Q (γ : ℝ) : ℝ := 2 / γ + γ / 2

/-- Area in the target chart, including the shift of the source field. -/
def chartPush (γ : ℝ) (ψ : ℂ → ℂ) (μ : Measure ℂ) : Measure ℂ :=
  (weight γ (fun z => Q γ * Real.log ‖deriv ψ z‖) μ).map ψ

/-- Bounds for the discarded first moment and retained second moment in §1.2. -/
def truncationConstant (D : Set ℂ) (γ α : ℝ) : ℝ :=
  let B := max 1 (Metric.diam D)
  2 * B ^ (α ^ 2 / 2) + ((2 : ℝ) ^ (γ ^ 2) - 1) * B ^ (γ ^ 2 / 2)

/-- A common coefficient for the two powers of the radius in §1.3. -/
def stepConstant (D : Set ℂ) (γ α : ℝ) : ℝ :=
  let C := truncationConstant D γ α
  volume.real D * C + Real.sqrt (4 * Real.pi * volume.real D * C) + 1

/-- Truncate the difference of densities using the coarser of the two circles. -/
def keptStep (D : Set ℂ) (γ α : ℝ) (H : Ω → ℂ → ℝ → ℝ) (n : ℕ) (ω : Ω) (z : ℂ) : ℝ :=
  if H ω z (radius n) ≤ α * Real.log (1 / radius n) then
    circleDensity D γ H (n + 1) ω z - circleDensity D γ H n ω z
  else 0

/-- Two geometric errors on the common domain and the exact cost of newly admitted centers. -/
def stepBound (D : Set ℂ) (γ α C : ℝ) (n : ℕ) : ℝ :=
  C * (radius n ^ ((α - γ) ^ 2 / 2) +
    radius n ^ ((2 + γ ^ 2 / 2 - γ * α) / 2)) +
    (reference D γ).real ({z | valid D z (radius (n + 1))} \ {z | valid D z (radius n)})

/-- Finite projection, with variance removed and the conformal-radius factor restored. -/
def projection (D : Set ℂ) (γ : ℝ) (T : PlanarGaussianFreeField.Dist D) (e : ℕ → Test D)
    (n : ℕ) : Measure ℂ :=
  (reference D γ).withDensity fun z => ENNReal.ofReal (Real.exp
    (γ * (∑ j ∈ Finset.range n, coeff D T (e j) * e j z) -
     (γ ^ 2 / 2) * (∑ j ∈ Finset.range n, (e j z) ^ 2)))

/-- Information in the first n Dirichlet coordinates. -/
@[instance_reducible] def observed (D : Set ℂ) (h : Ω → PlanarGaussianFreeField.Dist D) (e : ℕ → Test D)
    (n : ℕ) : MeasurableSpace Ω :=
  MeasurableSpace.comap (fun ω (j : Fin n) => coeff D (h ω) (e j)) inferInstance

variable {D : Set ℂ} {γ : ℝ}

/-- Finiteness of a shift is equivalent to integrability against the input measure. -/
theorem finite_weight (ho : IsOpen D) (u : ℂ → ℝ) (hu : ContinuousOn u D)
    (μ : Measure ℂ) (hm : μ Dᶜ = 0) :
    IsFiniteMeasure (weight γ u μ) ↔ Integrable (fun z => Real.exp (γ * u z)) μ := by sorry

/-- The identity chart preserves the measure. -/
theorem chartPush_id (μ : Measure ℂ) : chartPush γ id μ = μ := by
  simp [chartPush, weight]

/-- The chain rule for the deterministic change of area coordinates. -/
theorem chartPush_comp {U V : Set ℂ} (ho : IsOpen D) (hu : IsOpen U) (hv : IsOpen V)
    {ψ φ : ℂ → ℂ} (hd : DifferentiableOn ℂ ψ U) (hj : Set.BijOn ψ U D)
    (hd' : DifferentiableOn ℂ φ V) (hj' : Set.BijOn φ V U)
    (μ : Measure ℂ) (hm : μ Vᶜ = 0) :
    chartPush γ (ψ ∘ φ) μ = chartPush γ ψ (chartPush γ φ μ) := by sorry

/-- One measurable function of the distribution works for every realization. -/
theorem area_exists (ho : IsOpen D) (hb : Bornology.IsBounded D) (hs : IsSimplyConnected D)
    (hg : γ ∈ Set.Ioo (0 : ℝ) 2) :
    ∃ A : PlanarGaussianFreeField.Dist D → FiniteMeasure ℂ, Measurable A ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
        {h : Ω → PlanarGaussianFreeField.Dist D} {H : Ω → ℂ → ℝ → ℝ},
        IsGFF D P h → IsCircleAverage D P h H → IsArea D γ P H (A ∘ h) := by sorry

variable {P : Measure Ω}
  {h : Ω → PlanarGaussianFreeField.Dist D} {H : Ω → ℂ → ℝ → ℝ} {M : Ω → FiniteMeasure ℂ}

/-- §1.1. Specialize Gaussian tilting to the coordinates of the radial process. -/
theorem gaussian_tilt {m : ℕ} (X : Ω → ℝ) (Y : Ω → Fin m → ℝ)
    (hl : HasGaussianLaw (fun ω => (X ω, Y ω)) P)
    (hx : ∫ ω, X ω ∂P = 0) (t : ℝ) :
    (P.withDensity (fun ω => ENNReal.ofReal
      (Real.exp (t * X ω - (t ^ 2 / 2) * variance X P)))).map Y =
      P.map (fun ω i => Y ω i + t * covariance (fun x => Y x i) X P) := by
  let ψ := fun ω => t * X ω
  have hψ : HasGaussianLaw ψ P := by
    simpa [ψ] using hl.fst.map_fun (t • ContinuousLinearMap.id ℝ ℝ)
  have he : P.tilted ψ = P.withDensity (fun ω => ENNReal.ofReal
      (Real.exp (t * X ω - (t ^ 2 / 2) * variance X P))) := by
    rw [hψ.tilted_eq_withDensity]
    congr 1
    funext ω
    simp only [ψ, integral_const_mul, hx, mul_zero, zero_add, variance_const_mul, Real.exp_sub]
    ring_nf
  rw [← he]
  have hYψ : HasGaussianLaw (fun ω => (Y ω, ψ ω)) P := by
    simpa [ψ] using hl.map_fun
      ((ContinuousLinearMap.snd ℝ ℝ (Fin m → ℝ)).prod
        (t • ContinuousLinearMap.fst ℝ ℝ (Fin m → ℝ)))
  have := hl.isProbabilityMeasure
  have := hYψ.tilted.isProbabilityMeasure
  let v := fun i => t * covariance (fun x => Y x i) X P
  have hm : AEMeasurable (fun ω => Y ω + v) P := hl.snd.aemeasurable.add aemeasurable_const
  change (P.tilted ψ).map Y = P.map (fun ω => Y ω + v)
  apply Measure.ext_of_map_linearCombination
  intro a
  let L : (Fin m → ℝ) →L[ℝ] ℝ := ∑ i ∈ a.support, a i • ContinuousLinearMap.proj i
  have hL : (fun x => Finsupp.linearCombination ℝ x a) = ⇑L := by
    ext x
    simp [Finsupp.linearCombination_apply, Finsupp.sum, L]
  rw [hL, AEMeasurable.map_map_of_aemeasurable L.measurable.aemeasurable hYψ.tilted.aemeasurable,
    AEMeasurable.map_map_of_aemeasurable L.measurable.aemeasurable hm]
  have hj : HasGaussianLaw (fun ω => (L (Y ω), ψ ω)) P :=
    hYψ.map_fun (L.prodMap (ContinuousLinearMap.id ℝ ℝ))
  have hi (i : Fin m) : MemLp (fun ω => Y ω i) 2 P :=
    (hl.snd.map_fun (ContinuousLinearMap.proj i)).memLp_two
  have hc : covariance (fun ω => L (Y ω)) ψ P = L v := by
    have hsum (x : Fin m → ℝ) : L x = ∑ i ∈ a.support, a i * x i := by simp [L]
    simp only [hsum]
    rw [covariance_fun_sum_left' (fun i _ => (hi i).const_mul (a i)) hψ.memLp_two]
    simp only [ψ, v, covariance_const_mul_left, covariance_const_mul_right]
    exact Finset.sum_congr rfl fun i _ => mul_left_comm _ _ _
  change (P.tilted ψ).map (fun ω => L (Y ω)) = P.map (fun ω => L (Y ω + v))
  simp_rw [map_add]
  rw [hj.hasLaw_tilted.map_eq, hc, (gaussianReal_add_const hj.fst.hasLaw_gaussianReal (L v)).map_eq]

section Construction

variable [IsProbabilityMeasure P]
  (ho : IsOpen D) (hb : Bornology.IsBounded D) (hs : IsSimplyConnected D)
  (hg : γ ∈ Set.Ioo (0 : ℝ) 2) (hh : IsGFF D P h) (hc : IsCircleAverage D P h H)
include ho hb hs hg hh hc

/-- Each approximation has precisely the restricted mean mass. -/
theorem approx_intensity (n : ℕ) :
    Measurable (approx D γ H n) ∧ (∀ᵐ ω ∂P, IsFiniteMeasure (approx D γ H n ω)) ∧
    Measure.intensity P (approx D γ H n) =
      (reference D γ).restrict {z | valid D z (radius n)} := by sorry

/-- The two bounds on the common part of consecutive domains, with one constant. -/
theorem truncated_step {α : ℝ} (ha : γ < α) (ha' : α < Q γ) :
    let C := truncationConstant D γ α
    0 < C ∧ ∀ n : ℕ, ∀ z : ℂ, valid D z (radius n) →
      let r := radius n
      let Δ := fun ω => circleDensity D γ H (n + 1) ω z - circleDensity D γ H n ω z
      let G := {ω | H ω z r ≤ α * Real.log (1 / r)}
      Integrable Δ P ∧ Integrable (fun ω => (Δ ω) ^ 2) P ∧
      (∫ ω in Gᶜ, |Δ ω| ∂P) ≤ C * r ^ ((α - γ) ^ 2 / 2) ∧
      (∫ ω in G, (Δ ω) ^ 2 ∂P) ≤ C * r ^ (γ ^ 2 / 2 - γ * α) := by sorry

/-- The two retained steps have zero product mean on disjoint disks. -/
theorem separated_step (α : ℝ) (n : ℕ) (z w : ℂ)
    (hz : valid D z (radius n)) (hw : valid D w (radius n)) (hsep : 2 * radius n < ‖z - w‖) :
    let F := fun ω => keptStep D γ α H n ω z * keptStep D γ α H n ω w
    Integrable F P ∧ (∫ ω, F ω ∂P) = 0 := by sorry

/-- A single summable bound works for every deterministic test bounded by one. -/
theorem summable_steps {α : ℝ} (ha : γ < α) (ha' : α < Q γ) :
    let C := stepConstant D γ α
    0 < C ∧ Summable (stepBound D γ α C) ∧
      ∀ (n : ℕ) (f : ℂ → ℝ), Measurable f → (∀ z, |f z| ≤ 1) →
      let L := fun ω => (∫ z, f z ∂approx D γ H (n + 1) ω) - (∫ z, f z ∂approx D γ H n ω)
      Integrable L P ∧ (∫ ω, |L ω| ∂P) ≤ stepBound D γ α C n := by sorry

variable (hm : IsArea D γ P H M)
include hm

/-- Mean measure including the boundary assertion. -/
theorem area_intensity :
    Measure.intensity P (fun ω => (M ω : Measure ℂ)) = reference D γ := by sorry

/-- Agreement as measures for two regular choices of averages on the same field. -/
theorem area_unique {K : Ω → ℂ → ℝ → ℝ} (hk : IsCircleAverage D P h K)
    {N : Ω → FiniteMeasure ℂ} (hn : IsArea D γ P K N) :
    M =ᵐ[P] N := by sorry

/-- Convergence for each fixed bounded Borel test, with its own exceptional set. -/
theorem test_limit (f : ℂ → ℝ) (hf : Measurable f)
    (hbnd : ∃ C : ℝ, ∀ z, |f z| ≤ C) :
    (∀ᵐ ω ∂P, Tendsto (fun n => ∫ z, f z ∂approx D γ H n ω) atTop
      (𝓝 (∫ z, f z ∂(M ω : Measure ℂ)))) ∧
    Tendsto (fun n => ∫ ω, |(∫ z, f z ∂approx D γ H n ω) -
      (∫ z, f z ∂(M ω : Measure ℂ))| ∂P) atTop (𝓝 0) := by sorry

/-- The projected measures are conditional expectations on each Borel set. -/
theorem projection_condExp (e : ℕ → Test D) (he : IsDirichletBasis D e)
    (n : ℕ) (B : Set ℂ) (hB : MeasurableSet B) :
    P[fun ω => (M ω : Measure ℂ).real B | observed D h e n] =ᵐ[P]
      fun ω => (projection D γ (h ω) e n).real B := by sorry

/-- The same random area is recovered from every fixed smooth Dirichlet basis. -/
theorem projection_limit (e : ℕ → Test D) (he : IsDirichletBasis D e) :
    ∀ᵐ ω ∂P, ∃ hf : ∀ n : ℕ, IsFiniteMeasure (projection D γ (h ω) e n),
      Tendsto (β := FiniteMeasure ℂ) (fun n => (⟨projection D γ (h ω) e n, hf n⟩ : FiniteMeasure ℂ))
        atTop (𝓝 (M ω)) := by sorry

/-- Simultaneous local convergence for all continuous additions. -/
theorem shifted_limit :
    ∀ᵐ ω ∂P, ∀ u : ℂ → ℝ, ContinuousOn u D →
      ∀ f : ℂ → ℝ, Continuous f → HasCompactSupport f → tsupport f ⊆ D →
        Tendsto (fun n => ∫ z, f z ∂approx D γ (shift H u) n ω) atTop
          (𝓝 (∫ z, f z ∂weight γ u (M ω : Measure ℂ))) := by sorry

/-- Bounded shifts also give convergence against bounded continuous tests on the domain. -/
theorem bounded_shift_limit :
    ∀ᵐ ω ∂P, ∀ u : ℂ → ℝ, ContinuousOn u D → (∃ C : ℝ, ∀ z ∈ D, |u z| ≤ C) →
      ∀ f : ℂ → ℝ, ContinuousOn f D → (∃ C : ℝ, ∀ z ∈ D, |f z| ≤ C) →
        Tendsto (fun n => ∫ z, f z ∂approx D γ (shift H u) n ω) atTop
          (𝓝 (∫ z, f z ∂weight γ u (M ω : Measure ℂ))) := by sorry

/-- For each fixed conformal bijection, compare the two limits on the same samples. -/
theorem coordinate_change {U : Set ℂ} (hu : IsOpen U) (hu' : Bornology.IsBounded U)
    (hus : IsSimplyConnected U) (ψ : ℂ → ℂ) (hψ : DifferentiableOn ℂ ψ U)
    (hbij : Set.BijOn ψ U D) (k : Ω → PlanarGaussianFreeField.Dist U)
    (hp : ∀ ω, IsPullback U D ψ (h ω) (k ω))
    (K : Ω → ℂ → ℝ → ℝ) (hK : IsCircleAverage U P k K)
    (N : Ω → FiniteMeasure ℂ) (hN : IsArea U γ P K N) :
    ∀ᵐ ω ∂P, chartPush γ ψ (N ω : Measure ℂ) = (M ω : Measure ℂ) := by sorry

/-- No atoms and positive mass on every nonempty open subset of D at once. -/
theorem diffuse_full :
    ∀ᵐ ω ∂P, NoAtoms (M ω : Measure ℂ) ∧
      ∀ V : Set ℂ, IsOpen V → V.Nonempty → V ⊆ D → 0 < (M ω : Measure ℂ) V := by sorry

/-- The area-weighted law of the radial increments on an interior window. -/
theorem rooted_increments (ρ : ℝ) (hr : 0 < ρ) (χ : ℂ → ℝ) (hx : Continuous χ)
    (hk : HasCompactSupport χ) (hw : ∀ z ∈ tsupport χ, valid D z ρ)
    (m : ℕ) (t : Fin m → ℝ) (ht : ∀ j, 0 ≤ t j) (F : (Fin m → ℝ) →ᵇ ℝ) :
    (∫ ω, (∫ z, χ z * F (fun j => H ω z (ρ * Real.exp (-t j)) - H ω z ρ)
      ∂(M ω : Measure ℂ)) ∂P) =
    ∫ z, χ z * (∫ ω, F (fun j =>
      H ω z (ρ * Real.exp (-t j)) - H ω z ρ + γ * t j) ∂P) ∂reference D γ := by sorry

/-- Sampling by area biases the radial process by drift γ. The integral identity
fixes the probability of every Borel event in the sample and the marked point. -/
theorem rooted_brownian (ρ : ℝ) (hr : 0 < ρ) (χ : ℂ → ℝ) (hx : Continuous χ)
    (hk : HasCompactSupport χ) (hw : ∀ z ∈ tsupport χ, valid D z ρ)
    (hn : ∀ z, 0 ≤ χ z) (hp : 0 < ∫ z, χ z ∂reference D γ) :
    ∃ R : Measure (Ω × ℂ), IsProbabilityMeasure R ∧
      (∀ s : Set (Ω × ℂ), MeasurableSet s →
        R s = (∫⁻ z, ENNReal.ofReal (χ z) ∂reference D γ)⁻¹ *
          ∫⁻ ω, ∫⁻ z, s.indicator (fun p => ENNReal.ofReal (χ p.2)) (ω,z)
            ∂(M ω : Measure ℂ) ∂P) ∧
      IsBrownianReal (fun t p =>
        H p.1 p.2 (ρ * Real.exp (-(t : ℝ))) - H p.1 p.2 ρ - γ * t) R := by sorry

/-- A typical point for area has thickness γ along all positive radii tending to zero. -/
theorem typical_thickness :
    ∀ᵐ ω ∂P, ∀ᵐ z ∂(M ω : Measure ℂ),
      Tendsto (fun r : ℝ => H ω z r / Real.log (1 / r)) (𝓝[>] 0) (𝓝 γ) := by sorry

/-- Comparison with ordinary area. -/
theorem area_singular :
    ∀ᵐ ω ∂P, (∀ᵐ z ∂volume.restrict D,
      Tendsto (fun r : ℝ => H ω z r / Real.log (1 / r)) (𝓝[>] 0) (𝓝 0)) ∧
        Measure.MutuallySingular (M ω : Measure ℂ) (volume.restrict D) := by sorry

end Construction

/-- Check of the radius power at the Brownian-map parameter. -/
theorem disk_mean_check :
    (reference (Metric.ball (0 : ℂ) 1) (Real.sqrt (8 / 3))).real Set.univ =
      3 * Real.pi / 7 := by sorry

end TauCetiRoadmap.LiouvilleQuantumGravityArea
