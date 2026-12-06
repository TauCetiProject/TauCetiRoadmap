# Roadmap: entropy and counting in graphs

**Summary.** This roadmap proves the classical sharp upper bounds for three counts on finite
graphs: perfect matchings, homomorphisms into a fixed target, and independent sets. In each the
extremal graph is a disjoint union of complete bipartite graphs `K_{d,d}`. The headline theorems
are these.

- **Brégman's theorem.** A square `0/1` matrix with row sums `r_1, …, r_n` has permanent at most
  `∏ (r_i!)^(1/r_i)`, a zero row contributing the factor `1`.
- **The Kahn–Lovász theorem.** A finite graph has at most `∏_v (d(v)!)^(1/(2 d(v)))` perfect
  matchings, the product running over all vertices with their degrees `d(v)`; a vertex of degree
  `0` contributes the factor `1`.
- **The Galvin–Tetali theorem.** For a `d`-regular bipartite graph `G` on `n` vertices and any
  finite target `H`, loops allowed, `hom(G, H)^(2d) ≤ hom(K_{d,d}, H)^n`. It follows from Kahn's
  bound for every `d`-regular graph with a linear order on its vertices:
  `hom(G, H)^d ≤ ∏_v hom(K_{p(v),p(v)}, H)`, where `p(v)` counts the neighbours of `v` below `v`.
- **The Kahn–Zhao theorem.** Every `d`-regular graph on `n` vertices, bipartite or not, has
  `i(G)^(2d) ≤ (2^(d+1) − 1)^n` independent sets, counting the empty set.

The homomorphism and independent-set bounds are written with exponents cleared, so they hold as
stated also for `d = 0`. The proofs follow Galvin's lecture notes on entropy and counting.
Brégman's theorem is proved by Radhakrishnan's random-order argument, written with Jensen's
inequality in place of entropy. The Kahn–Lovász theorem follows from it by the comparison of
Alon and Friedland, who showed that the square of the number of perfect matchings is at most the
permanent of the adjacency matrix. Kahn's bound, and with it the Galvin–Tetali theorem, comes
from the submodularity of Shannon entropy together with one local inequality, proved here. The
Kahn–Zhao theorem reduces to the Galvin–Tetali theorem by Zhao's swapping lemma on the bipartite
double cover.

The roadmap builds on Mathlib's simple graphs, matchings, permanents and adjacency matrices, and
on the finite-label entropy of EntropyAndSourceCoding, whose submodularity inequality is the one
entropy inequality the homomorphism bounds take from it. It counts homomorphisms in the form of Tau
Ceti's homomorphism counting, extended to targets with loops. MatchingTheory does not treat the
counting of perfect matchings; Layer 1 supplies the Brégman and Kahn–Lovász upper bounds.

Layer 1 treats permanents and perfect matchings, Layer 2 homomorphism counts by entropy, and
Layer 3 independent sets in regular graphs, bipartite or not.

## Conventions

- Graphs are Mathlib `SimpleGraph`s on finite vertex types, with `n` vertices. Regularity is
  Mathlib's `IsRegularOfDegree d`; bipartite is Mathlib's `IsBipartite`, that is 2-colourable.
  `K_{d,d}` is Mathlib's `completeBipartiteGraph (Fin d) (Fin d)`; `K_{0,0}` is the graph on the
  empty type.
- A target is a relation `H` on a finite type `W`. A homomorphism from `G` to `H` is a map
  `f : V → W` with `H (f a) (f b)` for every ordered pair `(a, b)` of adjacent vertices, and
  `homCount G H` counts them. Since adjacency is symmetric, only the symmetric part of `H`
  matters, and `H` may relate a point to itself (a loop). For a simple graph `H'`,
  `homCount G H'.Adj` is the number of graph homomorphisms `G →g H'` by Tau Ceti's
  `SimpleGraph.card_hom_eq_card_adjPreservingMaps`. A map from the empty type is unique, so
  `hom(K_{0,0}, H) = 1`.
- `indepSetCount G` is the number of finite sets of vertices that are independent in Mathlib's
  sense, the empty set included. With `H_ind` the relation on `Bool` that holds unless both
  arguments are `true`, `f ↦ {v | f v = true}` identifies the homomorphisms to `H_ind` with the
  independent sets.
- The permanent is Mathlib's `Matrix.permanent`, `perm M = Σ_σ ∏_i M (σ i) i`; for a `0/1` matrix
  it counts the permutations `σ` with `M (σ i) i = 1` for all `i`, and by
  `Matrix.permanent_transpose` also those with `M i (σ i) = 1` for all `i`. Perfect matchings are
  the subgraphs `M` of `G` with Mathlib's `M.IsPerfectMatching`, counted by `Set.ncard`.
