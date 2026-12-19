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
exponential map, one-parameter subgroups and closed subgroups of a Lie group.
[LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) owns the predicate
`HasNoSmallSubgroups` and proves the commutative case of the second headline theorem by duality;
this roadmap uses that case and proves the general one. The Tau Ceti library supplies the
metrizability theorem of Birkhoff and Kakutani, the Kakutani–Kodaira theorem, van Dantzig's
theorem, the automatic smoothness of continuous homomorphisms of Lie groups, invariance of domain,
the Peter–Weyl theorem that small neighbourhoods of the identity in a compact group contain the
kernel of a unitary representation, and the compact case of the second headline theorem.

Layer 0 sets up the predicate, the space `L(G)` and invariant metrics. Layer 1 passes from a
Gleason metric to a Lie structure. Layer 2 builds Gleason metrics on groups with no small
subgroups. Layer 3 proves the Gleason–Yamabe theorem. Layer 4 proves the theorems on locally
Euclidean groups and on transitive actions.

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
  `‖g * h‖ ≤ ‖g‖ + ‖h‖`. Metrics are passed as functions with stated properties
  (`IsLeftInvariantMetric d` for a left-invariant metric inducing the topology), not as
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
  topological groups (Tau Ceti `ContinuousMulEquiv.lieGroup_pullbackChartedSpace`), and the
  *dimension* `dim G` of a group satisfying it, the number `d`, is well defined.
- A group satisfying the predicate is Hausdorff, locally compact, locally connected, first
  countable, and has no small subgroups (LocallyCompactAbelianGroups §0.4; Tau Ceti
  `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`, applied to the structure the predicate
  provides); `G⁰` is open.
- **Examples.** A discrete group satisfies the predicate with `d = 0`, and conversely
  `dim G = 0` exactly when `G` is discrete. `Multiplicative E` for a finite-dimensional real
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
  it: by RepresentationTheory/LieGroups §2.2 (Tau Ceti
  `TauCeti.Lie.EmbeddedLieSubgroupData.ofIsClosed`, with no countability hypothesis) it is a Lie
  group modelled on its Lie algebra, and Tau Ceti
  `TauCeti.exists_chartedSpace_euclideanSpace_lieGroup` moves the model to a Euclidean space.
- **Quotients.** If `G` satisfies the predicate and `N` is a closed normal subgroup, `G ⧸ N`
  satisfies it (Tau Ceti `Subgroup.lieGroup_quotientOfIsClosed`, with the model moved to a
  Euclidean space by `TauCeti.exists_chartedSpace_euclideanSpace_lieGroup`) and
  `dim (G ⧸ N) = dim G - dim N` (Tau Ceti
  `Subgroup.finrank_quotientModelSpace_add_finrank_lieSubalgebraOfSubgroup`, with `dim N` the
  dimension of the Lie algebra of `N` by RepresentationTheory/LieGroups §2.2).

(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 2 and Ch. 3, §3.1.)

*Needs:* LocallyCompactAbelianGroups §0.4; RepresentationTheory/LieGroups §2.2; Mathlib
`LieGroup`, `ChartedSpace`, `Subgroup.connectedComponentOfOne`; Tau Ceti
`TauCeti.Lie.contMDiff_of_continuous_monoidHom`, `ContinuousMulEquiv.toDiffeomorph`,
`Homeomorph.finrank_eq_of_chartedSpace`, `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`,
`ContinuousMulEquiv.lieGroup_pullbackChartedSpace`,
`TauCeti.Lie.EmbeddedLieSubgroupData.ofIsClosed`,
`TauCeti.exists_chartedSpace_euclideanSpace_lieGroup`, `Subgroup.lieGroup_quotientOfIsClosed`,
`Subgroup.finrank_quotientModelSpace_add_finrank_lieSubalgebraOfSubgroup`.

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
- The *exponential* `L(G) → G`, `φ ↦ φ 1`, is continuous, and `(g • φ) 1 = g * φ 1 * g⁻¹`.
- A continuous homomorphism `f : G →ₜ* H` induces a continuous map `L(f) : L(G) → L(H)`,
  equivariant for the actions of `ℝ`, with `L(f) φ 1 = f (φ 1)`. If `f` is injective,
  so is `L(f)`.
- Two one-parameter subgroups that agree on a neighbourhood of `0` in `ℝ` are equal, and if `G`
  is Hausdorff a one-parameter subgroup is determined by its values at the points `1 / n`,
  `n ≥ 1`.
- **Lie groups.** If `G` satisfies `IsLieTopologicalGroup`, the map `X ↦ oneParameterSubgroup X`
  of RepresentationTheory/LieGroups §0.3 is a homeomorphism from the Lie algebra onto `L(G)`,
  linear for the action of `ℝ`, carrying the Lie group exponential to the exponential of `L(G)`.

(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 2 and Ch. 3, §3.3.)

*Needs:* §0.1; RepresentationTheory/LieGroups §0.3; Mathlib `ContinuousMonoidHom`,
`ContinuousMap.compactOpen`.

**Checks.**

- `L(Multiplicative E)` for a finite-dimensional real normed space `E` is `E`, through
  `v ↦ (t ↦ t • v)`, and the exponential is the identity.
- `L(Circle)` is `ℝ` through `a ↦ (t ↦ exp (i a t))`, and the exponential is not injective.
- `L(ℤ_[p])`, for the additive group, is trivial, and `L(G)` is trivial for every totally
  disconnected `G`.
- For the solenoid `PontryaginDual ℚ`, with `ℚ` discrete, `L(G)` is `ℝ` and the exponential has
  dense image that is not open: the group is connected and has small subgroups.

### 0.3 Invariant metrics

Prove:

- **Birkhoff–Kakutani, with invariance.** A Hausdorff first countable topological group has a
  left-invariant metric `d` that induces its topology
  (`exists_leftInvariant_metric`). *Route:* choose symmetric neighbourhoods `V_n` of `1`
  forming a basis with `V_(n+1) * V_(n+1) * V_(n+1) ⊆ V_n`, set `ψ g = inf {2^(-n) | g ∈ V_n}` and
  `‖g‖ = inf {∑ i, ψ (g_i) | g = g_1 * ⋯ * g_m}`; then `ψ g / 2 ≤ ‖g‖ ≤ ψ g`.
- **Reduction to the metrizable case.** A locally compact group has an open subgroup that is
  σ-compact, namely the subgroup generated by a compact neighbourhood of `1` (Tau Ceti
  `IsSigmaCompact.exists_openSubgroup`, applied to the empty set). In a σ-compact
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
`TauCeti.exists_compact_normal_subgroup_quotient_metrizable`, `IsSigmaCompact.exists_openSubgroup`.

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
`‖g‖ = d g 1`, and let `C > 0`. Define (Tao, *Hilbert's Fifth Problem and Related Topics*: for
Gleason metrics the introduction to Ch. 3, Definition 1.3.8 of the preliminary version; for weak
Gleason metrics Ch. 5, §5.2):

- `IsWeakGleasonMetric d C`: `d` is such a metric, and the **escape property** holds: for all
  `g : G` and `n ≥ 1` with `n * ‖g‖ ≤ 1 / C`, `‖g ^ n‖ ≥ n * ‖g‖ / C`;
- `IsGleasonMetric d C`: `IsWeakGleasonMetric d C`, and the **commutator estimate** holds: for
  all `g h : G` with `‖g‖ ≤ 1 / C` and `‖h‖ ≤ 1 / C`, `‖⁅g, h⁆‖ ≤ C * ‖g‖ * ‖h‖`.

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 3, §3.3; for the NSS item Ch. 5,
§5.3, Exercise 1.5.7 of the preliminary version):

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
  for `g = p ^ k` and `n = p ^ m` with `p ^ (2 * m) > C` and `p ^ (k - m) ≥ C`, so that
  `n * ‖g‖ ≤ 1 / C`, `‖n • g‖ = p ^ (-(k + m))`, which is smaller than
  `n * ‖g‖ / C = p ^ (m - k) / C`.
- On `Circle` the arc-length metric is a Gleason metric with `C = 1`: `‖g ^ n‖ = n * ‖g‖` when
  `n * ‖g‖ ≤ 1`.

### 1.2 The space of one-parameter subgroups

Let `G` be a locally compact group with `IsGleasonMetric d C`. Prove (Tao, *Hilbert's Fifth
Problem and Related Topics*, Ch. 3, §§3.2–3.3):

