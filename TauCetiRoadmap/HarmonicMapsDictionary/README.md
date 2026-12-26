# Roadmap: harmonic maps, a dictionary

**Summary.** This roadmap states the objects that research on harmonic maps uses to state its
theorems, in the generality those theorems need, with computed examples that fix every
normalisation: the energy of maps between Riemannian manifolds and into metric spaces, equivariant
maps, the tension field, harmonic maps into Riemannian manifolds, Hadamard spaces and ℝ-trees, the
Hopf differential and area of maps from surfaces, minimal maps, the second variation and the energy
index, stationary and free-boundary harmonic maps, the spectral index, the harmonic map heat flow,
ℤ/2 harmonic 1-forms, and the regular set of a harmonic map into an ℝ-tree.

Four statements show what the definitions say.

1. **Tension and criticality.** A C² map u : (M, g) → (N, h) between Riemannian manifolds without
   boundary is critical for E(u) = ½∫|du|² dv_g under compactly supported variations exactly when
   its tension field τ(u) = tr_g ∇du vanishes. Into the unit sphere S^k ⊂ ℝ^(k+1), τ(u) = Δ_g u + |du|² u, so
   the identity of the round Sⁿ is harmonic.
2. **Area and the Hopf differential.** For a C¹ map f from an open subset of ℂ into a Riemannian
   manifold, with e = ½|df|² and Hopf differential φ dz², the area density is √(e² − 4|φ|²). So
   Area(f) ≤ E(f). Equality holds when f is weakly conformal and, if E(f) is finite, only then.
3. **The Korevaar–Schoen normalisation.** With the constant c_n = n/ω_(n−1), the Korevaar–Schoen
   density of a C¹ map from a Riemannian n-manifold into a Riemannian manifold, read as a metric
   space, is |du|². Near each regular point of a harmonic map u into an ℝ-tree, taken in its
   continuous representative, u = ι ∘ f with ι an isometric embedding of an interval and f
   harmonic, and |∇u| = |df|. The same holds for every continuous map into a complete metric space
   that minimizes energy under compactly supported perturbations.
4. **Free boundary.** Let M be compact, connected, with nonempty boundary, and u : M → B^(k+1)
   smooth with harmonic components, u(∂M) ⊆ S^k and ∂_ν u parallel to u. If u is not constant,
   then u⁻¹(S^k) = ∂M and |∂_ν u| is smooth and positive, so the spectral index counts the weighted
   Steklov eigenvalues σ_j(|∂_ν u|) below 1.

**How it sits in Tau Ceti.** Tau Ceti supplies the Riemannian calculus (connections and their
pull-backs, covariant accelerations, the Laplace–Beltrami operator, the exponential map, the round
metric of the unit sphere, the universal cover with its lifted metric), the area and energy of maps
from Euclidean domains, CAT(0) spaces and Λ-trees, which at Λ = ℝ are the ℝ-trees.
SobolevMapsBetweenManifolds supplies Sobolev maps; RiemannianGeometry supplies the nearest-point
retraction, Schrödinger operators, Steklov eigenvalues and, in its minimal-surfaces part, branched
minimal immersions into targets of dimension at least 3; TeichmullerGeometry supplies Teichmüller
space and quadratic differentials; ContinuumRandomTrees supplies real trees. The roadmap proves
none of the theorems of the field; it is the vocabulary in which roadmaps on them state results.

**Layer guide.** Layer 1 defines the energies; Layer 2 the tension field and harmonic maps; Layer 3
the Hopf differential, area, area-minimizing maps, the energy on Teichmüller space and minimal
maps; Layer 4 the second variation, the energy index, stability and stationarity; Layer 5
free-boundary harmonic maps and the spectral index; Layer 6 the heat flow and its solution classes;
Layer 7 two-valued sections, ℤ/2 harmonic 1-forms and regular and singular points of maps into
ℝ-trees.

## Conventions

- **Manifolds and metrics.** Manifolds are smooth, Hausdorff, second countable and of finite
  dimension. They have no boundary except in 3.4 and Layer 5. A Riemannian manifold carries
  Mathlib's `RiemannianBundle` on its tangent bundle with `IsContMDiffRiemannianBundle`. dv_g is
  `TauCeti.riemannianVolume` (DifferentialGeometry §12.4). The source has dimension m, written n in
  1.2, 2.3 and Layer 7, as the sources do there.
- **Norm of a differential.** For a linear map A : T_xM → T_yN, |A|² = Σ_i h(Ae_i, Ae_i) over a
  g-orthonormal basis (e_i), the Hilbert–Schmidt norm squared, equal to tr_g(A*h).
  SobolevMapsBetweenManifolds §5.1 uses the operator norm ‖A‖, with ‖A‖ ≤ |A| ≤ √m ‖A‖. Witness:
  the map (x, y) ↦ (2x, y) of ℝ² has |A|² = 5 and ‖A‖² = 4.
- **Energy.** The energy density is e(u) = ½|du|², and E(u; K) = ∫_K e(u) dv_g ∈ [0, ∞].
  Comparisons:
  - Tau Ceti `TauCeti.Manifold.dirichletEnergy` integrates the squared gradient of a real
    function without the factor ½, as a real number, so E is half of it when the squared gradient is
    integrable.
  - `TauCeti.mapDirichletEnergyDensity` is e for maps from a Euclidean domain.
  - Wen16 (3.5) integrates |du|² without ½.
  - SS26's energy density ⟨∂h, ∂̄h⟩ is e dA once a real (1,1)-form f dz dz̄ is integrated as
    2f dx dy (3.2).

  Witness: the identity of the unit round S² has e = 1 and E = 4π.
- **Laplacians and tension.** Δ_g = div grad is nonpositive, and it is
  `TauCeti.Manifold.laplaceBeltrami`. Δ⁺ = −Δ_g = d*d is the nonnegative Laplacian of
  RiemannianGeometry, TeichmullerGeometry and KS24. The tension field is τ(u) = tr_g ∇du. Wen16
  (3.6) defines d*∇du, which is −τ(u). Witness: on the unit S², Δ_g x_i = −2x_i and
  Δ⁺x_i = 2x_i for the coordinate functions.
- **Curvature.** As in RiemannianGeometry: R(X, Y)Z = ∇_X∇_Y Z − ∇_Y∇_X Z − ∇_[X,Y] Z and
  sec(X, Y) = ⟨R(X, Y)Y, X⟩/|X ∧ Y|². Witness: on the unit sphere,
  ⟨R(X, Y)Y, X⟩ = |X|²|Y|² − ⟨X, Y⟩².
- **Submanifolds of ℝ^L.** N ⊂ ℝ^L is a compact embedded submanifold with the induced metric.
  At y ∈ N, P_y is the orthogonal projection onto T_yN and II_N(X, Y) = (D_X Y)^⊥ is the second
  fundamental form. π_N is the nearest-point retraction of RiemannianGeometry §R6, with the
  properties SobolevMapsBetweenManifolds §9.2 proves (dπ_y = P_y on N, the Lipschitz bound).
  Witness: for S^k, II(X, Y) = −⟨X, Y⟩y and π(z) = z/|z|.
- **Sobolev maps.** For compact N ⊂ ℝ^L, W^(1,2)_loc(M, N) is the set of u in the vector-valued
  W^(1,2)_loc(M; ℝ^L) of SobolevMapsBetweenManifolds §4.1 with u(x) ∈ N for almost every x. No
  continuity is assumed. By the local comparison of SobolevMapsBetweenManifolds §10.4, which holds
  on every source, this is the intrinsic local class of SobolevMapsBetweenManifolds §5.4 for the
  norm induced by the embedding, and du is the colocal weak differential of
  SobolevMapsBetweenManifolds §4.8 followed by the inclusion of T_(u(x))N, so du(x) is tangent to N
  almost everywhere (for compact M also SobolevMapsBetweenManifolds §10.1). For a general target
  N, W^(1,2)_loc(M, N) is the intrinsic class of SobolevMapsBetweenManifolds §5.4, with the colocal
  weak differential of SobolevMapsBetweenManifolds §4.8 and its Hilbert–Schmidt norm.
- **Complex coordinates.** z = x + iy, ∂_z = ½(∂_x − i∂_y) and ∂_z̄ = ½(∂_x + i∂_y). Real
  bilinear forms are extended complex-bilinearly, and |dz|² = dx² + dy². Witness:
  h(∂_z, ∂_z) = ¼(h(∂_x, ∂_x) − h(∂_y, ∂_y) − 2i h(∂_x, ∂_y)).
- **The Korevaar–Schoen constant.** c_n = n/ω_(n−1) = 1/vol(B^n) (`ksConstant`), so c_1 = ½,
  c_2 = 1/π and c_3 = 3/(4π). HWZ26 (16) uses 1/ω_(n−1). The two constants agree for n = 1 and
  differ by the factor n in general. The energy of a metric-target map is half the Korevaar–Schoen
  mass, so it agrees with E on Riemannian targets (1.2). Witness: a C¹ map has density |du|² with
  c_n, and |du|²/n with HWZ26's constant.
- **ℝ-trees.** An ℝ-tree is a real tree in the sense of ContinuumRandomTrees §1.1. In Lean it is
  a metric space T with a Tau Ceti `TauCeti.LambdaMetric ℝ T` whose values are the
  distances of T and which satisfies `TauCeti.LambdaMetric.IsTree`; ContinuumRandomTrees §1.4
  identifies this with the real-tree predicate. Witness: the tripod of 7.3, three copies of
  [0, ∞) glued at 0 with the path metric, is an ℝ-tree, while the circle with its arc-length
  metric is geodesic and not one.
- **Group actions.** Actions are left actions, and ũ is ρ-equivariant when
  ũ(γ·x) = ρ(γ)(ũ(x)).
  - A right action x ↦ xγ (Wen16 Definition 3.9; SS26 §2.2.1) becomes a left one by
    γ·x = xγ⁻¹. Then Wen16's u(xγ) = u(x)ρ(γ), with ρ acting on N on the right, and SS26's
    identification (p, n) ∼ (pγ, ρ(γ⁻¹)n) both become ũ(γ·x) = ρ(γ)(ũ(x)).
  - On the universal cover, π₁(M, x₀) acts by Tau Ceti's left action
    (`TauCeti.UniversalCover.isQuotientCoveringMap`). `TauCeti.UniversalCover.loopDeckHom` sends
    g to the deck transformation by which g acts. `TauCeti.UniversalCover.deckFundamentalGroupEquiv`
    identifies the deck group with the opposite group and sends that transformation to g⁻¹
    (`TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op`).

  Witness: on the universal cover of the circle, the deck transformation by which a generator g
  acts corresponds to g under the first identification and to g⁻¹ under the second.

## Layer 1: energies of maps

### 1.1 Energy of maps between Riemannian manifolds

Let (M, g) and (N, h) be Riemannian manifolds, possibly noncompact, with dim M = m. For a C¹ map
u : M → N, the energy density is e(u)(x) = ½|du_x|² (`energyDensity`). For a Borel set K ⊆ M, the
energy of u on K is E(u; K) = ∫_K e(u) dv_g ∈ [0, ∞] (`energyOn`), and E(u) = E(u; M) (KS24 §2,
p. 11; SS26 §2.2, p. 11; JLS25 (1.1), p. 1). For u ∈ W^(1,2)_loc(M, N) (Conventions) the same
formulas use the weak differential.

*Needs:* SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4 and 10.4; DifferentialGeometry §12.4;
Mathlib `mfderiv`, `stdOrthonormalBasis`.

- e(u) = ½ tr_g(u*h), and K ↦ E(u; K) is the measure with density e(u).
- E(φ ∘ u ∘ ψ) = E(u) for isometries φ of N and ψ of M.
- For a C¹ map, E(u; K) is finite on compact K.
- For compact N ⊂ ℝ^L, the extrinsic and intrinsic weak differentials have the same
  Hilbert–Schmidt norm almost everywhere, so the two weak energies agree.

**Checks.**

- For N = ℝ and |grad φ|² integrable, E(φ) is half of `TauCeti.Manifold.dirichletEnergy` φ. For
  φ(x, y) = x on the open unit square, E(φ) = ½ while the library value is 1.
- On an open subset of a Euclidean space, e(u) is `TauCeti.mapDirichletEnergyDensity`.
- The identity of the unit round Sⁿ has |du|² = n, so e = n/2. For n = 2, E = ½ · 2 · 4π = 4π.
- Scaling g ↦ λ²g multiplies |du|² by λ⁻² and dv_g by λ^m, so E becomes λ^(m−2) E. For m = 2, E
  is conformally invariant: under g ↦ e^(2φ)g the two factors cancel. The scalar case is
  RiemannianGeometry/Surfaces §5.1.
- The linear map (x, y) ↦ (2x, y) on the unit square has e = 5/2 and E = 5/2. The operator norm
  would give 2 in place of 5/2.

### 1.2 Korevaar–Schoen energy of maps into metric spaces

Let (Ω, g) be a Riemannian n-manifold without boundary, possibly noncompact or incomplete, with
measure µ = dv_g, and let (X, d) be a complete metric space. A map u : Ω → X is locally L² if it
is almost everywhere strongly measurable and ∫_K d(u(x), p)² dµ < ∞ for every compact K ⊆ Ω and
p ∈ X (HWZ26 §5.1, p. 16).

- Ω_ε is the set of x for which the closed ε-ball of T_xΩ lies in the domain of the exponential
  map exp_x. For x ∈ Ω_ε,
  e_ε(x) = c_n ∫ over S_x of d(u(x), u(exp_x(εθ)))²/ε² dσ_x(θ).
  Here S_x is the unit sphere of T_xΩ and σ_x is its area measure, of total mass ω_(n−1). Set
  e_ε = 0 off Ω_ε. This is `ksApproxDensity`.
- The Korevaar–Schoen mass is ℰ(u), the supremum over φ ∈ C_c(Ω) with 0 ≤ φ ≤ 1 of
  limsup_(ε→0) ∫ φ e_ε dµ, in [0, ∞]. The energy is E(u) = ½ℰ(u).
- W^(1,2)(Ω, X) is the set of locally L² maps with ℰ(u) < ∞. W^(1,2)_loc(Ω, X) is the set of
  locally L² maps whose restriction to every relatively compact open subset has finite energy
  (`MemW12Loc`). For open U ⊆ Ω, E(u; U) is the energy of the restriction of u to (U, g). It is
  half the supremum of the same limsups over φ with compact support in U (`ksEnergyOn`): for x in
  the support of φ and small ε, the points exp_x(εθ) lie in U and the two truncations agree.
