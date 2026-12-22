# Roadmap: Spatial Statistics: Infinite-Volume Gibbs Point Processes

**Summary.** This roadmap builds the theory of Gibbs point processes on the whole of `ℝ^d`,
stationary point processes whose conditional law in every bounded set, given the outside, is a
finite-volume Gibbs measure, and the statistical theory that rests on it. Its headline theorems:
- for every `ζ ≥ 0` and finite bounds `cₖ`, the probability laws whose restrictions to the cubes
  `[-k, k]^d` have relative entropies at most `cₖ` against the Poisson process of intensity `ζ`
  form a compact set for the topology of local convergence, on which the mean number of points in
  a bounded set is continuous; for a stationary law the specific entropy exists as a limit, and
  its level sets `≤ c < ∞` among stationary laws are compact;
- for a stationary law of finite intensity, the number of points per unit volume in the cubes
  `[-n, n]^d` converges almost surely and in `L¹` to the conditional intensity given the
  invariant events, and in `L¹` along scaled compact convex windows with nonempty interior; for an
  ergodic law the limit is the intensity, and sums over the points of a measurable `g ≥ 0` of the
  configuration seen from each point converge almost surely to the intensity times the Palm mean;
- for a non-degenerate, hereditary, stable, measurable, translation-invariant energy of finite
  range `R > 0`, every activity `z ≥ 0` and every `β ≥ 0`, an infinite-volume Gibbs measure exists,
  as a cluster point of the stationarised finite-volume Gibbs measures;
- for `d ≥ 1` and a non-degenerate, hereditary, measurable energy of finite range `R > 0`, every
  infinite-volume Gibbs measure satisfies the Georgii–Nguyen–Zessin equation, and for a stable
  such energy a stationary probability measure is Gibbs iff it satisfies that equation; a
  lower bound `C` on the local energy bounds the intensity by `z e^{−βC}`; the hard-core process
  at `β > 0` has intensity `z P(γ(B(0, R)) = 0) ∈ [z / (1 + z|B(0, R)|), z]`; and, for a
  translation-invariant energy, `ρ P⁰(γ(B(0, r)) = 1) = E[z e^{−β h(0, γ)}; γ(B(0, r)) = 0]`,
  which is `λ*(∅, 0) P(γ(B(0, r)) = 0)` for `r ≥ R`;
- for the stationary Poisson process of intensity `z`, percolation of the Boolean model has
  probability `0` or `1`, according as `z < z_d` or `z > z_d`; the threshold for radius `r > 0` is
  `z_d / (2r)^d`; `1 / |B(0, 1)| ≤ z_d` in every dimension, `z₁ = ∞`, and
  `z_d ≤ log 3 · max(4, 2√d)^d` for `d ≥ 2`;
- for a non-degenerate, hereditary, measurable energy of finite range `R > 0` with local energy at
  least `C` at configurations of finite energy and `β ≥ 0`, there is at most one Gibbs measure
  when `z < z_d e^{Cβ} / R^d`; the Widom–Rowlinson model with radius `R > 0` has a unique Gibbs
  measure for `z < z_d / (2R)^d` and every `β ≥ 0`, and for `d ≥ 2` and `z = β` large two Gibbs
  measures with different intensities;
- for `d ≥ 1`, an ergodic Gibbs measure of a non-degenerate, hereditary, measurable,
  translation-invariant energy of finite range with parameters `θ* = (z*, β*)` in a compact
  `D ⊆ (0, ∞) × [0, ∞)`, almost surely finite local energy at the origin, the stated moment bounds
  and identifiability, every minimiser over `D` of the Takacs–Fiksel criterion, and of the
  pseudolikelihood criterion when `P(h(0, γ) = h(0, ∅)) < 1`, converges almost surely to `θ*`.

The roadmap is a multi-source synthesis of Dereudre's lectures on Gibbs point processes, the
second volume of Daley and Vere-Jones, Georgii's monograph on Gibbs measures, Møller and
Waagepetersen, and the accounts of continuum percolation in Chiu, Stoyan, Kendall and Mecke and
in Calka's chapter of the same lecture volume as Dereudre; its layers are organised by
dependency, not by any one source. Headlines that restate a source result cite a theorem,
definition, section or equation number with its printed page; corollaries and adaptations carry a
proof route.

The nearest roadmaps are these:
- [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) supplies the carrier
  of configurations with its σ-algebra and the restriction of point measures, Poisson processes
  with the Mecke formula, their images and
  superpositions, the translation action, the ergodicity of the stationary Poisson process (§7.4)
  and the stationary Palm probability with the refined Campbell theorem and Slivnyak's theorem
  (Layer 8).
- [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md) supplies finite
  configurations with their conversions to and from point measures, the Poisson reference law,
  the energies with the Gibbs weight and its `β = 0` convention, the finite-volume Gibbs measure,
  its Georgii–Nguyen–Zessin and DLR equations, the area-interaction density and the
  pseudolikelihood; this roadmap glues the finite-volume theory into infinite volume.
