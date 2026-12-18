# Roadmap: locally compact groups and the Gleason–Yamabe theorem

**Summary.** This roadmap proves the structure theorems that relate an arbitrary locally compact
group to Lie groups. A topological group is called *Lie* when it carries the structure of a
finite-dimensional real Lie group inducing its topology; no countability or connectedness is
assumed, so every discrete group is Lie. The main objects are the space `L(G)` of one-parameter
subgroups of a topological group, Gleason metrics and weak Gleason metrics, escape norms, the
property of having no small subgroups, and the subgroup trapping property.

The headline theorems are these.

- **Gleason metrics give Lie groups.** A locally compact group with a Gleason metric, that is, a
  left-invariant metric for which small elements escape from the identity at a linear rate and
  commutators of small elements are quadratically small, is a Lie group.
- **No small subgroups.** A locally compact group is a Lie group if and only if some
  neighbourhood of the identity contains no subgroup other than the trivial one.
- **Consequences.** A locally compact group with a continuous injective homomorphism into a Lie
  group is Lie (von Neumann); a locally compact group that is an extension of a Lie group by a
  Lie group is Lie (Gleason).
- **The Gleason–Yamabe theorem.** Let `G` be a locally compact group. Every neighbourhood `U` of
  the identity contains a compact subgroup `K` that is normal in an open subgroup `G'` of `G`
  with `G' ⧸ K` a Lie group. If `G ⧸ G⁰` is compact, `G'` can be taken to be `G`, and `G` is the
  inverse limit of the Lie groups `G ⧸ K`.
- **Hilbert's fifth problem.** A topological group that is locally Euclidean is a Lie group.
- **Transitive actions.** A locally compact σ-compact group acting continuously, faithfully and
  transitively on a connected topological manifold is a Lie group.

[RepresentationTheory/LieGroups](../RepresentationTheory/LieGroups/README.md) supplies the
exponential map, one-parameter subgroups and closed subgroups of a Lie group, and
[RepresentationTheory/CompactGroups](../RepresentationTheory/CompactGroups/README.md) the
Peter–Weyl theorem. [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) owns
the predicate `HasNoSmallSubgroups` and proves the commutative case of the second headline
theorem by duality; this roadmap uses that case and proves the general one. The Tau Ceti library
supplies the metrizability theorem of Birkhoff and Kakutani, the Kakutani–Kodaira theorem,
van Dantzig's theorem, the automatic smoothness of continuous homomorphisms of Lie groups, and
invariance of domain.

Layer 0 sets up the predicate, the space `L(G)` and invariant metrics. Layer 1 passes from a
Gleason metric to a Lie structure. Layer 2 builds Gleason metrics on groups with no small
subgroups. Layer 3 proves the Gleason–Yamabe theorem. Layer 4 proves the theorems on locally
Euclidean groups and on transitive actions. The exposition followed throughout is Tao,
*Hilbert's Fifth Problem and Related Topics*.

## Conventions

- **Groups.** `G` is a topological group, `[Group G] [TopologicalSpace G] [IsTopologicalGroup G]`,
  not assumed commutative. A *locally compact group* is one with
  `[LocallyCompactSpace G] [T2Space G]`. No countability is assumed unless stated: *first
  countable* means `[FirstCountableTopology G]`, which for a Hausdorff group is the same as
  metrizable (Tau Ceti `IsTopologicalGroup.metrizableSpace`).
- **Lie.** `IsLieTopologicalGroup G` says that there are `d : ℕ` and a
  `ChartedSpace (EuclideanSpace ℝ (Fin d)) G` for which `G` is a
  `LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin d)) ∞ G`. This is the condition (5) of
  LocallyCompactAbelianGroups §2.5. Such a group may have uncountably many components, so it need
  not be second countable or σ-compact.
- **No small subgroups.** `HasNoSmallSubgroups G` is the predicate of LocallyCompactAbelianGroups
  §0.4 (Tau Ceti `TauCeti.HasNoSmallSubgroups`): some neighbourhood of `1` contains no subgroup
  other than `⊥`. It is abbreviated NSS.
- **Commutators.** `⁅g, h⁆ = g * h * g⁻¹ * h⁻¹` is Mathlib's commutator. Tao writes
  `[g, h] = g⁻¹ h⁻¹ g h`, which is `⁅g⁻¹, h⁻¹⁆`; the commutator estimate of §1.1 has the same
  content for both.
- **Norms from metrics.** For a function `d : G → G → ℝ` that is a left-invariant metric,
  `‖g‖ = d g 1`. Left-invariance is `d (k * g) (k * h) = d g h`. Then `‖g⁻¹‖ = ‖g‖` and
  `‖g * h‖ ≤ ‖g‖ + ‖h‖`. Metrics are passed as functions with stated properties, not as
  instances, because one group carries several.
- **Identity component.** `G⁰` is `Subgroup.connectedComponentOfOne G`. `G` is *almost
  connected* when `G ⧸ G⁰` is compact.
- **One-parameter subgroups.** `L(G)` is the type `Multiplicative ℝ →ₜ* G` of continuous
  homomorphisms from the additive group `ℝ`, with the compact-open topology of Mathlib's
  `ContinuousMonoidHom`. For `φ : L(G)` and `t : ℝ`, `φ t` abbreviates
  `φ (Multiplicative.ofAdd t)`.

## Layer 0: Lie groups among topological groups

### 0.1 The predicate

Define `IsLieTopologicalGroup G` as in Conventions. Prove:

- **Independence of the structure.** If `G` is a Lie group for two charted space structures over
  `EuclideanSpace ℝ (Fin d)` and `EuclideanSpace ℝ (Fin d')`, then `d = d'` and the identity map
  is a diffeomorphism between them (Tau Ceti `ContinuousMulEquiv.toDiffeomorph`,
  `Homeomorph.finrank_eq_of_chartedSpace`). The predicate is invariant under isomorphisms of
  topological groups, and the *dimension* `lieDim G` of a group satisfying it is well defined.
- A group satisfying the predicate is Hausdorff, locally compact, locally connected, first
  countable, and has no small subgroups (LocallyCompactAbelianGroups §0.4); `G⁰` is open.
- **Examples.** A discrete group satisfies the predicate with `d = 0`, and conversely
  `lieDim G = 0` exactly when `G` is discrete. `Multiplicative E` for a finite-dimensional real
  normed space `E`, the group of units of a finite-dimensional real normed algebra, and `Circle`
  satisfy it. If `G` is a `LieGroup I ∞ G` for a model with corners `I` on a finite-dimensional
  real normed space with `[BoundarylessManifold I G]`, then `IsLieTopologicalGroup G`.
- **Products and open subgroups.** `G × H` satisfies the predicate when `G` and `H` do. An open
  subgroup of a group satisfying it satisfies it.
- **Local criterion.** If an open subgroup of `G` satisfies the predicate, so does `G`
  (`IsLieTopologicalGroup.of_openSubgroup`). *Route:* translate the charts of the subgroup `H`;
  multiplication near `(g, h)` is `(g * u, h * v) ↦ g * h * (h⁻¹ * u * h) * v`, and
  `u ↦ h⁻¹ * u * h` is a continuous homomorphism between the open subgroups `H ⊓ h H h⁻¹` and
  `h⁻¹ H h ⊓ H` of `H`, hence smooth (Tau Ceti `TauCeti.Lie.contMDiff_of_continuous_monoidHom`).
- **Closed subgroups (Cartan).** A closed subgroup of a group satisfying the predicate satisfies
  it, by RepresentationTheory/LieGroups §2.2 applied to `G⁰` and the local criterion.
- **Quotients.** If `G` satisfies the predicate and `N` is a closed normal subgroup, `G ⧸ N`
  satisfies it and `lieDim (G ⧸ N) = lieDim G - lieDim N`, by RepresentationTheory/LieGroups
  §6.2.

(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 2 and Ch. 3, §3.1.)

*Needs:* LocallyCompactAbelianGroups §0.4; RepresentationTheory/LieGroups §§2.2, 6.2; Mathlib
`LieGroup`, `ChartedSpace`, `Subgroup.connectedComponentOfOne`; Tau Ceti
`TauCeti.Lie.contMDiff_of_continuous_monoidHom`, `ContinuousMulEquiv.toDiffeomorph`,
`Homeomorph.finrank_eq_of_chartedSpace`, `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`.

**Checks.**

- `ℝ` with the discrete topology satisfies the predicate with `d = 0`; it is not second
  countable. `ℝ` with its usual topology satisfies it with `d = 1`. The identity map between
  them is a continuous bijective homomorphism that is not an isomorphism, so the predicate
  depends on the topology and not only on the group.
- `ℚ` with the topology induced from `ℝ` does not satisfy it: it is not locally compact. So a
  subgroup that is not closed need not satisfy the predicate.
- `ℤ_[p]` does not satisfy it: the subgroups `p^n ℤ_[p]` are arbitrarily small.

### 0.2 One-parameter subgroups

For a topological group `G`, let `L(G)` be as in Conventions. Prove:

- `ℝ` acts on `L(G)` by `(c • φ) t = φ (c * t)`, continuously for the compact-open topology, with
  `(c * c') • φ = c • c' • φ`, `1 • φ = φ` and `0 • φ = 1`; and `G` acts on `L(G)` by
  conjugation, `(g • φ) t = g * φ t * g⁻¹`, continuously and commuting with the action of `ℝ`.
- The *exponential* `expOne : L(G) → G`, `φ ↦ φ 1`, is continuous, and
  `expOne (g • φ) = g * expOne φ * g⁻¹`.
- A continuous homomorphism `f : G →ₜ* H` induces a continuous map `L(f) : L(G) → L(H)`,
  equivariant for the actions of `ℝ`, with `expOne (L(f) φ) = f (expOne φ)`. If `f` is injective,
  so is `L(f)`.
- Two one-parameter subgroups that agree on a neighbourhood of `0` in `ℝ` are equal, and if `G`
  is Hausdorff a one-parameter subgroup is determined by its values at the points `1 / n`,
  `n ≥ 1`.
- **Lie groups.** If `G` satisfies `IsLieTopologicalGroup`, the map `X ↦ oneParameterSubgroup X`
  of RepresentationTheory/LieGroups §0.3 is a homeomorphism from the Lie algebra onto `L(G)`,
  linear for the action of `ℝ`, carrying the Lie group exponential to `expOne`.

(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 2 and Ch. 3, §3.3.)

*Needs:* §0.1; RepresentationTheory/LieGroups §0.3; Mathlib `ContinuousMonoidHom`,
`ContinuousMap.compactOpen`.

**Checks.**

- `L(Multiplicative E)` for a finite-dimensional real normed space `E` is `E`, through
  `v ↦ (t ↦ t • v)`, and `expOne` is the identity.
- `L(Circle)` is `ℝ` through `a ↦ (t ↦ exp (i a t))`, and `expOne` is not injective.
- `L(ℤ_[p])`, for the additive group, is trivial, and `L(G)` is trivial for every totally
  disconnected `G`.
- For the solenoid `PontryaginDual ℚ`, with `ℚ` discrete, `L(G)` is `ℝ` and `expOne` has dense
  image that is not open: the group is connected and has small subgroups.

### 0.3 Invariant metrics