- Real powers are `Real.rpow`, so `x ^ (0⁻¹) = x ^ 0 = 1`: a zero row in 1.1 and a vertex of degree
  `0` in 1.3 contribute the factor `1`; in both cases the count on the left is `0`.
- Entropy is in nats. For a label `X : Ω → A` into a finite type on a probability space,
  `labelEntropy μ X = Σ_a negMulLog (μ (X = a))`, and `subLabel X S` is the joint label of a
  family `(X i)` over a finite index set `S`; both are copied verbatim from EntropyAndSourceCoding
  §1.1. Three elementary facts about it are used in the route of 2.2 and proved there from the
  definition: the entropy of a label that is injective on a uniform finite space of `N` points is
  `log N`; a label with a single value has entropy `0`; and composing a label with an injective
  map does not change its entropy.

## Layer 1: permanents and perfect matchings

### 1.1 Brégman's theorem

Let `A` be a square matrix with entries in `{0, 1}` indexed by a finite type, with row sums
`r_i = Σ_j A i j`. Then `perm A ≤ ∏_i (r_i!)^(1/r_i)`.

Checks.

- For the all-ones `3 × 3` matrix, `perm = 6 = ∏_i (3!)^(1/3)`, while the naive bound `∏ r_i` is
  `27`.
- The `1 × 1` matrix `(2)` has permanent `2` and row sum `2`, and `(2!)^(1/2) = √2 < 2`: the
  hypothesis that the entries are `0` or `1` is needed.

*Needs:* Mathlib's permanent and `Matrix.permanent_transpose`; the convexity of `exp`
(`convexOn_exp`, with `ConvexOn.map_sum_le`).

Source: Galvin2014, Theorem 5.1 (p. 17), proved there by Radhakrishnan's entropy argument (§5.2,
pp. 18–20). The route below is that argument with entropy replaced by Jensen's inequality.

Route. Let `S` be the set of permutations `π` with `A i (π i) = 1` for all `i`, so `perm A = |S|`.
If `S` is empty the claim holds, the right side being positive; otherwise every `r_i ≥ 1`. Write
`R_i = {j | A i j = 1}`, so `|R_i| = r_i`, and let `N` be the number of rows.

1. Fix a linear order `τ` of the rows, listing them as `i_1, …, i_N`. For `π ∈ S` let
   `L_i(π, τ)` be the number of `j ∈ R_i` not of the form `π(i')` with `i'` before `i`; it is at
   least `1`, since `π i` counts. Consider sequences `(c_1, …, c_k)` of distinct columns with
   `c_m ∈ R_{i_m}`, weighted by `∏_{m ≤ k} 1/ℓ_m`, where `ℓ_m` is the number of elements of
   `R_{i_m}` outside `{c_1, …, c_{m−1}}`. The extensions of a sequence by one column have weights
   summing to at most its own weight (to it when `ℓ_{k+1} ≥ 1`, to `0` otherwise), so by induction
   on `k` the weights of all sequences of length `N` sum to at most `1`. Each `π ∈ S` gives the
   sequence `(π i_1, …, π i_N)`, distinct for distinct `π`, of weight `∏_i 1/L_i(π, τ)`. Hence
   `Σ_{π ∈ S} exp(−Σ_i log L_i(π, τ)) ≤ 1`.
2. By the convexity of `exp` with equal weights `1/|S|`,
   `exp(−(1/|S|) Σ_π Σ_i log L_i(π, τ)) ≤ 1/|S|`, that is
   `log |S| ≤ (1/|S|) Σ_{π ∈ S} Σ_i log L_i(π, τ)` for every `τ`.
3. Average over the `N!` orders `τ`. Fix `π ∈ S` and a row `i`. The set `Q = π⁻¹(R_i)` has `r_i`
   elements and contains `i`, and `L_i(π, τ)` is the number of `q ∈ Q` not before `i` in `τ`, the
   rank of `i` in `Q` counted from the end. For `q ∈ Q`, exchanging the positions of `i` and `q`
   is a bijection of the orders that exchanges the ranks of `i` and `q` in `Q`. So for each `k`
   the number of orders in which `i` has rank `k` is the same for every element of `Q`; these
   numbers add up over `Q` to `N!`, since each order puts exactly one element of `Q` at rank `k`.
   Hence each value `1, …, r_i` is taken by exactly `N!/r_i` orders, and the average of
   `log L_i(π, τ)` is `(1/r_i) Σ_{k ≤ r_i} log k = log(r_i!)/r_i`.
4. Hence `log |S| ≤ Σ_i log(r_i!)/r_i`; exponentiate.

### 1.2 The comparison of Alon and Friedland

For a finite graph `G`, the square of the number of perfect matchings is at most the permanent of
the adjacency matrix: `pm(G)^2 ≤ perm(A_G)`.

Checks.

