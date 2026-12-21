# Roadmap: quasi-isometries, word metrics and the Milnor–Schwarz lemma

**Summary.** A finitely generated group becomes a metric space once a finite generating family is
chosen: the distance from `g` to `h` is the least number of generators and inverses of generators
whose product is `g⁻¹h`. The metric depends on the family, but only up to quasi-isometry, the
equivalence of metric spaces that lets distances be distorted by a bounded factor and a bounded
additive error. This roadmap builds quasi-isometries of pseudometric spaces, the word metric and
the Cayley graph of a generating family, and the Milnor–Schwarz lemma, which makes a group
quasi-isometric to every space on which it acts geometrically. Its main sources are Office Hours
2 and 7 of *Office Hours with a Geometric Group Theorist*.

The headline theorems are these.

- *Quasi-inverses.* Let `f : X → Y` be a map of pseudometric spaces with
  `d(x, x')/c − b ≤ d(f x, f x') ≤ c · d(x, x') + b` for all `x, x'`, whose range comes within a
  bounded distance of every point of `Y`. Then there is a map `g : Y → X` satisfying inequalities
  of the same form, with `g ∘ f` and `f ∘ g` at bounded distance from the identity maps.
  Being quasi-isometric is therefore an equivalence relation.
- *The Cayley graph.* For a generating family of a group `G`, the graph distance between `g` and
  `h` in the Cayley graph is the word length of `g⁻¹h`.
- *Change of generators.* For two finite generating families of one group, each word length is at
  most a constant multiple of the other.
- *The Milnor–Schwarz lemma.* Let a group `G` act by isometries on a nonempty pseudometric space
  `X`. Suppose that `X` is coarsely geodesic: for some constants `r, L, C`, any two points `x, y`
  are joined by a chain of at most `L · d(x, y) + C` steps, each of length at most `r`. Suppose
  that every bounded set meets only finitely many of its translates, and that the translates of
  some bounded set cover `X`. Then `G` is finitely generated, and for every finite generating
  family and every `x₀ ∈ X` the orbit map `g ↦ g · x₀` is a quasi-isometry from `G` with its word
  metric to `X`. These hypotheses hold for a properly discontinuous action by isometries, with
  compact quotient, on a nonempty proper geodesic space.
- *Consequences.* The inclusion of a finite-index subgroup of a finitely generated group is a
  quasi-isometry. A surjective homomorphism with finite kernel between finitely generated groups
  is a quasi-isometry. The group `ℤⁿ` is quasi-isometric to Euclidean `n`-space. The free groups
  of ranks `m` and `n` are quasi-isometric whenever `m, n ≥ 2`.

Neighbours:
- **Mathlib** supplies generating families (`Group.Generators`), the word length and the word
  norm, and Cayley graphs of arbitrary connection sets.
- **GraphSymmetryAndCayleyGraphs** owns the Cayley graph as an object of algebraic graph theory:
  its connectivity criterion and the action of the group on it by left multiplication (§§3.1–3.2).
  This roadmap owns its metric: walks, words and the graph distance.
- **HopfRinow**, a completed roadmap, defines length spaces and geodesic spaces in its Layer 4;
  Tau Ceti has them, and they supply the classical hypotheses of the Milnor–Schwarz lemma.
- **FreeGroupsAndLimitGroups** owns subgroups of free groups; its Schreier index formula, which
  Tau Ceti has, gives the quasi-isometries between free groups.
- **DehnFunctions**, **HyperbolicGroups**, **EndsOfGroups**, **GrowthOfGroups** and
  **AsymptoticDimension** each prove that their invariant does not change under quasi-isometry,
  and take the consequences for groups of Layer 5 from here; HyperbolicGroups also takes the
  lemma of Layer 4, and AsymptoticDimension the definitions of Layers 1 to 3.

How to read the build: Layer 1 is quasi-isometries of pseudometric spaces. Layer 2 is coarsely
geodesic spaces and quasi-geodesics. Layer 3 is the word metric and the Cayley graph. Layer 4 is
the Milnor–Schwarz lemma. Layer 5 holds its consequences for groups. Layers 1 and 2 involve no
groups, and Layer 3 uses Layer 1 only in §3.3.

## Conventions

- **Spaces.** All spaces are pseudometric (`PseudoMetricSpace`), with real-valued distance
  `dist`. Nothing is assumed nonempty, complete, proper or geodesic unless stated.
- **Constants.** Constants are nonnegative reals of type `ℝ≥0`, as for Mathlib's `LipschitzWith`
  and `AntilipschitzWith`. They are not required to be positive or at least `1`.
- **No division in lower bounds.** A lower bound `d(x, x')/c − b ≤ d(f x, f x')` is always written
  `dist x x' ≤ c * dist (f x) (f x') + c * b`. For `c ≠ 0` the two say the same.
- **`(c, b)`-quasi-isometric embedding** has the textbook meaning:
  `d(x, x')/c − b ≤ d(f x, f x') ≤ c · d(x, x') + b`. A quasi-isometry is a quasi-isometric
  embedding with quasi-dense range, as in Office Hour 7 and in Bridson–Haefliger, Definition
  I.8.14; §1.4 proves that this is the same as having a quasi-inverse, which is Löh's definition.
- **Word metric.** The word length of `g` for a generating family `P : Group.Generators G ι` is
  Mathlib's `P.wordLength g`: the least length of a word in the letters `P.val i` and their
  inverses with product `g`. The distance is `dist g h = P.wordLength (g⁻¹ * h)`. It is invariant
  under left multiplication, and `g` is joined to `g * P.val i` in the Cayley graph.
- **The metric space `(G, d_P)`.** Mathlib's `P.normedGroup : NormedGroup G` is a definition, not
  an instance, since the metric depends on `P`. Statements about `G` as a metric space are made on
  the type synonym `P.WithWordMetric` of §3.1, which carries that structure as an instance.
  `Suggested.lean` does not declare the synonym. Where §§3.3, 4.3, 4.4, 5.2 and 5.3 say that a map
  out of or into a word metric is Lipschitz or a quasi-isometry, it states the inequalities
  between word lengths and distances that this unfolds to. The relation of §5.1, used in §5.4, is
  stated there with the metric of `P.normedGroup` passed explicitly.
- **Generating families.** The index type of a generating family is arbitrary. Finiteness of the
  index type is stated where it is used; a family may repeat elements and may contain `1`.
- **Additive groups.** Mathlib's `AddGroup.Generators` and `AddGroup.Generators.wordLength` are
  the additive forms. Every target of Layers 3 to 5 has an additive form, obtained with
  `to_additive`.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap, and is marked as one where it
  is introduced. The names `cayleySimpleGraph` and `dist_cayleySimpleGraph`, in the namespace
  `Group.Generators`, are those of a Mathlib pull request adding the file
  `Mathlib/Geometry/Group/CayleySimpleGraph.lean`; names of objects that also occur in
  `lean-coarse-geometry` (see *References*) are taken from there. The dot form
  `P.cayleySimpleGraph` of this text is the intended one; `Suggested.lean` declares
  `cayleySimpleGraph` inside the roadmap namespace and applies it as a function
  (`cayleySimpleGraph P`). In the same way the prefix `Metric.` of `Metric.CoarseLipschitzWith`,
  `Metric.QuasiIsometric` and the other names of Layers 1 and 2 is the intended namespace;
  `Suggested.lean` declares those names in the roadmap namespace without it.

