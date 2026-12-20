<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reading the canonical orientation of δ₀ as h_can; charge conjugation on moduli spaces and Fredholm determinant lines; convention comparison","state":"partial"},{"id":"Layer 1","remaining":"count-admissible J, regularity of embedded curves with c₁(N)[S] + χ(S) ≤ 0, and the multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"labels of actual embedded tori: connect each orbit torus's normal loop to a model loop, whose signs are proved","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, generic inputs to the good-curve theorem, the fixed-J count and curve-path bifurcation models","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Hermitian theorem on compact families (refined bound only in the flat model)","state":"partial"},{"id":"Layer 6","remaining":"the §6.1 reconstruction, E ≃ O(Σ mₐCₐ) for nonempty limits, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"moment quantization for actual slices, global disc foliation over N_C, confined-limit classification, compressed inverse, finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, full determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"integral pullback to a line isomorphism, empty neighbourhoods and the wall values of §10.3–§10.4","state":"partial"},{"id":"Layer 11","remaining":"labels for general orbit-torus loops, canonical-to-Wang orientation, generic-to-block localization, Lefschetz comparison","state":"partial"}],"readme_sha":"9d5fa7e4ef6d0fe312bfb75896e7cbaabe90a224d103c45144325c1b1c8476d4","roadmap":"TaubesGromov","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, Taubes's plane-vortex theory, is done. The coarse bounds, the good-curve theorem, automatic regularity and the block-`J` zeta identity on S¹ × Y_φ are proved. SW = Gr (Layer 9) has not begun; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices**: framed degree-m vortices are classified by their zero divisors, and their moduli space is diffeomorphic to Sym^mℂ, collisions included ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's coarse bounds for solutions**: solutions on a closed manifold satisfy |χ|² ≤ 1 + O(1/r) and the curvature, L¹ and L² bounds ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The good-curve structure theorem**: in a good class, a positive cycle through d(e)/2 points consists of embedded curves, and only tori repeat. It assumes regularity hypotheses ([`isGoodCycle_of_linearCombination_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RawCycle.html#TauCeti.isGoodCycle_of_linearCombination_eq)).
- **Automatic regularity of embedded curves**: the normal operator of an embedded pseudoholomorphic curve is onto when c₁(N)[S] + χ(S) > 0, so exceptional spheres are rigid. This is the surjectivity half of McDuff–Salamon's Theorem C.1.10 ([`sobolevL_normalCauchyRiemannOperator_surjective_of_evalFundamentalClass_add_eulerChar_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Vanishing.html#TauCeti.SmoothEmbedding.sobolevL_normalCauchyRiemannOperator_surjective_of_evalFundamentalClass_add_eulerChar_pos)).
- **Taubes's count on the suspension is the orbit zeta function**: take a block `J` on (ℝ/ℤ) × Y_φ, with φ nondegenerate at every period. In each cross class χc, torsion included, the weighted count of embedded J-curves is the zeta coefficient at c, with the orbit tori carrying return-map labels ([`intCast_configurationCount_isEmbeddedPseudoholomorphicImage_circleCrossHom_eq_coeff_orbitZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/EmbeddedCount.html#TauCeti.SmoothMappingTorus.intCast_configurationCount_isEmbeddedPseudoholomorphicImage_circleCrossHom_eq_coeff_orbitZeta)).

### Notable definitions and infrastructure

- **The canonical orientation of δ₀**: the complex orientation of δ_ω transported to δ₀ = (−d*, √2 d⁺), the source of Taubes's homology orientation ([`asdDeformationCanonicalOrientation`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/CanonicalOrientation.html#TauCeti.SeibergWitten.asdDeformationCanonicalOrientation)).
- **Positive cohomology assignments**: integer charges on discs with the laws of Taubes's Proposition 6.1; the framed charges of large-parameter fields converge to one ([`PositiveCohomologyAssignment`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/PositiveCohomologyAssignment.html#TauCeti.PositiveCohomologyAssignment)).
- **The line 𝒪(Σ mᵢ Cᵢ) of a weighted cycle**: built by clutching around framed tubes, with a canonical section vanishing to order mᵢ on each core. Its c₁ is Poincaré dual to the cycle; §6.1c compares the limit line with it ([`tubeDivisorCore`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PontryaginThom/DivisorLine.html#TauCeti.tubeDivisorCore)).

### Roadmap coverage

**Layer 4 is done.** **Layer 9 is untouched**: the index has no Seiberg–Witten invariant or comparison theorem. **All the others are partial.**

- **Layer 0** has the Kähler case, the canonical orientation of δ₀, charge conjugation on spinors and connections, and point-pairing nonvanishing. It lacks h_can, conjugation on moduli spaces and determinant lines, and the convention comparison.
- **Layers 1–3** have the count algebra, adjunction and genus bounds, and Gromov's finiteness. They also have automatic regularity, positivity of intersections, the good-curve theorem, and model bifurcations including period doubling. They lack a count-admissible `J`, the compactness adapter, the fixed-`J` count and the curve-path bifurcation models.
- **Layer 5** has the coarse bounds, the projected equations and the canonical connection A₀ of a unit spinor as a global connection form. It lacks the Hermitian theorem on compact families; the refined bound exists only in the flat model.
- **Layers 6–8** have stabilized framed charges and their limits, and the empty-support case of the limit line. They also have Taubes's ball compactness, vortex moments and uniform vacuum inverses. They lack the §6.1 reconstruction, moment quantization for actual solutions, the uniform inverse and exhaustiveness.
- **Layer 10** has the product `Spinᶜ` identification, the energy identity, integral pullback of labels and the wall class. It lacks the line isomorphism, the empty neighbourhoods and the wall values.
- **Layer 11** has the zeta identity, model orbit-torus labels and Hamiltonian nondegeneracy. It also knows that the zeta function does not depend on the perturbation. It lacks labels for general loops, the Wang comparison, localization and the degenerate comparison.

## The frontier

- **Labels of actual orbit tori (Layers 2 and 11).** Model loops realize every Conley–Zehnder index, with return-map signs that persist along nondegenerate families. Remaining: connect each orbit torus's normal loop to a model, so that its label is derived rather than prescribed.
- **Degenerate return maps (§11.4).** The perturbations exist, and the perturbed zeta function does not depend on which is chosen. Remaining: the comparison with the homological Lefschetz series, and the deformation of the count.
- **The line of the limit (§6.1).** The empty-support case is done, and 𝒪(Σ mᵢ Cᵢ) is dual to its cycle. Remaining: the §6.1 reconstruction of the curves, then E ≃ 𝒪(Σ mₐ Cₐ) for actual limits.
- **Count-admissible `J` (§1.3).** Automatic regularity covers c₁(N)[S] + χ(S) > 0. Remaining: generic regularity for everything else, including square-zero tori and their covers.
- **The Hermitian curvature theorem (Layer 5).** Remaining: close the barrier on compact families, beyond the flat model.
