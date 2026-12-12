# Roadmap: torus surgery on smooth four-manifolds

**Summary.** Let `X` be a smooth four-manifold and `T ⊂ X` an embedded torus with trivial normal
bundle, together with a framing: a diffeomorphism `Φ` from `D² × T²` onto a closed tubular
neighbourhood of `T`. *Torus surgery* (Gompf–Stipsicz's logarithmic transform) removes the open
tube `Φ(int D² × T²)` and glues `D² × T²` back by a diffeomorphism `g` of the boundary three-torus
`∂D² × T² = T³`. This roadmap builds the construction, proves that the result depends on `g` only
through the image `g_*[∂D²] = p·μ + q·α + r·β ∈ H₁(T³; ℤ) ≅ ℤ³` of the meridian, up to sign, when
`g` is diffeotopic to a linear map, and computes how the construction changes the fundamental
group, the homology, the Euler characteristic and the signature. The headline theorems are:

- **Dependence on the slope.** For linear gluings `L_A`, `A ∈ GL₃(ℤ)`, the diffeomorphism type of
  the result depends only on the primitive vector `A e₀` up to sign (its *slope*); every slope
  occurs, already for `A ∈ SL₃(ℤ)`; the slope of the meridian returns `X`. Gluings diffeotopic to
  each other give diffeomorphic results.
- **Van Kampen.** For connected `X`, `π₁(X_A) ≅ π₁(X ∖ T)/⟨⟨γ_A⟩⟩`, where `γ_A` is the curve on
  the boundary of the tube in the class `A e₀`; abelianizing, `H₁(X_A) ≅ H₁(X ∖ T)/⟨[γ_A]⟩`.
- **Euler characteristic and signature.** For closed `X`, `χ(X_A) = χ(X)`; for closed oriented
  `X` and `det A = 1`, `X_A` is oriented compatibly and `σ(X_A) = σ(X)`, by Novikov additivity
  along `T³`, which is proved here in every dimension `4k`.
- **Caps and corners.** If a compact four-manifold `W` has boundary components identified with
  `T³`, capping them with copies of `D² × T²` by linear maps gives a closed manifold depending
  only on the meridian images; a boundary component assembled from a cyclic chain of faces
  `T² × [0, 1]` of a manifold with corners, joined by matrices `A₀, …, A_{k−1} ∈ GL₂(ℤ)`, is the
  mapping torus of the return map `A_{k−1} ⋯ A₀`, hence a three-torus exactly when the return map is
  the identity, and is then capped.
- **Families.** Surgery on `S¹ × K ⊂ S¹ × M³` by a gluing that is the identity on the `S¹` factor
  is `S¹ ×` (Dehn surgery on `K`); Fintushel–Stern knot surgery `X_K`, which replaces the tube by
  `S¹ × E(K)`, preserves integral homology, `χ` and `σ`, gives back `X` for the unknot, and is
  simply connected when `X ∖ T` is; Luttinger surgery is the slope `μ + kγ` in a supplied framing.

The construction is an open gluing, in the style of Tau Ceti's connected sum: the core torus is
removed and a fresh copy of `ℂ × T²` is attached to the punctured tube by the cone of `g`, so no
boundary appears and the smooth structure is unique by Tau Ceti's open-gluing theorems. The
boundary-gluing description, with exteriors as compact manifolds with boundary and with corners,
is a comparison theorem.

This roadmap builds on **GeometricTopology** Layer 1 (collars, gluing along boundaries,
tubular neighbourhoods, torus mapping classes), whose Tau Ceti pins supply the open-gluing atlas,
the solid-torus Dehn filling carrier and the van Kampen and Euler-characteristic formulas;
on the **SurfaceBundlesAndMappingClassGroupsOfSpheres** roadmap for linear
representatives of torus diffeomorphisms and torus bundles over the circle; on the
**GraphsOfSpaces** roadmap for the fundamental group of a manifold glued along
bicollared pieces; on the **SurfacesInFourManifolds** roadmap for normal Euler
numbers and framings of embedded tori; on the **GeometricTopologyPartII** roadmap
for the theorem that every diffeomorphism of `T³` is diffeotopic to a linear one; and on
**FourManifolds** for the intersection form and signature of closed oriented four-manifolds. It
feeds four-manifold constructions that cut along tori and reglue, such as products of the circle
with Seifert-fibred or graph-manifold pieces (the three-dimensional pieces being the
**GraphManifolds** roadmap's).

Layer 0 fixes the tori, the cap and the integral linear maps. Layer 1 builds the regluing of a
manifold along a framed codimension-two submanifold `Φ : ℂ × F → X` by a homeomorphism of
`S¹ × F`, its topology and its smooth structure. Layer 2 specializes to `F = T²` and proves the
dependence on the slope, the inverse surgery and the behaviour under reframing and isotopy.
Layer 3 gives the boundary-gluing description: exteriors, generalized torus surgery along any
piece with three-torus boundary, caps on several boundary components, manifolds with corners,
torus strips and circuits. Layer 4 computes `π₁`, homology, `χ` and `σ`. Layer 5 treats the
standard families and examples.

## Conventions

- **Manifolds.** As in GeometricTopology's Conventions: a manifold is a type with
  `TopologicalSpace`, `ChartedSpace H` and `IsManifold I n` instances, real and
  finite-dimensional; Hausdorffness, second countability, compactness and connectedness are
  explicit hypotheses. "Smooth" means `C^∞` (`n = ∞`); constructions are stated for every
  `n ≥ 1` where the proof is uniform in `n`. Diffeomorphisms are Mathlib's `Diffeomorph`;
  diffeotopies are Tau Ceti's `TauCeti.Diffeotopy`.
- **Circles and tori.** The circle in angle form is Mathlib's `UnitAddCircle = ℝ/ℤ` with Tau
  Ceti's analytic structure `AddCircle.instChartedSpace`; `e(θ) = AddCircle.toCircle θ ∈ Circle ⊂ ℂ`
  is `exp(2πiθ)`. `T² = UnitAddCircle × UnitAddCircle`, matching
  SurfaceBundlesAndMappingClassGroupsOfSpheres (*Conventions*, "The torus"), with
  standard circles `α = (ℝ/ℤ) × {0}` and `β = {0} × (ℝ/ℤ)`. `T³ = UnitAddCircle × T²`, with
  coordinates `(θ, y₁, y₂)`; coordinate `0` is the **meridian** coordinate. `torus3EquivPi`
  identifies `T³` with `Fin 3 → UnitAddCircle`, the carrier of Tau Ceti's
  `TauCeti.torusFirstHomologyEquiv`, so `H₁(T³; ℤ) = ℤ³` with basis `e₀ = μ`, `e₁ = α`, `e₂ = β`,
  the classes of the three coordinate circles oriented by increasing coordinate.
- **Integral matrices.** `A ∈ Matrix (Fin 3) (Fin 3) ℤ` acts on `T³` by `L_A = torus3Map A`,
  `x ↦ A x` on `(ℝ/ℤ)³` through Tau Ceti's `Matrix.smulVecHom A UnitAddCircle`; it acts on
  `H₁(T³) = ℤ³` by `A` on column vectors, columns the images, and `L_{AB} = L_A ∘ L_B`. For
  `A ∈ GL₃(ℤ)` (Mathlib's `Matrix.GeneralLinearGroup`), `L_A` is the analytic diffeomorphism
  `torus3Diffeomorph A`. For `T²` the convention is that of
  SurfaceBundlesAndMappingClassGroupsOfSpheres, `L_A`, `A ∈ GL₂(ℤ)`.
- **The cap.** The open cap is `ℂ × T²` with the product model `𝓘(ℝ, ℂ).prod (𝓘(ℝ).prod 𝓘(ℝ))`
  (`capModel`); its *core* is `{0} × T²`. The closed cap is `D² × T²`, `D² =
  Metric.closedBall (0 : ℂ) 1` with Tau Ceti's half-space charts
  (`TauCeti.instIsManifoldClosedBallComplex`). Polar coordinates identify `ℂˣ × T²` with
  `(0, ∞) × T³` by `(r e(θ), y) ↔ (r, (θ, y))`; the boundary `∂D² × T²` is `{1} × T³`, and the
  meridian of the cap is `t ↦ (e(t), 0)`, the class `e₀`.
- **Framed submanifolds.** A *framed codimension-two submanifold* of `X` with core `F` is an open
  embedding `Φ : ℂ × F → X` (`IsOpenEmbedding Φ`), which is a smooth local diffeomorphism in the
  smooth setting (`IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod I_F) I n Φ`); a *framed torus* is the case
  `F = T²`. The framing is data, as in `TauCeti.ConnectedSum` (coordinate balls) and Tau Ceti's
  solid-torus neighbourhoods. Reading `∂(Φ(D² × T²))` through `Φ` identifies it with `T³`; the
  classes `μ`, `α`, `β` on it are the Φ-meridian and the two Φ-push-offs of `α` and `β`.
- **The cone.** For a map `g : UnitAddCircle × F → UnitAddCircle × F`, its *cone* on `ℂˣ × F` is
  `(r e(θ), y) ↦ (r e(θ'), y')` with `(θ', y') = g(θ, y)`. It is a homeomorphism, or a `C^n`
  diffeomorphism, of `ℂˣ × F` when `g` is one, and does not in general extend over `{0} × F`.
- **Direction of the gluing.** The gluing `g` maps the boundary of the *new* cap to the boundary of
  the exterior, both read in polar coordinates (the exterior through `Φ`), as in Tau Ceti's
  `TauCeti.DehnFilling` (`exteriorEmbedding (exteriorBoundaryInclusion (gluing q)) =
  solidTorusEmbedding (boundaryInclusion q)`). So the meridian of the new cap goes to
  `g_*(e₀)`, which for `g = L_A` is the first column `A e₀` of `A`.
- **Slopes.** A *surgery slope* is an element of Tau Ceti's `TauCeti.Slope (Fin 3 → ℤ)`, a
  primitive vector (`TauCeti.IsPrimitive`) of `ℤ³` up to sign; `surgerySlope A = ±A e₀`. In the
  basis `(μ, α, β)` the slope `±(p, q, r)` is written `p μ + q α + r β`; `|p|` is its
  *multiplicity*. The slope of the identity, `μ`, is the *trivial slope*.
- **Orientations.** `ℂ` carries its complex orientation, `T²` the product orientation, `ℂ × T²`
  and `D² × T²` the product orientation, and boundaries the outward-normal-first orientation of
  DifferentialGeometry 5.1, so that `∂(D² × T²) = T³` with the orientation of `(θ, y₁, y₂)`. A
  framing `Φ` of a torus in an oriented `X` is *oriented* when it preserves orientation. For
  oriented `X` and oriented `Φ`, `X_A` carries an orientation agreeing with that of `X ∖ T` and
  with that of the new cap exactly when `det A = 1`.
- **Fundamental groups.** Mathlib's `FundamentalGroup`, with `p * q` traversing `q` first, as in
  SurfaceBundlesAndMappingClassGroupsOfSpheres. Base points on the punctured manifold
  are taken on the boundary of the unit tube, `Φ(1, 0)`, unless stated.
- **Euler characteristic and signature.** `χ` is Tau Ceti's `TauCeti.eulerChar` of a space of
  finite CW type (`TauCeti.FiniteCWType`); compact smooth manifolds have finite CW type by
  AlgebraicTopology 8.7. The signature of a closed oriented four-manifold is the
  signed signature (FourManifolds, *Conventions*) of the intersection form; the signature of a compact oriented `4k`-manifold,
  possibly with boundary, is defined in §4.4.

## Layer 0: tori, caps and linear maps

### 0.1 Linear maps of the three-torus

Define `torus3EquivPi`, `torus3Map A` for every integral matrix, and `torus3Homeomorph A`,
`torus3Diffeomorph A` for `A ∈ GL₃(ℤ)`. Prove:

- `torus3Map` is a monoid action of `Matrix (Fin 3) (Fin 3) ℤ` on `T³` by continuous group
  homomorphisms, `torus3Map 1 = id` and `torus3Map (A * B) = torus3Map A ∘ torus3Map B`; for
  `A ∈ GL₃(ℤ)` it is an analytic diffeomorphism with inverse `torus3Map A⁻¹`.
- Under `TauCeti.torusFirstHomologyEquiv` (through `torus3EquivPi`), `L_A` acts on `H₁(T³; ℤ)` by
  `A` (`TauCeti.torusFirstHomologyEquiv_homologyMap_smulVecHom`), and on `π₁(T³, 0) ≅ ℤ³`
  (`AddCircle.piFundamentalGroupMulEquivZero`) by `A`.
- `L_A` preserves the orientation of `T³` iff `det A = 1`.
- Every continuous self-map of `T³` is homotopic to a unique `torus3Map A`, namely for `A` the
  matrix of its action on `H₁`; for a homeomorphism `A ∈ GL₃(ℤ)`. Route: `T³` is a `K(ℤ³, 1)`,
  so homotopy classes of maps are conjugacy classes of homomorphisms `ℤ³ → ℤ³`, that is matrices
  (AlgebraicTopology 8.8, maps into an Eilenberg–MacLane space of type `K(π, 1)`).

*Needs:* Tau Ceti `Matrix.smulVecHom`, `TauCeti.torusFirstHomologyEquiv`,
`TauCeti.torusFirstHomologyEquiv_homologyMap_smulVecHom`, `AddCircle.piFundamentalGroupMulEquivZero`,
`AddCircle.instChartedSpace`, `AddCircle.instIsManifold`; Mathlib
`Matrix.GeneralLinearGroup`, `Matrix.SpecialLinearGroup`, `Diffeomorph`; AlgebraicTopology 8.8.

**Checks.**
- `torus3Map (Matrix.diagonal ![-1, 1, 1])` reverses orientation and sends `μ` to `−μ`;
  `torus3Map (Matrix.diagonal ![-1, -1, 1])` preserves orientation.
- `torus3Map (2 • 1)` is a continuous homomorphism of degree `8`, not a homeomorphism: it is the
  action of an integral matrix that is not in `GL₃(ℤ)`.

### 0.2 The meridian stabilizer and slopes

Define `meridianVec = e₀`, the subgroup `meridianStabilizer ≤ GL₃(ℤ)` of matrices `B` with
`B e₀ = ±e₀`, and `surgerySlope A = Slope.mk (A e₀) _`. Prove:

- `A e₀` is primitive for `A ∈ GL₃(ℤ)` (a common divisor of its entries divides `det A`).
- `surgerySlope A = surgerySlope A'` iff `A⁻¹ A' ∈ meridianStabilizer`.
- Every primitive vector of `ℤ³` is the first column of a matrix in `SL₃(ℤ)`; route: by Bézout
  and induction on the number of nonzero entries, elementary column operations in `SL₃(ℤ)` carry
  `e₀` to any primitive vector. So every slope is `surgerySlope A` for some `A ∈ SL₃(ℤ)`.
- `meridianStabilizer` consists of the matrices `[[ε, c₁, c₂], [0, d₁₁, d₁₂], [0, d₂₁, d₂₂]]`
  with `ε = ±1` and `D = (dᵢⱼ) ∈ GL₂(ℤ)`; it is generated by `diag(−1, 1, 1)`, the block matrices
  `1 ⊕ D`, and the shears `1 + c E₀ⱼ`, `j = 1, 2`.
- The multiplicity `|p|` of a slope `±(p, q, r)` is well defined, and `surgerySlope A` is trivial
  iff `A ∈ meridianStabilizer`.

*Needs:* §0.1; Tau Ceti `TauCeti.Slope`, `TauCeti.Slope.mk_eq_mk_iff`, `TauCeti.IsPrimitive`.

**Checks.**
- *Columns, not rows.* For `A = 1`, `surgerySlope A = μ`. The matrix
  `1 + 5E₀₁ = [[1, 5, 0], [0, 1, 0], [0, 0, 1]]` has first column `e₀`, hence slope `μ`, and lies
  in `meridianStabilizer`, but its first row is `(1, 5, 0)`; the matrix `1 + 5E₁₀` has first
  column `(1, 5, 0)`, slope `μ + 5α`, but first row `(1, 0, 0)`. A definition reading the slope
  off the first row would separate the first pair and identify the second.
- `(2, 3, 0)` is primitive and is the first column of `[[2, 1, 0], [3, 2, 0], [0, 0, 1]] ∈ SL₃(ℤ)`;
  `(2, 4, 0)` is not primitive and names no slope.
- `diag(−1, 1, 1) ∈ meridianStabilizer` has determinant `−1`, so `SL₃(ℤ)` already realizes every
  slope and orientation can always be arranged (§2.2).

### 0.3 Cones and their extension over the core

For a homeomorphism `h` of `UnitAddCircle × F`, define its cone `cone h` on `ℂˣ × F`
(*Conventions*). Say `h` *extends over the cap* when `cone h` extends to a homeomorphism
(respectively a `C^n` diffeomorphism) `ψ_h` of `ℂ × F`; the extension is unique, by density. Prove:

- `cone (h ∘ h') = cone h ∘ cone h'`, `cone id = id`, and `cone h` is a `C^n` diffeomorphism of
  `ℂˣ × F` when `h` is one, polar coordinates being analytic on `ℂˣ`.
- For `F = T²` and `B ∈ meridianStabilizer`, `L_B` extends over the cap by the explicit
  analytic diffeomorphism `ψ_B(z, y) = (z^{(ε)} · e(c₁y₁ + c₂y₂), L_D y)`, where `z^{(1)} = z`
  and `z^{(−1)} = z̄`. Conversely, for `B ∈ GL₃(ℤ)`, `L_B` extends over the cap (even as a
  continuous self-map of `ℂ × T²` extending `cone L_B` near the core) only if `B e₀ = ±e₀`:
  the meridian bounds the disc `D² × {0}` in the cap, so its image must be trivial in
  `H₁(ℂ × T²) = ℤ²`, the kernel of `H₁(T³) → H₁(ℂ × T²)` being `ℤ e₀`.
- For a general `F` and a `C^n` family `h_s` of diffeomorphisms with `h_0 = id` near `s = 0`, the
  map `(r e(θ), y) ↦ cone (h_{λ(r)})(r e(θ), y)`, for a smooth `λ : [0, ∞) → [0, 1]` equal to
  `0` near `0`, extends over the core as the identity near `{0} × F`; this is the
  interpolation used for diffeotopy invariance in §1.5.

*Needs:* §0.2; Mathlib `Complex.polarCoord`, `AddCircle.toCircle`, `Diffeomorph`.

**Checks.**
- The rotation `θ ↦ θ + 1/2` of the meridian coordinate is not of the form `L_A` but extends over
  the cap as `z ↦ −z`; a map need not be linear to extend.
- `L_{diag(1, 1, 1) + E₁₀}` (sending `e₀ ↦ e₀ + e₁`) does not extend: the meridian would go to
  `μ + α`, nontrivial in `H₁(ℂ × T²)`.

## Layer 1: regluing along a framed codimension-two submanifold

Throughout, `X` is a Hausdorff space (a manifold in §§1.3–1.6), `F` a compact Hausdorff space
(a compact boundaryless manifold in §§1.3–1.6), `Φ : ℂ × F → X` an open embedding, and `g` a
homeomorphism (diffeomorphism) of `UnitAddCircle × F`.

### 1.1 The construction

Define the punctured manifold `puncture Φ = X ∖ Φ({0} × F)`, open in `X` because `Φ({0} × F)` is
compact; the relation `Rel Φ g` identifying the cap point `(r e(θ), y)`, `r > 0`, with the point
`Φ(r e(θ'), y')`, `(θ', y') = g(θ, y)`, of `puncture Φ`; and the **regluing**
`Regluing Φ g = Quot (Rel Φ g)` of `puncture Φ ⊕ (ℂ × F)` with the quotient topology, with
`inl : puncture Φ → Regluing Φ g` and `inr : ℂ × F → Regluing Φ g`. Prove:

- `inl` and `inr` are open embeddings, their ranges cover the regluing, and
  `inl x = inr c` iff `Rel Φ g (inl x) (inr c)`; the quotient map is a local homeomorphism
  (compare `TauCeti.ConnectedSum.isLocalHomeomorph_mk`).
- `inr` maps the core `{0} × F` onto the complement of `range inl`; the overlap
  `range inl ∩ range inr` is `inr(ℂˣ × F) = inl(Φ(ℂˣ × F))`.
- **Hausdorff.** `Regluing Φ g` is Hausdorff. The only nontrivial pairs are a point
  `x ∈ X ∖ range Φ` and a core point `inr(0, y)`: a sequence of cap points tending to the core has
  partners `Φ(r_n e(θ'_n), y'_n)` with `r_n → 0`, which accumulate, by compactness of `F`, only on
  `Φ({0} × F)`, away from `x`.
- **Universal property.** A continuous map out of the regluing is determined by its composites
  with `inl` and `inr`, and pairs of continuous maps compatible with `Rel Φ g` descend.
- **Compactness and connectedness.** The regluing is compact when `X` is: it is the union of the
  images of the compact sets `X ∖ Φ(ball 0 1 × F)` and `closedBall 0 1 × F`. It is connected when
  `X` is a connected manifold (removing a closed submanifold of codimension two does not
  disconnect it, and every component of the cap meets the punctured tube), and second countable
  when `X` and `F` are.
- **Trivial regluing.** `Regluing Φ id ≃ₜ X` by `inl x ↦ x`, `inr c ↦ Φ c`
  (`Regluing.exists_homeomorph_of_id`).

*Needs:* Mathlib `Quot`, `IsOpenEmbedding`, `IsLocalHomeomorph`; the pattern of
`TauCeti.ConnectedSum` (*From Tau Ceti*).

**Checks.**
- *Cone direction.* With `F` a point, `X = ℂ` and `Φ = id`, `Regluing Φ g` for the rotation
  `g(θ) = θ + 1/2` is `ℂ` again, through `z ↦ −z` on the cap. Identifying `Φ(z)` with the cap
  point `z/|z|²` instead (the inversion of `TauCeti.ConnectedSum`) would give the Riemann
  sphere: the inversion is right for summing along balls and wrong for regluing.
- *Compactness of the core.* For `F = ℝ`, `X = ℂ × ℝ` and `Φ(z, y) = (z, arctan y)`, the core
  `{0} × (−π/2, π/2)` is not closed in `X`, `puncture Φ` is not open, and the regluing by the
  identity is not `X`: the bijection `inl x ↦ x`, `inr c ↦ Φ c` is continuous but not open at
  `(0, π/2)`. Compactness of `F` is a standing hypothesis.

### 1.2 Relation with Dehn filling

For `F = UnitAddCircle`, the restriction of `Φ` to `D² × S¹`, read through
`AddCircle.toCircle` in the second factor, is a solid-torus neighbourhood in Tau Ceti's sense
(`TauCeti.IsSolidTorusNeighborhood`) of the core knot. Prove that `Regluing Φ g` carries a Tau Ceti
`TauCeti.DehnFilling h s` structure with gluing the homeomorphism of `Circle × Circle` induced by
`g` and slope its filling slope (`TauCeti.IsSolidTorusNeighborhood.fillingSlope`): the exterior
`TauCeti.knotExterior` embeds through `inl` and `Φ` (the part `Φ(|z| ≥ 1)` going to the cap points
`|c| ≥ 1`), the closed solid torus embeds through `inr`, and the two images meet in
`{|c| = 1}`. Consequently every theorem about `TauCeti.DehnFilling` applies to regluings of knots
through this structure, which we call the Dehn filling of the regluing, and Tau Ceti's existence
theorem `TauCeti.IsSolidTorusNeighborhood.exists_dehnFilling` has the regluing as an explicit
witness.

*Needs:* §1.1; Tau Ceti `TauCeti.DehnFilling`, `TauCeti.IsSolidTorusNeighborhood`,
`TauCeti.knotExterior`, `TauCeti.SolidTorus`, `TauCeti.SolidTorus.boundaryInclusion`,
`TauCeti.IsSolidTorusNeighborhood.exteriorBoundaryInclusion`.

**Checks.**
- For the unknot in `S³` with its standard framing, the gluing exchanging the factors of `T²`
  gives `S¹ × S²` and the identity gives `S³`, matching
  `TauCeti.DehnFilling.nonempty_homeomorph_circle_prod_sphere_of_unknot_longitude` and the trivial
  filling `TauCeti.IsSolidTorusNeighborhood.meridianDehnFilling`.

### 1.3 The smooth structure

Let `X` be a `C^n` manifold over `I : ModelWithCorners ℝ E H` without boundary, `F` a compact
boundaryless `C^n` manifold over `I_F`, `Φ` an open embedding which is a `C^n` local
diffeomorphism from `ℂ × F` (model `𝓘(ℝ, ℂ).prod I_F`), and `g` a `C^n` diffeomorphism of
`UnitAddCircle × F` (model `𝓘(ℝ).prod I_F`). Define `Regluing.chartedSpace`: the charts of `X` on
`range inl`, and on `range inr` the charts of `X` transported by `Φ`, that is the chart at
`inr c` is `chartAt H (Φ c) ∘ Φ ∘ inr⁻¹`. Prove:

- **Manifold.** With this atlas, built by `TauCeti.chartedSpaceOfIsOpenEmbedding`, the regluing is
  a `C^n` manifold (`TauCeti.isManifold_chartedSpaceOfIsOpenEmbedding`): the transition between
  the two pieces is `Φ ∘ cone g ∘ Φ⁻¹` on `Φ(ℂˣ × F)`, `C^n` by §0.3. The map `inl` is a `C^n`
  local diffeomorphism from the open submanifold `puncture Φ` of `X`, and `inr` one from
  `ℂ × F`.
- **Uniqueness.** Any `C^n` manifold structure on the regluing for which `inl` and `inr` are
  local diffeomorphisms has the same maximal atlas
  (`TauCeti.maximalAtlas_chartedSpaceOfIsOpenEmbedding_eq`), and a bijection from the regluing
  to a `C^n` manifold whose composites with `inl` and `inr` are local diffeomorphisms is a
  diffeomorphism (`IsLocalDiffeomorph.diffeomorphOfBijective`). This is the recognition
  principle used for every diffeomorphism below.
- The regluing is `T2`, of the same dimension as `X`, and second countable when `X` is; for `X`
  compact it is closed.

*Needs:* §§1.1, 0.3; Tau Ceti `TauCeti.chartedSpaceOfIsOpenEmbedding`,
`TauCeti.isManifold_chartedSpaceOfIsOpenEmbedding`,
`TauCeti.maximalAtlas_chartedSpaceOfIsOpenEmbedding_eq`,
`TauCeti.isLocalDiffeomorph_iff_chartedSpaceOfIsOpenEmbedding`,
`IsLocalDiffeomorph.diffeomorphOfBijective`.

### 1.4 Naturality, products and composition

Prove, in the smooth setting of §1.3 (and verbatim with homeomorphisms in the topological one):

- **Ambient diffeomorphisms.** For a diffeomorphism `θ : X ≃ X'`,
  `Regluing (θ ∘ Φ) g ≃ Regluing Φ g`, the identity on caps.
- **Cap automorphisms.** If `h` extends over the cap (§0.3), then
  `Regluing Φ (g ∘ h) ≃ Regluing Φ g` by `ψ_h` on the cap and the identity on `puncture Φ`.
- **Reframing.** `Regluing (Φ ∘ ψ_h) g = Regluing Φ (h ∘ g)`, literally, the relations agreeing
  after identifying `puncture (Φ ∘ ψ_h)` with `puncture Φ`.
- **Products.** For a manifold `P` set `Φ_P(z, (p, y)) = (p, Φ(z, y))` and
  `g_P(θ, (p, y)) = (θ', (p, y'))` with `(θ', y') = g(θ, y)`. Then
  `Regluing Φ_P g_P ≃ P × Regluing Φ g`, for `P` compact (so that the core `P × F` is compact);
  the underlying homeomorphism is `Regluing.nonempty_homeomorph_prod`.
- **Inverse regluing.** The cap of `Y = Regluing Φ g` is a framed codimension-two submanifold
  `Φ' = inr` of `Y`, and `Regluing Φ' g⁻¹ ≃ X`. More generally
  `Regluing Φ' h ≃ Regluing Φ (g ∘ h)`: regluing twice along the same core composes the gluings.
- **Disjoint cores.** For framed submanifolds `Φ₁`, `Φ₂` with disjoint closed tubes
  `Φ₁(closedBall 0 1 × F₁)`, `Φ₂(closedBall 0 1 × F₂)`, the restriction of `Φ₂` gives a framed
  submanifold of `Regluing Φ₁ g₁` (after shrinking radially to the unit tubes, which does not
  change the result up to diffeomorphism, by §1.5), and regluing along both in either order gives
  diffeomorphic manifolds; define `Regluing` along a finite family of framed submanifolds with
  pairwise disjoint closed unit tubes.

*Needs:* §§1.3, 0.3.

### 1.5 Diffeotopy and shrinking invariance

Prove:

- **Diffeotopy.** If `g⁻¹ ∘ g'` is the end of a `C^n` diffeotopy `Ψ` of `UnitAddCircle × F`
  (`TauCeti.Diffeotopy`), then `Regluing Φ g ≃ Regluing Φ g'`
  (`Regluing.nonempty_diffeomorph_of_diffeotopy`). Route: the cap diffeomorphism interpolating,
  by §0.3's last item, between the identity near the core and `cone (g'⁻¹ ∘ g)` for `|c| ≥ 1`,
  together with the identity of `puncture Φ` outside `Φ(ball 0 1 × F)`.
- **Radial rescaling.** For a smooth increasing diffeomorphism `ρ` of `[0, ∞)` with `ρ(r) = r` near
  `0`, the framed submanifold `Φ ∘ (ρ-rescaling)` gives a regluing diffeomorphic to that of `Φ`
  by the identity outside `Φ(ℂ × F)`. Hence the regluing depends only on the germ of `Φ` along
  `{0} × F`, up to diffeomorphism.
- **Isotopic framings.** If `Φ₀` and `Φ₁` are the ends of a smooth isotopy of framed
  submanifolds, then, after restricting to compact tubes and applying isotopy extension
  (GeometricTopology 3.3, `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`), an ambient
  diffeomorphism carries one to the other near the core, and the regluings are diffeomorphic.

*Needs:* §§1.3, 1.4, 0.3; Tau Ceti `TauCeti.Diffeotopy`, `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`;
GeometricTopology 3.3.

**Checks.**
- For `F = T²` and the translation `g(θ, y) = (θ, y + (1/2, 0))`, isotopic to the identity by
  translations, the regluing is `X`; the translation is not linear, so §1.5 is needed beyond the
  linear statements of Layer 2.

### 1.6 Framed tori from embedded tori

For a smooth embedding `f : T² → X` into a four-manifold `X` (Hausdorff, second countable,
boundaryless), a trivialization of its normal bundle (`TauCeti.SmoothEmbedding.NormalSpace f`,
GeometricTopology 1.5) determines, through Tau Ceti's tubular neighbourhood theorem
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`, a framed torus `Φ` with
`Φ(0, y) = f(y)`, unique up to the radial rescaling and isotopy of §1.5. The normal bundle of an
oriented embedded torus in an oriented four-manifold is trivial iff its normal Euler number,
equivalently its self-intersection `[T]·[T]`, vanishes, and the framings of a fixed
trivializable normal bundle form a torsor under `[T², S¹] ≅ H¹(T²; ℤ) ≅ ℤ²`; these statements are
the SurfacesInFourManifolds roadmap's (§2.4 for framings as data, their torsor
structure and their existence exactly when the normal Euler number vanishes, §§3.1 and 3.3 for the
normal Euler number and its equality with the self-intersection). A change of
framing by the class `(c₁, c₂) ∈ ℤ²` is the reframing `Φ ∘ ψ_B` with `B = 1 + c₁E₀₁ + c₂E₀₂`, and
it acts on slopes by `B`, computed in §2.3.

*Needs:* §1.4; Tau Ceti `TauCeti.SmoothEmbedding`, `TauCeti.SmoothEmbedding.NormalSpace`,
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`; GeometricTopology 1.5;
SurfacesInFourManifolds §§2.4, 3.1, 3.3 (framings, normal Euler number).

## Layer 2: torus surgery and its dependence on the slope

Throughout, `X` is a boundaryless smooth four-manifold, Hausdorff and second countable, and
`Φ : ℂ × T² → X` a smooth framed torus. For `A ∈ GL₃(ℤ)` define
`TorusSurgery Φ A = Regluing Φ (L_A)`, written `X_A`.

### 2.1 Dependence on the slope

Prove:

- **Slope theorem.** If `surgerySlope A = surgerySlope A'` then `X_A ≃ X_{A'}`
  (`TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq`; Gompf–Stipsicz, Section 8.3): `A' = A B` with
  `B ∈ meridianStabilizer` (§0.2), and `L_B` extends over the cap (§0.3), so §1.4's cap
  automorphism applies. Define `TorusSurgery Φ s` for a slope `s` as `X_A` for a chosen
  `A ∈ SL₃(ℤ)` with `surgerySlope A = s` (§0.2); the choice changes it only up to diffeomorphism.