## Layer 1: quasi-isometries

### 1.1 Coarse Lipschitz and coarse anti-Lipschitz maps

For `L C : ℝ≥0` and `f : X → Y` define
- `Metric.CoarseLipschitzWith L C f`: `dist (f x) (f x') ≤ L * dist x x' + C` for all `x, x'`;
- `Metric.CoarseAntilipschitzWith L C f`: `dist x x' ≤ L * dist (f x) (f x') + C` for all `x, x'`.

In cornulierHarpe16, Definition 3.A.8, maps of these two kinds are called *large-scale
Lipschitz* and *large-scale expansive*.

Prove for each: monotonicity in both constants; the identity map with constants `(1, 0)`;
composition, with constants `(L₂ L₁, L₂ C₁ + C₂)` for coarse Lipschitz maps `g ∘ f` and
`(L₁ L₂, L₁ C₂ + C₁)` for coarse anti-Lipschitz ones; that Mathlib's `LipschitzWith L f` gives
`CoarseLipschitzWith L 0 f` and `AntilipschitzWith L f` gives `CoarseAntilipschitzWith L 0 f`, with
the converses; restriction to a subtype. Prove that a coarse Lipschitz map sends bounded sets to
bounded sets, and that the preimage of a bounded set under a coarse anti-Lipschitz map is bounded.
Prove (proposed name `coarseAntilipschitzWith_iff_inv_mul_sub_le`): for `L ≠ 0`,
`CoarseAntilipschitzWith L (L * C) f` iff `L⁻¹ * dist x x' - C ≤ dist (f x) (f x')` for all
`x, x'`.

*Needs:* Mathlib `LipschitzWith`, `AntilipschitzWith`, `Bornology.IsBounded`.

**Checks.**

- The floor map `ℝ → ℤ` is `CoarseLipschitzWith 1 1` and `CoarseAntilipschitzWith 1 1`. It is not
  continuous, so not Lipschitz.
- `x ↦ x ^ 2` on `ℝ` is not coarse Lipschitz for any constants, and `x ↦ |x|` on `ℝ` is not coarse
  anti-Lipschitz for any constants: `|x| = |-x|`.
- A constant map on a space of infinite diameter is `CoarseLipschitzWith 0 0` and is not coarse
  anti-Lipschitz.

### 1.2 Maps at finite distance

Define `Metric.HasFiniteDist f g` for `f g : ι → Y`: there is `C : ℝ≥0` with
`dist (f i) (g i) ≤ C` for all `i`; such maps are *close* in cornulierHarpe16, Definition
3.A.3. Prove that it is an equivalence relation, that it is preserved
by composition on the right with any map, and by composition on the left with a coarse Lipschitz
map. Prove that if `f` is coarse Lipschitz (respectively coarse anti-Lipschitz) and
`HasFiniteDist f g`, then so is `g`, with the same multiplicative constant.

*Needs:* §1.1.

**Checks.**

- On `ℝ`, `x ↦ x + 1` is at finite distance from the identity and `x ↦ 2 * x` is not.
- Composition on the left with an arbitrary map does not preserve finite distance: `x ↦ x` and
  `x ↦ x + 1` on `ℝ` composed with `x ↦ x ^ 2`.

### 1.3 Quasi-isometric embeddings

Define
- `Metric.IsQuasiIsometricEmbeddingWith c b f`: `CoarseLipschitzWith c b f` and
  `CoarseAntilipschitzWith c (c * b) f`;
- `Metric.IsQuasiIsometricEmbedding f`: this holds for some `c b`. (bridsonHaefliger99,
  Definition I.8.14; loeh17, Definition 5.1.6.)

Prove that a map which is `CoarseLipschitzWith L₁ C₁` and `CoarseAntilipschitzWith L₂ C₂` is a
quasi-isometric embedding, with constants `(max (max L₁ L₂) 1, max C₁ C₂)`. Prove that an isometry
is a `(1, 0)`-quasi-isometric embedding (`Isometry.isQuasiIsometricEmbeddingWith`), that a
composition of quasi-isometric embeddings is one, that a map at finite distance from a
quasi-isometric embedding is one, and that the restriction of one to a subtype is one. For a
quasi-isometric embedding `f`, a set `s` is bounded iff `f '' s` is.

*Needs:* §§1.1–1.2; Mathlib `Isometry`.

**Checks.**

- A `(c, b)`-quasi-isometric embedding satisfies `dist x x' ≤ c * b` whenever `f x = f x'`: it
  need not be injective, but its fibres have bounded diameter.
- On `ℝ`, `x ↦ 2 * x + sin x` is a quasi-isometric embedding; `x ↦ x ^ 2`, `x ↦ |x|` and
  `x ↦ log (1 + |x|)` are not.
- `(0, b)`: `IsQuasiIsometricEmbeddingWith 0 b f` forces `dist x x' = 0` for all `x, x'`.

### 1.4 Quasi-isometries and quasi-inverses

Define
- `Metric.QuasiDenseRange f` for `f : ι → Y`: there is `C : ℝ≥0` such that every `y` has an `i`
  with `dist (f i) y ≤ C`;
- `Metric.IsQuasiIsometry f`: `f` is a quasi-isometric embedding with quasi-dense range
  (bridsonHaefliger99, Definition I.8.14).

Prove:
- **Quasi-inverse** (`IsQuasiIsometry.exists_quasiInverse`, for the existence). If `f` is a
  `(c, b)`-quasi-isometric embedding and every point of `Y` is within `C` of the range, every
  `g : Y → X` with `dist (f (g y)) y ≤ C` for all `y` is a quasi-isometric embedding with
  `dist (g (f x)) x ≤ c * C + c * b` for all `x`. Such a `g` exists.
- **Characterization** (`isQuasiIsometry_iff_exists_quasiInverse`). `f` is a quasi-isometry iff it
  is a quasi-isometric embedding and there is a quasi-isometric embedding `g : Y → X` with
  `HasFiniteDist (g ∘ f) id` and `HasFiniteDist (f ∘ g) id`. It is enough that `f` and `g` be coarse
  Lipschitz (`CoarseLipschitzWith.isQuasiIsometry`). The second form is the definition of loeh17,
  Definition 5.1.6, and the equivalence is loeh17, Proposition 5.1.10.
- The identity is a quasi-isometry; so is a composition of two (`IsQuasiIsometry.comp`); so is a
  map at finite distance from one; a quasi-inverse of a quasi-isometry is one.
- A surjective isometry is a quasi-isometry, and so is a surjective map that is Lipschitz and
  anti-Lipschitz (proposed name `isQuasiIsometry_of_bilipschitz`). An isometry with dense range is
  a quasi-isometry; in particular the map of a space into its completion is one.

*Proof sketch of the quasi-inverse.* `dist (g y) (g y') ≤ c * dist (f (g y)) (f (g y')) + c * b`
and `dist (f (g y)) (f (g y')) ≤ dist y y' + 2 * C`; in the other direction
`dist y y' ≤ dist (f (g y)) (f (g y')) + 2 * C ≤ c * dist (g y) (g y') + b + 2 * C`. For the last
claim apply the lower bound of `f` to the pair `g (f x)`, `x`. (clayMargalit17, Office Hour 7,
Exercise 9; bridsonHaefliger99, Exercise I.8.16.)

