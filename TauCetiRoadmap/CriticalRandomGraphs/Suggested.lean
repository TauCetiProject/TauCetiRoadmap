import Mathlib
import TauCeti.Probability.BrownianMotion.WienerMeasure
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic
import TauCeti.Probability.Distributions.Poisson.Measurability
import TauCeti.Probability.Distributions.Poisson.Sum
import TauCeti.Probability.Quantile.Discrete
import TauCetiRoadmap.BranchingProcessesAndRandomGraphs.Suggested

/-!
# Critical random graphs

**This file is not the roadmap.** The definitive specification is `README.md`. These
signatures illustrate the targets and conventions. Theorems have admitted proofs.
The import of the supplier prototype shares its `edgeProb`, `componentSize` and
`maxComponentSize`, which have no counterpart at the library pin. The law of the graph is
Mathlib's, and the Brownian input is Tau Ceti's actual Wiener measure. All paths use
compact-uniform convergence. The local Borel instances put the norm Borel structure on
Mathlib's `lp`; no new global instance is proposed in this file.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.CriticalRandomGraphs

open BranchingProcessesAndRandomGraphs

attribute [local instance] Classical.propDecidable

variable {n : ℕ}

/-! ## 1. Complete exploration -/

/-- The vertices already processed and the discovered vertices still waiting, before restart. -/
structure State (n : ℕ) where
  processed : Finset (Fin n)
  waiting : Finset (Fin n)

