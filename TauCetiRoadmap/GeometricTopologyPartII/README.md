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
TanglesLongKnotsAndSatellites roadmap, open PR 3779) this roadmap derives the character curves, the
explicit curves for the trefoil, the figure-eight knot and `J(4, ±2)`, and the theorems of
Macasieb, Petersen and van Luijk on the irreducibility and genus of the character varieties of
`J(k, l)`.

The remaining layers prove the other theorems GeometricTopology states and assigns to this
roadmap: the **Gordon–Luecke theorem** (a nontrivial knot in `S³` has no nontrivial `S³` filling,
so knots are determined by their complements); the **JSJ theorem** in its closed and relative
forms, with Waldhausen's theorem that homotopic homeomorphisms of a Haken manifold are isotopic and
its case `π₀ Diff(T³) = GL₃(ℤ)`; the **classification of lens spaces** (`L(p, q) ≅ L(p, q')` only
if `q' ≡ ±q^{±1} mod p`) by Reidemeister–Franz torsion; the **Thurston norm** on `H₂(M, ∂M; ℝ)`,
its polyhedral unit ball and fibred faces, the Euler class of a foliation and **Thurston's Euler
class inequality** for taut foliations of irreducible manifolds; and **four-dimensional
plumbing**: the plumbing of disc bundles over surfaces along a graph, whose boundary is the
plumbed graph manifold and whose intersection form is the intersection matrix of the graph, with
knot traces and Piccirillo's theorem that the Conway knot is not slice.

In Tau Ceti this roadmap builds on GeometricTopology, whose Layers 5, 7 and 8 supply Dehn filling,
hyperbolic manifolds, Mostow–Prasad rigidity, cusp lattices, incompressible surfaces and Haken
hierarchies, and which consumes every proof made here as stated; on
[SurfaceGroupCharacterVarieties](../SurfaceGroupCharacterVarieties/README.md), whose
representation schemes and affine quotients are the carriers of the character variety and whose
Layer 0, added by the SurfaceGroupCharacterVarieties extension (open PR 3797), supplies the `SL₂`
trace identities; on the SchurWeyl extension (open PR 3794) Layer 10 for the generation of
invariants of matrix tuples by traces; on
[IntegralHeckeAndGaloisDeterminants](../IntegralHeckeAndGaloisDeterminants/README.md) for the
realization of determinants and pseudocharacters by semisimple representations; on the TanglesLongKnotsAndSatellites roadmap (open PR 3779)
for the double twist knots, their groups and Riley's normal form and polynomial; on
[KleinianGroups](../KleinianGroups/README.md) for the action of `PSL₂(ℂ)` on hyperbolic space; on
[AlgebraicCurves](../AlgebraicCurves/README.md) for places, degrees and genera of function fields;
and on the GraphManifolds roadmap (open PR 3772) for plumbed three-manifolds. The
FourDimensionalTorusSurgery roadmap (open PR 3780) consumes Layer 8's theorem on the mapping
classes of `T³`, and the GraphManifolds roadmap consumes Layer 8's JSJ theorems.

Layer 1 sets up hyperbolic structures on compact cores, their holonomy, the Ehresmann–Thurston
principle and the cusp invariants. Layer 2 builds the `SL₂(ℂ)` and `PSL₂(ℂ)` character varieties of
finitely generated groups, identifies the points of the `SL₂` affine quotient over any algebraically
closed field with semisimple classes and with determinant-one trace functions, and specializes to
`3`-manifold and knot groups. Layer 3 proves Thurston's
dimension theorem and the properties of the canonical component. Layer 4 proves the hyperbolic
Dehn surgery theorem, the Neumann–Zagier lemma, the volume statements and the nonconstancy of
peripheral trace functions. Layer 5 is Culler–Shalen theory, Layer 6 the A-polynomial, and Layer 7
works out two-bridge and double twist knots. These seven layers form one development, in this
order. Layer 8 (the JSJ theorems and Waldhausen's isotopy theorem) needs only GeometricTopology
Layers 8 and 11. Layer 9 (the cyclic surgery theorem and the Gordon–Luecke theorem) needs Layers 5
and 8. Layer 10 (lens spaces) needs GeometricTopology 5.4.2 and MorseNovikov's torsion. Layer 11
(Thurston norm and foliations) needs GeometricTopology 5.4.1 and Layer 10 there, and
CharacteristicClasses C2. Layer 12 (plumbing and traces) needs the GraphManifolds roadmap (open PR
3772), FourManifolds 1.4 and, for its trace application, the EquivariantKhovanovHomology roadmap
(open PR 3774).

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
  basis `(μ_i, λ_i)` of `H₁(T_i; ℤ) = P_i`, the **meridian** and **longitude**. For a knot in `S³`
  they are GeometricTopology 5.1's meridian and preferred longitude. Tori are oriented as
  boundaries of `M̄` with the **outward normal first**, and `(μ_i, λ_i)` is a positive basis:
  `μ_i · λ_i = +1`.
- **Holonomy parameters.** For a representation `ρ : π₁(M̄) → SL(2, ℂ)` whose restriction to `P_i`
  is not `±` a parabolic group, `ρ(μ_i)` and `ρ(λ_i)` commute and have a common eigenvector; their
  eigenvalues on it are `m_i` and `ℓ_i`. The **complex lengths** are `u_i = 2 log m_i` and
  `v_i = 2 log ℓ_i`, branches fixed in Layer 4.1 so that `u = v = 0` at the complete structure.
  Here `log` is Mathlib's `Complex.log` near `1`. `u_i` is the logarithm of the ratio of the two
  eigenvalues of `ρ(μ_i)`, the complex translation length of `ρ(μ_i)` along its axis.
- **Cusp shape.** At the complete structure, after conjugating so that `P_i` fixes `∞`, `μ_i` and
  `λ_i` act as translations `z ↦ z + a_i` and `z ↦ z + b_i`, and the **cusp shape** is
  `τ_i = b_i / a_i`, longitude over meridian. It is the reciprocal of GeometricTopology 7.3.1's
  Adams–Hildebrand–Weeks homological shape `a_i / b_i` (meridian over longitude). Neumann and
  Zagier use the basis `(μ_i, −λ_i)`, which replaces `τ_i` by `−τ_i` (Hodgson–Masai, footnote to
  their formula for `v` as a series in `u`); this roadmap's statements are in the convention above.
- **Generalized Dehn surgery coefficients.** `(p_i, q_i) ∈ ℝ² ∪ {∞}` is the solution of
  `p_i u_i + q_i v_i = 2πi` for `u_i ≠ 0`, and `∞` when `u_i = 0`. A coefficient with `p_i, q_i`
  coprime integers corresponds to the slope `p_i μ_i + q_i λ_i`.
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
- **Riley normal form.** Riley's matrices are the TanglesLongKnotsAndSatellites roadmap's (open PR
  3779, §6.4): `A(λ) = [[λ, 1], [0, λ⁻¹]]` and `B(λ, u) = [[λ, 0], [−u, λ⁻¹]]` with
  `tr(A B⁻¹) = 2 + u`. Following Macasieb–Petersen–van Luijk, §2.2.2, this roadmap writes `m = λ`
  and `r = u + 2 = tr(A B⁻¹)`, so `B = [[m, 0], [2 − r, m⁻¹]]`; the Riley polynomial `F` of that
  roadmap is read in the variables `(r, y)`, `y = m² + m⁻²`, by `u = r − 2`. Witness: at `r = 2`
  the matrix `B(m, 2) = diag(m, m⁻¹)` shares the eigenvector `e₁` with `A(m)`, and
  `A B⁻¹ = [[1, m], [0, 1]]` is parabolic.
- **Double twist knots.** `J(k, l)` is the TanglesLongKnotsAndSatellites roadmap's (open PR 3779,
  Conventions and §§6.1–6.2), the knot of Macasieb–Petersen–van Luijk, Figure 1, with `k`
  and `l` half twists, right-handed for positive values; it is a knot exactly when `kl` is even,
  `J(k, l) = J(l, k)`, `J(−k, −l)` is the mirror of `J(k, l)`, `J(2, 2)` is the trefoil and
  `J(2, −2)` the figure-eight knot. Its group, for `l = 2n`, is `⟨a, b | a w_k^n = w_k^n b⟩` with
  `w_k = (a b⁻¹)^j (a⁻¹ b)^j` for `k = 2j` and `w_k = (a b⁻¹)^j a b (a⁻¹ b)^j` for `k = 2j + 1`
  (Macasieb–Petersen–van Luijk, (4)–(5); Hoste–Shanahan, *A formula for the A-polynomial of twist
  knots*, Proposition 1); `a` and `b` are meridians.
- **Plumbing graphs.** Plumbing graphs, their signs, genera, Euler numbers, intersection matrices
  and plumbed `3`-manifolds `M(Γ)` are the GraphManifolds roadmap's (open PR 3772, §§5.1–5.3, with its
  Convention 9 for the edge gluing); Tau Ceti's `TauCeti.PlumbingGraph` is the case of genus `0`,
  all signs `+`, no arrows.

## Layer 1: hyperbolic structures on compact cores

### 1.1 Developing maps and holonomy

For a connected manifold `N` of dimension `3`, possibly with boundary, a **hyperbolic structure**
is an atlas of charts into `ℍ³` with transition maps restrictions of elements of `PSL(2, ℂ)`. Build
the developing map `D : Ñ → ℍ³` from the universal cover and the holonomy
`ρ : π₁(N) → PSL(2, ℂ)`, `D ∘ γ = ρ(γ) ∘ D`, unique up to the action of `PSL(2, ℂ)` by
`(D, ρ) ↦ (g ∘ D, g ρ g⁻¹)` (Thurston, *Three-Dimensional Geometry and Topology*, §3.4; Goldman,
*Geometric Structures on Manifolds*, Chapter 5). Prove that a hyperbolic metric
(`TauCeti.HyperbolicMetric`) on a manifold without boundary determines a hyperbolic structure by its
local isometries to `ℍ³`, and conversely, and that for a complete metric `D` is an isometry and
`ρ` is injective with discrete image acting freely, recovering GeometricTopology 7.1's
`M = ℍ³/Γ`.

- Restriction of a structure to an open subset or a codimension-zero submanifold restricts `D`
  and `ρ`.
- Two structures on a compact `N` with the same developing pair are equal; a structure is
  determined up to isotopy by its developing pair up to the `PSL(2, ℂ)`-action.

