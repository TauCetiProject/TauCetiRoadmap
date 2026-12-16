import Mathlib
import TauCeti.MeasureTheory.Group.Convolution.Power
import TauCeti.Probability.Process.MarkovChain

/-!
# Branching processes and random graphs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions
they need; every definition has a real body.

The Galton–Watson process is the one of the roadmap PopulationDynamics (Layer 1): the definitions
`gwKernel`, `IsGaltonWatson` and `extinctionProb` below, with the Markov kernel instance, are copied
verbatim from PopulationDynamics 1.1, 1.2 and 1.4, because a roadmap's file cannot import another
roadmap. The theorems `isLeast_extinctionProb` and `extinctionProb_eq_one_iff` of PopulationDynamics
1.4, used by the routes of 4.1 and 5.1, are not restated here. The binomial random graph `G(n, p)`
is Mathlib's `SimpleGraph.binomialRandom (Fin n) p`.

Suppliers used by the statements: Mathlib `SimpleGraph.binomialRandom`,
`SimpleGraph.ConnectedComponent.supp`, `SimpleGraph.fromRel`, `Kernel.ofFunOfCountable`,
`ProbabilityTheory.HasLaw`, `ProbabilityTheory.iIndepFun`,
`ProbabilityTheory.IdentDistrib`, `ProbabilityTheory.cond`, `ProbabilityTheory.binomial`,
`ProbabilityTheory.poissonMeasure`, `ProbabilityTheory.setBernoulli`,
`SimpleGraph.fromEdgeSet`, `ProbabilityTheory.variance` and `Set.projIcc`;
Tau Ceti `MeasureTheory.Measure.convolutionPower` and `TauCeti.Probability.markovChainLaw`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Set Asymptotics
open TauCeti.Probability
open scoped NNReal ENNReal

namespace TauCetiRoadmap.BranchingProcessesAndRandomGraphs

variable {Ω : Type*} [MeasurableSpace Ω]

/-! ## Conventions: the Galton–Watson process of PopulationDynamics -/

/-- Conventions (copied verbatim from PopulationDynamics 1.1): the generation
kernel of the Galton–Watson process with offspring law `ν`. -/
def gwKernel (ν : Measure ℕ) : Kernel ℕ ℕ :=
  Kernel.ofFunOfCountable fun n ↦ ν.convolutionPower n

/-- Conventions (copied verbatim from PopulationDynamics 1.1): for a probability measure `ν` the
generation kernel is a Markov kernel. -/
instance (ν : Measure ℕ) [IsProbabilityMeasure ν] : IsMarkovKernel (gwKernel ν) :=
  ⟨fun n ↦ inferInstanceAs (IsProbabilityMeasure (ν.convolutionPower n))⟩

/-- Conventions (copied verbatim from PopulationDynamics 1.2): `Z` is a
Galton–Watson process with offspring law `ν` started from one individual. -/
def IsGaltonWatson (ν : Measure ℕ) [IsProbabilityMeasure ν] (Z : ℕ → Ω → ℕ) (μ : Measure Ω) :
    Prop :=
  HasLaw (fun ω n ↦ Z n ω) (markovChainLaw (Measure.dirac 1) (gwKernel ν)) μ

/-- Conventions (copied verbatim from PopulationDynamics 1.4): the extinction
probability of the Galton–Watson process with offspring law `ν`. -/
def extinctionProb (ν : Measure ℕ) [IsProbabilityMeasure ν] : ℝ :=
  (markovChainLaw (Measure.dirac 1) (gwKernel ν)).real {x | ∃ n, x n = 0}

/-- Conventions: the total progeny `∑ₙ xₙ` of a sequence of generation sizes, in `ℕ∞`; it is `⊤`
exactly when infinitely many generations are nonempty. -/
def totalProgeny (x : ℕ → ℕ) : ℕ∞ :=
  ∑' n, (x n : ℕ∞)

/-- Conventions: the number of vertices of the connected component of `v` in `G`. -/
def componentSize {V : Type*} (G : SimpleGraph V) (v : V) : ℕ :=
  Nat.card (G.connectedComponentMk v).supp