- For `K_4`, `pm = 3` and `perm(A_{K_4}) = 9`, the number of derangements of four points: every
  cycle cover of `K_4` is even, so equality holds.
- For `K_3`, `pm = 0` and `perm(A_{K_3}) = 2`, the two orientations of the triangle.

*Needs:* Mathlib's matchings, adjacency matrix and permanent.

Source: Galvin2014, §5.3 (pp. 20–21). The route is that argument written out.

Route. A permutation `σ` contributes `1` to `perm(A_G)` exactly when `σ v` is adjacent to `v` for
every `v` (by the transpose remark of the Conventions and the symmetry of `A_G`). Call a spanning
subgraph whose components are single edges and cycles of length at least `3` a cycle cover, and
call it even when all those cycles have even length; let `c(C)` be the number of its cycles.

1. Such a `σ` has no fixed point, its 2-cycles are edges and its longer cycles are cycles of `G`
   with an orientation, so it determines a cycle cover `C`; conversely each `C` arises from exactly
   `2^c(C)` permutations, one orientation per cycle. So `perm(A_G) = Σ_C 2^c(C)` over all cycle
   covers.
2. Two perfect matchings `M_1`, `M_2` have as union an even cycle cover: common edges are single
   edges, and the rest alternates between `M_1` and `M_2`. Conversely an even cycle cover `C`
   arises from exactly `2^c(C)` ordered pairs: the single edges lie in both matchings, and each
   cycle splits into two alternating perfect matchings of it, in two orders. So
   `pm(G)^2 = Σ_C 2^c(C)` over the even cycle covers.
3. The even cycle covers are among the cycle covers and the summands agree.

### 1.3 The Kahn–Lovász theorem

A finite graph `G` with degrees `d(v)` has at most `∏_v (d(v)!)^(1/(2 d(v)))` perfect matchings.

Checks.

- For `K_{3,3}`, `pm = 6 = ∏_v (3!)^(1/6)`: equality, and likewise for every disjoint union of
  copies of `K_{d,d}`.
- For `K_4`, `pm = 3` and the bound is `6^(2/3)`; with exponents cleared, `3^3 = 27 ≤ 36 = 6^2`.

*Needs:* 1.1, 1.2; Mathlib's `adjMatrix_mulVec_const_apply` (the row sums of the adjacency
matrix are the degrees) and `Real.rpow_mul`.

Source: Galvin2014, Theorem 5.2 (p. 18) and §5.3 (pp. 20–21).

Route. The adjacency matrix with entries in `ℕ` has entries `0` or `1` and row sums `d(v)`. By
1.2 and 1.1, `pm(G)^2 ≤ ∏_v (d(v)!)^(1/d(v))`. Both sides are nonnegative; take square roots and
use `(x^(1/d))^(1/2) = x^(1/(2d))` for `x ≥ 0` (also for `d = 0`, where both exponents are `0`).

### Examples

- For `d ≥ 1`, a `d`-regular bipartite graph on `2m` vertices has at most `(d!)^(m/d)` perfect
  matchings, by 1.1 applied to its biadjacency matrix.
- The Petersen graph is 3-regular on ten vertices with six perfect matchings; 1.3 gives
  `pm ≤ 6^(5/3)`, and indeed `6^3 = 216 ≤ 7776 = 6^5`.

### Dependencies

Mathlib's permanent, matchings, adjacency matrix, `convexOn_exp` and `Real.rpow_mul`; 1.1 and
1.2 for 1.3.

## Layer 2: homomorphism counts by entropy

### 2.1 The local entropy inequality

Let `(Ω, μ)` be a probability space and `X : Ω → A`, `Y : Ω → B` measurable labels into finite
types with measurable singletons. Let `S : B → Finset A` with `X ω ∈ S (Y ω)` for every `ω`, and
let `d` be a natural number. Then

`H(Y) + d (H(Y, X) − H(Y)) ≤ log Σ_b |S b|^d`,

where `H(Y, X)` is the entropy of the pair label `ω ↦ (Y ω, X ω)`.

Checks.

- For `Y` uniform on `B` and, given `Y = b`, `X` uniform on `S b` with all `|S b| = s ≥ 1`, both
  sides are `log(|B| s^d)`: equality.
- For `d = 0` the statement is `H(Y) ≤ log |B|`.

*Needs:* Mathlib's `Real.concaveOn_negMulLog` and `strictConcaveOn_log_Ioi`, with
`ConcaveOn.le_map_sum`; `Real.negMulLog_mul` and `MeasureTheory.measureReal_biUnion_finset`.

Source: Galvin2014, §6.2, equations (18) and (19) (pp. 24–25), there for a uniformly chosen
colouring; the argument is the same for every law. Proved here.

