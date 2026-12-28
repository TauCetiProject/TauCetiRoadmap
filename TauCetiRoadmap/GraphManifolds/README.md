# Roadmap: graph manifolds

**Summary.** A graph manifold is a compact 3-manifold that can be cut along finitely many disjoint
tori into Seifert fibred pieces. This roadmap develops Seifert fibred spaces with nonempty
boundary, the gluing of such pieces along boundary tori, and the resulting graph manifolds, with
their homology and fundamental groups and the two classical classifications: Waldhausen's, by
the decomposition into Seifert pieces, and Neumann's plumbing calculus.

The basic invariant of a Seifert piece with boundary is its relative Euler number. Choose on each
boundary torus a *boundary section*, a curve meeting a fibre once. The relative Euler number
`e(M; σ) ∈ ℚ` is defined from Seifert's local invariants measured against a global section with
these boundary values, and it is the Euler number of the closed Seifert manifold obtained by
filling every boundary torus along its section. Its headline properties are these. Changing the
section on one boundary torus by `n` fibres changes `e` by `n`. If two Seifert pieces are glued
along boundary tori by a map carrying fibres to fibres and sections to sections, the Euler numbers
add. In the first homology of a Seifert piece over an orientable base without exceptional fibres,
the sum of the boundary sections is `e(M; σ)` times the fibre; with exceptional fibres of type
`(αᵢ, βᵢ)` the same holds rationally. The examples worked out in full are products `S¹ × F`, the
fibred solid tori, cable spaces, torus-knot exteriors (the right-handed trefoil exterior with its
meridian as section has `e = −1/6`) and mapping tori of periodic surface homeomorphisms.

For graph manifolds the roadmap proves: the Mayer–Vietoris computation of `H₁` from the pieces;
when no piece is a solid torus, `π₁` is the fundamental group of the graph of groups with the
pieces' groups at the vertices and `ℤ²` on the edges; a compact orientable irreducible manifold
with incompressible torus boundary is a graph manifold exactly when all its JSJ pieces are Seifert
fibred; Waldhausen's uniqueness of the minimal decomposition up to isotopy and his classification,
by decorated decomposition graphs, of the graph manifolds that are neither Seifert fibred nor torus
bundles over the circle; and, for Neumann's plumbing graphs,
that every graph manifold is plumbed, that Neumann's moves preserve the plumbed manifold, and, for
graphs whose vertices all have genus `≥ 0`, that `H₁` of a closed plumbed manifold is the cokernel
of the intersection matrix plus free parts and Neumann's theorem that two such graphs give
orientation-preservingly homeomorphic closed manifolds exactly when they are related by the moves
of his oriented calculus. Under his full calculus every plumbing graph without arrows reduces to a
normal form, unique up to isomorphism, which can have vertices of negative genus when the graph
has none.

Six neighbours matter most. [GeometricTopology](../GeometricTopology/README.md) supplies Seifert
fibred spaces with their base orbifolds and classification (Layer 8.4), knot exteriors and Dehn
filling (Layers 5.1–5.2), torus knots (Layer 4.11), the JSJ theorem (Layers 8.5, 8.5.1) and
Waldhausen's theorem on Haken manifolds (Layer 8.3). [FreeGroupsAndLimitGroups](../FreeGroupsAndLimitGroups/README.md)
Layer 4 and Tau Ceti's `TauCeti.GraphOfGroups` supply graphs of groups and their fundamental
groups. The GraphsOfSpaces roadmap supplies van Kampen's theorem for graphs of spaces and for
gluing along collared boundary pieces (its §§3.3, 6.2), which turns a graph-manifold
decomposition into a graph of groups, and owns the underlying quotient spaces of those gluings.
The GeometricTopologyPartII roadmap consumes Layer 5 for four-dimensional plumbing (its §12.2) and
proves the JSJ theorems that GeometricTopology states and Layer 6 takes as hypotheses.
[AlgebraicTopology](../AlgebraicTopology/README.md) supplies van Kampen for two open sets,
Mayer–Vietoris, torus homology and homological orientations.
[CombinatorialHeegaardFloer](../CombinatorialHeegaardFloer/README.md) §4.7 builds the star
plumbing of normalized Seifert data combinatorially; §5.4 here identifies its manifold with the
Seifert manifold.

Layer 1 fixes oriented tori, intersection numbers and topological gluing along boundary tori.
Layer 2 is the theory of a single Seifert piece with boundary: boundary structure, fibred solid
tori, sections, the relative Euler number and its additivity, the classification relative to
boundary sections, `π₁` and `H₁`, and horizontal surfaces. Layer 3 works out the examples.
Layer 4 defines graph manifolds, gluing matrices, `H₁` and `π₁`. Layer 5 builds Neumann's plumbing
graphs, their manifolds and moves. Layer 6 is Waldhausen's classification, the comparison with the
JSJ decomposition and Neumann's theorem.

## Conventions

1. **Manifolds.** A 3-manifold with boundary is a type `M` with `TopologicalSpace M` and
   `ChartedSpace (EuclideanHalfSpace 3) M` satisfying `TauCeti.IsCompactConnectedThreeManifold M`
   (Hausdorff, second countable, `IsManifold (𝓡∂ 3) 0`, compact, connected); its boundary is
   Mathlib's `(𝓡∂ 3).boundary M`. The category is topological throughout, because Tau Ceti's
   Seifert fibrations are; GeometricTopology Layer 11.2 (Moise, smoothing in dimension three)
   compares with the smooth category of GeometricTopology Layer 1. Constructions produce a type
   with its instances and are compared by `Homeomorph`. Statements that make a boundary component
   of `M` into a `TauCeti.BoundaryTorus` (§§1.2, 2.4–2.6, 4.3) take `M : Type`, because
   `TauCeti.BoundaryTorus.carrier : Type`; all other statements are universe polymorphic.
2. **Orientations.** An orientation of `M` is a `TauCeti.HomologicalOrientation` of its interior,
   equivalently a relative fundamental class `[M, ∂M] ∈ H₃(M, ∂M; ℤ)` (AlgebraicTopology 6.3).
   The boundary is oriented by `∂[M, ∂M]`, the outward normal first convention. When a fibred
   solid torus `N` around a fibre is removed from `M`, the torus `∂N` is oriented **as the
   boundary of `N`**, not of `M ∖ int N`. A piece of a decomposition carries the orientation
   restricted from `M`, and its boundary tori carry their boundary orientation as boundaries of
   the piece; a gluing of oriented pieces is therefore orientation reversing on the glued tori.
