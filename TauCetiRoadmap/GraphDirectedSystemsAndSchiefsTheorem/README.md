# Roadmap: graph-directed systems and Schief's theorem

**Summary.** This roadmap continues the theory of self-similar sets of FractalGeometry in two
directions. The first is the converse of the theorem of Moran and Hutchinson. Let finitely many
similarities of a finite-dimensional real normed space have ratios `rᵢ` in `(0, 1)`, let
`K` be their attractor and `s` the similarity dimension, the real number with `Σ rᵢ^s = 1`.

- *Schief's theorem.* The open set condition holds if and only if `K` has positive `s`-dimensional
  Hausdorff measure, and then the open set can be chosen to meet `K` (the strong open set
  condition).
- *Self-similar sets of positive volume.* If `s` equals the dimension `n` of the space and `K` has
  positive `n`-dimensional Hausdorff measure, then `K` is the closure of its interior.

The second direction is the graph-directed systems of Mauldin and Williams: a finite directed
multigraph whose edges carry contractions, each edge mapping the set of its target vertex into the
set of its source vertex. Each edge has a ratio in `(0, 1)` bounding the Lipschitz constant of its
map, and `A_β` is the matrix whose `(u, w)` entry is the sum of `r_e^β` over the edges from `u` to
`w`.

- *Invariant sets.* On a nonempty complete metric space, if every vertex is the source of an edge,
  there is exactly one family of nonempty compact sets `K_v`, one per vertex, such that each `K_v`
  is the union of the images of the sets of the targets of the edges leaving `v`. This follows
  from the contraction mapping theorem; it is proved in full here and is not a target.
- *Dimension.* If the graph has a vertex and every vertex is the source of an edge, the spectral
  radius of `A_β` is a continuous strictly decreasing function of `β`, at least `1` at `β = 0`, and
  equals `1` at exactly one exponent `s`. If the graph is moreover strongly connected, every `K_v`
  has finite `s`-dimensional Hausdorff measure. If moreover the maps are similarities of a
  finite-dimensional real normed space satisfying the graph-directed open set condition, every `K_v`
  has positive `s`-dimensional Hausdorff measure and Hausdorff dimension `s`.

An ordinary iterated function system is the graph with one vertex: then `A_β` is the number
`Σ rᵢ^β`, and the dimension theorem reduces to the measure part and the Hausdorff-dimension part of
FractalGeometry's theorem of Moran and Hutchinson.

The roadmap builds on Tau Ceti's iterated function systems, whose systems, attractors, similarity
systems and maps of words it uses unchanged, and whose upper bound for the Hausdorff measure of an
attractor enters the routes; on FractalGeometry, whose open set condition it uses unchanged and
whose Moran–Hutchinson theorem enters the routes; on Tau Ceti's Perron–Frobenius theory of
nonnegative matrices, whose Collatz–Wielandt bounds replace the large-deviation argument of the
source for the exponent `s` and whose theorem for irreducible matrices enters Layer 5; on Tau Ceti's
invariance of domain, which makes every similarity of the space surjective; and on Mathlib's
Hausdorff measure and the Hausdorff metric on nonempty compact sets.

Layer 1 below bounds the Hausdorff measure on a self-similar set by every cover and shows that
cylinders overlap in null sets; Layer 2 proves Schief's theorem and its corollary; Layers 3, 4 and 5
treat graph-directed systems: invariant sets (definitions, and their existence, which is not a
target), the Perron root, and dimension.

## Conventions

- Iterated function systems, their attractors and similarity systems are Tau Ceti's
  `TauCeti.IFS`, `TauCeti.IFS.IsAttractor` and `TauCeti.IFS.IsSimilarity`
  (`TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean` and `Similarity/Basic.lean`
  there): a system has maps `F i` and prescribed ratios `rᵢ = F.ratio i ∈ (0, 1)` that bound their
  Lipschitz constants. The ratio is data, and `TauCeti.IFS.IsSimilarity` says the maps are
  similarities with exactly these ratios. `IFS.OpenSetCondition` is the open set condition of
  FractalGeometry 4.4, stated on `TauCeti.IFS`.
- Tau Ceti's lemmas on an attractor `hK : F.IsAttractor K` and on a similarity system
  `hF : F.IsSimilarity` are cited as Lean's dot notation uses them, `hK.foo` and `hF.foo`: these
  are the declarations `foo` in the namespace of the attractor structure `TauCeti.IFS.IsAttractor`
  and of the similarity structure `TauCeti.IFS.IsSimilarity`, found in the files of the folder
  `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/` that "From Tau Ceti" lists with them (the
  structures themselves are in `Basic.lean` and `Similarity/Basic.lean` there).
- A word `w = i₁ ⋯ iₖ` has the map `f_w = F i₁ ∘ ⋯ ∘ F iₖ` (Tau Ceti `TauCeti.IFS.wordMap`; the
  first letter applied last; the empty word gives the identity), the ratio `r_w = rᵢ₁ ⋯ rᵢₖ` (Tau
  Ceti `TauCeti.IFS.wordRatio`), and, for an attractor `K`, the cylinder
  `K_w = f_w(K)`. Two words are *incomparable* when neither is a prefix of the other. `w⁻` is `w`
  with its last letter removed. For `0 < b < 1` the *cut-set* `π_b` is the set of nonempty words `w`
  with `r_w ≤ b < r_(w⁻)`, Tau Ceti's `TauCeti.IFS.stoppingWords F b`. `r_min` and `r_max` are the
  least and largest ratio.
- The *similarity dimension* is a real `s` with `Σ rᵢ^s = 1`; for a nonempty finite index type it
  exists, is unique and is nonnegative (Tau Ceti `NNReal.existsUnique_sum_rpow_eq_one`,
  `NNReal.nonneg_of_sum_rpow_eq_one`). Statements take any such `s`, with the sum computed in `ℝ`;
  Tau Ceti's lemmas take it in `ℝ≥0`, which is the same condition, the coercion being injective
  and compatible with sums and powers.
- `μH[s]` and `dimH` are Mathlib's Hausdorff measure (no normalising constant, `μH[0]` the counting
  measure) and dimension; `diam` is the diameter, with values in `[0, ∞]` where it enters a sum;
  `d_H` is the Hausdorff distance; the open `ε`-neighbourhood of a set `A` is the set of points at
  distance less than `ε` from `A`.
- A *graph-directed system* `G : GraphIFS V ι X` has a vertex type `V`, an edge type `ι`, a source
  and a target `src e`, `tgt e` for each edge, and for each edge a map `T_e = G e` with a prescribed
  ratio `r_e ∈ (0, 1)` bounding its Lipschitz constant. The map of `e` carries the set of `tgt e`
  into the set of `src e`. A *path from `v`* is a word `e₁ ⋯ eₖ` of edges with `src e₁ = v` and
  `tgt eⱼ = src eⱼ₊₁`; its map is `T_σ = T_(e₁) ∘ ⋯ ∘ T_(eₖ)`, its ratio `r_σ` is the product of the
  ratios, and its end `tgt σ` is `tgt eₖ` (the empty path at `v` ends at `v`). `Π_b(v)` is the set
  of nonempty paths `σ` from `v` with `r_σ ≤ b < r_(σ⁻)`.
- `A_β = G.weightMatrix β` has `(u, w)` entry `Σ r_e^β` over the edges from `u` to `w`. The graph is
  *strongly connected* when `A_0`, the matrix of edge counts, is irreducible in Mathlib's sense,
  that is, every vertex is joined to every vertex by a path of positive length. The *Perron root*
  `Φ(β) = G.perronRoot β` is the spectral radius of `A_β` viewed as a complex matrix.
- Throughout, the index and edge types are finite where a statement sums over them, and spaces carry
  their Borel σ-algebras where a statement uses `μH`.

## Layer 1: Hausdorff measure on a self-similar set

### 1.1 Words and the open set condition

Copy from FractalGeometry 4.4 the body of `IFS.OpenSetCondition` verbatim, stated on Tau Ceti's
`TauCeti.IFS`. The routes below use the following facts of Tau Ceti on words and cut-sets; `ι` is
finite and `K` is an attractor.

- `f_w` is Lipschitz with constant `r_w` (`TauCeti.IFS.lipschitzWith_wordMap`), `r_w ≤ r_max^k` for
  a word of length `k` (`TauCeti.IFS.wordRatio_le_maxRatio_pow`), `K_w ⊆ K`
  (`hK.wordMap_image_subset`), and `K` is the union of the cylinders `K_w`
  over the words of each fixed length (`hK.iUnion_wordMap_image_eq`).
- When `F` is a similarity system, `f_w` multiplies distances by `r_w`
  (`hF.dist_wordMap`) and `μH[d]` by `r_w^d` for `d ≥ 0`
  (`hF.hausdorffMeasure_wordMap_image`).
