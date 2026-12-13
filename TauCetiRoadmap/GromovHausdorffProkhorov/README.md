# Roadmap: Gromov–Hausdorff–Prokhorov spaces

**Summary.** A compact metric probability space is a nonempty compact metric space with a Borel
probability measure. This roadmap builds the Gromov–Hausdorff–Prokhorov distance between such
spaces and the Polish space of their classes, without and with a distinguished point, the root.
Two spaces are compared after isometric embeddings into a common metric space, by the Hausdorff
distance between the two whole carriers plus the Lévy–Prokhorov distance between the two
measures; for rooted spaces the distance between the two roots is added. The measure need not
have full support: points outside its support belong to the space, and two spaces are identified
only by a measure-preserving isometry of one whole carrier onto the other.

Headline theorems:

- **A metric.** The distance is finite and symmetric, satisfies the triangle inequality, and
  vanishes exactly when an isometry of one whole carrier onto the other pushes one measure to
  the other. In the rooted case the isometry also maps root to root.
- **A Polish space.** The classes form a complete separable metric space. A set of classes is
  relatively compact as soon as the carriers have uniformly bounded diameters and, for every
  `ε > 0`, can be covered by a uniformly bounded number of balls of radius `ε`; the measures
  impose no condition. The same holds for rooted classes.
- **Estimates.** A correspondence between the carriers of distortion at most `2η`, together with a
  coupling of the two measures that gives mass at most `ε` to the pairs outside it, bounds the
  distance by `η + max(η, ε)`. Two measurable parametrizations of the spaces by one probability
  space, pushing its measure to the given measures, with dense images and distances that differ
  by at most `2η`, give distance at most `2η`, and at most `3η` between the rooted spaces when
  one parameter is sent to both roots.
- **Comparisons.** Convergence of classes implies Gromov–Hausdorff convergence of the carriers
  and Gromov–Prokhorov convergence of the measures. For a sequence and limit whose measures all
  have full support, convergence of unrooted classes is exactly the measured Gromov–Hausdorff
  convergence of OptimalTransport §15.6. If the full-support assumption is dropped, each
  convergence can fail to imply the other.
- **Random spaces.** Laws of random classes are laws on a Polish space; a family of them is
  tight exactly when the laws of the underlying compact metric spaces are, both for rooted and
  unrooted classes. The law of the matrix of distances between `k` independent points sampled from
  the measure is a continuous function of the unrooted class.

**Why the whole carrier.** OptimalTransport §15.6 already builds the Gromov–Prokhorov distance
and a measured Gromov–Hausdorff convergence, and both see a space only through the support of its
measure. For a finite rooted tree with the uniform measure on its leaves, the leaf-to-leaf
distances determine the metric subtree spanned by the leaves up to isometry. The support class
forgets the length of any stem from the root to that subtree. In the worked example of Layer 6,
the leaf-spanned subtrees shrink to a point while the stem persists as a segment of length `1`
with its mass at the tip. Its distances from a point are `1` in unrooted GHP, `3/2` in rooted GHP
and `0` in Gromov–Prokhorov distance. The support class therefore also loses its height, which
is continuous in rooted GHP. The mass measure of a Lévy tree almost surely charges only its leaves
and has the whole tree as support (DLG, Theorem 4.6 (i), p. 29, and the sentence after (29), p. 26).
For measures of full support, convergence of the whole-carrier classes is exactly the measured Gromov–Hausdorff
convergence of §15.6 on the support quotient (6.3), while Gromov–Prokhorov convergence remains
weaker (6.2).

The roadmap builds on Mathlib's Gromov–Hausdorff space and Lévy–Prokhorov distance, whose
vocabulary it uses; on Tau Ceti's metric couplings and Gromov–Prokhorov distance
(OptimalTransport §15.6), whose common-ambient construction on the disjoint union it uses for
every comparison; and on TopologicalDataAnalysis 5.4, whose correspondences and distortion it
uses for the estimates. It feeds roadmaps on random real trees and their scaling limits, which
need a Polish state space of rooted measured compact spaces and the estimates of Layers 3 and 5.

Layer 1 fixes the objects and the common ambient spaces with their gluing; Layer 2 builds the
distance and the class space; Layer 3 proves the estimates; Layer 4 the Polish structure and the
compactness criterion; Layer 5 the rooted versions; Layer 6 the comparisons with the
Gromov–Hausdorff, Gromov–Prokhorov and measured Gromov–Hausdorff notions; Layer 7 measurability,
laws, tightness and sampled distance matrices.

## How to read the build

Each numbered target ends with a *Needs:* line naming the targets and suppliers that its statement
and its route use; every claim carries a locator in parentheses or says that it is proved here,
with a route. `ADH` is Abraham–Delmas–Hoscheit, `M` is Miermont, `EPW` is Evans–Pitman–Winter,
`GPW` is Greven–Pfaffelhuber–Winter, `HW` is He–Winkel and `DLG` is Duquesne–Le Gall, all listed
under References; page numbers are those printed in the versions named there. `Suggested.lean`
states the headline theorems of each layer and the definitions they need.

## Conventions

- **Spaces.** A space is a type `X` with `[MetricSpace X]`, `[CompactSpace X]`, `[Nonempty X]`,
  `[MeasurableSpace X]`, `[BorelSpace X]` and a probability measure `μ` (`Measure X` with
  `[IsProbabilityMeasure μ]`, or `ProbabilityMeasure X`). No full-support assumption is made: the
  **carrier** is all of `X`, and the support `μ.support` may be a proper closed subset. A **rooted**
  space has a root `x₀ : X`, which need not lie in the support.
- **Identification.** `AreMeasuredIsometric μ ν`: some `e : X ≃ᵢ Y`, an isometry of `X` onto `Y`,
  satisfies `MeasurePreserving e μ ν`; rooted spaces also need `e x₀ = y₀` (M, §1.3, p. 5: "a
  bijective isometry φ : X → X′ such that φ∗µ = µ′"; ADH, Definition 2.2, p. 3, writes "isometric
  one-to-one map" and adds the root, and the proof of its Lemma 4.3, pp. 8–9, produces a map onto
  the second space). This is neither Tau Ceti's `MeasurePreservingIsometry`, which need not be onto, nor the
  isometry of supports of the Gromov–Prokhorov theory (GPW, Definition 2.1, p. 4).
- **Common ambient spaces are metric couplings.** Two isometric embeddings into a common space are
  replaced by their cross distances: Tau Ceti's `TauCeti.IsMetricCoupling f`, `f : X → Y → ℝ≥0∞`,
  which extends the two distances to an extended pseudometric on `X ⊕ Y`
  (`IsMetricCoupling.pseudoEMetricSpace`), with the sum σ-algebra. This is the construction of
  `TauCeti.gromovProkhorovEDist` (OptimalTransport §15.6), reused, not rebuilt; arbitrary ambient
  spaces enter only through 1.2 and 2.1. Mathlib's `GromovHausdorff.candidates` (bounded real
  pseudometrics on `X ⊕ Y` extending both distances) and `GromovHausdorff.OptimalGHCoupling` (a
  candidate minimizing the Hausdorff term alone, `hausdorffDist_optimal`) carry no σ-algebra or
  measure, and `Metric.GlueSpace` and `Metric.InductiveLimit` glue metric spaces into new types;
  metric couplings carry the measures on the sum σ-algebra, glue by cross distances
  (`IsMetricCoupling.comp` in 1.3, the star gluing of 3.6), and are the couplings of
  `gromovProkhorovEDist`, so that 6.2 compares the two distances coupling by coupling. Where only
  the carriers are compared (4.1), `OptimalGHCoupling` is consumed.
- **The cost** `ghpCost hf μ ν` is the Hausdorff edistance (`Metric.hausdorffEDist`) between the
  whole carriers `range inl` and `range inr` in the glued space plus the Lévy–Prokhorov edistance
  (`MeasureTheory.levyProkhorovEDist`) between `μ.map inl` and `ν.map inr`: a **sum** (ADH, (6),
  p. 4; HW, §2.2, p. 8). Miermont takes the maximum (M, §6.2, p. 39), within a factor `2`; every
  bound below is for the sum. The rooted cost adds the cross distance `f x₀ y₀` of the roots.
- **Lévy–Prokhorov** is Mathlib's: all measurable sets, open thickenings. The sources use closed
  sets (ADH, p. 3; M, p. 38); for finite Borel measures on a metric space the two agree, by inner
  approximation of Borel sets by closed sets.
- **Values.** Distances are infima in `ℝ≥0∞` (`ghpEDist`, `rootedGHPEDist`); the real versions
  (`ghpDist`, `rootedGHPDist`) are their `toReal`, real-valued like Mathlib's `ghDist`, and finite
  for compact spaces (2.1). `hausdorffDist` and `levyProkhorovDist` turn an infinite edistance into
  `0`; no statement uses them at infinite edistance.
- **Class spaces.** As for Mathlib's `GromovHausdorff.GHSpace`, a class is represented by a nonempty
  compact `K ⊆ ℓ^∞(ℕ, ℝ)` with its Borel σ-algebra and a probability measure (`GHPSpace`), and a
  root (`RootedGHPSpace`); every space, in every universe, has a class through the Kuratowski
  embedding (`toGHPSpace`, `toRootedGHPSpace`, which take `[BorelSpace X]` so that the measure is
  pushed along a measurable map). Distances, forgetful maps, scaling and sampled laws of classes
  are computed on the representative chosen by `Quotient.out`. Each has a computation rule on any
  presentation `toGHPSpace X μ` or `toRootedGHPSpace X x₀ μ`: `dist_toGHPSpace`,
  `GHPSpace.toGHSpace_toGHPSpace`, `GHPSpace.scale_toGHPSpace`,
  `GHPSpace.sampledDistanceLaw_toGHPSpace`, `dist_toRootedGHPSpace`,
  `RootedGHPSpace.forgetRoot_toRootedGHPSpace` and `RootedGHPSpace.scale_toRootedGHPSpace`.
- **Correspondences** are TopologicalDataAnalysis 5.4's `IsCorrespondence` and `distortion`.
  The distortion is the plain supremum as in EPW, (2.4), p. 9, and M, §6.1, p. 38, taken here
  in `ℝ≥0∞`. Some sources halve it (see TopologicalDataAnalysis 5.4).
- "Proved here" means that the route given is the whole proof; it claims no novelty.
- **Terminology.** The branching process of Bienaymé, Galton and Watson is called the
  Bienaymé–Galton–Watson (BGW) process; PopulationDynamics' `IsGaltonWatson` is the BGW process.
  This roadmap has no BGW content. The title of HW is quoted verbatim, and `BGW/…` are module paths
  of the library cited under prior work.

## Layer 1: compact metric probability spaces, common ambient spaces and gluing

### 1.1 Measured isometries of the whole carrier

Define `AreMeasuredIsometric μ ν` as in the Conventions. Prove that it is reflexive, symmetric
and transitive (`AreMeasuredIsometric.refl`, `.symm`, `.trans`; the inverse of a
measure-preserving isometric bijection between Borel spaces is measure-preserving,
`measurePreserving_isometryEquiv_symm`), that it carries `IsProbabilityMeasure`, the support
(`e '' μ.support = ν.support`) and the diameter, and that for compact spaces it implies Mathlib's
`toGHSpace X = toGHSpace Y` (by `toGHSpace_eq_toGHSpace_iff_isometryEquiv`). (Proved here.)

**Checks.**

- `([0, 1], δ₀)` and `([0, 1], δ₁)` are measured-isometric, by `x ↦ 1 − x`.
- `([0, 1], δ₀)` and `([0, 1], δ_{1/2})` are not: the only isometries of `[0, 1]` onto itself are
  the identity and `x ↦ 1 − x`, and neither sends `0` to `1/2`.
- `([0, 1], δ₀)` and `({0}, δ₀)` have isometric supports. The inclusion of `{0}` pushes `δ₀` to
  `δ₀` and is a `TauCeti.MeasurePreservingIsometry` from
  `TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/Basic.lean`. Whole-carrier measured
  isometry requires a bijection, so these two spaces are in distinct classes.

*Needs:* Mathlib `IsometryEquiv`, `MeasureTheory.MeasurePreserving`, `MeasureTheory.Measure.support`,
`GromovHausdorff.toGHSpace_eq_toGHSpace_iff_isometryEquiv`.

### 1.2 Common ambient spaces from metric couplings

Use Tau Ceti's metric couplings as the common ambient spaces (Conventions), and define
`ghpCost hf μ ν` for a metric coupling `hf : IsMetricCoupling f` as there. Prove:

- every pair of isometric embeddings `T : X → Z`, `S : Y → Z` into an extended pseudometric space
  whose open sets are measurable induces the metric coupling `IsMetricCoupling.of_isometry hT hS`,
  whose cost is at most `hausdorffEDist (range T) (range S) + levyProkhorovEDist (μ.map T) (ν.map S)`
  for a.e.-measurable `T`, `S` (`ghpCost_of_isometry_le`): the Hausdorff terms are equal, since
  both are computed from the cross distances, and the Lévy–Prokhorov term is bounded as in Tau
  Ceti's `gromovProkhorovEDist_le_levyProkhorovEDist_map`, through
  `measure_le_of_levyProkhorovEDist_map_lt`;
- conversely, a finite metric coupling of two compact metric spaces is realized in a compact metric
  space `W` in the universe `max u v` of the carriers, with its Borel σ-algebra: there are
  isometries `T : X → W`, `S : Y → W` with `edist (T x) (S y) = f x y` and with cost in `W` at most
  `ghpCost hf μ ν` (`exists_compact_realization`). Route: `W` is the metric quotient of `X ⊕ Y` with
  the glued pseudometric (identify points at distance `0`); it is the union of two compact images,
  hence compact; open sets of `W` pull back to sets of the sum σ-algebra, because their traces on
  `X` and `Y` are open, so the Lévy–Prokhorov condition in `W` follows from the one in `X ⊕ Y`;
