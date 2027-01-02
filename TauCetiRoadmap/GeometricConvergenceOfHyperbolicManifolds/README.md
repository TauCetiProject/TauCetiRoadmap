# Roadmap: geometric convergence of hyperbolic manifolds

**Summary.** This roadmap builds the topology on spaces of Kleinian groups and of hyperbolic
`3`-manifolds and `3`-orbifolds, and the theorems that describe their limits. The space of
closed subgroups of a locally compact group carries the **Chabauty topology**, and it is compact.
A sequence of Kleinian groups converges **geometrically** when it converges in that topology;
for the quotients this is the same as convergence of the hyperbolic manifolds with base frames,
and it implies pointed Gromov–Hausdorff convergence of the quotient spaces and, when the limit is
torsion free, convergence of every ball about the base point by smooth embeddings that are
`(1 + ε)`-bi-Lipschitz. A Chabauty limit of discrete subgroups of `PSL(2, ℂ)` is discrete
unless it preserves a set of one or two points of the sphere at infinity, and a limit of torsion-free discrete groups that is discrete is torsion
free. **Algebraic convergence** is convergence of representations of a fixed group; the
theorem of Jørgensen and Chuckrow says that for a finitely generated group `G` that is not
virtually abelian, the discrete faithful representations of `G` into `PSL(2, ℂ)` form a closed
set, and an algebraic limit is contained in every geometric limit of the image groups, possibly
properly.

On this foundation the roadmap proves that **Dehn fillings converge to the cusped manifold**.
Let `M` be an orientable complete hyperbolic `3`-manifold of finite volume with cusps
`T₁, …, T_k`. Fill some of the cusps with coefficients `n_i (p_i, q_i)`, `(p_i, q_i)` a slope
and `n_i ≥ 1` an integer, and leave the others open. When every filling coefficient is large
enough, the completion is the quotient of `ℍ³` by a Kleinian group, with cone angle `2π/n_i`
along the `i`-th core (a manifold when every `n_i = 1`), of volume strictly less than `vol(M)`
if at least one cusp is filled; as every filling coefficient tends to infinity, these groups converge geometrically to the holonomy
group of `M`, the quotients converge to `M` in the pointed Gromov–Hausdorff sense with
bi-Lipschitz control on balls, the cores become short and leave every compact set, and the volumes
converge to `vol(M)`. With a nonempty filled set and slopes fixed, the volumes increase strictly
as the multiplicities increase. The deformation theory behind these fillings, the hyperbolic Dehn surgery
theorem itself and the Schläfli formula are those of the GeometricTopologyPartII roadmap, which
this roadmap consumes and does not prove again.

The **length spectrum** of a Kleinian group of finite covolume is discrete with finite
multiplicities. The roadmap defines the **real length spectrum** `σ(M)` of Calegari, Freedman and
Walker (the lengths, with multiplicity, of the closed geodesics whose complex length is real,
ordered lexicographically with shorter geodesics larger), develops manifolds with totally
geodesic boundary through their doubles and their orthogeodesics, and proves that the length
spectrum converges under geometric convergence, new short geodesics in a Dehn filling coming only
from the cores. The last headline is the **Jørgensen–Thurston theorem**: a sequence of
complete orientable hyperbolic `3`-manifolds of bounded volume, framed at points of their thick
parts, has a subsequence converging geometrically to a manifold `N` of finite volume, and all but finitely many of its terms are Dehn
fillings of `N`; consequently the set of volumes of complete orientable hyperbolic `3`-manifolds is
closed and well ordered of order type `ω^ω`, the volume is finite-to-one, and its `k`-th derived
set is the set of volumes of manifolds with at least `k` cusps.