3. **Intersection numbers.** For an oriented torus `T` with fundamental class `[T] ∈ H₂(T; ℤ)`,
   the intersection number of `a, b ∈ H₁(T; ℤ)` is the integer `a · b` with
   `a ∧ b = (a · b) [T]` under the natural isomorphism `Λ² H₁(T; ℤ) ≅ H₂(T; ℤ)` of
   AlgebraicTopology 5.4 (transported along any homeomorphism with the standard torus). On the
   boundary of the solid torus `D² × S¹` with its product orientation (`D² ⊂ ℂ` complex
   orientation, `S¹` = Mathlib's `Circle` with increasing argument), the meridian
   `μ = ∂D² × {1}` and longitude `λ = {1} × S¹` satisfy `μ · λ = +1`; in coordinates of a positive
   basis `a · b = a₁b₂ − a₂b₁`. The *distance* of two
   slopes is `Δ(s, s') = |s · s'|`, well defined on `TauCeti.Slope`.
4. **Fibres and sections.** On a torus `T` in the boundary of a Seifert fibred piece, `h` denotes
   the class of a fibre with a chosen local orientation, and the *fibre slope* is its slope. A
   *section class* is a class `s` with `s · h = +1` in the orientation of Convention 2; reversing
   the orientation of `h` reverses that of `s`, so statements below do not depend on the local
   choice. A **boundary section** on `T` is a slope `σ` with `Δ(σ, h) = 1`, equivalently the slope of
   a section class. When an integer is attached to two section classes `s, s'` on `T` it is
   `n = s · s'`, so that `s' = s + n h`.
5. **Seifert pairs.** Let `N` be a fibred solid torus neighbourhood of a fibre, `q` a section class
   on `∂N` (oriented as in Convention 2, `q · h = +1`) and `m` the meridian of `N`. Then
   `m = α q + β h` with `α ≥ 1` the multiplicity of the fibre and `gcd(α, β) = 1`, the sign of `m`
   chosen so that `α > 0`. The pair `(α, β)` is the Seifert pair of the fibre relative to `q`;
   replacing `q` by `q + h` replaces `β` by `β − α`, so `β mod α` is the local invariant.
   This is the convention of Neumann–Raymond [NR78] and Jankins–Neumann [JN83].
6. **Euler numbers.** For an oriented Seifert fibred `M` with boundary sections `σ`, the relative
   Euler number is `e(M; σ) = −Σᵢ βᵢ / αᵢ` (Layer 2.4). Pin: the Hopf fibration of `S³ = ∂D⁴`
   with its standard orientation has `e = −1`, and the boundary of the disc bundle of Euler number
   `k` over a closed oriented surface, oriented as a boundary, has `e = k`.
7. **Neumann's genus.** The base genus is an integer `g`: `g ≥ 0` means the orientable surface of
   genus `g`, `g < 0` the nonorientable surface with `−g` cross-caps [Neu81].
8. **Seifert invariants.** Neumann's unnormalized invariant of an oriented Seifert fibred space
   with boundary sections is `M(g; r; (α₁, β₁), …, (αₖ, βₖ))`: base genus, number of boundary
   tori, and the multiset of pairs of finitely many fibres containing all exceptional ones.
   The normalized form has `0 < βᵢ < αᵢ` for the
   exceptional fibres together with one pair `(1, b)` when `r = 0`. Dictionaries:
   CombinatorialHeegaardFloer's normalized data `(g₀, b; (α₁, β₁), …)` with
   `e = −b + Σ βᵢ/αᵢ` (its Convention 9) is Neumann's `M(g₀; 0; (1, b), (α₁, −β₁), …)`; GeometricTopology
   8.4's Hatcher fractions have the multiplicity as denominator, and the comparison is a target of
   §2.6.
9. **Plumbing gluings.** An edge of sign `ε ∈ {±1}` between pieces `P₁`, `P₂` with section and
   fibre classes `(σ₁, h₁)`, `(σ₂, h₂)` on the glued tori (Conventions 2 and 4) glues by
   `φ(σ₁) = −ε h₂`, `φ(h₁) = −ε σ₂`. In the product coordinates `D² × S¹` of Neumann [Neu81], where
   the section class of the piece is `−μ`, this is his `(x, y) ↦ (y, x)` for `ε = +1` and
   `(x, y) ↦ (ȳ, x̄)` for `ε = −1`.
10. **Gluing matrices.** For an orientation-reversing gluing `φ : T₁ → T₂` of boundary tori with
    section and fibre classes as in Convention 9, write `φ(σ₁) = a σ₂ + b h₂` and
    `φ(h₁) = c σ₂ + d h₂`; then `ad − bc = −1`. The integer `p = |c| = |φ(h₁) · h₂|` is the
    *fibre intersection number* of the edge.
11. **Graph manifolds.** Waldhausen's definition [Wal67]: a compact 3-manifold with a finite
    family of disjoint embedded tori cutting it into Seifert fibred pieces. Torus bundles over the
    circle with Anosov monodromy are graph manifolds under this definition; Seifert fibred spaces are
    graph manifolds with no tori. Layer 4 records a decomposition by its compact pieces
    (`GraphManifoldDecomposition`), Layer 6 by its tori (`IsGraphTorusDecomposition`), and §6.1
    compares the two.
12. **Names.** Declarations in code font are Mathlib's, Tau Ceti's, or `Suggested.lean`'s, in the
    namespace `TauCetiRoadmap.GraphManifolds`, except for names attributed in place to another
    roadmap's `Suggested.lean` or marked there as proposed. Every other target is named in prose.

## Layer 1: tori, intersection numbers and gluing along boundary tori

### 1.1 Oriented tori and intersection numbers

Define the intersection pairing of Convention 3 on `H₁(T; ℤ)` of an oriented `TauCeti.BoundaryTorus`
`T`, with `TauCeti.BoundaryTorus.firstHomology` as carrier. Prove: it is alternating and
unimodular; reversing the orientation negates it; a homeomorphism `f : T → T'` of oriented tori
acts on `H₁` by a matrix of determinant `deg f = ±1` and multiplies intersection numbers by
`deg f`; in the coordinates of a positive basis `(a, b)` (`a · b = 1`) the pairing is
`a₁b₂ − a₂b₁`.
For a `TauCeti.FramedBoundaryTorus` whose basis is positive, `μ · λ = 1`. The distance `Δ` of
slopes is invariant under homeomorphisms, `Δ(s, s) = 0`, and the slopes at distance one from a
given slope `h` form a torsor under `ℤ` acting by `s ↦ s + n h` (Convention 4).

**Checks.**
- *Product orientation.* On `∂(D² × S¹)` with the boundary orientation, `μ · λ = +1`; with the
  orientation as the boundary of the complement `S³ ∖ int(D² × S¹)` in the genus-one splitting it
  is `−1`.
- *Swap.* The factor swap of `S¹ × S¹` has degree `−1` and sends `μ · λ = 1` to `λ · μ = −1`; a
  model taking the permanent instead of the determinant would give `+1`.

*Needs:* AlgebraicTopology 5.4 (torus homology as exterior powers), 6.3 (homological orientation);
Tau Ceti `TauCeti.BoundaryTorus`, `TauCeti.BoundaryTorus.firstHomology`, `TauCeti.Slope`,
`TauCeti.Slope.congr`, `TauCeti.FramedBoundaryTorus`; GeometricTopology 1.7.2
(`Mod(T²) ≅ GL₂(ℤ)`).

### 1.2 Boundary tori of a 3-manifold

For a compact 3-manifold `M`, a *boundary torus* is a connected component of `(𝓡∂ 3).boundary M`
homeomorphic to `S¹ × S¹`, made into a `TauCeti.BoundaryTorus`; an orientation of `M` orients it
by Convention 2. Prove: the boundary is closed and a finite disjoint union of closed surfaces; the
inclusion of a boundary torus induces `i_* : H₁(T; ℤ) → H₁(M; ℤ)`; *half lives, half dies*: for
`M` orientable whose boundary is the union of the tori `T₁, …, T_r`, the kernel of
`⊕ H₁(Tⱼ; ℚ) → H₁(M; ℚ)` has dimension `r` and is Lagrangian for the sum of the intersection
pairings (from Poincaré–Lefschetz duality). In particular, for `r = 1`, a unique slope on `T`
is rationally null-homologous in `M` (the *rational longitude*).

**Checks.**
- *Knot exterior.* For a knot `K ⊂ S³` the rational longitude of the exterior is the preferred
  longitude `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`'s `λ`.
- *Solid torus.* For `D² × S¹` it is the meridian.

*Needs:* §1.1; AlgebraicTopology 6.4 (Poincaré–Lefschetz duality); Mathlib
`ModelWithCorners.boundary`, `ModelWithCorners.isClosed_boundary`; GeometricTopology 5.1.

### 1.3 Gluing along boundary tori

Given compact 3-manifolds `M`, `N`, boundary tori `T ⊆ ∂M`, `T' ⊆ ∂N` and a homeomorphism
`φ : T → T'`, the inclusions `T → M` and `T → N` (the second being `T' → N` after `φ`) are
collared by Brown's theorem `TauCeti.IsLocallyCollared.isCollared`. Define `M ∪_φ N` as the
GraphsOfSpaces roadmap §6.2's gluing of these two collared maps (proposed there as `glueAlong`),
the quotient of `M ⊔ N` by `x ∼ φ x`, and, for two distinct boundary tori `T, T' ⊆ ∂M`, the
self-gluing `M / φ` as its self-gluing of the inclusions of `T` and of `T'` after `φ` (proposed
there as `selfGlue`). The quotient spaces and the bicollar of the seam are that roadmap's. Prove
here: both are compact 3-manifolds with boundary `∂M ∖ T ⊔ ∂N ∖ T'` (respectively
`∂M ∖ (T ∪ T')`), with charts along the seam built from its bicollar; the inclusions of `M` and `N`
are closed embeddings meeting in the seam; the result depends on `φ` only up to isotopy (isotopy
extension in a collar); when `M` and `N` are oriented and `φ` reverses the boundary orientations,
the result is oriented compatibly with both. Prove the Mayer–Vietoris sequence for `M ∪_φ N` and
`M / φ` by thickening the seam with the collars. Van Kampen's theorem for `M ∪_φ N` (an amalgam
over `π₁ T`) and for `M / φ` (an HNN extension over `π₁ T` when both sides are `π₁`-injective) is
GraphsOfSpaces §6.2's. Iterated gluings of finitely many pieces along finitely many pairs of tori
are associative and commutative up to homeomorphism.

**Checks.**
- *Gluing map is data.* Two solid tori glued by `φ(μ) = μ`, `φ(λ) = −λ` give `S² × S¹`
  (`H₁ = ℤ`); glued by `φ(μ) = λ`, `φ(λ) = μ` they give `S³`.
- *Orientation.* Gluing two copies of `D² × S¹` by the identity of the boundary, which preserves
  both boundary orientations, gives `S² × S¹` with no orientation compatible with both pieces.

*Needs:* §1.2; Tau Ceti `TauCeti.IsLocallyCollared.isCollared`, `TauCeti.IsCollar`; Mathlib
quotient topology; AlgebraicTopology 1.4 (two-open van Kampen), 3.4 (Mayer–Vietoris);
GraphsOfSpaces §6.2 (the glued spaces, the bicollared seam, van Kampen); Mathlib
`Monoid.PushoutI`, `HNNExtension`. The smooth gluing is GeometricTopology 1.3's.

### 1.4 Dehn filling as gluing

For a boundary torus `T ⊆ ∂M` and a slope `s` on `T`, the Dehn filling `M(s)` is `M ∪_φ (D² × S¹)`
for any `φ : ∂(D² × S¹) → T` sending the meridian to `s`. Prove that it is well defined up to
homeomorphism (GeometricTopology 1.7.2: torus homeomorphisms are isotopic to linear ones; a
homeomorphism of `∂(D² × S¹)` fixing the meridian slope extends over the solid torus), and that for
a knot exterior it agrees with Tau Ceti's internal record `TauCeti.DehnFilling`.

*Needs:* §1.3; Tau Ceti `TauCeti.DehnFilling`, `TauCeti.IsSolidTorusNeighborhood.fillingSlope`;
GeometricTopology 1.7.2, 5.2.

## Layer 2: Seifert fibred spaces with boundary

Throughout, `M` is a compact connected oriented 3-manifold and `r : Setoid M` satisfies
`TauCeti.IsSeifertFibration r`.

### 2.1 Boundary structure and the base

Prove: `∂M` is a union of fibres; every fibre meeting `∂M` is regular (its Seifert chart can be
taken onto `V(0, 1)`); every boundary component is a torus (`M` orientable), with a well-defined
fibre slope `h_T`; the exceptional fibres are finitely many and lie in the interior; every
boundary torus has a fibred collar `T × [0, 1) → M` carrying fibres to `{fibre} × {t}`. The base
`B = M / r` is a compact surface (GeometricTopology 8.4) whose boundary circles correspond
bijectively to the boundary tori of `M`, and the cone points to the exceptional fibres; removing
open fibred neighbourhoods of the exceptional fibres and of one regular fibre leaves `M₀ → B₀`, a
circle bundle over a compact surface with nonempty boundary, whose total space is orientable.