**Checks.**
- *Figure-eight knot.* GeometricTopology 7.3's structure on the figure-eight complement from two
  regular ideal tetrahedra has holonomy with image in `PSL(2, ℤ[ω])`, `ω = e^{2πi/3}` (Riley,
  *A quadratic parabolic group*, 1975), so it is a subgroup of finite index in the Bianchi group of
  KleinianGroups §3.4.
- *Incomplete structures exist.* The quotient of `ℍ³ ∖ {axis}` by a loxodromic element and an
  elliptic one of irrational angle is an incomplete structure on `T² × (0, ∞)` whose holonomy has
  nondiscrete image.

*Needs:* KleinianGroups §§0.1–0.2; GeometricTopology 7.1; Mathlib `IsCoveringMap`,
`FundamentalGroup`; Tau Ceti `TauCeti.HyperbolicMetric`, `TauCeti.Isom`.

### 1.2 Lifting the holonomy to `SL(2, ℂ)`

Prove Culler's lifting theorem in the form needed: for a compact orientable `3`-manifold `N`, every
representation `π₁(N) → PSL(2, ℂ)` whose image is the holonomy of a hyperbolic structure lifts to
`SL(2, ℂ)`, and the lifts form a torsor under `Hom(π₁ N, {±1})` (Culler, *Lifting representations
to covering groups*, Adv. Math. 59 (1986), Corollary 2.2). Route: the obstruction is the pullback
of the class of the central extension `{±1} → SL(2, ℂ) → PSL(2, ℂ)` in `H²(π₁ N; ℤ/2)`; for a
holonomy it is the second Stiefel–Whitney class of the flat `PSL(2, ℂ) = SO(3, ℂ)`-bundle, which
is `w₂(N) = 0` for orientable `N`, `N` being parallelizable (Stiefel).

- For a knot exterior the obstruction group `H²(π₁; ℤ/2)` vanishes, so every representation into
  `PSL(2, ℂ)` lifts.

**Checks.**
- *A nonliftable representation.* `ℤ/2 × ℤ/2 → PSL(2, ℂ)` sending the generators to the images of
  `[[i, 0], [0, −i]]` and `[[0, 1], [−1, 0]]` does not lift: the lifts anticommute.
- *Torsor.* For the figure-eight complement `Hom(π₁, {±1}) = {±1}` (abelianization `ℤ`), so the
  holonomy has two lifts, differing by the sign of the meridian.

*Needs:* §1.1; AlgebraicTopology's group cohomology and Stiefel–Whitney classes
(CharacteristicClasses C1); GeometricTopology 1.5 (parallelizability of orientable `3`-manifolds,
through Stiefel's theorem in CharacteristicClasses).

### 1.3 The Ehresmann–Thurston principle

Prove: for a compact manifold `N` with boundary and a hyperbolic structure on `N` with holonomy
`ρ₀`, every representation `ρ` sufficiently close to `ρ₀` in `Hom(π₁ N, PSL(2, ℂ))` is the holonomy
of a hyperbolic structure on `N`, close to the given one on a slightly smaller compact core in the
`C^∞` topology of developing maps, and two structures with the same holonomy that are close to the
given one are isotopic (Canary–Epstein–Green, *Notes on notes of Thurston*, Theorem I.1.7.1;
Goldman, Chapter 7, the deformation theorem). Route: realize the structure as a flat
`(ℍ³, PSL(2, ℂ))`-bundle with a transverse section, deform the flat connection, and use stability
of transversality on a compact set.

**Checks.**
- *Compactness is needed.* On the open complete figure-eight complement, nearby nonparabolic
  representations are not holonomies of complete structures (§4.2): the principle gives
  structures on a compact core only.
- *Volume varies continuously.* The volume of the structure on the core is a continuous function
  of `ρ` near `ρ₀`, by the `C^∞` closeness.

*Needs:* §1.1; GeometricTopology 1.1 (collars) and 1.5 (tubular neighbourhoods); DifferentialGeometry
Layer 5 (flat bundles and transversality).

### 1.4 Cusps, peripheral holonomy and cusp shapes

For a cusped hyperbolic `M` with compact core `M̄`, prove that the holonomy `ρ₀` of the complete
structure maps each `P_i` isomorphically onto a rank-two parabolic subgroup fixing a point of
`ℂ ∪ {∞}`, that conjugating it to fix `∞` makes `μ_i, λ_i` translations by `a_i, b_i` with
`ℤ a_i + ℤ b_i` the cusp lattice of GeometricTopology 7.3.1, and that `τ_i = b_i / a_i` is
independent of the conjugation and of the lift, satisfies `Im τ_i > 0` for the pinned orientation
(the torus `T_i`, oriented with outward normal first, is the horosphere `{t = c}` oriented as
`ℂ`, and `μ_i · λ_i = +1` makes `(a_i, b_i)` a positive basis of `ℂ`), and transforms under a
change of positive basis `(μ', λ') = (p μ + q λ, r μ + s λ)` by `τ ↦ (r + s τ)/(p + q τ)`. Prove
that for any lift of `ρ₀` to `SL(2, ℂ)` the image of each peripheral element is `±` a parabolic
matrix, with the sign `ε_i(γ) ∈ {±1}` a homomorphism `P_i → {±1}`, and that for a knot complement
in `S³` the sign of the meridian can be made `+1` by the choice of lift (§1.2) while the sign of the
longitude is `−1` for every lift (Calegari, *Real places and torus bundles*, §2).

- `τ_i` is GeometricTopology 7.3.1's homological shape inverted, so the conformal class of the cusp
  torus is the `PGL(2, ℤ)` orbit of `τ_i`.
- The cusp shape is an isometry invariant of the marked cusp, hence a topological invariant of
  `(M̄, μ_i, λ_i)` by Mostow–Prasad rigidity (GeometricTopology 7.3).

**Checks.**
- *Figure-eight knot.* The cusp shape of the figure-eight complement in the preferred basis is
  `2√−3`, of imaginary part `2√3 > 0` for one chirality and negative for the mirror (Thurston,
  *The Geometry and Topology of Three-Manifolds*, Example 4.10.4, the cusp torus of modulus
  `2√−3`).
- *Mirror image.* Reflecting `M` reverses the orientation of `T_i`, so the positive basis becomes
  `(μ_i, −λ_i)` and `τ_i` becomes `−τ̄_i`; for the figure-eight knot, which is amphichiral,
  `2√−3 ↦ 2√−3` after the reflection is composed with the amphichirality homeomorphism.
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

**Examples.** The figure-eight complement with its holonomy into `PSL(2, ℤ[ω])` and cusp shape `2√−3`; the
Whitehead link complement with two cusps; incomplete structures on `T² × (0, ∞)`.

**Dependencies.** KleinianGroups Layer 0; GeometricTopology 1.1, 1.5, 7.1, 7.3, 7.3.1; DifferentialGeometry Layer 5;
CharacteristicClasses C1. Layer 1 supplies Layers 3 and 4.

## Layer 2: character varieties of finitely generated groups

### 2.1 Characters, trace functions and the coordinate ring

For a finitely generated group `Γ`, the coordinate ring `ℚ[X(Γ)]` is the ring of `SL₂`-invariants of
`ℚ[R(Γ)]` (SurfaceGroupCharacterVarieties §7.2). Prove the trace generation theorem: `ℚ[X(Γ)]` (and so `K[X(Γ) ×_ℚ K]` for every field `K` of
characteristic zero) is generated by the trace functions `I_γ`, `γ ∈ Γ`, and for a
finite generating family `γ₁, …, γ_n` already by the `I_{γ_{i₁} ⋯ γ_{i_r}}` with
`i₁ < ⋯ < i_r` (Culler–Shalen, *Varieties of group representations and splittings of
3-manifolds*, Ann. of Math. 117 (1983), Proposition 1.4.1; Procesi, *The invariant theory of
`n × n` matrices*, Adv. Math. 19 (1976), for the generation of the invariants of tuples of
`2 × 2` matrices by traces of words). Route: the SchurWeyl extension's (open PR 3794) Layer 10, §10.6, gives generation of the
`SL₂`-invariants of `SL₂^n` by traces of words in characteristic zero, which transfers to `ℚ[X(Γ)]`
along the surjection `ℚ[X(F_n)] → ℚ[X(Γ)]` of a presentation (SurfaceGroupCharacterVarieties §7.3,
linear reductivity of `SL₂`), and the Fricke identity `tr(AB) + tr(AB⁻¹) = tr A tr B` with
Cayley–Hamilton (the SurfaceGroupCharacterVarieties extension, open PR 3797, §0.1) reduces words to
products of distinct increasing generators.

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
on `Γ`. Prove that the four sets

1. the closed points of `X_k(Γ)`, that is `X_k(Γ)(k)`;
2. the closed `SL₂(k)`-orbits in `Hom(Γ, SL₂(k))`;
3. the conjugacy classes of semisimple representations `ρ : Γ → SL₂(k)`;
4. the determinant-one trace functions `Γ → k`

are in bijection, by the quotient map (2 → 1), inclusion (3 → 2) and `ρ ↦ (γ ↦ tr ρ(γ))` (3 → 4),
compatibly with `I_γ`: the class of `ρ` in `X_k(Γ)(k)` has `I_γ = tr ρ(γ)`. In particular two
representations with closed orbits have the same image in `X_k(Γ)(k)` exactly when they have the
same character, and `X_k(Γ)(k)` is the set of characters of representations (Culler–Shalen,
Corollary 1.4.5, over `ℂ`). The bijection `1 ↔ 2` is SurfaceGroupCharacterVarieties §7.2, which
holds over every algebraically closed field for connected reductive groups. For `2 ↔ 3`, an orbit
of `Hom(Γ, SL₂(k))` under `SL₂(k)` is an orbit under `GL₂(k)` (scalars act trivially and `k` has
square roots), and the `GL_n(k)`-orbit of a finite-dimensional representation is closed exactly
when the representation is semisimple (Artin 1969, §12: the orbit closure contains the
semisimplification, the associated graded of a composition series, and nothing else closed). For
`3 ↔ 4`, IntegralHeckeAndGaloisDeterminants Layer 1.2 (*Semisimple reconstruction of field
determinants*, `Determinant.exists_semisimple_realization`) realizes every `2`-dimensional
determinant on `k[Γ]` as `det ∘ ρ` for a semisimple `ρ`, unique up to conjugacy, in every
characteristic; `det ρ(γ) = D(γ) = 1` puts `ρ` in `SL₂(k)`, and `D` is recovered from `t` by Layer
0.2 there. So the theorem holds in every characteristic, including `2`.

When `2 ∈ k^×`, IntegralHeckeAndGaloisDeterminants Layer 0.5 (*Determinants and pseudocharacters
when (2d)! is invertible*, case `d = 2`, `Determinant.exists_unique_trace_eq_of_isUnit`)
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
generation) and bijective on `k`-points for every algebraically closed `k` of characteristic zero
(the theorem above).

