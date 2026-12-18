# Roadmap: tameness and the covering theorem

**Summary.** Develop the topology and geometry of the ends of hyperbolic 3-manifolds with finitely
generated fundamental group, and prove the tameness theorem of Agol and of Calegari–Gabai with its
main consequences. A complete hyperbolic 3-manifold is `N = ℍ³/Γ` for a torsion-free Kleinian group
`Γ ≤ PSL(2, ℂ)`. The build runs from ends, compact cores and end reductions, through surfaces of
curvature at most `−1`, Bonahon's description of the ends, Calegari–Gabai shrinkwrapping and
Canary's theorem, to the following endpoints.

- **Tameness** (Agol; Calegari–Gabai, Theorems 0.2–0.4 and 7.1–7.3). If `π₁(N)` is finitely
  generated, every end of `N` is geometrically tame (geometrically finite or simply degenerate) and
  `N` is homeomorphic to the interior of a compact 3-manifold (§7.5).
- **The covering theorem** (Thurston; Canary). A geometrically infinite end of a cover `N̂ → N` with
  finitely generated `π₁(N̂)` either has a neighbourhood on which the covering map is finite-to-one,
  or `N` has finite volume and `N̂` is virtually the fibre of a fibred finite cover of `N` (§8.1).
- **The subgroup dichotomy** (Canary's survey, Corollary 8.1). If `N = ℍ³/Γ` has finite volume,
  every finitely generated subgroup of `Γ` is geometrically finite or a virtual fibre subgroup
  (§8.2); for a surface subgroup of a cocompact `Γ`, quasi-Fuchsian or a virtual fibre subgroup
  (§8.3). Finitely generated subgroups of geometrically finite groups of infinite covolume are
  geometrically finite (§8.4).
- **The Ahlfors measure conjecture** (Calegari–Gabai, Theorem 0.5). The limit set of a finitely
  generated Kleinian group is either the whole sphere `Ĉ` or of Lebesgue measure zero, and in the
  first case the group acts ergodically on `Ĉ` (§9.3).
- **Kleinian embedding.** Every finitely generated, torsion-free, freely indecomposable Kleinian
  group is isomorphic to a subgroup of a torsion-free Kleinian group of finite covolume (§10.3);
  every finitely generated torsion-free Kleinian group is a finite free product of such groups
  (§10.4).

The proofs follow Calegari–Gabai for tameness, which yields geometric tameness directly and reproves
Canary's theorem that topologically tame ends are geometrically tame; Agol's proof is cited as the
independent route. The subgroup dichotomy and the Kleinian embedding are the inputs of
VirtualPropertiesOfThreeManifoldGroups to subgroup separability of hyperbolic 3-manifold groups and
to Agol's Corollary 9.4.

In Tau Ceti it builds on GeometricallyFiniteKleinianGroups (limit sets, convex cores, geometric
finiteness, Marden's theorem), GeometricConvergenceOfHyperbolicManifolds (thin parts, algebraic and
geometric limits), MinimalSurfacesInThreeManifolds (least-area surfaces with barriers),
GeometrizationAndItsConsequences (Scott's compact core, hyperbolization with cusps),
CharacteristicSubmanifoldsOfThreeManifolds (the union lemma for acylindrical caps, Myers' excellent
tangles), and on GeometricTopology and KleinianGroups.

## How to read the build

Layers 1 and 2 are 3-manifold topology: ends, cores, end-manifolds and Brin–Thickstun end
reductions, ending with Calegari–Gabai's engulfing theorems. Layer 3 develops surfaces of curvature
at most `−1` mapped into hyperbolic 3-manifolds: Gauss–Bonnet bounds, the bounded diameter lemma,
pleated and simplicial hyperbolic surfaces. Layer 4 describes the ends of the neutered space of a
hyperbolic 3-manifold and Bonahon's characterization of geometrically infinite ends. Layer 5 is
shrinkwrapping, Layer 6 Canary's theorem in Calegari–Gabai's form, Layer 7 the tameness theorem.
Layers 8–10 are the consequences: covering theorems and subgroups, the analytic consequences, and
the Kleinian embedding.

## Conventions

- **Manifolds.** 3-manifolds are smooth, connected, orientable and second countable unless stated,
  possibly noncompact and with boundary. A compact 3-manifold carries the
  `ChartedSpace (EuclideanHalfSpace 3)` structure of Mathlib with `𝓡∂ 3`, and `int M` is
  `(𝓡∂ 3).interior M`. Irreducible, incompressible, Haken, atoroidal, anannular and acylindrical are
  as in CharacteristicSubmanifoldsOfThreeManifolds (Conventions): in particular a compact
  irreducible `M` is *atoroidal* when every incompressible torus is `∂`-parallel, and *homotopically
  atoroidal* when every subgroup of `π₁(M)` isomorphic to `ℤ²` is conjugate into `π₁` of a boundary
  component.
- **Hyperbolic manifolds.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ` with its Möbius action of
  `PSL(2, ℂ)`. For a torsion-free Kleinian group `Γ` (`Subgroup.IsTorsionFreeKleinian`), `N_Γ` is
  the quotient `MulAction.orbitRel.Quotient Γ ℍ³` with the quotient topology, smooth structure and
  hyperbolic metric (KleinianGroups §5.2, GeometricTopology §7.1). Every complete orientable
  hyperbolic 3-manifold is isometric to some `N_Γ`. *Finite volume* means
  `Subgroup.IsCofiniteKleinian`, equivalently `TauCeti.IsFiniteVolumeHyperbolic` of `N_Γ`.
- **Sphere at infinity, limit set.** `Ĉ = OnePoint ℂ` with Tau Ceti's action
  `OnePoint.instMulActionPSL`. The limit set `Λ(Γ)`, the domain of discontinuity, conical and
  bounded parabolic limit points and geometric finiteness are those of
  GeometricallyFiniteKleinianGroups (Conventions, §§2.1, 4.1–4.3): `Γ` is *geometrically finite*
  when it is discrete and every limit point is conical or bounded parabolic. *Lebesgue measure on
  `Ĉ`* is `volume` on `ℂ`, pulled back along `OnePoint.some`; a set `A ⊆ Ĉ` is null when
  `OnePoint.some ⁻¹' A` is null in `ℂ`.
- **Thin part and neutered space.** Fix a Margulis constant `ε ≤ ε₃` (GeometricTopology §7.3).
  `N_{(0, ε]}` and `N_{[ε, ∞)}` are as in GeometricConvergenceOfHyperbolicManifolds §6.1. The
  *neutered space* `N₀` is `N` minus the interiors of the cusp components of `N_{(0, ε]}`
  (Calegari–Gabai, §7): the thick part together with the Margulis tubes. Its boundary, the
  *parabolic locus* `P`, is a finite union of tori and open annuli when `π₁(N)` is finitely
  generated (§4.1). When `Γ` has no parabolic elements, `N₀ = N` and `P = ∅`.
- **Ends.** An *end* of a noncompact, locally compact, connected Hausdorff space `X` is a function
  `e` assigning to each compact `K ⊆ X` a connected component `e(K)` of `X ∖ K` with noncompact
  closure, compatibly: `e(K') ⊆ e(K)` for `K ⊆ K'` (Freudenthal). A *neighbourhood* of `e` is a set
  containing some `e(K)`. A sequence of subsets *exits* `e` when it is eventually inside each
  neighbourhood of `e`. An end is *topologically tame* when it has a closed neighbourhood
  homeomorphic to `S × [0, ∞)` for a compact surface `S` (for an end of `N₀`, a relative product:
  `S` compact with boundary, `∂S × [0, ∞)` in `P`); `X` is *topologically tame* when it is
  homeomorphic to the interior of a compact manifold.
- **Compact core.** A *compact core* of a manifold `M` is a compact connected codimension-zero
  submanifold `C ⊆ M` whose inclusion is a homotopy equivalence. For an end `E` of `M`, the
  component of `M ∖ int C` containing a neighbourhood of `E` is `Z_E`, and `∂_E C = ∂Z_E ∩ ∂C`, the
  boundary component *facing* `E` (§1.3).
- **CAT(−1) surfaces.** A map `f : S → N` of a closed surface is a *CAT(−1) surface* when the path
  pseudometric that `f` induces on `S` is a CAT(−1) metric (CATZeroSpacesPartII §3.1). By
  Calegari–Gabai, Remark 1.11, the property used is the Gauss–Bonnet area bound of §3.1.
- **Ends of hyperbolic manifolds.** An end `E` of `N₀` is *geometrically finite* when it has a
  neighbourhood disjoint from the convex core `core(Γ)` (GeometricallyFiniteKleinianGroups §3.2),
  *geometrically infinite* otherwise, and *simply degenerate* when it is topologically tame,
  parametrized by `S × [0, ∞)`, and there are CAT(−1) surfaces `f_i : S^P → U^P` exiting `E`, each
  properly homotopic in the parabolic extension `U^P` to a homeomorphism onto `S^P × {0}`
  (Calegari–Gabai, Definition 0.1 and §7); `S^P` is `int S` with cusps added. An end is
  *geometrically tame* when it is geometrically finite or simply degenerate.
- **Virtual fibre subgroup.** Let `Γ` be a group and `H ≤ Γ`. `H` is a *virtual fibre subgroup* of
  `Γ` when there are a finite-index subgroup `Γ₀ ≤ Γ` and a finitely generated normal subgroup
  `K ⊴ Γ₀` with `Γ₀/K ≅ ℤ`, `K ≤ H`, and `K` of finite index in `H`. For `Γ` the group of a
  finite-volume hyperbolic `N`, Stallings' theorem (GeometricTopology §8.3.1) makes `ℍ³/Γ₀` fibre
  over the circle with fibre group `K`: this is the definition of Canary's survey, §8, in group
  form, and the form of ResidualFinitenessAndSubgroupSeparability §5.2.
- **Free indecomposability.** A group `G` is *freely indecomposable* when every isomorphism
  `G ≃* A ∗ B` (Mathlib `Monoid.Coprod`) has `A` or `B` trivial. The trivial group and `ℤ` are
  freely indecomposable.

## Layer 1: ends and compact cores

### 1.1 Ends and topological tameness

Define the space of ends of a noncompact, locally compact, connected, Hausdorff, second countable
space `X`, with the topology of the Freudenthal compactification, neighbourhoods of ends and exiting
sequences (Conventions). Prove:

- `ends_eq_lim`: for an exhaustion `K₁ ⊆ K₂ ⊆ ⋯` by compact sets with `K_i ⊆ int K_{i+1}`, the ends
  are the inverse limit of the sets of components of `X ∖ K_i` with noncompact closure; for a
  manifold this set is nonempty exactly when `X` is noncompact;
- `ends_interior_equiv`: for a compact manifold `M` with boundary, the ends of `int M` correspond
  bijectively to the components of `∂M`, the end of a component `F` having the neighbourhood basis
  given by a collar `F × (0, 1)` of `F` cut at `F × (0, t)`;
- every end of a topologically tame `X` is topologically tame; conversely, if `X` is a 3-manifold
  with finitely many ends and a compact `K` such that each component of `X ∖ int K` is a
  neighbourhood of one end homeomorphic to `S × [0, ∞)`, then `X` is topologically tame.

**Checks.**
- `ℝ³` has one end and `S² × ℝ` two; `ℍ³/Γ` for `Γ` cyclic loxodromic is an open solid torus with
  one end.
- The Whitehead manifold is a contractible open 3-manifold with one end that is not topologically
  tame: its end has no product neighbourhood, since a tame contractible open 3-manifold is `ℝ³`.

*Needs:* Mathlib `OnePoint`, `ConnectedComponents`, `IsCompact`, `ModelWithCorners.interior`;
GeometricTopology §1.3.

### 1.2 Tucker's criterion

Prove Tucker's theorem (Canary's survey, Theorem 3.1, citing Tucker 1974): an irreducible 3-manifold
`M` without boundary is topologically tame if and only if `π₁(M ∖ C)` is finitely generated for
every compact submanifold `C ⊆ M` (on each component). Route: Tucker's; one direction is §1.1 (the
complement of a compact set in the interior of a compact manifold has finitely many components with
finitely generated `π₁`, after enlarging `C` to a collar complement); for the other, exhaust `M` by
compact submanifolds and use the loop theorem and Dehn's lemma (GeometricTopology §8.1) to make the
frontiers incompressible in the complement, so that finite generation stabilizes the topological
type of the frontier.