Prove:

- **Birkhoff–Kakutani, with invariance.** A Hausdorff first countable topological group has a
  left-invariant metric `d` that induces its topology
  (`exists_leftInvariant_metric`). *Route:* choose symmetric neighbourhoods `V_n` of `1`
  forming a basis with `V_(n+1) * V_(n+1) * V_(n+1) ⊆ V_n`, set `ψ g = inf {2^(-n) | g ∈ V_n}` and
  `‖g‖ = inf {∑ i, ψ (g_i) | g = g_1 * ⋯ * g_m}`; then `ψ g / 2 ≤ ‖g‖ ≤ ψ g`.
- **Reduction to the metrizable case.** A locally compact group has an open subgroup that is
  σ-compact, namely the subgroup generated by a compact neighbourhood of `1`. In a σ-compact
  locally compact group every neighbourhood of `1` contains a compact normal subgroup `N` with
  `G ⧸ N` metrizable and second countable (Tau Ceti
  `TauCeti.exists_compact_normal_subgroup_quotient_metrizable`).
- Hence a locally compact group with no small subgroups is first countable, and so metrizable.
- **Quotients by compact normal subgroups.** If `N` is a compact normal subgroup of a locally
  compact group `G`, then `G ⧸ N` is a locally compact group, the quotient map is proper, the
  preimage of a compact subgroup of `G ⧸ N` is a compact subgroup of `G`, and the preimage of an
  open subgroup is an open subgroup.

(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 5, §5.1.)

*Needs:* LocallyCompactAbelianGroups §0.4; Mathlib `QuotientGroup.isOpenQuotientMap_mk`,
`Subgroup.closure`, `IsProperMap`; Tau Ceti `IsTopologicalGroup.metrizableSpace`,
`TauCeti.exists_compact_normal_subgroup_quotient_metrizable`.

**Checks.**

- On `Multiplicative ℝ` the construction with `V_n = (-4^(-n), 4^(-n))` gives a norm between
  `√‖x‖ / 2` and `2 * √‖x‖` for `‖x‖ ≤ 1`. It induces the usual topology and it does not have
  the escape property of §1.1: a left-invariant metric inducing the topology is far from being
  a Gleason metric.
- An uncountable product `ι → Circle` is compact and not first countable; it has small
  subgroups, in agreement with the third item.
- A left-invariant metric need not be right-invariant, and the group of affine maps
  `x ↦ a * x + b` of `ℝ`, `a > 0`, has no metric inducing its topology that is invariant on both
  sides: the conjugates of a translation by dilations are unbounded.

## Layer 1: from Gleason metrics to Lie groups

### 1.1 Gleason metrics

Let `d : G → G → ℝ` be a left-invariant metric inducing the topology of `G`, with
`‖g‖ = d g 1`, and let `C > 0`. Define:

- `IsWeakGleasonMetric d C`: `d` is such a metric, and the **escape property** holds: for all
  `g : G` and `n ≥ 1` with `n * ‖g‖ ≤ 1 / C`, `‖g ^ n‖ ≥ n * ‖g‖ / C`;
- `IsGleasonMetric d C`: `IsWeakGleasonMetric d C`, and the **commutator estimate** holds: for
  all `g h : G` with `‖g‖ ≤ 1 / C` and `‖h‖ ≤ 1 / C`, `‖⁅g, h⁆‖ ≤ C * ‖g‖ * ‖h‖`.

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 3, §3.3):

- both properties persist when `C` is increased; `‖g ^ n‖ ≤ n * ‖g‖` always;
- **NSS.** If `IsWeakGleasonMetric d C`, there is `r > 0`, depending only on `C`, such that the
  ball `{g | ‖g‖ < r}` contains no subgroup other than `⊥`; so `G` has no small subgroups
  (`IsWeakGleasonMetric.hasNoSmallSubgroups`);
- **conjugation.** If `IsGleasonMetric d C` and `‖g‖, ‖h‖ ≤ 1 / C`, then
  `‖h * g * h⁻¹‖ ≤ ‖g‖ + C * ‖g‖ * ‖h‖`;
- **approximate homomorphism.** If `IsGleasonMetric d C`, there are `ε > 0` and `C'`, depending
  only on `C`, such that for all `g h` and `n ≥ 1` with `n * ‖g‖ ≤ ε` and `n * ‖h‖ ≤ ε`,
  `d ((g * h) ^ n) (g ^ n * h ^ n) ≤ C' * n ^ 2 * ‖g‖ * ‖h‖` and
  `d (g ^ n) (h ^ n) ≤ C' * n * d g h`;
- **permanence.** The restriction of a Gleason metric to a subgroup is a Gleason metric of the
  subgroup with the same constant. If `d_G` and `d_H` are Gleason metrics with constants `C_G`
  and `C_H`, the maximum of the two is a Gleason metric of `G × H` with constant
  `max C_G C_H`.

*Needs:* §0.3; LocallyCompactAbelianGroups §0.4; Mathlib `commutatorElement`, `MetricSpace`.

**Checks.**

- For a real normed space `E`, `d x y = ‖x - y‖` on `Multiplicative E` is a Gleason metric with
  `C = 1`: `‖n • x‖ = n * ‖x‖` and commutators are trivial.
- On a discrete group the metric with `d g h = 1` for `g ≠ h` is a Gleason metric with `C = 2`:
  no `g ≠ 1` has `‖g‖ ≤ 1 / 2`.
- On `ℤ_[p]` the `p`-adic metric is left-invariant and is not a weak Gleason metric for any `C`:
  for `g = p ^ k` and `n = p ^ m`, `‖n • g‖ = p ^ (-(k + m))`, which is smaller than
  `n * ‖g‖ / C = p ^ (m - k) / C`.
