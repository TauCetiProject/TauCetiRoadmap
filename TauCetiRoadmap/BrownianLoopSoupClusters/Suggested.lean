module

public import Mathlib
public import TauCeti.Probability.PointProcess.Poisson.Construction
public import TauCeti.Probability.PointProcess.Poisson.IntegerValued
public import TauCeti.MeasureTheory.Measure.IntegerValued.Enumeration.LocallyFinite
public import TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested

/-!
# Small-intensity clusters of Brownian loops

**This file is not the roadmap.** The README is the definitive specification.
The import of the soup prototype keeps the same measurable loop carrier, trace, duration,
intensity and occurrence convention. Only its definitions are used here.
Theorems with `sorry` are targets. The proofs check two numerical bounds,
transfer events to a Poisson measure and apply the finite approximation target.
The README also requires compact-cluster measurability and the exponential moment
and almost sure finiteness consequences of the cluster tail.
-/

public section

noncomputable section

open MeasureTheory Set TauCeti.Probability Filter
open scoped ENNReal NNReal Classical

namespace TauCetiRoadmap.BrownianLoopSoupClusters

open TauCetiRoadmap.PlanarBrownianLoopSoup

/-- §1.1. Indices with a loop present, keeping repetitions. -/
def active {Y : Type*} (e : ℕ → Option Y) : Set ℕ := {i | e i ≠ none}

/-- §1.1. An enumeration with multiplicity of a point measure. -/
def Lists {Y : Type*} [MeasurableSpace Y] (e : ℕ → Option Y) (μ : Measure Y) : Prop :=
  μ = Measure.sum (fun i => (e i).elim 0 Measure.dirac)

/-- §1.1. An empty trace for missing indices. -/
def piece (e : ℕ → Option Loop) (i : ℕ) : Set ℂ := (e i).elim ∅ trace

/-- §1.1. Union before taking any closure. -/
def tracks (e : ℕ → Option Loop) (I : Set ℕ) : Set ℂ := ⋃ i ∈ I, piece e i

/-- §1.1. Connection through a finite chain with all indices in I. -/
def linked (e : ℕ → Option Loop) (I : Set ℕ) (i j : ℕ) : Prop :=
  i ∈ I ∩ active e ∧ j ∈ I ∩ active e ∧
    Relation.ReflTransGen (fun k l : ℕ =>
      k ∈ I ∧ l ∈ I ∧ (piece e k ∩ piece e l).Nonempty) i j

/-- §1.1. A nonempty connected subcollection. -/
def together (e : ℕ → Option Loop) (I : Set ℕ) : Prop :=
  I.Nonempty ∧ ∀ i ∈ I, ∀ j ∈ I, linked e I i j

/-- §1.1. Closure of the component through i, using only occurrences in I. -/
def cluster (e : ℕ → Option Loop) (I : Set ℕ) (i : ℕ) : Set ℂ :=
  closure (tracks e {j | linked e I i j})

/-- §1.2. A finite crossing including both boundary circles. -/
def crosses (e : ℕ → Option Loop) (x : ℂ) (r R : ℝ) (F : Finset ℕ) : Prop :=
  together e F ∧ (tracks e F ∩ Metric.closedBall x r).Nonempty ∧
    (tracks e F \ Metric.ball x R).Nonempty

/-- §1.2. k witnesses disjoint as collections of occurrences. -/
def pack (p : Finset ℕ → Prop) (k : ℕ) : Prop :=
  ∃ w : Fin k → Finset ℕ, (∀ j, p (w j)) ∧ Pairwise (fun i j => Disjoint (w i) (w j))

/-- §1.2. Crossing with every diameter between the given lower and upper bounds. -/
def band (e : ℕ → Option Loop) (x : ℂ) (r η δ : ℝ) : Prop :=
  ∃ F : Finset ℕ, crosses e x r (2*r) F ∧
    ∀ i ∈ F, Metric.diam (piece e i) ∈ Icc η δ