In Tau Ceti the roadmap builds on [KleinianGroups](../KleinianGroups/README.md), whose action of
`PSL(2, ℂ)` on `ℍ³`, covolume and set of volumes it uses throughout; on
[GeometricTopology](../GeometricTopology/README.md) for hyperbolic manifolds, Mostow–Prasad
rigidity and cusp geometry; on the GeometricTopologyPartII
roadmap for `(G, X)`-structures, the Ehresmann–Thurston principle and hyperbolic Dehn surgery; on
the GeometricallyFiniteKleinianGroups roadmap for the classification of elements, complex length,
elementary groups and Jørgensen's inequality; and on the LengthSpacesAndPointedLimitsDictionary
roadmap for pointed Gromov–Hausdorff convergence. Its consumers are the
PositivityOfUniversalPairings roadmap (the real length spectrum, and the doubles and orthogeodesics
of manifolds with totally geodesic boundary, for its cusp-refined version of
Calegari–Freedman–Walker's Lemma 5.4), the
TamenessAndTheCoveringTheorem roadmap (the thin part), the SurfaceSubgroupsOfHyperbolicThreeManifolds
and VirtualPropertiesOfThreeManifoldGroups roadmaps (orbifold Dehn fillings) and the
HyperbolizationOfHakenManifolds roadmap (algebraic convergence and `AH(G)`). It belongs to the
family of roadmaps on the path to Agol's virtual Haken theorem and the Calegari–Freedman–Walker
positivity theorem.

## How to read the build

Layer 1 takes the Chabauty topology on closed subsets of a locally compact space and on closed
subgroups of a locally compact group, with its compactness, from the roadmaps that own them, and
studies limits of discrete subgroups of `PSL(2, ℂ)`. Layer 2 is algebraic convergence: the representation space, the
Jørgensen–Chuckrow theorem, the character-free quotient `AH(G)` and the comparison of algebraic and
geometric limits. Layer 3 is geometric convergence of quotients: the quotient metric, pointed
Gromov–Hausdorff convergence, bi-Lipschitz convergence of balls, compactness under an injectivity
radius bound, and semicontinuity of volume. Layer 4 realizes generalized Dehn fillings with integral
multiples of slopes as Kleinian quotients and proves that they converge to the cusped manifold,
with their volumes. Layer 5 is the length spectrum: finiteness, the real length spectrum `σ`,
manifolds with totally geodesic boundary, and convergence. Layer 6 is the thin part of a complete
hyperbolic `3`-manifold and the Jørgensen–Thurston theory of volumes. Layers 1–3 are one
development; Layer 4 needs Layers 1–3, and Layers 5 and 6 need Layers 1, 3 and 4.

## Conventions

- **Hyperbolic space and the group.** `ℍ³` is Tau Ceti's `TauCeti.UpperHalfSpace ℂ` with its
  metric, volume and Möbius action of `PSL(2, ℂ)` by orientation-preserving isometries, the
  carrier of KleinianGroups §§0.1–0.4; `PSL(2, ℂ)` is Mathlib's `Matrix.ProjectiveSpecialLinearGroup (Fin 2)
  ℂ` with the quotient topology from `SL(2, ℂ)`. The sphere at infinity `Ĉ` is `OnePoint ℂ` with
  the Möbius action of GeometricallyFiniteKleinianGroups §1.1. The base point is Tau Ceti's
  `TauCeti.UpperHalfSpace.basePoint`, `o = (0, 1)`, and its **base frame** is the image of the standard frame of
  `WithLp 2 (ℂ × ℝ)` at `o`; the stabilizer of `o` is the image `K` of `SU(2)`.
- **Kleinian groups.** A *Kleinian group* is a discrete subgroup of `PSL(2, ℂ)`, torsion allowed
  (KleinianGroups' convention); a torsion-free one is Tau Ceti's `Subgroup.IsTorsionFreeKleinian`,
  and one of finite covolume `Subgroup.IsCofiniteKleinian`. **Elementary** is
  GeometricallyFiniteKleinianGroups §2.3's notion, limit set of at most two points, and is applied
  only to discrete groups, for which it means virtually abelian. For indiscrete groups it says
  little (the circle group of rotations about the axis over `0` has limit set `Ĉ ∖ {0, ∞}`), and the
  statements about them below name the property they use: an **invariant pair** is a nonempty
  subset of `Ĉ` with at most two points preserved by the group, and a group is
  **non-elementary in Jørgensen's sense** if it has no finite orbit in `ℍ³` or in `Ĉ`, the
  hypothesis of Jørgensen's inequality (GeometricallyFiniteKleinianGroups §1.5). For discrete
  groups the latter is non-elementary.
- **Traces.** For `g ∈ PSL(2, ℂ)`, `tr² g` is the square of the trace of either lift to
  `SL(2, ℂ)`. The **translation length** is `τ(g) = inf_{x ∈ ℍ³} d(x, g x)`. Elements are
  elliptic, parabolic or loxodromic by GeometricallyFiniteKleinianGroups §1.3, and a loxodromic `g`
  has complex length `λ(g) = ℓ(g) + iθ(g)`, `ℓ(g) = τ(g) > 0`, `θ(g) ∈ ℝ/2πℤ`, with
  `2 cosh(λ/2) = ± tr g` (GeometricallyFiniteKleinianGroups §1.4). `g` is **purely hyperbolic**
  when it is loxodromic with `θ(g) = 0`, equivalently `tr² g` is real and greater than `4`, and
  then `ℓ(g) = 2 arcosh(|tr g|/2)`.
- **Quotients.** For a closed subgroup `Γ ≤ PSL(2, ℂ)` the quotient `Q_Γ = ℍ³/Γ` carries the
  quotient metric `d([x], [y]) = min_{γ ∈ Γ} d(x, γ y)` (a minimum, by properness of the action),
  and is pointed at `[o]`. For Kleinian `Γ` it is a hyperbolic `3`-orbifold; its **regular part**
  is the image of the points of `ℍ³` with trivial stabilizer in `Γ`, a hyperbolic `3`-manifold, and
  its volume is the covolume `covol(Γ) = MeasureTheory.covolume Γ ℍ³ volume` of KleinianGroups §1.3,
  which for torsion-free `Γ` is the Riemannian volume of the manifold (KleinianGroups §5.2).
- **Framed manifolds.** A complete oriented hyperbolic `3`-manifold `M` with a base frame at a point
  determines a unique torsion-free Kleinian group `Γ`, its holonomy normalized by sending the base
  frame to the base frame at `o`, with `M ≅ ℍ³/Γ` by a frame-preserving isometry (GeometricTopology
  7.1); changing the frame conjugates `Γ` by an element of `PSL(2, ℂ)`. Spaces of framed manifolds
  are therefore spaces of groups, and statements are made about groups.
- **Pointed Gromov–Hausdorff convergence** is `PointedGHConverges` of the
  LengthSpacesAndPointedLimitsDictionary roadmap (its §1.1): for every `R > 0` and `ε > 0`,
  eventually there is an `(R, ε)`-approximation `IsPointedApprox`. The two definitions are copied
  verbatim into `Suggested.lean`, marked with their owner.
- **Cusped manifolds and fillings.** Cusped hyperbolic manifolds, compact cores `M̄` with boundary
  tori `T₁, …, T_k`, peripheral subgroups `P_i`, meridian–longitude bases, slopes, holonomy
  parameters `u_i, v_i` and generalized Dehn surgery coefficients `(p_i, q_i) ∈ ℝ² ∪ {∞}` with
  `p_i u_i + q_i v_i = 2πi` are those of GeometricTopologyPartII's Conventions. A **filling
  coefficient** on `T_i` is either `∞` (the cusp is left open) or a nonzero `c_i ∈ ℤ²` up to sign;
  writing `c_i = n_i (p_i, q_i)` with `n_i ≥ 1` and `(p_i, q_i)` primitive, it fills the slope
  `p_i μ_i + q_i λ_i` with cone angle `2π/n_i`, and `n_i = 1` is a manifold filling. A sequence of
  filling data with a fixed set `J` of filled cusps **tends to infinity** if `‖c_i‖ → ∞` for every
  `i ∈ J`; this is the filter along which every convergence statement of Layer 4 is made.
- **Length spectrum.** A closed geodesic of `Q_Γ` is the image of the axis of a loxodromic element,
  and closed geodesics of `Q_Γ` correspond to conjugacy classes of loxodromic elements of `Γ`
  (counted unoriented, `[γ]` with `[γ⁻¹]`), primitive or not. Multiplicity counts classes, not
  images: for torsion-free `Γ` a class and its inverse are distinct, so the unoriented count is half
  the count of classes.
- **Manifolds with totally geodesic boundary** are complete Riemannian `3`-manifolds with boundary,
  locally isometric to closed half-spaces of `ℍ³` (Layer 5.3).

## Layer 1: the Chabauty topology

### 1.1 The Chabauty topology on closed sets

The **Chabauty topology** on the closed subsets `TopologicalSpace.Closeds X` of a topological
space `X` is the Fell topology of RandomClosedSetsAndBooleanModels §1.1 (`fellTopology`),
generated by the sets `{F : F ∩ C = ∅}` for compact `C` and `{F : F ∩ U ≠ ∅}` for open `U`. That
section proves what this roadmap uses of it: for `X` locally compact, second countable and
Hausdorff, the topology is compact, Hausdorff and second countable, hence metrizable, and a
sequence `F_n` converges to `F` iff (i) every `x ∈ F` is a limit of a sequence with
`x_n ∈ F_n` for all sufficiently large `n`, and
(ii) every limit of a subsequence `x_{n_j} ∈ F_{n_j}` lies in `F` (the **Kuratowski criterion**;
Thurston, *The Geometry and Topology of Three-Manifolds*, Definition 9.1.1, is this criterion for
subgroups). `Suggested.lean` copies `fellTopology`, marked with its owner, and passes it
explicitly, since Mathlib gives `Closeds X` of a metric space the topology of the Hausdorff
distance.

**Checks.**
- *Escaping points.* In `X = ℝ`, `{n}` converges to `∅`, and `{0, n}` converges to `{0}`: the
  topology sees only compact windows. The Hausdorff distance on closed sets would make neither
  converge.
- *An empty initial term.* `F₀ = ∅`, `F_n = {0}` for `n ≥ 1` converges to `{0}` in `ℝ`;
  the approximating points belong to `F_n` only on a tail.

*Needs:* RandomClosedSetsAndBooleanModels §1.1; Mathlib `TopologicalSpace.Closeds`.

### 1.2 The space of closed subgroups

For a locally compact Hausdorff topological group `H`, Mathlib's `ClosedSubgroup H` carries the
Chabauty topology induced from §1.1, LatticesInLieGroups §2.2's `chabauty`, which is compact and
Hausdorff, with continuous conjugation action `(g, Γ) ↦ gΓg⁻¹` (LatticesInLieGroups §2.2; for Lie
groups, Thurston, Proposition 9.1.6). Prove:

- If `Γ_n → Γ` and `Δ_n → Δ` with `Δ_n ≤ Γ_n`, then `Δ ≤ Γ`. If `ρ_n : G → H` are homomorphisms
  converging pointwise to `ρ` and the closures of `ρ_n(G)` converge to `Γ`, then `ρ(G) ≤ Γ`
  (Thurston, Proposition 9.1.5).
- `PSL(2, ℂ)` is a second countable, locally compact, Hausdorff topological group, the quotient of
  `SL(2, ℂ)` by its finite centre, acting continuously and properly on `ℍ³` with compact point
  stabilizers conjugate to `K`. A discrete subgroup is closed (Mathlib
  `Subgroup.isClosed_of_discreteTopology`), so Kleinian groups are points of `ClosedSubgroup PSL(2, ℂ)`.

**Checks.**
- *Finite-index subgroups shrink to the trivial group.* For a residually finite group, a
  decreasing sequence of finite-index normal subgroups with trivial intersection converges to
  `{1}`; for `SL(2, ℤ) ⊂ SL(2, ℝ)`, the principal congruence subgroups `Γ(m!)` converge to `{1}`
  as `m → ∞`, although each is a lattice: Chabauty limits do not preserve covolume.
- *Dense limits.* The cyclic groups generated by the rotation by `2π/n` about a fixed axis converge
  to the circle group of all rotations about that axis, a closed subgroup that is not discrete.

*Needs:* §1.1; LatticesInLieGroups §2.2; Mathlib `ClosedSubgroup`,
`Subgroup.isClosed_of_discreteTopology`, `Matrix.ProjectiveSpecialLinearGroup`, `QuotientGroup`
topologies; KleinianGroups §§0.1–0.2, §1.1.

### 1.3 Limits of discrete subgroups of `PSL(2, ℂ)`

Prove, for a sequence of Kleinian groups `Γ_n` converging to a closed subgroup `Γ` in the
Chabauty topology:

0. **Abelian neighbourhood.** There is a neighbourhood `U` of `1` in `PSL(2, ℂ)` such that any two
   elements of `Δ ∩ U` commute, for every discrete `Δ ≤ PSL(2, ℂ)`, and no element of `U ∖ {1}` has
   order `2` (Thurston, the proof of Lemma 5.10.1). Route: Zassenhaus' theorem for the closed
   subgroup `SL(2, ℂ)` of `GL₂(ℂ)` (BallQuotientsAndComplexHyperbolicLattices §4.4) gives a
   neighbourhood of `1` whose intersection with every discrete subgroup of `SL(2, ℂ)` generates a
   nilpotent group. Take for `U` its image in `PSL(2, ℂ)` with the closed set of half-turns
   (`tr² = 0`) removed; since the preimage of a discrete `Δ` is discrete and nilpotency passes to
   images, `Δ ∩ U` generates a discrete nilpotent group `N`. Having no free subgroup of rank `2`,
   `N` is elementary (GeometricallyFiniteKleinianGroups §2.3), and in each case of the
   classification there its elements other than half-turns commute: a nilpotent finite group of
   the list is cyclic or dihedral of order a power of `2`; a nilpotent group of motions
   `z ↦ az + c` of `ℂ`, `|a| = 1`, is abelian, since it embeds in the circle by `a` when it has no
   translation, and has no element with `a ≠ 1` when it has a translation by `b ≠ 0`, the iterated
   commutators of the two being the translations by `(a − 1)^k b ≠ 0`; and the elements of a group
   preserving a pair that exchange the pair are half-turns.
1. **Small elements commute in the limit.** There is a smaller neighbourhood `U′ ⊆ U` of `1` such
   that any two elements of `Γ ∩ U′` commute: they are limits of elements of `Γ_n ∩ U`, which commute
   by item 0 (Thurston, Corollary 9.1.8).
2. **Discreteness.** If `Γ` is not discrete, it has an invariant pair. Route: choose nontrivial
   `g_k ∈ Γ` with `g_k → 1`, all in `U′`. Commuting nontrivial elements of `PSL(2, ℂ)` that are not
   of order `2` have the same fixed set in `Ĉ` (GeometricallyFiniteKleinianGroups §1.3), so by item 1
   all the `g_k` have one fixed set `F ⊂ Ĉ` with `1 ≤ |F| ≤ 2`. For `γ ∈ Γ` the conjugates
   `γ g_k γ⁻¹` tend to `1`, so for large `k` they lie in `U′`, commute with `g_k` and have fixed set
   `γF`; hence `γF = F`.
3. **Uniform discreteness.** If `Γ` is discrete there is a neighbourhood `U` of `1` with
   `Γ_n ∩ U = {1}` for all large `n`. Route: a nontrivial element of `Γ_n` close to `1` has powers
   leaving any small neighbourhood through a fixed compact annulus about `1`, where `Γ_n` is close
   to `Γ ∖ {1}`, which avoids a smaller neighbourhood of `1`.
4. **Torsion.** If `Γ` is discrete and every `Γ_n` is torsion free, then `Γ` is torsion free: an
   element `g ∈ Γ` of order `m` is a limit of `g_n ∈ Γ_n` with `g_n^m → 1`, so `g_n^m = 1` for large
   `n` by item 3.
5. **Limits containing a non-elementary group.** If `Γ` contains a subgroup that is non-elementary
   in Jørgensen's sense, or two loxodromic elements with disjoint fixed sets, then `Γ` has no
   invariant pair, so `Γ` is discrete by item 2.

**Checks.**
- *Indiscrete limits.* The groups `⟨z ↦ z + 1/n⟩` are Kleinian and converge to the group of real
  translations, which is not discrete and fixes `∞`. The rotations by `2π/n` about the vertical axis
  over `0` converge to the circle group of all such rotations, which preserves `{0, ∞}` and whose
  limit set is `Ĉ ∖ {0, ∞}`, its orbits being the circles `|z| = r > 0` and the two fixed points:
  item 2 cannot be phrased with GeometricallyFiniteKleinianGroups §2.3's notion of elementary.
- *Non-elementary groups with a limit fixing a point.* Let `Γ` be KleinianGroups' torsion-free
  congruence group `Γ(2 + i)` and `h_n(z) = z/n`. The groups `h_n Γ h_n⁻¹` are non-elementary and
  Kleinian, and converge to the group of all translations `z ↦ z + b`, `b ∈ ℂ`: an element
  `[[a, b], [c, d]]` with `c ≠ 0` is conjugated to `[[a, b/n], [c n, d]]`, which leaves every
  compact set, and the elements with `c = 0` are the translations by `(2 + i)ℤ[i]` (the units
  `±i` are not `≡ 1 mod (2 + i)`), conjugated to translations by `(2 + i)ℤ[i]/n`. So item 5 needs
  its hypothesis on the limit, not on the `Γ_n`.
- *Item 4 needs a discrete limit.* For `ω = e^{2πi/3}` the groups generated by
  `g_n(z) = e^{1/n} ω z` are cyclic, loxodromic, discrete and torsion free; since the exponents
  `k/n` with `k` in a fixed class modulo `3` are dense in `ℝ`, they converge to the indiscrete group
  `{z ↦ e^s ω^j z}`, which contains the rotation `z ↦ ωz` of order `3`.

*Needs:* §1.2; BallQuotientsAndComplexHyperbolicLattices §4.4; GeometricallyFiniteKleinianGroups
§§1.1, 1.3, 1.5, 2.3; KleinianGroups §3.3.

**Dependencies.** §1.1 uses RandomClosedSetsAndBooleanModels §1.1, and §1.2 LatticesInLieGroups
§2.2, with KleinianGroups Layers 0–1 for the action; §1.3 uses
BallQuotientsAndComplexHyperbolicLattices §4.4 and GeometricallyFiniteKleinianGroups Layers 1–2.

## Layer 2: representations and algebraic convergence

### 2.1 Representation spaces

For a group `G`, `Hom(G, PSL(2, ℂ))` carries the topology of pointwise convergence, the subspace
topology of the product `G → PSL(2, ℂ)`. For `G` generated by a finite tuple `S`, the restriction
`ρ ↦ (ρ(s))_{s ∈ S}` is a homeomorphism onto a closed subset of `PSL(2, ℂ)^S`, cut out by the
relations (GeometricallyFiniteKleinianGroups §9.3), so the topology does not depend on `S` and
`Hom(G, PSL(2, ℂ))` is second countable, locally compact and Hausdorff. Define `D(G) ⊆ Hom(G, PSL(2, ℂ))`, the representations
that are injective with discrete image, and `AH(G) = D(G)/PSL(2, ℂ)` with the quotient topology
of the conjugation action. Prove that `PSL(2, ℂ)` acts continuously by conjugation, and that a
homomorphism `G' → G` induces a continuous restriction map. GeometricTopologyPartII's Ehresmann–Thurston
principle (its §1.3) is stated for this topology.

**Checks.**
- *Free groups.* For the free group on `S`, `Hom(F_S, PSL(2, ℂ)) = PSL(2, ℂ)^S`.
- *Pointwise is the right topology for infinitely generated groups.* For `G = ℚ`, a representation
  is determined by its values on `1/m!` for all `m`, and the topology is not that of any finite
  tuple; the theorem of this section assumes finite generation.

*Needs:* §1.2; GeometricallyFiniteKleinianGroups §9.3; Mathlib `Pi.topologicalSpace`, `MonoidHom`,
`Group.FG`.

### 2.2 The Jørgensen–Chuckrow theorem

Let `G` be a finitely generated group that is not virtually abelian. Prove:

1. If `ρ_n : G → PSL(2, ℂ)` have discrete non-elementary images and `ρ_n → ρ`, then `ρ(G)` is
   discrete and non-elementary (Jørgensen, *On discrete groups of Möbius transformations*, Amer. J.
   Math. 98 (1976); Jørgensen–Klein, *Algebraic convergence of finitely generated Kleinian groups*,
   Quart. J. Math. Oxford 33 (1982)).
2. **Chuckrow's theorem.** If moreover every `ρ_n` is injective, so is `ρ` (Chuckrow, *On Schottky
   groups with applications to Kleinian groups*, Ann. of Math. 88 (1968)).
3. `D(G)` is closed in `Hom(G, PSL(2, ℂ))`.

