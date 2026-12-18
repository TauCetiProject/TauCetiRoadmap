# Roadmap: geometric topology, Part II

**Summary.** This roadmap proves the theorems of three-manifold topology that the
[GeometricTopology](../GeometricTopology/README.md) roadmap states and leaves to "GeometricTopology,
Part II", and builds the deformation theory and character-variety theory those proofs need.

The first headline is **Thurston's hyperbolic Dehn surgery theorem.** Let `M` be a connected
orientable complete hyperbolic `3`-manifold of finite volume, the interior of a compact `M̄` whose
boundary consists of tori `T₁, …, T_k`. Then each `T_i` carries a finite set `E_i` of slopes such
that every Dehn filling of `M̄` along slopes `s_i ∉ E_i` on some of the tori, the other tori left
open, has a complete hyperbolic metric of finite volume, of volume strictly less than `vol(M)` and
converging to `vol(M)` as the slopes leave every finite set. The proof goes through the
**deformation space**: near the holonomy of the complete structure, the representations of
`π₁(M)` into `PSL₂(ℂ)` up to conjugacy form a complex manifold of dimension `k`, on which the
logarithms `u_i`, `v_i` of the eigenvalue ratios of a meridian and a longitude of each cusp are
holomorphic, the `u_i` are coordinates, and every nearby representation is the holonomy of an
incomplete hyperbolic structure whose completion is governed by the **generalized Dehn surgery
coefficients** `(p_i, q_i)` with `p_i u_i + q_i v_i = 2πi`. The key analytic input is the
**Neumann–Zagier lemma**: `v_i` is an odd holomorphic function of `u` whose linear part is
`τ_i u_i`, where `τ_i` is the **cusp shape** of the `i`-th cusp, the ratio of the longitude to the
meridian translation of its Euclidean torus, a complex number with nonzero imaginary part.

The second headline is the **Culler–Shalen theory** of the `SL₂(ℂ)` character variety `X(Γ)` of a
finitely generated group `Γ`, applied to `3`-manifold groups. For `M` as above, the irreducible
component `X₀` of `X(π₁ M)` containing the character of a lift of the holonomy, the **canonical
component**, has dimension exactly `k`, and for every nontrivial peripheral element `γ` the trace
function `I_γ` is nonconstant on `X₀`. An ideal point of a curve in `X(π₁ M)` gives an action of
`π₁(M)` on the tree of `SL₂` of a discretely valued field and hence an essential surface in `M`.
From this follow the **Culler–Shalen seminorm** on `H₁(∂M̄; ℝ)`, the **cyclic surgery theorem** of
Culler, Gordon, Luecke and Shalen (if `M̄` has one torus boundary component and is not Seifert
fibred, two slopes with cyclic fillings have distance at most one), and the **A-polynomial** of
Cooper, Culler, Gillet, Long and Shalen, whose Newton polygon has boundary slopes as the slopes of
its sides. Two-bridge knots, and the double twist knots `J(k, l)` in particular, are the worked
examples: from Riley's normal form and Riley polynomial (owned, with the groups of `J(k, l)`, by the
TanglesLongKnotsAndSatellites roadmap) this roadmap derives the character curves, the
explicit curves for the trefoil, the figure-eight knot and `J(4, ±2)`, and the theorems of
Macasieb, Petersen and van Luijk on the irreducibility and genus of the character varieties of
`J(k, l)`.

The remaining layers prove the other theorems GeometricTopology states and assigns to this
roadmap: the complement form of the **Gordon–Luecke theorem** (knots in `S³` are determined by
their complements), from the theorem that a nontrivial knot in `S³` has no nontrivial `S³` filling
proved in the DehnSurgeryIntersectionGraphs roadmap; the **JSJ theorem** in its closed and relative
forms, with Waldhausen's theorem that homotopic homeomorphisms of a Haken manifold are isotopic and
its case `π₀ Diff(T³) = GL₃(ℤ)`; the **classification of lens spaces** up to diffeomorphism in
every odd dimension (`L(m; q₁, …, q_n)` and `L(m; q′₁, …, q′_n)` are diffeomorphic exactly when
`q′_j ≡ ±a q_{σ(j)}` for a unit `a` and a permutation `σ`) by Reidemeister–Franz–de Rham torsion,
and up to homeomorphism in dimension three, where `L(p, q) ≅ L(p, q')` only if
`q' ≡ ±q^{±1} mod p`; the **Thurston norm** on `H₂(M, ∂M; ℝ)`,
its polyhedral unit ball and fibred faces, the Euler class of a foliation and **Thurston's Euler
class inequality** for taut foliations of irreducible manifolds; and **plumbing in
dimension `2n`**: the plumbing of `n`-disc bundles over closed `n`-manifolds along a graph, its
homotopy type, its `(−1)ⁿ`-symmetric intersection form `A_Γ` and the recognition of its boundary
as a homotopy sphere when the graph is a unimodular tree of spheres and `n ≥ 3`; in dimension four,
plumbing along Neumann's graphs, whose boundary is the plumbed graph manifold, with knot traces and
Piccirillo's theorem that the Conway knot is not slice.

Two general theories are stated once here in their natural generality and specialized. Layer 1
proves development, holonomy and the **Ehresmann–Thurston principle** for `(G, X)`-structures on
arbitrary manifolds, with hyperbolic `3`-manifolds and `(PSL(2, ℂ), ℍ³)` as the instance; the
developing-map comparisons of GeometricTopology 7.1 and 8.6 (complete hyperbolic manifolds, the
eight geometries) are instances of its completeness statement. Layer 2's trace generation is the
case `SL₂` of the theorems of Procesi, Razmyslov, Donkin and Zubkov on invariants of matrix tuples
for every `n`, which it consumes from SchurWeyl Layer 10.

In Tau Ceti this roadmap builds on GeometricTopology, whose Layers 5, 7 and 8 supply Dehn filling,
hyperbolic manifolds, Mostow–Prasad rigidity, cusp lattices, incompressible surfaces and Haken
hierarchies, and which consumes every proof made here as stated; on
[SurfaceGroupCharacterVarieties](../SurfaceGroupCharacterVarieties/README.md), whose
representation schemes and affine quotients are the carriers of the character variety and whose
Layer 0 supplies the `SL₂`
trace identities; on SchurWeyl Layer 10 for the generation of
invariants of matrix tuples by traces and characteristic coefficients, for every `n` and over every
ring; on
[IntegralHeckeAndGaloisDeterminants](../IntegralHeckeAndGaloisDeterminants/README.md) for the
realization of determinants and pseudocharacters by semisimple representations; on the TanglesLongKnotsAndSatellites roadmap
for the double twist knots, their groups and Riley's normal form and polynomial; on
[KleinianGroups](../KleinianGroups/README.md) for the action of `PSL₂(ℂ)` on hyperbolic space; on
[AlgebraicCurves](../AlgebraicCurves/README.md) for places, degrees and genera of function fields;
and on the GraphManifolds roadmap for plumbed three-manifolds. The
FourDimensionalTorusSurgery roadmap consumes Layer 8's theorem on the mapping
classes of `T³`, and Layer 8's JSJ theorems discharge the hypotheses of the GraphManifolds
roadmap's Layer 6.

Layer 1 sets up `(G, X)`-structures, developing maps, holonomy and the Ehresmann–Thurston
principle in general, then hyperbolic structures on compact cores, lifting to `SL(2, ℂ)` and the
cusp invariants. Layer 2 builds the `SL₂(ℂ)` and `PSL₂(ℂ)` character varieties of
finitely generated groups, identifies the points of the `SL₂` affine quotient over any algebraically
closed field with semisimple classes and with determinant-one trace functions, and specializes to
`3`-manifold and knot groups. Layer 3 proves Thurston's
dimension theorem and the properties of the canonical component. Layer 4 proves the hyperbolic
Dehn surgery theorem, the Neumann–Zagier lemma, the volume statements and the nonconstancy of
peripheral trace functions. Layer 5 is Culler–Shalen theory, Layer 6 the A-polynomial, and Layer 7
works out two-bridge and double twist knots. These seven layers form one development, in this
order. Layer 8 (the JSJ theorems and Waldhausen's isotopy theorem) needs only GeometricTopology
Layers 8 and 11 in §§8.1–8.2, and in §8.3 also GeometricTopology 1.7.2 and the CerfTheory
roadmap. Layer 9.1 (the cyclic surgery theorem) needs Layers 5 and 8 and, for the hyperbolicity
of atoroidal pieces, geometrization as GeometricTopology 8.6 states it; Layer 9.2 (the complement
form of the Gordon–Luecke theorem) needs only GeometricTopology 8.1 and the
DehnSurgeryIntersectionGraphs roadmap. Layer 10 (lens spaces in every odd dimension) needs GeometricTopology 5.4.2 and 11.2
and MorseNovikov's torsion. Layer 11
(Thurston norm and foliations) needs GeometricTopology 5.4.1 and Layer 10 there, and
CharacteristicClasses C2. Layer 12 (plumbing in dimension `2n` and traces) needs CharacteristicClasses C2 and
SmoothBundlesConnections for disc bundles, the GraphManifolds roadmap and FourManifolds 1.4 for the
four-dimensional instance and, for its trace application, the EquivariantKhovanovHomology roadmap.

## Conventions

- **Manifolds and fillings.** Manifolds, closed manifolds, slopes, framings, exteriors and Dehn
  fillings are GeometricTopology's (its Conventions and Layer 5): a knot is
  `TauCeti.SmoothCircleEmbedding`, a filling is `TauCeti.DehnFilling h s Y` for a solid-torus
  neighbourhood `h : TauCeti.IsSolidTorusNeighborhood K Φ` and a slope
  `s : TauCeti.Slope h.framedBoundaryTorus.H`, and the value of a slope in a framing is
  `h.framedBoundaryTorus.slopeEquiv s ∈ OnePoint ℚ`. For a compact `3`-manifold `M̄` with torus
  boundary components, a slope on `T_i` is a primitive class of `H₁(T_i; ℤ)` up to sign, and the
  distance `Δ(α, β)` of two slopes is the absolute value of their algebraic intersection number.
- **Cusped manifolds and compact cores.** "Cusped hyperbolic `3`-manifold" means a connected
  orientable `3`-manifold `M` with `TauCeti.IsFiniteVolumeHyperbolic (𝓡 3) M` and at least one end.
  GeometricTopology 7.3's thick–thin decomposition writes `M` as the interior of a compact `M̄`
  with torus boundary components `T₁, …, T_k`, the boundaries of disjoint horoball cusp
  neighbourhoods; `M̄` is the **compact core**, and `k` is the number of cusps. Theorems are stated
  for `M̄` and transported to `M` and back by the collar of GeometricTopology 1.1.
- **Hyperbolic space and the group.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ` with KleinianGroups'
  action of `SL(2, ℂ)` and `PSL(2, ℂ)` (Mathlib's `Matrix.SpecialLinearGroup (Fin 2) ℂ` and
  `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℂ`) by orientation-preserving isometries
  (KleinianGroups §§0.1–0.2), and `PSL(2, ℂ)` is identified with the orientation-preserving
  isometries of `ℍ³` (GeometricTopology 7.1). The sphere at infinity is `ℂ ∪ {∞}`, on which
  `[[a, b], [c, d]]` acts by `z ↦ (a z + b)/(c z + d)`. Every hyperbolic structure on an oriented
  manifold is oriented compatibly, so its developing map preserves orientation and its holonomy
  takes values in `PSL(2, ℂ)`.
- **Peripheral data.** Each boundary torus `T_i` comes with a basepoint path to the basepoint of
  `M̄`, so `π₁(T_i)` is a subgroup `P_i ≤ π₁(M̄)` (well defined up to conjugacy), and an ordered
  basis `(μ_i, λ_i)` of `H₁(T_i; ℤ) = P_i`, the **meridian** and **longitude**. Tori are oriented
  as boundaries of `M̄` with the **outward normal first**. For a general cusped manifold the basis
  is taken positive: `μ_i · λ_i = +1`. For a knot in `S³`, and wherever a preferred longitude is
  used, the basis is the standard pair `(μ, λ_std)` of GeometricTopology 5.1's meridian and
  preferred longitude, and this pair is *negative*: `μ · λ_std = +1` on the boundary of the
  tubular neighbourhood (at the torus `r = ε` about the oriented `z`-axis, `(∂_r, ∂_φ, ∂_z)` is a
  positive frame), hence `μ · λ_std = −1` on `∂M̄` oriented outward normal first. Statements below
  about a basis `(μ_i, λ_i)` hold for either sign unless they say otherwise; the sign is carried by
  the cusp shape.
- **Holonomy parameters.** For a representation `ρ : π₁(M̄) → SL(2, ℂ)` whose restriction to `P_i`
  is not `±` a parabolic group, `ρ(μ_i)` and `ρ(λ_i)` commute and have a common eigenvector; their
  eigenvalues on it are `m_i` and `ℓ_i`. The **complex lengths** are `u_i = 2 log m_i` and
  `v_i = 2 log ℓ_i`, branches fixed in Layer 4.1 so that `u = v = 0` at the complete structure.
  Here `log` is Mathlib's `Complex.log` near `1`. `u_i` is the logarithm of the ratio of the two
  eigenvalues of `ρ(μ_i)`, the complex translation length of `ρ(μ_i)` along its axis.
- **Cusp shape.** At the complete structure, after conjugating so that `P_i` fixes `∞`, `μ_i` and
  `λ_i` act as translations `z ↦ z + a_i` and `z ↦ z + b_i`, and the **cusp shape** is
  `τ_i = b_i / a_i`, longitude over meridian. It is the reciprocal of GeometricTopology 7.3.1's
  Adams–Hildebrand–Weeks homological shape `a_i / b_i` (meridian over longitude). The sign of
  `Im τ_i` is the sign of `μ_i · λ_i` (§1.4). For a knot, `τ_std = λ_std / μ` has
  `Im τ_std < 0`: this is Hodgson–Masai's convention (Remark 2.1, for the standard orientation
  convention of a link complement in `S³` and of SnapPea; their footnote 1 notes that SnapPy's
  `cusp_info()` reports the conjugate `τ̄_std`).
- **Translation from a positive basis.** Neumann and Zagier work in a positive basis. For a knot
  this is `(μ, −λ_std)` (Hodgson–Masai, footnote 2, which records that Neumann–Zagier's basis is
  meridian and minus the longitude): its longitude parameter is `−v_std`,
  its cusp shape is `−τ_std`, of positive imaginary part, and its surgery coefficient `(p, q)` is
  the standard coefficient `(p, −q)`. Every formula quoted below from a positive basis is applied
  to a knot through this translation; formulas written with `|Im τ_i|` hold in either basis.
- **Generalized Dehn surgery coefficients.** `(p_i, q_i) ∈ ℝ² ∪ {∞}` is the solution of
  `p_i u_i + q_i v_i = 2πi` for `u_i ≠ 0`, and `∞` when `u_i = 0`. A coefficient with `p_i, q_i`
  coprime integers corresponds to the slope `p_i μ_i + q_i λ_i`. For a knot these are the standard
  coefficients, in `(μ, λ_std)`, as in GeometricTopology's slopes (`slopeEquiv`), SnapPy and
  Hodgson–Masai.
- **Character varieties.** For a finitely generated group `Γ`, `R(Γ)` is SurfaceGroupCharacterVarieties
  §4.1's representation scheme `Hom(Γ, SL₂)` over `ℚ` and `X(Γ)` the affine quotient
  `Hom(Γ, SL₂)//SL₂` of its §7.2, both of finite type. "The character variety" means the reduced
  scheme of `X(Γ)_ℂ`, and its points are identified with characters (Layer 2.1, which proves the
identification over every algebraically closed field, in every characteristic, for the affine
quotient over that field). For `γ ∈ Γ`,
  `I_γ : X(Γ) → 𝔸¹` is the trace function `χ ↦ χ(γ)`. Dimensions are Krull dimensions of
  irreducible components of the reduced scheme (Mathlib `ringKrullDim` of the coordinate ring of
  an affine irreducible component). The **classical topology** on `X(Γ)(ℂ)` is
  SurfaceGroupCharacterVarieties §7.2's.
- **Riley normal form.** Riley's matrices are the TanglesLongKnotsAndSatellites roadmap's (§6.4): `A(λ) = [[λ, 1], [0, λ⁻¹]]` and `B(λ, u) = [[λ, 0], [−u, λ⁻¹]]` with
  `tr(A B⁻¹) = 2 + u`. Following Macasieb–Petersen–van Luijk, §2.2.2, this roadmap writes `m = λ`
  and `r = u + 2 = tr(A B⁻¹)`, so `B = [[m, 0], [2 − r, m⁻¹]]`; the Riley polynomial `F` of that
  roadmap is read in the variables `(r, y)`, `y = m² + m⁻²`, by `u = r − 2`. Witness: at `r = 2`
  the matrix `B(m, 2) = diag(m, m⁻¹)` shares the eigenvector `e₁` with `A(m)`, and
  `A B⁻¹ = [[1, m], [0, 1]]` is parabolic.
- **Double twist knots.** `J(k, l)` is the TanglesLongKnotsAndSatellites roadmap's (Conventions and §§6.1–6.2), the knot of Macasieb–Petersen–van Luijk, Figure 1, with `k`
  and `l` half twists, right-handed for positive values; it is a knot exactly when `kl` is even,
  `J(k, l) = J(l, k)`, `J(−k, −l)` is the mirror of `J(k, l)`, `J(2, 2)` is the trefoil and
  `J(2, −2)` the figure-eight knot. Its group, for `l = 2n`, is `⟨a, b | a w_k^n = w_k^n b⟩` with
  `w_k = (a b⁻¹)^j (a⁻¹ b)^j` for `k = 2j` and `w_k = (a b⁻¹)^j a b (a⁻¹ b)^j` for `k = 2j + 1`
  (Macasieb–Petersen–van Luijk, (4)–(5); Hoste–Shanahan, *A formula for the A-polynomial of twist
  knots*, Proposition 1); `a` and `b` are meridians.
- **Plumbing graphs.** Plumbing graphs, their signs, genera, Euler numbers, intersection matrices
  and plumbed `3`-manifolds `M(Γ)` are the GraphManifolds roadmap's (§§5.1–5.3, with its
  Convention 9 for the edge gluing); Tau Ceti's `TauCeti.PlumbingGraph` is the case of genus `0`,
  all signs `+`, no arrows.

## Layer 1: `(G, X)`-structures and hyperbolic structures on compact cores

This layer states development, holonomy and the Ehresmann–Thurston principle once, for
`(G, X)`-structures on arbitrary manifolds, and takes hyperbolic `3`-manifolds, with
`(G, X) = (PSL(2, ℂ), ℍ³)`, as the instance used in the rest of the roadmap.

### 1.1 `(G, X)`-structures, developing maps and holonomy

Let a group `G` act on a topological space `X` by homeomorphisms, `X` locally path connected, with
the **unique extension property**: an element of `G` that fixes every point of a nonempty open subset
of `X` is the identity (Goldman, *Geometric Structures on Manifolds*, Chapter 5; it holds for a Lie group
acting faithfully and analytically on a connected analytic manifold, but not for `SL(2, ℂ)` on
`ℍ³`, where `−1` fixes every point). A **`(G, X)`-structure** on a
space `M` is a charted space over `X` whose transition maps lie in Tau Ceti's Thurston pseudogroup
`TauCeti.smulGroupoid G X`, that is `[ChartedSpace X M] [HasGroupoid M (TauCeti.smulGroupoid G X)]`
(Goldman, §5.1, a maximal `(G, X)`-atlas). A structure on a compact manifold `N` with boundary is
the germ of a structure on the interior of `N` extended by an open outer collar
(GeometricTopology 1.1). Prove the **development theorem** (Goldman, §5.2; Thurston, *Three-Dimensional Geometry and Topology*):

1. A simply connected `(G, X)`-manifold `M` has a **developing map** `D : M → X`, a local
   homeomorphism which near every point is a chart followed by the action of an element of `G`;
   for connected `M`, any two developing maps differ by postcomposition with a unique element of
   `G`. `Suggested.lean`: the predicate `IsDevelopingMap`, `exists_developingMap`,
   `exists_smul_of_isDevelopingMap`.
2. For a connected `(G, X)`-manifold `M` with universal cover `M̃ → M`, `M̃` carries the pulled-back
   structure, on which the deck group `π₁(M)` acts by `(G, X)`-automorphisms (Goldman, §5.2). There
   is a **developing pair** `(D, ρ)`, `D : M̃ → X` a developing map and `ρ : π₁(M) → G` the
   **holonomy**, with `D ∘ γ = ρ(γ) ∘ D`, unique up to `(D, ρ) ↦ (g ∘ D, g ρ g⁻¹)`. Conversely a
   `ρ`-equivariant local homeomorphism `M̃ → X` determines a unique structure on `M` with that
   developing pair.
3. Restriction to an open subset, or to a codimension-zero submanifold, restricts `D` and `ρ`; a
   covering of a `(G, X)`-manifold carries the pulled-back structure, with the restricted holonomy.