- A function f ∈ L¹_loc(Ω) is the energy density of u if ∫ φ e_ε dµ → ∫ φ f dµ for every
  φ ∈ C_c(Ω). It is unique almost everywhere, and |∇u| = f^(1/2). That every u ∈ W^(1,2)_loc(Ω, X)
  has one is KS93 Theorem 1.10, which is cited. That theorem gives an L¹ density for a map of
  finite energy, so it applies to the restriction of u to each relatively compact open U ⊆ Ω.
  These densities agree almost everywhere on overlaps, by uniqueness, since for φ with compact
  support in U and small ε the approximate densities of u and of its restriction agree on the
  support of φ.
- Let Z be a C¹ vector field on Ω with local flow Φ^Z (DifferentialGeometry Layer 3), and set
  Ze_ε(x) = d(u(x), u(Φ^Z_ε(x)))²/ε² where the flow is defined. A function f ∈ L¹_loc(Ω) is the
  directional energy |u_*(Z)|² if ∫ φ Ze_ε dµ → ∫ φ f dµ for every φ ∈ C_c(Ω). Its existence is
  KS93's, as HWZ26 §5.1, p. 17, cites it without a finer locator. HWZ26 takes Lipschitz fields,
  whose flows no supplier constructs; this section states the C¹ case.

HWZ26 (16) integrates over the geodesic sphere ∂B_ε(x) and divides by ω_(n−1)ε^(n−1). For
ε below the injectivity radius, the geodesic sphere is the image of εS_x under exp_x with area
element ε^(n−1)(1 + O(ε²)) dσ_x, locally uniformly. So HWZ26's approximate densities are (1/n)e_ε
up to a factor 1 + O(ε²), and HWZ26's energy density is |∇u|²/n (HWZ26 §5.1, pp. 16–17; KS93
Theorem 1.10, cited by locator).

*Needs:* 1.1 (for the agreement Check); Completed/HopfRinow Layer 1 (the exponential map, Tau Ceti
`TauCeti.Manifold.riemannianExp` and `TauCeti.Manifold.expDomain`); Completed/HopfRinow Layer 2
and RiemannianGeometry §R4.6 (normal balls, the Gauss lemma and the injectivity radius, for the
comparison with HWZ26); DifferentialGeometry Layer 3 (flows, `TauCeti.flowOf`, for directional
energies); DifferentialGeometry §§12.3 and 12.4 (divergence and d(ι_Θ dV) = (div Θ) dV, for
real-valued maps); SobolevMapsBetweenManifolds §§2.3 and 4.1 (for real-valued maps); Tau Ceti
`TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`; Mathlib
`MeasureTheory.Measure.toSphere`, `IsRiemannianManifold`,
`MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`.

- ℰ is unchanged when u is changed on a µ-null set. For each compact K and all small ε, the set of
  x at which e_ε(x) changes is null, because x ↦ exp_x(εθ(x)) is a local diffeomorphism for a
  frame-constant direction field θ and small ε.
- Locality: for open U ⊆ V ⊆ Ω, E(u; U) ≤ E(u; V).
- Isometry invariance: e_ε(φ ∘ u) = e_ε(u) for isometries φ of X, and e_ε(u ∘ ψ) = e_ε(u) ∘ ψ for
  isometries ψ of Ω.
- Pointwise, c_n σ_x is (vol B^n)⁻¹ times Mathlib's `MeasureTheory.Measure.toSphere` of the volume
  of (T_xΩ, g_x), whose total mass is n · vol(B^n). A g_x-orthonormal basis carries the unit
  sphere of ℝⁿ with the measure `MeasureTheory.Measure.toSphere` of its volume onto (S_x, σ_x),
  since that measure is invariant under orthogonal maps; `ksApproxDensity` integrates in this
  form.
- Prove `tendsto_lintegral_ksApproxDensity`: for a C¹ map u from Ω into a Riemannian manifold N
  whose distance is its Riemannian distance (Mathlib `IsRiemannianManifold`),
  ∫ φ e_ε dµ → ∫ φ · 2e(u) dµ as ε → 0+ for every continuous compactly supported φ ≥ 0. So the
  energy density of u is |du|², and E(u) is the E of 1.1.
- Real-valued maps. For X = ℝ, W^(1,2)_loc(Ω, ℝ) is the Sobolev class W^(1,2)_loc(Ω; ℝ) of
  SobolevMapsBetweenManifolds §4.1, and the energy density of a member f is |∇f|² for its weak
  gradient ∇f. So E(f; U) = ½∫_U |∇f|² dµ for every relatively compact open U ⊆ Ω, and
  E(f + tψ; U) is a quadratic polynomial in t for ψ ∈ C_c^∞(U). Route:
  - Let U ⊆ Ω be relatively compact and open, Y a smooth vector field with compact support in a
    chart domain inside U with an orthonormal frame (E_b), and φ ∈ C_c(U) with 0 ≤ φ ≤ 1 and φ = 1
    on the support of Y. For small ε set
    I_ε = ∫ dµ(x) ∫ over S_x of ⟨θ, Y(x)⟩ (f(exp_x(εθ)) − f(x))/ε dσ_x(θ). Cauchy–Schwarz in
    (x, θ), with ∫ over S_x of ⟨θ, w⟩² dσ_x = (ω_(n−1)/n)|w|², gives
    |I_ε| ≤ (ω_(n−1)/n) ‖Y‖_(L²) (∫ φ e_ε dµ)^(1/2).
  - The term with f(x) vanishes, θ ↦ ⟨θ, Y(x)⟩ being odd. In the other, write θ = Σ a^b E_b with
    a ∈ S^(n−1) and change variables along x ↦ exp_x(εΘ_a(x)), Θ_a = Σ a^b E_b: for small ε a
    diffeomorphism near the support of Y whose Jacobian with respect to µ is 1 + ε div Θ_a + O(ε²)
    uniformly (in a chart, Mathlib's change-of-variables formula and d(ι_Θ dV) = (div Θ) dV of
    DifferentialGeometry §12.4). So I_ε → −∫ dσ(a) ∫ f div(⟨Θ_a, Y⟩Θ_a) dµ, which is
    −(ω_(n−1)/n) ∫ f div Y dµ, the average of a^b a^c being δ^(bc)/n. Hence
    |∫ f div Y dµ| ≤ (2E(f; U))^(1/2) ‖Y‖_(L²).
  - In the chart, Y = (det g)^(−1/2) ψ ∂_i with ψ ∈ C_c^∞ has div Y = (det g)^(−1/2) ∂_i ψ, so
    |∫ f ∂_i ψ dx| ≤ C ‖ψ‖_(L²(dx)), with C depending on E(f; U) and on bounds of g on a chart
    domain whose closure lies in a larger chart inside U. Tau Ceti's criterion
    `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le` gives a weak
    partial derivative ∂_i f in L² of that domain. Such domains cover Ω, so f lies in
    W^(1,2)_loc(Ω; ℝ).
  - Conversely, e_ε(h)(x)^(1/2) is an L²(σ_x) norm of a difference quotient of h, so a seminorm in
    h. For C¹ h, |h(exp_x(εθ)) − h(x)|² ≤ ε∫_0^ε |∇h(exp_x(sθ))|² ds. Integrating, and changing
    variables along x ↦ exp_x(sθ(x)) for frame-constant θ as in the first item above, gives
    ∫ φ e_ε(h) dµ ≤ C ∫_W |∇h|² dµ for small ε, with W a relatively compact neighbourhood of the
    support of φ and C independent of h and ε; by local mollification
    (SobolevMapsBetweenManifolds §2.3, in charts) this holds for h ∈ W^(1,2)_loc(Ω; ℝ). Mollified
    functions have density |dh|² by the theorem above, and they converge to f in W^(1,2)(W), so the
    density of f is |∇f|².

**Checks.**

- For a C¹ map u into ℝ^L, or into a Riemannian manifold N with its distance,
  e_ε → c_n ω_(n−1)|du|²/n = |du|² locally uniformly. So |∇u| = |du|, E(u) is the E of 1.1, and
  |u_*(Z)|² = |du(Z)|². The average of θ_iθ_j over S^(n−1) is δ_ij/n. With HWZ26's constant the
  density is |du|²/n.
- For a linear map u(x) = Ax on ℝⁿ, e_ε = |A|² exactly for every ε. For the identity of ℝ², e_ε = 2.
- A jump has infinite energy, as the real-valued item requires of a function outside W^(1,2)_loc:
  for the Heaviside function on ℝ, e_ε = 1/(2ε²) on (−ε, ε) and 0 elsewhere, so
  ∫ φ e_ε dx is about φ(0)/ε, which tends to ∞ when φ(0) > 0.
- If u = ι ∘ f with ι : I → X an isometric embedding of an interval and f : Ω → I, then
  e_ε(u) = e_ε(f). So u and f have the same energy density, and E(u) is the E of the real function
  f.
- Constant maps have e_ε = 0. An L-Lipschitz u has e_ε ≤ nL², since d(x, exp_x(εθ)) ≤ ε. So
  ℰ(u) ≤ nL² µ(Ω). The bound is attained by the identity of ℝⁿ, for which L = 1 and e = n.
- For n = 1, c_1 = ½ and e_ε(x) = (d(u(x), u(x + ε))² + d(u(x), u(x − ε))²)/(2ε²). Both
  normalisations coincide there, and the density of a Lipschitz curve is the square of its metric
  speed.
- On an incomplete Ω the truncation e_ε = 0 off Ω_ε does not change ℰ. For the open unit disc
  with the flat metric, exp_x(v) = x + v and Ω_ε = {|x| < 1 − ε}. A φ ∈ C_c(Ω) has support in
  {|x| ≤ r} for some r < 1, which lies in Ω_ε once ε < 1 − r, so ∫ φ e_ε dµ does not see the
  truncation for small ε.

### 1.3 Equivariant maps and the equivariant energy

Let (M, g) be a connected Riemannian manifold and Γ a group acting on a Riemannian manifold M̃,
with q : M̃ → M a quotient covering map for the action (Mathlib `IsQuotientCoveringMap q Γ`) and a
local Riemannian isometry (Tau Ceti `TauCeti.IsLocalRiemannianIsometry`). Γ then acts by
isometries (`IsQuotientCoveringMap.deckIsometry`). The main instance is the universal cover
`TauCeti.UniversalCover` x₀ with the lifted metric `Bundle.ContMDiffRiemannianMetric.universalCover`,
on which π₁(M, x₀) acts (`TauCeti.UniversalCover.isQuotientCoveringMap`,
`TauCeti.UniversalCover.isLocalRiemannianIsometry_proj`).

The target Y is a Riemannian manifold N with a homomorphism ρ : Γ → `TauCeti.Isom` N, or a
complete metric space X with a homomorphism ρ : Γ → (X ≃ᵢ X). A map ũ : M̃ → Y is ρ-equivariant if
ũ(γ·x) = ρ(γ)(ũ(x)) for all γ ∈ Γ and all x; for maps defined almost everywhere, for almost every
x. Γ is countable, so the condition holds for all γ at once off one null set.

- For C¹ or locally W^(1,2) maps into N, e(ũ) is Γ-invariant and descends to a function ē on M.
  The equivariant energy is E_ρ(ũ) = ∫_M ē dv_g.
- For locally L² maps into X, the approximate densities e_ε(ũ) of 1.2 are Γ-invariant and descend
  to functions ē_ε on M. The equivariant energy is E_ρ(ũ), half the supremum over φ ∈ C_c(M) with
  0 ≤ φ ≤ 1 of limsup_(ε→0) ∫_M φ ē_ε dv_g.