**Checks.**
- The Whitehead manifold `W = ⋃ H_n` (nested solid tori) has `π₁(W ∖ H₀)` infinitely generated
  (Canary's survey, §3, the amalgam `π₁(B) ∗_{π₁(∂H)} π₁(B) ∗ ⋯`), in accordance with the theorem.
- For `M = int(Σ_g × [0, 1])` and `C = Σ_g × [1/3, 2/3]`, both components of `M ∖ C` have
  `π₁ ≅ π₁(Σ_g)`, finitely generated, as the theorem requires of a tame manifold.

*Needs:* §1.1; GeometricTopology §§8.1, 8.2.

### 1.3 Irreducible compact cores, incompressibility and facing components

Scott's compact core theorem is GeometrizationAndItsConsequences §8.2. Prove:

- *irreducible cores*: if `M` is irreducible with finitely generated `π₁`, it has a compact core `C`
  that is irreducible: add to a compact core the balls in `M` bounded by its 2-sphere boundary
  components, which do not change `π₁`;
- *incompressible boundary* (`isIncompressible_boundary_of_freelyIndecomposable`): a compact
  irreducible 3-manifold `C` with `π₁(C)` freely indecomposable, not trivial and not `ℤ`, has no
  2-sphere boundary components and incompressible boundary. Route: a sphere component makes `C` a
  ball; a compressing disc `D` that does not separate gives `π₁(C) ≅ π₁(C ∖∖ D) ∗ ℤ`; one that
  separates gives `π₁(C) ≅ π₁(C₁) ∗ π₁(C₂)` (van Kampen, Mathlib `Monoid.Coprod`), so one side `C₁`
  is simply connected, irreducible, with nonempty boundary, hence a ball (its boundary components
  are spheres, since `H₁(C₁) = 0` and half of `H₁(∂C₁)` survives in `H₁(C₁)` by duality, and a
  boundary sphere pushed into `C₁` bounds a ball by irreducibility), and `D` was `∂`-parallel;
- *facing components* (Calegari–Gabai, first paragraph of the proof of Lemma 6.1): for a compact
  core `C` of an irreducible `M` and an end `E`, the boundary `∂Z_E` is connected, so `∂_E C` is a
  single component of `∂C`: a second component would give a closed curve meeting one component of
  `∂Z_E` once, which is not homologous to a cycle in `C`.

**Checks.**
- `ℤ` is freely indecomposable and `S¹ × D²` has compressible boundary: the exclusion of `ℤ` is
  needed.
- A genus-two handlebody has free `π₁`, freely decomposable, and compressible boundary.
- For `M = Σ_g × ℝ` the core `Σ_g × [0, 1]` faces the two ends with the two boundary components.

*Needs:* GeometrizationAndItsConsequences §8.2; GeometricTopology §§8.1, 8.2;
FreeGroupsAndLimitGroups §4.11.

### 1.4 McCullough's relative core

Prove McCullough's relative core theorem (McCullough 1986, as used in Calegari–Gabai §7): let `M` be
an irreducible 3-manifold with finitely generated `π₁` and `P ⊆ ∂M` a union of finitely many compact
or open components of `∂M`, each a torus or an annulus `S¹ × ℝ` or `S¹ × [0, 1]`. Then `M` has a
compact core `C` with `C ∩ P` a compact core of each component of `P` (the torus itself, or
`S¹ × [s, t]` in an annulus). Such a `C` is a *relative core* of `(M, P)`. Prove also, for a
relative core of `(N₀, P)` (Calegari–Gabai, Definition 7.9 and the paragraph after it): `C` can be
taken of the form `H₀ ∪ 1-handles` with `H₀ ∩ P = C ∩ P`, `H₀` compact with incompressible frontier,
and no `P`-essential annulus in the frontier of `H₀` disjoint from `int H₀`; it can be taken
irreducible (§1.3).

**Checks.**
- For a parabolic cyclic `Γ`, `N₀` is an open solid torus minus a cusp, with `P` one open annulus; a
  relative core is a solid torus meeting `P` in an annulus `S¹ × [s, t]` that carries `π₁`.
- For a rank-two cusp group `Γ ≅ ℤ²`, `N₀ ≅ T² × [0, ∞)` with `P` the torus `T² × {0}`, and
  `C = T² × [0, 1]`.

*Needs:* §1.3; GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1.

### 1.5 End-manifolds

Following Calegari–Gabai §5, call a finitely generated group a *free/surface group* if it is a free
product of closed orientable surface groups and a free group, and call a one-ended irreducible
orientable 3-manifold `M` with compact (possibly empty) boundary an *end-manifold* if it has a
compact core of the form `∂M × [0, 1] ∪ 1-handles` when `∂M ≠ ∅`, or a handlebody when `∂M = ∅`
(Definition 5.3). Prove:

- Lemma 5.1 and Remark 5.2: every end `E` of an open irreducible 3-manifold `M'` with finitely
  generated `π₁` has a neighbourhood isometric to an end of an end-manifold-type submanifold `M`,
  obtained by splitting `M'` along the incompressible-boundary part of a thickened Scott core; `M`
  embeds isometrically in the cover of `M'` corresponding to `π₁(M)` by a homotopy equivalence;
- Lemma 5.4: a subgroup of a free/surface group has `π₁`-rank equal to `H₁`-rank, with `ℤ` and `ℤ/2`
  coefficients; Lemma 5.5: an `H₁`-injective subgroup of a free/surface group is finitely generated;
- Lemma 5.6: a one-ended orientable irreducible `M` with compact boundary is an end-manifold if and
  only if `π₁(M)` is a free/surface group, `H₂(M, ∂M) = 0` and `∂M` is `π₁`-injective; every closed
  embedded `π₁`-injective surface in an end-manifold is `∂`-parallel. The route uses Stallings'
  fibration-type theorem cited by Calegari–Gabai as [St] (GeometricTopology §8.3.1) and the relative
  core of §1.4;
- Corollary 5.7: a one-ended `π₁`-injective submanifold `W` of an end-manifold with finitely
  generated `π₁` and `∂W` a union of components of `∂M` is an end-manifold;
- Lemma 5.26: an end-manifold has an exhaustion by compact handlebodies (when `∂M = ∅`, by
  Freedman–Freedman, cited as [FF]) or by `N(∂M) ∪ 1-handles`.

**Checks.**
- `Σ_g × [0, ∞)` is an end-manifold with core `Σ_g × [0, 1]`; `π₁ = π₁(Σ_g)`, `H₂(M, ∂M) = 0`.
- An open handlebody is an end-manifold with `∂M = ∅` and free `π₁`.
- `Σ_g × ℝ` is two-ended, so it is not an end-manifold, although its `π₁` is a surface group.

*Needs:* §§1.1, 1.3, 1.4; GeometricTopology §§8.1, 8.3.1; FreeGroupsAndLimitGroups §4.11.

### Dependencies

Layer 1 uses GeometricTopology §§1.3, 8.1–8.2, 8.3.1, GeometrizationAndItsConsequences §8.2 and
FreeGroupsAndLimitGroups §4.11.

## Layer 2: end reductions and engulfing

### 2.1 End reductions

Define the end reduction `W_J` of a compact connected `J` in an open irreducible 3-manifold `M`
(Calegari–Gabai, Definition 5.8, after Brin–Thickstun): from an exhaustion `V₁ ⊆ V₂ ⊆ ⋯` by compact
connected submanifolds with `J ⊆ V₁`, pass from `V_i` to `W_i` by a maximal sequence of the moves
(1) compress along a disc disjoint from `J`, (2) attach a 2-handle in `M ∖ int U_k` along a curve
essential in `∂U_k`, (3) delete a component disjoint from `J`, arranging `W_i ⊆ int W_{i+1}`, and
set `W_J = ⋃ W_i` (a *standard exhaustion*). Prove:

- each passage `V_i ⇝ W_i` is finite (Remark 5.9) and `W_J` is independent of the choices up to
  isotopy (Brin–Thickstun);
- Lemma 5.11: the inclusion `W_J → M` is injective on `π₁` and on `H₁` with `ℤ` and `ℤ/2`
  coefficients;
- Corollary 5.12: an end reduction in an end-manifold has finitely generated `π₁` (Lemmas 5.11 and
  5.5);
- Definition 5.13: trivial and eventually trivial end reductions.

**Checks.**
- In `ℝ³` the end reduction of a ball is the interior of a ball (trivial).
- Nested balls `J ⊆ J'` in the Whitehead manifold have end reductions that cannot be nested
  (Calegari–Gabai, Remark 5.24).

*Needs:* §§1.1, 1.5; GeometricTopology §8.1.

### 2.2 End nonseparable unions of curves

For `J` a finite union of pairwise disjoint closed curves, none in a 3-cell, in an open irreducible
`M`, define *end nonseparable* (some compact connected *house* `H ⊇ J` has `∂H` incompressible in
`M ∖ J`) and `W_J = W_H` (Definition 5.14). Prove Lemmas 5.15–5.20 of Calegari–Gabai: `W_J` is well
defined up to isotopy; the decomposition into maximal end nonseparable components and their pairwise
disjoint end reductions (Lemmas 5.16–5.18, Corollary 5.19); and Lemma 5.20, that a sequence of
homotopically nontrivial pairwise disjoint closed curves exiting an end of an end-manifold has,
after passing to a subsequence and grouping finitely many curves as `γ₁`, every initial union
`Γ_i = γ₁ ∪ ⋯ ∪ γ_i` end nonseparable.

**Checks.**
- In `Σ_g × ℝ`, an essential curve in `Σ_g × {0}` and one in `Σ_g × {1}` together are end
  nonseparable, with house `Σ_g × [−1, 2]`.
- A single essential curve in `Σ_g × ℝ` is end nonseparable with house a product neighbourhood.

*Needs:* §2.1.

### 2.3 Engulfing theorems

Prove Calegari–Gabai's Theorem 5.25 (finite end reduction: for an end nonseparable finite union `Γ`
of homotopically essential disjoint closed curves in an end-manifold, `W_Γ` has finitely generated
`π₁` and a standard exhaustion stabilizes on `π₁`), Lemma 5.23, and Theorem 5.21 (*infinite end
engulfing*): for a locally finite sequence `γ₁, γ₂, …` of pairwise disjoint homotopically nontrivial
closed curves in an end-manifold `M`, after passing to a subsequence there are compact
`D ⊆ W₁ ⊆ W₂ ⊆ ⋯` with `∂W_i ∖ ∂M` connected, `Γ_i ⊆ W_i` homotopic into `D` in `W_i`, `∂W_i`
2-incompressible rel `Γ_i` (Calegari–Gabai, Definition 1.9: every essential compressing disc meets
`Γ_i` at least twice), `W = ⋃ W_i` injective on `π₁` and `H₁`, and `D` a core of `W` of the form
`∂W × [0, 1] ∪ 1-handles`.