*Needs:* §§1.1–1.3; Mathlib `LipschitzWith`, `AntilipschitzWith`, `DenseRange`,
`UniformSpace.Completion`.

**Checks.**

- The inclusion `ℤ → ℝ` is a quasi-isometry, with the floor map as a quasi-inverse.
- The inclusion `[0, ∞) → ℝ` is an isometry and is not a quasi-isometry: its range is not
  quasi-dense. No claim is made here that the two spaces are not quasi-isometric; EndsOfGroups
  proves it.
- For empty `X` and nonempty `Y` the unique map `X → Y` is a quasi-isometric embedding and not a
  quasi-isometry; there is no map `Y → X` at all.
- `x ↦ 2 * x` on `ℝ` is a quasi-isometry which is not at finite distance from any isometry of `ℝ`.

### 1.5 Quasi-isometric spaces

Define `Metric.QuasiIsometric X Y`: there is a quasi-isometry `X → Y` (bridsonHaefliger99,
Definition I.8.14; loeh17, Definition 5.1.6). Prove that it is reflexive, symmetric and transitive
(`QuasiIsometric.refl`, `QuasiIsometric.symm`, `QuasiIsometric.trans`). Prove:
- two nonempty bounded spaces are quasi-isometric, a nonempty space is quasi-isometric to a
  one-point space iff it is bounded, and a space quasi-isometric to a bounded space is bounded;
- `X` is quasi-isometric to every subspace `s` such that every point of `X` is within a fixed
  distance of `s`;
- `X × Y` with Mathlib's sup metric is quasi-isometric to `X' × Y'` when `X` is to `X'` and `Y` is
  to `Y'`;
- for a finite type `n`, `EuclideanSpace ℝ n` and `n → ℝ` with the sup metric are quasi-isometric
  by the identity map.

*Needs:* §1.4; Mathlib `EuclideanSpace`, `EuclideanSpace.equiv`.

**Checks.**

- `ℤ` and `ℝ` are quasi-isometric; `ℝ` and a one-point space are not.
- The empty space is quasi-isometric only to empty spaces.
- `ℚ` and `ℝ` are quasi-isometric, by the inclusion.

### 1.6 The quasi-isometry group

Define `Metric.QuasiIsometryGroup X` (a proposed name) as the quasi-isometries `X → X` modulo
`HasFiniteDist`, with composition. Prove that it is a group, the inverse of a class being the
class of any quasi-inverse. Define the homomorphism `(X ≃ᵢ X) →* QuasiIsometryGroup X`, and for a
quasi-isometry `f : X → Y` the isomorphism `QuasiIsometryGroup X ≃* QuasiIsometryGroup Y` sending
the class of `u` to the class of `f ∘ u ∘ g`, for any quasi-inverse `g` of `f`; prove that it does
not depend on `g`. (clayMargalit17, Office Hour 7, Exercises 11–14.)

*Needs:* §§1.2–1.4; Mathlib `IsometryEquiv`.

**Checks.**

- If `X` is bounded, `QuasiIsometryGroup X` is trivial.
- On `ℝ`, every translation maps to `1`, so the homomorphism from the isometry group is not
  injective.
- `a ↦ (x ↦ a * x)` is an injective homomorphism `ℝˣ →* QuasiIsometryGroup ℝ`.
- The maps `n ↦ ⌊a * n⌋` on `ℤ`, for real `a > 0`, are quasi-isometries in pairwise distinct
  classes, so `QuasiIsometryGroup ℤ` is uncountable, while `ℤ ≃ᵢ ℤ` is countable.

### Dependencies

Mathlib `LipschitzWith`, `AntilipschitzWith`, `Isometry`, `IsometryEquiv`, `Bornology.IsBounded`.

## Layer 2: coarsely geodesic spaces and quasi-geodesics

### 2.1 Chains and coarsely geodesic spaces

Define, for `r L C : ℝ≥0`:
- `Metric.ripsGraph X r`, the simple graph on `X` with `x` adjacent to `x'` iff `x ≠ x'` and
  `dist x x' ≤ r`. A walk in it is an *`r`-chain*.
- `Metric.IsCoarselyConnectedSpaceWith X r` (a proposed name): `ripsGraph X r` is connected (so
  `X` is nonempty);
- `Metric.IsCoarselyGeodesicSpaceWith X r L C`: any `x, x'` are joined by a walk `p` in
  `ripsGraph X r` with `p.length ≤ L * dist x x' + C`;
- the classes `Metric.IsCoarselyConnectedSpace X` and `Metric.IsCoarselyGeodesicSpace X` (proposed
  names): the condition holds for some constants. (cornulierHarpe16, Definitions 3.B.1 and 3.B.5.)

The property called coarsely geodesic here is the *large-scale geodesic* of cornulierHarpe16,
Definition 3.B.1(c). That source's own *coarsely geodesic*, Definition 3.B.1(b), bounds the number
of steps by an arbitrary nondecreasing function of `dist x x'`, and is weaker.

Prove monotonicity in each constant; that a nonempty coarsely geodesic space is coarsely
connected; that a sequence `x₀, …, xₙ` with `dist xᵢ xᵢ₊₁ ≤ r` gives a walk of length at most `n`
in `ripsGraph X r` from `x₀` to `xₙ` (consecutive points may coincide); and that a walk `p` from
`x` to `x'` in `ripsGraph X r` has `dist x x' ≤ r * p.length`.

Prove the **coarse Lipschitz criterion** (`IsCoarselyGeodesicSpaceWith.coarseLipschitzWith`): if
`X` is `(r, L, C)`-coarsely geodesic and `f : X → Y` has `dist (f x) (f x') ≤ K` whenever
`dist x x' ≤ r`, then `CoarseLipschitzWith (K * L) (K * C) f` (compare cornulierHarpe16,
Proposition 3.B.9(1), which assumes a bound at every scale).

Prove **invariance**: if `f : X → Y` is a quasi-isometry and `X` is coarsely geodesic, so is `Y`
(cornulierHarpe16, Proposition 3.B.7(5)).

*Needs:* §§1.1–1.4; Mathlib `SimpleGraph.Walk`, `SimpleGraph.Connected`.

**Checks.**

- `ℤ` is `(1, 1, 0)`-coarsely geodesic; it is not `(r, L, C)`-coarsely geodesic for any `r < 1`.
- The set of powers of `2` in `ℝ` is not coarsely connected at any scale.
- `ℝ` with the metric `√|x − y|` is coarsely connected at every scale `r > 0` and is not coarsely
  geodesic in the sense of this section: an `r`-chain from `0` to `t > 0` has at least `t / r²`
  steps, and `dist 0 t = √t`. It is coarsely geodesic in the sense of cornulierHarpe16, Definition
  3.B.1(b): points at distance `d` are joined by an `r`-chain of at most `d² / r² + 1` steps. The
  affine bound on the number of steps is what §4.3 needs; it cannot be weakened to connectedness,
  nor to a bound by another function of the distance (Checks of §4.3).
- The criterion needs its hypothesis: on `ℝ` with the metric `√|x − y|`, the identity map to `ℝ`
  with its usual metric moves `r`-close points by at most `r²` and is not coarse Lipschitz.

