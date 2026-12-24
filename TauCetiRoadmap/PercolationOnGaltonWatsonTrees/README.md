# Roadmap: percolation on Bienaymé–Galton–Watson trees

**Summary.** This roadmap studies Bernoulli bond percolation on the random tree `T` of a
Bienaymé–Galton–Watson (BGW) process with an arbitrary offspring law `ν` on the natural numbers:
every individual has an independent number of children of law `ν`, and then every edge of the
tree is kept with probability `p ∈ [0, 1]`, independently. Write `m ∈ [0, ∞]` for the mean of `ν`,
`q` for its extinction probability, `θ_T(p)` for the probability that the open cluster of the root
of the fixed tree `T` is infinite, `p_c(T)` for the critical parameter of `T` and `br T` for its
branching number. No moment beyond the mean is assumed, and `m = ∞` is allowed. The headline
theorems:

- **The cluster is again a BGW tree.** Under the joint law of the tree and the edges, the open
  cluster of the root, with the children of each vertex renumbered in order, is a BGW tree whose
  offspring law is the binomial thinning of `ν`, of mean `p m`. Averaging over the tree,
  `E θ_T(p)` is the survival probability of that thinned process.
- **Lyons's theorem for BGW trees.** Almost surely on the event that `T` is infinite, `θ_T(p) > 0`
  for every `p` with `p m > 1` at once, and `p_c(T) = 1/m`; if `ν` is not the point mass at `1`,
  then almost surely `θ_T(p) = 0` for every `p` with `p m ≤ 1`, so that there is no percolation at
  `p_c(T)`. Consequently `br T = m` almost surely on survival.
- **Growth.** Almost surely `limsup |T_n|^(1/n) ≤ m`, and on survival `|T_n|^(1/n) → m`, where `T_n`
  is generation `n`; no `L log L` condition is needed.
- **Surviving trees.** When `q < 1`, the vertices with an infinite line of descent form, given
  survival, a BGW tree whose generating function is `(f(q + (1 − q)s) − q)/(1 − q)`, `f` the
  generating function of `ν`; and, for every `ν` and `d ∈ ℕ`, the probability that `T` contains a
  `d`-ary subtree at the root is
  `1 − s_d`, `s_d` the least fixed point in `[0, 1]` of `s ↦ P(Bin(L, 1 − s) < d)`, `L ~ ν`.

The random tree, its branching property and the identification of its generation sizes with the
BGW process are those of BienaymeGaltonWatsonTrees; the percolation probability, critical parameter,
branching number and growth rate of a fixed tree, with Lyons's theorem `p_c(T) = 1/br T`, are
those of BranchingNumberAndTreePercolation; the extinction criterion and the fixed points of
generating functions are in the pinned Tau Ceti library. Layer 1 treats the thinned law; Layer 2
puts the random tree and the edges on one space and identifies the cluster; Layer 3 proves the
zero–one law for inherited properties and the critical point; Layer 4 proves the growth rate;
Layer 5 treats the reduced tree of surviving lines and `d`-ary subtrees.

## How to read the build

`LP` is the book of Lyons and Peres listed under References, with the page numbers of the
authors' version cited there. Every numbered section is one theorem of `Suggested.lean` with the
same section number in its docstring. Three results, §§1.1, 1.2 and 2.1, are proved in
`Suggested.lean`, to be moved to the library with the definitions, and are not among its thirteen
`sorry` targets, which are §§2.2, 2.3, 3.1–3.6, 4.1, 4.2 and 5.1–5.3. Each section ends its
statement with a *Needs:* line naming exactly what its statement and route use.

## Conventions

- **Trees.** Trees are the pinned locally finite plane trees of Tau Ceti in the Ulam–Harris
  coding: vertices are words of positive integers, the root is `[]`, the children of `x` are
  `x ++ [j]` for `1 ≤ j ≤ d(x)`. `|T_n|` is the number of vertices of length `n` and `T_j` is the
  subtree at the child `[j]` of the root. They are the locally finite trees of
  BienaymeGaltonWatsonTrees §1.3: that roadmap declares a copy of the type with the same definition.
- **Offspring laws.** `ν` is a probability measure on `ℕ`, `f(s) = ∑ ν{k} sᵏ` its generating
  function on `[−1, 1]`, `m = ∑ k ν{k} ∈ [0, ∞]` its mean, `q ∈ [0, 1]` its extinction probability
  (the least fixed point of `f` in `[0, 1]`). These are the pinned Tau Ceti offspring mean,
  generating function and extinction probability, whose definitions are those of PopulationDynamics
  word for word, so the statements of BienaymeGaltonWatsonTrees §3.3 are statements about them.
  `δ_k` is the point mass at `k`. The BGW law of `ν`, written `BGW_ν`, is the image of independent
  offspring numbers of law `ν` at all words under pruning to the vertices actually reached
  (BienaymeGaltonWatsonTrees §3.1). "Almost surely" without qualification refers to `BGW_ν`; "almost
  surely on survival" means almost surely on the event that `T` is infinite, so it says nothing when
  `q = 1`.
- **Thinning.** For `p ∈ [0, 1]`, `thin_p ν` is the law of `Bin(L, p)` with `L ~ ν`, that is
  `thin_p ν{k} = ∑_j ν{j} C(j, k) pᵏ (1 − p)^(j − k)`.
- **Percolation on a fixed tree** is that of BranchingNumberAndTreePercolation §3.1: a non-root
  vertex stands for the edge to its parent, the configuration is the Bernoulli(`p`) random set of
  open non-root vertices, the open cluster of the root is the set of vertices all of whose non-root
  prefixes are open, `θ_T(p)` is the probability that it is infinite, and
  `p_c(T) = sup {p ∈ [0, 1] : θ_T(p) = 0}`. On a finite tree `θ_T ≡ 0` and `p_c(T) = 1`.
  `br T ∈ [0, ∞]` and `gr T = liminf |T_n|^(1/n) ∈ [0, ∞]` are the branching number and the lower
  growth rate of that roadmap's §§2.1–2.2; `br T = 0` for a finite tree.
- **Percolation on the random tree.** One Bernoulli(`p`) random set of non-root words, the *bond
  field*, independent of the tree, serves every tree at once; the joint law is the product of
  `BGW_ν` and the bond field. A word that is not a vertex of `T` is never read.
- **Relabelling.** For a tree `T` and a predicate on words, the *kept subtree* is the tree whose
  root is the root of `T` and whose vertices are the vertices of `T` all of whose non-root prefixes
  satisfy the predicate, with the kept children of each vertex renumbered `1, 2, …` in increasing
  order. The *cluster tree* is the kept subtree for "the word is open"; the *reduced tree* is the
  kept subtree for "the word has infinitely many descendants in `T`" (its root is kept even when `T`
  is finite, and then it is the one-vertex tree).
- **Arithmetic.** `p m`, `m⁻¹` and comparisons with them are computed in `[0, ∞]`, with `0 · ∞ = 0`
  and `∞⁻¹ = 0`; `|T_n|^(1/n)` is computed in `[0, ∞]`, with the exponent `0` at `n = 0`.