The route goes through two lemmas, which are targets here:

- **(a) Near-parabolic generators.** Let `Δ ≤ PSL(2, ℂ)` be discrete, generated by a finite set
  `S`, and `g ∈ Δ ∖ {1}` with `|tr² g − 4| < 1`. If `⟨g, s⟩` is elementary for every `s ∈ S`, then
  `Δ` is elementary. Route: `|tr² g − 4| < 1` excludes elliptic elements of order at most `6`, so an
  elementary group containing `g` is not one of the polyhedral groups `A₄`, `S₄`, `A₅`
  (GeometricallyFiniteKleinianGroups §2.3) and preserves the fixed set of `g` (one point if `g` is
  parabolic, the two fixed points otherwise); then every `s ∈ S`, hence `Δ`, preserves that set,
  and a discrete group with an invariant pair is elementary.
- **(b) Loxodromic limits survive** (Jørgensen–Klein 1982). If `ρ_n → ρ` with every `ρ_n(G)`
  discrete and non-elementary, then `ρ(G)` contains two loxodromic elements with disjoint fixed sets.

Route for 1–3: for 2, take `g ∈ G` with `ρ(g) = 1` and `ρ_n(g) ≠ 1`, and a finite generating set
`S`. Jørgensen's inequality (GeometricallyFiniteKleinianGroups §1.5) applied to
`⟨ρ_n(g), ρ_n(s)⟩`, `s ∈ S`, gives `|tr² ρ_n(g) − 4| + |tr [ρ_n(g), ρ_n(s)] − 2| ≥ 1` unless that
two-generator group is elementary. Both terms tend to `0`, so for large `n` all these groups are
elementary, and lemma (a) applied to `⟨ρ_n(g), ρ_n(S)⟩ = ρ_n(G)` makes `ρ_n(G)` elementary, a
contradiction. For 1, lemma (b) shows that `ρ(G)` has no invariant pair, so a Chabauty limit `Γ` of a
subsequence of the `ρ_n(G)`, which contains `ρ(G)` by §1.2, is discrete by §1.3 item 5, and so is
`ρ(G)`; it is non-elementary since it contains the two loxodromic elements. 3 is 1 and 2 together.

**Checks.**
- *The hypothesis on `G` is needed.* For `G = ℤ`, `ρ_n(1) = diag(e^{1/n}, e^{−1/n})` are discrete
  and faithful and converge to the trivial representation.
- *Elementary images are excluded.* For `G` free on two generators and rationals `a_n/b_n → √2`,
  let `ρ_n` send them to `z ↦ z + 1` and `z ↦ z + a_n/b_n`. Each image is the discrete group of
  translations by `(1/b_n)ℤ`, elementary, and the limit, generated by translations by `1` and `√2`,
  is not discrete: item 1 needs non-elementary images.

*Needs:* §§1.2–1.3, 2.1; GeometricallyFiniteKleinianGroups §§1.3, 1.5, 2.3.

### 2.3 The conjugation action and `AH(G)`

Let `G` be finitely generated. Prove that `PSL(2, ℂ)` acts freely and properly by conjugation on
the open subset of representations whose image is non-elementary in Jørgensen's sense, so that
the quotient is Hausdorff
(Kapovich, *Hyperbolic Manifolds and Discrete Groups*, Chapter 8). Deduce for `G` not virtually
abelian: `AH(G)` is Hausdorff, closed in the quotient of that open subset, and
its topology is that of convergence of representatives: `[ρ_n] → [ρ]` iff there are
`g_n ∈ PSL(2, ℂ)` with `g_n ρ_n g_n⁻¹ → ρ`.

- The stabilizer of such a representation is trivial: the centralizer in `PSL(2, ℂ)` of a
  subgroup that is non-elementary in Jørgensen's sense is trivial.

**Checks.**
- *Reducible representations break properness.* For `G = ℤ` and `ρ(1) = z ↦ z + 1`, conjugation by
  `diag(t, t⁻¹)` gives `z ↦ z + t²`, whose closure as `t → 0` contains the trivial representation:
  the orbit is not closed and the quotient of all of `Hom(ℤ, PSL(2, ℂ))` is not Hausdorff.

*Needs:* §§2.1–2.2; GeometricallyFiniteKleinianGroups §§1.3, 2.3.

### 2.4 Algebraic and geometric limits

For representations `ρ_n ∈ D(G)` converging to `ρ`, a **geometric limit** is a Chabauty limit `Γ`
of a subsequence of the groups `ρ_n(G)`; the convergence is **strong** if `ρ(G)` is the
geometric limit of the whole sequence (Thurston, Definitions 9.1.2–9.1.3). Prove for `G`
finitely generated and not virtually abelian:

- every subsequence of `(ρ_n)` has a further subsequence with a geometric limit `Γ`, every
  geometric limit is a Kleinian group, and `ρ(G) ≤ Γ` (Thurston, Propositions 9.1.5–9.1.6 and
  Corollary 9.1.8; Jørgensen–Marden, *Algebraic and geometric convergence of Kleinian groups*,
  Math. Scand. 66 (1990));
- if every `ρ_n(G)` is torsion free, every geometric limit is torsion free (§1.3 item 4), and
  `ℍ³/ρ(G) → ℍ³/Γ` is a covering map of hyperbolic manifolds;
- if `ρ(G)` has finite covolume, it has finite index in every geometric limit, by the index law of
  KleinianGroups §1.3.

**Checks.**
- *Thurston's example.* For `w_n = 1/n² + πi/n` let `ρ_n : ℤ → PSL(2, ℂ)` send `1` to the image of
  `[[e^{w_n}, n sinh w_n], [0, e^{−w_n}]]`. Each `ρ_n(ℤ)` is generated by a loxodromic element, hence
  discrete. Since `[[e^w, a sinh w], [0, e^{−w}]]` is a one-parameter group in `w` for fixed `a`,
  `ρ_n(n)` is the image of `[[e^{n w_n}, n sinh(n w_n)], [0, e^{−n w_n}]]`, which tends to
  `[[−1, −1], [0, −1]]`, the translation `z ↦ z + 1`, while `ρ_n(1)` tends to the translation
  `z ↦ z + πi`. So the algebraic limit is the cyclic group of `z ↦ z + πi`, and every geometric
  limit contains the rank-two group generated by it and `z ↦ z + 1` (Thurston, Example 9.1.4):
  algebraic limits can be proper subgroups of geometric ones. The group `ℤ` is virtually abelian, so
  the example illustrates the phenomenon, not a failure of the theorems above.

*Needs:* §§1.2–1.3, 2.1–2.2; KleinianGroups §1.3 (covolume and index).

**Dependencies.** Layer 1; GeometricallyFiniteKleinianGroups Layers 1–2 and
GeometricallyFiniteKleinianGroups §9.3.

## Layer 3: geometric convergence of quotients

### 3.1 Quotient orbifolds and the geometric topology

For a closed subgroup `Γ ≤ PSL(2, ℂ)` define `Q_Γ = ℍ³/Γ` with the quotient metric of the
Conventions, Tau Ceti's orbit-space pseudometric `MulAction.orbitRel.Quotient.instPseudoMetricSpace`,
which is a metric because the orbits of `Γ` are closed (`isClosed_orbit`: the action of
`PSL(2, ℂ)` on `ℍ³` is proper and `Γ` is closed). The quotient map is `1`-Lipschitz by
`MulAction.orbitRel.Quotient.dist_mk_mk_le` and open by
`MulAction.orbitRel.Quotient.ball_mk`. Prove that `Q_Γ` is a proper metric space and that, with
base point `[o]`, it depends on `Γ` only up to conjugation by `K`. For a torsion-free Kleinian
group `Γ`, `Q_Γ` is the complete hyperbolic manifold of KleinianGroups §5.2 with its Riemannian distance. Define the **geometric topology** on framed
complete hyperbolic `3`-orbifolds as the Chabauty topology on their holonomy groups, and prove that
two torsion-free Kleinian groups `Γ, Γ'` give pointed isometric `(Q_Γ, [o])`, `(Q_{Γ'}, [o])` iff
`Γ' = kΓk⁻¹` for an isometry `k` of `ℍ³` fixing `o`, possibly orientation reversing (conjugation by
`z ↦ z̄` acting on matrix entries by complex conjugation).

**Checks.**
- *A loxodromic cyclic group.* For `Γ` generated by `z ↦ 2z`, `Q_Γ` is an open solid torus whose
  core closed geodesic is the image of the vertical axis over `0`, of length
  `log 2 = d(o, 2·o)`, `o` lying on the axis.
- *Indiscrete groups give degenerate quotients.* For the group of all translations, `Q_Γ` is
  isometric to `(0, ∞)` with the metric `|log(t/s)|`, the height coordinate.

*Needs:* §1.2; KleinianGroups §§0.4, 1.1, 5.2; GeometricTopology §7.1; Tau Ceti
`MulAction.orbitRel.Quotient.instPseudoMetricSpace`, `MulAction.orbitRel.Quotient.dist_mk_mk_eq_zero_iff`,
`MulAction.orbitRel.Quotient.dist_mk_mk_le`, `MulAction.orbitRel.Quotient.ball_mk`;
Mathlib `IsClosed.smul_right_of_isCompact`.

### 3.2 Chabauty convergence gives pointed Gromov–Hausdorff convergence

Let `X` be a proper metric space and `H` a locally compact group acting continuously, properly and
isometrically on `X`. Prove: if closed subgroups `Γ_n → Γ` in the Chabauty topology of `H`, then
`(X/Γ_n, [x₀]) → (X/Γ, [x₀])` in the pointed Gromov–Hausdorff sense for every `x₀ ∈ X`. Route: for
`R > 0` the set `C_R = {h : d(x₀, h x₀) ≤ 4R}` is compact. With `S > R`, elements of
`Γ_n ∩ C_R` are uniformly close to elements of `Γ ∩ C_S`, and elements of `Γ ∩ C_R` to elements
of `Γ_n ∩ C_S`, for large `n` (§1.1); the larger cutoff allows approximants to cross the boundary
of `C_R`. For `x, y ∈ B̄(x₀, R)` a minimizing `h` has
`d(x₀, h x₀) ≤ d(x₀, x) + d(x, h y) + d(h y, h x₀) ≤ R + 2R + R`, so the quotient distances
converge uniformly on pairs of representatives in this ball. For each class in
`B̄([x₀], R) ⊂ X/Γ_n`, choose a representative in `B̄(x₀, R)`, choosing `x₀` for the base
class, and map it to its `Γ`-class. Uniform convergence of distances gives the distortion and
density bounds for an `(R, ε)`-approximation; extend the map arbitrarily outside the ball.
Specialize to `X = ℍ³`, `H = PSL(2, ℂ)`, `x₀ = o`.

- **Limits are quotients.** If `(Q_{Γ_n}, [o])` converges in the pointed Gromov–Hausdorff sense to
  a proper pointed space `(Y, y)`, then `(Y, y)` is pointed isometric to `(Q_Γ, [o])` for every
  Chabauty accumulation point `Γ` of `(Γ_n)`: combine Chabauty compactness (§1.2), the theorem above
  and the uniqueness of proper limits (LengthSpacesAndPointedLimitsDictionary §1.3).
- **Discrete accumulation points.** If the `Γ_n` are torsion-free Kleinian and some accumulation
  point `Γ` is discrete, the pointed limit `(Y, y)` is the complete hyperbolic `3`-manifold `Q_Γ`
  (§1.3 item 4), and any two discrete accumulation points are conjugate by an isometry fixing `o`
  (§3.1).

**Checks.**
- *Closed cutoff boundary.* For translations of `ℝ`, `Γ_n = (1 + 1/n)ℤ → ℤ` (`n ≥ 1`),
  but `Γ_n ∩ [−1, 1] = {0}` while `ℤ ∩ [−1, 1] = {−1, 0, 1}`. The points `±1` must be
  approximated using a larger window.
- *Frames are invisible to the metric.* For `k ∈ K`, the constant sequence `Γ_n = Γ` and the
  sequence `Γ_n = k_n Γ k_n⁻¹` with `k_n ∈ K` alternating between `1` and `k` both converge in the
  pointed Gromov–Hausdorff sense, but the second does not converge in the Chabauty topology unless
  `k` normalizes `Γ`.
