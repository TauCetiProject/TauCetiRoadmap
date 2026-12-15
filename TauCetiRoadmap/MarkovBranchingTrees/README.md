# Roadmap: Markov branching trees

**Summary.** How much of a random rooted tree can one recover from the sizes of
the branches at its root? In a Markov branching family, the answer is the entire
law, given the splitting distributions at all admissible sizes. Conditional on the
sizes, grow the subtrees independently using the same family, then forget their
order. We construct these laws for trees indexed by vertices and by leaves. A
tree with one leaf can be an arbitrarily long path. When a split can send all
$n$ leaves to a single child, the number of such steps before progress is
geometric, and their probability at each size must be strictly less than one.

The main limit theorem is Pagnard's. Along the admissible sizes tending to infinity,
suppose the root split converges weakly to a random finite multiset containing at
least one infinite part, with all finite parts admissible. Here we retain the
number of parts and cap their sizes at each fixed integer. Then the trees converge
in law in the local topology to the unique infinite Markov branching law with
that split. In the vertex convention the converse holds as well. A single infinite
part gives a spine with independent identically distributed decorations.
For Aldous's $β$-splitting model, $β>-2$, the limit changes at $-1$ from a
single spine with finite side trees to the complete infinite binary tree.

We also characterize sampling consistency by a deletion equation for families
on all positive leaf counts with no unary vertices. Aldous's and Ford's models
satisfy it. The cut tree of a uniform Cayley tree violates it already at five
leaves. Without any consistency assumption, the numbers of leaves below successive
ancestors of a uniform leaf form a nonincreasing Markov chain whose absorption time
is one more than the leaf height.

[RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md)
supplies unordered trees. [BienaymeGaltonWatsonTrees](../BienaymeGaltonWatsonTrees/README.md)
supplies the plane representation and finite tree probabilities for the two
conditionings. [ContinuumRandomTrees](../ContinuumRandomTrees/README.md) supplies
the address distance for sampled trees, and
[SpanningTreesAndShortestPaths](../SpanningTreesAndShortestPaths/README.md)
supplies Cayley's count. Layer 1 gives the finite geometry, Layer 2 the recursive
law, Layer 3 sampling, Layer 4 the models and Layer 5 the local limits.

## Conventions

- A tree is rooted, unlabelled and unordered unless additional structure is
  specified. Edges have length one. The root has depth zero and no edge above it.
  Height is the maximum depth in a finite tree. A leaf has no children. A vertex with one child is unary.
- A split is a **multiset**, including repeated parts. Write $q_n(s)$ for the
  mass of the singleton containing $s$ and $m_j(s)$ for the multiplicity of $j$.
  The empty multiset is written $\varnothing$ or `0` in Lean. In $q_n$ the
  index is the **parent size**, including the root in the vertex convention.
  Thus our vertex $q_n$ is the $q_{n-1}$ of [P] for $n≥2$.
- Use an infinite set $A$ of positive integers containing $1$. All assertions
  about an indexed law are on $A$. This allows periodic size constraints.
  `allSizes` is the set of all positive integers. A law outside its index set
  need not even be a probability.
- Finite shapes, addresses and splits have the discrete σ-algebra. Use
  `Measure` with `IsProbabilityMeasure` on the required fibres. Mass identities
  are in `ℝ≥0∞`. Real formulas for finite probabilities are converted only
  after checking signs and denominators. A product over occurrences of an
  empty split is one. An empty graft is the singleton tree.
- The prototype namespace is `TauCetiRoadmap.MarkovBranchingTrees`. Its scoped
  instances keep the discrete structures local. The definitive objects and
  results are specified here.

## Layer 1: finite unordered trees

### 1.1 Shapes, truncations and forgetting order

Use `TauCeti.ButcherTree` (`Tree`) and its multiset of children. Grafting a
multiset of shapes means forming `ButcherTree.node`, with a new root. Use
`leaf` for the empty graft. The single child operation `unary` adds one
edge above the old root. Deduce countability of shapes from finiteness at
each order. Give measurable singleton and countable-space APIs, including
measurability of every map out of this space.

Define `orderedLeaves` by counting one at a childless root and summing over
children otherwise. Show that it descends to `leafCount` (`leafCount_mk`).
Prove the leaf-count equations for the empty and nonempty grafts and
$1≤L(t)≤|t|$ for leaf count $L$ and order $|t|$. Define `trunc r` by stopping at depth $r$,
replacing every vertex there by a leaf. Prove that truncation at $r$ after
$s$ equals truncation at their minimum (`trunc_trunc`), that truncation
fixes a tree of height at most $r$ and has height at most $r$, and that
the truncations separate finite shapes.

For `PlaneTree Unit`, prove that recursion by forgetting the labels and
grafting the unordered images of the child list (`forgetPlane`) equals the
map through the equivalence with `OrderedTree` followed by `ButcherTree.mk`.
Show it is onto and preserves order, leaves, height and truncations.
In particular, under this projection the plane ball of radius $r$ becomes
the unordered ball of that radius.

Route ([HM] §1.1, pp. 5–6, for unordered grafting, [P] §2.1 for balls).
Use invariance under the generating sibling swaps at arbitrary vertices
for the leaf sum. Induct on the radius for truncation and on the plane
shape for the comparison, using the node equation of the equivalence and
`ButcherTree.mk_node`. The singleton shape is the radius-zero ball of every
tree. Taking $r$ at least both orders proves separation.

*Needs:* RungeKuttaOrderTheoryAndBSeries §2.3; BienaymeGaltonWatsonTrees §§1.1–1.3;
Tau Ceti `ButcherTree`, `PlaneTree`; Mathlib `Multiset`, countable unions.

**Checks.** With a leaf and a two-vertex path as children, the two plane
orders have one unordered image with four vertices and two leaves. With
two leaf children the input already has only one order. A path of any
positive order has one leaf.

### 1.2 Root splits and the two size functions

For `Size.vertices` take `size` to be order and for `Size.leaves` take leaf
count. Map size over the children to form `rootSplit`. Use `Split = Multiset ℕ`
as the common space for sizes that vary. Identify the fibre of positive
parts summing to $m$ with `Nat.Partition m` by `parts` and the constructor.
Prove it is finite, including the empty partition of zero. Implement
conversion to the decreasing list and back and prove that the counts
$m_j$ determine the split, sum to its cardinality and satisfy
$\sum_j j m_j=\sum_{i\in s}i$, counting occurrences.

For $n\in A$ require all parts to belong to $A$. The remaining condition
`Allowed` on $s$ is one of the following.

| Index | Condition |
|---|---|
| Vertices | $1+\sum_{i\in s} i=n$ |
| Leaves | $\sum_{i\in s} i=n$, or $n=1$ and $s=\varnothing$ |

Prove the root split obeys this table with $A$ all positive sizes
(`partition_of_split` gives the partition witness except at leaf termination).
Conversely prove that grafting trees of the prescribed sizes gives that
root split and parent size. In the leaf case show that all parts are
strictly smaller than $n$ except at the single part $(n)$.

Route ([HM] §1.2, pp. 7–8). Use the two size recursions. Group occurrences
by value for the identities. If there are two or more parts, each
part is at most the total minus one.

