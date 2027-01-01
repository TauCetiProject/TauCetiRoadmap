import Mathlib
import TauCeti.Combinatorics.Ramsey.Basic

/-!
# Graph Ramsey numbers: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems and the interface lemmas they are stated through against the pinned Mathlib and
Tau Ceti, each with `sorry`, together with the definitions they need; every definition has a real
body. The README's Checks (small values such
as `R(C₄, C₄) = 6` and the Goodman minimum counts) are not restated.

A colouring of the edges of the complete graph on `Fin n` with colours in `K` is Mathlib's
`SimpleGraph.TopEdgeLabeling (Fin n) K`, and the edges of colour `k` form `C.labelGraph k`. A
copy of a graph `H` in a graph `G` is Mathlib's `H ⊑ G` (`SimpleGraph.IsContained`). For a family
of target graphs `H k`, one for each colour `k`, `GraphRamseyProp H n` says that every such
colouring has, for some colour `k`, a copy of `H k` in colour `k`; `graphRamseyNumber H` is the
infimum in `ℕ` of the `n` with this property. It extends Tau Ceti's `TauCeti.ramseyNumber`, which
is the case of complete targets (0.3).

The two-colour number `R(G, H)` is `graphRamseyNumber₂ G H`: colour `0` asks for `G` and colour
`1` for `H`. It is the family form over `Fin 2` (`pairFamily`), so every general result applies
to it, and 0.5 restates it in the red/blue form that textbook arguments use.

Conventions: `pathGraph n` has `n` vertices; `cycleGraph n` is a cycle for `n ≥ 3`; the star
`K_{1,a}` is `starGraph (0 : Fin (a + 1))`, with `a` leaves; `n` disjoint copies of `Kₘ` are
`(⊥ : SimpleGraph (Fin n)) □ (⊤ : SimpleGraph (Fin m))`, so `nK₂` is a matching of `n` edges and
`nK₃` is `n` disjoint triangles; the book `bookGraph n` is `n` triangles on a common edge.
-/

noncomputable section

open SimpleGraph Finset

namespace TauCetiRoadmap.GraphRamseyNumbers

universe u

/-! ## Layer 0: the graph Ramsey number -/

/-- 0.1 The graph Ramsey property: every colouring of the edges of the complete graph on `n`
vertices with colours in `K` has, for some colour `k`, a copy of `H k` in colour `k`. -/
def GraphRamseyProp {K : Type*} {W : K → Type u} (H : (k : K) → SimpleGraph (W k)) (n : ℕ) :
    Prop :=
  ∀ C : TopEdgeLabeling (Fin n) K, ∃ k : K, H k ⊑ C.labelGraph k

/-- 0.1 The graph Ramsey number: the infimum in `ℕ` of the numbers of vertices with the graph
Ramsey property. By 0.2 it is the least such number for finitely many finite targets. -/
def graphRamseyNumber {K : Type*} {W : K → Type u} (H : (k : K) → SimpleGraph (W k)) : ℕ :=
  sInf {n | GraphRamseyProp H n}

/-- 0.2 Existence and upward closure: for finitely many colours and finite target graphs, the
property holds on `n` vertices exactly when `n` is at least the graph Ramsey number. -/
theorem graphRamseyProp_iff_graphRamseyNumber_le {K : Type*} [Finite K] {W : K → Type u}
    [∀ k, Finite (W k)] (H : (k : K) → SimpleGraph (W k)) (n : ℕ) :
    GraphRamseyProp H n ↔ graphRamseyNumber H ≤ n := by
  sorry

/-- 0.2 The property transfers to any finite vertex type with at least `n` vertices: every
colouring of its complete graph has, for some colour `k`, a copy of `H k` in colour `k`. This is
how the property is used inside neighbourhoods and other vertex subsets. -/
theorem GraphRamseyProp.exists_isContained {K : Type*} {W : K → Type u}
    {H : (k : K) → SimpleGraph (W k)} {n : ℕ} (h : GraphRamseyProp H n) {U : Type*} [Fintype U]
    (hn : n ≤ Fintype.card U) (C : TopEdgeLabeling U K) :
    ∃ k : K, H k ⊑ C.labelGraph k := by
  sorry

