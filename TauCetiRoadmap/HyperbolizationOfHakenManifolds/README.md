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
- **Pared manifolds** (§11.2). For every pared manifold `(M, P)` with `M` Haken there is a
  geometrically finite Kleinian group `Γ` with `π₁(M) ≅ Γ`, whose parabolic subgroups are exactly
  the conjugates of the subgroups of the components of `P` and whose Kleinian manifold is `M` with
  `P` removed (Thurston; Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*).
- **Totally geodesic boundary** (§11.5). If `(M, P)` is pared acylindrical with `∂M ∖ P` nonempty,
  then `M ∖ P` carries a complete hyperbolic metric of finite volume with totally geodesic boundary
  `∂M ∖ P`, unique up to isometry.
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
torus theorem and Waldhausen's isotopy theorem), SuturedManifoldsAndTautFoliations and
GeometricTopology (hierarchies), GeometricTopologyPartII (character varieties and essential
surfaces dual to actions on trees), FreeGroupsAndLimitGroups (real trees), TeichmullerGeometry
(Teichmüller spaces of closed surfaces) and GeometricTopology (Mostow and Mostow–Prasad rigidity,
Waldhausen's theorem).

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
the gluing theorem. Layer 10 sets up right-angled reflection orbifolds of patterned manifolds,
Andreev's theorem and Thurston's orbifold trick, which turns gluing along subsurfaces into gluing
along whole boundary components. Layer 11 runs the induction over a hierarchy and proves the
headlines.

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
3. **Pared manifolds.** A pared manifold `(M, P)` and a pared acylindrical manifold are those of
   CharacteristicSubmanifoldsOfThreeManifolds §1.5 (Thurston; Morgan). Write
   `∂₀M = ∂M ∖ int P`. The *complete pattern* of `(M, P)` has as members the components of `P` and of
   `∂₀M`.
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
`Teich(S)` is a complex manifold of dimension `3g − 3 + n` (TeichmullerGeometry §§2.1–2.4 with
quadratic differentials allowed simple poles at the punctures, as in §1.2); the mapping class
group `Mod(S)` of isotopy classes of orientation-preserving homeomorphisms acts properly
discontinuously; and for a finite filling family of curves the marked length map is proper.
Orientation-reversing homeomorphisms act antiholomorphically, through `X ↦ X̄`.

**Checks.**
- *Thrice-punctured sphere.* `g = 0, n = 3`: `3g − 3 + n = 0`, and `Teich(S)` is a point, the
  unique complete finite-area hyperbolic structure on the thrice-punctured sphere.
- *Once-punctured torus.* `g = 1, n = 1`: `Teich(S)` is the upper half-plane, with `Mod(S) = SL(2, ℤ)`
  acting by Möbius transformations.
- *Nonnegative Euler characteristic is excluded.* The torus, the annulus and the once-punctured
  plane carry no complete finite-area hyperbolic metric; Convention 6 requires `χ(S) < 0`.

*Needs:* TeichmullerGeometry §§2.1–2.4, 3.3, 4.5, 7.1–7.3.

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
Wolpert's inequality `ℓ_γ(Y) ≤ e^{2 d_T(X, Y)} ℓ_γ(X)` holds for every curve `γ`.

**Checks.**
- *Once-punctured torus.* `Q(X)` is one-dimensional, spanned by `dz²` on `ℂ/Λ`, which has a pole
  of order zero at the puncture; `d_T` on the upper half-plane is the hyperbolic metric of
  curvature `−4`.
- *Integrability.* `dz²/z²` near a puncture `z = 0` has `∫ |dz|²/|z|² = ∞`; double poles are
  excluded, which is why `dim Q(X) = 3g − 3 + n` rather than `3g − 3 + 2n`.
- *Wolpert's inequality is sharp in the exponent.* `d_T` is half the logarithm of the dilatation,
  and a `K`-quasiconformal stretch of an annulus multiplies the length of its core in the
  hyperbolic metric by at most `K`; with `K = e^{2d}` this is the stated bound.

*Needs:* §1.1; TeichmullerGeometry §§7.4, 7.5.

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
- *Dehn twists.* For the Dehn twist `τ_γ` and any `X`, `τ_γⁿ(X) → [γ]` as `n → ±∞`; the lengths of
  `γ` itself stay constant, and it is a weighted copy `μ_n = c_n γ` with `c_n → ∞` whose length
  stays bounded, as the theorem requires (Thurston's own example after Theorem 2.2).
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
relative form used in Layer 6: finitely many finitely generated subgroups of `G` that fix points of
`T` can be taken elliptic in the splitting. Route: the Rips machine on a band complex resolving the
action (Bestvina–Feighn's moves and the decomposition into simplicial, surface, toral and thin
components); the relative form by adding the fixed subgroups as vertex spaces of the band complex,
a step not written out in Bestvina–Feighn's statement and owned here.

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
convergent subsequence exactly when `ε_n` of §3.3 is bounded below; the limit is discrete and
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
- *Virtually abelian groups are excluded.* For `G = ℤ`, parabolic `ρ_n(1)` converging to the
  identity converge in `RepSpace ℤ` to a representation that is not faithful; the hypothesis is what
  makes the limit discrete and faithful.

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
Route: Skora's, resolving the action by a measured foliation on the surface through a
Morgan–Shalen type construction of an equivariant map `ℍ² → T`, and the Rips decomposition (§3.2)
to show the resolution is dual.

**Checks.**
- *Smallness is needed.* `π₁S` for closed `S` of genus two maps onto `F₂`, and the action through
  this map on the Cayley tree of `F₂` has arc stabilizers containing the kernel, a free group of
  infinite rank; it is not dual to a lamination.
- *Peripheral ellipticity is needed.* For the thrice-punctured sphere, `π₁S = F₂` acts freely on its
  Cayley tree, but `ML(S) = {0}`; the peripheral elements `a, b, ab` are hyperbolic there.

*Needs:* §§3.1, 3.2, 4.1.

### 4.3 Length functions of Kleinian surface groups on laminations

Let `ρ : π₁S → PSL(2, ℂ)` be discrete and faithful with peripheral elements parabolic. Prove: the
translation-length function `ℓ_ρ` on simple closed curves extends to a continuous function
`ℓ_ρ : ML(S) → [0, ∞)`, homogeneous of degree one, given on a lamination realized by a pleated
surface by its length on that surface, and `0` on laminations that are not realized
(TamenessAndTheCoveringTheorem §3.3 for pleated surfaces and their realization); `ℓ_ρ` is continuous
in `ρ` on the set of laminations realized by `ρ`. Prove **Otal's convergence lemma**: if `ρ_n` are as
above, `ε_n → 0` and `ε_n ℓ_{ρ_n}(γ) → i(μ, γ)` for every simple closed curve `γ`, then
`ε_n ℓ_{ρ_n} → i(μ, ·)` uniformly on compact subsets of `ML(S)`. Route: Otal, *The hyperbolization
theorem for fibered 3-manifolds* (SMF/AMS Texts and Monographs 7, 2001), via train tracks: on the
weights of a fixed maximal train track, `ℓ_ρ` is subadditive up to an error proportional to the
total weight (lengths of pleated surfaces carried by the track), which gives uniform equicontinuity
of `ε_n ℓ_{ρ_n}` on compact sets.

**Checks.**
- *Fuchsian groups.* For `ρ` Fuchsian uniformizing `X`, `ℓ_ρ = ℓ_X` on `ML(S)`.
- *Degenerate laminations have length zero.* For a doubly degenerate surface group, the ending
  laminations are not realized and have `ℓ_ρ = 0`, while every curve has positive length; the
  extension is continuous at them because short curves converge to them projectively.

*Needs:* §§2.1, 4.1; TamenessAndTheCoveringTheorem §3.3.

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
homeomorphic to `M` by a homeomorphism inducing `ρ` and carrying the cusp tori and annuli to `P`.
The *conformal boundary* `∂_c ρ = Ω(ρ(π₁M))/ρ(π₁M)` is then a finite-type Riemann surface marked by
`∂₀M` (GeometricallyFiniteKleinianGroups §§6.1–6.2, Marden's theorem, and §7.3, Ahlfors finiteness).
Define the analogous spaces for a 3-orbifold `O` whose orbifold fundamental group is realized by
extended Kleinian groups, with mirrors totally geodesic.

**Checks.**
- *Closed manifolds.* For closed hyperbolic `M`, `GF(M, ∅) = AH(M, ∅)` is a single point by
  Mostow rigidity (GeometricTopology §7.2).
- *Accidental parabolics are excluded.* A representation of a genus-two handlebody group sending a
  nonperipheral curve on the boundary to a parabolic lies in `AH(M, ∅)` but not in `GF(M, ∅)`.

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
structure, Marden's theorem (§6.2) for the identification of quotients; injectivity because two
geometrically finite groups conjugate by a homeomorphism of `Ĉ` conformal on `Ω` are conjugate by a
Möbius map (the conjugacy is quasiconformal and its Beltrami differential vanishes); and
surjectivity onto the whole Teichmüller space because a homeomorphism of `M` homotopic to the
identity is isotopic to it (Waldhausen, GeometricTopology §8.3.1, item 2), so the markings of the
conformal boundary are determined by `ρ`. Prove the same for the orbifolds of §5.1, with `Teich` of
the boundary 2-orbifolds of §1.4.

**Checks.**
- *Quasi-Fuchsian space.* For `M = S̄ × [0, 1]` and `P = ∂S̄ × [0, 1]`, `∂₀M = S ⊔ S̄` and the theorem
  is Bers' `QF(S) ≅ Teich(S) × Teich(S̄)` (§5.3).
- *Compressible boundary.* For a handlebody, Schottky space is the quotient of the Teichmüller space
  of the boundary by the group of mapping classes extending over the handlebody and homotopic to
  the identity there, an infinite group (twists along meridian discs); the incompressibility
  hypothesis excludes it.

*Needs:* §§1.1, 1.4, 5.1; GeometricallyFiniteKleinianGroups §§6.2, 7.3, 7.4, 9.1–9.3;
GeometricTopology §8.3.1.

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
cyclic or `ℤ²` (GeometricallyFiniteKleinianGroups §2.3). GeometricTopologyPartII §5.3 gives an
essential surface dual to the splitting, disjoint from `P`, each component with fundamental group
in an edge group: a disc, an annulus or a torus. A disc contradicts incompressibility of `∂₀M`, an
essential annulus with boundary in `∂₀M` contradicts acylindricity, and an essential torus
contradicts the `ℤ²` condition of a pared manifold (its group would be conjugate into a torus
component of `P`, to which the torus would be parallel,
CharacteristicSubmanifoldsOfThreeManifolds §2.1). This route assembles the cited theorems itself; Morgan–Shalen's own route goes through
measured laminations in `M`.

**Checks.**
- *Interval bundles.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not pared acylindrical: a vertical
  annulus over an essential curve has boundary in `∂₀M` and is not parallel into `∂M`; and the
  limits of Fuchsian representations of `π₁S` of §3.4's Check are nontrivial small actions with
  peripheral elements elliptic.
- *Incompressibility is needed.* For a handlebody with `P = ∅`, `∂M` compresses, and the free group
  `π₁M` acts freely on its Cayley tree.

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
Bonahon's criterion; GeometricConvergenceOfHyperbolicManifolds §2.4 for the comparison of algebraic
and geometric limits). The general bounded image theorem for manifolds that are not acylindrical
(Lecuire–Ohshika, arXiv 2209.05023, Theorem 1.1) rests on the ending lamination theorem and is not
owned here.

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
`volume_setOf_not_isConicalLimitPoint`). Route: by TamenessAndTheCoveringTheorem §9.4, `N = ℍ³/Γ`
(after passing to a torsion-free subgroup of finite index, which has the same conical limit
points) admits no nonconstant positive superharmonic function, so it has no Green's function and
Brownian motion on `N` is recurrent; by the theorem of Hopf, Tsuji and Sullivan (Sullivan, *On the
ergodic theory at infinity of an arbitrary discrete group of hyperbolic motions*, in *Riemann
surfaces and related topics*, Ann. of Math. Stud. 97 (1981)), recurrence is equivalent to the
divergence of `Σ_γ e^{−2 d(x, γx)}` and to the conical limit set having full Lebesgue measure.
Prove the needed direction of that theorem: recurrence of Brownian motion gives, by the
equidistribution of hitting measures with harmonic measure (TamenessAndTheCoveringTheorem §9.1),
that almost every Brownian path returns to a compact set infinitely often, and the visual endpoint
of a path in `ℍ³` that returns infinitely often to a compact set of `N` is conical.

**Checks.**
- *Lattices.* For `Γ` of finite covolume with cusps, the non-conical limit points are the parabolic
  fixed points, countably many and null.
- *Finite generation is needed.* For a closed hyperbolic manifold with first Betti number at least
  three, the kernel of a surjection of `π₁` onto `ℤ³` is a normal subgroup with `Λ = Ĉ`, infinitely
  generated; Brownian motion on the `ℤ³` cover is transient, and by the theorem of Hopf, Tsuji and
  Sullivan its conical limit set is null. The fibre group of a fibred manifold is finitely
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
`Λ = Ĉ`: otherwise, by Ahlfors finiteness (GeometricallyFiniteKleinianGroups §7.3), `Ω/ρ_∞` is a
finite-area surface on which `h_∞` descends to a quasiconformal map isotopic to `φ` permuting
finitely many components with finitely many punctures, impossible for pseudo-Anosov `φ`. By §7.3,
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
twisted interval bundles along their common boundary, then its double cover fibring over the circle
(with pseudo-Anosov monodromy, §2.5) is hyperbolic by §7.4, so `M` is hyperbolic.

**Checks.**
- *Torsion-freeness.* An irreducible `M` with infinite `π₁` is aspherical, so `π₁M` is torsion-free,
  which is what makes the kernel of `π₁M → Isom(ℍ³)` trivial.
- *The Haken hypothesis.* It is used only for Waldhausen's theorem; without it the homotopy
  equivalence `M ≃ ℍ³/π₁M` is not known to be homotopic to a homeomorphism by the methods of this
  roadmap.
- *Semi-bundles.* The union of two twisted interval bundles over the Klein bottle is a torus
  semi-bundle with Sol or Euclidean geometry; the hypothesis `χ(S̄) < 0` of §2.5 for the double
  cover's fibre excludes it.

*Needs:* §§2.5, 7.4; GeometricTopology §§7.3, 8.3, 8.3.1.

### Dependencies

Layers 2–5; TamenessAndTheCoveringTheorem §§1.4, 4.1, 9.1, 9.4;
GeometricallyFiniteKleinianGroups §§2.1, 4.1, 7.3, 9.1; TeichmullerGeometry §7.4;
GeometricTopology §§7.3, 8.3, 8.3.1.

## Layer 8: McMullen's contraction theorem

### 8.1 The Poincaré series operator

For a holomorphic covering `π : Y → X` of hyperbolic Riemann surfaces, `X` of finite type, define
the *Poincaré series operator* (push-forward) `Θ_{Y/X} : Q(Y) → Q(X)`,
`Θ(q)(x) = Σ_{π(y) = x} q(y)` in local coordinates, on integrable holomorphic quadratic
differentials. Prove `‖Θ_{Y/X}‖ ≤ 1` (the triangle inequality and the change of variables along
`π`). Prove **McMullen's theorem** (McMullen, *Amenability, Poincaré series and quasiconformal
maps*, Invent. Math. 97 (1989), the Kra Theta conjecture): `‖Θ_{Y/X}‖ < 1` exactly when the covering
is nonamenable, that is, when the deck action on a fundamental-domain tessellation of `Y` (for a
normal covering; the Schreier graph in general) has positive Cheeger constant; and the bound is
locally uniform: for a fixed nonamenable covering of topological surfaces, `‖Θ_{Y/X}‖ ≤ c(X) < 1`
with `c` continuous on `Teich` of the base and invariant under the mapping classes that lift.
Route: McMullen's, comparing `Θ` with the Markov operator of the random walk on the covering and
Kesten's criterion; uniformity from the continuity of the tessellation in `X` (§1.3 for the
thick-thin decomposition).