*Interior comparison.* Prove: a compact connected 3-manifold `N` whose boundary components are
tori is Seifert fibred exactly when its interior `(𝓡∂ 3).interior N` is
(`isSeifertFibered_interior_iff`). Route: a Seifert fibration of `N` restricts to the interior,
which is open and saturated because the fibres meeting `∂N` lie in `∂N`. Conversely, for a Seifert
fibration of `int N`, the exceptional fibres are isolated (GeometricTopology 8.4) and finitely
many, since `π₁(int N)` is finitely generated and surjects onto the orbifold fundamental group of
the base, so there is a compact saturated `K ⊂ int N` containing them; each end of `int N ∖ K`
is a circle bundle over a half-open annulus, a fibred `T² × [0, ∞)`. A fibred torus far out in
such an end lies in the Brown collar `T² × [0, 1)` of the corresponding torus of `∂N`
(`TauCeti.IsLocallyCollared.isCollared`) and separates its two ends, so it projects with degree
`±1` onto `T²`, is incompressible there, and is parallel to `T² × {0}`: an essential torus in the
Seifert fibred `T² × [0, 1]` is vertical, a closed horizontal surface being impossible when the
boundary is nonempty, and a vertical one lies over a boundary-parallel circle of the annulus
(GeometricTopology 8.4; Hatcher [Hat], Proposition 1.12). Hence `N` is `K` with fibred collars
`T² × [0, 1]` attached, which is Seifert fibred.

**Checks.**
- *Product.* For `F × S¹` with `F` compact with boundary, `∂(F × S¹) = ∂F × S¹` and the fibre slope
  on each boundary torus is `{pt} × S¹`.
- *Möbius band base.* The orientable circle bundle over the Möbius band has one boundary torus and
  base genus `−1` in Convention 7.

*Needs:* Tau Ceti `TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertChart`, `TauCeti.SolidTorus`,
`TauCeti.SolidTorus.fiberSetoid`, `TauCeti.isSeifertFibration_ker_fst`,
`TauCeti.IsLocallyCollared.isCollared`; GeometricTopology 8.4 (base orbifold, isolation of
exceptional fibres, essential surfaces vertical or horizontal); §1.2.

### 2.2 Fibred solid tori and Seifert pairs

For the model `V(p, q)` (`TauCeti.SolidTorus.fiberSetoid p q`, `q > 0`, `p` coprime to `q`) the
fibre class on `∂V` is `h = p μ + q λ`. Prove: the multiplicity of the core is `q`; for a section
class `σ = a μ + b λ` on `∂V` (`a q − b p = 1`), `μ = q σ − b h`, so the Seifert pair of the core
relative to `σ` is `(α, β) = (q, −b)` and `β p ≡ 1 (mod q)`; `V(p, q)` and `V(p', q)` are fibre-
and orientation-preservingly homeomorphic exactly when `p ≡ p' (mod q)`; complex conjugation in the
disc factor identifies `V(p, q)` with `V(−p, q)` reversing orientation; every fibred neighbourhood
of a fibre of a Seifert fibration of an oriented `M` is orientation-preservingly fibre-homeomorphic
to some `V(p, q)`, so the Seifert pair (Convention 5) of every fibre is defined.

**Checks.**
- *Local invariant.* `V(1, 3)` has `β ≡ 1` and `V(2, 3)` has `β ≡ 2 (mod 3)`: they are not
  orientation-preservingly fibre-homeomorphic, while `V(2, 3)` and `V(−1, 3)` are.
- *Regular case.* `V(p, 1)` has `α = 1`, so every fibre is regular, and `β` takes every integer value
  as the section varies.

*Needs:* §2.1; Tau Ceti `TauCeti.SolidTorus.nonempty_homeomorph_circle`,
`TauCeti.SolidTorus.isSeifertFibration_fiberSetoid`; §1.1.

### 2.3 Sections

Prove: a circle bundle over a compact surface with nonempty boundary and orientable total space has
a section; sections up to vertical homotopy form a torsor under `H¹(B₀; ℤ_w)`, `w` the orientation
character of `B₀`; restriction to the boundary circles has cokernel `ℤ`, detected by the sum of the
integers `n_C` by which the section classes change on the boundary circles `C` of `B₀`
(Convention 4, each torus of `∂M₀` oriented as a boundary of `M₀` for this count). Hence for any
boundary sections `σ` on the boundary tori of `M`, after removing one further regular fibred solid
torus `N₀` there is a section of `M₀ ∖ N₀` whose boundary slopes are `σ`.

*Needs:* §2.1; AlgebraicTopology Layer 2.6 (local systems) and Layer 6 (cohomology with local
coefficients); GeometricTopology 1.7 (compact surfaces).

### 2.4 The relative Euler number

Let `σ` assign a boundary section to each boundary torus of `M` (`r ≥ 0` tori). Remove fibred solid
tori `N₀, N₁, …, Nₖ` around one regular fibre and all exceptional fibres, choose a section `s` over
the complement with boundary slopes `σ` (§2.3), let `qᵢ` be the section class of `s` on `∂Nᵢ`
(oriented as `∂Nᵢ`, Convention 5) and `(αᵢ, βᵢ)` the Seifert pairs relative to `qᵢ`. Define
`e(M; σ) = −Σᵢ βᵢ / αᵢ`. For `r = 0` this is the Euler
number `e(M)` of a closed Seifert fibred space. Prove:

- **Well defined.** `e(M; σ)` does not depend on the regular fibre, the neighbourhoods or the
  section, and depends on the Seifert fibration only up to fibre- and orientation-preserving
  homeomorphism carrying the sections to the sections.
- **Change of section.** If `σ'` agrees with `σ` except on one torus `T`, where `σ'_T = σ_T + n h`
  (`n = σ_T · σ'_T`, Convention 4), then `e(M; σ') = e(M; σ) + n` (compare Hatcher [Hat], proof of
  Proposition 2.1, p. 34, where a twist along a vertical annulus shifts the slopes at its two ends
  by opposite integers).
- **Orientation.** `e(−M; σ) = −e(M; σ)`.
- **Filling.** Let `M(σ)` be the closed Seifert fibred space obtained by Dehn filling every boundary
  torus along its section (§1.4), the filling solid tori being regular fibred neighbourhoods. Then
  `e(M; σ) = e(M(σ))`.
- **Homology.** In `H₁(M; ℤ)`, with `σⱼ` oriented by `σⱼ · h = +1` (orientation as `∂M`),
  `αᵢ qᵢ + βᵢ h = 0` for every `i`. When the base is orientable, `Σⱼ σⱼ = Σᵢ qᵢ`; hence
  `Σⱼ σⱼ = e(M; σ) · h` in `H₁(M; ℚ)`, and in `H₁(M; ℤ)` when `M` has no exceptional fibres.
  When the base is nonorientable, `2h = 0` and the first relation is `Σⱼ σⱼ + 2 Σₗ aₗ = Σᵢ qᵢ`,
  with the cross-cap generators `aₗ` of §2.7 and the representatives oriented as there.
- **Closed comparison.** For `r = 0` and orientable base, `e(M)` agrees with GeometricTopology 8.4's
  Euler obstruction up to the dictionary of §2.6; for a circle bundle over a closed oriented
  surface it is the Euler number of the associated disc bundle (Convention 6).

**Checks.**
- *Hopf.* The Hopf fibration of `S³` (orbits of `t · (z, w) = (tz, tw)`) has `e = −1`; with the
  orientation reversed, `+1`. A convention orienting `∂Nᵢ` as a boundary of `M₀` gives `+1` for
  the standard orientation, so this Check separates the two.
- *Solid torus.* For `V(0, 1) = D² × S¹` and the section `σ = μ + n λ`, `e = n`: the meridian disc
  is a global section exactly when `n = 0`. The homology identity reads `σ = n λ` in
  `H₁(D² × S¹) = ℤ λ`.
- *Products.* `e(F × S¹; ∂F × {1}) = 0`, and the homology identity is `[∂F] = 0`.
- *Möbius band base.* For the orientable circle bundle over the Möbius band,
  `π₁ = ⟨a, h | a h a⁻¹ = h⁻¹⟩`, `H₁ = ℤ a ⊕ (ℤ/2) h`, and every boundary section is `±2a + n h`,
  of infinite order, while `e(M; σ) · h` has order at most `2`: the identity without the cross-cap
  term fails here.

*Needs:* §§2.1–2.3, §1.4; GeometricTopology 8.4.

### 2.5 Additivity under gluing

Let `M = M₁ ∪_φ M₂` along boundary tori `T₁ ⊆ ∂M₁`, `T₂ ⊆ ∂M₂`, with `φ` orientation reversing and
carrying the fibre slope of `T₁` to that of `T₂`. Prove: the Seifert fibrations glue to a Seifert
fibration of `M` (the fibred collars of §2.1 match after an isotopy of `φ` to a fibre-preserving
map); for a boundary section `τ` on `T₁` and boundary sections `σ₁`, `σ₂` on the other boundary
tori, `e(M; σ₁, σ₂) = e(M₁; σ₁, τ) + e(M₂; σ₂, φ(τ))` (the sections of §2.3 over the two pieces
glue along `τ`, and `e` is the sum of `−βᵢ/αᵢ` over the fibred solid tori removed from both). The
same holds for a self-gluing
`M₁ / φ` between two boundary tori of one piece, with `e(M₁/φ; σ) = e(M₁; σ, τ, φ(τ))`.

**Checks.**
- *Lens spaces.* Gluing two copies of `V(0, 1)` by `φ(μ₁) = μ₂ + n λ₂`, `φ(λ₁) = −λ₂` with `τ = μ₁`
  gives `e = 0 + n = n`, and the result has `|H₁| = |n|`.
- *Product.* `S² × S¹ = V(0, 1) ∪ V(0, 1)` with sections the meridians has `e = 0 + 0`.

*Needs:* §§1.3, 2.4.

### 2.6 Classification relative to boundary sections

