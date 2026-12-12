# Roadmap: stable graph regularity

**Summary.** Szemerédi's regularity lemma partitions any large finite graph into boundedly many
parts of almost equal size such that all but a small fraction of the pairs of parts are regular. The
exceptional pairs cannot be avoided in general: half-graphs force them. Malliaris and Shelah proved
that half-graphs are the only obstruction. If a graph does not have the `k`-order property
(Definition 2.3 of their paper, a half-graph pattern of size `k`), then for every `ε` it has an
equipartition into at most `m(ε, k)` parts in which every pair is regular, every pair has density
below `ε` or at least `1 − ε` on its large subsets, and every part is `ε`-excellent, a strong
indivisibility condition. For `0 < ε < 1/2` this is an existence result. For sufficiently large
graphs the construction gives at most `2(8/ε)^t` parts when `ε ≤ 1/4`, and at most `2(4/ε)^(2t)` in
the regular form when `ε ≤ 2/5`, where `t ≤ 2^(k+2) − 2` is the tree bound: polynomial in `1/ε`,
against the tower-type bounds that Szemerédi's lemma requires. The form for graphs of every size
uses at most `max(m, N)` parts, and the calculation gives no polynomial estimate for the size
threshold `N`.

The roadmap formalizes the main result of Malliaris–Shelah, *Regularity lemmas for stable graphs*,
§5, with a repaired proof route for its probabilistic step. It builds on Mathlib's finite graphs,
equipartitions, uniform pairs and edge densities, on Mathlib's Sauer–Shelah lemma for shattered
families, and on Tau Ceti's bounded-differences inequality. It sits beside the Regularity roadmap,
whose Szemerédi-type results it strengthens for stable graphs.

Layer 0 sets up the order property, half-graphs and special trees. Layer 1 bounds the number of
neighbourhood traces. Layer 2 defines good, excellent and uniform sets and proves the bridge from
goodness to excellence. Layer 3 extracts good sets of prescribed sizes, Layer 4 splits good sets
into equal good blocks, Layer 5 assembles the stable regularity lemma, and Layer 6 states it with
Mathlib's regularity.

## Conventions

- **Graphs.** A graph is a Mathlib `SimpleGraph V` with `[DecidableRel G.Adj]`. Malliaris and
  Shelah's graphs are finite; the definitions here allow any vertex type, and the theorems of
  Layers 5–6 take a finite `A ⊆ V`. The vertex quantified in goodness ranges over all of `V`, not
  only over `A`.
- **Votes and disagreement.** For `P : Finset V`, a vertex `b` and `v : Bool`, `disagree G P b v`
  is the set of `a ∈ P` whose adjacency to `b` differs from `v`. A **vote** of `b` on `P` at
  tolerance `η` is a `v` with `#(disagree G P b v) < η · #P`. For `η < 1/2` a vote is unique when
  it exists.
- **Tolerances.** `ε, δ, η, γ, u` are reals in `(0, 1/2)`. Inequalities in the definitions are
  strict, as in the source. For the sampling estimate and the goodness splitting lemma in
  §§4.1–4.2, `η` may be any real and `γ` any positive real.
- **Order property.** Malliaris–Shelah's Definition 2.3: `G` has the `k`-order property when there
  are `a, b : Fin k → V` with `a i ~ b j` and `¬ a j ~ b i` whenever `i < j`. The Notes of
  Malliaris–Shelah use *`k`-edge stable* (no half-graph of length `k` on distinct vertices). A
  half-graph witnesses the `k`-order property with the same `k`, so the non-`k`-order property
  implies `k`-edge stability, which is the direction this roadmap uses.
- **Special trees.** A special tree of height `t` has leaves indexed by branches `Fin t → Bool` and
  internal nodes indexed by their prefixes, encoded as `List Bool`; only prefixes of length less
  than `t` are used. The leaf on branch `η` is adjacent to the node at level `i` on its branch
  exactly when `η i = true`. This is Malliaris–Shelah's Definition 2.11. In the extraction
  argument the leaves lie in a given set while the internal nodes range over all of `V`.
- **Quantifiers.** The bounds `m(ε, k)` and `N(ε, k)` are chosen before the graph and the set
  `A`, as in Malliaris–Shelah's Theorem 5.18.
