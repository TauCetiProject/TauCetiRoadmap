module

public import Mathlib
public import TauCeti.MeasureTheory.Constructions.BorelSpace.NonemptyCompacts
public import TauCeti.Probability.BrownianMotion.Bridge.Standard
public import TauCeti.Probability.PointProcess.Poisson.Construction
public import TauCeti.Probability.PointProcess.Poisson.Independence
public import TauCeti.Probability.PointProcess.Poisson.IntegerValued
public import TauCeti.MeasureTheory.Measure.IntegerValued.Enumeration.LocallyFinite

/-!
# Planar Brownian loop measure and loop soup

**This file is not the roadmap.** The README is the definitive specification.
All headline statements can be expressed against the pinned Mathlib and Tau Ceti libraries.
They concern two-point transport (`Q_transport`), loop mass, restriction and conformal
invariance (`loop_mass`, `loop_restrict`, `conformal_invariance`), and the soup
(`finite_cutoffs`, `soup_exists`, `soup_enumeration`, `soup_restriction`, `soup_transport`).

Other signatures describe the interfaces and intermediate results of one proof.
In particular, `mark_root` and `two_marks` give decompositions of loop measure.
Theorems with `sorry` are proposed targets. Short proofs check how the interfaces
fit together, using the earlier targets indicated in their docstrings.

Time in a path argument runs from zero to one. The first coordinate stores
the physical duration. The orbit construction remembers the direction of travel.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set unitInterval TauCeti.Probability
open scoped ENNReal NNReal Classical

namespace TauCetiRoadmap.PlanarBrownianLoopSoup

/-- §1.1. Timed paths. We use the positive-duration part. -/
abbrev Arc := ℝ × C(I, ℂ)

/-- §1.1. A continuous path constructor, with zero as a default for invalid data. -/
def path (f : I → ℂ) : C(I, ℂ) := if h : Continuous f then ⟨f, h⟩ else 0

/-- §1.1. Evaluation at physical time, extended constantly beyond the endpoints. -/
def atTime (p : Arc) (s : ℝ) : ℂ := p.2 (projIcc 0 1 zero_le_one (s / p.1))

/-- §1.1. Containment throughout the closed time interval. -/
def stays (D : Set ℂ) : Set Arc := {p | range p.2 ⊆ D}

/-- §1.1. Join matching paths in their physical time parametrizations. -/
def join (p q : Arc) : Arc :=
  (p.1 + q.1, path fun u =>
    let s := (u : ℝ) * (p.1 + q.1)
    if s ≤ p.1 then atTime p s else atTime q (s - p.1))