- **Conditioning** is Mathlib's conditional measure, the zero measure on a null event. In the
  routes of 2.2, 5.1 and 5.2, "given" a discrete value (the root degree of `T` or of the reduced
  tree, or the set of children with an infinite line of descent) conditions only on values of
  positive probability, as the branching property of BienaymeGaltonWatsonTrees §3.2 does; values
  of probability `0` contribute `0` to the sums over them.
- Identities between random objects in Checks and routes hold almost surely.

## Layer 1: the thinned offspring law

### 1.1 The mean of the thinned law

Define `thinLaw p ν` as in the Conventions and prove `offspringMean_thinLaw`: the mean of
`thin_p ν` is `p m`, in `[0, ∞]`, for every offspring law (LP, proof of Proposition 5.9, p. 141).
Proved in `Suggested.lean`.

- `thin_p ν` is a probability measure (proved in `Suggested.lean`).
- `thin_1 ν = ν` and `thin_0 ν = δ_0`.

*Needs:* Mathlib `ProbabilityTheory.binomial`, `MeasureTheory.Measure.bind`,
`MeasureTheory.Measure.lintegral_bind`, `ProbabilityTheory.integral_of_hasLaw_binomial`; Tau Ceti
`MeasureTheory.Measure.offspringMean`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`, `p = 9/10`: `thin_p ν = (7/25, 63/200, 81/200)` on `0, 1, 2`, with
  mean `9/8 = (9/10)(5/4)`.
- `ν` with `ν{k} = 6/(π² k²)` for `k ≥ 1` has `m = ∞`; `thin_p ν` has mean `∞` for `p > 0` and `0`
  for `p = 0`.

Route (proved). Integrate the binomial mean `p j` against `ν`.

### 1.2 The generating function of the thinned law

Prove `pgf_thinLaw`: for `|s| ≤ 1`, the generating function of `thin_p ν` at `s` is
`f(1 − p + p s)` (LP, Remark after Proposition 5.28, p. 158, for the colouring interpretation).
Proved in `Suggested.lean`.

*Needs:* §1.1; Mathlib `MeasureTheory.Measure.integral_compProd`,
`MeasureTheory.Measure.snd_compProd`; Tau Ceti `TauCeti.Probability.pgf`,
`TauCeti.Probability.pgf_binomial`.

**Checks.**

- The law of 1.1 at `p = 9/10`: `7/25 + 63s/200 + 81s²/200 = f(1/10 + 9s/10)` with
  `f(s) = ¼ + s/4 + s²/2`, identically in `s`.
- `p = 0` gives the constant `f(1) = 1`, the generating function of `δ_0`.

Route (proved). Write `thin_p ν` as the second marginal of `ν` composed with the binomial kernel
and integrate `(1 − p + p s)^j`, the generating function of `Bin(j, p)`, against `ν`.

### Dependencies

§1.1 uses the pinned libraries only; §1.2 uses §1.1.

## Layer 2: percolation on the random tree

### 2.1 One bond field for every tree

Define `bondField p`, the Bernoulli(`p`) random set of non-root words, and prove
`percolationProb_eq_bondField`: for every tree `T`, the probability under the bond field that the
open cluster of the root of `T` is infinite is `θ_T(p)`. Proved in `Suggested.lean`.

- The cluster of `T` reads the configuration only on the non-root vertices of `T`.
- The image of the bond field under intersection with the non-root vertices of `T` is the
  percolation law of `T`.

*Needs:* BranchingNumberAndTreePercolation §3.1; Mathlib `ProbabilityTheory.setBernoulli`,
`ProbabilityTheory.setBernoulli_eq_map`, `MeasureTheory.Measure.infinitePi_map_pi`,
`ProbabilityTheory.map_bernoulliMeasure'`.

**Checks.**

- `T` the one-vertex tree: both sides are `0`.
- `T` the ray, `p = 1`: the bond field is the set of all non-root words, the cluster is the ray,
  and both sides are `1`.

Route (proved). Intersecting with the vertex set does not change the cluster. On the product
space the intersection acts coordinatewise: the coordinate of a non-root vertex is unchanged and
every other coordinate becomes `False`, so the image is again a product of Bernoulli laws, the one
that defines the percolation law of `T`. The event that the cluster is infinite is measurable
(it is the intersection over `n` of the events that the cluster meets level `n`).

### 2.2 The cluster of a BGW tree is a BGW tree

Define the kept subtree and `clusterTree` as in the Conventions and prove `map_clusterTree`: under
the product of `BGW_ν` and the bond field, the cluster tree has law `BGW_(thin_p ν)` (LP, p. 141,
states the claim and computes the mean; the full law is proved here).

- The relabelling is a bijection from the vertices of the cluster tree onto the open cluster of
  the root that preserves lengths and the parent relation; so the cluster tree is infinite exactly
  when the open cluster is.
- The subtree of the cluster tree at its `l`-th child is the cluster tree of `T_i`, `i` the `l`-th
  open child of the root, for the configuration `{y ≠ [] : i :: y open}`.

*Needs:* §1.1, §2.1; BienaymeGaltonWatsonTrees §3.1, §3.2; Mathlib
`ProbabilityTheory.iIndepFun_infinitePi`, `MeasureTheory.Measure.infinitePi_map_piCurry`,
`MeasureTheory.Measure.pi_eq`; Tau Ceti `ProbabilityTheory.map_preimage_setBernoulli`.

**Checks.**

- `ν = δ_b`: the cluster tree has the BGW law of `Bin(b, p)`, the tree form of the process statement
  of BranchingProcessesAndRandomGraphs §5.1.
- `p = 1`: the bond field contains every non-root word, the cluster tree is `T`, and
  `thin_1 ν = ν`.
- Relabelling on a small tree: root with children `[1], [2], [3]`, `[1]` with two children, `[3]`
  with two, `[3, 2]` with one; open words `[2], [3], [3, 2], [3, 2, 1], [1, 1], [1, 2]`. The cluster
  is `[], [2], [3], [3, 2], [3, 2, 1]` (`[1, 1]` and `[1, 2]` are open but `[1]` is not), and the
  cluster tree has degrees `2` at `[]`, `0` at `[1]`, `1` at `[2]`, `1` at `[2, 1]`, `0` at
  `[2, 1, 1]`, with `[2, 1]` standing for `[3, 2]`.