/-- Conventions: the number of vertices of a largest connected component of a graph on a finite
vertex type; it is `0` on the empty vertex type. -/
def maxComponentSize {V : Type*} [Fintype V] (G : SimpleGraph V) : ℕ :=
  Finset.univ.sup (componentSize G)

/-- Conventions: the edge probability `c / n`, clipped to `[0, 1]`; it is `c / n` once `n ≥ c`,
and `0` at `n = 0`. -/
def edgeProb (c : ℝ) (n : ℕ) : unitInterval :=
  Set.projIcc 0 1 zero_le_one (c / n)

/-! ## Layer 1: hitting times and the total progeny -/

/-- 1.1 (hitting-time theorem; van der Hofstad, Theorem 3.14): let the steps `Yᵢ` be independent,
identically distributed and integer-valued with `Yᵢ ≥ −1` almost surely, and let
`S_s = k + Y₀ + ⋯ + Y_{s−1}`. Then `t` times the probability that `S` first hits `0` at time `t`
equals `k` times the probability that `S_t = 0`. -/
theorem natCast_mul_measure_firstHit_eq {μ : Measure Ω} [IsProbabilityMeasure μ] {Y : ℕ → Ω → ℤ}
    (hind : iIndepFun Y μ) (hident : ∀ i, IdentDistrib (Y i) (Y 0) μ μ)
    (hstep : ∀ i, ∀ᵐ ω ∂μ, -1 ≤ Y i ω) (k t : ℕ) :
    (t : ℝ≥0∞) * μ {ω | (∀ s < t, 0 < (k : ℤ) + ∑ i ∈ Finset.range s, Y i ω) ∧
        (k : ℤ) + ∑ i ∈ Finset.range t, Y i ω = 0} =
      k * μ {ω | (k : ℤ) + ∑ i ∈ Finset.range t, Y i ω = 0} :=
  sorry

/-- 1.2 (law of the total progeny; van der Hofstad, Theorem 3.13): for a Galton–Watson process
and `k ≥ 1`, `k P(T = k) = P(ξ₁ + ⋯ + ξ_k = k − 1)` for independent `ξᵢ` of law `ν`. -/
theorem IsGaltonWatson.natCast_mul_measure_totalProgeny_eq {ν : Measure ℕ}
    [IsProbabilityMeasure ν] {Z : ℕ → Ω → ℕ} {μ : Measure Ω} (h : IsGaltonWatson ν Z μ) {k : ℕ}
    (hk : 1 ≤ k) :
    (k : ℝ≥0∞) * μ {ω | totalProgeny (fun n ↦ Z n ω) = k} = ν.convolutionPower k {k - 1} :=
  sorry

