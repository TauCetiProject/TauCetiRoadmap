# Roadmap: graph Ramsey numbers

**Summary.** This roadmap develops the Ramsey numbers of graphs other than complete graphs. For a
finite set of colours `K` and a finite target graph `H k` for each colour `k`, the graph Ramsey
number `R(H)` is the least `n` such that every colouring of the edges of the complete graph on `n`
vertices has, for some colour `k`, a copy of `H k` in the edges of colour `k`; the two-colour
number is `R(G, H)`. Copies are subgraphs, not induced subgraphs. Complete targets give back the
Ramsey numbers of the RamseyNumbers roadmap, which this roadmap extends and does not restate.

The headline theorems are these.

- *General lower bounds.* `R(G, H) ≥ (χ(G) − 1)(c(H) − 1) + 1` for nonempty `G` and `H`, with
  `c(H)` the order of a largest component of `H` (Chvátal and Harary), and
  `R(G, H) ≥ (χ(G) − 1)(|H| − 1) + s(G)` for connected `H` with `|H| ≥ s(G)`, where `s(G)` is the
  chromatic surplus (Burr).
- *Trees.* `R(T, Kₘ) = (n − 1)(m − 1) + 1` for every tree `T` on `n` vertices and `m ≥ 1`
  (Chvátal).
- *Stars, matchings and disjoint triangles.* The exact multicolour numbers of stars (Burr and
  Roberts) and of matchings (Cockayne and Lorimer), and `R(mK₃, nK₃) = 3n + 2m` for
  `1 ≤ m ≤ n` and `n ≥ 2` (Burr, Erdős and Spencer).
- *Goodman's theorem.* Every two-colouring of `Kₙ` has at least `n(n − 1)(n − 5)/24`
  monochromatic triangles, and Schwenk's closed form gives the exact minimum for every `n`.
- *Books.* `R(Bₙ, Bₙ) ≤ 4n + 2`, with equality when `4n + 1` is a prime power (Rousseau and
  Sheehan).
- *Paths and cycles.* `R(Pₘ, Pₙ) = n + ⌊m/2⌋ − 1` for `2 ≤ m ≤ n` (Gerencsér and Gyárfás), and
  the exact value of `R(Cₘ, Cₙ)` for all `3 ≤ m ≤ n` (Rosta; Faudree and Schelp).

The roadmap is built on Mathlib's edge labellings of complete graphs, its copies of graphs
(`SimpleGraph.Copy`, `SimpleGraph.IsContained`, written `⊑`) and its named graph families, and on
Tau Ceti's Ramsey numbers of complete graphs (`TauCeti.ramseyNumber`). The book lower bound uses
Tau Ceti's Paley graphs inside a proof.

Layer 0 defines the numbers, proves existence and the basic API, and pins the two-colour form.
Layer 1 proves the general lower bounds. Layers 2–7 treat the classical families: trees, stars,
matchings and disjoint triangles, Goodman's count, books and paths. Layer 8 treats cycles. Every
layer depends on Layer 0. Beyond that: Layer 2 uses Layer 1; Layer 5 uses 3.1; Layer 6 uses
Layer 5; Layer 8 uses Layer 1 and the path characterisation 7.0.

## Conventions

- **Colourings and copies.** A colouring of the edges of the complete graph on `Fin n` with colours
  in `K` is Mathlib's `SimpleGraph.TopEdgeLabeling (Fin n) K`, and `C.labelGraph k` is the graph of
  the edges of colour `k`. A copy of `H` in `G` is Mathlib's `H ⊑ G`
  (`SimpleGraph.IsContained`): an injective map on vertices that carries edges to edges. Copies
  need not be induced.
- **The numbers.** For a family `H : (k : K) → SimpleGraph (W k)`, one target per colour, the vertex
  types `W k` may differ and lie in one universe. `GraphRamseyProp H n` and `graphRamseyNumber H`
  are defined in 0.1. The number is an infimum in `ℕ`. For finitely many colours and finite targets
  it is `0` exactly when some target has no vertices. When no `n` has the property, which can happen
  for infinite targets or infinitely many colours, it is `0` as well. It is `2` for an empty type of
  colours, as for `TauCeti.ramseyNumber`.
- **Two colours.** `graphRamseyNumber₂ G H` is `graphRamseyNumber (pairFamily G H)`, the family on
  `Fin 2` with colour `0` asking for `G` and colour `1` for `H`, the colour order of
  `ramseyNumber ![s, t]`. Two-colour results are stated with `graphRamseyNumber₂`; results for any
  number of colours with `graphRamseyNumber`. The red/blue form 0.5 is the interface for two
  colours, and proofs go through it rather than through `pairFamily`.
- **The graph families.** These are fixed exactly as follows.

  | Notation | Lean | Vertices | Counts |
  |---|---|---|---|
  | `Kₘ` | `(⊤ : SimpleGraph (Fin m))` | `m` | |
  | `K̄ₘ` | `(⊥ : SimpleGraph (Fin m))` | `m` | |
  | `Pₙ` | `pathGraph n` | `n` | vertices: `Pₙ` has `n − 1` edges |
  | `Cₙ` | `cycleGraph n` | `n` | a cycle for `n ≥ 3`, assumed in every cycle statement |
  | `K_{1,a}` | `starGraph (0 : Fin (a + 1))` | `a + 1` | leaves |
  | `nKₘ` | `(⊥ : SimpleGraph (Fin n)) □ (⊤ : SimpleGraph (Fin m))` | `nm` | copies: `nK₂` is a matching, `nK₃` disjoint triangles |
  | `Bₙ` | `bookGraph n`, on `Fin 2 ⊕ Fin n` | `n + 2` | pages: `B₀ = K₂`, `B₁ = K₃` |

  Sources differ on these counts. Gerencsér and Gyárfás measure paths by edges
  (`g(k, l) = k + ⌊(l + 1)/2⌋` for paths of lengths `k ≥ l`), and Burr and Roberts measure stars by
  edges. Every value below is converted to the counts of this table.
