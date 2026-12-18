# Roadmap: asymptotic dimension

**Summary.** The asymptotic dimension of a metric space is the least `n` such that, at every
scale `r`, the space can be painted with `n + 1` colours so that the patches of one colour are
uniformly bounded and more than `r` apart. It is a large-scale analogue of the covering
dimension, introduced by Gromov (gromov93), and an invariant of quasi-isometry, so it is defined
for finitely generated groups. This roadmap builds the definition and its equivalent forms, its
behaviour under coarse embeddings, unions and products, and its values for the integers, trees,
Euclidean spaces and the groups attached to them. Its main source is Office Hour 11 of *Office
Hours with a Geometric Group Theorist*.

The headline theorems are these.

- *Equivalent forms.* `asdim X ≤ n` if and only if for every `r` there is a uniformly bounded
  cover of `X` such that every ball of radius `r` meets at most `n + 1` members, if and only if
  for every `λ` there is a uniformly bounded cover in which every point lies in at most `n + 1`
  members and every ball of radius `λ` lies in a member.
- *Invariance.* A coarse embedding `X → Y` gives `asdim X ≤ asdim Y`. Quasi-isometric spaces
  have the same asymptotic dimension.
- *Unions and products.* `asdim (A ∪ B) = max (asdim A) (asdim B)` and
  `asdim (X × Y) ≤ asdim X + asdim Y`.
- *Values.* Bounded spaces have asymptotic dimension `0`, and an unbounded coarsely connected
  space has asymptotic dimension at least `1`. Trees have asymptotic dimension at most `1`. A
  real normed space of dimension `n` has asymptotic dimension `n`; the lower bound is a form of
  Lebesgue's covering theorem.
- *Groups.* For finitely generated groups: `asdim G = 0` exactly for finite groups;
  `asdim H ≤ asdim G` for a finitely generated subgroup `H`; `asdim ℤⁿ = n`; a free group of
  positive finite rank has asymptotic dimension `1`; a group containing `ℤⁿ` for every `n` has
  infinite asymptotic dimension; a hyperbolic group has finite asymptotic dimension.

Neighbours:
- **QuasiIsometries** supplies quasi-isometries, `r`-chains, the word metric as a metric space
  and the comparison of word metrics.
- **CoarseGeometryOfGroupsDictionary** defines coarse embeddings, the maps of §2.1.
- **KakutaniFixedPointAndContinuousGames** supplies the lemma of Knaster, Kuratowski and
  Mazurkiewicz, used for the covering theorem of §3.3; it is in Tau Ceti.
- **EndsOfGroups** supplies the tree structure of the Cayley graph of a free group, and
  **HyperbolicGroups** supplies hyperbolic groups for §4.3.
- **Mathlib** supplies metric spaces, the standard simplex and finite-dimensional normed spaces.

How to read the build: Layer 1 is the definition and its equivalent forms. Layer 2 is
permanence. Layer 3 computes examples. Layer 4 is about groups.

## Conventions

- **Spaces** are pseudometric spaces; subsets carry the induced distance, and products carry
  Mathlib's distance, the maximum of the distances of the coordinates.
- **Scales** `r` and bounds `D` are in `ℝ≥0`.
- **`r`-disjoint.** Subsets `U`, `V` are `r`-disjoint when `r < dist x y` for all `x ∈ U`,
  `y ∈ V`. The inequality is strict, as in clayMargalit17 and bellDranishnikov08.
- **Uniformly bounded.** A family of subsets is `D`-bounded when `dist x y ≤ D` for any two
  points `x`, `y` of one member.
- **Neighbourhoods.** The *closed `r`-neighbourhood* of `s` is `⋃ x ∈ s, Metric.closedBall x r`,
  the set of points whose closed ball of radius `r` meets `s`. Mathlib's `Metric.cthickening r s`
  can be larger: it contains every point whose infimum of distances to `s` is `r`. The proof
  sketches of §§1.2 and 2.3 need the smaller set.
- **Families of subsets** are sets of sets, `𝒰 : Set (Set X)`.
- **Values.** `Metric.asdim X : ℕ∞`, with `⊤` for infinite asymptotic dimension. The empty space
  has asymptotic dimension `0`; some authors assign it `−1`.
- **Groups.** `Group.asdim G` is defined for groups with `Group.FG G`. The word metric of a
  generating family `P` is the metric space `P.WithWordMetric` of QuasiIsometries §3.1.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap.