- The trace identities `I_{γδ} + I_{γδ⁻¹} = I_γ I_δ`, `I_{γ⁻¹} = I_γ`, `I_1 = 2` and
  `I_{γ^n} = C_n(I_γ)` (`= 2 T_n(I_γ / 2)` over `ℚ`) on `X(Γ)`, as the images of the matrix
  identities of the SurfaceGroupCharacterVarieties extension (open PR 3797) §§0.1 and 0.4 under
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

*Needs:* SurfaceGroupCharacterVarieties §§4.1, 7.2, 7.3; the SurfaceGroupCharacterVarieties
extension (open PR 3797) §§0.1, 0.3, 0.4 (basic trace identities, the three-generator Fricke
relation, Chebyshev powers); the SchurWeyl extension (open PR 3794) Layer 10, §§10.6–10.7 (traces
of words generate the invariants of matrix tuples; the Fricke presentation in rank two);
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
irreducible representations with the same character are conjugate (Culler–Shalen, Propositions
1.5.2 and 1.5.5; Macasieb–Petersen–van Luijk, §2.1.1).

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
- *The quotient is not the image of the reducible locus.* For the figure-eight knot the involution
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

**Dependencies.** SurfaceGroupCharacterVarieties §§4.1, 7.2, 7.3 and Layer 0 (open PR 3797);
SchurWeyl Layer 10 (open PR 3794); IntegralHeckeAndGaloisDeterminants Layers 0.2, 0.5 and 1.2;
GeometricTopology 4.4, 5.1, 5.2; Tau Ceti's van Kampen theorem. Layer 2 supplies Layers 3, 5, 6 and 7.

## Layer 3: the canonical component

### 3.1 Thurston's dimension bound

Prove: if `M̄` is a compact orientable irreducible `3`-manifold whose boundary consists of `k ≥ 1`
tori, and `χ₀` is the character of an irreducible representation `ρ` such that `ρ(P_i) ≠ {±1}` for
every `i`, then every irreducible component of `X(π₁ M̄)` through `χ₀` has dimension at least `k`
(Culler–Shalen, Proposition 3.2.1; Thurston, *The Geometry and Topology of Three-Manifolds*,
Theorem 5.6). Route: a handle decomposition of `M̄` with one `0`-handle gives a presentation with
`g` generators and `g − 1` relators of which the last, together with one relator per boundary
torus, is redundant modulo the peripheral relations; so `R(π₁ M̄)` is cut out of `SL₂^g` by
`3(g − 1) − 3k + 2k = 3g − k − 3` equations near `ρ`, hence has dimension at least `k + 3` there,
and the free action of `PSL₂` near an irreducible `ρ` drops it by three.

**Checks.**
- *Closed manifolds.* For `k = 0` the bound is `0`, consistent with Weil rigidity of closed
  hyperbolic manifolds.
- *Knot exteriors.* For a hyperbolic knot exterior the bound is `1`, and Layer 7.2's curves for
  the figure-eight knot and `J(4, ±2)` are one-dimensional.

*Needs:* Layer 2; GeometricTopology 1.3 (handle decompositions) and 8.2 (irreducibility).

### 3.2 Local rigidity and the dimension of the canonical component

Let `M` be cusped hyperbolic with compact core `M̄`, `ρ₀` a lift to `SL(2, ℂ)` of the holonomy of the
complete structure (§1.2) and `χ₀` its character. The **canonical component** `X₀` is an
irreducible component of `X(π₁ M̄)` containing `χ₀`. Prove: `χ₀` lies on a unique irreducible
component; `dim X₀ = k`; the morphism `(I_{μ_1}, …, I_{μ_k}) : X₀ → 𝔸^k` has `χ₀` as an isolated
point of its fibre and is open at `χ₀` in the classical topology; and `X₀` does not depend on the
lift up to the action of `Hom(π₁ M̄, {±1})` (Thurston, Theorem 5.6; Culler–Shalen, Proposition
3.1.1; Boileau–Porti, *Geometrization of 3-orbifolds of cyclic type*, Astérisque 272 (2001),
Appendix B). Route: by §1.5 every character near `χ₀` with all `I_{μ_i} = ±2` and all
`I_{λ_i} = ±2` is `χ₀` (a representation near `ρ₀` with peripheral traces `±2` maps `P_i` into a
parabolic group, the rank-two condition being open); so `χ₀` is isolated in the fibre of the
`2k` peripheral traces, and since `I_{λ_i}` is integral over `ℂ[I_{μ_i}]` on the image of
`r_i` (the eigenvalue relation of commuting matrices), also in the fibre of the `k` meridian traces;
the fibre-dimension theorem gives `dim_{χ₀} X(π₁ M̄) ≤ k`, and §3.1 gives `≥ k`. Openness at `χ₀`
follows from the classical-topology open mapping theorem for a quasi-finite dominant morphism to a
smooth variety (Mumford, *Algebraic Geometry I: Complex Projective Varieties*, Chapter 3).

**Checks.**
- *Figure-eight knot.* `X₀` is the curve `(1 − r) y + r² − r + 1 = 0` of Layer 7.2, of dimension
  `1 = k`.
- *Two cusps.* For the Whitehead link complement `dim X₀ = 2`.

*Needs:* §§1.2, 1.5, 3.1; Layer 2; the fibre-dimension theorem for morphisms of varieties
(ReductiveGroups §3A, the dimension theory of algebraic varieties it carries; AlgebraicCurves Layer
2 for curves).

### 3.3 Infinitesimal rigidity and smoothness at the complete structure

Prove that `H¹(π₁ M̄; sl₂(ℂ)_{Ad ρ₀})` has dimension `k`, that the restriction map to
`⊕_i H¹(P_i; sl₂(ℂ)_{Ad ρ₀})` is injective with image a half-dimensional (Lagrangian) subspace
of the `2k`-dimensional target, and that the projection of that image to the meridian
coordinates is an isomorphism (Weil's rigidity in the cusped form; Kapovich, *Hyperbolic
Manifolds and Discrete Groups*, Chapter 8; Porti, *Torsion de Reidemeister pour les variétés
hyperboliques*, Mem. Amer. Math. Soc. 612 (1997), Chapter 3; Hodgson–Kerckhoff, *Rigidity of
hyperbolic cone-manifolds and hyperbolic Dehn surgery*, J. Differential Geom. 48 (1998), for the
analytic proof). Route: the Zariski tangent space of `R(π₁ M̄)` at `ρ₀` is the space of cocycles
`Z¹`; Poincaré–Lefschetz duality for `(M̄, ∂M̄)` with coefficients in the flat bundle
`sl₂(ℂ)_{Ad ρ₀}`, nondegenerate by the Killing form, makes the image of
`H¹(M̄) → H¹(∂M̄)` Lagrangian; the kernel vanishes because a cohomology class vanishing on the
boundary is represented by a deformation with parabolic boundary holonomy, trivial by §1.5 at the
infinitesimal level (Kapovich, Chapter 8, via the harmonic-representative argument of
Garland–Raghunathan). Deduce: `χ₀` is a smooth point of `X(π₁ M̄)` of dimension `k`, and
`(I_{μ_1}, …, I_{μ_k})`, or equivalently `u = (u_1, …, u_k)` near `u = 0` after a square root,
gives local coordinates on a branched double cover (§4.1).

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

**Dependencies.** Layers 1–2; GeometricTopology 1.3, 7.3, 8.2; AlgebraicTopology 6.4; dimension theory of varieties.
Layer 3 supplies Layers 4–7.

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
neighbourhood of `0 ∈ ℂ^k` (Thurston, Theorem 5.6; Boileau–Porti, Appendix B; from §3.3).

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
(Thurston, §§4.4 and 5.8; Benedetti–Petronio, *Lectures on Hyperbolic Geometry*, §E.5;
Purcell, *Hyperbolic Knot Theory*, Chapter 6). Prove that if all filled tori have integral
coprime coefficients and the others have `u_i = 0`, the completed manifold is complete of finite
volume, its unfilled ends being cusps by §1.5, and it is homeomorphic to the Dehn filling
`M̄(s_1, …)` of GeometricTopology 5.2.

**Checks.**
- *Rational non-integral coefficients.* `(p, q) = (2, 0)` (not coprime) completes to a cone
  manifold with cone angle `π` along the core, not to a manifold: coprimality is needed.
- *Coefficient `∞`.* `u_i = 0` gives the cusp: the coefficient `∞` is the unfilled end.

*Needs:* §§1.3, 1.5, 4.1; GeometricTopology 5.2 (Dehn filling and its smooth structure).

### 4.3 The Neumann–Zagier lemma and the cusp shape

Prove the **Neumann–Zagier lemma**: on a neighbourhood of `0` in `ℂ^k`, each `v_i` is a holomorphic
function of `u` with `v_i(−u) = −v_i(u)`, of the form `v_i = τ_i u_i + O(|u|³)` where `τ_i` is the
cusp shape of §1.4; in particular `∂v_i/∂u_i = τ_i` and `∂v_i/∂u_j = 0` for `j ≠ i` at `u = 0`,
and `Im τ_i > 0` (Neumann–Zagier, *Volumes of hyperbolic three-manifolds*, Topology 24 (1985),
Lemma 4.1; Garoufalidis–Zagier, *Hyperbolic 3-manifolds, the Bloch group, and the work of Walter
Neumann*, §2, for the statement in terms of the representation). Route: oddness from the
inversion symmetry of §4.1; at a point with `u_i → 0` the commuting matrices `ρ(μ_i)`, `ρ(λ_i)`
have a common fixed point tending to the parabolic fixed point, and conjugating it to `∞` gives
`ρ(μ_i) ∼ [[m, x], [0, m⁻¹]]`, `ρ(λ_i) ∼ [[ℓ, y], [0, ℓ⁻¹]]` with commutation forcing
`y (m − m⁻¹) = x (ℓ − ℓ⁻¹)`, so `(ℓ − ℓ⁻¹)/(m − m⁻¹) = y / x → b_i / a_i = τ_i`; independence
of `v_i` from `u_j` to first order is the Lagrangian condition of §3.3 restricted to the cusps.
Neumann and Zagier state the lemma in the basis `(μ_i, −λ_i)`; with this roadmap's orientation
convention their `τ_i` is `−τ_i` here (Conventions).

