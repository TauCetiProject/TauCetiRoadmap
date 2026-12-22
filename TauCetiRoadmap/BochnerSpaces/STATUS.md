<!--tauceti-status:v1 {"roadmap":"BochnerSpaces","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"903e828bd81815cf02c040becbf2ea4775907b9af4121fbfff23747933563f6d","roadmap":"BochnerSpaces","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: BochnerSpaces

This file documents the status of the BochnerSpaces roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The summit is proved: for σ-finite measures, Bochner duality holds exactly when the dual target has the Radon–Nikodým property, and it extends to arbitrary measures at interior exponents. The last open item, the weak-Lᵖ multiplier criterion for the Pettis integral, has now landed.

### Named results

- **Duality of Bochner spaces and the Radon–Nikodým property** — for σ-finite μ and 1 ≤ p < ∞, the integral pairing L^q(μ;X*) → (Lᵖ(μ;X))* is onto exactly when X* has the Radon–Nikodým property with respect to μ, and it is then an isometric isomorphism ([`bochnerDualMap_surjective_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualMap_surjective_iff), [`bochnerDualEquivOfHasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualEquivOfHasRNPWith)).
- **Duality on arbitrary measures** — if X* has the intrinsic Radon–Nikodým property, the pairing is onto for every measure when 1 < p < ∞, because each functional is carried by a σ-finite set ([`HasRNP.bochnerDualMap_surjective`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.HasRNP.bochnerDualMap_surjective)).
- **Pettis's measurability theorem** — a function is strongly measurable exactly when it has separable range and every scalar evaluation is measurable ([`stronglyMeasurable_iff_scalar_tests`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/StronglyMeasurable/ScalarTests.html#TauCeti.stronglyMeasurable_iff_scalar_tests)).
- **Pettis integrability without c₀** — in a Banach space containing no copy of c₀, every a.e. strongly measurable, weakly integrable function is Pettis integrable ([`pettisIntegrable_of_forall_not_antilipschitzWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Existence.html#TauCeti.pettisIntegrable_of_forall_not_antilipschitzWith)).
- **The weak-Lᵖ multiplier criterion** — if f is a.e. strongly measurable and every x*∘f lies in Lᵖ for some 1 < p ≤ ∞, then φf is Pettis integrable for every φ ∈ L^q. On finite measure spaces this makes f itself Pettis integrable ([`pettisIntegrable_smul_of_weak_memLp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/ScalarLp.html#TauCeti.pettisIntegrable_smul_of_weak_memLp), [`pettisIntegrable_of_weak_memLp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/ScalarLp.html#TauCeti.pettisIntegrable_of_weak_memLp)).

### Notable definitions and infrastructure

- **The Radon–Nikodým property** [`HasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNPWith) is defined relative to a fixed measure, and the intrinsic [`HasRNP`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNP) is defined on [0,1]. Universality, separable determination and the representable-operator criterion connect the two, and the duality theorems are stated against them.
- **Pettis integrability** [`PettisIntegrable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Basic.html#TauCeti.PettisIntegrable) requires every set integral to be represented by a vector of X. The existence criteria, the vector measure, Jensen's inequality and uniqueness are all stated against it. The integration operator from L^q(μ) to X ([`pettisLpCLM`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/ScalarLp.html#TauCeti.pettisLpCLM)) now packages the multiplier criterion.
- **The support-restricted infinity space** [`linftySigma`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Linfty/Sigma.html#TauCeti.linftySigma) handles the L∞ endpoint on arbitrary measures. It now takes part in the subspace norming theorems at both endpoints.

### Roadmap coverage

All eight layers are done. Layers 1–5 cover measurability, the Bochner integral, Lᵖ approximation, mixed norms with the projective tensor identification of L¹, and mollification. The Lᵖ layer now also shows that simple functions are dense in L∞(μ;E) only for finite-dimensional E ([`simpleFunc.dense_top_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Linfty/Approximation.html#MeasureTheory.Lp.simpleFunc.dense_top_iff)). Layer 6 now has every item in §6.4:

- the reflexive and no-c₀ existence criteria;
- the multiplier criterion with its L^q → X operator, its scalar pairing and the finite-measure corollary;
- examples showing that the vector measure's variation can be infinite and that vector uniqueness needs essential separability.

Layer 7 has universality of the unit interval, separable determination, and the property for separable duals and for all reflexive spaces ([`hasRNP_of_surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Reflexive.html#TauCeti.hasRNP_of_surjective_inclusionInDoubleDual)). Layer 8 has:

- the norming isometry, including norming by any norming subspace of X* at both endpoints on arbitrary measures;
- the σ-finite and arbitrary-measure duality theorems;
- the atomic and ℓᵖ-sum dualities.

## The frontier

- **Downstream consumers** — the README names three: Fourier inversion, which needs Lᵖ convergence of mollifiers; the ℓ^q-valued Doob maximal inequality, which needs the norming pairing; and duality of Bessel potential spaces, which needs the duality theorem under the Radon–Nikodým property. Those results belong to other roadmaps. This roadmap now supplies all the inputs they need. Whether they use them was not assessed here.
- **Nothing remains within the roadmap as written.** The only gap named in the previous report is now closed, and the other layers were already done. Any further work here would come from a revision of the README.