4. **Completeness.** If `X` is a simply connected manifold carrying a `G`-invariant Riemannian
   metric, every `(G, X)`-manifold inherits a metric locally isometric to `X`, and if that metric is
   complete then `D` is a diffeomorphism and `ρ` is injective with discrete image acting freely and
   properly discontinuously, so that `M ≅ X/ρ(π₁ M)` (Goldman, Chapter 8, through the theorem that a local isometry from a complete Riemannian manifold is a
   covering, RiemannianGeometry R4, item 3).

Item 4 contains, as instances, GeometricTopology 7.1's description of complete hyperbolic
`n`-manifolds as quotients `ℍⁿ/Γ` and GeometricTopology 8.6's comparison, for Thurston's eight
geometries, of `TauCeti.HasGeometricStructure` with complete metrics locally isometric to the model
space, which that roadmap proves through the developing map of the model geometry; they are cited
there and not restated here.

**The hyperbolic instance.** For a connected oriented `3`-manifold `N`, possibly with boundary, a
**hyperbolic structure** is a `(PSL(2, ℂ), ℍ³)`-structure, `PSL(2, ℂ)` acting on `ℍ³` by
orientation-preserving isometries (KleinianGroups §§0.1–0.2), which has the unique extension
property since an isometry of `ℍ³` fixing an open set is the identity. Its developing pair is
`D : Ñ → ℍ³`, `ρ : π₁(N) → PSL(2, ℂ)`. Prove that a hyperbolic metric (`TauCeti.HyperbolicMetric`)
on a manifold without boundary determines a hyperbolic structure by its local isometries to `ℍ³`,
and conversely; item 4 then makes `D` an isometry for a complete metric and `ρ` injective with
discrete image acting freely, recovering GeometricTopology 7.1's `M = ℍ³/Γ`. Two structures on a
compact `N` with the same developing pair are equal, and a structure is determined up to isotopy by
its developing pair up to the `PSL(2, ℂ)`-action.

**Checks.**
- *Unique extension is needed.* The pseudogroup of all smooth local diffeomorphisms of `ℝⁿ` does
  not have the unique extension property (Goldman, Chapter 5), and a simply connected smooth
  manifold has no "developing map" into `ℝⁿ` unless it immerses there: `S²` does not immerse in
  `ℝ²`.
- *Figure-eight knot.* GeometricTopology 7.3's structure on the figure-eight complement from two
  regular ideal tetrahedra has holonomy with image in `PSL(2, ℤ[ω])`, `ω = e^{2πi/3}` (Riley,
  *A quadratic parabolic group*, 1975), so it is a subgroup of finite index in the Bianchi group of
  KleinianGroups §3.4.
- *Incomplete structures exist.* The quotient of the universal cover of `ℍ³ ∖ {axis}` by the `ℤ²`
  generated by lifts of a loxodromic element and of an elliptic one of irrational angle, both with
  that axis, is an incomplete structure on `T² × (0, ∞)` whose holonomy has nondiscrete image.
- *Euclidean instance.* For `(G, X) = (ℝ², ℝ²)` acting by translations, the torus `ℝ²/Λ` has
  developing map the identity of `ℝ²` and holonomy the inclusion of the lattice `Λ`.

*Needs:* KleinianGroups §§0.1–0.2; GeometricTopology 1.1, 7.1; RiemannianGeometry R4 (item 3,
local isometries from complete manifolds are coverings); Mathlib
`IsCoveringMap`, `IsLocalHomeomorph`, `SimplyConnectedSpace`, `FundamentalGroup`, `ChartedSpace`,
`HasGroupoid`; Tau Ceti `TauCeti.smulGroupoid`, `TauCeti.hasGroupoid_smulGroupoid_iff`,
`TauCeti.exists_smul_eventuallyEq_chartAt`, `TauCeti.HyperbolicMetric`, `TauCeti.Isom`.

### 1.2 Lifting the holonomy to `SL(2, ℂ)`

Prove Culler's lifting theorem in the form needed: for a compact orientable `3`-manifold `N`, every
representation `π₁(N) → PSL(2, ℂ)` whose image is the holonomy of a hyperbolic structure lifts to
`SL(2, ℂ)`, and the lifts form a torsor under `Hom(π₁ N, {±1})` (Culler, *Lifting representations
to covering groups*, Adv. Math. 59 (1986); for the holonomy of a cusped hyperbolic structure,
Thurston's lifting theorem, Culler–Shalen, Proposition 3.1.1). Route: the obstruction is the pullback
of the class of the central extension `{±1} → SL(2, ℂ) → PSL(2, ℂ)` in `H²(π₁ N; ℤ/2)`, which
injects into `H²(N; ℤ/2)`; for a holonomy its image is the second Stiefel–Whitney class of the
flat `PSL(2, ℂ) = SO(3, ℂ)`-bundle, which the developing section reduces to `SO(3)` as the
oriented orthonormal frame bundle of `N`, so it is `w₂(TN)`, the obstruction to lifting that
frame bundle through `SU(2) = Spin(3) → SO(3)` (CharacteristicClasses C3.5), and `w₂(TN) = 0`
because an oriented `3`-manifold is parallelizable (TangentialBordism §8.4).

- For a knot exterior the obstruction group `H²(π₁; ℤ/2)` vanishes, so every representation into
  `PSL(2, ℂ)` lifts.

**Checks.**
- *A nonliftable representation.* `ℤ/2 × ℤ/2 → PSL(2, ℂ)` sending the generators to the images of
  `[[i, 0], [0, −i]]` and `[[0, 1], [−1, 0]]` does not lift: the lifts anticommute.
- *Torsor.* For the figure-eight complement `Hom(π₁, {±1}) = {±1}` (abelianization `ℤ`), so the
  holonomy has two lifts, differing by the sign of the meridian.

*Needs:* §1.1; AlgebraicTopology's group cohomology; CharacteristicClasses C3.2 (Stiefel–Whitney
classes) and C3.5 (`w₂` as the obstruction to a spin lift); TangentialBordism §8.4 (B3.1, the
parallelization of oriented `3`-manifolds, with boundary allowed).

### 1.3 The Ehresmann–Thurston principle

Let `G` be a Lie group acting transitively, faithfully and analytically on a connected analytic
manifold `X`, and `M` a compact `(G, X)`-manifold, closed or with boundary in the collar sense of
§1.1, with holonomy `ρ₀`. Prove (Goldman, Chapter 7; Canary–Epstein–Green, *Notes on notes of
Thurston*, Lemma 1.7.2, for item 1):

1. every `ρ` sufficiently close to `ρ₀` in `Hom(π₁ M, G)` is the holonomy of a `(G, X)`-structure on
   `M` close to the given one in the `C^∞` topology of developing maps (for `M` with boundary, on a
   slightly smaller compact core);
2. two structures close to the given one with the same holonomy are isomorphic by a diffeomorphism
   isotopic to the identity.

Route: realize the structure as a flat `X`-bundle over `M` with structure group `G` and a section
transverse to the horizontal foliation (Goldman, the graph of a geometric structure), deform
the flat connection, and use stability of transversality on a compact set. The flat bundle of a
homomorphism `ρ : π₁ M → G` is the quotient `M̃ ×_ρ X` of `M̃ × X` by the free proper diagonal
action of `π₁ M`, associated to the flat principal `G`-bundle of `ρ` (SmoothBundlesConnections
B1.4 for the quotient, B5.2 for flat bundles and their holonomy). Prove the stability used: if a
section `s` of a bundle `E → M` over a compact `M`, with fibres of dimension `dim M`, is
transverse at every point to a plane field `H` complementary to the fibres, it is transverse to
every plane field complementary to the fibres that is uniformly close enough to `H` along `s`,
since transversality at `x` is the invertibility of the composite of `ds_x` with the projection
`T_{s(x)} E → T_{s(x)} E / H_{s(x)}`, and invertible linear maps form an open set (Mathlib
`ContinuousLinearEquiv.isOpen`).

**The hyperbolic instance.** For a compact `3`-manifold `N` with boundary and a hyperbolic
structure with holonomy `ρ₀`, every `ρ` sufficiently close to `ρ₀` in `Hom(π₁ N, PSL(2, ℂ))` is the
holonomy of a hyperbolic structure on a slightly smaller compact core, close to the given one, and
two such structures with the same holonomy are isotopic. This is the form Layers 3 and 4 use.

**Checks.**
- *The holonomy map need not be a local homeomorphism.* The map from the deformation space to
  `Hom(π₁ M, G)/G` is not in general a local homeomorphism, because stabilizers of the conjugation
  action need not fix the marked structures in the fibre (Goldman, Chapter 7, crediting
  Kapovich and Baues); the theorem is stated for representations, not for
  their classes.
- *Compactness is needed.* On the open complete figure-eight complement, nearby nonparabolic
  representations are not holonomies of complete structures (§4.2): the principle gives
  structures on a compact core only.
- *Volume varies continuously.* The volume of the structure on the core is a continuous function
  of `ρ` near `ρ₀`, by the `C^∞` closeness.

*Needs:* §1.1; GeometricTopology 1.1 (collars) and 1.5 (tubular neighbourhoods);
SmoothBundlesConnections B1.4 (free proper quotients) and B5.2 (flat bundles and holonomy); Mathlib
`ContinuousLinearEquiv.isOpen`.

### 1.4 Cusps, peripheral holonomy and cusp shapes

For a cusped hyperbolic `M` with compact core `M̄`, prove that the holonomy `ρ₀` of the complete
structure maps each `P_i` isomorphically onto a rank-two parabolic subgroup fixing a point of
`ℂ ∪ {∞}`, that conjugating it to fix `∞` makes `μ_i, λ_i` translations by `a_i, b_i` with
`ℤ a_i + ℤ b_i` the cusp lattice of GeometricTopology 7.3.1, and that `τ_i = b_i / a_i` is
independent of the conjugation and of the lift, satisfies `Im τ_i > 0` when `(μ_i, λ_i)` is a
positive basis and `Im τ_i < 0` when it is negative, as for a knot's standard pair (the torus
`T_i`, oriented with outward normal first, is the horosphere `{t = c}` oriented as `ℂ`, so
`(a_i, b_i)` is an oriented basis of `ℂ` of the sign of `μ_i · λ_i`), and transforms under a
change of basis `(μ', λ') = (p μ + q λ, r μ + s λ)` by `τ ↦ (r + s τ)/(p + q τ)`. Prove
that for any lift of `ρ₀` to `SL(2, ℂ)` the image of each peripheral element is `±` a parabolic
matrix, with the sign `ε_i(γ) ∈ {±1}` a homomorphism `P_i → {±1}`, and that for a knot complement
in `S³` the sign of the meridian can be made `+1` by the choice of lift (§1.2) while the sign of the
longitude is `−1` for every lift (Calegari, *Real places and torus bundles*, §2).

- `τ_i` is GeometricTopology 7.3.1's homological shape inverted, so the conformal class of the cusp
  torus is the `PGL(2, ℤ)` orbit of `τ_i`.
- The cusp shape is an isometry invariant of the marked cusp, hence a topological invariant of
  `(M̄, μ_i, λ_i)` by Mostow–Prasad rigidity (GeometricTopology 7.3).

**Checks.**
- *Figure-eight knot.* The cusp shape of the figure-eight complement in the standard basis
  `(μ, λ_std)` is `τ_std = −2√−3`, of imaginary part `−2√3 < 0`; in Neumann–Zagier's positive
  basis `(μ, −λ_std)` it is `2√−3` (Neumann–Zagier, p. 331, as restated in Hodgson–Masai,
  Example 5.1: `c₁ = 2√−3 = −τ`, with `τ` their shape in the standard basis; also their (3.3),
  `τ = −2√3 i` for `m004`).
- *Mirror image.* Reflecting `M` reverses the orientation of `T_i`, so the image of `(μ_i, λ_i)`
  has the opposite sign and shape `τ̄_i`, and the basis `(μ_i, −λ_i)` of the mirror, of the same
  sign as `(μ_i, λ_i)`, has shape `−τ̄_i`, of the same imaginary part. For a knot the reflection
  takes the standard pair to `(−μ, λ_std)` of the mirror knot (linking numbers change sign), so
  `τ_std` becomes `−τ̄_std`; for the amphichiral figure-eight knot, `−2√−3 ↦ −2√−3`.
- *Longitude sign.* For the figure-eight knot, `I_λ = −2` at the complete structure, the value
  that Layer 7.5's Check uses.

*Needs:* §§1.1–1.2; GeometricTopology 7.3 and 7.3.1; Mathlib `UpperHalfPlane`.

### 1.5 Completeness and rigidity at parabolic boundary holonomy

Prove: if a hyperbolic structure on `M̄` has holonomy `ρ` mapping every `P_i` to a rank-two parabolic
subgroup, and it is the structure produced from a representation close to `ρ₀` by §1.3, then it
extends, after shrinking `M̄` by a collar, to a complete finite-volume hyperbolic structure on `M`
whose cusps are the given ends (Thurston, *The Geometry and Topology of Three-Manifolds*, §5.8).
Route: each end of the structure on `T_i × [0, 1)` develops into a neighbourhood of a horosphere
invariant under the parabolic group, and gluing in the horoball quotient completes it. Deduce, with Mostow–Prasad rigidity (GeometricTopology 7.3):
there is a neighbourhood of `ρ₀` in which every representation mapping each `P_i` into a parabolic
subgroup is conjugate to `ρ₀`.

**Checks.**
- *Rank one parabolic image is not enough.* A representation mapping `P_i` onto a rank-one
  parabolic group (so `ρ(μ_i)` and `ρ(λ_i)` translate in parallel directions) does not complete to
  a cusp; it does not occur near `ρ₀`, since rank two is an open condition on pairs of commuting
  parabolics.

*Needs:* §§1.1, 1.3, 1.4; GeometricTopology 7.3 (Mostow–Prasad, finite-volume form).

**Examples.** Euclidean tori with holonomy their lattices; the figure-eight complement with its holonomy into `PSL(2, ℤ[ω])` and cusp shape `−2√−3` in the standard basis; the
Whitehead link complement with two cusps; incomplete structures on `T² × (0, ∞)`.

**Dependencies.** KleinianGroups Layer 0; GeometricTopology 1.1, 1.5, 7.1, 7.3, 7.3.1; SmoothBundlesConnections
B1.4, B5.2; RiemannianGeometry R4; CharacteristicClasses C3.2, C3.5; TangentialBordism §8.4; Tau Ceti
`TauCeti.smulGroupoid`. Layer 1 supplies Layers 3 and 4.

## Layer 2: character varieties of finitely generated groups

### 2.1 Characters, trace functions and the coordinate ring

For a finitely generated group `Γ`, the coordinate ring `ℚ[X(Γ)]` is the ring of `SL₂`-invariants of
`ℚ[R(Γ)]` (SurfaceGroupCharacterVarieties §7.2). Trace generation is stated in its general form,
for `GL_n` and `SL_n` and every `n`, and specialized to `SL₂`.

**Trace generation for `GL_n` and `SL_n`.** Let `Γ` be a group with a finite generating family
`γ₁, …, γ_g`, so that `Hom(Γ, G)` is a closed subscheme of `G^g` (SurfaceGroupCharacterVarieties
§4.1) for `G = GL_n, SL_n`. Prove:

1. *Characteristic zero.* For every field `K` of characteristic zero and every `n ≥ 1`, the
   coordinate ring of `Hom(Γ, G)//G` over `K` is generated by the trace functions
   `ρ ↦ tr ρ(γ)`, `γ ∈ Γ` (with `det ρ(γ_i)⁻¹` adjoined for `G = GL_n`), and already by the traces
   of the positive words in the `γ_i` of length at most the Nagata–Higman index `N(n) ≤ n²`
   (Procesi 1976; Razmyslov 1974). Route: for the free group this is SchurWeyl §10.6 (generation
   of the invariants of `O(GL_n^g)` and `O(SL_n^g)` by traces of words) with the degree bound of
   SchurWeyl §10.7; the restriction `O(G^g)^G → O(Hom(Γ, G))^G` along the closed immersion is
   surjective in characteristic zero (SurfaceGroupCharacterVarieties §7.2, linear reductivity), so
   generators of the free group's invariants restrict to generators.
2. *Free groups over every ring.* For every commutative ring `R` and every `n`, the scheme
   invariants of `O(GL_n^g)` and of `O(SL_n^g)` over `R` are generated by the characteristic
   coefficients `σ_j(ρ(w))`, `1 ≤ j ≤ n`, of the positive words `w` (with `det ρ(γ_i)⁻¹` for
   `GL_n`), compatibly with every base change (Donkin; SchurWeyl §10.8, items 1, 2 and 4). The trace
   of every word in the `γ_i^{±1}` is an integer polynomial, independent of `R`, in the traces of
   positive words and the `σ_j(ρ(γ_i))` (SchurWeyl §10.9, item 3).