Route. Write `p_b = μ(Y = b)` and `q_{b,a} = μ(Y = b, X = a)`. By measurability and finite
additivity over the disjoint events `X = a`, respectively `Y = b`
(`MeasureTheory.measureReal_biUnion_finset`), `Σ_a q_{b,a} = p_b` and `Σ_b p_b = 1`, and
`q_{b,a} = 0` unless `a ∈ S b`.

1. For `p_b > 0` put `h_b = Σ_a negMulLog(q_{b,a}/p_b)`. Since
   `negMulLog q = p · negMulLog(q/p) − q log p` for `p > 0` (`Real.negMulLog_mul` applied to
   `q = p · (q/p)`), summing over `a` gives
   `Σ_a negMulLog q_{b,a} = p_b h_b + negMulLog p_b`; for `p_b = 0` both sides are `0`. Hence
   `H(Y, X) − H(Y) = Σ_{p_b > 0} p_b h_b`.
2. For `p_b > 0` the numbers `q_{b,a}/p_b`, `a ∈ S b`, are nonnegative with sum `1`, and the event
   `Y = b` is nonempty, so `S b` is nonempty. By concavity of `negMulLog` with equal weights on
   `S b`, `h_b ≤ log |S b|`.
3. Since `d ≥ 0`, the left side is at most `Σ_{p_b > 0} p_b log(|S b|^d / p_b)`. By concavity of
   `log` with weights `p_b` this is at most `log Σ_{p_b > 0} |S b|^d`, and the sum only grows when
   the `b` with `p_b = 0` are added.

### 2.2 Kahn's bound for regular graphs

Let `G` be a `d`-regular graph on a linearly ordered finite vertex set, let `p(v)` be the number of
neighbours of `v` below `v`, and let `H` be a relation on a finite type. Then
`hom(G, H)^d ≤ ∏_v hom(K_{p(v),p(v)}, H)`.

Checks.

- For `K_4` and `H` the equality relation on two points (two looped vertices, no edge between),
  `hom(K_4, H) = 2`, the values `p(v)` are `0, 1, 2, 3`, and the right side is `1 · 2 · 2 · 2`:
  equality, `2^3 = 8`.
- For `d = 0` both sides are `1`.

*Needs:* 2.1; EntropyAndSourceCoding §1.1, the submodularity of entropy
(`TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_subLabel_union_add_inter_le`), with its
definitions `labelEntropy` and `subLabel`; Mathlib's `Real.negMulLog_zero`, `Real.negMulLog_one`
and `Finset.equivFin`.

Source: Galvin2014, Theorem 6.3 (p. 23), proved in §6.3 (p. 25) from Kahn's conditional form of
Shearer's lemma. Galvin assumes `d ≥ 2`, `n ≥ d + 1` and a symmetric target; the route below uses
submodularity alone and proves the statement for every `d` and every relation `H`.

Route. If `hom(G, H) = 0` the claim holds: for `d ≥ 1` the left side is `0`, and for `d = 0`
both sides are `1`, every `p(v)` being `0` and every factor `hom(K_{0,0}, H) = 1`. Otherwise let
`Ω` be the finite set of homomorphisms, of size `N = hom(G, H) ≥ 1`, with the discrete σ-algebra
and the uniform law `μ{f} = 1/N`; give `W` and the value types of all joint labels below the
discrete σ-algebras, so that every label on `Ω` is measurable. Put `X_v(f) = f v` and write `H(T)`
for the entropy of `subLabel X T`.

Three facts about `labelEntropy` are used, each read off from the definition
`labelEntropy μ Z = Σ_a negMulLog (μ (Z = a))`.

- If `Z` is injective on `Ω`, each event `Z = a` is a single point of mass `1/N` for the `N`
  values `a` taken by `Z` and is empty otherwise, so the entropy is
  `N · negMulLog (1/N) = log N`, using `negMulLog 0 = 0` (`Real.negMulLog_zero`).
- If `Z` takes a single value `c`, the event `Z = c` is `Ω`, of mass `1`, and the other events
  are empty, so the entropy is `negMulLog 1 = 0` (`Real.negMulLog_one`).
- If `g` is injective, the event `g ∘ Z = b` is the event `Z = a` when `b = g a` and is empty
  when `b` is not a value of `g`, so the sums defining the entropies of `g ∘ Z` and of `Z` differ
  only by terms `negMulLog 0 = 0`.

The joint label `subLabel X univ` is injective on `Ω`, a homomorphism being determined by its
values, so `H(V) = log hom(G, H)`; and `subLabel X ∅` takes values in the one-point type of maps
on the empty set, so `H(∅) = 0`.

1. List the vertices in order `v_1 < … < v_n`, put `T_k = {v_1, …, v_k}` and
   `Δ(v_k) = H(T_k) − H(T_{k−1})`. The sum telescopes: `Σ_v Δ(v) = log hom(G, H)`.
