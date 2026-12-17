# Roadmap: Seifert fibred spaces

**Summary.** A Seifert fibred space is a compact 3-manifold decomposed into circles, the fibres,
so that each fibre has a neighbourhood that is a fibred solid torus. Collapsing every fibre to a
point gives a 2-orbifold, the base: a compact surface with finitely many cone points, one for each
exceptional fibre, labelled by the multiplicity of that fibre. Six of Thurston's eight geometries
are geometries of Seifert fibred spaces, and Seifert fibred pieces are, with the hyperbolic ones,
the building blocks of the JSJ decomposition. This roadmap develops the theory of Seifert fibred
spaces through their base orbifolds and fundamental groups: the orbifolds themselves, the fibre
subgroup, the incompressible surfaces and `I`-bundles, the geometric structures, the mapping class
groups and the finite covers.

The headline theorems are these.

- *Orbifolds.* A compact 2-orbifold with cone points is bad (has no finite cover by a surface)
  exactly when it is a sphere with one cone point, or a sphere with two cone points of different
  orders. Every other one is a quotient of the round sphere, the Euclidean plane or the hyperbolic
  plane by a discrete group of isometries, according to the sign of its orbifold Euler
  characteristic `χ° = χ(B) − Σᵢ (1 − 1/mᵢ)`, and is finitely covered by an orientable surface.
  The orbifold Euler characteristic is multiplicative under finite orbifold covers.
- *The fibre subgroup.* For a Seifert fibration of `M` over `Q`, the regular fibre generates a
  normal cyclic subgroup `K` of `π₁(M)` with quotient the orbifold fundamental group of `Q`; `K` is
  infinite unless `M` is covered by `S³`. If two Seifert fibrations of a compact `M` are not
  isomorphic, then `M` is covered by `S³`, `S² × ℝ` or `T³`, or is `S¹ × D²` or an `I`-bundle over
  the torus or the Klein bottle (Scott); outside these cases every homeomorphism is homotopic to
  a fibre-preserving one.
- *Big centre.* If `M` is a compact orientable sufficiently large Seifert fibred space other than
  `S¹ × D²`, `T² × I`, the twisted `I`-bundle over the Klein bottle and the closed Euclidean
  manifolds whose base is a torus, a Klein bottle, a sphere with four cone points of order `2` or
  a projective plane with two cone points of order `2`, then every homeomorphism of `M` is
  isotopic to a fibre-preserving one. For the Hantzsche–Wendt manifold, whose base is the
  projective plane with two cone points of order `2`, this fails.
- *Six geometries.* A closed orientable Seifert fibred space carries exactly one of the geometries
  `S³`, `S² × ℝ`, `E³`, `Nil`, `ℍ² × ℝ`, `SL₂~`, determined by the sign of `χ°` of its base and by
  whether its Euler number vanishes.
- *Mapping classes of bounded pieces.* For a Seifert piece `X` with nonempty boundary, orientable
  base and a unique fibration up to isotopy, a homeomorphism that covers the identity of the base and preserves the
  fibre orientation acts on the boundary tori by fibre twists `s ↦ s + n_C h` with
  `Σ_C n_C = 0`, and every such vector is realized by twists along vertical annuli over arcs of
  the base. The gluing number, a `ℤ[1/2]`-valued relative Euler number of `X` measured against
  markings of its boundary tori, is an invariant of orientation-preserving homeomorphisms
  respecting the markings, changes sign with the orientation, and records fibre slips exactly.
- *The Seifert fibre space theorem.* A compact connected orientable irreducible 3-manifold with
  infinite fundamental group containing an infinite cyclic normal subgroup is Seifert fibred.
- *Finite covers.* Every compact Seifert fibred space is finitely covered by a circle bundle with
  orientable fibre over an orientable surface, or by `S³`. A closed orientable Seifert fibred space
  with infinite fundamental group has a finite cover with positive first Betti number, so if it is
  irreducible it is virtually Haken. Fundamental groups of compact Seifert fibred spaces are
  residually finite and subgroup separable.

The roadmap stands on four neighbours. GeometricTopology §8.4 supplies Tau Ceti's Seifert
fibrations with their classification by invariants, the vertical and horizontal essential
surfaces and the list of manifolds with several fibrations, and §8.6 the eight geometries. The
GraphManifolds roadmap supplies Seifert pieces with boundary: boundary sections, the relative
Euler number with its change of section, additivity and filling formulas, the presentation of
`π₁`, and the horizontal-surface criterion. FuchsianOrbifolds supplies Fuchsian groups,
Poincaré's polygon theorem and the area formula, used to put hyperbolic structures on orbifolds.
GeometricTopologyPartII supplies Waldhausen's theorem that homotopic homeomorphisms of Haken
manifolds are isotopic. In return this roadmap supplies the orbifold and mapping class
facts that the positivity of the universal pairing (Calegari–Freedman–Walker) uses for Seifert
fibred JSJ pieces, the finite covers with positive Betti number that the virtual Haken theorem
uses in its Seifert case, and the residual finiteness of Seifert groups that Hempel's theorem
uses.

Layer 1 builds compact 2-orbifolds with cone points: Euler characteristic, coverings, the
orbifold fundamental group, good and bad orbifolds, geometric structures and finite surface
covers. Layer 2 attaches the base orbifold to a Seifert fibration and proves the fibre exact
sequence and Scott's theorems on uniqueness of fibrations. Layer 3 treats horizontal surfaces,
sufficiently large Seifert spaces, `I`-bundles and the twisted `I`-bundle over the Klein bottle.
Layer 4 treats transverse geometric structures and the six geometries. Layer 5 treats mapping
class groups: the big centre theorem, the boundary action of bounded pieces, fibre slips and the
gluing number. Layer 6 proves the Seifert fibre space theorem. Layer 7 treats finite covers and
separability.

## Conventions

- **Manifolds.** As in GraphManifolds, Convention 1: a compact 3-manifold is a type `M` with
  `TopologicalSpace M` and `ChartedSpace (EuclideanHalfSpace 3) M` satisfying
  `TauCeti.IsCompactConnectedThreeManifold M`; the category is topological, and GeometricTopology
  §11.2 compares it with the smooth and PL categories. Surfaces are charted on
  `EuclideanHalfSpace 2` and satisfy `TauCeti.IsCompactConnectedSurface`.
- **Seifert fibrations.** A Seifert fibration is a `r : Setoid M` with
  `TauCeti.IsSeifertFibration r`: every fibre has a chart onto a model fibred solid torus
  `V(p, q)`. Only fibred solid tori occur as local models, so the base orbifolds have cone points
  and no reflector curves; the total space may be nonorientable (`K × S¹` is Seifert fibred over
  the Klein bottle). Statements that use an orientation say so. Two fibrations are *isomorphic*
  when a homeomorphism carries fibres to fibres, and *isotopic* when that homeomorphism can be
  taken isotopic to the identity.
- **Invariants and Euler number.** Hatcher's symbols `M(±g, b; α₁/β₁, …, αₖ/βₖ)` are those of
  GeometricTopology §8.4 (the multiplicity of a fibre is the denominator of its fraction); Neumann's
  invariants and the relative Euler number `e(M; σ)` relative to boundary sections `σ` are those of
  GraphManifolds, Conventions 4–8 and §§2.4, 2.6, with the sign pinned there (the Hopf fibration of
  `S³` has `e = −1`). For closed `M` the Euler number is `e(M) = e(M; ∅)`. Calegari–Freedman–Walker
  write the twisted `I`-bundle over the Klein bottle as `M(0, 1; 1/2, −1/2)` where Hatcher writes
  `M(0, 1; 1/2, 1/2)`; with nonempty boundary the fractions matter only modulo `1`, so these are
  the same fibration.
- **Cone orbifolds.** A *cone orbifold* `Q` (`ConeOrbifold` in `Suggested.lean`) is a compact
  connected surface `|Q|`, its underlying surface, with an order function `m : |Q| → ℕ`, `m ≥ 1`,
  equal to `1` off a finite set of interior points, the *cone points*. Its *signature* is
  `(ε, g, b; m₁, …, mₖ)`: orientability `ε ∈ {+, −}`, genus `g` (the number of handles if `ε = +`,
  of cross-caps if `ε = −`), number `b` of boundary circles, and the multiset of cone orders. The
  *orbifold Euler characteristic* is `χ°(Q) = χ(|Q|) − Σᵢ (1 − 1/mᵢ) ∈ ℚ`, with
  `χ(|Q|) = 2 − 2g − b` or `2 − g − b`. This is Calegari–Freedman–Walker's `χᵒ(Q)` and Scott's
  Euler number of an orbifold without reflectors; FuchsianOrbifolds' `χ_orb` of a cofinite Fuchsian
  group is `χ°` of its compactified quotient with each cusp counted as a deleted point. Notation:
  `S²(m₁, …, mₖ)`, `P²(m₁, …)`, `D²(m₁, …)` for the sphere, projective plane and disc with cone
  points of the given orders.
- **Orbifold covers.** An *orbifold cover* `p : Q̃ → Q` of cone orbifolds is a branched cover of
  underlying surfaces, `TauCeti.IsBranchedCover p B e`, with `m̃(x) · e(x) = m(p x)` at every
  point. Its *degree* is the degree of the branched cover (`TauCeti.IsBranchedCover.exists_degree`).
  A *manifold cover* is an orbifold cover by a cone orbifold with no cone points.
- **Orbifold fundamental group.** `π₁ᵒʳᵇ(Q, x)`, for `x` not a cone point, is `π₁(|Q| ∖ C, x)`
  modulo the normal subgroup generated by `cᵢ^{mᵢ}`, where `C` is the set of cone points and `cᵢ`
  is a based loop going once around the `i`-th cone point inside a small disc. The normal subgroup
  does not depend on the choice of the loops `cᵢ`.