- On `Circle` the arc-length metric is a Gleason metric with `C = 1`: `‖g ^ n‖ = n * ‖g‖` when
  `n * ‖g‖ ≤ 1`.

### 1.2 The space of one-parameter subgroups

Let `G` be a locally compact group with `IsGleasonMetric d C`. Prove (Tao, *Hilbert's Fifth
Problem and Related Topics*, Ch. 3, §§3.2–3.3):

- **Compactness.** If `g_n → 1` in `G` and `N_n → ∞` are natural numbers with `N_n * ‖g_n‖`
  bounded, then a subsequence of the maps `t ↦ g_n ^ ⌊t * N_n⌋₊`, `t ≥ 0`, converges locally
  uniformly to the restriction of a one-parameter subgroup
  (`exists_oneParameterSubgroup_of_tendsto`). *Route:* the bounds of §1.1 make the family
  equicontinuous up to errors tending to `0`, and closed balls of small radius are compact.
  Hence `L(G)` is not trivial when `G` is not discrete.
- **Vector space.** For `φ ψ : L(G)` the limit
  `(φ + ψ) t = lim_{n → ∞} (φ (t / n) * ψ (t / n)) ^ n` exists locally uniformly in `t` and is a
  one-parameter subgroup; with this addition and the action of `ℝ` of §0.2, `L(G)` is a real
  topological vector space. The conjugation action of `G` is linear.
- **Finite dimension.** `L(G)` is Hausdorff and locally compact, hence finite-dimensional
  (Mathlib `FiniteDimensional.of_locallyCompactSpace`).
- **The exponential is a local homeomorphism.** There are a neighbourhood `V` of `0` in `L(G)`
  and a neighbourhood `U` of `1` in `G` such that `expOne` restricts to a homeomorphism of `V`
  onto `U` (`exists_isOpenEmbedding_expOne`). In particular there is `ε > 0` such that every `g`
  with `‖g‖ < ε` lies on a one-parameter subgroup, `G` is locally connected and `G⁰` is open.

*Needs:* §§0.2, 1.1; Mathlib `FiniteDimensional.of_locallyCompactSpace`,
`ArzelaAscoli.isCompact_of_equicontinuous`, `Nat.floor`.

**Checks.**

- For `G = Multiplicative E` everything is the identity: `L(G) = E` with its own addition.
- For a discrete `G`, `L(G)` is the zero space, `ε` can be taken to be `1` and `U = {1}`.
- Local compactness is used: on an infinite-dimensional Banach space `E` the norm metric is a
  Gleason metric and `L(Multiplicative E) = E` is not finite-dimensional.

### 1.3 Three criteria and the theorem

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 3, §§3.1 and 3.3):

- **von Neumann, linear case.** A locally compact group with an injective continuous
  homomorphism into `GL(n, ℝ)` satisfies `IsLieTopologicalGroup`
  (`IsLieTopologicalGroup.of_injective_linear`). *Route:* the image need not be closed. Let
  `𝔥` be the set of matrices `X` with `exp (t X)` in the image for all `t`; it is a Lie
  subalgebra. Using the local compactness of `G`, show that the image of a small neighbourhood
  of `1` in `G` is the image under `exp` of a neighbourhood of `0` in `𝔥`, and transport the
  charts.
- **Central extensions.** Let `G` be a locally compact group and `N` a closed central subgroup.
  If `N` and `G ⧸ N` satisfy `IsLieTopologicalGroup`, so does `G`
  (`IsLieTopologicalGroup.of_central_extension`).
- **Theorem.** A locally compact group with a Gleason metric satisfies `IsLieTopologicalGroup`
  (`IsLieTopologicalGroup.of_isGleasonMetric`). *Route:* by §1.2, `G⁰` is open and generated by
  `expOne (L(G))`; the conjugation action is a continuous homomorphism `Ad : G⁰ → GL(L(G))`
  whose kernel `Z` is the centre of `G⁰`. The group `G⁰ ⧸ Z` is locally compact and injects into
  `GL(L(G))`, so it is Lie by the first item. The group `Z` is a locally compact commutative
  group with no small subgroups, by §1.1, so it is Lie by LocallyCompactAbelianGroups §2.5. By
  the second item `G⁰` is Lie, and by the local criterion of §0.1 so is `G`.

*Needs:* §§0.1, 0.2, 1.1, 1.2; LocallyCompactAbelianGroups §2.5; RepresentationTheory/LieGroups
§§0.3, 2.2; Mathlib `Matrix.GeneralLinearGroup`.

**Checks.**

- The irrational winding `ℝ → 𝕋²`, `t ↦ (t, a t)`, is an injective continuous homomorphism of a
  locally compact group with image that is not closed; the first item gives the Lie structure
  of `ℝ`, not that of the closure of the image.
- `ℚ` with the discrete topology injects continuously into `ℝ = GL(1, ℝ)⁰`; it is Lie of
  dimension `0`. `ℚ` with the induced topology injects as well, is not locally compact and is
  not Lie.
- The Heisenberg group modulo its integer centre is a central extension of `ℝ²` by `Circle`
  that is Lie and has no faithful finite-dimensional representation, so the theorem is not
  obtained from the first item alone.

## Layer 2: groups with no small subgroups

### 2.1 From weak Gleason metrics to Gleason metrics

Prove that a locally compact group with a weak Gleason metric has a Gleason metric
(`exists_isGleasonMetric_of_isWeakGleasonMetric`; Tao, *Hilbert's Fifth Problem and Related
Topics*, Ch. 5, §5.2).

