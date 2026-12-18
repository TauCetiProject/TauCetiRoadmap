# Roadmap: hyperbolization of Haken manifolds

**Summary.** Prove Thurston's hyperbolization theorem for Haken manifolds by Thurston's own route,
Kleinian deformation theory along a Haken hierarchy, as written out by Morgan, Otal, Kapovich and
McMullen. The roadmap builds the theory this proof needs and that a graduate course on it would
cover: Teichmüller spaces of finite-type surfaces and 2-orbifolds with the Teichmüller metric and
quadratic differentials; measured laminations, Thurston's compactification and the Nielsen–Thurston
classification; real trees, their length functions, the Morgan–Shalen compactification and Skora's
theorem; deformation spaces of pared manifolds, the Ahlfors–Bers–Marden–Sullivan parametrization,
combination along quasi-Fuchsian subgroups and the skinning map; Thurston's compactness theorem for
acylindrical manifolds and the bounded image theorem; the double limit theorem and Sullivan's
rigidity theorem; McMullen's contraction theorem for the skinning map; Thurston's gluing theorem;
right-angled reflection orbifolds and Thurston's orbifold trick; and the induction over a
hierarchy. The headlines are:

- **Closed Haken manifolds** (§11.3). A closed connected orientable Haken 3-manifold that is
  atoroidal and not Seifert fibred carries a hyperbolic metric, unique up to isometry; equivalently,
  a closed orientable Haken 3-manifold is hyperbolic exactly when its fundamental group contains no
  `ℤ²`.
- **Torus boundary** (§11.4). The interior of a compact connected orientable irreducible
  3-manifold with nonempty boundary a union of tori, atoroidal and not Seifert fibred, carries a
  complete hyperbolic metric of finite volume (Thurston, Bull. Amer. Math. Soc. 6 (1982), Theorem
  2.6, Haken case).
- **Pared manifolds** (§11.2). For every pared manifold `(M, P)` with `M` Haken and `π₁M` not
  virtually abelian there is a geometrically finite Kleinian group `Γ` with `π₁(M) ≅ Γ`, whose
  parabolic subgroups are exactly the conjugates of the subgroups of the components of `P` and
  whose Kleinian manifold is `M` with `P` removed (Thurston; Morgan, *On Thurston's uniformization
  theorem for three-dimensional manifolds*).
- **Totally geodesic boundary** (§11.5). If `(M, P)` is pared acylindrical in Thurston's sense (no
  essential singular cylinder with boundary in `∂M ∖ P`) with `∂M ∖ P` nonempty, then `M ∖ P`
  carries a complete hyperbolic metric of finite volume with totally geodesic boundary `∂M ∖ P`,
  unique up to isometry.
- **Mapping tori** (§7.4). The interior of a compact orientable 3-manifold fibring over the circle
  with pseudo-Anosov monodromy carries a complete hyperbolic metric of finite volume (Thurston,
  *Hyperbolic structures on 3-manifolds II*, Theorem 0.1).
- **The skinning theorems** (§§6.3, 8.3). The skinning map of an acylindrical manifold has bounded
  image (Thurston), and it is a uniform contraction of the Teichmüller metric (McMullen, *Iteration
  on Teichmüller space*, Theorem 1.2), with Thurston's fixed-point theorem as consequence.
- **Thurston's compactness theorem** (§6.2). For `(M, P)` pared acylindrical, `AH(M, P)` is compact.
- **The double limit theorem** (§7.1). Quasi-Fuchsian groups whose two conformal structures tend to
  a binding pair of laminations have an algebraically convergent subsequence.

GeometrizationAndItsConsequences proves the closed and torus-boundary statements for all
irreducible manifolds, Haken or not, through Ricci flow, and owns those general statements. This
roadmap gives the independent classical proof in the Haken case. It states its headlines in the
same form as GeometrizationAndItsConsequences §§3.5, 4.2 and 5.3 and uses no result of that
roadmap that depends on Ricci flow: it consumes only §1.3 (torus-ended manifolds) and §5.1
(doubles of acylindrical manifolds), which are topological. Nothing on the path to Agol's virtual
Haken theorem or to the Calegari–Freedman–Walker positivity theorem rests on this roadmap; it is
in Tau Ceti because Thurston's proof is a central piece of mathematics in its own right.

In Tau Ceti it builds on GeometricallyFiniteKleinianGroups (limit sets, geometric finiteness,
Klein–Maskit combination, quasiconformal deformations, quasi-Fuchsian groups),
GeometricConvergenceOfHyperbolicManifolds (`AH(G)` and the Jørgensen–Chuckrow theorem),
TamenessAndTheCoveringTheorem (pleated surfaces, ends, the covering theorem and strongly parabolic
manifolds), CharacteristicSubmanifoldsOfThreeManifolds (boundary patterns, pared manifolds, the
torus theorem and Waldhausen's isotopy theorem), GeometricTopologyPartII (character varieties
and essential surfaces dual to actions on trees), FreeGroupsAndLimitGroups (real trees),
TeichmullerGeometry (Teichmüller spaces of closed surfaces) and GeometricTopology (hierarchies,
Mostow and Mostow–Prasad rigidity, Waldhausen's theorem).

## How to read the build

Layers 1–2 are surface theory: Teichmüller spaces and measured laminations of finite-type
surfaces and 2-orbifolds, Thurston's compactification and the classification of surface
homeomorphisms. Layers 3–4 are real trees: length functions, small actions, the Bestvina–Feighn
splitting theorem, the Morgan–Shalen compactification of representation spaces and Skora's
theorem identifying small actions of surface groups with measured laminations. Layer 5 sets up
the deformation spaces of pared manifolds and 3-orbifolds, the Ahlfors–Bers–Marden–Sullivan
theorem, the combination theorem along quasi-Fuchsian subgroups and the skinning map. Layer 6
proves Thurston's compactness theorem by real trees and deduces the bounded image theorem.
Layer 7 proves the double limit theorem by Otal's real-tree argument, Sullivan's rigidity theorem
and the hyperbolization of mapping tori. Layer 8 proves McMullen's contraction theorem. Layer 9 is
the gluing theorem. Layer 10 sets up right-angled reflection orbifolds of patterned manifolds and
their Davis covers, Andreev's theorem, the lemmas for cutting, refining free faces and unmirroring,
and Thurston's orbifold trick, which turns gluing along subsurfaces into gluing along whole boundary
components. Layer 11 runs the induction over a hierarchy and proves the headlines.

## Conventions

1. **Manifolds.** Manifolds are smooth, Hausdorff and second countable; compact 3-manifolds may
   have boundary. Every 3-manifold is orientable. Topological, PL and smooth 3-manifolds are
   interchangeable by GeometricTopology §11.2 (Moise, and uniqueness of smoothings in dimension
   three); a hyperbolic metric found on a manifold homeomorphic to `M` is transported to a metric
   for the given smooth structure of `M` through it.
2. **Irreducible, Haken, atoroidal.** Irreducible is Tau Ceti's `TauCeti.IsSphereBoundsBall`.
   Incompressible and essential surfaces, boundary patterns and their admissible surfaces, and
   anannular and acylindrical manifolds are those of CharacteristicSubmanifoldsOfThreeManifolds
   (Conventions and §§1.1–1.4). A compact irreducible 3-manifold is *Haken* when it contains a
   properly embedded two-sided incompressible surface other than a sphere or a disc
   (GeometricTopology §8.3, Tau Ceti's `TauCeti.IsHakenSurfaceEmbedding`); for closed manifolds this
   is `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` together with an orientation. A
   compact irreducible 3-manifold with nonempty boundary that is not a ball is Haken
   (GeometricTopology §8.3: its first homology is infinite). *Atoroidal* is Tau Ceti's `TauCeti.IsAtoroidal` (embedded
   tori), as in GeometrizationAndItsConsequences, Convention 4.
3. **Pared manifolds.** A *pared manifold* `(M, P)` is that of
   CharacteristicSubmanifoldsOfThreeManifolds §1.5 (Thurston, *Hyperbolic structures on 3-manifolds I*, §7, conditions (a)–(d); McMullen,
   *Iteration on Teichmüller space*, §3.1): `M` compact, orientable and irreducible, `P ⊆ ∂M` a
   union of incompressible annuli and tori containing every torus component of `∂M`, every
   noncyclic abelian subgroup of `π₁M` conjugate into the group of a torus of `P`, and every
   `π₁`-injective map of a cylinder `(S¹ × [0, 1], S¹ × {0, 1}) → (M, P)` homotopic relative to
   its boundary into `P`. Write `∂₀M = ∂M ∖ int P`. *Pared acylindrical* is Thurston's definition
   (*loc. cit.*, §7), fixed for the whole roadmap: `∂₀M` is incompressible and every `π₁`-injective
   map of a cylinder `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂₀M)` is homotopic relative to its boundary
   into `∂M`. It quantifies over maps, not embeddings, and differs from the embedded-annulus
   wording of CharacteristicSubmanifoldsOfThreeManifolds §1.5: for `P₀` a pair of pants, every
   simple closed curve of `P₀` is peripheral, so `(P₀ × [0, 1], ∂P₀ × [0, 1])` has no essential
   embedded annulus with boundary in `∂₀M`, but the cylinder over a figure-eight curve of `P₀` is
   essential, and the pair is not pared acylindrical. The *complete pattern* of `(M, P)` has as
   members the components of `P` and of `∂₀M`.
4. **Kleinian groups.** A *Kleinian group* is a discrete subgroup of `PSL(2, ℂ)`, acting on
   `ℍ³ ∪ Ĉ`; limit sets `Λ`, domains of discontinuity `Ω`, conical and bounded parabolic points,
   geometric finiteness, elementary groups and quasi-Fuchsian groups are those of
   GeometricallyFiniteKleinianGroups (§§2.1, 2.3, 4.1–4.3, 10.1). An *extended Kleinian group* is a
   discrete subgroup of the group of Möbius and anti-Möbius transformations of `Ĉ`; it acts on `ℍ³`
   by isometries, not all orientation preserving, and its orientation-preserving subgroup of index
   at most two is Kleinian. The notions above for an extended group mean those of that subgroup.
   For a Kleinian group `Γ`, the *Kleinian manifold* is `(ℍ³ ∪ Ω(Γ))/Γ`
   (GeometricallyFiniteKleinianGroups §6.1).
5. **Representation spaces.** `RepSpace G`, the set `D(G)` of discrete faithful representations and
   `AH(G)` are those of GeometricConvergenceOfHyperbolicManifolds §§2.1–2.3, with the algebraic
   topology (conjugacy classes, convergence of generators). For `g ∈ PSL(2, ℂ)`, `ℓ(g) ≥ 0` is its
   translation length in `ℍ³` (GeometricallyFiniteKleinianGroups §1.4), and for a representation
   `ρ` of `G`, `ℓ_ρ : G → [0, ∞)` is `g ↦ ℓ(ρ(g))`.
6. **Surfaces.** A *finite-type surface* is a connected orientable surface `S` homeomorphic to a
   closed surface of genus `g` minus `n` points, with `χ(S) = 2 − 2g − n < 0`; equivalently, the
   interior of a compact surface `S̄` with `n` boundary circles. A disconnected surface is of finite
   type when each component is. Curves on `S` are essential (not null-homotopic and not homotopic
   into a puncture) unless said otherwise. `S̄` also denotes `S` with the opposite orientation where
   no compact surface is meant; the context fixes which.
7. **Teichmüller spaces.** `Teich(S)` is the space of marked complete finite-area hyperbolic
   structures on a finite-type `S`, equivalently marked Riemann surfaces of finite type (§1.1); for
   closed `S` it is the space of TeichmullerGeometry Layers 1–2. For disconnected `S` it is the
   product over the components. `d_T` is the Teichmüller metric (§1.2).
8. **Laminations.** `ML(S)` is the space of compactly supported measured geodesic laminations,
   `PML(S)` its projectivization, `i(·, ·)` the intersection pairing and `ℓ_X(μ)` the hyperbolic
   length of `μ` in `X ∈ Teich(S)` (§2.1); for closed `S` these are those of
   TeichmullerGeometry §8.1.
9. **Real trees.** A *real tree* is an `ℝ`-tree, the case `Λ = ℝ` of
   FreeGroupsAndLimitGroups §9.2. A group acts on a real tree by isometries. An action is *trivial* when it has a global
   fixed point, *minimal* when no proper subtree is invariant, and *small* when the stabilizer of
   every nondegenerate arc contains no free group of rank two. The *length function* of an action
   on a real tree `T` is `ℓ_T(g) = inf_{x ∈ T} d(x, gx)`.
10. **Orbifolds.** A 2-orbifold or 3-orbifold is a space locally modelled on quotients of `ℝⁿ` or
    of a half-space by finite groups, with the orbifold Euler characteristic of Thurston's
    notes, §13.3, for 2-orbifolds (Proposition 13.3.4 for its multiplicativity under coverings). The
    3-orbifolds used are the right-angled reflection orbifolds of §10.1, whose local groups are
    generated by reflections in at most three pairwise orthogonal planes, and their quotients of
    `ℍ³` by extended Kleinian groups. A 2-orbifold is *hyperbolic*, *Euclidean* or *spherical*
    according to the sign of its Euler characteristic, `< 0`, `= 0`, `> 0`, for good 2-orbifolds of
    finite type (Thurston's notes, Theorem 13.3.6, closed case).
11. **Hyperbolic structures.** Hyperbolic and finite-volume hyperbolic are Tau Ceti's
    `TauCeti.IsHyperbolic` and `TauCeti.IsFiniteVolumeHyperbolic`. A *hyperbolic structure with
    totally geodesic boundary* on a compact `M` (or on `M ∖ P`) is a smooth metric of constant
    curvature `−1`, complete on `M ∖ P`, locally modelled on a closed half-space of `ℍ³` bounded by
    a plane. Torus-ended manifolds and their compact cores are those of
    GeometrizationAndItsConsequences §1.3 (`HasTorusEnds` in `Suggested.lean`).

## Layer 1: Teichmüller spaces of finite-type surfaces and 2-orbifolds

### 1.1 Teichmüller spaces of finite-type surfaces

Extend TeichmullerGeometry Layers 1–2 and 7.1–7.3 from closed surfaces of genus at least two to
finite-type surfaces `S` of genus `g` with `n` punctures. Define `Teich(S)` as marked complete
hyperbolic metrics of finite area on `S` up to isotopy, equivalently (uniformization of punctured
Riemann surfaces, extending TeichmullerGeometry §4.5 by the same route) marked Riemann surfaces of
finite type, each puncture a cusp. Prove, by the routes of TeichmullerGeometry §§7.1–7.3 with pants
decompositions into `2g − 2 + n` pairs of pants whose cuffs include no puncture: the
Fenchel–Nielsen coordinates `Teich(S) ≅ ℝ_{>0}^{3g−3+n} × ℝ^{3g−3+n}` are a homeomorphism;
the mapping class group `Mod(S)` of isotopy classes of orientation-preserving homeomorphisms acts
properly discontinuously; and for a finite filling family of curves the marked length map is
proper.

**Checks.**
- *Thrice-punctured sphere.* `g = 0, n = 3`: `3g − 3 + n = 0`, and `Teich(S)` is a point, the
  unique complete finite-area hyperbolic structure on the thrice-punctured sphere.
- *Once-punctured torus.* `g = 1, n = 1`: `Teich(S)` is the upper half-plane, with `Mod(S) = SL(2, ℤ)`
  acting by Möbius transformations.
- *Nonnegative Euler characteristic is excluded.* The torus, the annulus and the once-punctured
  plane carry no complete finite-area hyperbolic metric; Convention 6 requires `χ(S) < 0`.

*Needs:* TeichmullerGeometry §§3.3, 4.5, 7.1–7.3.

### 1.2 Quadratic differentials, extremal maps and the Teichmüller metric

For a finite-type Riemann surface `X`, let `Q(X)` be the space of holomorphic quadratic differentials
`q` with `‖q‖ = ∫_X |q| < ∞`, which are those with at most simple poles at the punctures; it has
complex dimension `3g − 3 + n`. Let `M(X)` be the space of Beltrami differentials, `L^∞` sections
`μ` of `K̄ ⊗ K⁻¹`. Prove: the tangent space `T_X Teich(S)` is `M(X)/Q(X)^⊥` for the pairing
`⟨μ, q⟩ = ∫_X μ q`; the *Teichmüller norm* `‖[μ]‖_T = sup {|⟨μ, q⟩| : ‖q‖ = 1}` is the
infinitesimal form of the Teichmüller metric `d_T(X, Y) = ½ inf log K(f)` over quasiconformal maps
in the marked class (TeichmullerGeometry §7.4 for quasiconformal maps), so `d_T` is the path metric
of this Finsler norm, and the cotangent space at `X` is `Q(X)` with the `L¹` norm (Gardiner,
*Teichmüller theory and quadratic differentials*). Prove Teichmüller's existence and uniqueness
theorem for finite-type surfaces, by the route of TeichmullerGeometry §7.5 (Hamilton–Krushkal and
Reich–Strebel inequalities for integrable `q`), and deduce: `d_T` is a complete metric inducing the
topology of §1.1, `Mod(S)` acts by isometries, Teichmüller geodesics exist and are unique, and
Wolpert's inequality `ℓ_γ(Y) ≤ e^{2 d_T(X, Y)} ℓ_γ(X)` holds for every curve `γ`. Prove that
`Teich(S)` is a complex manifold of dimension `3g − 3 + n` with this cotangent space
(TeichmullerGeometry §§2.1–2.4, with `Q(X)` in place of the differentials of closed surfaces), on
which orientation-reversing homeomorphisms act antiholomorphically, through `X ↦ X̄`.

**Checks.**
- *Once-punctured torus.* `Q(X)` is one-dimensional, spanned by `dz²` on `ℂ/Λ`, which has a pole
  of order zero at the puncture; `d_T` on the upper half-plane is the hyperbolic metric of
  curvature `−4`.
- *Integrability.* `dz²/z²` near a puncture `z = 0` has `∫ |dz|²/|z|² = ∞`; double poles are
  excluded, which is why `dim Q(X) = 3g − 3 + n` rather than `3g − 3 + 2n`.
- *Wolpert's inequality is sharp in the exponent.* `d_T` is half the logarithm of the dilatation,
  and a `K`-quasiconformal stretch of an annulus multiplies the length of its core in the
  hyperbolic metric by at most `K`; with `K = e^{2d}` this is the stated bound.

*Needs:* §1.1; TeichmullerGeometry §§2.1–2.4, 7.4, 7.5.

### 1.3 Moduli space and Mumford's compactness criterion

Prove the collar lemma for complete finite-area hyperbolic surfaces: a simple closed geodesic of
length `ℓ` has an embedded collar of width `arcsinh(1/sinh(ℓ/2))`, disjoint collars for disjoint
geodesics, and cusps have disjoint embedded horoball neighbourhoods of area `2`. Deduce
**Mumford's compactness criterion**: for `ε > 0`, the set of `X ∈ Teich(S)` whose shortest closed
geodesic has length at least `ε` is `Mod(S)`-cocompact, so its image in the moduli space
`Teich(S)/Mod(S)` is compact. Route: a pants decomposition of length at most a Bers constant
(Buser, *Geometry and spectra of compact Riemann surfaces*), the collar lemma, and §1.1's
Fenchel–Nielsen coordinates with twists reduced modulo the Dehn twists.

**Checks.**
- *Pinching.* Along a path that shrinks one cuff length to `0`, the systole tends to `0` and the
  image in moduli space leaves every compact set.
- *Twisting stays in a compact set of moduli space.* Dehn twists along a curve move `X` to infinity
  in `Teich(S)` while fixing its image in moduli space.

*Needs:* §1.1; TeichmullerGeometry §§3.3, 7.1.

### 1.4 Teichmüller spaces of 2-orbifolds

A *finite-type hyperbolic 2-orbifold* `O` is a 2-orbifold with finitely many cone points, corner
reflectors, mirror boundary circles and arcs and punctures, with negative Euler characteristic.
Prove that `O` is good and has a finite regular orbifold cover by a finite-type surface `S`, with
deck group `G` acting on `S` by homeomorphisms, possibly orientation reversing (for closed `O`,
Thurston's notes, Theorem 13.3.6; in general from a Fuchsian or extended Fuchsian group
uniformizing `O`, by Selberg's lemma, ResidualFinitenessAndSubgroupSeparability §3.3). Define
`Teich(O) = Teich(S)^G`, the fixed locus of `G` (orientation-reversing elements acting
antiholomorphically, §1.1). Prove: `Teich(O)` is independent of the choice of `S` up to canonical
homeomorphism; it is a closed, contractible, real-analytic submanifold of `Teich(S)` (a complex
submanifold when `G` preserves orientation), of the dimension of TeichmullerGeometry §8.4 for
closed `S`; it is the space of marked hyperbolic structures on `O`; and the restriction of `d_T` to
`Teich(O)` is the intrinsic Teichmüller metric of `O`, because the extremal map between two
`G`-invariant points is `G`-equivariant by uniqueness (§1.2). The cotangent space of `Teich(O)` at
`X` is the space `Q(X)^G` of `G`-invariant integrable quadratic differentials, with the `L¹` norm.

**Checks.**
- *Right-angled pentagons.* The disc with five corner reflectors of angle `π/2` has Euler
  characteristic `1 − 5/4 = −1/4 < 0`; its Teichmüller space is the space of right-angled
  hyperbolic pentagons, of real dimension two.
- *The square is Euclidean.* The disc with four corner reflectors of angle `π/2` has Euler
  characteristic `0` and no hyperbolic structure; it is excluded.
- *Triangle orbifolds are rigid.* `S²(2, 3, 7)` has `Teich` a point: a hyperbolic triangle is
  determined by its angles.

*Needs:* §§1.1, 1.2; TeichmullerGeometry §8.4; ResidualFinitenessAndSubgroupSeparability §3.3.

### Dependencies

TeichmullerGeometry §§2.1–2.4, 3.3, 4.5, 7.1–7.5, 8.4;
ResidualFinitenessAndSubgroupSeparability §3.3.

## Layer 2: measured laminations and the classification of surface homeomorphisms

### 2.1 Measured laminations on finite-type surfaces

Extend TeichmullerGeometry §8.1 (closed surfaces) to finite-type `S`: compactly supported measured
geodesic laminations `ML(S)`, with the weak topology of transverse measures; the intersection
pairing `i : ML(S) × ML(S) → [0, ∞)`, continuous, symmetric, homogeneous in each variable and
extending the geometric intersection number of curves; density of weighted simple closed curves;
the length `ℓ : Teich(S) × ML(S) → [0, ∞)`, continuous and homogeneous of degree one in the second
variable, positive on `ML(S) ∖ 0`. Prove that `ML(S)` is homeomorphic to `ℝ^{6g−6+2n}` and
`PML(S) = (ML(S) ∖ 0)/ℝ_{>0}` to the sphere `S^{6g−7+2n}`, by train-track or Dehn–Thurston
coordinates relative to a pants decomposition (Fathi–Laudenbach–Poénaru, *Travaux de Thurston
sur les surfaces*; Penner–Harer, *Combinatorics of train tracks*), and that every measured
lamination is a finite union of minimal sublaminations.

**Checks.**
- *Four-punctured sphere.* `ML(S) ≅ ℝ²/{±1}`, a plane, and `PML(S)` is a circle, the points of
  rational slope being the simple closed curves.
- *Thrice-punctured sphere.* `ML(S) = {0}`: every simple closed curve on it is peripheral.
- *Compact support.* A geodesic spiralling into a cusp is not compactly supported and carries no
  transverse measure of the kind counted; lengths of such leaves are infinite.

*Needs:* §1.1; TeichmullerGeometry §8.1.

### 2.2 Thurston's compactification

Prove **Thurston's compactification theorem** (Thurston, *Hyperbolic structures on 3-manifolds II*,
eprint math/9801045, Theorem 2.2; Fathi–Laudenbach–Poénaru): `Teich(S) ∪ PML(S)` has a natural
topology homeomorphic to a closed ball of dimension `6g − 6 + 2n` with boundary sphere `PML(S)`, on
which `Mod(S)` acts continuously; a sequence `X_i ∈ Teich(S)` converges to `[μ] ∈ PML(S)` exactly
when there are `μ_i ∈ ML(S)`, tending to infinity and converging projectively to `μ`, with
`ℓ_{X_i}(ν)/i(μ_i, ν) → 1` for every `ν` with `i(ν, μ) ≠ 0`; then `ℓ_{X_i}(μ_i)` stays bounded.
Route: the embedding `X ↦ [ℓ_X(γ)]_γ` of `Teich(S)` in the projective space of functions on
simple closed curves and its closure, following Fathi–Laudenbach–Poénaru.

**Checks.**
- *Dehn twists.* For the Dehn twist `τ_γ` and any `X`, `τ_γⁿ(X) → [γ]` as `n → ±∞`. The weighted
  copies `c_n γ` with `c_n → ∞` do not witness this: `ℓ_{τ_γⁿ X}(c_n γ) = c_n ℓ_X(γ) → ∞`. The
  witnesses are a constant multiple `μ_n = c τ_γⁿ(β)` of the twisted images of a curve `β` crossing
  `γ`, with `τ_γⁿ` acting on curves as on `X`: they tend to infinity and to `[γ]` projectively, and
  `ℓ_{τ_γⁿ X}(μ_n) = c ℓ_X(β)` is constant (Thurston, after Theorem 2.2).
- *Dimension.* For the once-punctured torus the compactification is the closed disc, the upper
  half-plane with its circle at infinity, and `PML` is `ℝ ∪ {∞}`, slopes.

*Needs:* §§1.1, 2.1.

### 2.3 Binding pairs

A pair `(μ, ν)` of measured laminations is *binding* when `i(λ, μ) + i(λ, ν) > 0` for every
`λ ∈ ML(S) ∖ 0`. Prove Thurston's characterization (*Hyperbolic structures on 3-manifolds II*,
Proposition 2.3): `(μ, ν)` binds exactly when they have no common leaf and each complementary region
of `μ ∪ ν` is a compact polygon, a polygon with one ideal vertex tending to a cusp, or a punctured
polygon around a cusp. Prove **binding confinement** (Proposition 2.4): for a binding pair and
`C > 0`, `{X ∈ Teich(S) : ℓ_X(μ) ≤ C, ℓ_X(ν) ≤ C}` is compact. Route: Thurston's, from §2.2.

**Checks.**
- *Filling pairs of curves.* Two simple closed curves `α, β` that fill `S` (complementary regions
  discs or once-punctured discs) bind.
- *Disjoint curves never bind.* `α` and `β` disjoint leave the curve `α` with `i(α, α) + i(α, β) = 0`.

*Needs:* §§2.1, 2.2.

### 2.4 The Nielsen–Thurston classification

Prove **the classification of surface homeomorphisms** (Thurston, *Hyperbolic structures on
3-manifolds II*, Theorem 2.5; Fathi–Laudenbach–Poénaru): every homeomorphism of a finite-type `S` is
isotopic to one that is periodic, or reducible (preserving a finite family of disjoint essential
simple closed curves), or *pseudo-Anosov*: neither, preserving a unique pair of projective classes
`[μ_s], [μ_u] ∈ PML(S)`, which bind, with `φ(μ_u) = λ μ_u` and `φ(μ_s) = λ⁻¹ μ_s` for some
`λ > 1`, and `φⁿ(X) → [μ_s]`, `φ⁻ⁿ(X) → [μ_u]` as `n → ∞` for every `X ∈ Teich(S)`. Route: Brouwer's
fixed point theorem for the action on the ball of §2.2 and the analysis of a fixed point on the
boundary (Fathi–Laudenbach–Poénaru), or Bers' extremal-problem proof via §1.2 (Bers, *An extremal
problem for quasiconformal mappings and a theorem by Thurston*, Acta Math. 141 (1978)).