Prove that `(M, σ)` determines the unnormalized invariant `M(g; r; (α₁, β₁), …)` up to the moves
"add or delete a pair `(1, 0)`" and "replace `(αᵢ, βᵢ)`, `(αⱼ, βⱼ)` by `(αᵢ, βᵢ + αᵢ)`,
`(αⱼ, βⱼ − αⱼ)`", which fix `e`; that every invariant is realized (by `M₀ ∪` fibred solid tori);
and that two oriented Seifert fibred spaces with boundary sections are fibre- and
orientation-preservingly homeomorphic by a map carrying sections to sections exactly when their
invariants are related by these moves and a bijection of boundary tori, equivalently when they
have the same genus, the same `r`, the same multiset of local invariants `βᵢ/αᵢ mod 1` of the
exceptional fibres, and the same `e(M; σ)` (Neumann–Raymond [NR78]; Jankins–Neumann [JN83],
§1, Theorem 1.5, for closed `M` over an oriented base; without sections, Hatcher [Hat], Proposition 2.1, whose proof changes the section across a
vertical annulus exactly as in the moves above). Define the normal form and prove its uniqueness. Prove the dictionary with GeometricTopology
8.4's Hatcher invariants `M(±g, b; α₁/β₁, …)`: Hatcher's denominator is Neumann's multiplicity,
and Neumann's `β` is Hatcher's numerator up to one universal sign, determined by computing both
sides on the Hopf fibration.

**Checks.**
- *Poincaré sphere.* The link of `x² + y³ + z⁵ = 0` is `M(0; 0; (1, −1), (2, 1), (3, 1), (5, 1))`
  with `e = −1/30`; CombinatorialHeegaardFloer's data
  `(0, 2; (2, 1), (3, 2), (5, 4))` translates by Convention 8 to
  `M(0; 0; (1, 2), (2, −1), (3, −2), (5, −4))`, which normalizes to the same invariant.
- *Mirror.* `−M(g; r; (αᵢ, βᵢ)) = M(g; r; (αᵢ, −βᵢ))`.

*Needs:* §§2.2–2.5; GeometricTopology 8.4 (classification without sections, uniqueness of
fibrations).

### 2.7 Fundamental group and first homology

For orientable base of genus `g`, prove the presentation
`π₁(M) = ⟨a₁, b₁, …, a_g, b_g, c₁, …, cₖ, d₁, …, d_r, h | h central, cᵢ^αᵢ h^βᵢ = 1,
c₁ ⋯ cₖ = [a₁, b₁] ⋯ [a_g, b_g] d₁ ⋯ d_r⟩` for suitable based representatives, with `cᵢ`
represented by `qᵢ`, `dⱼ` by `σⱼ` and `h` by a fibre, abelianizing to §2.4's homology relations;
for nonorientable base, the same with the `g` cross-cap generators `aᵢ` inverting `h`. Prove: the
fibre generates a normal cyclic subgroup, central when the base is orientable, infinite unless `M`
is closed with finite `π₁`; when `∂M ≠ ∅` each boundary torus is `π₁`-injective unless `M` is a
solid torus; for closed `M` with base `S²`, `H₁(M)` is finite exactly when `e(M) ≠ 0`, and then
`|H₁(M; ℤ)| = |e(M)| · Πᵢ αᵢ`. For a finite fibre-preserving
covering `M̃ → M` of degree `l` on fibres and `m` on bases, `e(M̃) = (m / l) e(M)` (Scott [Sco83],
§3, Theorem 3.6, for closed base orbifolds, attributed there to Neumann–Raymond [NR78]).

**Checks.**
- *Homology spheres.* `|H₁(Σ(2, 3, 5))| = (1/30) · 2 · 3 · 5 = 1`.
- *Lens spaces.* `M(0; 0; (1, b))` has `H₁ = ℤ/b`, and `S² × S¹ = M(0; 0; (1, 0))` has `H₁ = ℤ`.
- *Covers.* `S³ → L(n, 1)` fibrewise of degree `n`: `e(S³) = (1/n)(−n) = −1`.
- *Solid torus.* `V(p, q)` has `π₁ = ℤ` with `h = q` times the core, so its boundary torus is not
  `π₁`-injective.