Route (proved here). The relabelling sends an address `u` of the cluster tree to the word of `T`
obtained by reading `u` letter by letter, the letter `j` choosing the `j`-th open child; by
induction along `u` this word is in the cluster, every cluster vertex arises once, and the subtree
at the `l`-th child is as in the second bullet. Each degree of the cluster tree reads finitely many
coordinates of the tree and of the bond field, so the map is measurable and its law `μ_c` is a
probability measure. The offspring numbers and the bond field are independent families indexed by
words. Given the root degree `k` of `T` (law `ν`), the indicators that `[1], …, [k]` are open are
independent Bernoulli(`p`) and independent of `T`, so the root degree of the cluster tree has law
`∑_k ν{k} Bin(k, p) = thin_p ν`. Fix `k`, a set `J ⊆ {1, …, k}` of size `r` and measurable sets
`B_1, …, B_r`. Given the root degree `k` of `T`, the subtrees `T_1, …, T_k` are independent with law
`BGW_ν` (BienaymeGaltonWatsonTrees §3.2, the branching property), and the configurations
`{y ≠ [] : i :: y open}`, `i ≤ k`, are read on the disjoint blocks `i :: (non-root words)`, are
independent of each other, of `T` and of the root edges, and each has the law of the bond field (the
pull-back of the Bernoulli set along `y ↦ i :: y`, then intersection with the non-root words as in
2.1). Hence the probability that the root of `T` has `k` children, the open ones are those of `J`,
and the `l`-th subtree of the cluster tree lies in `B_l` for every `l`, is
`ν{k} p^r (1 − p)^(k − r) ∏_l μ_c(B_l)`. Summing over `k` and `J` gives `thin_p ν{r} ∏_l μ_c(B_l)`.
Rectangles determine a finite product measure, so `μ_c` has the branching property with root law
`thin_p ν`, and the uniqueness half of BienaymeGaltonWatsonTrees §3.2 gives `μ_c = BGW_(thin_p ν)`.

### 2.3 The annealed percolation probability

Prove `integral_percolationProb`: `T ↦ θ_T(p)` is measurable and
`∫ θ_T(p) dBGW_ν(T) = 1 − q(thin_p ν)`, where `q(thin_p ν)` is the extinction probability of the
thinned law (LP, (5.7), p. 141).

*Needs:* §1.1, §2.1, §2.2; BienaymeGaltonWatsonTrees §3.3; Tau Ceti
`MeasureTheory.Measure.extinctionProb`; Mathlib `measurable_measure_prodMk_left`,
`MeasureTheory.Measure.prod_apply`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`, `p = 9/10`: the generating function of 1.2 has fixed points `56/81`
  and `1`, so `E θ_T(9/10) = 25/81`.
- Same `ν`, `p = 4/5`: `thin_p ν = (8/25, 9/25, 8/25)` has mean `1` and is not `δ_1`, so
  `q(thin_p ν) = 1` and `θ_T(4/5) = 0` almost surely.
- `p = 1`: the right side is `1 − q`, the probability that `T` is infinite.

Route (proved here). The set of pairs (tree, configuration) whose cluster is infinite is jointly
measurable: it is the intersection over `n` of the union over words `x` of length `n` of the events
"`x` is a vertex of the tree and its non-root prefixes are open", each of which reads finitely many
coordinates. Its section at `T` has bond-field probability `θ_T(p)` by 2.1, which is therefore
measurable in `T`, and the product formula gives the joint probability as `∫ θ_T(p) dBGW_ν`. By the
first bullet of 2.2 this is the probability that the cluster tree is infinite, which by 2.2 and
BienaymeGaltonWatsonTrees §3.3 (applied to `thin_p ν`) is `1 − q(thin_p ν)`.

### Dependencies

§2.1 uses BranchingNumberAndTreePercolation §3.1; §2.2 uses §1.1, §2.1 and
BienaymeGaltonWatsonTrees §§3.1–3.2; §2.3 uses §1.1, §§2.1–2.2 and BienaymeGaltonWatsonTrees §3.3.

## Layer 3: the critical point of a BGW tree

### 3.1 The recursion over the children of the root

Prove `percolationProb_eq_one_sub_prod`: for every locally finite tree `T` and every `p`,
`θ_T(p) = 1 − ∏_{1 ≤ j ≤ d([])} (1 − p θ_(T_j)(p))` (proved here).

- If `p > 0` and `θ_T(p) = 0`, then `θ_(T_j)(p) = 0` for every child `j`.

*Needs:* BranchingNumberAndTreePercolation §3.1; Mathlib `ProbabilityTheory.iIndepFun_infinitePi`,
`MeasureTheory.Measure.infinitePi_map_piCurry`; Tau Ceti
`ProbabilityTheory.map_preimage_setBernoulli`.

**Checks.**

- Binary tree, `p = 2/3`: `θ = 3/4` (the least fixed point of `s ↦ (1/3 + 2s/3)²` is `1/4`), and
  `1 − (1 − (2/3)(3/4))² = 3/4`.
- The one-vertex tree: the empty product is `1` and `θ = 0`. The ray at `p = 1`: `1 − (1 − 1) = 1`.

Route (proved here). The open cluster of the root is the root together with, for every open child
`[j]`, the words `j :: y` with `y` in the open cluster of `T_j` for the shifted configuration
`{y : j :: y open}`. A finite union is infinite exactly when one of its parts is, so the cluster is
infinite exactly when, for some `j ≤ d([])`, the edge to `[j]` is open and the cluster of `T_j` is
infinite. For distinct `j` these events read disjoint blocks of coordinates, `{[j]}` and
`j :: (non-root vertices of T_j)`, so they are independent; the edge is open with probability `p`,
and the shifted configuration on the non-root vertices of `T_j` is the percolation law of `T_j`
(pull-back along `y ↦ j :: y`), so each event has probability `p θ_(T_j)(p)`. The bullet: each
factor lies in `[0, 1]` and their product is `1`, so each is `1`.

### 3.2 Inherited properties

Define `IsInherited A` for a set `A` of trees: every finite tree is in `A`, and if `T ∈ A` then
`T_j ∈ A` for every child `[j]` of the root. Prove `bgwLaw_eq_extinctionProb_or_eq_one`: every
measurable inherited `A` has `BGW_ν(A) = q` or `BGW_ν(A) = 1` (LP, Proposition 5.6, p. 137).

*Needs:* BienaymeGaltonWatsonTrees §3.2, §3.3; Tau Ceti `MeasureTheory.Measure.extinctionProb`,
`TauCeti.Probability.pgf_lt_self_of_add_lt_one`, `MeasureTheory.Measure.extinctionProb_eq_one_iff`,
`MeasureTheory.Measure.extinctionProb_dirac_one`, `MeasureTheory.Measure.isLeast_extinctionProb`.

**Checks.**

- `ν = δ_1`, `A` the set of finite trees: `BGW_ν(A) = 0 = q`. `A` the set of all trees: `1`.
- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`, `A` the trees with `θ_T(9/10) = 0`: `BGW_ν(A) = q = 1/2` (by 3.4).
- Negative control for "every finite tree is in `A`": `A = ∅` is closed under taking root subtrees
  and has probability `0`, which is neither `q = 1/2` nor `1` for the law above.

Route (that of LP, completed at `ν = δ_1`). Let `a = BGW_ν(A)`. Since `A` contains the finite trees,
`a ≥ q` (BienaymeGaltonWatsonTrees §3.3). Since `A` is inherited, `A` is contained in the set of
trees all of whose root subtrees lie in `A`; by the branching property this set has probability
`∑_k ν{k} aᵏ = f(a)`, so `a ≤ f(a)`. If `ν{0} + ν{1} < 1`, then `f(s) < s` for `q < s < 1` (the
pinned strict inequality between the fixed points `q` and `1`), so `a ∈ {q, 1}`. If
`ν{0} + ν{1} = 1` and `ν{1} < 1`, then `m < 1`, so `q = 1` and `a = 1`. If `ν{1} = 1`, the
inequality `a ≤ f(a) = a` says nothing, and LP's argument stops; instead, the point mass at the ray
has the branching property with root law `δ_1`, so `BGW_(δ_1)` is that point mass by uniqueness
(BienaymeGaltonWatsonTrees §3.2), `a ∈ {0, 1}` and `q = 0`.

