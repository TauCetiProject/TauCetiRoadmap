# Roadmap: random plane trees and Bienaymé–Galton–Watson trees

**Summary.** This roadmap builds random plane trees: finite and locally finite rooted trees whose
children are ordered, their codings by integer paths, and the Bienaymé–Galton–Watson (BGW) tree of
an offspring law `ν` on the natural numbers, in which every individual has an independent number
of children of law `ν`. Its objects are the plane trees with their Ulam–Harris addresses, the
Polish space of locally finite plane trees with the local topology, the Łukasiewicz path, height
function and contour of a tree or forest, the BGW law, simply generated trees, the BGW tree
conditioned on its number of vertices, and Kesten's tree.

Headline theorems:

- **Coding.** A word `(k_1, …, k_n)` of natural numbers is the depth-first list of numbers of
  children of a plane forest of `r` trees exactly when its Łukasiewicz path
  `W_j = (k_1 − 1) + ⋯ + (k_j − 1)` first reaches `−r` at time `n`, and the forest is then
  unique. If `k_1 + ⋯ + k_n = n − r` with `1 ≤ r ≤ n`, exactly `r` of the `n` cyclic rotations of
  the word, counted by their index, have this property (the cycle lemma). For `n ≥ 1` there are
  `catalan (n − 1)` plane trees with `n` vertices.
- **The BGW tree.** For every offspring law there is exactly one law on locally finite plane
  trees whose root has `ν` children and whose subtrees, given that number, are independent copies
  of the whole tree. Its generation sizes form the BGW process of `ν`, a finite tree `t`
  has probability `∏_{v ∈ t} ν{k_v(t)}`, and its Łukasiewicz path is a random walk with steps
  `ξ − 1`, `ξ` of law `ν`, stopped when it first reaches `−1`.
- **Conditioning on the size.** The BGW tree conditioned to have `n` vertices is the simply
  generated tree with weights `ν{k}`; with geometric offspring it is uniform on the plane trees
  with `n` vertices. For a critical offspring law of finite variance `σ² > 0` and span `d`,
  `P(|T| = n) ∼ d (2πσ²)^(−1/2) n^(−3/2)` along `n ≡ 1 (mod d)`, and the expected number of
  fringe subtrees of the conditioned tree equal to a given tree has an exact formula.
- **Local limit.** Let `ν` be a critical offspring law other than the point mass at `1`, with span
  `d`, and assume no moment beyond the mean. Then the BGW tree conditioned to have `n` vertices
  converges in distribution, for the local topology, to Kesten's tree as `n → ∞` along
  `n ≡ 1 (mod d)`, the only sizes that can have positive probability. Kesten's tree is the
  size-biased tree with one infinite spine.

The roadmap builds on PopulationDynamics, whose BGW process, offspring mean and extinction
probability it uses unchanged and identifies with the generation sizes of the BGW tree; on
BranchingProcessesAndRandomGraphs, whose hitting-time theorem and law of the total progeny it
turns into statements about trees and forests through the coding; on LocalLimitTheorems, whose
lattice local limit theorem gives the `n^(−3/2)` asymptotics; and on CombinatoricsOfWords, whose
rotations of words enter the cycle lemma. It bridges its finite plane trees to the ordered trees
of RungeKuttaOrderTheoryAndBSeries and to the labelled plane trees of WellQuasiOrdersAndKruskal,
and compares them with the plane trees of FreeProbability (1.2).

Layer 1 defines finite and locally finite plane trees and the local topology. Layer 2 codes trees
and forests by the Łukasiewicz path, the height function and the contour, and proves the cycle
lemma, the discrete Vervaat transform and the enumeration of trees and forests. Layer 3 constructs
the BGW law, proves the branching property, its uniqueness and the bridge to the BGW process of
PopulationDynamics, and reads the tree-level formulas of Kemperman and Dwass. Layer 4 treats
product weights, simply generated trees, conditioning on the size, the `n^(−3/2)` asymptotics,
Janson's fringe identity and the occupation frequencies of conditioned offspring numbers. Layer 5
constructs Kesten's tree and proves the local limit theorems.

## How to read the build

Each numbered target ends with a *Needs:* line naming the targets and suppliers that its statement
and its route use; every claim carries a source locator in parentheses or says that it is proved
here. `AD` is Abraham–Delmas, `J` is Janson's survey of simply generated trees, `JF` is Janson's
article on fringe subtrees, `LG` is Le Gall's survey, `P` is Pitman's lecture notes, `LP` is the
book of Lyons and Peres, `N` is Neveu's article and `K` is Kesten's, all listed under References;
page numbers are the printed ones. `Suggested.lean` states the headline theorems of each layer and
declares every Lean name that this README gives as the roadmap's own, except
`PlaneTree.exists_equiv_planeTreeUnit` (1.2): its statement uses the `PlaneTree α` of
WellQuasiOrdersAndKruskal, which is not on `main`, so `Suggested.lean` cannot import it, and the
README gives its Lean form.

## Conventions

- **Finite plane trees.** `PlaneTree` is the nested inductive type with the single constructor
  `PlaneTree.node : List PlaneTree → PlaneTree`: a root and the ordered list of the subtrees rooted
  at its children (a rose tree). A plane forest is a `List PlaneTree` (`PlaneForest`). The tree with
  one vertex is `PlaneTree.leaf = node []`. Sizes count vertices: a tree with `n` vertices has
  `n − 1` edges. Depths and heights count edges, so `leaf` has height `0`.
  - Check: `node [leaf, node [leaf]]` and `node [node [leaf], leaf]` are different trees with four
    vertices; as unordered rooted trees they are equal.
- **Addresses.** Vertices are addressed in the Ulam–Harris way by words of positive integers,
  `List ℕ`: the root is `[]` and the `j`-th child of `u` is `u ++ [j]`, `j ≥ 1` (N, §2, p. 200;
  LG, §1.1, p. 248; AD, §2.1, pp. 3–4). Depth-first order is the lexicographic order of addresses.
  - Check: the vertices of `node [node [leaf], leaf]` in depth-first order are
    `[], [1], [1, 1], [2]`. With child indices from `0` they would be `[], [0], [0, 0], [1]`; the
    index `0` never occurs here.
- **Locally finite plane trees.** A locally finite plane tree is a degree function
  `d : List ℕ → ℕ` that is canonical (`IsCanonical`): `d (u ++ [j]) = 0` unless `1 ≤ j ≤ d u`. Its
  vertices are the addresses `u` whose every letter `j` lies between `1` and the degree of the
  prefix before it (`IsAddress`), and `d` vanishes off them. This is the encoding of J, (6.5),
  p. 17, restricted to finite degrees. The type is `LocallyFiniteTree`, with the topology of
  pointwise convergence of degrees, each `ℕ` discrete, and the product σ-algebra.
- **Mathlib's trees are not the carrier.** Mathlib's `RootedTree` (an unordered rooted tree, a
  type ordered by ancestry with the root at the bottom) has no order on the children, and
  `Descriptive.tree A` (the prefix-closed sets of words in `List A`) has no degrees and no
  condition on the indices of siblings, so neither carries plane trees and no statement below uses
  them. They are what remains after forgetting structure: the vertex set `{u | T.IsVertex u}` of a
  locally finite tree is prefix-closed (1.3), hence an element of `Descriptive.tree ℕ`, and
  forgetting the order of the children turns a plane tree into an unordered rooted tree.
- **Codings** follow LG, §1.1, pp. 248–250. For a word `w = (k_1, …, k_n)` of numbers of children,
  `lukasiewiczPath w j = ∑_{i ≤ j} (k_i − 1)` for `0 ≤ j ≤ n` (an integer, with `W_0 = 0`). For the
  depth-first word of a tree, `W_n = −1` and `W_j ≥ 0` for `j < n`. The height function is
  `H_0, …, H_{n−1}`, the depths of the vertices in depth-first order. The contour sequence is
  `C_0, …, C_{2(n−1)}`; the contour function interpolates it linearly and runs it on `[0, 1]`.
- **Offspring laws** follow PopulationDynamics: `ν : Measure ℕ` with `[IsProbabilityMeasure ν]`,
  `p_k = ν {k}`, mean `offspringMean ν ∈ [0, ∞]` (a lower integral), critical when
  `offspringMean ν = 1`. PopulationDynamics' `IsGaltonWatson ν Z μ` is the Bienaymé–Galton–Watson
  process of generation sizes; this roadmap calls it the BGW process and keeps the upstream name.
  The span `d` of `ν` is the largest integer dividing every `k` with `p_k > 0`
  (J, (3.3), p. 7; AD, p. 6, calls it the period).
- **Variance.** A finite variance is Mathlib's `MemLp (fun k : ℕ ↦ (k : ℝ)) 2 ν`, and then
  `σ² = Var[fun k : ℕ ↦ (k : ℝ); ν]`, the real variance, as in PopulationDynamics 1.2; this is
  the `σ²` of 4.5. Where the variance may be infinite (5.1), `σ²` is Mathlib's extended variance
  `eVar[fun k : ℕ ↦ (k : ℝ); ν] ∈ [0, ∞]`. The two agree under `MemLp … 2`
  (`ProbabilityTheory.ofReal_variance`). Without `MemLp … 2` the real variance is the junk value
  `0` (`ProbabilityTheory.variance_of_not_memLp`), while the extended one is `∞`. No other
  notion of variance is defined here.
- **Probabilities and conditioning.** Identities between probabilities are stated in `ℝ≥0∞`.
  Conditioning is Mathlib's `ProbabilityTheory.cond`, `μ[|s]`, which is the zero measure when
  `μ s = 0`; every statement about a conditioned law assumes that the conditioning event has
  positive probability, or holds trivially when it has none.
- **Convergence in distribution** of probability measures `μ_n → μ` on a topological space means
  `∫ g dμ_n → ∫ g dμ` for every bounded continuous real `g`, which is the topology of Mathlib's
  `ProbabilityMeasure` (`ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`).

## Layer 1: plane trees

### 1.1 Finite plane trees and forests

Define `PlaneTree`, `PlaneForest`, `PlaneTree.leaf` and `PlaneTree.children`, and on trees:
the number of vertices `PlaneTree.size`; the height `PlaneTree.height`; the list
`PlaneTree.vertices` of addresses in depth-first order; the degree `PlaneTree.degreeAt t u` of the
vertex `u` (and `0` off the vertices); the generation sizes `PlaneTree.generationSize t h`; the
fringe subtree `PlaneTree.fringe? t u` rooted at `u` (`none` off the vertices); and the grafting
`PlaneTree.graft t u s`, which replaces the fringe subtree at the vertex `u` by `s`. At a leaf `u`
this is the grafting `t ⊛_u s` of AD, §3.1.2, p. 15. On forests: `PlaneForest.size`, and the
concatenations of the depth-first data of the trees. Prove:

- recursion and induction on trees and forests together, by mutual structural recursion over
  trees and lists as in `Suggested.lean`; `node` is injective. The induction principle in which
  the hypothesis for `node ts` may use every member of `ts` is not stated here: it is the
  `α = Unit` case of the principle of WellQuasiOrdersAndKruskal 1.1, read through the equivalence
  of 1.2;
- `size (node ts) = 1 + ∑ size tᵢ`, and `∑_{v ∈ t} k_v(t) + 1 = |t|` (AD, (4), p. 5; J, (2.2),
  p. 5); the forest form `∑_v k_v + r = n` for a forest of `r` trees with `n` vertices;
- `vertices` has no duplicates and has `size` elements, listed in lexicographic order. As a set
  it satisfies the three conditions of N, §2, p. 200, and LG, §1.1, p. 248: the root `[]` is a
  vertex; every prefix of a vertex is a vertex (if `u ++ v` is a vertex, so is `u`); and for every
  vertex `u` and every `j`, `u ++ [j]` is a vertex exactly when `1 ≤ j ≤ degreeAt t u`;
- `generationSize t 0 = 1`, `generationSize (node ts) (h + 1) = ∑ generationSize tᵢ h`, and
  `∑_h generationSize t h = size t`; `height (node ts) = 1 + max height tᵢ` for `ts ≠ []`;
- `fringe? t u = some s` for a vertex `u` determines `s` with `|s| ≤ |t|`, and
  `fringe? t (u ++ v) = (fringe? t u).bind (fringe? · v)`;
- for a vertex `u`, `fringe? (graft t u s) u = some s`, and `graft t u s = t` when
  `fringe? t u = some s`; if `u` is a leaf, `|graft t u s| = |t| + |s| − 1` (AD, p. 23).

(Proved here, by induction on trees.)

**Checks.**

- `t = node [node [leaf], leaf]`: `size 4`, `height 2`, `vertices = [[], [1], [1, 1], [2]]`,
  `degreeAt t [] = 2`, `degreeAt t [1] = 1`, `degreeAt t [3] = 0`, generation sizes `1, 2, 1`.
- `graft leaf [] s = s`, of size `1 + |s| − 1`. Grafting at the internal vertex `[]` of
  `node [leaf]` replaces the whole tree, and `|t| + |s| − 1` fails there: the size formula needs a
  leaf.
- `fringe? t [3] = none` for the tree above; a total fringe function with a default tree would
  wrongly report a fringe subtree at a non-vertex.

*Needs:* Mathlib `List`, `List.Nodup`, `List.Lex`.

### 1.2 Bridges with the ordered trees of other roadmaps

RungeKuttaOrderTheoryAndBSeries 2.1 specifies `OrderedTree`, with `OrderedTree.node m ch`,
`ch : Fin m → OrderedTree`, and its number of vertices `OrderedTree.order`. Prove
`PlaneTree.exists_equiv_orderedTree`: there is an equivalence `e : PlaneTree ≃ OrderedTree` with
`e (node ts) = OrderedTree.node ts.length (fun i ↦ e ts[i])` and `(e t).order = t.size`; the first
property determines `e` by induction. (Proved here.)

WellQuasiOrdersAndKruskal 1.1 specifies the labelled plane trees `PlaneTree α`, with the single
constructor `PlaneTree.node : α → List (PlaneTree α) → PlaneTree α`, and their size, the number of
nodes (WellQuasiOrdersAndKruskal, Conventions). At `α = Unit` these are the trees of 1.1. Prove
`PlaneTree.exists_equiv_planeTreeUnit`: there is an equivalence `e : PlaneTree ≃ PlaneTree Unit`
with `e (node ts) = node () (ts.map e)`, which determines `e` by induction, and

- `e` preserves the ordered list of children: the children of `e (node ts)` are the images of the
  members of `ts`, in the same order (this is the defining equation);
- `e` preserves the number of vertices: the size of `e t` in the sense of WellQuasiOrdersAndKruskal
  1.1 is `t.size`.

(Proved here, by induction on trees.) The general induction principle for plane trees, in which
the hypothesis for `node a ts` may use every member of `ts`, is that of WellQuasiOrdersAndKruskal
1.1; this roadmap uses its `α = Unit` case through `e`. The Lean form is given here and not in
`Suggested.lean`, because WellQuasiOrdersAndKruskal is not on `main`; `size` stands for the size
function of its 1.1, which its `Suggested.lean` does not name.

