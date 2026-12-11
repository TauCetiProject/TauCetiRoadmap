<!--tauceti-status:v1 {"roadmap":"CongruenceSpectralGap","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Friedrichs Laplacian, mean-zero subspace, spectral bottom, principal-level decomposition and spectral comparisons (0.2-0.4, 0.5a-0.7)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the approximate functional equation (3.4), and applying the 3.3 estimates to the twisted gamma ratio of 2.1","state":"partial"},{"id":"Layer 4","remaining":"Kloosterman sheaves and Deligne's bound, the Gauss-power norm bound, the moment error term and twisted nonvanishing (4.2b, 4.4, 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b5bf758b9ecaedbe5fee1569c5bb60e7d10354f34f4dc44b5f603e78f5984d6c","roadmap":"CongruenceSpectralGap","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: CongruenceSpectralGap

This file documents the status of the CongruenceSpectralGap roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 has the hyperbolic quotient measure and the clipped eigenvalue convention. Layer 3 has both Mellin cutoff kernels, inversion for the first, and the kernel estimates in general form. Layer 4 has the finite character-sum identities and the main term of the prime-twist moment. The Laplacian, Layer 2's twisted L-functions, the adjoint lift, Deligne's bound and the final gap have not been started.

### Named results

- **The area of a congruence quotient** — for Γ of finite index in SL₂(ℤ), the hyperbolic area of Γ\ℍ is π/3 times the index of ±Γ. This gives π/3 at level one, 2π for Γ(2) ([`Subgroup.quotientVolume_univ_eq_withCenter_index_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume_univ_eq_withCenter_index_mul)).
- **Mellin inversion of the cutoff kernel** — for a C¹ cutoff φ supported compactly in (0, ∞), the tail F₁(φ, x) = ∫_{y>x} φ(y) dy/y is the inverse Mellin transform of mellin φ(s)/s on any line Re s = σ > 0 ([`ContDiffOn.mellinCutoffKernel_eq_mellinInv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/CutoffKernel.html#ContDiffOn.mellinCutoffKernel_eq_mellinInv)).
- **Decay of the dual cutoff kernel** — if G is holomorphic on Re w < κ and grows polynomially on vertical strips, then F₂(φ, G, β, x) is O(x^(−c)) for every c ≥ 0 with c > Re β − κ, and O(1 + x^(−c)) near zero. This also holds for the dual gamma quotient of an analytic L-function record ([`TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.html#TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow)).
- **The Gauss-power identity** — at an odd prime q, Σ χ̄(r)τ(χ)^k over even nontrivial χ equals ((q−1)/2)(Kl_k(r) + Kl_k(−r)) − (−1)^k. This is the identity of §4.3, without its norm bound ([`TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/GaussSum.html#TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow)).
- **The main term of the even prime-twist moment** — the number of pairs (q, χ), with q a prime in (Q, 2Q] not dividing f and χ even and nonprincipal mod q, is asymptotic to (3/4)Q²/log Q ([`TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PrimeTwistSum/MainTerm.html#TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div)).

### Notable definitions and infrastructure

- **The hyperbolic measure on Γ\ℍ** — the push-forward of dx dy/y² from a fundamental domain of the effective image of Γ. It is independent of the domain, has finite positive mass, and carries the L² space for the Layer 0 Laplacian ([`Subgroup.quotientVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume)).
- **The two Mellin cutoff kernels** — F₁ and the dual kernel F₂(φ, G, β, x), which together with their decay estimates are the analytic input to the approximate functional equation of §3.4 ([`TauCeti.mellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/CutoffKernel.html#TauCeti.mellinCutoffKernel), [`TauCeti.dualMellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.html#TauCeti.dualMellinCutoffKernel)).
- **Raw hyper-Kloosterman sums** — defined over any finite ring and character; these are the sums Deligne's bound in §4.2b is to estimate ([`TauCeti.hyperKloosterman`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/Basic.html#TauCeti.hyperKloosterman)).

### Roadmap coverage

Layer 0 is partial. §0.1 (the measure, its areas π/3 and 2π) and §0.5 (the [clipped bottom](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.html#Set.clippedBottom) inf({1/4} ∪ S) with its comparison API) are done. §§0.2–0.4, 0.5a–0.5c and 0.6–0.7, from the Friedrichs Laplacian to the spectral comparisons, have not been started. Layer 3 is partial. §§3.1–3.2 are done, and §3.3 is done in general form: for any holomorphic G with polynomial strip growth, and for the gamma quotient of an analytic L-function record. It has not yet been applied to the twisted ratio of §2.1, and the approximate functional equation of §3.4 remains open. Layer 4 is partial. §§4.1–4.2a, the Gauss-power identity and the main term of §4.4 are done. Deligne's bound (§4.2b), the norm bound of §4.3, the error term of §4.4 and the nonvanishing of §4.5 remain. Layers 1, 2 and 5 are untouched.

## The frontier

- **The prime-twist functional equation (§2.1)** — the twisted Rankin–Selberg L-functions and their gamma ratio, resting on the Rankin–Selberg data of AutomorphicLFunctionsAndLocalFactors. The §3.3 estimates would then apply through the analytic L-function record.
- **The approximate functional equation (§3.4)** — the kernels and their estimates are ready. What remains is the contour shift for the finite twisted L-function, which needs §2.1 and the polynomial strip bound from ZerosOfLFunctions Layer 3.
- **The positive Laplacian on Γ\ℍ (§0.2)** — the Friedrichs realization on the quotient L² space, with the constants as its kernel. It depends on the DifferentialGeometry, PDE and UnboundedOperators suppliers. §§0.3–0.4 and the definition of λ′₁(Γ) wait on it.
- **Deligne's bound for hyper-Kloosterman sums (§4.2b)** — the Kloosterman sheaf, its purity and the bound k|F|^((k−1)/2), drawing on several étale-cohomology roadmaps. Both the §4.3 norm bound and the dual-side error term of the moment are blocked on it.
- **The adjoint lift and the parameter bound (Layers 1 and 5)** — these need the Gelbart–Jacquet lift from GL2AutomorphicRepresentationsAndTransfer and the nonvanishing theorem of §4.5.