**Checks.**
- For `M = Σ_g × [0, ∞)` and curves `γ_i ⊆ Σ_g × {i}` homotopic to a fixed essential curve, the
  `W_i` can be taken to be `Σ_g × [0, i + 1/2]`.

*Needs:* §§1.5, 2.1–2.2.

### Dependencies

Layer 2 uses Layer 1 and GeometricTopology §8.1. Definition 1.9 of Calegari–Gabai
(2-incompressibility rel a set of curves) is purely topological and is stated here.

## Layer 3: surfaces of curvature at most −1

### 3.1 CAT(−1) surfaces and area bounds

Prove (Calegari–Gabai, Lemmas 1.2–1.4, Definition 1.7, Remark 1.11):

- a smooth surface with mean curvature zero in a Riemannian 3-manifold of sectional curvature at
  most `κ` has intrinsic curvature at most `κ` (Gauss equation), so with its induced metric it is
  locally CAT(κ) (CATZeroSpacesPartII §6.5) and, for `κ ≤ 0` and closed, its universal cover is
  CAT(κ) (CATZeroSpacesPartII §6.3);
- *Gauss–Bonnet bound*: a closed CAT(−1) surface `S` (the path metric of a map, smooth or not) has
  `area(S) ≤ 2π |χ(S)|`; the same for a complete finite-area CAT(−1) surface with cusps;
- every closed CAT(−1) surface of genus `g ≥ 2` contains an essential simple closed curve of length
  at most `L(g)`, an explicit function of `g` (area bound plus an embedded-disc argument).

**Checks.**
- A closed hyperbolic surface of genus `g` has area exactly `4π(g − 1) = 2π|χ|`.
- A pleated surface is CAT(−1) in its induced path metric, with area `2π|χ|`.

*Needs:* CATZeroSpacesPartII §§3.1, 6.3, 6.5; MinimalSurfacesInThreeManifolds §8.5;
DifferentialGeometry §12.5.

### 3.2 The bounded diameter lemma

Prove Calegari–Gabai's Lemma 1.15: let `M` be a complete hyperbolic 3-manifold, `Δ` a disjoint
collection of `δ`-separated embedded geodesics (Definition 1.12), `ε` a Margulis constant. If
`S ⊆ M ∖ Δ` is a 2-incompressible `Δ`-minimal surface, there are `C(χ(S), ε, δ)` and `n(χ(S), ε, δ)`
such that every component of `S ∩ M_{[ε, ∞)}` has diameter at most `C`, and `S` meets at most `n`
components of `M_{(0, ε]}`. Prove also the classical form for incompressible CAT(−1) maps
`f : S → M` (Thurston, Bonahon): the image of each component of the `ε`-thick part of `S` has
diameter bounded in terms of `χ(S)` and `ε`.

**Checks.**
- For `M` closed every point is thick for small `ε`, and the lemma bounds `diam f(S)`.
- For a closed totally geodesic surface `S` in a closed `M` and `Δ = ∅`, the lemma bounds `diam S`
  in terms of `χ(S)` and the injectivity radius alone, although `M` has arbitrarily long closed
  geodesics.

*Needs:* §3.1; GeometricConvergenceOfHyperbolicManifolds §6.1; GeometricTopology §7.3.

### 3.3 Pleated and simplicial hyperbolic surfaces

Define *pleated surfaces* (Thurston's notes, chapter 8): a map `f : S → N` of a complete finite-area
hyperbolic surface, totally geodesic off a geodesic lamination, mapping leaves to geodesics and with
induced path metric the hyperbolic metric of `S`; and *simplicial hyperbolic surfaces* (Canary, as
in Calegari–Gabai §6): a triangulated surface mapped so that each face is a totally geodesic
triangle, with total angle at least `2π` at every vertex. Prove:

- both are CAT(−1) in their induced path metrics (§3.1);
- *existence*: every `π₁`-injective map of a closed surface into `N`, with no accidental parabolics,
  is homotopic to a pleated surface realizing any maximal finite-leaved lamination whose closed
  leaves are mapped to loxodromics; and to a simplicial hyperbolic surface with one vertex on any
  given closed curve that is an edge loop of a one-vertex triangulation and whose image is a closed
  geodesic, the angle at that vertex being at least `2π` because the geodesic passes straight
  through it.

**Checks.**
- A closed totally geodesic surface is pleated along the empty lamination.
- A loop with a parabolic image cannot be a leaf realized by a geodesic: the hypothesis on closed
  leaves is needed.

*Needs:* §3.1; TeichmullerGeometry §8.1; GeometricallyFiniteKleinianGroups §1.4.

### 3.4 Interpolation

Prove the interpolation theorem of Canary and Canary–Minsky (as used in Calegari–Gabai §6): two
simplicial hyperbolic surfaces in `N` homotopic to each other through `π₁`-injective maps are joined
by a continuous family of simplicial hyperbolic surfaces (allowing finitely many surfaces with a
degenerate triangle), each homotopic to the first. Deduce, with §3.2, that the family stays within a
bounded neighbourhood of the union of the two surfaces and the thin part it crosses.

**Checks.**
- In a product `Σ_g × ℝ` with a quasi-Fuchsian metric the family between two level pleated surfaces
  sweeps the region between them.

*Needs:* §§3.2–3.3.

### Dependencies

Layer 3 uses CATZeroSpacesPartII §§3.1, 6.3, 6.5, MinimalSurfacesInThreeManifolds §8.5,
DifferentialGeometry §12.5, TeichmullerGeometry §8.1, GeometricallyFiniteKleinianGroups §1.4,
GeometricConvergenceOfHyperbolicManifolds §6.1 and GeometricTopology §7.3.

## Layer 4: ends of hyperbolic 3-manifolds

### 4.1 The neutered space and Bonahon's ends

For `N = N_Γ` with `Γ` finitely generated, prove:

- the parabolic locus `P = ∂N₀` is a finite union of tori and open annuli `S¹ × ℝ`, one torus for
  each conjugacy class of maximal rank-two parabolic subgroups and one annulus for each class of
  maximal rank-one parabolic subgroups, each `S¹ × {t}` bounding a two-dimensional cusp
  (Calegari–Gabai, §7; GeometricallyFiniteKleinianGroups §3.3). The finiteness of the number of
  cusps is Sullivan's theorem, also proved by Feighn and McCullough; route: Feighn–McCullough's,
  from Scott's compact core (GeometrizationAndItsConsequences §8.2) and the Kneser–Haken bound on
  the number of disjoint pairwise non-parallel incompressible tori and annuli in a compact
  3-manifold (GeometricTopology §8.2);
- every subgroup of `Γ` isomorphic to `ℤ²` is parabolic, contained in a rank-two maximal parabolic
  subgroup (GeometricallyFiniteKleinianGroups §2.3);
- *Bonahon's correspondence* (Calegari–Gabai, §7, citing Bonahon): for a relative core `C` of
  `(N₀, P)` (§1.4), the ends of `N₀` correspond bijectively to the components of `∂C ∖ P`.

**Checks.**
- For `Γ` a Fuchsian group of the first kind uniformizing a punctured torus, `N₀` has two ends and
  `P` is one annulus.
- The figure-eight knot complement has `N₀` compact, one boundary torus, and no ends.

*Needs:* §§1.1, 1.4; GeometrizationAndItsConsequences §8.2; GeometricTopology §8.2;
GeometricallyFiniteKleinianGroups §§2.3, 3.3; GeometricConvergenceOfHyperbolicManifolds §6.1.

### 4.2 Geometrically finite, simply degenerate and geometrically tame ends

With the definitions of the Conventions, prove:

- a geometrically finite end of `N₀` is topologically tame, with a neighbourhood flaring
  exponentially, and has a neighbourhood disjoint from every closed geodesic (closed geodesics lie
  in `core(Γ)`, GeometricallyFiniteKleinianGroups §3.2);
- `Γ` is geometrically finite exactly when every end of `N₀` is geometrically finite (from the
  equivalences of GeometricallyFiniteKleinianGroups §4.3: the thick part of the convex core is
  compact);
- *Marden's theorem* in this vocabulary: a geometrically finite `N` is topologically tame
  (GeometricallyFiniteKleinianGroups §6.2);
- *short exiting geodesics* (`exists_exiting_geodesics_of_bounded_length`): a simply degenerate end
  `E` has a sequence of closed geodesics of bounded length exiting `E`. Route (Calegari–Gabai §6,
  the paragraph replacing the `T_i` by simplicial hyperbolic surfaces, stated there without cusps):
  each exiting CAT(−1) surface `f_i` carries an essential simple closed curve `κ_i` of length at
  most `L(g)` (§3.1); with cusps, choose `κ_i` not homotopic into `P` within the product
  neighbourhood, so its image is loxodromic. Its geodesic `κ_i*` has length at most `L(g)`; if the
  lengths are bounded below, `κ_i*` lies within bounded distance of `f_i` (a loxodromic of
  translation length `ℓ` moves a point at distance `r` from its axis by `d` with
  `sinh(d/2) ≥ sinh(ℓ/2) cosh r`, computed in the model of GeometricallyFiniteKleinianGroups §1.4),
  and if not, `κ_i*` lies in Margulis tubes of shrinking core length
  (GeometricConvergenceOfHyperbolicManifolds §6.1), which exit; in both cases the `κ_i*` exit `E`;
- consequently a simply degenerate end is geometrically infinite (closed geodesics lie in the convex
  core).

**Checks.**
- For a quasi-Fuchsian group both ends are geometrically finite.
- For the fibre group `Γ_S` of a closed fibred hyperbolic `M`, `N = ℍ³/Γ_S ≅ S × ℝ` has two simply
  degenerate ends and `core(Γ_S) = N`.

*Needs:* §§3.1–3.3, 4.1; GeometricallyFiniteKleinianGroups §§1.4, 3.1–3.2, 4.3, 6.2;
GeometricConvergenceOfHyperbolicManifolds §6.1.

### 4.3 Bonahon's criterion

Prove Bonahon's characterization (Bonahon 1986; the working definition of Calegari–Gabai, §0
and §7): for `ε` small enough, an end `E` of `N₀` is geometrically infinite if and only if there is
a sequence of closed geodesics lying in `N₀` and exiting `E`. The direction "exiting geodesics ⇒
geometrically infinite" is §4.2 (closed geodesics lie in the convex core). The converse is Bonahon's
theorem, proved by Bonahon's argument; its inputs here are the convex core and its thick part
(GeometricallyFiniteKleinianGroups §3.2), the density of pairs of loxodromic fixed points in
`Λ(Γ) × Λ(Γ)` (GeometricallyFiniteKleinianGroups §2.4), and the bounded diameter lemma (§3.2).