2. With `P(v)` the set of neighbours below `v`, submodularity for `T_{k−1}` and `P(v_k) ∪ {v_k}`
   (union `T_k`, intersection `P(v_k)`) gives `Δ(v) ≤ H(P(v) ∪ {v}) − H(P(v))`.
3. For a vertex `w` with `P(w) = {u_1 < … < u_p}`, submodularity for the initial segment before
   `u_j` and `{u_1, …, u_j}` gives `Δ(u_j) ≤ H({u_1, …, u_j}) − H({u_1, …, u_{j−1}})`; summing
   over `j`, `Σ_{u ∈ P(w)} Δ(u) ≤ H(P(w))`.
4. In a `d`-regular graph, `d − p(v)` is the number of `w` with `v ∈ P(w)`. So
   `d log hom(G, H) = Σ_v p(v) Δ(v) + Σ_w Σ_{u ∈ P(w)} Δ(u)`, and by steps 2 and 3,
   `d log hom(G, H) ≤ Σ_w (H(P(w)) + p(w) (H(P(w) ∪ {w}) − H(P(w))))`.
5. Fix `w` with `p = p(w)`. The pair `(subLabel X P(w), X_w)` is `g ∘ subLabel X (P(w) ∪ {w})`,
   where `g` restricts a map on `P(w) ∪ {w}` to `P(w)` and evaluates it at `w`; `g` is injective,
   so by the third fact `H(P(w) ∪ {w})` is the entropy of that pair. For `C : P(w) → W` let
   `S_C = {c | H (C u) c ∧ H c (C u) for all u ∈ P(w)}`; every homomorphism has `f w ∈ S_C` for
   `C` its restriction to `P(w)`. By 2.1 the summand for `w` is at most `log Σ_C |S_C|^p`. A
   homomorphism from `K_{p,p}` is a map `C` on one side (after the bijection `Finset.equivFin` of
   `P(w)` with `Fin p`)
   with `p` independent choices in `S_C` on the other, so `Σ_C |S_C|^p = hom(K_{p,p}, H)`.
6. Exponentiate.

### 2.3 The Galvin–Tetali theorem

Let `G` be a `d`-regular bipartite graph on `n` vertices and `H` a relation on a finite type.
Then `hom(G, H)^(2d) ≤ hom(K_{d,d}, H)^n`.

Checks.

- Bipartiteness is needed: for `K_4` (3-regular, not bipartite) and the equality relation on two
  points, `hom(K_4, H)^6 = 64 > 16 = hom(K_{3,3}, H)^4`.
- Equality holds for every disjoint union of copies of `K_{d,d}`.

*Needs:* 2.2; Mathlib's `IsBipartite` (a 2-colouring) and `Fintype.equivFin`.

Source: Galvin2014, Theorem 6.2 (p. 22), due to Galvin and Tetali, with the remark that
Theorem 6.3 implies it (p. 23), there for `d ≥ 2`, `n ≥ d + 1` and a symmetric target. The
route, with two orders in place of Galvin's one, gives every `d` and every relation `H`.

Route. Let `c` be a 2-colouring with colour classes `E` and `O`. Order the vertices with `E`
before `O` and in any order within each class, for instance lexicographically by the pair of the
colour and the index under an enumeration `Fintype.equivFin V`. A vertex of `E` has all its
neighbours in `O`, so `p(v) = 0`; a vertex of `O` has `p(v) = d`. By 2.2 and `hom(K_{0,0}, H) = 1`,
`hom(G, H)^d ≤ hom(K_{d,d}, H)^|O|`. Ordering `O` before `E` gives
`hom(G, H)^d ≤ hom(K_{d,d}, H)^|E|`. Multiply, using `|E| + |O| = n`.

### Examples

- Proper `q`-colourings are the homomorphisms to the complete graph `K_q`: for a `d`-regular
  bipartite graph, `c_q(G)^(2d) ≤ c_q(K_{d,d})^n`. For the 6-cycle and `q = 3`,
  `c_3(C_6) = 66`, `c_3(K_{2,2}) = 18`, and `66^4 = 18974736 ≤ 34012224 = 18^6`.
- With `H = H_ind`, 2.3 is Kahn's bound for bipartite regular graphs,
  `i(G)^(2d) ≤ (2^(d+1) − 1)^n`.

### Dependencies

EntropyAndSourceCoding §1.1 (definitions and submodularity); Mathlib's concavity of `negMulLog`
and `log`, its values at `0` and `1` and `negMulLog_mul`; 2.1 for 2.2, and 2.2 for 2.3.

## Layer 3: independent sets in regular graphs

### 3.1 Zhao's swapping lemma

