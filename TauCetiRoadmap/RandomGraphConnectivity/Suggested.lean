import Mathlib
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic

/-!
# The random graph process and connectivity

The specification is README.md. These signatures illustrate the definitions and
headline theorems, not every implementation requirement. Each `sorry` is a target.
The local copy of `isolatedCount` keeps the exact body from RandomGraphs §11.3
without importing its logic and graphon prototypes.
-/

open Filter MeasureTheory ProbabilityTheory Topology unitInterval
open scoped NNReal

noncomputable section

namespace TauCetiRoadmap.RandomGraphConnectivity

variable {V : Type*}

/-- The product law of unit interval marks, including ignored diagonal marks. -/
def clocks (V : Type*) : Measure (Sym2 V → I) :=
  Measure.infinitePi fun _ => (volume : Measure I)

/-- Closed threshold, so the new edge is present at its arrival. -/
def atTime (U : Sym2 V → I) (t : I) : SimpleGraph V :=
  SimpleGraph.fromEdgeSet {e | U e ≤ t}

/-- §1.1. Window parameters, clipped to handle every finite order. -/
def logTime (a b : ℝ) (n : ℕ) : I :=
  Set.projIcc 0 1 zero_le_one ((a * Real.log n + b) / n)

/-- A pair enters step m when fewer than m eligible edges precede it.
A tied group enters together. -/
def atStep [Fintype V] (U : Sym2 V → I) (m : ℕ) : SimpleGraph V :=
  by
    classical
    exact SimpleGraph.fromEdgeSet {e |
      (Finset.univ.filter fun d : Sym2 V => ¬d.IsDiag ∧ U d < U e).card < m}

/-- First threshold. An empty set of times gives the top element 1. -/
def arrival (P : SimpleGraph V → Prop) (U : Sym2 V → I) : I :=
  sInf {t | P (atTime U t)}

/-- RandomGraphs §11.3. The number of isolated vertices of a finite graph. -/
def isolatedCount [Fintype V] (G : SimpleGraph V) : ℕ := by
  classical
  exact (Finset.univ.filter (fun x => ∀ y, ¬ G.Adj x y)).card

/-- §1.1. The marginal of the closed-threshold process. -/
theorem law_atTime [Finite V] (t : I) :
    (clocks V).map (fun U => atTime U t) = SimpleGraph.binomialRandom V t := by
  sorry

/-- §1.1. Conditional law by factorization, even for an impossible past graph. -/
theorem two_times [Finite V] (s t : I) (hst : s ≤ t) (hs : s < 1)
    (q : I) (hq : (q : ℝ) = ((t : ℝ) - s) / (1 - (s : ℝ)))
    (G : SimpleGraph V) (A : Set (SimpleGraph V)) :
    (clocks V).real {U | atTime U s = G ∧ atTime U t ∈ A} =
      (SimpleGraph.binomialRandom V s).real {G} *
      (SimpleGraph.binomialRandom V q).real {H | G ⊔ H ∈ A} := by
  sorry

/-- §1.1. The transition depends on the past only through the graph at s. -/
theorem history_transition [Finite V] {k : ℕ} (u : Fin k → I) (F : Fin k → SimpleGraph V)
    (s t : I) (hu : ∀ i, u i ≤ s) (hst : s ≤ t) (hs : s < 1)
    (q : I) (hq : (q : ℝ) = ((t : ℝ) - s) / (1 - (s : ℝ)))
    (G : SimpleGraph V) (A : Set (SimpleGraph V)) :
    (clocks V).real {U | (∀ i, atTime U (u i) = F i) ∧ atTime U s = G ∧ atTime U t ∈ A} =
      (clocks V).real {U | (∀ i, atTime U (u i) = F i) ∧ atTime U s = G} *
      (SimpleGraph.binomialRandom V q).real {H | G ⊔ H ∈ A} := by
  sorry

/-- §1.2. At every threshold the rank and time versions give the same graph. -/
theorem rank_coupling [Fintype V] :
    ∀ᵐ U ∂clocks V, ∀ t : I, atStep U (atTime U t).edgeSet.ncard = atTime U t := by
  sorry

/-- §1.2. On one full-measure event, all feasible steps occur in order. -/
theorem full_range [Fintype V] :
    ∀ᵐ U ∂clocks V, ∀ m : ℕ, m ≤ (Fintype.card V).choose 2 →
      (atStep U m).edgeSet.ncard = m ∧ ∃ t : I, atTime U t = atStep U m := by
  sorry