**The instance `SL₂`.** On `SL₂`, `σ₁ = tr` and `σ₂ = det = 1`, so item 1 says that `ℚ[X(Γ)]`
(and so `K[X(Γ) ×_ℚ K]` for every field `K` of characteristic zero) is generated by the trace
functions `I_γ`, `γ ∈ Γ`, and, with `N(2) = 3`, by the traces of positive words of length at most
three; item 2 says that over every commutative ring the invariants of `SL₂^g` are generated by
traces of positive words (SchurWeyl §10.10 makes the case `n = 2` explicit). The rank-two
refinement, that the trace of every word is an integer polynomial in the
`I_{γ_{i₁} ⋯ γ_{i_r}}`, `i₁ < ⋯ < i_r`, so that these finitely many trace functions generate
`ℚ[X(Γ)]` (Culler–Shalen, *Varieties of group representations and splittings of 3-manifolds*,
Ann. of Math. 117 (1983), Proposition 1.4.1), is Horowitz's theorem in SurfaceGroupCharacterVarieties
§0.5, item 2, which reduces words with the Fricke identity
`tr(AB) + tr(AB⁻¹) = tr A tr B` and Cayley–Hamilton (that roadmap's §0.1) and sorts products with
the sum formula of its §0.3. Nothing in this roadmap reproves these statements.

**Points as semisimple classes and trace functions.** Let `Γ` be a finitely generated group (in
particular any finitely presented group: fundamental groups of compact `3`-manifolds, knot and link
groups) and `k` an algebraically closed field. Write `X_k(Γ) = Hom(Γ, SL₂)//SL₂` for the affine
quotient over `k` (SurfaceGroupCharacterVarieties §7.2); in characteristic zero it is
`X(Γ) ×_ℚ k`, since forming invariants (the kernel of the coaction minus `f ↦ f ⊗ 1`) commutes with
the flat base change `ℚ → k`. A **determinant-one trace function** on `Γ` with values in a
commutative ring `A` is a function `t : Γ → A` with

```text
t(1) = 2,    t(γδ) = t(δγ),    t(γδ) + t(γ⁻¹δ) = t(γ) t(δ)    for all γ, δ ∈ Γ,
```

that is, by IntegralHeckeAndGaloisDeterminants Layer 0.2 (*Two-dimensional determinants on a
group*, with `D = 1`), the trace of a `2`-dimensional `A`-valued determinant on `A[Γ]` that is `1`
on `Γ`. The middle identity follows from the other two, and is kept only for readability: `δ = 1`
gives `t(γ⁻¹) = t(γ)`, and then `t(δγ) = t(γ) t(δ) − t(δ⁻¹γ) = t(γ) t(δ) − t(γ⁻¹δ) = t(γδ)`.
Prove that the four sets

1. the closed points of `X_k(Γ)`, that is `X_k(Γ)(k)`;
2. the closed `SL₂(k)`-orbits in `Hom(Γ, SL₂(k))`;
3. the conjugacy classes of semisimple representations `ρ : Γ → SL₂(k)`;
4. the determinant-one trace functions `Γ → k`

are in bijection, by the quotient map (2 → 1), inclusion (3 → 2) and `ρ ↦ (γ ↦ tr ρ(γ))` (3 → 4),
compatibly with `I_γ`: the class of `ρ` in `X_k(Γ)(k)` has `I_γ = tr ρ(γ)`. In particular two
representations with closed orbits have the same image in `X_k(Γ)(k)` exactly when they have the
same character, and `X_k(Γ)(k)` is the set of characters of representations (Culler–Shalen,
§1.4, with Proposition 1.4.4 for closedness, over `ℂ`). The bijection `1 ↔ 2` is SurfaceGroupCharacterVarieties §7.2, which
holds over every algebraically closed field for connected reductive groups. For `2 ↔ 3`, an orbit
of `Hom(Γ, SL₂(k))` under `SL₂(k)` is an orbit under `GL₂(k)` (scalars act trivially and `k` has
square roots), and the `GL_n(k)`-orbit of a finite-dimensional representation is closed exactly
when the representation is semisimple (Artin 1969: the orbit closure contains the
semisimplification, the associated graded of a composition series, and nothing else closed). For
`3 ↔ 4`, IntegralHeckeAndGaloisDeterminants Layer 1.2 (*Semisimple reconstruction of field
determinants*, proposed name `Determinant.exists_semisimple_realization`) realizes every `2`-dimensional
determinant on `k[Γ]` as `det ∘ ρ` for a semisimple `ρ`, unique up to conjugacy, in every
characteristic; `det ρ(γ) = D(γ) = 1` puts `ρ` in `SL₂(k)`, and `D` is recovered from `t` by Layer
0.2 there. So the theorem holds in every characteristic, including `2`. `Suggested.lean` states
`3 ↔ 4` as `exists_semisimple_of_traceFunction` and `exists_conj_of_trace_eq`, with `slRep` the
representation of `Γ` on `k²` defined by `ρ : Γ → SL₂(k)`.

When `2 ∈ k^×`, IntegralHeckeAndGaloisDeterminants Layer 0.5 (*Determinants and pseudocharacters
when (2d)! is invertible*, case `d = 2`, proposed name `Determinant.exists_unique_trace_eq_of_isUnit`)
identifies `2`-dimensional determinants on `k[Γ]` with `2`-dimensional pseudocharacters, so set 4
is also the set of `2`-dimensional `k`-valued pseudocharacters `T` on `k[Γ]` with
`T(γ)² − T(γ²) = 2` for `γ ∈ Γ`; in characteristic zero this is Procesi's theorem that
pseudocharacters are traces of representations (Procesi 1987; Taylor 1991). In characteristic `2`
that condition is vacuous and the determinant must be carried separately, as in set 4.

Universal form. Let `T(Γ)` be the universal determinant-one trace algebra,
`ℤ[t_γ : γ ∈ Γ]` modulo the three identities above, so that ring maps `T(Γ) → A` are the
determinant-one trace functions with values in `A`. Hence for every commutative ring `A` with a
determinant-one trace function `t_A : Γ → A` and every ring map `ψ : A → k` to an algebraically
closed field, `ψ ∘ t_A` is the character of a semisimple `ρ : Γ → SL₂(k)`, unique up to
conjugacy; this is how the theorem applies to a trace algebra known only through the identities its
traces satisfy, such as the subalgebra of a larger coordinate ring generated by the traces of the
words in a subgroup. Prove also that `T(Γ) ⊗ ℚ → ℚ[X(Γ)]`, `t_γ ↦ I_γ`, is surjective (trace
generation, item 1 at `n = 2`) and bijective on `k`-points for every algebraically closed `k` of characteristic zero
(the theorem above).

- The trace identities `I_{γδ} + I_{γδ⁻¹} = I_γ I_δ`, `I_{γ⁻¹} = I_γ`, `I_1 = 2` and
  `I_{γ^n} = C_n(I_γ)` (`= 2 T_n(I_γ / 2)` over `ℚ`) on `X(Γ)`, as the images of the matrix
  identities of SurfaceGroupCharacterVarieties §§0.1 and 0.4 under
  `ρ`; the identities themselves are that roadmap's.
- Functoriality: a homomorphism `Γ → Γ'` induces `X(Γ') → X(Γ)`, a closed immersion when it is
  surjective (SurfaceGroupCharacterVarieties §7.3 for the topology, §4.1 for the scheme).

**Checks.**
- *Free group of rank two.* `X(F₂) ≅ 𝔸³` through `(I_a, I_b, I_{ab})` (SurfaceGroupCharacterVarieties
  §7.2's Check; Fricke).
- *Free group of rank three.* `X(F₃)` is the hypersurface in `𝔸⁷` with coordinates
  `I_a, I_b, I_c, I_{ab}, I_{bc}, I_{ac}, I_{abc}` cut out by the Fricke relation of degree two in
  `I_{abc}`, so seven traces generate and an eighth (`I_{acb}`) is the other root of that quadratic.
- *Characters do not separate reducible representations.* `ρ(γ) = [[1, 1], [0, 1]]` and the trivial
  representation of `ℤ` have the same character `γ^n ↦ 2`; only the second has a closed orbit (the
  first conjugates to `[[1, ε], [0, 1]]` for every `ε ≠ 0`), and it is the semisimplification of
  the first.
- *The algebraic closure is needed.* The inclusion `Q₈ ⊂ SU(2) ⊂ SL₂(ℂ)` of the quaternion group
  has the integer-valued character `2, −2, 0` (on `1`, `−1` and the other six elements), a
  determinant-one trace function with values in `ℚ`, but no representation `Q₈ → SL₂(ℝ)` has
  it: the `ℚ`-span of the image is the rational Hamilton quaternions, a division algebra, of Schur
  index `2`.
- *Characteristic two.* Over `k = 𝔽̄₂` the zero function on `ℤ` is the trace of each of the
  pairwise non-conjugate semisimple representations `n ↦ λⁿ · 1`, `λ ∈ k^×`, so `2`-dimensional
  pseudocharacters do not determine representations there; it is a determinant-one trace function
  (`t(1) = 2 = 0`), and among these representations only `λ = 1` has determinant one
  (`λ² = 1` forces `λ = 1`), as the bijection `3 ↔ 4` requires.

*Needs:* SurfaceGroupCharacterVarieties §§4.1, 7.2 (affine quotients, surjectivity of restriction
in characteristic zero), 7.3; SurfaceGroupCharacterVarieties §§0.1, 0.3, 0.4, 0.5
(basic trace identities, the three-generator Fricke relation, Chebyshev powers, Horowitz's
reduction to products of distinct generators); SchurWeyl Layer 10, §§10.6–10.10
(traces of words generate the invariants of matrix tuples for every `n` in characteristic zero,
the Nagata–Higman degree bound, Donkin's generation and base change over every ring, trace
polynomials of words in `GL_n` and `SL_n`, the integral rank-two case);
IntegralHeckeAndGaloisDeterminants Layer 0.2 (two-dimensional determinants on a group,
pseudocharacters), Layer 0.5 (determinants and pseudocharacters when `(2d)!` is invertible) and
Layer 1.2 (semisimple reconstruction of field determinants); Mathlib `Matrix.trace`,
`Matrix.charpoly`, `Polynomial.Chebyshev.C`, `Polynomial.Chebyshev.T`.

### 2.2 Irreducible, reducible and abelian characters

A representation is **irreducible** when its image has no common eigenvector in `ℂ²`, **reducible**
otherwise, and **abelian** when its image is commutative. Prove: a representation is irreducible
exactly when `tr ρ([γ, δ]) ≠ 2` for some `γ, δ ∈ Γ`; the reducible characters form the closed
subset `X^red(Γ) = ⋂_{γ,δ} {I_{[γ,δ]} = 2}`; every reducible character is the character of a
diagonal representation `γ ↦ diag(φ(γ), φ(γ)⁻¹)` for a homomorphism `φ : Γ → ℂ^×`; and two
irreducible representations with the same character are conjugate (Culler–Shalen, Lemma 1.2.1
and Proposition 1.5.2; Macasieb–Petersen–van Luijk, §2.1.1).

- An irreducible representation has a closed orbit and trivial stabilizer modulo `±1`.
- The abelian characters form a closed subset `X^ab(Γ)`, and for `Γ` with abelianization `ℤ` it
  is a line, parametrized by `I_μ` for any element `μ` mapping to a generator.

**Checks.**
- *Irreducible but with abelian image modulo the centre.* The quaternion group `Q₈ ⊂ SU(2)` gives an
  irreducible representation of `ℤ/2 × ℤ/2` into `PSL(2, ℂ)`; it does not lift to `SL(2, ℂ)`
  (§1.2), consistent with irreducible representations into `SL(2, ℂ)` of abelian groups not
  existing.
- *Nonabelian reducible.* A knot group has a nonabelian reducible representation with meridian
  eigenvalue `m` exactly when `m²` is a root of the Alexander polynomial (de Rham; Burde). For the
  trefoil, `Δ = t² − t + 1`, so these characters lie at `I_a = m + m⁻¹` with `m² = e^{±iπ/3}`,
  where Layer 7.2's line `y = r − 1` meets `r = 2`: `y = m² + m⁻² = 1`.

*Needs:* §2.1.

### 2.3 Knot groups and `PSL(2, ℂ)` character varieties

For the group `Γ` of a knot in `S³`, prove that the abelian characters form the line `X^ab(Γ) ≅ 𝔸¹`
of `I_μ`, that the characters of nonabelian representations form a closed subset
`X^na(Γ)`, and that `X(Γ) = X^ab(Γ) ∪ X^na(Γ)` (Macasieb–Petersen–van Luijk, §2.1.1, after
Hilden–Lozano–Montesinos). Define the `PSL(2, ℂ)` character variety for groups with
`H²(Γ; ℤ/2) = 0` as the quotient `X(Γ)/Hom(Γ, {±1})`, `σ · χ = (γ ↦ σ(γ) χ(γ))`, and prove that
for a knot group `Hom(Γ, {±1}) = {±1}` acts by negating `I_γ` for the odd elements `γ` (those of
odd image in `H₁ = ℤ`), so `ℚ[Y(Γ)]` is the ring of even trace functions and `X(Γ) → Y(Γ)` is a
double cover branched along the fixed locus (Macasieb–Petersen–van Luijk, §2.1.2; Boyer–Zhang,
*On Culler–Shalen seminorms and Dehn filling*, Ann. of Math. 148 (1998), §3). Prove that the
`PSL(2, ℂ)` characters are the conjugacy classes of `PSL(2, ℂ)` representations with closed orbit,
and that Culler's lifting (§1.2) makes every `PSL(2, ℂ)` representation of a knot group the image
of an `SL(2, ℂ)` one.

**Checks.**
- *The involution on the figure-eight curve.* For the figure-eight knot the involution
  fixes `I_{ab⁻¹}` (even) and negates `I_a` (odd), so on the curve of Layer 7.2 it is
  `(r, x) ↦ (r, −x)` with `x = I_a`, and `Y` has the coordinates `(r, y)`, `y = x² − 2 = I_{a²}`.

*Needs:* §§2.1–2.2; GeometricTopology 4.4 (knot groups, `H₁ = ℤ`) and 5.1.

### 2.4 Peripheral restriction and Dehn filling

For a compact `3`-manifold `M̄` with boundary tori, prove that restriction to `P_i` gives morphisms
`r_i : X(π₁ M̄) → X(ℤ²)`, that `X(ℤ²)` is the quotient of `(𝔾_m)²` by inversion, parametrized by the
eigenvalue pairs `(m, ℓ)` up to `(m, ℓ) ↦ (m⁻¹, ℓ⁻¹)` (Cooper–Culler–Gillet–Long–Shalen, *Plane
curves associated to character varieties of 3-manifolds*, Invent. Math. 118 (1994), §2), and that
for a slope `α` the Dehn filling `M̄(α)` has `π₁(M̄(α)) = π₁(M̄)/⟨⟨α⟩⟩` (GeometricTopology 5.2,
van Kampen), so `X(π₁ M̄(α))` is the closed subvariety of `X(π₁ M̄)` where every representation
kills `α`; in particular it lies in `{I_α = 2}`.

**Checks.**
- *Cyclic fillings.* If `π₁ M̄(α)` is cyclic then every character of `X(π₁ M̄(α))` is reducible, so
  the irreducible characters of `X(π₁ M̄)` on which `ρ(α) = 1` are absent; this is the input of
  the cyclic surgery theorem (Layer 9.1).

*Needs:* §§2.1–2.3; GeometricTopology 5.2 and Tau Ceti's van Kampen theorem.

**Examples.** `X(F₂) = 𝔸³`; the trefoil and figure-eight knot groups (Layer 7.2); `X(ℤ²)`.

**Dependencies.** SurfaceGroupCharacterVarieties §§4.1, 7.2, 7.3 and Layer 0;
SchurWeyl Layer 10 (§§10.6–10.10); IntegralHeckeAndGaloisDeterminants Layers 0.2, 0.5 and 1.2;
GeometricTopology 4.4, 5.1, 5.2; Tau Ceti's van Kampen theorem. Layer 2 supplies Layers 3, 5, 6 and 7.

## Layer 3: the canonical component

### 3.1 Thurston's dimension bound

Prove: if `M̄` is a compact orientable irreducible `3`-manifold whose boundary consists of `k ≥ 1`
tori, and `χ₀` is the character of an irreducible representation `ρ` such that `ρ(P_i) ⊄ {±1}` for
every `i`, then every irreducible component of `X(π₁ M̄)` through `χ₀` has dimension at least `k`
(Thurston, *The Geometry and Topology of Three-Manifolds*, Theorem 5.6, whose hypotheses are a
nontrivial holonomy on each boundary torus and an irreducible holonomy). Route (Thurston's proof
of 5.6): for each `i` choose `α_i ∈ π₁ M̄`, represented by an arc based on `T_i`, with `ρ(α_i)` not
`±` parabolic and `⟨ρ(α_i), ρ(P_i)⟩` without fixed point on `ℂ ∪ {∞}` (Lemma 5.6.1); hollowing
out disjoint neighbourhoods of the arcs gives `N`, and `M̄` is `N` with `k` two-handles attached
along curves `β_i` on genus-two boundary surfaces of `N`; a representation of `π₁ N` near `ρ`
factors through `π₁ M̄` exactly when `tr ρ(β_i) = 2` and `tr ρ[α_i, β_i] = 2` for every `i`
(Lemma 5.6.2). A handle decomposition of `N` with one `0`-handle, `m` one-handles, `p`
two-handles and no three-handles has `m − p = 1 − χ(N) = 1 + k` (as `χ(M̄) = 0`), so near `ρ` the
scheme `R(π₁ M̄)` is cut out of `SL₂^m` by `3p + 2k` equations and has dimension at least
`3m − 3p − 2k = k + 3`; the free action of `PSL₂` near an irreducible `ρ` drops it by three.

**Checks.**
- *Closed manifolds.* For `k = 0` the bound is `0`, consistent with Weil rigidity of closed
  hyperbolic manifolds.
- *Knot exteriors.* For a hyperbolic knot exterior the bound is `1`, and Layer 7.2's curves for
  the figure-eight knot and `J(4, ±2)` are one-dimensional.

*Needs:* Layer 2; GeometricTopology 1.3 (handle decompositions) and 8.2 (irreducibility).

### 3.2 Local rigidity and the dimension of the canonical component

Let `M` be cusped hyperbolic with compact core `M̄`, `ρ₀` a lift to `SL(2, ℂ)` of the holonomy of the
complete structure (§1.2) and `χ₀` its character. The **canonical component** `X₀` is the
irreducible component of `X(π₁ M̄)` containing `χ₀`; it is unique because `χ₀` is a smooth point
(§3.3, which uses only the dimension statement below). Prove: every irreducible component of
`X(π₁ M̄)` through `χ₀` has dimension `k`, so `dim X₀ = k`; the morphism
`(I_{μ_1}, …, I_{μ_k}) : X₀ → 𝔸^k` has `χ₀` as an isolated point of its fibre and is open at `χ₀`
in the classical topology; and `X₀` does not depend on the lift up to the action of
`Hom(π₁ M̄, {±1})` (Thurston, Theorem 5.6; Culler–Shalen, Proposition
3.2.1; Boileau–Porti, *Geometrization of 3-orbifolds of cyclic type*, Astérisque 272 (2001), the
generalized hyperbolic Dehn filling theorem, Chapter II, Theorem 1.1, in arXiv:math/9805073). Route: by §1.5 every character near `χ₀` with all `I_{μ_i} = ±2` and all
`I_{λ_i} = ±2` is `χ₀` (a representation near `ρ₀` with peripheral traces `±2` maps `P_i` into a
parabolic group, the rank-two condition being open); so `χ₀` is isolated in the fibre of the
`2k` peripheral traces, and also in the fibre of the `k` meridian traces: `ρ₀(μ_i) ≠ ±1`, an
open condition, so for `ρ` near `ρ₀` with `I_{μ_i}(ρ) = ±2` the matrix `ρ(μ_i)` is `±` a nontrivial
parabolic, and `ρ(λ_i)`, which commutes with it, is `±` a parabolic or `±1`, so `I_{λ_i}(ρ) = ±2`
(characters near the irreducible `χ₀` are characters of representations near `ρ₀`, Layer 2.1);
the fibre-dimension formula, applied to each irreducible component through `χ₀` and the closure of
its image in `𝔸^k`, gives `dim_{χ₀} X(π₁ M̄) ≤ k`, and §3.1 gives `≥ k`. Openness at `χ₀`
follows from §4.1, which uses only the dimension statement here (through §3.3): on the branched
cover of §4.1 the `u_i` are coordinates near the point over `χ₀`, and `I_{μ_i} = ±2 cosh(u_i / 2)`
is a nonconstant holomorphic function of `u_i` alone, hence open by the one-variable open mapping
theorem; so the composite of `(I_{μ_1}, …, I_{μ_k})` with the covering map is open near that point,
and the image of every neighbourhood of `χ₀` contains a neighbourhood of the value `(±2, …, ±2)`.

**Checks.**
- *Figure-eight knot.* `X₀` is the curve `(1 − r) y + r² − r + 1 = 0` of Layer 7.2, of dimension
  `1 = k`.
- *Two cusps.* For the Whitehead link complement `dim X₀ = 2`.

*Needs:* §§1.2, 1.5, 3.1; §4.1 for openness; Mathlib
`AnalyticAt.eventually_constant_or_nhds_le_map_nhds`; Layer 2; SchemeAndStackFoundations §0.7
(local dimension and the fibre-dimension formula `dim_x X_{f(x)} ≥ dim X − dim Y` for a dominant
morphism `f : X → Y` of integral schemes of finite type over a field).

### 3.3 Infinitesimal rigidity and smoothness at the complete structure

Prove that `H¹(π₁ M̄; sl₂(ℂ)_{Ad ρ₀})` has dimension `k`, that the restriction map to
`⊕_i H¹(P_i; sl₂(ℂ)_{Ad ρ₀})` is injective with image a half-dimensional (Lagrangian) subspace
of the `2k`-dimensional target, and that the projection of that image to the meridian
coordinates is an isomorphism (Weil's rigidity in the cusped form; for one cusp, Porti,
*Reidemeister torsion, hyperbolic three-manifolds, and character varieties*, arXiv:1511.00400,
Theorem B.7 for `(k₁, k₂) = (2, 0)`, where `Sym² ≅ Ad`, and Proposition 4.20 (c)(i) for the
peripheral curves). Route: the Zariski tangent space of `R(π₁ M̄)` at `ρ₀` is the space of cocycles
`Z¹`; Poincaré–Lefschetz duality for `(M̄, ∂M̄)` with coefficients in the flat bundle
`sl₂(ℂ)_{Ad ρ₀}`, nondegenerate by the Killing form, makes the image of
`H¹(M̄) → H¹(∂M̄)` Lagrangian; the kernel vanishes because a cohomology class vanishing on the
boundary is represented by a deformation with parabolic boundary holonomy, trivial by §1.5 at the
infinitesimal level: by Raghunathan's spectral bound every closed `L²` form with values in the
flat bundle is exact, so `H¹(M̄, ∂M̄) → H¹(M̄)` vanishes (Porti, Theorem B.1, Corollary B.4 and the
proof of Theorem B.7, an argument that does not use the number of cusps). Deduce: `χ₀` is a
smooth point of `X(π₁ M̄)` of dimension `k` (its Zariski tangent space has dimension at most `dim H¹ = k`, the local dimension given by §3.2), so
it lies on exactly one irreducible component, `X₀`; and `(I_{μ_1}, …, I_{μ_k})`, or equivalently
`u = (u_1, …, u_k)` near `u = 0` after a square root, gives local coordinates on a branched double
cover (§4.1).

**Checks.**
- *Dimension count.* `dim H¹(P_i; sl₂(ℂ)_{Ad ρ₀}) = 2` for a rank-two parabolic `ρ₀(P_i)`: the
  cocycles are `Z¹ = sl₂(ℂ)² ∩ {compatibility}` of dimension `4`, the coboundaries of dimension
  `2`, the centralizer of a parabolic being one-dimensional.

*Needs:* §§1.5, 3.2; AlgebraicTopology's cohomology with local coefficients and Poincaré–Lefschetz
duality (AlgebraicTopology 6.4); Mathlib `killingForm`.

### 3.4 The `PSL(2, ℂ)` canonical component

For a knot complement, define `Y₀` as the image of `X₀` in `Y(π₁ M̄)` (§2.3) and prove that it is an
irreducible component of dimension one containing the character of the holonomy itself, and that
`X₀ → Y₀` has degree one or two (Macasieb–Petersen–van Luijk, §2.1.2). For general `M̄` the
`PSL(2, ℂ)` character variety is Boyer–Zhang's (§3 there) and the same holds.

*Needs:* §§2.3, 3.2.

**Examples.** The figure-eight and `J(4, 2n)` canonical curves (Layer 7); the Whitehead link.

**Dependencies.** Layers 1–2; GeometricTopology 1.3, 7.3, 8.2; AlgebraicTopology 6.4;
SchemeAndStackFoundations §0.7. Layer 3 supplies Layers 4–7.

## Layer 4: hyperbolic Dehn surgery

### 4.1 The deformation space and the holonomy parameters

Define the **deformation space** of `M̄` near the complete structure as a neighbourhood of `χ₀` in
`X₀` (equivalently, by §1.3, the hyperbolic structures on `M̄` near the complete one up to isotopy).
Prove that on a neighbourhood `U` of `χ₀`, for each `i`, the eigenvalues `m_i, ℓ_i` of `ρ(μ_i)`,
`ρ(λ_i)` on a common eigenvector can be chosen holomorphically on the double cover of `U` branched
along `{I_{μ_i} = ±2}` (with `m_i = ℓ_i = ±1` at `χ₀`), and that `u_i = 2 log(± m_i)`,
`v_i = 2 log(± ℓ_i)`, signs chosen by §1.4 so that `u = v = 0` at `χ₀`, are holomorphic there, with
`(m_i, ℓ_i) ↦ (m_i⁻¹, ℓ_i⁻¹)` acting as `(u_i, v_i) ↦ (−u_i, −v_i)`. Prove that
`u = (u_1, …, u_k)` is a biholomorphism from a neighbourhood of `χ₀` in that cover onto a
neighbourhood of `0 ∈ ℂ^k` (Thurston, Theorem 5.6; Boileau–Porti, Chapter II, Theorem 1.1, in the arXiv version; from §3.3).

**Checks.**
- *Figure-eight knot.* On `(1 − r) y + r² − r + 1 = 0` with `y = m² + m⁻²`, the complete structure
  is at `m = ±1`, so `y = 2`, `r² − 3r + 3 = 0`, `r = (3 ± √−3)/2`, the two values exchanged by the
  mirror image (complex conjugation), and `u = 2 log m` is a local coordinate there.

*Needs:* Layer 3; Mathlib `Complex.log`, `AnalyticAt`.

### 4.2 Generalized Dehn surgery coefficients and completion

For `χ` in the deformation space with `u_i ≠ 0`, prove that `ρ(P_i)` fixes an axis, the end
`T_i × [0, ∞)` of the corresponding structure develops into the complement of that axis, and the
metric completion of the end depends only on `(p_i, q_i)` with `p_i u_i + q_i v_i = 2πi`, which
exists uniquely in `ℝ²` for `u_i ≠ 0` because `u_i` and `v_i` are `ℝ`-independent near `χ₀`
(§4.3). Prove the **completion lemma**: if `(p_i, q_i)` are coprime integers then the completion of
the end is the solid torus filling along `p_i μ_i + q_i λ_i` with a smooth hyperbolic metric in
which the core is a closed geodesic, of complex length the unique `c_i` with
`r_i u_i + s_i v_i = c_i` for `p_i s_i − q_i r_i = 1`, independent of `(r_i, s_i)` modulo `2πi`
(Thurston, §§4.4 and 5.8; Purcell, *Hyperbolic Knot Theory*, Chapter 6). Prove that if all filled tori have integral
coprime coefficients and the others have `u_i = 0`, the completed manifold is complete of finite
volume, its unfilled ends being cusps by §1.5, and it is homeomorphic to the Dehn filling
`M̄(s_1, …)` of GeometricTopology 5.2.

**Checks.**
- *Rational non-integral coefficients.* `(p, q) = (2, 0)` (not coprime) completes to a cone
  manifold with cone angle `π` along the core, not to a manifold: coprimality is needed.
- *Coefficient `∞`.* `u_i = 0` gives the cusp: the coefficient `∞` is the unfilled end.

*Needs:* §§1.3, 1.5, 4.1, 4.3; GeometricTopology 5.2 (Dehn filling and its smooth structure).

### 4.3 The Neumann–Zagier lemma and the cusp shape

Prove the **Neumann–Zagier lemma**: on a neighbourhood of `0` in `ℂ^k`, each `v_i` is a holomorphic
function of `u` with `v_i(−u) = −v_i(u)`, of the form `v_i = τ_i u_i + O(|u|³)` where `τ_i` is the
cusp shape of §1.4; in particular `∂v_i/∂u_i = τ_i` and `∂v_i/∂u_j = 0` for `j ≠ i` at `u = 0`,
and `Im τ_i ≠ 0`, of the sign of `μ_i · λ_i` (§1.4) (Neumann–Zagier, *Volumes of hyperbolic three-manifolds*, Topology 24 (1985);
Garoufalidis–Zagier, *Hyperbolic 3-manifolds, the Bloch group, and the work of Walter
Neumann*, §2, for the statement in terms of the representation; Hodgson–Masai, §5, (5.1)). Route: oddness from the
inversion symmetry of §4.1; at a point with `u_i → 0` the commuting matrices `ρ(μ_i)`, `ρ(λ_i)`
have a common fixed point tending to the parabolic fixed point, and conjugating it to `∞` gives
`ρ(μ_i) ∼ [[m, x], [0, m⁻¹]]`, `ρ(λ_i) ∼ [[ℓ, y], [0, ℓ⁻¹]]` with commutation forcing
`y (m − m⁻¹) = x (ℓ − ℓ⁻¹)`, so `(ℓ − ℓ⁻¹)/(m − m⁻¹) = y / x → b_i / a_i = τ_i`; independence
of `v_i` from `u_j` to first order is the Lagrangian condition of §3.3 restricted to the cusps.
Neumann and Zagier state the lemma in a positive basis; for a knot their basis is
`(μ, −λ_std)`, in which the expansion reads `−v_std = −τ_std u + ⋯` (Hodgson–Masai, (5.1) and
footnote 2; Conventions).

- The map `u ↦ ((p_i, q_i))_i` of generalized Dehn surgery coefficients is, on a punctured
  neighbourhood of `0` in each coordinate, a homeomorphism onto a neighbourhood of `∞` in
  `ℝ² ∪ {∞}` per cusp (Thurston, §5.8): from `p_i u_i + q_i τ_i u_i (1 + O(|u|²)) = 2πi` and
  `Im τ_i ≠ 0`, `(p_i, q_i)` is the real coordinate vector of `2πi / u_i` in the `ℝ`-basis
  `(1, τ_i)` of `ℂ`, up to `O(|u|)`.
- The quadratic form `Q_i(p, q) = |p + q τ_i|² / |Im τ_i|` is the squared normalized length of the
  slope `p μ_i + q λ_i` on the cusp torus (Hodgson–Masai, (2.3)); it is unchanged by the
  translation of the Conventions, since `p + q τ_std = p + (−q)(−τ_std)`.

**Checks.**
- *Figure-eight knot.* `τ_std = −2√−3`, so `Q(p, q) = (p² + 12 q²)/(2√3)` in standard
  coefficients; the slopes of small `Q` are `±μ` and `±λ_std` of `Q(1, 0) = 1/(2√3)` and
  `Q(0, 1) = 6/√3 = 2√3`.
- *The sign convention matters.* Neumann–Zagier's figure-eight coefficient `c₁ = 2√−3` is the
  linear coefficient of `−v_std` in `u`; read as `∂v_std/∂u` it would give a standard cusp shape of
  positive imaginary part, contradicting `Im τ_std < 0` (§1.4).

*Needs:* §§1.4, 3.3, 4.1.

### 4.4 Hyperbolic Dehn surgery

Prove **Thurston's hyperbolic Dehn surgery theorem** in GeometricTopology 7.3's form: for cusped
hyperbolic `M` with compact core `M̄` and boundary tori `T₁, …, T_k`, there are finite sets `E_i`
of slopes on `T_i` such that for any slopes `s_i ∉ E_i` on some of the `T_i` the interior of the
filling of `M̄` along them, the other tori left unfilled, is complete of finite volume and
hyperbolic (Thurston, Theorem 5.8.2). Route: §4.3 gives a neighbourhood `W` of `∞` in
`∏ (ℝ² ∪ {∞})` of realized coefficients; a product neighbourhood inside `W` omits a compact set of
`ℝ²` in each factor, which contains finitely many primitive integer vectors; §4.2 completes.
`Suggested.lean` states the case of a knot complement in `S³` as `hyperbolic_dehn_surgery`.

- The core geodesics of the filled solid tori are the shortest geodesics of the filled manifold for
  slopes outside a larger finite set, and their lengths tend to `0`.
- The filled manifolds are the GeometricTopology 5.2 fillings `M̄(s)`, so the hyperbolic structure
  is unique up to isometry by Mostow rigidity (GeometricTopology 7.2) when all cusps are filled.

**Checks.**
- *Exceptional slopes of the figure-eight knot.* The fillings of the figure-eight knot along
  `∞, 0, ±1, ±2, ±3, ±4` are not hyperbolic, and all others are (Thurston, Theorem 4.7, which proves that all others are
  hyperbolic and states the non-hyperbolicity of the six exceptions only as a remark): the finite sets
  `E_i` cannot be taken empty.
- *The Weeks manifold.* GeometricTopology 7.4's Weeks manifold is the filling of both cusps of
  the Whitehead link complement along the slopes `5` and `5/2`; the theorem gives hyperbolicity
  only outside unspecified finite sets, so this filling's hyperbolicity is a separate computation
  (Weeks), not a corollary.

*Needs:* §§4.2–4.3; GeometricTopology 5.2, 7.2, 7.3.

### 4.5 Volumes of fillings

Prove: when at least one cusp is filled by §4.4, the volume of the filled manifold is strictly less
than `vol(M)` (Thurston, Theorem 6.5.6), and as the slopes leave every finite set it converges to
`vol(M)` (Thurston, §§5.11 and 6.6). Route for the inequality: the simplicial volume (Gromov norm)
of the filled manifold is at most that of `(M̄, ∂M̄)`, strictly because the straightened fundamental
cycle of the filling cannot be efficient near the core geodesic (Thurston, §6.5), and the
proportionality `vol = v₃ ‖·‖` for closed and cusped manifolds is GeometricTopology 7.2–7.3's
measure-homology route. Route for the convergence: the volume of the filled manifold is the volume
of the structure on the compact core, continuous in `χ` by §1.3, plus the volume of the completed
end, the quotient of a tube about the core geodesic by the peripheral holonomy, an explicit
function of `(u_i, v_i)` and of the boundary torus that tends to the volume of the cusp region as
`u_i → 0` (Thurston, §5.11, and Hodgson's computation of the volume of a hyperbolic solid torus,
as in Neumann–Zagier). `Suggested.lean` states both for a knot complement in `S³` as
`hyperbolic_dehn_surgery_volume`, with `cuspedVolume` the total Borel volume of a hyperbolic
metric on a possibly noncompact manifold.

- **The Schläfli formula.** For coprime integers `(p_i, q_i)` outside a finite set of slopes on
  each filled torus and real `t_i ≥ 1`, the structure with generalized coefficients
  `t_i (p_i, q_i)` (and `∞` on the unfilled tori) completes to a hyperbolic cone-manifold structure
  on the filled manifold, singular along the cores, with cone angle `α_i = 2π/t_i` along the
  `i`-th core (Boileau–Porti, Chapter II, §1, the description of generalized Dehn filling
  coefficients before Theorem 1.1, in arXiv:math/9805073). Prove that its volume `V` is a
  differentiable function of `α = (α_i)` with `∂V/∂α_i = −ℓ_i/2`, `ℓ_i` the length of the `i`-th
  core (Hodgson, *Degeneration and regeneration of geometric structures on three-manifolds*,
  thesis, Princeton 1986; Cooper–Hodgson–Kerckhoff, *Three-dimensional Orbifolds and
  Cone-Manifolds*, MSJ Memoirs 5 (2000), Theorem 3.20; for one singular component,
  Hodgson–Kerckhoff, *Universal bounds for hyperbolic Dehn surgery*, arXiv:math/0204345,
  equation (23)).
- Neumann–Zagier's asymptotic formula `vol(M̄(s)) = vol(M) − π² Σ_i Q_i(p_i, q_i)⁻¹ + O(Σ Q_i⁻²)`
  (Neumann–Zagier, Theorem 1A) refines the convergence; it is a target here. Route: integrate the
  Schläfli formula from `α = 0`, where `V` tends to `vol(M)` by the route of the convergence
  above, to `α_i = 2π`. The relation `p_i u_i + q_i v_i = i α_i` and, to leading order,
  `v_i = τ_i u_i` (§4.3) give `u_i = i α_i / (p_i + q_i τ_i)` to leading order, and the real part
  of the core's complex length `r_i u_i + s_i v_i` (as in §4.2) has absolute value
  `ℓ_i = α_i / Q_i(p_i, q_i)` to leading order, so each filled torus contributes
  `−½ ∫₀^{2π} (α / Q_i) dα = −π² / Q_i` to the leading term.

**Checks.**
- *Figure-eight fillings approach from below.* Fillings of the figure-eight knot along slopes of
  large `Q` have volume slightly below `2.0298…`; this is GeometricTopology 7.4's Check
  "Fillings approach from below".
- *The Weeks manifold.* `0.9427… < 3.6638…`, the volume of the Whitehead link complement.

*Needs:* §§1.3, 4.2–4.4; GeometricTopology 7.2–7.3 (simplicial volume, measure homology,
proportionality).

### 4.6 Peripheral trace functions are nonconstant

Prove: for cusped hyperbolic `M` with one cusp and every nontrivial `γ ∈ P₁`, `I_γ` is nonconstant
on `X₀`; more generally, for `k` cusps and each `i`, `I_γ` for `1 ≠ γ ∈ P_i` is nonconstant on
`X₀` (Culler–Gordon–Luecke–Shalen, *Dehn surgery on knots*, Ann. of Math. 125 (1987),
Proposition 1.1.1). Route: write `γ = μ^p λ^q`; near `χ₀`, `I_γ = ±2 cosh((p u + q v)/2)` with
`v = τ u + O(|u|³)` (§4.3), and `p + q τ ≠ 0` because `Im τ ≠ 0`, so `I_γ ∓ 2` vanishes to order
exactly two in `u` and is not constant.

- `f_γ = I_γ² − 4` is a nonconstant regular function on `X₀` for every nontrivial peripheral `γ`.

**Checks.**
- *A constant peripheral trace off the canonical component.* On the line of abelian characters of
  a knot group `I_λ = 2` is constant, since the longitude lies in the commutator subgroup:
  nonconstancy is a property of `X₀`, not of every component.

*Needs:* §§3.2–3.3, 4.3.

**Examples.** The figure-eight knot (exceptional slopes, cusp shape, `Q`), the Whitehead link and the Weeks
manifold.

**Dependencies.** Layers 1–3; GeometricTopology 5.2, 7.2–7.4. Layer 4 supplies GeometricTopology 7.3 (the proof of the
stated theorem) and Layer 7.5 here.

## Layer 5: Culler–Shalen theory

### 5.1 The tree of `SL(2)` over a discretely valued field

For a field `F` with a discrete valuation `v` (Mathlib `Valuation`, with valuation ring `𝒪_v`),
build the tree `T_v`: vertices the homothety classes of `𝒪_v`-lattices in `F²`, edges the pairs of
classes with representatives `L ⊃ L' ⊃ ϖ L` (Serre, *Trees*, Chapter II, §1.1). Prove it is a tree
(Tau Ceti `TauCeti.SerreGraph` with its tree predicate; FreeGroupsAndLimitGroups 4.6), that
`SL(2, F)` acts on it without inversions, that the stabilizers of vertices are the
`GL(2, F)`-conjugates of `SL(2, 𝒪_v)` (two `SL(2, F)`-conjugacy classes, one for each
`SL(2, F)`-orbit of vertices; Boyer–Zhang, §4, p. 759, for the action of `PSL(2, F)`), and the
trace criterion: a finitely generated subgroup
`G ≤ SL(2, F)` fixes a vertex exactly when `v(tr g) ≥ 0` for every `g ∈ G` (Culler–Shalen,
Theorem 2.2.1). When the completion of `F` at `v` is a nonarchimedean local field, prove that
completion identifies `T_v` with ReductiveGroupsPartII RG2.2.4's building of `GL₂` over the
completion modulo the central line; the fields of §5.2, function fields over `ℂ`, have residue
field `ℂ`, and their trees are the ones built here directly.

**Checks.**
- *A hyperbolic element.* `diag(ϖ, ϖ⁻¹)` has trace of valuation `−1` and acts by translation of
  length two along the axis of the classes `[𝒪 ⊕ ϖ^n 𝒪]`.
- *Integral traces without integral entries.* `[[1, ϖ⁻¹], [0, 1]]` fixes the vertex
  `[𝒪 ⊕ ϖ 𝒪]`, not `[𝒪²]`.

*Needs:* Mathlib `Valuation`, `ValuationRing`, `Submodule`; Tau Ceti `TauCeti.SerreGraph`;
FreeGroupsAndLimitGroups 4.6–4.9; ReductiveGroupsPartII RG2.2.4.

### 5.2 Ideal points and the tautological representation

Let `C ⊆ X(Γ)` be an irreducible affine curve with function field `F = ℂ(C)`. An **ideal point** of
`C` is a place of `F/ℂ` (AlgebraicCurves Layer 0.3) at which some regular function of `C` has a
pole, equivalently a point of the smooth projective model not over `C` (AlgebraicCurves Layer 2).
Prove that there is a curve `D ⊆ R(Γ)` mapping onto `C` and a **tautological representation**
`P : Γ → SL(2, ℂ(D))`, `γ ↦` the matrix of coordinate functions, with `tr P(γ) = I_γ`
(Culler–Shalen, §1.4); and that at a place `w` of `ℂ(D)` over an ideal point `x` of `C`, some
`I_γ` has a pole, so by §5.1 the induced action of `Γ` on `T_w` has no fixed vertex.

**Checks.**
- *No ideal point is invisible.* At an ideal point every coordinate ring generator `I_{γ_i ⋯}` of
  §2.1 that has a pole witnesses the nontriviality; if none had, the place would not be ideal.

*Needs:* §§2.1, 5.1; AlgebraicCurves Layers 0, 2 and 6 (places, the affine model, extensions of
function fields).

### 5.3 Essential surfaces dual to actions on trees

For a compact orientable irreducible `3`-manifold `M̄` and an action of `π₁(M̄)` on a tree without
fixed vertex and without inversions, construct an equivariant map from the universal cover to the
tree, transverse to edge midpoints, and the dual surface, the image of the preimage of the
midpoints; prove that it can be chosen essential: nonempty, incompressible, `∂`-incompressible, no
component a sphere or `∂`-parallel, and every component's fundamental group contained in an edge
stabilizer (Culler–Shalen, Proposition 2.3.1; Shalen, *Representations of 3-manifold groups*,
Handbook of Geometric Topology). Combining with §5.2, an ideal point of a curve in
`X(π₁ M̄)` **detects** an essential surface. Prove: if `I_γ` is finite at the ideal point for some
nontrivial peripheral `γ ∈ P_i`, then every boundary component of the surface on `T_i` has slope
`γ` or the surface misses `T_i`; and if every peripheral `I_γ` is finite, the surface may be taken
closed (Culler–Shalen, Proposition 2.3.1; CGLS, Propositions 1.3.8 and 1.3.9, as restated in
Boyer–Zhang, Proposition 4.7).

- A boundary slope detected this way is a **strict boundary slope** in the sense of CGLS. Every
  hyperbolic knot exterior has at least two strict boundary slopes (CGLS, Proposition 1.3.9;
  Boyer–Zhang, Propositions 4.7 and 5.2): the canonical curve `X₀` is not projective, so it has ideal points, and §5.4's norm
  polygon has at least two pairs of vertices, each a detected slope.

**Checks.**
- *Small manifolds.* The figure-eight knot exterior is small (no closed essential surface), so every
  surface detected on its canonical curve has nonempty boundary, of slope `±4` (the boundary slopes
  of the figure-eight knot are `0` and `±4`; Hatcher–Thurston, *Incompressible surfaces in 2-bridge
  knot complements*).

*Needs:* §5.2; GeometricTopology 8.1 (loop theorem, Dehn's lemma) and 8.3 (incompressible surfaces,
normal position).

### 5.4 The Culler–Shalen seminorm

Let `M̄` have one torus boundary component and let `X₁ ⊆ X(π₁ M̄)` be an irreducible curve on which
`I_γ` is nonconstant for some peripheral `γ` (a **norm curve** when nonconstant for every nontrivial
peripheral `γ`). For `γ ∈ P₁`, `f_γ = I_γ² − 4`. Define `‖γ‖ = [ℂ(X₁) : ℂ(f_γ)]` when `f_γ` is
nonconstant and `0` otherwise, the degree of `f_γ` on the smooth projective model (AlgebraicCurves,
the degree of the pole divisor). Prove that `‖·‖` extends to a seminorm on `H₁(∂M̄; ℝ)`, a norm
for a norm curve; that for a norm curve its unit ball is a finite-sided polygon whose vertices are
rational multiples of detected boundary slopes; that the minimum `s = min_{γ ≠ 0} ‖γ‖` is positive;
and that `‖α‖ = s` for every slope `α` with `π₁ M̄(α)` cyclic that is not a boundary slope (CGLS, §1.4 for the
norm, Proposition 1.1.2 for the polygon and Corollary 1.1.4 for cyclic filling slopes;
Boyer–Zhang, Proposition 5.2 and §6). Route: `Z_x(f_γ)` counts zeros
at each place `x`; zeros at ideal points are bounded by the valuations of the eigenvalue functions;
at nonideal points a zero of `f_α` for a cyclic filling slope comes only from reducible characters,
which every `f_γ` shares; linearity of `γ ↦ Z_x(f_γ)` on the cone of slopes with
`Z_x(f_α) = min` gives the norm.

- For cusped hyperbolic `M` with one cusp, `X₀` is a norm curve (§4.6).

**Checks.**
- *Figure-eight knot.* The boundary slopes of the figure-eight knot are `0` and `±4`, and only
  `±4` are detected on `X₀`, so the unit ball of the norm on `X₀` is the parallelogram whose
  vertices are rational multiples of `±(4μ + λ)` and `±(−4μ + λ)`; the norm is invariant under the
  amphichirality symmetry `λ ↦ −λ`, and `‖μ‖ = s` is the minimum, attained on the meridian, a
  cyclic filling slope that is not a boundary slope.

*Needs:* §§4.6, 5.3; AlgebraicCurves Layers 0–3 (places, divisors, degrees).

**Examples.** The figure-eight knot (norm, boundary slopes); the
tree of `SL₂(ℂ((t)))`.

**Dependencies.** Layers 2–4; AlgebraicCurves Layers 0–3, 6; FreeGroupsAndLimitGroups Layer 4; ReductiveGroupsPartII
RG2.2.4; GeometricTopology 5.2, 5.4, 8.1–8.4. Layer 5 supplies Layers 6, 7 and 9.

## Layer 6: the A-polynomial

Let `M̄` have one torus boundary component, with meridian and longitude `(μ, λ)`. The **eigenvalue
variety** is the closure of the image of `R(π₁ M̄)` restricted to representations with `ρ(μ)`,
`ρ(λ)` upper triangular, under `ρ ↦ (ℓ, m)` (the upper-left entries), in `(ℂ^×)²`. The
**A-polynomial** `A_M(L, M) ∈ ℤ[L, M]` is the product, over the irreducible components of the
eigenvalue variety of dimension one not coming from abelian representations, of their defining
polynomials, normalized to coprime integer coefficients and defined up to sign and powers of `L`
and `M` (Cooper–Culler–Gillet–Long–Shalen, §2). Prove: `A_M` is well defined up to that
normalization and can be chosen with integer coefficients; it involves only even powers of `M`
for knots in `S³`; it is nontrivial (not a unit) for every hyperbolic knot exterior (its
canonical component maps to a curve, §4.6); the slopes of the sides of the Newton polygon of `A_M`
are boundary slopes of `M̄` (CCGLS, Theorem 3.4); and `A_M(L⁻¹, M⁻¹)` equals `A_M(L, M)` up to
units of `ℤ[L^{±1}, M^{±1}]`, from the symmetry `(m, ℓ) ↦ (m⁻¹, ℓ⁻¹)` of the eigenvalue variety.

**Checks.**
- *Figure-eight knot.* `A(L, M) = −2 + M⁴ + M⁻⁴ − M² − M⁻² − L − L⁻¹` (CCGLS, Appendix), so its
  Newton polygon has sides of slopes `±4`, the boundary slopes of §5.3's Check.
- *Trefoil.* `A(L, M) = L M⁶ + 1` for one chirality and `L + M⁶` for the other, so the Newton
  polygon has the single slope `±6`, the slope of the cabling annulus; the trefoil is not
  hyperbolic and its A-polynomial is still nontrivial.
- *Abelian factor excluded.* The abelian representations give the factor `L − 1`, which the
  definition removes; including it would add the slope `0` for every knot.

*Needs:* Layers 2–5; Mathlib `Polynomial`, `MvPolynomial`.

## Layer 7: two-bridge knots and double twist knots

### 7.1 Riley's normal form and the Riley polynomial

The TanglesLongKnotsAndSatellites roadmap §6.4 owns Riley's normal form (every
nonabelian representation into `SL(2, ℂ)` of a group generated by two conjugate elements `a, b` is
conjugate to `a ↦ A(m)`, `b ↦ B(m, r)`, irreducible exactly when `r ≠ 2`), Riley's criterion (for
a two-bridge relation, GeometricTopology 4.4.8's `G(p, q)` and the double twist presentations of
the Conventions among them, the assignment extends to the group exactly when the Riley polynomial
vanishes, the entries of the relation matrix generating its ideal), the integrality
`F ∈ ℤ[u, y]` and the Chebyshev recursion for `J(k, 2n)`. This roadmap consumes them in the variables of the Conventions, `F(r, y) = F_{w_k^{−n}}(u, y)` with `u = r − 2`,
and records the character-variety reading: a nonabelian representation in normal form has
`(I_{ab⁻¹}, I_a) = (r, m + m⁻¹)`, and `(m, r)`, `(m⁻¹, r)` give the same character.