### 2.2 Length spaces, geodesic spaces and normed spaces

Prove that a length space with finite distances (Tau Ceti `TauCeti.IsLengthSpace` on a
pseudometric space) is `(r, r⁻¹, 2)`-coarsely geodesic for every `r > 0`, and that a geodesic
space (Tau Ceti `TauCeti.IsGeodesicSpace`) is `(r, r⁻¹, 1)`-coarsely geodesic for every `r > 0`.
Real normed spaces are geodesic spaces by Tau Ceti's `TauCeti.IsGeodesicSpace.of_normedAddTorsor`,
so they are coarsely geodesic. For geodesic spaces compare cornulierHarpe16, Remark 3.B.2, which
has the implication without constants; the case of length spaces is proved here without a source.

*Proof sketch.* Along a geodesic segment from `x` to `x'` take the points at parameters `k / n`,
`n = ⌈dist x x' / r⌉`. In a length space take a curve of length less than `dist x x' + r` and cut
it into `⌈(dist x x' + r) / r⌉` pieces of length at most `r`.

*Needs:* §2.1; Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace.of_normedAddTorsor`.

**Checks.**

- `ℝ` is `(1, 1, 1)`-coarsely geodesic, and is not `(1, 1, 0)`-coarsely geodesic: the points `0`
  and `1/2` need one step.
- The unit circle in `ℝ²` with the restricted metric is not a geodesic space and is coarsely
  geodesic, being bounded and nonempty.

### 2.3 Quasi-geodesics

Define `Metric.IsQuasiGeodesicWith c b γ t t'` (a proposed name) for `γ : ℝ → X`: for all `s, s'`
in `Set.Icc t t'`, `dist (γ s) (γ s') ≤ c * |s - s'| + b` and
`|s - s'| ≤ c * dist (γ s) (γ s') + c * b`. No continuity is assumed. Prove:
- this says that the restriction of `γ` to `Set.Icc t t'` is a `(c, b)`-quasi-isometric embedding;
- restriction to a subinterval, and reparametrization by a translation of `ℝ`;
- if `γ` is a `(c, b)`-quasi-geodesic and `f` is a quasi-isometric embedding, `f ∘ γ` is a
  quasi-geodesic, with constants depending only on `c`, `b` and those of `f`;
