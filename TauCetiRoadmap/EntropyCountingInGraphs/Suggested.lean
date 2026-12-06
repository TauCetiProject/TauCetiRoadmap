import Mathlib

/-!
# Entropy and counting in graphs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body.

Graphs are Mathlib `SimpleGraph`s on finite vertex types. A target graph `H` for homomorphisms is
an arbitrary relation `H : W → W → Prop` on a finite type, so loops are allowed; a map `f` counts
as a homomorphism from `G` when `H (f a) (f b)` for every ordered adjacent pair `(a, b)` of `G`.
Permanents are Mathlib's `Matrix.permanent`, perfect matchings are Mathlib's
`SimpleGraph.Subgraph.IsPerfectMatching`, and the bipartite graphs are Mathlib's
`SimpleGraph.IsBipartite` (2-colourable). The entropy `labelEntropy` of a label into a finite type
and the joint label `subLabel` are copied verbatim from EntropyAndSourceCoding §1.1, whose
`labelEntropy` puts into Lean the prose definition of ProbabilisticAndMetricNumberTheory §5.1a; a
roadmap's Lean file does not import another roadmap.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset

namespace TauCetiRoadmap.EntropyCountingInGraphs

/-! ## Layer 1: permanents and perfect matchings -/

/-- 1.1 Brégman's theorem: the permanent of a square `0/1` matrix is at most
`∏ i, (r i)! ^ (1 / r i)`, where `r i` is the sum of row `i`. A zero row contributes the factor
`1 ^ (0⁻¹) = 1`. -/
theorem permanent_le_prod_factorial_rpow {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℕ) (hA : ∀ i j, A i j ≤ 1) :
    (A.permanent : ℝ) ≤ ∏ i, ((∑ j, A i j).factorial : ℝ) ^ ((∑ j, A i j : ℝ)⁻¹) := by
  sorry

/-- 1.2 Alon and Friedland: the square of the number of perfect matchings of a finite graph is at
most the permanent of its adjacency matrix. -/
theorem ncard_isPerfectMatching_sq_le_permanent {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] :
    {M : G.Subgraph | M.IsPerfectMatching}.ncard ^ 2 ≤ (G.adjMatrix ℕ).permanent := by
  sorry

/-- 1.3 The Kahn–Lovász theorem: a finite graph has at most
`∏ v, (deg v)! ^ (1 / (2 deg v))` perfect matchings. -/
theorem ncard_isPerfectMatching_le_prod_factorial_rpow {V : Type*} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] :
    ({M : G.Subgraph | M.IsPerfectMatching}.ncard : ℝ) ≤
      ∏ v, ((G.degree v).factorial : ℝ) ^ ((2 * G.degree v : ℝ)⁻¹) := by
  sorry

/-! ## Layer 2: homomorphism counts by entropy -/

section Entropy

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1 The entropy, in nats, of a label `X : Ω → A` into a finite type:
`∑ a, negMulLog (μ (X = a))`. Copied verbatim from EntropyAndSourceCoding §1.1. -/
def labelEntropy {A : Type*} [Fintype A] (μ : Measure Ω) (X : Ω → A) : ℝ :=
  ∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))

/-- 2.1 The joint label `X_S = (X i)_{i ∈ S}` of the members of a family of labels indexed by a
finite set `S`. Copied verbatim from EntropyAndSourceCoding §1.1. -/
def subLabel {ι : Type*} {A : ι → Type*} (X : (i : ι) → Ω → A i) (S : Finset ι) :
    Ω → ((i : S) → A i) :=
  fun ω i => X i ω

/-- 2.1 The local entropy inequality: if `X ω ∈ S (Y ω)` for every `ω`, then
`H(Y) + d (H(Y, X) - H(Y)) ≤ log ∑ b, |S b| ^ d`. -/
theorem labelEntropy_add_mul_sub_le_log_sum {A B : Type*} [Fintype A] [Fintype B]
    [MeasurableSpace A] [MeasurableSingletonClass A] [MeasurableSpace B]
    [MeasurableSingletonClass B] (μ : Measure Ω) [IsProbabilityMeasure μ] {X : Ω → A}
    {Y : Ω → B} (hX : Measurable X) (hY : Measurable Y) (S : B → Finset A)
    (hS : ∀ ω, X ω ∈ S (Y ω)) (d : ℕ) :
    labelEntropy μ Y + d * (labelEntropy μ (fun ω ↦ (Y ω, X ω)) - labelEntropy μ Y) ≤
      Real.log (∑ b, ((S b).card : ℝ) ^ d) := by
  sorry