/-- §1.1. Positive-duration closed paths with a distinguished starting time. -/
abbrev Root := {p : Arc // 0 < p.1 ∧ p.2 0 = p.2 1}

/-- §1.1. Package a valid path, using the constant loop of duration one otherwise. -/
def root (p : Arc) : Root :=
  if h : 0 < p.1 ∧ p.2 0 = p.2 1 then ⟨p, h⟩ else ⟨(1, 0), one_pos, rfl⟩

/-- §1.1. Move the root forward by a fraction of the duration. -/
def shift (r : Root) (u : I) : Root :=
  root (r.val.1, path fun v =>
    r.val.2 (projIcc 0 1 zero_le_one (Int.fract ((u : ℝ) + v))))

/-- §1.1. All choices of starting time on the same oriented loop. -/
def orbit (r : Root) : Set Root := range (shift r)

/-- §1.1. Oriented loops modulo time shift. -/
structure Loop where
  /-- All rooted versions, with the time direction fixed. -/
  roots : Set Root
  /-- The set is a single orbit under circular shifts. -/
  isOrbit : roots ∈ range orbit

/-- §1.1. Quotient map. -/
def unroot (r : Root) : Loop := ⟨orbit r, ⟨r, rfl⟩⟩

/-- §1.1. Final σ-algebra for the quotient map. -/
instance : MeasurableSpace Loop := MeasurableSpace.map unroot inferInstance

/-- §1.1. An arbitrary representative, used only inside orbit-invariant expressions. -/
def rep (l : Loop) : Root := Classical.choose l.isOrbit

/-- §1.1. Physical duration. -/
def duration (l : Loop) : ℝ := (rep l).val.1

/-- §1.1. Trace of a loop. -/
def trace (l : Loop) : Set ℂ := range (rep l).val.2

attribute [local instance] TauCeti.compactsMeasurableSpace

/-- §1.1. Trace with its Hausdorff Borel structure. -/
def compactTrace (l : Loop) : TopologicalSpace.NonemptyCompacts ℂ :=
  ⟨⟨trace l, isCompact_range (rep l).val.2.continuous⟩, Set.range_nonempty _⟩

/-- §1.1. Check that the underlying set of `compactTrace` is the defining trace. -/
theorem coe_compactTrace (l : Loop) : (compactTrace l : Set ℂ) = trace l := by
  unfold compactTrace
  rfl

/-- §1.1. Loops staying in the prescribed set. -/
def inside (D : Set ℂ) : Set Loop := {l | trace l ⊆ D}

/-- §1.1. Occupation integral in physical time. -/
def occupation (g : ℂ → ℝ≥0∞) (l : Loop) : ℝ≥0∞ :=
  ENNReal.ofReal (duration l) * ∫⁻ u : I, g ((rep l).val.2 u)

/-- §1.1. Shifting preserves duration and translates fractional time modulo one. -/
theorem shift_eval (r : Root) (u v : I) :
    (shift r u).val.1 = r.val.1 ∧
    (shift r u).val.2 v = r.val.2 (projIcc 0 1 zero_le_one (Int.fract ((u : ℝ) + v))) := by
  sorry

/-- §1.1. Two roots define the same loop exactly when one is a shift of the other. -/
theorem unroot_eq_iff (r s : Root) : unroot r = unroot s ↔ ∃ u : I, shift r u = s := by
  sorry

/-- §1.1. Check duration on any root using `unroot_eq_iff` and `shift_eval`. -/
theorem duration_unroot (r : Root) : duration (unroot r) = r.val.1 := by
  have he : orbit (rep (unroot r)) = orbit r := Classical.choose_spec (unroot r).isOrbit
  obtain ⟨u, hu⟩ : rep (unroot r) ∈ orbit r := by
    rw [← he]
    exact (unroot_eq_iff _ _).mp rfl
  unfold duration
  rw [← hu]
  exact (shift_eval r u 0).1

/-- §1.1. Check the trace on any root using `unroot_eq_iff` and `shift_eval`. -/
theorem trace_unroot (r : Root) : trace (unroot r) = range r.val.2 := by
  have he : orbit (rep (unroot r)) = orbit r := Classical.choose_spec (unroot r).isOrbit
  have sub (s t : Root) (h : orbit s = orbit t) : range s.val.2 ⊆ range t.val.2 := by
    obtain ⟨u, hu⟩ : s ∈ orbit t := by
      rw [← h]
      exact (unroot_eq_iff s s).mp rfl
    rw [← hu]
    rintro _ ⟨v, rfl⟩
    exact ⟨_, ((shift_eval t u v).2).symm⟩
  exact Set.Subset.antisymm (sub _ _ he) (sub _ _ he.symm)

/-- §1.1. Compute occupation on any root, with the physical duration factor. -/
theorem occupation_unroot (r : Root) (g : ℂ → ℝ≥0∞) (hg : Measurable g) :
    occupation g (unroot r) = ENNReal.ofReal r.val.1 * (∫⁻ u : I, g (r.val.2 u)) := by
  sorry

/-- §1.1. The final σ-algebra on the orbit space is standard Borel. -/
theorem loop_standardBorel : StandardBorelSpace Loop := by
  sorry

/-- §1.1. A measurable choice of root exists independently of the choice in `rep`. -/
theorem exists_section : ∃ f : Loop → Root, Measurable f ∧ Function.RightInverse f unroot := by
  sorry

/-- §1.1. Duration, compact trace, diameter, containment and occupation are measurable. -/
theorem loop_observables {D : Set ℂ} (hD : IsOpen D) {g : ℂ → ℝ≥0∞} (hg : Measurable g) :
    Measurable duration ∧ Measurable compactTrace ∧ Measurable (fun l => Metric.diam (trace l)) ∧
    MeasurableSet (inside D) ∧ Measurable (occupation g) := by
  sorry

/-- §1.2. The image time reached at fraction u of a source path. -/
def clock (φ : ℂ → ℂ) (p : Arc) (u : I) : ℝ :=
  p.1 * ∫ s in (0 : ℝ)..(u : ℝ), ‖deriv φ (p.2 (projIcc 0 1 zero_le_one s))‖ ^ 2

/-- §1.2. Time change on source paths, extended by the identity off the source. -/
def sendArc (D : Set ℂ) (φ : ℂ → ℂ) (p : Arc) : Arc :=
  if p ∈ stays D ∧ 0 < p.1 then
    (clock φ p 1, path fun v =>
      φ (p.2 (Function.invFun (clock φ p) ((v : ℝ) * clock φ p 1))))
  else p

/-- §1.2. Time change on unrooted loops. -/
def sendLoop (D : Set ℂ) (φ : ℂ → ℂ) (l : Loop) : Loop :=
  unroot (root (sendArc D φ (rep l).val))

variable {D U V : Set ℂ} {φ : ℂ → ℂ}

/-- §1.2. The image clock is strictly increasing and reads the image at source times. -/
theorem clock_spec (hD : IsOpen D) (hf : DifferentiableOn ℂ φ D) (hi : InjOn φ D)
    (p : Arc) (hp : p ∈ stays D) (ht : 0 < p.1) :
    StrictMono (clock φ p) ∧ Continuous (clock φ p) ∧
    (sendArc D φ p).1 = clock φ p 1 ∧
    ∀ u : I, atTime (sendArc D φ p) (clock φ p u) = φ (p.2 u) := by
  sorry

/-- §1.2. The path and its new duration vary continuously on admissible arcs. -/
theorem continuousOn_sendArc (hD : IsOpen D) (hf : DifferentiableOn ℂ φ D) (hi : InjOn φ D) :
    ContinuousOn (sendArc D φ) {p : Arc | p ∈ stays D ∧ 0 < p.1} := by
  sorry

/-- §1.2. The measurable time change descends through the quotient. -/
theorem transport_measurable (hD : IsOpen D) (hf : DifferentiableOn ℂ φ D) (hi : InjOn φ D) :
    Measurable (sendArc D φ) ∧ Measurable (sendLoop D φ) ∧
    ∀ r : Root, sendLoop D φ (unroot r) = unroot (root (sendArc D φ r.val)) := by
  sorry

/-- §1.2. Transport commutes with joining consecutive arcs. -/
theorem transport_join (hD : IsOpen D) (hf : DifferentiableOn ℂ φ D) (hi : InjOn φ D)
    (p q : Arc) (hp : p ∈ stays D) (hq : q ∈ stays D) (ht : 0 < p.1) (hs : 0 < q.1)
    (he : p.2 1 = q.2 0) :
    sendArc D φ (join p q) = join (sendArc D φ p) (sendArc D φ q) := by
  sorry

/-- §1.2. The squared derivative weights occupation under a conformal time change. -/
theorem transport_occupation (hD : IsOpen D) (hf : DifferentiableOn ℂ φ D)
    (hi : InjOn φ D) (l : Loop) (hl : l ∈ inside D) (g : ℂ → ℝ≥0∞) (hg : Measurable g) :
    trace (sendLoop D φ l) = φ '' trace l ∧
    occupation g (sendLoop D φ l) =
      occupation (D.indicator fun z => ENNReal.ofReal (‖deriv φ z‖ ^ 2) * g (φ z)) l := by
  sorry

/-- §2.1. Independent real coordinates on the unit interval. -/
abbrev Noise := C(I, ℝ) × C(I, ℝ)

/-- §2.1. The planar unit bridge. -/
def noiseLaw : Measure Noise :=
  TauCeti.standardBrownianBridgeMeasure.prod TauCeti.standardBrownianBridgeMeasure

/-- §2.1. Bridge from x to y in time t, read at fractions of t. -/
def bridge (x y : ℂ) (t : ℝ) (b : Noise) : Arc :=
  (t, path fun u => x + (u : ℝ) • (y - x) +
    Real.sqrt t • (Complex.mk (b.1 u) (b.2 u)))

/-- §2.1. Heat density with respect to area for positive time. -/
def heat (t : ℝ) (x y : ℂ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-‖x - y‖ ^ 2 / (2 * t)) / (2 * Real.pi * t))

