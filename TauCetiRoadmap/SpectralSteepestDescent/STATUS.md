<!--tauceti-status:v1 {"roadmap":"SpectralSteepestDescent","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"trace pairing API of 1.1, reverse and Frobenius self-duality, polar factor scaling and singular values, the Shampoo identity","state":"partial"},{"id":"Layer 2","remaining":"Lidskii and Ky Fan perturbation, Fan-Hoffman theorem, Frobenius nearest isometric embedding","state":"untouched"},{"id":"Layer 3","remaining":"oddStep and muonDirection, spectral form, error identities, convergence to the polar factor","state":"untouched"},{"id":"Layer 4","remaining":"cubic convergence on (0, sqrt 3), the quintic, Muon's quintic band, entry time and five-step bound","state":"partial"},{"id":"Layer 5","remaining":"spectral steepest descent 5.2: dual-norm identity, descent bound and its polar, Muon, cubic and quintic instances","state":"partial"},{"id":"Layer 6","remaining":"matrixPolarFactor and the matrix forms of 1.2, 1.4, 3.2 and 5.2","state":"untouched"}],"readme_sha":"5b6f78e7e61d9be9e77ba1e0e65a24a3f77cc2b5e5381c6a5d248cc9ffaee400","roadmap":"SpectralSteepestDescent","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpectralSteepestDescent

This file documents the status of the SpectralSteepestDescent roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of Layer 1 is done: operator–nuclear trace duality, with all of its maximizers described. The descent lemma of Layer 5 is proved, and the cubic scalar step of Layer 4 has its error recursion. The other parts of Layers 1, 4 and 5 are open, and Layers 2, 3 and 6 have not started.

### Named results

**Operator–nuclear trace duality** — the nuclear seminorm is the greatest real trace pairing re tr(D†A) over contractions D, and the polar factor attains it ([`LinearMap.isGreatest_re_trace_adjoint_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.isGreatest_re_trace_adjoint_comp)).

**The maximizer criterion** — a contraction D attains the nuclear seminorm exactly when D ∘ |A| = A, which is the same as agreeing with the polar factor on (ker A)ᗮ ([`re_trace_adjoint_comp_eq_nuclear_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#TauCeti.UnitarilyInvariantSeminorm.re_trace_adjoint_comp_eq_nuclear_iff)). The maximizer is unique exactly when A is injective or surjective ([`existsUnique_…_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#LinearMap.existsUnique_opNorm_le_one_re_trace_adjoint_comp_eq_nuclear_iff)).

**The polar factor is the least-Frobenius maximizer** — every maximizer is the polar factor plus a contraction ker A → (range A)ᗮ, and any maximizer other than the polar factor has strictly larger Frobenius norm ([`frobenius_polarFactor_lt_of_re_trace_adjoint_comp_eq_nuclear`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Nuclear/Maximizers.html#TauCeti.UnitarilyInvariantSeminorm.frobenius_polarFactor_lt_of_re_trace_adjoint_comp_eq_nuclear)).

**The descent lemma** — if the derivative is L-Lipschitz along the segment from x to x + h, then f(x + h) ≤ f x + f′(x)h + (L/2)‖h‖² ([`TauCeti.le_add_fderiv_add_of_lipschitz`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/MeanValue.html#TauCeti.le_add_fderiv_add_of_lipschitz)).

**The cubic Newton–Schulz error recursion** — on [0, 1] the defect e = 1 − g^[k](s) satisfies e′ = e²(3 − e)/2, so 0 ≤ e′ ≤ (3/2)e² ([`one_sub_cubicMap_iterate_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Scalar.html#TauCeti.SpectralSteepestDescent.one_sub_cubicMap_iterate_succ)).

### Notable definitions and infrastructure

- **Norm and Frobenius facts about the polar factor**: it is a contraction, it has [operator norm one when A ≠ 0](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Norm.html#LinearMap.opNorm_polarFactor_of_ne_zero), and [its squared Frobenius norm is rank A](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Frobenius.html#LinearMap.sq_frobenius_polarFactor). Together with the duality, these supply the constants κ = ρ = 1 for the polar instance of steepest descent.
- **The scalar cubic step `cubicMap`** with [0, 1] invariance ([`cubicMap_iterate_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpectralSteepestDescent/Scalar.html#TauCeti.SpectralSteepestDescent.cubicMap_iterate_mem_Icc)) is the first scalar ingredient for the Layer 4 convergence statements.

### Roadmap coverage

- **Layer 1 is partial.** Most of 1.2 is done: the duality, the maximizer criterion, uniqueness, and the full description of the maximizers with the Frobenius minimality. It is phrased directly in terms of re tr(D†A). The evidence shows no named `traceInner` with the 1.1 API (Cauchy–Schwarz, isometric invariance). The reverse and Frobenius self-dualities of 1.2 are missing, and so is the Shampoo identity of 1.4. From 1.3, only ‖U_A‖_F² = rank A and the norm facts are in.
- **Layer 4 is partial.** The cubic has its error recursion and invariance. Its convergence on (0, √3) has not landed, and neither has anything for the quintic or Muon's quintic.
- **Layer 5 is partial.** The descent lemma 5.1 is done, and 5.2 has not started.
- **Layers 2, 3 and 6 have not started:** Ky Fan perturbation and Fan–Hoffman, odd polynomial steps, and the matrix interface.

## The frontier

- **Cubic convergence (4.1)** — g^[k] s → 1 for s ∈ (0, √3), with the orbit monotone on (0, 1] and g(√3) = 0. The error recursion already in place does most of the work on (0, 1].
- **Spectral steepest descent (5.2)** — the dual-norm identity ‖f′(W)‖ = N₁(G) and the bound f(W − ηD) ≤ f W − ηκN₁(G) + (L/2)η²ρ². Both the descent lemma and the duality are now available, so the polar instance is within reach. The Muon instance waits on Layers 3 and 4.3.
- **Shampoo identity and the polar-factor API (1.3–1.4)** — scaling U_(z•A) = (z/‖z‖)U_A, the singular values of U_A, and the three cfc identities with no invertibility assumed.
- **Odd polynomial iterations (Layer 3)** — `oddStep`, its spectral form U_X ∘ cfc(p^[k])|X|, and the error identities. Everything about Newton–Schulz and Muon on maps depends on this.
- **Fan–Hoffman (Layer 2)** — this needs Lidskii's inequality via the Hermitian dilation first. The Frobenius nearest-isometry case 2.3 needs only Layer 1 and is the nearer target.