- **Arithmetic.** Values are natural numbers. Where a formula subtracts, the statement carries
  hypotheses under which the subtraction does not truncate (`1 ≤ a`, `2 ≤ m ≤ n`, and so on). The
  exception is Goodman's bound 5.2, stated in `ℤ` because `n(n − 1)(n − 5)` is negative for small
  `n`. Floors are natural-number division: `⌊m/2⌋` is `m / 2`. The chromatic number is Mathlib's
  `chromaticNumber`, valued in `ℕ∞`; statements use its `toNat` for finite vertex types, where it
  is finite.
- **Sizes and hypotheses.** Sizes are `Nat.card`, `Set.ncard` and `Set.encard`, so that statements
  need no decidability instances; `Fintype.card` and `minDegree` appear where Mathlib's own API
  uses them. Finiteness and nonemptiness are assumed where a statement is false without them, and
  each such hypothesis is explained where it appears.

## Layer 0: the graph Ramsey number

### 0.1 The graph Ramsey property and the graph Ramsey number

Define `GraphRamseyProp H n`: every colouring `C` of the edges of the complete graph on `Fin n`
with colours in `K` has a colour `k` with `H k ⊑ C.labelGraph k`. Define `graphRamseyNumber H` as
the infimum in `ℕ` of the `n` with `GraphRamseyProp H n`. This is the generalized Ramsey number
`R(G₁, …, G_k)` of Radziszowski's survey (DS1 §1); the definition here makes sense for every
family, including targets without vertices or edges, and every type of colours.

Record that the property is monotone in the targets: if `H k ⊑ H' k` for every `k`, then
`GraphRamseyProp H' n` implies `GraphRamseyProp H n`, for every `n`. This is transitivity of `⊑` and
needs no finiteness.