/-- §2.1. Fixed-time bridge probability multiplied by the free heat density. -/
def weighted (t : ℝ) (x y : ℂ) : Measure Arc :=
  heat t x y • noiseLaw.map (bridge x y t)

/-- §2.1. Integrated bridge measure restricted to paths staying in D. -/
def Q (D : Set ℂ) (x y : ℂ) : Measure Arc :=
  ((volume.restrict (Ioi (0 : ℝ))).bind fun t => weighted t x y).restrict (stays D)

/-- §2.1. Planar Brownian motion on the product of two real Wiener spaces. -/
def wienerPair := TauCeti.wienerMeasure.prod TauCeti.wienerMeasure

/-- §2.1. Initial segment of a planar Brownian path. -/
def segment (x : ℂ) (t : ℝ) (w : C(ℝ≥0, ℝ) × C(ℝ≥0, ℝ)) : Arc :=
  (t, path fun u =>
    let s := (t * (u : ℝ)).toNNReal
    x + Complex.mk (w.1 s) (w.2 s))

/-- §2.1. The bridge has the prescribed endpoints almost surely. -/
theorem bridge_endpoints (x y : ℂ) (t : ℝ) (ht : 0 < t) :
    ∀ᵐ b ∂noiseLaw, (bridge x y t b).2 0 = x ∧ (bridge x y t b).2 1 = y := by
  sorry