**Checks.**
- *Normal form at `r = 2`.* For `r = 2`, `A(m)` and `B(m, 2) = diag(m, m⁻¹)` share the eigenvector
  `e₁`, so the representation is reducible, and it is nonabelian since `A(m) ≠ B(m, 2)`.
- *Dictionary.* The trefoil value `F = y − 1 − u` of TanglesLongKnotsAndSatellites
  §6.4 becomes `y − r + 1`, and its figure-eight value `u² + (3 − y) u + 3 − y` becomes
  `(1 − r) y + r² − r + 1` (by evaluation at `u = r − 2`).

*Needs:* Layer 2; TanglesLongKnotsAndSatellites §6.4; GeometricTopology 4.4.8.

### 7.2 The nonabelian character curve

Prove that the nonabelian part of the character variety of a two-bridge or double twist knot is the
plane curve `F(r, x² − 2) = 0` in `(r, x) = (I_{ab⁻¹}, I_a)`, and its `PSL(2, ℂ)` version the curve
`F(r, y) = 0` (§2.3), from §7.1 and §2.1 (characters of nonabelian representations, which are
conjugate to normal forms, are determined by `(I_a, I_{ab⁻¹})` because `X(F₂) ≅ 𝔸³` through
`(I_a, I_b, I_{ab})` and `I_b = I_a`). For `k = 4`, give the coordinate-free form of the same curve
from the double-twist identities of SurfaceGroupCharacterVarieties §0.7: with `x = I_a`, `t = I_{ab⁻¹}`, `s = 2 + t² (t − 2)(t + 2 − x²)` and
`q = 1 − t (t − 1)(t + 2 − x²)`, a nonabelian representation of `F(a, b)` with `I_a = I_b` factors
through the group of `J(4, 2n)` exactly when `S_{n−1}(s) q − S_{n−2}(s) = 0`, since then
`ρ(a) ≠ ρ(b)`.