```lean
theorem PlaneTree.exists_equiv_planeTreeUnit :
    ∃ e : PlaneTree ≃ WellQuasiOrdersAndKruskal.PlaneTree Unit,
      (∀ ts : List PlaneTree, e (.node ts) = .node () (ts.map ⇑e)) ∧
        ∀ t : PlaneTree, (e t).size = t.size
```

FreeProbability 2.1 describes plane trees in prose, "as a rose tree (a vertex is the list of its
subtrees)", and labels the non-root vertices `1, …, n` in depth-first order; its `Suggested.lean`
declares no Lean type for them. They compare with the trees of 1.1 as follows. A plane tree with
`n` edges there is a `PlaneTree` with `size = n + 1` here, and its depth-first labels are the
indices `i ≥ 1` in `PlaneTree.vertices`: the vertex at index `i ≥ 1` of `t.vertices` has the label
`i`, and the root, at index `0`, has none. Nothing of FreeProbability is used here.

**Checks.**

- The tree of FreeProbability 2.1 whose root has two children, the first with one child, is
  `node [node [leaf], leaf]`. Its vertices are `[[], [1], [1, 1], [2]]`, so `[1], [1, 1], [2]` have
  the labels `1, 2, 3`, and the tree has the partition `{1, 3}{2}` there. Labelling from index `0`
  would give the root a label and shift every other label by one.
- `e (node [leaf, node [leaf]]) = node () [node () [], node () [node () []]]`, of size `4` on both
  sides; its mirror `node [node [leaf], leaf]` goes to `node () [node () [node () []], node () []]`,
  a different tree. A map that sorted the children would send both to the same tree and could not
  be injective.
- All three encodings have `5 = catalan 3` trees with four vertices (WellQuasiOrdersAndKruskal,
  Conventions, Checks, counts `1, 1, 2, 5, 14, 42` with one label); RungeKuttaOrderTheoryAndBSeries
  2.3 counts `4` unordered trees, so an equivalence with its `ButcherTree` would be false.

*Needs:* 1.1; RungeKuttaOrderTheoryAndBSeries 2.1; WellQuasiOrdersAndKruskal 1.1.

### 1.3 Locally finite plane trees

Define `IsCanonical`, `LocallyFiniteTree`, `IsAddress`, and on `T : LocallyFiniteTree`:
`LocallyFiniteTree.IsVertex`, `LocallyFiniteTree.rootDegree`, the subtree
`LocallyFiniteTree.child T j` at the child `[j]`, the number of vertices
`LocallyFiniteTree.vertexCount T : ℕ∞`, `LocallyFiniteTree.IsFinite`,
`LocallyFiniteTree.generationSize T n`, and the truncation `LocallyFiniteTree.truncate h T`, the
finite plane tree of the vertices of depth at most `h` (the restriction `r_h` of AD, (8), p. 5).
Define `prune d`, the canonical degree function that agrees with `d` on the addresses of `d` and
vanishes elsewhere (the map of N, proof of the Proposition, p. 203); the bridge
`PlaneTree.toLocallyFinite t = prune t.degreeAt`; and its partial inverse
`LocallyFiniteTree.toPlaneTree?`. Prove:

- `IsAddress d (u ++ [j]) ↔ IsAddress d u ∧ 1 ≤ j ≤ d u`, and `prune d` is canonical (both proved
  in `Suggested.lean`); `prune` is the identity on canonical functions and preserves addresses;
- `PlaneTree.toLocallyFinite_injective`: `toLocallyFinite` is injective, its range is
  `{T | T.IsFinite}`, and it preserves the number of vertices, degrees, generation sizes and
  fringe subtrees; `toPlaneTree? t.toLocallyFinite = some t`;
- every generation `{u | T.IsVertex u ∧ u.length = n}` is finite; `T` is finite exactly when some
  generation is empty; `vertexCount T = ∑_n generationSize T n`;
- `(truncate h T).height ≤ h`; `truncate h t.toLocallyFinite = t` once `h ≥ t.height`; two
  trees with the same truncations at every height are equal; `truncate (h + 1) T` is the root
  with the truncations at height `h` of the `rootDegree T` children.

(Proved here.)

**Checks.**

- The ray `d u = 1` for `u ∈ {[], [1], [1, 1], …}` and `0` elsewhere is canonical, infinite, with
  every generation of size `1`; `d u = 1` for all `u` is not canonical (`d [2] = 1` while
  `d [] = 1`).
- `prune` of the constant function `2` is the complete binary tree, with `2^n` vertices in
  generation `n`.
- A canonical function vanishes at `[0]`: the index `0` is never a child.

*Needs:* 1.1; Mathlib `Set.encard`, `Set.ncard`, `Set.Finite`.

### 1.4 The local topology

The space `LocallyFiniteTree` carries the topology induced from the product of discrete spaces
`List ℕ → ℕ` and the product σ-algebra. Prove:

- `LocallyFiniteTree.polishSpace`: it is Polish (AD, Lemma 2.1, p. 5). Route: `List ℕ` is
  countable, so the product is Polish; each condition `d (u ++ [j]) = 0` for `j ∉ [1, d u]` cuts
  out a closed set, since evaluations are continuous; Mathlib's `IsClosed.polishSpace`;
- `LocallyFiniteTree.borelSpace`: the product σ-algebra is the Borel σ-algebra (countable product
  of countable discrete spaces, then a subtype). This is a check, not a target: instance search
  proves it, and `Suggested.lean` declares it as an instance by `infer_instance`;
- `LocallyFiniteTree.tendsto_nhds_iff_truncate`: `T_n → T` exactly when for every `h` the
  truncations `truncate h T_n` and `truncate h T` agree for all large `n` (J, Lemma 6.2, p. 19;
  AD, p. 5). Equivalently, for every address `u`, the degree `T_n.1 u` equals `T.1 u` for all
  large `n`;