/-- 1.3 (duality principle; van der Hofstad, Theorem 3.7): if the extinction probability `q` is
positive and `ν'` has masses `ν' {k} = q ^ (k − 1) ν {k}`, then the Galton–Watson process with
offspring law `ν`, conditioned to die out, is a Galton–Watson process with offspring law `ν'`. -/
theorem IsGaltonWatson.cond_extinct {ν ν' : Measure ℕ} [IsProbabilityMeasure ν]
    [IsProbabilityMeasure ν'] {Z : ℕ → Ω → ℕ} {μ : Measure Ω} (h : IsGaltonWatson ν Z μ)
    (hq : 0 < extinctionProb ν)
    (hν' : ∀ k : ℕ, ν' {k} = ν {k} * ENNReal.ofReal (extinctionProb ν ^ ((k : ℤ) - 1))) :
    IsGaltonWatson ν' Z (μ[|{ω | ∃ n, Z n ω = 0}]) :=
  sorry

/-! ## Layer 2: clusters of `G(n, p)` and branching processes -/

/-- 2.1 (van der Hofstad, Theorem 4.2): in `G(n, p)` the cluster of a vertex has at least `k`
vertices with probability at most the probability that a Galton–Watson process with offspring law
`Bin(n, p)` has total progeny at least `k`. -/
theorem binomialRandom_le_componentSize_le (n : ℕ) (p : unitInterval) (v : Fin n) (k : ℕ) :
    SimpleGraph.binomialRandom (Fin n) p {G | k ≤ componentSize G v} ≤
      markovChainLaw (Measure.dirac 1) (gwKernel (binomial n p))
        {x | (k : ℕ∞) ≤ totalProgeny x} :=
  sorry

/-- 2.2 (van der Hofstad, Theorem 4.3): in `G(n, p)` the cluster of a vertex has at least `k`
vertices with probability at least the probability that a Galton–Watson process with offspring law
`Bin(n − k, p)` has total progeny at least `k`. -/
theorem le_binomialRandom_le_componentSize (n : ℕ) (p : unitInterval) (v : Fin n) (k : ℕ) :
    markovChainLaw (Measure.dirac 1) (gwKernel (binomial (n - k) p))
        {x | (k : ℕ∞) ≤ totalProgeny x} ≤
      SimpleGraph.binomialRandom (Fin n) p {G | k ≤ componentSize G v} :=
  sorry

/-- 2.3 (van der Hofstad, Proposition 4.7): the number `Z_{≥k}` of vertices of `G(n, p)` in
clusters of size at least `k` has variance at most `n E[|C(v)| 1{|C(v)| ≥ k}]`. -/
theorem variance_card_le_componentSize_le (n : ℕ) (p : unitInterval) (v : Fin n) (k : ℕ) :
    Var[fun G : SimpleGraph (Fin n) ↦
        ((Finset.univ.filter fun w ↦ k ≤ componentSize G w).card : ℝ);
        SimpleGraph.binomialRandom (Fin n) p] ≤
      n * ∫ G, (if k ≤ componentSize G v then (componentSize G v : ℝ) else 0)
        ∂SimpleGraph.binomialRandom (Fin n) p :=
  sorry

/-- 2.4 (van der Hofstad, Theorem 3.20): the total progenies `T` of the Galton–Watson processes
with offspring laws `Bin(n, p)` and `Poi(np)` satisfy
`|P(T_bin ≥ k) − P(T_poi ≥ k)| ≤ n p² ∑_{s=1}^{k−1} P(T_poi ≥ s)`. -/
theorem abs_binomial_sub_poisson_totalProgeny_le (n : ℕ) (p : unitInterval) (k : ℕ) :
    |(markovChainLaw (Measure.dirac 1) (gwKernel (binomial n p))).real
          {x | (k : ℕ∞) ≤ totalProgeny x} -
        (markovChainLaw (Measure.dirac 1)
          (gwKernel (poissonMeasure ((n : ℝ≥0) * unitInterval.toNNReal p)))).real
          {x | (k : ℕ∞) ≤ totalProgeny x}| ≤
      (n : ℝ) * (p : ℝ) ^ 2 * ∑ s ∈ Finset.Ico 1 k,
        (markovChainLaw (Measure.dirac 1)
          (gwKernel (poissonMeasure ((n : ℝ≥0) * unitInterval.toNNReal p)))).real
          {x | (s : ℕ∞) ≤ totalProgeny x} :=
  sorry

/-! ## Layer 3: the subcritical phase -/

/-- 3.1 (van der Hofstad, (4.3.11)–(4.3.12)): if `n p ≤ λ` with `0 < λ < 1`, then for every `t`
the largest cluster of `G(n, p)` has more than `t` vertices with probability at most
`n e^{−t I_λ}`, where `I_λ = λ − 1 − log λ`. -/
theorem binomialRandom_lt_maxComponentSize_le {n : ℕ} {p : unitInterval} {lam : ℝ}
    (hlam0 : 0 < lam) (hlam1 : lam < 1) (hnp : n * (p : ℝ) ≤ lam) (t : ℕ) :
    (SimpleGraph.binomialRandom (Fin n) p).real {G | t < maxComponentSize G} ≤
      n * Real.exp (-(t * (lam - 1 - Real.log lam))) :=
  sorry

/-- 3.2 (van der Hofstad, Theorems 4.4 and 4.5): for `0 < c < 1`, the largest cluster of
`G(n, c/n)` divided by `log n` converges in probability to `1 / I_c`, `I_c = c − 1 − log c`. -/
theorem tendsto_maxComponentSize_div_log {c : ℝ} (hc0 : 0 < c) (hc1 : c < 1) {ε : ℝ}
    (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (SimpleGraph.binomialRandom (Fin n) (edgeProb c n)).real
        {G | ε < |(maxComponentSize G : ℝ) / Real.log n - 1 / (c - 1 - Real.log c)|})
      atTop (𝓝 0) :=
  sorry

/-! ## Layer 4: the supercritical phase -/

/-- 4.1 (van der Hofstad, Theorem 4.8): for `c > 1` and `ζ > 0` with `1 − ζ = e^{−cζ}`, for every
`a ∈ (1/2, 1)` there is `δ > 0` with `P(| |C_max| − ζ n | ≥ n^a) = O(n^{−δ})` in `G(n, c/n)`. -/
theorem exists_isBigO_abs_maxComponentSize_sub {c ζ : ℝ} (hc : 1 < c) (hζ0 : 0 < ζ)
    (hζ : 1 - ζ = Real.exp (-(c * ζ))) {a : ℝ} (ha : 1 / 2 < a) (ha1 : a < 1) :
    ∃ δ : ℝ, 0 < δ ∧ (fun n : ℕ ↦ (SimpleGraph.binomialRandom (Fin n) (edgeProb c n)).real
        {G | (n : ℝ) ^ a ≤ |(maxComponentSize G : ℝ) - ζ * n|}) =O[atTop]
      fun n : ℕ ↦ (n : ℝ) ^ (-δ) :=
  sorry

/-- 4.2 (van der Hofstad, Corollary 4.13 and Lemma 4.14): for `c > 1` there are `K > 0` and
`δ > 0` such that the probability that `G(n, c/n)` has two different clusters with at least
`K log n` vertices each is `O(n^{−δ})`. -/
theorem exists_isBigO_two_large_components {c : ℝ} (hc : 1 < c) :
    ∃ K : ℝ, 0 < K ∧ ∃ δ : ℝ, 0 < δ ∧
      (fun n : ℕ ↦ (SimpleGraph.binomialRandom (Fin n) (edgeProb c n)).real
        {G | ∃ v w, ¬ G.Reachable v w ∧ K * Real.log n ≤ componentSize G v ∧
          K * Real.log n ≤ componentSize G w}) =O[atTop]
      fun n : ℕ ↦ (n : ℝ) ^ (-δ) :=
  sorry

/-! ## Layer 5: percolation on the `b`-ary tree -/

/-- 5.1: the rooted `b`-ary tree on the words over `Fin b`, with root `[]`; the children of `u`
are the words `u ++ [i]`. -/
def kAryTree (b : ℕ) : SimpleGraph (List (Fin b)) :=
  SimpleGraph.fromRel fun u w ↦ ∃ i, w = u ++ [i]

/-- 5.1: Bernoulli bond percolation on the `b`-ary tree: the law of the graph of open edges when
each edge of `kAryTree b` is open with probability `p`, independently. -/
def treePercolation (b : ℕ) (p : unitInterval) : Measure (SimpleGraph (List (Fin b))) :=
  (setBer((kAryTree b).edgeSet, p)).map SimpleGraph.fromEdgeSet

/-- 5.1: the number of words of length `n` joined to the root `[]` by a walk of open edges. -/
def treeGeneration (b n : ℕ) (G : SimpleGraph (List (Fin b))) : ℕ :=
  Set.ncard {w : List (Fin b) | w.length = n ∧ G.Reachable [] w}

/-- 5.1 (Lyons–Peres, §5.2): under Bernoulli(`p`) percolation on the `b`-ary tree, the generation
sizes of the open cluster of the root form a Galton–Watson process with offspring law `Bin(b, p)`;
the cluster is infinite with probability `1 − q`, `q` the extinction probability of that process,
and this is positive exactly when `b p > 1`, or `b = 1` and `p = 1`. -/
theorem isGaltonWatson_treeGeneration (b : ℕ) (p : unitInterval) :
    IsGaltonWatson (binomial b p) (fun n G ↦ treeGeneration b n G) (treePercolation b p) ∧
      (treePercolation b p).real {G | (G.connectedComponentMk []).supp.Infinite} =
        1 - extinctionProb (binomial b p) ∧
      (0 < (treePercolation b p).real {G | (G.connectedComponentMk []).supp.Infinite} ↔
        1 < (b : ℝ) * p ∨ (b = 1 ∧ p = 1)) :=
  sorry

end TauCetiRoadmap.BranchingProcessesAndRandomGraphs