*Needs:* §§2.3–2.4, §1.3; AlgebraicTopology 1.3–1.4; GeometricTopology 8.1 (Dehn's lemma) for the
injectivity statement.

### 2.8 Horizontal surfaces

Prove: `e(M; σ) = 0` exactly when `M` contains a horizontal surface, transverse to all fibres,
whose boundary on every boundary torus `T` consists of curves of slope `σ_T`; in particular a
closed Seifert fibred space has a horizontal surface exactly when `e(M) = 0` (Hatcher [Hat],
Proposition 2.2(b)). Cut along a horizontal surface, `M` is an `I`-bundle: either `M` fibres over
the circle with periodic monodromy, or it is the union of two twisted `I`-bundles (Hatcher [Hat],
§1.2, pp. 22–23). When the base is orientable the fibres can be oriented coherently, a horizontal
surface meets each of them with one sign and so does not separate, and `M` fibres over the circle.

**Checks.**
- *Nonorientable base.* The circle bundle with orientable total space over `ℝP²` with `e = 0` is
  `ℝP³ # ℝP³`, with `π₁ = ⟨a, h | a h a⁻¹ = h⁻¹, a² = 1⟩ = ℤ/2 ∗ ℤ/2` (generated by `a` and `a h`).
  It has a horizontal sphere, which separates it into two twisted `I`-bundles over `ℝP²`, but
  `H₁ = (ℤ/2)²` is finite, so it does not fibre over the circle.

*Needs:* §2.4 (filling characterization); GeometricTopology 8.4 (horizontal surfaces).

## Layer 3: examples

### 3.1 Products and circle bundles

For a compact surface `F`, `F × S¹` with the product fibration, and the orientable circle bundle
over a nonorientable `F`. Compute: invariant `M(g(F); |π₀ ∂F|; )`, `e = 0` for the sections
`∂F × {1}`, `π₁ = π₁(F) × ℤ` in the orientable case. For `F` closed, the circle bundle of Euler
number `k` over the orientable surface of genus `g` is `M(g; 0; (1, −k))`.

*Needs:* §§2.4, 2.7; Tau Ceti `TauCeti.isSeifertFibered_prod_circle`.

### 3.2 Cable spaces

For `q ≥ 2` and `p` coprime to `q`, the cable space `C(p, q)` is `V(p, q)` minus an open fibred
neighbourhood of a regular fibre, equivalently the exterior in `D² × S¹` of a curve of class
`p μ + q λ` on a concentric torus. Prove: base an annulus, one exceptional fibre of multiplicity `q`;
on the outer torus the fibre slope is `p μ + q λ`; on the inner torus the fibre slope is the
framing of the cable curve induced by the concentric torus, and its meridian `μ_K` is a boundary
section; for an outer section `σ = a μ + b λ` (`a q − b p = 1`), `e(C(p, q); σ, μ_K) = b / q`
(a section of `V(p, q)` minus its core with outer slope `σ` meets the cable curve once, since
`σ · h = 1`, so it has inner slope `μ_K`; the core has Seifert pair `(q, −b)` relative to `σ`,
§2.2). A
cable of a knot `J ⊂ S³` has exterior `X_J ∪ C(p, q)` glued along `∂X_J`, so iterated cables of
torus knots have graph-manifold exteriors (GeometricTopology 4.11 owns satellites and cables as
knots).

**Checks.**
- *`C(1, 2)`.* With `σ = μ + λ`, `e = 1/2`; with `σ' = −λ`, `e = −1/2`. Here `h = μ + 2λ`,
  `σ · σ' = −1` and `σ' = σ − h`, so `e(σ') = e(σ) − 1`, matching §2.4.

*Needs:* §§2.2, 2.4, 2.5; GeometricTopology 4.11, 5.1.

### 3.3 Torus-knot exteriors

For coprime `p, q ≥ 2`, `TauCeti.torusKnot p q` is the orbit through `(1, 1)/√2` of
`t · (z, w) = (t^p z, t^q w)` on `S³`, a regular fibre of the weighted Hopf fibration with
exceptional fibres `{w = 0}` of multiplicity `p` and `{z = 0}` of multiplicity `q`.
GeometricTopology 8.4 proves that the exterior `X` is Seifert fibred with these two exceptional
fibres. Prove here, relative to boundary sections: the base is a disc; in the preferred framing
`(μ, λ)` of `∂X` the fibre slope is `pq μ + λ`; the meridian is a boundary section; the weighted
fibration of `S³` has `e = −1/(pq)`, so `e(X; μ) = −1/(pq)`; mirroring negates it. Moser's
lens-space criterion (filling along a slope at distance one from the fibre slope; Moser [Mos71],
Proposition 3.2) is GeometricTopology 5.4's. Prove the rest of Moser's classification: the
filling along a slope at distance `Δ ≥ 2` from the fibre slope is Seifert fibred over `S²` with
exceptional fibres of multiplicities `p`, `q`, `Δ` ([Mos71], Proposition 3.1), and the filling
along the fibre slope `pq` is `L(p, q) # L(q, p)` ([Mos71], Proposition 4).

**Checks.**
- *Trefoil.* For the right-handed trefoil `TauCeti.rightHandedTrefoil = torusKnot 2 3`,
  `X = M(0; 1; (2, 1), (3, −1))` relative to `μ`, `e = −1/2 + 1/3 = −1/6`, and
  the fibre slope is `6`.
- *Hopf.* `p = q = 1` recovers the Hopf fibration with `e = −1`.

*Needs:* §§2.2, 2.4, 2.5; GeometricTopology 4.11, 5.1, 5.4, 8.2 (prime decomposition, for the
reducible filling), 8.4; Tau Ceti `TauCeti.torusKnot`,
`TauCeti.rightHandedTrefoil_eq_torusKnot`, `TauCeti.knotExterior`,
`TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`.

### 3.4 Mapping tori

Using `TauCeti.MappingTorus`, prove: the mapping torus of a periodic orientation-preserving
homeomorphism of a compact orientable surface is Seifert fibred, the fibres being the suspended orbits, exceptional over the points with
nontrivial stabilizer; for a torus homeomorphism isotopic to `A ∈ SL₂(ℤ)`, `T_A` is Seifert fibred
when `|tr A| ≤ 2` and, when `|tr A| > 2`, a graph manifold (one torus, the fibre, cutting it into
`T² × [0, 1]`) that is not Seifert fibred, since its `π₁` has no infinite cyclic normal subgroup.
That the Anosov bundles are not Seifert fibred is also GeometricTopology 8.5's Check *Anosov torus
bundle*. The classification of torus bundles by `GL₂(ℤ)` conjugacy is the
SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap's (its §4.4; Hatcher [Hat], Theorem 2.6).

**Checks.**
- *Orientation reversal.* For the reflection `(x, y) ↦ (x, ȳ)` of `S¹ × S¹`, of period two, the
  suspended orbit through a fixed point has no orientable saturated neighbourhood, so the
  suspended orbits are not a Seifert fibration in the sense of `TauCeti.IsSeifertFibration`.
- `T_{−I}` is Seifert fibred over the sphere with four cone points of order `2`.
- `T_A` for `A = [[1, n], [0, 1]]` is the circle bundle over `T²` with Euler number `±n`.

*Needs:* §§2.1, 2.7, 4.1; Tau Ceti `TauCeti.MappingTorus`, `TauCeti.MappingTorus.proj`;
SurfaceBundlesAndMappingClassGroupsOfSpheres §§4.1, 4.4 (linear representatives of
torus mapping classes, classification of torus bundles).

## Layer 4: graph manifolds

### 4.1 Graph-manifold decompositions

Define `GraphManifoldDecomposition M` (`Suggested.lean`): finitely many compact connected Seifert
fibred 3-manifolds `Nᵢ` with closed embeddings covering `M`, any two meeting in a union of whole
boundary tori of both (a point of `Nᵢ` lying in `Nⱼ`, `i ≠ j`, is a boundary point of `Nᵢ` whose
boundary component is a torus contained in `Nⱼ`). Define `IsGraphManifold M`. For `M` a compact
3-manifold prove: every boundary torus of a piece lies in `∂M` or in exactly one other
piece; the *decomposition graph* is the Serre graph (`TauCeti.SerreGraph`) with the pieces as
vertices and a pair of darts for each shared torus; a gluing of a piece to itself is represented
by subdividing with a product piece `T² × [0, 1]`. Prove: Seifert fibred spaces are graph manifolds,
with one piece; being a graph manifold is invariant under homeomorphism;
gluing graph manifolds along boundary tori gives a graph manifold; Dehn filling a graph manifold
along a slope at distance one from the fibre slope of the adjacent piece gives a graph manifold.

**Checks.**
- *Self-gluing.* `T² × [0, 1]` glued to itself by `A` is the torus bundle `T_A`; its decomposition
  has two pieces, `T² × [0, 1/2]` and `T² × [1/2, 1]`, not one.
- *Product subdivision.* Inserting `T² × [0, 1]` at any torus gives another decomposition of the
  same manifold, so decompositions are not unique.
- *Whole tori.* A genus-`g` Heegaard splitting cuts any closed orientable `M` into `2g` solid
  tori, any two meeting in a disc or a subsurface of the Heegaard surface, inside the boundary of
  both. A contact condition asking only that pieces meet in boundary points would make every such
  `M` a graph manifold, including the closed hyperbolic ones; the whole-torus condition excludes
  this.

*Needs:* §§1.2, 1.3, 2.1; Tau Ceti `TauCeti.IsSeifertFibered`, `TauCeti.SerreGraph`.

### 4.2 Gluing data and realization

A *graph-manifold datum* is a finite Serre graph `Γ`, a compact oriented Seifert fibred piece
`P_v` at each vertex with a bijection between the darts at `v` and some of its boundary tori, and an
orientation-reversing homeomorphism `φ_e` for each dart with `φ_{rev e} = φ_e⁻¹`. Define its
realization by iterated gluing (§1.3), and prove that it carries a graph-manifold decomposition
with decomposition graph `Γ` (after subdividing loops), and conversely that every decomposition is
the realization of its datum.

*Needs:* §§1.3, 4.1.

### 4.3 Gluing matrices and reduction

Fix boundary sections at both ends of each edge. Define the gluing matrix of Convention 10 and the
fibre intersection number `p_e`. Prove: changing the section by `n₁` on side 1 and `n₂` on side 2
changes the matrix by the corresponding unipotent matrices and the relative Euler numbers by `n₁`,
`n₂` (§2.4); `p_e` does not depend on the sections; when `p_e = 0` the two pieces amalgamate into
one Seifert piece with Euler number the sum (§2.5). A datum (§4.2) is *reduced* when no edge has
`p_e = 0` for any choice of Seifert fibrations of its end pieces (a piece may have several:
GeometricTopology 8.4; Hatcher [Hat], Theorem 2.3), no piece is a solid torus, and a piece
`T² × [0, 1]` occurs only as the single piece of a datum with one loop; the datum with one piece and
no edge is reduced also when `M` is a solid torus or `T² × [0, 1]` (compare Waldhausen [Wal67],
II, (6.2), whose pieces are circle bundles and solid tori). For the single piece `T² × [0, 1]`
with a loop of monodromy `A ∈ SL₂(ℤ)` (the torus bundle `T_A`, §3.4), the condition on the loop
says that `A` fixes no slope, that is `|tr A| ≠ 2`. A Seifert fibred `M` has a reduced datum with
one piece, and §6.2 proves that an irreducible graph manifold `M` with incompressible boundary
that is not Seifert fibred has one, cut out by its minimal tori; a reducible graph manifold need
not have one.

**Checks.**
- *Matching fibration.* Let `K` be the twisted `I`-bundle over the Klein bottle, with its two
  fibrations, of fibres `f` (over the Möbius band) and `h` (over the disc with two cone points of
  order `2`), `Δ(f, h) = 1` on `∂K`. Glued to a Seifert piece `Q`, neither a solid torus nor
  `T² × [0, 1]`, by a map carrying `h` to the fibre of `Q`, the edge has `p = 1` for the fibration
  `f` and `p = 0` for `h`, and `K ∪ Q` is one Seifert piece; the datum is not reduced, and a
  definition choosing the fibration that minimizes the number of edges with `p = 0` would call it
  reduced.
- *No reduced datum.* The filling of the trefoil exterior along its fibre slope,
  `L(2, 3) # L(3, 2) = ℝP³ # L(3, 2)` (§3.3), is a graph manifold with `π₁ = ℤ/2 ∗ ℤ/3`, which
  contains no `ℤ²`; a datum with an edge and without solid tori would embed `ℤ²` (§4.5), and the
  manifold is not Seifert fibred (GeometricTopology 8.4), so it has no reduced datum.
- *Plumbing edge.* Convention 9 has `a = d = 0`, `b = c = −ε`, `p = 1`, determinant `−1`.
- *Solid torus absorption.* Gluing `V(p, q)` to a piece along a torus is a Dehn filling of that
  piece; the Seifert fibration of the piece extends over `V(p, q)` exactly when the meridian is not
  the fibre slope. The filled manifold can be Seifert fibred by another fibration when the meridian
  is the fibre slope: filling `T² × [0, 1]` along its fibre slope gives a solid torus.

*Needs:* §§2.4, 2.5, 4.2.

### 4.4 First homology

Prove the Mayer–Vietoris exact sequence
`⊕_e H₁(T_e) → ⊕_v H₁(N_v) → H₁(M) → H₁(Γ; ℤ) → 0` for a decomposition with graph `Γ` (geometric
edges `e`), split on the right: it is the Mayer–Vietoris sequence (AlgebraicTopology 3.4) of the
cover of `M` by open collars of the edge tori and by their complement, which is homotopy
equivalent to `⊔_v N_v`, and the kernel of the boundary map `⊕_e H₀(T_e) → ⊕_v H₀(N_v)` is the
free abelian group `H₁(Γ; ℤ)`. Combining with §2.7 and the gluing matrices, give the explicit
presentation of `H₁(M; ℤ)`: generators the generators of the pieces' `H₁` (relative to the chosen
sections) and one generator per geometric edge outside a spanning tree
(`TauCeti.SerreGraph.exists_spanningTree`); relations those of the pieces and, for each edge,
`φ_e(σ₁) = a σ₂ + b h₂`, `φ_e(h₁) = c σ₂ + d h₂`.

**Checks.**
- *Two solid tori.* The presentation for §2.5's lens-space gluing gives `ℤ/n`.
- *Graph term.* For the Anosov bundle `T_A`, `rank H₁ = 1`, from `H₁(Γ) = ℤ` and
  `coker(A − I)` finite.

*Needs:* §§1.3, 2.7, 4.2; AlgebraicTopology 3.4; Tau Ceti `TauCeti.SerreGraph.exists_spanningTree`.

### 4.5 The fundamental group as a graph of groups

For a decomposition in which no piece is a solid torus, prove: every edge torus is `π₁`-injective on
both sides (§2.7); the graph of groups `𝔾` (`TauCeti.GraphOfGroups`) over the decomposition graph
with vertex groups `π₁(N_v)`, edge groups `π₁(T_e) ≅ ℤ²` and monomorphisms induced by inclusions
along chosen base paths satisfies `π₁(M) ≃* TauCeti.GraphOfGroups.π₁Tree 𝔾 T` for a spanning tree
`T`, by the GraphsOfSpaces roadmap's splitting along a bicollared subspace, applied to the union
of the edge tori (its §6.1, a corollary of its van Kampen theorem for graphs of spaces, §3.3, with
§5.1 for injectivity of the vertex groups). Consequences: the
pieces' groups inject (FreeGroupsAndLimitGroups 4.3) and `π₁(M)` acts on the Bass–Serre tree
(FreeGroupsAndLimitGroups 4.7) with
the pieces' groups as vertex stabilizers and the edge groups `ℤ²` as edge stabilizers. When a
piece is a solid torus, the edge maps into it need not be injective, and `π₁(M)` is the group
`π₁Tree` of the pre-graph of groups (GraphsOfSpaces Layer 1, proposed there as
`PreGraphOfGroups` and `PreGraphOfGroups.π₁Tree`) with the same vertex and edge groups, by the
same §3.3, which needs no injectivity.