*Route.* Fix a left Haar measure and write `∂_g f = f - f (g⁻¹ * ·)` for a function `f` on `G`.
For a bump function `ψ` built from the metric and its convolution `φ = ψ ∗ ψ`, the difference
`‖∂_g ψ‖_∞` is at most a multiple of `‖g‖`, the escape property gives a bound from below for
`‖∂_g φ‖_∞` by a multiple of `‖g‖` for small `g`, and the second differences of a convolution
satisfy `‖∂_g ∂_h φ‖_∞ ≤ C ‖g‖ ‖h‖`. The commutator estimate follows by writing
`∂_{⁅g, h⁆} φ` through second differences.

*Needs:* §§0.3, 1.1; Mathlib `MeasureTheory.Measure.haar`, `MeasureTheory.convolution`.

**Checks.**

- On `Multiplicative ℝ` a weak Gleason metric is already a Gleason metric, commutators being
  trivial.
- The metric `√‖x - y‖` on `Multiplicative ℝ` is left-invariant and induces the topology, and
  it is not a weak Gleason metric; the theorem does not apply to it, although the group has the
  Gleason metric `‖x - y‖`.

### 2.2 Escape norms

For a set `U ⊆ G` containing `1` define the *escape norm*
`escapeNorm U g = inf {1 / (n + 1) | n : ℕ, ∀ i ≤ n, g ^ i ∈ U}`, so that
`escapeNorm U g = 1` when `g ∉ U` and `escapeNorm U g = 0` exactly when every power of `g` lies
in `U`. Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 5, §5.3):

- `escapeNorm U g⁻¹ = escapeNorm U g` for symmetric `U`; `escapeNorm U g ≤ escapeNorm V g` for
  `V ⊆ U`; and if `U` is a compact neighbourhood of `1` containing no subgroup other than `⊥`
  then `escapeNorm U g = 0` only for `g = 1`;
- **comparison.** If `IsWeakGleasonMetric d C`, there are `ε > 0` and `M` such that for
  `U = {g | ‖g‖ ≤ ε}` and all `g ∈ U`, `M⁻¹ * ‖g‖ ≤ escapeNorm U g ≤ M * ‖g‖`;
- **theorem.** A locally compact first countable group with no small subgroups has a weak
  Gleason metric (`exists_isWeakGleasonMetric_of_hasNoSmallSubgroups`). *Route:* for a suitable
  compact neighbourhood `U` of `1` containing no nontrivial subgroup, prove with the convolution
  estimates of §2.1 that there is `M` with
  `escapeNorm U (g_1 * ⋯ * g_n) ≤ M * ∑ i, escapeNorm U (g_i)` for all finite products; then
  `‖g‖ = inf {∑ i, escapeNorm U (g_i) | g = g_1 * ⋯ * g_n}` is comparable to `escapeNorm U`,
  and `d g h = ‖g⁻¹ * h‖` is the metric.

*Needs:* §§0.3, 1.1, 2.1; LocallyCompactAbelianGroups §0.4; Mathlib `MeasureTheory.Measure.haar`.

**Checks.**

- In `Multiplicative ℝ` with `U = [-1, 1]`, `escapeNorm U x = 1 / (⌊1 / ‖x‖⌋ + 1)` for
  `0 < ‖x‖ ≤ 1`, which lies between `‖x‖ / 2` and `‖x‖`.
- In `ℤ_[p]` with `U = p ℤ_[p]`, a subgroup, the escape norm is `0` on `U` and `1` outside: the
  hypothesis that `U` contains no nontrivial subgroup is needed for definiteness.

### 2.3 The no small subgroups theorem and its consequences

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 3, §3.1, and Ch. 5, §§5.1–5.3):

- **Theorem.** A locally compact group satisfies `IsLieTopologicalGroup` if and only if it has no
  small subgroups (`isLieTopologicalGroup_iff_hasNoSmallSubgroups`). The forward direction is
  §0.1; the converse is §§0.3, 2.2, 2.1 and 1.3 in that order.
- **von Neumann.** A locally compact group `H` with an injective continuous homomorphism into a
  group satisfying `IsLieTopologicalGroup` satisfies it
  (`IsLieTopologicalGroup.of_injective`), because the absence of small subgroups pulls back
  along injective continuous homomorphisms (Tau Ceti `TauCeti.HasNoSmallSubgroups.of_injective`).
- **Extensions (Gleason).** If `G` is a locally compact group and `N` a closed normal subgroup
  such that `N` and `G ⧸ N` satisfy `IsLieTopologicalGroup`, then `G` does
  (`IsLieTopologicalGroup.of_extension`), by the extension property of
  LocallyCompactAbelianGroups §0.4.
- **Finite products and fibre products.** If `K₁`, `K₂` are closed normal subgroups of a locally
  compact group `G` with `G ⧸ K₁` and `G ⧸ K₂` Lie, then `G ⧸ (K₁ ⊓ K₂)` is Lie.
- **Agreement with the commutative case.** For a locally compact commutative group the theorem
  is the equivalence of (1) and (5) of LocallyCompactAbelianGroups §2.5.

*Needs:* §§0.1, 0.3, 1.3, 2.1, 2.2; LocallyCompactAbelianGroups §§0.4, 2.5; Tau Ceti
`TauCeti.HasNoSmallSubgroups.of_injective`.

**Checks.**

- Local compactness cannot be dropped: an infinite-dimensional Banach space has no small
  subgroups and is not Lie in the sense of this roadmap, and `ℚ` with the induced topology has no
  small subgroups.
- In the extension item `G` is assumed locally compact; this follows from the hypotheses on `N`
  and `G ⧸ N`, and is stated as a hypothesis so that the item rests on the theorem alone.
- `ℤ_[p]` and the solenoid `PontryaginDual ℚ` are locally compact with small subgroups, and are
  not Lie.