- **Good and bad.** `Q` is *good* when it has a manifold cover, possibly of infinite degree, and
  *bad* otherwise. By Layer 1 a compact good cone orbifold has a finite manifold cover.
- **Sufficiently large.** A compact Seifert fibred `M` is *sufficiently large* when
  `TauCeti.IsPossiblyNonorientableHakenThreeManifold M` holds: `M` is irreducible and contains a
  properly embedded bicollared incompressible surface that is not a sphere or a disc
  (`TauCeti.IsHakenSurfaceEmbedding`). This is Calegari–Freedman–Walker's Definition 4.10, with the
  irreducibility that their standing hypotheses supply.
- **`I`-bundles.** An `I`-bundle over a compact surface `F` is a map `p : N → F` such that every
  point of `F` lies in the base set of a Mathlib `Trivialization (Set.Icc (0 : ℝ) 1) p`. Its
  *horizontal boundary* `∂ₕN` is the union of the endpoints of the fibres, a double cover of `F`;
  its *vertical boundary* `∂ᵥN` is `p⁻¹(∂F)`. It is a *product* when `∂ₕN` is disconnected and
  *twisted* otherwise. `F ×~ I` denotes the orientable twisted `I`-bundle over a nonorientable `F`,
  and `K̃ = K ×~ I` the orientable twisted `I`-bundle over the Klein bottle, Hatcher's
  `S¹ ×~ S¹ ×~ I`.
- **Fibre orientation and twists.** On a boundary torus `T` of an oriented Seifert piece `X`, with
  `T` oriented as part of `∂X`, `h_T` (or `f_T`) is the class of a fibre, the fibres being oriented
  coherently along `∂X` as in Calegari–Freedman–Walker §6.4; `·` is the intersection pairing of
  GraphManifolds Convention 3. The *fibre twist* `τ_T` is the Dehn twist along a fibre, acting on
  `H₁(T; ℤ)` by `x ↦ x + (h_T · x) h_T`.
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 1: cone orbifolds

### 1.1 Cone orbifolds and their signatures

Define `ConeOrbifold`, its cone points, its signature and `χ°` (Conventions). Prove: the signature
is an invariant of isomorphism (a homeomorphism of underlying surfaces preserving orders), and two
cone orbifolds with the same signature are isomorphic, by the classification of compact surfaces
(GeometricTopology §1.7) and the transitivity of homeomorphisms of a connected surface on ordered
`k`-tuples of interior points. Every signature with `g ≥ 0`, `g ≥ 1` when `ε = −`, `b ≥ 0` and orders
`≥ 2` is realized. Define the *orientation double cover* of a cone orbifold with nonorientable
underlying surface: the orientation double cover of `|Q|` with orders pulled back, an orbifold
cover of degree `2`.

The orbifold deficit `−χ°` of an orientable closed signature is Tau Ceti's orbifold deficit with
no cusps; its sharp lower bounds (`TauCeti.one_div_forty_two_le_orbifold_deficit`, minimum `1/42`
at `S²(2, 3, 7)`) apply to every cone orbifold with `χ° < 0`.

**Checks.**
- `χ°(S²(2, 3, 7)) = 2 − 1/2 − 2/3 − 6/7 = −1/42`; `χ°(S²(2, 3, 6)) = 0`; `χ°(S²(2, 3, 5)) = 1/30`.
- `χ°(D²(2, 2)) = 1 − 1/2 − 1/2 = 0`, the base of one fibration of `K̃` (§3.4); `χ°` of the Möbius
  band, the base of the other, is also `0`.
- A cone point of order `1` is not a cone point: `S²(1, 5)` and `S²(5)` are the same orbifold.

*Needs:* GeometricTopology §1.7; Tau Ceti `TauCeti.IsCompactConnectedSurface`, `TauCeti.eulerChar`,
`TauCeti.one_div_forty_two_le_orbifold_deficit`.

### 1.2 Orbifold covers and multiplicativity

Define orbifold covers (Conventions). Prove that an orbifold cover `p : Q̃ → Q` of degree `d`
satisfies `χ°(Q̃) = d · χ°(Q)` (the orbifold Riemann–Hurwitz formula; Scott [Sco83], §2, p. 427).
Route: off the cone points of `Q` and their preimages `p` is a `d`-sheeted covering
(`covering_off_branch`), so `χ(|Q̃| ∖ p⁻¹C) = d · χ(|Q| ∖ C)`; over the cone point `y` of order `m`
the preimages `x` have local degree `m / m̃(x)` and `Σ_{x ↦ y} m/m̃(x) = d`, so
`Σ_{x ↦ y} (1/m̃(x)) = d/m`; adding back the points gives the formula. Prove that compositions of
orbifold covers are orbifold covers, with multiplicative degrees, and that an orbifold cover of a
cone orbifold restricts to a covering of boundary circles. For the compactified quotients of
cofinite Fuchsian groups without cusps this is FuchsianOrbifolds §5.6's multiplicativity of
`χ_orb`, which the formula here extends to Euclidean, spherical and bounded orbifolds and to
nonorientable underlying surfaces; prove that the two agree on Fuchsian quotients.

**Checks.**
- The cover `S² → S²(n, n)`, `z ↦ zⁿ`, has degree `n`: `2 = n · (2 − 2(1 − 1/n))`.
- `T² → S²(2, 2, 2, 2)` (the quotient by `−1`) has degree `2` and both sides have `χ° = 0`.
- The branched cover `z ↦ z²` of `S²` is an orbifold cover `S² → S²(2, 2)`, but not `S² → S²(2)`:
  over the second branch value the order `1` would have to equal `1 · 2`. The order condition, not
  only the branching, is part of the definition: `2 ≠ 2 · (2 − 1/2)`.

*Needs:* §1.1; FuchsianOrbifolds §5.6; Tau Ceti `TauCeti.IsBranchedCover`, `TauCeti.IsBranchedCover.exists_degree`,
`TauCeti.IsBranchedCover.sum_eq_ncard`, `TauCeti.eulerChar`; Mathlib `IsCoveringMap`.

### 1.3 Cutting and gluing

Prove the additivity of `χ°`: if `Q` is cut along finitely many disjoint simple closed curves and
properly embedded arcs avoiding the cone points into pieces `Q₁, …, Q_r`, then
`χ°(Q) = Σⱼ χ°(Qⱼ) − #(arcs)`. This is the formula Calegari–Freedman–Walker use as (4.3.1). Prove
the presentations: for `Q` of signature `(+, g, b; m₁, …, mₖ)`,
`π₁ᵒʳᵇ(Q) = ⟨a₁, b₁, …, a_g, b_g, c₁, …, cₖ, d₁, …, d_b | cᵢ^{mᵢ}, ∏[aⱼ, bⱼ] ∏ cᵢ ∏ dₗ⟩`, and
for `ε = −` the same with `∏ aⱼ²` in place of `∏[aⱼ, bⱼ]` (Scott [Sco83], §2, p. 424). When
`b ≥ 1` this is the free product of the cyclic groups `ℤ/mᵢ` with a free group of rank
`2g + b − 1` (respectively `g + b − 1`).

**Checks.**
- Cutting `S²(2, 2, 2, 2)` along a curve separating the cone points in pairs gives two copies of
  `D²(2, 2)`: `0 = 0 + 0`.
- Cutting `D²(2, 2)` along an arc separating the two cone points gives two copies of `D²(2)`:
  `0 = 1/2 + 1/2 − 1`.
- `π₁ᵒʳᵇ(D²(2, 2)) = ℤ/2 ∗ ℤ/2`, the infinite dihedral group, infinite although `|Q|` is a disc.

*Needs:* §1.1; Tau Ceti's van Kampen theorem `TauCeti.isPushout_fundamentalGroup`; GraphsOfSpaces
§6.2 (gluing along collared pieces); Mathlib `PresentedGroup`.

### 1.4 The orbifold fundamental group and coverings