/-- §1.2. Each prescribed ordered prefix of eligible edges has the same mass. -/
theorem prefix_mass [Fintype V] {m : ℕ} (e : Fin m ↪ Sym2 V) (he : ∀ i, ¬ (e i).IsDiag) :
    (clocks V).real {U | ∀ i : Fin m,
      (atStep U (i.val + 1)).edgeSet \ (atStep U i.val).edgeSet = {e i}} =
      (((Fintype.card V).choose 2 - m).factorial : ℝ) /
        (((Fintype.card V).choose 2).factorial : ℝ) := by
  sorry

/-- §1.2. The process at a fixed feasible step is uniform. -/
theorem law_atStep [Fintype V] (m : ℕ) (hm : m ≤ (Fintype.card V).choose 2)
    (G : SimpleGraph V) :
    (clocks V).real {U | atStep U m = G} =
      if G.edgeSet.ncard = m then
        (((Fintype.card V).choose 2).choose m : ℝ)⁻¹ else 0 := by
  sorry

/-- §1.3. Closed hitting times for increasing properties of finite graphs. -/
theorem arrival_spec [Finite V] {P : SimpleGraph V → Prop}
    (hP : Monotone P) (hfull : P ⊤) :
    Measurable (arrival P) ∧
      ∀ (U : Sym2 V → I) (t : I), arrival P U ≤ t ↔ P (atTime U t) := by
  sorry

/-- All vertices incident to an edge lie in the same component, vacuously
true for the edgeless graph. -/
def singleBlock (G : SimpleGraph V) : Prop :=
  ∀ x ∈ G.support, ∀ y ∈ G.support, G.Reachable x y

/-- An isolated pair is born after s. Both endpoints were isolated at s
and the joining edge precedes every other edge incident to either. -/
def pairBirth (s : I) (x y : V) (U : Sym2 V → I) : Prop :=
  s < U s(x, y) ∧ ∀ z, z ≠ x → z ≠ y →
    U s(x, y) < U s(x, z) ∧ U s(x, y) < U s(y, z)

/-- §2.1. Probability of seeing a given nonempty vertex set as one component. -/
theorem component_mass [Fintype V] (p : I) (A : Finset V) (hA : A.Nonempty) :
    (SimpleGraph.binomialRandom V p).real
      {G | ∃ C : G.ConnectedComponent, C.supp = (A : Set V)} =
      (1 - (p : ℝ)) ^ (A.card * (Fintype.card V - A.card)) *
      (SimpleGraph.binomialRandom (↥A) p).real {G | G.Connected} := by
  sorry

/-- The expected-count bound using only k−1 internal edges and an empty cut. -/
def cutSum (n : ℕ) (p : I) : ℝ :=
  ∑ k ∈ Finset.Icc 2 (n / 2),
    (n.choose k : ℝ) * ((k.choose 2).choose (k - 1) : ℝ) *
      (p : ℝ) ^ (k - 1) * (1 - (p : ℝ)) ^ (k * (n - k))

/-- §2.1. A bad graph has a nontrivial component on at most half the vertices. -/
theorem fail_singleBlock_le [Fintype V] (p : I) :
    (SimpleGraph.binomialRandom V p).real {G | ¬ singleBlock G} ≤ cutSum (Fintype.card V) p := by
  sorry

/-- §2.2. A designated edge is the first of all 2n−3 incident clocks, after s. -/
theorem pairBirth_mass [Fintype V] (s : I) (x y : V) (hxy : x ≠ y) :
    (clocks V).real {U | pairBirth s x y U} =
      (1 - (s : ℝ)) ^ (2 * Fintype.card V - 3) / ((2 * Fintype.card V - 3 : ℕ) : ℝ) := by
  sorry

/-- §2.2. A uniform-in-time estimate, including the endpoints. -/
theorem fail_later_le [Fintype V] (hn : 2 ≤ Fintype.card V) (s : I) :
    (clocks V).real {U | ∃ t : I, s ≤ t ∧ ¬ singleBlock (atTime U t)} ≤
      cutSum (Fintype.card V) s + ((Fintype.card V).choose 2 : ℝ) *
        (1 - (s : ℝ)) ^ (2 * Fintype.card V - 3) / ((2 * Fintype.card V - 3 : ℕ) : ℝ) := by
  sorry

/-- §2.3. The cut estimate vanishes above the half-threshold scale. -/
theorem cutSum_tendsto_zero (a : ℝ) (ha : 1 / 2 < a) :
    Tendsto (fun n : ℕ => cutSum n (logTime a 0 n)) atTop (𝓝 0) := by
  sorry