/-- §1.2. At least k distinct full clusters above threshold. -/
def many (e : ℕ → Option Loop) (ε : ℝ) (k : ℕ) : Prop :=
  ∃ v : Fin k → ℕ, (∀ j, v j ∈ active e ∧ ENNReal.ofReal ε ≤ Metric.ediam (cluster e univ (v j))) ∧
    Pairwise (fun i j => ¬ linked e univ (v i) (v j))

/-- §1.2. Events as functions of the enumeration. -/
theorem measurable_events (x : ℂ) (r R η δ ε : ℝ) (k : ℕ) :
    MeasurableSet {e | band e x r η δ} ∧
    MeasurableSet {e | pack (crosses e x r R) k} ∧
    MeasurableSet {e | many e ε k} := by sorry

/-- §1.2. A measurable, listing-invariant event has a representative on point measures.
The same representative works almost surely for every listing of the sampled measure. -/
theorem listing_event {Y : Type*} [MeasurableSpace Y] [StandardBorelSpace Y]
    (μ : Measure Y) [SigmaFinite μ] (A : Set (ℕ → Option Y)) (hA : MeasurableSet A)
    (hi : ∀ ν e f, Lists e ν → Lists f ν → (e ∈ A ↔ f ∈ A)) :
    ∃ B : Set (Measure Y), MeasurableSet B ∧
      ∀ᵐ ν ∂μ.poissonLaw, ∀ e, Lists e ν → (e ∈ A ↔ ν ∈ B) := by
  have hp := Measure.isPoissonRandomMeasure_poissonLaw μ
  obtain ⟨f, hf, he⟩ :=
    (measurable_id.aemeasurable).exists_ae_occurrence_enumeration_of_cover
      hp.ae_isIntegerValued (spanningSets μ) (measurableSet_spanningSets μ)
      (iUnion_spanningSets μ) fun i =>
        (hp.ae_lt_top (measurableSet_spanningSets μ i)
          (measure_spanningSets_lt_top μ i)).mono fun _ h => h.ne
  refine ⟨f ⁻¹' A, hf hA, ?_⟩
  filter_upwards [he] with ν hν
  exact fun e h => hi ν e (f ν) h hν

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- §2.1. Total cost coefficient for the large-loop alternative. -/
def cost : ℝ := 2048 * (1 + ∫ b, X b ^ 2 ∂noiseLaw)

/-- §2.1. Product of the two net sizes. -/
def pairs : ℝ := 200 * 400

/-- §2.1. Check of the induction at a single scale. -/
theorem induction_check {a b p q : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hs : 4 * a * b ≤ 1) (hq : 0 ≤ q) (h : q ≤ 2 * a) (step : p ≤ a + b * q ^ 2) :
    p ≤ 2 * a := by
  calc
    p ≤ a + b * q ^ 2 := step
    _ ≤ a + b * (2 * a) ^ 2 := by gcongr
    _ ≤ 2 * a := by nlinarith [mul_le_mul_of_nonneg_left hs ha]

variable {D : Set ℂ} {N : Ω → Measure Loop} {θ : ℝ≥0} {E : Ω → ℕ → Option Loop}

/-- §2.1. An upper bound for the smaller crossings gives one at the parent scale. -/
theorem scale_step (hD : IsOpen D) (hN : IsPoissonRandomMeasure P N (intensity D θ))
    (hm : Measurable E) (he : ∀ᵐ ω ∂P, Lists (E ω) (N ω))
    {r η δ q : ℝ} (hr : 0 < r) (hd : δ ≤ r) (hq : 0 ≤ q)
    (h : ∀ y, P.real {ω | band (E ω) y (r/16) η (min δ (r/16))} ≤ q) (x : ℂ) :
    P.real {ω | band (E ω) x r η δ} ≤
      (if δ ≤ r/16 then 0 else cost * θ) + pairs * q ^ 2 := by sorry