Prove that connected orbifold covers of `Q`, up to isomorphism over `Q`, correspond to conjugacy
classes of subgroups of `π₁ᵒʳᵇ(Q)`, the degree being the index; that over the `i`-th cone point the
preimage corresponding to a double coset `H g ⟨cᵢ⟩` has local degree the index of
`g⁻¹Hg ∩ ⟨cᵢ⟩` in `⟨cᵢ⟩` and order `mᵢ` divided by that local degree; and that the cover has no cone points exactly when `H` meets no conjugate of a nontrivial
power `cᵢʲ`, `0 < j < mᵢ`. Route: the classification of covers of `|Q| ∖ C`
(Tau Ceti's universal cover classification, Mathlib `IsCoveringMap`), completed over the cone
points by the branched-cover filling of a finite cyclic cover of a punctured disc. A finite-index
subgroup gives a finite orbifold cover.

**Checks.**
- `π₁ᵒʳᵇ(S²(2, 3, 7))` is the `(2, 3, 7)` triangle group; its derived subgroup has index `1`, so it
  has no nontrivial abelian cover, while its quotient `PSL(2, 7)` of order `168` gives a manifold
  cover of genus `3` (the Klein quartic): `2 − 2 · 3 = 168 · (−1/42)`.
- The order of `cᵢ` in `π₁ᵒʳᵇ(Q)` can be smaller than `mᵢ`: in `π₁ᵒʳᵇ(S²(p)) = ⟨c | c^p, c⟩` the
  loop `c` is trivial.

*Needs:* §§1.2–1.3; Mathlib `IsCoveringMap`; Tau Ceti `TauCeti.IsBranchedCover`; AlgebraicTopology
1.3–1.4 (van Kampen, covering space classification).

### 1.5 Good and bad orbifolds

Prove the bad half of Scott's list [Sco83, Theorem 2.3], in the cone-point case: `S²(p)` with
`p ≥ 2` and `S²(p, q)` with `2 ≤ p < q` are bad; §1.7 proves that every other compact cone orbifold
is good. Prove: `Q` has a manifold cover exactly when each `cᵢ` has order exactly `mᵢ` in
`π₁ᵒʳᵇ(Q)` (§1.4); a good closed cone orbifold with `χ° > 0` is one of `S²`, `P²`, `S²(n, n)`, `P²(n)`,
`S²(2, 2, n)`, `S²(2, 3, 3)`, `S²(2, 3, 4)`, `S²(2, 3, 5)`; the closed cone orbifolds with `χ° = 0`
are `T²`, the Klein bottle `K`, `S²(2, 2, 2, 2)`, `S²(3, 3, 3)`, `S²(2, 4, 4)`, `S²(2, 3, 6)` and
`P²(2, 2)`, and the compact ones with nonempty boundary and `χ° = 0` are the annulus, the Möbius
band and `D²(2, 2)`. Route: the bad ones have `π₁ᵒʳᵇ` cyclic of order `gcd(p, q)` (trivial for
`S²(p)`), so the loop around the cone point of order `q > gcd(p, q)` has smaller order than `q`.
The lists are arithmetic on `Σ (1 − 1/mᵢ)`.

**Checks.**
- The teardrop `S²(p)` has `χ° = 1 + 1/p > 0` but no cover by `S²` of degree `d`: that would need
  `2 = d(1 + 1/p)`, impossible for `p ≥ 2` with `d` an integer and a single cone point.
- `S²(3, 3)` is good (covered by `S²`, `z ↦ z³`) and `S²(2, 3)` is bad.

*Needs:* §§1.3–1.4.

### 1.6 Geometric structures on good orbifolds

Prove Scott's theorem [Sco83, Theorem 2.4] in the cone-point case: a closed cone orbifold not on
the bad list is isomorphic, as an orbifold, to `X/Γ` with `X` the round sphere, the Euclidean plane
or the hyperbolic plane according as `χ° > 0`, `= 0`, `< 0`, and `Γ` a discrete group of
isometries of `X` whose point stabilizers are cyclic groups of rotations, the orbifold of `X/Γ`
having cone orders the stabilizer orders. The closed cone orbifolds this applies to are those not
in §1.5's bad list. With nonempty boundary, `Q` is `C/Γ` for a closed convex
subset `C` with geodesic boundary when `χ° < 0`, and analogously in the two other cases. Prove the
Gauss–Bonnet formula: a hyperbolic structure has area `−2π χ°(Q)`.

Route. Hyperbolic, orientable: build the standard side-paired polygon with `4g + 2k` sides
(`4g` sides paired as `a b a⁻¹ b⁻¹`, `k` pairs of sides meeting at cone vertices of angle
`2π/mᵢ`), with angles chosen so that the remaining vertex cycle has angle sum `2π`, possible
exactly when `χ° < 0`, and apply Poincaré's polygon theorem (FuchsianOrbifolds §2.3); the area
formula is FuchsianOrbifolds §4.5. Hyperbolic, nonorientable: the same with glide reflections
pairing the cross-cap sides, through Poincaré's theorem for side pairings in `Isom(ℍ²)` (Ratcliffe
[Rat], §11.2), whose proof is FuchsianOrbifolds §2.3's with orientation-reversing pairings
allowed; that extension is a target here. Spherical and Euclidean: the finitely many cases of
§1.5, each with an explicit group (cyclic, dihedral, tetrahedral, octahedral and icosahedral
rotation groups and their extensions by `−I`; the five rotation wallpaper groups `p1, p2, p3, p4,
p6`, the Klein-bottle group `pg` and `pgg` for `P²(2, 2)`). With boundary: double along the
boundary, apply the closed case to the double with its reflection, which is realized by an isometry
by the symmetry of the polygon, and take the fixed geodesics.

**Checks.**
- `S²(2, 3, 7)` has area `2π/42 = π/21`, FuchsianOrbifolds' minimum.
- `S²(2, 4, 4)` is `E²/Γ` with `Γ = p4`, the group generated by rotations of orders `4` about `0`
  and `2` about `1/2`.
- `P²(2, 2)` is Euclidean (`χ° = 1 − 1 = 0`) with `Γ = pgg`, generated by two glide reflections
  with perpendicular axes.

*Needs:* §1.5; FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5; Mathlib `EuclideanGeometry`,
`UpperHalfPlane`; Tau Ceti `TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isCofinite_of_isParabolic`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.covolume_eq_two_pi_mul`.

### 1.7 Finite manifold covers

Prove Scott's theorem [Sco83, Theorem 2.5] in the cone-point case: every compact good cone orbifold
has a finite orbifold cover by an orientable surface without cone points. Route. With nonempty
boundary, `π₁ᵒʳᵇ(Q)` is a free product of finite cyclic groups and a free group (§1.3); map it to
the direct product of its finite factors, killing the free factor; every finite subgroup of a free
product is conjugate into a factor (a finite group acting on the Bass–Serre tree fixes a vertex),
and the map is injective on each factor, so the kernel is torsion free, and §1.4 gives a manifold cover, then the orientation double cover
(§1.1). Closed: spherical, `X = S²` covers; Euclidean, the translation subgroup has finite index;
hyperbolic, `Γ ⊂ Isom(ℍ²)` is a finitely generated linear group, so by Selberg's lemma it has a
torsion-free subgroup of finite index, orientation preserving after intersecting with
`PSL(2, ℝ)`. This proves the remaining direction of §1.5.

**Checks.**
- `S²(2, 2, 2, 2)` is covered by `T²` with degree `2`, and `P²(2, 2)` by `T²` with degree `4`.
- `D²(2, 3)` has `π₁ᵒʳᵇ = ℤ/2 ∗ ℤ/3 ≅ PSL(2, ℤ)`; the map to `ℤ/2 × ℤ/3` has kernel free of rank
  `2` and index `6`, a manifold cover with `χ = 6 · (1 − 1/2 − 2/3) = −1`, a once-holed torus or
  thrice-holed sphere.

*Needs:* §§1.3–1.6; ResidualFinitenessAndSubgroupSeparability §3.3 (Selberg's lemma);
FreeGroupsAndLimitGroups §4.7 (the Bass–Serre tree); Mathlib `Monoid.CoprodI`.

### 1.8 Comparison with orbifold groupoids

For a good cone orbifold `Q = X/Γ` (§1.6), prove that the action groupoid `Γ ⋉ X` is a proper
étale presentation in the sense of Orbifolds §1.1, that its coarse space (Orbifolds §1.2) is
homeomorphic to `|Q|` carrying the cone points to the points with nontrivial isotropy, and that the
isotropy group at a point over a cone point of order `m` is cyclic of order `m`. Isomorphic cone
orbifolds give Morita equivalent presentations.

*Needs:* §1.6; Orbifolds §§1.1–1.2.

### Examples

The triangle orbifolds `S²(p, q, r)`; `D²(2, 2)` and the Möbius band as the two bases of `K̃`; the
seven closed Euclidean cone orbifolds; the bad `S²(p)` and `S²(p, q)`.

### Dependencies

GeometricTopology §1.7 (surfaces); FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5 (Fuchsian groups);
ResidualFinitenessAndSubgroupSeparability §3.3 (Selberg); Orbifolds §§1.1–1.2; Tau Ceti's branched
covers, Euler characteristics and orbifold deficits.

## Layer 2: the base orbifold and the fibre subgroup

### 2.1 The base orbifold of a Seifert fibration

For a compact `M` with a Seifert fibration `r`, construct the base `Q = M / r` as a cone orbifold:
GeometricTopology §8.4 gives that the quotient is a compact surface and that the exceptional fibres
are isolated; the order of the image of a fibre is its multiplicity, the `q` of any Seifert chart
`V(p, q)` around it, which is independent of the chart. Define `χ°(M, r) = χ°(Q)`. Prove that the
signature of `Q` is read off Hatcher's symbol `M(±g, b; αᵢ/βᵢ)` (the cone orders are the
denominators `βᵢ ≥ 2`) and Neumann's invariants (the multiplicities `αᵢ ≥ 2`, GraphManifolds
Convention 8); that isomorphic fibrations have isomorphic bases; and that the base of `F × S¹` is
`F` and the base of `V(p, q)` is `D²(q)`.

**Checks.**
- The Hopf fibration of `S³` has base `S²`; the fibration of `S³` by the orbits of
  `t · (z, w) = (t² z, t³ w)` has base `S²(2, 3)`, a bad orbifold: total spaces over bad orbifolds
  exist, and they have finite `π₁` (§2.2).
- The trefoil exterior has base `D²(2, 3)` with `χ° = −1/6`.

*Needs:* GeometricTopology §8.4; GraphManifolds §§2.1–2.2, Conventions 5 and 8; §1.1; Tau Ceti
`TauCeti.IsSeifertFibration`, `TauCeti.SolidTorus.fiberSetoid`.

### 2.2 The fibre exact sequence

Prove Scott's Lemmas 3.1 and 3.2 [Sco83]: the universal cover of `M` is `S³`, `ℝ³` or `S² × ℝ`,
fibred by circles or lines over the universal orbifold cover of `Q` (for a bad `Q`, over a bad
orbifold `S²(p)` or `S²(p, q)`, and `M̃ = S³`); and there is an exact sequence
`1 → K → π₁(M) → π₁ᵒʳᵇ(Q) → 1` with `K` the cyclic subgroup generated by a regular fibre, infinite
unless `M` is covered by `S³`. Prove: `K` is central when `Q` is orientable and `M` is orientable;
an orientation-reversing loop of `Q` inverts the fibre when `M` is orientable; a compact orientable
irreducible Seifert fibred space with infinite `π₁` is aspherical (GeometricTopology §8.1); and
when `χ°(Q) < 0`, or `Q` is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`, `K` contains every normal
cyclic subgroup of `π₁(M)`, because then `π₁ᵒʳᵇ(Q)` has no nontrivial normal cyclic subgroup (a
nonelementary Fuchsian group, or a wallpaper group `p3`, `p4`, `p6` whose rotations preserve no
line).