- the Hausdorff term is `max (⨆ x, ⨅ y, f x y) (⨆ y, ⨅ x, f x y)`.

(ADH, Lemma 4.1, (9), pp. 6–7: the infimum over common Polish spaces equals the infimum over metrics
on `X ⊔ Y` extending the two metrics; GPW, Remark 5.2 (ii), p. 14, for the Gromov–Prokhorov
distance. The version with extended cross distances and the compact realization are proved here.)

**Checks.**

- For `X = Y` and `f = edist` (Tau Ceti's `isMetricCoupling_edist`), the cost is
  `levyProkhorovEDist μ ν`: the Hausdorff term is `0`.
- For the coupling `⊤` (`isMetricCoupling_top`) between nonempty spaces the Hausdorff term is `∞`,
  and `exists_compact_realization` correctly assumes finite cross distances: two compact pieces
  at infinite distance do not form a metric space.
- The constant `c = max(diam X, diam Y)/2` is a metric coupling (each defining inequality reduces
  to `d ≤ 2c` or to `c ≤ d + c`), with Hausdorff term `c`.

*Needs:* 1.1; Tau Ceti `TauCeti.IsMetricCoupling`, `TauCeti.IsMetricCoupling.pseudoEMetricSpace`,
`TauCeti.IsMetricCoupling.of_isometry`, `TauCeti.isMetricCoupling_edist`, `TauCeti.isMetricCoupling_top`,
`TauCeti.measure_le_of_levyProkhorovEDist_map_lt`, `MeasurableEmbedding.inl`, `MeasurableEmbedding.inr`;
Mathlib `Metric.hausdorffEDist`, `MeasureTheory.levyProkhorovEDist`.

### 1.3 Gluing along a middle space

Tau Ceti's `IsMetricCoupling.comp` glues a metric coupling `f` of `X` with `Y` and `g` of `Y` with
`Z` into the metric coupling `x, z ↦ ⨅ y, f x y + g y z` of `X` with `Z`. Prove that, when the
open sets of `Y` are measurable, the costs add:
`ghpCost (hf.comp hg) μ ρ ≤ ghpCost hf μ ν + ghpCost hg ν ρ`
(`ghpCost_comp_le`). For the Hausdorff term: a point `x` is within `a` of some `y`,
which is within `b` of some `z`. For the Lévy–Prokhorov term: the cross thickening of a measurable
set of `X` is open in `Y` (Tau Ceti's `IsMetricCoupling.isOpen_setOf_exists_lt`), hence measurable,
so the two Lévy–Prokhorov conditions compose as in Tau Ceti's `gromovProkhorovEDist_triangle`.
For rooted spaces, the cross distance of the roots is at most the sum of the two root cross
distances, by definition of the infimum. (ADH, Lemma 4.2, (12), p. 7, with closed sets; M, p. 41,
in the language of correspondences.)

**Checks.**

- With `Z = Y`, `g = edist` and `ρ = ν`, the glued coupling is `f` itself (`⨅ y, f x y + d(y, z)`
  equals `f x z`, by `y = z` and the field `le_add_edist_right`), and the bound reads
  `ghpCost hf μ ν ≤ ghpCost hf μ ν + 0`.
- Gluing a one-point space `X` to `Y = [0, 1]` at `0` and `Y` to a one-point space `Z` at `1`
  (Tau Ceti's `isMetricCoupling_edist_add_edist`) gives cross distance `1` between `X` and `Z`.

*Needs:* 1.2; Tau Ceti `TauCeti.IsMetricCoupling.comp`, `TauCeti.IsMetricCoupling.isOpen_setOf_exists_lt`,
`TauCeti.isMetricCoupling_edist_add_edist`.

### 1.4 Correspondences and metric couplings

Relate the metric couplings to the correspondences of TopologicalDataAnalysis 5.4:

- if `C` is a correspondence with `distortion C ≤ 2η`, then
  `f x y = ⨅ (x', y') ∈ C, d(x, x') + η + d(y', y)` is a metric coupling with `f ≤ η` on `C`, and its
  Hausdorff term is at most `η` (`isMetricCoupling_of_isCorrespondence`): the two mixed triangle
  inequalities use `|d(x', x'') − d(y', y'')| ≤ 2η` for pairs of `C`;
- conversely, if the Hausdorff term of a metric coupling `f` is less than `r`, the pairs with
  `f x y < r` form a correspondence of distortion at most `2r`
  (`isCorrespondence_of_hausdorffEDist_lt`), by the triangle inequality in the glued space.

(EPW, (2.12) and (2.13), p. 12, in the rooted form for real trees; M, proof of Proposition 6,
pp. 39–40.) TopologicalDataAnalysis 5.4 builds the same two objects for its formula
`ghDist_eq_iInf_distortion`, phrased with a metric on `X ⊔ Y`. 1.4 phrases them with Tau Ceti's
metric couplings, which carry the measures; 3.5 then uses TopologicalDataAnalysis 5.4's formula,
without restating it. The prototypes of TopologicalDataAnalysis 5.4 take carriers in `Type`, and so do the
correspondence statements of 1.4, 3.1 and 5.4. The items that apply them to carriers in an arbitrary
universe (3.2, 3.5 and the dense-range bound of 5.4) first transport the spaces to their Kuratowski
copies of 2.4, whose carriers are in `Type`, by `areMeasuredIsometric_map_kuratowskiMap`, and transport
the scalar bound back by the invariance of 2.1 and 5.1 (`ghpEDist_congr`, `rootedGHPEDist_congr`).

**Checks.**

- The diagonal of `X × X` with `η = 0` gives `f = edist`, Tau Ceti's `isMetricCoupling_edist`.
- `X = {a, b}` with `d(a, b) = 2`, `Y` a point `c`, `C = X × Y`: `distortion C = 2`. With `η = 1`
  the formula gives `f = 1`, a metric coupling; with `η = 0` it gives `f = 0`, and
  `d(a, b) ≤ f a c + f b c` fails, so the hypothesis `distortion C ≤ 2η` cannot be dropped.

*Needs:* 1.2; TopologicalDataAnalysis 5.4 (`IsCorrespondence`, `distortion`); Tau Ceti
`TauCeti.IsMetricCoupling.pseudoEMetricSpace`.

### Dependencies

1.1 uses Mathlib only. 1.2 uses 1.1, Tau Ceti's metric couplings and Mathlib's Hausdorff and
Lévy–Prokhorov distances. 1.3 uses 1.2 and Tau Ceti's gluing. 1.4 uses 1.2,
TopologicalDataAnalysis 5.4 and Tau Ceti's `IsMetricCoupling.pseudoEMetricSpace`.

## Layer 2: the unrooted distance and the class space

### 2.1 The distance

Define `ghpEDist μ ν = ⨅ (f) (hf : IsMetricCoupling f), ghpCost hf μ ν` in `ℝ≥0∞` and
`ghpDist μ ν = (ghpEDist μ ν).toReal`, for measures on extended pseudometric spaces with
σ-algebras (the definitions need nothing more; the theorems state their hypotheses). Prove:

- symmetry (`ghpEDist_comm`), by `IsMetricCoupling.swap`;
- every pair of a.e.-measurable isometric embeddings into a common space with measurable open sets
  gives an upper bound (`ghpEDist_le_of_isometry`), by 1.2; for Borel probability measures on
  compact spaces, compact common spaces in the universe of the carriers approach the infimum
  (`exists_isometry_of_ghpEDist_lt`), by 1.2. Hence the distance is the infimum of ADH, (6),
  p. 4, over all common metric spaces, in any universe;
- on one carrier, `ghpEDist μ ν ≤ levyProkhorovEDist μ ν` (`ghpEDist_le_levyProkhorovEDist`), with
  the coupling `edist`;
- for compact spaces and probability measures,
  `ghpEDist μ ν ≤ max(diam X, diam Y)` (`ghpEDist_le_max_diam`): with the constant coupling
  `c = max(diam X, diam Y)/2` of 1.2 the Hausdorff term is `c`, and every point of one space is at
  cross distance `c` from every point of the other, so the Lévy–Prokhorov term is at most `c`; in
  particular the distance is finite;
- invariance: for Borel spaces, `AreMeasuredIsometric μ μ'` and `AreMeasuredIsometric ν ν'` imply
  `ghpEDist μ ν = ghpEDist μ' ν'`, the primed spaces being in any universe (`ghpEDist_congr`), by
  composing couplings with the isometries: for `e : X ≃ᵢ X'`, `f' x' y = f (e.symm x') y` is a metric
  coupling, and `Sum.map e id` is an isometric bijection of the glued spaces that is measurable in both
  directions (`e` and `e.symm` are continuous), so it preserves both terms of the cost.

(Proved here; ADH, Lemma 4.1, pp. 6–7.)

**Checks.**

- Two one-point spaces are at distance `0` (the coupling `0`).
- `X` a point `p`, `Y = {a, b}` with `d(a, b) = 4` and the uniform measure: a metric coupling with
  finite cross distances is given by `s = f p a` and `t = f p b` with both `|s − t| ≤ 4` and
  `4 ≤ s + t` (`(s, t) = (0, 5)` meets only the second and is not a coupling); its Hausdorff term is
  `max(s, t) ≥ 2`; its Lévy–Prokhorov term is at least `1` when `min(s, t) ≥ 1` (test the set
  `{p}`), and when `min(s, t) < 1` the Hausdorff term exceeds `3`. So the distance is `3`, attained
  at `s = t = 2`. An infimum of the real costs would be at most `1`: the coupling `⊤` has real
  Hausdorff term `0` (an infinite edistance) and Lévy–Prokhorov term `1`. This is why the infimum
  is taken in `ℝ≥0∞`.
- In the same example Miermont's distance, with the maximum, is `2`: `2 ≤ 3 ≤ 2 · 2`.
- `ghpEDist_le_max_diam` gives `4` in that example, and is attained for a point and `([0, 1], δ₀)`,
  at distance `1` (Layer 6, worked example, after the reflection `x ↦ 1 − x`).

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.IsMetricCoupling.swap`, `TauCeti.isMetricCoupling_edist`; Mathlib
`MeasureTheory.levyProkhorovEDist_le_max_measure_univ`, `Metric.diam`.

### 2.2 The triangle inequality

Prove `ghpEDist μ ρ ≤ ghpEDist μ ν + ghpEDist ν ρ` when the open sets of the middle space are
measurable (`ghpEDist_triangle`): take couplings of cost close to the two distances and glue them
by 1.3. (ADH, Lemma 4.2, pp. 7–8; M, §6.2, p. 41.) Unlike Sturm's transportation distance, no
gluing of measure couplings is needed, so no standard Borel hypothesis appears, as for Tau Ceti's
`gromovProkhorovEDist_triangle`.

**Checks.**

- Three one-point spaces: `0 ≤ 0 + 0`.
- `([0, 1], δ₀)`, `([0, 1], δ_{1/2})`, `([0, 1], δ₁)`: the outer distance is `0` (1.1, reflection),
  and the two others are at most `1/2` each by 2.1.

*Needs:* 1.3, 2.1.

### 2.3 Separation

For compact metric spaces with Borel probability measures prove
`ghpEDist μ ν = 0 ↔ AreMeasuredIsometric μ ν` (`ghpEDist_eq_zero_iff`). (ADH, Lemma 4.3, pp. 8–9;
M, §6.2, pp. 40–41.) Route (ADH, which needs no coupling of the measures): choose `ε_n > 0`
tending to `0` and metric couplings `f_n` of cost strictly less than `ε_n` (ADH, (13), p. 8); the
strict inequality matters, since the cost itself may be `0`. For `k ≥ 1` fix a finite `1/k`-net
`x_{i,k}` of `X` and the Borel partition of `X` into the sets `V_{i,k}` of points whose first net
point within `1/k`, in a fixed order, is `x_{i,k}`; each `V_{i,k}` lies within `1/k` of `x_{i,k}`,
which is all the route uses (ADH ask for cells of diameter less than `1/k`, which an arbitrary
`1/k`-net need not allow). Since the Hausdorff term of `f_n` is less than `ε_n`, choose `y^n_{i,k}`
with `f_n(x_{i,k}, y^n_{i,k}) < ε_n`. By compactness of `Y` and a diagonal extraction,
`y^n_{i,k} → y_{i,k}`; the map `x_{i,k} ↦ y_{i,k}` preserves distances, since the cross distances
tend to `0`, so it extends by density to an isometric embedding `e : X → Y`, whose image is a
`1/k`-net of `Y` for every `k` (by the Hausdorff term), hence is `Y`. The measures
`μ_k = Σ_i μ(V_{i,k}) δ_{x_{i,k}}` are within Lévy–Prokhorov distance `1/k` of `μ`, and `e_* μ_k`,
the limit in `n` of `Σ_i μ(V_{i,k}) δ_{y^n_{i,k}}`, is within `1/k` of `ν` by the Lévy–Prokhorov
term; so `e_* μ = ν`. The converse is the invariance of 2.1.

**Checks.**

- `([0, 1], δ₀)` and `([0, 1], δ_{1/2})` are at positive distance (1.1), at most `1/2` (2.1).
- `([0, 1], δ₀)` and `({0}, δ₀)` have GHP distance `1` (Layer 6, worked example). They represent the
  same support class, so the GHP distance does not descend to the support quotient.
- Compactness is needed: `ℚ ∩ [0, 1]` and `[0, 1]`, both with `δ₀`, sit in `ℝ` at Hausdorff
  distance `0` with equal images of the measures, so their distance is `0`, but no bijection maps
  the countable set onto `[0, 1]`.

*Needs:* 1.1, 2.1; Mathlib `IsCompact.tendsto_subseq`, `Isometry` (extension from a dense set),
`MeasureTheory.levyProkhorovEDist`, `MeasureTheory.LevyProkhorov.probabilityMeasureHomeomorph`.

### 2.4 The class space

Define the representatives `GHPRep`, pairs of a nonempty compact `K ⊆ ℓ^∞(ℕ, ℝ)` and a
`ProbabilityMeasure K` (Borel σ-algebra on `K`), the setoid `GHPRep.setoid` given by
`AreMeasuredIsometric`, and `GHPSpace` its quotient. Define `toGHPSpace X μ`, the class of the
image of `μ` under the Kuratowski embedding `NonemptyCompacts.kuratowskiEmbedding X`. Define the
distance of two classes as `ghpDist` of their chosen representatives and prove:

- the Kuratowski map `kuratowskiMap X : X → NonemptyCompacts.kuratowskiEmbedding X` is an isometry
  `e` of `X` onto its copy, whose carrier is in `Type`, with `⇑e = kuratowskiMap X` and
  `MeasurePreserving e μ (μ.map (kuratowskiMap X))` (`exists_isometryEquiv_kuratowskiMap`): it is an
  isometry onto its range (`Isometry.isometryEquivOnRange`) and is continuous, hence measurable for
  the Borel σ-algebras. Hence `AreMeasuredIsometric μ (μ.map (kuratowskiMap X))`
  (`areMeasuredIsometric_map_kuratowskiMap`); since `e` is the Kuratowski map itself, it also sends a
  root `x₀` to `kuratowskiMap X x₀`;
- `toGHPSpace X μ = toGHPSpace Y ν ↔ AreMeasuredIsometric μ ν` (`toGHPSpace_eq_toGHPSpace_iff`), by
  1.1 and `areMeasuredIsometric_map_kuratowskiMap`;
- `dist (toGHPSpace X μ) (toGHPSpace Y ν) = ghpDist μ ν` (`dist_toGHPSpace`), by the invariance of
  2.1;
- the metric axioms (`GHPSpace.dist_self`, `GHPSpace.dist_comm`, `GHPSpace.dist_triangle`,
  `GHPSpace.eq_of_dist_eq_zero`), by 2.1–2.3, giving `MetricSpace GHPSpace`;
- the forgetful map `GHPSpace.toGHSpace` to Mathlib's `GHSpace` sends `toGHPSpace X μ` to
  `toGHSpace X` (`GHPSpace.toGHSpace_toGHPSpace`), by the measured isometry from the chosen
  representative to `X` and `toGHSpace_eq_toGHSpace_iff_isometryEquiv`.

`toGHPSpace` requires `[BorelSpace X]`: the Kuratowski map is then measurable and the measure is
pushed forward as stated. Without it, the map need not be measurable. `Measure.map` along a map
that is a.e.-measurable for `μ` pushes `μ` forward through a measurable modification. Only along a
map that is not a.e.-measurable, with `μ ≠ 0`, does it return an arbitrary Dirac mass.

(ADH, Theorem 2.3 (i), p. 4; M, Theorem 6, p. 39.)

**Checks.**

- `toGHPSpace X μ` does not depend on the universe of `X`: `ULift X` with the lifted measure has the
  same class.
- The classes of `({0}, δ₀)` and `([0, 1], δ₀)` are different points of `GHPSpace` with the same
  image under the Gromov–Prokhorov comparison of 6.2; they have different images in `GHSpace`.

*Needs:* 1.1, 2.1, 2.2, 2.3; Mathlib `GromovHausdorff.GHSpace`, `GromovHausdorff.toGHSpace`,
`NonemptyCompacts.kuratowskiEmbedding`, `kuratowskiEmbedding.isometry`,
`Isometry.isometryEquivOnRange`, `Quotient.out`.

### Dependencies

2.1 uses 1.1, 1.2 and Tau Ceti's metric couplings. 2.2 uses 1.3 and 2.1. 2.3 uses 1.1, 2.1 and
Mathlib's Lévy–Prokhorov metric. 2.4 uses 1.1 and 2.1–2.3 and Mathlib's Gromov–Hausdorff space and
Kuratowski embedding.

## Layer 3: estimates

### 3.1 Correspondences and couplings

Let `C ⊆ X × Y` be a correspondence with `distortion C ≤ 2η`, and `π` a coupling of `μ` and `ν`
(Tau Ceti's `IsCoupling π μ ν`) with `π Cᶜ ≤ ε`, the measure of a set that need not be measurable
being Mathlib's outer value. Prove `ghpEDist μ ν ≤ η + max η ε`
(`ghpEDist_le_of_isCorrespondence`). Route: take the metric coupling of 1.4 for `η + δ`, of
Hausdorff term at most `η + δ`. For measurable `B ⊆ X`, `μ B = π (B × Y)`, which is at most
`π ((B × Y) ∩ C) + π Cᶜ`; the first set lies in `X × U`, where `U` is the open set of points of
`Y` at cross distance less than `η + 2δ` from `B`, so `μ B ≤ ν U + ε`. With the symmetric bound, the
Lévy–Prokhorov term is at most `max (η + 2δ) ε`; let `δ → 0`. No closedness of `C` is needed. (M,
Proposition 6, (23), pp. 39–40, for the maximum convention: there the bound is `ε` when
`dis C ≤ 2ε` and `π Cᶜ ≤ ε`; here it is `2ε` in that case.)

**Checks.**

- `X = Y`, `C` the diagonal, `π` the diagonal coupling: `η = ε = 0` and the distance is `0`.
- `X = [0, 1]` with `δ₀`, `Y` a point `p` with `δ_p`, `C = X × Y`: `distortion C = 1`, so
  `η = 1/2`, and `π = δ_{(0, p)}` has `π Cᶜ = 0`; the bound `1/2 + 1/2 = 1` is the exact distance
  (Layer 6, worked example).
- `X = Y = {0, 1}` with `d = 1`, `μ = δ₀`, `ν = (1 − ε) δ₀ + ε δ₁` with `ε ≤ 1/2`, `C` the diagonal
  (`η = 0`) and `π = (1 − ε) δ_{(0,0)} + ε δ_{(0,1)}`: the bound is `ε`, which is the exact distance
  (the argument of the first Check of 3.7); a bound without the term in `ε` would claim `0`.

*Needs:* 1.4, 2.1; Tau Ceti `TauCeti.IsCoupling`, `TauCeti.IsMetricCoupling.isOpen_setOf_exists_lt`.

### 3.2 Parametrizations by one probability space

Let `(S, m)` be a probability space and `p : S → X`, `q : S → Y` measurable maps with dense ranges
into compact metric spaces such that `|d(p s, p t) − d(q s, q t)| ≤ 2η` for all `s, t`. Prove
`ghpDist (m.map p) (m.map q) ≤ 2η` (`ghpDist_le_of_denseRange`), for carriers in any universe.

Route. 3.1 takes carriers in `Type`, as TopologicalDataAnalysis 5.4 does, so first reduce to the
Kuratowski copies, as in 3.5.
1. `X` and `Y` are nonempty: `S` is, since it carries a probability measure
   (`nonempty_of_isProbabilityMeasure`), and `p`, `q` map it into `X`, `Y`.
2. Let `κ_X = kuratowskiMap X` and `κ_Y = kuratowskiMap Y`, isometries onto the compact copies `K_X`,
   `K_Y` of 2.4, both types in `Type`. The maps `p' = κ_X ∘ p` and `q' = κ_Y ∘ q` are measurable,
   have dense ranges (`κ_X`, `κ_Y` are homeomorphisms onto `K_X`, `K_Y`), and satisfy the
   distortion hypothesis with the same `η`.
3. `m.map p' = (m.map p).map κ_X` and `m.map q' = (m.map q).map κ_Y` (`Measure.map_map`). By
   `areMeasuredIsometric_map_kuratowskiMap` and `ghpEDist_congr` (2.1),
   `ghpEDist (m.map p) (m.map q) = ghpEDist (m.map p') (m.map q')`.
4. On the copies, the closure `C` of the image of `s ↦ (p' s, q' s)` has the same distortion, by
   continuity of the distances. It projects onto `K_X` and `K_Y`, since its projections are compact
   and contain the dense ranges. The image of `m` under `(p', q')` is a coupling of the two image
   measures with `π Cᶜ = 0`, `C` being closed. Apply 3.1 with `ε = 0`; the bound `2η` transports back
   by step 3, and the distance is finite (2.1), so it passes to `toReal`.

(Proved here; M, Proposition 6, p. 39, is the correspondence form.) This is the form used for spaces
coded by functions on `[0, 1]`, where `S = [0, 1]` with Lebesgue measure.

**Checks.**

- The reduction is needed. Take `S = [0, 1]` with Lebesgue measure, `X = Y = ULift.{1} [0, 1]` and
  `p = q = ULift.up`. 3.1 cannot be applied to `X`, a type in `Type 1`. On the copies `p' = q'`, `C`
  is the diagonal of `K_X`, `η = 0`, and the bound `0` transports back to the distance `0` of two
  equal spaces.
- `S` a point, `X` a point, `Y = [0, 1]` and `q` the constant `0`: `η = 0`, but the distance from a
  point to `([0, 1], δ₀)` is `1`. The range of `q` is not dense, and the hypothesis is needed.
- `S = X = Y = [0, 1]`, `p = id`, `q = 1 − id`: `η = 0`, and the two spaces are measured-isometric.

*Needs:* 2.1, 2.4, 3.1; Mathlib `DenseRange`, `MeasureTheory.Measure.map`, `MeasureTheory.Measure.map_map`,
`MeasureTheory.nonempty_of_isProbabilityMeasure`, `NonemptyCompacts.kuratowskiEmbedding`.

### 3.3 Approximate isometries

Let `f : X → Y` be measurable with `|d(x, x') − d(f x, f x')| ≤ 2δ` for all `x, x'`, every `y` at
distance at most `r` from `f(X)`, and `levyProkhorovEDist (μ.map f) ν ≤ p`. Prove
`ghpEDist μ ν ≤ 2δ + r + p` (`ghpEDist_le_of_approx`). Route: `g x y = ⨅ x', d(x, x') + δ + d(f x', y)`
is a metric coupling (the two mixed triangle inequalities use the distortion bound), its Hausdorff
term is at most `δ + r` (`g x (f x) = δ`), and its Lévy–Prokhorov term is at most `δ + p`, by
comparing thickenings in the glued space with thickenings in `Y`. (Proved here; M, Proposition 7,
p. 42, for the maximum convention and measurable `ε`-isometries; EPW, Lemma 2.4, p. 13, for
root-invariant `ε`-isometries between rooted compact real trees in the Gromov–Hausdorff case.)

**Checks.**

- `f = id` on one space: `δ = r = 0` and the bound is the one of 2.1.
- `X` a point, `Y = [0, 1]`, `μ = ν = δ₀`, `f` the constant `0`: `δ = p = 0` and `r = 1`, and the
  bound `1` is the exact distance; without the density term it would claim `0`.

*Needs:* 1.2, 2.1; Mathlib `MeasureTheory.levyProkhorovEDist`.

### 3.4 Finite nets and a fixed carrier

Prove:

- for a probability measure `μ` on a metric space `X` (compactness is not assumed) and a finite `s ⊆ X` with every
  point within `ε` of `s`, there is a probability measure `ν` on `s` with `ghpEDist ν μ ≤ 2ε`
  (`exists_finite_ghpEDist_le`). The statement does not assume `s` nonempty: `X` carries a
  probability measure, so it has a point, and that point lies within `ε` of some point of `s`.
  `ν` is the image of `μ` under a measurable nearest-point map `X → s` (choose the first minimizer
  of the distance to the input point in a fixed order on `s`), so that
  `ν` is within Lévy–Prokhorov distance `ε` of `μ` in `X` and `s` is within Hausdorff distance `ε`
  of `X`. Points of `s` may receive weight `0`;
- on a fixed carrier, `dist (toGHPSpace X μ) (toGHPSpace X ν) ≤ levyProkhorovDist μ ν`
  (`dist_toGHPSpace_le_levyProkhorovDist`), by 2.1 and 2.4: the class is `1`-Lipschitz in the
  measure, for Mathlib's Lévy–Prokhorov metric on `ProbabilityMeasure X`.

(ADH, proof of Lemma 4.3, p. 8: nets `S_k` with `d_H(X, S_k) ≤ 1/k` and measures `µ_k` on them with
`d_P(µ_k, µ) ≤ 1/k`; EPW, proof of Theorem 1, pp. 9–10, for finite nets of compact real trees in
Gromov–Hausdorff space.)

**Checks.**

- For `n ≥ 1`, let `X = [0, 1]` with Lebesgue measure, `s = {(2k + 1)/(2n) : k < n}` and
  `ε = 1/(2n)`. Then `ν` is uniform on `s` (each point receives the mass of an interval of length
  `1/n`) and the distance is at most `1/n`.
- On `[0, 1]`, `dist (toGHPSpace [0, 1] δ_{1/n}) (toGHPSpace [0, 1] δ₀) ≤ 1/n`.

*Needs:* 2.1, 2.4; Mathlib `MeasureTheory.levyProkhorovDist`, `Finset`.

### 3.5 Lower bounds

For compact nonempty spaces with Borel probability measures prove
`ghDist X Y ≤ ghpDist μ ν` (`ghDist_le_ghpDist`). Route: both sides are invariant under measured
isometries (`ghpEDist_congr` of 2.1; Mathlib's `ghDist` is the distance of the `toGHSpace` classes,
which `toGHSpace_eq_toGHSpace_iff_isometryEquiv` identifies), so it suffices to treat the Kuratowski
copies of 2.4 (`areMeasuredIsometric_map_kuratowskiMap`), whose carriers are in `Type`. There,
for `r` larger than the distance, a metric coupling of cost less than `r` has Hausdorff term less
than `r`. By 1.4
(`isCorrespondence_of_hausdorffEDist_lt`), the pairs at cross distance less than `r` form a
correspondence of distortion at most `2r`, and TopologicalDataAnalysis 5.4's
`ghDist_eq_iInf_distortion` gives `ghDist X Y ≤ r`. Consequently
`|diam X − diam Y| ≤ 2 ghpDist μ ν`: a realization of cost less than `r`
(`exists_isometry_of_ghpEDist_lt`) puts the carriers at Hausdorff distance less than `r`, and two
sets at Hausdorff distance less than `r` have diameters differing by at most `2r` (proved here).
(ADH, (15), p. 10; ADH, (14), p. 9, states the diameter bound without the factor `2`, which is
needed, see the Checks.)

**Checks.**

- For `({0}, δ₀)` and `([−1, 1], δ₀)`, the inclusions into `ℝ` give Hausdorff distance `1` and
  Lévy–Prokhorov distance `0`. In any common ambient space at least one endpoint of the interval
  is at distance at least `1` from the singleton, since the endpoints are `2` apart. Thus the
  Gromov–Hausdorff and GHP distances both equal `1`, and the diameter difference `2` attains the
  bound.
- `({0}, δ₀)` and `([0, 1], δ₀)`: `ghDist = 1/2 < 1 = ghpDist`.

*Needs:* 1.4, 2.1, 2.4; TopologicalDataAnalysis 5.4 (`ghDist_eq_iInf_distortion`); Mathlib
`GromovHausdorff.ghDist`, `GromovHausdorff.toGHSpace_eq_toGHSpace_iff_isometryEquiv`.

### 3.6 Convergence through one ambient space

For compact metric probability spaces `(X_n, μ_n)` and `(Y, ν)` in one universe prove that
`toGHPSpace (X n) (μ n) → toGHPSpace Y ν` if and only if there are a compact metric space `W` with
its Borel σ-algebra and isometric embeddings `φ_n : X_n → W`, `ψ : Y → W` with
`hausdorffDist (range φ_n) (range ψ) → 0` and `(μ_n).map φ_n → ν.map ψ` weakly
(`tendsto_toGHPSpace_iff`). Route: `⇐` by 2.1 and the Lévy–Prokhorov metrization of weak
convergence; `⇒` by choosing couplings `f_n` of `X_n` with `Y` of cost tending to `0` and gluing all
`X_n` to `Y` at once. For distinct indices `n, m`, the cross distance between `x : X_n` and
`x' : X_m` is `⨅ y : Y, (f_n x y + f_m x' y)`, using Tau Ceti's swap of `f_m` and the composition of 1.3.
Take the metric quotient and the closure of the union of the images, which is compact
because the images converge in Hausdorff distance to the compact image of `Y`. (Proved here; ADH,
Lemma 4.1, pp. 6–7, gives the two-space ambient formulation.)

**Checks.**

- `X_n = [0, 1 + 1/n]` with the uniform measure and `Y = [0, 1]` with Lebesgue measure: in `W = [0, 2]`
  the Hausdorff distances are `1/n` and the measures converge weakly; the images never coincide.

*Needs:* 1.2, 1.3, 2.1, 2.4; Tau Ceti `TauCeti.IsMetricCoupling.swap`; Mathlib `Metric.hausdorffDist`,
`MeasureTheory.LevyProkhorov.probabilityMeasureHomeomorph`.

### 3.7 Scaling

Define `GHPSpace.scale a p` for `a ≥ 0` using the image of the chosen representative under
`x ↦ a • x` in `ℓ^∞(ℕ, ℝ)` (`NonemptyCompacts.map`) and the pushforward of its measure. Distances
are multiplied by `a`, and at `a = 0` the carrier collapses to a point. Prove, for `a, b ≥ 0`:

- the computation rule on any presentation (`GHPSpace.scale_toGHPSpace`): if `g : X → Y` is onto
  and `d(g x, g x') = a d(x, x')` for all `x, x'`, then
  `(toGHPSpace X μ).scale a = toGHPSpace Y (μ.map g)`. For `a = 0`, `Y` is a point and both sides
  are the one-point class. Route: let `e` be the measured isometry from the chosen representative
  `K` to `X` (2.4). For `a > 0`, `a • k ↦ g (e k)` is an isometry of `a • K` onto `Y` that pushes
  the scaled measure to `μ.map g`. For `a = 0`, both carriers are points;
- `dist (p.scale a) (q.scale a) ≤ max a 1 · dist p q` (`GHPSpace.dist_scale_le`). For `a = 0`,
  both scaled classes are the one-point class and their distance is zero. For `a > 0`, scale a
  coupling by `a`. The Hausdorff term scales by `a`, and a thickening of radius `ε` in the scaled
  space is a thickening of radius `ε/a` before scaling, so a Lévy–Prokhorov bound `r` becomes
  `max a 1 · r`;
- `dist (p.scale a) (p.scale b) ≤ |a − b| · diam` of the carrier of `p`
  (`GHPSpace.dist_scale_scale_le`). For a representative `(X, μ)`, pair `a • x` with `b • x`
  for every `x : X`. These pairs project onto both scaled images, including when either is a
  singleton. Their distortion is at most `|a − b| diam X`. The pushforward of `μ` under
  `x ↦ (a • x, b • x)` couples the scaled measures and gives zero mass to the complement of
  the correspondence. Apply 3.1 with `η = |a − b| diam X / 2` and `ε = 0`.

Consequently `(a, p) ↦ p.scale a` is jointly continuous on `[0, ∞) × GHPSpace`. (Proved here.)

**Checks.**

- For `X = {0, 1}` with `d = 1`, `μ = δ₀` and `ν = (3/4) δ₀ + (1/4) δ₁`, the distance is `1/4`
  both before and after scaling by `1/2`. The identity coupling gives the upper bound in both
  cases, since the measures on the common carrier differ by at most `1/4` on every measurable
  set. For the lower bound, if a coupling had cost `c < 1/4`, choose `c < r < 1/4`. Apply the
  Lévy–Prokhorov inequality to the singleton `{0}` of the first space. Its open `r`-thickening has
  `ν`-mass at least `1 − r > 3/4`, so it contains both points of the second space. The triangle
  inequality gives `1/2 ≤ d(0, 1) < 2r < 1/2`. This rules out replacing `max a 1` by `a`.
- `([0, 1], δ₀)` scaled by `a` and by `b`: by the computation rule with `g x = a x`, the classes of
  `([0, a], δ₀)` and `([0, b], δ₀)`, at distance at most `|a − b|`.
- The two Lipschitz bounds alone do not pin down scaling: the map sending every class to the
  one-point class satisfies both. The computation rule excludes it, since it gives
  `([0, 1], δ₀).scale 1 = ([0, 1], δ₀)` (with `g = id`), at distance `1` from the one-point class.

*Needs:* 2.4, 3.1; Mathlib `TopologicalSpace.NonemptyCompacts.map`, `MeasureTheory.ProbabilityMeasure.map`.

### Dependencies

3.1 uses 1.4, 2.1 and Tau Ceti's couplings of measures. 3.2 uses 2.1, 3.1 and the Kuratowski copies
of 2.4. 3.3 uses 1.2 and 2.1. 3.4 uses 2.1 and 2.4. 3.5 uses 1.4, 2.1, the Kuratowski copies of 2.4,
TopologicalDataAnalysis 5.4 and Mathlib's `ghDist`. 3.6 uses 1.2, 1.3, 2.1 and 2.4. 3.7 uses 2.4 and
3.1.

## Layer 4: the Polish structure

### 4.1 The compactness criterion

Prove that a set `t ⊆ GHPSpace` whose carriers have diameters at most `C` and, for a sequence
`r_n → 0`, are covered by at most `N n` balls of radius `r_n` is totally bounded
(`GHPSpace.totallyBounded`, the measured form of Mathlib's `GromovHausdorff.totallyBounded`), and
that the preimage under `GHPSpace.toGHSpace` of a compact subset of `GHSpace` is compact
(`GHPSpace.isCompact_preimage_toGHSpace`).

Route for the first. By 3.4, every class in `t` is within `2 r_n` of a class carried by a subset
`s` of its carrier with at most `N n` points, hence with distances at most `C`. Label the points of
`s` by `Fin (N n)`, repeating labels if `s` has fewer points, and put the mass of each point on one
of its labels. So these classes are images of the compact set `P_n` of pairs `(d, w)`, `d` a
pseudometric on `Fin (N n)` bounded by `C` and `w` a probability vector on `Fin (N n)`, under the
map `Φ` sending `(d, w)` to the class of the metric quotient `Q_d` of `(Fin (N n), d)` with the image
of `w`. Several labels may merge in `Q_d`, so the identity of `Fin (N n)` does not induce a map
`Q_d → Q_{d'}`; continuity of `Φ` goes through 3.1 instead.
- The pairs `([i]_d, [i]_{d'})`, `i ∈ Fin (N n)`, form a correspondence `C` between `Q_d` and
  `Q_{d'}`, since both quotient maps are onto. Its distortion is at most `‖d − d'‖_∞`, because
  `d([i], [j]) = d(i, j)` on the quotient.
- Couple the two measures by putting mass `min(w_i, w'_i)` at `([i]_d, [i]_{d'})`. The remaining
  masses `(w_i − min(w_i, w'_i))_i` and `(w'_i − min(w_i, w'_i))_i` have the same total, the total
  variation `‖w − w'‖_TV`. If `w = w'` they are zero and no residual coupling is needed. Otherwise
  couple them by their normalized product, which is defined because the residual total is positive.
  Then `π Cᶜ ≤ ‖w − w'‖_TV`.
- By 3.1, with `2η = ‖d − d'‖_∞` and `ε = ‖w − w'‖_TV`, the distance of `Φ(d, w)` and `Φ(d', w')`
  is at most `η + max η ε`.

So `Φ(P_n)` is compact, hence totally bounded, and `t` is within `2 r_n` of it for every `n`.

Route for the second. Let `p_k` be a sequence in the preimage, with carriers `X_k`, so that the
classes `toGHSpace X_k` lie in the compact `A`. A subsequence of them converges in `GHSpace` to the
class of a compact `X`, which lies in `A`. For each `k`, Mathlib's `optimalGHInjl` and
`optimalGHInjr` embed `X_k` and `X` isometrically in the compact space `OptimalGHCoupling X_k X`
at Hausdorff distance `ghDist X_k X` (`GromovHausdorff.hausdorffDist_optimal`). Their cross
distances form a metric coupling `f_k` (1.2, `IsMetricCoupling.of_isometry`) whose Hausdorff term tends to `0`. Glue all
`X_k` to `X` along the `f_k` at once, by the star gluing of 3.6. This step uses only the carriers:
the measured hypothesis of 3.6 is not available yet. Take the metric quotient and the closure of the
union of the images. It is a compact metric space `W`, because the images of the `X_k` converge in
Hausdorff distance to the compact image of `X`. By Prokhorov's theorem on `W`, a subsequence of the
pushed measures converges weakly to a probability measure on `W`. That measure is carried by the
closed image of `X`: for every `δ > 0`, the closed `δ`-neighbourhood of that image contains the
images of `X_k` for large `k`, and the portmanteau theorem for closed sets applies. So it is the
image of a probability measure `ν` on `X`. By 3.6 (`⇐`), the classes converge to the class of
`(X, ν)`, whose carrier lies in `A`.

(ADH, Theorem 2.4, p. 4, and §4.2, p. 9, for finite measures with a mass bound; M, Proposition 8
(ii), p. 42: a set is relatively compact if and only if its set of carriers is relatively compact in
Gromov–Hausdorff space.)

**Checks.**

- All probability measures on one compact carrier form a compact set of classes: the image of the
  compact `ProbabilityMeasure X` under the continuous map of 3.4.
- The `n`-point spaces with all distances `1` and uniform measures have diameters `1` but need `n`
  balls of radius `1/2`: no subsequence converges, and the covering hypothesis is needed.
- Unlike the finite-measure criterion of ADH, Theorem 2.4 (iii), no mass condition appears: all
  measures are probability measures.
- Merging labels. On `Fin 2` with uniform weights, take `d = 0` and `d'` with off-diagonal value
  `0 < a ≤ 2` (at `a = 0` both quotients are one point). Then `Q_d` is one point and `Q_{d'}` has
  two. The correspondence pairs the point with
  both, with distortion `a`, and the bound of 3.1 (`η = a/2`, `ε = 0`) is `a`. This is the exact
  distance: as in the second Check of 2.1, a coupling with cross distances `s, t` (`s + t ≥ a`)
  costs at least `max(s, t) + min(s, t, 1) ≥ min(s + t, 1 + a/2) ≥ a`.

*Needs:* 1.2, 2.4, 3.1, 3.4, 3.6; Tau Ceti `TauCeti.IsMetricCoupling.of_isometry`; Mathlib
`GromovHausdorff.totallyBounded`, `GromovHausdorff.OptimalGHCoupling`,
`GromovHausdorff.isometry_optimalGHInjl`, `GromovHausdorff.isometry_optimalGHInjr`,
`GromovHausdorff.hausdorffDist_optimal`,
`Metric.totallyBounded_of_finite_discretization`, `CompactSpace (ProbabilityMeasure _)` (Prokhorov),
`MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`.

### 4.2 Completeness

Prove `CompleteSpace GHPSpace` (`GHPSpace.completeSpace`). Route (ADH, §4.2, pp. 9–10): a Cauchy
sequence of classes has Cauchy carriers in `GHSpace` by 3.5, hence relatively compact carriers
(Mathlib's `GHSpace` is complete), so by 4.1 a convergent subsequence, and a Cauchy sequence with a
convergent subsequence converges. (ADH, Theorem 2.3 (ii), p. 4; M, Proposition 8 (i), p. 42.)

**Checks.**

- `X_n = {0, 1}` with `d = 1` and `μ_n = (1 − 1/n) δ₀ + (1/n) δ₁` for `n ≥ 2` is Cauchy, by 3.4
  (the Lévy–Prokhorov distance of `μ_n` and `μ_m` is `|1/n − 1/m|`), and converges to
  `({0, 1}, δ₀)`. The limit measure does not have full support although every `μ_n`, `n ≥ 2`,
  does (`μ_1 = δ₁` does not), so the full-support classes are not complete for this distance.

*Needs:* 3.5, 4.1; Mathlib `GromovHausdorff.GHSpace` (`CompleteSpace`), `cauchySeq_tendsto_of_complete`.

### 4.3 Separability

Prove `SecondCountableTopology GHPSpace` (`GHPSpace.secondCountableTopology`): the classes of finite
metric spaces with rational distances and rational weights are dense, and they are countably many.
(M, Proposition 8 (i), p. 42; EPW, proof of Theorem 1, pp. 9–10, for compact real trees in
Gromov–Hausdorff space, approximated by finite trees with rational edge lengths. The rounding below
is proved here.)

Route. Fix a class and `δ > 0`. By 3.4, as in 4.1, it lies within `2r` of a class `Φ(d, w)`, with `d`
a pseudometric on `Fin N` and `w` a probability vector on `Fin N`.
1. **Distances, rounded up.** For the mesh `h = 2^{-k}`, put `d^h(i, j) = h ⌈d(i, j)/h⌉`. It is a
   rational pseudometric: `⌈0⌉ = 0` keeps the diagonal at `0`, symmetry is kept, and
   `d(i, l) ≤ d(i, j) + d(j, l)` gives
   `⌈d(i, l)/h⌉ ≤ ⌈d(i, j)/h + d(j, l)/h⌉ ≤ ⌈d(i, j)/h⌉ + ⌈d(j, l)/h⌉`, by monotonicity and
   subadditivity of the ceiling (`Int.ceil_mono`, `Int.ceil_add_le`). The error is uniform:
   `0 ≤ d^h − d < h` (`Int.ceil_lt_add_one`). Rounding to the nearest multiple instead can break
   the triangle inequality (Checks).
2. **Weights, rounded down except at one label.** Fix a label `i₀`, put `w^M_i = ⌊M w_i⌋/M` for
   `i ≠ i₀` and give `i₀` the remaining mass, `w^M_{i₀} = 1 − Σ_{i ≠ i₀} w^M_i ≥ w_{i₀}`. This is a
   rational probability vector, and `‖w − w^M‖_TV = Σ_{i ≠ i₀} (w_i − w^M_i) ≤ (N − 1)/M`.
3. **Estimate.** The estimate of 4.1 (3.1 applied to the quotients `Q_d`, `Q_{d^h}`) holds for any two
   pseudometrics on `Fin N`, bounded or not. With `2η = ‖d − d^h‖_∞ ≤ h` and `ε = (N − 1)/M` it gives
   `dist(Φ(d, w), Φ(d^h, w^M)) ≤ h/2 + max(h/2, (N − 1)/M)`, which is less than `δ − 2r` once `r`
   is small and then `k` and `M` are large.

For each `N` there are countably many pairs of a rational pseudometric and a rational probability
vector on `Fin N`, so these classes form a countable dense set. A separable metric space is second
countable (`UniformSpace.secondCountable_of_separable`).

**Checks.**

- Rounding to the nearest integer breaks the triangle inequality. The points `0`, `1.49` and `2.98` of
  `ℝ` have distances `1.49, 1.49, 2.98`, which round to `1, 1, 3`, and `3 > 1 + 1`. Rounding up to
  mesh `1` gives `2, 2, 3`, a metric within `1` of the original, and mesh `1/2` gives
  `1.5, 1.5, 3`, within `1/2` (errors `0.01, 0.01, 0.02`).
- `([0, 1], Lebesgue)` is the limit of the uniform measures on the midpoints `(2k + 1)/(2n)`, at
  distance at most `1/n` (3.4, first Check).
- Positive weights suffice for density: `({0, 1}, δ₀)` is the limit of the spaces of the Check of
  4.2, whose weights `1 − 1/n` and `1/n`, `n ≥ 2`, are positive and rational.

*Needs:* 3.1, 3.4, 4.1; Mathlib `Int.ceil_mono`, `Int.ceil_add_le`, `Int.ceil_lt_add_one`,
`UniformSpace.secondCountable_of_separable`.

### 4.4 The Polish space

Deduce `PolishSpace GHPSpace` from 4.2 and 4.3 (ADH, Theorem 2.3 (ii), p. 4); its Borel σ-algebra
is 7.1.

**Checks.**

- The two hypotheses carry the Checks of 4.2 and 4.3. Completeness: the Cauchy sequence of
  full-support classes of 4.2 converges to a class without full support. Separability: finite
  classes with positive rational weights are dense.
- The classes of compact spaces up to isometry of supports are not Polish in the
  Gromov–Prokhorov topology and are Polish in their GHP topology, which uses Hausdorff convergence
  of the supports (HW, Appendix A, p. 19). The whole-carrier classes are Polish for the
  Gromov–Hausdorff–Prokhorov distance by 4.2 and 4.3.

*Needs:* 4.2, 4.3; Mathlib `PolishSpace`.

### Dependencies

4.1 uses 1.2, 2.4, 3.1, 3.4 and 3.6, Tau Ceti's `IsMetricCoupling.of_isometry`, Mathlib's
compactness criterion and optimal coupling for `GHSpace`, and Prokhorov's theorem. 4.2 uses 3.5,
4.1 and the completeness of Mathlib's `GHSpace`. 4.3 uses 3.1, 3.4 and 4.1. 4.4 uses 4.2 and 4.3.

## Layer 5: rooted spaces

### 5.1 The rooted distance

Define `rootedGHPEDist μ ν x₀ y₀ = ⨅ (f) (hf : IsMetricCoupling f), f x₀ y₀ + ghpCost hf μ ν` and
`rootedGHPDist` its `toReal`. Prove the analogues of 2.1: symmetry (`rootedGHPEDist_comm`); upper
bounds from every common ambient space, now with the distance of the embedded roots added; compact
realizations; finiteness for compact metric probability spaces (`rootedGHPEDist_lt_top`);
invariance under root-preserving measured isometries of Borel spaces, possibly changing the universe
(`rootedGHPEDist_congr`, by the route of `ghpEDist_congr`, the coupling `f'` keeping the cross
distance of the roots); `ghpEDist μ ν ≤ rootedGHPEDist μ ν x₀ y₀`; and,
on one carrier, `rootedGHPEDist μ ν x₀ y₀ ≤ edist x₀ y₀ + levyProkhorovEDist μ ν`
(`rootedGHPEDist_le_edist_add`). (ADH, (6), p. 4, and Lemma 4.1, p. 6, which are rooted; HW, §2.2,
p. 8.)

**Checks.**

- `([0, 1], 0, δ₀)` and `([0, 1], 1, δ₀)`: the unrooted classes are equal, and the rooted distance is
  at most `1` by the one-carrier bound; it is positive by 5.2, since the reflection sends the root
  `0` to `1` but `δ₀` to `δ₁`.
- A one-point space `p` and `([0, 4], 0, δ₀)`: a metric coupling is a function `g` on `[0, 4]` with
  `|g(x) − g(x')| ≤ |x − x'| ≤ g(x) + g(x')`; with `t = g(0)` the cost is at least
  `max(t, 4 − t) + min(t, 1)` unrooted and `t + max(t, 4 − t) + min(t, 1)` rooted. So the unrooted
  distance is `3` (glue `p` at `2`: Hausdorff term `2`, and the Lévy–Prokhorov distance of two
  probability measures is at most `1`), while the rooted distance is `4` (glue `p` at the root). The
  root term is a distance between points, not a Lévy–Prokhorov distance between Dirac masses,
  which would be at most `1`.

*Needs:* 1.2, 2.1.

### 5.2 Triangle inequality and separation

Prove `rootedGHPEDist_triangle` (by 1.3, the root cross distances adding) and, for compact spaces
with Borel probability measures, `rootedGHPEDist μ ν x₀ y₀ = 0` if and only if some `e : X ≃ᵢ Y`
satisfies `MeasurePreserving e μ ν` and `e x₀ = y₀` (`rootedGHPEDist_eq_zero_iff`): in the route of
2.3, with couplings of rooted cost strictly less than `ε_n > 0`, the root is a point of every net,
matched with `y₀`, since then `f_n(x₀, y₀) < ε_n`. (ADH, Lemmas 4.2 and 4.3, pp. 7–9, where the root
is the point `x_{0,k}` of every net.)

**Checks.**

- `([0, 1], 0, δ₁)` and `([0, 1], 1, δ₀)` are at rooted distance `0`, by the reflection; the root
  lies outside the support in both.

*Needs:* 1.3, 2.3, 5.1.

### 5.3 The rooted class space

Define `RootedGHPRep` (a nonempty compact `K ⊆ ℓ^∞(ℕ, ℝ)`, a point of `K` and a probability measure
on `K`), its setoid `RootedGHPRep.setoid` (root-preserving measured isometries), `RootedGHPSpace`,
`toRootedGHPSpace X x₀ μ`, the distance on chosen representatives with
`dist_toRootedGHPSpace`, the metric axioms `RootedGHPSpace.dist_self`, `RootedGHPSpace.dist_comm`,
`RootedGHPSpace.dist_triangle`, `RootedGHPSpace.eq_of_dist_eq_zero` and the `MetricSpace` instance,
and the forgetful map `RootedGHPSpace.forgetRoot` with its computation rule
`(toRootedGHPSpace X x₀ μ).forgetRoot = toGHPSpace X μ`
(`RootedGHPSpace.forgetRoot_toRootedGHPSpace`). As for `toGHPSpace`, `toRootedGHPSpace` requires
`[BorelSpace X]`. Routes: those of 2.4, the isometries now preserving roots; the computation rule
forgets the root of the measured isometry from the chosen representative to `X`. (ADH, Theorem
2.3 (i), p. 4.)

**Checks.**

- The quotient remembers the root. Let `X = {a, b, c} ⊆ ℝ` be the points `0, 1, 3` with the
  uniform measure. Its pairwise distances `1, 2, 3` are distinct, so its only isometry is the
  identity. Hence `toRootedGHPSpace X a μ ≠ toRootedGHPSpace X b μ`, although both forget to
  `toGHPSpace X μ`; their rooted distance is at most `d(a, b) = 1` (5.1) and positive (5.2).
- Two roots in the same orbit of the group of measure-preserving isometries give the same rooted
  class: `([0, 1], 0, Lebesgue)` and `([0, 1], 1, Lebesgue)` are equal, by the reflection. Symmetry
  of the carrier alone is not enough: the only isometries of `[0, 1]` are the identity and the
  reflection, which fix `1/2`, so `([0, 1], 0, Lebesgue)` and `([0, 1], 1/2, Lebesgue)` are distinct
  rooted classes with the same unrooted class.

*Needs:* 2.4, 5.1, 5.2.

### 5.4 Rooted estimates

Prove the rooted forms of Layer 3:

- a correspondence containing `(x₀, y₀)`, of distortion at most `2η`, with a coupling giving mass at
  most `ε` to its complement, gives `rootedGHPEDist μ ν x₀ y₀ ≤ 2η + max η ε`
  (`rootedGHPEDist_le_of_isCorrespondence`): the coupling of 1.4 has root cross distance at most `η`;
- with the hypotheses of 3.2 and a parameter `s₀` sent to both roots,
  `rootedGHPDist (m.map p) (m.map q) (p s₀) (q s₀) ≤ 3η` (`rootedGHPDist_le_of_denseRange`), for
  carriers in any universe. The reduction of 3.2 carries the roots along: `κ_X` and `κ_Y` send
  `p s₀` and `q s₀` to `p' s₀` and `q' s₀`, so `rootedGHPEDist_congr`, with the isometries of
  `exists_isometryEquiv_kuratowskiMap` (which are `κ_X` and `κ_Y`), transports the rooted distance to
  the copies. There the
  closure `C` of 3.2 contains `(p' s₀, q' s₀)`, and the first bullet with `ε = 0` gives `2η + η`;
- approximate isometries sending root to root: with the hypotheses of 3.3 and `f x₀ = y₀`,
  `rootedGHPEDist μ ν x₀ y₀ ≤ 3δ + r + p` (`rootedGHPEDist_le_of_approx`), since the coupling of 3.3
  puts the roots at cross distance `g x₀ (f x₀) = δ`;
- finite nets containing the root (3.4);
- scaling with the root and the measure kept, `RootedGHPSpace.scale a` on the rooted classes of
  5.3, with the computation rule
  `(toRootedGHPSpace X x₀ μ).scale a = toRootedGHPSpace Y (g x₀) (μ.map g)`
  for `g` as in 3.7 (`RootedGHPSpace.scale_toRootedGHPSpace`), and with
  `dist (p.scale a) (q.scale a) ≤ max a 1 · dist p q` (`RootedGHPSpace.dist_scale_le`) and
  `dist (p.scale a) (p.scale b) ≤ (3/2) |a − b| diam` (`RootedGHPSpace.dist_scale_scale_le`). For the
  first bound, the scaled classes coincide at `a = 0`. For `a > 0`, the root term scales by `a`
  along with the Hausdorff term. For the second bound, the correspondence on the scaled images
  in 3.7 contains `(a • x₀, b • x₀)` even if a factor is zero, so the root cross distance adds at
  most `|a − b| diam X / 2`.

(EPW, Lemma 2.3, (2.10)–(2.13), p. 12, for rooted correspondences between rooted real trees in the
Gromov–Hausdorff case; proved here for compact spaces and the measured case.)

**Checks.**

- In the reflection Check of 3.2 (`S = X = Y = [0, 1]`, `p = id`, `q = 1 − id`) with `s₀ = 0`, the
  roots are `0` and `1`: the rooted spaces `([0, 1], 0, Lebesgue)` and `([0, 1], 1, Lebesgue)` are
  at rooted distance `0` (reflection) and the bound `3 · 0` agrees.
- The hypothesis `(x₀, y₀) ∈ C` is needed: for `([0, 1], 0, δ₀)` and `([0, 1], 1, δ₀)` the diagonal
  correspondence and the diagonal coupling give `η = ε = 0`, while the rooted distance is positive
  (5.1).
- Rooted approximate isometry, in the Check of 3.3 with `X` a point and `f` the constant `0`, rooted
  at the point and at `0`: `f` sends root to root, `δ = p = 0`, `r = 1`, and the bound `1` is exact.
  A coupling with cross distances
  `g(t)` (`g(0) + g(1) ≥ 1`) costs `g(0) + sup g + min(g(0), 1)`; if `g(0) ≥ 1` this is at least
  `1`, and otherwise it is at least `2g(0) + (1 − g(0)) ≥ 1`.

*Needs:* 1.4, 2.4, 3.1–3.4, 3.7, 5.1, 5.3; TopologicalDataAnalysis 5.4.

### 5.5 The rooted Polish space

Prove `RootedGHPSpace.completeSpace`, `RootedGHPSpace.secondCountableTopology`, the instance
`PolishSpace RootedGHPSpace`, and `RootedGHPSpace.isCompact_preimage_toGHSpace` (forgetting root and
measure has compact preimages of compact sets), by the routes of Layer 4. In a common compact
realization, the roots have convergent subsequences and their limit lies in the limiting carrier.
Deduce that the diameter and covering hypotheses of 4.1 on the carriers of a set of rooted classes
make its closure compact (`RootedGHPSpace.isCompact_closure_of_covering`). The carriers have compact
closure in Gromov–Hausdorff space. Its preimage is compact and closed, so it contains the closure
of the rooted set. (ADH, Theorems 2.3 (ii) and 2.4, p. 4; EPW, Lemma 2.5, p. 13, for the rooted
Gromov–Hausdorff criterion on rooted compact real trees.)

**Checks.**

- The fibre above one carrier is compact. For a fixed compact `X`, the map
  `(x₀, μ) ↦ toRootedGHPSpace X x₀ μ` is continuous on the compact `X × ProbabilityMeasure X`,
  since by 5.1 the rooted distance is at most `d(x₀, y₀) + levyProkhorovEDist μ ν`. Its image is
  the set of rooted classes whose carrier is isometric to `X`, the preimage of `{toGHSpace X}` in
  `RootedGHPSpace.isCompact_preimage_toGHSpace`.
- The rooted `n`-point spaces with all distances `1` have no convergent subsequence, whatever their
  roots and measures: their carriers have none (4.1, second Check).

*Needs:* Layer 4, 5.1, 5.3, 5.4.

### Dependencies

5.1 uses 1.2 and 2.1. 5.2 uses 1.3, 2.3 and 5.1. 5.3 uses 2.4, 5.1 and 5.2. 5.4 uses 1.4, 2.4,
3.1–3.4, 3.7, 5.1, 5.3 and TopologicalDataAnalysis 5.4. 5.5 uses Layer 4, 5.1, 5.3 and 5.4.

## Layer 6: comparisons

### 6.1 Gromov–Hausdorff

Prove that `GHPSpace.toGHSpace` and `RootedGHPSpace.forgetRoot` are `1`-Lipschitz
(`GHPSpace.lipschitzWith_toGHSpace`, `RootedGHPSpace.lipschitzWith_forgetRoot`), by 3.5 and 5.1; so
convergence of classes implies Gromov–Hausdorff convergence of the carriers, and the compositions are
proper by 4.1 and 5.5. Forgetting the measure is not injective and convergence of the carriers does
not imply convergence of classes. (ADH, (15), p. 10; HW, proof of Theorem 1.5, §2.4, p. 10, uses that
GHP convergence implies GH convergence.)

**Checks.**

- `([0, 1], δ₀)` and `([0, 1], δ_{1/2})` have the same carrier and different classes (1.1).
- `([0, 1], δ_{n mod 2})`, alternately `δ₀` and `δ₁`, is a constant sequence of classes (reflection);
  `([0, 1], δ_{(n mod 2)/2})` has constant carrier and does not converge.

*Needs:* 3.5, 4.1, 5.1, 5.5; Mathlib `LipschitzWith`.

### 6.2 Gromov–Prokhorov

As a sanity check on the shared metric couplings, `TauCeti.gromovProkhorovEDist μ ν ≤ ghpEDist μ ν`
(`gromovProkhorovEDist_le_ghpEDist`). For each coupling the Lévy–Prokhorov term of the cost is the
quantity whose infimum is the Gromov–Prokhorov distance of OptimalTransport §15.6. Prove that
convergence of classes implies Gromov–Prokhorov convergence of the measures
(`tendsto_gromovProkhorovEDist_of_tendsto_toGHPSpace`). Use the distance computation of 2.4 and
finiteness from 2.1 to pass to extended distances, then squeeze the Gromov–Prokhorov distance
between zero and the GHP distance. The converse fails, and the Gromov–Prokhorov distance is a
function of the support classes only (GPW, Definition 2.1, p. 4, and Definition 5.1, p. 14, and
Tau Ceti's `MetricMeasureSpace.gromovProkhorovEDist_supportSpace`).
(Proved here.)

**Checks.**

- `([0, 1], δ₀)` and a point: Gromov–Prokhorov distance `0` (OptimalTransport §15.6, Checks) and
  distance `1` here.
- Full support does not give the converse. On `[0, 1]`, `μ_n = (1 − 1/n)δ₀ + Leb/n` has full
  support and is within Lévy–Prokhorov distance `1/n` of `δ₀`, so `([0, 1], μ_n)` tends to a point in
  Gromov–Prokhorov distance; its distance here to a point stays at least the Gromov–Hausdorff
  distance `1/2` of the carriers (3.5). In 6.3 the supports `[0, 1]` do not converge to a point either.

*Needs:* 2.1, 2.4 (3.5 for the second Check); Tau Ceti `TauCeti.gromovProkhorovEDist`,
`TauCeti.MetricMeasureSpace.gromovProkhorovEDist_supportSpace`.

### 6.3 Measured Gromov–Hausdorff convergence on the support quotient

OptimalTransport §15.6 defines a measured Gromov–Hausdorff convergence: Hausdorff convergence of the
supports and weak convergence of the pushed measures in one ambient space, on the quotient that
identifies a space with its support. `TendstoMeasuredGHOnSupports` writes out that common-ambient
condition for the comparisons below. Prove:

- for measures of full support, convergence of classes is that convergence
  (`tendsto_toGHPSpace_iff_of_support_eq_univ`), by 3.6, since the supports are the carriers; the
  ambient space there need not be compact. For `⇐`, all images lie in the closed separable
  subspace given by the closure of their union. Portmanteau gives weak convergence in this
  subspace, where it is Lévy–Prokhorov convergence, so 2.1 applies;
- in general, for compact carriers `X_n` realized as in 3.6, every point of the limit support is a
  limit of points of the supports (`tendsto_infDist_support`). By the portmanteau theorem, a ball
  around the image of a point `y` of the limit support has positive `μ_n`-mass for large `n`; since a
  compact metric space is hereditarily Lindelöf, the support of `μ_n` carries `μ_n`, so the ball
  meets the image of that support (Mathlib's `Measure.nonempty_inter_support_of_pos`). Compactness
  also makes the supports nonempty, so the real `infDist` measures an actual approximation, not the
  convention `infDist x ∅ = 0`. The converse inclusion fails;
- each convergence can fail to imply the other when the full-support assumption is dropped, even
  for measures on a fixed compact carrier
  (`exists_tendsto_toGHPSpace_not_tendstoMeasuredGHOnSupports` and
  `exists_tendstoMeasuredGHOnSupports_not_tendsto_toGHPSpace`).

(Proved here; HW, Appendix A, pp. 19–20, contrasts the two quotients, noting that the classes of
compact spaces up to isometry of supports are not Polish for the Gromov–Prokhorov topology; GPW,
Definition 2.1, p. 4.)

**Checks.**

- `X_n = {0, 1}` with `d = 1` and `μ_n = (1 − 1/n) δ₀ + (1/n) δ₁`, `n ≥ 2`, converges to
  `({0, 1}, δ₀)` (4.2), but in every realization the supports `{0, 1}` are at Hausdorff distance at
  least `1/2` from the support `{0}` of the limit: a point within `r` of both `0` and `1` forces
  `1 ≤ 2r`. The bound `1/2` is attained with `0, 1` and the limit point at `1/2` in `ℝ`. So there is
  no measured Gromov–Hausdorff convergence of the supports.
- The sequence alternating `([0, 1], δ₀)` and `({0}, δ₀)` has constant support class, a point with
  `δ`, so it converges for the measured Gromov–Hausdorff convergence on the support quotient, and its
  classes stay at distance `1`. On a fixed carrier, alternate `([0, 1], δ₀)` and
  `([0, 1], δ_{1/2})`. Translate the second interval by `−1/2` in the common ambient line. All
  embedded supports and measures coincide, while the two whole-carrier classes are distinct by 1.1.

*Needs:* 3.6, 4.2; Mathlib `MeasureTheory.Measure.support`, `MeasureTheory.Measure.nonempty_inter_support_of_pos`,
`MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto`.

### Examples: trees measured on their leaves

For `n ≥ 1`, let `T_n` be the rooted tree made of a segment `[ρ, v]` of length `1` and `n` edges
of length `1/n` from `v` to leaves `ℓ_1, …, ℓ_n`, with the uniform measure `μ_n` on the leaves.
For `n ≥ 2`, the pairwise leaf distances `2/n` determine the subtree made of the edges from `v`
to the leaves, with `[ρ, v]` outside that subtree except at `v`. For `n = 1`, the leaf-spanned
subtree is the single leaf and the stem extends all the way to it.

- **The limit keeps the stem.** In `T_n` itself, the segment `[ρ, v]` with `δ_v` and root `ρ` is at
  Hausdorff distance `1/n` from `T_n`, and `δ_v` is at Lévy–Prokhorov distance at most `1/n` from
  `μ_n`. So `(T_n, ρ, μ_n)` converges in `RootedGHPSpace` to `S = ([0, 1], 0, δ₁)`, a stem of length
  `1` with its root outside the support, at rooted distance at most `2/n` (5.1).
- **The support quotient forgets it.** The support of `δ₁` is a point, and the support class of `S`
  is the one-point space; so is the limit of the support classes of `T_n`, `n` points pairwise at
  distance `2/n` with the uniform measure. The Gromov–Prokhorov distance from `S` to a point is `0`.
- **The two quotients differ by a computable amount.** The unrooted distance between `([0, 1], δ₁)`
  and a point is exactly `1`. A metric coupling with a point `p` is a function `g = f(·, p)` on
  `[0, 1]` with `|g(x) − g(x')| ≤ |x − x'| ≤ g(x) + g(x')`; its Hausdorff term is `sup g`, at least
  `max(g(0), g(1))`, and its Lévy–Prokhorov term is `min(g(1), 1)`, since the two Dirac masses are at
  cross distance `g(1)`. With `g(0) + g(1) ≥ 1`, the cost is at least
  `max(g(0), g(1)) + min(g(1), 1) ≥ 1`, and `g(x) = 1 − x` (the point glued at `1`) attains `1`. The
  Gromov–Hausdorff distance of the carriers is `1/2`.
- **The rooted distance is larger.** The rooted distance from `S` to a point is `3/2`: the rooted
  cost adds `g(0)`; if `g(1) ≥ 1` it is at least `2`, and otherwise it is at least
  `g(0) + max(g(0), g(1)) + g(1) ≥ (3/2)(g(0) + g(1)) ≥ 3/2`; `g(x) = |x − 1/2|` (the point glued at
  the midpoint) attains `3/2`.
- **The height is seen.** The height `max_x d(ρ, x)` of a rooted space is `1`-Lipschitz for the
  rooted distance (in a common space the embedded roots and carriers move by at most the cost), so
  the heights `1 + 1/n` of `T_n` converge to the height `1` of `S`. The height is not a function of
  the support class: `S` and the one-point space have the same support class and heights `1` and
  `0`, at rooted distance `3/2 ≥ 1 − 0`.

### Dependencies

6.1 uses 3.5, 4.1, 5.1 and 5.5. 6.2 uses 2.1, 2.4 and Tau Ceti's `gromovProkhorovEDist` and
`MetricMeasureSpace.gromovProkhorovEDist_supportSpace`. Its second Check uses 3.5. 6.3 uses 3.6 and
4.2 and Mathlib's supports and portmanteau theorem. The comparison in 6.3 restates the convergence
of OptimalTransport §15.6. The worked example uses 5.1.

## Layer 7: measurability and random spaces

### 7.1 Borel structures and measurable constructions

Equip `GHPSpace` and `RootedGHPSpace` with their Borel σ-algebras (instances `MeasurableSpace` and
`BorelSpace`); a random compact metric probability space on `(Ω, P)` is a measurable map
`Ω → GHPSpace`, and its law is a `ProbabilityMeasure GHPSpace`. Prove:

- for a continuous `f : S → X` into a compact metric space, `m ↦ toGHPSpace X (m.map f)` is
  continuous on `ProbabilityMeasure S` (`continuous_toGHPSpace_map`), by 3.4 and the continuity of
  `ProbabilityMeasure.map` (Mathlib's `ProbabilityMeasure.continuous_map`); the carrier is `X` even
  when `f` is not onto;
- `(x₀, μ) ↦ toRootedGHPSpace X x₀ μ` is continuous on `X × ProbabilityMeasure X`
  (`continuous_toRootedGHPSpace`), by 5.1;
- `GHPSpace.toGHSpace` and `RootedGHPSpace.forgetRoot` are continuous, as are `GHPSpace.scale` and
  `RootedGHPSpace.scale` jointly in a real factor `a` with `0 ≤ a` and the class (6.1, 3.7, 5.4).
  These maps are Borel measurable, so each composition below is a random variable on `Ω`.
  - for a random variable `P : Ω → GHPSpace`, `GHPSpace.toGHSpace ∘ P` is a random variable in
    `GHSpace`, and `ω ↦ (P ω).scale a` is one in `GHPSpace` for a fixed `a ≥ 0`;
  - `RootedGHPSpace.forgetRoot` takes a random variable `R : Ω → RootedGHPSpace`, and
    `RootedGHPSpace.forgetRoot ∘ R` is a random variable in `GHPSpace`;
  - for a measurable `a : Ω → ℝ` with `0 ≤ a ω` for every `ω`, the pair `ω ↦ (a ω, P ω)` is
    measurable into `{a : ℝ | 0 ≤ a} × GHPSpace` when `P` is measurable. Both factors are second
    countable, so the Borel σ-algebra of the product is the product σ-algebra. Then
    `ω ↦ (P ω).scale (a ω)` is a random variable, and likewise for `R`.

  Laws are pushed forward by `ProbabilityMeasure.map`. Because the maps are continuous on the class
  spaces, they transport convergence in law
  (`ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`): convergence in law of `P_n` (or
  `R_n`) for the first two cases and for a fixed factor, and joint convergence in law of the pairs
  `(a_n, P_n)` for a random factor; convergence of the two marginals separately is not enough.

(Proved here; ADH, Proposition 3.3 and the following sentence, p. 6, use the same continuity to make
coded trees random variables.)

RandomClosedSetsAndBooleanModels §1.2 specifies the Hausdorff Borel σ-algebra on the hyperspace
`NonemptyCompacts X` and its measurable embedding into Fell closed sets for proper metric `X`.
Items 2.4 and 7.1 here put probability measures on the points of each fixed compact carrier `↥K`
and laws on measured-isometry classes.

**Checks.**

- `([0, 1], δ_{1/n}) → ([0, 1], δ₀)` in `GHPSpace`, at distance at most `1/n` by 3.4.
- The constant map `S → X` onto one point of `X = [0, 1]` gives the class `([0, 1], δ_x)`, not the
  one-point class: the carrier is not the image.
- On `Ω = ℝ`, the map equal to the class of `([0, 1], δ₀)` on `[0, ∞)` and to the one-point class
  elsewhere is measurable and discontinuous at `0`. So is its composition with
  `GHPSpace.toGHSpace`, the carrier: measurability, not continuity, passes to compositions.

*Needs:* 3.4, 3.7, 5.1, 5.4, 6.1; Mathlib `MeasureTheory.ProbabilityMeasure.continuous_map`,
`MeasureTheory.ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`, `Measurable.comp`, `Measurable.prodMk`,
`borel`.

### 7.2 Tightness

Prove that a set `S` of measures on `GHPSpace` is tight (Mathlib's `IsTightMeasureSet`) if and only if
the set of their images under `GHPSpace.toGHSpace` is tight (`GHPSpace.isTightMeasureSet_iff`), with
the Borel σ-algebra on `GHSpace`: `⇒` because `toGHSpace` is continuous, `⇐` because preimages of
compact sets are compact (4.1). The same holds for `RootedGHPSpace` when forgetting both root and
measure (`RootedGHPSpace.isTightMeasureSet_iff`, using 5.5). (HW, proof of Theorem 1.5, §2.4,
p. 10: "GH-tightness implies GHP-tightness", citing M, Proposition 8, p. 42.)

**Checks.**

- The Dirac laws at all classes `([0, 1], μ)`, `μ ∈ ProbabilityMeasure [0, 1]`, form a tight set: their
  `GHSpace` images are one Dirac law.
- The Dirac laws at the `n`-point spaces with all distances `1` are not tight, since their carriers
  have no convergent subsequence (4.1).

*Needs:* 4.1, 5.5, 6.1; Mathlib `MeasureTheory.IsTightMeasureSet`, `isCompact_closure_of_isTightMeasureSet`.

### 7.3 Sampled distance matrices

Define `distanceMatrix k x = (d(x_i, x_j))_{i, j < k}` and `GHPSpace.sampledDistanceLaw k p`, the law
of the distance matrix of `k` independent points with law the measure of the chosen representative
(Mathlib's `ProbabilityMeasure.pi` and `ProbabilityMeasure.map`). Prove:

- it is the same for every representative: `sampledDistanceLaw k (toGHPSpace X μ)` is the image of
  `μ^{⊗k}` under `distanceMatrix k` (`GHPSpace.sampledDistanceLaw_toGHPSpace`), since isometries
  preserve distance matrices;
- `GHPSpace.sampledDistanceLaw k` is continuous (`GHPSpace.continuous_sampledDistanceLaw`): along a
  convergent sequence realized in one compact space (3.6) the product measures converge weakly
  (Mathlib's `ProbabilityMeasure.continuous_pi`) and `distanceMatrix k` is continuous;
- for laws `P_n → P_0` on `GHPSpace`, the annealed laws converge: for every bounded continuous `g` on
  matrices, `∫ (∫ g d(sampledDistanceLaw k p)) dP_n(p) → ∫ (∫ g d(sampledDistanceLaw k p)) dP_0(p)`
  (`GHPSpace.tendsto_integral_sampledDistanceLaw`), since the inner integral is a bounded continuous
  function of `p`.

(M, §6.5, (24), Lemma 13 and Proposition 10, pp. 43–44, for the `k`-pointed spaces marked by
independent samples; GPW, Definition 2.7, p. 6, for the distance matrix distribution.)

**Checks.**

- `k = 2`, `([0, 1], Lebesgue)`: the off-diagonal entry `|U − V|` has density `2(1 − x)` on `[0, 1]`.
- `([0, 1], δ₀)` and `({0}, δ₀)` have the same sampled laws for every `k` (all matrices are `0`) and
  are at distance `1`: the sampled laws do not determine the class. They determine at most the
  support class (GPW, Proposition 2.6, p. 6, by Gromov's reconstruction theorem), which is
  OptimalTransport's subject, not restated here.
- `k = 0` and `k = 1`: the laws are the Dirac masses at the empty and at the zero matrix.

*Needs:* 2.4, 3.6, 7.1; Mathlib `MeasureTheory.ProbabilityMeasure.pi`, `MeasureTheory.ProbabilityMeasure.continuous_pi`,
`MeasureTheory.ProbabilityMeasure.map`, `BoundedContinuousFunction`.

### Dependencies

7.1 uses 3.4, 3.7, 5.1, 5.4 and 6.1 and Mathlib's weak convergence. 7.2 uses 4.1, 5.5 and 6.1 and
Mathlib's tightness. 7.3 uses 2.4, 3.6 and 7.1 and Mathlib's product measures.

## Downstream consumers

Roadmaps on random real trees use `RootedGHPSpace` as state space, 3.2, 3.7 and 5.4 for coded trees,
and Layer 7 for laws and tightness.

## Scope and ownership

This roadmap owns: compact metric probability spaces on the whole carrier and their measured
isometries (`AreMeasuredIsometric`); the cost `ghpCost` of a metric coupling and its bounds and
gluing; the unrooted and rooted Gromov–Hausdorff–Prokhorov distances (`ghpEDist`, `ghpDist`,
`rootedGHPEDist`, `rootedGHPDist`) with their metric properties; the class spaces `GHPSpace` and
`RootedGHPSpace`, their metrics, completeness, separability, Polish structure, compactness criterion
and Borel σ-algebras; the estimates of Layer 3 and their rooted forms; scaling; the comparisons of
Layer 6; tightness and sampled distance matrices of random classes.

Stated elsewhere and used here, not restated:

- correspondences, distortion and `ghDist = ½ inf distortion`: TopologicalDataAnalysis 5.4 (related
  to metric couplings in 1.4, and used in 3.5);
- metric couplings, their gluing and the Gromov–Prokhorov distance: Tau Ceti, where
  OptimalTransport §15.6 is implemented (this roadmap adds the Hausdorff term to the cost, on the
  same common ambient spaces);
- the Gromov–Hausdorff space, the Lévy–Prokhorov metric, Prokhorov's theorem and the portmanteau
  theorem: Mathlib.

Compared here, not consumed: the measured Gromov–Hausdorff convergence on the support quotient of
OptimalTransport §15.6. 6.3 writes that convergence out and relates it to convergence of classes:
the two agree for measures of full support, and neither implies the other in general. OptimalTransport
owns that convergence and the support quotient; this roadmap owns the whole-carrier classes.

Not treated here: locally compact or noncompact spaces and the pointed GHP distance for locally
finite measures (ADH, §2.3 and §5); finite measures of arbitrary mass; spaces with several marked
points or marked compact subsets (M, §6.4); the Gromov–Wasserstein distances, a different family
that compares the distance kernels of two spaces under couplings of their measures
(OptimalTransport, Layer 15); Gromov's reconstruction theorem; and all tree content (real trees,
coding by functions, continuum random trees).

## Exact supplier contracts

The suppliers are Mathlib, Tau Ceti and TopologicalDataAnalysis 5.4.
[OptimalTransport](../OptimalTransport/README.md) §15.6 is not one: its Gromov–Prokhorov distance
and metric couplings are consumed from Tau Ceti, below, and its measured Gromov–Hausdorff
convergence is compared in 6.3 (Scope and ownership).

### From Mathlib

- `Topology/MetricSpace/GromovHausdorff.lean`: `GromovHausdorff.GHSpace` (complete, second
  countable), `GromovHausdorff.toGHSpace`, `GromovHausdorff.ghDist`, `GromovHausdorff.hausdorffDist_optimal` (the optimal coupling realizes
  `GromovHausdorff.ghDist`), `GromovHausdorff.toGHSpace_eq_toGHSpace_iff_isometryEquiv`,
  `GromovHausdorff.totallyBounded` (bounded diameters and covering numbers give total boundedness).
- `Topology/MetricSpace/GromovHausdorffRealized.lean`: `GromovHausdorff.OptimalGHCoupling` (compact
  for compact `X`, `Y`), `GromovHausdorff.optimalGHInjl`, `GromovHausdorff.optimalGHInjr`, `GromovHausdorff.isometry_optimalGHInjl`,
  `GromovHausdorff.isometry_optimalGHInjr`.
- `Topology/MetricSpace/Kuratowski.lean`: `kuratowskiEmbedding`, `kuratowskiEmbedding.isometry`,
  `NonemptyCompacts.kuratowskiEmbedding`; `Topology/Sets/Compacts.lean`: `TopologicalSpace.NonemptyCompacts.map`.
- `Topology/MetricSpace/HausdorffDistance.lean`: `Metric.hausdorffEDist`, `Metric.hausdorffDist`
  (its `ENNReal.toReal`), `Metric.infDist`.
- `MeasureTheory/Measure/LevyProkhorovMetric.lean`: `MeasureTheory.levyProkhorovEDist` (measurable sets, open
  thickenings), `MeasureTheory.levyProkhorovDist`, `MeasureTheory.levyProkhorovEDist_triangle`,
  `MeasureTheory.levyProkhorovEDist_le_max_measure_univ`, `MeasureTheory.LevyProkhorov.probabilityMeasureHomeomorph` (on a
  separable space the metric induces weak convergence).
- `MeasureTheory/Measure/ProbabilityMeasure.lean`: `MeasureTheory.ProbabilityMeasure.map`, `MeasureTheory.ProbabilityMeasure.continuous_map`,
  `MeasureTheory.ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`; `FiniteMeasurePi.lean`: `MeasureTheory.ProbabilityMeasure.pi`,
  `MeasureTheory.ProbabilityMeasure.continuous_pi`; `Prokhorov.lean`: `CompactSpace (ProbabilityMeasure E)` for
  compact `E`, `isCompact_closure_of_isTightMeasureSet`; `Tight.lean`: `MeasureTheory.IsTightMeasureSet`;
  `Portmanteau.lean`: `MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto`,
  `MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`; `Support.lean`: `MeasureTheory.Measure.support`,
  `MeasureTheory.Measure.nonempty_inter_support_of_pos` (in a hereditarily Lindelöf space, a set of positive
  measure meets the support).
- `MeasureTheory/Measure/Map.lean`: `MeasureTheory.Measure.map` (along a map that is not a.e.-measurable for a
  nonzero measure it returns an arbitrary Dirac mass, hence the Borel hypothesis of `toGHPSpace`),
  `MeasureTheory.Measure.map_map`; `Typeclasses/Probability.lean`: `MeasureTheory.nonempty_of_isProbabilityMeasure`.
- `Topology/MetricSpace/Isometry.lean`: `Isometry.isometryEquivOnRange` (an isometry onto its range,
  used for the Kuratowski copies of 2.4).
- `Algebra/Order/Floor/Ring.lean`: `Int.ceil_mono`, `Int.ceil_add_le`, `Int.ceil_lt_add_one` (the
  rounding of 4.3); `Topology/UniformSpace/Cauchy.lean`: `UniformSpace.secondCountable_of_separable`.
- `MeasureTheory.MeasurePreserving`, `IsometryEquiv`, `Isometry`, `DenseRange`, `LipschitzWith`, `PolishSpace`,
  `Measurable.comp`, `Measurable.prodMk`, `borel`.

### From Tau Ceti

- `TauCeti/Topology/EMetricSpace/MetricCoupling.lean`: `TauCeti.IsMetricCoupling` (cross distances
  extending the two distances to an extended pseudometric on `X ⊕ Y`),
  `TauCeti.IsMetricCoupling.pseudoEMetricSpace` (that pseudometric, not an instance), `.of_isometry`,
  `.swap`, `.comp` (gluing along a middle space, cross distance `⨅ y, f x y + g y z`),
  `.isOpen_setOf_exists_lt` (cross thickenings are open), `.continuous`, `TauCeti.isMetricCoupling_edist`,
  `TauCeti.isMetricCoupling_top`, `TauCeti.isMetricCoupling_edist_add_edist` (gluing at a point).
- `TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovProkhorov.lean`:
  `TauCeti.gromovProkhorovEDist` (infimum over metric couplings of the Lévy–Prokhorov distance in
  the glued disjoint union), `TauCeti.gromovProkhorovEDist_le_levyProkhorovEDist_map`,
  `TauCeti.gromovProkhorovEDist_triangle`, `TauCeti.MetricMeasureSpace.gromovProkhorovEDist_supportSpace`.
- `TauCeti/MeasureTheory/Measure/LevyProkhorovMetric.lean`: `TauCeti.measure_le_of_levyProkhorovEDist_map_lt`;
  `TauCeti/MeasureTheory/OptimalTransport/Coupling.lean`: `TauCeti.IsCoupling`;
  `TauCeti/MeasureTheory/MeasurableSpace/Embedding.lean`: `MeasurableEmbedding.inl`, `.inr`.

### From TauCetiRoadmap.TopologicalDataAnalysis

Items are cited as "layer.item" of [TopologicalDataAnalysis](../TopologicalDataAnalysis/README.md).

- 5.4: `IsCorrespondence C` (`C ⊆ X × Y` projects onto both factors), `distortion C` (supremum of
  `|d(x, x') − d(y, y')|` over pairs in `C`, in `ℝ≥0∞`), and `ghDist_eq_iInf_distortion`
  (`ghDist X Y` is half the infimum of the distortions of correspondences, for compact nonempty
  spaces). `Suggested.lean` imports that roadmap's `Suggested.lean`, whose prototypes take carriers in
  `Type`.

## Prior work

This section is secondary: it records an existing formalization as a cited source and does not
specify the targets above. random-trees-lean (github.com/igor-kortchemski/random-trees-lean), tag
`v1.0.1`, commit `3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0, built against Lean 4.35.0
and a different Mathlib, formalizes most of this roadmap's unrooted and rooted theory in its own
representation: a bundled compact measured space `CompactMeasuredSpace` in a fixed universe, its
quotient `MeasuredGHSpace` in the next universe, and a real-valued distance `ghpDistance`, the
infimum of the costs over common ambient metric spaces in the universe of the carriers, where this
roadmap takes an infimum in `ℝ≥0∞` over metric couplings. All modules below are in
`BGW/MetricMeasure/`, none is an `Aux` module, and all are imported by `import BGW` through
`BGW.MetricMeasure`. Names are relative to `BGW.MetricMeasure`.

| Item | 1.0 declarations | Module |
|---|---|---|
| 1.1, 2.4 | `CompactMeasuredSpace`, `CompactMeasuredSpace.MeasuredIsometry`, `MeasuredGHSpace`, `MeasuredGHSpace.toMeasuredGHSpace_eq_iff` | `CompactMeasuredSpace`, `MeasuredGHSpace` |
| 2.1 | `ghpCosts`, `ghpDistance`, `ghpDistance_le_of_isometries` | `GromovHausdorffProkhorov` |
| 2.2 | `ghpDistance_triangle` | `GHPTriangle` |
| 2.3 | `ghpDistance_eq_zero_iff_measured_isometry` | `GHPSeparation` |
| 3.3 | `ghpDistance_le_of_approx` | `GromovHausdorffProkhorov` |
| 3.4 | `exists_finite_ghp_approximation` | `GHPFiniteApproximation` |
| 3.5 | `ghDist_le_ghpDistance` | `GHPUnderlyingGH` |
| 3.7, 5.4 (scaling, positive factors) | `MeasuredGHSpace.scale`, `MeasuredGHSpace.dist_scale_le`, `MeasuredGHSpace.continuous_scale_joint`, `RootedMeasuredGHSpace.scale`, `RootedMeasuredGHSpace.dist_scale_le`, `RootedMeasuredGHSpace.continuous_scale_joint` | `MeasuredScaling`, `RootedScaling`, `RootedScalingContinuity` |
| 4.1 | `MeasuredGHSpace.isCompact_preimage_underlyingGH` | `GHPCompactness` |
| 4.2, 4.4 | `MeasuredGHSpace.polishSpace` | `GHPCompleteness` |
| 4.3 | `MeasuredGHSpace.separableSpace` | `GHPSeparability` |
| 5.1–5.3 | `RootedCompactMeasuredSpace`, `rootedGHPDistance`, `rootedGHPDistance_triangle`, `rootedGHPDistance_eq_zero_iff_measured_isometry`, `RootedMeasuredGHSpace` | `RootedCompactMeasuredSpace`, `RootedGHP`, `RootedGHPTriangle`, `RootedGHPSeparation`, `RootedMeasuredGHSpace` |
| 5.5 | `RootedMeasuredGHSpace.polishSpace`, `RootedMeasuredGHSpace.separableSpace` | `RootedGHPCompleteness`, `RootedGHPSeparability` |
| 6.1 | `MeasuredGHSpace.lipschitzWith_underlyingGH`, `RootedMeasuredGHSpace.lipschitzWith_forgetRoot` | `GHPUnderlyingProjection`, `RootedMeasuredGHSpace` |
| 7.2 | `MeasuredGHSpace.isTightMeasureSet_map_underlyingGH_iff` | `GHPTightness` |
| 7.3 | `MeasuredGHSpace.sampledDistanceLaw`, `MeasuredGHSpace.continuous_sampledDistanceLaw` | `SampledDistanceLaw`, `SampledDistanceContinuity` |

**What this roadmap takes from the library.** The library's author is the author of this roadmap,
and the library is released under Apache-2.0.

- *Names.* Comparing final identifiers, with the root namespace ignored (`BGW.MetricMeasure` there,
  `TauCetiRoadmap.GromovHausdorffProkhorov` here), a few declarations of `Suggested.lean` share their
  name with a library declaration. They name the same notion in the corresponding namespace:
  `distanceMatrix`; `sampledDistanceLaw` and `continuous_sampledDistanceLaw` (in `GHPSpace` here, in
  `MeasuredGHSpace` there); `forgetRoot` and `lipschitzWith_forgetRoot` (in `RootedGHPSpace` here, in
  `RootedMeasuredGHSpace` there); `scale` and `dist_scale_le` (in both class spaces). The library's
  `scale` takes a factor with a proof that it is positive, where here the factor is any real and
  the theorems assume it nonnegative. Generic names such as `refl`, `symm`, `trans`, `setoid` and
  `dist_triangle` also occur in the library, for unrelated objects in other namespaces. The other
  names differ: for example `ghpEDist` and `ghpDist` here, `ghpDistance` there; `AreMeasuredIsometric`
  here, `CompactMeasuredSpace.MeasuredIsometry` there; `GHPSpace` here, `MeasuredGHSpace` there.
- *Statements.* The table lists related results in the library's representation, with real-valued
  distances, infima over common ambient spaces, and bundled spaces whose classes live in the next
  universe. The library treats positive scaling factors in 3.7 and 5.4. Its
  `ghpDistance_le_of_approx` (3.3) assumes nonempty compact Borel metric carriers, probability
  measures and `δ > 0`. The target in 3.3 allows arbitrary Borel metric carriers and measures, and
  allows `δ = 0`. The library's `exists_finite_ghp_approximation` (3.4) constructs a finite net of
  mesh less than `ε` for `ε > 0`. The target `exists_finite_ghpEDist_le` gives a measure with the
  stated bound for every supplied finite `ε`-net. The library also has
  `ghpDistance_finite_projection_le` for a supplied measurable projection of displacement at most
  `ε`. Its `separableSpace` (4.3) states `SeparableSpace`, which for a metric space is equivalent
  to `SecondCountableTopology`.
- *Code.* Every theorem of `Suggested.lean` is a `sorry` except the equivalence-relation lemmas of
  1.1 and of the two setoids, `areMeasuredIsometric_map_kuratowskiMap` (which unpacks
  `exists_isometryEquiv_kuratowskiMap`), and instances. `Suggested.lean` neither imports nor calls the
  library.
  - Proofs of the same shape: `measurePreserving_isometryEquiv_symm` is proved as the library's
    `CompactMeasuredSpace.measuredIsometry_symm` (rewrite with `Measure.map_map` along `e.symm` and
    `e`, then `simp only [Function.comp_def, symm_apply_apply, Measure.map_id']`).
    `AreMeasuredIsometric.refl` and the reflexivity proof of `RootedGHPRep.setoid` are the identity
    isometry, as in the library's `measuredIsometry_refl` (with `MeasurePreserving.id` in place of
    `Measure.map_id`). On the two class spaces, the instances `MeasurableSpace` (by `borel`),
    `BorelSpace` (by `⟨rfl⟩`) and `PolishSpace` (by `inferInstance`) have the same one-line form as
    the library's on `MeasuredGHSpace` and `RootedMeasuredGHSpace`, where `PolishSpace` is the
    theorem `polishSpace`.
  - Proofs of a different shape: the transitivity proofs, here by `MeasurePreserving.comp`, there by
    rewriting with `Measure.map_map`.
  - Definition bodies of the same form: `distanceMatrix` (`fun i j ↦ dist (x i) (x j)`, the library's
    body up to the name of the variable); `GHPSpace.sampledDistanceLaw` (the image of the `k`-fold
    `ProbabilityMeasure.pi` under `distanceMatrix k`, the library's `iidDistanceLawOn`, applied here
    to the chosen representative and there through `Quotient.lift`); `AreMeasuredIsometric` and the
    relation of `RootedGHPRep.setoid` (an `IsometryEquiv` carrying one measure to the other, and the
    root to the root; `MeasurePreserving` here, an equality of `Measure.map` there), as the library's
    `CompactMeasuredSpace.MeasuredIsometry` and `RootedCompactMeasuredSpace.MeasuredIsometry`.
  - Definition bodies of a different form: `ghpCost` gives the cost of one specified metric
    coupling. `ghpEDist` and `rootedGHPEDist` take infima in `ℝ≥0∞` over metric couplings, where
    the library takes an `sInf` of real costs over ambient spaces. `GHPSpace` and `RootedGHPSpace`
    are quotients of Kuratowski representatives in `Type`, where the library quotients a bundled
    structure. `GHPSpace.toGHSpace` (the library's `underlyingGH`), `RootedGHPSpace.forgetRoot` and
    the two `scale` maps are computed on the chosen representative. The library uses `Quotient.lift`
    or `Quotient.map`.

## References

Each article was read in the arXiv version named, and every page locator is a page number printed
in that version.

- R. Abraham, J.-F. Delmas and P. Hoscheit, *A note on the Gromov–Hausdorff–Prokhorov distance
  between (locally) compact metric measure spaces*, Electron. J. Probab. 18 (2013), paper no. 14,
  pp. 1–21; read in arXiv:1202.5464v1, https://arxiv.org/abs/1202.5464v1. (ADH)
- G. Miermont, *Tessellations of random maps of arbitrary genus*, Ann. Sci. Éc. Norm. Supér. 42
  (2009), 725–781; §6 read in arXiv:0712.3688v2, https://arxiv.org/abs/0712.3688v2. (M)
- S. N. Evans, J. Pitman and A. Winter, *Rayleigh processes, real trees, and root growth with
  re-grafting*, Probab. Theory Related Fields 134 (2006), 81–126; §2 read in arXiv:math/0402293v2,
  https://arxiv.org/abs/math/0402293v2. (EPW)
- A. Greven, P. Pfaffelhuber and A. Winter, *Convergence in distribution of random metric measure
  spaces (Λ-coalescent measure trees)*, Probab. Theory Related Fields 145 (2009), 285–322; read in
  arXiv:math/0609801v3, https://arxiv.org/abs/math/0609801v3. (GPW)
- H. He and M. Winkel, *Gromov–Hausdorff–Prokhorov convergence of vertex cut-trees of n-leaf
  Galton–Watson trees*, preprint, arXiv:1704.00044v1, https://arxiv.org/abs/1704.00044v1; read in
  that version. (HW)
- T. Duquesne and J.-F. Le Gall, *Probabilistic and fractal aspects of Lévy trees*, Probab. Theory
  Related Fields 131 (2005), 553–603; read in arXiv:math/0501079v1,
  https://arxiv.org/abs/math/0501079v1. (DLG)
