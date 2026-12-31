<!--tauceti-status:v1 {"roadmap":"SpectralSteepestDescent","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Fan–Hoffman theorem (2.2) in every unitarily invariant seminorm","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"matrix statements of the polar-factor and five-step Muon instances of spectral descent (5.2)","state":"partial"}],"readme_sha":"ec94e0aa9706aeb9330536e377f8d7d952212daa2124250043a26ff082b44772","roadmap":"SpectralSteepestDescent","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SpectralSteepestDescent

This file documents the status of the SpectralSteepestDescent roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Trace duality and the polar factor (Layer 1), odd polynomial iterations (Layer 3), scalar dynamics (Layer 4) and steepest descent (Layer 5) are done. Nearest isometries (Layer 2) lack only the Fan–Hoffman theorem. Matrices (Layer 6) have everything except matrix statements of the polar-factor and Muon descent instances.

### Named results

**Spectral steepest descent** — let G be the trace-pairing gradient of f, with an L-Lipschitz derivative along the step. Then every direction D with ‖D‖ ≤ ρ and ⟪G, D⟫ ≥ κN₁(G) gives f(W − ηD) ≤ f W − ηκN₁(G) + (L/2)η²ρ² ([`TauCeti.spectral_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent)). It also holds for matrices with the ℓ² operator norm ([`Matrix.spectral_descent`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Matrix.html#Matrix.spectral_descent)).

**The Muon descent guarantee** — suppose every nonzero singular value of G is at least ‖G‖_F/270. Then the five-step Muon direction satisfies the descent bound with κ = 17/25 and ρ = 5/4. It also lies within 8/25 of the polar factor, and the two share a polar factor ([`TauCeti.spectral_descent_muonDirection_five`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Descent.html#TauCeti.spectral_descent_muonDirection_five)).

**The nearest isometric embedding** — in Frobenius norm, no linear isometry is closer to A than its polar factor, with equality only at the polar factor. The same holds for co-isometries ([`LinearMap.frobenius_sub_polarFactor_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NearestIsometry.html#LinearMap.frobenius_sub_polarFactor_le)).

**Operator–nuclear trace duality** — the nuclear norm is the greatest real trace pairing over contractions. It is attained at the polar factor, which has the least Frobenius norm among all maximizers ([`LinearMap.isGreatest_re_trace_adjoint_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.isGreatest_re_trace_adjoint_comp)). There is a matrix form ([`Matrix.isGreatest_re_trace_conjTranspose_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Nuclear.html#Matrix.isGreatest_re_trace_conjTranspose_mul)).

**The Shampoo identity** — preconditioning a linear map on both sides by t^(-1/4) of its two Gram operators returns its polar factor, with no invertibility assumed ([`LinearMap.shampoo_eq_polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Shampoo.html#LinearMap.shampoo_eq_polarFactor)).

### Notable definitions and infrastructure

- **The odd polynomial step** [`TauCeti.oddStep`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.oddStep), X ↦ Σⱼ cⱼ X(X†X)ʲ, covers the cubic, quintic and Muon steps. Its spectral form U p^[k](|X|) reduces every convergence and alignment question to scalar dynamics on singular values. [The singular values of the iterates](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.singularValues_oddStep_iterate) are now an explicit sorted list.
- **The real trace pairing** [`LinearMap.traceInner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Operator/TraceInner.html#LinearMap.traceInner) carries all three dualities: operator–nuclear, Frobenius self-duality, and reverse duality. In the reverse duality the maximizer is [an explicit rank-one map](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Basic.html#LinearMap.traceInner_rankOne_eq_opNorm).
- **The matrix polar factor** [`Matrix.polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Rectangular.html#Matrix.polarFactor), the roadmap's `matrixPolarFactor`, is defined by transport along `Matrix.toEuclideanLin`. It has the compact SVD form U Vᴴ, and the matrix versions of duality, Shampoo, the spectral form and descent are all stated for it.

### Roadmap coverage

- **Layers 1, 3, 4 and 5 are done.** The leftovers named last time are closed: the rank-one maximizer of reverse duality, the sorted singular values of the iterates, and [convergence from the operator-norm normalization](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NewtonSchulz.html#TauCeti.tendsto_oddStep_iterate_opNorm_inv_smul).
- **Layer 2 is done except 2.2.** Lidskii's inequality for singular values (2.1) and the nearest isometric embedding (2.3) are in. A search for the Fan–Hoffman bound N(A − W) ≤ N(A − Q) ≤ N(A + W) in a general unitarily invariant seminorm found nothing.
- **Layer 6 is done except the descent instances.** The matrix polar factor, its SVD form, and the matrix forms of 1.2 (with maximizers and uniqueness), 1.4, 3.2 and the general 5.2 bound are in. No matrix statement of the polar-factor step N₁(G)/L or of the Muon direction was found.

## The frontier

- **The Fan–Hoffman theorem (2.2)** — prove N(A − W) ≤ N(A − Q) ≤ N(A + W) for every isometry Q and every unitarily invariant seminorm N, where W is an isometry agreeing with U_A off the kernel. The inputs are in place: the Ky Fan perturbation bound, the isometric extension of the polar factor, and the Frobenius case.
- **Matrix descent instances (Layer 6)** — restate the polar-factor step, which decreases f by N₁(G)²/(2L), and the five-step Muon guarantee for matrices. The general matrix bound and matrix trace duality are available.