Locators: SS26 §1.1, pp. 2–3, and §2.2.1, p. 11; HWZ26 pp. 22–23; Wen16 Definition 3.9 and (3.5),
pp. 27–28; PW26 §3.3, (3.4), p. 19.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isQuotientCoveringMap`,
`TauCeti.UniversalCover.loopDeckHom`, `TauCeti.UniversalCover.deckFundamentalGroupEquiv`,
`TauCeti.Isom`, `IsQuotientCoveringMap.deckIsometry`; Mathlib `IsQuotientCoveringMap`,
`MeasureTheory.IsFundamentalDomain`.

- ρ-equivariance is preserved by composition with Γ-equivariant isometries of M̃ and by
  conjugating ρ by an isometry of Y.
- For a measurable fundamental domain F of the action, E_ρ(ũ) = ∫_F e(ũ) dv, independently of F.

**Checks.**

- For trivial ρ, the ρ-equivariant maps are the maps u ∘ q, and E_ρ(u ∘ q) = E(u).
- On the flat torus ℝ²/ℤ² with Γ = ℤ² acting by translations and ρ(γ) the translation of ℝ² by γ,
  the identity of ℝ² is ρ-equivariant. Its energy density is ½ · 2 = 1, so E_ρ = 1, the area of
  the torus. As a map into the metric space ℝ², its Korevaar–Schoen density is 2 and E_ρ is again
  ½ · 2 · 1 = 1.
- On the universal cover, a homomorphism ρ_D on the deck group gives the π₁-representation
  ρ_D ∘ `TauCeti.UniversalCover.loopDeckHom`, and the two equivariance conditions coincide. This
  is the deck-group form of RiemannianGeometry/MinimalSurfaces §6.3b. Composing with
  `TauCeti.UniversalCover.deckFundamentalGroupEquiv` instead gives a homomorphism on the opposite
  group, which differs from the first by g ↦ g⁻¹.
- Flat-bundle form: ρ-equivariant maps correspond to sections of (M̃ × N)/Γ → M, with Γ acting by
  γ·(x, y) = (γ·x, ρ(γ)y). Under the right-action convention of SS26 §2.2.1 this is the same
  quotient. It is a fibre bundle with fibre N, not a vector bundle.
- Let X be a closed Riemann surface and Φ a nonzero holomorphic quadratic differential. Let p be
  the projection of the universal cover onto the leaf space of the lifted horizontal foliation of Φ,
  with twice the transverse-measure distance as in PW26 §3.3. In a natural coordinate w with
  Φ = dw², away from the zeros, p is locally 2 Im w into a segment. So its density is 4 (1.2, the
  ι ∘ f Check) and E_ρ(p) = ½ · 4 · ∫_X |Φ| = 2‖Φ‖, which is PW26 (3.4).

### Examples

- The identity of the round Sⁿ: e = n/2, E(id_(S²)) = 4π.
- Linear maps of ℝⁿ: e_ε = |A|² exactly.
- The identity of ℝ² as an equivariant map over the flat torus, E_ρ = 1.

### Dependencies

- SobolevMapsBetweenManifolds §§4.1, 4.8, 5.1, 5.4 and 10.4: Sobolev maps, their weak
  differential and the operator-norm convention.
- SobolevMapsBetweenManifolds §2.3, DifferentialGeometry §§12.3 and 12.4 and Tau Ceti
  `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`: local
  mollification, divergence and the L² criterion for weak derivatives, for real-valued maps in
  1.2.
- Completed/HopfRinow Layer 1 and DifferentialGeometry Layer 3: the exponential map and flows.
- Completed/HopfRinow Layer 2 and RiemannianGeometry §R4.6: normal balls and the injectivity
  radius, for the comparison in 1.2.
- DifferentialGeometry §12.4: the Riemannian measure.
- RiemannianGeometry/Surfaces §5.1: conformal invariance of the scalar Dirichlet energy.
- Tau Ceti: the universal cover, its lifted metric, deck isometries, `TauCeti.Isom`,
  `TauCeti.Manifold.dirichletEnergy`, `TauCeti.mapDirichletEnergyDensity`.
- Mathlib: `IsQuotientCoveringMap`, `MeasureTheory.Measure.toSphere`,
  `MeasureTheory.IsFundamentalDomain`, `stdOrthonormalBasis`, `IsRiemannianManifold`,
  `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`.

## Layer 2: tension field and harmonic maps

### 2.1 Tension field

Let u : (M, g) → (N, h) be C². Its differential du is a section of T*M ⊗ u*TN. The bundle carries
the connection induced by the Levi-Civita connection of g (Mathlib
`CovariantDerivative.leviCivitaConnection`) and the pull-back along u of that of h (Tau Ceti
`CovariantDerivative.pullback`). The second fundamental form of u is
∇du(X, Y) = ∇^u_X(du(Y)) − du(∇_X Y). It is symmetric. The tension field is
τ(u) = tr_g ∇du = Σ_i ∇du(e_i, e_i), a section of u*TN (KS24 (2.1), p. 11; JLS25 §1, p. 2; Wen16
(3.6), p. 28).

On a manifold without boundary, let γ(t) = exp_x(tv). Since ∇_(γ′)γ′ = 0, the covariant
acceleration of u ∘ γ at t = 0 is ∇du(v, v). So τ(u)(x) is the sum over a g-orthonormal basis
(e_i) of the accelerations at 0 of t ↦ u(exp_x(te_i)) for the Levi-Civita connection of h (Tau
Ceti `CovariantDerivative.acceleration`). `tensionField` is defined in this form.

For N ⊂ ℝ^L with the induced metric, τ(u) = Δ_g u − tr_g II_N(du, du) = P_u(Δ_g u), with Δ_g
applied componentwise. For the unit sphere S^k ⊂ ℝ^(k+1) with the induced round metric (Tau Ceti
`TauCeti.sphereRoundMetric`), τ(u) = Δ_g u + |du|² u, read in ℝ^(k+1) through the differential of
the inclusion (`mvfderiv_coe_tensionField_sphere`).

*Needs:* 1.1; Completed/HopfRinow Layer 1; DifferentialGeometry §§12.3 and 12.5 (divergence and
the divergence theorem, for the first variation); RiemannianGeometry §R5a; Tau Ceti
`CovariantDerivative.pullback`, `CovariantDerivative.acceleration`, `TauCeti.Manifold.riemannianExp`,
`TauCeti.Manifold.laplaceBeltrami`, `TauCeti.sphereRoundMetric`; Mathlib
`CovariantDerivative.leviCivitaConnection`, `mvfderiv`.

- Composition: τ(φ ∘ u) = dφ(τ(u)) + tr_g ∇dφ(du, du) for C² φ : N → P.
- τ(φ ∘ u) = dφ(τ(u)) for isometries φ of N, and τ(u ∘ ψ) = τ(u) ∘ ψ for isometries ψ of M.
- In a conformal coordinate z on a surface, with g = λ|dz|², D_z̄ u_z = (λ/4) τ(u). So SS26
  Definition 2.3 (∂̄∂h = 0) is τ(h) = 0.
- First variation: for a C² variation u_t equal to u off a fixed compact set,
  d/dt E(u_t) at t = 0 is −∫⟨τ(u), ∂_t u_t⟩ dv_g. Prove that a C² map between manifolds without
  boundary is critical for E under all such variations iff τ(u) = 0
  (`forall_hasDerivAt_energyOn_iff_tensionField_eq_zero`). For the forward direction, near a point
  x₀ where τ(u) ≠ 0, take a chart of N at u(x₀) and a constant vector w of the chart with
  ⟨τ(u), w⟩ > 0 near x₀ (w = τ(u)(x₀) in the chart, by continuity of τ(u)). Push u along χ w in
  the chart, with χ ≥ 0 a cutoff supported where ⟨τ(u), w⟩ > 0 and positive at x₀, and a bounded
  time parameter equal to t near 0. This variation is C², since u is, and its derivative at 0 is
  −∫ χ⟨τ(u), w⟩ dv_g < 0. Pushing along χ τ(u) would not do: τ(u) is only continuous.

**Checks.**

- For N = ℝ, τ(u) = Δ_g u, which is `TauCeti.Manifold.laplaceBeltrami`. For a curve γ, τ(γ) = ∇_(γ′)γ′.
- For u : ℝ² → S², τ(u) = Δu + |∇u|²u = (Δu)^⊤. For the identity of Sⁿ, Δ_g x_i = −n x_i and
  |du|² = n, so τ = −nx + nx = 0.
- A target with boundary breaks the first-variation criterion: the unit circle in the flat closed
  disc has τ = −u ≠ 0, but every variation that stays in the disc has ∂_t u_t tangent to the circle
  at t = 0, so the circle is critical.
- Composition: for a harmonic function u on ℝ² and φ(s) = s², τ(φ ∘ u) = Δ(u²) = 2|∇u|², which
  is φ″|du|², while dφ(τ(u)) = 0.
- Signs: for u(x) = x² as a map ℝ → ℝ, τ(u) = 2, Wen16's d*∇du is −2, and KS24's Δ⁺u is −2.

### 2.2 Harmonic and weakly harmonic maps

- A C² map u : (M, g) → (N, h) is harmonic if τ(u) = 0 (KS24 §2, p. 11; SS26 Definition 2.3,
  p. 11; Wen16 Definition 3.10, p. 28).
- Let N ⊂ ℝ^L be compact. A map u ∈ W^(1,2)_loc(M, N) is weakly harmonic if
  ∫⟨du, dφ⟩ dv_g + ∫⟨tr_g II_N(u)(du, du), φ⟩ dv_g = 0 for every φ ∈ C_c^∞(M; ℝ^L). Both
  integrands are integrable, since |II_N(u)(du, du)| ≤ C|du|².
- A ρ-equivariant C² map ũ (1.3) is harmonic if τ(ũ) = 0. A locally W^(1,2) one is weakly
  harmonic if the identity above holds on M̃.

*Needs:* 1.1, 1.3, 2.1; RiemannianGeometry §R6; SobolevMapsBetweenManifolds §§9.2 and 10.4.

- Equivalently, u is weakly harmonic if d/dt E(π_N(u + tφ); K) = 0 at t = 0 for every
  φ ∈ C_c^∞(M; ℝ^L) supported in a compact K. This needs u ∈ N almost everywhere and φ bounded, so
  that u + tφ stays in the tubular neighbourhood for small t.
- A C² map is weakly harmonic iff it is harmonic.
- Harmonicity is local and is preserved by isometries of source and target.

**Checks.**

- Constant maps, local isometries and totally geodesic maps are harmonic. The harmonic maps from
  an interval are the geodesics, which have constant speed.
- For N = ℝ these are the harmonic functions, which agree with Mathlib's
  `InnerProductSpace.HarmonicOnNhd` on open subsets of a Euclidean space. Holomorphic maps between
  Riemann surfaces with conformal metrics are harmonic, for example z ↦ z^d on the round S².
- The equator S¹ → S² and the identity of S² are harmonic.
- x ↦ x/|x| lies in W^(1,2)(B³, S²): |d(x/|x|)|² = 2/|x|², and ∫ over B³ of 2/|x|² is 8π. It is
  weakly harmonic: away from 0, Δ(x/r) = −2x/r³ and |du|²u = 2x/r³. It is not continuous.
- For the sphere, the weak equation reads ∫⟨du, dφ⟩ = ∫|du|²⟨u, φ⟩, and the first variation of
  E(π(u + tφ)) gives the same identity: along a tangent X, the derivative of P_y φ is
  −⟨φ, X⟩y − ⟨φ, y⟩X.
- A C² map is harmonic iff it is critical for E under compactly supported variations (2.1).
  A ρ-equivariant C² map on a closed quotient is harmonic iff it is critical for E_ρ under
  equivariant variations.

### 2.3 Harmonic maps into Hadamard spaces and ℝ-trees

Let (Ω, g) be as in 1.2 and (X, d) a complete metric space.

- A map u ∈ W^(1,2)_loc(Ω, X) is energy minimizing for compactly supported perturbations if
  E(u; U) ≤ E(v; U) for every relatively compact open U ⊆ Ω and every v ∈ W^(1,2)_loc(Ω, X) that
  agrees with u almost everywhere off a compact subset of U (`IsEnergyMinimizing`).
- When X is a Hadamard space (`TauCeti.IsCATZeroSpace` with completeness, CATZeroSpaces §1.1) or
  a complete ℝ-tree (ContinuumRandomTrees §1.1), such maps are called harmonic (HWZ26 §5.1,
  p. 17, and pp. 22–23; KS93 §2.2; PW26 §3.3, pp. 18–19; DDW98 Theorem 3.1, p. 6). A complete
  ℝ-tree is a Hadamard space. It satisfies the four-point condition (ContinuumRandomTrees §1.3;
  Tau Ceti `TauCeti.LambdaMetric.IsTree.four_point`), and a geodesic space with that condition is
  CAT(0) (2.4).
- For the setting of 1.3 with Y = X, a ρ-equivariant locally W^(1,2) map ũ is an equivariant energy
  minimizer if E_ρ(ũ) ≤ E_ρ(ṽ) for every ρ-equivariant locally W^(1,2) map ṽ.

HWZ26 §5.4, p. 22, records that, over a closed quotient M (a closed 3-manifold there, §5.3), an
equivariant map into a complete ℝ-tree is harmonic iff it is an equivariant energy minimizer. That
is a cited theorem, as is the agreement of local and global minimizing for Hadamard targets (KS93
§2.2, cited by locator). Neither direction of the statement on trees holds in general when M is
not compact (Checks). HWZ26 writes C_0^∞(M) on p. 16 where test functions on Ω are meant, and
W^(1,2)_loc(Ω, ℝ) on p. 17 where W^(1,2)_loc(Ω, X) is meant. Its harmonic maps are critical points
in the sense of KS93 §2.2, which for ℝ-trees it identifies with minimizers for compactly supported
perturbations; this section takes the latter as the definition.

*Needs:* 1.2, 1.3, 2.2, 2.4; CATZeroSpaces §§1.1 and 3.3; ContinuumRandomTrees §§1.1, 1.3 and
1.4; PDE §5.1 (for the Checks on real-valued maps); Tau Ceti `TauCeti.IsCATZeroSpace`,
`TauCeti.IsGeodesicSpace`, `TauCeti.LambdaMetric.IsTree`,
`TauCeti.LambdaMetric.IsTree.four_point`.

- Restriction: if u is harmonic on Ω, it is harmonic on every open subset.
- Composition with an isometry of X preserves harmonicity.

**Checks.**

- From an interval into any complete geodesic space, the energy minimizing maps for compactly
  supported perturbations are the constant-speed geodesics, d(u(s), u(t)) = c|s − t|. On a compact
  subinterval [s, t], ∫|u′|² ≥ d(u(s), u(t))²/(t − s), with equality iff the speed is constant and
  equal to d(u(s), u(t))/(t − s). In particular this holds into ℝ-trees and Hadamard spaces.
- For X a sphere the name is not used: an arc of a great circle of length greater than π has
  τ = 0 but is not energy minimizing, since the complementary arc is shorter.
- For X = ℝ, the harmonic maps are the harmonic functions. A minimizer u lies in the Sobolev class
  with E(u + tψ; U) quadratic in t (1.2, real-valued maps), so ∫⟨∇u, ∇ψ⟩ dµ = 0 for ψ ∈ C_c^∞(U);
  in a chart this is a weak solution of a divergence-form equation with smooth coefficients, so u
  is smooth (PDE §5.1) and Δ_g u = 0. Conversely a harmonic function minimizes, by convexity of
  the Dirichlet energy.
- If u = ι ∘ f with ι an isometric embedding of an interval I into a Hadamard space or a complete
  ℝ-tree, then u is harmonic iff f is a harmonic function. Extend ι to the closure of I, which is
  possible since X is complete. The nearest-point projection onto its image, the closure of ι(I),
  a complete convex set, is 1-Lipschitz (CATZeroSpaces §3.3), so a competitor for u can be replaced
  by its projection without increasing its energy; clamping a competitor for f to the closure of I
  does not increase its energy either. For open I the projection onto ι(I) itself need not exist.
- For X a complete simply connected Riemannian manifold of nonpositive sectional curvature and u
  of class C², u is harmonic in this sense iff τ(u) = 0. Necessity is 2.2's first variation.
  Sufficiency is the convexity of t ↦ E(γ_t) along the geodesic homotopy γ_t from u to a
  competitor.
- The equivalence of harmonic and equivariant-minimizing maps needs a closed quotient. Take
  X = ℝ. Over M = M̃ = ℝ with Γ trivial, the identity is harmonic, but its equivariant energy is
  ½∫_ℝ 1 dx = ∞, while a constant map has 0. Over the flat cylinder M = ℝ²/ℤ, with n ∈ ℤ acting
  on ℝ² by (x, y) ↦ (x + n, y) and on ℝ by translation by n, a locally W^(1,2) equivariant ũ has
  a representative absolutely continuous on almost every horizontal line, with
  ũ(x + 1, y) = ũ(x, y) + 1 there. So ∫₀¹ ∂_x ũ(x, y) dx = 1 and, by Cauchy–Schwarz,
  ∫₀¹ |∂_x ũ|² dx ≥ 1 for almost every y, and E_ρ(ũ) ≥ ½∫_ℝ 1 dy = ∞. Every such ũ is therefore
  an equivariant energy minimizer, among them x + sin y, which is not harmonic:
  Δ(x + sin y) = −sin y.

### 2.4 Four-point spaces

Prove that a geodesic pseudometric space (X, d) in which every four points satisfy Gromov's
four-point condition d(x, y) + d(z, w) ≤ max(d(x, z) + d(y, w), d(x, w) + d(y, z)) is CAT(0) in
the sense of `TauCeti.IsCATZeroSpace` (CATZeroSpaces §1.1). A complete such space is therefore a
Hadamard space; 2.3 applies this to complete ℝ-trees.

This statement belongs in CATZeroSpaces Layer 6 (examples), whose subject it is. The Examples of
CATZeroSpaces Layer 1 sketch the same argument as a remark, not a target; it is stated here, in a
section of its own, in the generality of that roadmap.

Route. Let m be a metric midpoint of x and y, z any point, a = d(z, x), b = d(z, y) and
c = d(x, y). The four-point condition for x, y, z, m reads c + d(z, m) ≤ max(a + c/2, c/2 + b), so
d(z, m) ≤ max(a, b) − c/2, and the right side is nonnegative because a + b ≥ c. For a ≥ b,
(a − c/2)² ≤ (a² + b²)/2 − c²/4 is equivalent to (a − c)² ≤ b², which is the triangle inequality
|a − c| ≤ b. Squaring the bound on d(z, m) therefore gives the CN inequality at m. The geodesic
clause of `TauCeti.IsCATZeroSpace` is the hypothesis.

*Needs:* CATZeroSpaces §1.1; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`,
`TauCeti.LambdaMetric.IsTree.four_point`.