**Checks.**
- *Finite coverings.* A finite covering is amenable and `‖Θ‖ = 1`: `Θ` of the pull-back of
  `q ∈ Q(X)` is `deg(π) · q`, and the norm of the pull-back is `deg(π) ‖q‖`.
- *Universal covering.* The universal covering of a closed surface of genus `g ≥ 2` is nonamenable
  (`π₁X` contains a free group of rank two), and `‖Θ_{ℍ²/X}‖ < 1`.
- *Cyclic coverings.* A `ℤ`-covering of a closed surface is amenable, and `‖Θ‖ = 1`.

*Needs:* §§1.2, 1.3.

### 8.2 The coderivative of the skinning map

Prove (McMullen, *Iteration on Teichmüller space*): for `(M, P)` pared with `∂₀M` incompressible and
`X ∈ Teich(∂₀M)`, the coderivative `dσ_M* : Q(σ_M(X)) → Q(X)` is computed as follows: a quadratic
differential on the skinning side `Y_S` of `qf(X_S, Y_S)` lifts to the corresponding component of
`Ω(ρ(π₁S))`, restricts to the components of `Ω(ρ(π₁M))` it contains (the components covering the
other boundary components of `M_X`, and translates of the component covering `X_S`), and is pushed
forward to the conformal boundary of `M_X` by the Poincaré series operators of those coverings.
Deduce `‖dσ_M‖ ≤ 1` from §8.1, and that the coverings involved are nonamenable when no component
of `M` is an interval bundle with `∂₀M` its `∂I`-subbundle and every component of the image is
nontrivial; for acylindrical `M` each covering involved is a covering of a component of `∂₀M`
corresponding to a subgroup of infinite index containing no peripheral `ℤ` of finite index, hence
nonamenable.

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]`, the relevant coverings are identities of the boundary
  components and `dσ*` is an isometry, matching §5.5.
- *Contraction needs no compactness.* For acylindrical `M` the strict contraction comes from the
  coverings alone; Thurston's original fixed-point argument used the bounded image theorem
  instead (§6.3).

*Needs:* §§5.2, 5.5, 8.1.

### 8.3 McMullen's theorem and Thurston's fixed-point theorem

Let `(M, P)` be pared with `∂₀M` incompressible and `GF(M, P) ≠ ∅`, with no component of `M` an
interval bundle over a surface whose `∂I`-subbundle lies in `∂₀M`, and let `τ : ∂_τ → ∂_τ` be an
orientation-reversing involution of a union `∂_τ` of components of `∂₀M`; on the other components
fix `Y ∈ Teich(∂₀M ∖ ∂_τ)`. Write `M/τ` for `M` with `∂_τ` glued by `τ`, and `τσ` for the map
`X ↦ τ*(σ_M(X, Y)|_{∂_τ})` of `Teich(∂_τ)` to itself. Prove **McMullen's contraction theorem**
(*Iteration on Teichmüller space*, Theorem 1.2, stated there for `P = ∅` and gluing of whole
components): (1) if `M` is acylindrical, `‖dσ_M‖ < c < 1` on `Teich(∂₀M)`, with `c` depending only
on the topology of `M`; (2) in general `‖d(τσ)^k_X‖ < c([X]) < 1` for some `k` depending only on
the topology, with `c` continuous on the moduli space of `∂_τ`; (3) either `τσ` has a fixed point,
or the conformal boundaries of the manifolds `(τσ)ⁿ(X)` develop short geodesics bounding cylinders
in `M` that `τ` joins into an essential torus in `M/τ`. Deduce **Thurston's fixed-point theorem**
(McMullen, Theorem 1.1): when every subgroup of `π₁(M/τ)` isomorphic to `ℤ²` is conjugate into
`π₁` of a component of `P`, the map `τσ` has a unique fixed point. Uniqueness: along the Teichmüller
geodesic between two fixed points, (2) shortens the distance after `k` iterates, `c` being bounded
below `1` on the compact image of the geodesic in moduli space. Route for (3): McMullen's, from (2)
and Mumford compactness (§1.3): an orbit that does not converge leaves every compact set of moduli
space, and the short curves give cylinders by Thurston's argument, applying the compactness theorem
(§6.2) to the acylindrical pieces of the characteristic submanifold
(CharacteristicSubmanifoldsOfThreeManifolds §6.4). Prove the forms of (1)–(3) with parabolic locus
`P`, and the forms for the reflection orbifolds of §5.1 through a finite manifold cover on which
the deck group acts, by restricting to the fixed loci of §1.4, which are closed and on which `d_T`
is the intrinsic metric.

**Checks.**
- *Interval bundles are excluded.* For `M = S̄ × [0, 1]` and `τ` gluing the two ends by `φ`, `τσ`
  is the isometry induced by `φ` on `Teich(S)`, up to conjugation: it has a fixed point exactly
  when `φ` is isotopic to a periodic map, when `M/τ` is Seifert fibred, and none for pseudo-Anosov
  `φ`, although then `M/τ` is hyperbolic (§7.4). The double limit theorem replaces the fixed point
  there.
- *Atoroidality is needed.* If `τ` glues the two boundary circles of an essential annulus of `M`
  into a torus, the orbit of `τσ` pinches the core curve and has no fixed point, consistently with
  `M/τ` toroidal.
- *Acylindrical case.* With `M` acylindrical, (1) and the completeness of `d_T` give the fixed
  point by the contraction mapping principle for every `τ`; the conclusion of §9.1 then needs `M/τ`
  pared, which holds for the double by GeometrizationAndItsConsequences §5.1.

*Needs:* §§1.3, 1.4, 5.5, 6.2, 8.2; CharacteristicSubmanifoldsOfThreeManifolds §6.4;
GeometrizationAndItsConsequences §5.1.

### Dependencies

Layers 1, 5, 6; CharacteristicSubmanifoldsOfThreeManifolds §6.4;
GeometrizationAndItsConsequences §5.1.

## Layer 9: the gluing theorem

### 9.1 Gluing along whole boundary components

Prove **Thurston's gluing theorem**: with `(M, P)`, `∂_τ`, `τ` and `Y` as in §8.3, suppose that
`(M/τ, P)` is a pared manifold, with `P` its image. Then `GF(M/τ, P)` contains a structure with
conformal boundary `Y`. Route: at the fixed point `X` of `τσ` (§8.3), for each component `S ⊆ ∂_τ`
the conformal structure of `M_{(X, Y)}` on `τ(S)` is the skinning structure seen across `S`, so the
component of `Ω(ρ(π₁S))` precisely invariant in one factor is the complement of the one precisely
invariant in the other; the first combination theorem along `ρ(π₁S)` (§5.4) glues components of
`M` along `S` and `τ(S)` when these lie in different components of the partially glued manifold,
and the second (HNN) form glues otherwise, components with `τ(S) = S` included after passing to the
quotient of `S` by the free involution. The Kleinian manifold of the result is `M/τ` minus `P`
(§5.4), with conformal boundary `Y`. When a component of `M` is an interval bundle whose
`∂I`-subbundle lies in `∂_τ`, the glued component is a mapping torus or a semi-bundle and the
conclusion is §§7.4–7.5 instead.

**Checks.**
- *Doubling.* For `M` acylindrical with incompressible boundary of genus at least two, `P = ∅`, and
  `τ` the identity from `∂M` to the boundary of a second copy, the fixed point is the Fuchsian
  structure of the totally geodesic boundary (§5.5's Check) and the glued manifold is the double,
  closed hyperbolic.
- *Toroidal gluings are excluded.* A gluing producing a `ℤ²` not conjugate into `P`, such as gluing
  the two ends of an essential annulus into a torus, violates the pared hypothesis on `M/τ`.

*Needs:* §§5.4, 7.4, 7.5, 8.3.

### 9.2 Equivariant gluing

Prove: if a finite group `G` acts on `(M, P)` by homeomorphisms commuting with `τ`, preserving `Y`
and acting compatibly on markings, then the fixed point of `τσ` is `G`-invariant (by
uniqueness, §8.3), and the glued Kleinian group of §9.1 is normalized by Möbius and anti-Möbius transformations
realizing `G`, which together with it form an extended Kleinian group whose quotient orbifold is
`(M/τ)/G`. Route: a `G`-invariant point of `Teich(∂₀(M/τ))` gives a `G`-invariant point of
`GF(M/τ, P)` (§5.2), so for each `g ∈ G` the representation twisted by `g` is conjugate to `ρ` by a
unique Möbius or anti-Möbius map (unique because a non-elementary Kleinian group has trivial
centralizer); uniqueness gives a homomorphism from the extension of `G` by `π₁(M/τ)`, whose image
contains a non-elementary Kleinian group with finite index and is therefore discrete.

**Checks.**
- *Reflections.* For `G = ℤ/2` acting on the double `DM` by the reflection, the invariant structure
  makes the fixed surface totally geodesic, and the extended group contains reflections in planes,
  recovering the totally geodesic boundary of `M`.
- *Uniqueness is needed.* For an interval bundle glued by a periodic map, `τσ` has a
  positive-dimensional fixed set, and a finite group acting on it need not fix a point of it; the
  interval bundle exclusion of §8.3 is what makes the fixed point unique.

*Needs:* §§5.2, 8.3, 9.1.

### Dependencies

Layers 5, 7, 8.

## Layer 10: reflection orbifolds and the orbifold trick

### 10.1 Patterned manifolds and their reflection orbifolds

A *patterned manifold* `(M, m, κ)` is a compact orientable irreducible 3-manifold `M` with a complete
useful boundary pattern `m` (CharacteristicSubmanifoldsOfThreeManifolds §1.4) and a labelling `κ` of
the faces of `m` as *mirror*, *parabolic* or *free*, such that parabolic faces are annuli and tori
disjoint from each other, and two free faces, or a free and a parabolic face, never share an edge.
The *reflection orbifold* `O(M, m, κ)` has underlying space `M` minus the parabolic faces, each
mirror face a reflector, each edge between two mirror faces a corner reflector of angle `π/2`, and
each free face `F` a boundary 2-orbifold: reflector boundary along the edges `F` shares with mirror
faces and a corner reflector of angle `π/2` at each pattern vertex on `∂F`. Prove: the Euler
characteristic of a free face with underlying surface `F` and `c` corners is `χ(F) − c/4`; the
*Davis cover* `M̂ = M × (ℤ/2)^k/∼`, for `k` the number of mirror faces and `(x, a) ∼ (x, a + e_j)`
for `x` in the `j`-th mirror face (Davis, *Groups generated by reflections and aspherical manifolds
not covered by Euclidean space*, Ann. of Math. 117 (1983)), is a compact 3-manifold covering
`O(M, m, κ)` with deck group `(ℤ/2)^k`, so the orbifold is good; usefulness of `m` is equivalent to
irreducibility of `O(M, m, κ)` in the sense of Thurston's notes, §13.5 (no essential spherical
2-suborbifold: a disc whose boundary crosses the mirror edges at most three times bounds a
trivial region). Say `(M, m, κ)` is of *hyperbolic type* when:

- every subgroup of `π₁M` isomorphic to `ℤ²` is conjugate into `π₁` of a parabolic torus face;
- every `π₁`-injective map of an annulus with boundary in parabolic faces is homotopic relative to
  its boundary into a parabolic face;
- there is no *essential Euclidean suborbifold* with boundary in mirror faces: no admissible annulus
  with boundary in mirror faces and no admissible disc whose boundary crosses the pattern curves
  exactly four times with all four sides in mirror faces (a *square*) that is essential, that is,
  not admissibly parallel into `∂M` and not parallel into a parabolic face;
- every free face has negative Euler characteristic.

Prove that the Davis cover of a patterned manifold of hyperbolic type, with `P` the lifts of the
parabolic faces, is a pared manifold (Convention 3) whose `∂₀` consists of the lifts of the mirror
and free faces, that the lifts of the free faces are incompressible, and that it is Haken unless it
is a ball.

**Checks.**
- *The cube.* The cube with six mirror faces is the Euclidean cube orbifold: the disc separating two
  opposite faces has its four sides in the four other faces and is an essential square, so the cube
  is not of hyperbolic type.
- *The dodecahedron.* The dodecahedron with twelve mirror faces has no essential squares (no
  prismatic 4-circuits) and is of hyperbolic type; it is realized by the right-angled hyperbolic
  dodecahedron.
- *Free squares.* A free face that is a disc with four corners has Euler characteristic `0`; it is
  excluded by the last condition, and a Euclidean end of that shape is a parabolic face instead.
- *Products.* `F × [0, 1]` with `F × {0, 1}` free and `∂F × [0, 1]` mirror is the interval bundle
  over the 2-orbifold `F` with reflector boundary; its free faces have Euler characteristic `χ(F)`,
  negative unless `F` is a disc or an annulus.

*Needs:* §§1.4, 5.1; CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 1.5.

### 10.2 Andreev's theorem and polyhedra with hyperideal vertices

Prove **Andreev's theorem** in the right-angled case (Andreev, *On convex polyhedra in Lobachevskii
spaces* and *On convex polyhedra of finite volume in Lobachevskii space*, Math. USSR Sb. 10 and 12
(1970); Thurston's notes, Theorem 13.6.1, whose proof is not given there; the corrected proof of
Roeder–Hubbard–Dunbar, *Andreev's theorem on hyperbolic polyhedra*, Ann. Inst. Fourier 57 (2007)): a
patterned ball `(B³, m, κ)` with no free faces, of hyperbolic type and with more than four faces, is
the reflection orbifold of a right-angled hyperbolic polyhedron of finite volume, unique up to
isometry, whose ideal vertices correspond to the parabolic faces. Prove the extension to free
faces: a patterned ball of hyperbolic type with free faces is realized by a right-angled polyhedron
with *hyperideal vertices*, each free face corresponding to a hyperideal vertex truncated by the
plane orthogonal to the faces around it (Bao–Bonahon, *Hyperideal polyhedra in hyperbolic
manifolds*, Bull. Soc. Math. France 130 (2002)); its reflection group is a geometrically finite
extended Kleinian group (GeometricallyFiniteKleinianGroups §4.3) whose conformal boundary is the
union of the free faces. Prove Thurston's circle-pattern theorem on closed surfaces (Thurston's
notes, Theorem 13.7.1 and Corollary 13.7.4) and deduce Theorem 13.6.5 (the orbifolds with underlying
space `M² × [0, 1]`), the realization of collars of free faces of genus at least one.

**Checks.**
- *Prismatic circuits.* The cube and the pentagonal prism fail the hypothesis (the latter through
  the square formed by its top, bottom and two non-adjacent sides), consistently with the
  nonexistence of right-angled hyperbolic cubes and pentagonal prisms.
- *Tetrahedra.* A tetrahedron cannot be right-angled in `ℍ³`: each face would be a hyperbolic
  triangle with three right angles (the corners are octants), of area `π − 3π/2 < 0`. The face
  count excludes it, as Thurston's notes, Proposition 13.5.2, exclude tetrahedra from the Haken ball
  orbifolds.
- *Pentagonal prism with a free top.* With the top face free, the square through the top is no
  longer a square of mirror faces, and the pattern is of hyperbolic type: the top is a free
  pentagon of Euler characteristic `1 − 5/4 < 0`, realized as a hyperideal vertex.

*Needs:* §10.1; GeometricallyFiniteKleinianGroups §4.3.

### 10.3 Cutting and unmirroring

Let `(M, m, κ)` be a patterned manifold and `S` a properly embedded two-sided admissible surface,
essential with respect to `m` (CharacteristicSubmanifoldsOfThreeManifolds §1.4), with `∂S` in the
mirror and parabolic faces and transverse to the pattern curves, each component of `S` of negative Euler
characteristic for the induced pattern (each crossing of `∂S` with a pattern curve a corner
counting `1/4`). Let `M' = M ∖∖ S` with the induced useful pattern `m'` (cutting along an essential
admissible surface preserves usefulness, CharacteristicSubmanifoldsOfThreeManifolds §1.4), and let
`κ'` label the two copies `S', S''` of `S` free and the other faces as `κ` does. Prove: if
`(M, m, κ)` is of hyperbolic type, so is `(M', m', κ')`. Route: an essential Euclidean suborbifold
`E` of `O(M', m', κ')` has boundary in mirror faces of `m'`, which are pieces of mirror faces of
`m`, so it misses `S', S''`; if it were admissibly parallel into `∂M` in `M`, the parallelism region
`E × [0, 1]` would meet `S` in an essential surface of the product, horizontal or vertical,
horizontal components being Euclidean (excluded by the hypothesis on `S`) and vertical ones meeting
`E`, which `S` misses; so `E` is essential in `O(M, m, κ)`, a contradiction. The `ℤ²` and annulus
conditions pass to `M'` because each component of `M'` is `π₁`-injective in `M` (`S` being
incompressible).

Prove the **unmirroring lemma**: if `O(M, m, κ)` is geometrically finite hyperbolic and `F` is a
mirror face, then `O(M, m, κ_F)`, with `F` relabelled free, is geometrically finite hyperbolic.
Route: the planes containing lifts of `F` are pairwise disjoint or equal (the faces adjacent to
`F` meet it at right angles, so reflection in them preserves the plane of `F`); the subgroup of the
extended Kleinian group preserving a component of the complement of their union is geometrically
finite (GeometricallyFiniteKleinianGroups §4.3: its convex core is contained in that region and has
finite volume modulo cusps), and its quotient is `O(M, m, κ_F)` with `F` the boundary of the
convex core, flaring out to a conformal boundary component.

**Checks.**
- *Unmirroring a closed manifold's boundary.* For `M` with totally geodesic boundary, reflection
  in `∂M` gives a reflection orbifold of finite volume, and unmirroring `∂M` returns the
  geometrically finite structure of `int M` whose convex core is `M`, Fuchsian on each boundary
  component.
- *The Euler characteristic hypothesis is needed.* Cutting along a square disc would create free
  faces that are squares, of Euler characteristic `0`; the hypothesis excludes such cuts.
- *Fibres.* For a closed manifold fibring over the circle with fibre `S`, `M'` is `S × [0, 1]` with
  both ends free: of hyperbolic type (no mirror faces and no `ℤ²`), but an interval bundle, so the
  gluing of §9.1 passes to §7.4.

*Needs:* §10.1; CharacteristicSubmanifoldsOfThreeManifolds §1.4;
GeometricallyFiniteKleinianGroups §4.3.

### 10.4 The orbifold trick

Prove **Thurston's orbifold trick** (McMullen, *Iteration on Teichmüller space*, the remark after
Theorem 1.1; Morgan's account; Otal, *Thurston's hyperbolization of Haken manifolds*, Surveys in
Differential Geometry III (1998)): with `(M, m, κ)`, `S` and `(M', m', κ')` as in §10.3, if
`(M, m, κ)` is of hyperbolic type and `O(M', m', κ')` is geometrically finite hyperbolic (a point
of the deformation space of §5.1, with mirrors totally geodesic and meeting at right angles,
parabolic faces cusps and conformal boundary the free faces), then so is `O(M, m, κ)`. The point is
that `S'` and `S''` are whole boundary components of the orbifold `O(M', m', κ')`, though in `M'`
they are subsurfaces of `∂M'` meeting the mirror faces along `∂S'` and `∂S''`: gluing the manifold
along a subsurface is gluing the orbifold along whole boundary components. Route: the gluing
theorem (§9.1) in its equivariant form (§9.2) on the Davis cover of `O(M, m, κ)` (§10.1), which
restricts over `O(M', m', κ')` to a finite manifold cover with the `(ℤ/2)^k` action and the lifted
gluing; the hypothesis on `ℤ²` of §8.3 for the glued cover is supplied by hyperbolic type, an
essential torus or Euclidean subgroup of the glued cover projecting to an essential Euclidean
suborbifold of `O(M, m, κ)` or to a `ℤ²` conjugate into a parabolic face. When `M'` is an interval
bundle over `S'` with both ends free and vertical boundary mirror, `O(M, m, κ)` is a mapping torus
or semi-bundle of the 2-orbifold `S`, hyperbolic by §§7.4–7.5 applied to a finite manifold cover.