**Checks.**
- In a quasi-Fuchsian manifold every closed geodesic lies in the compact convex core, so no sequence
  exits an end, consistently with both ends being geometrically finite.

*Needs:* §§3.2, 4.1–4.2; GeometricallyFiniteKleinianGroups §§2.4, 3.2.

### 4.4 Asymptotic tube radius and separated geodesics

Define the asymptotic length and asymptotic tube radius of a geometrically infinite end
(Calegari–Gabai, Definition 3.1). Prove Proposition 3.2 for parabolic free `N`: the asymptotic tube
radius exceeds a quarter of the asymptotic length, is `∞` when the asymptotic length is `0`, and is
at least `η = 0.025` uniformly, using Meyerhoff's tube radius function `r(t)` (lengths at most `t`
give tube radius at least `r(t)`, `r(t) → ∞` as `t → 0`;
GeometricConvergenceOfHyperbolicManifolds §6.1 gives the tube radius bound). Prove Proposition 3.3
and its consequence: a geometrically infinite end has an exiting sequence of pairwise disjoint
`η`-separated simple closed geodesics, after the perturbation of Canary's Lemma 5.5 for nonsimple
geodesics (Calegari–Gabai §2.3).

**Checks.**
- For the fibre cover `S × ℝ` of a closed fibred `M`, a closed geodesic of `M` homotopic into the
  fibre lifts to closed geodesics whose translates under the deck group `ℤ` exit both ends with
  constant length, so the asymptotic length is finite.

*Needs:* §4.3; GeometricConvergenceOfHyperbolicManifolds §6.1.

### Dependencies

Layer 4 uses Layers 1 and 3, GeometrizationAndItsConsequences §8.2, GeometricTopology §8.2,
GeometricallyFiniteKleinianGroups §§1.4, 2.3–2.4, 3.1–3.3, 4.3, 6.2 and
GeometricConvergenceOfHyperbolicManifolds §6.1.

## Layer 5: shrinkwrapping

### 5.1 Δ-minimal surfaces and 2-incompressibility

Define, following Calegari–Gabai §1 (Definitions 1.8, 1.9, 1.12): for a complete Riemannian
3-manifold of sectional curvature at most `κ` and an embedded collection `Δ` of simple closed
geodesics, a `Δ`-*minimal* immersion is smooth with mean curvature zero off `Δ` and CAT(κ) in its
induced path metric; a surface disjoint from `Δ` is *2-incompressible rel `Δ`* when every essential
compressing disc meets `Δ` at least twice; `Δ` is `δ`-*separated* when its components are at
distance at least `δ` and each has an embedded tubular neighbourhood of radius `δ`. Prove that a
minimal surface in the usual sense is `Δ`-minimal (§3.1).

**Checks.**
- An incompressible surface is 2-incompressible rel every `Δ`.
- The boundary torus of a tubular neighbourhood of one component of `Δ` is not 2-incompressible rel
  `Δ`: a meridian disc meets `Δ` once.

*Needs:* §3.1; §2.3 for the 2-incompressibility vocabulary.

### 5.2 The g_t metrics and least-area surfaces

Prove Calegari–Gabai's Lemmas 1.18 and 1.20–1.22 with Definition 1.17: there are metrics `g_t` on
`M`, `t ∈ [0, 1)`, agreeing with the hyperbolic metric off a tubular neighbourhood of `Δ`, of
sectional curvature at most `−1`, such that `∂N_{f(t)}(Δ)` is totally geodesic for `g_t`; for each
`t` there is an embedded surface `S_t` isotopic to `S` in `M ∖ N_{f(t)}(Δ)` that is globally
`g_t`-least area among such surfaces (Lemma 1.20). Route for Lemma 1.20: the totally geodesic
boundary is a barrier; cap off the ends of `M ∖ N_{f(t)}(Δ)` by the flaring extension of
MinimalSurfacesInThreeManifolds §1.4 and apply its Meeks–Simon–Yau theorem in isotopy classes
(MinimalSurfacesInThreeManifolds §§7.4, 8.3, the form stated there for this use).

**Checks.**
- If `S` is already incompressible in `M`, `S_t` is the least-area surface of
  MinimalSurfacesInThreeManifolds §7.4 for `g_t`, and the obstacle plays no role when `S` is far
  from `Δ`.

*Needs:* §5.1; MinimalSurfacesInThreeManifolds §§1.2–1.4, 7.4, 8.3.

### 5.3 Limits, tangent cones and thin-obstacle regularity

Prove Calegari–Gabai's Lemmas 1.24, 1.25, 1.27, 1.31 and 1.34: as `t → 1`, a subsequence of the
`S_t` converges to a limit surface `T` (MinimalSurfacesInThreeManifolds §7.5, the input stated there
for Lemma 1.24), smooth with mean curvature zero off `Δ`, whose tangent cones along `Δ` are unions
of half-planes, and which is CAT(−1) (Lemma 1.34). The regularity input is Richardson's theorem for
the thin obstacle problem (Calegari–Gabai, Theorem 1.28): the solution is `C^{1, 1/2}` along the
obstacle. Prove Richardson's theorem in the form used (Dirichlet-type functional, smooth data).

**Checks.**
- `Im(z^{3/2})` on `ℂ` slit along the positive real axis solves a thin obstacle problem and is only
  `C^{1, 1/2}` at `0` (Calegari–Gabai, Remark 1.29): the exponent is sharp.

*Needs:* §5.2; MinimalSurfacesInThreeManifolds §7.5; CATZeroSpacesPartII §3.1.

### 5.4 Existence of shrinkwrapped surfaces

Prove Calegari–Gabai's Theorem 1.10: let `M` be a complete orientable parabolic free hyperbolic
3-manifold, `Δ` a finite collection of pairwise disjoint simple closed geodesics, and `S ⊆ M ∖ Δ` a
closed embedded surface, 2-incompressible rel `Δ`, either nonseparating or separating some component
of `Δ` from another. Then `S` is homotopic to a `Δ`-minimal surface `T` by a homotopy through
embeddings disjoint from `Δ` except at time `1`, and `T` has least area among all surfaces obtained
by such homotopies.

**Checks.**
- The boundary torus of a thin tubular neighbourhood of one geodesic of `Δ` separates it from the
  others but is not 2-incompressible rel `Δ` (§5.1, Checks): shrinking it would collapse it onto the
  geodesic, and the theorem excludes it.

*Needs:* §§5.2–5.3.

### 5.5 The main construction lemma

Prove Calegari–Gabai's Lemma 2.1 and Lemma 2.3 (main construction lemma): for an end `E` of a
parabolic free `N` with finitely generated `π₁`, a submanifold `W` whose frontier separates `W` from
`E`, a finite collection `Δ₁` of simple closed geodesics with `Δ = int W ∩ Δ₁` nonempty and proper,
`∂W` 2-incompressible rel `Δ`, and a surface in a covering of `W` separating lifted geodesics from
the boundary, `∂W` is homotopic to a `Δ₁`-minimal surface with the conclusions of Lemma 2.3. Treat
the nonsimple case by Canary's perturbation (Calegari–Gabai §2.3).

**Checks.**
- The hypotheses on `∂W` are those that Theorem 5.21 (§2.3) provides for the engulfing manifolds
  `W_i` rel `Γ_i`, the setting in which the lemma is applied to the tameness theorem.

*Needs:* §§2.3, 4.4, 5.4.

### Dependencies

Layer 5 uses Layers 2–4, MinimalSurfacesInThreeManifolds §§1.2–1.4, 7.4–7.5, 8.3 and
CATZeroSpacesPartII §3.1.

## Layer 6: Canary's theorem

### 6.1 Topologically tame ends are geometrically tame