**Checks.**
- *Torus monodromy.* For the once-punctured torus, the class of `(2 1; 1 1) ∈ SL(2, ℤ)` is
  pseudo-Anosov, with `λ = (3 + √5)/2` and `[μ_s], [μ_u]` the irrational slopes of its eigenlines.
- *Dehn twists are reducible.* `τ_γ` preserves `γ`; it is neither periodic nor pseudo-Anosov.
- *The pair binds.* If `[μ_s], [μ_u]` did not bind, some `λ'` with zero intersection with both would
  have `φⁿ(λ')` of bounded intersection with a filling family, so `φ` would preserve a finite set of
  curves and be reducible.

*Needs:* §§1.2, 2.2, 2.3.

### 2.5 Mapping tori

For a homeomorphism `φ` of a compact orientable surface `S̄` with `χ(S̄) < 0`, the mapping torus
`M_φ` is `S̄ × [0, 1]` with `(x, 1) ~ (φ(x), 0)`. Prove Thurston's description of non-pseudo-Anosov
mapping tori (*Hyperbolic structures on 3-manifolds II*, Proposition 2.6): `φ` is isotopic to a
periodic homeomorphism exactly when `M_φ` is Seifert fibred (its interior carries a complete
finite-volume `ℍ² × ℝ` structure); `φ` is isotopic to a reducible homeomorphism exactly when `M_φ`
contains an embedded incompressible torus not isotopic into `∂M_φ`. Deduce that `M_φ` is
irreducible, Haken, with boundary a union of tori, and is atoroidal and not Seifert fibred exactly
when `φ` is pseudo-Anosov. For the Seifert direction use GeometricTopology §8.4 in place of the
transversely hyperbolic foliations cited by Thurston: a Seifert fibration of `M_φ` makes the fibre
horizontal, so `φ` is isotopic to a deck transformation of a branched covering of the base
orbifold.

**Checks.**
- *Periodic monodromy.* For `φ` of finite order `m`, `M_φ` is Seifert fibred over `S̄/⟨φ⟩` with
  regular fibre of length `m` times the base circle, and it is atoroidal when `S̄/⟨φ⟩` is a sphere
  with three cone points: atoroidal and Seifert, excluded from the hyperbolic case.
- *Reducing curve.* If `φ` preserves a curve `γ`, the torus swept out by `γ` (or by `γ ∪ φ(γ)`
  dragged around until it closes) is incompressible.

*Needs:* §2.4; GeometricTopology §§8.3, 8.4.

### Dependencies

Layer 1; TeichmullerGeometry §8.1; GeometricTopology §§8.3, 8.4.

## Layer 3: real trees and the Morgan–Shalen compactification

### 3.1 Real trees and length functions