/-- §2.2. Supremal cluster diameter after retaining loops of size at most δ.
The supremum of an empty family is zero. -/
def largest (e : ℕ → Option Loop) (size : Loop → ℝ) (δ : ℝ) : ℝ≥0∞ :=
  let I := {i | ∃ l, e i = some l ∧ size l ≤ δ}
  ⨆ i ∈ I, Metric.ediam (cluster e I i)

section Small

variable (hD : IsOpen D) (hN : IsPoissonRandomMeasure P N (intensity D θ))
  (hm : Measurable E) (he : ∀ᵐ ω ∂P, Lists (E ω) (N ω))
  (ht : 4 * cost * pairs * θ ≤ 1)
include hD hN hm he ht

/-- §2.2. A double exponential in the number of scales. -/
theorem small_crossing (x : ℂ) {r : ℝ} (hr : 0 < r) (k : ℕ) :
    P.real {ω | band (E ω) x r 0 (r / 16 ^ k)} ≤
      (2 * cost * pairs * θ) ^ (2 ^ k : ℕ) / pairs := by sorry

/-- §2.2. Bound simultaneous macroscopic chains for a finite cover of the domain. -/
theorem small_anywhere {r : ℝ} (hr : 0 < r) (S : Finset ℂ)
    (hs : D ⊆ ⋃ x ∈ S, Metric.ball x r) (k : ℕ) :
    P.real {ω | ∃ F : Finset ℕ, together (E ω) F ∧
        3*r ≤ Metric.diam (tracks (E ω) F) ∧
        ∀ i ∈ F, Metric.diam (piece (E ω) i) ≤ r / 16 ^ k} ≤
      S.card * ((2 * cost * pairs * θ) ^ (2 ^ k : ℕ) / pairs) := by sorry

/-- §2.2. One diameter and one duration threshold hit every large connected subcollection. -/
theorem cutoff_control (hb : Bornology.IsBounded D) :
    ∀ᵐ ω ∂P, ∀ ε : ℝ, 0 < ε → ∃ δ t : ℝ, 0 < δ ∧ 0 < t ∧
      ∀ I : Set ℕ, together (E ω) I → ENNReal.ofReal ε ≤ Metric.ediam (tracks (E ω) I) →
        ∃ i ∈ I, ∃ l : Loop, E ω i = some l ∧
          δ < Metric.diam (trace l) ∧ t < duration l := by sorry

/-- §2.2. Small loops form only small clusters in both cutoffs, on one event. -/
theorem small_loop_limits (hb : Bornology.IsBounded D) :
    ∀ᵐ ω ∂P,
      Tendsto (largest (E ω) (fun l => Metric.diam (trace l))) (nhdsWithin 0 (Ioi 0)) (nhds 0) ∧
      Tendsto (largest (E ω) duration) (nhdsWithin 0 (Ioi 0)) (nhds 0) := by
  sorry

end Small

/-- §3.1. Event realized on k disjoint finite submeasures of a listed configuration. -/
def witnesses {Y : Type*} [MeasurableSpace Y] (A : Set (Measure Y))
    (e : ℕ → Option Y) (k : ℕ) : Prop :=
  pack (fun F => (∑ i ∈ F, (e i).elim 0 Measure.dirac) ∈ A) k

/-- §3.1. The error in the last-slot estimate factors into two nonnegative differences. -/
theorem slot_check (p a b c d : ℝ) :
    ((1-p)*a+p*c) * ((1-p)*b+p*d) - ((1-2*p)*a*b+p*(c*b+a*d)) =
      p^2*(c-a)*(d-b) := by ring

/-- §3.1. Iterated Poisson disjoint occurrence, only finite witnesses to a single event. -/
theorem poisson_packing {Y : Type*} [MeasurableSpace Y] [StandardBorelSpace Y]
    {μ : Measure Y} [SigmaFinite μ] {M : Ω → Measure Y} (hM : IsPoissonRandomMeasure P M μ)
    {e : Ω → ℕ → Option Y} (hm : Measurable e) (he : ∀ᵐ ω ∂P, Lists (e ω) (M ω))
    {A : Set (Measure Y)} (hA : MeasurableSet A) (ha : IsUpperSet A) (k : ℕ) :
    P.real {ω | witnesses A (e ω) k} ≤ P.real {ω | witnesses A (e ω) 1} ^ k := by sorry