- When `Σ rᵢ^s = 1`, `Σ r_w^s = 1` over the words of each length
  (`TauCeti.IFS.sum_wordRatio_ofFn_rpow`) and over every finite set of words such that each sequence
  has exactly one of them as a prefix (`TauCeti.IFS.sum_wordRatio_rpow_eq_one`).
- For `0 < b < 1`, `π_b` is finite (`TauCeti.IFS.finite_stoppingWords`), no element of it is a
  proper prefix of another (`TauCeti.IFS.eq_of_prefix_of_mem_stoppingWords`), every sequence has
  exactly one prefix in it (`TauCeti.IFS.existsUnique_ofFn_mem_stoppingWords`),
  `K = ⋃ K_w` over `w ∈ π_b` (`hK.iUnion_stoppingWords_image_eq`), when
  `Σ rᵢ^s = 1` the sum `Σ r_w^s` over `π_b` is `1` (`TauCeti.IFS.sum_wordRatio_rpow_stoppingWords`),
  and every `w ∈ π_b` has `r_w > b · r_min` (`TauCeti.IFS.mul_iInf_ratio_lt_wordRatio`).

**Checks.**

- `TauCeti.IFS.wordMap F [i, j]` is `F i ∘ F j`, not `F j ∘ F i`: for `x ↦ x/3` and `x ↦ (x + 2)/3`
  the word `[0, 1]` maps `0` to `2/9`, and `[1, 0]` maps it to `2/3`.

*Needs:* FractalGeometry 4.4; Tau Ceti `TauCeti.IFS`, `TauCeti.IFS.wordMap`,
`TauCeti.IFS.stoppingWords`.

### 1.2 The Hausdorff measure is bounded by every cover

Let `ι` be finite, `F : IFS ι X` on a metric space, `K` an attractor and `Σ rᵢ^s = 1`. Prove
`IFS.hausdorffMeasure_le_tsum`: for every `A ⊆ K` and every countable cover `(tₙ)` of `A`, with no
bound on the diameters, `μH[s] A ≤ Σ (diam tₙ)^s`, the sum over the nonempty `tₙ` (Bishop and Peres,
Proposition 2.1.3(i) and (ii), p. 50, for similarities and `μH[s]`-measurable `A`). The maps need
only the Lipschitz bounds, and `A` is arbitrary; the route is proved here.

*Route.* By Tau Ceti `NNReal.nonneg_of_sum_rpow_eq_one`, `s ≥ 0`. If `s = 0` then `ι` has one
element, since `Σ rᵢ^0` is the
number of indices; then `K = F i '' K` gives `diam K ≤ rᵢ · diam K`, so `K` is a point, and
`μH[0] A ≤ 1` (the cover of `A` by itself) is at most the sum when `A` is nonempty. Let `s > 0`. By
Tau Ceti `hK.hausdorffMeasure_le`, `μH[s] K ≤ (diam K)^s < ∞`.

(a) The case `A = K`, any cover `(Wₘ)` of `K` with finite sum `S`. Each nonempty `Wₘ` has
`diam Wₘ ≤ S^(1/s)`. For each `k`, the sets `f_w(Wₘ)`, `|w| = k`, cover `K = ⋃ f_w(K)`, have
diameter at most `r_max^k · S^(1/s)`, and `Σ_w Σₘ (diam f_w(Wₘ))^s ≤ Σₘ (diam Wₘ)^s Σ_w r_w^s = S`.
Mathlib's `MeasureTheory.Measure.hausdorffMeasure_le_liminf_tsum`, with these covers and `k → ∞`,
gives `μH[s] K ≤ S`.

(b) General `A ⊆ K` and a cover `(tₙ)` of finite sum `S`; fix `η > 0`. Replace each nonempty `tₙ` by
its open `δₙ`-neighbourhood `tₙ'`, of diameter at most `diam tₙ + 2δₙ`, with `δₙ` so small that
`(diam tₙ + 2δₙ)^s ≤ (diam tₙ)^s + η 2^(−n)`. The union `O` of the `tₙ'` is open and contains `A`.
By `MeasureTheory.Measure.hausdorffMeasure_apply` there is a cover `(uₘ)` of `K \ O` with
`Σ (diam uₘ)^s ≤ μH[s](K \ O) + η`. The family `(tₙ')` together with `(uₘ)` covers `K`, so (a) gives
`μH[s] K ≤ S + μH[s](K \ O) + 2η`. Since `K ∩ O` is a Borel set,
`μH[s] K = μH[s](K ∩ O) + μH[s](K \ O)`, all finite; so `μH[s] A ≤ μH[s](K ∩ O) ≤ S + 2η`.

**Checks.**

- `x ↦ x/2`, `x ↦ (x + 1)/2`, `s = 1`: `A = K = [0, 1]` covered by itself gives `μH[1][0, 1] ≤ 1`,
  with equality.
- The inclusion `A ⊆ K` is needed: `{0, 1} ⊆ ℝ` covered by itself has sum `1 = 1^0`, while
  `μH[0]{0, 1} = 2`. It lies in no attractor of a system with `s = 0`, whose attractor is a point.
- The exponent is needed: for `x ↦ x/2`, `x ↦ (x + 1)/2` and the exponent `1/2`, the cover of
  `[0, 1]` by itself has sum `1`, while `μH[1/2][0, 1] = ∞`.

*Needs:* 1.1; Tau Ceti `NNReal.nonneg_of_sum_rpow_eq_one`,
`hK.hausdorffMeasure_le`;
Mathlib `MeasureTheory.Measure.hausdorffMeasure_le_liminf_tsum`,
`MeasureTheory.Measure.hausdorffMeasure_apply`, `LipschitzWith.ediam_image_le`.

### 1.3 Overlaps of cylinders are null

Let `ι` be finite, `F : IFS ι X` on a metric space, `K` an attractor and `Σ rᵢ^s = 1`. Prove
`IFS.hausdorffMeasure_inter_wordMap_eq_zero`: for incomparable words `σ`, `τ`,
`μH[s](K_σ ∩ K_τ) = 0` (Bishop and Peres, Proposition 2.1.3(iii), p. 50, for similarities). The maps
need only the Lipschitz bounds; the route is proved here.

*Route.* Let `N = max(|σ|, |τ|)` and `Π` the set of words consisting of `σ`, `τ` and the words of
length `N` having neither as a prefix. Every word of length `N` either is in `Π` or extends `σ` or
`τ` (not both, by incomparability), so every sequence has exactly one prefix in `Π`, `K = ⋃ K_w`
over `w ∈ Π` (1.1), and `Σ r_w^s` over `Π` is `1` (Tau Ceti
`TauCeti.IFS.sum_wordRatio_rpow_eq_one`). With
`μH[s](f_w(K)) ≤ r_w^s μH[s] K` (Mathlib `LipschitzWith.hausdorffMeasure_image_le`, `s ≥ 0`) and
`μH[s](K_σ ∪ K_τ) = μH[s] K_σ + μH[s] K_τ − μH[s](K_σ ∩ K_τ)` for these compact sets of finite
measure, `μH[s] K ≤ Σ_(w ∈ Π) r_w^s μH[s] K − μH[s](K_σ ∩ K_τ) = μH[s] K − μH[s](K_σ ∩ K_τ)`. Since
`μH[s] K < ∞` (Tau Ceti `hK.hausdorffMeasure_lt_top`), the overlap is null.

**Checks.**

- `x ↦ x/2`, `x ↦ (x + 1)/2`: the cylinders of the two letters meet in `{1/2}`, of length `0`.
- The map `x ↦ x/2` taken twice: `K = {0}`, `s = 1`, the two one-letter cylinders are both `{0}`,
  and `μH[1]{0} = 0`, as the theorem says although the cylinders coincide.
- Incomparability is needed: for `x ↦ x/2`, `x ↦ (x + 1)/2`, the empty word and the word of the
  second letter give `[0, 1] ∩ [1/2, 1]`, of length `1/2`.

*Needs:* 1.1; Tau Ceti `TauCeti.IFS.sum_wordRatio_rpow_eq_one`,
`hK.hausdorffMeasure_lt_top`; Mathlib
`LipschitzWith.hausdorffMeasure_image_le`, `MeasureTheory.measure_union_add_inter`.

### Examples

For the Cantor system `x ↦ x/3`, `x ↦ (x + 2)/3` and `s = log 2 / log 3`, 1.2 says that every cover
of the Cantor set has `Σ (diam tₙ)^s ≥ μH[s] C`; the cover by `[0, 1]` alone gives `μH[s] C ≤ 1`.

### Dependencies

§1.1 uses FractalGeometry 4.4; §§1.1–1.3 use Tau Ceti's iterated function systems and Mathlib's
Hausdorff measure.