On real trees (Convention 9, from FreeGroupsAndLimitGroups §9.2 with `Λ = ℝ`), prove: every isometry
`g` is elliptic (fixes a point) or hyperbolic (has an invariant axis on which it translates by
`ℓ_T(g) > 0`), since an isometry of a real tree whose square fixes a point fixes the midpoint of
that point and its image; `ℓ_T(g) = 0` exactly when `g` is elliptic; a group acting with every
element elliptic and finitely generated has a global fixed point (Serre's lemma for real trees);
a nontrivial action of a finitely generated group has a unique minimal invariant subtree, the union
of the axes. An action is *abelian* when `ℓ_T = |φ|` for a homomorphism `φ : G → ℝ`, and
*irreducible* when it is neither trivial nor abelian nor fixes an end. Prove the theorems of
Culler–Morgan (*Group actions on R-trees*, Proc. London Math. Soc. (3) 55 (1987)): two minimal
irreducible actions of a group with the same length function are equivariantly isometric; and for a
finitely generated `G`, the space of projective classes of length functions of nontrivial actions
on real trees is compact in the projective space `P([0, ∞)^G)`.

**Checks.**
- *Lines.* `ℤ` acting on `ℝ` by translation by `1` has `ℓ(n) = |n|`; this action is abelian, and
  `ℤ` acting on the real tree obtained by attaching a ray at every integer has the same length
  function with a larger tree: minimality and irreducibility are both needed for uniqueness.
- *The zero function.* A trivial action has `ℓ_T = 0`, which has no projective class; the
  compactness statement is about nontrivial actions.
- *Simplicial trees.* For a Bass–Serre tree with unit edge lengths, `ℓ_T(g)` is the combinatorial
  translation length, an integer (FreeGroupsAndLimitGroups §9.2 identifies `ℤ`-trees with simplicial
  trees).

*Needs:* FreeGroupsAndLimitGroups §§9.2, 9.3.

### 3.2 Small actions and the Bestvina–Feighn splitting theorem

An action on a real tree is *stable* when every nondegenerate arc contains a nondegenerate subarc
all of whose nondegenerate subarcs have the same stabilizer. Prove that an action whose arc
stabilizers satisfy the ascending chain condition is stable, so a small action whose arc stabilizers
are finitely generated abelian is stable. Prove the **Bestvina–Feighn splitting theorem**
(Bestvina–Feighn, *Stable actions of groups on real trees*, Invent. Math. 121 (1995); Rips): if a
finitely presented group `G` has a nontrivial stable action on a real tree `T`, then either `G`
splits, as an amalgamated product or HNN extension, over a subgroup that is an extension of the
stabilizer of a nondegenerate arc by a cyclic group, or `T` is a line and `G` splits over an
extension of the kernel of the action by a finitely generated free abelian group. Prove the
relative form: finitely many finitely generated subgroups of `G` that fix points of
`T` can be taken elliptic in the splitting. Route: the Rips machine on a band complex resolving the
action (Bestvina–Feighn's moves and the decomposition into simplicial, surface, toral and thin
components); for the relative form, build the resolving band complex from a presentation of `G`
relative to the given subgroups, each attached as a vertex space mapped to a point it fixes in `T`,
so that every band move keeps the subgroups in vertex spaces and the resulting splitting has them
elliptic. Bestvina–Feighn state only the absolute form; relative splitting theorems for actions of
finitely generated groups on real trees are treated by Guirardel, *Actions of finitely generated
groups on R-trees*, Ann. Inst. Fourier 58 (2008).

**Checks.**
- *Simplicial actions.* A minimal action on a simplicial tree without inversions is stable and
  gives the splitting of Bass–Serre theory directly, with the edge stabilizer as amalgamating
  subgroup and cyclic extension trivial.
- *The line case is needed.* `ℤ³` acting freely on `ℝ` through an injective homomorphism
  `ℤ³ → ℝ` is a stable action with trivial arc stabilizers, but `ℤ³` splits over no cyclic or
  trivial subgroup; it falls under the second alternative, `T` a line and the splitting over `ℤ²`,
  an extension of the trivial kernel by a free abelian group.
- *Free actions of surface groups.* A closed surface group acting freely on the dual tree of a
  minimal filling lamination splits over `ℤ` along any simple closed curve, consistently with the
  first alternative.

*Needs:* §3.1; FreeGroupsAndLimitGroups §§9.2, 9.3, 4.6.

### 3.3 The Morgan–Shalen compactification

For a finitely generated group `G` and a sequence `ρ_n ∈ RepSpace G` of representations without
global fixed point in `ℍ³ ∪ Ĉ`, let `ε_n = 1 / inf_{x ∈ ℍ³} max_{s ∈ F} d(x, ρ_n(s) x)` for a finite
generating set `F`. Prove (Morgan–Shalen, *Valuations, trees, and degenerations of hyperbolic
structures I*, Ann. of Math. 120 (1984), with Bestvina, *Degenerations of the hyperbolic space*,
Duke Math. J. 56 (1988), and Paulin, *Topologie de Gromov équivariante, structures hyperboliques et
arbres réels*, Invent. Math. 94 (1988)): if `ε_n → 0`, a subsequence of the rescaled spaces
`(ℍ³, ε_n d)` with the actions `ρ_n` and minimizing base points converges in Paulin's equivariant
Gromov–Hausdorff topology to a nontrivial action of `G` on a real tree `T`, with `ε_n ℓ_{ρ_n} → ℓ_T`
pointwise. The *Morgan–Shalen compactification* of the character variety `X(G)` of
GeometricTopologyPartII §2.1 adds the projective classes of these length functions, the
projectivized translation-length map `[ℓ_ρ]` being continuous to `P([0, ∞)^G)`; compactness of the
union follows from §3.1. Prove that if every `ρ_n` is discrete and faithful, the limit action is
small: an element fixing a nondegenerate arc of `T` moves points of the rescaled ℍ³ far less than
the arc length, and two such elements generate, for large `n`, a group lying in a Margulis region,
hence virtually abelian (GeometricConvergenceOfHyperbolicManifolds §6.1, the Margulis lemma); for
torsion-free `G` arc stabilizers are abelian.

**Checks.**
- *Bounded sequences.* If `ε_n` stays bounded below, the representations are bounded up to
  conjugacy and a subsequence converges in `RepSpace G` modulo conjugation; there is no tree.
- *Schottky degeneration.* For a free group `F₂ = ⟨a, b⟩` with `ρ_n(a), ρ_n(b)` loxodromic of
  translation length `n` and axes at bounded distance, the rescaled limit is the Cayley tree of
  `F₂` with edge length `1`, a free simplicial action.
- *Parabolic elements.* If `ρ_n(g)` is parabolic for every `n`, then `ℓ_{ρ_n}(g) = 0` and `g` is
  elliptic on `T`.

*Needs:* §3.1; GeometricTopologyPartII §2.1; GeometricConvergenceOfHyperbolicManifolds §§2.1, 6.1;
GeometricallyFiniteKleinianGroups §1.4.

### 3.4 Divergent sequences in AH

Let `G` be finitely generated and not virtually abelian. Prove: a sequence `[ρ_n]` in `AH(G)` has a
convergent subsequence exactly when `limsup ε_n > 0` for `ε_n` of §3.3; the limit is discrete and
faithful by the Jørgensen–Chuckrow theorem (GeometricConvergenceOfHyperbolicManifolds §2.2).
Otherwise a subsequence determines a nontrivial small action of `G` on a real tree, with
`ε_n ℓ_{ρ_n} → ℓ_T`, minimal on its minimal subtree, on which every element `g` with `ρ_n(g)`
parabolic for all `n` is elliptic. For torsion-free `G`, the arc stabilizers of `T` are abelian,
hence trivial, infinite cyclic, or isomorphic to `ℤ²` (the abelian subgroups of a torsion-free
Kleinian group, GeometricallyFiniteKleinianGroups §2.3).

**Checks.**
- *Surface groups.* For `G = π₁S` and Fuchsian representations `ρ_n` uniformizing `X_n` with
  `X_n → [μ]` in Thurston's compactification (§2.2), the rescaled limits have length function
  proportional to `i(μ, ·)`, a small action with cyclic arc stabilizers.
- *Virtually abelian groups are excluded.* For `G = ℤ`, loxodromic `ρ_n(1)` with a common axis and
  translation length `1/n` are discrete and faithful, `ε_n = n` is bounded below, and the limit in
  `RepSpace ℤ` is the trivial representation, not faithful; the hypothesis is what makes the limit
  discrete and faithful.

*Needs:* §§2.2, 3.3; GeometricConvergenceOfHyperbolicManifolds §§2.2, 2.3;
GeometricallyFiniteKleinianGroups §2.3.

### Dependencies

Layer 2; FreeGroupsAndLimitGroups §§4.6, 9.2, 9.3; GeometricTopologyPartII §2.1;
GeometricConvergenceOfHyperbolicManifolds §§2.1–2.3, 6.1; GeometricallyFiniteKleinianGroups §§1.4,
2.3.

## Layer 4: dual trees and Skora's theorem

### 4.1 The dual tree of a measured lamination

For `μ ∈ ML(S) ∖ 0`, construct the dual real tree `T_μ`: the leaf space of the lift of `μ` to the
universal cover `ℍ²` (complementary regions collapsed to points), with the metric given by the
transverse measure. Prove that `π₁S` acts on `T_μ` minimally and with small arc stabilizers
(cyclic, generated by elements represented by closed leaves), that peripheral elements are
elliptic, and that `ℓ_{T_μ}(γ) = i(μ, γ)` for every `γ ∈ π₁S`. Prove that `μ ↦ ℓ_{T_μ}` is a
homeomorphism of `ML(S)` onto its image in `[0, ∞)^{π₁S}`, by §2.1 (intersection numbers with
simple closed curves determine `μ`).

**Checks.**
- *A simple closed curve.* For `μ = γ`, `T_μ` is the Bass–Serre tree of the splitting of `π₁S` dual
  to `γ`, with unit edge length.
- *Peripheral elements.* A loop around a puncture is disjoint from the compactly supported `μ`, so
  `i(μ, ·) = 0` on it and it fixes a point of `T_μ`.

*Needs:* §§2.1, 3.1.

### 4.2 Skora's theorem

Prove **Skora's theorem** (Skora, *Splittings of surfaces*, J. Amer. Math. Soc. 9 (1996)): for a
finite-type surface `S`, every minimal small action of `π₁S` on a real tree in which every
peripheral element is elliptic is equivariantly isometric to `T_μ` for a unique `μ ∈ ML(S) ∖ 0`.
Route: Skora's proof of his Theorem 3.2. The Morgan–Otal resolution (his Theorem 2.3) gives an
action of `π₁S` on the dual tree `R` of a measured compact geodesic lamination and an equivariant
morphism `R → T` that does not fold at edge points, built from a transverse equivariant map
`ℍ² → T` carried by a train track (Hatcher); the no-folding Proposition 3.1 shows that a morphism
folding at a vertex point forces an arc stabilizer of `T` containing a free group of rank two, so
for small `T` the morphism is an isometry onto a subtree, which is all of `T` by minimality.

**Checks.**
- *Smallness is needed.* `π₁S` for closed `S` of genus two maps onto `F₂`, and the action through
  this map on the Cayley tree of `F₂` has arc stabilizers containing the kernel, a free group of
  infinite rank; it is not dual to a lamination.
- *Peripheral ellipticity is needed.* For the thrice-punctured sphere, `π₁S = F₂` acts freely on its
  Cayley tree, but `ML(S) = {0}`; the peripheral elements `a, b, ab` are hyperbolic there.

*Needs:* §§3.1, 4.1.

### 4.3 Length functions of quasi-Fuchsian groups on laminations

Let `ρ : π₁S → PSL(2, ℂ)` be quasi-Fuchsian (GeometricallyFiniteKleinianGroups §10.1) with
peripheral elements parabolic. Prove: every `λ ∈ ML(S)` is realized by a pleated surface in `ℍ³/ρ(π₁S)`
(TamenessAndTheCoveringTheorem §3.3), and the translation-length function `ℓ_ρ` on simple closed
curves extends to a continuous function `ℓ_ρ : ML(S) → (0, ∞)` on `ML(S) ∖ 0`, homogeneous of degree
one, given by the length of the realization; `ℓ_ρ(λ)` is continuous in `(ρ, λ)`. Prove **Otal's
convergence lemma**: if `ρ_n` are quasi-Fuchsian as above, `ε_n → 0` and
`ε_n ℓ_{ρ_n}(γ) → i(μ, γ)` for every simple closed curve `γ`, then `ε_n ℓ_{ρ_n} → i(μ, ·)`
uniformly on compact subsets of `ML(S)`. Route: Otal, *The hyperbolization theorem for fibered
3-manifolds* (SMF/AMS Texts and Monographs 7, 2001), via train tracks: on the weights of a fixed
maximal train track, `ℓ_ρ` is subadditive up to an error proportional to the total weight (lengths
of pleated surfaces carried by the track), which gives uniform equicontinuity of `ε_n ℓ_{ρ_n}` on
compact sets. The extension to all discrete faithful `ρ`, with value `0` on unrealized laminations,
is Brock's theorem (*Continuity of Thurston's length function*, Geom. Funct. Anal. 10 (2000)); it is
not needed here.

**Checks.**
- *Fuchsian groups.* For `ρ` Fuchsian uniformizing `X`, `ℓ_ρ = ℓ_X` on `ML(S)`.
- *Quasi-isometric comparison.* If `ρ'` and `ρ` are conjugate by an equivariant
  `(A, B)`-quasi-isometry of `ℍ³`, then `ℓ_{ρ'}(γ) ≤ A ℓ_ρ(γ)` for every curve, translation length
  being the stable length `lim d(x, gⁿx)/n`; by continuity and density of weighted curves (§2.1) the
  same bound holds on `ML(S)`.

*Needs:* §§2.1, 4.1; TamenessAndTheCoveringTheorem §3.3; GeometricallyFiniteKleinianGroups §10.1.

### Dependencies

Layers 2–3; TamenessAndTheCoveringTheorem §3.3.

## Layer 5: deformation spaces, combination and the skinning map

### 5.1 Deformation spaces of pared manifolds