### 3.3 No percolation at or below `1/m`

Prove `ae_percolationProb_eq_zero`: if `ν ≠ δ_1`, then almost surely `θ_T(p) = 0` for every `p`
with `p m ≤ 1`, all `p` at once (LP, proof of Proposition 5.9, p. 141).

*Needs:* §1.1, §2.3; BranchingNumberAndTreePercolation §3.1; Tau Ceti
`MeasureTheory.Measure.offspringMean`, `MeasureTheory.Measure.extinctionProb_eq_one_iff`.

**Checks.**

- Negative control for `ν ≠ δ_1`: `ν = δ_1`, `p = 1`: `p m = 1`, `T` is the ray and `θ_T(1) = 1`.
- `ν = δ_0`: `m = 0`, every `p` qualifies, and `T` is the one-vertex tree with `θ ≡ 0`.
- `ν` of infinite mean (1.1, Checks): only `p = 0` qualifies.

Route (proved here). Let `p_0 = 1` if `m ≤ 1` and `p_0 = 1/m` otherwise; then `p m ≤ 1` exactly when
`p ≤ p_0`, for `p ∈ [0, 1]`. The law `thin_(p_0) ν` has mean `p_0 m ≤ 1` (1.1) and is not `δ_1`:
its mass at `1` is `∑_k ν{k} k p_0 (1 − p_0)^(k − 1)`, and `k p (1 − p)^(k − 1) = 1` forces `k = 1`
and `p = 1`, so a mass `1` would force `ν = δ_1`. By the extinction criterion `q(thin_(p_0) ν) = 1`,
so `∫ θ_T(p_0) dBGW_ν = 0` (2.3), and the nonnegative measurable function `θ_T(p_0)` vanishes almost
surely. On that event monotonicity in `p` (BranchingNumberAndTreePercolation §3.1) gives
`θ_T(p) = 0` for every `p ≤ p_0`.

### 3.4 Lyons's theorem for BGW trees

Prove `ae_criticalProb_eq_inv_offspringMean`: almost surely on survival, `θ_T(p) > 0` for every `p`
with `p m > 1`, all at once, and `p_c(T) = 1/m` (LP, Proposition 5.9, p. 141, stated there for
`m > 1`; Lyons, 1990). Here no hypothesis on `ν` is needed: for `m ≤ 1` and `ν ≠ δ_1` the tree is
finite almost surely, and for `ν = δ_1` it is the ray, with `p_c = 1 = 1/m`.

*Needs:* §1.1, §2.3, §3.1, §3.2, §3.3; BienaymeGaltonWatsonTrees §3.2, §3.3;
BranchingNumberAndTreePercolation §3.1, §3.2, §3.4; Tau Ceti `MeasureTheory.Measure.offspringMean`,
`MeasureTheory.Measure.extinctionProb_eq_one_iff`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`: `m = 5/4`, and `p_c(T) = 4/5` almost surely on survival, which has
  probability `1/2`.
- `ν = δ_b`, `b ≥ 2`: the `b`-ary tree, `p_c = 1/b`, the value of BranchingNumberAndTreePercolation
  §3.4 for that tree.
- Infinite mean: `p_c(T) = 0` almost surely on survival.

Route (that of LP, with the degenerate laws added). If `m ≤ 1` and `ν ≠ δ_1`, then `q = 1` and the
tree is finite almost surely (BienaymeGaltonWatsonTrees §3.3). If `ν = δ_1`, the tree is the ray
almost surely (as in 3.2); no `p ∈ [0, 1]` has `p m > 1`, `θ(1) = 1`, and for `p < 1` the cutsets
`{1ⁿ}` give `θ(p) ≤ pⁿ → 0` (BranchingNumberAndTreePercolation §3.2), so `p_c = 1`. Let `m > 1`.
Fix `p` with `p m > 1` and let `A_p = {T : θ_T(p) = 0}`: it is measurable (2.3), it contains every
finite tree (the cluster lies in the vertex set), and it is inherited by the bullet of 3.1 (here
`p > 0`). By 3.2, `BGW_ν(A_p) ∈ {q, 1}`. If it were `1`, then `∫ θ_T(p) dBGW_ν = 0`, so
`q(thin_p ν) = 1` by 2.3 and `p m ≤ 1` by the extinction criterion and 1.1, a contradiction. So
`BGW_ν(A_p) = q`, the probability of the finite trees, which lie in `A_p`; hence almost surely on
survival `θ_T(p) > 0`. Take a decreasing sequence `p_n → 1/m` with `p_n m > 1` (all `p_n > 0` when
`m = ∞`); off a null set the conclusion holds for every `p_n`, and monotonicity in `p` extends it to
every `p` with `p m > 1`. Since `m > 1`, `ν ≠ δ_1` and 3.3 gives, off another null set, `θ_T(p) = 0`
for `p ≤ 1/m`. So the set `{p : θ_T(p) = 0}` is `[0, 1/m]` and `p_c(T) = 1/m`.

### 3.5 No percolation at the critical point

Prove `ae_percolationProb_criticalProb`: if `ν ≠ δ_1`, then almost surely `θ_T(p_c(T)) = 0` (LP,
proof of Proposition 5.9, p. 141, "finite a.s. if `p ≤ 1/m`").

*Needs:* §3.3, §3.4; BienaymeGaltonWatsonTrees §3.3; BranchingNumberAndTreePercolation §3.1, §3.4;
Tau Ceti `MeasureTheory.Measure.extinctionProb_eq_one_iff`.

**Checks.**

- Negative control for `ν ≠ δ_1`: the ray has `p_c = 1` and `θ(1) = 1`.
- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`: at `p = 4/5` the thinned law `(8/25, 9/25, 8/25)` is critical.

Route (proved here). On a finite tree `θ ≡ 0`. If `m ≤ 1`, the tree is finite almost surely. If
`m > 1`, then almost surely on survival `p_c(T) = 1/m` (3.4), which satisfies `p m ≤ 1` (`p m = 0`
when `m = ∞`), and 3.3 applies.

### 3.6 The branching number

Prove `ae_branchingNumber_eq`: almost surely on survival, `br T = m` (LP, Corollary 5.10, p. 141,
stated there for `m > 1`; Lyons, 1990; Hawkes, 1981, under `E[L (log L)²] < ∞`). Here `m ≤ 1` is
included: the tree is then finite almost surely unless `ν = δ_1`, and the ray has `br = 1 = m`.

*Needs:* §3.4; BranchingNumberAndTreePercolation §2.1, §3.4; Tau Ceti
`MeasureTheory.Measure.offspringMean`.

**Checks.**