*Needs:* §1.1; Mathlib `Nat.Partition`, `Multiset.sort`, `Multiset.count`.

**Checks.** A unary root over a cherry gives $(3)$ for vertices and $(2)$
for leaves. The latter split preserves the parent size. At one leaf
both $(1)$ and the empty split are legal. At one vertex only the empty
split is legal.

### 1.3 Distances and the two uniform measures

Realize the vertex set of a representative as a finite set of addresses.
In `OrderedTree` use the empty word for the root and prefix each child
address by its zero-based index in `Fin m`. Give the recursions for
`vertices` and `leaves`, prove inclusion and prove their cardinalities
are order and leaf count. Compare to the implemented plane addresses by
adding one to each letter (`plane_addresses`). Show that the prefix order
is ancestry, including that the longest common prefix is a vertex.

Use the graph distance $|u|+|v|-2|u∧v|$ of ContinuumRandomTrees, where
$u∧v$ is this prefix. Equip **all** vertices with that metric and root.
The probability measure `sampleLaw` is uniform on the vertices or uniform
on the leaves, respectively. Prove that changing representatives induces
a root-preserving isometry taking both probability measures to their
counterparts (`representative_iso`). Thus each convention gives a
well-defined rooted measured isometry class via `toRootedGHPSpace`.
In the vertex convention identify it with the unit-edge realization of the plane tree, and in
the leaf convention replace the measure there by its conditioning on
the nonempty subset of leaves. Prove the distance between two vertices
in different root branches is the sum of the depths within their two
branches plus two, and that distances within one branch are unchanged.

Route (proved here). Translate the child index at every node to compare
the two address systems. Induct over the quotient generators, applying
the relevant permutation to the first letter below the affected vertex
on the appropriate subtree. This preserves prefix lengths and gives a
bijection of the respective leaf sets. Compose the induced bijections,
extending arbitrarily off the vertices. Use the uniform atom formulas.
The two distance rules follow from common prefix lengths.

*Needs:* §§1.1–1.2; BienaymeGaltonWatsonTrees §2.3; ContinuumRandomTrees §3.1;
GromovHausdorffProkhorov §5.3; Tau Ceti `PlaneTree.vertices`, `PlaneTree.degreeAt`;
Mathlib `Measure.uniformOfFinset`.

**Check.** For the cherry the root gets mass $1/3$ or $0$ respectively.
In the latter realization the root still lies in the space at distance
one from each of the two leaves.

## Layer 2: the branching law

### 2.1 Admissible splitting distributions and independent grafts

For either size function $b$, let `Valid b A q` assert the conditions on $A$
in Conventions and, at each $n\in A$, that $q_n$ is a probability concentrated
on `Allowed b A n`. In the leaf case require also $q_n((n))<1$, including
at $n=1$. Prove equivalence with specifying discrete probabilities on the
corresponding finite fibres subject to the same strict inequality for leaves. In particular at one leaf write $p_1=q_1((1))$.
The probability of stopping at the root is $1-p_1$.

Given probability laws $T_i$ on shapes for $i\in A$ and a list
$\ell=(i_1,\ldots,i_d)$ with entries in $A$, let `graftLaw T ℓ` be the
image of $\bigotimes_{j=1}^d T_{i_j}$ under unordered grafting. Prove:

- it is a probability, maps the empty list to the point mass at the leaf,
  and depends only on the multiset $s$ of entries (`graftLaw_perm`).
  Denote it by $G_T(s)$. It is a measurable function of $s$.
- If the $T_i$ are carried by trees of size $i$, then $G_T(s)$ has root split
  $s$ almost surely. For $n\in A$, if `Allowed b A n s` holds, then $G_T(s)$
  is carried by trees of size $n$.
- For a target graft with child multiset $c$, its atom is the sum of
  $\prod_j T_{i_j}(t_j)$ over **distinct lists** $(t_1,\ldots,t_d)$ with
  multiset $c$. Give the corresponding result for any finite list of
  probability laws on shapes, without a size restriction.

Route (proved here, implementing the independent concatenation in [P] §2.2).
Use a separate product coordinate for every occurrence, even at equal
sizes. Transport the product by a permutation of the coordinates, checking
equality on rectangles. Apply the inverse child-multiset identity for
the atom formula. This also proves that choosing `Multiset.toList` cannot
affect the law.

*Needs:* §§1.1–1.2; Mathlib `Measure.pi`, `Measure.map`, `List.Perm`.

**Check.** At two occurrences of the same size, each independently giving
distinct shapes $a,b$ with probabilities $1/2,1/2$, the three unordered
outcomes $aa,ab,bb$ have probabilities $1/4,1/2,1/4$. Drawing once per
distinct size would remove the middle outcome.

### 2.2 Existence, geometric stems and uniqueness

Define `IsFamily b A q T` by validity, the probability and size conditions
on $T_n$ for $n\in A$, and the equality of measures

$$
T_n=\sum_s q_n(s)G_T(s).
$$

The Lean form uses `Measure.bind`. Prove existence for every valid rule
(`Valid.exists_family`) and uniqueness on $A$ (`IsFamily.unique`).
Give a construction by strong induction on size. For vertices, all children
are strictly smaller. For leaves put $p_n=q_n((n))$ and let $B_n$ be the
mixture of grafts with the split drawn conditionally on being different
from $(n)$. This uses only smaller sizes, and $B_1$ is the point mass at
the leaf. Write $J$ for adding a unary root. Prove

$$
T_n=\sum_{k\ge0}(1-p_n)p_n^k (J^k)_*B_n,\qquad
T_n\big|_{\operatorname{range}(J^k)}=p_n^k (J^k)_*T_n .
$$

The second identity uses restriction without normalization
(`IsFamily.stem`). In particular the initial number of unary vertices is
geometric on $\{0,1,\ldots\}$ and independent of the tree left after removing
them.

Prove that no probability law $μ$ on finite shapes satisfies $μ=J_*μ$
(`no_sure_unary`). Deduce that the branching recursion has no probability
solution at a leaf size $n$ when $q_n$ is a probability with $p_n=1$,
even if the other sizes are unrestricted. Indeed, the split is then $(n)$
almost surely. Evaluation at the sole product coordinate gives
$G_T((n))=J_*T_n$, so the recursion would force $T_n=J_*T_n$.

Route ([HM] §§1.2.1–1.2.2, pp. 7–8, [P] §2.2, pp. 6–7).
Normalize the geometric series and separate its initial term to verify
the recursion. For any solution, the non-unary part has mass $1-p_n$
and the unary part equals $p_n J_* T_n$. Iterating gives the restriction
formula by injectivity of $J$. Every finite tree has a unique finite stem
and residual tree, fixing all atoms by induction. At $p_n=1$ the nested
stem events would all have mass one and empty intersection.

*Needs:* §2.1; Mathlib `Measure.bind`, `Measure.sum`, `Measure.restrict`,
geometric series.

**Checks.** With $p_1=1/3$, a tree with one leaf has order $k+1$ with
probability $(2/3)3^{-k}$ for $k≥0$. For vertex indexing with deterministic
split $(n-1)$ for $n≥2$, the tree has exactly $n$ vertices on a line and
there is no geometric waiting.