- **Compactness.** If `g_n → 1` in `G` and `N_n → ∞` are natural numbers with `N_n * ‖g_n‖`
  bounded, then a subsequence of the maps `t ↦ g_n ^ ⌊t * N_n⌋₊`, `t ≥ 0`, converges locally
  uniformly to the restriction of a one-parameter subgroup. *Route:* the bounds of §1.1 make the
  family equicontinuous up to errors tending to `0`, and closed balls of small radius are compact.
  Hence `L(G)` is not trivial when `G` is not discrete.
- **Vector space.** For `φ ψ : L(G)` the limit
  `(φ + ψ) t = lim_{n → ∞} (φ (t / n) * ψ (t / n)) ^ n` exists locally uniformly in `t` and is a
  one-parameter subgroup; with this addition and the action of `ℝ` of §0.2, `L(G)` is a real
  topological vector space. The conjugation action of `G` is linear.
- **Finite dimension.** `L(G)` is Hausdorff and locally compact, hence finite-dimensional
  (Mathlib `FiniteDimensional.of_locallyCompactSpace`).
- **The exponential is a local homeomorphism.** There are a neighbourhood `V` of `0` in `L(G)`
  and a neighbourhood `U` of `1` in `G` such that the exponential `φ ↦ φ 1` restricts to a
  homeomorphism of `V` onto `U`. In particular there is `ε > 0` such that every `g`
  with `‖g‖ < ε` lies on a one-parameter subgroup, `G` is locally connected and `G⁰` is open.

*Needs:* §§0.2, 1.1; Mathlib `FiniteDimensional.of_locallyCompactSpace`,
`ArzelaAscoli.isCompact_of_equicontinuous`, `Nat.floor`.

**Checks.**

- For `G = Multiplicative E` everything is the identity: `L(G) = E` with its own addition.
- For a discrete `G`, `L(G)` is the zero space, `ε` can be taken to be `1` and `U = {1}`.
- Local compactness is used: on an infinite-dimensional Banach space `E` the norm metric is a
  Gleason metric and `L(Multiplicative E) = E` is not finite-dimensional.

### 1.3 Criteria for Lie structure and the theorem

Prove the following (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 2, Ch. 3, §§3.1
and 3.3, and Ch. 16; in the numbering of the preliminary version described in References:
Exercise 1.2.17, Theorems 1.3.4, 1.3.9 and 1.3.16, Lemma 1.3.14, Exercise 1.3.4, Theorem 2.6.1
and Lemma 2.6.5).

- **Local Lie structure** (Exercise 1.2.17). Let `G` be a topological group, `W` an open
  neighbourhood of `1` and `χ : W → EuclideanSpace ℝ (Fin d)` a homeomorphism onto an open set
  such that `(x, y) ↦ χ (χ⁻¹ x * χ⁻¹ y)` is smooth on the open set of pairs with
  `χ⁻¹ x * χ⁻¹ y ∈ W`, and `x ↦ χ (χ⁻¹ x)⁻¹` is smooth on the open set where
  `(χ⁻¹ x)⁻¹ ∈ W`. Then `IsLieTopologicalGroup G`. *Route:*
  shrink `W` to `W ∩ W⁻¹`; the subgroup `G₁` generated by `W` is open. Give `G₁` the charts
  `g * u ↦ χ u`, `u ∈ W`. A transition map is `u ↦ a * u` near a point `u₀` with
  `a * u₀ = v₀ ∈ W`, and `a * u = v₀ * (u₀⁻¹ * u)` is a composite of local multiplications, so
  it is smooth. Conjugation by an element of `W` is smooth near `1` for the same reason, hence so
  is conjugation by any element of `G₁`, and multiplication
  `(g * u, g' * u') ↦ g * g' * (g'⁻¹ * u * g') * u'` is smooth. Conclude with the local
  criterion of §0.1.
- **Discrete kernels.** If `Λ` is a discrete normal subgroup of a topological group `G` and
  `G ⧸ Λ` satisfies `IsLieTopologicalGroup`, so does `G`. *Route:* the projection `G → G ⧸ Λ` is a
  multiplicative local homeomorphism (Tau Ceti `Subgroup.isLocalHomeomorph_quotientMk`), and the
  charts of `G ⧸ Λ` pulled back along it (Tau Ceti `IsLocalHomeomorph.chartedSpaceComap`) make `G`
  a Lie group over the same model (Tau Ceti `IsLocalHomeomorph.lieGroup_chartedSpaceComap`).
- **von Neumann, linear case** (Theorem 1.3.4 with target `GL(n, ℝ)`). Let `H` be a locally
  compact group and `ρ : H →* GL (Fin n) ℝ` (Mathlib `Matrix.GeneralLinearGroup`) an injective
  continuous homomorphism. Then `H` satisfies `IsLieTopologicalGroup`. *Route* (Theorem 1.3.16 and
  Exercise 1.3.4): fix a compact neighbourhood `K` of `1` in `H`, so that `ρ` restricts to a
  homeomorphism of `K` onto the compact set `ρ K`. Let `𝔥` be the set of matrices `X` with
  `exp (t • X) ∈ ρ K` for all sufficiently small `|t|` (the local Lie algebra of Exercise
  1.3.4(ii)); equivalently, `𝔥` is the set of `X` such that `t ↦ exp (t • X)` is `ρ ∘ φ` for some
  `φ : L(H)` (§0.2 and RepresentationTheory/LieGroups §0.3). Since `ρ H` need not be closed, limits
  are kept inside the compact set `ρ K` by the following: for a compact neighbourhood `W` of `1` in
  `H`, the compact set `K * W \ interior K` does not contain `1`, so its image under `ρ` misses a
  neighbourhood `B` of `1`; hence if `h_0 = 1, h_1, …, h_r` in `H` satisfy `h_(i+1) ∈ h_i * W` and
  `ρ h_i ∈ B` for all `i`, every `h_i` lies in `K`, and so does every point of a continuous path in
  `H` from `1` whose image under `ρ` stays in `B`. Prove that `𝔥` is a linear subspace: for
  `X, Y ∈ 𝔥`, with `φ_X, φ_Y : L(H)` such that `ρ (φ_X s) = exp (s • X)` and
  `ρ (φ_Y s) = exp (s • Y)`, and for small `|t|`, the path `s ↦ (φ_X (s / n) * φ_Y (s / n)) ^ n`,
  `s` between `0` and `t`, has image under `ρ` within `exp (|t| * (‖X‖ + ‖Y‖)) - 1` of `1` in
  operator norm, so it stays in `K` for all `n`, and the Trotter formula (Tau Ceti
  `tendsto_lieExp_smul_mul_lieExp_smul_pow`, through the matrix form of
  RepresentationTheory/LieGroups §0.4) puts `exp (t • (X + Y))` in the closed set `ρ K`. The same
  path argument applied to `s ↦ φ_X s`, `s ∈ [0, 1]`, gives `exp X ∈ ρ K` for all small `X ∈ 𝔥`
  (Exercise 1.3.4(iii)). Choose a complement `𝔨` of `𝔥`; the map `Φ (Y, Z) = exp Y * exp Z` on
  `𝔥 × 𝔨` is a local diffeomorphism at `0` (Mathlib `HasStrictFDerivAt.toOpenPartialHomeomorph`),
  and the argument of Lemma 1.3.14, with the discrete form of the path argument for the powers
  `exp (Z_i) ^ j`, `j ≤ t / ‖Z_i‖`, in place of the closedness of the subgroup, gives neighbourhoods
  `V` of `0` in `𝔥` and `U` of `1` in `H` such that `X ↦ ρ⁻¹ (exp X)` is a homeomorphism of `V` onto
  `U` (Exercise 1.3.4(iv)). Its inverse `χ` satisfies the first item: in this chart multiplication
  is `(X, X') ↦ pr₁ (Φ⁻¹ (exp X * exp X'))` and inversion is `X ↦ -X`. The definition of `𝔥` is
  local in `t`: the set of `X` with `exp (t • X)` in the image of `ρ` for all `t` can be larger when
  `ρ` is not a homeomorphism onto its image (second Check).