- `ν = δ_1`: the ray has `br = 1 = m`.
- `ν = δ_b`: `br = b` for the `b`-ary tree.

Route (ours; LP use the growth rate of Exercise 5.4 for the upper bound). On an infinite tree,
Lyons's theorem of BranchingNumberAndTreePercolation §3.4 gives `p_c(T) = 1/br T`, and 3.4 gives
`p_c(T) = 1/m` almost surely on survival; inversion is injective on `[0, ∞]`.

### Dependencies

§3.1 uses BranchingNumberAndTreePercolation §3.1; §3.2 uses BienaymeGaltonWatsonTrees §§3.2–3.3;
§3.3 uses §1.1, §2.3 and BranchingNumberAndTreePercolation §3.1; §3.4 uses §1.1, §2.3, §§3.1–3.3,
BienaymeGaltonWatsonTrees §§3.2–3.3 and BranchingNumberAndTreePercolation §§3.1, 3.2, 3.4; §3.5
uses §§3.3–3.4, BienaymeGaltonWatsonTrees §3.3 and BranchingNumberAndTreePercolation §§3.1, 3.4;
§3.6 uses §3.4 and BranchingNumberAndTreePercolation §2.1 and §3.4.

## Layer 4: the growth of the generations

### 4.1 The upper bound

Prove `ae_limsup_generationSize_le`: almost surely `limsup_n |T_n|^(1/n) ≤ m` (proved here; the
upper half of LP, Exercise 5.4, p. 139).

*Needs:* BienaymeGaltonWatsonTrees §3.3; Tau Ceti `MeasureTheory.Measure.offspringMean`,
`MeasureTheory.Measure.IsGaltonWatson.lintegral_eq_pow`; Mathlib
`MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- `ν = δ_0`: `|T_n| = 0` for `n ≥ 1`, and `0^(1/n) = 0 = m`.
- `ν = δ_2`: `|T_n| = 2ⁿ` and the bound `2` is attained.

Route (proved here). For `m = ∞` there is nothing to prove. Otherwise the generation sizes form a
BGW process (BienaymeGaltonWatsonTrees §3.3), so `E|T_n| = mⁿ`. For a rational `c > m`, Markov's
inequality gives `P(|T_n| ≥ cⁿ) ≤ (m/c)ⁿ`, which is summable; by Borel–Cantelli, almost surely
`|T_n|^(1/n) < c` for all large `n`, so the limsup is at most `c`. Intersect over the countably many
rationals `c > m`.

### 4.2 The growth rate on survival

Prove `ae_tendsto_generationSize`: almost surely on survival, `|T_n|^(1/n) → m`, and `gr T = m`
(LP, Exercise 5.4, p. 139, stated there for `m > 1` and without proof; no moment condition, and no
use of the Kesten–Stigum theorem). Here `m ≤ 1` is included: the tree is then finite almost surely
unless `ν = δ_1`, and then `|T_n| = 1`.

*Needs:* §3.6, §4.1; BienaymeGaltonWatsonTrees §3.3; BranchingNumberAndTreePercolation §2.2;
Tau Ceti `MeasureTheory.Measure.offspringMean`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`: `|T_n|^(1/n) → 5/4` on survival.
- Negative control for "on survival": for the same law the tree is finite with probability `1/2`,
  and then `|T_n|^(1/n) = 0` for large `n`.

Route (proved here). If `m ≤ 1` and `ν ≠ δ_1`, the tree is finite almost surely. If `ν = δ_1`, then
`|T_n| = 1` for every `n`. Otherwise, almost surely on survival,
`m = br T ≤ gr T = liminf |T_n|^(1/n)` (3.6 and BranchingNumberAndTreePercolation §2.2) and
`limsup |T_n|^(1/n) ≤ m` (4.1), so the liminf and the limsup agree with `m`. For `m = ∞` this says
`|T_n|^(1/n) → ∞`.

### Dependencies

§4.1 uses BienaymeGaltonWatsonTrees §3.3; §4.2 uses §3.6, §4.1, BienaymeGaltonWatsonTrees §3.3 and
BranchingNumberAndTreePercolation §2.2.

## Layer 5: surviving trees

### 5.1 Children with an infinite line of descent

Define `reducedTree` as in the Conventions and prove `integral_reducedTree_rootDegree`: with `L` the
number of children of the root and `L*` the number of those with an infinite line of descent,
`E[s^(L − L*) t^(L*)] = f(q s + (1 − q) t)` for `|s|, |t| ≤ 1` (LP, Proposition 5.28 (iii), p. 156,
stated there for `0 < q < 1`; the proof does not use it).

- `L*` has law `thin_(1 − q) ν`.

For offspring laws supported in `{0, …, J}`, lean-fractal-geometry proves the joint law of `L` and
`L*`, from which this identity is a finite sum, on trees of words over `Fin N` with `J ≤ N` (Prior
formalization). New here: every offspring law on `ℕ`, `m = ∞` included, on the pinned plane trees.
Truncating `ν` does not give the unbounded case directly: a child can have an infinite line of
descent in `T` but not in the truncated tree, so a limit argument and a transfer from words over
`Fin N` to the pinned trees would be needed; the direct proof below is shorter.

*Needs:* §1.1, §1.2, §2.2; BienaymeGaltonWatsonTrees §3.2, §3.3; Tau Ceti
`TauCeti.Probability.pgf`, `MeasureTheory.Measure.extinctionProb`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`, `q = 1/2`: all children have infinite lines with probability
  `f(1/2) = 1/2` (`s = 0`, `t = 1`), and `L*` has law `(1/2, 3/8, 1/8)` on `0, 1, 2`.
- `q = 1`: the right side is `f(s)`, and `L* = 0` almost surely.

Route (that of LP). `L*` is the root degree of the reduced tree, because `[j]` has infinitely many
descendants exactly when `T_j` is infinite. Given `L = k`, the subtrees `T_1, …, T_k` are
independent with law `BGW_ν` (BienaymeGaltonWatsonTrees §3.2), so the indicators that they are
infinite are independent Bernoulli(`1 − q`) (BienaymeGaltonWatsonTrees §3.3), and
`E[s^(k − Y) t^Y] = (q s + (1 − q) t)ᵏ` for their sum `Y`; sum against `ν{k}`. The bullet: take
`s = 1` and compare with 1.2.

### 5.2 The reduced tree

Define `reducedLaw ν`, the law `thin_(1 − q) ν` conditioned on `{k ≥ 1}`, and prove
`map_reducedTree`: if `q < 1`, the law of the reduced tree under `BGW_ν` conditioned on survival is
the BGW law of `reducedLaw ν` (LP, Proposition 5.28 (i), p. 156, stated there for `0 < q < 1`; here
`q = 0` is included).

- If `q < 1`, `reducedLaw ν` is a probability measure with mean `m`, no mass at `0` and generating
  function `f*(s) = (f(q + (1 − q) s) − q)/(1 − q)`; if `q = 1`, it is the zero measure.

For offspring laws supported in `{0, …, J}` and `q < 1`, lean-fractal-geometry proves this law of
the reduced tree on trees of words over `Fin N` with `J ≤ N` (Prior formalization). New here: every
offspring law on `ℕ`, `m = ∞` included, on the pinned plane trees; the unbounded case is not a
direct consequence of the bounded one, for the reason given in 5.1.

*Needs:* §1.1, §1.2, §2.2, §5.1; BienaymeGaltonWatsonTrees §3.1, §3.2, §3.3; Tau Ceti
`MeasureTheory.Measure.extinctionProb`, `MeasureTheory.Measure.extinctionProb_nonneg`,
`MeasureTheory.Measure.extinctionProb_le_one`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`: `q = 1/2`, `reducedLaw ν = ¾ δ_1 + ¼ δ_2`, and
  `f*(s) = 3s/4 + s²/4`, of mean `5/4 = m`.