/-- Next vertex as a singleton, or the empty set at the end. Use the least label among
waiting vertices and restart from the least remaining vertex if necessary. -/
def current (s : State n) : Finset (Fin n) :=
  let candidates := if s.waiting = ∅ then Finset.univ \ s.processed else s.waiting
  if h : candidates.Nonempty then {candidates.min' h} else ∅

/-- Untouched vertices after choosing the next root, if a restart was needed. -/
def unseen (s : State n) : Finset (Fin n) :=
  Finset.univ \ (s.processed ∪ s.waiting ∪ current s)

/-- Vertices discovered by processing the current vertex. -/
def fresh (G : SimpleGraph (Fin n)) (s : State n) : Finset (Fin n) :=
  (unseen s).filter fun v ↦ ∃ u ∈ current s, G.Adj u v

/-- The state after processing k vertices, constant from n onwards. -/
def state (G : SimpleGraph (Fin n)) : ℕ → State n
  | 0 => ⟨∅, ∅⟩
  | k + 1 =>
    let s := state G k
    ⟨s.processed ∪ current s, (s.waiting \ current s) ∪ fresh G s⟩

/-- Unreflected walk with increments new neighbours minus one. -/
def walk (G : SimpleGraph (Fin n)) (k : ℕ) : ℤ :=
  ∑ i ∈ Finset.range (min k n), ((fresh G (state G i)).card - (1 : ℤ))

/-- The discrete reflection, also the number of possible surplus edges at this step. -/
def slots (G : SimpleGraph (Fin n)) (k : ℕ) : ℕ :=
  ((state G k).waiting \ current (state G k)).card

/-- A boundary between components, including the initial time. -/
def boundary (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  k = 0 ∨ ∀ j < k, walk G k < walk G j

/-- 1.1 Restart times, reflection and the untouched count. The two sets are disjoint
through the terminal state. The current vertex exists uniquely before that state. -/
theorem exploration_state (G : SimpleGraph (Fin n)) (k : ℕ) (hk : k ≤ n) :
    (state G k).processed.card = k ∧
    ((state G k).waiting = ∅ ↔ boundary G k) ∧
    (slots G k : ℤ) = walk G k - ⨅ j : Fin (k + 1), walk G j ∧
    (k < n → (unseen (state G k)).card + k + 1 + slots G k = n) ∧
    Disjoint (state G k).processed (state G k).waiting ∧
    (k < n → (current (state G k)).card = 1) ∧
    (k = n → (state G k).waiting = ∅ ∧ current (state G k) = ∅) := by
  sorry

/-- Consecutive strict descending records, including the boundary at zero. -/
def blocks (G : SimpleGraph (Fin n)) : Finset (ℕ × ℕ) :=
  ((Finset.range (n + 1)) ×ˢ (Finset.range (n + 1))).filter fun b ↦
    b.1 < b.2 ∧ boundary G b.1 ∧ boundary G b.2 ∧
      ∀ k ∈ Set.Ioo b.1 b.2, ¬boundary G k

/-- The vertices processed in the half-open step interval [l,r). -/
def vertices (G : SimpleGraph (Fin n)) (b : ℕ × ℕ) : Finset (Fin n) :=
  (state G b.2).processed \ (state G b.1).processed

/-- The number of possible extra edges in a block. -/
def opportunities (G : SimpleGraph (Fin n)) (b : ℕ × ℕ) : ℕ :=
  ∑ i ∈ Finset.Ico b.1 b.2, slots G i

/-- The number of edges between current and other waiting vertices throughout a block. -/
def surplus (G : SimpleGraph (Fin n)) (b : ℕ × ℕ) : ℕ :=
  ∑ i ∈ Finset.Ico b.1 b.2,
    let s := state G i
    ((s.waiting \ current s).filter fun v ↦ ∃ u ∈ current s, G.Adj u v).card

/-- 1.2 Components are exactly the blocks, with the correct size and cyclomatic number. -/
theorem blocks_components (G : SimpleGraph (Fin n)) :
    (∀ c : G.ConnectedComponent, ∃! b, b ∈ blocks G ∧ (vertices G b : Set (Fin n)) = c.supp) ∧
    ∀ b ∈ blocks G, (vertices G b).Nonempty ∧
      (∀ v ∈ vertices G b, (vertices G b : Set (Fin n)) = (G.connectedComponentMk v).supp ∧
        componentSize G v = b.2 - b.1) ∧
      (G.induce (vertices G b : Set (Fin n))).edgeSet.ncard =
        (b.2 - b.1 - 1) + surplus G b := by
  sorry

/-- Sort by decreasing length, breaking ties by exploration order. -/
def rankedBlocks (G : SimpleGraph (Fin n)) : List (ℕ × ℕ) :=
  (blocks G).toList.mergeSort fun b c ↦
    decide (b.2 - b.1 > c.2 - c.1 ∨ (b.2 - b.1 = c.2 - c.1 ∧ b.1 ≤ c.1))

/-- Rank zero is the largest block. Pad with empty intervals. -/
def block (G : SimpleGraph (Fin n)) (i : ℕ) : ℕ × ℕ :=
  (rankedBlocks G)[i]?.getD (0, 0)

/-- Component sizes in rank order. -/
def sizeAt (G : SimpleGraph (Fin n)) (i : ℕ) : ℕ :=
  (block G i).2 - (block G i).1

/-- 1.2 Compatibility with the supplier's maximum, including the graph on no vertices. -/
theorem largest_eq (G : SimpleGraph (Fin n)) :
    sizeAt G 0 = maxComponentSize G := by
  sorry

/-- Graphs producing the same history through k, without revealing surplus edges. -/
def history (G : SimpleGraph (Fin n)) (k : ℕ) : Set (SimpleGraph (Fin n)) :=
  {H | ∀ j ≤ k, state H j = state G j}

/-- Pairs queried before k. -/
def tested (G : SimpleGraph (Fin n)) (k : ℕ) : Set (Sym2 (Fin n)) :=
  {e | ∃ i < k, ∃ u ∈ current (state G i), ∃ v ∈ unseen (state G i), e = s(u, v)}

/-- 1.3 Exact cylinder of a history, including histories having zero probability. -/
theorem history_iff (G H : SimpleGraph (Fin n)) (k : ℕ) :
    H ∈ history G k ↔ ∀ e ∈ tested G k, (e ∈ H.edgeSet ↔ e ∈ G.edgeSet) := by
  sorry

/-- 1.3 Binomial transition under the history, expressed by factorization. -/
theorem transition (G : SimpleGraph (Fin n)) (p : unitInterval) (k : ℕ) (hk : k < n)
    (j : ℕ) :
    let μ := SimpleGraph.binomialRandom (Fin n) p
    μ {H | H ∈ history G k ∧ (fresh H (state H k)).card = j} =
      μ (history G k) * binomial (unseen (state G k)).card p {j} := by
  sorry

/-- 1.4 Given the walk, the ranked surplus counts have independent binomial laws. -/
theorem surplus_factorization (G : SimpleGraph (Fin n)) (p : unitInterval)
    (s : Finset ℕ) (x : ℕ → ℕ) :
    let μ := SimpleGraph.binomialRandom (Fin n) p
    μ {H | walk H = walk G ∧ ∀ i ∈ s, surplus H (block H i) = x i} =
      μ {H | walk H = walk G} * ∏ i ∈ s, binomial (opportunities G (block G i)) p {x i} := by
  sorry

/-! ## 2. Fluid and critical scales -/

/-- Largest root on [0,1] of the fluid return equation. -/
def returnTime (c : ℝ) : ℝ :=
  sSup {t : ℝ | t ∈ Icc (0 : ℝ) 1 ∧ 1 - t = Real.exp (-c * t)}

/-- Fluid limit of the unreflected walk. -/
def fluid (c t : ℝ) : ℝ :=
  let a := returnTime c
  if t ≤ a then 1 - Real.exp (-c * t) - t
  else (c - 1) * (t - a) - c * (t ^ 2 - a ^ 2) / 2

/-- 2.1 Uniform fluid approximation on the entire finite time grid. -/
theorem fluid_limit (c : ℝ) (hc : 0 ≤ c) (ε : ℝ) (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (SimpleGraph.binomialRandom (Fin n) (edgeProb c n)).real
      {G | ∃ k ≤ n, ε ≤ |(walk G k : ℝ) / n - fluid c ((k : ℝ) / n)|}) atTop (𝓝 0) := by
  sorry

/-- 2.2 Critical upper bound on the largest component, with absolute constant. -/
theorem critical_upper :
    ∃ C : ℝ, 0 < C ∧ ∀ n k : ℕ, 0 < k →
      (SimpleGraph.binomialRandom (Fin n) (edgeProb 1 n)).real
        {G | k ≤ maxComponentSize G} ≤ C * n / ((k : ℝ) * Real.sqrt k) := by
  sorry

/-- Vertical scaling h = n^(1/3). The horizontal scale is h². -/
def heightScale (n : ℕ) : ℝ := (n : ℝ) ^ ((1 : ℝ) / 3)

/-- Edge probability in the window, clipped to handle the finitely many exceptional n. -/
def criticalProb (lam : ℝ) (n : ℕ) : unitInterval :=
  Set.projIcc 0 1 zero_le_one ((1 + lam / heightScale n) / n)

/-- Native graph law in the window. -/
abbrev graphLaw (lam : ℝ) (n : ℕ) : Measure (SimpleGraph (Fin n)) :=
  SimpleGraph.binomialRandom (Fin n) (criticalProb lam n)

/-- Summed centred discoveries in the first k steps. -/
def noise (p : unitInterval) (G : SimpleGraph (Fin n)) (k : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (min k n),
    (((fresh G (state G i)).card : ℝ) - (unseen (state G i)).card * (p : ℝ))

/-- 2.3 Coupling of the random graph noise to centred Poisson steps. -/
theorem noise_coupling (lam T : ℝ) (hT : 0 < T) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop,
      ∃ μ : Measure (SimpleGraph (Fin n) × (ℕ → ℕ)), IsProbabilityMeasure μ ∧
        μ.map Prod.fst = graphLaw lam n ∧
        μ.map Prod.snd = Measure.infinitePi (fun _ : ℕ ↦ poissonMeasure 1) ∧
        ∀ x : ℝ, 0 < x →
          μ.real {z | ∃ k : ℕ, (k : ℝ) ≤ T * heightScale n ^ 2 ∧
            x ≤ |noise (criticalProb lam n) z.1 k -
              ∑ i ∈ Finset.range k, ((z.2 i : ℝ) - 1)|} ≤ C * heightScale n / x ^ 2 := by
  sorry

/-- 2.4 The predictable drift converges on each bounded time interval. -/
theorem drift_limit (lam T ε : ℝ) (hT : 0 < T) (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (graphLaw lam n).real {G |
      ∃ k : ℕ, (k : ℝ) ≤ T * heightScale n ^ 2 ∧
        let t := (k : ℝ) / heightScale n ^ 2
        ε ≤ |((walk G k : ℝ) - noise (criticalProb lam n) G k) / heightScale n -
          (lam * t - t ^ 2 / 2)|}) atTop (𝓝 0) := by
  sorry

/-- The path space with its compact-open topology. -/
abbrev PathSpace := C(ℝ≥0, ℝ)

/-- The polygon through the origin and scaled walk values at steps 1 to n, constant thereafter. -/
def polygon (G : SimpleGraph (Fin n)) : PathSpace :=
  ⟨fun t ↦ (∑ i ∈ Finset.range n,
      (((fresh G (state G i)).card : ℝ) - 1) *
        min 1 (max 0 ((t : ℝ) * heightScale n ^ 2 - (i : ℝ)))) / heightScale n,
    by fun_prop⟩

/-- The path with linear and parabolic drift, before reflection. -/
def drifted (lam : ℝ) (w : PathSpace) : PathSpace :=
  ⟨fun t ↦ w t + lam * (t : ℝ) - (t : ℝ) ^ 2 / 2, by fun_prop⟩

/-- 2.4 The functional limit on the original fixed vertex set. -/
theorem exploration_limit (lam : ℝ) :
    TendstoInDistribution (fun (n : ℕ) (G : SimpleGraph (Fin n)) ↦ polygon G)
      atTop (drifted lam) (graphLaw lam) TauCeti.wienerMeasure := by
  sorry

/-- Sum of squared rescaled sizes of components started at or after step m. -/
def lateMass (G : SimpleGraph (Fin n)) (m : ℕ) : ℝ :=
  ∑ b ∈ (blocks G).filter (fun b ↦ m ≤ b.1),
    (((b.2 - b.1 : ℕ) : ℝ) / heightScale n ^ 2) ^ 2

/-- 2.5 Control of the tail in exploration order, for each fixed point of the window. -/
theorem late_bound (lam T : ℝ) (hT : max 0 lam < T) :
    ∀ᶠ n : ℕ in atTop,
      (∫ G, lateMass G ⌊T * heightScale n ^ 2⌋₊ ∂graphLaw lam n) ≤ 2 / (T - lam) := by
  sorry

/-- 2.5 A deterministic conversion from exploration time to the ranked ℓ² tail.
At most one block can cross the cutoff m. -/
theorem rank_tail_le (G : SimpleGraph (Fin n)) (m K : ℕ) (hK : 0 < K) :
    (∑ i ∈ Finset.Ico (K + 1) n, ((sizeAt G i : ℝ) / heightScale n ^ 2) ^ 2) ≤
      lateMass G m + ((m : ℝ) / heightScale n ^ 2) ^ 2 / K := by
  sorry

/-! ## 3. Excursions on the half line -/

/-- Running reflection at the lower record. -/
def reflected (x : PathSpace) (t : ℝ≥0) : ℝ :=
  x t - sInf (x '' Icc 0 t)

/-- Excursion endpoints. -/
abbrev Ends := ℝ≥0 × ℝ≥0

/-- Finite excursions with both endpoints on the running minimum. -/
def IsExcursion (x : PathSpace) (e : Ends) : Prop :=
  e.1 < e.2 ∧ reflected x e.1 = 0 ∧ reflected x e.2 = 0 ∧
    ∀ t ∈ Ioo e.1 e.2, 0 < reflected x t

/-- Duration. -/
def duration (e : Ends) : ℝ := (e.2 : ℝ) - e.1

/-- Area in physical time, against Lebesgue measure. -/
def area (x : PathSpace) (e : Ends) : ℝ :=
  ∫ t : ℝ in Ioc (e.1 : ℝ) (e.2 : ℝ), reflected x t.toNNReal

/-- Strictly ranked exhaustive enumeration. -/
def Ranks (x : PathSpace) (es : ℕ → Ends) : Prop :=
  Set.range es = {e | IsExcursion x e} ∧ StrictAnti fun i ↦ duration (es i)

/-- The unique such enumeration when possible. A path with none gets all zeros. -/
def ranked (x : PathSpace) : ℕ → Ends :=
  if h : ∃ es, Ranks x es then h.choose else fun _ ↦ (0, 0)

/-- 3.1 Borel ranking and area maps, including the default branch. -/
theorem measurable_ranked :
    MeasurableSet {x | ∃ es, Ranks x es} ∧ Measurable ranked ∧
      Measurable (fun x i ↦ area x (ranked x i)) := by
  sorry

/-- Properties ensuring stability of individual intervals and the existence of all ranks. -/
def Regular (x : PathSpace) : Prop :=
  Tendsto x atTop atBot ∧
  (∀ t, ∃ u > t, 0 < reflected x u) ∧
  (∀ δ : ℝ≥0, 0 < δ → ∀ᶠ t in atTop, x (t + δ) < x t) ∧
  (∀ e : Ends, e.1 < e.2 → reflected x e.1 = 0 → reflected x e.2 = 0 →
    x e.1 = x e.2 → IsExcursion x e) ∧
  (∀ e f, IsExcursion x e → IsExcursion x f → duration e = duration f → e = f)

/-- 3.2 The parabolic Brownian path has the required contact and length properties. -/
theorem drifted_regular (lam : ℝ) :
    ∀ᵐ w ∂TauCeti.wienerMeasure, Regular (drifted lam w) := by
  sorry

/-- 3.2 Every regular path has a unique strict ranking of all its excursions. -/
theorem Regular.ranks {x : PathSpace} (hx : Regular x) : ∃! es, Ranks x es := by
  sorry

/-- Scaled discrete endpoints. -/
def scaled (n : ℕ) (b : ℕ × ℕ) : Ends :=
  (((b.1 : ℝ) / heightScale n ^ 2).toNNReal,
   ((b.2 : ℝ) / heightScale n ^ 2).toNNReal)

/-- Mean surplus count conditional on the walk in the window. -/
def meanMarks (lam : ℝ) (G : SimpleGraph (Fin n)) (b : ℕ × ℕ) : ℝ :=
  (criticalProb lam n : ℝ) * opportunities G b

/-- 3.3 Matching in both directions along arbitrary subsequences. When a nondegenerate
interval converges, its mean surplus tends to the area. Blocks starting by any fixed
scaled time have uniformly bounded scaled ends for all sufficiently large indices. -/
theorem match_blocks {j : ℕ → ℕ} (hj : Tendsto j atTop atTop)
    (G : ∀ m : ℕ, SimpleGraph (Fin (j m))) {x : PathSpace} (hx : Regular x)
    (hG : Tendsto (fun m ↦ polygon (G m)) atTop (𝓝 x)) (lam : ℝ) :
    (∀ e, IsExcursion x e → ∃ b : ℕ → ℕ × ℕ,
      (∀ m, b m ∈ blocks (G m) ∨ j m = 0) ∧
      Tendsto (fun m ↦ scaled (j m) (b m)) atTop (𝓝 e)) ∧
    (∀ b : ℕ → ℕ × ℕ, (∀ᶠ m in atTop, b m ∈ blocks (G m)) →
      ∀ e : Ends, e.1 < e.2 → Tendsto (fun m ↦ scaled (j m) (b m)) atTop (𝓝 e) →
        IsExcursion x e ∧
        Tendsto (fun m ↦ meanMarks lam (G m) (b m)) atTop (𝓝 (area x e))) ∧
    (∀ T : ℝ≥0, ∃ U : ℝ≥0, ∀ᶠ m : ℕ in atTop, ∀ b ∈ blocks (G m),
      (scaled (j m) b).1 ≤ T → (scaled (j m) b).2 ≤ U) := by
  sorry

/-- Ranked lengths as an unbundled sequence. -/
def lengths (x : PathSpace) (i : ℕ) : ℝ := duration (ranked x i)

/-- 3.4 Square summability and quantitative transfer of the late tail to Brownian paths. -/
theorem excursion_tail (lam : ℝ) :
    (∀ᵐ w ∂TauCeti.wienerMeasure, Memℓp (lengths (drifted lam w)) 2) ∧
    ∀ T : ℝ, max 0 lam < T →
      (∫⁻ w, ∑' i : ℕ, if T < ((ranked (drifted lam w) i).1 : ℝ)
        then ENNReal.ofReal ((lengths (drifted lam w) i) ^ 2)
        else 0 ∂TauCeti.wienerMeasure) ≤ ENNReal.ofReal (2 / (T - lam)) := by
  sorry

/-! ## 4. The joint limit -/

/-- The ambient space of size vectors, with its norm topology. -/
abbrev SizeVec := lp (fun _ : ℕ ↦ ℝ) 2

local instance : MeasurableSpace SizeVec := borel _
local instance : BorelSpace SizeVec := ⟨rfl⟩

/-- Package a square summable sequence in the normed space, using zero off that domain. -/
def pack (z : ℕ → ℝ) : SizeVec :=
  if h : Memℓp z 2 then ⟨z, h⟩ else 0

/-- The sorted component sizes divided by the time scale. -/
def sizes (G : SimpleGraph (Fin n)) : SizeVec :=
  pack fun i ↦ sizeAt G i / heightScale n ^ 2

/-- 4.1 The actual coordinates in the normed space, and measurability on all paths. -/
theorem ranked_sizes_api :
    (∀ n : ℕ, ∀ G : SimpleGraph (Fin n), ∀ i, sizes G i = (sizeAt G i : ℝ) / heightScale n ^ 2) ∧
    Measurable (fun x ↦ pack (lengths x)) := by
  sorry

/-- 4.1 Joint convergence of paths, sizes in ℓ² and mean counts in the product topology. -/
theorem ranked_limit (lam : ℝ) :
    TendstoInDistribution
      (fun (n : ℕ) (G : SimpleGraph (Fin n)) ↦
        (polygon G, sizes G, fun i ↦ meanMarks lam G (block G i))) atTop
      (fun w : PathSpace ↦
        let x := drifted lam w
        (x, pack (lengths x), fun i ↦ area x (ranked x i)))
      (graphLaw lam) TauCeti.wienerMeasure := by
  sorry

/-- Natural-valued sample via Tau Ceti's lower quantile, extended by zero at both endpoints. -/
def draw (ρ : Measure ℕ) (u : unitInterval) : ℕ :=
  if (u : ℝ) ∈ Ioo (0 : ℝ) 1 then ⌊(ρ.map (Nat.cast : ℕ → ℝ)).quantile u⌋₊ else 0

/-- Independent mark uniforms. -/
abbrev uniforms : Measure (ℕ → unitInterval) :=
  Measure.infinitePi (fun _ : ℕ ↦ (volume : Measure unitInterval))

/-- Mark counts in descending excursion order. -/
def marks (x : PathSpace) (u : ℕ → unitInterval) (i : ℕ) : ℕ :=
  draw (poissonMeasure (area x (ranked x i)).toNNReal) (u i)

/-- 4.2 Conditional distribution of the counts, using an independent uniform sequence. -/
theorem marks_law :
    Measurable (fun z : PathSpace × (ℕ → unitInterval) ↦ marks z.1 z.2) ∧
    ∀ x : PathSpace, (uniforms.map (marks x)) =
      Measure.infinitePi (fun i ↦ poissonMeasure (area x (ranked x i)).toNNReal) := by
  sorry

/-- 4.2 Stability of the inverse transform, including mean zero. -/
theorem draw_limit {m : ℕ → ℕ} {p : ℕ → unitInterval} {r : ℝ≥0}
    (hp : Tendsto (fun n ↦ (p n : ℝ)) atTop (𝓝 0))
    (hr : Tendsto (fun n ↦ (m n : ℝ) * (p n : ℝ)) atTop (𝓝 (r : ℝ))) :
    ∀ᵐ u : unitInterval ∂volume,
      ∀ᶠ n in atTop, draw (binomial (m n) (p n)) u = draw (poissonMeasure r) u := by
  sorry

/-- 4.3 Joint fixed-window limit in path space, ℓ² and the product of discrete count spaces. -/
theorem critical_limit (lam : ℝ) :
    TendstoInDistribution
      (fun (n : ℕ) (G : SimpleGraph (Fin n)) ↦
        (polygon G, sizes G, fun i ↦ surplus G (block G i))) atTop
      (fun z : PathSpace × (ℕ → unitInterval) ↦
        let x := drifted lam z.1
        (x, pack (lengths x), marks x z.2))
      (graphLaw lam) (TauCeti.wienerMeasure.prod uniforms) := by
  sorry

/-- 4.3 Two-sided order of every fixed rank throughout the critical window. -/
theorem size_window (lam : ℝ) (i : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ a b : ℝ, 0 < a ∧ a < b ∧ ∀ᶠ n : ℕ in atTop,
      1 - ε < (graphLaw lam n).real {G |
        a * heightScale n ^ 2 < (sizeAt G i : ℝ) ∧ (sizeAt G i : ℝ) < b * heightScale n ^ 2} := by
  sorry

end TauCetiRoadmap.CriticalRandomGraphs
