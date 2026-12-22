# Roadmap: fractional covers and join size bounds

**Summary.** A hypergraph here is a finite family of finite sets `F e` of vertices, repeats
allowed. A fractional edge cover gives each edge a weight `x e ≥ 0` such that the edges through
every vertex carry total weight at least `1`. A relation on the edge `e` is a finite set of tuples
on the vertices of `F e`, and the natural join of a family of relations is the set of tuples on
all vertices whose restriction to every edge lies in the relation of that edge. This roadmap
proves that fractional edge covers control both entropies of joint labels and sizes of joins, and
that the resulting bound on join sizes is attained up to a factor depending only on the number of
vertices. Throughout, every vertex lies in some edge, except in 1.2, which does not need it.

- *Fractional Shearer inequalities (Layer 1).* For finitely many random labels with finitely many
  values, a fractional edge cover `x` gives `H(X) ≤ ∑ e, x e · H(X_(F e))`. In the other
  direction, if `β ≥ 0` and the weights `β e` of the edges through each vertex sum to at most
  `1`, then `∑ e, β e · (H(X) − H(X_(complement of F e))) ≤ H(X)`.
- *Friedgut's inequality (Layer 2).* For a fractional edge cover `x` and nonnegative weights `w e`
  on tuples, the sum over the join of `∏ e, w e (t restricted to F e) ^ x e` is at most
  `∏ e, (∑ s ∈ R e, w e s) ^ x e`. With unit weights it gives the bound of Atserias, Grohe and
  Marx, `|join| ≤ ∏ e, |R e| ^ x e`. When every domain has at least two elements, the
  fractional edge covers are exactly the nonnegative exponent vectors for which this bound holds
  for all relations.
- *Tightness (Layer 3).* For sizes `N e ≥ 1` some fractional edge cover `x` minimizes
  `B = ∏ e, N e ^ x e`; every family of relations with values in the natural numbers and
  `|R e| ≤ N e` has a join of size at most `B`, and some such family, built from products of
  intervals, has a join of size at least
  `2^(−n) B`, where `n` is the number of vertices.
- *Join trees (Layer 4).* If the edges carry a join tree, every family of relations in which
  any two relations agree on the vertices they share is globally consistent: every tuple of every
  relation is the restriction of a tuple of the join.

Layer 1 rests on the entropy of joint labels in Tau Ceti, which is monotone and submodular in
the set of labels and satisfies Shearer's lemma for integer multiplicities; fractional covers are
those of Tau Ceti, and the minimizing cover of Layer 3 comes from Tau Ceti's linear-programming
duality. Layer 1 is independent of the others; Layer 3 uses Layer 2; Layer 4 uses only the
definition of the join.

## Conventions

- Edges are indexed by a finite type `E`, and `F : E → Finset V` gives the vertices of each
  edge; two indices may carry the same set, and an edge may be empty. Mathlib's `Hypergraph` has
  sets of vertices as edges and no repeated edges; weights here live on edge indices.
- The standing hypothesis `hcov : ∀ a, ∃ e, a ∈ F e` says that every vertex lies in some edge.
  With `E` finite it makes the vertex type finite.
- Tau Ceti's `TauCeti.IsFractionalCover F x` says `x ≥ 0` and that for every vertex lying in
  some edge the weights of the edges containing it sum to at least `1`. Under `hcov` this is the
  fractional edge cover polytope of Ngo (§3.1) and of Ngo, Ré and
  Rudra (§3.1).
- A vertex `a` has a domain `A a`. A relation on the edge `e` is `R e : Finset ((a : F e) → A a)`,
  and `naturalJoin F R` is the set of `t : (a : V) → A a` with `(F e).restrict t ∈ R e` for every
  `e`. Under `hcov` the map sending `t` to its restrictions is injective, so the join of finite
  relations is finite; its size is `Set.ncard`, and sums over it are `finsum`s over a finite set.
  Layer 3 takes every domain to be `ℕ`, because its instances need domains of every finite
  size.
- Real powers are `Real.rpow`: `0 ^ 0 = 1` and `0 ^ x = 0` for `x > 0`. Ngo's statement of
  Friedgut's inequality uses `0 ^ 0 = 0`; 2.1 is stated and proved with Mathlib's convention.
- Entropy is Tau Ceti's `TauCeti.labelEntropy μ Y`, the entropy in nats of a label `Y` with
  finitely many values. For a family `X` of labels indexed by `ι` and a finite set `S` of
  indices, `X_S` is the joint label `ω ↦ S.restrict (fun i ↦ X i ω)` of the members indexed by
  `S`. We write `H(X_S)` for its entropy and `H(X)` for the entropy of the whole family
  `ω ↦ (X i ω)_i`. Labels take values in finite types and have measurable fibres
  `X i ⁻¹' {a}`; the measure is a probability measure or zero, and under the zero measure every
  entropy is `0`.

## Layer 1: fractional Shearer inequalities for entropy

Throughout this layer `ι` is a finite type of indices, `X i : Ω → A i` are labels with
measurable fibres into finite types, `μ` is a probability measure on `Ω` or zero, and
`F : E → Finset ι` with `E` finite.