Prove Canary's theorem in Calegari–Gabai's form (Theorem 4.1): if `E` is a topologically tame end of
a complete orientable hyperbolic `N = ℍ³/Γ` with `Γ` parabolic free, then `E` is geometrically
finite or there are CAT(−1) surfaces exiting `E`, homotopic within a product neighbourhood
`S × [0, ∞)` to the level surfaces `S × {t}`. Route (Calegari–Gabai §4): take an exiting sequence of
`η`-separated simple closed geodesics (§4.4), shrinkwrap the level surfaces rel the first `i`
geodesics (§5.4), and use the bounded diameter lemma (§3.2) to see that the shrinkwrapped surfaces
exit `E`.

**Checks.**
- For the fibre cover `S × ℝ` of a closed fibred `M`, the conclusion holds with pleated level
  surfaces, which are CAT(−1).

*Needs:* §§3.2, 4.2, 4.4, 5.4.

### Dependencies

Layer 6 uses Layers 3–5.

## Layer 7: tameness

### 7.1 Norm minimality of the facing boundary

Prove Calegari–Gabai's Lemma 6.1: for an end `E` of an orientable irreducible 3-manifold `M` with
finitely generated `π₁`, a compact core `C`, and `Z = Z_E`, the class `[∂_E C]` generates `H₂(Z)`
and is Thurston norm minimizing; and Lemma 7.13 and Corollary 7.14 for relative end-manifolds and
`H₂(Z, ∂_p Z)`, with every norm-minimizing representative meeting each component of `∂_p Z` once.
Both use the equality of the singular and embedded Thurston norms (Gabai 1983, cited by
Calegari–Gabai as [G1]) on `H₂(Z)` and `H₂(Z, ∂_p Z)`, with `Z` noncompact. Own it here:

- `singular_norm_eq_thurston_norm`: for a compact orientable irreducible 3-manifold `X` and a union
  `R` of components of `∂X`, the singular norm of a class of `H₂(X, R)` equals its Thurston norm
  (GeometricTopologyPartII §11.1); for noncompact `Z` the same holds on classes supported in compact
  submanifolds, by exhausting `Z` and noting that the norm is computed in a compact submanifold
  containing a minimizer. Route: Gabai's, from SuturedManifoldsAndTautFoliations §7.1, which proves
  the equality for empty or toral boundary; extending it to arbitrary `∂X` is part of this target.

**Checks.**
- For `M = Σ_g × ℝ` and `C = Σ_g × [0, 1]`, `[∂_E C] = [Σ_g × {1}]` generates `H₂(Z) = ℤ` with norm
  `2g − 2`.
- For `M` the interior of a genus-`g` handlebody and `C` a smaller handlebody, `Z ≅ ∂C × [0, ∞)` and
  `[∂_E C]` has norm `2g − 2` in `Z`, although `∂_E C` is compressible in `M`.

*Needs:* §§1.3–1.5; GeometricTopologyPartII §11.1; SuturedManifoldsAndTautFoliations §7.1.

### 7.2 Exiting homologically separating CAT(−1) surfaces

Prove Calegari–Gabai's Theorem 0.9: let `E` be an end of a complete orientable hyperbolic `N` with
finitely generated `π₁`, `C` a compact core, `g` the genus of `∂_E C`. If closed geodesics exit `E`,
there are CAT(−1) surfaces `S_i` of genus `g` exiting `E`, each homologically separating `∂_E C`
from `E`. Route (Calegari–Gabai §6): reduce to an end of an end-manifold (§1.5, Lemma 5.1, Remark
5.2); engulf an exiting sequence of `η`-separated geodesics (§§2.3, 4.4); shrinkwrap the engulfing
boundaries (§5.5); the norm bound of §7.1 forces genus exactly `g` (Remark 6.2).

**Checks.**
- For a geometrically finite end no closed geodesics exit, and the theorem asserts nothing.

*Needs:* §§2.3, 4.4, 5.5, 7.1.

### 7.3 The tameness criteria

State the Tameness Criteria of Calegari–Gabai §6 for mapped surfaces `T_i` in `N` with core `C` and
end `E`: (1) genus `T_i` = genus `∂_E C`; (2) `T_i ⊆ Z_E`, exiting `E`; (3) `[T_i] = [∂_E C]` in
`H₂(Z_E)`; (4) each `T_i` is CAT(−1). Prove Calegari–Gabai's topological argument that (1)–(4) imply
that `E` is topologically tame: reduce to an end-manifold `M` with core `∂M × [0, 1] ∪ 1-handles`;
replace `T_i` by simplicial hyperbolic surfaces (§3.3) through a short essential curve of each;
interpolate between consecutive ones (§3.4); conclude with Waldhausen's theorem on homotopy
equivalences of Haken manifolds (GeometricTopology §8.3.1) that the regions between them are
products. State Souto's theorem (Calegari–Gabai, Theorem 6.3: criteria (1)–(3) alone imply tameness)
without proof, for comparison; it is not used.

**Checks.**
- In `Σ_g × ℝ` with level surfaces `T_i = Σ_g × {i}`, all four criteria hold and the conclusion is
  the product structure.

*Needs:* §§1.5, 3.3–3.4, 7.1; GeometricTopology §8.3.1.

### 7.4 The parabolic case

Prove Calegari–Gabai's Theorem 7.7 with Lemmas 7.10–7.12: for an end `E` of the neutered space `N₀`
with relative core `C`, if closed geodesics exit `E`, there are proper CAT(−1) surfaces in the
parabolic extension `U^P`, homeomorphic to `int S` for `S` the facing frontier of `C`, eventually
missing every compact set and homologically separating `C` from `E`, with no accidental parabolic
homotopic into a cusp off `C`. Deduce Theorems 7.1 and 7.3: every end of `N₀` with exiting closed
geodesics is simply degenerate, and every end of `N₀`, hence of `N`, is topologically tame.

**Checks.**
- For the fibre group of a once-punctured torus bundle, `N₀` has two simply degenerate ends, and `P`
  is one annulus `S¹ × ℝ` whose two halves lie in the two ends.

*Needs:* §§1.4, 4.1, 5.5, 7.1–7.3.

### 7.5 Tameness and geometric tameness

Prove, for a complete hyperbolic 3-manifold `N` with finitely generated `π₁` (Calegari–Gabai,
Theorems 0.2–0.4 and 7.2):

- (Theorems 0.2 and 7.1) an end of `N₀` with an exiting sequence of closed geodesics is simply
  degenerate;
- (Theorem 0.3, 7.2) every end of `N₀` is geometrically tame (§4.3 and the first item);
- (`tameness`, Theorem 0.4) `N` is topologically tame: for every finitely generated torsion-free
  Kleinian group `Γ`, `N_Γ` is homeomorphic to the interior of a compact 3-manifold.

Agol's proof (Agol 2004) is the independent route. Deduce the canonical compactification: if
`N ≅ int M`, `M` compact, then `M` is irreducible and its boundary components correspond to the ends
of `N` (§1.1); `M` is a compact core of `N` after removing a collar.

**Checks.**
- Finite generation is needed: an infinitely generated Fuchsian group `Γ` gives `N ≅ (ℍ²/Γ) × ℝ`,
  whose fundamental group is infinitely generated, so `N` is not the interior of a compact manifold.
- For the trivial group, `N = ℍ³ ≅ int B³`.

*Needs:* §§1.1, 4.2–4.3, 7.2–7.4.

### Dependencies

Layer 7 uses Layers 1–6, GeometricTopologyPartII §11.1, SuturedManifoldsAndTautFoliations §7.1 and
GeometricTopology §8.3.1.

## Layer 8: covering theorems and subgroups

### 8.1 The covering theorem

Prove the covering theorem (Canary's survey, §8, the statement attributed to Thurston and Canary;
Canary 1996): let `N̂` be a hyperbolic 3-manifold with finitely generated `π₁` covering a hyperbolic
3-manifold `N` by a local isometry `p`. If `Ê` is a geometrically infinite end of `N̂₀`, then either

- (a) `Ê` has a neighbourhood `Û` on which `p` is finite-to-one, or
- (b) `N` has finite volume and a finite cover `N'` fibring over the circle such that, for `N_S` the
  cover of `N'` associated to the fibre subgroup, `N̂` is finitely covered by `N_S`; if `N̂ ≠ N_S`,
  then `N̂` is homeomorphic to the interior of a twisted `I`-bundle doubly covered by `N_S`.