For a pared manifold `(M, P)` with `π₁M` not virtually abelian, let `AH(M, P) ⊆ AH(π₁M)` be the set
of classes `[ρ]` with `ρ(π₁ P_j)` parabolic for every component `P_j` of `P`. Prove that `AH(M, P)`
is closed in `AH(π₁M)` (a limit of parabolic elements is parabolic or the identity, and the limit is
faithful by GeometricConvergenceOfHyperbolicManifolds §2.2). Let `GF(M, P) ⊆ AH(M, P)` be the set of
`[ρ]` with `ρ(π₁M)` geometrically finite, whose maximal parabolic subgroups are exactly the
conjugates of the `ρ(π₁ P_j)`, such that the Kleinian manifold minus open cusp neighbourhoods is
homeomorphic to `M` by an orientation-preserving homeomorphism inducing `ρ` and carrying the cusp
tori and annuli to `P`; here `M` carries a fixed orientation and the Kleinian manifold the one
induced from `ℍ³` (McMullen, *Iteration on Teichmüller space*, §3.1, marks by an
orientation-preserving homotopy equivalence of pairs `(M, ∂₀M) → (N, ∂N)`).
The *conformal boundary* `∂_c ρ = Ω(ρ(π₁M))/ρ(π₁M)` is then a finite-type Riemann surface marked by
`∂₀M` (GeometricallyFiniteKleinianGroups §§6.1–6.2, Marden's theorem, and §7.3, Ahlfors finiteness).
Define the analogous spaces for a 3-orbifold `O` whose orbifold fundamental group is realized by
extended Kleinian groups, with mirrors totally geodesic, the orientation condition being imposed
on orientable finite manifold covers of `O` and their orientation-preserving deck transformations.

**Checks.**
- *Closed manifolds.* For closed hyperbolic `M`, `GF(M, ∅) = AH(M, ∅)` is a single point by
  Mostow rigidity (GeometricTopology §7.2).
- *Accidental parabolics are excluded.* A representation of a genus-two handlebody group sending a
  nonperipheral curve on the boundary to a parabolic lies in `AH(M, ∅)` but not in `GF(M, ∅)`.
- *Orientation is part of the data.* For `ρ ∈ GF(M, P)` the complex conjugate `ρ̄` is
  geometrically finite with Kleinian manifold homeomorphic to `M` only by orientation-reversing
  homeomorphisms; it lies in `GF(M̄, P)`, and without the orientation condition `GF(M, P)` would
  have two components exchanged by conjugation whenever `M` has no orientation-reversing
  self-homotopy-equivalence.

*Needs:* GeometricConvergenceOfHyperbolicManifolds §§2.2, 2.3;
GeometricallyFiniteKleinianGroups §§4.3, 6.1, 6.2, 7.3; GeometricTopology §7.2.

### 5.2 The Ahlfors–Bers–Marden–Sullivan parametrization

Prove the **Ahlfors–Bers–Marden–Sullivan theorem** in the form stated by Kent (*Skinning maps*,
eprint math/0612566, Theorem 4): for a pared manifold `(M, P)` with `∂₀M` incompressible and
`GF(M, P)` nonempty, quasiconformal conjugation induces a biholomorphic isomorphism
`GF(M, P) ≅ Teich(∂₀M)`, a structure corresponding to its marked conformal boundary. Route: the
space of `Γ`-invariant Beltrami differentials on `Ω(Γ)` (GeometricallyFiniteKleinianGroups §9.1;
invariant Beltrami differentials supported on `Λ(Γ)` are trivial, `Λ(Γ)` being null or `Γ` having
finite covolume, §7.4), holomorphic motions and stability (§§9.2–9.3) for openness and the complex
structure, Marden's theorem (§6.2) for the identification of quotients. The map to
`Teich(∂₀M)` is well defined and injective by relative Waldhausen realization
(GeometricTopology §8.3.1, item 2): a homotopy equivalence between two Kleinian manifolds compatible with the
markings and restricting to a homeomorphism of the boundaries is homotopic relative to the boundary
to a homeomorphism, so the marking of `∂_c ρ` is determined by `[ρ]`, and two structures with
conformally equivalent marked boundaries are related by a homeomorphism conformal on the boundary;
lifted to `ℍ³ ∪ Ω` and made quasiconformal on `Ĉ`, its Beltrami differential vanishes, so it is
Möbius. Surjectivity is the measurable Riemann mapping theorem (TeichmullerGeometry §7.4): for a
base point `Γ` and a quasiconformal map from its conformal boundary to a target `X` in the marked
class, lift the Beltrami differential to `Ω(Γ)`, extend it by `0` on `Λ(Γ)`, and conjugate `Γ` by
the normalized solution of the Beltrami equation. Prove the same for the orbifolds of §5.1, with `Teich` of
the boundary 2-orbifolds of §1.4.

**Checks.**
- *Quasi-Fuchsian space.* For `M = S̄ × [0, 1]` and `P = ∂S̄ × [0, 1]`, `∂₀M = S ⊔ S̄` and the theorem
  is Bers' `QF(S) ≅ Teich(S) × Teich(S̄)` (§5.3).
- *Compressible boundary.* For a handlebody, Schottky space is the quotient of the Teichmüller space
  of the boundary by the group of mapping classes extending over the handlebody and homotopic to
  the identity there, an infinite group (twists along meridian discs); the incompressibility
  hypothesis excludes it.

*Needs:* §§1.1, 1.4, 5.1; GeometricallyFiniteKleinianGroups §§6.2, 7.3, 7.4, 9.1–9.3;
GeometricTopology §8.3.1; TeichmullerGeometry §7.4.

### 5.3 Quasi-Fuchsian groups of finite-type surfaces and Bers' inequality

Extend Bers' simultaneous uniformization (GeometricallyFiniteKleinianGroups §10.2, closed surfaces)
to finite-type `S`: the space `QF(S)` of quasi-Fuchsian representations with peripheral elements
parabolic is `Teich(S) × Teich(S̄)`, written `(X, Y) ↦ qf(X, Y)`. Prove **Bers' inequality**
(Thurston, *Hyperbolic structures on 3-manifolds II*, Proposition 1.3, after Bers): for every curve
`γ`, `1/ℓ_{qf(X, Y)}(γ) ≥ ½ (1/ℓ_X(γ) + 1/ℓ_Y(γ))`, so `ℓ_{qf(X, Y)}(γ) < 2 ℓ_X(γ)`, with
equality in the first inequality for Fuchsian groups; extend `ℓ_{qf(X, Y)}(μ) ≤ 2 ℓ_X(μ)` to
`μ ∈ ML(S)` by §4.3. Prove that a finitely generated geometrically finite Kleinian surface group
`ρ(π₁S)`, with peripheral elements parabolic and no other parabolics, whose Kleinian manifold is
`S × [0, 1]`, is quasi-Fuchsian (GeometricallyFiniteKleinianGroups §10.1).

**Checks.**
- *Fuchsian case.* For `Y = X̄` (the conjugate structure), `qf(X, X̄)` is Fuchsian and both
  boundary lengths equal the hyperbolic length; the first inequality is an equality.
- *Sharpness of 2.* Bending a Fuchsian group along a short geodesic with angle near `π` makes the
  ratio `ℓ/ℓ_X` approach `2` (Thurston's remark after Proposition 1.3).

*Needs:* §§1.1, 4.3, 5.2; GeometricallyFiniteKleinianGroups §§10.1, 10.2.

### 5.4 Combination along quasi-Fuchsian subgroups

GeometricallyFiniteKleinianGroups §8.1 requires the separating curve to contain a point of
`Ω(Γ₁) ∩ Ω(Γ₂)`; gluing along an incompressible surface needs the curve to be the limit set of a
quasi-Fuchsian subgroup. Prove the **combination theorem along quasi-Fuchsian subgroups** (Maskit,
*Kleinian Groups*, Springer (1988), the chapter on combination theorems; Morgan's account): let
`Γ₁, Γ₂` be geometrically finite Kleinian groups with `H = Γ₁ ∩ Γ₂` quasi-Fuchsian with limit set
the quasicircle `C`, bounding discs `B₁, B₂` such that `B₂` is precisely invariant under `H` in `Γ₁`
and `B₁` is precisely invariant under `H` in `Γ₂`; suppose that every maximal parabolic subgroup of
`Γ₁` or of `Γ₂` that meets `H` nontrivially is contained in `H`. Then `Γ = ⟨Γ₁, Γ₂⟩` is a
geometrically finite Kleinian group, `Γ₁ *_H Γ₂ → Γ` is an isomorphism, and the Kleinian manifold
of `Γ` is obtained from those of `Γ₁` and `Γ₂` by gluing the boundary component `B₂/H` of the first
to the boundary component `B₁/H` of the second, both homeomorphic to the surface of `H`, by the
homeomorphism that `H` determines. Prove the HNN form (second combination theorem) for `Γ₁` with two
quasi-Fuchsian subgroups `H, H'` conjugate by a loxodromic `f` with `f(B) = Ĉ ∖ B̄'` for precisely
invariant discs `B, B'`. Route: ping-pong on the closed discs and their translates, as in
GeometricallyFiniteKleinianGroups §8.1, with the open set replaced by a neighbourhood in `ℍ³` of a
point of the convex hull of `C`; geometric finiteness by GeometricallyFiniteKleinianGroups §4.3:
limit points are translates of limit points of the factors or nested intersections of translates of
`B̄₁, B̄₂`, which are conical. Prove the extended forms for extended Kleinian groups whose
reflections preserve `C` or have mirrors orthogonal to it.

**Checks.**
- *Doubles of Fuchsian groups.* For a Fuchsian group `H = Γ₁ = Γ₂` of the first kind the
  hypotheses fail (`Γ₁ ∩ Γ₂ = Γ₁`); for `Γ₁` uniformizing a manifold with a totally geodesic boundary
  component and `Γ₂` its reflection, the theorem returns the group of the double.
- *The precisely invariant discs are the skinning data.* For `M₁, M₂` with boundary components
  `S, S̄`, the component of `Ω(H)` precisely invariant in `Γ₁` is the one covering `S` in the
  conformal boundary of `M₁`; the hypothesis says that the other component of `Ω(H)` is the one
  covering `S̄` in the conformal boundary of `M₂`.

*Needs:* §§5.1, 5.3; GeometricallyFiniteKleinianGroups §§4.3, 8.1, 10.1.

### 5.5 The skinning map

Let `(M, P)` be pared with `∂₀M` incompressible, and let `X ∈ Teich(∂₀M)` correspond to
`ρ ∈ GF(M, P)` (§5.2). For a component `S` of `∂₀M`, the subgroup `ρ(π₁S)` is geometrically finite
(TamenessAndTheCoveringTheorem §8.4, after passing to a torsion-free subgroup of finite index), its
parabolics are the peripheral elements (no accidental parabolics, by the pared condition), and it is
quasi-Fuchsian (§5.3), equal to `qf(X_S, Y_S)` with `X_S` the component of `X`. The *skinning map*
is `σ_M : Teich(∂₀M) → Teich(∂₀M̄)`, `X ↦ (Y_S)_S` (Thurston; McMullen, *Iteration on Teichmüller
space*, Invent. Math. 99 (1990); Kent, *Skinning maps*). Prove: `σ_M` is well defined (§5.2) and
holomorphic, with coderivative at `X` the push-forward of integrable quadratic differentials
from `Ω` to `∂_c` along the covering maps of the components of `Ω(ρ(π₁S))`, so that
`‖dσ_M‖ ≤ 1` for the Teichmüller norms; for `M = S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]`,
`σ_M(X, Y) = (Ȳ, X̄)` is an isometry. Define the skinning map of the orbifolds of §5.1 in the same
way, on `Teich` of the boundary 2-orbifolds (§1.4).

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]` the skinning map exchanges the two factors and preserves the
  Teichmüller norm exactly; no contraction holds, which is why interval bundles are excluded from
  McMullen's contraction theorem.
- *Totally geodesic boundary.* If `M` has a hyperbolic structure with totally geodesic boundary,
  the Fuchsian uniformization `X₀` of `∂M` has `σ_M(X₀) = X̄₀`: the covering groups are Fuchsian.

*Needs:* §§1.2, 1.4, 5.2, 5.3; TamenessAndTheCoveringTheorem §8.4.

### Dependencies

Layers 1, 4; GeometricConvergenceOfHyperbolicManifolds §§2.2, 2.3;
GeometricallyFiniteKleinianGroups §§4.3, 6.1, 6.2, 7.3, 7.4, 8.1, 9.1–9.3, 10.1, 10.2;
TamenessAndTheCoveringTheorem §8.4; GeometricTopology §§7.2, 8.3.1.

## Layer 6: Thurston's compactness theorem and the bounded image theorem

### 6.1 Small actions of pared acylindrical groups

Let `(M, P)` be pared acylindrical with `π₁M` not virtually abelian and `AH(M, P)` nonempty, so
that `π₁M` is isomorphic to a torsion-free Kleinian group. Prove: every small action of
`π₁M` on a real tree in which the subgroups `π₁ P_j` are elliptic is trivial. Route (Morgan–Shalen,
*Degenerations of hyperbolic structures III*, Ann. of Math. 127 (1988), with the splitting theorem
in place of their measured laminations): for a nontrivial such action, arc stabilizers are abelian
(§3.4), the action is stable (§3.2: abelian subgroups of `π₁M` are finitely generated), and `T` is
not a line: the kernel of an action on a line fixes every arc, so it is an abelian normal subgroup,
trivial in a non-elementary torsion-free Kleinian group, and `π₁M` would embed in `Isom(ℝ)` and be
virtually abelian. So `π₁M` splits over an abelian-by-cyclic subgroup with the `π₁ P_j` elliptic;
such a subgroup of a torsion-free Kleinian group is discrete and solvable, hence trivial, infinite
cyclic or `ℤ²` (GeometricallyFiniteKleinianGroups §2.3). Prove the **relative dual surface**: let
`T_s` be the Bass–Serre tree of the splitting; there is a `π₁M`-equivariant map `M̃ → T_s`, transverse
to the midpoints of edges, that is constant on each lift of each `P_j` (map such a lift to a vertex
fixed by its stabilizer, conjugate to `π₁ P_j`, extend over a collar of `P` and then over `M̃` cell by
cell, equivariantly, `T_s` being contractible); the preimage of the edge midpoints descends to a
properly embedded two-sided surface in `M` disjoint from `P`, nonempty because the splitting is
nontrivial, and compressions and the removal of components parallel into `∂M` (the routine of
GeometricTopologyPartII §5.3, which builds dual surfaces for actions of `π₁M` without the condition
on `P`) leave an essential surface disjoint from `P`, each component with fundamental group in an edge
group: a disc, an annulus or a torus. A disc contradicts incompressibility of `∂₀M`; an essential
annulus has boundary in `∂₀M` and, being embedded and not parallel into `∂M`, is not homotopic
relative to its boundary into `∂M` (Waldhausen's relative isotopy theorem,
CharacteristicSubmanifoldsOfThreeManifolds §2.1),
contradicting acylindricity; and an essential torus contradicts the `ℤ²` condition of a pared
manifold (its group would be conjugate into a torus component of `P`, to which the torus would be
parallel, CharacteristicSubmanifoldsOfThreeManifolds §2.1). This route assembles the cited theorems
itself; Morgan–Shalen's own route goes through measured laminations in `M`.

**Checks.**
- *Interval bundles.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not pared acylindrical: the cylinder
  `γ × [0, 1]` over a nonperipheral closed curve `γ` of `S̄` is `π₁`-injective with boundary in
  `∂₀M` and is not homotopic relative to its boundary into `∂M`. When `S̄` is a pair of pants `γ`
  cannot be simple (Convention 3); a figure-eight curve serves. The limits of Fuchsian
  representations of `π₁S` of §3.4's Check are nontrivial small actions with peripheral elements
  elliptic, as they must be.
- *Incompressibility is needed.* For a handlebody with `P = ∅`, `∂M` compresses, and the free group
  `π₁M` acts freely on its Cayley tree.
- *The condition on `P` is needed.* For the exterior of a knot with a Seifert surface `F`, the
  splitting dual to `F` has the boundary torus group hyperbolic in its tree; a dual surface disjoint
  from `P = ∂M` exists only for splittings in which `π₁P` is elliptic, which is what the
  construction above uses.

*Needs:* §§3.2, 3.4; GeometricTopologyPartII §5.3; CharacteristicSubmanifoldsOfThreeManifolds §§1.5,
2.1; GeometricallyFiniteKleinianGroups §2.3.

### 6.2 Thurston's compactness theorem

Prove **Thurston's compactness theorem** (Thurston, *Hyperbolic structures on 3-manifolds I*, Ann. of
Math. 124 (1986), Theorems 1.2 and 7.1 in the eprint math/9801019 numbering): if `(M, P)` is pared
acylindrical, then `AH(M, P)` is compact. Route: a sequence without convergent subsequence gives,
by §3.4, a nontrivial small action of `π₁M` on a real tree with the `π₁ P_j` elliptic (they are
parabolic for every `n`), contradicting §6.1. Thurston's original proof by pleated surfaces and
double incompressibility is recorded as the second route (TamenessAndTheCoveringTheorem §3.3).

**Checks.**
- *Finite volume.* When `∂₀M = ∅`, `AH(M, P)` has at most one point, by Mostow–Prasad rigidity
  (GeometricTopology §7.3); the content of the theorem is for `∂₀M ≠ ∅`.
- *Products.* For `S̄ × [0, 1]`, `AH` contains `QF(S) ≅ Teich(S) × Teich(S̄)`, noncompact; acylindricity
  is needed.
- *Handlebodies.* `AH` of a handlebody with `P = ∅` contains Schottky space, noncompact, while
  suitable `P` make it compact (Thurston's remark after Theorem 7.1).

*Needs:* §§3.4, 5.1, 6.1; TamenessAndTheCoveringTheorem §3.3; GeometricTopology §7.3.

### 6.3 The bounded image theorem

Prove **Thurston's bounded image theorem**, in the form of Kent, *Skinning maps*, eprint
math/0612566, Theorem 41 (Thurston; the proof there is attributed to Brock, Kent and Minsky): let `M`
be compact, oriented, irreducible, atoroidal and acylindrical, with incompressible boundary of
negative Euler characteristic, `P` the union of the torus components of `∂M` and `∂₀M` the rest;
then the skinning map `σ_M : Teich(∂₀M) → Teich(∂₀M̄)` extends continuously to `AH(M, P)`, and so
its image has compact closure, `AH(M, P)` being compact (§6.2). Route: Kent's proof of Theorem 41: for `[ρ] ∈ AH(M)` and a
boundary component `S`, the cover of `ℍ³/ρ(π₁M)` corresponding to `π₁S` is tame
(TamenessAndTheCoveringTheorem §7.5), its end facing away from `S` is geometrically finite by the
covering theorem (TamenessAndTheCoveringTheorem §8.1) and acylindricity, and the conformal structure
on that end varies continuously with `ρ` (TamenessAndTheCoveringTheorem §§4.1–4.3 for ends and
Bonahon's criterion; GeometricConvergenceOfHyperbolicManifolds §2.4 for geometric limits and the
covering of the geometric limit by the algebraic limit). Continuity uses the **Anderson–Canary
embedding theorem**, which is a target here (Kent, Theorem 42): for `M` as above and
`[ρ_n] → [ρ_a]` in `AH(M, P)` with `ρ_n(π₁M)` converging geometrically to `Γ_g`, some compact core
of `M_a = ℍ³/ρ_a(π₁M)` embeds under the covering `M_a → ℍ³/Γ_g`. Route (Kent's): by tameness
(TamenessAndTheCoveringTheorem §7.5) and Anderson–Canary–Culler–Shalen, *Free Kleinian groups and
volumes of hyperbolic 3-manifolds*, J. Differential Geom. 43 (1996), Proposition 2.7, every
`γ ∈ Γ_g ∖ ρ_a(π₁M)` has `Λ(ρ_a) ∩ γΛ(ρ_a)` of at most one point, so either `Γ_g = ρ_a(π₁M)` and
there is nothing to prove, or `Ω(ρ_a) ≠ ∅` and Anderson–Canary, *Cores of hyperbolic 3-manifolds
and limits of Kleinian groups*, Amer. J. Math. 118 (1996), Corollary B, gives the embedding.

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]` the skinning map is an isometry onto `Teich(S̄) × Teich(S)`,
  unbounded; acylindricity is needed.
- *Totally geodesic boundary.* The skinning image contains `X̄₀` for the Fuchsian point `X₀`
  of §5.5's Check, consistently with boundedness.

*Needs:* §§5.5, 6.2; TamenessAndTheCoveringTheorem §§4.1–4.3, 7.5, 8.1;
GeometricConvergenceOfHyperbolicManifolds §2.4.

### Dependencies

Layers 3, 5; GeometricTopologyPartII §5.3; CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1;
GeometricallyFiniteKleinianGroups §2.3; TamenessAndTheCoveringTheorem §§3.3, 4.1–4.3, 7.5, 8.1;
GeometricConvergenceOfHyperbolicManifolds §2.4; GeometricTopology §7.3.

## Layer 7: the double limit theorem and the fibred case

### 7.1 The double limit theorem

Prove **the double limit theorem** (Thurston, *Hyperbolic structures on 3-manifolds II*, Theorem 4.1):
for a finite-type surface `S`, let `[μ], [μ'] ∈ PML(S)` be represented by a binding pair (§2.3), and
let `(X_n, Y_n) ∈ Teich(S) × Teich(S̄)` converge to `([μ], [μ'])` in Thurston's compactification
(§2.2). Then a subsequence of `qf(X_n, Y_n)` converges in `AH(S̄ × [0, 1], ∂S̄ × [0, 1])`. Route
(Otal, *The hyperbolization theorem for fibered 3-manifolds*, by real trees): if not, §3.4 gives a
nontrivial small action of `π₁S` on a real tree with peripheral elements elliptic and
`ε_n ℓ_{qf(X_n, Y_n)} → ℓ_T`; Skora's theorem (§4.2) gives `ℓ_T = i(λ, ·)` with `λ ≠ 0`; Otal's
lemma (§4.3) makes the convergence uniform on compact subsets of `ML(S)`. By §2.2 there are `μ_n`
tending projectively to `μ` with `μ_n = t_n ν_n`, `ν_n → μ`, `t_n → ∞`, and `ℓ_{X_n}(μ_n)` bounded;
Bers' inequality (§5.3) gives `ε_n ℓ_{qf}(ν_n) ≤ 2 ε_n ℓ_{X_n}(μ_n)/t_n → 0`, so `i(λ, μ) = 0`;
likewise `i(λ, μ') = 0`, contradicting binding. Thurston's own proof by pleated surfaces is the
second route.

**Checks.**
- *Binding is needed.* For `X_n` and `Y_n` both obtained by pinching the same curve `γ` (so both
  tend to `[γ]`, a pair that does not bind), the length of `γ` in `qf(X_n, Y_n)` tends to `0` while
  that of a curve crossing `γ` tends to infinity (Bers' inequality and the collar lemma, §1.3), so
  no subsequence converges.
- *Pseudo-Anosov pairs.* For `φ` pseudo-Anosov, `(φⁿ X, φ⁻ⁿ Y)` converges to `([μ_s], [μ_u])`,
  which bind (§2.4).

*Needs:* §§1.3, 2.2, 2.3, 3.4, 4.2, 4.3, 5.3.

### 7.2 Conical limit points have full measure

Prove: if `Γ ≤ PSL(2, ℂ)` is discrete and finitely generated with `Λ(Γ) = Ĉ`, then the set of
points of `Ĉ` that are not conical limit points is Lebesgue null (`Suggested.lean`:
`volume_setOf_not_isConicalLimitPoint`). Route, Sullivan's (*On the ergodic theory at infinity of
an arbitrary discrete group of hyperbolic motions*, in *Riemann surfaces and related topics*, Ann. of
Math. Stud. 97 (1981)), after passing to a torsion-free subgroup of finite index, which has the same
conical limit points. By TamenessAndTheCoveringTheorem §9.4, `N = ℍ³/Γ` admits no nonconstant
positive superharmonic function, so it has no Green's function. The Green's function of `N` would be
`Σ_γ g(x, γy)` for the Green's function `g` of `ℍ³`, which is comparable to `e^{−2d}` at distance
`d ≥ 1`; so the Poincaré series `Σ_γ e^{−2 d(x, γx)}` diverges. Divergence at the exponent `2`
gives the conical limit set positive measure: by the shadow lemma for Lebesgue measure (the set of
`ξ ∈ Ĉ` whose geodesic ray from `x` meets the ball `B(γx, r)` has measure comparable to
`e^{−2 d(x, γx)}`, the constants depending on `r`) and the Kochen–Stone form of the second
Borel–Cantelli lemma (the shadows of orbit points are quasi-independent), a set of positive measure
of `ξ` lies in infinitely many shadows, and such `ξ` are conical by definition, the geodesic ray to
`ξ` passing within `r` of infinitely many orbit points. Full measure is the Hopf argument: the
conical set `Λ_c` is `Γ`-invariant, and if its complement had positive measure, the visual harmonic
function `h` of TamenessAndTheCoveringTheorem §9.1 with boundary values the indicator of `Λ_c` would
be `Γ`-invariant, positive and nonconstant (it tends to `1` at density points of `Λ_c` and to `0` at
density points of its complement), contradicting §9.4. The argument uses only geodesic rays: a
general path in `ℍ³` that returns infinitely often to a compact set of `N` can converge to a
parabolic fixed point along a horosphere, which is not conical.

**Checks.**
- *Lattices.* For `Γ` of finite covolume with cusps, the non-conical limit points are the parabolic
  fixed points, countably many and null.
- *Finite generation is needed.* For a closed hyperbolic manifold with first Betti number at least
  three, the kernel of a surjection of `π₁` onto `ℤ³` is a normal subgroup with `Λ = Ĉ`, infinitely
  generated; the `ℤ³` cover carries a Green's function (it is transient), and by Sullivan's theorem
  its conical limit set is null. The fibre group of a fibred manifold is finitely
  generated with `Λ = Ĉ`, and the theorem applies to it.

*Needs:* TamenessAndTheCoveringTheorem §§9.1, 9.4; GeometricallyFiniteKleinianGroups §§2.1, 4.1.

### 7.3 Sullivan's rigidity theorem

Prove **Sullivan's rigidity theorem**: if `Γ` is a finitely generated Kleinian group with
`Λ(Γ) = Ĉ`, then `Γ` admits no measurable `Γ`-invariant line field on a set of positive measure, and
every quasiconformal homeomorphism `h` of `Ĉ` with `hΓh⁻¹` Kleinian is Möbius. Route (Sullivan,
1981, as in the previous section): at a conical limit point `ξ` that is a Lebesgue density point
of the support of an invariant line field and a point of approximate continuity, the elements
`γ_n` of the conical approach rescale neighbourhoods of `ξ` to large discs on which the line field
becomes nearly parallel, contradicting invariance under a non-elementary group; §7.2 makes almost
every point conical. The Beltrami differential `μ_h` is `Γ`-invariant
(GeometricallyFiniteKleinianGroups §9.1), so it vanishes almost everywhere and `h` is conformal (TeichmullerGeometry §7.4, Weyl's
lemma).

**Checks.**
- *Λ ≠ Ĉ.* For a quasi-Fuchsian group, invariant Beltrami differentials supported on `Ω` give the
  whole of `Teich(S) × Teich(S̄)`; the hypothesis `Λ = Ĉ` is what forces rigidity.
- *Lattices.* For finite covolume this is Mostow–Prasad rigidity at the level of quasiconformal
  conjugacies (GeometricTopology §7.3).

*Needs:* §7.2; GeometricallyFiniteKleinianGroups §9.1; TeichmullerGeometry §7.4.

### 7.4 Hyperbolization of mapping tori

Prove **Thurston's hyperbolization theorem for mapping tori** (*Hyperbolic structures on 3-manifolds
II*, Theorem 0.1): if `S̄` is compact orientable with `χ(S̄) < 0` and `φ` an orientation-preserving
homeomorphism, then the interior of `M_φ` has a complete `ℍ² × ℝ` structure of finite volume, or
contains an incompressible torus not isotopic into `∂M_φ`, or has a complete hyperbolic structure
of finite volume, the last case excluding the other two; it holds exactly when `φ` is
pseudo-Anosov. Route (Thurston's §5): for `φ` pseudo-Anosov and `X ∈ Teich(S)`, the groups
`ρ_n = qf(φ⁻ⁿX, φⁿX̄)` converge after passing to a subsequence (§7.1, §2.4); so do the groups
`ρ_n ∘ φ_*`, which are `qf(φ⁻ⁿ⁻¹X, φⁿ⁻¹X̄)` up to the identification of markings; these are
conjugate to the `ρ_n` by `K`-quasiconformal maps with `K = e^{2 d_T(X, φX)}`, independent of `n`,
so a limit `ρ_∞` is conjugate to `ρ_∞ ∘ φ_*` by a quasiconformal map `h_∞`. The limit group has
`Λ = Ĉ` (Thurston, proof of Theorem 0.1). Prove first the **invariant subgroup lemma**: if `φ` is
pseudo-Anosov, `H ≤ π₁S` is finitely generated and non-elementary, and some power `φᵏ` preserves the
conjugacy class of `H`, then `H` has finite index. Proof: fix `X ∈ Teich(S)`; if `H` had infinite
index, the convex core of `ℍ²/H` would have nonempty boundary, a finite union of closed geodesics
whose images in `X` are closed geodesics, so nonperipheral, and whose finitely many free homotopy
classes in `S` are determined by the conjugacy class of `H`; `φᵏ` would permute them and a power of
`φ` would fix the class of a nonperipheral closed curve `g`, impossible since `ℓ_{φⁿX}(g) → ∞`
by §2.4 (`i(μ_s, g) > 0`, `μ_s` filling). Now if `Ω(ρ_∞) ≠ ∅`, Ahlfors finiteness
(GeometricallyFiniteKleinianGroups §7.3) makes `Ω/ρ_∞` a finite union of finite-type hyperbolic
surfaces, permuted by `h_∞`; the stabilizer of a component of `Ω` is finitely generated and
non-elementary and its conjugacy class is preserved by a power of `φ`, so it has finite index. The
maximal parabolic subgroups of `ρ_∞` lie in finitely many conjugacy classes (one for each cusp of
the relative compact core, TamenessAndTheCoveringTheorem §1.4) permuted by `φ`, so they are
peripheral (§2.4).
Then `ρ_∞` is quasi-Fuchsian or has an invariant component whose quotient finitely covers `S`; in
the first case openness of `QF(S)` and Bers' parametrization (§5.3) would make
`(φ⁻ⁿX, φⁿX̄)` converge in `Teich(S) × Teich(S̄)`, and in the second the conformal structure of that
component would be a limit of one of the divergent sequences `φ^{∓n}X` (Thurston, *loc. cit.*);
both are absurd. By §7.3,
`h_∞` is Möbius, so `ρ_∞` extends to a discrete faithful representation of
`π₁M_φ = π₁S ⋊_φ ℤ` (the normalizer of a non-elementary Kleinian group is discrete). The quotient
`N = ℍ³/ρ_∞(π₁M_φ)` is aspherical with fundamental group `π₁M_φ`; for closed `S̄`, `H₃(N; ℤ/2) ≠ 0`,
so `N` is closed and homotopy equivalent to `M_φ`, hence homeomorphic to it by Waldhausen's
theorem (GeometricTopology §8.3). For `∂S̄ ≠ ∅` the peripheral subgroups `ℤ²` of `π₁M_φ` are
parabolic (their fibre direction is), and `N` has finite volume: in McCullough's relative compact
core `C` of `N` (TamenessAndTheCoveringTheorem §1.4), the components of `∂C` off the cusp locus are
incompressible surfaces of nonpositive Euler characteristic with total Euler characteristic
`2χ(C) = 2χ(M_φ) = 0`, so none has negative Euler characteristic, and `N` has no ends other than its
cusps (TamenessAndTheCoveringTheorem §4.1); the relative core is then homeomorphic to `M_φ` by
GeometricTopology §8.3.1, item 3. This finite-volume step replaces Thurston's appeal to Stallings'
fibration theorem and is the roadmap's own. The trichotomy is §2.5.

**Checks.**
- *Figure-eight knot.* The figure-eight knot exterior fibres with fibre the once-punctured torus
  and monodromy `(2 1; 1 1)`, pseudo-Anosov; its interior is hyperbolic of volume `2.0298…`.
- *Periodic monodromy.* For `φ` of finite order the groups `ρ_n` are constant up to marking, and
  the argument produces no fixed point with `Λ = Ĉ`; `M_φ` is Seifert fibred.
- *Torus fibres are excluded.* For the torus, `χ = 0`, and Anosov monodromy gives a Sol manifold,
  not hyperbolic.

*Needs:* §§2.4, 2.5, 7.1, 7.3; GeometricallyFiniteKleinianGroups §7.3;
TamenessAndTheCoveringTheorem §§1.4, 4.1; GeometricTopology §§8.3, 8.3.1.

### 7.5 Finite covers and semi-bundles

Prove: let `M` be compact, orientable, irreducible and Haken, with empty or toroidal boundary, and
with a finite cover `M̂` whose interior carries a complete hyperbolic metric of finite volume. Then
the interior of `M` does. Route: pass to a finite regular cover dominating `M̂`
(again hyperbolic, by lifting the metric); by Mostow–Prasad rigidity (GeometricTopology §7.3) each
deck transformation is homotopic to an isometry, the induced homomorphism `π₁M → Isom(ℍ³)` extends
the holonomy of the cover, its kernel is finite (it centralizes a lattice) and torsion-free, hence
trivial, and its image is discrete and torsion-free, so `M` is homotopy equivalent to the
hyperbolic `ℍ³/π₁M`, and homeomorphic to it by GeometricTopology §§8.3, 8.3.1. Deduce the
**semi-bundle case**: if `M` is closed, atoroidal and not Seifert fibred, and is the union of two
twisted interval bundles along their common boundary, then its double cover `M̂` fibring over the
circle is hyperbolic by §7.4, so `M` is hyperbolic. The monodromy of `M̂` is pseudo-Anosov: by
the torus theorem (CharacteristicSubmanifoldsOfThreeManifolds §5.3) `π₁M` contains no `ℤ²`, hence
neither does `π₁M̂ ≤ π₁M`; a periodic monodromy would make `M̂` Seifert fibred, its fibre and a
lift of an infinite-order element of the base orbifold group generating a `ℤ²`, and a reducible
one would give an incompressible torus (§2.5).

**Checks.**
- *Torsion-freeness.* An irreducible `M` with infinite `π₁` is aspherical, so `π₁M` is torsion-free,
  which is what makes the kernel of `π₁M → Isom(ℍ³)` trivial.
- *The Haken hypothesis.* It is used only for Waldhausen's theorem; without it the homotopy
  equivalence `M ≃ ℍ³/π₁M` is not known to be homotopic to a homeomorphism by the methods of this
  roadmap.
- *Semi-bundles.* The union of two twisted interval bundles over the Klein bottle is a torus
  semi-bundle with Sol or Euclidean geometry; the hypothesis `χ(S̄) < 0` of §2.5 for the double
  cover's fibre excludes it.

*Needs:* §§2.5, 7.4; CharacteristicSubmanifoldsOfThreeManifolds §5.3; GeometricTopology §§7.3, 8.3,
8.3.1.

### Dependencies

Layers 2–5; TamenessAndTheCoveringTheorem §§1.4, 4.1, 9.1, 9.4;
GeometricallyFiniteKleinianGroups §§2.1, 4.1, 7.3, 9.1; TeichmullerGeometry §7.4;
CharacteristicSubmanifoldsOfThreeManifolds §5.3; GeometricTopology §§7.3, 8.3, 8.3.1.

## Layer 8: McMullen's contraction theorem

### 8.1 The Poincaré series operator

For a holomorphic covering `π : Y → X` of hyperbolic Riemann surfaces, `X` of finite type, the
*Poincaré series operator* (push-forward) `Θ_{Y/X} : Q(Y) → Q(X)`,
`Θ(q)(x) = Σ_{π(y) = x} q(y)` in local coordinates, on integrable holomorphic quadratic
differentials, has `‖Θ_{Y/X}‖ ≤ 1`: this is GeometricallyFiniteKleinianGroups §7.1 (Bers, Kra) for
weight `−4`, whose proof by the triangle inequality and the change of variables applies verbatim to
the sum over the cosets `H\Γ` when `Y = D/H` and `X = D/Γ`. Prove **McMullen's theorem**
(McMullen, *Amenability, Poincaré series and quasiconformal maps*, Invent. Math. 97 (1989), the Kra
Theta conjecture): `‖Θ_{Y/X}‖ < 1` exactly when the covering is nonamenable, that is, when the deck
action on a fundamental-domain tessellation of `Y` (for a normal covering; the Schreier graph in
general) has positive Cheeger constant. Prove also, from *Iteration on Teichmüller
space*, §2: for coverings determined by a fixed proper incompressible subsurface,
`‖Θ_{Y/X}‖ ≤ c([X]) < 1` with `c` continuous on moduli space (Theorem 2.1); if `‖Θ(φ_n)‖ → 1` for
unit-norm `φ_n`, most of the mass of `|φ_n|` lies in the amenable part, the lift of the liftable
part together with the preimage of the thin part (Theorem 2.2); most of the mass of a unit-norm
differential lies outside the cuspidal thin part, uniformly in the type `(g, n)` (Corollary 2.6);
and inefficiency of pairing on disjoint embedded balls carrying a definite mass bounds the global
pairing below `1` (Corollary 2.9). Route: McMullen's, comparing `Θ` with the Markov operator of the
random walk on the covering and Kesten's criterion; Theorem 2.1 from compactness of the thick part
of moduli space (§1.3) and the continuity of the tessellation in `X`.

**Checks.**
- *Finite coverings.* A finite covering is amenable and `‖Θ‖ = 1`: `Θ` of the pull-back of
  `q ∈ Q(X)` is `deg(π) · q`, and the norm of the pull-back is `deg(π) ‖q‖`.
- *Universal covering.* The universal covering of a closed surface of genus `g ≥ 2` is nonamenable
  (`π₁X` contains a free group of rank two), and `‖Θ_{ℍ²/X}‖ < 1`.
- *Cyclic coverings.* A `ℤ`-covering of a closed surface is amenable, and `‖Θ‖ = 1`.

*Needs:* §§1.2, 1.3; GeometricallyFiniteKleinianGroups §7.1.

### 8.2 The coderivative of the skinning map

Prove (McMullen, *Iteration on Teichmüller space*, §5.2): for `(M, P)` pared with `∂₀M`
incompressible and `X ∈ Teich(∂₀M)`, realized by `N ∈ GF(M, P)`, the coderivative
`dσ_M* : Q(σ_M(X)) → Q(X)` is `Σ_U Θ_{U/X_U}` restricted to `U`, the sum over the components `U` of
the part of the skinning surface `σ_M(X)` seen from `N`, each covering a component `X_U` of `∂_c N`;
so `‖dσ_M‖ ≤ sup_U ‖Θ_{U/X_U}‖ ≤ 1` by §8.1. Each `U → X_U` is a universal covering or a covering
determined by a proper subsurface of a component of `∂₀M`, unless `M` is an interval bundle over a
surface (Proposition 5.2), so by §8.1 (Theorem 2.1 there) `‖dσ_M‖ ≤ c([∂_c N]) < 1` with `c`
continuous on moduli space (Theorem 5.3). For `M` acylindrical the components `U` are discs and
punctured discs, and if `‖dσ_M*(φ)‖` is close to `1` most of the mass of `|φ|` lies over the thin
part of `∂_c N` (Proposition 5.5, from Corollary 2.3).

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]`, the relevant coverings are identities of the boundary
  components and `dσ*` is an isometry, matching §5.5.
- *The coverings alone do not give uniformity.* Theorem 5.3's constant `c([∂_c N])` tends to `1`
  as `∂_c N` acquires short geodesics; uniform contraction needs a second mechanism, the
  inefficiency of the pairing over the geodesic thin part (McMullen, §6).

*Needs:* §§5.2, 5.5, 8.1.

### 8.3 McMullen's theorem and Thurston's fixed-point theorem

Let `(M, P)` be a possibly disconnected pared manifold with `∂₀M` incompressible, `GF(M, P) ≠ ∅`,
and *gluing data* `τ : ∂₀M → ∂₀M` an orientation-reversing fixed-point-free involution such that
`M/τ` is connected (McMullen, *Iteration on Teichmüller space*, §§3.3 and 7). Write `τσ` for the
map `X ↦ τ*(σ_M(X))` of `Teich(∂₀M)` to itself; a fixed point is a solution of the *gluing
problem*. McMullen works with pared manifolds throughout, and treats orbifolds by passing to a
finite regular manifold cover, on which the solution of the gluing problem, if it exists, is
unique and descends (§3.1, Remark). Prove **McMullen's contraction theorem** (Theorem 1.2), for
`M` not an interval bundle over a surface:

1. if `(M, P)` is acylindrical, `‖dσ_M‖ ≤ c < 1` on `Teich(∂₀M)`, with `c` depending only on the
   topology (Corollary 6.2), so every gluing problem for `M` has a solution (Corollary 6.3);
2. in general `‖d(τσ)^k_X‖ < c([X]) < 1` for some `k` depending only on the topology, with `c`
   continuous on moduli space (Theorem 5.3 and the remark after it: contraction from one component
   propagates to the others under iteration);
3. either `τσ` has a fixed point, or the conformal boundaries of `(τσ)ⁿ(X)` develop short geodesics
   bounding cylinders that `τ` joins into an essential torus in `M/τ`; so the gluing problem has a
   solution if and only if `M/τ` is atoroidal, every `π₁`-injective torus being homotopic into
   `P/τ` (Theorem 7.1).

Route for (1): the inefficiency of the pairing over the geodesic thin part (Theorem 6.1: around a
point lying over the geodesic thin part there is an embedded ball on which the efficiency of the
pairing of `φ ∈ Q(σ(∂N))` with `dσ(μ)` is at most `C(∂₀M) < 1`), combined with §8.2 (the mass of
an efficiently paired `φ` lies over the thin part), Corollary 2.6 (not over the cusps) and
Corollary 2.9 (§8.1). Route for (3): McMullen's §7, from (2) and Mumford compactness (§1.3): an
orbit that does not converge leaves every compact set of moduli space, and the short curves give
cylinders joined by `τ` (Proposition 7.2), applying the compactness theorem (§6.2) to the
acylindrical pieces of the characteristic submanifold
(CharacteristicSubmanifoldsOfThreeManifolds §6.4). The fixed point is unique: along the Teichmüller geodesic between two fixed points, (2)
shortens the distance after `k` iterates, `c` being bounded below `1` on the compact image of the
geodesic in moduli space. For the orbifolds of §5.1, apply the theorem to a finite regular manifold
cover with the lifted gluing data; the unique fixed point is invariant under the deck group, so it
lies in the fixed locus of §1.4, which is the Teichmüller space of the boundary 2-orbifolds.

**Checks.**
- *Interval bundles are excluded.* For `M = S̄ × [0, 1]` and `τ` gluing the two ends by `φ`, `τσ`
  is the isometry induced by `φ` on `Teich(S)`, up to conjugation: it has a fixed point exactly
  when `φ` is isotopic to a periodic map, when `M/τ` is Seifert fibred, and none for pseudo-Anosov
  `φ`, although then `M/τ` is hyperbolic (§7.4). The double limit theorem replaces the fixed point
  there.
- *Atoroidality is needed.* If `τ` glues the two boundary circles of an essential annulus of `M`
  into a torus, the orbit of `τσ` pinches the core curve and has no fixed point, consistently with
  `M/τ` toroidal.
- *Acylindrical case.* With `(M, P)` acylindrical, (1) and the completeness of `d_T` give the fixed
  point by the contraction mapping principle for every `τ`. That `M/τ` is then atoroidal in
  McMullen's sense is consistent with (3): an essential torus would meet `∂₀M` in essential
  cylinders of `M`, which acylindricity excludes.

*Needs:* §§1.3, 1.4, 5.5, 6.2, 8.1, 8.2; CharacteristicSubmanifoldsOfThreeManifolds §6.4.

### Dependencies

Layers 1, 5, 6; GeometricallyFiniteKleinianGroups §7.1;
CharacteristicSubmanifoldsOfThreeManifolds §6.4.

## Layer 9: the gluing theorem

### 9.1 Gluing along whole boundary components

Prove **Thurston's gluing theorem**: with `(M, P)` and `τ` as in §8.3, suppose that `M/τ` is
atoroidal in McMullen's sense and that no component of `M` is an interval bundle over a surface
whose `∂I`-subbundle lies in `∂₀M`. Then `M/τ`, with parabolic locus the image of `P`, carries a
complete hyperbolic structure of finite volume whose cusps are the image of `P`. Route: at the fixed
point `X` of `τσ` (§8.3), for each component `S` of `∂₀M` the conformal structure of `N_X` on
`τ(S)` is the skinning structure seen across `S`, so the component of `Ω(ρ(π₁S))` precisely
invariant in one factor is the complement of the one precisely invariant in the other; the first
combination theorem along `ρ(π₁S)` (§5.4) glues components of `M` along `S` and `τ(S)` when these
lie in different components of the partially glued manifold, and the second (HNN) form glues
otherwise. Every maximal parabolic subgroup meeting `ρ(π₁S)` lies in it, because `P` meets `S` only
along `∂S` (§5.4's hypothesis). The Kleinian manifold of the result is `M/τ` minus the image of `P`
(§5.4), with empty conformal boundary, so the group has finite covolume
(GeometricallyFiniteKleinianGroups §4.4). When every component of `M` is an interval bundle whose
`∂I`-subbundle is `∂₀M`, `M/τ` is a mapping torus or a semi-bundle and the conclusion is §§7.4–7.5
instead; McMullen's theorem applies as soon as one component is not of this kind (§8.3, item 2).

**Checks.**
- *Doubling.* For `M` acylindrical with incompressible boundary of genus at least two, `P = ∅`,
  and `τ` the identity from `∂M` to the boundary of a second copy, the fixed point is the Fuchsian
  structure of the totally geodesic boundary (§5.5's Check) and the glued manifold is the double,
  closed hyperbolic.
- *Toroidal gluings are excluded.* A gluing producing a `ℤ²` not conjugate into `P`, such as gluing
  the two ends of an essential annulus into a torus, violates the hypothesis on `M/τ`.

*Needs:* §§5.4, 7.4, 7.5, 8.3; GeometricallyFiniteKleinianGroups §4.4.

### 9.2 Equivariant gluing

Prove: if a finite group `G` acts on `(M, P)` by homeomorphisms commuting with `τ`, then the fixed
point of `τσ` is `G`-invariant (by uniqueness, §8.3), and the glued Kleinian group of §9.1 is
normalized by Möbius and anti-Möbius transformations realizing `G`, which together with it form an
extended Kleinian group whose quotient orbifold is `(M/τ)/G`. Route: a `G`-invariant point of
`Teich(∂₀M)` gives a `G`-invariant point of `GF(M, P)` (§5.2), so for each `g ∈ G` the
representation twisted by `g` is conjugate to `ρ` by a unique Möbius or anti-Möbius map (unique
because a non-elementary Kleinian group has trivial centralizer); uniqueness gives a homomorphism
from the extension of `G` by `π₁(M/τ)`, whose image contains a non-elementary Kleinian group with
finite index and is therefore discrete. The quotient is `(M/τ)/G` because the Kleinian manifold of
the glued group is `G`-equivariantly the one assembled in §9.1 from the `G`-invariant realization
of the pieces. In the interval-bundle case the same holds with Mostow–Prasad rigidity
(GeometricTopology §7.3) in place of uniqueness of the fixed point.

**Checks.**
- *Reflections.* For `G = ℤ/2` acting on the double `DM` by the reflection, the invariant structure
  makes the fixed surface totally geodesic, and the extended group contains reflections in planes,
  recovering the totally geodesic boundary of `M`.
- *Uniqueness is needed.* For an interval bundle glued by a periodic map, `τσ` has a
  positive-dimensional fixed set, and a finite group acting on it need not fix a point of it; the
  interval bundle exclusion of §8.3 is what makes the fixed point unique.

*Needs:* §§5.2, 8.3, 9.1; GeometricTopology §7.3.

### Dependencies

Layers 5, 7, 8; GeometricallyFiniteKleinianGroups §4.4; GeometricTopology §7.3.

## Layer 10: reflection orbifolds and the orbifold trick

### 10.1 Patterned manifolds and their reflection orbifolds

A *patterned manifold* `(M, m, κ)` is a compact orientable irreducible 3-manifold `M` with a
complete useful boundary pattern `m` (CharacteristicSubmanifoldsOfThreeManifolds §1.4), whose
members are the *faces* and whose pairwise intersections are the *edges*, and a labelling `κ` of the
faces as *mirror*, *parabolic* or *free*, such that:

- every parabolic face is a torus, an annulus, or a disc with four edges (a *rectangle*);
- no two parabolic faces meet, and no two free faces meet (two free faces sharing an edge are one
  face);
- edges between a free and a parabolic face are allowed: a free face may meet a parabolic annulus
  along a whole boundary circle, or a parabolic rectangle or annulus along an arc.

The *reflection orbifold* `O(M, m, κ)` has underlying space `M` minus the parabolic faces; each
mirror face is a reflector, each edge between two mirror faces a corner reflector of angle `π/2`
and each vertex of three mirror faces a corner of type `(2, 2, 2)`; each free face `F` is a
boundary 2-orbifold, with reflector boundary along its edges with mirror faces, a corner reflector
of angle `π/2` at each vertex where two such edges meet, and a cusp along each edge with a
parabolic face. Prove that its Euler characteristic is `χ(|F|) − c/4 − p/2`, for `|F|` the
underlying compact surface, `c` the number of corners and `p` the number of edges with parabolic
faces that are arcs (an edge that is a whole circle contributes nothing). The *Davis cover*
`M̂ = M × (ℤ/2)^k/∼`, for `k` the number of mirror faces and `(x, a) ∼ (x, a + e_j)` for `x` in the
`j`-th mirror face (Davis, *Groups generated by reflections and aspherical manifolds not covered by
Euclidean space*, Ann. of Math. 117 (1983)), is a compact orientable 3-manifold, the copies of `M`
meeting four around each edge between mirror faces and eight around each vertex of three mirror
faces, on which `(ℤ/2)^k` acts with quotient `O(M, m, κ)`; so the orbifold is good. Let `P̂ ⊆ ∂M̂`
be the union of the lifts of the parabolic faces: a torus face lifts to tori, an annulus to annuli or
tori according as its boundary circles lie in free or in mirror faces, and a rectangle to tori (four
mirror sides) or annuli (sides mirror, mirror, mirror, free, or mirror, free, mirror, free). The rest
of `∂M̂` is the union of the lifts of the free faces. Say `(M, m, κ)` is of *hyperbolic type* when
`(M̂, P̂)` is a pared manifold (Convention 3) whose free part `∂M̂ ∖ int P̂` is incompressible with
every component of negative Euler characteristic, and `π₁M̂` is not virtually abelian. Prove that
usefulness of `m` makes `M̂` irreducible: a disc with sides in mirror faces meeting the edges at most
three times lifts to spheres in `M̂`, which bound balls because the disc bounds a disc in `∂M`
meeting the edges in a cone.

Prove that the following 2-suborbifolds, when essential (not admissibly parallel into `∂M`), lift
to essential tori or to essential cylinders with boundary in `P̂`, and so are excluded by hyperbolic
type: tori; annuli with each boundary circle in a mirror or a parabolic face; *squares*, discs whose
boundary crosses four edges with all four sides in mirror faces; discs with sides mirror, mirror,
mirror, parabolic; and discs with sides mirror, parabolic, mirror, parabolic. These are the
Euclidean 2-orbifolds with boundary in mirror and parabolic faces that a right-angled pattern
produces (Euler characteristic `0` in the formula above, a parabolic side counting `−1/2`).
Euclidean 2-suborbifolds with a free side, such as the vertical annuli and rectangles of an
interval bundle over a free face, are allowed: they lift to cylinders with boundary in the free
part.

**Checks.**
- *The cube.* The cube with six mirror faces is the Euclidean cube orbifold: the disc separating two
  opposite faces has its four sides in the four other faces and is an essential square, so the cube
  is not of hyperbolic type.
- *The dodecahedron.* The dodecahedron with twelve mirror faces has no essential squares (no
  prismatic 4-circuits) and is of hyperbolic type; it is realized by the right-angled hyperbolic
  dodecahedron.
- *Pants times an interval.* `M = P₀ × [0, 1]`, for `P₀` a pair of pants, with `P₀ × {0}` and
  `P₀ × {1}` mirror and the three annuli `∂P₀ × [0, 1]` parabolic, has `π₁M = F₂` with no `ℤ²`, no
  square and no annulus with boundary in mirror faces (the two mirror faces do not meet, and every
  simple closed curve of `P₀` is peripheral). It is not of hyperbolic type: its Davis cover is
  `P₀ × S¹` with `P̂ = ∂P₀ × S¹`, and `π₁ = F₂ × ℤ` has `ℤ²` subgroups `⟨g, t⟩`, `g` nonperipheral,
  conjugate into no boundary torus. The essential suborbifold is the disc `α × [0, 1]`, `α` an arc of
  `P₀` joining two boundary circles, with sides mirror, parabolic, mirror, parabolic; its lift is
  the essential annulus `α̂ × S¹`.
- *Free faces.* `F × [0, 1]` with `F × {0, 1}` free and `∂F × [0, 1]` parabolic, `F` a compact
  surface with `χ(F) < 0`, is of hyperbolic type: its Davis cover is itself, the pared manifold
  of §5.3's quasi-Fuchsian groups.

*Needs:* §§1.4, 5.1; CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 1.5.

### 10.2 Andreev's theorem

Prove **Andreev's theorem** in the right-angled case (Andreev, *On convex polyhedra in Lobachevskii
spaces* and *On convex polyhedra of finite volume in Lobachevskii space*, Math. USSR Sb. 10 and 12
(1970); Thurston's notes, Theorem 13.6.1, whose proof is not given there; the corrected proof of
Roeder–Hubbard–Dunbar, *Andreev's theorem on hyperbolic polyhedra*, Ann. Inst. Fourier 57 (2007)): a
patterned ball `(B³, m, κ)` with no free faces, of hyperbolic type, is the reflection orbifold of a
right-angled hyperbolic polyhedron of finite volume, unique up to isometry, whose ideal vertices
are the parabolic faces. On a ball every parabolic face is a rectangle with four mirror sides (an
annulus would be compressed by a disc meeting no edge), the link of a four-valent ideal vertex.
Prove that hyperbolic type for such balls is Andreev's combinatorial hypothesis in the right-angled
case: no prismatic 3-circuit (usefulness), no prismatic 4-circuit (no essential square), and the
pattern not that of a tetrahedron or a triangular prism (their Davis covers have virtually abelian
fundamental group).

**Checks.**
- *Prismatic circuits.* The cube and the pentagonal prism fail the hypothesis (the latter through
  the square formed by its top, bottom and two non-adjacent sides), consistently with the
  nonexistence of right-angled hyperbolic cubes and pentagonal prisms.
- *Tetrahedra.* A tetrahedron cannot be right-angled in `ℍ³`: each face would be a hyperbolic
  triangle with three right angles (the corners are octants), of area `π − 3π/2 < 0`. Its pattern
  is useful, and it is excluded by hyperbolic type: its Davis cover is the 3-sphere, tiled by the
  sixteen coordinate orthants of `ℝ⁴` intersected with `S³`, with trivial fundamental group.
- *Hyperideal vertices are not used.* Bao–Bonahon, *Hyperideal polyhedra in hyperbolic 3-space*,
  Bull. Soc. Math. France 130 (2002), Theorem 1, classifies polyhedra all of whose vertices are
  ideal or hyperideal, by their dihedral angles; a patterned ball with some free faces is a
  polyhedron with finite vertices as well, outside that theorem, and a free face of a geometrically
  finite reflection orbifold need not lie in a truncation plane.

*Needs:* §10.1.

### 10.3 Cutting, refining and unmirroring

Prove the **cutting lemma**. Let `(M, m, κ)` be of hyperbolic type with no free faces, and `S` a
properly embedded two-sided admissible surface, essential with respect to `m`
(CharacteristicSubmanifoldsOfThreeManifolds §1.4), with `∂S` in the mirror and parabolic faces,
transverse to the edges and meeting each parabolic face in essential arcs and circles, every
component of `S` of negative Euler characteristic as a 2-orbifold (a crossing of `∂S` with an edge
between mirror faces a corner, an arc of `∂S` in a parabolic face a cusp). Let `M' = M ∖∖ S` with
the induced useful pattern `m'` (CharacteristicSubmanifoldsOfThreeManifolds §1.4), and `κ'` labelling
the two copies `S', S''` of `S` free and the other faces as `κ` does; parabolic faces cut by `∂S`
are again tori, annuli and rectangles. Then `(M', m', κ')` is of hyperbolic type with free faces
`S', S''`. Route: the lift `Ŝ` of `S` to the Davis cover `M̂` is incompressible and
`∂`-incompressible, and the Davis cover of `(M', m', κ')` is a union of components of `M̂ ∖∖ Ŝ`, each
`π₁`-injective; a `ℤ²` or an essential cylinder in a component is conjugate, or homotopic relative
to its boundary, into `P̂` in `M̂`, and making the homotopy transverse to `Ŝ`, whose intersection
with `P̂` consists of essential arcs and circles, its preimage of `Ŝ` consists of inessential
pieces that can be removed, so the homotopy lies in the component and ends in the cut parabolic
faces; the lifts of `S', S''` are copies of `Ŝ`, incompressible with negative Euler characteristic.

Prove the **refinement lemma**. Let `(M, m, κ)` be of hyperbolic type with free faces `F`, all
incompressible, and `M` Haken or a ball. Then there is a finite system `𝒞` of disjoint simple closed
curves and properly embedded arcs in `F`, the arcs ending on edges between `F` and mirror faces away
from vertices, such that the pattern `m⁺ = m ∪ 𝒞` (the pieces of `F ∖ 𝒞` as new faces) is useful and,
with every piece of `F ∖ 𝒞` labelled mirror, `(M, m⁺, κ⁺)` is of hyperbolic type with no free faces.
Route, the roadmap's own: choose `𝒞` cutting each free face into pieces of negative Euler
characteristic, discs among them having at least five corners, so that every essential arc or
closed curve of `F` either meets `𝒞` essentially or is parallel to an element of `𝒞`; then move
`𝒞` by a homeomorphism of the free faces so that no element of `𝒞` is joined to an element of `𝒞` by
a vertical annulus or rectangle of the characteristic submanifold of `M` relative to `F`
(CharacteristicSubmanifoldsOfThreeManifolds §6.4, in its boundary-pattern form); a high power of a
pseudo-Anosov homeomorphism of a free face (§2.4, through a finite surface cover of the 2-orbifold)
does this when the face carries one, and the small faces that carry none, such as discs with five
corners, have finitely many arcs to check. An essential Euclidean suborbifold of `O(M, m⁺, κ⁺)` from
the list of §10.1 either crosses no element of `𝒞`, and is then a Euclidean suborbifold of
`O(M, m, κ)` with free sides, isotopic into that characteristic submanifold and with its free sides
parallel into `𝒞`, which the choice excludes; or it crosses `𝒞`, and the right-angled corners it
gains force it to be a square cutting off a neighbourhood of an arc of an edge, which the five-corner
condition makes admissibly parallel into `∂M`.

Prove the **unmirroring lemma**. Let `(M, m⁺, κ⁺)` be of hyperbolic type with no free faces, with
`O(M, m⁺, κ⁺)` the quotient of `ℍ³` by an extended Kleinian group `Γ` generated by reflections, of
finite covolume, and let `𝔉` be a set of mirror faces whose union `F` is a subsurface of `∂M`, any
two faces of `𝔉` that meet doing so at right angles. Let `(M, m, κ)` have `F` as free faces, the
edges inside `F` erased, and otherwise agree. Then `O(M, m, κ)` is geometrically finite hyperbolic:
it is a point of the deformation space of §5.1 with mirrors totally geodesic and meeting at right
angles, parabolic faces cusps and conformal boundary `F`. Route: the planes containing the lifts of
the faces of `𝔉` meet only at right angles along lifts of edges inside `F`, so each component `C` of
the complement of their union is convex; its stabilizer `Γ_C` is generated by the reflections in the
other faces of the tiles in `C`, and `C/Γ_C` is `O(M, m⁺, κ⁺)` cut open along `F`, a convex
orbifold of finite volume with boundary `F`. So `Γ_C` is geometrically finite
(GeometricallyFiniteKleinianGroups §4.3: its convex core lies in `C/Γ_C`); `ℍ³/Γ_C` retracts onto
`C/Γ_C` by the nearest-point projection, and the discs bounded on `Ĉ` by the circles of the planes
of the lifts of `F` cover `Ω(Γ_C)`, discs of faces meeting at right angles overlapping, so the
conformal boundary is `F` with the edges inside it erased.

**Checks.**
- *Unmirroring a totally geodesic boundary.* For `M` with a hyperbolic structure with totally
  geodesic boundary, the reflection orbifold with `∂M` mirror has finite volume, and unmirroring
  `∂M` returns the geometrically finite structure of `int M` whose convex core is `M`, Fuchsian on
  each boundary component.
- *Mirroring alone fails.* The pentagonal prism with its top free and the other six faces mirror is
  of hyperbolic type: it is the orbifold of the Fuchsian group of the right-angled pentagon extended
  by the reflection in its plane, whose conformal boundary is the top. Labelling the top mirror
  creates the essential square through top, bottom and two non-adjacent sides; equivalently, the
  five side planes cannot all be orthogonal to a second plane besides the bottom one. A refinement
  of the top by an arc is needed before Andreev's theorem applies.
- *Products.* For `S × [0, 1]` with `S` closed and both ends free, refined by pants decompositions
  `𝒞₀` of `S × {0}` and `𝒞₁` of `S × {1}` with no common curve, the mirrored orbifold is the convex
  core of a quasi-Fuchsian manifold bent along `𝒞₀` and `𝒞₁` with exterior angle `π/2`, its faces
  meeting at right angles (Bonahon–Otal, *Laminations mesurées de plissage des variétés
  hyperboliques de dimension 3*, Ann. of Math. 160 (2004)); unmirroring returns the quasi-Fuchsian
  manifold.
- *The Euler characteristic hypothesis in the cutting lemma.* Cutting along a square disc would
  create free faces that are squares, of Euler characteristic `0`; the hypothesis excludes such
  cuts.

*Needs:* §§2.4, 5.1, 10.1; CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 6.4;
GeometricallyFiniteKleinianGroups §4.3.

### 10.4 The orbifold trick

Prove **Thurston's orbifold trick** in the form used by McMullen (*Iteration on Teichmüller space*,
the paragraph before Theorem 1.1: by an orbifold trick using Andreev's theorem one need only glue
along entire boundary components) and Kent (*Skinning maps*, introduction: the part of the boundary not being
glued is turned into an array of mirrors). Let `(M, m, κ)` be of hyperbolic type with no free faces, `S` as in
the cutting lemma of §10.3 and `(M', m', κ')` the cut patterned manifold. If `O(M', m', κ')` is
geometrically finite hyperbolic, then `O(M, m, κ)` is a finite-volume hyperbolic orbifold, with
mirrors totally geodesic and meeting at right angles and parabolic faces cusps. The point is that
the free faces `S', S''` are entire boundary components of `O(M', m', κ')`, every other face being a
mirror or a cusp, although in `M'` they are subsurfaces of `∂M'`: gluing `M'` along subsurfaces is
gluing the orbifold along entire boundary components, with gluing data `τ` exchanging `S'` and
`S''`. Route: the Davis cover `M̂` of `O(M, m, κ)` restricts over `O(M', m', κ')` to a finite regular
manifold cover `M̂'`, possibly disconnected, with pared structure the lifts of the parabolic faces,
free part the lifts `Ŝ', Ŝ''`, gluing data `τ̂` lifting `τ`, `M̂'/τ̂ = M̂`, and the deck group
`(ℤ/2)^k` commuting with `τ̂`. Hyperbolic type makes `M̂` atoroidal in McMullen's sense. If some
component of `M̂'` is not an interval bundle with `∂I`-subbundle in `Ŝ' ∪ Ŝ''`, §§9.1–9.2 give an
extended Kleinian group of finite covolume with quotient `O(M, m, κ)`; if every component is such an
interval bundle, `M̂` is a surface bundle or semi-bundle over the circle, atoroidal and not Seifert
fibred, and §§7.4–7.5 with §9.2's interval-bundle clause give the same.