## Layer 2: Schief's theorem

### 2.1 Positive measure implies the open set condition

Define `IFS.StrongOpenSetCondition F K`: there is an open set `U` meeting `K` with `F i '' U ⊆ U`
for all `i` and pairwise disjoint images `F i '' U`. Let `E` be a finite-dimensional real normed
space, `ι` finite, `F : IFS ι E` a similarity system, `K` an attractor and
`Σ rᵢ^s = 1`. Prove `IFS.tfae_openSetCondition`: the open set condition, the strong open set
condition and `0 < μH[s] K` are equivalent (Schief 1994, as cited by Bishop and Peres; Bishop and
Peres, Theorem 9.6.1, pp. 290–293, in `ℝᵈ`, which states that positive measure gives the open set
condition; that the open set built in its proof meets `K`, the strong condition, is observed in step
(5) below).

*Route.* The strong condition gives the open set condition, its set being nonempty; the open set
condition gives `0 < μH[s] K` by FractalGeometry 4.4 (stated there on its own copy of the
structure, whose fields, attractors and similarity condition are those of `TauCeti.IFS`; its open
set condition is the one of 1.1). The
converse is Schief's theorem, by the five steps of Bishop and Peres, written for a normed space. A
similarity of ratio `r > 0` of `E` is surjective (below), hence a homeomorphism whose inverse is a
similarity of ratio `1/r`; it maps open sets to open sets, the complement of `f(U)` onto the image
of the complement of `U`, and the open `ε`-neighbourhood of `A` onto the open `rε`-neighbourhood of
`f(A)`.

(0) Reductions. If `s = 0`, `ι` has one element and `K` is a fixed point `p` (as in 1.2); the ball
of radius `1` about `p` is mapped into itself, so all three conditions hold. Let `s > 0`. Then
`μH[s] K > 0` forces `K` to have more than one point, and `E ≠ 0`. A homothety `h` of ratio
`1/diam K` conjugates `F` to similarities `h ∘ F i ∘ h⁻¹` with the same ratios, attractor
`h(K)` of diameter `1`, positive measure, and open set conditions carried back by `h⁻¹`; so assume
`diam K = 1`. Write `θ = r_min`. By Tau Ceti `hK.hausdorffMeasure_lt_top`,
`0 < μH[s] K < ∞`.

(1) As `μH[s] K > 0`, `hausdorffMeasure_apply`, open neighbourhoods and the compactness of `K` give
finitely many open sets `U₁, …, Uₘ` covering `K` with `Σ (diam Uⱼ)^s ≤ (1 + θ^s) μH[s] K`; their
union `U` is bounded and `δ = dist(K, E \ U) > 0`. Claim: if `σ`, `τ` are incomparable with
`r_τ > θ r_σ`, then `d_H(K_σ, K_τ) ≥ δ r_σ`. Otherwise every point of `K_τ` is within `δ r_σ` of
`K_σ`, so `K_τ ⊆ f_σ(U)` and `K_σ ∪ K_τ ⊆ ⋃ⱼ f_σ(Uⱼ)`. By 1.2,
`μH[s](K_σ ∪ K_τ) ≤ Σ (r_σ diam Uⱼ)^s ≤ r_σ^s (1 + θ^s) μH[s] K`, while by 1.3 and the scaling of
`μH[s]` under similarities (Tau Ceti `hF.hausdorffMeasure_wordMap_image`)
`μH[s](K_σ ∪ K_τ) = (r_σ^s + r_τ^s) μH[s] K > r_σ^s (1 + θ^s) μH[s] K`.

(2) Fix `0 < ε < 1` with `(1 + 2ε) r_max < 1`; let `G` be the open `ε`-neighbourhood of `K` and
`G_v = f_v(G)`, of diameter `r_v diam G ∈ [r_v, (1 + 2ε) r_v]`. For a nonempty word `v`,
`diam G_v < 1`; let `Γ(v)` be the set of `σ ∈ π_(diam G_v)` with `K_σ ∩ G_v ≠ ∅`. Fix `c ∈ K` and
`B` the closed ball of radius `2 + 3ε` about `c`. For `σ ∈ Γ(v)` every point `y ∈ K_σ` is within
`diam K_σ = r_σ ≤ diam G_v` of `G_v`, so `f_v⁻¹(y)` is within `diam G ≤ 1 + 2ε` of `G`, within
`1 + 3ε` of `K`, and in `B`. Distinct `σ`, `τ` in `Γ(v)` are incomparable (1.1) with
`r_τ > θ · diam G_v ≥ θ r_σ`, so by (1) `d_H(K_σ, K_τ) ≥ δ r_σ > δ θ r_v`, and
`d_H(f_v⁻¹ K_σ, f_v⁻¹ K_τ) > δθ`. The nonempty compact subsets of the compact ball `B` are totally
bounded for `d_H` (Mathlib
`TopologicalSpace.NonemptyCompacts.totallyBounded_subsets_of_totallyBounded`), so the number of
`δθ`-separated ones is bounded by some `γ`, and `#Γ(v) ≤ γ` for every nonempty `v`. Fix a nonempty
`v` with `#Γ(v)` largest.

(3) For every word `σ`, `Γ(σv) = {στ : τ ∈ Γ(v)}`: applying `f_σ` to `r_τ ≤ diam G_v < r_(τ⁻)` and
to `K_τ ∩ G_v ≠ ∅` shows `στ ∈ Γ(σv)`; `τ ↦ στ` is injective, and maximality of `#Γ(v)` makes it
onto.

(4) For letters `i ≠ j` and every word `σ`, `dist(K_j, K_(iσv)) ≥ ε r_(iσv)`. Let
`b = diam G_(iσv)`. Every element of `Γ(iσv)` begins with `i` by (3), so for each `jτ ∈ π_b` the set
`K_(jτ)` misses `G_(iσv)`, the open `ε r_(iσv)`-neighbourhood of `K_(iσv)`. By 1.1, `K_j` is the
union of these `K_(jτ)`: the prefix in `π_b` of a word beginning with `j` begins with `j`.

(5) Let `G*` be the open `ε/2`-neighbourhood of `K` and `V = ⋃_σ f_(σv)(G*)` over all words `σ`.
Then `V` is open, `F i '' V = ⋃_σ f_(iσv)(G*) ⊆ V`, and `V ⊇ f_v(K) = K_v`, so `V` meets `K`. If
`y ∈ f_(iσv)(G*) ∩ f_(jτv)(G*)` with `i ≠ j`, there are `y₁ ∈ K_(iσv)` and `y₂ ∈ K_(jτv) ⊆ K_j` with
`dist(y, y₁) < (ε/2) r_(iσv)` and `dist(y, y₂) < (ε/2) r_(jτv)`; if `r_(iσv) ≥ r_(jτv)` then
`dist(y₁, y₂) < ε r_(iσv)`, against (4), and symmetrically otherwise. So the images are disjoint.

- The set `V` of (5) lies in the open `ε/2`-neighbourhood of `K`, so it is bounded.
- Every similarity `f` of ratio `r > 0` of a finite-dimensional real normed space `E` is surjective,
  the trivial space included. It is continuous and injective, so its range is open by Tau Ceti's
  invariance of domain (`Continuous.isOpenEmbedding_of_injective`, with `E` charted on itself); it
  is antilipschitz and uniformly continuous, so its range is closed (Mathlib
  `AntilipschitzWith.isClosedEmbedding`); and `E` is connected.

**Checks.**

- A reflection: `x ↦ x/2` and `x ↦ 1 − x/2` have attractor `[0, 1]`, `s = 1`, `μH[1][0, 1] = 1`, and
  `U = (0, 1)` gives the strong condition, with images `(0, 1/2)` and `(1/2, 1)`.
- Rotations: in `ℂ`, let `ρ(z) = i(z − c) + c` with `c = (1 + i)/2`, the rotation by a right angle
  that permutes the corners `0 ↦ 1 ↦ 1 + i ↦ i ↦ 0` of the unit square `Q`. The four maps
  `z ↦ (ρ(z) + d)/2`, `d ∈ {0, 1, i, 1 + i}`, map `Q` onto its four quarters, so `Q` is the
  attractor, `4 · (1/2)^2 = 1` gives `s = 2`, and the open square gives the strong condition.
- Exact overlaps: for `x ↦ x/3`, `x ↦ (x + 1)/3`, `x ↦ (x + 3)/3` (`s = 1`) the compositions of the
  first with the third and of the second with the first are both `x ↦ x/9 + 1/3`. The nine words of
  length two give only the eight translations `0, 1, 3, 4, 6, 9, 10, 12` (divided by `9`), so `K` is
  the attractor of eight maps of ratio `1/9`; Tau Ceti `hK.dimH_le` gives
  `dimH K ≤ log 8 / log 9 < 1`, so `μH[1] K = 0` and neither open set condition holds.
