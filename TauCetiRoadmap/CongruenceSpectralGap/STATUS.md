<!--tauceti-status:v1 {"roadmap":"CongruenceSpectralGap","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Friedrichs closure of the quotient energy form with kernel the constants, the mean-zero subspace, λ′₁(Γ), and §§0.5a–0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the approximate functional equation (3.4), and applying the 3.3 estimates to the twisted gamma ratio of 2.1","state":"partial"},{"id":"Layer 4","remaining":"Kloosterman sheaves and Deligne's bound, the Gauss-power norm bound, the moment error term and twisted nonvanishing (4.2b, 4.3, 4.4, 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4ac97a22b17101eb8d59d713964bb41164d4389c7fa45ef3229cfe5702847022","roadmap":"CongruenceSpectralGap","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CongruenceSpectralGap

This file documents the status of the CongruenceSpectralGap roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 has the quotient measure, the clipped eigenvalue convention, and the Laplacian's energy form on periodized test functions, but not the Friedrichs operator. Layer 3 has the Mellin cutoff kernels and their estimates. Layer 4 has the character-sum identities and the main term of the moment. Layers 1, 2 and 5, the approximate functional equation and Deligne's bound have not been started.

### Named results

- **The area of a congruence quotient**: for Γ of finite index in SL₂(ℤ), the hyperbolic area of Γ\ℍ is π/3 times the index of ±Γ. This gives π/3 at level one and 2π for Γ(2) ([`Subgroup.quotientVolume_univ_eq_withCenter_index_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume_univ_eq_withCenter_index_mul)).
- **The energy identity on Γ\ℍ**: for a C² compactly supported h on ℍ with periodization u, ⟨Δu, u⟩ in L²(Γ\ℍ) is the Dirichlet energy ∫(|∂ₓu|² + |∂ᵧu|²) over a fundamental domain. Δ is therefore nonnegative, and also symmetric, on periodizations ([`Subgroup.integral_periodize_hyperbolicLaplacian_mul_conj_self`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Periodization.html#Subgroup.integral_periodize_hyperbolicLaplacian_mul_conj_self)).
- **Decay of the dual cutoff kernel**: if G is holomorphic on Re w < κ and grows polynomially on vertical strips, then F₂(φ, G, β, x) is O(x^(−c)) for every c ≥ 0 with c > Re β − κ. The same bound holds for the dual gamma quotient of an analytic L-function record ([`TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.html#TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow)).
- **The Gauss-power identity**: at an odd prime q, Σ χ̄(r)τ(χ)^k over even nontrivial χ equals ((q−1)/2)(Kl_k(r) + Kl_k(−r)) − (−1)^k. This is the identity of §4.3, without its norm bound ([`TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/GaussSum.html#TauCeti.sum_even_ne_one_inv_apply_mul_gaussSum_pow)).
- **The main term of the even prime-twist moment**: the number of pairs (q, χ), with q a prime in (Q, 2Q] not dividing f and χ even and nonprincipal mod q, is asymptotic to (3/4)Q²/log Q ([`TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/PrimeTwistSum/MainTerm.html#TauCeti.DirichletCharacter.tendsto_evenPrimeTwistSum_one_div)).

### Notable definitions and infrastructure

- **The hyperbolic measure on Γ\ℍ**: the push-forward of dx dy/y² from a fundamental domain of the effective image of Γ. It is independent of the domain, has finite positive mass, and carries the L² space for the Laplacian ([`Subgroup.quotientVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#Subgroup.quotientVolume)).
- **Periodization to Γ\ℍ**: the orbit sum of a compactly supported function over the effective image of Γ. It satisfies the unfolding identity, commutes with the hyperbolic Laplacian, and supplies the test functions on which the quotient energy form is now defined ([`Subgroup.periodize`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Periodization.html#Subgroup.periodize)).
- **The two Mellin cutoff kernels**: F₁ and its dual F₂. With their decay estimates, they are the analytic input to the approximate functional equation of §3.4 ([`TauCeti.mellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/CutoffKernel.html#TauCeti.mellinCutoffKernel), [`TauCeti.dualMellinCutoffKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.html#TauCeti.dualMellinCutoffKernel)).

### Roadmap coverage

Layer 0 is partial. §0.1 (the measure, with its areas π/3 and 2π) and §0.5 (the [clipped bottom](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.html#Set.clippedBottom)) are done. §0.2 has begun: the quotient form is defined on periodizations of compactly supported C² functions, and there it is symmetric, nonnegative and equal to the Dirichlet energy. Its Friedrichs closure, self-adjointness, the constants as its kernel, the maximal domain and the Γ₀(N) comparison are not there yet, and the same holds for §§0.3–0.4 and 0.5a–0.7. Layer 3 is partial. §§3.1–3.2 are done, and §3.3 is done in general form. The approximate functional equation of §3.4 is open. Layer 4 is partial. §§4.1–4.2a, the Gauss-power identity and the main term of §4.4 are done. Deligne's bound (§4.2b), the §4.3 norm bound, the error term of §4.4 and the nonvanishing of §4.5 remain. Layers 1, 2 and 5 are untouched.

## The frontier

- **The Friedrichs Laplacian on Γ\ℍ (§0.2)**: the energy form on periodized test functions is in place. What remains is to show that these functions are dense, to close the form, and to identify the self-adjoint operator, its kernel (the constants) and its maximal domain. Generic Friedrichs machinery exists ([`LinearPMap.FriedrichsPre`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Friedrichs/Basic.html#LinearPMap.FriedrichsPre)), and §§0.3–0.4 wait on this operator.
- **The prime-twist functional equation (§2.1)**: the twisted Rankin–Selberg L-functions and their gamma ratio, which rest on AutomorphicLFunctionsAndLocalFactors. With these in place, the §3.3 estimates apply through the analytic L-function record.
- **The approximate functional equation (§3.4)**: the kernels and their estimates are ready. It still needs the contour shift for the finite twisted L-function, which depends on §2.1 and on a polynomial strip bound.
- **Deligne's bound for hyper-Kloosterman sums (§4.2b)**: the Kloosterman sheaf, its purity, and the bound k|F|^((k−1)/2). The §4.3 norm bound and the error term of the moment are both blocked on it.
- **The adjoint lift and the parameter bound (Layers 1 and 5)**: these need the Gelbart–Jacquet lift from GL2AutomorphicRepresentationsAndTransfer and the nonvanishing theorem of §4.5.