For a finite graph `G` and every `k`, the ordered pairs `(A, B)` of independent sets with
`|A| + |B| = k` are as many as the ordered pairs `(A, B)` of vertex sets with no edge between `A`
and `B`, with `G[A ∪ B]` bipartite, and with `|A| + |B| = k`.

Checks.

- For the triangle and `k = 2` both sides are `9`: on the left the pairs of singletons; on the
  right the three pairs `({v}, {v})`, the three pairs `(e, ∅)` and the three pairs `(∅, e)` for
  an edge `e`.
- The condition that `G[A ∪ B]` be bipartite is needed: for the triangle and `k = 3` the left side
  is `0`, while `(V, ∅)` has no edge between its parts.

*Needs:* Mathlib's independent sets, induced subgraphs and `IsBipartite`.

Source: Zhao2010, Lemma (§2, p. 2). The route is its proof written out.

Route. Let `K` be the set of pairs `(A, B)` with `G[A ∪ B]` bipartite. For each `W` with `G[W]`
bipartite fix a partition `W = W_1 ∪ W_2` into two independent sets (from a 2-colouring). Define
`Φ(A, B) = ((A ∩ W_1) ∪ (B ∩ W_2), (A ∩ W_2) ∪ (B ∩ W_1))` with `W = A ∪ B`.

1. The union of the two parts of `Φ(A, B)` is `W`, so `Φ(A, B) ∈ K` and `Φ` uses the same
   partition again; since `W_1` and `W_2` are disjoint, `Φ(Φ(A, B)) = (A, B)` and
   `|A'| + |B'| = |A| + |B|` for `(A', B') = Φ(A, B)`.
2. A pair of independent sets lies in `K` (`A` and `B \ A` are independent and cover `A ∪ B`).
   Its image has no edge between its parts. An edge from `A ∩ W_1` to `A ∩ W_2` joins two
   vertices of `A`; from `A ∩ W_1` to `B ∩ W_1`, two vertices of `W_1`; from `B ∩ W_2` to
   `A ∩ W_2`, two vertices of `W_2`; from `B ∩ W_2` to `B ∩ W_1`, two vertices of `B`. Each of
   these sets is independent.
3. A pair with no edge between its parts and bipartite union is sent to a pair of independent
   sets: `(A ∩ W_1) ∪ (B ∩ W_2)` has no edge inside `W_1`, none inside `W_2`, and none between `A`
   and `B`; likewise for the second part.
4. So `Φ` restricts to a size-preserving bijection between the two sets of the statement.

### 3.2 The Kahn–Zhao theorem

Every `d`-regular graph `G` on `n` vertices has `i(G)^(2d) ≤ (2^(d+1) − 1)^n`.

Checks.

- Equality for disjoint unions of copies of `K_{d,d}`; for the 8-cycle, `i = 47` against the
  bound `7^2 = 49`.
- For the Petersen graph, `i = 76` and `76^6 = 192699928576 ≤ 576650390625 = 15^10`.

*Needs:* 2.3, 3.1; Mathlib's `SimpleGraph.bipartiteDoubleCover` and
`SimpleGraph.isBipartite_bipartiteDoubleCover`.

Source: Zhao2010, Corollary 3 and the proof of Theorem 2 (pp. 2–3); the bipartite case is Kahn's
(Galvin2014, p. 22).

Route. Let `D` be Mathlib's bipartite double cover `G.bipartiteDoubleCover` on `V ⊕ V`, in which
`inl a` is adjacent to `inr b`, and `inr a` to `inl b`, exactly when `a` is adjacent to `b`. It has
`2n` vertices and is bipartite (`SimpleGraph.isBipartite_bipartiteDoubleCover`); it is
`d`-regular, since the neighbours of `inl a` are the `inr b` with `b` a neighbour of `a`, and
likewise for `inr a`.

1. The independent sets of `D` correspond to the pairs `(A, B)` of vertex sets of `G` with no edge
   between `A` and `B` (the vertices `a` with `inl a` in the set, and the `b` with `inr b`). These
   include all pairs of 3.1's right side, so summing 3.1 over `k` gives `i(G)^2 ≤ i(D)`.
2. By the Conventions, `i(D) = hom(D, H_ind)` and `i(K_{d,d}) = hom(K_{d,d}, H_ind)`: a map `f`
   into `Bool` is a homomorphism to `H_ind` exactly when no two adjacent vertices both take the
   value `true`, that is when `{v | f v = true}` is independent, and `f ↦ {v | f v = true}` is a
   bijection from the maps onto the finite sets of vertices. An
   independent set of `K_{d,d}` lies in one side, so `i(K_{d,d}) = 2 · 2^d − 1`.
3. By 2.3 for `D`, `i(G)^(4d) ≤ i(D)^(2d) ≤ (2^(d+1) − 1)^(2n)`. Both sides are squares of natural
   numbers; take square roots.