## Layer 3: the Gleason–Yamabe theorem

### 3.1 Compact groups

Let `G` be a compact Hausdorff group. Prove (Tao, *Hilbert's Fifth Problem and Related Topics*,
Ch. 4, §4.2):

- every neighbourhood of `1` contains a closed normal subgroup `K` such that `G ⧸ K` is
  isomorphic as a topological group to a closed subgroup of a unitary group `U(n)`, so that
  `G ⧸ K` is Lie (`exists_normal_quotient_linear_of_compact`). *Route:* by the Peter–Weyl
  theorem the finite-dimensional unitary representations separate the points of `G`; by
  compactness finitely many of them have the intersection of their kernels inside the given
  neighbourhood, and their direct sum is a continuous homomorphism to `U(n)` with that kernel
  and closed image;
- a compact group with no small subgroups is isomorphic to a closed subgroup of some `U(n)`;
- `G` is the inverse limit of the compact Lie groups `G ⧸ K` over the closed normal subgroups
  `K` with `G ⧸ K` Lie, ordered by reverse inclusion: the family is directed, by §2.3, has
  trivial intersection, and `G → lim G ⧸ K` is an isomorphism of topological groups.

*Needs:* §§0.1, 2.3; RepresentationTheory/CompactGroups §§0.1, 5.2; RepresentationTheory/LieGroups
§2.2; Mathlib `Matrix.unitaryGroup`.

**Checks.**

- For `G = ℤ_[p]` the subgroups `K` are the `p^n ℤ_[p]` and the quotients are finite cyclic.
- For `G` a countable product of copies of `SU(2)` the kernels of the projections to the finite
  subproducts are such subgroups `K`, and every neighbourhood of `1` contains one of them.

### 3.2 Subgroup trapping gives quotients with no small subgroups

`G` has the *subgroup trapping property* (`HasSubgroupTrapping G`) when for every neighbourhood
`U` of `1` there is a neighbourhood `V` of `1` such that the subgroup generated by all the
subgroups of `G` contained in `V` is contained in `U`. Prove (Tao, *Hilbert's Fifth Problem and
Related Topics*, Ch. 5, §5.4):

- a group with no small subgroups has the property, and so has a group with a basis of
  neighbourhoods of `1` consisting of subgroups; the property passes to subgroups;
- **Theorem.** If `G` is locally compact with the subgroup trapping property, then for every
  neighbourhood `U` of `1` there are an open subgroup `G'` of `G` and a compact normal subgroup
  `N` of `G'` with `N ⊆ U` such that `G' ⧸ N` has no small subgroups
  (`exists_openSubgroup_quotient_hasNoSmallSubgroups`). *Route:* take `U` compact and `V`
  trapping for `U`; the closure `H` of the group generated by the subgroups inside `V` is a
  compact subgroup inside `U`. Apply §3.1 to `H` to get a small compact `N`, normal in `H`, with
  `H ⧸ N` Lie, and take for `G'` an open subgroup of `G` that normalizes `N`.

*Needs:* §§0.3, 2.3, 3.1; LocallyCompactAbelianGroups §0.4; Mathlib `Subgroup.closure`,
`OpenSubgroup`.

**Checks.**

- `ℤ_[p]` has the property with `V = U` a subgroup `p^n ℤ_[p]`; the theorem gives `G' = G` and
  `N = p^n ℤ_[p]`, with finite quotient.
- For a Lie group, `V` can be any neighbourhood of `1` containing no nontrivial subgroup, and
  the theorem holds with `G' = G` and `N = ⊥`.

### 3.3 Every locally compact group has the subgroup trapping property

Prove that every locally compact first countable group has the subgroup trapping property
(`hasSubgroupTrapping_of_locallyCompact`; Tao, *Hilbert's Fifth Problem and Related Topics*,
Ch. 5, §5.5).

*Route.* Argue by contradiction along a sequence of finite families of subgroups inside
shrinking neighbourhoods whose products leave `U`, with the escape norms of §2.2 and the
convolution estimates of §2.1 applied to bump functions averaged over compact subgroups.

*Needs:* §§0.3, 2.1, 2.2, 3.1; Mathlib `MeasureTheory.Measure.haar`.

**Checks.**

- For `G` with no small subgroups the statement is immediate, with `V` containing no nontrivial
  subgroup.
- For a compact group it follows from §3.1: choose a closed normal `K ⊆ U` with `G ⧸ K` Lie and
  let `V` be the preimage of a neighbourhood of `1` in `G ⧸ K` containing no nontrivial
  subgroup. Every subgroup inside `V` lies in `K`, so the group they generate lies in `U`.

### 3.4 The Gleason–Yamabe theorem

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 5, §5.1 for the reduction, and
Ch. 6, §6.1; Gleason, *Groups without small subgroups*; Yamabe, *A generalization of a theorem of
Gleason*):

1. **Gleason–Yamabe.** Let `G` be a locally compact group and `U` a neighbourhood of `1`. There
   are an open subgroup `G'` of `G` and a compact subgroup `K ⊆ U`, normal in `G'`, such that
   `G' ⧸ K` satisfies `IsLieTopologicalGroup` (`exists_openSubgroup_quotient_isLie`). *Route:*
   by §0.3 pass to a σ-compact open subgroup and to a metrizable quotient by a compact normal
   subgroup inside `U`; apply §§3.3 and 3.2 there, then §2.3; pull back.