Route: by §7.5, `Ê` is simply degenerate, with exiting CAT(−1) surfaces of bounded area (§3.1) and
bounded diameter modulo the thin part (§3.2). Thurston's argument (Thurston's notes, chapter 9),
extended by Canary to topologically tame `N̂`: if `p` is infinite-to-one on every neighbourhood of
`Ê`, the projections of these surfaces return infinitely often to a compact part of `N`, two of them
are homotopic in `N` by a short homotopy, and composing with the product structure of `Ê` gives a
fibration of a finite cover of `N`; geometric limits
(GeometricConvergenceOfHyperbolicManifolds §2.4) control the accumulation. With cusps, ends of `N̂₀`
replace ends of `N̂` (the remark after the statement in Canary's survey).

Prove also the criterion used to exclude (a) (`not_finiteToOne_of_finite_closedGeodesics`): if for
every `L` only finitely many closed geodesics of `N` have length at most `L`, then (a) fails for
every simply degenerate end `Ê` of `N̂₀`. Route: by §4.2, closed geodesics `γ_n` of length at most
`L` exit `Ê`; `p` maps each onto a closed geodesic of length at most `L`, so infinitely many `γ_n`
lie over one closed geodesic `δ` of `N`; a point of `δ` then has a preimage on each of infinitely
many distinct `γ_n` in every neighbourhood of `Ê`, and these preimages are distinct because the
`γ_n` exit `Ê`. The hypothesis holds when `N` has finite volume (the thick part is compact,
GeometricTopology §7.3, and a closed geodesic of length at most `L` meets it or is the core of a
Margulis tube; finitely many closed geodesics of bounded length meet a compact set, by proper
discontinuity), and when `N = ℍ³/Γ` with `Γ` geometrically finite (closed geodesics lie in
`core(Γ)`, whose thick part is compact, GeometricallyFiniteKleinianGroups §4.3, and the cusps
contain no closed geodesic).

**Checks.**
- For `N` closed fibred with fibre `S`, `N̂ = N_S ≅ S × ℝ` has two geometrically infinite ends and
  `p` is infinite-to-one on every neighbourhood of either: alternative (b), with `N' = N`.
- If `N` has infinite volume, (b) is impossible, so every geometrically infinite end of a finitely
  generated cover satisfies (a).

*Needs:* §§3.1–3.2, 4.2, 7.5; GeometricConvergenceOfHyperbolicManifolds §2.4;
GeometricallyFiniteKleinianGroups §4.3; GeometricTopology §§7.3, 8.3.1.

### 8.2 The subgroup dichotomy

Prove (`isGeometricallyFinite_or_isVirtualFibreSubgroup`; Canary's survey, Corollary 8.1): let `Γ`
be a torsion-free Kleinian group of finite covolume and `H ≤ Γ` finitely generated. Then `H` is
geometrically finite or a virtual fibre subgroup of `Γ` (Conventions). Route: if `H` is not
geometrically finite, some end of `(ℍ³/H)₀` is geometrically infinite (§4.2); apply §8.1 to the
cover `ℍ³/H → ℍ³/Γ`. Alternative (a) is excluded by the criterion of §8.1, `ℍ³/Γ` having finite
volume. So (b) holds: `K = π₁(N_S)` is the fibre subgroup of `Γ₀ = π₁(N')`, finitely generated and
normal in `Γ₀` with quotient `ℤ`, and of index `1` or `2` in `H`. Prove also that the alternatives
are exclusive: a virtual fibre subgroup `H` contains with finite index the infinite normal subgroup
`K` of `Γ₀`, so `Λ(H) = Λ(K) = Ĉ` (GeometricallyFiniteKleinianGroups §2.4); were `H` geometrically
finite, it would have finite covolume (GeometricallyFiniteKleinianGroups §4.4), hence finite index
in `Γ`, and then `K` would have finite index in `Γ₀`, contradicting `Γ₀/K ≅ ℤ`.

**Checks.**
- `H = Γ` is geometrically finite (GeometricallyFiniteKleinianGroups §4.4) and is not a virtual
  fibre subgroup: `K` of finite index in `Γ` would make `Γ₀/K` finite.
- The trivial subgroup and cyclic subgroups are geometrically finite (elementary).
- For a fibred `ℍ³/Γ` with fibre `S`, `H = π₁(S)` is a virtual fibre subgroup with `Γ₀ = Γ`, and is
  not geometrically finite.

*Needs:* §§4.2, 8.1; GeometricallyFiniteKleinianGroups §§2.4, 4.4.

### 8.3 Surface subgroups

Prove the surface form (Thurston, Bonahon): let `Γ` be a torsion-free cocompact Kleinian group and
`H ≤ Γ` isomorphic to the fundamental group of a closed orientable surface of genus at least two.
Then `H` is quasi-Fuchsian or a virtual fibre subgroup, and not both. Route: §8.2, and
GeometricallyFiniteKleinianGroups §10.3 (for such `H`, geometrically finite is equivalent to
quasi-Fuchsian).

**Checks.**
- A closed totally geodesic surface gives a Fuchsian, hence quasi-Fuchsian, subgroup.
- The fibre of a fibred `ℍ³/Γ` gives a virtual fibre subgroup, whose limit set is `Ĉ`, so it is not
  quasi-Fuchsian.

*Needs:* §8.2; GeometricallyFiniteKleinianGroups §10.3.

### 8.4 Subgroups of geometrically finite groups of infinite covolume

Prove (`isGeometricallyFinite_of_le`; Thurston, with Canary's survey, §8): if `Γ` is a geometrically
finite torsion-free Kleinian group of infinite covolume and `H ≤ Γ` is finitely generated, then `H`
is geometrically finite. Route: if an end of `(ℍ³/H)₀` were geometrically infinite, then in §8.1
alternative (b) is excluded (infinite volume) and alternative (a) by the criterion of §8.1, `Γ`
being geometrically finite.

**Checks.**
- A Schottky group is geometrically finite of infinite covolume, and its finitely generated
  subgroups are free and geometrically finite.
- Infinite covolume is needed: the fibre subgroup of a fibred cocompact group is finitely generated
  and not geometrically finite.

*Needs:* §8.1.

### Dependencies

Layer 8 uses Layers 3, 4 and 7, GeometricConvergenceOfHyperbolicManifolds §2.4,
GeometricallyFiniteKleinianGroups §§2.4, 4.3–4.4, 10.3 and GeometricTopology §§7.3, 8.3.1.

## Layer 9: analytic consequences

### 9.1 Visual harmonic functions

For a measurable `A ⊆ Ĉ`, define `h_A(x)` on `ℍ³` as the visual measure from `x` of `A`: the Poisson
integral of the indicator of `A` (SpecialFunctionsRankOneSymmetricSpaces §2.4 for `n = 3`,
transported from the ball model to `ℍ³` by a Möbius map). Prove:

- `h_A` is harmonic with values in `[0, 1]`, extending SpecialFunctionsRankOneSymmetricSpaces §2.4
  from continuous to bounded measurable boundary data by monotone approximation;
- `h_{γA}(γx) = h_A(x)` for `γ ∈ PSL(2, ℂ)`, so `h_A` descends to `N_Γ` when `A` is `Γ`-invariant;
- *Fatou's theorem in the form used*: if `ξ ∈ ℂ` is a Lebesgue density point of
  `OnePoint.some ⁻¹' A`, then `h_A(x) → 1` as `x → ξ` along the vertical geodesic;
- if `A ⊆ Λ(Γ) ≠ Ĉ` and `x` lies outside the convex hull `CH(Λ(Γ))`, then `h_A(x) ≤ 1/2`: a
  supporting plane separates `x` from `Λ(Γ)`, which lies in a hemisphere of visual measure at most
  `1/2` from `x`.

**Checks.**
- For `A` a round disc in `ℂ`, `h_A` is the visual angle function, equal to `1/2` on the hemisphere
  over `∂A`.
- For `A = Ĉ`, `h_A ≡ 1`; for `A` null, `h_A ≡ 0`.

*Needs:* SpecialFunctionsRankOneSymmetricSpaces §2.4; GeometricallyFiniteKleinianGroups §3.1;
Mathlib `MeasureTheory.Measure.addHaar`, `Besicovitch.ae_tendsto_measure_inter_div`.

### 9.2 The minimum principle

Prove the minimum principle (Canary's survey, Theorem 7.1, Thurston and Canary): let `N = ℍ³/Γ` be a
hyperbolic 3-manifold with finitely generated `π₁` and `|Λ(Γ)| ≥ 2`, and `h : N → (0, ∞)` smooth and
superharmonic (`Δh ≤ 0` for the Laplace–Beltrami operator of DifferentialGeometry §12.5). Then
`inf_{core(N)} h = inf_{∂ core(N)} h`; if `core(N) = N`, `h` is constant. Route (Canary's survey,
after Theorem 7.1): the flow of `−grad h` does not decrease volume (`div(−grad h) = −Δh ≥ 0`);
positivity of `h` slows it; the unit neighbourhoods of the exiting CAT(−1) surfaces of each simply
degenerate end (§7.5) have bounded volume (§§3.1–3.2) and act as narrows, so almost every flow line
starting in the convex core leaves it through its boundary rather than out a simply degenerate end.

**Checks.**
- Sign: the survey prints the hypothesis as `div(grad h) ≥ 0`; the flow argument uses that the flow
  of `−grad h` does not decrease volume, `div(−grad h) ≥ 0`, so the condition is `Δh ≤ 0`, and the
  application to the harmonic `1 − h` in the Ahlfors argument is unaffected.
- On a closed hyperbolic manifold `core(N) = N`, and a positive superharmonic function is constant,
  as on any closed manifold.

*Needs:* §§3.1–3.2, 7.5; DifferentialGeometry §12.5; GeometricallyFiniteKleinianGroups §3.2.

### 9.3 The Ahlfors measure conjecture

Prove (`ahlfors_measure`, `ergodic_of_limitSet_eq_univ`; Calegari–Gabai, Theorems 0.5 and 7.4;
Canary's survey, Corollary 7.2): if `Γ ≤ PSL(2, ℂ)` is discrete and finitely generated, then
`Λ(Γ) = Ĉ` or `Λ(Γ)` is Lebesgue null; if `Λ(Γ) = Ĉ`, every measurable `Γ`-invariant `A ⊆ Ĉ` is null
or conull. Route: by Selberg's lemma (ResidualFinitenessAndSubgroupSeparability §3.3) pass to a
torsion-free subgroup of finite index, which has the same limit set
(GeometricallyFiniteKleinianGroups §2.1) and for which every `Γ`-invariant set is invariant.
Elementary groups have finite limit sets (GeometricallyFiniteKleinianGroups §2.3). Otherwise, if
`Λ(Γ) ≠ Ĉ` has positive measure, `h = h_{Λ(Γ)}` descends to `N` with values in `(0, 1)`, and
`h ≤ 1/2` off the convex core (§9.1); the minimum principle (§9.2) for `1 − h` gives `h ≤ 1/2`
everywhere, contradicting `h → 1` at a density point. For ergodicity, `Λ(Γ) = Ĉ` gives
`core(N) = N`; for invariant `A` of positive measure, `h_A` is positive harmonic on `N`, hence
constant (§9.2), and by the density-point statement of §9.1 it is `1`, so the complement of `A` is
null.

**Checks.**
- Geometrically finite groups were Ahlfors' case (GeometricallyFiniteKleinianGroups §7.4); the
  theorem extends it to all finitely generated groups.
- A Fuchsian group has `Λ ⊆ ℝ ∪ {∞}`, null.
- A cocompact group has `Λ = Ĉ` and acts ergodically.

*Needs:* §§9.1–9.2; ResidualFinitenessAndSubgroupSeparability §3.3;
GeometricallyFiniteKleinianGroups §§2.1, 2.3, 7.4.

### 9.4 Strongly parabolic manifolds

Prove Canary's survey, Corollary 7.3: a hyperbolic 3-manifold `N = ℍ³/Γ` with finitely generated
`π₁` admits no nonconstant positive superharmonic function if and only if `Λ(Γ) = Ĉ`. Route: if
`Λ(Γ) = Ĉ`, then `core(N) = N` and §9.2 applies. If not, the domain of discontinuity `Ω(Γ)` is a
nonempty open set on which `Γ` acts properly discontinuously
(GeometricallyFiniteKleinianGroups §2.1); choose a small closed disc `D ⊆ Ω(Γ)` whose translates are
pairwise disjoint and do not cover `Ω(Γ)` up to a null set, and let `A = Γ D`. Then `h_A` is
`Γ`-invariant, harmonic, with values in `(0, 1)`, and not constant: by §9.1 it tends to `1` at
density points of `A` and to `0` at density points of `Ω(Γ) ∖ A`.

**Checks.**
- A quasi-Fuchsian manifold admits nonconstant positive harmonic functions; `ℍ³` itself (`Γ`
  trivial, `Λ = ∅`) admits `h_A` for any disc `A`.

*Needs:* §§9.1–9.2; GeometricallyFiniteKleinianGroups §2.1.

### Dependencies

Layer 9 uses Layers 3 and 7, SpecialFunctionsRankOneSymmetricSpaces §2.4,
DifferentialGeometry §12.5, ResidualFinitenessAndSubgroupSeparability §3.3 and
GeometricallyFiniteKleinianGroups §§2.1, 3.1–3.2, 7.4.

## Layer 10: the Kleinian embedding

### 10.1 Acylindrical caps

Prove (`exists_cap`): for every `g ≥ 2` there is a compact orientable irreducible 3-manifold `N_g`
with connected incompressible boundary of genus `g` that is atoroidal and anannular, hence
acylindrical. Route: let `J ⊆ B³` be `g` disjoint unknotted properly embedded arcs; by Myers'
theorem (CharacteristicSubmanifoldsOfThreeManifolds §8.2, the case of a 1-manifold in `B³` meeting
the sphere boundary in `2g ≥ 2` points) `J` is homotopic rel `∂J` to an excellent `g`-arc tangle,
whose exterior `N_g` is excellent (CharacteristicSubmanifoldsOfThreeManifolds §8.1). Its boundary is
`∂B³` minus `2g` discs together with `g` annuli, a connected closed surface of genus `g`. Deduce
(GeometrizationAndItsConsequences §§5.1–5.2) that `N_g` carries a hyperbolic metric with totally
geodesic boundary, unique up to isometry; the embedding theorem uses only the topological
properties.

**Checks.**
- For `g = 1` the exterior of one arc has torus boundary; the excellent exterior is atoroidal with
  incompressible torus boundary, but the union lemma below needs genus at least two.
- The exterior of `g` unknotted, unlinked arcs is a handlebody with compressible boundary: Myers'
  replacement is needed.
- The twisted `I`-bundle over a nonorientable surface has connected incompressible genus-`g`
  boundary and is atoroidal but not acylindrical (CharacteristicSubmanifoldsOfThreeManifolds §3.3,
  Checks): acylindricity is needed for the gluing.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §§8.1–8.2;
GeometrizationAndItsConsequences §§5.1–5.2.

### 10.2 The relative core of a freely indecomposable Kleinian group

Let `Γ` be a finitely generated, torsion-free, freely indecomposable, non-elementary Kleinian group
and `C` an irreducible relative core of `(N₀, P)` for `N = N_Γ` (§1.4). Prove:

- `C` is compact, orientable and irreducible with `π₁(C) ≅ Γ`;
- `∂C` is incompressible and has no 2-sphere components (§1.3; `Γ` is not trivial or `ℤ`);
- `C` is homotopically atoroidal: every `ℤ² ≤ Γ` lies in a rank-two maximal parabolic subgroup
  (§4.1), conjugate into `π₁` of a torus component of `P ∩ C`, which is a boundary component of `C`;
  hence `C` is atoroidal (CharacteristicSubmanifoldsOfThreeManifolds §2.3);
- if every component of `∂C` is a torus, `int C` is not Seifert fibred: in a Seifert fibred `C` with
  infinite `π₁` and nonempty incompressible boundary, a regular fibre generates an infinite cyclic
  normal subgroup, whose limit set has at most two points, while it must equal `Λ(Γ)`
  (GeometricallyFiniteKleinianGroups §2.4), contradicting non-elementarity.

**Checks.**
- For a quasi-Fuchsian `Γ ≅ π₁(Σ_g)`, `C = Σ_g × [0, 1]` with two genus-`g` boundary components.
- For the figure-eight knot group, `N₀` is compact and `C = N₀` has one torus boundary component.
- For `Γ` free of rank two (freely decomposable) the relative core of a Schottky quotient is a
  genus-two handlebody, with compressible boundary: free indecomposability is needed.

*Needs:* §§1.3–1.4, 4.1; CharacteristicSubmanifoldsOfThreeManifolds §2.3;
GeometricallyFiniteKleinianGroups §2.4; GeometricTopology §8.4.

### 10.3 The embedding theorem

Prove (`exists_injective_hom_cofinite`): every finitely generated, torsion-free, freely
indecomposable Kleinian group `Γ` is isomorphic to a subgroup of a torsion-free Kleinian group `Δ`
of finite covolume. Route:

- *elementary `Γ`*: `Γ` is trivial, `ℤ` or `ℤ²` (GeometricallyFiniteKleinianGroups §2.3); take
  `Δ = Γ(2 + i) ≤ PSL(2, ℤ[i])`, torsion-free of finite covolume (KleinianGroups §§3.3, 4.4), which
  contains the rank-two parabolic group of translations by `(2 + i)ℤ[i]` and hence `ℤ` and `ℤ²`;
- *non-elementary `Γ`, `∂C = ∅`*: `C = N₀ = N` is closed and `Δ = Γ`;
- *every component of `∂C` a torus*: `int C` is torus-ended, irreducible, atoroidal and not Seifert
  fibred (§10.2), so finite-volume hyperbolic (GeometrizationAndItsConsequences §4.2), and
  `Γ ≅ π₁(C)` is the group of a finite-volume hyperbolic manifold;
- *some component of genus at least two*: glue `N_{g_i}` (§10.1) to each component `F_i` of genus
  `g_i ≥ 2` by an orientation-reversing homeomorphism. By the union lemma
  (CharacteristicSubmanifoldsOfThreeManifolds §3.3) `W = C ∪ ⋃ N_{g_i}` is compact, orientable,
  irreducible, atoroidal and not Seifert fibred, with boundary the torus components of `∂C`, and
  `π₁(C) → π₁(W)` is injective. Then `int W` is finite-volume hyperbolic
  (GeometrizationAndItsConsequences §§3.5, 4.2) and `Δ = π₁(W)` acts as a torsion-free Kleinian
  group of finite covolume containing a copy of `Γ`.

The isomorphism is abstract: `Γ` and its image in `Δ` are in general not conjugate in `PSL(2, ℂ)`.

**Checks.**
- A quasi-Fuchsian surface group embeds in the closed hyperbolic manifold
  `N_g ∪ (Σ_g × [0, 1]) ∪ N_g`, atoroidal although `Σ_g × [0, 1]` has essential annuli
  (CharacteristicSubmanifoldsOfThreeManifolds §3.3, Checks).
- Gluing the doubled core instead of caps fails: for `C = Σ_g × [0, 1]` the double is `Σ_g × S¹`,
  Seifert fibred.
- Free indecomposability is needed for this argument (compressible boundary), not for the
  conclusion, which holds for every free factor of a Grushko decomposition.

*Needs:* §§10.1–10.2; GeometrizationAndItsConsequences §§3.5, 4.2;
CharacteristicSubmanifoldsOfThreeManifolds §3.3; GeometricallyFiniteKleinianGroups §2.3;
KleinianGroups §§3.3, 4.4.

### 10.4 Free products

Prove (`exists_coprodI_cofinite`): every finitely generated torsion-free Kleinian group is
isomorphic to a free product `G₁ ∗ ⋯ ∗ G_n` (Mathlib `Monoid.CoprodI` over `Fin n`) of freely
indecomposable groups, each isomorphic to a subgroup of a torsion-free Kleinian group of finite
covolume. Route: Grushko's theorem (FreeGroupsAndLimitGroups §4.11) gives the decomposition into
freely indecomposable factors, each a finitely generated subgroup of `Γ`, hence a finitely generated
torsion-free Kleinian group; apply §10.3 to each. With the Burns–Romanovskii theorem
(ResidualFinitenessAndSubgroupSeparability §8.2) this is the form in which
VirtualPropertiesOfThreeManifoldGroups transfers subgroup separability to every finitely generated
Kleinian group.

**Checks.**
- A free group of rank `n` is `ℤ ∗ ⋯ ∗ ℤ`, each factor embedding in `Γ(2 + i)`.
- The trivial group is the empty free product, `n = 0`.

*Needs:* §10.3; FreeGroupsAndLimitGroups §4.11.

### Dependencies

Layer 10 uses Layers 1 and 4, CharacteristicSubmanifoldsOfThreeManifolds §§2.3, 3.3, 8.1–8.2,
GeometrizationAndItsConsequences §§3.5, 4.2, 5.1–5.2, GeometricallyFiniteKleinianGroups §§2.3–2.4,
KleinianGroups §§3.3, 4.4, FreeGroupsAndLimitGroups §4.11 and GeometricTopology §8.4.

## Downstream consumers

- VirtualPropertiesOfThreeManifoldGroups: the subgroup dichotomy (§8.2) with
  ResidualFinitenessAndSubgroupSeparability §5.2 and the separability of geometrically finite
  subgroups gives subgroup separability of finite-volume hyperbolic 3-manifold groups (Agol, Theorem
  9.2 in the virtual Haken paper); the Kleinian embedding (§§10.3–10.4) with Selberg's lemma gives
  Agol's Corollary 9.4.
- SurfaceSubgroupsOfHyperbolicThreeManifolds and VirtualFibering can cite the surface dichotomy
  (§8.3) for the classification of surface subgroups of closed hyperbolic 3-manifolds.
- GeometrizationAndItsConsequences §8.2 points here for McCullough's relative core (§1.4) and the
  tameness theory of ends.

## Scope and ownership

This roadmap owns: ends of 3-manifolds and topological tameness, Tucker's criterion, McCullough's
relative core, irreducible cores and incompressibility for freely indecomposable groups,
end-manifolds and Brin–Thickstun end reductions with Calegari–Gabai's engulfing theorems (Layers
1–2); CAT(−1) surfaces in hyperbolic 3-manifolds, the bounded diameter lemma, pleated and simplicial
hyperbolic surfaces and their interpolation (Layer 3); the neutered space, Bonahon's ends and
Bonahon's criterion, simply degenerate and geometrically tame ends, asymptotic tube radius (Layer
4); shrinkwrapping and Richardson's thin obstacle regularity in the form used (Layer 5); Canary's
theorem (Layer 6); the tameness theorem, including the singular-norm equality for arbitrary boundary
in the form Calegari–Gabai use (Layer 7); the covering theorem, the subgroup dichotomy, surface
subgroups of closed hyperbolic manifolds and subgroups of infinite-covolume geometrically finite
groups (Layer 8); visual harmonic functions, the minimum principle, the Ahlfors measure conjecture
and strongly parabolic manifolds (Layer 9); acylindrical caps and the Kleinian embedding (Layer 10).

Left to other roadmaps:

- GeometrizationAndItsConsequences owns Scott's compact core theorem and coherence (§8.2 there) and
  hyperbolization (§§3.5, 4.2, 5.1–5.2 there), consumed here.
- MinimalSurfacesInThreeManifolds owns existence and embeddedness of least-area surfaces, barriers,
  the flaring extension and limits under metric convergence; this roadmap owns their use in
  shrinkwrapping.
- CharacteristicSubmanifoldsOfThreeManifolds owns the union lemma for acylindrical caps and Myers'
  theorem; this roadmap owns the caps and the assembly of the embedding.
- GeometricallyFiniteKleinianGroups owns limit sets, convex cores, geometric finiteness and its
  equivalences, Marden's theorem, Ahlfors' finiteness theorem and the measure statement for
  geometrically finite groups.
- GeometricConvergenceOfHyperbolicManifolds owns thin parts, algebraic and geometric limits.
- ResidualFinitenessAndSubgroupSeparability owns the separability of virtual fibre subgroups and
  Burns–Romanovskii; VirtualPropertiesOfThreeManifoldGroups assembles LERF and Corollary 9.4.

Not treated here: the ending lamination theorem and the classification theorem (Calegari–Gabai,
Theorem 0.6), the density theorem (Theorem 0.7), Simon's conjecture, the bottom of the spectrum `λ₀`
and Hausdorff dimension of limit sets, ergodicity of the geodesic flow (Canary's survey, Corollary
7.4), and pinched negative curvature.

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners.interior`, `EuclideanHalfSpace`, `𝓡∂`: interiors of compact manifolds with
  boundary (§§1.1, 7.5).
- `OnePoint`, `ConnectedComponents`: ends and the sphere `Ĉ` (§1.1, Conventions).
- `MulAction.orbitRel.Quotient` with the quotient topology: `N_Γ` (Conventions, §7.5).
- `Monoid.Coprod`, `Monoid.CoprodI`, `Subgroup.FG`, `Subgroup.relIndex`, `Subgroup.subgroupOf`,
  `MonoidHom.ker`, `Multiplicative ℤ`: free products, virtual fibre subgroups (§§1.3, 8.2, 10.3,
  10.4).
- `MeasureTheory.volume` on `ℂ`, `Besicovitch.ae_tendsto_measure_inter_div` (Lebesgue
  density): §§9.1, 9.3.

### From Tau Ceti

- `Subgroup.IsTorsionFreeKleinian`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Basic.lean`),
  `Subgroup.IsCofiniteKleinian`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Covolume.lean`): the hypotheses
  of §§7.5, 8.2–8.4, 10.3–10.4. Imported by `Suggested.lean`.
- `TauCeti.UpperHalfSpace ℂ` with the Möbius action and its proper discontinuity
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/UpperHalfSpace/Mobius/ProperAction.lean`).
- `OnePoint.instMulActionPSL` (`TauCeti/Topology/Compactification/OnePoint/ProjectiveLine.lean`) and
  `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`
  (`TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/FinTwo.lean`).
- `TauCeti.IsFiniteVolumeHyperbolic`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/FiniteVolume.lean`): the conclusion of
  GeometrizationAndItsConsequences §4.2 consumed in §10.3.
- `TauCeti.IsIncompressible`, `TauCeti.IsSphereBoundsBall`, `TauCeti.IsAtoroidal`: the vocabulary
  of §§1.3, 10.2, through CharacteristicSubmanifoldsOfThreeManifolds' conventions.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- `CoarseGeometryOfGroupsDictionary.limitSet`, through GeometricallyFiniteKleinianGroups'
  `limitSet`. Imported by `Suggested.lean`.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

- §1.4 (closed geodesics and loxodromics), §2.1 (limit set, domain of discontinuity), §2.3
  (elementary groups: torsion-free elementary groups are trivial, `ℤ` or `ℤ²`; `ℤ²` is
  parabolic), §2.4 (`Λ(K) = Λ(Γ)` for infinite normal `K`; density of loxodromic fixed
  pairs), §§3.1–3.3 (convex hull, convex core, closed geodesics in the core, thick part,
  cusps), §4.3 (equivalences of geometric finiteness, compact thick part of the core), §4.4 (finite
  covolume implies geometrically finite; geometrically finite with `Λ = Ĉ` implies finite
  covolume), §6.2 (Marden), §7.4 (measure of limit sets of geometrically finite groups), §10.3 (for
  surface subgroups of cocompact groups, geometrically finite is equivalent to quasi-Fuchsian).
  `Suggested.lean` copies `limitSet`, `IsConicalLimitPoint`, `IsBoundedParabolicPoint` and
  `IsGeometricallyFinite` verbatim.

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

- §2.4 (algebraic and geometric limits), used in §8.1; §6.1 (thin part of a complete hyperbolic
  3-manifold, Margulis tubes and cusps, tube radius growing as length shrinks), used in Layers 3–4.

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds

- §1.2 (barrier principle), §1.3 (mean-convex foliations), §1.4 (flaring extension), §7.4
  (incompressible surfaces in isotopy classes), §8.3 (Hass–Scott in mean-convex ambients, the form
  stated for Calegari–Gabai, Lemma 1.20), used in §5.2; §7.5 (limits under metric convergence, the
  input of Calegari–Gabai, Lemma 1.24), used in §5.3; §8.5 (area bounds), used in §3.1.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

- Conventions (atoroidal, anannular, acylindrical, homotopically atoroidal); §2.3 (homotopically
  atoroidal implies atoroidal), used in §10.2; §3.3 (the union lemma for acylindrical caps), used
  in §10.3; §§8.1–8.2 (excellent manifolds and Myers' theorem), used in §10.1.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §8.2 (Scott's compact core), used in §§1.3–1.4; §3.5 (closed hyperbolization) and §4.2
  (torus-ended, irreducible, atoroidal, not Seifert fibred implies finite-volume hyperbolic), used
  in §10.3; §§5.1–5.2 (doubles of acylindrical manifolds, totally geodesic boundary), used in §10.1.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- §3.3 (Selberg's lemma), used in §9.3; §5.2 and §8.2 are cited in the downstream description.

### From TauCetiRoadmap.CATZeroSpacesPartII

- §3.1 (CAT(κ) spaces), §6.3 (Cartan–Hadamard), §6.5 (Riemannian manifolds of curvature at most
  `κ`), used in §§3.1, 5.3.

### From TauCetiRoadmap.SuturedManifoldsAndTautFoliations and TauCetiRoadmap.GeometricTopologyPartII

- SuturedManifoldsAndTautFoliations §7.1 (singular and Gromov norms for empty or toral boundary) and
  GeometricTopologyPartII §11.1 (the Thurston norm), used in §7.1.

### From TauCetiRoadmap.GeometricTopology, KleinianGroups and other roadmaps on main

- GeometricTopology §1.3 (manifolds with boundary), §7.1 (hyperbolic manifolds), §7.3 (Margulis
  lemma, thick–thin), §8.1 (Dehn's lemma, loop theorem), §8.2 (prime decomposition), §8.3.1
  (Waldhausen, Stallings), §8.4 (Seifert fibred spaces).
- KleinianGroups §5.2 (quotient manifolds), §3.3 (torsion-free congruence subgroups), §4.4 (the
  covolume of `Γ(2 + i)`).
- FreeGroupsAndLimitGroups §4.11 (Grushko).
- TeichmullerGeometry §8.1 (measured laminations).
- SpecialFunctionsRankOneSymmetricSpaces §2.4 (Poisson integrals).
- DifferentialGeometry §12.5 (divergence theorem, Laplace–Beltrami).

## References

- D. Calegari and D. Gabai, *Shrinkwrapping and the taming of hyperbolic 3-manifolds*, J. Amer.
  Math. Soc. 19 (2006), 385–446; arXiv:math/0407161 (version 1.00, October 2005). Statement numbers
  of that version.
- I. Agol, *Tameness of hyperbolic 3-manifolds*, arXiv:math/0405568.
- R. D. Canary, *Marden's tameness conjecture: history and applications*, arXiv:1008.0118 (Theorem
  3.1, Theorems and Corollaries 7.1–7.4, the Covering Theorem and Corollary 8.1).
- R. D. Canary, *Ends of hyperbolic 3-manifolds*, J. Amer. Math. Soc. 6 (1993), 1–35 (cited as [Ca]
  by Calegari–Gabai; not consulted).
- R. D. Canary, *A covering theorem for hyperbolic 3-manifolds and its applications*, Topology 35
  (1996), 751–778 (not consulted; the statement used is that of the survey).
- F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. 124 (1986), 71–158
  (not consulted; cited through Calegari–Gabai).
- W. P. Thurston, *The geometry and topology of three-manifolds*, Princeton lecture notes, chapters
  8–9 (not consulted for numbered statements).
- G. P. Scott, *Compact submanifolds of 3-manifolds*, J. London Math. Soc. (2) 7 (1973), 246–250.
- D. McCullough, *Compact submanifolds of 3-manifolds with boundary*, Quart. J. Math. Oxford 37
  (1986), 299–307 (cited as [Mc] by Calegari–Gabai).
- T. W. Tucker, *Non-compact 3-manifolds and the missing-boundary problem*, Topology 13 (1974),
  267–273.
- M. Brin and T. L. Thickstun, *3-manifolds which are end 1-movable*, Mem. Amer. Math. Soc. 411
  (1989) (cited as [BT1, BT2] by Calegari–Gabai).
- D. Gabai, *Foliations and the topology of 3-manifolds*, J. Differential Geom. 18 (1983), 445–503
  (cited as [G1] by Calegari–Gabai).
- R. Myers, *Excellent 1-manifolds in compact 3-manifolds*, Topology Appl. 49 (1993), 115–127.
- T. Soma, *Existence of least area planes in hyperbolic 3-space with co-compact metrics*, Topology
  45 (2006) (cited by Calegari–Gabai, Remark 1.36).
- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. Manning,
  Doc. Math. 18 (2013), 1045–1087 (Theorem 9.2, Corollary 9.4).
