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
  infinite unless `M` is covered by `S³`. Unless `M` is covered by `S³`, `S² × ℝ` or `T³`, or is
  `S¹ × D²` or an `I`-bundle over the torus or the Klein bottle, every homeomorphism between
  Seifert fibred spaces is homotopic to a fibre-preserving one (Scott), and isotopic to one when
  the boundary is nonempty; for nonorientable `M` outside these cases the fibration is unique up to
  isomorphism (Scott).
- *Big centre.* If `M` is a compact orientable sufficiently large Seifert fibred space other than
  `S¹ × D²`, `T² × I`, the twisted `I`-bundle `K̃` over the Klein bottle, `T³`, the torus bundle
  `M(−2, 0; )` with monodromy `−I` and the Hantzsche–Wendt manifold, then for every Seifert
  fibration of `M` every homeomorphism of `M` is isotopic to a fibre-preserving one. For the
  Hantzsche–Wendt manifold, whose base is the projective plane with two cone points of order `2`,
  this fails; Calegari–Freedman–Walker's Theorem 4.17 omits it, and this roadmap proves the
  corrected statement.
- *Mapping classes of bounded pieces.* For a Seifert piece `X` with nonempty incompressible
  boundary other than `T² × I`, a homeomorphism that covers the identity of the base and preserves
  the fibre orientations acts on the boundary tori by fibre twists `s ↦ s + n_C h` with
  `Σ_C n_C = 0`, and every such vector is realized by twists along vertical annuli over arcs of
  the base. Consequently a fibre slip homeomorphism of a closed manifold cut along tori into such
  pieces and hyperbolic pieces, with distinct fibres on the two sides of every torus between
  Seifert pieces, is determined by one integer per Seifert piece (Calegari–Freedman–Walker's
  Lemma 6.16). The gluing number, a `ℤ[1/2]`-valued relative Euler number of `X` measured against
  markings of its boundary tori, is an invariant of orientation-preserving homeomorphisms
  respecting the markings, changes sign with the orientation, and changes by a fixed nonzero
  multiple of the slip integer under a fibre slip.
- *The Seifert fibre space theorem.* A compact connected orientable irreducible 3-manifold with
  infinite fundamental group containing an infinite cyclic normal subgroup is Seifert fibred when
  it is Haken, in particular when its boundary is nonempty (Waldhausen); a closed one that is not
  Haken is Seifert fibred if geometrization holds, whose proof lies outside this roadmap.
- *Finite covers.* Every compact Seifert fibred space is finitely covered by a circle bundle with
  orientable fibre over an orientable surface, or by `S³`. A closed orientable Seifert fibred space
  with infinite fundamental group has a finite cover with positive first Betti number, so if it is
  irreducible it is virtually Haken. Fundamental groups of compact Seifert fibred spaces are
  residually finite and subgroup separable.

The roadmap stands on four neighbours. GeometricTopology §8.4 supplies Tau Ceti's Seifert fibrations
with their classification by invariants, the vertical and horizontal essential surfaces and the list
of manifolds with several fibrations, and §8.6 the eight geometries with their comparison with
closed Seifert fibred spaces. The GraphManifolds roadmap supplies Seifert pieces with boundary:
boundary sections, the relative Euler number with its change of section, additivity and filling
formulas, the presentation of `π₁` with its fibre subgroup, and the horizontal-surface criterion.
FuchsianOrbifolds supplies Fuchsian groups, Poincaré's polygon theorem and the area formula, used to
put hyperbolic structures on orbifolds. TeichmullerGeometry supplies the Douady–Earle extension
used to realize isomorphisms of orbifold groups, and Nielsen realization. In
return this roadmap supplies the orbifold and mapping class facts that the positivity of the
universal pairing (Calegari–Freedman–Walker) uses for Seifert fibred JSJ pieces, the finite covers
with positive Betti number that the virtual Haken theorem uses in its Seifert case, and the residual
finiteness of Seifert groups that Hempel's theorem uses.

Layer 1 builds compact 2-orbifolds with cone points: Euler characteristic, coverings, the orbifold
fundamental group, good and bad orbifolds, geometric structures and finite surface covers. Layer 2
attaches the base orbifold to a Seifert fibration and proves the fibre exact sequence and Scott's
theorems on homeomorphisms and uniqueness of fibrations. Layer 3 treats horizontal surfaces,
sufficiently large Seifert spaces, `I`-bundles and the twisted `I`-bundle over the Klein bottle.
Layer 4 treats transverse geometric structures and Seifert fibred homology spheres. Layer 5 treats
mapping class groups: the big centre theorem, the boundary action of bounded pieces, fibre slips and
the gluing number. Layer 6 proves the Seifert fibre space theorem, for closed non-Haken manifolds
under the hypothesis of geometrization. Layer 7 treats finite covers and separability.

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
  Orbifold covers have finite fibres, hence finite degree; covers of infinite degree are not used:
  where a universal cover is needed, the quotient map `X → X/Γ` of §1.6 is used instead. A
  *manifold cover* is an orbifold cover by a cone orbifold with no cone points.
- **Orbifold fundamental group.** `π₁ᵒʳᵇ(Q, x)`, for `x` not a cone point, is `π₁(|Q| ∖ C, x)`
  modulo the normal subgroup generated by `cᵢ^{mᵢ}`, where `C` is the set of cone points and `cᵢ`
  is a based loop going once around the `i`-th cone point inside a small disc. The normal subgroup
  does not depend on the choice of the loops `cᵢ`.
- **Good and bad.** `Q` is *good* when it has a manifold cover (of finite degree, by the
  convention above) and *bad* otherwise.
- **Sufficiently large.** A compact Seifert fibred `M` is *sufficiently large* when
  `TauCeti.IsPossiblyNonorientableHakenThreeManifold M` holds: `M` is irreducible and contains a
  properly embedded bicollared compact surface, injective on `π₁`, that has nonempty boundary or
  infinite `π₁` (`TauCeti.IsHakenSurfaceEmbedding`). The frontier in `M` of a small half-ball
  around a point of `∂M` is such a surface, a disc, so every irreducible `M` with `∂M ≠ ∅`, the
  solid torus included, is sufficiently large. For closed orientable `M` this is Calegari–Freedman–Walker's
  Definition 4.10, with the irreducibility that their standing hypotheses supply; for `∂M ≠ ∅`
  their definition excludes discs and this one does not.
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
classes of subgroups of finite index of `π₁ᵒʳᵇ(Q)`, the degree being the index; that over the `i`-th
cone point the preimage corresponding to a double coset `H g ⟨cᵢ⟩` has local degree the index of
`g⁻¹Hg ∩ ⟨cᵢ⟩` in `⟨cᵢ⟩` and order `mᵢ` divided by that local degree; and that the cover has no cone
points exactly when `H` meets no conjugate of a nontrivial power `cᵢʲ`, `0 < j < mᵢ`. Route (proved
here from the cited sections): the classification of covers of `|Q| ∖ C` (Tau Ceti's universal cover
classification, Mathlib `IsCoveringMap`), completed over the cone points by the branched-cover
filling of a finite cyclic cover of a punctured disc. Subgroups of infinite index give covers with
infinite fibres, which are not orbifold covers in the sense of the Conventions and are not used.

**Checks.**
- `π₁ᵒʳᵇ(S²(2, 3, 7))` is the `(2, 3, 7)` triangle group; its derived subgroup has index `1`, so it
  has no nontrivial abelian cover, while its quotient `PSL(2, 7)` of order `168` gives a manifold
  cover of genus `3` (the Klein quartic): `2 − 2 · 3 = 168 · (−1/42)`.
- The order of `cᵢ` in `π₁ᵒʳᵇ(Q)` can be smaller than `mᵢ`: in `π₁ᵒʳᵇ(S²(p)) = ⟨c | c^p, c⟩` the
  loop `c` is trivial.

*Needs:* §§1.2–1.3; Mathlib `IsCoveringMap`; Tau Ceti `TauCeti.IsBranchedCover`; AlgebraicTopology
§5.8 (pointed covers and subgroups).

### 1.5 Good and bad orbifolds

Prove the bad half of Scott's list [Sco83, Theorem 2.3], in the cone-point case: `S²(p)` with
`p ≥ 2` and `S²(p, q)` with `2 ≤ p < q` are bad; §1.7 proves that every other compact cone orbifold
is good. Prove: a good closed cone orbifold with `χ° > 0` is one of `S²`, `P²`, `S²(n, n)`, `P²(n)`,
`S²(2, 2, n)`, `S²(2, 3, 3)`, `S²(2, 3, 4)`, `S²(2, 3, 5)`; the closed cone orbifolds with `χ° = 0`
are `T²`, the Klein bottle `K`, `S²(2, 2, 2, 2)`, `S²(3, 3, 3)`, `S²(2, 4, 4)`, `S²(2, 3, 6)` and
`P²(2, 2)`, and the compact ones with nonempty boundary and `χ° = 0` are the annulus, the Möbius
band and `D²(2, 2)`. Route: `π₁ᵒʳᵇ(S²(p, q))` is cyclic of order `d = gcd(p, q)` and `π₁ᵒʳᵇ(S²(p))` is trivial
(§1.3), so the loop `c` around a cone point of order `q > d` (with `q = p` and `d = 1` for the
teardrop) has order dividing `d`. For a manifold cover attached to a finite-index subgroup
`H` (§1.4), the local degree `ℓ` over that cone point is the index of `g⁻¹Hg ∩ ⟨c⟩` in `⟨c⟩`,
which divides `d`, so the preimage has order `q/ℓ ≥ q/d > 1`: a cone point survives. The lists
are arithmetic on `Σ (1 − 1/mᵢ)`.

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

Route. Hyperbolic, closed and orientable: build the standard side-paired polygon with `4g + 2k`
sides (`4g` sides paired as `a b a⁻¹ b⁻¹`, `k` pairs of sides meeting at cone vertices of angle
`2π/mᵢ`), with angles chosen so that the remaining vertex cycle has angle sum `2π`, possible
exactly when `χ° < 0`, and apply Poincaré's polygon theorem (FuchsianOrbifolds §2.3); the area
formula is FuchsianOrbifolds §4.5. Hyperbolic, otherwise (nonempty boundary or nonorientable
underlying surface): write `Q` as an orientable cone orbifold `Q₀` with nonempty boundary, of the
same `χ°`, with some of its boundary circles capped by cross-caps and some *folded*, a folded
circle standing for two cone points of order `2` (below); cut `Q₀` along disjoint simple
closed curves avoiding the cone points into generalized pairs of pants, spheres with three
*holes*, each hole a boundary circle or a cone point, at least one a boundary circle. A generalized
pair of pants with `χ° < 0` and prescribed boundary lengths `ℓ > 0` has a hyperbolic structure with
geodesic boundary: double a generalized right-angled hexagon whose alternate sides have lengths
`ℓ/2`, a side of length `0` at a cone point of order `m` being replaced by a vertex of angle `π/m`;
such a polygon exists exactly when the angle sum is less than that of a Euclidean one, which is the
condition `χ° < 0` (hyperbolic trigonometry, Ratcliffe [Rat], §3.5). Glue the pants along
boundary geodesics of equal length by isometries; cap a boundary geodesic by a cross-cap by
identifying it with itself through the rotation by half its length, which extends the hyperbolic
structure across a Möbius band collar; and fold a boundary geodesic by identifying it with itself
through a reflection of the circle, whose two fixed points become cone points of angle `π`, that
is of order `2`. A fold is needed when `Q` is a
disc or a projective plane whose cone points, at least three, all have order `2`, as `D²(2, 2, 2)`
and `P²(2, 2, 2)`: without one `Q₀` is a disc, and every cut of it into generalized pairs of pants
has a piece with two cone points, `D²(2, 2)`, of `χ° = 0`. Spherical and
Euclidean: the finitely many cases of §1.5, each with an explicit group (cyclic, dihedral,
tetrahedral, octahedral and icosahedral rotation groups and their extensions by `−I`; the five
rotation wallpaper groups `p1, p2, p3, p4, p6`, the Klein-bottle group `pg` and `pgg` for
`P²(2, 2)`; for the bounded ones, a strip `ℝ × [0, 1]` modulo a translation, a glide reflection or
the group generated by two half-turns about points of `ℝ × {1/2}`, and quotients of a closed
hemisphere).

**Checks.**
- `S²(2, 3, 7)` has area `2π/42 = π/21`, FuchsianOrbifolds' minimum.
- `S²(2, 4, 4)` is `E²/Γ` with `Γ = p4`, the group generated by rotations of orders `4` about `0`
  and `2` about `1/2`.