2. **Almost connected groups.** If `G ⧸ G⁰` is compact, every neighbourhood `U` of `1` contains
   a compact normal subgroup `K` of `G` with `G ⧸ K` Lie
   (`exists_normal_quotient_isLie_of_almostConnected`). *Route:* an open subgroup `G'` of `G`
   contains `G⁰` and has finite index; let `N` be the intersection of its conjugates and `K'`
   the intersection of the finitely many conjugates of `K ⊓ N` under `G`; then `N ⧸ K'` injects
   into a finite product of copies of Lie groups, so it is Lie by §2.3, and it is open in
   `G ⧸ K'`.
3. **A uniform open subgroup.** Every locally compact group `G` has an open subgroup `G'` that
   is almost connected (`exists_openSubgroup_almostConnected`), by van Dantzig's theorem applied
   to the totally disconnected group `G ⧸ G⁰`. For such a `G'`, item 2 gives compact normal
   subgroups of `G'` inside every neighbourhood of `1` with Lie quotients.
4. **Inverse limits.** If `G` is almost connected, the compact normal subgroups `K` with `G ⧸ K`
   Lie form a family directed by reverse inclusion with trivial intersection, and the canonical
   map from `G` to the inverse limit of the groups `G ⧸ K` is an isomorphism of topological
   groups. Each `G ⧸ K` has finitely many connected components.
5. **Connected groups.** A connected locally compact group is σ-compact, and if it has no
   nontrivial compact normal subgroup it is Lie.

*Needs:* §§0.1, 0.3, 2.3, 3.2, 3.3; Mathlib `Subgroup.connectedComponentOfOne`,
`Subgroup.normalCore`; Tau Ceti
`TauCeti.IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae`,
`TauCeti.exists_compact_normal_subgroup_quotient_metrizable`.

**Checks.**

- For `G = ℤ_[p]` item 1 gives `G' = G` and `K = p^n ℤ_[p]`.
- The open subgroup is needed in item 1. Let `G` be the semidirect product of `ℤ`, discrete,
  acting by the shift on the compact group `A = ℤ → ZMod 2`. A compact normal subgroup of `G`
  is a closed shift-invariant subgroup of `A`; one contained in the neighbourhood
  `{x ∈ A | x 0 = 0}` of the identity is trivial, and `G` itself is not Lie, since `A` has small
  subgroups. The open subgroup `G' = A` works, with `K` the subgroup of the `x` vanishing on
  `[-m, m]`.
- For a Lie group item 1 holds with `G' = G` and `K = ⊥`.

## Layer 4: locally Euclidean groups and transitive actions

### 4.1 Locally Euclidean groups

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 6, §§6.2–6.3; Gleason, *Groups
without small subgroups*; Montgomery and Zippin, *Small subgroups of finite-dimensional
groups*):

- a topological group `G` with a `ChartedSpace (EuclideanSpace ℝ (Fin n)) G` is Hausdorff,
  locally compact, locally connected and first countable;
- **Hilbert's fifth problem.** Such a group has no small subgroups, hence satisfies
  `IsLieTopologicalGroup`, with `lieDim G = n`
  (`isLieTopologicalGroup_of_chartedSpace`). *Route:* by §3.4 there are an open subgroup `G'`
  and a compact normal `K ≤ G'` inside a chart domain with `G' ⧸ K` Lie. Invariance of domain
  (Tau Ceti `Continuous.isOpenEmbedding_of_injective`) is used to show that `K` is trivial once
  `U` is small enough.

*Needs:* §§0.1, 2.3, 3.4; Mathlib `ChartedSpace`; Tau Ceti
`Continuous.isOpenEmbedding_of_injective`, `Homeomorph.finrank_eq_of_chartedSpace`.

**Checks.**

- The theorem concerns the topological group: on `ℝ` the chart `x ↦ x ^ 3` gives a smooth
  structure for which addition is not smooth, and the theorem asserts the existence of another
  charted space structure, with the same topology, for which it is.
- The line with two origins is locally Euclidean and not Hausdorff; it carries no structure of
  topological group.

### 4.2 Transitive actions on manifolds

Let `G` be a locally compact σ-compact group acting continuously on a connected Hausdorff space
`M` with a `ChartedSpace (EuclideanSpace ℝ (Fin n)) M`, transitively and faithfully. Prove that
`G` satisfies `IsLieTopologicalGroup` (`isLieTopologicalGroup_of_transitive_faithful`; Tao,
*Hilbert's Fifth Problem and Related Topics*, Ch. 6, §6.4; Montgomery and Zippin, *Topological
Transformation Groups*).

Prove first that for a point `x₀` the orbit map `G ⧸ stabilizer G x₀ → M` is a homeomorphism,
by the Baire category theorem, `G` being σ-compact and `M` locally compact and Hausdorff.

*Needs:* §§0.1, 2.3, 3.4, 4.1; Mathlib `MulAction.IsPretransitive`, `FaithfulSMul`,
`ContinuousSMul`, `BaireSpace`; Tau Ceti `Continuous.isOpenEmbedding_of_injective`.

**Checks.**

- `SO(3)` on the sphere and the affine group on `ℝ^n` are instances with `G` already Lie.
- Faithfulness is needed: `ℤ_[p] × ℝ` acts transitively on `ℝ` through the second factor.
- σ-compactness is needed for the orbit map: `ℝ` with the discrete topology acts continuously,
  faithfully and transitively on `ℝ` by translations, and is Lie of dimension `0`, while the
  orbit map from the discrete `ℝ` is not a homeomorphism. The conclusion holds and the first
  auxiliary item fails.

## Scope and ownership

This roadmap owns:

- the predicate `IsLieTopologicalGroup` and its permanence properties (§0.1);
- the space `L(G)` of one-parameter subgroups of a topological group, its actions and
  `expOne` (§0.2), and its vector space structure for groups with a Gleason metric (§1.2);