**Checks.**
- *Gluing along a subsurface.* For `M = M₁ ∪_A M₂` glued along a subsurface `A` of the boundaries
  with the rest of `∂M₁` and `∂M₂` mirror, `A` is a whole boundary component of each reflection
  orbifold, and the gluing theorem applies to the reflection orbifolds, though not to `M₁` and
  `M₂` with `A` a proper subsurface of their boundary.
- *Fibres.* For a closed manifold fibring over the circle with fibre `S`, `M'` is `S × [0, 1]` with
  both ends free, an interval bundle; the double limit theorem (§7.4) replaces McMullen's theorem.
- *Squares obstruct.* If `O(M, m, κ)` contained an essential square through `S`, the iteration
  of §8.3 would pinch the curve it cuts on `S`; hyperbolic type excludes this.

*Needs:* §§7.4, 7.5, 9.1, 9.2, 10.1, 10.3.

### Dependencies

Layers 1, 2, 5, 7, 9; CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 1.5, 6.4;
GeometricallyFiniteKleinianGroups §4.3.

## Layer 11: induction over a hierarchy

### 11.1 Hierarchies of patterned manifolds

Prove: (1) every compact irreducible `M` that is Haken and not a ball contains a properly embedded
two-sided surface `S`, not a sphere, that is either incompressible and `∂`-incompressible and not
`∂`-parallel, or a compressing disc of `∂M`; (2) there is a complexity `c(M)`, a well-ordered
invariant of the underlying manifold, independent of any boundary pattern, with `c` of each
component of `M ∖∖ S` less than `c(M)` for every such `S`, the minimal value being that of the
ball (Haken; GeometricTopology §8.3.1, item 1, the normal-surface complexity of hierarchies); and
(3) if `(M, m, κ)` is of hyperbolic type with no free faces, every such `S` in general position with
respect to `m` satisfies the hypotheses of the cutting lemma of §10.3. Route for (3): `S` is
essential with respect to `m`, a pattern `∂`-compression being in particular a `∂`-compression; a
component of nonnegative Euler characteristic as a 2-orbifold is a disc meeting the edges at most
four times or meeting parabolic faces, or an annulus, torus or Klein bottle meeting no edge; a disc
with at most three crossings is inessential by usefulness, and the others are in §10.1's list and
excluded by hyperbolic type; a compressing disc of `∂M` is not admissibly parallel into `∂M`.