- [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  §4.2 supplies the pointwise ergodic theorem for tempered Følner averages of a measure-preserving
  action of a locally compact group, and
  [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §2.5 the Følner mean ergodic
  theorem; Layer 2 specialises them to the translations of point processes.
- [BernoulliPercolation](../BernoulliPercolation/README.md) §6.3 supplies Peierls's argument on
  `ℤ²`, which bounds the percolation threshold of the Boolean model from above.
- [GibbsMeasuresAndTheIsingModel](../GibbsMeasuresAndTheIsingModel/README.md) owns Gibbs measures of
  lattice spin systems, with Dobrushin's uniqueness criterion (§3.1), and
  [GibbsSpecificationsGeneralSpinAndPseudolikelihood][gsgsp] owns lattice specifications with a
  general spin space, their topology of local convergence (§2.1) and the lattice pseudolikelihood
  (Layer 5). Both are lattice theories; this roadmap consumes nothing from them (Scope and
  ownership).

`Suggested.lean` states the headlines that carry a Lean name, each with every conclusion the
README attaches to it; it is not an exhaustive acceptance test, and the other headlines are
targets of the same standing, stated in prose.

Suggested home: `TauCeti/Probability/PointProcess/Gibbs/` for Layers 1, 3, 5 and 6,
`TauCeti/Probability/PointProcess/Ergodic/` for Layer 2 and
`TauCeti/Probability/PointProcess/Percolation/` for Layer 4.

## How to read the build

Each layer has numbered subsections; each subsection lists its targets as bold headlines with
their Lean names, a locator or a proof route, and Checks, which are sanity checks of the key
definitions and theorems.

Layer 1 fixes the vocabulary on laws of point processes on `ℝ^d`: the finite configuration of a
point measure in a window, the topology of local convergence and the relative entropies on cubes.
Layer 2 is the ergodic theory of stationary point processes and needs only the suppliers. Layer 3
builds infinite-volume Gibbs measures on Layer 1: the entropy bound of 3.3 bounds the cube entropies
of the stationarised finite-volume Gibbs measures uniformly, the compactness of 1.3 gives a cluster
point, and the finite range makes every cluster point satisfy the DLR equation. Layer 4 is the
percolation theory of the Poisson Boolean model and needs only SpatialPointProcessFoundations and
BernoulliPercolation. Layer 5 combines Layers 3 and 4: the threshold of Layer 4 controls uniqueness,
and the Widom–Rowlinson phase transition uses 1.3 and 3.3 for its two limits and Layer 4 for the
percolation of a dominated random-cluster process. Layer 6 combines the Georgii–Nguyen–Zessin
equation of 3.4 with the ergodic theorems of Layer 2.

The layers are in build order: each needs only earlier layers and the suppliers.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.InfiniteVolumeGibbsPointProcesses`. The names are chosen not to
  clash in TauCeti with those of the spatial statistics family: the topology of local convergence
  on laws of point processes is `lawLocalConvergence`, because the lattice topology of local
  convergence of GibbsSpecificationsGeneralSpinAndPseudolikelihood (§2.1) has the plain name.
- **Space and configurations.** Space is `E d`, Euclidean `ℝ^d`, with Lebesgue measure. A
  configuration is a `PointMeasure (E d)` of SpatialPointProcessFoundations §1.1, a locally finite
  integer-valued measure, with the Borel σ-algebra of the vague topology; a law of a point process
  is a `Measure (PointMeasure (E d))`. The finite configuration of the atoms of a measure `μ` in a
  set `Δ` is `localConfig μ Δ`, a finite set of the carrier of FiniteGibbsPointProcesses (empty
  when there are infinitely many atoms, which does not happen for a bounded `Δ`); in the whole
  space it is the `PointMeasure.toFinset` of FiniteGibbsPointProcesses §1.1, and conversely that
  section's `PointMeasure.ofFinset x` is the sum of the Dirac masses at the points of `x`.
  `localConfig` is stated on `Measure (E d)`, not on point measures, because the local energies
  of 3.1 and the contrasts of 6.1 apply it to the measures `γ − δ_ξ` and to translates.
- **Finite configurations.** `Finset (E d)` carries the scoped instance `configMeasurableSpace`
  of FiniteGibbsPointProcesses §1.1, the σ-algebra final for every map from tuples to their sets
  of points; Mathlib's global `Finset.instMeasurableSpace` is a different, coarser σ-algebra and is
  not used (FiniteGibbsPointProcesses, Conventions).
- **Test functions.** The DLR equation, the Georgii–Nguyen–Zessin equation and the estimators take
  test functions of the underlying `Measure (E d)`, measurable for Mathlib's σ-algebra on measures;
  the coercion from point measures is measurable, since the Borel σ-algebra of the vague topology is
  generated by the counts of relatively compact Borel sets (SpatialPointProcessFoundations §1.2).
  The configuration with the point `ξ` removed is the measure difference `γ - δ_ξ`, and the
  configuration seen from `ξ` is its image under `· - ξ`.
- **Translation and stationarity.** Translation is the action `x +ᵥ γ = γ.map (· - x)` of
  SpatialPointProcessFoundations §7.1, which moves a point at `x` to the origin. Stationarity of
  a law is Mathlib's `VAddInvariantMeasure`, which is the stationarity of the identity process
  in the sense of SpatialPointProcessFoundations §7.1; ergodicity is Mathlib's `ErgodicVAdd`,
  and the invariant events form `translationInvariants d`. The intensity of a law is
  `lawIntensity P`, the mean number of points in the unit cube `unitCube d = [0, 1)^d`, which is
  the `intensityDensity` of the identity process (SpatialPointProcessFoundations §7.2). The
  stationary Palm probability is the `palmProbability` of SpatialPointProcessFoundations §8.1,
  which carries a point at the origin.
- **Windows.** `cube d n` is `[-n, n]^d`, closed; balls are closed.
- **Energies.** An energy is `H : Finset (E d) → WithTop ℝ`, non-degenerate, hereditary, stable
  and measurable in the sense of FiniteGibbsPointProcesses §5.1 (Dereudre, Definition 5.1,
  p. 185). The local energy `localEnergy H x ξ` is `H(x ∪ {ξ}) − H(x)` with `∞ − ∞ = 0`
  (Dereudre, Definition 5.4, p. 192); as in FiniteGibbsPointProcesses, the configuration
  comes first and the point second. The local energy of a point in an infinite configuration,
  `infLocalEnergy H R μ ξ`, is computed from the atoms of `μ` in the closed ball of radius `R`
  around `ξ`. Finite range `R` (`IsFiniteRange H R`) says that at every configuration of finite
  energy the local energy of a point depends only on the points within distance `R` of it; for a
  hereditary energy this gives Dereudre's form, Definition 5.7, p. 198, in which the energy of a
  bounded set depends only on its closed `R`-thickening (3.1). Adaptation: Dereudre does not
  restrict to configurations of finite energy, and with `∞ − ∞ = 0` his condition fails for every
  hard core, whose local energy is `0` at a configuration of infinite energy and `∞` at a
  subconfiguration with a point within `R` (3.1).
- **Gibbs weight and `β = 0`.** The weight `e^{−βH}` is FiniteGibbsPointProcesses'
  `gibbsWeight`, which is `1` everywhere at `β = 0`, and `boltzmann β e` is the same convention
  for a single local energy. So for `d ≥ 1` at `β = 0` the only infinite-volume Gibbs measure is
  the Poisson process of intensity `z`, for every energy, hard-core energies included (on `E 0`
  it is the law of the Dimension paragraph below); the hard-core results
  of 3.4 assume `β > 0`. Dereudre's text uses `e^{−0·∞} = 0`, which makes `β` irrelevant for a
  hard core.
- **Infinite-volume Gibbs measures.** `IsInfiniteGibbs P z β R H` says that `P` is a stationary
  probability measure that satisfies, on every bounded measurable `Δ` of positive volume, the
  DLR equation in integrated form: for every measurable test function `F ≥ 0`, `E F(γ)` is the
  `P`-mean of the average of `F` over the configurations `y ∪ γ_{Δᶜ}`, with `y` drawn from the
  Poisson law on `Δ` with density proportional to FiniteGibbsPointProcesses' `dlrWeight`, given
  the points of `γ` in the closed `R`-thickening of `Δ`. Integrals are in `ℝ≥0∞` and `0 / 0 = 0`,
  so the equation with `F = 1` forces the normalisation to be in `(0, ∞)` almost surely. This is
  Dereudre's Definition 5.8, (5.18)–(5.19), p. 199, with the stationarity of `P` and the finite
  range of `H` built in. It is the continuum analogue of the integrated DLR condition in the
  Conventions of [GibbsMeasuresAndTheIsingModel](../GibbsMeasuresAndTheIsingModel/README.md),
  which is stated for lattice spin systems; nothing is consumed from there.
- **Activity `z = 0`.** The activity is any `z ≥ 0`. At `z = 0` the DLR weight vanishes on
  nonempty inner configurations, the only infinite-volume Gibbs measure is the law `δ_∅` of the
  empty configuration, and every theorem of Layers 3, 5 and 6 holds there with both sides `0` or
  trivially; only the entropy bound of 3.3 is stated for `z > 0`, as in its source.
- **Dimension.** Every statement that rests on the Georgii–Nguyen–Zessin equation or on the
  coupling of 5.1 assumes `d ≥ 1`. On `E 0`, a single point, Lebesgue measure is a unit point mass
  and the Poisson reference law of finite sets forgets multiplicities: for `H = 0` and `z = 0.1`
  the Gibbs measure puts a point at the origin with probability
  `(e − 1)z / (1 + (e − 1)z) = 0.1466`, above `z`, so the intensity bound of 3.4 fails there, and
  above the probability `1 − e^{−z} = 0.0952` of the dominating Poisson law of 5.1, so the
  coupling of 5.1 fails too. Uniqueness (5.2) needs no dimension hypothesis: on `E 0` the DLR
  equation on the whole space determines the law, and `z₀ = ∞`.
- **Percolation threshold.** `criticalIntensity d` is the infimum, in `ℝ≥0∞`, of the
  intensities at which the stationary Poisson process percolates with positive probability with
  balls of radius `1/2`; `criticalIntensityAt d r` is the same for radius `r`. It is `∞` when no
  intensity percolates.
- **Parameters of estimators.** The parameter `θ = (z, β)` ranges over a compact
  `D ⊆ (0, ∞) × [0, ∞)` of `ℝ × ℝ`; contrasts are real-valued and use Bochner integrals over
  bounded windows, made integrable by the stated moment hypotheses.
- **Locators** are to the editions in [References](#references), with printed page numbers.
  Møller and Waagepetersen's monograph is cited by number only.

## Layer 1: configurations, local convergence and specific entropy

### 1.1 Configurations in a window

*Needs:* SpatialPointProcessFoundations §§1.1–1.3, 2.1, 7.1–7.2; FiniteGibbsPointProcesses §1.1.

- `localConfig μ Δ`, `cube d n` and `lawIntensity P` (Conventions); `cube d n` is the closed cube
  `[-n, n]^d`, of volume `(2n)^d`, and `lawIntensity P = ∫⁻ γ(unitCube d) dP`.
- **Measurability** (`measurable_localConfig`): for a measurable `Δ`, the map `γ ↦ localConfig γ Δ`
  from point measures into finite configurations is measurable. Proof route: the number of atoms
  of `γ` in a measurable set is measurable (SpatialPointProcessFoundations §1.2); the set of `γ`
  with finitely many atoms in `Δ` is measurable, since a point measure has finitely many atoms in a
  set exactly when its restriction to the set has finite mass; on it, by the universal property of
  the final σ-algebra of FiniteGibbsPointProcesses §1.1, it suffices to enumerate the atoms in `Δ`
  measurably, through a countable family of dyadic cells refining `Δ`.

**Checks.**

- `localConfig`: for `μ = 2 δ_a` with `a ∈ Δ`, `localConfig μ Δ = {a}`; the finite configuration
  forgets multiplicities, which the simplicity of 3.2 makes harmless for Gibbs measures.
- `localConfig`: `localConfig (PointMeasure.ofFinset x) Δ` is the set of the points of `x` in `Δ`,
  and `localConfig γ univ` is `PointMeasure.toFinset γ` for every point measure `γ`.
- `localConfig`, negative control for reading masses instead of atoms: for `d ≥ 1`, Lebesgue
  measure on `Δ = [0, 1]^d` gives `localConfig = ∅`, though `μ(Δ) = 1` (on `E 0` it is the unit
  point mass at the origin and `localConfig = {0}`).
- `cube`: `cube d n` has volume `(2n)^d`, which is `4` at `d = 2`, `n = 1`.
- `cube`: `cube d 0 = {0}` has volume `0` for `d ≥ 1`, so the count ratios of 2.1 at `n = 0` are
  `0 / 0`, read as `0` in `ℝ`; the entropy ratio of 1.3 at `n = 0` is `0 / 0 = 0` in `ℝ≥0∞` when
  `cubeEntropy ζ P 0 = 0`, as for every stationary law, and `∞ / 0 = ∞` for a law with an atom at
  the origin with positive probability, which does not affect the upper limit.
- `cube`, negative control for the side length: the side is `2n`, not `n`; a cube `[0, n]^d` would
  give volume `n^d` and the tempering constant of 2.1 would change.
- `cube`: on `E 0`, a single point, `cube 0 n` is the whole space, of volume `1`, for every `n`.
- `lawIntensity`: it is the `intensityDensity` of the identity process on `unitCube d`
  (SpatialPointProcessFoundations §7.2), by Mathlib's `Measure.bind_apply`; no probability
  hypothesis is needed.
- `lawIntensity`: the stationary Poisson process of intensity `λ` has `lawIntensity = λ`, and `δ_∅`
  has `0`.
- `lawIntensity`, negative control for stationarity: for the non-stationary law `δ_{δ_x}` of one
  point at `x` it is `1` for `x ∈ [0, 1)^d` and `0` otherwise; it is the mean number of points per
  unit volume only for stationary laws.

### 1.2 The topology of local convergence

*Needs:* 1.1; SpatialPointProcessFoundations §1.2.

- `IsLocalBounded F`: `F` is bounded, measurable and depends only on the configuration in some
  bounded measurable set. `lawLocalConvergence d` is the coarsest topology on laws of point
  processes for which `P ↦ ∫ F dP` is continuous for every such `F`. Dereudre, Definition 5.6,
  p. 195; Georgii, Definition (4.2), p. 59, for random fields, where the cylinder events play the
  role of the local functions. It is a definition, not an instance, since the weak topology of
  Mathlib's probability measures is a different topology. The lattice topology of local
  convergence of GibbsSpecificationsGeneralSpinAndPseudolikelihood (§2.1) is a different object on
  a different space, with a different name (Conventions).

**Checks.**

- `IsLocalBounded`: `γ ↦ 1{γ(Δ) ≥ k}` and `γ ↦ min(γ(Δ), M)` for a bounded measurable `Δ` are
  bounded local functions.
- `IsLocalBounded`, negative controls: `γ ↦ γ(Δ)` is local and not bounded; `γ ↦ 1{γ(ℝ^d) = ∞}`
  is bounded and measurable and not local, since changing `γ` outside any bounded set changes it.
- `IsLocalBounded`: the constant `1` is local, with `Δ = ∅`, so `P ↦ ∫ 1 dP = (P univ).toReal` is
  continuous and the probability measures, where it is `1`, form a closed set; `P ↦ P univ` in
  `ℝ≥0∞` is not continuous: a bounded local `F` is integrable against `∞ · δ_∅` only when
  `F(∅) = 0`, so every such `F` has Bochner integral `0` against it, and this measure of total mass
  `∞` lies in every neighbourhood of the zero measure.
- `lawLocalConvergence`: `γ ↦ 1{γ(Δ) ≥ k}` is not continuous for the vague topology, so the topology
  of local convergence is strictly finer than the weak topology on laws (Dereudre's remark after
  Definition 5.6, p. 195).
- `lawLocalConvergence`: the Poisson processes of intensity `t` converge locally to `δ_∅` as
  `t → 0`: for `F` local on `Δ` and bounded by `M`, `|∫ F dπ^t − F(∅)| ≤ 2M(1 − e^{−t|Δ|})`.
- `lawLocalConvergence`, negative control for the entropy bound of 1.3: the laws `Pₙ` that put mass
  `1/n` on `n²` independent uniform points in `[0, 1]^d` and the rest on `∅` converge locally to
  `δ_∅`, while `E_{Pₙ} γ([0, 1]^d) = n` does not converge to `0`; their relative entropies on a
  cube containing `[0, 1]^d` grow like `2n log n`, so no bound `cₖ` holds along the sequence.

### 1.3 Relative entropy on cubes and specific entropy

*Needs:* 1.1–1.2; SpatialPointProcessFoundations §§1.2–1.3; FiniteGibbsPointProcesses §§1.1–1.2;
Mathlib's `klDiv`.

- `cubeEntropy ζ P n`, the relative entropy `I(P_{Λ_n} | π^ζ_{Λ_n})` on the cube
  `Λ_n = [-n, n]^d`, where `P_{Λ_n}` is the law of the restriction `PointMeasure.restrict` of `γ`
  to `Λ_n` (SpatialPointProcessFoundations §1.3, measurable by §1.2, since the counts of the
  restriction are counts of `γ`), `π^ζ_Λ` is the image of `poissonConfigLaw (ζ • volume) Λ` under
  `PointMeasure.ofFinset`, both laws on `PointMeasure (E d)` (for `d ≥ 1` the reference law is
  the law of the Poisson process of intensity `ζ` restricted to `Λ`, by the bridge of
  FiniteGibbsPointProcesses §1.2), and `I` is Mathlib's `klDiv`;
  `specificEntropy ζ P`, the upper limit of `cubeEntropy ζ P n / |Λ_n|`. Dereudre, (5.13),
  p. 195, and Georgii, (15.8), p. 312, the relative entropy on the σ-algebra of a window. The
  reference law is carried by simple point measures, so a finite `cubeEntropy ζ P n` makes the
  restriction of `γ` to `Λ_n` simple `P`-almost surely, and finite cube entropies on every cube
  make `P` carried by simple configurations. `measurableSet_cube`, a supporting step
  proved in `Suggested.lean`, supplies the measurability of the cube.
- **Compactness under cube-entropy bounds** (`isCompact_setOf_cubeEntropy_le`): for `ζ ≥ 0` and
  `cₖ < ∞` for every `k`, the set of probability measures `P` with `cubeEntropy ζ P k ≤ cₖ` for
  every `k` is compact for the topology of local convergence. Georgii, Definition (4.6) and
  Proposition (4.9), p. 61, and step 3 of the proof of Proposition (15.14), p. 316; Dereudre,
  Lemma 5.1, (5.15), p. 196, in sequential form. Proof route: any law, through its restrictions to
  the unit cells `k + [0, 1)^d`, is a random field on `ℤ^d` whose spin space is
  `PointMeasure (E d)`, the restrictions to the unit cell, standard Borel by
  SpatialPointProcessFoundations §1.2 (a closed subspace of a Polish space); the entropy inequality
  `P(A) ≤ (I(P_Λ | π_Λ) + log 2) / log(1 + 1/π_Λ(A))` bounds the laws in the set uniformly in terms
  of the Poisson law on each cube, which is local equicontinuity (Georgii, (4.6)); Georgii's (4.9)
  gives relative compactness, the cluster points are carried by locally finite configurations
  because the bounds also control the counts with their multiplicities (the entropy inequality
  below with `g = t γ(Λ_k)`), and the set is closed because each `cubeEntropy ζ · k` is lower
  semicontinuous (by the variational formula it is a supremum of `P ↦ ∫ g(γ|_{Λ_k}) dP` minus a
  constant over bounded measurable `g`, and `γ ↦ g(γ|_{Λ_k})` is a bounded local function) and the
  probability measures form a closed set (1.2).
- **Continuity of mean counts** (`continuousOn_lintegral_count`): for `ζ ≥ 0`, `cₖ < ∞` and a
  bounded measurable `Δ`, the map `P ↦ E γ(Δ)` is continuous for the topology of local convergence
  on the same set. Dereudre states this for functions bounded by `A(1 + #γ_Δ)`, p. 213, and refers
  to Georgii–Zessin. Proof route: the entropy inequality `∫ g dQ ≤ I(Q | π) + log ∫ e^g dπ` with
  `g = t γ(Δ)` and the bound `cubeEntropy ζ P k ≤ cₖ` for a cube `Λ_k ⊇ Δ` make `γ(Δ)` uniformly
  integrable on the set; the truncation `min(γ(Δ), M)` is a bounded local function.
- **Existence of the limit** (`tendsto_specificEntropy`): for every `ζ ≥ 0` and every stationary
  probability measure, `cubeEntropy ζ P n / |Λ_n|` converges to `specificEntropy ζ P`, which is the
  supremum of the ratios over the cubes `Λ_{n+1}`. Georgii, Theorem (15.12), p. 314, and Definition
  (15.13), p. 315, for lattice random fields: there the entropy of a law in a cube is minus its
  relative entropy, and Theorem (15.12) gives the specific entropy as the limit and the infimum of
  the normalised entropies, so the specific relative entropy here is the supremum; Dereudre, p. 196.
  Proof route: the lattice reduction above, with a priori measure the Poisson law of the unit cube;
  the cube `[-n, n]^d` is a lattice cube up to a boundary of Lebesgue measure zero, which a
  stationary law does not charge, and the product of the Poisson laws of the cells is the Poisson
  law of the union. If the intensity is infinite, the mean count `E γ(Λ_n)`, multiplicities
  included, is infinite for `n ≥ 1`, the entropy inequality with `g = γ(Λ_n)` makes every ratio with
  `n ≥ 1` infinite, and both sides are `∞`.
- **Compact level sets** (`isCompact_specificEntropy_le`): for `ζ ≥ 0` and `c < ∞`, the set of
  stationary probability measures with `specificEntropy ζ P ≤ c` is compact for the topology of
  local convergence. Dereudre, Proposition 5.8, p. 196, which states sequential compactness;
  Georgii, Proposition (15.14), p. 315, for a standard Borel spin space. Proof route: by the
  supremum form of `tendsto_specificEntropy` the set lies in the set of
  `isCompact_setOf_cubeEntropy_le` with `cₖ = c |Λ_k|` (at `k = 0` and `d ≥ 1` a stationary law
  has no atom at the origin almost surely, so `cubeEntropy ζ P 0 = 0`; on `E 0` every cube is the
  whole space, of volume `1`, and `cubeEntropy ζ P k = specificEntropy ζ P ≤ c`); it is closed
  there, since stationarity is a closed condition for the topology of local convergence and the
  specific entropy is a supremum of lower semicontinuous functions on stationary laws.

**Checks.**

- `cubeEntropy`: for `d ≥ 1` the Poisson process of intensity `ζ` has `cubeEntropy ζ P n = 0`.
- `cubeEntropy`: for `d ≥ 1` the Poisson process of intensity `t` has
  `cubeEntropy ζ P n = (t log(t/ζ) − t + ζ)(2n)^d`.
- `cubeEntropy`: the law `δ_∅` has `cubeEntropy ζ δ_∅ n = ζ (2n)^d`, the value `−log π^ζ(∅)`.
- `cubeEntropy`, negative control for the reference intensity: at `ζ = 0` the reference law is
  `δ_∅`, and the Poisson process of intensity `t > 0` has `cubeEntropy 0 P n = ∞` for `n ≥ 1`.
- `cubeEntropy`, negative control for multiplicities: for `d ≥ 1` and `U` uniform in `[0, 1]^d`,
  the law of `2 δ_U` has `cubeEntropy ζ P k = ∞` for `k ≥ 1`, since the reference law is carried
  by simple point measures. The entropy of the law of the set of atoms `localConfig γ Λ_k` would
  be finite and the same for every `m δ_U`, and these laws, which have no cluster point, would all
  lie in one set of `isCompact_setOf_cubeEntropy_le`.
- `cubeEntropy` on `E 0`: the reference law puts mass `e^{−ζ}` on the empty configuration and
  `1 − e^{−ζ}` on a single point at the origin, since finite sets forget multiplicities; so for
  `ζ > 0` the Poisson process of intensity `ζ`, which has multiple points there, has
  `cubeEntropy ζ P n = ∞` (Conventions, Dimension).
- `specificEntropy`: for `d ≥ 1` the Poisson process of intensity `ζ` has specific entropy `0`.
- `specificEntropy`: for `d ≥ 1` the Poisson process of intensity `t` has specific entropy
  `t log(t/ζ) − t + ζ`; at `t = 3`, `ζ = 1` this is `1.29584`.
- `specificEntropy`: `δ_∅` has specific entropy `ζ`; it is the local limit of the Poisson processes
  of intensity `t → 0`, whose specific entropies tend to `ζ`, as the closedness of the level sets
  requires.
- `specificEntropy`, negative control for the normalisation by `|Λ_n|`: without it the Poisson
  process of intensity `t ≠ ζ` would have entropies growing like `(2n)^d` and no finite limit.
- Negative control for `cₖ < ∞`: without a bound on every cube the set contains the Poisson
  processes of intensity `t`, `t → ∞`, which have no cluster point, since their mean counts in the
  unit cube are unbounded and `P(γ(unitCube d) ≤ M) → 0` for every `M`.

## Layer 2: ergodic theorems for stationary point processes

### 2.1 Window averages over cubes

*Needs:* 1.1; SpatialPointProcessFoundations §§1.2, 7.1; GeometryOfNumbersAndQuadraticArithmetic
§4.2.

- `translationInvariants d`, the σ-algebra of measurable sets invariant under every translation
  (an infimum of Mathlib's `MeasurableSpace.invariants`).
- **Ergodic theorem for counts** (`tendsto_count_div_volume_cube`): for a stationary probability
  measure `P` of finite intensity, `γ([-n, n]^d) / (2n)^d` converges `P`-almost surely and in
  `L¹(P)` to `E[γ([0, 1)^d) | translationInvariants d]`. Daley and Vere-Jones, Theorem 12.2.IV,
  (12.2.12), p. 199. Proof route: the cubes `[-n, n]^d`, `n ≥ 1`, form a tempered Følner sequence
  in `ℝ^d` with constant `2^d`, since for nested symmetric cubes the union of the differences
  `Aₖ − Aₙ`, `k < n`, lies in `[-2n, 2n]^d`; the pointwise theorem of
  GeometryOfNumbersAndQuadraticArithmetic §4.2 then gives almost sure convergence of the averages
  `|Λ_n|⁻¹ ∫_{Λ_n} f(x +ᵥ γ) dx` for every integrable `f`. Its hypotheses are met: the cubes are
  compact, `PointMeasure (E d)` is standard Borel (SpatialPointProcessFoundations §1.2), and the
  translation action is jointly measurable (§7.1) and, a step proved here, jointly continuous for
  the vague topology, since `∫ f d(x +ᵥ γ) = ∫ f(· − x) dγ` and a compactly supported continuous
  `f` is uniformly continuous. For counts apply it to
  `f(γ) = ∫ g dγ` with a continuous `g ≥ 0` of integral `1` supported in a ball of radius `ε`,
  and sandwich `γ(Λ_n)` between the averages over `Λ_{n−ε}` and `Λ_{n+ε}` (Daley and
  Vere-Jones, proof of Theorem 12.2.IV, pp. 199–200). Convergence in `L¹` follows from the
  almost sure convergence and the uniform integrability of the averages, whose means are fixed
  by stationarity.

**Checks.**

- Stationary Poisson process of intensity `λ`: `γ([-n, n]^d)` is Poisson with mean
  `λ(2n)^d`, and the ratio has variance `λ / (2n)^d → 0`.
- Negative control for ergodicity: the mixture of the Poisson processes of intensities `1` and
  `3` with weights `1/2` is stationary, and the limit is `1` or `3` according to the component,
  not the intensity `2`; the conditional expectation given the invariant events is the
  component intensity.
- The tempering constant: `|[-2n, 2n]^d| / |[-n, n]^d| = 2^d`, which is `2, 4, 8` for
  `d = 1, 2, 3`.
- `translationInvariants`: the events `{γ(ℝ^d) = ∞}` and `{γ = 0}` are invariant, and for the
  mixture above so is the event that the count ratio along the cubes tends to `1`, which separates
  the two components.
- `translationInvariants`, negative control: `{γ([0, 1)^d) = 0}` is not invariant; for the
  Poisson process of intensity `1` it has probability `e^{−1}`, strictly between `0` and `1`, which
  ergodicity forbids for an invariant event.
- `translationInvariants`: on `E 0` every event is invariant, since the only translation is the
  identity.

### 2.2 The ergodic case

*Needs:* 2.1; Mathlib's `ErgodicVAdd`.

- **Ergodic limit** (`tendsto_count_div_volume_of_ergodic`): if moreover `P` is ergodic, the
  limit in 2.1 is the intensity `lawIntensity P`, almost surely and in `L¹`. Daley and
  Vere-Jones, Corollary 12.2.V(a), (12.2.13), p. 201. Proof route: under ergodicity the
  conditional expectation given the invariant σ-algebra is the mean.

**Checks.**

- The stationary Poisson process on `ℝ^d`, `d ≥ 1`, is ergodic (SpatialPointProcessFoundations
  §7.4: it is mixing), so the Poisson count ratio converges to `λ`.
- Negative control: the randomly shifted lattice `ℤ^d + U`, `U` uniform in `[0, 1)^d`, is
  ergodic with ratio exactly `1` on integer cubes; the superposition of two independent copies
  is stationary and not ergodic (the offset between the two copies modulo `ℤ^d` is
  invariant), and its count ratio still
  converges to `2`, so convergence to the intensity does not characterise ergodicity.

### 2.3 Convex windows

*Needs:* 2.1; ClassicalErgodicTheory §2.5; GeometryOfNumbersAndQuadraticArithmetic §4.2.

- **Mean ergodic theorem for convex windows** (`tendsto_count_div_volume`): for a stationary
  probability measure of finite intensity, a compact convex `W` with nonempty interior and
  scales `a_n → ∞`, `γ(a_n W) / |a_n W|` converges in `L¹` to the same conditional
  expectation. Daley and Vere-Jones, Proposition 12.2.II(b), (12.2.7), p. 197, and Theorem
  12.2.IV, p. 199, for convex averaging sequences, which are nested. Proof route: `a_n W`
  contains a cube of side `c a_n` for some `c > 0` and its boundary has volume `o(a_n^d)`, so it
  is up to `o(a_n^d)` a union of unit lattice cells; the cell counts form a stationary
  `ℤ^d`-process, to which the Følner mean ergodic theorem of ClassicalErgodicTheory §2.5 applies
  in `L²` after truncation, hence in `L¹`. The limit it gives is `E[f | I^ℤ]` for
  `f(γ) = γ([0, 1)^d)` and the σ-algebra `I^ℤ` of events invariant under the integer translations,
  which is larger than `translationInvariants d`; along the integer cubes `[-n, n)^d` the
  `ℤ^d`-averages of `f` are the count ratios of 2.1, so `E[f | I^ℤ]` and the limit
  `E[f | translationInvariants d]` of 2.1 are `L¹`-limits of the same sequence and agree almost
  surely.
- **Pointwise theorem for increasing scales** (`ae_tendsto_count_smul_div`): if moreover
  `0 ∈ interior W` and `a_n` is increasing, the convergence also holds almost surely. Daley and
  Vere-Jones, Theorem 12.2.IV, p. 199, and Proposition 12.2.II(a), (12.2.6), p. 196. Proof
  route: the windows `a_n W` are nested, and `W − W ⊆ (2D/ε) W` for balls `B(0, ε) ⊆ W ⊆ B(0, D)`,
  so they form a tempered Følner sequence with constant `(2D/ε)^d`; then as in 2.1.

**Checks.**

- `W` the unit ball in `ℝ²` and `a_n = n`: `|a_n W| = π n²`, and the Poisson count ratio has
  variance `λ / (π n²)`.
- Negative control for nonempty interior: a segment in `ℝ²` has `|a_n W| = 0`, and the ratio is
  `0 / 0`, read as `0`, for every `n`.

### 2.4 Palm sums

*Needs:* 2.1–2.2; SpatialPointProcessFoundations §§8.1–8.3.

- **Ergodic theorem for Palm sums** (`tendsto_palmSum_div_volume`): for an ergodic stationary
  probability measure of finite intensity `ρ` and a measurable `g ≥ 0` of configurations,
  `|Λ_n|⁻¹ ∫_{Λ_n} g(x +ᵥ γ) γ(dx)` converges almost surely to `ρ E⁰ g`, where `E⁰` is the mean
  under `palmProbability`. Daley and Vere-Jones, Proposition 13.4.I, (13.4.2a), p. 318, and
  Corollary 12.2.V(b), (12.2.14), p. 201. Proof route: 2.1 applied to
  `f(γ) = ∫ g(x +ᵥ γ) h(x) γ(dx)` for a continuous `h ≥ 0` of integral `1` near the origin, with the
  refined Campbell theorem of SpatialPointProcessFoundations §8.2 identifying `E f = ρ E⁰ g`; the
  sandwich of 2.1 for bounded `g` and monotone truncation for unbounded `g`. At `ρ = 0` the
  process is almost surely empty and both sides are `0` (the Palm probability is then the zero
  measure, `∞ · 0 = 0`).

**Checks.**

- `g = 1` gives back 2.2.
- Stationary Poisson process: by Slivnyak's theorem (SpatialPointProcessFoundations §8.3) `E⁰ g` is
  the mean of `g` at the Poisson process with a point added at `0`; for `g(μ) = 1{μ(B(0, r)) = 1}`
  the limit is `λ e^{−λ|B(0, r)|}`, the intensity of isolated points.

## Layer 3: infinite-volume Gibbs measures

### 3.1 Local energies and finite range

*Needs:* 1.1; FiniteGibbsPointProcesses §§5.1–5.3.

- `localEnergy H x ξ`, `boltzmann β e`, `infLocalEnergy H R μ ξ`, `IsFiniteRange H R` and
  `IsTranslationInvariant H` (Conventions). Dereudre, Definitions 5.3–5.4, pp. 190–192, and
  Definition 5.7, p. 198.
- **The DLR weight is local** (`dlrWeight_filter_cthickening`): for a hereditary energy of finite
  range `R`, any `z` and `β`, an inner configuration `y ⊆ Δ` and an outer configuration `x` with
  finite energy outside `Δ`, `dlrWeight z β H Δ y x` depends on `x` only through its points in the
  closed `R`-thickening of `Δ`. Dereudre, Definition 5.7 and the pairwise example, p. 198. Proof
  route: add the points of `y` one at a time; while the configuration has finite energy, each step
  multiplies the weight by `z e^{−β h}` for a local energy that depends, by `IsFiniteRange H R`,
  only on the points within `R` of the added point, which lie in the thickening; the first step to
  infinite energy is detected in the same way, and the energy stays infinite under further
  additions by heredity.

**Checks.**

- A pairwise energy with potential supported in `[0, R]`, with values in `(−∞, ∞]`, has finite
  range `R`; the
  Widom–Rowlinson energy has range `2R` (5.3), not `R`: for two points at distance `1.5R` the
  balls of radius `R` overlap and the local energy of the second point is
  `|B(0, R)| − |B(0, R) ∩ B(1.5R e₁, R)|`, which is less than `|B(0, R)|`.
- `localEnergy`, negative control for the order of the difference: `localEnergy H x ξ = 0` for
  `ξ ∈ x`, as in Dereudre's Definition 5.4, since `insert ξ x = x`; the reading
  `H(x) − H(x ∖ {ξ})` would give the cost of the existing point instead.
- `gibbsIntensity z β H x ξ = z · boltzmann β (localEnergy H x ξ)` for `H x ≠ ⊤`, the link with
  the conditional intensity of FiniteGibbsPointProcesses §5.2.
- `localEnergy`: for `H x = ⊤` it is `0` by the convention `∞ − ∞ = 0`, whatever `H (insert ξ x)`.
- `boltzmann`: `boltzmann β e = e^{−βe}` for finite `e`; at `β = 1`, `e = log 2` it is `1/2`.
- `boltzmann`: `boltzmann β ⊤` is `0` for `β ≠ 0`.
- `boltzmann`: `boltzmann 0 ⊤ = 1`.
- `boltzmann`, negative control for the `β = 0` convention: with `e^{−0·∞} = 0` the Poisson
  process would not satisfy the DLR equation of the hard core at `β = 0`, and the Conventions'
  statement that for `d ≥ 1` the Poisson process is the only Gibbs measure at `β = 0` would fail.
- `infLocalEnergy`: for `μ = PointMeasure.ofFinset x` and `ξ ∉ x`, it is
  `localEnergy H (x ∩ B(ξ, R)) ξ`, which is `localEnergy H x ξ` when `H` has finite range `R`.
- `infLocalEnergy`, negative control for the radius: for the Widom–Rowlinson energy computed with
  radius `R` instead of its range `2R`, a neighbour at distance `1.5R` is missed and the value
  `|B(0, R)|` replaces the true `|B(0, R)| − |B(0, R) ∩ B(1.5R e₁, R)|`.
- `infLocalEnergy`: on the empty measure it is `localEnergy H ∅ ξ = H({ξ}) − H(∅)`.
- `IsFiniteRange`, negative control: `H(x) = (#x)²` has local energy `2 #x + 1` at an added point,
  which depends on all points, so it has no finite range.
- `IsFiniteRange`: every energy has finite range `R` for `R` at least its true range, so range is
  an upper bound; the zero energy has every range, including negative ones.
- `IsFiniteRange`, negative control for the restriction to configurations of finite energy: for
  the hard core of 3.4 in `ℝ` with `R > 0`, `ξ = 0` and `x = {R/2, 10R, 10.5R}`, `H x = ∞` and the
  local energy is `0` by `∞ − ∞ = 0`, while at the points of `x` within `R` of `ξ`, `{R/2}`, it is
  `∞`; without the restriction no hard core would have finite range.
- `IsTranslationInvariant`: pairwise energies `∑ φ(|ξ − η|)`, the hard core and the
  Widom–Rowlinson energy are translation invariant.
- `IsTranslationInvariant`, negative control: `H(x) = ∞ · 1{0 ∈ x}` is hereditary, non-degenerate
  and of finite range, and not translation invariant; it is the counterexample of 3.5.
- `IsTranslationInvariant`: `H(x) = #x` is translation invariant, with constant local energy `1`.

### 3.2 Infinite-volume Gibbs measures

*Needs:* 1.1, 3.1; FiniteGibbsPointProcesses §§1.2, 5.3.

- `IsInfiniteGibbs P z β R H` (Conventions). Dereudre, Definition 5.8, (5.18)–(5.19), p. 199.
- **Simplicity** (`ae_isSimple_of_isInfiniteGibbs`): an infinite-volume Gibbs measure is carried
  by simple configurations, in the sense of `PointMeasure.IsSimple` of
  SpatialPointProcessFoundations §1.1. Proof route: apply the DLR equation on a bounded `Δ` to the
  indicator of a multiple point in `Δ`; the right side vanishes because `y ∪ γ_{Δᶜ}` has no
  multiple point in `Δ`; cover `ℝ^d` by countably many cubes.

**Checks.**

- At `β = 0` the DLR weight is `z^{#y}`, and for `d ≥ 1` the only infinite-volume Gibbs measure
  is the Poisson process of intensity `z`, for every `H` (Conventions).
- Negative control for `d ≥ 1` in the previous Check: on `E 0` with `H = 0` and `z = 0.1`, the
  Poisson process of intensity `z` has a multiple point with probability
  `1 − e^{−z} − z e^{−z} = 0.0047`, so it is not simple and not Gibbs; the Gibbs measure puts a
  single point at the origin with probability `(e − 1)z / (1 + (e − 1)z) = 0.1466`.
- Negative control: for `d ≥ 1`, `δ_∅` is stationary but not Gibbs for `H = 0` and `z > 0`: with
  `F = 1{γ(Δ) = 0}` the left side is `1` and the right side is `e^{−z|Δ|}`, the Poisson
  probability of no point in `Δ`.
- At `z = 0` the DLR weight is `1{y = ∅}`, and `δ_∅` is the only infinite-volume Gibbs measure.

### 3.3 Existence

*Needs:* 1.2–1.3, 3.1–3.2; FiniteGibbsPointProcesses §§1.1, 5.1, 5.3; SpatialPointProcessFoundations
§7.1.

- `stationarisedGibbs z β H n`: the finite-volume Gibbs measure on `[-n, n]^d` of
  FiniteGibbsPointProcesses §5.1, as a point measure, translated by a uniform point of the cube.
  Dereudre, (5.14), p. 196.
- **Entropy bound** (`klDiv_gibbsLaw_le`): for a non-degenerate measurable energy with
  `H(x) ≥ A #x`, `z > 0`, `β ≥ 0` and a window `Λ` of finite volume, with `ζ = z e^{−βA}`,
  `I(P^{z,β}_Λ | π^ζ_Λ) ≤ ζ|Λ| + β H(∅)`. Dereudre, p. 197, whose final display reads
  `λ(Λ_n)(ζ + βH(∅))`; the bound here is the one his computation gives, and it implies his for
  `|Λ| ≥ 1`. Proof route: `log` of the density is `−βH + #x log(z/ζ) + (ζ − 1)|Λ| − log Z`;
  stability bounds the first two terms by `0`, and `Z ≥ e^{−|Λ|} e^{−βH(∅)}` from the empty
  configuration.
- **Tightness** (`exists_mapClusterPt_stationarisedGibbs`): for a non-degenerate, hereditary,
  stable, measurable energy, any `z ≥ 0` and `β ≥ 0`, the stationarised Gibbs measures have a
  cluster point for the topology of local convergence. Dereudre, Proposition 5.9 and Lemma 5.1,
  (5.15), p. 196. Proof route: the stationarised measures are not stationary, so the compactness
  of the stationary level sets does not apply; the route goes through
  `isCompact_setOf_cubeEntropy_le` instead. For a fixed cube `Λ_k` the stationarised measure is the
  average over `u ∈ Λ_n` of the translated Gibbs measures; by the convexity of relative entropy in
  integral form (the chain rule for the joint law of `u` and the configuration against the product
  of the uniform law and the reference law, then data processing to the configuration) its cube
  entropy on `Λ_k` is at most the average of those of the translates, and by superadditivity
  of relative entropy over disjoint cells (the Poisson reference law is a product over cells) the
  average over `u` of the entropy on `Λ_k − u` is at most `|Λ_k| / |Λ_n|` times the entropy bound
  on `Λ_n`, plus `ζ|Λ_k|` for the part of `Λ_k − u` outside `Λ_n`, which the translate leaves empty;
  the entropy bound on `Λ_n` passes to the point-measure laws because `PointMeasure.ofFinset` has
  the measurable left inverse `PointMeasure.toFinset` on finite simple point measures
  (FiniteGibbsPointProcesses §1.1), so data processing holds in both directions.
  With the entropy bound `ζ|Λ_n| + β H(∅)⁺` this gives
  `cubeEntropy ζ (stationarisedGibbs z β H n) k ≤ cₖ` for `n ≥ 1`, with `cₖ` a multiple of
  `|Λ_k|` depending only on `ζ`, `β` and `H(∅)`, not on `n` (Dereudre, (5.15)); for `z = 0` every
  stationarised measure with `n ≥ 1` is `δ_∅`. A sequence in a compact set has a
  cluster point (Mathlib's `MapClusterPt`, `IsCompact.exists_mapClusterPt`).
- **Cluster points are Gibbs** (`isInfiniteGibbs_of_mapClusterPt`): if moreover `H` is
  translation invariant and of finite range `R > 0`, every cluster point is an infinite-volume
  Gibbs measure. Dereudre, Theorem 5.1, p. 200. Proof route: the cluster point lies in the closed
  set of `isCompact_setOf_cubeEntropy_le`, so it is a probability measure. It is stationary: the
  stationarised measure translated by `v` is the average over `Λ_n + v` instead of `Λ_n`, which
  changes `∫ F` for a bounded local `F` by at most `2 sup|F| |Λ_n △ (Λ_n + v)| / |Λ_n| → 0`, and
  translation is continuous for the topology of local convergence on local functions. For the
  DLR equation, for a bounded local `F` the right side on `Δ` is, by 3.1, a local function of the
  configuration in the `R`-thickening of `Δ`; it is bounded because the normalisation is at least
  `e^{−|Δ|}` times the weight of `∅`; the finite-volume DLR equation of FiniteGibbsPointProcesses
  §5.3 holds on `Δ` for the translated Gibbs measures whose window contains the thickening, which
  are all but a fraction `O(|∂Λ_n| / |Λ_n|)` of them; and the DLR equation for bounded local `F`
  extends to measurable `F ≥ 0` by a monotone class argument.
- **Existence** (no Lean name): under the same hypotheses an infinite-volume Gibbs measure exists
  for all `z ≥ 0`, `β ≥ 0`. Dereudre, Theorem 5.1, p. 200. Proof route: a cluster point from
  `exists_mapClusterPt_stationarisedGibbs`, which is Gibbs by `isInfiniteGibbs_of_mapClusterPt`.

**Checks.**

- `H = 0`, `d ≥ 1`: `P^{z,0}_Λ` is the Poisson law of intensity `z`, `A = 0`, `ζ = z`, and the
  relative entropy is `0 ≤ z|Λ|`.
- `H(x) = 0.4 #x + 0.3 #x(#x − 1)/2` with `z = 3`, `β = 0.7`, `|Λ| = 2`: the relative entropy
  is `0.48656` against the bound `ζ|Λ| = 4.53470`, `ζ = 3 e^{−0.28}`; with `H(∅) = 0.5` added the
  entropy is unchanged and the bound is `4.88470`.
- Negative control for the choice of `ζ`: with the same energy and `ζ = 0.01`, the relative
  entropy is `10.5118`, above `ζ|Λ| = 0.02`; the bound needs `ζ ≥ z e^{−βA}`.
- `stationarisedGibbs`: for `H = 0` it is the average over `u ∈ Λ_n` of the Poisson process of
  intensity `z` on `u + Λ_n`, empty outside; its intensity on `[0, 1)^d` is `z` times the mean
  volume of `[0, 1)^d ∩ (Λ_n + u)`, which is `z (1 − O(1/n))`.
- `stationarisedGibbs`: for `n ≥ 1` it is a probability measure, the uniform average of
  probability measures; at `n = 0` and `d ≥ 1` the cube `{0}` has volume `0` and the definition
  gives the zero measure, which does not affect cluster points along `atTop`.
- `stationarisedGibbs`, negative control for stationarity: it is not stationary for any `n`; for
  `H = 0` the probability that the unit cube at `(2n + 1) e₁` holds a point is `0`, since the
  translates `Λ_n − u`, `u ∈ Λ_n`, cover only `[−2n, 2n]^d`, while at the
  origin it is close to `1 − e^{−z}`. This is why tightness goes through cube entropies rather than
  the specific entropy.

### 3.4 The Georgii–Nguyen–Zessin equation and the hard-core process

*Needs:* 1.1, 3.1–3.2; FiniteGibbsPointProcesses §§5.2–5.3; SpatialPointProcessFoundations §5.3.

- **GNZ equation** (`gnz_of_isInfiniteGibbs`): for `d ≥ 1`, a non-degenerate, hereditary,
  measurable energy of finite range `R > 0`, `z ≥ 0` and `β ≥ 0`, every infinite-volume Gibbs
  measure `P` satisfies, for every measurable `f : E d → Measure (E d) → ℝ≥0∞`,
  `E ∑_{ξ ∈ γ} f(ξ, γ − δ_ξ) = z E ∫ f(ξ, γ) e^{−β h(ξ, γ)} dξ`, where the sum is the integral
  against `γ`, with multiplicity, and `h(ξ, γ) = infLocalEnergy H R γ ξ`. Dereudre, Theorem 5.2,
  (5.22), p. 201, the "only if" part, whose proof on p. 202 does not use stability. Proof route:
  Dereudre's. It suffices to take `f` local, `f(ξ, γ) = 1_Δ(ξ) f(ξ, γ_Δ)` for a bounded `Δ`,
  and to exhaust `ℝ^d` by cubes with monotone convergence. On `Δ` the DLR equation replaces `P` by
  the DLR law given the outside, whose density against the Poisson law of `Δ` is `dlrWeight` over
  a normalisation in `(0, ∞)` almost surely (Conventions); the Mecke formula of the Poisson law of
  `Δ` (SpatialPointProcessFoundations §5.3), applied to that density, gives the equation, with
  `h(ξ, γ)` read from the points within `R` of `ξ` by 3.1. The equation with
  `f(ξ, μ) = 1{μ{ξ} ≥ 1}` gives simplicity, since `γ{ξ} = 0` for Lebesgue-almost every `ξ`.
- **GNZ characterisation** (`isInfiniteGibbs_iff_gnz`): if moreover `H` is stable, a stationary
  probability measure `P` is an infinite-volume Gibbs measure iff it satisfies the equation of
  `gnz_of_isInfiniteGibbs`. Dereudre, Theorem 5.2, (5.22), p. 201, for `z > 0` and an energy
  function in the sense of his Definition 5.1, p. 185, which includes stability. Dereudre states
  the equivalence for an arbitrary probability measure, while his Definition 5.8 includes
  stationarity, which the equation does not express; the equivalence is between the equation and
  the DLR equations, so the stationarity of `P` is a hypothesis here. Proof route: the forward
  direction is `gnz_of_isInfiniteGibbs`. For the converse at `z = 0`, the equation with
  `f(ξ, μ) = 1{ξ ∈ [0, 1)^d}` gives `E γ([0, 1)^d) = 0`, so `P = δ_∅`, the Gibbs measure at
  `z = 0` (Conventions). For `z > 0`, Dereudre's: the equation for `ψ(γ_{Δᶜ}) f(ξ, γ)`, with `f`
  local on a bounded `Δ` and `ψ ≥ 0`, says that for `P`-almost every outer configuration the
  conditional law on `Δ` satisfies the finite-volume equation with the Papangelou intensity
  `z e^{−β h(ξ, y ∪ c)}`, `c` the outer points in the `R`-thickening of `Δ`. For `β > 0` the
  outer configurations of infinite energy are `P`-null: on a bounded `Δ'`, with `c'` the outer
  points near `Δ'`, the converse argument of FiniteGibbsPointProcesses §5.2 makes the conditional
  density against the Poisson law of `Δ'` equal to `g(∅) ∏ᵢ z e^{−β h(yᵢ, {y₁, …, yᵢ₋₁} ∪ c')}`
  for almost every `y`, in any order of its points; if `y` contains a finite `x` with `H(x) = ∞`
  at distance more than `R` from the complement of `Δ'`, list the points of `x` first: the first
  step to infinite energy has local energy `∞` by `IsFiniteRange`, and its factor is `0`. So
  almost surely no such `x` exists, and letting `Δ'` grow gives finite energy on every bounded set;
  on the complementary null set the Papangelou intensity of the equation and that of the
  conditional energy below may differ, which does not affect the equation. At `β = 0` both
  intensities are `z` and the DLR law is the Poisson law on `Δ`, for every `c`. For `c` of finite
  energy the conditional energy `y ↦ H(y ∪ c) − A #c`, with `A` the stability constant of `H`, is
  non-degenerate, hereditary, measurable and stable with the same `A`, and it has the same
  Papangelou intensity and Gibbs law as `y ↦ H(y ∪ c) − H(c)`; the finite-volume
  Georgii–Nguyen–Zessin characterisation of FiniteGibbsPointProcesses §5.2 then identifies the
  conditional law as the DLR law, which is the DLR equation on `Δ`. lean-MSSS has a proof of the
  finite-volume formula without `sorry` (Prior formalization).
- **Intensity bound** (`lawIntensity_le_of_localEnergy_ge`): for an infinite-volume Gibbs
  measure of an energy as in `gnz_of_isInfiniteGibbs` whose local energy is at least `C` at every
  configuration of finite energy, `ρ ≤ z e^{−βC}`. Proof route: the equation with
  `f(ξ, μ) = 1{ξ ∈ [0, 1)^d}`; the configurations of infinite local energy carry no mass under a
  Gibbs measure for `β > 0` and the factor is `1` at `β = 0`.
- `hardCoreEnergy R`, which is `0` when distinct points are more than `R` apart and `∞`
  otherwise (the pairwise energy of `φ = ∞ · 1_{[0, R]}`).
- **Hard-core intensity** (`hardCore_intensity`): for `β > 0` and an infinite-volume Gibbs
  measure of the hard-core energy, `ρ = z P(γ(B(0, R)) = 0)` and
  `z / (1 + z |B(0, R)|) ≤ ρ ≤ z`. Dereudre, Proposition 5.10, (5.23), pp. 202–203. Proof route:
  the GNZ equation with `f(ξ, μ) = 1{ξ ∈ [0, 1)^d}` and `h(ξ, γ) = ∞ · 1{γ(B(ξ, R)) ≥ 1}`, then
  `P(γ(B(0, R)) = 0) ≥ 1 − E γ(B(0, R)) = 1 − ρ|B(0, R)|`.

**Checks.**

- One-dimensional hard rods (Tonks gas), where the gaps minus `R` are exponential with rate
  `a = ρ / (1 − ρR)` and `z = a e^{aR}`: at `z = 2`, `R = 1`, `ρ = 0.460220` and
  `z P(γ([−1, 1]) = 0) = 0.460220`, inside the bounds `0.4 ≤ ρ ≤ 2`.
- Hard rods at `z = 10`, `R = 0.5`: `ρ = 1.140423`, above the lower bound `0.909091`.
- Negative control for `β > 0`: for `d ≥ 1` at `β = 0` the Gibbs measure is the Poisson process
  of intensity `z`, with `ρ = z`, and `ρ = z P(γ(B(0, R)) = 0) = z e^{−z|B(0, R)|}` fails.
- The local energy of the hard core is `≥ 0` at configurations of finite energy, so the
  intensity bound gives `ρ ≤ z` at every `β ≥ 0`.
- `hardCoreEnergy`: it is `0` on `∅` and on one point.
- `hardCoreEnergy`: on two points at distance `d₀` it is `0` for `d₀ > R` and `∞` for `d₀ ≤ R`, so
  the exclusion is closed and touching at distance exactly `R` is forbidden.
- `hardCoreEnergy`: it has finite range `R`: at a configuration `x` of finite energy and `ξ ∉ x`,
  the local energy is `∞` if a point of `x` lies within `R` of `ξ` and `0` otherwise, at `x` and at
  its points within `R` of `ξ` alike.
- `hardCoreEnergy`: it is hereditary, translation invariant, and stable with `A = 0`.
- `hardCoreEnergy`: for `β > 0`, `z^{#x} gibbsWeight β (hardCoreEnergy R) x` is the Strauss
  density of FiniteGibbsPointProcesses §4.1 with activity `z` and interaction parameter `0`
  (`0⁰ = 1`), which is `z^{#x}` when no two points are within distance `R` and `0` otherwise.
- `hardCoreEnergy`, negative control for a strict exclusion: with `R ≤ dist` in place of
  `R < dist`, two points at distance `R` would be allowed; the identity `ρ = z P(γ(B(0, R)) = 0)`
  uses the closed ball and needs the closed exclusion.

### 3.5 The `J`-function of a stationary Gibbs process

*Needs:* 3.1–3.2, 3.4; SpatialPointProcessFoundations §§8.1–8.2.

The `J`-function `J(r) = (1 − G(r)) / (1 − F(r))`, with `F` the empty-space function and `G` the
nearest-neighbour distance function, is a summary statistic of point pattern analysis that this
roadmap does not define. Here it is stated in the product form
`ρ (1 − G(r)) = E[λ*(γ, 0); γ(B(0, r)) = 0]`, where `1 − G(r)` is the Palm probability that the
closed ball `B(0, r)` holds only the point at the origin and `λ*(γ, 0) = z e^{−β h(0, γ)}`.

- **Conditional-intensity form** (`jFunction_gibbs`): for `d ≥ 1` and an infinite-volume Gibbs
  measure of a non-degenerate, hereditary, measurable, translation-invariant energy of finite range
  `R > 0`, `β ≥ 0`, of intensity
  `ρ ∈ (0, ∞)`, and `r ≥ 0`, `ρ P⁰(γ(B(0, r)) = 1) = E[z e^{−β h(0, γ)}; γ(B(0, r)) = 0]`; so for
  `F(r) < 1`, `J(r) = E[λ*(γ, 0) | γ(B(0, r)) = 0] / ρ`. Møller and Waagepetersen, Proposition
  6.3, (6.33)–(6.34). Proof route: the refined Campbell theorem of
  SpatialPointProcessFoundations §8.2 turns `ρ P⁰(·)` into
  `E ∫_{[0, 1)^d} 1{(γ − δ_ξ)(B(ξ, r)) = 0} γ(dξ)`, and the GNZ equation of 3.4 turns this into
  `z E ∫_{[0, 1)^d} 1{γ(B(ξ, r)) = 0} e^{−β h(ξ, γ)} dξ`; translation invariance of `H` makes
  `h(ξ, γ) = h(0, τ_ξ γ)`, and stationarity of `P` the right side.
- **Constancy beyond the range** (`jFunction_gibbs_of_range_le`): for `r ≥ R`,
  `ρ P⁰(γ(B(0, r)) = 1) = λ*(∅, 0) P(γ(B(0, r)) = 0)`, with `λ*(∅, 0)` the
  `gibbsIntensity z β H ∅ 0` of FiniteGibbsPointProcesses; so `J(r) = λ*(∅, 0) / ρ` wherever
  `F(r) < 1`. Møller and Waagepetersen, Proposition 6.3, (6.35). Proof route: on
  `γ(B(0, r)) = 0` the configuration in `B(0, R)` is empty, and `h(0, γ) = h(0, ∅)`.

**Checks.**

- Poisson process (`H = 0`): `P⁰` is the Poisson law with a point added at `0`, both sides are
  `ρ e^{−ρ|B(0, r)|}`, and `J = 1`.
- Hard rods with `z = 2`, `R = 1` (3.4): for `r = 1, 1.5, 3` the two sides are
  `0.460220, 0.196193, 0.015200`, and `J(r) = z / ρ = 4.345751` for every `r ≥ R`.
- Negative control for `r ≥ 0`: for `r < 0` the ball is empty, the left side is `0` and the
  right side is `E[λ*(γ, 0)] = ρ` by the GNZ equation.
- Negative control for translation invariance: `H(x) = ∞ · 1{0 ∈ x}` is non-degenerate,
  hereditary, measurable and of finite range, and for `β > 0` the Poisson process of intensity `z`
  is a Gibbs measure for it (it has no point at the origin almost surely). Its intensity is `z`
  and `ρ P⁰(γ(B(0, r)) = 1) = z e^{−z|B(0, r)|}`, while `h(0, γ) = ∞` everywhere, so both right
  sides are `0`.

## Layer 4: percolation of the Poisson Boolean model

### 4.1 The threshold and the zero-one law

*Needs:* SpatialPointProcessFoundations §§1.2, 5.1, 6.1, 7.4.

- `Percolates r γ`: there is an infinite sequence of distinct atoms of `γ` with consecutive
  distances at most `2r`. For a locally finite `γ` this is the same as an unbounded connected
  component of the union of the closed balls `B(x, r)`, `x ∈ γ` (König's lemma for the locally
  finite intersection graph), Dereudre's formulation before Proposition 5.13, p. 206.
  `criticalIntensityAt d r` and `criticalIntensity d` (Conventions).
- **Measurability** (`measurableSet_percolates`): the event of percolation is measurable.
  Proof route: it is the intersection over `m` of the events that some chain of `m` distinct
  atoms starts in a fixed bounded set, unioned over countably many bounded sets; each is a
  countable combination of events on dyadic cells.
- **Zero-one law and the two phases** (`poisson_percolates_zero_one`): for the stationary
  Poisson process of intensity `z`, percolation has probability `0` or `1`; it is `0` for
  `z < z_d` and `1` for `z > z_d`. Dereudre, Proposition 5.13, p. 206; Chiu, Stoyan, Kendall and
  Mecke, §3.3.4, p. 92; Calka, §1.5.2, p. 36, reports Hall's critical intensity, below which all
  components are bounded. Proof route: percolation is a
  translation-invariant event and, for `d ≥ 1`, the stationary Poisson process is ergodic
  (SpatialPointProcessFoundations §7.4); for `d = 0` there is no infinite chain of distinct
  points. Monotonicity in `z` comes from the superposition of independent Poisson processes
  (SpatialPointProcessFoundations §6.1), since adding points preserves percolation.
- **Scaling** (`criticalIntensityAt_eq`): for `r > 0` the threshold for radius `r` is
  `z_d / (2r)^d`. Dereudre, after Proposition 5.13, p. 206. Proof route: the image of the
  Poisson process of intensity `z` under `x ↦ 2r x` is the Poisson process of intensity
  `z / (2r)^d` (SpatialPointProcessFoundations §6.1, the mapping theorem), and it maps chains with
  steps `≤ 1` to chains with steps `≤ 2r`.

**Checks.**

- `z₂ = 1.4363` and `z₃ = 0.6530` from the simulated critical reduced intensities `1.1281` and
  `0.3419` of Chiu, Stoyan, Kendall and Mecke, (3.110), p. 92, which use grains of volume `1`:
  `z_d = η_c / |B(0, 1/2)|`. Dereudre gives `z₂ ≈ 1.4`, p. 206.
- Scaling at `d = 2`, `r = 1`: the threshold is `z₂ / 4 = 0.3591`.
- `Percolates`: the lattice `ℤ^d`, `d ≥ 1`, as a point measure percolates for `r = 1/2`, with
  steps of length `1 = 2r`.
- `Percolates`: the lattice `ℤ^d` does not percolate for `r < 1/2`, since distinct lattice points
  are at distance at least `1 > 2r`.
- `Percolates`: a finite configuration never percolates, since an injective sequence needs
  infinitely many atoms.
- `Percolates`, negative control for distinct atoms: two atoms at distance `≤ 2r` give an
  infinite alternating sequence with steps `≤ 2r`, which is excluded only because it is not
  injective.
- `criticalIntensityAt`: on `E 0` no configuration percolates, so `criticalIntensity 0 = ∞`.
- `criticalIntensityAt`: for `r = 0` the steps must have length `0`, impossible for distinct
  atoms, so `criticalIntensityAt d 0 = ∞`.
- `criticalIntensityAt`, negative control for `r > 0` in the scaling law: for `r = −1/2`, `d = 2`
  the threshold is `∞` (no step has negative length), while `z₂ / (2r)^2 = z₂ = 1.4363`.
- `criticalIntensity`: `z₁ = ∞` (4.2), and the simulated values `z₂ = 1.4363`, `z₃ = 0.6530`
  above.

### 4.2 Bounds on the threshold

*Needs:* 4.1; SpatialPointProcessFoundations §§5.1–5.3; BernoulliPercolation §6.3.

- **Branching bound** (`inv_volume_ball_le_criticalIntensity`): `z_d ≥ 1 / |B(0, 1)|`. Proof route:
  by the multivariate Mecke formula (SpatialPointProcessFoundations §5.3), the expected number of
  chains of `n + 1` distinct atoms with steps `≤ 1` starting in `[0, 1)^d` is `z (z |B(0, 1)|)^n`,
  which tends to `0` for `z |B(0, 1)| < 1`; so no chain is infinite.
- **Positivity** (no Lean name): `z_d > 0` in every dimension. Dereudre, Proposition
  5.13, p. 206, for `d ≥ 2`; from the branching bound.
- **The line** (`criticalIntensity_one`): `z₁ = ∞`. Proof route: for every `z`, almost surely
  there are gaps longer than `1` arbitrarily far out on both sides, since the intervals
  `(2k, 2k + 2)`, `k ∈ ℤ`, are disjoint and each is empty with probability `e^{−2z}` by the void
  probabilities of SpatialPointProcessFoundations §5.2, independently by §5.1, so the second
  Borel–Cantelli lemma applies on each side; an infinite injective chain with steps `≤ 1` has
  atoms beyond every bound on one side and would have to cross such a gap.
- **Comparison with bond percolation** (`criticalIntensity_le`): for `d ≥ 2`,
  `z_d ≤ log 3 · max(4, 2√d)^d`. Proof route: place the square lattice of spacing `1/2` in a
  coordinate plane, and declare an edge open when the Poisson process has a point in the half-open
  cube `m + [−s/2, s/2)^d` of side `s = min(1/4, 1/(2√d))` centred at its midpoint `m`. These
  cubes are disjoint, so the edges are open independently with probability `p = 1 − e^{−z s^d}`;
  two points in the cubes of adjacent edges are at distance at most `1/2 + s√d ≤ 1`; so an
  infinite open path gives an infinite chain.
  Peierls's argument, BernoulliPercolation §6.3, gives an infinite open path with positive
  probability for `p > 2/3`, that is for `z s^d > log 3`.
- **Finiteness** (no Lean name): `z_d < ∞` for `d ≥ 2`. Dereudre, Proposition
  5.13, p. 206; from the comparison.

**Checks.**

- `d = 2`: `1 / π = 0.3183 ≤ z₂ = 1.4363 ≤ 16 log 3 = 17.578`; `d = 3`:
  `3 / (4π) = 0.2387 ≤ z₃ = 0.6530 ≤ 64 log 3 = 70.311`.
- The geometry of the comparison: `1/2 + s√d` is `0.8536, 0.9330, 1` for `d = 2, 3, 4`, and
  `s ≤ 1/4` keeps the half-open cubes of perpendicular adjacent edges, whose midpoints are `1/4`
  apart in the maximum norm, disjoint.
- Negative control for half-open cubes: for `d ≤ 4`, `s = 1/4`, and in the plane the closed
  cubes at the midpoints `(1/4, 0)` and `(1/2, 1/4)` share the corner `(3/8, 1/8)`; the
  half-open cubes `[1/8, 3/8) × [−1/8, 1/8)` and `[3/8, 5/8) × [1/8, 3/8)` are disjoint.
- Negative control for the factor `2` between radius and step: a branching count with steps
  `≤ 1/2` for balls of radius `1/2` would give `z_d ≥ 2^d / |B(0, 1)|`, which is
  `1.273 < 1.4363` at `d = 2` but `1.910 > 0.6530` at `d = 3`, against the simulated value.

## Layer 5: uniqueness and the Widom–Rowlinson phase transition

### 5.1 Stochastic domination

*Needs:* 3.1; FiniteGibbsPointProcesses §§1.2, 5.3; StochasticOrders §2.2.

- **Domination by a Poisson process** (`exists_coupling_subset_poisson`): for `d ≥ 1`, a hereditary
  measurable energy whose local energy is at least `C` at every configuration of finite energy,
  `β ≥ 0`, a bounded measurable `Δ` and an outer configuration `c` outside `Δ` of finite energy,
  there is a coupling of the DLR law on `Δ` given `c` (the law with density proportional to
  `dlrWeight` against the Poisson law of `Δ`) and the Poisson law of intensity `z e^{−βC}` on
  `Δ` carried by pairs `(x, y)` with `x ⊆ y`. Dereudre, Lemma 5.2, p. 207, with the proof in
  Georgii and Küneth. No stability is assumed: adding the points of an inner configuration `w` one
  at a time, heredity and the bound on the local energy give `H(w ∪ c) − H(c) ≥ C #w`, so the DLR
  normalisation is finite and the conditional energy is stable. Proof route: the conditional
  intensity of the DLR law is at most `z e^{−βC}`; couple the two spatial birth-and-death processes
  with these birth rates and unit death rates on `Δ`, or construct the coupling cell by cell on a
  fine grid as in the proof of Dereudre's Lemma 5.3, pp. 207–208, and pass to the limit with the
  ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien, StochasticOrders §2.2, on
  `PointMeasure (E d)` (Polish by SpatialPointProcessFoundations §1.2) with the order of measures,
  whose graph is closed for the vague topology, through `PointMeasure.ofFinset`; for simple finite
  point measures it is the inclusion of configurations.
- **Domination of a Poisson process** (no Lean name): if instead the local energy is at most `C'`
  at every configuration of finite energy, the DLR law on `Δ` given `c` dominates the Poisson law
  of intensity `z e^{−βC'}`: there is a coupling carried by pairs `(x, y)` with `y ⊆ x`. Proof
  route: the same construction with the inequality between the conditional intensities reversed
  (Georgii and Küneth). Dereudre uses this form for the random-cluster process of 5.3, p. 213.

**Checks.**

- `H = 0`, `C = 0`: both laws are the Poisson law of intensity `z`, and the diagonal coupling
  works.
- Negative control for the quantifier "finite energy": for `H(x) = c #x` plus a hard core,
  `c > 0`, the local energy at a configuration of finite energy is `c` or `∞`, so `C = c` and the
  dominating intensity is `z e^{−βc}`; at a configuration of infinite energy the convention
  `∞ − ∞ = 0` gives `0`, which would force `C ≤ 0` if such configurations were included.

### 5.2 Uniqueness by disagreement percolation

*Needs:* 3.2, 4.1–4.2, 5.1.

- **Uniqueness** (`isInfiniteGibbs_unique`): for a non-degenerate, hereditary, measurable energy
  of finite range `R > 0` whose local energy is at least `C` at every configuration of finite
  energy, `β ≥ 0` and `z < z_d e^{Cβ} / R^d`, any two infinite-volume Gibbs measures
  coincide. Dereudre, Theorem 5.4, pp. 206–207, with (5.31)–(5.32), pp. 208–209. Translation
  invariance of `H` is not needed. Proof route: Dereudre's. Choose `R' > R` with
  `z e^{−Cβ} R'^d < z_d`. The disagreement coupling (Dereudre, Lemma 5.3, p. 207) builds, on a
  large `Δ`, the DLR laws for two outer configurations below one Poisson process of intensity
  `z e^{−Cβ}`, equal on the clusters of the Boolean model of radius `R'/2` that stay inside
  `Δ` at distance `R'/2` from the boundary; for a local event on `Δ₀` the two measures differ by
  at most the probability that a cluster joins `Δ₀` to the outside, which tends to `0` by
  4.1–4.2 at intensity below the threshold for radius `R'/2`.

**Checks.**

- `d = 1`: `z₁ = ∞`, so a finite-range energy with local energy bounded below has at most one
  Gibbs measure at every `z` and `β`, and exactly one when it is also stable and translation
  invariant (3.3).
- Negative control for existence: on `ℝ` the energy `H(x) = ∑_{ξ ∈ x} arctan ξ` is
  non-degenerate, hereditary, measurable, of every range `R > 0` and has local energy at least
  `−π/2`, but at `z > 0`, `β > 0` the DLR equations force the Poisson process of the
  non-constant intensity `z e^{−β arctan ξ}`, which is not stationary, so it has no
  infinite-volume Gibbs measure; 5.2 asserts uniqueness, not existence.
- Hard core with `R = 1` in `ℝ²` (`C = 0`): uniqueness for `z < z₂ = 1.4363` at every `β`.

### 5.3 The Widom–Rowlinson model

*Needs:* 1.3, 3.1–3.3, 4.1, 5.1–5.2; FiniteGibbsPointProcesses §4.3.

- `widomRowlinsonEnergy R x = |⋃_{ξ ∈ x} B(ξ, R)|`, the area energy. Dereudre, (5.4), p. 187;
  its range is `2R`, (5.17), p. 198.
- **Properties** (`widomRowlinson_properties`): for `R > 0` it is non-degenerate, hereditary,
  stable, measurable, translation invariant and of range `2R`, its local energy is `≥ 0`, and
  `z^{#x} e^{−z H(x)}` is the area-interaction density with parameters `z` and `e^z` of
  FiniteGibbsPointProcesses §4.3. Proof route: the local energy is
  `|B(ξ, R) \ ⋃_{η ∈ x} B(η, R)|`, which depends only on the points within `2R` of `ξ`.
- **Uniqueness at low activity** (no Lean name): for `R > 0`, `z < z_d / (2R)^d`
  and every `β ≥ 0` the Widom–Rowlinson Gibbs measure of range `2R` is unique. Proof route: 5.2
  with `C = 0` and range `2R`, and existence by 3.3.
- **Boundary-condition measures** (no Lean name): fix `z = β` and `Λ_n = [-n, n]^d`, and let `Λ̃_n`
  be the set of points of `Λ_n` at distance at least `R/2` from its complement and
  `L_R(x) = ⋃_{ξ ∈ x} B(ξ, R)`. Let `Pₙ` be the law on `Λ_n` with density proportional to
  `1{x ∩ (Λ_n ∖ Λ̃_n) = ∅} z^{#x} e^{−z|Λ_n ∩ L_R(x)|}` against the Poisson law of `Λ_n`, and `Qₙ`
  the law with density proportional to `z^{#x} e^{−z|Λ̃_n ∩ L_R(x)|}`; the two area terms are
  truncated to different sets, so `Pₙ` is not `Qₙ` conditioned on no point in `Λ_n ∖ Λ̃_n`. The
  sequence of the pairs of their stationarisations, as in 3.3, has a cluster point `(P̄, Q̄)` in the
  product of two compact sets of `isCompact_setOf_cubeEntropy_le`, so that both limits are taken
  along one common subnet, and `P̄` and `Q̄` are infinite-volume Gibbs measures of
  `widomRowlinsonEnergy R` with range `2R`. Dereudre, proof of Theorem 5.5, p. 210. Proof route: the
  cube entropies are bounded as in 3.3; for `Δ` at distance at least `2R` from the boundary of `Λ_n`
  the local energies of points of `Δ` under both truncated area energies and under
  `widomRowlinsonEnergy R` agree, so the argument of `isInfiniteGibbs_of_mapClusterPt` applies.
- **Two-type representation** (no Lean name): on pairs `(γ¹, γ²)` of configurations in `Λ_n`,
  let `A` be the event that the balls of radius `R/2` around `γ¹` and around `γ²` are disjoint and
  those around `γ¹` lie in `Λ_n`, (5.33), p. 210; the two-type Widom–Rowlinson law with density
  proportional to `1_A z^{#γ¹} z^{#γ²}` against the product of Poisson laws has first marginal
  `Pₙ` and second marginal `Qₙ`. Dereudre, Lemma 5.4, p. 211. Proof route: integrate out the
  other type; the Poisson probability of no point in a set is the exponential of minus its volume.
  Given `γ²`, the admissible `γ¹` are the configurations in `Λ̃_n ∖ L_R(γ²)`, which gives the
  factor `e^{−z|Λ̃_n ∩ L_R(γ²)|}` of `Qₙ`; given `γ¹ ⊆ Λ̃_n`, the admissible `γ²` are those in
  `Λ_n ∖ L_R(γ¹)`, which gives the factor `e^{−z|Λ_n ∩ L_R(γ¹)|}` of `Pₙ`.
- **Random-cluster representation** (no Lean name): let `Rₙ` be the finite-volume Gibbs process on
  `Λ_n` with energy `−N_cc^{Λ_n}`, the number of connected components of the union of the balls of
  radius `R/2` that lie completely in `Λ_n`, activity `z` and inverse temperature `log 2`;
  colouring each component whose balls lie in `Λ_n` independently with type `1` or `2` with
  probability `1/2` each, and every component whose balls meet the complement of `Λ_n` with type
  `2`, gives the two-type law. Dereudre, Lemma 5.5, pp. 211–212. Proof route: sum the
  colourings; each component inside `Λ_n` carries the weight `2`, and a component meeting the
  complement carries weight `1`, as in `N_cc^{Λ_n}`.
- **Intensity gap** (no Lean name): the local energy of `Rₙ` at an added point is at most a
  constant c_d (the number of disjoint balls of radius `R/2` that a ball of radius `R/2` can meet,
  minus one; `c₂ = 4`), so by the domination of a Poisson process in 5.1 the random-cluster process
  dominates the Poisson process of intensity `z 2^{−c_d}`. When this intensity exceeds the
  percolation threshold `z_d / R^d` for radius `R/2` (4.1), the intensity `α` of the points of the
  unbounded cluster of that Poisson process is positive, and
  `lawIntensity Q̄ − lawIntensity P̄ ≥ α`. Dereudre, (5.34), p. 213, and pp. 213–214. Proof route:
  by the two representations the difference of the mean counts in a unit cube under `Qₙ` and `Pₙ`
  is the mean number of points of `Rₙ` in that cube whose component meets the complement of
  `Λ_n`; domination bounds it below by the Poisson probability of a point in the unbounded
  cluster, up to a boundary fraction; `continuousOn_lintegral_count` passes the mean counts to
  `P̄` and `Q̄` along the common subnet, which is why the pair, not each sequence separately, is
  taken to a cluster point.
- **Phase transition** (`widomRowlinson_phase_transition`): for `d ≥ 2` and `R > 0` there is
  `z₀` such that for every `z ≥ z₀` there are two infinite-volume Gibbs measures with activity
  `z` and inverse temperature `β = z` with different intensities. Dereudre, Theorem 5.5, p. 210,
  and its proof, pp. 210–214. Proof route: `P̄` and `Q̄` of the boundary-condition measures, for
  `z₀` with `z₀ 2^{−c_d} > z_d / R^d` (finite by 4.2 for `d ≥ 2`), and the intensity gap.

**Checks.**

- `z^{#x} e^{−z A} = z^{#x} (e^z)^{−A}`: at `z = 2`, `#x = 3`, `A = 1.7` both are `0.266986`.
- `Qₙ`, negative control for the truncation: for `d = 1`, `R = 1`, `n = 3`, `z = 0.7` and
  `x = {n}`, the weight of `x` relative to `∅` is `z e^{−zR/2} = 0.4933` under `Qₙ`, which is
  the second marginal of the two-type law, and would be `z e^{−zR} = 0.3476` with the area term
  truncated to `Λ_n` instead of `Λ̃_n`.
- `widomRowlinsonEnergy`, negative control for the range: a point at distance `1.5R` from a single
  other point has local energy `|B(0, R)| − |B(0, R) ∩ B(1.5R e₁, R)| < |B(0, R)|`, so the range is
  not `R`; at distance `2.5R` it is `|B(0, R)|`, the value at the empty configuration.
- `widomRowlinsonEnergy`: `H(∅) = 0` and `H({ξ}) = |B(0, R)|`, which is `π R²` for `d = 2`.
- With `R = 1`, `d = 2`: uniqueness holds for `z < 0.3591` at every `β`, and the transition
  needs `z = β` large; Dereudre's choice is `z > z_d e^{c_d} / (2R^d)` with `c₂ = 4`.
- Dereudre's domination step, p. 213, gives the dominated Poisson intensity `2z e^{−c_d}`; the
  conditional intensity of the random-cluster process is at least `z 2^{−c_d}`, and
  `2 e^{−c} ≤ 2^{−c}` for `c ≥ 3` (`0.0366 ≤ 0.0625` at `c = 4`), so his intensity is still
  dominated, but `2 e^{−2} = 0.2707 > 0.25` at `c = 2`.

## Layer 6: Takacs–Fiksel and pseudolikelihood estimation

### 6.1 The contrast

*Needs:* 2.1, 2.4, 3.1–3.2, 3.4.

- `takacsFiksel z β R H Λ f γ`: for a test function `f` of the configuration seen from a point,
  `C_Λ(f, γ) = ∑_{ξ ∈ γ ∩ Λ} f(τ_ξ(γ − δ_ξ)) − z ∫_Λ e^{−β h(ξ, γ)} f(τ_ξ γ) dξ`, where `τ_ξ`
  moves `ξ` to the origin. Dereudre, (5.37), p. 217, for test functions `f(ξ, γ)`; here
  `f(ξ, γ) = f(τ_ξ γ)`, the translation-covariant functions, for which the ergodic limit exists.
- **Unbiasedness** (`integral_takacsFiksel`): for an infinite-volume Gibbs measure of an energy
  as in 3.4, at its parameters `(z, β)`, for a bounded measurable `Λ` and a measurable `f` with
  `E ∫_Λ |f(τ_ξ γ)| e^{−β h(ξ, γ)} dξ < ∞`, `E C_Λ(f, γ) = 0`.
  Dereudre, p. 217. Proof route: the GNZ equation of 3.4 for the positive and negative parts of
  `1_Λ(ξ) f(τ_ξ μ)`.
- **Ergodic limit** (`tendsto_takacsFiksel_div_volume`): for `d ≥ 1`, an ergodic infinite-volume
  Gibbs measure with parameters `(z*, β*)` of an energy as in 3.4, translation invariant, a compact
  `D ⊆ [0, ∞)²` containing `(z*, β*)`, `h(0, γ) < ∞` almost surely and
  `E[|f(γ)| (1 + |h(0, γ)|) sup_D e^{−β h(0, γ)}] < ∞`, almost surely for every `(z, β) ∈ D`,
  `C_{Λ_n}(f, γ) / |Λ_n| → z* E[f(γ) e^{−β* h(0, γ)}] − z E[f(γ) e^{−β h(0, γ)}]`. Dereudre,
  proof of Theorem 5.7, (5.40)–(5.41), p. 218, where `D` is a domain containing `(z*, β*)`
  (Definition 5.10, p. 217); without that hypothesis the integrability says nothing about
  `E[|f| e^{−β* h}]`, and the sum part can diverge. Proof route: for the sum, the random measures
  `∑_{ξ ∈ γ} f^±(τ_ξ(γ − δ_ξ)) δ_ξ` are stationary, with intensities `z* E[f^± e^{−β* h(0, γ)}]`
  by the GNZ equation, finite by the integrability hypothesis, and the argument of 2.4 (2.1
  applied to their smoothed versions, with the sandwich between windows) gives their limits per
  unit volume; `tendsto_palmSum_div_volume` itself assumes `lawIntensity P < ∞`, which 6.1 does
  not, and is not used. The integral is an action average (2.1); the factor
  `1 + |h|` bounds the derivative in `β` and gives equicontinuity in `(z, β)`, so the
  convergence on a countable dense subset of `D` extends to all of `D`.

**Checks.**

- Poisson process of intensity `z*` (`H = 0`, `h = 0`) with `f = 1`: `C_{Λ_n} = γ(Λ_n) − z|Λ_n|`
  and the limit is `z* − z`.
- Negative control for covariance: `f(ξ, γ) = 1{ξ₁ > 0}` is not of the form `f(τ_ξ γ)`; for the
  Poisson process its contrast over `[−n, n]^d` has limit `(z* − z)/2`, while over `[0, 2n]^d` it
  has limit `z* − z`, so the limit depends on the windows.
- `takacsFiksel`: on a window `Λ` with `γ(Λ) = 0` it is `−z ∫_Λ e^{−β h(ξ, γ)} f(τ_ξ γ) dξ`, and
  at `z = 0` it is the sum over the points alone.

### 6.2 Consistency of the Takacs–Fiksel estimator

*Needs:* 6.1; Mathlib's `IsCompact`.

- **Consistency** (`takacsFiksel_consistent`): for `d ≥ 1`, let `H` be a non-degenerate, hereditary,
  measurable, translation-invariant energy of finite range `R > 0`; `D ⊆ (0, ∞) × [0, ∞)` compact
  with `θ* = (z*, β*) ∈ D`; `P` an ergodic infinite-volume Gibbs measure with parameters `θ*`;
  `f₁, …, f_K` measurable test functions with the integrability of 6.1; `h(0, γ) < ∞` almost surely;
  and identifiability: `∑_k (E[fₖ(γ) (z e^{−β h(0, γ)} − z* e^{−β* h(0, γ)})])² = 0` for `θ ∈ D`
  only at `θ = θ*`. Then every choice of minimisers `θ̂_n(γ) ∈ D` of `∑_k C_{Λ_n}(fₖ, γ)²`, for
  each `n` at almost every `γ`, converges almost surely to `θ*`. Dereudre, Definition 5.10 and
  Theorem 5.7, (5.38)–(5.39), pp. 217–218, with Lemma 5.6, p. 219, which Dereudre attributes to
  Guyon, Theorem 3.4.3. Adaptations: Dereudre
  takes a bounded domain `D` and reduces to the ergodic case by the ergodic decomposition; here
  `D` is compact, the estimator being a minimiser over `D`, and `P` is ergodic. Proof route: by
  6.1 the normalised criterion converges almost surely, uniformly on `D`, to the identifiability
  function, which vanishes only at `θ*`; a minimiser of a uniformly convergent sequence of
  continuous functions on a compact set converges to the unique minimiser of the limit.

**Checks.**

- Negative control for identifiability: Poisson process with `K = 1`, `f₁ = 1`: the limit
  criterion `(z* − z e^{−0})²` vanishes on the whole line `z = z*`, every `β`; the estimator of
  `β` is arbitrary.
- `K = 1` is allowed when identifiability holds, for instance on a `D` of the form
  `[a, b] × {β*}`.

### 6.3 Consistency of the maximum pseudolikelihood estimator

*Needs:* 6.1–6.2; FiniteGibbsPointProcesses §6.3.

- **Consistency** (`pseudolikelihood_consistent`): under the hypotheses of 6.2 on `H`, `D`, `θ*` and
  `P`, with `h(0, γ) < ∞` almost surely, `E[(1 + h(0, γ)²) sup_D e^{−β h(0, γ)}] < ∞` and
  `P(h(0, γ) = h(0, ∅)) < 1`, every choice of minimisers for `f₁ = 1`, `f₂ = h(0, ·)`, for each `n`
  at almost every `γ`, converges almost surely to `θ*`. Dereudre, Definition 5.11 and Theorem 5.8,
  (5.44)–(5.45), p. 221. Proof route: Dereudre's: (5.44) gives the integrability of 6.2, and with
  `z = e^{−θ}` the function `ψ(θ, β) = E[e^{−θ* − β* h} (e^U − U − 1)]`, `U = (β* − β) h + θ* − θ`,
  is convex and vanishes only where `U = 0` almost surely, which (5.45) excludes off `θ*`, using
  that the void probability `P(γ(B(0, R)) = 0)` of a Gibbs measure is positive (the DLR equation on
  `B(0, R)` with `F = 1{γ(B(0, R)) = 0}` has a positive integrand on the right, since the
  normalisation is finite almost surely); its gradient is the identifiability function. Adaptation:
  Dereudre assumes a stable energy; the argument uses only the DLR normalisation.
- **Critical points of the pseudolikelihood** (no Lean name): the two contrasts with `f₁ = 1`
  and `f₂ = h` are the partial derivatives in `log z` and `−β`
  of the logarithm of the pseudolikelihood of FiniteGibbsPointProcesses §6.3 with the
  conditional intensity `z e^{−β h}`; so a zero of both contrasts is a critical point of the
  pseudolikelihood, and conversely.

**Checks.**

- Negative control for (5.45): for `H = 0`, `h ≡ 0 = h(0, ∅)`, the second contrast vanishes
  identically and `β` is not identified.
- The hypothesis `h(0, γ) < ∞` almost surely excludes the hard core, where `h = ∞` with positive
  probability and the contrast with `f₂ = h` is not defined.

## Downstream consumers

No roadmap on main consumes this one. Ergodic consistency theorems of point pattern statistics
(estimators of the intensity, the `K`-function and the empty-space, nearest-neighbour and
`J`-functions from a single large window) are stated with ergodic limits as hypotheses, which the
ergodic theorems of Layer 2 discharge for ergodic processes, and the Gibbs identities of 3.5 are
the `J`-function of a Gibbs process in product form. The lattice roadmaps named under Scope and
ownership build their Gibbs measures without this one, and this one builds Gibbs point processes
without them; GibbsSpecificationsGeneralSpinAndPseudolikelihood says so in its Downstream
consumers.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Local convergence and entropy.** The measurability of finite configurations in windows,
   the compactness of the sets of laws with bounded cube entropies in the topology of local
   convergence and the continuity of mean counts on them, the existence of the specific entropy
   for stationary laws and the compactness of its level sets.
2. **Ergodic theorems.** Almost sure and `L¹` convergence of counts per unit volume over cubes
   and over scaled convex windows to the conditional intensity, its ergodic case, and the
   ergodic theorem for Palm sums.
3. **Infinite-volume Gibbs measures.** The locality of the DLR weight under finite range, the
   simplicity of Gibbs measures, the entropy bound, tightness and the Gibbs property of cluster
   points, existence, the Georgii–Nguyen–Zessin equation and characterisation, the intensity
   bounds and the hard-core intensity, and the `J`-function identities.
4. **Percolation.** Measurability, the zero-one law and the threshold of the Poisson Boolean
   model, its scaling, the branching lower bound, `z₁ = ∞`, and the comparison upper bound.
5. **Uniqueness and phase transition.** Stochastic domination by a Poisson process, uniqueness
   below the percolation threshold, the properties of the Widom–Rowlinson energy, its
   uniqueness at low activity, the boundary-condition measures with their two-type and
   random-cluster representations and intensity gap, and its phase transition.
6. **Estimation.** The unbiasedness and the ergodic limit of the Takacs–Fiksel contrast and
   the strong consistency of the Takacs–Fiksel and maximum pseudolikelihood estimators.

Every target of a layer, with or without a Lean name, is part of this list.

**Not owned here.** The following are used, not built:
- point measures, Poisson processes, the Mecke formula, images and superpositions of Poisson
  processes, the translation action, stationarity, the ergodicity of stationary Poisson
  processes, the stationary Palm probability, the refined Campbell theorem and Slivnyak's
  theorem: [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md),
  §§1.1–1.3, 2.1, 5.1–5.3, 6.1, 7.1–7.2, 7.4 and 8.1–8.3;
- finite configurations with their conversions to and from point measures, the Poisson reference
  law, energies, the Gibbs weight, the finite-volume Gibbs measure, its Georgii–Nguyen–Zessin and
  DLR equations, the area-interaction density and the pseudolikelihood:
  [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md), §§1.1–1.2, 4.3, 5.1–5.3 and
  6.3;
- the pointwise ergodic theorem for tempered Følner sequences of compact windows:
  [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  §4.2; the Følner mean ergodic theorem:
  [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §2.5;
- Peierls's argument for bond percolation on `ℤ²`:
  [BernoulliPercolation](../BernoulliPercolation/README.md) §6.3;
- the ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien:
  [StochasticOrders](../StochasticOrders/README.md) §2.2;
- relative entropy, conditional expectation, invariant σ-algebras, ergodic actions and cluster
  points: Mathlib.

Boundaries with neighbouring roadmaps:
- the mean values of the Boolean model (volume fraction, contact distributions, Steiner and
  Miles formulae) belong to the theory of random closed sets, not to this roadmap; only the
  percolation of the Boolean model is owned here;
- the empty-space, nearest-neighbour and `J`-functions and their estimators belong to point
  pattern statistics; 3.5 states the Gibbs identities in product form without defining them;
- finite-volume Gibbs measures, their Georgii–Nguyen–Zessin characterisation and the
  pseudolikelihood in a bounded window are FiniteGibbsPointProcesses;
- Gibbs measures of lattice spin systems, their integrated DLR condition, Dobrushin's uniqueness
  criterion and the Ising model are
  [GibbsMeasuresAndTheIsingModel](../GibbsMeasuresAndTheIsingModel/README.md), whose scope list
  names hard-core Gibbs point processes as a different notion and assigns them to a point-process
  proposal; the infinite-volume hard-core process is owned here (3.4), and the finite-volume one by
  FiniteGibbsPointProcesses (§4.1). Lattice specifications with a general spin space, their topology
  of local convergence, existence and compactness of their Gibbs sets and the lattice
  pseudolikelihood are [GibbsSpecificationsGeneralSpinAndPseudolikelihood][gsgsp], whose Downstream
  consumers section says that Gibbs point processes are built without it. This roadmap owns the
  continuum counterparts on `ℝ^d` (3.2–3.3, 6.3) and consumes nothing from either; Dobrushin's
  criterion in the continuum is in the boundary list below;
- ergodic theorems for abstract group actions are owned by the two ergodic-theory roadmaps
  above; Layer 2 owns only their form for point processes on `ℝ^d`, which
  SpatialPointProcessFoundations does not state (it proves the ergodicity of the stationary
  Poisson process, not ergodic theorems).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Tau Ceti and Mathlib

- Tau Ceti relative entropy: `TauCeti.klDiv_eq_klDiv_fst_add_lintegral_condKernel` (the chain
  rule, whose second factor must be standard Borel, which `PointMeasure (E d)` is by
  SpatialPointProcessFoundations §1.2; with data processing it gives convexity in integral form,
  for the average over translates in 3.3, and the superadditivity over cells against a product
  reference law in 1.3 and 3.3), `TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv` (the
  entropy inequality, for 1.3) and `TauCeti.klDiv_eq_iSup_integral_sub_log_integral_exp` (the
  variational formula, whose supremum over bounded measurable functions gives the lower
  semicontinuity of 1.3 for the topology of local convergence); Mathlib's
  `InformationTheory.klDiv_map_le` (data processing, for restrictions to smaller cubes, for the
  marginal in the convexity step and for `PointMeasure.ofFinset` and its left inverse).
- Mathlib measures: `Measure.dirac`, `Measure.bind` with `Measure.bind_apply`, the σ-algebra on
  measures, `VAddInvariantMeasure`, `ErgodicVAdd`, `MeasurableSpace.invariants`,
  `MeasureTheory.condExp`, `eLpNorm`, `klDiv`; `Finset.instMeasurableSpace` is named only to
  exclude it (Conventions).
- Mathlib topology and geometry: `MapClusterPt`, `IsCompact.exists_mapClusterPt`,
  `IsCompact.of_isClosed_subset`, `ContinuousOn`, `Metric.closedBall`, `Metric.cthickening`,
  `Bornology.IsBounded`, `Convex`, the volume of Euclidean balls.

### From SpatialPointProcessFoundations

[SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) owns random measures
and point processes on a locally compact Polish space and their stationary theory on `ℝ^d`. This
roadmap consumes, by section:
- §§1.1–1.2: `IsIntegerValued`, the carriers `LocallyFiniteMeasure` and
  `PointMeasure` with the vague topology and its Borel σ-algebra, and `PointMeasure.IsSimple`
  (local copies); that the Borel σ-algebra is generated by the counts of relatively compact Borel
  sets; that the vague topology is Polish and point measures form a closed subspace, so that
  `PointMeasure (E d)` is a standard Borel space for 1.3, 2.1 and 3.3;
- §1.3: `PointMeasure.restrict` (local copy), for `cubeEntropy` in 1.3;
- §2.1: `intensity` (local copy) and Campbell's formula;
- §§5.1–5.3: `IsPoissonRandomMeasure`, `IsPoissonPointProcess` and `expNeg` (local copies), the
  existence of a Poisson law with locally finite intensity, the uniqueness of the Poisson law, and
  the Mecke equation with its multivariate form;
- §6.1: the mapping theorem and the superposition of independent Poisson random measures;
- §7.1: `E`, `unitCube` and the translation action with its supporting step
  `map_sub_add_eq_map_map_sub` (local copies), and the joint measurability of the action;
- §7.2: `intensityDensity` (local copy);
- §7.4: the ergodicity of the stationary Poisson process on `ℝ^d` for `d ≥ 1`;
- §§8.1–8.3: `palmProbability` (local copy), the refined Campbell theorem and Slivnyak's
  theorem.

### From FiniteGibbsPointProcesses

[FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md) owns point processes in a
bounded window with a density against a Poisson process. This roadmap consumes, by section:
- §§1.1–1.2: `toConfig`, `configMeasurableSpace`, `PointMeasure.toFinset`,
  `PointMeasure.ofFinset`, `poissonConfigLaw` and `configLaw` (local copies), the universal
  property of the final σ-algebra, the Poisson sums and the bridge to the Poisson process;
- §4.3: `areaInteractionDensity` (local copy);
- §§5.1–5.3: `IsNonDegenerate`, `IsHereditaryEnergy`, `IsStableEnergy`, `IsEnergyMeasurable`,
  `gibbsWeight`, `gibbsLaw`, `gibbsIntensity` and `dlrWeight` (local copies), the finiteness of
  the partition function, the Georgii–Nguyen–Zessin characterisation in finite volume and the
  DLR equation;
- §6.3: the pseudolikelihood, for the identification of 6.3.

### From GeometryOfNumbersAndQuadraticArithmetic and ClassicalErgodicTheory

[GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md) §4.2
supplies tempered Følner sequences of compact windows, the tempered maximal inequality and the
pointwise ergodic theorem for a measure-preserving continuous action of a locally compact
second-countable group on a standard Borel probability space, with limit the conditional expectation
given the invariant σ-algebra; 2.1, 2.3 and 2.4 apply it to the translations of `ℝ^d` acting on
`PointMeasure (E d)`. [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §2.5 supplies
the Følner mean ergodic theorem for a countable amenable group with limit the conditional
expectation, which 2.3 applies to `ℤ^d`.

### From BernoulliPercolation

[BernoulliPercolation](../BernoulliPercolation/README.md) §6.3 supplies Peierls's argument:
on `ℤ²`, bond percolation with parameter `p > 2/3` has an infinite cluster with positive
probability. 4.2 applies it to a planar section of the Boolean model.

### From StochasticOrders

[StochasticOrders](../StochasticOrders/README.md) §2.2 supplies the ordered-coupling theorem: on a
Polish space with a partial order whose graph is closed, one law is stochastically below another
exactly when some coupling is carried by the ordered pairs. The route of 5.1 applies it to the
order of point measures, through `PointMeasure.ofFinset`.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Variational principle and pressure in infinite volume:** the existence of the pressure, the
  mean energy, and the characterisation of stationary Gibbs measures as minimisers of the free
  excess energy (Dereudre, (5.24)–(5.26) and Theorem 5.3, pp. 203–204, Propositions 5.11–5.12,
  pp. 204–205), and with it the consistency of the maximum likelihood estimator (Theorem 5.6,
  p. 215), which needs the mean-energy assumption (5.36).
- **Ruelle estimates and superstable energies:** Corollary 5.1, (5.16), p. 197, and existence
  without finite range (Dereudre, Drouilhet and Georgii).
- **The non-ergodic Takacs–Fiksel theorem:** the reduction to the ergodic case by the ergodic
  decomposition, which needs the Gibbs property of the ergodic components and identifiability in
  each of them; asymptotic normality of the Takacs–Fiksel and pseudolikelihood estimators
  (Coeurjolly, Dereudre, Drouilhet and Lavancier), and the variational estimator of `β`
  (Dereudre, (5.46)–(5.49), pp. 222–225).
- **Pointwise ergodic theorems for general convex averaging sequences:** Tempelman's theorem for
  non-nested or non-centred convex windows, and the Rogers–Shephard inequality it uses.
- **Further phase transitions and cluster expansions:** the attractive pair and repulsive
  four-body potentials, cluster expansions at low activity, and Dobrushin's criterion in the
  continuum.
- **Sharp thresholds of continuum percolation:** the equality of occupied and vacant thresholds
  in the plane, uniqueness of the unbounded component (Meester and Roy), and percolation with
  random radii (Hall, Gouéré).

## Prior formalization

The corresponding targets are stated in lean-MSSS
([lean-MSSS](https://github.com/bjbraams/lean-MSSS)), the lean-MSSS spatial statistics project, on
the carrier `Measure (E d)`: Layers 3–6 in `MSSS/GibbsPointProcesses/InfiniteVolume.lean`, 3.5 in
`MSSS/GibbsPointProcesses/SummaryStatistics.lean` and the convex-window theorem of 2.3 in
`MSSS/PointProcesses/Palm.lean`. By inspection of the sources, none of these targets is proved
without `sorry` there; only the unfolding lemmas of the definitions are proved. The route of the
converse in 3.4 uses the finite-volume Georgii–Nguyen–Zessin formula, which lean-MSSS proves without
`sorry` as georgii_nguyen_zessin in `MSSS/GibbsPointProcesses/Finite/Reference.lean`; it is a target
of FiniteGibbsPointProcesses, not of this roadmap. The design differs
in four places: the carrier here is `PointMeasure (E d)` of SpatialPointProcessFoundations; the
Takacs–Fiksel test functions are translation covariant and the estimator theorems assume ergodicity;
the local energy takes the configuration first, as in FiniteGibbsPointProcesses; and the percolation
threshold is defined for every radius.

The map, which is not prescriptive:

| Layer | lean-MSSS files |
|---|---|
| 2.3 | `MSSS/PointProcesses/Palm.lean` |
| 3, 4, 5, 6 | `MSSS/GibbsPointProcesses/InfiniteVolume.lean` |
| 3.5 | `MSSS/GibbsPointProcesses/SummaryStatistics.lean` |

## References

The locators refer to these editions; page numbers are printed page numbers.

- P. Calka, Some classical problems in random geometry, in D. Coupier (ed.), *Stochastic
  Geometry*, Lecture Notes in Mathematics 2237, Springer, 2019, pp. 1–43.
- S. N. Chiu, D. Stoyan, W. S. Kendall and J. Mecke, *Stochastic Geometry and Its Applications*,
  3rd edition, Wiley, 2013.
- D. J. Daley and D. Vere-Jones, *An Introduction to the Theory of Point Processes, Volume II:
  General Theory and Structure*, 2nd edition, Springer, 2008.
- D. Dereudre, Introduction to the theory of Gibbs point processes, in D. Coupier (ed.),
  *Stochastic Geometry*, Lecture Notes in Mathematics 2237, Springer, 2019, pp. 181–229.
- H.-O. Georgii, *Gibbs Measures and Phase Transitions*, 2nd edition, de Gruyter, 2011.
- H.-O. Georgii and T. Küneth, Stochastic comparison of point random fields, *J. Appl. Probab.*
  34(4) (1997), 868–881 (cited through Dereudre).
- H.-O. Georgii and H. Zessin, Large deviations and the maximum entropy principle for marked point
  random fields, *Probab. Theory Relat. Fields* 96(2) (1993), 177–204 (cited through Dereudre).
- X. Guyon, *Random Fields on a Network*, Springer, 1995 (cited through Dereudre).
- J. Møller and R. P. Waagepetersen, *Statistical Inference and Simulation for Spatial Point
  Processes*, Chapman and Hall/CRC, 2004 (cited by number only).

[gsgsp]: ../GibbsSpecificationsGeneralSpinAndPseudolikelihood/README.md
