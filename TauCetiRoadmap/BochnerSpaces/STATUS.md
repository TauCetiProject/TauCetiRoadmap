<!--tauceti-status:v1 {"roadmap":"BochnerSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the weak-Lp multiplier criterion (phi f Pettis integrable for phi in L^q when f is scalarly Lp, p \u003e 1), its L^q-to-X operator and finite-measure corollary","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"1a78f1f622f05610f4b95d99c7369976c0e72d94d716b3aa6007bd1e8f2d704c","roadmap":"BochnerSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: BochnerSpaces

This file documents the status of the BochnerSpaces roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved, and so is its extension to arbitrary measures at interior exponents: Bochner duality holds exactly when the dual target has the Radon–Nikodým property. Every layer is done except the Pettis integral (Layer 6), which still lacks the weak-Lᵖ multiplier criterion.

### Named results

- **Duality of Bochner spaces and the Radon–Nikodým property** — for σ-finite μ and 1 ≤ p < ∞, the integral pairing L^q(μ;X*) → (Lᵖ(μ;X))* is onto exactly when X* has the Radon–Nikodým property with respect to μ. It is then an isometric isomorphism ([`bochnerDualMap_surjective_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualMap_surjective_iff), [`bochnerDualEquivOfHasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualEquivOfHasRNPWith)).
- **Duality on arbitrary measures** — if X* has the intrinsic Radon–Nikodým property, the pairing is onto for every measure when 1 < p < ∞, because each functional is carried by a σ-finite set ([`HasRNP.bochnerDualMap_surjective`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.HasRNP.bochnerDualMap_surjective)).
- **Reflexive spaces have the Radon–Nikodým property** — over ℝ or ℂ, with no separability assumption ([`hasRNP_of_surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Reflexive.html#TauCeti.hasRNP_of_surjective_inclusionInDoubleDual)). Bochner duality therefore holds for reflexive targets and, by a separate theorem, for targets with separable dual.
- **Pettis's measurability theorem** — a function is strongly measurable exactly when it has separable range and every scalar evaluation is measurable ([`stronglyMeasurable_iff_scalar_tests`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/StronglyMeasurable/ScalarTests.html#TauCeti.stronglyMeasurable_iff_scalar_tests)).
- **Pettis integrability without c₀** — in a Banach space containing no copy of c₀, every a.e. strongly measurable, weakly integrable function is Pettis integrable ([`pettisIntegrable_of_forall_not_antilipschitzWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Existence.html#TauCeti.pettisIntegrable_of_forall_not_antilipschitzWith)).

### Notable definitions and infrastructure

- **The Radon–Nikodým property** [`HasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNPWith) is defined relative to a fixed measure, alongside the intrinsic [`HasRNP`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNP) for [0,1]. Universality, separable determination and the representable-operator criterion connect the two.
- **Pettis integrability** [`PettisIntegrable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Basic.html#TauCeti.PettisIntegrable) requires every set integral to be represented by a vector of X. The existence criteria, the vector measure and Jensen's inequality are stated against this predicate.
- **The support-restricted infinity space** [`linftySigma`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Linfty/Sigma.html#TauCeti.linftySigma) handles the endpoint on arbitrary measures. An example on the infinite point mass shows that it can be strictly smaller than native L∞.

### Roadmap coverage

Layers 1–5, 7 and 8 are done. Layer 5's mollifiers now converge for complex kernels as well as real ones ([`tendsto_addConvolutionL_comp_inv_smul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Convolution.html#TauCeti.tendsto_addConvolutionL_comp_inv_smul)). Layer 7 has universality of the unit interval ([`hasRNP_iff_sigmaFinite_measures`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Universal.html#TauCeti.hasRNP_iff_sigmaFinite_measures)), the RNP for separable duals and for all reflexive spaces, separable determination for σ-finite measures, and passage to sub-σ-algebras. It also has the L¹ transport along measure-algebra homomorphisms that §7.5 asks for. Layer 8 has the norming isometry and its endpoints, the σ-finite criterion, the arbitrary-measure interior case and the atomic and ℓᵖ-sum dualities. Layer 6 is partial. It has the τ(X,Y)- and Dunford integrals, the predicate, the vector measure with its semivariation bounds, the L∞ and L∞_σ adjoint characterizations, the reflexive and no-c₀ existence criteria, convexity, Jensen's inequality and uniqueness. It lacks the weak-Lᵖ multiplier criterion.

## The frontier

- **The weak-Lᵖ multiplier criterion** — for f a.e. strongly measurable with every x*∘f in Lᵖ, 1 < p ≤ ∞, show that φf is Pettis integrable for every φ ∈ L^q. Then build the integration operator L^q → X and deduce the finite-measure corollary. The roadmap's suggested name is `pettisIntegrable_smul_of_weak_memLp`. The L∞ multiplier case is already in place ([`pettisLinftyCLM`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Linfty.html#TauCeti.pettisLinftyCLM)).
- **Downstream consumers** — the README names Fourier inversion, which needs Lᵖ convergence of mollifiers, and duality of Bessel potential spaces, which needs the RNP duality theorem. Both inputs are now available from this roadmap.
