module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import TauCeti.Combinatorics.Graph.Connectivity.Component
public import TauCeti.Combinatorics.Graph.Incidence.Basic
public import TauCeti.GroupTheory.Perm.OrbitCount.Basic

/-!
# Edge separators of minor-sparse graphs: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
needed to state them. Multigraphs are Mathlib's `Graph V E`, with simplification
`Graph.toSimpleGraph` (a simple graph on the vertex set) and connectedness Tau Ceti's
`Graph.Connected`; simple graphs are Mathlib's `SimpleGraph`.

The headline theorems, all statable at the pins and all stated below:

* Mader's density bound for complete minors and its consequence that a multigraph without an `H`
  minor, `H` simple on `t ≥ 3` vertices, is `(2^(t-3), 0)`-minor-sparse (README 2.1);
* the theorem of Alon, Krivelevich and Sudakov: density `d ≥ d₀` forces complete minors of order
  `d / (10 √(ln d))` (README 2.2);
* rotation genus at most `g` gives `(3, 2g)`-minor-sparsity and excludes `K_h` for
  `(h - 3)(h - 4) > 12 g` (README 3.4);
* the separator theorem of Alon, Seymour and Thomas for multigraphs without a `K_h` minor
  (README 5.3(a));
* its edge form for multigraphs of bounded degree without a `K_h` minor, with at most
  `Δ h^(3/2) n^(1/2)` edges, parallel edges counted separately (README 7.1);
* the edge separator theorem of Joret, Lochet and Seweryn for simple graphs without a `K_t` minor
  and of bounded degree (README 7.4);
* the partition theorem: every multigraph of degree at most `Δ` has a partition into connected
  parts of bounded size whose cut edges are bounded by `n + K k / 2` for every `k` for which it is
  `(c, k)`-minor-sparse (README 9.2);
* recursive division, in its weighted vertex and edge forms and its size form for edges
  (README 10.2(a), (b) and the edge form of 10.2(c)).

A roadmap file cannot import another, so the minor relation of LaplacianSpectraAndSpanningTrees
§11.3, the existence of a minor model with pairwise disjoint connected branch sets joined by an
edge wherever the minor has one, is restated here field by field as `HasMinor`.

The other targets of the README (among them the minor form 1.2, the passages of Layer 4, the
haven theorem 5.2, tree decompositions and the line-graph theorems of Layers 6 and 7, 7.5, merging
rounds and their iteration, Layers 8 and 9.1, and the instances 9.3 and 10.3) are not restated
here.
-/

@[expose] public section

noncomputable section

universe u

namespace TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs

open scoped Graph

/-! ## Layer 1: Minor-sparse multigraphs -/