end Entropy

/-- 2.2 The number of homomorphisms from `G` to `H`: maps `f` of the vertices with
`H (f a) (f b)` whenever `a` and `b` are adjacent in `G`. -/
def homCount {V W : Type*} (G : SimpleGraph V) (H : W → W → Prop) : ℕ :=
  Nat.card {f : V → W // ∀ a b, G.Adj a b → H (f a) (f b)}

/-- 2.2 Kahn's bound for regular graphs: for a `d`-regular graph `G` on a linearly ordered finite
vertex set, with `p v` the number of neighbours of `v` below `v`,
`hom(G, H) ^ d ≤ ∏ v, hom(K_{p v, p v}, H)`. -/
theorem homCount_pow_le_prod_homCount_completeBipartiteGraph {V W : Type*} [Fintype V]
    [LinearOrder V] [Fintype W] (G : SimpleGraph V) [DecidableRel G.Adj] {d : ℕ}
    (hG : G.IsRegularOfDegree d) (H : W → W → Prop) :
    homCount G H ^ d ≤
      ∏ v, homCount (completeBipartiteGraph (Fin #{w | G.Adj v w ∧ w < v})
        (Fin #{w | G.Adj v w ∧ w < v})) H := by
  sorry

/-- 2.3 The Galvin–Tetali theorem: for a `d`-regular bipartite graph `G` on `n` vertices,
`hom(G, H) ^ (2 d) ≤ hom(K_{d,d}, H) ^ n`. -/
theorem homCount_pow_le_homCount_completeBipartiteGraph_pow {V W : Type*} [Fintype V]
    [Fintype W] (G : SimpleGraph V) [DecidableRel G.Adj] {d : ℕ} (hG : G.IsRegularOfDegree d)
    (hb : G.IsBipartite) (H : W → W → Prop) :
    homCount G H ^ (2 * d) ≤
      homCount (completeBipartiteGraph (Fin d) (Fin d)) H ^ Fintype.card V := by
  sorry

/-! ## Layer 3: independent sets in regular graphs -/

/-- 3.1 Zhao's swapping lemma: for every `k`, the ordered pairs `(A, B)` of independent sets with
`|A| + |B| = k` are as many as the ordered pairs `(A, B)` with no edge between `A` and `B`, with
`G[A ∪ B]` bipartite and with `|A| + |B| = k`. -/
theorem ncard_indepSet_pair_eq_ncard_bipartite_pair {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) :
    {p : Finset V × Finset V |
        G.IsIndepSet (p.1 : Set V) ∧ G.IsIndepSet (p.2 : Set V) ∧ #p.1 + #p.2 = k}.ncard =
      {p : Finset V × Finset V |
        (∀ a ∈ p.1, ∀ b ∈ p.2, ¬ G.Adj a b) ∧
          (G.induce ((p.1 ∪ p.2 : Finset V) : Set V)).IsBipartite ∧ #p.1 + #p.2 = k}.ncard := by
  sorry

/-- 3.2 The number of independent sets of a graph, the empty set included. -/
def indepSetCount {V : Type*} (G : SimpleGraph V) : ℕ :=
  Nat.card {s : Finset V // G.IsIndepSet (s : Set V)}

/-- 3.2 The Kahn–Zhao theorem: a `d`-regular graph on `n` vertices has at most
`(2 ^ (d + 1) - 1) ^ (n / (2 d))` independent sets, stated as
`i(G) ^ (2 d) ≤ (2 ^ (d + 1) - 1) ^ n`. -/
theorem indepSetCount_pow_le {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {d : ℕ} (hG : G.IsRegularOfDegree d) :
    indepSetCount G ^ (2 * d) ≤ (2 ^ (d + 1) - 1) ^ Fintype.card V := by
  sorry

end TauCetiRoadmap.EntropyCountingInGraphs
