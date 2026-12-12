<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"transport along δ_t for non-Kähler forms, charge conjugation on equations and determinant lines with ε_det, convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators beyond the trivial line over a torus, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"determinant labels for actual curves, including elliptic orbit tori and the actual twisted normal operators of orbit tori","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, generic inputs to the good-curve theorem, the fixed-J count and curve-path bifurcations","state":"partial"},{"id":"Layer 4","remaining":"comparison of smooth framed vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, the barrier remainder bound and the Hermitian theorem on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"actual orbit-torus normal operators, canonical-to-Wang orientation, block localization, deformation comparison for degenerate return maps","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Proved so far: Taubes's vortex theory, his coarse bounds, the good-curve theorem under regularity hypotheses, and the block-J orbit-torus zeta identity, class by class over H₁(Y_φ). SW = Gr (Layer 9) is untouched; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors. Their moduli space is diffeomorphic to Sym^mℂ, collisions included, and the deformation operator is onto with index 2m ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r) and Taubes's curvature, L¹ and L² bounds ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The good-curve structure theorem** — a positive cycle in a good class through d(e)/2 points consists of embedded curves, and only tori repeat. Regularity, nonnegative intersections and the point count on each curve are assumed ([`isGoodCycle_of_linearCombination_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RawCycle.html#TauCeti.isGoodCycle_of_linearCombination_eq)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a diffeomorphism nondegenerate at every period, and every c ∈ H₁(Y_φ), torsion included, the count of orbit tori in the class of c is the zeta coefficient at c, with return-map labels ([`intCast_configurationCount_circleCrossHom_eq_coeff_orbitZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/Zeta.html#TauCeti.SmoothMappingTorus.intCast_configurationCount_circleCrossHom_eq_coeff_orbitZeta)).
- **Taubes's operator on a Kähler surface** — when ω is Kähler, δ_ω equals the Atiyah–Hitchin–Singer operator δ₀. So b₁ is even and b₂⁺ odd ([`complexDeformationOperator_eq_asdDeformationOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/Kahler.html#TauCeti.SeibergWitten.complexDeformationOperator_eq_asdDeformationOperator)).

### Notable definitions and infrastructure

- **The deformation path of Layer 0** — every δ_t from δ₀ to δ_ω has index b₁ − b₀ − b₂⁺ and a Hodge decomposition. The complex orientation of δ_ω is to be transported along this path ([`index_deformationHomotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/Index.html#TauCeti.SeibergWitten.index_deformationHomotopy)).
- **Normal operators on a torus in coefficient form** — every real Cauchy–Riemann operator on the trivial line over a torus is ∂̄ + ν + μ conj. Its determinant signs, on finite covers too, are the model's ([`apply_eq_torusCauchyRiemannOperator`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Torus/Coefficient.html#TauCeti.IsRealCauchyRiemannOperator.apply_eq_torusCauchyRiemannOperator)).
- **Charge conjugation of spinors between labels** — a conjugate-linear isometry from the spinors of label E to those of K ⊗ E⁻¹. It reverses the quadratic form: the pointwise input to §0.2 ([`halfSpinorBundleChargeConjTwistEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/LabelConjugation.html#TauCeti.OrthonormalFrameBundle.halfSpinorBundleChargeConjTwistEquiv)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra, the index and Hodge decomposition along δ_t, transport across a regular crossing and pointwise charge conjugation. It lacks transport along δ_t for general ω, conjugation on the moduli spaces with its sign, and the convention comparison.
  - **Layers 1–3** have the weight and count algebra, adjunction, Gromov's finiteness, torus-model twist signs (all twists of the hyperbolic models, finite covers) and the good-curve theorem from hypotheses. They lack actual normal operators beyond the trivial line over a torus, a count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the comparison of smooth vortex orbits with the affine model.
  - **Layer 5** has the coarse bounds, uniform zero localization, the projected equations and the barrier identity. It lacks A₀, the remainder bound and the Hermitian theorem on compact families.
  - **Layer 6** has charge limits, disc charges along smooth maps, and compactness and positivity of currents. It has no curve reconstruction.
  - **Layers 7–8** have reduction tools, corrected residuals along a moving divisor, limits of Newton coefficients of slices, and flat-model graft and confined-limit results. They lack the physical graft, the uniform inverse and exhaustiveness.
  - **Layer 10** has the suspension's canonical class, the intersection form and a complex positive frame for ker δ_ω. It lacks product support and the wall application.
  - **Layer 11** has the zeta identity class by class. It also has count invariance under period doubling, resonant, transcritical and saddle-node bifurcations. It lacks the actual orbit-torus normal operators, the canonical-to-Wang comparison and the degenerate case.
- **Layer 9 is untouched.**

## The frontier

- **Orbit-torus labels (Layers 2 and 11).** Hyperbolic models and covers are done. What remains is the elliptic model and identifying the actual normal operators of orbit tori with ∂̄ + ν + μ conj.
- **Charge conjugation on moduli spaces (Layer 0).** Extend the pointwise map to the equations, gauge groups and determinant lines, and prove the sign ε_det(−1)^k.
- **Orientation transport (Layer 0).** Transport the complex orientation of δ_ω along δ_t to δ₀ for a non-Kähler symplectic form.
- **The Hermitian curvature theorem (Layer 5).** Bound the barrier remainder, run the maximum principle on compact families and build A₀.
- **Curve reconstruction (Layers 6–7).** Use the limits of the Newton coefficients to build the root multigraph and the limiting curve.