- **Locators** refer to the published paper (Trans. AMS 366, 2014) unless the Notes are named.

## Layer 0: the order property and special trees

### 0.1 The order property and half-graphs

Define `HasOrderProperty G k` (Definition 2.3) and the half-graph `halfGraph k` on
`Fin k ⊕ Fin k`, in which `inl i ~ inr j` exactly when `i < j`. The half-graph has the `k`-order
property. The order property is monotone in `k` and passes from an induced subgraph to the graph.

*Needs:* Mathlib `SimpleGraph`, `SimpleGraph.induce`.

**Checks.**

- `halfGraph k` has the `k`-order property, with `a i = inl i` and `b j = inr j`.
- Definition 2.3 allows repeated vertices: a graph has the `2`-order property exactly when it has
  an edge `uv`, taking `a 0 = u`, `b 1 = v` and `a 1 = b 0` (irreflexivity gives `¬ a 1 ~ b 0`). A
  convention requiring distinct vertices would differ here; the half-graph direction of the
  Conventions is unaffected.
- A nonempty edgeless graph has the `1`-order property (the condition is vacuous) but not the
  `2`-order property.

### 0.2 Special trees and the tree bound

Define `HasSpecialTreeIn G X t` (leaves in `X`, internal nodes anywhere) and
`HasSpecialTree G t`. Prove the tree bound: a graph without the `k`-order property has no special
tree of height `2^(k+2) − 2`. The route is the Notes' Fact 1.7(1), stated for `k`-edge-stable
graphs, through the implication of the Conventions; Hodges, *Model Theory*, Lemma 6.7.9 gives the
underlying argument.

*Needs:* §0.1.

**Checks.**

- A graph with an edge `uv` has a special tree of height `1`: `b = u`, right leaf `v`, left leaf
  `u` (by irreflexivity `¬ u ~ u`).
- A nonempty edgeless graph has a special tree of height `0` and none of height `1`.

### Examples

- The half-graph `halfGraph k` has the `k`-order property, so no bound stated for graphs without
  it applies to it.
- A graph with an edge has the `2`-order property and a special tree of height `1` (§§0.1–0.2), so
  for `k = 2` the theorems below concern edgeless graphs only.

### Dependencies

§§0.1–0.2 use only Mathlib.

## Layer 1: neighbourhood traces

### 1.1 The trace bound

For finite `A ⊆ V` and `G` without the `k`-order property, the number of distinct traces `A ∩ N(b)`,
for `b ∈ V`, is at most `Σ_{i ≤ k} C(#A, i)` (Claim 2.6). The trace family `traces G A` is the set
of subsets of `A` realized as a trace by some vertex of the whole graph; it is finite for any vertex
type, so `V` need not be finite and every outside vertex still counts. Route: a set shattered by the
traces gives a half-graph on it, hence the `k`-order property, so the family of traces has VC
dimension less than `k`. Mathlib's Sauer–Shelah bound `card_shatterer_le_sum_vcDim` needs a finite
ambient type, so apply it to the family viewed on the finite subtype `↥A`, and bound the trace
family by its shatterer with `Finset.card_le_card_shatterer`. The vertices realizing the traces
still range over all of `V`.

*Needs:* §0.1; Mathlib `Finset.Shatters`, `Finset.vcDim`, `Finset.card_shatterer_le_sum_vcDim`,
`Finset.card_le_card_shatterer`.

**Checks.**

- In `halfGraph n` the traces of the vertices `inr j` on `{inl i}` are the initial segments, `n`
  of them: polynomially many.
- In the bipartite graph between an `n`-set `X` and its power set, joining `x` to `S` when
  `x ∈ S`, the traces on `X` are all `2^n` subsets. This graph has the `n`-order property (the
  chain `Sⱼ = {xᵢ : i < j}` with `aᵢ = xᵢ`, `bⱼ = Sⱼ`), so the hypothesis is needed.

### Dependencies

§1.1 uses Layer 0.

## Layer 2: good, excellent and uniform sets

### 2.1 Definitions