- *Collapse.* The groups `⟨z ↦ z + 1/n⟩` converge to the group of real translations (§1.3's
  Check), so their quotients converge to `ℍ³/ℝ`, which is isometric to `ℍ²` in the coordinates
  `(Im z, t)`, since `inf_b cosh d((z, t), (z′ + b, t′)) = 1 + ((Im z − Im z′)² + (t − t′)²)/(2tt′)`:
  a pointed limit that is no `3`-manifold.

*Needs:* §§1.1–1.2, 3.1; LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3.

### 3.3 Bi-Lipschitz convergence of balls

Let Kleinian groups `Γ_n → Γ` with `Γ` torsion-free Kleinian. Prove: for every `R > 0` and `ε > 0`, for
all large `n` the closed ball `B̄([o], R)` of `Q_{Γ_n}` lies in the regular part, and there is a smooth
embedding `φ_n` of a neighbourhood of `B̄([o], R) ⊂ Q_Γ` into the regular part of `Q_{Γ_n}`, sending
`[o]` to `[o]` with derivative the identity on the base frame, whose pull-back of the hyperbolic
metric is `ε`-close to the hyperbolic metric in the `C^m` norm for any fixed `m`, and which is
`(1 + ε)`-bi-Lipschitz on `B̄([o], R)` for the quotient metrics. Conversely, if `Γ_n` are Kleinian, torsion
allowed, `Γ` is torsion-free Kleinian, and such embeddings into the regular parts exist for every
`R` and `ε`, then `Γ_n → Γ`
(Canary–Epstein–Green, *Notes on notes of Thurston*, the chapter on the geometric topology;
Benedetti–Petronio, *Lectures on Hyperbolic Geometry*, Chapter E).

Route: choose `S > 16R` with `S ≠ d(o, γo)` for every `γ ∈ Γ`. The finite sets of elements
of `Γ_n` and `Γ` moving `o` by at most `S` are close and in bijection for large `n`
(§1.1 and §1.3 item 3). They include every element moving a point of `B̄(o, 4R)` by at most
`8R`, since its displacement at `o` is at most `16R`. A partition of unity on `Q_Γ` built from
a locally finite cover by small embedded balls, with the chart maps `ℍ³ → Q_{Γ_n}`, averages the nearly compatible local maps (a centre of mass in `ℍ³`) into
`φ_n`. For the converse, the lifts of `φ_n` to `B̄(o, R)` with `φ̃_n(o) = o` are `ε`-close to the
identity, and an element of `Γ_n` moving `o` by at most `R/2` is the deck transformation that the
lift identifies with an element of `Γ` close to it; the argument uses only the regular part of
`Q_{Γ_n}`, where the quotient map is a covering, so torsion in `Γ_n` does not enter.

- `φ_n` is equivariant in the limit: for `γ ∈ Γ` with `d(o, γo) ≤ R` the corresponding `γ_n ∈ Γ_n`
  converge to `γ`.
- The injectivity radius of `Q_{Γ_n}` converges to that of `Q_Γ` uniformly on `B̄([o], R)`.

**Checks.**
- *Torsion-free limit, orbifolds in the sequence.* The orbifold fillings of Layer 4 have torsion;
  the theorem still applies since only the limit is assumed torsion free, and its first conclusion
  says that the singular cores leave every ball.
- *Indiscrete limits have no smooth model.* For `⟨z ↦ z + 1/n⟩` the balls of radius `1` about `[o]`
  are solid cylinders of shrinking circumference, not bi-Lipschitz to any fixed hyperbolic ball.

*Needs:* §§1.3, 3.1–3.2; GeometricTopology §7.1; RiemannianGeometry R4.

### 3.4 Compactness of framed manifolds with an injectivity radius bound

For `ε > 0` prove that the set of torsion-free Kleinian groups `Γ` with `d(o, γo) ≥ ε` for every
`γ ≠ 1` is compact in the Chabauty topology (Thurston, Corollary 9.1.7), so framed complete
hyperbolic manifolds with injectivity radius at least `ε/2` at the base point form a compact
space. Route: the set is closed, since a limit of elements moving `o` by at least `ε` moves `o` by at
least `ε`, so a limit group is discrete, and torsion free by §1.3 item 4.

**Checks.**
- *The bound is needed.* The groups `⟨z ↦ e^{1/n} z⟩` have injectivity radius at `o` tending to `0`
  and converge to the indiscrete group of dilations.

*Needs:* §§1.2–1.3.

### 3.5 Volume under geometric convergence

For Kleinian groups `Γ_n → Γ` with `Γ` discrete, use
`covol(Γ) ≤ liminf covol(Γ_n)`, torsion allowed in the `Γ_n` and in `Γ`: §1.3 item 3 gives
uniform discreteness on a tail, so LatticesInLieGroups §2.3 applies. The normalized Haar
covolume equals hyperbolic covolume by HomogeneousDynamicsOnHyperbolicManifolds §1.5; its lattice
equivalence also identifies the infinite values. Prove the **tail estimate**: if moreover `Γ`
is torsion free and `covol(Γ_n) → covol(Γ) < ∞`, then for every `ε > 0` there is `R` with
`covol(Γ_n) − vol(φ_n(B̄([o], R))) < ε` for all large `n`.

**Checks.**
- *Only the liminf is bounded.* The Dehn fillings of Layer 4 have volumes strictly less than the
  limit's and converging to it (§4.4), and finite-index subgroups `Γ(m!)` of `PSL(2, ℤ[i])`
  converge to `{1}`, of infinite covolume, while their covolumes tend to infinity. In both the
  liminf is an equality while every term lies below the limit's covolume, so `covol(Γ) ≤ covol(Γ_n)`
  fails for every `n`: the statement bounds the liminf, not the terms.

*Needs:* §§1.3, 3.1, 3.3; KleinianGroups §§1.2–1.3, 5.2; LatticesInLieGroups §2.3;
HomogeneousDynamicsOnHyperbolicManifolds §1.5.

**Dependencies.** Layers 1–2; KleinianGroups Layers 0–2 and §5.2; GeometricTopology §7.1;
LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3; RiemannianGeometry R4;
LatticesInLieGroups §2.3; HomogeneousDynamicsOnHyperbolicManifolds §1.5.

## Layer 4: Dehn fillings as geometric limits

Throughout, `M` is a cusped hyperbolic manifold with compact core `M̄`, boundary tori
`T₁, …, T_k` and holonomy `ρ₀ : π₁(M̄) → PSL(2, ℂ)`, `Γ₀ = ρ₀(π₁ M̄)`, normalized so that the base
frame at a fixed point `x ∈ M̄` goes to the base frame at `o`.

### 4.1 Hyperbolic cone-manifolds with angles `2π/n` are Kleinian quotients

Let `N` be a connected oriented `3`-manifold, `C = C₁ ∪ … ∪ C_m ⊂ N` disjoint embedded circles, and
`n_i ≥ 2` integers, and let `N ∖ C` carry a hyperbolic metric whose metric completion is `N`, near
each point of `C_i` isometric to a neighbourhood of a point of the axis in `ℍ³/⟨r_i⟩`, `r_i` the
rotation by `2π/n_i` about that axis. Prove that the holonomy `ρ : π₁(N ∖ C) → PSL(2, ℂ)` of the
hyperbolic structure on `N ∖ C` (GeometricTopologyPartII §1.1) has Kleinian image `Γ`, that its
kernel is the normal closure of the `μ_i^{n_i}`, `μ_i` a meridian of `C_i`, and that the developing
map induces an isometry `Q_Γ ≅ N` carrying the regular part onto `N ∖ C` and the singular set onto
`C` (Thurston, Proposition 13.3.2, for complete `(G, X)`-orbifolds).

Route: `ρ(μ_i)` is the rotation by `2π/n_i` about the axis of the tube about `C_i`, and the
holonomy of the tube group `⟨μ_i, ν_i⟩` (`ν_i` a curve parallel to `C_i`) is generated by that rotation and
a loxodromic with the same axis, so `ker ρ` meets the tube group in `⟨μ_i^{n_i}⟩`. Over the punctured tube about
`C_i`, the covering `N̂ ∖ C̃ → N ∖ C` with group `ker ρ` restricts to covers with group
`⟨μ_i^{n_i}⟩`, which unwrap the longitude as well; the metric completion of each is the `n_i`-fold
branched cover of the universal cover of the tube, a smooth hyperbolic manifold, so the metric
completion `N̂` is a smooth complete hyperbolic manifold; the developing map descends to a local
isometry `N̂ → ℍ³`, which is a covering (RiemannianGeometry R4), hence an isometry. The deck
group `Γ` of the branched covering `N̂ = ℍ³ → N` acts properly, so it is discrete, and
`π₁(N̂) = 1` is `ker ρ` modulo the meridians of the lifted cores (van Kampen), which are the
conjugates of the `μ_i^{n_i}`.

**Checks.**
- *Angle `2π/n` is needed.* For a cone angle `α ∉ 2π/ℕ` the holonomy of the meridian is a rotation
  of infinite or wrong order, and the completion is no quotient `Q_Γ`: GeometricTopologyPartII
  §4.2's Check `(2, 0)` gives angle `π`, an orbifold, while `(3/2)(1, 0)` gives angle `4π/3`.
- *`n = 1` is the manifold case.* With all `n_i = 1` the statement is GeometricTopologyPartII §1.1
  item 4 for the complete manifold `N`.

*Needs:* §3.1; GeometricTopologyPartII §1.1; GeometricTopology §1.1; RiemannianGeometry R4;
Mathlib `IsCoveringMap`.

### 4.2 Orbifold Dehn fillings

For filling data `c = (c_i)` on `M̄` (Conventions), `c_i = n_i(p_i, q_i)` on a set `J` of cusps and
`∞` on the others, let `M̄(c)` be the Dehn filling of `M̄` along the slopes `p_i μ_i + q_i λ_i`,
`i ∈ J` (GeometricTopology §5.2), with core circles `C_i`. Prove: there is a finite set `E_i` of
nonzero vectors of `ℤ²` for each `i` such that whenever `c_i ∉ ±E_i` for all `i ∈ J`, the
generalized coefficients `c_i` are realized by a point `χ_c` of the deformation space of
GeometricTopologyPartII §4.1, the completion of its structure is a hyperbolic cone-manifold
structure on the interior of `M̄(c)` with cone angle `2π/n_i` along `C_i` and cusps at the unfilled
tori, and by §4.1 it is `Q_{Γ_c}` for a Kleinian group

`Γ_c = ρ_c(π₁ M̄) ≅ π₁(M̄) / ⟨⟨ (μ_i^{p_i} λ_i^{q_i})^{n_i} : i ∈ J ⟩⟩`,

torsion free iff every `n_i = 1`, of finite covolume, with the core `C_i` a closed geodesic of the
regular part when `n_i = 1` and a singular geodesic otherwise. When every `n_i = 1` this is the
hyperbolic Dehn surgery theorem of GeometricTopologyPartII §4.4, and the structure is the unique
complete hyperbolic structure on `M̄(c)` by Mostow–Prasad rigidity (GeometricTopology §7.3).

- **Cone completion lemma.** For a point of the deformation space with `u_i ≠ 0` and generalized
  coefficient `t(p_i, q_i)`, `(p_i, q_i)` coprime and `t > 0` real, the metric completion of the
  `i`-th end is a solid torus filling the slope `p_i μ_i + q_i λ_i`, with a hyperbolic cone-manifold
  metric singular along the core with cone angle `2π/t` (Thurston, §§4.4–4.5 and 5.8). Route: as in
  GeometricTopologyPartII §4.2 the end develops into the complement of the common axis of the
  peripheral holonomy, on which `p_i μ_i + q_i λ_i` acts as the rotation by `2π/t` and a curve with
  intersection number one with it as a loxodromic; the completion adds the quotient of the axis.
  GeometricTopologyPartII §4.2 is the case `t = 1`, and its §4.5 states the cone-manifold structures
  for `t ≥ 1` and slopes outside a finite set; here the slope is arbitrary and only `t(p_i, q_i)` is
  required to be large.

Route: GeometricTopologyPartII §4.3 makes the generalized coefficients a homeomorphism from a
punctured neighbourhood onto a neighbourhood of `∞` in each factor; a neighbourhood of
`(∞, …, ∞)` contains a product of complements of closed discs centred at `0`, which meet `ℤ²` in
finite sets `E_i` (taking discs makes every `t c_i`, `t ≥ 1`, realized when `c_i` is); the cone
completion lemma with `t = n_i` and §4.1 give the quotient. The unfilled ends are cusps by
GeometricTopologyPartII §1.5.