- **Trivial slope.** `X_A ≃ X` when `surgerySlope A = μ`
  (`TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq_one`), by §1.1's trivial regluing.
- **Gluings diffeotopic to linear ones.** If a diffeomorphism `g` of `T³` is diffeotopic to `L_A`,
  then `Regluing Φ g ≃ X_A` (§1.5). Every diffeomorphism `g` of `T³` is diffeotopic to `L_A` for
  the matrix `A` of `g_*` on `H₁` (Waldhausen's theorem for the Haken manifold `T³`, proved in
  the GeometricTopologyPartII roadmap, §8.3), so every regluing by a diffeomorphism
  of `T³` is some `X_A`. The constructions are stated in linear form, as they are throughout the
  literature cited below, and §8.3 there is used only for this corollary.
- **Homotopy is enough for homotopy invariants.** For every homeomorphism `g` of `T³`,
  `Regluing Φ g` has the fundamental group, homology and Euler characteristic computed in Layer 4
  from the matrix `A` of `g_*` on `H₁` (§0.1), since these computations depend on `g` only up to
  homotopy.

*Needs:* §§0.1–0.3, 1.3–1.5; GeometricTopologyPartII §8.3 for the corollary on
arbitrary diffeomorphisms of `T³`.

**Checks.**
- `A = 1` and `A = [[−1, 0, 0], [0, 0, 1], [0, 1, 0]]` both have trivial slope; for the second
  `X_A ≃ X` by `ψ_A(z, (y₁, y₂)) = (z̄, (y₂, y₁))`.