## Layer 1: the definition

### 1.1 Dimension zero at a scale and asymptotic dimension

Define, for a pseudometric space `X`, `s : Set X`, `r : ℝ≥0` and `n : ℕ`:
- `Metric.HasDimZeroAtScale s r`: there are `D : ℝ≥0` and a `D`-bounded family `𝒰` of pairwise
  `r`-disjoint subsets of `X` that covers `s`;
- `Metric.AsdimLE X n`: for every `r` there are sets `s 0, …, s n` with union `X`, each with
  `HasDimZeroAtScale (s i) r`;
- `Metric.asdim X : ℕ∞`, the least `n` with `AsdimLE X n`, and `⊤` if there is none.

Prove:
- `HasDimZeroAtScale s r` is antitone in `r` and in `s`, and holds for every `r` when `s` is
  bounded;
- **chains**: `HasDimZeroAtScale s r` iff there is `D` such that `dist x y ≤ D` whenever
  `x, y ∈ s` are joined by a sequence of points of `s` with consecutive distances at most `r`;
- `AsdimLE X n` is monotone in `n`, and `Metric.asdim X ≤ n ↔ AsdimLE X n` (`asdim_le_iff`).

*Needs:* Mathlib `PseudoMetricSpace`, `NNReal`, `ENat`, `Relation.ReflTransGen`.

**Checks.**

- In `ℤ`, the whole space has dimension zero at scale `r` iff `r < 1`: for `r < 1` use the
  singletons, and for `r ≥ 1` any two integers are joined by a chain with steps `1`.
- For `r = 0` and a metric space, the singletons are `0`-disjoint, so every set has dimension
  zero at scale `0`. The definition has content only for large `r`.
- The bound `D` depends on `r`: in the subset `{n² | n : ℕ}` of `ℝ`, the chain of §1.1 through
  `0` at scale `r` has diameter about `r² / 4`.
- `AsdimLE ℤ 0` is false and `AsdimLE ℤ 1` is true (§3.1).

### 1.2 Covers of bounded multiplicity

Prove that the following are equivalent, for a pseudometric space `X` and `n : ℕ`
(clayMargalit17, Office Hour 11, Exercise 9 (a)–(c); bellDranishnikov08, Theorem 19):
- (a) `Metric.AsdimLE X n`;
- (b) for every `r` there are `D` and a `D`-bounded family `𝒰` covering `X` such that every
  closed ball of radius `r` meets at most `n + 1` members of `𝒰` (`asdimLE_iff_multiplicity`);
- (c) for every `λ` there are `D` and a `D`-bounded family `𝒰` such that every point of `X` lies
  in at most `n + 1` members and every closed ball of radius `λ` is contained in a member
  (`asdimLE_iff_lebesgue`).

*Proof sketch.* (a) ⟹ (b): take the families of (a) at scale `2 r`; a ball of radius `r` meets at
most one member of each colour. (b) ⟹ (c): apply (b) with `r = λ`, and replace each member by its
closed `λ`-neighbourhood; a point lies in as many of these as its closed ball of radius `λ` meets
members.
(c) ⟹ (a), with `λ = (n + 1)(r + 1)`: for `U ∈ 𝒰` let `φ_U x` be the infimum of the distances
from `x` to the points outside `U`, capped at `λ` (so `λ` if `U` is the whole space), and let
`a₀ x ≥ a₁ x ≥ ⋯` be the values `φ_U x` in decreasing order. Then `a₀ x = λ`, `a_{n+1} x = 0`
and each `a_k` is `1`-Lipschitz. Let `s k` be the set of `x` with `a_k x − a_{k+1} x ≥ r + 1`; these
cover `X`. For `x ∈ s k` the set `S x` of the `k + 1` members with the largest values is
determined, and the sets `{x ∈ s k | S x = S}` are `D`-bounded and `r`-disjoint.

*Needs:* §1.1; Mathlib `Metric.closedBall`, `Metric.infDist`.

**Checks.**

- In `ℤ`, the cover by the intervals `{k R, …, (k + 1) R}` satisfies (b) with `n = 1` for
  `2 r < R`.
- In `ℤ`, the cover by all intervals `{k, …, k + R}` is `R`-bounded and every ball of radius
  `R / 2` lies in a member, but each point lies in `R + 1` members: the bound on the number of
  members is the content of (c).