**Checks.**
- *Glued trefoil exteriors.* Two trefoil exteriors glued with `p_e = 1` give the amalgam
  `⟨x, y | x² = y³⟩ ∗_{ℤ²} ⟨x', y' | x'² = y'³⟩`, each vertex group being the segment group of
  FreeGroupsAndLimitGroups 4.1's Checks.
- *Anosov bundle.* `π₁(T_A) = ℤ² ⋊_A ℤ`, the HNN extension of `ℤ²` by `A` (FreeGroupsAndLimitGroups
  4.5).

*Needs:* §§2.7, 4.2; Tau Ceti `TauCeti.GraphOfGroups`, `TauCeti.GraphOfGroups.π₁Tree`;
FreeGroupsAndLimitGroups 4.1–4.5, 4.7; GraphsOfSpaces Layer 1 (pre-graphs of groups), §§3.3, 5.1,
6.1 (van Kampen for graphs of spaces, injectivity, splitting along a bicollared subspace).

## Layer 5: plumbing graphs and Neumann's calculus

### 5.1 Plumbing graphs

Define `NeumannPlumbingGraph` (`Suggested.lean`): a finite Serre graph with loops and multiple
edges, genus `g_v ∈ ℤ` (Convention 7), Euler number `e_v ∈ ℤ`, a sign `ε_e = ε_{rev e} ∈ {±1}` on
edges, and a number of boundary arrows `b_v ≥ 0`. Tau Ceti's `TauCeti.PlumbingGraph` (simple graph,
integer weights) embeds as the case `g = 0`, all signs `+`, no arrows
(`NeumannPlumbingGraph.ofPlumbingGraph`), with the same intersection matrix
(`intersectionMatrix_ofPlumbingGraph`).

*Needs:* Tau Ceti `TauCeti.SerreGraph`, `SimpleGraph.toSerreGraph`, `TauCeti.PlumbingGraph`,
`TauCeti.PlumbingGraph.intersectionMatrix`.

### 5.2 The plumbed manifold

Define `M(Γ)`: at each vertex the circle bundle with orientable total space over the surface of
genus `g_v`, with `d_v + b_v` regular fibred solid tori removed (`d_v` the number of darts at `v`)
and sections chosen on the new tori so that the relative Euler number is `e_v`; glue along each
edge by Convention 9; the `b_v` arrows remain boundary tori with their sections. For a disconnected
graph, `M(Γ)` is the connected sum of the components' manifolds. Prove that `M(Γ)` is well defined
up to orientation-preserving homeomorphism and is a graph manifold, and that for a tree with all
signs `+` and `g = 0` it agrees with Neumann's construction ([Neu81], p. 303, as cited in
Némethi–Szilárd [NS12], §4.1.2).

**Checks.**
- *One vertex.* A single vertex of genus `0` and weight `k` gives the circle bundle of Euler number
  `k` over `S²`: `S³` for `k = −1`, `S² × S¹` for `k = 0`.
- *Chain.* The chain `(e₁, e₂)` gives a lens space with `|H₁| = |e₁ e₂ − 1|`.

*Needs:* §§2.4, 2.5, 4.2, 5.1.

### 5.3 Intersection matrix and homology

The intersection matrix `A_Γ` has `A_vv = e_v + 2 Σ` (signs of loops at `v`) and
`A_vw = Σ` (signs of edges from `v` to `w`) (`NeumannPlumbingGraph.intersectionMatrix`). Prove,
for `Γ` without arrows and with all genera `≥ 0`, `H₁(M(Γ); ℤ) ≅ coker A_Γ ⊕ H₁(Γ; ℤ) ⊕ ℤ^{2 Σ g_v}`,
from §4.4 and the homology identity of §2.4 (each vertex relation is `e_v h_v + Σ_e ε_e h_{tgt e} = 0`).
In particular `M(Γ)` is a rational homology sphere exactly when `Γ` is a forest, all `g_v = 0` and
`det A_Γ ≠ 0`, and then `|H₁| = |det A_Γ|` (Némethi–Szilárd [NS12], Proposition 4.4.2, for
negative definite `A_Γ`).

**Checks.**
- *E₈.* `TauCeti.e8Plumbing` has `det = 1`, so its manifold,
  the Poincaré sphere, is a homology sphere.
- *Sign convention.* Gluing by `φ(σ₁) = ε h₂`, `φ(h₁) = ε σ₂` instead of Convention 9 would put
  `−ε` off the diagonal; on a tree the cokernel is unchanged, but on a triangle with all signs `+`
  and all weights `1` the matrix of Convention 9 has determinant `0` and the other `−4`.

*Needs:* §§4.4, 5.2; Mathlib `Matrix.det`.

### 5.4 Seifert manifolds as star-shaped plumbings

