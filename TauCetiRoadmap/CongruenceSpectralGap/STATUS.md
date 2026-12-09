<!--tauceti-status:v1 {"roadmap":"CongruenceSpectralGap","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Friedrichs Laplacian, the mean-zero subspace, the spectral bottom, the clipped convention and the principal-level spectral decomposition (sections 0.2 to 0.7)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the Mellin cutoff estimates (3.3) and the approximate functional equation (3.4), both needing the Layer 2 gamma ratio","state":"partial"},{"id":"Layer 4","remaining":"Kloosterman sheaves and Deligne's bound, the Gauss-power norm bound, the moment error term and twisted nonvanishing (4.2b, 4.4, 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6b77e1e21618b94f4ae2270b1331a6b6a0da823ddd794e1e2e383bc6711fdc72","roadmap":"CongruenceSpectralGap","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CongruenceSpectralGap

This file documents the status of the CongruenceSpectralGap roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 has the hyperbolic quotient measure, Layer 3 has both Mellin cutoff kernels and inversion for the first, and Layer 4 has the finite character-sum identities and the main term of the prime-twist moment. The Laplacian, the passage to the GL₃ adjoint lift, the twisted Rankin–Selberg L-functions, Deligne's Kloosterman bound and the final parameter bound and spectral gap have not been started.

### Named results

- **The area of a congruence quotient** — for Γ of finite index in SL₂(ℤ), the hyperbolic area of Γ\ℍ is π/3 times the index of ±Γ, which gives π/3 at level one and 2π for Γ(2) ([`Subgroup.quotientVolume_univ_eq_withCenter_index_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume_univ_eq_withCenter_index_mul), [`CongruenceSubgroup.quotientVolume_Gamma_two_univ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#CongruenceSubgroup.quotientVolume_Gamma_two_univ)).
- **Mellin inversion of the cutoff kernel** — for a C¹ cutoff φ supported compactly in (0, ∞), the tail F₁(φ, x) = ∫_{y>x} φ(y) dy/y equals the inverse Mellin transform of mellin φ(s)/s on any line Re s = σ > 0 ([`ContDiffOn.mellinCutoffKernel_eq_mellinInv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/CutoffKernel.html#ContDiffOn.mellinCutoffKernel_eq_mellinInv)).
- **Even nonprincipal orthogonality against a series** — summing the twists Σ χ(n)a(n) over the even nontrivial characters mod q gives φ(q)/2 times the sum over n ≡ ±1, minus the sum over n coprime to q ([`DirichletCharacter.sum_even_ne_one_tsum_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Even/Series.html#DirichletCharacter.sum_even_ne_one_tsum_mul)).
- **The Gauss-power identity** — at an odd prime q, Σ χ̄(r)τ(χ)^k over even nontrivial χ equals ((q−1)/2)(Kl_k(r) + Kl_k(−r)) − (−1)^k. This is §4.3's identity, without its norm bound ([`TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/GaussSum.html#TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow)).
- **The main term of the even prime-twist moment** — the number of pairs (q, χ), with q a prime in (Q, 2Q] not dividing f and χ even nonprincipal mod q, is asymptotic to (3/4)Q²/log Q. The proof uses the fact that the primes up to x sum to about x²/(2 log x) ([`TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PrimeTwistSum/MainTerm.html#TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div)).

### Notable definitions and infrastructure

- **The hyperbolic measure on Γ\ℍ** — the push-forward of dx dy/y² from a fundamental domain of the effective image of Γ. It is independent of the domain and has finite positive mass, and it carries the L² space the Layer 0 Laplacian will act on ([`Subgroup.quotientVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume)).
- **The two Mellin cutoff kernels** — F₁ and the dual kernel F₂(φ, G, β, x). When G = 1, F₂ reduces to F₁ of the reflected cutoff. These are the two kernels of the approximate functional equation in §3.4 ([`TauCeti.mellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/CutoffKernel.html#TauCeti.mellinCutoffKernel), [`TauCeti.dualMellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.html#TauCeti.dualMellinCutoffKernel)).
- **Raw hyper-Kloosterman sums** — defined over any finite ring and character, with the basic transport, scaling and elimination lemmas. These are the sums Deligne's bound in §4.2b is to estimate ([`TauCeti.hyperKloosterman`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/Basic.html#TauCeti.hyperKloosterman)).

### Roadmap coverage

Layer 0 is partial. §0.1 is done: the measure, its independence of the fundamental domain, finiteness and positivity, and the areas π/3 and 2π. Nothing from §§0.2–0.7 has landed: the Friedrichs Laplacian, the mean-zero subspace, λ′₁(Γ), the clipped bottom and the principal-level spectral decomposition. Layer 3 is partial. §§3.1–3.2 are done, and the kernel estimates of §3.3 and the approximate functional equation of §3.4 remain. Layer 4 is partial. The prime-twist sum (§4.1), even orthogonality (§4.2), the raw hyper-Kloosterman API (§4.2a), the exact Gauss-power identity (§4.3) and the main term of §4.4 are done. Kloosterman sheaves and Deligne's bound (§4.2b), the norm bound of §4.3, the error term of §4.4 and the nonvanishing of §4.5 remain. Layers 1, 2 and 5 are untouched.

## The frontier

- **The clipped eigenvalue convention (§0.5)** — the elementary statements about inf({1/4} ∪ S) have no prerequisites, so this is the nearest open target in Layer 0.
- **The positive Laplacian on Γ\ℍ (§0.2)** — this is the Friedrichs realization on the new quotient L² space, with constants as its kernel. It depends on the DifferentialGeometry, PDE and UnboundedOperators suppliers. §§0.3–0.4 and everything that defines λ′₁(Γ) wait on it.
- **Mellin cutoff estimates and the approximate functional equation (§§3.3–3.4)** — the kernels are ready. These sections need the gamma ratio G and the functional equation of the twists from Layer 2, which in turn rests on the Rankin–Selberg data of AutomorphicLFunctionsAndLocalFactors.
- **Deligne's bound for hyper-Kloosterman sums (§4.2b)** — the raw sums and the Gauss-power identity are in place. What remains is the Kloosterman sheaf, its purity and the bound k|F|^((k−1)/2), which draws on several étale-cohomology roadmaps. Without it there is neither `gauss_power_even_average_bound` nor the dual-side error term of the moment.
- **The adjoint lift and the parameter bound (Layers 1 and 5)** — these need the Gelbart–Jacquet lift from GL2AutomorphicRepresentationsAndTransfer and the Layer 4 nonvanishing theorem.
