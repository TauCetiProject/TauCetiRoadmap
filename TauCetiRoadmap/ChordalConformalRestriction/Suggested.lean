module

public import Mathlib
public import TauCetiRoadmap.ChordalSchrammLoewnerEvolution.Suggested
public import TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested

/-!
# Chordal conformal restriction

**This file is not the roadmap.** The README is the definitive specification.
The two roadmap imports keep exactly the same drivers, traces, Brownian loop
measure and Poisson law as in the two constructions. The theorems with `sorry`
are targets. The main statements are `restriction` and `decorated_restriction`.
The intermediate interfaces illustrate one proof. PlanarLoopSoupIsomorphism
is used in the proof of Layer 3. Its inputs introduce no new carriers here.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter Topology TauCeti.Probability
open scoped ENNReal NNReal Classical
open TauCetiRoadmap.ChordalSchrammLoewnerEvolution
open TauCetiRoadmap.PlanarBrownianLoopSoup

namespace TauCetiRoadmap.ChordalConformalRestriction

/-- §1.1. A relatively closed half-plane hull, stored with its real limit points. -/
def IsHull (K : Set ℂ) : Prop :=
  IsCompact K ∧ closure (K ∩ halfPlane) = K ∧ IsSimplyConnected (halfPlane \ K)

/-- §1.1. The marked point is free. The empty obstacle is allowed. -/
def Admissible (K : Set ℂ) : Prop := IsHull K ∧ 0 ∉ K

/-- §1.1. Normalization of the removal map. Real values are fixed by reflection. -/
def Removes (K : Set ℂ) (f : ℂ → ℂ) (a : ℝ) : Prop :=
  DifferentiableOn ℂ f (halfPlane \ K) ∧ BijOn f (halfPlane \ K) halfPlane ∧
  (∀ x : ℝ, (x : ℂ) ∉ K → AnalyticAt ℂ f (x : ℂ) ∧ (f x).im = 0 ∧
    (deriv f x).im = 0 ∧ 0 < (deriv f x).re) ∧
  ∃ R C : ℝ, 0 < R ∧ 0 < C ∧ ∀ z ∈ halfPlane, R ≤ ‖z‖ →
    ‖f z - z - a / z‖ ≤ C / ‖z‖ ^ 2

/-- §1.1. Choose a map and coefficient simultaneously. -/
def dataFor (K : Set ℂ) : (ℂ → ℂ) × ℝ :=
  if h : ∃ p : (ℂ → ℂ) × ℝ, Removes K p.1 p.2 then h.choose else (id, 0)

/-- §1.1. Used only on the remaining domain and through free boundary germs. -/
def removeHull (K : Set ℂ) := (dataFor K).1

/-- §1.1. Coefficient of 1/z, without a factor of one half. -/
def capacity (K : Set ℂ) := (dataFor K).2

/-- §1.1. Existence and uniqueness on the upper side. -/
theorem removal {K : Set ℂ} (hK : IsHull K) :
    Removes K (removeHull K) (capacity K) ∧ 0 ≤ capacity K ∧
    ∀ f a, Removes K f a → a = capacity K ∧ EqOn f (removeHull K) (halfPlane \ K) := by
  sorry

/-- §1.2. The scalar formula from ConformalMappingPartII §2.1, evaluated at a real germ. -/
def schwarz (f : ℂ → ℂ) (x : ℝ) : ℝ :=
  ((2 * iteratedDeriv 3 f (x : ℂ) * deriv f x - 3 * iteratedDeriv 2 f (x : ℂ) ^ 2) /
    (2 * deriv f x ^ 2)).re

/-- §1.2. The signs needed for boundedness of the density. -/
theorem at_mark {K : Set ℂ} (hK : IsHull K) {x : ℝ} (hx : (x : ℂ) ∉ K) :
    (deriv (removeHull K) x).re ∈ Ioc (0 : ℝ) 1 ∧ schwarz (removeHull K) x ≤ 0 := by
  sorry

/-- §1.2. Removing a nested hull in two steps. -/
theorem add_capacity {K L : Set ℂ} (hK : IsHull K) (hL : IsHull L) (hs : K ⊆ L) :
    let B := closure (removeHull K '' ((halfPlane \ K) ∩ L))
    IsHull B ∧ capacity L = capacity K + capacity B ∧
      EqOn (removeHull L) (removeHull B ∘ removeHull K) (halfPlane \ L) := by
  sorry

/-- §2.1. The path space uses capacity time. -/
abbrev Path := C(ℝ≥0, ℂ)