### 2.3 Recovering the split and iterating the branching rule

For any family, $n\in A$, any split $s$ and any set $E$ of shapes prove

$$
T_n\{t:\operatorname{rootSplit}_b(t)=s,\ t\in E\}
  =q_n(s)G_T(s)(E).
$$

Thus mapping by the root split recovers $q_n$ (`IsFamily.joint`,
`IsFamily.map_split`). At a split of positive probability the conditional
law is $G_T(s)$. State and prove the converse characterization by the
root-split law and those conditional laws for probability families carried
by the specified sizes and a valid rule. Use the same result to show
that a fresh independent graft can replace the subtrees at any fixed
depth, given their sizes and the revealed branching above them.

For the last assertion generate indexed children using a fixed order of the
parts at each step. At depth $r$ the revealed data are the splits at
depths less than $r$ and the sizes of the frontier vertices at depth $r$.
On each such history of positive probability, the frontier subtrees have
product law with the indicated size indices. Grafting them in place and
erasing the order gives the original shape law. Do not recover child
indices by sorting realized subtrees by shape, which would bias ties.

Route (proved here). Integrate the indicator of the joint event in the
recursion. Only $s$ contributes by §2.1. For the converse sum over the
countable partition by root split. For the frontier version induct on
$r$ by taking independent products of the child constructions. Histories
with no frontier contribute the already revealed tree, and the unary
case decreases the remaining depth.

*Needs:* §§2.1–2.2; Mathlib `ProbabilityTheory.cond`, `Measure.pi`.

**Check.** The law concentrated on the two-leaf cherry gives zero joint
mass to the split $(2)$ even for $E$ the entire space. There is no
conditional probability to specify at that split.

## Layer 3: sampling leaves

### 3.1 Uniform labels and reduced trees

A sample of distinct leaves spans a tree with the original root. Retain all the edge
lengths, including the distance from the root to the first point where the sample
branches. To record this tree, use one cluster per vertex. A cluster is the set of
labels below the vertex. Equal clusters retain their multiplicities.

For `n ≥ 1` let `[n] = Fin n`. For an ordered representative `t` and a bijection
`e : [n] ≃ leaves t`, form `clusters t e`, the multiset of
`{i | v is a prefix of e(i)}` over all vertex addresses `v`. Use the discrete
σ-algebra on `Clusters n`. Prove the following deterministic results.

- As the representative and bijection vary, the image consists exactly
  of the hierarchies (`IsHierarchy`, `isHierarchy_iff`). These are multisets
  of nonempty subsets of `[n]` containing
  `[n]` and all singletons, with any two members nested or disjoint. The multiset
  determines the tree up to a rooted label-preserving isomorphism. In particular
  `mk_eq_of_clusters_eq` recovers the unordered tree.
- For an injection `f : [k] ↪ [n]`, `k ≥ 1`, take inverse images along `f`, dropping
  empty clusters (`spanLabels`). For valid cluster multisets prove the identity and
  composition rules. This gives precisely the tree spanned by the root and
  the selected leaves, with graph distances preserved. Counting occurrences that contain label `i` gives
  its height plus one. For two labels the size of the symmetric difference of
  their two ancestor sets, counting vertices, gives their distance.

Route (proved here, extending [HMPW] §2.2, p. 7, to repeated clusters and omitting
its extra root edge). For reconstruction, order the distinct clusters by inclusion.
Each proper cluster has a unique minimal strict superset. Its edge to this parent
expands to as many unit edges as its multiplicity. Give the full cluster a stem
of length its multiplicity minus one. The children of each nonsingleton in the
inclusion tree partition it, since all singleton clusters are present. This inverts
the construction. A vertex survives restriction exactly when at least one of the
selected addresses extends its address.

For a tree of leaf count `n`, average uniformly over the `n!` bijections
(`labelLaw`). Prove that this probability law is independent of the representative
(`labelLaw_congr`) by transporting leaf addresses along each sibling permutation.
Write `labelled T n` for the mixture over the shape law `T n`. Prove invariance
under label permutations and equality of the reduced laws for any two injections
of the same size (`spanLabels_exchangeable`). Indeed the injections differ by a
permutation of the ambient labels. This identifies reduction with uniform ordered
sampling without replacement.

For a leaf-indexed family on `A` and `n ∈ A`, remove **one** full cluster and take
the inclusion-maximal remaining clusters without repetition (`rootBlocks`).
Prove the labelled branching rule. The empty collection has probability `q n {∅}`.
For a partition `π` of `[n]` into nonempty blocks of sizes `s = (s₁,…,sᵣ)`, with
`mⱼ(s)` occurrences of `j`, the probability of exactly these root blocks is

```text
q n {s} · (∏ᵢ sᵢ!) · (∏ⱼ mⱼ(s)!) / n! .
```

Given root blocks of positive probability, the labelled child trees are independent
with laws `labelled T |B|` after renumbering each block `B` in increasing order.
Prove this in joint atom form (`labelled_root`, `labelled_branch`). For the tree
inside a block, erase one full cluster before restricting. Thus the rule also
works at a unary root. Route ([HM] §3.2.4, Lemmas 23(i) and 24, pp. 34–36).
Count allocations of labels to the indexed child occurrences, including the
`∏ⱼ mⱼ(s)!` matchings of equal sizes. For any matching the remaining bijections
within blocks are independent and uniform. [HM] takes the one-leaf tree to be a
point in Lemma 24. Here the same count includes a singleton block for continuation
and an empty family for termination.

*Needs:* §§1.1–1.3, §§2.2–2.3; Mathlib `Finpartition`, `Finset.orderEmbOfFin`,
`Measure.bind`.

**Checks.** With split `(2,2)` there are three equiprobable labelled partitions.
In the cherry, retaining one label produces two copies of that singleton, at
distance one from root to tip. Discarding duplicates would give distance zero.

### 3.2 Sampling consistency and the deletion equation

Assume a leaf-indexed family on all positive sizes with `q n {(n)} = 0` for every
`n ≥ 1`. Prove that no vertex has one child almost surely by induction on size.
In this section contract unary vertices after pruning, including the root if it
becomes unary. On clusters the operation `deleteLast` restricts to the first `n`
labels out of `n+1` and retains one copy of each surviving cluster. Define
`SamplingConsistent T` by equality of the resulting law with `labelled T n` for
every `n ≥ 1`. Prove equivalence with deletion of a uniformly chosen leaf in the
unlabelled tree, followed by suppression of its parent if unary. Given the deleted
leaf, the other labels remain uniform. By iteration and exchangeability the same
law at size `k` results from any fixed choice of `k ≥ 1` labels and suppression of
all unary vertices. Repeated restriction commutes with removal of duplicates.

Prove the exact first-split criterion (`samplingConsistent_iff`). For `n ≥ 1`:

1. Draw `s` with law `q (n+1)`, then select an occurrence of size `j` with
   probability `j/(n+1)` per occurrence.
2. Decrement that part by one and erase it if zero. If the remaining multiset
   has only one part, replace it by an independent split with law `q n`
   (`afterDeletion`).