**Checks.**
- *Trefoil.* For `J(2, 2)` (and `G(3, 1)`), `F = m⁴ − (r − 1) m² + 1` up to sign and `m^{±2}`, the
  line `y = r − 1`.
- *Figure-eight knot.* For `J(2, −2)` (and `G(5, 3)`), `F = m²((1 − r) y + r² − r + 1)` up to sign,
  the curve `(1 − r) y + r² − r + 1 = 0`.
- *`J(4, 2)` and `J(4, −2)`.* `F` is `(r − r²) y + r³ − r² − 1` and
  `(r + r² − r³) y + r⁴ − r³ − r² + 1` respectively, up to units. For `J(4, 2)` the scalar of §0.7
  at `n = 1` is `q = 1 − r (r − 1)(r + 2 − x²)`, which is `−((r − r²) y + r³ − r² − 1)` at
  `y = x² − 2` (by evaluation): the two descriptions agree.
- *`J(4, 4)` is reducible.* `F` factors as `(r² y − r³ + 1)((r³ − 3r² + 2r) y − r⁴ + 3r³ − 2r² − 1)`
  up to units, two components, as Macasieb–Petersen–van Luijk, Theorem 1.1(2), predicts for
  `Y(l, l)`, `l = 4`.
- *Coincidences of the family.* `J(3, 2)` has the same Riley polynomial as `J(2, −2)`: they are the
  same knot, `J(2, l) = J(−2, l − 1)` read with `J(k, l) = J(l, k)`.

*Needs:* §§2.1, 2.3, 7.1; SurfaceGroupCharacterVarieties §§0.4, 0.7.

### 7.3 The knots `J(k, l)` and their groups

From the TanglesLongKnotsAndSatellites roadmap take the knots `J(k, l)` for `kl` even
(§6.1), their two-bridge form `K(p, q)` with `p = |kl − 1|` and the torus knots `J(±1, l)` (§6.1),
the identification of their groups with `⟨a, b | a w_k^n = w_k^n b⟩` for `l = 2n` and
`⟨a, b | a w_k^n b = w_k^{n+1}⟩` for `l = 2n + 1` (§6.2; Macasieb–Petersen–van Luijk, (4)–(6)), and
the Alexander polynomial `Δ_{2m, 2n}(t) = nm t² + (1 − 2nm) t + nm` with the fibredness criterion
(§6.3, there normalized symmetrically). The hyperbolicity of `J(k, l)` for
`|k|, |l| ≥ 2` other than the trefoil (Hatcher–Thurston, Theorem 1, with Thurston's
hyperbolization of Haken manifolds) is not proved here; the theorems below that use it carry it
as the hypothesis `TauCeti.IsFiniteVolumeHyperbolic` on the complement.

**Checks.**
- *The hyperbolicity hypothesis excludes the trefoil.* `J(2, 2)` is the torus knot `T(2, 3)`, whose
  exterior is Seifert fibred (the GraphManifolds roadmap §3.3), so it carries no
  hyperbolic structure and §7.5 does not apply to it, although §7.2 describes its curve.

*Needs:* the TanglesLongKnotsAndSatellites roadmap §§6.1–6.3; GeometricTopology
4.4.8, 4.10.

### 7.4 The theorems of Macasieb, Petersen and van Luijk

Prove, for nonzero integers `k, l` with `l` even, `|k| ≥ 2` and `k ≠ l` (Macasieb–Petersen–van
Luijk, *On character varieties of two-bridge knot groups*, Proc. London Math. Soc. 103 (2011),
Theorems 1.1 and 1.2):

1. the `PSL(2, ℂ)` character curve `Y(k, l)` (the nonabelian part, §2.3) is irreducible, of
   geometric genus `(⌊|k|/2⌋ − 1)(|l|/2 − 1)`, and hyperelliptic exactly when `|k| ≤ 5` or
   `|l| ≤ 5`; for `|l| > 2`, `Y(l, l)` has two components, the canonical one `Y₀(l, l)` of genus `0`
   and the other of genus `(|l|/2 − 2)²`;
2. the `SL(2, ℂ)` curve `X(k, 2n)` is irreducible of genus `3|mn| − |m| − a|n| + b` with
   `m = ⌊k/2⌋`, `a = 4` if `k` is odd and negative and `1` otherwise, and `b = 2` if `k` is odd and
   `k < 0 < l`, `b = 1` if `k` is odd and `l < 0`, `b = −1` if `k` is even and `kl > 0`, `b = 0`
   otherwise; for `|l| > 2`, `X(l, l)` has two components, of genera `|n| − 1` and
   `3n² − 7|n| + 5`.

Route: their non-recursive model `C(k, l)` of `Y(k, l)` (Proposition 3.8), the smooth birational
model `D(k, l) ⊂ ℙ¹ × ℙ¹` (equation (12), Proposition 4.4), irreducibility by Newton polygons
(§5) and the genus by the adjunction formula on `ℙ¹ × ℙ¹` and Hurwitz (§6). The genus is
AlgebraicCurves' genus of the function field (Layer 3.4 there), and irreducibility is geometric
irreducibility (irreducible over `ℂ`). In particular for `k = 4`, `l = 2n`, `n ≠ 2`, the curve
`Y(4, 2n)` is irreducible of genus `|n| − 1`.

**Checks.**
- *Genus one.* `X₀` has genus one exactly for the figure-eight knot `J(2, −2)` and for `J(4, 4)`
  (Macasieb–Petersen–van Luijk, after Theorem 1.2).
- *Twist knots.* For `k = 2` the genus formula for `Y` gives `0`, and `X(2, l)` has genus
  `c(2, l) − 3` for `l ≠ −1, 0, 1, 2` (their Corollary 1.5).
- *Figure-eight curve.* `(1 − r) y + r² − r + 1 = 0` is rational in `(r, y)` (solve for `y`), genus
  `0` = `(1 − 1)(1 − 1)` for `(k, l) = (2, −2)`.

*Needs:* §§7.2–7.3; AlgebraicCurves Layers 3 and 7 (genus, Hurwitz); Mathlib `Polynomial`.

### 7.5 Peripheral traces on the double twist curves