- `ν{0} = 0`: `q = 0`, survival is almost sure, `reducedLaw ν = ν` and the reduced tree is `T`.

Route (proved here; LP compute conditional generating functions generation by generation). Let
`μ*` be the law of the reduced tree under `BGW_ν` conditioned on survival; it is a
probability measure (the map reads countably many measurable events). The tree is infinite exactly
when `L* ≥ 1`, so for `r ≥ 1`, `μ*(root degree r) = P(L* = r)/(1 − q) = reducedLaw ν{r}` by 5.1, and
the generating function formula is 1.2 at `p = 1 − q` together with `f(q) = q`. The subtree of the
reduced tree at its `l`-th child is the reduced tree of `T_i`, `i` the `l`-th child with infinite
line of descent. Given `L = k` and the set `J` of children with infinite lines, `|J| = r`, the
subtrees `T_i`, `i ∈ J`, are independent with law `BGW_ν` conditioned on survival (independence of
the `k` subtrees, each conditioned on its own event). So, given that the reduced root degree is `r`,
the reduced subtrees are independent with law `μ*`, and the uniqueness half of
BienaymeGaltonWatsonTrees §3.2 gives `μ* = BGW_(reducedLaw ν)`.

### 5.3 `d`-ary subtrees

Define `HasRootedArySubtree d T`: some set of vertices of `T` contains the root and each of its
elements has at least `d` children in the set. Prove `isLeast_bgwLaw_hasRootedArySubtree`: for every
`d ∈ ℕ`, `1 − BGW_ν(HasRootedArySubtree d)` is the least `s ∈ [0, 1]` with
`P(Bin(L, 1 − s) < d) = s`, `L ~ ν`, that is `thin_(1 − s) ν{k < d} = s` (LP, Theorem 5.29,
pp. 158–159, stated there for supercritical `ν`; Pakes and Dekking, 1991). Here every `ν` is
included. LP write the left side as
`G_d(s) = ∑_(j < d) (1 − s)ʲ f⁽ʲ⁾(s)/j!`; the two agree for `0 ≤ s < 1` (LP, (5.27), p. 158).
`d = 1` is the extinction probability.

*Needs:* §1.1; BienaymeGaltonWatsonTrees §3.1, §3.2; Tau Ceti
`TauCeti.Probability.cdf_map_cast_binomial_le_of_le_prob`.

**Checks.**

- `ν = Bin(3, 9/10)`, `d = 2`: `g(s) = 7/250 + 243s/500 + 243s²/125 − 729s³/500`, with fixed points
  `2/27`, `7/27` and `1`; the tree has a binary subtree at the root with probability `25/27`.
- `ν = δ_2`: `d = 2` gives `g(s) = 1 − (1 − s)²`, least fixed point `0`; `d = 3` gives `g ≡ 1`, and
  the probability is `0`.
- `d = 0`: `g ≡ 0` and the probability is `1` (the set `{[]}`).