- `x ↦ 3x/4` and `x ↦ (3x + 1)/4` have attractor `[0, 1]` and `s = log 2 / log(4/3) > 1`, so
  `μH[s] K = 0` and all three conditions fail.
- One map: `s = 0`, `K` is a point, `μH[0] K = 1`, and all three conditions hold.

*Needs:* 1.1, 1.2, 1.3; FractalGeometry 4.4 (Moran–Hutchinson, measure part); Tau Ceti
`hK.hausdorffMeasure_lt_top`,
`hF.hausdorffMeasure_wordMap_image`,
`Continuous.isOpenEmbedding_of_injective`; Mathlib `AntilipschitzWith.isClosedEmbedding`,
`IsClopen.eq_univ`, `MeasureTheory.Measure.hausdorffMeasure_apply`,
`LipschitzWith.hausdorffMeasure_image_le`, `AntilipschitzWith.le_hausdorffMeasure_image`,
`TopologicalSpace.NonemptyCompacts.totallyBounded_subsets_of_totallyBounded`, `ProperSpace` (closed
balls of a finite-dimensional normed space are compact).

### 2.2 Self-similar sets of positive volume

Let `E` have dimension `n`, and let `F` be as in 2.1 with `Σ rᵢ^n = 1`. Prove
`IFS.closure_interior_eq_of_hausdorffMeasure_pos`: if `0 < μH[n] K`, then `K` is the closure of its
interior, in particular `K` has nonempty interior (Bishop and Peres, Corollary 9.6.2, p. 293, which
states that the interior is nonempty; the closure form is what its proof shows).

*Route.* By 2.1 there is an open set `U` with the open set condition; `K ⊆ closure U`, and `U` may
be taken bounded (FractalGeometry 4.4). `μH[n]` is a Haar measure on `E`
(Mathlib `MeasureTheory.isAddHaarMeasure_hausdorffMeasure`), so `μH[n] U` is finite and the open
sets `F i '' U ⊆ U` are disjoint with `μH[n](F i '' U) = rᵢ^n μH[n] U`. Their measures sum to
`μH[n] U`, so the open set `U \ ⋃ F i '' closure U` is null, hence empty. Thus
`closure U ⊆ ⋃ F i '' closure U ⊆ closure U`, and `closure U` is a nonempty compact attractor; by
Tau Ceti `hK.unique` it is `K`. Then `U ⊆ interior K`, so
`K = closure U ⊆ closure (interior K) ⊆ K`.

**Checks.**

- `x ↦ (x + d)/3`, `d = 0, 1, 2`: `n = s = 1`, `K = [0, 1]`, the closure of `(0, 1)`.
- The projection of a one-dimensional gasket (Bishop and Peres, pp. 293–294): the maps
  `z ↦ z/3 + 2Pⱼ/3` of the plane with `P₁ = (0, 0)`, `P₂ = (1, 0)`, `P₃ = (1/2, √3/2)`, projected to
  the first coordinate, give `t ↦ t/3`, `t ↦ t/3 + 2/3`, `t ↦ t/3 + 1/3`, whose attractor is
  `[0, 1]`: positive length and nonempty interior.
- The exact-overlap system of 2.1 has `s = n = 1` and `μH[1] K = 0`: the hypothesis fails, and `K`,
  of dimension less than `1`, has empty interior.
- The Cantor set has `s = log 2 / log 3 ≠ 1` and empty interior: the hypothesis `s = n` is not met.

*Needs:* 2.1; FractalGeometry 4.4; Tau Ceti `hK.unique`; Mathlib
`MeasureTheory.isAddHaarMeasure_hausdorffMeasure`,
`IsOpen.measure_pos`, `Bornology.IsBounded.measure_lt_top`,
`LipschitzWith.hausdorffMeasure_image_le`, `AntilipschitzWith.le_hausdorffMeasure_image`.

### Examples

2.1 and 2.2 apply to every similarity system of `ℝᵈ`, the setting of Bishop and Peres, and with any
norm on `ℝᵈ`.

### Dependencies

§2.1 uses §§1.1–1.3 and FractalGeometry 4.4; §2.2 uses §2.1 and FractalGeometry 4.4. Both use Tau
Ceti's iterated function systems, §2.1 Tau Ceti's invariance of domain, and both Mathlib's Hausdorff
measure; §2.1 uses Mathlib's Hausdorff metric and §2.2 its Haar measure.

## Layer 3: Graph-directed systems

### 3.1 Systems and attractors

Define the structure `GraphIFS V ι X` with fields `GraphIFS.src`, `GraphIFS.tgt`, `GraphIFS.toFun`,
`GraphIFS.ratio`, `GraphIFS.ratio_pos`, `GraphIFS.ratio_lt_one`, `GraphIFS.lipschitz`, and a
coercion to the family of maps. Define `GraphIFS.IsAttractor G K` for `K : V → Set X`: every `K v`
is compact and nonempty, and `K v = ⋃ {T_e(K (tgt e)) : src e = v}` (Mauldin and Williams, (3), p.
812). Define `GraphIFS.IsSimilarity G`: `dist (T_e x) (T_e y) = r_e · dist x y` for all `e`, `x`,
`y`.

- For an attractor and every `k`, `K v` is the union of `T_σ(K (tgt σ))` over the paths `σ` from `v`
  of length `k` (induction on `k`); `T_σ` is `r_σ`-Lipschitz, and `r_σ ≤ r_max^k`.

**Checks.**

- One vertex: a `TauCeti.IFS ι X` with the same maps and ratios is the system on `V` a one-point
  type with
  every edge a loop. A set `K` is an attractor of the iterated function system exactly when the
  constant family `K` is an attractor of this system, and the two similarity conditions agree.
- A vertex with no edge leaving it has an empty union, so no family of nonempty sets is an
  attractor.
- The golden-mean system on `ℝ`: vertices `1`, `2`; edges `1 → 1` with `x ↦ x/2`, `1 → 2` with
  `x ↦ x/2 + 1/2`, `2 → 1` with `x ↦ x/2`, all of ratio `1/2`. The equations are
  `K₁ = K₁/2 ∪ (K₂/2 + 1/2)` and `K₂ = K₁/2`, so `K₁ = K₁/2 ∪ (K₁/4 + 1/2)`: `K₁` is the attractor
  of the iterated function system `x ↦ x/2`, `x ↦ x/4 + 1/2`, contained in `[0, 2/3]`.

*Needs:* Tau Ceti `TauCeti.IFS`; Mathlib `LipschitzWith`.

### 3.2 Existence and uniqueness

Let `ι` be finite, `X` a nonempty complete metric space, and every vertex the source of an edge.
Then `G` has exactly one attractor, `GraphIFS.existsUnique_isAttractor` (Mauldin and Williams,
Theorem 1, p. 812, proof p. 815, for compact subsets of `ℝᵐ` and cycle products below `1`). This
is a consequence of Mathlib's contraction mapping theorem and Tau Ceti's
`LipschitzWith.hausdorffEDist_image_le`, and not a target: `Suggested.lean` proves it in full, as
in the argument below.

*Proof.* `V` is finite, being the image of `src` (Mathlib `Finite.of_surjective`). Let `S` map a
family `M : V → NonemptyCompacts X` to `v ↦ ⋃ {T_e(M (tgt e)) : src e = v}`, a finite union of
compact sets, nonempty because some edge leaves `v`. On the finite product, with the largest of the
Hausdorff distances, `S` is Lipschitz with constant `r_max < 1`: `d_H(⋃ Aₑ, ⋃ Bₑ) ≤ max d_H(Aₑ, Bₑ)`
(Mathlib `Metric.hausdorffEDist_iUnion_le`), and `d_H(T_e A, T_e B) ≤ r_e d_H(A, B)` (Tau Ceti
`LipschitzWith.hausdorffEDist_image_le`). The product is complete
(Mathlib's complete metric space of nonempty compact sets), so `ContractingWith.fixedPoint` gives
an attractor. Any attractor, its sets being nonempty and compact, is a fixed point of `S`, and two
fixed points are equal (`ContractingWith.fixedPoint_unique'`); the uniqueness half uses no
completeness.

**Checks.**

- The empty vertex type: the edge type is empty too, and the empty family is the unique attractor.
- One vertex: the statement is Tau Ceti's `TauCeti.IFS.existsUnique_isAttractor` (for a nonempty
  index type).
- If `X` is empty and `V` is not, there is no nonempty set, so nonemptiness of `X` is needed.
- A vertex with no edge leaving it admits no attractor (3.1), so the hypothesis on sources is
  needed.