The route of both targets uses an enumeration `i₁, …, iₙ` of `ι`, the sets
`P k = {i₁, …, i_(k−1)}`, and the increments `Δ k = H(X_(P k ∪ {i_k})) − H(X_(P k))`, together
with four facts of Tau Ceti about joint labels, whose fibres are measurable because those of the
`X i` are (`TauCeti.MeasureTheory.measurableSet_preimage_restrict_singleton`):

- (E0) `H(X_∅) = 0` (`TauCeti.labelEntropy_restrict_empty`);
- (U) the joint label on all of `ι` has entropy `H(X)` (`TauCeti.labelEntropy_restrict_univ`);
- (M) monotonicity, `H(X_S) ≤ H(X_T)` for `S ⊆ T` (`TauCeti.labelEntropy_restrict_mono`);
- (S) submodularity, `H(X_(S ∪ T)) + H(X_(S ∩ T)) ≤ H(X_S) + H(X_T)` for all finite sets `S`,
  `T` of indices (`TauCeti.labelEntropy_restrict_union_add_inter_le`).

By (E0) and (U), telescoping gives `H(X) = ∑ k, Δ k`, and by (M) every `Δ k ≥ 0`.

### 1.1 The fractional Shearer inequality

`labelEntropy_le_sum_mul_labelEntropy_restrict`: if `TauCeti.IsFractionalCover F x` and every
index lies in some `F e`, then

`H(X) ≤ ∑ e, x e * H(X_(F e))`.

(Madiman and Tetali, Proposition II, upper bound, p. 6.) Prior work: HuggingMath/TheoremOS proves
this inequality for labels on a finite weighted space, and gokhanmergen/agentic-information-theory
for polymatroids (Prior formalization).