**Checks.**
- *Gluing along a subsurface.* For `M = M₁ ∪_A M₂` glued along a subsurface `A` of the boundaries
  with the rest of `∂M₁` and `∂M₂` mirror, `A` is a whole boundary component of each reflection
  orbifold, and the gluing theorem applies to the reflection orbifolds, though not to `M₁` and
  `M₂` with `A` a proper subsurface of their boundary.
- *Squares obstruct.* If `O(M, m, κ)` contained an essential square through `S`, the iteration
  of §8.3 would pinch the curve it cuts on `S`; hyperbolic type excludes this.

*Needs:* §§7.4, 7.5, 9.1, 9.2, 10.1, 10.3.

### Dependencies

Layers 1, 5, 7, 9; CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 1.5;
GeometricallyFiniteKleinianGroups §4.3.

## Layer 11: induction over a hierarchy

### 11.1 Hierarchies of patterned manifolds

Prove **Thurston's hierarchy lemma** for patterned manifolds: every patterned manifold `(M, m, κ)`
of hyperbolic type with `M` Haken, with all free faces incompressible, has a *hierarchy*
`M = M₀ ⊃ M₁ ⊃ … ⊃ M_k`, `M_{i+1} = M_i ∖∖ S_i`, with labellings `κ_i` such that each `S_i` satisfies
the hypotheses of §10.3 for `(M_i, m_i, κ_i)`, each `(M_{i+1}, m_{i+1}, κ_{i+1})` is obtained from
`(M_i, m_i, κ_i)` by §10.3 followed by relabelling some free faces as mirrors, in such a way that
the relabelled patterned manifold is still of hyperbolic type, and `M_k` is a disjoint union of
balls. The relabelling is undone in the induction of §11.2 by the unmirroring lemma of §10.3.
Route: GeometricTopology §8.3.1, item 1 (hierarchies with boundary patterns and their
normal-surface complexity) and SuturedManifoldsAndTautFoliations §3.1 (hierarchies adapted to a
surface), with the choice of surfaces and labels of Thurston's argument as written out in Morgan's
account, Otal's survey and Kapovich's book; a surface of least complexity that is a square or an
annulus with boundary in mirror faces is inessential by hyperbolic type and is not chosen. For a
closed Haken manifold the first surface may be any closed incompressible surface.