**Checks.**
- With one colour, `R(H) = |H|` for every finite `H`: the only colouring of `Kₙ` puts every edge in
  that colour, and `H ⊑ Kₙ` exactly when `|H| ≤ n` (Mathlib's `isContained_top_iff`).
- If some target has no vertices, `R(H) = 0`.

*Needs:* Mathlib `SimpleGraph.TopEdgeLabeling`, `SimpleGraph.EdgeLabeling.labelGraph`,
`SimpleGraph.IsContained`, `SimpleGraph.IsContained.trans`.

### 0.2 Existence, and use on any vertex set

Prove `graphRamseyProp_iff_graphRamseyNumber_le`: for finitely many colours and finite targets,
`GraphRamseyProp H n` holds exactly when `graphRamseyNumber H ≤ n`. Route: the property is upward
closed, by restricting a colouring along `Fin n ↪ Fin (n + 1)` (Mathlib's
`SimpleGraph.TopEdgeLabeling.pullback`, Tau Ceti's
`SimpleGraph.TopEdgeLabeling.labelGraph_pullback`), and it holds at
`TauCeti.ramseyNumber (fun k ↦ Nat.card (W k))` by 0.3 and the monotonicity of the property in 0.1,
since `H k ⊑ K_{|H k|}`.

Prove `GraphRamseyProp.exists_isContained`: if `GraphRamseyProp H n` holds, then every colouring of
the complete graph on any finite type with at least `n` elements has a colour `k` and a copy of
`H k` in colour `k`. This is how the property is applied inside a neighbourhood or another vertex
subset, which every inductive argument below does.

*Needs:* 0.1, 0.3; Tau Ceti `TauCeti.ramseyProp_iff_ramseyNumber_le`.

### 0.3 Complete targets

Prove `graphRamseyNumber_top_eq_ramseyNumber`: for every type of colours and every `f : K → ℕ`,
the graph Ramsey number of the complete targets `K_{f k}` is `TauCeti.ramseyNumber f`. The two
properties agree for every `n`, because `K_j ⊑ G` exactly when `G` has a `j`-clique (Mathlib's
`not_cliqueFree_iff_top_isContained`). In particular
`graphRamseyNumber₂ Kₛ Kₜ = TauCeti.ramseyNumber ![s, t]`.

*Needs:* Tau Ceti `TauCeti.RamseyProp`, `TauCeti.ramseyNumber`; Mathlib
`SimpleGraph.not_cliqueFree_iff_top_isContained`.

### 0.4 Monotonicity and relabelling

Prove `graphRamseyNumber_mono`: for finitely many colours, if `H k ⊑ H' k` for every `k` and the
targets `H' k` are finite, then `R(H) ≤ R(H')`. This is the monotonicity of the property in 0.1,
with 0.2 to know that some `n` has the property for `H'`; without the finiteness hypotheses `R(H')`
can be `0` because no `n` has it, and the inequality can fail. Prove `graphRamseyNumber_comp_equiv`:
relabelling the colours by a bijection does not change the number. Monotonicity gives invariance
under isomorphisms of the targets, and with 0.3 the bound `R(H) ≤ R(|H k|)ₖ` by the Ramsey number of
the targets' orders.

*Needs:* 0.1, 0.2, 0.3; Tau Ceti `TauCeti.ramseyNumber_comp_equiv` as
the model for relabelling.

### 0.5 The two-colour number

Define `pairFamily G H` and `graphRamseyNumber₂ G H` as in the conventions. Prove
`graphRamseyNumber₂_le_iff`: for finite `G` and `H`, `R(G, H) ≤ n` exactly when every graph `G'` on
`Fin n` satisfies `G ⊑ G'` or `H ⊑ G'ᶜ`. A two-colouring is a graph and its complement: Mathlib's
`SimpleGraph.toTopEdgeLabeling` colours edges `1` and non-edges `0`,
`SimpleGraph.TopEdgeLabeling.labelGraph_toTopEdgeLabeling` shows that every colouring with colours
`Fin 2` arises this way, and Tau Ceti's `SimpleGraph.TopEdgeLabeling.labelGraph_zero_eq_compl`
identifies colour `0` with the complement of colour `1`. Prove `graphRamseyNumber₂_comm`:
`R(G, H) = R(H, G)`. State the two-colour forms of 0.3 and 0.4 (monotonicity in each argument,
isomorphism invariance, `R(Kₛ, Kₜ) = TauCeti.ramseyNumber ![s, t]`) as lemmas about
`graphRamseyNumber₂`, so that users of two colours never unfold `pairFamily`.

*Needs:* 0.2–0.4; the Mathlib and Tau Ceti declarations named above.

### 0.6 Degenerate values

Prove `graphRamseyNumber₂_top_two`: `R(G, K₂) = |G|` for every finite `G`. Prove
`graphRamseyNumber₂_bot_left`: `R(K̄ₘ, H) = m` whenever `H` has an edge. For edgeless `H` on `w`
vertices the value is `min(m, w)`.

**Checks.** `R(K₂, K₂) = 2`; `R(K₃, K₂) = 3`; `R(K̄₃, K₂) = 3`.

*Needs:* 0.2, 0.5.

## Layer 1: lower bounds

### 1.0 Copies of connected graphs

Prove `Connected.exists_card_le_card_supp_of_isContained`: a copy of a connected graph lies inside
one connected component of the host, so that component has at least as many vertices.

*Needs:* Mathlib `SimpleGraph.Connected`, `SimpleGraph.ConnectedComponent.supp`.

### 1.1 The bound of Chvátal and Harary

Define `maxComponentCard H`, the order of a largest connected component. Prove
`chromaticNumber_sub_one_mul_add_one_le`: for nonempty finite `G` and `H`,
`R(G, H) ≥ (χ(G) − 1)(c(H) − 1) + 1` (DS1 §5.18(a), [ChH2]). The colouring: `χ(G) − 1` disjoint
sets of `c(H) − 1` vertices, colour `1` inside each set and colour `0` between sets. Colour `0` is
complete multipartite with `χ(G) − 1` parts, so it is `(χ(G) − 1)`-colourable and has no copy of
`G`; every component of colour `1` has `c(H) − 1` vertices, so by 1.0 it has no copy of `H`. The
nonemptiness hypotheses are needed: for empty `G` the number is `0`.

**Checks.** For odd `m ≥ 3` and `n ≥ 1`, the bound gives `R(Cₘ, Kₙ) ≥ 2n − 1`; for a tree on `n`
vertices against `Kₘ`, `R(Kₘ, T) ≥ (m − 1)(n − 1) + 1`.

*Needs:* 1.0; Mathlib `SimpleGraph.chromaticNumber`, `SimpleGraph.Colorable.chromaticNumber_le`.

### 1.2 Burr's bound and the chromatic surplus

Define `chromaticSurplus G`, the least size of a colour class over all proper colourings of `G` with
`χ(G)` colours (DS1 §5.15, [Bu2]). Prove `chromaticNumber_sub_one_mul_add_chromaticSurplus_le`: for
connected `H` with `|H| ≥ s(G)`, `R(G, H) ≥ (χ(G) − 1)(|H| − 1) + s(G)`. The colouring: `χ(G) − 1`
sets of `|H| − 1` vertices and one set of `s(G) − 1` vertices, colour `1` inside each set and colour
`0` between sets. A copy of `G` in colour `0` would properly colour `G` with `χ(G)` colours and a
class smaller than `s(G)`. DS1 states the bound without the two hypotheses on `H`. The second is
needed: `R(K_{3,3}, K₁) = 1`, while `χ(K_{3,3}) = 2` and `s(K_{3,3}) = 3` would give `3`. `H` is
called `G`-good when equality holds; 2.2 shows that every tree is `Kₘ`-good.

*Needs:* 1.0; Mathlib `SimpleGraph.Coloring.colorClass`.

## Layer 2: trees against complete graphs

### 2.1 Embedding trees greedily

Prove `IsTree.isContained_of_card_sub_one_le_minDegree`: a nonempty finite graph of minimum degree
at least `n − 1` contains every tree on `n` vertices. Route: induction on `n`, removing a leaf
(Mathlib's `SimpleGraph.IsTree.exists_ne_and_degree_eq_one`), embedding the rest and placing the
leaf at an unused neighbour of the image of its parent, which exists because that vertex has at
least `n − 1` neighbours and at most `n − 2` of them are used.

*Needs:* Mathlib `SimpleGraph.IsTree`, `SimpleGraph.minDegree`.

### 2.2 Chvátal's theorem

Prove `graphRamseyNumber₂_tree_top`: for a tree `T` on `n` vertices and `m ≥ 1`,
`R(T, Kₘ) = (n − 1)(m − 1) + 1` (Chvátal 1977). The lower bound is 1.1. Upper bound, by induction
on `m`: in a colouring of `(n − 1)(m − 1) + 1` vertices, either every vertex has at least `n − 1`
neighbours in colour `0`, and 2.1 gives `T`, or some vertex has at least `(n − 1)(m − 2) + 1`
neighbours in colour `1`, and 0.2 applied to that neighbourhood gives `T` in colour `0` or
`K_{m−1}` in colour `1`, which the vertex extends to `Kₘ`. The hypothesis `m ≥ 1` is needed:
`R(T, K₀) = 0`.

**Checks.** `R(Pₙ, Kₘ) = (n − 1)(m − 1) + 1`; `R(K_{1,a}, Kₘ) = a(m − 1) + 1` (DS1 §5.5);
`R(P₃, K₃) = 5`.

*Needs:* 0.2, 0.5, 1.1, 2.1.

## Layer 3: stars

### 3.0 Copies of stars

Prove `starGraph_isContained_iff`: `K_{1,a} ⊑ G` exactly when some vertex of `G` has at least `a`
neighbours.

*Needs:* Mathlib `SimpleGraph.starGraph`, `SimpleGraph.neighborSet`.

### 3.1 Regular graphs

Prove `exists_forall_card_neighborSet_eq`: for `d < N` with `N d` even, some graph on `Fin N` has
every degree equal to `d`. Route: a circulant graph on `ZMod N` (Mathlib's
`SimpleGraph.circulantGraph`) with connection set `{±1, …, ±⌊d/2⌋}`, together with `N/2` when `d`
is odd (then `N` is even).

*Needs:* nothing beyond the suppliers: Mathlib `SimpleGraph.circulantGraph`.

### 3.2 Colourings by regular graphs

Prove `exists_topEdgeLabeling_forall_card_neighborSet_eq`: if `∑ₖ dₖ = N − 1` and either `N` is
even or every `dₖ` is even, the complete graph on `Fin N` has a colouring in which colour `k` is
regular of degree `dₖ`. Route: for odd `N` the circulant `2`-regular graphs with connection sets
`{±j}`, `1 ≤ j ≤ (N − 1)/2`, partition the edges; for even `N` the round-robin one-factorisation
partitions them into `N − 1` perfect matchings. In both cases group the parts by colour.

*Needs:* 3.1.

### 3.3 Two stars

Prove `graphRamseyNumber₂_starGraph`: for `a, b ≥ 1`, `R(K_{1,a}, K_{1,b}) = a + b − ε`, where
`ε = 1` if `a` and `b` are both even and `ε = 0` otherwise (Harary 1972; DS1 §5.5). Upper bound:
by 3.0, a colouring with neither star has every vertex of degree at most `a − 1` in colour `0` and
`b − 1` in colour `1`, so it has at most `a + b − 1` vertices, and when `a`, `b` are both even and
there are exactly `a + b − 1` vertices, colour `0` would be `(a − 1)`-regular on an odd number of
vertices with `a − 1` odd. Lower bound: 3.2.

*Needs:* 0.5, 3.0, 3.2.

### 3.4 The theorem of Burr and Roberts

Prove `graphRamseyNumber_starGraph`: for stars `K_{1,aₖ}` with every `aₖ ≥ 1` and
`Z = ∑ₖ (aₖ − 1)`, the number is `Z + 1` if `Z` is even and some `aₖ` is even, and `Z + 2`
otherwise (Burr and Roberts 1973; stated with this `Z` as Theorem 1 of Cockayne and Lorimer, *Stars
and stripes*, p. 31; DS1 §6.6(e) states it in vertex counts). The route is that of 3.3 in any
number of colours. An empty type of colours gives `Z = 0` and the value `2`, in agreement with 0.1.

**Checks.** `R(K_{1,1}, K_{1,1}) = 2`, `R(K_{1,2}, K_{1,2}) = 3`, `R(K_{1,2}, K_{1,2}, K_{1,2}) = 5`
(here `Z = 3` is odd).

*Needs:* 0.2, 3.0, 3.2.

## Layer 4: matchings and disjoint triangles

### 4.0 Copies of disjoint cliques

Prove `bot_boxProd_top_isContained_iff`: `nKₘ ⊑ G` exactly when `G` has `n` pairwise disjoint
`m`-cliques. Prove `bot_boxProd_top_two_isContained_iff`: `nK₂ ⊑ G` exactly when `G` has a matching
subgraph (Mathlib's `SimpleGraph.Subgraph.IsMatching`) on `2n` vertices, which connects this layer
to Mathlib's theory of matchings.

*Needs:* Mathlib `SimpleGraph.boxProd`, `SimpleGraph.IsNClique`, `SimpleGraph.Subgraph.IsMatching`.

### 4.1 Matchings

Prove `graphRamseyNumber_matching`: for matchings `nₖK₂` with every `nₖ ≥ 1` and largest `n_{k₀}`,
the number is `n_{k₀} + 1 + ∑ₖ (nₖ − 1)` (Cockayne and Lorimer, *The Ramsey number for stripes*,
the Theorem on p. 252). For two colours, `R(mK₂, nK₂) = 2m + n − 1` for `m ≥ n ≥ 1`. Lower bound:
colour a clique of `2n_{k₀} − 1` vertices with `k₀` and, for each other `k`, a further `nₖ − 1`
vertices joined to everything before them in colour `k`.

**Checks.** With one colour, `R(nK₂) = 2n`; `R(2K₂, 2K₂) = 5`.

*Needs:* 0.2, 4.0.

### 4.2 Disjoint triangles

Prove `graphRamseyNumber₂_triangles`: `R(mK₃, nK₃) = 3n + 2m` for `1 ≤ m ≤ n` and `n ≥ 2` (Burr,
Erdős and Spencer 1975; DS1 §4.1.1(d)). In particular `R(nK₃, nK₃) = 5n` for `n ≥ 2`, while
`R(K₃, K₃) = 6`.

*Needs:* 0.2, 4.0; for `R(K₃, K₃) = 6`, Tau Ceti's value of `ramseyNumber ![3, 3]` through 0.3.

## Layer 5: Goodman's theorem

Define `monoTriangleCount G`: the number of triangles of `G` plus the number of triangles of its
complement, that is, the monochromatic triangles of the two-colouring given by `G`.

### 5.1 Goodman's identity

Prove `two_mul_monoTriangleCount_add_sum`: on `n` vertices,
`2 · monoTriangleCount G + ∑ᵥ d(v)(n − 1 − d(v)) = 2 · binom(n, 3)`, where `d(v)` is the degree in
`G`. Route: a triangle that is not monochromatic has exactly two vertices at which its two edges
have different colours, and `d(v)(n − 1 − d(v))` counts the pairs of differently coloured edges at
`v`.

*Needs:* nothing beyond the definitions: Mathlib `SimpleGraph.IsNClique`.

### 5.2 Goodman's bound

Prove `goodman_bound`: `n(n − 1)(n − 5) ≤ 24 · monoTriangleCount G`, in `ℤ` (Goodman 1959). It
follows from 5.1 and `d(n − 1 − d) ≤ ((n − 1)/2)²`, and for `n ≥ 1` it is an equality exactly when
`n` is odd and every degree is `(n − 1)/2`.

*Needs:* 5.1.

### 5.3 Schwenk's exact minimum

Define `goodmanMin n := binom(n, 3) − ⌊(n/2) ⌊((n − 1)/2)²⌋⌋`, in `ℕ` as
`n.choose 3 - n * ((n - 1) ^ 2 / 4) / 2` (Schwenk 1972). Prove `goodmanMin_le_monoTriangleCount`
and `exists_monoTriangleCount_eq_goodmanMin`: the minimum number of monochromatic triangles over
two-colourings of `Kₙ` is `goodmanMin n`. Lower bound: 5.1, the integer bound
`d(n − 1 − d) ≤ ⌊((n − 1)/2)²⌋`, and integrality. Equality: when `n ≢ 3 (mod 4)`, a
`⌊(n − 1)/2⌋`-regular graph from 3.1; when `n ≡ 3 (mod 4)`, a graph with every degree `(n − 1)/2`
but one, of degree `(n − 3)/2`. That graph is the circulant on `ZMod n` with connection set
`{±1, …, ±(n − 3)/4}` together with alternate edges of difference `(n − 1)/2`, which is coprime to
`n`, so these edges form one cycle through all vertices and alternate edges of it cover all but
one vertex.

**Checks.** `goodmanMin n` for `n = 1, …, 15` is
`0, 0, 0, 0, 0, 2, 4, 8, 12, 20, 28, 40, 52, 70, 88` (OEIS A014557);
`24 · goodmanMin 9 = 9 · 8 · 4`.

*Needs:* 3.1; Mathlib `SimpleGraph.IsNClique`, `SimpleGraph.sum_degrees_eq_twice_card_edges`.

## Layer 6: books

Define `bookGraph n` on `Fin 2 ⊕ Fin n`: the two vertices `Sum.inl i` are joined, every page vertex
`Sum.inr j` is joined to both, and no two page vertices are joined (Mathlib's
`SimpleGraph.fromRel`). So `Bₙ` is `n` triangles on a common edge.

### 6.0 Copies of books

Prove `bookGraph_isContained_iff`: `Bₙ ⊑ G` exactly when some edge `uv` of `G` has at least `n`
common neighbours.

*Needs:* Mathlib `SimpleGraph.commonNeighbors`.

### 6.1 The upper bound

Prove `graphRamseyNumber₂_bookGraph_le`: `R(Bₙ, Bₙ) ≤ 4n + 2` (Rousseau and Sheehan 1978;
DS1 §5.3(g)). Route: in a colouring of `4n + 2` vertices with no monochromatic `Bₙ`, every edge
has at most `n − 1` common neighbours in its own colour (6.0); summing over edges and comparing
with the count of monochromatic triangles from 5.1 gives a contradiction.

*Needs:* 5.1, 5.2, 6.0.

### 6.2 Equality for prime powers

Prove `graphRamseyNumber₂_bookGraph_of_isPrimePow`: `R(Bₙ, Bₙ) = 4n + 2` when `4n + 1` is a prime
power (Rousseau and Sheehan; DS1 §5.3(g)). Lower bound: colour by the Paley graph of the field `F`
with `4n + 1` elements (Mathlib's `GaloisField`). By Tau Ceti's `TauCeti.paleyGraph_isSRGWith`
it is strongly regular with `λ = (q − 5)/4 = n − 1`, so no edge has `n` common neighbours, and by
`TauCeti.exists_iso_compl_mul` its complement is isomorphic to it. So neither colour contains `Bₙ`
(6.0).

**Checks.** `R(B₀, B₀) = 2`; `R(B₁, B₁) = 6`, since `B₁ = K₃`; `R(B₁, Bₙ) = 2n + 3` for `n ≥ 2`
(DS1 §5.3(b)).

*Needs:* 6.0; Tau Ceti `TauCeti.paleyGraph`, `TauCeti.paleyGraph_isSRGWith`,
`TauCeti.exists_iso_compl_mul`; Mathlib `GaloisField`.

## Layer 7: paths

### 7.0 Copies of paths

Prove `pathGraph_succ_isContained_iff`: `P_{k+1} ⊑ G` exactly when `G` has a path of length `k`
(`SimpleGraph.Walk.IsPath`). It is the companion of Mathlib's `cycleGraph_isContained_iff`.

*Needs:* Mathlib `SimpleGraph.pathGraph`, `SimpleGraph.Walk.IsPath`.

### 7.1 The two-path bound

Prove `graphRamseyNumber₂_pathGraph_le`: `R(Pₘ, Pₙ) ≤ m + n − 2` for `m, n ≥ 2`. Route
(Gerencsér and Gyárfás, footnote on p. 169): among all vertices `p` and all pairs of a path of
colour `0` and a path of colour `1` that share only `p`, one of maximal total length covers every
vertex. The maximum must range over `p` too: if every edge at `p` has colour `0` and every other
edge colour `1`, the pairs at that `p` cover at most three vertices.

*Needs:* 0.5, 7.0.

### 7.2 The theorem of Gerencsér and Gyárfás

Prove `graphRamseyNumber₂_pathGraph`: `R(Pₘ, Pₙ) = n + ⌊m/2⌋ − 1` for `2 ≤ m ≤ n` (Gerencsér and
Gyárfás, Theorem 1, p. 168, there in edge counts; DS1 §5.1(a)). Upper bound, following the paper:
induction on `n`, the longer path, which leaves the case where a longest path of colour `1` has
`n − 1` vertices (for `m = n`, after exchanging the colours if necessary); conditions (i)–(iii) of
the paper (p. 168), on how the remaining vertices are joined to that path, then build a copy of `Pₘ`
in colour `0`. Lower bound: two disjoint cliques in colour `1`, on `n − 1` and on `⌊m/2⌋ − 1`
vertices, with every edge between them in colour `0`. Every component of colour `1` has fewer than
`n` vertices, and colour `0` is bipartite with a side of `⌊m/2⌋ − 1` vertices, so its paths have at
most `2⌊m/2⌋ − 1 < m` vertices.

**Checks.** `R(P₂, Pₙ) = n`; `R(P₃, P₃) = 3`; `R(P₄, P₄) = 5`.

*Needs:* 0.2, 7.0.

## Layer 8: cycles

For `3 ≤ m ≤ n` (DS1 §4.1.1(c), obtained independently by Rosta and by Faudree and Schelp, with a
simpler proof by Károlyi and Rosta):

| Case | `R(Cₘ, Cₙ)` | Range |
|---|---|---|
| `m` odd | `2n − 1` | `3 ≤ m ≤ n`, `(m, n) ≠ (3, 3)` |
| `m`, `n` both even | `n − 1 + m/2` | `4 ≤ m ≤ n`, `(m, n) ≠ (4, 4)` |
| `m` even, `n` odd | `max(n − 1 + m/2, 2m − 1)` | `4 ≤ m < n` |

The excluded pairs have `R(C₃, C₃) = R(C₄, C₄) = 6` (DS1 §4.1.1(a)).

### 8.1 Odd cycles

Prove `graphRamseyNumber₂_cycleGraph_of_odd`. The lower bound is 1.1 with `G = Cₘ` and `H = Cₙ`:
`χ(Cₘ) = 3` for odd `m` and `c(Cₙ) = n`, so `R(Cₘ, Cₙ) ≥ 2(n − 1) + 1`. Upper bound: the proof of
Károlyi and Rosta, through Mathlib's `cycleGraph_isContained_iff` and 7.0.

*Needs:* 0.5, 1.1, 7.0; Mathlib `SimpleGraph.cycleGraph_isContained_iff`.

### 8.2 Two even cycles

Prove `graphRamseyNumber₂_cycleGraph_of_even_of_even`. Lower bound: two disjoint cliques in colour
`1`, on `n − 1` and on `m/2 − 1` vertices, with every edge between them in colour `0`. Every
component of colour `1` has fewer than `n` vertices, and colour `0` is bipartite with a side of
`m/2 − 1` vertices, so its cycles have at most `m − 2` vertices. Upper bound: the proof of Károlyi
and Rosta, as in 8.1.

*Needs:* 0.5, 7.0.

### 8.3 Mixed parity

Prove `graphRamseyNumber₂_cycleGraph_of_even_of_odd`. The colouring of 8.2 gives
`n − 1 + m/2 − 1 < R`, since its argument does not use the parity of `n`. The bound `2m − 1` is
1.1 applied to the odd cycle `Cₙ` against `Cₘ`, through symmetry (0.5):
`R(Cₙ, Cₘ) ≥ (χ(Cₙ) − 1)(m − 1) + 1`. Upper bound: the proof of Károlyi and Rosta, as in 8.1.

**Checks.** `R(C₃, C₃) = 6` (with 0.3 and Tau Ceti's `R(3, 3) = 6`); `R(C₄, C₄) = 6`;
`R(C₃, Cₙ) = 2n − 1` for `n ≥ 4`; `R(C₄, Cₙ) = n + 1` for `n ≥ 6`; `R(C₆, C₆) = 8`
(DS1 §4.1.1(a)–(b)).

*Needs:* 0.5, 1.1, 7.0; Mathlib `SimpleGraph.cycleGraph`, `SimpleGraph.cycleGraph_isContained_iff`.

## Scope and ownership

This roadmap owns the Ramsey numbers of finite graphs under edge colourings of complete graphs, in
any finite number of colours: the definitions, existence and API of Layer 0, the general lower
bounds of Layer 1, the exact values for trees against complete graphs, stars, matchings, disjoint
triangles, books, paths and cycles, and Goodman's count of monochromatic triangles. It also owns
the infrastructure it introduces: the containment characterisations 3.0, 4.0, 6.0 and 7.0, the
regular graphs and colourings of 3.1–3.2, greedy tree embedding, the chromatic surplus and the
order of a largest component.

Already in the libraries and therefore not targets:

- Mathlib's edge labellings of complete graphs, copies of graphs and the families `pathGraph`,
  `cycleGraph`, `starGraph` and `boxProd`; the containment characterisations of cliques
  (`SimpleGraph.not_cliqueFree_iff_top_isContained`) and of cycles
  (`SimpleGraph.cycleGraph_isContained_iff`).
- Tau Ceti's Ramsey numbers of complete graphs and their values (RamseyNumbers), and its Paley
  graphs with their strong regularity and self-complementarity (PaleyGraphsAndCharacterSums).

Left to other roadmaps:

- RamseyNumbers owns the Ramsey numbers of complete graphs and hypergraphs, their bounds and
  values, and Schur's theorem. This roadmap depends on it through `TauCeti.ramseyNumber`.
- StructuralRamseyAndTopologicalDynamics owns the Nešetřil–Rödl theorem (§2.4), from which the
  existence of induced Ramsey graphs follows by forgetting the order.
- LovaszLocalLemma owns the local lemma and the lower bounds proved with it.
- DenseGraphLimits (completed) owns Goodman's inequality for graphons, a lower bound for the
  triangle density of one graphon in terms of its edge density. Layer 5 counts the monochromatic
  triangles of a two-colouring of a finite complete graph exactly, and does not use it.

Outside the scope: the bound `R(Bₙ, Bₙ) ≤ 4n + 1` when `4n + 1` is not a sum of two squares
(Rousseau and Sheehan; DS1 §5.3(g)), whose known proof goes through the theorem that a conference
graph on `v` vertices exists only when `v` is a sum of two squares; induced and size Ramsey numbers,
ordered Ramsey numbers and tournaments, asymptotic bounds for diagonal numbers, the Burr–Erdős
conjecture and linear bounds for graphs of bounded degree, Ramsey numbers of hypergraphs other than
complete ones, values found by computer search, and procedures for computing Ramsey numbers.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Coloring/EdgeLabeling.lean`: `SimpleGraph.TopEdgeLabeling`,
  `SimpleGraph.EdgeLabeling.labelGraph`, `SimpleGraph.TopEdgeLabeling.labelGraph_adj`,
  `SimpleGraph.TopEdgeLabeling.pullback`; `SimpleGraph.toTopEdgeLabeling` (a graph as a
  two-colouring, edges `1` and non-edges `0`), `SimpleGraph.toTopEdgeLabeling_labelGraph_compl`,
  `SimpleGraph.TopEdgeLabeling.labelGraph_toTopEdgeLabeling` (every colouring with colours `Fin 2`
  arises this way).
- `Mathlib/Combinatorics/SimpleGraph/Copy.lean`: `SimpleGraph.Copy`, `SimpleGraph.IsContained`
  (`H ⊑ G`), `SimpleGraph.IsContained.trans`, `SimpleGraph.isContained_top_iff`,
  `SimpleGraph.bot_isContained_iff_card_le`.
- `Mathlib/Combinatorics/SimpleGraph/Clique.lean`: `SimpleGraph.IsNClique`,
  `SimpleGraph.cliqueFinset`, `SimpleGraph.not_cliqueFree_iff_top_isContained`.
- `Mathlib/Combinatorics/SimpleGraph/Prod.lean`: `SimpleGraph.boxProd` (`□`),
  `SimpleGraph.boxProd_adj`.
- `Mathlib/Combinatorics/SimpleGraph/Star.lean`: `SimpleGraph.starGraph`.
- `Mathlib/Combinatorics/SimpleGraph/Hasse.lean`: `SimpleGraph.pathGraph`,
  `SimpleGraph.pathGraph_adj`.
- `Mathlib/Combinatorics/SimpleGraph/CycleGraph.lean`: `SimpleGraph.cycleGraph`,
  `SimpleGraph.cycleGraph_adj'`, `SimpleGraph.cycleGraph_isContained_iff`.
- `Mathlib/Combinatorics/SimpleGraph/Basic.lean`: `SimpleGraph.fromRel`, `SimpleGraph.fromRel_adj`,
  `SimpleGraph.neighborSet`, `SimpleGraph.commonNeighbors`.
- `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`: `SimpleGraph.IsTree`,
  `SimpleGraph.IsTree.exists_ne_and_degree_eq_one`.
- `Mathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean`: `SimpleGraph.chromaticNumber`,
  `SimpleGraph.Coloring.colorClass`, `SimpleGraph.Colorable.chromaticNumber_le`.
- `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`: `SimpleGraph.Connected`,
  `SimpleGraph.ConnectedComponent.supp`.
- `Mathlib/Combinatorics/SimpleGraph/Finite.lean`: `SimpleGraph.minDegree`.
- `Mathlib/Combinatorics/SimpleGraph/Circulant.lean`: `SimpleGraph.circulantGraph`.
- `Mathlib/Combinatorics/SimpleGraph/Matching.lean`: `SimpleGraph.Subgraph.IsMatching`.
- `Mathlib/Combinatorics/SimpleGraph/DegreeSum.lean`:
  `SimpleGraph.sum_degrees_eq_twice_card_edges`.
- `Mathlib/FieldTheory/Finite/GaloisField.lean`: `GaloisField`, `GaloisField.card`.

### From Tau Ceti

- `TauCeti/Combinatorics/Ramsey/Basic.lean`: `TauCeti.RamseyProp`, `TauCeti.ramseyNumber`,
  `TauCeti.ramseyProp_iff_ramseyNumber_le`, `TauCeti.ramseyNumber_comp_equiv`,
  `TauCeti.ramseyNumber_comm`.
- `TauCeti/Combinatorics/SimpleGraph/Coloring/EdgeLabeling.lean`:
  `SimpleGraph.TopEdgeLabeling.labelGraph_zero_eq_compl` (with two colours, colour `0` is the
  complement of colour `1`), `SimpleGraph.TopEdgeLabeling.labelGraph_pullback`,
  `SimpleGraph.EdgeLabeling.sum_degree_labelGraph`.
- `TauCeti/Combinatorics/SimpleGraph/Paley/Basic.lean`: `TauCeti.paleyGraph`,
  `TauCeti.paleyGraph_isSRGWith` (for `q ≡ 1 (mod 4)`, strongly regular with
  `λ = (q − 5)/4` and `μ = (q − 1)/4`), `TauCeti.exists_iso_compl_mul` (isomorphic to its
  complement).

## Prior formalisations

The Lean Pool libraries `FiniteRamsey` (graph Ramsey numbers, their symmetry, monotonicity,
agreement with cliques and existence), `RamseyReservoir` (`Book.lean`: copies of books and the
double counting of common neighbours against triangles) and `GoodmanSupersaturation` (Goodman's
identity, the bound and its equality case), all under the Apache 2.0 licence in
`LeanPool/lean-pool`, formalise parts of Layers 0, 5 and 6 in their own API. They are proof sources:
the targets above are stated in Tau Ceti's conventions and agree with `TauCeti.ramseyNumber`, and
the Lean Pool definitions of Ramsey numbers are not imported.

## References

- S. P. Radziszowski, *Small Ramsey numbers*, Electronic Journal of Combinatorics, Dynamic Survey
  DS1, revision 18 (24 April 2026), doi:10.37236/21. Cited as DS1 with section numbers of that
  revision; read in full for the statements of 0.1, 1.1, 1.2, 2.2, 3.3, 3.4, 4.2, Layer 6 and
  Layer 8.
- L. Gerencsér and A. Gyárfás, *On Ramsey-type problems*, Annales Universitatis Scientiarum
  Budapestinensis de Rolando Eötvös Nominatae, Sectio Mathematica 10 (1967), 167–170; read in the
  copy on Gyárfás's page at the Rényi Institute. Page numbers are the journal's.
- E. J. Cockayne and P. J. Lorimer, *The Ramsey number for stripes*, Journal of the Australian
  Mathematical Society, Series A 19 (1975), 252–256, doi:10.1017/S1446788700029554; read in the copy
  that Cambridge University Press serves openly.
- E. J. Cockayne and P. J. Lorimer, *On Ramsey graph numbers for stars and stripes*, Canadian
  Mathematical Bulletin 18 (1975), 31–34, doi:10.4153/CMB-1975-005-0; read.
- V. Chvátal, *Tree-complete graph Ramsey numbers*, Journal of Graph Theory 1 (1977), 93,
  doi:10.1002/jgt.3190010118; the statement is that of the abstract.
- C. C. Rousseau and J. Sheehan, *On Ramsey numbers for books*, Journal of Graph Theory 2 (1978),
  77–87, doi:10.1002/jgt.3190020110.
- R. J. Faudree and R. H. Schelp, *All Ramsey numbers for cycles in graphs*, Discrete Mathematics 8
  (1974), 313–329, doi:10.1016/0012-365X(74)90151-4; V. Rosta, *On a Ramsey type problem of J. A.
  Bondy and P. Erdős, I and II*, Journal of Combinatorial Theory, Series B 15 (1973), 94–120,
  doi:10.1016/0095-8956(73)90035-X; G. Károlyi and V. Rosta, *Generalized and geometric Ramsey
  numbers for cycles*, Theoretical Computer Science 263 (2001), 87–98,
  doi:10.1016/S0304-3975(00)00233-4. All three are in Elsevier's open archive. The proof of Károlyi
  and Rosta is the intended route for every row of the table in Layer 8, on the authority of DS1
  §4.1.1(c), which credits it with the whole table; it has not been read for this roadmap.
- The papers of Chvátal and Harary (1972), Harary (1972), Burr and Roberts (1973), Burr, Erdős and
  Spencer (1975), Burr (1981), Goodman (1959) and Schwenk (1972), and the papers on cycles and
  books above, are named as DS1 attributes the results; their statements here are DS1's, and no
  locator into them is given.