- The map `u ↦ ((p_i, q_i))_i` of generalized Dehn surgery coefficients is, on a punctured
  neighbourhood of `0` in each coordinate, a homeomorphism onto a neighbourhood of `∞` in
  `ℝ² ∪ {∞}` per cusp (Thurston, §5.8): from `p_i u_i + q_i τ_i u_i (1 + O(|u|²)) = 2πi` and
  `Im τ_i ≠ 0`, `(p_i, q_i)` is the real coordinate vector of `2πi / u_i` in the `ℝ`-basis
  `(1, τ_i)` of `ℂ`, up to `O(|u|)`.
- The quadratic form `Q_i(p, q) = |p + q τ_i|² / Im τ_i` is the squared normalized length of the
  slope `p μ_i + q λ_i` on the cusp torus.

**Checks.**
- *Figure-eight knot.* `τ = 2√−3`, so `Q(p, q) = (p² + 12 q²)/(2√3)`; the slopes of small `Q` are
  `±μ` and `±λ` of `Q(1, 0) = 1/(2√3)` and `Q(0, 1) = 6/√3 = 2√3`.
- *The sign convention matters.* With the basis `(μ, −λ)` the expansion is `v = −τ u + ⋯`, so a
  statement `∂v/∂u = τ` in that basis would contradict `Im τ > 0` here.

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
  `∞, 0, ±1, ±2, ±3, ±4` are not hyperbolic, and all others are (Thurston, §4.7): the finite sets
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
as in Neumann–Zagier, §4).

- Neumann–Zagier's asymptotic formula `vol(M̄(s)) = vol(M) − π² Σ_i Q_i(p_i, q_i)⁻¹ + O(Σ Q_i⁻²)`
  (Neumann–Zagier, Theorem 1A) refines the convergence; it is a target here, by the same route
  with the Schläfli formula for the variation of volume along the deformation space
  (Neumann–Zagier, §4; Hodgson, *Degeneration and regeneration of geometric structures on
  three-manifolds*, thesis, Princeton 1986).

**Checks.**
- *Figure-eight fillings approach from below.* Fillings of the figure-eight knot along slopes of
  large `Q` have volume slightly below `2.0298…`; this is GeometricTopology 7.4's Check
  "Fillings approach from below".
- *The Weeks manifold.* `0.9427… < 3.6638…`, the volume of the Whitehead link complement.

*Needs:* §§1.3, 4.2–4.4; GeometricTopology 7.2–7.3 (simplicial volume, measure homology,
proportionality); DifferentialGeometry for the Schläfli formula's variation of volume.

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
classes with representatives `L ⊃ L' ⊃ ϖ L` (Serre, *Trees*, II.1.1). Prove it is a tree
(Tau Ceti `TauCeti.SerreGraph` with its tree predicate; FreeGroupsAndLimitGroups 4.6), that
`SL(2, F)` acts on it without inversions, that the stabilizers of vertices are the conjugates of
`SL(2, 𝒪_v)`, and the trace criterion: a finitely generated subgroup `G ≤ SL(2, F)` fixes a vertex
exactly when `v(tr g) ≥ 0` for every `g ∈ G` (Culler–Shalen, Theorem 2.2.1; Serre, II.1.3,
Proposition 18 and its corollaries). Prove that completion identifies `T_v` with ReductiveGroupsPartII
RG2.2.4's building of `GL₂` over the completion modulo the central line.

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
Handbook of Geometric Topology, §§2–3). Combining with §5.2, an ideal point of a curve in
`X(π₁ M̄)` **detects** an essential surface. Prove: if `I_γ` is finite at the ideal point for some
nontrivial peripheral `γ ∈ P_i`, then every boundary component of the surface on `T_i` has slope
`γ` or the surface misses `T_i`; and if every peripheral `I_γ` is finite, the surface may be taken
closed (Culler–Shalen, Propositions 2.3.1 and 2.3.2; CGLS, §1.3).

- A boundary slope detected this way is a **strict boundary slope** in the sense of CGLS. Every
  hyperbolic knot exterior has at least two strict boundary slopes (Culler–Shalen, §3, and CGLS,
  §1): the canonical curve `X₀` is not projective, so it has ideal points, and §5.4's norm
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
and that `‖α‖ = s` for every slope `α` with `π₁ M̄(α)` cyclic, or more generally whose filling has
no irreducible characters on `X₁`, when `α` is not a detected boundary slope (CGLS, §§1.4–1.5,
§1.4 and Theorem 1.4.1 there in the cyclic case; Boyer–Zhang, §1). Route: `Z_x(f_γ)` counts zeros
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

The TanglesLongKnotsAndSatellites roadmap (open PR 3779) §6.4 owns Riley's normal form (every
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
- *Dictionary.* The trefoil value `F = y − 1 − u` of TanglesLongKnotsAndSatellites (open PR 3779)
  §6.4 becomes `y − r + 1`, and its figure-eight value `u² + (3 − y) u + 3 − y` becomes
  `(1 − r) y + r² − r + 1` (by evaluation at `u = r − 2`).

*Needs:* Layer 2; TanglesLongKnotsAndSatellites (open PR 3779) §6.4; GeometricTopology 4.4.8.

### 7.2 The nonabelian character curve

Prove that the nonabelian part of the character variety of a two-bridge or double twist knot is the
plane curve `F(r, x² − 2) = 0` in `(r, x) = (I_{ab⁻¹}, I_a)`, and its `PSL(2, ℂ)` version the curve
`F(r, y) = 0` (§2.3), from §7.1 and §2.1 (characters of nonabelian representations, which are
conjugate to normal forms, are determined by `(I_a, I_{ab⁻¹})` because `X(F₂) ≅ 𝔸³` through
`(I_a, I_b, I_{ab})` and `I_b = I_a`). For `k = 4`, give the coordinate-free form of the same curve
from the double-twist identities of the SurfaceGroupCharacterVarieties extension (open PR 3797)
§0.7: with `x = I_a`, `t = I_{ab⁻¹}`, `s = 2 + t² (t − 2)(t + 2 − x²)` and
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

*Needs:* §§2.1, 2.3, 7.1; the SurfaceGroupCharacterVarieties extension (open PR 3797) §§0.4, 0.7.

### 7.3 The knots `J(k, l)` and their groups

From the TanglesLongKnotsAndSatellites roadmap (open PR 3779) take the knots `J(k, l)` for `kl` even
(§6.1), their two-bridge form `K(p, q)` with `p = |kl − 1|` and the torus knots `J(±1, l)` (§6.1),
the identification of their groups with `⟨a, b | a w_k^n = w_k^n b⟩` for `l = 2n` and
`⟨a, b | a w_k^n b = w_k^{n+1}⟩` for `l = 2n + 1` (§6.2; Macasieb–Petersen–van Luijk, (4)–(6)), and
the Alexander polynomial `Δ_{2m, 2n}(t) = nm t² + (1 − 2nm) t + nm` with the fibredness criterion
(§6.3, there normalized symmetrically). Prove here Macasieb–Petersen–van Luijk's Lemma 7.3 for the
two cases with `k` odd, which the genus formulas of §7.4 use. The hyperbolicity of `J(k, l)` for
`|k|, |l| ≥ 2` other than the trefoil (Hatcher–Thurston, Theorem 1, with Thurston's
hyperbolization of Haken manifolds) is not proved here; the theorems below that use it carry it
as the hypothesis `TauCeti.IsFiniteVolumeHyperbolic` on the complement.

**Checks.**
- *The hyperbolicity hypothesis excludes the trefoil.* `J(2, 2)` is the torus knot `T(2, 3)`, whose
  exterior is Seifert fibred (the GraphManifolds roadmap, open PR 3772, §3.3), so it carries no
  hyperbolic structure and §7.5 does not apply to it, although §7.2 describes its curve.

*Needs:* the TanglesLongKnotsAndSatellites roadmap (open PR 3779) §§6.1–6.3; GeometricTopology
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
Hoste–Shanahan presentation is Hoste–Shanahan's, Proposition 1). For `J(4, 2n)` with `n ≠ 0, 1, 2`,
`X₀ = X(4, 2n)` by §7.4, so `I_λ` and `h` are nonconstant on the whole nonabelian character curve.