**Checks.**
- *Balls end the hierarchy.* A ball with a useful pattern of hyperbolic type is realized by §10.2.
- *Parabolic faces are cut.* For the exterior of a hyperbolic knot with its boundary torus
  parabolic, the first surface is a minimal-genus Seifert surface, whose boundary lies in the
  parabolic face; cutting turns the torus into a parabolic annulus between the two free copies of
  the Seifert surface, which is why §10.3 allows `∂S` in parabolic faces.

*Needs:* §§10.1, 10.3; GeometricTopology §8.3.1; SuturedManifoldsAndTautFoliations §3.1.

### 11.2 Thurston's theorem for pared manifolds

Prove **Thurston's hyperbolization theorem for patterned manifolds**: if `(M, m, κ)` is of
hyperbolic type, `M` is Haken or a ball and the free faces are incompressible, then `O(M, m, κ)` is
geometrically finite hyperbolic, with mirrors totally geodesic and meeting at right angles,
parabolic faces cusps and free faces the conformal boundary. Route: induction along the hierarchy
of §11.1, from the balls (§10.2) up, each step the orbifold trick (§10.4) followed by the
unmirroring lemma (§10.3) for the faces relabelled in §11.1. Deduce **Thurston's
theorem for pared manifolds** (Morgan's account): for every pared `(M, P)` with `M` Haken,
`GF(M, P) ≠ ∅`. Route: if `∂₀M` is incompressible, the complete pattern of `(M, P)` with `P`
parabolic and the components of `∂₀M` free has no mirror faces and is of hyperbolic type exactly by
the pared conditions, so the first part applies; if not, cut along compressing discs of `∂₀M`
disjoint from `P` into pieces with incompressible `∂₀` (or balls), and recombine by the Klein–Maskit
combination theorem (GeometricallyFiniteKleinianGroups §8.1), a disc cut being a free product
decomposition and its separating circle containing points of `Ω` of both factors. Deduce,
with §5.2, that `GF(M, P) ≅ Teich(∂₀M)` for `∂₀M` incompressible.

**Checks.**
- *Interval bundles.* `(S̄ × [0, 1], ∂S̄ × [0, 1])` is pared and `GF = QF(S)`, nonempty, in agreement
  with §5.3.
- *Seifert fibred spaces are not pared.* For `S̄ × S¹` with `S̄` a pair of pants and `P = ∂`, the
  vertical annulus over an essential arc joining two boundary components has boundary in `P` and is
  not homotopic into `P`; the theorem does not apply, and `S̄ × S¹` has no finite-volume hyperbolic
  structure.
- *Trefoil exterior.* With `P = ∂M`, the cabling annulus violates the annulus condition; the
  trefoil exterior is not hyperbolic.

*Needs:* §§5.2, 10.2, 10.4, 11.1; GeometricallyFiniteKleinianGroups §8.1.

### 11.3 Closed Haken manifolds

Prove **Thurston's hyperbolization theorem for closed Haken manifolds** (`Suggested.lean`:
`isHyperbolic_of_isClosedHaken`): a closed connected orientable Haken 3-manifold that is atoroidal
and not Seifert fibred carries a hyperbolic metric for its given smooth structure, unique up to
isometry; and a closed connected orientable Haken 3-manifold is hyperbolic exactly when `π₁M`
contains no `ℤ²` (`isHyperbolic_iff_noZSq_of_isClosedHaken`). Route: `π₁M` contains no `ℤ²` by the
torus theorem for Haken manifolds (CharacteristicSubmanifoldsOfThreeManifolds §5.3), so `(M, ∅)` is
pared (the annulus condition is vacuous); by §11.2, `GF(M, ∅)` is nonempty: there is a Kleinian
group `Γ` whose Kleinian manifold is homeomorphic to `M`, which is closed, so `Ω(Γ) = ∅` and
`ℍ³/Γ ≅ M`; GeometricTopology §11.2 turns the homeomorphism into a diffeomorphism, and Mostow
rigidity (GeometricTopology §7.2) gives uniqueness. Concretely the first step cuts `M` along a closed
incompressible surface `S`: if `M ∖∖ S` is not an interval bundle, §11.2 for `(M ∖∖ S, ∅)` and §9.1
glue; if it is a product, `M` fibres with pseudo-Anosov monodromy (§2.5) and §7.4 applies; if it is
a union of twisted interval bundles, §7.5. Conversely a closed hyperbolic manifold has no `ℤ²`
(GeometricTopology §7.2). This is the form that SuturedManifoldsAndTautFoliations §9.6 uses, which
GeometrizationAndItsConsequences §3.5 derives through Ricci flow.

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
`M` Seifert fibred); §11.2 gives a geometrically finite `Γ` with `∂₀M = ∅`, so `Ω(Γ) = ∅` and `Γ` has
finite covolume (GeometricallyFiniteKleinianGroups §4.4), and `ℍ³/Γ` is homeomorphic to
`int M ≅ N`; GeometricTopology §11.2 for smoothness, and uniqueness by Mostow–Prasad
(GeometricTopology §7.3).

