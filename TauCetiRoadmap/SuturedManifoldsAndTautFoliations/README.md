# Roadmap: Sutured manifolds and taut foliations

**Summary.** This roadmap develops Gabai's theory of sutured manifolds and the taut foliations it
produces, together with the parts of the theory of the Thurston norm that rest on it. A sutured
manifold is a compact oriented `3`-manifold whose boundary is split into an outward part `R₊`, an
inward part `R₋`, and annuli and tori `γ` between them. Cutting along a surface turns one sutured
manifold into another, and a sequence of such cuts ending in a product is a hierarchy. Gabai
builds a foliation inductively up a hierarchy, spiralling leaves around the cutting surfaces, and
so turns surfaces of least complexity into leaves of foliations with good global properties.

The headline theorems are these.

- *Gabai's foliation theorem.* Let `M` be a compact connected orientable irreducible
  `3`-manifold whose boundary is empty or a union of tori, and `S` a properly embedded surface that
  minimizes `χ₋` in its nonzero class of `H₂(M, ∂M; ℤ)` and has no null-homologous union of
  components. Then `M` carries a taut transversely oriented foliation of finite depth, transverse
  to `∂M`, having every component of `S` as a leaf. The foliation is smooth away from the toral
  components of `S`.
- *Norms of maps and covers.* The Thurston norm of a class equals the least `χ₋/n` over all
  maps of surfaces representing `n` times the class, and equals half its Gromov norm; under a
  covering of degree `d` the norm of a pulled-back class is `d` times the norm.
- *Property R and the zero-surgery.* For a knot `K ⊂ S³` the zero-surgery `S³₀(K)` is
  irreducible unless `K` is the unknot. A generator of its second homology has minimal genus the
  genus of `K`, so `S³₀(K) ≅ S¹ × S²` only for the unknot. `S³₀(K)` fibres over the circle exactly
  when `K` is fibred. For a norm-minimizing surface in a manifold with a torus boundary component
  disjoint from it, all fillings but at most one keep the surface norm-minimizing.
- *Thurston's inequality on sutured manifolds and Gabai's realization.* The relative Euler class
  of a taut foliation of a sutured manifold with toral boundary has dual sutured norm at most one.
  A compact leaf of a taut foliation transverse to the boundary is a taut surface. Every vertex of
  the dual unit ball of the Thurston norm of a compact irreducible manifold with empty or toral
  boundary is the Euler class of a taut foliation.
- *Yazdi's theorem.* There are infinitely many closed hyperbolic `3`-manifolds `M` with an even
  class `e ∈ H²(M; ℤ)` of dual Thurston norm one that is the Euler class of no taut foliation.
  This refutes Thurston's Euler class one conjecture. The proof runs through the fully marked
  surface theorem of Gabai and Yazdi: an algebraically fully marked surface is, after changing the
  foliation by a homotopy of plane fields, homologous to a union of leaves.
- *Guts.* For a class `f` in the interior of a cone over a face of the norm ball, the guts of the
  canonical least-weight taut normal surface of `f` admit no cohomology from `M`. When the guts are
  a product, `f` is fibred. These are the results Agol's criterion for virtual fibering consumes.

The roadmap builds on GeometricTopology, which supplies sutured manifolds, conditioned surfaces,
the combinatorial sutured hierarchy and the integral surface minimum (its §5.4.1), and
codimension-one foliations with Reeb and Novikov stability (its Layer 10). The Thurston norm,
polyhedrality of its unit ball, fibred faces, the Euler class of a foliation and Thurston's
inequality on closed irreducible manifolds come from GeometricTopologyPartII Layer 11 (open pull
request 3784 of this repository). Tau Ceti supplies the carriers of foliations, their Euler classes
and the pinned statements of Gabai's zero-surgery theorem and Yazdi's theorem. VirtualFibering,
which proves Agol's RFRS criterion, consumes the sutured decompositions, depth-one foliations,
normal-surface norm theory and guts developed here.

Layer 1 extends the norm to classes relative to any subsurface of the boundary and defines taut
surfaces. Layer 2 develops sutured decompositions beyond GeometricTopology §5.4.1: tautness in both
directions, product discs and the sutured norm. Layer 3 builds hierarchies starting at a
prescribed surface, with disc decompositions and Murasugi sums. Layer 4 sets up foliations of
sutured manifolds and their depth. Layer 5 is Gabai's construction. Layer 6 derives the
consequences: singular and Gromov norms, covers, Dehn filling, Property R. Layer 7 is normal
surface theory for the norm (Tollefson–Wang) and the guts of branched surfaces. Layer 8 treats
relative Euler classes, the sutured inequality and Gabai's realization theorem. Layer 9 proves
the fully marked surface theorem and Yazdi's theorem.

## Conventions

- **Manifolds.** Three-manifolds are smooth, compact, connected and oriented unless a statement
  says otherwise, with Mathlib's `ModelWithCorners` charts (`𝓡∂ 3` for boundary). A sutured
  manifold has corners along `∂A(γ)`, presented by GeometricTopology §5.4.1's product collars.
  Irreducible means Tau Ceti's `TauCeti.IsSphereBoundsBall`. Surfaces are smooth, compact,
  oriented and properly embedded, and may be disconnected.
- **Complexity.** For a compact surface `S` with components `Sᵢ`,
  `χ₋(S) = Σᵢ max(−χ(Sᵢ), 0)`. The sutured Euler characteristic of a surface `S` whose boundary
  meets the annular sutures in `k` essential arcs is `χ_s(S) = χ(S) − k/2`, and
  `χ_s₋(S) = Σᵢ max(−χ_s(Sᵢ), 0)` (Yazdi, Definitions 2.12 and 2.14).
- **The norm.** `x` denotes the Thurston norm on `H₂(M, ∂M; ℝ)` and on `H₂(M; ℝ)` of
  GeometricTopologyPartII §11.1, and `x_K` its extension to `H₂(M, K; ℝ)` for a compact subsurface
  `K ⊆ ∂M` (§1.3). Real classes and cohomology classes are related by Poincaré–Lefschetz duality
  `H¹(M; ℝ) ≅ H₂(M, ∂M; ℝ)`, with the sign fixed by the orientation of `M` and the outward normal
  first convention for `∂M`. The dual norm is `x*(a) = sup{⟨a, v⟩ : x(v) ≤ 1}`.
- **Sutured manifolds.** `(M, γ)` with `γ = A(γ) ∪ T(γ)`, sutures `s(γ)` in the annuli,
  `R(γ) = ∂M ∖ int γ` and `R₊(γ)`, `R₋(γ)` the components whose oriented normal points out of,
  respectively into, `M`; the orientations are coherent with the sutures (Gabai I, §2; Agol,
  Definition 3.6; Yazdi, Definition 2.8). The carriers are GeometricTopology §5.4.1's; nothing here
  redefines them.
  `M\\S` denotes `M` cut along `S`, the complement of an open regular neighbourhood, with the
  sutured structure induced by the decomposition.
- **Foliations.** Codimension-one foliations of `3`-manifolds, possibly with boundary and corners,
  are of class `C^{∞,0}` (§4.1): leaves smoothly immersed, holonomy continuous. Tau Ceti's
  `TauCeti.Foliation (𝓡 3) ∞ M 2` on a manifold without boundary is the smooth case, and §4.1
  proves the comparison; every statement whose foliation is smooth says so. All foliations here
  are transversely oriented, and taut means Gabai's tautness for sutured manifolds (Yazdi,
  Definition 2.9), which on a closed manifold is Tau Ceti's `TauCeti.Foliation.Taut`
  (§4.1 proves the agreement).
- **Euler classes.** For a closed `M` the Euler class of a foliation is Tau Ceti's
  `TauCeti.Foliation.eulerClass` as GeometricTopologyPartII §11.2 develops it. On a manifold with
  boundary the relative Euler class is the one of §8.1, defined by index sums relative to the
  canonical boundary section (Yazdi, §3).
- **Normal surfaces.** Normal surfaces are taken with respect to a fixed triangulation of `M`
  (GeometricTopology §11.2), with the seven disc types per tetrahedron and Haken's matching
  equations (Agol, §4; Tollefson–Wang, §1).

## Layer 1: representatives and the relative norm

### 1.1 Properly embedded surfaces and their classes

Build the fundamental class `[S, ∂S] ∈ H₂(S, ∂S; ℤ)` of a compact oriented surface with boundary,
natural under orientation-preserving diffeomorphisms and negated by reversal, restricting to the
fundamental class of `∂S` under the boundary map. Its image under a proper embedding
`(S, ∂S) → (M, K)` is the class `[S] ∈ H₂(M, K; ℤ)` represented by `S`. Prove: every class of
`H₂(M, K; ℤ)` is represented by a surface with boundary in `K`. The route is
Poincaré–Lefschetz duality `H₂(M, K) ≅ H¹(M, ∂M ∖ int K)`, a smooth map to the circle transverse
on the boundary, and the preimage of a regular value. Prove that `n` parallel copies of `S`
represent `n[S]`, and that reversing the orientation of some components changes the class by the
sum of their classes with sign. Closed surfaces in `M` give the absolute classes of `H₂(M; ℤ)` and
of Tau Ceti's `TauCeti.secondHomology`, compatibly with the pinned
`TauCeti.HomologicalOrientation.mapFundamentalClass`.

*Needs:* GeometricTopology §1.1, GeometricTopology §1.5, GeometricTopology §5.4.1,
GeometricTopology §11.2; AlgebraicTopology §6.3, AlgebraicTopology §6.4; Tau Ceti
`TauCeti.secondHomology`, `TauCeti.HomologicalOrientation.mapFundamentalClass`;
Mathlib `ModelWithCorners`.

### 1.2 Double-curve sums

For transverse oriented properly embedded surfaces `S` and `T`, define the oriented double-curve
sum `S ⊕ T`, cut-and-paste along `S ∩ T` respecting orientations. Prove:
`[S ⊕ T] = [S] + [T]` in `H₂(M, K)` and `χ(S ⊕ T) = χ(S) + χ(T)`. Prove that incompressible
`S`, `T` without sphere or disc components in irreducible `M` can be isotoped, without changing
their classes, so that no circle of `S ∩ T` bounds a disc in `S` or `T` and no arc of `S ∩ T`
cobounds a disc with an arc of `∂S` or `∂T`; then `S ⊕ T` has no sphere or disc components, so
`χ₋(S ⊕ T) = χ₋(S) + χ₋(T)`. These are Thurston's cut-and-paste observations
(Thurston, *A norm for the homology of 3-manifolds*, §1) in the relative form Gabai uses
(Gabai I, §3).

*Needs:* §1.1; GeometricTopology §8.1, GeometricTopology §8.3.

**Checks.**
- *Additivity of `χ`.* Two transverse tori in `T³` meeting in one circle have a double-curve sum
  that is again a torus, `χ = 0 + 0` (by evaluation).

### 1.3 The norm on `H₂(M, K)`

For a compact subsurface `K ⊆ ∂M` define `x_K(z)` for `z ∈ H₂(M, K; ℤ)` as the least `χ₋(S)`
over surfaces `(S, ∂S) ⊆ (M, K)` representing `z` (Agol, Definition 3.2; Scharlemann, *Sutured
manifolds and generalized Thurston norms*, §1). Prove that `x_K(n z) = n x_K(z)` and
`x_K(z + w) ≤ x_K(z) + x_K(w)` by §1.2, and extend to `H₂(M, K; ℝ)` as a seminorm with
polyhedral unit ball and integral dual vertices, by the route of GeometricTopologyPartII §11.1,
whose cases `K = ∂M` and `K = ∅` it is. Prove naturality under diffeomorphisms of pairs and
monotonicity under enlarging `K` through the map `H₂(M, K) → H₂(M, K')` for `K ⊆ K'`.

*Needs:* §1.1, §1.2; GeometricTopologyPartII §11.1.

**Checks.**
- *Knot exteriors.* For a nontrivial knot exterior `X_K` and `K` all of `∂X_K`, the generator has
  `x = 2g(K) − 1`. With `K = ∅` the class group `H₂(X_K)` is zero (by evaluation).
- *The choice of `K` matters.* In `F × [0, 1]`, `F` a compact connected surface with nonempty
  boundary and `χ(F) < 0`, take `K = ∂F × [0, 1]`: then `H₂(M, K) ≅ H₂(F, ∂F) ≅ ℤ`, generated by
  `F × {1/2}`, of norm `χ₋(F) > 0`. With `K = ∂M`, `H₂(M, ∂M) ≅ H¹(F)` is spanned by the vertical
  annuli and discs `α × [0, 1]` over arcs and curves `α`, so `x = 0` there.

### 1.4 Taut surfaces

A surface `S ⊆ (M, K)` is taut in `H₂(M, K)` when `∂S ⊆ K`, `S` is incompressible, no nonempty
union of components of `S` is null-homologous, and `χ₋(S) = x_K([S])` (Agol, Definition 3.3; Gabai
I, §2, for the sutured form, through GeometricTopology §5.4.1's conditioned surfaces).
Prove: every nonzero class of `H₂(M, K; ℤ)` in an irreducible `M` has a taut representative,
obtained from a norm-minimizing one by compressing, discarding spheres and discs that do not
change the class, and discarding null-homologous unions of components; a component of a taut
surface is incompressible and `∂`-incompressible when `K = ∂M` and the component is not a disc;
and `n` disjoint copies of a taut surface of `z` form a taut surface of `n z`. The lifting of
taut surfaces to finite covers is §6.2.

*Needs:* §1.3; GeometricTopology §8.1, GeometricTopology §8.3.

**Checks.**
- *Parallel copies of opposite sign.* Two parallel copies of a fibre with opposite orientations
  represent `0` and have `χ₋ = 2χ₋(F)`; they are excluded both by norm-minimality and by the
  null-homologous-union clause.

### Examples

The trefoil and figure-eight exteriors with their fibre surfaces; `Σ_g × S¹` with the classes of
`Σ_g` and of vertical tori; `T³`.

### Dependencies

GeometricTopology Layers 1, 5.4.1, 8.1–8.3 and 11.2; AlgebraicTopology §§6.3–6.4 for duality;
GeometricTopologyPartII §11.1 for the norm on `H₂(M, ∂M)` and `H₂(M)`.

## Layer 2: sutured manifolds and decompositions

### 2.1 Products, complementary sutured manifolds and balls

On GeometricTopology §5.4.1's sutured manifolds define: the product sutured manifold
`(F × [0, 1], ∂F × [0, 1])` with `R₋ = F × {0}`, `R₊ = F × {1}`, for a compact oriented surface `F`
with no closed components; the complementary sutured manifold `M\\S` of a surface `S ⊆ M`, with
`R₊`, `R₋` the two sides of `S` and annular sutures along `∂S` when `∂M` is a union of tori and
`∂S` meets them in essential circles (Gabai I, §2); and the taut sutured ball, a `3`-ball with one
annular suture. Prove that a taut sutured manifold is irreducible and has `R₊`, `R₋`
incompressible and norm-minimizing in `H₂(M, γ)`; that a taut sutured manifold with trivial
fundamental group, embedded in an irreducible manifold with its boundary, is a taut sutured ball;
and that the product sutured manifold of a connected `F` is taut.

*Needs:* GeometricTopology §5.4.1, GeometricTopology §8.1; §1.4.

**Checks.**
- *Two sutures on a ball.* A `3`-ball with two parallel sutures has `R₊` an annulus, which is
  compressible, so it is not taut; the ball with one suture is.
- *A fibred complement.* For the fibre `F` of a fibration of `M` over the circle, `M\\F` is the
  product sutured manifold `F × [0, 1]`.

### 2.2 Decompositions and tautness in both directions

A sutured manifold decomposition `(M, γ) ⇝_S (M', γ')` is GeometricTopology §5.4.1's
decomposition along a conditioned surface. Prove Gabai's two directions: if `(M', γ')` is taut and
`S` is conditioned with no component a disc whose boundary lies in `R(γ)`, then `(M, γ)` is taut;
and if `(M, γ)` is taut and `S` is taut in `H₂(M, ∂M)` relative to the sutured norm of §2.4 and
conditioned, then `(M', γ')` is taut (Gabai I, §3, Lemma 3.5 and its relative forms; Scharlemann,
*Sutured manifolds and generalized Thurston norms*, §3). Prove that decomposing along a double-curve
sum `G ⊕ F` with `χ₋(G ⊕ F) = χ₋(G) + χ₋(F)` restricts to a taut decomposition of `M\\G` along
`F ∩ (M\\G)` when `G` and `F` are taut (Agol, proof of Theorem 3.7, after Gabai I).

*Needs:* GeometricTopology §5.4.1; §1.2, §1.4, §2.1, §2.4.

### 2.3 Product discs and decompositions of products

A product disc in `(M, γ)` is a properly embedded disc meeting `s(γ)` in two points. Prove: a
decomposition along a product disc preserves tautness in both directions and does not change
`χ₋` of `R(γ)`; every taut decomposition of a product sutured manifold is a product sutured
manifold, with sutures along the cutting surface's intersection with the product structure (Gabai
I, §3; Agol, proof of Theorem 3.7, which cites this); a taut sutured manifold that becomes a
product after product-disc decompositions is a product.

*Needs:* §2.1, §2.2.

**Checks.**
- *Not every disc.* In `D² × [0, 1]` with one suture, a disc meeting the suture in four points
  cuts the ball into two balls each with one suture, a product; a disc meeting it in two points is
  a product disc. Both decompositions are taut, consistent with the theorem on products.

### 2.4 The sutured norm

Define, for an admissible surface (each boundary component an essential circle in `γ` or meeting
`A(γ)` in essential arcs), the sutured Euler characteristic `χ_s` and `χ_s₋` (Conventions), and the
sutured Thurston norm `x_s` on `H₂(M, ∂M; ℝ)` (Yazdi, Definitions 2.11–2.14; Scharlemann, §2;
Cantwell–Conlon, *The sutured Thurston norm*, in *Foliations 2012* (2013)).
Prove that `x_s` is a seminorm with polyhedral unit ball and integral dual vertices, equal to half
the Thurston norm of the double of `(M, γ)` along `R(γ)` on doubled classes, and that it agrees
with `x` when `A(γ) = ∅`.

*Needs:* §1.3, §2.1; GeometricTopologyPartII §11.1.

**Checks.**
- *A sutured solid torus.* For the solid torus with two parallel sutures each running three times
  along the longitude and once along the meridian, the meridian disc meets the sutures in six
  points, so it meets `A(γ)` in six arcs and `χ_s = 1 − 3 = −2`; the unit ball of `x_s` is
  `[−1/2, 1/2]` and the dual ball `[−2, 2]` (Yazdi, §1.1).

### 2.5 Fibres as product complements

Prove: a taut surface `S` in `M` is a fibre of a fibration of `M` over the circle (Tau Ceti's
`TauCeti.FibersOverCircle`, with `S` a fibre) exactly when `M\\S` is a product sutured
manifold, the product structure gluing up across `S` by the monodromy. Prove that a fibre of a
fibration with fibre of negative Euler characteristic is taut and is the unique incompressible
surface in its class up to isotopy (Kitayama, Example 2.4).

*Needs:* §1.4, §2.1, §2.3; Tau Ceti `TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`.

### Dependencies

GeometricTopology §5.4.1 throughout; Layer 1; GeometricTopologyPartII §11.1 for §2.4.

## Layer 3: hierarchies

### 3.1 Hierarchies adapted to a surface

Prove Gabai's hierarchy theorem with a prescribed first surface: for a taut sutured manifold
`(M, γ)` with `H₂(M, ∂M) ≠ 0` and any taut conditioned surface `S` representing a nonzero class,
there is a sutured manifold hierarchy `(M, γ) ⇝_S (M₁, γ₁) ⇝ ⋯ ⇝ (M_n, γ_n)` with every
`(M_i, γ_i)` taut and `(M_n, γ_n)` a union of taut sutured balls, such that each decomposing surface
after the first meets each component of `R(γ_i)` in parallel coherently oriented arcs or circles
(it is well groomed) (Gabai I, Theorem 4.2; Scharlemann,
§4). The existence of some hierarchy is GeometricTopology §5.4.1's; this section adds the
prescribed first surface and the grooming, through GeometricTopology §5.4.1's complexity.

*Needs:* GeometricTopology §5.4.1; §2.2, §2.3, §2.4.

### 3.2 Disc decompositions, Murasugi sums and alternating links

Define the complementary sutured manifold of a Seifert surface of a link and disc decompositions.
Prove: a Seifert surface is of minimal genus exactly when its complementary sutured manifold is
taut, and is a fibre exactly when its complementary sutured manifold decomposes into a product by
product discs; a Murasugi sum of surfaces is of minimal genus, respectively a fibre, exactly when
both summands are (Gabai, *The Murasugi sum is a natural geometric operation*, Contemp. Math. 20
(1983), and *II*, Contemp. Math. 44 (1985)); and the surface of Seifert's algorithm on a
reduced alternating diagram is of minimal genus, so that the genus of an alternating knot is half
the degree span of its Alexander polynomial (Gabai, *Genera of the alternating links*, Duke Math.
J. 53 (1986)).

*Needs:* §2.3, §3.1; GeometricTopology §4.3, GeometricTopology §4.3.2.

**Checks.**
- *Figure-eight and trefoil.* Their alternating diagrams' Seifert surfaces have genus one,
  matching half the span `2` of `t² − 3t + 1` and of `t² − t + 1` (by evaluation).
- *Plumbing Hopf bands.* The Murasugi sum of two Hopf bands is the fibre of the trefoil or of the
  figure-eight knot, fibred as both summands are.

### Dependencies

Layer 2; GeometricTopology §5.4.1 and §4.3 for knot surfaces.

## Layer 4: foliations of sutured manifolds

### 4.1 Foliations of class `C^{∞,0}` and foliations of sutured manifolds

Define a codimension-one foliation of class `C^{∞,0}` of a `3`-manifold with corners: an atlas of
foliated charts to products of a planar model with an interval model, whose transition maps
preserve the plaques, are smooth along them with derivatives continuous in all variables, and
are continuous transversally. Define leaves, transverse orientations, closed transversals and
transverse arcs. Prove that a smooth `TauCeti.Foliation (𝓡 3) ∞ M 2` with a transverse
orientation is such a foliation, with the same leaves. Define a foliation of a sutured manifold
`(M, γ)`: tangent to `R(γ)` with transverse orientation outward along `R₊` and inward along
`R₋`, transverse to `γ` inducing a suspension foliation on each component, with convex corners
along `∂A(γ)` (Yazdi, Definition 2.9 and Remark 2.10). It is taut when every leaf meets a closed
transversal or a transverse arc from `R₋` to `R₊`. Prove that on a closed manifold this is
`TauCeti.Foliation.Taut` for smooth foliations (GeometricTopology §10.1).

*Needs:* GeometricTopology §5.4.1, GeometricTopology §10.1, GeometricTopology §10.2; Tau Ceti
`TauCeti.Foliation`, `TauCeti.Foliation.leaf`, `TauCeti.Foliation.Taut`,
`TauCeti.Foliation.IsClosedTransversal`.

**Checks.**
- *Products.* The foliation of `F × [0, 1]` by the surfaces `F × {t}` is a taut foliation of the
  product sutured manifold, every leaf meeting the transverse arc `{p} × [0, 1]`.
- *Concave corners fail.* A foliated `F × [0, 1]` with sutures pushed into the horizontal
  boundary has concave corners and is not a foliation of a sutured manifold in this sense.

### 4.2 Reeb stability, Novikov–Rosenberg and Haefliger with boundary

Extend GeometricTopology §10.1–10.2 to compact manifolds with boundary transverse or tangent to the
foliation: Reeb stability for a sphere or disc leaf, giving `S² × S¹` or `D² × S¹` with the product
foliation (Yazdi, Theorem 2.5); Novikov–Rosenberg for Reebless foliations transverse to the
boundary: irreducibility or the product foliation of `S² × S¹`, `π₁`-injective leaves, essential
closed transversals (Yazdi, Theorem 2.6); and Haefliger's theorem that the union of compact
leaves, and of compact leaves of a given diffeomorphism type, is compact (Haefliger, *Variétés
feuilletées*, Ann. Scuola Norm. Sup. Pisa 16 (1962); Yazdi, Theorem 2.4). Prove that a taut
foliation of a sutured manifold has no Reeb component and that its compact leaves are
incompressible.

*Needs:* §4.1; GeometricTopology §10.1, GeometricTopology §10.2.

### 4.3 Foliated products and suspension foliations

Define foliated bundles from a representation `π₁(B) → Homeo⁺(F)` and their holonomy (Yazdi,
Theorem 2.2). Prove that every element of `Homeo⁺([0, 1])` is a commutator, and the extension lemma:
for an orientable surface `F` with boundary that is not compact planar, there are foliations of
`F × [0, 1]` transverse to the interval factor with any given holonomy on one boundary component and
trivial holonomy on the others; for compact planar `F` other than a disc, with holonomy `μ` and
`μ⁻¹` on two boundary components (Yazdi, Lemma 2.3; Gabai, *Taut foliations of 3-manifolds and
suspensions of S¹*, Ann. Inst. Fourier 42 (1992); Li, *Laminar branched surfaces in 3-manifolds*,
Lemma 3.1, for the commutator statement).

*Needs:* §4.1; Mathlib `Homeomorph`, `FundamentalGroup`.

### 4.4 Depth and spiralling

Define the depth of leaves (compact leaves have depth `0`, a leaf has depth `k + 1` when its closure
minus itself is a union of leaves of depth at most `k` containing one of depth `k`) and foliations
of finite depth (Kitayama, §2.3). Prove the spiralling construction: if `(N, γ)` is a sutured
manifold and `G ⊆ N` a properly embedded oriented surface with `N\\G` a product sutured manifold,
transverse to `R(γ)` in a collar so that `G ∩ N(R(γ))` is a product, then adding to `G` infinitely
many parallel copies of the components of `R(γ)` in a collar, by oriented cut-and-paste, gives
leaves spiralling onto `R(γ)`, and the result is a depth-one taut foliation of `(N, γ)` whose
depth-zero leaves are the components of `R(γ)` (Gabai I, §5; Agol, proof of Theorem 3.7 and Figure
2). Prove conversely that a depth-one taut foliation of `(N, γ)` restricts on `int N` to a
fibration over the circle, whose fibres are the depth-one leaves.

*Needs:* §2.1, §2.3, §4.1, §4.3; Tau Ceti `TauCeti.FibersOverCircle`.

**Checks.**
- *Depth zero.* A fibration of a closed manifold over the circle is a depth-zero foliation; a
  depth-one foliation of a closed manifold always has a compact leaf.

### Dependencies

GeometricTopology Layer 10 and §5.4.1; Layer 2.

## Layer 5: Gabai's construction

### 5.1 Foliating one decomposition step

Prove: if `(M, γ) ⇝_S (M', γ')` is a taut decomposition along a well-groomed surface `S` and
`(M', γ')` carries a taut foliation `F'` (of finite depth), then `(M, γ)` carries a taut foliation
`F` (of depth at most one more) having the components of `S` as leaves, obtained by gluing `F'`
back along the copies of `S` and spiralling along `R(γ)` and across annular sutures by §4.3–4.4
(Gabai I, §5). The foliation is smooth away from the toral sutures created in the hierarchy.

*Needs:* §3.1, §4.3, §4.4.

### 5.2 Taut finite-depth foliations with a prescribed leaf

Prove Gabai's theorem: for `M` compact connected orientable irreducible with `∂M` empty or a
union of tori, and `S` a taut surface (§1.4) representing a nonzero class of `H₂(M, ∂M; ℤ)`,
there is a taut transversely oriented foliation of finite depth, transverse to `∂M`, with every
component of `S` a leaf, inducing on each boundary torus a suspension of a circle homeomorphism,
and smooth except possibly along toral components of `S` (Gabai I, Theorem 5.5; Kitayama,
Theorem 2.15). Prove the sutured form: a taut sutured manifold `(M, γ)` with a hierarchy carries a
taut foliation of finite depth (Gabai I, §5), and in particular every taut sutured manifold does.

*Needs:* §1.4, §3.1, §5.1.

### 5.3 The closed form

For closed `M`, state the theorem on Tau Ceti's carriers: an embedded representative of a nonzero
class realizing the Thurston norm, with every component of negative Euler characteristic and no
null-homologous nonempty union of components, is a union of leaves of a smooth taut
`TauCeti.Foliation (𝓡 3) ∞ M 2`. `Suggested.lean` states it as
`exists_taut_foliation_of_norm_minimizing`. Prove: a closed irreducible `M` with `b₁(M) ≥ 1`
carries a taut foliation in the sense of §4.1; a closed orientable irreducible `M` with
`H₂(M) ≠ 0` has universal cover `ℝ³` (GeometricTopology §10.2, Palmeira).

*Needs:* §4.1, §5.2; GeometricTopology §10.2; Tau Ceti `TauCeti.Foliation`,
`TauCeti.Foliation.Taut`, `TauCeti.IsSphereBoundsBall`.

**Checks.**
- *A null-homologous union is excluded.* In `Σ₂ × S¹` the union of two fibres with opposite
  orientations represents `0`. As leaves of a transversely oriented foliation they would both point
  into the region between them, which a transversal could enter and never leave; so they are not
  both leaves of a taut foliation, which is why the hypothesis is needed.
- *Irreducibility.* `S² × S¹ # S² × S¹` has `H₂ ≠ 0` but no taut foliation (GeometricTopology
  §10.2), so irreducibility is needed.

### Dependencies

Layers 3 and 4.

## Layer 6: consequences of the construction

### 6.1 Singular and Gromov norms

Define the singular norm `x_sg(z)` as the infimum of `χ₋(S)/n` over maps `f : (S, ∂S) → (M, ∂M)`
of compact oriented surfaces with `f_*[S] = n z`, `n ≥ 1`, and the Gromov norm on
`H₂(M, ∂M; ℝ)` as the `ℓ¹`-seminorm of relative cycles, extending Tau Ceti's
`SSet.homologyL1Seminorm` to pairs. Prove Gabai's theorem `x = x_sg = ‖·‖₁ / 2` on `H₂(M; ℝ)`
and `H₂(M, ∂M; ℝ)` for every compact orientable `M` (Gabai I, Corollary 6.18; Kitayama, Theorem
2.22). The inequalities `x_sg ≤ x` and `‖·‖₁ ≤ 2 x_sg` are direct, a closed surface of genus
`g ≥ 1` having simplicial volume `4g − 4`. The inequalities `x ≤ x_sg` and `2x ≤ ‖·‖₁` follow from
a taut foliation with a taut representative `S` of `z` as a leaf (§5.2): its Euler class pairs
to `x(z)` with `z` and is bounded on singular surfaces and on cycles by Thurston's argument
(Gabai I, §6; GeometricTopologyPartII §11.3, and §8.3 with boundary). Prove that the Gromov norm
does not increase under pushforward, so neither does `x` under maps of pairs.
`Suggested.lean` states the closed integral form as
`nsmul_thurstonNorm_le_chiMinus`.

*Needs:* §5.2, §8.3; GeometricTopologyPartII §11.3; GeometricTopology §7.2; Tau Ceti
`SSet.homologyL1Seminorm`.

### 6.2 Finite covers

Prove that for a finite cover `p : M̃ → M` of degree `d` and `z ∈ H₂(M, ∂M; ℝ)` or `H₂(M; ℝ)`,
`x(p^!(z)) = d · x(z)`, `p^!` the transfer, the class of the preimage of a representative (Gabai I,
Corollary 6.13; Kitayama, Corollary 2.17); that `p*` preserves the dual Thurston norm (Yazdi,
Proposition 2.20); and that the preimage of a taut surface is taut. The inequality `≤` is the
preimage; `≥` is a taut foliation of `M` with `S` as leaf, pulled back to `M̃` (GeometricTopology
§10.2), with the preimage of `S` a union of leaves.

*Needs:* §1.4, §5.2; GeometricTopologyPartII §11.3; GeometricTopology §10.2.

### 6.3 Dehn's lemma for higher genus and immersed genus

Prove Gabai's generalization of Dehn's lemma: a map `f : S → M` of a compact surface with connected
boundary, embedding `∂S` with `f⁻¹(f(∂S)) = ∂S`, can be replaced by an embedded surface with the
same boundary and genus at most that of `S` (Gabai I, Corollary 6.23); and that the genus of a
knot in `S³` equals the least genus of a map of a surface bounding it that is an embedding near the
boundary (Gabai I, Corollary 6.22).

*Needs:* §6.1; GeometricTopology §4.3.

### 6.4 Dehn filling

Prove Gabai's filling theorem: let `M` be compact orientable irreducible with `∂M` a union of tori,
`P` a component of `∂M`, and `S` a norm-minimizing surface representing a nonzero class of
`H₂(M, ∂M)`, disjoint from `P`. Then
for all slopes `α` on `P` but at most one, `S` remains norm-minimizing in the filling `M(α)`, and
`M(α)` is irreducible (Gabai, *Foliations and the topology of 3-manifolds II*, J. Differential Geom.
26 (1987), Corollary 2.4).

*Needs:* §5.2, §6.1; GeometricTopology §5.2.

### 6.5 Knots: Property R, the Poenaru conjecture, zero-surgery genus and fibredness

For a knot `K ⊂ S³` with a minimal genus Seifert surface `R`, prove that the zero-surgery `S³₀(K)`
carries a taut finite-depth foliation with the capped-off surface `R̂` as a leaf (Gabai III,
Theorem 2 of the introduction). Derive: `S³₀(K)` is irreducible for nontrivial `K` (the Poenaru
conjecture); a generator of `H₂(S³₀(K); ℤ)` has minimal genus `g(K)` (Gabai III, Corollary 8.3),
which is Tau Ceti's pinned `TauCeti.GabaiZeroSurgeryGenusTheorem`, stated in `Suggested.lean` as
`gabaiZeroSurgeryGenusTheorem`; Property R in GeometricTopology §5.3's form `property_R`, that no
filling of a nontrivial knot exterior is `S¹ × S²` (a filling of slope `p/q ≠ 0` has
`H₁ ≅ ℤ/p`, not `ℤ`, so only the zero-surgery could be, and it is irreducible); and that `K` is
fibred exactly when `S³₀(K)` fibres over the circle (Gabai III, Corollary 6 of the introduction).
This discharges the proofs of `property_R` and of `TauCeti.GabaiZeroSurgeryGenusTheorem` that
GeometricTopology §5.3 and Tau Ceti assign elsewhere.

*Needs:* §2.5, §5.2, §6.4; GeometricTopology §5.1, GeometricTopology §5.2, GeometricTopology §5.3,
GeometricTopology §4.3; Tau Ceti `TauCeti.GabaiZeroSurgeryGenusTheorem`, `TauCeti.minimalGenus`,
`TauCeti.seifertGenus`, `TauCeti.DehnFilling`.

**Checks.**
- *The unknot.* `S³₀(unknot) = S¹ × S²`, whose generator is the sphere, of genus `0 = g(unknot)`
  (`TauCeti.GabaiZeroSurgeryGenusTheorem.minimalGenus_circle_prod_sphere`).
- *The trefoil.* `S³₀(trefoil)` is a torus bundle with fibre the capped-off fibre of the trefoil,
  of genus one, consistent with the fibredness statement.

### 6.6 Sequences of disjoint norm-minimizing surfaces

Prove Gabai's connectivity theorem: two homologous norm-minimizing surfaces `P`, `Q` in a closed
orientable `M` are joined by a sequence `P = P₀, …, P_n = Q` of norm-minimizing surfaces in the same
class with consecutive terms disjoint after isotopy (Gabai I; Yazdi, Theorem 5.3).

*Needs:* §1.2, §1.4, §5.2.

### Dependencies

Layer 5; GeometricTopologyPartII §11.3; GeometricTopology Layers 4, 5, 7.2 and 10.

## Layer 7: normal surfaces, branched surfaces and guts

### 7.1 Normal coordinates and the projective solution space

On a triangulation `T` of `M` with `t` tetrahedra, define normal discs (four triangle and three
quadrilateral types per tetrahedron), normal surfaces, normal isotopy, normal coordinates in
`ℕ^{7t}`, the matching equations, the solution cone `S_T` and the projective solution space
`P_T` (a compact convex polyhedron), admissible solutions (at most one quadrilateral type per
tetrahedron), the Haken sum of compatible normal surfaces and the weight `wt(F) = |F ∩ T⁽¹⁾|`
(Agol, §4; Tollefson–Wang, §1). Prove: normal surfaces are determined up to normal isotopy by their
coordinates; admissible integral solutions are exactly the coordinates of embedded normal
surfaces; coordinates, Euler characteristic and weight are additive under Haken sum; `G` is
carried by the minimal face `C_F` of `P_T` containing `F` exactly when `mF = G + H` for some
`m ≥ 1` and normal `H`. Consume GeometricTopology §8.3's normalization of incompressible surfaces.

*Needs:* GeometricTopology §8.3, GeometricTopology §11.2; Mathlib `Convex`, `Set.iInter`.

**Checks.**
- *Quadrilateral compatibility.* Two distinct quadrilateral types in one tetrahedron always
  intersect, which is why admissibility allows one.

### 7.2 Least-weight taut surfaces

Define a least-weight taut (lw-taut) normal surface: taut (§1.4) and of least weight among taut
surfaces in its class. Prove: `n` copies of an lw-taut surface are lw-taut; the preimage of an
lw-taut surface in a finite cover, for the lifted triangulation, is lw-taut (Tollefson, *Normal
surfaces minimizing weight in a homology class*, Topology Appl. 50 (1993), Theorem 3.2); if `F` is
lw-taut then every surface carried by `C_F` is lw-taut (Tollefson–Wang, Theorem 3.3); and for
each nonzero `f ∈ H₂(M, ∂M; ℤ)` the canonical lw-taut surface `F = F₁ + ⋯ + F_n`, the Haken sum of
the finitely many lw-taut normal surfaces of `f` up to normal isotopy, determines the complete
lw-taut face `C_f = C_F`, which carries every lw-taut surface of every class in `[C_f]`, and
`g ∈ [C_f]` implies `C_g ⊆ C_f` (Tollefson–Wang, Theorem 3.7; Agol, §4). Prove that the classes
of `[C_f]` form a cone contained in the cone over a face of the unit ball of `x`.

*Needs:* §1.4, §6.2, §7.1; GeometricTopologyPartII §11.1.

### 7.3 Branched surfaces

Define branched surfaces in `M`, their fibred neighbourhoods `N(B)` with horizontal and vertical
boundary `∂_h N`, `∂_v N`, carried and fully carried surfaces, disks of contact, Reeb components and
incompressible branched surfaces (Floyd–Oertel, *Incompressible surfaces via branched surfaces*,
Topology 23 (1984); Oertel, *Incompressible branched surfaces*, Invent. Math. 76 (1984)). Prove: a
surface fully carried by an incompressible branched surface is incompressible (Floyd–Oertel); the
complementary regions of a Reebless incompressible branched surface are `π₁`-injective (Oertel).
Construct the branched surface `B^F` of a normal surface by identifying normally parallel discs,
and `B_F` by splitting `B^F` along punctured disks of contact. Prove, for `F` the canonical lw-taut
surface of `f`, that `B_f = B_F` is a Reebless incompressible oriented branched surface carrying,
with induced orientation, a surface isotopic to every surface carried by `C_f` (Tollefson–Wang,
§6 and Lemma 6.1, with isotopy in place of cut-and-paste when `M` is irreducible; Agol, §4).

*Needs:* §7.1, §7.2; GeometricTopology §8.1.

### 7.4 Guts

Define `Guts(B) = M\\N(B)` with sutured structure `γ = ∂_v N(B)`, `R(γ) = ∂_h N(B)` oriented by
`B`, and prove that `Guts(B_f)` is a taut sutured manifold; define the complexity `c(Q)` of a
component `Q` of `Guts(B^f)` as the number of normal disc types compatible with `C_f` that cannot be
normally isotoped into `N(B^f)` transverse to the fibres to miss `Q`, and
`c(Guts(B^f)) = max_Q c(Q)` (Agol, §4). Prove Agol's three lemmas: for compact irreducible `M` and
`f` in the interior of a cone over a face of the unit ball with the canonical surface in the
interior of a maximal lw-taut face `C_f`, the restriction `H¹(M) → H¹(Guts(B_f))` is zero (Agol,
Lemma 4.1), and so is `H¹(M) → H¹(Guts(B^f))` (Corollary 4.2); and if `Guts(B_f)` is a product
sutured manifold then `f` is fibred (Lemma 4.3), through the `I`-bundle `L_F` of Tollefson–Wang,
§6, and §2.5. Prove that the preimage of `B^f` under a finite cover is `B^{p*f}` and is contained
in `B^{f̃}` for every `f̃` whose face contains `C_{p*f}` as a facet (Agol, proof of Theorem 5.1).

*Needs:* §2.1, §2.5, §7.2, §7.3; GeometricTopologyPartII §11.1; Tau Ceti `TauCeti.FibersOverCircle`.

**Checks.**
- *A fibred class.* When `f` is fibred the canonical surface is a union of parallel fibres,
  `B_f` is the fibre and `Guts(B_f)` is empty, a product; its complexity is `0`.

### Dependencies

GeometricTopology §§8.1, 8.3, 11.2; Layer 1, §2.1, §2.5, §6.2; GeometricTopologyPartII §11.1.

## Layer 8: relative Euler classes

### 8.1 The relative Euler class and index sums

For a foliation of a sutured manifold with toral boundary define the canonical boundary section of
the tangent plane field over `∂M` relative to the sutured structure and the relative Euler class
`e(F) ∈ H²(M, ∂M; ℤ)` by obstruction theory (Yazdi, §3.1 and Definitions 3.9–3.10). For an
admissible surface `S` in general position, with tangencies of Morse type, define the index sum
`Ind(F, S)` and prove `⟨e(F), [S]⟩ = Ind(F, S)` (Yazdi, Definition 3.2 and §3.3; Thurston,
pp. 115–118). On a closed manifold `e(F)` is GeometricTopologyPartII §11.2's Euler class. Prove the
relative parity condition: `⟨e(F), [S]⟩ ≡ χ_s(S) mod 2` (Yazdi, §3.6), and on a closed manifold the
parity of GeometricTopologyPartII §11.2.

*Needs:* §2.4, §4.1; GeometricTopologyPartII §11.2; CharacteristicClasses §2.1,
CharacteristicClasses §2.2, CharacteristicClasses §2.3.

### 8.2 Roussarie–Thurston general position in sutured manifolds

Prove that in a compact irreducible sutured manifold with a taut foliation, an incompressible and
`∂`-incompressible admissible surface is isotopic, relative to a neighbourhood of its boundary when
the boundary is already in good position, to one each component of which is a leaf or is transverse
to the foliation except at finitely many saddle tangencies (Roussarie, *Plongements dans les
variétés feuilletées*, Publ. Math. IHÉS 43 (1974); Thurston, *A norm for the homology of
3-manifolds*, §3; Yazdi, §3.4; Gabai–Yazdi, §1). The closed case is the route of
GeometricTopologyPartII §11.3; this section proves the general form.

*Needs:* §4.1, §4.2, §8.1; GeometricTopologyPartII §11.3.

### 8.3 The sutured Euler class inequality and taut compact leaves

Prove `|⟨e(F), [S]⟩| ≤ χ_s₋(S)` for every admissible surface in a taut foliation of a sutured
manifold with toral boundary, so that `x_s*(e(F)) ≤ 1` (Yazdi, inequality (3)); Thurston's
relative inequality `x*(e(TF)) ≤ 1` in `H²(M)` and in `H²(M, ∂M)` for Reebless foliations whose
boundary components are leaves or transverse with Reebless induced foliation (Thurston, Corollary 1;
Yazdi, Theorem 3.1). Prove that a compact leaf of a taut oriented foliation of `M` transverse to
`∂M` is a taut surface (Agol, Theorem 3.5; Thurston, Corollary 2), and that the leaves of a
finite-depth taut foliation of §5.2 realize the norm.

*Needs:* §1.4, §8.1, §8.2; GeometricTopologyPartII §11.3.

### 8.4 Gabai's realization theorem

Prove: for compact orientable irreducible `M` with empty or toral boundary, every vertex of the
dual unit ball of `x` in `H²(M, ∂M; ℝ)` is the Euler class of a taut foliation (Gabai, *Problems
in foliations and laminations*, AMS/IP Stud. Adv. Math. 2 (1997), Remark 7.3; Yazdi, Theorem 1.2;
proof in Gabai–Yazdi, *The fully marked surface theorem*). The route is a taut
surface `S` dual to the face of the norm ball on which the vertex is attained, Gabai's foliation
with `S` as a leaf (§5.2), and the equality case of §8.3. Derive that Thurston's Euler class one
conjecture holds when `b₁(M) = 1` (Yazdi, §1).

*Needs:* §5.2, §8.3; GeometricTopologyPartII §11.1.

**Checks.**
- *`Σ_g × S¹`.* The product foliation has Euler class pairing to `2 − 2g` with `[Σ_g]`, a vertex
  of the dual ball `[−(2g − 2), 2g − 2]` along the dual of that class; reversing the transverse
  orientation realizes the other vertex.

### Dependencies

Layers 2, 4 and 5; GeometricTopologyPartII §§11.1–11.3; CharacteristicClasses §§2.1–2.3.

## Layer 9: fully marked surfaces and Yazdi's theorem

### 9.1 Fully marked surfaces

For a taut foliation `F` of a closed or toral-boundary `M`, call a compact incompressible surface
positive (negative) fully marked when each component is a leaf with agreeing (disagreeing)
transverse orientation or has only saddle tangencies, all positive (negative); fully marked when
positive or negative; algebraically fully marked when `⟨e(F), [S]⟩ = ±χ(S)` (Gabai–Yazdi, §1).
Prove that compact leaves are fully marked, that an algebraically fully marked surface is
norm-minimizing, and that it is isotopic to a fully marked one (by §8.2).

*Needs:* §8.2, §8.3.

### 9.2 The fully marked surface theorem

Prove: for `M` closed hyperbolic (Tau Ceti's `TauCeti.IsHyperbolic`), `F` a taut foliation and `S`
algebraically fully marked, there are a surface `S'` homologous to `S` and a taut foliation `G` with
`S'` a union of leaves and the oriented tangent plane fields of `F` and `G` homotopic; if `S` is the
unique norm-minimizing surface in its class up to isotopy, `S' = S` (Gabai–Yazdi, Theorem 1.1 and
Corollary 1.2). Homotopic plane fields have equal Euler classes.

*Needs:* §5.2, §6.6, §9.1; GeometricTopologyPartII §11.2; Tau Ceti `TauCeti.IsHyperbolic`.

### 9.3 Taut foliations of sutured solid tori

Define the standard taut foliations of a sutured solid torus by stacks of generalized saddles
(Yazdi, Example 3.13 and Definition 6.1) and Novikov's based transversal semigroup of a leaf
(Yazdi, Definition 6.3). Prove: a taut foliation of a sutured solid torus all of whose compact
leaves are parallel to the tangential boundary is standard and has maximal relative Euler class,
pairing to `±χ_s(D)` with the meridian disc (Yazdi, Proposition 6.7); every taut foliation of a
sutured solid torus with two or four sutures is standard (Yazdi, Corollary 6.8).

*Needs:* §4.2, §4.3, §8.1.

**Checks.**
- *Zero is not realized.* On the solid torus of §2.4's Check the integral classes of the dual
  ball satisfying the parity condition are `−2, 0, 2`; `±2` are realized by stacks of monkey
  saddles and `0` by no taut foliation (Yazdi, §1.1).
- *Six sutures.* Corollary 6.8 fails with more sutures (Yazdi, Remark 6.9), which is why the
  hypothesis counts sutures.

### 9.4 Curves without periodic orbits under Penner maps

For multicurves `α = a₁ ∪ ⋯ ∪ a_m` and `β = b₁ ∪ ⋯ ∪ b_n` on a closed orientable surface that
together fill it, and a product `f` of positive twists about the `aᵢ` and negative twists about
the `bⱼ` using each at least once (GeometricTopology §1.7.2's Dehn twists and sign convention),
prove that `f^r(c)` is not isotopic to `c` for any essential simple closed curve `c` and any
`r ≥ 1`. The route is Penner's: the vector of geometric intersection numbers with `α ∪ β` grows
under `f` by a Perron–Frobenius matrix (Penner, *A construction of pseudo-Anosov homeomorphisms*,
Trans. Amer. Math. Soc. 310 (1988); Farb–Margalit, *A Primer on Mapping Class Groups*, §14.1,
Theorem 14.4), with the bigon criterion of GeometricTopology §9.3. Only this consequence of
pseudo-Anosov theory is used, and the term pseudo-Anosov is not defined here.

*Needs:* GeometricTopology §1.7.2, GeometricTopology §9.3.

### 9.5 Yazdi's manifolds and theorem

Build Yazdi's manifolds: a mapping torus `M_f` of a closed surface `S` of genus `g ≥ 2` with
monodromy `f` of §9.4 in Yazdi's explicit form, and a Dehn surgery `M` on a curve disjoint from a
fibre (Yazdi, §4). Prove: `b₁(M) = 2` with the unit and dual unit balls of Yazdi's Figure 1 (Yazdi,
Lemma 5.1); `M` is irreducible and atoroidal (Lemma 5.2), hence not Seifert fibred, `b₁ = 2`, and
hyperbolic by geometrization as GeometricTopology §8.6 states it; `S` is the unique norm-minimizing
surface in its class up to isotopy (Lemma 5.4, through §6.6). Prove Yazdi's main theorem: the class
`a = (0, 2 − 2g)` is even, has dual norm one, and is the Euler class of no taut foliation (Yazdi,
§7, through §§9.2–9.3). Derive Tau Ceti's pinned `TauCeti.YazdiEulerClassOneTheorem`, stated in
`Suggested.lean` as `yazdiEulerClassOneTheorem`, and GeometricTopology §10.3's
`yazdi_infinite_family`: the construction runs for every genus `g ≥ 2` (Yazdi, §4), and the
manifolds for different `g` are not homeomorphic. Prove this from Lemma 5.1, by which the norm is
`x(a[S] + b[F]) = (2g − 2)|a| + 2|b|`, `F` Yazdi's genus-two surface. The largest norm of a
primitive integral class spanning a vertex ray of the unit ball is a homeomorphism invariant. Here
it is `2g − 2`, attained at `[S]`, which is primitive since a loop meets `S` once, while the
primitive class on the ray of `[F]` has norm at most `2`.

*Needs:* §6.6, §8.3, §9.2, §9.3, §9.4; GeometricTopology §5.2, GeometricTopology §8.6,
GeometricTopology §10.3; Tau Ceti `TauCeti.YazdiEulerClassOneTheorem`, `TauCeti.EulerClassNormOne`,
`TauCeti.IsHyperbolic`, `TauCeti.GeometrizationConjecture`.

### Dependencies

Layers 5, 6 and 8; GeometricTopology §§1.7.2, 8.6, 9.3 and 10.3.

## Downstream consumers

- **VirtualFibering** (Agol, *Criteria for virtual fibering*, Theorems 3.7, 5.1 and 6.1) consumes:
  1. the norm `x` on `H₂(M, ∂M)` and taut surfaces, Agol's Definitions 3.2–3.3: §1.3, §1.4;
  2. the cover formula and the lifting of taut and lw-taut surfaces: §6.2, §7.2;
  3. compact leaves of taut foliations transverse to `∂M` are taut, Agol's Theorem 3.5: §8.3;
  4. sutured manifolds, product sutured manifolds, complementary sutured manifolds and taut
     sutured balls, Agol's Definition 3.6: GeometricTopology §5.4.1 with §2.1;
  5. the restriction of a norm-additive double-curve sum to a taut decomposition, and taut
     decompositions of products being products, used in Agol's Theorem 3.7: §2.2, §2.3;
  6. the spiralling construction of depth-one foliations and their fibrations of the interior:
     §4.4;
  7. fibres as product complements: §2.5;
  8. normal coordinates, the projective solution space, Haken sums and weight: §7.1;
  9. lw-taut surfaces, complete lw-taut faces and the canonical surface of a class: §7.2;
  10. the branched surfaces `B^f`, `B_f`, Oertel's `π₁`-injectivity of complementary regions and
      their behaviour under finite covers: §7.3, §7.4;
  11. guts, their complexity, and Agol's Lemmas 4.1, 4.3 and Corollary 4.2: §7.4.

  Fibred faces and Tischler's theorem, also used there, are GeometricTopologyPartII §11.1's.
- **GeometricTopology** consumes as stated the proofs of `property_R` (its §5.3, from §6.5) and of
  `yazdi_infinite_family` (its §10.3, from §9.5).
- **Tau Ceti's pinned propositions** `TauCeti.GabaiZeroSurgeryGenusTheorem` and
  `TauCeti.YazdiEulerClassOneTheorem` are proved in §6.5 and §9.5.
- **HeegaardFloer** and **CombinatorialHeegaardFloer**: the detection of the Thurston norm and of
  fibredness by Floer homology (Ozsváth–Szabó, Ni, Ghiggini, Juhász) rests on Gabai's taut
  foliations of §5.2 and the sutured decompositions of Layer 2, which those roadmaps cite from
  here.

## Scope and ownership

This roadmap owns the Thurston norm relative to a boundary subsurface and taut surfaces (Layer 1);
sutured decompositions beyond GeometricTopology §5.4.1, product discs, the sutured norm and the
product criterion for fibres (Layer 2); hierarchies with a prescribed first surface, disc
decompositions, Murasugi sums and the genus of alternating links (Layer 3); `C^{∞,0}` foliations of
sutured manifolds, their stability theorems with boundary, foliated products and depth (Layer 4);
Gabai's construction (Layer 5); the singular and Gromov norms, the cover formula, Gabai's Dehn's
lemma, Gabai's filling theorem, Property R and the zero-surgery theorems, and Gabai's connectivity
of norm-minimizing surfaces (Layer 6); normal-surface theory for the norm, branched surfaces and
guts (Layer 7); relative Euler classes, the sutured inequality and Gabai's realization theorem
(Layer 8); and fully marked surfaces, Penner's growth of curves and Yazdi's theorem (Layer 9).

It does not own:
- sutured manifolds, conditioned surfaces, the combinatorial sutured hierarchy and the integral
  surface minimum (GeometricTopology §5.4.1), nor codimension-one foliations of closed manifolds,
  Reeb stability, Novikov's theorem and the statements of Thurston's inequality and Yazdi's
  theorem (GeometricTopology Layer 10);
- the Thurston norm on `H₂(M, ∂M)` and `H₂(M)`, its dual norm and polyhedrality, fibred faces and
  Tischler's theorem, the Euler class of a foliation with its parity, and Thurston's inequality on
  closed irreducible manifolds with its equality case: GeometricTopologyPartII Layer 11 (open pull
  request 3784). Its scope table assigns Gabai's realization theorem, the singular norm and Yazdi's
  family away from it; they are here;
- Stallings' fibration theorem, the BNS invariant, Agol's RFRS criterion and virtual depth one
  (VirtualFibering), and the RFRS property (RightAngledArtinGroupsAndSpecialCubeComplexes);
- Haken hierarchies, normalization of incompressible surfaces and geometrization
  (GeometricTopology §§8.3, 8.6);
- pseudo-Anosov theory, train tracks and the Nielsen–Thurston classification: only §9.4's
  consequence is proved here. The open TrainTracks roadmap (pull request 6809 of this repository)
  is prior art for Penner's construction, not a supplier;
- Heegaard Floer and sutured Floer homology and their detection theorems (HeegaardFloer,
  CombinatorialHeegaardFloer);
- Kielak's `L²` criterion and the theory of `C⁰` foliations beyond class `C^{∞,0}`.

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners`, `IsManifold`, `ChartedSpace`, `𝓡`, `𝓡∂`; `Homeomorph`; `FundamentalGroup`;
  `Seminorm`; finite intersections of half-spaces as `Set.iInter` of `{x | f x ≤ c}`;
  `Module.finrank`; `ENat`.

### From Tau Ceti

- Homology and surfaces: `TauCeti.secondHomology`, `TauCeti.HomologicalOrientation`,
  `TauCeti.HomologicalOrientation.mapFundamentalClass`, `TauCeti.eulerChar`, `TauCeti.FiniteCWType`,
  `TauCeti.minimalGenus`, `TauCeti.RepresentingSurface`, `SSet.homologyL1Seminorm`.
- Three-manifolds: `TauCeti.IsSphereBoundsBall`, `TauCeti.Orientable`, `TauCeti.IsIncompressible`,
  `TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`, `TauCeti.IsHyperbolic`,
  `TauCeti.GeometrizationConjecture`, `TauCeti.DehnFilling`, `TauCeti.seifertGenus`.
- Foliations: `TauCeti.Foliation`, `TauCeti.Foliation.leaf`, `TauCeti.Foliation.Taut`,
  `TauCeti.Foliation.IsClosedTransversal`, `TauCeti.Foliation.eulerClass`,
  `TauCeti.Foliation.IsEulerClass`, `TauCeti.EulerClassBounded`, `TauCeti.EulerClassNormOne`.
- Pinned propositions proved here: `TauCeti.GabaiZeroSurgeryGenusTheorem`,
  `TauCeti.YazdiEulerClassOneTheorem` (with
  `TauCeti.YazdiEulerClassOneTheorem.not_eulerClassOneConjecture`).

### From TauCetiRoadmap.GeometricTopology

- §1.1, §1.5 (collars, tubular neighbourhoods), §1.7.2 (Dehn twists and their sign), §4.3, §4.3.2
  (Seifert surfaces and Seifert's algorithm), §5.1–§5.3 (exteriors, fillings, `property_R` as
  stated), §5.4.1 (sutured manifolds, conditioned surfaces, decompositions, the combinatorial
  hierarchy, the integral surface minimum), §7.2 (the `ℓ¹` seminorm), §8.1, §8.3 (loop theorem,
  incompressible surfaces, normalization), §8.6 (geometrization as stated), §9.3 (bigon criterion),
  §10.1–§10.3 (foliations, tautness, Novikov, the statement of Yazdi's family), §11.2
  (triangulations).

### From GeometricTopologyPartII (open pull request 3784)

- §11.1: the Thurston norm on `H₂(M, ∂M; ℝ)` and `H₂(M; ℝ)`, its dual norm, the polyhedral unit
  ball with integral dual vertices.
- §11.2: the Euler class of a transversely oriented foliation and its parity.
- §11.3: Thurston's inequality on closed irreducible manifolds by Roussarie–Thurston general
  position, and its equality case for compact leaves.

### From TauCetiRoadmap.AlgebraicTopology

- §6.3 (fundamental classes) and §6.4 (Poincaré–Lefschetz duality) for compact oriented manifolds
  with boundary.

### From TauCetiRoadmap.CharacteristicClasses

- §2.1 (Thom classes), §2.2 (Euler classes as primary obstructions), §2.3 (Euler numbers by
  transverse sections and local indices), for §8.1's relative Euler class.

## References

- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284, arXiv:0707.4522.
- M. Farb and D. Margalit, *A Primer on Mapping Class Groups*, Princeton (2012).
- W. Floyd and U. Oertel, *Incompressible surfaces via branched surfaces*, Topology 23 (1984).
- D. Gabai, *Foliations and the topology of 3-manifolds*, J. Differential Geom. 18 (1983),
  445–503 (Gabai I).
- D. Gabai, *Foliations and the topology of 3-manifolds II*, J. Differential Geom. 26 (1987),
  461–478.
- D. Gabai, *Foliations and the topology of 3-manifolds III*, J. Differential Geom. 26 (1987),
  479–536 (Gabai III).
- D. Gabai, *The Murasugi sum is a natural geometric operation*, Contemp. Math. 20 (1983), and
  *II*, Contemp. Math. 44 (1985).
- D. Gabai, *Taut foliations of 3-manifolds and suspensions of S¹*, Ann. Inst. Fourier 42 (1992),
  193–208.
- D. Gabai, *Problems in foliations and laminations*, AMS/IP Stud. Adv. Math. 2 (1997), 1–34.
- J. Cantwell and L. Conlon, *The sutured Thurston norm*, in *Foliations 2012* (2013), 41–66.
- D. Gabai, *Genera of the alternating links*, Duke Math. J. 53 (1986), 677–681.
- D. Gabai and M. Yazdi, *The fully marked surface theorem*, Acta Math. 225 (2020),
  arXiv:2008.07223.
- A. Haefliger, *Variétés feuilletées*, Ann. Scuola Norm. Sup. Pisa 16 (1962).
- T. Kitayama, *A survey of the Thurston norm*, in *In the tradition of Thurston II* (2022),
  arXiv:2108.08645.
- T. Li, *Laminar branched surfaces in 3-manifolds*, Geom. Topol. 6 (2002), arXiv:math/0204012.
- U. Oertel, *Incompressible branched surfaces*, Invent. Math. 76 (1984), 385–410.
- R. C. Penner, *A construction of pseudo-Anosov homeomorphisms*, Trans. Amer. Math. Soc. 310
  (1988), 179–197.
- R. Roussarie, *Plongements dans les variétés feuilletées et classification de feuilletages sans
  holonomie*, Publ. Math. IHÉS 43 (1974).
- M. Scharlemann, *Sutured manifolds and generalized Thurston norms*, J. Differential Geom. 29
  (1989), 557–614.
- W. P. Thurston, *A norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986),
  no. 339.
- J. L. Tollefson, *Normal surfaces minimizing weight in a homology class*, Topology Appl. 50
  (1993), 63–71.
- J. L. Tollefson and N. Wang, *Taut normal surfaces*, Topology 35 (1996), 55–75.
- M. Yazdi, *On Thurston's Euler class one conjecture*, Acta Math. 225 (2020), 313–368,
  arXiv:1603.03822.