For `x = α/β > 1` write the negative continued fraction `α/β = [c₁, …, c_s]⁻ = c₁ − 1/(c₂ − ⋯)` with
`cⱼ ≥ 2`. Prove: a chain of vertices of weights `−c₁, …, −c_s` attached to a vertex realizes a
fibred solid torus with Seifert pair given by `α/β`; hence `M(g; 0; (1, b), (α₁, β₁), …)`
(normalized, `k` exceptional fibres) is the plumbing on the star with centre of genus `g` and
weight `−(b + k)` and legs from `αᵢ/(αᵢ − βᵢ)` (in CombinatorialHeegaardFloer's variables of Convention 8, legs from `αᵢ/βᵢ`), and
`e` is the Schur complement of the legs in `A_Γ` (Némethi–Szilárd [NS12], §5.3.5, (5.3.6)–(5.3.7)).
This is the topological statement whose
combinatorial side is CombinatorialHeegaardFloer §4.7.

**Checks.**
- *E₈.* The star with centre `−2` and legs `[2]`, `[2, 2]`, `[2, 2, 2, 2]` is `TauCeti.e8Plumbing`
  and gives `Σ(2, 3, 5)` with `e = −1/30`.

*Needs:* §§2.6, 5.2, 5.3; CombinatorialHeegaardFloer Convention 9, §4.7.

### 5.5 Every graph manifold is plumbed

Prove: an edge with gluing matrix of fibre intersection number `p ≥ 1` is realized by a chain of
genus-zero vertices given by a continued fraction of the matrix entries; exceptional fibres become
legs (§5.4); hence every oriented graph manifold, closed or with boundary sections, is `M(Γ)` for a
plumbing graph with arrows (the arrows carry the boundary sections). The gluing matrix of a chain
is computed by continued fractions in Neumann [Neu81], Lemmas 5.2 and 5.3, as cited in Shirane
[Shi24], proof of Lemma 3.8.

*Needs:* §§4.3, 5.2, 5.4.

### 5.6 The moves

Neumann's full list of moves R0–R8 ([Neu81], Proposition 2.1, as cited in Shirane [Shi24], §2.2)
includes moves that create or absorb vertices of negative genus, among them R2 (`ℝP²`-absorption)
and R4 (unoriented handle absorption) (Van Why [VW25], §2.4). For every plumbing graph of §5.1
without arrows, whatever its genera, prove that each of R0–R7 preserves `M(Γ)` up to
orientation-preserving homeomorphism; the reduction to normal form in §6.4 needs R2. In R2
([VW25], §2.4, item (2)), a genus-`0` vertex of weight `δ` with exactly three edges, one to a vertex
`v` and one to each of two genus-`0` leaves of weights `2δ₁`, `2δ₂` (`δᵢ = ±1`,
`δ = (δ₁ + δ₂)/2`), is deleted with the two leaves, and the surface of `v` is replaced by its
connected sum with `ℝP²`, the weight of `v` unchanged. Route: the three deleted vertices plumb to
the twisted `I`-bundle `K` over the Klein bottle, fibred over the disc with two cone points of
order `2`, with relative Euler number `δ − (δ₁ + δ₂)/2 = 0` at the edge to `v`. So the section of
`K` at that edge is its rational longitude (§§1.2, 2.4), which is the fibre of the fibration of `K`
over the Möbius band, and Convention 9 glues the fibre of `v` to it. Convention 9 glues the section
of `v` to a fibre of the first fibration, which bounds a horizontal Möbius band of the second, so
the weight is kept (§§2.5, 2.8). The oriented calculus that
Némethi–Szilárd [NS12], §4.2.1, select from it is for graphs whose vertices all have genus `≥ 0`
([NS12], §4.1.1). For such graphs, prove that each of its moves preserves `M(Γ)` up to
orientation-preserving homeomorphism: R0(a) (reverse the signs of the non-loop edges
at a vertex), R0(b)′, R1 (blowing down a `±1` vertex of genus `0` and valence at most two), R3
(`0`-chain absorption), R5 (oriented handle absorption), R6 (splitting), R7 (Seifert graph
exchange) and R2/4 (unoriented handle absorption followed by two `ℝP²`-extrusions); for graphs with
arrows, also the arrow rules of [NS12], §4.2.8, and R8 (annulus absorption), the latter for `M(Γ)`
with the sections at the arrows forgotten, as for the dash-arrows of [NS12], §4.2.8: with the
sections kept, absorbing a genus-`0` leaf `w` with one arrow into its neighbour `v` leaves the
arrow's slope at distance `|e_w|` from the fibre of `v`, a boundary section only when
`|e_w| = 1`. For blowing down a `ε` vertex (`ε = ±1`, genus `0`) of valence one or two in a tree,
the neighbours' weights change by `−ε`.

**Checks.**
- *Blow-down.* The chain `(−1)` gives `S³`, the empty graph's manifold; the chain `(−2, −1)` blows
  down to `(−1)`, both `S³`.

*Needs:* §§5.2, 1.2, 1.4, 2.4, 2.5, 2.8.

## Layer 6: Waldhausen's classification and the JSJ decomposition

### 6.1 Graph manifolds and JSJ pieces

Define a *graph torus decomposition* of `M` (`IsGraphTorusDecomposition`): a finite family of
disjoint locally flat incompressible tori every connected component of whose complement is Seifert
fibred, the shape of `TauCeti.IsTorusDecomposition` without atoroidal pieces; it is *minimal*
(`IsMinimalGraphTorusDecomposition`) when no proper subfamily is one. Prove, under the hypothesis
`TauCeti.JSJTheorem` for closed `M` and under the relative JSJ theorem of GeometricTopology 8.5.1
with boundary, as Tau Ceti's `TauCeti.JSJTheorem.exists_isJSJDecomposition` is stated: a compact
orientable irreducible 3-manifold with incompressible (possibly empty) torus boundary is a graph
manifold exactly when every piece of its JSJ decomposition is Seifert fibred, and exactly when it
has a graph torus decomposition. The pieces of a graph torus decomposition are interiors of
compact pieces, compared with them by §2.1's interior comparison in both directions; conversely
the boundary tori of the pieces of a decomposition (§4.1) that lie in the interior of `M` are a
family of disjoint tori, which, after discarding compressible tori and amalgamating (§4.3), is a
graph torus decomposition. A minimal graph torus decomposition is a minimal family of Hatcher
[Hat], Theorem 1.9, the JSJ theorem in the form with Seifert fibred or atoroidal pieces: a proper
subfamily leaves a dropped torus in a piece that is not Seifert fibred, by minimality, and not
atoroidal, since that torus is incompressible and, by minimality, parallel neither to another torus
of the family nor to `∂M`. The uniqueness there carries its pieces onto the JSJ pieces.
`Suggested.lean` states the closed case as
`isGraphManifold_iff_of_isJSJDecomposition` and
`isGraphManifold_iff_exists_isGraphTorusDecomposition`.

**Checks.**
- *Glued trefoil exteriors* (GeometricTopology 8.5's Check): a graph manifold with one JSJ torus.
- *Hyperbolic.* A closed hyperbolic manifold is not a graph manifold.

*Needs:* §§2.1 (interior comparison), 4.1, 4.3; Tau Ceti `TauCeti.JSJTheorem`,
`TauCeti.JSJTheorem.exists_isJSJDecomposition`, `TauCeti.IsJSJDecomposition`,
`TauCeti.IsTorusDecomposition`, `TauCeti.IsLocallyFlat`, `TauCeti.IsIncompressible`;
GeometricTopology 8.5, 8.5.1 (the statements of the JSJ theorems).

### 6.2 Uniqueness of the minimal decomposition

Uniqueness is stated for decompositions by tori (§6.1), in which a torus bundle over the circle
with Anosov monodromy has one torus and one piece, an open `T² × (0, 1)`; the pieces of §4.1 would
subdivide it. Prove Waldhausen's theorem [Wal67, II, (8.1) Satz]: if `M` is a compact orientable
irreducible graph manifold with incompressible boundary, any two minimal graph torus
decompositions are carried onto each other by an ambient isotopy (relative to `∂M`), and when `M`
is not Seifert fibred the tori of a minimal one are the JSJ tori and the datum (§4.2) obtained by
cutting along them, with a loop at each piece glued to itself, is reduced (§4.3). When
`M` is Seifert fibred the minimal decomposition is empty. Every homeomorphism between two such
manifolds that are not Seifert fibred is isotopic to one carrying the tori of a minimal
decomposition to those of a minimal decomposition and fibre-preserving on every piece whose Seifert
fibration is unique up to isotopy, that is, on every piece other than `T² × (0, 1)` and the twisted
`I`-bundle over the Klein bottle ([Wal67], II, (10.1) Satz, whose exceptions with nonempty boundary
are these two and the solid tori; GeometricTopology 8.4 lists the pieces with several fibrations
up to fibre-preserving homeomorphism). Under the hypothesis
`TauCeti.JSJTheorem`, `Suggested.lean` states the closed case of the uniqueness as
`exists_ambientIsotopy_of_isMinimalGraphTorusDecomposition`.

*Needs:* §§4.3, 6.1; Tau Ceti `TauCeti.AmbientIsotopy`, `TauCeti.JSJTheorem`; GeometricTopology
8.4 (uniqueness of Seifert fibrations), 8.5.1.

### 6.3 Classification

Define the decorated graph of a reduced datum (§4.3) with chosen sections: its graph, the
normalized Seifert invariants of the pieces relative to the sections (§2.6), and the gluing
matrices (§4.3). Prove Waldhausen's classification ([Wal67, II, (9.4) Satz]) for graph manifolds
that are neither Seifert fibred nor torus bundles over the circle: two such manifolds with reduced
data are orientation-preservingly homeomorphic exactly when their decorated graphs are related by
an isomorphism of graphs, changes of sections (§4.3), reversal of the fibre orientation of a piece,
and, on a twisted `I`-bundle over the Klein bottle, exchange of its two Seifert fibrations.
Waldhausen excludes the torus bundles, whose classification is that of their monodromies (§3.4),
and the Seifert fibred spaces over `S²` with three exceptional fibres and over `ℝP²` with one
([Wal67, II, (9.1)]). Every Seifert fibred space is left to §2.6 and GeometricTopology 8.4; its
one-vertex graph depends on the fibration when the fibration is not unique (Hatcher [Hat],
Theorem 2.3 (c)–(e)). As a corollary of GeometricTopology 8.3's
`waldhausen_theorem`, closed irreducible graph manifolds that are not Seifert fibred are
determined by their fundamental groups.

**Checks.**
- *Two fibrations of `S³`.* The Hopf fibration gives the one-vertex graph `M(0; 0; (1, 1))` with
  `e = −1`, and the weighted fibration of §3.3 with `p = 2`, `q = 3` gives `M(0; 0; (2, 1), (3, −1))`
  with `e = −1/6`; no move relates them, although both are `S³`.

*Needs:* §§2.6, 4.3, 4.5, 6.2; GeometricTopology 8.3, 8.4.

### 6.4 Neumann's theorem and the normal form

Prove Neumann's theorem [Neu81] for plumbing graphs whose vertices all have genus `≥ 0`: closed
plumbed manifolds `M(Γ)`, `M(Γ')` are orientation-preservingly homeomorphic exactly when `Γ` and
`Γ'` are related by the moves of the oriented calculus of §5.6 and their inverses ([Neu81],
(3.2)(i), as cited in [NS12], §§4.1.1 and 4.2.1). Prove the normal form for every plumbing graph
of §5.1 without arrows, whatever its genera: every such graph reduces to Neumann's normal form by
the moves R0–R7 of §5.6 and their inverses ([Neu81], §4 and Theorem 4.1), and two graphs in normal
form give orientation-preservingly homeomorphic manifolds exactly when they are isomorphic
([Neu81], Theorem 4.2), as restated in Van Why [VW25], Definition 2.14, Lemma 2.16 and Theorem
2.17, whose statement leaves the orientation implicit. The normal form of a graph whose genera are
all `≥ 0` can have a vertex of negative genus. The proof consumes Waldhausen's classification
(§6.3) through §5.5.

**Checks.**
- *Orientation.* The chains `(−4, −2)` and `(−2, −2, −3)` are in normal form and not isomorphic.
  They give `L(7, 2)` and `L(7, 5)` (`7/2 = 4 − 1/2`, `7/5 = 2 − 1/(2 − 1/3)`; [VW25],
  Lemma 2.12), which are homeomorphic by an orientation-reversing map, `5 ≡ −2 (mod 7)`, and not
  by an orientation-preserving one, `5 ≢ 2, 4 (mod 7)`.
- *Negative genus.* Join a vertex of genus `1` and weight `k` to a genus-`0` vertex of weight `−1`
  carrying two genus-`0` leaves of weight `−2`. All genera are `≥ 0`, and R2 (`δ₁ = δ₂ = −1`)
  turns the graph into one vertex of genus `−3` (the connected sum of the torus with `ℝP²`, which
  has three cross-caps) and weight `k`. That graph has no edge and is in normal form ([VW25],
  Definition 2.14), so it is the normal form; the oriented calculus keeps all genera `≥ 0` and
  never reaches it.

*Needs:* §§5.5, 5.6, 6.2, 6.3.

## Scope and ownership

This roadmap owns: intersection numbers on oriented tori, boundary tori of 3-manifolds, and the
manifold structure, boundary, isotopy invariance and orientations of gluings of 3-manifolds along
boundary tori (Layer 1); Seifert fibred spaces with boundary: boundary structure, the comparison of
Seifert fibrations of a compact piece and of its interior,
Seifert pairs of the models `V(p, q)`, sections, boundary sections, the relative Euler number with its
change of section, filling, homology and additivity properties, the classification relative to
boundary sections and the dictionary with GeometricTopology 8.4's invariants, `π₁` and `H₁` of
Seifert pieces, and the horizontal-surface criterion (Layer 2); the Seifert structures of products,
cable spaces, torus-knot exteriors relative to boundary sections and mapping tori of periodic maps,
and Moser's Seifert and reducible fillings (Layer 3);
graph-manifold decompositions, gluing data, gluing matrices, `H₁` and the graph-of-groups `π₁`
(Layer 4); Neumann plumbing graphs, plumbed 3-manifolds, their homology and the moves (Layer 5);
graph torus decompositions, the characterization by JSJ pieces, Waldhausen's uniqueness and
classification and Neumann's theorem (Layer 6).

It does not own: the base orbifold, closed classification and uniqueness of fibrations
(GeometricTopology 8.4); torus knots, satellites and the exterior (GeometricTopology 4.11, 5.1);
the JSJ theorem and Waldhausen's theorem on Haken manifolds (statements GeometricTopology 8.3, 8.5,
8.5.1; proofs of the JSJ theorems, the GeometricTopologyPartII roadmap, Layer 8, which Layer 6
here takes as hypotheses and does not consume); smooth gluing (GeometricTopology 1.3); graphs of
groups (FreeGroupsAndLimitGroups Layer 4); pre-graphs of groups, van Kampen for graphs of spaces,
and the quotient spaces, bicollared seams and van Kampen theorems of topological gluing along
collared pieces (the GraphsOfSpaces roadmap, Layer 1 and §§3.3, 6.2); linear representatives of torus mapping classes, torus bundles and their monodromy
classification (the SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap, Layer 4);
four-dimensional plumbings and the identification of `M(Γ)` as their boundary (the
GeometricTopologyPartII roadmap, §12.2); the torus-knot exteriors as Seifert fibred spaces with
two exceptional fibres (GeometricTopology 8.4) and Moser's lens-space criterion (GeometricTopology
5.4); the combinatorial star plumbing of Seifert data and lattice homology of plumbings
(CombinatorialHeegaardFloer, Convention 9 and Layer 4).

