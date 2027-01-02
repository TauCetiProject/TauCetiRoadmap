# Roadmap: Surface subgroups of hyperbolic 3-manifolds

**Summary.** The good pants method of Kahn and Markovic builds closed, nearly totally geodesic
surfaces in a hyperbolic 3-manifold `M = ℍ³/Γ` by gluing very many nearly totally geodesic pairs of
pants along their cuffs, each cuff of complex length close to `2R`, with a shift of `1` at every
gluing. Mixing of the frame flow makes the pants that share a cuff equidistributed around it, and
Hall's marriage theorem then pairs them so that the glued surface is everywhere close to a perfect
one. A comparison with the perfect surface shows that the resulting surface group is quasi-Fuchsian
with a quasiconformal constant as close to `1` as we like. This roadmap builds the method and proves
its headline theorems:

- *The surface subgroup theorem* (Kahn–Markovic for closed `M`; Kahn–Wright for cusped `M` of finite
  volume). For every lattice `Γ ≤ PSL(2, ℂ)` and every `K > 1`, `Γ` contains a `K`-quasi-Fuchsian
  subgroup isomorphic to the fundamental group of a closed surface of genus at least `2`.
- *The local-to-global theorem.* An assembly of good pants and good hamster wheels is
  `K`-quasi-Fuchsian with `K → 1` as the goodness parameter tends to `0` (Kahn–Wright), and for
  assemblies of pants the constant is `1 + K₀ε` (Kahn–Markovic).
- *Ubiquity.* For every round circle `C ⊂ Ĉ` and every neighbourhood `U` of `C` there is a
  `K`-quasi-Fuchsian surface subgroup whose limit set lies in `U` and separates the points outside
  `U` as `C` does (Bergeron–Wise, who attribute it to Kahn–Markovic, for closed `M`; Kahn–Wright for
  cusped `M`); so any two points of `Ĉ` are separated by the limit set of such a subgroup, and the
  convex hulls of these limit sets give walls in `Γ`.
- *Cusped surfaces and peripheral walls* (Cooper–Futer's drilling construction, in the form that
  avoids subgroup separability). For a cusped `M`, every slope on every cusp is the slope of a cusp
  of an immersed quasi-Fuchsian surface with punctures, and two slopes on each cusp give walls on
  which each cusp group acts properly. Through Baker–Cooper's prefabricated manifolds, every slope
  is also the immersed slope of such a surface all of whose cusps go to multiples of that one slope
  (Cooper–Futer).
- *Counting.* For closed `M` the number of conjugacy classes of surface subgroups of genus at most
  `g` lies between `(c₁g)^{2g}` and `(c₂g)^{2g}` for large `g`, and the lower bound holds for
  classes up to commensurability and conjugacy (Kahn–Markovic).
- *The Ehrenpreis conjecture* (Kahn–Markovic). Any two closed Riemann surfaces of genus at least
  `2` have finite covers that are `K`-quasiconformally equivalent, for every `K > 1`.

In Tau Ceti it builds on KleinianGroups and GeometricTopology for the action of `PSL(2, ℂ)` on `ℍ³`,
hyperbolic manifolds and their cusps; on CoarseGeometryOfGroupsDictionary for quasi-isometries,
hyperbolic groups and convergence actions; on TeichmullerGeometry for Fenchel–Nielsen coordinates,
quasiconformal maps and the Douady–Earle extension; and on Mathlib's Hall marriage theorem. Limit
sets and quasi-Fuchsian groups, exponential mixing of the frame flow with the counts of connections,
closed geodesics and cusp excursions, and the other inputs it takes from Kleinian groups and
3-manifold topology are stated below in the form used; their general theory belongs to
GeometricallyFiniteKleinianGroups, HomogeneousDynamicsOnHyperbolicManifolds and neighbouring
roadmaps. Its walls are the input to the Bergeron–Wise cubulation of closed hyperbolic 3-manifold
groups and, with the relative cubulation of cusped groups, to the virtual specialness of all
finite-volume hyperbolic 3-manifold groups on the way to Agol's theorems.

How to read the build. Layer 0 states the inputs from Kleinian groups, coarse geometry,
quasiconformal maps, the frame flow and 3-manifold topology in the form used. Layer 1 sets up
complex distances, skew pants, complex Fenchel–Nielsen coordinates, frames and the perfect models.
Layer 2 defines components and assemblies. Layer 3 proves that good assemblies are nearly Fuchsian,
by the route of the appendix of Kahn–Wright, which replaces the derivative estimates of
Kahn–Markovic by estimates on products of matrices. Layer 4 counts good curves and good pants with
the connection counts of Layer 0. Layer 5 matches pants and proves the closed theorem; Layer 6 adds
hamster wheels and umbrellas for cusped manifolds. Layer 7 proves ubiquity and builds walls. Layer 8
counts surface subgroups. Layers 9 and 10 run the method on a closed surface, where pants on the two
sides of a curve must be balanced (the good pants homology), and prove the Ehrenpreis conjecture.
Layer 11 drills closed surfaces in Dehn fillings to obtain cusped quasi-Fuchsian surfaces with
prescribed slopes, and their walls, and then glues such surfaces into prefabricated manifolds to
obtain surfaces with a single immersed slope.

## Conventions

- **Carriers.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ`, `Ĉ` is Mathlib's `OnePoint ℂ`, and `PSL(2, ℂ)`
  acts on both by Möbius transformations (KleinianGroups §0.1; §0.1 extends the action to `ℍ³ ∪ Ĉ`).
  `ℍ² ⊂ ℍ³` is the vertical half-plane over `ℝ`, with `∂ℍ² = ℝ̂ = ℝ ∪ {∞}` (`realCircle`), and
  `PSL(2, ℝ) ≤ PSL(2, ℂ)`. A *round circle* is `c • ℝ̂` for some `c ∈ PSL(2, ℂ)` (`IsRoundCircle`).
  On `Ĉ` distances are chordal: `Ĉ` is identified with the unit sphere of `ℝ³` by stereographic
  projection and carries the restriction of the Euclidean distance, so that
  `d(z, w) = 2|z − w|/(√(1 + |z|²) √(1 + |w|²))` for `z, w ∈ ℂ`.
- **Lattices and manifolds.** A *lattice* is a subgroup `Γ ≤ PSL(2, ℂ)` with `Γ.IsCofiniteKleinian`
  (Tau Ceti; discreteness is part of it). `M = ℍ³/Γ` is *closed* when `Γ` has no parabolic element
  (Tau Ceti `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`), which for a lattice is cocompactness
  (§0.4), and *cusped* otherwise. Layers 4 to 8 assume `Γ` torsion free (`Γ.IsTorsionFreeKleinian`);
  the headline theorems allow torsion, through a torsion-free subgroup of finite index (§5.4).
- **Surface groups.** `π₁S_g` is Tau Ceti's `TauCeti.SurfaceGroup.Orientable g 0`. A subgroup
  `H ≤ PSL(2, ℂ)` is a *surface group of genus `g`* if `H ≃* π₁S_g` (`IsSurfaceGroup`); a *surface
  subgroup* of `Γ` is such an `H ≤ Γ` with `g ≥ 2`. Kahn–Markovic's *Counting essential surfaces*,
  Definition 1.1, takes images of injective homomorphisms `π₁S_g → Γ`, which is the same.
- **Quasi-Fuchsian.** Limit sets `Λ`, domains of discontinuity `Ω`, quasi-Fuchsian groups and
  `K`-quasi-Fuchsian groups are those of §0.2; a quasi-Fuchsian surface subgroup of `Γ` is a surface
  subgroup that is quasi-Fuchsian (`IsQuasiFuchsianSurfaceSubgroup`). Quasiconformal maps and their
  dilatation `K(f)` are TeichmullerGeometry §7.4's.
- **Quasisymmetry.** For distinct `a, b, c, d ∈ Ĉ` let
  `[a, b, c, d] = ((a − c)(b − d))/((a − d)(b − c))` be the cross ratio, extended continuously to
  `∞`. An embedding `f : ℝ̂ → Ĉ` is *`δ`-quasi-Möbius* if
  `|[f a, f b, f c, f d] − [a, b, c, d]| < δ` whenever `(a, b, c, d) = A(−1, 1, 0, ∞)` for some
  `A ∈ PSL(2, ℝ)`; this is Kahn–Wright's `(1 + δ)`-quasisymmetry (their §A.7: every standard
  quadruple is at most `δ`-distorted), stated without normalization. An embedding `f : ℝ̂ → Ĉ` with
  `f(∞) = ∞` is *`η`-quasisymmetric*, for a homeomorphism `η : [0, ∞) → [0, ∞)`, if
  `|f x − f a| ≤ η(t)|f x − f b|` whenever `x, a, b ∈ ℝ` and `|x − a| ≤ t|x − b|`; a general
  embedding is `η`-quasisymmetric if `m ∘ f` is for a Möbius `m` with `m(f(∞)) = ∞`, which does not
  depend on `m`, the Möbius maps fixing `∞` being similarities. A family `η_δ` *tends to the
  identity* as `δ → 0` if `η_δ → id` uniformly on compact subsets of `[0, ∞)` and
  `η_δ(t) ≤ C max(t^{1+τ(δ)}, t^{1/(1+τ(δ))})` with `τ(δ) → 0`; this is the sense in which this
  roadmap reads the Tukia–Väisälä item of §0.8.
- **Complex length and complex distance.** The complex length of a loxodromic `g` is
  `λ(g) = ℓ + iθ ∈ ℂ/2πiℤ` of §0.1. For oriented geodesics `α, β` of `ℍ³` with a common
  perpendicular `η`, oriented from `α` to `β`, the *complex distance* `d_η(α, β) ∈ ℂ/2πiℤ` has real
  part the length of `η` and imaginary part the angle from the parallel transport of `α'` along `η`
  to `β'`, measured by the right-hand rule about `η` (Kahn–Markovic §2.1). The same notation
  `d_γ(η₁, η₂)` is used along a geodesic `γ` between two geodesics perpendicular to it.
- **Normalization of `R` and `ε`.** We follow Kahn–Wright §2. A closed geodesic is *`(R, ε)`-good*
  if its complex length is within `2ε` of `2R`; a skew pair of pants is good if its three
  half-lengths are within `ε` of `R` (§2.1); the perfect pants `P_R` has three cuffs of length `2R`.
  Kahn–Markovic's surface subgroup paper and counting paper write `R/2` for the half-length, so
  their `R` is our `2R`; their Ehrenpreis paper uses `R` as here in its §2, though its introduction
  describes the model pants with cuffs of length `R`. The matching condition is
  `|foot_γ(σπ) − τ(foot_γ π)| < ε/R` with `τ(v) = v + 1 + iπ` (Kahn–Wright §5.2), equivalently
  reduced twist-bend `s` within `ε/R` of `1` (§1.3).
- **Frames.** A *frame* of `ℍ³` is a positively oriented orthonormal frame `(q, w, v)` at a point;
  the frame bundle `F(ℍ³)` is identified with `PSL(2, ℂ)` and the frame flow with right
  multiplication by `a_t = diag(e^{t/2}, e^{−t/2})`, as in §0.1 (frames of `ℍ²` are `PSL(2, ℝ)`).
  For frames `u, v` the element `u → v ∈ PSL(2, ℂ)` is defined by `u · (u → v) = v`; `d` is a fixed
  left-invariant Riemannian metric on `PSL(2, ℂ)` and `d(u, v) = d(1, u → v)` (Kahn–Wright §A.3).
- **Heights.** For `M` of finite volume, the *height* of a point is that of §0.4 (the depth in a
  cusp, `0` on the compact core); the height of a closed geodesic or a geodesic segment is the
  maximum height of its points, and that of a component (§2.1) the maximum height of its cuffs.
  Kahn–Wright use the signed distance to the boundary of the horoballs of a universal Margulis
  constant; the two heights differ by at most a constant depending on `M`, and every threshold below
  is at least a positive multiple of `log R`, which absorbs that constant into the choice of `R₀`.
  For closed `M` every height is `0`.
- **Asymptotic conventions.** "For `R` large" means for `R ≥ R₀`, where `R₀` depends only on the
  quantities named before it; `C(ε, M)` denotes constants depending only on `ε` and `M`. Where
  Kahn–Wright fix `R` to be an integer (the hamster wheel has `R` inner cuffs), so do we.
- **Quasi-geodesics.** `(L, c)`-quasi-geodesics and quasi-isometric embeddings are those of
  CoarseGeometryOfGroupsDictionary §1.3. A subgroup `H` of a finitely generated group is
  *undistorted* if it is finitely generated and its inclusion is a quasi-isometric embedding for
  word metrics.
- **Cusps and slopes.** For a torsion-free lattice `Γ`, a *cusp group* is a maximal parabolic
  subgroup `P ≤ Γ`, the translations `z ↦ z + v`, `v` in a lattice `L_P ⊂ ℂ`, after conjugating its
  fixed point to `∞` (§0.4); a *slope* of `P` is a maximal cyclic subgroup of `P`. A subgroup
  `H ≤ Γ` *has slope `α` at `P`* if `γHγ⁻¹ ∩ P` is a nontrivial subgroup of `α` for some `γ ∈ Γ`.
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 0: Kleinian groups, quasiconformal maps, the frame flow and 3-manifold topology

This layer states, in the form Layers 1–11 use, the results on Kleinian groups, quasi-isometries,
quasiconformal maps, the frame flow and the topology of 3-manifolds that the good pants method takes
from neighbouring areas. Each section names the roadmap and layer of Tau Ceti where its statements
belong; the general theories are planned there (Scope and ownership, below).

### 0.1 The sphere at infinity, frames and complex length

These statements belong in GeometricallyFiniteKleinianGroups Layer 1 and
HomogeneousDynamicsOnHyperbolicManifolds Layer 1. Prove, from the explicit formulas of
KleinianGroups §§0.1 and 0.4 and conjugation to normal forms:

- *the closed ball*: `ℍ³ ∪ Ĉ`, topologized so that `(w_n, t_n) → z ∈ ℂ` iff `w_n → z` and
  `t_n → 0`, and `(w_n, t_n) → ∞` iff `|w_n|² + t_n² → ∞`, is compact, and `PSL(2, ℂ)` acts on it
  by homeomorphisms, by the Möbius action on `ℍ³` and on `Ĉ` (Poincaré extension). `ℍ³` is Gromov
  hyperbolic (CoarseGeometryOfGroupsDictionary §3.1): a geodesic triangle lies in a totally geodesic
  plane, isometric to the hyperbolic plane, whose geodesic triangles are `log(1 + √2)`-slim (that
  section's Check). The identity of `ℍ³` extends to a `PSL(2, ℂ)`-equivariant homeomorphism from its
  Gromov bordification (CoarseGeometryOfGroupsDictionary §3.2) onto `ℍ³ ∪ Ĉ`; likewise for the
  vertical half-plane `ℍ²` over `ℝ` and `ℍ² ∪ ℝ̂`;
- *geodesics, planes and horoballs*: distinct `a, b ∈ Ĉ` are the ends of a unique geodesic line of
  `ℍ³`; every round circle `C ⊆ Ĉ` bounds a unique totally geodesic plane, whose two complementary
  open half-spaces have closures in `ℍ³ ∪ Ĉ` meeting `Ĉ` in the two closed discs bounded by `C`, and
  `PSL(2, ℂ)` acts transitively on planes; the horoballs at `∞` are the sets `{t > h}`, those at
  `z ∈ ℂ` their images under a Möbius map sending `∞` to `z`, and horoballs are convex;
- *frames*: `PSL(2, ℂ)` acts simply transitively on the positively oriented orthonormal frames of
  `ℍ³`, the stabilizer of `(0, 1)` being the image of `SU(2)` (KleinianGroups §0.1), which acts on
  the tangent space there as `SO(3)`. A frame at `(0, 1)` whose first vector points upwards
  therefore identifies the frame bundle `F(ℍ³)` with `PSL(2, ℂ)`, and the frame flow with right
  multiplication by `a_t = diag(e^{t/2}, e^{−t/2})`, which moves `(0, 1)` to `(0, e^t)`, a distance
  `|t|` (KleinianGroups §0.4); the frames of `ℍ²` form `PSL(2, ℝ)`;
- *complex length*: `g ∈ PSL(2, ℂ)` is loxodromic iff `tr² g ∉ [0, 4]`, and then `g` is conjugate to
  `z ↦ kz` with `|k| > 1`; its complex length `λ(g) = log k = ℓ(g) + iθ(g) ∈ ℂ/2πiℤ` satisfies
  `tr² g = 4 cosh²(λ(g)/2)`, `λ(gⁿ) = nλ(g)` for `n ≥ 1` and `λ(hgh⁻¹) = λ(g)`, and `ℓ(g)` is the
  translation length `inf_p d(p, g p)`, attained exactly on the axis, the geodesic joining the two
  fixed points; parabolic and elliptic elements have translation length `0`;
- *closed geodesics*: for a torsion-free Kleinian group `Γ` and `M = ℍ³/Γ` (GeometricTopology §7.1),
  free homotopy classes of loops in `M` correspond to conjugacy classes in `Γ`, and a class contains
  a closed geodesic iff its elements are loxodromic; the geodesic is then unique, the image of the
  axis, of length `ℓ(γ)` and holonomy rotation `θ(γ)`;
- *linearity*: the adjoint action of `SL(2, ℂ)` on its Lie algebra `sl(2, ℂ) ≅ ℝ⁶` has kernel
  `{±1}`, so it gives a continuous injective homomorphism `PSL(2, ℂ) → GL(6, ℝ)`.

*Needs:* KleinianGroups §§0.1, 0.2, 0.4; CoarseGeometryOfGroupsDictionary §§3.1, 3.2;
GeometricTopology §7.1; Mathlib `Matrix.SpecialLinearGroup`.

**Checks.**

- `diag(2, 1/2)` acts by `(w, t) ↦ (4w, 4t)`, with `tr² = 25/4 = 4 cosh²(log 2)` and `λ = log 4`.
  `diag(2i, −i/2)` is `z ↦ −4z`, with `tr² = −9/4`, `λ = log 4 + iπ` and
  `4 cosh²(λ/2) = 2 + 2 cosh(log 4 + iπ) = 2 − 17/4 = −9/4`; the real formula `4 cosh²(ℓ/2) = 25/4`
  would give the wrong sign, so the rotation part matters.
- `(1 1; 0 1)` has translation length `0`, not attained: `cosh d((n, t), (n + 1, t)) = 1 + 1/(2t²)`
  tends to `1` as `t → ∞` and never equals it.

### 0.2 Limit sets, conical points and quasi-Fuchsian groups

These statements belong in GeometricallyFiniteKleinianGroups Layers 2, 4 and 10. For a subgroup
`Γ ≤ PSL(2, ℂ)` its *limit set* `Λ(Γ)` is CoarseGeometryOfGroupsDictionary §5.1's limit set of its
action on `Ĉ` (`limitSet`), and `Ω(Γ) = Ĉ ∖ Λ(Γ)` (`domainOfDiscontinuity`). A point `ξ ∈ Ĉ` is a
*conical limit point* of `Γ` if some geodesic ray ending at `ξ` passes within a bounded distance of
infinitely many points of an orbit `Γo` (Kapovich–Liu, §1, p. 2, with its footnote 2), and a
*parabolic fixed point* if a parabolic element of `Γ` fixes it. For a Kleinian group `Γ` (a discrete
subgroup, KleinianGroups §1.1) prove:

- `Λ(Γ)` is closed, `Γ`-invariant and the set of accumulation points in `Ĉ` of the orbit of any
  `o ∈ ℍ³` (Thurston's notes, §8.1, where this is the definition); `Γ` acts properly discontinuously
  on `ℍ³ ∪ Ω(Γ)`; `Λ(gΓg⁻¹) = gΛ(Γ)`, and `Λ(Γ₀) ⊆ Λ(Γ)` for `Γ₀ ≤ Γ`, with equality when `Γ₀` has
  finite index; and the action on `Ĉ` is a convergence action (CoarseGeometryOfGroupsDictionary
  §5.1), since sending three distinct points of `Ĉ` to the centre of the ideal triangle they span is
  a proper equivariant map to `ℍ³`, on which `Γ` acts properly (KleinianGroups §1.1);
- the conical limit points are the conical points of CoarseGeometryOfGroupsDictionary §5.2 for the
  action on `Ĉ`; they lie in `Λ(Γ)`, and a conical limit point of a subgroup of `Γ` is one of `Γ`.
  For a torsion-free lattice `Γ` no parabolic fixed point is conical: the orbit of a point outside
  the horoballs of GeometricTopology §7.3.1 stays outside them, while a ray ending at a parabolic
  fixed point enters the horoball there arbitrarily deeply;
- *lattices*: if `Γ` is a lattice then `Λ(Γ) = Ĉ`. Proved here: a closed round disc `N ⊆ Ω(Γ)`
  together with the closed half-space over it is compact in `ℍ³ ∪ Ω(Γ)`, so only finitely many of
  its translates meet it, and the open half-space over `N`, of infinite volume, maps finite-to-one
  into `ℍ³/Γ`, against finite covolume (KleinianGroups §1.3);
- *quasi-Fuchsian groups*: `Γ` is *quasi-Fuchsian* (`IsQuasiFuchsian`) if it is finitely generated,
  `Λ(Γ)` is a Jordan curve and each of the two components of `Ω(Γ)` is `Γ`-invariant (Thurston's
  notes, Definition 8.7.1, with finite generation and the invariance added), and
  *`K`-quasi-Fuchsian* if `Γ = f G f⁻¹` for a Fuchsian group `G ≤ PSL(2, ℝ)` and a
  `K`-quasiconformal homeomorphism `f` of `Ĉ` (TeichmullerGeometry §7.4, on the Riemann surface
  `Ĉ`). A torsion-free quasi-Fuchsian group is `K`-quasi-Fuchsian for some `K`, with `G` finitely
  generated of the first kind (Thurston's notes, Proposition 8.7.2, Marden). So a quasi-Fuchsian
  group isomorphic to the fundamental group of a closed surface of genus at least `2` has no
  parabolic element: `G` is then torsion free of finite area with closed-surface fundamental group,
  so cocompact, and `f` preserves the number of fixed points of each element.

*Needs:* §0.1; CoarseGeometryOfGroupsDictionary §§5.1, 5.2; KleinianGroups §§1.1, 1.3;
GeometricTopology §7.3.1; TeichmullerGeometry §7.4.

**Checks.**

- `⟨z ↦ 2z⟩` has `Λ = {0, ∞}`, both points conical. The translations by `ℤ[i]` have `Λ = {∞}`, and
  `∞` is not conical: every orbit point of `(0, 1)` has height `1`, at distance at least `log T`
  from `(0, T)`. `PSL(2, ℤ)` has `Λ = ℝ̂`.
- The non-discrete `PSU(2)` has `Λ = Ĉ`, since its orbits on `Ĉ` are all of `Ĉ`, while its orbit of
  `(0, 1)` is a point: the first item needs discreteness.

### 0.3 Convex hulls and the nearest-point retraction

These statements belong in GeometricallyFiniteKleinianGroups Layer 3. For a closed `A ⊆ Ĉ` with at
least two points, the *convex hull* `CH(A) ⊆ ℍ³` is the intersection of the closed half-spaces of
`ℍ³` whose closures in `ℍ³ ∪ Ĉ` contain `A` (Thurston's notes, §8.1, the proof of Proposition
8.1.2, where it is also the Euclidean convex hull in the projective model). Prove:

- `CH(A)` is closed and convex, contains every geodesic with both ends in `A`, and its closure in
  `ℍ³ ∪ Ĉ` meets `Ĉ` exactly in `A`; `CH(gA) = g CH(A)` for `g ∈ PSL(2, ℂ)`; for a closed round disc
  `N ⊆ Ĉ ∖ A`, `CH(A)` lies in the closed half-space complementary to the open half-space over `N`;
- *boundary*: when `A` is not contained in a round circle, `∂CH(A)` is a complete hyperbolic
  surface in its path metric (Thurston's notes, §8.5, the paragraph before Proposition 8.5.1, which
  says it for every closed `A`); when `A` is a Jordan curve that is not a round circle,
  `CH(A)` has nonempty interior, and its boundary in `ℍ³` is the boundary sphere of the convex body
  it spans in the projective model minus `A`, so it has two components, one facing each component
  of `Ĉ ∖ A`;
- *Carathéodory*: every point of `CH(A)` lies in an ideal tetrahedron, possibly degenerate, with
  vertices in `A` (Carathéodory's theorem in the projective model, where hyperbolic convexity is
  affine convexity), and every point of an ideal tetrahedron lies within `c₀ = log(1 + √2) + log √3`
  of one of its edges. Proved here: a point `x` of the tetrahedron `abcd` lies on a geodesic from
  `a` to a point `y` of the face `bcd`; the triangle `a y b` is `log(1 + √2)`-slim (§0.1), so `x`
  lies within `log(1 + √2)` of the edge `ab` or of a point of `[y, b] ⊆ bcd`, and every point of an
  ideal triangle lies within `log √3`, the inradius, of one of its sides;
- *nearest-point retraction*: `ℍ³` is a CAT(0) space in the sense of CATZeroSpaces §1.1, its CN
  inequality being the Hessian bound of RealSemisimpleLieGroups §5.4 integrated along a geodesic
  (`ℍ³` is a Hadamard manifold, GeometricTopology §7.1); so for a nonempty closed convex `C ⊆ ℍ³`
  the nearest-point map `r : ℍ³ → C` is well defined and `1`-Lipschitz (CATZeroSpaces §3.3), and it
  commutes with every isometry preserving `C`.

*Needs:* §0.1; CATZeroSpaces §§1.1, 3.3; RealSemisimpleLieGroups §5.4; GeometricTopology §7.1.

**Checks.**

- For `A = ℝ̂`, `CH(A)` is the vertical half-plane over `ℝ` and `r(w, t) = (Re w, √(t² + (Im w)²))`;
  for `A = {0, ∞}`, it is the vertical axis over `0` and `r(w, t) = (0, √(|w|² + t²))`, the value
  of `s > 0` minimizing `cosh d((w, t), (0, s)) = 1 + (|w|² + (t − s)²)/(2ts)`.
- `CH(A)` of three points is the ideal triangle they span, with empty interior, as is `CH(A)` for
  every `A` contained in a round circle. So the boundary item needs its hypothesis: for
  `A = {0, ∞}` the boundary of `CH(A)` in `ℍ³` is the axis itself, a line, and for three points it
  is an ideal triangle, a surface with geodesic boundary.

### 0.4 Cusps, finite generation and geometric finiteness

These statements belong in GeometricallyFiniteKleinianGroups Layers 3 and 4 and
HomogeneousDynamicsOnHyperbolicManifolds Layers 1 and 4. Prove:

- *cusps of a lattice*: let `Γ` be a torsion-free lattice and `M = ℍ³/Γ`. By GeometricTopology
  §§7.3 and 7.3.1, `M` is the interior of a compact manifold whose boundary consists of tori, so `Γ`
  is finitely generated; its maximal parabolic subgroups fall into finitely many conjugacy classes
  and are the stabilizers `Γ_ξ ≅ ℤ²` of its parabolic fixed points, acting after conjugation of `ξ`
  to `∞` by the translations `z ↦ z + v`, `v` in a lattice `L_ξ ⊂ ℂ`; there is a `Γ`-invariant
  family of disjoint open horoballs, one at each parabolic fixed point and precisely invariant under
  its stabilizer, whose quotients are the cusps of `M`; and `M` is compact iff `Γ` has no parabolic
  element. The *height* of a point of `M` is its depth in the cusps, the distance to the boundary of
  their union, and `0` outside them;
- *finite generation*: every lattice is finitely generated, with torsion or not. Proved here, by
  Macbeath's lemma: if `F ⊆ ℍ³` is open and connected, `ΓF = ℍ³` and the set `S` of `γ` with
  `γF ∩ F ≠ ∅` is finite, then `S` generates `Γ`, since the subgroup `Γ′` it generates has `Γ′F`
  and `(Γ ∖ Γ′)F` disjoint, open and covering `ℍ³`. Take for `F` the union of a neighbourhood of a
  compact set whose translates cover the complement of the cusp horoballs and, for each of the
  finitely many cusp classes, a horoball at a parabolic fixed point intersected with the preimage
  of a compact fundamental set of its stabilizer on the horosphere; the horoballs come from the
  Margulis lemma for the discrete group `Γ` (GeometricTopology §7.3);
- *geometric finiteness*: a Kleinian group `Γ` is *geometrically finite* if every point of `Λ(Γ)` is
  a conical limit point or a *bounded parabolic fixed point*, one with `(Λ(Γ) ∖ {ξ})/Γ_ξ` compact
  (Beardon–Maskit; Kapovich–Liu, Theorem 1.1 and §1, p. 2). When `Λ(Γ)` has at least three points
  this says that the restriction to `Λ(Γ)` of the convergence action of §0.2 is a geometrically
  finite convergence action (CoarseGeometryOfGroupsDictionary §5.4), whose peripheral subgroups, the
  stabilizers of the bounded parabolic points, are the maximal parabolic subgroups of `Γ`; so
  geometric finiteness is preserved by every homeomorphism of `Ĉ` conjugating `Γ` to a Kleinian
  group. For non-elementary `Γ` it is equivalent to each of the following (Kapovich–Liu, Theorem
  1.4, Bowditch's characterizations): (3) the part of `CH(Λ(Γ))` outside a `Γ`-invariant family of
  disjoint open horoballs at the parabolic fixed points is compact modulo `Γ`; (4) for some `η > 0`
  the `η`-neighbourhood of `CH(Λ(Γ))` has finite volume modulo `Γ`, and the orders of the finite
  subgroups of `Γ` are bounded;
- consequences: a torsion-free lattice is geometrically finite, by (4); a geometrically finite `Γ`
  with `Λ(Γ) ≠ Ĉ` has infinite covolume (§0.2); a finitely generated non-elementary Fuchsian group
  is geometrically finite by (3), its convex hull in `ℍ³` being its Nielsen core in the vertical
  plane `ℍ²`, compact modulo the group after removing finitely many cusp horodiscs
  (FuchsianOrbifoldsPartII §0.3), and so is every torsion-free quasi-Fuchsian group, a
  quasiconformal conjugate of a finitely generated Fuchsian group of the first kind (§0.2); and a
  parabolic fixed point of a geometrically finite subgroup of a torsion-free lattice is bounded,
  being a parabolic fixed point of the lattice and so not conical (§0.2).

*Needs:* §§0.1–0.3; GeometricTopology §§7.3, 7.3.1; CoarseGeometryOfGroupsDictionary §5.4;
FuchsianOrbifoldsPartII §0.3; KleinianGroups §1.3.

**Checks.**

- The translations by `ℤ[i]` form a geometrically finite group: `Λ = {∞}`, and `(Λ ∖ {∞})/Γ_∞` is
  empty, hence compact.
- The fibre subgroup of a closed hyperbolic 3-manifold fibring over the circle has `Λ = Ĉ` and
  infinite covolume, so it is not geometrically finite: (4) fails, the convex core being the whole
  infinite-volume quotient.

### 0.5 Quasi-geodesics and boundaries of hyperbolic spaces

These statements belong in GromovHyperbolicGroups Layers 1, 3 and 4. Quasi-geodesics and
quasi-isometric embeddings are those of CoarseGeometryOfGroupsDictionary §§1.2–1.3, Gromov
hyperbolicity and boundaries those of its §§3.1–3.3. Prove:

- *the Morse lemma*: there is `D = D(δ, L, C)` such that in every geodesic space whose geodesic
  triangles are `δ`-slim, every `(L, C)`-quasi-geodesic segment is at Hausdorff distance at most `D`
  from every geodesic segment with the same endpoints (Bridson–Haefliger, Theorem III.H.1.7;
  Druţu–Kapovich, Theorem 11.40); the same for quasi-geodesic rays and lines and the geodesic rays
  and lines with the same endpoints in the boundary, when the space is proper;
- *local quasi-geodesics*: for all `δ, L, C` there are `k` and `(L′, C′)` such that every map of an
  interval into such a space whose restrictions to subintervals of length at most `k` are
  `(L, C)`-quasi-geodesics is an `(L′, C′)`-quasi-geodesic, and so at every scale `k′ ≥ k`
  (Coornaert–Delzant–Papadopoulos, Chapitre 3, Théorème 1.4);
- *boundary extension*: a quasi-isometric embedding `f : X → Y` of proper geodesic hyperbolic spaces
  extends to a topological embedding `f_∞ : ∂X → ∂Y`, the class of `(x_n)` going to that of
  `(f x_n)`, with `f ∪ f_∞` continuous at every boundary point (Bridson–Haefliger, Theorem
  III.H.3.9); close maps have equal extensions, `(g ∘ f)_∞ = g_∞ ∘ f_∞`, and an isometry acts on
  `∂X` by its extension;
- *the Švarc–Milnor lemma*: a group acting properly and cocompactly by isometries on a proper
  geodesic space is finitely generated, and its orbit maps are quasi-isometries for word metrics
  (Bridson–Haefliger, Proposition I.8.19); for a hyperbolic group the extension of an orbit map is
  an equivariant homeomorphism from its Gromov boundary onto that of the space.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 3.1, 3.2, 3.3.

**Checks.**

- In `ℝ²`, which is not hyperbolic, the path from `(0, 0)` along the axes to `(n, n)` is a
  `(√2, 0)`-quasi-geodesic at distance `n/√2` from the diagonal: the Morse lemma needs
  hyperbolicity.
- On a circle of length `ℓ` with its arc metric, whose triangles are `ℓ/4`-slim, the loop going once
  around is a closed `ℓ/2`-local geodesic, so the scale `k` of the second item must be large
  compared with `δ`.

### 0.6 Convex cocompact, quasiconvex and geometrically finite subgroups

These statements belong in GeometricallyFiniteKleinianGroups Layer 5, GromovHyperbolicGroups Layer
8 and RelativelyHyperbolicGroupsAndDehnFilling Layers 3 and 6. Prove:

- *convex cocompactness*: for a Kleinian group `Γ` consider (1) every point of `Λ(Γ)` is conical;
  (2) `Γ` is geometrically finite without parabolic elements; (3) `Γ` is finite or acts cocompactly
  on `CH(Λ(Γ))`; (4) `Γ` is finitely generated and its orbit maps `(Γ, d_P) → ℍ³` for finite
  generating families `P` are quasi-isometric embeddings (CoarseGeometryOfGroupsDictionary §§1.2,
  1.4). Then (2) ⇒ (3) ⇒ (4) ⇒ (1), and for subgroups of a torsion-free lattice (1) ⇒ (2), their
  parabolic fixed points not being conical (§0.2); `Γ` is *convex cocompact* when (1) holds. Route:
  (2) ⇒ (3) by §0.4, (3); (3) ⇒ (4) by the Švarc–Milnor lemma (§0.5), the hull being convex, hence
  isometrically embedded; (4) ⇒ (1) by the Morse lemma (§0.5), the images of geodesics of a Cayley
  graph staying near the geodesic rays they define. Under (4), `Γ` is hyperbolic and the extension
  of an orbit map is a `Γ`-equivariant homeomorphism `∂Γ ≃ Λ(Γ)` (§0.5);
- *cocompact groups*: a torsion-free cocompact Kleinian group `Γ` is hyperbolic with `∂Γ ≃ Ĉ`, the
  limit set of a subgroup in `∂Γ` corresponding to its limit set in `Ĉ`; for a finitely generated
  `H ≤ Γ`, `H` is geometrically finite iff it is convex cocompact iff it is undistorted iff it is
  quasiconvex in `Γ` (CoarseGeometryOfGroupsDictionary §4.2 for the last equivalence), `Γ` having no
  parabolic element (§0.4);
- *commensurators* (Gitik–Mitra–Rips–Sageev, Lemma 2.9 and the remark after it): for an infinite
  quasiconvex subgroup `H` of a hyperbolic group `G`, every `L` with `H ≤ L ≤ G` and `ΛL = ΛH`
  contains `H` with finite index; so `H` has finite index in `Stab_G(ΛH)`, which is its
  commensurator;
- *undistortion* (Hruska, Corollary 1.6, (1) ⇔ (3)): for a geometrically finite Kleinian group `Γ`,
  a subgroup is geometrically finite iff it is finitely generated and undistorted in `Γ`;
- *uniqueness of the boundary* (Hruska, Theorem 5.2, due to Yaman, with Theorem 7.2, due to
  Bowditch, as combined in the proof of his Proposition 7.1): if a group `G` has non-elementary
  geometrically finite convergence actions on two compact metrisable spaces with the same maximal
  parabolic subgroups, there is a `G`-equivariant homeomorphism between the spaces.

*Needs:* §§0.2–0.5; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 4.2, 5.4.

**Checks.**

- `⟨z ↦ 2z⟩` is convex cocompact, with `CH(Λ)` the axis; `⟨z ↦ z + 1⟩` is not: its orbit map
  `n ↦ (n, 1)` is not a quasi-isometric embedding, since `d((0, 1), (n, 1)) = 2 arsinh(n/2)`, about
  `2 log n`.
- `⟨a²⟩` in the free group on `{a, b}` has commensurator `⟨a⟩`, the stabilizer of its two limit
  points, of index `2` over it.

### 0.7 Moduli of ring domains and removable sets

These statements belong in PlanarQuasiconformalMaps §§1.3, 2.4, 3.1 and 6.1, which state them in
general; quasiconformal maps are those of TeichmullerGeometry §7.4. Prove:

- *moduli*: a ring domain `A ⊆ ℂ` (complement with two components) has a modulus `mod(A) ∈ (0, ∞]`,
  with `mod{r < |z| < R} = log(R/r)/(2π)`, monotone under inclusion of separating rings; and
  *Teichmüller's extremal problem*: if the bounded complementary component contains `x, y` and the
  unbounded one `z`, then `2π mod(A) ≤ log(16(|z − x|/|y − x| + 1))`, while the round annulus about
  `x` between the circles through `y` and `z` has `2π mod = log(|z − x|/|y − x|)` (Ahlfors,
  *Lectures on Quasiconformal Mappings*, Chapter I, Section D, and Chapter III);
- *quasi-invariance*: a `K`-quasiconformal map changes the modulus of a ring domain by a factor in
  `[1/K, K]` (Ahlfors, Chapter II, Sections A and B);
- *removability*: a homeomorphism of a domain of `Ĉ` that is `K`-quasiconformal off a point, a
  circle or a line is `K`-quasiconformal (Lehto–Virtanen, *Quasiconformal Mappings in the Plane*,
  Chapter V, §3). Route: the set is null and meets almost every horizontal and vertical line in at
  most two points, so the map is absolutely continuous on lines, and `‖Df‖² ≤ K J_f` almost
  everywhere gives local square integrability.

*Needs:* TeichmullerGeometry §7.4.

**Checks.**

- `{1 < |z| < 2}` and `{2 < |z| < 4}` inside `{1 < |z| < 4}` have moduli adding to
  `log 4/(2π)`; the map `z ↦ z|z|^{K−1}` multiplies the modulus of every round annulus about `0` by
  exactly `K`, so the factor of the second item is sharp.
- `f(x + iy) = x + iy` for `y ≥ 0` and `x + 2iy` for `y < 0` is conformal above `ℝ` and
  `2`-quasiconformal below; by the third item it is `2`-quasiconformal on `ℂ`.

### 0.8 Holomorphic families and extensions of quasisymmetric maps

These statements belong in GeometricallyFiniteKleinianGroups Layers 9 and 10. Prove:

- *holomorphic families* (Bers–Royden, Theorem 1; Mañé–Sad–Sullivan, the λ-lemma, §I.2, p. 193,
  proved in §II; Slodkowski, stated and proved in Douady's Bourbaki exposé, Théorème 2): let `Γ`
  be a non-elementary Kleinian group and `t ↦ ρ_t`, `t ∈ 𝔻`, a family of faithful homomorphisms
  `Γ → PSL(2, ℂ)` with discrete images, holomorphic in `t`, with `ρ_0`
  the inclusion. Then `ρ_t(γ) = f_t ∘ γ ∘ f_t⁻¹` for a `K`-quasiconformal homeomorphism `f_t` of
  `Ĉ` with `K ≤ (1 + |t|)/(1 − |t|)`. Route: `ρ_t` preserves the type of every element, the fixed
  points of the parabolic and loxodromic elements move holomorphically and injectively, giving an
  equivariant holomorphic motion of a dense subset of `Λ(Γ)`, which extends to a holomorphic motion
  of `Ĉ` with the stated dilatation (λ-lemma and Slodkowski's theorem), made equivariant on `Ω(Γ)`
  by the conformally natural extension of TeichmullerGeometry §5.2 (Earle–Kra–Krushkal);
- *boundary values* (Ahlfors, Chapter IV): a `K`-quasiconformal self-map of the
  upper half-plane extends to an `M(K)`-quasisymmetric homeomorphism of `ℝ̂`, with `M(K) → 1` as
  `K → 1`;
- *extension of quasisymmetric embeddings* (Tukia–Väisälä): an `η`-quasisymmetric embedding
  `ℝ̂ → Ĉ` extends to a `K(η)`-quasiconformal homeomorphism of `Ĉ`, with `K(η) → 1` as `η` tends to
  the identity in the sense of the Conventions;
- *the Douady–Earle estimate* (Douady–Earle): the conformally natural extension of an
  `M`-quasisymmetric homeomorphism of the circle (TeichmullerGeometry §5.2) is
  `K(M)`-quasiconformal, with `K(M) → 1` as `M → 1`.

*Needs:* §§0.2, 0.7; TeichmullerGeometry §§5.2, 7.4.

**Checks.**

- The bound on an elementary group, outside the item's hypothesis: for `Γ = ⟨z ↦ 2z⟩` and
  `ρ_t(z ↦ 2z) = (z ↦ 2^{1+t} z)`, loxodromic since `|2^{1+t}| > 1`, the conjugacy
  `f_t(z) = z exp(t log |z|)` has Beltrami coefficient of modulus `|t|/|2 + t| ≤ |t|`, so
  dilatation at most `(1 + |t|)/(1 − |t|)`.
- A family with `tr² ρ_t(γ) = 4 + t` for a parabolic `γ` makes `ρ_t(γ)` elliptic for `t ∈ (−1, 0)`:
  such a family is not faithful and discrete throughout `𝔻`, which is why the hypothesis is needed.

### 0.9 Exponential mixing and frame connections

These statements belong in HomogeneousDynamicsOnHyperbolicManifolds Layers 1, 6 and 7, which plan
the spectral gap, the decay of matrix coefficients and the counting arguments in general. Let `Γ` be
a lattice of `G = PSL(2, ℂ)` or of `G = PSL(2, ℝ)` and `μ_Γ` the `G`-invariant probability measure
on `Γ∖G`, which is the frame bundle of `ℍ³/Γ`, respectively the unit tangent bundle of `ℍ²/Γ`, when
`Γ` is torsion free (§0.1). Prove:

- *exponential mixing*: there are `q > 0` and, for `C¹` functions `ψ, φ`, a constant `C` depending
  only on their `C¹` norms such that
  `|∫ ψ(x a_t) φ(x) dμ_Γ − ∫ψ dμ_Γ ∫φ dμ_Γ| ≤ C e^{−q|t|}` for all `t` (Kahn–Markovic, Theorem 4.2,
  for cocompact `Γ ≤ PSL(2, ℂ)`, from the spectral gap and the decay of matrix coefficients, the
  same route serving every lattice; Kahn–Markovic's Ehrenpreis paper, Appendix 2, for closed
  surfaces);
- *unfolding*: for `ψ₁, ψ₂` compactly supported on `G` with periodizations `Pψᵢ`, the
  correlation of `Pψ₁ ∘ a_t` and `Pψ₂` is, up to the covolume, the sum over `γ ∈ Γ` of
  `∫ ψ₁(γ g a_t) ψ₂(g) dg`, each term the contribution of the geodesic segments of length `t` in the
  class `γ` between the supports (Kahn–Markovic §4.4; Mathlib
  `QuotientGroup.integral_eq_integral_automorphize`);
- *frame connections*: for frames `F₁, F₂` and `ε` below the injectivity radius there, and bumps
  `f_{F_i}` of integral `1` supported in `ε`-balls, the integral of `f_{F₁}(x a_t) f_{F₂}(x)`
  against the Liouville measure `Λ` of `Γ∖G` is `Λ(Γ∖G)⁻¹(1 + O(e^{−qt/2}))`, uniformly for `F₁, F₂`
  in all of `Γ∖G` for cocompact `Γ ≤ PSL(2, ℂ)` (Kahn–Markovic, Lemma 4.4) and in compact sets for
  every lattice, by the same route; for a closed hyperbolic surface this gives the Connection Lemma
  (Kahn–Markovic's Ehrenpreis paper, Lemma 3.1): for every `ε > 0` there is `L₀` such that for
  `L > L₀` and all unit vectors `(p, u), (q, v)` there are at least `e^{L − L₀}` geodesic segments
  from `p` to `q` of length within `ε` of `L` leaving within angle `ε` of `u` and arriving within
  `ε` of `v`;
- *orthogeodesics between short arcs* (Kahn–Markovic's Ehrenpreis paper, Theorem 3.2, proved there
  as Theorem 11.3): for a closed hyperbolic surface `S` there are `C, q > 0` such that for
  `δ = e^{−qL}` and oriented geodesic arcs `A, B` of length `δ²`, the geodesic segments of length in
  `[L, L + δ²]` from the right side of `A` to the left side of `B`, orthogonal to both, number
  `(8π² |χ(S)|)⁻¹ δ⁶ e^L (1 + O(δ))`; the paper prints `χ(S)` where the positive count needs
  `|χ(S)|`.

*Needs:* §§0.1, 0.4; Mathlib `QuotientGroup.integral_eq_integral_automorphize`.

**Checks.**

- The count of the last item is `a b h cosh L / Λ(T¹S)` with `a = b = h = δ²` and
  `Λ(T¹S) = 2π · area(S) = 4π²|χ(S)|`: `δ⁶ (e^L/2)/(4π²|χ(S)|) = δ⁶ e^L/(8π²|χ(S)|)` up to
  `e^{−2L}`.
- For `t ≤ 0` the mixing bound follows from `t ≥ 0`: `a_{−t} = s a_t s⁻¹` for `s = (0 −1; 1 0)`, the
  rotation by `π` about a geodesic through `(0, 1)` (KleinianGroups §0.1, Examples), and right
  translation by `s` preserves `μ_Γ` and carries `C¹` functions to `C¹` functions with comparable
  norms.

### 0.10 Connections between closed geodesics, good curves and cusp excursions

These statements belong in HomogeneousDynamicsOnHyperbolicManifolds Layer 7. Let `M = ℍ³/Γ` with
`Γ` a torsion-free lattice, heights as in §0.4. For oriented closed geodesics `γ₀, γ₁`, a
*connection* is a geodesic segment `α` meeting them orthogonally at its ends, with invariants
`I(α) = (n₀, n₁, w) ∈ I(γ₀, γ₁) = N¹(γ₀) × N¹(γ₁) × ℂ/2πiℤ`: the inward unit normals at the feet
and `w = ℓ(α) + iθ(α)`, `θ` the angle from the parallel transport of the tangent of `γ₀` along `α`
to the tangent of `γ₁`. `I(γ₀, γ₁)` carries the product of arc length and angle on each `N¹(γᵢ)`,
angle in `θ` and `e^{2ℓ} dℓ` in `ℓ`, unnormalized, and the product metric. Prove:

- *connections* (Kahn–Wright, Theorem 3.2, first part): there is `q > 0` depending on `Γ` such that,
  for `R⁻` large, `A ⊆ I(γ₀, γ₁)` with `ℓ ≥ R⁻` on `A` and the heights of the corresponding points
  of `γ₀, γ₁` at most `qR⁻`, and `η = e^{−qR⁻}`, the number `n(A)` of connections with `I(α) ∈ A`
  satisfies `(1 − η)|N_{−η}(A)| ≤ 32π² n(A) vol(M) ≤ (1 + η)|N_η(A)|`. Kahn–Wright normalize the
  measure on the first three coordinates to total mass `1`; with that reading the count would not
  scale with `ℓ(γ₀) ℓ(γ₁)`, and the constant `32π²` is that of the unnormalized measure;
- *intermediate excursions* (Kahn–Wright, Theorem 3.2, second part): for `A` of unit diameter, the
  connections with `I(α) ∈ A` and an intermediate cusp excursion of height at least `h` number at
  most `C(Γ) R⁺ e^{2R⁺ − 2h}`, `R⁺` the supremum of `ℓ` on `A`;
- *closed geodesics* (Margulis; Kahn–Wright, (3.1.1) and Lemma 3.1): the closed geodesics of length
  at most `T` number `~ e^{2T}/(2T)` in `M` and `~ e^T/T` on a closed hyperbolic surface; the
  `(R, ε)`-good ones in `M` number `≍ e^{4R}/R`, with constants depending on `ε` and `M`; and the
  fraction of good ones reaching height `h` is at most `C(Γ, ε) R e^{−2h}` for `R` large and
  `h ≥ 0`. Route for the last bound (Kahn–Wright, proof of Lemma 3.1): replace an excursion above
  height `h` by an orthogeodesic from a horosphere at height `0` to itself followed by a segment in
  the horoball; the cusp group gives at most `C e^{2h}` exit points for a given entry point.

*Needs:* §§0.1, 0.4, 0.9.

**Checks.**

- The constant `32π² = 4 · 8π²`: the frame bundle has Liouville measure `8π² vol(M)`, and
  `cosh ℓ sinh ℓ ~ e^{2ℓ}/4` gives the factor `4`.
- For closed `M` every height is `0`, the fraction of the third item is `0` for `h > 0`, and the
  height hypothesis of the first item is empty.

### 0.11 Pleated surfaces and finitely generated subgroups

These statements belong in TamenessAndTheCoveringTheorem Layers 3 and 8. Prove:

- *pleated surfaces* (Thurston's notes, §8.7, method (c), with Definitions 8.8.1 and 8.10.1): let
  `S` be a closed surface of genus at least `2`, `N = ℍ³/Γ` a complete hyperbolic 3-manifold and
  `f : S → N` a map injective on `π₁` sending every nontrivial element to a loxodromic one. For
  every maximal geodesic lamination `λ` of `S` with finitely many leaves (closed leaves, and leaves
  spiralling onto them bounding ideal triangles), `f` is homotopic to a *pleated surface* realizing
  `λ`: a map that is a path isometry for a hyperbolic metric on `S` in which `λ` is geodesic,
  totally geodesic on the complementary ideal triangles and sending the leaves of `λ` to geodesics.
  Route: send the closed leaves to their geodesics (§0.1), the other leaves to the geodesics joining
  the ends of the lifted closed geodesics they spiral onto, distinct by injectivity, and the ideal
  triangles to the ideal triangles these span;
- *finitely generated subgroups* (Thurston; Canary, *Marden's tameness conjecture: history and
  applications*, §8, the paragraph after Corollary 8.1): a finitely generated subgroup of a
  torsion-free geometrically finite Kleinian group of infinite covolume is geometrically finite.

*Needs:* §§0.1, 0.4.

**Checks.**

- A closed totally geodesic immersed surface is a pleated surface for every lamination, with no
  bending.
- Infinite covolume is needed in the second item: the fibre subgroup of a closed fibred hyperbolic
  3-manifold is finitely generated and not geometrically finite (§0.4, Check).

### 0.12 Orbifold Dehn fillings

These statements belong in GeometricConvergenceOfHyperbolicManifolds Layer 4. Let `M = ℍ³/Γ` be a
complete finite-volume hyperbolic 3-manifold with cusps, `α_i` a slope at the `i`-th cusp, and
`A ⊆ M` the complement of open horocusps at all the cusps. Prove (Thurston's notes, Theorem 5.8.2,
for its generalized Dehn filling coefficients, as Cooper–Futer use it in their Remark 4.10, with the
orbifold fillings of their §2): for `k` large the orbifold Dehn filling `N = M(kα_1, …, kα_n)` (Dehn
filling along the slopes, GeometricTopology §5.2, with cone angle `2π/k` along the cores) is a
closed hyperbolic orbifold `ℍ³/Γ_k` whose singular locus is the union `Δ` of the cores, and for
every `η > 0` there is `k₀` such that for `k ≥ k₀` there is an embedding `φ : A → N` that is
`η`-close to an isometry in `C²` and whose complement is a union of tubes about the components of
`Δ`.

*Needs:* GeometricTopology §§5.2, 7.3.

**Checks.**

- For the figure-eight knot complement the slope `(1, 0)` fills to `S³`, yet `k(1, 0)` for `k` large
  gives a closed hyperbolic orbifold with underlying space `S³` and singular locus the knot: large
  multiples avoid the exceptional slopes, while `k = 2, 3` give spherical and Euclidean orbifolds.

### 0.13 Subgroup separability of free groups and Scott's criterion

These statements belong in ResidualFinitenessAndSubgroupSeparability Layers 7 and 10. A subgroup `H`
of a group `G` is *separable* if it is an intersection of subgroups of finite index, and `G` is
*LERF* if its finitely generated subgroups are separable. Prove:

- free groups are LERF (M. Hall, Theorem 5.1), hence so are the fundamental groups of compact
  surfaces with nonempty boundary;
- *Scott's criterion* (Scott, *Subgroups of surface groups are almost geometric*, Lemma 1.4): let
  `X` be a connected Hausdorff space with a universal cover, `H ≤ π₁X` separable and `X_H` the cover
  for `H`. For every compact `C ⊆ X_H` there is a subgroup `K ⊇ H` of finite index such that
  `X_H → X_K` is injective on `C`. Proved here: points of `C` with the same image in `X` and in
  every `X_K` lie over one point `g x̃` of the universal cover with `g ∈ ⋂ K = H`, so they agree;
  the closed sets of pairs of `C × C` identified in `X_K`, off a neighbourhood of the diagonal on
  which `X_H → X` is injective, decrease with `K` and have empty intersection, so one of them is
  empty by compactness.

*Needs:* Mathlib `IsFreeGroup`, `IsCompact`, `T2Space`, `IsLocalHomeomorph`.

**Checks.**

- In the free group on `{a, b}`, `⟨a²⟩` lies in the index-`2` subgroups of the words of even
  exponent sum in `a` and in `b`; the first excludes `a` and the second `b`, as separability asks of
  every element outside `⟨a²⟩`.
- In `BS(1, 2) = ⟨a, t | t a t⁻¹ = a²⟩` the subgroup `⟨a⟩` is not separable: `x = t⁻¹ a t` lies
  outside it, and in a finite quotient the image of `a` has odd order `n`, being conjugate to that
  of `a²`, while `x` is conjugate to `a` with `x² = a`, so its image is `a^{(n+1)/2}`; hence `x`
  lies in every subgroup of finite index containing `⟨a⟩`.

### 0.14 Boundary patterns and the enclosing theorem

These statements belong in CharacteristicSubmanifoldsOfThreeManifolds Layers 1 and 6. Let `M` be a
compact irreducible 3-manifold. A *boundary pattern* of `M` is a finite set of compact connected
surfaces in `∂M` meeting pairwise in common boundary arcs and circles, three at a time in finitely
many points and four at a time not at all; it is *useful* if every properly embedded disc whose
boundary meets the pattern curves transversely in at most three points cuts off a disc of `∂M`
meeting them in the cone on those points (Johannson, *Homotopy equivalences of 3-manifolds with
boundaries*, Chapter I). Prove:

- for `M ≠ B³` the pattern of the components of `∂M` is useful exactly when `∂M` is incompressible
  (Johannson, Chapter I); more generally, when `∂M` is incompressible, a pattern without triple
  points whose curves are essential in `∂M` is useful: for a disc `D` as above, `∂D` bounds a disc
  of `∂M`, which contains no whole pattern curve and so meets the curves in arcs joining the at most
  three crossing points, that is in at most one arc;
- *the enclosing theorem* (Johannson, *Homotopy equivalences of 3-manifolds with boundaries*,
  Corollaries 10.9 and 10.10 and Theorem 12.5, which Canary–McCullough combine in §2.9 as Theorem
  2.9.1 with the enclosing property (3); Jaco–Shalen, *Seifert fibered spaces in 3-manifolds*, the
  Characteristic Pair Theorem, p. 138): for a useful boundary pattern, every essential
  admissible singular annulus or torus in `M` is homotopic, through admissible maps, into the
  characteristic submanifold of `M`, a union of Seifert fibred and `I`-bundle pieces meeting `∂M` in
  faces of the pattern; inside a piece it is homotopic to a vertical annulus or torus.

*Needs:* GeometricTopology §§8.1, 8.3, 8.3.1.

**Checks.**

- On `F × [0, 1]`, for a compact surface `F` with boundary other than a disc, the pattern
  `{F × 0, F × 1}` together with the components of `∂F × [0, 1]` is useful: a disc whose boundary
  crosses the pattern curves at most three times crosses them zero or two times and cuts off a disc
  meeting them in the cone on the crossing points.
- On the solid torus the pattern `{∂(S¹ × D²)}` is not useful: a meridian disc meets no pattern
  curve and its boundary bounds no disc in the boundary torus.

### Dependencies

Layer 0 uses KleinianGroups §§0.1, 0.2, 0.4, 1.1 and 1.3, CoarseGeometryOfGroupsDictionary §§1.2,
1.3, 1.4, 3.1, 3.2, 3.3, 4.2, 5.1, 5.2 and 5.4, GeometricTopology §§5.2, 7.1, 7.3, 7.3.1, 8.1, 8.3
and 8.3.1, CATZeroSpaces §§1.1 and 3.3, RealSemisimpleLieGroups §5.4, FuchsianOrbifoldsPartII §0.3,
TeichmullerGeometry §§5.2 and 7.4, and Mathlib's matrix groups, quotient integration, free groups
and compactness.

## Layer 1: complex distance, skew pants and the perfect models

### 1.1 Complex distance and unit normal bundles

Define the complex distance `d_η(α, β)` of the Conventions and prove: it is well defined in
`ℂ/2πiℤ`; reversing both `α` and `β` leaves it unchanged, reversing one adds `iπ`; it is invariant
under `PSL(2, ℂ)`; and for geodesics `α, β, γ` perpendicular to one geodesic `η`,
`d_η(α, γ) = d_η(α, β) + d_η(β, γ)`. For a closed geodesic `γ` of a hyperbolic 3-manifold with
complex length `λ(γ)`, define its unit normal bundle `N¹(γ)` (Kahn–Wright §2.1) and prove that it is
a torsor for `ℂ/(2πiℤ + λ(γ)ℤ)`, the action of `x + iy` moving a normal vector a distance `x` along
`γ` by parallel transport and rotating it by `y`. For a half-length `hl(γ)` with `2 hl(γ) = λ(γ)`
define `N¹(√γ) = N¹(γ)/(n ∼ n + hl(γ))`, a torsor for `ℂ/(2πiℤ + hl(γ)ℤ)` (Kahn–Markovic §2.1;
Kahn–Wright §3.3), with the flat metric of `ℂ` and area `2π · Re hl(γ)`. For an oriented closed
geodesic `γ`, `N¹(√γ)` and `N¹(√γ⁻¹)` are the same set with opposite torsor structures (Kahn–Wright
§5.1). Proved here.

*Needs:* §0.1.

**Checks.**

- With `η` the vertical axis over `0`, `α` the geodesic from `−1` to `1` and `β` its image under
  `z ↦ e^w z`, the geodesic from `−e^w` to `e^w`, `d_η(α, β) = w`; at `w = iπ`, `β` is `α` reversed,
  as the orientation rule requires.
- For `γ` the axis of `z ↦ 4z`, `N¹(γ)` is a torus `ℂ/(2πiℤ + (log 4)ℤ)` of area `2π log 4`.

### 1.2 Skew right-angled hexagons and skew pants

A *skew right-angled hexagon* is a cyclic sequence of six oriented geodesics of `ℍ³`, each
perpendicular to its neighbours; its complex side lengths are the complex distances between
alternate geodesics along the ones between, the two geodesics adjacent to a side being oriented to
point towards it when that side's complex length is computed (Kahn–Wright's convention, before their
Lemma A.27). Prove, with this convention, the complex cosine and sine laws for right-angled
hexagons, `cosh A = (cosh b cosh c + cosh a)/(sinh b sinh c)` and
`sinh A/sinh a = sinh B/sinh b = sinh C/sinh c` for the complex side lengths `a, C, b, A, c, B` in
cyclic order, and the cosine laws for right-angled pentagons,
`cosh e = sinh b sinh c = coth a coth d` for side lengths `a, b, c, d, e` in cyclic order
(Kahn–Wright, Lemmas A.27 and A.28; Fenchel, *Elementary Geometry in Hyperbolic Space*, §VI.2).
Kahn–Markovic §2 orient the six geodesics consistently around the hexagon and write the law as
`cosh A = (cosh a − cosh b cosh c)/(sinh b sinh c)`; the two formulas correspond under adding `iπ`
to `a` and to `A`, and only Kahn–Wright's convention is used below. A *skew pair of pants* is a
homomorphism `ρ : π₁(P) → PSL(2, ℂ)`, with `π₁(P) = ⟨c₀, c₁, c₂ | c₀c₁c₂ = 1⟩`, sending each `c_i`
to a loxodromic with axis `γ_i`; its short orthogeodesics `η_i` join `γ_{i−1}` and `γ_{i+1}`, its
*half-lengths* are `hl(γ_i) = d_{γ_i}(η_{i−1}, η_{i+1})`, and its *feet* at `γ_i` are the two unit
normals to `γ_i` along `η_{i±1}`, which differ by `hl(γ_i)` and so define one point
`foot_{γ_i}(ρ) ∈ N¹(√γ_i)` (Kahn–Markovic §2.1). Prove (Kahn–Markovic §2.1, citing Kourouniotis and
Tan):

- the two skew hexagons cut out by the `γ_i` and `η_i` have equal complex side lengths, so
  `2 hl(γ_i) = λ(ρ(c_i))` in `ℂ/2πiℤ`;
- for a real `r > 1` and every `(h₀, h₁, h₂) ∈ ℂ³` with `|h_i − r| < 1` there is a skew pair of
  pants with `hl(γ_i) = h_i`, unique up to conjugacy, built by doubling the skew hexagon with
  alternate sides `h_i`, and the matrices can be chosen holomorphic in `(h₀, h₁, h₂)` (the domain of
  Kahn–Markovic §2.2, whose `R/2` is our `r`). The hexagon degenerates where
  `cosh² h₀ + cosh² h₁ + cosh² h₂ + 2 cosh h₀ cosh h₁ cosh h₂ − 1`, which equals
  `(cosh h₀ + cosh(h₁ − h₂))(cosh h₀ + cosh(h₁ + h₂))`, vanishes, that is where
  `h₀ ≡ ±(h₁ ± h₂) + iπ` modulo `2πi`; on the polydisc every `h₀ ∓ (h₁ ± h₂)` has imaginary part of
  modulus less than `3 < π`, so this does not happen;
- `ρ` is conjugate into `PSL(2, ℝ)` with image uniformizing a pair of pants exactly when the
  `hl(γ_i)` are real and positive.

*Needs:* §1.1.

**Checks.**

- For the perfect pants (`h_i = R`) the law in Kahn–Wright's convention gives
  `cosh a = cosh R (1 + cosh R)/sinh² R` for the short orthogeodesics, so
  `sinh(a/2) = 1/(2 sinh(R/2))` and `a ~ 2e^{−R/2}`, the order of Kahn–Wright §2.9; a formula with
  `cos` in place of `cosh` gives no hexagon for large `R`.
- The domain cannot be all `h` with `Re h_i > 0`: at `h = (1 + iπ, 2, 1)`, where
  `h₀ = (h₁ − h₂) + iπ`, the law gives `cosh a₀ = 1`, `cosh a₁ = −1`, `cosh a₂ = 1` for the other
  three sides, so the three axes coincide and no skew pants has these half-lengths.
- Half-lengths are finer than squared traces: for `h = (1.2 + 0.3i, 2.1 − 0.4i, 1.7 + 0.2i)` the
  representations with `tr² ρ(c_i) = 4 cosh² h_i` form two conjugacy classes, with half-lengths `h`
  and `(h₀, h₁ + iπ, h₂)`, and the second triple lies in no polydisc `|h_i − r| < 1`. Kahn–Wright
  §3.3 meet such pants, with one half-length `iπ` off, as the second component of their parameter
  set of near-perfect pants.

### 1.3 Complex Fenchel–Nielsen coordinates and holomorphic families

Let `S` be a closed oriented surface of genus at least `2` with a pants decomposition `𝒞`. A
homomorphism `ρ : π₁S → PSL(2, ℂ)` is *viable* (Kahn–Markovic, Definition 2.1) if each pair of pants
of the decomposition gives a skew pair of pants and the two pants at each `C ∈ 𝒞` give it the same
half-length `hl(C)`. Its *reduced twist-bend* at `C` is
`s(C) = foot_γ(Π) − foot_γ(Π′) − iπ ∈ ℂ/(2πiℤ + hl(C)ℤ)` (Kahn–Markovic §2.1), and
`(hl(C), s(C))_{C ∈ 𝒞}` are the *reduced complex Fenchel–Nielsen coordinates*. Prove:

- `s(C)` does not depend on which side is called `Π`;
- *holomorphic families* (Kahn–Markovic §2.2, from Kourouniotis and Tan; *Counting essential
  surfaces*, Proposition 3.1): given a real `r > 1`, a viable `ρ₀`, lifts `z₀` of its half-lengths
  with `|(z₀)_C − r| < 1` for every `C` and lifts `w₀` of its reduced twist-bends, there is a unique
  family `ρ_{z,w}`, holomorphic in `(z, w) ∈ D_r^𝒞 × ℂ^𝒞` with `D_r = {z ∈ ℂ : |z − r| < 1}`, of
  viable representations, normalized at one pants, with `hl(C) = z_C` and `s(C) = w_C`, and
  `ρ_{z₀,w₀} = ρ₀`. The domain is that of §1.2; the counting paper states its Proposition 3.1 on
  all of `(ℂ_{Re > 0})^𝒞 × ℂ^𝒞`, which contains degenerate pants (§1.2, Checks);
- `ρ_{z,w}` is conjugate into `PSL(2, ℝ)` when `z, w` are real, and is then the holonomy of the
  hyperbolic surface with Fenchel–Nielsen coordinates `(2z_C, w_C)` up to the marking of the cuffs
  (TeichmullerGeometry §7.3; the reduced twist is the arclength twist modulo `hl(C)`).

*Needs:* §1.2; TeichmullerGeometry §§7.2, 7.3.

**Checks.**

- At `z_C = R`, `w_C = 1` for all `C` the representation is Fuchsian: it is the holonomy of the
  surface glued from pants with cuffs of length `2R` with twist `1`.
- Shifting `w_C` by `hl(C)` returns the same reduced coordinates but a different representation (a
  half Dehn twist), so the family needs the lifts, as Kahn–Markovic remark after Definition 2.2.

### 1.4 Frames, relative position and distortion

With the frames of the Conventions, prove Kahn–Wright, Lemmas A.8 and A.9 (operator norm and the
metric `d` on `SL(2, ℂ)` bound each other on bounded sets, and are uniformly comparable for
differences), and Lemma A.10: for all `ε, D, k` there is `δ` such that frames `u_0, …, u_k`,
`v_0, …, v_k` with `d(u_i → u_{i+1}, v_i → v_{i+1}) < δ` and `d(u_i → u_{i+1}) < D` satisfy
`d(u_0 → u_k, v_0 → v_k) < ε`. Define, for a set `X` of frames and `ẽ : X → F(ℍ³)`, *`ε`-bounded
distortion to distance `D`*: `d(u → v, ẽ(u) → ẽ(v)) < ε` whenever `u, v ∈ X` and `d(u, v) < D`
(Kahn–Wright, (A.3.1)). For an oriented geodesic `γ` and `v ∈ N¹(γ)`, the *associated frame* is
`(q, γ′, v)` completed positively, and `F(γ)` is the set of these (Kahn–Wright §A.3). Proved here.

*Needs:* §§0.1, 1.1; Mathlib `Matrix.SpecialLinearGroup`.

**Checks.**

- `(g u) → (g v) = u → v` for every `g ∈ PSL(2, ℂ)`, so distortion is invariant under isometries of
  `ℍ³` acting on the source or on the target frames.
- Right multiplication is not an isometry of a left-invariant metric on `PSL(2, ℂ)`, which has no
  bi-invariant Riemannian metric: `d(u a, v a) ≠ d(u, v)` in general, which is why distortion is
  measured through `u → v`.

### 1.5 Perfect pants, perfect hamster wheels and the model orbifold

Define the perfect pants `P_R` (three geodesic cuffs of length `2R`) with its order-three rotation,
its seams and its feet, and the perfect hamster wheel `H_R` for an integer `R`: the regular cyclic
cover of degree `R` of the pants `Q_R` with cuff lengths `2, 2, 2R`, associated with the kernel of
`π₁(Q_R) → ℤ → ℤ/R`, where `π₁(Q_R) → ℤ` collapses the cuff of length `2R`. Prove that `H_R` is
planar with `R + 2` geodesic boundary curves of length `2R` (two *outer cuffs* covering the cuffs of
length `2` with degree `R`, and `R` *inner cuffs* each covering the cuff of length `2R` once), that
`ℤ/R` acts on it fixing each outer cuff and permuting the inner ones cyclically, and that it is the
unique such surface (Kahn–Wright §2.6); define its *rims*, *rungs* (minimal orthogeodesics between
the rims, `R` of them), *short* and *medium* orthogeodesics and *formal feet* (Kahn–Wright §2.9).

A *perfect surface* is a closed hyperbolic surface with a pants decomposition all of whose reduced
Fenchel–Nielsen coordinates are `hl = R`, `s = 1`. Its universal cover carries the lifted pants
tiling decorated with the lifted feet. Let `Γ_R ≤ PSL(2, ℝ)` be the group of orientation-preserving
isometries of `ℍ²` preserving this decorated tiling, and `Orb(R) = ℍ²/Γ_R`. Prove:

- the decorated tiling does not depend on the perfect surface: it is determined, up to isometry, by
  `R` and the local rule (each tile `P_R`, neighbours glued with shift `1`);
- `Γ_R` is a cocompact Fuchsian group acting transitively on the tiles, with finite tile stabilizer
  (the orientation-preserving symmetries of `P_R` that extend to the tiling, which include the
  order-three rotation); `Orb(R)` is its coarse quotient, a compact Riemann surface with the
  orbifold points of FuchsianOrbifolds §1.3;
- the fundamental group of every perfect surface is a subgroup of `Γ_R` of finite index, so every
  perfect surface is a finite cover of `Orb(R)`.

Proved here. Kahn–Markovic's Ehrenpreis paper defines `Orb(R)` as the quotient of one perfect
genus-two surface by its automorphism group and asserts that every perfect surface covers it
(their §2.2, after Theorem 2.1); the definition through `Γ_R` makes the covering statement a
theorem.

*Needs:* §1.3; TeichmullerGeometry §7.3; FuchsianOrbifolds §1.3.

**Checks.**

- Euler characteristic of `H_R`: a degree-`R` cover of `Q_R` has `χ = −R`, and a planar surface with
  `R + 2` boundary curves has `χ = 2 − (R + 2) = −R`. Kahn–Wright §2.6 calls the cover of degree
  `2R`; with degree `2R` the cuff of length `2R` would have `2R` lifts, not the `R` inner cuffs of
  the construction, so the degree is `R`.
- Index: the fundamental group of a perfect surface of genus `g` acts freely on the tiles with
  `2g − 2` orbits, so its index in `Γ_R` is `(2g − 2)` times the order of the tile stabilizer.

### Dependencies

Layer 1 uses §0.1, TeichmullerGeometry §§7.2 and 7.3, FuchsianOrbifolds §1.3 and Mathlib's
`Matrix.SpecialLinearGroup`.

## Layer 2: components and assemblies

### 2.1 Components, good curves and good pants

Let `M = ℍ³/Γ` with `Γ` a torsion-free lattice. For a compact hyperbolic surface `Q₀` with geodesic
boundary, a *component of type `Q₀`* in `M` is the `Γ`-conjugacy class of an injective homomorphism
`ρ : π₁(Q₀) → Γ` all of whose nontrivial images are loxodromic, equivalently a free homotopy class
of maps `Q₀ → M` (Kahn–Wright §2.2). Prove Kahn–Wright, Lemma 2.1: the representatives mapping each
boundary curve onto a closed geodesic (*nice representatives*) exist and any two are homotopic
through nice ones, by the geodesic homotopy. Define cuffs, the selected parametrization of each
closed geodesic including subprime ones (Kahn–Wright §§2.1–2.2), the feet of orthogeodesics between
cuffs (Kahn–Wright §2.7), and *`(R, ε)`-good pants*: pants components with `|hl(γ_i) − R| < ε` for
the half-lengths of §1.2 (Kahn–Wright §2.8). Let `Γ_{ε,R}` be the set of unoriented `(R, ε)`-good
closed geodesics, `Γ*_{ε,R}` the oriented ones, `Π_{ε,R}` and `Π*_{ε,R}` the unoriented and oriented
good pants, and `Π_{ε,R}(γ)` those with cuff `γ`, counted with multiplicity when two cuffs of a
pants are `γ` (Kahn–Wright §5.1). For a pants `π` with oriented cuff `γ`, `foot_γ(π) ∈ N¹(√γ)` is
its foot (§1.2), and `foot_{γ⁻¹}(π⁻¹) = foot_γ(π)` under the identification of §1.1. Proved here.

*Needs:* §§0.1, 1.1, 1.2.

**Checks.**

- The lift of `hl` to `ℂ` with `|hl − R| < ε` is unique when `ε < π`, so good pants have complex
  half-lengths (Kahn–Wright §2.8).
- A good pants has good cuffs: `|λ(γ) − 2R| = 2|hl − R| < 2ε`.

### 2.2 Good hamster wheels

For a closed geodesic `γ` with `λ(γ) = b + iθ`, a *slow and constant turning normal field* is a
section of `N¹(γ)` of constant slope `(θ + 2πk)/b` with `|θ + 2πk| < π` (Kahn–Wright §2.9). A
hamster wheel component `f : H_R → M` with rims `γ_l, γ_r` and rungs `λ_i` is *`(R, ε)`-good* if
there are slow and constant turning fields `v_l, v_r` with, for every `i`,
`|d_{λ_i}(γ_l, γ_r) − (R − 2 log sinh 1)| < ε/R`, `|η_{il} − v_l| < ε/R` and
`|d_{γ_l}(η_{il}, η_{(i+1)l}) − 2| < ε/R`, and likewise on the right (Kahn–Wright, (2.9.1)–(2.9.3)).
Define the formal feet of each inner cuff `γ` (Kahn–Wright §2.9) whenever `R ≥ 3`, the feet `α_±`
on `γ` of the short orthogeodesics to the adjacent inner cuffs satisfy `|α_+ − α_− − R| < 1`, and
`γ` has a half-length `hl(γ)` (`2 hl(γ) = λ(γ)`, §1.1) with `|hl(γ) − R| < 1`: they are the unique
`α′_±` with `α′_+ − α_+ = α_− − α′_−` of modulus less than `1` and `α′_+ − α′_− = hl(γ)`. For
a good pants the formal feet are the feet, and its slow and constant turning field is the one
through them (Kahn–Wright §2.10). Proved here.

*Needs:* §§1.5, 2.1.

**Checks.**

- The space of slow and constant turning fields on an `(R, ε)`-good curve is a circle: each is
  determined by its value at one point.
- The formal feet move the two feet in opposite directions: for `α_+ = 0`, `α_− = −R − 0.1` and
  `hl(γ) = R` they are `α′_+ = −0.05` and `α′_− = −R − 0.05`. Moving both feet the same way keeps
  `α′_+ − α′_− = R + 0.1` and gives no formal feet.
- In the perfect hamster wheel consecutive feet on a rim are exactly `2` apart and lie on the slow
  and constant turning field tangent to the wheel, so (2.9.2) and (2.9.3) hold with no error. The
  rungs lift the seam of `Q_R` joining its two cuffs of length `2`, so by the hexagon law of §1.2
  with alternate sides `1, 1, R` their length `ℓ` satisfies
  `cosh ℓ = (cosh R + cosh² 1)/sinh² 1`, and
  `ℓ = R − 2 log sinh 1 + 2 cosh²(1) e^{−R} + O(e^{−2R})` (at `R = 10`, `ℓ ≈ 9.677337` against
  `R − 2 log sinh 1 ≈ 9.677121`). So (2.9.1) holds with an error of about `4.76 e^{−R}`, less than
  `ε/R` for every `ε > 0` once `R` is large, but not with no error: the perfect wheel is
  `(R, ε)`-good for every `ε > 0` and `R ≥ R₀(ε)`.

### 2.3 Assemblies, orientations and the doubling trick

Define, for a multiset `F = {f_i : Q_i → M}` of components and a fixed-point-free involution `τ` of
the multiset of their boundary curves pairing curves with the same image geodesic, the *assembly*
`F/τ`, its surface `S_A`, its map `f_A : S_A → M` and, for `S_A` connected, its representation
`ρ_A : π₁(S_A) → Γ`; *incomplete* assemblies; *oriented* components and assemblies, with `τ`
reversing orientation (Kahn–Wright §§2.3–2.4). Prove:

- an orientation-reversing `τ` exists iff `∂F = 0`, where `∂F` counts, for each oriented geodesic
  `γ`, boundary curves mapping to `γ` minus those mapping to `γ⁻¹` (Kahn–Wright §2.4);
- *the doubling trick* (Kahn–Wright §2.5): for orientable components with bijections
  `σ_γ : F(γ) → F(γ)` of the boundary curves at each `γ`, the involution `τ(α₊) = σ(α)₋`,
  `τ(α₋) = σ⁻¹(α)₊` on two oppositely oriented copies gives a closed oriented assembly containing
  each component in both orientations; the same for a family of oriented partial assemblies and
  their reverses;
- an assembly of `2g − 2` pants and no hamster wheels has `S_A` of genus `g` when connected; in
  general `χ(S_A) = Σ χ(Q_i)`.

Kahn–Markovic's labels, legal labelings and admissible involutions (their Definitions 3.3 and 3.4)
are the special case of assemblies of pants; their Definitions 3.1 and 3.2 (admissible
representations and their feet) are §§1.2 and 2.1. Proved here.

*Needs:* §§2.1, 2.2.

**Checks.**

- A single pants has three cuffs, which no fixed-point-free involution pairs; doubling it gives two
  oppositely oriented copies with six cuffs, paired by the doubling involution into a closed
  genus-two surface.
- Two copies of one oriented pants with the same orientation have `∂F ≠ 0` and admit no oriented
  closing.

### 2.4 Good assemblies and good representations

Two good components sharing a curve `γ` are *`ε`-well-matched* at `γ` if both have formal feet there
and `|α₀ − α₁ − (1 + iπ)| < ε/R`, with opposite induced orientations on `γ`, or otherwise their slow
and constant turning fields form a bend of at most `100ε` (Kahn–Wright §2.10). An *`(R, ε)`-good
assembly* is an assembly of `(R, ε)`-good components that is `ε`-well-matched at every gluing.
Define the same notions for representations without a target lattice: an *`(R, ε)`-good
representation* is a homomorphism `ρ : π₁S → PSL(2, ℂ)` of a closed surface with a decomposition
into copies of `P_R` and `H_R`, whose restrictions are good pants and good hamster wheels (as
in §§2.1–2.2, with `PSL(2, ℂ)` in place of `Γ` and no injectivity assumed) and which is well-matched
at every curve. An assembly in `M` gives a good representation; a viable representation of a surface
decomposed into pants with `|hl(C) − R| < ε` and `|s(C) − 1| < ε/R` is a good representation (§1.3).
Proved here.

*Needs:* §§1.3, 2.3.

**Checks.**

- The perfect surface of §1.5 is an `(R, ε)`-good representation into `PSL(2, ℝ)` for every
  `ε > 0`: its half-lengths are `R` and its feet differ by exactly `1 + iπ` at every gluing. No
  representation is `(R, 0)`-good, the inequalities being strict.
- With shift `−1` in place of `1` the glued surface is the mirror image of a perfect one, not a good
  representation in this convention; the sign is fixed by Kahn–Wright's `τ(v) = v + 1 + iπ` and
  agrees with `s(C) = 1` of §1.3.

### Dependencies

Layer 2 uses Layer 1 and §0.1.

## Layer 3: good assemblies are nearly Fuchsian

The route is that of Kahn–Wright, Appendix A, which proves their Theorem 2.2 without Kahn–Markovic
§2; it applies to the good representations of §2.4, since its arguments use only the geometry of
the lifted cuffs and orthogeodesics in `ℍ³`.

### 3.1 An estimate for products of matrices

Let `X = (0 1; 1 0)/2`, `X(t) = exp(tX)` (translation by `t` along the geodesic from `−1` to `1`),
`θ(s) = exp(s (0 −1; 1 0)/2)` and `Y(t) = θ(π/2) X(t) θ(−π/2)`, one-parameter subgroups of
`SL(2, ℂ)` for complex `t`, with the operator norm on `2 × 2` matrices. Prove Kahn–Wright, Theorem
A.1, with Lemmas A.2–A.7 (their §A.2): let `(a_i), (b_i), (a′_i), (b′_i)`, `1 ≤ i ≤ n`, be complex
numbers and `A, B, ε > 0` with `ε < min(1/A, 1/e)`, `Σ_i |a_i| e^{|b_i|} ≤ B`, and for every `i`:
`2|a_i| e^{|b_i| + 1} ≤ A`, `|b_i − b′_i| < ε` and `|a_i − a′_i| < ε|a_i|`. Then
`‖Π_i Y(b_i) X(a_i) Y(−b_i) − Π_i Y(b′_i) X(a′_i) Y(−b′_i)‖ ≤ 12 e^{A + 2B} B ε`.

*Needs:* §1.4; Mathlib `Matrix.exp`.

**Checks.**

- For `n = 1`, `b₁ = b′₁ = 0` and `a′₁ = (1 + ε/2)a₁`, the difference is `X(a₁)(1 − X(εa₁/2))`, of
  norm of order `ε|a₁|`, consistent with the bound since `|a₁| ≤ B`.

### 3.2 Linear sequences of geodesics

Define *linear sequences* of geodesics in `ℍ²`, *semi-linear* sequences in `ℍ³` (consecutive
geodesics disjoint with a common perpendicular), their invariants `(u_i), (v_i)`, and `(R, B, ε)`
*well-matched* pairs of sequences (Kahn–Wright §A.4). Prove Lemmas A.11–A.13 and Theorem A.14: for
all `B, D` there are `K, ε₀, R₀` such that for `R > R₀`, `ε < ε₀` and an `(R, B, ε)`-well-matched
pair of a linear sequence `(γ_i)` in `ℍ²` and a semi-linear sequence `(γ′_i)` in `ℍ³`, the map
sending the frames of the first and last `γ_i` to those of the `γ′_i` by the matching of feet has
`Kε`-bounded distortion to distance `D` (Kahn–Wright §A.4). Route: write the relative position of
consecutive geodesics as `X(u_i)Y(v_i)` and apply §3.1.

*Needs:* §§1.4, 3.1.

### 3.3 Hamster wheel geometry and compliance

Prove Kahn–Wright, Theorem A.25 (§A.9): there are universal `C, R₀, ε₀` such that every
`(R, ε)`-good hamster wheel with `R > R₀`, `ε < ε₀` has short orthogeodesics within relative error
`Cε` of the perfect ones, medium orthogeodesics within `Cε`, feet of short orthogeodesics within
`Cε/R` of formal feet, feet of medium orthogeodesics on the outer cuffs within `Cε` of the slow and
constant turning fields, and complex distances between short or medium orthogeodesics along a cuff
within `Cε` of the perfect ones; route through the hexagon and pentagon laws of §1.2. In particular
the formal feet of every good hamster wheel are defined (§2.2). Then define `ε`-compliant components
and `M, ε`-compliant maps `e : ∂_F Q̂ → ∂_F Q` from the boundary frames of the perfect model
(Kahn–Wright §A.5) and prove Lemma A.15 (every `ε`-good component is `Cε`-compliant; for pants this
is Kahn–Markovic, equation (8)), Theorem A.16 (for all `M` there are `K, R₀` such that every
`(R, ε)`-good component has an `M, Kε`-compliant map from its perfect model) and Theorem A.17 (the
same for assemblies, gluing the perfect models with shift `1` at formal feet).

*Needs:* §§1.2, 1.5, 2.4, 3.2.

**Checks.**

- For the perfect hamster wheel the five comparisons of Theorem A.25 are exact: the feet of the
  short orthogeodesics on an inner cuff are `R` apart, so they are its formal feet (§2.2), and the
  feet of the medium orthogeodesics on the outer cuffs lie on the slow and constant turning fields
  tangent to the wheel.

### 3.4 Bounded distortion

Prove Kahn–Wright, Theorem A.18: for all `D` there are `C, R₀` such that for all `ε` and `R > R₀`,
every `(R, ε)`-good representation has a perfect model `Â` and a map `e : ∂_F Â → ∂_F A`,
equivariant for the deck groups and `ρ`, with `Cε`-bounded distortion to distance `D`. Route:
Kahn–Wright §A.6, decomposing a segment of length at most `D` in the universal cover of `Â` into
boundedly many *runs* of short orthogeodesics, applying §3.2 on runs, compliance (§3.3) between
runs, and Lemma A.10 to concatenate.

*Needs:* §3.3.

### 3.5 Near isometries and their boundary values

Prove Kahn–Wright, Theorems A.19–A.22 (their §§A.7–A.8), in the following form.

- *Theorem A.20*: for all `K, δ` there are `K′, D` such that a map `f : X → Y` from a path metric
  space to a `δ`-hyperbolic geodesic space with `K⁻¹ d(x, x′) − K < d(f x, f x′) < K d(x, x′) + K`
  whenever `d(x, x′) < D` is a `K′`-quasi-isometric embedding. Route: along a path, `f` is a
  `D`-local quasi-geodesic, and the local-to-global item of §0.5 applies.
- *Theorem A.21*: a quasi-isometric embedding `f : X → Y` of proper geodesic hyperbolic spaces
  extends to a topological embedding `f̂ : ∂X → ∂Y` (§0.5), and `f̂` depends
  continuously on `f`: if `f_n` are `K`-quasi-isometric embeddings converging to `f` uniformly on
  compact sets, then `f̂_n → f̂` uniformly. Proved here, from Kahn–Wright's proof: for a geodesic
  ray `c` from a base point, the images `f_n ∘ c` are uniform quasi-geodesics, so by the Morse lemma
  (§0.5) they lie within a uniform distance of geodesic rays `c_n`, and `c_n`
  and the ray for `f ∘ c` fellow-travel for a time tending to infinity, uniformly in `c`, which is
  uniform convergence for the visual topology.
- *Theorem A.19*: for every `A` there are `B, K` such that for every `δ > 0` there is `ε > 0` with
  the following property. If `U ⊆ F(ℍ²)` is `A`-dense and `e : U → F(ℍ³)` has `ε`-bounded distortion
  to distance `B`, then `e` (through base points) is a `K`-quasi-isometric embedding `ℍ² ⊇ U → ℍ³`
  and extends to a `δ`-quasi-Möbius embedding `ê : ℝ̂ → Ĉ`. Route: Kahn–Wright's, with `B = 2A + 1`
  and Lemma A.10 (§1.4) for chains of frames, Theorem A.20 for the quasi-isometric embedding,
  Theorem A.21 for `ê`, and compactness for `ê`: normalize by `PSL(2, ℝ)` on the source and
  `PSL(2, ℂ)` on the target so that the quadruple is `(−1, 1, 0, ∞)` and `ê` fixes `−1, 1, ∞`; a
  sequence of maps with `1/n`-bounded distortion, so normalized, converges on compact sets to the
  restriction of an isometry `ℍ² → ℍ³`, whose boundary map is Möbius and fixes `−1, 1, ∞`, hence
  `0`, and Theorem A.21 passes this to the boundary maps.
- *Quasisymmetry*: there are a homeomorphism `η₀` and, for every `δ > 0`, a homeomorphism `η_δ` with
  `η_δ` tending to the identity (Conventions), such that the `ê` of Theorem A.19 is
  `η_δ`-quasisymmetric. Proved here. Route: apply the compactness argument of Theorem A.19 to a
  compact set `𝒦` of quadruples of distinct points of `ℝ̂` in place of the single quadruple
  `(−1, 1, 0, ∞)`: for every compact `𝒦` and `τ > 0` there is `ε` such that `|[ê q] − [q]| < τ` for
  every `q ∈ A𝒦`, `A ∈ PSL(2, ℝ)`. With `ê(∞) = ∞` the ratio `|ê x − ê a|/|ê x − ê b|` is
  `|[ê x, ∞, ê a, ê b]|`, the cross ratio of the image of the quadruple `(x, ∞, a, b)`. When `a` and
  `b` lie on opposite sides of `x` and `|x − a|/|x − b| ∈ [1/T, T]`, these quadruples lie in
  `PSL(2, ℝ)·𝒦_T` for a compact `𝒦_T` (normalize `x = 0`, `b = 1`; then `a ∈ [−T, −1/T]`). When they
  lie on the same side, which includes the degenerate configurations with `a` close to `b`, insert
  the point `c = 2x − b` on the other side, with `|x − c| = |x − b|`, and write the ratio as the
  quotient of the ratios for `(x, a, c)` and `(x, b, c)`, two opposite-side configurations with
  ratios in `[1/T, T]` and equal to `1`. This gives `η_δ → id` uniformly on compact sets. For the
  power bound, take `T = 2`: if `|x − a| = t|x − b|` with `t ≥ 2`, the points
  `x_k = x + 2^k (b − x)`, `0 ≤ k ≤ ⌊log₂ t⌋`, followed by `a`, have consecutive ratios in
  `[1/2, 2]` (with the auxiliary point when `a` lies on the other side of `x`), each distorted by a
  factor at most `1 + τ`, so `|ê x − ê a|/|ê x − ê b| ≤ (1 + τ)^{log₂ t + 1} 2t ≤ C t^{1 + τ′}`;
  symmetrically for `t ≤ 1/2`.
- *Theorem A.22*: there is `R₀` such that for every `δ > 0` there is `ε > 0` such that for `R > R₀`
  every `(R, ε)`-good representation has a perfect model `Â` and a comparison `e : ∂_F Â → ∂_F A`,
  equivariant for the deck groups and `ρ`, whose boundary map `ê` is `δ`-quasi-Möbius and
  `η_δ`-quasisymmetric. Route: §3.4 with `D` the `B` of Theorem A.19 for `A = a`, a universal
  constant such that every perfect assembly is `a`-dense.

*Needs:* §§0.1, 0.5, 3.4.

**Checks.**

- The identity of `F(ℍ²)` has `0`-bounded distortion and extends to the identity of `ℝ̂`,
  `0`-quasi-Möbius and `id`-quasisymmetric.
- Without density the conclusion fails: a map defined on the frames of one geodesic carries no
  information about the rest of `ℝ̂`.
- The power bound cannot be replaced by `η_δ(t) ≤ (1 + τ)t` for all `t`: the boundary map of the
  `K`-quasiconformal stretch `z ↦ z|z|^{K − 1}` restricted to `ℝ` is `x ↦ x|x|^{K−1}`, which is
  `δ`-quasi-Möbius for `K` near `1` and has ratio `t^K` at `(0, t, −1)`.

### 3.6 Quasisymmetric boundary maps of surface groups

Let `G ≤ PSL(2, ℝ)` be a torsion-free cocompact Fuchsian group and `ρ : G → PSL(2, ℂ)` a
homomorphism with a `ρ`-equivariant embedding `f : ℝ̂ → Ĉ` that is the boundary map of a
`ρ`-equivariant quasi-isometric embedding `e : U → F(ℍ³)` of a `G`-invariant `A`-dense `U ⊆ F(ℍ²)`,
as in §3.5. Prove:

- `ρ` is faithful: if `ρ(g) = 1` then `f ∘ g = f`, so `g` fixes `ℝ̂` pointwise and `g = 1`;
- `ρ(G)` is discrete and convex cocompact with `Λ(ρG) = f(ℝ̂)`: the orbit map of `ρ(G)` is at
  bounded distance from `e` on an orbit of `G` in `U`, so it is a quasi-isometric embedding, and
  §0.6, (4) ⇒ (1), applies (discreteness: elements `ρ(g_n) → 1` with `g_n → ∞` would move a base
  point boundedly, contradicting the quasi-isometric embedding); the boundary extension of the orbit
  map is `f` (§0.6);
- `ρ(G)` is quasi-Fuchsian: it is finitely generated and `Λ(ρG) = f(ℝ̂)` is a Jordan curve; each
  `ρ(g)` acts on it as `f ∘ g ∘ f⁻¹`, and `g` preserves the orientation of `ℝ̂`, so the
  orientation-preserving homeomorphism `ρ(g)` of `Ĉ` preserves the orientation of the Jordan curve
  and hence each of its two complementary discs (§0.2). Proved here;
- for every `K > 1` there is `δ > 0` such that if `f` is `η`-quasisymmetric with `η` within `δ` of
  the identity in the sense of the Conventions, then `ρ(G)` is `K`-quasi-Fuchsian. Proved here, from
  three items of §0.8. By its Tukia–Väisälä item `f` extends to a `K₁`-quasiconformal homeomorphism
  `g` of `Ĉ` with `K₁ → 1`, sending the upper and lower half-planes `H_±` onto the components `Δ_±`
  of `Ω(ρG)`. For Riemann maps `φ_± : H_± → Δ_±`, which conjugate `ρ(G)` to Fuchsian groups `G_±`,
  the maps `φ_±⁻¹ ∘ g` are `K₁`-quasiconformal self-maps of `H_±`, so by its boundary-value item the
  welding `w = φ₋⁻¹ ∘ φ₊` on `ℝ̂` is `M`-quasisymmetric with `M → 1`, and `w` conjugates `G₊` to
  `G₋`. Let `E` be the Douady–Earle extension of `w` into `H₋`; it conjugates `G₊` to `G₋` by
  conformal naturality (TeichmullerGeometry §5.2) and is `K(M)`-quasiconformal by the Douady–Earle
  item. The map equal to `φ₊` on `H₊` and to `φ₋ ∘ E` on `H₋` is a homeomorphism of `Ĉ`,
  `K(M)`-quasiconformal off `ℝ̂` and hence on `Ĉ`, conjugating `G₊` to `ρ(G)`. The last step is the
  removability of the circle `ℝ̂` (§0.7).

*Needs:* §§0.2, 0.6, 0.7, 0.8, 3.5; TeichmullerGeometry §§5.2, 7.4.

**Checks.**

- For `ρ` the inclusion and `f` the identity, `η = id` and the group is `1`-quasi-Fuchsian.
- Equivariance is needed: a quasisymmetric embedding of `ℝ̂` not conjugating `G` into anything says
  nothing about a group.
- A fibre subgroup of a closed fibred hyperbolic 3-manifold is a faithful discrete image of a
  surface group with limit set `Ĉ`; no equivariant embedding of `ℝ̂` onto its limit set exists, so
  no such `f` does.

### 3.7 Good assemblies are nearly Fuchsian

Prove Kahn–Wright, Theorem 2.2, for good representations: there is `R₀` such that for every `K > 1`
there is `ε > 0` such that for `R > R₀` every `(R, ε)`-good representation `ρ` of a closed connected
surface is faithful with `K`-quasi-Fuchsian image. In particular, for a connected `(R, ε)`-good
assembly `A` in `M`, `ρ_A` is injective and `ρ_A(π₁S_A)` is a `K`-quasi-Fuchsian surface subgroup of
`Γ` of genus at least `2`. Route: §3.5's Theorem A.22 and §3.6 (Kahn–Wright use Ahlfors' equivariant
extension, their Theorem A.23, in place of §3.6's last item).

*Needs:* §§2.4, 3.5, 3.6.

**Checks.**

- The perfect surface is `1`-quasi-Fuchsian: its representation is Fuchsian.
- Genus at least `2`: `χ(S_A) = Σ χ(Q_i) < 0` since every component has negative Euler
  characteristic.

### 3.8 The linear estimate

Prove the form of Kahn–Markovic, Theorems 1.3 and 2.1, that Kahn–Wright, Remark 2.3, suggests: there
are universal `K₀, ε₀, R₀` such that for `ε < ε₀` and `R > R₀`, every viable `ρ : π₁S → PSL(2, ℂ)`
of a closed surface with a pants decomposition and `|hl(C) − R| < ε`, `|s(C) − 1| < ε/R` for all `C`
is faithful and conjugate to the perfect representation with the same pants decomposition by a
`(1 + K₀ε)`-quasiconformal map of `Ĉ`. Route: apply §3.7 with `K = 2` to obtain `ε₀ ≤ 1`; let
`ζ_C = (hl(C) − R)/ε`, `η_C = R(s(C) − 1)/ε`, of modulus less than `1`, and consider the holomorphic
family `ρ_t` of §1.3 with `hl(C)(t) = R + t ε₀ ζ_C`, `s(C)(t) = 1 + t ε₀ η_C / R`, `t ∈ 𝔻`, as at
the end of Kahn–Markovic §2 (their Definition 2.2). Every `ρ_t` is `(R, ε₀)`-good, so faithful with
discrete image by §3.7; `ρ_0` is perfect, hence Fuchsian; so the holomorphic families of §0.8 give
`K(ρ_t) ≤ (1 + |t|)/(1 − |t|)`, and `ρ = ρ_{ε/ε₀}`. For real data the conjugacy preserves `ℝ̂` and
the upper half-plane, and descends to a `(1 + K₀ε)`-quasiconformal map between the surfaces
(Kahn–Markovic's Ehrenpreis paper, Theorem 2.1, in the form `K = (b + ε)/(b − ε)`).

*Needs:* §§0.8, 1.3, 3.7.

**Checks.**

- Perfect data satisfy the hypotheses for every `ε ∈ (0, ε₀)`, so the bound gives `K = 1` for them.
- This roadmap proves the linear bound only for assemblies of pants, where the coordinates of §1.3
  give the holomorphic family; for assemblies with hamster wheels §3.7 gives `K → 1` without a rate
  (Kahn–Wright, Remark 2.3, expect `1 + Cε` there as well).

### 3.9 Localization of the limit set

Prove: for every `δ > 0` there are `ε, R₀` such that for `R > R₀`, every `(R, ε)`-good
representation `ρ` with perfect model `Â`, comparison `e` and boundary map `ê` of §3.5, and every
frame `u ∈ ∂_F Â` (a frame of `ℍ²`, an element of `PSL(2, ℝ)`), the map `e(u)⁻¹ ∘ ê ∘ u : ℝ̂ → Ĉ` is
within chordal distance `δ` of the inclusion `ℝ̂ ⊆ Ĉ`, uniformly. Consequently `Λ(ρ) = ê(ℝ̂)` lies
in the chordal `δ`-neighbourhood of the round circle `e(u) · ℝ̂` in the coordinates of `e(u)`, and
is homotopic to it within that neighbourhood. Route: the compactness argument of the proof of
Kahn–Wright, Theorem A.19, with the frame `u` fixed instead of three boundary points: a limit of
maps with `1/n`-bounded distortion fixing `u ↦ e(u) = 1` is the identity. Proved here; Kahn–Wright
state the consequence for ubiquity in one sentence at the end of their §5.4.

*Needs:* §3.5.

**Checks.**

- For a perfect `ρ` the map is exactly the inclusion.
- The statement is in the coordinates of the frame `e(u)`; in other coordinates the chordal error is
  multiplied by the Lipschitz constant of the Möbius map relating them, which is bounded when `e(u)`
  ranges over a compact set of frames.

### Dependencies

Layer 3 uses Layers 1 and 2, §§0.1, 0.2, 0.5, 0.6, 0.7 and 0.8, TeichmullerGeometry §§5.2 and 7.4,
and Mathlib's `Matrix.exp`.

## Layer 4: good curves and good pants in finite-volume 3-manifolds

Throughout, `M = ℍ³/Γ` with `Γ` a torsion-free lattice.

### 4.1 Heights and good curves

The counts of good curves are those of §0.10: the number of `(R, ε)`-good closed geodesics satisfies
`#Γ_{ε,R} ≍ e^{4R}/R`, with constants depending on `ε` and `M`, and the fraction of them reaching
height `h` is at most `C(Γ, ε) R e^{−2h}` for `R` large and `h ≥ 0` (Kahn–Wright, Lemma 3.1, and
(3.1.1) there, which states `#Γ_{ε,R} ~ c_ε ε² e^{4R}/R`; only `≍` is used below). Write
`|Γ| = ε² e^{4R}/R`. This section states these for use below and proves nothing new.

*Needs:* §0.10.

**Checks.**

- Kahn–Wright, Lemma 3.1 has no content for `h ≤ ½ log R`, as they note: the typical good curve
  reaches height about `½ log R`. What is used below is that the fraction `C R e^{−2h}` tends to `0`
  for the heights used, `h = log R` in §4.4, `h ≥ 0.75 log R` in §6.1 and `h ≥ 3 log R` in §7.1.
- For closed `M` the fraction is `0` for `h > 0`.

### 4.2 Third connections and the bigon function

Prove the bigon estimate (Kahn–Wright §3.3): for oriented arcs `α₁, α₂` meeting at right angles at
both ends, with complex distances `e₁, e₂` as defined there, the closed geodesic homotopic to the
bigon has complex length `h(e₁, e₂) = e₁ + e₂ − 2 log 2 + O(e^{−min(Re e₁, Re e₂)})`, from the
hexagon law of §1.2. For an oriented closed geodesic `γ`, an oriented *third connection* (a
connection from `γ` to itself in the sense of §0.10) with invariants `I(α) = (n₀, n₁, w) ∈ I(γ)`
determines a pants with cuff `γ`, and every unoriented pants with cuff `γ` arises from exactly two
oriented third connections. Define `I_{ε,R}(γ) ⊆ I(γ)`, the component of the set where both new
cuffs are `(R, ε)`-good that corresponds to good pants, and `π : I_{ε,R}(γ) → N¹(√γ)`,
`π(n₀, n₁, w) = (n₀ + n₁)/2`, and prove that `u = π ∘ I` sends a pants to its foot at `γ`. Proved
here.

*Needs:* §§0.10, 1.2, 2.1.

**Checks.**

- The parameter set has two components, the second giving pants with a half-length `iπ` off from
  good (Kahn–Wright §3.3); a Fuchsian third connection has `w − iπ` real.

### 4.3 Equidistribution of feet

Prove Kahn–Wright, Theorem 3.3: there are `q, s > 0` depending on `Γ` such that for every `ε > 0`,
for `R` large, every `(R, ε)`-good curve `γ` of height at most `sR` and every `B ⊆ N¹(√γ)`,

`(1 − δ) Area(N_{−δ}(B)) ≤ #{π ∈ Π_{ε,R}(γ) : foot_γ(π) ∈ B} / (C_count(ε) ε⁴ e^{4R − Re λ(γ)}/vol(M)) ≤ (1 + δ) Area(N_δ(B))`,

with `δ = e^{−qR}`, `N_{±δ}` the outer and inner `δ`-neighbourhoods, `Area` the flat area of §1.1,
and `C_count(ε) > 0` depending only on `ε`. Route: Kahn–Wright's, from the connection count of §0.10
applied to `A = π⁻¹(B) ∩ I_{ε,R}(γ)` through the two-to-one locally measure-preserving map
`(n₀, n₁, w) ↦ ((n₀ + n₁)/2, n₁ − n₀, w)` and the volume of the parameter diamond. Prove Corollary
3.4: for bounded `B` at least `(1 − δ) Area(N_{−δ}(B)) e^{2R} ε⁴/C − C(Γ) R e^{2R − 2h}` of these
pants have a third connection without an intermediate cusp excursion of height at least `h`, from
the intermediate-excursion bound of §0.10. Deduce that each good curve of height at most `sR` lies
on `≍ ε⁴ R e^{2R}` good pants, and `#Π_{ε,R} ≍ ε⁶ e^{6R}`, written `|Π|` (Kahn–Wright §5.1).

*Needs:* §§0.10, 4.1, 4.2.

**Checks.**

- Kahn–Wright compute `C₁(ε) ~ 4π²ε⁴` for the diamond and set `C_count = 16C₁/(32π²ε⁴)`, whose limit
  is `2`, while they state that `C_count(ε) → 1`; only positivity and dependence on `ε` alone are
  used, and the statement above claims nothing about the limit.
- The measure on `I(γ₀, γ₁)` is the unnormalized one of §0.10, for which `32π²` is the constant;
  read with Kahn–Wright's normalization the count would not scale with `Re λ(γ)`.

### 4.4 Good curves through a prescribed frame

Prove the following; the arguments are proved here, not taken from a source.

- *closing*: there are `δ₀, C` such that if `g ∈ PSL(2, ℂ)`, `x` is a frame, `t ≥ 1` and
  `d(x⁻¹ g x, a_t) < δ ≤ δ₀`, then `g` is loxodromic with `|λ(g) − t| < Cδ` in `ℂ/2πiℤ`, and its
  axis passes within `Cδ` of the base point of `x` with direction within `Cδ` of the first vector of
  `x`. Route: the eigenvalues and eigenvectors of a matrix near `a_t` move by `O(δ)`, uniformly for
  `t ≥ 1` since the eigenvalue gap of `a_t` grows;
- *good curves through a frame*: for every compact set `Q` of frames of `M` and all `δ, ε > 0`, for
  `R` large and every frame `x` over `Q`, there is an `(R, ε)`-good closed geodesic of height at
  most `log R` passing within `δ` of the base point of `x` with direction within `δ` of its first
  vector. Route: the frame connections of length `2R` from the `δ′`-ball about `x` to itself number
  at least `c(δ′, Q) e^{4R}`, by the frame connections of §0.9 (the correlation asymptotic, uniform
  for `x` over `Q`) and its unfolding, as for the Connection Lemma there: the `γ`-terms of the
  unfolded correlation with nonzero contribution are distinct connections, each contributing at most
  `K(δ′) e^{−4R}` (the volume of the set of frames `δ′`-shadowed for time `2R`, which is
  `O(e^{−2t})` at time `t = 2R` in dimension three), while their sum tends to a positive constant;
  this deduction is proved here; each gives by closing a good curve through the box, and a good
  curve passes through the box at most `C R/δ′` times, so at least `c′ e^{4R}/R = c″|Γ|` distinct
  good curves pass through it; by §4.1 at most `C|Γ|/R` good curves reach height `log R`;
- *good pants with a prescribed foot*: if moreover `B ⊆ N¹(√γ)` is a ball of radius `δ`, there is a
  good pants with cuff `γ` and foot in `B` (§4.3, since `Area(N_{−δ′}(B)) > 0`).

*Needs:* §§0.1, 0.9, 4.1, 4.3.

**Checks.**

- For `g = a_t` exactly, `λ(g) = t` and the axis is the geodesic of `x = 1`.
- The compact set `Q` is needed: the counts of frame connections of §0.9 are uniform only over
  compact sets of frames, their errors growing with the height, and Kahn–Wright likewise choose
  their frame at negative height.

### Dependencies

Layer 4 uses Layers 1 and 2 and §§0.1, 0.9 and 0.10.

## Layer 5: matching and the closed surface subgroup theorem

### 5.1 Equivalent measures and Hall's theorem

Define `δ`-equivalence of finite Borel measures of equal mass on a metric space (`μ(A) ≤ ν(N_δ A)`
for all Borel `A`; Kahn–Markovic, Definition 3.5) and prove its symmetry and Propositions 3.1 and
3.2 there. Prove Kahn–Markovic, Theorem 3.2: if `f : A → X`, `g : B → X` are maps from finite sets
of equal size whose push-forwards of counting measure are `δ`-equivalent, there is a bijection
`h : A → B` with `d(g(h a), f(a)) ≤ δ`. Route: Mathlib's Hall theorem
`Finset.all_card_le_biUnion_card_iff_exists_injective` applied to the relation `d(f a, g b) ≤ δ`, an
injection between sets of equal size being a bijection. AmenableGroups §8.2 applies the same Mathlib
theorem to groups; this roadmap applies it directly.

*Needs:* Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective`, `Metric.thickening`.

**Checks.**

- Two Dirac masses at distance `2δ` are not `δ`-equivalent, and no bijection of one-point sets moves
  the point by at most `δ`.
- Equal mass is needed: counting measures on sets of sizes `1` and `2` have no bijection.

### 5.2 Cheeger constants of flat tori

For a compact Riemannian manifold `T`, define the Cheeger constant `h(T)` as the infimum of
`|∂A|/|A|` over open `A` with smooth boundary and `|A| ≤ |T|/2`, and prove Kahn–Wright, Theorem 5.3:
if `|N_η(A)| ≤ |T|/2` then `|N_η(A)| ≥ (1 + η h(T)) |A|`, by the coarea formula along `t ↦ N_t(A)`
for finite unions of balls. Prove the lower bound `h(T) ≥ 4a/|T|` for a flat 2-torus whose shortest
closed geodesic has length `a` (Kahn–Wright, Theorem 5.4, which they say is effectively proven by
Howards–Hutchings–Morgan), and Corollaries 5.5 and 5.6: on `N¹(√γ)` for a good curve, `h > 1/R`, so
`|N_η(A)| > (1 + η/R)|A|` when `|N_η(A)| ≤ |N¹(√γ)|/2`. Any universal constant `c/(R + ε)` in place
of `4/(R + ε)` serves the use in §5.3.

*Needs:* §1.1; Mathlib `Metric.thickening`; Tau Ceti
`LocallyLipschitzOn.lintegral_perimeter_eq_setLIntegral_enorm_fderiv` (the coarea formula for a
locally Lipschitz function on an open subset of a Euclidean space, applied in flat charts to the
distance from `A`); GeometricMeasureTheory §2.4 (its weighted form, for Riemannian charts).

**Checks.**

- On the torus `ℂ/(2πiℤ + Rℤ)` with `R > 2π` the band `{0 < Re z < R/2}` has
  `|∂A|/|A| = 2 · 2π/(πR) = 4/R`, the value of Corollary 5.5 at `ε = 0`.
- A disc of radius `r` has `|∂A|/|A| = 2/r`, larger than `4/R` while `πr² ≤ πR`.

### 5.3 Matching pants around a good curve

Prove Kahn–Wright, Theorem 5.7: if `η ≥ 8Rδ` and `γ` has height less than `sR` (`δ, s` of §4.3),
then for every translation `τ` of `N¹(√γ)` there is a bijection `σ : Π_{ε,R}(γ) → Π_{ε,R}(γ)` with
`|foot_γ(σπ) − τ(foot_γ π)| ≤ η`. Route: Hall's condition `#N_η(A) ≥ #τ(A)` from §4.3 and §5.2,
applied to `A` or to the complement of `N_η(A)`. Deduce Theorem 5.1 (for all `W, ε`, for `R` large
and `γ` of height at most `W log R`, a permutation with error less than `ε/R` for
`τ(v) = v + 1 + iπ`) and Theorem 5.2 (the same for `Π_{ε,R}(γ)` augmented by a rational combination
`A′` of good components or assemblies of total size less than `C′(ε, M) R⁻³ |Π|/|Γ|`, after clearing
denominators), with feet of hamster wheels replaced by values of their slow and constant turning
fields.

*Needs:* §§4.3, 5.1, 5.2.

**Checks.**

- Hall's theorem is needed only for finite sets: `Π_{ε,R}(γ)` is finite by §4.3.
- The orientation: `σ` pairs pants inducing opposite orientations on `γ` once the doubling
  trick (§2.3) is applied, which is how a permutation of `Π_{ε,R}(γ)` becomes an involution.

### 5.4 The surface subgroup theorem for closed manifolds

Let `Γ` be a lattice without parabolic elements. Prove, for every `K > 1`, that `Γ` contains a
`K`-quasi-Fuchsian surface subgroup (Kahn–Markovic, Theorem 1.1), and so a closed surface `S` with a
`π₁`-injective map `S → M` (Theorem 1.2); for `ε` small and `R` large it is the image of an
`(R, ε)`-good assembly of pants, and its quasiconformal constant is at most `1 + K₀ε` (§3.8,
Kahn–Markovic, Theorem 1.3). Route, for torsion-free `Γ`: take all of `Π_{ε,R}`, nonempty by §4.3;
at each good curve `γ` choose the permutation of §5.3 (every height is `0`); the doubling trick
(§2.3) gives a closed `(R, ε)`-good assembly, and a component of it is `K`-quasi-Fuchsian by §3.7.
This is the content of Kahn–Markovic, Theorem 3.1, with Kahn–Wright's matching in place of their §3.
For `Γ` with torsion, pass to a torsion-free normal subgroup of finite index (Selberg's lemma,
BallQuotientsAndComplexHyperbolicLattices §6.3, for `Γ`, finitely generated by §0.4 and linear
through the faithful representation `PSL(2, ℂ) → GL(6, ℝ)` of §0.1), which is
again a lattice without parabolics; a surface subgroup of it is one of `Γ`. Lean:
`exists_isQuasiFuchsianSurfaceSubgroup` (with §6.5).

*Needs:* §§0.1, 0.4, 3.7, 3.8, 4.3, 5.3; BallQuotientsAndComplexHyperbolicLattices §6.3.

**Checks.**

- The genus is at least `2` (§3.7), so `ℤ²` subgroups, which closed `M` does not have, are never
  produced.
- For `M` containing a closed totally geodesic surface the theorem is trivial for that `M`, with
  `K = 1`; the content is that every `M`, arithmetic or not, has such surfaces for all `K > 1`.

### Dependencies

Layer 5 uses Layers 2–4, §§0.1 and 0.4, BallQuotientsAndComplexHyperbolicLattices §6.3,
GeometricMeasureTheory §2.4, Mathlib's Hall theorem and Tau Ceti's coarea formula for locally
Lipschitz functions.

## Layer 6: cusped manifolds

Throughout, `Γ` is a torsion-free lattice with parabolic elements, `R` is an integer, and `s, q` are
the constants of §4.3.

### 6.1 Good hamster wheels in `M`

Prove Kahn–Wright, Lemma 3.5 (for closed geodesics `γ_l, γ_r` of height at most `sR` and normals
`p, q`, the rung candidates with feet within `ε/(10R)` of `p, q`, complex length within `ε/(10R)` of
`R − 2 log sinh 1`, and no intermediate cusp excursion above `h ≥ 4 log R`, number at least a
constant times `R⁻⁶ e^{2R}`), Corollary 3.6 (the same with `3R` in place of `10R` and initial
excursions at most `log R + C(ε, M)` above the endpoint; route through Kahn–Wright, Remark 3.7: a
geodesic bent away from the cusp by angle `θ` rises `−log sin θ` above its start), and Theorem 3.8:
for a good curve `γ₀` of height less than `sR` with a slow and constant turning field there is a
good hamster wheel with `γ₀` as an outer cuff whose other outer cuff has height at most `log R` and
whose rungs satisfy Kahn–Wright's three excursion bounds. Route: §4.1 for the other outer cuff,
§4.3's sources, the connection count and the intermediate-excursion bound of §0.10, for the rungs.

*Needs:* §§0.10, 2.2, 4.1, 4.3.

**Checks.**

- The rung count `R⁻⁶e^{2R}` is the measure `(ε/10R)⁶ e^{2R}` of the parameter box, up to constants
  depending on `ε`.

### 6.2 Umbrellas

Prove the Umbrella Theorem, Kahn–Wright, Theorem 4.1: for `R > R₀(ε)`, an unoriented good pants `P`
with cuff `γ₀` and `h_T ≥ 4 log R`, there is a good assembly `U(P, γ₀)` with `∂U = {γ₀} ∪ E` such
that every good component `ε`-well-matched with `P` at `γ₀` is `2ε`-well-matched with `U`, every
`α ∈ E` has height less than `h_T`, and `#E < R² e^{K max(0, h(γ₀) − h_T)}` with `K = K(ε)` the
quasi-Fuchsian constant that §3.7 gives for `(R, ε)`-good representations. Route: Kahn–Wright
§§4.1–4.3, proving on the way:

- the construction of the umbrella from good hamster wheels attached along the high cuffs, bending
  away from the cusp (their §4.1);
- *height* (their Theorem 4.2): the highest geodesic of `U` has height at most
  `h(γ₀) + log R + C(ε)`; through their Lemma 4.5 (for disjoint geodesics `γ, γ₁` with common
  perpendicular `η` and complex distance `d + iθ`, `|θ| ≤ π/2`, the plane through `γ` and a point of
  `γ₁` makes dihedral angle at most `|θ|/d` with the plane through `γ` and `η`) and their Lemma 4.4
  (a hamster wheel attached to an inner cuff of a very good hamster wheel and bending down by at
  least `20ε` lies below the plane of the latter);
- *finiteness* (their Theorem 4.3): the construction terminates, with at most
  `R e^{K max(0, h(γ₀) − h_T)}` components;
- *area*: for a perfect assembly the geodesics within `d` of its highest point number `O(e^d)`
  (their Lemma 4.6); a `K`-quasiconformal `f` of `ℂ` with `diam f(S¹) ≤ 2` satisfies
  `|f z₀ − f z₁| < 64|z₀ − z₁|^{1/K}` on `S¹` (their Theorem 4.7), from Teichmüller's modulus
  estimate `log(|z − x|/|y − x|) ≤ 2π m(x, y; z) ≤ log(16(|z − x|/|y − x| + 1))` for the largest
  annulus separating `x, y` from `z` (their Theorem 4.8, Ahlfors, *Lectures on Quasiconformal
  Mappings*, Chapter III), which is the moduli item of §0.7 (the round annulus about `x` for the
  lower bound, Teichmüller's extremal problem for the upper bound), and the distortion of moduli of
  ring domains by at most `K` (§0.7); a lower bound for images of separated points under normalized
  `K`-quasiconformal maps, by the normal-family compactness of TeichmullerGeometry §7.4 (their Lemma
  4.9); the highest geodesic of a good assembly has endpoints at least a universal multiple of the
  diameter of the limit set apart (their Lemma 4.10); heights of corresponding geodesics of a good
  assembly and its perfect model, related by a `K`-quasiconformal map fixing `∞`, satisfy
  `h(A) − h(η′) ≥ K⁻¹(h(A_perf) − h(η)) − C₀` (their Lemma 4.11); hence a `K`-good assembly has at
  most `C(K) e^{KΔ}` geodesics within `Δ` of its highest (their Theorem 4.12), the comparison map
  being that of §3.7.

*Needs:* §§0.7, 3.7, 6.1; TeichmullerGeometry §7.4.

**Checks.**

- If `P` has height less than `h_T` (all three of its cuffs do), the umbrella can be taken to be
  `P` itself, with `E` its other two cuffs and `#E = 2 < R²`. The height of `γ₀` alone does not
  suffice: the theorem is applied to pants `P ∋ γ₀` with `γ₀` below the cutoff `h_C > h_T` and `P`
  reaching above it (§6.5), and then one of the other two cuffs of `P` lies above `h_T`.

### 6.3 Semirandom maps and randomized umbrellas

Define `K`-semirandom maps between finite measure spaces and their linear extensions
(Kahn–Markovic's Ehrenpreis paper, Definitions 10.1–10.3; Kahn–Wright §4.4) and prove Propositions
10.1–10.4 there (composition multiplies the constants, sums add). Prove Kahn–Wright, Theorems 4.13
and 4.14 in the following form: the boundary of a random hamster wheel from the family `H_γ` with
outer cuff `γ` of height at most `sR` is `C(ε, M) R¹⁵ e^{2h(γ)}`-semirandom, and the family has
height at most `max(h(γ) + log R, 4 log R) + C(ε, M)`; and Theorem 4.15: with
`h_T > 4 log R + 2 log R` there is a `ℚ₊`-combination `Û(P, γ₀)` of good assemblies, each satisfying
properties 1 and 2 of §6.2, with `∂Û = γ₀ + Σ n_α α` and
`n_α < C(ε, M) R^{Numb} e^{2h_T + K max(0, h(γ₀) − h_T)}/|Γ|`, `Numb = 17`.

*Needs:* §§4.1, 6.1, 6.2.

**Checks.**

- A `1`-semirandom map from the uniform measure is uniform; the constants `R¹⁵` and `R²` of Theorems
  4.13 and 4.1 multiply to `R^{17} = R^{Numb}`.
- Kahn–Wright state Theorem 4.13 with `R¹⁴` and `Numb = 16`: their proof takes the second outer cuff
  `γ₂` of height at most `0.75 log R` but bounds its weight by `e^{2(h(γ₁) + ½ log R)}`; with
  `0.75 log R` the factor is `R^{14.5}`, and `R¹⁵` covers it.

### 6.4 The bald spot

Prove Kahn–Wright, Lemma 5.8 (for a geodesic of height `0` in `ℍ³` and `v ∈ N¹(γ)` with
`v − v₀(γ) = x + iθ`, the ray from `v` reaching height `h` has `|x| < 2e^{−h}`, and `|θ| ≤ 2e^{−h}`
when `h > 0`, with height `log z` in upper half-space coordinates), Theorem 5.9 (for `0 < h < sR`
and `γ` of height less than `h`, the pants in `Π_{ε,R}(γ)` of height at least `h` number less than
`C(ε, M) R e^{2(h⁺(γ) − h)} |Π_{ε,R}(γ)|`), and Theorem 5.11 (the total external boundary of the
randomized umbrellas of all good pants crossing a cutoff `h_C` gives every good curve weight at most
`C(ε, M) R^{Numb + 2} e^{−(2 − K)(h_C − h_T)} |Π|/|Γ|`, with `Numb = 17`). Route: §4.3 and
the intermediate-excursion bound of §0.10 for intermediate excursions, Lemma 5.8 for
initial and terminal ones, §4.1, and §6.3.

*Needs:* §§0.10, 4.1, 4.3, 6.3.

**Checks.**

- In the proof of Theorem 5.9 the two new cuffs of a pants lie within `log(1 + √2) + O(e^{−R}) < 1`
  of `γ` and its third connection, so a pants above height `h` has a third connection above `h − 1`.

### 6.5 The surface subgroup theorem for cusped manifolds

Prove, for every `K > 1`, that `Γ` contains a `K`-quasi-Fuchsian surface subgroup (the existence
part of Kahn–Wright, Theorem 1.1). Route (Kahn–Wright §5.4): assume `K < 3/2` (a smaller `K` is a
stronger statement) and choose `ε` so that §3.7 makes every `(R, 2ε)`-good representation
`K`-quasi-Fuchsian; this `K` is the exponent of §§6.2–6.4; set `h_T = 7 log R`, so that
`h_T > 6 log R` as Theorem 4.15 (§6.3) requires (Kahn–Wright §5.4 take `h_T = 6 log R`), and
`h_C = h_T + 2(Numb + 6) log R = h_T + 46 log R`, so that
`R^{Numb + 2} e^{−(2 − K)(h_C − h_T)} ≤ R^{19 − 23} = R⁻⁴`; let `A₀` be the sum of all good pants
of height less than `h_C` and `A₁` the sum of the randomized umbrellas `Û(P, γ)` over good curves
`γ` below `h_C` and good pants `P ∋ γ` reaching `h_C`; at every good curve below `h_C` match by
§5.3's Theorem 5.2, whose small term is bounded by Theorem 5.11, apply the doubling trick (§2.3),
and replace each pants reaching `h_C` by its umbrella (property 1 of §6.2). The result is a closed
`2ε`-good assembly; §3.7 concludes. Torsion is removed
as in §5.4. Lean: `exists_isQuasiFuchsianSurfaceSubgroup`.

*Needs:* §§2.3, 3.7, 5.3, 6.2, 6.3, 6.4.

**Checks.**

- The choice of `h_C` gives the margin: `2 − K ≥ ½` for `K ≤ 3/2`, so
  `(2 − K)(h_C − h_T) ≥ (Numb + 6) log R` and the factor is at most `R^{Numb + 2 − Numb − 6} = R⁻⁴`;
  the margin is uniform in `K ≤ 3/2` but would be lost as `2 − K → ½` if `Numb` were understated,
  which is why `Numb = 17` covers the `R^{14.5}` of §6.3's Check.
- No curve of height at least `h_C` is ever a cuff of the assembly: `A₀` stops below `h_C` and the
  umbrellas' external boundaries lie below `h_T`.

### Dependencies

Layer 6 uses Layers 2–5, §§0.7 and 0.10, and TeichmullerGeometry §7.4.

## Layer 7: ubiquity and walls

### 7.1 Ubiquity

Let `Γ` be a lattice. Prove: for every round circle `C`, every open `U ⊇ C` and every `K > 1`, there
is a `K`-quasi-Fuchsian surface subgroup `H ≤ Γ` with `Λ(H) ⊆ U` such that two points outside `U`
lie in the same component of `Ĉ ∖ C` iff they lie in the same component of `Ω(H)` (`ubiquity`). This
is Bergeron–Wise, Proposition 5.1 (limit circles of quasi-Fuchsian surfaces converging to every
circle) for closed `M`, and Kahn–Wright, Theorem 1.1 (for any two planes at positive distance a
surface whose limit circle lies between them) for cusped `M`. Neither paper writes the argument out;
route, proved here:

1. Reduce to torsion-free `Γ` (§5.4). Let `Π_C` be the plane over `C`. It meets the preimage of the
   compact core of `M`: a plane is not contained in a union of disjoint open horoballs, as it is
   connected and lies in no single horoball. Choose a frame `x` at such a point whose first two
   vectors span the tangent plane of `Π_C`, so that `C = x · ℝ̂`.
2. By §4.4 choose a good curve `γ` of height at most `log R` through a `δ`-box about `x`, and a good
   pants `P` with cuff `γ` whose foot on `γ` is within `δ` of the normal given by the second vector
   of `x`; for cusped `M`, by §6.4's Theorem 5.9 with `h = 3 log R` the pants of height at least
   `3 log R` with this cuff are a fraction `C R⁻³` of `Π_{ε,R}(γ)`, smaller than the fraction
   `c δ²/R` with foot in the box, so `P` can be taken below `3 log R < h_C`.
3. Build the closed assembly of §5.4 or §6.5; it contains `P` (it contains every good pants below
   the cutoff), and its component containing `P` gives a conjugacy class of subgroups by §3.7. Let
   `H` be the member of that class determined by the lift of `P` whose foot lies near the chosen
   lift of `x` in `ℍ³`, so that the comparison `e` of §3.5 sends a frame `u` of the perfect model at
   the corresponding formal foot to the frame of that lifted foot. Compliance (§3.3) places `e(u)`
   within `Cε` of the frame of the foot, which is within `δ` of `x`, so `e(u)` is within `C(δ + ε)`
   of `x`.
4. By §3.9, `Λ(H)` lies in the chordal `δ′`-neighbourhood of `e(u) · ℝ̂`, hence of `C`, and is
   homotopic to `C` within it. Choose `δ′` with that neighbourhood inside `U`. A point `p ∉ U` lies
   in one of the two discs of `Ĉ ∖ C`; the disc minus the neighbourhood is connected and misses
   `Λ(H)`; and points `p, q` in different discs are in different components of `Ω(H)`, since
   otherwise `Λ(H)` would lie in the complement of an arc from `p` to `q`, a disc, and would be
   null-homotopic in `Ĉ ∖ {p, q}`, unlike `C`.

*Needs:* §§3.9, 4.4, 5.4, 6.4, 6.5.

**Checks.**

- `U = Ĉ` makes the statement a restatement of §§5.4, 6.5.
- The conclusion needs `K`-quasi-Fuchsian with `K` close to `1` only through §3.9; a fixed
  quasi-Fuchsian surface group and its conjugates by `Γ` give limit sets that are images of one
  quasicircle and approximate no round circle unless it is round.

### 7.2 Separation

Prove Bergeron–Wise, Corollary 5.2, for every lattice: for distinct `z, w ∈ Ĉ` there is a
quasi-Fuchsian surface subgroup `H ≤ Γ`, `K`-quasi-Fuchsian for any prescribed `K > 1`, with
`z, w ∈ Ω(H)` in different components (`exists_separating`). Route: the round circle `C` equidistant
from `z` and `w` (the boundary of the perpendicular bisector plane of the geodesic `zw`), and `U` a
neighbourhood of `C` missing `z` and `w`, in §7.1.

*Needs:* §7.1.

**Checks.**

- For `z, w` the ends of the axis of a loxodromic `g ∈ Γ`, the subgroup `H` separates them; this is
  how Bergeron–Wise use Corollary 5.2 for Theorem 5.3.

### 7.3 Walls from quasi-Fuchsian subgroups

Let `Γ` be a torsion-free lattice and `H ≤ Γ` a quasi-Fuchsian subgroup (§0.2), closed or with
parabolic elements, with `Ω(H) = Δ₊ ⊔ Δ₋`. Choose a `Γ`-invariant family of disjoint open horoballs
at the parabolic fixed points of `Γ` (§0.4; empty for closed `M`) and a base point `o` at distance
at least `1` from all of them. Let `Z = CH(Λ(H)) ⊆ ℍ³` (§0.3) and, with `r` the nearest-point
retraction onto `Z`, define `ψ : ℍ³ ∖ Z → Ĉ` sending `x` to the endpoint of the geodesic ray from
`r(x)` through `x`. Let `U = {g ∈ Γ | g o ∈ O₊ ∪ Z}` and `V = {g ∈ Γ | g o ∈ O₋ ∪ Z}` with
`O_± = ψ⁻¹(Δ_±)`. Prove the following; the arguments are proved here, not taken from a source:

- *half-spaces*: for every closed round disc `N ⊆ Ω(H)`, `ψ` maps the open half-space of `ℍ³` over
  `N` into `N`. Indeed `Z` lies in the complementary closed half-space (§0.3, `Λ(H) ∩ N = ∅`), so
  for `x` over `N` the ray from `r(x)` through `x` crosses the bounding plane once and stays on the
  side of `N`. Hence `ψ` takes values in `Ω(H)`, is continuous (as `r` is), and extends continuously
  by the identity to `(ℍ³ ∖ Z) ∪ Ω(H)`;
- `O₊` and `O₋` are disjoint open sets with `ℍ³ ∖ Z = O₊ ⊔ O₋`, each `H`-invariant (each element of
  `H` preserves `Δ₊` and `Δ₋`); by the first item a point of `Δ_±` has a neighbourhood in `ℍ³ ∪ Ĉ`
  whose points in `ℍ³` lie in `O_±`;
- for closed `H`, `H` is undistorted in `Γ`: it is convex cocompact (§0.6, (2) ⇒ (4): `H` is
  geometrically finite (§0.4) and a closed-surface quasi-Fuchsian group has no parabolic element
  (§0.2)), so its orbit map is a quasi-isometric embedding, while the orbit map of `Γ` is Lipschitz
  for a word metric;
- `{U, V}` is an `H`-wall of `Γ` (CATZeroCubeComplexes §8.1). `U ∪ V = Γ` and the pair is
  `H`-invariant. `U ∩ V = {g | g o ∈ Z}` is `H`-finite: `g o ∈ Z` lies outside the open horoballs,
  and the part of `Z` outside the horoballs at the parabolic points of `H` is `H`-cocompact (§0.4,
  (3)), so `g o` is within a constant `D` of `H o` and `h⁻¹ g` lies in the finite set
  `{γ | d(o, γ o) ≤ D}` (proper discontinuity). The frontier of `U` is `H`-finite likewise: a
  geodesic segment of length at most `max_s d(o, s o)` from `g o ∈ O₊ ∪ Z` to `g s o ∈ O₋ ∪ Z` meets
  `Z`, at a point outside the horoballs shrunk by that length;
- *limit sets*: for `W ⊆ Γ` let `ΛW ⊆ Ĉ` be the set of accumulation points of `W o` in `ℍ³ ∪ Ĉ`.
  Then `Δ₊ ⊆ ΛU ∖ ΛV` and `Δ₋ ⊆ ΛV ∖ ΛU`: `Γ o` accumulates at every point of `Ĉ = Λ(Γ)`, and near a
  point of `Δ_±` all orbit points lie in `O_±` by the second item. For closed `M` this is the
  geometric wall of CATZeroCubeComplexes §9.2 for the geometric action of `Γ` on `ℍ³`, with `ΛU`
  read in `∂Γ = Ĉ` (§0.6). For cusped `M` the consumers read `ΛW` in the Bowditch boundary of `Γ`
  relative to its cusp groups, which GeometricallyFiniteKleinianGroups §5.3 identifies with `Ĉ`
  through a quasi-isometry from `ℍ³` to the cusped space sending `g o` to `g` at depth `0`;
- with §7.2: for distinct `u, v ∈ Ĉ` there is a closed quasi-Fuchsian surface subgroup `H` with
  `u ∈ Δ₊`, `v ∈ Δ₋`, so `{U, V}` is an `H`-wall of an undistorted `H` with `u ∈ ΛU ∖ ΛV` and
  `v ∈ ΛV ∖ ΛU`: the hypothesis of CATZeroCubeComplexes §9.3 for closed `M` (where undistorted is
  quasiconvex, CoarseGeometryOfGroupsDictionary §4.2) and the separation hypothesis of the relative
  boundary criterion of RelativelyHyperbolicGroupsAndDehnFilling §12.3 for cusped `M`. A parabolic
  fixed point `u` is covered as well: it lies in `Ω(H)` for the closed surfaces of §7.2.

The peripheral hypothesis of RelativelyHyperbolicGroupsAndDehnFilling §12.3 cannot be met by closed
surfaces: for closed `H` and a cusp group `P`, `Z` meets each horoball in a compact set, so for
every `P`-translate of the wall one side meets `P` in a finite set, and the walls separating `1`
from `p ∈ P` are boundedly many. Walls of quasi-Fuchsian surfaces with cusps are needed for it.

*Needs:* §§0.2, 0.3, 0.4, 0.6, 7.2; CoarseGeometryOfGroupsDictionary §4.2; CATZeroCubeComplexes
§§8.1, 9.2, 9.3.

**Checks.**

- For `H` Fuchsian with `Λ(H) = ℝ̂`, `Z` is the vertical half-plane over `ℝ`,
  `r(w, t) = (Re w, √(t² + (Im w)²))` (§0.3), the ray from `r(w, t)` through `(w, t)` is a
  semicircle centred at `Re w`, and `ψ(w, t) = Re w + i sgn(Im w) √(t² + (Im w)²)`; `O_±` are the
  half-spaces `±Im w > 0`, and the half-space over the disc `{Im z ≥ 1}` is mapped into it, as the
  first item says.
- `ψ` cannot be extended to `Z`: on `Z` the ray is undefined.
- The distance of `o` from the horoballs serves the argument of the fourth item, not its
  conclusion. For `o` at height `s` in the horoball at a parabolic point of `H`, normalized to `∞`
  with `H ∩ Stab_Γ(∞) = ⟨a⟩`, the set `Λ(H) ∖ {∞}` is `⟨a⟩`-invariant with compact quotient, so it
  lies in a strip parallel to the translation vector of `a` and `Z` lies over that strip; the
  points `p o ∈ Z` with `p ∈ Stab_Γ(∞)` therefore have `p = a^k p′` with `p′` in a finite set, and
  `d(p o, a^k o) = d(p′ o, o)` is bounded.

### Dependencies

Layer 7 uses Layers 3–6, §§0.2, 0.3, 0.4 and 0.6, CoarseGeometryOfGroupsDictionary §4.2, and the
wall statements of CATZeroCubeComplexes §§8.1, 9.2 and 9.3.

## Layer 8: counting surface subgroups of closed manifolds

Throughout, `Γ` is a torsion-free lattice without parabolic elements and `s₀` is the injectivity
radius of `M`.

### 8.1 Pleated surfaces

Let `S` be a closed surface of genus `g ≥ 2` and `ρ : π₁S → Γ` injective. Every nontrivial `ρ(γ)` is
loxodromic, `Γ` having no parabolic element, so §0.11 gives a pleated surface `f : S → M` inducing
`ρ` up to conjugacy, realizing any maximal finite-leaved lamination, for instance the one obtained
by spinning an ideal triangulation of `S` minus the closed leaves of a pants decomposition about
those leaves; its induced path metric is a hyperbolic metric on `S`. Prove here the consequence used
below: `f` is `1`-Lipschitz for that metric, and the injectivity radius of `S` is at least `s₀`,
because an essential loop of length `ℓ` in `S` maps to a loop of length at most `ℓ` in `M`,
essential since `ρ` is injective, and essential loops in `M` have length at least `2s₀`.

*Needs:* §0.11.

**Checks.**

- A totally geodesic immersed surface is its own pleated surface, with empty bending.
- Injectivity is needed: for `c` a nonseparating simple closed curve, let `ρ` be a surjection
  `π₁S → ℤ` killing `c` followed by `ℤ ≅ ⟨γ⟩ ≤ Γ`, `γ` loxodromic. It is induced by maps `S → M`
  factoring through the closed geodesic of `γ`, and these can be `1`-Lipschitz for hyperbolic
  metrics in which `c` is arbitrarily short (pinch `c`; the curves crossing `c` once get long), so
  without injectivity no lower bound on the injectivity radius of `S` follows.

### 8.2 The upper bound

Prove the upper half of Kahn–Markovic, *Counting essential surfaces*, Theorem 1.1:
`s₂(M, g) ≤ (c₂ g)^{2g}`, where `s₂(M, g)` is the number of conjugacy classes in `Γ` (`ConjInΓ`) of
the surface subgroups of genus between `2` and `g` (`surfaceSubgroupsUpTo`), the classes forming
`SurfaceSubgroupClasses`, with `c₂` depending only on `s₀`;
in particular `s₂(M, g)` is finite. Route (their §2): their Lemma 2.1 (an `s`-thick surface of genus
`g` has a Delaunay triangulation with geodesic edges of length at most `s`, at most `kg` vertices
and edges and degrees at most `k(s)`), applied to the pleated surface of §8.1; their Lemma 2.2 (the
number of such triangulations of genus `g` is at most `(Cg)^{2g}`) and Lemma 2.3; and Masters' lemma
(*Counting immersed surfaces in hyperbolic 3-manifolds*, Lemma 2.4, which they cite): two pleated
maps whose triangulations agree and whose vertices land in the same balls of a fixed cover of `M` by
balls of radius `s₀/4` are homotopic, so they give conjugate subgroups. The number of ways to assign
balls is at most `m · K^{kg}`.

*Needs:* §8.1.

**Checks.**

- Masters' bound `g^{c₂g}` is weaker: `(c₂g)^{2g} = g^{2g} c₂^{2g}`, the improvement being the
  exponent `2g` with a constant base.
- Finiteness for each `g` also follows from the compactness of the space of pleated surfaces of
  bounded genus; the count is the quantitative form.

### 8.3 Generalized pants and sparse bending

Prove Kahn–Markovic, *Counting essential surfaces*, §3: generalized pants decompositions and
admissible representations (Definition 3.1), the holomorphic family `ρ_{z,w}` for them (Proposition
3.1, on the domain of §1.3), Lemmas 3.1 and 3.2 (piecewise geodesic and nearly geodesic paths with
long pieces and bending angles below a bound are uniformly bilipschitz), Lemma 3.3 (for a pleated
plane whose bending lines have disjoint collars of width more than a universal `C₁` and bending
angles of modulus in `[π/4, 3π/4]`, every point of a bending line is at distance more than a
universal `δ₁` from one of the two boundary components of the convex hull of its boundary
quasicircle, and every other geodesic in the hull has a point within `δ₁/3` of both), Theorem 3.1
(bending a `K`-quasi-Fuchsian representation along a sparse collection of curves `C₀`, with collars
of width at least a constant, by angles `|θ_C| < 3π/4` gives a `K₁`-quasi-Fuchsian
representation), Theorems 3.2 and 3.4 (the holomorphic family `G(τ, 1)` of good data bent along
`C₀` is quasi-Fuchsian, with quasiconformal constant `(ε̂ + |τ|)/(ε̂ − |τ|)`, from §3.8 in place of
their Theorem 3.4) and Theorem 3.3 (for `|τ|` small, every Möbius map preserving the limit set of
`G(τ, 1)` preserves the set of bending lines). Route: theirs, with the local-to-global item of §0.5
in place of their Lemma 3.2's direct argument where convenient, and §0.3 for the convex hull
boundary in Lemma 3.3, from which Theorem 3.3 follows.

*Needs:* §§0.3, 0.5, 1.3, 3.8, 8.1.

**Checks.**

- Bending by `θ_C = 0` returns the unbent family, and Theorem 3.2 reduces to §3.8.
- The bound `|θ| < 3π/4` is needed: bending by `π` folds a plane onto itself and the group is not
  discrete-faithful in general.

### 8.4 Maximal surface subgroups

Prove Kahn–Markovic, *Counting essential surfaces*, Lemma 4.1 (a rejoining of a covering surface
descends to a rejoining of the covered one, the rejoined surfaces still covering) and
Theorems 4.1 and 4.2: the surface subgroup `G_n = ρ_n(π₁S_n)` obtained by amalgamating two primitive
degree-`n` covers of two good surfaces along degree-`k` lifts of a common good curve and bending by
`π/2` there is a maximal surface subgroup of `Γ`. Also prove, from §0.6 (quasi-Fuchsian surface
subgroups of `Γ` are quasiconvex, `Γ` being cocompact, and the commensurator of an infinite
quasiconvex subgroup is the stabilizer of its limit set and contains it with finite index): if
`H₁, H₂` are maximal quasi-Fuchsian surface subgroups and `γH₁γ⁻¹` is commensurable with `H₂` for
some `γ ∈ Γ`, then `γH₁γ⁻¹ = H₂`, so maximal ones that are not conjugate in `Γ` are inequivalent in
the sense of §8.5. It suffices to take `γ = 1`, a conjugate of a maximal subgroup being maximal:
commensurable quasi-Fuchsian subgroups `H₁, H₂` have the same limit set `Λ` and both lie in its
side-preserving stabilizer `Stab₀(Λ) ≤ Γ`, which contains each with finite index and acts freely and
cocompactly on one component of `Ω(H₁)`, so is a closed orientable surface group; maximality gives
`H₁ = Stab₀(Λ) = H₂`.

*Needs:* §§0.4, 0.6, 8.3.

**Checks.**

- The genus of `S_n`: two degree-`n` covers of genus-`g₀` surfaces each have `χ = n(2 − 2g₀)`;
  cutting each along one curve and regluing gives `χ = 2n(2 − 2g₀)`, genus `g_n = 2n(g₀ − 1) + 1`.
  The counting paper writes `g_n = n(2g₀ − 1)`. The lower bound of §8.5 uses the slope exactly:
  `(n!)^{4g₀ − 4}` pairs of covers beat `(c g_n)^{2g_n}` only if `g_n ≤ 2(g₀ − 1)n + O(1)`, which
  the corrected genus satisfies and `n(2g₀ − 1)` does not.

### 8.5 The lower bounds and the count

Prove Kahn–Markovic, *Counting essential surfaces*, Theorem 1.1 in the form of
`surfaceSubgroup_count`: there are `c₁, c₂ > 0` such that for large `g`, both class counts are
finite and `(c₁g)^{2g} ≤ s₁(M, g) ≤ s₂(M, g) ≤ (c₂g)^{2g}`, where `s₁(M, g)` counts surface
subgroups of genus between `2` and `g` up to the equivalence generated by conjugacy in `Γ` and
commensurability (`CommensurabilityClasses`). Kahn–Markovic define `s₁` as the number of surface
subgroups modulo commensurability; read literally that number is infinite, since a quasi-Fuchsian
surface subgroup `H` has infinitely many conjugates `γHγ⁻¹` with distinct limit sets, pairwise
non-commensurable; their claim `s₁ ≤ s₂` shows that conjugacy is intended. Route:

- `s₁ ≤ s₂`: conjugate subgroups are equivalent, so the class map is onto;
- the lower bound for `s₁`: their §4.2 with the subgroup count of Müller and Puchta (*Character
  theory of symmetric groups and subgroup growth of surface groups*): the number of subgroups of
  index `n` in a surface group of genus `g₀` is `~ 2n(n!)^{2g₀−2}`, almost all of them maximal. The
  counting paper prints the number of maximal degree-`n` covers as `(n!)^{g₀−2}(1 + o(1))` (their
  Theorem 4.3); that exponent is too small for the bound, and the Müller–Puchta exponent `2g₀ − 2`
  is the one that gives `(n!)^{4g₀−4} ≥ (c g_n)^{2g_n}` pairs of covers. By §8.4 the resulting
  subgroups are maximal and pairwise inequivalent once the map from pairs of covers to subgroups is
  shown to be at most `C^n`-to-one, which holds because `G_n` determines its bending lines (§8.3,
  Theorem 3.3) and so the two halves up to the choices of lifts;
- an independent lower bound for `s₂` alone, proved here: let `G = Stab₀(Λ(H))` for the subgroup `H`
  of §5.4, a closed orientable surface group of some genus `g₀` as in §8.4, of index at most `2` in
  the full stabilizer `Stab(Λ(H)) ≤ Γ`. An element of `Γ` conjugating one subgroup of index `n` in
  `G` to another stabilizes `Λ(G)`, so lies in `Stab(Λ(H))`; hence each conjugacy class in `Γ` of
  such subgroups contains at most `2` conjugacy classes in `G`, each of at most `n` subgroups, and
  `s₂(M, 1 + n(g₀ − 1)) ≥ a_n(G)/(2n)`, with `a_n(G) ≥ c(n!)^{2g₀−2}` (Müller–Puchta), which is at
  least `(c₁g)^{2g}` at `g = 1 + n(g₀ − 1)`, and `s₂` is monotone in `g`.

*Needs:* §§0.6, 5.4, 8.2, 8.4.

**Checks.**

- `(n!)^{2g₀−2} = (n/e)^{2(g − 1)} e^{O(g₀ log n)}` at `g − 1 = n(g₀ − 1)`, and
  `(n/e)^{2(g−1)} = ((g − 1)/(e(g₀ − 1)))^{2(g−1)}`, which beats `(c₁g)^{2g}` for
  `c₁ < 1/(e(g₀ − 1))` and `g` large.
- Finiteness is part of the statement: Mathlib's `Nat.card` of an infinite type is `0`, which would
  make the upper bound vacuous.

### Dependencies

Layer 8 uses Layers 1, 3 and 5 and §§0.3, 0.4, 0.5, 0.6 and 0.11.

## Layer 9: good pants homology on closed surfaces

Throughout, `S = ℍ²/G` is a closed hyperbolic surface, and good curves and good pants are those of
Kahn–Markovic's Ehrenpreis paper, §2.3: closed geodesics with half-length in `[R − ε, R + ε]` and
immersed pants whose cuffs are good. On a surface `N¹(√γ)` has two components, `N¹_±(√γ)`, each a
circle of length `hl(γ)` (their §2.3), and the pants on the two sides of `γ` must be balanced.

### 9.1 Good pants on a surface

Define Θ-graphs and the essential immersed pants they generate, third connections, and the measures
and the operator `∂̂ : M(Π) → M(N¹(√Γ))` (their §§2.4, 3.1), and `δ`-equivalence on each side (their
Definitions 2.1 and 2.2, §5.1's notion on each component). Their Lemma 3.1, the Connection Lemma
(for every `ε` there is `L₀` such that for `L > L₀` and unit vectors `(p, u), (q, v)` of `S` the
geodesic segments from `p` to `q` of length within `ε` of `L` leaving in direction within `ε` of `u`
and arriving within `ε` of `v` number at least `e^{L − L₀}`),
is the Connection Lemma of §0.9 and is not proved again here. Prove their Lemma
3.2: `|Π_{ε,R}(γ)| ≍ R e^R` for `γ ∈ Γ_{ε,R}`, and the remark after it, the same order for the pants
with cuff `γ` whose other two cuffs lie in `Γ_{ε/M,R}`.

*Needs:* §§0.9, 1.2, 5.1.

**Checks.**

- The total mass of `∂̂μ` is three times that of `μ` for `μ ≥ 0`.

### 9.2 The equidistribution theorem

Prove their Theorem 3.1: for `R` large the counting measure `μ` on `Π_{ε,R}` has
`μ(Π_{ε,R}) ≍ e^{3R}`, and for every good `γ`, `∂̂_± μ(γ)` is `Ce^{−qR}`-equivalent to
`K_γ^± λ_±(γ)` with `|K_γ^+/K_γ^− − 1| < Ce^{−qR}` and `K_γ^± ≍ R e^R`. Route: their §3.3 through
the function `h` of §4.2 in dimension `2` and their Theorem 3.2, which is the count of
orthogeodesics between short arcs of §0.9.

*Needs:* §§0.9, 0.10, 4.2, 9.1.

### 9.3 Inefficiency

Write `·A·` for the geodesic loop at a base point `∗ ∈ S` in the class `A ∈ π₁(S, ∗)`, `[A]` for the
closed geodesic freely homotopic to it, and `·A₁ · A₂ ⋯ · A_n·` and `[·A₁ ⋯ A_n·]` for the
concatenated piecewise geodesic arc and closed curve (their §6.1). Prove their §4:

- *inefficiency* (Definitions 4.1 and 4.2): for a piecewise geodesic arc `α`, `I(α) = l(α) − l(γ)`
  with `γ` the geodesic arc homotopic to it rel endpoints, and for a closed curve the same with `γ`
  the closed geodesic freely homotopic to it; monotonicity `I(αβγ) ≥ I(β)`; the inefficiency `I(θ)`
  of a bending angle `θ ∈ [0, π)`, the limit of the inefficiencies of the bent piecewise geodesics
  made of two long segments with bending (exterior) angle `θ`, which exists by the cosine law and
  equals `−log((1 + cos θ)/2)`;
- Lemma 4.1: the arc lies within `I(α)/2 + log 2` of its geodesic; Lemma 4.6: a closed curve of
  length at least a universal `L₀` lies within `I(α)/2 + 1` of its geodesic;
- Lemma 4.2 (New Angle Lemma): for `δ, Δ > 0` there is `L` such that if `αβ` has `β` geodesic of
  length greater than `L` and `I(αβ) ≤ Δ`, the geodesic with the same endpoints makes angle at most
  `δ` with `β`;
- Lemma 4.3: for three geodesic arcs with bending angles `θ₁, θ₂ < π/2`,
  `I(αβγ) ≤ log sec θ₁ + log sec θ₂`;
- the Long Segment Lemmas (their §4.3 and Lemma 4.7): for geodesic `α, β` longer than `L(δ, Δ)` with
  `I(αβ) ≤ Δ`, `I(αβ) < I(θ) < I(αβ) + δ` for the angle `θ` between them (Lemma 4.4);
  `I(αβ) + I(βγ) − I(αβγ) → 0` uniformly as `l(β) → ∞` with `I(αβ) + I(βγ)` bounded (Lemma 4.5); and
  `|I([αβ]) − I(βαβ)| → 0` as `l(β) → ∞` with `I(βαβ)` bounded (Lemma 4.7, whose proof the source
  leaves to the reader, to be written as for Lemma 4.5);
- the Sum of Inefficiencies Lemmas (Lemmas 4.8 and 4.9): for `ε, Δ > 0` and `n` there is `L` such
  that a closed piecewise geodesic curve `α₁β₁α₂β₂ ⋯ α_nβ_n` (or with blocks `β_{i1} ⋯ β_{ij_i}`)
  with `I(α_iβ_iα_{i+1}) ≤ Δ` and `l(α_i) ≥ L` has inefficiency within `ε` of
  `Σ_i I(α_iβ_iα_{i+1})`.

*Needs:* §§1.2, 4.2.

**Checks.**

- The inefficiency vanishes exactly on geodesic arcs, and `I(0) = 0` for the bending angle `0`;
  `I(θ) → ∞` as `θ → π`, a path that turns back.
- Lemma 4.3 at `θ₁ = θ₂ = 0` gives `I = 0`, and the bound blows up as an angle tends to `π/2`, where
  the hypothesis stops.

### 9.4 The square lemmas and the flipping lemma

Say `s₀ = s₁` *in `Π_{Mε,R}` homology* for `s₀, s₁ ∈ ℝΓ_{ε,R}` if `s₁ − s₀ = ∂W` for some
`W ∈ ℝΠ_{Mε,R}` (their Definition 3.2). Prove their §§5–6:

- Lemmas 5.1 and 5.2: `E`-nearly homotopic geodesics, parametrized by arc length about their
  midpoints, are exponentially close in the middle (`d(a(t), b(t + t₀)) ≤ e^{|t| + E + 1 − l}` and
  the same for directions, `0 ≤ t₀ ≤ E`), and `ε`-nearly homotopic segments longer than `L` have
  endpoint directions within `ε(1 + ε₀(L))`, `ε₀(L) → 0`;
- the Preliminary Geometric Square Lemma (their Lemma 5.3) and the Geometric Square Lemma (their
  Lemma 5.4): for `E, ε > 0` there are `K₁, R₀` such that for oriented `C_{ij} ∈ Γ_{ε,R}`,
  `i, j ∈ {0, 1}`, with points `x^−_{ij} < x^+_{ij} < y^−_{ij} < y^+_{ij} < x^−_{ij} + l(C_{ij})`
  such that the segments `C_{ij}[x^−, x^+]` are pairwise `E`-nearly homotopic and likewise
  `C_{ij}[y^−, y^+]`, these segments are longer than `K₁`, `C_{0j}[x^−, y^+]` and `C_{1j}[x^−, y^+]`
  are `E`-nearly homotopic, and `C_{i0}[y^−, x^+ + l]` and `C_{i1}[y^−, x^+ + l]` are `E`-nearly
  homotopic, we have `Σ(−1)^{i+j} C_{ij} = 0` in `Π_{100ε,R}` homology for `R > R₀` (in `Π_{10ε,R}`
  homology under the extra length hypothesis of Lemma 5.3);
- the Algebraic Square Lemma (their Lemma 6.1): for `ε, Δ > 0` there are `K, R₀` such that if
  `A_i, B_i, U, V ∈ π₁(S, ∗)` satisfy `|l([A_iUB_jV]) − 2R| < 2ε`, `I([·A_i · U · B_j · V·]) < Δ`
  and `l(·U·), l(·V·) > K`, then `Σ_{ij}(−1)^{i+j}[A_iUB_jV] = 0` in `Π_{100ε,R}` homology, from the
  Geometric Square Lemma and Lemma 4.6;
- the Sum of Inefficiencies Lemma in algebraic notation and its block form (their Lemmas 6.2 and
  6.3), the statements of §9.3 for loops at `∗`;
- the Flipping Lemma (their Lemma 6.4): for `ε, Δ > 0` there is `L` such that if
  `I(·T · A · T̄·), I(·T̄ · B · T·) ≤ Δ` and `l(·T·) ≥ L` then
  `|I([·T · A · T̄ · B·]) − I([·T · Ā · T̄ · B·])| < ε` and so `|l([TAT̄B]) − l([TĀT̄B])| < ε`.

*Needs:* §9.3.

**Checks.**

- The alternating sum in the square lemmas vanishes trivially when `C_{00} = C_{01}` and
  `C_{10} = C_{11}`; the content is for four distinct curves.

### 9.5 Itemization, the XY theorem and the endgame

Prove, each with its randomization remark in the semirandom calculus of §6.3 (their Appendix 1,
Lemmas 10.1–10.3: the product map `G × G → G` and the projection to `Γ_{1,R}` are semirandom for the
measures there):

- their Lemma 7.1: for `ε, Δ` there is `L` such that if `I(·T · A · T̄·) ≤ Δ`, `l(·T·) ≥ L` and
  `2R − l(·A·) − 2l(·T·) ≥ L`, the set `FConn_{ε,R}(A, T)` of `B` with `[TAT̄B], [TĀT̄B] ∈ Γ_{ε,R}`
  and `I(·T̄ · B · T·) < 1` is nonempty, of size at least `exp(2R − l(·A·) − 2l(·T·) − Δ − L)`, and
  `[TAT̄B] − [TĀT̄B]` is the same in `Π_{100ε,R}` homology for all its members; `A_T` denotes half
  of it;
- the Two-part Itemization Lemma (their Lemma 7.2): `[TAT̄B] = A_T + B_{T̄}` in `Π_{200ε,R}`
  homology when `l(·T·), l(·A·), l(·B·) > L` and `I([·T · A · T̄ · B·]) ≤ Δ`;
- the ADCB Lemma (their Lemma 7.3): `[ATBT̄CTDT̄] = [ATDT̄CTBT̄]` in `Π_{200ε,R}` homology under
  length and inefficiency bounds, from the Algebraic Square Lemma; and the Four-part Itemization
  Lemma (their Lemma 7.4): `[AT̄BTCT̄DT] − [T̄D̄TC̄T̄B̄TĀ] = 2(A_{T̄} + B_T + C_{T̄} + D_T)`;
- the Rotation Lemmas (their Lemmas 8.1 and 8.2): `Σ_{i=0}^{2} (R_iR̄_{i+1})_T = 0` in `Π_{300ε,R}`
  homology when `I(·T · R_i · R̄_{i+1} · T̄·) < Δ` and `l(·T·) ≥ K(ε, Δ)`; and the XY Theorem (their
  Theorem 8.1): `(XY)_T = X_T + Y_T` in `Π_{300ε,R}` homology when
  `I(·T · X · Y · T̄·), I(·T · X · T̄·), I(·T · Y · T̄·) < Δ` and `l(·T·) ≥ K(ε, Δ)`;
- the endgame (their §9): the Good Direction Lemma 9.1 (for a finite `W ⊆ π₁(S, ∗)` there is `Δ`
  such that for every `L` some `T` with `l(·T·) > L` has `I(·T · X · T̄·) < Δ` for all `X ∈ W`),
  their Theorem 9.1 (`X_T = (q(X))_T` for the words `X` of length at most `l` in standard
  generators, `q` the abelianization written in the generators), Lemma 9.2 (every `γ ∈ Γ_{ε,R}` is
  `(X₀)_T + (X₁)_T` in `Π_{300ε,R}` homology with `|l(·X_i·) − (R + 2L − log 4)| < 1/2` and
  controlled angles), Lemma 9.3 (splitting `X = X₀X₁` with halves of about half the length), and
  Theorem 9.2 (`γ = Σ a_i (g_i)_T` in `Π_{300ε,R}` homology with `a_i ∈ ℚ`, for a `T` depending only
  on `ε` and `S`).

Conclude their Theorems 3.3 and 3.4: there are `h₁, …, h_{2g} ∈ ℚΓ_{ε,R}` forming a basis of
`H₁(S; ℚ)` and `φ : Γ_{ε,R} → ℚΠ_{300ε,R}` with `∂φ(γ) − γ ∈ ℤ{h_i}` and
`Σ_γ |φ(γ)(Π)| < P(R) e^{−R}` for every pants `Π`, `P` a polynomial depending on `S` and `ε`.

*Needs:* §§0.9, 6.3, 9.4.

**Checks.**

- If `γ = 0` in `H₁(S; ℚ)` then `γ = 0` in `Π_{300ε,R}` homology, by Theorem 3.3 and the linear
  independence of the `h_i`.

### 9.6 Good correction

Prove their Lemma 3.3 (each good curve is homologous in good pants homology to a sum of curves in
`Γ_{ε/M,R}`, with bounded weights), Theorem 3.5 (`φ` with values in `ℚΠ_{ε,R}`), Lemma 3.4 and
Theorem 2.3: for `R` large there is a measure `μ` on `Π_{ε,R}` such that for every good `γ` with
`∂̂μ(γ) ≠ 0`, `∂̂μ(γ)` is `P(R)e^{−qR}`-equivalent to `K_γ λ(γ)`. Route (their §3.4): correct the
counting measure `μ₀` of §9.2 by `X = φ_new(−∂μ₀)`, which is small since
`‖X‖_∞ ≤ P(R)e^{−R} ‖∂μ₀‖_∞` and `∂μ₀` is exponentially small relative to `μ₀`.

*Needs:* §§9.2, 9.5.

**Checks.**

- A single good curve `γ` with `∂X = γ` forces `‖X‖_∞ ≥ 1/(R e^R)`, so the bound `P(R)e^{−R}` is
  sharp up to the polynomial (their §3.4).

### Dependencies

Layer 9 uses Layers 1, 4, 5 and 6 and §§0.9 and 0.10.

## Layer 10: the Ehrenpreis conjecture

### 10.1 Good panted covers

Prove Kahn–Markovic's Ehrenpreis paper, Theorem 2.2: for every `ε > 0` and `R` large, `S` has a
finite cover `S₁` with a pants decomposition whose reduced Fenchel–Nielsen coordinates satisfy
`|hl(C) − R| < ε` and `|s(C) − 1| < ε/R`. Route (their §2.2 and the outline after Theorem 2.3):
clear denominators in the measure of §9.6, match the feet by Kahn–Markovic, Theorem 3.2 (§5.1), on
each side of each curve with the shift `1`, and glue; the result is a good assembly in the sense of
§2.4 with target `G ≤ PSL(2, ℝ)`, so by §3.7 its representation `ρ` is injective with quasi-Fuchsian
image `H ≤ G`. Proved here: `Λ(H)` is a Jordan curve contained in `Λ(G) = ℝ̂`, hence equal to it;
`H` is convex cocompact (§3.6), so undistorted in the hyperbolic group `G` and quasiconvex
(CoarseGeometryOfGroupsDictionary §4.2); a quasiconvex `H ≤ G` with `ΛH = ΛG` has finite index
(§0.6, the commensurator item with `L = G`), so `H = π₁S₁` for a finite cover `S₁ → S`.
TeichmullerGeometry §5.2 realizes the isomorphism `ρ` by a diffeomorphism from the glued surface to
`S₁`, carrying the pants decomposition to disjoint simple closed curves of `S₁`, whose reduced
Fenchel–Nielsen coordinates are those of the glued surface.

*Needs:* §§0.6, 3.6, 3.7, 5.1, 9.6; CoarseGeometryOfGroupsDictionary §4.2; TeichmullerGeometry §5.2.

### 10.2 Perfect surfaces and the model orbifold

Prove: for `ε < ε₀` and `R > R₀`, a surface whose reduced coordinates satisfy the bounds of §10.1 is
`(1 + K₀ε)`-quasiconformally equivalent, respecting markings, to the perfect surface with the same
pants decomposition (§3.8 in real form; Kahn–Markovic's Ehrenpreis paper, Theorem 2.1), and every
perfect surface is a finite cover of `Orb(R)` (§1.5).

*Needs:* §§1.5, 3.8.

### 10.3 The Ehrenpreis conjecture

Prove Kahn–Markovic's Ehrenpreis paper, Theorem 1.1, for `Orb(R) = ℍ²/Γ_R` as defined in §1.5: for
every closed hyperbolic Riemann surface `S` and `K > 1` there is `R₀` such that for every `R > R₀`
there are finite covers `S₁` of `S` and `O₁` of `Orb(R)` and a `K`-quasiconformal map `S₁ → O₁`
(§§10.1, 10.2). Kahn–Markovic state it for the quotient of one perfect genus-two surface by its
automorphism group, which is not shown to be covered by every perfect surface; with `Γ_R` that
covering is §1.5, and the corollary below is unaffected. Deduce Corollary 1.1, the Ehrenpreis
conjecture: for closed Riemann surfaces `S, T` of genus at least `2` and `K > 1` there are finite
covers `S₂, T₂` and a `K`-quasiconformal map `S₂ → T₂`. Route: apply Theorem 1.1 to `S` and `T` with
`√K` and one `R`; two finite orbifold covers `O₁, O′₁` of `Orb(R)` correspond to finite-index
subgroups of `Γ_R` whose intersection gives a common finite cover `O₂`, and the covers of `S₁` and
`T₁` induced by `O₂` are joined by a `K`-quasiconformal map through `O₂`. Lean: `ehrenpreis`, in
uniformized form (TeichmullerGeometry §4.5): for torsion-free cofinite Fuchsian groups
`G₁, G₂ ≤ PSL(2, ℝ)` without parabolic elements, subgroups `H_i ≤ G_i` of finite index, an
isomorphism `φ : H₁ ≅ H₂` and a `K`-quasiconformal homeomorphism `f` of the upper half-plane with
`f ∘ h = φ(h) ∘ f` for `h ∈ H₁`, `f` being a bijection of the upper half-plane that is
`K`-quasiregular there (Tau Ceti's `TauCeti.IsQuasiregularOn`).

*Needs:* §§10.1, 10.2; TeichmullerGeometry §§4.5, 7.4.

**Checks.**

- `S₂` and `T₂` are homeomorphic, so of equal genus, while their degrees over `S` and `T` are in the
  ratio `|χ(T)| : |χ(S)|`.
- `K = 1` is false in general: two surfaces with non-commensurable Fuchsian groups have no isometric
  finite covers, which is why the statement is for every `K > 1`.

### Dependencies

Layer 10 uses Layers 1, 3, 5 and 9, §0.6, CoarseGeometryOfGroupsDictionary §4.2, and
TeichmullerGeometry §§4.5, 5.2 and 7.4.

## Layer 11: cusped quasi-Fuchsian surfaces and peripheral walls

Throughout, `Γ` is a torsion-free lattice with parabolic elements and `M = ℍ³/Γ`. The route is that
of Cooper–Futer §§2–4 in the form of their Remarks 4.10–4.12, which use only the closed surface
subgroup theorem with ubiquity, the soft geometric convergence of Dehn fillings and no subgroup
separability; the layer proves the weak form of their Theorem 1.5 with one slope (one surface for
each slope), which is what the peripheral hypothesis of the relative cubulation needs, and not their
Theorems 1.1 and 1.2. Hyperbolic manifolds here may have boundary and need not be complete
(Cooper–Futer §2.1).

### 11.1 Convex hyperbolic manifolds, thickenings and convexity

A connected hyperbolic 3-manifold `Y`, possibly with boundary and incomplete, is *convex* if any two
points of its universal cover are joined by a geodesic. Prove:

- Cooper–Futer, Lemma 2.1: the developing map of a convex `Y` is an isometric embedding of its
  universal cover onto a convex subset of `ℍ³`, so `Y` is a submanifold of the complete `ℍ³/π₁Y`,
  unique up to isometry, and every local isometry from a convex `Y` to a hyperbolic manifold is
  `π₁`-injective; the convex core of `Y` is `CH(Λ(π₁Y))/π₁Y ⊆ Y` (§0.3);
- *thickenings* (Cooper–Futer §2.3): for convex `Y` and `r > 0`, `Th_r(Y) = N_r(Ỹ)/π₁Y` inside
  `ℍ³/π₁Y`, a convex thickening, and `Th_∞(Y) = ℍ³/π₁Y`; `κ`-convexity of a surface in the barrier
  sense; Cooper–Futer, Lemma 2.4: there is a continuous increasing `κ : ℝ₊ → (0, 1)` such that
  `∂Th_r(X)` is `κ(r)`-convex for every closed convex `X ⊆ ℍ³`, from the equidistant surfaces of
  planes;
- *local convexity is convexity*: a closed connected subset of `ℍ³` whose boundary is locally convex
  is convex (Tietze–Nakajima), so a connected hyperbolic manifold with locally convex boundary whose
  developing map is injective on its universal cover, in particular a submanifold of a complete
  hyperbolic manifold bounded by locally convex surfaces, is convex;
- *perturbation of convexity*: for `κ > 0` there is `η > 0` such that if two Riemannian metrics on a
  manifold are `η`-close in `C²` on a compact set, a surface there that is `κ`-convex for one is
  `κ/2`-convex for the other (extrinsic curvature depends continuously on the `2`-jet of the
  metric).

*Needs:* §§0.2, 0.3; GeometricTopology §7.1.

**Checks.**

- A closed ball of `ℍ³` and the `r`-neighbourhood of a geodesic are convex; the complement of an
  open ball is not, and its boundary sphere is convex from the wrong side.
- `κ(r) → 0` as `r → 0` (the equidistant surface tends to the plane, curvature `0`) and `κ(r) → 1`
  as `r → ∞` (it tends to a horosphere).

### 11.2 The combination theorem

Prove Cooper–Futer, Theorem 2.5 (*asymmetric combination theorem*): for every `ε > 0` there is
`R = R(ε) > 8` such that if `Y = Y₀ ∪ ⋯ ∪ Y_m ⊇ M = M₀ ∪ ⋯ ∪ M_m` are connected hyperbolic
3-manifolds, each `M_i` and `Y_i` convex with `Y_i` a thickening of `M_i` containing `Th₈(M_i)`,
`Y_i ∩ Y_j = ∅` unless `i = j` or one of them is `0`, and every component of `Y_i ∩ Y_j` contains a
point of `M_i ∩ M_j`, then `M` has a convex hull and `CH(M) ⊆ N_ε(M₀; Y) ∪ N_R(M₁ ∪ ⋯ ∪ M_m; Y)`.
Route: Cooper–Futer's, with Lemma 2.6 (for a triangle `abc` of `ℍ³`,
`[a, c] ⊆ N_{R̂}([a, b]) ∪ N_{ε/4}([b, c])` with `R̂ = π/sinh(ε/4) + ε/2`, by comparing areas of a
rounded rectangle and the triangle, and the quadrilateral form) and Carathéodory's theorem (§0.3),
from the case `CH(M) ⊆ Th₈(M₀) ∪ ⋯ ∪ Th₈(M_m)`, which is Baker–Cooper's convex combination theorem
(*Finite-volume hyperbolic 3-manifolds contain immersed quasi-Fuchsian surfaces*, Theorem 1.3, whose
proof combines a thin-triangles lemma with Theorem 2.9 of their *A combination theorem for convex
hyperbolic manifolds, with applications to surfaces in 3-manifolds*), proved here by Baker–Cooper's
route: thin triangles in `ℍ³` show that geodesics between points of `M` stay in the `8`-thickenings,
so the union of the thickenings, glued abstractly, is a hyperbolic manifold containing the hull. The
manifolds are abstract: `Y` is glued from the `Y_i` along the intersections and need not lie in a
given complete manifold; by §11.1 its convex hull embeds in `ℍ³/π₁(M)`.

*Needs:* §§0.3, 11.1.

**Checks.**

- For `m = 0` the statement is `CH(M₀) ⊆ N_ε(M₀)`, true since `M₀` is convex.
- For `M₀` and `M₁` the closed `0.01`-neighbourhoods of a plane of `ℍ³` and of a geodesic crossing
  it orthogonally at `y`, with `Y_i = Th₈(M_i)`, the hypotheses hold (`Y₀ ∩ Y₁` is connected and
  contains `y`), and the conclusion says that the hull of `M₀ ∪ M₁` is `ε`-close to `M₀` outside the
  `R`-neighbourhood of `M₁`: a geodesic segment from a point of `M₁` to a point of the plane far
  from `y` fellow-travels `[·, y] ∪ [y, ·]` by thin triangles and approaches the plane exponentially
  once it is far from `M₁`.

### 11.3 Thin quasi-Fuchsian manifolds and geodesics crossing them

For a quasi-Fuchsian group `H` (§0.2) let `Q(H)` be its convex core, or a small closed convex
neighbourhood of it when `H` is Fuchsian; when `H` has no parabolics it is a compact convex manifold
`S × [−1, 1]` with boundary `∂₋Q ⊔ ∂₊Q`, and its *thickness* is
`t(Q) = max{d(x₋, ∂₊Q), d(x₊, ∂₋Q) : x_± ∈ ∂_±Q}` (Cooper–Futer §3.1). The same definitions apply to
any compact convex `Q` with `π₁Q = H` containing the convex core. Frames are elements of
`PSL(2, ℂ)`, the frame `u` having base point `u · j`, `j = (0, 1) ∈ ℍ³`. Prove (proved here):

- *thinness from localization* (in place of Cooper–Futer, Lemma 3.2): for all `τ, D > 0` there is
  `δ > 0` such that if every point of `CH(Λ(H))` lies within `D` of the base point of a frame `u`
  with `u⁻¹Λ(H)` contained in the chordal `δ`-neighbourhood `A_δ` of `ℝ̂` and separating the two
  components of `Ĉ ∖ A_δ`, then `t(Q(H)) < τ` (for Fuchsian `H` with `Q(H)` the closed
  `τ/3`-neighbourhood of the plane). Route: for such a frame, normalized to `u = 1`, `Ĉ ∖ A_δ`
  contains two closed round discs `N₊ ⊆ {Im > 0}` and `N₋ ⊆ {Im < 0}`, one in each component, that
  tend to the two half-planes as `δ → 0`; `CH(Λ(H))` lies between the two planes over `∂N_±` (§0.3),
  and inside the ball `B(j, D + 1)` these planes lie within `σ(δ, D)` of the vertical plane `ℍ²`
  over `ℝ̂`, with `σ(δ, D) → 0` as `δ → 0`. For `x₋ ∈ ∂₋Q` within `D` of `j`, the geodesic through
  `x₋` orthogonal to `ℍ²` meets `CH(Λ(H))` in a segment of length at most `2σ`; its two ends tend to
  points of `N₊` and `N₋`, which lie in different components of `Ω(H)` by the separation hypothesis
  (without it, a Jordan curve inessential in the annulus `A_δ` would leave them in one component),
  so the two complementary rays lie in the two different components of `ℍ³ ∖ CH(Λ(H))`, and the
  endpoints of the segment lie on `∂₋` and on `∂₊`. Hence `t(Q) ≤ 2σ(δ, D) < τ` for `δ` small;
- *the hypothesis for good surface groups*: there is a universal `D` such that for every `δ > 0`
  there are `ε, R₀` such that for `R > R₀` the group `H = ρ(π₁S)` of every `(R, ε)`-good
  representation of §3.7 satisfies the hypothesis of the first item. Route: let `Â`, `e` and `ê` be
  as in §3.5, with `e` a `K`-quasi-isometric embedding from the `a`-dense set `∂_F Â ⊆ F(ℍ²)` and
  `K` universal (Theorem A.19 there with `A = a`). Every point of `CH(Λ(H))` lies within a universal
  `c₀` of a geodesic `[ê ξ, ê ξ′]`, `ξ, ξ′ ∈ ℝ̂`, since `Λ(H) = ê(ℝ̂)` and points of an ideal
  tetrahedron lie within `c₀` of one of its edges (Carathéodory, §0.3). The frames of `∂_F Â` within
  `a` of the geodesic `[ξ, ξ′]` of `ℍ²`, in order along it, map under `e` to a `K′`-quasi-geodesic
  with endpoints `ê ξ, ê ξ′` (Theorem A.21 there), which lies at Hausdorff distance at most `M(K′)`
  from `[ê ξ, ê ξ′]` (Morse lemma, §0.5). So every point of the hull lies within `D = c₀ + M(K′)` of
  the base point of some `e(u)`, `u ∈ ∂_F Â`, and §3.9 gives the localization at `e(u)` for `ε`
  small and `R` large, with `e(u)⁻¹Λ(H)` homotopic to `ℝ̂` within `A_δ`, so separating the two
  components of `Ĉ ∖ A_δ` (a curve that does not separate them lies in a simply connected part of
  `A_δ` and is null-homotopic there);
- Cooper–Futer, Lemma 3.3 (*nice product structures*; the source leaves the details to the reader):
  there is `τ > 0` such that every compact convex quasi-Fuchsian `Q` without parabolics and with
  `t(Q) < τ` has a *nice product structure*, a homeomorphism `S × [−1, 1] → Q` whose *vertical arcs*
  `{x} × [−1, 1]` have length and geodesic curvature at most `0.01` and meet `∂Q` almost
  orthogonally (unit tangent vectors with inner product less than `0.01`). Route, with `s = 0.003`:
  1. *Flatness.* Lift to `Q̃ ⊆ ℍ³`, whose complement has two components `O₋` and `O₊` bounded by the
     lifts `∂₋Q̃` and `∂₊Q̃`. For `w ∈ ∂₋Q̃` let `P_w` be a supporting plane at `w`, `x ∈ ∂₊Q̃` a
     point with `d(w, x) < τ` and `P_x` a supporting plane at `x`. The open half-space beyond `P_w`
     is connected, misses `Q̃` and has `w` in its closure, so it lies in `O₋`; likewise the one
     beyond `P_x` lies in `O₊`. These half-spaces are therefore disjoint, so `P_w ∩ P_x = ∅` and
     `Q̃` lies in the region between the two planes. Two disjoint planes through points at distance
     less than `τ` make an angle at most `θ(τ) = Cτ/s` on `B(w, 2s)`, since otherwise they would
     meet within distance `s` of `w`, and the region between them meets `B(w, 2s)` within `Cτ` of
     `P_w`. A supporting plane at a point `y ∈ ∂₋Q̃ ∩ B(w, s)` is disjoint from `P_x` by the same
     argument and passes within `Cτ` of it, so it makes angle at most `2θ(τ)` with `P_w`; the same
     holds on `∂₊Q̃`.
  2. *Local fields.* Cover `Q` by finitely many balls `B_i` of radius `0.001` centred on `Q` with
     overlap multiplicity at most a universal `m`, and choose a partition of unity `φ_i` subordinate
     to the doubled balls with `|∇φ_i| ≤ C/0.001`. On `2B_i` let `X_i` be the unit normal field of
     the plane `P_i` of the first step at a point of `∂₋Q` nearest the centre, oriented towards
     `∂₊`; its integral curves are the geodesics orthogonal to `P_i`. Where `2B_i` and `2B_j` meet,
     `P_i` and `P_j` are within angle `4θ` and Hausdorff distance `Cτ` on `B(·, 2s)`, so
     `|X_i − X_j| ≤ C(θ + τ)` there.
  3. *Averaging.* Let `X = Σ φ_i X_i / |Σ φ_i X_i|`. It is within angle `C(θ + τ)` of every `X_i` on
     the support, hence makes an angle at most `C(θ + τ)` with the normals of all supporting planes
     of `∂Q`, so it is transverse to `∂Q`, points into `Q` along `∂₋Q` and out along `∂₊Q`. Its
     integral curves have geodesic curvature
     `|∇_X X| ≤ Σ |Xφ_i| |X_i − X| + Σ φ_i |∇_X X_i| ≤ C(θ + τ)/0.001 + C(θ + τ)`, using
     `Σ Xφ_i = 0` and `∇_{X_i} X_i = 0`.
  4. *Product.* The integral curve from `x ∈ ∂₋Q` stays in the slab of width `Cτ` about `P_i` while
     it is in `B_i` and is nearly orthogonal to it, so it leaves `Q` through `∂₊Q` after length at
     most `Cτ`; backwards, every point of `Q` flows to `∂₋Q`. Sending `(x, t)` to the point of the
     integral curve from `x` at the fraction `(t + 1)/2` of its length in `Q` is a homeomorphism
     `∂₋Q × [−1, 1] → Q` (continuity of the exit time by transversality). For `τ` small its vertical
     arcs have length at most `Cτ ≤ 0.01`, curvature at most `0.01` after the reparametrization
     (which only rescales speed), and meet `∂Q` at angles within `C(θ + τ) < 0.01` of orthogonal;
- Cooper–Futer, Lemma 3.4: a geodesic with a *fat collar* (paths of length at most `0.01` from it to
  itself are homotopic into it) meets a `Q` with a nice product structure in a compact *unknotted*
  arc or circle (properly isotopic to a vertical arc or into `∂Q`); route: theirs, from the niceness
  and the fat collar;
- Cooper–Futer, Definition 3.5 and Lemma 3.6: for a geodesic `δ` with a fat collar in the complete
  `ℍ³/H`, `δ ∩ Q` is empty or connected, and `δ` is *skirting*, *meridional* or *longitudinal*
  according as the endpoints of a lift `δ̃` lie in one component of `Ω(H)`, in different components,
  or in `Λ(H)`; the type does not depend on the choice of `Q`.

*Needs:* §§0.2, 0.3, 0.5, 3.5, 3.7, 3.9.

**Checks.**

- For a Fuchsian `H` with `Λ(H) = ℝ̂`, the geodesic from `−i` to `i` is meridional, the axis of an
  element of `H` is longitudinal, and the geodesic from `i` to `2i` is skirting.
- The hypothesis of the first item fails at every frame rotated by `π/2` about its first vector,
  which sees `Λ(H)` near `iℝ̂`; this is why it asks for one good frame near each point rather than
  for all frames there.
- A thick quasi-Fuchsian core can knot geodesics: the fat-collar and thinness hypotheses are both
  used in Lemma 3.4.

### 11.4 Quasi-Fuchsian groups from type-preserving surface groups

Prove (proved here):

- *type-preserving surface groups*: let `G ≤ PSL(2, ℝ)` be a torsion-free Fuchsian group of finite
  covolume and `ρ : G → PSL(2, ℂ)` an injective homomorphism with discrete geometrically finite
  image such that `ρ(g)` is parabolic iff `g` is (*type-preserving*). Then `ρ(G)` is quasi-Fuchsian
  and `ρ` is induced by an equivariant homeomorphism `ℝ̂ → Λ(ρG)`. Route: `ρ` carries the maximal
  parabolic subgroups of `G` bijectively to those of `ρ(G)`, so `G` acting on `ℝ̂` and, through `ρ`,
  on `Λ(ρG)` gives two non-elementary geometrically finite convergence actions with the same maximal
  parabolic subgroups (§0.4, `G` being a finitely generated Fuchsian group, and `ρ(G)`
  non-elementary as it is not virtually abelian), which are equivariantly homeomorphic (§0.6,
  uniqueness of the boundary); the orientation argument of §3.6 then shows that each element
  preserves the two complementary discs;
- Cooper–Futer, Theorem 2.2, with the hypothesis its route here uses: let `Y` be a convex hyperbolic
  3-manifold of finite volume with nonempty boundary such that `Th₁(Y)` has finite volume, and
  `f : S → Y` an immersion of a finite-area hyperbolic surface with `f_*` injective and
  type-preserving. Then `f_*(π₁S)` is quasi-Fuchsian. The volume hypothesis holds when `∂Y` is
  compact, since `Th₁(Y) ∖ Y` then lies in the closed `1`-neighbourhood of `∂Y` in `ℍ³/π₁Y`, which
  is compact. Cooper–Futer assume only `∂Y ≠ ∅`; their proof goes through Thurston's covering
  theorem and tameness instead. Route: `Γ_Y = π₁Y` with `Y ⊆ ℍ³/Γ_Y` (§11.1); `Λ(Γ_Y) ≠ Ĉ`, for
  otherwise the convex core would be all of `ℍ³/Γ_Y` and lie in `Y`, which has boundary; `Γ_Y` is
  geometrically finite since `Th₁(Y)` contains the `1`-neighbourhood of the convex core and has
  finite volume (§0.4, (4)), and of infinite covolume (§0.4); so `f_*(π₁S)` is geometrically finite
  (§0.11, `Γ_Y` being torsion free as the fundamental group of the aspherical 3-manifold `Y`, whose
  universal cover is convex in `ℍ³`), and the first item applies.

*Needs:* §§0.2, 0.4, 0.6, 0.11, 3.6, 11.1.

**Checks.**

- The thrice-punctured sphere group `⟨z ↦ z + 2, z ↦ z/(2z + 1)⟩ ≤ PSL(2, ℤ) ≤ PSL(2, ℤ[i])`, with
  `ρ` the inclusion, is type-preserving and Fuchsian, and the equivariant homeomorphism is the
  identity of `ℝ̂`.
- Type preservation is needed: a closed-surface subgroup with an accidental parabolic, such as a
  geometrically finite group with a rank-one cusp at a non-peripheral curve, has a limit set that is
  not a Jordan curve.
- The boundary hypothesis is needed: for `Y = M` closed and fibred, the fibre group is injective and
  type-preserving but not quasi-Fuchsian.

### 11.5 Drilling a quasi-Fuchsian surface

Prove Cooper–Futer, Proposition 4.2, without its pancake clause: let `N` be a complete hyperbolic
3-manifold, `Q ⊆ N` a compact embedded quasi-Fuchsian submanifold with a nice product structure, `V`
a finite disjoint union of *fat tubes* (compact convex solid tori containing the
`0.01`-neighbourhood of their core geodesics), each meeting `Q` in one component and with `Q ∩ δ(V)`
empty or with a fat collar, and `Δ ⊆ N` a geodesic `1`-manifold with `Δ ∩ (Q ∪ V) = δ(V)`, the union
of the cores. Let `M′` be a complete hyperbolic manifold with a diffeomorphism `φ : M′ → N ∖ Δ`,
defined on all of `M′`, such that `Y = φ⁻¹((Q ∪ V) ∖ Δ)` is convex of finite volume with compact
boundary. Then `M′` contains an embedded surface whose components are quasi-Fuchsian with convex
cores in `Y`; each geodesic of `Δ` meridional in `Q` gives one cusp that is a meridian of it, each
longitudinal one two cusps that are longitudes, and skirting ones none. Route (Cooper–Futer §4.1),
in five steps, the irreducibility and the no-accidental-parabolics steps proved here:

1. *The surface.* Isotope the midsurface `S` of `Q` inside each `Q ∩ V` according to the type of the
   core (§11.3): off a skirting core, to cross a meridional core once transversely, to contain a
   longitudinal core (which lies in the vertical annulus `A(V)` through it). Let `F = S ∖ Δ`, and
   record the planar surfaces `Σ(V) ⊆ ∂Q ∩ V`: a disc separating the skirting arc from `S`; the two
   once-punctured discs `D_±(V) ∖ δ` cut from `∂_±Q` by a meridional tube; two parallel copies
   `A₀(V), A₁(V)` of the vertical annulus for a longitudinal tube. After shrinking `Q` and `V` to
   their sides of `Σ(V)`, `Y ∖ φ⁻¹(Σ(V))` is the disjoint union of the pieces `φ⁻¹(V ∖ δ)` and the
   piece `Q′ = φ⁻¹(Q ∖ (V ∪ Δ))`, and the nice product structure, in which the meridional arcs are
   vertical and the longitudinal annuli are vertical, makes `Q′` a product `S′ × [−1, 1]` with
   `S′ = S ∖ (V ∪ Δ)` a compact surface whose interior components are those of `F` up to a collar.
2. *Irreducibility.* Every complete hyperbolic 3-manifold `N` is irreducible: an embedded `2`-sphere
   `E ⊆ N` lifts to `ℍ³ ≅ ℝ³` and bounds a ball `B` there (Alexander's
   theorem, GeometricTopology §8.1); for a deck transformation `γ ≠ 1` the spheres `E` and `γE` are
   disjoint, so `γB` and `B` are disjoint or nested, and nesting `γ^{±1} B ⊆ B` would give `γ` a
   fixed point by Brouwer's theorem, against freeness; so `B` maps injectively to `N`. The same
   argument shows that a sphere in the convex `Y` bounds a ball in `Y`, the ball lying in the convex
   hull of its boundary sphere in the universal cover.
3. *Incompressibility* (their Claim 4.3). A compressing disc `D ⊆ M′` for a component of `F` along
   `α` gives, `S` being incompressible in `N`, a disc `D′ ⊆ S` with `∂D′ = α`, which contains no
   closed component of `Δ` (closed geodesics are essential) and so meets `Δ` transversely; the
   sphere `D ∪ D′` bounds a ball by the second step, so each component of `Δ`, which crosses it at
   most once, misses it, `D′ ⊆ F` and `α` is inessential in `F`.
4. *No accidental parabolics* (their Claim 4.4, without the annulus theorem). Let `α` be an
   essential loop of a component `F` that is parabolic in `M′`. `Y` is convex, so `π₁Y → π₁M′` is
   injective (§11.1) and `α` is parabolic in `π₁Y`. Every parabolic of `π₁Y` lies in the group of a
   rank-two cusp of `Y`, and these cusps are the ends of `Y` at the cores `δ(V)`: for `ε` small the
   compact `∂Y` lies in the `ε`-thick part of `ℍ³/π₁Y`, so `Y` contains every component of the
   `ε`-thin part that it meets, and a rank-one cusp component, which `Y` meets since it contains the
   convex core, has infinite volume. So `α` is freely homotopic in `Y` to a loop on the horotorus
   `T` about a core `δ(V)`, by a singular annulus `B : S¹ × [0, 1] → Y` with `B(S¹ × 0) = α ⊆ F ∖ V`
   and `B(S¹ × 1) ⊆ T` far in the cusp, transverse to `Σ(V)`. The preimage of `Σ(V)` consists of
   circles (`B` misses `∂Y ⊇ ∂Σ(V)`). An innermost circle inessential in the annulus maps to a loop
   that is null-homotopic in `Y`, hence in its component of `Σ(V)`, each such component being a disc
   or having core a meridian or a longitude, which is nontrivial in the cusp group `ℤ²` of `Y`;
   redefine `B` near the disc it bounds to remove it. The remaining circles are parallel to the core
   of the annulus and there is at least one, since `Σ(V)` separates `Q′ ∋ α` from `φ⁻¹(V ∖ δ) ⊇ T`.
   The circle `γ₁` nearest to `S¹ × 0` maps into a component of `Σ(V₁)`, for a tube `V₁` of `V`, by
   a loop freely homotopic to `α`, so not into a disc; the part of the annulus between `S¹ × 0` and
   `γ₁` maps into `Q′ = S′ × [−1, 1]`. If `V₁` is meridional, `B(γ₁)` is a power of the meridian
   loop of `D_±(V₁) ∖ δ(V₁)`, which in `Q′` is freely homotopic to the loop of `F` about the
   puncture at `δ(V₁)`; if `V₁` is longitudinal, `B(γ₁)` is a power of the core of `A_i(V₁)`, freely
   homotopic in `Q′` to a boundary loop of `S′` along `δ(V₁)`. In both cases `α` is freely homotopic
   in the product `S′ × [−1, 1]` to a power of a peripheral loop of `F`, hence peripheral in `F`.
5. *Quasi-Fuchsian* (their Claim 4.5). `F ⊆ Y` with `Y` convex, so the convex core of `F` lies in
   `Y`, and `π₁F → π₁M′` is injective (third step) and type-preserving (fourth step), so §11.4,
   second item, applies.

*Needs:* §§11.1, 11.3, 11.4; GeometricTopology §8.1.

**Checks.**

- With `V = ∅` and `Δ = ∅` the surface is the midsurface of `Q`, closed and quasi-Fuchsian.
- A single meridional tube produces exactly one puncture, a meridian; the type is read from Lemma
  3.6, so it does not depend on the choice of `Q`.

### 11.6 Cusped quasi-Fuchsian surfaces with prescribed slopes

Prove: for every cusp group `P ≤ Γ` and every slope `α` of `P` there is a quasi-Fuchsian subgroup
`H ≤ Γ`, isomorphic to the fundamental group of a finite-area hyperbolic surface with at least one
puncture, with slope `α` at `P` (Cooper–Futer, Theorem 1.5, for a single slope, without ubiquity;
`exists_quasiFuchsian_pow_mem`). Lattices with torsion reduce to this through Selberg's lemma as in
§5.4. Fix `η > 0` with `5η/4` less than the `τ` of Lemma 3.3 (§11.3), let `κ = κ(η/4)` be as in
Cooper–Futer, Lemma 2.4 (§11.1) and `R = R(η/4)` as in §11.2. Route (Cooper–Futer §4.2 with their
Remarks 4.10–4.12):

1. *Filling.* Choose horocusps `C_i ⊇ C′_i` at the cusps of `M` with `d(∂C′_i, ∂C_i) ≥ R + 1`, and
   let `A′ = M ∖ ⋃ C′_i`. Choose a slope at every other cusp of `M`. For `k` large the orbifold Dehn
   filling `N = M(kα, …)` along `k` times the chosen slopes is a closed hyperbolic orbifold `ℍ³/Γ_k`
   with singular cores `Δ`, and there is an embedding `φ : A′ → N`, `η`-close to an isometry in
   `C²`, whose complement is a union of tubes around the cores (§0.12). By §11.1 (perturbation of
   convexity) `φ` carries `κ`-convex surfaces to `κ/2`-convex ones and back (Cooper–Futer, (F1));
   the tori `φ(∂C_i)` and `φ(∂C′_i)` are `κ/2`-convex and bound nested convex tubes `W′_i ⊆ W_i`
   with `d(∂W′_i, ∂W_i) ≥ R + η` ((F4), (F5)), fat for `k` large. Each end `∂C′_i × [0, ∞)` of `M`
   is a product, as is the solid torus `W′_i` minus its core, so `φ` extends to a diffeomorphism
   `φ : M → N ∖ Δ`, with metric control only on `A′`.
2. *A closed cover.* By Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices §6.3, as in §5.4)
   `Γ_k` has a torsion-free normal subgroup of finite index; the corresponding closed manifold `N̂`
   contains the preimages `Δ̂ ⊆ Ŵ′ ⊆ Ŵ`, `φ` lifts to `φ̂ : M̂ → N̂ ∖ Δ̂` for a finite cover `M̂` of
   `M` with (F1)–(F5), and the meridian of each component of `Δ̂` lying over the cusp of `P` is a
   nonzero multiple of `α` in `M`.
3. *A thin surface crossing a core.* Choose a lift `δ̃ ⊆ ℍ³` of a component of `Δ̂` over the cusp of
   `P`, a point `y ∈ δ̃` and the plane `Π` through `y` orthogonal to `δ̃`, with boundary circle
   `C`. By §7.1 applied to `π₁N̂` (closed) with a small neighbourhood `U` of `C` missing the
   endpoints of `δ̃`, and the first two items of §11.3, there is a quasi-Fuchsian surface subgroup
   `H₀ ≤ π₁N̂` whose core `Q₀` (immersed in `N̂`) has `t(Q₀) < η/4` and for which `δ̃` is
   meridional: its endpoints lie on the two sides of `C` outside `U`, hence in different components
   of `Ω(H₀)`.
4. *Virtual amalgamation* (their Remark 4.11, in place of Agol's subgroup separability). Let
   `Q̃₀ = CH(Λ(H₀))`. The tubes of `Ŵ` lift to disjoint tubes `W̃ ⊆ ℍ³` about geodesics `δ̃_W`, with
   `Stab W̃ = ⟨c_W⟩` loxodromic along `δ̃_W`, containing the lifts `W̃′` of `Ŵ′`. *Select* the lifts
   with `Th_{η/2}(W̃′) ∩ Q̃₀ ≠ ∅`, as Cooper–Futer do; they form finitely many `H₀`-orbits (`Q₀` is
   compact and the tubes are locally finite), with representatives `W̃_1, …, W̃_m`, among them the
   tube about `δ̃`. Let `C_j = N₈(Q̃₀) ∩ W̃_j`, convex. If `H₀ ∩ Stab W̃_j` is nontrivial (the
   longitudinal case) it is `⟨c_j^{m_j}⟩` for some `m_j ≥ 1`; otherwise both endpoints of `δ̃_j` lie
   in `Ω(H₀)` (the image of `W̃_j` in `ℍ³/H₀` is an embedded fat tube, and an endpoint in `Λ(H₀)`
   would put a geodesic ray, asymptotic to one in `Q̃₀`, with an embedded `0.01`-collar inside the
   compact `Th₉(Q₀)`), `C_j` is compact, and `m_j` is chosen so large that `C_j` embeds in
   `W̃_j/⟨c_j^{m_j}⟩`. Put `Y₀ = Th₈(Q₀) = N₈(Q̃₀)/H₀` and `Y_j = W̃_j/⟨c_j^{m_j}⟩`, a convex tube
   containing `Y′_j = W̃′_j/⟨c_j^{m_j}⟩` with (F5), since the metric is lifted.
   `C_j/(H₀ ∩ Stab W̃_j)` embeds in both `Y₀` (an `h ∈ H₀` with `hC_j ∩ C_j ≠ ∅` has `hW̃_j = W̃_j`,
   the lifted tubes being disjoint or equal) and `Y_j`, and the images in `Y₀` for different `j` are
   disjoint. Glue `Y = Y₀ ∪ Y₁ ∪ ⋯ ∪ Y_m` along these closed sets: near every point it is the union
   in `ℍ³` of `N₈(Q̃₀)` and a `W̃_j`, so `Y` is a Hausdorff hyperbolic manifold with a local
   isometry to `N̂`. §11.2 applies with `M₀ = Q₀`, `M_j = Th_{η/2}(Y′_j)` and these `Y_i`:
   `Y_i ∩ Y_j = ∅` for distinct `i, j ≥ 1`, each `Y₀ ∩ Y_j` is connected and meets `M₀ ∩ M_j` by the
   selection, `M` is connected, and `Y_j ⊇ Th_{R+η}(Y′_j) ⊇ Th₈(M_j)` as `R > 8`. Hence
   `Z = Th_{η/4}(CH(M₀ ∪ ⋯ ∪ M_m)) ⊆ Th_{η/2}(Q₀) ∪ ⋃ Y_j`, compact and convex, and by §11.1 it
   embeds in the complete cover `N′ = ℍ³/π₁(Z)` of `N̂`, with `π₁(Z)` generated by `H₀` and the
   `c_j^{m_j}`. Let `Q = Z ∩ Th_{η/2}(Q₀)` and `V = Z ∩ ⋃ Y_j`: `V` is a disjoint union of fat
   convex tubes, each meeting `Q` in one convex component, and `t(Q) ≤ t(Q₀) + η < 5η/4`, so `Q` has
   a nice product structure (§11.3). Let `Δ′ ⊆ Ŵ′_{N′} ⊆ N′` be the preimages of `Δ̂ ⊆ Ŵ′`, possibly
   with infinitely many and noncompact components, and `φ′ : M′ → N′ ∖ Δ′` the lift of `φ̂` to the
   corresponding cover `M′` of `M̂`, with the lifted metric.
5. *Where `∂Z` lies* (Cooper–Futer, the paragraph after their definition of `Q` and `V`). Lift to
   `ℍ³`: the preimage of `Z` lies in the `π₁(Z)`-orbits of `N_{η/2}(Q̃₀)` and of the `W̃_j`. A lift
   `W̃′` of a tube of `Ŵ′` meeting it meets some `gW̃_j`, and then equals `gW̃′_j`, or meets some
   `gN_{η/2}(Q̃₀)`, and then `Th_{η/2}(g⁻¹W̃′) ∩ Q̃₀ ≠ ∅`, so `g⁻¹W̃′` is selected and
   `W̃′ = ghW̃′_j` with `h ∈ H₀`. So the components of `Ŵ′_{N′}` meeting `Z` are the images of the
   `Y′_j`, which lie in the interior of `Z` (`Z ⊇ Th_{3η/4}(Y′_j)`), every other component misses
   `Th_{η/2}(Q₀)` and `Z`, and `∂Z ⊆ N′ ∖ Ŵ′_{N′} = φ′(A′_{M′})`, the preimage of the region where
   `φ` has metric control. Likewise `Δ′ ∩ (Q ∪ V)` is the union of the cores of `V`, finitely many
   closed geodesics.
6. *Drilling.* `∂Z` is `κ`-convex (`Z` is an `η/4`-thickening), so `∂Y` is `κ/2`-convex for
   `Y = φ′⁻¹(Z ∖ Δ′)` by (F1), and `Y`, whose lifts to `ℍ³` are closed and connected with locally
   convex boundary, is convex (§11.1). `Y` has compact boundary and finite volume: outside the
   horocusps at the finitely many cores in `Z`, which it contains entirely since the tubes `Y′_j`
   lie in the interior of `Z`, it is compact. By §11.5, applied to `N′`, `Q`, `V`, `Δ′`, `M′`, `φ′`
   and `Y`, the component `F` of the drilled surface through the crossing of the image of `δ̃`
   (meridional for `Q₀`, hence for `Q` by Lemma 3.6) is quasi-Fuchsian with a cusp that is a
   meridian of it; its fundamental group, mapped to `Γ` through the coverings `M′ → M̂ → M`, is the
   required `H`, quasi-Fuchsian since `π₁F → π₁M′ ≤ Γ` is injective with quasi-Fuchsian image, and
   its cusp loop maps to a nonzero multiple of `α` by the second step.

*Needs:* §§0.12, 5.4, 7.1, 11.1–11.5; BallQuotientsAndComplexHyperbolicLattices §6.3.

**Checks.**

- The multiple `k` is needed: filling along `α` itself gives a manifold, which can be non-hyperbolic
  for finitely many slopes, while `kα` for large `k` always gives a hyperbolic orbifold
  (§0.12's Check on the figure-eight knot).
- The surface is not closed: the meridional crossing contributes a puncture whose loop is a nonzero
  multiple of `α`, so `H` contains a parabolic element of `P` (after conjugation).
- Cooper–Futer's step 5 passes to a finite cover in which `Th₈(Q₀)` embeds, using Agol's theorem,
  and their Remark 4.11 gets geometric finiteness of the infinite cover from Baker–Cooper's virtual
  amalgamation theorem (*A combination theorem for convex hyperbolic manifolds*, Theorem 5.3); the
  abstract gluing of the fourth step with §§11.1–11.2 replaces both, and §11.5 needs no finiteness
  of `N′`.
- Selecting by `Th_η(W̃′) ∩ Q̃₀ ≠ ∅` instead would break §11.2: a tube at distance in `(η/2, η]`
  from `Q̃₀` gives `M₀ ∩ M_j = ∅` and a disconnected `M`.

### 11.7 Peripheral walls

Prove (proved here):

- *undistortion*: a geometrically finite subgroup of `Γ` is finitely generated and undistorted
  (§0.6, Hruska's Corollary 1.6, `Γ` being geometrically finite by §0.4);
- *strips*: let `P` be a cusp group with fixed point `∞` and `H ≤ Γ` quasi-Fuchsian with
  `H ∩ P = ⟨a⟩`, `a : z ↦ z + v_a`, `v_a ≠ 0`. Then `∞` is a bounded parabolic point of `H` of rank
  one (§0.4), so `Λ(H) ∖ {∞}`, compact modulo `⟨a⟩`, lies in a strip
  `S_c = {z : |Im((z − z₀)/v_a)| ≤ c}`, the two half-planes `D_± = {±Im((z − z₀)/v_a) > c}` lie in
  different components of `Ω(H)` (`Λ(H) ∖ {∞}` is a proper line in `S_c` invariant under `a`, which
  separates its two sides), and `CH(Λ(H))` lies over `S_c`;
- *restricted walls*: write the base point of §7.3 as `o = (o_z, s)` in `ℂ × ℝ₊`, so that
  `p o = (o_z + v_p, s)` for `p ∈ P`. Every point over `D_±` lies in the open half-space over a
  closed round disc contained in `D_±` (for a point `(w, s)` with `w` at distance `d` from `∂D_±`,
  the disc of radius `ρ` centred at distance `R′` from `w` along the normal into `D_±`, with
  `R′² + s² < ρ² < (R′ + d)²`, which is possible for `R′ > s²/(2d)`), so §7.3's half-space item
  gives `ψ(x) ∈ D_±` for every `x` over `D_±`. Hence for the wall `{U, V}` of §7.3 of such an `H`,
  `P ∩ U ⊇ {p : Im((v_p + o_z − z₀)/v_a) > c}` and `P ∩ V ⊇ {p : Im((v_p + o_z − z₀)/v_a) < −c}`,
  while `P ∩ U ∩ V = {p : p o ∈ CH(Λ(H))}` lies in the strip `{p : |Im((v_p + o_z − z₀)/v_a)| ≤ c}`
  of `L_P` parallel to `v_a`; so `{P ∩ U, P ∩ V}` is an `⟨a⟩`-wall of `P` (CATZeroCubeComplexes
  §8.1), and its `P`-translates are, up to finite Hausdorff distance, the half-plane walls of `L_P`
  along lines parallel to `v_a`;
- *properness*: let `H_α` and `H_β` be as above for two different slopes `α ≠ β` of `P` (conjugated
  so that they meet `P`). The walls counted are the restrictions to `P` of all `Γ`-translates of
  their two walls of §7.3, which include the `P`-translates of the restricted walls. Among the
  latter, the number separating `1` from `p` is at least `c|v_p| − C`, since the lines parallel to
  `v_α` and to `v_β` crossed by a segment of length `|v_p|` number at least a constant times `|v_p|`
  in total; the other restrictions only add walls, so the count stays at least `c|v_p| − C`, and the
  restricted wallspace satisfies the finiteness of CATZeroCubeComplexes §8.1, a restriction
  separating `p` from `p′` only if the wall of `Γ` does. So `P` acts properly on the dual cube
  complex (CATZeroCubeComplexes §8.2, first item). For a conjugate `gPg⁻¹`, `gpg⁻¹ ∈ γU` if and only
  if `p ∈ g⁻¹γU g`, and `g⁻¹γ U g` is the corresponding side of the wall of §7.3 of `g⁻¹γ H γ⁻¹ g`
  built with the base point `g⁻¹ o`, again at distance at least `1` from the horoballs; so
  conjugation by `g` carries the restricted wallspace of `gPg⁻¹` to that of `P` for the base point
  `g⁻¹ o`, and the argument above applies unchanged.

Consequently the hypotheses of RelativelyHyperbolicGroupsAndDehnFilling §12.3 hold for `Γ` relative
to its cusp groups: the separation hypothesis by §7.3 with closed surfaces, and the peripheral
hypothesis by §11.6 with two slopes at each of the finitely many cusps (§0.4) and the walls of §7.3
for the resulting undistorted subgroups.

*Needs:* §§0.4, 0.6, 7.3, 11.6; CATZeroCubeComplexes §§8.1, 8.2.

**Checks.**

- With one surface of immersed slope `α` (§11.8) only, the action of `P ≅ ℤ²` is not proper: every
  restricted wall has a finite side or is, up to finite Hausdorff distance, a half-plane wall along
  a line parallel to `v_α` (§11.8), and only boundedly many of them separate `1` from a power of
  `a`, as in CATZeroCubeComplexes §8.2's Check for `ℤ × 0`. A surface of §11.6 may have further
  cusps at other slopes of `P` (§11.8), whose walls run in other directions.
- For the coordinate slopes of `L_P = ℤ²` the restricted walls are, up to finite distance, the lines
  `x = k + ½` and `y = k + ½`, and the dual cube complex is the square tiling, as
  in RelativelyHyperbolicGroupsAndDehnFilling §12.2's Check.

### 11.8 Cusped quasi-Fuchsian surfaces with one immersed slope

Let `Γ` be a lattice with parabolic elements, `P ≤ Γ` a cusp group with fixed point `∞` and `α` a
slope of `P`, and write `P_α = {p ∈ P : v_p ∈ ℝ v_α}` for the infinite cyclic subgroup of `P` in the
direction of `α` (Conventions, cusps and slopes). Prove Cooper–Futer, Theorem 7.3: there is a
quasi-Fuchsian subgroup `H ≤ Γ`, isomorphic to the fundamental group of a finite-area hyperbolic
surface with at least one puncture, such that

- (a) `H ∩ P` is a nontrivial subgroup of `P_α`;
- (b) every parabolic element of `H` is conjugate in `Γ` into `P_α`. Equivalently, every cusp of the
  surface is carried to a nonzero multiple of `α` on the one cusp of `P` (*immersed slope `α`*,
  Cooper–Futer §1). In particular, for every `γ ∈ Γ` and cusp group `P′`, `H ∩ γP′γ⁻¹` is trivial
  unless `γP′γ⁻¹` is conjugate in `Γ` to `P`, and it is then a cyclic subgroup of the conjugate of
  `P_α`.

This is `exists_quasiFuchsian_immersedSlope`. Lattices with torsion reduce to torsion-free ones
through Selberg's lemma as in §5.4, since a torsion-free `Γ′` of finite index meets `P_α` in a
subgroup of finite index; from now on `Γ` is torsion-free and `M = ℍ³/Γ`. The surfaces of §11.6 do
not have property (b): their longitudinal tubes give cusps at other slopes. Route
(Cooper–Futer §7.1, through the prefabricated manifolds of Baker–Cooper, *Finite-volume hyperbolic
3-manifolds contain immersed quasi-Fuchsian surfaces*, cited below as BC):

1. *Excellent manifolds, spiders and the gluing theorem* (BC §3, Cooper–Futer §5). Define vertical
   sets, thorns and slabs in a horoball; excellent ends, excellent rank-one cusps, excellent
   manifolds and decompositions `M = M^c ∪ V_M`, excellent maps and immersed quasi-Fuchsian
   manifolds `(M, Q, f)`; excellently essential surfaces; *ideal spiders* (excellent convex
   manifolds whose ends are thorns: a compact *body* and *legs*). Prove BC, Proposition 3.3 (two
   excellent quasi-Fuchsian submanifolds with different slopes in every cusp meet in ideal spiders),
   and BC, Theorem 3.4 (Cooper–Futer, Theorem 5.4): if `(M, Q₁, f₁)` and `(M, Q₂, f₂)` are immersed
   quasi-Fuchsian manifolds whose cusps carried to a common cusp of `M` have linearly independent
   slopes, and base points `q_i` have common image in a horocusp of `M`, then finite covers
   `Q̂_i → Q_i` glue to a connected `Q̂₁ ∪ Q̂₂` with `Q̂₁ ∩ Q̂₂` an ideal spider with at least two
   legs and holonomy `Γ₁ ∩ Γ₂`. Route: BC's self-contained proof. The truncation `R^c` of
   `R = (Q̃₁ ∩ Q̃₂)/(Γ₁ ∩ Γ₂)` has finite volume, by counting disjoint `δ`-balls over a point of
   `N₁(Q₁^c)`, so `Γ₁ ∩ Γ₂` is finitely generated. The `Γ_i` are free (cusped surface groups), hence
   LERF (§0.13), so `R^c` embeds in finite covers (Scott's criterion, §0.13), and excellence of the
   ends carries the embedding to `R`.
2. *Covers of spider surfaces* (BC §2, with Baker–Cooper, *Conservative subgroup separability for
   surfaces with boundary*, Theorem 0.1, which is Cooper–Futer, Theorem 5.7). State and prove, by
   BC's routes: immersed and embedded spider surfaces and spider patterns (BC, Definitions 2.1–2.7);
   the spider theorem (BC, Theorem 2.5); the spider pattern theorem (BC, Theorem 2.8: an immersed
   spider pattern has, for some `d > 0` and every `δ`, a simple embedded spider pattern covering its
   `δ`-thickening with spider degree `d`); embedded and simple spiders (BC, Theorems 2.12 and 2.16,
   including the even number, at least four, of boundary components and the non-separating spiders
   used in the fourth step); and conservative separability: for a compact connected surface `F` with
   `∂F ≠ ∅`, a finitely generated `K ≤ π₁F` none of whose elements is freely homotopic into `∂F`,
   and a finite `B ⊆ π₁F ∖ K`, there are a finite conservative cover `F̂ → F` (same number of
   boundary components) and a compact connected `π₁`-injective `S ⊆ F̂` with `π₁S` mapping onto `K`,
   `π₁F̂ ∩ B = ∅` and `F ∖ S` connected. Walls, wall patterns, their covers and approximation by
   spider surfaces (BC, Definitions 3.6–3.8, Proposition 3.5, Corollary 3.10) are stated and proved
   with them.
3. *Prefabricated manifolds* (BC, Definition 1.1, Corollary 1.4 and Proposition 1.6; Cooper–Futer,
   Definition 5.5 and Corollary 5.6). A prefabricated manifold is a connected complete finite-volume
   hyperbolic `Z = C ∪ Q₁ ∪ Q₂` of convex *pieces*, each component of `Q_i` quasi-Fuchsian with at
   least one cusp and each component of `C` a horocusp, with (P1) `Q_i ∩ C` the union of the cusps
   of `Q_i`, (P2) `Q_i ∩ ∂C` an annulus with core `α_i(C)`, (P3) `α₁(C)` and `α₂(C)` meeting once
   transversely, (P4) every component of `Q₁ ∩ Q₂` meeting `C`. Prove Corollary 1.4 there: if
   `κ ≥ 8k` with `k = |C| + |Q₁| + |Q₂| − 1` and `Z` sits in a prefabricated `Z^κ` of thickenings
   with `C^κ = Th_κ(C)`, `Q_i^κ ⊇ N_κ(Q_i ∖ C)` and no bumping, then `Z` has a convex thickening
   inside `Z^κ`. Route: `k` applications of the convex combination theorem, §11.2 with `m = 1`,
   attaching the cusps one at a time and then the quasi-Fuchsian pieces in an order whose initial
   segments are connected.
4. *Input surfaces* (Cooper–Futer's claim at the start of the proof of their Theorem 7.3, in the
   form of the general case of their Theorem 6.1). For each cusp `V_j` of `M` choose slopes
   `α_j ≠ β_j`, with `α_j = α` at the cusp of `P`. By §11.6 there are quasi-Fuchsian surfaces
   `J_{α,j}` and `J_{β,j}` with a cusp at a nonzero multiple of `α_j`, respectively `β_j`, on `V_j`.
   Let `𝒥₁` and `𝒥₂` be two copies of the finite set of all of them, with their convex thickenings
   `Q(J) → M` made excellent. Every cusp of a surface of `𝒥₁` carried to `V_j` has an essential
   intersection (linearly independent slopes) with a cusp of `J_{α,j}` or of `J_{β,j}` in `𝒥₂`, and
   conversely, and `J_{α,j₀} ∈ 𝒥₁` has a cusp at `mα`, `m ≠ 0`. After a small isotopy the horocyclic
   curves cutting off the cusps meet in a finite set meeting every one of them (BC's ample spiders
   condition, their Definition 3.6 (W4)).
5. *A prefabricated manifold over `M`* (BC, Theorem 4.2, from its second paragraph, with the
   surfaces of the fourth step in place of their Proposition 4.1). Gluing finite covers of the
   pieces along lifted spiders (first step), with the covers of the second step making the walls
   simple and the gluing regions far apart, gives a prefabricated `Z = C ∪ Q₁ ∪ Q₂` with a convex
   thickening (third step) and a local isometry `Z → M` carrying each quasi-Fuchsian piece of `Q_i`
   onto a convex thickening of a cover of a surface of `𝒥_i`. By BC, Theorem 2.16, every piece of
   `Q_i` has an even number, at least four, of cusps, and the spiders meeting it do not disconnect
   it. Some piece `Q ⊆ Q₁` has a cusp `W` carried to `mα`.
6. *The modified prefabricated manifold* (Cooper–Futer, Definition 7.1 and the proof of their
   Theorem 7.3). Take the connected cyclic `3`-fold cover `Q̂ → Q` in which `W` has three isometric
   lifts `Ŵ, Ŵ′, Ŵ″`, every other cusp has a connected `3`-fold cyclic preimage, and every spider of
   `Q ∩ Q₂` lifts. It is built by cutting the midsurface of `Q` along arcs avoiding the spiders and
   regluing three copies, which the fifth step makes possible (BC, the proof of Case 2 of Theorem
   2.16). Choose one lift of each spider, labelled so that `Ŵ` contains a leg. Glue
   `Q₁′ = (Q₁ ∖ Q) ∪ Q̂` to `Q₂` along the corresponding spiders, then glue on: an isometric copy of
   each cusp of `C` met by spiders away from `Q`; a lift of the cusp `C_W ⊇ W` containing `Ŵ`; and,
   for every other cusp `C` meeting `Q`, the `3`-fold cyclic cover for `⟨3α₁(C), α₂(C)⟩`. The result
   `Z′ = C′ ∪ Q₁′ ∪ Q₂` satisfies (M1)–(M4): the conditions (P1)–(P4) except that the *special
   cusps* `Ŵ′, Ŵ″` of the *special component* `Q̂` lie in no rank-two cusp. It has a convex
   thickening, obtained by the same modifications of the thickened pieces, which from now on is
   called `Z′`, as Cooper–Futer do, and a local isometry to `M` under which `Ŵ′` and `Ŵ″` are
   carried to `mα`.
7. *Cooper–Futer, Proposition 7.2*. A modified prefabricated `Z′` with a convex thickening has
   `∂Z′ ≠ ∅`, every component of `∂Z′` incompressible, and every loop of `∂Z′` with parabolic
   holonomy homotopic into a special cusp. Route (BC, Proposition 1.6, modified).
   - *Incompressibility.* Glue a horocusp onto each special cusp to get `Z⁺ = Q₁⁺ ∪ Q₂⁺`, each
     component of `Q_i⁺` retracting to a tubed surface (a surface with each boundary component glued
     to an essential curve of its own torus), whose group is freely indecomposable and not cyclic.
     The pieces meet along convex, so `π₁`-injective, spiders with rank-two cusps attached, whose
     groups contain `ℤ²`. So `π₁Z⁺` is built by amalgamations and HNN extensions over nontrivial
     subgroups and is freely indecomposable (Kurosh). A compression of `∂Z⁺` would split it (Dehn's
     lemma, GeometricTopology §8.1), so `∂Z⁺` is incompressible, and with it its incompressible
     subsurface, the truncation of `∂Z′`.
   - *No parabolics at rank-two cusps.* A loop `γ ⊆ ∂Z′` homotopic to `β ⊆ ∂C`, `C ∈ C′`, has
     `[β] = [γ] ∈ H₁(Z′)`. By (M2)–(M3), `β` has nonzero intersection number with `α₁(C)` or
     `α₂(C)`, and this number is the intersection of `[γ]` with the midsurface of a piece, which `γ`
     misses.
8. *Removing accidental parabolics*. Let `F` be a component of `∂Z′` with a cusp. While `F` has an
   accidental parabolic, the seventh step puts it in a special cusp. The enclosing theorem then
   gives an embedded essential annulus in the truncation of `Z′` from an essential non-peripheral
   simple loop of `F` to a special cusp annulus: apply the enclosing theorem of §0.14 to the
   singular annulus, with the boundary pattern whose faces are the truncated components of `∂Z′`,
   the special cusp annuli and the rank-two cusp tori. This pattern is useful, since the faces are
   incompressible and the cusp annuli have parabolic cores (§0.14), and the truncation is
   irreducible by the argument of §11.5. The annulus lies in a vertical annulus of the enclosing
   Seifert or `I`-bundle piece meeting both faces. Surgery of `F` along it gives a surface isotopic
   to a subsurface of `F`, with negative Euler characteristic and fewer accidental parabolics. After
   finitely many steps this gives `E` with at least one cusp and no accidental parabolic, all of
   whose cusps lie in special cusps and so are carried to `mα` (Cooper–Futer, the end of the proof
   of Theorem 7.3, where Jaco's annulus theorem is cited).
9. *Quasi-Fuchsian.* `Z′` is convex of finite volume with `∂Z′ ≠ ∅`, and `Th₁(Z′)` has finite
   volume: outside a compact set `∂Z′` lies in the two special cusps (the rank-two cusps lie in its
   interior), and the end of `Z′` in a special cusp lies in an excellent rank-one cusp of the
   thickening of `Q̂` (BC §3), after conjugation in the slab `{|Im z| ≤ c, t ≥ h}` modulo
   `z ↦ z + a`, whose `1`-neighbourhood lies in `{|Im z| ≤ c + t sinh 1, t ≥ h/e}`, of volume
   `a(e²c/h² + 2e sinh 1/h)` modulo `z ↦ z + a`. And
   `π₁E → π₁Z′ ≤ Γ` is injective (seventh step) and type-preserving (eighth step), so `H = π₁E` is
   quasi-Fuchsian by §11.4, second item. Its parabolic elements are peripheral in `E`, so conjugate
   into the holonomy of a special cusp, a subgroup of a conjugate of `P_α`, which gives (a) after
   conjugating `H`, and (b).

*Restrictions of the walls* (proved here). For this `H` the wall `{U, V}` of §7.3 and its
`Γ`-translates restrict to cusp groups as follows. If `γP′γ⁻¹ ∩ H` is trivial, the restriction of
the translate to the conjugate cusp group, and to every coset `P′b` of a cusp group, has one side
finite. Proved here: restricting to a coset `P′b` is restricting to `P′` the wall of §7.3 built with
the base point `b o`, again outside the horoballs, so it suffices to treat `P′` with fixed point `ξ`
and `P′ ∩ H` trivial. Then `ξ ∉ Λ(H)`: a limit point of the geometrically finite `H` is a parabolic
point of `H` or a conical limit point (§0.4), a conical limit point of `H` is one of `Γ`, and
parabolic fixed points of `Γ` are not conical (§0.2). So `ξ` lies in one component `Δ_±` of `Ω(H)`;
take a closed round disc `N ⊆ Δ_±` with `ξ` in its interior. The orbit `P′ o` accumulates in
`ℍ³ ∪ Ĉ` only at `ξ`, so all but finitely many `p o`, `p ∈ P′`, lie in the open half-space over `N`;
by the half-space item of §7.3, `ψ(p o) ∈ N` and `Z` lies in the complementary closed half-space, so
these `p o` lie in `O_±` and outside `Z`, and one side of the restriction is finite. Otherwise the
restriction is, up to finite Hausdorff distance, a half-plane wall of the lattice along a line
parallel to the conjugate of `α` (§11.7, restricted walls, applied to `H` with `H ∩ P = ⟨a⟩`,
`a ∈ P_α`, and to conjugates by §11.7's symmetry). So walls of these `H` restrict to the
`α`-direction lines, and to no other direction. This is what Cooper–Futer's Theorem 8.3 and
Corollary 1.3 use. No ubiquity is claimed: Corollary 1.3 takes one such surface for each of two
slopes at each cusp, and its ubiquity comes from the closed surfaces of §§7.1–7.3.

*Needs:* §§0.2, 0.4, 0.13, 0.14, 5.4, 7.3, 11.1, 11.2, 11.4, 11.5, 11.6, 11.7; GeometricTopology
§8.1; BallQuotientsAndComplexHyperbolicLattices §6.3.

**Checks.**

- *Why the `3`-fold cover.* In the prefabricated `Z` every cusp of every piece lies in a rank-two
  cusp, so by the seventh step `∂Z` has no parabolics at all and gives closed surfaces (BC,
  Proposition 1.6). The `3`-fold cover frees two lifts `Ŵ′, Ŵ″` of `W`, which become the only cusps.
- *§11.6 is not enough.* The surfaces of §11.6 satisfy (a) but in general not (b). With walls in
  three directions at one cusp, the dual cube complex of that cusp group is `ℝ³` and the action is
  not cocompact (Cooper–Futer, Corollary 8.2, co-sparse only).

### Dependencies

Layer 11 uses Layers 3, 5 and 7, §§0.2, 0.3, 0.4, 0.5, 0.6, 0.11 and 0.12, Selberg's lemma in
BallQuotientsAndComplexHyperbolicLattices §6.3, hyperbolic manifolds as quotients of `ℍ³` and
Alexander's theorem in GeometricTopology §§7.1 and 8.1, and the walls of CATZeroCubeComplexes
§§8.1–8.2; §11.8 also uses subgroup separability of free groups and Scott's criterion (§0.13), the
enclosing theorem (§0.14) and Dehn's lemma (GeometricTopology §8.1).

## Downstream consumers

- CubulatedHyperbolicGroupsAreVirtuallySpecial states Bergeron–Wise, Theorem 5.3 (the group of a
  closed hyperbolic 3-manifold acts freely and cocompactly on a CAT(0) cube complex): it consumes
  the separation theorem (§7.2) in the wall form of §7.3, through CATZeroCubeComplexes §§9.2–9.3.
- VirtualPropertiesOfThreeManifoldGroups assembles Agol's virtual Haken and virtual fibering
  theorems and the finite-volume virtually special statement: it consumes §§5.4, 6.5 and 7.3 and,
  for cusped manifolds, the verification in §11.7 of both hypotheses of the relative boundary
  criterion of RelativelyHyperbolicGroupsAndDehnFilling §12.3 and, for the cocompact cubulation of
  Cooper–Futer, Corollary 1.3, the surfaces of one immersed slope of §11.8 with the restrictions of
  their walls to the cusp groups.

## Scope and ownership

- **Owned here.** Complex distance and skew pants as used by the good pants method (§§1.1–1.2); the
  holomorphic families of complex Fenchel–Nielsen coordinates (§1.3); perfect pants, hamster wheels,
  perfect surfaces and the model orbifold (§1.5); components and assemblies (Layer 2); the
  good-is-nearly-Fuchsian theorem, the quasisymmetry of its boundary maps and its linear form (Layer
  3); the counting of good pants and their feet from the connection counts (Layer 4); matching
  (Layer 5); the cusped construction (Layer 6); ubiquity, separation and the convex-hull walls
  (Layer 7); the count of surface subgroups (Layer 8); good pants homology and the Ehrenpreis
  conjecture (Layers 9–10); cusped quasi-Fuchsian surfaces with prescribed slopes, the drilling
  construction and the peripheral walls, Baker–Cooper's spiders, spider patterns and prefabricated
  manifolds, and the surfaces of one immersed slope (Layer 11). This is the Kahn–Markovic theorem in
  the Bergeron–Wise Proposition 5.1 and Corollary 5.2 form, together with the surface input to
  cusped virtual specialness.
- **Layer 0.** Layer 0 states and proves, in the form Layers 1–11 use and no more generally, results
  whose general theory belongs to other roadmaps, which plan it in full: the sphere at infinity,
  complex length, limit sets, conical points, quasi-Fuchsian groups, convex hulls, geometric
  finiteness, convex cocompact and quasiconvex subgroups, holomorphic families and the extension
  theorems for quasisymmetric maps (GeometricallyFiniteKleinianGroups, §§0.1–0.4, 0.6 and 0.8);
  frames, finite generation of lattices, heights, exponential mixing and the counts of connections,
  closed geodesics and cusp excursions, including the Connection Lemma on surfaces
  (HomogeneousDynamicsOnHyperbolicManifolds, §§0.1, 0.4, 0.9 and 0.10); the Morse lemma, the
  local-to-global principle, boundary extension and commensurators of quasiconvex subgroups
  (GromovHyperbolicGroups, §§0.5 and 0.6); Hruska's undistortion theorem and the uniqueness of the
  Bowditch boundary (RelativelyHyperbolicGroupsAndDehnFilling, §0.6); moduli of ring domains,
  Teichmüller's extremal problem and removable sets (PlanarQuasiconformalMaps, which states them in
  general, §0.7); pleated surfaces and finitely generated subgroups of geometrically finite groups
  (TamenessAndTheCoveringTheorem, §0.11); orbifold Dehn fillings and their geometric convergence
  (GeometricConvergenceOfHyperbolicManifolds, §0.12); subgroup separability of free groups and
  Scott's criterion (ResidualFinitenessAndSubgroupSeparability, §0.13); boundary patterns and the
  enclosing theorem (CharacteristicSubmanifoldsOfThreeManifolds, §0.14).
- **Not owned here.** Fenchel–Nielsen coordinates, quasiconformal maps, the measurable Riemann
  mapping theorem and Douady–Earle (TeichmullerGeometry); the Möbius action, distance and covolume
  (KleinianGroups); hyperbolic manifolds, cusps, Dehn filling, Alexander's theorem and Dehn's lemma
  (GeometricTopology); quasi-isometries, hyperbolic spaces, quasiconvex subgroups and convergence
  actions (CoarseGeometryOfGroupsDictionary); nearest-point projections (CATZeroSpaces); convexity
  on Hadamard manifolds (RealSemisimpleLieGroups); Nielsen cores of Fuchsian groups
  (FuchsianOrbifoldsPartII); the coarea formula for Lipschitz maps (GeometricMeasureTheory §2.4);
  Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices); Hall's theorem (Mathlib); walls,
  Sageev's construction and the Bergeron–Wise criterion (CATZeroCubeComplexes); the relative
  boundary criterion (RelativelyHyperbolicGroupsAndDehnFilling); Bergeron–Wise, Theorem 5.3
  (CubulatedHyperbolicGroupsAreVirtuallySpecial); the relative cubulation of cusped groups and their
  virtual specialness (VirtualPropertiesOfThreeManifoldGroups).
- **Route choices.** The local-to-global theorem follows Kahn–Wright's appendix rather than
  Kahn–Markovic §2 (the Kerckhoff–Series–Wolpert type formula), with the welding argument through
  Tukia–Väisälä and Douady–Earle in place of Kahn–Wright's appeal to Ahlfors' equivariant extension;
  the matching follows Kahn–Wright §5 for closed and cusped manifolds alike. The closed surfaces in
  cusped manifolds follow Kahn–Wright. The cusped surfaces of Layer 11 follow Cooper–Futer's
  drilling, in the form of their Remarks 4.10–4.12 that avoids Agol's subgroup separability, Shah's
  and Ratner's theorems and Brock–Bromberg's drilling estimates; only one slope per surface and no
  ubiquity of cusped surfaces are proved, which is what the peripheral hypothesis needs. The
  surfaces of one immersed slope follow Cooper–Futer §7.1 with the input surfaces of §11.6 in place
  of their Theorem 4.1, and their accidental parabolics are removed with the enclosing theorem in
  place of Jaco's annulus theorem.
- **Boundaries.** Cooper–Futer's Theorems 1.1 and 1.2 (ubiquity of closed and of cusped
  quasi-Fuchsian surfaces in cusped manifolds, with prescribed slopes) are not stated, nor their
  Theorem 4.1 with all slopes on one surface; their Theorem 7.3 is §11.8; closed ubiquity in cusped
  manifolds is §7.1 by Kahn–Wright's route. The counting theorem is for closed manifolds, as
  Kahn–Markovic state it, and for torsion-free lattices. Liu–Markovic's good pants homology in
  closed hyperbolic 3-manifolds (rational second homology classes virtually represented by
  quasi-Fuchsian surfaces) and Hamenstädt's surface subgroups of other rank-one lattices are not
  covered by any roadmap; no roadmap of the virtual Haken family uses them. The subgroup dichotomy
  of TamenessAndTheCoveringTheorem §8.2 (a finitely generated subgroup of a finite-covolume group is
  geometrically finite or a virtual fibre subgroup) is not used here. The count of Layer 8 includes
  virtual fibre subgroups, and the subgroups built in Layers 5 and 8 are geometrically finite.

## Exact supplier contracts

### From Mathlib

- `Finset.all_card_le_biUnion_card_iff_exists_injective` (Hall's theorem, §5.1).
- `Metric.thickening` (§§5.1, 5.2).
- `Subgroup.Commensurable`, `ConjAct`, `Subgroup.pointwiseMulAction`, `Nat.card`, `Quot` (Layer 8).
- `UpperHalfPlane`, `UpperHalfPlane.upperHalfPlaneSet`, `UpperHalfPlane.isOpen_upperHalfPlaneSet`,
  `Subgroup.relIndex`, `IsOfFinOrder` (§10.3).
- `Matrix.exp`, `Matrix.SpecialLinearGroup` (§§0.1, 1.4, 3.1); `OnePoint ℂ`, `Circle`,
  `connectedComponentIn`, `Group.FG` (Conventions).
- `QuotientGroup.integral_eq_integral_automorphize` (unfolding, §0.9); `IsFreeGroup`, `IsCompact`,
  `T2Space`, `IsLocalHomeomorph` (§0.13).

### From Tau Ceti

- `Subgroup.IsCofiniteKleinian`, `Subgroup.IsTorsionFreeKleinian`,
  `Matrix.ProjectiveSpecialLinearGroup.IsParabolic` (Conventions).
- `TauCeti.SurfaceGroup.Orientable` (Conventions).
- `TauCeti.UpperHalfSpace`, `OnePoint.instMulActionPSL` (Conventions).
- `LocallyLipschitzOn.lintegral_perimeter_eq_setLIntegral_enorm_fderiv` (the coarea formula for
  locally Lipschitz functions on open subsets of a Euclidean space, §5.2).
- `Subgroup.IsCofinite`, `UpperHalfPlane.instMulActionPSL2`, `TauCeti.IsQuasiregularOn` (§10.3).

### From TauCetiRoadmap.TeichmullerGeometry

Sections used: §4.5 (uniformization: a closed Riemann surface of genus at least `2` is the quotient
of the upper half-plane by a torsion-free cocompact Fuchsian group), for §10.3; §5.2 (realization of
isomorphisms of cocompact surface groups by diffeomorphisms through the Douady–Earle extension, and
its conformal naturality), for §§0.8, 3.6 and 10.1; §§7.2–7.3 (twist coordinate, Fenchel–Nielsen
homeomorphism); §7.4 (quasiconformal maps on Riemann surfaces and the Beltrami equation, and the
compactness of normalized `K`-quasiconformal maps of the sphere), for §§0.2, 0.7, 0.8, 3.6, 6.2
and 10.3.

### From TauCetiRoadmap.GeometricMeasureTheory

Sections used: §2.4 (the coarea formula for Lipschitz maps, with a weight), for the coarea formula
of §5.2 on a compact Riemannian manifold.

### From TauCetiRoadmap.CATZeroCubeComplexes

Sections used: §8.1 (`H`-walls), §8.2 (properness from the number of separating
walls), §9.2 (geometric walls) and §9.3 (the Bergeron–Wise criterion in wall form), as the targets
of §§7.3 and 11.7.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

Sections used: §6.3 (Selberg's lemma for finitely generated subgroups of `GL`), for the passage to
torsion-free lattices through the faithful representation of §0.1.

### From TauCetiRoadmap.FuchsianOrbifolds

Sections used: §1.3 (the coarse quotient of a Fuchsian group with its orbifold points), for
`Orb(R)`.

### From TauCetiRoadmap.GeometricTopology

Sections used: §5.2 (Dehn filling), for §0.12; §7.1 (hyperbolic manifolds as quotients of `ℍ³`,
`Isom(ℍ³) = PSL(2, ℂ) ⋊ ℤ/2`, the Cartan–Hadamard property), for §§0.1, 0.3 and 11.1; §7.3 (the
Margulis lemma, the thick–thin decomposition and torus cusps of finite-volume hyperbolic
3-manifolds, and Thurston's hyperbolic Dehn surgery theorem), for §§0.4 and 0.12; §7.3.1 (cusp
neighbourhoods as equivariant families of disjoint horoballs), for §§0.2 and 0.4; §8.1 (Alexander's
theorem: a locally flat `2`-sphere in `S³` bounds a ball on each side, and Dehn's lemma), for §0.14,
the irreducibility proved in §11.5 and the incompressibility in §11.8; §§8.3, 8.3.1 (incompressible
surfaces, Haken manifolds and boundary patterns created by cutting), for §0.14.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

Sections used: §§1.2–1.4 (quasi-isometric embeddings, quasi-geodesics, word metrics), for the
Conventions and §§0.5–0.6; §§3.1–3.3 (Gromov hyperbolic spaces, their bordification and slim
triangles), for §§0.1 and 0.5; §4.2 (quasiconvex subgroups, and in hyperbolic groups the
equivalence of quasiconvexity with undistortion, which it cites from Druţu–Kapovich), for §§0.6,
7.3 and 10.1; §5.1 (`limitSet`, convergence actions), §5.2 (conical points) and §5.4 (geometrically
finite convergence actions), for §§0.2, 0.4 and 0.6.

### From TauCetiRoadmap.KleinianGroups

Sections used: §§0.1, 0.2 and 0.4 (the Möbius action of `PSL(2, ℂ)` on `ℍ³`, its isometries and the
distance), for §0.1; §1.1 (proper discontinuity of discrete groups) and §1.3 (covolume and
cofiniteness), for §§0.2 and 0.4.

### From TauCetiRoadmap.CATZeroSpaces

Sections used: §1.1 (CAT(0) spaces through the CN inequality) and §3.3 (nearest-point projections
onto complete convex sets, `1`-Lipschitz), for §0.3.

### From TauCetiRoadmap.RealSemisimpleLieGroups

Sections used: §5.4 (on a Hadamard manifold the squared distance to a point has Hessian at least
`2g`), for the CN inequality of `ℍ³` in §0.3.

### From TauCetiRoadmap.FuchsianOrbifoldsPartII

Sections used: §0.3 (a finitely generated non-elementary Fuchsian group has a finite-sided convex
fundamental polygon, and its Nielsen core is compact modulo the group after removing finitely many
cusp horodiscs), for §0.4.

## References

- J. Kahn, V. Markovic, *Immersing almost geodesic surfaces in a closed hyperbolic three manifold*,
  Ann. of Math. 175 (2012), arXiv 0910.5501v5. Cited as Kahn–Markovic.
- J. Kahn, V. Markovic, *Counting essential surfaces in a closed hyperbolic three-manifold*, Geom.
  Topol. 16 (2012), arXiv 1012.2828v1. Cited as *Counting essential surfaces*.
- J. Kahn, V. Markovic, *The good pants homology and the Ehrenpreis conjecture*, Ann. of Math. 182
  (2015), arXiv 1101.1330v4 (29 May 2014), whose numbering of lemmas is the one cited. Cited as
  Kahn–Markovic's Ehrenpreis paper.
- J. Kahn, A. Wright, *Nearly Fuchsian surface subgroups of finite covolume Kleinian groups*, Duke
  Math. J. 170 (2021), arXiv 1809.07211v2. Cited as Kahn–Wright.
- N. Bergeron, D. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012), arXiv
  0908.3609.
- D. Cooper, D. Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic 3-manifolds*, Geom.
  Topol. 23 (2019), arXiv 1705.02890v3. Cited as Cooper–Futer.
- M. Baker, D. Cooper, *A combination theorem for convex hyperbolic manifolds, with applications to
  surfaces in 3-manifolds*, J. Topol. 1 (2008).
- M. Baker, D. Cooper, *Finite-volume hyperbolic 3-manifolds contain immersed quasi-Fuchsian
  surfaces*, Algebr. Geom. Topol. 15 (2015), arXiv 1408.4691v2. Cited as BC in §11.8.
- M. Baker, D. Cooper, *Conservative subgroup separability for surfaces with boundary*, Algebr.
  Geom. Topol. 13 (2013).
- W. Jaco, *Lectures on Three-Manifold Topology*, CBMS Regional Conference Series in Mathematics 43,
  AMS (1980).
- G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*, Algebr.
  Geom. Topol. 10 (2010), arXiv 0801.4596.
- U. Hamenstädt, *Incompressible surfaces in rank one locally symmetric spaces*, Geom. Funct. Anal.
  25 (2015).
- Y. Liu, V. Markovic, *Homology of curves and surfaces in closed hyperbolic 3-manifolds*, Duke
  Math. J. 164 (2015).
- C. Kourouniotis, *Complex length coordinates for quasi-Fuchsian groups*, Mathematika 41 (1994).
- S. P. Tan, *Complex Fenchel–Nielsen coordinates for quasi-Fuchsian structures*, Internat. J. Math.
  5 (1994).
- W. Fenchel, *Elementary Geometry in Hyperbolic Space*, de Gruyter (1989).
- J. Masters, *Counting immersed surfaces in hyperbolic 3-manifolds*, Algebr. Geom. Topol. 5 (2005).
- T. Müller, J.-C. Puchta, *Character theory of symmetric groups and subgroup growth of surface
  groups*, J. London Math. Soc. 66 (2002).
- H. Howards, M. Hutchings, F. Morgan, *The isoperimetric problem on surfaces*, Amer. Math. Monthly
  106 (1999).
- R. Canary, D. Epstein, P. Green, *Notes on notes of Thurston*, in *Analytical and Geometric
  Aspects of Hyperbolic Space*, LMS Lecture Notes 111 (1987).
- W. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes (1980),
  electronic version 1.1 (MSRI, 2002). Cited as Thurston's notes.
- P. Tukia, J. Väisälä, *Extension of embeddings close to isometries or similarities*, Ann. Acad.
  Sci. Fenn. 9 (1984).
- A. Douady, C. Earle, *Conformally natural extension of homeomorphisms of the circle*, Acta Math.
  157 (1986).
- L. Ahlfors, *Lectures on Quasiconformal Mappings*, 2nd ed., AMS University Lecture Series 38
  (2006).
- O. Lehto, K. I. Virtanen, *Quasiconformal Mappings in the Plane*, 2nd ed., Grundlehren 126,
  Springer (1973).
- R. Mañé, P. Sad, D. Sullivan, *On the dynamics of rational maps*, Ann. Sci. École Norm. Sup. 16
  (1983).
- Z. Slodkowski, *Holomorphic motions and polynomial hulls*, Proc. Amer. Math. Soc. 111 (1991).
- A. Douady, *Prolongement de mouvements holomorphes [d'après Slodkowski et autres]*, Séminaire
  Bourbaki exp. 775, Astérisque 227 (1995). Cited as Douady's Bourbaki exposé.
- L. Bers, H. L. Royden, *Holomorphic families of injections*, Acta Math. 157 (1986).
- C. Earle, I. Kra, S. Krushkal, *Holomorphic motions and Teichmüller spaces*, Trans. Amer. Math.
  Soc. 343 (1994).
- A. Beardon, B. Maskit, *Limit points of Kleinian groups and finite sided fundamental polyhedra*,
  Acta Math. 132 (1974).
- M. Kapovich, B. Liu, *Geometric finiteness in negatively pinched Hadamard manifolds*, Ann. Acad.
  Sci. Fenn. Math. 44 (2019), arXiv 1801.08239v3. Cited as Kapovich–Liu.
- R. Canary, *Marden's tameness conjecture: history and applications*, in *Geometry, Analysis and
  Topology of Discrete Groups*, Adv. Lect. Math. 6 (2008), arXiv 1008.0118.
- M. Bridson, A. Haefliger, *Metric Spaces of Non-Positive Curvature*, Grundlehren 319, Springer
  (1999).
- C. Druţu, M. Kapovich, *Geometric Group Theory*, AMS Colloquium Publications 63 (2018).
- M. Coornaert, T. Delzant, A. Papadopoulos, *Géométrie et théorie des groupes*, Lecture Notes in
  Math. 1441, Springer (1990).
- R. Gitik, M. Mitra, E. Rips, M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc. 350 (1998).
- M. Hall, *Coset representations in free groups*, Trans. Amer. Math. Soc. 67 (1949).
- P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. 17 (1978).
- K. Johannson, *Homotopy equivalences of 3-manifolds with boundaries*, Lecture Notes in Math. 761,
  Springer (1979).
- W. Jaco, P. Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 220 (1979).
- R. Canary, D. McCullough, *Homotopy equivalences of 3-manifolds and deformation theory of
  Kleinian groups*, Mem. Amer. Math. Soc. 812 (2004), in the authors' version. Cited as
  Canary–McCullough.