Route (LP's, with the compactness step written out). Let `H_0` be all trees and `H_(n+1)` the trees
having at least `d` root subtrees in `H_n`; these are the trees with a `d`-ary subtree of height `n`
at the root. Let `q_n = BGW_ν(not H_n)`; then `q_0 = 0` and, by the branching property,
`q_(n+1) = g(q_n)` with `g(s) = P(Bin(L, 1 − s) < d)`. On `[0, 1]`, `g` is nondecreasing (the
binomial law decreases stochastically as `s` grows) and continuous (a series of polynomials, each
term bounded by `ν{k}`), with `g(1) = 1` for `d ≥ 1`; so `q_n` increases to the least fixed point
(`q_n ≤ s` for every fixed point `s`, by induction). It remains that `HasRootedArySubtree d` is the
intersection of the `H_n`. One inclusion is clear. Conversely let `H` be the set of vertices whose
subtree lies in every `H_n`, and `x ∈ H`. For each `n`, at least `d` children of `x` have subtrees
in `H_n`; these sets of children decrease with `n` and lie in the finite set of children of `x`, so
they are eventually constant, with at least `d` elements, all in `H`. So `H` is a set as in the
definition when the root is in `H`.

### Dependencies

§5.1 uses §§1.1–1.2, §2.2 and BienaymeGaltonWatsonTrees §§3.2–3.3; §5.2 uses §§1.1–1.2, §2.2, §5.1
and BienaymeGaltonWatsonTrees §§3.1–3.3; §5.3 uses §1.1 and BienaymeGaltonWatsonTrees §§3.1–3.2.

## Scope and ownership

Owned here: the thinned offspring law with its mean and generating function (Layer 1), the bond
field shared by all trees and the cluster and reduced trees as relabelled kept subtrees, the law of
the cluster of a BGW tree and the annealed percolation probability (Layer 2), the recursion for
`θ_T`, the zero–one law for inherited properties, the critical point, the absence of percolation at
and below it and the branching number of BGW trees (Layer 3), the growth rate (Layer 4), and the
reduced tree and `d`-ary subtrees (Layer 5). The definitions `thinLaw`, `bondField`,
`keptChildren`, `keptAddress`, `keptTree`, `clusterTree`, `IsInherited`, `reducedTree`,
`reducedLaw` and `HasRootedArySubtree` are this roadmap's. For offspring laws of bounded support,
the law of `L*` and the law of the reduced tree are proved in lean-fractal-geometry on trees of
words over a finite alphabet (Prior formalization); 5.1 and 5.2 are new for every offspring law on
`ℕ`, `m = ∞` included, on the pinned plane trees.

Stated elsewhere and used here: BienaymeGaltonWatsonTrees (Layer 3) owns the BGW law, its branching
property and uniqueness, and the bridge to the BGW process with `BGW_ν(T finite) = q`; its
definitions of the BGW law and of the branching property are copied verbatim in `Suggested.lean`, to
be replaced by those declarations. BranchingNumberAndTreePercolation owns rays, cutsets, the
branching number, the lower growth rate, percolation on a fixed tree, `θ_T`, `p_c(T)`, the
first-moment bound and Lyons's theorem `p_c(T) = 1/br T`; its definitions are copied verbatim in
`Suggested.lean`, to be replaced by those declarations. The locally finite trees, the offspring
mean, the generating function, the extinction probability with its criterion, the binomial law and
Bernoulli random sets are in the pinned libraries.

Left to others: the law of the tree given extinction (LP, Proposition 5.28 (ii)) is the conditioning
principle of BranchingProcessesAndRandomGraphs §1.3 on the process side, and lean-fractal-geometry
proves its tree form for bounded support; percolation on the `b`-ary
tree through the process `Bin(b, p)` is BranchingProcessesAndRandomGraphs §5.1, which 2.2 contains
as the case `ν = δ_b`; the limit `|T_n|/mⁿ → W` and its positivity are
KestenStigumAndCriticalBranching §3.1. Not treated: the decomposition of a surviving tree into the
reduced tree and finite bushes (LP, Proposition 5.28 (iv)), proved for bounded support in
lean-fractal-geometry; the joint generating function of
`|T_n| − |T*_n|` and `|T*_n|` for `n ≥ 2`; Seneta–Heyde norming; Hausdorff dimension of the
boundary; random walks on BGW trees; the incipient infinite cluster.

No roadmap consumes this one. The roadmaps that leave its subject out say so as follows.
BienaymeGaltonWatsonTrees, Downstream consumers: "…on percolation and random walks on BGW trees
would build on Layers 1–4 and on 5.1"; its Scope lists "random walks on trees and percolation on
trees" among what it does not treat. BranchingProcessesAndRandomGraphs, Scope: "percolation on
Galton–Watson trees and on general trees through the branching number (Lyons–Peres, Proposition 5.9
and Theorem 5.15), which need random trees". BranchingNumberAndTreePercolation, Not treated: "the
branching number of Galton–Watson trees (`br T = m` almost surely on survival, Lyons–Peres Corollary
5.10), which needs the random tree of BienaymeGaltonWatsonTrees §3.1".

Prior formalization. No public Lean development found states the law of the cluster of a BGW tree,
the inherited zero–one law, the critical point or branching number of BGW trees, their growth rate
(a lower bound for fractal-percolation laws is credited below) or `d`-ary subtrees. Layer 1 is
proved elsewhere in different formulations, and so are 5.1 and 5.2 for offspring laws of bounded
support:

- google-deepmind/formal-papers-2021 (Apache-2.0), `arxiv/2109.04958/Papers/arxiv_2109_04958/`
  `SubtreeMoments.lean`, `Papers.arxiv_2109_04958.offspringMean_thinnedOffspringPlusLaw`: for an
  offspring law `μ`, a probability measure on `ℕ` as here, with an integrability hypothesis on its
  mean and `0 ≤ p ≤ 1`, the thinned law (a compound sum of Bernoulli(`p`) variables) has real mean
  `μ p`; `ClusterMoments.lean`,
  `Papers.arxiv_2109_04958.lintegral_infClusterSize_eq_top_of_supercritical`: for an offspring law
  `μ` with no mass at `0` and integrable mean, and `0 ≤ p ≤ 1` with `μ p > 1`, the annealed expected
  size of the cluster of a vertex in a bidirectional percolation on the infinite BGW tree is `∞`.
- tomhutchcroft/perclib (Apache-2.0), `PercLib/Probability/GaltonWatson/Thinning.lean`,
  `PercLib.Probability.exists_thinned`, `PercLib.Probability.thinned_genFun`,
  `PercLib.Probability.thinned_mean`: for an offspring law given as a probability mass function, the
  binomially thinned laws exist, have generating function `∑ₙ η(n) (1 − p + p s)ⁿ` for `s ≥ 0`, in
  `[0, ∞]`, and mean `p ∑ n η(n)`.
- google-deepmind/formal-papers, `PaperLib/Probability/BranchingProcess/TreeMeasure.lean`,
  `gwTreeMeasure`: the product measure of offspring numbers on `List ℕ → ℕ`, without pruning or
  percolation.
- facebookresearch/atlas-lean, `MathlibExt/Probability/Percolation/TreePercolation.lean`,
  `StatMech.Percolation.treePc_eq`: for `b ≥ 1`, the critical value `1/b` of the
  generating-function surrogate `survivalProb` of the process `Bin(b, p)` standing for the `b`-ary
  tree.
- sascha2718/lean-fractal-geometry (Apache-2.0), `BranchingProcess/`. An offspring law there is
  `θ : BranchingProcess.Offspring J`, with masses `θ_j` supported in `{0, …, J}`; the tree is cut
  out of an i.i.d. field of offspring numbers on the words over `Fin N`, every result below assumes
  `J ≤ N`, and `q` is the least fixed point of the generating function in `[0, 1]`.
  `Conditioned.lean`, `BranchingProcess.sampleMeasure_root_skeletonDegree`: the root has `j ≤ N`
  children of which `k` have an infinite line of descent with probability
  `θ_j C(j, k) (1 − q)ᵏ q^(j − k)`; `BranchingProcess.sampleMeasure_skeletonDegree`: the second
  number is `k` with probability `∑_(j ≤ J) θ_j C(j, k) (1 − q)ᵏ q^(j − k)`. `Skeleton.lean`,
  `BranchingProcess.skeletonTreeLaw_eq_treeLaw`: if `q < 1`, under the law conditioned on survival
  the vertices with an infinite line of descent, re-addressed by rank, form the BGW tree of the
  reduced law `BranchingProcess.Offspring.reduced`, of mass `0` at `0` and
  `∑_(j ≤ J) θ_j C(j, k) (1 − q)ᵏ q^(j − k)/(1 − q)` at `k ≥ 1`.
  `BranchingProcess.bushTreeLaw_eq_treeLaw`: if `q > 0`, the tree conditioned on extinction is the
  BGW tree of the law `θ_j q^(j − 1)`. `Harris.lean`,
  `BranchingProcess.survivalMeasure_decorations`: if `0 < q < 1`, under the law conditioned on
  survival, prescribing at each vertex of a finite prefix-closed set of addresses of surviving
  vertices its offspring number `j ≤ N`, its number `k ≥ 1` of children with an infinite line of
  descent (with the addresses compatible with `k`) and measurable events for its other subtrees has
  probability the product over the vertices of one factor each.
- sascha2718/lean-fractal-geometry,
  `FractalGeometry/Probability/GridPercolation/GrowthOnSurvival.lean`,
  `FractalGeometry.Probability.GridPercolation.ae_exists_pos_eventually_descendantCount_ge`: in
  fractal percolation on an `M × N` grid (`2 ≤ M < N`), whose retained words form a BGW tree with
  the law of a sum of `M N` independent Bernoulli variables, if the mean `m` exceeds `1` then almost
  surely on survival the generation sizes are at least `c mⁿ` for some `c > 0` and all large `n`;
  with 4.1 this gives 4.2 for those laws.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.binomial` (`Mathlib/Probability/Distributions/Binomial.lean`) and
  `ProbabilityTheory.integral_of_hasLaw_binomial` (same file): the binomial law on `ℕ` and its mean
  `p n`; §1.1.
- `MeasureTheory.Measure.bind`, `MeasureTheory.Measure.lintegral_bind`
  (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`): §1.1.
- `MeasureTheory.Measure.snd_compProd` (`Mathlib/Probability/Kernel/Composition/MeasureComp.lean`)
  and `MeasureTheory.Measure.integral_compProd`
  (`Mathlib/Probability/Kernel/Composition/IntegralCompProd.lean`), for an integrable function;
  §1.2.