**Checks.**
- *Figure-eight and Whitehead link exteriors.* Atoroidal and not Seifert fibred: hyperbolic, of
  volumes `2.0298…` and `3.6638…`.
- *`T² × ℝ`.* Torus-ended, atoroidal, Seifert fibred: excluded, as it must be.
- *Compact `N`.* With no ends the statement is the closed case, which needs the Haken hypothesis
  in this roadmap; `¬ CompactSpace N` is assumed.

*Needs:* §11.2; GeometrizationAndItsConsequences §1.3;
CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 6.4; GeometricallyFiniteKleinianGroups §4.4; GeometricTopology §§7.3, 11.2.

### 11.5 Totally geodesic boundary

Prove: if `(M, P)` is pared acylindrical with `∂₀M ≠ ∅` and `M` Haken, then `M ∖ P` carries a
complete hyperbolic metric of finite volume with totally geodesic boundary `∂₀M ∖ ∂P`, unique up to
isometry (Thurston; the statement of GeometrizationAndItsConsequences §5.3, and for `P = ∅` of §5.2,
which prove it from geometrization). Route: the complete pattern of `(M, P)`, labelled with `P`
parabolic and every component of `∂₀M` a mirror, has no corners, and is of hyperbolic type exactly
when `(M, P)` is pared acylindrical: an essential Euclidean suborbifold with boundary in mirror
faces is an essential annulus with boundary in `∂₀M`. §11.2 makes `O` a finite-volume hyperbolic
reflection orbifold, whose underlying space, with the mirrors as boundary, is `M ∖ P` with totally
geodesic boundary. Uniqueness: two such metrics double along `∂₀M` to finite-volume hyperbolic
metrics on the double, which are isometric by Mostow–Prasad (GeometricTopology §7.3) by an isometry
homotopic to the identity; it commutes with the reflection (an isometry homotopic to the identity
of a finite-volume hyperbolic manifold is the identity), so it preserves each copy of `M ∖ P`.