- In (b) the balls cannot be replaced by points: the cover of `ℤ` by singletons has every point
  in one member.

### Dependencies

Mathlib `PseudoMetricSpace`, `Metric.closedBall`, `Metric.infDist`.

## Layer 2: permanence

### 2.1 Coarse embeddings and quasi-isometries

Prove `Metric.asdim_le_of_coarseEmbedding`: let `f : X → Y` be such that
- for every `R` there is `S` with `dist (f x) (f x') ≤ S` whenever `dist x x' ≤ R`, and
- for every `S` there is `R` with `dist x x' ≤ R` whenever `dist (f x) (f x') ≤ S`.

Then `Metric.asdim X ≤ Metric.asdim Y`. A map with these two properties is a coarse embedding in
the sense of CoarseGeometryOfGroupsDictionary §1.6, which also proves that quasi-isometric
embeddings are coarse embeddings. Deduce:
- `Metric.asdim s ≤ Metric.asdim X` for `s : Set X`;
- `Metric.asdim X ≤ Metric.asdim Y` for a quasi-isometric embedding `X → Y`;
- `Metric.asdim X = Metric.asdim Y` if `Metric.QuasiIsometric X Y` (clayMargalit17,
  Theorem 11.3).

*Needs:* §1.1; QuasiIsometries §§1.3–1.5; CoarseGeometryOfGroupsDictionary §1.6.

**Checks.**

- The second hypothesis is needed: the projection `ℤ × ℤ → ℤ` satisfies the first, and
  `asdim (ℤ × ℤ) = 2 > 1` (§3.3).
- The first hypothesis is needed: `n ↦ n²` from `ℕ` to `{n² | n : ℕ}` satisfies the second, and
  the asymptotic dimensions are `1` and `0` (§3.1).
- A coarse embedding need not be a quasi-isometric embedding: see the first Check of §4.1.

### 2.2 Finite unions

Prove `Metric.asdim_union`: for `A B : Set X`,
`Metric.asdim ↥(A ∪ B) = max (Metric.asdim A) (Metric.asdim B)` (bellDranishnikov08,
Corollary 26, which states the inequality `≤`; clayMargalit17, Office Hour 11, Project 7).

*Proof sketch.* Given `r`, take for `A` families `𝒰₀, …, 𝒰ₙ`, `r`-disjoint and `D`-bounded, and
for `B` families `𝒱₀, …, 𝒱ₙ`, `(D + 2 r)`-disjoint and `E`-bounded. A member of `𝒰ᵢ` has points
within `r` of at most one member of `𝒱ᵢ`. Let `𝒲ᵢ` consist of each `V ∈ 𝒱ᵢ` united with the
members of `𝒰ᵢ` that have a point within `r` of `V`, and of the remaining members of `𝒰ᵢ`. It
is `r`-disjoint and `(E + 2 D + 2 r)`-bounded.

*Needs:* §§1.1, 2.1.

**Checks.**

- `ℝ` is the union of `Set.Iic 0` and `Set.Ici 0`, all of asymptotic dimension `1`.
- The statement fails for infinite unions: `ℤ` is the union of its points.

### 2.3 Products

Prove:
- the **Kolmogorov form**: `AsdimLE X n` iff for every `m ≥ n + 1` and every `r` there are `D`
  and families `𝒰₁, …, 𝒰ₘ`, each `r`-disjoint and `D`-bounded, such that every point of `X` lies
  in members of at least `m − n` of them (from left to right: brodskiyDydakLevinMitra08,
  Definition 2.3 and Theorem 2.4; bellDranishnikov08, Lemma 36);
- `Metric.asdim_prod_le`: `Metric.asdim (X × Y) ≤ Metric.asdim X + Metric.asdim Y`
  (bellDranishnikov08, Theorem 37; clayMargalit17, Office Hour 11, Project 6);
- `Metric.asdim (∀ i, X i) ≤ ∑ i, Metric.asdim (X i)` for a finite family of spaces.