- `P²(2, 2)` is Euclidean (`χ° = 1 − 1 = 0`) with `Γ = pgg`, generated by two glide reflections
  with perpendicular axes.

*Needs:* §§1.3, 1.5; FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5; Mathlib `EuclideanGeometry`,
`UpperHalfPlane`; Tau Ceti `TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isCofinite_of_isParabolic`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.covolume_eq_two_pi_mul`.

### 1.7 Finite manifold covers

Prove Scott's theorem [Sco83, Theorem 2.5] in the cone-point case: every compact good cone orbifold
has a finite orbifold cover by an orientable surface without cone points. Route. With nonempty
boundary, `π₁ᵒʳᵇ(Q)` is a free product of finite cyclic groups and a free group (§1.3); map it to
the direct product of its finite factors, killing the free factor; every finite subgroup of a free
product is conjugate into a factor (a finite group acting on the Bass–Serre tree consists of
elliptic elements and fixes a vertex, FreeGroupsAndLimitGroups §4.9),
and the map is injective on each factor, so the kernel is torsion free, and §1.4 gives a manifold cover, then the orientation double cover
(§1.1). Closed: spherical, `X = S²` covers; Euclidean, the translation subgroup has finite index;
hyperbolic, `Γ ⊂ Isom(ℍ²) = PGL(2, ℝ)` is finitely generated (§1.3) and linear, the adjoint
representation of `PGL(2, ℝ)` on `sl(2, ℝ)` being faithful as only scalar matrices commute with
`sl(2, ℝ)`, so by Selberg's lemma in characteristic `0` it has a torsion-free subgroup of finite
index, orientation preserving after intersecting with `PSL(2, ℝ)`. This proves the remaining
direction of §1.5.

**Checks.**
- `S²(2, 2, 2, 2)` is covered by `T²` with degree `2`, and `P²(2, 2)` by `T²` with degree `4`.
- `D²(2, 3)` has `π₁ᵒʳᵇ = ℤ/2 ∗ ℤ/3 ≅ PSL(2, ℤ)`; the map to `ℤ/2 × ℤ/3` has kernel free of rank
  `2` and index `6`, a manifold cover with `χ = 6 · (1 − 1/2 − 2/3) = −1`; the boundary loop maps
  to an element of order `6`, so the cover has one boundary circle and is the once-holed torus.

*Needs:* §§1.3–1.6; BallQuotientsAndComplexHyperbolicLattices §6.3 (Selberg's lemma);
FreeGroupsAndLimitGroups §§4.7, 4.9 (the Bass–Serre tree and fixed points of finitely generated
groups of elliptic elements); Mathlib `Monoid.CoprodI`.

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
BallQuotientsAndComplexHyperbolicLattices §6.3 (Selberg's lemma); Orbifolds §§1.1–1.2; Tau Ceti's
branched covers, Euler characteristics and orbifold deficits.

## Layer 2: the base orbifold and the fibre subgroup

### 2.1 The base orbifold of a Seifert fibration

For a compact `M` with a Seifert fibration `r`, construct the base `Q = M / r` as a cone orbifold:
GeometricTopology §8.4 gives that the quotient is a compact surface and that the exceptional fibres
are isolated; the order of the image of a fibre is its multiplicity, the `q` of a Seifert chart
onto `V(p, q)` that carries the fibre onto the core `{0} × S¹`. Every fibre has such a chart (a
fibre carried onto another fibre of `V(p, q)` is regular there and has a product chart onto
`V(0, 1)` around it), and `q` does not depend on it, the nearby fibres winding `q` times around
the fibre; a chart whose source merely contains the fibre does not determine it, as a regular
fibre near the core of `V(1, 2)` shows. These facts are proved here from the definition of
`TauCeti.IsSeifertChart`. Define `χ°(M, r) = χ°(Q)`. Prove that the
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

Prove Scott's Lemmas 3.1 and 3.2 [Sco83]: for closed `M` the universal cover is `S³`, `ℝ³` or
`S² × ℝ`, fibred by circles or lines over `X`, where `Q = X/Γ` as in §1.6 for a good `Q` (for a bad
`Q`, `M̃ = S³` with a fibration over a bad orbifold `S²(p)` or `S²(p, q)`); for `∂M ≠ ∅` the
universal cover is `ℝ × C`, fibred by the lines `ℝ × {c}`, where `Q = C/Γ` as in §1.6 (pull the
fibration back to `C`, where it is a circle bundle over a contractible surface, hence a product;
derived here); and there is an exact sequence
`1 → K → π₁(M) → π₁ᵒʳᵇ(Q) → 1` with `K` the cyclic subgroup generated by a regular fibre, infinite
unless `M` is covered by `S³`. For orientable `M`, GraphManifolds §2.7 states that `K` is normal
and cyclic, central when `Q` is orientable, inverted by the cross-cap generators, and infinite
unless `M` is closed with finite `π₁`; this section adds the identification of the quotient with
`π₁ᵒʳᵇ(Q)` and the case of nonorientable `M`. Prove: a compact orientable
irreducible Seifert fibred space with infinite `π₁` is aspherical (GeometricTopology §8.1); and
when `χ°(Q) < 0`, or `Q` is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`, `K` contains every normal
cyclic subgroup of `π₁(M)`, because then `π₁ᵒʳᵇ(Q)` has no nontrivial normal cyclic subgroup (a
nonelementary Fuchsian group, or a wallpaper group `p3`, `p4`, `p6` whose rotations preserve no
line). Prove the same when `M` is closed, `χ°(Q) = 0` and `e(M) ≠ 0`: a normal `⟨g⟩` with `g`
mapping to a translation `v ≠ 0` of the wallpaper group would satisfy `w g w⁻¹ = g t^{±e det(v, w)}`
for a lift `w` of a translation not parallel to `v` (the commutator of lifts of two translations is
`t^{±e}` times their determinant, GraphManifolds §2.7), forcing a nonzero power of `t` into `⟨g⟩`,
which is impossible as `g` maps to an element of infinite order.

**Checks.**
- For `T³ = T² × S¹`, `K = ℤ` is one of infinitely many normal infinite cyclic subgroups of
  `ℤ³`. Over `S²(2, 2, 2, 2)` and `P²(2, 2)` the wallpaper groups `p2` and `pgg` have normal
  infinite cyclic subgroups of translations, so the hypothesis on `Q` cannot be weakened to
  `χ° = 0`.
- For `Σ₂ × S¹`, `K` is the centre `ℤ`; for the unit tangent bundle of `Σ₂` (`e = 2` up to sign)
  `K` is again the centre, and `π₁` is a nonsplit central extension.

*Needs:* §§1.4–1.6, §2.1; GeometricTopology §8.1, §8.4; GraphManifolds §2.7 (presentation and
fibre subgroup);
Mathlib `IsCoveringMap`, `FundamentalGroup`; Tau Ceti `TauCeti.IsAspherical`.

### 2.3 Covers of Seifert fibred spaces