**Checks.**
- For `T³ = T² × S¹`, `K = ℤ` is one of infinitely many normal infinite cyclic subgroups of
  `ℤ³`. Over `S²(2, 2, 2, 2)` and `P²(2, 2)` the wallpaper groups `p2` and `pgg` have normal
  infinite cyclic subgroups of translations, so the hypothesis on `Q` cannot be weakened to
  `χ° = 0`.
- For `Σ₂ × S¹`, `K` is the centre `ℤ`; for the unit tangent bundle of `Σ₂` (`e = 2` up to sign)
  `K` is again the centre, and `π₁` is a nonsplit central extension.

*Needs:* §§1.4–1.6, §2.1; GeometricTopology §8.1, §8.4; GraphManifolds §2.7 (presentation);
Mathlib `IsCoveringMap`, `FundamentalGroup`; Tau Ceti `TauCeti.IsAspherical`.

### 2.3 Covers of Seifert fibred spaces

Prove: an orbifold cover `Q̃ → Q` of degree `d` induces a covering `M̃ → M` of degree `d`, the
covering attached to the preimage of `π₁ᵒʳᵇ(Q̃)` in `π₁(M)`, with a Seifert fibration of `M̃` over
`Q̃` covering that of `M` and of degree `1` on regular fibres; for a homomorphism `π₁(M) → ℤ/l`
restricting to a surjection on `K`, the corresponding cyclic cover is fibrewise of degree `l` on
fibres and `1` on bases; and the Euler number scales as
`e(M̃) = (m/l) e(M)` (GraphManifolds §2.7; Scott [Sco83], Theorem 3.6). Every finite covering of
`M` is fibre-preserving for the pulled-back fibration, with base a finite orbifold cover of `Q`.

**Checks.**
- `S³ → L(n, 1)` is fibrewise of degree `n` over `S² → S²`: `e(S³) = (1/n) e(L(n, 1))`.
- The orientation double cover of `K × S¹` over the orientation double cover `T² → K` is `T³`.

*Needs:* §§1.2, 1.4, 2.2; GraphManifolds §2.7.

### 2.4 The fundamental group determines the fibration

Prove Scott's Theorem 3.8 [Sco83]: if a compact 3-manifold `M` has two non-isomorphic Seifert
fibrations, then `M` is covered by `S³` or `S² × ℝ`, or is covered by `T³`, or is `S¹ × D²` or an
`I`-bundle over the torus or the Klein bottle. Prove Scott's Theorem 3.9: if `f : M → N` is a
homeomorphism of compact Seifert fibred spaces and `M` is in none of these cases, then `f` is
homotopic to a fibre-preserving homeomorphism. Route (Scott, §3): by §2.2 the fibre subgroups are
the unique maximal normal infinite cyclic subgroups outside these cases, so `f_*` carries `K_M`
to `K_N` and induces an isomorphism of orbifold fundamental groups sending peripheral elements to
peripheral elements; that isomorphism is induced by an orbifold homeomorphism (the
Dehn–Nielsen–Baer theorem for Fuchsian and Euclidean orbifold groups, Zieschang [ZVC], §5.8),
which lifts to a fibre-preserving homeomorphism realizing `f_*` up to conjugacy after adjusting by
vertical twists; asphericity (§2.2) makes it homotopic to `f`. This gives the uniqueness of Seifert
fibrations for the small Seifert spaces over `S²` with three exceptional fibres and infinite `π₁`
that Hatcher's argument (Proposition 2.4) does not reach.

**Checks.**
- `T³` has fibrations in every primitive direction of `ℤ³`, all isomorphic but pairwise non-isotopic,
  and `GL₃(ℤ)` permutes them (GeometricTopologyPartII §8.3).
- `K̃` has two non-isomorphic fibrations (§3.4); it is an `I`-bundle over the Klein bottle.

*Needs:* §§1.6, 2.2, 2.3; GeometricTopology §8.4; Mathlib `MonoidHom`, `ContinuousMap.Homotopic`.

### Examples

The Hopf and weighted Hopf fibrations of `S³`; `Σ_g × S¹` and unit tangent bundles; the trefoil
exterior.

### Dependencies

Layer 1; GeometricTopology §§8.1, 8.4; GraphManifolds §§2.1–2.2, 2.7.

## Layer 3: surfaces, sufficiently large spaces and `I`-bundles

### 3.1 Horizontal surfaces and the Euler characteristic formula

Prove: a horizontal surface `S` in a compact Seifert fibred `M` meeting each regular fibre in `n`
points satisfies `χ(S) = n · χ°(Q)`, the restriction of the projection being an orbifold cover of
degree `n` (§1.2; Hatcher [Hat], p. 39, the formula `χ(B) − χ(S)/n = Σ(1 − 1/βᵢ)`); every
two-sided horizontal surface in an irreducible `M` is essential (Hatcher, Proposition 1.14); a
two-sided vertical torus or annulus is essential except in Hatcher's cases (a) and (b) of
Proposition 1.14. Prove Calegari–Freedman–Walker's Lemma 4.12 (Hatcher, Proposition 2.2): if
`∂M ≠ ∅` horizontal surfaces exist, and if `∂M = ∅` they exist exactly when `e(M) = 0`. Route for
the bounded case: choose boundary sections `σ` with `e(M; σ) = 0` by GraphManifolds §2.4's change
of section, then GraphManifolds §2.8.

**Checks.**
- `S²(2, 3, 6)` with `e = 0` (Hatcher's `M₅`): a horizontal surface has `χ = n · 0 = 0`, a torus.
- In `V(p, q)` a meridian disc is horizontal and meets each regular fibre `q` times:
  `1 = q · χ°(D²(q)) = q · (1/q)`.

*Needs:* §§1.2, 2.1; GraphManifolds §§2.4, 2.8; GeometricTopology §8.4.

### 3.2 Sufficiently large Seifert fibred spaces

Prove: a compact orientable irreducible Seifert fibred `M` with `∂M ≠ ∅` is sufficiently large
unless it is a solid torus; a closed orientable irreducible Seifert fibred `M` is sufficiently
large exactly when `e(M) = 0` and `π₁(M)` is infinite, or its base is not `S²` with at most three
cone points and not `P²` with at most one cone point (Hatcher [Hat], p. 39). Route: vertical
incompressible tori lie over essential two-sided curves of the base, which exist exactly outside
the listed bases (§3.1, Proposition 1.14); horizontal incompressible surfaces exist exactly when
`e(M) = 0` and `χ°(Q) ≤ 0` (§3.1); conversely an incompressible surface is vertical or horizontal
(GeometricTopology §8.4). Deduce: a sufficiently large closed orientable Seifert fibred space is
Haken in the sense of GeometricTopology §8.3, and a closed orientable irreducible Seifert fibred
space with infinite `H₁` is sufficiently large.

**Checks.**
- The Poincaré homology sphere `S²(2, 3, 5)` with `e ≠ 0` is not sufficiently large (finite `π₁`).
- Hatcher's `M₅ = M(0, 0; 1/2, −1/3, −1/6)` is over `S²(2, 3, 6)` with `e = 0`, sufficiently large through a horizontal
  torus although its base has only three cone points.
- The Brieskorn sphere `Σ(2, 3, 7)` (§4.3) has infinite `π₁`, base `S²(2, 3, 7)` and `e ≠ 0`; it is
  not sufficiently large.

*Needs:* §3.1; GeometricTopology §§8.3, 8.4; Tau Ceti `TauCeti.IsPossiblyNonorientableHakenThreeManifold`,
`TauCeti.IsHakenSurfaceEmbedding`.

### 3.3 `I`-bundles over surfaces

Define `I`-bundles (Conventions). Prove: `I`-bundles over `F` up to isomorphism correspond to
`H¹(F; ℤ/2)` (their orientation character); the total space is orientable exactly when that
character is the orientation character of `F`, so every compact surface carries exactly one
orientable `I`-bundle, `F × I` or `F ×~ I`; `∂ₕN → F` is the corresponding double cover;
`p_* : π₁(N) → π₁(F)` is an isomorphism; `∂ₕN` is incompressible in `N` unless `F` is a disc, a
sphere or `P²`, because `π₁(∂ₕN) → π₁(N)` is the inclusion of an index-two or index-one subgroup
(Hatcher, proof of Proposition 1.14); `N` is the mapping cylinder of `∂ₕN → F`. Prove that the
`I`-bundles over the annulus, the Möbius band, the torus and the Klein bottle are Seifert fibred:
the solid torus `A × I`, the solid torus `Mb ×~ I` with the fibration `M(0, 1; 1/2)`, `T² × I` and
`K̃` (Hatcher, Lemma 1.16 and its proof). Prove that a compact orientable irreducible 3-manifold
whose boundary contains an incompressible surface `S` with `π₁(S) → π₁(N)` of finite index is an
`I`-bundle with `S` in `∂ₕ` (the `I`-bundle theorem, Hempel [Hem], Theorem 10.5), the
characterization that relative JSJ theories use.

**Checks.**
- `P² ×~ I` is `ℝP³` minus a ball, with `∂ₕ = S²`; a sphere is not an incompressible surface in the
  sense of GeometricTopology §8.3, which is why `F = P²` is excluded.
- The solid torus as `Mb ×~ I` meets its boundary annulus `p⁻¹(∂Mb)` in a curve of degree `2` around
  the core, Calegari–Freedman–Walker's degree-`2` solid torus of the second kind (their Convention
  4.14), fibred over `D²(2)`.

*Needs:* GeometricTopology §§1.7, 8.1, 8.4; §3.1; Mathlib `Trivialization`, `IsCoveringMap`.

### 3.4 The twisted `I`-bundle over the Klein bottle