- On `X = S¹ × S³` with `T = S¹ × U` (§5.1) the slopes `2μ + β` and `3μ + β` give fundamental
  groups `ℤ × ℤ/2` and `ℤ × ℤ/3`, while `β` and `μ` give `ℤ²` and `ℤ`: the slope is a whole
  primitive vector, and its `(q, r)` part alone does not determine the result.

### 2.2 Inverse surgery, composition and orientation

Prove, for `Y = X_A` with framed torus `Φ' = inr` (the *dual torus*, the new core):

- `TorusSurgery Φ' A⁻¹ ≃ X`, and `TorusSurgery Φ' B ≃ X_{AB}` (§1.4).
- The surgery on the dual torus that returns `X` has slope `±A⁻¹ e₀` in the dual framing.
- For oriented `X` and an oriented framing, `Y` has an orientation restricting to that of
  `puncture Φ` and to the product orientation of the cap iff `det A = 1`; since every slope is
  realized in `SL₃(ℤ)` (§0.2), every torus surgery on an oriented manifold is oriented
  (`TorusSurgery.orientable`). Express
  the orientation through Tau Ceti's `TauCeti.Manifold.Orientation` and `TauCeti.Orientable`.

*Needs:* §§1.4, 2.1; Tau Ceti `TauCeti.Manifold.Orientation`, `TauCeti.Orientable`.