Route (proved here, following the proof of Madiman and Tetali's Corollary I, p. 4). For an edge
`F e`, telescoping along the indices of `F e` in the order of the enumeration and (E0) give
`H(X_(F e)) = ∑ over i_k ∈ F e of (H(X_(F e ∩ (P k ∪ {i_k}))) − H(X_(F e ∩ P k)))`. Submodularity
(S) for `S = F e ∩ (P k ∪ {i_k})` and `T = P k`, for which
`S ∪ T = P k ∪ {i_k}` and `S ∩ T = F e ∩ P k`, bounds each term below by `Δ k`. So
`∑ e, x e * H(X_(F e)) ≥ ∑ k, (∑ over e with i_k ∈ F e of x e) * Δ k ≥ ∑ k, Δ k = H(X)`, using
`x ≥ 0`, `Δ k ≥ 0`, and that each `i_k` lies in some `F e`, so that its weights sum to at least
`1`.

*Needs:* Tau Ceti `TauCeti.IsFractionalCover`, `TauCeti.labelEntropy_restrict_empty`,
`TauCeti.labelEntropy_restrict_univ`, `TauCeti.labelEntropy_restrict_mono`,
`TauCeti.labelEntropy_restrict_union_add_inter_le`,
`TauCeti.MeasureTheory.measurableSet_preimage_restrict_singleton`.

**Checks.**
- The covering hypothesis is needed: with two indices, `X₁` constant, `X₂` a fair bit, one set
  `F = {1}` and `x = 1`, `x` is a fractional cover but `H(X) = log 2 > 0 = x · H(X₁)`.
- Three binary labels uniform on the four words of even weight, with weight `1/2` on each of the
  three pairs: `H(X) = 2 log 2 < 3 log 2`, the right side. For three independent fair bits both
  sides are `3 log 2`.

### 1.2 The packing lower bound

`sum_mul_sub_labelEntropy_compl_le_labelEntropy`: if `β e ≥ 0` for every `e` and
`∑ over e with i ∈ F e of β e ≤ 1` for every index `i`, then

`∑ e, β e * (H(X) − H(X_(univ \ F e))) ≤ H(X)`.

The term `H(X) − H(X_(univ \ F e))` is the conditional entropy of `X_(F e)` given the other
labels. (Madiman and Tetali, Proposition II, lower bound, p. 6.)

Route (proved here, as in Madiman and Tetali's Corollary I). Write `G = univ \ F e`. Telescoping
along the indices of `F e`, with (U), gives
`H(X) − H(X_G) = ∑ over i_k ∈ F e of (H(X_(G ∪ (F e ∩ (P k ∪ {i_k})))) − H(X_(G ∪ (F e ∩ P k))))`.
Submodularity (S) for `S = P k ∪ {i_k}` and `T = G ∪ (F e ∩ P k)`, for which `S ∪ T` is the larger
set of the term and `S ∩ T = P k` (as `i_k ∉ G`), bounds each term above by `Δ k`. So the left
side is at most `∑ k, (∑ over e with i_k ∈ F e of β e) * Δ k ≤ ∑ k, Δ k = H(X)`, using `β ≥ 0`,
`Δ k ≥ 0` and the packing condition.

*Needs:* Tau Ceti `TauCeti.labelEntropy_restrict_empty`, `TauCeti.labelEntropy_restrict_univ`,
`TauCeti.labelEntropy_restrict_mono`, `TauCeti.labelEntropy_restrict_union_add_inter_le`,
`TauCeti.MeasureTheory.measurableSet_preimage_restrict_singleton`.

**Checks.**
- The packing condition is needed: one fair bit and two copies of the set `{1}` with `β = (1, 1)`
  give `2 log 2` on the left and `log 2` on the right.
- With the singletons and `β = 1` it reads `∑ i, (H(X) − H(X_(univ \ {i}))) ≤ H(X)`; for two
  equal fair bits the left side is `0`, for two independent fair bits both sides are `2 log 2`.

### Examples

With `x = 1/(n − 1)` on the sets `univ \ {i}`, 1.1 is Han's inequality
`(n − 1) H(X) ≤ ∑ i, H(X_(univ \ {i}))` (for `n ≥ 2`). With `β = 1` on the singletons, 1.2 is the
bound of the erasure entropy `∑ i, (H(X) − H(X_(univ \ {i})))` by `H(X)`.

### Dependencies

§§1.1–1.2 use Tau Ceti's `TauCeti.labelEntropy` and the facts (E0), (U), (M), (S) about joint
labels; §1.1 also uses Tau Ceti's `TauCeti.IsFractionalCover`.

## Layer 2: the weighted join bound

Throughout this layer `E` is finite, `F : E → Finset V`, every vertex lies in some edge, and
`R e : Finset ((a : F e) → A a)`.

### 2.1 Friedgut's inequality

`finsum_mem_naturalJoin_prod_rpow_le`: if `TauCeti.IsFractionalCover F x` and `w e s ≥ 0` for
all `e` and all tuples `s` on `F e`, then

`∑ᶠ t ∈ naturalJoin F R, ∏ e, w e ((F e).restrict t) ^ x e ≤ ∏ e, (∑ s ∈ R e, w e s) ^ x e`.

(Ngo, Theorem 4.1, p. 9, attributed there to Friedgut, proved by induction on the number of
vertices with Hölder's inequality.)

Route (proved here, adapting Ngo's proof to Mathlib's `0 ^ 0 = 1`).

1. Edges of weight `0` contribute the factor `1` to every term on both sides. The edges with
   `x e > 0` still cover every vertex, since the weights at a vertex sum to at least `1`, and the
   join of all relations is contained in the join of theirs. As the terms are nonnegative, it is
   enough to treat `x > 0`. For each vertex `a` let `D a` be the finite set of values at `a` of
   the tuples of the relations on edges containing `a`; every tuple of the join takes values in
   `D`. Put `u e s = w e s` for `s ∈ R e` and `u e s = 0` otherwise. Since `0 ^ x e = 0`, the left
   side is the sum over all tuples `t` with values in `D` of `∏ e, u e (t|F e) ^ x e`, and the
   right side is `∏ e, (∑ s, u e s) ^ x e` with `s` over the tuples on `F e` with values in `D`.
2. Claim, by induction on the number of vertices: for finite vertex set `W`, finite value sets
   `D a`, edges `F e ⊆ W` with weights `x e > 0` whose sums at every vertex are at least `1`, and
   `u e ≥ 0`, the sum over tuples on `W` of `∏ e, u e (t|F e) ^ x e` is at most
   `∏ e, (∑ s, u e s) ^ x e`. For `W` empty both sides are `∏ e, u e () ^ x e`.
3. Step: pick a vertex `v`, write tuples as `(t', b)` with `b ∈ D v`, and let `E_v` be the edges
   containing `v`, so that `σ = ∑ over e ∈ E_v of x e ≥ 1`. Working in `ℝ≥0∞`, for fixed `t'`
   Hölder's inequality
   with the exponents `x e / σ`, which sum to `1`, gives
   `∑ b, ∏ over e ∈ E_v of u e ^ (x e / σ) ≤ ∏ over e ∈ E_v of (∑ b, u e) ^ (x e / σ)`, and for
   `σ ≥ 1` and `c_b ≥ 0`, `∑ b, c_b ^ σ ≤ (∑ b, c_b) ^ σ` (two terms at a time); with
   `∏ e, u e ^ x e = (∏ e, u e ^ (x e / σ)) ^ σ` this gives
   `∑ b, ∏ over e ∈ E_v of u e (t', b) ^ x e ≤ ∏ over e ∈ E_v of (∑ b, u e (t', b)) ^ x e`.
4. On `W \ {v}` take the edges `F e \ {v}`, the same weights (the sums at every remaining vertex
   are unchanged), `u' e s' = ∑ b, u e (s', b)` for `e ∈ E_v` and `u' e = u e` otherwise. Step 3
   bounds the sum over `W` by the sum over `W \ {v}` for `u'`, the induction hypothesis bounds
   that by `∏ e, (∑ s', u' e s') ^ x e`, and `∑ s', u' e s' = ∑ s, u e s`.

*Needs:* Tau Ceti `TauCeti.IsFractionalCover`; Mathlib `ENNReal.lintegral_prod_norm_pow_le`
(Hölder's inequality for finitely many functions, applied to a counting measure on the finite
set `D v` through `MeasureTheory.lintegral_fintype`), `ENNReal.add_rpow_le_rpow_add`,
`ENNReal.rpow_mul`, `ENNReal.prod_rpow_of_nonneg`, `Finset.restrict`.

**Checks.**
- The covering hypothesis is needed: two vertices with `A a = Bool`, one edge `{1}`, the relation
  of both tuples on it and `x = 1`, `w = 1`: the join has `4` tuples, the right side is `2`.
- Triangle `{A, B}`, `{B, C}`, `{A, C}` with `x = 1/2` on every edge and `w = 1`: the three
  relations of all four pairs of bits have a join of `8 = 4^(3/2)` tuples, so the bound is
  attained; over binary domains no family of relations exceeds `8` tuples.
- Edges of weight `0`: one vertex, two copies of the edge `{1}` with weights `1` and `0`, both
  relations `{0}`, `w = 1` on the first and `w = 0` on the second. Both sides equal `1`; with the
  convention `0 ^ 0 = 0` both would equal `0`.

### 2.2 The bound of Atserias, Grohe and Marx

`ncard_naturalJoin_le_prod_rpow`: if `TauCeti.IsFractionalCover F x`, then for all finite
relations `R e`

`|naturalJoin F R| ≤ ∏ e, |R e| ^ x e`.

(Ngo, Corollary 4.2, p. 10, attributed there to Atserias, Grohe and Marx; Ngo, Ré and Rudra,
inequality (6), §3.1.) Prior work: zariuq/MeTTapedia proves this bound with one finite domain for
all vertices (Prior formalization).

Route (proved here). Apply 2.1 with `w = 1`. Every factor `1 ^ x e` is `1`, so the left side is
the `finsum` of `1` over the join, which is its `Set.ncard` (Mathlib `finsum_one`, cast to `ℝ`),
and `∑ s ∈ R e, 1 = |R e|`.

*Needs:* §2.1; Mathlib `finsum_one`, `Real.one_rpow`.

**Checks.**
- If some `R e` is empty the join is empty; the right side is `0` when `x e > 0` and stays
  nonnegative when `x e = 0`, where `0 ^ 0 = 1`.
- One vertex, the edge `{1}` twice with weights `1/2` and `1/2`, and relations of sizes `2` and
  `3` whose intersection has `2` elements: the join has `2` tuples and the right side is
  `√6 ≈ 2.449`.

### 2.3 The fractional edge covers are the exponents of the join bound

`forall_ncard_naturalJoin_le_iff_isFractionalCover`: if every domain `A a` has at least two
elements (`Nontrivial`) and `x ≥ 0`, the inequality `|naturalJoin F R| ≤ ∏ e, |R e| ^ x e` holds
for every family of relations exactly when `TauCeti.IsFractionalCover F x`.

(Ngo, Ré and Rudra, §3.1, state the bound (6) for every fractional edge cover; the converse is
proved here.)

Route (proved here). If `x` is a fractional cover, this is 2.2. Otherwise, as `x ≥ 0`, some vertex
`a` lying in an edge has `σ = ∑ over e with a ∈ F e of x e < 1`. Fix a total tuple `c` and a
value `u ≠ c a` in `A a`, and let `c'` be `c` with the value at `a` replaced by `u`. Let `R e`
consist of the restrictions of `c` and `c'` to `F e`: `|R e| = 2` if `a ∈ F e` and `|R e| = 1`
otherwise. Since every vertex lies in an edge, the join is `{c, c'}`, while the right side is
`2 ^ σ < 2`.

*Needs:* §2.2.

**Checks.**
- For the triangle with `x = (1/2, 1/2, 0)` the vertex shared by the first and third edges has
  weight `1/2`, and the construction gives a join of `2` tuples against `2^(1/2)`.
- The hypothesis `x ≥ 0` is needed: take an empty edge with weight `−1` and the edge `{1}` with
  weight `1` on one vertex. The relation on the empty edge has `0` or `1` tuples, `0 ^ (−1) = 0`
  and `1 ^ (−1) = 1`, so the bound holds for all relations, but `x` is not a fractional cover.
- Domains with two elements are needed: with one vertex, the edge `{1}`, `x = 0` and a
  one-element domain, every join has at most one tuple and the right side is `1`, but `x` is not
  a fractional cover.

### Examples

The bound with `x = 1/(n − 1)` on the `n` sets `univ \ {i}` (for `n ≥ 2`) is the discrete
Loomis–Whitney inequality `|join| ^ (n − 1) ≤ ∏ i, |R i|`; for `n = 3` it is the triangle bound.
For the clique on four vertices `x = 1/3` on the six pairs gives `|join| ≤ N ^ 2` when every
`|R e| ≤ N`.

### Dependencies

Tau Ceti `TauCeti.IsFractionalCover`; Mathlib Hölder inequalities; §2.2 uses §2.1 and §2.3 uses
§2.2.

## Layer 3: tightness of the join bound

Throughout this layer `V` and `E` are finite, every vertex lies in some edge, and the relations
take values in `ℕ`.

### 3.1 Product instances

`exists_ncard_naturalJoin_ge`: if `y a ≥ 0` for every vertex and
`exp (∑ a ∈ F e, y a) ≤ N e` for every edge, there are relations with `|R e| ≤ N e` for every
`e` and

`exp (∑ a, y a) ≤ 2 ^ |V| * |naturalJoin F R|`.

(Koutris, Lecture 6, §6.3, with domains of size `2^(w_i)`; the rounding is added here.)

Route (proved here). Let `d a = ⌊exp (y a)⌋₊`. As `exp (y a) ≥ 1`, `d a ≥ 1`, and
`d a ≥ exp (y a) / 2` (if `exp (y a) < 2` then `d a = 1`, otherwise `d a > exp (y a) − 1`). Let
`R e` be the tuples `s` on `F e` with `s a < d a` for all `a` (a `Fintype.piFinset` of ranges).
Then `|R e| = ∏ a ∈ F e, d a ≤ exp (∑ a ∈ F e, y a) ≤ N e`. Since every vertex lies in an edge,
the join is the set of tuples with `t a < d a` for every `a`, of size
`∏ a, d a ≥ ∏ a, exp (y a) / 2 = 2^(−|V|) exp (∑ a, y a)`.

*Needs:* Mathlib `Nat.lt_floor_add_one`, `Real.exp_sum`, `Fintype.card_piFinset`.

**Checks.**
- The hypothesis `y ≥ 0` is needed: on the path with edges `{1, 2}`, `{2, 3}`, `N = (1, 1)` and
  `y = (3, −3, 3)`, every relation has at most one tuple, so every join has at most one tuple,
  while `exp 3 > 8`.
- The covering hypothesis is needed: a vertex in no edge makes the join infinite, of `ncard` `0`.

### 3.2 The worst-case join size

`exists_isFractionalCover_isLeast_join_bound`: if `N e ≥ 1` for every edge, there is a fractional
cover `x` such that

- `∏ e, N e ^ x e ≤ ∏ e, N e ^ x' e` for every fractional cover `x'`;
- every family of relations with `|R e| ≤ N e` for every `e` has
  `|naturalJoin F R| ≤ ∏ e, N e ^ x e`;
- some family of relations with `|R e| ≤ N e` for every `e` has
  `∏ e, N e ^ x e ≤ 2 ^ |V| * |naturalJoin F R|`.

(The bound is Atserias, Grohe and Marx's, with the linear program of Ngo, Ré and Rudra, §3.3, and
of Koutris, Lecture 6, §6.3, whose dual gives the instance.)

Route (proved here). Let `c e = log (N e) ≥ 0`. Apply linear-programming duality
(`Matrix.linearProgramming_duality`, in Tau Ceti) to the program in standard form with variables
indexed by `E ⊕ V`: the matrix with rows indexed by `V` has entry `1` at `(a, e)` when
`a ∈ F e`, entry `−1` at `(a, a)` on the slack columns and `0` elsewhere, the right side is `1`,
and the cost is `c` on `E` and `0` on `V`. It is feasible (`1` on every edge, slack
`deg a − 1 ≥ 0` at every vertex) and bounded below by `0`. It gives `x ≥ 0` and `y` with
`∑ over e with a ∈ F e of x e ≥ 1` for every `a`, `y ≥ 0`, `∑ a ∈ F e, y a ≤ c e` for every `e`,
and `∑ e, c e * x e = ∑ a, y a`. So `x` is a fractional cover. For a fractional cover `x'`,
weak duality (`TauCeti.IsFractionalCover.sum_le_sum_mul`, with the prices `y ≥ 0` and the
budgets `c`, on the union of the edges, which is all of `V`) gives
`∑ a, y a ≤ ∑ e, c e * x' e`, so `∑ e, c e * x e ≤ ∑ e, c e * x' e`; exponentiating with
`N e ^ x e = exp (c e * x e)` gives the first item. The second is 2.2 followed by
`|R e| ^ x e ≤ N e ^ x e`. The third is 3.1 for `y`, since
`exp (∑ a ∈ F e, y a) ≤ exp (c e) = N e` and `exp (∑ a, y a) = ∏ e, N e ^ x e`.

*Needs:* §2.2, §3.1; Tau Ceti `Matrix.linearProgramming_duality`,
`TauCeti.IsFractionalCover.sum_le_sum_mul`; Mathlib `Real.rpow_def_of_pos`, `Real.exp_sum`,
`Real.rpow_le_rpow`.

**Checks.**
- Triangle with `N e = N ≥ 2`: the minimizing cover is `1/2` on every edge, the bound is
  `N^(3/2)`, and for `N = 4` the product of two-element domains has `8 = 4^(3/2)` tuples.
- If `N e = 1` for every edge, every fractional cover minimizes, the bound is `1`, and the
  instance of 3.1 has a single tuple.

### Examples

For equal sizes `N ≥ 2` the bound is `N ^ ρ*`, with `ρ*` the least total weight of a fractional
edge cover: `3/2` for the triangle, `2` for the clique on four vertices, `4/3` for the four sets
`univ \ {i}` on four vertices, `5/2` for the cycle of length five and `2` for the path with two
edges.

### Dependencies

§3.2 uses §§2.2 and 3.1; Tau Ceti `TauCeti.IsFractionalCover`, its weak duality and
`Matrix.linearProgramming_duality`.

## Layer 4: join trees and consistency

### 4.1 Pairwise consistency implies global consistency on a join tree

Define `IsJoinTree F T` for a simple graph `T` on `E`: `T` is a tree, and for every vertex `a`
the subgraph of `T` induced on the edges containing `a` is preconnected.

`exists_mem_naturalJoin_restrict_eq_of_isJoinTree`: let `E` be finite, every vertex lie in some
edge, and `IsJoinTree F T`. If for all edges `e`, `f` every tuple of `R e` agrees on `F e ∩ F f`
with some tuple of `R f`, then every tuple `s ∈ R e` is `(F e).restrict t` for some `t` in the
join.

(Abiteboul, Hull and Vianu, Theorem 6.4.5, p. 132, (3) implies (1), for schemas without repeated
edges and with join trees in the path form, which is equivalent to the connectivity form here;
the proof there sketches (4) ⇒ (2) ⇒ (1) through ear removal and full reducers and leaves the
equivalence of (3) and (4) as Exercise 6.30.) Prior work: facebookresearch/atlas-lean proves this
implication for relations with values in the natural numbers and distinct nonempty edges (Prior
formalization).

Route (proved here), by induction on the number of edges, for the join taken on the union `U` of
the edges (under the covering hypothesis `U` is all of `V`). For one edge the join is `R e`.
Otherwise `T` has a leaf `ℓ` (`SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`) with
neighbour `p`, and `T` without `ℓ` is a tree
(`SimpleGraph.Connected.induce_compl_singleton_of_degree_eq_one`). It is a join tree for the
other edges: the edges containing a vertex induce a subtree of `T`, in which `ℓ` has degree at
most `1`, and removing such a vertex keeps it preconnected. Moreover every vertex of `F ℓ` lying
in another edge `F e` lies in `F p`, since a walk from `ℓ` to `e` inside the edges containing that
vertex leaves `ℓ` through `p`. Pairwise consistency passes to the other edges, so by induction
their family is globally consistent on their union `U'`.
- A tuple of `R e` with `e ≠ ℓ` extends to `t'` in the join on `U'`; pairwise consistency for
  `p` and `ℓ` gives a tuple of `R ℓ` agreeing with `t'` on `F ℓ ∩ F p ⊇ F ℓ ∩ U'`, and the two
  together form a tuple of the join on `U`.
- A tuple `s ∈ R ℓ` agrees on `F ℓ ∩ F p` with a tuple of `R p`, which extends to `t'` in the join
  on `U'`; `t'` agrees with `s` on `F ℓ ∩ U' ⊆ F p`, and `t'` together with `s` is the required
  tuple.

*Needs:* Mathlib `SimpleGraph.IsTree`, `SimpleGraph.induce`, `SimpleGraph.Preconnected`,
`SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`,
`SimpleGraph.Connected.induce_compl_singleton_of_degree_eq_one`.

**Checks.**
- The join tree is needed: on the triangle `{A, B}`, `{B, C}`, `{A, C}` with binary domains, the
  relations "equal", "equal", "different" are pairwise consistent and have an empty join; the
  triangle has no join tree.
- The covering hypothesis is needed: one edge `{1}` with the relation `{0}` and a second vertex
  with empty domain give an empty join.

### Examples

The schema `{A, B, C}`, `{B, C, D, E}`, `{B, C, D, G}`, `{C, D, E, F}` of Abiteboul, Hull and
Vianu (Example 6.4.3) has the join tree with the second edge joined to the three others. The path
`{1, 2}`, `{2, 3}`, `{3, 4}` has the chain of its edges as a join tree.

### Dependencies

The definition of the join (2.1); Mathlib simple graphs and trees.

## Scope and ownership

This roadmap owns the eight theorems above and the definitions `naturalJoin` and `IsJoinTree`.
Outside Lean developments prove 1.1, 2.2 and 4.1 in other settings (Prior formalization below);
the packing bound 1.2, Friedgut's weighted inequality 2.1, the characterization 2.3 and the
tightness theorems 3.1–3.2 are new here.

Already in the library and used here:

- Fractional covers, `TauCeti.IsFractionalCover` (the notion of ApproximationGuarantees §1.1),
  and weak duality for them against nonnegative prices,
  `TauCeti.IsFractionalCover.sum_le_sum_mul`, used in 3.2.
- The entropy `TauCeti.labelEntropy` of joint labels, with its monotonicity and submodularity in
  the set of labels (the content of EntropyAndSourceCoding §1.1), used in Layer 1. Shearer's
  lemma for integer multiplicities (EntropyAndSourceCoding §1.2) is in the library in entropy
  form, `TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict`, and in counting form,
  `Finset.card_pow_le_prod_card_image_restrict`. The entropy form is the case of 1.1 with every
  weight `1/k`; the counting form follows from 2.2 with these weights applied to the restrictions
  of the set of tuples, whose join contains it.
- Linear-programming duality, `Matrix.linearProgramming_duality` (the statement of
  ConvexAnalysisAndDuality §5.3), used in 3.2.

Related roadmaps:

- EntropyCountingInGraphs has the bounds of Brégman, Kahn and Lovász, Galvin and Tetali and Kahn
  and Zhao; it states neither a fractional Shearer inequality nor a join bound.

Not treated here: the converse of 4.1 and the other characterizations of
acyclic hypergraphs (ear removal, semijoin reducers), the strong forms of Madiman and Tetali with
conditioning on earlier indices, bounds under functional dependencies or degree constraints, join
algorithms, and continuous inequalities (Loomis–Whitney, Bollobás–Thomason, Finner). Mathlib's
`MeasureTheory.lintegral_prod_lintegral_pow_le` is a Loomis–Whitney-type inequality for a
nonnegative function on a finite product of σ-finite measure spaces.

**Prior formalization.** Four public Lean developments below prove targets of this roadmap,
without `sorry` and in other settings: TheoremOS and agentic-information-theory the fractional
inequality 1.1, MeTTapedia the join bound 2.2, and atlas-lean the consistency theorem 4.1.
Integer forms of 1.1 and 2.2, Han's inequality and discrete Loomis–Whitney inequalities are also
there. None of them proves Friedgut's weighted inequality 2.1, the packing bound 1.2, the
characterization 2.3 or a tightness statement, and nothing is taken from any of them.

- HuggingMath/TheoremOS (licence notice "All rights reserved", no open licence; cited only).
  `data/proofs/openai_triangle_face/Submission/Library/TheoremOS/InformationTheory/Shearer.lean`
  proves 1.1 (`jointEntropy_fractional_shearer`) for labels `X i : Ω → β i` on a finite space with
  weights `p` forming a distribution, for the labels in any finite set `U` of indices covered by
  the weights; the same file is repeated in other submission folders of the repository.
- gokhanmergen/agentic-information-theory (Apache-2.0 and CC BY 4.0).
  `lean/InfoTheory/Bridge/ContinuityAndShearer.lean` proves the weighted Shearer inequality for
  any polymatroid on `Fin n` and weights covering every index with total at least `k`
  (`polymatroid_shearer_weighted`), and `lean/InfoTheory/Known/EntropyRegion.lean` proves that
  the entropy vector of a distribution on `Fin n → Fin k` is a polymatroid
  (`entropic_isPolymatroid`); together they give 1.1 for labels with a common finite value type.
- zariuq/MeTTapedia (MIT). `lean/mettapedia/Mettapedia/Languages/ProcessCalculi/
  ConstraintMultisetRewriting/SpecSpecimens/WCOJOptimality.lean` proves 2.2 (`agm_bound`, with
  `agm_bound_subset` for the join on a subset of the vertices), for relations given as predicates
  on assignments `V → Dom` that depend only on the vertices of their edge, with one finite domain
  `Dom` for all vertices and the size of each relation counted on its edge. Its Hölder step
  (`sum_prod_rpow_le`, weights with sum at least `1`) is the inequality of step 3 of the route of
  2.1, over the reals; 2.1 itself is not stated there.

- cslib-community/cslib-frontier (Apache-2.0, S. Schlesinger; read at commit 2fa0fb67).
  `CslibFrontier/Probability/Shearer.lean` proves, for the entropy of a `PMF` on a product,
  Shearer's lemma with integer multiplicities (`mul_entropy_le_sum_entropy_map_restrict`), its
  counting form (`card_pow_le_prod_card_image_restrict`) and Han's inequality
  (`sub_one_mul_entropy_le_sum_entropy_map_restrict_erase`); `CslibFrontier/Probability/
  LoomisWhitney.lean` proves the discrete Loomis–Whitney inequality in every dimension
  (`card_pow_le_prod_card_image_restrict_erase`).
- facebookresearch/atlas-lean (Apache-2.0 with a notice restricting use for machine learning;
  read at commit f99a5a5dc). `MathlibExt/InformationTheory/Shearer.lean` proves integer Shearer
  for a law on `Fin n → α` (`shearer_entropy_inequality`); `MathlibExt/Combinatorics/
  LoomisWhitney.lean` proves the three-dimensional discrete Loomis–Whitney inequality
  (`card_sq_le_card_mul_card_mul_card`); `v1/Atlas/ProbabilisticMethodsInCombinatorics/code/
  Chapter10/ShearerCombinatorial.lean` proves the counting form of Shearer's lemma for sets of
  binary words (`shearer_set_family_inequality`) and the discrete Loomis–Whitney inequality for
  `S ⊆ A^n` (`loomis_whitney_inequality`). `CSLibExt/Databases/AcyclicSchema.lean` defines the full
  join, pairwise and global consistency, join trees and ear removal over the natural numbers, and
  proves that a full semijoin reducer gives global consistency of pairwise consistent instances
  (`globallyConsistent_of_hasFullReducer`) and that some run of ear removals reaches a family
  without ears (`exists_terminal_earRemoval`).
  A later version adds `CSLibExt/ComputerScience/AcyclicDatabaseSchemas.lean`, which proves the
  equivalence of these conditions for distinct nonempty schemes
  (`acyclicSchema_characterizations`); its implication from a join tree to global consistency of
  pairwise consistent instances is 4.1, with values in the natural numbers, a finite type of
  attributes and join trees in the path form.
  `CSLibExt/Databases/ConjunctiveQueries.lean` proves the Chandra–Merlin containment theorem
  (`contained_iff_hom`), outside this roadmap.
- math-proof/lemma (read at commit eb705e14d) contains files derived from the Shearer and
  Loomis–Whitney files of the `v1` part of atlas-lean.
- tejasvi/u1-wilson-area-law-lean (read at commit 9f8ec8a), `U1/Geometry/LoomisWhitney.lean`,
  proves the three-dimensional discrete Loomis–Whitney inequality (`loomisWhitney`).
- LeanPool/lean-pool (Apache-2.0, W. Blair; read at commit c948577d),
  `LeanPool/InflationTermination/TriangleInflation/Finner.lean`, proves
  `P(000)^2 ≤ P_A(0) P_B(0) P_C(0)` for laws compatible with the triangle network
  (`finner_of_compatible`), an instance of Finner's inequality in another setting.

The definitions here are indexed families with a domain per vertex and join trees given by
induced connectivity; they are not taken from these developments, whose files are cited for
comparison.

## Exact supplier contracts

### From Mathlib

- `Finset.restrict (s : Finset ι) (f : (i : ι) → π i) : (i : s) → π i`.
- `finsum_one : ∑ᶠ i ∈ s, 1 = s.ncard` (in `ℕ`); `Real.one_rpow : 1 ^ x = 1`.
- `ENNReal.lintegral_prod_norm_pow_le (s : Finset ι)`: for a.e.-measurable `f i` and `p i ≥ 0`
  with `∑ i ∈ s, p i = 1`, `∫⁻ a, ∏ i ∈ s, f i a ^ p i ∂μ ≤ ∏ i ∈ s, (∫⁻ a, f i a ∂μ) ^ p i`.
- `MeasureTheory.lintegral_fintype`: on a finite type with measurable singletons,
  `∫⁻ x, f x ∂μ = ∑ x, f x * μ {x}`.
- `ENNReal.add_rpow_le_rpow_add`: `1 ≤ p → a ^ p + b ^ p ≤ (a + b) ^ p`;
  `ENNReal.rpow_mul : x ^ (y * z) = (x ^ y) ^ z`;
  `ENNReal.prod_rpow_of_nonneg : 0 ≤ r → ∏ i ∈ s, f i ^ r = (∏ i ∈ s, f i) ^ r`.
- `Real.rpow_def_of_pos : 0 < x → x ^ y = exp (log x * y)`;
  `Real.rpow_le_rpow : 0 ≤ x → x ≤ y → 0 ≤ z → x ^ z ≤ y ^ z`.
- `Real.exp_sum`, `Nat.lt_floor_add_one`, `Fintype.card_piFinset`.
- `SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`: a finite nontrivial tree has a
  vertex of degree `1`; `SimpleGraph.Connected.induce_compl_singleton_of_degree_eq_one`: removing
  a vertex of degree `1` from a connected graph leaves it connected.

### From Tau Ceti

- `TauCeti.IsFractionalCover (S : ι → Finset α) (x : ι → ℝ) : Prop`, for `[Fintype ι]` and
  `[DecidableEq α]` (`TauCeti/Combinatorics/SetFamily/FractionalCover.lean`): `x i ≥ 0` for every
  `i`, and `1 ≤ ∑ i with e ∈ S i, x i` for every `e` in some `S j`.
- `TauCeti.IsFractionalCover.sum_le_sum_mul` (same file): for a fractional cover `x`, prices
  `y e ≥ 0` on the union of the sets and budgets with `∑ e ∈ S i, y e ≤ c i` for every `i`, the
  total price over the union is at most `∑ i, c i * x i`.
- `TauCeti.labelEntropy μ Y = ∑ a, negMulLog (μ.real (Y ⁻¹' {a}))` for a label into a finite
  type (`TauCeti/InformationTheory/LabelEntropy.lean`).
- In the same file, for a family `X` of labels into finite types and finite sets `S`, `T` of
  indices: `TauCeti.labelEntropy_restrict_empty` (the joint label on `∅` has entropy `0` under a
  probability or zero measure); `TauCeti.labelEntropy_restrict_univ` (on all of a finite index
  type it has the entropy of the whole family); `TauCeti.labelEntropy_restrict_mono` (for a
  finite measure and `S ⊆ T`, `H(X_S) ≤ H(X_T)` when the joint label on `T \ S` has measurable
  fibres); `TauCeti.labelEntropy_restrict_union_add_inter_le` (for a finite measure,
  `H(X_(S ∪ T)) + H(X_(S ∩ T)) ≤ H(X_S) + H(X_T)` when the joint labels on `S \ T` and `T \ S`
  have measurable fibres).
- `TauCeti.MeasureTheory.measurableSet_preimage_restrict_singleton`
  (`TauCeti/MeasureTheory/MeasurableSpace/Restrict.lean`): the joint label on a finite set of
  indices has measurable fibres when every `X i` does.
- `Matrix.linearProgramming_duality (A : Matrix I J ℝ) (b : I → ℝ) (c : J → ℝ)`, for finite `I`,
  `J` (`TauCeti/Geometry/Convex/LinearProgramming/Duality.lean`): if `A x = b`, `x ≥ 0` is
  feasible and `c ⬝ᵥ x` is bounded below on it, there are a primal solution `x` and a dual
  solution `y` with `Aᵀ y ≤ c` and `c ⬝ᵥ x = b ⬝ᵥ y`, optimal on their feasible sets, and
  complementary slackness characterizes equal values.

## References

- S. Abiteboul, R. Hull and V. Vianu, *Foundations of Databases*, Addison-Wesley, 1995, Chapter 6,
  §6.4 (Example 6.4.3, Theorem 6.4.5); open copy at
  http://webdam.inria.fr/Alice/pdfs/Chapter-6.pdf.
- P. Koutris, *Lecture 6: Size bounds for joins*, CS 784 lecture notes, University of
  Wisconsin–Madison, https://pages.cs.wisc.edu/~paris/lecture-notes/lecture6.pdf.
- M. Madiman and P. Tetali, *Information inequalities for joint distributions, with
  interpretations and applications*, arXiv:0901.0044v2.
- H. Q. Ngo, *Worst-case optimal join algorithms: techniques, results, and open problems*,
  arXiv:1803.09930v2.
- H. Q. Ngo, C. Ré and A. Rudra, *Skew strikes back: new developments in the theory of join
  algorithms*, arXiv:1310.3314v2.