Define `IsGood G η P` (Definition 5.2(1)): every vertex of `V` has a vote on `P` at tolerance `η`.
Define `IsExcellent G ε A` (Definition 5.2(2) with `ε = ζ`): `A` is `ε`-good, and for every `ε`-good
`B` there is `σ` such that fewer than `ε · #A` vertices `a ∈ A` fail to have vote `σ` on `B`. Define
`IsUniformPair G ε A B` (Claim 5.6 with its two tolerances equal): for some `σ`, fewer than `ε · #A`
vertices of `A` fail to have vote `σ` on `B`. Prove that an excellent `A` and a good `B` form a
uniform pair (Claim 5.6 with its two tolerances equal), and that a singleton is excellent
(Remark 5.3).

*Needs:* Mathlib `Finset.filter`, `Finset.card`.

**Checks.**

- When `V` is nonempty, the empty set is not good: `#(disagree G ∅ b v) < η · 0` fails. On an
  empty vertex type the empty set is good at every tolerance, vacuously.
- A singleton `{a}` is `ε`-good and `ε`-excellent for every `ε`.
- In `K_{3,3}` with parts `X, Y`, the set `X` is `ε`-good for every `ε`, with votes `0` from `X`
  and `1` from `Y`.

### 2.2 The bridge from goodness to excellence

Let `V` be nonempty, `0 < δ < 1/2` and `η ≤ δ(1 − 2δ)`. Then every `η`-good set is
`δ`-excellent. Route: given a
`δ`-good test `B`, take the larger class `B₀` of `B` by vote on `A`, with common vote `σ`; a vertex
of `A` voting against `σ` on `B` disagrees with `σ` on more than a `1 − 2δ` fraction of `B₀`;
double counting the disagreeing pairs in `A × B₀` bounds such vertices by `η · #A / (1 − 2δ)`.

*Needs:* §2.1.

**Checks.**

- The slack is needed: §4.2 gives a `1/3`-excellent set that is not `2/5`-excellent, so excellence
  at one tolerance does not give excellence at a larger one.
- Nonemptiness is needed: on an empty vertex type, `∅` is `η`-good, and `∅` is a `δ`-good test with
  which it forms no uniform pair (`0 < 0` fails).

### Dependencies

§2.1 uses only Mathlib; §2.2 uses §2.1.

## Layer 3: extraction

### 3.1 Good sets of prescribed sizes

Let `t ≥ 1`, `q ≥ 1` and `q ≤ s`, and suppose `G` has no special tree of height `t`. Then every
`X` with `#X = q^(t−1) · s` has a `1/q`-good subset of size `q^j · s` for some `j < t`.
Route (contrapositive): a set of size `q^n · s` either has a `1/q`-good subset of size `q^j · s`
with `j ≤ n`, or contains the leaves of a special tree of height `n + 1`. A set that is not
`1/q`-good has a vertex both of whose sides have at least `#X/q` elements; trim each side to the
next prescribed size and recurse; join the two trees under that vertex. At size `s` the two sides
are nonempty because `s ≥ q`.

This is Claim 5.4's tree argument, used to deliver goodness at prescribed sizes rather than
excellence. Its proof is in `Suggested.lean`.

*Needs:* §§0.2, 2.1.

**Checks.**

- `t = 1`: a set that is not `1/q`-good splits into two nonempty sides, a special tree of height
  `1`.

### Dependencies

§3.1 uses Layers 0 and 2.

## Layer 4: splitting

### 4.1 Sampling without replacement

For `n = #P`, `r ∣ n`, `s = n / r`, a set `E ⊆ P` with `#E < η n` and `γ > 0`, the number of
`s`-subsets `S ⊆ P` with `#(S ∩ E) ≥ (η + γ) s` is at most `(n + 1) · exp(−2γ²n/r²) · C(n, s)`.
Route: a uniform `s`-subset has the law of an independent sample at rate `1/r` conditioned on
having `s` elements; since `r ∣ n`, `s` is a mode of `Bin(n, 1/r)`, so the conditioning costs a
factor `n + 1`. For the independent sample, apply Tau Ceti's bounded-differences inequality on
all `n` coordinates with every `cᵢ = 1`.

*Needs:* Tau Ceti `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences`; Mathlib
`ProbabilityTheory.HasSubgaussianMGF`, `Finset.powersetCard`.

### 4.2 The splitting lemma