The family is sampling consistent if and only if the resulting distribution
`deletedSplit q n` equals `q n` for every such `n`.

Route (proved here from the finite deletion rule of [HMPW] §2.4, p. 9).
The selected occurrence contains the deleted label. The root disappears exactly
when a singleton was selected from a binary split. In that case the surviving
subtree has law `T n`, explaining the replacement in step 2. Otherwise the new
root split is read off directly. This proves necessity by root-split recovery.
For sufficiency induct on `n`, starting with the unique one-leaf shape. In the
surviving-root case any affected nontrivial subtree has size at most `n` before
deletion. Apply the smaller deletion identity there. All unaffected subtrees
retain their independent laws, so conditional on the new sizes the law is the
graft from §2.2. Mixing gives `T n` by the assumed split identity, also counting
the collapsed-root contribution by the branching equation.

*Needs:* §§2.2–2.3, §3.1.

**Checks.** A split `(3,1)` contributes `3/4` of the point mass at `(2,1)` and
`1/4` of `q 3`. A family with deterministic splits `(2,2)` at four leaves and
`(1,1,1)` at three leaves fails the criterion, even with exchangeable labels.

### 3.3 The leaf-count chain along a uniform lineage

Return to arbitrary admissible leaf sizes `A`, including unary splits. For
`n ∈ A`, sample a tree with law `T n` and choose a leaf uniformly, with address
`u` on a representative. At generation `k ≤ |u|` let `Xₖ` count the leaves
descending from the length-`k` prefix of `u`. At all greater generations put
`Xₖ = 0` (`tagCount`, path law `tagged`). Prove that the path law is independent of the choice of
representative, the initial condition `X₀ = n` almost surely, and the Markov
property (`tag_markov`). This chain is nonincreasing on `A ∪ {0}` with zero
absorbing and transition probabilities for `i ∈ A`

```text
p(i,0) = q i {∅},    p(i,j) = (j/i) ∑ₛ mⱼ(s) q i {s}    (j ≥ 1).
```

Prove the row sums equal one and the transition identity on every finite history,
without dividing by the probability of the history. The first visit to zero is
exactly the height of the leaf plus one (`tag_absorbed_iff`).

Route ([H] §4.1, Proposition 4.3 and (6), pp. 20–21). Conditional on a split, a
specific child of size `j` receives the tag with probability `j/i`, and the tag
is then uniform on that child. By the product law, induction along every
positive-probability history ending at `i > 0` leaves a fresh tree with law `T i`
and a uniform tag. The proof uses only sizes in `A`. Sum the disjoint child
probabilities and include termination at the empty split.

*Needs:* §§1.1–1.3, §§2.2–2.3; Mathlib `Measure.dirac`, `Measure.bind`.

**Checks.** For split `(3,1,1)` the next count is one with probability `2/5`.
At size one, `q 1 {(1)} = 1/3` gives a holding probability of `1/3` and an
absorption probability of `2/3` at each step. A leaf at the root has first zero
at time one.

## Layer 4: four families of examples

### 4.1 Conditioning Bienaymé–Galton–Watson trees by vertices or leaves

Let $μ$ be a probability on the natural numbers with $μ(0)>0$ and some
$μ(k)>0$ for $k≥2$. Take the finite part of the plane
Bienaymé–Galton–Watson (BGW) law and project it by `forgetPlane`.
Explicitly, `unorderedBGW μ` sums a point mass at each image weighted by
the product of the offspring probabilities over the original plane
tree. Its total mass is the probability of finiteness. For either size
$b$ let $a_n$ be its mass on size $n$ (`bgwMass`), $A=\{n:a_n>0\}$
and $T_n$ its conditioning on that size (`bgwFamily`).

Prove that $A$ is admissible and that these are Markov branching laws
(`isFamily_bgw`). For $n\in A$ and a split $s$ satisfying the size table
with positive parts, set $d=\#s$. Prove the formula

$$
q_n(s)=\frac{d!}{\prod_j m_j(s)!}\,
        \frac{μ(d)\prod_{i\in s}a_i}{a_n}
$$

and set the other masses to zero (`arrangements`, `bgwSplit`). Include
the empty split. For vertices identify $T_n$ with the image of
`sizeConditionedLaw`. For leaves show that conditioning the finite plane
law on exactly $n$ childless vertices commutes with the projection.
Both identifications use the zero measure at zero event mass.

Route ([P] §5.1 and §5.1.1, pp. 28–30, for critical offspring).
The finite atom calculation here extends to any offspring law with the
two stated positivity assumptions. A single leaf gives positive mass at
one. Repeatedly replace a leaf by a root with $k$ leaf children. Each
step increases vertex count by $k$ and leaf count by $k-1$, giving
infinitely many admissible sizes. By the BGW atom formula, fixing the
ordered child sizes factors the mass into $μ(d)$ and the product of the
finite size masses. Sum nonnegative terms over the ordered child trees,
then group the $d!/\prod_j m_j!$ orders of the sizes. Each positive
order gives the same independent graft after projection by §2.1.
This accounts for all finite trees of the selected size. Any part
outside $A$ gives zero weight, and the unary leaf split has probability
$μ(1)<1$, including at size one. This proves normalization and the
branching equation without assuming almost sure extinction. For the
comparisons use the inverse image of the conditioning event and the
atom formula.

*Needs:* §§1.1–1.3, §§2.1–2.2; BienaymeGaltonWatsonTrees §§3.4, 4.2;
Tau Ceti `PlaneTree.vertices`, `PlaneTree.degreeAt`; Mathlib `Measure.sum`,
`ProbabilityTheory.cond`.

**Checks.** For $μ(0)=μ(2)=1/2$, the admissible vertex counts are odd.
At four leaves there are five equiprobable plane trees. One gives split
$(2,2)$ and four give $(3,1)$. Counting each unordered shape just once
would give $1/2$ instead of $1/5$ for the balanced split. At one leaf
with $μ(1)>0$ the mass is $a_1=μ(0)/(1-μ(1))$, since every such tree
is a line. Omitting the empty split would lose the termination mass
$1-μ(1)$.

### 4.2 Aldous's β-splitting model

For the three binary models use every positive leaf count, terminate at one
and count both orders of a split before passing to the unordered tree.
Given symmetric probabilities $p_n(k)=p_n(n-k)$ on $1≤k<n$ (`BinaryProb`), define
`binarySplit` by summing $p_n(k)$ times the point mass at the multiset
$\{k,n-k\}$. Thus the mass of this split is $(2-\mathbf 1_{2k=n})p_n(k)$.
Prove admissibility (`valid_binarySplit`). For $1≤k<n$ prove that the tagged
chain goes from $n$ to $k$ with probability $2kp_n(k)/n$
(`tagProb_binarySplit`), including both copies of a part at a tie.
Give the binary form of §3.2 (`samplingConsistent_binary_iff`). For a
family with these splits, sampling consistency is equivalent to

$$
(n+1-2p_{n+1}(1))p_n(a)
=(a+1)p_{n+1}(a+1)+(b+1)p_{n+1}(a),
\qquad a,b≥1,\quad a+b=n.
$$