### Examples

- For the 7-cycle, `i = 29` and the bound `7^(7/4)` is about `30.1`: `29^4 = 707281 ≤ 823543 =
  7^7`.

### Dependencies

Mathlib's independent sets, `IsBipartite` and bipartite double cover; 2.3 and 3.1.

## Scope and ownership

Owned here: Brégman's theorem, the comparison of Alon and Friedland, the Kahn–Lovász theorem, the
local entropy inequality, Kahn's bound for ordered regular graphs, the Galvin–Tetali theorem,
Zhao's swapping lemma and the Kahn–Zhao theorem, with the definitions `homCount` and
`indepSetCount`.

Already in the libraries, on main or in EntropyAndSourceCoding, and therefore not targets:

- Shannon entropy of finite labels and its basic laws: ProbabilisticAndMetricNumberTheory §5.1a
  defines the finite-label entropy in prose and has the chain rule and the bound by `log |A|` among
  its targets; EntropyAndSourceCoding §1.1 and §1.2 state submodularity and Shearer's lemma in
  Lean, and its definitions are copied here. ClassicalErgodicTheory §4.6 has a finite-set Shearer
  inequality for the finite-window labels of amenable group actions among its targets, and
  EntropyMethodAndProductConcentration §3.2 Han's inequality for relative entropies.
- Homomorphism counts into simple graphs and homomorphism densities (Tau Ceti), and Sidorenko's
  inequality for `C_4` (Tau Ceti's `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four`, from the
  completed DenseGraphLimits).
- The bipartite double cover of a simple graph and its bipartiteness (Mathlib), used in 3.2.

Not treated here: lower bounds for permanents (van der Waerden's conjecture), which MatchingTheory
also leaves aside; the characterisation of the equality case of Brégman's theorem; weighted forms
(the independence polynomial and weighted homomorphisms of Galvin and Tetali); Kahn's conjecture
for irregular graphs; counting all matchings; Sidorenko's conjecture; the Loomis–Whitney and
Bollobás–Thomason box inequalities.

**Prior formalization.** The public Lean developments below contain related material. None
proves a target of this roadmap: atlas-lean states several of them with `sorry`, and the others
treat neighbouring statements.

- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at commit
  2fa0fb67), `CslibFrontier/Probability/Shearer.lean` by S. Schlesinger: for the entropy of a
  probability mass function on a finite product, that conditioning on more coordinates does not
  increase entropy (`Cslib.Probability.PMF.conditionalEntropy_map_restrict_le`), Shearer's lemma
  (`Cslib.Probability.PMF.mul_entropy_le_sum_entropy_map_restrict`), Han's inequality, the
  subadditivity of entropy and Shearer's lemma for counting
  (`Cslib.Finset.card_pow_le_prod_card_image_restrict`);
  `CslibFrontier/Probability/LoomisWhitney.lean` proves the discrete Loomis–Whitney inequality. The
  two files contain no `sorry`. The entropy is that of a `PMF`, not of a label on a probability
  space; there is no permanent bound and no homomorphism or independent-set count.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (licence restricting machine-learning
  use; read at commit f99a5a5dc), under `v1/Atlas/ProbabilisticMethodsInCombinatorics/code/`:
  - `Chapter10/Permanent.lean`: `bregman_minc_inequality` and `bregman_minc_inequality_gen`,
    Brégman's theorem, with `sorry`; `matching_sq_le_permanent`, the Alon–Friedland comparison,
    with `sorry`; `kahn_lovasz_inequality`, the Kahn–Lovász theorem, derived from these two.
  - `Chapter10/KahnZhao.lean`: `kahn_zhao_bipartite`, `kahn_zhao` and
    `numIndSets_sq_le_numIndSets_bipartiteDoubleCover`, the Kahn and Kahn–Zhao bounds and the
    double-cover inequality, with `sorry`.
  - `Chapter10/ShearerCovering.lean`: `swapping_trick_injection`, an injection of pairs of
    independent sets into independent sets of the double cover, with `sorry`, and
    `indep_sets_sq_le_bipartite_double_cover`, the inequality `i(G)^2 ≤ i(G × K_2)`, derived from
    it.
  - `GalvinTetali.lean`: `galvin_tetali`, the Galvin–Tetali theorem, with `sorry`.
  - `GraphColoringBound.lean`: `sah_sawhney_colorings_bound`, the bound
    `c_q(G) ≤ c_q(K_{d,d})^(n/(2d))` for proper colourings of `d`-regular graphs, with `sorry`;
    not treated here.
  - `Chapter10/ShearerChainRule.lean`: `shearer_entropy_inequality`, Shearer's lemma for marginal
    entropies, resting on a lemma stated with `sorry`.
  - Outside the course, `MathlibExt/LinearAlgebra/Matrix/PermanentCounting.lean`:
    `permanent_boole_eq_card`, the permanent of a `0/1` matrix as a number of permutations,
    proved.
