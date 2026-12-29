<!--tauceti-status:v1 {"roadmap":"SpectralSteepestDescent","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"identify the reverse-duality maximizer as the rank-one map x ↦ ⟪v, x⟫u","state":"partial"},{"id":"Layer 2","remaining":"the Fan–Hoffman theorem (2.2) and the nearest isometric embedding in Frobenius norm (2.3)","state":"partial"},{"id":"Layer 3","remaining":"an explicit sorted singular-value list for the iterates, and the operator-norm normalization variant of 3.4","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the matrix forms of trace duality (1.2) and spectral steepest descent (5.2)","state":"partial"}],"readme_sha":"ec94e0aa9706aeb9330536e377f8d7d952212daa2124250043a26ff082b44772","roadmap":"SpectralSteepestDescent","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: SpectralSteepestDescent

This file documents the status of the SpectralSteepestDescent roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Scalar dynamics (Layer 4) and steepest descent (Layer 5) are done. Trace duality and the polar factor (Layer 1) and odd polynomial iterations (Layer 3) are done apart from small leftovers. Nearest isometries (Layer 2) have their perturbation inequality but not the Fan–Hoffman theorem or the nearest isometric embedding. Matrices (Layer 6) are partial: the matrix polar factor, the Shampoo identity and the spectral form are in, but trace duality and descent are not.

### Named results

**Spectral steepest descent** — if G is the trace-pairing gradient of f and the derivative is L-Lipschitz along the step, then every direction D with ‖D‖ ≤ ρ and ⟪G, D⟫ ≥ κN₁(G) gives f(W − ηD) ≤ f W − ηκN₁(G) + (L/2)η²ρ² ([`TauCeti.spectral_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent)).

**The Muon descent guarantee** — suppose every nonzero singular value of G is at least ‖G‖_F/270. Then the five-step Muon direction satisfies this bound with κ = 17/25 and ρ = 5/4, lies within 8/25 of the polar factor, and has the same polar factor ([`TauCeti.spectral_descent_muonDirection_five`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent_muonDirection_five)).

**The Shampoo identity** — preconditioning a linear map on both sides by t^(-1/4) of its two Gram operators returns its polar factor, with no invertibility assumed ([`LinearMap.shampoo_eq_polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Shampoo.html#LinearMap.shampoo_eq_polarFactor)). It now also holds for matrices ([`Matrix.shampoo_eq_polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Shampoo.html#Matrix.shampoo_eq_polarFactor)).

**Operator–nuclear trace duality** — the nuclear norm is the greatest real trace pairing over contractions. It is attained at the polar factor, which among all maximizers has the least Frobenius norm ([`LinearMap.isGreatest_re_trace_adjoint_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.isGreatest_re_trace_adjoint_comp)).

**Lidskii's inequality for singular values** — for any set I of indices, the sum of |σᵢ(A) − σᵢ(B)| over I is at most the sum of the |I| largest singular values of A − B. As a consequence, the same comparison holds in every unitarily invariant seminorm ([`LinearMap.sum_abs_singularValues_sub_le_kyFanSum`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/Lidskii/SingularValues.html#LinearMap.sum_abs_singularValues_sub_le_kyFanSum)).

### Notable definitions and infrastructure

- **The odd polynomial step** [`TauCeti.oddStep`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.oddStep), X ↦ Σⱼ cⱼ X(X†X)ʲ, covers the cubic, quintic and Muon steps. Its spectral form U p^[k](|X|) turns every convergence and alignment question into a question about singular values. [Its matrix counterpart](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/NewtonSchulz.html#Matrix.oddStep) has the same spectral form.
- **The real trace pairing** [`LinearMap.traceInner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Operator/TraceInner.html#LinearMap.traceInner) has its full roadmap API: Cauchy–Schwarz, invariance under isometries and adjoints, and [Frobenius self-duality with a unique maximizer](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Operator/TraceInner.html#LinearMap.frobenius_le_one_and_traceInner_eq_frobenius_iff). These are the facts the nearest-isometry argument of 2.3 uses.
- **The matrix polar factor** [`Matrix.polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Rectangular.html#Matrix.polarFactor), the roadmap's `matrixPolarFactor`, is defined by transport along `Matrix.toEuclideanLin`. It has orthonormal columns at full column rank and [the compact SVD form U Vᴴ](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Rectangular.html#Matrix.polarFactor_mul_diagonal_mul_conjTranspose).

### Roadmap coverage

- **Layers 4 and 5 are done.** Layer 4 has cubic and quintic convergence with error bounds, and the Muon band, entry time and five-step bound. Layer 5 has the descent lemma, the dual-norm identity, the general bound and all its instances.
- **Layer 1 is done except one detail.** The trace pairing, operator–nuclear duality with all maximizers, Frobenius self-duality, the polar-factor API and the Shampoo identity are all in. Reverse duality is proved with attainment ([`exists_nuclear_le_one_trace_adjoint_comp_eq_opNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Basic.html#TauCeti.UnitarilyInvariantSeminorm.exists_nuclear_le_one_trace_adjoint_comp_eq_opNorm)), but the attaining map is not identified as the rank-one map x ↦ ⟪v, x⟫u.
- **Layer 3 is done except two small pieces:** an explicit sorted list of the singular values of the iterates, and the variant of 3.4 normalized by ‖A‖_op.
- **Layer 2 is partial.** 2.1 is done, including the seminorm consequence. Neither the Fan–Hoffman theorem (2.2) nor the nearest isometric embedding (2.3) was found.
- **Layer 6 is partial.** The matrix polar factor, its SVD form, and the matrix forms of 1.4 and 3.2 are in. The matrix forms of 1.2 and 5.2 were not found.

## The frontier

- **Nearest isometric embedding (2.3)** — for injective A, prove ‖A − U_A‖_F ≤ ‖A − V‖_F over all isometries V, with equality only at U_A, and the surjective case through the adjoint. All of the Layer 1 input it needs is now in place.
- **The Fan–Hoffman theorem (2.2)** — prove N(A − W) ≤ N(A − Q) ≤ N(A + W) for an isometry W that agrees with U_A off the kernel, in every unitarily invariant seminorm. The Ky Fan perturbation bound it rests on has landed.
- **Matrix trace duality and descent (Layer 6)** — state 1.2 and 5.2 for matrices with the pairing re tr(AᴴB), the L2 operator norm and the Frobenius norm.
- **Layer 3 leftovers** — the sorted singular values of the iterates, and normalization by ‖A‖_op.
- **The rank-one maximizer of reverse duality** — name x ↦ ⟪v, x⟫u, built from a top singular vector, as the attaining map.