- left-invariant metrics from the Birkhoff–Kakutani theorem (§0.3);
- Gleason metrics, weak Gleason metrics, escape norms and the subgroup trapping property
  (Layers 1 to 3);
- the theorems that a locally compact group is Lie if and only if it has no small subgroups,
  with the theorems of von Neumann and of Gleason on extensions (§2.3);
- the Gleason–Yamabe theorem and its forms for almost connected groups (§3.4);
- the solution of Hilbert's fifth problem for locally Euclidean groups and the theorem on
  transitive actions (Layer 4).

The following belong elsewhere.

- The predicate `HasNoSmallSubgroups`, its permanence for subgroups, products, open subgroups
  and extensions, and the classification of locally compact commutative groups with no small
  subgroups belong to LocallyCompactAbelianGroups §§0.4 and 2.5.
- The Lie algebra, the exponential map, one-parameter subgroups of a Lie group, the
  closed-subgroup theorem and homogeneous spaces belong to RepresentationTheory/LieGroups.
- Haar measure of a compact group and the Peter–Weyl theorem belong to
  RepresentationTheory/CompactGroups.
- Metrizability of first countable groups, the Kakutani–Kodaira theorem, van Dantzig's theorem,
  automatic smoothness of continuous homomorphisms of Lie groups and invariance of domain are
  Tau Ceti library results, used as stated in the supplier contracts.
- Local groups, approximate groups and ultraproducts of groups, the Montgomery–Zippin theory of
  groups of finite topological dimension, the Hilbert–Smith conjecture, and Iwasawa's structure
  theory of connected locally compact groups by maximal compact subgroups are not part of this
  roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Geometry/Manifold/Algebra/LieGroup.lean`: `LieGroup`.
  `Mathlib/Geometry/Manifold/ChartedSpace.lean`: `ChartedSpace`.
- `Mathlib/Topology/Algebra/ContinuousMonoidHom.lean`: `ContinuousMonoidHom` and its compact-open
  topology.
- `Mathlib/Topology/Algebra/Module/FiniteDimension.lean`:
  `FiniteDimensional.of_locallyCompactSpace`.
- `Mathlib/Topology/Algebra/Group/Basic.lean`: `Subgroup.connectedComponentOfOne`.
  `Mathlib/Topology/Algebra/OpenSubgroup.lean`: `OpenSubgroup`.
- `Mathlib/Algebra/Group/Commutator.lean`: `commutatorElement`.
- `Mathlib/MeasureTheory/Measure/Haar/Basic.lean`: `MeasureTheory.Measure.haar`.
  `Mathlib/Analysis/Convolution.lean`: `MeasureTheory.convolution`.
- `Mathlib/Topology/Baire/Lemmas.lean`: the Baire category theorem for `BaireSpace`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`: `TauCeti.HasNoSmallSubgroups`,
  `HasNoSmallSubgroups.of_injective`, `HasNoSmallSubgroups.subgroup`,
  `hasNoSmallSubgroups_prod_iff`.
- `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`: `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`.
- `TauCeti/Geometry/Lie/AutomaticSmoothness.lean`:
  `TauCeti.Lie.contMDiff_of_continuous_monoidHom`, `ContinuousMulEquiv.toDiffeomorph`.
- `TauCeti/Topology/Algebra/Group/Metrizable.lean`: `IsTopologicalGroup.metrizableSpace`.
- `TauCeti/Topology/Algebra/Group/KakutaniKodaira.lean`:
  `TauCeti.exists_compact_normal_subgroup_quotient_metrizable`.
- `TauCeti/Topology/Algebra/Group/OpenSubgroup/Compact.lean`:
  `TauCeti.IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae`.
- `TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean`:
  `Continuous.isOpenEmbedding_of_injective`.
  `TauCeti/Geometry/Manifold/InvarianceOfDomain.lean`: `Homeomorph.finrank_eq_of_chartedSpace`.

### From TauCetiRoadmap.LocallyCompactAbelianGroups

- §0.4: `HasNoSmallSubgroups` for arbitrary topological groups; a subgroup, a product, and a
  group with an open subgroup with no small subgroups have none; if `N` and `G ⧸ N` have none,
  neither has `G`; a Hausdorff Lie group has none.
- §2.5: a locally compact commutative group with no small subgroups is isomorphic to
  `ℝ^m × 𝕋^n × D` with `D` discrete, and carries a Lie group structure.

### From TauCetiRoadmap.RepresentationTheory/LieGroups

- §0.3: `oneParameterSubgroup` and the bijection between the Lie algebra and the continuous
  one-parameter subgroups.
- §2.2: a closed subgroup of a finite-dimensional real Lie group is an embedded Lie subgroup.
- §6.2: the smooth quotient of a Lie group by a closed subgroup.

### From TauCetiRoadmap.RepresentationTheory/CompactGroups

- §0.1: the Haar probability measure. §5.2: the representative functions are dense in `C(G)`,
  so the finite-dimensional unitary representations separate points.

## References

- A. M. Gleason, *Groups without small subgroups*, Ann. of Math. 56 (1952), 193–212.
- D. Montgomery and L. Zippin, *Small subgroups of finite-dimensional groups*, Ann. of Math. 56
  (1952), 213–241.
- D. Montgomery and L. Zippin, *Topological Transformation Groups*, Interscience, 1955.
- T. Tao, *Hilbert's Fifth Problem and Related Topics*, Graduate Studies in Mathematics 153,
  American Mathematical Society, 2014: Ch. 2; Ch. 3, §§3.1–3.3; Ch. 4, §4.2; Ch. 5, §§5.1–5.5;
  Ch. 6, §§6.1–6.4.
- H. Yamabe, *A generalization of a theorem of Gleason*, Ann. of Math. 58 (1953), 351–365.