Indeed, give the two children a uniform random order. The right side
counts deletions within a child that survives. Deleting a singleton exposes a
fresh size-$n$ tree with probability $2p_{n+1}(1)/(n+1)$. The step from two
leaves to one is automatic. This is [F, Proposition 41] on unlabelled shapes.

For $β>-2$ set

$$
w_n(k)=\frac{\Gamma(k+β+1)\Gamma(n-k+β+1)}{k!(n-k)!},
\qquad Z_n=\sum_{k=1}^{n-1} w_n(k),\qquad p_n(k)=w_n(k)/Z_n.
$$

These are `betaWeight`, `betaZ` and the ordered probabilities defining
`betaSplit` [P, §5.4 and Remark 5.8]. Prove admissibility
(`valid_betaSplit`) and sampling consistency of the resulting family
(`samplingConsistent_betaSplit`). Both Gamma arguments are positive for
every summand. With unnormalised weights the right side of the deletion
identity is $(n+2β+2)w_n(a)$ by the Gamma recurrence. Summing over $a$
gives $(n+1)Z_{n+1}-2w_{n+1}(1)=(n+2β+2)Z_n$, which proves the identity
throughout this parameter range.

*Needs:* §§1.1–1.2, §§2.1–2.2, §§3.2–3.3; Mathlib `Real.Gamma_pos_of_pos`,
`Real.Gamma_add_one`, finite sums.

**Checks.** At $β=0$ the ordered probabilities are uniform. At four leaves
the split $\{3,1\}$ has probability $2/3$ and $\{2,2\}$ has probability
$1/3$. At $β=-1$ the weights are $1/(k(n-k))$, still summable for every
fixed $n≥2$.

### 4.3 Ford's α-model

For $0≤α≤1$ start with a single leaf. The first insertion makes a cherry.
At $n≥2$ leaves put a virtual edge above the root. Give each edge leading
to a leaf weight $1-α$ and every other edge weight $α$, including the
virtual edge. Pick proportionally to weight, subdivide there and attach a
new leaf to the new vertex. At the virtual edge this makes a new root
with the old tree and a leaf as children. The virtual edge is never
included in the stored tree. See [F, Definitions 15–16] and [H, §2.3,
Example 4].

Construct `fordSites`, the multiset of possible outcomes with their weights,
by traversing the child occurrences, replacing one occurrence at a time.
Prove that a depth bound of the vertex count suffices and the total weight
on a full binary tree is $n(1-α)+(n-1)α=n-α$. This gives the transition
`fordStep` and by iteration the laws `fordGrowth`. Prove these laws form a
Markov branching family with splits `fordSplit` (`isFamily_fordGrowth`).
For $α<1$ put $G_α(j)=\prod_{i=1}^{j-1}(i-α)$ (`fordProduct`). Use §4.2 with

$$
p_n(k)=\frac{G_α(k)G_α(n-k)}{G_α(n)}
\left(\frac α2\binom nk+(1-2α)\binom{n-2}{k-1}\right).
$$

For $α=1$ the only unordered split is $\{1,n-1\}$ when $n≥2$.
Prove sampling consistency for every $α$ (`samplingConsistent_fordGrowth`).
Also identify the split laws at $α=0$ and $α=1/2$ with those at $β=0$ and
$β=-3/2$, respectively (`fordSplit_special`).

Route [F, Lemma 27 and Proposition 42]. At a split into $a,b$ leaves the
three regions have weights $a-α,b-α,α$. An insertion within a child with
positive weight follows its own growth rule. Thus conditioned on the new
sizes each route gives the same product of child laws. Induct from the
cherry, ordering the children at a new root by a fair coin. The ordered
split recurrence has the two child-growth terms and a term $α/(2(n-α))$
for each order of the new root split. Substitute the displayed expression
using Pascal's rule and $G_α(j+1)=(j-α)G_α(j)$, proving positivity or zero
and normalisation through the recurrence. For deletion the same substitution
gives the identity in §4.2 with coefficient
$(n-1)(n+2-2α)/(n-α)$ on the left. At $α=1$ induction gives the comb,
which stays a comb after deletion. For the two coincidences use the Gamma
recurrence and normalise over $k$ [P, Remark 5.8 for $α=1/2$].

*Needs:* §§1.1–1.2, §2.2, §3.2, §4.2; Mathlib `Nat.choose`, `Multiset.bind`,
`Measure.bind`, `Real.Gamma_add_one`.

**Checks.** At four leaves, $P(\{2,2\})=(1-α)/(3-α)$, giving $1/3$,
$1/5$ and $0$ at $α=0,1/2,1$. At $α=1$ the first insertion would have
total weight zero without its separate rule.

### 4.4 Cutting a uniform Cayley tree

Choose uniformly among simple trees on $n≥1$ labelled vertices and remove
the edges in uniform random order. Each cut gives a binary split of a
component. Prove that the tree of these splits, with a leaf for every
singleton and the initial component at the root, has laws `cayleyCuts`
and is Markov branching by leaves (`isFamily_cayleyCuts`). Its splits
`cayleySplit` use the ordered probabilities

$$
p_n(k)=\frac{\binom nk k^{k-1}(n-k)^{n-k-1}}{2(n-1)n^{n-2}}
\qquad (1≤k<n).
$$

[H, §2.3, Example 5] gives the unordered formula at unequal sizes.
A uniform extra root in the input has no effect, since every unrooted tree
has the same number of possible roots. The following count covers ties too.

Use all lists of $n-1$ oriented edges on `Fin n` whose underlying simple
graph is a tree. The edge count rules out loops and repetitions. Each
tree has $2^{n-1}(n-1)!$ such lists. Prove that reversing the deletions
gives the stated genealogy (`cutTree`). Starting with singletons, keep
at each vertex its current component and its genealogy. Each restored
edge connects two different components and `joinCut` replaces both entries
at every affected vertex by their union paired with the graft of their
two trees. Induct over the restored suffix to verify the construction.

For the first oriented edge, count trees with a distinguished oriented
edge in two ways. There are $2(n-1)n^{n-2}$ choices by Cayley's formula.
Choose the tail component of size $k$, the two trees on the two label sets
and the two endpoints. This gives the numerator, including one choice of
tree and endpoint on a singleton. Given the label sets, the two trees are
independent uniform trees. The remaining order restricts to independent
uniform orders by counting interleavings. Forget the labels and orientation
to obtain the family identity. Prove that these laws fail sampling
consistency (`not_samplingConsistent_cayleyCuts`) by the following check.

*Needs:* §§1.1–1.2, §2.2, §3.2, §4.2; SpanningTreesAndShortestPaths §5.2;
Mathlib `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsTree.card_edgeFinset`,
`Finset`, `List.foldr`.

**Checks.** At four leaves the balanced split has probability $1/4$.
At five leaves $P(\{3,2\})=9/25$. After uniform deletion, balance comes
from deleting in the three-leaf child or deleting the singleton at
$\{4,1\}$. Its probability is $(9/25)(3/5)+(16/25)(1/5)(1/4)=31/125$,
different from $1/4$.