**Checks.**

- ℝ-trees: in a Λ-tree at Λ = ℝ with d = dist the four-point condition is Tau Ceti
  `TauCeti.LambdaMetric.IsTree.four_point`, and the tree is geodesic, so the tripod (three copies
  of [0, ∞) glued at 0, with the path metric) is CAT(0).
- On ℝ with |s − t|, for x = 0, y = 2, m = 1 and z = 3: a = 3, b = 1, c = 2,
  d(z, m) = 2 = max(a, b) − c/2, and the CN inequality is the equality 4 ≤ (9 + 1)/2 − 1 = 4.
- The geodesic hypothesis is needed: the two-point space {0, 1} ⊂ ℝ satisfies the four-point
  condition, as every subset of ℝ does, and is not geodesic, so it is not CAT(0).
- The converse fails: the Euclidean plane is CAT(0), while the vertices (0, 0), (1, 1), (1, 0) and
  (0, 1) of the unit square give 2√2 on the left of the four-point condition and 2 on the right.

### Examples

- The identity of the round S², z ↦ z^d on the round S², and the equator of S².
- x ↦ x/|x| from B³ to S², weakly harmonic and discontinuous.
- Constant-speed geodesics as harmonic maps from intervals into ℝ-trees.
- The tripod, a complete ℝ-tree and hence a Hadamard space (2.4).

### Dependencies

- Completed/HopfRinow Layer 1, DifferentialGeometry §12.3, RiemannianGeometry §R5a: the
  Levi-Civita connection, the Laplace–Beltrami operator and the second fundamental form.
- DifferentialGeometry §12.5: the divergence theorem, for the first variation formula of 2.1.
- RiemannianGeometry §R6 and SobolevMapsBetweenManifolds §9.2: the nearest-point retraction and
  its properties.
- SobolevMapsBetweenManifolds §10.4: the comparison of the extrinsic and intrinsic classes and,
  on every source, tangency of the weak differential.