Prove: `K̃` has exactly two Seifert fibrations up to isomorphism, `M(0, 1; 1/2, 1/2)` over
`D²(2, 2)` and `M(−1, 1; )` over the Möbius band, and these restrict to boundary fibre slopes at
distance `1` (Hatcher [Hat], Theorem 2.3(b) and the description after it, viewing `K̃` as
`S¹ × I × I` with the ends identified by the reflection of both factors); its double cover is
`T² × I`, and `K̃` is the only compact orientable Seifert fibred space with nonempty boundary,
other than the solid tori, with two non-isomorphic fibrations (Theorem 2.3); `K̃ ∪_∂ K̃` along
the identity of the boundary is `M(−2, 0; ) = M(0, 0; 1/2, 1/2, −1/2, −1/2)` (Theorem 2.3(e));
`K̃` glued to a fibred solid torus is the family of Theorem 2.3(d); `K̃` is the union of two copies
of `Mb ×~ I = M(0, 1; 1/2)` along a vertical annulus, and of two copies of `A × I` glued with a twist
exchanging the inside and outside (Calegari–Freedman–Walker §4.2, the paragraph before Convention
4.15). Prove that no homeomorphism of `K̃` carries one of its two fibrations to the other, the
bases `D²(2, 2)` and the Möbius band not being isomorphic.

**Checks.**
- Gluing two copies of `M(0, 1; 1/2)` along fibred annuli of their boundaries gives
  `M(0, 1; 1/2, 1/2)`, Calegari–Freedman–Walker's Convention 4.15 fibration.
- `K̃` is not `T² × I`: their boundaries have one and two components, and `π₁(K̃)` is the Klein
  bottle group, nonabelian.

*Needs:* §§3.1, 3.3, 2.4; GeometricTopology §8.4; GraphManifolds §§1.1, 1.3; GeometricTopology §1.7.2
(`Mod(T²) ≅ GL₂(ℤ)`).

### Examples

`T² × I`, `K̃`, `M(−2, 0; )`, the solid torus as `A × I` and as `Mb ×~ I`; the Poincaré sphere and
`Σ(2, 3, 7)` as small Seifert spaces.

### Dependencies

Layers 1–2; GeometricTopology §§1.7, 1.7.2, 8.1, 8.3, 8.4; GraphManifolds §§1.1, 1.3, 2.4, 2.8.

## Layer 4: geometric structures

### 4.1 Transverse geometric structures

A *transverse geometric structure* on a Seifert fibration with good base `Q` is a presentation
`Q ≅ X/Γ` of §1.6 (with `X` the sphere, Euclidean plane or hyperbolic plane, and geodesic boundary
when `∂Q ≠ ∅` and `χ° < 0`); pulled back to `M` it is a transversely `(Isom X, X)` structure on the
foliation by fibres (Thurston [Thu], §4.8; Scott, §4). Prove: every Seifert fibration with good
base carries one, of the type of the sign of `χ°(Q)`; it is unique up to isotopy and scaling when
`χ° ≥ 0` and `Q` is closed, and the hyperbolic ones of a fixed `Q` form the Teichmüller space of the
orbifold; a fibre-preserving homeomorphism carries transverse structures to transverse structures;
for a horizontal surface `S` meeting each fibre `n` times, the structure pulls back to a geometric
structure on `S` of area `n` times that of `Q` (§3.1, Gauss–Bonnet §1.6).

*Needs:* §§1.6, 2.1, 3.1.

### 4.2 The six geometries of closed Seifert fibred spaces

Prove Scott's Theorem 5.3(ii) with his Table 4.1 [Sco83], for closed orientable `M` with a Seifert
fibration over `Q`: `M` has a geometric structure (`TauCeti.HasGeometricStructure`) modelled on

| | `χ°(Q) > 0` | `χ°(Q) = 0` | `χ°(Q) < 0` |
|---|---|---|---|
| `e(M) = 0` | `S² × ℝ` | `E³` | `ℍ² × ℝ` |
| `e(M) ≠ 0` | `S³` | `Nil` | `SL₂~` |

and on no other of the eight geometries. Route: the bad bases have `e ≠ 0` and lens-space total
spaces (Check below), which are spherical (Tau Ceti `TauCeti.LensSpace.hasGeometricStructure_spherical`);
for good `Q = X/Γ` (§1.6), `π₁(M)` is a central or normal extension of `Γ` by `ℤ` (§2.2) and Scott's
§4 constructs, geometry by geometry, a discrete cocompact free action on the model space fibred
over `X` realizing this extension, with `e(M) = 0` exactly when the extension is virtually split
(GraphManifolds §2.8 and §2.3 here: a finite cover is a product). Uniqueness of the geometry is
GeometricTopology §8.6's "at most one geometry". This proves the comparison GeometricTopology §8.6
states for Seifert fibred spaces.

**Checks.**
- Over a bad base `e ≠ 0`: over `S²(p, q)`, `e = −(b + β₁/p + β₂/q)` with `βᵢ` prime to the orders,
  and `β₁/p + β₂/q ∈ ℤ` forces `p | q` and `q | p`, so `p = q`.
- `T³`: `χ° = 0`, `e = 0`, Euclidean. The Heisenberg nilmanifold, the circle bundle over `T²` of
  Euler number `1`: `Nil`. `Σ₂ × S¹`: `ℍ² × ℝ`. The unit tangent bundle of `Σ₂`: `SL₂~`.
  `S² × S¹`: `S² × ℝ`. These agree with GeometricTopology §8.6's Checks.
- The Brieskorn sphere `Σ(2, 3, 7)`: `χ° = −1/42`, `e ≠ 0` (it is a homology sphere, §4.3), so
  `SL₂~`.

*Needs:* §§1.5–1.6, 2.2–2.3, 4.1; GraphManifolds §§2.4, 2.7–2.8; GeometricTopology §8.6; Tau Ceti
`TauCeti.ModelGeometry`, `TauCeti.HasGeometricStructure`, `TauCeti.hasGeometricStructure_quotient`,
`TauCeti.LensSpace.hasGeometricStructure_spherical`.

### 4.3 Seifert fibred homology spheres

For pairwise coprime integers `a₁, …, aₙ ≥ 2`, `n ≥ 3`, define `Σ(a₁, …, aₙ)` as the Seifert fibred
space over `S²(a₁, …, aₙ)` with `e = −1/(a₁ ⋯ aₙ)`, oriented as in GraphManifolds Convention 6.
Prove: it exists and is unique up to orientation-preserving fibre-preserving homeomorphism; it is
an integral homology sphere, and every Seifert fibred integral homology sphere is `S³` or one of
these up to orientation, by `|H₁(M; ℤ)| = |e(M)| ∏ αᵢ` (GraphManifolds §2.7); its geometry is `S³`
for `(2, 3, 5)` only and `SL₂~` otherwise (§4.2). The identification with the link of
`x₁^{a₁} + ⋯ + xₙ^{aₙ}` (Brieskorn) is not part of this roadmap.