## Layer 5: local limits

### 5.1 Two spaces of truncations

Use the discrete topology on finite shapes and finite splits. An unordered,
locally finite rooted tree is represented by its balls $x_r$ in `Tree`,
$r≥0$, with `Coherent` meaning
$\operatorname{trunc}_r(x_k)=x_{\min(r,k)}$ for all $r,k$.
Use the subspace topology from the countable product and its Borel
σ-algebra. In Lean take measures on the product carried by this subspace.
Embed a finite tree by all its truncations. Prove the following.

- The coherent subspace is closed and Polish. The finite trees are dense
  and their image consists of the eventually constant sequences.
  Every coherent sequence comes from a locally finite rooted tree, unique
  up to rooted isomorphism. Indeed, lengthen a representative of each
  ball using an isomorphism to the next ball cut back by one level.
  Each vertex acquires its final children one level after it appears.
  For uniqueness take compatible isomorphisms between balls. At each
  radius keep those extendible to arbitrarily large radii, a nonempty
  finite set. Every retained isomorphism has a retained extension by
  finite branching.
- Use the locally finite plane trees of BienaymeGaltonWatsonTrees to
  express this identification. The function `planeBall r` takes the
  radius-$r$ unordered ball, grafting the radius-$(r-1)$ balls of children
  numbered from one when $r>0$. Prove the map to all these balls is
  continuous with image exactly the coherent sequences
  (`planeBall_quotient`). Use convergence of the plane truncations for
  continuity. In the successive extension construction order the new
  children arbitrarily while keeping the earlier orders, then read off
  the resulting canonical plane degree function. On finite plane trees
  prove agreement with truncating after `forgetPlane` by induction.
- The unordered children are a unique finite multiset of coherent trees,
  determined by the multisets of child balls in $x_{r+1}$. Give the child
  multiset space the σ-algebra generated by all these coordinates,
  so the map to children is measurable. Grafting a
  fixed finite list is continuous. The root degree is locally constant.
  The number of infinite children is measurable, obtained as the decreasing
  limit of the counts of children reaching distance $r$ from the root,
  for $r≥1$. Prove these statements by the ball construction above.

Use `Profile` for finite multisets in $\mathbb N\cup\{\infty\}$, with ordinary
splits included by `includeSplit`. Its topology is induced by all maps
`cap K` replacing every part $j$ by $\min(j,K)$, retaining multiplicities
even at $K=0$. Zero parts are allowed in this ambient space and excluded
in the splitting laws. Prove that the map to all caps embeds `Profile` as
a closed subspace of the product of discrete split spaces. The image
consists of the sequences whose $K$th entry is capped at $K$ and is the
cap at $K$ of every later entry. Sort each coordinate decreasingly.
The length is constant, and each position either stabilizes or equals
the cap at every step. This reconstructs the unique profile. Hence the
space is Polish and, being countable, has the full Borel σ-algebra.

For probabilities on each of these spaces, prove that weak convergence
is equivalent to convergence of every single ball probability or every
single cap probability (`tendsto_balls_iff`, `tendsto_profile_iff`).
On the product use finite initial cylinders, whose probabilities on
coherent laws reduce to one ball or zero. On profiles the cap events
already form a basis. In each case use clopen sets for necessity and
the generating π-system of basic cylinders for sufficiency and uniqueness.
The same tests work along admissible sizes $n\in A$ by enumerating them
in increasing order. These are [P, §2.1, pp. 4–5, Lemmas 2.1–2.3],
with the product realizations and ambient zero parts proved here.

*Needs:* §§1.1–1.2; BienaymeGaltonWatsonTrees §§1.3–1.4;
Tau Ceti `LocallyFiniteTree`; Mathlib `TopologicalSpace.induced`, countable products
of Polish spaces, `ProbabilityMeasure.tendsto_measure_of_isClopen_of_tendsto`,
`IsPiSystem.tendsto_probabilityMeasure_of_tendsto_of_mem`.

**Checks.** $(n,2)$ converges to $(\infty,2)$. At cap zero it gives two
zeros, distinct from the single zero of $(n)$. A star with $n$ children
has no locally convergent subsequence as $n$ tends to infinity.

### 5.2 The infinite Markov branching law

Fix a family $T$ of §2.2 in either size convention, with admissible
sizes $A$. Take a probability $Q$ on profiles almost surely containing
at least one infinite part and with all finite parts in $A$
(`AdmissibleProfile`). For every such $Q$, prove existence and uniqueness
of the following law $L$ on coherent balls (`existsUnique_infiniteLaw`).
Its radius-zero ball is a root. For radius $r+1$ draw a profile from $Q$.
For each occurrence of a finite part $j$ take the radius-$r$ ball of an
independent $T_j$ tree. For each infinite part take the radius-$r$ ball
of an independent $L$ tree. Attach their roots as children of a new root
(`childBall`, `nextBall`, `InfiniteLaw`). Almost surely $x_r$ has at least
$r+1$ vertices for every $r$ (`infiniteLaw_infinite`).

Prove the full branching property. Reading each finite child by its size
and every infinite child as $\infty$ recovers a profile of law $Q$.
Conditionally on a profile of positive mass, the child multiset has the
law of the independent draws above with the entire trees retained.
In the leaf convention $\infty$ records an infinite tree regardless of
its actual number of leaves. A bare infinite ray has no leaves.

Route ([P, §2.2.2, pp. 7–8, Remark 2.4], expressed in balls here).
Take independent identically distributed pairs indexed by finite words
of natural numbers. Each pair consists of a profile of law $Q$ and a
finite decoration. Given the profile, the decoration has a common
root with independent finite child trees of the prescribed finite sizes.
At an active word use its decoration and activate as many successive
child words as there are infinite parts, starting at index zero. Start
at the empty word. Construct each ball by finite recursion in the radius.
Its coordinates are measurable by splitting over the countable choices
of profile and decoration. Truncation commutes with the recursion.
There is an active word at every level. Disjoint families of descendant
words give independent copies by the product law, yielding the full
branching property. Conversely the recursion fixes every ball law by
induction, hence the whole law by §5.1. To read the profile measurably,
in the radius-$(r+1)$ ball assign $\infty$ to each child reaching the boundary
and its size to each other child (`visibleProfile`). For $r=0$ every child
qualifies. Otherwise test whether truncation of the visible child at
$r-1$ changes it. For each tree this stabilizes at the true profile because
there are only finitely many children. Prove the joint formula
`infiniteLaw_joint` for the event that the eventual profile is $s$ and
the ball of radius $k+1$ lies in $E$. Its probability is $Q(s)$ times
the independent graft probability at child radius $k$. These events
determine the full conditional law by §5.1.

*Needs:* §§2.1–2.2, §5.1; Mathlib `Measure.pi`, `Measure.bind`,
`Measure.infinitePi`, `Measure.infinitePi_cylinder`.

### 5.3 Pagnard's local limit theorem and the vertex converse