- the topology is that of AD's ultrametric `δ(t, t') = 2^(−sup{h : r_h(t) = r_h(t')})` (AD, p. 5);
  the sets `{T | truncate h T = t}` are open and closed and form a countable base;
- `rootDegree`, `truncate h`, `generationSize n` and the indicator of `IsVertex u` are continuous
  for the discrete topology on their values (`ℕ`, `PlaneTree`, `ℕ`, `Bool`); `child j` is
  continuous from `LocallyFiniteTree` to `LocallyFiniteTree`, both with the local topology, and
  for `j ≥ 1` not into the discrete topology (`child 0` is the constant map to the one-vertex
  tree, since `[0]` is never a vertex); `vertexCount` is measurable; the finite trees form a countable
  dense measurable set.

(Proved here except where a locator is given.)

**Checks.**

- The paths `P_n` with `n` vertices converge to the ray: their truncations at height `h` equal
  the path with `h + 1` vertices once `n > h`. Their first children `P_{n−1}` converge to the
  child of the ray, which is the ray again, but they are never equal to it. So `child 1` is
  continuous for the local topology on its codomain and not for the discrete one.
- The stars `S_n` (a root with `n` leaves) do not converge: the root degree tends to infinity.
  In J's compactification they converge to a tree with a vertex of infinite degree (J, p. 19), which
  is not locally finite; so `LocallyFiniteTree` is not compact.
- `node [leaf]` and `node [leaf, leaf]` have the same truncation at height `0` and different ones
  at height `1`: their distance is `2^0 = 1`; `node [node [leaf]]` and `node [node [leaf, leaf]]`
  agree up to height `1` and are at distance `1/2`.

*Needs:* 1.3; Mathlib `IsClosed.polishSpace`, `PolishSpace`, `BorelSpace`, `MeasurableSpace.pi`.

### Examples

- The complete `b`-ary tree `prune (fun _ ↦ b)`; the ray. The tree whose leftmost vertex at
  depth `n`, the address `[1, …, 1]` of length `n`, has `n + 1` children, all other vertices being
  leaves, is locally finite but has no bound on its degrees. With `n` children at depth `n`, the
  root would have none and the tree would be `leaf`.

### Dependencies

Layer 1 uses Mathlib's lists, sets and Polish spaces, and RungeKuttaOrderTheoryAndBSeries 2.1 and
WellQuasiOrdersAndKruskal 1.1 for the bridges of 1.2. Inside the layer, 1.2 and 1.3 use 1.1, and 1.4 uses 1.3.

## Layer 2: codings

### 2.1 The Łukasiewicz path of trees and forests

Define `PlaneTree.degrees` and `PlaneForest.degrees`, the numbers of children in depth-first order;
`lukasiewiczPath w j`; and `IsForestCode r w`: the path of `w` stays above `−r` before time `|w|`
and equals `−r` at time `|w|`. Prove `isForestCode_iff_existsUnique`: `IsForestCode r w` holds
exactly when `w = PlaneForest.degrees f` for a unique forest `f` of `r` trees (LG, Proposition 1.1,
p. 249, for `r = 1`; P, Lemma 6.3, p. 128, for forests). Moreover the path of a forest first reaches
`−i` at the end of its `i`-th tree (P, Lemma 6.3), and `PlaneTree.degrees` is injective, with image
the words with `IsForestCode 1`. Route: by induction on the length, splitting off the first tree at
the first passage time at `−1`; a decoder from codes to forests, with both inverse identities, is
part of the target.

**Checks.**

- `[2, 0, 0]` has path `0, 1, 0, −1` and codes `node [leaf, leaf]`. `[0, 2, 0]` has the same sum
  but path `0, −1, …`: it reaches `−1` at time `1` and codes no tree.
- `[1, 0, 1, 0]` has path `0, 0, −1, −1, −2`: it codes the forest
  `[node [leaf], node [leaf]]` (`r = 2`) and no tree.
- The empty word codes the empty forest (`r = 0`), and no tree: `IsForestCode 1 []` fails since
  the path ends at `0`.
- Breadth-first order is a different coding: for `node [node [leaf], node [leaf]]` the depth-first
  word is `[2, 1, 0, 1, 0]` and the breadth-first word is `[2, 1, 1, 0, 0]`.

*Needs:* 1.1; Mathlib `List.take`, `List.sum`.

### 2.2 The height function

Define `PlaneTree.heights` and `PlaneForest.heights`, the depths of the vertices in depth-first
order. Prove `PlaneTree.heights_getD_eq`: for `n < |t|`, `H_n` is the number of `j < n` with
`W_j = min_{j ≤ l ≤ n} W_l` (LG, Proposition 1.2, p. 250). Prove `PlaneForest.heights_getD_eq`, the
same formula for a forest, with the forest's height function and path, for `n` less than the
number of vertices of the forest (proved here: for `j` in an earlier tree, the path at the start
of the tree of `n` is a strictly smaller value, so `j` is not counted). `PlaneTree.height t` is the maximum of the
height function.

The height function determines the forest (LG, p. 249, for one tree; proved here for forests).
Define `IsForestHeights r H`: `H` has exactly `r` zeros, starts at `0` when it is nonempty, and
`H_{i+1} ≤ H_i + 1` for every `i`. Prove `isForestHeights_iff_existsUnique`: `IsForestHeights r H`
holds exactly when `H = PlaneForest.heights f` for a unique forest `f` of `r` trees. The zeros
of `H` are the roots, so they separate the trees: the trees' height functions are the blocks
that start at a zero and end before the next one. The trees are the forests with `r = 1`, that
is, `H_0 = 0` and `H_i ≥ 1` for `i ≥ 1`. Route (proved here): the inverse construction makes
the vertex `i ≥ 1` with `H_i ≥ 1` a child of the last `j < i` with `H_j = H_i − 1`, and orders the
children of a vertex by their indices. This `j` exists because the steps rise by at most one.
Induction on the length then gives both inverse identities.

**Checks.**

- `node [node [leaf], leaf]`: degrees `[2, 1, 0, 0]`, path `0, 1, 1, 0, −1`, heights
  `[0, 1, 2, 1]`; at `n = 3` the indices `j < 3` with `W_j = min_{[j,3]} W` are `j = 0` only
  (`W_0 = 0 = W_3`), and `H_3 = 1`.
- Counting `j ≤ n` instead of `j < n` gives `H_n + 1`.
- `[0, 1, 2, 1]` is admissible with one zero, and the last vertex is a child of index `0`, the last
  earlier vertex at depth `0`. `[0, 2]` rises by two and is no height function; `[1, 2]` does not
  start at `0`. `[0, 0, 1]` has two zeros and codes the forest `[leaf, node [leaf]]`.

*Needs:* 2.1.

### 2.3 The contour

Define `PlaneTree.contour`, the sequence `C_0, …, C_{2(|t|−1)}` of depths visited by the walk that
starts at the root, crosses every edge twice and visits children in their order (LG, p. 249);
`PlaneForest.contour`, the concatenation of the contours of the trees; and
`PlaneTree.contourFunction t : C(unitInterval, ℝ)`, `s ↦ C(2(|t| − 1) s)` with `C` the linear
interpolation of the contour sequence (the zero function for `leaf`).

The walk itself visits vertices: define `PlaneTree.contourAddresses`, the list of the `2|t| − 1`
addresses visited, with `PlaneForest.childContourAddresses` for the part after the root. Prove
`PlaneTree.contourAddresses_spec`: the contour is the list of the lengths of these addresses, and
the first occurrence of the `i`-th vertex `u_i` in depth-first order (`List.idxOf`) is at step
`2i − H_i`. Route (proved here): before its first visit, the walk has crossed the `i` edges above
`u_1, …, u_i` downward and the `i − H_i` of them that are not on the path from the root to `u_i`
back upward. Taking depths gives `PlaneTree.contour_spec`: the contour has `2|t| − 1` terms and
equals `H_i` at step `2i − H_i`; depths alone cannot say which of two siblings is visited, which
is why the address-valued walk carries the statement. Prove also: successive terms differ by
`±1`; `C_0 = C_{2(|t|−1)} = 0`. Define `commonPrefixLength u v`, the length of the longest common
prefix of two addresses, which is the depth of the most recent common ancestor of the two
vertices. With `b_i = 2i − H_i`, prove:

- `PlaneTree.isLeast_contour_commonAncestor`: for `i ≤ j < |t|`, the least value of `C` on
  `[b_i, b_j]` is `commonPrefixLength u_i u_j` (proved here: between the two first
  visits the walk stays in the subtree of their most recent common ancestor, and it visits that
  ancestor, at `b_i` if it is `u_i` and on its way from `u_i` to `u_j` otherwise);
- `PlaneTree.abs_contour_sub_heights_le`: for `i + 1 < |t|` and `b_i ≤ k ≤ b_{i+1}`,
  `|C_k − H_i| ≤ |H_{i+1} − H_i| + 1` (proved here: between the two first visits the walk goes
  from `u_i` toward the root as far as the parent of `u_{i+1}`, and then one step away from the
  root);
- `PlaneTree.foldr_max_contour`: the largest term of the contour is the height,
  `t.contour.foldr max 0 = t.height` (proved here, by induction: for `node ts` both sides are `0`
  when `ts = []`, and otherwise one plus the largest value over the subtrees).

Define `PlaneTree.mirror` and `PlaneForest.mirror`, which reverse the order of the children at
every vertex: the mirror of `node ts` is `node` of the mirrors of the trees of `ts`, in reverse
order. Prove `PlaneTree.mirror_spec`: `mirror` is an involution, preserves the size, permutes
the depth-first degrees (`List.Perm`), and reverses the contour,
`t.mirror.contour = t.contour.reverse` (proved here, by induction: the contour of
`node [t_1, …, t_k]` is `0` followed, for each `i`, by `C(t_i) + 1` and then `0`, and every tree
contour starts and ends at `0`). So product weights and the simply generated laws are invariant
under mirroring (4.1). Mirroring does not reverse the height function (Checks). These statements
and `contour_spec` pass an estimate on the contour to the height function on the whole time
interval. For `n = |t| > 1`, `H_i = C_{b_i}`, and the normalized first visit `b_i/(2(n − 1))`
differs from `i/n` by `|2i − n H_i|/(2n(n − 1)) ≤ (height t + 2)/(2(n − 1))`, since `0 ≤ 2i < 2n`
and `0 ≤ H_i ≤ height t` (proved here). By `foldr_max_contour`, `height t` is the largest term of
the contour, so this bound is controlled by the contour alone.

The contour determines the tree, and its image is the set of Dyck paths. Define
`PlaneTree.dyckSteps`, the steps `U` (away from the root) and `D` (back) of the walk, as Mathlib's
`DyckStep`, and `PlaneForest.dyckSteps f`, the steps of the tree `node f` (not of the forest
contour `PlaneForest.contour f`: for `f = [leaf, leaf]` they are `U D U D`, while the forest
contour is `[0, 0]`). Prove `PlaneTree.exists_equiv_dyckWord`: there is an
equivalence `e : PlaneTree ≃ DyckWord` with `(e t).toList = t.dyckSteps`, `semilength (e t) + 1 =
|t|`, and `C_i = #U − #D` among the first `i` steps (proved here). Its inverse is the first-return
decomposition: Mathlib's `DyckWord.insidePart` and `DyckWord.outsidePart` split a nonzero Dyck
word `p` as `nest (insidePart p) + outsidePart p`. The tree of `p` is `node (s :: ts)`, where `s` is
the tree of the inside part and `ts` are the root subtrees of the tree of the outside part; the
recursion decreases the semilength (`DyckWord.semilength_insidePart_lt`,
`DyckWord.semilength_outsidePart_lt`). With `DyckWord.card_dyckWord_semilength_eq_catalan`, this
gives a second proof of 2.6. For forests, `PlaneForest.contour` is injective: in a tree contour,
consecutive terms differ by `±1`, so the forest contour splits into the contours of its trees
exactly at the steps from `0` to `0`. A forest of `r ≥ 1` trees has `r − 1` such steps.

**Checks.**

- `node [node [leaf], leaf]`: contour `[0, 1, 2, 1, 0, 1, 0]`, seven terms; address-valued
  contour `[[], [1], [1, 1], [1], [], [2], []]`; first visits at `0, 1, 2, 5`, which are
  `2i − H_i` for `H = [0, 1, 2, 1]`. The steps are `U U D D U D`. Between the first visits of
  `[1, 1]` and `[2]`, at steps `2` and `5`, the contour is `2, 1, 0, 1`: its least value is
  `0 = commonPrefixLength [1, 1] [2]`, and `|C_k − 2| ≤ |1 − 2| + 1 = 2`.
- `leaf`: contour `[0]`, contour function `0`, no steps. For `node [leaf]` the contour function is
  `s ↦ 1 − |2s − 1|`.
- With first visits at `2i` (forgetting the `−H_i`) the third vertex would be read at step `4`,
  where `C_4 = 0 ≠ 2`. The depth `1` occurs at steps `1, 3, 5`, at the addresses `[1], [1], [2]`:
  the depth does not tell `[1]` from `[2]`.
- The forest `[leaf, leaf]` has contour `[0, 0]`, with one step from `0` to `0`; the forest
  `[node [leaf]]` has contour `[0, 1, 0]` and none.
- The mirror of `node [node [leaf], leaf]` is `node [leaf, node [leaf]]`: contour
  `[0, 1, 0, 1, 2, 1, 0]`, the reverse of `[0, 1, 2, 1, 0, 1, 0]`; degrees `[2, 0, 1, 0]`, a
  permutation of `[2, 1, 0, 0]`. Its heights are `[0, 1, 1, 2]`, not the reverse `[1, 2, 1, 0]`
  of `[0, 1, 2, 1]`, so a statement on the height function does not transfer by mirroring. Its
  first visits are at `0, 1, 3, 4 = 2i − H_i`. Both contours have largest term `2`, the height.
  For the first tree at `i = 2`: `b_2/(2 · 3) = ⅓` and `i/n = ½`, which differ by
  `⅙ ≤ (2 + 2)/6`.

*Needs:* 1.1, 2.2; Mathlib `List.Perm`, `List.reverse`, `ContinuousMap`, `unitInterval`,
`continuous_finsetSum`, `DyckWord`, `DyckWord.insidePart`, `DyckWord.outsidePart`,
`DyckWord.card_dyckWord_semilength_eq_catalan`.

### 2.4 The cycle lemma

Prove `card_filter_isForestCode_rotate`: for a word `w` of natural numbers of length `n` with
`w.sum + r = n` and `r ≥ 1`, exactly `r` indices `i ∈ [0, n)` make `w.rotate i` a code of a forest
of `r` trees (P, Lemma 6.1, p. 123; J, Lemma 14.3, p. 62, where the rotation by `j` is the shift
`x_{i+j}`). The count is of indices, not of distinct words. For `r = 1` the word is primitive
(CombinatoricsOfWords 4.1: a power `tᵐ` with `m ≥ 2` has path sum `m` times that of `t`, which
cannot be `−1`), so by the route step of CombinatoricsOfWords 4.1 that the rotations of a primitive
word are pairwise distinct, its `n` rotations are distinct words. Route: the proof of J, Lemma 14.3,
through the running minimum of the periodically extended path.

**Checks.**

- `[1, 0, 1, 0]`, `r = 2`: the rotations by `0` and `2` are both `[1, 0, 1, 0]`, a code; the
  rotations by `1` and `3` are `[0, 1, 0, 1]`, which reaches `−2` at time `3`. Two indices, one
  word: counting distinct words would give `1`.
- `[0, 0, 2]`, `r = 1`: only the rotation by `2`, `[2, 0, 0]`, codes a tree.
- `r = 0` is stated with `r ≥ 1`, as in P; it also holds, trivially: a nonempty word codes no forest
  of `0` trees, since its path is `0`, not above `0`, at time `0` (J, p. 63).

*Needs:* 2.1; CombinatoricsOfWords 4.1; Mathlib `List.rotate`.

### 2.5 The discrete Vervaat transform

Define `vervaatIndex w`, the first time `M ∈ [1, n]` at which the path of `w` attains its minimum
over `[1, n]`. Prove `isForestCode_one_rotate_iff`: if `w ≠ []` and `w.sum + 1 = |w|`, then for
`i < |w|`, `w.rotate i` codes a tree exactly when `i = vervaatIndex w mod |w|` (P, Exercise 6.1.1,
p. 125). Prove `injective_rotate_degrees`: `(t, i) ↦ t.degrees.rotate i`, for `|t| = n` and
`i < n`, is a bijection onto the words `w` of length `n` with `w.sum + 1 = n` (J, proof of Theorem
14.5, p. 63); its inverse sends `w` to the tree coded by `w.rotate (vervaatIndex w)` (2.1) and the
index `(n − vervaatIndex w) mod n`. Rotations preserve every product weight `∏ w(k_i)`. The sum is
written `w.sum + 1 = n` and not `w.sum = n − 1`: at `n = 0` there is no tree, while the empty word
has sum `0 = 0 − 1` in truncated subtraction.

**Checks.**

- `w = [0, 1]`: path `0, −1, −1`; `vervaatIndex = 1`; `w.rotate 1 = [1, 0]` codes `node [leaf]`.
- `w = [1, 0]`: `vervaatIndex = 2 ≡ 0`, and `w` itself is a code.
- `w = [0, 2, 0, 1]`: path `0, −1, 0, −1, −1`, minimum `−1` at times `1, 3, 4`. The first minimum
  gives `[2, 0, 1, 0]`, a code; the last gives `w` itself and the middle one `[1, 0, 2, 0]`, whose
  paths reach `−1` at times `1` and `2`. Only the first minimum works.

*Needs:* 2.1, 2.4.

### 2.6 Enumeration

Prove `card_planeTree_size`: for `n ≥ 1` there are `catalan (n − 1)` plane trees with `n` vertices
(J, Remark 2.2, p. 5). Prove `natCast_mul_card_planeForest`: for `1 ≤ r ≤ n`,
`n · #{forests of r trees with n vertices} = r · C(2n − r − 1, n − 1)`. Route: count the pairs
(word of length `n` and sum `n − r`, index `i < n` with `w.rotate i` a code) in two ways. By 2.4
there are `r` indices per word, and there are `C(2n − r − 1, n − 1)` such words (stars and bars);
`(w, i) ↦ w.rotate i` hits each code exactly `n` times, and by 2.1 codes are forests. Prove also
the count by type (P, Exercise 6.2.1, (6.19), p. 129): there are `(r/n) n!/∏ n_i!` plane forests of
`r` trees with `n_i` vertices of `i` children, when `∑ n_i = n` and `∑ i n_i = n − r`.

**Checks.**

- `n = 1, …, 6`: `1, 1, 2, 5, 14, 42` trees. Unordered rooted trees give `1, 1, 2, 4, 9, 20`.
- `r = n`: one forest (all leaves), and `C(n − 1, n − 1) = 1`. `r = 2`, `n = 3`: the forests
  `[leaf, node [leaf]]` and `[node [leaf], leaf]`, and `3 · 2 = 2 · C(3, 2)`.
- `r = 1` recovers `n · catalan (n − 1) = C(2n − 2, n − 1)`.

*Needs:* 2.1, 2.4; Mathlib `catalan`, `catalan_eq_centralBinom_div`, `Nat.choose`, `Nat.card`.

### Examples

- The forest `[node [leaf, leaf], leaf]`: degrees `[2, 0, 0, 0]`, path `0, 1, 0, −1, −2`,
  heights `[0, 1, 1, 0]`, contour `[0, 1, 0, 1, 0]` followed by `[0]`.

### Dependencies

Layer 2 uses Layer 1 (1.1), Mathlib's lists, rotations and Catalan numbers, and
CombinatoricsOfWords 4.1. Inside the layer, 2.2 and 2.4 use 2.1, 2.3 uses 2.2, 2.5 uses 2.4, and 2.6
uses 2.1 and 2.4.

## Layer 3: the BGW law

### 3.1 Construction

Define `bgwLaw ν`, the image of the product measure `Measure.infinitePi (fun _ : List ℕ ↦ ν)` (an
independent number of children of law `ν` at every address) under `prune` (N, §3, proof of the
Proposition, pp. 202–203; LG, Proposition 1.3, p. 251, for the subcritical and critical case).
Prove: `prune` is measurable, `bgwLaw ν` is a probability measure, and the cylinder formula
`bgwLaw_truncate`: for a finite tree `t` of height at most `h`,
`P(truncate h T = t) = ∏_{u ∈ t, |u| < h} ν{k_u(t)}` (AD, (10), p. 6). Route: the event is the
intersection over the vertices `u` of `t` of depth less than `h` of `{the offspring number at u is
k_u(t)}`, a cylinder of the product measure (Mathlib's `Measure.infinitePi_map_restrict`).

**Checks.**

- `ν = δ_0`: the tree is `leaf` almost surely. `ν = δ_1`: the ray, almost surely (AD, §2.2.2,
  p. 6, for both). `ν = δ_2`: the complete binary tree, almost surely (proved here: the offspring
  field is the constant `2`, and its `prune` is the complete binary tree of 1.3, Checks).
- `ν = ½ δ_0 + ½ δ_2`, `h = 1`: the truncation is `leaf` or `node [leaf, leaf]`, each with
  probability `½`. The product over all vertices of `t`, including those at depth `h`, would give
  `⅛` for the second: vertices at the last level contribute no factor.

*Needs:* 1.3, 1.4; Mathlib `Measure.infinitePi`, `Measure.infinitePi_map_restrict`.

### 3.2 The branching property and uniqueness

Define `IsBGW μ ν` for a measure `μ` on `LocallyFiniteTree`: the root degree has law `ν`, and for
every `k` with `ν{k} ≠ 0`, under `μ` conditioned on `{rootDegree = k}`, the subtrees
`child 1, …, child k` are independent with law `μ` (AD, Definition 2.2, p. 6). Prove
`isBGW_bgwLaw_iff`: a probability measure `μ` has `IsBGW μ ν` exactly when `μ = bgwLaw ν` (N,
Proposition, p. 202, which also proves the branching property at every generation `n`: given the
first `n` generations, the subtrees rooted at generation `n` are independent with law `bgwLaw ν`).
Prove that generation form as well. Route: existence from 3.1 and the independence of the
offspring field over disjoint sets of addresses; uniqueness because `IsBGW` determines the
probabilities of the truncation cylinders by induction on `h`, they form a π-system generating the
σ-algebra (1.4), and Mathlib's `ext_of_generate_finite` applies.

**Checks.**

- `ν = ½ δ_0 + ½ δ_2` and `μ` the law of the tree that is `leaf` or the root with two copies of
  one and the same `bgwLaw ν` tree, with probability `½` each: the root degree has law `ν`, but the
  two subtrees are not independent, and `μ ≠ bgwLaw ν` (the truncation at height `2` is
  `node [node [leaf, leaf], leaf]` with probability `0` under `μ` and `⅛` under `bgwLaw ν`).
- `k` with `ν{k} = 0` is excluded: the conditioned measure is `0` there.

*Needs:* 3.1; Mathlib `ProbabilityTheory.cond`, `Measure.pi`, `ext_of_generate_finite`.

### 3.3 The bridge with the BGW process

Prove `isGaltonWatson_generationSize`: under `bgwLaw ν`, the process `n ↦ generationSize T n` is a
BGW process with offspring law `ν` in the sense of PopulationDynamics 1.2
(`IsGaltonWatson ν (fun n T ↦ T.generationSize n) (bgwLaw ν)`) (AD, Lemma 2.3, p. 6; N, Proposition,
p. 202; LG, Proposition 1.3, p. 251). Route: by Tau Ceti's
`hasLaw_markovChainLaw_iff_prefixLaw_singleton` it suffices to compute the probabilities of the
finite paths `(Z_0, …, Z_m) = (1, z_1, …, z_m)`; by the generation form of 3.2, given the first
`n` generations, `Z_{n+1}` is a sum of `Z_n` independent offspring numbers, whose law is
`gwKernel ν Z_n`, and the product of these factors is the formula of
`Measure.markovChainLaw_prefixLaw_singleton`.

Then prove `bgwLaw_isFinite`: the tree is finite with probability `extinctionProb ν` (a locally
finite tree is finite exactly when some generation is empty, by 1.3). Everything that
PopulationDynamics 1.4 proves about `extinctionProb` is consumed, not reproved: it is the least
fixed point of the generating function in `[0, 1]`, and it is `1` exactly when
`offspringMean ν ≤ 1` and `ν ≠ δ_1`.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`: the tree is finite with probability `½`
  (PopulationDynamics 1.4, Checks), and `P(Z_1 = 2) = P(rootDegree = 2) = ½`.
- `ν = δ_1`: the tree is the ray, `Z_n = 1` for every `n`, and the tree is finite with probability
  `0 = extinctionProb δ_1`.
- `Z_n` counts the vertices at depth `n`: for `node [node [leaf], leaf]` it is `1, 2, 1`, whereas
  counting the vertices whose fringe subtree has height `n` gives `2, 1, 1`.

*Needs:* 1.3, 3.1, 3.2; PopulationDynamics 1.1, 1.2, 1.4; Tau Ceti
`hasLaw_markovChainLaw_iff_prefixLaw_singleton`, `Measure.markovChainLaw_prefixLaw_singleton`,
`Measure.hasLaw_sum_pi_convolutionPower`.

### 3.4 Finite trees and the Łukasiewicz walk

Prove `bgwLaw_singleton`: a finite tree `t` has probability `∏_{v ∈ t} ν{k_v(t)}` (LG,
Proposition 1.4, p. 251; AD, (11), p. 6). For an infinite sequence `x : ℕ → ℕ`, let `τ` be the
first `j` at which the walk `∑_{i<j} (x_i − 1)` equals `−1`. Define `firstPassageWord x` as
`some [x_0, …, x_{τ−1}]` when `τ` exists, and as `none` when the walk never reaches `−1`. Prove
`bgwLaw_degrees_eq`: for every word `w`, the probability that the tree is finite with depth-first
word `w` equals the probability, under the product measure `ν^⊗ℕ` of an infinite independent
sequence of offspring numbers, that `firstPassageWord x = some w` (LG, Proposition 1.5, p. 252, and
Corollary 1.6, p. 253; P, (6.17), p. 129). Route: by 2.1 both sides vanish unless `w` is a tree
code, and for a code both are `∏ ν{w_i}`, by `bgwLaw_singleton` and because
`{firstPassageWord x = some w}` is then the cylinder `{x_i = w_i for i < |w|}`. The sequences
whose walk never reaches `−1` contribute to no `w`; their probability is that of an infinite
tree. In particular `vertexCount T` has the law of the first-passage time `τ`, and the forest of
`r` independent BGW trees has the depth-first word of the walk stopped at its first passage at
`−r`.

**Checks.**

- `ν = ½ δ_0 + ½ δ_2`: `node [leaf, leaf]` has probability `⅛ = ½ · ½ · ½`, and the walk with
  steps `+1, −1, −1` first reaches `−1` at time `3` with the same probability.
- `w = [0, 2, 0]` is not a code; its probability under the tree law is `0`, and no sequence has it
  as a first-passage word (the walk stops at time `1`).

*Needs:* 2.1, 3.1, 3.2; Mathlib `Measure.infinitePi`.

### 3.5 Kemperman's and Dwass's formulas for trees and forests

Prove `natCast_mul_bgwLaw_vertexCount`: for `n ≥ 1`,
`n · P(|T| = n) = ν^{*n}{n − 1}`, the probability that `n` independent offspring numbers add up to
`n − 1`. Define `bgwForestLaw ν r`, the law of `r` independent BGW trees, and prove
`natCast_mul_bgwForestLaw`: for `1 ≤ r ≤ n`, `n · P(|F_r| = n) = r · ν^{*n}{n − r}` (P, (6.14),
p. 128; AD, Lemma 3.22, p. 24; J, Theorem 14.5, p. 63, for weights; JF, (4.12), p. 15). These are
not proved afresh:

- the first is BranchingProcessesAndRandomGraphs 1.2
  (`IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`) applied to the BGW process of
  3.3, since `vertexCount T` is the sum of the generation sizes, `totalProgeny`;
- the second is BranchingProcessesAndRandomGraphs 1.1 (`natCast_mul_measure_firstHit_eq`) with
  `k = r` and steps `ξ_i − 1`, applied through 3.4 and 2.1: the forest has `n` vertices exactly
  when the walk started at `r` first hits `0` at time `n`. Its `r = 1` case is the first formula
  again.

Prove also the weighted form, by the same route from 2.4: for every nonnegative `F` on words of
length `n` invariant under rotation,
`n · E[F(word of F_r); |F_r| = n] = r · E[F(ξ_1, …, ξ_n); ξ_1 + ⋯ + ξ_n = n − r]`. It covers the
counts of vertices with a given number of children; P, (6.12), p. 125, is its counting form.

**Checks.**

- `ν = ¼ δ_0 + ¼ δ_1 + ½ δ_2`, `n = 3`: `P(|T| = 3) = 3/64` and `ν^{*3}{2} = 9/64`
  (BranchingProcessesAndRandomGraphs 1.2, Checks).
- `r = 2`, `n = 2`, any `ν`: `2 · ν{0}² = 2 · ν^{*2}{0}`. `n < r`: the event is empty.
- `n = 0`: `P(|T| = 0) = 0` while `ν^{*0}{0 − 1} = ν^{*0}{0} = 1` (truncated subtraction); the
  hypothesis `n ≥ 1` is needed.

*Needs:* 2.1, 2.4, 3.3, 3.4; BranchingProcessesAndRandomGraphs 1.1, 1.2; Tau Ceti
`Measure.convolutionPower`, `Measure.hasLaw_sum_pi_convolutionPower`.

### Examples

- Geometric offspring `p_k = (1 − p)^k p`: for `n ≥ 1`,
  `P(|T| = n) = catalan (n − 1) (1 − p)^(n−1) p^n`, by 3.4 and 2.6, since every tree of size `n`
  has probability `(1 − p)^(n−1) p^n`.
- Poisson offspring of mean `c`: Borel's law `P(|T| = n) = e^(−cn) (cn)^(n−1)/n!` for `n ≥ 1`
  (at `n = 0`, truncated subtraction would make the right side `1`) is
  BranchingProcessesAndRandomGraphs 1.2, Checks, read on the tree through 3.3.

### Dependencies

Layer 3 uses Layers 1 and 2, PopulationDynamics 1.1, 1.2 and 1.4,
BranchingProcessesAndRandomGraphs 1.1 and 1.2, Tau Ceti's path laws of Markov chains and
convolution powers, and Mathlib's product measures. Inside the layer: 3.2 uses 3.1; 3.3 uses 3.2;
3.4 uses 3.1 and 3.2, and 2.1 of Layer 2; 3.5 uses 3.3 and 3.4.

## Layer 4: weights and conditioning

### 4.1 Product weights and simply generated trees

For a weight sequence `w : ℕ → ℝ≥0∞`, define `PlaneTree.weight w t = ∏_{v ∈ t} w(k_v(t))`, the
partition function `partitionFunction w n = ∑_{|t| = n} w(t)` and `simplyGeneratedLaw w n`, the law
with mass `w(t)/Z_n(w)` at each tree with `n` vertices (J, (2.3)–(2.5), p. 6); it is the zero
measure when `Z_n(w)` is `0` or `∞`. Prove:

- `weight (node ts) = w(|ts|) ∏ weight tᵢ`;
- for every `n`, `n Z_n(w) = ∑_{x ∈ ℕ^n, ∑ x + 1 = n} ∏ w(x_i)` (J, Theorem 14.5, p. 63), by 2.5;
  both sides vanish at `n = 0`, since there is no tree with `0` vertices (`Z_0 = 0`);
- `simplyGeneratedLaw_tilt`: for `a, b ∈ (0, ∞)`, the weights `a b^k w_k` give the same law, and
  `Z_n` is multiplied by `a^n b^(n−1)` for `n ≥ 1` (J, (4.1)–(4.3), p. 9);
- `map_mirror_simplyGeneratedLaw`: `simplyGeneratedLaw w n` is invariant under `PlaneTree.mirror`
  (2.3), and so is `sizeConditionedLaw ν n` (4.2), which is a simply generated law (proved here:
  by `mirror_spec`, `mirror` is a bijection of the trees with `n` vertices that permutes the
  degrees, so it preserves `weight w`).

**Checks.**

- `w ≡ 1`, `n ≥ 1`: `Z_n = catalan (n − 1)` and the law is uniform (J, Example 9.1, p. 26). At
  `n = 0`, `Z_0 = 0` while `catalan (0 − 1) = catalan 0 = 1`.
- `n = 0` in the word identity: written with `∑ x = n − 1`, the empty word would satisfy
  `0 = 0 − 1` and contribute the empty product `1`, giving `0 = 1`; the form `∑ x + 1 = n` has no
  word at `n = 0`.
- `w = (1, 0, 1, 0, …)` (full binary trees): `Z_n > 0` exactly for odd `n` (J, p. 6).
- `w ≡ 1`, `a = 2`, `b = 3`, `n = 3`: `Z_3` goes from `2` to `2 · 8 · 9 = 144`. Multiplying by
  `a^n b^n` instead would give `432`, which is wrong since the total number of children is `n − 1`.
- `n = 4`: `node [node [leaf], leaf]` and its mirror `node [leaf, node [leaf]]` both have weight
  `w_2 w_1 w_0²`, so every simply generated law gives them the same mass. The point mass at
  `node [node [leaf], leaf]`, which is not a product-weight law, is not invariant under mirroring.

*Needs:* 1.1, 2.3, 2.5; Mathlib `Measure.sum`, `Measure.dirac`, `Measure.map`, `tsum`.

### 4.2 Conditioning on the size

Define `sizeConditionedLaw ν n = simplyGeneratedLaw (fun k ↦ ν{k}) n`. Prove
`map_sizeConditionedLaw`: its image under `toLocallyFinite` is `bgwLaw ν` conditioned on
`{vertexCount = n}` (J, (2.6), p. 6), by 3.4. Define `offspringSpan ν`. Prove
`bgwLaw_vertexCount_ne_zero`: if `ν{0} > 0` and `ν{k} > 0` for some `k ≥ 2`, then
`P(|T| = n) > 0` forces `n ≡ 1 (mod d)`, and holds for every large `n ≡ 1 (mod d)` (J,
Corollary 14.6, p. 64; AD, (35), p. 23). Route: by 3.5 the question is whether `n − 1` is a sum of
`n` elements of the support, which for large `n` in the right class follows from Bézout's identity.
The two hypotheses play different roles. `ν{0} > 0` is necessary: every finite tree has a leaf,
so without it `P(|T| = n) = 0` for every `n` and the second conclusion fails. The branching
hypothesis, `ν{k} > 0` for some `k ≥ 2`, is the assumption that J, p. 6, makes "to avoid
trivialities", and it is the case of 4.5 and 5.4 (a critical `ν ≠ δ_1` charges `0` and some
`k ≥ 2`). The conclusion does not need it: both conclusions hold under `ν{0} > 0` alone. In the
remaining case, `ν{0} > 0` with `ν` carried by `{0, 1}`, and for `n ≥ 1`, the path with `n`
vertices is the only candidate for positive mass, and `P(|T| = n) = ν{0} ν{1}^(n−1)`. This mass
can still be zero: for `ν = δ_0` and `n = 2` it is `1 · 0 = 0`. At `n = 0` there is no tree,
since the root is always a vertex, so `P(|T| = 0) = 0`; the formula is not used there, because
truncated subtraction would turn its exponent into `0` and give `ν{0}`. When `ν{1} > 0`, the span
is `1` and every `n ≥ 1` has positive probability (J, p. 6, notes that `w_1 > 0` gives `Z_n > 0`
for every `n ≥ 1`). When `ν = δ_0`, the span is the junk value `0` (see Checks), `n ≡ 1 [MOD 0]`
means `n = 1`, and only `n = 1` has positive probability. (Proved here, by these direct
computations.) The statement keeps the branching hypothesis, as in J.
Prove `sizeConditionedLaw_degrees_eq` (the Vervaat representation): when `P(|T| = n) > 0`, the
depth-first word of the conditioned tree has the law of the Vervaat rotation of `n` independent
offspring numbers conditioned on adding up to `n − 1` (P, Exercise 6.1.1, p. 125; J, Corollary 14.4
and Theorem 14.5, p. 63), by 2.5 and the rotation invariance of the product weights. Its converse:
an independent uniform rotation of that word has the law of the conditioned offspring numbers.

**Checks.**

- `ν = ½ δ_0 + ½ δ_2`: span `2`; `P(|T| = 2) = 0`, and `P(|T| = 3) = ⅛` with the cherry
  `node [leaf, leaf]` as the only tree; for `n = 2` the conditioned law is the zero measure.
- `ν = δ_1` has `offspringSpan = 1` but `P(|T| = n) = 0` for every finite `n`: the hypothesis
  `ν{0} > 0` is needed.
- `ν = ½ δ_0 + ½ δ_1` has no `k ≥ 2` in its support, yet `P(|T| = n) = 2^(−n) > 0` for every
  `n ≥ 1` (the path), and the span is `1`: both conclusions hold. So `δ_1` is a negative control for
  `ν{0} > 0` only, and the branching hypothesis is not necessary.
- For `ν = δ_0` every `d` divides every `k` of the support `{0}`, so `offspringSpan δ_0` is the
  junk value `sSup ℕ = 0` (an unbounded set of `ℕ` has supremum `0`). The branching hypothesis
  excludes it, but both conclusions still hold there: `n ≡ 1 [MOD 0]` means `n = 1`, and
  `P(|T| = 1) = 1`.

*Needs:* 2.5, 3.4, 3.5, 4.1; Mathlib `ProbabilityTheory.cond`, `Measure.pi`, `Nat.ModEq`.

### 4.3 Exponential tilting and equivalent probability weights

For weights `w` and `t ∈ (0, ∞)` with `Φ(t) = ∑ w_k t^k ∈ (0, ∞)`, define the tilted law
`tiltedLaw w t`, with mass `t^k w_k / Φ(t)` at `k`. Prove `sizeConditionedLaw_tiltedLaw`: it is a
probability measure, its size-conditioned law is `simplyGeneratedLaw w n`, and its mean is the
extended nonnegative series `Ψ(t) = ∑_k k w_k t^k / Φ(t) ∈ [0, ∞]`, computed in `ℝ≥0∞` like
`offspringMean` (J, Lemma 4.1, p. 10, and Lemma 4.2 with (4.9), pp. 10–11; J, (3.6), p. 7, defines
`Ψ` by this series wherever `Φ(t) < ∞`). Since `Φ(t) < ∞`, `t` is at most the radius of
convergence `ρ` of `Φ`. For `t < ρ` the series is finite and equals `t Φ'(t)/Φ(t)`, with `Φ'` the
ordinary derivative of the power series. At `t = ρ` the derivative formula is read as the
extended one-sided value: the series is `lim_{s ↑ ρ} Ψ(s)` by monotone convergence in the
numerator and the denominator (J, Lemma 3.1 (ii), p. 8, when `w_0 > 0`), and it may be `∞` (J,
p. 11, after (4.11), says that the mean is finite for `t < ρ` and may be infinite for `t = ρ`).
This is the convention used below for `Ψ(ρ)`. Prove
`tiltedLaw_eq_tilted`: for finite weights `w : ℕ → ℝ≥0` and `t > 0` with `Φ(t) < ∞`,
`tiltedLaw w t` is Mathlib's exponential tilt `Measure.tilted` of the weight measure
`∑_k w_k δ_k` by `k ↦ k log t`, so the API of `Measure.tilted` applies to it.

Prove the existence of a critical tilt under the hypotheses of J, Theorem 7.1, p. 20: every `w_k`
is finite (J's weights are real numbers, while 4.1 allows the value `∞`), `w_0 > 0` and `w_k > 0`
for some `k ≥ 2`. Let `ρ ∈ [0, ∞]` be the radius of convergence of `Φ` (J, (3.5), p. 7). If
`ρ = 0`, then `ν(w) = 0`: there is no `t ∈ [0, ρ)` to approach `ρ` from, and `Ψ(0) = 0` by (3.6),
since `Φ(0) = w_0 < ∞` (J, p. 8: `ν = 0` exactly when `ρ = 0`). If `ρ > 0`, then
`ν(w) = Ψ(ρ) = lim_{t ↑ ρ} Ψ(t) = sup_{0 ≤ t < ρ} Ψ(t) ∈ (0, ∞]` (J, (3.9)–(3.12), p. 8; when
`Φ(ρ) < ∞`, `Ψ(ρ)` is the series `∑ k w_k ρ^k / Φ(ρ)` of J, (3.6), p. 7, which is this one-sided
limit by J, Lemma 3.1 (ii), p. 8). If `ν(w) ≥ 1`, there is a unique `τ ∈ (0, ρ]` with
`0 < Φ(τ) < ∞` and `Ψ(τ) = 1`, and the simply generated trees of `w` are the size-conditioned trees
of the critical law `tiltedLaw w τ` (J, Theorem 7.1 (i), p. 20, and Remark 4.3, p. 12). Route: `Ψ`
is continuous and strictly increasing on `[0, ρ)` with `Ψ(0) = 0` (J, Lemma 3.1 (i), p. 8). When
`ρ = ∞`, `Ψ(t) → sup{k : w_k > 0} ≥ 2` (J, Lemma 3.1 (v)), so the value `1` is reached at a
finite `τ`. When `ρ < ∞` and `Φ(ρ) = ∞`, `Ψ(t) → ∞` (J, Lemma 3.1 (iv)), so `τ < ρ`. Uniqueness is
strict monotonicity, and the identification is the first statement.

**Checks.**

- `w_k = 1/k!` (Poisson weights): for `t > 0`, `tiltedLaw w t` is Mathlib's `poissonMeasure t`
  (Tau Ceti `poissonMeasure_tilted_mul` tilts a Poisson law along `k ↦ s k`), and `τ = 1`. So
  every Poisson offspring law of positive mean gives the same size-conditioned trees. Mean `0` is
  `δ_0`, whose size-conditioned law at `n = 3` is the zero measure.
- `w ≡ 1`: `Φ(t) = 1/(1 − t)`, `Ψ(t) = t/(1 − t)`, `τ = ½`, and the critical law is
  `p_k = 2^(−k−1)` (J, Example 9.1, p. 26).
- `w_k = (k + 1)^(−2)`, `t = 1`: `ρ = 1` and `Φ(1) = π²/6`, so `tiltedLaw w 1` is a probability
  measure, but its mean is `∞`, since `k/(k + 1)² ≥ 1/(4k)` for `k ≥ 1`. `Φ` is infinite on
  `(1, ∞)`, so there is no two-sided derivative at `1`: a real-valued `t Φ'(t)/Φ(t)` has no
  meaning there, while the series in `ℝ≥0∞` gives `∞`, the extended one-sided value.
- `w_k = k!`: `ρ = 0`, no `t > 0` has `Φ(t) < ∞`, and `ν(w) = 0 < 1` (J, Example 9.8, p. 31).
- `w_0 = w_1 = 1` and `w_k = 0` for `k ≥ 2` (no `k ≥ 2`): `Φ(t) = 1 + t`, `ρ = ∞` and
  `Ψ(t) = t/(1 + t)`, so `ν(w) = 1` but no finite `τ` has `Ψ(τ) = 1`. `w_1 = 1` alone (`w_0 = 0`):
  `Ψ ≡ 1`, every `t > 0` is critical, and `Z_n = 0` for every `n`, since a finite tree has a leaf.

*Needs:* 4.1, 4.2; PopulationDynamics 1.1 (`offspringMean`); Mathlib `Measure.sum`, `tsum`,
`Measure.tilted`, `poissonMeasure`; Tau Ceti `poissonMeasure_tilted_mul`.

### 4.4 Geometric offspring and uniform plane trees

Prove `sizeConditionedLaw_geometric`: for Mathlib's `geometricMeasure p` with `0 < p < 1`, every
tree with `n` vertices has conditioned probability `1/catalan (n − 1)` (J, Example 9.1, p. 26). No
hypothesis `n ≥ 1` is stated: a tree has at least one vertex, so `t.size = n` gives it. Route: every such tree has weight `(1 − p)^(n−1) p^n` (4.1), and 2.6 counts them. The
statement holds for every `0 < p < 1`, including the supercritical `p < ½`.

**Checks.**

- `n = 3`: the path `node [node [leaf]]` and the cherry `node [leaf, leaf]` have probability `½`
  each.
- Poisson offspring of mean `1`, `n = 3`: the path has weight `e^(−3)` and the cherry
  `e^(−3)/2`, so the conditioned law gives `⅔` and `⅓`: it is not uniform.
- `p = 1` is `δ_0`, for which `P(|T| = 3) = 0`; `p = 0` is Mathlib's junk value `δ_0`.

*Needs:* 2.6, 4.1, 4.2; Mathlib `geometricMeasure`, `geometricMeasure_singleton`.

### 4.5 The probability that the tree has `n` vertices

Prove `tendsto_bgwLaw_vertexCount`: for a critical offspring law with finite variance `σ²` and
`ν ≠ δ_1`, with span `d`, `n^(3/2) P(|T| = n) → d/√(2πσ²)` as `n → ∞` along `n ≡ 1 (mod d)` (JF,
(4.13), p. 15, attributed there to Kolchin). Route: by 3.5,
`P(|T| = n) = (1/n) P(S_n = −1)` with `S_n` the walk with steps `ξ_i − 1`, of mean `0` and variance
`σ² > 0` (`σ² = 0` would force `ν = δ_1`). The step law is carried by `−1 + dℤ` and by no `b + hℤ`
with `h > d`, so LocalLimitTheorems 1.5 (with `b = −1`, `h = d`, `k = (n − 1)/d`) gives
`(√n/d) P(S_n = −1) − (2πσ²)^(−1/2) exp(−1/(2nσ²)) → 0`; for `d = 1` this is LocalLimitTheorems
1.4 applied to the integer steps.

**Checks.**

- Geometric offspring with `p = ½`: `σ² = 2`, `d = 1`, and
  `P(|T| = n) = catalan (n − 1) 2^(−(2n−1)) ∼ n^(−3/2)/(2√π) = 1/√(4π) n^(−3/2)`.
- `ν = ½ δ_0 + ½ δ_2`: `σ² = 1`, `d = 2`, `P(|T| = 2j + 1) = catalan j 2^(−(2j+1))`, which is
  asymptotic to `2/√(2π) n^(−3/2)`. Omitting the factor `d` gives half the true constant.
- With the second moment `E ξ² = σ² + 1` in place of the variance, geometric offspring with
  `p = ½` would give `1/√(6π)` instead of `1/√(4π)`.

*Needs:* 3.5, 4.2; LocalLimitTheorems 1.4, 1.5; Mathlib `variance`, `MemLp`.

### 4.6 Fringe subtrees and Janson's identity

Define `PlaneTree.fringeCount s t`, the number of vertices `v` of `t` with `t_v = s` (JF, (1.1),
p. 1), and `PlaneTree.fringeSum f t = ∑_{v ∈ t} f(t_v)` for a toll function `f` (JF, (1.3), p. 2).
Prove `fringeSum f (node ts) = f(node ts) + ∑ fringeSum f tᵢ` (JF, (1.6), p. 2) and
`fringeSum f t = ∑_s f(s) fringeCount s t` (JF, (1.5), p. 2). Prove `lintegral_fringeCount`: for
every offspring law, every `n` with `P(|T| = n) > 0` and every tree `s` with `k ≤ n` vertices,
`E[fringeCount s T_n] = n P(S_{n−k} = n − k) P(T = s) / P(S_n = n − 1)`, where `S_m` is a sum of `m`
independent offspring numbers (JF, Lemma 5.1, p. 16, whose proof uses no moment assumption). Route
(JF, (4.4)–(4.7), p. 14, and (5.3), p. 16):

- *Fringe blocks.* Number the vertices `v_0, …, v_{n−1}` in depth-first order and let
  `d = t.degrees`. The fringe subtree at `v_i` has the depth-first word `d_i, …, d_{i+k′−1}`, the
  block that starts at position `i` and is the unique prefix of `d_i, d_{i+1}, …` that codes a
  tree (proved here from 2.1: these letters are the excursion of the path above its value at
  `i`). Since no tree code is a proper prefix of another, `t_{v_i} = s` exactly when the block of
  the `k` letters at positions `i, …, i + k − 1` is `s.degrees`.
- *Cyclic form.* Read `d` cyclically and let `F(d)` be the number of `i < n` with
  `(d.rotate i).take k = s.degrees`. Then `fringeCount s t = F(t.degrees)`. A block that wraps
  around the end is never a tree code: the path from position `i` to the end already reaches
  `−1` (JF, after (4.6)). `F` is invariant under rotations.
- *Expectation.* By the converse of 4.2, the conditioned offspring numbers `(ξ_1, …, ξ_n)` given
  `S_n = n − 1` have the law of the word of `T_n` rotated by an independent uniform index. Since
  `F` is rotation invariant, `F(word of T_n)` has the law of `F(ξ_1, …, ξ_n)` given
  `S_n = n − 1` (JF, (4.7)). Its expectation is `n` times the probability that the first `k`
  conditioned numbers spell `s.degrees`, by exchangeability. That probability is
  `P(T = s) P(S_{n−k} = n − k)/P(S_n = n − 1)`, since `s.degrees` sums to `k − 1` (JF, (5.3)).

The rotation goes from the tree word to the conditioned numbers, not back: an independent
uniform rotation of the conditioned numbers has their own law again, which for `n ≥ 2` is not the
law of the tree word (the tree word starts with the root degree, which is at least `1`, while by
exchangeability the first conditioned number is `0` with positive probability). At `n = 1` both
are the word `[0]`. By linearity the same holds for `fringeSum` with any bounded `f`.

**Checks.**

- `k = n`: the count is `1` exactly when `T_n = s`, and the identity reads
  `P(T_n = s) = n P(T = s) / P(S_n = n − 1) = P(T = s)/P(|T| = n)` by 3.5.
- Geometric offspring with `p = ½`, `n = 3`, `s = leaf`: the uniform tree of size `3` has
  `1.5` leaves on average, and the formula gives `3 · (3/16)/(3/16) · ½ = 1.5`.
- `k > n`: the count is `0`, and `n − k` would be truncated to `0`; the statement assumes `k ≤ n`.
- Geometric offspring, `n = 2`: the conditioned numbers are uniform on `[1, 0]` and `[0, 1]`, and
  so is any independent uniform rotation of them, while the tree word is `[1, 0]` with
  probability `1`. The tree word is the Vervaat rotation of the conditioned numbers, not a uniform
  rotation of them.

*Needs:* 2.1, 2.5, 3.5, 4.2; Tau Ceti `Measure.convolutionPower`.

### 4.7 Occupation frequencies of conditioned offspring numbers

Let `ν` be critical with `ν ≠ δ_1` and span `d`, let `ξ_1, ξ_2, …` be independent of law `ν`, let
`S_n = ξ_1 + ⋯ + ξ_n`, and let `n ≡ 1 (mod d)` be large, so that `P(S_n = n − 1) > 0` (4.2 and
3.5). Given `S_n = n − 1`, the vector `(ξ_1, …, ξ_n)` is J's balls-in-boxes allocation `B_{n−1,n}`
(J, (13.24), p. 57). This item states the steps of J, §13, pp. 52–61, that the general route of 5.4
uses. No step assumes a finite variance of `ν`, which is why the route passes through truncated
and tilted laws.

- *(a) Local limit theorem for triangular arrays* (J, Lemma 13.1, p. 52; proved here, J's route,
  pp. 52–53). Here the span is the **lattice span**: the largest `d ≥ 1` dividing `i − j` for all
  `i, j` in the support (J, (3.2), p. 7, and p. 52). It is not the gcd of the support values in
  general: the law uniform on `{1, 3}` has lattice span `2` and values with gcd `1`. When `0` is in
  the support the two agree (J, (3.3), p. 7), so for the offspring laws, tilts and truncations to
  which (a) is applied below, all of which charge `0`, the lattice span is `offspringSpan`. Let
  `ξ^(n) → ξ` in distribution be integer valued, with `ξ` nondegenerate of lattice span `d` and
  finite variance `σ² > 0`, `sup_n E|ξ^(n)|³ < ∞`, and `d` dividing `ξ` and every `ξ^(n)`. Let
  `m(n)` be multiples of `d` with `E ξ^(n) = m(n)/n`, and let `S^(n)_n` be a sum of `n` independent
  copies of `ξ^(n)`. Then `P(S^(n)_n = m(n)) = (d + o(1))/√(2πσ²n)`. Route: reduce to `d = 1`; write
  the probability by Fourier inversion with Mathlib's `charFun` (J, (13.2)); the bounded third
  moments give the expansion (13.3) uniformly in `n`, and the variances converge by uniform
  integrability; span `1` gives the bound (13.7) away from `0`; dominated convergence concludes.
- *(b) Subexponential lower bound*, `eventually_exp_neg_le_convolutionPower`: for every `ε > 0`,
  `P(S_n = n − 1) ≥ e^(−εn)` for all large `n ≡ 1 (mod d)` (J, Lemmas 13.3 and 13.4, pp. 54–56,
  with `λ = 1`). Let `ρ ≥ 1` be the radius of convergence of the generating function `Φ` of `ν`.
  If `ρ > 1` (J, Lemma 13.3): let `τ_n` solve `Ψ(τ_n) = (n − 1)/n` (4.3), so `τ_n → 1`. The laws
  `tiltedLaw ν τ_n` have span `d`, mean `(n − 1)/n`, converge to `ν`, and have bounded third
  moments because `τ_n ≤ τ_* < ρ`; and `ν` has a finite variance because `ρ > 1`. So (a) applies.
  The tilt identity for words, `∑_{x ∈ ℕ^n, ∑ x = m} ∏ a b^(x_i) w(x_i) = a^n b^m ∑_{x ∈ ℕ^n, ∑ x = m}
  ∏ w(x_i)` (J, (10.9), p. 33, proved as in 4.1), turns it into
  `P(S_n = n − 1) = τ_n^(−(n−1)) Φ(τ_n)^n (d + o(1))/√(2πσ²n) = e^(o(n))`. If `ρ = 1` (J, Lemma 13.4):
  truncate `ν` to `w^(K)_k = p_k 1{k ≤ K}`, with `K` so large that `w^(K)` has span `d` and charges
  some `k ≥ 2`. Its generating function `Φ_K` is a polynomial, and some `τ_K` has `Ψ_K(τ_K) = 1`.
  The case `ρ > 1` applies to the finitely supported critical law `tiltedLaw w^(K) τ_K`. Since
  `w^(K) ≤ ν` termwise, `P(S_n = n − 1) ≥ τ_K^(−(n−1)) Φ_K(τ_K)^n e^(o(n))` (J, (13.17)). Finally
  `τ_K → 1` and `liminf_K Φ_K(τ_K) ≥ 1` (J, p. 56), so for each `ε` some `K` gives `e^(−2εn)`.
- *(c) Occupation frequencies*: let `N_k(n)` be the number of `i ≤ n` with `ξ_i = k`. For every `k`
  and `ε > 0`, `P(|N_k(n) − n p_k| > εn | S_n = n − 1) → 0` along `n ≡ 1 (mod d)` (J, Theorem 10.4,
  p. 33, case (a) of its proof, p. 57, with `λ = 1`, `τ = 1` and `π = ν`). Route: without the
  conditioning, `N_k(n)` is a sum of `n` independent indicators of mean `p_k`, so
  `P(|N_k(n) − n p_k| > εn) ≤ 2 e^(−2ε²n)` by Hoeffding's inequality (J, (13.23), uses Chernoff's
  bound); dividing by `P(S_n = n − 1) ≥ e^(−ε²n)` from (b) gives the claim.
- *(d) The first conditioned numbers*, `tendsto_cond_offspring_prefix`: for every `ℓ` and
  `y_1, …, y_ℓ`, `P(ξ_1 = y_1, …, ξ_ℓ = y_ℓ | S_n = n − 1) → ∏ p_{y_i}` as `n → ∞` along
  `n ≡ 1 (mod d)` (J, Theorem 10.7, p. 35, with `λ = 1`; proof p. 61). Route: the conditioned law
  gives mass `1_{∑ x_i = n − 1} ∏ p_{x_i}/P(S_n = n − 1)` to `x ∈ ℕ^n`, so it is exchangeable. Given the occupation numbers,
  the vector is a uniform arrangement, and the conditional probability is
  `∏_{i ≤ ℓ} (N_{y_i}(n) − c_i)/(n − i + 1)`, where `c_i` is the number of `j < i` with `y_j = y_i`
  (J, (13.43)). By (c) this tends to `∏ p_{y_i}` in probability; it is at most `1`, so dominated
  convergence concludes.

**Checks.**

- Geometric offspring with `p = ½`: given `S_n = n − 1`, the word is uniform among the
  `C(2n − 2, n − 1)` words of length `n` and sum `n − 1`, and
  `P(ξ_1 = 0 | S_n = n − 1) = C(2n − 3, n − 2)/C(2n − 2, n − 1) = ½ = p_0` for every `n ≥ 2`.
- The infinite-variance law of 5.4's Checks satisfies (b)–(d), while (a) does not apply to it
  directly (`σ² = ∞`). This is why (b) passes through the truncations, whose tilts have finite
  support.
- Criticality is needed: for `ν = ½ δ_0 + ½ δ_1` (mean `½`), `P(S_n = n − 1) = n 2^(−n)` is
  exponentially small, exactly one of the conditioned numbers is `0`, and
  `P(ξ_1 = 0 | S_n = n − 1) = 1/n → 0 ≠ ½`.

*Needs:* 3.5, 4.1, 4.2, 4.3; Mathlib `charFun`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`,
`ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`, `Measure.infinitePi`,
`ProbabilityTheory.cond`.

### Examples

- Uniform plane trees (4.4) with `σ² = 2`; uniform full binary trees, `ν = ½ δ_0 + ½ δ_2`, with
  `σ² = 1` and span `2`; Poisson trees of mean `1` (4.3), with `σ² = 1`. Labelling the vertices of
  the Poisson tree conditioned to have `n` vertices uniformly by `1, …, n` and forgetting the
  order of the children gives the uniform rooted labelled (Cayley) tree with `n` vertices (J,
  Example 9.2, pp. 26–27): an unordered labelled tree with `k_v` children at `v` comes from
  `∏_v k_v!` ordered labelled trees, which cancels the Poisson weights `∏_v 1/k_v!`.

### Dependencies

Layer 4 uses Layers 1–3, PopulationDynamics 1.1, LocalLimitTheorems 1.4 and 1.5 (for 4.5 only), Tau
Ceti's convolution powers and Poisson tilts, and Mathlib's geometric law, exponential tilts,
characteristic functions and Hoeffding inequality. Inside the layer: 4.2 uses 4.1; 4.3, 4.4 and 4.6
use 4.2; 4.5 uses 4.2; 4.7 uses 4.1, 4.2 and 4.3.

## Layer 5: local limits

### 5.1 Kesten's tree

For an offspring law with mean `m ∈ (0, ∞)`, define `spineStepLaw ν`, the law on pairs `(k, j)`
with mass `p_k/m` for `1 ≤ j ≤ k` (a size-biased number `k` of children, mass `k p_k/m`, and a
uniform position `j` of the next spine vertex); `spineAddress s n = [j_0, …, j_{n−1}]`;
`spinalDegrees s f`, which gives the spine vertex at depth `n` the number of children `k_n` and every
other address the value of an independent offspring field `f`; and `kestenLaw ν`, the image of the
product of the spine steps and of the offspring field under `prune ∘ spinalDegrees` (AD, Definition
2.10, p. 11; J, §5, construction (T1), p. 13, for `m = 1`, and Remark 5.7 with (5.9)–(5.11), p. 16,
for every `m ∈ (0, ∞)`; LP, §12.1, p. 415). The marked spine and the tree law are owned here;
the size-biased BGW process of generation sizes alone is not treated here (Scope). Prove:

- `map_fst_spineStepLaw`: the first marginal of `spineStepLaw ν` is Tau Ceti's weighted law
  `ν.weighted (fun k ↦ k)`, with mass `k p_k/m` at `k`; given `k`, the position `j` is uniform on
  `{1, …, k}`. The weighted-law API of StandardDistributions 7.12 (`Measure.weighted`) therefore
  applies to the spine. For Poisson offspring of mean `c > 0`, the spine has `1 + Poisson(c)`
  children (Tau Ceti `weighted_poissonMeasure`);
- `kestenLaw_truncate` (size biasing): for a tree `t` of height at most `h`,
  `P(truncate h T* = t) = Z_h(t) m^(−h) P(truncate h T = t)` (AD, Lemma 2.11, p. 11; LP, (12.2),
  p. 415; J, (5.11), p. 16); with the spine marked, `P(truncate h T* = t, the spine passes through
  v) = m^(−h) P(truncate h T = t)` for each `v` of depth `h`;
- the grafting form: for a finite tree `t`, a leaf `x` of `t` and the set `T(t, x)` of trees
  obtained by grafting a tree on `x`, `P(T* ∈ T(t, x)) = m^(−|x|) P(T ∈ T(t, x))` (AD, Lemma 3.2,
  p. 15);
- for `m ≤ 1`, `T*` has almost surely exactly one infinite line of descent, the spine (AD, p. 11;
  J, p. 13);
- `lintegral_generationSize_kestenLaw`: for `m = 1`, `E Z_k(T*) = 1 + k σ²` in `[0, ∞]` with the
  extended variance `σ² = eVar[fun j ↦ (j : ℝ); ν]` (J, (5.7), p. 15). Route (proved here): the
  spine vertex at depth `i < k` has `ξ̂_i − 1` children off the spine, each the root of a BGW tree
  contributing mean `1` at depth `k`, and `E ξ̂ − 1 = E ξ² − 1 = σ²` in `[0, ∞]`;
- the spine decomposition: the subtrees hanging off the spine are independent BGW trees, and at a
  spine vertex with `k` children the numbers to the left and to the right of the spine are `j − 1`
  and `k − j` (J, p. 13).

**Checks.**

- `ν = δ_1`: `kestenLaw ν` is the ray, and so is `bgwLaw ν`.
- Geometric offspring with `p = ½`: at a spine vertex the numbers of children left and right of the
  spine are independent geometric with parameter `½` (J, Example 9.1, (9.5), p. 26).
- Giving the spine vertices the law `ν` instead of the size-biased law: for critical `ν ≠ δ_1` the
  spine would end with probability `ν{0} > 0` at each step, and the tree would be finite almost
  surely.
- `m = ∞` or `m = 0`: `spineStepLaw ν` is not a probability measure and `kestenLaw ν` is the junk
  value `0`; the statements assume `0 < m < ∞`.
- The critical law `p_k = c k^(−5/2)` of 5.4's Checks has `E ξ² = ∞`, so `E Z_1(T*) = ∞`. The
  real variance would give `1 + 1 · 0 = 1` here (`variance_of_not_memLp`), which is why the
  statement uses `eVar`. For geometric offspring with `p = ½`, `σ² = 2` and `E Z_1(T*) = 3`
  (J, Example 9.1, p. 26).

*Needs:* 1.3, 1.4, 3.1; PopulationDynamics 1.1 (`offspringMean`); Mathlib `Measure.infinitePi`,
`Measure.prod`, `Measure.sum`, `evariance`; Tau Ceti `Measure.weighted`, `weighted_poissonMeasure`.

### 5.2 Convergence in distribution through truncations

Prove `tendsto_integral_iff_truncate`: probability measures `μ_n` on `LocallyFiniteTree` converge in
distribution to a probability measure `μ` exactly when
`μ_n {truncate h = t} → μ {truncate h = t}` for every `h` and every finite tree `t` (AD, (21) and
(22), p. 15; J, Remark 6.4, (6.9), p. 19). Route: the truncation cylinders are open and closed
(1.4), so their indicators are bounded continuous, which gives one direction. Conversely, two
cylinders are disjoint or nested (the metric is an ultrametric), every open set is a countable
disjoint union of cylinders, so `liminf μ_n(G) ≥ μ(G)` for open `G` by Fatou's lemma for sums, and
Mathlib's `tendsto_of_forall_isOpen_le_liminf` concludes. Prove also AD's criterion for laws carried
by finite trees and trees with one infinite spine: convergence holds as soon as `μ_n {t} → μ {t}`
for every finite `t` and `liminf μ_n (T(t, x)) ≥ μ (T(t, x))` for every finite `t` and leaf `x`
(AD, Proposition 3.3, p. 16, with the π-system of Lemma 3.4, p. 16).

**Checks.**

- `μ_n` the point mass at the path with `n` vertices, `μ` the point mass at the ray: the cylinder
  probabilities converge, and so do the laws (1.4).
- Point masses at the stars `S_n`: every cylinder probability at height `1` tends to `0`, and no
  limit exists in `LocallyFiniteTree` (mass escapes); the criterion assumes the limit `μ` is a
  probability measure on `LocallyFiniteTree`.

*Needs:* 1.4; Mathlib `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`,
`tendsto_of_forall_isOpen_le_liminf`.

### 5.3 Kesten's theorem

Prove `tendsto_integral_cond_survival`: for a critical offspring law with `ν ≠ δ_1`, the BGW tree
conditioned on `{Z_n > 0}` converges in distribution to Kesten's tree as `n → ∞`. Kesten states the
cylinder limit `P(T_[k] = t | Z_n ≠ 0) → #t_k P(T_[k] = t)` and its extension to a probability
measure for a critical, nondegenerate process with mean one and no further moment assumption (K,
(1.13), p. 429, and Lemma (1.14) with (1.15), p. 430); the variance hypothesis (1.17) of K enters
only his later random-walk theorems. Prove `tendsto_integral_cond_survival_of_subcritical`, the
same convergence for subcritical laws with `0 < m < 1` (AD, Theorem 3.1, p. 15, which covers
critical and subcritical laws). Route (proved here): by 5.2 it suffices to show convergence of
`P(truncate h T = t | Z_n > 0)`. For `n > h`, by the generation form of 3.2 this is
`P(truncate h T = t) (1 − (1 − q_{n−h})^{Z_h(t)}) / q_n` with `q_n = P(Z_n > 0)`, which is positive
since `m > 0` and tends to `0` (PopulationDynamics 1.4). With `f` the generating function,
`q_{n+1} = 1 − f(1 − q_n)`, and `(1 − f(1 − x))/x → m` as `x ↓ 0` because the derivative of `f`
increases to `m` at `1` (PopulationDynamics 1.1); so `q_{n−h}/q_n → m^(−h)` and the limit is
`Z_h(t) m^(−h) P(truncate h T = t)`, which is `P(truncate h T* = t)` by 5.1.

**Checks.**

- `ν = ½ δ_0 + ½ δ_2`, `h = 1`: under the conditioning the root has two children with probability
  tending to `1`, which is `P(rootDegree T* = 2) = 2 · ½ / 1 = 1`.
- A supercritical law where the limits differ: `ν = ½ δ_1 + ½ δ_2`, `m = 3/2`. There is no
  extinction, so `P(Z_n > 0) = 1`, the conditioned law is `bgwLaw ν` itself, and the root has one
  child with probability `½`. Under Kesten's tree it has one child with probability
  `1 · ½ / (3/2) = ⅓`. The statements assume `m ≤ 1`. (For `ν = δ_2` the three laws coincide,
  so that law is no negative control.)

*Needs:* 3.2, 3.3, 5.1, 5.2; PopulationDynamics 1.1, 1.2, 1.4.

### 5.4 Local limit of size-conditioned critical trees

Prove `tendsto_integral_sizeConditionedLaw`: for a critical offspring law with `ν ≠ δ_1` and span
`d`, `sizeConditionedLaw ν (d j + 1)`, transported by `toLocallyFinite`, converges in distribution
to `kestenLaw ν` as `j → ∞` (AD, Corollary 3.21, p. 23; J, Theorem 7.1, p. 20). No moment beyond the
mean is assumed. Two routes, both to be written out:

- *Finite variance* (AD, Theorem 3.7 (iii), p. 18, with the size functional, which has the
  additivity property `|t ⊛_x t'| = |t'| + |t| − 1`, p. 23). By 3.4 and the grafting formula
  `P(T = t ⊛_x t') = P(T = t) P(T = t')/p_0` (AD, (23), p. 15),
  `P(T_n ∈ T(t, x)) = P(T ∈ T(t, x)) P(|T| = n − |t| + 1)/P(|T| = n)`; by 4.5 the ratio tends to `1`
  along `n ≡ 1 (mod d)` when `|t| − 1` is a multiple of `d` (and the event is empty otherwise), so by
  5.1 the limit is `P(T* ∈ T(t, x))`; finite trees have limit probability `0 = P(T* = t)`; AD's
  criterion in 5.2 concludes.
- *General critical laws* (J, §15, case (a) of the proof of Theorem 7.1, the case of finite
  degrees, pp. 67–69; the whole proof is pp. 67–71), in three steps. By 5.2 it suffices to treat the
  cylinders `{truncate h T = t}` for `t` of height at most `h`.
  - *Height zero.* `{truncate 0 T = t}` is the whole space when `t = leaf` and empty otherwise,
    under every law; there is nothing to prove.
  - *Cylinder formula* (J, Lemma 14.9, p. 65; proved here from the cycle lemma 2.4, as in J). Let
    `h ≥ 1`, let `v_1, …, v_ℓ` be the vertices of `t` of depth less than `h` in depth-first order,
    and let `d_i = k_{v_i}(t)` and `D = d_1 + ⋯ + d_ℓ`. These vertices form a subtree `t′` of `t`
    with the same root, whose degrees are at most the `d_i`. The cylinder is the event that `v_i`
    has `d_i` children for every `i`. Let `r = Z_h(t) = D + 1 − ℓ`, the number of vertices of `t`
    at depth `h` (`t` has `1 + D` vertices, `ℓ` of them at depth less than `h`); it is written
    with the addition first, since `D − ℓ + 1` in truncated subtraction is `1` when `D + 1 = ℓ`.
    Let `n > ℓ`. If `r = 0`, the cylinder forces `T_n = t`, which has `ℓ < n` vertices, so its
    probability is `0`. If `r ≥ 1`, its probability under `T_n` is `r n/(n − ℓ)` times the
    probability that the first `ℓ` of `n` offspring numbers conditioned on adding up to `n − 1`
    are `d_1, …, d_ℓ`. Route for `r ≥ 1`: list the vertices of `t′` first and the others after
    them in depth-first order. The cycle lemma 2.4 (which assumes `r ≥ 1`), with this `r`
    applied to the last `n − ℓ` letters, counts the rotations of those letters that give a tree
    containing `t′` with these degrees.
  - *Limit.* By 4.7 (d), the conditioned numbers converge jointly to independent ones of law `ν`.
    This step needs no variance, through the truncations and tilts of 4.7 (b). So the cylinder
    probability tends to `r ∏ p_{d_i}`, also when `r = 0`. Since `r = Z_h(t)`, this is
    `P(truncate h T* = t)` by 5.1, and 5.2 concludes.

**Checks.**

- Geometric offspring with `p = ½`: the uniform plane tree with `n` vertices has root degree law
  converging to `k 2^(−k−1)`, the size-biased geometric law (J, (9.4), p. 26).
- A critical law with infinite variance, `p_k = c k^(−5/2)` for `k ≥ 2` with `p_1` and `p_0`
  chosen to make the mean `1`: the theorem applies; 4.5 does not.
- `ν = δ_1`: no finite tree has positive probability, the conditioned laws are `0`, and the
  hypothesis excludes it.
- A subcritical law with `p_k > 0` for some `k ≥ 2` and a critical tilt (4.3) has the same
  conditioned trees as that tilt, so the theorem applies to the tilt. When such a law has no
  critical tilt, the limit has a vertex of infinite degree (J, Theorem 7.1 (ii), p. 20, under
  `p_0 > 0` and `p_k > 0` for some `k ≥ 2`) and lies outside `LocallyFiniteTree`. This is why only
  critical laws are stated. J's branching hypothesis matters: `ν = ½ δ_0 + ½ δ_1` has no critical
  tilt (`Ψ(t) = t/(1 + t) < 1`), yet its trees with `n` vertices are the paths, which converge to
  the ray.
- The cylinder formula needs `h ≥ 1` and `n > ℓ`: at `h = 0` there are no vertices of depth less
  than `h`, and `t′` is empty, not a tree.
- `ν = ½ δ_0 + ½ δ_2`, `h = 1`, `t = leaf`, `n = 3`: `ℓ = 1`, `D = 0` and `r = 0`. The cylinder is
  `{T = leaf}`, of probability `0` under `T_3`. In truncated subtraction `D − ℓ + 1 = 1`, and the
  formula would give `1 · 3/2 · P(ξ_1 = 0 | S_3 = 2) = 3/2 · 2/3 = 1`.

*Needs:* 2.1, 2.4, 3.4, 4.2, 4.5, 4.7, 5.1, 5.2; Mathlib `ProbabilityTheory.cond`.

### 5.5 The ratio limit for the size

Prove `tendsto_bgwLaw_vertexCount_ratio`: for a critical offspring law with `ν ≠ δ_1` and span `d`,
`P(|T| = n + d)/P(|T| = n) → 1` along `n ≡ 1 (mod d)` (AD, Lemma 3.20, p. 23, stated there for
windows of length `d` and proved for `d = 1`). Route: from 5.4, as in AD, Remark 3.8, p. 19, which
uses the group generated by the shifts of positive probability.

- *One shift per supported degree.* For `k ≥ 1` with `p_k > 0`, let `t_k` be the root with `k` leaf
  children and `x` its first leaf. Then `P(T ∈ T(t_k, x)) = p_k p_0^(k−1) > 0`, since `p_0 > 0` for
  a critical law other than `δ_1`. The set `T(t_k, x)` is open and closed (AD, p. 15), so 5.4 gives
  `P(T_n ∈ T(t_k, x)) → P(T* ∈ T(t_k, x)) = P(T ∈ T(t_k, x))` (AD, Lemma 3.2, (25), p. 15, with
  `m = 1`). By 3.4 and AD, (23), p. 15, `P(T_n ∈ T(t_k, x)) = P(T ∈ T(t_k, x)) P(|T| = n − k)/P(|T| = n)`,
  so `P(|T| = n − k)/P(|T| = n) → 1` along `n ≡ 1 (mod d)`.
- *Bézout.* The supported degrees `k ≥ 1` generate `dℤ`, so finitely many of them have greatest
  common divisor `d`, and `d = A − B` with `A` and `B` sums of such degrees. Going down from `n + d`
  by the summands of `A`, and from `n` by those of `B`, both chains end at `n − B`. Every size on
  the way is `≡ 1 (mod d)` and has positive probability for large `n` (4.2). So
  `P(|T| = n + d)/P(|T| = n)` is a quotient of two finite products of single-shift ratios, each
  tending to `1`.

Under a finite variance the theorem also follows directly from 4.5. AD, Lemma 3.23 and Remark
3.24, p. 24, derive it instead from the strong ratio limit theorem for random walks; that route is
not used here.

**Checks.**

- Geometric offspring with `p = ½`: `P(|T| = n + 1)/P(|T| = n) = catalan n/(4 catalan (n − 1))`,
  which tends to `1`.
- `ν = ½ δ_0 + ½ δ_2` (`d = 2`): the ratio with step `1` is `0/x` or `x/0` at every `n`; the
  statement takes steps of `d`.
- A graft of shift exactly `d` may have probability `0`: `p_0 = 3/5`, `p_2 = p_3 = 1/5` is critical
  with span `1`, but the only tree with two vertices has a root with one child, and `p_1 = 0`. The
  shifts `2` and `3` have positive probability, and `1 = 3 − 2`.

*Needs:* 1.4, 3.4, 4.2, 4.5, 5.1, 5.4.

### Examples

- The uniform plane tree converges locally to the tree whose spine vertices have independent
  geometric numbers of children on each side (J, Example 9.1, p. 26).
- Poisson offspring of mean `1`: the Poisson BGW tree conditioned to have `n` vertices, a law on
  ordered unlabelled trees transported to `LocallyFiniteTree`, converges locally to Grimmett's
  tree, which is Kesten's tree of `Poisson(1)`. It is the spine, with `1 + Poisson(1)` children at
  each spine vertex (`map_fst_spineStepLaw` and Tau Ceti `weighted_poissonMeasure`), and
  independent Poisson BGW trees attached (J, construction (T1), p. 13, and Remark 5.2, p. 14).
  The uniform rooted labelled Cayley tree is this conditioned tree with uniform labels and the
  order of children forgotten (Layer 4, Examples). A local limit of the unordered labelled tree
  itself would live on unordered trees, and is not stated here.

### Dependencies

Layer 5 uses Layers 1, 3 and 4, PopulationDynamics 1.1, 1.2 and 1.4, Tau Ceti's weighted laws, and
Mathlib's weak convergence of probability measures. Inside the layer: 5.3 uses 5.1 and 5.2; 5.4
uses 5.1, 5.2 and 4.7; 5.5 uses 5.1 and 5.4.

## Downstream consumers

Roadmaps on scaling limits of conditioned trees (contour and height processes, real trees, the
Brownian continuum random tree), on planar maps and their bijections with labelled trees, and on
percolation and random walks on BGW trees would build on Layers 1–4 and on 5.1.

## Scope and ownership

This roadmap owns every target of Layers 1–5 and the definitions declared in `Suggested.lean`:
finite and locally finite plane trees with their addresses, the local topology and the bridges of
1.2; the discrete codings of trees and forests, the cycle lemma, the discrete Vervaat transform and
the enumeration; the BGW law, its branching property, its uniqueness and its bridge to the
BGW process of PopulationDynamics; the tree and forest forms of the formulas of Kemperman and Dwass;
simply generated and size-conditioned trees, with the triangular-array local limit theorem and the
occupation frequencies of 4.7; Kesten's tree, marked and unmarked, and the local limits.

Stated elsewhere and used here:

- PopulationDynamics (Layer 1) owns the BGW process of generation sizes: `gwKernel`,
  `offspringMean`, `IsGaltonWatson`, `extinctionProb`, and the theorems on extinction
  (`isLeast_extinctionProb`, `extinctionProb_eq_one_iff`). 3.3 identifies the generation sizes of
  the BGW tree with that process and consumes the extinction theorems; nothing about generation
  sizes alone is restated.
- BranchingProcessesAndRandomGraphs (Layer 1) owns the hitting-time theorem for walks with steps at
  least `−1` (1.1), the law of the total progeny of a BGW process (1.2), with its definition
  `totalProgeny` and Borel's law in its Checks, and the duality principle (1.3). 3.5 states their
  tree and forest forms as consequences through 3.3, 3.4 and 2.1, and does not reprove the
  identities.
- LocalLimitTheorems (Layer 1) owns maximal span one (1.1) and Gnedenko's lattice local limit
  theorem for one law (1.4, 1.5); 4.5 applies them. The local limit theorem for triangular arrays
  (J, Lemma 13.1) is not among its items and is owned here, in 4.7 (a).
- CombinatoricsOfWords (4.1) owns rotations of words and primitive words; 2.4 uses them.
- RungeKuttaOrderTheoryAndBSeries (2.1) owns `OrderedTree` and the unordered `ButcherTree`; 1.2
  bridges to `OrderedTree` and states no theory of it.
- WellQuasiOrdersAndKruskal (1.1) owns the labelled plane trees `PlaneTree α`, their size, and the
  general nested induction principle for plane trees, in which the hypothesis for `node a ts` may
  use every member of `ts`. This roadmap uses its `α = Unit` case through the equivalence of 1.2
  and does not restate it.
- StandardDistributions owns exponential tilting (7.8, through Mathlib's `Measure.tilted`) and
  weighted and size-biased laws (7.12, through Tau Ceti's `Measure.weighted`). 4.3 identifies
  `tiltedLaw` with a tilt (`tiltedLaw_eq_tilted`), and 5.1 identifies the spine step with a
  weighted law (`map_fst_spineStepLaw`).
- Mathlib owns product measures, conditioned measures, Polish spaces, weak convergence of
  probability measures, Catalan numbers, Dyck words, the geometric and Poisson laws, exponential
  tilts, extended variances, characteristic functions and Hoeffding's inequality; Tau Ceti owns
  convolution powers, weighted laws, the size-biased Poisson law and the path laws of Markov
  chains.

Not treated here: generation sizes alone (the Kesten–Stigum theorem, Kolmogorov's estimate, Yaglom's
law, the Seneta–Heyde norming, and the size-biased BGW process of generation sizes, whose path law
reweights that of the process by `Z_n/m^n`, KestenStigumAndCriticalBranching 2.3), which belong to
the BGW process and not to the tree and are treated in KestenStigumAndCriticalBranching;
scaling limits of conditioned trees, real trees, the Brownian continuum random tree and
Gromov–Hausdorff–Prokhorov distances; stable trees, the height process of Duquesne and Le Gall and
looptrees; local limits of size-conditioned subcritical or supercritical trees, condensation, and
conditionings other than on the size and on survival (on the number of leaves, the height, the
maximal degree); multitype trees and branching random walks; unordered and labelled trees beyond the
bridges of 1.2; random walks on trees and percolation on trees. FreeProbability (2.1) owns the
bijection between plane trees and noncrossing partitions; 1.2 compares its plane trees with
`PlaneTree` and uses nothing from it.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.infinitePi` and `Measure.infinitePi_map_restrict` (its restriction to a
  finite set of coordinates is `Measure.pi`) (`Mathlib/Probability/ProductMeasure.lean`);
  `MeasureTheory.Measure.pi`, `Measure.sum`, `Measure.dirac`, `Measure.prod`.
- `ProbabilityTheory.cond`, notation `μ[|s]` (`Mathlib/Probability/ConditionalProbability.lean`);
  `MeasureTheory.ext_of_generate_finite` (finite measures equal on a generating π-system and in
  total mass are equal) (`Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean`).
- `MeasureTheory.ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`
  (`Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`) and
  `MeasureTheory.tendsto_of_forall_isOpen_le_liminf` (for probability measures, `liminf` on open
  sets implies convergence) (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`).
- `IsClosed.polishSpace` (`Mathlib/Topology/MetricSpace/Polish.lean`), `PolishSpace`, `BorelSpace`.
- `ProbabilityTheory.geometricMeasure`, `geometricMeasure_singleton` (mass `(1 − p)^k p` at `k`
  for `p ≠ 0`) (`Mathlib/Probability/Distributions/Geometric.lean`);
  `ProbabilityTheory.poissonMeasure` (`Mathlib/Probability/Distributions/Poisson/Basic.lean`);
  `MeasureTheory.MemLp`.
- `ProbabilityTheory.variance`, `ProbabilityTheory.evariance` (notation `eVar[X; μ]`, valued in
  `[0, ∞]`), `ProbabilityTheory.ofReal_variance` (the two agree under `MemLp X 2`) and
  `ProbabilityTheory.variance_of_not_memLp` (the real variance is `0` otherwise)
  (`Mathlib/Probability/Moments/Variance.lean`).
- `MeasureTheory.Measure.tilted` (density `e^f / ∫ e^f dμ`) (`Mathlib/MeasureTheory/Measure/Tilted.lean`).
- `MeasureTheory.charFun` (`Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`);
  `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Hoeffding's lemma) and
  `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (Hoeffding's inequality)
  (`Mathlib/Probability/Moments/SubGaussian.lean`).
- `catalan`, `catalan_eq_centralBinom_div` (`Mathlib/Combinatorics/Enumerative/Catalan/Basic.lean`);
  `DyckStep`, `DyckWord`, `DyckWord.semilength`, `DyckWord.nest`, `DyckWord.insidePart`,
  `DyckWord.outsidePart`, `DyckWord.semilength_insidePart_lt`, `DyckWord.semilength_outsidePart_lt`,
  `DyckWord.card_dyckWord_semilength_eq_catalan`
  (`Mathlib/Combinatorics/Enumerative/DyckWord.lean`); `Nat.choose`, `Nat.card`, `Nat.ModEq`;
  `List.rotate` (`Mathlib/Data/List/Rotate.lean`), `List.idxOf`, `List.reverse`, `List.Perm`;
`Set.encard`, `Set.ncard`;
  `continuous_finsetSum` (`Mathlib/Topology/Algebra/Monoid.lean`), `ContinuousMap`,
  `unitInterval`.

### From Tau Ceti

- `MeasureTheory.Measure.convolutionPower` and `Measure.convolutionPower_add`
  (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`);
  `MeasureTheory.Measure.hasLaw_sum_pi_convolutionPower`
  (`TauCeti/Probability/Independence/ConvolutionPower.lean`): the law of a sum of `n` independent
  variables of law `μ` is `μ.convolutionPower n`.
- `TauCeti.Probability.markovChainLaw`, `MeasureTheory.Measure.markovChainLaw_prefixLaw_singleton`
  (the probability of a finite path is the product of the transition weights) and
  `TauCeti.Probability.hasLaw_markovChainLaw_iff_prefixLaw_singleton` (on a countable state space a
  process has the path law of the chain exactly when its finite paths have these probabilities)
  (`TauCeti/Probability/Process/MarkovChain.lean`).
- `MeasureTheory.Measure.weighted` (`μ.weighted w = (∫⁻ w dμ)⁻¹ • μ.withDensity w`, a probability
  measure when `0 < ∫⁻ w dμ < ∞`) and `MeasureTheory.Measure.isProbabilityMeasure_weighted`
  (`TauCeti/MeasureTheory/Measure/Weighted.lean`).
- `TauCeti.Probability.poissonMeasure_tilted_mul` (`(poissonMeasure r).tilted (n ↦ t n)` is
  `poissonMeasure (r eᵗ)`) (`TauCeti/Probability/Distributions/Tilted.lean`) and
  `TauCeti.Probability.weighted_poissonMeasure` (for `r ≠ 0`, the size-biased Poisson law is
  `(poissonMeasure r).map Nat.succ`) (`TauCeti/Probability/Distributions/Poisson/SizeBias.lean`).

### From TauCetiRoadmap.StandardDistributions

- 7.8: exponential tilting is Mathlib's `Measure.tilted`, with its API listed there; 4.3 uses it
  through `tiltedLaw_eq_tilted`.
- 7.12: weighted and size-biased laws are Tau Ceti's `Measure.weighted`, with its API listed there;
  5.1 uses it through `map_fst_spineStepLaw`.

### From TauCetiRoadmap.PopulationDynamics

Imported from its `Suggested.lean` (namespace `TauCetiRoadmap.PopulationDynamics`).

- 1.1: `gwKernel ν` (from `n` individuals, the `n`-fold convolution power of `ν`) and
  `offspringMean ν = ∫⁻ k, k ∂ν`.
- 1.2: `IsGaltonWatson ν Z μ`: the path map of `Z` has law
  `markovChainLaw (Measure.dirac 1) (gwKernel ν)` under `μ`.
- 1.4: `extinctionProb ν`, `isLeast_extinctionProb` (least fixed point of the generating function
  in `[0, 1]`) and `extinctionProb_eq_one_iff` (`= 1` exactly when `offspringMean ν ≤ 1` and
  `ν {1} ≠ 1`).

### From TauCetiRoadmap.BranchingProcessesAndRandomGraphs

- 1.1: `natCast_mul_measure_firstHit_eq`: for independent identically distributed integer steps
  `Y_i ≥ −1` and `S_s = k + Y_0 + ⋯ + Y_{s−1}`,
  `t · P(S_s > 0 for s < t, S_t = 0) = k · P(S_t = 0)`.
- 1.2: `totalProgeny x = ∑' n, (x n : ℕ∞)` and
  `IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`: `k · P(totalProgeny Z = k) = ν^{*k}{k − 1}`
  for `k ≥ 1`.

### From TauCetiRoadmap.LocalLimitTheorems

- 1.1: `HasMaximalSpanOne μ`.
- 1.4: `localLimit_lattice` (integer summands of maximal span one, uniformly in `k`,
  `√n P(S_n = k) − gaussianPDFReal 0 σ² ((k − n m)/√n) → 0`).
- 1.5: `localLimit_lattice_real` (real summands carried by `b + hℤ` and by no `b' + h'ℤ` with
  `h' > h`: `(√n/h) P(S_n = n b + h k) − gaussianPDFReal 0 σ² ((n b + h k − n m)/√n) → 0`).

### From TauCetiRoadmap.CombinatoricsOfWords

- 4.1: rotations of words, `(tᵐ).rotate i = (t.rotate i)ᵐ`, the unique primitive root of a nonempty
  word, and the pairwise distinctness of the rotations of a primitive word (route steps (a)–(c) of
  4.1, whose headline is `sum_divisors_mul_card_lyndon`).

### From TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries

Imported from its `Suggested.lean` (namespace `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries`).

- 2.1: `OrderedTree`, with `OrderedTree.node (m : ℕ) (child : Fin m → OrderedTree)`, and
  `OrderedTree.order`, the number of vertices.

### From TauCetiRoadmap.WellQuasiOrdersAndKruskal

Not imported: that roadmap is not on `main`, so the statement of 1.2 that uses it is given in the
README only.

- 1.1: `PlaneTree α`, with the single constructor
  `PlaneTree.node : α → List (PlaneTree α) → PlaneTree α`; its size, the number of nodes; and the
  induction principle in which the hypothesis for `node a ts` may use every member of `ts`.

## Prior work

This section is secondary: it records an existing formalization as a cited source and does not
specify the targets above. random-trees-lean (github.com/igor-kortchemski/random-trees-lean), tag
`v1.0.1`, commit `3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0, built against Lean 4.35.0
and a different Mathlib, formalizes much of Layers 1–5 in its own encoding. Finite plane trees are
the W-type `BGW.PlaneTree := WType (fun n : ℕ => Fin n)` (a vertex with `n` children carries a
function from `Fin n` to its subtrees), with the equivalence `BGW.PlaneTree.equivChildren` to
lists of children and addresses whose child indices start at `0`. Locally finite trees are
canonical offspring fields `BGW.LocallyFinite.Tree`, with positive indices. Its names below are
copied from its `docs/RESULT_INDEX.md` or its source; modules marked opt-in are outside its default
import, and none of the cited modules is an `Aux` module.

| Item | Declarations (module) |
| --- | --- |
| 1.1 | `BGW.PlaneTree`, `BGW.PlaneTree.equivChildren`, `BGW.PlaneForest`, `BGW.PlaneTree.induction_on` (`BGW.Tree`); `BGW.PlaneTree.mem_vertices_iff`, `BGW.PlaneTree.nodup_vertices` (`BGW.Tree.Vertices`); `BGW.PlaneTree.size_graft_of_isLeaf` (`BGW.Tree.Fringe`) |
| 1.3 | `BGW.LocallyFinite.Tree` (`BGW.LocallyFinite.Basic`); `BGW.PlaneTree.toLocallyFinite`, `BGW.PlaneTree.equivFiniteVertices`, `BGW.LocallyFinite.truncate` (`BGW.Tree.LocallyFinite`) |
| 1.4 | `BGW.LocallyFinite.instPolishSpaceTree`, `BGW.LocallyFinite.continuous_degree` (`BGW.LocallyFinite.Topology`) |
| 2.1 | `BGW.IsTreeExcursion`, `BGW.PlaneTree.isTreeExcursion_iff_existsUnique` (`BGW.Tree.Excursion`); `BGW.PlaneForest.isForestCode_iff_existsUnique` (`BGW.Tree.ForestCycle`) |
| 2.2 | `BGW.PlaneTree.height_eq_card_recordMin` (`BGW.Tree.Height`) |
| 2.3 | `BGW.PlaneTree.contour`, `BGW.PlaneTree.length_contour_add_one` (`BGW.Tree.Contour`) |
| 2.4, 2.5 | `BGW.exists_unique_rotate_isTreeExcursion`, `BGW.PlaneTree.shiftEquiv` (`BGW.Tree.CycleLemma`); `BGW.ncard_rotate_isForestCode` (`BGW.Tree.ForestCycle`) |
| 3.1, 3.4 | `BGW.LocallyFinite.bienaymeLaw` (`BGW.LocallyFinite.Law`); `BGW.LocallyFinite.bienaymeLaw_toLocallyFinite` (`BGW.LocallyFinite.Atoms`) |
| 3.2 | `BGW.LocallyFinite.IsBienayme`, `BGW.LocallyFinite.isBienayme_bienaymeLaw` (`BGW.LocallyFinite.Branching`); `BGW.LocallyFinite.IsBienayme.unique`, `BGW.LocallyFinite.exists_unique_bienaymeLaw` (`BGW.LocallyFinite.Unique`) |
| 3.3 | `BGW.LocallyFinite.bienaymeLaw_generationHistory_next` (`BGW.LocallyFinite.GenerationProcess`), which states the conditional law of the next generation, not `IsGaltonWatson` |
| 3.5 | `BGW.LocallyFinite.natCast_mul_bienaymeLaw_sizeEvent_eq_pi` (`BGW.LocallyFinite.WalkLaw`); `BGW.natCast_mul_forestWeight_eq_pi` (`BGW.LocallyFinite.ForestWalkLaw`) |
| 4.1, 4.3 | `BGW.PlaneTree.weight_node` (`BGW.Tree.Weight`); `BGW.PlaneTree.weight_tilt` (`BGW.Tree.Tilting`); `BGW.PlaneTree.simplyGeneratedPMF` (`BGW.Tree.SimplyGenerated`) |
| 4.2 | `BGW.LocallyFinite.cond_sizeEvent_singleton`, `BGW.LocallyFinite.bienaymeLaw_sizeEvent_ne_zero_iff` (`BGW.LocallyFinite.SizeConditioning`); `BGW.LocallyFinite.map_simplyGeneratedPMF_toMeasure_eq_cond_sizeEvent` (`BGW.LocallyFinite.SimplyGenerated`) |
| 4.6 | `BGW.PlaneTree.tsum_weight_fringeSum` (`BGW.Tree.FringeWeight`); `BGW.LocallyFinite.cond_uniformFringe_eq_tsum` (`BGW.LocallyFinite.FringeLaw`) |
| 5.1 | `BGW.Spine.treeLaw` (`BGW.Spine.Construction`, opt-in) |
| 5.4 | `BGW.Spine.tendsto_cond_sizeEvent_truncate_of_finiteVariance` (`BGW.Spine.SizeLocalLimitFiniteVariance`, opt-in); `BGW.Spine.tendsto_cond_sizeEvent_truncate_of_stableDomain` (`BGW.Spine.SizeLocalLimitGeneral`, opt-in), which assumes a stable domain of attraction instead of criticality alone |

The library has no statement of 1.2, of Kesten's theorem 5.3 under the conditioning on survival,
of the local limit 5.4 for every critical law, or of the ratio limit 5.5. Other formal developments
of the total progeny and the hitting-time theorem are listed in BranchingProcessesAndRandomGraphs.

**What this roadmap takes from the library.** The library's author is the author of this roadmap,
and the library is released under Apache-2.0. Each declaration name of `Suggested.lean` was
searched for in the library's `BGW/` directory at `v1.0.1`.

- *Names.* Comparing final identifiers, with the root namespace ignored (`BGW` there,
  `TauCetiRoadmap.BienaymeGaltonWatsonTrees` here), many declarations of `Suggested.lean` share their name
  with a library declaration, small helpers such as `PlaneTree.mirror` included. Most of these name the
  same notion in the corresponding namespace, for example `PlaneTree`, `PlaneTree.size`,
  `PlaneTree.contour`, `IsForestCode` and `LocallyFiniteTree.truncate`. Some name the same notion in another
  namespace, for example `isForestCode_iff_existsUnique` and `spineStepLaw`. Two name different objects
  there (`partitionFunction`, `LocallyFiniteTree.polishSpace`), and `PlaneTree.height` is a different function
  there: the depth of the `i`-th vertex, where here it is the largest depth.
- *Statements.* For the items of the table above, the library proves the same mathematical
  statement, reformulated for its encoding: zero-based addresses on a W-type, the increments
  `k − 1` in place of the numbers of children `k`, and probability mass functions in places. The
  table records where the library's statement is weaker or different (3.3, 5.4). Among the
  coinciding names, the library's `isForestCode_iff_existsUnique` assumes `r ≥ 1`, and its
  `toLocallyFinite_injective` is injectivity alone, where 1.3 adds the range and the number of
  vertices.
- *Code.* Every theorem of `Suggested.lean` is a `sorry` except two short lemmas of 1.3.
  `isAddress_append_singleton` has the statement of the library's
  `BGW.BranchingRandomWalk.AddressedNermanRatio.BranchingProcess.present_snoc` (an `Aux` module),
  read for an arbitrary degree function instead of a tree, and its proof has the same shape
  (induction on the address, `simp`, `tauto`). `isCanonical_prune` has the statement of
  `BGW.LocallyFinite.canonical_pruneRaw` for this roadmap's `prune`, with a different proof,
  through `isAddress_append_singleton`. `Suggested.lean` neither imports nor calls the library. Its definition bodies use
  the encoding of this roadmap (a nested inductive type, mutual structural recursion over trees
  and lists, one-based addresses), where the library uses `PlaneTree.fold` on a W-type and
  zero-based addresses. Seven bodies have the same form as the library's, each being the direct
  formula for its object: `PlaneForest` (`List PlaneTree`), `PlaneTree.leaf` (`node []`),
  `PlaneTree.weight` (the product of `w` over `degrees`), `PlaneTree.fringeSum` (real-valued here,
  `ℝ≥0∞`-valued there), `PlaneTree.contourFunction` (the same sum of hat functions, indexed
  differently), `LocallyFiniteTree.child` (`fun u ↦ T.1 (j :: u)`), and `LocallyFiniteTree.truncate`
  (the root with the truncations of the children `1, …, rootDegree`).

Two other Lean projects, both Apache-2.0, build BGW tree laws on Ulam–Harris words; they are
related work, not sources of the targets above.
[maix00/BranchingProcess](https://github.com/maix00/BranchingProcess) addresses vertices by
`TreeNode α := List α`, with `𝕍 := TreeNode ℕ` and marks `TreeNode α → M`; its `GaltonWatson.law`
is the image of an independent offspring field on all addresses, as in 3.1, and it has spine
constructions.
[sascha2718/lean-branching-processes](https://github.com/sascha2718/lean-branching-processes)
uses words `Word N := List (Fin N)`, so degrees are bounded by `N` and child indices start at `0`,
and defines `treeLaw θ : Measure (Subtree N)` from a sampled field `Word N → ℕ`.

## References

- R. Abraham and J.-F. Delmas, *An introduction to Bienaymé–Galton–Watson trees and their local
  limits*, arXiv:1506.05571v3 (AD).
- S. Janson, *Simply generated trees, conditioned Galton–Watson trees, random allocations and
  condensation*, arXiv:1112.0510v1 (J).
- S. Janson, *Asymptotic normality of fringe subtrees and additive functionals in conditioned
  Galton–Watson trees*, arXiv:1312.1211v1 (JF).
- J.-F. Le Gall, *Random trees and applications*, Probability Surveys 2 (2005), 245–311;
  arXiv:math/0511515 (LG).
- J. Pitman, *Combinatorial stochastic processes*, Lecture Notes in Mathematics 1875, Springer,
  2006; Chapter 6 (P).
- R. Lyons and Y. Peres, *Probability on Trees and Networks*, corrected and updated paperback
  edition, version of 19 August 2026, https://rdlyons.pages.iu.edu/prbtree/book.pdf; Chapter 12;
  page numbers are those of this version (LP).
- J. Neveu, *Arbres et processus de Galton–Watson*, Ann. Inst. H. Poincaré Probab. Statist. 22
  (1986), 199–207 (N).
- H. Kesten, *Subdiffusive behavior of random walk on a random cluster*, Ann. Inst. H. Poincaré
  Probab. Statist. 22 (1986), 425–487 (K).