**Checks.**
- *Thurston's tripus.* The genus-two handlebody with `P` three annuli whose cores cut the boundary
  into two pairs of pants and bound no essential disc configuration is pared acylindrical, and its
  complement of `P` has a hyperbolic structure with totally geodesic boundary two thrice-punctured
  spheres, which have no moduli.
- *Products are excluded.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not acylindrical; doubling along
  `∂₀` gives `S × S¹` minus tori, Seifert fibred, and the theorem gives nothing.

*Needs:* §11.2; GeometricTopology §7.3.

### Dependencies

Layers 2, 5, 7, 9, 10; GeometricTopology §§7.2, 7.3, 8.3.1, 11.2;
SuturedManifoldsAndTautFoliations §3.1; CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 6.4;
GeometricallyFiniteKleinianGroups §§4.4, 8.1; GeometrizationAndItsConsequences §1.3.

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
- Thurston's compactness theorem for pared acylindrical manifolds and the bounded image theorem in
  the acylindrical case (Layer 6);
- the double limit theorem, the full measure of conical limit sets for finitely generated groups
  with `Λ = Ĉ`, Sullivan's rigidity theorem and the hyperbolization of mapping tori and
  semi-bundles (Layer 7);
- McMullen's theorem on Poincaré series, McMullen's contraction theorem and Thurston's fixed-point
  theorem (Layer 8), and the gluing theorem (Layer 9);