Under §5.2's hypotheses let $n$ tend to infinity through $A$.
If the included laws $q_n$ converge weakly to $Q$ (`SplitLimit`), then
$T_n$ converges locally in law to $L$ (`LocalLimit`, `localLimit_of_splitLimit`).
For vertex counts, the converse holds (`splitLimit_of_localLimit`).
These are [P, Theorem 2.5 and Proposition 2.7, pp. 8–9] with the
vertex split indexed here by its parent size.

Induct on the ball radius. Fix a target ball of radius $r+1$ with $d$
children. The conditional probability given the profile vanishes off
degree $d$. At degree $d$ sum, over the **distinct** orderings of the
target child balls, the products of their probabilities under the
respective radius-$r$ laws. Each factor is continuous in the child size
on $A\cup\{\infty\}$ by induction. Extend to all finite sizes outside
$A$ using the limiting ball law there, so continuity at infinity persists.
On a fixed degree the decreasingly sorted entries vary continuously
in the cap topology. Integrate the resulting bounded continuous function
and use §§2.2 and 5.2. Even a unary split repeating the parent size
reduces the radius.

For vertices, cap $K≥1$ of the first split is read from the radius-$K$
ball. Each child reaching its boundary already has at least $K$ vertices
in its visible subtree. Cap zero uses the radius-one degree. Apply
§§2.3 and 5.2 to recover the laws. For leaves this continuity argument
fails. Arbitrarily long paths have one leaf each and converge to a ray
whose child is assigned size $\infty$.

*Needs:* §§2.1–2.3, §§5.1–5.2; Mathlib
`ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`.

**Check.** For two identical target child balls with probabilities
$p_1,p_2$ in their two slots the conditional probability is $p_1p_2$.
Summing over both permutations would double it.

### 5.4 A single spine

In §5.2 suppose $Q$ gives exactly one infinite part almost surely.
Prove `infiniteLaw_spine`. Attach independent identically distributed
decorations along an infinite ray, identifying their roots with the
successive vertices of the ray. Each decoration has law `decorationLaw`
obtained by erasing the infinite part from a $Q$ draw and using §2.1's
grafting law on the rest. The resulting balls (`decorate`) have law $L$
and there is almost surely exactly one infinite path from the root.
Indeed the active words in §5.2 form one ray and all the side trees are
finite [P, Remark 2.4, p. 8].

Write $m_n=n$ for leaves and $m_n=n-1$ for vertices. For valid split
laws in the same conventions prove `splitLimit_iff_onePart`. Split
convergence is equivalent to the following test for each finite split
$s$, including the empty split, where $|s|$ is its sum.
$$
q_n\bigl(\{m_n-|s|\}\uplus s\bigr)
\longrightarrow Q\bigl(\{\infty\}\uplus s\bigr).
$$
Here the arguments denote atoms and subtraction is natural, eventually
strictly positive. The test thus implies local convergence. To prove
necessity cap above every part of $s$ and use the fixed total $m_n$ for
large $n$. Conversely take finitely many distinct side splits covering
all but $\varepsilon$ of $Q$. For large $n$ their corresponding atoms
are distinct because the added part strictly dominates all side parts.
At each fixed cap those atoms match the limiting caps eventually. Bound
the remaining probability using their total mass and let $\varepsilon$
decrease to zero [P, Lemma 2.4, p. 6, Corollary 2.6, p. 8].

*Needs:* §§2.1–2.2, §§5.1–5.3; Mathlib `Measure.infinitePi`.

### 5.5 The local transition in β-splitting trees

For §4.2's family with $β>-2$ prove `betaProfile_limit`. The following
`betaProfile` is admissible and is the weak limit of the first splits.
For $β≥-1$ it is the point mass at $(\infty,\infty)$ and the trees
converge locally to the deterministic complete infinite binary tree
(`fullBinary`, `beta_fullBinary`). For $-2<β<-1$ it is concentrated on
$(\infty,k)$, $k≥1$, with probabilities
$$
p_k=\frac{(-1-β)\Gamma(k+1+β)}{\Gamma(2+β)\,k!}.
$$
Hence the local limit is a single spine with one independent side tree
per level, with size law $p$ and conditional law $T_k$ given size $k$
[P, Proposition 5.15 and Remark 5.9, p. 40].

Here is a proof using only the gamma recurrence. Set
$a_k=\Gamma(k+1+β)/k!$ for $k≥1$. Then
$(k+1)a_{k+1}-k a_k=(1+β)a_k$, and $a_{n-k}/a_n\to1$ for fixed $k$
by the finite product of successive ratios. For $β≥-1$ we have
$a_k≥a_1/k$. Keeping arbitrarily many initial terms of
$Z_n/a_n=\sum_{1≤k<n}a_k a_{n-k}/a_n$ shows divergence to infinity.
Thus each fixed smaller part has limiting probability zero. Both parts
escape every finite cap, and §5.2 gives the deterministic balls.

For $-2<β<-1$, $k a_k$ decreases to zero. Indeed telescoping bounds
$\sum a_k$ by $a_1/(-1-β)$, and a positive limit would force harmonic
divergence. Therefore the sum equals that bound. On $1≤k≤n/2$, $n≥4$,
$$
a_{n-k}/a_n ≤ \prod_{i=n-k+1}^n i/(i-2)
= n(n-1)/((n-k)(n-k-1)) ≤ 6.
$$
Pair the symmetric terms of $Z_n/a_n$, counting the middle term once.
Domination by $12a_k$ gives the limit $2\sum a_k$. For fixed $k$ both
orders occur eventually, giving exactly $p_k$. Apply §5.4.

*Needs:* §4.2, §§5.2–5.4; Mathlib `Real.Gamma_pos_of_pos`, `Real.Gamma_add_one`,
`Real.tendsto_sum_range_one_div_nat_succ_atTop`, `tendsto_tsum_of_dominated_convergence`.

**Checks.** At $β=-3/2$, $p_1=1/2$ and $p_2=1/8$. At $β=-1$,
$a_k=1/k$, so $Z_n=(2/n)\sum_{j=1}^{n-1}1/j$. The complete binary limit
already holds at the boundary.

## Downstream consumers

For a fixed number of sampled leaves, §3.1 retains both the initial stem
and every edge length between branch points. The labelled branching law
describes the subtrees when the sample first separates. This is the data
used in [HM, §4.2, Proposition 30] to study reduced trees. The first
step with a single label uses the chain of §3.3. Local convergence of
unscaled root balls and convergence of rescaled measured trees test
different features. For instance, a path of $n$ edges and a path of
$2n$ edges have the same local limit, while dividing their lengths by
$n$ gives heights one and two.

## Scope and ownership

- The finite tree type, its quotient by sibling permutations, its
  order and the comparison with Mathlib's order-theoretic rooted trees
  belong to RungeKuttaOrderTheoryAndBSeries. This roadmap supplies
  statistics and random laws on those shapes. Its finite labels mark
  leaves, distinct from labelling all vertices for tree enumeration.
- BienaymeGaltonWatsonTrees treats plane trees and their BGW laws.
  Here the ordered representation is used to construct measures on
  unordered shapes. The first splits in §4.1 are calculated on the
  unordered image. Counting leaves there is counting vertices with
  outdegree in $\{0\}$, so on the plane side the conditioning agrees
  with degree-count conditioning for this set. We use only the finite
  atom formula for this comparison. The topology in §5.1 forgets all
  sibling orders and permits only finite degrees, including at the root.