**Downstream consumers.**

- The TanglesLongKnotsAndSatellites roadmap leaves to this roadmap the Seifert fibred structures
  of cable spaces and torus-knot exteriors (§§3.2–3.3) and graph manifolds; its own cable spaces
  carry no Seifert structure.
- The GeometricTopologyPartII roadmap consumes §§5.1–5.6 (plumbing graphs, `M(Γ)`,
  the intersection matrix, star-shaped plumbings and the moves) for its four-dimensional plumbing
  (its Layer 12), and §§3.2–3.3 as Checks in its Layers 8 and 9.
- CombinatorialHeegaardFloer §4.7's Seifert-fibered plumbings are, by §5.4, plumbing presentations
  of the Seifert manifolds of their data.

## Exact supplier contracts

### From Mathlib

`ModelWithCorners.boundary`, `ModelWithCorners.isClosed_boundary`, `EuclideanHalfSpace`,
`modelWithCornersEuclideanHalfSpace` (`𝓡∂`), `Homeomorph`, `Topology.IsClosedEmbedding`,
`Monoid.PushoutI`, `HNNExtension`, `Matrix.det`, `SimpleGraph`, `Circle`.

### From Tau Ceti

`TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertFibered`, `TauCeti.IsSeifertChart`,
`TauCeti.SolidTorus`, `TauCeti.SolidTorus.fiberSetoid`,
`TauCeti.SolidTorus.isSeifertFibration_fiberSetoid`, `TauCeti.SolidTorus.nonempty_homeomorph_circle`,
`TauCeti.isSeifertFibration_ker_fst`, `TauCeti.isSeifertFibered_prod_circle`,
`TauCeti.IsCompactConnectedThreeManifold`, `TauCeti.HomologicalOrientation`,
`TauCeti.IsLocallyCollared.isCollared`, `TauCeti.IsCollar`, `TauCeti.BoundaryTorus`,
`TauCeti.BoundaryTorus.firstHomology`, `TauCeti.Slope`, `TauCeti.Slope.congr`,
`TauCeti.FramedBoundaryTorus`, `TauCeti.DehnFilling`, `TauCeti.IsSolidTorusNeighborhood.fillingSlope`,
`TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`, `TauCeti.knotExterior`,
`TauCeti.torusKnot`, `TauCeti.rightHandedTrefoil_eq_torusKnot`, `TauCeti.MappingTorus`,
`TauCeti.MappingTorus.proj`, `TauCeti.SerreGraph`, `SimpleGraph.toSerreGraph`,
`TauCeti.SerreGraph.exists_spanningTree`, `TauCeti.GraphOfGroups`, `TauCeti.GraphOfGroups.π₁Tree`,
`TauCeti.GraphOfGroups.segment`, `TauCeti.GraphOfGroups.loop`, `TauCeti.PlumbingGraph`,
`TauCeti.PlumbingGraph.intersectionMatrix`, `TauCeti.e8Plumbing`, `TauCeti.JSJTheorem`,
`TauCeti.JSJTheorem.exists_isJSJDecomposition`, `TauCeti.IsJSJDecomposition`,
`TauCeti.IsTorusDecomposition`, `TauCeti.IsLocallyFlat`,
`TauCeti.IsIncompressible`, `TauCeti.IsSphereBoundsBall`, `TauCeti.AmbientIsotopy`.

### From GeometricTopology

1.3 (smooth gluing, for comparison), 1.7 and 1.7.2 (compact surfaces, `Mod(T²) ≅ GL₂(ℤ)`), 4.11
(torus knots, cables), 5.1 (exteriors, preferred framing), 5.2 (Dehn filling), 5.4 (Moser's
lens-space criterion), 8.1 (Dehn's lemma),
8.3 (`waldhausen_theorem`), 8.4 (base orbifold, isolation of exceptional fibres, classification
without sections, horizontal and vertical surfaces, uniqueness of fibrations, torus-knot exteriors
as Seifert fibred spaces), 8.5 and 8.5.1 (the statements of the closed and relative JSJ
theorems, taken as hypotheses in Layer 6; the Check that Anosov torus bundles are not Seifert
fibred),
11.2 (topological, PL and smooth agree in dimension three).

### From AlgebraicTopology

1.3–1.4 (van Kampen), 2.6 (local systems), 3.4 (Mayer–Vietoris), 5.4 (torus homology), 6.3
(homological orientations and fundamental classes), 6.4 (Poincaré–Lefschetz duality).

### From FreeGroupsAndLimitGroups

4.1 (graphs of groups, the segment and the loop, implemented as `TauCeti.GraphOfGroups`,
`TauCeti.GraphOfGroups.segment`, `TauCeti.GraphOfGroups.loop`), 4.2 (`π₁` via a maximal tree), 4.3
(normal form, injectivity of vertex groups), 4.5 (amalgams and HNN extensions), 4.7 (the
Bass–Serre tree).

### From GraphsOfSpaces

Layer 1 (pre-graphs of groups with arbitrary edge homomorphisms and their `π₁Tree`), §3.3 (van
Kampen for graphs of spaces: the fundamental group of the total space is that of the induced
pre-graph of groups, with no injectivity hypothesis), §5.1 (with `π₁`-injective edge maps the
vertex groups inject), §6.1 (a space split along a bicollared subspace has the `π₁` of the dual
graph of groups, whose vertex groups are those of the complementary components), used in §4.5;
§6.2 (the glued space `glueAlong` and self-gluing `selfGlue` of collared maps with their bicollared seams; `π₁` of a gluing is the `Monoid.PushoutI`, of a
self-gluing the generalized HNN group), used in §1.3.

### From SurfaceBundlesAndMappingClassGroupsOfSpheres

§4.1 (torus homeomorphisms are isotopic to linear maps), §4.4 (torus bundles over the circle and
their classification by monodromy up to conjugacy and inversion). Used in §3.4.

### From CombinatorialHeegaardFloer

Convention 9 (normalized Seifert data and the star plumbing), translated by Convention 8 and used
in §§2.6 and 5.4; §4.7 (the plumbing graph of normalized Seifert data), whose manifold §5.4
identifies.

## References

- [Hat] A. Hatcher, *Notes on Basic 3-Manifold Topology*: §1.2, Theorem 1.9 (§6.1), Proposition
  1.12 (§2.1), pp. 22–23 (§2.8); §2.1, Proposition 2.1 and its proof (§§2.4, 2.6), Proposition 2.2
  (§2.8), Theorem 2.3 (§§4.3, 6.3); §2.2, Theorem 2.6 (§3.4).
- [JN83] M. Jankins, W. D. Neumann, *Lectures on Seifert manifolds*, Brandeis Lecture Notes 2, 1983:
  §1, Theorem 1.5 (§2.6).
- [Mos71] L. Moser, *Elementary surgery along a torus knot*, Pacific J. Math. 38 (1971), 737–745:
  Propositions 3.1, 3.2 and 4 (§3.3).
- [NS12] A. Némethi, Á. Szilárd, *Milnor fiber boundary of a non-isolated surface singularity*,
  Lecture Notes in Math. 2037, Springer, 2012; arXiv:0909.0354 (section numbering of the arXiv
  version): §4.1.2 (the plumbing construction) (§5.2), Proposition 4.4.2 (§5.3), §5.3.5 (§5.4),
  §4.1.1 (orientable plumbing graphs, genera `≥ 0`), §4.2.1 (the oriented plumbing calculus and
  its sufficiency), §4.2.8 (arrows) (§§5.6, 6.4).
- [Neu81] W. D. Neumann, *A calculus for plumbing applied to the topology of complex surface
  singularities and degenerating complex curves*, Trans. Amer. Math. Soc. 268 (1981), 299–344.
- [NR78] W. D. Neumann, F. Raymond, *Seifert manifolds, plumbing, μ-invariant and orientation
  reversing maps*, in Algebraic and Geometric Topology, Lecture Notes in Math. 664, Springer, 1978,
  163–196.
- [Sco83] P. Scott, *The geometries of 3-manifolds*, Bull. London Math. Soc. 15 (1983), 401–487:
  §3, Theorem 3.6 (§2.7).
- [Shi24] T. Shirane, *A note on combinatorial type and splitting invariants of plane curves*,
  arXiv:2409.07915: §2.2, citing [Neu81], Proposition 2.1, for the moves R0–R8 (§5.6); proof of
  Lemma 3.8, citing [Neu81], Lemmas 5.2 and 5.3, for the gluing matrix of a chain (§5.5).
- [VW25] R. R. Van Why, *Non-affine Stein manifolds and normal crossing divisors*,
  arXiv:2507.22290: §2.4 (the moves R2 and R4) (§5.6); Lemma 2.12, Definition 2.14, Lemma 2.16,
  Theorems 2.9 and 2.17, restating [Neu81], §4, Theorems 3.1, 4.1 and 4.2 (§6.4).
- [Wal67] F. Waldhausen, *Eine Klasse von 3-dimensionalen Mannigfaltigkeiten I, II*, Invent. Math.
  3 (1967), 308–333; 4 (1967), 87–117: the definition (I, introduction), II, (6.2) (§4.3), II,
  (8.1) and (10.1) Satz (§6.2), II, (9.1) and (9.4) Satz (§6.3).