*Proof sketch.* For the first, pass from `m` families at scale `3 r` to `m + 1` families at
scale `r`: enlarge every member to its closed `r`-neighbourhood, and add the family of the sets
`⋂ i ∈ S, Uᵢ`, minus the closed `r`-neighbourhoods of all members of the families outside `S`, for
`S` of cardinality `m − n` and `Uᵢ ∈ 𝒰ᵢ`. For the second, with `asdim X ≤ a` and `asdim Y ≤ b`,
take `a + b + 1` families for each space; a point of `X` lies in at least `b + 1` of them and a
point of `Y` in at least `a + 1`, so both lie in families of a common index `i`, and the products
`U × V` with `U ∈ 𝒰ᵢ`, `V ∈ 𝒱ᵢ` form `a + b + 1` families covering `X × Y`.

*Needs:* §1.1.

**Checks.**

- For `ℤ`, `n = 1`, `m = 3`: the three families of intervals `{3 k R + j R, …, 3 k R + j R +
  2 R − 1}`, `j = 0, 1, 2`, are `r`-disjoint for `r < R`, and every integer lies in two of them.
- Painting `X × Y` with pairs of colours gives only `(a + 1)(b + 1) − 1` (clayMargalit17, Office
  Hour 11, Exercise 8): for `ℤ × ℤ` that is `3`, against the true value `2`.

### Dependencies

Layer 1; QuasiIsometries §§1.3–1.5; CoarseGeometryOfGroupsDictionary §1.6.

## Layer 3: computations

### 3.1 Dimension zero and the line

Prove:
- a bounded space has asymptotic dimension `0` (`asdim_eq_zero_of_boundedSpace`);
- if `Metric.ripsGraph X r` is connected for some `r` and `X` is unbounded, then
  `1 ≤ Metric.asdim X` (clayMargalit17, Office Hour 11, Exercise 14);
- `Metric.asdim ℤ = 1` and `Metric.asdim ℝ = 1` (`asdim_int`, `asdim_real`; Exercise 7);
- the subset `{n² | n : ℕ}` of `ℝ` is unbounded and has asymptotic dimension `0` (Exercise 12).

*Needs:* §§1.1, 2.1; QuasiIsometries §2.1.

**Checks.**

- For `ℤ` at scale `r`, with `R > r`: colour `m` by the parity of `⌊m / R⌋`. The patches are
  intervals of length `R`, and two of one colour are `R + 1 > r` apart.
- `ℚ`, as a subspace of `ℝ`, has asymptotic dimension `1`: it is quasi-dense. Its covering
  dimension is `0`.

### 3.2 Trees

Prove: if `T : SimpleGraph X` is a tree (`SimpleGraph.IsTree`) on a pseudometric space `X` with
`dist x y = T.dist x y` for all `x`, `y`, then `Metric.AsdimLE X 1` (`asdimLE_one_of_isTree`);
and `Metric.asdim X = 1` if moreover `X` is unbounded.

*Proof sketch.* Fix a root `v`, write `|x| = T.dist v x`, and let `r ≥ 1` be an integer. Let
`A k` be the set of `x` with `k r ≤ |x| < (k + 1) r`. Call `x, y ∈ A k` equivalent when `k = 0`,
or when the paths from `v` to `x` and to `y` have the same vertex at distance `(k − 1) r` from
`v`. The classes have diameter at most `4 r`, two classes in one `A k` are more than `r` apart,
and so are `A k` and `A (k + 2)`. Colour the classes by the parity of `k` (clayMargalit17, Office
Hour 11, Exercises 17 and 18).

*Needs:* §§1.1, 3.1; Mathlib `SimpleGraph.IsTree`, `SimpleGraph.dist`.

**Checks.**

- For the line, the classes are the two halves of each `A k`, `k ≥ 1`, of diameter `r − 1`.
- A star with infinitely many leaves is a bounded tree, of asymptotic dimension `0`.
- The cycle graphs are not trees and are bounded; the planar grid is not a tree and has
  asymptotic dimension `2` (§3.3).

### 3.3 Euclidean spaces

Prove:
- the **covering theorem**: let finitely many closed subsets of
  `Convexity.StdSimplex ℝ (Fin (n + 1))` cover it, each disjoint from one of the facets
  `{x | x.weights i = 0}`. Then some point lies in `n + 1` of them
  (`exists_mem_of_closed_cover_stdSimplex`; engelking78, Lebesgue's covering theorem, there for
  the cube; the form here follows from the lemma of Knaster, Kuratowski and Mazurkiewicz);
- for a finite-dimensional real normed space `E`, `Metric.asdim E = Module.finrank ℝ E`
  (`asdim_eq_finrank`);