- Completeness is needed for existence: on `X = (0, 1]`, one vertex with one loop `x ↦ x/2` has no
  attractor, since a nonempty compact `K = K/2` would contain its least element `m > 0` and `m/2`.
- On `X = {0, 1, 3} ⊆ ℝ` (complete, every subset compact) there are five self-maps of Lipschitz
  constant below `1`. Each of the 8578 systems with at most two vertices, at most three edges and
  these maps has exactly one attractor when every vertex is the source of an edge, and none
  otherwise (exhaustive enumeration over families of nonempty subsets).

*Needs:* 3.1; Tau Ceti `LipschitzWith.hausdorffEDist_image_le`; Mathlib `Finite.of_surjective`,
`Metric.hausdorffEDist_iUnion_le`, `ContractingWith.fixedPoint`,
`ContractingWith.fixedPoint_isFixedPt`, `ContractingWith.fixedPoint_unique'`, the complete metric
space `TopologicalSpace.NonemptyCompacts`.

### Examples

The golden-mean system of 3.1 has exactly one attractor; `K₂ = K₁/2`.

### Dependencies

§§3.1–3.2 use Tau Ceti's iterated function systems for the shape of the definitions; §3.2 uses
Tau Ceti's Hausdorff-distance bound for Lipschitz images and Mathlib's Hausdorff metric on nonempty
compact sets and contraction mapping theorem.

## Layer 4: The weighted incidence matrix

### 4.1 The matrix and its Perron root

For `ι` finite define `GraphIFS.weightMatrix G β`, the matrix `A_β`;
`GraphIFS.IsStronglyConnected G`, irreducibility of `A_0`; and, for `V` finite,
`GraphIFS.perronRoot G β`, the spectral radius of `A_β` as a complex matrix, as a real number
(Mauldin and Williams, (5) and `Φ(β)`, p. 812).

- The entry `A_β(u, w)` is positive exactly when there is an edge from `u` to `w`, for every `β`;
  hence, when `G` is strongly connected, every `A_β` is irreducible.