/-- §2.3. Every nontrivial component is in a single block throughout the
late process, from any fixed fraction above one half of the threshold. -/
theorem singleBlock_late (a : ℝ) (ha : 1 / 2 < a) :
    Tendsto (fun n : ℕ => (clocks (Fin n)).real
      {U | ∀ t : I, logTime a 0 n ≤ t → singleBlock (atTime U t)}) atTop (𝓝 1) := by
  sorry

/-- §3.1. At a fixed fraction below threshold some vertex is still isolated. -/
theorem has_isolates (a : ℝ) (ha : a < 1) :
    Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (logTime a 0 n)).real
      {G | 0 < isolatedCount G}) atTop (𝓝 1) := by
  sorry

/-- §3.1. The window law at all fixed counts. -/
theorem isolates_window (p : ℕ → I) (c : ℝ)
    (hp : Tendsto (fun n : ℕ => n * (p n : ℝ) - Real.log n) atTop (𝓝 c)) (j : ℕ) :
    Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (p n)).real
      {G | isolatedCount G = j}) atTop
      (𝓝 (Real.exp (-Real.exp (-c)) * Real.exp (-c) ^ j / (j.factorial : ℝ))) := by
  sorry

/-- §3.2. Exact coincidence of arrival times, with probability tending to one. -/
theorem simultaneous_arrival :
    Tendsto (fun n : ℕ => (clocks (Fin n)).real
      {U | arrival SimpleGraph.Connected U =
        arrival (fun G => isolatedCount G = 0) U}) atTop (𝓝 1) := by
  sorry

/-- §3.2. Equivalent events throughout the edge-order process. -/
theorem simultaneous_steps :
    Tendsto (fun n : ℕ => (clocks (Fin n)).real
      {U | ∀ m : ℕ, (atStep U m).Connected ↔ isolatedCount (atStep U m) = 0})
      atTop (𝓝 1) := by
  sorry

/-- §3.3. Sharp connectivity profile. -/
theorem connected_window (p : ℕ → I) (c : ℝ)
    (hp : Tendsto (fun n : ℕ => n * (p n : ℝ) - Real.log n) atTop (𝓝 c)) :
    Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (p n)).real
      {G | G.Connected}) atTop (𝓝 (Real.exp (-Real.exp (-c)))) := by
  sorry

/-- §3.3. Gumbel limit for the centered and scaled connectivity time. -/
theorem arrival_cdf (x : ℝ) :
    Tendsto (fun n : ℕ => (clocks (Fin n)).real
      {U | n * (arrival SimpleGraph.Connected U : ℝ) - Real.log n ≤ x})
      atTop (𝓝 (Real.exp (-Real.exp (-x)))) := by
  sorry

/-- §3.3. Both outer regimes of the sharp threshold. -/
theorem connected_zero_one (p : ℕ → I) :
    (Tendsto (fun n : ℕ => n * (p n : ℝ) - Real.log n) atTop atBot →
      Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (p n)).real
        {G | G.Connected}) atTop (𝓝 0)) ∧
    (Tendsto (fun n : ℕ => n * (p n : ℝ) - Real.log n) atTop atTop →
      Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (p n)).real
        {G | G.Connected}) atTop (𝓝 1)) := by
  sorry

/-- §4.1. Transfer an increasing event from two binomial samples at one order. -/
theorem sandwich [Fintype V] (m : ℕ) (p q : I) (A : Set (SimpleGraph V)) (hA : IsUpperSet A) :
    (SimpleGraph.binomialRandom V p).real A -
      (SimpleGraph.binomialRandom V p).real {G | m < G.edgeSet.ncard} ≤
      (clocks V).real {U | atStep U m ∈ A} ∧
    (clocks V).real {U | atStep U m ∈ A} ≤
      (SimpleGraph.binomialRandom V q).real A +
      (SimpleGraph.binomialRandom V q).real {G | G.edgeSet.ncard < m} := by
  sorry

/-- §4.1. Concentration on the scale needed in the connectivity window. -/
theorem edgeCount_window (c : ℝ) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ => (SimpleGraph.binomialRandom (Fin n) (logTime 1 c n)).real
      {G | ε ≤ |2 * (G.edgeSet.ncard : ℝ) / n - Real.log n - c|})
      atTop (𝓝 0) := by
  sorry

/-- §4.2. The fixed edge count profile, with natural m and real division. -/
theorem connected_window_steps (m : ℕ → ℕ) (c : ℝ)
    (hm : Tendsto (fun n : ℕ => 2 * (m n : ℝ) / n - Real.log n) atTop (𝓝 c)) :
    Tendsto (fun n : ℕ => (clocks (Fin n)).real
      {U | (atStep U (m n)).Connected}) atTop (𝓝 (Real.exp (-Real.exp (-c)))) := by
  sorry

end TauCetiRoadmap.RandomGraphConnectivity