- `Metric.asdim (Fin n → ℤ) = n` (`asdim_pi_int`);
- finite-dimensional real normed spaces `E`, `F` are quasi-isometric iff they have the same
  dimension.

*Proof sketch.* Covering theorem: label each member `A` by the least `i` with `A` disjoint from
`{x | x.weights i = 0}`, and let `G i` be the union of the members with label `i`. A point of
the face spanned by the vertices in `S` lies in a member that meets every facet
`{x | x.weights k = 0}`, `k ∉ S`, so its label is in `S`. By the lemma the `G i` have a common
point, which lies in `n + 1` members with different labels. Upper bound for `E`: §§2.1, 2.3 and
3.1, as `E` is bi-Lipschitz to `Fin n → ℝ`. Lower bound: if `AsdimLE E (n − 1)`, take the
families at scale `1`, with bound `D`. Their closures are disjoint within each colour, and
finitely many of them meet a bounded set. In an `n`-dimensional simplex so large that no set of
diameter `D` meets all its facets, they give a finite closed cover with no point in `n + 1`
members.

*Needs:* §§2.1, 2.3, 3.1; KakutaniFixedPointAndContinuousGames §4.1; QuasiIsometries §§1.4,
1.5; Mathlib `Convexity.StdSimplex`, `Module.finrank`, `LinearEquiv.toContinuousLinearEquiv`; Tau
Ceti `TauCeti.knaster_kuratowski_mazurkiewicz`.

**Checks.**

- Covering theorem, `n = 1`: closed sets covering a segment, none containing both ends, have a
  common point of two of them, by connectedness.
- The hypothesis on facets is needed: the simplex itself is a cover by one set.
- Closedness is needed: `[0, 1/2)` and `[1/2, 1]` cover the segment and are disjoint.
- For `n = 0` the space `E` is a point and the lower bound is empty.

### Dependencies

Layers 1–2; KakutaniFixedPointAndContinuousGames §4.1; QuasiIsometries §§1.4, 1.5, 2.1; Tau Ceti
`TauCeti.knaster_kuratowski_mazurkiewicz`.

## Layer 4: groups

### 4.1 The asymptotic dimension of a group

Define `Group.Generators.asdim P` as `Metric.asdim P.WithWordMetric`, and prove that
`P.asdim = Q.asdim` for generating families `P`, `Q` of one group with finite index types. Define
`Group.asdim G : ℕ∞`, for a group with `Group.FG G`, as this common value. Prove, for finitely
generated groups:
- `Group.asdim G = Group.asdim H` if `Group.QuasiIsometric G H`; in particular for a subgroup of
  finite index and for a quotient by a finite normal subgroup;
- `Group.asdim H ≤ Group.asdim G` for a finitely generated subgroup `H` of `G`, and more
  generally for an injective homomorphism `H →* G` (`WordAsdimLE.of_injective`);
- `Group.asdim (G × H) ≤ Group.asdim G + Group.asdim H`;
- `Group.asdim G = 0` iff `G` is finite (`wordAsdimLE_zero_iff`; clayMargalit17, Office Hour 11,
  Exercise 13).

`Suggested.lean` states the theorems about groups for one generating family `P`, with the
predicate `WordAsdimLE P n`, which unfolds `Metric.AsdimLE P.WithWordMetric n`: for every `r`
there are `D`, a colouring `c : G → Fin (n + 1)` and a choice of patch `p : G → G` such that two
elements `g`, `h` of one colour have `P.wordLength (g⁻¹ * h) ≤ D` if `p g = p h`, and
`r < P.wordLength (g⁻¹ * h)` otherwise. `wordAsdimLE_iff` compares it with `AsdimLE` for the
distance of Mathlib's `Group.Generators.normedGroup`, which is `P.wordLength (g⁻¹ * h)`.

*Proof sketch of the second.* An injective homomorphism `u` of finitely generated groups is a
coarse embedding of word metrics: it is Lipschitz, and for each `S` the set of `h` with
`|u h| ≤ S` is finite, so the word lengths of its elements are bounded.

*Needs:* §§2.1, 2.3, 3.1; QuasiIsometries §§3.1, 3.3, 3.4, 5.1, 5.2; Mathlib
`Group.Generators.wordLength`, `Group.Generators.normedGroup`.

**Checks.**

- The inclusion of a finitely generated subgroup need not be a quasi-isometric embedding: in
  `⟨a, t | t a t⁻¹ = a²⟩` the element `a ^ (2 ^ k)` has word length at most `2 k + 1`. This is
  why §2.1 is stated for coarse embeddings.