- **Simultaneous fillings.** The finite sets `E_i` work for every choice of the set `J` and of the
  multiplicities at once: the conclusion holds for any mixture of manifold fillings, orbifold
  fillings and open cusps.

**Checks.**
- *Borromean rings.* For the complement of the Borromean rings, the filling `(1, 0)` of one
  component unlinks the other two, so infinitely many fillings with that first coefficient are
  connected sums of lens spaces (Thurston, the example after Theorem 5.8.2): the finite sets constrain
  every filled cusp at once, and a coefficient fixed at a small value is not covered.
- *Exceptional slopes, large multiples.* For the figure-eight knot complement the slope `(1, 0)`
  is exceptional (its filling is `S³`), yet `c = n(1, 0)` with `n` large gives a closed hyperbolic
  orbifold with underlying space `S³` and singular locus the figure-eight knot with cone angle
  `2π/n`. The finite sets `E_i` are sets of vectors, not of slopes; `(1, 0)`, `(2, 0)` and `(3, 0)`
  lie in every admissible `E` (the orbifolds with cone angles `π` and `2π/3` are spherical and
  Euclidean).

*Needs:* §4.1; GeometricTopologyPartII §§1.5, 4.1–4.5; GeometricTopology §§5.2, 7.3.

### 4.3 Geometric convergence of fillings

Let filling data `c` tend to infinity with fixed `J`, and normalize `ρ_c` near `ρ₀` as in
GeometricTopologyPartII §4.1, so that the structure on `M̄` near the complete one sends the base frame
at `x` to that at `o`. Prove:

1. **Algebraic convergence.** `ρ_c → ρ₀` in `Hom(π₁ M̄, PSL(2, ℂ))`.
2. **Geometric convergence.** `Γ_c → Γ₀` in the Chabauty topology, and `(Q_{Γ_c}, [o]) → (M, x)`
   in the pointed Gromov–Hausdorff sense (§3.2).
3. **Bi-Lipschitz convergence respecting the cusps.** For every `t ≥ 0` let `M̄_t ⊃ M̄` be the
   truncation of `M` at depth `t` in each cusp. For every `t` and `ε > 0` there is `R(t, ε)` such
   that for all `c` with `‖c_i‖ ≥ R(t, ε)` for every `i ∈ J` there is a smooth embedding `φ_c : M̄_t → Q_{Γ_c}` into the regular part as in §3.3,
   `ε`-close to an isometry in `C^m`, sending `x` to `[o]` with derivative the identity on the base
   frame; the complement of `φ_c(M̄_t)` is the disjoint union of the cusp ends at `T_i`, `i ∉ J`, and
   of solid tori `V_i`, `i ∈ J`, with `∂V_i = φ_c(T_i × {t})` and `C_i ⊂ V_i`.
4. **Cores.** The length of the core `C_i` tends to `0`, and its distance from `[o]` tends to
   infinity; more precisely `d(C_i, φ_c(T_i × {t})) → ∞` for every fixed `t`.

Route: 1 because the generalized coefficients tend to `∞` iff `u_i → 0` (GeometricTopologyPartII
§4.3), and `χ_c → χ₀`; 3 from the Ehresmann–Thurston principle (GeometricTopologyPartII §1.3)
applied to the compact `M̄_t`: the structure with holonomy `ρ_c` on `M̄_t` is `C^∞`-close to the
complete one, and the completion adds `V_i ∖ M̄_t`, the completed end; 2 from 3 and the converse
in §3.3, which allows torsion in the `Γ_c` since `φ_c` lands in the regular part; 4 because the
core's real length `|Re(r_i u_i + s_i v_i)|` tends to `0`, by the real-length calculation of
GeometricTopologyPartII §4.5 with cone angle `2π/n_i`. Indeed, writing `τ_i(u) = v_i/u_i`, the
surgery equation and `p_i s_i − q_i r_i = 1` give length
`(2π/n_i)|Im τ_i(u)|/|p_i + q_i τ_i(u)|²`; since `τ_i(u)` tends to a nonreal cusp shape, this
tends to zero whenever `n_i‖(p_i, q_i)‖ → ∞`. Separately, a path from `φ_c(T_i × {t})` to `C_i`
crosses the images of `T_i × [t, t']` for every `t' ≥ t` lying in `φ_{c}(M̄_{t'})` for `c` large (Thurston, the example closing §5.12, for
manifold fillings converging to the Whitehead link complement).

**Checks.**
- *Short cores can retain rotation.* For primitive slopes `(p, q) = (2m + 1, 2)` choose
  `(r, s) = (m, 1)`, so `ps − qr = 1`. For manifold fillings the surgery equation gives
  `ru + sv = πi − u/2 → πi` modulo `2πiℤ`, whereas its real part tends to zero.
- *Figure-eight fillings.* The orbifolds of §4.2's Check converge, as `n → ∞`, to the figure-eight
  knot complement pointed in its thick part, and so do the manifold fillings `(p, q)` with
  `p² + q² → ∞`.
- *All filled coefficients must grow.* For the Whitehead link complement `M`, filling cusp `1` with
  a fixed primitive coefficient `c₁` in the range of §4.2, so that `M(c₁)` is a manifold, and cusp
  `2` with coefficients tending to infinity
  gives quotients converging to the one-cusped manifold `M(c₁)` (§4.3 applied to it), whose volume
  is less than `vol(M)` (§4.4), not to `M`: the filter of the Conventions asks every filled
  coefficient to tend to infinity.

*Needs:* §§2.1, 3.2–3.3, 4.2; GeometricTopologyPartII §§1.3, 4.1–4.3, 4.5.

### 4.4 Volumes of fillings

Prove, for filling data with `J ≠ ∅` and `c_i ∉ ±E_i` for every `i ∈ J` (§4.2):

- **Schläfli on the whole deformation space.** On a neighbourhood of the complete structure `χ₀`
  in the deformation space of GeometricTopologyPartII §4.1, on the cone-manifold structures with
  generalized coefficients `t(p_i, q_i)`, `t > 0` real and large, for arbitrary slopes `(p_i, q_i)`,
  the volume `V` is a differentiable function of the cone angles `α_i = 2π/t_i` with
  `∂V/∂α_i = −ℓ_i/2`, `ℓ_i` the length of the `i`-th singular core, and `V` extends continuously
  to the complete structure, `α_i = 0` for `i ∈ J`, with value `vol(M)` (Cooper–Hodgson–Kerckhoff,
  *Three-dimensional Orbifolds and Cone-Manifolds*, Theorem 3.20; Hodgson–Kerckhoff, *Rigidity of
  hyperbolic cone-manifolds and hyperbolic Dehn surgery*, J. Differential Geom. 48 (1998)).
  GeometricTopologyPartII §4.5 states this only for slopes outside a finite set; here it is a
  target, since the exceptional slopes with large multiples of §4.2's Check need it. Route: the
  proof of GeometricTopologyPartII §4.5 uses only that the structure is a smooth family of
  cone-manifold structures near `χ₀`, which the cone completion lemma of §4.2 supplies for every
  slope.
- `covol(Γ_c) < vol(M)`, and `covol(Γ_c)` is strictly increasing in each multiplicity `n_i` with
  the slopes fixed, for `n_i` in the range of §4.2.
- `covol(Γ_c) → vol(M)` as `c` tends to infinity.
- The tail estimate of §3.5: for every `ε > 0` there are `t` and `R` with
  `covol(Γ_c) − vol(φ_c(M̄_t)) < ε` for all `c` with `‖c_i‖ ≥ R` for every `i ∈ J`.

For manifold fillings, every `n_i = 1`, the strict inequality and the convergence of the second and
third items are GeometricTopologyPartII §4.5; this section adds the orbifold fillings, and §4.3 the
geometric convergence of the quotients.

Route: by the first item `V` strictly increases along the path of coefficients `s c_i`, `s ≥ 1`,
all cone angles decreasing together, and tends to `vol(M)` as `s → ∞`; this gives
`covol(Γ_c) < vol(M)` and the monotonicity. The convergence follows from
`covol(Γ_c) < vol(M)` and the lower semicontinuity of §3.5 applied to §4.3 item 2, without
computing the volumes of the completed ends. The tail estimate is §3.5's applied to §4.3.

**Checks.**
- *Monotonicity in `n`.* For the figure-eight orbifolds `n(1, 0)`, in the range of §4.2, the volumes
  increase with `n` and stay below `2.0298…`, the volume of the complement (GeometricTopology §7.3).

*Needs:* §§3.5, 4.2–4.3; GeometricTopologyPartII §§1.3, 4.1, 4.5; GeometricTopology §7.3.

**Dependencies.** Layers 1–3; GeometricTopologyPartII §§1.1, 1.3, 1.5, 4.1–4.5; GeometricTopology
§§1.1, 5.2, 7.3; RiemannianGeometry R4.

## Layer 5: the length spectrum

### 5.1 Closed geodesics of Kleinian orbifolds of finite covolume

For a Kleinian group `Γ` of finite covolume, torsion allowed, prove: for every `L`, only finitely
many conjugacy classes of `Γ` consist of loxodromic elements of translation length at most `L`. So the
complex length spectrum `{(λ(γ), multiplicity)}` is discrete with finite multiplicities.

Route, torsion-free case: a closed geodesic entering a cusp neighbourhood to depth `s` has length at
least `2s` (GeometricTopology §§7.3, 7.3.1, the cusp metric `dt² + e^{−2t} ds²`), so closed
geodesics of length at most `L` lie in a fixed compact set `C` of `Q_Γ`; their classes are
represented by elements `γ` with `d(x, γx) ≤ L + 2 diam C` for a lift `x` in a compact fundamental
set, finitely many by proper discontinuity (KleinianGroups §1.1). With torsion: `Γ` is finitely
generated (HomogeneousDynamicsOnHyperbolicManifolds §1.5) and has a torsion-free normal subgroup
`Γ'` of finite index `m` (Selberg's lemma, BallQuotientsAndComplexHyperbolicLattices §6.3, applied
to the finitely generated preimage `Γ̃ ≤ SL(2, ℂ)`: a torsion-free finite-index normal subgroup of
`Γ̃` can be taken with no eigenvalue of any element a nontrivial root
of unity, by the eigenvalue form of the lemma, and then its image in `PSL(2, ℂ)` is torsion free);
`γ^{m!}`
lies in `Γ'` with translation length at most `m!·L`, and an element has finitely many roots up to
conjugacy, its centralizer being virtually cyclic.

- For `γ` loxodromic, `τ(γ) = ℓ(γ) = 2 Re arcosh(± tr γ / 2)` (GeometricallyFiniteKleinianGroups
  §1.4), and `γ` is purely hyperbolic iff `tr² γ ∈ (4, ∞)`; then `ℓ(γ) = 2 arcosh(|tr γ|/2)`.
- The closed geodesics of a finite-volume hyperbolic manifold `M = Q_Γ` correspond bijectively to
  the unoriented conjugacy classes of loxodromic elements (GeometricallyFiniteKleinianGroups §1.4),
  and for torsion-free `Γ` no loxodromic class equals its inverse: an element conjugating `γ` to
  `γ⁻¹` exchanges the ends of its axis and so fixes a point of it.

**Checks.**
- *Finite covolume is needed.* Let `Γ` be the holonomy group of the figure-eight knot complement,
  `t ∈ Γ` a meridian and `Γ'` its commutator subgroup, the free fibre group, of infinite covolume.
  For a loxodromic `γ ∈ Γ'` the elements `t^j γ t^{−j}` have the same length and are pairwise not
  conjugate in `Γ'`: a conjugating element would differ from `t^{j−j'}` by an element of the
  centralizer of `γ`, which is cyclic and lies in `Γ'`.
