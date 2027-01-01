# Roadmap: tangles, long knots and satellites

**Summary.** This roadmap builds the parts of classical knot theory in which a knot is cut into
pieces or built out of pieces: tangles in a ball and in a cylinder, long knots and string links,
the exteriors of tangles and their fundamental groups, satellite knots with their groups and
genera, torus-knot groups with their peripheral structure, and the twist and double twist knots
`J(k, l)` with their two-generator groups and Riley's description of their nonabelian `SL₂`
representations.

A tangle in the cylinder `D² × [0, 1]` is a compact properly embedded smooth 1-manifold meeting
the boundary only in marked points of the two faces; a string link is a tangle of `n` arcs, the
`i`-th running from the `i`-th bottom point to the `i`-th top point, and a long knot is the case
`n = 1`. Closing a long knot through the point at infinity is a bijection from isotopy classes of
long knots to oriented knot types in `S³`, carrying concatenation to connected sum. The exterior
of a tangle is a compact 3-manifold with boundary, and its fundamental group, based on the side
wall of the cylinder, carries bottom and top meridians. For a knot `K` with group `π₁(X_K)` and
meridian `μ`, the exterior of two parallel strands of a long knot with closure `K` has
fundamental group the amalgamated free product `F(a, b) ∗_{ab = μ} π₁(X_K)`, both factors
embedding, with the top meridians `λ⁻¹ a λ` and `λ⁻¹ b λ` for the preferred longitude `λ`.

For a pattern `P` in a solid torus `V` and a companion knot `J`, the exterior of the satellite
`P(J)` is the exterior of the two-component link `P ∪ A` (`A` the unknotted axis complementary
to `V`) glued to the exterior of `J`, with the meridian of `A` going to the longitude of `J` and
the longitude of `A` to the meridian of `J`. Its group is the corresponding amalgam over `ℤ²`.
When `J` is nontrivial and `P` meets every meridian disc of `V`, both factors embed, so `P(J)` is
nontrivial; Schubert's theorem gives its genus, `g(P(J)) = g(V, P) + |w| g(J)`, with `w` the
winding number and `g(V, P)` the least genus of a relative Seifert surface; and Seifert's formula
gives its Alexander polynomial, `Δ_{P(J)}(t) = Δ_{P(U)}(t) Δ_J(tʷ)`. Cables and Whitehead doubles
are the leading examples.

The torus-knot group is `⟨u, v | uᵖ = v^q⟩`, a meridian is conjugate to `v^c u^d` for any `c, d`
with `pc + qd = 1`, and `uᵖ μ^{−pq}` is the preferred longitude. The double twist knot `J(k, 2n)` has
group `⟨a, b | a wₖⁿ = wₖⁿ b⟩` with an explicit word `wₖ`, and a pair of matrices
`a ↦ [[λ, 1], [0, λ⁻¹]]`, `b ↦ [[λ, 0], [−u, λ⁻¹]]` defines a representation exactly when the
Riley polynomial, an explicit element of `ℤ[u, λ² + λ⁻²]` computed by a Chebyshev recursion in
`n`, vanishes; over an algebraically closed field, every nonabelian representation is conjugate
to one of these.

The roadmap rests on [GeometricTopology](../GeometricTopology/README.md), which owns knots, their
exteriors (Layer 5.1), rational tangles and two-bridge knots (Layer 4.10), torus knots, satellites
and Whitehead doubles as knots with the genus of Whitehead doubles (Layer 4.11), two-bridge knot
groups (Layer 4.4.8), Dehn's lemma and the loop theorem (Layer 8.1), and the centre and central
quotient of torus-knot groups (Layer 8.5.2); on
the [GraphsOfSpaces](../GraphsOfSpaces/README.md) roadmap, whose van Kampen theorem
for gluing along a collared boundary piece computes every amalgam here; on the `SL₂` trace
identities of [SurfaceGroupCharacterVarieties](../SurfaceGroupCharacterVarieties/README.md)
(Layer 0), whose
Chebyshev powers drive the recursion for the Riley polynomial; on
[KnottedSurfaceMovies](../KnottedSurfaceMovies/README.md) (Layer 1.1), whose tangles in a
3-manifold rel boundary points, with isotopy rel boundary, specialize to the tangles in the
cylinder and the ball here; on [TangentialBordism](../TangentialBordism/README.md) (Layer 2.1),
whose corner rounding makes the cylinder a manifold with boundary for that purpose; on [DiagrammaticCoherence](../DiagrammaticCoherence/README.md)
(Layer 1.1), whose geometric gluing laws give stacking and juxtaposition of tangles; and on Tau
Ceti's knot groups, torus knots, solid-torus neighbourhoods and van Kampen theorem. The hyperbolic
structures and character varieties of the knots `J(k, l)` belong to the GeometricTopologyPartII
roadmap, which consumes Layer 6.

Layer 1 builds tangles in the cylinder and in the ball, their exteriors and closures. Layer 2
builds long knots and string links and the closure theorems. Layer 3 computes fundamental groups
of tangle exteriors: the side-wall basing, string-link groups, and the parallel-strand groups of
a long knot. Layer 4 treats torus-knot groups with their peripheral subgroups, and the groups of
cable spaces. Layer 5 treats satellites: the decomposition of the exterior, the
amalgam, nontriviality, Schubert's genus formula and Seifert's Alexander polynomial formula, with
cables, Whitehead doubles and iterated satellites. Layer 6 treats the knots `J(k, l)`: the
diagram, the two-bridge identification, the Wirtinger and two-generator presentations, the
Alexander polynomial and Riley's polynomial.

## Conventions

- **Knots and links.** Knots and links are GeometricTopology's: `TauCeti.SmoothCircleEmbedding I M`
  and `TauCeti.SmoothLinkEmbedding I M n`, with ambient isotopy
  `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic` and
  `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic` through a `TauCeti.Diffeotopy`. `S³` is
  `Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1`, and `ℝ³ ∪ {∞}` is identified with `S³` by
  inverse stereographic projection from the north pole `e₃`,
  `x ↦ (2x, ‖x‖² − 1)/(‖x‖² + 1)` with `ℝ³` the hyperplane of vanishing last coordinate (Mathlib
  `stereoInvFun` evaluated at `2x`; `invStereo` in `Suggested.lean`), which preserves orientation for the orientations of GeometricTopology's Conventions. The unknot is
  `TauCeti.unknot`; the exterior of a knot or link is GeometricTopology 5.1's `X_K`, built on
  `TauCeti.knotExterior` and `TauCeti.linkExterior`.
- **The cylinder and the ball.** `C = D² × [0, 1]` with `D²` the closed unit disc of `ℂ`; its
  faces are `D² × {0}` (bottom) and `D² × {1}` (top) and its side wall is `∂D² × [0, 1]`. The
  ball is `B³ = Metric.closedBall (0 : EuclideanSpace ℝ (Fin 3)) 1`. `C` is a smooth manifold with
  corners (Mathlib `modelWithCornersEuclideanQuadrant` along the two corner circles
  `Γ = ∂D² × {0, 1}`). KnottedSurfaceMovies' Convention 1 admits no corners, so its results are
  applied to the **rounded cylinder** `C°`: the space `C` with TangentialBordism §2.1's corner
  rounding of the product `D² × [0, 1]`, done in a collar of `Γ` disjoint from the vertical
  collars of the marked points below, oriented as `C`, with its boundary collar vertical near the
  marked points. Layer 1.1 compares tangles in `C` and in `C°` and fixes a diffeomorphism
  `C° ≅ B³`, which is how statements are transported between cylinder and ball. The standard marked points
  of the faces are `pᵢ = (−1 + 2i/(n + 1), 0)` for `i = 1, …, n`, on the real diameter in
  increasing order, matching GeometricTopology 4.2.8 (Artin.P).
- **Tangles are relative embeddings.** A tangle is the image of a smooth embedding of a compact
  1-manifold (a disjoint union of closed intervals and circles) meeting `∂C` exactly in the marked
  points of the faces, transversally, and vertical (of the form `{pᵢ} × [0, ε)` or
  `{pᵢ} × (1 − ε, 1]`) in collars of the faces. This is GeometricTopology 4.2.8's relative tangle
  (Artin.T). Tangles are oriented by their parametrizations and compared by **relative
  isotopy**: ambient isotopy of `C` through diffeomorphisms fixed on a neighbourhood of `∂C`. By
  the corner comparison of Layer 1.1 these are exactly the oriented tangles in `M = C°` rel
  `E` = the marked points, and their isotopy rel boundary, of KnottedSurfaceMovies' Conventions
  1–2. No tangle type
  is privileged beyond these carriers; combinatorial presentations (diagrams, braid words, the
  Conway words of GeometricTopology 4.10) are related to them by realization maps.
- **Long knots.** A long knot is a smooth embedding `ℝ → ℝ³` equal to the first coordinate axis
  `t ↦ (t, 0, 0)` outside a compact set, compared by compactly supported smooth ambient isotopy
  (`LongKnot` and `LongKnot.Isotopic` in `Suggested.lean`). Its cylinder form is a 1-string tangle
  in `C` (Layer 2.1).
- **Path order and Mathlib's fundamental group.** Mathlib's `FundamentalGroup.mul_def` makes
  `p * q` traverse `q` first. Every presentation and every word for a loop in this roadmap is
  written in **path order**: `g h` traverses `g` first. Path-order words are elements of the
  opposite group `(FundamentalGroup X x)ᵐᵒᵖ`, as in GeometricTopology 4.2.8 (Artin.G); since
  `MulEquiv.inv'` identifies a group with its opposite, every statement of the form "the
  fundamental group is isomorphic to the presented group `⟨S | R⟩`" holds in either order, and the
  generator assignments are stated in path order. The commutator is `[g, h] = g h g⁻¹ h⁻¹`
  (Mathlib `commutatorElement`).
- **Meridians and longitudes.** A positive meridian of an oriented knot `K` is a loop bounding a
  small disc meeting `K` once with linking number `+1`, joined to the base point by a path; its
  conjugacy class is independent of the path. The preferred longitude `λ` is the push-off with
  linking number `0`, `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`, oriented
  parallel to `K`. Slopes and framings follow GeometricTopology's Conventions: `p/q` is
  `p μ + q λ`.
- **The standard solid torus.** `V = TauCeti.SolidTorus = closedBall (0 : ℂ) 1 × Circle`, with
  meridian `μ_V = ∂D² × {1}` (oriented by increasing argument) and longitude `λ_V = {1} × Circle`.
  The standard embedding `ι_V : V → S³`, `(z, w) ↦ (z, w √(2 − |z|²))/√2` read in `ℂ²`, has image
  the solid torus `|z| ≤ |w|` around the circle `{z = 0}`; its complement is an open solid torus
  around the **axis** `A = {w = 0}`, an unknot. Under `ι_V` the longitude `λ_V` has linking
  number `0` with the core and the meridian `μ_V` is a meridian of the core (Check in 5.1); with
  these orientations `μ_A` is isotopic to `λ_V` and `λ_A` to `μ_V` on the common torus.
- **Patterns and satellites.** A pattern is a knot `P` in the interior of `V`; its **winding number** `w(P)` is the algebraic intersection number
  of `P` with `D² × {1}`, and its **wrapping number** `w_geom(P)` is the least number of points
  in which a meridian disc of `V` meets `P` (GeometricTopology 4.11, where these are called
  algebraic winding and geometric wrapping). The satellite `P(J)` of GeometricTopology 4.11 is
  `h(P)` for a framed solid-torus neighbourhood `h : V → S³` of the companion `J` carrying `λ_V`
  to the preferred longitude of `J` and `μ_V` to a positive meridian. The pattern link is
  `ι_V(P) ∪ A`, and `P(U)` is the satellite with the unknot as companion, the knot `ι_V(P)`.
- **Cables.** For `q ≥ 1` and `p` coprime to `q` the `(p, q)` cable pattern is the curve of class
  `p μ_V + q λ_V` on the concentric torus `|z| = 1/2` of `V`, of winding number `q`, and
  `C_{p,q}(J)` is the satellite with this pattern. The **cable space** `C(p, q)` is `V` minus an open
  tube around the cable curve, for every `q ≥ 1`; for `q = 1` the cable curve is isotopic to the
  core of `V` and `C(p, 1) ≅ T² × [0, 1]`.
- **Whitehead doubles.** The Whitehead pattern `W_(ε,m)` is GeometricTopology 4.11's; the
  zero-twist positive-clasp pattern link is Tau Ceti's `TauCeti.whiteheadLink`.
- **Double twist knots.** `J(k, l)`, for integers `k, l`, is the link of
  [Macasieb–Petersen–van Luijk, Figure 1]: a two-bridge
  diagram with one box of `k` half twists and one box of `l` half twists, positive integers
  denoting right-handed half twists (the two strands of the box form a right-handed helix, a
  notion independent of orientations). It is a knot exactly when `kl` is even. The twist knots are
  `J(2, l)`. These are the knots meant by "double twist knots" throughout.
- **Riley normalization.** For a commutative ring `R`, a unit `λ` and `u ∈ R`, `A(λ)` is
  `[[λ, 1], [0, λ⁻¹]]` and `B(λ, u)` is `[[λ, 0], [−u, λ⁻¹]]` in `Matrix.SpecialLinearGroup (Fin 2) R`
  (`rileyA`, `rileyB`), so that `tr(A B⁻¹) = 2 + u` and `tr A = tr B = λ + λ⁻¹`. Write
  `y = λ² + λ⁻²`. This is the normalization of Macasieb–Petersen–van Luijk, §2.2.2, with their
  `r = 2 + u`. Other sign and scaling conventions for the lower left entry occur in the
  literature; only the normalization pinned here is used.

## Layer 1: tangles, their exteriors and their closures

### 1.1 Tangles in the cylinder and in the ball

An `(m, n)`-tangle in `C` is a tangle in the sense of the Conventions rel the `m` marked points
of the bottom face and the `n` of the top; a tangle in `B³` is a tangle in `M = B³` rel a fixed
finite set of marked points on the equator, in the sense of KnottedSurfaceMovies §1.1
(Conventions 1–2). First prove the **corner comparison** with the rounded cylinder `C°` of the
Conventions: the identity of `C` restricts to a diffeomorphism `C ∖ Γ ≅ C° ∖ Γ` (TangentialBordism
§2.1 rounds in polar coordinates `(r, θ)` of a product collar of `Γ` and changes only the angular
coordinate, so the rounded structure agrees with the product structure off `r = 0`, as the
supplier contract below records); a tangle in `C` misses `Γ`, since it meets `∂C` only
at marked points of the open faces; and a diffeomorphism fixed on a neighbourhood of `∂C`, or of
`∂C°`, is the identity near `Γ`, so it is smooth for one structure iff for the other. Hence the
`(m, n)`-tangles in `C` are exactly the tangles in `M = C°` rel the same marked points, with the
same orientations, relative isotopy in `C` is exactly isotopy rel boundary in `C°`, and the
diffeomorphisms of `C` and of `C°` fixed near the boundary coincide; in particular none of this
depends on the choices in the rounding. KnottedSurfaceMovies §1.1 proves, for every `M` of its
Convention 1, that isotopy rel boundary is an equivalence relation, invariant under
reparametrization of the components and equal to "joined by a path of tangles", and that
diffeomorphisms fixed near `∂M` act; these are used here, through the corner comparison, in the
cases `M = C°` and `M = B³` and are not reproved. Record the endpoint data of a tangle: the
matching of the `m + n` endpoints by the arcs, the number of closed components, and the
orientation sign of each endpoint. Prove also:

- relative isotopy preserves the endpoint data;
- **stacking**: an `(l, m)`-tangle below an `(m, n)`-tangle, rescaled to `D² × [0, 1/2]` and
  `D² × [1/2, 1]`, is an `(l, n)`-tangle; **juxtaposition** places tangles side by side after
  shrinking `D²` affinely into the left and right halves of the disc along the real axis. Fix a
  homeomorphism from the box of the coupon-free spatial realizations of DiagrammaticCoherence §1.1
  (strands in a box, ports on its lower and upper faces) onto `C`, preserving height, carrying the
  ports to the `pᵢ` and the left and right halves of the box to those of `C`, and smooth away from
  the four vertical edges of the box, which tangles and isotopies may be taken to avoid. Prove
  that it carries that section's vertical and
  horizontal gluing to stacking and juxtaposition up to relative isotopy, and deduce from that
  section's geometric associativity, unit and interchange laws that stacking and juxtaposition
  are well defined on relative isotopy classes, associative, with the vertical tangle
  `{p₁, …, pₙ} × [0, 1]` and the empty tangle as units, and satisfy the interchange law;
- geometric braids (GeometricTopology 4.2.8, Artin.P) are tangles, and two braids are relatively
  isotopic as tangles iff they are isotopic as braids (Artin.T); so the braid group
  `TauCeti.BraidGroup n` embeds in the monoid of `(n, n)`-tangle classes under stacking, with
  image consisting of units;
- **ball tangles**: fix a diffeomorphism `φ : C° ≅ B³` (`C°` is diffeomorphic to the solid
  cylinder with rounded edges, a compact convex body with smooth boundary, which a smooth radial
  rescaling from its centre, the identity near the centre and radial projection near the
  boundary, carries onto `B³`; radial projection itself is a homeomorphism but not smooth at the
  centre) carrying the faces' marked points to the equatorial points in
  a fixed cyclic order and the collar of `C°` to that of `B³` near them. Conjugation by `φ` carries
  tangles rel boundary and their isotopies in `C°` to those in `B³`, so with the corner comparison
  it induces a bijection of relative isotopy classes between `(m, n)`-tangles in `C` and tangles
  in `B³` with `m + n` marked points. The four-ended ball tangles of GeometricTopology 4.10 are the case `m = n = 2`, with the
  cyclic port order NW, NE, SE, SW of GeometricTopology 4.6.5.

The tangle categories (with cups, caps, framings and coherence) are DiagrammaticCoherence's; this
roadmap uses only the stacking and juxtaposition monoids, their comparison with braids and the
comparison of cylinder and ball tangles.

**Checks.**
- *Braids are units, tangles need not be.* The braid `σ₁ ∈ B₂` has inverse `σ₁⁻¹` under stacking.
  A stack has at most as many arcs joining the bottom to the top as each of its factors, so every
  stack with the `(2, 2)`-tangle consisting of a cap on the bottom and a cup on the top has none
  and is not the vertical tangle: that tangle has no inverse.
- *Pure braid.* `σ₁²` is not relatively isotopic to the vertical tangle (GeometricTopology
  4.2.8, Check *Pure braid*), although its endpoint matching is trivial.

*Needs:* KnottedSurfaceMovies Conventions 1–2 and §1.1 (tangles rel boundary points, isotopy rel
boundary, diffeomorphism action); TangentialBordism §2.1 (corner rounding of a product of
manifolds with boundary); DiagrammaticCoherence §1.1 (spatial realizations, gluing laws);
GeometricTopology 1.1 (collars), 1.5 (tubular neighbourhoods), 3.3 (relative isotopy
extension), 4.2.8 (geometric braids, Artin.T); Tau Ceti `TauCeti.SmoothEmbedding`,
`TauCeti.Diffeotopy`, `TauCeti.BraidGroup`; Mathlib `modelWithCornersEuclideanQuadrant`.

### 1.2 Exteriors of tangles

For a tangle `T ⊂ C`, a **tubular neighbourhood** is a closed tube around `T` (GeometricTopology
1.5) meeting the faces in small round discs around the marked points and vertical near the
faces. The **exterior** `E_T` is `C` minus the interior of a tube. Prove:

- `E_T` is a compact smooth 3-manifold with corners, independent of the tube up to a
  diffeomorphism fixed near the side wall, and relatively isotopic tangles have diffeomorphic
  exteriors by diffeomorphisms fixed near the side wall; the interior of `E_T` is diffeomorphic to the
  interior of `C` minus `T`, and `E_T` is a deformation retract of `C ∖ T`;
- `E_T` is path connected, and `∂E_T` is the union of the side wall, the faces minus small discs,
  one annulus `∂D² × [0, 1]` for each arc and one torus for each closed component;
- **homology**: `H₁(E_T; ℤ)` is free abelian on the classes of the positive meridians, one per
  component, by the Mayer–Vietoris sequence of `C = E_T ∪ tube` (Tau Ceti `TopCat.mayerVietorisδ`,
  `TopCat.mayerVietoris_exact₁`); and `H₂(E_T; ℤ)` is free abelian on the boundary tori of the
  closed components, so `H₂(E_T; ℤ) = 0` for a tangle without closed components;
- **meridians normally generate**: `π₁(E_T)` is normally generated by the meridians of the
  components, since filling every meridian gives the contractible cylinder (van Kampen,
  AlgebraicTopology 1.4);
- **trivial tangles**: if `T` has no closed components and its arcs bound disjoint embedded discs
  meeting `∂C` in arcs of the boundary (a boundary-parallel tangle), `E_T` is a handlebody of genus
  the number of arcs and `π₁(E_T)` is free on the meridians, one per arc;
- **rational tangles**: the exterior of every rational tangle of GeometricTopology 4.10 is a
  genus-two handlebody with `π₁` free on the meridians of its two arcs, since a rational tangle is
  relatively homeomorphic (not isotopic) to the trivial one.

**Checks.**
- *Vertical tangle.* The exterior of the vertical `n`-strand tangle is `(D² minus n open discs) ×
  [0, 1]`, with `π₁` free of rank `n`, `H₁ = ℤⁿ` and `H₂ = 0`.
- *Closed component.* The `(0, 0)`-tangle consisting of one unknotted circle has exterior with
  `H₁ = ℤ` and `H₂ = ℤ`; the second generator is the boundary torus, which is not a boundary in the
  exterior.
- *Not a handlebody.* The `(1, 1)`-tangle of a trefoil long knot has `π₁` of its exterior
  isomorphic to the trefoil group, which is not free (it is not abelian but its centre is
  nontrivial, GeometricTopology 8.5.2 as restated in 4.2), so its exterior is not a handlebody.

*Needs:* §1.1; GeometricTopology 1.5, 3.3, 4.10; Tau Ceti Mayer–Vietoris
(`TopCat.mayerVietorisδ`, `TopCat.mayerVietoris_exact₁`–`₃`); AlgebraicTopology 1.4 (two-open van
Kampen, `TauCeti.isPushout_fundamentalGroup`).

### 1.3 Closures

For an `(n, n)`-tangle `T ⊂ C`, the **solid-torus closure** `T̂_V` is the image of `T` in
`D² × (ℝ/ℤ) = V` under `[0, 1] → ℝ/ℤ`, and the **closure** `T̂` is `ι_V(T̂_V) ⊂ S³`, a link. For a
four-ended ball tangle, the numerator and denominator closures are GeometricTopology 4.10's.
Prove:

- closures are well defined on relative isotopy classes; the closure of a braid is
  GeometricTopology's braid closure (`TauCeti.BraidWord.closure` after realization), and the
  closure of a stack `S · T` equals that of `T · S` (cyclic invariance);
- **closure formula for groups**: base `E_T` at a point `x₀` of the side wall on the bottom face,
  let `s` be the vertical side-wall path from `x₀` to the top face, and let `βᵢ, τᵢ` be the bottom
  and top loops once counterclockwise (in `D² ⊂ ℂ`) around the endpoints `pᵢ`, as in 3.1, the top
  ones based at `x₀` through `s`. The exterior of
  `T̂_V` is the self-gluing of `E_T` identifying the faces (GraphsOfSpaces 6.2), so
  its group is the generalized HNN group of the two face inclusions, with stable letter the class of
  the side-wall circle `s`; and the exterior of `T̂` adds the solid torus whose meridian is that
  circle, so `π₁(X_{T̂}) ≅ π₁(E_T) / ⟨⟨τᵢ⁻¹ βᵢ : i = 1, …, n⟩⟩`. For braids this is Artin's
  presentation `⟨x₁, …, xₙ | xᵢ = ρ(β)(xᵢ)⟩` of the closure (GeometricTopology 4.2.8, Artin.A and
  Artin.G).

**Checks.**
- *Trivial braid.* The closure of the vertical `n`-strand tangle is the `n`-component unlink, and
  the closure formula gives the free group `Fₙ`.
- *Hopf link.* The closure of `σ₁² ∈ B₂` has group `⟨x₁, x₂ | x₁ = x₁x₂x₁x₂⁻¹x₁⁻¹, x₂ =
  x₁x₂x₁⁻¹⟩`, which is `ℤ²`, as GeometricTopology 4.4.7's presentation for `n = 2` requires.

*Needs:* §§1.2, 3.1 (the loops `βᵢ, τᵢ`); GraphsOfSpaces 6.2 (self-gluing along collared boundary pieces);
GeometricTopology 4.2.8 (Artin action, based markings), 4.10 (closures of four-ended tangles), 5.2
(filling).

## Layer 2: long knots and string links

### 2.1 Long knots

Define long knots and their isotopy as in the Conventions (`LongKnot`, `LongKnot.Isotopic`).
Define the **closure** `cl(K)` of a long knot `K`: the image of `K ∪ {∞}` under inverse
stereographic projection, reparametrized by `Circle` through `t ↦ (t − i)/(t + i)`, so that
`cl(K)(z)` is the projection of `K(t)` with `t = i(1 + z)/(1 − z)` for `z ≠ 1`, and `cl(K)(1)` is the
north pole. It is a smooth circle embedding with no smoothing needed: near `z = 1`, `K` is the axis,
and with `z = e^{−iθ}`, `t = cot(θ/2)`, the projection of `(t, 0, 0)` is `sin θ e₀ + cos θ e₃` (coordinates
indexed by `Fin 4`), a smooth parametrization of a great circle. Prove:

- **cylinder form**: compressing `ℝ³` radially onto the open cylinder fixing a neighbourhood of
  the support identifies long knots up to isotopy with `(1, 1)`-tangles in `C` without closed
  components up to relative isotopy;
- **closure theorem**: `cl` induces a bijection from isotopy classes of long knots to smooth
  ambient isotopy classes of oriented knots in `S³` (`exists_closure_bijective`). Surjectivity:
  every knot is isotopic to one containing a short segment of a great circle, and the midpoint of
  that segment can be moved to the north pole, the segment staying on a great circle through it. Injectivity: an ambient isotopy of
  `S³` between closures can be made to fix a neighbourhood of `∞` and of the axis there, by
  isotopy extension and the connectedness of the space of framed points of a knot together with
  the contractibility of the space of germs of arcs through a point (GeometricTopology 3.3);
- **monoid**: concatenation (`K` on `t ≤ 0`, `K'` on `t ≥ 0`, after translating supports) is well
  defined on isotopy classes, associative and commutative (by pulling one knot through the other,
  Budney §2, Figure 2), with the axis as unit; `cl` carries it
  to GeometricTopology 4.1's connected sum, so the closure bijection is a monoid isomorphism onto
  oriented knot types under `#`, and the unit is the only invertible class (genus additivity,
  GeometricTopology 4.3.4);
- **complement**: the exterior of the cylinder form of `K` is diffeomorphic to the knot exterior
  `X_{cl(K)}` by a diffeomorphism carrying the side wall with the two face annuli onto an annulus
  neighbourhood of a meridian on `∂X_{cl(K)}`; so `π₁(ℝ³ ∖ K) ≅ KnotGroup (cl K)`, the bottom and
  top meridians based through the side wall are equal, and the longitude of `cl(K)` is the
  side-wall path `s` of 1.3 followed by the return path along `∂C` (Layer 3.3 pins the based form).

**Checks.**
- *Axis.* The closure of the axis is a great circle, ambient isotopic to `TauCeti.unknot`.
- *Commutativity is not an identity of embeddings.* For long knots `K, K'` with disjoint supports
  on the axis, `K · K'` and `K' · K` are distinct embeddings; the isotopy shrinks one and slides it
  through the other.
- *No inverses.* The concatenation of a long trefoil with its mirror closes to the square knot,
  which has genus `2` and is not the unknot.

*Needs:* GeometricTopology 1.5, 3.3, 4.1, 4.3.4, 5.1; Tau Ceti `TauCeti.SmoothCircleEmbedding`,
`TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.Diffeotopy`, `TauCeti.unknot`,
`TauCeti.SmoothCircleEmbedding.greatCircle`, `TauCeti.SmoothCircleEmbedding.KnotGroup`; Mathlib
`stereoInvFun`.

### 2.2 String links

An `n`-component **string link** is an `(n, n)`-tangle in `C` consisting of `n` arcs, the `i`-th
from `pᵢ × {0}` to `pᵢ × {1}`, oriented upward (Habegger–Lin). Prove:

- string links up to relative isotopy form a monoid under stacking, with the vertical string link
  as unit; the pure braid group `TauCeti.BraidGroup.pureSubgroup n` embeds in it as a subgroup of
  units (§1.1 and GeometricTopology 4.2.8);
- the closure `σ̂` of 1.3 is an ordered oriented `n`-component link, and every ordered oriented
  link is the closure of a string link (comb the link into a cylinder along a choice of one point
  per component, as in Habegger–Lin);
- for `n = 1` this is Layer 2.1's cylinder form of long knots.

**Checks.**
- *Closure is not injective.* For pure braids `β, γ` the closures of `β` and of `γβγ⁻¹` are
  ambient isotopic (cyclic invariance, 1.3). On three strands, with GeometricTopology 4.12.1's
  `A_(1,2)` and `A_(2,3)`, the pure braids `A_(1,2)` and `A_(2,3) A_(1,2) A_(2,3)⁻¹` are distinct
  (`P₃` is not abelian and `A_(1,2)`, `A_(2,3)` do not commute), so they are distinct string links
  with the same closure.

*Needs:* §1.1, §1.3; GeometricTopology 4.2.8 (`TauCeti.BraidGroup.pureSubgroup`, Artin.T), 4.12.1
(the pure braids `A_(i,j)`).

## Layer 3: fundamental groups of tangle exteriors

### 3.1 Side-wall basing and meridians

For an `(m, n)`-tangle `T`, base `π₁(E_T)` at `x₀ = (i, 0)`, on the side wall at the bottom
face. The bottom loops `βᵢ` are the loops in the bottom face from `x₀` straight to a circle of
small radius around `pᵢ`, once around it counterclockwise (in `D² ⊂ ℂ`), and back; the top loops
`τⱼ` are the same loops in the top face transported along the vertical side-wall path `s` from
`x₀` to `(i, 1)`. For the product orientation of `C`, `βᵢ` is a positive meridian of the
component of `T` through `pᵢ × {0}` when `T` is oriented upward there (sign `εᵢ = 1`) and the
inverse of one when `T` is oriented downward (`εᵢ = −1`); likewise `τⱼ`, with the sign `ε′ⱼ` of
`T` at `pⱼ × {1}`. Prove:

- the bottom face minus the small discs includes into `E_T` inducing the homomorphism
  `ι_bot : Fₘ → π₁(E_T)`, `xᵢ ↦ βᵢ`, through the standard free basis of the punctured disc
  (GeometricTopology 4.2.8, Artin.G), and likewise `ι_top : Fₙ → π₁(E_T)`, `xⱼ ↦ τⱼ`; in path
  order the products `β₁ ⋯ βₘ` and `τ₁ ⋯ τₙ` are both the class of the boundary circle
  `∂D² × {0}` traversed counterclockwise from `x₀`, the second through the side wall, so they are
  equal in `π₁(E_T)`;
- in `H₁(E_T)` the class of `βᵢ` is `εᵢ` times the meridian class (1.2) of the component through
  `pᵢ × {0}`, and that of `τⱼ` is `ε′ⱼ` times the meridian class of the component through
  `pⱼ × {1}`;
- for a geometric braid `β`, `ι_bot` and `ι_top` are isomorphisms and `ι_bot⁻¹ ∘ ι_top` is the
  Artin automorphism of `β` (GeometricTopology 4.2.8, Artin.G, with the opposite-group convention
  pinned there).

**Checks.**
- *Endpoints of opposite signs.* For the `(2, 0)`-tangle consisting of one boundary-parallel arc
  with both endpoints on the bottom face, `π₁(E_T) = ℤ` is generated by a positive meridian `μ`
  of the arc (1.2) and `ε₂ = −ε₁`, so `β₁ = μ^{ε₁}`, `β₂ = μ^{−ε₁}` and `β₁β₂ = 1`, the class of
  the boundary circle, which bounds the unpunctured top face through the side wall. Taking both
  `βᵢ` to be positive meridians would give `μ² ≠ 1`.

*Needs:* §1.2; GeometricTopology 4.2.8 (Artin.G); Tau Ceti `TauCeti.isPushout_fundamentalGroup`,
`FundamentalGroup.map`.

### 3.2 String-link groups

For an `n`-component string link `σ` prove: `ι_bot` and `ι_top` induce isomorphisms on `H₁`
(both send `xᵢ` to the meridian class of the `i`-th component), `H₂(E_σ; ℤ) = 0` (1.2), and both
`ι_bot` and `ι_top` are injective. Injectivity: by the loop theorem (GeometricTopology 8.1), a
nontrivial kernel gives a disc `D ⊂ E_σ` whose boundary is an essential simple closed curve `c` in
the bottom punctured disc. The curve `c` bounds a subdisc `D'` of the bottom face containing
`k ≥ 1` marked points, and `D ∪ D'` is a sphere bounding a ball in `C` that contains the starts of
`k` arcs but none of the top face; those arcs would have to cross `D`, which lies in `E_σ`.

**Checks.**
- *Two-strand clasp.* For the string link `σ₁²` (a pure braid), `ι_top` is not equal to `ι_bot`:
  it sends `x₁` to `β₁β₂β₁β₂⁻¹β₁⁻¹` (GeometricTopology 4.2.8, Check *Pure braid*).
- *Surjectivity fails in general.* For a long knot `K` with nontrivial closure, `ι_bot : ℤ →
  π₁(E_K)` is injective but not surjective, since `π₁(E_K)` is a nonabelian knot group
  (GeometricTopology 8.1).

*Needs:* §3.1; GeometricTopology 8.1 (Dehn's lemma, the loop theorem).

### 3.3 Parallel strands of a long knot

Let `K` be a long knot in cylinder form with closure `cl(K)` (2.1), `N` a closed tube around it
parametrized as `D²_{1/2} × [0, 1]` with the Seifert framing (the push-off `{z} × [0, 1]`,
`z ∈ ∂D²_{1/2}`, closed by a path in `∂C`, has linking number `0` with `cl(K)`), straight near the
faces. For `r ≥ 1` points `q₁, …, q_r` on the real diameter of `D²_{1/2}`, the `r` parallel
strands are the images of `{q_j} × [0, 1]`, oriented upward; for a framing `f ∈ ℤ`, the
`f`-framed parallel strands are the images under the `f`-fold full twist of the tube. Write
`H_r(K)` (resp. `H_{r,f}(K)`) for the exterior of the strands in `C`. For `r = 2` this is the
exterior of two parallel strands, `H(K) = H_2(K)`.

Base at a point `x₀` on `∂N` at the bottom face. Let `a₁, …, a_r` be the meridians of the strands
in the bottom face based at `x₀` (in the punctured disc `D²_{1/2} ∖ {qⱼ}`), `μ` the positive
meridian `∂D²_{1/2} × {0}` of `K` at `x₀`, and `λ` the preferred longitude of `cl(K)` at `x₀`
(the framing push-off on `∂N` from bottom to top, followed by a return path from the top face to
`x₀` along `∂C` outside `N`). Prove:

1. **The amalgam.** `H_{r,f}(K)` is the union of `C ∖ int N` and `N` minus the strands along the
   annulus `∂D²_{1/2} × [0, 1]`, and GraphsOfSpaces 6.2 with 2.1's complement gives
   `π₁(H_{r,f}(K)) ≅ Fᵣ ∗_ℤ π₁(X_{cl(K)})`, the edge generator going to `a₁ ⋯ a_r` in
   `Fᵣ = π₁((D²_{1/2} ∖ {qⱼ}) × [0, 1])` and to `μ`. Neither the framing `f` nor `K` enters the
   factors; they enter the peripheral words of item 3. For `r = 2` this is
   `F(a, b) ∗_{ab = μ} π₁(X_{cl(K)})`.
2. **Injectivity.** Both factors embed: `a₁ ⋯ aᵣ` has infinite order
   in `Fᵣ`, `μ` has infinite order in the knot group (its image in `H₁ = ℤ` is a generator), and
   Mathlib's `Monoid.PushoutI.of_injective` applies. In particular `π₁(H(K))` is free iff `cl(K)` is
   the unknot (for nontrivial `cl(K)` the factor `π₁(X_{cl(K)})` contains `ℤ²`, GeometricTopology
   8.1 and Layer 5.1, and subgroups of free groups are free).
3. **Peripheral words.** In path order, the top meridians of the strands, based at `x₀` through the
   return path, are `λ_f⁻¹ aⱼ λ_f` with `λ_f = λ μ^f`; the bottom and top meridians of the
   whole bundle are `μ` and `λ_f⁻¹ μ λ_f = μ`. For `r = 2` and `f = 0`, a simple closed curve on
   `∂C ∖ (endpoints)` separating the two endpoints of the first strand from those of the second
   represents, with suitable orientation and basing, `a (λ⁻¹ a λ)⁻¹ = a λ⁻¹ a⁻¹ λ = [a, λ⁻¹]`.
4. **Naturality.** The isomorphism of item 1 is natural in relative isotopies of `K`, and for the
   concatenation of long knots it is compatible with the amalgam decomposition of the connected
   sum (GeometricTopology 4.4.8, Hypothesis 4.4.8b's shared-meridian amalgamation).

**Checks.**
- *Unknot.* For `K` the axis, `π₁(X_U) = ℤ` generated by `μ`, so `F(a, b) ∗_{ab = μ} ℤ = F(a, b)`:
  the exterior of two unknotted parallel strands is a genus-two handlebody (1.2), and `λ = 1`, so
  the top meridians equal the bottom ones.
- *Abelianization.* `π₁(H(K))^{ab} = ℤ²` on `a, b`, as 1.2 requires for two arcs; the knot group
  contributes only `μ = a + b`.
- *Trefoil.* For the trefoil, `λ` and `μ = ab` generate a copy of `ℤ²` in `π₁(H(K))`, so
  `π₁(H(K))` is not free. The word `a λ⁻¹ a⁻¹ λ` is nontrivial by the normal form for amalgams: it
  alternates between `F(a, b) ∖ ⟨ab⟩` and `π₁(X_K) ∖ ⟨μ⟩`. Its image under the homomorphism
  `π₁(H(K)) → π₁(X_K)`, `a ↦ μ`, `b ↦ 1` (well defined since it sends `ab` to `μ`), is
  `[μ, λ⁻¹] = 1`, so that homomorphism does not detect it.

*Needs:* §§1.2, 2.1, 3.1; GraphsOfSpaces 6.2 (amalgam for gluing along a collared
boundary piece); GeometricTopology 1.5, 5.1, 8.1; Mathlib `Monoid.PushoutI`,
`Monoid.PushoutI.of_injective`, `FreeGroup`.

## Layer 4: torus-knot groups

### 4.1 The torus-knot group

For coprime integers `p, q`, `TauCeti.torusKnot p q` is `z ↦ (zᵖ, z^q)/√2` on the Clifford torus
`|z| = |w| = 1/√2` of `S³ ⊂ ℂ²`. The torus splits `S³` into the solid tori `V₁ = {|z| ≥ |w|}`
with core `{w = 0}` and `V₂ = {|z| ≤ |w|}` with core `{z = 0}`. Let `u` and `v` be the classes of
the cores of `V₁` and `V₂`, oriented by increasing argument of `z` and of `w`, joined to a base
point on the torus off the knot. Prove:

- **presentation**: `π₁(X_{T(p,q)}) ≅ ⟨u, v | uᵖ = v^q⟩` (`TorusKnotGroup`,
  `nonempty_knotGroup_torusKnot_mulEquiv`), by GraphsOfSpaces 6.2 applied to the
  decomposition of the exterior into `V₁` and `V₂` minus a neighbourhood of the knot, which meet in
  an annulus whose core is homotopic to `uᵖ` in `V₁` and to `v^q` in `V₂` (Hatcher, *Algebraic
  Topology*, Example 1.24; Rolfsen, §3.C); the case `|p| = 1` or `|q| = 1` gives `ℤ`, matching
  GeometricTopology 4.11's unknot statement;
- **abelianization**: `u ↦ q`, `v ↦ p` is the isomorphism `H₁ ≅ ℤ` sending the positive meridian to
  `1`;
- **meridian**: for any integers `c, d` with `pc + qd = 1`, a positive meridian is conjugate to
  `v^c u^d`; the conjugacy class does not depend on `(c, d)`, since changing `(c, d)` to
  `(c + kq, d − kp)` multiplies by the central `v^{kq} u^{−kp} = 1`, and it is the one whose
  image in `H₁` is `1` among the classes `v^c u^d` (Burde–Zieschang, Proposition 3.28(b));
- **longitude**: `h = uᵖ = v^q` is central and is the class of a parallel copy of the knot on the
  Clifford torus, which has linking number `pq` with the knot; so the preferred longitude is
  `λ = h μ^{−pq}`, the class `h` has slope `pq μ + λ`, and the peripheral subgroup is
  `⟨μ, h⟩ ≅ ℤ²`;
- **symmetries**: the presentations of `T(p, q)`, `T(q, p)`, `T(p, −q)` and `T(−p, −q)` are related
  by the generator maps induced by GeometricTopology 4.11's isotopy `T(p, q) ≅ T(q, p)`, mirror and
  reversal (`TauCeti.mirror_torusKnot`, `TauCeti.reverse_torusKnot`), with their effect on `μ` and
  `λ`; the trefoil `TauCeti.rightHandedTrefoil = torusKnot 2 3` has group `⟨u, v | u² = v³⟩`,
  compared with GeometricTopology 4.4.9's `⟨x, y | xyx = yxy⟩` by `u = xyx`, `v = xy`.

**Checks.**
- *Trefoil words.* `u = xyx`, `v = xy` and `x = v⁻¹u`, `y = u⁻¹v²` are inverse maps between
  `⟨x, y | xyx = yxy⟩` and `⟨u, v | u² = v³⟩` (by evaluation).
- *Longitude.* For `(p, q) = (2, 3)`, `λ = u² μ^{−6}` has image `6 − 6 = 0` in `H₁`, while `u² μ^{−5}`
  has image `1` (by evaluation); this agrees with GeometricTopology 4.4.9's `λ₊ = z x⁻⁶`, with
  `z = (xy)³ = u²`.
- *Cinquefoil.* `(p, q) = (2, 5)` recovers GeometricTopology 4.4.7's group `⟨a, b | a² = b⁵⟩`.
- *Wrong meridian.* `u` itself has image `q` in `H₁`, so for `|q| ≥ 2` it is not a meridian.

*Needs:* GraphsOfSpaces 6.2; GeometricTopology 4.4.7, 4.4.9, 4.11, 5.1; Tau Ceti `TauCeti.torusKnot`,
`TauCeti.rightHandedTrefoil_eq_torusKnot`, `TauCeti.mirror_torusKnot`, `TauCeti.reverse_torusKnot`,
`TauCeti.SmoothCircleEmbedding.KnotGroup`; Mathlib `PresentedGroup`.

### 4.2 Centre, central quotient and recognition (restated from GeometricTopology 8.5.2)

GeometricTopology 8.5.2 owns these group-theoretic facts (its "torus knots" item: from
`⟨u, v | uᵖ = v^q⟩` recover the centre, the quotient `C_|p| ∗ C_|q|` and the unordered pair
`|p|, |q|`). They are restated here in the local notation of 4.1, for use in Layers 4 and 5, and
are not targets of this roadmap: for coprime `p, q ≥ 2`, the quotient of `⟨u, v | uᵖ = v^q⟩` by
`⟨uᵖ⟩` is the free product `C_p ∗ C_q` (Mathlib `Monoid.Coprod`), which has trivial centre, so the
centre is exactly `⟨uᵖ⟩`, infinite cyclic; the unordered pair `{p, q}` is determined by the group,
as the maximal orders of torsion elements of `C_p ∗ C_q`; consequently `T(p, q)` and `T(p', q')`
have isomorphic groups iff `{|p|, |q|} = {|p'|, |q'|}`.

**Checks.**
- *Modular group.* For `(2, 3)` the central quotient is `C₂ ∗ C₃ ≅ PSL₂(ℤ)` and the trefoil group is
  the braid group `B₃` (GeometricTopology 4.4.9's `xyx = yxy`), with centre generated by
  `(xy)³ = Δ²`.
- *Coprimality matters.* `⟨u, v | u² = v²⟩` is the Klein bottle group, whose centre `⟨u²⟩` has
  quotient `C₂ ∗ C₂`, infinite dihedral; it is not a knot group, its abelianization being
  `ℤ ⊕ ℤ/2`.

*Needs:* §4.1; GeometricTopology 8.5.2.

### 4.3 Cable-space groups

For the cable space `C(p, q)` of the Conventions prove, for every `q ≥ 1` (the case `q = 1` being
`T² × [0, 1]`, see the Checks), the presentation relative to its two boundary tori: with `x` the core of the
inner solid torus `|z| ≤ 1/2` of `V` and `m, l` the meridian `μ_V` and longitude `λ_V` of the
outer torus, joined to a base point on the concentric torus,
`π₁(C(p, q)) ≅ ⟨x, m, l | [m, l] = 1, x^q = m^p l^q⟩`, by GraphsOfSpaces 6.2 applied
to the inner solid torus and the collar `T² × [1/2, 1]` minus the cable curve, glued along an
annulus whose core is `x^q` on one side and `m^p l^q` on the other. Prove:

- the outer peripheral subgroup is `⟨m, l⟩ ≅ ℤ²`, the inner one (the boundary of the neighbourhood
  of the cable curve) is generated by the meridian of the cable curve and `x^q`, and the
  class `x^q` is central;
- filling the outer torus along `l` (the solid torus `S³ ∖ ι_V(int V)`, whose meridian is `λ_V`)
  gives `⟨x, m | x^q = m^p⟩`, the group of `T(q, p)` of 4.1 with `u = x`, `v = m`.

**Checks.**
- *`q = 1`.* For `q = 1` the cable curve is isotopic to the core of `V` and the presentation
  becomes `⟨x, m, l | [m, l], x = m^p l⟩ ≅ ℤ²`, the group of `T² × [0, 1]`.
- *Winding.* `H₁(C(p, q)) = ℤ³/(q x − p m − q l) ≅ ℤ²`, the relation vector being primitive; in
  `H₁(V ∖ K) = ℤ μ_K ⊕ ℤ λ_V` the meridian `m = μ_V` is `q μ_K`, since a meridian disc of `V` meets
  the cable curve `q` times with the same sign: winding number `q`.

*Needs:* §4.1; GraphsOfSpaces 6.2.

## Layer 5: satellites

### 5.1 Pattern spaces and incompressibility

For a pattern `P ⊂ V`, the **pattern space** is `V ∖ int N(P)`; under `ι_V` it is the exterior of
the pattern link `ι_V(P) ∪ A` (GeometricTopology 5.1), with `∂V` the boundary torus of `A`. Prove:

- **the standard embedding**: `ι_V` is a smooth embedding onto `{|z| ≤ |w|}`, `λ_V` has linking
  number `0` with the core `{z = 0}` and `μ_V` is a positive meridian of it, and on `∂V` the curve
  `μ_A` is isotopic to `λ_V` and `λ_A` to `μ_V`, with orientations as pinned in the Conventions;
- **pattern incompressibility**: `π₁(∂V) → π₁(V ∖ int N(P))` is injective iff `w_geom(P) ≥ 1`. A
  compressing disc would have boundary an essential curve of `∂V` bounding a disc in `V`, so a
  meridian, and the disc would be a meridian disc missing `P`; conversely injectivity follows from
  the loop theorem (GeometricTopology 8.1);
- **companion incompressibility**: `π₁(∂X_J) → π₁(X_J)` is injective iff `J` is nontrivial: the
  meridian has infinite order in `H₁`, a compressing disc would have to be bounded by the
  longitude (the only primitive class vanishing in `H₁(X_J)`, GeometricTopology 5.1), and then `J`
  bounds a disc; the converse is GeometricTopology 8.1's loop theorem;
- **essentiality of the companion torus**: if `J` is nontrivial, `w_geom(P) ≥ 1` and `P` is not
  isotopic in `V` to the core, the companion torus `h(∂V)` is incompressible and not boundary
  parallel in `X_{P(J)}`. For Whitehead patterns this is GeometricTopology 4.11's essential
  companion torus, which this bullet generalizes to every pattern.

**Checks.**
- *Unknotted pattern.* For `P` contained in a ball in `V`, `w_geom = 0`, `μ_V` bounds a disc in
  `V ∖ P`, and `π₁(∂V) → π₁(V ∖ P)` kills `μ_V`.
- *Core.* For `P` the core, `V ∖ int N(P) ≅ T² × [0, 1]` and both boundary tori are incompressible,
  but the torus is boundary parallel, so it is not essential; then `P(J) = J`.
- *Whitehead pattern.* `w(W) = 0` but `w_geom(W) = 2` (GeometricTopology 4.11), so its pattern space
  has incompressible outer torus although `W` is null-homologous in `V`.

*Needs:* GeometricTopology 4.11 (patterns, wrapping and winding), 5.1, 8.1; Tau Ceti
`TauCeti.SolidTorus`, `TauCeti.linkExterior`, `TauCeti.IsIncompressible`.

### 5.2 The satellite exterior and its group

Prove:

1. **Decomposition.** `X_{P(J)} = h(V ∖ int N(P)) ∪ X_J`, glued along `h(∂V) = ∂X_J`, and through
   `ι_V` this is `X_{ι_V(P) ∪ A} ∪ X_J` glued by the boundary homeomorphism sending `μ_A` to `λ_J`
   and `λ_A` to `μ_J` (GeometricTopology 1.3's gluing along boundary tori); the result depends up to diffeomorphism only on the
   isotopy class of `P` in `V` and the knot type of `J`.
2. **The amalgam.** With a base point on the companion torus,
   `π₁(X_{P(J)}) ≅ π₁(X_{ι_V(P) ∪ A}) ∗_{ℤ²} π₁(X_J)` (Mathlib `Monoid.PushoutI` over the two
   vertices), the edge group `π₁(T²) = ⟨μ_V, λ_V⟩` going to `⟨λ_A, μ_A⟩` and to `⟨μ_J, λ_J⟩`, by
   GraphsOfSpaces 6.2; no injectivity hypothesis.
3. **Injectivity.** If `J` is nontrivial and `w_geom(P) ≥ 1`, both edge maps are injective (5.1),
   both factors and the edge group embed in `π₁(X_{P(J)})` (GraphsOfSpaces 5.1, Tau
   Ceti `TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`).
4. **Peripheral structure.** The meridian of `P(J)` is the meridian of `ι_V(P)` in the pattern
   factor; the preferred longitude of `P(J)` is the image of the preferred longitude of `ι_V(P)`,
   because a Seifert-framed companion embedding preserves linking numbers of curves in `V`.
5. **Abelianization.** `H₁(X_{P(J)}) = ℤ`, and the abelianization restricts on `π₁(X_J)` to `w(P)`
   times its abelianization: `μ_J`, identified with `λ_A`, is homologous to `w(P)` meridians of
   `P`.

**Checks.**
- *Unknot companion.* For `J = U`, `π₁(X_U) = ℤ = ⟨μ_U⟩` and `λ_U = 1`, so the amalgam kills `μ_A`
  and returns `π₁(X_{ι_V(P)})`, the group of `P(U)`: the edge map into `π₁(X_U)` is not injective.
- *Connected sum.* For a pattern of wrapping number `1` (the core with a local knot `K` tied in it),
  `P(J) = K # J`, and the amalgam reduces to the shared-meridian amalgamation of GeometricTopology
  4.4.8's Hypothesis 4.4.8b.

*Needs:* §5.1; GraphsOfSpaces 5.1, 6.2; GeometricTopology 1.3, 4.11, 5.1; Tau Ceti `TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`;
Mathlib `Monoid.PushoutI`.

### 5.3 Nontriviality and Schubert's genus formula

Prove:

- **nontriviality**: if `J` is nontrivial and `w_geom(P) ≥ 1`, then `P(J)` is not the unknot: by
  5.2 its group contains `π₁(∂X_J) ≅ ℤ²`, while the unknot has group `ℤ` (this is a group-theoretic
  proof; GeometricTopology 4.11's bridge-number bound `br(P(J)) ≥ w_geom(P) br(J) ≥ 2` gives it too);
- **relative Seifert surfaces**: for a pattern `P` with winding number `w`, a relative Seifert
  surface is a compact connected oriented surface `S ⊂ V` with `int S ∩ P = ∅` and `∂S = P ∪ c`,
  `c ⊂ ∂V` the union of `|w|` disjoint coherently oriented curves isotopic in `∂V` to `λ_V`; such
  surfaces exist (`[P] − w[λ_V] = 0` in `H₁(V) = ℤ`, which `[λ_V]` generates, and GeometricTopology
  4.3's construction of Seifert surfaces applies relatively); `g(V, P)` is the least genus;
- **Schubert's theorem**: for nontrivial `J` and `w_geom(P) ≥ 1`,
  `g(P(J)) = g(V, P) + |w(P)| g(J)` (Schubert 1953; Schultens, Theorem 2). The
  inequality `≤` glues a minimal relative Seifert surface to `|w|` parallel copies of a minimal
  Seifert surface of `J`. For `≥`, put a minimal Seifert surface `F` of `P(J)` transverse to the
  companion torus `T`, remove inessential intersection curves by compressions and isotopies (`F`
  minimal, `T` incompressible on both sides by 5.1), so that `F ∩ T` consists of curves parallel
  to `λ_J` (curves on `T` null-homologous in `X_J`), and count: `F ∩ X_J` is a union of Seifert
  surfaces of `J` (in number at least `|w|`, with signs summing to `w`) and `F ∩ h(V)` is a
  relative Seifert surface after tubing off oppositely oriented pairs;
- **cables**: `g(C_{p,q}(J)) = q g(J) + (|p| − 1)(q − 1)/2` for nontrivial `J`, the cable pattern
  having relative genus `(|p| − 1)(q − 1)/2`: for the upper bound, the pattern is the closure in
  `V` of the `q`-strand braid `(σ₁ ⋯ σ_{q−1})^p`, and Seifert's algorithm in `V`, with each of the
  `q` Seifert circles joined to a copy of `λ_V` on `∂V` by a radial annulus and `|p|(q − 1)` bands
  at the crossings, gives a relative Seifert surface of Euler characteristic `−|p|(q − 1)` with
  `q + 1` boundary components, of genus `(|p| − 1)(q − 1)/2`; the lower bound is the case `J = T(2, 3)` of the theorem
  compared with the torus-knot genus of GeometricTopology 4.11 through 5.4's Alexander polynomial
  breadth.

**Checks.**
- *Whitehead doubles.* The Whitehead pattern has relative genus `1` (the punctured torus of
  GeometricTopology 4.11 lies in `V`), so for nontrivial `J` the theorem gives
  `g(W_(ε,m)(J)) = 1`, agreeing with GeometricTopology 4.11, which owns that result.
- *Unknot companion fails.* For `J = U` the formula would give `g(P(U)) = g(V, P)`, which fails for
  the Whitehead pattern: `W_(+,0)(U)` is the unknot (GeometricTopology 4.11.2), of genus `0`, while
  `g(V, W) = 1`.
- *A cable of the trefoil.* For `(p, q) = (3, 2)` and `T` the trefoil,
  `g(C_{3,2}(T)) = 2 · 1 + (3 − 1)(2 − 1)/2 = 3`, matching the breadth `6` of 5.4's Check.
- *Winding one.* For `q = 1` the cable pattern is isotopic to the core, its relative genus is `0`,
  and the formula returns `g(J)`.

*Needs:* §§5.1–5.2; GeometricTopology 4.3, 4.3.4 (compression, genus), 4.11, 8.1.

### 5.4 Seifert's formula for the Alexander polynomial

Prove `Δ_{P(J)}(t) ≐ Δ_{P(U)}(t) · Δ_J(t^{w(P)})` (Seifert 1950; Lickorish, Theorem 6.15, as restated in McConkey–Seaton, Introduction, equation (1)), with `≐`
equality up to the units `±tᵏ` of `ℤ[t^{±1}]`, and with GeometricTopology 4.4's Conway
normalization equality on the nose. Route: the map `π₁(X_J) → ℤ` induced by
the abelianization of `X_{P(J)}` is `w` times the abelianization of `X_J` (5.2), so the preimage of
`X_J` in the infinite cyclic cover of `X_{P(J)}` is `|w|` copies of the infinite cyclic cover of
`X_J` when `w ≠ 0`, and `ℤ` copies of `X_J` when `w = 0`; and the Mayer–Vietoris sequence of the decomposition 5.2 over
`ℤ[t^{±1}]` gives `H₁(X̃_{P(J)}) ≅ H₁(X̃_{P(U)}) ⊕ H₁(X̃_J) ⊗_{ℤ[s^{±1}]} ℤ[t^{±1}]` with
`s = t^w`; for `w = 0` the second summand is `H₁(X̃_J)/(s − 1) = 0` tensored trivially, and the
order is `Δ_J(1) = 1`.

**Checks.**
- *Untwisted doubles.* For `w = 0`, `Δ_{P(J)} = Δ_{P(U)}`; for the untwisted Whitehead double this is
  `1`, matching GeometricTopology 4.11.2's `Δ_(ε,0) = 1`.
- *Cable of a trefoil.* `Δ_{C_{3,2}(T)}(t) = Δ_{T(3,2)}(t) · Δ_T(t²) = (t − 1 + t⁻¹)(t² − 1 + t⁻²)`, of
  breadth `6 = 2 g(C_{3,2}(T))`, consistent with 5.3.

*Needs:* §5.2; GeometricTopology 4.4 (Alexander modules, normalization); Tau Ceti
`TauCeti.KnotTheory.alexander`.

### 5.5 Iterated satellites

A **satellite tower** is a sequence of patterns `P₁, …, P_r` with `P_{i+1}(…)` formed inside the
solid torus neighbourhood of `Pᵢ`; the iterated satellite `P_r(⋯(P₁(J)))` has the nested companion
tori `T₁, …, T_r`. Prove that its exterior is the total space, up to homotopy, of a graph of spaces
over a path with vertex spaces the pattern spaces and `X_J` and edge spaces the tori
(GraphsOfSpaces 6.1), so its group is the iterated amalgam over `ℤ²`, with all vertex
groups embedded when `J` is nontrivial and every `w_geom(Pᵢ) ≥ 1`.

**Checks.**
- *Iterated cable.* `C_{p₂,q₂}(C_{p₁,q₁}(U))`, `q₁, q₂ ≥ 2`, has group
  `⟨x₁, m₁ | x₁^{q₁} = m₁^{p₁}⟩ ∗_{ℤ²} π₁(C(p₂, q₂))` (4.3), the companion meridian `μ₁`
  (conjugate to `m₁^c x₁^d` with `q₁c + p₁d = 1`, by 4.1 applied to `T(q₁, p₁)`) identified with `m₂ = μ_V` and the companion
  longitude `x₁^{q₁} μ₁^{−p₁q₁}` with `l₂ = λ_V`.

*Needs:* §§5.2, 4.1, 4.3; GraphsOfSpaces 6.1.

## Layer 6: twist and double twist knots

### 6.1 The links `J(k, l)` and their two-bridge form

Realize `J(k, l)` (Conventions) as a smooth link in `S³` through GeometricTopology 4.2's realized
diagrams and 4.10.1's twist and gluing operations: it is the closure of the four-ended tangle
obtained by gluing a horizontal twist tangle of `k` half twists to a vertical one of `l` half
twists, as drawn. Prove:

- `J(k, l)` is a knot iff `kl` is even, and a two-component link otherwise;
- `J(k, l) ≅ J(l, k)` (by a rotation of `S³`), `J(−k, −l)` is the mirror of `J(k, l)`, and for even
  `l` a rotation carries `J(k, l)` to its reverse;
- `J(k, 0)` and `J(0, l)` are unknots, and for `l` even `J(±1, l)` is the two-strand torus knot
  `T(2, m)` with `|m| = |l ∓ 1|` (its fraction has `q ≡ ±1 (mod p)` by the rule below);
- `J(2, l) ≅ J(−2, l − 1)` for every `l`, so the twist knots are the `J(2, 2n)`, `n ∈ ℤ`;
- **two-bridge form**: for nonzero `k, l` with `kl` even, `J(k, l)` is the two-bridge knot whose
  fraction `p/q`, in the normalization of Macasieb–Petersen–van Luijk §2.2.1 (`p, q` odd coprime,
  `−p < q ≤ p`), is determined by `q/p ≡ l/(1 − kl)` in `ℚ/ℤ`, with `p = |kl − 1|`, by the
  explicit 4-plat comparisons of MPvL §2.3 (`[1, k − 2, 1, l − 2, 1]` for `k, l > 2`,
  `[1, k − 1, −l]` for `k > 1 > 0 > l`, `[−k, l − 1, 1]` for `k < 0 < 1 < l`,
  `[−k − 1, 1, −l − 1]` for `k, l < −1`, and direct moves for small `|k|`, `|l|`); and compare that
  normalization with GeometricTopology 4.4.8's `K(p, q)` and 4.10's fractions by a marked tangle
  comparison, recording the resulting dictionary, mirror included, as a lemma;
- **twisting**: let `A_l` be an unknotted circle bounding a disc meeting `J(k, l)` in two points,
  one on each strand of the `l`-box; `n` right-handed full twists along that disc carry `J(k, l)`
  to `J(k, l + 2n)`. The link `J(k, l) ∪ A_l` and its exterior are the input of the surgery
  description of the family `n ↦ J(k, l + 2n)` through GeometricTopology 5.2's twisting identity
  for `1/n` surgery on an unknot.

**Checks.**
- *Small cases.* `J(2, 2)` is a trefoil and `J(2, −2)` is the figure-eight knot (MPvL §1); their
  determinants are `|2·2 − 1| = 3` and `|2·(−2) − 1| = 5`.
- *Determinant.* For `kl` even the determinant of `J(k, l)` is `|kl − 1|`: `J(4, 2)` has `7` (it is
  `5₂`), `J(2, −4)` has `9` (it is `6₁`), `J(4, 0)` has `1`.
- *Twist knots.* `J(2, 4)` and `J(−2, 3)` give the same fraction by the MPvL rule:
  `4/(1 − 8) = −4/7` and `3/(1 + 6) = 3/7`, and `−4/7 ≡ 3/7` in `ℚ/ℤ`.

*Needs:* GeometricTopology 4.2 (realized diagrams, mirror and reversal), 4.4.8 (marked two-bridge
diagrams), 4.10, 4.10.1 (twist tangles, gluing, closures), 5.2 (twisting along an unknot).

### 6.2 Wirtinger and two-generator presentations

Prove, with `a`, `b` the meridians of the two bridges of the diagram (MPvL §2.3, Figure 4) and
`J(k, l)` oriented so that `a` is a positive meridian, in path order:

- the **Wirtinger presentation** of `J(k, l)` from its `|k| + |l|` crossings, with GeometricTopology
  4.4's convention for crossing relations, is a presentation of the knot group (the loops read as
  in Rolfsen, §3.D, and MPvL §2.3, Figure 4);
- **even `l = 2n`**: `π₁(X_{J(k, 2n)}) ≅ ⟨a, b | a wₖⁿ = wₖⁿ b⟩` with `wₖ = (ab⁻¹)ᵐ(a⁻¹b)ᵐ` for
  `k = 2m` and `wₖ = (ab⁻¹)ᵐ ab (a⁻¹b)ᵐ` for `k = 2m + 1` (`doubleTwistWord`, `DoubleTwistGroup`;
  MPvL §2.3, equations (4)–(5), citing Hoste–Shanahan, Proposition 1), by Tietze moves from the Wirtinger presentation:
  the meridians of each twist box are expressed as conjugates of `a` and `b` by powers of the box
  word, and one closing relation is redundant (GeometricTopology 4.4.8's argument); here `b` is a
  positive meridian too, the relator abelianizing to `a − b`;
- **odd `l = 2n + 1`**: `π₁(X_{J(k, 2n + 1)}) ≅ ⟨a, b | a wₖⁿ b = wₖⁿ⁺¹⟩` (MPvL §2.3, equation (6)) for `k` even;
  here `b⁻¹`, not `b`, is a positive meridian: `wₖ` has exponent sum `0` in `a` and in `b`, so the
  relator abelianizes to `a + b` and `H₁ = ℤ` receives `a ↦ 1`, `b ↦ −1` (MPvL §2.3, where the
  isomorphism with the Schubert-form presentation sends `b` to `b⁻¹` for odd `l`);
- comparison with GeometricTopology 4.4.8's `G(p, q) = ⟨a, b | aW = Wb⟩` under the dictionary of
  6.1, by an explicit isomorphism carrying meridians to meridians;
- for even `l`, `a` and `b` are conjugate (the relation says `b = wₖ⁻ⁿ a wₖⁿ`); for odd `l` and
  `k = 2m`, `a` and `b⁻¹` are conjugate: the relation says `b⁻¹ = wₖ^{−(n+1)} a wₖⁿ`, and since
  `(ab⁻¹)ᵐ a (a⁻¹b)ᵐ = a` in `F(a, b)` this is `g⁻¹ a g` with `g = (a⁻¹b)ᵐ wₖⁿ`. In both cases
  either generator normally generates.

**Checks.**
- *Unknot.* For `l = 0` the relation is `a = b` and the group is `ℤ`, matching `J(k, 0)` unknotted.
- *Trefoil.* For `(k, n) = (2, 1)`, `w₂ = ab⁻¹a⁻¹b` and the relation `a w₂ = w₂ b` is equivalent to
  `aba = bab`; for `(k, n) = (2, −1)` it gives the figure-eight group.
- *Odd `k`.* `w₁ = ab` and `⟨a, b | a (ab)ⁿ = (ab)ⁿ b⟩`; for `n = 1`, `a·ab = ab·b` gives `a = b`,
  the group `ℤ` of the unknot `J(1, 2)`.
- *Odd `l`.* For `(k, l) = (2, 1)` (`n = 0`) the relation `ab = w₂ = ab⁻¹a⁻¹b` gives `a = b⁻¹`
  and the group `ℤ` of the unknot `J(2, 1) ≅ J(−2, 0)` (6.1); `b` maps to `−1` in `H₁`, so it is
  not a positive meridian.

*Needs:* §6.1; GeometricTopology 4.4 (Wirtinger presentation), 4.4.8; Mathlib `PresentedGroup`,
`FreeGroup`; Tau Ceti `TauCeti.SmoothCircleEmbedding.KnotGroup`.

### 6.3 Seifert surfaces, Alexander polynomial and genus

For `k = 2m`, `l = 2n`, `J(2m, 2n)` bounds the plumbing of an unknotted annulus with `m` full
twists and one with `n` full twists. Prove:

- its Seifert matrix in GeometricTopology's convention is congruent to `[[ε m, 1], [0, ε n]]` or its
  transpose for a sign `ε = ±1` fixed by the conventions, computed in the target;
- `Δ_{J(2m, 2n)}(t) = mn t + (1 − 2mn) + mn t⁻¹` (MPvL Lemma 7.3(1), up to the unit `t`), so the
  determinant is `|4mn − 1|`, the genus is `1` when `mn ≠ 0` (breadth `2`, GeometricTopology 4.3),
  and `|σ| = 2` when `mn > 0`, `σ = 0` when `mn ≤ 0` (GeometricTopology 6.2); this closed form
  agrees, through the dictionary of 6.1, with the polynomial that GeometricTopology 4.4.8 item 3
  computes for every two-bridge knot, which is the comparison to prove;
- `J(2m, 2n)` is fibred iff `|mn| ≤ 1` (an alternating knot is fibred iff its Alexander polynomial
  is monic, Burde–Zieschang, Proposition 13.26(c); every two-bridge knot has an alternating diagram,
  its 4-plat with continued fraction entries of one sign, Burde–Zieschang, Propositions 12.13 and
  12.15), so the
  nontrivial fibred ones among them are the trefoils and the figure-eight, and for `mn = 0` the knot
  is the unknot, fibred by a disc (compare MPvL §7, after Lemma 7.3).

**Checks.**
- *Values.* `J(2, 2)`: `t − 1 + t⁻¹`; `J(2, −2)`: `−t + 3 − t⁻¹`; `J(2, 4)`: `2t − 3 + 2t⁻¹`; `J(4, 2)`:
  `2t − 3 + 2t⁻¹`; `J(4, −2)`: `−2t + 5 − 2t⁻¹` (by evaluation; `J(2, 4)` and `J(4, 2)` are the same
  knot by symmetry).

*Needs:* §6.1; GeometricTopology 4.3, 4.4, 4.4.8, 6.2.

### 6.4 Riley's polynomial

For a word `v ∈ F(a, b)` and a commutative ring `R`, let `ρ_{λ,u}` be the homomorphism
`a ↦ A(λ)`, `b ↦ B(λ, u)` (`rileyRep`) and define the **Riley value**
`F_v(λ, u) = V₁₁ + (λ⁻¹ − λ) V₁₂`, `V = ρ_{λ,u}(v)` (`rileyValue`). Prove:

1. **Riley normal form.** For a field `K` and a group `G` generated by two conjugate elements `a, b`,
   every representation `ρ : G → SL₂(K̄)` with `ρ(a)ρ(b) ≠ ρ(b)ρ(a)` is conjugate in `SL₂(K̄)` to
   `ρ_{λ,u}` for some `λ ∈ K̄ˣ`, `u ∈ K̄`, with `λ + λ⁻¹ = tr ρ(a)` and `u = tr ρ(a b⁻¹) − 2` (MPvL Proposition 2.1;
   `exists_conj_rileyA_rileyB`). The pairs `(λ, u)` and `(λ⁻¹, u)` give representations with the
   same character; when `ρ_{λ,u}` factors through `G` and `u ≠ 0` they are conjugate in
   `SL₂(K̄)`, and for `u = 0`, `λ² ≠ 1` they are not conjugate even in `GL₂(K̄)`. A `ρ_{λ,u}` that
   factors through `G` is irreducible iff `u ≠ 0`; on the free group `F(a, b)` this fails, since
   `ρ_{λ,u}` is reducible also at `u = λ² + λ⁻² − 2`.
2. **Riley's criterion.** For the two-bridge word `v` of a relation `v a = b v` in which the
   exponents of `v` are palindromic (in particular `v = wₖ⁻ⁿ` for `J(k, 2n)`),
   `ρ(v) A − B ρ(v) = F_v · (A − B)` over `ℤ[λ^{±1}, u]`, where `A − B = [[0, 1], [u, 0]]`, so the
   four entries of `ρ(v) A − B ρ(v)` generate the ideal `(F_v)`; and, since
   `ρ(v) (A − B) ρ(v) = A − B` (from `V₂₁ = −u V₁₂` and `det V = 1`), also
   `A ρ(v)⁻¹ − ρ(v)⁻¹ B = F_v · (A − B)`, whose `(1, 2)` entry is `F_v`. Route: the
   anti-automorphism of `F(a, b)` that reverses words and exchanges `a` and `b` fixes `v` (on an
   alternating word of even length
   in `a^{±1}`, `b^{±1}` it reverses the exponent sequence, and it fixes `wₖ`, exchanging `(ab⁻¹)ᵐ`
   with `(a⁻¹b)ᵐ` and fixing `ab`); `D = diag(1, −u)` satisfies `D Aᵀ = B D` and `D Bᵀ = A D`, so
   `D ρ(v)ᵀ = ρ(v) D`, that is `V₂₁ = −u V₁₂`, and multiplying out `ρ(v) A − B ρ(v)` gives the
   identity. Over `ℚ` the ideal statement is MPvL Proposition 2.2, whose proof cites Riley 1984,
   Theorem 1, and for `v = wₖ⁻ⁿ` MPvL Proposition 3.7. For `v = wₖ⁻ⁿ` the criterion also follows
   from the third double-twist identity of SurfaceGroupCharacterVarieties §0.7,
   `A ρ(wₖ)ⁿ − ρ(wₖ)ⁿ B = c (A − B)` over every commutative ring, whose scalar `c` is the `(1, 2)`
   entry just named. Hence for every commutative ring `R`, `λ ∈ Rˣ` and `u ∈ R`, `ρ_{λ,u}` factors
   through `⟨a, b | va = bv⟩` iff `F_v(λ, u) = 0` (`exists_lift_doubleTwist_iff` for `v = wₖ⁻ⁿ`).
3. **Integrality and symmetry.** `F_v ∈ ℤ[u, y]` with `y = λ² + λ⁻²`
   (`exists_mvPolynomial_rileyValue_doubleTwist` for `v = wₖ⁻ⁿ`; MPvL Proposition 2.2 gives
   `F_v ∈ ℚ[u, y]`, and integrality follows since `F_v ∈ ℤ[λ^{±1}, u]`), so it is invariant under
   `λ ↦ λ⁻¹` and under `λ ↦ −λ`; for a two-bridge knot with determinant `p` it has degree `(p − 1)/2`
   in `u` with leading coefficient `±1`.
4. **Reducible representations.** `F_v(λ, 0) = ±Δ(λ²)`, `Δ` the Conway-normalized Alexander
   polynomial: the reducible nonabelian representations occur exactly at the roots of `Δ(λ²)`.
   Proof: at `u = 0` the image is upper triangular, and the `(1, 2)` entry of the relation is the
   Fox derivative of GeometricTopology 4.4.8 item 3 evaluated at `t = λ²`.
5. **The Chebyshev recursion for `J(k, 2n)`.** With `S_j = Polynomial.Chebyshev.S` (`S₋₁ = 0`,
   `S₀ = 1`, `S_{j+1}(z) = z S_j(z) − S_{j−1}(z)`, extended to all `j ∈ ℤ` by Mathlib),
   `zₖ = tr ρ(wₖ)` and `eₖ` the `(1, 2)` entry of `A ρ(wₖ) − ρ(wₖ) B`, the Chebyshev power identity
   `ρ(wₖ)ⁿ = S_{n−1}(zₖ) ρ(wₖ) − S_{n−2}(zₖ) I` (SurfaceGroupCharacterVarieties §0.4) gives that
   the `(1, 2)` entry of
   `A ρ(wₖ)ⁿ − ρ(wₖ)ⁿ B` is `S_{n−1}(zₖ) eₖ − S_{n−2}(zₖ)`, and this is `F_{wₖ^{−n}}` (item 2 with
   `ρ(v)⁻¹ = ρ(wₖ)ⁿ`; MPvL Proposition 3.7, with their `f_j = S_{j−1}`). For `k = 2`:
   `z₂ = u² + (2 − y) u + 2` and `e₂ = y − 1 − u` (in `ℤ[u, y]`). For every `k` the same recursion,
   in coordinate-free form, is the `(1, 2)` entry of the third double-twist identity of that
   roadmap's §0.7.
6. **Consequences.** If `J(k, 2n)` has determinant `p > 1`, then for every `λ ∈ ℂˣ` with
   `Δ(λ²) ≠ 0` the polynomial `F(λ, ·)` has degree `(p − 1)/2 ≥ 1` (item 3) and no root at `u = 0`
   (item 4), so `J(k, 2n)` has irreducible `SL₂(ℂ)` representations with every such value of
   `tr ρ(a)`.

**Checks.**
- *Trefoil.* `F_{w₂⁻¹} = y − 1 − u` for `J(2, 2)`; with `x = tr ρ(a)`, `y = x² − 2`, the irreducible
  characters satisfy `tr ρ(ab) = 1`, the classical trefoil condition (by evaluation).
- *Characteristic 2.* Over `𝔽₂` with `λ = 1` the trefoil value `y − 1 − u` is `1 + u`. At `u = 1`,
  `a ↦ [[1, 1], [0, 1]]`, `b ↦ [[1, 0], [1, 1]]` satisfy `aba = bab` and map the trefoil group onto
  `SL₂(𝔽₂) ≅ S₃`; at `u = 0`, `b ↦ I` and the relation fails, `aba ↦ A² = I` but `bab ↦ A`
  (by evaluation).
- *Figure-eight.* `F = u² + (3 − y) u + 3 − y` for `J(2, −2)` (by evaluation).
- *`J(4, 2)` and `J(2, 4)`.* `J(4, 2)` gives `−u³ + (y − 5) u² + (3y − 8) u + 2y − 3` and `J(2, 4)`
  gives `−u³ + (2y − 3) u² − (y² − 3y + 4) u + 2y − 3`; both have degree `3 = (7 − 1)/2` in `u`, and
  both have value `2y − 3 = Δ(λ²)` at `u = 0` for `Δ = 2t − 3 + 2t⁻¹` (by evaluation). The two
  polynomials differ although the knots are the same: the generators `a, b` of the two
  presentations are different pairs of meridians.
- *Unknot.* For `J(1, 2)`, `F = 1`: there are no nonabelian representations (by evaluation).
- *Wrong normalization.* With `B(λ, u) = [[λ, 0], [u, λ⁻¹]]` (opposite sign) the trefoil value becomes
  `y − 1 + u`; the normalization `tr(AB⁻¹) = 2 + u` is the one pinned.

*Needs:* §6.2; Mathlib `Matrix.SpecialLinearGroup`, `FreeGroup.lift`, `Polynomial.Chebyshev.S`,
`LaurentPolynomial`, `Matrix.det_fin_two`, `Matrix.transpose`; GeometricTopology 4.4 (Alexander
polynomial); SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 (Cayley–Hamilton, Chebyshev
powers, double-twist identities); the trace coordinates of pairs of SurfaceGroupCharacterVarieties
§7.5.

## Scope and ownership

This roadmap owns: the endpoint data of tangles in the cylinder and in the ball, the definition of
stacking and juxtaposition in the cylinder and its comparison with DiagrammaticCoherence's gluing,
the comparison with braids and of cylinder with ball tangles, tangle exteriors, their homology and
closures, with the closure formula for groups
(Layer 1); long knots, the closure bijection and monoid isomorphism, string links and their
closures (Layer 2); the side-wall basing, string-link groups and the parallel-strand groups of
long knots with their peripheral words (Layer 3); the presentation, meridian, longitude and
peripheral subgroup of torus-knot groups, and cable patterns, cable spaces and the presentation of
cable-space groups relative to their boundary tori (Layer 4); pattern spaces, incompressibility of the two sides of a
companion torus, the decomposition and amalgam of satellite exteriors, nontriviality of
satellites, relative Seifert surfaces and Schubert's genus formula, Seifert's Alexander polynomial
formula, and iterated satellites (Layer 5); the links `J(k, l)`, their two-bridge dictionary,
Wirtinger and two-generator presentations, Seifert matrices, Alexander polynomials, genus and
fibredness, and Riley's normal form, criterion and polynomial with its Chebyshev recursion
(Layer 6).

It does not own:

- knots, links, ambient isotopy, Reidemeister and Markov theorems, braid groups and the Artin
  action, Seifert surfaces and genus, the Alexander polynomial, rational tangles and two-bridge
  knots and their groups `G(p, q)`, torus knots, the definition of satellites and Whitehead
  doubles as knots, the genus of Whitehead doubles and their essential companion tori,
  Schubert's bridge-number bound, Dehn's lemma, the loop theorem, knot exteriors with their smooth
  structure, and the centre, central quotient and recognition of torus-knot groups, restated in 4.2
  (GeometricTopology Layers 1, 4, 5, 8, in particular 4.4.8, 4.11 and 8.5.2);
- tangles in a compact 3-manifold rel boundary points, isotopy rel boundary as an equivalence
  relation and the action of diffeomorphisms (KnottedSurfaceMovies §1.1);
- corner rounding of products of manifolds with boundary (TangentialBordism §2.1);
- the geometric gluing of spatial diagrams with its associativity, unit and interchange laws
  (DiagrammaticCoherence §1.1), and the tangle categories with cups, caps and framings, and their
  coherence theorems (DiagrammaticCoherence); diagrammatic tangles in Khovanov homology (KhovanovHomology);
- van Kampen for graphs of spaces and gluing along collared boundary pieces (the GraphsOfSpaces
  roadmap);
- normal forms in amalgams and HNN extensions (FreeGroupsAndLimitGroups Layer 4, Mathlib);
- Seifert fibred structures of cable spaces and torus-knot exteriors, graph manifolds and their
  JSJ structure (the GraphManifolds roadmap; GeometricTopology 8.4–8.5); the cable spaces of this
  roadmap are the topological spaces, with their groups, and carry no Seifert structure here;
- character varieties of knot groups, the character curves of `J(k, l)`, the canonical component,
  hyperbolicity of `J(k, l)`, trace fields and `A`-polynomials (the GeometricTopologyPartII
  roadmap, Layers 2–7); character varieties of free and surface groups and Fricke
  coordinates (SurfaceGroupCharacterVarieties); the `SL₂` trace identities, Chebyshev powers and
  double-twist identities (SurfaceGroupCharacterVarieties Layer 0);
- Milnor invariants of string links and the Habegger–Lin classification of string links up to link
  homotopy, which need the Stallings theorem on lower central quotients and are not part of this
  roadmap; Budney's operad structure on the space of long knots, which concerns the homotopy type
  of the space and not its isotopy classes, likewise not part of this roadmap.

**Downstream consumers.**

- The GeometricTopologyPartII roadmap consumes §§6.1–6.3 (the knots `J(k, l)`, their
  two-bridge form, presentations and Alexander polynomials) in its §7.3 and §6.4 (Riley's normal
  form, criterion and polynomial) in its §§7.1–7.2, in the variables `m = λ`, `r = u + 2`.

## Exact supplier contracts

### From Mathlib

`Monoid.PushoutI`, `Monoid.PushoutI.of`, `Monoid.PushoutI.of_injective` (amalgams over a common
subgroup); `Monoid.Coprod` (free products); `PresentedGroup`, `PresentedGroup.of`,
`PresentedGroup.mk`, `FreeGroup`, `FreeGroup.lift`, `FreeGroup.of`; `HNNExtension`;
`Subgroup.center`, `Subgroup.zpowers`, `zpowersHom`, `commutatorElement`, `MulOpposite`,
`MulEquiv.inv'`; `Matrix.SpecialLinearGroup`, `Matrix.det_fin_two`, `Matrix.transpose`;
`Polynomial.Chebyshev.S` with `Polynomial.Chebyshev.S_add_two`, `Polynomial.Chebyshev.S_neg_one`;
`LaurentPolynomial`;
`FundamentalGroup`, `FundamentalGroup.mul_def`, `FundamentalGroup.map`; `EuclideanSpace`,
`EuclideanSpace.single`, `stereoInvFun`, `modelWithCornersEuclideanQuadrant`,
`modelWithCornersSelf`.

### From Tau Ceti

`TauCeti.SmoothEmbedding`, `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.Diffeotopy`,
`TauCeti.Diffeotopy.final`, `TauCeti.SmoothCircleEmbedding`,
`TauCeti.SmoothCircleEmbedding.greatCircle`, `TauCeti.SmoothCircleEmbedding.KnotGroup`,
`TauCeti.SmoothLinkEmbedding`, `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`,
`TauCeti.unknot`, `TauCeti.torusKnot`, `TauCeti.rightHandedTrefoil`,
`TauCeti.rightHandedTrefoil_eq_torusKnot`, `TauCeti.mirror_torusKnot`, `TauCeti.reverse_torusKnot`,
`TauCeti.whiteheadLink`, `TauCeti.SolidTorus`, `TauCeti.knotExterior`, `TauCeti.linkExterior`,
`TauCeti.IsSolidTorusNeighborhood`, `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`,
`TauCeti.IsIncompressible`, `TauCeti.isPushout_fundamentalGroup`, `TopCat.mayerVietorisδ`,
`TopCat.mayerVietoris_exact₁`, `TauCeti.BraidGroup`, `TauCeti.BraidGroup.pureSubgroup`,
`TauCeti.BraidWord.closure`, `TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`,
`TauCeti.KnotTheory.alexander`.

### From GeometricTopology

- Layer 1.1, 1.3, 1.5: collars, gluing along boundary pieces (including tori), tubular
  neighbourhoods.
- Layer 3.3: isotopy extension, relative to a closed set, for the closure theorem and for
  independence of tubes.
- Layer 4.1: connected sum of knots; 4.2 and 4.2.8: realized diagrams and the smooth geometric braid
  carrier, Artin.P, Artin.A, Artin.G, Artin.T; 4.3 and 4.3.4: Seifert surfaces, genus additivity and
  compression; 4.4 with 4.4.7–4.4.9: Alexander modules and polynomials, Wirtinger presentations,
  the two-bridge presentation `G(p, q)`, the trefoil and cinquefoil groups; 4.10 and 4.10.1:
  rational tangles, closures, twist tangles; 4.11 and 4.11.2: torus knots, patterns, winding and
  wrapping numbers, satellites and Whitehead doubles.
- Layer 5.1: knot and link exteriors with meridian and preferred longitude; 5.2: Dehn filling and
  twisting along an unknot.
- Layer 6.2: signatures. Layer 8.1: Dehn's lemma and the loop theorem. Layer 8.5.2: the centre,
  central quotient and recognition of torus-knot groups, restated in 4.2.

### From GraphsOfSpaces

§5.1 (injectivity of vertex and edge groups when the edge maps are injective), §6.1 (splitting along
a bicollared subspace, as a graph of spaces), §6.2 (`π₁` of a gluing along collared boundary pieces
is the `Monoid.PushoutI` of the induced maps, with no injectivity hypothesis; self-gluings give the
generalized HNN group).

### From AlgebraicTopology

Layer 1.4 (two-open van Kampen, as Tau Ceti's `TauCeti.isPushout_fundamentalGroup`).

### From FreeGroupsAndLimitGroups

Layer 4.3 (normal form theorem for amalgams and free products).

### From KnottedSurfaceMovies

§1.1: tangles in a compact 3-manifold `M` rel a finite set `E ⊂ ∂M` (Conventions 1–2), isotopy rel
boundary as an equivalence relation invariant under reparametrization and equal to "joined by a
path of tangles", and the action of diffeomorphisms fixed near `∂M`; used for the rounded
cylinder `M = C°` and for `M = B³` in §1.1.

### From TangentialBordism

§2.1: corner rounding of a product of manifolds with boundary in polar coordinates of a product
collar of the corner, fixed off a collar of the corner; applied to `D² × [0, 1]` to give the
rounded cylinder `C°` of the Conventions, compared with `C` in §1.1. That comparison assumes of it
that the rounded smooth structure agrees with the product structure on the complement of the
corner, as it does when the collar chart is `(r, θ) ↦ (r, 2θ)` in polar coordinates, a
diffeomorphism off `r = 0`; "fixed off a collar of the corner" alone says nothing inside the
collar, through which a tangle may pass.

### From DiagrammaticCoherence

§1.1: coupon-free spatial realizations in a box, their vertical and horizontal gluing, and the
geometric associativity, unit and interchange laws up to relative isotopy, transported to the
cylinder in §1.1. The tangle categories of Layers 1 and 7 are the categorical home of the tangles
of Layer 1; this roadmap's tangles are the same geometric carriers (GeometricTopology 4.2.8's
relative tangles) and it constructs no categories.

### From SurfaceGroupCharacterVarieties

§0.1 (Cayley–Hamilton and the basic trace identities), §0.4 (`Aⁿ = S_{n−1}(tr A) A − S_{n−2}(tr A)`
for `A ∈ SL₂(R)`, every `n ∈ ℤ`), used in item 5 of §6.4; §0.7 (the double-twist identities, which state the matrix identities for the same words `wₖ`),
the coordinate-free form of that recursion for every `k`; §7.5 (trace coordinates `(tr A, tr B, tr AB)`
of pairs in `SL₂` and the Fricke identity), for the trace readings of §6.4.

## References

- R. Budney, *Little cubes and long knots*, Topology 46 (2007), 1–27, arXiv math/0309427, §2 and
  Figure 2 (commutativity of concatenation of long knots).
- G. Burde and H. Zieschang, *Knots*, de Gruyter Studies in Mathematics 5, 2nd ed. (2003),
  Proposition 3.28 (torus-knot groups and their peripheral systems), Chapter 12 (Montesinos links;
  Proposition 12.13, the 4-plat normal form of two-bridge knots, and Proposition 12.15, two-bridge
  knots are alternating), Proposition 13.26 (genus and fibredness of alternating knots).
- N. Habegger and X.-S. Lin, *The classification of links up to link-homotopy*, J. Amer. Math. Soc.
  3 (1990), 389–419 (string links).
- A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002), Example 1.24 (torus-knot
  groups).
- J. Hoste and P. D. Shanahan, *A formula for the A-polynomial of twist knots*, J. Knot Theory
  Ramifications 13 (2004), 193–209, Proposition 1 (the presentation of `J(k, 2n)`; locator as cited
  in Macasieb–Petersen–van Luijk, §2.3).
- R. McConkey and L. J. Seaton, *Satellite operations and θ*, arXiv 2509.22939 (2025),
  Introduction, equation (1) (restating Lickorish, Theorem 6.15).
- W. B. R. Lickorish, *An Introduction to Knot Theory*, Springer GTM 175 (1997), Theorem 6.15
  (Alexander polynomial of satellites).
- M. L. Macasieb, K. L. Petersen and R. M. van Luijk, *On character varieties of two-bridge knot
  groups*, Proc. Lond. Math. Soc. 103 (2011), 473–507, arXiv 0902.2195 (locators to the arXiv
  version): §1 and Figure 1 (the knots `J(k, l)`), §2.2 (Propositions 2.1, 2.2), §2.3
  (equations (4)–(6), Figure 4 and the 4-plat table), Proposition 3.7 (the Riley polynomial of
  `J(k, 2n)` by the Chebyshev recursion), Lemma 7.3 (Alexander polynomials).
- R. Riley, *Nonabelian representations of 2-bridge knot groups*, Quart. J. Math. Oxford 35 (1984),
  191–208, Theorem 1 (locator as cited in the proof of
  Macasieb–Petersen–van Luijk, Proposition 2.2).
- D. Rolfsen, *Knots and Links*, Publish or Perish (1976), §3.C (torus-knot groups), §3.D (Wirtinger
  presentation).
- H. Schubert, *Knoten und Vollringe*, Acta Math. 90 (1953), 131–286 (companions and the genus
  formula).
- J. Schultens, *Satellite knots*, in *Encyclopedia of Knot Theory*, CRC Press (2021), Theorem 2
  (Schubert's genus formula; locator to the author's preprint of March 2018).
- H. Seifert, *On the homology invariants of knots*, Quart. J. Math. Oxford 1 (1950), 23–32
  (Alexander polynomial of satellites).