- For `ℤ` the families `(1)` and `(2, 3)` give the same value, `1`.

### 4.2 Free abelian groups, free groups and infinite dimension

Prove:
- `Group.asdim (Multiplicative (Fin n → ℤ)) = n` (`wordAsdimLE_freeAbelian_iff`);
- `Group.asdim (FreeGroup α) = 1` for a nonempty finite type `α` (`wordAsdimLE_freeGroup_iff`;
  clayMargalit17, Office Hour 11, Exercise 18), and `Group.asdim G ≤ 1` for a finitely generated
  group with a free subgroup of finite index;
- if for every `n` there is an injective homomorphism `Multiplicative (Fin n → ℤ) →* G`, then
  `Group.asdim G = ⊤` (`not_wordAsdimLE_of_forall_injective`).

*Needs:* §§3.2, 3.3, 4.1; QuasiIsometries §§3.2, 5.3; EndsOfGroups §3.1.

**Checks.**

- `Multiplicative (Fin m → ℤ)` and `Multiplicative (Fin n → ℤ)` are quasi-isometric iff `m = n`;
  GrowthOfGroups §1.4 proves this by counting.
- `FreeGroup (Fin 2)` and `ℤ` both have asymptotic dimension `1` and are not quasi-isometric
  (EndsOfGroups §3.1): the asymptotic dimension does not separate them.
- `FreeGroup (Fin 2) × FreeGroup (Fin 2)` has asymptotic dimension `2`: at most `2` by §4.1, and
  at least `2` as it contains `ℤ × ℤ`.

### 4.3 Hyperbolic groups

Prove: a hyperbolic group has finite asymptotic dimension (`exists_wordAsdimLE_of_fourPoint`,
with the four-point condition for the word metric as hypothesis; roe05).

*Proof sketch.* Fix a finite generating family and `δ` such that geodesic triangles in the
realization of the Cayley graph are `δ`-slim (HyperbolicGroups §§1.1, 2.1, 2.2), and let `R` be a
large integer. Let `A k` be the set of `g` with
`k R ≤ |g| < (k + 1) R`. For `k ≥ 1` and `x` of word length `(k − 1) R`, let `U k x` be the set
of `g ∈ A k` such that some geodesic word for `g` has a prefix with product `x`. With `A 0`,
these sets cover the group and are `4 R`-bounded. If `g ∈ U k x` and `g' ∈ U k x'` are at
distance at most `R / 2`, slimness of a triangle with vertices `1`, `g`, `g'` bounds the
distance from `x` to `x'` by a constant `c` depending only on `δ`. A ball of radius `R / 4`
meets at most two of the `A k`, so it meets at most `2 N` of the sets, for `N` the number of
elements of word length at most `c`. This is (b) of §1.2.

*Needs:* §§1.2, 4.1; HyperbolicGroups §§1.1, 2.1, 2.2, 4.1.

**Checks.**

- For a free group with its basis, `δ = 0` and `c = 0`, and the sets `U k x` are those of §3.2.
- The bound depends on the generating family: for `ℤ` with the family `(1)` it is `1`, and
  with the family `(2, 3)`, where `δ > 0`, it is larger.

### Dependencies

Layers 1–3; QuasiIsometries §§3.1–3.4, 5.1–5.3; EndsOfGroups §3.1; HyperbolicGroups §§1.1, 2.1,
2.2, 4.1.

## Downstream consumers

- **RightAngledArtinGroups**, **LamplighterGroups** and **ThompsonGroupF** use §4.2: the first
  for the lower bound by the size of a clique, the others for infinite asymptotic dimension.

## Scope and ownership

- **Owned here.** Dimension zero at a scale, `Metric.AsdimLE`, `Metric.asdim` and the equivalent
  forms (Layer 1); coarse invariance, the union theorem and the product theorem (Layer 2); the
  values for bounded spaces, the line, trees and normed spaces, and the covering theorem for the
  simplex (Layer 3); `Group.asdim`, its invariance and monotonicity, and the values for free
  abelian, free and hyperbolic groups (Layer 4).
- **Left to QuasiIsometries.** Quasi-isometries, `Metric.ripsGraph`, the word metric as a metric
  space, `Group.QuasiIsometric`.
