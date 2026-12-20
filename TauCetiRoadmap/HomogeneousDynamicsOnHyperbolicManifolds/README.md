# Roadmap: Homogeneous dynamics on hyperbolic manifolds

**Summary.** The orthonormal frame bundle of a hyperbolic manifold `M = Γ\ℍⁿ` of finite volume is
the homogeneous space `Γ\G` of `G = SO₀(n, 1)`, and the three classical flows on it are right
multiplications: the frame flow and the geodesic flow by the diagonal one-parameter group
`a_t`, the horocycle flows by the expanding and contracting horospherical subgroups `N⁺`, `N⁻`.
This roadmap develops their ergodic theory, qualitative for every `n ≥ 2` and every lattice, and
quantitative through the representation theory of `G`, in full for `n = 2` and `n = 3`, where
`G ≅ PSL(2, ℝ)` and `G ≅ PSL(2, ℂ)`. The headline theorems are these.

- *Mixing.* For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, the frame flow, the geodesic flow and the
  horospherical flows on `Γ\G` are mixing for the invariant probability, the frame flow is mixing
  of all orders, expanding horospheres and large spheres become equidistributed, and when `Γ` is
  cocompact the horospherical flows are uniquely ergodic.
- *Eskin–McMullen counting.* For every lattice `Γ` and all `x, y ∈ ℍⁿ`,
  `#{γ ∈ Γ : d(x, γy) ≤ R} ~ vol(B_R)/vol(Γ\ℍⁿ)`; with a power-saving error term when `Γ` is
  cocompact, and for every lattice when `n = 2, 3` (lattices being finitely generated, hence
  virtually torsion free by Selberg's lemma).
- *Spectral gap.* A finite-area hyperbolic surface or finite-volume hyperbolic 3-manifold (and a
  closed hyperbolic manifold of any dimension) satisfies a Poincaré inequality
  `λ₁(M) ∫ |F − F̄|² ≤ ∫ |∇F|²` with `λ₁(M) > 0`; cusps are handled by a Hardy inequality.
- *Effective decay of matrix coefficients.* For `n = 2, 3` and every unitary representation `π`
  of `G` on a separable Hilbert space whose `K`-invariant vectors satisfy the Casimir bound
  `⟨Ωv, v⟩ ≥ (ρ² − σ₀²)‖v‖²`,
  `ρ = (n − 1)/2`, `0 ≤ σ₀ < ρ`: `|⟨π(a_t)v, w⟩| ≤ C(1 + |t|) e^{−(ρ−σ₀)|t|} S(v) S(w)`, with
  `S` a Sobolev norm of order four in the directions of the maximal compact subgroup `K`.
- *Exponential mixing of the frame flow (Moore; Kahn–Markovic).* For every lattice `Γ` in
  `PSL(2, ℂ)` or `PSL(2, ℝ)`, compact quotient or not, there are `C, q > 0` with
  `|∫ ψ(x a_t) φ(x) dμ − ∫ψ dμ ∫φ dμ| ≤ C e^{−q|t|} ‖ψ‖_{C¹} ‖φ‖_{C¹}` for all bounded `C¹`
  (indeed Hölder) functions on the frame bundle, `μ` the invariant probability.
- *Connections and orthogeodesics.* Counts of geodesic segments joining two small sets of frames,
  of orthogeodesics between short arcs on a closed surface (Kahn–Markovic's Ehrenpreis paper),
  and of connections between closed geodesics of a finite-volume hyperbolic 3-manifold with
  equidistributed feet and complex length (Kahn–Wright), each with an exponentially small
  relative error; and Margulis's count of closed geodesics with holonomy.

The roadmap builds on ProbabilisticAndMetricNumberTheory §4.9a, which proves the Howe–Moore
theorem and Moore's ergodicity theorem; on SpecialFunctionsRankOneSymmetricSpaces, which owns
`ℍⁿ`, `SO₀(n, 1)`, spherical functions and the spherical principal and complementary series; on
NoncompactQuantumSymmetry, which owns the unitary duals of `SL(2, ℝ)` and `SL(2, ℂ)` and the
direct-integral decomposition of unitary representations of type I groups; and on
GeometricTopology and FuchsianOrbifolds for the cusps of finite-volume hyperbolic manifolds.
Layers 6 and 7 are written for the good-pants constructions (the Kahn–Markovic surface subgroup
theorem, the Ehrenpreis conjecture, and the Kahn–Wright theorem for cusped manifolds), which lie
outside this roadmap, on the path to Agol's virtual Haken theorem, and take every equidistribution
input from those two layers.

Layer 1 sets up `G`, its subgroups and decompositions, frames, the low-dimensional isomorphisms,
lattices and the Koopman representation. Layer 2 is the qualitative theory: mixing, thickening,
equidistribution of horospheres and spheres, unique ergodicity and lattice point counting.
Layer 3 is the theory of `K`-invariant vectors: spherical spectral measures, the spherical
spectral gap and the decay it forces, for every `n`. Layer 4 proves the spectral gap of
hyperbolic manifolds. Layer 5 proves uniform decay for all `K`-finite and smooth vectors when
`n = 2, 3`. Layer 6 turns this into exponential mixing and effective equidistribution, and
Layer 7 into the counting theorems used by the good-pants method.

## Conventions

- **Dimension.** `n ≥ 2` throughout. Statements marked "for `n = 2, 3`" use the representation
  theory of Layer 5 and hold for those two values only.
- **The group.** `G = G_n = SO₀(n, 1)` is SpecialFunctionsRankOneSymmetricSpaces' `lorentzGroup n`:
  the matrices of determinant one in `SL(n + 1, ℝ)` preserving `[x, y] = x₀y₀ − x₁y₁ − ⋯ − xₙyₙ`
  and mapping the upper sheet `ℍⁿ = {[x, x] = 1, x₀ > 0}` (`hyperboloid n`) onto itself. The
  index `0` is the time coordinate. `o = e₀` (`basePoint n`), `d(x, y) = arcosh [x, y]`
  (`hyperbolicDist`). `K = rotationSubgroup n ≅ SO(n)` is the stabilizer of `o`.
- **The Cartan subgroup.** `a_t` is the boost `a_t e₀ = cosh t e₀ + sinh t e₁`,
  `a_t e₁ = sinh t e₀ + cosh t e₁`, `a_t eᵢ = eᵢ` for `i ≥ 2` (`boost`, for `n ≥ 1` the element of
  `G` with matrix `boostMatrix`); `t ↦ a_t` is a one-parameter subgroup,
  `a_t o = (cosh t, sinh t, 0, …)` and `d(o, a_t o) = |t|` (`boost_add`). `A = {a_t}`.
  `M = Z_K(A)`, the rotations fixing `e₀` and `e₁`, `≅ SO(n − 1)`. `ρ = (n − 1)/2`.
- **Horospherical subgroups.** `N⁺ = {u ∈ G : a_t u a_{−t} → 1 as t → +∞}` and
  `N⁻ = {u ∈ G : a_{−t} u a_t → 1 as t → +∞}`. For `x ∈ Γ\G` the piece `x B a_t` of an
  `N⁺`-orbit, `B ⊂ N⁺` bounded, expands as `t → +∞`, and the `N⁻`-orbit of `x` is the stable leaf of
  `x` for the flow `x ↦ x a_t`.
- **Lie algebra.** `𝔤 = 𝔰𝔬(n, 1) = {X : XᵀJ + JX = 0}`, `J = diag(1, −1, …, −1)`, with the basis
  `Xᵢ = E₀ᵢ + Eᵢ₀` (`1 ≤ i ≤ n`) of `𝔭` and `Y_{ij} = E_{ij} − E_{ji}` (`1 ≤ i < j ≤ n`) of `𝔨`.
  `X₁` generates `a_t = exp(tX₁)`. The Casimir element is `Ω = −Σᵢ Xᵢ² + Σ_{i<j} Y_{ij}²` and the
  `K`-Casimir is `Ω_K = −Σ_{i<j} Y_{ij}²`; on a unitary representation `dπ(Xᵢ)` and `dπ(Y_{ij})` are
  skew-adjoint, so `⟨dπ(Ω)v, v⟩ = Σᵢ ‖dπ(Xᵢ)v‖² − Σ‖dπ(Y_{ij})v‖²` and `Ω_K ≥ 0`. With this sign
  `Ω` acts on the spherical principal series `π_λ` by `λ² + ρ²` and on the trivial representation
  by `0`.
- **Quotients.** For `Γ < G`, `Γ\G` is `Quotient (QuotientGroup.rightRel Γ)` (`FrameSpace Γ`) with
  the quotient topology, its Borel σ-algebra, and the right action `(Γg)·h = Γgh` (`rightAct`).
  Mathlib's quotient measure theory and ProbabilisticAndMetricNumberTheory §4.9a work on `G ⧸ Γ`
  with the left action; the two are identified by
  `QuotientGroup.quotientRightRelEquivQuotientLeftRel` (`Γg ↦ g⁻¹Γ`), which carries the right
  action of `h` to the left action of `h⁻¹`.
- **Lattices.** `Γ` is a *lattice* if it is discrete and `G ⧸ Γ` carries a `G`-invariant Borel
  probability (the convention of ProbabilisticAndMetricNumberTheory §4.9a), equivalently a
  fundamental domain in `ℍⁿ` of finite volume (§1.5; `IsLattice` takes this second form). `μ_Γ` is
  the unique right-`G`-invariant Borel probability on `Γ\G`. *Virtually torsion-free* means some
  finite-index subgroup is torsion free.
- **Haar measure.** `m_G` is normalized by `∫_G f dm_G = ∫_{ℍⁿ} ∫_K f(g_x k) dk dm(x)`, with `dk`
  the Haar probability of `K`, `m` SpecialFunctionsRankOneSymmetricSpaces' `hyperbolicMeasure n`
  and `g_x` any element with `g_x o = x`. Then `vol(Γ\G) := m_G`-covolume of `Γ` equals the
  orbifold volume `vol(Γ\ℍⁿ)`.
- **Liouville measure.** `vol(SO(n)) := vol(S^{n−1})·vol(SO(n−1))`, with `vol(SO(1)) = 1`, so
  `vol(SO(2)) = 2π` and `vol(SO(3)) = 8π²` (unit sphere area `4π` times circle length `2π`). The
  Liouville measure is `Λ = vol(SO(n))·m_G` on `G`, and on `Γ\G` it is
  `Λ = vol(SO(n))·vol(Γ\G)·μ_Γ`, so `Λ(Γ\G) = vol(SO(n))·vol(Γ\ℍⁿ)`: for a surface `S`,
  `Λ(T¹S) = 2π·area(S) = 4π²|χ(S)|`, and for a 3-manifold `M`, `Λ(F(M)) = 8π² vol(M)`. It is the
  measure in which each fibre `SO(n)` carries the volume of its bi-invariant metric with
  unit-speed rotations. Every constant below (`32π²`, `4π²|χ|`, `8π²|χ|`) is stated against this
  `Λ`; "normalized" means `μ_Γ = Λ/Λ(Γ\G)`.
- **Flows.** The frame flow is `g_t(x) = x a_t` on `Γ\G` (`frameFlow`). The geodesic flow is the
  induced flow on `Γ\G/M`, the unit tangent bundle (§1.3). The horocycle flows are the right
  actions of `N^±`. For `n = 2`, `M` is trivial and the frame flow is the geodesic flow.
- **Koopman representation.** `π_Γ(h) f(x) = f(x h)` on `L²(Γ\G, μ_Γ)`; `L²₀` is the orthogonal
  complement of the constants. Correlations follow ClassicalErgodicTheory §3.6:
  `corr_t(f, g) = ∫ f(x a_t) conj(g(x)) dμ_Γ − ∫f dμ_Γ · conj(∫g dμ_Γ) = ⟨π_Γ(a_t) f₀, g₀⟩` with
  `f₀ = f − ∫f`.
- **Spherical functions and spectral parameters.** `φ_λ(g) = φ_λ(g o)` is
  SpecialFunctionsRankOneSymmetricSpaces' `sphericalFunction n λ`, with `Δφ_λ = −(λ² + ρ²)φ_λ`.
  `Ξ = φ_0`. The complementary series is `π_{−iσ}`, `0 < σ < ρ`, with Laplace eigenvalue
  `ρ² − σ²`. For `λ₁ > 0` put `σ₀(λ₁) = √(max(ρ² − λ₁, 0)) ∈ [0, ρ)`.
- **Laplacian and `λ₁`.** `Δ` is Tau Ceti's `TauCeti.Manifold.laplaceBeltrami` (negative
  semidefinite). For a finite-volume Riemannian manifold `M`, `H¹(M)` is the closure of the smooth
  `F` with `F, |∇F| ∈ L²` in the norm `(∫ |F|² + |∇F|²)^{1/2}`, and
  `λ₁(M) = inf {∫|∇F|² / ∫|F − F̄|² : F ∈ H¹(M) nonconstant}`, `F̄` the mean.
- **Sobolev and Hölder norms.** For a unitary representation, `S(v) = ‖(1 + dπ(Ω_K))² v‖` on the
  domain of the closure of `(1 + dπ(Ω_K))²` (finite for smooth vectors). For `f : Γ\G → ℂ` and
  `θ ∈ (0, 1]`, `‖f‖_θ = sup |f| + sup {|f(xh) − f(x)| / δ(h)^θ : x ∈ Γ\G, 0 < δ(h) ≤ 1}`, with
  `δ(h) = Σ_{i,j} |(h − 1)_{ij}|` (`relDist`); `δ(g⁻¹g')` is a left-invariant local distance, so
  `‖·‖_θ` is a Hölder norm for any left-invariant Riemannian metric on `G`, up to a factor
  depending only on `n`. `‖f‖_{C¹} = sup |f| + sup_x max_{Z ∈ {Xᵢ, Y_{ij}}} |Zf(x)|`,
  `Zf(x) = d/ds f(x exp(sZ))|₀`; then `‖f‖_1 ≤ c_n ‖f‖_{C¹}`.
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 1: the group, frames and lattice quotients

### 1.1 `SO₀(n, 1)` as a Lie group

Prove that `G` is a closed subgroup of `SL(n + 1, ℝ)`, an embedded Lie subgroup with Lie algebra
`𝔤 = 𝔰𝔬(n, 1)` (the Lie-group structure from Tau Ceti's slice-chart construction
`TauCeti.lieGroup_chartedSpaceOfIsSliceChart` applied to the linear slice `𝔤`, and the Lie
algebra by Tau Ceti's computation of the Lie algebra of a closed subgroup); that `G` is connected
(every element is `k₁ a_t k₂`, §1.2, with `K ≅ SO(n)` connected); that `𝔤` is simple for `n ≥ 2`
(RealSemisimpleLieGroups §0.4's matrix realization of `𝔰𝔬(p, q)`, with the Killing form
`(n − 1) tr(XY)`); and that the centre of `G` is trivial (a central element fixes `o`, so lies in
`K`, and commutes with the boosts in every direction, so is `1`). Provide the instances
`LieGroup`, `ConnectedSpace`, `Finite (Subgroup.center G)` and
`LieAlgebra.IsSimple ℝ (LeftInvariantDerivation 𝓘(ℝ, 𝔤) G)` in the form
ProbabilisticAndMetricNumberTheory §4.9a's `howe_moore` and `moore_ergodicity` take them.

**Checks.**
- `X₁ ∈ 𝔤` and `exp(tX₁) = a_t`; `Y₁₂ ∈ 𝔤` generates rotations in `K`.
- `dim 𝔤 = n(n + 1)/2`: `n` boosts and `n(n − 1)/2` rotations.
- Negative control: `diag(−1, −1, 1)` preserves `[·, ·]` and has determinant `1` but is not in
  `G_2` (it exchanges the sheets), so `G` is not the full determinant-one orthogonal group, which
  is disconnected.

*Needs:* SpecialFunctionsRankOneSymmetricSpaces §2.1; RealSemisimpleLieGroups §0.4; Tau Ceti
`TauCeti.lieGroup_chartedSpaceOfIsSliceChart`, `lieSubalgebraOfSubgroup`
(`TauCeti/Geometry/Lie/Subgroup/LieAlgebra.lean`), `lieSubalgebraOfSubgroupComapEquiv`; Mathlib
`Matrix.SpecialLinearGroup`, `NormedSpace.exp`.

### 1.2 The subgroups `K, A, M, N^±`, the decompositions and Haar measure

Prove:
- `N^±` are closed abelian subgroups isomorphic to `ℝ^{n−1}`, with explicit parametrizations
  `u^±(v) = exp(Σᵢ vᵢ (X_{i+1} ∓ Y_{1,i+1}))`, `v ∈ ℝ^{n−1}`, and
  `a_t u^±(v) a_{−t} = u^±(e^{∓t} v)` (from `[X₁, X_j] = Y_{1j}` and `[X₁, Y_{1j}] = X_j`);
  `M` normalizes `N^±` and acts on `v` by rotations.
- The Cartan decomposition `G = K A⁺ K`, `A⁺ = {a_t : t ≥ 0}`, with `t = d(o, g o)` unique
  (SpecialFunctionsRankOneSymmetricSpaces §2.1 proves it in coordinates); the Iwasawa
  decomposition `G = N⁻ A K` with unique factors; and the big cell: the product map
  `N⁻ × A × M × N⁺ → G` is a diffeomorphism onto an open dense set containing `1`, and so, by
  inversion and since `AM` normalizes `N⁻`, is `N⁺ × N⁻ × A × M → G`.
- Haar measure in these coordinates: for `f ≥ 0` measurable,
  `∫_G f dm_G = ω_{n−1} ∫_K ∫_0^∞ ∫_K f(k a_t k') sinh^{n−1}t dk dt dk'` (from
  SpecialFunctionsRankOneSymmetricSpaces §2.2's polar coordinates), and
  `dm_G = e^{−(n−1)t}·c_n dn⁻ dt dk` on `N⁻ × A × K` from its horospherical coordinates; near `1`,
  `dm_G` is a smooth positive multiple of `dn⁻ dt dm dn⁺`. `G` is unimodular.

**Checks.**
- `a_t u⁺(v) a_{−t} = u⁺(e^{−t}v) → 1` as `t → +∞`, matching the definition of `N⁺`, while
  `a_{−t} u⁺(v) a_t` is unbounded for `v ≠ 0`: the pieces `x B a_t`, `B ⊂ N⁺`, expand. With the
  sign `X_{i+1} + Y_{1,i+1}` one would get `N⁻` instead.
- For `n = 2`, `M = {1}` and `N^±` are one-parameter unipotent subgroups.

*Needs:* §1.1; SpecialFunctionsRankOneSymmetricSpaces §§2.1–2.2; Mathlib
`MeasureTheory.Measure.haar`, `MeasureTheory.Measure.IsHaarMeasure`.

### 1.3 Frames, unit tangent vectors and the flows on `ℍⁿ`

Identify `G` with the oriented orthonormal frame bundle `F⁺(ℍⁿ)` by sending `g` to the frame
`(g e₁, …, g eₙ)` at `g o`; the columns of `g` are orthonormal for the Riemannian metric `−[·, ·]`
on `T_{go}ℍⁿ = (g o)^⊥`, and every positively oriented orthonormal frame arises from exactly one
`g`. Under it, left multiplication by `G` is the action of isometries, `g ↦ (g o, g e₁)` identifies
`G/M` with the unit tangent bundle `T¹ℍⁿ` and `G/K` with `ℍⁿ`, and prove:
- `t ↦ g a_t o` is the unit-speed geodesic with initial vector `g e₁`, and `g a_t e_i = g e_i`
  for `i ≥ 2` are parallel along it, so right multiplication by `a_t` is the frame flow (parallel
  transport of the frame along the geodesic tangent to its first vector) and induces the geodesic
  flow on `G/M`;
- `g N^± o` are the horospheres through `g o` with centres `g(e₀ ∓ e₁)` on the sphere at infinity,
  and the `N⁻`-orbit of `g` is the strong stable leaf of the frame flow: `d(g u a_t, g a_t) → 0`
  as `t → +∞` for `u ∈ N⁻`, for any left-invariant metric;
- the measure `m_G` is the Riemannian volume of `ℍⁿ` times the Haar probability of the fibre
  `SO(n)`, and `Λ = vol(SO(n))·m_G` (Conventions) is the Liouville measure of `F⁺(ℍⁿ)`.

For a uniform frame picture with the hyperboloid replaced by Tau Ceti's upper half-space and
half-plane in dimensions 3 and 2, see §1.4.

**Checks.**
- `a_t o = (cosh t, sinh t, 0, …)` lies at distance `|t|` from `o`; `a_t e₁ = (sinh t, cosh t,
  0, …)` is the velocity of `s ↦ a_s o` at `s = t`.
- For `n = 2`, `F⁺(ℍ²) = T¹ℍ²` and `G` acts simply transitively on it.

*Needs:* §1.2; RiemannianGeometry R4 (R4.7 hyperboloid model and its geodesics);
GeometricTopology §7.1 (isometries act simply transitively on orthonormal frames); Tau Ceti
`TauCeti.Isom`.

HyperbolicDynamicsAndThermodynamicFormalism §9.3 proves that geodesic flows in negative
curvature are Anosov; the explicit decomposition of this section is the homogeneous form of that
statement for constant curvature `−1`, and nothing here depends on §9.3.

### 1.4 The isomorphisms `PSL(2, ℝ) ≅ SO₀(2, 1)` and `PSL(2, ℂ) ≅ SO₀(3, 1)`

Construct group isomorphisms `ι₂ : PSL(2, ℝ) ≃* G_2` and `ι₃ : PSL(2, ℂ) ≃* G_3` that are
homeomorphisms, and isometries `UpperHalfPlane → hyperboloid 2` and
`TauCeti.UpperHalfSpace ℂ → hyperboloid 3` equivariant along them, sending `i` (resp. the point
`(0, 1)`) to `o`; and match the subgroups: `ι` carries `diag(e^{t/2}, e^{−t/2})` to `a_t`, `SO(2)`
(resp. `PSU(2)`) to `K` (after composing `ι` with conjugation by an element of `K` if
necessary), the upper unipotent matrices to `N⁻`, the lower to `N⁺`, and, for `ι₃`,
the diagonal unitary matrices `diag(e^{iθ/2}, e^{−iθ/2})` to `M`. Construction: `ι₃` is the action
of `SL(2, ℂ)` on Hermitian `2 × 2` matrices `X ↦ gXg*` in the basis `(1, σ₁, σ₂, σ₃)`, whose
quadratic form `det` is `[·, ·]` (NoncompactQuantumSymmetry Layer 3, `M0.RealLorentzExport`,
and Tau Ceti's `realSpinThreeOneEquivSpecialLinear`). NoncompactQuantumSymmetry builds
`SO₀(3, 1)` on `(Fin 1 ⊕ Fin 3) → ℝ` with `η = indefiniteDiagonal (Fin 1) (Fin 3) ℝ`; prove that
conjugation by the coordinate equivalence `Fin 4 ≃ Fin 1 ⊕ Fin 3` (`finSumFinEquiv`, time
coordinate first), which carries `η` to the matrix of `[·, ·]`, is an isomorphism of topological
groups from its group onto `lorentzGroup 3`, compatible with the two maps from `SL(2, ℂ)`, so
that its CCR and unitary-dual statements transport to `G_3`; `ι₂` is its restriction to real
matrices
acting on real symmetric matrices. Transport: a discrete subgroup `Γ < PSL(2, ℂ)` with
`Γ.IsCofiniteKleinian` (Tau Ceti) maps to a lattice of `G_3`, and conversely; likewise
`Subgroup.IsCofinite` for Fuchsian groups (Tau Ceti) and lattices of `G_2`. Under these maps the
frame bundle of Tau Ceti's half-space model is `PSL(2, ℂ)`, as in Kahn–Markovic §4.4, and the unit
tangent bundle of the upper half-plane is `PSL(2, ℝ)`, as in the Ehrenpreis paper, Appendix 2.

**Checks.**
- `ι₃(diag(e^{t/2}, e^{−t/2}))` moves `o` a distance `|t|`, matching `cosh d = [o, a_t o]`; with
  `diag(e^t, e^{−t})` instead the distance would be `2|t|`, which fixes the half-angle convention.
- `ι₂(−1) = ι₂(1)`, so `ι₂` is defined on `PSL`, not on `SL`.
- `diag(e^{t/2}, e^{−t/2})` conjugates `z ↦ z + s` to `z ↦ z + e^t s`, which grows as `t → +∞`;
  so the Möbius translations form the stable subgroup `N⁻`, and their common fixed point `∞` is
  the forward endpoint of the geodesic `t ↦ a_t o`.

*Needs:* §1.2, §1.3; NoncompactQuantumSymmetry Layer 3; KleinianGroups §0.1, §0.2, §1.3;
FuchsianOrbifolds §2.1; Tau Ceti `TauCeti.UpperHalfSpace`, `pslToIsom`,
`realSpinThreeOneEquivSpecialLinear`, `Subgroup.IsCofiniteKleinian`, `Subgroup.IsCofinite`.

### 1.5 Lattices and the frame bundle of `Γ\ℍⁿ`

For a discrete `Γ < G` prove:
- `Γ\G` is Hausdorff, locally compact and second countable, the right action is continuous, and
  the projection `G → Γ\G` is a covering map, `Γ` acting freely on `G` by left multiplication;
  `ℍⁿ → Γ\ℍⁿ` is a covering exactly when `Γ` is torsion free (transported from
  ProbabilisticAndMetricNumberTheory §4.9a's topology of `G ⧸ Γ` through
  `QuotientGroup.quotientRightRelEquivQuotientLeftRel`);
- `Γ` is a lattice iff it has a measurable fundamental domain in `ℍⁿ` of finite `m`-measure, and
  then `vol(Γ\G) = vol(Γ\ℍⁿ)`; the invariant probability `μ_Γ` on `Γ\G` exists, is unique, is
  `m_G` restricted to a fundamental domain and normalized, and is invariant under the right action
  (ProbabilisticAndMetricNumberTheory §4.9a `lattice_invariant_probability_unique`, transported);
- for torsion-free `Γ`, `M = Γ\ℍⁿ` is a complete hyperbolic manifold, `Γ\G` is its oriented
  orthonormal frame bundle with Liouville measure `Λ = vol(SO(n))·vol(Γ\G)·μ_Γ`, and `Γ\G/M` its
  unit tangent
  bundle; `M` has finite volume iff `Γ` is a lattice, and is compact iff `Γ\G` is compact
  (GeometricTopology §7.1);
- injectivity radius: for every compact `Q ⊂ Γ\G` there is `r > 0` such that `h ↦ xh` is injective
  on the `δ`-ball `{δ(h) < r}` for every `x ∈ Q`; for cocompact `Γ` one `r` serves all `x`. For
  `n = 2, 3` and torsion-free `Γ`, `r` is bounded below by `c_Γ e^{−ht(x)}`, where `ht` is the
  height in the cusp neighbourhoods of §4.4 (zero on the compact core), and `c_Γ` depends on `Γ`
  through the shortest closed geodesic in the core;
- finite generation: every cocompact lattice of `G_n`, and every lattice of `G_2` and `G_3`, is
  finitely generated. Route: Macbeath's lemma (if `F ⊂ ℍⁿ` is open and connected, `ΓF = ℍⁿ` and
  `{γ : γF ∩ F ≠ ∅}` is finite, that set generates `Γ`), applied for cocompact `Γ` to a
  neighbourhood of a compact fundamental set, and for `n = 2, 3` to the union of a neighbourhood
  of the compact core and, per cusp class, a horoball intersected with the preimage of a compact
  fundamental set of the cusp stabilizer on its horosphere; the cusps of `Γ\ℍⁿ` come from the
  Margulis lemma for `ℍⁿ` applied to the discrete group `Γ` (GeometricTopology §7.3) and, for
  `n = 2`, from FuchsianOrbifolds §§3.3, 4.1. BallQuotientsAndComplexHyperbolicLattices §6.2 runs
  the same route for complex hyperbolic lattices.

**Checks.**
- `PSL(2, ℤ)` is a non-cocompact lattice in `G_2` (through `ι₂`; ProbabilisticAndMetricNumberTheory
  §4.9b proves that it is a lattice, and FuchsianOrbifolds §2.1 gives its covolume `π/3`), so
  `vol(Γ\G) = π/3`.
- Negative control: `Γ = {1}` is discrete but not a lattice, since `m(ℍⁿ) = ∞`.

*Needs:* §1.3, §1.4; ProbabilisticAndMetricNumberTheory §4.9a; GeometricTopology §§7.1, 7.3;
FuchsianOrbifolds §§3.3, 4.1; Mathlib `Group.FG`, `QuotientGroup.rightRel`,
`QuotientGroup.quotientRightRelEquivQuotientLeftRel`,
`MeasureTheory.IsFundamentalDomain`, `MeasureTheory.QuotientMeasureEqMeasurePreimage`.

### 1.6 The Koopman representation and smooth vectors

Prove that `π_Γ` is a strongly continuous unitary representation of `G` on `L²(Γ\G, μ_Γ)` (Tau
Ceti `lpKoopman` and `isUnitary_lpKoopman` for the right action, with strong continuity by
`continuous_lpKoopman_apply`), preserving `L²₀`, with `L²₀` free of nonzero invariant vectors when
`Γ` is a lattice: ProbabilisticAndMetricNumberTheory §4.9a proves this for its
`scalarLpKoopman 2 μ` on `G ⧸ Γ` with the left action, and the measure-preserving homeomorphism
`QuotientGroup.quotientRightRelEquivQuotientLeftRel` intertwines `π_Γ(h)` with that
representation at `h⁻¹`, so the statement transports. Prove that
every `f ∈ C_c^∞(Γ\G)` and every smooth `f` with all left-invariant derivatives bounded is a
smooth vector (Tau Ceti `ContRepresentation.IsLieSmoothVector`), with
`dπ_Γ(Z) f = Zf` for `Z ∈ 𝔤`; that `π_Γ` is the direct sum of the constants and `L²₀`; and that
the `K`-invariant vectors of `L²(Γ\G)` are the pullbacks of `L²(Γ\ℍⁿ)` (for torsion-free `Γ`, of
`L²(M)`), the `M`-invariant ones those of `L²(Γ\G/M)`.

**Checks.**
- `π_Γ(a_t)` is the Koopman operator of the frame flow: `π_Γ(a_t)f = f ∘ g_t`.
- Negative control: on `L²(Γ\G)` (not `L²₀`) the constant `1` is invariant, so Howe–Moore applies
  only on `L²₀`.

*Needs:* §1.5; ProbabilisticAndMetricNumberTheory §4.9a; Tau Ceti `lpKoopman`,
`isUnitary_lpKoopman`, `continuous_lpKoopman_apply`, `ContRepresentation.IsLieSmoothVector`,
`lieSmoothVectors`.

### Dependencies

Layer 1 uses ProbabilisticAndMetricNumberTheory §4.9a, SpecialFunctionsRankOneSymmetricSpaces
§§2.1–2.2, RealSemisimpleLieGroups §0.4, NoncompactQuantumSymmetry Layer 3, KleinianGroups,
FuchsianOrbifolds, GeometricTopology §7.1 and RiemannianGeometry R4.

## Layer 2: qualitative dynamics

### 2.1 Mixing of the frame, geodesic and horospherical flows

For every lattice `Γ < G` prove:
- matrix coefficients of `π_Γ` on `L²₀` tend to `0` as `g → ∞` in `G`
  (ProbabilisticAndMetricNumberTheory §4.9a `howe_moore`, with the instances of §1.1);
- hence the right action of every closed noncompact subgroup `H` is mixing along `cocompact H` in
  the sense of ClassicalErgodicTheory §1.3 (`MixingVAdd`, multiplicative form): this covers the
  frame flow (`H = A`; as `t → +∞`, `frameFlow_mixing`), and the horocycle flows (`H = N^±`);
- the geodesic flow on `Γ\G/M` with the pushforward of `μ_Γ` is mixing (it is a factor of the
  frame flow, ClassicalErgodicTheory §1.2 factor inheritance), and so is the time-`1` map;
- the frame flow and the horocycle flows are ergodic (ProbabilisticAndMetricNumberTheory §4.9a
  `moore_ergodicity`, or from mixing).

**Checks.**
- On `L²(Γ\G)` the coefficient `⟨π_Γ(a_t)1, 1⟩ = 1` does not tend to `0`, so the restriction to
  `L²₀` is necessary.
- For `n = 2`, `M` is trivial and the frame flow is the geodesic flow of `Γ\ℍ²`.

*Needs:* §1.1, §1.6; ProbabilisticAndMetricNumberTheory §4.9a; ClassicalErgodicTheory §§1.2–1.3.

### 2.2 Mixing of all orders

Prove that the right action of `G` on `(Γ\G, μ_Γ)` is mixing of every order in the sense of
ClassicalErgodicTheory §1.2, and in particular that for every `k ≥ 1` and bounded measurable
`f₀, …, f_k`, `∫ f₀(x) f₁(x a_{t₁}) ⋯ f_k(x a_{t_k}) dμ_Γ → ∏ ∫ fᵢ dμ_Γ` as `t₁` and every gap
`t_{i+1} − t_i` tend to `+∞` (Mozes; for indicator functions, `frameFlow_mixing_allOrders`). Route,
through Ratner's theorem: let `ν` be a weak-* limit of the measures `(x ↦ (x g₀, …, x g_k))_* μ_Γ`
on `(Γ\G)^{k+1}`, `g_i⁻¹g_j → ∞`; each two-dimensional marginal is `μ_Γ ⊗ μ_Γ` by mixing (§2.1), and
the limit is invariant under a one-parameter unipotent subgroup of the diagonal obtained from the
escaping displacements by the Mautner phenomenon. Ratner's measure classification for the lattice
`Γ^{k+1}` in `G^{k+1}` (GeometryOfNumbersAndQuadraticArithmetic §4.2
`ratner_measure_classification`) applied to the ergodic components forces each to be homogeneous;
the marginal conditions and simplicity of `𝔤` force the product measure. A non-escaping subset of
the displacements is handled by induction on `k` using the factor inheritance of
ClassicalErgodicTheory §1.2.

**Checks.**
- Order `1` is §2.1.

*Needs:* §2.1; ClassicalErgodicTheory §1.2; GeometryOfNumbersAndQuadraticArithmetic §4.2.

### 2.3 Local product structure and thickening

Prove the uniform local product structure: there are `r₀ > 0` and `c ≥ 1`, depending on `n`, such
that every `h` with `δ(h) < r₀` is uniquely `h = u⁻ a_s m u⁺`, and also uniquely
`h = u⁺ u⁻ a_s m`, with `u^± ∈ N^±`, `m ∈ M`, all factors `c δ(h)`-close to `1`, and conversely
(§1.2, both big cells). Then prove the thickening lemma, the basic tool of Layers 2, 6 and 7
(Margulis's argument): for `x ∈ Γ\G`, `ψ ∈ C_c(N⁺)` supported in the injectivity radius at `x`,
and a bump `β ≥ 0` on `P = N⁻AM` supported in the `ε`-ball, of integral one for the density of
`m_G` in the coordinates `N⁺ × P`, the function `Ψ(x u⁺ b) = ψ(u⁺) β(b)` (`u⁺ ∈ N⁺`, `b ∈ P`) on
`Γ\G` satisfies, for Lipschitz `f` and `t ≥ 0`,
`|∫_{N⁺} ψ(u) f(x u a_t) du − vol(Γ\G) ∫ Ψ(y) f(y a_t) dμ_Γ(y)| ≤ c ε ‖f‖_1 ∫ |ψ|`.
The stable factor stands to the right of `u⁺`: `x u⁺ b a_t = x u⁺ a_t · (a_{−t} b a_t)`, and
conjugation by `a_t` contracts `N⁻` and fixes `AM`, so `a_{−t} b a_t` stays `cε`-close to `1`
for all `t ≥ 0`, while the density of `m_G` is `1 + O(ε)` on the support. The constant is uniform
for `x` in a compact set, and for all `x` when `Γ`
is cocompact.

**Checks.**
- For `n = 2` the product is `N⁻ A N⁺`, three one-dimensional factors, the classical
  stable–flow–unstable coordinates of the geodesic flow of a hyperbolic surface.

*Needs:* §1.2, §1.5.

### 2.4 Equidistribution of expanding horospheres

For every lattice `Γ`, `x ∈ Γ\G`, `ψ ∈ C_c(N⁺)` and bounded continuous `f`, prove
`∫_{N⁺} ψ(u) f(x u a_t) du → ∫ψ · ∫ f dμ_Γ` as `t → +∞`, uniformly for `x` in compact sets
(`horosphere_equidistribution`). Route: thickening (§2.3) reduces to mixing (§2.1) for Lipschitz
`f`; approximate. Corollary: the pieces of horospheres of `M` through a fixed point, pushed by the
geodesic flow normal to them, equidistribute in `T¹M`.

**Checks.**
- The statement fails for `N⁻` in place of `N⁺`: `x u a_t` with `u ∈ N⁻` stays close to `x a_t`,
  so the averages follow one orbit of the frame flow.

*Needs:* §2.1, §2.3.

### 2.5 Unique ergodicity of horospherical flows on compact quotients

For cocompact `Γ`, prove that every Borel probability on `Γ\G` invariant under the right action of
`N⁺` is `μ_Γ` (`horosphericalFlow_uniquelyErgodic`), and the same for `N⁻` (Furstenberg for `n = 2`;
Bowen and Veech for every `n`), and that the ball averages `vol(B_R)⁻¹ ∫_{B_R} f(x u) du` over
Euclidean balls of `N⁺ ≅ ℝ^{n−1}` converge to `∫ f dμ_Γ` uniformly in `x` for continuous `f`. Route:
the conjugation `a_t B_{e^t} a_{−t} = B_1` (from `a_t u⁺(v) a_{−t} = u⁺(e^{−t}v)`) turns a ball
average at `x` into the horosphere average of §2.4 at `x a_{−t}`, whose convergence is uniform in
`x` on the compact space; an invariant probability `ν` is then the average of these, so `ν = μ_Γ`
(ClassicalErgodicTheory §5.1, for an `ℝ^{n−1}` action in place of a map).

**Checks.**
- Negative control: for `Γ = PSL(2, ℤ)` the horocycle flow has periodic orbits (the closed
  horocycles around the cusp), whose invariant measures differ from `μ_Γ`, so cocompactness is
  needed.

*Needs:* §2.4; ClassicalErgodicTheory §5.1.

### 2.6 The wavefront lemma; equidistribution of spheres and of totally geodesic orbits

Prove the wavefront lemma (Eskin–McMullen, Theorem 3.1): for every neighbourhood `U` of `1` in `G`
there is a neighbourhood `V` of `1` with `V k a_t ⊂ K a_t U` for all `k ∈ K` and `t ≥ 0`. Route:
near `1`, `G = K · (A M N⁻)` (§1.2), so `k⁻¹ v k = k₁ b` with `k₁ ∈ K` and `b ∈ AMN⁻` small, and
`a_{−t} b a_t` stays in a fixed small neighbourhood because conjugation by `a_{−t}` contracts `N⁻`
and fixes `AM`. Prove the analogue `H V c_t ⊂ H c_t U` for all `t ≥ 0`, for the symmetric
subgroups `H = H_k` below and their normal boosts `c_t`. Route: the involution `σ(g) = s g s⁻¹`,
`s = diag(1_{k+1}, −1_{n−k})`, fixes `H` and inverts `c_t`, so it maps the eigenspaces of
`ad X_{k+1}` with eigenvalue `−λ` onto those with eigenvalue `λ`; hence `𝔤 = 𝔥 + 𝔭_c`, with `𝔭_c`
the sum of the eigenspaces with eigenvalue `≥ 0`, near `1` every `v` is `h₁ b` with `h₁ ∈ H` and
`b` small in the subgroup with Lie algebra `𝔭_c`, and `h v c_t = h h₁ c_t (c_{−t} b c_t)` with
`c_{−t} b c_t` in a fixed small neighbourhood. Then prove, for every lattice `Γ`, `x = Γg`:
- *spheres*: `∫_K f(x k a_t) dk → ∫ f dμ_Γ` as `t → ∞` for bounded continuous `f`
  (`sphere_equidistribution`); on `M` the spheres of radius `t` about a point, with their
  normalized area, equidistribute;
- *totally geodesic orbits*: for `1 ≤ k ≤ n − 1` let `H = H_k = SO₀(k, 1) × SO(n − k)`, block
  diagonal on the first `k + 1` and the last `n − k` coordinates: the identity component of the
  stabilizer of the totally geodesic `ℍᵏ = ℍⁿ ∩ span(e₀, …, e_k)`, and of the fixed group of `σ`,
  so a symmetric subgroup. Let `c_t = exp(t X_{k+1})` be the boost normal to `ℍᵏ`, and suppose
  `Γ ∩ gHg⁻¹` is a lattice in `gHg⁻¹`; then the orbit `x H` is closed, carries an `H`-invariant
  probability `ν`, and `∫ f(y c_t) dν(y) → ∫ f dμ_Γ` as `t → ∞` (Eskin–McMullen, Theorem 1.2,
  for affine symmetric subgroups; Duke–Rudnick–Sarnak). For `n = 3`, `k = 2` (`H_2 = SO₀(2, 1)`)
  these are closed totally geodesic surfaces pushed off by the normal geodesic flow; for `k = 1`
  (`H_1 = AM`), `x H` is the set of frames whose first vector is tangent to a closed geodesic, and
  `x H c_t` the set of frames at distance `t` from it whose second vector is the outward normal.
  This is `totallyGeodesic_equidistribution`, stated after conjugating by an element of `K` that
  carries `e_{k+1}` to `e₁` and `span(e₁, …, e_k)` to `span(e_{n−k+1}, …, e_n)`, so that `c_t`
  becomes `a_t` and `H_k` becomes `symmetricSubgroup n k`.

Route: thicken in the directions transverse to `K` (resp. `H`) by the wavefront lemma and apply
mixing (§2.1).

**Checks.**
- For `n = 2`, `K`-orbits are circles in `T¹ℍ²` over a point; the sphere averages are averages
  over unit vectors at `x` flowed for time `t`.
- Negative control (the factor `SO(n − k)`): for `n = 3`, `k = 1` the statement fails with `A` in
  place of `H_1 = AM`. Through `ι₃`, `Γ = PSL(2, ℤ[i])` contains `PSL(2, ℤ)`, a lattice in a
  conjugate `g L g⁻¹` of `L = SO₀(2, 1)` on the first three coordinates; a hyperbolic element of it
  gives `x = Γ g l`, `l ∈ L`, with `x A` closed, but `A` and `c_t` lie in `L`, so `x A c_t` stays
  in the closed `μ_Γ`-null orbit `Γ g L` for every `t`.
- Negative control (the side of `V`): `V H ⊂ H U` fails for small `U`, since `H` is not compact.
  For `n = 2`, `H = A`, a rotation `v ∈ K` by an angle `ε ≠ 0` moves `a_s o` to distance
  `arsinh(sinh s · sin ε) → ∞` from the geodesic `A o`, while `H U o` stays within bounded distance
  of it; so the analogue has `V` to the right of `H`.

*Needs:* §2.1, §2.3.

### 2.7 Counting lattice points

For every lattice `Γ < G` and `x, y ∈ ℍⁿ`, prove
`#{γ ∈ Γ : d(x, γ y) ≤ R} ~ vol(B_R) / vol(Γ\ℍⁿ)` as `R → ∞`, where
`vol(B_R) = ω_{n−1} ∫_0^R sinh^{n−1} s ds` is `ballVolume` (Eskin–McMullen, Theorem 1.4 with
`H = K`, the balls being well rounded in the sense of their Proposition 1.3; Lax–Phillips). This
is `card_dist_le_div_ballVolume_tendsto`, with `vol(Γ\ℍⁿ)` the volume of a fundamental domain.
Route: put `F_R(g₁, g₂) = Σ_γ 1_{B_R}(d(g₁ o, γ g₂ o))`; integrate against bumps in `x` and `y`
and unfold: the result is `⟨π_Γ(·)P_x, P_y⟩` integrated over the ball, with `P` the periodized
bumps; §2.6 (spheres) gives the main term, and the bumps are removed by the well-roundedness of the
balls (`vol(B_{R+ε})/vol(B_R) → e^{(n−1)ε}` uniformly).

**Checks.**
- For `n = 2` and `Γ = PSL(2, ℤ)`, `vol(Γ\ℍ²) = π/3` and `vol(B_R) = 2π(cosh R − 1)`, so the count
  is `~ 6(cosh R − 1) ~ 3 e^R`; elements are counted, so the stabilizer of `i` of order `2`
  doubles the count of orbit points when `x = y = i`.

*Needs:* §1.5, §2.6; SpecialFunctionsRankOneSymmetricSpaces §2.2.

### Dependencies

Layer 2 uses Layer 1, ProbabilisticAndMetricNumberTheory §4.9a, ClassicalErgodicTheory §§1.2,
1.3, 5.1 and GeometryOfNumbersAndQuadraticArithmetic §4.2 (2.2 only).

## Layer 3: `K`-invariant vectors and the spherical spectral gap

This layer holds for every `n ≥ 2` and every strongly continuous unitary representation `π` of `G`
on a separable complex Hilbert space `H`; `H^K` is its space of `K`-invariant vectors and `P_K`
the projection onto it.

### 3.1 Spherical spectral measures

Prove the Godement–Bochner theorem for the Gel'fand pair `(G, K)`: for every `v ∈ H^K` there is a
unique finite positive Borel measure `μ_v` on the set `Σ = ℝ_{≥0} ∪ i(0, ρ]` of spectral
parameters of the bounded positive-definite spherical functions such that
`⟨π(g)v, v⟩ = ∫_Σ φ_λ(g) dμ_v(λ)` for all `g`, with `μ_v(Σ) = ‖v‖²`; and polarization gives
complex measures `μ_{v,w}` with `|μ_{v,w}|(B) ≤ μ_v(B)^{1/2} μ_w(B)^{1/2}`. Route: the operators
`P_K π(f) P_K`, `f ∈ C_c(K\G/K)`, generate a commutative C*-subalgebra `𝒜` of `B(H^K)`
(commutativity from the Gel'fand pair, SpecialFunctionsRankOneSymmetricSpaces §2.5); by
Mathlib's `gelfandStarTransform` and the Riesz–Markov theorem, `⟨a v, v⟩ = ∫ â dμ_v` on the
character space; every character `χ` of `𝒜` is `χ(P_K π(f) P_K) = ∫ f φ dm_G` for a bounded
positive-definite spherical function `φ` (SpecialFunctionsGroupModels §5.2–5.3), and these are
the `φ_λ`, `λ ∈ Σ` (SpecialFunctionsRankOneSymmetricSpaces §§3.2–3.3, which also include the
trivial `φ_{−iρ} = 1` at `λ = iρ`; identify `λ` with `−λ`); finally
`P_K π(g) P_K = lim P_K π(f_j) P_K` weakly for bi-`K`-invariant approximate identities `f_j`
concentrating on `KgK`.

**Checks.**
- For the trivial representation `μ_v = ‖v‖² δ_{iρ}`.
- For `π = π_λ` the spherical principal series and `v = 1`, `μ_v = δ_λ`
  (SpecialFunctionsRankOneSymmetricSpaces §3.4).

*Needs:* SpecialFunctionsRankOneSymmetricSpaces §§2.5, 3.2–3.4; SpecialFunctionsGroupModels
§§5.1–5.3; Mathlib `gelfandStarTransform`, `MeasureTheory.Measure` (Riesz–Markov).

### 3.2 The Casimir form and the spherical gap

For `v ∈ H^K ∩ H^∞` prove `Σᵢ ‖dπ(Xᵢ)v‖² = ∫_Σ (λ² + ρ²) dμ_v(λ)` (differentiate the spherical
expansion twice at `g = 1`, using `Δφ_λ = −(λ² + ρ²)φ_λ` and that `Σ Xᵢ²` acts on right
`K`-invariant functions as `Δ`). For `c ≥ 0`, say that `π` has *spherical gap* `c` if
`c ‖v‖² ≤ Σᵢ ‖dπ(Xᵢ)v‖²` for every `v ∈ H^K ∩ H^∞`, and prove: `π` has spherical gap `c` iff for
every `v ∈ H^K`, `μ_v` is carried by
`{λ ∈ Σ : λ² + ρ² ≥ c}`. For `0 < c ≤ ρ²` and `σ₀ = √(ρ² − c)` this set is
`ℝ_{≥0} ∪ i(0, σ₀]`; in particular `H^G = 0` when `c > 0`. Route: `K`-invariant smooth vectors
`π(f)v`, `f ∈ C_c^∞(K\G/K)`, are dense in `H^K` and their spectral measures are `|Sf|² μ_v`.

**Checks.**
- The trivial representation has spherical gap `0` and no spherical gap `c > 0`.
- The complementary series `π_{−iσ}` has spherical gap `ρ² − σ²` and no larger one; the principal
  series `π_λ`, `λ ∈ ℝ`, has spherical gap `ρ² + λ²`.

*Needs:* §1.1, §3.1; SpecialFunctionsRankOneSymmetricSpaces §2.3; Tau Ceti `lieSmoothVectors`,
`lieDerivative`.

### 3.3 Decay of `K`-invariant coefficients

Prove the bounds on spherical functions: `|φ_λ(a_t)| ≤ Ξ(a_t)` for `λ ∈ ℝ` (the bound by the
imaginary part of SpecialFunctionsRankOneSymmetricSpaces §0.4, at `(α, β) = (n/2 − 1, −1/2)`);
`0 < φ_{−iσ}(a_t) ≤ φ_{−iσ₀}(a_t)` for `0 ≤ σ ≤ σ₀ < ρ`; `Ξ(a_t) ≤ C_n (1 + |t|) e^{−ρ|t|}`; and
`φ_{−iσ₀}(a_t) ≤ C_n(σ₀) e^{−(ρ−σ₀)|t|}` for `σ₀ > 0` (from the asymptotics of §0.3 there, at
`Im λ = −σ₀ < 0`). Route for the middle two: Harish-Chandra's integral (§3.1 there) gives
`φ_{−iσ}(a_t) = ∫ [a_t o, b̃]^{−(σ+ρ)} db` over the boundary sphere, with a positive integrand
convex in `σ`, and `φ_λ = φ_{−λ}` (§3.2 there), so `σ ↦ φ_{−iσ}(a_t)` is positive, even and
convex, hence nondecreasing in `|σ|`; `Ξ(a_t)` is this integral at `σ = 0`, estimated directly
from `[a_t o, b̃] = e^{−t} + 2 sinh t sin²(θ/2)`, `θ` the angle between `b` and `e₁`. Then prove:
if `π` has spherical gap `ρ² − σ₀²` with `0 ≤ σ₀ < ρ`, then for all `v, w ∈ H^K` and `g ∈ G`,
`|⟨π(g)v, w⟩| ≤ φ_{−iσ₀}(g) ‖v‖ ‖w‖`, which is at most
`C_n(σ₀)(1 + d(o, go)) e^{−(ρ−σ₀) d(o, go)} ‖v‖ ‖w‖`.

**Checks.**
- `n = 3`: `φ_λ(a_t) = sin(λt)/(λ sinh t)`, `Ξ(a_t) = t/sinh t`,
  `φ_{−iσ}(a_t) = sinh(σt)/(σ sinh t)`; the bound `Ξ(a_t) ≤ 2(1 + t)e^{−t}` holds for `t ≥ 0`.
- Negative control: `φ_{−iρ} = 1` does not decay, so `σ₀ < ρ` is necessary.

*Needs:* §3.2; SpecialFunctionsRankOneSymmetricSpaces §§0.3–0.4, 3.1–3.3.

### 3.4 The Herz bound on `L²(ℍⁿ)`

Prove: for `K`-invariant `F₁, F₂ ∈ L²(ℍⁿ, m)` and `g ∈ G`,
`|∫ F₁(g⁻¹x) conj(F₂(x)) dm(x)| ≤ Ξ(g) ‖F₁‖ ‖F₂‖`. Route: the spherical transform is unitary on
radial functions (SpecialFunctionsRankOneSymmetricSpaces §4.1), the left side is
`C_n |∫_0^∞ φ_λ(g) SF₁(λ) conj(SF₂(λ)) |c(λ)|⁻² dλ|`, and `|φ_λ(g)| ≤ Ξ(g)` for real `λ` (§3.3);
Cauchy–Schwarz and Plancherel finish. Equivalently, the quasi-regular representation on
`L²(ℍⁿ)` has spherical gap `ρ²`.

**Checks.**
- At `g = 1` the bound is Cauchy–Schwarz, since `Ξ(1) = 1`.

*Needs:* §3.3; SpecialFunctionsRankOneSymmetricSpaces §4.1.

### Dependencies

Layer 3 uses §1.1 and SpecialFunctionsRankOneSymmetricSpaces and SpecialFunctionsGroupModels as
listed.

## Layer 4: the spectral gap of hyperbolic manifolds

### 4.1 The Casimir form on `L²(Γ\G)^K` is the Dirichlet form of `Γ\ℍⁿ`

For a lattice `Γ` and smooth `K`-invariant `f = F ∘ (Γg ↦ Γ g o)` on `Γ\G` prove
`Σᵢ ‖Xᵢ f‖²_{L²(μ_Γ)} = vol(Γ\ℍⁿ)⁻¹ ∫_{Γ\ℍⁿ} |∇F|² dm` (the `Xᵢ`-derivatives of `f` at `g` are the
components of `∇F(go)` in the frame `g`, §1.3). Conclude: if `Γ` is torsion free and
`λ₁(Γ\ℍⁿ) > 0`, then `π_Γ` on `L²₀(Γ\G)` has spherical gap `min(λ₁, ρ²)`, i.e. `ρ² − σ₀²` with
`σ₀ = σ₀(λ₁)`; the density of smooth `F` with `F, |∇F| ∈ L²` in `H¹`, for complete `M`, gives the
needed approximation.

**Checks.**
- For `F` constant both sides vanish; the mean-zero condition in `λ₁` corresponds to `L²₀`.

*Needs:* §1.3, §1.6, §3.2; Tau Ceti `TauCeti.Manifold.laplaceBeltrami`.

### 4.2 Closed manifolds

For a closed connected hyperbolic manifold `M = Γ\ℍⁿ`, `n ≥ 2`, prove `λ₁(M) > 0`, from
RiemannianGeometry R5c's first positive eigenvalue of `Δ⁺` with its Rayleigh characterization
(`exists_pos_laplaceBeltrami_eigenvalue_isLeast`), extended from smooth mean-zero `F` to `H¹` by
density.

*Needs:* §4.1; RiemannianGeometry R5c.

### 4.3 The Hardy inequality on a cusp

Let `E = T × [0, ∞)` with `T` a compact flat `(n − 1)`-manifold and metric `dr² + e^{−2r} g_T`
(volume `e^{−(n−1)r} dr dvol_T`). Prove, for smooth `F` with compact support in `E` vanishing near
`r = 0`: (i) `∫_E |∂_r F|² ≥ ρ² ∫_E |F|²` (the one-dimensional Hardy inequality
`∫_0^∞ |u'|² e^{−2ρr} dr ≥ ρ² ∫_0^∞ |u|² e^{−2ρr} dr` for `u(0) = 0`, by writing
`u = e^{ρr} w` and integrating by parts; for `C¹` functions `u` of compact support this is
`hardy_cusp`); (ii) for `F` with `∫_T F(·, r) = 0` for every `r`,
`∫_E |∇F|² ≥ λ₁(T) ∫_E e^{2r} |F|²` with `λ₁(T) > 0` the first eigenvalue of the flat torus `T`
(the Poincaré inequality of `T` in each slice, with `|∇_T F|²_{g} = e^{2r}|∇_T F|²_{g_T}`; `Γ`
preserves orientation, so every cusp section is a torus: a circle for `n = 2`, where this is
Parseval, and a closed flat 2-torus for `n = 3`, where it is RiemannianGeometry R5c's Rayleigh
characterization of the first positive eigenvalue); (iii) the tail estimate: for `F ∈ H¹(E)` and
every `R ≥ 1`,
`∫_{r ≥ R} |F|² ≤ C [(ρ⁻² + ρ⁻¹ + λ₁(T)⁻¹ e^{−2R}) ∫_E |∇F|² + e^{−2ρR} ‖F‖²_{H¹(0 ≤ r ≤ 1)}]`,
with `C` depending only on `n` and `vol(T)`. Route for (iii): write `F = u + F'` with `u(r)` the
mean of `F(·, r)` over `T` (the zero Fourier mode) and `F'` of mean zero in each slice; (ii)
bounds the tail of `F'` by `λ₁(T)⁻¹ e^{−2R} ∫_E |∇F|²`. Split `u = u(R) + (u − u(R))` on
`[R, ∞)`: (i), shifted to `[R, ∞)`, bounds `∫_R^∞ |u − u(R)|² e^{−2ρr}` by
`ρ⁻² ∫_R^∞ |u'|² e^{−2ρr}`; Cauchy–Schwarz on `[1, R]` gives
`|u(R)|² e^{−2ρR} ≤ 2|u(1)|² e^{−2ρR} + ρ⁻¹ ∫_1^R |u'|² e^{−2ρr}`, and
`∫_R^∞ |u(R)|² e^{−2ρr} = (2ρ)⁻¹ |u(R)|² e^{−2ρR}`; the trace inequality on `[0, 1]` bounds
`|u(1)|² ≤ C ‖F‖²_{H¹(0 ≤ r ≤ 1)}`. The tail tends to `0` as `R → ∞` uniformly on sets of `F`
with `∫_E |∇F|²` small and `‖F‖_{H¹}` bounded, which is what §4.4 uses.

**Checks.**
- `ρ²` in (i) cannot be improved: `u(r) = r e^{ρr}` cut off at large `r` has Rayleigh quotient
  tending to `ρ²`; `ρ² = (n − 1)²/4` is the bottom of the essential spectrum of a cusp.

*Needs:* RiemannianGeometry R5c; Mathlib `integral_mul_deriv_eq_deriv_mul` (integration by
parts), `tsum_sq_fourierCoeff` (Parseval on the circle).

### 4.4 Finite-area surfaces and finite-volume 3-manifolds

For `n = 2, 3` and `M = Γ\ℍⁿ` connected, complete, of finite volume, prove `λ₁(M) > 0`. With
§4.2 this is `exists_pos_mul_integral_sq_sub_average_le`, stated for a connected manifold whose
metric is Tau Ceti's `HyperbolicMetric`: such a manifold is a quotient of `ℍⁿ` (GeometricTopology
§7.1), and a non-orientable one reduces to its orientation double cover, whose `λ₁` is at most
`λ₁(M)` since pullback preserves the mean and the Rayleigh quotient. Use the thick–thin
decomposition: `M` is a compact core `M_c` (a compact manifold with boundary) together
with finitely many disjoint cusps `E_j ≅ T_j × [0, ∞)` with the metric of §4.3 (GeometricTopology
§7.3 for `n = 3`; FuchsianOrbifolds §§3.3, 4.1 for `n = 2`, `T_j` a circle). Define the height
`ht(x)` as `r` on the cusps and `0` on `M_c`. Route by contradiction: if `F_k ∈ H¹`, `F̄_k = 0`,
`‖F_k‖ = 1`, `‖∇F_k‖ → 0`, then by §4.3 (iii) applied to `F_k` on each cusp the mass of `F_k`
above height `R` is at most `C(‖∇F_k‖² + e^{−2ρR})`, small for `R` and `k` large; on
`{ht ≤ R + 1}`, a relatively compact domain with smooth boundary (horospherical tori), Rellich
compactness of RiemannianGeometry R5c's carrier `W^{1,2}(D)` in `L²(D)` (PDE §1.6 in boundary
charts) gives an `L²`-convergent subsequence, whose limit `F` has `∇F = 0`, so is constant, has
mean `0` and norm `1`: a contradiction. Also prove the height profile used by Layers 6 and 7:
`vol{ht ≥ h} ≤ C_M e^{−(n−1)h}`.

**Checks.**
- For `PSL(2, ℤ)\ℍ²` the bottom of the spectrum on `L²₀` is `λ₁ = 1/4 = ρ²`: the continuous
  spectrum starts at `1/4`, and every cusp form eigenvalue is at least `3π²/2 > 1/4` (MaassForms
  `levelOne_eigenvalue_ge`); so `σ₀ = 0` there, the tempered case.

*Needs:* §4.1, §4.3; GeometricTopology §§7.1, 7.3; FuchsianOrbifolds §§3.3, 4.1;
RiemannianGeometry R5c; PDE §1.6; Tau Ceti `TauCeti.HyperbolicMetric`, `TauCeti.riemannianVolume`,
`TauCeti.Manifold.mgradient`.

### 4.5 Finite-index subgroups; arithmetic examples

Prove: if `Γ' ≤ Γ` has finite index then pullback along the projection `p : Γ'\G → Γ\G` embeds
`L²₀(Γ\G)` isometrically and `G`-equivariantly into `L²₀(Γ'\G)` (`p_*μ_{Γ'}` is a `G`-invariant
probability on `Γ\G`, hence `μ_Γ` by §1.5), so a spherical gap of `π_{Γ'}` on `L²₀(Γ'\G)` is one of
`π_Γ` on `L²₀(Γ\G)`. Prove that every lattice `Γ` of `G_2` or `G_3`, and every cocompact lattice of
`G_n`, is virtually torsion free: it is finitely generated (§1.5) and lies in `GL(n + 1, ℝ)`, so
Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices §6.3, `selberg_lemma`, characteristic
`0`) gives a torsion-free normal subgroup of finite index. Conclude: for every lattice `Γ` in `G_2`
or `G_3`, and every cocompact lattice in `G_n`, `π_Γ` on `L²₀` has spherical gap `ρ² − σ₀²` for some
`σ₀ < ρ` (§4.4, resp. §4.2, for a torsion-free subgroup of finite index, then the embedding above).

**Checks.**
- For a congruence subgroup `Γ ≤ SL(2, ℤ)`, CongruenceSpectralGap §5.3
  (`congruence_eigenvalue_bound`, `λ ≥ 21/100`) gives `σ₀ ≤ √(1/4 − 21/100) = 1/5 < ρ = 1/2`;
  §4.4 alone gives only some `σ₀ < 1/2`.

*Needs:* §1.5, §4.1, §4.2, §4.4; BallQuotientsAndComplexHyperbolicLattices §6.3.

### Dependencies

Layer 4 uses Layers 1 and 3, RiemannianGeometry R5c, GeometricTopology §7.3, FuchsianOrbifolds
§§3.3, 4.1, PDE §1.6 and BallQuotientsAndComplexHyperbolicLattices §6.3.

## Layer 5: uniform decay for `n = 2, 3`

Throughout, `n ∈ {2, 3}`. Representations of `G_2 ≅ PSL(2, ℝ)` and `G_3 ≅ PSL(2, ℂ)` are those of
`SL(2, ℝ)` and `SL(2, ℂ)` trivial on `−1`, through §1.4; NoncompactQuantumSymmetry's
classifications are used in that form.

### 5.1 `K`-types and the `K`-Sobolev norm

The irreducible representations of `K` are, for `n = 2`, the characters `τ_ℓ`, `ℓ ∈ ℤ`
(dimension `1`, `Ω_K = ℓ²`), and for `n = 3`, the `τ_ℓ`, `ℓ ≥ 0`, of dimension `2ℓ + 1` with
`Ω_K = ℓ(ℓ + 1)`. For a unitary `π` write `v = Σ_τ v_τ` (the `K`-isotypic decomposition, Tau
Ceti's `K`-finite vectors and NoncompactQuantumSymmetry Layer 3's projectors `P_τ`). Prove the
summation lemma: for `v` with `S(v) < ∞`,
`Σ_τ (dim τ)^{1/2} (1 + |ℓ_τ|)^{ρ} ‖v_τ‖ ≤ C_n S(v)` (Cauchy–Schwarz against
`Σ_τ dim τ (1 + |ℓ|)^{2ρ}(1 + Ω_K(τ))^{−4}`, finite for `n = 2, 3`), and that `S(v) < ∞` for smooth
vectors.

*Needs:* §1.1; NoncompactQuantumSymmetry Layer 3; Tau Ceti `IsKFinite`, `kFiniteSubmodule`.

### 5.2 The domination principle

Prove: let `(X, ν)` be a measure space, `π` a unitary representation on a closed subspace of
`L²(X, ν; V)` (`V` a finite-dimensional Hilbert space), and `π₀` a unitary representation on
`L²(X, ν)` that preserves nonnegative functions, with `‖(π(g)f)(x)‖_V ≤ (π₀(g)‖f‖_V)(x)` a.e. If
`h₀ ≥ 0` is a `π₀(K)`-invariant unit vector and `‖f_i‖_V ≤ c_i h₀` pointwise, then
`|⟨π(g)f₁, f₂⟩| ≤ c₁ c₂ ⟨π₀(g)h₀, h₀⟩`. Also prove the `K`-finite sup bound: if `K` acts
transitively on `X` (as `K/M`) and `f` lies in a `K`-invariant subspace of dimension `d` of a
representation induced from a unitary representation of `M`, then
`sup ‖f‖_V ≤ d^{1/2} ‖f‖_{L²(K/M)}` (`Σ_i ‖e_i(x)‖²` over an orthonormal basis is `K`-invariant,
hence constant, equal to `d`). Finally prove the positive-kernel form: let `(X, ν)` be a
probability space and `π` a representation on functions on `X` of the form
`(π(g)F)(x) = c(g, x) F(g⁻¹·x)` with `c > 0` (a positive cocycle times composition), unitary for
a Hermitian form `⟨F, F'⟩_A = ∫∫ k(x, y) F(y) conj(F'(x)) dν dν` whose kernel `k ≥ 0` is
pointwise nonnegative. Then for bounded `F₁, F₂`,
`|⟨π(g)F₁, F₂⟩_A| ≤ ⟨π(g)|F₁|, |F₂|⟩_A ≤ sup|F₁| sup|F₂| ⟨π(g)1, 1⟩_A`, both inequalities
because every factor in the double integral is nonnegative.

*Needs:* none beyond Mathlib (`MeasureTheory.Lp`, `inner`).

### 5.3 Principal series

For the unitary principal series of `G_3` (NoncompactQuantumSymmetry Layer 7, `M4.Lorentz`,
parameters `(m, iν)` with `m` even, transported by `ι₃`) and of `G_2` (spherical principal series
of SpecialFunctionsRankOneSymmetricSpaces §3.4), realize them in the compact picture on
`L²(K ×_M χ_m)`, where NoncompactQuantumSymmetry's label `m` is the character
`diag(e^{iθ}, e^{−iθ}) ↦ e^{imθ}` of the diagonal of `SU(2)`; under `ι₃`, `M ≅ SO(2)` is the
image of `diag(e^{iθ/2}, e^{−iθ/2})`, so `χ_m` is the character of `M` of index `m/2`. Prove, by
§5.2 with `π₀ = π_0` the spherical principal series at `λ = 0` and
`h₀ = 1` (`⟨π_0(g)1, 1⟩ = Ξ(g)`): for `K`-isotypic `v, w` of types `τ, τ'`,
`|⟨π(g)v, w⟩| ≤ (dim τ dim τ')^{1/2} Ξ(g) ‖v‖ ‖w‖`. Identify this compact picture with
NoncompactQuantumSymmetry's carrier by its stated intertwiner.

**Checks.**
- For `m = 0`, `ν = 0`, `v = w = 1` the bound is an equality.

*Needs:* §3.3, §5.1, §5.2; SpecialFunctionsRankOneSymmetricSpaces §3.4; NoncompactQuantumSymmetry
Layer 7.

### 5.4 Complementary series

For `0 < σ < ρ` and `π_{−iσ}` realized as in SpecialFunctionsRankOneSymmetricSpaces §3.4 on
functions on `S^{n−1}` with the invariant form `⟨A F, F'⟩` of positive kernel
`c_σ |b − b'|^{−2(ρ−σ)}`, normalized by `A1 = 1`: prove (Funk–Hecke) that `A` acts on spherical
harmonics of degree `ℓ` by `a_ℓ(σ) = Γ(ℓ + ρ − σ) Γ(ρ + σ) / (Γ(ℓ + ρ + σ) Γ(ρ − σ))`, and
`a_ℓ(σ) ≥ c_n(σ₀) (1 + ℓ)^{−2σ₀}` for `σ ≤ σ₀ < ρ`. The action is a positive cocycle (a power
of the Poisson kernel) times composition, so the positive-kernel form of §5.2 gives
`|⟨π_{−iσ}(g)Y, Y'⟩_A| ≤ sup|Y| sup|Y'| φ_{−iσ}(g)`; for `Y` of degree `ℓ`, the `K`-finite sup
bound of §5.2 and Funk–Hecke give `sup|Y| ≤ (dim τ_ℓ)^{1/2} ‖Y‖_{L²}` and
`‖Y‖_{L²} = a_ℓ(σ)^{−1/2} ‖Y‖_A`. Hence, for `K`-isotypic `v, w` of degrees `ℓ, ℓ'`,
`|⟨π_{−iσ}(g)v, w⟩|` is at most
`C_n(σ₀) (dim τ_ℓ dim τ_{ℓ'})^{1/2} (1 + ℓ)^{σ₀} (1 + ℓ')^{σ₀} φ_{−iσ}(g) ‖v‖ ‖w‖`.

**Checks.**
- `a_0(σ) = 1`, and `a_ℓ(σ) → 1` as `σ → 0` for each `ℓ`, recovering the principal series norm.
- `n = 2`, `ℓ = 1`: `a_1(σ) = (1/2 − σ)/(1/2 + σ)`, which tends to `0` as `σ → 1/2`, so the
  constant cannot be uniform up to `σ = ρ`.

*Needs:* §3.3, §5.2; SpecialFunctionsRankOneSymmetricSpaces §3.4; RiemannianGeometry Layer 8
(spherical harmonics); SpecialFunctionsGamma (the Gamma function).

### 5.5 Discrete series of `PSL(2, ℝ)`

For the discrete series `D_k^±` of `SL(2, ℝ)` with `k ≥ 2` even (those trivial on `−1`;
NoncompactQuantumSymmetry Layer 7, `M4.SL2R`; Tau Ceti's
`holomorphicDiscreteSeriesContRepresentation`), realize `D_k^+` on the weighted Bergman space of
the disc with norm `∫ |f|² (1 − |z|²)^{k−2} dA`; the map `f ↦ f·(1 − |z|²)^{k/2}` is an isometry
into `L²(ℍ², m)` intertwining `|D_k(g)f|` with the quasi-regular action on `|F|`; `K`-weight
vectors are monomials, whose moduli are radial. Prove by §3.4:
`|⟨D_k^±(g)v, w⟩| ≤ Ξ(g) ‖v‖ ‖w‖` for weight vectors `v, w`.

**Checks.**
- For the lowest weight vector `v` of `D_k^+`, `|⟨D_k(a_t)v, v⟩| = (cosh(t/2))^{−k}`, which
  decays like `e^{−kt/2}`, faster than `Ξ(a_t) ~ c t e^{−t/2}` for `k ≥ 2`.

*Needs:* §3.4; NoncompactQuantumSymmetry Layer 7; Tau Ceti
`holomorphicDiscreteSeriesContRepresentation`.

### 5.6 The uniform bound over the nontrivial dual

Prove: for every irreducible unitary representation `π` of `G_n` (`n = 2, 3`) other than the
trivial one and the complementary series `π_{−iσ}` with `σ > σ₀`, and `K`-isotypic `v, w` of
degrees `ℓ, ℓ'`, `|⟨π(a_t)v, w⟩|` is at most
`C_n(σ₀) (dim τ_ℓ dim τ_{ℓ'})^{1/2} (1 + |ℓ|)^{ρ} (1 + |ℓ'|)^{ρ} (1 + |t|) e^{−(ρ−σ₀)|t|} ‖v‖ ‖w‖`.
Route: NoncompactQuantumSymmetry Layer 7's classification (`M4.SL2R` and `M4.Endpoints`), restricted
to representations trivial on `−1`, lists every such `π` as a unitary principal series (§5.3), a
complementary series with `σ ≤ σ₀` (§5.4) or, for `n = 2`, a discrete series `D_k^±`, `k ≥ 2` even
(§5.5); combine with §3.3.

**Checks.**
- The limits of discrete series `D_1^±` and the odd principal series are nontrivial on `−1`, so
  do not occur for `G_2`.

*Needs:* §§5.3–5.5; NoncompactQuantumSymmetry Layer 7.

### 5.7 Decay for representations with a spherical gap

Prove: for `n = 2, 3`, `0 ≤ σ₀ < ρ`, and every strongly continuous unitary representation `π` of
`G_n` on a separable Hilbert space with spherical gap `ρ² − σ₀²`, and all `v, w` with
`S(v), S(w) < ∞`,
`|⟨π(a_t)v, w⟩| ≤ C_n(σ₀) (1 + |t|) e^{−(ρ−σ₀)|t|} S(v) S(w)`.
Route: decompose `π ≅ ∫^⊕ π_ζ ⊗ 1_{m(ζ)} dμ(ζ)` over the unitary dual (NoncompactQuantumSymmetry
Layer 5, `M2.TypeIDisintegration`, with `G_n` CCR by NoncompactQuantumSymmetry Layer 3); the closed
Casimir decomposes fibrewise (`M2.DerivedDI`), so the spherical gap forces `μ`-almost every fibre
with a `K`-fixed vector to have Casimir eigenvalue `≥ ρ² − σ₀²` (a positive-measure set of
violating fibres yields, from measurable `K`-fixed unit sections, a `K`-invariant vector violating
the gap), hence to be neither trivial nor `π_{−iσ}` with `σ > σ₀` (these are the irreducibles with
`K`-fixed vectors and small Casimir, §3.2 Checks). The fibre maps `v ↦ v_ζ` commute with `K`, so
`(v_τ)_ζ = (v_ζ)_τ`; apply §5.6 fibrewise to each pair of `K`-types, integrate with
Cauchy–Schwarz, and sum with §5.1.

**Checks.**
- On `L²(G_n)` (the regular representation) the gap holds with `σ₀ = 0`, and the bound is of
  exactly the Cowling–Haagerup–Howe order, since `Ξ(a_t) ≍ (1 + |t|) e^{−ρ|t|}`.

*Needs:* §3.2, §5.1, §5.6; NoncompactQuantumSymmetry Layers 3, 5.

### Dependencies

Layer 5 uses Layers 1 and 3, NoncompactQuantumSymmetry Layers 3, 5 and 7, and
SpecialFunctionsRankOneSymmetricSpaces §3.4.

## Layer 6: exponential mixing and effective equidistribution

### 6.1 Exponential mixing in Sobolev form

For `n = 2, 3` and every lattice `Γ < G_n` (cocompact or not), with
`σ₀ = σ₀(Γ) < ρ` from §4.5, prove: for `f, g ∈ L²(Γ\G)` with finite `K`-Sobolev norms,
`|corr_t(f, g)| ≤ C_n(σ₀) (1 + |t|) e^{−(ρ−σ₀)|t|} S(f₀) S(g₀)`, from §5.7 applied to `π_Γ` on
`L²₀`. For every `n` and every `K`-invariant `f, g` (functions on `Γ\ℍⁿ`) with `Γ` cocompact or
(`n = 2, 3`) any lattice, the spherical gap coming from §4.5, prove the same with `S` replaced by
the `L²` norm and the constant of §3.3.

*Needs:* §4.5, §5.7, §3.3.

### 6.2 Exponential mixing for Hölder and `C¹` functions

For `n = 2, 3`, every lattice `Γ < G_n` and `θ ∈ (0, 1]`, prove: there are `C, q > 0` (`q` depending
only on `n`, `θ` and `σ₀(Γ)`) such that for all `f, g : Γ\G → ℂ` with `‖f‖_θ, ‖g‖_θ < ∞` and all
`t ∈ ℝ`, `|∫ f(x a_t) conj(g(x)) dμ_Γ − ∫f dμ_Γ · conj(∫g dμ_Γ)| ≤ C e^{−q|t|} ‖f‖_θ ‖g‖_θ`
(`exponential_mixing_holder`). Route: convolve on the right with a smooth bump `β_ε` on `G` of
radius `ε`: `‖f − f ∗ β_ε‖_∞ ≤ c ε^θ ‖f‖_θ` and `S(f ∗ β_ε) ≤ c ε^{−4} ‖f‖₂` (`(1 + Ω_K)²` has order
four, and each derivative falling on `β_ε` costs `ε^{−1}` in `L¹(G)`); apply §6.1 to both smoothed
functions, so the main error is `C(1 + |t|) e^{−(ρ−σ₀)|t|} ε^{−8}`, and take
`ε = e^{−(ρ−σ₀)|t|/(8 + θ)}`: every `q < (ρ − σ₀)θ/(8 + θ)` works.
Corollaries:
- *(Kahn–Markovic, Theorem 4.2.)* For a closed hyperbolic 3-manifold `M = Γ\ℍ³` and `C¹`
  functions `ψ, φ` on the frame bundle `F(M) = Γ\PSL(2, ℂ)` with Liouville measure `Λ`,
  `|Λ(F(M)) ∫ (g_r^*ψ) φ dΛ − ∫ψ dΛ ∫φ dΛ| ≤ C e^{−q|r|}` with `C` depending only on the `C¹`
  norms; the Hölder version is the Remark after it. Both sides scale by the square of any
  rescaling of `Λ`, so the statement does not depend on the normalization.
- *(Cusped form.)* The same for every complete finite-volume hyperbolic 3-manifold, with `C`
  depending only on `M` and the `C¹` (or Hölder) norms of `ψ, φ`, not on their supports. This is
  the input of the counting of §7.5, which Kahn–Wright's surface subgroup paper quotes in its §3
  from their *Counting connections in a locally symmetric space* (Theorem 3.11 there); the
  surface subgroup paper applies no mixing statement directly. Cooper–Futer use no mixing on
  cusped manifolds: they apply the closed Kahn–Markovic theorem after Dehn filling (their
  Theorem 1.5 and its proof).
- *(Ehrenpreis paper, Appendix 2.)* For a closed hyperbolic surface `S`, the geodesic flow on
  `T¹S = Γ\PSL(2, ℝ)` satisfies
  `|∫ ((g_t)_*α) f dμ_Γ − ∫α dμ_Γ ∫f dμ_Γ| ≤ C e^{−qt} ‖α‖_{C¹} ‖f‖_{C¹}` (the paper's `Λ`
  normalized to total mass `1`, which is `μ_Γ`), the form used in the proof of Theorem 11.1 there;
  also the "uniform mixing for uniformly `C^∞` functions" in the proof of their Lemma 3.1 (the
  Connection Lemma).

**Checks.**
- `t ≤ 0` is covered: `a_{−t} = w a_t w⁻¹` with `w ∈ K` (rotation by `π` in the `(e₁, e₂)`-plane),
  and `S` is `K`-invariant.
- Negative control: without the spectral gap no uniform rate exists; for the sequence of
  congruence covers this is uniform (§4.5 Check), for a sequence of covers with `λ₁ → 0` it is not.

*Needs:* §6.1; §1.5; §4.5.

### 6.3 Effective equidistribution of horospheres and spheres

For `n = 2, 3` and `Γ` as in §6.2 prove: there are `C, δ > 0` and `k` such that for `x ∈ Γ\G`,
`ψ ∈ C_c^∞(N⁺)` supported in the unit ball, `f` with `‖f‖_1 < ∞`, and `t ≥ 0`,
`|∫_{N⁺} ψ(u) f(x u a_t) du − ∫ψ ∫f dμ_Γ| ≤ C e^{−δt} e^{k·ht(x)} ‖ψ‖_{C^k} ‖f‖_1`, with `ht` the
height of §1.5 (zero for cocompact `Γ`). Route: thickening (§2.3) with `ε = e^{−δ' t}` and
§6.2. Prove the analogue for spheres `∫_K f(x k a_t) dk` for every `n` when `f` is `K`-invariant
and `Γ` cocompact (from §6.1's spherical case), and for all Lipschitz `f` when `n = 2, 3`.

*Needs:* §2.3, §6.2.

### 6.4 Effective lattice point counting

For `Γ` cocompact (any `n`), or `n = 2, 3` and `Γ` any lattice, prove: there is
`δ > 0` with `#{γ ∈ Γ : d(x, γy) ≤ R} = vol(B_R)/vol(Γ\ℍⁿ) + O(e^{(n−1)(1−δ)R})`, the implied
constant uniform for `x, y` in compact sets (for fixed `x, y`,
`card_dist_le_sub_ballVolume_isBigO`). Route: §2.7's smoothing with bumps of radius
`e^{−δ'R}` and the spherical decay §6.1 in place of §2.6.

**Checks.**
- For `PSL(2, ℤ)` the main term is `6(cosh R − 1)`; Selberg's error `O(e^{2R/3})` corresponds to
  `δ = 1/3`, and the smoothing method gives some smaller `δ`.

*Needs:* §2.7, §6.1.

### Dependencies

Layer 6 uses Layers 2–5.

## Layer 7: connections, orthogeodesics and closed geodesics

### 7.1 Unfolding: connections as correlations

Prove: for a discrete `Γ`, `ψ₁, ψ₂ ∈ C_c(G)`, their periodizations
`Pψ(Γg) = Σ_γ ψ(γg)` and `t ∈ ℝ`,
`vol(Γ\G) ∫_{Γ\G} Pψ₁(x a_t) Pψ₂(x) dμ_Γ(x) = Σ_{γ ∈ Γ} ∫_G ψ₁(γ g a_t) ψ₂(g) dm_G(g)`.
When `ψ₁`, `ψ₂` are supported in sets on which the projections are injective, the `γ`-th term is
the contribution of the geodesic segments of length `t` in the homotopy class `γ` from the support
of `ψ₂` to that of `ψ₁`: each term is a "connection". This is the unfolding behind Kahn–Markovic
§4.4 (`a(F₁, F₂) = Σ_γ a_γ(F₁, F₂)`) and the Margulis argument of Kahn–Wright §3.

*Needs:* §1.5; Mathlib `QuotientGroup.integral_eq_integral_automorphize`.

### 7.2 Frame connections

For `n = 2, 3` and `Γ` as in §6.2, frames `F₁, F₂ ∈ Γ\G` and `ε` below the injectivity radius at
`F₁, F₂`, let `f_F` be the pullback to `F` of a fixed nonnegative `C¹` bump on `G` supported in the
`ε`-ball with `∫ f dm_G = 1`. Prove:
`vol(Γ\G) ⟨π_Γ(a_t) f_{F₁}, f_{F₂}⟩ = vol(Γ\G)⁻¹ · (1 + O(e^{−qt}))` uniformly in `F₁, F₂` in a
compact set (in all of `Γ\G` for cocompact `Γ`), the `O` depending on `ε` and `ht(Fᵢ)` as in §6.3.
This is Kahn–Markovic Lemma 4.4 for closed 3-manifolds (with their pre-flow by `r/4`, which only
changes the bumps), and its finite-volume form. For `n = 2` and a closed surface `S`, deduce the
Connection Lemma (Ehrenpreis paper, Lemma 3.1): for every `ε > 0` there is `L₀` such that for
`L > L₀` and all `(p, u), (q, v) ∈ T¹S`, the set `Conn_{ε,L}((p, u), (q, v))` of unit-speed geodesic
segments from `p` to `q` of length within `ε` of `L` whose initial and terminal directions are
within angle `ε` of `u` and `v` has at least `e^{L−L₀}` elements. Route: the `γ`-terms of §7.1 with
nonzero contribution are distinct connections, each contributing at most `K(ε) e^{−L}` (the volume
of the set of `ε`-shadowing vectors), while the sum tends to `vol(Γ\G)⁻¹`.

*Needs:* §6.2, §7.1.

### 7.3 Equidistribution of normal flows of geodesic arcs

For `n = 2`: for a closed hyperbolic surface `S`, a unit-speed geodesic arc `α` and its unit
normal field `α̂`, prove (Ehrenpreis paper, Theorem 11.1) that for `C¹` functions `f` on `T¹S`,
`|a⁻¹ ∫_0^a f(g_t α̂(s)) ds − ∫ f dΛ| ≤ C e^{−qt/5}(1 + a⁻¹) ‖f‖_{C¹}` for `a ≥ C₁e^{−qt}`, `Λ`
normalized (that is, `μ_Γ`), the homogeneous form obtained by applying the printed bound to
`f/‖f‖_{C¹}`; and its consequence Theorem 11.2 for counting the crossings of `g_t α̂` with a small
transversal surface. For `n = 3`: let `M` be complete of finite volume, `γ` a closed geodesic of
`M` and `N¹(γ)` its unit normal bundle, the frames `ν = (p, u, γ'(p))` with `p` on `γ` and
`u ⊥ γ'(p)`, with the measure `ds dθ` of arc length and angle. Prove: there are `C, q > 0`
depending only on `M` such that for every such `γ`, every `C¹` function `ψ` on `N¹(γ)` supported
over an arc of `γ` of length at most `1` (all of `γ` when `ℓ(γ) ≤ 1`) whose points have height at
most `q t`, every bounded `C¹` function `f` on `F(M)` and every `t ≥ 0`,
`|∫_{N¹(γ)} ψ(ν) f(ν a_t) ds dθ − ∫ψ ds dθ · ∫ f dμ_Γ| ≤ C e^{−qt} ‖ψ‖_{C¹} ‖f‖_{C¹}`, with
`‖ψ‖_{C¹}` the sum of the suprema of `|ψ|`, `|∂_s ψ|` and `|∂_θ ψ|`. A partition of unity along `γ`
gives the bound `C e^{−qt}(1 + ℓ) ‖ψ‖_{C¹} ‖f‖_{C¹}` when the arc has length `ℓ`. The height
condition is on the support of `ψ`, as in the hypothesis of Kahn–Wright Theorem 3.2 on the heights
of the feet on `γ₀, γ₁` (§7.5), which this bound serves. Route: thicken the arc in the `N⁻AM`
directions and the missing unstable direction (§2.3, the factorization Lemmas 11.1–11.2 of the
Ehrenpreis paper), then §6.2; for `n = 3`, `N¹(γ)` is a closed orbit of a conjugate of `AM`,
transverse to `N⁻AM`, and the bumps have radius below the injectivity radius `c_Γ e^{−qt}` at
height at most `qt` (§1.5), with §6.2 in its cusped form.

**Checks.**
- Negative control (the height condition sits on `ψ`): let `M` have a cusp, `p ∈ Γ` parabolic and
  `g ∈ Γ` not fixing the fixed point of `p`. The closed geodesic `γ_k` of `p^k g` has length
  `2 log k + O(1)`, and only arcs of total length `O(h + 1)` of it lie below height `h`. A frame
  at height `h` pushed for time `t` stays above height `h − t`, so for fixed `t` and `f ≥ 0`
  supported below height `1` with `∫ f dμ_Γ > 0`, the average of `f(ν a_t)` over all of `N¹(γ_k)`
  tends to `0` as `k → ∞`: no rate uniform in `γ` holds when only `f` is restricted.

*Needs:* §1.5, §2.3, §4.4 (heights), §6.2.

### 7.4 Orthogeodesics between short arcs on surfaces

For a closed hyperbolic surface `S` and oriented geodesic arcs `A`, `B` of lengths `a`, `b`, let
`Conn_{A,B}(L₀, L₁)` be the geodesic segments of length in `[L₀, L₁]` from the right side of `A`
to the left side of `B`, orthogonal to both. Prove (Ehrenpreis paper, Theorem 3.2, proved there as
Theorem 11.3, which states it with `δ = e^{−qL/40}`, the same statement after renaming `q`; both
print `χ(S)` where the positive count needs `|χ(S)|`):
there are `C, q > 0` depending only on `S` such that for `δ = e^{−qL}` and
`a = b = δ²`, `#Conn_{A,B}(L, L + δ²) = (8π²|χ(S)|)⁻¹ δ⁶ e^L (1 + O(δ))`. Equivalently the count is
`a b h cosh L / Λ(T¹S)(1 + O(δ))` with `h = δ²` and `Λ(T¹S) = 2π·area(S) = 4π²|χ(S)|`. Route: §7.3
with bump functions `f^±` squeezing the indicator of the target strip.

**Checks.**
- The constants agree: `a b h cosh L/(4π²|χ|) = δ⁶ e^L/(8π²|χ|)·(1 + O(e^{−2L}))`.

*Needs:* §7.3.

### 7.5 Connections between closed geodesics in 3-manifolds

Let `M = Γ\ℍ³` be complete of finite volume, `γ₀, γ₁` oriented closed geodesics. A connection is a
geodesic segment `α` meeting `γ₀` and `γ₁` orthogonally at its ends; it determines
`I(α) = (n₀(α), n₁(α), w(α)) ∈ I(γ₀, γ₁) = N¹(γ₀) × N¹(γ₁) × ℂ/2πiℤ`, with `nᵢ` the inward unit
normals at the feet and `w = ℓ(α) + iθ(α)`, `θ` the angle between the tangent of `γ₁` and the
parallel transport of the tangent of `γ₀` along `α`. Give `I(γ₀, γ₁)` the measure
`ds₀ dθ₀ ds₁ dθ₁ dθ · e^{2ℓ} dℓ` (unnormalized arc length and angle on each `N¹(γᵢ)`, and angle
`dθ` on `ℝ/2πℤ`) and the product metric. Kahn–Wright's text calls the measure on the first three
coordinates "normalized to total measure 1"; read literally that conflicts with the constant
`32π²`, since the count must scale with `ℓ(γ₀) ℓ(γ₁)`. The statement below uses the unnormalized
measure, for which `32π²` is the right constant. Prove (Kahn–Wright, Theorem 3.2, first part,
which they quote from their *Counting connections in a locally symmetric space*, Theorem 3.11; they
omit the proof of the second part, which follows that of their Lemma 3.1): there is `q > 0`
depending on `Γ` such that, when `R⁻` is large, for `A ⊂ I(γ₀, γ₁)` with `ℓ ≥ R⁻` on `A` and the
heights of the corresponding points of `γ₀, γ₁` at most `qR⁻`, and `η = e^{−qR⁻}`, the number `n(A)`
of connections with `I(α) ∈ A` satisfies `(1 − η)|N_{−η}(A)| ≤ 32π² n(A) vol(M) ≤ (1 + η)|N_η(A)|`,
with `N_{±η}` the outer and inner `η`-neighbourhoods. Route: §7.1 with bumps on `F(M)` around the
frames of `N¹(γ₀)` and `N¹(γ₁)`; §7.3; the constant is `Λ(F(M)) = 8π² vol(M)` times the factor `4`
from `cosh ℓ sinh ℓ ~ e^{2ℓ}/4`.

**Checks.**
- The constant `32π² = 4·8π²`, with `Λ(F(M)) = 8π² vol(M)` as pinned in Conventions; a heuristic
  count gives the same `4·4π·2π`.

*Needs:* §7.1, §7.3; §4.4 (heights).

### 7.6 Cusp excursions

For `n = 2, 3` and `M = Γ\ℍⁿ` complete, of finite volume, with `Γ` torsion free, prove: (i) an
a-priori bound: the number of geodesic segments of length at most `L` that start and end
orthogonally on a given horosphere cross-section of a cusp, or on given closed geodesics `γ₀, γ₁`,
is at most `C e^{(n−1)L}`, with `C` depending on `M` and the lengths (packing of the lifts in
`ℍⁿ`, using the volume growth of §1.2); (ii) the number of closed geodesics of length at most `T`
reaching height at least `h` is at most `C(M) e^{(n−1)(T − h)}`, and for `n = 3` the same bound
`C(Γ, ε) e^{4R − 2h}` holds for the `(R, ε)`-good closed geodesics (complex length within `2ε` of
`2R`); (iii) for `n = 3` the number of connections (§7.5) with `I(α)` in a set `A` of unit diameter
and with an intermediate cusp excursion of height at least `h` is at most `C(Γ) R⁺ e^{2R⁺ − 2h}`,
`R⁺` the supremum of `ℓ` on `A` (Kahn–Wright, Theorem 3.2, second part). Route for (ii) and (iii)
(Kahn–Wright, proof of Lemma 3.1): replace an excursion above height `h` by the orthogeodesic from
the horosphere at height `0` to itself followed by the straight segment in the horoball; the cusp
group gives at most `C e^{(n−1)h}` choices of the exit point given the entry point, and (i) bounds
the orthogeodesics of length at most `T − 2h + C`.

*Needs:* §1.2, §4.4.

### 7.7 Closed geodesics with holonomy

For `n = 2, 3` and `M` as in §7.6 prove Margulis's count: the number of closed geodesics of length
at most `T` is `~ e^{(n−1)T}/((n−1)T)`; and for `n = 3` the number of closed geodesics with complex
length `ℓ + iθ` in `[T, T + ε] × J` (`J ⊂ ℝ/2πℤ` an interval) is
`~ (|J|/2π) ∫_T^{T+ε} e^{2s}/s ds`. In particular the number of `(R, ε)`-good closed geodesics is
`≍ e^{4R}/R`, and with §7.6 (ii) the fraction of them reaching height `h` is at most
`C(Γ, ε) R e^{−2h}` (Kahn–Wright, Lemma 3.1, and (3.1.1) there). Route (Margulis's argument, with
a growing height cutoff): the closing lemma (a frame `x` with `x a_T` close to `x` lies close to a
periodic orbit of the frame flow of period close to `T`, with the holonomy read from the
`M`-component of the local product structure, §2.3). By §7.6 (ii), the closed geodesics of length
at most `T` reaching height `h` number at most `C e^{(n−1)(T−h)}`, a fraction `C T e^{−(n−1)h}`
of the main term; this is small only when `h` grows with `T` (a typical closed geodesic of length
`T` reaches height about `log T/(n − 1)`). So take `h(T) = 2 log T/(n − 1)`, making that fraction
`O(T⁻¹)`, and count the returns below height `h(T)` in flow boxes of size `ε(T) = T^{−c}`,
`c ≥ 2/(n − 1)`, which
lie within the injectivity radius `c_Γ e^{−h(T)}` (§1.5), by the effective estimates of §§6.2–6.3,
whose errors `e^{−δT} e^{k h(T)} ε(T)^{−k'}` are polynomial in `T` times `e^{−δT}`, hence
negligible.

**Checks.**
- `n = 2`: the count is `~ e^T/T`, the prime geodesic theorem of a hyperbolic surface.

*Needs:* §1.5, §2.3, §6.2, §6.3, §7.6.

### Dependencies

Layer 7 uses Layers 2, 4 and 6.

## Downstream consumers

- **SurfaceSubgroupsOfHyperbolicThreeManifolds**, for the good-pants constructions of surface
  subgroups: the isomorphism `PSL(2, ℂ) ≅ SO₀(3, 1)` and lattices with their frame bundles (§§1.4,
  1.5), the height function of the cusps (§4.4), exponential mixing (§6.2), effective
  equidistribution (§6.3) and the connection counts of Layer 7 (§§7.1–7.7). The Kahn–Markovic
  theorem consumes §6.2 (Theorem 4.2) and §7.2 (Lemma 4.4) for closed 3-manifolds; the Ehrenpreis
  conjecture consumes §6.2 (surfaces), §7.3 and §7.4; the cusped surface subgroup and ubiquity
  theorems consume §6.2 (cusped form), §§7.5–7.7. Cooper–Futer's ubiquity in cusped manifolds
  consumes only the closed case.
- **GeometricallyFiniteKleinianGroups** uses the counting of lattice points (§2.7), for the critical
  exponent of lattices.
- **GeometricConvergenceOfHyperbolicManifolds** uses the finite generation of lattices (§1.5).
- GeometryOfNumbersAndQuadraticArithmetic and ProbabilisticAndMetricNumberTheory can take the
  effective equidistribution and counting of §§6.3–6.4 for `PSL(2, ℤ)`.
- QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §4.1 applies the Cowling–Haagerup–Howe
  bound to pairs of `K`-types of tempered representations; for `PSL(2, ℝ)` and `PSL(2, ℂ)` it can
  take that bound from §5.3 (principal series) and §5.5 (discrete series).

## Scope and ownership

This roadmap owns the dynamics of the right actions of `A`, `N^±` and `G` on `Γ\SO₀(n, 1)` for
lattices `Γ`: the frame-bundle dictionary (§§1.3–1.5), mixing of all orders, thickening,
equidistribution of horospheres, spheres and totally geodesic orbits, unique ergodicity on compact
quotients, lattice point counting (Layer 2); the spherical spectral theory of unitary
representations of `SO₀(n, 1)` (Layer 3); the Poincaré inequality of closed hyperbolic manifolds
in every dimension and of finite-volume ones in dimensions 2 and 3 (Layer 4); uniform decay of
matrix coefficients for `PSL(2, ℝ)` and `PSL(2, ℂ)` (Layer 5); exponential mixing, effective
equidistribution and counting (Layer 6); and connection, orthogeodesic and closed-geodesic counts
(Layer 7).

Left to other roadmaps:
- ProbabilisticAndMetricNumberTheory §4.9a: Howe–Moore, Moore ergodicity, unimodularity and
  uniqueness of the invariant probability on lattice quotients; §4.9b: `SL(2, ℤ)` and Mahler.
- GeometryOfNumbersAndQuadraticArithmetic §4.2: Ratner's theorems and nondivergence of unipotent
  flows, used in §2.2.
- NoncompactQuantumSymmetry: the unitary duals of `SL(2, ℝ)` and `SL(2, ℂ)` with classification and
  exhaustion (Layer 7), CCR and admissibility (Layer 3), direct integrals (Layer 5).
- SpecialFunctionsRankOneSymmetricSpaces: `ℍⁿ`, `SO₀(n, 1)`, spherical functions, the spherical
  principal and complementary series and the spherical transform.
- ClassicalErgodicTheory: the definitions of mixing, mixing of all orders, correlations and rates
  (§§1.2, 1.3, 3.6); HyperbolicDynamicsAndThermodynamicFormalism §9.3: geodesic flows in negative
  curvature are Anosov.
- AutomorphicSpectralTheory and MaassForms: Eisenstein series and the continuous spectrum; the
  route here avoids them (the spectral gap comes from the Poincaré inequality of Layer 4).
  AutomorphicSpectralTheory §4.7 decomposes `L²(Γ\G)` discretely for cocompact `Γ`.
- CongruenceSpectralGap and MaassForms: arithmetic eigenvalue bounds, used only in Checks.

Not treated here: quantitative decay of non-`K`-invariant coefficients of `SO₀(n, 1)` for `n ≥ 4`
(which needs the non-spherical complementary series and spectral gaps for the Hodge Laplacian on
forms); the spectral gap of non-compact finite-volume quotients for `n ≥ 4`; Dani's
classification of horospherical invariant measures on non-compact quotients; Dolgopyat's method
and variable curvature; the Bernoulli property; Patterson–Sullivan theory and infinite-volume
quotients; the good pants, their measures and matching.

## Exact supplier contracts

### From Mathlib

- `Matrix.SpecialLinearGroup`, `NormedSpace.exp`; used in §1.1.
- `QuotientGroup.rightRel`, `QuotientGroup.quotientRightRelEquivQuotientLeftRel`; Conventions,
  §1.5.
- `MeasureTheory.Measure.haar`, `MeasureTheory.Measure.IsHaarMeasure`,
  `MeasureTheory.IsFundamentalDomain`, `MeasureTheory.QuotientMeasureEqMeasurePreimage`,
  `QuotientGroup.integral_eq_integral_automorphize`; §§1.2, 1.5, 7.1.
- `gelfandStarTransform` (commutative Gel'fand–Naimark) and the Riesz–Markov–Kakutani theorem
  (`MeasureTheory` `RealRMK`); §3.1.
- `UpperHalfPlane`, its `SL(2, ℝ)` action and `IsIsometricSMul`; §1.4.
- `integral_mul_deriv_eq_deriv_mul`; §4.3. `Real.cosh`, `Real.sinh`, `Real.arcosh`,
  `Real.Gamma`; throughout.

### From Tau Ceti

- `TauCeti/Geometry/Lie/Subgroup/LieGroup.lean`: `TauCeti.lieGroup_chartedSpaceOfIsSliceChart`;
  `TauCeti/Geometry/Lie/Subgroup/Comap.lean` (Lie algebra of a closed subgroup); §1.1.
- `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/UpperHalfSpace/` (`TauCeti.UpperHalfSpace`,
  `Mobius/Isometry.lean` `pslToIsom`); `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/
  Covolume.lean` (`Subgroup.IsCofiniteKleinian`); `TauCeti/Analysis/Complex/Fuchsian/Covolume.lean`
  (`Subgroup.IsCofinite`); `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Real/ThreeOne.lean`
  (`realSpinThreeOneEquivSpecialLinear`); §1.4.
- `TauCeti/RepresentationTheory/Continuous/LpKoopman.lean` (`lpKoopman`, `isUnitary_lpKoopman`,
  `continuous_lpKoopman_apply`); `Unitary/Basic.lean` (`ContRepresentation.IsUnitary`);
  `LieSmoothVector.lean` (`ContRepresentation.IsLieSmoothVector`, `lieSmoothVectors`,
  `lieDerivative`); `KFinite.lean` (`IsKFinite`, `kFiniteSubmodule`); §§1.6, 3.2, 5.1.
- `TauCeti/Analysis/Complex/UpperHalfPlane/DiscreteSeries/Continuous.lean`
  (`holomorphicDiscreteSeriesContRepresentation`); §5.5.
- `TauCeti/Geometry/Manifold/Riemannian/Laplacian.lean` (`TauCeti.Manifold.laplaceBeltrami`);
  §4.1. `TauCeti.IsFiniteVolumeHyperbolic`; `Hyperbolic.lean` (`TauCeti.HyperbolicMetric`, a
  complete smooth metric of constant curvature `−1`), `VolumeDensity/Volume.lean`
  (`TauCeti.riemannianVolume`), `Gradient/Basic.lean` (`TauCeti.Manifold.mgradient`); §4.4.

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

- §4.9a: the topology of `G ⧸ Γ`, `lattice_invariant_probability_unique`,
  `lattice_quotient_ergodic`, the Koopman representation on `L²₀` without invariant vectors,
  `howe_moore` (connected Lie group, finite centre, simple Lie algebra; coefficients vanish at
  infinity on representations without invariant vectors), `moore_ergodicity`; §§1.5, 1.6, 2.1.
- §4.9b: `SL(2, ℤ)` is a lattice in `SL(2, ℝ)` (`modularQuotient_existsUnique_invariant`); Checks
  only.

### From TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces

- Conventions and §2.1: `lorentz`, `hyperboloid`, `basePoint`, `hyperbolicDist`, `lorentzGroup`,
  `rotationSubgroup`, `orbitMap`, the Cartan decomposition. §2.2: `hyperboloidChart`,
  `hyperbolicMeasure`, `sphereArea`, `lintegral_hyperbolicMeasure_radial`,
  `lintegral_hyperbolicMeasure_horospherical`. §2.3: `hyperbolicLaplacian`. §2.5:
  `isGelfandPair_lorentzGroup`. §§0.3–0.4: the asymptotics (`tendsto_jacobiFunction_mul_exp`) and
  the bound by the imaginary part (`norm_jacobiFunction_le`) of `jacobiFunction`. §3.1:
  Harish-Chandra's integral (`sphericalFunction_eq_average`). §§3.2–3.3: `sphericalFunction`,
  `φ_λ = φ_{−λ}` (`sphericalFunction_comp_orbitMap_eq_iff`), positive definiteness exactly for
  `λ ∈ ℝ ∪ i[−ρ, ρ]`. §3.4: the spherical principal and complementary series with the kernel
  `|b − b'|^{2(iλ−ρ)}`. §4.1: `sphericalTransform_plancherel` and the unitary extension.

### From TauCetiRoadmap.NoncompactQuantumSymmetry

- Layer 3 (M0): admissibility, `K`-type projectors, CCR of `SL(2, ℝ)`, `SL(2, ℂ)`,
  `SO₀(1, 2)`, `SO₀(3, 1)`; `M0.RealLorentzExport` (the congruence map `SL(2, ℂ) → SO₀(3, 1)`);
  §§1.4, 5.1, 5.7.
- Layer 5 (M2): `M2.TypeIDisintegration` (direct-integral decomposition of a representation of a
  separable GCR C*-algebra over its standard Borel dual) and `M2.DerivedDI` (closed derived
  operators decompose fibrewise); §5.7.
- Layer 7 (M4): `M4.SL2R` (the `SL(2, ℝ)` dual, Bargmann), `M4.Lorentz` (principal and
  complementary series of `SL(2, ℂ)`), `M4.Endpoints` (classification and exhaustion of the
  `SL(2, ℂ)` dual); §§5.3, 5.5, 5.6.

### From TauCetiRoadmap.SpecialFunctionsGroupModels

- §§5.1–5.3: Gel'fand pairs, bi-invariant convolution, spherical functions and the spherical
  transform, positive-definite spherical functions as coefficients; §3.1.

### From TauCetiRoadmap.ClassicalErgodicTheory

- §1.2 (mixing of all orders, configuration filter, factor inheritance), §1.3 (`MixingVAdd`),
  §3.6 (`flowCorrelation`), §5.1 (`UniquelyErgodic`); Layer 2 and Conventions.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §4.2: `ratner_measure_classification` (connected linear semisimple group, lattice, subgroup
  generated by one-parameter unipotent subgroups; every ergodic invariant probability is
  homogeneous); §2.2.

### From TauCetiRoadmap.GeometricTopology

- §7.1: complete hyperbolic manifolds as `Γ\ℍⁿ`, isometries acting simply transitively on
  orthonormal frames, volumes by fundamental domains; §§1.3, 1.5. §7.3: the Margulis lemma for
  `ℍⁿ`, the thick–thin decomposition and cusps `F × [0, ∞)` with metric `dt² + e^{−2t} ds²` of
  finite-volume hyperbolic 3-manifolds; §§1.5, 4.4.

### From TauCetiRoadmap.FuchsianOrbifolds

- §2.1 (hyperbolic metric, area, covolume), §3.3 (horodiscs), §4.1 (cusp neighbourhoods); §§1.4,
  1.5, 4.4.

### From TauCetiRoadmap.KleinianGroups

- §§0.1–0.2 (Möbius action, isometries), §1.3 (covolume, `IsCofinite`); §1.4.

### From TauCetiRoadmap.RiemannianGeometry

- R4 (R4.7: hyperboloid model, geodesics, `O⁺(n, 1)`); §1.3. R5c:
  `exists_pos_laplaceBeltrami_eigenvalue_isLeast` and its Rayleigh characterization, for closed
  hyperbolic manifolds and flat tori; the carrier `W^{1,2}(D)` on relatively compact smooth
  domains; §§4.2–4.4. Layer 8: spherical harmonics; §5.4.

### From TauCetiRoadmap.RealSemisimpleLieGroups

- §0.4: the matrix realization of `𝔰𝔬(p, q)` and its Killing form; §1.1.

### From TauCetiRoadmap.PDE

- §1.6 (A6): the bounded trace and Rellich compactness, in boundary charts; §§4.3–4.4.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §6.3: `selberg_lemma`, in its torsion-free form over a field of characteristic `0`; §4.5. §6.2:
  the Macbeath route to finite generation, followed in §1.5 for real hyperbolic lattices.

### From TauCetiRoadmap.SpecialFunctionsGamma

- The Gamma function and its ratio asymptotics; §5.4.

## References

- J. Kahn and V. Markovic, *Immersing almost geodesic surfaces in a closed hyperbolic three
  manifold*, Ann. of Math. 175 (2012), 1127–1190, arXiv:0910.5501; §4.4, Theorem 4.2 and the
  Remark after it, Definitions 4.1–4.2, Lemma 4.4.
- J. Kahn and V. Markovic, *The good pants homology and the Ehrenpreis conjecture*, Ann. of Math.
  182 (2015), 1–72, arXiv:1101.1330; Lemma 3.1 (the Connection Lemma), Theorem 3.2, Appendix 2
  (Theorems 11.1–11.3, Lemmas 11.1–11.2).
- J. Kahn and A. Wright, *Nearly Fuchsian surface subgroups of finite covolume Kleinian groups*,
  Duke Math. J. 170 (2021), arXiv:1809.07211; §3, Lemma 3.1, (3.1.1), Theorem 3.2.
- J. Kahn and A. Wright, *Counting connections in a locally symmetric space*, preprint;
  Theorem 3.11.
- D. Cooper and D. Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic 3-manifolds*,
  Geom. Topol. 23 (2019), arXiv:1705.02890; Theorems 1.1, 1.5.
- C. C. Moore, *Exponential decay of correlation coefficients for geodesic flows*, in *Group
  representations, ergodic theory, operator algebras, and mathematical physics*, MSRI Publ. 6
  (1987), 163–181.
- A. Eskin and C. McMullen, *Mixing, counting, and equidistribution in Lie groups*, Duke Math. J.
  71 (1993), 181–209; Theorem 1.1 (mixing), Theorem 1.2 (equidistribution of translates),
  Proposition 1.3 (well-roundedness), Theorem 1.4 (counting), Theorem 3.1 (wavefront lemma).
- S. Mozes, *Mixing of all orders of Lie groups actions*, Invent. Math. 107 (1992), 235–241.
- M. Cowling, U. Haagerup and R. Howe, *Almost L² matrix coefficients*, J. reine angew. Math. 387
  (1988), 97–110.
- G. A. Margulis, *On some aspects of the theory of Anosov systems*, Springer, 2004 (thesis, 1970;
  closed geodesics).
- M. Ratner, *The rate of mixing for geodesic and horocycle flows*, Ergodic Theory Dynam. Systems 7
  (1987), 267–288.
- M. Einsiedler and T. Ward, *Ergodic Theory with a view towards Number Theory*, Springer GTM 259
  (2011), Chapter 11.
- P. Lax and R. Phillips, *The asymptotic distribution of lattice points in Euclidean and
  non-Euclidean spaces*, J. Funct. Anal. 46 (1982), 280–350.