**Checks.**
- `Σ(2, 3, 5)` is the Poincaré homology sphere: `χ° = 1/30 > 0`, so spherical, with `π₁` of order
  `120` (GraphManifolds §2.6's Check computes its invariants).
- `|H₁| = (1/(2 · 3 · 7)) · 2 · 3 · 7 = 1` for `Σ(2, 3, 7)`.

*Needs:* §§2.1, 4.2; GraphManifolds §§2.6–2.7.

### Examples

The table of §4.2 on `T³`, the Heisenberg manifold, `Σ₂ × S¹`, `T¹Σ₂`, `S² × S¹`, lens spaces and
the Brieskorn spheres.

### Dependencies

Layers 1–3; GraphManifolds §§2.4, 2.6–2.8; GeometricTopology §8.6.

## Layer 5: mapping class groups

### 5.1 Fibre-preserving homeomorphisms

For a compact Seifert fibred `M` over `Q`, prove: a fibre-preserving homeomorphism induces an
orbifold homeomorphism of `Q` and a sign recording whether it preserves the fibre orientation
(when the fibres are coherently orientable); for `M` oriented, an orientation-preserving
fibre-preserving homeomorphism either preserves the orientations of base and fibre or reverses
both (when both are orientable). The kernel of the map from fibre-preserving mapping classes to
orbifold mapping classes of `Q` is generated by *vertical twists*: twists along vertical tori over
two-sided curves of `Q` and along vertical annuli over properly embedded arcs of `Q`, the latter
being the arcs of Dehn twists (ADTs) of Calegari–Freedman–Walker §6.3, which twist positively at
one end of the annulus and negatively at the other.

*Needs:* §2.1; GraphManifolds §§2.1, 2.4; GeometricTopology §1.7.2.

### 5.2 The big centre theorem

Prove: let `M` be a compact orientable sufficiently large Seifert fibred space that is not
`S¹ × D²`, `T² × I` or `K̃`, and that is either not covered by `T³` or has base `S²(3, 3, 3)`,
`S²(2, 4, 4)` or `S²(2, 3, 6)`. Then every homeomorphism of `M` is isotopic to a fibre-preserving
homeomorphism, and if it preserves the orientation of `M` the fibre-preserving one preserves or
reverses both the base and fibre orientations (Calegari–Freedman–Walker, Theorem 4.17, here with
the exact list of exceptions). Route: by Scott's Theorem 3.9 (§2.4) the homeomorphism is homotopic
to a fibre-preserving one, for the three Euclidean bases because the fibre subgroup is then the
centre of `π₁(M)` (`M` is the torus bundle with monodromy of order `n = 3`, `4` or `6`,
SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4, and the centre of `ℤ² ⋊_A ℤ` is generated by
the `n`-th power of the stable letter, the fibre class), hence characteristic, and Scott's argument
applies verbatim; then Waldhausen's theorem (GeometricTopologyPartII §8.3, open pull request #3784)
upgrades homotopy to isotopy, `M` being Haken (§3.2); the orientation clause is §5.1.

**Checks.**
- `T³` (excluded): `π₀ Homeo(T³) = GL₃(ℤ)` (GeometricTopologyPartII §8.3) moves the fibre direction.
- The Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`, over `P²(2, 2)` (excluded): its three
  coordinate circle foliations are Seifert fibrations, all isomorphic, permuted cyclically by a
  homeomorphism of order `3`, which is therefore not isotopic to a fibre-preserving one. The
  exception list of Calegari–Freedman–Walker's Theorem 4.17 omits it.

*Needs:* §§2.4, 3.2, 5.1; GeometricTopologyPartII §8.3; SurfaceBundlesAndMappingClassGroupsOfSpheres
§4.4; Tau Ceti `TauCeti.Isotopic`.

### 5.3 The boundary action of a bounded piece

Let `X` be a compact oriented Seifert fibred space with boundary tori `T₁, …, T_q`, `q ≥ 1`, to which
§5.2 applies (so not `S¹ × D²`, `T² × I`, `K̃`), fibred over an orientable `Q`. Consider the restriction
`ρ : π₀ Homeo⁺(X) → π₀ Homeo(∂X)`. Prove:

- every element of the image permutes the fibre slopes `h_{T_j}` and multiplies the coherently
  oriented fibre classes by one common sign `ε = ±1`;
- the map from the image to `P̃ = S_q × {±1}`, recording the permutation of the boundary tori and
  `ε`, is onto, with kernel the *twist group* below; so the image is an extension of `P̃` (an
  extension `1 → P → P̃ → ℤ/2 → 1` of the sign by the full permutation group `P = S_q`) by the
  twist group (Calegari–Freedman–Walker §6.3). Surjectivity: every permutation of the boundary
  circles of `Q` is induced by a homeomorphism of `Q` fixing the cone points, which lifts over the
  circle bundle part and extends over the fibred solid tori after twists along vertical annuli
  reaching the boundary; complex conjugation in both factors of every model `V(p, q)` reverses
  base and fibre together and preserves the local invariants;
- the twist group, the image of homeomorphisms covering the identity of `Q` with `ε = 1`, is
  `{(τ_{T_j}^{n_j})_j : Σⱼ nⱼ = 0}`, generated by the boundary restrictions of the ADTs over arcs
  joining consecutive boundary circles of `Q`.

Route: §5.2 reduces to fibre-preserving homeomorphisms; covering the identity of `Q` they act on
each `T_j` by a fibre twist (§5.1); the relative Euler number `e(X; σ)` is preserved by a
fibre-preserving homeomorphism carrying sections to sections, and changes by `Σ nⱼ` when the
sections change by `nⱼ` (GraphManifolds §2.4), so `Σ nⱼ = 0`; an ADT over an arc from `T_j` to
`T_k` realizes `n_j = 1`, `n_k = −1` (Hatcher [Hat], proof of Proposition 2.1).

**Checks.**
- For `X = F × S¹` with `F` a pair of pants, the twist group is `{(n₁, n₂, n₃) ∈ ℤ³ : Σ = 0} ≅ ℤ²`
  and `P` is all of `S₃`.
- A single twist `τ_{T₁}` alone, `(1, 0, 0)`, is not in the image: it would change
  `e(X; σ)` by `1`.

*Needs:* §§5.1–5.2; GraphManifolds §§1.1, 2.4, 2.6.

### 5.4 Fibre slips

For `X` as in §5.3 sitting in a closed oriented 3-manifold `P` with `∂X` glued to the rest of `P`,
a *fibre slip* at `X` regluing `P` along `∂X` by `∏_C τ_C^{n_C}`, `C` running over the boundary
tori of `X` (Calegari–Freedman–Walker,
Definitions 6.14–6.15). Prove the local form of their Lemma 6.16 and Remark 6.17: two fibre slips
`(n_C)` and `(n'_C)` give manifolds homeomorphic by a homeomorphism equal to the identity outside
`X` and preserving `X` exactly when `Σ_C n_C = Σ_C n'_C`, so the fibre slips at `X` up
to such homeomorphisms form a `ℤ`-torsor, the integer being the change in the relative Euler number
`e(X; σ)` for sections `σ` fixed outside `X`. The global part of Lemma 6.16, that a fibre slip does
not extend across an adjacent JSJ piece, uses the JSJ decomposition and is not part of this
roadmap.

*Needs:* §5.3; GraphManifolds §§1.3, 2.4–2.5.

### 5.5 Canonical base curves and the gluing number

For `X` as in §5.3, with `q` boundary tori, define Calegari–Freedman–Walker's canonical base curves
(§6.4, after Remark 6.17): `K = ker(H₁(∂X; ℚ) → H₁(X; ℚ))` has dimension `q` (GraphManifolds §1.2);
the differences `f_j − f_{j+1}` of the coherently oriented fibre classes lie in `K` and span a
subspace of dimension `q − 1`; choose a primitive `b ∈ H₂(X, ∂X; ℤ)` whose boundary completes them
to a basis of `K`, let `b_j ∈ H₁(T_j; ℤ)` be the primitive class on the ray of `∂_j b`, signed so
that `r_j = b_j · f_j > 0`. Let `τ_j` be the set of classes `x` with `x · f_j = r_j`, a `ℤ`-torsor
under `x ↦ x + f_j`. A *marking* of `T_j` is a positive semidefinite quadratic form `Φ_j` on
`H₁(T_j; ℝ)` with `Φ_j(f_j) > 0`: Calegari–Freedman–Walker use `Φ(x) = (x · f')²` for the fibre
`f'` of an adjacent Seifert piece, and `Φ(x) = length²(x)/area` for the flat structure of a cusp of
an adjacent hyperbolic piece. Define `ν_j ∈ ½ℤ` as minus the mean of the integers `k` minimizing
`k ↦ Φ_j(b_j + k f_j)` (one or two consecutive integers, the function being a strictly convex
quadratic), and the *gluing number* `gn(X, Φ) = Σⱼ νⱼ ∈ ℤ[1/2]`. Prove:

- `gn` does not depend on the choice of `b` (adding a preimage of `f_j − f_{j+1}` shifts two terms
  by `+1` and `−1`) or on the coherent orientation of the fibres (replacing `f, b` by `−f, −b`);
- `gn(X, Φ) = gn(Y, Ψ)` for every orientation-preserving homeomorphism `X → Y` carrying `Φ` to `Ψ`,
  and `gn(−X, Φ) = −gn(X, Φ)`; hence if an orientation-reversing homeomorphism of `X` carries `Φ`
  to itself then `gn(X, Φ) = 0` (Calegari–Freedman–Walker, Lemma 6.18, in this abstract form);
- for the marking pulled back by a fibre slip `(n_j)`, `Φ'_j = Φ_j ∘ τ_j^{n_j}`,
  `gn(X, Φ') = gn(X, Φ) − Σⱼ r_j n_j`; so `gn` separates the fibre-slip classes of §5.4 when every
  `r_j = 1`, and in general records the slip integer weighted by the `r_j`.

**Checks.**
- `X = F × S¹`, `F` a pair of pants, with `b` the class of `F`: `b_j` is the boundary circle, `r_j = 1`;
  with the markings `Φ_j(x) = (x · f'_j)²` for `f'_j = b_j`, the minimizer is `k = 0` and `gn = 0`.
- A marking with `Φ_j(b_j + k f_j)` minimized at `k = 0` and `k = 1` gives `ν_j = −1/2`, so `gn` can
  be a proper half-integer; the gluing number of a doubled piece with symmetric markings is `0`.

*Needs:* §§5.3–5.4; GraphManifolds §§1.1–1.2.

### Examples

`F × S¹` over a pair of pants; `K̃` and `T² × I` as the excluded bounded pieces; `T³` and the
Hantzsche–Wendt manifold as the excluded closed ones.

### Dependencies

Layers 2–3; GraphManifolds §§1.1–1.3, 2.1, 2.4–2.6; GeometricTopology §1.7.2; GeometricTopologyPartII
§8.3.

## Layer 6: the Seifert fibre space theorem

### 6.1 The Haken case

Prove Waldhausen's theorem [Wal67b]: a compact connected orientable irreducible 3-manifold `M`
that is Haken (GeometricTopology §8.3), with `π₁(M)` containing an infinite cyclic normal subgroup,
is Seifert fibred. Route (Waldhausen; Jaco [Jac], Chapter VI): pass to the subgroup of index at most
two centralizing the normal `ℤ`; along a Haken hierarchy, an incompressible surface is isotoped to
be invariant (vertical) with respect to the normal subgroup by the annulus and torus theorems for
Haken manifolds, and the Seifert fibration is built piece by piece, the pieces being fibred solid
tori and the gluings fibred annuli and tori; the case of `T²`-bundles and `I`-bundles is checked
directly.

**Checks.**
- The figure-eight knot exterior is Haken with `π₁` having trivial centre and no normal `ℤ`
  (it is hyperbolic, GeometricTopology §7.3): no contradiction.
- `T² × I` has normal `ℤ²` and many fibrations; the theorem asserts existence only.

*Needs:* §§2.2, 3.2–3.3; GeometricTopology §§8.1, 8.3, 8.4; GraphManifolds §1.3.

### 6.2 The general case

Prove: a compact connected orientable irreducible 3-manifold `M` with infinite `π₁(M)` containing
an infinite cyclic normal subgroup is Seifert fibred. Route: if `∂M ≠ ∅`, `M` is not a ball (its
`π₁` is infinite) so `∂M` has a component of positive genus, `H₁(M)` is infinite (GraphManifolds
§1.2) and `M` is Haken (GeometricTopology §8.3): §6.1. If `M` is closed and Haken, §6.1. If `M` is
closed and not Haken, its geometric torus decomposition (GeometricTopology §8.6, the theorem
`TauCeti.GeometrizationConjecture` that the GeometrizationViaRicciFlow roadmap proves) is empty,
since an incompressible torus would make `M` Haken; so `M` is Seifert fibred or hyperbolic. A
closed hyperbolic `M` has no infinite cyclic normal subgroup `⟨g⟩`: a subgroup of index at most two
centralizes `g`; since `π₁(M)` contains no `ℤ²` (GeometricTopology §7.2), every element commuting
with `g` generates with it a cyclic group, so that subgroup is cyclic, and `π₁(M)` would be
virtually cyclic, which the fundamental group of a closed aspherical 3-manifold is not (a finite
cover would be a closed aspherical 3-manifold with `H₃ = 0`). Historically the non-Haken case is Scott, Mess, Tukia, Gabai and Casson–Jungreis, through the
convergence group theorem; the route above uses geometrization instead.

**Checks.**
- The Weeks manifold is closed, irreducible, not Haken and hyperbolic; its `π₁` has no infinite
  cyclic normal subgroup, consistent with its not being Seifert fibred.
- Irreducibility is not necessary for the conclusion: `ℝP³ # ℝP³` has `π₁ = ℤ/2 ∗ ℤ/2` with an
  infinite cyclic normal subgroup of index two, and it is Seifert fibred (GeometricTopology §8.4).

*Needs:* §6.1; GraphManifolds §1.2; GeometricTopology §§7.2, 8.3, 8.6; the
GeometrizationViaRicciFlow roadmap (its proof of `TauCeti.GeometrizationConjecture`).

### Dependencies

Layers 2–3; GeometricTopology §§7.2, 7.3, 8.1, 8.3, 8.4, 8.6; GraphManifolds §§1.2–1.3;
GeometrizationViaRicciFlow.

## Layer 7: finite covers and separability

### 7.1 Virtual circle bundles

Prove: every compact Seifert fibred space `M` with good base has a finite cover that is a circle
bundle with orientable total space and orientable fibre over a compact orientable surface; if the
base is bad, `M` is finitely covered by `S³`. If moreover `e(M) = 0` (closed `M`) or `∂M ≠ ∅`, the
cover can be taken to be a product `F × S¹` (Scott [Sco83], Lemma 3.7). Route: §1.7 gives a
manifold cover of the base; §2.3 pulls it back; a further double cover orients the fibres; for
`e = 0`, a fibrewise cover of degree killing the Euler class of the circle bundle (§2.3).

**Checks.**
- The Heisenberg nilmanifold (`e = 1` over `T²`) is a circle bundle that is not finitely covered by
  a product: `e(M̃) = (m/l) · 1 ≠ 0` for every cover (§2.3).
- `K × S¹` is double covered by `T³`.

*Needs:* §§1.7, 2.3; GraphManifolds §2.7.

### 7.2 Virtual Betti numbers and virtual Haken

Prove: a closed orientable Seifert fibred space with infinite fundamental group has a finite cover
with positive first Betti number; if `χ°(Q) < 0` it has finite covers of arbitrarily large first
Betti number. A closed orientable irreducible Seifert fibred space with infinite `π₁` is virtually
Haken. Route: by §2.2 the base is good or `π₁` is finite, so §7.1 gives a cover `M̃` which is a
circle bundle over a closed orientable surface `F`; if `F` has genus `g ≥ 1`, `π₁(M̃) → π₁(F)` is
onto, so `b₁(M̃) ≥ 2g`, and surfaces covering `F` have unbounded genus when `g ≥ 2`; if `F = S²`,
`π₁(M̃)` is finite unless `e(M̃) = 0`, and then `M̃ = S² × S¹` with `b₁ = 1`. A finite cover of an
irreducible orientable 3-manifold with infinite `π₁` is irreducible (GeometricTopology §8.1, the
sphere theorem and asphericity), and with `b₁ > 0` it is Haken (GeometricTopology §8.3). This is the
Seifert case of Agol's Theorem 9.1 that VirtualPropertiesOfThreeManifoldGroups assembles.

**Checks.**
- `Σ(2, 3, 7)` has `b₁ = 0` and infinite `π₁`; its cover pulled back from the `PSL(2, 7)` cover of
  `S²(2, 3, 7)` (§1.4) is a circle bundle over the genus-`3` surface, with `b₁ ≥ 6`.
- `ℝP³ # ℝP³` has infinite `π₁` and is covered by `S² × S¹` with `b₁ = 1`, though it is not
  irreducible, so the virtual Haken clause does not apply.

*Needs:* §§2.2, 7.1; GeometricTopology §§1.7, 8.1, 8.3; Mathlib `Abelianization`, `FundamentalGroup`.

### 7.3 Residual finiteness and subgroup separability

Prove Scott's theorem [Sco78]: the fundamental group of every compact Seifert fibred space is LERF,
and in particular residually finite. If `π₁(M)` is finite there is nothing to prove. If the base is
Euclidean or spherical and `π₁(M)` is infinite, `π₁(M)` is virtually polycyclic and so LERF
(ResidualFinitenessAndSubgroupSeparability §4.5). Otherwise pass, by §7.1, to a finite-index
subgroup `G`, a central extension `1 → K → G → π₁(F) → 1` with `K = ⟨t⟩ ≅ ℤ` and `F` a compact
orientable surface with `χ(F) < 0`; LERF passes back to `π₁(M)` by
ResidualFinitenessAndSubgroupSeparability §2.2.

- *Finite central quotients.* For `k ≥ 1`, `G/⟨tᵏ⟩` is a central extension of `π₁(F)` by `ℤ/k`. Its
  class in `H²(π₁(F); ℤ/k)` dies on a finite cover of `F` of degree divisible by `k` (or is zero
  already when `F` has boundary), so `G/⟨tᵏ⟩` has a finite-index subgroup isomorphic to
  `ℤ/k × π₁(F')`, which is LERF (ResidualFinitenessAndSubgroupSeparability §12.5 and the fact that
  products with finite groups preserve LERF); hence `G/⟨tᵏ⟩` is LERF by §2.2 there.
- *Residual finiteness.* An element outside `K` survives in the residually finite `π₁(F)`; `tᵐ` with
  `m ≠ 0` survives in `G/⟨t^{2m}⟩`.
- *A subgroup meeting the fibre.* If `H ∩ K = ⟨tᵏ⟩` with `k ≥ 1`, then `H` contains the normal
  subgroup `⟨tᵏ⟩` and `H` is separable in `G` because `H/⟨tᵏ⟩` is separable in the LERF group
  `G/⟨tᵏ⟩` (ResidualFinitenessAndSubgroupSeparability §2.3).
- *A subgroup missing the fibre.* If `H ∩ K = 1`, then `H` maps isomorphically onto `H̄ ≤ π₁(F)`.
  If `H̄` has finite index, `HK ≅ H × ℤ` has finite index in `G` and `H` is the kernel of the
  projection `HK → ℤ`, so it is separable. If `H̄` has infinite index it is free, and Scott's
  geometric theorem [Sco78, §3] gives a finite-index `π₁(F') ≥ H̄` that retracts onto `H̄`. With
  `G'` the preimage of `π₁(F')`, the composite `G' → π₁(F') → H̄ ≅ H` is a retraction `r` of `G'`
  onto `H`, so `H = {g ∈ G' | r(g) = g}` is closed in the profinite topology of the residually
  finite group `G'`, and separable in `G` by §2.2 there.

**Checks.**
- `π₁(Σ₂ × S¹) = π₁(Σ₂) × ℤ` is LERF, while `F₂ × F₂` is not: the Seifert structure, not the
  product shape, is what makes the argument work.
- The graph manifold groups of Burns–Karrass–Solitar and Niblo–Wise are not LERF, so the statement
  does not extend from Seifert pieces to graph manifolds.

*Needs:* §7.1; ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2, 2.3, 4.5, 12.5;
Mathlib `Group.ResiduallyFinite`.

### Dependencies

Layers 1–2; GraphManifolds §2.7; GeometricTopology §§1.7, 8.1, 8.3;
ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2, 2.3, 4.5, 12.5.

## Downstream consumers

- PositivityOfUniversalPairings (Calegari–Freedman–Walker, Theorem A) consumes: `χ°` and its
  multiplicativity and additivity (§§1.1–1.3), good orbifolds as quotients `Σ/F` (§§1.6–1.7),
  Lemma 4.12 (§3.1), `I`-bundles and the two fibrations of `K̃` with their gluings (§§3.3–3.4),
  transverse geometric structures (§4.1), the big centre theorem with its exact exceptions (§5.2),
  the boundary action through `P̃` and ADTs for orientable bases (§5.3), the local Lemma 6.16 and Remark 6.17 (§5.4), and the
  gluing number with Lemma 6.18 in abstract form (§5.5); it assembles the global Lemma 6.16 and the
  markings from its JSJ decomposition.
- VirtualPropertiesOfThreeManifoldGroups consumes §7.2 (finite covers with `b₁ > 0`, virtually
  Haken) for the Seifert case of Agol's Theorem 9.1, and §7.3.
- GeometricTopologyPartII consumes §7.3 (residual finiteness of Seifert groups) for Hempel's
  theorem, and §2.4 for the uniqueness of fibrations of small Seifert spaces in its JSJ arguments.
- GeometrizationViaRicciFlow consumes Layers 1–2 for the Seifert pieces of the thin part.
- GeometricTopology §8.6's comparison of closed Seifert fibred spaces with the six geometries is
  proved in §4.2.

## Scope and ownership

This roadmap owns: compact 2-orbifolds with cone points (signature, `χ°`, orbifold covers and
multiplicativity, additivity under cutting, orbifold fundamental group and covering
correspondence, good and bad orbifolds, geometric structures, finite manifold covers, comparison
with orbifold groupoids) (Layer 1); the base orbifold of a Seifert fibration, the fibre exact
sequence, covers of Seifert fibred spaces and Scott's Theorems 3.8 and 3.9 (Layer 2); the
Euler characteristic formula for horizontal surfaces and Lemma 4.12, sufficiently large Seifert
spaces, `I`-bundles over surfaces and the `I`-bundle theorem, and the twisted `I`-bundle over the
Klein bottle (Layer 3); transverse geometric structures, the six-geometry table for closed
Seifert fibred spaces and Seifert homology spheres (Layer 4); fibre-preserving mapping classes,
the big centre theorem, the boundary action of bounded pieces, fibre slips and the gluing number
(Layer 5); the Seifert fibre space theorem (Layer 6); virtual circle bundles, virtual Betti numbers,
residual finiteness and LERF of Seifert groups (Layer 7).

It does not own: Tau Ceti's Seifert fibrations, the classification by invariants, the
vertical-horizontal theorem for essential surfaces, irreducibility and Hatcher's list of manifolds
with several fibrations (GeometricTopology §8.4); the eight geometries and the "at most one
geometry" theorem (GeometricTopology §8.6); Seifert pieces with boundary, boundary sections, the
relative Euler number, Neumann invariants and their classification, the `π₁` presentation, `H₁`,
the horizontal-surface criterion, graph manifolds, plumbing and Waldhausen's classification of
graph manifolds (GraphManifolds); Fuchsian groups, Poincaré's polygon theorem and the area formula
(FuchsianOrbifolds); Waldhausen's isotopy theorem (GeometricTopologyPartII §8.3); the JSJ and
relative JSJ theorems (GeometricTopologyPartII §§8.1–8.2); the convergence group theorem
(CoarseGeometryOfGroupsDictionary and GromovHyperbolicGroups own convergence actions; Layer 6 does
not use them); LERF of surface groups and Fuchsian groups, Malcev and Selberg
(ResidualFinitenessAndSubgroupSeparability); geometrization (GeometrizationViaRicciFlow); the
global assembly of fibre slips and markings over a JSJ decomposition (PositivityOfUniversalPairings);
the homotopy type of the fibre-preserving diffeomorphism group of a Haken Seifert fibred manifold
and the space of Seifert fiberings (DiffeomorphismGroupsOfThreeManifolds §5.1, open pull request
#4019), of which §5.2 here is the statement on path components, proved independently through
Waldhausen's theorem; torus-knot and cable-space groups (TanglesLongKnotsAndSatellites Layer 4,
open pull request #3779, and GraphManifolds Layer 3); torus bundles over the circle and their
monodromy (SurfaceBundlesAndMappingClassGroupsOfSpheres Layer 4);
Seifert 3-orbifolds and fibred solid Klein bottles; the identification of Brieskorn spheres with
links of singularities.

GeometricTopologyPartII is an open pull request (#3784); this roadmap cites its §§8.1–8.3 as they
stand there. No dictionary roadmap (CoarseGeometryOfGroupsDictionary and the open dictionary pull
requests) defines cone orbifolds, Seifert fibrations or `I`-bundles.

## Exact supplier contracts

### From Mathlib

`IsCoveringMap`, `FundamentalGroup`, `ContinuousMap.Homotopic`, `Abelianization`,
`PresentedGroup`, `Monoid.CoprodI`, `Trivialization`, `Group.ResiduallyFinite`, `UpperHalfPlane`,
`EuclideanGeometry`, `Homeomorph`, `ModelWithCorners.boundary`, `EuclideanHalfSpace`.

### From Tau Ceti

`TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertFibered`, `TauCeti.IsSeifertChart`,
`TauCeti.SolidTorus`, `TauCeti.SolidTorus.fiberSetoid`, `TauCeti.IsCompactConnectedThreeManifold`,
`TauCeti.IsCompactConnectedSurface`, `TauCeti.IsBranchedCover`,
`TauCeti.IsBranchedCover.exists_degree`, `TauCeti.IsBranchedCover.sum_eq_ncard`,
`TauCeti.eulerChar`, `TauCeti.FiniteCWType`, `TauCeti.one_div_forty_two_le_orbifold_deficit`,
`TauCeti.IsAspherical`, `TauCeti.IsIncompressible`, `TauCeti.IsHakenSurfaceEmbedding`,
`TauCeti.IsPossiblyNonorientableHakenThreeManifold`, `TauCeti.IsSphereBoundsBall`,
`TauCeti.Isotopic`, `TauCeti.ModelGeometry`, `TauCeti.HasGeometricStructure`,
`TauCeti.hasGeometricStructure_quotient`, `TauCeti.LensSpace.hasGeometricStructure_spherical`,
`TauCeti.GeometrizationConjecture`, `TauCeti.isPushout_fundamentalGroup`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isCofinite_of_isParabolic`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.covolume_eq_two_pi_mul`.

### From TauCetiRoadmap.GeometricTopology

§1.7 (classification of compact surfaces), §1.7.2 (`Mod(T²) ≅ GL₂(ℤ)`), §7.2 (closed hyperbolic
manifold groups contain no `ℤ²`), §7.3 (hyperbolic manifolds
are atoroidal; the figure-eight exterior), §8.1 (sphere theorem, asphericity), §8.3 (Haken
manifolds, infinite `H₁` implies Haken), §8.4 (Seifert fibrations: base, classification, essential
surfaces vertical or horizontal, irreducibility, Hatcher's Theorem 2.3 list), §8.6 (geometrization
statement, the eight geometries, at most one geometry), §11.2 (categories agree in dimension
three).

### From TauCetiRoadmap.GraphManifolds

Conventions 1, 3–8; §1.1 (intersection numbers on tori), §1.2 (half lives, half dies), §1.3 (gluing
along tori), §§2.1–2.2 (boundary structure, Seifert pairs), §2.4 (relative Euler number, change of
section, filling), §2.5 (additivity), §2.6 (classification relative to sections, the Hatcher
dictionary), §2.7 (`π₁`, `H₁`, `|H₁| = |e| ∏ αᵢ`, Euler number under covers), §2.8 (horizontal
surfaces exist exactly when `e = 0`).

### From TauCetiRoadmap.FuchsianOrbifolds

§2.1 (area and covolume), §2.3 (Poincaré's polygon theorem), §2.6 (triangle groups), §4.5 (the
orbifold area formula), §5.6 (multiplicativity of `χ_orb` for cofinite Fuchsian groups).

### From TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

§4.4 (torus bundles over the circle and their monodromy).

### From TauCetiRoadmap.Orbifolds

§1.1 (proper étale presentations, action groupoids), §1.2 (coarse space, Morita equivalence).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

§4.7 (the Bass–Serre tree, on which a finite subgroup of a free product fixes a vertex).

### From TauCetiRoadmap.GraphsOfSpaces

§6.2 (gluing along collared pieces, van Kampen for the gluing).

### From GeometricTopologyPartII (open pull request #3784)

§8.3 (Waldhausen's isotopy theorem: homotopic homeomorphisms of Haken manifolds are isotopic;
`π₀ Diff(T³) ≅ GL₃(ℤ)`).

### From ResidualFinitenessAndSubgroupSeparability

§1.5 (RF and LERF pass to subgroups), §2.2 (separability across finite index; RF and LERF of
finite-index overgroups), §2.3 (separability through normal subgroups with RF quotient), §3.3
(Selberg's lemma), §4.5 (virtually polycyclic groups are LERF), §12.5 (surface
groups and cocompact Fuchsian groups are LERF).

### From GeometrizationViaRicciFlow

The proof of `TauCeti.GeometrizationConjecture`, used in §6.2.

## References

- [CFW] D. Calegari, M. H. Freedman, K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208 (numbering of the arXiv
  version): §4.2, Definitions 4.8 and 4.10, Theorem 4.11, Lemma 4.12, Theorem 4.13, Conventions
  4.14–4.16, Theorem 4.17 (§§3.1, 3.3, 3.4, 5.2); Definitions 4.19–4.20 and (4.3.1) (§§1.1, 1.3);
  §6.3 (`P̃` and arcs of Dehn twists) (§§5.1, 5.3); §6.4, Definitions 6.14–6.15, Lemma 6.16,
  Remark 6.17, the gluing number and Lemma 6.18 (§§5.4–5.5).
- [Hat] A. Hatcher, *Notes on Basic 3-Manifold Topology*: Lemma 1.16, Propositions 1.12–1.14
  (§§3.1, 3.3); Propositions 2.1–2.2, Theorem 2.3 and pp. 38–40 (§§3.1, 3.2, 3.4, 5.3).
- [Hem] J. Hempel, *3-Manifolds*, Ann. of Math. Studies 86, Princeton, 1976: Theorem 10.5 (§3.3).
- [Jac] W. Jaco, *Lectures on Three-Manifold Topology*, CBMS Regional Conf. Ser. Math. 43, AMS,
  1980: Chapter VI (§6.1).
- [Rat] J. G. Ratcliffe, *Foundations of Hyperbolic Manifolds*, 3rd ed., GTM 149, Springer, 2019:
  §11.2 (Poincaré's fundamental polyhedron theorem) (§1.6).
- [Sco78] P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. (2) 17
  (1978), 555–565 (§7.3).
- [Sco83] P. Scott, *The geometries of 3-manifolds*, Bull. London Math. Soc. 15 (1983), 401–487:
  Theorems 2.3–2.5 and p. 427 (§§1.2, 1.5–1.7); Lemmas 3.1, 3.2, Theorem 3.6, Lemma 3.7, Theorems
  3.8, 3.9 (§§2.2–2.4, 7.1); Table 4.1 and Theorem 5.3 (§4.2).
- [Thu] W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes,
  1980: Chapter 13 (orbifolds), §4.8 as cited by [CFW] (§4.1).
- [Wal67b] F. Waldhausen, *Gruppen mit Zentrum und 3-dimensionale Mannigfaltigkeiten*, Topology 6
  (1967), 505–517 (§6.1).
- [ZVC] H. Zieschang, E. Vogt, H.-D. Coldewey, *Surfaces and Planar Discontinuous Groups*, Lecture
  Notes in Math. 835, Springer, 1980: §5.8 (§2.4).