Fix `k`, `r ≥ 1`, `η` and `γ > 0`. There is `N` such that for every `G` without the `k`-order
property and every `η`-good `P` with `#P ≥ N` and `r ∣ #P`, there is an equipartition of `P` into
`r` blocks, each `(η + γ)`-good. Route: a block of a uniform equipartition is a uniform `s`-subset;
apply §4.1 to each exceptional set `E_b`, which depends only on the trace of `b` on `P` and its
vote. For each realized trace choose one vote witnessing that `P` is `η`-good; every vertex with
that trace uses it, so there is at most one exceptional set per trace, and the vote need not be
unique. Union-bound over the traces of §1.1 and the `r` blocks. Only `γ > 0` is used. The related
public repository `regularity-lemmata` proves this composition step in counting form:
`RegularityLemmata.exists_equiv_forall_blocks_window` gives one equal-block partition controlling
every set of a finite family once the total count of violations is small enough. Corollary: if
`η + γ ≤ δ(1 − 2δ)`, the blocks are `δ`-excellent (§2.2).

*Needs:* §§1.1, 2.1, 2.2, 4.1.

**Checks.**

- Claim 5.13(3) of the paper, which splits an `ε`-excellent set into `ε′`-excellent pieces for
  every `ε′ > ε`, is false already for `r = 1`. Take `A` of seven vertices, four isolated and
  `a₁, a₂, a₃`, and vertices `b₁, b₂, b₃` with `aᵢ ~ bⱼ` exactly when `i ≠ j`. Then `A` is
  `1/3`-excellent but not `2/5`-excellent: `{b₁, b₂, b₃}` is a `2/5`-good test on which `a₁, a₂, a₃`
  vote `1` and the four isolated vertices vote `0`, a minority of `3/7 > 2/5`. Raising the
  tolerance admits new tests. Replacing each vertex of `A` by twins gives arbitrarily large
  examples with seven neighbourhood types. The Notes' Corollary 1.16 (p. 421) repeats the claim
  for `k`-edge-stable graphs, and the same example refutes it: with seven neighbourhood types it
  has no half-graph of size `8`. This lemma therefore splits goodness and reaches excellence only
  through §2.2.

### Dependencies

§4.1 uses only the libraries; §4.2 uses Layers 1–2 and §4.1.

## Layer 5: assembly

### 5.1 Balanced redistribution

If `B` is `η`-good, then for every set `L` and vertex `b`, the vote of `b` on `B` has fewer than
`η · #B + #L` disagreements on `B ∪ L`; hence a nonempty `η`-good `B` makes `B ∪ L`
`(η + #L/#B)`-good. Its proof is in `Suggested.lean`.

*Needs:* §2.1.

### 5.2 The stable regularity lemma

Theorem 5.18, with the published quantifiers: for every `k` and `0 < ε < 1/2` there are `m` and
`N` such that for every graph `G` without the `k`-order property and every finite `A` with
`#A ≥ N`, there is an equipartition of `A` into at most `m` parts, each `ε`-excellent, with every
pair of parts `(ε, ε)`-uniform. The form for every `A` follows with at most `max(m, N)` parts,
using singletons below `N`.

Route, carrying goodness throughout and proving excellence once, on the finished parts. Write
`t` for the tree bound of §0.2 and take first `0 < ε ≤ 1/4`, `q = ⌈6/ε⌉`, `s = ⌊#A / q^t⌋`,
`γ = ε/24`.

1. Extraction: repeatedly apply §3.1 to `q^(t−1) s` of the remaining vertices, removing the
   `1/q`-good set found, until fewer than `q^(t−1) s` remain; the leftover `R` is below `#A / q`.
2. Sampling: split each extracted set of size `q^j s` into `q^j` blocks of size `s`, each
   `(1/q + γ)`-good, by §4.2. There are `K = (#A − R)/s` blocks.
3. Redistribution: add the `R` leftover vertices, at most `⌈R/K⌉` to a block (§5.1). Every final
   part is `η_fin`-good with
   `η_fin ≤ 1/q + γ + ⌈R/K⌉/s < ε (1/6 + 1/24 + 4/23 + 1/24) = (39/92) ε < ε/2 ≤ ε(1 − 2ε)`.