For `J(k, 2n)` with hyperbolic complement and canonical component `X₀`, prove that the trace of the
preferred longitude `I_λ` is nonconstant on `X₀` and that `h = (I_λ² − 4)/(I_μ² − 4)` is a regular
function on a dense open subset of `X₀` not identically zero (§4.6; the preferred longitude in the
Hoste–Shanahan presentation is Hoste–Shanahan's). For `J(4, 2n)` with `n ≠ 0, 2`,
`X₀ = X(4, 2n)` by §7.4, so `I_λ` and `h` are nonconstant on the whole nonabelian character curve.

**Checks.**
- *Figure-eight knot.* At the complete structure `I_μ = ±2`, `I_λ = −2` (§1.4's longitude sign), and
  near it `h → τ_std² = −12`, the square of the cusp shape (§4.3: `I_γ ∓ 2 ∼ ± (u_γ)²/4`).

*Needs:* §§4.3, 4.6, 7.3–7.4.

**Examples.** The trefoil, the figure-eight knot, `J(4, ±2)`, `J(4, 4)`.

**Dependencies.** Layers 2–5; TanglesLongKnotsAndSatellites §§6.1–6.4; SurfaceGroupCharacterVarieties
§§0.4, 0.7; GeometricTopology 4.4.8, 4.10;
AlgebraicCurves.

## Layer 8: the JSJ theorem and isotopy of homeomorphisms

### 8.1 The JSJ theorem

Prove `TauCeti.JSJTheorem` (GeometricTopology 8.5, `jsj_theorem` in its `Suggested.lean`): every
closed orientable irreducible `3`-manifold has a minimal family of disjoint locally flat
incompressible tori whose complementary pieces are Seifert fibred or atoroidal, unique up to
ambient isotopy (Jaco–Shalen; Johannson; Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem
1.9). Route (Hatcher, §1.2): Kneser–Haken finiteness (normal surfaces with respect to a
triangulation, GeometricTopology 8.3 and 11.2) bounds a maximal family of disjoint nonparallel
incompressible tori; Lemma 1.10 (essential surfaces in `S¹ × D²`) and Lemma 1.11 (an incompressible surface with
boundary on tori is `∂`-incompressible or a `∂`-parallel annulus), Propositions 1.12 and 1.14
(essential surfaces in Seifert fibred manifolds are vertical or horizontal, and which of these are
essential), Proposition 1.13 (Seifert manifolds are irreducible), Corollary 1.15 and Lemmas
1.16–1.18 (Seifert fiberings of `S¹ × D²`, essential annuli in Seifert fibred manifolds) give the
uniqueness of the minimal family.

**Checks.**
- *Minimality.* GeometricTopology 8.5's Checks: `T³` has the empty family; two glued trefoil
  exteriors have one torus.
- *Atoroidal pieces need not be hyperbolic without geometrization.* The theorem says atoroidal, not
  hyperbolic: the identification uses geometrization (GeometricTopology 8.6) and is not part of it.

*Needs:* GeometricTopology 8.1–8.4, 11.2; Tau Ceti `TauCeti.JSJTheorem`, `TauCeti.IsJSJDecomposition`,
`TauCeti.IsTorusDecomposition`, `TauCeti.IsAtoroidal`, `TauCeti.IsSeifertFibered`.

### 8.2 The relative JSJ theorem

Prove GeometricTopology 8.5.1's relative form: for a compact orientable irreducible `3`-manifold
with incompressible torus boundary, the characteristic torus family exists, is unique up to ambient
isotopy relative to the boundary, and every homeomorphism carries it to itself up to such isotopy
(Hatcher, Theorem 1.9 with boundary). Prove that `TauCeti.IsPeripheralTorus` and
`TauCeti.IsAtoroidal` on the interior agree with boundary parallelism and atoroidality of the
compact core, the equivalence GeometricTopology 8.5.1 asks for. Route: the closed argument of §8.1
with Kneser–Haken finiteness relative to the boundary and the annulus lemmas for boundary
collars.

**Checks.**
- *Cable spaces.* A cable space is Seifert fibred with two boundary tori, so its characteristic
  family is empty; the GraphManifolds roadmap §3.2's cable spaces test this.

*Needs:* §8.1; GeometricTopology 8.5.1; Tau Ceti `TauCeti.IsPeripheralTorus`.

### 8.3 Waldhausen's isotopy theorem and the mapping classes of `T³`

Prove **Waldhausen's isotopy theorem**: two homeomorphisms of a closed orientable Haken
`3`-manifold that are homotopic are isotopic, and the same relative to the boundary for compact
Haken manifolds with incompressible boundary, homotopy and isotopy taken relative to the boundary
when the homotopy is (Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann.
of Math. 87 (1968)). Route: by induction along a Haken hierarchy (GeometricTopology
8.3), using that homotopic incompressible surfaces are isotopic (Waldhausen) and the
case of the ball (Alexander's trick, GeometricTopology 8.1). Combined with GeometricTopology 8.3's
`waldhausen_theorem` (homotopy equivalences are homotopic to homeomorphisms), deduce for a closed
orientable aspherical Haken manifold `N` that `π₀ Homeo(N) → Out(π₁ N)` is an isomorphism. Through
GeometricTopology 11.2's comparison of homeomorphisms and diffeomorphisms of `3`-manifolds and Cerf's
theorem (the CerfTheory roadmap), deduce the same for `π₀` of the diffeomorphism group
(`TauCeti.Diffeotopy` classes).

Prove for the `3`-torus `T³ = ℝ³/ℤ³`: every diffeomorphism of `T³` is diffeotopic to a unique linear
diffeomorphism `x ↦ A x`, `A ∈ GL₃(ℤ)`, namely for `A` its action on `H₁(T³; ℤ) = ℤ³`, so
`π₀ Diff(T³) ≅ GL₃(ℤ)` and `π₀ Diff⁺(T³) ≅ SL₃(ℤ)`. Route: `T³` is Haken (a coordinate torus is
incompressible) and aspherical with `π₁ = ℤ³`, so `Out(π₁) = GL₃(ℤ)`, realized by the linear maps.
`Suggested.lean` states the closed orientable case of the isotopy theorem as
`exists_diffeotopy_of_homotopic` and the `T³` theorem as `existsUnique_diffeotopic_torusLinear`,
for `Torus3 = (ℝ/ℤ)³` with model `torus3Model` and `torusLinear A` the linear map `x ↦ A x`,
written with Tau Ceti's `Matrix.smulVecHom`.
This is the input that the FourDimensionalTorusSurgery roadmap names for
gluings of `D² × T²` by diffeomorphisms of `T³` that are not given in linear form.

**Checks.**
- *Injectivity is visible on homology.* Distinct `A ≠ A'` in `GL₃(ℤ)` give linear diffeomorphisms
  acting differently on `H₁(T³; ℤ)`, an isotopy invariant, so they are not diffeotopic; the content
  of the theorem is surjectivity onto the linear maps.
- *`T²` analogue.* For the torus `π₀ Diff(T²) = GL₂(ℤ)` (GeometricTopology 1.7.2), the
  two-dimensional case of the same pattern.
- *Orientation.* The linear map of `diag(−1, 1, 1)` reverses orientation, so
  `π₀ Diff⁺(T³) = SL₃(ℤ)` has index two.

*Needs:* GeometricTopology 1.7.2, 8.1, 8.3, 11.2; the CerfTheory roadmap (Cerf's theorem); Tau Ceti
`TauCeti.Diffeotopy`, `TauCeti.IsAspherical`, `Matrix.smulVecHom`; Mathlib
`Matrix.GeneralLinearGroup`.

### 8.4 Hyperbolicity of atoroidal pieces

Prove: if `M̄` is a compact connected orientable irreducible
`3`-manifold whose boundary is a nonempty union of tori, atoroidal (every incompressible torus is
parallel into `∂M̄`) and not Seifert fibred, then its interior carries a complete hyperbolic metric
of finite volume (`TauCeti.IsFiniteVolumeHyperbolic`). This is Thurston's hyperbolization theorem
for Haken manifolds in the case of torus boundary (Thurston, *Three dimensional manifolds, Kleinian
groups and hyperbolic geometry*, Bull. Amer. Math. Soc. 6 (1982), Theorem 2.6, as restated in
Boyer–Zhang, p. 740); this roadmap derives it from geometrization as GeometricTopology 8.6 states
it. Route: `∂M̄` is incompressible, since a compressible boundary torus would make the irreducible
`M̄` a solid torus, which is Seifert fibred; so the double `DM̄` of `M̄` along `∂M̄` is closed,
orientable and irreducible. Cut along `∂M̄` it is two copies of `M̄`, both atoroidal, and no
proper subfamily of the tori of `∂M̄` will do: the piece containing a dropped torus `T₀` would be
atoroidal only if `T₀` cobounded a product region `T² × [0, 1]` with another torus of `∂M̄`, so
that `M̄ ≅ T² × [0, 1]`, and Seifert fibred only with `T₀` vertical or horizontal in it (Hatcher,
Proposition 1.12), and either way `M̄` would be Seifert fibred. So the tori of `∂M̄` form the JSJ
family of `DM̄` (§§8.1–8.2). Geometrization (GeometricTopology 8.6, the statement
`TauCeti.GeometrizationConjecture`) gives `DM̄` a geometric torus decomposition, whose pieces
are Seifert fibred or atoroidal (GeometricTopology 7.3), so an inclusion-minimal subfamily of it
is a JSJ family, carried onto `∂M̄` by an ambient isotopy (§8.1).
The remaining tori in each copy of `M̄` are incompressible there, hence parallel into `∂M̄`, and
cut off product collars `T² × [0, 1]`; the piece they leave is homeomorphic to the interior of
`M̄`, is not Seifert fibred, and is therefore finite-volume hyperbolic.

*Needs:* §§8.1–8.2; GeometricTopology 7.3 (finite-volume hyperbolic manifolds are atoroidal), 8.4
(Seifert fibred spaces) and 8.6 (geometrization); Tau Ceti `TauCeti.GeometrizationConjecture`,
`TauCeti.IsGeometricTorusDecomposition`, `TauCeti.IsFiniteVolumeHyperbolic`.

## Layer 9: cyclic surgery and the Gordon–Luecke theorem

### 9.1 The cyclic surgery theorem

Prove the **cyclic surgery theorem**: if `M̄` is a compact connected orientable irreducible
`3`-manifold with torus boundary that is not Seifert fibred, and `π₁ M̄(α)` and `π₁ M̄(β)` are
cyclic, then `Δ(α, β) ≤ 1` (Culler–Gordon–Luecke–Shalen, *Dehn surgery on knots*, the Cyclic Surgery
Theorem). Route: when `M̄` is atoroidal its interior is hyperbolic (§8.4), so its
canonical curve `X₀` is a norm curve (§5.4); by §5.4 cyclic slopes that are not
boundary slopes have norm `s`, and the norm of a slope at distance `≥ 2` from another of norm `s`
exceeds `s` unless both lie on one side of the unit polygon; the boundary-slope case is handled by
the incompressible surfaces of §5.3 and their intersection with the filling solid tori; for
`M̄` toroidal, the JSJ decomposition (Layer 8) reduces to the outermost piece, which is a cable space
or, by §8.4, a hyperbolic piece, and cyclic fillings of cable spaces are classified
(CGLS, Chapter 2; its Theorem 2.0.1, that a torus boundary component compressing in two fillings at distance at least two
forces a cable space, is used in this form in Boyer–Zhang, §§7 and 9, and is proved in the
DehnSurgeryIntersectionGraphs roadmap §4.3). State it for knot exteriors in `S³` in GeometricTopology
5.4's form (`cyclic_surgery_theorem` in GeometricTopology's `Suggested.lean`): every cyclic filling of
a knot exterior that is not Seifert fibred is along the meridian or an integral slope.

**Checks.**
- *Seifert fibred exteriors are excluded.* The exterior of `T(2, 3)` has cyclic fillings along
  `∞`, `5` and `7` (lens spaces `L(5, 4)` and `L(7, 4)` up to orientation; Moser), at distances
  `1` from `∞` but `2` from each other: the hypothesis is needed.
- *Distance one is attained.* Berge knots have lens space fillings along integral slopes, at
  distance `1` from the meridian.

*Needs:* §§5.3–5.4, 8.1–8.2 (JSJ), 8.4 (hyperbolicity of atoroidal pieces); the
DehnSurgeryIntersectionGraphs roadmap §4.3 (CGLS Theorem 2.0.1); GeometricTopology 5.2, 5.4, 7.3 (finite-volume
hyperbolic manifolds are atoroidal), 8.4 (Seifert fibred spaces, Moser's
fillings of torus knots, GeometricTopology 8.4 and the GraphManifolds roadmap §3.3) and 8.6
(geometrization); Tau Ceti `TauCeti.GeometrizationConjecture`,
`TauCeti.IsGeometricTorusDecomposition`, `TauCeti.IsFiniteVolumeHyperbolic`.

### 9.2 The Gordon–Luecke theorem

The **Gordon–Luecke theorem** in GeometricTopology 5.3's filling form, that for a nontrivial tame
knot `K ⊂ S³` and a slope `r` on its exterior `X_K`, `X_K(r) ≅ S³` implies `r = μ_K`
(Gordon–Luecke, *Knots are determined by their complements*, J. Amer. Math. Soc. 2 (1989),
Theorem 2), is proved for every solid-torus neighbourhood in the DehnSurgeryIntersectionGraphs
roadmap §6.2, by the intersection graphs of planar surfaces that thin position gives, without the
cyclic surgery theorem; its §6.5 derives Property P from it and the Poincaré conjecture. Both are
consumed here as stated, and they contain GeometricTopology's `gordon_luecke_theorem` and
`property_P`. Deduce the theorem on complements, GeometricTopology 8.1's `gordon_luecke` (their
Theorem 1): for nontrivial knots `K`, `J` with a homeomorphism `h : X_K ≃ₜ X_J` of exteriors, the
filling theorem applied to `J` and the slope `h_*μ_K`, whose filling is `S³` by transport, gives
`h_*μ_K = μ_J`, and GeometricTopology 8.1's extension theorem extends `h` to a homeomorphism of
`S³` carrying `K` onto `J`. If one of `K`, `J` is the unknot, both exteriors have group `ℤ`, and
GeometricTopology 8.1's knot-group theorem makes both unknots.

**Checks.**
- *Nontriviality is needed.* The unknot has `S³` fillings along every slope `1/n`, and its exterior
  has self-homeomorphisms not preserving the meridian.
- *Homology does not suffice.* For every knot the filling along a slope of value `±1` is a homology
  sphere, so the theorem is not a homological statement; for the trefoil the `+1` filling is the
  Poincaré sphere (for one chirality), with finite nontrivial `π₁`.

*Needs:* the DehnSurgeryIntersectionGraphs roadmap §6.2; GeometricTopology 5.1–5.3, 8.1 (Dehn's
lemma, the knot-group theorem, the extension theorem).

## Layer 10: the classification of lens spaces

Let `m ≥ 1`, `n ≥ 1` and `q = (q₁, …, q_n)` units mod `m`. The **lens space** `L(m; q₁, …, q_n)` is
Tau Ceti's `TauCeti.LensSpace m q` (`q : Fin n → (ZMod m)ˣ`), the quotient of the unit sphere
`S^{2n−1} ⊂ ℂⁿ` by the free action of `ℤ/m` whose generator `t` acts by
`(z_j) ↦ (e^{2πi q_j/m} z_j)`, a closed manifold of dimension `2n − 1`. The three-dimensional lens
space `L(p, q)` is `TauCeti.LensSpace p ![1, q]`. Write `r_j` for the residue with
`q_j r_j ≡ 1 (mod m)`; Milnor's `L_m(r₁, …, r_n)` is this space. Prove the **classification of lens
spaces** (Reidemeister for `n = 2`, Franz and de Rham in general; Milnor, *Whitehead torsion*, Bull.
Amer. Math. Soc. 72 (1966), §12, Classification Theorem 12.7):

`L(m; q₁, …, q_n)` and `L(m; q′₁, …, q′_n)` are diffeomorphic exactly when there are a unit `a`
mod `m`, a permutation `σ` of `{1, …, n}` and signs `ε_j` with `q′_j ≡ ε_j a q_{σ(j)} (mod m)` for
every `j`, and they are then isometric for the round metrics. In dimension three (`n = 2`) the same
condition characterizes homeomorphic lens spaces, since a homeomorphism between smooth
`3`-manifolds is isotopic to a diffeomorphism (GeometricTopology 11.2). `Suggested.lean` states the
smooth form as `nonempty_lensSpace_diffeomorph_iff` and the topological form in dimension three as
`nonempty_lensSpace_homeomorph_iff`. The route uses only the combinatorial invariance of torsion;
the classification up to homeomorphism in dimensions at least five rests on the topological
invariance of Whitehead torsion and is outside this roadmap (*Scope and ownership*).

The route.

1. *Sufficiency.* Permuting the coordinates of `ℂⁿ` realizes `σ`, complex conjugation of the
   `j`-th coordinate realizes `ε_j = −1` (and reverses orientation), and replacing the generator
   `t` by `t^b` with `a b ≡ 1` realizes the factor `a`; each is an isometry of `S^{2n−1}`
   intertwining the two actions (Milnor, §12, *Some diffeomorphisms*).
2. *Cell structure.* `L` has a CW structure with one cell `e^k` in each dimension
   `0 ≤ k ≤ 2n − 1`, lifting to a `ℤ[t]/(t^m − 1)`-free structure on `S^{2n−1}` with boundary
   relations `∂e^{2k−1} = (t^{r_k} − 1) e^{2k−2}` and `∂e^{2k} = (1 + t + ⋯ + t^{m−1}) e^{2k−1}`
   (Milnor, §12.3, after Franz and de Rham); it has a subdivision which is a smooth triangulation.
   For `n = 2` this is GeometricTopology 5.4.2's cellular complex of the cyclic cover.
3. *Torsion.* Lens spaces are special in Milnor's sense (finite abelian `π₁` acting trivially on the
   rational homology of the universal cover), so the torsion `Δ(L)` of the acyclic complex
   `N C(L̃; ℚ)`, `N` the augmentation-complement ideal of `ℚ[ℤ/m]`, is defined in the units of `N` up
   to `± t^k`, invariant under subdivision (Milnor, Lemma 12.4), on MorseNovikov §4.1's based torsion
   of chain complexes; the boundary relations give `Δ(L) ~ (t^{r₁} − 1) ⋯ (t^{r_n} − 1)` (Milnor, §12,
   the computation after Lemma 12.5). Under the characters `t ↦ ζ`, `ζ ≠ 1` an `m`-th root of unity,
   this is the Reidemeister–Franz torsion `∏_j (ζ^{r_j} − 1)`, for `n = 2` the inverse of
   `(ζ − 1)(ζ^r − 1)` in the normalization of the cellular cochains.
4. *Invariance.* `Δ` is a combinatorial invariant (step 3), hence a diffeomorphism invariant through
   smooth triangulations. A diffeomorphism may change the generator of `π₁`, which replaces `t` by
   `t^b`.
5. *Franz independence.* The units `t^r − 1` of `N`, `1 ≤ r < m/2`, `(r, m) = 1`, satisfy no
   multiplicative relation, and `t^{−r} − 1 = −t^{−r}(t^r − 1)` (Milnor, Lemma 12.6, the Franz
   Independence Lemma, citing Franz 1935 and de Rham). So
   `∏_j (t^{b r′_j} − 1) ~ ∏_j (t^{r_j} − 1)` forces the multisets `{±b r′_j}` and `{±r_j}` to agree,
   which is the condition above after inverting residues.

**Corollary.**
- *Dimension three* (the necessity half that GeometricTopology 5.4.2 states and consumes): if
  `L(p, q) ≅ L(p, q′)` then `q′ ≡ ±q^{±1} (mod p)`, and `q′ ≡ q^{±1}` if the homeomorphism preserves
  orientation (Reidemeister, *Homotopieringe und Linsenräume*, Abh. Math. Sem. Univ. Hamburg 11
  (1935); Brody, Ann. of Math. 71 (1960)). With `q = (1, q)`, a permutation `σ = id` forces
  `a ≡ ±1` and `q′ ≡ ±q`, and the transposition forces `a ≡ ±q⁻¹` and `q′ ≡ ±q⁻¹`.

**Checks.**
- *Homotopy equivalent but not homeomorphic, dimension three.* `L(7, 1)` and `L(7, 2)` are
  homotopy equivalent, since `1 · 2 ≡ 3² (mod 7)` satisfies the criterion
  `r′₁ ⋯ r′_n ≡ ± kⁿ r₁ ⋯ r_n (mod m)` for some `k` (Milnor, §12.1, after Rueff and Olum; it is
  unchanged on passing from the `r_j` to the `q_j`, replacing `k` by `k⁻¹`), and not homeomorphic,
  since `2 ≢ ±1` and `2⁻¹ = 4 ≢ ±1 (mod 7)`: torsion sees what homotopy does not.
- *Dimension five.* `L(5; 1, 1, 1)` and `L(5; 1, 1, 2)` are homotopy equivalent, since every unit
  mod `5` is a cube (`1, 3, 2, 4` are the cubes of `1, 2, 3, 4`), and not diffeomorphic: the residues
  of `a(1, 1, 1)` lie in a single class `{±a}`, while `{1, 1, 2}` meets two classes.
- *`L(5, 1)` versus `L(5, 2)`.* `2 ≢ ±1` and `2⁻¹ = 3 ≢ ±1 mod 5`, so they are not homeomorphic;
  they are not homotopy equivalent either, `1 · 2 = 2` not being `±` a square mod `5`.
- *Small orders.* For `m ∈ {1, 2, 3, 4, 6}` every unit is `±1`, so all lens spaces of a given
  dimension and order are diffeomorphic (Milnor, §12, the example after *Some diffeomorphisms*).

*Needs:* GeometricTopology 5.4.2 (the case `n = 2` of the cell structure), 11.2; MorseNovikov §4.1;
Tau Ceti `TauCeti.LensSpace`, `TauCeti.LensSpace.mk`, `TauCeti.lensRotation`; Mathlib
`IsPrimitiveRoot`, `CyclotomicField`, `Equiv.Perm`, `ZMod`.

## Layer 11: the Thurston norm and Euler classes of foliations

### 11.1 The Thurston norm

For a compact oriented `3`-manifold `M`, extend GeometricTopology 5.4.1's integral surface minimum
`x(α) = min χ₋(S)` over properly embedded oriented surfaces `S` representing
`α ∈ H₂(M, ∂M; ℤ)`, with `χ₋(S) = Σ max(0, −χ(S_j))` over components, to the **Thurston norm** on
`H₂(M, ∂M; ℝ)`: prove `x(nα) = n x(α)` and `x(α + β) ≤ x(α) + x(β)` by the double-curve sum of
transverse surfaces, extend to `ℚ` by homogeneity and to `ℝ` by continuity, and prove that `x` is a
seminorm whose unit ball is a polyhedron defined by finitely many integral linear inequalities, a
norm when `M` contains no essential sphere, disc, torus or annulus of nonzero class (Thurston, *A
norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), Theorem 1 for the norm and
Theorem 2 for the polyhedral unit ball). Define
the dual norm on `H²(M, ∂M; ℝ) ≅ H₁(M; ℝ)`, the dual of `H₂(M, ∂M; ℝ)`, which is `H²(M; ℝ)` when
`M` is closed, and prove that its unit ball is the convex hull of finitely many
integral points (Thurston, *A norm for the homology of 3-manifolds*, Theorem 2). By Poincaré–Lefschetz duality `x` is also a seminorm on
`H¹(M; ℝ)`.

Prove Thurston's fibred face theorem: if no fibration of `M` over the circle has fibre a sphere,
disc, annulus or torus (the fibrations on whose classes `x` vanishes), the classes of `H¹(M; ℤ)`
represented by fibrations of `M` over the circle are the integral points in the open cones over a
union of top-dimensional open faces of the unit ball, the **fibred faces** (Thurston, *A norm for
the homology of 3-manifolds*, Theorem 5), through Tischler's
correspondence between fibrations and nonvanishing closed `1`-forms and the Euler class of the
tangent plane field of a fibration (§11.2).

**Checks.**
- *Knot exteriors.* For a knot exterior `H₂(X_K, ∂X_K) = ℤ` with generator a Seifert surface, and
  `x = 2 g(K) − 1` for `g(K) ≥ 1`: for the trefoil `x = 1`, the unit ball `[−1, 1]`, and its two
  faces are fibred.
- *Seminorm, not norm.* For `T² × [0, 1]` every class is represented by tori and annuli, `x = 0`.
- *Torus fibres are excluded.* On `T³` every class is represented by tori, so `x = 0` and the unit
  ball is all of `H¹(T³; ℝ)`, with no faces, while every nonzero class of `H¹(T³; ℤ)` is fibred,
  by the tori of a linear map `T³ → S¹`: without the hypothesis the theorem would fail. On
  `Σ_g × S¹`, `g ≥ 2`, the hypothesis holds although `x` is only a seminorm: `x` is `(2g − 2)|b|`,
  `b` the value of the class on the circle factor `{pt} × S¹`, the unit ball is the slab
  `|b| ≤ 1/(2g − 2)`, and the open cones over its two faces are the classes with `b ≠ 0`, exactly
  the fibred ones.

*Needs:* GeometricTopology 5.4.1 (integral surface minimum), 8.1; AlgebraicTopology 6.4
(Poincaré–Lefschetz duality); Mathlib `Seminorm`, `Polyhedron`-style finite intersections of
half-spaces (`Set.iInter` of `{x | f x ≤ c}`).

### 11.2 Euler classes of plane fields and foliations

For a transversely oriented codimension-one foliation `F` of an oriented `3`-manifold, the tangent
plane field is an oriented rank-two bundle (GeometricTopology 10.1), and its Euler class is Tau Ceti's
`TauCeti.Foliation.eulerClass`, compared with CharacteristicClasses C2's Euler class of an oriented
plane bundle. Prove: the Euler class of every oriented plane field on a closed orientable
`3`-manifold is even, its reduction mod `2` being `w₂` of the plane field, equal to `w₂(M) = 0`
(Thurston, *A norm for the homology of 3-manifolds*); reversing the transverse orientation negates it; and for a fibration over the
circle with fibre `S` the Euler class evaluates to `χ(S)` on `[S]`.

**Checks.**
- *Product foliation.* The foliation of `Σ_g × S¹` by the surfaces `Σ_g × {t}` has Euler class
  evaluating to `2 − 2g` on `[Σ_g]`, which realizes equality in §11.3's inequality.

*Needs:* GeometricTopology 10.1; CharacteristicClasses C1–C2 and C3.2 (Stiefel–Whitney classes,
the Whitney formula and `w₂ = e mod 2` for an oriented plane bundle); TangentialBordism §8.4
(`w₂(M) = 0`, from the parallelization of oriented `3`-manifolds); Tau Ceti
`TauCeti.Foliation.eulerClass`, `TauCeti.Foliation.IsEulerClass`.

### 11.3 Thurston's Euler class inequality