- **Central extensions** (Theorem 2.6.1). Let `G` be a locally compact group and `N` a closed
  subgroup contained in the centre of `G`. If `N` and `G ⧸ N` satisfy `IsLieTopologicalGroup`,
  so does `G` (`IsLieTopologicalGroup.of_central_extension`). Write `q : G → G ⧸ N`. *Route*
  (Lemma 2.6.5 and Subsection 2.6.2 of the preliminary version, following Gleason and
  Kuranishi):
  1. *Reduction to a torus.* `N⁰` is open in `N` and normal in `G`, and `G ⧸ N⁰ → G ⧸ N` has the
     discrete kernel `N ⧸ N⁰`, so `G ⧸ N⁰` is Lie by the second item. By LocallyCompactAbelianGroups
     §2.5, `N⁰ ≅ ℝ^a × 𝕋^b`; let `Λ ≅ ℤ^a` be the lattice in the factor `ℝ^a`. Then `Λ` is a
     discrete central subgroup of `G`, `G ⧸ Λ` is a central extension of `G ⧸ N⁰` by
     `N⁰ ⧸ Λ ≅ 𝕋^(a+b)`, and `G` is Lie if `G ⧸ Λ` is, by the second item. So assume
     `N ≅ 𝕋^m`, through `ρ : N ≃ₜ* 𝕋^m ⊆ ℂ^m`.
  2. *A local section.* Extend `ρ` to a continuous `F₀ : G → ℂ^m` (Mathlib
     `ContinuousMap.exists_extension` in the compact Hausdorff space `OnePoint G`). Average with
     the Haar probability measure `μ_N` of `N`:
     `F₁ g = ∫ k, ρ(k)⁻¹ • F₀ (g * k) ∂μ_N`, so that `F₁ (g * k) = ρ k • F₁ g` and `F₁ = ρ` on
     `N`. On the open `N`-invariant set `O ⊇ N` where no coordinate of `F₁` vanishes, the
     normalized map `F₂ : O → 𝕋^m` is equivariant in the same way, and
     `s (q g) = g * (ρ⁻¹ (F₂ g))⁻¹` is a continuous section of `q` over the open set `q O`, with
     `s 1 = 1`.
  3. *Smoothing the cocycle.* The cocycle `c (h₁, h₂) = s h₁ * s h₂ * (s (h₁ * h₂))⁻¹ ∈ N` is
     continuous near `(1, 1)`; in a logarithmic chart of `𝕋^m` it becomes an `ℝ^m`-valued local
     cocycle `c̃` with
     `c̃ (h₁, h₂) + c̃ (h₁ * h₂, h₃) = c̃ (h₁, h₂ * h₃) + c̃ (h₂, h₃)`. Average this identity
     in `h₃` against `η h₃ ∂μ`, where `μ` is a left Haar measure of the Lie group `G ⧸ N` and
     `η` a smooth bump at `1` (Mathlib `SmoothBumpFunction`) with `∫ η ∂μ = 1`:
     `c̃ (h₁, h₂) = F h₁ + F h₂ - F (h₁ * h₂) + Ψ (h₁, h₂)` with `F h = ∫ c̃ (h, k) η k ∂μ` and
     `Ψ (h₁, h₂) = ∫ c̃ (h₁, k) (η (h₂⁻¹ * k) - η k) ∂μ k`, which is smooth in `h₂`. A second
     averaging in the first variable against a right Haar measure gives a smooth local cocycle
     that differs from `c̃` by a local coboundary of a continuous function `f`.
  4. *Lie structure* (Lemma 2.6.5). Replacing `s` by `h ↦ s h * exp_N (f h)` makes the cocycle
     smooth. In the chart `s h * n ↦ (h, n)` near `1`, with charts of `G ⧸ N` and `N`,
     multiplication is `(h₁, n₁) (h₂, n₂) = (h₁ * h₂, c (h₁, h₂) * n₁ * n₂)`, because `N` is
     central, and inversion is similar; apply the first item.
- **Theorem** (Theorem 1.3.9). A locally compact group with a Gleason metric satisfies
  `IsLieTopologicalGroup` (`IsLieTopologicalGroup.of_isGleasonMetric`). *Route* (the outline at
  the start of Ch. 16): by §1.2, `L(G)` is a finite-dimensional real vector space, `G⁰` is open,
  and `G⁰` is generated by the image of a ball `V` around `0` under the exponential. The conjugation
  action of §0.2 is linear and continuous, so it gives a continuous homomorphism
  `Ad : G⁰ → GL(L(G))`, whose kernel is the centre `Z` of `G⁰`, a closed subgroup. The group
  `G⁰ ⧸ Z` is locally compact and injects continuously into `GL(L(G)) ≅ GL(d, ℝ)`, so it is Lie by
  the third item. The group `Z` is locally compact, commutative, and has no small subgroups, by §1.1
  and LocallyCompactAbelianGroups §0.4, so it is Lie by LocallyCompactAbelianGroups §2.5. By the
  fourth item `G⁰` is Lie, and by the local criterion of §0.1 so is `G`. Tao's own proof of Theorem
  1.3.9 shows instead that the exponential identifies a neighbourhood of `0` in `L(G)` with a
  `C^{1,1}` local group (Proposition 1.3.30) and applies Lemma 1.2.34; the route above replaces that
  `C^{1,1}` theory by the first four items.

*Needs:* §§0.1, 0.2, 1.1, 1.2; LocallyCompactAbelianGroups §§0.4, 2.5;
RepresentationTheory/LieGroups §§0.3, 0.4; Mathlib `Matrix.GeneralLinearGroup`,
`HasStrictFDerivAt.toOpenPartialHomeomorph`, `ContinuousMap.exists_extension`, `OnePoint`,
`MeasureTheory.Measure.haar`, `SmoothBumpFunction`; Tau Ceti
`tendsto_lieExp_smul_mul_lieExp_smul_pow`, `Subgroup.isLocalHomeomorph_quotientMk`,
`IsLocalHomeomorph.chartedSpaceComap`, `IsLocalHomeomorph.lieGroup_chartedSpaceComap`.

**Checks.**

- The irrational winding `ℝ → 𝕋²`, `t ↦ (t, a t)`, is an injective continuous homomorphism of a
  locally compact group with image that is not closed; the third item gives the Lie structure
  of `ℝ`, not that of the closure of the image, and `𝔥` is the line `ℝ (1, a)`.
- `ℝ` with the discrete topology injects continuously into `ℝ = GL(1, ℝ)⁰`; it is Lie of
  dimension `0`, and its local Lie algebra `𝔥` is `0`, while every `exp (t • X)` lies in the
  image. `ℚ` with the induced topology injects as well, is not locally compact and is not Lie.
- `ℤ ⊆ ℝ` is a discrete normal subgroup with quotient `Circle`, and the second item recovers the
  Lie structure of `ℝ`.
- The Heisenberg group modulo its integer centre is a central extension of `ℝ²` by `Circle`
  that is Lie and has no faithful finite-dimensional representation, so the theorem is not
  obtained from the third item alone.

## Layer 2: groups with no small subgroups

### 2.1 From weak Gleason metrics to Gleason metrics

Let `G` be a locally compact group with a left Haar measure `μ` (Mathlib
`MeasureTheory.Measure.haar`). For `f, ψ : G → ℝ` and `g : G` write `τ_g f = f (g⁻¹ * ·)`,
`∂_g f = f - τ_g f`, and define the convolution
`(f ⋆ ψ) x = ∫ y, f y * ψ (y⁻¹ * x) ∂μ` (Tao (1.48)). Mathlib's
`MeasureTheory.convolution` is written with subtraction and does not apply to a noncommutative
`G`; Tau Ceti's `MeasureTheory.Lp.convolutionL` is the same convolution on `Lᵖ` classes, and
`f ⋆ ψ` is its pointwise form, needed here because the estimates below are suprema over
every point. For a bounded `ψ` put `‖g‖_ψ = sup_x |∂_g ψ x|` and `d_ψ g h = ‖g⁻¹ * h‖_ψ`
(Definition 1.5.1, where `ψ` is nonnegative). Prove (Tao, *Hilbert's Fifth Problem and
Related Topics*, Ch. 5, §5.2; Definition 1.5.1, Exercise 1.5.1, (1.46)–(1.51) and Theorem 1.5.5
of the preliminary version):

- **Convolution.** If `f` is integrable and `ψ` is bounded and measurable, `f ⋆ ψ` is
  continuous, with support in `tsupport f * tsupport ψ` (Tau Ceti
  `TauCeti.support_integral_subset_mul`); the proof writes
  `(f ⋆ ψ) (a * x) - (f ⋆ ψ) x = ∫ (f (a * y) - f y) ψ (y⁻¹ * x) ∂μ y` and uses
  the continuity of left translation in `L¹(μ)` (Tau Ceti
  `MeasureTheory.Lp.continuous_leftTranslation_apply`). Moreover
  `τ_h (f ⋆ ψ) = (τ_h f) ⋆ ψ`, hence `∂_h (f ⋆ ψ) = (∂_h f) ⋆ ψ` (1.50), and
  `∂_g ∂_h (f ⋆ ψ) x = ∫ (∂_h f) y * (∂_(y⁻¹ * g * y) ψ) (y⁻¹ * x) ∂μ y` (1.51).