- patterned manifolds and their right-angled reflection orbifolds, Davis covers, Andreev's theorem
  in the right-angled case with hyperideal vertices, and the orbifold trick (Layer 10);
- the Haken forms of the hyperbolization theorem: pared, closed, torus boundary and totally
  geodesic boundary (Layer 11).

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
  hierarchies (GeometricTopology, SuturedManifoldsAndTautFoliations);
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
  proved topologically), for §8.3.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

Pull request #7236.

- §1.4 (translation length), for §3.3.
- §2.1 (`limitSet` and `Ω`, copied in `Suggested.lean`) and §2.3 (elementary groups), for
  Layers 3, 6 and 7.
- §4.1 (`IsConicalLimitPoint`, copied in `Suggested.lean`), for §7.2.
- §4.3 (geometric finiteness) and §4.4 (finite covolume), for Layers 5, 10 and 11.
- §6.1 (Kleinian manifold), §6.2 (Marden's theorem), §7.3 (Ahlfors finiteness) and §7.4 (measure of
  limit sets), for Layers 5 and 7.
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
- §9.1 (visual harmonic functions) and §9.4 (strongly parabolic manifolds), for §7.2.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

Pull request #7202.

- §1.4 (boundary patterns, usefulness, cutting) and §1.5 (pared manifolds), for Conventions 2–3
  and Layer 10.