**Checks.**
- *Figure-eight knot.* At the complete structure `I_μ = ±2`, `I_λ = −2` (§1.4's longitude sign), and
  near it `h → τ² = −12`, the square of the cusp shape (§4.3: `I_γ ∓ 2 ∼ ± (u_γ)²/4`).

*Needs:* §§4.3, 4.6, 7.3–7.4.

**Examples.** The trefoil, the figure-eight knot, `J(4, ±2)`, `J(4, 4)`.

**Dependencies.** Layers 2–5; TanglesLongKnotsAndSatellites (open PR 3779) §§6.1–6.4; the
SurfaceGroupCharacterVarieties extension (open PR 3797) §§0.4, 0.7; GeometricTopology 4.4.8, 4.10;
AlgebraicCurves.

## Layer 8: the JSJ theorem and isotopy of homeomorphisms

### 8.1 The JSJ theorem

Prove `TauCeti.JSJTheorem` (GeometricTopology 8.5, `jsj_theorem` in its `Suggested.lean`): every
closed orientable irreducible `3`-manifold has a minimal family of disjoint locally flat
incompressible tori whose complementary pieces are Seifert fibred or atoroidal, unique up to
ambient isotopy (Jaco–Shalen; Johannson; Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem
1.9). Route (Hatcher, §1.2): Kneser–Haken finiteness (normal surfaces with respect to a
triangulation, GeometricTopology 8.3 and 11.2) bounds a maximal family of disjoint nonparallel
incompressible tori; Lemma 1.10 and Proposition 1.11 (an incompressible surface with boundary on
tori is `∂`-incompressible or a `∂`-parallel annulus), Proposition 1.13 (Seifert pieces are
irreducible), Proposition 1.14 and Lemmas 1.15–1.18 (essential annuli and tori in Seifert fibred
manifolds are vertical or horizontal) give the uniqueness of the minimal family.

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
  family is empty; the GraphManifolds roadmap (open PR 3772) §3.2's cable spaces test this.

*Needs:* §8.1; GeometricTopology 8.5.1; Tau Ceti `TauCeti.IsPeripheralTorus`.

### 8.3 Waldhausen's isotopy theorem and the mapping classes of `T³`

Prove **Waldhausen's isotopy theorem**: two homeomorphisms of a closed orientable Haken
`3`-manifold that are homotopic are isotopic, and the same relative to the boundary for compact
Haken manifolds with incompressible boundary, homotopy and isotopy taken relative to the boundary
when the homotopy is (Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann.
of Math. 87 (1968), Theorem 7.1). Route: by induction along a Haken hierarchy (GeometricTopology
8.3), using that homotopic incompressible surfaces are isotopic (Waldhausen, Corollary 5.5) and the
case of the ball (Alexander's trick, GeometricTopology 8.1). Combined with GeometricTopology 8.3's
`waldhausen_theorem` (homotopy equivalences are homotopic to homeomorphisms), deduce for a closed
orientable aspherical Haken manifold `N` that `π₀ Homeo(N) → Out(π₁ N)` is an isomorphism. Through
GeometricTopology 11.2's comparison of homeomorphisms and diffeomorphisms of `3`-manifolds and Cerf's
theorem (the CerfTheory roadmap, TauCetiRoadmap PR 3782), deduce the same for `π₀` of the diffeomorphism group
(`TauCeti.Diffeotopy` classes).

Prove for the `3`-torus `T³ = ℝ³/ℤ³`: every diffeomorphism of `T³` is diffeotopic to a unique linear
diffeomorphism `x ↦ A x`, `A ∈ GL₃(ℤ)`, namely for `A` its action on `H₁(T³; ℤ) = ℤ³`, so
`π₀ Diff(T³) ≅ GL₃(ℤ)` and `π₀ Diff⁺(T³) ≅ SL₃(ℤ)`. Route: `T³` is Haken (a coordinate torus is
incompressible) and aspherical with `π₁ = ℤ³`, so `Out(π₁) = GL₃(ℤ)`, realized by the linear maps.
This is the input that the FourDimensionalTorusSurgery roadmap (TauCetiRoadmap PR 3780) names for
gluings of `D² × T²` by diffeomorphisms of `T³` that are not given in linear form.

**Checks.**
- *Injectivity is visible on homology.* Distinct `A ≠ A'` in `GL₃(ℤ)` give linear diffeomorphisms
  acting differently on `H₁(T³; ℤ)`, an isotopy invariant, so they are not diffeotopic; the content
  of the theorem is surjectivity onto the linear maps.
- *`T²` analogue.* For the torus `π₀ Diff(T²) = GL₂(ℤ)` (GeometricTopology 1.7.2), the
  two-dimensional case of the same pattern.
- *Orientation.* The linear map of `diag(−1, 1, 1)` reverses orientation, so
  `π₀ Diff⁺(T³) = SL₃(ℤ)` has index two.

*Needs:* GeometricTopology 1.7.2, 8.1, 8.3, 11.2; the CerfTheory roadmap (TauCetiRoadmap PR 3782; Cerf's theorem); Tau Ceti
`TauCeti.Diffeotopy`, `TauCeti.IsAspherical`; Mathlib `Matrix.GeneralLinearGroup`.

## Layer 9: cyclic surgery and the Gordon–Luecke theorem

### 9.1 The cyclic surgery theorem

Prove the **cyclic surgery theorem**: if `M̄` is a compact connected orientable irreducible
`3`-manifold with torus boundary that is not Seifert fibred, and `π₁ M̄(α)` and `π₁ M̄(β)` are
cyclic, then `Δ(α, β) ≤ 1` (Culler–Gordon–Luecke–Shalen, Theorem 2.0.1). Route: when `M̄` contains
no closed essential surface and `X(π₁ M̄)` has a norm curve, by §5.4 cyclic slopes that are not
boundary slopes have norm `s`, and the norm of a slope at distance `≥ 2` from another of norm `s`
exceeds `s` unless both lie on one side of the unit polygon; the boundary-slope case is handled by
the incompressible surfaces of §5.3 and their intersection with the filling solid tori; for
`M̄` toroidal, the JSJ decomposition (Layer 8) reduces to the outermost piece, which is a cable space
or a hyperbolic piece, and cyclic fillings of cable spaces are classified (CGLS, Chapter 2, and
the reductions preceding Theorem 2.0.1). State it for knot exteriors in `S³` in GeometricTopology
5.4's form (`cyclic_surgery_theorem` in GeometricTopology's `Suggested.lean`): every cyclic filling of
a knot exterior that is not Seifert fibred is along the meridian or an integral slope.

**Checks.**
- *Seifert fibred exteriors are excluded.* The exterior of `T(2, 3)` has cyclic fillings along
  `∞`, `5` and `7` (lens spaces `L(5, 4)` and `L(7, 4)` up to orientation; Moser), at distances
  `1` from `∞` but `2` from each other: the hypothesis is needed.
- *Distance one is attained.* Berge knots have lens space fillings along integral slopes, at
  distance `1` from the meridian.

*Needs:* §§5.3–5.4; Layer 8 (JSJ); GeometricTopology 5.2, 5.4, 8.4 (Seifert fibred spaces, Moser's
fillings of torus knots, GeometricTopology 8.4 and the GraphManifolds roadmap (open PR 3772) §3.3).

### 9.2 The Gordon–Luecke theorem

Prove the **Gordon–Luecke theorem** in GeometricTopology 5.3's filling form: for a nontrivial tame
knot `K ⊂ S³` and a slope `r` on its exterior `X_K`, `X_K(r) ≅ S³` implies `r = μ_K`
(Gordon–Luecke, *Knots are determined by their complements*, J. Amer. Math. Soc. 2 (1989),
Theorem 1). Route: by §9.1 a nontrivial `S³` filling has integral slope; put `K` in thin
position (Gabai, *Foliations and the topology of 3-manifolds III*, §4) and the core of the filling
solid torus in thin position in `X_K(r) = S³`; the intersections of thick level spheres with `X_K`
give planar surfaces `P ⊂ X_K` and `Q ⊂ X_K(r)` whose arcs of intersection form the labelled
intersection graphs `G_P`, `G_Q`; prove the existence of a great web or of a Scharlemann cycle in
one of them, and derive a contradiction from each (a Scharlemann cycle gives a lens-space summand of
`S³`; a great web gives an essential torus or a reduction of thin position) (Gordon–Luecke, §§2–4;
Gordon, *Combinatorial methods in Dehn surgery*, for the graph-theoretic lemmas). Deduce
GeometricTopology 8.1's statements: the meridian uniqueness and the theorem on complements
(`gordon_luecke_theorem` and `gordon_luecke` in GeometricTopology's `Suggested.lean`).

- The intersection-graph lemmas (parity rule, Scharlemann cycles bound lens summands, great webs)
  are stated for graphs on a sphere with a vertex labelling and are reusable for other filling
  problems.

**Checks.**
- *Nontriviality is needed.* The unknot has `S³` fillings along every slope `1/n`.
- *Homology does not suffice.* For every knot the filling along a slope of value `±1` is a homology
  sphere, so the theorem is not a homological statement; for the trefoil the `+1` filling is the
  Poincaré sphere (for one chirality), with finite nontrivial `π₁`.

*Needs:* §9.1; GeometricTopology 4.1, 5.1–5.3, 8.1 (Dehn's lemma, loop theorem, Alexander's
theorem), 11.2.

## Layer 10: the classification of lens spaces

Prove the necessity half of the classification of lens spaces, which GeometricTopology 5.4.2 states
and consumes: if `L(p, q)` and `L(p, q')` are homeomorphic (Tau Ceti's `TauCeti.LensSpace p ![1, q]`
and `TauCeti.LensSpace p ![1, q']`, `p ≥ 1`, `q, q'` units mod `p`), then `q' ≡ ±q^{±1} (mod p)`,
and if the homeomorphism preserves orientation then `q' ≡ q^{±1} (mod p)` (Reidemeister,
*Homotopieringe und Linsenräume*, Abh. Math. Sem. Univ. Hamburg 11 (1935); Brody, Ann. of Math. 71
(1960)). Route: the Reidemeister–Franz torsion of GeometricTopology 5.4.2's cellular chain complex of
the universal cover, twisted by the characters `t ↦ ζ` of `ℤ/p` with `ζ ≠ 1` a `p`-th root of unity,
is `((ζ − 1)(ζ^r − 1))⁻¹` up to `±ζ^k`, with `r q ≡ 1`; it is a homeomorphism invariant, by
Chapman's topological invariance or, here, by GeometricTopology 11.2's triangulation comparison (a
homeomorphism of `3`-manifolds is isotopic to a PL homeomorphism) and combinatorial invariance under
subdivision; Franz independence (the multiplicative independence of the cyclotomic units
`ζ^a − 1`) then gives `r' ≡ ±r^{±1}` (MorseNovikov §4.1 for based torsion of chain complexes;
Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966), §12). `Suggested.lean` states the
conclusion as `lensSpace_classification`.

- Franz's independence lemma: for `p ≥ 2` and integers `a_j` indexed by units `j` mod `p` with
  `Σ a_j = 0` and `a_j = a_{−j}`, if `∏ (ζ^j − 1)^{a_j}` is a root of unity for every primitive
  `p`-th root `ζ`, then all `a_j = 0` (Franz; Milnor, §12; equivalently the multiplicative
  independence of the cyclotomic units, Washington, *Introduction to Cyclotomic Fields*, §8.1).

**Checks.**
- *Homotopy equivalent but not homeomorphic.* `L(7, 1)` and `L(7, 2)` are homotopy equivalent,
  since `1 · 2 ≡ 3² (mod 7)` satisfies Whitehead's criterion `q q' ≡ ±n² (mod p)`, and not
  homeomorphic, since `2 ≢ ±1 (mod 7)`: torsion sees what homotopy does not.
- *`L(5, 1)` versus `L(5, 2)`.* `2 ≢ ±1` and `2⁻¹ = 3 ≢ ±1 mod 5`, so they are not homeomorphic;
  they are not homotopy equivalent either, `1 · 2 = 2` not being `±` a square mod `5`.

*Needs:* GeometricTopology 5.4.2 (cellular complex of the cyclic cover), 11.2; MorseNovikov §4.1;
Tau Ceti `TauCeti.LensSpace`; Mathlib `IsPrimitiveRoot`, `CyclotomicField`.

## Layer 11: the Thurston norm and Euler classes of foliations

### 11.1 The Thurston norm

For a compact oriented `3`-manifold `M`, extend GeometricTopology 5.4.1's integral surface minimum
`x(α) = min χ₋(S)` over properly embedded oriented surfaces `S` representing
`α ∈ H₂(M, ∂M; ℤ)`, with `χ₋(S) = Σ max(0, −χ(S_j))` over components, to the **Thurston norm** on
`H₂(M, ∂M; ℝ)`: prove `x(nα) = n x(α)` and `x(α + β) ≤ x(α) + x(β)` by the double-curve sum of
transverse surfaces, extend to `ℚ` by homogeneity and to `ℝ` by continuity, and prove that `x` is a
seminorm whose unit ball is a polyhedron defined by finitely many integral linear inequalities, a
norm when `M` contains no essential sphere, disc, torus or annulus of nonzero class (Thurston, *A
norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), Theorems 1 and 2). Define
the dual norm on `H²(M; ℝ)` and prove that its unit ball is the convex hull of finitely many
integral points (Thurston, Theorem 2). By Poincaré–Lefschetz duality `x` is also a seminorm on
`H¹(M; ℝ)`.

Prove Thurston's fibred face theorem: the classes of `H¹(M; ℤ)` represented by fibrations of `M`
over the circle are the integral points in the open cones over a union of top-dimensional open
faces of the unit ball, the **fibred faces** (Thurston, Theorem 5), through Tischler's
correspondence between fibrations and nonvanishing closed `1`-forms and the Euler class of the
tangent plane field of a fibration (§11.2).

**Checks.**
- *Knot exteriors.* For a knot exterior `H₂(X_K, ∂X_K) = ℤ` with generator a Seifert surface, and
  `x = 2 g(K) − 1` for `g(K) ≥ 1`: for the trefoil `x = 1`, the unit ball `[−1, 1]`, and its two
  faces are fibred.
- *Seminorm, not norm.* For `T² × [0, 1]` every class is represented by tori and annuli, `x = 0`.

*Needs:* GeometricTopology 5.4.1 (integral surface minimum), 8.1; AlgebraicTopology 6.4
(Poincaré–Lefschetz duality); Mathlib `Seminorm`, `Polyhedron`-style finite intersections of
half-spaces (`Set.iInter` of `{x | f x ≤ c}`).

### 11.2 Euler classes of plane fields and foliations

For a transversely oriented codimension-one foliation `F` of an oriented `3`-manifold, the tangent
plane field is an oriented rank-two bundle (GeometricTopology 10.1), and its Euler class is Tau Ceti's
`TauCeti.Foliation.eulerClass`, compared with CharacteristicClasses C2's Euler class of an oriented
plane bundle. Prove: the Euler class of every oriented plane field on a closed orientable
`3`-manifold is even, its reduction mod `2` being `w₂` of the plane field, equal to `w₂(M) = 0`
(Thurston, §3); reversing the transverse orientation negates it; and for a fibration over the
circle with fibre `S` the Euler class evaluates to `χ(S)` on `[S]`.

**Checks.**
- *Product foliation.* The foliation of `Σ_g × S¹` by the surfaces `Σ_g × {t}` has Euler class
  evaluating to `2 − 2g` on `[Σ_g]`, which realizes equality in §11.3's inequality.

*Needs:* GeometricTopology 10.1; CharacteristicClasses C1–C2; Tau Ceti `TauCeti.Foliation.eulerClass`,
`TauCeti.Foliation.IsEulerClass`.

### 11.3 Thurston's Euler class inequality

Prove Thurston's inequality on irreducible manifolds as GeometricTopology 10.3 states it
(`thurston_euler_class_inequality_of_isSphereBoundsBall` there): on a closed orientable `3`-manifold
`M` with `TauCeti.IsSphereBoundsBall M`, every Euler class `e` of a smooth taut codimension-one
foliation satisfies `TauCeti.EulerClassBounded e`, that is `|⟨e, [S]⟩| ≤ −χ(S)` for every embedded
closed oriented surface `S` with `χ(S) ≤ 0`; equivalently `e` lies in the unit ball of the dual
Thurston norm (§11.1). Route: the Roussarie–Thurston general position of an incompressible surface
with respect to a taut foliation (Roussarie; Thurston, §3), after which the tangencies of `S` with
`F` are saddles, `|χ(S)|` of them counted with sign, and `⟨e, [S]⟩` is the signed count of
tangencies (Yazdi, *On Thurston's Euler class one conjecture*, §3.3). Prove the equality case:
a compact leaf `L` of a taut foliation has `⟨e, [L]⟩ = χ(L)`, so leaves realize the Thurston norm
of their class (GeometricTopology 10.2's bullet on leaves).

**Checks.**
- *Reeb components break the inequality.* A Reeb foliation of `S³` has a torus leaf bounding a solid
  torus, compressible, so tautness is needed for general position; on `S² × S¹` the product foliation
  by spheres is taut with `⟨e, [S²]⟩ = χ(S²) = 2`, which is why the inequality is stated only for
  surfaces with `χ(S) ≤ 0` and only on irreducible manifolds.

*Needs:* §§11.1–11.2; GeometricTopology 8.1, 10.1–10.3; Tau Ceti `TauCeti.EulerClassBounded`,
`TauCeti.ThurstonEulerClassInequality`, `TauCeti.Foliation.Taut`.

## Layer 12: four-dimensional plumbing and knot traces

### 12.1 Disc bundles over surfaces

For a closed connected oriented surface `Σ` (GeometricTopology 1.7) and `e ∈ ℤ`, construct the
oriented `D²`-bundle `D(Σ, e)` with Euler number `e` by clutching: `Σ ∖ D` times `D²` glued to
`D × D²` along `∂D × D²` by `(θ, z) ↦ (θ, e^{i e θ} z)`, with corners straightened (GeometricTopology
1.3), and prove it is the disc bundle of the oriented plane bundle of Euler number `e`
(CharacteristicClasses C2; SmoothBundlesConnections B2.1 for associated bundles), that it is a
compact smooth oriented `4`-manifold with boundary the circle bundle of Euler number `e` over `Σ`
(the GraphManifolds roadmap (open PR 3772) §5.2's one-vertex plumbed manifold, with orientation
through its Convention 9), and that its intersection form on `H₂ = ℤ [Σ]` is `(e)`. The clutching
construction for nonorientable `Σ` and for `D^k`-bundles is the same with `O(k)`-valued clutching
functions; it is built for `k = 2` over every closed surface.

**Checks.**
- *Euler number one.* `D(S², 1)` is `ℂP² ∖ B⁴` with boundary `S³`, and `D(S², −1)` its mirror.
- *Euler number zero.* `D(S², 0) = S² × D²`, boundary `S² × S¹`, intersection form `(0)`.

*Needs:* GeometricTopology 1.3, 1.7; CharacteristicClasses C2; SmoothBundlesConnections B2.1; the
GraphManifolds roadmap (open PR 3772) §5.2.

### 12.2 Plumbing along a graph

For a plumbing graph `Γ` in the GraphManifolds roadmap's (open PR 3772) sense without arrows
(vertices with genus `g_v ≥ 0` and Euler number `e_v`, edges with signs `ε`), construct the
**plumbing** `P(Γ)`: the disc bundles `D(Σ_{g_v}, e_v)`, and for each edge a pair of disjoint discs
`D_v ⊂ Σ_v`, `D_w ⊂ Σ_w` over which the bundles are trivialized as `D_v × D²` and `D_w × D²`,
identified by `(x, y) ↦ (y, x)` for `ε = +1` and `(x, y) ↦ (ȳ, x̄)` for `ε = −1`, corners
straightened (Neumann, *A calculus for plumbing applied to the topology of complex surface
singularities and degenerating complex curves*, Trans. Amer. Math. Soc. 268 (1981), §1;
Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, §6.1). Prove: `P(Γ)` is well defined up to
orientation-preserving diffeomorphism; it deformation retracts onto the union of the zero sections,
a `2`-complex homotopy equivalent to `⋁_v Σ_v ∨ ⋁^{b₁(Γ)} S¹`, so `H₂(P(Γ); ℤ) = ℤ^V` freely
generated by the sections `[Σ_v]` and `H₁(P(Γ)) = H₁(Γ) ⊕ ⊕_v H₁(Σ_v)`; its intersection form on the
span of the sections is the intersection matrix `A_Γ` of the GraphManifolds roadmap §5.3 (`e_v` plus
twice the signs of loops on the diagonal, the signed edge count off it); and its oriented boundary
is the plumbed graph manifold `M(Γ)` of the GraphManifolds roadmap §5.2. For a Tau Ceti plumbing
graph `P` the form is `TauCeti.PlumbingGraph.intersectionForm`, and for `TauCeti.e8Plumbing` the
plumbing is FourManifolds §1.6's `E₈` plumbing.

- For a tree of spheres, `P(Γ)` is the `2`-handlebody of the framed link of unknots, one per vertex
  with framing `e_v`, two of them forming a Hopf link with linking sign `ε` exactly when the vertices
  are adjacent (Gompf–Stipsicz, §6.1), as a framed-link handlebody of FourManifolds §1.4.
- Neumann's moves R0–R8 on `Γ` (the GraphManifolds roadmap (open PR 3772) §5.6) are realized by
  blow-ups and blow-downs of `P(Γ)` and diffeomorphisms of the boundary; the blow-up move is Tau
  Ceti's `TauCeti.PlumbingGraph.blowUpVertex`, realized by `P(Γ') ≅ P(Γ) # \overline{ℂP²}`.

**Checks.**
- *`E₈`.* `P(e8Plumbing)` has unimodular negative definite form of rank `8` and boundary the
  Poincaré sphere `Σ(2, 3, 5)` (the GraphManifolds roadmap (open PR 3772) §5.4's Check).
- *Chains.* The linear chain `(−2, −2, …, −2)` of length `n` gives the `A_n` Milnor fibre with
  boundary `L(n + 1, n)`, `|H₁| = |det| = n + 1`.
- *Sign convention.* On a triangle with all weights `1`, all signs `+` gives `det A_Γ = 0`, while
  flipping one sign gives `−4` (the GraphManifolds roadmap (open PR 3772) §5.3's Check), so the sign
  of the plumbing identification is part of the construction.

*Needs:* §12.1; the GraphManifolds roadmap (open PR 3772) §§5.1–5.6; FourManifolds §§1.4, 1.6; Tau
Ceti `TauCeti.PlumbingGraph`, `TauCeti.PlumbingGraph.intersectionForm`, `TauCeti.e8Plumbing`,
`TauCeti.PlumbingGraph.blowUpVertex`.

### 12.3 Knot traces and the Conway knot

The `n`-**trace** `X_n(K)` of a knot `K ⊂ S³` is `B⁴` with a `2`-handle attached along `K` with
framing `n` (FourManifolds §1.4), the one-vertex plumbing over `S²` when `K` is the unknot. Prove the
trace embedding lemma: `K` is smoothly slice exactly when `X_0(K)` embeds smoothly in `S⁴`
(Piccirillo, *The Conway knot is not slice*, Ann. of Math. 191 (2020), §1), and the dual
pattern construction of knots with diffeomorphic `0`-traces (Piccirillo, §2). Prove Piccirillo's
theorem: the Conway knot is not smoothly slice, through a knot `K'` with `X_0(K') ≅ X_0(Conway)`
(by the explicit handle moves there) and `s(K') = 2` (Piccirillo's computation) for the
Rasmussen invariant of the EquivariantKhovanovHomology roadmap (open PR 3774), whose slice-genus
bound gives `g₄(K') ≥ 1`. This is the input GeometricTopology 6.3 consumes for the statement that
mutation does not preserve smooth concordance. Prove Piccirillo's theorem that the `0`-shake genus
and the slice genus differ (Piccirillo, *Shake genus and slice genus*, Geom. Topol. 23 (2019);
Kirby's Problem 1.41) by the same pattern: a pair of knots with diffeomorphic `0`-traces, the shake
genus of one bounded by the slice genus of the other, and slice genera separated by Rasmussen's
invariant.

**Checks.**
- *Unknot.* `X_0(unknot) = S² × D²` embeds in `S⁴` (as a neighbourhood of an unknotted sphere),
  and the unknot is slice.
- *Trefoil.* `X_0(trefoil)` does not embed in `S⁴`, consistent with `g₄ = 1` (`s = 2` by the
  EquivariantKhovanovHomology roadmap's (open PR 3774) positive-knot formula).

*Needs:* §12.2; FourManifolds §1.4; the EquivariantKhovanovHomology roadmap (TauCetiRoadmap PR
3774), its §§7.4–7.5 (slice-genus bound, positive knots); GeometricTopology 6.1, 6.3.

**Examples.** `D(S², ±1)`, the `E₈` and `A_n` plumbings, the traces of the unknot, the trefoil and the Conway
knot.

**Dependencies.** GeometricTopology 1.3, 1.7, 6.1, 6.3; CharacteristicClasses C2; SmoothBundlesConnections B2.1;
the GraphManifolds roadmap (open PR 3772); FourManifolds §§1.4, 1.6; the EquivariantKhovanovHomology
roadmap (open PR 3774).

## Scope and ownership

This roadmap owns: hyperbolic structures on compact cores, holonomy, lifting, the Ehresmann–Thurston
principle and cusp shapes (Layer 1); trace generation, the identification of points of the `SL₂`
affine quotient over an algebraically closed field with closed orbits, semisimple classes and
determinant-one trace functions, irreducible and reducible characters, knot
group and `PSL(2, ℂ)` character varieties, peripheral restriction (Layer 2); Thurston's dimension
bound, the canonical component and its rigidity, smoothness and peripheral traces (Layer 3); the
deformation space, completion, the Neumann–Zagier lemma, hyperbolic Dehn surgery and volumes of
fillings (Layer 4); the tree of `SL₂` over a discretely valued field, ideal points, dual essential
surfaces and the Culler–Shalen seminorm (Layer 5); the A-polynomial
(Layer 6); the character curves of two-bridge and double twist knots cut out by the Riley
polynomial, the Alexander polynomials of `J(k, l)` for odd `k`, and the theorems of Macasieb,
Petersen and van Luijk (Layer 7); the cyclic surgery and Gordon–Luecke theorems (Layer 9); the JSJ
theorems, Waldhausen's isotopy theorem and `π₀ Diff(T³)` (Layer 8); the lens space classification
(Layer 10); the Thurston norm, fibred faces, Euler classes of plane fields and Thurston's inequality
(Layer 11); disc bundles over surfaces, plumbing, knot traces and Piccirillo's theorems (Layer 12).

It does not own: representation schemes and affine quotients (SurfaceGroupCharacterVarieties);
the `SL₂` trace identities, Chebyshev powers and double-twist identities (the
SurfaceGroupCharacterVarieties extension, open PR 3797, Layer 0);
the action of `PSL₂(ℂ)` on `ℍ³` and Kleinian groups (KleinianGroups); hyperbolic manifolds, Mostow
rigidity, Dehn filling, the statements of the theorems proved here (GeometricTopology); places,
divisors and genera (AlgebraicCurves); graphs of groups and actions on trees (FreeGroupsAndLimitGroups);
Lee homology and Rasmussen's invariant (the EquivariantKhovanovHomology roadmap, open PR 3774);
plumbed three-manifolds and Neumann's calculus (the GraphManifolds roadmap, open PR 3772); Cerf's
theorem, `π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` (the CerfTheory roadmap, open PR 3782); double twist knots
as knots, their two-bridge form, presentations and even Alexander polynomials, Riley's normal form,
criterion and polynomial with its Chebyshev recursion (the TanglesLongKnotsAndSatellites roadmap,
open PR 3779, §§6.1–6.4); invariants of matrix tuples (the SchurWeyl extension, open PR 3794,
Layer 10); lattice homology of plumbings (CombinatorialHeegaardFloer).

**Downstream consumers.**

- **GeometricTopology** consumes as stated the proofs of the hyperbolic Dehn surgery theorem with its
  volume statements (7.3, from Layer 4), the cyclic surgery theorem (5.4, from Layer 9.1), the
  Gordon–Luecke theorem (5.3 and 8.1, from Layer 9.2), the JSJ theorem in both forms (8.5 and 8.5.1,
  from Layer 8), the lens space classification (5.4.2, from Layer 10), the Thurston norm and
  Thurston's inequality (5.4.1, 10.2, 10.3, from Layer 11), and the Conway knot input of 6.3 (from
  Layer 12.3).
- **The GraphManifolds roadmap** (open PR 3772) consumes Layer 8's JSJ theorems (§§8.1–8.2, in its
  §§6.1–6.2) and names this roadmap as the owner of four-dimensional plumbings and of the
  identification of `M(Γ)` as their boundary (Layer 12.2).
- **The FourDimensionalTorusSurgery roadmap** (open PR 3780) consumes Layer 8.3's
  `π₀ Diff(T³) = GL₃(ℤ)` (in its §2.1).
- **The SchemeAndStackFoundations extension** (open PR 3798) cites the canonical curve of Layer 3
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
| 5.3, 8.1, 8.5.2 | Gordon–Luecke theorem (filling form, complements, `S³` corollary) | here, Layer 9.2 |
| 8.5, 8.5.1, 8.5.2 | JSJ theorem, closed and relative | here, Layer 8 |
| 5.4.1, 5.4.2 | necessity of the lens space classification | here, Layer 10 |
| 5.4.1, 10.2, 10.3, Scope | Thurston norm beyond the integral minimum, its dual norm and polyhedrality; Euler class of a foliation; parity of Euler classes of plane fields; Thurston's inequality on irreducible manifolds and its equality case | here, Layer 11 |
| Scope | disc bundles, clutching, plumbing and intersection forms | here, Layer 12 |
| 6.3, Scope | the Conway knot and zero-shake-genus applications of Rasmussen's invariant | here, Layer 12.3 |
| 6.3, Scope | Lee deformation of Khovanov homology, Rasmussen's invariant | the EquivariantKhovanovHomology roadmap (PR 3774) |
| 4.8.3, Scope | Kawamura's `u(10₁₃₉) = 4` | GeometricTopology 4.8.3 with the EquivariantKhovanovHomology roadmap (open PR 3774) §7.5: `10₁₃₉` is the closure of a positive braid with `10` crossings and `3` Seifert circles, so `s = 8`, `g₄ = 4 ≤ u` |
| 3.4, Scope | Cerf's theorem and `Γ₄ = 0` | the CerfTheory roadmap (PR 3782) |
| Scope | sphere-target transversality and the Pontryagin–Thom construction | TangentialBordism (B1 transversality, B5 Pontryagin–Thom) |
| 3.4, Summary | Hatcher's proof of the Smale conjecture | not here |
| 1.6, 2.3, 6.4, 11.2–11.4, Scope | the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison, smoothing of PL discs in smooth `4`-manifolds, Galewski–Stern–Matumoto | not here |
| 6.4, Scope | Levine's satellite theorem through `τ` and `ε` of Mazur satellites; the grid-invariant connected-sum adapter of CombinatorialHeegaardFloer | not here |
| 10.3, Scope | Yazdi's infinite family; Gabai's realization theorem and the singular-surface form of the Thurston norm | not here |
| Scope | constructive hyperbolization of closed Haken manifolds | not here |

The items marked "not here" are developments of high-dimensional topological manifolds, of Heegaard
Floer theory, of taut foliations and sutured manifold hierarchies, of the Smale conjecture and of
hyperbolization; each is a roadmap of its own, and nothing in this roadmap rests on them: where a
theorem here would use hyperbolization (the hyperbolicity of `J(k, l)`, Layer 7.3) it carries the
hyperbolic structure as a hypothesis.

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
  `TauCeti.IsAspherical`, `TauCeti.Diffeotopy`, `TauCeti.LensSpace`.
- Foliations: `TauCeti.Foliation`, `TauCeti.Foliation.Taut`, `TauCeti.Foliation.eulerClass`,
  `TauCeti.Foliation.IsEulerClass`, `TauCeti.EulerClassBounded`,
  `TauCeti.ThurstonEulerClassInequality`.
- Graphs and plumbing: `TauCeti.SerreGraph`, `TauCeti.PlumbingGraph`,
  `TauCeti.PlumbingGraph.intersectionForm`, `TauCeti.PlumbingGraph.blowUpVertex`,
  `TauCeti.e8Plumbing`.
- Algebraic groups: `TauCeti.ComoduleAlgebra` (through SurfaceGroupCharacterVarieties),
  `TauCeti.SpecialLinear.conjugationMap` (the isogeny `SL₂ → PGL₂` behind the `PSL₂` quotient of
  §2.3).

### From TauCetiRoadmap.GeometricTopology

Layers 1.1, 1.3, 1.5, 1.7, 1.7.2 (collars, gluing, handles, tubular neighbourhoods, surfaces and
their mapping classes); 4.1, 4.4, 4.4.8, 4.10 (knot groups, two-bridge presentations, rational
tangles); 5.1–5.4, 5.4.1, 5.4.2 (exteriors, Dehn filling, the integral surface minimum, the
cellular complex of lens spaces and the statements of the cyclic surgery and lens space theorems);
6.1, 6.3 (concordance, mutation); 7.1–7.4 (hyperbolic structures, Mostow and Mostow–Prasad rigidity,
the thick–thin decomposition, cusp lattices and shapes, the statement of hyperbolic Dehn surgery,
the Weeks manifold); 8.1–8.5.2 (Dehn's lemma, the loop theorem, prime decomposition, incompressible
surfaces and hierarchies, Waldhausen's theorem, Seifert fibred spaces, the statements of the JSJ
theorems); 10.1–10.3 (foliations, tautness, the statement of Thurston's inequality); 11.2 (Moise's
theorems and the comparison of homeomorphisms and diffeomorphisms).

### From TauCetiRoadmap.SurfaceGroupCharacterVarieties

§4.1 (the representation scheme `Hom(Γ, G)` of a finitely generated group, its functoriality and
conjugation coaction); §7.2 (the affine quotient `Hom(Γ, G)//G`, its universal property, the
bijection between its points over an algebraically closed field and the closed orbits, and the
complex comparison with the character variety); §7.3 (functoriality under surjections).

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

C1 (Stiefel–Whitney classes, Stiefel's parallelizability of orientable `3`-manifolds); C2 (Thom
classes and Euler classes of oriented plane bundles).

### From TauCetiRoadmap.AlgebraicTopology

§6.4 (Poincaré–Lefschetz duality, with local coefficients for Layer 3.3).

### From TauCetiRoadmap.DifferentialGeometry and SmoothBundlesConnections

DifferentialGeometry Layer 5 (flat bundles, transversality); SmoothBundlesConnections B2.1
(associated bundles).

### From TauCetiRoadmap.FourManifolds

§1.4 (framed-link handlebodies and Kirby moves); §1.6 (the `E₈` plumbing).

### From the GraphManifolds roadmap (open PR 3772)

§5.1 (Neumann plumbing graphs and the embedding of `TauCeti.PlumbingGraph`); §5.2 (the plumbed
manifold `M(Γ)`, Convention 9); §5.3 (the intersection matrix); §5.4 (star-shaped plumbings and
Seifert manifolds); §5.6 (the moves); §3.2 (cable spaces, for Layers 8.2 and 9.1).

### From the EquivariantKhovanovHomology roadmap (open PR 3774)

§7.4 (Rasmussen's invariant and its slice-genus bound); §7.5 (positive knots).

### From the SchurWeyl extension, Layer 10 (open PR 3794)

§10.6 (traces of words generate the invariants of matrix tuples under simultaneous conjugation,
and the character varieties of free groups); §10.7 (rank two, the Fricke presentation), for
Layer 2.1.

### From the CerfTheory roadmap (open PR 3782)

Cerf's theorem `π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` (Tau Ceti `TauCeti.CerfTheorem`), for the comparison of
isotopy classes of homeomorphisms and diffeomorphisms in Layer 8.3.

### From the TanglesLongKnotsAndSatellites roadmap (open PR 3779)

§6.1 (the double twist knots `J(k, l)` as knots in `S³`, their two-bridge form with `p = |kl − 1|`
and the torus knots `J(±1, l)`), §6.2 (the identification of their groups with the Hoste–Shanahan
presentations), §6.3 (the Alexander polynomial of `J(2m, 2n)` and fibredness), for §7.3; §6.4
(Riley's normal form, Riley's criterion, the integrality of the Riley polynomial and its Chebyshev
recursion), for §§7.1–7.2.

### From the SurfaceGroupCharacterVarieties extension, Layer 0 (open PR 3797)

§0.1 (Cayley–Hamilton and the basic trace identities), §0.3 (the three-generator Fricke relation)
and §0.4 (powers and Chebyshev polynomials), for §2.1; §0.7 (the double-twist identities), for the
coordinate-free curve of `J(4, 2n)` in §7.2.

### From TauCetiRoadmap.TangentialBordism

Named in *Scope and ownership* as the owner of transversality and the Pontryagin–Thom construction;
nothing of it is consumed here.

## References

- M. Boileau, J. Porti, *Geometrization of 3-orbifolds of cyclic type*, Astérisque 272 (2001),
  Appendix B.
- S. Boyer, X. Zhang, *On Culler–Shalen seminorms and Dehn filling*, Ann. of Math. 148 (1998),
  737–801.
- R. Benedetti, C. Petronio, *Lectures on Hyperbolic Geometry*, Springer (1992), Chapter E.
- D. Calegari, *Real places and torus bundles*, Geom. Dedicata 118 (2006), 209–227.
- R. D. Canary, D. B. A. Epstein, P. Green, *Notes on notes of Thurston*, in *Analytical and
  Geometric Aspects of Hyperbolic Space*, LMS Lecture Note Ser. 111 (1987).
- D. Cooper, M. Culler, H. Gillet, D. D. Long, P. B. Shalen, *Plane curves associated to character
  varieties of 3-manifolds*, Invent. Math. 118 (1994), 47–84.
- M. Artin, *On Azumaya algebras and finite dimensional representations of rings*, J. Algebra 11
  (1969), 532–563, §12.
- G. Chenevier, *The p-adic analytic space of pseudocharacters of a profinite group and
  pseudorepresentations over arbitrary rings*, in *Automorphic Forms and Galois Representations*,
  Vol. 1, LMS Lecture Note Ser. 414 (2014), 221–285; arXiv:0809.0415.
- M. Culler, *Lifting representations to covering groups*, Adv. Math. 59 (1986), 64–70.
- M. Culler, C. McA. Gordon, J. Luecke, P. B. Shalen, *Dehn surgery on knots*, Ann. of Math. 125
  (1987), 237–300.
- M. Culler, P. B. Shalen, *Varieties of group representations and splittings of 3-manifolds*, Ann.
  of Math. 117 (1983), 109–146.
- D. Gabai, *Foliations and the topology of 3-manifolds III*, J. Differential Geom. 26 (1987),
  479–536.
- S. Garoufalidis, D. Zagier, *Hyperbolic 3-manifolds, the Bloch group, and the work of Walter
  Neumann*, arXiv:2304.12545.
- W. M. Goldman, *Geometric Structures on Manifolds*, Graduate Studies in Math. 227, AMS (2022).
- R. E. Gompf, A. I. Stipsicz, *4-Manifolds and Kirby Calculus*, Graduate Studies in Math. 20, AMS
  (1999).
- C. McA. Gordon, *Combinatorial methods in Dehn surgery*, in *Lectures at Knots '96*, World
  Scientific (1997).
- C. McA. Gordon, J. Luecke, *Knots are determined by their complements*, J. Amer. Math. Soc. 2
  (1989), 371–415.
- A. Hatcher, *Notes on Basic 3-Manifold Topology*, Chapter 1.
- A. Hatcher, W. Thurston, *Incompressible surfaces in 2-bridge knot complements*, Invent. Math. 79
  (1985), 225–246.
- C. D. Hodgson, *Degeneration and regeneration of geometric structures on three-manifolds*, PhD
  thesis, Princeton (1986).
- C. D. Hodgson, S. P. Kerckhoff, *Rigidity of hyperbolic cone-manifolds and hyperbolic Dehn
  surgery*, J. Differential Geom. 48 (1998), 1–59.
- C. Hodgson, H. Masai, *On the number of hyperbolic 3-manifolds of a given volume*,
  arXiv:1203.6551.
- J. Hoste, P. D. Shanahan, *A formula for the A-polynomial of twist knots*, J. Knot Theory
  Ramifications 13 (2004), 193–209.
- M. Kapovich, *Hyperbolic Manifolds and Discrete Groups*, Birkhäuser (2001), Chapter 8.
- M. L. Macasieb, K. L. Petersen, R. M. van Luijk, *On character varieties of two-bridge knot
  groups*, Proc. London Math. Soc. (3) 103 (2011), 473–507; arXiv:0902.2195.
- J. Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966), 358–426.
- D. Mumford, *Algebraic Geometry I: Complex Projective Varieties*, Springer (1976).
- W. D. Neumann, *A calculus for plumbing applied to the topology of complex surface singularities
  and degenerating complex curves*, Trans. Amer. Math. Soc. 268 (1981), 299–344.
- W. D. Neumann, D. Zagier, *Volumes of hyperbolic three-manifolds*, Topology 24 (1985), 307–332.
- L. Piccirillo, *Shake genus and slice genus*, Geom. Topol. 23 (2019), 2665–2684.
- L. Piccirillo, *The Conway knot is not slice*, Ann. of Math. 191 (2020), 581–591.
- J. Porti, *Torsion de Reidemeister pour les variétés hyperboliques*, Mem. Amer. Math. Soc. 128
  (1997), no. 612.
- C. Procesi, *The invariant theory of `n × n` matrices*, Adv. Math. 19 (1976), 306–381.
- C. Procesi, *A formal inverse to the Cayley–Hamilton theorem*, J. Algebra 107 (1987), 63–74.
- J. S. Purcell, *Hyperbolic Knot Theory*, Graduate Studies in Math. 209, AMS (2020).
- K. Reidemeister, *Homotopieringe und Linsenräume*, Abh. Math. Sem. Univ. Hamburg 11 (1935),
  102–109.
- R. Riley, *Nonabelian representations of 2-bridge knot groups*, Quart. J. Math. Oxford (2) 35
  (1984), 191–208.
- R. Riley, *Holomorphically parameterized families of subgroups of SL(2, C)*, Mathematika 32
  (1985), 248–264.
- J.-P. Serre, *Trees*, Springer (1980), Chapter II.1.
- P. B. Shalen, *Representations of 3-manifold groups*, in *Handbook of Geometric Topology*,
  North-Holland (2002), 955–1044.
- R. Taylor, *Galois representations associated to Siegel modular forms of low weight*, Duke
  Math. J. 63 (1991), 281–332.
- W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes (1979).
- W. P. Thurston, *Three-Dimensional Geometry and Topology*, Vol. 1, Princeton (1997).
- W. P. Thurston, *A norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), no. 339.
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968),
  56–88.
- L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., Springer (1997).
- M. Yazdi, *On Thurston's Euler class one conjecture*, Acta Math. 225 (2020), 313–368.