Prove Thurston's inequality on irreducible manifolds as GeometricTopology 10.3 states it
(`thurston_euler_class_inequality_of_isSphereBoundsBall` there): on a closed orientable `3`-manifold
`M` with `TauCeti.IsSphereBoundsBall M`, every Euler class `e` of a smooth taut codimension-one
foliation satisfies `TauCeti.EulerClassBounded e`, that is `|⟨e, [S]⟩| ≤ −χ(S)` for every embedded
closed connected oriented surface `S` with `χ(S) ≤ 0`; equivalently `e` lies in the unit ball of
the dual Thurston norm (§11.1). Route: the Roussarie–Thurston general position of an incompressible surface
with respect to a taut foliation (Roussarie; Thurston; Yazdi, §3.4), after which the tangencies of `S` with
`F` are saddles, `|χ(S)|` of them counted with sign, and `⟨e, [S]⟩` is the signed count of
tangencies (Yazdi, *On Thurston's Euler class one conjecture*, §3.3, after Thurston, pp. 115–118). Prove the equality case:
a compact leaf `L` of a taut foliation has `⟨e, [L]⟩ = χ(L)`, so leaves realize the Thurston norm
of their class (GeometricTopology 10.2's bullet on leaves).

**Checks.**
- *Tautness is needed.* Every co-oriented plane field on a closed `3`-manifold is homotopic to the
  tangent plane field of a foliation (Wood, *Foliations on 3-manifolds*, Ann. of Math. 89 (1969);
  Laudenbach–Meigniez, *Regularization of Γ₁-structures in dimension 3*, arXiv:0906.1748,
  Theorem 1.1 with Proposition 6.1). On the irreducible `T³ = T² × S¹`, the plane field pulled
  back from `TS²` along `T³ → T² → S²` (the projection, then a degree-one map) has
  `⟨e, [T² × pt]⟩ = 2 > 0 = −χ(T²)`, so the foliation homotopic to it violates the inequality and
  is not taut (it has Reeb components). On `S² × S¹` the product foliation
  by spheres is taut with `⟨e, [S²]⟩ = χ(S²) = 2`, which is why the inequality is stated only for
  surfaces with `χ(S) ≤ 0` and only on irreducible manifolds.

*Needs:* §§11.1–11.2; GeometricTopology 8.1, 10.1–10.3; Tau Ceti `TauCeti.EulerClassBounded`,
`TauCeti.ThurstonEulerClassInequality`, `TauCeti.Foliation.Taut`.

## Layer 12: plumbing in dimension `2n` and knot traces

This layer constructs plumbings of `n`-disc bundles over closed `n`-manifolds in every dimension
`2n` and computes their homotopy type, intersection form and boundary; four-dimensional plumbing
along Neumann's graphs, with boundary the plumbed graph manifold, is the instance `n = 2`, and knot
traces are its application.

### 12.1 Plumbing of disc bundles in dimension `2n`

Let `n ≥ 1`. A **plumbing datum** `𝒫` consists of a finite graph `Γ` (loops and multiple edges
allowed), for each vertex `v` a closed connected oriented smooth `n`-manifold `B_v` and an oriented
rank-`n` real vector bundle `E_v → B_v` with a fibre metric (SmoothBundlesConnections B2.1, B2.2),
and for each edge `e` a sign `ε_e = ±1`. Write `D(E_v)` for the unit disc bundle, a compact oriented
`2n`-manifold with boundary the sphere bundle, oriented base first, and `e_v = ⟨e(E_v), [B_v]⟩` for
the **Euler number** (CharacteristicClasses C2), which is `0` when `n` is odd. Construct the
**plumbing** `P(𝒫)`: choose, for each edge `e` joining `v` and `w`, disjoint closed discs
`D_e ⊂ B_v` and `D′_e ⊂ B_w` (two disjoint discs in `B_v` for a loop), trivialize
`D(E_v)|_{D_e} ≅ Dⁿ × Dⁿ` and `D(E_w)|_{D′_e} ≅ Dⁿ × Dⁿ` compatibly with the orientations, and
identify them by an orientation-preserving diffeomorphism of `Dⁿ × Dⁿ` exchanging the base and
fibre factors (for `n` even the exchange `(x, y) ↦ (y, x)`, possibly composed with reflections of
both factors; for `n` odd the exchange composed with a reflection of one factor), chosen so that
the zero sections `B_v` and `B_w` meet transversally in one point with local intersection sign
`ε_e`; straighten corners (GeometricTopology 1.3). For plumbing of disc bundles in dimension `2n`
see Browder, *Surgery on Simply-Connected Manifolds*, Chapter V. Prove:

1. `P(𝒫)` is a compact oriented `2n`-manifold with boundary, well defined up to
   orientation-preserving diffeomorphism by the isomorphism classes of the `E_v`, the graph and the
   signs (independence of the discs, by isotopy of discs in the connected `B_v`, and of the
   trivializations, by connectedness of `SO(n)`).
2. *Homotopy type.* `P(𝒫)` deformation retracts onto the union of the zero sections, which for
   connected `Γ` is homotopy equivalent to `⋁_v B_v ∨ ⋁^{b₁(Γ)} S¹`, and in general is the
   disjoint union of these spaces over the components of `Γ`. Hence for `n ≥ 2`,
   `H_n(P(𝒫); ℤ) = ⊕_v H_n(B_v) = ℤ^V`, freely generated by the zero sections `[B_v]`, and
   `H₁(P(𝒫)) = H₁(Γ) ⊕ ⊕_v H₁(B_v)`.
3. *Intersection form.* The intersection form on the span of the classes `[B_v]` in `H_n(P(𝒫))`
   (all of `H_n` for `n ≥ 2`), in the basis `[B_v]`, is
   the `(−1)ⁿ`-symmetric matrix `A_𝒫` with `A_𝒫(v, v) = e_v + (1 + (−1)ⁿ) Σ_{loops e at v} ε_e` and,
   for `v ≠ w`, `A_𝒫(v, w) = Σ_{edges e from v to w} ε_e` and `A_𝒫(w, v) = (−1)ⁿ A_𝒫(v, w)`: the
   zero section `B_v` has self-intersection `e_v` in `D(E_v)`, and each plumbing point contributes its
   local sign.
4. *Boundary.* `∂P(𝒫)` is a closed oriented `(2n − 1)`-manifold. For `n ≥ 2`, if `H_{n−1}(P(𝒫))`
   is torsion free then the exact sequence of the pair and Poincaré–Lefschetz duality
   (AlgebraicTopology §6.4), `H_n(P, ∂P) ≅ Hom(H_n(P), ℤ)`, embed `coker(A_𝒫 : ℤ^V → ℤ^V)` in
   `H_{n−1}(∂P(𝒫))`, with equality when `H_{n−1}(P(𝒫)) = 0`, for instance when every `B_v` is a
   sphere and `Γ` is a tree. In that case `P(𝒫)` is `D^{2n}` with `n`-handles attached, and if
   moreover `n ≥ 3` and `det A_𝒫 = ±1`, then `∂P(𝒫)` is a homotopy sphere: it is simply connected,
   the dual handles having index `n ≥ 3`, and a homology sphere by unimodularity
   (AlgebraicTopology's Hurewicz and Whitehead theorems).

- For `B_v = Sⁿ`, oriented rank-`n` bundles over `Sⁿ` are classified by their clutching class in
  `π_{n−1}(SO(n))`, and the tangent disc bundle
  `D(TSⁿ)` has Euler number `χ(Sⁿ) = 1 + (−1)ⁿ`.
- **Instances.** The `E₈` plumbing `P⁴ᵏ` of eight disc bundles of `TS²ᵏ` along the `E₈` tree is
  the case `n = 2k`, `B_v = S²ᵏ`, `Γ = E₈`. With `TS²ᵏ` oriented to have Euler number `−2` and
  every sign `+1`, `A_𝒫` is the intersection matrix of `TauCeti.e8Plumbing` (`−2` on the diagonal,
  `1` on the seven edges), the negative of the `E₈` Cartan matrix of the Check below, which takes
  the opposite orientation; item 4 shows that `∂P⁴ᵏ` is a homotopy `(4k − 1)`-sphere for `k ≥ 2`.
  FourManifolds §1.6's `E₈` plumbing is the case `n = 2` (§12.2); that roadmap builds it directly
  and is cited here, not edited.

**Checks.**
- *Odd `n`.* For `n = 1`, plumbing two copies of the annulus `S¹ × D¹` at one point with sign `+1`
  gives the once-punctured torus, whose intersection form on `H₁ = ℤ²` is the skew form
  `[[0, 1], [−1, 0]]`, matching item 3 with `e_v = 0`.
- *A single vertex.* For `Γ` one vertex and no edges, `P = D(E)` and `A_𝒫 = (e)`; for `D(TS²)`,
  `e = 2` and `∂ = ℝP³ = L(2, 1)`, with `|H₁| = 2 = |det|`.
- *`E₈` in dimension `8`.* The `E₈` tree of tangent disc bundles of `S⁴` (Euler number `2`, all
  signs `−1`, so that `A_𝒫` is the `E₈` Cartan matrix) has `det = 1` and `n = 4 ≥ 3`, so its boundary is a homotopy `7`-sphere.

*Needs:* GeometricTopology 1.1, 1.3, 1.5 (collars, corners, tubular neighbourhoods); CharacteristicClasses
C2; SmoothBundlesConnections B2.1, B2.2; AlgebraicTopology §6.4; Mathlib `Matrix.det`,
`SimpleGraph`; Tau Ceti `TauCeti.SerreGraph`.

### 12.2 The four-dimensional instance: plumbing along Neumann graphs

Take `n = 2`. For a closed connected oriented surface `Σ` (GeometricTopology 1.7) and `e ∈ ℤ`, the
oriented `D²`-bundle `D(Σ, e)` with Euler number `e` is constructed by clutching: `Σ ∖ D` times `D²`
glued to `D × D²` along `∂D × D²` by `(θ, z) ↦ (θ, e^{i e θ} z)`, with corners straightened, and it is
the disc bundle of the oriented plane bundle of Euler number `e`; its boundary is the circle bundle
of Euler number `e` over `Σ` (the GraphManifolds roadmap §5.2's one-vertex plumbed manifold, with
orientation through its Convention 9). The clutching construction for nonorientable `Σ` is the same
with `O(2)`-valued clutching functions.

For a plumbing graph `Γ` in the GraphManifolds roadmap's sense without arrows (vertices with genus
`g_v ≥ 0` and Euler number `e_v`, edges with signs `ε`), `P(Γ)` is §12.1's plumbing with
`B_v = Σ_{g_v}` and `E_v` of Euler number `e_v`; in local coordinates `D_v × D²`, `D_w × D²` the
identification is `(x, y) ↦ (y, x)` for `ε = +1` and `(x, y) ↦ (ȳ, x̄)` for `ε = −1` (Neumann, *A
calculus for plumbing applied to the topology of complex surface singularities and degenerating
complex curves*, Trans. Amer. Math. Soc. 268 (1981), §1, for plumbing graphs and their signs). By §12.1,
`H₂(P(Γ); ℤ) = ℤ^V` and the intersection form is the intersection matrix `A_Γ` of the GraphManifolds
roadmap §5.3 (`e_v` plus twice the signs of loops on the diagonal, the signed edge count off it).
Prove what is special to dimension four: the oriented boundary of `P(Γ)` is the plumbed graph
manifold `M(Γ)` of the GraphManifolds roadmap §5.2. For a Tau Ceti plumbing graph `P` the form is
`TauCeti.PlumbingGraph.intersectionForm`, and for `TauCeti.e8Plumbing` the plumbing is FourManifolds
§1.6's `E₈` plumbing.

- For a tree of spheres, `P(Γ)` is the `2`-handlebody of the framed link of unknots, one per vertex
  with framing `e_v`, two of them forming a Hopf link with linking sign `ε` exactly when the vertices
  are adjacent, as a framed-link handlebody of FourManifolds §1.4.
- Neumann's moves R0–R8 on `Γ` (the GraphManifolds roadmap §5.6) are realized by
  blow-ups and blow-downs of `P(Γ)` and diffeomorphisms of the boundary; the blow-up move is Tau
  Ceti's `TauCeti.PlumbingGraph.blowUpVertex`, realized by `P(Γ') ≅ P(Γ) # (−ℂP²)`, where `−ℂP²`
  is `ℂP²` with the reversed orientation, of intersection form `⟨−1⟩`.

**Checks.**
- *Euler number one.* `D(S², 1)` is `ℂP² ∖ B⁴` with boundary `S³`, and `D(S², −1)` its mirror.
- *Euler number zero.* `D(S², 0) = S² × D²`, boundary `S² × S¹`, intersection form `(0)`.
- *`E₈`.* `P(e8Plumbing)` has unimodular negative definite form of rank `8` and boundary the
  Poincaré sphere `Σ(2, 3, 5)` (the GraphManifolds roadmap §5.4's Check); here `n = 2`, so §12.1's
  item 4 does not apply, and indeed `π₁(Σ(2, 3, 5))` is the binary icosahedral group.
- *Chains.* The linear chain `(−2, −2, …, −2)` of length `k` gives the `A_k` Milnor fibre with
  boundary `L(k + 1, k)`, `|H₁| = |det| = k + 1`.
- *Sign convention.* On a triangle with all weights `1`, all signs `+` gives `det A_Γ = 0`, while
  flipping one sign gives `−4` (the GraphManifolds roadmap §5.3's Check), so the sign
  of the plumbing identification is part of the construction.

*Needs:* §12.1; GeometricTopology 1.3, 1.7; the GraphManifolds roadmap §§5.1–5.6; FourManifolds
§§1.4, 1.6; Tau Ceti `TauCeti.PlumbingGraph`, `TauCeti.PlumbingGraph.intersectionForm`,
`TauCeti.e8Plumbing`, `TauCeti.PlumbingGraph.blowUpVertex`.

### 12.3 Knot traces and the Conway knot

The `n`-**trace** `X_n(K)` of a knot `K ⊂ S³` is `B⁴` with a `2`-handle attached along `K` with
framing `n` (FourManifolds §1.4), the one-vertex plumbing over `S²` when `K` is the unknot. Prove the
trace embedding lemma: `K` is smoothly slice exactly when `X_0(K)` embeds smoothly in `S⁴`
(Piccirillo, *The Conway knot is not slice*, Ann. of Math. 191 (2020), Lemma 1.3), and the
construction of pairs of knots with diffeomorphic `0`-traces from a three-component link
(Piccirillo, *Shake genus and slice genus*, §2, Theorem 2.1; its §4, Proposition 4.2, relates it to
dualizable patterns). Prove Piccirillo's
theorem: the Conway knot is not smoothly slice, through a knot `K'` with `X_0(K') ≅ X_0(Conway)`
(by the explicit handle moves there) and `s(K') = 2` (Piccirillo's computation) for the
Rasmussen invariant of the EquivariantKhovanovHomology roadmap, whose slice-genus
bound gives `g₄(K') ≥ 1`. This is the input GeometricTopology 6.3 consumes for the statement that
mutation does not preserve smooth concordance. Prove Piccirillo's theorem that the `0`-shake genus
and the slice genus differ (Piccirillo, *Shake genus and slice genus*, Geom. Topol. 23 (2019), Theorem 1.1 and
Corollary 1.2;
Kirby's Problem 1.41) by the same pattern: a pair of knots with diffeomorphic `0`-traces, the shake
genus of one bounded by the slice genus of the other, and slice genera separated by Rasmussen's
invariant.

**Checks.**
- *Unknot.* `X_0(unknot) = S² × D²` embeds in `S⁴` (as a neighbourhood of an unknotted sphere),
  and the unknot is slice.
- *Trefoil.* `X_0(trefoil)` does not embed in `S⁴`, consistent with `g₄ = 1` (`s = 2` by the
  EquivariantKhovanovHomology roadmap's positive-knot formula).

*Needs:* §12.2; FourManifolds §1.4; the EquivariantKhovanovHomology roadmap, its §§7.4–7.5 (slice-genus bound, positive knots); GeometricTopology 6.1, 6.3.

**Examples.** `D(TS²)` with boundary `ℝP³`, the `E₈` plumbings in dimensions `4` and `8`, `D(S², ±1)`, the `A_n` plumbings, the traces of the unknot, the trefoil and the Conway
knot.

**Dependencies.** GeometricTopology 1.1, 1.3, 1.5, 1.7, 6.1, 6.3; CharacteristicClasses C2; SmoothBundlesConnections B2.1,
B2.2; AlgebraicTopology §6.4; the GraphManifolds roadmap; FourManifolds §§1.4, 1.6; the EquivariantKhovanovHomology
roadmap.

## Scope and ownership

This roadmap owns: `(G, X)`-structures in general, the development theorem, holonomy, the
completeness criterion and the Ehresmann–Thurston principle, and their hyperbolic instance:
hyperbolic structures on compact cores, lifting and cusp shapes (Layer 1); trace generation for the
`GL_n` and `SL_n` character varieties of finitely generated groups as a consequence of SchurWeyl Layer
10, specialized to `SL₂`, the identification of points of the `SL₂`
affine quotient over an algebraically closed field with closed orbits, semisimple classes and
determinant-one trace functions, irreducible and reducible characters, knot
group and `PSL(2, ℂ)` character varieties, peripheral restriction (Layer 2); Thurston's dimension
bound, the canonical component and its rigidity, smoothness and peripheral traces (Layer 3); the
deformation space, completion, the Neumann–Zagier lemma, hyperbolic Dehn surgery and volumes of
fillings (Layer 4); the tree of `SL₂` over a discretely valued field, ideal points, dual essential
surfaces and the Culler–Shalen seminorm (Layer 5); the A-polynomial
(Layer 6); the character curves of two-bridge and double twist knots cut out by the Riley
polynomial and the theorems of Macasieb, Petersen and van Luijk (Layer 7); the cyclic surgery
theorem and the complement form of the Gordon–Luecke theorem (Layer 9); the JSJ theorems, Waldhausen's isotopy theorem and `π₀ Diff(T³)` (Layer 8); the classification of lens spaces
`L(m; q₁, …, q_n)` up to diffeomorphism in every odd dimension and up to homeomorphism in
dimension three (Layer 10); the Thurston norm, fibred faces, Euler classes of plane fields and Thurston's inequality
(Layer 11); plumbing of `n`-disc bundles over closed `n`-manifolds in every dimension `2n`, its
homotopy type, intersection form and boundary, disc bundles over surfaces and four-dimensional
plumbing along Neumann graphs, knot traces and Piccirillo's theorems (Layer 12).

It does not own: representation schemes and affine quotients (SurfaceGroupCharacterVarieties);
the `SL₂` trace identities, Chebyshev powers and double-twist identities (SurfaceGroupCharacterVarieties Layer 0);
the action of `PSL₂(ℂ)` on `ℍ³` and Kleinian groups (KleinianGroups); hyperbolic manifolds, Mostow
rigidity, Dehn filling, the statements of the theorems proved here (GeometricTopology); the
proofs of the Gordon–Luecke filling theorem and of Property P (the DehnSurgeryIntersectionGraphs
roadmap §§6.2, 6.5); places,
divisors and genera (AlgebraicCurves); graphs of groups and actions on trees (FreeGroupsAndLimitGroups);
Lee homology and Rasmussen's invariant (the EquivariantKhovanovHomology roadmap);
plumbed three-manifolds and Neumann's calculus (the GraphManifolds roadmap); Cerf's
theorem, `π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` (the CerfTheory roadmap); double twist knots
as knots, their two-bridge form, presentations and even Alexander polynomials, Riley's normal form,
criterion and polynomial with its Chebyshev recursion (the TanglesLongKnotsAndSatellites roadmap §§6.1–6.4); invariants of matrix tuples, their
generation by traces and characteristic coefficients for every `n` and over every ring, and the
relations among them (SchurWeyl Layer 10); Horowitz's reduction of `SL₂` word traces
to products of distinct generators (SurfaceGroupCharacterVarieties §0.5); lattice
homology of plumbings (CombinatorialHeegaardFloer); the topological invariance of Whitehead torsion
(Chapman, *Topological invariance of Whitehead torsion*, Amer. J. Math. 96 (1974)) and with it the
classification of lens spaces up to homeomorphism in dimensions at least five, which belong with
the high-dimensional topological manifolds below.

**Downstream consumers.**

- **GeometricTopology** consumes as stated the proofs of the hyperbolic Dehn surgery theorem with its
  volume statements (7.3, from Layer 4), the cyclic surgery theorem (5.4, from Layer 9.1), the
  complement form of the Gordon–Luecke theorem (8.1, from Layer 9.2), the JSJ theorem in both forms (8.5 and 8.5.1,
  from Layer 8), the lens space classification (5.4.2, the dimension-three corollary of Layer 10),
  the Thurston norm and Thurston's inequality (5.4.1, 10.2, 10.3, from Layer 11), and the Conway
  knot input of 6.3 (from Layer 12.3). Its developing-map comparisons in 7.1 (complete hyperbolic
  manifolds as `ℍⁿ/Γ`) and 8.6 (the eight geometries) are instances of Layer 1.1's completeness
  statement.
- **FourManifolds** (§1.6, the `E₈` plumbing) builds a plumbing that is an instance of Layer 12.1,
  with `B_v = S²`.
- **The GraphManifolds roadmap** takes the JSJ theorems as hypotheses of its §§6.1–6.2, which
  Layer 8 here (§§8.1–8.2) discharges; it does not consume them as a supplier. It names this roadmap as the owner of four-dimensional plumbings and of the
  identification of `M(Γ)` as their boundary (Layers 12.1–12.2).
- **The FourDimensionalTorusSurgery roadmap** consumes Layer 8.3's
  `π₀ Diff(T³) = GL₃(ℤ)` (in its §2.1).
- **SchemeAndStackFoundations** cites the canonical curve of Layer 3
  and the nonconstant peripheral trace functions of §7.5 as an example in its §0.9b.
- **CombinatorialHeegaardFloer** and **HeegaardFloer** use the Thurston norm of Layer 11.1 for their
  detection theorems.

**Disposition of GeometricTopology's deferrals.** GeometricTopology assigns to "GeometricTopology,
Part II" the items in the left column; this roadmap is that Part II for the items it proves, and
names the owner of the others.

| GeometricTopology location | Item | Owner |
|---|---|---|
| 7.3 | Thurston's hyperbolic Dehn surgery theorem, volume decrease and convergence | here, Layer 4 |
| 5.4, 8.5.2, Scope | cyclic surgery theorem, through Culler–Shalen theory | here, Layer 9.1 |
| 5.3, 8.1, 8.5.2 | Gordon–Luecke theorem (filling form, `S³` corollary) and Property P | the DehnSurgeryIntersectionGraphs roadmap, §6.2 (filling form) and §6.5 (Property P) |
| 8.1 | Gordon–Luecke theorem on complements | here, Layer 9.2, from the DehnSurgeryIntersectionGraphs roadmap §6.2 and GeometricTopology 8.1's extension theorem |
| 8.5, 8.5.1, 8.5.2 | JSJ theorem, closed and relative | here, Layer 8 |
| 5.4.1, 5.4.2 | necessity of the lens space classification | here, Layer 10 (as the dimension-three case of the classification in every odd dimension) |
| 5.4.1, 10.2, 10.3, Scope | Thurston norm beyond the integral minimum, its dual norm and polyhedrality; Euler class of a foliation; parity of Euler classes of plane fields; Thurston's inequality on irreducible manifolds and its equality case | here, Layer 11 |
| Scope | disc bundles, clutching, plumbing and intersection forms | here, Layer 12 (in every dimension `2n`) |
| 6.3, Scope | the Conway knot and zero-shake-genus applications of Rasmussen's invariant | here, Layer 12.3 |
| 6.3, Scope | Lee deformation of Khovanov homology, Rasmussen's invariant | the EquivariantKhovanovHomology roadmap |
| 4.8.3, Scope | Kawamura's `u(10₁₃₉) = 4` | GeometricTopology 4.8.3 with the EquivariantKhovanovHomology roadmap §7.5: `10₁₃₉` is the closure of a positive braid with `10` crossings and `3` Seifert circles, so `s = 8`, `g₄ = 4 ≤ u` |
| 3.4, Scope | Cerf's theorem and `Γ₄ = 0` | the CerfTheory roadmap |
| Scope | sphere-target transversality and the Pontryagin–Thom construction | TangentialBordism (B1 transversality, B5 Pontryagin–Thom) |
| 3.4, Summary | Hatcher's proof of the Smale conjecture | the DiffeomorphismGroupsOfThreeManifolds roadmap, Layer 3 |
| 1.6, 2.3, 6.4, 11.2–11.4, Scope | the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison, smoothing of PL discs in smooth `4`-manifolds, Galewski–Stern–Matumoto | not here |
| 6.4, Scope | Levine's satellite theorem through `τ` and `ε` of Mazur satellites; the grid-invariant connected-sum adapter of CombinatorialHeegaardFloer | not here |
| 10.3, Scope | Yazdi's infinite family; Gabai's realization theorem and the singular-surface form of the Thurston norm | not here |
| Scope | constructive hyperbolization of closed Haken manifolds | not here |

The items marked "not here" are developments of high-dimensional topological manifolds, of Heegaard
Floer theory, of taut foliations and sutured manifold hierarchies and of constructive
hyperbolization; each is a roadmap of its own, and nothing in this roadmap rests on them.
Hyperbolization, the passage from topological hypotheses to a hyperbolic structure, enters twice
and never through Thurston's construction: §8.4 derives the hyperbolicity of atoroidal pieces
with torus boundary from geometrization as GeometricTopology 8.6 states it, and the theorems of
Layer 7 that need the hyperbolicity of `J(k, l)` (Layer 7.3) carry it as a hypothesis. Chapman's
topological invariance of Whitehead torsion, and the classification of lens spaces up to
homeomorphism in dimensions at least five that rests on it, belong to the high-dimensional
development; Layer 10 does not use it.

## Exact supplier contracts

### From Mathlib

- `Matrix.SpecialLinearGroup`, `Matrix.ProjectiveSpecialLinearGroup`, `Matrix.trace`,
  `Matrix.trace_mul_comm`, `Matrix.charpoly`, `Matrix.GeneralLinearGroup`: the matrix groups and
  trace identities of Layers 2 and 7.
- `FreeGroup`, `FreeGroup.lift`, `PresentedGroup`, `FundamentalGroup`, `IsCoveringMap`: presentations
  and fundamental groups.
- `Valuation`, `ValuationRing`, `ringKrullDim`, `Polynomial`, `MvPolynomial`, `LaurentPolynomial`,
  `Polynomial.Chebyshev.T`, `IsPrimitiveRoot`, `CyclotomicField`: Layers 2, 5, 6, 7 and 10.
- `Complex.log`, `AnalyticAt`, `UpperHalfPlane`, `IsZLattice`, `ZLattice.covolume`: Layers 1 and 4.
- `ChartedSpace`, `HasGroupoid`, `StructureGroupoid`, `IsLocalHomeomorph`, `SimplyConnectedSpace`,
  `LocallyPathConnectedSpace`, `Filter.EventuallyEq`: the `(G, X)`-structures and developing maps
  of Layer 1.1.
- `Equiv.Perm`, `ZMod`, `Diffeomorph`, `Homeomorph`: Layer 10.
- `killingForm`, `Seminorm`: Layers 3 and 11.

### From Tau Ceti

- Hyperbolic manifolds: `TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic`,
  `TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.hypVolume`, `TauCeti.hypVolumeOfMetric`,
  `TauCeti.MostowRigidity`, `TauCeti.UpperHalfSpace`, `TauCeti.Isom`, `TauCeti.ModelGeometry`,
  `TauCeti.simplicialVolume`.
- Knots and fillings: `TauCeti.SmoothCircleEmbedding`, `TauCeti.KnotGroup`, `TauCeti.knotExterior`,
  `TauCeti.IsSolidTorusNeighborhood`, `TauCeti.FramedBoundaryTorus`, `TauCeti.Slope`,
  `TauCeti.DehnFilling`, `TauCeti.IsLocallyFlat`.
- Three-manifolds: `TauCeti.IsSeifertFibered`, `TauCeti.JSJTheorem`, `TauCeti.IsJSJDecomposition`,
  `TauCeti.IsTorusDecomposition`, `TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus`,
  `TauCeti.IsIncompressible`, `TauCeti.IsHakenSurfaceEmbedding`, `TauCeti.IsSphereBoundsBall`,
  `TauCeti.IsAspherical`, `TauCeti.Diffeotopy`, `TauCeti.GeometrizationConjecture`,
  `TauCeti.IsGeometricTorusDecomposition`, `TauCeti.LensSpace` (the lens space
  `L(m; q₁, …, q_n)` for `q : Fin n → (ZMod m)ˣ`, with its analytic manifold structure
  `TauCeti.LensSpace.instIsManifold`), `TauCeti.LensSpace.mk`, `TauCeti.lensRotation`.
- `(G, X)`-structures: `TauCeti.smulGroupoid` (Thurston's pseudogroup of a group action),
  `TauCeti.hasGroupoid_smulGroupoid_iff`, `TauCeti.exists_smul_eventuallyEq_chartAt`,
  `TauCeti.HasGeometricStructure.exists_hasGroupoid` (the eight geometries as `(G, X)`-structures).
- Foliations: `TauCeti.Foliation`, `TauCeti.Foliation.Taut`, `TauCeti.Foliation.eulerClass`,
  `TauCeti.Foliation.IsEulerClass`, `TauCeti.EulerClassBounded`,
  `TauCeti.ThurstonEulerClassInequality`.
- Graphs and plumbing: `TauCeti.SerreGraph`, `TauCeti.PlumbingGraph`,
  `TauCeti.PlumbingGraph.intersectionForm`, `TauCeti.PlumbingGraph.blowUpVertex`,
  `TauCeti.e8Plumbing`.
- Linear maps of tori: `Matrix.smulVecHom` (the map `x ↦ A x` of `(ℝ/ℤ)ⁿ` for an integral
  matrix `A`, for `torusLinear` in Layer 8.3).
- Algebraic groups: `TauCeti.ComoduleAlgebra` (through SurfaceGroupCharacterVarieties),
  `TauCeti.SpecialLinear.conjugationMap` (the isogeny `SL₂ → PGL₂` behind the `PSL₂` quotient of
  §2.3).

### From TauCetiRoadmap.GeometricTopology

Layers 1.1, 1.3, 1.5, 1.7, 1.7.2 (collars, gluing, handles, tubular neighbourhoods, surfaces and
their mapping classes); 4.1, 4.4, 4.4.8, 4.10 (knot groups, two-bridge presentations, rational
tangles); 5.1–5.4, 5.4.1, 5.4.2 (exteriors, Dehn filling, the integral surface minimum, the
cellular complex of three-dimensional lens spaces and the statements of the cyclic surgery and
lens space theorems);
6.1, 6.3 (concordance, mutation); 7.1–7.4 (hyperbolic structures, the quotient description of
complete hyperbolic manifolds, Mostow and Mostow–Prasad rigidity,
the thick–thin decomposition, cusp lattices and shapes, the atoroidality of finite-volume
hyperbolic manifolds, the statement of hyperbolic Dehn surgery, the Weeks manifold); 8.1–8.5.2 (Dehn's lemma, the loop theorem, prime decomposition, incompressible
surfaces and hierarchies, Waldhausen's theorem, Seifert fibred spaces, the statements of the JSJ
theorems), 8.6 (geometrization, `TauCeti.GeometrizationConjecture`, for the hyperbolicity of
atoroidal pieces in §8.4; Thurston's eight geometries, `TauCeti.HasGeometricStructure`, cited
as an instance of Layer 1.1); 10.1–10.3 (foliations, tautness, the statement of Thurston's inequality); 11.2 (Moise's
theorems and the comparison of homeomorphisms and diffeomorphisms).

### From TauCetiRoadmap.SurfaceGroupCharacterVarieties

§4.1 (the representation scheme `Hom(Γ, G)` of a finitely generated group, its functoriality and
conjugation coaction); §7.2 (the affine quotient `Hom(Γ, G)//G`, its universal property, the
bijection between its points over an algebraically closed field and the closed orbits, and the
complex comparison with the character variety, and, in characteristic zero, the surjectivity of
`O(G^S)^G → O(Hom(Γ, G))^G` along the closed immersion of a finite generating set, used for trace
generation in §2.1); §7.3 (functoriality under surjections).

### From TauCetiRoadmap.IntegralHeckeAndGaloisDeterminants

Layer 0.2 (*Two-dimensional determinants on a group*: `2`-dimensional determinants on `A[Γ]` are
the pairs `(T, D)` satisfying Chenevier's identity, here with `D = 1`; *Pseudocharacters*);
Layer 0.5 (*Determinants and pseudocharacters when (2d)! is invertible*,
`Determinant.exists_unique_trace_eq_of_isUnit`, case `d = 2`, `2` invertible); Layer 1.2
(*Semisimple reconstruction of field determinants*, `Determinant.exists_semisimple_realization`,
over an algebraically closed field in every characteristic). For §2.1's bijection `3 ↔ 4`.

### From TauCetiRoadmap.KleinianGroups

§0.1 (the Möbius action of `SL(2, ℂ)` and `PSL(2, ℂ)` on `TauCeti.UpperHalfSpace ℂ`); §0.2
(the injective homomorphism to `TauCeti.Isom`); §3.4 (the Bianchi group of `ℤ[ω]`, for the
figure-eight Check).

### From TauCetiRoadmap.AlgebraicCurves

Layer 0 (function fields, places, valuation rings); Layer 2 (places of an affine model); Layer 3
(divisors, degrees, the genus); Layers 6–7 (extensions of function fields, the Hurwitz formula).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

Layer 4, §§4.6–4.9 (group actions on trees, Bass–Serre theory, fixed points of finitely generated
groups).

### From TauCetiRoadmap.ReductiveGroupsPartII

RG2.2.4 (the building of `GL_n` over a local field, the tree for `n = 2`).

### From TauCetiRoadmap.MorseNovikov

§4.1 (determinant lines and based torsion of chain complexes).

### From TauCetiRoadmap.CharacteristicClasses

C1 (universal principal bundles and their cohomology, for Layer 11.2); C2 (Thom classes, Euler
classes and Euler numbers of oriented vector bundles, of every rank for Layer 12.1 and of plane
bundles for Layers 11.2 and 12.2); C3.2 (Stiefel–Whitney classes, the Whitney formula and
`w_n = e mod 2`, for Layers 1.2 and 11.2); C3.5 (`w₂` as the obstruction to lifting an oriented
frame bundle to a spin structure, for Layer 1.2).

### From TauCetiRoadmap.AlgebraicTopology

§6.4 (Poincaré–Lefschetz duality, with local coefficients for Layer 3.3, and for the boundary of
a plumbing in Layer 12.1); the Hurewicz and Whitehead theorems (Layer 12.1, item 4).

### From TauCetiRoadmap.SmoothBundlesConnections

B1.4 (the free proper quotient theorem) and B5.2 (flat principal bundles of homomorphisms of the
fundamental group, and their holonomy), for the flat bundles of Layer 1.3; B2.1 (associated
bundles) and B2.2 (fibre metrics, for the disc bundles of Layer 12.1).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.7 (local dimension of schemes of finite type over a field and the fibre-dimension formula), for
the dimension of the canonical component in Layer 3.2.

### From TauCetiRoadmap.RiemannianGeometry

R4, item 3 (a local isometry from a nonempty complete Riemannian manifold to a connected one is a
surjective covering), for the completeness criterion of Layer 1.1.

### From TauCetiRoadmap.FourManifolds

§1.4 (framed-link handlebodies and Kirby moves); §1.6 (the `E₈` plumbing).

### From the GraphManifolds roadmap

§5.1 (Neumann plumbing graphs and the embedding of `TauCeti.PlumbingGraph`); §5.2 (the plumbed
manifold `M(Γ)`, Convention 9); §5.3 (the intersection matrix); §5.4 (star-shaped plumbings and
Seifert manifolds); §5.6 (the moves); §3.2 (cable spaces, for Layers 8.2 and 9.1).

### From the DehnSurgeryIntersectionGraphs roadmap

§4.3 (Culler–Gordon–Luecke–Shalen, Theorem 2.0.1: an essential torus compressing in two fillings
at distance at least two cobounds a cable space with the boundary), for §9.1; §6.2
(`isEmpty_homeomorph_sphere_of_dehnFilling`, the Gordon–Luecke filling theorem for every
solid-torus neighbourhood), for §9.2; §6.5 (`not_simplyConnectedSpace_of_dehnFilling`, Property
P), named in §9.2 and the disposition table and not consumed here.

### From the EquivariantKhovanovHomology roadmap

§7.4 (Rasmussen's invariant and its slice-genus bound); §7.5 (positive knots).

### From SchurWeyl, Layer 10

§10.6 (in characteristic zero, traces of words generate the conjugation invariants of
`O(GL_n^g)` and `O(SL_n^g)`, the coordinate rings of the character varieties of free groups);
§10.7 (the Nagata–Higman index `N(n) ≤ n²` bounds the length of the generating words, `N(2) = 3`);
§10.8 (Donkin: over every commutative ring the scheme invariants are generated by the
characteristic coefficients `σ_j` of words, compatibly with base change, and, item 4, the
restriction to `SL_n^g` is surjective on invariants); §10.9, item 3 (trace polynomials of words in
`GL_n` and `SL_n`); §10.10 (the integral rank-two case). All for Layer 2.1's trace generation, whose
`SL₂` statements are the case `n = 2`.

### From the CerfTheory roadmap

Cerf's theorem `π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` (Tau Ceti `TauCeti.CerfTheorem`), for the comparison of
isotopy classes of homeomorphisms and diffeomorphisms in Layer 8.3.

### From the TanglesLongKnotsAndSatellites roadmap

§6.1 (the double twist knots `J(k, l)` as knots in `S³`, their two-bridge form with `p = |kl − 1|`
and the torus knots `J(±1, l)`), §6.2 (the identification of their groups with the Hoste–Shanahan
presentations), §6.3 (the Alexander polynomial of `J(2m, 2n)` and fibredness), for §7.3; §6.4
(Riley's normal form, Riley's criterion, the integrality of the Riley polynomial and its Chebyshev
recursion), for §§7.1–7.2.

### From SurfaceGroupCharacterVarieties, Layer 0

§0.1 (Cayley–Hamilton and the basic trace identities), §0.3 (the three-generator Fricke relation
and the Fricke presentation of the invariants of triples)
§0.4 (powers and Chebyshev polynomials) and §0.5, item 2 (Horowitz: the trace of every word in
`SL₂` is an integer polynomial in the traces of products of distinct generators in increasing
order), for §2.1; §0.7 (the double-twist identities), for the
coordinate-free curve of `J(4, 2n)` in §7.2.

### From TauCetiRoadmap.TangentialBordism

§8.4 (B3.1, the parallelization of every oriented smooth `3`-manifold, with boundary allowed), for
`w₂ = 0` in Layers 1.2 and 11.2. The roadmap is also named in *Scope and ownership* as the owner
of transversality and the Pontryagin–Thom construction, which are not consumed here.

## References

- M. Artin, *On Azumaya algebras and finite dimensional representations of rings*, J. Algebra 11
  (1969), 532–563.
- M. Boileau, J. Porti, *Geometrization of 3-orbifolds of cyclic type*, Astérisque 272 (2001);
  arXiv:math/9805073.
- S. Boyer, X. Zhang, *On Culler–Shalen seminorms and Dehn filling*, Ann. of Math. 148 (1998),
  737–801.
- W. Browder, *Surgery on Simply-Connected Manifolds*, Ergebnisse der Mathematik 65, Springer (1972).
- D. Calegari, *Real places and torus bundles*, Geom. Dedicata 118 (2006), 209–227.
- R. D. Canary, D. B. A. Epstein, P. Green, *Notes on notes of Thurston*, in *Analytical and
  Geometric Aspects of Hyperbolic Space*, LMS Lecture Note Ser. 111 (1987).
- T. A. Chapman, *Topological invariance of Whitehead torsion*, Amer. J. Math. 96 (1974), 488–497.
- D. Cooper, M. Culler, H. Gillet, D. D. Long, P. B. Shalen, *Plane curves associated to character
  varieties of 3-manifolds*, Invent. Math. 118 (1994), 47–84.
- D. Cooper, C. D. Hodgson, S. P. Kerckhoff, *Three-dimensional Orbifolds and Cone-Manifolds*, MSJ
  Memoirs 5, Math. Soc. Japan (2000).
- M. Culler, *Lifting representations to covering groups*, Adv. Math. 59 (1986), 64–70.
- M. Culler, C. McA. Gordon, J. Luecke, P. B. Shalen, *Dehn surgery on knots*, Ann. of Math. 125
  (1987), 237–300.
- M. Culler, P. B. Shalen, *Varieties of group representations and splittings of 3-manifolds*, Ann.
  of Math. 117 (1983), 109–146.
- S. Donkin, *Invariants of several matrices*, Invent. Math. 110 (1992), 389–401.
- W. Franz, *Über die Torsion einer Überdeckung*, J. Reine Angew. Math. 173 (1935), 245–254.
- D. Gabai, *Foliations and the topology of 3-manifolds III*, J. Differential Geom. 26 (1987),
  479–536.
- S. Garoufalidis, D. Zagier, *Hyperbolic 3-manifolds, the Bloch group, and the work of Walter
  Neumann*, arXiv:2304.12545.
- W. M. Goldman, *Geometric Structures on Manifolds*, Graduate Studies in Math. 227, AMS (2022).
- C. McA. Gordon, *Combinatorial methods in Dehn surgery*, in *Lectures at Knots '96*, World
  Scientific (1997).
- C. McA. Gordon, J. Luecke, *Knots are determined by their complements*, J. Amer. Math. Soc. 2
  (1989), 371–415.
- A. Hatcher, *Notes on Basic 3-Manifold Topology*, Chapter 1.
- A. Hatcher, W. Thurston, *Incompressible surfaces in 2-bridge knot complements*, Invent. Math. 79
  (1985), 225–246.
- C. D. Hodgson, *Degeneration and regeneration of geometric structures on three-manifolds*, PhD
  thesis, Princeton (1986).
- C. D. Hodgson, S. P. Kerckhoff, *Universal bounds for hyperbolic Dehn surgery*, Ann. of Math. 162
  (2005); arXiv:math/0204345.
- C. Hodgson, H. Masai, *On the number of hyperbolic 3-manifolds of a given volume*,
  arXiv:1203.6551.
- J. Hoste, P. D. Shanahan, *A formula for the A-polynomial of twist knots*, J. Knot Theory
  Ramifications 13 (2004), 193–209.
- F. Laudenbach, G. Meigniez, *Regularization of Γ₁-structures in dimension 3*, arXiv:0906.1748.
- M. L. Macasieb, K. L. Petersen, R. M. van Luijk, *On character varieties of two-bridge knot
  groups*, Proc. London Math. Soc. (3) 103 (2011), 473–507; arXiv:0902.2195.
- J. Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966), 358–426.
- W. D. Neumann, *A calculus for plumbing applied to the topology of complex surface singularities
  and degenerating complex curves*, Trans. Amer. Math. Soc. 268 (1981), 299–344.
- W. D. Neumann, D. Zagier, *Volumes of hyperbolic three-manifolds*, Topology 24 (1985), 307–332.
- L. Piccirillo, *Shake genus and slice genus*, Geom. Topol. 23 (2019), 2665–2684.
- L. Piccirillo, *The Conway knot is not slice*, Ann. of Math. 191 (2020), 581–591.
- J. Porti, *Reidemeister torsion, hyperbolic three-manifolds, and character varieties*,
  arXiv:1511.00400.
- C. Procesi, *The invariant theory of `n × n` matrices*, Adv. Math. 19 (1976), 306–381.
- C. Procesi, *A formal inverse to the Cayley–Hamilton theorem*, J. Algebra 107 (1987), 63–74.
- J. S. Purcell, *Hyperbolic Knot Theory*, Graduate Studies in Math. 209, AMS (2020).
- Yu. P. Razmyslov, *Trace identities of full matrix algebras over a field of characteristic zero*,
  Math. USSR Izv. 8 (1974), 727–760.
- K. Reidemeister, *Homotopieringe und Linsenräume*, Abh. Math. Sem. Univ. Hamburg 11 (1935),
  102–109.
- G. de Rham, *Complexes à automorphismes et homéomorphie différentiable*, Ann. Inst. Fourier 2
  (1950).
- J.-P. Serre, *Trees*, Springer (1980).
- P. B. Shalen, *Representations of 3-manifold groups*, in *Handbook of Geometric Topology*,
  North-Holland (2002), 955–1044.
- R. Taylor, *Galois representations associated to Siegel modular forms of low weight*, Duke
  Math. J. 63 (1991), 281–332.
- W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes (1979).
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. (N.S.) 6 (1982), 357–381.
- W. P. Thurston, *Three-Dimensional Geometry and Topology*, Vol. 1, Princeton (1997).
- W. P. Thurston, *A norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), no. 339.
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968),
  56–88.
- J. W. Wood, *Foliations on 3-manifolds*, Ann. of Math. 89 (1969), 336–358.
- M. Yazdi, *On Thurston's Euler class one conjecture*, Acta Math. 225 (2020), 313–368.
