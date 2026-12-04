<!--tauceti-status:v1 {"roadmap":"BochnerSpaces","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Lp convergence of dilated mollifiers for complex integrable kernels; only real kernels are proved","state":"partial"},{"id":"Layer 6","remaining":"a PettisIntegrable predicate, the weak-Lp multiplier criterion, and the no-c0 criterion stated via absence of c0","state":"partial"},{"id":"Layer 7","remaining":"RNP of nonseparable reflexive spaces; separable determination for sigma-finite measures beyond countably generated spaces","state":"partial"},{"id":"Layer 8","remaining":"surjectivity of the pairing from the intrinsic RNP on arbitrary measures at interior exponents, and the reflexive corollary","state":"partial"}],"readme_sha":"1a78f1f622f05610f4b95d99c7369976c0e72d94d716b3aa6007bd1e8f2d704c","roadmap":"BochnerSpaces","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: BochnerSpaces

This file documents the status of the BochnerSpaces roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved in its σ-finite form: duality of Bochner spaces holds exactly when the dual target has the Radon–Nikodým property. Layers 1–4 (measurability, the Bochner integral, the spaces Lᵖ(μ;X), and mixed norms and tensor products) are done. Convolution, Pettis integration, the Radon–Nikodým layer and duality are each partial; each lacks a few named statements, and none of these layers is untouched.

### Named results

- **Duality of Bochner spaces and the Radon–Nikodým property** — for σ-finite μ and 1 ≤ p < ∞, the integral pairing L^q(μ;X*) → (Lᵖ(μ;X))* is onto exactly when X* has the Radon–Nikodým property with respect to μ, and it is then an isometric isomorphism ([`bochnerDualMap_surjective_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualMap_surjective_iff), [`bochnerDualEquivOfHasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualEquivOfHasRNPWith)).
- **Universality of the unit interval** — a space has the Radon–Nikodým property for Lebesgue measure on [0,1] exactly when it has it for every σ-finite measure ([`hasRNP_iff_sigmaFinite_measures`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Universal.html#TauCeti.hasRNP_iff_sigmaFinite_measures)).
- **Separable dual spaces have the Radon–Nikodým property** — over real or complex scalars ([`hasRNP_strongDual_of_separable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/SeparableDual.html#TauCeti.hasRNP_strongDual_of_separable)), so Bochner duality holds whenever X* is separable.
- **Pettis's measurability theorem** — a function is strongly measurable exactly when it has separable range and every scalar evaluation is measurable ([`stronglyMeasurable_iff_scalar_tests`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/StronglyMeasurable/ScalarTests.html#TauCeti.stronglyMeasurable_iff_scalar_tests)). Its a.e. forms and separating-test versions are also proved.
- **Bochner L¹ as a projective tensor product** — for an arbitrary measure, φ ⊗ x ↦ φ(·)x extends to an isometric isomorphism L¹(μ) ⊗̂π X ≃ L¹(μ;X) ([`lpOneTensorEquiv`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L1Space/ProjectiveTensor.html#TauCeti.lpOneTensorEquiv)).

### Notable definitions and infrastructure

- **The support-restricted infinity space** [`linftySigma`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Linfty/Sigma.html#TauCeti.linftySigma) is the closed submodule of native L∞ that makes sense of the endpoint on arbitrary measures. Representable operators, the pairing isometry and the Pettis existence tests are all stated against it.
- **The Radon–Nikodým property** [`HasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNPWith) is defined relative to a fixed measure, with the intrinsic [`HasRNP`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNP) for [0,1]. They have stability under equivalences, closed subspaces and restriction, and the operator criterion through representable operators on L¹.
- **The Pettis vector measure** [`pettisVectorMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/VectorMeasure.html#TauCeti.pettisVectorMeasure) sends A to the Pettis set integral over A. It rests on the Orlicz–Pettis theorem and on the Dunford and weak-star set integrals.

### Roadmap coverage

Layers 1–4 are done: all three Pettis measurability criteria, operator fields, completion and injective operators; Hille's theorem, convex detection and localized Fubini; L∞_σ, dyadic-cube density, separability of Lᵖ and scalar evaluations; Minkowski's contraction, Fubini's theorem for Bochner spaces ([`curryEquiv`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Curry.html#MeasureTheory.Lp.curryEquiv)), Lᵖ-valued integrals and the tensor identification. Layer 5 is partial: Young's inequality covers 1 ≤ p ≤ ∞, but mollification by dilated kernels is proved only for real kernels. Layer 6 is partial: weak integrals, the vector measure, convexity, uniqueness and the reflexive criterion are in. It still lacks a Pettis-integrable predicate, the weak-Lᵖ criterion and a no-c₀ criterion stated for spaces without c₀. Layer 7 is partial: vector measures, representable operators, sub-σ-algebra passage and universality are in. The reflexive case is proved only for separable spaces, and separable determination only on countably generated measurable spaces. Layer 8 is partial: the isometry, its endpoints, the σ-finite RNP criterion and the atomic and ℓᵖ-sum dualities are in. Surjectivity from the intrinsic property on arbitrary measures is not.

## The frontier

- **Pettis integrability as a predicate** — define it, then add the weak-Lᵖ multiplier criterion (φf Pettis integrable for φ ∈ L^q when f is scalarly Lᵖ, p > 1) with its integration operator.
- **The no-c₀ criterion** — the existence theorem currently assumes that series with bounded finite subsums are summable. Deriving this from the absence of a copy of c₀ needs BanachSpaceTheory B4.1.
- **Duality from the intrinsic property** — if X* has the Radon–Nikodým property, prove surjectivity of the pairing for arbitrary measures when 1 < p < ∞, and the corollary for reflexive X.
- **Reflexive spaces have the Radon–Nikodým property** — drop the separability hypothesis. Also extend separable determination from countably generated spaces to all σ-finite measures.
- **Complex mollifiers** — extend the approximate-identity theorem [`tendsto_convolutionLp_comp_inv_smul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Convolution.html#TauCeti.tendsto_convolutionLp_comp_inv_smul) from real to complex integrable kernels.