Prove: an orbifold cover `Q̃ → Q` of degree `d` induces a covering `M̃ → M` of degree `d`, the
covering attached to the preimage of `π₁ᵒʳᵇ(Q̃)` in `π₁(M)`, with a Seifert fibration of `M̃` over
`Q̃` covering that of `M` and of degree `1` on regular fibres; for a homomorphism `π₁(M) → ℤ/l`
restricting to a surjection on `K`, the corresponding cyclic cover is fibrewise of degree `l` on
fibres and `1` on bases; and for closed `M` the Euler number scales as
`e(M̃) = (d_b / d_f) e(M)`, where `d_b` is the degree of the cover of base orbifolds and `d_f` the
degree on regular fibres (GraphManifolds §2.7; Scott [Sco83], Theorem 3.6, who writes `l` for the
base degree and `m` for the fibre degree, the opposite of GraphManifolds §2.7's letters). Every finite covering of
`M` is fibre-preserving for the pulled-back fibration, with base a finite orbifold cover of `Q`.

**Checks.**
- `S³ → L(n, 1)` is fibrewise of degree `n` over `S² → S²`: `e(S³) = (1/n) e(L(n, 1))`.
- The orientation double cover of `K × S¹` over the orientation double cover `T² → K` is `T³`.

*Needs:* §§1.2, 1.4, 2.2; GraphManifolds §2.7.

### 2.4 The fundamental group determines the fibration

Prove Scott's Theorem 3.8 [Sco83] for nonorientable `M`: if a compact nonorientable 3-manifold `M`
has two non-isomorphic Seifert fibrations, then `M` is covered by `S² × ℝ` or by `T³`, or is an
`I`-bundle over the torus or the Klein bottle. For orientable `M` the uniqueness of fibrations is
GeometricTopology §8.4's uniqueness bullet, whose exceptions, those of Hatcher's Theorem 2.3, are
`S¹ × D²`, `K̃`, and spaces covered by `S³`, `S² × ℝ` or `T³`. Prove Scott's Theorem 3.9: if
`f : M → N` is a homeomorphism of compact Seifert fibred spaces and `M` is not covered by `S³`,
`S² × ℝ` or `T³` and is not `S¹ × D²` or an `I`-bundle over the torus or the Klein bottle, then `f`
is homotopic to a fibre-preserving homeomorphism; the same holds when `M` and `N` are closed and
each has base `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`. Prove moreover, by the bounded route
below, that `f` is isotopic to a fibre-preserving homeomorphism when `∂M ≠ ∅`.

Route, `∂M ≠ ∅` (topological, giving isotopies). Then `M` is irreducible with incompressible
boundary (GeometricTopology §8.4, the irreducibility bullet; the boundary tori and Klein bottles are
incompressible since the fibre has infinite order, §2.2), and its base `Q` is not a disc with at
most one cone point, an annulus, a Möbius band or `D²(2, 2)`. Choose disjoint properly embedded arcs
`α₁, …, α_s` in `Q`, avoiding the cone points, cutting `Q` into discs with at most one cone point
and none of them cutting off a disc without cone points. The vertical annuli `Aᵢ` over them are
essential: incompressible as the fibre has infinite order, and not boundary parallel since a
boundary parallel vertical annulus lies over an arc cutting off a disc without cone points (Hatcher
[Hat], Proposition 1.14). For a homeomorphism `f`, the disjoint annuli `f(Aᵢ)` are essential in
`N`, so their union is isotopic to a vertical or a horizontal surface. GeometricTopology §8.4's
bullet on essential surfaces states this for a connected surface; the form for a surface whose
components are all essential, which Hatcher's proof of Proposition 2.4 [Hat] applies to such a
system of annuli, is proved here by his proof of Proposition 1.12, which uses connectedness only
one component at a time. The union is not horizontal: a horizontal annulus has
`χ = 0 = n χ°(Q_N)` (§3.1), while `χ°(Q_N) ≠ 0`, because the bases with `χ° = 0` and nonempty
boundary are the annulus, the Möbius band and `D²(2, 2)` (§1.5), the Seifert fibred spaces over
them are `T² × I`, `K × I`, `Mb × S¹` and `K̃`, all `I`-bundles over the torus or the Klein bottle,
and `N`, homeomorphic to `M`, is none of these. So after an isotopy `f` carries `∪ Aᵢ` onto a union
of vertical annuli; isotope `f` near `∪ Aᵢ` and then near `∂M` to be fibre-preserving there
(Hatcher, proof of Proposition 2.4). Every boundary torus or Klein bottle of `M` contains an end
of some `Aᵢ` (a boundary circle of `Q` missed by the arcs would bound one of the discs, which
would then be all of `Q`), and a homeomorphism of annuli, tori or Klein bottles that carries
these fibres to fibres is isotopic, rel them, to a fibre-preserving one: cut along them into
annuli, where a homeomorphism fixing the boundary is isotopic rel boundary to a power of the
twist about the core, which preserves the circles parallel to the core (`Mod(annulus) ≅ ℤ`,
GeometricTopology §1.7.2). The complementary
pieces are fibred solid tori, and a homeomorphism of fibred solid tori that is fibre-preserving on
the boundary carries meridians to meridians, hence is isotopic rel boundary to a fibre-preserving
one: extend the boundary map radially in the model `V(p, q)`, and note that two homeomorphisms of a
solid torus agreeing on the boundary are isotopic rel boundary (an innermost-disc argument makes
them agree on a meridian disc, GeometricTopology §8.1, and Alexander's coning trick on the remaining
ball). This proves Theorem 3.9 with isotopy, and, applied to the identity of `M` with two
fibrations, Theorem 3.8 for `∂M ≠ ∅`: two fibrations are then isotopic.

Route, `M` closed with infinite `π₁` (Scott, §3). Outside the listed cases, and for the three
triangle bases added to the statement, the base is good with
`χ° < 0`, or is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`, or has `χ° = 0` and `e(M) ≠ 0`, so by
§2.2 the fibre subgroup `K` is the unique maximal normal infinite cyclic subgroup of `π₁(M)`, and
likewise for `N`; hence `φ = f_*` carries `K_M` onto `K_N` and induces an isomorphism
`φ̄ : π₁ᵒʳᵇ(Q_M) → π₁ᵒʳᵇ(Q_N)`.

- *Dehn–Nielsen–Baer for closed cone orbifolds with `χ° ≤ 0` (proved here).* Every isomorphism
  `φ̄ : π₁ᵒʳᵇ(Q) → π₁ᵒʳᵇ(Q')` is induced by an orbifold homeomorphism `Q → Q'`. Hyperbolic case,
  with `Q = ℍ²/Γ`, `Q' = ℍ²/Γ'` (§1.6), where `Γ` and `Γ'` may have torsion and, for nonorientable
  `Q`, orientation-reversing elements:
  - *Equivariant boundary extension (proved here).* For an isomorphism `φ̄ : Γ → Γ'` of groups
    acting properly and cocompactly by isometries on `ℍ²`, the orbit maps, through the Cayley
    graphs of `Γ` and `Γ'`, give a `φ̄`-equivariant quasi-isometry of `ℍ²`, whose extension to the
    circle at infinity is a `φ̄`-equivariant homeomorphism `S¹ → S¹`. Route: TeichmullerGeometry
    §5.2's argument for cocompact surface groups, which uses of the two actions only that they are
    proper and cocompact, carried out here for groups with torsion and orientation-reversing
    elements.
  - *Descent.* The Douady–Earle extension of that circle homeomorphism, natural under conformal
    and anticonformal automorphisms of the disc (TeichmullerGeometry §5.2), is a `φ̄`-equivariant
    homeomorphism of `ℍ²` that descends to `Q → Q'`; equivariance carries point stabilizers to
    point stabilizers, so cone points go to cone points of the same order.

  Euclidean case: the translation subgroups are the unique maximal abelian normal subgroups of
  finite index, so `φ̄` maps one lattice to the other
  by some `A ∈ GL₂(ℝ)`; the two homomorphisms `γ ↦ φ̄(γ)` and `γ ↦ A γ A⁻¹` have the same linear
  parts, and they differ by a cocycle of the finite point group with values in `ℝ²`, a coboundary
  because `H¹` of a finite group with real coefficients vanishes; so `φ̄` is conjugation by an
  affine map (Bieberbach's second theorem in dimension `2`), which descends.
- *The invariants are read off `(π₁(M), K)` (proved here).* The base is determined by `φ̄` as above.
  At the `i`-th cone point, a lift `xᵢ ∈ π₁(M)` of the cone generator `cᵢ` satisfies `xᵢ^{mᵢ} = t^{kᵢ}`,
  and `kᵢ mod mᵢ` is the local invariant (Scott [Sco83], p. 437; GraphManifolds §2.7's presentation):
  changing the lift by `tˢ` changes `kᵢ` by `mᵢ s`, and reversing the orientation of `t` or of the
  neighbourhood negates it. For the Euler number take the preimage `G'` of a torsion-free
  orientation-preserving finite-index subgroup of `π₁ᵒʳᵇ(Q)` (§1.7), the fundamental group of a
  circle bundle `M'` over a closed orientable surface (§2.3); in standard generators
  `∏ⱼ [aⱼ, bⱼ] = t^{e'}` with `e' = ±e(M')`, and `e(M) = (d_f / d_b) e(M')` (§2.3). So `φ` carries
  the normalized invariants of `M` to those of `N`, up to the change of orientation conventions.
- *Assembly.* By the classification by invariants (GeometricTopology §8.4, the classification
  bullet, in the form its proof gives, derived here: over an orbifold homeomorphism of the bases
  that carries the invariants of one space, read with chosen local fibre orientations, to those of
  the other, a bundle isomorphism over the complement of the exceptional fibres extends over the
  fibred solid tori) there is a fibre-preserving homeomorphism `g : M → N` inducing the orbifold
  homeomorphism realizing `φ̄`. Then `g_*⁻¹ ∘ φ`, composed with an inner automorphism of `π₁(M)`,
  induces the identity on `π₁ᵒʳᵇ(Q_M)`. If it inverts `t`, it carries the invariants of `M` to those
  of `M` read with the fibre orientations reversed (previous item), and the same form of the
  classification, over the identity of `Q_M`, gives a fibre-preserving homeomorphism of `M` covering
  the identity of `Q_M` and reversing every fibre, as the reflection `(θ, x) ↦ (θ̄, x)` of
  `S¹ × Σ₂` does; compose `g` with it. Then `g_*⁻¹ ∘ φ` has the form `x ↦ x t^{χ(x)}` up to
  inner automorphisms, where `χ` is a crossed homomorphism with `χ(cᵢ) = 0` (the relations
  `xᵢ^{mᵢ} = t^{kᵢ}` are preserved), hence a class in `H¹(|Q_M|; ℤ_w)` with coefficients twisted by
  the action on `K`. Such classes are dual to two-sided curves, and the twist in the fibre direction
  along the vertical torus over a two-sided curve `c` multiplies each loop crossing `c` by `t^{±1}`;
  composing `g` with these twists gives `g'` with `g'_* = φ` up to inner automorphisms. `N` is
  irreducible (GeometricTopology §8.4, the irreducibility bullet, the three reducible spaces being
  covered by `S² × ℝ`) and aspherical (§2.2), so `f` and `g'` are homotopic. For Theorem 3.8 apply
  this to the identity of `M` with two fibrations.

**Checks.**
- `T³ = ℝ³/ℤ³` has fibrations by circles in every primitive direction `±v` of `ℤ³`, all isomorphic,
  the linear homeomorphisms given by `GL₃(ℤ)` permuting them transitively; they are pairwise
  non-isotopic, since a homeomorphism isotopic to the identity acts trivially on `π₁(T³) = ℤ³` and
  so keeps the fibre class `±v`.
- `K̃` has two non-isomorphic fibrations (§3.4); it is an `I`-bundle over the Klein bottle, and its
  bases `D²(2, 2)` and the Möbius band are among the excluded bases of the bounded route.
- The Heisenberg nilmanifold is covered by no `T³` and has `e ≠ 0` over `T²`: by the computation in
  §2.2 its fibre subgroup is its centre, and its fibration is unique.

*Needs:* §§1.5–1.7, 2.2, 2.3, 3.1; GeometricTopology §1.7.2, §8.1, §8.4 (the irreducibility,
essential-surface, classification and uniqueness bullets); GraphManifolds §2.7; TeichmullerGeometry
§5.2;
Tau Ceti `TauCeti.IsAspherical`; Mathlib `MonoidHom`, `ContinuousMap.Homotopic`.

### Examples

The Hopf and weighted Hopf fibrations of `S³`; `Σ_g × S¹` and unit tangent bundles; the trefoil
exterior.

### Dependencies

Layer 1; §3.1; GeometricTopology §§1.7.2, 8.1, 8.4; GraphManifolds §§2.1–2.2, 2.7;
TeichmullerGeometry §5.2.

## Layer 3: surfaces, sufficiently large spaces and `I`-bundles

### 3.1 Horizontal surfaces and the Euler characteristic formula

Prove: a horizontal surface `S` in a compact Seifert fibred `M` meeting each regular fibre in `n`
points satisfies `χ(S) = n · χ°(Q)`, the restriction of the projection being an orbifold cover of
degree `n` (§1.2; Hatcher [Hat], p. 39, the formula `χ(B) − χ(S)/n = Σ(1 − 1/βᵢ)`); every
two-sided horizontal surface in an irreducible `M` is essential (Hatcher, Proposition 1.14); a
two-sided vertical torus or annulus is essential except in Hatcher's cases (a) and (b) of
Proposition 1.14. Prove Calegari–Freedman–Walker's Lemma 4.12 (Hatcher, Proposition 2.2): if
`∂M ≠ ∅` horizontal surfaces exist, and if `∂M = ∅` and `M` is orientable they exist exactly when
`e(M) = 0`. Route for `∂M ≠ ∅`: let `n` be divisible by every multiplicity. Removing fibred
neighbourhoods of the exceptional fibres leaves a circle bundle over a surface with nonempty
boundary, which has a section `s` (GraphManifolds §2.3; for nonorientable `M` the same argument
over a spine of the base). In fibre coordinates that put `s` at angle `0` and change at most by
reversing the circle, the points at angles `2πk/n`, `k = 0, …, n − 1`, form a horizontal surface
meeting every fibre `n` times: reversing the circle preserves this set of angles. In the fibred
solid torus around a fibre of multiplicity `qᵢ`, `n/qᵢ` disjoint meridian discs also meet every
regular fibre `n` times; an isotopy through
horizontal surfaces matches them with the first surface on the vertical annulus where the two
pieces meet (Hatcher, Proposition 2.2(a), proves the statement in this way). For the closed case,
GraphManifolds §2.8 (horizontal surfaces exist exactly when `e = 0`).

**Checks.**
- `S²(2, 3, 6)` with `e = 0` (Hatcher's `M₅`): a horizontal surface has `χ = n · 0 = 0`, a torus.
- In `V(p, q)` a meridian disc is horizontal and meets each regular fibre `q` times:
  `1 = q · χ°(D²(q)) = q · (1/q)`.

*Needs:* §§1.2, 2.1; GraphManifolds §§2.3, 2.8; GeometricTopology §8.4 (the base and
essential-surface bullets).

### 3.2 Sufficiently large Seifert fibred spaces

Prove: a compact orientable irreducible Seifert fibred `M` with `∂M ≠ ∅` is sufficiently large
(Conventions) and, unless it is a solid torus, contains an essential surface other than a disc: a
vertical annulus over an arc of the base that cuts off no disc without cone points (§3.1,
Proposition 1.14), and such an arc exists unless the base is a disc with at most one cone point; a
closed orientable irreducible Seifert fibred `M` is sufficiently large exactly when `e(M) = 0` and
`π₁(M)` is infinite, or its base is not `S²` with at most three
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
- The Brieskorn sphere `Σ(2, 3, 7)` (§4.2) has infinite `π₁`, base `S²(2, 3, 7)` and `e ≠ 0`; it is
  not sufficiently large.

*Needs:* §3.1; GeometricTopology §8.3, §8.4 (the essential-surface bullet); Tau Ceti
`TauCeti.IsPossiblyNonorientableHakenThreeManifold`,
`TauCeti.IsHakenSurfaceEmbedding`.

### 3.3 `I`-bundles over surfaces

Define `I`-bundles (Conventions). Prove: `I`-bundles over `F` up to isomorphism correspond to
`H¹(F; ℤ/2)` (their orientation character); the total space is orientable exactly when that
character is the orientation character of `F`, so every compact surface carries exactly one
orientable `I`-bundle, `F × I` or `F ×~ I`; `∂ₕN → F` is the corresponding double cover;
`p_* : π₁(N) → π₁(F)` is an isomorphism; `∂ₕN` is incompressible in `N` unless `F` is a disc, a
sphere or `P²`, because `π₁(∂ₕN) → π₁(N)` is the inclusion of an index-two or index-one subgroup
(Hatcher, proof of Proposition 1.14); `N` is the mapping cylinder of `∂ₕN → F`. Prove that the
orientable `I`-bundles over the annulus, the Möbius band, the torus and the Klein bottle are Seifert
fibred: the solid torus `A × I`, the solid torus `Mb ×~ I` with the fibration `M(0, 1; 1/2)`,
`T² × I` and `K̃` (Hatcher, Lemma 1.16 and its proof).

**Checks.**
- `P² ×~ I` is `ℝP³` minus a ball, with `∂ₕ = S²`; a sphere is not an incompressible surface in the
  sense of GeometricTopology §8.3, which is why `F = P²` is excluded.
- The solid torus as `Mb ×~ I` meets its boundary annulus `p⁻¹(∂Mb)` in a curve of degree `2` around
  the core, Calegari–Freedman–Walker's degree-`2` solid torus of the second kind (their Convention
  4.14), fibred over `D²(2)`.

*Needs:* GeometricTopology §§1.7, 8.1, 8.4 (the base bullet); §3.1; Mathlib `Trivialization`,
`IsCoveringMap`.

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

*Needs:* §§3.1, 3.3, 2.4; GeometricTopology §8.4 (the classification bullet, and the uniqueness
bullet for bounded spaces only, which Hatcher's Theorem 2.3 proves); GraphManifolds §§1.1, 1.3;
GeometricTopology §1.7.2 (`Mod(T²) ≅ GL₂(ℤ)`).

### Examples

`T² × I`, `K̃`, `M(−2, 0; )`, the solid torus as `A × I` and as `Mb ×~ I`; the Poincaré sphere and
`Σ(2, 3, 7)` as small Seifert spaces.

### Dependencies

Layers 1–2; GeometricTopology §§1.7, 1.7.2, 8.1, 8.3, 8.4; GraphManifolds §§1.1, 1.3, 2.3, 2.8.

## Layer 4: geometric structures

### 4.1 Transverse geometric structures

A *transverse geometric structure* on a Seifert fibration with good base `Q` is a presentation
`Q ≅ X/Γ` of §1.6 (with `X` the sphere, Euclidean plane or hyperbolic plane, and geodesic boundary
when `∂Q ≠ ∅` and `χ° < 0`); pulled back to `M` it is a transversely `(Isom X, X)` structure on the
foliation by fibres (Thurston [Thu], §4.8; Scott, §4). Prove: every Seifert fibration with good
base carries one, of the type of the sign of `χ°(Q)`; it is unique up to isotopy and scaling when
`Q` is closed and either `χ° > 0` or `Q` is `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`; the
Euclidean ones of `T²` and of `S²(2, 2, 2, 2)`, up to isotopy and scaling, form a copy of `ℍ²` (the
shape of the translation lattice), and those of `K` and of `P²(2, 2)`, whose lattice is
rectangular, an open half-line (the ratio of its sides); the hyperbolic ones of a fixed `Q` form
the Teichmüller space of the orbifold; a fibre-preserving homeomorphism carries transverse
structures to transverse structures; for a horizontal surface `S` meeting each fibre `n` times,
the structure pulls back to a geometric structure on `S` of area `n` times that of `Q` (§3.1,
Gauss–Bonnet §1.6).

*Needs:* §§1.6, 2.1, 3.1.

### 4.2 Seifert fibred homology spheres

For pairwise coprime integers `a₁, …, aₙ ≥ 2`, `n ≥ 3`, define `Σ(a₁, …, aₙ)` as the Seifert fibred
space over `S²(a₁, …, aₙ)` with `e = −1/(a₁ ⋯ aₙ)`, oriented as in GraphManifolds Convention 6.
Prove: it exists and is unique up to orientation-preserving fibre-preserving homeomorphism; it is
an integral homology sphere, and every Seifert fibred integral homology sphere is `S³` or one of
these up to orientation, by `|H₁(M; ℤ)| = |e(M)| ∏ αᵢ` (GraphManifolds §2.7); its geometry is `S³`
for `(2, 3, 5)` only and `SL₂~` otherwise, by GeometricTopology §8.6's comparison, `χ°` being
positive only for `(2, 3, 5)` and `e` never zero. The identification with the link of
`x₁^{a₁} + ⋯ + xₙ^{aₙ}` (Brieskorn) is not part of this roadmap.

**Checks.**
- `Σ(2, 3, 5)` is the Poincaré homology sphere: `χ° = 1/30 > 0`, so spherical, with `π₁` of order
  `120` (GraphManifolds §2.6's Check computes its invariants).
- `|H₁| = (1/(2 · 3 · 7)) · 2 · 3 · 7 = 1` for `Σ(2, 3, 7)`.

*Needs:* §2.1; GraphManifolds §§2.6–2.7; GeometricTopology §8.6 (the comparison of closed
Seifert fibred spaces with the six geometries).

### Examples

Transverse hyperbolic structures on `Σ₂ × S¹` and on the unit tangent bundle `T¹Σ₂`; the
Brieskorn spheres `Σ(2, 3, 5)` and `Σ(2, 3, 7)`.

### Dependencies

Layers 1–3; GraphManifolds §§2.6–2.7; GeometricTopology §8.6.

## Layer 5: mapping class groups

### 5.1 Fibre-preserving homeomorphisms

For a compact Seifert fibred `M` over `Q`, prove: a fibre-preserving homeomorphism induces an
orbifold homeomorphism of `Q` and a sign recording whether it preserves the fibre orientation
(when the fibres are coherently orientable); for `M` oriented, an orientation-preserving
fibre-preserving homeomorphism either preserves the orientations of base and fibre or reverses
both (when both are orientable). A class in the kernel of the map from fibre-preserving mapping
classes to orbifold mapping classes of `Q` is represented by a homeomorphism covering the identity
of `Q`, which carries every fibre to itself with one and the same degree `±1`. This sign is
constant along isotopies through homeomorphisms covering the identity of `Q`. It is defined on the
kernel, and is a homomorphism there, when the fibres are coherently orientable (it records whether
the fibre orientation is preserved) or when `M` is orientable (in a product chart a homeomorphism
covering the identity of `Q` preserves the orientation of `M` exactly when it has degree `+1` on
the fibres, so the sign is the orientation character of `M`). For nonorientable `M` whose fibres are
not coherently orientable it need not be defined on the kernel: for `K × S¹` over `T²` it is not
(Checks). When the fibres are coherently
orientable, prove that the kernel of the sign, the classes preserving the fibre orientation, is
generated by *vertical twists*: twists along vertical tori over two-sided curves of `Q` and along
vertical annuli over properly embedded arcs of `Q`, the latter being the arcs of Dehn twists (ADTs)
of Calegari–Freedman–Walker §6.3, which twist positively at one end of the annulus and negatively at
the other. The whole kernel is then generated by the vertical twists and any one class of degree
`−1`, when there is one.

**Checks.**
- For `M = S¹ × Σ₂` the reflection `(θ, x) ↦ (θ̄, x)` covers the identity of `Σ₂` and sends the
  fibre class `h` to `−h` in `H₁(M; ℤ)`, while every vertical twist acts on `H₁(M; ℤ)` by
  `x ↦ x + (x · c) h` and fixes `h`: it lies in the kernel but not in the subgroup generated by
  vertical twists, so the sign cannot be dropped.
- For `M = K × S¹` over `T²`, with `K = [0, 1] × S¹ / (0, θ) ∼ (1, −θ)` and fibres
  `{t} × S¹ × {b}` (not coherently orientable), the fibre-preserving homeomorphisms
  `Φ_s(t, θ, b) = (t + s, θ, b)` join the identity to `Φ_1(t, θ, b) = (t, −θ, b)`, which covers the
  identity of `T²` with degree `−1` on every fibre: the trivial class of the kernel has
  representatives of both signs.

*Needs:* §2.1; GraphManifolds §§2.1, 2.4; GeometricTopology §1.7.2.

### 5.2 The big centre theorem

Prove: let `M` be a compact orientable sufficiently large Seifert fibred space that is not
`S¹ × D²`, `T² × I` or `K̃`, and that is either not covered by `T³` or has base `S²(3, 3, 3)`,
`S²(2, 4, 4)` or `S²(2, 3, 6)`. Then for every Seifert fibration of `M`, every homeomorphism of `M`
is isotopic to a fibre-preserving homeomorphism, and if it preserves the orientation of `M` the
fibre-preserving one preserves or reverses both the base and fibre orientations (when these are
orientable). This is Calegari–Freedman–Walker's Theorem 4.17 with its hypothesis corrected. Among
closed manifolds the hypothesis excludes exactly `T³`, the torus bundle `M(−2, 0; )` with monodromy
`−I` and the Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`, and for each of these the conclusion
fails for some fibration (Checks); `K̃` is treated in §5.3.

Route, `∂M ≠ ∅`: §2.4's bounded route gives the isotopy directly (`M` is not on the list of §2.4,
the bounded spaces there being `S¹ × D²` and the `I`-bundles `T² × I` and `K̃`). Route, `M` closed:
by Scott's Theorem 3.9 (§2.4) the homeomorphism is homotopic to a fibre-preserving one; for the
three Euclidean bases §2.4 applies because the fibre subgroup is the centre of `π₁(M)` (`M` is the
torus bundle with monodromy of order `n = 3`, `4` or `6`, SurfaceBundlesAndMappingClassGroupsOfSpheres
§4.4, and the centre of `ℤ² ⋊_A ℤ` is generated by the `n`-th power of the stable letter, the fibre
class), hence characteristic. Waldhausen's isotopy theorem for closed Haken manifolds (§5.6)
upgrades homotopy to isotopy, `M` being
Haken (§3.2). The orientation clause is §5.1.

**Checks.**
- `T³` (excluded): the linear homeomorphism of `ℝ³/ℤ³` given by `A ∈ GL₃(ℤ)` acts on
  `π₁(T³) = ℤ³` by `A`, while a homeomorphism preserving the fibration by circles in the primitive
  direction `v` keeps the fibre class `±v`; so when `Av ≠ ±v` it is not homotopic to a
  fibre-preserving homeomorphism.
- `M(−2, 0; ) = K̃ ∪ K̃` (excluded): for its fibration over the Klein bottle the fibre subgroup is not
  characteristic, while for its fibration over `S²(2, 2, 2, 2)` the fibre class generates the
  centre `⟨t²⟩` of `ℤ² ⋊_{−I} ℤ` and the conclusion holds; the hypothesis is about all fibrations.
- The Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`, over `P²(2, 2)` (excluded): it is sufficiently
  large (the vertical torus over the curve splitting `P²(2, 2)` into `D²(2, 2)` and a Möbius band
  bounds a copy of `K̃` on each side). With `π₁` generated by the screw motions
  `α(x, y, z) = (x + 1/2, 1/2 − y, −z)`, `β(x, y, z) = (−x, y + 1/2, 1/2 − z)`,
  `γ(x, y, z) = (1/2 − x, −y, z + 1/2)`, the coordinate permutation `σ(x, y, z) = (y, z, x)` satisfies
  `σασ⁻¹ = γ` and `σβσ⁻¹ = α`, so it induces a homeomorphism of order `3` carrying the fibre
  subgroup `⟨α²⟩` to `⟨γ²⟩`; it is not homotopic to a fibre-preserving map. The exception list of
  Calegari–Freedman–Walker's Theorem 4.17 omits this manifold. It arises among the closed gluings
  that their exception list is meant to cover: gluing two copies of `K̃` by a map carrying the
  boundary fibre of the fibration over `D²(2, 2)` to that of the fibration over the Möbius band,
  with Euler number `0`, gives it, fibred over `P²(2, 2)` (the splitting curve above), as
  PositivityOfUniversalPairings §8.3 uses.

*Needs:* §§2.4, 3.2, 5.1, 5.6; SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4; Tau Ceti
`TauCeti.Isotopic`.

### 5.3 The boundary action of a bounded piece

Let `X` be a compact oriented Seifert fibred space with incompressible boundary tori
`T₁, …, T_q`, `q ≥ 1`, other than `T² × I`, with a fixed fibration: the unique one up to isotopy
(§2.4) unless `X = K̃`, and for `K̃` the one over `D²(2, 2)`, following Calegari–Freedman–Walker's
convention in §6.4. The base `Q` may be orientable or not. Orient the fibre on each `T_j` (when `Q`
is orientable, coherently, by a global orientation of the fibres); the fibre twist `τ_j = τ_{T_j}`
does not depend on these choices. Consider `ρ : π₀ Homeo⁺(X) → π₀ Homeo(∂X)`. Prove:

- every homeomorphism of `X` is isotopic to a fibre-preserving one: §5.2 for `X ≠ K̃`; for `K̃`, the
  vertical annulus `A` over the arc separating the two cone points of `D²(2, 2)` is the unique
  separating essential annulus up to isotopy, since an essential annulus is vertical or horizontal
  (GeometricTopology §8.4, the essential-surface bullet), the vertical ones lie over the unique
  essential arc of `D²(2, 2)`, and a horizontal two-sided surface meets a regular fibre
  algebraically `n ≠ 0` times and so does not separate; a homeomorphism therefore carries `A` to an
  annulus isotopic to `A`, and §2.4's bounded route applies with this single arc;
- every element of the image permutes the fibre slopes `h_{T_j}`; the map from the image to
  `P̃ = S_q × {±1}` when `Q` is orientable (the permutation of the boundary tori and the common sign
  on the coherently oriented fibres), respectively to the signed permutation group
  `P̃ = {±1}^q ⋊ S_q` when `Q` is nonorientable (a sign for each torus), is onto, with kernel the
  *twist group* below; so the image is an extension of `P̃` by the twist group
  (Calegari–Freedman–Walker §6.3). Surjectivity: every permutation of the boundary circles of `Q` is
  induced by a homeomorphism of `Q` fixing the cone points, which lifts over the circle bundle part
  and extends over the fibred solid tori after twists along vertical annuli reaching the boundary;
  for orientable `Q`, complex conjugation in both factors of every model `V(p, q)` reverses base and
  fibre together and preserves the local invariants; for nonorientable `Q`, pushing the `j`-th
  boundary circle once around a one-sided curve reverses the fibre on `T_j` alone;
- the twist group, the image of homeomorphisms covering the identity of `Q` and preserving every
  fibre orientation, is `{(τ_j^{n_j})_j : Σⱼ nⱼ = 0}`, generated by the boundary restrictions of the
  ADTs over arcs joining consecutive boundary circles of `Q` (trivial when `q = 1`).

Route: the first bullet reduces to fibre-preserving homeomorphisms; covering the identity of `Q`
they act on each `T_j` by a fibre twist (§5.1). An ADT over an arc from `T_j` to `T_k` restricts to
`τ_j τ_k⁻¹`: in coordinates `(θ, s, t)` near the annulus, with `θ` along the fibre and `s` across the
annulus, the twist is `(θ, s, t) ↦ (θ + 2πφ(t), s, t)` and the outward normals at the two ends are
`−∂_s` and `+∂_s` (Hatcher [Hat], proof of Proposition 2.1). For orientable `Q`, the relative Euler
number `e(X; σ)` is preserved by a fibre-preserving homeomorphism carrying sections to sections and
changes by `Σ nⱼ` when the sections change by `nⱼ` (GraphManifolds §2.4), so `Σ nⱼ = 0`. For
nonorientable `Q`, pass to the double cover `X̂ → X` induced by the orientation double cover of `Q`
(§2.3), whose base is orientable and in which each `T_j` has two preimages: a homeomorphism of `X`
covering the identity of `Q` lifts to one of `X̂` covering the identity of its base, acting by
`τ^{n_j}` on both preimages, so `2 Σ nⱼ = 0`.

**Checks.**
- For `X = F × S¹` with `F` a pair of pants, the twist group is `{(n₁, n₂, n₃) ∈ ℤ³ : Σ = 0} ≅ ℤ²`
  and `P̃ = S₃ × {±1}`.
- A single twist `τ_{T₁}` alone, `(1, 0, 0)`, is not in the image: it would change
  `e(X; σ)` by `1`.
- For `K̃` over `D²(2, 2)`, `q = 1`: the twist group is trivial and `P̃ = S₁ × {±1}`, so the image
  is `{±1}`, of order `2`, not the infinite group of classes of the boundary torus that preserve the
  fibre slope up to sign.

*Needs:* §§2.3, 2.4, 5.1–5.2; GeometricTopology §8.4 (the essential-surface bullet); GraphManifolds
§§1.1, 2.4, 2.6.

### 5.4 Fibre slips

For `X` as in §5.3 sitting in a closed oriented 3-manifold `P` with `∂X` glued to the rest of `P`,
a *fibre slip* at `X` regluing `P` along `∂X` by `∏_C τ_C^{n_C}`, `C` running over the boundary
tori of `X` (Calegari–Freedman–Walker, Definitions 6.14–6.15; when two boundary tori of `X` are
glued to each other the slips on the two sides are independent). Prove:

- *Local form (Remark 6.17).* Two fibre slips `(n_C)` and `(n'_C)` give manifolds homeomorphic by a
  homeomorphism equal to the identity outside `X` and preserving `X` exactly when
  `Σ_C n_C = Σ_C n'_C`, so the fibre slips at `X` up to such homeomorphisms form a `ℤ`-torsor; for
  orientable base the integer is the change in the relative Euler number `e(X; σ)` for sections `σ`
  fixed outside `X`.
- *Global form (Lemma 6.16).* Let `P` be closed and oriented, cut along disjoint incompressible
  tori into pieces each of which is either a Seifert piece `Xᵢ` as in §5.3, with its fixed
  fibration, or a finite-volume hyperbolic piece `Y`, such that along every torus between two
  Seifert pieces (possibly the same piece) the two fibre slopes differ. Then a fibre slip
  homeomorphism, a homeomorphism `P_n → P_{n'}` between two fibre-slip regluings that preserves
  every piece and covers the identity of every base `Qᵢ`, exists exactly when `tᵢ(n) = tᵢ(n')` for
  every `i`, where `tᵢ(n) = Σ_{C ⊂ ∂Xᵢ} n_C`; so it is determined by one integer for each `Xᵢ`.
- *JSJ decompositions.* Assuming `TauCeti.GeometrizationConjecture`, the hypotheses hold for the
  JSJ decomposition of a closed orientable irreducible `P` (GeometricTopology §8.5) whose Seifert
  pieces are not `T² × I`: geometrization makes the non-Seifert pieces hyperbolic, and if two Seifert
  pieces met with matching fibres, or a piece met itself so, the union would be Seifert fibred and
  the torus redundant, contradicting minimality; for a `K̃` piece this applies to both of its
  fibrations, so the neighbouring fibre differs from both boundary fibre slopes of `K̃`.

Route for the global form: "if" is the local form, piece by piece. "Only if": after isotopy (§5.3)
the homeomorphism restricted to `Xᵢ` is fibre-preserving, covers the identity, and acts on each
`C ⊂ ∂Xᵢ` by `τ_C^{a_C}` with `Σ_C a_C = 0` (§5.3, applied to the homeomorphism of `Xᵢ` read through
the two gluings). On the other side of `C` it acts by `τ_C^{n'_C − n_C + a_C}`. If that side is a
Seifert piece with fibre slope `f' ≠ ±f`, it acts there by a power of `τ_{f'}`, and
`τ_f^x = τ_{f'}^y` in `GL₂(ℤ)` forces `x = y = 0`, as `τ_f^x` with `x ≠ 0` fixes exactly the line of
`f`. If that side is a hyperbolic piece `Y`, every homeomorphism of `Y` restricts on each cusp torus
to a mapping class of finite order: it is homotopic to an isometry (the finite-volume Mostow–Prasad
theorem, GeometricTopology §7.3), the isometry group is finite (GeometricTopology §7.3), and the
normalizer of a cusp subgroup is the cusp subgroup itself, so the two restrictions agree on
`π₁(C)` and are isotopic on `C` (GeometricTopology §1.7.2); a power `τ^x` has finite order only for
`x = 0`. Either way `n'_C − n_C = −a_C`, and summing over `C ⊂ ∂Xᵢ` gives `tᵢ(n') = tᵢ(n)`.

**Checks.**
- Two trefoil exteriors glued with fibres transverse (GeometricTopology §8.5's Check): each piece
  has base `D²(2, 3)`, `q = 1`, so the twist group is trivial, `tᵢ = n_C`, and fibre slips at the
  two pieces give `ℤ²` worth of regluings, none related by a fibre slip homeomorphism.
- `T² × I` is excluded: in the Anosov torus bundle (GeometricTopology §8.5's Check) the single JSJ
  piece is `T² × (0, 1)`, which has many fibrations, and the statement does not apply.

*Needs:* §5.3; GraphManifolds §§1.3, 2.4–2.5; GeometricTopology §1.7.2, §7.3, §8.5, §8.6 (the
statement of `TauCeti.GeometrizationConjecture`).

### 5.5 Canonical base curves and the gluing number

Let `X` be as in §5.3 with orientable base and `q` boundary tori, fibres coherently oriented, and
`f_j ∈ H₁(T_j; ℤ)` the fibre classes. The pairing `b ↦ ⟨b, f⟩` of `H₂(X, ∂X; ℤ)` with the class of a
regular fibre in `H₁(X; ℤ)` (Lefschetz duality) equals `∂_j b · f_j` for every `j` (push the fibre to
`T_j`); its image is `L ℤ` with `L > 0`, the fibre having infinite order in `H₁(X; ℚ)` when `Q` is
orientable and `∂Q ≠ ∅` (GraphManifolds §2.7). Call `b` *admissible* if `⟨b, f⟩ = L`. Admissible
classes form a torsor under `ker⟨·, f⟩`, and for `b₀` in the kernel, `∂_j b₀ = m_j f_j` with `m_j ∈ ℤ`
and `Σⱼ m_j = 0` (`∂b₀` dies in `H₁(X; ℚ)`, where all `f_j` have the same nonzero image). A *marking*
of `T_j` is a positive semidefinite quadratic form `Φ_j` on `H₁(T_j; ℝ)` with `Φ_j(f_j) > 0`:
Calegari–Freedman–Walker use `Φ(x) = (x · f')²` for the fibre `f'` of an adjacent Seifert piece, and
`Φ(x) = length²(x)/area` for the flat structure of a cusp of an adjacent hyperbolic piece. For an
admissible `b`, define `ν_j ∈ ½ℤ` as minus the mean of the integers `k` minimizing
`k ↦ Φ_j(∂_j b + k f_j)` (one or two consecutive integers, the function being a strictly convex
quadratic), and the *gluing number* `gn(X, Φ) = Σⱼ νⱼ ∈ ½ℤ`. For nonorientable `Q`, every `f_j` dies in
`H₁(X; ℚ)` and `L = 0`; define `gn(X, Φ) = ½ gn(X̂, Φ̂) ∈ ℤ[1/2]`, with `X̂ → X` the double cover of §5.3
and `Φ̂` the pulled-back markings on the two preimages of each `T_j`. Prove:

- `gn` does not depend on the admissible `b` (adding `b₀` shifts `ν_j` by `m_j`, and `Σ m_j = 0`) or
  on the coherent orientation of the fibres (replacing `f, b` by `−f, −b`, and `Φ_j(−x) = Φ_j(x)`);
  for nonorientable `Q` it does not depend on the choices on `X̂`, by the orientable case;
- `gn(X, Φ) = gn(Y, Ψ)` for every orientation-preserving homeomorphism `X → Y` carrying `Φ` to `Ψ`
  (it is isotopic to a fibre-preserving one by §5.3, which carries the fibre class to `±` the fibre
  class, admissible classes to `±` admissible classes, and, for nonorientable bases, lifts to the
  double covers), and `gn(−X, Φ) = −gn(X, Φ)` (reversing the orientation of `X` negates the
  intersection forms on the `T_j`, so `−b` is admissible, and the minimizers change sign); hence if
  an orientation-reversing homeomorphism of `X` carries `Φ` to itself then `gn(X, Φ) = 0`
  (Calegari–Freedman–Walker, Lemma 6.18, in this abstract form);
- for the marking pulled back by a fibre slip `(n_j)`, `Φ'_j = Φ_j ∘ τ_j^{n_j}`,
  `τ_j^{n}(∂_j b + k f_j) = ∂_j b + (k + n L) f_j` up to the sign convention for `τ`, so
  `gn(X, Φ') = gn(X, Φ) − L Σⱼ nⱼ`; for nonorientable `Q` the slip lifts to `(n_j, n_j)` on `X̂` and
  `gn` changes by `−L̂ Σⱼ nⱼ`, `L̂` being the `L` of `X̂`. So `gn` separates the fibre-slip classes of
  §5.4.

Calegari–Freedman–Walker take instead the primitive class `b_j` on the ray of `∂_j b` and minimize
over `b_j + k f_j`, asserting that adding a preimage of `f_j − f_{j+1}` to `b` leaves
`r_j = b_j · f_j` fixed. That fails when `∂_j b` is not primitive: for a piece over an annulus with
one cone point of order `2`, `L = 2`, an admissible class is a branched double cover of the base
meeting one boundary torus in one curve and the other in two parallel curves, and adding the
vertical annulus joining the two boundary tori replaces `∂₂ b = 2 b₂` by `2 b₂ − f₂`, whose primitive
class meets the fibre twice instead of once. Minimizing over `∂_j b + k f_j` repairs this, and makes
the change under a fibre slip the uniform `−L Σ nⱼ`. Their claim that `r_j ≠ 0` also fails for
nonorientable bases, where `L = 0`, which the double cover repairs.

**Checks.**
- `X = F × S¹`, `F` a pair of pants, with `b` the class of `F`: `L = 1`, `∂_j b` is the `j`-th boundary
  circle; with the markings `Φ_j(x) = (x · f'_j)²` for `f'_j = ∂_j b`, the minimizer is `k = 0` and
  `gn = 0`.
- A marking with `Φ_j(∂_j b + k f_j)` minimized at `k = 0` and `k = 1` gives `ν_j = −1/2`, so `gn` can
  be a proper half-integer; the gluing number of a doubled piece with symmetric markings is `0`.
- `K̃` over `D²(2, 2)`: `L = 2`, an admissible class is the horizontal annulus double covering the
  base, and a fibre slip `τ^n` changes `gn` by `−2n`.

*Needs:* §§2.3, 5.3–5.4; GraphManifolds §§1.1–1.2, 2.7.

### 5.6 Isotopy of homotopic homeomorphisms of closed Haken manifolds

Prove Waldhausen's isotopy theorem in the closed case: let `M` be a closed connected orientable
Haken 3-manifold (GeometricTopology §8.3: irreducible and containing a closed bicollared
incompressible surface with infinite fundamental group,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`). Then two homeomorphisms `f, g : M → M`
that are homotopic are isotopic (`TauCeti.Isotopic`) (Waldhausen [Wal68], §7, applied to
`g⁻¹ ∘ f`, which is homotopic to the identity). Waldhausen's route is an induction along a Haken
hierarchy (GeometricTopology §8.3), ending with Alexander's coning trick on balls; it is written
for PL homeomorphisms, and GeometricTopology §11.2 passes between the topological, PL and smooth
categories in dimension three. This section belongs to GeometricTopologyPartII, Layer 8; §5.2 uses
only the closed case stated here.

*Needs:* GeometricTopology §§8.3 and 11.2; Tau Ceti `TauCeti.Isotopic`,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`; Mathlib `ContinuousMap.Homotopic`.

### Examples

`F × S¹` over a pair of pants; `K̃` over `D²(2, 2)` as a bounded piece and `T² × I` as the excluded
one; `T³`, `M(−2, 0; )` and the Hantzsche–Wendt manifold as the excluded closed ones.

### Dependencies

Layers 2–3; GraphManifolds §§1.1–1.3, 2.1, 2.4–2.7; GeometricTopology §§1.7.2, 7.3, 8.3, 8.4,
8.5, 8.6, 11.2; SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4.

## Layer 6: the Seifert fibre space theorem

### 6.1 The Haken case

Prove Waldhausen's theorem [Wal67b]: a compact connected orientable irreducible 3-manifold `M`
that is Haken (GeometricTopology §8.3), with `π₁(M)` containing an infinite cyclic normal subgroup
`⟨z⟩`, is Seifert fibred (Jaco [Jac], Chapter VI). The route below is proved here, from the cited
sections.

- *Reduction to closed `M`.* If `∂M` is compressible, `M` is a solid torus: otherwise a
  compressing disc (GeometricTopology §8.1) splits `π₁(M)` as a free product of two nontrivial
  torsion-free groups, and such a free product has no infinite cyclic normal subgroup (on its
  Bass–Serre tree, FreeGroupsAndLimitGroups §§4.7, 4.9, `z` would fix the whole tree, whose edge
  groups are trivial, or translate along an invariant line, which needs factors of order `2`). If
  `∂M` is incompressible, `M` is aspherical (GeometricTopology §8.1) and triangulable
  (GeometricTopology §11.2), and it collapses onto a `2`-dimensional subcomplex (derived here:
  remove the `3`-simplices one at a time, each through a free `2`-face, which exists while
  `3`-simplices remain because `M` is connected with nonempty boundary). So `π₁(M)` has geometric,
  hence cohomological, dimension at most `2` (FinitenessAndDualityOfGroups §5.2). A boundary
  component `S` is not a sphere, `M` being irreducible and not a ball; a subgroup `L` of index at
  most two in `π₁(S)` centralizes `z`. If `⟨z⟩ ∩ L = 1`, then `⟨z⟩ × L` is the fundamental group
  of the closed aspherical `S¹ × S'`, `S'` the cover of `S` with group `L`, so it has
  cohomological dimension `3` (FinitenessAndDualityOfGroups §§6.2 and 6.6) and is not a subgroup
  of `π₁(M)` (FinitenessAndDualityOfGroups §2.3). So some `zᵏ ≠ 1` lies in `L` and is central
  there, and `S` is a torus. Take `k` common to all boundary tori. The double `DM` along `∂M` is
  closed, irreducible (innermost discs, GeometricTopology §8.1) and Haken, and `⟨zᵏ⟩`, which lies
  in every boundary torus subgroup, is normal in `π₁(DM)` (GraphsOfSpaces §6.2). Once `DM` is
  Seifert fibred, the incompressible tori `∂M` are vertical or horizontal in it (GeometricTopology
  §8.4, the essential-surface bullet); cutting along vertical tori leaves Seifert fibred pieces,
  and a horizontal torus cuts `DM` into `I`-bundles over the torus or the Klein bottle
  (GraphManifolds §2.8), orientable as `DM` is, which are Seifert fibred (§3.3).
- *A surface relative to `⟨z⟩`.* Let `M` be closed and `F ⊂ M` a closed two-sided incompressible
  surface of positive genus. `π₁(M)` acts on the Bass–Serre tree dual to `F` (GraphsOfSpaces §6.2;
  FreeGroupsAndLimitGroups §§4.7, 4.9), and the fixed subtree or the axis of `z` is invariant, `⟨z⟩`
  being normal. If `z` fixes a vertex, it fixes the whole tree, so a power `zᵏ ≠ 1` lies in a
  conjugate of `π₁(F)` and generates a normal subgroup there, and `F` is a torus (§2.2: the orbifold
  group of a compact orbifold with `χ° < 0` has no nontrivial normal cyclic subgroup). Otherwise the
  tree is the axis of `z`, `π₁(F)` is normal in `π₁(M)` with quotient `ℤ` or `ℤ/2 ∗ ℤ/2`, and `z`, a
  translation of the axis, centralizes `π₁(F)`. So the monodromy of the bundle, or the two
  involutions of the semi-bundle, generate a finite subgroup of `Out(π₁(F))`. If `F` has genus at
  least two, `Out(π₁(F)) ≅ Mod±(F)` (TeichmullerGeometry §5.4), Nielsen realization
  (TeichmullerGeometry §8.2) realizes that subgroup by periodic diffeomorphisms of `F`, and the
  realizing involutions are free: a fixed point would give an element of order two in `π₁(M)`, which
  is torsion free, `M` being closed and aspherical (GeometricTopology §8.1;
  FinitenessAndDualityOfGroups §§2.7 and 6.6). The corresponding mapping torus or semi-bundle is
  Seifert fibred by the orbits, and it has the same fundamental group, because `π₁(F)` has trivial
  centre, so that an extension of `ℤ` or `ℤ/2 ∗ ℤ/2` by `π₁(F)` is determined by its outer action.
  Waldhausen's theorem (GeometricTopology §8.3) makes `M` homeomorphic to it. If `F` is a torus and
  the quotient is `ℤ`, `π₁(M) ≅ ℤ² ⋊_A ℤ` with `A ∈ GL₂(ℤ)` of finite order, and `M` is
  homeomorphic, by Waldhausen's theorem, to the mapping torus of the linear map `A`, which is
  Seifert fibred by the orbits. If `F` is a torus and the quotient is `ℤ/2 ∗ ℤ/2`, `F` separates `M`
  and `π₁(M) = A₁ ∗_{ℤ²} A₂`, each `Aᵢ` torsion free and containing `ℤ² = π₁(F)` with index two. No
  `Aᵢ` is abelian, as half lives, half dies for its side of `F` (GraphManifolds §1.2) leaves
  `H₁(F; ℚ) → H₁(Aᵢ; ℚ)` with image of dimension one, and an involution acting by `−I` or by the
  swap `[[0, 1], [1, 0]]` gives a split extension, which has torsion; so `Aᵢ` is the Klein bottle
  group `π₁(K̃)`, its involution acting by a reflection with a basis of eigenvectors, the two fibre
  slopes of `K̃` (§3.4). In such a basis write the two actions as `α = diag(1, −1)` and
  `β = [[p, q], [r, −p]]`. Then `αβ = [[p, q], [−r, p]]` has finite order and even trace `2p`, so it
  is `±I` or has order `4`; order `4` forces `p = 0` and `β = ±[[0, 1], [1, 0]]`, whose eigenvectors
  span a sublattice of index `2`, not all of `ℤ²`. So `β = ±α`, the two copies of `K̃` glued along
  their boundary tori so as to realize `π₁(M)` (GeometricTopology §1.7.2; GraphsOfSpaces §6.2) have
  matching fibre slopes, their fibrations glue to a Seifert fibration of the union
  (GraphManifolds §2.5), and Waldhausen's theorem makes `M` homeomorphic to that union.
- *Assembly along the JSJ tori.* For closed `M`, let `π₁(M)` act on the tree dual to its JSJ tori
  (GeometricTopology §8.5). If `z` translates along an axis, the tree is that line, there is one
  JSJ torus, and the previous item applies to it. Otherwise `z` fixes the tree and lies in every
  boundary torus subgroup of every piece. An atoroidal piece `P` is then Seifert fibred: an
  essential surface `S ⊂ P` with nonempty boundary (dual to a class of `H₂(P, ∂P)` with nonzero
  boundary, which half lives, half dies provides, GraphManifolds §1.2, and compressed to an
  essential surface as in GeometricTopology §8.3.1) doubles to a closed incompressible surface in
  the double `DP`, where `⟨z⟩` is normal as in the first item, and the
  previous item either makes the double of `S` a torus, so that `S` is an essential annulus and `P`
  is Seifert fibred by Hatcher's Lemma 1.18 [Hat] (a compact orientable irreducible atoroidal
  manifold containing an essential annulus that meets only torus boundary components is Seifert
  fibred; proved here as there), or makes `DP` Seifert fibred, and then `P` as in the first item.
  In every Seifert piece the fibre subgroup contains a power of `z` (§2.2; for `T² × I` and `K̃`
  choose the fibration with that fibre), so the fibrations of adjacent pieces agree along the JSJ
  tori and their union is Seifert fibred; by the minimality of the JSJ family there are no JSJ
  tori. Then `M` is Seifert fibred or atoroidal, and a closed atoroidal Haken `M` contains a closed
  incompressible surface of genus at least two (GeometricTopology §8.3), to which the previous item
  applies, `z` fixing no vertex.

**Checks.**
- The figure-eight knot exterior is Haken with `π₁` having trivial centre and no normal `ℤ`
  (it is hyperbolic, GeometricTopology §7.3): no contradiction.
- `T² × I` has normal `ℤ²` and many fibrations; the theorem asserts existence only.

*Needs:* §§2.2, 3.3, 3.4; GeometricTopology §§1.7.2, 8.1, 8.3, 8.3.1, §8.4 (the essential-surface
bullet), §§8.5, 11.2; GraphManifolds §§1.2, 2.5, 2.8; GraphsOfSpaces §6.2;
FreeGroupsAndLimitGroups §§4.7, 4.9; TeichmullerGeometry §§5.4, 8.2;
FinitenessAndDualityOfGroups §§2.3, 2.7, 5.2, 6.2 and 6.6.

### 6.2 The general case

Prove: a compact connected orientable irreducible 3-manifold `M` with infinite `π₁(M)` containing
an infinite cyclic normal subgroup is Seifert fibred when `∂M ≠ ∅` or `M` is Haken, and, under the
hypothesis `TauCeti.GeometrizationConjecture`, when `M` is closed. Route (proved here, from the
cited sections): if `∂M ≠ ∅`, `M` is not a ball (its
`π₁` is infinite), so `∂M` has no sphere component (irreducibility) and has a component of positive
genus; by Poincaré–Lefschetz duality the image of `H₁(∂M; ℚ) → H₁(M; ℚ)` has half the dimension of
`H₁(∂M; ℚ)` (AlgebraicTopology §6.4), so `H₁(M)` is infinite and `M` is Haken (GeometricTopology
§8.3): §6.1. If `M` is closed and Haken, §6.1. If `M` is closed and not Haken, give it a smooth
structure (GeometricTopology §11.2: topological 3-manifolds are smoothable, uniquely up to
isotopy) and apply the hypothesis `TauCeti.GeometrizationConjecture`, which GeometricTopology §8.6
states and this roadmap does not prove: the geometric torus decomposition has no tori, since an
incompressible torus would make `M` Haken, so `M` is Seifert fibred or hyperbolic of finite volume,
hence closed hyperbolic. A closed hyperbolic `M` has no infinite cyclic normal subgroup
(GeometricTopology §8.6, the bullet on fundamental groups). Historically the non-Haken case is
Scott, Mess, Tukia, Gabai and Casson–Jungreis, through the convergence group theorem; this
roadmap takes geometrization as a hypothesis instead.

**Checks.**
- The Weeks manifold is closed, irreducible, not Haken and hyperbolic; its `π₁` has no infinite
  cyclic normal subgroup, consistent with its not being Seifert fibred.
- Irreducibility is not necessary for the conclusion: `ℝP³ # ℝP³` has `π₁ = ℤ/2 ∗ ℤ/2` with an
  infinite cyclic normal subgroup of index two, and it is Seifert fibred (GeometricTopology §8.4).

*Needs:* §6.1; AlgebraicTopology §6.4; GeometricTopology §§8.3, 8.6 (the statement of
`TauCeti.GeometrizationConjecture` and the bullet on fundamental groups), 11.2; Tau Ceti
`TauCeti.GeometrizationConjecture`, as a hypothesis.

### Dependencies

Layers 2–3; AlgebraicTopology §6.4; GeometricTopology §§1.7.2, 7.3, 8.1, 8.3, 8.3.1, 8.4, 8.5, 8.6,
11.2; GraphManifolds §§1.2, 2.5, 2.8; GraphsOfSpaces §6.2; FreeGroupsAndLimitGroups §§4.7, 4.9;
TeichmullerGeometry §§5.4, 8.2; FinitenessAndDualityOfGroups §§2.3, 2.7, 5.2, 6.2 and 6.6.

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
  a product: `e(M̃) = (d_b / d_f) · 1 ≠ 0` for every cover (§2.3).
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
Seifert case of the virtual Haken theorem for closed aspherical 3-manifolds (Agol [Ago13],
Theorem 9.1).

**Checks.**
- `Σ(2, 3, 7)` has `b₁ = 0` and infinite `π₁`; its cover pulled back from the `PSL(2, 7)` cover of
  `S²(2, 3, 7)` (§1.4) is a circle bundle over the genus-`3` surface, with `b₁ ≥ 6`.
- `ℝP³ # ℝP³` has infinite `π₁` and is covered by `S² × S¹` with `b₁ = 1`, though it is not
  irreducible, so the virtual Haken clause does not apply.

*Needs:* §§2.2, 7.1; GeometricTopology §§1.7, 8.1, 8.3; Mathlib `Abelianization`, `FundamentalGroup`.

### 7.3 Residual finiteness and subgroup separability

Prove Scott's theorem ([Sco78], Theorem 4.1): the fundamental group of every compact Seifert
fibred space is LERF (`IsLERF` in `Suggested.lean`: every finitely generated subgroup is an
intersection of subgroups of finite index, §7.4), and in particular residually finite. If `π₁(M)`
is finite there is nothing to prove. If the base is Euclidean or spherical and `π₁(M)` is
infinite, `π₁(M)` is virtually polycyclic and so LERF (§7.4). Otherwise the base orbifold group has
a torsion-free subgroup of finite index, the fundamental group of a compact orientable surface `F`
with `χ(F) < 0` (§1.7), and §7.1 passes to the corresponding finite-index subgroup `G` of `π₁(M)`, a
central extension `1 → K → G → π₁(F) → 1` with `K = ⟨t⟩ ≅ ℤ`. So `π₁(F)` is a closed orientable
surface group or, when `∂F ≠ ∅`, a free group, and both are LERF and have property (LR), every
finitely generated subgroup being a virtual retract (§7.4); torsion in the base orbifold group
plays no further role. LERF passes back from `G` to `π₁(M)` by §7.4.

- *Finite central quotients.* For `k ≥ 1`, `G/⟨tᵏ⟩` is a central extension of `π₁(F)` by `ℤ/k`. Its
  class in `H²(π₁(F); ℤ/k)` dies on a finite cover `F'` of `F` of degree divisible by `k` (or is zero
  already when `F` has boundary), so `G/⟨tᵏ⟩` has a finite-index subgroup isomorphic to
  `ℤ/k × π₁(F')`. That group is LERF because its finite-index subgroup `π₁(F')` is, and hence
  `G/⟨tᵏ⟩` is LERF (§7.4).
- *Residual finiteness.* An element outside `K` survives in the residually finite `π₁(F)`; `tᵐ` with
  `m ≠ 0` survives in `G/⟨t^{2m}⟩`.
- *A subgroup meeting the fibre.* If `H ∩ K = ⟨tᵏ⟩` with `k ≥ 1`, then `H` contains the normal
  subgroup `⟨tᵏ⟩`, `H/⟨tᵏ⟩` is separable in the LERF group `G/⟨tᵏ⟩`, and `H`, its preimage, is
  separable in `G` (§7.4).
- *A subgroup missing the fibre.* If `H ∩ K = 1`, then `H` maps isomorphically onto `H̄ ≤ π₁(F)`.
  By (LR) for the torsion-free group `π₁(F)` there is a finite-index `Λ ≤ π₁(F)` containing `H̄` and a
  retraction `Λ → H̄` (§7.4). With `G'` the preimage of `Λ`, the composite `G' → Λ → H̄ ≅ H` is a
  retraction of `G'` onto `H`; `G'` is residually finite by the previous bullet, so `H` is separable
  in `G'` and in `G` (§7.4).

**Checks.**
- `π₁(Σ₂ × S¹) = π₁(Σ₂) × ℤ` is LERF, while `F₂ × F₂` is not: the Seifert structure, not the
  product shape, is what makes the argument work.
- The graph manifold groups of Burns–Karrass–Solitar and Niblo–Wise are not LERF, so the statement
  does not extend from Seifert pieces to graph manifolds.

*Needs:* §§1.7, 7.1, 7.4; Mathlib `Group.ResiduallyFinite`.

### 7.4 Separable subgroups of free, surface and virtually polycyclic groups

A subgroup `H` of a group `G` is *separable* when it is an intersection of subgroups of finite
index of `G`, and `G` is *LERF* (`IsLERF` in `Suggested.lean`) when every finitely generated
subgroup is separable (Wilton [Wil07], Definition 1.1); `G` is residually finite (Mathlib
`Group.ResiduallyFinite`) exactly when the trivial subgroup is separable. `H` is a *virtual
retract* of `G` when a subgroup of finite index containing `H` retracts onto it, and `G` has
*property (LR)* when all its finitely generated subgroups are virtual retracts (Wilton [Wil08],
Definition 1.4). Prove:

- *criterion*: `H` is separable exactly when for every `g ∉ H` some homomorphism `f` from `G` to a
  finite group has `f(g) ∉ f(H)` (Wilton [Wil07], Lemma 1.2);
- *preimages*: if `N ⊴ G`, `N ≤ H ≤ G` and `H/N` is separable in `G/N`, then `H` is separable in
  `G`, the preimage of a subgroup of finite index having finite index (derived here);
- *finite index*: if `G₀ ≤ G` has finite index and `H ≤ G`, then `H` is separable in `G` exactly
  when `H ∩ G₀` is separable in `G₀` (Manning–Martínez-Pedroza [MMP], Corollary 2.4); a group with
  a LERF subgroup of finite index is LERF (Wilton [Wil07], Lemma 1.4); and every subgroup of a LERF
  group is LERF, by intersecting the subgroups of finite index with it;
- *retracts*: a retract `H` of a residually finite group `G` is separable. If `ρ : G → H` is a
  retraction and `g ∉ H`, then `g ≠ ρ(g)`, so some homomorphism `f` to a finite group has
  `f(g) ≠ f(ρ(g))`, and `x ↦ (f(x), f(ρ(x)))` maps `H` into the diagonal and `g` off it (derived
  here; the criterion concludes);
- *virtually polycyclic groups are LERF*: polycyclic groups are LERF by Malcev's theorem, as [MMP],
  §1, states it, and the finite-index item passes this to virtually polycyclic groups;
- *free groups*: a free group of finite rank is LERF and has (LR), every finitely generated
  subgroup being a free factor, hence a retract, of a subgroup of finite index (M. Hall; Wilton
  [Wil07], Corollaries 3.3 and 3.4);
- *closed orientable surface groups*: the fundamental group `S_g` of a closed orientable surface
  of genus `g ≥ 2` is LERF and has (LR). Limit groups are LERF and have (LR) (Wilton [Wil08],
  Theorems A and B); `S_2` is a limit group, being finitely generated and fully residually free
  (FreeGroupsAndLimitGroups §§8.1 and 8.4); `S_g` is the kernel of a surjection `S_2 → ℤ/(g − 1)`,
  of index `g − 1` and Euler characteristic `(g − 1)(−2) = 2 − 2g` (FreeGroupsAndLimitGroups §6.4);
  and LERF passes to subgroups (the finite-index item), as does (LR) ([Wil08], the remark after
  Definition 1.4).

This section belongs to ResidualFinitenessAndSubgroupSeparability, Layers 1, 2, 4, 6, 7 and 12.

*Needs:* FreeGroupsAndLimitGroups §§6.4, 8.1 and 8.4; Mathlib `Group.ResiduallyFinite`,
`Subgroup.FiniteIndex`, `Subgroup.FG`.

### Dependencies

Layers 1–2; GraphManifolds §2.7; GeometricTopology §§1.7, 8.1, 8.3; FreeGroupsAndLimitGroups
§§6.4, 8.1 and 8.4.

## Downstream consumers

- PositivityOfUniversalPairings, the positivity of the universal pairing in dimension three
  (Calegari–Freedman–Walker, Theorem A), consumes `χ°` and its multiplicativity (§1.2), Lemma 4.12,
  sufficiently large spaces, `I`-bundles and the two fibrations of `K̃` with their gluings
  (§§3.1–3.4), fibre-preserving homeomorphisms (§5.1), the big centre theorem with its corrected
  hypothesis (§5.2), the boundary action through `P̃` and ADTs (§5.3), Lemma 6.16 in local and
  global form and Remark 6.17 (§5.4), and the gluing number with Lemma 6.18 in abstract form
  (§5.5), and also the signatures (§1.1) and additivity under cutting (§1.3); it supplies the
  markings from its JSJ decomposition.
- VirtualPropertiesOfThreeManifoldGroups, whose headline is the virtual Haken theorem for closed
  aspherical 3-manifolds (Agol [Ago13], Theorem 9.1), states the Seifert case of §7.2 in a section
  of its own and names Layer 7 as its home; it takes no section of this roadmap.
- GeometrizationAndItsConsequences, which proves Hempel's theorem that the fundamental groups of
  compact 3-manifolds are residually finite, consumes geometric structures on good orbifolds
  (§1.6), Layer 2 (base orbifolds, the fibre subgroup and the invariants read off `π₁`), §3.4
  (`K̃` and its fibrations), §6.2 (the Seifert fibre space theorem), §7.1 (virtual circle bundles)
  and §7.3 (residual finiteness and LERF of Seifert groups).
- SuturedManifoldsAndTautFoliations consumes §2.2 (the fibre exact sequence) and §3.2 (vertical
  incompressible tori in closed Seifert fibred spaces) to show that a closed manifold it builds is
  not Seifert fibred.

## Scope and ownership

This roadmap owns: compact 2-orbifolds with cone points (signature, `χ°`, orbifold covers and
multiplicativity, additivity under cutting, orbifold fundamental group and covering correspondence,
good and bad orbifolds, geometric structures, finite manifold covers, comparison with orbifold
groupoids) (Layer 1); the base orbifold of a Seifert fibration, the fibre exact sequence, covers of
Seifert fibred spaces, Scott's Theorem 3.8 for nonorientable spaces and his Theorem 3.9, the
Dehn–Nielsen–Baer theorem for closed cone orbifolds with `χ° ≤ 0` with the equivariant boundary
extension for proper cocompact actions on `ℍ²`, and the recovery of Seifert invariants from `π₁`
(Layer 2); the Euler characteristic formula for horizontal surfaces and Lemma 4.12, sufficiently
large Seifert spaces, `I`-bundles over surfaces, and the twisted `I`-bundle over the Klein bottle
(Layer 3); transverse geometric structures and Seifert fibred homology spheres (Layer 4);
fibre-preserving mapping classes, the big centre theorem, the boundary action of bounded pieces,
fibre slips with Calegari–Freedman–Walker's Lemma 6.16 in local and global form, and the gluing
number (Layer 5); the Seifert fibre space theorem, for Haken manifolds by the route of §6.1 with
Hatcher's Lemma 1.18, and for closed non-Haken manifolds under the hypothesis of geometrization
(Layer 6); virtual circle bundles, virtual Betti numbers, residual finiteness and LERF of Seifert
groups (Layer 7).

It does not own: Tau Ceti's Seifert fibrations, the classification by invariants, the
vertical-horizontal theorem for essential surfaces, irreducibility, and the uniqueness of Seifert
fibrations of orientable spaces outside Hatcher's list, which includes the closed spaces over `S²`
with three cone points (GeometricTopology §8.4); the eight model geometries, the comparison of
closed orientable Seifert fibred spaces with the six Seifert geometries by `χ°` and the Euler
number, its converse, the uniqueness of the geometry and its determination by `π₁`, and the
statement of geometrization (GeometricTopology §8.6); the `I`-bundle theorem (Hempel [Hem], Theorem
10.5) and characteristic submanifold theory (CharacteristicSubmanifoldsOfThreeManifolds, which
consumes this roadmap); Seifert pieces with boundary, boundary sections, the
relative Euler number, Neumann invariants and their classification, the `π₁` presentation, `H₁`,
the fibre subgroup of an oriented Seifert piece, the horizontal-surface criterion, graph
manifolds, plumbing and Waldhausen's classification of
graph manifolds (GraphManifolds); Fuchsian groups, Poincaré's polygon theorem and the area formula
(FuchsianOrbifolds); the Douady–Earle extension and the Dehn–Nielsen–Baer theorem for closed
surfaces (TeichmullerGeometry §§5.2, 5.4) and Nielsen realization (TeichmullerGeometry §8.2);
Waldhausen's isotopy theorem beyond the closed case that §5.6 states for §5.2
(GeometricTopologyPartII, Layer 8); the JSJ
theorem (GeometricTopology §8.5) and the relative JSJ theorems (GeometricTopologyPartII §§8.1–8.2); the convergence group theorem
(CoarseGeometryOfGroupsDictionary and GromovHyperbolicGroups own convergence actions; Layer 6 does
not use them); residual finiteness and subgroup separability beyond the facts that §7.4 states for
§7.3, among them LERF of Fuchsian groups (ResidualFinitenessAndSubgroupSeparability); Selberg's
lemma (BallQuotientsAndComplexHyperbolicLattices §6.3); the proof of geometrization, which this
roadmap does not undertake: §§5.4 and 6.2 take `TauCeti.GeometrizationConjecture`
(GeometricTopology §8.6) as a hypothesis; the markings of a JSJ decomposition and their use in the
positivity of the universal pairing;
the homotopy type of the fibre-preserving diffeomorphism group of a Haken Seifert fibred manifold
and the space of Seifert fiberings (DiffeomorphismGroupsOfThreeManifolds §5.1), of which §5.2
here is the statement on path components, proved independently; torus-knot and cable-space groups
(TanglesLongKnotsAndSatellites Layer 4 and GraphManifolds Layer 3); torus bundles over the circle
and their
monodromy (SurfaceBundlesAndMappingClassGroupsOfSpheres Layer 4);
Seifert 3-orbifolds and fibred solid Klein bottles; the identification of Brieskorn spheres with
links of singularities.

No dictionary roadmap, CoarseGeometryOfGroupsDictionary included, defines cone orbifolds, Seifert
fibrations or `I`-bundles.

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
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`, `TauCeti.IsOrientedAtlas`,
`TauCeti.Isotopic`, `TauCeti.GeometrizationConjecture`, `TauCeti.isPushout_fundamentalGroup`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isCofinite_of_isParabolic`,
`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.covolume_eq_two_pi_mul`.

### From TauCetiRoadmap.GeometricTopology

§1.7 (classification of compact surfaces), §1.7.2 (`Mod(T²) ≅ GL₂(ℤ)`, isotopies of curves and
annuli), §7.3 (finite-volume Mostow–Prasad rigidity,
finiteness of the isometry group, hyperbolic manifolds are atoroidal, the figure-eight exterior),
§8.1 (loop theorem, sphere theorem, asphericity, innermost discs), §8.3 (Haken manifolds, infinite
`H₁` implies Haken, closed incompressible surfaces in closed Haken manifolds, Haken hierarchies,
Waldhausen's theorem that homotopy equivalences of closed Haken manifolds are homotopic to
homeomorphisms), §8.3.1
(essential surfaces with boundary in compact Haken manifolds with incompressible boundary), §8.4,
bullet by bullet: the base bullet (exceptional fibres isolated, the quotient a 2-orbifold), the
classification bullet (invariants determine the fibration), the essential-surface bullet (vertical
or horizontal), the irreducibility bullet, and the uniqueness bullet (§§2.4, 3.4); §8.5 (the JSJ
theorem); §8.6, the eight model geometries, the comparison of closed orientable Seifert fibred
spaces with the six Seifert geometries (§4.2), the bullet on fundamental groups (§6.2) and the
statement of `TauCeti.GeometrizationConjecture` (§§5.4, 6.2); §11.2 (topological 3-manifolds are
smoothable and triangulable; categories agree in dimension three).

### From TauCetiRoadmap.AlgebraicTopology

§5.8 (pointed covers and subgroups), §6.4 (Poincaré–Lefschetz duality).

### From TauCetiRoadmap.TeichmullerGeometry

§5.2 (the Douady–Earle extension, natural under conformal and anticonformal automorphisms of the
disc; the equivariant boundary extension for cocompact surface groups, whose argument §2.4 carries
out for proper cocompact actions with torsion), §5.4 (Dehn–Nielsen–Baer:
`Mod±(F) ≅ Out(π₁(F))` for closed orientable `F` of positive genus), §8.2 (Nielsen realization of
finite subgroups of `Mod±(F)` by finite groups of diffeomorphisms).

### From TauCetiRoadmap.GraphManifolds

Conventions 1, 3–8; §1.1 (intersection numbers on tori), §1.2 (half lives, half dies, for torus
boundary), §1.3 (gluing
along tori), §§2.1–2.2 (boundary structure, Seifert pairs), §2.4 (relative Euler number, change of
section, filling), §2.3 (sections over a base with boundary), §2.5 (additivity; Seifert fibrations
glue along tori whose fibre slopes match), §2.6
(classification relative to sections, the Hatcher dictionary), §2.7 (`π₁`, the fibre subgroup,
`H₁`, `|H₁| = |e| ∏ αᵢ`, Euler number under covers), §2.8 (horizontal surfaces exist exactly when
`e = 0`; cut along one, a Seifert space is an `I`-bundle).

### From TauCetiRoadmap.FuchsianOrbifolds

§2.1 (area and covolume), §2.3 (Poincaré's polygon theorem), §2.6 (triangle groups), §4.5 (the
orbifold area formula), §5.6 (multiplicativity of `χ_orb` for cofinite Fuchsian groups).

### From TauCetiRoadmap.FinitenessAndDualityOfGroups

§2.3 (a subgroup has cohomological dimension at most that of the group), §2.7 (a group of finite
cohomological dimension over `ℤ` is torsion free), §5.2 (cohomological dimension is at most
geometric dimension), §6.2 (a duality group of dimension `n` has cohomological dimension `n`),
§6.6 (the fundamental group of a closed aspherical smooth `n`-manifold is a Poincaré duality group
of dimension `n`) (§6.1).

### From TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

§4.4 (torus bundles over the circle and their monodromy).

### From TauCetiRoadmap.Orbifolds

§1.1 (proper étale presentations, action groupoids), §1.2 (coarse space, Morita equivalence).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

§4.7 (the Bass–Serre tree), §4.9 (elliptic and hyperbolic elements and their axes; a finitely
generated group of elliptic elements fixes a vertex), §6.4 (a subgroup of finite index `n` of a
surface group is a surface group with `n` times its Euler characteristic, orientable with the
group), §8.1 (fully residually free groups; the genus-two surface group is one), §8.4 (limit groups
are the finitely generated fully residually free groups) (§7.4).

### From TauCetiRoadmap.GraphsOfSpaces

§6.2 (gluing along collared pieces, self-gluings and doubles, van Kampen for the gluing).

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

§6.3 (Selberg's lemma: a finitely generated subgroup of `GL_n` over a field of characteristic `0`
has a torsion-free normal subgroup of finite index) (§1.7).

## References

- [Ago13] I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and
  J. Manning, Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810 (numbering of the arXiv version):
  Theorem 9.1, the virtual Haken theorem for closed aspherical 3-manifolds (§7.2).
- [CFW] D. Calegari, M. H. Freedman, K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208 (numbering of the arXiv
  version): §4.2, Definitions 4.8 and 4.10, Theorem 4.11, Lemma 4.12, Theorem 4.13, Conventions
  4.14–4.16, Theorem 4.17 (§§3.1, 3.3, 3.4, 5.2); Definitions 4.19–4.20 and (4.3.1) (§§1.1, 1.3);
  §6.3 (`P̃` and arcs of Dehn twists) (§§5.1, 5.3); §6.4, Definitions 6.14–6.15, Lemma 6.16,
  Remark 6.17, the gluing number and Lemma 6.18 (§§5.4–5.5). Theorem 4.17 is cited in corrected
  form (§5.2), and the canonical base curves of §6.4 are modified (§5.5).
- [Hat] A. Hatcher, *Notes on Basic 3-Manifold Topology*, cited by the numbering and printed pages
  of the version in the file `3Mfds.pdf` on the author's web page (the file `3M.pdf` there, whose
  preface dates its revisions to 1999 and 2000, numbers Propositions 1.12–1.14 and Lemmas 1.16 and
  1.18 as Propositions 1.11–1.13 and Lemmas 1.14 and 1.16): Propositions 1.12–1.14, Lemmas 1.16
  and 1.18 (§§2.4, 3.1, 3.3, 6.1); Propositions 2.1, 2.2 and 2.4, Theorem 2.3 and pp. 38–40
  (§§2.4, 3.1, 3.2, 3.4, 5.3).
- [Hem] J. Hempel, *3-Manifolds*, Ann. of Math. Studies 86, Princeton University Press, 1976:
  Theorem 10.5, the `I`-bundle theorem (Scope and ownership).
- [Jac] W. Jaco, *Lectures on Three-Manifold Topology*, CBMS Regional Conf. Ser. Math. 43, AMS,
  1980: Chapter VI (§6.1).
- [MMP] J. F. Manning, E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*,
  Pacific J. Math. 244 (2010), 309–334; arXiv:0811.4001 (numbering of the arXiv version): §1
  (Malcev's theorem for polycyclic groups) and Corollary 2.4 (§7.4).
- [Rat] J. G. Ratcliffe, *Foundations of Hyperbolic Manifolds*, 3rd ed., GTM 149, Springer, 2019:
  §3.5 (hyperbolic trigonometry) (§1.6).
- [Sco78] P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. (2) 17
  (1978), 555–565, with its correction, ibid. 32 (1985), 217–220: Theorem 4.1 (§7.3).
- [Sco83] P. Scott, *The geometries of 3-manifolds*, Bull. London Math. Soc. 15 (1983), 401–487:
  Theorems 2.3–2.5 and p. 427 (§§1.2, 1.5–1.7); Lemmas 3.1, 3.2, Theorem 3.6, Lemma 3.7, Theorems
  3.8, 3.9 and p. 437 (§§2.2–2.4, 7.1); §4 (§4.1).
- [Thu] W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes,
  1980: Chapter 13 (orbifolds), §4.8 as cited by [CFW] (§4.1).
- [Wal67b] F. Waldhausen, *Gruppen mit Zentrum und 3-dimensionale Mannigfaltigkeiten*, Topology 6
  (1967), 505–517 (§6.1).
- [Wal68] F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math.
  (2) 87 (1968), 56–88: §7 (homotopic homeomorphisms are isotopic) (§5.6).
- [Wil07] H. Wilton, *Elementarily free groups are subgroup separable*, Proc. London Math. Soc. (3)
  95 (2007), 473–496; arXiv:math/0511414 (numbering of the arXiv version): Definition 1.1, Lemmas
  1.2 and 1.4, Corollaries 3.3 and 3.4 (§7.4).
- [Wil08] H. Wilton, *Hall's theorem for limit groups*, Geom. Funct. Anal. 18 (2008), 271–303;
  arXiv:math/0605546 (numbering of the arXiv version): Definition 1.4 and the remark after it,
  Theorems A and B (§7.4).