- *Figure-eight knot complement.* Its holonomy lies in `PSL(2, ℤ[ω])` (GeometricTopologyPartII
  §1.1's Check), traces lie in `ℤ[ω]`, and the purely hyperbolic elements have `|tr| ≥ 3`, so every
  real length is at least `2 arcosh(3/2) = 1.9248…`.

*Needs:* KleinianGroups §§0.1–0.2, 1.1–1.3; GeometricTopology §§7.3, 7.3.1;
GeometricallyFiniteKleinianGroups §§1.1, 1.3–1.4; HomogeneousDynamicsOnHyperbolicManifolds §1.5;
BallQuotientsAndComplexHyperbolicLattices §6.3.

### 5.2 The real length spectrum

For a complete orientable hyperbolic `3`-manifold `M = Q_Γ` of finite volume define the
**real length spectrum** `σ(M) = (ℓ₁(M), ℓ₂(M), …)`: the lengths, with multiplicity, of the closed
geodesics (unoriented, primitive or not) whose complex length is real, listed nondecreasingly, and
padded with `∞` if there are finitely many (Calegari–Freedman–Walker, *Positivity of the universal
pairing in 3 dimensions*, Definition 5.3). Order such sequences lexicographically with
`σ(M) > σ(N)` iff `ℓ_i(M) = ℓ_i(N)` for `i < n` and `ℓ_n(M) < ℓ_n(N)` for some `n`: the
manifold with shorter geodesics is larger. Prove:

- `σ(M)` is well defined (by §5.1) and depends only on the isometry class of `M`; the order is a
  linear order on nondecreasing sequences in `[0, ∞]`;
- `ℓ_n(M) = inf {L : #{real closed geodesics of length ≤ L} ≥ n}`, so `σ` is determined by the
  counting function `N_ℝ(M, L)`;
- the **primitive real length spectrum** `σ_prim(M)`, counting only primitive closed geodesics, is
  well defined in the same way, and `σ(M)` is determined by the full complex length spectrum.

Calegari–Freedman–Walker's Definition 5.3 does not say whether non-primitive geodesics count, nor
whether a geodesic is counted with orientation. The convention here, unoriented and primitive or
not, is a choice, and the PositivityOfUniversalPairings roadmap reads Calegari–Freedman–Walker's
multiplicity formulas (5.2.1)–(5.2.3) with this convention in its §9.1 cusp-refined version of
Lemma 5.4; `σ_prim` is supplied in case the other reading is needed.

**Checks.**
- *Non-primitive geodesics enter.* A primitive closed geodesic with `θ = π` is not counted in `σ`,
  but its double, of real complex length and twice the length, is; so `σ` and `σ_prim` differ.
- *The sign convention.* If `M` has a real closed geodesic of length `1` and `N` has none of length
  at most `2`, then `σ(M) > σ(N)` (Calegari–Freedman–Walker's Warning after Definition 5.3).
- *Figure-eight knot complement.* `ℓ₁ ≥ 1.9248…` by §5.1's Check.

*Needs:* §5.1; Mathlib `Pi.Lex`, `OrderDual`.

### 5.3 Manifolds with totally geodesic boundary, doubles and orthogeodesics

A **hyperbolic manifold with totally geodesic boundary** is a connected orientable Riemannian
`3`-manifold `A` with boundary, complete as a metric space, every point having a neighbourhood
isometric to an open subset of a closed half-space of `ℍ³`. Prove:

1. **The double.** The double `DA = A ∪_{∂A} τA` carries a unique complete hyperbolic metric
   restricting to that of `A` on each copy, the exchange `τ` is an orientation-reversing isometric
   involution with fixed set `∂A`, totally geodesic, and `vol(DA) = 2 vol(A)`. Conversely every
   complete hyperbolic `D` with such an involution whose fixed set separates `D` into two halves
   exchanged by `τ` is the double of the closure of either half. `A` is the quotient of a closed
   convex `Γ_A`-invariant region of `ℍ³` bounded by disjoint planes, `Γ_A ≅ π₁(A)` torsion-free
   Kleinian.
2. **Orthogeodesics.** An **orthogeodesic** is a geodesic arc in `A` with both endpoints on `∂A`,
   perpendicular to `∂A` there. A proper arc of `A` lies in an **orthogeodesic class** if a lift
   joins two boundary planes of the universal cover whose closures in `ℍ³ ∪ Ĉ` are disjoint. Every
   such arc is homotopic, through proper arcs with endpoints sliding on `∂A`, to a unique
   orthogeodesic, the common perpendicular of the two planes, and the orthogeodesic is the strictly
   shortest arc in that class. This is narrower than topological essentiality: when `A` has annular
   cusps (the cusps meeting `∂A`, rank-one cusps whose cross-section is an annulus with boundary on
   `∂A`), an arc crossing an annular cusp from one boundary annulus to the other is essential but
   lies in no orthogeodesic class.
3. **Doubling.** The double `α ∪ τα` of an orthogeodesic of length `L` is a `τ`-invariant closed
   geodesic of `DA` of length `2L`, crossing `∂A` perpendicularly at two points, with real complex
   length: its holonomy is the composite of the reflections in two planes perpendicular to one
   axis, a pure translation. This is a bijection from orthogeodesics to the closed geodesics of
   `DA` that cross `∂A` exactly twice, both times perpendicularly.
4. **Finiteness.** If `A` has finite volume, there are finitely many orthogeodesics of length at
   most `L` for every `L`, by 3 and §5.1 applied to `DA`.
5. **Cusp-crossing arcs.** Let `A` have finite volume. If a lift of a proper geodesic arc of `A`
   joins two boundary planes `P, P'` whose closures meet, they meet at one point `ξ ∈ Ĉ`, which is
   the parabolic fixed point of an annular cusp of `A`, and `P, P'` are the two boundary planes
   through `ξ` bounding that cusp. Such an arc of length `δ` reaches into the cusp: there is a
   constant `C_A` such that every closed geodesic of `DA` containing it has length at least
   `2 log(1/sinh δ) − C_A`. Route: two lifts of the finite-area totally geodesic surface `∂A` that
   are asymptotic at a point that is conical for the stabilizer of `P` would give, after
   translating back by that stabilizer, infinitely many lifts meeting a compact set, against local
   finiteness; so `ξ` is parabolic. Normalize `ξ = ∞` with `P, P'` the vertical planes over two
   parallel lines at distance `w`, and an embedded cusp neighbourhood of `DA` at heights at least
   `h₀`. An arc from `P` to `P'` of length `δ` starts at height at least `w/sinh δ`, since a point at
   height `t` is at distance `arsinh(w/t)` from `P'`, and a geodesic of `ℍ³` that rises from height `h₀`
   to height `T` and leaves the horoball again has length at least `2 log(T/h₀)` inside it.
6. **Decomposition.** Every closed geodesic of `DA` lies in `∂A`, or in the interior of `A` or of
   `τA`, or crosses `∂A` transversally an even number `2m ≥ 2` of times and is cut at these
   crossings into `2m` proper geodesic arcs lying alternately in `A` and `τA`. If `A` has finite
   volume, each arc either lies in an orthogeodesic class and is at least as long as its
   orthogeodesic, or is a cusp-crossing arc as in 5; the second kind occurs only when `A` has
   annular cusps. Closed geodesics contained in `∂A` have real complex length.

The spectra of §5.2 and the arc geometry here supply PositivityOfUniversalPairings §9.1's
comparison of cusp count, cusp data and real spectrum, a cusp-refined version of
Calegari–Freedman–Walker's Lemma 5.4. The original proof treats every arc as orthogeodesic;
with annular cusps, item 5 supplies the cusp-crossing alternative used in that refined comparison.

**Checks.**
- *Cusps meeting the boundary.* For an annular cusp of `A`, normalized at `∞` between the planes
  over `Re z = 0` and `Re z = 1`, the arcs at height `t` between the two planes have length
  `2 arsinh(1/(2t)) → 0` and no orthogeodesic representative: item 2's class excludes them, and its
  last statement would be false without it. In `DA` the annular cusp doubles to a torus cusp.
- *Real complex length is forced only by doubling.* A closed geodesic in the interior of `A` can
  have any rotation; item 3 concerns doubled arcs only.

*Needs:* §§3.1, 5.1–5.2; GeometricTopology §§1.1, 1.3, 7.1, 7.3.1; RiemannianGeometry R4;
GeometricallyFiniteKleinianGroups §1.4.

### 5.4 The length spectrum under geometric convergence

Prove: let Kleinian groups `Γ_n → Γ` with `Γ` torsion-free Kleinian of finite covolume, and `L > 0` not the
length of a closed geodesic of `Q_Γ`.

1. For every closed geodesic `g` of `Q_Γ` of length `< L` and every compact neighbourhood of it,
   for large `n` there is exactly one closed geodesic `g_n` of `Q_{Γ_n}` in `φ_n` of that
   neighbourhood freely homotopic to `φ_n(g)`, and `λ(g_n) → λ(g)` in `ℂ/2πiℤ`.
2. For every `R`, closed geodesics of `Q_{Γ_n}` of length `< L` meeting `φ_n(B̄([o], R))` are, for
   large `n`, among the `g_n` of item 1.
3. **Dehn fillings.** In the situation of §4.3 there is `R(L)` such that for all `c` with
   `‖c_i‖ ≥ R(L)` for every `i ∈ J`, the closed geodesics of `Q_{Γ_c}` of length `< L` are the `g_c`
   of item 1 for the closed geodesics `g` of `M` of length `< L`, together with geodesics contained in the tubes `V_i`, whose classes lie in the image of the
   peripheral group `P_i`, isomorphic to `ℤ × ℤ/n_i`, and whose lengths are multiples of the core
   lengths.

Route: 1 from §3.3 and the hyperbolic Morse lemma (GeometricTopology §7.2) on the lifts
(a nearly geodesic closed curve is near a unique closed geodesic); 2 because a geodesic of length `< L` meeting `B̄([o], R)` stays in
`B̄([o], R + L)`, which is bi-Lipschitz to its limit; 3 because a closed geodesic of length `< L`
either meets `φ_c(M̄_t)`, and then lies in `φ_c(M̄_{t+L})` where item 2 applies, or lies in one
`V_i`, whose fundamental group is the image of `P_i`.

**Checks.**
- *`L` must avoid the spectrum.* If `g` has length exactly `L`, its approximants can have length
  slightly above `L`, and the count of geodesics of length `≤ L` can jump up in the limit.
- *Real length is not preserved.* A real closed geodesic of `M` can have approximants with small
  nonzero rotation in the fillings; item 1 gives convergence of complex length, not reality, and
  `σ(Q_{Γ_c})` need not converge to `σ(M)`.

*Needs:* §§3.3, 4.2–4.3, 5.1–5.2; GeometricallyFiniteKleinianGroups §1.4; GeometricTopology §7.2.

**Dependencies.** Layers 1, 3 and 4; KleinianGroups Layer 1; GeometricTopology §§1.1, 1.3,
7.1–7.3, 7.3.1; GeometricallyFiniteKleinianGroups §§1.3–1.4; HomogeneousDynamicsOnHyperbolicManifolds §1.5;
BallQuotientsAndComplexHyperbolicLattices §6.3; RiemannianGeometry R4.

## Layer 6: the thin part and the Jørgensen–Thurston theorem

### 6.1 The thin part of a complete hyperbolic `3`-manifold

Fix a **Margulis constant** `ε₃ > 0`: any two elements of a torsion-free Kleinian group that move a
common point of `ℍ³` by at most `ε₃` commute (first item). For a complete orientable hyperbolic
`3`-manifold `M = Q_Γ` and `0 < ε ≤ ε₃`, the `ε`-thin part `M_{(0, ε]}` is the set of points
through which some essential loop has length at most `ε`, and `M_{[ε, ∞)}` is the closure of its
complement. Prove:

- **the Margulis lemma for Kleinian groups.** Such an `ε₃` exists (Thurston, Lemma 5.10.1). Route:
  the covering argument of BallQuotientsAndComplexHyperbolicLattices §4.4, run with the
  neighbourhood `U` of §1.3 item 0 on the compact set of elements of `PSL(2, ℂ)` moving `o` by at
  most `1`, gives `ε₃ > 0` and `m` such that for every Kleinian group `Δ` and every `x ∈ ℍ³` the
  group generated by the elements of `Δ` moving `x` by at most `ε₃` has an abelian subgroup of
  index at most `m`. For torsion-free `Δ` that group is elementary
  (GeometricallyFiniteKleinianGroups §2.3) without elliptic elements (GeometricallyFiniteKleinianGroups
  §1.3), hence abelian: it is trivial if finite, consists of translations if its limit set is one
  point, and of elements fixing both points if its limit set is a pair, those exchanging the pair
  being half-turns;
- **thin components of complete manifolds.** For every complete orientable `M = Q_Γ`, of finite or
  infinite volume, each component of `M_{(0, ε]}` is a horoball modulo a parabolic `ℤ` or `ℤ²`, or
  a **Margulis tube**, the closed `r`-neighbourhood, `r ≥ 0`, of a closed geodesic of length at most
  `ε` modulo the `ℤ` it generates (Thurston, Corollary 5.10.2). Route: by the first item two deck
  transformations moving a common point by at most `ε` commute, so the horoballs and solid
  cylinders of the lifted thin part that meet are concentric;
- **finite volume.** If `M` has finite volume, then `M_{[ε, ∞)}` is compact, and `M_{(0, ε]}` has
  finitely many components, each a horoball modulo a parabolic `ℤ²` (a cusp) or a Margulis tube
  (Thurston, Proposition 5.11.1). Route (Thurston's proof): points of `M_{[ε, ∞)}` pairwise at
  distance at least `ε` are the centres of disjoint embedded balls of radius `ε/2`, so there are at
  most `vol(M)/vol B(ε/2)` of them and `M_{[ε, ∞)}` is compact; the thin components are finitely
  many because their frontiers lie in the compact boundary of `M_{[ε, ∞)}`; and a horoball modulo a
  parabolic `ℤ` has infinite volume;
- **tube radius.** There is a function `r_ε(ℓ) → ∞` as `ℓ → 0` such that a Margulis tube about a
  geodesic of length `ℓ` has radius at least `r_ε(ℓ)`: otherwise a short essential curve would lie on
  its boundary (Thurston, the proof of Theorem 5.12.1);
- **volume of the thin part.** `vol(M) ≤ vol(M_{[ε, ∞)}) + ½ area(∂M_{[ε, ∞)})` (Thurston,
  inequality 5.11.2a), from the volume-to-area ratio less than `½` of tubes and equal to `½` of cusps;
- **counting.** If `M` has finite volume, `M_{[ε, ∞)}` is covered by at most `C(ε) vol(M)` balls of
  radius `ε/2` (the proof of Thurston, Theorem 5.11.2), and each cusp component has volume at least
  `c(ε) > 0`, so a manifold with `k` cusps has volume at least `c(ε)·k`.

**Checks.**
- *The tube formula.* A tube of radius `r` about a geodesic of length `ℓ` has volume
  `πℓ sinh² r` and boundary area `2πℓ sinh r cosh r`, volume-to-area ratio `½ tanh r < ½`
  for `r > 0` (Thurston, §5.11). At `ℓ = 1`, `r = arctanh(1/2)`, these are `π/3` and
  `4π/3`, giving ratio `1/4`; a cusp with boundary area `A` has volume `A/2`.
- *Orientability.* In the Gieseking manifold (GeometricTopology §7.3) the cusp is a Klein-bottle
  cusp, which is not on the list: the second and third items use orientability.

*Needs:* §1.3; BallQuotientsAndComplexHyperbolicLattices §4.4; GeometricallyFiniteKleinianGroups
§§1.3, 2.3; GeometricTopology §§7.3, 7.3.1; KleinianGroups §5.2.

### 6.2 Jørgensen's compactness theorem

Prove (Thurston, Theorems 5.11.2 and 5.12.1; Gromov, *Hyperbolic manifolds (according to Thurston
and Jørgensen)*, Séminaire Bourbaki 546 (1979/80)): let `M_n` be complete orientable hyperbolic
`3`-manifolds with `vol(M_n) ≤ V`, framed at points of their `ε₃`-thick parts. Then a subsequence
converges geometrically to a complete orientable hyperbolic manifold `N` of finite volume, and a
further subsequence has a fixed set `J` of cusps of `N` such that, for all large `n` in it, `M_n` is
homeomorphic to the Dehn filling `N̄(c_n)` along the cusps in `J` (manifold fillings) by a
homeomorphism that is the embedding `φ_n` of §4.3 on a truncation `N̄_t`, the cusps of `M_n`
corresponding to the cusps of `N` outside `J`, and `‖c_{n,i}‖ → ∞` for every `i ∈ J`: the `c_n`
tend to infinity in the sense of the Conventions. Consequently, for every `V` there is a finite set
of cusped or closed manifolds `N_1, …, N_r` of volume at most `V` such that every complete
orientable hyperbolic `3`-manifold of volume at most `V` is a Dehn filling of some `N_j`, and the
thick parts `M_{[ε, ∞)}` of such manifolds fall into finitely many homeomorphism types.

Route: the framed groups lie in the compact set of §3.4 (injectivity radius at least `ε₃/2` at the
base point), so a Chabauty limit `Γ` is torsion-free Kleinian, and `N = Q_Γ` has volume at most `V`
by §3.5. For `ε` smaller than `ε₃` and than the shortest closed geodesic of `N`, the thick part
`N_{[ε, ∞)}` is compact and its complement consists of cusps; by §3.3 it embeds into `M_n` nearly
isometrically, and its image is the thick part of `M_n` up to collars, whose complementary thin
components are Margulis tubes or cusps by §6.1. Pass to
a subsequence along which the set `J` of tori of `∂N_{[ε, ∞)}` bounding tubes in `M_n` is constant;
a tube is a solid torus filling its torus, and the other tori bound cusps of `M_n`. By Mostow–Prasad
rigidity (GeometricTopology §7.3) the hyperbolic structure of `M_n` is that of §4.2. For `i ∈ J` the
tube `V_i` of `M_n` contains `φ_n(T_i × [t, t′])` for every `t′ ≥ t` once `n` is large (§3.3 applied
with larger radii), so its radius tends to infinity; a meridian of a tube of radius `r` has length at
least `2π sinh r` on the boundary, while on `φ_n(T_i × {t})` it has length comparable to `e^{−t}`
times the flat length of `c_{n,i}` on `T_i`, so `‖c_{n,i}‖ → ∞`.

**Checks.**
- *Thick base points are needed.* Base frames deep in the cusp of a fixed cusped manifold converge
  to the indiscrete group of translations (§1.3's Check): the theorem frames in the thick part.
- *Whitehead link fillings.* Thurston's sequence of twist knot complements, fillings of one
  component of the Whitehead link, converges to the Whitehead link complement (Thurston, the example
  closing §5.12).

*Needs:* §§1.3, 3.3–3.5, 4.2–4.3, 6.1; GeometricTopology §§5.2, 7.3.

### 6.3 Volumes under filling and the set of volumes

Prove, with KleinianGroups' set `hyperbolicVolumes` of covolumes of torsion-free cofinite Kleinian
groups (KleinianGroups §5.1):

1. **Volumes along a convergent sequence.** In §6.2, `vol(M_n) → vol(N)`, and `vol(M_n) < vol(N)`
   for all large `n` with `M_n` not isometric to `N`: by Mostow–Prasad rigidity `M_n` is the filling
   `Q_{Γ_{c_n}}` of §4.2 with `c_n` tending to infinity and at least one cusp filled, and §4.4
   applies (Thurston, Theorem 6.5.6, for the strict inequality).
2. **Continuity.** The volume is continuous for geometric convergence of complete orientable
   hyperbolic `3`-manifolds of bounded volume framed in their thick parts, to a limit of finite
   volume (Thurston, after inequality 5.11.2a), by item 1.
3. **Closedness.** `hyperbolicVolumes` is a closed subset of `ℝ` (Thurston, §6.6).
4. **Well-ordering** (Thurston, Corollary 6.6.1). Every nonincreasing sequence in `hyperbolicVolumes`
   is eventually constant: by §6.2 a subsequence converges to some `N`, and by item 1 its volumes are
   eventually below `vol(N)` and converge to it, so they cannot be nonincreasing unless eventually
   equal to `vol(N)`.
5. **Finite-to-one** (Thurston, Corollary 6.6.2). For each `v`, finitely many conjugacy classes of
   torsion-free cofinite Kleinian groups have covolume `v`: infinitely many would give, by §6.2, a
   sequence of pairwise distinct fillings of one `N` of constant volume `v`, against item 1.
6. **Derived sets.** For every `k ≥ 0`, the `k`-th derived set of `hyperbolicVolumes` is the set of
   volumes of manifolds with at least `k` cusps. Route, by induction on `k`: for `⊇`, fill one cusp
   of a manifold with at least `k` cusps and leave the others open (GeometricTopologyPartII
   §§4.3–4.5 and §4.4 here): the volumes are distinct values below `vol(N)` converging to it, of
   manifolds with at least `k − 1` cusps. For `⊆`, a limit `v` of distinct volumes `vol(M_n)` of
   manifolds with at least `k − 1` cusps is, by §6.2 and item 1, `vol(N)` for a geometric limit `N`
   whose open cusps are the cusps of `M_n`; since `vol(M_n) < vol(N)` for all but one `n`, the set
   `J` is nonempty, so `N` has at least `k` cusps.
7. **Order type.** `hyperbolicVolumes` is order isomorphic to the ordinals below `ω^ω`, and the
   volume of a manifold with `k ≥ 1` cusps is indexed by a nonzero ordinal of the form `ω^k·α`
   with `α ≥ 1`, that is, one whose Cantor normal form has least exponent at least `k`.
   For `k = 0` this imposes no restriction on the index, and `0` is allowed. The indices are
   zero-based, with the product in the modern convention of Mathlib's `Ordinal` (Thurston, §6.6, writes it `α·ω^k` with the product
   reversed). Route: items 3–4 and 6, the bound `vol ≥ c·k` of §6.1 (so the `k`-th derived set lies in
   `[c k, ∞)` and every bounded initial segment has finite Cantor–Bendixson rank), and the existence
   for every `k` of manifolds with at least `k` cusps.

**Checks.**
- *The least volume.* Its ordinal index is `0`. A manifold realizing it has no cusp, since
  filling a cusp would give a smaller volume; thus item 7 must allow index `0` when `k = 0`.
- *Manifolds with many cusps.* The `m`-fold cyclic cover of the Whitehead link complement dual to
  a Seifert surface of one component has `m + 1` cusps: the other component has linking number `0`
  with it, so its boundary torus lifts to `m` tori. So the `k`-th derived set is nonempty for every
  `k`.
- *First derived set.* The figure-eight knot complement, of volume `2.0298…`, has one cusp, so its
  volume is a limit of volumes of its fillings (§§4.2, 4.4); the Whitehead link complement, of
  volume `3.6638…` with two cusps, lies in the second derived set.
- *"At least `k` cusps" is the right count.* The Whitehead link complement has two distinct
  `2`-fold covers, with two and three cusps, of the same volume `2 · 3.6638…`; by item 6 this volume
  lies in the third derived set, although one manifold realizing it has two cusps (Thurston, §6.6).

*Needs:* §§4.2, 4.4, 6.1–6.2; KleinianGroups §§5.1–5.2; GeometricTopology §7.3;
GeometricTopologyPartII §§4.3–4.5; Mathlib
`derivedSet`, `Ordinal.omega0`, `OrderIso`.

**Dependencies.** Layers 1, 3 and 4; BallQuotientsAndComplexHyperbolicLattices §4.4;
GeometricallyFiniteKleinianGroups §§1.3, 2.3; GeometricTopology §§5.2, 7.3, 7.3.1; KleinianGroups
§§5.1–5.2.

## Downstream consumers

- **PositivityOfUniversalPairings** uses the real length spectrum `σ` (§5.2) and the double,
  orthogeodesic and cusp-crossing arc geometry of §5.3 for its §9.1 comparison of cusp count,
  cusp data and real spectrum, refining Calegari–Freedman–Walker's Lemma 5.4.
- **TamenessAndTheCoveringTheorem** uses the thin part of a complete hyperbolic `3`-manifold and
  its convention (§6.1).
- **SurfaceSubgroupsOfHyperbolicThreeManifolds** uses orbifold Dehn fillings and their geometric
  convergence (§§4.2, 4.3).
- **HyperbolizationOfHakenManifolds** states as inputs, from Layers 1 and 2, what its compactness
  arguments on `AH(G)` use.
- **VirtualPropertiesOfThreeManifoldGroups** states as an input, from Layer 4, the orbifold Dehn
  fillings of §4.2 for long orbifold fillings of cusped manifolds.
- **GeometricTopology** states in its §7.3 that manifold fillings converge to the cusped manifold in
  the geometric topology, with their volumes: the volumes are GeometricTopologyPartII §4.5's, and
  the geometric convergence is §4.3 here.
- **KleinianGroups** defines `hyperbolicVolumes` (§5.1); §6.3 proves its structure.

## Scope and ownership

This roadmap owns: limits of discrete subgroups of `PSL(2, ℂ)` in the Chabauty topology, with the
abelian neighbourhood of `1` that controls them; `D(G)`, `AH(G)`, the Jørgensen–Chuckrow theorem and
the comparison of algebraic and geometric limits; the quotient metric on `ℍ³/Γ`, geometric
convergence of framed hyperbolic manifolds and orbifolds, its relation to pointed Gromov–Hausdorff
convergence and to bi-Lipschitz convergence of balls, compactness under an injectivity radius bound
and the hyperbolic volume tail estimate; the realization of hyperbolic cone-manifolds with cone angles `2π/n`
as Kleinian quotients, orbifold Dehn fillings, the geometric convergence of manifold and orbifold
fillings and the volumes of orbifold fillings; the finiteness of the length spectrum of Kleinian
groups of finite covolume, the real length spectrum `σ`, hyperbolic manifolds with totally geodesic
boundary with their doubles and orthogeodesics, and the convergence of length spectra; the Margulis
lemma for Kleinian groups in the form of §6.1, the thin part of complete hyperbolic `3`-manifolds
with its Margulis tubes, and the Jørgensen–Thurston theory of volumes.

It does not own: the Fell topology on closed sets, its compactness and the Kuratowski criterion
(RandomClosedSetsAndBooleanModels §1.1); the Chabauty topology on closed subgroups, its compactness
and the continuity of conjugation (LatticesInLieGroups §2.2); lower semicontinuity of Haar
covolume on uniformly discrete families (LatticesInLieGroups §2.3), transported to hyperbolic
volume by HomogeneousDynamicsOnHyperbolicManifolds §1.5; the orbit quotient map's contraction and
image-of-balls identity (Tau Ceti `MulAction.orbitRel.Quotient.dist_mk_mk_le` and
`MulAction.orbitRel.Quotient.ball_mk`); the topology of pointwise convergence
on `Hom(G, PSL(2, ℂ))` and its closed embedding into `PSL(2, ℂ)^S` (GeometricallyFiniteKleinianGroups
§9.3); the action of `PSL(2, ℂ)` on `ℍ³`, covolume and the set `hyperbolicVolumes`
(KleinianGroups); the classification of elements, complex length, Jørgensen's inequality, elementary
groups, limit sets, geometric finiteness and stability of convex cocompact representations
(GeometricallyFiniteKleinianGroups); `(G, X)`-structures, the Ehresmann–Thurston principle, character
varieties, the deformation space, the Neumann–Zagier lemma, the hyperbolic Dehn surgery theorem, the
Schläfli formula and the volumes of manifold fillings (GeometricTopologyPartII, Layers 1–4); hyperbolic
manifolds, Mostow–Prasad rigidity, the Margulis lemma for `ℍⁿ`, the cusp ends of finite-volume
manifolds and cusp geometry (GeometricTopology §§7.1–7.3.1); pointed Gromov–Hausdorff
convergence (LengthSpacesAndPointedLimitsDictionary); Zassenhaus neighbourhoods and Selberg's lemma
(BallQuotientsAndComplexHyperbolicLattices §§4.4 and 6.3); counting and equidistribution of closed geodesics
(HomogeneousDynamicsOnHyperbolicManifolds Layer 7, whose asymptotic counts refine the finiteness of
§5.1). Not in this roadmap: tameness, ending laminations and the density theorem, compactness of
deformation spaces of acylindrical manifolds, and Gromov compactness of Riemannian manifolds in
general.

## Exact supplier contracts

### From Mathlib

- `TopologicalSpace.Closeds`, `ClosedSubgroup` (`Mathlib/Topology/Algebra/Group/ClosedSubgroup.lean`),
  `OnePoint`, `Metric.hausdorffDist`.
- `Subgroup.isClosed_of_discreteTopology`, `Matrix.ProjectiveSpecialLinearGroup` (`PSL(n, R)`), quotient
  group topologies, `Group.FG`, `MonoidHom`, `ConjClasses`, `MulAction.orbitRel.Quotient`,
  `IsClosed.smul_right_of_isCompact`.
- `MeasureTheory.covolume`, `Real.arcosh`, `Pi.Lex`, `OrderDual`, `derivedSet`, `Ordinal.omega0`,
  `OrderIso`, `IsCoveringMap`.

### From Tau Ceti

- `TauCeti.UpperHalfSpace` (the carrier `ℍ³`) with its metric and volume, and
  `TauCeti.UpperHalfSpace.basePoint`.
- Tau Ceti's Möbius action of `PSL(2, ℂ)` on `TauCeti.UpperHalfSpace ℂ`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/UpperHalfSpace/Mobius/Basic.lean`), by isometries
  (`Mobius/Distance.lean`), continuous and proper (`Mobius/ProperAction.lean`).
- `Subgroup.IsTorsionFreeKleinian` and `Subgroup.IsCofiniteKleinian`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/`), with the covolume
  `MeasureTheory.covolume Γ (TauCeti.UpperHalfSpace ℂ)`.
- `MulAction.orbitRel.Quotient.instPseudoMetricSpace` and
  `MulAction.orbitRel.Quotient.dist_mk_mk_eq_zero_iff`, with
  `MulAction.orbitRel.Quotient.dist_mk_mk_le` and `MulAction.orbitRel.Quotient.ball_mk`
  (`TauCeti/Topology/MetricSpace/Orbit/Quotient.lean`), the orbit-space pseudometric,
  quotient contraction and image-of-balls identity of §3.1.
- `TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.HyperbolicMetric`, `TauCeti.riemannianVolume`.
- `OnePoint.instMulActionPSL` (`TauCeti/Topology/Compactification/OnePoint/ProjectiveLine.lean`),
  the action of `PSL(2, ℂ)` on `Ĉ`, and `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`
  (`TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/FinTwo.lean`).

### From TauCetiRoadmap.KleinianGroups

- §§0.1–0.4: the action of `PSL(2, ℂ)` on `ℍ³` by isometries, its metric and its volume.
- §§1.1–1.3: proper discontinuity of discrete groups, torsion-free and cofinite Kleinian groups,
  covolume and the index law.
- §3.3: the torsion-free congruence group `Γ(2 + i)` (for §1.3's Check).
- §§5.1–5.2: the set `hyperbolicVolumes`, copied into `Suggested.lean` and marked with its owner,
  and the quotient of a torsion-free cofinite Kleinian group as a finite-volume hyperbolic manifold.

### From TauCetiRoadmap.RandomClosedSetsAndBooleanModels

- §1.1: `fellTopology`, copied into `Suggested.lean` and marked with its owner;
  `compactSpace_t2Space_secondCountable_fell` and `tendsto_fell_iff`, with the sequential form of
  Painlevé–Kuratowski convergence (for §1.1).

### From the LatticesInLieGroups roadmap

§2.2: the Chabauty topology `chabauty` on Mathlib's `ClosedSubgroup`, copied into `Suggested.lean`
over `fellTopology` and marked with its owner; `compactSpace_closedSubgroup`,
`t2Space_closedSubgroup` and the continuity of conjugation (for §1.2).
§2.3: lower semicontinuity of Haar covolume on uniformly discrete families (for §3.5).

### From TauCetiRoadmap.GeometricTopology

- §1.1 (collars), §1.3 (gluing along the boundary, for doubles), §5.2 (Dehn filling), §7.1
  (hyperbolic manifolds as `ℍⁿ/Γ`), §§7.2–7.3 (Mostow–Prasad rigidity, cusp ends of finite-volume
  manifolds, the figure-eight knot complement and the Gieseking manifold), §7.3.1 (cusp lattices and
  horotori).
- §7.2: the hyperbolic Morse lemma in its boundary-extension input (for §5.4).

### From the GeometricTopologyPartII roadmap

§1.1 (`(G, X)`-structures, developing
maps, holonomy, completeness), §1.3 (the Ehresmann–Thurston principle), §1.5 (completeness at
parabolic boundary holonomy), §4.1 (the deformation
space and holonomy parameters), §4.2 (generalized Dehn surgery coefficients and the completion
lemma), §4.3 (the Neumann–Zagier lemma and the coefficient map near `∞`), §4.4 (hyperbolic Dehn
surgery), §4.5 (volumes of fillings, the cone-manifold structures with coefficients `t(p, q)`,
`t ≥ 1`, and the Schläfli formula).

### From the GeometricallyFiniteKleinianGroups roadmap

§1.1 (the action on `Ĉ`), §1.3 (classification of elements by trace), §1.4 (translation and complex
length, loxodromic elements and closed geodesics), §1.5 (Jørgensen's inequality), §2.3 (elementary
groups), §9.3 (the topology of pointwise convergence on `Hom(G, PSL(2, ℂ))` and its closed
embedding into `PSL(2, ℂ)^S`). `Suggested.lean` copies verbatim, in a section marked
with its owner, the declarations it needs from that roadmap's `Suggested.lean`: `traceSq`,
`translationLength`, `limitSet` and `IsElementary`. Parabolic elements are Tau Ceti's
`Matrix.ProjectiveSpecialLinearGroup.IsParabolic` and the action on `Ĉ` is Tau Ceti's, as there.

### From the LengthSpacesAndPointedLimitsDictionary roadmap

§1.1 (`IsPointedApprox`, `PointedGHConverges`, copied verbatim into `Suggested.lean` with their
docstrings), §1.3 (uniqueness of proper pointed limits).

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §4.4: Zassenhaus neighbourhoods in closed subgroups of `GL_N(ℂ)`, and the covering argument that
  turns them into bounds on displacement (for §§1.3 and 6.1).
- §6.3: `selberg_lemma`.

### From the HomogeneousDynamicsOnHyperbolicManifolds roadmap

§1.5 (lattices of `PSL(2, ℂ)` are finitely generated; normalized Haar covolume agrees with
hyperbolic volume, including the lattice equivalence identifying infinite covolumes, for §3.5).

### From TauCetiRoadmap.RiemannianGeometry

R4 (local isometries from complete manifolds are coverings; exponential maps).

## References

- Calegari, Freedman, Walker, *Positivity of the universal pairing in 3 dimensions*, J. Amer. Math.
  Soc. 23 (2010), arXiv:0802.3208: Definition 5.3, Lemma 5.4, Theorem 5.5, Lemma 5.7.
- Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes (1980), electronic
  version 1.1 (2002): Proposition 5.4.1, Theorem 5.8.2, Lemma 5.10.1, Corollary 5.10.2, Proposition
  5.11.1, Theorem 5.11.2, inequality 5.11.2a, Theorem 5.12.1, Theorem 6.5.6, §6.6 with Corollaries
  6.6.1–6.6.2, Definitions 9.1.1–9.1.3, Example 9.1.4, Propositions 9.1.5–9.1.6, Corollaries
  9.1.7–9.1.8, Proposition 13.3.2.
- Canary, Epstein, Green, *Notes on notes of Thurston*, in *Analytical and Geometric Aspects of
  Hyperbolic Space*, LMS Lecture Notes 111 (1987).
- Benedetti, Petronio, *Lectures on Hyperbolic Geometry*, Springer (1992), Chapter E.
- Jørgensen, *On discrete groups of Möbius transformations*, Amer. J. Math. 98 (1976).
- Chuckrow, *On Schottky groups with applications to Kleinian groups*, Ann. of Math. 88 (1968).
- Jørgensen, Klein, *Algebraic convergence of finitely generated Kleinian groups*, Quart. J. Math.
  Oxford 33 (1982).
- Jørgensen, Marden, *Algebraic and geometric convergence of Kleinian groups*, Math. Scand. 66
  (1990).
- Gromov, *Hyperbolic manifolds (according to Thurston and Jørgensen)*, Séminaire Bourbaki 546
  (1979/80).
- Kapovich, *Hyperbolic Manifolds and Discrete Groups*, Birkhäuser (2001), Chapter 8.
- Cooper, Hodgson, Kerckhoff, *Three-dimensional Orbifolds and Cone-Manifolds*, MSJ Memoirs 5
  (2000), Theorem 3.20.
- Hodgson, Kerckhoff, *Rigidity of hyperbolic cone-manifolds and hyperbolic Dehn surgery*, J.
  Differential Geom. 48 (1998).
- Marden, *Hyperbolic Manifolds*, Cambridge (2016), Chapter 4.