- Section 4.4 concerns the finite genealogy of uniform edge cuts.
  Graph min-cut trees, continuum cutting processes, growth-fragmentations
  and partition-valued processes in continuous time are outside this
  roadmap. It treats neither scaling limits of decreasing chains nor
  convergence of rescaled trees in Gromov–Hausdorff–Prokhorov topology.
  The rooted metric comparison in §1.3 uses the finite realization of
  ContinuumRandomTrees.

**Related Lean work.** [Random Trees in Lean, v1.0.1](https://github.com/igor-kortchemski/random-trees-lean/blob/3fe0ebb65a83f140bcdc288df6a00d659476cba3/BGW/Fragmentation/CayleyCutComparison.lean)
defines `BGW.Fragmentation.actualCutCount` and
`BGW.Fragmentation.horizonDistanceMatrix` for marked vertices with coupled
cutting clocks. Section 4.4 takes the complete finite genealogy as its
random variable. Its uniform permutation can equivalently be obtained
by ranking independent identically distributed atomless edge clocks,
by exchangeability and absence of ties.

## Exact supplier contracts

### From RungeKuttaOrderTheoryAndBSeries

[§2.3](../RungeKuttaOrderTheoryAndBSeries/README.md#23-counting),
the finiteness conjunct of `ButcherTree.treeCount_values`, gives
`Finite {t : ButcherTree // t.order = n}` for each natural number $n$.
Section 1.1 uses this to get countability, the hypothesis `hc` of
`tendsto_balls_iff`. The basic shape operations of §2.1 are in Tau Ceti.

### From BienaymeGaltonWatsonTrees

- [§§1.1–1.2](../BienaymeGaltonWatsonTrees/README.md#11-finite-plane-trees-and-forests)
  give the unlabelled plane operations, the node-preserving comparisons
  with both `PlaneTree Unit` and `OrderedTree`, and preservation of size.
  Use their composite in §1.1. The letter translation in §1.3 converts
  the one-based plane addresses.
- [§§1.3–1.4](../BienaymeGaltonWatsonTrees/README.md#13-locally-finite-plane-trees)
  supply the truncation of a canonical locally finite plane tree and
  `LocallyFiniteTree.tendsto_nhds_iff_truncate`, eventual agreement at
  each radius. Sections 1.1 and 5.1 use the finite and infinite projections, respectively.
- [§2.3](../BienaymeGaltonWatsonTrees/README.md#23-the-contour)
  supplies `commonPrefixLength` on words. Adding one to every letter
  in both words preserves it by the recursion.
- [§3.4](../BienaymeGaltonWatsonTrees/README.md#34-finite-trees-and-the-łukasiewicz-walk)
  gives `bgwLaw_singleton` for any probability offspring law, with
  the product over vertices of the finite plane tree.
  [§4.2](../BienaymeGaltonWatsonTrees/README.md#42-conditioning-on-the-size)
  identifies `sizeConditionedLaw` with that product normalized on each
  vertex count and with zero on null counts. Section 4.1 sums the atoms
  after forgetting the order, including for supercritical offspring.

### From ContinuumRandomTrees

[§3.1](../ContinuumRandomTrees/README.md#31-rescaled-plane-trees)
gives the metric `addressDist` on words and the finite rooted realization
`scaledTreeClass` with uniform vertex measure. Use scale one.
The prototype uses the bodies of `commonPrefixLength` and `addressDist`
from the two supplier prototypes at `c52d9ca41`, with the same word type
and formulas.

### From GromovHausdorffProkhorov

[§5.3](../GromovHausdorffProkhorov/README.md#53-the-rooted-class-space)
gives `toRootedGHPSpace` on a nonempty compact metric space with its Borel
σ-algebra, root and probability measure. Section 1.3 uses the full finite
vertex space also for a measure supported on the leaves. A root-preserving
measure-preserving isometry of the entire spaces identifies the classes.

### From SpanningTreesAndShortestPaths

Section 4.4 uses [§5.2](../SpanningTreesAndShortestPaths/README.md#52-cayleys-formula-and-prescribed-degrees),
`card_isTree`. For a nonempty finite type $V$ of cardinality $n$,
the subtype of `SimpleGraph V` satisfying `SimpleGraph.IsTree` has cardinality
$n^{n-2}$ with natural subtraction. We use this for the whole label set
and each nonempty side of the first edge.

### From Tau Ceti

- `TauCeti.Combinatorics.ButcherTree.Basic` supplies `OrderedTree`,
  `ButcherTree.mk`, `out`, `mk_out`, `node`, `children`, `mk_node`,
  `children_node`, `node_children`, `induction_on`, `order` and `order_node`.
- `TauCeti.Combinatorics.Tree.Plane.Address` supplies `PlaneTree Unit`,
  `PlaneTree.rec'`, `vertices`, `nodup_vertices`, `degreeAt` and `height`.
  `TauCeti.Combinatorics.Tree.LocallyFinite` supplies `LocallyFiniteTree`,
  `rootDegree`, `child` and the topology induced by degree functions.

### From Mathlib

Use `Nat.Partition.parts` and its positivity and sum fields, multisets
with their occurrence counts, finite permutations and `Finpartition`.
Use `Measure.pi` for a finite set of occurrences, `Measure.infinitePi`
on countable address sets, `Measure.bind` for mixtures, `Measure.map` for
projection and `ProbabilityTheory.cond` for event conditioning. For weak
convergence the cylinder tests of §5.1 use the clopen-set and π-system
criteria named there. Section 4.4 uses `SimpleGraph.IsTree.card_edgeFinset`
on finite graphs. Sections 4.2 and 5.5 use positivity and the recurrence
of the real Gamma function on positive arguments.

## References

- [H] B. Haas, [*Scaling limits of Markov-Branching trees and applications*](https://arxiv.org/pdf/1605.07873v1),
  arXiv:1605.07873v1, §§2.1–2.3 and §4.1.
- [HM] B. Haas and G. Miermont, [*Scaling limits of Markov branching trees with applications to Galton–Watson and random unordered trees*](https://arxiv.org/pdf/1003.3632v3),
  arXiv:1003.3632v3, §§1.1–1.2, 3.2.4 and 4.2.
- [HMPW] B. Haas, G. Miermont, J. Pitman and M. Winkel,
  [Continuum tree asymptotics of discrete fragmentations and applications to phylogenetic models](https://arxiv.org/pdf/math/0604350v2),
  arXiv:math/0604350v2, §§2.2, 2.4, pp. 7 and 9.
- [P] C. Pagnard, [*Local limits of Markov Branching trees and their volume growth*](https://arxiv.org/pdf/1608.06968v1),
  arXiv:1608.06968v1, §§2.1–2.3, pp. 4–9, §5.1, pp. 28–30 and §5.4.1, p. 40.
- [F] D. J. Ford, [*Probabilities on cladograms: introduction to the alpha model*](https://arxiv.org/pdf/math/0511246v1),
  arXiv:math/0511246v1, Definitions 15–16, Lemma 27, Propositions 41–42.