section Bounded

variable (hD : IsOpen D) (hb : Bornology.IsBounded D)
  (hN : IsPoissonRandomMeasure P N (intensity D θ))
  (hm : Measurable E) (he : ∀ᵐ ω ∂P, Lists (E ω) (N ω))
  (ht : 4 * cost * pairs * θ ≤ 1)
include hD hb hN hm he ht

/-- §3.2. Disjoint crossings of any fixed annulus. -/
theorem crossing_tail (x : ℂ) {r R : ℝ} (hr : 0 < r) (hR : r < R) :
    ∃ q ∈ Ico (0 : ℝ) 1, ∀ k : ℕ, P.real {ω | pack (crosses (E ω) x r R) k} ≤ q ^ k := by
  sorry

/-- §3.2. Exponential tail of the number of macroscopic clusters. -/
theorem cluster_tail {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∃ q ∈ Ioo (0 : ℝ) 1, ∀ k : ℕ,
      P.real {ω | many (E ω) ε k} ≤ C * q ^ k := by sorry

/-- §4.1. The finite core indices label corresponding clusters at two resolutions.
Every unlabelled component on either side is small. -/
def Matches (e : ℕ → Option Loop) (ε : ℝ) (S F : Finset ℕ) : Prop :=
  (∀ i ∈ S, ∀ j ∈ S, linked e F i j ↔ linked e univ i j) ∧
  (∀ i ∈ S, Metric.hausdorffDist (cluster e F i) (cluster e univ i) ≤ ε) ∧
  ∀ I ∈ ({(F : Set ℕ), univ} : Set (Set ℕ)), ∀ i ∈ I ∩ active e,
    ENNReal.ofReal ε ≤ Metric.ediam (cluster e I i) → ∃ j ∈ S, linked e I i j

/-- §4.1. A single finite witness works along every exhaustion by finite sets of indices. -/
theorem finite_approximation :
    ∀ᵐ ω ∂P, ∀ ε : ℝ, 0 < ε → ∃ S W : Finset ℕ, S ⊆ W ∧ (W : Set ℕ) ⊆ active (E ω) ∧
      ∀ F : Finset ℕ, W ⊆ F → Matches (E ω) ε S F := by sorry

/-- §4.1. The proposed finite witness works along every increasing finite exhaustion
of present indices, simultaneously, even if some missing indices never appear. -/
theorem exhaustion :
    ∀ᵐ ω ∂P, ∀ ε : ℝ, 0 < ε → ∃ S : Finset ℕ, (S : Set ℕ) ⊆ active (E ω) ∧
      ∀ F : ℕ → Finset ℕ, Monotone F → (∀ i ∈ active (E ω), ∃ n, i ∈ F n) →
        ∀ᶠ n in atTop, Matches (E ω) ε S (F n) := by
  filter_upwards [finite_approximation hD hb hN hm he ht] with ω hω
  intro ε hε
  obtain ⟨S, W, hSW, hW, hmatch⟩ := hω ε hε
  refine ⟨S, fun i hi => hW (hSW hi), ?_⟩
  intro F hF hex
  have hall : ∀ᶠ n in atTop, ∀ i ∈ (W : Set ℕ), i ∈ F n := by
    refine (eventually_all_finite W.finite_toSet).2 fun i hi => ?_
    obtain ⟨m, hm'⟩ := hex i (hW hi)
    exact (eventually_ge_atTop m).mono fun n hn => hF hn hm'
  exact hall.mono fun n hn => hmatch (F n) (fun i hi => hn i hi)

end Bounded

end TauCetiRoadmap.BrownianLoopSoupClusters