4. Bridge: by §2.2 every final part is `ε`-excellent, and by §2.1 every pair is uniform.

The threshold `N(k, ε)` scales the sampling thresholds, because §4.2 is applied to pieces of size
`q^j s` with `s = ⌊#A/q^t⌋`. For each of the finitely many heights `t ≤ 2^(k+2) − 2`, take `S_t` at
least `q`, `⌈24/ε⌉` and every threshold of §4.2 for `r = q^j`, `j < t`, and set
`N = max_t q^t (S_t + 1)`. Then `s ≥ S_t`, which gives the sampling sizes, `s ≥ q`, `1/s ≤ ε/24` and
`#A > 2 q^t`, the rounding slack used in the bound `39/92`. For `t = 1` the graph is edgeless and
one part suffices. For `ε ∈ (1/4, 1/2)` run the construction at a working `ε′ ≤ 1/4` with
`ε′/2 ≤ ε(1 − 2ε)`.

*Needs:* §§0.2, 2.2, 3.1, 4.2, 5.1.

**Checks.**

- The arithmetic `1/6 + 1/24 + 4/23 + 1/24 = 39/92 < 1/2` gives the strict inequality.

### 5.3 The bound on the number of parts

For `0 < ε ≤ 1/4`, a graph without the `k`-order property and without a special tree of height
`t`, and `#A ≥ N(k, ε, t)`, the construction of §5.2 gives at most `2 (8/ε)^t` parts. This is
within the published bound `(3 + ε)(8/ε)^(k∗∗)` of Theorem 5.18(4), for `ε < 2^(−k∗∗)`. The count
is `K ≤ #A/s < 2 q^t` once `#A > 2 q^t`, and `q ≤ 8/ε`. This bound is a target supported by the
parameter calculation of §5.2.

*Needs:* §5.2.

### Dependencies

§5.1 uses Layer 2; §§5.2–5.3 use Layers 0–4 and §5.1.

## Layer 6: the regular form

### 6.1 Uniform pairs are regular

If `(A, B)` is `(u, u)`-uniform and `u ≤ ε²/2`, then `A, B` is `ε`-uniform in Mathlib's sense
(`SimpleGraph.IsUniform`), and every `A′ ⊆ A`, `B′ ⊆ B` with `#A′ ≥ ε #A`, `#B′ ≥ ε #B` has edge
density below `ε` or at least `1 − ε` (Claim 5.17(1)–(2), applied with both uniformity tolerances
equal to `u` and the large-subset threshold `ξ = ε`). Route: the disagreeing pairs number fewer than
`2u · #A · #B`, and fewer than `(2u/ε) · #A′ · #B′` on `A′ × B′`; both densities lie within
`2u/ε ≤ ε` of the common vote.

*Needs:* §2.1; Mathlib `SimpleGraph.IsUniform`, `SimpleGraph.edgeDensity`.

### 6.2 Conclusion 5.19

For every `k` and `0 < ε < 1/2` there are `m` and `N` such that for every graph `G` without the
`k`-order property and every finite `A` with `#A ≥ N`, there is an equipartition of `A` into at
most `m` parts, each `ε`-excellent, with every pair of distinct parts `ε`-regular and of density
below `ε` or at least `1 − ε` on all subsets of relative size at least `ε`. Route: apply §5.2 at
`u = min(ε²/2, ε(1 − 2ε))`. Regularity follows from §6.1, since `2u/ε ≤ ε`. Excellence follows
from the theorem of §5.2 itself: its parts are `u`-excellent, hence `u`-good, and
`u ≤ ε(1 − 2ε)`, so §2.2 applies at `ε`. For `ε ≤ 2/5`,
`u = ε²/2`, and the construction gives at most `2 (4/ε)^(2t)` parts, within the published
`(3 + ε²/2)(4/ε)^(2k∗∗)`; this bound is a target supported by the same calculation, and its
Lean statement returns the regularity, the density dichotomy and the excellence on the same
partition.

*Needs:* §§2.2, 5.2, 5.3, 6.1.

**Checks.**

- Half-graphs show that the hypothesis is needed: Szemerédi's lemma admits exceptional pairs, and
  the half-graph forces them (§1 of the paper, p. 1552).

### Dependencies