- CATZeroSpaces §§1.1 and 3.3; ContinuumRandomTrees §§1.1, 1.3 and 1.4.
- PDE §5.1: interior regularity of weak solutions, for the Checks of 2.3 on real-valued maps.
- Tau Ceti `CovariantDerivative.pullback`, `CovariantDerivative.acceleration`,
  `TauCeti.sphereRoundMetric`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.LambdaMetric.IsTree`, `TauCeti.LambdaMetric.IsTree.four_point`; Mathlib
  `CovariantDerivative.leviCivitaConnection`, `mvfderiv`, `InnerProductSpace.HarmonicOnNhd`.

## Layer 3: maps from surfaces

### 3.1 Hopf differential

Let X be a Riemann surface (PseudoholomorphicCurveAnalysis §2.4), with complex structure J on its
tangent spaces, and (N, h) a Riemannian manifold. For a C¹ map f : X → N, the Hopf differential
Φ(f) is the (2, 0)-part of f*h. As a function on tangent vectors,
Φ(f)(v) = ¼((f*h)(v, v) − (f*h)(Jv, Jv) − 2i (f*h)(v, Jv)). It satisfies Φ(f)(λv) = λ²Φ(f)(v)
for λ ∈ ℂ, where λ acts through J. In a holomorphic coordinate z, Φ(f) = h(f_z, f_z) dz², that is
¼(|f_x|² − |f_y|² − 2i h(f_x, f_y)) dz² (PW26 §3.2, the display after (3.1), p. 18; SS26 §2.2,
p. 11). For maps from ℂ its coefficient is `hopfDifferential`. For f ∈ W^(1,2)_loc(X, N) the same
formula gives a quadratic differential with L¹_loc coefficients.

- For a conformal metric ρ(w)|dw|² on a target surface, Φ(f) = ρ(f) f_z conj(f_z̄) dz².
- For a ρ-equivariant map on the universal cover of X, Φ is invariant under the deck group and
  descends to X.
- **Hopf-differential relation.** Let X and Y be closed surfaces of genus at least 2, marked
  (TeichmullerGeometry §0.4) and given their hyperbolic metrics (TeichmullerGeometry §4.5). A
  quadratic differential Φ on X is a Hopf differential for (X, Y) if Φ = Φ(f) for some harmonic map
  f : X → Y in the marked homotopy class. The function Hopf(X, Y) of PW26 §3.2 is the unique such
  Φ. Its existence and uniqueness, and the fact that f is a diffeomorphism, are cited
  (Eells–Sampson, Hartman, Sampson, Schoen–Yau, as PW26 §3.1 lists them).

*Needs:* 1.3, 2.2; PseudoholomorphicCurveAnalysis §2.4; TeichmullerGeometry §§0.1, 0.4 and 4.5.

- Φ(f ∘ φ) = φ*Φ(f) for a biholomorphism φ, so Φ does not depend on the coordinate.
- Φ(ψ ∘ f) = Φ(f) for an isometry ψ of N.

**Checks.**

- Φ(f) = 0 exactly when f is weakly conformal, that is, when |f_x| = |f_y| and h(f_x, f_y) = 0.
  Holomorphic maps between Riemann surfaces with conformal metrics have Φ = 0.
- For f(x + iy) = (ax, by) from ℂ to the flat ℝ², Φ(f) = ¼(a² − b²) dz².
- If f is harmonic, Φ(f) is holomorphic. When X is closed it lies in H⁰(X, K_X^⊗2), identified in
  TeichmullerGeometry §0.1.
- The two formulas agree, since h(∂_w, ∂_w) = 0 and h(∂_w, ∂_w̄) = ρ/2 for h = ρ|dw|².
- For a target surface with h = |dw|² and f(z) = z̄, f_z = 0 and Φ = 0, while for
  f(z) = z + ½ z̄, Φ = ½ dz².

### 3.2 Area of a map

Let Σ be a surface with a Riemannian metric g, or a Riemann surface with any conformal metric, and
(N, ν) a Riemannian manifold. For f ∈ W^(1,2)_loc(Σ, N), C¹ and Lipschitz maps being cases, the
area density is J f = √det_g(f*ν). For a g-orthonormal frame (e₁, e₂),
J f = (|df e₁|²|df e₂|² − ν(df e₁, df e₂)²)^(1/2). The area on a Borel set K is
Area(f; K) = ∫_K J f dA_g. It does not depend on g, and the image is counted with multiplicity.
For a ρ-equivariant map from the universal cover of a closed surface S, the descended density is
integrated over S (SS26 (6)–(7), p. 11; KS24b §2.6, p. 18).

*Needs:* 1.1, 1.3, 3.1; SobolevMapsBetweenManifolds §10.4; DifferentialGeometry §12.4;
Tau Ceti `TauCeti.riemannianJacobian`, `TauCeti.mapDirichletEnergyDensity`,
`TauCeti.parametricAreaOn`, `TauCeti.mapDirichletEnergyOn`.

- J f ≤ e(f) pointwise, so Area(f; K) is finite on compact K for f ∈ W^(1,2)_loc.
- Area(f ∘ ψ) = Area(f) for every diffeomorphism ψ of Σ, and Area(φ ∘ f) = Area(f) for isometries
  φ of N.
- Prove that in a conformal coordinate with g = |dz|², writing e = ½|df|² and Φ(f) = φ dz²,
  J f = √(e² − 4|φ|²). For maps from ℂ, J f and e are Tau Ceti's `TauCeti.riemannianJacobian` and
  `TauCeti.mapDirichletEnergyDensity`, and the identity is the algebra of the first Check on the
  Gram-determinant form of the Jacobian.
- Prove `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`: for a map f from ℂ, C¹ on an open
  set containing a measurable set s, into a manifold with a continuous metric, if E(f; s) is finite
  and equal to Area(f; s), then Φ(f) = 0 almost everywhere on s.

**Checks.**

- With a = |f_x|², b = |f_y|² and c = ν(f_x, f_y) in a conformal coordinate with g = |dz|²,
  e = (a + b)/2 and φ = ¼(a − b − 2ic), so e² − 4|φ|² = ((a + b)² − (a − b)² − 4c²)/4 = ab − c²,
  the Gram determinant of (f_x, f_y), whose square root is J f.
- f(x, y) = (2x, y) on the flat unit square has Area 2 and E = ½(4 + 1) = 5/2. Here e = 5/2,
  φ = 3/4 and J f = √(25/4 − 9/4) = 2.
- √(ab − c²) ≤ (a + b)/2, with equality iff a = b and c = 0. So J f ≤ e, with equality exactly
  where f is weakly conformal, and Area(f; K) ≤ E(f; K). If f is weakly conformal (almost
  everywhere, for f ∈ W^(1,2)_loc), then Area(f; K) = E(f; K). If E(f; K) is finite and equal to
  Area(f; K), the nonnegative function e − J f has integral 0 on K, so f is weakly conformal almost
  everywhere on K. On Euclidean domains these are Tau Ceti
  `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`,
  `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`,
  `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn` and
  `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`.
- The equality case needs E finite. f(x, y) = (2x, y) on all of ℂ is C¹ with J f = 2 and e = 5/2
  everywhere, so Area(f) = E(f) = ∞, while Φ(f) = ¾ dz² ≠ 0.
- On an open subset of ℝ², Area agrees with `TauCeti.parametricAreaOn`.
- The branched cover z ↦ z^d of the round S² has Area 4πd.
- E depends on the parametrization while Area does not. Composing f(x, y) = (2x, y) with
  ψ(x, y) = (x/2, y) from [0, 2] × [0, 1] gives the inclusion, with Area = E = 2, while f itself
  has Area 2 and E = 5/2.
- SS26 (6) is the identity of the first Check once a real (1,1)-form f dz dz̄ is integrated as
  2f dx dy. Then ⟨∂h, ∂̄h⟩ = (e/2) dz dz̄ and a_h = 2√(e²/4 − |φ|²) dx dy = J h dx dy.

### 3.3 Area-minimizing maps and the energy on Teichmüller space

Let Σ be a closed surface and 𝒞 a class of competitors fixed in advance: the maps homotopic to a
given h (C¹, Lipschitz, or continuous and W^(1,2)), or the ρ-equivariant locally W^(1,2) maps for
a fixed ρ.

- h is area minimizing in 𝒞 if Area(h) ≤ Area(h′) for every h′ ∈ 𝒞 (SS26 §1.1, pp. 2–3). No
  conformal structure is involved, since area does not depend on it.
- For a closed surface S_g of genus g ≥ 2, a Riemannian manifold N, a homomorphism
  ρ : π₁(S_g) → `TauCeti.Isom` N, and a point S of Teichmüller space (TeichmullerGeometry §1.2),
  E_ρ(S) is the infimum of E_ρ(f̃) (1.3) over ρ-equivariant locally W^(1,2) maps f̃ on the
  universal cover with a complex structure J representing S. By conformal invariance (1.1) the
  energy does not depend on the metric chosen in the conformal class. For φ isotopic to the
  identity, a lift φ̃ of φ through the isotopy commutes with the π₁-action. So f̃ ↦ f̃ ∘ φ̃ matches
  the competitors for J and φ*J with equal energies, and E_ρ(S) does not depend on J.

SS26 §1.1 writes E_ρ(S) as the energy of the harmonic map, which needs Donaldson–Corlette existence
(cited). The infimum needs no existence theorem, and the two agree when the harmonic map exists.

*Needs:* 1.1, 1.3, 3.2; TeichmullerGeometry §§0.4 and 1.2.

- The infimum is attained iff an energy-minimizing equivariant map exists.
- E_ρ(S) is unchanged when ρ is conjugated by an isometry of N.

**Checks.**

- The inclusion T² × {pt} ⊂ T³ = T² × S¹ (flat) is area minimizing in its homotopy class. The
  projection p onto T² does not increase area, and p ∘ h′ is homotopic to the identity of T², so it
  has degree 1 and area at least area(T²).
- Reparametrizations have the same area, so minimizers are never unique as maps.
- A constant map is area minimizing among null-homotopic maps, so the class 𝒞 must be specified.
- Area(f̃) ≤ E_ρ(f̃) for each competitor (3.2), so the infimum of Area over 𝒞 is at most
  inf over S of E_ρ(S).
- For trivial ρ and N = ℝ, E_ρ(S) = 0, attained by constants.

### 3.4 Minimal maps and branched minimal immersions

Let Σ be a connected Riemann surface, possibly with boundary, and (N, h) a Riemannian manifold of
dimension m ≥ 2.

- f : Σ → N is weakly conformal if Φ(f) = 0 (3.1). A minimal map is a harmonic weakly conformal
  map. Constants are allowed (SS26 Definition 2.4 and Remark 2.5, p. 11).
- A branched minimal immersion is a nonconstant minimal map.
- A branched conformal immersion is a smooth weakly conformal f (Φ(f) = 0), immersive off a
  discrete set B, such that near each point of B, in a conformal coordinate z centred there,
  f*h = |z|^(2k) e^(2v)|dz|² with k ≥ 1 and v smooth. Off B, f*h = e^(2w)|dz|² in a conformal
  coordinate, with w smooth. k is the branch order. A nonconstant minimal map is a branched
  conformal immersion on the interior of Σ. In a conformal coordinate, f_z is a holomorphic
  section of f*TN ⊗ ℂ for the (0, 1)-part of the pulled-back Levi-Civita connection, and it is not
  identically zero on the connected interior, so its zeros are isolated and f is immersive off
  them (SS26 Remark 2.5). Near a zero, in a chart of N, f_z = z^k ψ with ψ smooth and ψ(0) ≠ 0, by
  the route of RiemannianGeometry/MinimalSurfaces §6.3b, which does not use m ≥ 3: the similarity
  principle (PseudoholomorphicCurveAnalysis §3.5) and regularity for ∂̄
  (PseudoholomorphicCurveAnalysis §3.2, with the products of PseudoholomorphicCurveAnalysis §1.2).
  Weak conformality then gives f*h = 2h(ψ, ψ̄)|z|^(2k)|dz|². At the boundary the statement fails
  (Checks).

For m ≥ 3 and Σ connected without boundary, branched minimal immersions are
RiemannianGeometry/MinimalSurfaces §6.3b's notion, with its branch order (u_z = z^k ψ, ψ(0) ≠ 0)
and its ρ-equivariant form. This section also covers m = 2. KS24b §2.3 needs it there, since its
maps M → Sⁿ include n = 2 (KS24b §2.3, p. 15; KS24 §1, pp. 2–3). The area index and area stability
stay in MinimalSurfaces §§6.3c and 6.3d.

*Needs:* 2.2, 3.1; RiemannianGeometry/MinimalSurfaces §6.3b; PseudoholomorphicCurveAnalysis §§1.2,
3.2 and 3.5 (the m = 2 case); Poincare3D §9.5.

- Minimality is preserved by biholomorphisms of Σ and isometries of N.
- A ρ-equivariant map is minimal if it is harmonic and weakly conformal (3.1).

**Checks.**

- z ↦ z^d pulls back |dw|² to d²|z|^(2(d−1))|dz|²: branch order d − 1 at 0.
- z ↦ (z², z³) into ℂ² pulls back to |z|²(4 + 9|z|²)|dz|²: branch order 1, v = ½ log(4 + 9|z|²).
- The fold (x, y) ↦ (x, y²) has a critical set that is not discrete, so it is not a branched
  conformal immersion.
- Conformality is part of the definition. The linear map (x, y) ↦ (2x, y) from ℂ to the flat ℝ²
  is an immersion, so B = ∅ and the condition at points of B is empty, but f*h = 4dx² + dy² and
  Φ(f) = ¾ dz² ≠ 0 (3.2), so it is not a branched conformal immersion.
- For m ≥ 3 the definition agrees with MinimalSurfaces §6.3b.
- z ↦ z^d on the round S² is a branched minimal immersion into S² (m = 2), with branch order d − 1
  at 0 and at ∞.
- Connectedness is needed. On the disjoint union of two discs, the inclusion into ℂ on one and a
  constant on the other is harmonic, weakly conformal and not constant, but df vanishes on an open
  set, so it is not a branched conformal immersion.
- The interior is needed. On the closed unit disc let g be holomorphic with
  g′(z) = exp(−s^(1/2)) sin(s^(1/4)), s = 1/(1 − z), principal branches; Re s ≥ 1/2 off z = 1.
  There |g′| ≤ exp(−|s|^(1/2)/√2 + |s|^(1/4)), and each derivative of g′ is exp(−s^(1/2)) times a
  combination of sin(s^(1/4)) and cos(s^(1/4)) with coefficients polynomial in s^(±1/4), so all
  tend to 0 at 1. Thus g is smooth up to the boundary, nonconstant and minimal into the flat ℂ,
  and its critical points 1 − (nπ)^(−4) accumulate at the boundary point 1, itself critical, so no
  discrete B exists.

### Examples

- The map (2x, y) on the unit square: e = 5/2, φ = 3/4, J = 2.
- z ↦ z^d on the round S²: Φ = 0, Area 4πd, branch order d − 1 at 0 and ∞.
- The flat T² ⊂ T³, area minimizing in its homotopy class.

### Dependencies

- PseudoholomorphicCurveAnalysis §2.4: Riemann surfaces and isothermal coordinates.
- PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5: products, regularity for ∂̄ and the
  similarity principle, for branch points of minimal maps into surfaces (3.4, m = 2).
- TeichmullerGeometry §§0.1, 0.4, 1.2 and 4.5: quadratic differentials, markings, Teichmüller
  space and uniformization.
- RiemannianGeometry/MinimalSurfaces §6.3b, Poincare3D §9.5: branched minimal immersions.
- Tau Ceti `TauCeti.riemannianJacobian`, `TauCeti.mapDirichletEnergyDensity`,
  `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn`,
  `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`,
  `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`,
  `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`,
  `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`.

## Layer 4: second variation, stability and stationarity

### 4.1 Second variation of the energy

Let (M, g) be a Riemannian manifold, N ⊂ ℝ^L compact, and u ∈ W^(1,2)_loc(M, N) weakly harmonic.

- V(u) is the set of compactly supported v ∈ W^(1,2) ∩ L^∞(M; ℝ^L) with v(x) ∈ T_(u(x))N for
  almost every x. On closed M the support condition is empty.
- Q_u(v) = ∫(|dv|² − ⟨tr_g II_N(u)(du, du), II_N(u)(v, v)⟩) dv_g (KS24 (2.3) and V(u), p. 11).
- For smooth u the intrinsic form, on compactly supported sections v of u*TN, is
  Q_u(v) = ∫(|∇v|² − Σ_i ⟨R^N(v, du(e_i))du(e_i), v⟩) dv_g.

*Needs:* 2.2; RiemannianGeometry §§R3, R5a and R6; SobolevMapsBetweenManifolds §§9.2 and 10.4; Tau
Ceti `CovariantDerivative.sectionalCurvature`.

- Q_u(v) = d²/dt² E(π_N(u + tv); K) at t = 0 for v ∈ V(u) supported in compact K. The proof uses
  D²π_N(v, v) = II_N(v, v) for tangent v and the weak equation with test function II_N(u)(v, v),
  which is W^(1,2) and bounded.
- Q_u is a quadratic form on V(u), invariant under isometries of ℝ^L preserving N.

**Checks.**

- For N = S^k, II(X, Y) = −⟨X, Y⟩u, so Q_u(v) = ∫(|dv|² − |du|²|v|²). Directly,
  π(u + tv) = u + tv − (t²/2)|v|²u + O(t³) and ⟨du, d(|v|²u)⟩ = |v|²|du|².
- For the flat circle N = S¹ ⊂ ℝ² = ℂ, write du = j·iu and v = w·iu with w = ⟨v, iu⟩. Then
  dv = dw·iu − wj·u, so |dv|² = |dw|² + w²|j|² while |du|²|v|² = |j|²w², and Q_u(v) = ∫|dw|² ≥ 0:
  the extrinsic term cancels the normal part of dv, as the intrinsic form with R^N = 0 says. The
  same holds factorwise for a flat torus (S¹)^L ⊂ ℝ^(2L), whose second fundamental form is not
  zero.
- For the equator u(θ) = (cos θ, sin θ, 0) of S² on a circle of length 2π, v = e₃ is tangent and
  Q_u(e₃) = ∫(0 − 1) dθ = −2π.
- On an interval, the intrinsic form along a geodesic is RiemannianGeometry §R3's index form
  ∫(⟨DV, DV⟩ − ⟨R(V, γ′)γ′, V⟩).
- For smooth u into S^k the two forms agree: dv = ∇v + Σ_i II(du e_i, v) ⊗ e^i, so
  |dv|² = |∇v|² + Σ_i⟨du e_i, v⟩², and Σ_i⟨R(v, du e_i)du e_i, v⟩ = |du|²|v|² − Σ_i⟨du e_i, v⟩².

### 4.2 Energy index and stable harmonic maps

- ind_E(u) is the supremum, in ℕ ∪ {∞}, of dim V over linear subspaces V ⊆ V(u) on which Q_u is
  negative definite. For open Ω ⊆ M, ind_E(u; Ω) is the same supremum over elements of V(u)
  supported in compact subsets of Ω (KS24 §2, p. 12).
- u is stable if ind_E(u) = 0, that is, if Q_u ≥ 0 on V(u). It is stable in Ω if
  ind_E(u; Ω) = 0, and locally stable if every point has a neighbourhood in which it is stable.

KS24 states ind_E(u; Ω) with V(u) ∩ W^(1,2)_0(Ω, ℝ^L) and without the word "max" in its display;
the two definitions give the same number when E(u; Ω) is finite, as on KS24's closed M (Checks).

*Needs:* 4.1; RiemannianGeometry §R5c.

- For smooth u on closed M, ind_E(u) is the number of negative eigenvalues of the Jacobi operator
  ∇*∇ − Σ_i R^N(·, du e_i)du e_i on u*TN. This is a Schrödinger operator in the sense of
  RiemannianGeometry §R5c, with symmetric potential.
- ind_E(u; Ω) is monotone in Ω, and ind_E(u) = sup over relatively compact Ω of ind_E(u; Ω).

**Checks.**

- Every smooth harmonic map into a manifold of nonpositive sectional curvature is stable: the
  curvature term −⟨R(v, X)X, v⟩ = −sec(v, X)|v ∧ X|² is nonnegative.
- A map minimizing E among compactly supported perturbations is stable.
- The equator S¹ → S² is unstable (4.1), and its index is at least 1.
- Constant maps are stable: du = 0, so Q_u(v) = ∫|dv|² ≥ 0.
- The identity of S² is stable. Here Q(v) = ∫(|∇v|² − |v|²) on tangent fields, and by the Bochner
  formula with Ric = g this is ∫(|dα|² + |δα|² − 2|α|²) for α = v♭. The first eigenvalue of the
  Hodge Laplacian on 1-forms of S² is 2. So Q ≥ 0, with kernel the 6-dimensional space of
  conformal vector fields.
- Let E(u; Ω) be finite, as on KS24's closed M, and v ∈ V(u) ∩ W^(1,2)_0(Ω, ℝ^L). Take
  φ_k ∈ C_c^∞(Ω, ℝ^L) converging to v in W^(1,2), a bounded smooth F : ℝ^L → ℝ^L with bounded
  derivative, equal to the identity on the ball of radius ‖v‖_∞, and v_k = P_u(F ∘ φ_k). The v_k
  lie in V(u), have compact support in Ω and a uniform L^∞ bound, and converge to P_u v = v in
  W^(1,2), since ∫_Ω |du|²|F ∘ φ_k − v|² → 0 by dominated convergence. Q_u converges along them,
  on pairs too, and a negative definite Gram matrix stays negative definite under small changes.
  So KS24's form and this one have the same index.

### 4.3 Stationary harmonic maps

A weakly harmonic u ∈ W^(1,2)_loc(M, N) is stationary if
∫(½|du|² div X − Σ_(i,j)⟨du(e_i), du(e_j)⟩⟨∇_(e_i)X, e_j⟩) dv_g = 0 for every compactly supported
smooth vector field X (KS24 (2.2), p. 11).

*Needs:* 2.1, 2.2, 3.1; DifferentialGeometry Layer 3 and DifferentialGeometry §12.3.

- Equivalently, d/dt E(u ∘ Φ_t; K) = 0 at t = 0 for the flow Φ_t of X supported in compact K.
  The derivative is minus the integral above.
- Equivalently, the stress–energy tensor S_u = ½|du|²g − u*h is weakly divergence-free.

**Checks.**

- C² harmonic maps are stationary: div S_u = −⟨τ(u), du⟩.
- For M an interval, criticality for domain variations of any u ∈ W^(1,2)(I, N) means ∫|u′|²X′ = 0
  for all X ∈ C_c^∞(I), that is, |u′|² constant almost everywhere (du Bois-Reymond). Weakly
  harmonic curves are smooth geodesics, so all of them are stationary.
- For two-dimensional M, stationarity is equivalent to the Hopf differential being weakly
  holomorphic (3.1).
- x ↦ x/|x| on B³ is stationary. Its differential is (I − x̂x̂ᵀ)/r, with x̂ = x/r, so
  u*h = (I − x̂x̂ᵀ)/r², |du|² = 2/r² and S_u = x̂x̂ᵀ/r². Away from 0, ∂_j(x_i x_j/r⁴) =
  x_i/r⁴ + x_i(3 − 4)/r⁴ = 0. The flux of S_u through the sphere of radius ε is
  ε⁻² ∫ x̂ dA = 0, so S_u is weakly divergence-free on B³.

### Examples

- The equator of S²: Q_u(e₃) = −2π, unstable.
- The identity of S²: stable, nullity 6.
- Constant maps and maps into nonpositively curved targets: stable.

### Dependencies

- RiemannianGeometry §§R3, R5a and R5c: index forms, the second fundamental form and Schrödinger
  operators.
- RiemannianGeometry §R6 and SobolevMapsBetweenManifolds §9.2: the nearest-point retraction, smooth
  on a tube, with dπ_y = P_y on N.
- SobolevMapsBetweenManifolds §10.4: tangency of the weak differential, on every source.
- DifferentialGeometry Layer 3 and DifferentialGeometry §12.3: flows and divergence.
- Tau Ceti `CovariantDerivative.sectionalCurvature`.

## Layer 5: free boundary and spectral index

### 5.1 Free-boundary harmonic maps

Let M be the closure of a relatively compact smooth domain D in a Riemannian manifold, every
component of D̄ meeting ∂D, which is RiemannianGeometry §R5e's setting. ν is the outward unit normal
(DifferentialGeometry §12.5). Let Γ ⊂ N be a closed embedded submanifold of a Riemannian manifold N.
Maps are smooth up to the boundary, as in KS24 Definition 4.17.

- (a) u : M → N is free-boundary harmonic for Γ if u is harmonic, u(∂M) ⊆ Γ, and ∂_ν u(p) is
  orthogonal to T_(u(p))Γ for every p ∈ ∂M.
- (b) For N = ℝ^(k+1) and Γ = S^k: u : M → B^(k+1) has harmonic components, u(∂M) ⊆ S^k, and
  ∂_ν u is parallel to u on ∂M (KS24b §2.4, p. 16). KS24 Definition 4.17 (p. 48) also asks
  u⁻¹(S^k) = ∂M.
- (c) A free-boundary minimal map is a weakly conformal map as in (b) from a connected surface
  (3.4). The nonconstant ones are KS24b's free boundary branched minimal immersions (KS24b
  Theorem 2.15, p. 16), whose surfaces are connected (KS24b §2.4, p. 15).

*Needs:* 2.2, 3.4; DifferentialGeometry §12.5; PDE §3.2; RiemannianGeometry §R5e; Tau Ceti
`TauCeti.outwardUnitNormal`, `TauCeti.Manifold.laplaceBeltrami`.

- (a) holds iff u is critical for E among smooth maps M → N with u(∂M) ⊆ Γ.
- (b) is (a) for Γ = S^k with values in the closed ball.
- Let M be connected and u as in (b). Then u⁻¹(S^k) = ∂M iff u is nonconstant. Prove that a
  nonconstant u has u⁻¹(S^k) = ∂M, with ∂_ν u = λu on ∂M for λ = ⟨∂_ν u, u⟩ > 0, as
  `preimage_sphere_eq_boundary_of_freeBoundary`, for a compact connected manifold with boundary,
  modelled on the half-space and carrying a C¹ metric, with ν Tau Ceti's
  `TauCeti.outwardUnitNormal`. Route:
  - Δ|u|² = 2|du|² ≥ 0 and |u|² ≤ 1. So if |u|² = 1 at an interior point, the strong maximum
    principle (PDE §3.2, in charts) makes |u|² ≡ 1, hence |du|² = 0.
  - For nonconstant u, the Hopf boundary lemma (PDE §3.2, in boundary charts, using the interior
    ball condition of a smooth boundary) gives ∂_ν|u|² > 0 on ∂M.
  - So ∂_ν u = λu with λ = ⟨∂_ν u, u⟩ > 0. Then |∂_ν u| = λ is smooth and positive, and
    ∂_ν u = |∂_ν u| u, which is KS24's formulation.
  - A C¹ metric is enough: in charts Δ_g has continuous coefficients, and PDE §3.2 asks only for
    bounded ones.

**Checks.**

- The identity of the closed unit disc is free-boundary harmonic into B²: ∂_ν x = x.
- A constant map to a point of S^k satisfies (b), since ∂_ν u = 0, but not u⁻¹(S^k) = ∂M.
- If |∂_ν u| ≡ σ is constant, every nonzero component of u is a Steklov eigenfunction with
  eigenvalue σ. For example (x, y, 0) : D² → B³ has σ = 1.
- For M an interval of length L, a nonconstant u as in (b) is affine with antipodal values at the
  two ends, and λ = 2/L.
- E(u) = ½∫_(∂M) |∂_ν u| ds for u as in (b), by Green's formula:
  ∫|du|² = ∫_(∂M) ⟨u, ∂_ν u⟩ − ∫⟨u, Δu⟩ = ∫_(∂M) λ. This holds also for constant maps, where both
  sides vanish.

### 5.2 Spectral index

- (a) For a harmonic u : (M, g) → S^k on a closed M, ind_S(u) is the number of negative
  eigenvalues, with multiplicity, of L_u = Δ⁺ − |du|² on functions (KS24 Definition 4.8, p. 41).
  This is RiemannianGeometry §R5c's scalar Schrödinger operator with potential −|du|².
- (b) Let u : M → B^(k+1) be a nonconstant free-boundary harmonic map (5.1 (b)) on a compact
  connected M. The weight ρ_u = |∂_ν u| is smooth and positive (5.1). ind_S(u) is the number of
  j ≥ 0 with σ_j(ρ_u) < 1, where σ_j are RiemannianGeometry §R5e's weighted Steklov eigenvalues,
  indexed from σ_0 = 0 (KS24 Definition 4.17, pp. 48–49; KS24b §§2.3–2.4, pp. 14–16).

The components of u are eigenfunctions for the eigenvalue 1, so (b) is KS24's condition
σ_(m−1) < σ_m = 1 for ind_S(u) = m. On surfaces, ind_S(u) = 1 is KS24b's condition that the first
eigenvalue for the boundary measure µ_u is 1. For (a) with u nonconstant on a connected closed
surface, du vanishes only at isolated points, and by the min-max principle ind_S(u) is the number
of eigenvalues below 2 of the conical metric g_u = ½|du|²g, so ind_S(u) = 1 is KS24b's condition
λ₁(M, g_u) = 2 (KS24b §2.3, p. 14). KS24 §4.2's admissible measures and L^(n−1) weights serve its
optimisation theorems and are not needed here.

*Needs:* 2.2, 4.2, 5.1; RiemannianGeometry §§R5c and R5e.

- ind_S is unchanged under isometries of S^k or B^(k+1) and isometries of M.
- In (a), the components of a nonconstant u lie in the 0-eigenspace of L_u, since τ(u) = 0 reads
  Δ⁺u = |du|²u.

**Checks.**

- A constant map from a closed manifold has L_u = Δ⁺ ≥ 0 and ind_S = 0.
- The identity of the round Sⁿ has |du|² = n, and L_u has eigenvalues −n (multiplicity 1), 0
  (multiplicity n + 1), n + 2, …. So ind_S = 1. For n = 2, ind_E(id) = 0 (4.2), so the two indices
  differ.
- The identity of the flat unit disc has ρ_u = 1 and Steklov eigenvalues 0, 1, 1, 2, 2, …, with
  eigenfunctions r^k cos kθ and r^k sin kθ. So ind_S = 1.
- For the map (x, y, 0) : D² → B³, ρ_u = 1 and ind_S = 1, as for the disc.
- A list that omits the eigenvalue 0, so that the disc's list starts 1, 1, 2, …, would give
  ind_S = 0 for the disc. The count includes σ_0 = 0, the eigenvalue of the constants.

### Examples

- The identity of the unit disc and its composition with ℝ² ⊂ ℝ³: free-boundary, ind_S = 1.
- The identity of the round Sⁿ: ind_S = 1.

### Dependencies

- RiemannianGeometry §§R5c and R5e: Schrödinger operators and weighted Steklov eigenvalues.
- PDE §3.2: the strong maximum principle and the Hopf boundary lemma.
- DifferentialGeometry §12.5: the outward normal and Green's formula.
- Tau Ceti `TauCeti.outwardUnitNormal`, `TauCeti.Manifold.laplaceBeltrami`.

## Layer 6: the harmonic map heat flow

### 6.1 Classical solutions

Let (M, g) and (N, h) be Riemannian manifolds, T ∈ (0, ∞] and u₀ : M → N continuous. A classical
solution of the harmonic map heat flow is a continuous u : M × [0, T) → N with u(·, 0) = u₀ such
that, on M × (0, T), u is C¹, each u(·, t) is C² with ∇du(t) jointly continuous, and
∂_t u = τ(u(t)) (JLS25 (1.1)–(1.2), p. 1).

*Needs:* 1.1, 2.1, 2.2.

- Restriction to [0, T′), time translation, and composition with isometries of M and N preserve
  classical solutions.
- For N ⊂ ℝ^L the equation reads ∂_t u = Δ_g u − tr_g II_N(du, du).

**Checks.**

- For smooth solutions on closed M, d/dt E(u(t)) = −∫|∂_t u|² dv_g.
- The time-independent solutions are the harmonic maps.
- For N = ℝ^L the flow is the heat equation componentwise.
- The k-equivariant ansatz Ψ(t, re^(iθ)) = (sin u cos kθ, sin u sin kθ, cos u), with u = u(t, r),
  has |∇Ψ|² = u_r² + k² sin²u/r². It reduces the flow ℝ² → S² to
  u_t = u_rr + u_r/r − k² sin(2u)/(2r²), and the energy to 2π∫₀^∞ ½(u_r² + k² sin²u/r²) r dr
  (JL22 (1.2), p. 2).
- Q(r) = 2 arctan(r^k) is a stationary solution with energy 4πk. It satisfies
  rQ_r = k sin Q, which gives Q_rr + Q_r/r = k² sin(2Q)/(2r²). The energy integral becomes
  2πk∫₀^π sin Q dQ = 4πk.
- For time-independent metrics, SingularRicciFlows §5.1's flow ∂_t χ = Δ_(g′,g)χ of maps
  χ : (M′, g′) → (M, g) is this flow, with source (M′, g′) and target (M, g).

### 6.2 Struwe's solution class and maximal solutions

Let M be a closed surface and N ⊂ ℝ^L compact, or M = ℝ² and N = S² ⊂ ℝ³.

- For 0 ≤ τ < T < ∞, V^T_τ is the set of measurable u : [τ, T] × M → N with
  sup_t E(u(t)) + ∫_τ^T (‖∂_t u(t)‖²_(L²) + ‖∇²u(t)‖²_(L²)) dt < ∞, and V^T = V^T_0 (JLS25 §2.2.1,
  p. 11, after Str85 Theorem 4.1).
- On ℝ² the energy class is H¹(ℝ²; S²), the maps u in the homogeneous Ḣ¹(ℝ²; ℝ³) with |u| = 1
  almost everywhere (JLS25 §1.1, p. 2).
- A Struwe solution on [0, T₊) with initial value u₀ of finite energy is a map in V^T for every
  T < T₊ such that ∂_t u = Δ_g u − tr_g II_N(u)(du, du) almost everywhere and t ↦ u(t) − u₀ has a
  representative continuous into L² vanishing at t = 0. The equation holds almost everywhere
  because all its terms are L¹_loc functions.
- It is maximal if no Struwe solution on a longer interval [0, T′) restricts to it.

Existence and uniqueness of the maximal solution, regularity on (0, T₊), and the energy identity
are Str85 Theorem 4.1 as restated in JLS25 Theorem 2.7 and Remark 2.8, which are cited. A larger
class of weak solutions, with ∇u ∈ L^∞(L²), ∂_t u ∈ L² and nonincreasing energy but no condition
on ∇²u, is a different notion and is not called Struwe's class.

*Needs:* 1.1, 2.2, 6.1; SobolevMapsBetweenManifolds §§4.1 and 10.1.

- Restriction: the restriction of a map in V^T_τ to [σ, S] ⊆ [τ, T] lies in V^S_σ.
- On a closed surface, a classical solution whose ∂_t u and ∇²u extend continuously to
  M × [0, T′] lies in V^(T′).

**Checks.**

- The constant-in-time map Ψ of 6.1 with u = Q lies in V^T for every T: its energy is 4πk,
  ∂_t Ψ = 0, and ∇²Ψ ∈ L²(ℝ²). Near 0, Ψ is smooth, since sin Q cos kθ is 2 Re(z^k) up to higher
  order; at infinity |∇²Ψ| decays like r^(−k−2).
- On a closed surface, a harmonic map u₀ gives the Struwe solution u(t) = u₀ with T₊ = ∞.
- For u ∈ V^T, ‖u(t) − u(s)‖_(L²) ≤ |t − s|^(1/2) (∫_s^t ‖∂_t u‖²_(L²))^(1/2), so the
  initial-value condition makes sense.

### Examples

- The corotational ansatz, Q(r) = 2 arctan(r^k) and its energy 4πk.
- Harmonic maps as stationary Struwe solutions.

### Dependencies

- SobolevMapsBetweenManifolds §§4.1 and 10.1: the energy class.
- SingularRicciFlows §5.1: comparison with the flow between families of metrics.

## Layer 7: two-valued forms and maps into ℝ-trees

### 7.1 Two-valued sections of a vector bundle

Let E → M be a real vector bundle with a continuous fibre metric (Mathlib
`IsContinuousRiemannianBundle`) and U ⊆ M open.

- E/±1 is the fibrewise quotient by a ↦ −a, with the quotient topology, and each fibre has the
  metric d([a], [b]) = min(|a − b|, |a + b|).
- A two-valued section of E over U is a continuous section v of E/±1 over U. It is C^k near a
  point if it has a C^k local lift ±s there. |v| is the well-defined function x ↦ |a| for
  [a] = v(x).
- A nowhere-zero two-valued section v has a sign cover {(x, a) : [a] = v(x)} → U, a two-sheeted
  covering, which is a ℤ/2 local system. v lifts to a section of E over U iff the sign cover is
  trivial. With I_v the real line bundle of the sign cover, v is a section of E ⊗ I_v, which is
  TW20's description (HWZ26 (5) and §3, p. 7; TW20 p. 1).

*Needs:* Mathlib `IsContinuousRiemannianBundle`, `IsCoveringMap`.

- v is continuous iff |v| is continuous and v has continuous local lifts near every point where it
  is not zero.
- Two-valued sections pull back along smooth maps and restrict to open subsets.

**Checks.**

- A section s gives the two-valued section [s], with trivial sign cover.
- On ℂ∖{0} with E trivial of rank 2, z ↦ ±(Re √z, Im √z) is nowhere zero, with |v| = |z|^(1/2)
  and holonomy −1 around 0.
- d([a], [b]) = 0 iff b = ±a, and the quotient map E → E/±1 is 1-Lipschitz on fibres.

### 7.2 ℤ/2 harmonic 1-forms

Let (M, g) be a Riemannian n-manifold without boundary, possibly noncompact or incomplete. A ℤ/2
harmonic 1-form is a pair (Z, v), with Z ⊊ M closed and v a two-valued section of T*M over M ∖ Z
(7.1), such that (HWZ26 Definition 3.1, p. 7):

- (i) every point of M ∖ Z has a neighbourhood U ⊆ M ∖ Z on which v = ±α, with α nowhere zero,
  dα = 0 and d*α = 0 for an orientation of U;
- (ii) ∫ over U ∖ Z of |v|² and of |∇v|² is finite for every open U with compact closure;
- (iii) there are C and ε > 0 with ∫ over B_r(x) of |v|² < C r^(n+ε) for every x ∈ Z and every
  r < 1 below the injectivity radius at x (Tau Ceti `TauCeti.Manifold.injectivityRadiusAt`).

Z is the zero locus. Extended by 0 over Z, v is a section of T*M/±1 over all of M (HWZ26 §3.1,
p. 7). This is the form in which 7.3 compares it with ∇u on all of R(u), which can meet the
preimage of Z in the universal cover. The extension is continuous exactly when |v| extends
continuously by 0; for TW20's notion below this is part of the definition. A nonzero ℤ/2 harmonic
1-form is non-trivial if v is not ±α for a continuous single-valued 1-form α on M ∖ Z. It is
singular at a point p if no neighbourhood U of p carries a continuous 1-form α on U ∖ Z with
v = ±α there, and singular if it is singular at some point (HWZ26 p. 3). On a closed connected
oriented 3-manifold, TW20's triple (Z, I, v), with dim_H Z ≤ 1 and |v| extending
Hölder-continuously by 0 (TW20 p. 1), is the same notion once Z is taken to be the zero set of v,
which TW20 does not require. A ℤ/2 harmonic 1-form gives such a triple: I is the line bundle of
its sign cover (7.1); Z is 1-rectifiable with locally finite 1-dimensional Hausdorff measure, so
dim_H Z ≤ 1 (HWZ26 Theorem 3.3, p. 7, for connected M of dimension at most 4); and |v| is Hölder
continuous (HWZ26 p. 9, citing Taubes, for closed M). Conversely, for a triple with v not
identically zero, (i) holds off the zero set of v, and (ii) holds: |v| is bounded, and
∫ |∇v|² ≤ K ∫ |v|² when Ric ≥ −K, by the Weitzenböck identity (HWZ26 (7), p. 8) integrated
against the cutoffs ρ_i(ln|v|) of the proof of HWZ26 Proposition 3.4, whose derivative term is
nonnegative. Condition (iii) is elementary: if |v| is Hölder continuous with exponent α and
vanishes on Z, then ∫ over B_r(x) of |v|² ≤ C r^(3+2α) for x ∈ Z, which is (iii) with ε = 2α.

*Needs:* 7.1; RiemannianGeometry §R4.6; Tau Ceti `TauCeti.SmoothForm.codifferential`,
`TauCeti.SmoothForm.exists_local_harmonic_primitive`, `TauCeti.Manifold.injectivityRadiusAt`,
`TauCeti.Manifold.laplaceBeltrami`.

- Condition (i) does not depend on the local orientation, and it is equivalent to v = ±df on small
  balls for a harmonic function f with df nowhere zero
  (`TauCeti.SmoothForm.exists_local_harmonic_primitive` gives one direction; d*df = −Δ_g f the
  other). This form needs no orientation.
- Singular at some point implies non-trivial.

**Checks.**

- On ℝ³ = ℂ × ℝ, with Z = {0} × ℝ, v = ±Re((3/2)z^(1/2) dz) = ±d Re(z^(3/2)) is a ℤ/2 harmonic
  1-form, singular at every point of Z:
  - |v| = (3/2)|z|^(1/2), so ∫ over B_r(x) of |v|² ≤ (9/4) r · (4/3)πr³ = 3πr⁴, which is (iii)
    with ε = 1;
  - |∇v|² is of order |z|⁻¹, which is locally integrable;
  - the monodromy around Z is −1.
- A nonzero harmonic 1-form α on a compact M gives (Z, ±α), with Z its zero set. Condition (iii)
  holds with ε = 2, since |α(y)| ≤ C dist(y, x) near a zero x with C uniform.
- On Tau Ceti `TauCeti.FlatKleinBottle`, ℂ modulo the glide z ↦ z̄ + 1 and the translation
  z ↦ z + i, the glide pulls dy back to −dy and the translation fixes it. So ±dy descends, with
  Z = ∅ and holonomy −1 along the glide. It is non-trivial and nowhere singular, so the converse of
  "singular implies non-trivial" fails. dx descends to a single-valued harmonic form.
- On a Riemann surface, ±Re √q for a holomorphic quadratic differential q is a ℤ/2 harmonic
  1-form vanishing at the zeros of q (HWZ26 Example 3.2). The first Check is the product of
  q = (9/4)z dz² with ℝ.

### 7.3 Regular and singular points of maps into ℝ-trees

Let (Ω, g) be a Riemannian n-manifold without boundary and T a complete ℝ-tree.

- For a map u : Ω → T, a point p is regular if u(B_r(p)) lies in a geodesic of T, the image of an
  isometric embedding of an interval, for some r > 0; equivalently, u maps some neighbourhood of p
  into a geodesic (`IsRegularPoint`). Otherwise it is singular. R(u) is open and
  S(u) = Ω ∖ R(u) is closed (HWZ26 Definition 5.3, p. 17).
- Harmonic maps into ℝ-trees are locally Lipschitz (KS93 Theorem 2.4.6, as HWZ26 Theorem 5.7,
  p. 18, restates it), and the definition above is applied to the continuous representative. For
  another representative the image of a ball is not determined by the class of u.
- If u is harmonic (2.3), then every regular point p has a ball B_r(p), one whose image lies in a
  geodesic as in the definition, on which u = ι ∘ f with ι an isometric embedding of an interval
  and f a harmonic function (2.3). A larger ball inside R(u) need not have one (Checks). Changing ι
  changes f to ±f + c, so ∇u = ±df is a well-defined two-valued section of T*Ω over R(u) (7.1).
- With the constant of 1.2, |∇u|² = |df|² on R(u). HWZ26 uses the one symbol |∇u| for the square
  root of its density (16) and for the norm of the two-valued form ∇u = ±df (§5.3, p. 20, and
  Theorem 5.19 (3)–(4), p. 22). With its constant (16) the density is |df|²/n, so the two readings
  agree only with c_n.
- Prove `exists_harmonic_factor_of_isRegularPoint`: the last two items hold for a continuous map u
  from Ω into any complete metric space X that is energy minimizing for compactly supported
  perturbations (2.3), regular points of maps into X being defined as above. That is, a regular
  point p has an open neighbourhood V on which u = ι ∘ f with f smooth and harmonic, and
  ∫ φ e_ε(u) dµ → ∫ φ |df|² dµ for φ ≥ 0 supported in V. The route:
  - f = ι⁻¹ ∘ u is continuous, and on every relatively compact open U ⊆ V it has the energy of u
    (1.2, the ι ∘ f Check), which is finite. So f lies in the Sobolev class W^(1,2)_loc(V; ℝ) and
    E(f + tψ; U) = ½∫_U |∇f + t∇ψ|² dµ for ψ ∈ C_c^∞(U) (1.2, real-valued maps).
  - The closure of U is a compact subset of V and f is continuous, so f maps it onto a compact
    interval [s₀, s₁] inside the interval on which ι is defined. f + tψ, clamped to [s₀, s₁] and
    composed with ι, equals u off the support of ψ and is a competitor for u; no extension of ι
    is needed. Clamping is 1-Lipschitz, so its energy is at most E(f + tψ; U) (1.2, the ι ∘ f
    Check). Minimality of u at t = 0 gives ∫⟨∇f, ∇ψ⟩ dµ = 0 for every ψ ∈ C_c^∞(U).
  - In a chart this says that f is a weak solution of the divergence-form equation
    ∂_j(√(det g) g^(ij) ∂_i f) = 0, whose coefficients are smooth and uniformly elliptic on
    relatively compact subdomains. So f is smooth (PDE §5.1) and Δ_g f = 0.
  - For x in the support of φ and small ε, e_ε(u)(x) = e_ε(f)(x), and the density of f is |df|²
    (1.2).

  The route uses neither that X is a tree nor that X is complete, which is the standing
  hypothesis of 1.2. For an ℝ-tree the statement covers almost every point:
  the singular set of a harmonic map into an ℝ-tree has Hausdorff dimension at most n − 2 (cited
  below).

Continuity of |∇u| with |∇u| = 0 on S(u) (HWZ26 Remark 5.13, p. 19), dim_H S(u) ≤ n − 2 (HWZ26
Theorem 5.8, p. 18; GS92 Theorem 6.4, p. 225, is the case of locally finite trees, as minimizing
maps into F-connected complexes), and the ℤ/2 harmonic 1-form v on a closed oriented
3-manifold M attached to a π₁(M)-equivariant harmonic map u from its universal cover π : M̃ → M,
with π*v = ∇u on R(u) for v extended by 0 over its zero locus (7.2) (HWZ26 Theorem 5.15, p. 20),
are cited. GS92 §6, p. 225, defines regular points of maps into complexes with flats in place of
geodesics.

*Needs:* 1.2, 2.3, 7.1, 7.2; ContinuumRandomTrees §§1.1 and 1.4; SobolevMapsBetweenManifolds §4.1;
PDE §5.1; Tau Ceti `TauCeti.IsGeodesicSpace`, `TauCeti.LambdaMetric.IsTree`,
`TauCeti.Manifold.laplaceBeltrami`, `TauCeti.Manifold.mgradient`.

- R(u ∘ ψ) = ψ⁻¹(R(u)) for diffeomorphisms ψ of Ω, and R(φ ∘ u) = R(u) for isometries φ of T.

**Checks.**

- If T is a line, every point is regular, and a harmonic u is a harmonic function.
- For one-dimensional Ω, every point of a harmonic u is regular: the image of a short interval
  under a constant-speed geodesic is a geodesic.
- Let T₃ be the tripod, three copies of [0, ∞) glued at 0, and send z ∈ ℂ to the point of the
  prong of its sector at distance (2/3)|Re z^(3/2)| from the vertex. The sectors are cut out by the
  three rays arg z ∈ {π/3, π, 5π/3}, on which Re z^(3/2) = 0.
  - Every z ≠ 0 is regular: near a point of a ray, the image lies in the two adjacent prongs, which
    form a geodesic, and u = ι ∘ Re((2/3)z^(3/2)) for a local branch.
  - 0 is singular, since every neighbourhood of 0 meets all three prongs.
  - The factorisation is local. The disc of centre 1 and radius 0.95 misses 0, so it lies in R(u).
    It contains 1 and 0.342·e^(±7πi/18), at squared distance 0.883 < 0.9025 from 1, one point in
    each sector, at distances 2/3 and about 0.035 from the vertex. So its image meets all three
    prongs off the vertex and lies in no geodesic.
- In the tripod Check, ∇u = ±Re(z^(1/2) dz) on R(u). This is the planar form of 7.2's first Check
  scaled by 2/3, and |∇u|² = |z|.

### Examples

- The ℤ/2 harmonic form ±d Re(z^(3/2)) on ℂ × ℝ, singular along {0} × ℝ.
- ±dy on the flat Klein bottle: non-trivial, nowhere singular.
- The tripod map from ℂ: one singular point, at 0.

### Dependencies

- RiemannianGeometry §R4.6: injectivity radius.
- ContinuumRandomTrees §§1.1 and 1.4: real trees and their segments, and real trees as Λ-trees.
- SobolevMapsBetweenManifolds §4.1 and PDE §5.1: the Sobolev class of the factor f and interior
  regularity of weak solutions of Δ_g f = 0, for the route of 7.3.
- Tau Ceti `TauCeti.SmoothForm.codifferential`, `TauCeti.SmoothForm.exists_local_harmonic_primitive`,
  `TauCeti.FlatKleinBottle`, `TauCeti.Manifold.injectivityRadiusAt`, `TauCeti.LambdaMetric.IsTree`,
  `TauCeti.Manifold.mgradient`.
- Mathlib `IsContinuousRiemannianBundle`, `IsCoveringMap`.

## Downstream consumers

Roadmaps on the results of the source papers would state their theorems in this vocabulary:

- eigenvalue optimisation through harmonic maps to spheres and balls (KS24, KS24b) uses 2.2, 4.2,
  4.3, 5.1 and 5.2;
- unstable minimal surfaces in symmetric spaces (SS26) uses 1.3, 2.2, 3.2, 3.3 and 3.4;
- ray structures on Teichmüller space (PW26) uses 2.3 and 3.1;
- ℤ/2 harmonic 1-forms and the Morgan–Shalen compactification (HWZ26) uses 1.2, 2.3 and Layer 7;
- bubbling for the heat flow (JLS25, JL22) uses Layer 6.

HigherTeichmullerTheoryDictionary cites SS26 for twisted pairs without defining harmonic maps;
SS26's equivariant harmonic maps, energies on Teichmüller space and minimal maps are 1.3, 2.2, 3.3
and 3.4. The least-area tori of DiffeomorphismGroupsOfThreeManifolds §5.2 are
instances of 3.3; its least-area annuli, open annuli whose compact subannuli minimize area for
their boundary, are a non-compact analogue outside 3.3's closed surfaces.

## Scope and ownership

**Owned here.** The twenty-one sections above:

- the energy of maps between Riemannian manifolds (1.1), the Korevaar–Schoen energy, its density
  and directional energies (1.2), and equivariant maps and energies (1.3);
- the tension field (2.1), harmonic and weakly harmonic maps (2.2), harmonic maps into Hadamard
  spaces and ℝ-trees (2.3), and the CAT(0) property of geodesic spaces with the four-point
  condition (2.4), a statement whose home is CATZeroSpaces Layer 6 and which is stated here in a
  section of its own;
- the Hopf differential (3.1), the area of a map (3.2), area-minimizing maps and the energy on
  Teichmüller space (3.3), and minimal maps and branched conformal immersions, including surface
  targets (3.4);
- the second variation (4.1), the energy index and stability (4.2), and stationary maps (4.3);
- free-boundary harmonic maps (5.1) and the spectral index (5.2);
- classical solutions of the heat flow (6.1) and Struwe's class (6.2);
- two-valued sections (7.1), ℤ/2 harmonic 1-forms (7.2), and regular and singular points of maps
  into ℝ-trees (7.3).

These notions have their home here, and a roadmap that uses them cites the sections above.
SobolevMapsBetweenManifolds names harmonic maps as outside its scope.

MinimalSurfacesInThreeManifolds §2.3 states a bordered-surface form of two of them: weakly
harmonic maps u ∈ W^(1,2)(Σ, K) of a compact Riemann surface Σ, possibly with boundary, into a
compact subset K of a manifold, through the first variation along a retraction with test functions
supported in the interior of Σ; and the Hopf differential ⟨u_z, u_z⟩ dz² of a harmonic map. For a
compact target N ⊂ ℝ^L with the induced metric, its weakly harmonic maps are those of 2.2 on the
interior of Σ with any conformal metric, and its Hopf differential is 3.1's Φ(u).
MinimalSurfacesInThreeManifolds §2.4 (v), that a smooth weakly conformal harmonic map is constant
or a branched minimal immersion, is 3.4's statement on the interior of a connected Σ. The general
definitions are 2.2, 3.1 and 3.4; that roadmap's are their bordered, finite-energy form.

**Cited, not redefined.**

- Branched minimal immersions into targets of dimension m ≥ 3, with branch orders and the
  equivariant form: RiemannianGeometry/MinimalSurfaces §6.3b. The second variation of area, area
  index and area stability: RiemannianGeometry/MinimalSurfaces §§6.3c and 6.3d.
- Area of Lipschitz spanning disks: Poincare3D §9.2. Branched minimal spheres in surfaces:
  Poincare3D §9.5. Area and energy of maps from Euclidean domains: Tau Ceti
  `TauCeti.parametricAreaOn` and `TauCeti.mapDirichletEnergyOn`, kept as agreement Checks.
- The harmonic map heat flow between families of metrics and on spacetimes: SingularRicciFlows
  §5.1. 6.1 is its fixed-metric case.
- Schrödinger operators and weighted Steklov eigenvalues: RiemannianGeometry §§R5c and R5e, used
  unchanged.
- The strong maximum principle and the Hopf boundary lemma: PDE §3.2. Interior regularity of weak
  solutions: PDE §5.1.
- Sobolev maps between manifolds and the properties of the nearest-point retraction:
  SobolevMapsBetweenManifolds.
- Quadratic differentials, markings, Teichmüller space and uniformization: TeichmullerGeometry.
- CAT(0) spaces and nearest-point projections: CATZeroSpaces. Real trees and the four-point
  condition: ContinuumRandomTrees. Λ-trees, the Lean form of ℝ-trees: Tau Ceti. That a geodesic
  space with the four-point condition is CAT(0) is 2.4, which 2.3 uses for complete ℝ-trees;
  CATZeroSpacesPartII §3.4 proves, through angles, that real trees are CAT(κ) for every κ, which
  contains the case of trees at κ = 0.
- The nearest-point retraction onto a submanifold of ℝ^L: RiemannianGeometry §R6.
- The round metric of the unit sphere, covariant accelerations and the outward unit normal: Tau
  Ceti.

**Outside this roadmap.**

- Existence, uniqueness and regularity of harmonic maps, including Eells–Sampson, Hartman, Al'ber,
  Schoen–Uhlenbeck and Sacks–Uhlenbeck, and of equivariant harmonic maps into trees and symmetric
  spaces (KS93, Donaldson, Corlette).
- The theorem that a harmonic map homotopic to a diffeomorphism between hyperbolic surfaces is a
  diffeomorphism (Sampson; Schoen–Yau).
- The existence of the Korevaar–Schoen density and directional energies (KS93 Theorem 1.10), and
  directional energies along Lipschitz vector fields.
- The equivalence of local and global minimizing for Hadamard targets.
- Continuity of |∇u| and the dimension and rectifiability of singular sets.
- Bubbling, the energy identity and continuous-in-time decompositions for the heat flow; Struwe's
  well-posedness.
- Eigenvalue optimisation and the measures of KS24 §4.2.
- The Morgan–Shalen compactification and harmonic map rays on Teichmüller space.
- Minimal submanifolds as such, and wave maps.
- Free-boundary maps of Sobolev class: SobolevMapsBetweenManifolds has no boundaries or traces, so
  5.1 and 5.2 are stated for maps smooth up to the boundary.
- The Gromov–Schoen order function.

## Exact supplier contracts

### From Mathlib

- `RiemannianBundle`, `IsContMDiffRiemannianBundle`, `IsContinuousRiemannianBundle`: metrics on
  tangent bundles and fibre metrics (Conventions, 7.1).
- `CovariantDerivative.leviCivitaConnection`: the Levi-Civita connections of source and target
  (2.1).
- `mfderiv`, `mvfderiv`: differentials of maps, into manifolds and into vector spaces (1.1, 2.1,
  5.1).
- `stdOrthonormalBasis`: orthonormal bases of tangent spaces (1.1, 1.2, 2.1).
- `IsRiemannianManifold`: a Riemannian manifold whose distance is its Riemannian distance (1.2).
- `IsQuotientCoveringMap`, `IsCoveringMap`: coverings with a group action and sign covers (1.3,
  7.1).
- `MeasureTheory.IsFundamentalDomain`: fundamental domains for the equivariant energy (1.3).
- `MeasureTheory.Measure.toSphere`: the area measure of a unit sphere (1.2).
- `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`: change of variables in charts,
  for real-valued maps (1.2).
- `InnerProductSpace.HarmonicOnNhd`: harmonic functions on Euclidean domains (2.2).

### From Tau Ceti

- `TauCeti.riemannianVolume`, `TauCeti.Manifold.mgradient`, `TauCeti.Manifold.divergence`,
  `TauCeti.Manifold.laplaceBeltrami`: the Riemannian measure and calculus (Conventions, 2.1, 5.1,
  7.3).
- `TauCeti.Manifold.dirichletEnergy`, `TauCeti.mapDirichletEnergyDensity`,
  `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn`, `TauCeti.riemannianJacobian`,
  `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`,
  `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`,
  `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`,
  `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`: energy, area density and area of maps
  from Euclidean domains, for the agreement Checks of 1.1 and 3.2 and the Lean statements of 3.2.
- `CovariantDerivative.pullback`: the pull-back connection along a map (2.1).
- `CovariantDerivative.acceleration`: the covariant acceleration of a curve, in the form of the
  tension field (2.1).
- `TauCeti.sphereRoundMetric`: the round metric of the unit sphere, induced from the ambient inner
  product (2.1).
- `TauCeti.outwardUnitNormal`: the outward unit normal at boundary points (5.1).
- `TauCeti.LambdaMetric`, `TauCeti.LambdaMetric.IsTree`, `TauCeti.LambdaMetric.IsTree.four_point`:
  Λ-trees at Λ = ℝ as ℝ-trees, and their four-point inequality (Conventions, 2.3, 2.4, 7.3).
- `CovariantDerivative.sectionalCurvature`: the curvature term of 4.1 and 4.2.
- `TauCeti.Manifold.riemannianExp`, `TauCeti.Manifold.expDomain`,
  `TauCeti.Manifold.injectivityRadiusAt`: the exponential map (1.2) and injectivity radius (7.2).
- `TauCeti.flowOf`: flows of vector fields (1.2).
- `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`: a weak
  directional derivative in L² for a locally integrable function whose distributional derivative
  is bounded by the L² norm of test functions, on an open subset of a normed space, for real
  functions of finite energy (1.2).
- `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isQuotientCoveringMap`,
  `TauCeti.UniversalCover.isLocalRiemannianIsometry_proj`,
  `Bundle.ContMDiffRiemannianMetric.universalCover`, `TauCeti.UniversalCover.loopDeckHom`,
  `TauCeti.UniversalCover.deckFundamentalGroupEquiv`,
  `TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op`,
  `IsQuotientCoveringMap.deckIsometry`, `TauCeti.IsLocalRiemannianIsometry`, `TauCeti.Isom`:
  equivariant maps (1.3).
- `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`: Hadamard targets and four-point spaces (2.3,
  2.4, 7.3).
- `TauCeti.SmoothForm.codifferential`, `TauCeti.SmoothForm.exists_local_harmonic_primitive`:
  coclosed forms and local harmonic primitives (7.2).
- `TauCeti.FlatKleinBottle`: the Klein bottle Check of 7.2.

### From TauCetiRoadmap.SobolevMapsBetweenManifolds

- §4.1 (vector-valued W^(1,p)_loc), §4.8 (the colocal weak differential), §5.1 (the operator-norm
  convention), §5.4 (intrinsic energy classes), §9.2 (the nearest-point retraction: dπ_y = P_y on
  N and the Lipschitz bound), §10.1 (W^(1,p)_ι(M, N) and tangency on a compact source) and §10.4
  (comparison of extrinsic and intrinsic classes, with the local comparison on every source, which
  gives tangency there): Sobolev maps in the Conventions, 1.1, 2.2, 3.2, 4.1 and 6.2, §10.1 for the
  closed surfaces of 6.2.
- §2.3 (local mollification) and §4.1 with F = ℝ: real functions of finite energy are Sobolev,
  with density |∇f|² (1.2), and the factor of 7.3.

### From TauCetiRoadmap.RiemannianGeometry

- Conventions (curvature, Δ⁺): the conventions of this roadmap.
- R3 (index forms): the interval Check of 4.1.
- R4.6 (cut locus and injectivity radius): the comparison with HWZ26 in 1.2, and 7.2.
- R5a (immersion geometry, second fundamental form): 2.1, 4.1.
- R5c (Schrödinger operators on compact manifolds and relatively compact domains): 4.2, 5.2.
- R5e (weighted Steklov eigenvalues σ_j(ρ), indexed from σ_0 = 0, on relatively compact smooth
  domains): 5.1, 5.2.
- R6 (the nearest-point retraction onto a closed-image embedded submanifold of a Euclidean space,
  smooth on a tube): π_N in the Conventions, 2.2 and 4.1.
- RiemannianGeometry/MinimalSurfaces §6.3b (branched minimal immersions, m ≥ 3, and their
  equivariant form), §6.3c and §6.3d (area index and stability): 1.3, 3.4.
- RiemannianGeometry/Surfaces §5.1 (conformal invariance of the scalar Dirichlet energy): 1.1.

### From TauCetiRoadmap.HopfRinow

- Layer 1 (the geodesic flow and the exponential map): 1.2, 2.1.
- Layer 2 (normal neighbourhoods and the Gauss lemma): the comparison with HWZ26 in 1.2.

### From TauCetiRoadmap.DifferentialGeometry

- Layer 3 (flows): 1.2, 4.3. 12.3 (divergence, Hessian, Laplace–Beltrami), 12.4 (Riemannian
  measure and d(ι_X dV) = (div X) dV), 12.5 (divergence theorem, outward normal, Green's formula):
  1.1, 1.2, 2.1, 4.3, 5.1.

### From TauCetiRoadmap.TeichmullerGeometry

- §0.1 (on a closed curve X, the canonical bundle K_X, its tensor powers and the holomorphic
  quadratic differentials H⁰(X, K_X^⊗2), identified there from ComplexKahlerGeometry K4), §0.4
  (markings), §1.2 (Teichmüller space as the marked quotient) and §4.5 (uniformization): 3.1,
  3.3.

### From TauCetiRoadmap.PseudoholomorphicCurveAnalysis

- §2.4 (isothermal coordinates and bordered Riemann surfaces): Riemann surfaces in Layer 3.
- §1.2 (embeddings, products and composition), §3.2 (interior estimates and regularity for ∂̄) and
  §3.5 (similarity principle and unique continuation): the m = 2 case of 3.4, isolated zeros of
  f_z and the factorisation f_z = z^k ψ with ψ smooth.

### From TauCetiRoadmap.Poincare3D

- §9.5 (branched minimal spheres in surface targets): the m = 2 case of 3.4 for spheres.

### From TauCetiRoadmap.PDE

- §3.2 (strong maximum principle and Hopf boundary lemma): 5.1.
- §5.1 (interior regularity of weak solutions of divergence-form equations; smooth coefficients
  give smooth solutions): the factor f of 7.3, and the Checks of 2.3 on real-valued maps.

### From TauCetiRoadmap.SingularRicciFlows

- §5.1 (harmonic map heat flow between families of metrics): the comparison Check of 6.1.

### From TauCetiRoadmap.ContinuumRandomTrees

- §1.1 (real trees and segments) and §1.3 (real trees satisfy the four-point condition): 2.3, 7.3.
- §1.4 (the bridge with Λ-trees: on a nonempty metric space, real trees are the Λ-trees at
  Λ = ℝ with d = dist): the Lean form of ℝ-trees (Conventions, 2.3, 7.3).

### From TauCetiRoadmap.CATZeroSpaces

- §1.1 (CAT(0) through midpoints and the CN inequality): 2.3 and 2.4, whose conclusion is that
  notion.
- §3.3 (nearest-point projections, with the 1-Lipschitz remark): 2.3.

## References

For a work listed with an arXiv identifier, the section, theorem, equation and page numbers cited
above are those of that arXiv version, which may differ from the journal's. The pages of GS92 are
those of the journal.

- M. Karpukhin, D. Stern, *Existence of harmonic maps and eigenvalue optimization in higher
  dimensions*, Invent. Math. 236 (2024); arXiv:2207.13635v1 (KS24).
- N. Sagman, P. Smillie, *Unstable minimal surfaces in symmetric spaces of non-compact type*, Ann.
  of Math. 204 (2026); arXiv:2208.04885v2 (SS26).
- S. He, R. Wentworth, B. Zhang, *ℤ/2 harmonic 1-forms, ℝ-trees, and the Morgan–Shalen
  compactification*, Invent. Math. 245 (2026); arXiv:2409.04956v2 (HWZ26).
- H. Pan, M. Wolf, *Ray structures on Teichmüller space*, Acta Math. 236 (2026);
  arXiv:2206.01371v3 (PW26).
- M. Karpukhin, D. Stern, *From Steklov to Laplace: free boundary minimal surfaces with many
  boundary components*, Duke Math. J. 173 (2024); arXiv:2109.11029v1 (KS24b).
- J. Jendrej, A. Lawrie, W. Schlag, *Continuous in time bubble decomposition for the harmonic map
  heat flow*, Forum Math. Pi 13 (2025); arXiv:2304.05927v1 (JLS25).
- J. Jendrej, A. Lawrie, *Bubble decomposition for the harmonic map heat flow in the equivariant
  case*, arXiv:2210.14963v1 (JL22).
- R. A. Wentworth, *Higgs bundles and local systems on Riemann surfaces*, arXiv:1402.4203v3
  (Wen16).
- C. H. Taubes, Y. Wu, *Examples of singularity models for ℤ/2 harmonic 1-forms and spinors in
  dimension 3*, arXiv:2001.00227v2 (TW20).
- M. Gromov, R. Schoen, *Harmonic maps into singular spaces and p-adic superrigidity for lattices
  in groups of rank one*, Publ. Math. IHÉS 76 (1992), 165–246 (GS92).
- G. Daskalopoulos, S. Dostoglou, R. Wentworth, *Character varieties and harmonic maps to
  ℝ-trees*, arXiv:math/9810033v1 (DDW98).
- N. J. Korevaar, R. M. Schoen, *Sobolev spaces and harmonic maps for metric space targets*, Comm.
  Anal. Geom. 1 (1993), 561–659 (KS93), cited by locator.
- M. Struwe, *On the evolution of harmonic mappings of Riemannian surfaces*, Comment. Math. Helv.
  60 (1985), 558–581 (Str85), cited by locator.
