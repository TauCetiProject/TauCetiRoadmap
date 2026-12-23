<!--tauceti-status:v1 {"roadmap":"SpectralSteepestDescent","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cauchy–Schwarz, isometric and adjoint invariance stated for traceInner; Frobenius self-duality; the named rank-one maximizer of reverse duality","state":"partial"},{"id":"Layer 2","remaining":"Ky Fan singular-value perturbation for rectangular maps, the Fan–Hoffman theorem, the nearest isometric embedding for injective maps","state":"partial"},{"id":"Layer 3","remaining":"an explicit sorted singular-value list for the iterates, and the operator-norm normalization variant of 3.4","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"matrixPolarFactor and the matrix forms of 1.2, 1.4, 3.2 and 5.2","state":"untouched"}],"readme_sha":"ec94e0aa9706aeb9330536e377f8d7d952212daa2124250043a26ff082b44772","roadmap":"SpectralSteepestDescent","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SpectralSteepestDescent

This file documents the status of the SpectralSteepestDescent roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Scalar dynamics (Layer 4) and steepest descent (Layer 5) are done. Layer 5 includes the polar-factor, Muon and Newton–Schulz instances. Trace duality, the polar factor and odd polynomial iterations (Layers 1 and 3) are done apart from a few small statements. Nearest isometries (Layer 2) are partial, and only through results proved elsewhere in the library. The matrix interface (Layer 6) has not begun.

### Named results

**Spectral steepest descent** — if G is the trace-pairing gradient of f and the derivative is L-Lipschitz along the step, then every direction D with ‖D‖ ≤ ρ and ⟪G, D⟫ ≥ κN₁(G) gives f(W − ηD) ≤ f W − ηκN₁(G) + (L/2)η²ρ² ([`TauCeti.spectral_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent)).

**The Muon descent guarantee** — when every nonzero singular value of G is at least ‖G‖_F/270, the five-step Muon direction satisfies this bound with κ = 17/25 and ρ = 5/4. It also lies within 8/25 of the polar factor and has the same polar factor ([`TauCeti.spectral_descent_muonDirection_five`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent_muonDirection_five)).

**The Shampoo identity** — preconditioning any linear map on both sides by t^(-1/4) of its Gram operators gives its polar factor, with no invertibility assumed ([`LinearMap.shampoo_eq_polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Shampoo.html#LinearMap.shampoo_eq_polarFactor)).

**Operator–nuclear trace duality** — the nuclear norm is the greatest real trace pairing over contractions. It is attained at the polar factor, which is the maximizer of least Frobenius norm ([`LinearMap.isGreatest_re_trace_adjoint_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.isGreatest_re_trace_adjoint_comp)).

**The Muon band** — Muon's quintic never converges to 1, but it keeps [17/25, 5/4] invariant, and every s ∈ [1/270, 5/4] is in the band after five steps ([`TauCeti.muon_iterate_five_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/NewtonSchulz.html#TauCeti.muon_iterate_five_mem_Icc)).

### Notable definitions and infrastructure

- **The odd polynomial step** [`TauCeti.oddStep`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.oddStep), X ↦ Σⱼ cⱼ X(X†X)ʲ, covers the cubic, quintic and Muon steps at once. Its spectral form U p^[k](|X|) reduces every convergence and alignment question to the singular values.
- **The Muon direction** [`TauCeti.muonDirection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.muonDirection), k Muon steps from ‖A‖_F⁻¹A, is the object the descent guarantee bounds.
- **The real trace pairing** [`LinearMap.traceInner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Operator/TraceInner.html#LinearMap.traceInner) is [identified with the Hilbert–Schmidt inner product](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Operator/TraceInner.html#LinearMap.traceInner_eq_hilbertSchmidtInner), which should make the remaining Layer 1 pairing facts easy to transfer.

### Roadmap coverage

- **Layers 4 and 5 are done.** Layer 4 has cubic and quintic convergence with error bounds, and the Muon band, entry time and five-step bound. Layer 5 has the descent lemma, the dual-norm identity, the general bound, and its polar, Muon, cubic and quintic instances. The uniform bounds on the Newton–Schulz directions are stated for any step that keeps [0, 1] invariant, and the cubic and quintic maps are proved to do so.
- **Layer 3 is done except two small pieces:** an explicit sorted singular-value list for the iterates (the modulus formula gives it) and the ‖A‖_op normalization variant of 3.4.
- **Layer 1 is done except a few small statements.** The 1.2 duality and its maximizers, the 1.3 polar-factor API and the 1.4 Shampoo identity are in place. So is reverse duality: [the operator norm as a supremum of trace pairings over the nuclear unit ball](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Basic.html#TauCeti.UnitarilyInvariantSeminorm.opNorm_eq_iSup_norm_trace_adjoint_comp), with attainment, though not with the rank-one maximizer named. Not found: Cauchy–Schwarz, isometric invariance and adjoint invariance stated for `traceInner`, and Frobenius self-duality.
- **Layer 2 is partial, and only through results proved elsewhere.** [Lidskii's inequality for a set of indices](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/Lidskii/Basic.html#LinearMap.IsSymmetric.sum_eigenvalues_add_sub_le_prefixSum) is there, and so is the fact that [the unitary polar factor of an invertible matrix is a nearest unitary in Frobenius norm](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/NearestUnitary.html#Matrix.GeneralLinearGroup.frobenius_norm_sub_polarUnitary_le). Missing are the Ky Fan singular-value perturbation for rectangular maps, Fan–Hoffman, and the nearest isometric embedding for injective maps.
- **Layer 6 is untouched.**

## The frontier

- **Rest of Layer 1** — state Cauchy–Schwarz, invariance under isometric equivalences and ⟪A†, B†⟫ = ⟪A, B⟫ for the trace pairing. Prove Frobenius self-duality, attained only at ‖A‖_F⁻¹A. Name the rank-one maximizer of reverse duality.
- **Nearest isometric embedding (2.3)** — for injective A, ‖A − U_A‖_F ≤ ‖A − V‖_F over all isometries V, with equality only at U_A, and the surjective twin through the adjoint. Only Layer 1 is needed. The invertible square-matrix case already exists.
- **Ky Fan perturbation and Fan–Hoffman (2.1–2.2)** — move Lidskii's inequality from eigenvalues to singular values through the Hermitian dilation. That gives the Ky Fan bound for rectangular maps, and then N(A − W) ≤ N(A − Q) ≤ N(A + W) in every unitarily invariant seminorm.
- **Layer 3 leftovers** — the sorted singular values of the iterates, and normalization by ‖A‖_op.
- **Matrix interface (Layer 6)** — define `matrixPolarFactor` by transport along `Matrix.toEuclideanLin` and state the matrix forms of 1.2, 1.4, 3.2 and 5.2.