### 2.3 Reframing and change of basis

Prove: for `B ∈ meridianStabilizer`, `TorusSurgery (Φ ∘ ψ_B) A ≃ TorusSurgery Φ (B A)`, so a
change of framing acts on slopes by `s ↦ B s`. In particular:

- reparametrizing the core by `L_D`, `D ∈ GL₂(ℤ)`, acts by `1 ⊕ D`;
- changing the normal framing by `(c₁, c₂) ∈ H¹(T²; ℤ)` acts by the shear `1 + c₁E₀₁ + c₂E₀₂`,
  sending `p μ + q α + r β` to `(p + c₁q + c₂r) μ + q α + r β`;
- reversing the orientation of the normal disc acts by `diag(−1, 1, 1)`.

Hence the multiplicity `|p|` of a slope can change with the normal framing, while the class
`±(q, r) ∈ ℤ²` of the slope in `H₁(T)`, and whether the slope is `μ`, do not.

*Needs:* §§1.4, 2.1.

**Checks.**
- The shear `1 + E₀₁` sends `α` to `μ + α`: the surgery called "slope `α`" in one framing is
  "slope `μ + α`" in the other, so a framing is part of the data of a surgery coefficient.

### 2.4 Luttinger and logarithmic coefficients

Define, for a framed torus `Φ`, a primitive class `γ = (q, r) ∈ ℤ² = H₁(T²)` and `k ∈ ℤ`, the
*Luttinger surgery* `(Φ, γ, 1/k)` as the torus surgery of slope `μ + k(q α + r β)`, and the
*logarithmic transform of multiplicity `p`* along `γ` as the slope `p μ + q α + r β`, `p ≥ 1`.
Prove that `(Φ, γ, 1/k)` with `k = 0` is trivial, that `(Φ, γ, 1/k)` and `(Φ, −γ, −1/k)` coincide,
and that `(Φ, γ, 1/k)` followed by `(Φ', γ, 1/l)` on the dual torus is `(Φ, γ, 1/(k + l))`, by
§2.2 and the matrix identity `S_k S_l = S_{k+l}` for `S_k = 1 + k(q E₁₀ + r E₂₀)`, the matrix
in `SL₃(ℤ)` sending `e₀ ↦ e₀ + k(q e₁ + r e₂)` and fixing `e₁`, `e₂`.