- `ProbabilityTheory.setBernoulli`, `ProbabilityTheory.setBernoulli_eq_map`
  (`Mathlib/Probability/Distributions/SetBernoulli.lean`): the Bernoulli random set as the image of
  a product of Bernoulli laws; §2.1.
- `ProbabilityTheory.map_bernoulliMeasure'` (`Mathlib/Probability/Distributions/Bernoulli.lean`):
  the image of a Bernoulli law under a measurable map; §2.1.
- `MeasureTheory.Measure.infinitePi_map_pi`, `MeasureTheory.Measure.infinitePi_map_piCurry`
  (`Mathlib/Probability/ProductMeasure.lean`) and `ProbabilityTheory.iIndepFun_infinitePi`
  (`Mathlib/Probability/Independence/InfinitePi.lean`): coordinatewise images, regrouping into
  blocks and independence of coordinates of an infinite product of probability measures; §§2.1, 2.2,
  3.1.
- `MeasureTheory.Measure.pi_eq` (`Mathlib/MeasureTheory/Constructions/Pi.lean`): a measure on a
  finite product is determined by rectangles; §2.2.
- `measurable_measure_prodMk_left` (root namespace), `MeasureTheory.Measure.prod_apply`
  (`Mathlib/MeasureTheory/Measure/Prod.lean`), for s-finite measures: §2.3.
- `MeasureTheory.measure_limsup_atTop_eq_zero`
  (`Mathlib/MeasureTheory/OuterMeasure/BorelCantelli.lean`): §4.1.

### From Tau Ceti

- `TauCeti.LocallyFiniteTree`, `TauCeti.prune` and the API of
  `TauCeti/Combinatorics/Tree/LocallyFinite.lean` (`IsVertex`, `rootDegree`, `child`,
  `generationSize`, `IsFinite`): the carrier.
- `MeasureTheory.Measure.offspringMean` (`TauCeti/Probability/GaltonWatson/Kernel.lean`),
  `MeasureTheory.Measure.IsGaltonWatson.lintegral_eq_pow`
  (`TauCeti/Probability/GaltonWatson/Process.lean`): `E Z_n = mⁿ` in `[0, ∞]` for every offspring
  law; §4.1.
- `MeasureTheory.Measure.extinctionProb`, `MeasureTheory.Measure.isLeast_extinctionProb`,
  `MeasureTheory.Measure.extinctionProb_eq_one_iff` (`q = 1` exactly when `m ≤ 1` and `ν{1} ≠ 1`),
  `MeasureTheory.Measure.extinctionProb_dirac_one`, `MeasureTheory.Measure.extinctionProb_nonneg`,
  `MeasureTheory.Measure.extinctionProb_le_one`
  (`TauCeti/Probability/GaltonWatson/Extinction.lean`): §§2.3, 3.2–3.5, 5.1, 5.2.
- `TauCeti.Probability.pgf` and `TauCeti.Probability.pgf_lt_self_of_add_lt_one`
  (`TauCeti/Probability/GeneratingFunction.lean`): for `ν{0} + ν{1} < 1`, `f(t) < t` strictly
  between two fixed points `0 ≤ a < b ≤ 1`; §§1.2, 3.2, 5.1.
- `TauCeti.Probability.pgf_binomial` (`TauCeti/Probability/Distributions/Binomial/Basic.lean`): the
  generating function `(1 − p + p t)ⁿ` of `Bin(n, p)`; §1.2.
- `TauCeti.Probability.cdf_map_cast_binomial_le_of_le_prob`
  (`TauCeti/Probability/Distributions/Binomial/StochasticOrder.lean`): the binomial distribution
  function decreases in `p`; §5.3.
- `ProbabilityTheory.map_preimage_setBernoulli`
  (`TauCeti/Probability/Distributions/SetBernoulli.lean`): pulling a Bernoulli random set back along
  an embedding; §§2.2, 3.1.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

- §3.1 `bgwLaw` (copied): the BGW law, a probability measure for every offspring law.
- §3.2 `IsBGW` (copied) and `TauCetiRoadmap.BienaymeGaltonWatsonTrees.isBGW_bgwLaw_iff`: for
  probability measures `ν` and `μ`, `μ` has the branching property with root law `ν` exactly when
  `μ` is the BGW law of `ν`; used for the branching property of `BGW_ν` (§§2.2, 3.2, 5.1–5.3) and
  for uniqueness (§§2.2, 3.2, 5.2).
- §3.3 `TauCetiRoadmap.BienaymeGaltonWatsonTrees.isGaltonWatson_generationSize` (the generation
  sizes form a BGW process; §4.1) and `TauCetiRoadmap.BienaymeGaltonWatsonTrees.bgwLaw_isFinite`
  (`BGW_ν(T finite) = q`; §§2.3, 3.2, 3.4, 3.5, 4.2, 5.1, 5.2).

### From TauCetiRoadmap.BranchingNumberAndTreePercolation

- §1.1 `IsRay`, §1.2 `IsCutset`, §2.1 `branchingNumber` and §2.2 `lowerGrowth` (copied), with
  `TauCetiRoadmap.BranchingNumberAndTreePercolation.branchingNumber_le_lowerGrowth`
  (`br T ≤ gr T` for every tree); §4.2.
- §3.1 `percolationLaw`, `rootCluster`, `percolationProb` (copied), with
  `TauCetiRoadmap.BranchingNumberAndTreePercolation.percolationProb_mono` (`θ_T` is nondecreasing);
  §§2.1, 3.1, 3.3, 3.4.
- §3.2 `TauCetiRoadmap.BranchingNumberAndTreePercolation.ofReal_percolationProb_le_cutset`
  (`θ_T(p) ≤ ∑_{x ∈ C} p^|x|` for every cutset `C`); §3.4.
- §3.4 `criticalProb` (copied) and
  `TauCetiRoadmap.BranchingNumberAndTreePercolation.criticalProb_eq_inv_branchingNumber` (on an
  infinite tree, `p_c(T) = 1/br T`); §3.6.

## References

- R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press, 2016;
  authors' corrected version of 19 August 2026 at `https://rdlyons.pages.iu.edu/prbtree/book.pdf`
  (LP): Proposition 5.6 (p. 137), Exercise 5.4 (p. 139), (5.7), Proposition 5.9 and Corollary 5.10
  (p. 141), Proposition 5.28 (pp. 156–157), the Remark after it, Theorem 5.29 and (5.27)
  (pp. 158–159).
- R. Lyons, *Random walks and percolation on trees*, Ann. Probab. 18 (1990), 931–958; cited through
  LP as the origin of Proposition 5.9 and Corollary 5.10.
- J. Hawkes, *Trees generated by a simple branching process*, J. London Math. Soc. (2) 24 (1981),
  373–384; cited through LP for Corollary 5.10 under a moment condition.
- A. G. Pakes and F. M. Dekking, *On family trees and subtrees of simple branching processes*,
  J. Theoret. Probab. 4 (1991), 353–369; cited through LP for Theorem 5.29.