- if `γ` is a geodesic segment from `x` to `x'` in Tau Ceti's sense, `s ↦ γ (s / dist x x')` is a
  `(1, 0)`-quasi-geodesic on `[0, dist x x']` when `x` and `x'` are at positive distance;
- **quasi-geodesic spaces** (proposed name
  `isCoarselyGeodesicSpace_iff_exists_isQuasiGeodesicWith`): `X` is coarsely geodesic iff there
  are `c, b` such that any two points `x, x'` are `γ t` and `γ t'` for some `t ≤ t'` and some
  `(c, b)`-quasi-geodesic `γ` on `[t, t']`.

*Proof sketch of the last.* A shortest walk `x₀, …, xₙ` in `ripsGraph X r` has
`|i − j| ≤ L * dist xᵢ xⱼ + C`, because each of its segments is a shortest walk; take
`γ s = x_⌊s⌋` on `[0, n]`. Conversely sample `γ` at the points `t + k`.

*Needs:* §§1.3, 2.1; Tau Ceti `TauCeti.IsGeodesicSegment`.

**Checks.**

- The logarithmic spiral `γ t = (t cos (log (1 + t)), t sin (log (1 + t)))` in the Euclidean plane
  satisfies `|s - s'| ≤ ‖γ s - γ s'‖ ≤ √2 * |s - s'|` for `s, s' ≥ 0`, so it is a
  `(√2, 0)`-quasi-geodesic on every `[0, T]`; and for every `R` there is `T` such that `γ` on
  `[0, T]` leaves the `R`-neighbourhood of the segment from `γ 0` to `γ T`. Quasi-geodesics in the
  plane do not stay close to geodesics (clayMargalit17, Office Hour 7, Exercise 15).
- `s ↦ ⌊s⌋` is a `(1, 1)`-quasi-geodesic in `ℤ` on every interval, and is not continuous.

### Dependencies

Layer 1; Mathlib `SimpleGraph.Walk`; Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`.

## Layer 3: the word metric and the Cayley graph

Throughout, `P : Group.Generators G ι` and `Q : Group.Generators G κ`.

### 3.1 The word metric as a metric space

Define the structure `Group.Generators.WithWordMetric P` with one field `ofWordMetric : G`
(proposed names, as is `WithWordMetric.mulEquiv` below), and give it:
- the group structure of `G`, with `WithWordMetric.mulEquiv : P.WithWordMetric ≃* G`;
- the `NormedGroup` structure with `‖g‖ = P.wordLength g.ofWordMetric`, built from Mathlib's
  `P.groupNorm`;
- the action of `G` by left multiplication, with `IsIsometricSMul G P.WithWordMetric`.

The distance is the word metric of cornulierHarpe16, Definition 4.B.2, for the set of values
of `P`.

Prove:
- `dist g h = P.wordLength (g⁻¹ * h)` and `dist g h ∈ ℕ`, so distinct points are at distance at
  least `1`, the topology is discrete and the space is complete;
- `(P.reindex he).wordLength = P.wordLength` for a surjection `e` of index types;
- `P.WithWordMetric` is `(1, 1, 0)`-coarsely geodesic (the prefixes of a geodesic word);
- for finite `ι`, `{g | P.wordLength g ≤ n}` is finite, with at most `(2 |ι| + 1) ^ n` elements;
  hence a subset of `P.WithWordMetric` is bounded iff it is finite, and `P.WithWordMetric` is a
  proper space.

*Needs:* §2.1; Mathlib `Group.Generators.wordLength`, `Group.Generators.groupNorm`,
`Group.Generators.exists_isGeodesic`, `Group.Generators.reindex`, `IsIsometricSMul`,
`ProperSpace`.

**Checks.**

- For `ℤ` with the family `(1)`, the word length of `n` is `|n|`.
- For `ℤ` with the family `(2, 3)`, the word length of `1` is `2` and that of `6` is `2`.
- For `ℤ × ℤ` with the family `((1, 0), (0, 1))`, the word length of `(a, b)` is `|a| + |b|`.
- For `FreeGroup α` with the family `FreeGroup.of`, the word length is `FreeGroup.norm`.
- For the family of all elements of `G`, every word length is at most `1`: with an infinite index
  type the balls are infinite and the metric is bounded.

### 3.2 The Cayley graph

Define `Group.Generators.cayleySimpleGraph P` as `SimpleGraph.mulCayley (Set.range P.val)`: `g`
and `h` are adjacent iff `g ≠ h` and `h = g * P.val i` or `g = h * P.val i` for some `i`. Define a
*letter* of `P` at a pair `(i, b) : ι × Bool` to be `P.val i` or its inverse, as in
`Group.Generators.wordProd`. Prove:
- **Words and walks.** For a word `l : List (ι × Bool)` and `g : G` there is a walk from `g` to
  `g * P.wordProd l` of length at most `l.length` (proposed name `exists_walk_of_word`); letters
  equal to `1` contribute no step. For a walk `p` from `g` to `h` there is a word of length
  `p.length` with product `g⁻¹ * h` (proposed name `walkWord`).
- **Distance** (`dist_cayleySimpleGraph`).
  `P.cayleySimpleGraph.dist g h = P.wordLength (g⁻¹ * h)`.
- For finite `ι` the Cayley graph is locally finite, every vertex having at most `2 |ι|`
  neighbours. This follows from Tau Ceti's `TauCeti.neighborSet_mulCayley` and
  `TauCeti.fintypeNeighborSetMulCayley`: the neighbours of `g` are the elements of
  `g • ((S ∪ S⁻¹) \ {1})`, for the finite set `S = Set.range P.val`.
- The identity `P.WithWordMetric → G` carries the graph `ripsGraph P.WithWordMetric 1` to
  `P.cayleySimpleGraph`.

The Cayley graph is connected: this is Tau Ceti's `TauCeti.connected_mulCayley_iff`, the criterion
of GraphSymmetryAndCayleyGraphs §3.1, for `S = Set.range P.val`. The action of `G` on it by left
multiplication, with its faithfulness (clayMargalit17, Theorem 2.2), is
GraphSymmetryAndCayleyGraphs §3.2 for the same `S`. Neither is proved again here.

*Needs:* §§2.1, 3.1; GraphSymmetryAndCayleyGraphs §3.1; Mathlib `SimpleGraph.mulCayley`,
`SimpleGraph.mulCayley_adj`, `SimpleGraph.dist`, `Group.Generators.wordProd`; Tau Ceti
`TauCeti.connected_mulCayley_iff`, `TauCeti.neighborSet_mulCayley`,
`TauCeti.fintypeNeighborSetMulCayley`.

**Checks.**

- For `ℤ` with the family `(1)`, `m` and `n` are adjacent iff `|m - n| = 1`. With the family
  `(2, 3)` they are adjacent iff `|m - n| ∈ {2, 3}`, and the vertices at distance at most `1` from
  `0` are `0, ±2, ±3` (clayMargalit17, Office Hour 7, §7.1).
- Removing from a family the indices `i` with `P.val i = 1` leaves a generating family with the
  same Cayley graph and the same word length.
- For `ℤ/2` with the family `(1)`, the Cayley graph has one edge, and the vertex `0` has one
  neighbour, not two.

### 3.3 Change of generators

Prove:
- `wordLength_le_mul_wordLength`: if `Q.wordLength (P.val i) ≤ K` for all `i`, then
  `Q.wordLength g ≤ K * P.wordLength g` for all `g`;
- for finite `ι` such a `K` exists (`exists_wordLength_le_mul_wordLength`), so that for finite
  `ι` and `κ` the map `WithWordMetric.congr P Q : P.WithWordMetric ≃* Q.WithWordMetric` (a
  proposed name), the identity of `G`, is Lipschitz with Lipschitz inverse, hence a
  quasi-isometry (clayMargalit17, Theorem 7.2 and Corollary 7.4; loeh17, Proposition 5.2.5).

*Needs:* §§1.4, 3.1; Mathlib `Group.Generators.wordLength_mul_le`,
`Group.Generators.wordLength_le_iff`.

**Checks.**

- On `ℤ` with `P = (1)` and `Q = (2, 3)`: `Q.wordLength n ≤ 2 * P.wordLength n` and
  `P.wordLength n ≤ 3 * Q.wordLength n`.
- Finiteness is needed: on `ℤ` the family of all elements and the family `(1)` have word metrics
  that are not quasi-isometric, the first being bounded.

### 3.4 Maps out of a word metric

Prove:
- `dist_le_mul_wordLength`: if `φ : G → X` satisfies `dist (φ g) (φ (g * P.val i)) ≤ K` for all
  `g` and `i`, then `dist (φ g) (φ h) ≤ K * P.wordLength (g⁻¹ * h)`;
- for a homomorphism `f : G →* H`, a generating family `R` of `H` and finite `ι`, `f` is Lipschitz
  from `P.WithWordMetric` to `R.WithWordMetric` (compare cornulierHarpe16, Proposition
  4.B.10(1));
- for surjective `f`, `(P.map f hf).wordLength (f g) ≤ P.wordLength g`, and
  `(P.map f hf).wordLength h` is the least `P.wordLength g` over `g` with `f g = h`.

*Needs:* §3.1; Mathlib `Group.Generators.map`, `Group.Generators.wordProd_append`.

**Checks.**

- For the quotient map `ℤ → ℤ/5` and the family `(1)`, the word length of the class of `4` is `1`.
- A homomorphism need not be a quasi-isometric embedding: `ℤ → ℤ`, `n ↦ 0`.

### Dependencies

Layers 1–2; Mathlib `Group.Generators`, `SimpleGraph.mulCayley`; GraphSymmetryAndCayleyGraphs §3.1;
Tau Ceti `TauCeti.connected_mulCayley_iff`, `TauCeti.fintypeNeighborSetMulCayley`.

## Layer 4: the Milnor–Schwarz lemma

### 4.1 Metrically proper and cobounded actions

For an action of `G` on a type `X` with a bornology define the classes
- `IsMetricallyProperSMul G X`: for every bounded `s`, the set `{g | (g • s ∩ s).Nonempty}` is
  finite;
- `IsCoboundedSMul G X`: there is a bounded `s` with `⋃ g, g • s = Set.univ`.

cornulierHarpe16, Definition 4.C.1, has both for a topological group, the first in the form of
the first item below, with *relatively compact* in place of *finite*.

For an action by isometries on a pseudometric space `X` and a point `x₀` prove:
- the action is metrically proper iff `{g | dist (g • x₀) x₀ ≤ R}` is finite for every `R`;
- the action is cobounded iff the orbit map `g ↦ g • x₀` has quasi-dense range, when `X` is
  nonempty;
- on a proper space, the action is metrically proper iff it is properly discontinuous (Mathlib
  `ProperlyDiscontinuousSMul`); metrically proper implies properly discontinuous on every
  pseudometric space;
- if the orbit space `MulAction.orbitRel.Quotient G X` is compact, the action is cobounded, and
  conversely on a proper space;
- both properties pass to the restriction of the action to a subgroup of finite index, and
  metric properness to every subgroup;
- for a generating family `P` with finite index type, the action of `G` on `P.WithWordMetric` is
  metrically proper and cobounded.

*Needs:* §§1.4, 3.1; Mathlib `Bornology.IsBounded`, `IsIsometricSMul`,
`ProperlyDiscontinuousSMul`, `ProperSpace`, `MulAction.orbitRel.Quotient`, `Subgroup.FiniteIndex`.

**Checks.**

- `ℤ` acting on `ℝ` by translations: metrically proper and cobounded.
- `ℤ` acting on `ℝ²` by `n • (x, y) = (x + n, y)`: metrically proper, not cobounded.
- `ℚ`, as a group, acting on `ℝ` by translations: cobounded, not metrically proper.
- Every group acts on the empty space by isometries, metrically properly and coboundedly.

### 4.2 Generation

Let `G` act by isometries on a pseudometric space `X` that is `r`-coarsely connected, and let `s`
be a bounded set with `⋃ g, g • s = Set.univ`. Put `B = Metric.cthickening r s` and
`S = {g | (g • B ∩ B).Nonempty}`. Prove that `S` generates `G`, and that if `x ∈ g • s`,
`x' ∈ g' • s` and `dist x x' ≤ r`, then `g⁻¹ * g' ∈ S`. Deduce `Group.fg_of_isCoboundedSMul`: if
moreover the action is metrically proper, `G` is finitely generated (cornulierHarpe16, Theorem
4.C.5(1), has this as compact generation, for locally compact groups).

The topological counterpart, for a connected space and an open set whose translates cover it, is
Tau Ceti's `TauCeti.closure_macbeathGenerators_eq_top`; neither statement contains the other.

*Needs:* §§2.1, 4.1; Mathlib `Metric.cthickening`, `Group.FG`.

**Checks.**

- For `ℤ` acting on `ℝ` with `s = [0, 1]` and `r = 1`: `B = [-1, 2]` and `S = {-3, …, 3}`.
- Coarse connectedness is needed: `ℤ × ℤ/2` acting on `ℝ × {0, 3}` by translation and swap is
  cobounded with `s = [0, 1] × {0}`, and for `r = 1` the set `S` lies in `ℤ × {0}`.

### 4.3 The lemma

Let `G` act by isometries on a nonempty `(r, L, C)`-coarsely geodesic space `X`, let `s` be a
bounded set with `⋃ g, g • s = Set.univ` and `x₀ ∈ s`, and let `B` and `S` be as in §4.2, with
`P_S` the generating family `Group.Generators.ofSet` of `S`. Prove, for all `g, h`:
- `dist (g • x₀) (h • x₀) ≤ 2 * Metric.diam B * P_S.wordLength (g⁻¹ * h)`;
- `P_S.wordLength (g⁻¹ * h) ≤ L * dist (g • x₀) (h • x₀) + C`;
- every point of `X` is within `Metric.diam s` of the orbit of `x₀`.

Deduce the **Milnor–Schwarz lemma** (`Group.Generators.isQuasiIsometry_smul_const`): if the
action is moreover metrically proper, then for every generating family `P` of `G` with finite
index type and every `x₀ : X`, the map `P.WithWordMetric → X`, `g ↦ g.ofWordMetric • x₀`, is a
quasi-isometry.

*Proof sketch.* A generator `t ∈ S` moves `x₀` by at most `2 * diam B`, since `x₀ ∈ B` and
`t • B` meets `B`; §3.4 gives the first bound. For the second take a chain `g • x₀ = x₀', …, xₙ' =
h • x₀` with `n ≤ L * dist (g • x₀) (h • x₀) + C` and elements `gᵢ` with `xᵢ' ∈ gᵢ • s`, `g₀ = g`,
`gₙ = h`; by §4.2 each `gᵢ⁻¹ * gᵢ₊₁` lies in `S`. With metric properness `S` is finite, and §3.3
passes from `P_S` to `P`. (svarc55; milnor68; clayMargalit17, Theorem 7.5; bridsonHaefliger99,
Proposition I.8.19; loeh17, Proposition 5.4.1; cornulierHarpe16, for locally compact groups:
Theorem 4.C.5(1) is the lemma for the pseudometric pulled back from the orbit, and Proposition
3.B.9(2) passes to the word metric.)

*Needs:* §§1.4, 2.1, 3.1, 3.3, 3.4, 4.1, 4.2; Mathlib `Group.Generators.ofSet`, `Metric.diam`.

**Checks.**

- For `ℤ` acting on `ℝ` by translations and `x₀ = 0`, the orbit map is the inclusion `ℤ → ℝ`.
- The infinite dihedral group `DihedralGroup 0` acts on `ℝ` by `r n • x = x + n` and
  `sr n • x = -x - n` (this is an action for Mathlib's multiplication, `r i * sr j = sr (j - i)`).
  It is by isometries, metrically proper and cobounded, so every orbit map is a quasi-isometry.
- The bound on the number of steps cannot be dropped: `ℤ` acts by translations on `ℝ` with the
  metric `√|x − y|`, isometrically, metrically properly and coboundedly, and that space is
  coarsely connected; the orbit map from `ℤ` with the family `(1)` is not a quasi-isometric
  embedding.
- Nonemptiness cannot be dropped: every group, finitely generated or not, satisfies the other
  hypotheses on the empty space.

### 4.4 The topological form

Prove (`Group.fg_of_properlyDiscontinuousSMul` and, for the quasi-isometry,
`Group.Generators.isQuasiIsometry_smul_const_of_properlyDiscontinuousSMul`): if `G` acts
by isometries on a nonempty proper pseudometric space `X` which is a length space, the action is
properly discontinuous and the orbit space is compact, then `G` is finitely generated and every
orbit map is a quasi-isometry from every word metric of a finite generating family. This is the
case of a *geometric action* on a proper geodesic space (clayMargalit17, Theorem 7.5).

*Needs:* §§2.2, 4.1, 4.2, 4.3; Mathlib `ProperlyDiscontinuousSMul`, `ProperSpace`; Tau Ceti
`TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`.

**Checks.**

- `ℤⁿ` acting on `EuclideanSpace ℝ (Fin n)` by translations satisfies the hypotheses.
- `ℤ` acting on `ℝ` by `n • x = 2 ^ n * x` is not an action by isometries, and the conclusion
  fails: the orbit of `0` is a point.

### Dependencies

Layers 1–3; Mathlib `IsIsometricSMul`, `ProperlyDiscontinuousSMul`, `Metric.cthickening`; Tau Ceti
`TauCeti.IsLengthSpace`.

## Layer 5: consequences for groups

### 5.1 Quasi-isometric groups

Define `Group.QuasiIsometric G H`, for groups `G` and `H`: there are finite types `ι`, `κ` and
generating families `P : Group.Generators G ι`, `Q : Group.Generators H κ` with
`Metric.QuasiIsometric P.WithWordMetric Q.WithWordMetric`. `Suggested.lean` states the relation
as `Group.QuasiIsometric` with index types `Fin k` and `Fin l`, to which every finite index type
reduces by `Group.Generators.reindex` (§3.1), and with the metric of Mathlib's
`Group.Generators.normedGroup` passed explicitly to `QuasiIsometric`, since `P.WithWordMetric` is
not declared there.

Prove that the condition of the definition then holds for all generating families with finite
index types (§3.3; compare cornulierHarpe16, Corollary 4.B.11), that the relation is symmetric
and transitive and is reflexive on finitely generated groups, and that isomorphic finitely
generated groups are quasi-isometric. Prove that a finitely generated group is quasi-isometric
to the trivial group iff it is finite.

*Needs:* §§1.5, 3.1, 3.3; Mathlib `Group.FG`, `Group.fg_iff_nonempty_finite_generators`.

**Checks.**

- `Group.QuasiIsometric G H` implies that `G` and `H` are finitely generated; for a group that is
  not finitely generated, such as `Multiplicative ℚ`, it is false of the group and itself.
- `ℤ` and the trivial group are not quasi-isometric.

### 5.2 Finite-index subgroups and finite kernels

Prove:
- **Finite index** (`Subgroup.isQuasiIsometry_subtype`). For a subgroup `H` of finite index in a
  finitely generated group `G` and generating families `Q` of `H` and `P` of `G` with finite index
  types, the inclusion `Q.WithWordMetric → P.WithWordMetric` is a quasi-isometry. That `H` is
  finitely generated is Schreier's lemma, which Mathlib has.
- **Finite kernel** (`MonoidHom.isQuasiIsometry_of_finite_ker`). A surjective homomorphism
  `f : G →* H` with finite kernel, between groups with generating families with finite index
  types, is a quasi-isometry of the word metrics. In particular so is `G → G ⧸ N` for a finite
  normal subgroup `N`.
- **Virtual isomorphism.** If `H₁ ≤ G₁` and `H₂ ≤ G₂` have finite index, `Nᵢ` is a finite normal
  subgroup of `Hᵢ`, `H₁ ⧸ N₁ ≃* H₂ ⧸ N₂` and `G₁` is finitely generated, then
  `Group.QuasiIsometric G₁ G₂`. In particular two finitely generated groups with isomorphic
  subgroups of finite index are quasi-isometric.

*Proof sketch.* `H` acts on `P.WithWordMetric` by left multiplication; a set of representatives of
the right cosets `H g` is finite and its translates cover. `G` acts on the word metric of `H`
through `f`, transitively, and `{g | f g ∈ B * B⁻¹}` is finite for finite `B`. Apply §4.3 with
`x₀ = 1`. (clayMargalit17, Office Hour 7, §7.4.)

*Needs:* §§4.1, 4.3, 5.1; Mathlib Schreier's lemma (`Mathlib/GroupTheory/Schreier.lean`),
`Subgroup.FiniteIndex`, `QuotientGroup.mk'`.

**Checks.**

- `ℤ → DihedralGroup 0`, `n ↦ r n`, is a quasi-isometry: its image has index `2`.
- The inclusion of the trivial subgroup in `ℤ` is not a quasi-isometry; the index is infinite.
- `ℤ × ℤ/2 → ℤ` is a quasi-isometry; `ℤ × ℤ → ℤ` is not, its kernel being infinite.

### 5.3 Free abelian groups and Euclidean space

Prove that for every generating family `P` of the additive group `Fin n → ℤ` with finite index
type, the inclusion `P.WithWordMetric → EuclideanSpace ℝ (Fin n)` is a quasi-isometry
(`Int.isQuasiIsometry_pi_euclideanSpace`; proposed name `Int.quasiIsometric_pi_euclideanSpace`
for the relation). For `n = 1` this is the inclusion of `ℤ` in `ℝ`. Compare cornulierHarpe16,
Proposition 4.C.11(3), where a cocompact closed subgroup of a compactly generated locally compact
group carries the metric restricted from the group.

*Needs:* §§1.5, 4.4; Mathlib `EuclideanSpace`, `AddGroup.Generators`.

**Checks.**

- For the standard family of `Fin 2 → ℤ` the word distance is `|a| + |b|` and the Euclidean
  distance is `√(a² + b²)`; the inclusion is a `(√2, 0)`-quasi-isometric embedding.

### 5.4 Free groups

Prove that `FreeGroup (Fin m)` and `FreeGroup (Fin n)` are quasi-isometric for all `m, n ≥ 2`:
`Group.QuasiIsometric (FreeGroup (Fin m)) (FreeGroup (Fin n))`, the relation of §5.1
(`FreeGroup.quasiIsometric_of_two_le`).

*Proof sketch.* For `k ≥ 1` the kernel of the homomorphism `FreeGroup (Fin 2) →* Multiplicative
(ZMod k)` sending both generators to the generator has index `k`; it is free by Mathlib's
Nielsen–Schreier theorem and of rank `k + 1` by Schreier's index formula, so it is isomorphic to
`FreeGroup (Fin (k + 1))`. Apply §5.2. (clayMargalit17, Office Hour 7, §7.4.)

*Needs:* §§5.1–5.2; Mathlib the Nielsen–Schreier theorem
(`Mathlib/GroupTheory/FreeGroup/NielsenSchreier.lean`), `IsFreeGroup`, `FreeGroup.freeGroupCongr`;
Tau Ceti `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`.

**Checks.**

- The statement excludes rank `1`: `FreeGroup (Fin 1)` is `ℤ`. That `ℤ` is not quasi-isometric to
  `FreeGroup (Fin 2)` is proved in EndsOfGroups and again in GrowthOfGroups.
- For `m = 3`: the kernel of `FreeGroup (Fin 2) → ZMod 2` has index `2` and rank `3`.

### Dependencies

Layers 1–4; Mathlib Schreier's lemma and the Nielsen–Schreier theorem; Tau Ceti
`Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`.

## Downstream consumers

- **DehnFunctions**: finite-index subgroups (§5.2), in a Check of its invariance theorem.
- **HyperbolicGroups**: the lemma (§4.3) for groups acting on hyperbolic spaces, finite-index
  subgroups and finite kernels (§5.2), and `ℤⁿ` in Euclidean space (§5.3); the logarithmic
  spiral of §2.3 in a Check.
- **EndsOfGroups** and **GrowthOfGroups**: finite-index subgroups and finite kernels (§5.2).
- **AsymptoticDimension**: quasi-isometric embeddings, quasi-inverses and quasi-isometric spaces
  (§§1.3–1.5), `r`-chains (§2.1), the word metric, the Cayley graph and its distance, change of
  generators and homomorphisms (§§3.1–3.4), quasi-isometry of groups, finite-index subgroups and
  finite kernels, and `ℤⁿ` in Euclidean space (§§5.1–5.3).

RightAngledArtinGroups, LamplighterGroups and ThompsonGroupF take word lengths and geodesic words
from Mathlib's `Group.Generators` and cite no section of this roadmap.

## Scope and ownership

- **Owned here.** Coarse Lipschitz and anti-Lipschitz maps, finite distance of maps,
  quasi-isometric embeddings, quasi-isometries, quasi-inverses, the relation of being
  quasi-isometric and the quasi-isometry group (Layer 1); chains, coarsely connected and coarsely
  geodesic spaces, quasi-geodesics (Layer 2); the word metric as a metric space, the Cayley graph
  of a generating family with its words, walks and distance, change of generators (Layer 3);
  metrically proper and cobounded actions and the Milnor–Schwarz lemma (Layer 4); quasi-isometry
  of groups, finite-index subgroups, finite kernels, `ℤⁿ` and free groups (Layer 5).
- **Supplied by Mathlib at the pin.** Generating families, word products, word length and the
  word norm; Cayley graphs of connection sets; walks and graph distance; Lipschitz and
  anti-Lipschitz maps; isometric and properly discontinuous actions; Schreier's lemma;
  the Nielsen–Schreier theorem.
- **Supplied by Tau Ceti.** Length spaces, geodesic segments and geodesic spaces; Schreier's index
  formula; Macbeath's generation theorem.
- **Left to GraphSymmetryAndCayleyGraphs.** Connectivity of `mulCayley S`, the automorphisms given
  by left multiplication, Sabidussi's theorem, spectra of Cayley graphs.
- **Left to FreeGroupsAndLimitGroups.** Actions on trees, Bass–Serre theory and the Cayley tree of
  a free group.
- **Left to HyperbolicGroups.** The geometric realization of a graph as a geodesic space
  (HyperbolicGroups §2.1). The Milnor–Schwarz lemma is stated for coarsely geodesic spaces so that
  the word metric itself qualifies, and nothing here uses the realization; in particular the
  quasi-isometry between the realizations of two Cayley graphs (clayMargalit17, Theorem 7.3)
  follows from §3.3 and HyperbolicGroups §2.1.
- **Left to the roadmaps named under *Downstream consumers*.** Every quasi-isometry invariant
  other than boundedness and coarse geodesicity: Dehn functions and finite presentability,
  hyperbolicity and the stability of quasi-geodesics, ends, growth, asymptotic dimension. That a
  group quasi-isometric to `ℤ` has a subgroup of finite index isomorphic to `ℤ` (clayMargalit17,
  Theorem 7.6) is in EndsOfGroups.
- **Not in scope.** Abstract coarse structures in the sense of Roe, coarse embeddings and coarse
  equivalences with arbitrary control functions (AsymptoticDimension §2.1 states its invariance
  for such maps without naming them); universal covers of compact Riemannian manifolds as spaces
  on which the fundamental group acts geometrically; quasi-isometric rigidity, in particular that
  a group quasi-isometric to `ℤⁿ` is virtually `ℤⁿ` (clayMargalit17, Theorem 7.1), which rests on
  Gromov's polynomial growth theorem; quasi-isometry of regular trees of different valences;
  Gromov–Hausdorff limits and asymptotic cones.

## Exact supplier contracts

### From Mathlib

- `Group.Generators`, `Group.Generators.val`, `Group.Generators.lift`, `Group.Generators.ofSet`,
  `Group.Generators.map`, `Group.Generators.reindex`, `Group.fg_iff_nonempty_finite_generators`
  (`Mathlib/GroupTheory/Generators.lean`).
- `Group.Generators.wordProd`, `Group.Generators.wordProd_append`
  (`Mathlib/Geometry/Group/WordProd.lean`).
- `Group.Generators.wordLength`, `Group.Generators.IsGeodesic`,
  `Group.Generators.exists_isGeodesic`, `Group.Generators.wordLength_le_iff`,
  `Group.Generators.wordLength_mul_le`, `Group.Generators.groupNorm`,
  `Group.Generators.normedGroup` (`Mathlib/Geometry/Group/WordMetric.lean`).
- `SimpleGraph.mulCayley`, `SimpleGraph.mulCayley_adj`
  (`Mathlib/Combinatorics/SimpleGraph/Cayley.lean`); `SimpleGraph.Walk`
  (`Mathlib/Combinatorics/SimpleGraph/Walk/Basic.lean`); `SimpleGraph.Connected`
  (`Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`); `SimpleGraph.dist`
  (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`).
- `LipschitzWith`, `AntilipschitzWith`, `Isometry`, `IsometryEquiv`
  (`Mathlib/Topology/MetricSpace/Lipschitz.lean`, `Antilipschitz.lean`, `Isometry.lean`);
  `Metric.cthickening` (`Mathlib/Topology/MetricSpace/Thickening.lean`); `ProperSpace`.
- `IsIsometricSMul` (`Mathlib/Topology/MetricSpace/IsometricSMul.lean`);
  `ProperlyDiscontinuousSMul` (`Mathlib/Topology/Algebra/ConstMulAction.lean`);
  `MulAction.orbitRel.Quotient` (`Mathlib/GroupTheory/GroupAction/Defs.lean`).
- Schreier's lemma, that a subgroup of finite index in a finitely generated group is finitely
  generated (`Mathlib/GroupTheory/Schreier.lean`); `Subgroup.FiniteIndex`
  (`Mathlib/GroupTheory/Index.lean`); the Nielsen–Schreier theorem, that a subgroup of a free
  group is free (`Mathlib/GroupTheory/FreeGroup/NielsenSchreier.lean`); `FreeGroup.norm`
  (`Mathlib/GroupTheory/FreeGroup/Reduce.lean`); `DihedralGroup`
  (`Mathlib/GroupTheory/SpecificGroups/Dihedral.lean`).
- `EuclideanSpace` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`).

### From Tau Ceti

- `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.IsGeodesicSpace.of_normedAddTorsor`, and that a geodesic space is a length space
  (`TauCeti/Topology/MetricSpace/Length.lean`).
- `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one` (`TauCeti/GroupTheory/FreeGroup/Schreier.lean`).
- `TauCeti.closure_macbeathGenerators_eq_top`
  (`TauCeti/Topology/Algebra/GroupAction/Macbeath/Basic.lean`); cited for comparison in §4.2.
- `TauCeti.connected_mulCayley_iff`, `TauCeti.neighborSet_mulCayley`,
  `TauCeti.fintypeNeighborSetMulCayley` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`):
  connectedness of the Cayley graph, its neighbour sets and its local finiteness for a finite
  set; consumed in §3.2.

### From other roadmaps

- **GraphSymmetryAndCayleyGraphs**, §3.1: the connectivity criterion, which Tau Ceti has as
  `TauCeti.connected_mulCayley_iff`; consumed in §3.2.

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 2 (M. Clay, D. Margalit, *…and
  Spaces*): Cayley graphs, Theorem 2.2. Office Hour 7 (D. Margalit, A. Thomas,
  *Quasi-isometries*): Theorems 7.2, 7.3 and 7.5, Corollary 7.4, Exercises 9 and 11–15.
- **bridsonHaefliger99.** M. Bridson and A. Haefliger, *Metric Spaces of Non-Positive Curvature*,
  Springer (1999), Chapter I.8: Definition 8.14 (quasi-isometries), Exercise 8.16, Proposition
  8.19 (the Švarc–Milnor lemma).
- **loeh17.** C. Löh, *Geometric Group Theory: An Introduction*, Springer (2017), Chapter 5:
  Definition 5.1.6, Proposition 5.1.10, Proposition 5.2.5, Proposition 5.4.1, Corollaries 5.4.2
  and 5.4.7.
- **cornulierHarpe16.** Y. Cornulier and P. de la Harpe, *Metric Geometry of Locally Compact
  Groups*, EMS (2016). Cited in the numbering of arXiv:1403.3796v4: Definitions 3.A.3, 3.A.8,
  3.B.1 and 3.B.5 (coarsely connected and large-scale geodesic spaces), 4.B.2 and 4.C.1, Remark
  3.B.2, Propositions 3.B.7, 3.B.9, 4.B.10 and 4.C.11, Corollary 4.B.11, Theorem 4.C.5.
- **milnor68.** J. Milnor, *A note on curvature and fundamental group*, J. Differential Geom. 2
  (1968), 1–7.
- **svarc55.** A. S. Švarc, *A volume invariant of coverings*, Dokl. Akad. Nauk SSSR 105 (1955),
  32–34.
- **Existing formalizations.** D. Kaysin, `lean-coarse-geometry`
  (<https://github.com/dkaysin/lean-coarse-geometry>), with a blueprint: quasi-isometries,
  coarsely geodesic spaces, word metrics and the Švarc–Milnor lemma in the form of §4.3; it
  incorporates S. Ghobash, `GeometricGroupTheoryLean`
  (<https://github.com/koly777/GeometricGroupTheoryLean>). Two Mathlib pull requests: one adds
  the file `Mathlib/Geometry/Group/CayleySimpleGraph.lean`, with the Cayley graph of a
  generating family and its distance; the other proves connectedness of Cayley graphs.