/-- 1.2: `H` is a minor of `G`: there are pairwise disjoint vertex sets of `G` indexed by the
vertices of `H`, each inducing a connected subgraph, with an edge of `G` between the sets of any
two adjacent vertices of `H`. This is the relation `IsMinor` of LaplacianSpectraAndSpanningTrees
§11.3, the existence of its `MinorModel`, field by field. -/
def HasMinor {V W : Type*} (G : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  ∃ branch : W → Set V, Pairwise (Function.onFun Disjoint branch) ∧
    (∀ w, (G.induce (branch w)).Connected) ∧
    ∀ w w', H.Adj w w' → ∃ x ∈ branch w, ∃ y ∈ branch w', G.Adj x y

/-- 1.1: a connected family of a multigraph `G`: a finite set of pairwise disjoint vertex sets of
`G`, each inducing a connected subgraph (so each is nonempty). -/
def IsConnectedFamily {V E : Type*} (G : Graph V E) (S : Finset (Set V)) : Prop :=
  (S : Set (Set V)).PairwiseDisjoint id ∧ ∀ A ∈ S, A ⊆ V(G) ∧ (G.induce A).Connected

/-- 1.1: the quotient graph `G / S` of a family `S` of vertex sets: the simple graph on `S` in
which two distinct members are adjacent when some edge of `G` has one end in each. -/
def quotientGraph {V E : Type*} (G : Graph V E) (S : Finset (Set V)) :
    SimpleGraph (S : Set (Set V)) :=
  SimpleGraph.fromRel fun A B ↦ ∃ x ∈ (A : Set V), ∃ y ∈ (B : Set V), G.Adj x y

/-- 1.1: `G` is `(c, k)`-minor-sparse: every connected family `S` has a quotient graph with at
most `c (|S| + k)` edges. By 1.2 this says that every minor `H` of the simplification of `G` has
at most `c (|V(H)| + k)` edges. -/
def IsMinorSparse {V E : Type*} (G : Graph V E) (c k : ℝ) : Prop :=
  ∀ S : Finset (Set V), IsConnectedFamily G S →
    ((quotientGraph G S).edgeSet.ncard : ℝ) ≤ c * (S.card + k)

/-! ## Layer 2: Excluded complete minors -/

/-- 2.1: **Mader's bound.** For `t ≥ 3`, a finite simple graph with at least one vertex and at
least `2^(t-3)` times as many edges as vertices has a `K_t` minor. (Diestel, Graph Theory,
Proposition 7.2.1, with the minimality step of the proof of Alon–Krivelevich–Sudakov, Theorem 1.)
-/
theorem hasMinor_completeGraph_of_two_pow_mul_card_le {W : Type*} [Fintype W] [Nonempty W]
    (G : SimpleGraph W) (t : ℕ) (ht : 3 ≤ t)
    (hG : 2 ^ (t - 3) * Fintype.card W ≤ G.edgeSet.ncard) :
    HasMinor G (SimpleGraph.completeGraph (Fin t)) := by
  sorry

/-- 2.1: a multigraph whose simplification has no `H` minor, for a simple graph `H` on `t ≥ 3`
vertices, is `(2^(t-3), 0)`-minor-sparse. -/
theorem isMinorSparse_of_not_hasMinor {V E W : Type*} [Fintype W] (G : Graph V E)
    (H : SimpleGraph W) (ht : 3 ≤ Fintype.card W) (hG : ¬ HasMinor G.toSimpleGraph H) :
    IsMinorSparse G (2 ^ (Fintype.card W - 3)) 0 := by
  sorry

/-- 2.2: **complete minors of order `d / √(ln d)`** (Alon, Krivelevich and Sudakov, Theorem 1).
There is `d₀` such that, for every integer `d ≥ d₀`, every finite simple graph with at least one
vertex and at least `d` times as many edges as vertices has a `K_s` minor for every natural
number `s ≤ d / (10 √(ln d))`. -/
theorem exists_hasMinor_completeGraph_of_density :
    ∃ d₀ : ℕ, ∀ d : ℕ, d₀ ≤ d → ∀ {W : Type u} [Fintype W] [Nonempty W] (G : SimpleGraph W),
      d * Fintype.card W ≤ G.edgeSet.ncard → ∀ s : ℕ,
        (s : ℝ) ≤ d / (10 * Real.sqrt (Real.log d)) →
          HasMinor G (SimpleGraph.completeGraph (Fin s)) := by
  sorry

/-! ## Layer 3: Rotation genus -/

/-- 3.1: the reversal of darts of a simple graph, as a permutation: the edge involution `α`. -/
def dartReversal {W : Type*} (H : SimpleGraph W) : Equiv.Perm H.Dart :=
  Function.Involutive.toPerm SimpleGraph.Dart.symm SimpleGraph.Dart.symm_involutive

/-- 3.1: a rotation system of a simple graph `H`: a permutation of the darts that keeps the vertex
at which each dart starts, and under which any two darts starting at a common vertex lie in one
cycle. -/
def IsRotationSystem {W : Type*} (H : SimpleGraph W) (σ : Equiv.Perm H.Dart) : Prop :=
  (∀ d, (σ d).fst = d.fst) ∧ ∀ d d' : H.Dart, d.fst = d'.fst → σ.SameCycle d d'

/-- 3.1: twice the genus `Γ(σ)` of a rotation system `σ`: `2 c(H) - n + e(H) - F(σ)`, where
`c(H)` counts the components, `F(σ)` the cycles of the face permutation `σ α` together with the
isolated vertices. -/
def twiceRotationGenus {W : Type*} (H : SimpleGraph W) (σ : Equiv.Perm H.Dart) : ℤ :=
  2 * (Nat.card H.ConnectedComponent : ℤ) - Nat.card W + H.edgeSet.ncard -
    (TauCeti.orbitCount (σ * dartReversal H) + {v : W | ∀ w, ¬ H.Adj v w}.ncard)

/-- 3.1: `H` has rotation genus at most `g`: some rotation system `σ` has `Γ(σ) ≤ g`. -/
def HasRotationGenusLE {W : Type*} (H : SimpleGraph W) (g : ℕ) : Prop :=
  ∃ σ : Equiv.Perm H.Dart, IsRotationSystem H σ ∧ twiceRotationGenus H σ ≤ 2 * g

/-- 3.4: **sparse minors from rotation genus.** A finite multigraph whose simplification has
rotation genus at most `g` is `(3, 2g)`-minor-sparse and has no `K_h` minor for any `h ≥ 3` with
`(h - 3)(h - 4) > 12 g`, in particular for `h = 5 + ⌊√(12 g)⌋`. -/
theorem isMinorSparse_of_hasRotationGenusLE {V E : Type*} (G : Graph V E) (hV : V(G).Finite)
    (g : ℕ) (hg : HasRotationGenusLE G.toSimpleGraph g) :
    IsMinorSparse G 3 (2 * g) ∧ ∀ h : ℕ, 3 ≤ h → 12 * g < (h - 3) * (h - 4) →
      ¬ HasMinor G.toSimpleGraph (SimpleGraph.completeGraph (Fin h)) := by
  sorry

/-! ## Layer 4: Balanced separators -/

/-- 4.1: the total weight `W = Σ_(v ∈ V(G)) w(v)` of a weight `w` on the vertices of `G`. -/
def totalWeight {V E : Type*} (G : Graph V E) (w : V → ℝ) : ℝ :=
  ∑ᶠ v ∈ V(G), w v

/-- 4.1: every `X`-flap, the vertex set of a component of `G - X`, has weight at most `a`. With
`a = W / 2` this says that `X` is a `w`-balanced vertex separator. -/
def FlapsWeighAtMost {V E : Type*} (G : Graph V E) (w : V → ℝ) (X : Set V) (a : ℝ) : Prop :=
  ∀ C : (G.deleteVerts X).toSimpleGraph.ConnectedComponent, ∑ᶠ v ∈ C.supp, w v ≤ a

/-- 4.1: every component of `G - F`, which keeps every vertex, has weight at most `a`. With
`a = W / 2` this says that `F` is a `w`-balanced edge separator. -/
def ComponentsWeighAtMost {V E : Type*} (G : Graph V E) (w : V → ℝ) (F : Set E) (a : ℝ) :
    Prop :=
  ∀ C : (G.deleteEdges F).toSimpleGraph.ConnectedComponent, ∑ᶠ v ∈ C.supp, w v ≤ a

/-! ## Layer 5: The separator theorem -/

/-- 5.3(a): **the separator theorem of Alon, Seymour and Thomas** (Proposition 1.3). Let
`h ≥ 1` and let `G` be a finite multigraph on `n` vertices with no `K_h` minor. For every weight
`w ≥ 0` some `w`-balanced vertex separator has at most `h^(3/2) n^(1/2)` vertices. -/
theorem exists_balanced_vertex_separator {V E : Type*} (G : Graph V E) (hV : V(G).Finite)
    (h : ℕ) (hh : 1 ≤ h)
    (hG : ¬ HasMinor G.toSimpleGraph (SimpleGraph.completeGraph (Fin h)))
    (w : V → ℝ) (hw : ∀ v, 0 ≤ w v) :
    ∃ X ⊆ V(G), (X.ncard : ℝ) ≤ (h : ℝ) ^ (3 / 2 : ℝ) * Real.sqrt V(G).ncard ∧
      FlapsWeighAtMost G w X (totalWeight G w / 2) := by
  sorry

/-! ## Layer 7: Edge separators at bounded degree -/

/-- 7.1: **edge separators of multigraphs from vertex separators.** Let `h ≥ 1` and let `G` be a
finite multigraph on `n` vertices with no `K_h` minor, every vertex having at most `Δ` non-loop
edges (parallel edges counted separately). For every weight `w ≥ 0` under which no vertex weighs
more than half the total, some `w`-balanced edge separator has at most `Δ h^(3/2) n^(1/2)` edges:
the non-loop edges at a balanced vertex separator of 5.3(a). The deleted edges are counted as edges
of `G`, parallel edges separately. -/
theorem exists_balanced_edge_separator_of_nonloopIncidenceCount_le {V E : Type*} (G : Graph V E)
    (hV : V(G).Finite) (hE : E(G).Finite) (h Δ : ℕ) (hh : 1 ≤ h)
    (hG : ¬ HasMinor G.toSimpleGraph (SimpleGraph.completeGraph (Fin h)))
    (hΔ : ∀ v ∈ V(G), G.nonloopIncidenceCount v ≤ Δ)
    (w : V → ℝ) (hw : ∀ v, 0 ≤ w v) (hw' : ∀ v ∈ V(G), w v ≤ totalWeight G w / 2) :
    ∃ F ⊆ E(G), (F.ncard : ℝ) ≤ Δ * (h : ℝ) ^ (3 / 2 : ℝ) * Real.sqrt V(G).ncard ∧
      ComponentsWeighAtMost G w F (totalWeight G w / 2) := by
  sorry

/-- 7.4: **the edge separator theorem of Joret, Lochet and Seweryn** (Theorem 1). Let `t ≥ 3`
and let `G` be a finite simple graph without a `K_t` minor, with `m` edges and every degree at
most `Δ`. For every weight `w ≥ 0` under which no vertex weighs more than half the total, some
`w`-balanced edge separator has at most `(t - 1) ⌊√((t - 3) m Δ) + Δ⌋` edges. The simple graph is
read as the multigraph `Graph.ofSimpleGraph G`, whose edges are those of `G`. -/
theorem exists_balanced_edge_separator {W : Type*} [Fintype W] (G : SimpleGraph W)
    [DecidableRel G.Adj] (t Δ : ℕ) (ht : 3 ≤ t)
    (hG : ¬ HasMinor G (SimpleGraph.completeGraph (Fin t))) (hΔ : ∀ v, G.degree v ≤ Δ)
    (w : W → ℝ) (hw : ∀ v, 0 ≤ w v)
    (hw' : ∀ v, w v ≤ totalWeight (Graph.ofSimpleGraph G) w / 2) :
    ∃ F ⊆ G.edgeSet, F.ncard ≤ (t - 1) *
        ⌊Real.sqrt (((t - 3 : ℕ) : ℝ) * G.edgeSet.ncard * Δ) + Δ⌋₊ ∧
      ComponentsWeighAtMost (Graph.ofSimpleGraph G) w F
        (totalWeight (Graph.ofSimpleGraph G) w / 2) := by
  sorry

/-! ## Layer 9: The partition theorem -/

/-- 9.2: **the partition theorem.** Let `c, a ≥ 1` and `Δ` be natural numbers, `b` the least
natural number with `2^b ≥ a Δ`, `R = 8 c b` and `K = (4 c + 1)^R (a Δ + 1)`. Every finite
multigraph `G` on `n` vertices with every degree (non-loop edges at a vertex, parallel edges
counted separately) at most `Δ` has a labelling `p` of its vertices whose nonempty parts are
connected and have at most `K` vertices, such that `a · e(P) ≤ n + K k / 2` for every real
`k ≥ 0` for which `G` is `(c, k)`-minor-sparse, `e(P)` being the number of edges whose ends have
different labels. The labelling does not depend on `k`. -/
theorem exists_connected_partition {V E : Type*} (G : Graph V E) (hV : V(G).Finite)
    (hE : E(G).Finite) (c a Δ : ℕ) (hc : 1 ≤ c) (ha : 1 ≤ a)
    (hΔ : ∀ x ∈ V(G), G.nonloopIncidenceCount x ≤ Δ) :
    let K := (4 * c + 1) ^ (8 * c * Nat.clog 2 (a * Δ)) * (a * Δ + 1)
    ∃ p : V → ℕ,
      (∀ i, {x | x ∈ V(G) ∧ p x = i}.Nonempty → (G.induce {x | x ∈ V(G) ∧ p x = i}).Connected) ∧
      (∀ i, {x | x ∈ V(G) ∧ p x = i}.ncard ≤ K) ∧
      ∀ k : ℝ, 0 ≤ k → IsMinorSparse G c k →
        (a : ℝ) * {e | ∃ x y, G.IsLink e x y ∧ p x ≠ p y}.ncard ≤ V(G).ncard + K * k / 2 := by
  sorry

/-! ## Layer 10: Recursive division -/

/-- 10.2(a): **division, weighted vertex form.** Let `𝒢` be a class of multigraphs closed under
induced subgraphs, and `β, γ ≥ 0`, such that every finite member on `s` vertices has, for every
weight, a balanced vertex separator of at most `β √s + γ` vertices. Then for every finite member
`G` on `n` vertices, every weight `w ≥ 0` and every `ε > 0`, some set of at most
`(2 + √2) β √(n / ε) + 2 γ / ε` vertices leaves only flaps of weight at most `ε W`. -/
theorem division_weighted_vertex {V E : Type*} (𝒢 : Set (Graph V E))
    (h𝒢 : ∀ G ∈ 𝒢, ∀ X ⊆ V(G), G.induce X ∈ 𝒢) (β γ : ℝ) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (hsep : ∀ G' ∈ 𝒢, V(G').Finite → ∀ w : V → ℝ, (∀ v, 0 ≤ w v) →
      ∃ X ⊆ V(G'), (X.ncard : ℝ) ≤ β * Real.sqrt V(G').ncard + γ ∧
        FlapsWeighAtMost G' w X (totalWeight G' w / 2))
    (G : Graph V E) (hG : G ∈ 𝒢) (hV : V(G).Finite) (w : V → ℝ) (hw : ∀ v, 0 ≤ w v)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ X ⊆ V(G), (X.ncard : ℝ) ≤ (2 + Real.sqrt 2) * β * Real.sqrt (V(G).ncard / ε) + 2 * γ / ε ∧
      FlapsWeighAtMost G w X (ε * totalWeight G w) := by
  sorry

/-- 10.2(b): **division, weighted edge form.** Let `𝒢` be a class of multigraphs closed under
induced subgraphs, and `β, γ ≥ 0`, such that every finite member on `s` vertices has a balanced
edge separator of at most `β √s + γ` edges for every weight under which no vertex weighs more
than half the total. Then for every finite member `G` on `n` vertices, every `ε > 0` and every
weight `w ≥ 0` under which no vertex weighs more than `ε W`, some set of at most
`(2 + √2) β √(n / ε) + 2 γ / ε` edges leaves only components of weight at most `ε W`. -/
theorem division_weighted_edge {V E : Type*} (𝒢 : Set (Graph V E))
    (h𝒢 : ∀ G ∈ 𝒢, ∀ X ⊆ V(G), G.induce X ∈ 𝒢) (β γ : ℝ) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (hsep : ∀ G' ∈ 𝒢, V(G').Finite → E(G').Finite → ∀ w : V → ℝ, (∀ v, 0 ≤ w v) →
      (∀ v ∈ V(G'), w v ≤ totalWeight G' w / 2) →
      ∃ F ⊆ E(G'), (F.ncard : ℝ) ≤ β * Real.sqrt V(G').ncard + γ ∧
        ComponentsWeighAtMost G' w F (totalWeight G' w / 2))
    (G : Graph V E) (hG : G ∈ 𝒢) (hV : V(G).Finite) (hE : E(G).Finite) (ε : ℝ) (hε : 0 < ε)
    (w : V → ℝ)
    (hw : ∀ v, 0 ≤ w v) (hwε : ∀ v ∈ V(G), w v ≤ ε * totalWeight G w) :
    ∃ F ⊆ E(G), (F.ncard : ℝ) ≤ (2 + Real.sqrt 2) * β * Real.sqrt (V(G).ncard / ε) + 2 * γ / ε ∧
      ComponentsWeighAtMost G w F (ε * totalWeight G w) := by
  sorry

/-- 10.2(c): **division, size form for edges.** Let `𝒢` be a class of multigraphs closed under
induced subgraphs, `β, γ ≥ 0` and `r > 0`, such that every finite connected member on `s > r`
vertices has a set of at most `β √s + γ` edges whose deletion leaves components of at most `s / 2`
vertices. Then every finite member on `n` vertices has a set of at most
`(2 + √2) β n / √r + 2 γ n / r` edges whose deletion leaves components of at most `r` vertices. -/
theorem division_size_edge {V E : Type*} (𝒢 : Set (Graph V E))
    (h𝒢 : ∀ G ∈ 𝒢, ∀ X ⊆ V(G), G.induce X ∈ 𝒢) (β γ r : ℝ) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (hr : 0 < r)
    (hsep : ∀ G' ∈ 𝒢, V(G').Finite → E(G').Finite → G'.Connected → r < V(G').ncard →
      ∃ F ⊆ E(G'), (F.ncard : ℝ) ≤ β * Real.sqrt V(G').ncard + γ ∧
        ComponentsWeighAtMost G' (fun _ ↦ 1) F (V(G').ncard / 2))
    (G : Graph V E) (hG : G ∈ 𝒢) (hV : V(G).Finite) (hE : E(G).Finite) :
    ∃ F ⊆ E(G), (F.ncard : ℝ) ≤ (2 + Real.sqrt 2) * β * V(G).ncard / Real.sqrt r +
        2 * γ * V(G).ncard / r ∧
      ComponentsWeighAtMost G (fun _ ↦ 1) F r := by
  sorry

end TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs
