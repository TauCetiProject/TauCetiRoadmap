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
  `3`-manifold whose boundary is empty or a union of tori, and `S` a properly embedded
  incompressible surface that minimizes `χ₋` in its nonzero class of `H₂(M, ∂M; ℤ)` and has no
  null-homologous union of components. Then `M` carries a taut transversely oriented foliation of
  finite depth, transverse to `∂M`, having every component of `S` as a leaf, and also one with
  these properties other than finite depth that is smooth away from the toral components of `S`.
- *Thurston's inequality on sutured manifolds and Gabai's realization.* The relative Euler class
  of a taut foliation of a sutured manifold with toral boundary, no leaf of which is a sphere or a
  disc, has dual sutured norm at most one. A compact leaf of a taut foliation transverse to the
  boundary is a taut surface. Every vertex of the dual unit ball of the Thurston norm of a compact
  orientable irreducible manifold `M` other than the solid torus, with empty or toral boundary and
  `H₂(M, ∂M; ℝ) ≠ 0`, is the Euler class of a taut foliation.
- *Norms of maps and covers.* For `M` compact orientable with empty or toral boundary, the
  Thurston norm of a class equals the least `χ₋/n` over all continuous maps of surfaces
  representing `n` times the class, and equals half its Gromov norm; under a covering of degree
  `d` the norm of a pulled-back class is `d` times the norm.
- *Property R and the zero-surgery.* For a knot `K ⊂ S³` the zero-surgery `S³₀(K)` is
  irreducible unless `K` is the unknot. A generator of its second homology has minimal genus the
  genus of `K`, so `S³₀(K) ≅ S¹ × S²` only for the unknot. `S³₀(K)` fibres over the circle exactly
  when `K` is fibred. For a norm-minimizing surface in a nonzero class of a compact orientable
  irreducible manifold with toral boundary, disjoint from one boundary torus, all fillings of that
  torus but at most one keep the surface norm-minimizing.
- *Yazdi's theorem.* For `g = 3` and every `g ≥ 6` there is a closed hyperbolic `3`-manifold `M`
  with `b₁(M) = 2`, containing a closed surface of genus `g` that is, up to isotopy, the only
  norm-minimizing surface in its class, and an even class
  `e ∈ H²(M; ℤ)` of dual Thurston norm one that is the Euler class of no taut foliation. These
  manifolds are pairwise non-homeomorphic, and they refute Thurston's Euler class one conjecture.
  The proof runs through the fully marked surface theorem of Gabai and Yazdi: an algebraically
  fully marked surface is, after changing the foliation by a homotopy of plane fields, homologous
  to a union of leaves.
- *Guts.* For a class `f` of a compact orientable irreducible `M`, in the interior of a cone over a
  face of the norm ball, whose canonical least-weight taut normal surface lies in the interior of a
  maximal least-weight taut face, the guts of the associated branched surface admit no cohomology
  from `M`. When the guts are a product, `f` is fibred. These are the results Agol's criterion for
  virtual fibering consumes.

The roadmap builds on GeometricTopology, which supplies sutured manifolds, conditioned surfaces,
the combinatorial sutured hierarchy and the integral surface minimum (its §5.4.1), and
codimension-one foliations with Reeb and Novikov stability (its Layer 10). The Thurston norm on
`H₂(M, ∂M)`, polyhedrality of its unit ball, fibred faces, the Euler class of a smooth foliation
and Thurston's inequality on closed irreducible manifolds come from GeometricTopologyPartII
Layer 11. Tau Ceti supplies the carriers of
foliations, their Euler classes and the pinned statements of Gabai's zero-surgery theorem and
Yazdi's theorem. Agol's RFRS criterion for virtual fibering rests on the sutured
decompositions, depth-one foliations, normal-surface norm theory and guts developed here.

Layer 1 extends the norm to classes relative to any subsurface of the boundary and defines taut
surfaces. Layer 2 develops sutured manifolds beyond GeometricTopology §5.4.1: the sutured norm,
tautness of decompositions in both directions, product discs and fibres. Layer 3 builds
hierarchies starting at a prescribed surface, with disc decompositions and Murasugi sums. Layer 4
sets up foliations of sutured manifolds and their depth. Layer 5 is Gabai's construction. Layer 6
treats Euler classes of `C^{∞,0}` foliations relative to the boundary, the sutured inequality and
Gabai's realization theorem. Layer 7 derives the consequences: singular and Gromov norms, covers,
Dehn filling, Property R. Layer 8 is normal surface theory for the norm (Tollefson–Wang) and the
guts of branched surfaces. Layer 9 proves the fully marked surface theorem and Yazdi's theorem.

## Conventions

- **Manifolds.** Three-manifolds are smooth, compact, connected and oriented unless a statement
  says otherwise, with Mathlib's `ModelWithCorners` charts (`𝓡∂ 3` for boundary). A sutured
  manifold has corners along `∂A(γ)`, presented by GeometricTopology §5.4.1's product collars.
  Irreducible means Tau Ceti's `TauCeti.IsSphereBoundsBall`. Surfaces are smooth, compact,
  oriented and properly embedded, and may be disconnected, unless a statement says they are
  topologically embedded or mapped.
- **Complexity.** For a compact surface `S` with components `Sᵢ`,
  `χ₋(S) = Σᵢ max(−χ(Sᵢ), 0)`. The sutured Euler characteristic of a surface `S` whose boundary
  meets the annular sutures in `k` essential arcs is `χ_s(S) = χ(S) − k/2`, and
  `χ_s₋(S) = Σᵢ max(−χ_s(Sᵢ), 0)` (Yazdi, Definitions 2.12 and 2.14).
- **The norm.** `x` denotes the Thurston norm on `H₂(M, ∂M; ℝ)` of GeometricTopologyPartII
  §11.1, which for closed `M` is the norm on `H₂(M; ℝ)`, and `x_K` its extension to
  `H₂(M, K; ℝ)` for a compact subsurface `K ⊆ ∂M` (§1.3); the case `K = ∅` with `∂M ≠ ∅` is
  §1.3's. Real classes and cohomology classes are related by Poincaré–Lefschetz duality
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
  are of class `C^{∞,0}` (§4.1): leaves smoothly immersed, tangent planes continuous, holonomy
  continuous. Tau Ceti's `TauCeti.Foliation (𝓡 3) ∞ M 2` on a manifold without boundary is the
  smooth case, and §4.1 proves the comparison; every statement whose foliation is smooth says so.
  All foliations here are transversely oriented, and taut means Gabai's tautness for sutured
  manifolds (Yazdi, Definition 2.9), which on a closed manifold is Tau Ceti's
  `TauCeti.Foliation.Taut` for smooth foliations (§4.1 proves the agreement).
- **Euler classes.** The Euler class `e(F)` of a `C^{∞,0}` foliation is the Euler class of its
  continuous oriented tangent plane bundle, relative on a sutured manifold to the canonical
  boundary section (§6.1). For a smooth foliation of a closed manifold it is Tau Ceti's
  `TauCeti.Foliation.eulerClass`, as GeometricTopologyPartII §11.2 develops it (§6.1 proves the
  agreement).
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
`[S ⊕ T] = [S] + [T]` in `H₂(M, K)` and `χ(S ⊕ T) = χ(S) + χ(T)`. Prove that incompressible and
`∂`-incompressible `S`, `T` without sphere or disc components in irreducible `M` with
incompressible boundary can be isotoped, without changing
their classes, so that no circle of `S ∩ T` bounds a disc in `S` or `T` and no arc of `S ∩ T`
cobounds a disc with an arc of `∂S` or `∂T`; then `S ⊕ T` has no sphere or disc components, so
`χ₋(S ⊕ T) = χ₋(S) + χ₋(T)`. These are Thurston's cut-and-paste observations
(Thurston, *A norm for the homology of 3-manifolds*, §1) in the relative form Gabai uses
(Gabai I, §3).

*Needs:* §1.1; GeometricTopology §8.1, GeometricTopology §8.3.

**Checks.**
- *Additivity of `χ`.* Two transverse tori in `T³` meeting in one circle have a double-curve sum
  that is again a torus, `χ = 0 + 0` (by evaluation).
- *`∂`-incompressibility is needed.* In the exterior of a nontrivial knot, push a regular
  neighbourhood of a meridian in the boundary torus into the interior: the annulus `T` obtained is
  incompressible but `∂`-compressible. A minimal genus Seifert surface `S` meets it in arcs that
  cut small discs off `S`, and no isotopy removes them, since the longitude `∂S` meets the meridian
  once.

### 1.3 The norm on `H₂(M, K)`

For a compact subsurface `K ⊆ ∂M` define `x_K(z)` for `z ∈ H₂(M, K; ℤ)` as the least `χ₋(S)`
over surfaces `(S, ∂S) ⊆ (M, K)` representing `z` (Agol, Definition 3.2; Scharlemann, *Sutured
manifolds and generalized Thurston norms*, §1). Prove that `x_K(n z) = n x_K(z)` and
`x_K(z + w) ≤ x_K(z) + x_K(w)` by §1.2, and extend to `H₂(M, K; ℝ)` as a seminorm with
polyhedral unit ball and integral dual vertices. The case `K = ∂M`, and `K = ∅` for closed `M`,
is GeometricTopologyPartII §11.1's norm; every other `K`, the absolute norm on `H₂(M; ℝ)` for
`∂M ≠ ∅` included, is a target here, by the route of GeometricTopologyPartII §11.1 with §1.2's
relative double-curve sums. Prove naturality under diffeomorphisms of pairs and monotonicity
under enlarging `K` through the map `H₂(M, K) → H₂(M, K')` for `K ⊆ K'`.

*Needs:* §1.1, §1.2; GeometricTopologyPartII §11.1.

**Checks.**
- *Knot exteriors.* For the exterior `X_J` of a nontrivial knot `J` and `K` all of `∂X_J`, the
  generator has `x = 2g(J) − 1`. With `K = ∅` the class group `H₂(X_J)` is zero (by evaluation).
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
change the class, and discarding null-homologous unions of components; when `K = ∂M`, a
component of negative Euler characteristic of a taut surface is `∂`-incompressible, since a
`∂`-compression along an essential arc keeps the class and lowers `χ₋` by one; and `n` disjoint
copies of a taut surface of `z` form a taut surface of `n z`. The lifting of taut surfaces to
finite covers is §7.2.

*Needs:* §1.3; GeometricTopology §8.1, GeometricTopology §8.3.

**Checks.**
- *Parallel copies of opposite sign.* Two parallel copies of a fibre `F` of negative Euler
  characteristic with opposite orientations represent `0` and have `χ₋ = 2χ₋(F) > 0`; they are
  excluded both by norm-minimality and by the null-homologous-union clause. For torus fibres, as in
  `T³`, `χ₋ = 0` and only the second clause excludes them.
- *Annuli may `∂`-compress.* In `F × [0, 1]` with `F` of genus at least one with boundary, the
  annulus `α × [0, 1]` over a nonseparating essential curve `α` is taut in `H₂(M, ∂M)` (`χ₋ = 0`,
  incompressible, nonzero class), and a path from `α` to `∂F`, times `[0, 1]`, is a
  `∂`-compressing disc; so the `∂`-incompressibility claim needs negative Euler characteristic.

### Examples

The trefoil and figure-eight exteriors with their fibre surfaces; `Σ_g × S¹` with the classes of
`Σ_g` and of vertical tori; `T³`.

### Dependencies

GeometricTopology Layer 1 and GeometricTopology §§5.4.1, 8.1–8.3 and 11.2; AlgebraicTopology
§§6.3–6.4 for duality;
GeometricTopologyPartII §11.1 for the norm on `H₂(M, ∂M)`.

## Layer 2: sutured manifolds and decompositions

### 2.1 Products, complementary sutured manifolds and balls

On GeometricTopology §5.4.1's sutured manifolds define: the product sutured manifold
`(F × [0, 1], ∂F × [0, 1])` with `R₋ = F × {0}`, `R₊ = F × {1}`, for a compact oriented surface
`F`, closed components allowed; the complementary sutured manifold `M\\S` of a surface `S ⊆ M`, with
`R₊`, `R₋` the two sides of `S` and annular sutures along `∂S` when `∂M` is a union of tori and
`∂S` meets them in essential circles (Gabai I, §2); and the taut sutured ball, a `3`-ball with one
annular suture. Prove that a taut sutured manifold is irreducible and has `R₊`, `R₋`
incompressible and norm-minimizing in `H₂(M, γ)`; that a taut sutured manifold with `γ ≠ ∅` and
trivial fundamental group is a taut sutured ball; and that the product sutured manifold of a
connected `F` other than the sphere is taut.

*Needs:* GeometricTopology §5.4.1, GeometricTopology §8.1; §1.4.

**Checks.**
- *Two sutures on a ball.* A `3`-ball with two parallel sutures has `R₊` an annulus, which is
  compressible, so it is not taut; the ball with one suture is.
- *A fibred complement.* For the fibre `F` of a fibration of `M` over the circle, `M\\F` is the
  product sutured manifold `F × [0, 1]`; for closed `M`, as `Σ_g × S¹`, the fibre is closed and
  `γ = ∅`.
- *The sphere.* The product over `S²` is `S² × [0, 1]`, in which `S² × {1/2}` bounds no ball; it is
  reducible, hence not taut.

### 2.2 The sutured norm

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

### 2.3 Decompositions and tautness in both directions

A sutured manifold decomposition `(M, γ) ⇝_S (M', γ')` is GeometricTopology §5.4.1's
decomposition along a conditioned surface. Prove Gabai's two directions, with the hypotheses of
Gabai I, §3, and Scharlemann, *Sutured manifolds and generalized Thurston norms*, §3. First, if
`(M', γ')` is taut and no component of `S` is a disc whose boundary lies in `R(γ)` or a sphere,
then `(M, γ)` is taut. Second, if `(M, γ)` is taut and `S` is conditioned and incompressible, has
no sphere components, no disc components with boundary in `R(γ)` and no null-homologous nonempty
union of components, and minimizes the sutured norm `x_s` of §2.2 in its class of `H₂(M, ∂M)`,
then `(M', γ')` is taut. Prove that decomposing along a
double-curve sum `G ⊕ F` with `χ₋(G ⊕ F) = χ₋(G) + χ₋(F)` restricts to a taut decomposition of
`M\\G` along `F ∩ (M\\G)` when `G` and `F` are taut (Agol, proof of Theorem 3.7, after Gabai I).

*Needs:* GeometricTopology §5.4.1; §1.2, §1.4, §2.1, §2.2.

**Checks.**
- *Incompressibility is needed.* In the taut sutured ball, the boundary torus `S` of a small solid
  torus `V` in the interior is closed, hence conditioned, and has class `0` with `χ_s₋(S) = 0`, so
  it minimizes `x_s`; decomposing along it leaves `V` with `R(γ′) = ∂V`, which compresses in `V`,
  so the result is not taut. This `S` is compressible and null-homologous.

### 2.4 Product discs and decompositions of products

A product disc in `(M, γ)` is a properly embedded disc meeting `s(γ)` in two points. Prove: a
decomposition along a product disc preserves tautness in both directions (Gabai I, Lemma 3.12, as
cited by Juhász, *Floer homology and surface decompositions*, Geom. Topol. 12 (2008)), and cuts each
of `R₊(γ)`, `R₋(γ)` along the arc in which the disc meets it; every taut decomposition of a product
sutured manifold is a product sutured manifold, with sutures along the cutting surface's
intersection with the product structure (Gabai I, §3; Agol, proof of Theorem 3.7, which cites this);
a taut sutured manifold that becomes a product after product-disc decompositions is a product.

*Needs:* §2.1, §2.3.

**Checks.**
- *Orientation matters off product discs.* In `D² × [0, 1]` with one suture, a disc meeting the
  suture in four points can be oriented in two ways. With one orientation the decomposition gives
  two balls with one suture each, a taut product; with the other each piece is a ball with two
  sutures, which is not taut (§2.1). A product disc gives a taut product with either orientation.
- *`R(γ)` changes.* In `(F × [0, 1], ∂F × [0, 1])` with `F` a pair of pants, the product disc
  `α × [0, 1]` over an essential arc `α` joining two components of `∂F` decomposes it into
  `(A × [0, 1], ∂A × [0, 1])` with `A` an annulus, and `χ₋(R(γ))` drops from `2` to `0`.

### 2.5 Fibres as product complements

Prove: a taut surface `S` in `M` is a fibre of a fibration of `M` over the circle (Tau Ceti's
`TauCeti.FibersOverCircle`, with `S` a fibre) exactly when `M\\S` is a product sutured
manifold, the product structure gluing up across `S` by the monodromy. Prove that a fibre of a
fibration with fibre of negative Euler characteristic is taut and is, up to isotopy, the unique
taut surface in its class (Kitayama, Example 2.4).

*Needs:* §1.4, §2.1, §2.4; Tau Ceti `TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`.

**Checks.**
- *Incompressible is not enough.* Three parallel copies of a fibre, one reversed, form an
  incompressible surface in the fibre class that is not taut, its `χ₋` being three times the
  norm; uniqueness is for taut surfaces.

### Dependencies

GeometricTopology §5.4.1 throughout; Layer 1; GeometricTopologyPartII §11.1 for §2.2.

## Layer 3: hierarchies

### 3.1 Hierarchies adapted to a surface

Prove Gabai's hierarchy theorem in two forms. The existence form: a taut sutured manifold `(M, γ)`,
with `M` not a rational homology sphere containing no essential torus, has a well-groomed sutured
manifold hierarchy `(M, γ) ⇝_{S₁} (M₁, γ₁) ⇝ ⋯ ⇝_{S_n} (M_n, γ_n)` with every `(M_i, γ_i)` taut and
`(M_n, γ_n)` a product sutured manifold, where well groomed means that each `S_i` is connected,
meets `∂M_{i−1}` when `∂M_{i−1} ≠ ∅`, and meets each component of `R(γ_{i−1})` in parallel
coherently oriented nonseparating arcs or circles (Gabai I, Theorem 4.2, as stated by Juhász, *Floer
homology and surface decompositions*, Definition 8.1 and Theorem 8.2; Scharlemann, §4).
Product-disc decompositions (§2.4), after one along a vertical annulus over each closed component of
the base, then cut a taut product into taut sutured balls. The prescribed form: when
`H₂(M, ∂M) ≠ 0`, for any surface `S` in a nonzero class of `H₂(M, ∂M)` that meets the hypotheses
of the second direction of §2.3 (when `A(γ) = ∅`, so that `x_s = x`, these say that `S` is
conditioned and taut), there is such a hierarchy with `S₁ = S` and the later terms well groomed
(Gabai I, §5, in the proof of Theorem 5.5). The existence of some hierarchy is GeometricTopology
§5.4.1's; this section adds the prescribed first surface and the grooming, through
GeometricTopology §5.4.1's complexity and §2.3.

*Needs:* GeometricTopology §5.4.1; §2.2, §2.3, §2.4.

**Checks.**
- *`S³`.* `(S³, ∅)` is taut, `S³` being irreducible and `R(γ)` empty, but every closed surface of
  positive genus in `S³` compresses on one side, so no decomposition along a surface without
  sphere components is taut and `(S³, ∅)` has no hierarchy of this kind; `S³` is a rational
  homology sphere with no essential torus.

### 3.2 Disc decompositions, Murasugi sums and alternating links

Define the complementary sutured manifold of a Seifert surface of a link and disc decompositions.
Here a Seifert surface of an oriented link has no closed components and may be disconnected, and
it is of minimal genus when its Euler characteristic is the largest among such surfaces; for a
knot this is the genus of GeometricTopology §4.3. Prove: a Seifert surface of a non-split link is
of minimal genus exactly when its complementary sutured manifold is taut; a Seifert surface is a
fibre exactly when its complementary sutured manifold decomposes into a product by product discs;
a Murasugi sum of surfaces is of minimal genus when both summands are (Gabai,
*The Murasugi sum is a natural geometric operation*, Contemp. Math. 20 (1983)), and is a fibre
exactly when both summands are (the same paper and its sequel *II*, Contemp. Math. 44 (1985));
and the surface of Seifert's algorithm on a reduced alternating diagram is of minimal genus (Gabai,
*Genera of the alternating links*, Duke Math. J. 53 (1986)).

*Needs:* §2.4, §3.1; GeometricTopology §4.3, GeometricTopology §4.3.2.

**Checks.**
- *Figure-eight and trefoil.* Their alternating diagrams' Seifert surfaces have genus one, and
  half the span `2` of `t² − 3t + 1` and of `t² − t + 1` bounds the genus from below, so both
  surfaces are of minimal genus (by evaluation).
- *Plumbing Hopf bands.* The Murasugi sum of two Hopf bands is the fibre of the trefoil or of the
  figure-eight knot, fibred as both summands are.
- *The unlink.* Two disjoint discs bound the two-component unlink with `χ = 2`, the largest value,
  and their complementary sutured manifold `S² × [0, 1]` is reducible: the first statement needs a
  non-split link. An unknotted untwisted annulus bounding the unlink has `χ = 0`, so it is not of
  minimal genus; its Murasugi sum with a Hopf band is a genus-one surface of the unknot.

### Dependencies

Layer 2; GeometricTopology §§5.4.1 and 4.3 for knot surfaces.

## Layer 4: foliations of sutured manifolds

### 4.1 Foliations of class `C^{∞,0}` and foliations of sutured manifolds

Define a codimension-one foliation of class `C^{∞,0}` of a `3`-manifold with corners: an atlas of
foliated charts to products of a planar model with an interval model, whose transition maps
preserve the plaques, are smooth along them with derivatives continuous in all variables, and
are continuous transversally. Define leaves, the tangent plane field (a continuous oriented
plane subbundle of `TM` once transversely oriented), transverse orientations, closed
transversals and transverse arcs. Prove that a smooth `TauCeti.Foliation (𝓡 3) ∞ M 2` with a
transverse orientation is such a foliation, with the same leaves and tangent plane field. Define a
foliation of a sutured manifold `(M, γ)`: tangent to `R(γ)` with transverse orientation outward
along `R₊` and inward along `R₋`, transverse to `γ` inducing a suspension foliation on each
component, with convex corners along `∂A(γ)` (Yazdi, Definition 2.9 and Remark 2.10). It is taut
when every leaf meets a closed transversal or a transverse arc from `R₋` to `R₊`. Call `R(γ)`
one-sided when it is nonempty and lies wholly in `R₊(γ)` or wholly in `R₋(γ)`. Then no leaf in
`R(γ)` meets such a curve and no foliation of `(M, γ)` is taut; a foliation of `(M, γ)` is called
taut in the interior when every leaf meeting `int M` meets one. Prove that on a closed manifold
tautness is `TauCeti.Foliation.Taut` for smooth foliations (GeometricTopology §10.1).

*Needs:* GeometricTopology §5.4.1, GeometricTopology §10.1, GeometricTopology §10.2; Tau Ceti
`TauCeti.Foliation`, `TauCeti.Foliation.leaf`, `TauCeti.Foliation.Taut`,
`TauCeti.Foliation.IsClosedTransversal`.

**Checks.**
- *Products.* The foliation of `F × [0, 1]` by the surfaces `F × {t}` is a taut foliation of the
  product sutured manifold, every leaf meeting the transverse arc `{p} × [0, 1]`.
- *Concave corners fail.* A foliated `F × [0, 1]` with sutures pushed into the horizontal
  boundary has concave corners and is not a foliation of a sutured manifold in this sense.
- *One-sided boundary.* `T² × [0, 1]` with `γ = ∅` and `R₊(γ) = ∂M` is a taut sutured manifold,
  `M` being irreducible and `R(γ)` two incompressible tori with `χ₋ = 0`; but a closed transversal
  meets no leaf in `∂M` and there is no transverse arc from `R₋(γ) = ∅`, so it carries no taut
  foliation, only foliations taut in the interior.

### 4.2 Reeb stability, Novikov–Rosenberg and Haefliger with boundary

Extend GeometricTopology §10.1–10.2 to `C^{∞,0}` foliations of compact manifolds, closed or with
boundary: Reeb stability for foliations transverse to the boundary, a sphere or disc leaf giving
`S² × S¹` or `D² × S¹` with the product foliation (Yazdi, Theorem 2.5); Novikov–Rosenberg for
Reebless foliations transverse to the boundary: irreducibility or the product foliation of
`S² × S¹`, `π₁`-injective leaves, essential closed transversals (Yazdi, Theorem 2.6); and, for
boundary transverse or tangent to the foliation,
Haefliger's theorem that the union of compact leaves, and of compact leaves of a given
diffeomorphism type, is compact (Haefliger, *Variétés feuilletées*, Ann. Scuola Norm. Sup. Pisa 16
(1962); Yazdi, Theorem 2.4). Prove that a taut foliation of a sutured manifold has no Reeb
component and that its compact leaves are incompressible. Prove that the lift of a taut
foliation to a finite cover is taut, a power of each closed transversal lifting to a closed
transversal.

*Needs:* §4.1; GeometricTopology §10.1, GeometricTopology §10.2.

**Checks.**
- *Tangent boundary.* The foliation of the taut sutured ball `D² × [0, 1]` by the discs
  `D² × {t}` is tangent to `R(γ)` and has disc leaves, and the manifold is not `D² × S¹`; this is
  why Reeb stability is stated for boundary transverse to the foliation.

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
leaves spiralling onto `R(γ)`, and the result is a taut foliation of `(N, γ)` (taut in the
interior when `R(γ)` is one-sided, §4.1); when `R(γ) ≠ ∅` it has depth one and its depth-zero
leaves are the components of `R(γ)`, and when `R(γ) = ∅` nothing is added and it is a fibration of
`N` over the circle with fibre `G`, of depth zero (Gabai I, §5; Agol, proof of Theorem 3.7 and
Figure 2). Prove conversely that a taut foliation of `(N, γ)` of depth at most one whose compact
leaves are exactly the components of `R(γ)` restricts on `int N` to a fibration over the circle,
whose fibres are the depth-one leaves.

*Needs:* §2.1, §2.4, §4.1, §4.3; Tau Ceti `TauCeti.FibersOverCircle`.

**Checks.**
- *Depth at most one is not enough.* The product foliation of `F × [0, 1]` has depth zero, with
  compact leaves `F × {t}` in the interior, and its interior fibres over an interval, not over the
  circle; this is why the converse asks the compact leaves to be exactly the components of
  `R(γ)`.

### Dependencies

GeometricTopology Layer 10 and GeometricTopology §5.4.1; Layer 2.

## Layer 5: Gabai's construction

### 5.1 Foliating one decomposition step

Prove: if `(M, γ) ⇝_S (M', γ')` is a taut decomposition along a surface `S` that is well groomed
or is the prescribed first surface of §3.1, and `(M', γ')` carries a taut foliation `F'` (of
finite depth), then `(M, γ)` carries a taut foliation `F` (of depth at most one more) having the
components of `S` as leaves, obtained by gluing `F'` back along the copies of `S` and spiralling
along `R(γ)` and across annular sutures by §4.3–4.4 (Gabai I, §5). Here and in §5.2, on a sutured
manifold or a component of one whose `R(γ)` is one-sided, for `F'` as for `F`, taut means taut in
the interior (§4.1).

*Needs:* §3.1, §4.3, §4.4.

### 5.2 Taut finite-depth foliations with a prescribed leaf

Prove Gabai's theorem: for `M` compact connected orientable irreducible with `∂M` empty or a
union of tori, and `S` a taut surface (§1.4) representing a nonzero class of `H₂(M, ∂M; ℤ)`,
there is a taut transversely oriented foliation of finite depth, transverse to `∂M`, with every
component of `S` a leaf, inducing on each boundary torus a suspension of a circle homeomorphism
(Gabai I, Theorem 5.5; Kitayama, Theorem 2.15), and a taut transversely oriented foliation with
the same properties other than finite depth that is smooth except possibly along toral components
of `S` (Gabai I, Theorem 5.5). Prove the sutured form: a taut sutured manifold `(M, γ)` with
`∂M ≠ ∅` or `H₂(M) ≠ 0` has a hierarchy of §3.1 and carries a foliation of finite depth that is
taut, or taut in the interior when `R(γ)` is one-sided as in §4.1 (Gabai I, §5).

*Needs:* §1.4, §3.1, §5.1.

### 5.3 The closed form

For closed `M`, state the theorem on Tau Ceti's carriers: a smoothly embedded representative of a
nonzero class whose `χ₋` equals the Thurston norm over topologically embedded representatives, with
every component of negative Euler characteristic, is a union of leaves of a smooth taut
`TauCeti.Foliation (𝓡 3) ∞ M 2`. `Suggested.lean` states it as
`exists_taut_foliation_of_norm_minimizing`, for an `EmbeddedRepresentative` (finitely many disjoint
topologically embedded closed oriented surfaces whose fundamental classes sum to the class), its
`χ₋` `EmbeddedRepresentative.chiMinus`, and `thurstonNorm`, the least such `χ₋`. No nonempty union
of components of such a representative is null-homologous: the other components would represent the
same class with smaller `χ₋`. A compression would lower `χ₋` as well, so the representative is taut.
The topological norm is at most the smooth one, so it minimizes `χ₋` among smooth representatives
and §5.2 applies; no component being a torus, the second foliation of §5.2 is smooth. Prove that a
closed irreducible `M` with `b₁(M) ≥ 1` carries a taut foliation in the sense of §4.1.

*Needs:* §4.1, §4.2, §5.2; Tau Ceti `TauCeti.Foliation`, `TauCeti.Foliation.Taut`,
`TauCeti.IsSphereBoundsBall`; Mathlib `Manifold.IsSmoothEmbedding`.

**Checks.**
- *A null-homologous union.* In `Σ₂ × S¹` the union of two fibres with opposite orientations
  represents `0`. As leaves of a transversely oriented foliation they would both point into one of
  the two regions between them, which a transversal could enter and never leave; so they are not
  both leaves of a taut foliation. The hypotheses exclude this union already: its class is `0`,
  and `χ₋ = 4 > 0 = x(0)`.
- *Irreducibility.* In `(Σ₂ × S¹) # (S² × S¹)` a fibre `Σ₂` away from the summing ball meets
  every other hypothesis, its class having norm `2` since the norm is additive over prime summands
  (§7.1); but the manifold is reducible and not `S² × S¹`, so it carries no taut foliation of
  class `C^{∞,0}` (§4.2), and irreducibility is needed.
- *Wild representatives.* Changing a smooth norm-minimizing surface inside a ball by a connected
  sum with an Alexander horned sphere keeps its class and `χ₋` but makes it wildly embedded, so it
  is a leaf of no foliation; this is why the representative is smoothly embedded.

### Dependencies

Layers 3 and 4.

## Layer 6: relative Euler classes

### 6.1 The Euler class of a `C^{∞,0}` foliation and index sums

For a `C^{∞,0}` foliation `F` of a closed manifold define `e(F) ∈ H²(M; ℤ)` as the Euler class of
its continuous oriented tangent plane bundle (CharacteristicClasses §2.2), and prove that for
smooth `F` it is `TauCeti.Foliation.eulerClass`, the class of GeometricTopologyPartII §11.2, by
naturality of the Euler class under the identification of tangent plane bundles of §4.1. For a
foliation of a sutured manifold with toral boundary define the canonical boundary section of the
tangent plane field over `∂M` relative to the sutured structure and the relative Euler class
`e(F) ∈ H²(M, ∂M; ℤ)` by obstruction theory (Yazdi, §3.1 and Definitions 3.9–3.10). For an
admissible surface `S` in general position, with tangencies of Morse type, define the index sum
`Ind(F, S)` and prove `⟨e(F), [S]⟩ = Ind(F, S)` (Yazdi, Definition 3.2 and §3.3; Thurston,
pp. 115–118). Prove that homotopic oriented plane fields have equal Euler classes, and the parity
condition on a closed manifold: `e(F) ∈ 2H²(M; ℤ)` for every `C^{∞,0}` foliation, the Euler class
of an oriented plane field reducing mod `2` to `w₂(M) = 0` (Yazdi, Proposition 3.12).

*Needs:* §2.2, §4.1; GeometricTopologyPartII §11.2; CharacteristicClasses §2.1,
CharacteristicClasses §2.2, CharacteristicClasses §2.3; Tau Ceti `TauCeti.Foliation.eulerClass`,
`TauCeti.Foliation.IsEulerClass`.

### 6.2 Roussarie–Thurston general position in sutured manifolds

Prove that in a compact irreducible sutured manifold with a taut foliation, an incompressible and
`∂`-incompressible admissible surface is isotopic, relative to a neighbourhood of its boundary when
the boundary is already in good position, to one each component of which is a leaf or is transverse
to the foliation except at finitely many saddle tangencies (Roussarie, *Plongements dans les
variétés feuilletées*, Publ. Math. IHÉS 43 (1974); Thurston, *A norm for the homology of
3-manifolds*, §3; Yazdi, §3.4; Gabai–Yazdi, §1). The closed smooth case is the route of
GeometricTopologyPartII §11.3; this section proves the general form for `C^{∞,0}` foliations.

*Needs:* §4.1, §4.2, §6.1; GeometricTopologyPartII §11.3.

### 6.3 The sutured Euler class inequality and taut compact leaves

Prove `|⟨e(F), [S]⟩| ≤ χ_s₋(S)` for every admissible surface in a taut foliation of a sutured
manifold with toral boundary, so that `x_s*(e(F)) ≤ 1` (Yazdi, inequality (3), stated there with
`|χ_s(S)|` on the right); and Thurston's relative inequality `x*(e(TF)) ≤ 1` in `H²(M)`, and in
`H²(M, ∂M)` with §6.1's relative class when `∂M` is a union of tori, for Reebless `C^{∞,0}`
foliations whose boundary components are leaves or transverse with Reebless induced foliation
(Thurston, Corollary 1; Yazdi, Theorem 3.1 and §3). Both inequalities assume that no leaf of the
foliation is a sphere or a disc; when the boundary is transverse to the foliation, this excludes
exactly the product foliations of `S² × S¹` and `D² × S¹`, by the Reeb stability of §4.2. Prove
that a compact leaf of a taut oriented foliation of `M` transverse to `∂M` is a taut surface
(Agol, Theorem 3.5; Thurston, Corollary 2), and that the leaves of a finite-depth taut foliation
of §5.2 realize the norm.

*Needs:* §1.4, §4.2, §6.1, §6.2; GeometricTopologyPartII §11.3.

**Checks.**
- *Disc and sphere leaves.* The foliation of `D² × S¹` by the discs `D² × {θ}` is taut, with
  `γ = T(γ) = ∂M`; its leaf `D` pairs to `±χ(D) = ±1` with `e(F)` (§6.1), while
  `χ_s₋(D) = 0 = x([D])`. The product foliation of `S² × S¹` pairs to `±2` with `[S²]`, a class
  of norm `0`. Both inequalities fail for these two foliations.

### 6.4 Gabai's realization theorem

Prove: for compact orientable irreducible `M`, not a solid torus, with empty or toral boundary and
`H₂(M, ∂M; ℝ) ≠ 0`, every vertex of the dual unit ball of `x` in `H²(M, ∂M; ℝ)` is the Euler class
of a taut foliation (Gabai, *Problems in foliations and laminations*, AMS/IP Stud. Adv. Math. 2
(1997), Remark 7.3; Yazdi, Theorem 1.2; proof in Gabai–Yazdi, *The fully marked surface
theorem*). The route is a taut surface `S` dual to the face of the norm ball on which the vertex
is attained, Gabai's foliation with `S` as a leaf (§5.2), which has no sphere or disc leaf by
§4.2, and the equality case of §6.3. Derive
that when `b₁(M) = 1` every integral class of dual norm one agrees modulo torsion with the Euler
class of a taut foliation: the dual ball is an interval whose two endpoints are vertices (Yazdi,
§1). This is the real form
of the Euler class one conjecture, not Tau Ceti's integral `TauCeti.EulerClassOneConjecture`.

*Needs:* §4.2, §5.2, §6.3; GeometricTopologyPartII §11.1.

**Checks.**
- *`Σ_g × S¹`.* The product foliation has Euler class pairing to `2 − 2g` with `[Σ_g]`, a vertex
  of the dual ball `[−(2g − 2), 2g − 2]` along the dual of that class; reversing the transverse
  orientation realizes the other vertex.
- *`S³`.* `H²(S³; ℝ) = 0`, so the dual unit ball is the point `0`, its only vertex; but `S³`
  carries no taut foliation, since the closed transversals of one are essential (§4.2) and
  `π₁(S³)` is trivial. Hence the hypothesis `H₂(M, ∂M; ℝ) ≠ 0`.
- *The solid torus.* For `D² × S¹`, `H₂(M, ∂M; ℝ) = ℝ[D]` with `x([D]) = 0`, so the dual unit ball
  is the point `0`. A foliation transverse to the boundary pairs oddly with `[D]`, its index sum
  on `D` having the parity of the Poincaré–Hopf sum `χ(D) = 1` (§6.1), so `0` is realized by no
  taut foliation. Hence the solid torus is excluded.

### Dependencies

Layers 2, 4 and 5; GeometricTopologyPartII §§11.1–11.3; CharacteristicClasses §§2.1–2.3.

## Layer 7: consequences of the construction

### 7.1 Singular and Gromov norms

Define the singular norm `x_sg(z)` as the infimum of `χ₋(S)/n` over continuous maps
`f : (S, ∂S) → (M, ∂M)` of compact oriented surfaces with `f_*[S] = n z`, `n ≥ 1`, and the
Gromov norm on `H₂(M, ∂M; ℝ)` as the `ℓ¹`-seminorm of relative cycles, extending Tau Ceti's
`SSet.homologyL1Seminorm` to pairs. Prove Gabai's theorem `x = x_sg = ‖·‖₁ / 2` on `H₂(M; ℝ)`
and `H₂(M, ∂M; ℝ)` for `M` compact orientable with empty or toral boundary (Gabai I, Corollary
6.18; Kitayama, Theorem 2.22). The route:
- `x_sg ≤ x`, an embedded surface being a map.
- `x ≤ x_sg` for irreducible `M`. On the solid torus `x = 0` and there is nothing to prove.
  Otherwise `M` is closed or `∂M` is incompressible, so no component of a taut representative `S`
  of `z` is a sphere or a disc: take the taut foliation of §5.2 with `S` as a leaf, so
  `⟨e(F), z⟩ = χ(S) = −x(z)`, and Thurston's inequality for maps of surfaces in
  general position with respect to `F`, `|⟨e(F), f_*[S']⟩| ≤ χ₋(S')` (Gabai I, §6; §6.3 for the
  boundary case).
- `x_sg = ‖·‖₁ / 2`, elementary in both directions: a map of a surface of genus `g ≥ 1` pushes
  forward a fundamental cycle of `ℓ¹`-norm at most `4g − 4 + ε` (by finite covers), so
  `‖·‖₁ ≤ 2 x_sg`; and an integral cycle representing `n z` with `N` simplices glues along its
  edges to a surface of `χ₋ ≤ N/2` mapping to `M`, so `2 x_sg ≤ ‖·‖₁`.
- Reducible `M`: make a map of a surface transverse to a system of separating spheres and surger
  it along the preimage circles, which bound discs mapping into the spheres; `χ₋` does not
  increase, the summands `S¹ × S²` contribute norm zero, and both `x` and `x_sg` are additive over
  the prime summands.

Prove that the Gromov norm does not increase under pushforward, so neither does `x` under maps of
pairs; in particular `x` is a homotopy invariant, and `x(z) ≤ χ₋(S)` for every topologically
embedded, possibly wild, surface `S` representing `z`. `Suggested.lean` states the closed integral
form of `x ≤ x_sg` as `nsmul_thurstonNorm_le_chiMinus`, for a `SingularRepresentative` (finitely
many closed oriented surfaces mapped continuously, whose image fundamental classes sum to the
class) and its `χ₋` `SingularRepresentative.chiMinus`, and the closed integral form of
`x = ‖·‖₁ / 2` as `homologyL1Seminorm_eq_two_mul_thurstonNorm`, on Tau Ceti's
`SSet.homologyL1Seminorm` of the image of the class in real homology.

*Needs:* §5.2, §6.3; GeometricTopologyPartII §11.3; GeometricTopology §7.2, GeometricTopology
§8.2; Tau Ceti `SSet.homologyL1Seminorm`.

### 7.2 Finite covers

For `M` compact orientable with empty or toral boundary, prove that for a finite cover
`p : M̃ → M` of degree `d` and `z ∈ H₂(M, ∂M; ℝ)` or `H₂(M; ℝ)`, `x(p^!(z)) = d · x(z)`, `p^!` the
transfer, the class of the preimage of a representative (Gabai I, Corollary 6.13; Kitayama,
Corollary 2.17; Yazdi, Theorem 2.19); that `p*` preserves the dual Thurston norm (Yazdi,
Proposition 2.20); and, for `M` moreover irreducible, that the preimage of a taut surface is taut.
The inequality `≤` is the preimage. For `≥`, `x = ‖·‖₁ / 2` (§7.1), `p_* p^! z = d z`, and
pushforward does not increase `‖·‖₁`, so `d ‖z‖₁ ≤ ‖p^! z‖₁`. For the tautness of preimages, lift
the taut foliation of §5.2 with `S` as a leaf to `M̃`, which is taut by §4.2; the preimage of `S`
is a union of compact leaves transverse to `∂M̃`, hence taut by §6.3. `Suggested.lean` states the
closed integral form as `thurstonNorm_transfer`, with Tau Ceti's chain-level transfer
`IsCoveringMap.singularTransfer` of a covering with finite fibres.

*Needs:* §1.4, §4.2, §5.2, §6.3, §7.1; Tau Ceti `IsCoveringMap.singularTransfer`.

### 7.3 Dehn's lemma for higher genus and immersed genus

Prove Gabai's generalization of Dehn's lemma: a map `f : S → M` of a compact surface with connected
boundary, embedding `∂S` with `f⁻¹(f(∂S)) = ∂S`, can be replaced by an embedded surface with the
same boundary and genus at most that of `S` (Gabai I, Corollary 6.23); and that the genus of a
knot in `S³` equals the least genus of a map of a surface bounding it that is an embedding near the
boundary (Gabai I, Corollary 6.22).

*Needs:* §7.1; GeometricTopology §4.3.

### 7.4 Dehn filling

Prove Gabai's filling theorem: let `M` be compact orientable irreducible with `∂M` a union of tori,
`P` a component of `∂M`, and `S` a norm-minimizing surface representing a nonzero class of
`H₂(M, ∂M)`, disjoint from `P`. Then
for all slopes `α` on `P` but at most one, `S` remains norm-minimizing in the filling `M(α)`
(Gabai, *Foliations and the topology of 3-manifolds II*, J. Differential Geom. 26 (1987),
Corollary 2.4).

*Needs:* §5.2, §7.1; GeometricTopology §5.2.

### 7.5 Knots: Property R, the Poenaru conjecture, zero-surgery genus and fibredness

For a knot `K ⊂ S³` with a minimal genus Seifert surface `R`, prove that the zero-surgery `S³₀(K)`
carries a taut finite-depth foliation with the capped-off surface `R̂` as a leaf (Gabai III,
Theorem 2 of the introduction). Derive: `S³₀(K)` is irreducible for nontrivial `K` (the Poenaru
conjecture); a generator of `H₂(S³₀(K); ℤ)` has minimal genus `g(K)` (Gabai III, Corollary 8.3,
which is Corollary 5 of the introduction); and that `K` is fibred exactly when `S³₀(K)` fibres
over the circle (Gabai III, Corollary 6 of the introduction).

Prove Tau Ceti's pinned `TauCeti.GabaiZeroSurgeryGenusTheorem`, stated in `Suggested.lean` as
`gabaiZeroSurgeryGenusTheorem`, on its carriers. Its `Y` is any space with a `TauCeti.DehnFilling`
structure along the preferred longitude, for any solid torus neighbourhood `Φ` of `K`, whose
boundary torus may be wild in `S³`. Prove that every such `Y` is homeomorphic to the smooth
zero-surgery of GeometricTopology §5.2. Route: choose a tube `N` of `K` (GeometricTopology §1.5)
inside the open set `Φ(int V)`, `V` the solid torus, and a thinner standard solid torus `W` about
the core of `V` inside `Φ⁻¹(int N)`. The torus `Φ⁻¹(∂N)` is locally flat in
`V ∖ int W ≅ T² × [0, 1]`, so isotopic to a PL torus (GeometricTopology §11.2), and it is
incompressible there: it separates the two boundary tori, and a compression would leave a sphere
homologous to `T² × {0}` in an irreducible manifold. So it is parallel to `∂V` (Yazdi, Lemma 2.22,
for the closed surface `T²`), and `Φ(V) ∖ int N` is a collar of `Φ(∂V)`. Absorbing the collar into
the glued solid torus makes `Y` a filling of the exterior of `N` along the longitude carried through
the collar, which is again null-homologous in the exterior and so the preferred one, and fillings
along one slope are homeomorphic (GeometricTopology §5.2). `TauCeti.minimalGenus` ranges over
topologically embedded surfaces, so it is a homeomorphism invariant. A capped-off Seifert surface
gives `minimalGenus ≤ g(K)`. For the reverse, for nontrivial `K`: `S³₀(K)` is irreducible, so
`π₂ = 0` by the sphere theorem and no sphere represents the generator; and a topologically embedded
surface of genus `h ≥ 1` has `2h − 2 = χ₋ ≥ x = 2g(K) − 2` by §7.1, `x` being computed by the leaf
`R̂`. Derive GeometricTopology §5.3's `property_R`, that no filling of a nontrivial knot exterior is
`S¹ × S²`, directly from the genus theorem: a filling of slope `p/q ≠ 0` has `H₁ ≅ ℤ/p`, not `ℤ`,
and a homeomorphism `S³₀(K) ≅ S¹ × S²` would give the generator minimal genus `0 ≠ g(K)`. This
discharges the proofs of `property_R` and of `TauCeti.GabaiZeroSurgeryGenusTheorem` that
GeometricTopology §5.3 and Tau Ceti assign elsewhere.

*Needs:* §2.5, §5.2, §7.1, §7.4; GeometricTopology §1.5, GeometricTopology §5.1, GeometricTopology
§5.2, GeometricTopology §5.3, GeometricTopology §4.3, GeometricTopology §8.1, GeometricTopology
§11.2; Tau Ceti
`TauCeti.GabaiZeroSurgeryGenusTheorem`, `TauCeti.minimalGenus`, `TauCeti.seifertGenus`,
`TauCeti.DehnFilling`.

**Checks.**
- *The unknot.* `S³₀(unknot) = S¹ × S²`, whose generator is the sphere, of genus `0 = g(unknot)`.
- *The trefoil.* `S³₀(trefoil)` is a torus bundle with fibre the capped-off fibre of the trefoil,
  of genus one, consistent with the fibredness statement; its norm is `0`, and the genus bound
  `1` comes from `π₂ = 0` alone.

### 7.6 Sequences of disjoint norm-minimizing surfaces

Prove Gabai's connectivity theorem: two homologous norm-minimizing surfaces `P`, `Q` in a closed
orientable `M` are joined by a sequence `P = P₀, …, P_n = Q` of norm-minimizing surfaces in the same
class with consecutive terms disjoint after isotopy (Gabai I; Yazdi, Theorem 5.3).

*Needs:* §1.2, §1.4, §5.2.

### Dependencies

Layers 5 and 6; GeometricTopologyPartII §11.3; GeometricTopology Layers 4, 5 and 10 and
GeometricTopology §§7.2 and 8.1–8.2.

## Layer 8: normal surfaces, branched surfaces and guts

### 8.1 Normal coordinates and the projective solution space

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

### 8.2 Least-weight taut surfaces

For `M` irreducible, so that every nonzero class has a taut representative (§1.4), define a
least-weight taut (lw-taut) normal surface: taut and of least weight among taut surfaces in its
class. Prove: `n` copies of an lw-taut surface are lw-taut; the preimage of an
lw-taut surface in a finite cover, for the lifted triangulation, is lw-taut (Tollefson, *Normal
surfaces minimizing weight in a homology class*, Topology Appl. 50 (1993), Theorem 3.2); if `F` is
lw-taut then every surface carried by `C_F` is lw-taut (Tollefson–Wang, Theorem 3.3); and for
each nonzero `f ∈ H₂(M, ∂M; ℤ)` the canonical lw-taut surface `F = F₁ + ⋯ + F_n`, the Haken sum of
the finitely many lw-taut normal surfaces of `f` up to normal isotopy, determines the complete
lw-taut face `C_f = C_F`, which carries every lw-taut surface of every class in `[C_f]`, and
`g ∈ [C_f]` implies `C_g ⊆ C_f` (Tollefson–Wang, Theorem 3.7; Agol, §4). Prove that the classes
of `[C_f]` form a cone contained in the cone over a face of the unit ball of `x`.

*Needs:* §1.4, §7.2, §8.1; GeometricTopologyPartII §11.1.

### 8.3 Branched surfaces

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

*Needs:* §8.1, §8.2; GeometricTopology §8.1.

### 8.4 Guts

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

*Needs:* §2.1, §2.5, §8.2, §8.3; GeometricTopologyPartII §11.1; Tau Ceti `TauCeti.FibersOverCircle`.

**Checks.**
- *A fibred class.* When `f` is fibred the canonical surface is a union of parallel fibres,
  `B_f` is the fibre `F` and `Guts(B_f) = M\\N(F)` is the product sutured manifold `F × [0, 1]`,
  not empty, so the hypothesis of Agol's Lemma 4.3 holds; its complexity is `0`.

### Dependencies

GeometricTopology §§8.1, 8.3, 11.2; Layer 1, §2.1, §2.5, §7.2; GeometricTopologyPartII §11.1.

## Layer 9: fully marked surfaces and Yazdi's theorem

### 9.1 Fully marked surfaces

For a taut foliation `F` of a closed or toral-boundary `M`, call a compact incompressible surface
positive (negative) fully marked when each component is a leaf with agreeing (disagreeing)
transverse orientation or has only saddle tangencies, all positive (negative); fully marked when
positive or negative; algebraically fully marked when `⟨e(F), [S]⟩ = ±χ(S)` (Gabai–Yazdi, §1).
Prove that compact leaves are fully marked, that an algebraically fully marked surface is
norm-minimizing, and that it is isotopic to a fully marked one (by §6.2).

*Needs:* §6.2, §6.3.

### 9.2 The fully marked surface theorem

Prove: for `M` closed hyperbolic (Tau Ceti's `TauCeti.IsHyperbolic`), `F` a taut foliation and `S`
algebraically fully marked, there are a surface `S'` homologous to `S` and a taut foliation `G` of
class `C^{∞,0}`, possibly not smooth since it is built by `I`-bundle replacement, with `S'` a union
of leaves and the oriented tangent plane fields of `F` and `G` homotopic; if `S` is the unique
norm-minimizing surface in its class up to isotopy, `S' = S` (Gabai–Yazdi, Theorem 1.1 and
Corollary 1.2). By §6.1, `e(G) = e(F)`. The hyperbolic input is that a closed hyperbolic
`3`-manifold is irreducible and every torus in it is compressible (Gabai–Yazdi, Corollary 2.7),
which is GeometricTopology §7.3's irreducibility and atoroidality of finite-volume hyperbolic
manifolds, a closed hyperbolic manifold having finite volume.

*Needs:* §4.1, §5.2, §6.1, §7.6, §9.1; GeometricTopology §7.3; GeometricTopologyPartII §11.2; Tau
Ceti `TauCeti.IsHyperbolic`, `TauCeti.HyperbolicMetric.hasFiniteVolume_of_compactSpace`.

### 9.3 Taut foliations of sutured solid tori

Define the standard taut foliations of a sutured solid torus by stacks of generalized saddles
(Yazdi, Example 3.13 and Definition 6.1) and Novikov's based transversal semigroup of a leaf
(Yazdi, Definition 6.3). Prove: a taut foliation of a sutured solid torus all of whose compact
leaves are parallel to the tangential boundary is standard and has maximal relative Euler class,
pairing to `±χ_s(D)` with the meridian disc (Yazdi, Proposition 6.7); every taut foliation of a
sutured solid torus with two or four sutures is standard (Yazdi, Corollary 6.8).

*Needs:* §4.2, §4.3, §6.1.

**Checks.**
- *Zero is not realized.* On the solid torus of §2.2's Check, with two sutures and `χ_s(D) = −2`,
  every taut foliation is standard and pairs to `±2` with `D`; both signs occur, by the two stacks
  of monkey saddles, and `0`, the centre of the dual ball `[−2, 2]`, is realized by no taut
  foliation (Yazdi, §1.1).
- *Six sutures.* Corollary 6.8 fails with more sutures (Yazdi, Remark 6.9), which is why the
  hypothesis counts sutures.

### 9.4 Curves without periodic orbits under Penner maps

Let `α = a₁ ∪ ⋯ ∪ a_m` and `β = b₁ ∪ ⋯ ∪ b_n` be multicurves on a closed orientable surface `S`,
in minimal position with each other (GeometricTopology §9.3's bigon criterion) and together
filling `S`, and `f` a product of twists about the `aᵢ` of one sign and about the `bⱼ` of the
other, using each curve at least once (GeometricTopology §1.7.2's Dehn twists and sign
convention). Prove that `f^r(c)` is not isotopic to `c` for any essential simple closed curve `c`
and any `r ≥ 1`. The route is Penner's, through the bigon track `τ` of `α ∪ β` and measures on
it only:
- smoothing each intersection point of `α ∪ β` according to the signs gives a train track `τ`
  whose complementary regions are discs, `α ∪ β` filling `S`; each twist maps `τ` to a track
  carried by `τ`, acting on measures by a nonnegative integral matrix, and the matrix of `f` has a
  positive power (Penner, *A construction of pseudo-Anosov homeomorphisms*, Trans. Amer. Math.
  Soc. 310 (1988), §3; Farb–Margalit, *A Primer on Mapping Class Groups*, §14.1, Theorem 14.4);
- Perron–Frobenius for this primitive matrix (Mathlib `Matrix.IsPrimitive.isIrreducible`, Tau
  Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`) gives a measure `μ` on `τ` of full support
  with `f_*μ = λμ`, `λ > 1`;
- define `i(μ, c)` as the least total `μ`-measure of branches crossed by a curve isotopic to `c`
  transverse to `τ`, and prove it is natural under carrying maps, `i(f_*μ, f(c)) = i(μ, c)`, and
  positive for essential `c`: a curve realizing `i(μ, c) = 0` misses `τ` and so lies in a
  complementary disc (Penner–Harer, *Combinatorics of train tracks*, Ann. of Math. Stud. 125
  (1992), Chapter 1);
- if `f^r(c)` is isotopic to `c` then `λ^r i(μ, c) = i(f^r_*μ, f^r(c)) = i(μ, c)`, so
  `i(μ, c) = 0`, which is impossible.

Only this consequence of pseudo-Anosov theory is used, and the term pseudo-Anosov is not defined
here.

*Needs:* GeometricTopology §1.7.2, GeometricTopology §9.3; Mathlib `Matrix`, `Matrix.IsPrimitive`,
`Matrix.IsPrimitive.isIrreducible`; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`.

### 9.5 Yazdi's monodromy

Fix `g = 3` or `g ≥ 6` and a closed oriented surface `S` of genus `g` with Yazdi's explicit
handle model (Yazdi, Figures 9–14). Build Yazdi's curves (Yazdi, §4, Step I):
- a nonseparating oriented curve `γ` with an annulus neighbourhood `A`, `∂A = γ₊ ∪ γ₋`;
- points `p₁, p₂, p₃ ∈ γ₊` and `q₁, q₂, q₃ ∈ γ₋`, cyclically ordered in the direction of `γ`;
- disjoint arcs `lᵢ ⊂ A` from `qᵢ` to `pᵢ`, and disjoint arcs `mᵢ ⊂ A` from `q_{i+1}` to `pᵢ`,
  each `mᵢ` being `lᵢ` with the arc `q_{i+1}qᵢ` of `γ₋` added and pushed off, indices mod `3`;
- disjoint arcs `δᵢ ⊂ S ∖ int A` from `pᵢ` to `q_{i−1}`;
- `α = ⋃ᵢ (lᵢ ∪ δᵢ)` and `β = ⋃ᵢ (mᵢ ∪ δᵢ)`.

Prove that `α` and `β` are nonseparating simple closed curves with `β = α − γ` as oriented
cut-and-paste, so `[α] ≠ [β]` in `H₁(S)`. Take Yazdi's filling system `a₁, …, a_{g+1}`,
`b₁, …, b_g` (Figures 12 and 13) and `f` the product, applied in this order, of negative twists
about the `aᵢ` with `i ∉ {2, 3}`, positive twists about the `bⱼ` with `j ≠ 2`, negative twists
about `a₃` and `a₂`, and a positive twist about `b₂`; for `g = 3`,
`f = τ_{b₂} τ_{a₂}⁻¹ τ_{a₃}⁻¹ τ_{b₁} τ_{b₃} τ_{a₁}⁻¹ τ_{a₄}⁻¹` (Yazdi, proof of Lemma 4.1). Prove:
- the `aᵢ` and the `bⱼ` are in minimal position and fill `S`, so §9.4 applies to `f`;
- `f(α) = β`: every twist curve other than `a₂, a₃, b₂` is disjoint from `α`, and
  `τ_{b₂} τ_{a₂}⁻¹ τ_{a₃}⁻¹(α) = β`, checked arc by arc;
- in Yazdi's basis `r₁, s₁, …, r_g, s_g` of `H₁(S; ℤ)`, `f_*` is the matrix `W` (`g = 3`) or `V`
  (`g ≥ 6`) of Yazdi's proof, computed from `[τ_c(x)] = [x] ± ⟨c, x⟩[c]` with the sign of
  GeometricTopology §1.7.2, and `det(f_* − I) = ±(g + 1)` by Yazdi's row reduction (for `g = 3`,
  `det(W − I) = −4`, by evaluation);
- hence `f_* − I` is injective on `H₁(S; ℚ)` and the mapping torus
  `M_f = S × [0, 1] / (x, 1) ∼ (f(x), 0)` has `rank H₂(M_f) = 1`, by the Wang sequence (Yazdi,
  Lemma 4.1).

*Needs:* §9.4; GeometricTopology §1.7.2, GeometricTopology §9.3; Tau Ceti
`TauCeti.MappingTorusPresentation`; Mathlib `Matrix.det`.

**Checks.**
- *Why not `g = 4, 5`.* Yazdi's filling system and matrix pattern start at genus `6`; genera `4`
  and `5` need a separate determinant computation (Yazdi, Remark 4.2), so they are not claimed.
- *Symplectic sanity.* `det W = 1`, as for any matrix preserving the intersection form (by
  evaluation).

### 9.6 Yazdi's manifolds and theorem

Let `U = A × [1/4, 3/4] ⊂ M_f` and let `N` be the sutured solid torus of §2.2's Check, with
meridian disc `D`. Define `M = (M_f ∖ int U) ∪ N`, glued transverse boundary to transverse
boundary and tangential boundary to tangential boundary so that `∂D` is
`⋃ᵢ (lᵢ × {3/4} ∪ mᵢ × {1/4} ∪ pᵢ × [1/4, 3/4] ∪ qᵢ × [1/4, 3/4])` (Yazdi, §4, Step III). Prove:

- (Yazdi, Lemma 5.1) `rank H₂(M) = 2`, by Mayer–Vietoris for `M_f = (M_f ∖ int U) ∪ U` and
  `M = (M ∖ int N) ∪ N`, with `H₂(M; ℝ)` spanned by the fibre `[S]` and the class of the closed
  genus-two surface `F`, the union of `D`, the bands `δᵢ × [1/4, 3/4]` and the annuli
  `α × [3/4, 1]` and `β × [0, 1/4]`, closed up by `f(α) = β`. `[S]` and `[F]` are independent, the
  core of `N` meeting `F` once and missing `S`, and a vertical loop meeting `S` once and missing
  `F`. The norm is `x(u[S] + v[F]) = (2g − 2)|u| + 2|v|`: build taut foliations `𝓕₁`, `𝓕₂` from a
  standard stack of monkey saddles on `N` (§9.3) pairing to `−2`, respectively `2`, with `D`, the
  product foliation on `S × ([3/4, 1] ∪ [0, 1/4])`, and a foliation of
  `(S ∖ int A) × [1/4, 3/4]` transverse to the interval with shift holonomies on
  `γ± × [1/4, 3/4]` (§4.3); their Euler classes take `χ(S)` on `[S]`, and `χ(F)`, respectively
  `−χ(F)`, on `[F]` by index sums (§6.1), and §6.3 then gives `x([S]) = 2g − 2`, `x([F]) = 2` and
  `x([S] ± [F]) = 2g` (Yazdi, equalities (14)–(17)).
- (Yazdi, Lemma 5.2) `M` is irreducible, since it carries a taut foliation and is not `S² × S¹`
  (§4.2), and atoroidal: an incompressible torus is isotoped off `N` and `M ∖ int N` is atoroidal,
  using §9.4 for the absence of periodic curves of `f`.
- `M` is hyperbolic. Geometrization (GeometricTopology §8.6, the statement
  `TauCeti.GeometrizationConjecture`) gives the closed orientable irreducible `M` a geometric torus
  decomposition. Its tori are locally flat and incompressible, and by Lemma 5.2 `M` contains no such
  torus, a locally flat torus being isotopic to a smooth one (GeometricTopology §11.2); so the
  decomposition has no tori, and its single piece `M` is Seifert fibred or finite-volume hyperbolic.
  `M` is not Seifert fibred: a closed orientable irreducible Seifert fibred space contains an
  incompressible vertical torus unless its base is `S²` with at most three cone points or `P²` with
  at most one (SeifertFiberedSpaces §3.2), and over those bases `b₁ ≤ 1` by the fibre exact sequence
  (SeifertFiberedSpaces §2.2), their orbifold fundamental groups having finite abelianization, while
  `b₁(M) = 2`. The piece is all of `M` with its own smooth structure, so its complete finite-volume
  hyperbolic metric gives `TauCeti.IsHyperbolic M`.
- (Yazdi, Lemma 5.4) `S` is the unique norm-minimizing surface in its class up to isotopy: by §7.6
  a second one may be taken disjoint from `S`, and it is then isotopic to `S` through the
  incompressible surfaces of the product `(S ∖ int A) × [0, 1]` and of the solid torus
  `(A × [0, 1/4]) ∪ N ∪ (A × [3/4, 1])` (Yazdi, Lemmas 2.21 and 2.22).
- (Yazdi, §7, Main Theorem) In the coordinates given by the values on `([F], [S])` the dual unit
  ball is the square with vertices `(±2, ±(2g − 2))`, and the class `a = (0, 2 − 2g)` is the
  midpoint of an edge, so §6.4 does not realize it. Pin it integrally as `a = 2b` for any
  `b ∈ H²(M; ℤ)` with `⟨b, [F]⟩ = 0` and `⟨b, [S]⟩ = 1 − g`, which exists since the vertical
  loop meets `S` once and misses `F`, so that a multiple by `±(1 − g)` of its Poincaré dual is such
  a `b`; `H²(M; ℤ)` may have torsion, and every such `a` serves. Then `a` is even, has dual norm
  one, and is the Euler class of no taut foliation of class `C^{∞,0}`: if `a = e(𝓕)` then `S` is
  algebraically fully marked, so by §9.2 (with §6.1 for the Euler class of the new foliation) `S`
  may be taken to be a leaf; cutting along `S`, the vertical annuli `∂(S ∖ int A) × [0, 1]` are
  isotoped so that the foliations they inherit are suspensions (Yazdi, Lemma 5.5, through §6.2),
  so the induced foliation of the sutured solid torus `N' = (A × [0, 1/4]) ∪ N ∪ (A × [3/4, 1])`
  is taut, the bands `δᵢ × [0, 1]` carry product foliations (§6.2 and Poincaré–Hopf), and
  `0 = ⟨a, [F]⟩ = Ind(𝓕|N', D')`, contradicting §9.3.

Derive Tau Ceti's pinned `TauCeti.YazdiEulerClassOneTheorem`, stated in `Suggested.lean` as
`yazdiEulerClassOneTheorem`: `EulerClassNormOne a` holds on Tau Ceti's topological embeddings
because `x` is a homotopy invariant bounded by `χ₋` of every topologically embedded surface
(§7.1), with `S` realizing equality, and a smooth taut `TauCeti.Foliation` with Euler class `a` is
a `C^{∞,0}` one (§4.1, §6.1). Derive GeometricTopology §10.3's `yazdi_infinite_family`: the
manifolds for different `g` are not homeomorphic. By Lemma 5.1 the unit ball of `x` has vertex
rays spanned by `[S]` and `[F]`; the largest norm of a primitive integral class on a vertex ray is
a homeomorphism invariant (§7.1). Here it is `2g − 2`, attained at `[S]`, which is primitive since
a loop meets `S` once, while the primitive class on the ray of `[F]` has norm at most `2`; and
`2g − 2 > 2` for `g ≥ 3`.

*Needs:* §2.2, §4.2, §4.3, §6.1, §6.2, §6.3, §6.4, §7.1, §7.6, §9.2, §9.3, §9.4, §9.5;
GeometricTopology §5.2, GeometricTopology §8.4, GeometricTopology §8.6, GeometricTopology §10.3,
GeometricTopology §11.2; SeifertFiberedSpaces §2.2, SeifertFiberedSpaces §3.2; Tau Ceti
`TauCeti.YazdiEulerClassOneTheorem`, `TauCeti.EulerClassNormOne`, `TauCeti.IsHyperbolic`,
`TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition`,
`TauCeti.IsFiniteVolumeHyperbolic`.

### Dependencies

Layers 5, 6 and 7; GeometricTopology §§1.7.2, 7.3, 8.4, 9.3 and 10.3; GeometricTopology §§8.6
and 11.2 and SeifertFiberedSpaces §§2.2 and 3.2 for the hyperbolicity of Yazdi's manifolds.

## Downstream consumers

- **VirtualFibering**, for Agol's RFRS criterion for virtual fibering (Agol, *Criteria for virtual
  fibering*, Theorems 3.7, 5.1 and 6.1), uses Reeb stability and finite-depth foliations with a
  prescribed leaf (§§4.2, 5.2), the Euler class and Roussarie–Thurston general position (§§6.1,
  6.2), and:
  1. the norm `x` on `H₂(M, ∂M)` and taut surfaces, Agol's Definitions 3.2–3.3: §1.3, §1.4;
  2. the cover formula and the lifting of taut and lw-taut surfaces: §7.2, §8.2;
  3. compact leaves of taut foliations transverse to `∂M` are taut, Agol's Theorem 3.5: §6.3;
  4. sutured manifolds, product sutured manifolds, complementary sutured manifolds and taut
     sutured balls, Agol's Definition 3.6: GeometricTopology §5.4.1 with §2.1;
  5. the restriction of a norm-additive double-curve sum to a taut decomposition, and taut
     decompositions of products being products, used in Agol's Theorem 3.7: §2.3, §2.4;
  6. the spiralling construction of depth-one foliations and their fibrations of the interior:
     §4.4;
  7. fibres as product complements: §2.5;
  8. normal coordinates, the projective solution space, Haken sums and weight: §8.1;
  9. lw-taut surfaces, complete lw-taut faces and the canonical surface of a class: §8.2;
  10. the branched surfaces `B^f`, `B_f`, Oertel's `π₁`-injectivity of complementary regions and
      their behaviour under finite covers: §8.3, §8.4;
  11. guts, their complexity, and Agol's Lemmas 4.1, 4.3 and Corollary 4.2: §8.4.

  Fibred faces and Tischler's theorem, also used there, are GeometricTopologyPartII §11.1's.
- **TamenessAndTheCoveringTheorem** uses double-curve sums and the norm on `H₂(M, K)` (§§1.2,
  1.3) and the singular norm (§7.1), to which its relative singular norm on `H₂(Z, ∂_p Z)` reduces
  by doubling.
- **GeometricTopology** consumes as stated the proofs of `property_R` (its §5.3, from §7.5) and of
  `yazdi_infinite_family` (its §10.3, from §9.6).
- **Tau Ceti's pinned propositions** `TauCeti.GabaiZeroSurgeryGenusTheorem` and
  `TauCeti.YazdiEulerClassOneTheorem` are proved in §7.5 and §9.6.

## Scope and ownership

This roadmap owns the Thurston norm relative to a boundary subsurface, the absolute norm of a
manifold with boundary included, and taut surfaces (Layer 1); the sutured norm, tautness of
sutured decompositions beyond GeometricTopology §5.4.1, product discs and the product criterion
for fibres (Layer 2); hierarchies with a prescribed first surface, disc decompositions, Murasugi
sums and the genus of alternating links (Layer 3); `C^{∞,0}` foliations of sutured manifolds,
their stability theorems with boundary, foliated products and depth (Layer 4); Gabai's
construction (Layer 5); Euler classes of `C^{∞,0}` foliations, relative Euler classes, the sutured
inequality and Gabai's realization theorem (Layer 6); the singular and Gromov norms, the cover
formula, Gabai's Dehn's lemma, Gabai's filling theorem, Property R and the zero-surgery theorems,
and Gabai's connectivity of norm-minimizing surfaces (Layer 7); normal-surface theory for the
norm, branched surfaces and guts (Layer 8); and fully marked surfaces, Penner's growth of curves,
Yazdi's monodromy and Yazdi's theorem (Layer 9).

The sutured norm of §2.2 is the norm `x_s` of Yazdi and Cantwell–Conlon on `H₂(M, ∂M)` of a
sutured manifold, built from `χ_s` with half-weight arcs on the annular sutures, for the Euler
class inequality on sutured manifolds. It is not the "sutured norm" of GeometricTopology §5.4.1,
which is Scharlemann's generalized Thurston norm relative to a parameterizing surface, used for
taut conditioned representatives and for Scharlemann's 2-handle addition theorem; that norm and
its hierarchy stay in GeometricTopology §5.4.1.

It does not own:
- sutured manifolds, conditioned surfaces, the combinatorial sutured hierarchy, Scharlemann's
  generalized norm and the integral surface minimum (GeometricTopology §5.4.1), nor
  codimension-one foliations of closed manifolds, Reeb stability, Novikov's theorem and the
  statements of Thurston's inequality and Yazdi's theorem (GeometricTopology Layer 10);
- the Thurston norm on `H₂(M, ∂M)`, its dual norm and polyhedrality, fibred faces and Tischler's
  theorem, the Euler class of a smooth foliation with its parity, and Thurston's inequality on
  closed irreducible manifolds with its equality case: GeometricTopologyPartII Layer 11. Its scope
  table assigns Gabai's realization theorem, the singular norm and Yazdi's family away from it;
  they are here;
- Stallings' fibration theorem, the BNS invariant, the RFRS property, Agol's RFRS criterion and
  virtual depth one (VirtualFibering);
- the singular norm relative to subsurfaces and half-open annuli on `H₂(Z, ∂_p Z)` for arbitrary
  boundary, and its equality with the embedded norm (TamenessAndTheCoveringTheorem §7.1, which
  reduces it by doubling to §7.1 here);
- Haken hierarchies, normalization of incompressible surfaces and geometrization
  (GeometricTopology §§8.3, 8.6), from which §9.6 obtains the hyperbolicity of Yazdi's manifolds;
  Thurston's own proof of hyperbolization for atoroidal Haken manifolds, by Kleinian deformation
  theory, lies outside this roadmap; Seifert fibred spaces beyond GeometricTopology §8.4
  (SeifertFiberedSpaces);
- pseudo-Anosov theory, the general theory of train tracks and the Nielsen–Thurston
  classification: only the bigon track of a filling pair of multicurves, its measures and §9.4's
  consequence are built here;
- Heegaard Floer and sutured Floer homology and their detection theorems (HeegaardFloer,
  CombinatorialHeegaardFloer);
- Kielak's `L²` criterion and the theory of `C⁰` foliations beyond class `C^{∞,0}`.

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners`, `IsManifold`, `ChartedSpace`, `𝓡`, `𝓡∂`, `Manifold.IsSmoothEmbedding`;
  `Homeomorph`; `FundamentalGroup`; `Seminorm`; finite intersections of half-spaces as
  `Set.iInter` of `{x | f x ≤ c}`; `Matrix`, `Matrix.det`, `Matrix.IsPrimitive`,
  `Matrix.IsPrimitive.isIrreducible`; `Module.finrank`; `ENat`; `IsCoveringMap`;
  `AlgebraicTopology.singularHomologyFunctor`, `HomologicalComplex.homologyMap`.

### From Tau Ceti

- Homology and surfaces: `TauCeti.secondHomology`, `TauCeti.HomologicalOrientation`,
  `TauCeti.HomologicalOrientation.mapFundamentalClass`, `TauCeti.eulerChar`, `TauCeti.FiniteCWType`,
  `TauCeti.minimalGenus`, `TauCeti.RepresentingSurface`, `SSet.homologyL1Seminorm`,
  `TauCeti.intToRealCoeff` (the coefficient map `ℤ → ℝ`), `IsCoveringMap.singularTransfer` (the
  transfer of a covering with finite fibres).
- Matrices: `Matrix.IsIrreducible.exists_mulVec_eq_smul` (a Perron–Frobenius eigenvector).
- Three-manifolds: `TauCeti.IsSphereBoundsBall`, `TauCeti.Orientable`, `TauCeti.IsIncompressible`,
  `TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`, `TauCeti.IsHyperbolic`,
  `TauCeti.HyperbolicMetric.hasFiniteVolume_of_compactSpace`, `TauCeti.IsFiniteVolumeHyperbolic`,
  `TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition`,
  `TauCeti.DehnFilling`, `TauCeti.seifertGenus`.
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
  hierarchy, the integral surface minimum), §7.2 (the `ℓ¹` seminorm), §7.3 (finite-volume
  hyperbolic manifolds are irreducible and atoroidal), §8.1, §8.2, §8.3 (sphere and loop theorems,
  prime decomposition, incompressible surfaces, normalization), §8.4 (Seifert fibred spaces and
  their vertical and horizontal surfaces), §8.6 (geometrization, the pinned
  `TauCeti.GeometrizationConjecture`, whose pieces are Seifert fibred or finite-volume hyperbolic),
  §9.3 (bigon criterion), §10.1–§10.3 (foliations, tautness, Novikov, the statement of Yazdi's
  family), §11.2 (triangulations, and Moise's theorem with its relative form, which makes locally
  flat surfaces in `3`-manifolds PL and smooth).

### From GeometricTopologyPartII

- §11.1: the Thurston norm on `H₂(M, ∂M; ℝ)` (on `H₂(M; ℝ)` for closed `M`), its dual norm, the
  polyhedral unit ball with integral dual vertices.
- §11.2: the Euler class of a smooth transversely oriented foliation and its parity.
- §11.3: Thurston's inequality on closed irreducible manifolds by Roussarie–Thurston general
  position, and its equality case for compact leaves.

### From TauCetiRoadmap.AlgebraicTopology

- §6.3 (fundamental classes) and §6.4 (Poincaré–Lefschetz duality) for compact oriented manifolds
  with boundary.

### From TauCetiRoadmap.CharacteristicClasses

- §2.1 (Thom classes), §2.2 (Euler classes as primary obstructions), §2.3 (Euler numbers by
  transverse sections and local indices), for §6.1's Euler classes of continuous plane fields and
  relative Euler classes.

### From SeifertFiberedSpaces

- §2.2: the fibre exact sequence `1 → K → π₁(M) → π₁ᵒʳᵇ(Q) → 1`, `K` the cyclic subgroup generated
  by a regular fibre; over the base `S²` with at most three cone points or `P²` with at most one,
  whose orbifold fundamental groups have finite abelianization, `b₁(M) ≤ 1` follows.
- §3.2: in a closed orientable irreducible Seifert fibred space, incompressible vertical tori lie
  over the essential two-sided curves of the base, which exist exactly when the base is not `S²`
  with at most three cone points or `P²` with at most one.

## References

- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284, arXiv:0707.4522.
- J. Cantwell and L. Conlon, *The sutured Thurston norm*, in *Foliations 2012* (2013), 41–66.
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
- D. Gabai, *Genera of the alternating links*, Duke Math. J. 53 (1986), 677–681.
- D. Gabai, *Taut foliations of 3-manifolds and suspensions of S¹*, Ann. Inst. Fourier 42 (1992),
  193–208.
- D. Gabai, *Problems in foliations and laminations*, AMS/IP Stud. Adv. Math. 2 (1997), 1–34.
- D. Gabai and M. Yazdi, *The fully marked surface theorem*, Acta Math. 225 (2020),
  arXiv:2008.07223.
- A. Haefliger, *Variétés feuilletées*, Ann. Scuola Norm. Sup. Pisa 16 (1962).
- A. Juhász, *Floer homology and surface decompositions*, Geom. Topol. 12 (2008),
  arXiv:math/0609779.
- T. Kitayama, *A survey of the Thurston norm*, in *In the tradition of Thurston II* (2022),
  arXiv:2108.08645.
- T. Li, *Laminar branched surfaces in 3-manifolds*, Geom. Topol. 6 (2002), arXiv:math/0204012.
- U. Oertel, *Incompressible branched surfaces*, Invent. Math. 76 (1984), 385–410.
- R. C. Penner, *A construction of pseudo-Anosov homeomorphisms*, Trans. Amer. Math. Soc. 310
  (1988), 179–197.
- R. C. Penner and J. L. Harer, *Combinatorics of train tracks*, Ann. of Math. Stud. 125,
  Princeton (1992).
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