/-- 0.3 Complete targets give Tau Ceti's Ramsey numbers of complete graphs, for every type of
colours. -/
theorem graphRamseyNumber_top_eq_ramseyNumber {K : Type*} (f : K → ℕ) :
    graphRamseyNumber (fun k ↦ (⊤ : SimpleGraph (Fin (f k)))) = TauCeti.ramseyNumber f := by
  sorry

/-- 0.4 Monotonicity: a copy of each target in a larger target can only raise the number.
With 0.3 this gives `R(H) ≤ R(|H k|)ₖ`, the Ramsey number of the targets' orders. -/
theorem graphRamseyNumber_mono {K : Type*} [Finite K] {W W' : K → Type u} [∀ k, Finite (W' k)]
    (H : (k : K) → SimpleGraph (W k)) (H' : (k : K) → SimpleGraph (W' k))
    (h : ∀ k, H k ⊑ H' k) :
    graphRamseyNumber H ≤ graphRamseyNumber H' := by
  sorry

/-- 0.4 Relabelling the colours by a bijection does not change the graph Ramsey number. -/
theorem graphRamseyNumber_comp_equiv {K K' : Type*} {W : K → Type u}
    (H : (k : K) → SimpleGraph (W k)) (e : K' ≃ K) :
    graphRamseyNumber (fun k' ↦ H (e k')) = graphRamseyNumber H := by
  sorry

/-- The two-colour family: colour `0` asks for `G` and colour `1` for `H`. -/
def pairFamily {V W : Type u} (G : SimpleGraph V) (H : SimpleGraph W) :
    (i : Fin 2) → SimpleGraph (Fin.cases V (fun _ ↦ W) i : Type u) :=
  Fin.cases G (fun _ ↦ H)

/-- 0.5 The two-colour graph Ramsey number `R(G, H)`. -/
def graphRamseyNumber₂ {V W : Type u} (G : SimpleGraph V) (H : SimpleGraph W) : ℕ :=
  graphRamseyNumber (pairFamily G H)

/-- 0.5 The red/blue form of `R(G, H)`: it is at most `n` exactly when every graph on `n`
vertices contains `G` or has a complement containing `H`. -/
theorem graphRamseyNumber₂_le_iff {V W : Type u} [Finite V] [Finite W] (G : SimpleGraph V)
    (H : SimpleGraph W) (n : ℕ) :
    graphRamseyNumber₂ G H ≤ n ↔ ∀ G' : SimpleGraph (Fin n), G ⊑ G' ∨ H ⊑ G'ᶜ := by
  sorry

/-- 0.5 Symmetry: `R(G, H) = R(H, G)`. -/
theorem graphRamseyNumber₂_comm {V W : Type u} [Finite V] [Finite W] (G : SimpleGraph V)
    (H : SimpleGraph W) :
    graphRamseyNumber₂ G H = graphRamseyNumber₂ H G := by
  sorry

/-- 0.6 Against a single edge: `R(G, K₂) = |G|` for every finite `G`. A boundary value, kept as a
sanity check on the definition. -/
theorem graphRamseyNumber₂_top_two {V : Type u} [Finite V] (G : SimpleGraph V) :
    graphRamseyNumber₂ G (⊤ : SimpleGraph (ULift.{u} (Fin 2))) = Nat.card V := by
  sorry

/-- 0.6 Against an edgeless graph: `R(K̄ₘ, H) = m` whenever `H` has an edge. A boundary value, kept
as a sanity check on the definition. -/
theorem graphRamseyNumber₂_bot_left {W : Type u} [Finite W] (m : ℕ) (H : SimpleGraph W)
    (hH : H ≠ ⊥) :
    graphRamseyNumber₂ (⊥ : SimpleGraph (ULift.{u} (Fin m))) H = m := by
  sorry

/-! ## Layer 1: lower bounds -/

/-- The order of a largest connected component of `H`. -/
def maxComponentCard {W : Type*} (H : SimpleGraph W) : ℕ :=
  ⨆ c : H.ConnectedComponent, Nat.card c.supp

/-- The chromatic surplus of `G`: the least size of a colour class over all proper colourings of
`G` with `χ(G)` colours. -/
def chromaticSurplus {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {s | ∃ c : G.Coloring (Fin G.chromaticNumber.toNat), ∃ i, Nat.card (c.colorClass i) = s}

/-- 1.0 A copy of a connected graph lies inside one connected component of the host. -/
theorem Connected.exists_card_le_card_supp_of_isContained {V W : Type*} [Finite V]
    {G : SimpleGraph V} {H : SimpleGraph W} (hH : H.Connected) (h : H ⊑ G) :
    ∃ c : G.ConnectedComponent, Nat.card W ≤ Nat.card c.supp := by
  sorry

/-- 1.1 Chvátal and Harary: `R(G, H) ≥ (χ(G) − 1)(c(H) − 1) + 1`, where `c(H)` is the order of a
largest component of `H`. -/
theorem chromaticNumber_sub_one_mul_add_one_le {V W : Type u} [Finite V] [Nonempty V] [Finite W]
    [Nonempty W] (G : SimpleGraph V) (H : SimpleGraph W) :
    (G.chromaticNumber.toNat - 1) * (maxComponentCard H - 1) + 1 ≤ graphRamseyNumber₂ G H := by
  sorry

/-- 1.2 Burr: for connected `H` with at least `s(G)` vertices,
`R(G, H) ≥ (χ(G) − 1)(|H| − 1) + s(G)`. -/
theorem chromaticNumber_sub_one_mul_add_chromaticSurplus_le {V W : Type u} [Finite V]
    [Nonempty V] [Finite W] (G : SimpleGraph V) (H : SimpleGraph W) (hH : H.Connected)
    (hs : chromaticSurplus G ≤ Nat.card W) :
    (G.chromaticNumber.toNat - 1) * (Nat.card W - 1) + chromaticSurplus G ≤
      graphRamseyNumber₂ G H := by
  sorry

/-! ## Layer 2: trees against complete graphs -/

/-- 2.1 A graph of minimum degree at least `n − 1` contains every tree on `n` vertices. -/
theorem IsTree.isContained_of_card_sub_one_le_minDegree {V U : Type*} [Fintype V] [Fintype U]
    [Nonempty U] {T : SimpleGraph V} (hT : T.IsTree) (G : SimpleGraph U) [DecidableRel G.Adj]
    (h : Fintype.card V - 1 ≤ G.minDegree) :
    T ⊑ G := by
  sorry

/-- 2.2 Chvátal: for a tree `T` on `n` vertices and `m ≥ 1`, `R(T, Kₘ) = (n − 1)(m − 1) + 1`. -/
theorem graphRamseyNumber₂_tree_top {V : Type u} [Finite V] {T : SimpleGraph V} (hT : T.IsTree)
    {m : ℕ} (hm : 1 ≤ m) :
    graphRamseyNumber₂ T (⊤ : SimpleGraph (ULift.{u} (Fin m))) = (Nat.card V - 1) * (m - 1) + 1 := by
  sorry

/-! ## Layer 3: stars -/

/-- 3.0 A graph contains the star `K_{1,a}` exactly when some vertex has at least `a`
neighbours. -/
theorem starGraph_isContained_iff {V : Type*} {G : SimpleGraph V} (a : ℕ) :
    starGraph (0 : Fin (a + 1)) ⊑ G ↔ ∃ v, (a : ℕ∞) ≤ (G.neighborSet v).encard := by
  sorry

/-- 3.1 For `d < N` with `N * d` even, some graph on `N` vertices has every degree `d`. -/
theorem exists_forall_card_neighborSet_eq {N d : ℕ} (hd : d < N) (h : Even (N * d)) :
    ∃ G : SimpleGraph (Fin N), ∀ v, Nat.card (G.neighborSet v) = d := by
  sorry

/-- 3.2 The complete graph on `N` vertices can be coloured so that colour `k` is regular of
degree `dₖ`, whenever the degrees sum to `N − 1` and either `N` is even or every `dₖ` is even
(a one-factorisation of `K_N`, or a decomposition into circulant `2`-factors). -/
theorem exists_topEdgeLabeling_forall_card_neighborSet_eq {K : Type*} [Fintype K] {N : ℕ}
    (d : K → ℕ) (hd : ∑ k, d k = N - 1) (hN : Even N ∨ ∀ k, Even (d k)) :
    ∃ C : TopEdgeLabeling (Fin N) K, ∀ k v, Nat.card ((C.labelGraph k).neighborSet v) = d k := by
  sorry

/-- 3.3 Harary: `R(K_{1,a}, K_{1,b}) = a + b − ε` for `a, b ≥ 1`, with `ε = 1` when `a` and `b` are
both even and `ε = 0` otherwise. -/
theorem graphRamseyNumber₂_starGraph {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) :
    graphRamseyNumber₂ (starGraph (0 : Fin (a + 1))) (starGraph (0 : Fin (b + 1))) =
      a + b - if Even a ∧ Even b then 1 else 0 := by
  sorry

/-- 3.4 Burr and Roberts: for stars `K_{1,aₖ}` with `aₖ ≥ 1` and `Z = ∑ₖ (aₖ − 1)`, the Ramsey
number is `Z + 1` if `Z` is even and some `aₖ` is even, and `Z + 2` otherwise. -/
theorem graphRamseyNumber_starGraph {K : Type*} [Fintype K] (a : K → ℕ) (ha : ∀ k, 1 ≤ a k) :
    graphRamseyNumber (fun k ↦ starGraph (0 : Fin (a k + 1))) =
      if Even (∑ k, (a k - 1)) ∧ ∃ k, Even (a k) then ∑ k, (a k - 1) + 1
      else ∑ k, (a k - 1) + 2 := by
  sorry

/-! ## Layer 4: matchings and disjoint triangles -/

/-- 4.0 A graph contains `n` disjoint copies of `Kₘ` exactly when it has `n` pairwise disjoint
`m`-cliques. -/
theorem bot_boxProd_top_isContained_iff {V : Type*} {G : SimpleGraph V} (n m : ℕ) :
    (⊥ : SimpleGraph (Fin n)) □ (⊤ : SimpleGraph (Fin m)) ⊑ G ↔
      ∃ s : Fin n → Finset V, (∀ i, G.IsNClique m (s i)) ∧ Pairwise (Function.onFun Disjoint s) := by
  sorry

/-- 4.0 With `m = 2`: a graph contains the matching `nK₂` exactly when it has a matching subgraph
on `2n` vertices, in Mathlib's sense. -/
theorem bot_boxProd_top_two_isContained_iff {V : Type*} {G : SimpleGraph V} (n : ℕ) :
    (⊥ : SimpleGraph (Fin n)) □ (⊤ : SimpleGraph (Fin 2)) ⊑ G ↔
      ∃ M : G.Subgraph, M.IsMatching ∧ M.verts.encard = 2 * n := by
  sorry

/-- 4.1 Cockayne and Lorimer: for matchings `nₖK₂` with `nₖ ≥ 1` and largest `n_{k₀}`, the Ramsey
number is `n_{k₀} + 1 + ∑ₖ (nₖ − 1)`. -/
theorem graphRamseyNumber_matching {K : Type*} [Fintype K] (n : K → ℕ) (hn : ∀ k, 1 ≤ n k)
    {k₀ : K} (hk₀ : ∀ k, n k ≤ n k₀) :
    graphRamseyNumber (fun k ↦ (⊥ : SimpleGraph (Fin (n k))) □ (⊤ : SimpleGraph (Fin 2))) =
      n k₀ + 1 + ∑ k, (n k - 1) := by
  sorry

/-- 4.2 Burr, Erdős and Spencer: `R(mK₃, nK₃) = 3n + 2m` for `1 ≤ m ≤ n` and `n ≥ 2`. -/
theorem graphRamseyNumber₂_triangles {m n : ℕ} (hm : 1 ≤ m) (hmn : m ≤ n) (hn : 2 ≤ n) :
    graphRamseyNumber₂ ((⊥ : SimpleGraph (Fin m)) □ (⊤ : SimpleGraph (Fin 3)))
      ((⊥ : SimpleGraph (Fin n)) □ (⊤ : SimpleGraph (Fin 3))) = 3 * n + 2 * m := by
  sorry

/-! ## Layer 5: Goodman's theorem -/

/-- The number of monochromatic triangles of the two-colouring given by `G` and its complement. -/
def monoTriangleCount {V : Type*} (G : SimpleGraph V) : ℕ :=
  {s : Finset V | G.IsNClique 3 s}.ncard + {s : Finset V | Gᶜ.IsNClique 3 s}.ncard

/-- 5.1 Goodman's identity: twice the number of monochromatic triangles, plus
`∑ᵥ d(v)(n − 1 − d(v))`, is `2 · binom(n, 3)`. -/
theorem two_mul_monoTriangleCount_add_sum {V : Type*} [Fintype V] (G : SimpleGraph V) :
    2 * monoTriangleCount G +
        ∑ v, Nat.card (G.neighborSet v) * (Fintype.card V - 1 - Nat.card (G.neighborSet v)) =
      2 * (Fintype.card V).choose 3 := by
  sorry

/-- 5.2 Goodman's bound: every two-colouring of `Kₙ` has at least `n(n − 1)(n − 5)/24`
monochromatic triangles. -/
theorem goodman_bound {V : Type*} [Fintype V] (G : SimpleGraph V) :
    (Fintype.card V : ℤ) * (Fintype.card V - 1) * (Fintype.card V - 5) ≤
      24 * monoTriangleCount G := by
  sorry

/-- The least number of monochromatic triangles over the two-colourings of `Kₙ`, in Schwenk's
closed form `binom(n, 3) − ⌊(n/2) ⌊((n − 1)/2)²⌋⌋`. -/
def goodmanMin (n : ℕ) : ℕ :=
  n.choose 3 - n * ((n - 1) ^ 2 / 4) / 2

/-- 5.3 Schwenk: every two-colouring of `Kₙ` has at least `goodmanMin n` monochromatic
triangles. -/
theorem goodmanMin_le_monoTriangleCount {V : Type*} [Fintype V] (G : SimpleGraph V) :
    goodmanMin (Fintype.card V) ≤ monoTriangleCount G := by
  sorry

/-- 5.3 Schwenk: the bound `goodmanMin n` is attained for every `n`. -/
theorem exists_monoTriangleCount_eq_goodmanMin (n : ℕ) :
    ∃ G : SimpleGraph (Fin n), monoTriangleCount G = goodmanMin n := by
  sorry

/-! ## Layer 6: books -/

/-- The book `Bₙ`: `n` triangles sharing the edge between the two spine vertices `Sum.inl i`. -/
def bookGraph (n : ℕ) : SimpleGraph (Fin 2 ⊕ Fin n) :=
  SimpleGraph.fromRel fun a b ↦ a.isLeft ∨ b.isLeft

/-- 6.0 A graph contains the book `Bₙ` exactly when some edge has at least `n` common
neighbours. -/
theorem bookGraph_isContained_iff {V : Type*} {G : SimpleGraph V} (n : ℕ) :
    bookGraph n ⊑ G ↔ ∃ u v, G.Adj u v ∧ (n : ℕ∞) ≤ (G.commonNeighbors u v).encard := by
  sorry

/-- 6.1 Rousseau and Sheehan: `R(Bₙ, Bₙ) ≤ 4n + 2`. -/
theorem graphRamseyNumber₂_bookGraph_le (n : ℕ) :
    graphRamseyNumber₂ (bookGraph n) (bookGraph n) ≤ 4 * n + 2 := by
  sorry

/-- 6.2 Rousseau and Sheehan: `R(Bₙ, Bₙ) = 4n + 2` when `4n + 1` is a prime power (the lower bound
colours by the Paley graph of the field with `4n + 1` elements). -/
theorem graphRamseyNumber₂_bookGraph_of_isPrimePow {n : ℕ} (h : IsPrimePow (4 * n + 1)) :
    graphRamseyNumber₂ (bookGraph n) (bookGraph n) = 4 * n + 2 := by
  sorry

/-! ## Layer 7: paths -/

/-- 7.0 A graph contains the path `P_{k+1}` exactly when it has a path of length `k`
(the companion of Mathlib's `cycleGraph_isContained_iff`). -/
theorem pathGraph_succ_isContained_iff {V : Type*} {G : SimpleGraph V} (k : ℕ) :
    pathGraph (k + 1) ⊑ G ↔ ∃ (u v : V) (p : G.Walk u v), p.IsPath ∧ p.length = k := by
  sorry

/-- 7.1 The footnote bound of Gerencsér and Gyárfás: `R(Pₘ, Pₙ) ≤ m + n − 2` for `m, n ≥ 2`. -/
theorem graphRamseyNumber₂_pathGraph_le {m n : ℕ} (hm : 2 ≤ m) (hn : 2 ≤ n) :
    graphRamseyNumber₂ (pathGraph m) (pathGraph n) ≤ m + n - 2 := by
  sorry

/-- 7.2 Gerencsér and Gyárfás: `R(Pₘ, Pₙ) = n + ⌊m/2⌋ − 1` for `2 ≤ m ≤ n`. -/
theorem graphRamseyNumber₂_pathGraph {m n : ℕ} (hm : 2 ≤ m) (hmn : m ≤ n) :
    graphRamseyNumber₂ (pathGraph m) (pathGraph n) = n + m / 2 - 1 := by
  sorry

/-! ## Layer 8: cycles -/

/-- 8.1 Odd cycles (Rosta; Faudree and Schelp): `R(Cₘ, Cₙ) = 2n − 1` for odd `m` with
`3 ≤ m ≤ n` and `(m, n) ≠ (3, 3)`. -/
theorem graphRamseyNumber₂_cycleGraph_of_odd {m n : ℕ} (hm : Odd m) (h3 : 3 ≤ m) (hmn : m ≤ n)
    (hne : (m, n) ≠ (3, 3)) :
    graphRamseyNumber₂ (cycleGraph m) (cycleGraph n) = 2 * n - 1 := by
  sorry

/-- 8.2 Two even cycles: `R(Cₘ, Cₙ) = n − 1 + m/2` for even `m, n` with `4 ≤ m ≤ n` and
`(m, n) ≠ (4, 4)`. -/
theorem graphRamseyNumber₂_cycleGraph_of_even_of_even {m n : ℕ} (hm : Even m) (hn : Even n)
    (h4 : 4 ≤ m) (hmn : m ≤ n) (hne : (m, n) ≠ (4, 4)) :
    graphRamseyNumber₂ (cycleGraph m) (cycleGraph n) = n - 1 + m / 2 := by
  sorry

/-- 8.3 Mixed parity: `R(Cₘ, Cₙ) = max(n − 1 + m/2, 2m − 1)` for even `m` and odd `n` with
`4 ≤ m < n`. -/
theorem graphRamseyNumber₂_cycleGraph_of_even_of_odd {m n : ℕ} (hm : Even m) (hn : Odd n)
    (h4 : 4 ≤ m) (hmn : m < n) :
    graphRamseyNumber₂ (cycleGraph m) (cycleGraph n) = max (n - 1 + m / 2) (2 * m - 1) := by
  sorry

end TauCetiRoadmap.GraphRamseyNumbers