**Checks.**
- *Balls end the hierarchy.* Every sequence of cuts reaches balls, which §10.2 realizes once they
  carry a pattern with no free faces.
- *Parabolic faces are cut.* For the exterior of a hyperbolic knot with its boundary torus
  parabolic, the first surface may be a minimal-genus Seifert surface, whose boundary lies in the
  parabolic face; cutting turns the torus into a parabolic annulus between the two free copies of
  the Seifert surface, meeting them along circles.
- *Handlebodies.* For a genus-two handlebody the surfaces of (1) are compressing discs, and two
  cuts reach a ball; the hypotheses of §10.3 then require each disc to cross at least five edges.

*Needs:* §§10.1, 10.3; GeometricTopology §8.3.1; CharacteristicSubmanifoldsOfThreeManifolds §1.4.

### 11.2 Thurston's theorem for patterned and pared manifolds

Prove **Thurston's hyperbolization theorem for patterned manifolds**, in two parts, for
`(M, m, κ)` of hyperbolic type with `M` Haken or a ball and every free face incompressible:

- (A) if there are no free faces, `O(M, m, κ)` is a finite-volume hyperbolic orbifold, with mirrors
  totally geodesic and meeting at right angles and parabolic faces cusps;
- (B) in general, `O(M, m, κ)` is geometrically finite hyperbolic, with in addition the free faces
  as conformal boundary.

