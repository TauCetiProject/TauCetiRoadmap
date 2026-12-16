<!--tauceti-status:v1 {"roadmap":"SpectralSteepestDescent","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51","ts":"2026-12-10T15:31:02Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Shampoo identity 1.4, reverse and Frobenius self-duality, Cauchy–Schwarz and isometric invariance of the trace pairing","state":"partial"},{"id":"Layer 2","remaining":"Lidskii and the Ky Fan perturbation bound, the Fan–Hoffman theorem, the Frobenius nearest isometric embedding","state":"untouched"},{"id":"Layer 3","remaining":"an explicit sorted singular-value list for the iterates, and the operator-norm normalization variant of 3.4","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Muon five-step descent instance and the cubic and quintic direction limits of 5.2","state":"partial"},{"id":"Layer 6","remaining":"matrixPolarFactor and the matrix forms of 1.2, 1.4, 3.2 and 5.2","state":"untouched"}],"readme_sha":"5b6f78e7e61d9be9e77ba1e0e65a24a3f77cc2b5e5381c6a5d248cc9ffaee400","roadmap":"SpectralSteepestDescent","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51"}-->
# Status: SpectralSteepestDescent

This file documents the status of the SpectralSteepestDescent roadmap up until `4b0afec` (2026-12-10T15:31:02Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Operator–nuclear duality, odd polynomial iterations on maps and the scalar dynamics of the cubic, quintic and Muon maps are in place, and spectral steepest descent is proved with its polar-factor instance. The Muon and Newton–Schulz descent instances, the Shampoo identity and part of Layer 1 are still open. Nearest isometries (Layer 2) and the matrix interface (Layer 6) have not begun.

### Named results

**Spectral steepest descent** — if G is the trace-pairing gradient of f and the derivative is L-Lipschitz along the step, every direction D with ‖D‖ ≤ ρ and ⟪G, D⟫ ≥ κN₁(G) satisfies f(W − ηD) ≤ f W − ηκN₁(G) + (L/2)η²ρ², and the polar factor with step N₁(G)/L decreases f by at least N₁(G)²/(2L) ([`TauCeti.spectral_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent)).

**Operator–nuclear trace duality** — the nuclear seminorm is the greatest real trace pairing over contractions, attained at the polar factor, which is the maximizer of least Frobenius norm. So the derivative of f, measured in the operator norm's dual, has norm N₁(G) for the trace-pairing gradient G ([`LinearMap.isGreatest_re_trace_adjoint_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.isGreatest_re_trace_adjoint_comp), [`TauCeti.norm_fderiv_eq_nuclear`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.norm_fderiv_eq_nuclear)).

**Spectral form of odd polynomial iterations** — k steps of an odd polynomial step take X to U p^[k](|X|), so the errors and alignment are explicit in the singular values ([`TauCeti.oddStep_iterate_eq_polarFactor_comp_cfc`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.oddStep_iterate_eq_polarFactor_comp_cfc)).

**Convergence of Newton–Schulz to the polar factor** — the cubic iterates converge to the polar factor when every singular value is below √3, and the quintic iterates when every one is at most 1 ([`TauCeti.tendsto_oddStep_cubicCoeffs_iterate`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.tendsto_oddStep_cubicCoeffs_iterate), [`TauCeti.tendsto_oddStep_quinticCoeffs_iterate`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.tendsto_oddStep_quinticCoeffs_iterate)).

**The Muon band** — Muon's quintic never converges to 1, but it keeps [17/25, 5/4] invariant, every s ∈ (0, 5/4] enters this band within 1 + ⌈log₃(3/(10s))⌉ steps, and every s ∈ [1/270, 5/4] is in it after five ([`TauCeti.muon_iterate_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/NewtonSchulz.html#TauCeti.muon_iterate_mem_Icc), [`TauCeti.muon_iterate_five_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/NewtonSchulz.html#TauCeti.muon_iterate_five_mem_Icc)).

### Notable definitions and infrastructure

- **The odd polynomial step** [`TauCeti.oddStep`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.oddStep), X ↦ Σⱼ cⱼ X(X†X)ʲ, covers the cubic, quintic and Muon steps at once, with the three-term form that Muon implementations use.
- **The Muon direction** [`TauCeti.muonDirection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.muonDirection), k Muon steps from ‖A‖_F⁻¹A, is what the missing Muon descent instance must bound.
- **Functions of the modulus behind the polar factor.** The operator norm, Frobenius norm and [alignment with X](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/FunctionOfModulus.html#LinearMap.traceInner_polarFactor_comp_cfc) of U f(|X|) are read off the nonzero singular values; Layer 3's error identities follow.

### Roadmap coverage

- **Layer 4 is done.** Cubic and quintic convergence with error bounds, and Muon's fixed points, band, entry time and five-step bound are all proved. The cubic and quintic scalar statements are in the published library, though earlier reports missed them.
- **Layer 3 is done except for two small pieces.** Not in evidence: an explicit sorted singular-value list for the iterates (the modulus formula gives it) and the ‖A‖_op normalization variant.
- **Layer 1 is partial.** 1.2's duality and maximizers, and the 1.3 polar-factor API (scaling, singular values, isometry criteria, isometric extension, agreement with the matrix unitary factor) are done. A named `traceInner` exists with bilinearity, symmetry and ⟪A, A⟫ = ‖A‖_F². Its Cauchy–Schwarz and invariance statements, the reverse and Frobenius self-dualities, and the Shampoo identity 1.4 are not in evidence.
- **Layer 5 is partial.** The descent lemma, the dual-norm identity, the general bound and the polar instance are done. The Muon instance and the cubic and quintic directions are not.
- **Layers 2 and 6 are untouched.**

## The frontier

- **Muon instance of steepest descent (5.2)** — for G whose nonzero singular values are at least ‖G‖_F/270, show that `muonDirection 5 G` has κ = 17/25 and ρ = 5/4, that ‖D − U_G‖ ≤ 8/25, and that U_D = U_G. Every ingredient is in place.
- **Newton–Schulz directions (5.2)** — show ⟪Dₖ, G⟫ → N₁(G) and ‖Dₖ‖ → 1 for the cubic and quintic directions, with the uniform bounds. They should follow from convergence and the alignment identity.
- **Shampoo identity and the rest of Layer 1** — prove the three cfc identities for U_A with no invertibility assumed, Cauchy–Schwarz and isometric invariance of the trace pairing, and the reverse (rank-one) and Frobenius self-dualities.
- **Nearest isometric embedding (2.3)** — this needs only Layer 1 and the polar factor of the adjoint. The Fan–Hoffman theorem 2.2 waits on Lidskii's inequality and its Ky Fan form 2.1, proved through the Hermitian dilation.
- **Matrix interface (Layer 6)** — define `matrixPolarFactor` by transport along `Matrix.toEuclideanLin` and state the matrix forms of 1.2, 1.4, 3.2 and 5.2. For invertible square matrices, agreement with the unitary polar factor is already proved.