- When `V` is nonempty and `A_β` is irreducible, `A_β` has an eigenvector with positive entries for
  a positive eigenvalue `r` (Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`), and `r` is the
  Perron root (Tau Ceti `Matrix.spectralRadius_eq_of_mulVec_eq_smul`).

**Checks.**

- One vertex with loops of ratios `rᵢ`: `A_β` is the `1 × 1` matrix `(Σ rᵢ^β)`, and its Perron root
  is `Σ rᵢ^β` (the eigenvector `1`), the function whose value `1` defines the similarity
  dimension; this holds for no loops too, the matrix then being `0`.
- The golden-mean system: `A_β = 2^(−β) [[1, 1], [1, 0]]`, whose characteristic polynomial at
  `β = 0` is `λ² − λ − 1`, so `Φ(β) = 2^(−β) (1 + √5)/2`.
- One vertex with no loop is not strongly connected (`A_0 = (0)`); one vertex with one loop is.
- The empty vertex type: the matrix algebra is zero, its spectrum empty, and `Φ = 0`.

*Needs:* 3.1; Mathlib `Matrix.IsIrreducible`, `spectralRadius`; Tau Ceti
`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.spectralRadius_eq_of_mulVec_eq_smul`.

### 4.2 The exponent

Let `V` be nonempty and finite, `ι` finite, and every vertex the source of an edge. Prove
`GraphIFS.strictAnti_perronRoot`: `Φ` is strictly decreasing and continuous on `ℝ`, `1 ≤ Φ(0)`, and
`Φ(s) = 1` for exactly one real `s` (Mauldin and Williams, Theorem 2, p. 812, there for graphs
with one edge per ordered pair and cycle products below `1`). The proof in the
source goes through a variational formula for `log Φ` and Varadhan's large-deviation theorem; the
route here is a Perron–Frobenius argument, proved here.

*Route.* Every `A_β` has nonnegative entries. Some edge exists, since `V` is nonempty and every
vertex is the source of an edge; let `r_min`, `r_max` be the least and largest edge ratio, in
`(0, 1)`. For each `β`, Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg` gives `ρ ≥ 0` with
spectral radius `ρ`, so `Φ(β) = ρ`, and a nonzero `w_β ≥ 0` with `A_β w_β = Φ(β) w_β`. Tau Ceti
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` turns `t y ≤ A_β y`, for a nonzero `y ≥ 0`, into
`t ≤ Φ(β)`.

(i) For `ε > 0`, `r_e^(β+ε) = r_e^β r_e^ε` and `r_min^ε ≤ r_e^ε ≤ r_max^ε`, so
`r_min^ε A_β ≤ A_(β+ε) ≤ r_max^ε A_β` entrywise. Hence `(r_max^(−ε) Φ(β+ε)) w_(β+ε) ≤ A_β w_(β+ε)`
and `(r_min^ε Φ(β)) w_β ≤ A_(β+ε) w_β`, and the bound gives
`r_min^ε Φ(β) ≤ Φ(β + ε) ≤ r_max^ε Φ(β)`.

(ii) Each row of `A_0`, the matrix of edge counts, sums to at least `1`, since every vertex is the
source of an edge: `A_0 𝟙 ≥ 𝟙` for the all-ones vector `𝟙`, nonzero as `V` is nonempty, and the
bound gives `1 ≤ Φ(0)`.

(iii) By (i) and (ii), `Φ(ε) ≥ r_min^ε Φ(0) > 0` and `Φ(−ε) ≥ r_max^(−ε) Φ(0) > 0` for `ε > 0`, so
`Φ > 0`. As `r_max^ε < 1`, `Φ` is strictly decreasing; and
`|log Φ(β + ε) − log Φ(β)| ≤ ε |log r_min|`, so `log Φ` is Lipschitz and `Φ` is continuous.

(iv) By (i), `Φ(β) ≤ r_max^β Φ(0)` for `β > 0`, which is below `1` for large `β`. The intermediate
value theorem on `[0, β]` gives `s ≥ 0` with `Φ(s) = 1`, and strict monotonicity makes it unique.

- The exponent `s` is nonnegative, and `s = 0` exactly when `Φ(0) = 1`.

**Checks.**

- One loop of ratio `r`: `Φ(β) = r^β` and `s = 0`. A cycle `1 → 2 → 1` with ratios `r`, `t`:
  `A_β = [[0, r^β], [t^β, 0]]`, `Φ(β) = (rt)^(β/2)`, `Φ(0) = 1` and `s = 0`.
- The golden-mean system: `s = log((1 + √5)/2) / log 2 ≈ 0.6942`, the similarity dimension of the
  ratios `(1/2, 1/4)`, with eigenvector `((1 + √5)/2, 1)` of `A_s` for `1`.
- Strong connectivity is not needed: for the graph of the first Check of 5.1, which is not strongly
  connected, `Φ(β) = 2 · 3^(−β)` and `s = log 2 / log 3`. Vertices `1`, `2` with four loops of ratio
  `1/3` at `1`, one edge `1 → 2` and two loops of ratio `1/2` at `2` give the triangular
  `A_β`, with `Φ(β) = max(4 · 3^(−β), 2^(1−β))`: the two branches cross at
  `β = log 2 / log(3/2) ≈ 1.71`, `Φ` is continuous and strictly decreasing across it, and
  `s = log 4 / log 3 ≈ 1.26`.
- Some hypothesis is needed: one edge `1 → 2` of ratio `1/2` gives `A_β = [[0, 1/2^β], [0, 0]]`,
  nilpotent, so `Φ = 0` and no exponent exists; there vertex `2` is the source of no edge.
  Nonemptiness is needed: for the empty vertex type, where every vertex is vacuously the source of
  an edge, `Φ = 0`.

*Needs:* 4.1; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`; Mathlib `Real.rpow_add`, `Real.rpow_le_rpow`,
`intermediate_value_Icc'`.

### Examples

For one vertex with loops `x ↦ x/3`, `x ↦ (x + 2)/3`, `Φ(β) = 2 · 3^(−β)` and `s = log 2 / log 3`.

### Dependencies

Layer 4 uses Layer 3 and Tau Ceti's Perron–Frobenius theorems.

## Layer 5: Dimension of graph-directed sets

### 5.1 The upper bound

Let `V` and `ι` be finite, `G` strongly connected on a metric space, `K` an attractor and
`Φ(s) = 1`. Prove `GraphIFS.hausdorffMeasure_lt_top`: `μH[s](K v) < ∞` for every vertex `v` (Mauldin
and Williams, (69)–(71), p. 821, for similarities). Only the Lipschitz bounds are used.

*Route.* `V` is nonempty, since `Φ = 0` on the empty type (4.1), and `s ≥ 0` (4.2, every vertex
being the source of an edge by strong connectivity). Let `v₀` be a positive vector with
`A_s v₀ = v₀` (4.1). Iterating, `Σ r_σ^s v₀(tgt σ) = v₀(v)` over the paths `σ` from `v` of length
`k`. By 3.1 the sets `T_σ(K (tgt σ))` cover `K v`, with diameters at most
`r_max^k max_w diam K w → 0`, and `Σ (diam T_σ(K (tgt σ)))^s ≤ Σ r_σ^s (diam K (tgt σ))^s ≤ C v₀(v)`
with `C = max_w (diam K w)^s / v₀(w)`. `MeasureTheory.Measure.hausdorffMeasure_le_liminf_sum` gives
`μH[s](K v) ≤ C v₀(v) < ∞`.

**Checks.**

- Strong connectivity is needed. Vertices `1`, `2`; edges `1 → 1` with `x ↦ x/3` and
  `x ↦ (x + 2)/3`, `1 → 2` with `x ↦ (x + 1)/3`, `2 → 2` with `x ↦ x/3` and `x ↦ (x + 2)/3`. Then
  `A_β = [[2 · 3^(−β), 3^(−β)], [0, 2 · 3^(−β)]]`, `Φ(β) = 2 · 3^(−β)`, `s = log 2 / log 3`, and
  `K₂` is the Cantor set `C`. `K₁` contains the `2ⁿ` sets `f_w((C + 1)/3)` (`w` a Cantor word of
  length `n`), which lie in the pairwise disjoint closed middle thirds of the construction intervals
  and each have measure `3^(−(n+1)s) μH[s] C = 2^(−n−1) μH[s] C`; so every level adds
  `μH[s] C / 2 > 0` and `μH[s] K₁ = ∞`.
- One vertex: the statement is Tau Ceti's `hK.hausdorffMeasure_lt_top`.

*Needs:* 3.1, 4.1, 4.2; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`; Mathlib
`MeasureTheory.Measure.hausdorffMeasure_le_liminf_sum`, `LipschitzWith.ediam_image_le`.

### 5.2 The theorem of Mauldin and Williams

Define `GraphIFS.OpenSetCondition G`: there are nonempty open sets `U v` with
`T_e(U (tgt e)) ⊆ U (src e)` for every edge and disjoint images for distinct edges with the same
source. Let `E` be a finite-dimensional real normed space, `V`, `ι` finite, `G` a strongly connected
similarity system on `E` with the open set condition, `K` an attractor and `Φ(s) = 1`. Prove
`GraphIFS.hausdorffMeasure_pos_of_openSetCondition`: for every vertex `v`, `0 < μH[s](K v)` and
`dimH (K v) = s` (Mauldin and Williams, Theorem 3, p. 813, Lemma V, p. 820, and the proof of Theorem
3, pp. 820–821, for similarities of `ℝᵐ`, closed sets `J_v` with nonempty interior in place of
`U v`, and the measure and dimension of `⋃ K v`). The route is a counting form of the source's
argument, proved here; it needs no surjectivity and no separation between the sets of different
vertices.

*Route.* As in 5.1, `V` is nonempty, `s ≥ 0`, and `v₀` is a positive vector with `A_s v₀ = v₀`. Put
`ω(σ) = r_σ^s v₀(tgt σ)` for a path `σ`; then `Σ_e ω(σe) = ω(σ)` over the edges `e` leaving `tgt σ`,
so `Σ ω(σ') = ω(σ)` over the extensions `σ'` of `σ` of any fixed length.

(a) `K v ⊆ closure (U v)`: for `y` in `U (tgt σ)`, `T_σ(y) ∈ U v` is within
`r_max^k (dist(y, K (tgt σ)) + diam K (tgt σ))` of each point of `T_σ(K (tgt σ))` (3.1). Replacing
`U v` by its intersection with the open `1`-neighbourhood of `K v` keeps the condition and makes
every `U v` bounded; let `D` bound their diameters, and choose closed balls `Bᵥ ⊆ U v` of positive
radius. Let `m = min_v μH[n](Bᵥ) > 0`, `n = dim E`.

(b) For `0 < ρ < 1`, distinct `σ, τ ∈ Π_ρ(v)` are incomparable (as in 1.1), and at the first edge
where they differ they leave a common vertex by distinct edges, so `T_σ(U (tgt σ))` and
`T_τ(U (tgt τ))` are disjoint. Each `T_σ(B_(tgt σ))` is compact with
`μH[n] = r_σ^n μH[n](B_(tgt σ)) ≥ (r_min ρ)^n m`. If `T_σ(K (tgt σ))` meets a set `W` of diameter at
most `ρ` containing `x`, then `T_σ(B_(tgt σ))` lies in the closed ball of radius `(1 + D)ρ` about
`x`, of measure `((1 + D)ρ)^n μH[n](ball 0 1)`. Hence at most
`c = (1 + D)^n μH[n](ball 0 1) / (r_min^n m)` elements of `Π_ρ(v)` have `T_σ(K (tgt σ))` meeting
`W`.

(c) Let `W₁, …, W_p` cover `K v`, with diameters `dⱼ ∈ (0, 1)`. Take `k` with `r_max^k ≤ min dⱼ`.
Every path `σ` from `v` of length `k` has `T_σ(K (tgt σ))` meeting some `Wⱼ`, and its shortest
prefix of ratio at most `dⱼ` lies in `Π_(dⱼ)(v)` and also meets `Wⱼ`. Summing `ω` over the paths of
length `k` through these prefixes, `v₀(v) ≤ Σⱼ c · dⱼ^s · max v₀`.

(d) A countable cover of `K v` with sum `S` and diameters below `1/2` is enlarged to open sets of
diameters in `(0, 1)` with sum at most `S + η`, and has a finite subcover since `K v` is compact; by
(c), `S + η ≥ v₀(v) / (c max v₀)`. So `μH[s](K v) ≥ v₀(v) / (c max v₀) > 0`. With 5.1,
`dimH (K v) = s` by Mathlib `dimH_of_hausdorffMeasure_ne_zero_ne_top`.

- `⋃ K v` has positive finite `s`-dimensional Hausdorff measure and dimension `s`, the form of the
  source's statement (finite union, Mathlib `dimH_iUnion`).

**Checks.**

- One vertex: the condition is FractalGeometry's open set condition, and the statement is the
  measure part of FractalGeometry 4.4 together with the Hausdorff-dimension conjunct of its
  dimension part (which also gives the box-counting dimensions).
- The golden-mean system satisfies the condition with `U 1 = (0, 1)`, `U 2 = (0, 1/2)`: the edges
  from `1` give `(0, 1/2)` and `(1/2, 3/4)`, the edge from `2` gives `(0, 1/2)`. Both `K₁` and `K₂`
  have dimension `log((1 + √5)/2) / log 2`, as FractalGeometry 4.4 gives for the system `x ↦ x/2`,
  `x ↦ x/4 + 1/2` of `K₁`.
- Strong connectivity is needed: two vertices, loops `x ↦ x/3`, `x ↦ (x + 2)/3` at `1` and
  `x ↦ x/2`, `x ↦ (x + 1)/2` at `2`, no other edge. With `U 1 = U 2 = (0, 1)` the condition holds,
  `A_β` is diagonal with entries `2 · 3^(−β)` and `2^(1−β)`, `Φ(1) = max(2/3, 1) = 1`, and
  `K₂ = [0, 1]` has dimension `1`, while `K₁`, the Cantor set, has dimension `log 2 / log 3 < 1`.
- A single cycle: every `K v` is a point, `s = 0` and `μH[0](K v) = 1`.
- The similarity hypothesis is needed: one vertex with `x ↦ x/3`, `x ↦ (x + 2)/3` given the ratios
  `(1/2, 1/2)` has `s = 1` and the open set `(0, 1)`, while the Cantor set has dimension
  `log 2 / log 3`.

*Needs:* 3.1, 4.1, 4.2, 5.1; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`; Mathlib
`MeasureTheory.isAddHaarMeasure_hausdorffMeasure`, `MeasureTheory.Measure.addHaar_closedBall`,
`LipschitzWith.hausdorffMeasure_image_le`, `AntilipschitzWith.le_hausdorffMeasure_image`,
`MeasureTheory.Measure.hausdorffMeasure_apply`, `dimH_of_hausdorffMeasure_ne_zero_ne_top`.

### Examples

The golden-mean system has `s = log((1 + √5)/2) / log 2 ≈ 0.6942`, and both of its sets have this
Hausdorff dimension and positive finite measure in it.

### Dependencies

Layer 5 uses Layers 3 and 4, Tau Ceti's Perron–Frobenius theorems, and Mathlib's Hausdorff and Haar
measures.

## Scope and ownership

This roadmap owns: the bound of Hausdorff measure by covers on subsets of an attractor and the null
overlap of incomparable cylinders, for systems with Lipschitz bounds (Layer 1); the strong open set
condition, Schief's theorem and the interior of self-similar sets of positive volume (Layer 2);
graph-directed systems, their attractors and their similarity condition (Layer 3; the existence
and uniqueness of the attractor, 3.2, is proved in `Suggested.lean` from Mathlib and Tau Ceti and is
not a target); the weighted incidence matrix, strong connectivity and the Perron root (Layer
4); the graph-directed open set condition and the theorem of Mauldin and Williams for strongly
connected graphs (Layer 5).

Already in the libraries: Tau Ceti has iterated function systems (`TauCeti.IFS`), attractors
(`TauCeti.IFS.IsAttractor`), similarity systems (`TauCeti.IFS.IsSimilarity`), maps and ratios of
words (`TauCeti.IFS.wordMap`, `TauCeti.IFS.wordRatio`), cut-sets (`TauCeti.IFS.stoppingWords`),
the similarity dimension (`NNReal.existsUnique_sum_rpow_eq_one`), Hutchinson's theorem
(`TauCeti.IFS.existsUnique_isAttractor`) and the upper bound `μH[s] K ≤ (diam K)^s`
(`hK.hausdorffMeasure_le`); this roadmap states its targets on these objects.
FractalGeometry owns the open set condition and the theorem of Moran and Hutchinson; the definition
is copied verbatim and the theorem cited, and Schief's theorem and graph-directed systems are among
the topics that roadmap lists as outside it. Tau Ceti owns the
Perron–Frobenius theorem for irreducible matrices and the Collatz–Wielandt bounds, which
PeriodicNonnegativeMatrices, RegularSplittingsAndMMatrices and GraphSpectra also consume, and
invariance of domain.

Prior formalization. None of the libraries below is a dependency of Tau Ceti, so every statement
credited here that a target needs remains a target, or is proved in `Suggested.lean`.

- google-deepmind/formal-papers (commit `73c76b4ba`), in
  `PaperLib/Dynamics/IteratedFunctionSystem/`, proves without `sorry`: existence and uniqueness of
  the attractor of a metric graph-directed system (`Dynamics.existsUnique_gdAttractor`,
  `MetricGraphDirected.lean`), for maps and edge data given as separate functions; 3.2 states it
  for the structure `GraphIFS` and proves it in `Suggested.lean` from Mathlib and Tau Ceti; for
  contracting similarities of any finite-dimensional real inner product space, that the open set
  condition implies the strong one
  (`Dynamics.satisfiesMetricSOSC_of_satisfiesOSC_inner`, `DimensionBounds/Coincidence.lean`) and
  that it gives `μH[s] K ≠ 0` and `dimH K = s`
  (`Dynamics.dimensions_eq_similarityDim_of_satisfiesOSC_inner`, same file); on the line, the same
  implication (`Dynamics.satisfiesSOSC_of_satisfiesOSC`, `OpenSetCondition/StrongOSC.lean`) and, at
  `Σ rᵢ = 1`, that the open set condition holds if and only if the attractor has positive Lebesgue
  measure, and that positive measure gives a nonempty interior
  (`Dynamics.satisfiesOSC_iff_volume_attractor_pos`,
  `Dynamics.nonempty_interior_attractor_of_volume_pos`, `OpenSetCondition/SchiefMeasure.lean`); for
  geometric graph-directed constructions (a simple graph, one similarity per ordered pair of
  vertices, compact sets `J_v` with nonempty pairwise disjoint interiors), the strict monotonicity
  and continuity of the Perron root in any metric space and its unique root in a finite-dimensional
  real inner product space (`Dynamics.strictAnti_perronRoot_ggdcWeightMatrix`,
  `Dynamics.continuous_perronRoot_ggdcWeightMatrix`,
  `Dynamics.existsUnique_perronRoot_ggdcWeightMatrix_eq_one`,
  `GeometricGraphDirected/Dimension.lean`), and there the Hausdorff dimension of the union of the
  attractor sets (`Dynamics.dimH_ggdcAttractorUnion_eq`, `GeometricGraphDirected/LowerBound.lean`),
  with no Hausdorff measure bounds and no dimension of a single `K_v`; and, in
  `HomogeneousGraphDirected/MauldinWilliams.lean`, `1 ≤ Φ` for irreducible matrices of natural
  numbers (`Dynamics.one_le_and_isIntegral_perronRoot_of_isIrreducible`) and the dimension of the
  image of a Büchi-automaton language under similarities of one common ratio
  (`Dynamics.dimH_language_eq_of_isIrreducible`).
- google-deepmind/formal-papers-2026 (commit `061e36e45`) proves the measure form of Schief's
  theorem, both directions, in doubling spaces: for surjective contracting similitudes of a
  complete, doubling, normal and strongly regular semimetric `c` and the similarity dimension
  `α > 0`, the open set condition (with a bounded open set) holds if and only if the attractor has
  positive `α`-dimensional `c`-Hausdorff measure
  (`Papers.arxiv_2608_16817.openSetCondition_iff_semimetricHausdorffMeasure_pos`,
  `arxiv/2608.16817/Papers/arxiv_2608_16817/OpenSetNecessity.lean`); its specialisation to the
  distance of a normed space and Mathlib's `μH` is not stated there. On the line, at similarity
  dimension `1`, positive Lebesgue measure gives a nonempty interior and the open set condition
  (`Papers.arxiv_2603_07575.theoremC_schief`,
  `arxiv/2603.07575/Papers/arxiv_2603_07575/MainResults.lean`).
- sascha2718/lean-fractal-geometry (commit `2f3f2589c`) proves the equivalence of the open and
  strong open set conditions for every system of similarities of `ℝ` mapping `[0, 1]` into itself
  (`BrownianImages.System.openSetCondition_iff_strongOpenSetCondition`,
  `BrownianImages/Schief.lean`), and, for similarities of a metric space with `dimH E = s > 0`, that
  `μH[s]` agrees with the `s`-dimensional Hausdorff content (an infimum over countable open covers)
  on every subset of the self-similar set `E`
  (`GeometricMeasureTheory.self_similar_measure_content`,
  `GeometricMeasureTheory/QuasiSelfSimilar/SelfSimilar.lean`).

What the targets add. 1.2 holds for maps with Lipschitz bounds and needs no dimension hypothesis.
2.1 is the three-way equivalence for similarities of every finite-dimensional real normed space,
with Mathlib's `μH` and an open set condition that does not require a bounded set; the outside
results cover inner product spaces (open to strong) and semimetric spaces with surjective maps
(measure to open). 2.2 gives `closure (interior K) = K` in every finite dimension, where the outside
results give a nonempty interior on the line. 3.2, not a target, is the formal-papers theorem in
our own shape, for the structure `GraphIFS` and its predicate `GraphIFS.IsAttractor`, without a
finiteness hypothesis on the vertex type. 4.2 is stated for every multigraph in which each
vertex is the source of an edge, with `1 ≤ Φ(0)`; 5.2 for strongly connected multigraphs, open sets
in a normed space, and positive measure and dimension of each `K_v`. No outside statement of 1.3 or
5.1 was found. Nero-17/LEAN-Formalisation-Moire-Pattern-Sierpinski-Gasket computes the Hausdorff
dimension of one finite-state graph-directed family of gasket intersections by a path measure, not
the general theorem. facebookresearch/atlas-lean (`MathlibExt/Dynamics/MoranDimension.lean`) proves
Moran's equality, a FractalGeometry target. The definitions here are Tau Ceti's, FractalGeometry's
and our own; none is copied from these libraries.

Hypotheses and generality:

- Schief's theorem is stated for every similarity system of a finite-dimensional real normed
  space. Steps (1), (2), (4) and (5) of its route use that the maps are onto (complements,
  neighbourhoods and open sets are carried by the maps, and `f_v⁻¹` is applied to cylinders); this
  is proved in 2.1 from Tau Ceti's invariance of domain.
- Every edge ratio is in `(0, 1)`. Mauldin and Williams ask only that the products of the ratios
  around cycles be below `1`; that generality needs their Lemma II, the bound
  `(max_σ r_σ)^(1/p) → Γ < 1` over the paths of length `p`, applied to `S^p` in 3.2, to `A_β^p` in
  4.2 and to the covers in 5.1.
- The graph-directed open set condition above asks for open sets only, with no condition between the
  sets of different vertices; the closed sets with nonempty interior of the source give such open
  sets, their interiors.

Not treated here: the dimension theorem of Mauldin and Williams for reducible graphs (Theorem 4: the
dimension is the largest exponent over the strongly connected components, and finiteness of the
measure depends on their order); their variational formula for `log Φ` and the graph-directed
systems built from ratio data alone; box-counting dimensions and self-similar measures of
graph-directed sets; the graph-directed form of Schief's theorem; the criterion of Bandt and Graf in
terms of the maps `f_σ⁻¹ ∘ f_τ`; Schief's theorem in metric spaces and for conformal maps;
self-similar tilings.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Measure/Hausdorff.lean`: `MeasureTheory.Measure.hausdorffMeasure_apply`
  (`μH[d] s` as a supremum over `r > 0` of the infimum over countable covers by sets of diameter at
  most `r` of `Σ (diam tₙ)^d`, nonempty sets only);
  `MeasureTheory.Measure.hausdorffMeasure_le_liminf_tsum` and
  `MeasureTheory.Measure.hausdorffMeasure_le_liminf_sum` (an upper bound from covers of diameters
  tending to `0`);
  `LipschitzWith.hausdorffMeasure_image_le` (`μH[d](f '' s) ≤ K^d μH[d] s`, `d ≥ 0`);
  `AntilipschitzWith.le_hausdorffMeasure_image` (`μH[d] s ≤ K^d μH[d](f '' s)`, `d ≥ 0`);
  `MeasureTheory.isAddHaarMeasure_hausdorffMeasure` (`μH[finrank ℝ E]` is a Haar measure).
- `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`: `MeasureTheory.Measure.addHaar_closedBall`.
  `Mathlib/MeasureTheory/Measure/Basic.lean`: `MeasureTheory.measure_union_add_inter`.
  `Mathlib/MeasureTheory/Measure/OpenPos.lean`: `IsOpen.measure_pos`.
  `Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean`: `Bornology.IsBounded.measure_lt_top`.
- `Mathlib/Topology/MetricSpace/HausdorffDimension.lean`: `dimH_of_hausdorffMeasure_ne_zero_ne_top`,
  `dimH_iUnion` (countable index type).
- `Mathlib/Topology/UniformSpace/Closeds.lean`:
  `TopologicalSpace.NonemptyCompacts.totallyBounded_subsets_of_totallyBounded`; the instance
  `CompleteSpace (NonemptyCompacts α)` for complete `α`.
  `Mathlib/Topology/MetricSpace/Closeds.lean`: the Hausdorff metric on `NonemptyCompacts`.
- `Mathlib/Topology/MetricSpace/Contracting.lean`: `ContractingWith.fixedPoint`,
  `ContractingWith.fixedPoint_isFixedPt` (a nonempty complete space),
  `ContractingWith.fixedPoint_unique'` (two fixed points are equal, no completeness).
- `Mathlib/Topology/MetricSpace/HausdorffDistance.lean`: `Metric.hausdorffEDist_iUnion_le`.
- `Mathlib/Data/Fintype/EquivFin.lean`: `Finite.of_surjective`.
- `Mathlib/Topology/EMetricSpace/Lipschitz.lean`: `LipschitzWith.ediam_image_le`,
  `LipschitzWith.comp`.
- `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`: `Matrix.IsIrreducible` (nonnegative entries
  and a strongly connected graph of positive entries), `Matrix.isIrreducible_iff_exists_pow_pos`.
  `spectralRadius` (`Mathlib/Analysis/Normed/Algebra/Spectrum.lean`).
- `Mathlib/Topology/MetricSpace/Antilipschitz.lean`: `AntilipschitzWith.isClosedEmbedding`.
  `Mathlib/Topology/Connected/Clopen.lean`: `IsClopen.eq_univ` (a nonempty clopen set of a
  preconnected space is everything).
- `Mathlib/Analysis/SpecialFunctions/Pow/Real.lean`: `Real.rpow_add`, `Real.rpow_le_rpow`.
  `Mathlib/Topology/Order/IntermediateValue.lean`: `intermediate_value_Icc'`.

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean`: the structure `TauCeti.IFS`,
  its coercion, `TauCeti.IFS.IsAttractor`, `TauCeti.IFS.wordMap`, `TauCeti.IFS.wordRatio`;
  `TauCeti.IFS.lipschitzWith_wordMap`, `TauCeti.IFS.wordRatio_le_maxRatio_pow`,
  `hK.wordMap_image_subset`, `hK.iUnion_wordMap_image_eq`.
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/Basic.lean`:
  `TauCeti.IFS.IsSimilarity`; `hF.dist_wordMap`,
  `hF.hausdorffMeasure_wordMap_image` (`d ≥ 0`).
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/Dimension.lean`:
  `TauCeti.IFS.sum_wordRatio_ofFn_rpow`, `TauCeti.IFS.sum_wordRatio_rpow_eq_one` (finite index type;
  a finite set of words such that every sequence has exactly one prefix in it).
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/StoppingWords.lean`:
  `TauCeti.IFS.stoppingWords`, `TauCeti.IFS.finite_stoppingWords`,
  `TauCeti.IFS.eq_of_prefix_of_mem_stoppingWords`,
  `TauCeti.IFS.existsUnique_ofFn_mem_stoppingWords`,
  `TauCeti.IFS.sum_wordRatio_rpow_stoppingWords`, `TauCeti.IFS.mul_iInf_ratio_lt_wordRatio`,
  `hK.iUnion_stoppingWords_image_eq` (`0 < b < 1`).
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/DimensionUpperBound.lean`:
  `hK.hausdorffMeasure_le` (`μH[s] K ≤ (diam K)^s` for a finite index type and
  `Σ rᵢ^s = 1`), `hK.hausdorffMeasure_lt_top`,
  `hK.dimH_le`.
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.lean`:
  `hK.unique` (finite index type; no completeness),
  `TauCeti.IFS.existsUnique_isAttractor` (finite nonempty index type, nonempty complete space).
- `TauCeti/Analysis/SpecialFunctions/Pow/MoranEquation.lean`: `NNReal.existsUnique_sum_rpow_eq_one`,
  `NNReal.nonneg_of_sum_rpow_eq_one`.
- `TauCeti/Topology/MetricSpace/HausdorffDistance.lean`: `LipschitzWith.hausdorffEDist_image_le`
  (a `K`-Lipschitz map with `K ≠ 0` multiplies the Hausdorff extended distance by at most `K`).
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`:
  `Matrix.IsIrreducible.exists_mulVec_eq_smul` (a nonempty finite index type and an irreducible real
  matrix: a positive eigenvalue with an eigenvector of positive entries).
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`:
  `Matrix.spectralRadius_eq_of_mulVec_eq_smul` (nonempty index type, nonnegative entries,
  `A v = r v` with `v` positive: the spectral radius of `A` as a complex matrix is `r`).
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`:
  `Matrix.exists_mulVec_eq_smul_of_nonneg` (nonempty index type, nonnegative entries: the spectral
  radius is `ofReal r` for some `r ≥ 0` with `A v = r v`, `v ≥ 0` nonzero);
  `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` (nonnegative entries, `t y ≤ A y` with `y ≥ 0`
  nonzero: `ofReal t` is at most the spectral radius).
- `TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean`:
  `Continuous.isOpenEmbedding_of_injective` (a continuous injection between manifolds charted on
  finite-dimensional real normed spaces of equal dimension is an open embedding).

### From TauCetiRoadmap.FractalGeometry

- 4.4: `IFS.OpenSetCondition` (body copied verbatim, stated on `TauCeti.IFS`); for similarities
  of a finite-dimensional real normed space with the open set condition, `0 < μH[s] K`, and the
  Hausdorff dimension of `K` is `s`; under the open set condition with `U`, `K ⊆ closure U`, and the
  condition holds with a bounded open set.

## References

- Christopher J. Bishop and Yuval Peres, *Fractals in Probability and Analysis*, draft of 1 December
  2015 on the first author's page,
  [book1Dec15.pdf](https://www.math.stonybrook.edu/~bishop/classes/math324.F15/book1Dec15.pdf):
  Proposition 2.1.3 (p. 50), Definition 2.2.3, Theorem 9.6.1 with its five-step proof (pp. 290–293),
  Corollary 9.6.2 and the projected gasket (pp. 293–294), Lemma A.2.4. The numbering and pages are
  those of this draft.
- R. Daniel Mauldin and S. C. Williams, Hausdorff dimension in graph directed constructions,
  Transactions of the American Mathematical Society 309 (1988), 811–829, scanned copy on the first
  author's page, [no67.pdf](https://sites.math.unt.edu/~mauldin/papers/no67.pdf): the setting (p.
  811), Theorems 1–3 (pp. 812–813), Lemmas I and II (p. 814), the proof of Theorem 1 and the Note on
  Moran's formula (pp. 815–816), the proof of Theorem 2 (p. 819), Lemma V and the proof of Theorem
  3 (pp. 820–821).
- Andreas Schief, Separation properties for self-similar sets, Proceedings of the American
  Mathematical Society 122 (1994), 111–115; cited through Bishop and Peres, not read.