- **Left to KakutaniFixedPointAndContinuousGames.** The lemma of Knaster, Kuratowski and
  Mazurkiewicz.
- **Left to EndsOfGroups and HyperbolicGroups.** The Cayley graph of a free group as a tree;
  hyperbolic groups and slim triangles.
- **Not in scope.** The covering dimension of topological spaces and its decomposition theorem
  (clayMargalit17, §11.4, Lemma 11.1 and Theorem 11.2); maps to uniform simplicial complexes
  (Exercise 9 (d)); the Hurewicz-type mapping theorem and the bound
  `asdim G ≤ asdim N + asdim (G / N)` for extensions; the value `2` for the hyperbolic plane and
  for surface groups; braid, Artin, Coxeter and mapping class groups (clayMargalit17, §11.8);
  the Assouad–Nagata dimension; property A, and the theorem of Yu on the Novikov conjecture;
  groups of asymptotic dimension `1`.

## Exact supplier contracts

### From Mathlib

- `PseudoMetricSpace`, `Metric.closedBall`, `Metric.infDist`, the distance on products and on
  finite products.
- `SimpleGraph.IsTree`, `SimpleGraph.dist` (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`,
  `Mathlib/Combinatorics/SimpleGraph/Metric.lean`).
- `Convexity.StdSimplex`; `Module.finrank`; `LinearEquiv.toContinuousLinearEquiv`.
- `Group.FG`, `Group.Generators`, `Group.Generators.wordLength`, `Group.Generators.normedGroup`
  (`Mathlib/Geometry/Group/WordMetric.lean`).

### From Tau Ceti

- `TauCeti.knaster_kuratowski_mazurkiewicz`
  (`TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.lean`), for points of a real normed
  space.

### From other roadmaps

- **QuasiIsometries**: §1.3 (quasi-isometric embeddings), §1.4 (quasi-inverses), §1.5
  (`Metric.QuasiIsometric`), §2.1 (`Metric.ripsGraph`), §3.1
  (`WithWordMetric`, finite balls), §3.2 (the Cayley graph and its distance), §3.3 (change of
  generators), §3.4 (homomorphisms), §5.1 (`Group.QuasiIsometric`), §5.2 (finite index and
  finite kernels), §5.3 (`ℤⁿ` and Euclidean space).
- **CoarseGeometryOfGroupsDictionary**, §1.6: coarse embeddings, and quasi-isometric embeddings
  as coarse embeddings.
- **KakutaniFixedPointAndContinuousGames**, §4.1: the lemma of Knaster, Kuratowski and
  Mazurkiewicz.
- **EndsOfGroups**, §3.1: the Cayley graph of a free group for its basis is a tree.
- **HyperbolicGroups**: §1.1 (hyperbolicity passes along an isometry with quasi-dense range),
  §2.1 (the realization of a graph), §2.2 (slim triangles), §4.1 (`Group.IsHyperbolic`).

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 11 (G. Bell, *Asymptotic
  dimension*): §§11.5–11.6, Theorem 11.3, Exercises 7–18, Projects 6 and 7.
- **bellDranishnikov08.** G. Bell and A. Dranishnikov, *Asymptotic dimension*, Topology Appl.
  155 (2008), 1265–1296; arXiv:math/0703766. The statement numbers cited are those of version 2
  of the arXiv text: Theorem 19, Corollary 26, Lemma 36, Theorem 37.
- **brodskiyDydakLevinMitra08.** N. Brodskiy, J. Dydak, M. Levin and A. Mitra, *A Hurewicz
  theorem for the Assouad–Nagata dimension*, J. London Math. Soc. 77 (2008), 741–756;
  arXiv:math/0605416. Definition 2.3 and Theorem 2.4 are numbered as in version 2 of the arXiv
  text.
- **engelking78.** R. Engelking, *Dimension Theory*, North-Holland (1978).
- **gromov93.** M. Gromov, *Asymptotic invariants of infinite groups*, in Geometric Group
  Theory, Vol. 2, London Math. Soc. Lecture Note Ser. 182, Cambridge University Press (1993).
- **roe05.** J. Roe, *Hyperbolic groups have finite asymptotic dimension*, Proc. Amer. Math.
  Soc. 133 (2005), 2489–2490.
- **Existing formalization.** D. Kaysin, `lean-coarse-geometry` (Lean 4): quasi-isometries and
  coarse geometry of groups; it has no asymptotic dimension.