/-- §2.1. Simple initial arcs, with their original parametrization. -/
def Slit (γ : Path) : Prop :=
  γ 0 = 0 ∧ Function.Injective γ ∧ ∀ t : ℝ≥0, 0 < t → γ t ∈ halfPlane

/-- §2.1. Input from the chordal curve construction. -/
def Driven (W : Driver) (γ : Path) : Prop :=
  Slit γ ∧ IsTip W γ ∧ ∀ t : ℝ≥0, hull W t = γ '' Ioc 0 t

/-- §2.1. Original-time survival through the displayed time. -/
def Safe (K : Set ℂ) (γ : Path) (t : ℝ≥0) : Prop :=
  Disjoint (γ '' Iic t) K

/-- §2.1. Normalized map carrying the marked point to zero. -/
def chart (K : Set ℂ) (z : ℂ) := removeHull K z - removeHull K 0

/-- §2.1. The obstacle in the coordinates which have removed the trace. -/
def moved (K : Set ℂ) (W : Driver) (t : ℝ≥0) :=
  closure (g W t '' (K ∩ halfPlane))

/-- §2.1. The second removal map. -/
def h (K : Set ℂ) (W : Driver) (t : ℝ≥0) := removeHull (moved K W t)

/-- §2.1. Image capacity time. The empty initial segment has zero capacity. -/
def clock (K : Set ℂ) (γ : Path) (t : ℝ≥0) : ℝ≥0 :=
  (capacity (closure ((chart K ∘ γ) '' Ioc 0 t)) / 2).toNNReal