- **Test-function metrics** (Exercise 1.5.1). For bounded nonnegative `ψ`, `d_ψ` is a
  left-invariant pseudometric with
  `‖g⁻¹‖_ψ = ‖g‖_ψ`, `‖g * h‖_ψ ≤ ‖g‖_ψ + ‖h‖_ψ` and `‖g‖_ψ ≤ sup |ψ|`; it is continuous when
  `ψ` is continuous with compact support; and since `τ_g τ_h = τ_(g * h)`,
  `‖⁅g⁻¹, h⁻¹⁆‖_ψ = sup_x |∂_g ∂_h ψ x - ∂_h ∂_g ψ x|`, where `⁅g⁻¹, h⁻¹⁆ = g⁻¹ * h⁻¹ * g * h`.
  The same identity for `⁅g, h⁆`, a conjugate of `⁅g⁻¹, h⁻¹⁆`, is false in general: `‖·‖_ψ` is
  not invariant under conjugation (third Check).
- **Theorem** (Theorem 1.5.5: every weak Gleason metric is a Gleason metric after adjusting the
  constant). If `G` is locally compact and `IsWeakGleasonMetric d C`, then
  `IsGleasonMetric d C'` for some `C'`, for the same metric `d`
  (`IsWeakGleasonMetric.exists_isGleasonMetric`). The escape property in Tao's form (1.46) is
  the one of §1.1: `‖g ^ n‖ ≥ n * ‖g‖ / C` whenever `n ≥ 1` and `n * ‖g‖ ≤ 1 / C`.

*Route* for the theorem. Choose `ε > 0`, small in terms of `C`, such that the closed ball of
radius `4 * ε` about `1` is compact. Let `ψ x = max 0 (1 - ‖x‖ / ε)`; then
`sup |∂_g ψ| ≤ ‖g‖ / ε` for all `g` (1.47). Let `φ = ψ ⋆ ψ`, continuous, supported in
the closed ball of radius `2 * ε`, with `φ 1 > 0`.

1. *Conjugation estimate.* There is `A`, depending only on `C`, with `‖y⁻¹ * g * y‖ ≤ A * ‖g‖`
   whenever `‖g‖ ≤ ε` and `‖y‖ ≤ 2 * ε`. For `n` with `n * ‖g‖ ≤ ε`, every power
   `(y⁻¹ * g * y) ^ i`, `i ≤ n`, has norm at most `5 * ε`, and the escape property applied to
   `y⁻¹ * g * y` bounds its norm by a multiple of `1 / n`.
2. *Second differences* (1.49). There is `B` with `sup |∂_g ∂_h φ| ≤ B * ‖g‖ * ‖h‖` for
   `‖g‖, ‖h‖ ≤ ε`: in (1.51) the integrand vanishes unless `‖y‖ ≤ 2 * ε`, and is bounded by
   `(‖h‖ / ε) * (A * ‖g‖ / ε)`.
3. *Comparison.* `‖g‖_φ ≤ μ (closedBall 1 ε) * ‖g‖ / ε` for all `g`, by (1.50), (1.47) and the
   left invariance of `μ`. Conversely, if `n * ‖g‖_φ < sup φ` then `‖g ^ i‖_φ < sup φ` for every
   `i ≤ n`, so the supports of `φ` and `τ_(g ^ i) φ` meet and `‖g ^ i‖ ≤ 4 * ε`; the escape
   property gives `‖g‖ ≤ A' / n`. Hence `‖g‖ ≤ A'' * ‖g‖_φ` when `‖g‖_φ` is small.
4. *Commutator estimate.* For `‖g‖, ‖h‖` small, `‖⁅g⁻¹, h⁻¹⁆‖_φ ≤ 2 * B * ‖g‖ * ‖h‖` by the
   second item and step 2. Applied to `g⁻¹` and `h⁻¹`, which have the same norms as `g` and `h`,
   this gives `‖⁅g, h⁆‖_φ ≤ 2 * B * ‖g‖ * ‖h‖`; this is small, so step 3 gives
   `‖⁅g, h⁆‖ ≤ 2 * A'' * B * ‖g‖ * ‖h‖`.

*Needs:* §1.1; Mathlib `MeasureTheory.Measure.haar`, `MeasureTheory.Measure.IsMulLeftInvariant`,
`MeasureTheory.integral`; Tau Ceti `TauCeti.support_integral_subset_mul`,
`MeasureTheory.Lp.continuous_leftTranslation_apply`, `MeasureTheory.Lp.convolutionL`.

**Checks.**

- On `Multiplicative ℝ` a weak Gleason metric is already a Gleason metric, commutators being
  trivial.
- The metric `√‖x - y‖` on `Multiplicative ℝ` is left-invariant and induces the topology, and
  it is not a weak Gleason metric; the theorem does not apply to it, although the group has the
  Gleason metric `‖x - y‖`.
- In the symmetric group on `{0, 1, 2, 3}`, discrete, with products composed as maps (the right
  factor acts first), let `g = (0 1 2)`, `h = (0 1)(2 3)` and `ψ` the indicator of the subgroup
  `{1, ⁅g, h⁆}`, where `⁅g, h⁆ = (0 2)(1 3)`. Then `∂_(⁅g, h⁆) ψ` vanishes, so
  `‖⁅g, h⁆‖_ψ = 0`, while `∂_g ∂_h ψ - ∂_h ∂_g ψ` takes the value `1` at `g * h`, because
  `⁅g⁻¹, h⁻¹⁆` maps `0` to `3` and lies outside the subgroup. This pins the commutator of the
  test-function identity.

### 2.2 Escape norms

For a set `U ⊆ G` define the *escape norm* (Tao (1.52))
`‖g‖_{e,U} = inf {1 / (n + 1) | n : ℕ, g ^ i ∈ U for 1 ≤ i ≤ n}`. The value `n = 0` always
qualifies, so `0 ≤ ‖g‖_{e,U} ≤ 1`, with `‖g‖_{e,U} = 1` exactly when `g ∉ U` and
`‖g‖_{e,U} = 0` exactly when `g ^ i ∈ U` for every `i ≥ 1`. Prove the following for a
locally compact group `G` (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 5, §5.3;
(1.52)–(1.55), Exercises 1.5.7, 1.5.11 and 1.5.12, Proposition 1.5.9 and Theorem 1.5.7 of the
preliminary version).

- **Basic properties.** `‖g⁻¹‖_{e,U} = ‖g‖_{e,U}` for `U = U⁻¹`;
  `‖g‖_{e,U} ≤ ‖g‖_{e,V}` for `V ⊆ U`; and if `U` is compact and contains no subgroup
  other than `⊥`, then `‖g‖_{e,U} = 0` only for `g = 1`, because the closure of
  `{g ^ i | i ≥ 1}` is then a compact cancellative semigroup, hence a subgroup, inside `U`.
- **Escape in NSS groups** (Exercise 1.5.11). Let `U` be a neighbourhood of `1` whose closure is
  compact and contains no subgroup other than `⊥`. For every neighbourhood `V` of `1` there is
  `N` such that `g ^ i ∈ U` for `1 ≤ i ≤ N` implies `g ∈ V`. *Route:* otherwise take `g_N ∉ V`
  with `g_N, …, g_N ^ N ∈ U` and a limit point `g ∉ interior V`; all positive powers of `g` lie
  in the closure of `U`, so `g = 1` by the previous item.
- **Comparability** (1.53). If `U` is as in the previous item and `U'` is any neighbourhood of
  `1`, then `‖g‖_{e,U'} ≤ N * ‖g‖_{e,U}` for all `g`, with `N` given by the previous
  item for `V = U'`. *Route:* if `g ^ i ∈ U` for `1 ≤ i ≤ n`, then `(g ^ j) ^ i ∈ U` for
  `1 ≤ i ≤ N` and `1 ≤ j ≤ n / N`, so `g ^ j ∈ U'` for `1 ≤ j ≤ n / N`. In particular any two
  open neighbourhoods of `1` inside such a `U` give comparable escape norms.
- **Comparison with a weak Gleason metric** (Exercises 1.5.7 and 1.5.12). If
  `IsWeakGleasonMetric d C`, there are `ε > 0` and `M` such that for `U = {g | ‖g‖ ≤ ε}` and
  all `g ∈ U`, `M⁻¹ * ‖g‖ ≤ ‖g‖_{e,U} ≤ M * ‖g‖`. *Route:* `‖g ^ i‖ ≤ i * ‖g‖` gives the
  upper bound with `M ≥ 1 / ε`; for the lower bound, with `n = ⌊1 / (C * ‖g‖)⌋₊`, the escape
  property gives `‖g ^ n‖ ≥ 1 / C ^ 2 - ‖g‖ / C > ε` once `ε` is small, so
  `‖g‖_{e,U} ≥ 1 / n ≥ C * ‖g‖`. Local compactness is not used here.