Route: induction on `c(M)` of §11.1, proving at each value first (A), from (B) at smaller values,
then (B), from (A) at the same value. For (A): if `M` is a ball, §10.2; otherwise cut along `S`
of §11.1, so that `(M', m', κ')` is of hyperbolic type with free faces `S', S''` (§10.3), every
component of `M'` has smaller complexity, (B) makes `O(M', m', κ')` geometrically finite
hyperbolic, and the orbifold trick (§10.4) glues it. For (B): refine the free faces (§10.3) to a
pattern `m⁺` on the same `M` with no free faces and of hyperbolic type; (A) at the same value of `c`
applies, `c` being independent of the pattern; and the unmirroring lemma (§10.3) frees the pieces
of `F` at once. The induction is the roadmap's own assembly of Thurston's: McMullen and Kent
describe the reduction of each step to gluing along entire boundary components, and the refinement
lemma is how this roadmap supplies the geometrically finite structures on the cut pieces, whose
free faces may carry essential annuli and so cannot all be mirrored.

Deduce **Thurston's theorem for pared manifolds** (Morgan's account): for every pared `(M, P)` with
`M` Haken and `π₁M` not virtually abelian, `GF(M, P) ≠ ∅`. Route: if `∂₀M` is incompressible, its
components have negative Euler characteristic (an annulus of `∂₀M` between annuli of `P` would join
their cores by an essential cylinder, and the torus components of `∂M` lie in `P`); label the
complete pattern of `(M, P)` with `P` parabolic and `∂₀M` free; there are no mirror faces, the Davis
cover is `(M, P)` itself, and it is of hyperbolic type exactly by the pared conditions, so (B)
applies. If `∂₀M` is compressible, cut along compressing discs disjoint from `P` until the pieces
have incompressible `∂₀`; the pieces are pared manifolds with incompressible `∂₀`, balls, and solid tori
with `P` one annulus whose core generates `π₁` (an annulus of `P` winding more than once, or two
annuli, would give an essential cylinder). The last two are realized directly, by the trivial group
and a parabolic cyclic group, whose Kleinian manifold is a solid torus with one cusp annulus. Recombine by the Klein–Maskit combination theorems (GeometricallyFiniteKleinianGroups §8.1):
a separating disc gives a free product, a nonseparating one an HNN extension with trivial
associated subgroup, the boundary circle of the disc giving the precisely invariant circle through
points of `Ω` of both factors. Deduce, with §5.2, that `GF(M, P) ≅ Teich(∂₀M)` for `∂₀M`
incompressible.

**Checks.**
- *Interval bundles.* `(S̄ × [0, 1], ∂S̄ × [0, 1])` is pared and of hyperbolic type with free ends;
  (B) is reached by refining both ends (§10.3's product Check), and `GF = QF(S)` (§5.3).
- *Seifert fibred spaces are not pared.* For `S̄ × S¹` with `S̄` a pair of pants and `P = ∂`, the
  vertical annulus over an essential arc joining two boundary components has boundary in `P` and is
  not homotopic into `P`; the theorem does not apply, and `S̄ × S¹` has no finite-volume hyperbolic
  structure.
- *Trefoil exterior.* With `P = ∂M`, the cabling annulus violates the annulus condition; the
  trefoil exterior is not hyperbolic.

*Needs:* §§5.2, 5.3, 10.2, 10.3, 10.4, 11.1; GeometricallyFiniteKleinianGroups §8.1.

### 11.3 Closed Haken manifolds

Prove **Thurston's hyperbolization theorem for closed Haken manifolds** (`Suggested.lean`:
`isHyperbolic_of_isClosedHaken`): a closed connected orientable Haken 3-manifold that is atoroidal
and not Seifert fibred carries a hyperbolic metric for its given smooth structure, unique up to
isometry; and a closed connected orientable Haken 3-manifold is hyperbolic exactly when `π₁M`
contains no `ℤ²` (`isHyperbolic_iff_noZSq_of_isClosedHaken`). Route: `π₁M` contains no `ℤ²` by the
torus theorem for Haken manifolds (CharacteristicSubmanifoldsOfThreeManifolds §5.3), so `M` with the
empty pattern is of hyperbolic type (its Davis cover is `M`, and `(M, ∅)` is pared, the annulus
condition being vacuous); §11.2 (A) gives a finite-volume hyperbolic structure with no cusps, a
closed hyperbolic manifold homeomorphic to `M`; GeometricTopology §11.2 turns the homeomorphism
into a diffeomorphism, and Mostow rigidity (GeometricTopology §7.2) gives uniqueness. Concretely the
first step cuts `M` along a closed incompressible surface `S`: `M ∖∖ S` with both copies of `S` free
is realized by §11.2 (B), through a refinement of `S', S''`, and glued by §9.1 when it is not an
interval bundle; if it is a product, `M` fibres with pseudo-Anosov monodromy (§2.5) and §7.4
applies; if it is a union of twisted interval bundles, §7.5. Conversely a closed hyperbolic
manifold has no `ℤ²` (GeometricTopology §7.2). This is the form that
SuturedManifoldsAndTautFoliations §9.6 uses, which GeometrizationAndItsConsequences §3.5 derives through Ricci flow.

**Checks.**
- *Small Seifert spaces.* The Seifert fibred space over `S²(2, 3, 7)` with Euler number zero is a
  surface bundle with periodic monodromy: closed, Haken, atoroidal in the embedded sense and not
  hyperbolic. It is excluded by "not Seifert fibred", and in the `ℤ²` form by the `ℤ²` generated by
  the fibre and a lift of an infinite-order element of the base orbifold group.
- *Non-Haken manifolds.* The Weeks manifold is closed hyperbolic and not Haken; the theorem does not
  reach it, and GeometrizationAndItsConsequences §3.5 does.
- *Toroidal manifolds.* A torus bundle with Anosov monodromy is Haken and toroidal; it is a Sol
  manifold, not hyperbolic.

*Needs:* §§2.5, 7.4, 7.5, 9.1, 11.2; CharacteristicSubmanifoldsOfThreeManifolds §5.3;
GeometricTopology §§7.2, 11.2.

### 11.4 Torus boundary

Prove **Thurston's hyperbolization theorem with torus boundary** (`Suggested.lean`:
`isFiniteVolumeHyperbolic_of_hasTorusEnds`): a noncompact torus-ended connected orientable
irreducible 3-manifold `N` that is atoroidal and not Seifert fibred carries a complete hyperbolic
metric of finite volume, unique up to isometry; equivalently, so does the interior of a compact
connected orientable irreducible `M` with nonempty boundary a union of tori, atoroidal and not
Seifert fibred. Route: a compact core `M` of `N` (GeometrizationAndItsConsequences §1.3) is
irreducible, atoroidal and not Seifert fibred with nonempty torus boundary, so it is not a solid
torus and is Haken (Convention 2); `(M, ∂M)` is pared by the topological characterization of
CharacteristicSubmanifoldsOfThreeManifolds §5.3, every incompressible torus being `∂`-parallel and
every incompressible annulus with boundary in `∂M` being parallel into `∂M` (an essential one would
make the characteristic submanifold all of `M`, CharacteristicSubmanifoldsOfThreeManifolds §6.4, so
`M` Seifert fibred). With the boundary tori as parabolic faces and no other faces, `M` is of
hyperbolic type (its Davis cover is `(M, ∂M)`), and §11.2 (A) gives a finite-volume hyperbolic
structure on `int M ≅ N` whose cusps are the boundary tori; GeometricTopology §11.2 for smoothness,
and uniqueness by Mostow–Prasad (GeometricTopology §7.3).

**Checks.**
- *Figure-eight and Whitehead link exteriors.* Atoroidal and not Seifert fibred: hyperbolic, of
  volumes `2.0298…` and `3.6638…`.
- *`T² × ℝ`.* Torus-ended, atoroidal, Seifert fibred: excluded, as it must be.
- *Compact `N`.* With no ends the statement is the closed case, which needs the Haken hypothesis
  in this roadmap; `¬ CompactSpace N` is assumed.

*Needs:* §11.2; GeometrizationAndItsConsequences §1.3;
CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 6.4; GeometricTopology §§7.3, 11.2.

### 11.5 Totally geodesic boundary