§6.1 uses Layer 2; §6.2 uses Layer 5 and §6.1.

## Downstream consumers

None at present.

## Scope and ownership

This roadmap owns the order property and special trees for graphs, the trace bound, good,
excellent and uniform sets, the bridge lemma, prescribed-size extraction, the splitting lemma and
its sampling estimate, and the stable regularity lemma with its regular form and bounds.

It covers §5 of Malliaris–Shelah only. The paper's §§3–4 (partitions whose number of parts grows
with the size of the graph, and the dependent case) are outside it, as is any extension beyond
graphs. The Regularity roadmap's Szemerédi-type results are related but not consumed.

The public repository `regularity-lemmata` (at commit `8e24d2db`) is related work, not a supplier.
Its `RegularityLemmata.card_setFamily_le_sum_choose_of_subset` gives the counting bound of §1.1 for
any finite family of subsets of `A`, over an infinite ambient type too, and so applies to
`traces G A`; the graph-specific step from the absence of the `k`-order property to the VC bound is
this roadmap's. Its binomial-moment tail bounds and simultaneous equal-block sampling bear on
§4.2; the conditioning-and-McDiarmid route of §4.1 is kept, since deriving its exponential bound
from those tails is not done there.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph`, `SimpleGraph.induce`, `SimpleGraph.edgeDensity`, `SimpleGraph.IsUniform`;
  `Finpartition`, `Finpartition.IsEquipartition`.
- `Finset.Shatters`, `Finset.shatterer`, `Finset.vcDim`, `Finset.card_shatterer_le_sum_vcDim`
  (Sauer–Shelah), for §1.1.
- `ProbabilityTheory.HasSubgaussianMGF` and its tail bound `measure_ge_le`, for §4.1.

### From Tau Ceti

- `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences` (McDiarmid's inequality for a
  product of identical probability spaces), for §4.1. It handles independent coordinates only;
  sampling without replacement goes through the conditioning of §4.1.

## References

| Targets | Source and locator |
| --- | --- |
| §0.1 order property | Malliaris–Shelah, Definition 2.3 |
| §0.2 special trees, tree bound | Malliaris–Shelah, Definition 2.11; Notes, Fact 1.7(1); Hodges, Lemma 6.7.9 |
| §1.1 trace bound | Malliaris–Shelah, Claim 2.6 |
| §2.1 good, excellent, uniform | Malliaris–Shelah, Definition 5.2, Remark 5.3, Claim 5.6 (two tolerances equal) |
| §2.2 bridge | A derived lemma of this roadmap |
| §3.1 extraction | Malliaris–Shelah, Claim 5.4 (the tree argument, here delivering goodness) |
| §§4.1–4.2 splitting | A derived replacement for Malliaris–Shelah, Claim 5.13(3), and Notes, Corollary 1.16, both false as stated (§4.2 Checks) |
| §§5.2–5.3 assembly and bound | Malliaris–Shelah, Theorem 5.18 (statement and bound); the route is this roadmap's |
| §6.1 uniform implies regular | Malliaris–Shelah, Claim 5.17(1)–(2), with both tolerances `u` and `ξ = ε` |
| §6.2 regular form | Malliaris–Shelah, Conclusion 5.19 |

- M. Malliaris and S. Shelah, [*Regularity lemmas for stable graphs*](https://shelah.logic.at/files/95896/978.pdf),
  Trans. Amer. Math. Soc. 366 (2014), no. 3, 1551–1585 (arXiv 1102.3904).
- M. Malliaris and S. Shelah, [*Notes on the stable regularity lemma*](https://shelah.logic.at/files/217705/notes_on_the_stable_regularity_lemma.pdf),
  Bull. Symb. Logic 27 (2021), no. 4.
- W. Hodges, *Model Theory*, Cambridge University Press, 1993.
- C. Freer, [`regularity-lemmata`](https://github.com/cameronfreer/regularity-lemmata/tree/8e24d2db2c11ee6ae9e61ad2d70a6c01c4303c90),
  commit `8e24d2db`: `RegularityLemmata/Finite/VCTrace.lean`,
  `RegularityLemmata/Partition/HypergeometricTail.lean`,
  `RegularityLemmata/Partition/SimultaneousSampling.lean`.