/-- §2.1. Both orders of removing the two hulls, with the starting point recentered. -/
theorem removal_order {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    let J := closure ((chart K ∘ γ) '' Ioc 0 t)
    IsHull J ∧ IsHull (moved K W t) ∧ (W t : ℂ) ∉ moved K W t ∧
    (2 : ℝ) * t + capacity (moved K W t) = capacity K + capacity J ∧
    ∀ z ∈ domain W t \ K, removeHull J (chart K z) = h K W t (g W t z) - removeHull K 0 := by
  sorry

/-- §2.2. The capacity identity and the speed bound control the clock. -/
theorem clock_bounds {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    (t : ℝ) - capacity K / 2 ≤ clock K γ t ∧ clock K γ t ≤ t := by
  sorry

/-- §2.2. Derivative of the image time in the original clock. -/
theorem clock_deriv {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    HasDerivWithinAt (fun u : ℝ => (clock K γ u.toNNReal : ℝ))
      ((deriv (h K W t) (W t)).re ^ 2) (Ici 0) (t : ℝ) := by
  sorry

/-- §2.2. Partial time derivatives evaluated at the current, held-fixed pole. -/
theorem moving_jets {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    let x := (W t : ℂ)
    let d := deriv (h K W t) x
    let e := iteratedDeriv 2 (h K W t) x
    let j := iteratedDeriv 3 (h K W t) x
    HasDerivWithinAt (fun u : ℝ => h K W u.toNNReal x) (-3 * e) (Ici 0) (t : ℝ) ∧
    HasDerivWithinAt (fun u : ℝ => deriv (h K W u.toNNReal) x)
      (e ^ 2 / (2 * d) - 4 * j / 3) (Ici 0) (t : ℝ) := by
  sorry

/-- §2.2. The commuting maps yield the driving coordinate in the new clock. -/
theorem image_driver {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    ∃ V : Driver, ∀ s ≤ t,
      (V (clock K γ s) : ℂ) = h K W s (W s) - removeHull K 0 ∧
      hull V (clock K γ s) = (chart K ∘ γ) '' Ioc 0 s := by
  sorry

/-- §2.3. A total measurable choice agrees on every avoiding driven slit. -/
def Reparametrizes (K : Set ℂ) (F : Path → Path) : Prop :=
  Measurable F ∧ ∀ (W : Driver) (γ : Path), Driven W γ → Disjoint (range γ) K →
    ∀ t : ℝ≥0, F γ (clock K γ t) = chart K (γ t)

/-- §2.3. Existence of a Borel image path and coverage of the entire image clock
on the simple driven paths used in the law identity. -/
theorem image_path {K : Set ℂ} (hK : Admissible K) :
    (∃ F : Path → Path, Reparametrizes K F) ∧
    ∀ (W : Driver) (γ : Path), Driven W γ → Disjoint (range γ) K →
      Function.Bijective (clock K γ) := by
  sorry

/-- §3.1. A loop joins two sets when its own trace meets both of them. -/
def joins (K L : Set ℂ) : Set Loop :=
  {l | (trace l ∩ K).Nonempty ∧ (trace l ∩ L).Nonempty}

/-- §3.1. A single loop may meet a curve arbitrarily late. -/
theorem measurable_joins {K : Set ℂ} (hK : IsCompact K) :
    MeasurableSet {p : Path × Loop | p.2 ∈ joins K (range p.1)} ∧
    Measurable (fun γ : Path => Λ halfPlane (joins K (range γ))) := by
  sorry

/-- §3.1. Green potential of a simple slit domain in the original coordinates. -/
def potential (W : Driver) (t : ℝ≥0) (z w : ℂ) : ℝ :=
  Real.log (‖g W t z - star (g W t w)‖ / ‖g W t z - g W t w‖) / Real.pi

/-- §3.1. Poisson kernel with the factor π absorbed. -/
def pole (W : Driver) (t : ℝ≥0) (z : ℂ) : ℝ :=
  -((g W t z - W t)⁻¹).im

/-- §3.1. Variation in capacity time at two distinct surviving marks. -/
theorem potential_deriv (W : Driver) (t : ℝ≥0) {z w : ℂ}
    (hz : z ∈ domain W t) (hw : w ∈ domain W t) (hne : z ≠ w) :
    HasDerivWithinAt (fun u : ℝ => potential W u.toNNReal z w)
      (-(4 / Real.pi) * pole W t z * pole W t w) (Ici 0) (t : ℝ) := by
  sorry

/-- §3.1. The finite interior bridge mixture evaluated on an arc event. -/
def bridgeMixture (W : Driver) (s : ℝ≥0) (r q : ℝ) (E : Set Arc) : ℝ≥0∞ :=
  let point := fun (a θ : ℝ) => centered W s ((a : ℂ) * Complex.exp (θ * Complex.I))
  ∫⁻ θ in Ioo (0 : ℝ) Real.pi, ∫⁻ ψ in Ioo (0 : ℝ) Real.pi,
    ENNReal.ofReal (4 * Real.sin θ * Real.sin ψ / (Real.pi * r * q)) *
      Q (domain W s) (point r θ) (point q ψ) E

/-- §3.1. Total mass for nested semicircles. -/
theorem mixture_mass (W : Driver) (s : ℝ≥0) {r q : ℝ} (hr : 0 < r) (hq : r < q) :
    bridgeMixture W s r q univ = ENNReal.ofReal (2 / q ^ 2) := by
  sorry

/-- §3.2. Extract the Schwarzian by two sine integrals. -/
theorem mixture_hit {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {s : ℝ≥0} (hs : Safe K γ s) {r q : ℝ} (hr : 0 < r) (hq : r < q)
    (hsep : ∀ z ∈ moved K W s, q < ‖z - W s‖) :
    bridgeMixture W s r q (stays Kᶜ)ᶜ =
      ENNReal.ofReal (-schwarz (h K W s) (W s) / 3) := by
  sorry

/-- §3.2. The time integral in the first-hit formula, before contact. -/
def interaction (K : Set ℂ) (W : Driver) (t : ℝ≥0) : ℝ :=
  ∫ u in (0 : ℝ)..(t : ℝ), -schwarz (h K W u.toNNReal) (W u.toNNReal) / 3

/-- §3.2. Loop mass at every safe deterministic time. -/
theorem loop_interaction {K : Set ℂ} (hK : Admissible K) {W : Driver} {γ : Path}
    (hγ : Driven W γ) {t : ℝ≥0} (ht : Safe K γ t) :
    0 ≤ interaction K W t ∧
    Λ halfPlane (joins K (γ '' Iic t)) = ENNReal.ofReal (interaction K W t) := by
  sorry

/-- §3.3. The multiplier acts on oriented loops modulo root shift. -/
def multiplier (κ : ℝ) : ℝ≥0 := ((8 - 3 * κ) * (6 - κ) / (4 * κ)).toNNReal

/-- §3.3. Conditional weight, with value zero for infinite positive intensity. -/
def weight (κ : ℝ) (K : Set ℂ) (γ : Path) : ℝ :=
  let m := intensity halfPlane (multiplier κ) (joins K (range γ))
  if Disjoint (range γ) K ∧ m ≠ ⊤ then Real.exp (-m.toReal) else 0

/-- §3.3. Test the countable finite-mass exhaustion, retaining multiplicities. -/
def clear (K : Set ℂ) (γ : Path) (N : Measure Loop) : Prop :=
  Disjoint (range γ) K ∧ ∀ n : ℕ, N (cutoff n) < ⊤ ∧ N (cutoff n ∩ joins K (range γ)) = 0

/-- §3.3. The joint event is measurable and its sections have the void probabilities. -/
theorem void_weight (κ : ℝ) {K : Set ℂ} (hK : Admissible K)
    {P : Measure (Measure Loop)} [IsProbabilityMeasure P]
    (hp : IsPoissonRandomMeasure P id (intensity halfPlane (multiplier κ))) :
    MeasurableSet {p : Path × Measure Loop | clear K p.1 p.2} ∧ Measurable (weight κ K) ∧
    ∀ γ : Path, P {N | clear K γ N} = ENNReal.ofReal (weight κ K γ) := by
  sorry

/-- §4.1. Boundary scaling exponent. -/
def exponent (κ : ℝ) : ℝ := (6 - κ) / (2 * κ)

/-- §4.1. Check both special parameter values in this normalization. -/
theorem parameters :
    exponent 2 = 1 ∧ multiplier 2 = 1 ∧
    exponent (8 / 3) = 5 / 8 ∧ multiplier (8 / 3) = 0 := by
  norm_num [exponent, multiplier, Real.toNNReal]

/-- §4.1. The nonnegative part does not change the rate in this range. -/
theorem poisson_range (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) :
    (multiplier κ : ℝ) = (8 - 3 * κ) * (6 - κ) / (4 * κ) := by
  have ha : 0 ≤ 8 - 3 * κ := by linarith
  have hb : 0 ≤ 6 - κ := by linarith
  exact Real.coe_toNNReal _ (by positivity)

/-- §4.1. Drift coefficients for u = h''/h' and v = h'''/h'. -/
theorem drift (κ u v : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) :
    let b := exponent κ
    b * ((κ / 2 - 4 / 3) * v + u ^ 2 / 2) +
      κ / 2 * b * (b - 1) * u ^ 2 + (multiplier κ : ℝ) / 3 * (v - 3 / 2 * u ^ 2) = 0 := by
  rw [poisson_range κ hκ hκ']
  dsimp only [exponent]
  field_simp
  ring

/-- §4.1. The tilt is set to zero at and after first contact. -/
def density (κ : ℝ) (K : Set ℂ) (W : Driver) (γ : Path) (t : ℝ≥0) : ℝ :=
  if Safe K γ t then
    (deriv (h K W t) (W t)).re ^ exponent κ *
      Real.exp (-(multiplier κ : ℝ) * interaction K W t)
  else 0

/-- §4.1. A measurable version of the chordal trace. -/
def Realizes (κ : ℝ) (tr : Driver → Path) : Prop :=
  Measurable tr ∧ ∀ᵐ W ∂sle κ, Driven W (tr W)

/-- §4.1. Check that the input can be supplied by the two merged curve targets. -/
theorem realize (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) :
    ∃ tr : Driver → Path, Realizes κ tr := by
  obtain ⟨tr, hm, ht⟩ := continuous_trace κ hκ.le (by linarith)
  refine ⟨tr, hm, ?_⟩
  filter_upwards [ht, simple κ hκ.le (by linarith)] with W hw hs
  obtain ⟨hi, hp, he⟩ := hs (tr W) hw.2.1
  exact ⟨⟨hw.1, hi, hp⟩, hw.2.1, he⟩

/-- §4.2. Initial density. -/
def mass (κ : ℝ) (K : Set ℂ) := (deriv (removeHull K) 0).re ^ exponent κ

/-- §4.2. The killed density is a version of the conditional terminal weight.
The past is recorded by the entire stopped driver. -/
theorem terminal (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) {K : Set ℂ} (hK : Admissible K)
    {tr : Driver → Path} (ht : Realizes κ tr) :
    (∫ W, weight κ K (tr W) ∂sle κ) = mass κ K ∧
    ∀ t : ℝ≥0,
      let past := fun (W : Driver) (s : ℝ≥0) => W (min t s)
      (∃ m : (ℝ≥0 → ℝ) → ℝ, Measurable m ∧
        ∀ᵐ W ∂sle κ, density κ K W (tr W) t = m (past W)) ∧
      ∀ A : Set (ℝ≥0 → ℝ), MeasurableSet A →
        (∫ W in past ⁻¹' A, density κ K W (tr W) t ∂sle κ) =
          ∫ W in past ⁻¹' A, weight κ K (tr W) ∂sle κ := by
  sorry

/-- §4.2. Full terminal limit, with zero used after actual contact. -/
theorem density_limit (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) {K : Set ℂ} (hK : Admissible K)
    {tr : Driver → Path} (ht : Realizes κ tr) :
    ∀ᵐ W ∂sle κ, Tendsto (density κ K W (tr W)) atTop (𝓝 (weight κ K (tr W))) := by
  sorry

/-- §4.2. The normalized image under the tilted law. -/
theorem tilted_law (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3) {K : Set ℂ} (hK : Admissible K)
    {tr : Driver → Path} (ht : Realizes κ tr) {F : Path → Path} (hf : Reparametrizes K F) :
    (((sle κ).map tr).withDensity (fun γ => ENNReal.ofReal (weight κ K γ))).map F =
      ENNReal.ofReal (mass κ K) • (sle κ).map tr := by
  sorry

/-- §5.1. Restrict an ordinary SLE at 8/3 and change capacity time. -/
theorem restriction {K : Set ℂ} (hK : Admissible K)
    {tr : Driver → Path} (ht : Realizes (8 / 3) tr) {F : Path → Path} (hf : Reparametrizes K F) :
    let μ := (sle (8 / 3)).map tr
    let A := {γ : Path | Disjoint (range γ) K}
    μ A = ENNReal.ofReal ((deriv (removeHull K) 0).re ^ (5 / 8 : ℝ)) ∧
    (μ.restrict A).map F = μ A • μ := by
  sorry

/-- §5.1. Map a fresh curve back, restoring its original capacity time. -/
theorem inverse_law {K : Set ℂ} (hK : Admissible K)
    {tr : Driver → Path} (ht : Realizes (8 / 3) tr) :
    let μ := (sle (8 / 3)).map tr
    let A := {γ : Path | Disjoint (range γ) K}
    ∃ R : Path → Path, Measurable R ∧
      (∀ᵐ β ∂μ, Disjoint (range (R β)) K ∧ Function.Bijective (clock K (R β)) ∧
        ∀ t, chart K (R β t) = β (clock K (R β) t)) ∧
      μ.restrict A = μ A • μ.map R := by
  sorry

/-- §5.1. Nested obstacles, the product of masses and the two successive charts. -/
theorem successive {K L : Set ℂ} (hK : Admissible K) (hL : Admissible L) (hs : K ⊆ L)
    {tr : Driver → Path} (ht : Realizes (8 / 3) tr) :
    let B := closure (chart K '' ((halfPlane \ K) ∩ L))
    let μ := (sle (8 / 3)).map tr
    Admissible B ∧ EqOn (chart B ∘ chart K) (chart L) (halfPlane \ L) ∧
      mass (8 / 3) L = mass (8 / 3) K * mass (8 / 3) B ∧
      ∀ F G, Reparametrizes K F → Reparametrizes B G →
        (μ.restrict {γ : Path | Disjoint (range γ) L}).map (G ∘ F) =
          ENNReal.ofReal (mass (8 / 3) L) • μ := by
  sorry

/-- §5.2. Test the curve and precisely the loops directly meeting it.
The two factors of the product measure are independent. -/
theorem decorated_restriction (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3)
    {K : Set ℂ} (hK : Admissible K) {tr : Driver → Path} (ht : Realizes κ tr)
    {F : Path → Path} (hf : Reparametrizes K F)
    {P : Measure (Measure Loop)} [IsProbabilityMeasure P]
    (hp : IsPoissonRandomMeasure P id (intensity halfPlane (multiplier κ))) :
    let μ := (sle κ).map tr
    let E := {p : Path × Measure Loop | clear K p.1 p.2}
    0 < mass κ K ∧ (μ.prod P) E = ENNReal.ofReal (mass κ K) ∧
    ((μ.prod P).restrict E).map (fun p => F p.1) = ENNReal.ofReal (mass κ K) • μ := by
  sorry

/-- §5.2. The same test for independent samples on a common probability space. -/
theorem decorated_restriction_indep (κ : ℝ) (hκ : 0 < κ) (hκ' : κ ≤ 8 / 3)
    {K : Set ℂ} (hK : Admissible K) {tr : Driver → Path} (ht : Realizes κ tr)
    {F : Path → Path} (hf : Reparametrizes K F)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {γ : Ω → Path} {N : Ω → Measure Loop} (hm : Measurable γ)
    (hl : P.map γ = (sle κ).map tr)
    (hp : IsPoissonRandomMeasure P N (intensity halfPlane (multiplier κ)))
    (hi : IndepFun γ N P) :
    let E := {ω | clear K (γ ω) (N ω)}
    P E = ENNReal.ofReal (mass κ K) ∧
      (P.restrict E).map (F ∘ γ) = ENNReal.ofReal (mass κ K) • (sle κ).map tr := by
  sorry

end TauCetiRoadmap.ChordalConformalRestriction