- **Approximate triangle inequality** (Proposition 1.5.9). If `G` has no small subgroups, there
  is a neighbourhood `W` of `1` such that for every open neighbourhood `U₀ ⊆ W` of `1` there is
  `M` with `‖g_1 * ⋯ * g_n‖_{e,U₀} ≤ M * ∑ i, ‖g_i‖_{e,U₀}` for all `n` and all
  `g_1, …, g_n`. *Route* (a bootstrap; by comparability it suffices to treat one symmetric
  `U₀`): assume the inequality (1.54) with some constant `M`. Let
  `‖g‖_* = inf {∑ i, ‖g_i‖_{e,U₀} | g = g_1 * ⋯ * g_n}`, a symmetric, subadditive function
  with `M⁻¹ * ‖g‖_{e,U₀} ≤ ‖g‖_* ≤ ‖g‖_{e,U₀}` (1.55), and `dist_*` the right-invariant
  pseudometric `(g, h) ↦ ‖g * h⁻¹‖_*`. Put `ψ x = max 0 (1 - M * dist_* x U₀)`; since
  `dist_* x (g⁻¹ * x) = ‖g‖_*`, (1.55) gives `|∂_g ψ| ≤ M * ‖g‖_{e,U₀}` (1.56), and `ψ` vanishes
  off `U₀ * U₀` (the left-invariant `(g, h) ↦ ‖g⁻¹ * h‖_*` would bound `|∂_g ψ x|` only by
  `M * ‖x⁻¹ * g * x‖_*`); for a large `L` and a small
  neighbourhood `U₁ ⊆ U₀` put `η x = max ({1 - j / L | j ≤ L, x ∈ U₁ ^ j * U₀} ∪ {0})`, with
  `|∂_g η| ≤ 1 / L` for `g ∈ U₁` (1.57). The convolution `φ = ψ ⋆ η` of §2.1 satisfies
  `‖g‖_{e,U₀} ≤ A * ‖g‖_φ` (1.58), with `A` independent of `M`, `L` and `U₁`; by (1.51) and
  `∂_(g ^ n) = n • ∂_g - ∑ i < n, ∂_(g ^ i) ∂_g`, which gives (1.60), it satisfies
  `‖g‖_φ ≤ (A' * M / L + A_L) * ‖g‖_{e,U₀}` with `A'` independent of `M` and `L`. With
  subadditivity of `‖·‖_φ` this gives (1.54) with `M` replaced by `A * (A' * M / L + A_L)`;
  choose `L` large and iterate. To start, run the argument with `‖g‖_{e,U₀} + δ` in place of
  `‖g‖_{e,U₀}`, for which (1.54) holds with `M` of size `1 / δ`, and let `δ → 0`.
- **Theorem** (Theorem 1.5.7). A locally compact group with no small subgroups has a weak
  Gleason metric (`exists_isWeakGleasonMetric_of_hasNoSmallSubgroups`); no countability is
  assumed. *Route:* for a small symmetric open `U₀`, `d g h = ‖g⁻¹ * h‖_*`, with `‖·‖_*` as in
  the previous item, is comparable to `‖·‖_{e,U₀}` by Proposition 1.5.9. It is a
  left-invariant metric by the first item, and it induces the topology by comparability. For the
  escape property take `m ≤ A / ‖g‖_*` with `g ^ m ∉ U₀` and a symmetric `U₁` with
  `U₁ * U₁ ⊆ U₀`: if `n * ‖g‖_*` is small then `g ^ i ∈ U₁` for `i ≤ n`, so `m > n`, and the
  first multiple of `n` past `m` shows `‖g ^ n‖_{e,U₁} ≥ n / (2 * m)`, which is a
  multiple of `n * ‖g‖_*`; Proposition 1.5.9 and (1.53) compare `‖·‖_{e,U₁}` with `‖·‖_*`.

*Needs:* §§1.1, 2.1; LocallyCompactAbelianGroups §0.4; Mathlib `MeasureTheory.Measure.haar`.

**Checks.**

- In `Multiplicative ℝ` with `U = [-1, 1]`, `‖x‖_{e,U} = 1 / (⌊1 / ‖x‖⌋ + 1)` for
  `0 < ‖x‖ ≤ 1`, which lies between `‖x‖ / 2` and `‖x‖`.
- In `ℤ_[p]` with `U = p ℤ_[p]`, a subgroup, the escape norm is `0` on `U` and `1` outside: the
  hypothesis that `U` contains no nontrivial subgroup is needed for definiteness.

### 2.3 The no small subgroups theorem and its consequences

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 3, §3.1, and Ch. 5, §§5.1–5.3):

- **Theorem.** A locally compact group satisfies `IsLieTopologicalGroup` if and only if it has no
  small subgroups (`isLieTopologicalGroup_iff_hasNoSmallSubgroups`). The forward direction is
  §0.1; the converse is §§0.3, 2.2, 2.1 and 1.3 in that order. For a compact group the
  equivalence is Tau Ceti `TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup`.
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

Let `G` be a compact Hausdorff group. The Tau Ceti library proves the Peter–Weyl small-kernel
theorem: every neighbourhood of `1` contains the kernel of a continuous unitary representation of
`G` on `EuclideanSpace ℂ (Fin n)` for some `n` (`TauCeti.exists_isUnitary_ker_subset`). It also
proves that a compact group with no small subgroups is isomorphic to a closed subgroup of some
unitary group (`TauCeti.HasNoSmallSubgroups.exists_isClosedEmbedding_matrixUnitaryGroup`), and
that a compact group is Lie exactly when it has no small subgroups
(`TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup`). Prove (Tao, *Hilbert's Fifth Problem
and Related Topics*, Ch. 4, §4.2):

- every neighbourhood of `1` contains a closed normal subgroup `K` such that `G ⧸ K` is
  isomorphic as a topological group to a closed subgroup of a unitary group `U(n)`, so that
  `G ⧸ K` is Lie. *Route:* take for `K` the kernel of the representation `π` given by
  `TauCeti.exists_isUnitary_ker_subset`. Then `π` induces a faithful continuous unitary
  representation of the compact Hausdorff group `G ⧸ K`, which therefore has no small subgroups
  (Tau Ceti `TauCeti.hasNoSmallSubgroups_iff_exists_faithful_isUnitary`) and is Lie by
  `TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup`; the induced map `G ⧸ K → U(n)` is a
  continuous injective homomorphism from a compact group to a Hausdorff group, hence an
  isomorphism onto its closed image;
- `G` is the inverse limit of the compact Lie groups `G ⧸ K` over the closed normal subgroups
  `K` with `G ⧸ K` Lie, ordered by reverse inclusion: the family is directed, by §2.3, has
  trivial intersection, and `G → lim G ⧸ K` is an isomorphism of topological groups.

*Needs:* §§0.1, 2.3; Mathlib `Matrix.unitaryGroup`; Tau Ceti `TauCeti.exists_isUnitary_ker_subset`,
`TauCeti.hasNoSmallSubgroups_iff_exists_faithful_isUnitary`,
`TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup`.

**Checks.**

- For `G = ℤ_[p]` the subgroups `K` are the `p^n ℤ_[p]` and the quotients are finite cyclic.
- For `G` a countable product of copies of `SU(2)` the kernels of the projections to the finite
  subproducts are such subgroups `K`, and every neighbourhood of `1` contains one of them.

### 3.2 Subgroup trapping gives quotients with no small subgroups