- §2.1 (Waldhausen's isotopy theorem for surfaces), for §6.1.
- §5.3 (the torus theorem for Haken manifolds and the topological characterization of pared
  manifolds), for §§11.3, 11.4.
- §6.4 (the characteristic submanifold relative to the boundary), for §§8.3, 11.4.

### From TauCetiRoadmap.GeometricTopologyPartII

Pull request #3784.

- §2.1 (character varieties), for §3.3.
- §5.3 (essential surfaces dual to actions on trees), for §6.1.

### From TauCetiRoadmap.SuturedManifoldsAndTautFoliations

Pull request #7152.

- §3.1 (hierarchies adapted to a surface), for §11.1.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

Pull request #7164.

- §3.3 (Selberg's lemma), for §1.4.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.6 (actions on trees), §9.2 (`Λ`-trees) and §9.3 (length functions and actions on `Λ`-trees),
  for Layer 3.

### From TauCetiRoadmap.TeichmullerGeometry

- §§2.1–2.4 (the complex structure of Teichmüller space), §3.3 (proper discontinuity), §4.5
  (uniformization) and §§7.1–7.3 (Fenchel–Nielsen coordinates), for §1.1.
- §7.4 (quasiconformal maps) and §7.5 (Teichmüller's theorem and metric), for §§1.2, 7.3.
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
- X. Bao and F. Bonahon, *Hyperideal polyhedra in hyperbolic manifolds*, Bull. Soc. Math. France 130
  (2002).
- L. Bers, *On boundaries of Teichmüller spaces and on Kleinian groups I*, Ann. of Math. 91 (1970).
- L. Bers, *An extremal problem for quasiconformal mappings and a theorem by Thurston*, Acta Math.
  141 (1978).
- M. Bestvina, *Degenerations of the hyperbolic space*, Duke Math. J. 56 (1988).
- M. Bestvina and M. Feighn, *Stable actions of groups on real trees*, Invent. Math. 121 (1995).
- P. Buser, *Geometry and spectra of compact Riemann surfaces*, Birkhäuser (1992).
- M. Culler and J. W. Morgan, *Group actions on R-trees*, Proc. London Math. Soc. (3) 55 (1987).
- M. W. Davis, *Groups generated by reflections and aspherical manifolds not covered by Euclidean
  space*, Ann. of Math. 117 (1983).
- A. Fathi, F. Laudenbach and V. Poénaru, *Travaux de Thurston sur les surfaces*, Astérisque 66–67
  (1979).
- F. P. Gardiner, *Teichmüller theory and quadratic differentials*, Wiley (1987).
- M. Kapovich, *Hyperbolic manifolds and discrete groups*, Progress in Math. 183, Birkhäuser (2001),
  the chapters on Thurston's hyperbolization theorem.
- R. P. Kent IV, *Skinning maps*, Duke Math. J. 151 (2010); eprint math/0612566, whose numbering
  (Theorems 4 and 41) is used here.
- C. Lecuire and K. Ohshika, *The bounded image theorem*, arXiv 2209.05023.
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
