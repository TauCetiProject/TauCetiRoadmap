<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"charge conjugation on the actual equations, moduli spaces and determinant lines; orientation transport along δ_t for non-Kähler ω; convention comparison","state":"partial"},{"id":"Layer 1","remaining":"count-admissible J, regularity of normal operators of general embedded curves, and the multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"determinant labels of actual embedded tori, including assembling the known kernels and model signs of orbit tori into labels","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, generic inputs to the good-curve theorem, the fixed-J count and curve-path bifurcations","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, the barrier remainder bound and the Hermitian theorem on compact families","state":"partial"},{"id":"Layer 6","remaining":"the §6.1 reconstruction theorem, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"global disc foliation over N_C, graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates, finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"integral pullback to a line isomorphism, empty neighbourhoods and the wall application of §10.3–§10.4","state":"partial"},{"id":"Layer 11","remaining":"labels of actual orbit tori, canonical-to-Wang orientation, generic-to-block localization, degenerate return maps","state":"partial"}],"readme_sha":"9d5fa7e4ef6d0fe312bfb75896e7cbaabe90a224d103c45144325c1b1c8476d4","roadmap":"TaubesGromov","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, Taubes's plane-vortex theory, is done. The coarse bounds, the good-curve theorem (under regularity hypotheses) and the block-`J` orbit-zeta identity (with return-map labels) are proved. SW = Gr (Layer 9) is untouched; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed vortices of degree m are classified by their zero divisors. Their moduli space is diffeomorphic to Sym^mℂ, collisions included, and the deformation operator is onto with index 2m ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r), together with Taubes's curvature, L¹ and L² bounds ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The good-curve structure theorem** — a positive cycle in a good class through d(e)/2 points consists of embedded curves, and only tori repeat. It assumes regularity, nonnegative intersections and the point count on each curve ([`isGoodCycle_of_linearCombination_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RawCycle.html#TauCeti.isGoodCycle_of_linearCombination_eq)).
- **The orbit-torus count is the orbit zeta function** — take a block `J` on the suspension of a diffeomorphism that is nondegenerate at every period. For every c ∈ H₁(Y_φ), torsion included, the count of orbit tori in the class of c is the zeta coefficient at c ([`intCast_configurationCount_circleCrossHom_eq_coeff_orbitZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/Zeta.html#TauCeti.SmoothMappingTorus.intCast_configurationCount_circleCrossHom_eq_coeff_orbitZeta)).

### Notable definitions and infrastructure

- **Orbit-torus determinant signs** — given a unitary frame compatible with the return map P, the untwisted orbit-torus operator has sign sgn det(1 − P). Its twist along the orbit has sign sgn det(1 + P) ([`sign_detLineEquivOfBijective_periodicTorusOperator_eq_sign_det_of_frame`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/FrameOrientation.html#TauCeti.sign_detLineEquivOfBijective_periodicTorusOperator_eq_sign_det_of_frame)).
- **The charge-conjugation sign** — the point-pairing sign ε_det(−1)^k = (−1)^((1−b₁+b⁺)/2) and the sign on the split deformation operator are proved in the abstract ([`neg_one_pow_mul_neg_one_pow_eq_negOnePow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ConjugationSign.html#TauCeti.SeibergWitten.neg_one_pow_mul_neg_one_pow_eq_negOnePow)).
- **The chart of a tube of `J`-holomorphic normal discs** — a local chart in which `J` is standard on vertical vectors, the coordinates in which §7.8 states its coefficient laws ([`exists_pos_exists_openPartialHomeomorph_pullbackEnd_apply_zero_mk_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Disc/TubeChart.html#TauCeti.exists_pos_exists_openPartialHomeomorph_pullbackEnd_apply_zero_mk_eq)).

### Roadmap coverage

- **Layer 4 is done**, including the comparison with the affine Sobolev model: every smooth vortex has [a framed-gauge representative in A_m^s](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/Moduli.html#TauCeti.Vortex.exists_framedGaugeGroup_smul_mem_framedFieldSpace).
- **Layer 9 is untouched.** The index has no Seiberg–Witten invariant and no comparison theorem.
- **Layers 0–3, 5–8, 10 and 11 are partial.**
  - **Layer 0** has the Kähler case, the sign algebra of charge conjugation, conjugation of the equations pointwise and in the flat model, and c₁(conj E) = −c₁(E). It lacks conjugation on the actual moduli spaces and determinant lines, transport for non-Kähler ω, and the convention comparison.
  - **Layers 1–3** have the count algebra, adjunction, Gromov's finiteness, torus normal operators in coefficient form and the good-curve theorem. As of this window, they also have the tangent–normal splitting of complex orientations along pseudoholomorphic embeddings. They lack a count-admissible `J`, the compactness adapter and the fixed-`J` count.
  - **Layer 5** has the coarse bounds, the local Hermitian barrier identity and zero localization. It lacks A₀ and the Hermitian theorem on compact families.
  - **Layers 6–8** have charge limits, positive currents, slice limits on a J_N-curve, confined flat limits as vortices, the disc tube with a local chart, and reduction tools. They lack the §6.1 reconstruction, the uniform inverse and exhaustiveness.
  - **Layer 10** has the intersection form, the product `Spinᶜ` identification and the product energy identity. It lacks integral pullback, empty neighbourhoods and the wall values.
  - **Layer 11** has the zeta identity with return-map labels, invariance under four kinds of bifurcation, and the kernels of the actual orbit-torus operators, which are nondegenerate through period N when φ is nondegenerate through 2N. It lacks the actual labels, the Wang comparison, localization and the degenerate case.

## The frontier

- **Labels of actual orbit tori (Layers 2 and 11).** Kernels, nondegeneracy and the model signs sgn det(1 ∓ P) are in place. What remains is to assemble them into labels of the actual operators for the zeta identity.
- **Charge conjugation on moduli spaces (Layer 0).** The sign arithmetic and the pointwise, flat-model and Chern-class inputs exist. Still needed: the map on actual equations, gauge groups and determinant lines.
- **Curve reconstruction (Layers 6–7).** Still needed: global patching of the disc foliation over N_C, the §6.1 theorem rebuilding a curve from its charges, and the global limiting cycle.
- **The Hermitian curvature theorem (Layer 5).** Bound the barrier remainder, run the maximum principle on compact families, and build A₀.
- **Product support (Layer 10).** Upgrade the real pullback of labels to a line isomorphism, then prove empty neighbourhoods and the wall values of §10.3–§10.4.