Prove: if `(M, P)` is pared acylindrical (Thurston's definition, Convention 3) with `∂₀M ≠ ∅` and
`π₁M` not virtually abelian, then `M ∖ P` carries a complete hyperbolic metric of finite volume
with totally geodesic boundary `∂₀M ∖ ∂P`, unique up to isometry (Thurston; the statement of
GeometrizationAndItsConsequences §5.3, and for `P = ∅` of §5.2, which prove it from geometrization).
First prove the **doubling lemma**: for `(M, P)` pared with `∂₀M` incompressible, the following are
equivalent:

- `(M, P)` is pared acylindrical;
- there is no essential embedded annulus with boundary in `∂₀M` and no essential embedded
  *rectangle*, a disc meeting `P` in two essential arcs of annuli of `P` and `∂₀M` in two arcs;
- the double `DM` of `M` along `∂₀M`, with the tori `DP` (doubles of the annuli of `P` and two
  copies of each torus of `P`), is a pared manifold, and so is the Davis cover of the patterned
  manifold below, which finitely covers `DM`.

Route: an essential cylinder `C` in `M` doubles to a torus `C ∪ C̄` in `DM`, `π₁`-injective by the
normal form for the amalgam `π₁DM = π₁M *_{π₁∂₀M} π₁M̄` and conjugate into no torus of `DP` because
`C` is not homotopic into `∂M`; an essential annulus `A` gives such a cylinder, and so does an
essential rectangle `R` with sides on annuli `A₁, A₂` of `P` (possibly equal), through the cylinder
`R ∪ A₂' ∪ R̄ ∪ A₁'` formed with `A₁, A₂` cut open along the sides of `R` (for
`(P₀ × [0, 1], ∂P₀ × [0, 1])` and the rectangle `α × [0, 1]`, the figure-eight cylinder of
Convention 3). Conversely an essential torus or annulus of `DM`, or a Seifert fibration of it,
which the torus theorem and the characteristic submanifold
(CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 6.4) produce from a non-peripheral `ℤ²` or an essential cylinder, is put in minimal position
with respect to `∂₀M`, and meets `M` in essential annuli with boundary in `∂₀M` or essential
rectangles, or lies in one copy of `M`, where the pared conditions exclude it; in the Seifert case
`∂₀M` is horizontal (it has negative Euler characteristic), `M` is an interval bundle over it, and
a vertical cylinder over a nonperipheral closed curve is essential.

Then label the complete pattern of `(M, P)` with every component of `∂₀M` a mirror and `P`
parabolic: the annuli of `P` become annuli between mirror faces and the pattern has no corners; by
the doubling lemma it is of hyperbolic type. §11.2 (A) makes `O` a finite-volume hyperbolic
reflection orbifold, whose underlying space, with the mirrors as boundary, is `M ∖ P` with totally
geodesic boundary. Uniqueness: two such metrics double along `∂₀M` to finite-volume hyperbolic
metrics on the double, which are isometric by Mostow–Prasad (GeometricTopology §7.3) by an isometry
homotopic to the identity; it commutes with the reflection (an isometry homotopic to the identity
of a finite-volume hyperbolic manifold is the identity), so it preserves each copy of `M ∖ P`.

**Checks.**
- *Pants times an interval is excluded.* `(P₀ × [0, 1], ∂P₀ × [0, 1])` for a pair of pants `P₀` has
  no essential embedded annulus with boundary in `∂₀M`, but the figure-eight cylinder makes it not
  pared acylindrical (Convention 3), and the rectangle `α × [0, 1]` is the essential suborbifold
  of §10.1's Check; its double along `∂₀M` is `P₀ × S¹`, Seifert fibred, and `M ∖ P` has no structure
  with totally geodesic boundary. With the embedded-annulus wording of acylindricity the statement
  would be false for it.
- *Products are excluded.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not acylindrical; doubling along
  `∂₀` gives `S × S¹` minus tori, Seifert fibred, and the theorem gives nothing.
- *Closed doubles.* For `P = ∅` the doubling lemma is GeometrizationAndItsConsequences §5.1's
  statement that the double of an acylindrical manifold along its boundary is atoroidal and not
  Seifert fibred, whose route this extends.

*Needs:* §11.2; CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 6.4;
GeometrizationAndItsConsequences §5.1; GeometricTopology §7.3.

### Dependencies

Layers 2, 5, 7, 9, 10; GeometricTopology §§7.2, 7.3, 8.3.1, 11.2;
CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 5.3, 6.4; GeometricallyFiniteKleinianGroups §8.1;
GeometrizationAndItsConsequences §§1.3, 5.1.

## Downstream consumers

No roadmap on the path to Agol's virtual Haken theorem or to the Calegari–Freedman–Walker
positivity theorem consumes this one: those take hyperbolization from
GeometrizationAndItsConsequences. The material of Layers 1–4 (Teichmüller spaces of finite-type
surfaces and orbifolds, measured laminations, the Nielsen–Thurston classification, real trees, the
Morgan–Shalen compactification and Skora's theorem) is general and is the natural supplier for
roadmaps on mapping class groups, surface bundles and degenerations of hyperbolic structures;
SurfaceBundlesAndMappingClassGroupsOfSpheres records that the Nielsen–Thurston classification and
pseudo-Anosov theory are not owned there. GeometricTopology's scope list naming the constructive
hyperbolization of closed Haken manifolds as a separate development is answered by §11.3.

## Scope and ownership

This roadmap owns:

- Teichmüller spaces, integrable quadratic differentials, the Teichmüller metric and Mumford
  compactness for finite-type surfaces, and Teichmüller spaces of hyperbolic 2-orbifolds (Layer 1),
  extending TeichmullerGeometry's closed surfaces of genus at least two;
- measured laminations on finite-type surfaces, Thurston's compactification, binding pairs, the
  Nielsen–Thurston classification and the classification of mapping tori (Layer 2);
- real trees beyond FreeGroupsAndLimitGroups §§9.2–9.3: length functions and Culler–Morgan
  compactness, small and stable actions, the Bestvina–Feighn splitting theorem, the Morgan–Shalen
  compactification and divergent sequences in `AH`, dual trees and Skora's theorem (Layers 3–4);
- the deformation spaces `AH(M, P)` and `GF(M, P)` of pared manifolds and reflection orbifolds, the
  Ahlfors–Bers–Marden–Sullivan theorem, Bers' theorem and inequality for finite-type surfaces,
  combination along quasi-Fuchsian subgroups and the skinning map (Layer 5);
- Thurston's compactness theorem for pared acylindrical manifolds, the relative dual surface, the
  Anderson–Canary embedding theorem and the bounded image theorem in the acylindrical case
  (Layer 6);
- the double limit theorem, the full measure of conical limit sets for finitely generated groups
  with `Λ = Ĉ`, Sullivan's rigidity theorem and the hyperbolization of mapping tori and
  semi-bundles (Layer 7);
- McMullen's theorem on Poincaré series, McMullen's contraction theorem and Thurston's fixed-point
  theorem (Layer 8), and the gluing theorem (Layer 9);
- patterned manifolds and their right-angled reflection orbifolds, Davis covers, Andreev's theorem
  in the right-angled case, the cutting, refinement and unmirroring lemmas, and the orbifold trick
  (Layer 10);
- the Haken forms of the hyperbolization theorem: patterned, pared, closed, torus boundary and
  totally geodesic boundary, with the doubling lemma for pared acylindrical manifolds (Layer 11).

It does not own:

- the hyperbolization theorem for irreducible atoroidal 3-manifolds that are not Seifert fibred,
  Haken or not, and its torus-boundary and totally geodesic forms, which belong to
  GeometrizationAndItsConsequences (§§3.5, 4.2, 5.2, 5.3) through Ricci flow; this roadmap proves the
  Haken cases independently and consumes none of those sections;
- geometrically finite groups, combination with a point of `Ω` on the separating curve,
  quasiconformal deformations and Bers' theorem for closed surfaces (GeometricallyFiniteKleinianGroups),
  `AH(G)` and geometric convergence (GeometricConvergenceOfHyperbolicManifolds), pleated surfaces,
  tameness and the covering theorem (TamenessAndTheCoveringTheorem), boundary patterns, pared
  manifolds and the characteristic submanifold (CharacteristicSubmanifoldsOfThreeManifolds),
  hierarchies (GeometricTopology);
- the bounded image theorem for manifolds that are not acylindrical (Lecuire–Ohshika) and the finer
  theory of skinning maps, which rest on the ending lamination theorem; the ending lamination
  theorem itself and the structure of boundaries of deformation spaces;
- Rips' classification of free actions of finitely presented groups on real trees, beyond the
  splitting theorem of §3.2.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.volume` on `ℂ` (Lebesgue measure), for §7.2.
- `Matrix.ProjectiveSpecialLinearGroup` (`PSL(2, ℂ)`), `OnePoint ℂ` (`Ĉ`), `Group.FG`,
  `FundamentalGroup`, `IsClosedEmbedding`, `NNReal`, for the statements of `Suggested.lean`.

### From Tau Ceti

- `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` and `TauCeti.IsHakenSurfaceEmbedding`
  (`TauCeti/Geometry/Manifold/Haken.lean`): the Haken hypothesis (Convention 2, §11.3).
- `TauCeti.IsSphereBoundsBall`: irreducibility.
- `TauCeti.IsAtoroidal` and `TauCeti.IsSeifertFibered`: the hypotheses of §§11.3–11.4.
- `TauCeti.IsHyperbolic` and `TauCeti.IsFiniteVolumeHyperbolic`: the conclusions of §§11.3–11.4.
- `OnePoint.instMulActionPSL` and `OnePoint.instContinuousSMulPSL`: the action of `PSL(2, ℂ)` on `Ĉ`
  (§7.2).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

`CoarseGeometryOfGroupsDictionary.limitSet`, imported by `Suggested.lean` through its `Suggested`
module, for the limit set.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

Pull request #7213. No result of that roadmap that depends on Ricci flow is consumed; the statement
forms of its §§3.5, 4.2, 5.2 and 5.3 are those of §§11.3–11.5 here.

- §1.3 (torus-ended manifolds and compact cores; `HasTorusEnds`, copied in `Suggested.lean`),
  for §11.4.
- §5.1 (the double of an acylindrical manifold is closed, Haken, atoroidal and not Seifert fibred,
  proved topologically), for §11.5, the case `P = ∅` of the doubling lemma.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

Pull request #7236.

- §1.4 (translation length), for §3.3.
- §2.1 (`limitSet` and `Ω`, copied in `Suggested.lean`) and §2.3 (elementary groups), for
  Layers 3, 6 and 7.
- §4.1 (`IsConicalLimitPoint`, copied in `Suggested.lean`), for §7.2.
- §4.3 (geometric finiteness) and §4.4 (finite covolume), for Layers 5, 9 and 10.
- §6.1 (Kleinian manifold), §6.2 (Marden's theorem), §7.3 (Ahlfors finiteness) and §7.4 (measure of
  limit sets), for Layers 5 and 7.
- §7.1 (Poincaré series of norm at most one), for §8.1.
- §8.1 (Klein–Maskit combination), for §§5.4, 11.2.
- §§9.1–9.3 (quasiconformal deformations, holomorphic motions, stability), for §§5.2, 7.3.
- §10.1 (quasi-Fuchsian groups) and §10.2 (Bers' theorem for closed surfaces), for §5.3.

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

Pull request #7235.

- §2.1 (`RepSpace`), §2.2 (Jørgensen–Chuckrow) and §2.3 (`AH(G)`), for Layers 3 and 5.
- §2.4 (algebraic and geometric limits), for §6.3.
- §6.1 (the thin part and the Margulis lemma), for §3.3.

### From TauCetiRoadmap.TamenessAndTheCoveringTheorem

Pull request #7244. Only Layers 1–9 of that roadmap are used; its Layer 10 uses hyperbolization
from GeometrizationAndItsConsequences, and its Layers 1–9 use that roadmap only through Scott's
compact core theorem, which is topological.

- §1.4 (McCullough's relative core) and §4.1 (ends), for §7.4.
- §3.3 (pleated surfaces), for §§4.3, 6.2.
- §§4.1–4.3 (ends and Bonahon's criterion), §7.5 (tameness) and §8.1 (the covering theorem),
  for §6.3.
- §8.4 (finitely generated subgroups of geometrically finite groups), for §5.5.
- §1.4 also for the finiteness of cusps in §7.4.
- §9.1 (visual harmonic functions) and §9.4 (strongly parabolic manifolds), for §7.2.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

Pull request #7202.

- §1.4 (boundary patterns, usefulness, cutting) and §1.5 (pared manifolds), for Conventions 2–3
  and Layer 10.
- §2.1 (Waldhausen's isotopy theorem for surfaces), for §6.1.
- §5.3 (the torus theorem for Haken manifolds and the topological characterization of pared
  manifolds), for §§7.5, 11.3, 11.4, 11.5.
- §6.4 (the characteristic submanifold relative to the boundary), for §§8.3, 10.3, 11.4, 11.5.

### From TauCetiRoadmap.GeometricTopologyPartII

Pull request #3784.

- §2.1 (character varieties), for §3.3.
- §5.3 (essential surfaces dual to actions on trees), for §6.1.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

Pull request #7164.

- §3.3 (Selberg's lemma), for §1.4.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.6 (actions on trees), §9.2 (`Λ`-trees) and §9.3 (length functions and actions on `Λ`-trees),
  for Layer 3.

### From TauCetiRoadmap.TeichmullerGeometry

- §3.3 (proper discontinuity), §4.5 (uniformization) and §§7.1–7.3 (Fenchel–Nielsen
  coordinates), for §1.1.
- §§2.1–2.4 (the complex structure of Teichmüller space), for §1.2.
- §7.4 (quasiconformal maps and the measurable Riemann mapping theorem) and §7.5 (Teichmüller's
  theorem and metric), for §§1.2, 5.2, 7.3.
- §8.1 (measured laminations), for §2.1.
- §8.4 (fixed loci of finite groups), for §1.4.

### From TauCetiRoadmap.GeometricTopology

- §7.2 (Mostow rigidity) and §7.3 (Mostow–Prasad rigidity), for Layers 5–7 and 11.
- §8.3 (Haken manifolds, hierarchies, Waldhausen's theorem) and §8.3.1 (hierarchies with boundary
  patterns, relative Waldhausen theorem), for Layers 2, 5, 7 and 11.
- §8.4 (Seifert fibred spaces), for §2.5.
- §11.2 (PL and smooth structures), for Convention 1 and §§11.3, 11.4.

## References

- I. M. Andreev, *On convex polyhedra in Lobachevskii spaces*, Math. USSR Sb. 10 (1970); *On convex
  polyhedra of finite volume in Lobachevskii space*, Math. USSR Sb. 12 (1970).
- J. W. Anderson and R. D. Canary, *Cores of hyperbolic 3-manifolds and limits of Kleinian groups*,
  Amer. J. Math. 118 (1996).
- J. W. Anderson, R. D. Canary, M. Culler and P. B. Shalen, *Free Kleinian groups and volumes of
  hyperbolic 3-manifolds*, J. Differential Geom. 43 (1996).
- X. Bao and F. Bonahon, *Hyperideal polyhedra in hyperbolic 3-space*, Bull. Soc. Math. France 130
  (2002).
- L. Bers, *On boundaries of Teichmüller spaces and on Kleinian groups I*, Ann. of Math. 91 (1970).
- L. Bers, *An extremal problem for quasiconformal mappings and a theorem by Thurston*, Acta Math.
  141 (1978).
- M. Bestvina, *Degenerations of the hyperbolic space*, Duke Math. J. 56 (1988).
- M. Bestvina and M. Feighn, *Stable actions of groups on real trees*, Invent. Math. 121 (1995).
- F. Bonahon and J.-P. Otal, *Laminations mesurées de plissage des variétés hyperboliques de
  dimension 3*, Ann. of Math. 160 (2004).
- J. F. Brock, *Continuity of Thurston's length function*, Geom. Funct. Anal. 10 (2000).
- P. Buser, *Geometry and spectra of compact Riemann surfaces*, Birkhäuser (1992).
- M. Culler and J. W. Morgan, *Group actions on R-trees*, Proc. London Math. Soc. (3) 55 (1987).
- M. W. Davis, *Groups generated by reflections and aspherical manifolds not covered by Euclidean
  space*, Ann. of Math. 117 (1983).
- A. Fathi, F. Laudenbach and V. Poénaru, *Travaux de Thurston sur les surfaces*, Astérisque 66–67
  (1979).
- F. P. Gardiner, *Teichmüller theory and quadratic differentials*, Wiley (1987).
- V. Guirardel, *Actions of finitely generated groups on R-trees*, Ann. Inst. Fourier 58 (2008).
- M. Kapovich, *Hyperbolic manifolds and discrete groups*, Progress in Math. 183, Birkhäuser (2001),
  the chapters on Thurston's hyperbolization theorem.
- R. P. Kent IV, *Skinning maps*, Duke Math. J. 151 (2010); eprint math/0612566, whose numbering
  (Theorems 4 and 41) is used here.
- C. Lecuire and K. Ohshika, *Thurston's bounded image theorem*, arXiv 2209.05023.
- B. Maskit, *Kleinian groups*, Grundlehren 287, Springer (1988).
- C. T. McMullen, *Amenability, Poincaré series and quasiconformal maps*, Invent. Math. 97 (1989).
- C. T. McMullen, *Iteration on Teichmüller space*, Invent. Math. 99 (1990).
- J. W. Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*, in *The Smith
  Conjecture*, Academic Press (1984).
- J. W. Morgan and P. B. Shalen, *Valuations, trees, and degenerations of hyperbolic structures I*,
  Ann. of Math. 120 (1984); *Degenerations of hyperbolic structures II, III*, Ann. of Math. 127
  (1988).
- J.-P. Otal, *Le théorème d'hyperbolisation pour les variétés fibrées de dimension 3*, Astérisque
  235 (1996); English translation, *The hyperbolization theorem for fibered 3-manifolds*, SMF/AMS
  Texts and Monographs 7 (2001).
- J.-P. Otal, *Thurston's hyperbolization of Haken manifolds*, Surveys in Differential Geometry III
  (1998).
- F. Paulin, *Topologie de Gromov équivariante, structures hyperboliques et arbres réels*, Invent.
  Math. 94 (1988).
- R. Penner and J. Harer, *Combinatorics of train tracks*, Ann. of Math. Stud. 125 (1992).
- R. Roeder, J. Hubbard and W. Dunbar, *Andreev's theorem on hyperbolic polyhedra*, Ann. Inst.
  Fourier 57 (2007).
- R. Skora, *Splittings of surfaces*, J. Amer. Math. Soc. 9 (1996).
- D. Sullivan, *On the ergodic theory at infinity of an arbitrary discrete group of hyperbolic
  motions*, in *Riemann surfaces and related topics*, Ann. of Math. Stud. 97 (1981).
- W. P. Thurston, *The geometry and topology of three-manifolds*, lecture notes (1980), Chapter 13.
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982).
- W. P. Thurston, *Hyperbolic structures on 3-manifolds I: deformation of acylindrical manifolds*,
  Ann. of Math. 124 (1986); eprint math/9801019, whose numbering is used here.
- W. P. Thurston, *Hyperbolic structures on 3-manifolds II: surface groups and 3-manifolds which
  fiber over the circle*, eprint math/9801045.