- [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit eb705e14d) ports
  definitions of the atlas-lean files above, their lemma that the row sums of the adjacency
  matrix are the degrees, and atlas-lean's Shearer files; it has no theorem on the bounds of this
  roadmap.
- [nimaanari/formalization-beyond-bethe](https://github.com/nimaanari/formalization-beyond-bethe)
  (Apache-2.0; read at commit 325cda6d2; no `sorry` in its files) proves, for positive real
  matrices, that the permanent is at most `√2^n` times the Bethe permanent
  (`permanent_le_sqrtTwo_pow_mul_bethePermanent_of_positive`); this is a different upper bound
  for permanents, not Brégman's.

Nothing is taken from these files; the statements here are in a different shape (relations as
targets, exponents cleared, Mathlib's perfect matchings and bipartiteness). An implementer may
reuse the cslib-frontier proofs, under their licence, when proving the entropy inputs of Layer 2.

## Exact supplier contracts

### From Mathlib

- `Matrix.permanent` (`Mathlib/LinearAlgebra/Matrix/Permanent.lean`), over a commutative
  semiring, `perm M = Σ_σ ∏_i M (σ i) i`; `Matrix.permanent_transpose`: `Mᵀ.permanent =
  M.permanent`.
- `SimpleGraph.adjMatrix` (`Mathlib/Combinatorics/SimpleGraph/AdjMatrix.lean`) and
  `SimpleGraph.adjMatrix_mulVec_const_apply`: for finite `V` and a non-associative semiring,
  `(adjMatrix α G *ᵥ const a) v = degree v * a`.
- `SimpleGraph.Subgraph.IsPerfectMatching` (`Mathlib/Combinatorics/SimpleGraph/Matching.lean`).
- `SimpleGraph.IsRegularOfDegree` (`Mathlib/Combinatorics/SimpleGraph/Finite.lean`, locally
  finite graphs), `SimpleGraph.IsBipartite` (`Mathlib/Combinatorics/SimpleGraph/Bipartite.lean`,
  an abbreviation of `Colorable 2`), `completeBipartiteGraph`
  (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`), `SimpleGraph.IsIndepSet`
  (`Mathlib/Combinatorics/SimpleGraph/Clique.lean`) and `SimpleGraph.induce`.
- `SimpleGraph.bipartiteDoubleCover` (`Mathlib/Combinatorics/SimpleGraph/Bipartite.lean`), on
  `V ⊕ V` with `inl a ~ inr b` and `inr a ~ inl b` iff `a ~ b`, and
  `SimpleGraph.isBipartite_bipartiteDoubleCover`.
- `Real.negMulLog` and `Real.concaveOn_negMulLog` (concave on `[0, ∞)`); `strictConcaveOn_log_Ioi`;
  `convexOn_exp`; `ConcaveOn.le_map_sum` and `ConvexOn.map_sum_le` (Jensen's inequality for finite
  weights summing to `1`); `Real.rpow_mul` (for `0 ≤ x`); `Real.negMulLog_mul`
  (`negMulLog (x y) = y negMulLog x + x negMulLog y`), `Real.negMulLog_zero`, `Real.negMulLog_one`;
  `MeasureTheory.measureReal_biUnion_finset` (finite additivity of `μ.real`); `Finset.equivFin`.

### From Tau Ceti

- `SimpleGraph.card_hom_eq_card_adjPreservingMaps`
  (`TauCeti/Combinatorics/SimpleGraph/Counting.lean`):
  `Nat.card (F →g G) = Nat.card {ψ // ∀ a b, F.Adj a b → G.Adj (ψ a) (ψ b)}`, cited in the
  Conventions to relate `homCount` to graph homomorphisms.

### From TauCetiRoadmap.EntropyAndSourceCoding

- `labelEntropy` and `subLabel` (§1.1), copied verbatim.
- `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_subLabel_union_add_inter_le` (§1.1): for a
  probability measure `μ`, measurable labels `X i` into finite types with measurable singletons,
  and finite index sets `S`, `T`,
  `H(X_{S ∪ T}) + H(X_{S ∩ T}) ≤ H(X_S) + H(X_T)`.

## References

- [Galvin2014] David Galvin, *Three tutorial lectures on entropy and counting*, arXiv:1406.7872
  (2014). Theorems 5.1, 5.2, 6.2, 6.3; §§5.2, 5.3, 6.2, 6.3.
- [Zhao2010] Yufei Zhao, *The number of independent sets in a regular graph*, Combin. Probab.
  Comput. 19 (2010), 315–320; arXiv:0909.3354. Lemma and Theorem 2 of §2, Corollary 3.