/-- §2.1. Split a weighted bridge at an interior time and integrate over the join point. -/
theorem bridge_split {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (x y : ℂ)
    (F : Arc → ℝ≥0∞) (hF : Measurable F) :
    (∫⁻ p, F p ∂weighted (s + t) x y) =
      ∫⁻ z : ℂ, ∫⁻ p, ∫⁻ q, F (join p q) ∂weighted t z y ∂weighted s x z := by
  sorry

/-- §2.1. The integrated bridge measures form a measurable family of σ-finite measures. -/
theorem measurable_Q (hD : IsOpen D) :
    Measurable (fun z : ℂ × ℂ => Q D z.1 z.2) ∧ ∀ x y, SigmaFinite (Q D x y) := by
  sorry

/-- §2.1. Localized continuous tests give finite integrals continuous in both endpoints. -/
theorem continuous_integral_Q (hD : IsOpen D) {K : Set ℂ} (hK : IsCompact K) (hKD : K ⊆ D)
    {a b : ℝ} (ha : 0 < a) (hab : a < b) (F : Arc → ℝ≥0∞) (hF : Continuous F)
    (hval : ∀ p, F p ≤ 1) (hs : ∀ p, F p ≠ 0 → p.1 ∈ Icc a b ∧ p ∈ stays K) :
    (∀ x y, (∫⁻ p, F p ∂Q D x y) < ∞) ∧
      Continuous (fun z : ℂ × ℂ => ∫⁻ p, F p ∂Q D z.1 z.2) := by
  sorry

/-- §2.1. Integrate the terminal point to recover Brownian segment occupation. -/
theorem bridge_disintegration (hD : IsOpen D) (x : ℂ) (F : Arc → ℝ≥0∞)
    (hF : Measurable F) :
    (∫⁻ y : ℂ, ∫⁻ p, F p ∂Q D x y) =
      ∫⁻ t in Ioi (0 : ℝ), ∫⁻ w, (stays D).indicator F (segment x t w) ∂wienerPair := by
  sorry

/-- §2.2. The duration density of the free rooted measure. -/
def times : Measure ℝ :=
  (volume.restrict (Ioi (0 : ℝ))).withDensity
    (fun t => ENNReal.ofReal ((2 * Real.pi * t ^ 2)⁻¹))

/-- §2.2. Rooted loop measure with distinguished time zero. -/
def rooted (D : Set ℂ) : Measure Root :=
  ((((volume : Measure ℂ).prod times).prod noiseLaw).map
    (fun a => root (bridge a.1.1 a.1.1 a.1.2 a.2))).restrict {r | r.val ∈ stays D}

/-- §2.2. Unrooted loop measure, keeping orientation and duration. -/
def Λ (D : Set ℂ) : Measure Loop := (rooted D).map unroot

/-- §2.2. Diameter of the unit planar bridge. -/
def X (b : Noise) : ℝ := Metric.diam (range (bridge 0 0 1 b).2)

/-- §2.2. The diameter of a unit bridge has finite second moment. -/
theorem diameter_moment : Integrable (fun b => X b ^ 2) noiseLaw := by
  sorry

/-- §2.2. Bound the mass above a diameter threshold in terms of area. -/
theorem mass_large (hD : IsOpen D) {ε : ℝ} (hε : 0 < ε) :
    Λ D {l | ε ≤ Metric.diam (trace l)} ≤
      volume D * ENNReal.ofReal ((∫ b, X b ^ 2 ∂noiseLaw) / (2 * Real.pi * ε ^ 2)) := by
  sorry

/-- §2.2. Support and σ-finiteness of loop measure, with infinite mass on nonempty opens. -/
theorem loop_mass (hD : IsOpen D) :
    SigmaFinite (Λ D) ∧ (∀ᵐ l ∂Λ D, l ∈ inside D ∧ 0 < Metric.diam (trace l)) ∧
    (D.Nonempty → Λ D univ = ⊤) := by
  sorry

/-- §2.2. Retaining loops contained in a smaller open set gives its loop measure. -/
theorem loop_restrict (hU : IsOpen U) (hD : IsOpen D) (hsub : U ⊆ D) :
    (Λ D).restrict (inside U) = Λ U := by
  sorry

/-- §2.3. Closing bridges integrated over their roots at one physical duration. -/
def rootedAt (D : Set ℂ) (t : ℝ) : Measure Root :=
  (((volume : Measure ℂ).prod noiseLaw).map
    (fun a => root (bridge a.1 a.1 t a.2))).restrict {r | r.val ∈ stays D}

/-- §2.3. Integrating over the root position gives invariance under every fixed shift. -/
theorem reroot (hD : IsOpen D) {t : ℝ} (ht : 0 < t) (u : I) :
    (rootedAt D t).map (fun r => shift r u) = rootedAt D t := by
  sorry

/-- §2.3. A mark in physical time converts the loop measure to diagonal path measures. -/
theorem mark_root (hD : IsOpen D) (F : Loop → ℝ≥0∞) (hF : Measurable F)
    (g : ℂ → ℝ≥0∞) (hg : Measurable g) :
    (∫⁻ l, F l * occupation g l ∂Λ D) =
      ∫⁻ x in D, ∫⁻ p, F (unroot (root p)) * g x ∂Q D x x := by
  sorry

/-- §3.1. Two labelled marks cut a loop into weighted arcs from x to y and back. -/
theorem two_marks (hD : IsOpen D) (F : Loop → ℝ≥0∞) (hF : Measurable F)
    (g h : ℂ → ℝ≥0∞) (hg : Measurable g) (hh : Measurable h) :
    (∫⁻ l, F l * occupation g l * occupation h l ∂Λ D) =
      ∫⁻ x in D, ∫⁻ y in D, ∫⁻ p, ∫⁻ q,
        F (unroot (root (join p q))) * g x * h y ∂Q D y x ∂Q D x y := by
  sorry

/-- §3.2. Disintegration on bounded opens gives transport for almost every endpoint. -/
theorem Q_transport_ae (hD : IsOpen D) (hV : IsOpen V)
    (hb : Bornology.IsBounded D) (hc : Bornology.IsBounded V)
    (hf : DifferentiableOn ℂ φ D) (hbij : BijOn φ D V) (x : ℂ) (hx : x ∈ D) :
    ∀ᵐ y ∂volume.restrict D, (Q D x y).map (sendArc D φ) = Q V (φ x) (φ y) := by
  sorry

/-- §3.2. Conformal transport holds for every interior pair, including equal endpoints. -/
theorem Q_transport (hD : IsOpen D) (hV : IsOpen V)
    (hf : DifferentiableOn ℂ φ D) (hbij : BijOn φ D V) {x y : ℂ} (hx : x ∈ D) (hy : y ∈ D) :
    (Q D x y).map (sendArc D φ) = Q V (φ x) (φ y) := by
  sorry

/-- §3.3. Conformal transport preserves unrooted loop measure with its image clock. -/
theorem conformal_invariance (hD : IsOpen D) (hV : IsOpen V)
    (hf : DifferentiableOn ℂ φ D) (hbij : BijOn φ D V) :
    (Λ D).map (sendLoop D φ) = Λ V := by
  sorry

/-- §4.1. Intensity with a nonnegative finite Poisson multiplier. -/
def intensity (D : Set ℂ) (θ : ℝ≥0) : Measure Loop := (θ : ℝ≥0∞) • Λ D

/-- §4.1. An increasing exhaustion by finite cutoffs in space and diameter. -/
def cutoff (n : ℕ) : Set Loop :=
  inside (Metric.ball 0 ((n : ℝ) + 1)) ∩
    {l | ((n : ℝ) + 1)⁻¹ ≤ Metric.diam (trace l)}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {N : Ω → Measure Loop} {θ : ℝ≥0}

/-- §4.1. The cutoff sets have finite intensity and exhaust the soup up to a null set. -/
theorem finite_cutoffs (hD : IsOpen D) (θ : ℝ≥0) :
    SigmaFinite (intensity D θ) ∧ (∀ n, intensity D θ (cutoff n) < ⊤) ∧
    intensity D θ (⋃ n, cutoff n)ᶜ = 0 := by
  sorry

/-- §4.1. Enumerate with multiplicities and obtain the simultaneous count statements. -/
theorem soup_enumeration (hD : IsOpen D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) :
    ∃ e : Ω → ℕ → Option Loop, Measurable e ∧
      ∀ᵐ ω ∂P, N ω = Measure.sum (fun i => (e ω i).elim 0 Measure.dirac) ∧
        (∀ n, N ω (cutoff n) < ⊤) ∧
        (∀ i l, e ω i = some l → l ∈ inside D ∧ 0 < Metric.diam (trace l)) ∧
        (0 < θ → ∀ A : Set ℂ, IsOpen A → A.Nonempty → A ⊆ D → N ω (inside A) = ⊤) := by
  sorry

/-- §4.1. Check Poisson existence and uniqueness using σ-finiteness from `finite_cutoffs`. -/
theorem soup_exists (hD : IsOpen D) (θ : ℝ≥0) :
    ∃! S : Measure (Measure Loop), IsPoissonRandomMeasure S id (intensity D θ) := by
  have := (finite_cutoffs hD θ).1
  refine ⟨_, Measure.isPoissonRandomMeasure_poissonLaw _, fun S hS => ?_⟩
  simpa only [Measure.map_id] using hS.hasLaw_poissonLaw.map_eq

/-- §4.2. Check Poisson restriction using `loop_observables` and `loop_restrict`. -/
theorem soup_restriction (hD : IsOpen D) (hU : IsOpen U) (hsub : U ⊆ D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) :
    IsPoissonRandomMeasure P (fun ω => (N ω).restrict (inside U)) (intensity U θ) ∧
    IndepFun (fun ω => (N ω).restrict (inside U))
      (fun ω => (N ω).restrict (inside U)ᶜ) P := by
  have hu := (loop_observables hU (g := fun _ => 1) measurable_const).2.2.2.1
  refine ⟨?_, hN.indepFun_restrict hu hu.compl disjoint_compl_right⟩
  simpa only [intensity, Measure.restrict_smul, loop_restrict hU hD hsub] using hN.restrict hu

/-- §4.2. Check Poisson mapping using `transport_measurable` and `conformal_invariance`. -/
theorem soup_transport (hD : IsOpen D) (hV : IsOpen V)
    (hf : DifferentiableOn ℂ φ D) (hbij : BijOn φ D V)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) :
    IsPoissonRandomMeasure P (fun ω => (N ω).map (sendLoop D φ)) (intensity V θ) := by
  have hm := (transport_measurable hD hf hbij.injOn).2.1
  have h := hN.map hm
  rw [intensity, Measure.map_smul _ hm.aemeasurable, conformal_invariance hD hV hf hbij] at h
  exact h

/-- §4.2. Check the law from `soup_restriction` with σ-finiteness supplied by `finite_cutoffs`. -/
theorem soup_restriction_law (hD : IsOpen D) (hU : IsOpen U) (hsub : U ⊆ D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) [SigmaFinite (intensity U θ)] :
    P.map (fun ω => (N ω).restrict (inside U)) = Measure.poissonLaw (intensity U θ) :=
  (soup_restriction hD hU hsub hN).1.hasLaw_poissonLaw.map_eq

/-- §4.2. Check the law from `soup_transport` with σ-finiteness supplied by `finite_cutoffs`. -/
theorem soup_transport_law (hD : IsOpen D) (hV : IsOpen V)
    (hf : DifferentiableOn ℂ φ D) (hbij : BijOn φ D V)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) [SigmaFinite (intensity V θ)] :
    P.map (fun ω => (N ω).map (sendLoop D φ)) = Measure.poissonLaw (intensity V θ) :=
  (soup_transport hD hV hf hbij hN).hasLaw_poissonLaw.map_eq

end TauCetiRoadmap.PlanarBrownianLoopSoup