In Luttinger's setting `T` is a Lagrangian torus in a symplectic four-manifold and `Φ` is the
Lagrangian framing (Auroux–Donaldson–Katzarkov, §2.1, the definition of `X(T, γ, k)` and the
paragraphs following it, which describe the surgery as the gluing sending `[μ]` to `[μ] + k[γ]` and
acting trivially on `H₁(T)`); that the result carries a symplectic form is Luttinger's theorem
(the proposition of Auroux–Donaldson–Katzarkov, §2.1) and is not
part of this roadmap (no roadmap here owns Weinstein's Lagrangian neighbourhood theorem). The
definition above is the topological content and takes the framing as input.

*Needs:* §§2.1–2.3.

**Checks.**
- `S_k S_l = S_{k+l}` requires `q E₁₀ + r E₂₀` to square to zero: `(qE₁₀ + rE₂₀)² = 0` because
  each `Eᵢ₀ Eⱼ₀ = 0` for `i, j ≠ 0` (by evaluation).

## Layer 3: exteriors, boundary gluing, caps and corners

### 3.1 The exterior as a manifold with boundary

For a framed torus `Φ`, the *exterior* `X₀ = X ∖ Φ(ball 0 1 × T²)` is a closed subset. Prove that
it is a `C^∞` manifold with boundary over `𝓡∂ 4`, with interior charts from `X` and boundary charts
from `Φ` in polar coordinates `(r, θ, y)`, `1 ≤ r < 2`, exactly as GeometricTopology 1.2 does for
complements of balls; its boundary is `Φ({|z| = 1} × T²) ≅ T³` (`Φ` read in polar coordinates),
`Φ` supplies a canonical collar, and the exterior is compact when `X` is. The closed cap
`D² × T²` is a compact manifold with boundary `T³` (Tau Ceti `TauCeti.instIsManifoldClosedBallComplex`
and Mathlib products), with the radial collar. The inclusion `X₀ → puncture Φ` is a homotopy
equivalence: `X₀` is a strong deformation retract of `puncture Φ`, by the homotopy that pushes
`Φ((closedBall 0 1 ∖ {0}) × T²)` radially onto `Φ({|z| = 1} × T²)`,
`Φ(z, y) ↦ Φ((1 − t) z + t z/|z|, y)`, and fixes `X₀`.

*Needs:* §1.1; GeometricTopology 1.1, 1.2; Tau Ceti `TauCeti.instIsManifoldClosedBallComplex`,
`TauCeti.boundaryChartedSpace`.

### 3.2 Comparison with boundary gluing

Prove that `TorusSurgery Φ A` is diffeomorphic to GeometricTopology 1.3's gluing
`X₀ ∪_{Φ ∘ L_A} (D² × T²)` along the boundaries with the collars of §3.1, by a diffeomorphism that
is the identity on `X₀ ∖ Φ(ball 0 2 × T²)` and on `closedBall 0 (1/2) × T²`. Route: the open
model and the collar model have the same underlying space after radial rescaling, and both
pieces are local diffeomorphisms, so §1.3's recognition applies. Consequently every result of
GeometricTopology 1.3 (independence of collars, invariance under diffeotopy of the gluing) applies
to torus surgery, and conversely.

*Needs:* §§1.3, 3.1; GeometricTopology 1.3.

### 3.3 Generalized torus surgery and caps

Let `W` be a compact smooth four-manifold with boundary, `∂W = ⊔ⱼ ∂ⱼW` with finitely many
components `∂₁W, …, ∂ₘW` each *framed* by a diffeomorphism `ζⱼ : T³ ≃ ∂ⱼW`, and let `Z` be a
compact smooth four-manifold with boundary framed by `η : T³ ≃ ∂Z`.

- **Generalized torus surgery.** For a framed torus `Φ` with exterior `X₀`, define
  `X₀ ∪_g Z = X₀ ∪_{Φ ∘ g ∘ η⁻¹} Z` (GeometricTopology 1.3) for a diffeomorphism `g` of `T³`.
  For `Z = D² × T²`, `η` the identity, this is `Regluing Φ g` (§3.2). Prove invariance under
  diffeotopy of `g` and under diffeomorphisms of `Z` restricting to `η ∘ L_B ∘ η⁻¹` on the
  boundary.
- **Capping.** For `A₁, …, Aₘ ∈ GL₃(ℤ)` define the capped manifold
  `cap(W; A₁, …, Aₘ) = W ∪_{ζ₁ ∘ L_{A₁}} (D² × T²) ∪ ⋯ ∪_{ζₘ ∘ L_{Aₘ}} (D² × T²)`, a closed
  smooth manifold. Prove that it depends up to diffeomorphism only on the slopes
  `surgerySlope Aⱼ`, the *boundary matrix* entering only through its first columns: by
  GeometricTopology 1.3's compatibility of gluing with diffeomorphisms of pairs, applied to `ψ_B`
  on each cap. Also: replacing `ζⱼ` by `ζⱼ ∘ L_C` replaces `Aⱼ` by `C⁻¹ Aⱼ`; reordering the
  components does not matter; capping commutes with gluing `W` to other pieces along other
  boundary components.
- **Caps and torus surgery.** If `W = X₀` is the exterior of a framed torus with `ζ = Φ` in polar
  coordinates, `cap(W; A) ≃ X_A`.

*Needs:* §§0.2, 0.3, 3.1, 3.2; GeometricTopology 1.3.

**Checks.**
- `W = T³ × [0, 1]` with both ends framed by the identity: `cap(W; 1, 1) = T² × S²`, with
  `π₁ = ℤ²`. Capping one end by `1` and the other by `[[0, 1, 0], [1, 0, 0], [0, 0, 1]]`
  (meridian to `α`) gives `S¹_β × (D² × S¹ ∪ S¹ × D²) = S¹ × S³`, with `π₁ = ℤ`; both have
  `χ = 0`, so `χ` does not see the slopes and `π₁` does.

### 3.4 Manifolds with corners and rounding

For manifolds with corners use Mathlib's `modelWithCornersEuclideanQuadrant` and the smooth face
structure of DifferentialGeometry 5.5b, with Tau Ceti's depth `ModelWithCorners.depth`. A
*torus corner* of a four-manifold with corners `W` is a smooth embedding
`κ : T² × [0, ε)² → W` onto a neighbourhood of a connected component of the depth-two stratum,
carrying `T² × {(0, 0)}` onto it and `T² × ([0, ε) × {0} ∪ {0} × [0, ε))` into `∂W`.

- **Rounding.** If every depth-two point of a compact `W` lies on a torus corner and there are no
  points of depth `≥ 3`, construct the rounded manifold with boundary `W^∘` on the same underlying
  space, replacing the charts of `T² × [0, ε)²` by `T² × ` (the polar rounding of the quadrant);
  prove independence of the rounding up to diffeomorphism fixed outside the corner
  neighbourhoods, and agreement with TangentialBordism §2.1's corner rounding for products
  `M × N` of manifolds with boundary.
- **Polygonal caps.** Let `P_k` be a compact convex polygon in `ℂ` with `k ≥ 3` sides, and for
  `k = 1, 2` the closed disc with `k` convex corner points on its boundary circle. Then
  `T² × P_k` is a manifold with corners with `k` torus corners, and `(T² × P)^∘ ≃ D² × T²` by radial projection, carrying the boundary
  `T² × ∂P` to `T³` with the circuit direction of `∂P` (counterclockwise) going to the meridian.
- **Face gluing along strips.** For faces `σ : T² × [0, 1] → ∂W₁` and `σ' : T² × [0, 1] → ∂W₂`
  (smooth embeddings onto unions of codimension-one faces whose ends are torus corners), and
  `D ∈ GL₂(ℤ)`, define the *strip gluing* `W₁ ∪_{σ, D, σ'} W₂`, identifying `σ(x, t)` with
  `σ'(L_D x, t)`, by GeometricTopology 1.3's face gluing; the result is a manifold with corners
  whose torus corners are those of `W₁` and `W₂` away from the strips, the ends of the strips
  becoming points of depth one after rounding. Also the self-gluing of two disjoint strips of one
  `W`. Prove that the strip gluing depends on `D` only (not on a diffeomorphism of `T²`
  diffeotopic to `L_D`), by SurfaceBundlesAndMappingClassGroupsOfSpheres §4.1 and the
  diffeotopy invariance of the face gluing.

*Needs:* §3.3; DifferentialGeometry 5.5b; GeometricTopology 1.3 (face gluing); TangentialBordism
§2.1 (corner rounding); SurfaceBundlesAndMappingClassGroupsOfSpheres §4.1; Tau Ceti
`ModelWithCorners.depth`, `ModelWithCorners.depth_prod_eq_two_iff`, `IsLocalDiffeomorphAt.depth_eq`.

**Checks.**
- `T² × [0, 1]²` has four torus corners and depth-two set `T² × {0, 1}²`
  (`ModelWithCorners.depth_prod_eq_two_iff`); it rounds to `D² × T²`.

### 3.5 Torus-strip circuits and their return maps

A *circuit* of length `k ≥ 1` in a compact four-manifold with corners `W` is a cyclic sequence of
strip faces `σᵢ : T² × [0, 1] → ∂W`, `i ∈ ℤ/k`, with matrices `Aᵢ ∈ GL₂(ℤ)`, such that
`σᵢ(x, 1) = σᵢ₊₁(L_{Aᵢ} x, 0)`, the images of `σᵢ` and `σⱼ` are disjoint for `j ∉ {i − 1, i, i + 1}`
and meet exactly in the corner torus `σᵢ(T² × {1})` for `j = i + 1` (for `k = 1` the single strip
meets itself in its two ends), and the union `C` of the images is a union of connected
components of `∂W` as a set. Define the **return map** `R = A_{k−1} ⋯ A₁ A₀ ∈ GL₂(ℤ)`. Prove:

- `C`, as the boundary component of the rounded manifold `W^∘` (§3.4), is diffeomorphic to Tau
  Ceti's smooth mapping torus `TauCeti.SmoothMappingTorus L_R` (with `[t + 1, x] = [t, L_R x]`),
  by `[t, x] ↦ σᵢ(L_{Bᵢ} x, kt − i)` for `t ∈ [i/k, (i + 1)/k]`, where `B₀ = 1` and
  `Bᵢ₊₁ = Aᵢ Bᵢ`.
- Hence `C ≃ T³` iff `R = 1` (SurfaceBundlesAndMappingClassGroupsOfSpheres §4.3:
  `H₁(M_R) ≅ ℤ ⊕ coker(R − 1)`, of rank three iff `R = 1`), and when `R = 1` the formula above
  defines a framing `ζ_C : T³ ≃ C`, `ζ_C(t, x) = [t, x]`, whose meridian coordinate runs once
  around the circuit.
- Changing `σ₀` by `σ₀ ∘ (L_P × id)` conjugates `R` to `P⁻¹ R P`; cyclically relabelling the
  circuit conjugates `R`; so the conjugacy class of `R` is an invariant of `C`, and `C` determines
  `R` up to conjugacy and inversion (SurfaceBundlesAndMappingClassGroupsOfSpheres
  §4.4).
- Strip gluings (§3.4) concatenate circuits: gluing a strip of a circuit of `W₁` to a strip of a
  circuit of `W₂` by `D` merges them into one circuit whose return map is the product of the two
  return maps with `D` and `D⁻¹` inserted at the junctions.
- **Capping a circuit.** For `R = 1` and `A ∈ GL₃(ℤ)` cap `C` by `ζ_C ∘ L_A` (§3.3). The cap with
  `A = 1` is the polygonal cap `T² × P_k` of §3.4 glued strip by strip.

*Needs:* §§3.3, 3.4; Tau Ceti `TauCeti.SmoothMappingTorus`, `TauCeti.SmoothMappingTorus.mk`;
SurfaceBundlesAndMappingClassGroupsOfSpheres §§4.1, 4.3, 4.4.

**Checks.**
- With `T(k) = [[k, 1], [−1, 0]]`, the circuits with matrices `(T(1), T(1), T(1))` and
  `(T(0), T(0))` have return maps `T(1)³ = −1` and `T(0)² = −1` (by evaluation), so they bound
  `M_{−1}`, with `H₁ = ℤ ⊕ (ℤ/2)²`, not `T³`; inserting one further strip with matrix `−1` makes
  the return map `1`.
- The return map is `A_{k−1} ⋯ A₀`, not `A₀ ⋯ A_{k−1}`: for `(A₀, A₁) = ([[1, 1], [0, 1]],
  [[1, 0], [1, 1]])` the two products are `[[1, 1], [1, 2]]` and `[[2, 1], [1, 1]]`, conjugate
  but different matrices; the boundary component determines `R` only up to conjugacy, while the
  formula for `ζ_C` uses the product in the stated order.

## Layer 4: invariants

Throughout, `X` is connected, Hausdorff, second countable and boundaryless, `Φ` a framed torus,
and `X_A = TorusSurgery Φ A`.

### 4.1 The fundamental group

Prove:

- **Van Kampen for torus surgery.** For the base point `x₀ = Φ(1, 0)` and the loop
  `γ_A(t) = Φ(e((L_A(t, 0))₀), (L_A(t, 0))₁)` in `puncture Φ`,
  `π₁(X_A, inl x₀) ≅ π₁(X ∖ T, x₀)/⟨⟨[γ_A]⟩⟩`, the isomorphism induced by `inl`: the map
  `π₁(X ∖ T, x₀) → π₁(X_A, inl x₀)` induced by `inl` is surjective with kernel the normal closure
  of `[γ_A]` (`TorusSurgery.surjective_fundamentalGroup_map_inl`,
  `TorusSurgery.ker_fundamentalGroup_map_inl`, with the abstract isomorphism as the corollary
  `TorusSurgery.nonempty_fundamentalGroup_mulEquiv`; for Luttinger slopes this is Baldridge–Kirk,
  Section 2, Lemma 4). Route: Tau Ceti's based van Kampen theorem
  `TauCeti.isPushout_fundamentalGroup` for the open cover by `range inl` and `range inr`, whose
  intersection `Φ(ℂˣ × T²) ≃ (0, ∞) × T³` is path connected; `π₁(T³) → π₁(ℂ × T²)` is surjective
  with kernel generated by the cap meridian, which `inl` sees as `γ_A`; the pushout of a
  surjection is the quotient by the normal closure of the image of its kernel.
- `π₁(X ∖ T) ≅ π₁(X₀)` through §3.1, and `π₁(X) ≅ π₁(X ∖ T)/⟨⟨μ⟩⟩` (the case `A = 1`).
- **Several tori and caps.** For `cap(W; A₁, …, Aₘ)` with `W` connected, `π₁` is `π₁(W)` modulo
  the normal closure of the loops `ζⱼ ∘ L_{Aⱼ}` of the meridians, joined to a base point by chosen
  paths; independent of the paths. Route: GraphsOfSpaces §6.2 (gluing along collared
  boundary pieces, amalgam formula) applied once per cap.
- **Generalized surgery.** `π₁(X₀ ∪_g Z)` is the amalgam `π₁(X₀) ∗_{π₁(T³)} π₁(Z)` of the maps
  induced by `Φ ∘ g` and `η` (GraphsOfSpaces §6.2), and for a self-gluing of two
  framed three-torus boundary components of a connected `W` it is the generalized HNN group of
  GraphsOfSpaces §6.2.
- For every homeomorphism `g` of `T³` with `g_* = A` on `H₁`, the same formula holds for
  `Regluing Φ g` with `γ_A` replaced by `g` of the cap meridian, which is homotopic in the
  boundary torus to `γ_A` (§0.1).

*Needs:* §§1.1, 3.1, 3.3, 0.1; Tau Ceti `TauCeti.isPushout_fundamentalGroup`,
`TauCeti.vanKampenQuotientEquiv`; GraphsOfSpaces §§6.1, 6.2; Mathlib
`Subgroup.normalClosure`, `FundamentalGroup`.

### 4.2 Homology

Prove, with integral singular homology (Mathlib/Tau Ceti `singularHomologyFunctor`):

- The Mayer–Vietoris sequence of the cover of §4.1
  (`TauCeti.finsum_finrank_singularHomology_mayerVietoris` for ranks, AlgebraicTopology 3.4 for
  the sequence), with `H_*(T³) = ⋀^* ℤ³` (Tau Ceti `TauCeti.torusExteriorPowerEquiv`) and
  `H_*(ℂ × T²) = ⋀^* ℤ²`, the map induced by the cap being `⋀^*` of the projection `ℤ³ → ℤ²`
  forgetting `e₀`.
- `H₁(X_A) ≅ H₁(X ∖ T)/⟨[γ_A]⟩`, the abelianization of §4.1
  (`TorusSurgery.surjective_abelianization_map_inl` and
  `TorusSurgery.ker_abelianization_map_inl` on fundamental groups); the class `[γ_A]` is
  `p[μ] + q[α] + r[β]` for the slope `±(p, q, r)`.
- **Betti numbers.** Over a field `k`, `b₁(X_A) = b₁(X ∖ T) − 1` if `[γ_A] ≠ 0` in
  `H₁(X ∖ T; k)` and `b₁(X ∖ T)` otherwise, and `b₂(X_A)` is determined by `χ(X_A) = χ(X)` (§4.3)
  and Poincaré duality `b₃ = b₁` for closed orientable `X_A`.

*Needs:* §4.1; AlgebraicTopology 3.4, 6.4; Tau Ceti `TauCeti.torusExteriorPowerEquiv`,
`TauCeti.finsum_finrank_singularHomology_mayerVietoris`.

### 4.3 Euler characteristic

Prove: for compact `X`, `χ(X_A) = χ(X)` (`TorusSurgery.eulerChar_eq`), and the same for every
regluing of a compact `X` along a framed torus. Route: Tau Ceti's open-cover formula
`TauCeti.eulerChar_union_add_eulerChar_inter` for the cover of §4.1 gives
`χ(X_A) = χ(puncture Φ) + χ(ℂ × T²) − χ(T³) = χ(puncture Φ)`, by `TauCeti.eulerChar_torus` and
`TauCeti.eulerChar_prod`, and the case `A = 1` gives `χ(X) = χ(puncture Φ)`; finite CW type of the
pieces comes from AlgebraicTopology 8.7 and the homotopy equivalence of §3.1. More generally:

- `χ(X₀ ∪_g Z) = χ(X₀) + χ(Z)` and `χ(cap(W; A₁, …, Aₘ)) = χ(W)`;
- `χ(C) = 0` for every circuit boundary component (a mapping torus, AlgebraicTopology 7.2).

*Needs:* §§3.1, 4.1; Tau Ceti `TauCeti.eulerChar`, `TauCeti.FiniteCWType`,
`TauCeti.eulerChar_union_add_eulerChar_inter`, `TauCeti.eulerChar_torus`, `TauCeti.eulerChar_prod`;
AlgebraicTopology 7.2, 7.3, 8.7.

**Checks.**
- The vanishing `χ(T³) = χ(D² × T²) = 0` is what makes caps invisible: capping an `S³`
  boundary component with `D⁴` instead changes `χ` by `χ(D⁴) − χ(S³) = 1`.

### 4.4 Signature and Novikov additivity

Novikov additivity is stated here once, in every dimension `4k`; the four-dimensional statement
used for torus surgery is its instance `k = 1`. For a compact oriented `4k`-manifold `W` with
boundary, define its signature `σ(W)` as the signature of the symmetric bilinear form
`H_{2k}(W; ℚ) × H_{2k}(W; ℚ) → ℚ`, `(a, b) ↦ ⟨PD⁻¹(a) ∪ PD⁻¹(b), [W, ∂W]⟩`, where
`PD : H^{2k}(W, ∂W; ℚ) ≅ H_{2k}(W; ℚ)` is Lefschetz duality, the cap product with `[W, ∂W]`
(AlgebraicTopology 6.4), so that the cup product lies in `H^{4k}(W, ∂W; ℚ)`; the form is taken
as Mathlib's `QuadraticForm` signature data through IntegralLattices' rational form.
Equivalently it is the signature of the cup-product form on the image of
`H^{2k}(W, ∂W; ℚ) → H^{2k}(W; ℚ)`, which is nondegenerate there. For closed `W` it agrees with
TangentialBordism §6.5's signature genus, and for closed four-manifolds with the signed signature
of FourManifolds, *Conventions*. Prove:

- **Novikov additivity.** If a closed oriented `4k`-manifold `X` is the union of compact oriented
  `4k`-manifolds `W₁`, `W₂` glued along a union of boundary components `Y = ∂W₁ = −∂W₂`
  (GeometricTopology 1.3), then `σ(X) = σ(W₁) + σ(W₂)` (Atiyah–Singer III, §7, Proposition (7.1),
  the case of the trivial group).
  Route: let `K ⊆ V ⊆ H_{2k}(X; ℚ)` be the images of `H_{2k}(Y)` and of
  `H_{2k}(W₁) ⊕ H_{2k}(W₂)`. Cycles of `Y` can be pushed off `Y` along a collar, so `K` is
  isotropic. By Mayer–Vietoris, `V` is the kernel of the boundary map
  `∂ : H_{2k}(X) → H_{2k−1}(Y)`, and `x · i_* y = ±(∂x · y)_Y` for `y ∈ H_{2k}(Y)`, `i` the
  inclusion of `Y`, so Poincaré duality on `Y` gives `V = K^⊥`. Classes of `W₁` and of `W₂` are
  carried by disjoint cycles, so the surjection `H_{2k}(W₁) ⊕ H_{2k}(W₂) → V` carries the
  orthogonal sum of the forms of `W₁` and `W₂` to the form on `V`, and `σ(V) = σ(W₁) + σ(W₂)`.
  Finally, for an isotropic subspace `K` of a nondegenerate symmetric form, the form is the
  orthogonal sum of a hyperbolic form and the form on `K^⊥/K`, so `σ(X) = σ(K^⊥/K)`, and
  `σ(K^⊥/K) = σ(V)` because the radical of the form on `V = K^⊥` is `K`.
- **Dimension four.** The case `k = 1` (`σ(X) = σ(W₁) + σ(W₂)` for closed oriented four-manifolds
  split along closed three-manifolds) is the instance used below; no separate proof is given.
- `σ(D² × T²) = 0`, the form vanishing identically. `σ(S¹ × N) = 0` for every compact oriented
  `(4k − 1)`-manifold `N`: in the Künneth splitting
  `H_{2k}(S¹ × N) = H_{2k}(N) ⊕ [S¹] × H_{2k−1}(N)` both summands are isotropic (copies of `N` at
  different points of `S¹` are disjoint, and two `(2k − 1)`-cycles in `N` can be made disjoint),
  so the form is off-diagonal and `(x, y) ↦ (x, −y)` is an isometry onto its negative. The form
  need not vanish: on `S¹ × (S¹ × S²) = T² × S²` it is `[[0, 1], [1, 0]]`.
- **Torus surgery.** For closed oriented `X`, an oriented framing and `det A = 1`,
  `σ(X_A) = σ(X₀) = σ(X)`; for generalized surgery, for oriented `Z`, `η` orientation-preserving
  onto `∂Z` and `g` orientation-preserving (so that `X₀ ∪_g Z` has an orientation restricting to
  those of `X₀` and `Z`), `σ(X₀ ∪_g Z) = σ(X) + σ(Z)`.

Every gluing in this roadmap is along whole closed boundary components, so Wall's non-additivity
formula for gluing along part of the boundary, with its Maslov-index correction, is not needed
and is not stated here.

*Needs:* §§2.2, 3.2, 3.3; AlgebraicTopology 6.3, 6.4; TangentialBordism §6.5; FourManifolds *Conventions*;
IntegralLattices (rational forms and signature); GeometricTopology 1.3.

**Checks.**
- For `X = ℂP²` split along the boundary of a tubular neighbourhood of `ℂP¹`, the two pieces
  have signatures `1` (the disc bundle of Euler number `1`) and `0` (the ball), adding to
  `σ(ℂP²) = 1`; the form on a piece with boundary is degenerate in general (`D² × T²` has
  `H₂ = ℚ` with the zero form), and its signature counts only the nondegenerate part.

## Layer 5: families and examples

### 5.1 Surgery on `S¹ × M`

Let `M` be a boundaryless three-manifold and `ν : ℂ × UnitAddCircle → M` a framed knot (§1.2).
With `P = UnitAddCircle` in §1.4's product theorem, `Φ_P` is a framed torus in `S¹ × M` with
`α` the `S¹` factor and `β` the push-off of the knot. Prove:

- For `A = [[a, 0, b], [0, 1, 0], [c, 0, d]]`, `ad − bc = ±1`, the surgery `(S¹ × M)_A` is
  diffeomorphic to `S¹ × Regluing ν g₂`, with `g₂ = L_{[[a, b], [c, d]]}` on `UnitAddCircle²`; so
  it is `S¹ ×` the Dehn filling of slope `a μ + c λ` (§1.2, Tau Ceti `TauCeti.DehnFilling`); the
  underlying homeomorphism is `TorusSurgery.nonempty_homeomorph_circle_prod`.
- Consequently, for a knot `K ⊂ S³` with the preferred framing, the slope `a μ + c β` on
  `S¹ × K ⊂ S¹ × S³` gives `S¹ × S³_{a/c}(K)`.

*Needs:* §§1.2, 1.4, 2.1; Tau Ceti `TauCeti.DehnFilling`,
`TauCeti.DehnFilling.nonempty_homeomorph_lensSpace_of_unknot_slopeValue`,
`TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`.

**Checks.**
- On `S¹ × S³` with `T = S¹ × U`, `U` the unknot with its Seifert framing, `π₁(X ∖ T) = ℤα × ℤμ`
  (the Seifert longitude being trivial in `π₁(S³ ∖ U) = ℤ`). By §4.1 the slope `p μ + r β` gives
  `ℤ × ℤ/p` (`S¹ × L(p, r)` for `p ≥ 2`), the slope `β` gives `ℤ²` (`S¹ × S¹ × S²`), and the
  slope `μ + α` gives `ℤ² / ⟨(1, 1)⟩ = ℤ`; all have `χ = 0`.
- On `T⁴ = S¹ × (S¹ × T²)`, with `T` the product of the first two circles framed by a disc in
  the last `T²`, `π₁(X ∖ T) = ℤ² × F(a, b)` with `μ = [a, b]`; the slope `α` kills the first
  circle and gives `π₁ = ℤ × F(a, b)`, the fundamental group of `S¹ × ((S¹ × S²) # (S¹ × S²))`,
  with `b₁ = 3 < 4 = b₁(T⁴)`; torus surgery can lower `b₁` and make `π₁` non-abelian.

### 5.2 Knot surgery

Let `K ⊂ S³` be a smooth knot with exterior `E(K)` (GeometricTopology 5.1, a compact smooth
three-manifold with torus boundary), framed by its meridian `m` and preferred longitude `l`, so
that `∂(S¹ × E(K)) = S¹ × ∂E(K)` is framed by `η_K : T³ ≃ S¹ × ∂E(K)`,
`η_K(θ, (y₁, y₂)) = (y₁, (y₂ as m, θ as l))`: the meridian coordinate of `T³` is the longitude of
`K`, `α` is the `S¹` factor and `β` the meridian of `K`. Define the **knot surgery**
`X_K = X₀ ∪_{1} (S¹ × E(K))` (§3.3, `g = id`), the Fintushel–Stern construction (Fintushel–Stern,
Section 1, the definition of `X_K` and the paragraph after it) with the gluing
`[l] ↦ [μ_T]`. Prove:

- For the unknot `U`, `S¹ × E(U) ≃ D² × T²` by a diffeomorphism restricting to `η_U` on the
  boundary up to `L_B`, `B ∈ meridianStabilizer`, so `X_U ≃ X`.
- `H_*(X_K; ℤ) ≅ H_*(X; ℤ)`: `S¹ × E(K)` has the homology of `D² × T²` compatibly with the boundary
  inclusion (Alexander duality, `H_*(E(K)) ≅ H_*(S¹)` with `l` null-homologous), and the
  Mayer–Vietoris sequences of §4.2 agree term by term.
- `χ(X_K) = χ(X)` and, for closed oriented `X` and oriented framing, `σ(X_K) = σ(X)` (§§4.3, 4.4).
- If `π₁(X ∖ T) = 1` then `π₁(X_K) = 1`: by §4.1, `π₁(X_K)` is the quotient of
  `π₁(S¹ × E(K)) = ℤ × π₁(E(K))` by the normal closure of the image of `π₁(T³)`, which contains
  the `S¹` factor and the meridian of `K`, and the meridian normally generates the knot group.
- **The fibred case.** If `K` is fibred with fibre a compact surface `Σ` with one boundary
  circle and monodromy `h` fixing `∂Σ` pointwise, then `E(K) ≃ TauCeti.SmoothMappingTorus h`
  and `S¹ × E(K)` is the total space of a `Σ`-bundle over `T²` with monodromy `(1, [h])`, whose
  boundary is the trivial `∂Σ`-bundle; so for `X` itself fibred over a surface with `T` a fibre,
  `X_K` is described as a fibre-sum-type gluing of surface bundles
  (SurfaceBundlesAndMappingClassGroupsOfSpheres Layers 5–6).

*Needs:* §§3.3, 4.1–4.4; GeometricTopology 5.1 (smooth knot exteriors), 4.4 (knot groups);
SurfaceBundlesAndMappingClassGroupsOfSpheres §§5.3, 6.2; Tau Ceti
`TauCeti.SmoothMappingTorus`.

**Checks.**
- For `K` the trefoil, `π₁(E(K)) = ⟨x, y | x² = y³⟩` is normally generated by a meridian, and the
  argument above applies; the normal-generation step fails for a two-component link exterior,
  whose group needs both meridians.
- On `X = S¹ × S³` with `T = S¹ × U`, `X_K = S¹ × (E(U) ∪ E(K))` with the meridian of `U`
  glued to `l` and the longitude of `U` to `m`; `E(U)` is a solid torus whose meridian disc is
  bounded by the longitude of `U`, so this refills `E(K)` along `m` and `X_K ≃ S¹ × S³`, although
  `π₁(X ∖ T) = ℤ² ≠ 1`: knot surgery can leave `X` unchanged although `K` is knotted; the
  simple-connectivity item does not apply here (`π₁(X_K) = ℤ`).

### 5.3 Logarithmic transforms on product tori

On `X = T² × S²` with `T = T² × {pt}` framed by a disc in `S²`, `π₁(X ∖ T) = ℤ²` (the meridian
being trivial, as it bounds the complementary disc), and the logarithmic transform of
multiplicity `p` along `α`, slope `p μ + α`, has `π₁ = ℤ² / ⟨α⟩ = ℤ`. Prove this as an instance of
§4.1, and prove that all these transforms are diffeomorphic to the slope `α`: the diffeomorphism
`(y, s) ↦ (y, ρ_{−p y₁}(s))` of `T² × S²`, `ρ_t` the rotation of `S²` by the angle `2πt` about the
axis through the framing point, preserves `T`, and composed with `Φ` it is the reframing
`Φ ∘ ψ_B` with `B = 1 − pE₀₁`, which sends `p μ + α` to `α` (§§1.4, 2.3). So on this manifold
the multiplicity of a logarithmic transform is invisible.

*Needs:* §§2.3, 4.1.

## Scope and ownership

This roadmap owns: the regluing along a framed codimension-two submanifold with compact core
(Layer 1) and its specializations; torus surgery in dimension four with linear gluings, its
dependence on the slope, inverse surgery, reframing and Luttinger and logarithmic coefficients
(Layer 2); exteriors of framed tori, generalized torus surgery, caps on three-torus boundary
components, rounding of torus corners, strip gluings and circuits (Layer 3); the effect of these
operations on `π₁`, homology, `χ` and `σ`, including Novikov additivity of the signature in every
dimension `4k` (Layer 4); and the families of Layer 5.

Not owned here, and supplied as stated in the contracts: collars, complements of balls, gluing
along boundaries and faces, tubular neighbourhoods, isotopy extension, smooth knot exteriors
(GeometricTopology); linear representatives of torus diffeomorphisms, gluing along tori in
dimension three and torus bundles over the circle (the SurfaceBundlesAndMappingClassGroupsOfSpheres
roadmap); the fundamental group of glued and self-glued spaces (the GraphsOfSpaces
roadmap); normal Euler numbers and framings of surfaces in four-manifolds (the
SurfacesInFourManifolds roadmap); the classification of diffeomorphisms of `T³` up
to diffeotopy (the GeometricTopologyPartII roadmap, §8.3); the intersection form and
signature of closed oriented four-manifolds (FourManifolds); corner rounding for products
(TangentialBordism); faces of manifolds with corners (DifferentialGeometry 5.5b).

The complex-analytic logarithmic transforms of elliptic fibrations, built from cyclic quotients and
holomorphic gauges, are the ComplexTori roadmap's (Milestones 5 and 6); this roadmap treats the
smooth operation with integral linear gluings and takes nothing from them.

Outside this roadmap: symplectic structures on Luttinger surgeries; gauge-theoretic invariants of the results (the
Seiberg–Witten knot surgery formula, which needs a gluing formula for Seiberg–Witten invariants
along `T³`, is planned by no roadmap); Kirby-calculus pictures of
torus surgeries (FourManifolds 1.4 owns framed-link handlebodies). No result here needs any of
them.

## Exact supplier contracts

### From Mathlib

`UnitAddCircle`, `AddCircle.toCircle`, `Circle`, `Complex.polarCoord`, `Matrix.GeneralLinearGroup`,
`Matrix.SpecialLinearGroup`, `Matrix.mulVec`, `Quot`, `IsOpenEmbedding`, `IsLocalHomeomorph`,
`ModelWithCorners.prod`, `modelWithCornersEuclideanQuadrant`, `IsManifold`, `Diffeomorph`,
`IsLocalDiffeomorph`, `FundamentalGroup`, `FundamentalGroup.fromPath`, `Subgroup.normalClosure`,
singular homology.

### From Tau Ceti

- Circles and tori: `AddCircle.instChartedSpace`, `AddCircle.instIsManifold`,
  `Matrix.smulVecHom`, `TauCeti.torusFirstHomologyEquiv`,
  `TauCeti.torusFirstHomologyEquiv_homologyMap_smulVecHom`, `TauCeti.torusExteriorPowerEquiv`,
  `AddCircle.piFundamentalGroupMulEquivZero`, `TauCeti.SmoothMappingTorus`,
  `TauCeti.SmoothMappingTorus.mk`.
- Slopes and Dehn filling: `TauCeti.Slope`, `TauCeti.Slope.mk`, `TauCeti.Slope.mk_eq_mk_iff`,
  `TauCeti.IsPrimitive`, `TauCeti.DehnFilling`, `TauCeti.IsSolidTorusNeighborhood`,
  `TauCeti.IsSolidTorusNeighborhood.fillingSlope`, `TauCeti.IsSolidTorusNeighborhood.exists_dehnFilling`,
  `TauCeti.IsSolidTorusNeighborhood.meridianDehnFilling`,
  `TauCeti.IsSolidTorusNeighborhood.exteriorBoundaryInclusion`,
  `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`, `TauCeti.knotExterior`,
  `TauCeti.SolidTorus`, `TauCeti.SolidTorus.boundaryInclusion`,
  `TauCeti.DehnFilling.nonempty_homeomorph_lensSpace_of_unknot_slopeValue`,
  `TauCeti.DehnFilling.nonempty_homeomorph_circle_prod_sphere_of_unknot_longitude`.
- Gluing and manifolds: `TauCeti.ConnectedSum` (as the model of an open gluing),
  `TauCeti.chartedSpaceOfIsOpenEmbedding`, `TauCeti.isManifold_chartedSpaceOfIsOpenEmbedding`,
  `TauCeti.maximalAtlas_chartedSpaceOfIsOpenEmbedding_eq`,
  `TauCeti.isLocalDiffeomorph_iff_chartedSpaceOfIsOpenEmbedding`,
  `IsLocalDiffeomorph.diffeomorphOfBijective`, `TauCeti.instIsManifoldClosedBallComplex`,
  `TauCeti.boundaryChartedSpace`, `ModelWithCorners.depth`, `ModelWithCorners.depth_prod_eq_two_iff`,
  `IsLocalDiffeomorphAt.depth_eq`.
- Embeddings and isotopy: `TauCeti.SmoothEmbedding`, `TauCeti.SmoothEmbedding.NormalSpace`,
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`, `TauCeti.Diffeotopy`,
  `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`.
- Orientation: `TauCeti.Manifold.Orientation`, `TauCeti.Orientable`.
- Invariants: `TauCeti.isPushout_fundamentalGroup`, `TauCeti.vanKampenQuotientEquiv`,
  `TauCeti.eulerChar`, `TauCeti.FiniteCWType`, `TauCeti.eulerChar_union_add_eulerChar_inter`,
  `TauCeti.eulerChar_torus`, `TauCeti.eulerChar_prod`,
  `TauCeti.finsum_finrank_singularHomology_mayerVietoris`.

### From GeometricTopology

§1.1 (collars), §1.2 (complements of embedded balls, the model for §3.1), §1.3 (gluing along
boundaries and along faces, independence of collars, invariance under diffeotopy of the gluing,
compatibility with diffeomorphisms of pairs), §1.5 (tubular neighbourhoods), §1.7.2 (`Mod(T²) ≅
GL₂(ℤ)`), §3.3 (isotopy extension), §4.4 (knot groups), §5.1 (smooth knot exteriors with meridian
and preferred longitude).

### From SurfaceBundlesAndMappingClassGroupsOfSpheres

§4.1 (every diffeomorphism of `T²` is diffeotopic to a unique `L_A`; the convention for `T²` and
`L_A`), §4.2 (gluing three-manifolds along tori depends only on the matrix), §4.3 (torus bundles
`M_A = TauCeti.SmoothMappingTorus L_A`, `H₁(M_A) ≅ ℤ ⊕ coker(A − 1)`, `M_1 = T³`), §4.4
(classification of torus bundles), §§5.3, 6.2 (surface bundles over the circle and over
surfaces, for §5.2's fibred case).

### From GraphsOfSpaces

§6.1 (splitting along a bicollared subspace) and §6.2 (gluing along collared boundary pieces:
the amalgam formula for `π₁(M ∪_f N)` with no injectivity hypothesis, and the generalized HNN
formula for self-gluings).

### From SurfacesInFourManifolds

§3.1 (the normal Euler number of an embedded oriented surface in an oriented four-manifold), §3.3
(its equality with the self-intersection number), §2.4 (framings of normal bundles as data, their
existence exactly when the normal Euler number vanishes, and their `H¹(Σ; ℤ)`-torsor structure),
§4.3 (product framings of `T² × {0}` in `T² × D²` and their change by maps to the circle); used in
§1.6.

### From GeometricTopologyPartII

§8.3 (every diffeomorphism of `T³` is diffeotopic to the linear map of its action on `H₁`), used
in §2.1 only for the corollary that every regluing by a diffeomorphism of `T³` is a linear torus
surgery.

### From AlgebraicTopology

§3.4 (Mayer–Vietoris), §§6.3–6.4 (fundamental classes, Lefschetz duality), §§7.2–7.3 (Euler
characteristic of products, bundles, covers and unions), §8.7 (finite CW type of compact smooth
manifolds, with and without boundary), §8.8 (maps into `K(π, 1)` spaces).

### From FourManifolds

*Conventions*: the intersection form and signed signature of closed connected oriented
four-manifolds.

### From DifferentialGeometry and TangentialBordism

DifferentialGeometry 5.1 (outward-first boundary orientation) and 5.5b (smooth face structure on
manifolds with corners); TangentialBordism §2.1 (corner rounding for products and partial
gluings), with which §3.4's rounding of torus corners is compared; TangentialBordism §6.5 (the
signature of closed oriented `4k`-manifolds), with which §4.4's signature agrees on closed
manifolds.

### From IntegralLattices

Rational symmetric forms and their signature (§4.4).

## References

- R. E. Gompf and A. I. Stipsicz, *4-Manifolds and Kirby Calculus*, Graduate Studies in
  Mathematics 20, AMS, 1999, Section 8.3, pp. 310–311 (logarithmic transforms; dependence on the image of the
  meridian), cited in §2.1.
- R. Fintushel and R. J. Stern, *Knots, links, and 4-manifolds*, Invent. Math. 134 (1998),
  363–400, Section 1 (the definition of knot surgery `X_K` and the paragraph after it: homology,
  intersection pairing and simple connectivity), cited in §5.2.
- D. Auroux, S. K. Donaldson and L. Katzarkov, *Luttinger surgery along Lagrangian tori and
  non-isotopy for singular symplectic plane curves*, Math. Ann. 326 (2003), 185–203, §2.1 (the
  definition of `X(T, γ, k)`, its topological description as the gluing `[μ] ↦ [μ] + k[γ]` two
  paragraphs later, and the proposition on the symplectic form; Definition 2.1 and Proposition 2.2
  in the arXiv version math/0206005), cited in §2.4.
- S. Baldridge and P. Kirk, *A symplectic manifold homeomorphic but not diffeomorphic to
  CP² # 3(−CP²)*, Geom. Topol. 12 (2008), 919–940, Section 2, Lemma 4 (the fundamental group
  after `1/k` Luttinger surgery), cited in §4.1.
- M. F. Atiyah and I. M. Singer, *The index of elliptic operators: III*, Ann. of Math. 87 (1968),
  546–604, §7 (Invariants for free actions), Proposition (7.1), p. 588 (additivity of the
  `G`-signature, `Sign(G, Y ∪_X Y') = Sign(G, Y) + Sign(G, Y')`, for compact oriented
  `2n`-dimensional `G`-manifolds `Y`, `Y'` with `∂Y = X = −∂Y'`, attributed there to
  S. P. Novikov; Novikov additivity is the case of the trivial group with `2n = 4k`), cited in §4.4.