For `V ⊆ G` let `Q[V]` be the union of all subgroups of `G` contained in `V` (Tao's `Q[V]`).
`G` has the *subgroup trapping property* (`HasSubgroupTrapping G`; Definition 1.5.10) when for
every neighbourhood `U` of `1` there is a neighbourhood `V` of `1` such that the subgroup
generated by `Q[V]` is contained in `U`. Prove (Tao, *Hilbert's Fifth Problem and Related
Topics*, Ch. 5, §5.4; Definition 1.5.10, Example 1.5.11 and Proposition 1.5.12 of the
preliminary version):

- a group with no small subgroups has the property, and so has a group with a basis of
  neighbourhoods of `1` consisting of subgroups; the property passes to subgroups;
- **Theorem** (Proposition 1.5.12). If `G` is a locally compact group with the subgroup trapping
  property, then for every neighbourhood `U` of `1` there are an open subgroup `G'` of `G` and a
  compact normal subgroup `N` of `G'` with `N ⊆ U` such that `G' ⧸ N` is a locally compact group
  with no small subgroups (`exists_openSubgroup_quotient_hasNoSmallSubgroups`), hence a Lie
  group by §2.3.

*Route* for the theorem (Yamabe's argument).

1. Choose a compact neighbourhood `U₁` of `1` with `U₁ * U₁ ⊆ U`, and by trapping an open
   neighbourhood `U₂ ⊆ U₁` of `1` with `Subgroup.closure (Q[U₂]) ⊆ U₁`. Its closure `H` is a
   compact subgroup contained in `U`, and every subgroup of `G` inside `U₂` lies in `H`.
2. By §3.1 (Theorem 1.4.14) there is a closed normal subgroup `N` of `H` with `N ⊆ U₂` and
   `H ⧸ N` Lie, so `H ⧸ N` has no small subgroups (§0.1). Choose a symmetric open neighbourhood
   `U₃` of `1` in `G` with `U₃ * N * U₃ ⊆ U₂` (compactness of `N`) and such that the image of
   `U₃ * N * U₃ ∩ H` in `H ⧸ N` contains no subgroup other than `⊥`.
3. `U₃` normalizes `N`: for `g ∈ U₃`, `g⁻¹ * N * g ⊆ U₃ * N * U₃ ⊆ U₂` is a subgroup, so it lies
   in `H`, and its image in `H ⧸ N` is a subgroup inside the image of `U₃ * N * U₃ ∩ H`, hence
   trivial; so `g⁻¹ * N * g ⊆ N`, and the same for `g⁻¹ ∈ U₃`. Let `G'` be the subgroup
   generated by `N ∪ U₃`; it is open and `N` is normal in it.
4. `G' ⧸ N` has no small subgroups: a subgroup of `G' ⧸ N` inside the image of `U₃ * N * U₃`
   pulls back to a subgroup of `G` inside `U₂`, hence inside `H ∩ (U₃ * N * U₃)`, so its image in
   `H ⧸ N` is trivial and the subgroup is trivial. `G' ⧸ N` is locally compact by §0.3.

*Needs:* §§0.1, 0.3, 2.3, 3.1; Mathlib `Subgroup.closure`, `OpenSubgroup`,
`QuotientGroup.isOpenQuotientMap_mk`.

**Checks.**

- `ℤ_[p]` has the property with `V = U` a subgroup `p^n ℤ_[p]`; the theorem gives `G' = G` and
  `N = p^n ℤ_[p]`, with finite quotient.
- For a Lie group, `V` can be any neighbourhood of `1` containing no nontrivial subgroup, and
  the theorem holds with `G' = G` and `N = ⊥`.
- `ℕ → Circle` has small subgroups and has the property (Example 1.5.11): for
  `U ⊇ {x | x i ∈ W for i < k}` take `V = {x | x i ∈ W' for i < k}` with `W'` a neighbourhood
  of `1` in `Circle` containing no nontrivial subgroup; every subgroup inside `V` is trivial in
  the coordinates `i < k`, and so is the subgroup they generate.

### 3.3 Metrizable locally compact groups have the subgroup trapping property

Write `S ^ n` for the `n`-fold pointwise product of a set `S ⊆ G`, and `Q[V]` as in §3.2. Prove
(Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 5, §5.5; Propositions 1.5.13 and 1.5.14
and Exercise 1.5.13 of the preliminary version):

- **Finite trapping** (Proposition 1.5.14). Let `G` be a locally compact group, `U` an open
  neighbourhood of `1` with compact closure, and `m ≥ 1`. There is an open neighbourhood `V` of
  `1` such that for every symmetric `Q ⊆ Q[V]` with `1 ∈ Q` and every `n ≥ 1`, `Q ^ n ⊆ U`
  implies `Q ^ (m * n) ⊆ U ^ 8`.
- **Theorem** (Proposition 1.5.13). Every locally compact first countable group, that is every
  locally compact metrizable group, has the subgroup trapping property
  (`hasSubgroupTrapping_of_locallyCompact`).

*Route* for finite trapping. Let `ψ x = max ({1 - j / n | j ≤ n, x ∈ Q ^ j * U} ∪ {0})`, with
values in `[0, 1]`, equal to `1` on `U`, supported in `U ^ 2`, and `|∂_q ψ| ≤ 1 / n` for `q ∈ Q`
(1.61). Let `V^(U⁴)` be the set of conjugates `g⁻¹ * v * g`, `v ∈ V`, `g ∈ U ^ 4`, and for a
large `M`, depending on `m` and `U`, let
`η x = max ({1 - j / M | j ≤ M, x ∈ (V^(U⁴)) ^ j * U} ∪ {0})`; for `V` small,
`(V^(U⁴)) ^ M ⊆ U`, so `η` is supported in `U ^ 2` and `|∂_g η| ≤ 1 / M` for `g ∈ V^(U⁴)`
(1.62). Then `φ = ψ ⋆ η` (§2.1) vanishes off `U ^ 4`, and
`φ 1 ≥ μ (U ∩ U⁻¹) > 0` because `ψ y = η y⁻¹ = 1` for `y ∈ U ∩ U⁻¹`; so `‖g‖_φ < φ 1` forces
`φ g⁻¹ > 0` and `g⁻¹ ∈ U ^ 4`. For `q ∈ Q`, all powers of `q` lie in `V`; the identity behind (1.60)
together with (1.51), (1.61) and (1.62) gives `‖q‖_φ ≤ A / (M * n)`, with `A` depending only on
`U` and `μ`. Hence `‖g‖_φ ≤ A * m / M` for `g ∈ Q ^ (m * n)`, and `M` large makes this less
than `φ 1`; as `Q ^ (m * n)` is symmetric, it then lies in `U ^ 4 ⊆ U ^ 8`. `U` need not be
symmetric.

*Route* for the theorem. Fix a metric inducing the topology (§0.3) and an open neighbourhood
`U` of `1` with compact closure; let `V_i` be the balls of radius `1 / (i + 1)` about `1`. If
`Q[V_i] ^ n ⊆ U` for all `n` for some `i`, then `V_i` traps `U`. Otherwise let `n_i` be the
largest `n` with `Q[V_i] ^ n ⊆ U`; then `n_i → ∞`, and by finite trapping there are `m_i → ∞`
with `Q[V_i] ^ (m_i * n_i) ⊆ U ^ 8`.

1. The closures of `Q[V_i] ^ n_i` lie in the compact space `closure U`, whose closed subsets form
   a compact space for the Hausdorff uniformity (Mathlib `TopologicalSpace.Closeds`, the
   instance `CompactSpace (Closeds α)` of `Mathlib/Topology/UniformSpace/Closeds.lean`;
   Exercise 1.5.13). A subsequence converges to a closed symmetric set `E ∋ 1` with
   `E ^ k ⊆ closure (U ^ 8)` for every `k`, so the closure `H` of the subgroup generated by `E`
   is a compact subgroup.
2. Apply §3.1 (Theorem 1.4.14) to `H`: a closed normal subgroup `N` of `H` inside a small
   neighbourhood `U₁` of `1` with `H ⧸ N` Lie. Take a compact neighbourhood `B` of `1` in
   `H ⧸ N` and an open set `O ⊇ B ^ 10` whose closure contains no nontrivial subgroup, and `k`
   such that every `g ∉ interior B` has some `g ^ j ∉ O` with `1 ≤ j ≤ k`: the open sets
   `{g | g ^ j ∉ closure O}` cover the compact set of such `g`, since otherwise the closed
   semigroup generated by `g` would be a nontrivial compact subgroup inside `closure O`. Take
   `U₁` and `B` so small that a neighbourhood of `π⁻¹ B` lies in `U`, where `π : H → H ⧸ N`.
3. For small `δ > 0` let `n'_i` be the first exponent with `Q[V_i] ^ n'_i` not inside the
   `δ`-neighbourhood of `π⁻¹ B`; then `n'_i ≤ n_i + 1` and `n'_i → ∞`. Finite trapping, applied
   to that neighbourhood with `m = 2 * k` and `n = n'_i - 1`, puts `Q[V_i] ^ (k * n'_i)` inside
   its eighth power for large `i`. An element of `Q[V_i] ^ n'_i` near `H` and outside the
   `δ`-neighbourhood of `π⁻¹ B` is close to some `h_i ∈ H` with `π h_i ∉ B`; a power
   `h_i ^ j`, `j ≤ k`, then lies outside `π⁻¹ O` while being within `o(1)` of the eighth
   power of the `δ`-neighbourhood of `π⁻¹ B`, hence of the compact set `π⁻¹ (B ^ 8)`. As
   `δ → 0` this contradicts the positive distance between `π⁻¹ (B ^ 8)` and the disjoint closed
   set `H \ π⁻¹ O`.

*Needs:* §§0.1, 0.3, 2.1, 3.1; Mathlib `MeasureTheory.Measure.haar`,
`TopologicalSpace.Closeds`, `Metric.hausdorffDist`.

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
   is almost connected, by van Dantzig's theorem applied to the totally disconnected group
   `G ⧸ G⁰`. For such a `G'`, item 2 gives compact normal
   subgroups of `G'` inside every neighbourhood of `1` with Lie quotients.
4. **Inverse limits.** If `G` is almost connected, the compact normal subgroups `K` with `G ⧸ K`
   Lie form a family directed by reverse inclusion with trivial intersection, and the canonical
   map from `G` to the inverse limit of the groups `G ⧸ K` is an isomorphism of topological
   groups: the map `g ↦ (g K)_K` into the product of the `G ⧸ K` is a topological embedding whose
   range is the set of families compatible with the projections `G ⧸ K → G ⧸ L` for `K ≤ L`
   (`isEmbedding_pi_quotient_of_almostConnected`). Each `G ⧸ K` has finitely many connected
   components.
5. **Connected groups.** A connected locally compact group is σ-compact, and if it has no
   nontrivial compact normal subgroup it is Lie.

*Needs:* §§0.1, 0.3, 2.3, 3.2, 3.3; Mathlib `Subgroup.connectedComponentOfOne`,
`Subgroup.normalCore`, `Subgroup.quotientMapOfLE`; Tau Ceti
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

Prove (Tao, *Hilbert's Fifth Problem and Related Topics*, Ch. 1 and Ch. 6, §§6.2–6.3: Theorem
1.1.13, Exercise 1.1.6, Theorem 1.6.2, Corollary 1.6.3 and Exercises 1.6.2, 1.6.5 and 1.6.8 of
the preliminary version, with the proof in its Subsection 1.6.3; Gleason, *Groups without small
subgroups*; Montgomery and Zippin, *Small subgroups of finite-dimensional groups*):

- a topological group `G` with a `ChartedSpace (EuclideanSpace ℝ (Fin n)) G` is Hausdorff (it is
  `T1`, and a `T1` topological group is Hausdorff; Exercise 1.1.6), locally compact, locally
  connected and first countable;
- **Hilbert's fifth problem** (Theorem 1.1.13). Such a group carries a charted space structure
  over `EuclideanSpace ℝ (Fin n)`, for its own topology, for which it is a
  `LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ G` (`exists_lieGroup_of_chartedSpace`). So it
  satisfies `IsLieTopologicalGroup` with `dim G = n`, and it has no small subgroups (§0.1).

*Route* for the theorem (Subsection 1.6.3).

1. *An inverse system.* By §3.4, items 3 and 2, `G` has an almost connected open subgroup `G'`,
   and every neighbourhood of `1` in `G'` contains a compact normal subgroup of `G'` with Lie
   quotient. Since `G'` is first countable, and by the fibre product item of §2.3, there are
   compact normal subgroups `K₀ ≥ K₁ ≥ ⋯` of `G'`, eventually inside every neighbourhood of `1`,
   with `L_m = G' ⧸ K_m` Lie (Exercise 1.6.5(iii)). By the local criterion of §0.1 it suffices to
   show that `G'` is Lie; `G'` is again locally Euclidean of dimension `n`.
2. *Lifting one-parameter subgroups* (Exercise 1.6.8). The kernel `H_m = K_m ⧸ K_(m+1)` of
   `L_(m+1) → L_m` is a compact, hence closed, normal subgroup, so `L_m ≅ L_(m+1) ⧸ H_m` and the
   Lie map of the quotient homomorphism (RepresentationTheory/LieGroups §§3.1 and 6.2) is
   surjective; choose linear right inverses. Composing them and using that `G'` is the inverse
   limit of the `L_m` (§3.4, item 4, which applies because the `K_m` are cofinal among the
   compact normal `K` with `G' ⧸ K` Lie: `G' ⧸ K` has no small subgroups (§0.1), so some
   neighbourhood of `1` in `G'` has image in `G' ⧸ K` containing no nontrivial subgroup, and
   once `K_m` lies in it the image of `K_m` is trivial, that is `K_m ≤ K`) gives continuous maps
   `η_m : L(L_m) → L(G')` with `L(q_m) ∘ η_m = id` (§0.2), where `q_m : G' → L_m` is the
   quotient map.
3. *Bounded dimension.* Near `0`, `X ↦ η_m (oneParameterSubgroup X) 1` is a continuous
   injection from an open subset of the Lie algebra of `L_m` into `G'`, since composing with
   `q_m` gives the Lie exponential. By invariance of domain (Theorem 1.6.2, Corollary 1.6.3;
   Tau Ceti `IsOpen.isOpenEmbedding_domRestrict_of_continuousOn_of_injOn`), read in a chart of
   `G'`, `dim L_m ≤ n`. As `dim L_(m+1) = dim L_m + dim H_m` (§0.1), the dimensions
   form a nondecreasing sequence bounded by `n`, so they stabilize; discarding finitely many
   terms, every `H_m` has dimension `0` and, being compact, is finite. So each `K_m ⧸ K_(m')` is
   finite, and since `⨅ m', K_(m') = ⊥`, `K_m` embeds in a product of finite groups and is
   totally disconnected.
4. *Splitting off `K_m`.* Near `1` in `L_m` the map of step 3 gives a continuous section `σ` of
   `q_m` with `σ 1 = 1`; let `V` be an open connected neighbourhood of `1` with `V * V` inside its
   domain. The continuous maps
   `(g, h) ↦ σ g * σ h * (σ (g * h))⁻¹` and `(g, k) ↦ σ g * k * (σ g)⁻¹ * k⁻¹`, `k ∈ K_m`, take
   values in the totally disconnected `K_m` on connected domains, so `σ` is multiplicative near
   `1` and `σ V` commutes with `K_m`. The map `(g, k) ↦ σ g * k` is a homeomorphism of `V × K_m`
   onto the open set `q_m⁻¹ V`.
5. *Conclusion.* `G'` is locally Euclidean, so `V × K_m`, and hence `K_m`, is locally connected;
   being totally disconnected, `K_m` is discrete. Choose a neighbourhood `W` of `1` with
   `W ∩ K_m = {1}`; for large `m'`, `K_(m') ⊆ W ∩ K_m`, so `K_(m') = ⊥` and `G' ≅ L_(m')` is Lie.
   Finally `dim G = n` by Tau Ceti `Homeomorph.finrank_eq_of_chartedSpace`, so the Lie
   structure is modelled on `EuclideanSpace ℝ (Fin n)`.

*Needs:* §§0.1, 0.2, 2.3, 3.4; RepresentationTheory/LieGroups §§0.3, 3.1, 6.2; Mathlib
`ChartedSpace`; Tau Ceti `IsOpen.isOpenEmbedding_domRestrict_of_continuousOn_of_injOn`,
`Homeomorph.finrank_eq_of_chartedSpace`.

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

For a point `x₀` the orbit map `G ⧸ stabilizer G x₀ → M` is a homeomorphism, by the Baire
category theorem, `G` being σ-compact and `M` locally compact and Hausdorff: Mathlib
`isOpenMap_smul_of_sigmaCompact` makes `g ↦ g • x₀` open, and Tau Ceti
`TauCeti.quotientStabilizerHomeomorphOfSigmaCompact` is the resulting homeomorphism.

*Needs:* §§0.1, 2.3, 3.4, 4.1; Mathlib `MulAction.IsPretransitive`, `FaithfulSMul`,
`ContinuousSMul`, `BaireSpace`, `isOpenMap_smul_of_sigmaCompact`; Tau Ceti
`Continuous.isOpenEmbedding_of_injective`, `TauCeti.quotientStabilizerHomeomorphOfSigmaCompact`.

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
- the space `L(G)` of one-parameter subgroups of a topological group, its actions and its
  exponential `φ ↦ φ 1` (§0.2), and its vector space structure for groups with a Gleason metric
  (§1.2);
- left-invariant metrics from the Birkhoff–Kakutani theorem (§0.3);
- Gleason metrics, weak Gleason metrics, escape norms and the subgroup trapping property
  (Layers 1 to 3), with the pointwise convolution `f ⋆ ψ` and the test-function metrics of
  §2.1;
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
  automatic smoothness of continuous homomorphisms of Lie groups, invariance of domain, the
  Peter–Weyl small-kernel theorem, the closed embedding of a compact group with no small subgroups
  into a unitary group, and the theorem that a compact group is Lie exactly when it has no small
  subgroups are Tau Ceti library results, used as stated in the supplier contracts (§§0.1, 2.3 and
  3.1 above cite them).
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
- `Mathlib/Topology/Algebra/Group/Subgroup.lean`: `Subgroup.connectedComponentOfOne`.
  `Mathlib/Topology/Algebra/OpenSubgroup.lean`: `OpenSubgroup`.
  `Mathlib/GroupTheory/Coset/Basic.lean`: `Subgroup.quotientMapOfLE`.
- `Mathlib/Algebra/Group/Commutator.lean`: `commutatorElement`.
- `Mathlib/MeasureTheory/Measure/Haar/Basic.lean`: `MeasureTheory.Measure.haar`.
  `Mathlib/MeasureTheory/Group/Defs.lean`: `MeasureTheory.Measure.IsMulLeftInvariant`.
- `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`: `Matrix.GeneralLinearGroup`.
- `Mathlib/Analysis/Calculus/InverseFunctionTheorem/FDeriv.lean`:
  `HasStrictFDerivAt.toOpenPartialHomeomorph`.
- `Mathlib/Topology/TietzeExtension.lean`: `ContinuousMap.exists_extension`.
  `Mathlib/Topology/Compactification/OnePoint/Basic.lean`: `OnePoint`.
- `Mathlib/Geometry/Manifold/BumpFunction.lean`: `SmoothBumpFunction`.
- `Mathlib/Topology/UniformSpace/Closeds.lean`: `TopologicalSpace.Closeds` with the Hausdorff
  uniformity, compact when the ambient space is compact.
  `Mathlib/Topology/MetricSpace/HausdorffDistance.lean`: `Metric.hausdorffDist`.
- `Mathlib/Topology/Baire/Lemmas.lean`: the Baire category theorem for `BaireSpace`.
  `Mathlib/Topology/Algebra/Group/OpenMapping.lean`: `isOpenMap_smul_of_sigmaCompact`, the orbit
  map of a σ-compact group acting continuously and transitively on a Hausdorff Baire space is
  open.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`: `TauCeti.HasNoSmallSubgroups`,
  `TauCeti.HasNoSmallSubgroups.of_injective`, `TauCeti.HasNoSmallSubgroups.subgroup`,
  `TauCeti.hasNoSmallSubgroups_prod_iff`.
- `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`: `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`.
- `TauCeti/Geometry/Manifold/Algebra/LieGroup.lean`:
  `ContinuousMulEquiv.lieGroup_pullbackChartedSpace`,
  `TauCeti.exists_chartedSpace_euclideanSpace_lieGroup`,
  `IsLocalHomeomorph.lieGroup_chartedSpaceComap`.
  `TauCeti/Geometry/Manifold/Instances/Comap.lean`: `IsLocalHomeomorph.chartedSpaceComap`.
  `TauCeti/Topology/Covering/Quotient.lean`: `Subgroup.isLocalHomeomorph_quotientMk`.
  `TauCeti/Geometry/Lie/Subgroup/Embedded.lean`: `TauCeti.Lie.EmbeddedLieSubgroupData.ofIsClosed`.
  `TauCeti/Geometry/Lie/Subgroup/NormalQuotient.lean`: `Subgroup.lieGroup_quotientOfIsClosed`.
  `TauCeti/Geometry/Lie/Subgroup/Quotient.lean`:
  `Subgroup.finrank_quotientModelSpace_add_finrank_lieSubalgebraOfSubgroup`.
- `TauCeti/RepresentationTheory/Compact/Faithful.lean`: `TauCeti.exists_isUnitary_ker_subset`,
  `TauCeti.hasNoSmallSubgroups_iff_exists_faithful_isUnitary`,
  `TauCeti.HasNoSmallSubgroups.exists_isClosedEmbedding_matrixUnitaryGroup`.
  `TauCeti/Geometry/Lie/CompactUnitary.lean`: `TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup`.
- `TauCeti/Geometry/Lie/AutomaticSmoothness.lean`:
  `TauCeti.Lie.contMDiff_of_continuous_monoidHom`, `ContinuousMulEquiv.toDiffeomorph`.
- `TauCeti/Topology/Algebra/Group/Metrizable.lean`: `IsTopologicalGroup.metrizableSpace`.
- `TauCeti/Topology/Algebra/Group/KakutaniKodaira.lean`:
  `TauCeti.exists_compact_normal_subgroup_quotient_metrizable`.
- `TauCeti/Topology/Algebra/Group/OpenSubgroup/Compact.lean`:
  `TauCeti.IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae`.
  `TauCeti/Topology/Algebra/Group/OpenSubgroup/SigmaCompact.lean`:
  `IsSigmaCompact.exists_openSubgroup`.
- `TauCeti/Topology/Algebra/GroupAction/Transitive.lean`:
  `TauCeti.quotientStabilizerHomeomorphOfSigmaCompact`.
- `TauCeti/AlgebraicTopology/Singular/InvarianceOfDomain.lean`:
  `Continuous.isOpenEmbedding_of_injective`,
  `IsOpen.isOpenEmbedding_domRestrict_of_continuousOn_of_injOn`.
- `TauCeti/Geometry/Lie/Exponential/Trotter.lean`: `tendsto_lieExp_smul_mul_lieExp_smul_pow`.
- `TauCeti/MeasureTheory/Group/Convolution/Support.lean`: `TauCeti.support_integral_subset_mul`.
  `TauCeti/MeasureTheory/Function/Lp/LeftTranslation.lean`:
  `MeasureTheory.Lp.continuous_leftTranslation_apply`.
  `TauCeti/MeasureTheory/Function/Lp/GroupConvolution.lean`: `MeasureTheory.Lp.convolutionL`.
  `TauCeti/Geometry/Manifold/InvarianceOfDomain.lean`: `Homeomorph.finrank_eq_of_chartedSpace`.

### From TauCetiRoadmap.LocallyCompactAbelianGroups

- §0.4: `HasNoSmallSubgroups` for arbitrary topological groups; a subgroup, a product, and a
  group with an open subgroup with no small subgroups have none; if `N` and `G ⧸ N` have none,
  neither has `G`; a Hausdorff Lie group has none.
- §2.5: a locally compact commutative group with no small subgroups is isomorphic to
  `ℝ^m × 𝕋^n × D` with `D` discrete, and carries a Lie group structure.

### From TauCetiRoadmap.RepresentationTheory/LieGroups

- §0.3: `oneParameterSubgroup` and the bijection between the Lie algebra and the continuous
  one-parameter subgroups. §0.4: the matrix form of the exponential.
- §3.1: the Lie map of a continuous homomorphism, natural against the exponential.
- §2.2: a closed subgroup of a finite-dimensional real Lie group is an embedded Lie subgroup.
- §6.2: the smooth quotient of a Lie group by a closed subgroup.

## References

- A. M. Gleason, *Spaces with a compact Lie group of transformations*, Proc. Amer. Math. Soc. 1
  (1950), 35–43.
- A. M. Gleason, *Groups without small subgroups*, Ann. of Math. 56 (1952), 193–212.
- M. Kuranishi, *On Euclidean local groups satisfying certain conditions*, Proc. Amer. Math.
  Soc. 1 (1950), 372–380.
- D. Montgomery and L. Zippin, *Small subgroups of finite-dimensional groups*, Ann. of Math. 56
  (1952), 213–241.
- D. Montgomery and L. Zippin, *Topological Transformation Groups*, Interscience, 1955.
- T. Tao, *Hilbert's Fifth Problem and Related Topics*, Graduate Studies in Mathematics 153,
  American Mathematical Society, 2014: Ch. 1; Ch. 2; Ch. 3, §§3.1–3.3; Ch. 4, §4.2; Ch. 5,
  §§5.1–5.5; Ch. 6, §§6.1–6.4; Ch. 16. Chapter and section numbers in this roadmap (`Ch. k`,
  `§k.j`) are those of the published book. Numbered results and displayed equations (Theorem
  1.5.5, Proposition 1.5.9, Exercise 1.2.17, (1.52), and so on) are those of the author's
  preliminary version of the same book, *Hilbert's fifth problem and related topics*, posted on
  the author's blog `terrytao.wordpress.com` in 2014 (file `gsm-153.pdf`) with the publisher's
  permission. In that version Chapter `k` of Part 1 of the book (`k ≤ 10`) is Section `1.k`, its
  section `§k.j` is Subsection `1.k.j`, and Chapter 16 of the book is Section 2.6; a result
  numbered `1.k.i` there lies in Chapter `k` of the book.
- H. Yamabe, *A generalization of a theorem of Gleason*, Ann. of Math. 58 (1953), 351–365.
