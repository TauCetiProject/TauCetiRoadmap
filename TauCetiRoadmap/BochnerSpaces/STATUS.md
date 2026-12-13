<!--tauceti-status:v1 {"roadmap":"BochnerSpaces","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the weak-Lp multiplier criterion (phi f Pettis integrable for phi in L^q when f is scalarly Lp, p \u003e 1), its L^q-to-X operator and finite-measure corollary","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"903e828bd81815cf02c040becbf2ea4775907b9af4121fbfff23747933563f6d","roadmap":"BochnerSpaces","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: BochnerSpaces

This file documents the status of the BochnerSpaces roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved: for σ-finite measures, Bochner duality holds exactly when the dual target has the Radon–Nikodým property, and the theorem extends to arbitrary measures at interior exponents. Every layer is done except the Pettis integral (Layer 6), which still lacks the weak-Lᵖ multiplier criterion.

### Named results

- **Duality of Bochner spaces and the Radon–Nikodým property**: for σ-finite μ and 1 ≤ p < ∞, the integral pairing L^q(μ;X*) → (Lᵖ(μ;X))* is onto exactly when X* has the Radon–Nikodým property with respect to μ, and it is then an isometric isomorphism ([`bochnerDualMap_surjective_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualMap_surjective_iff), [`bochnerDualEquivOfHasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.bochnerDualEquivOfHasRNPWith)).
- **Duality on arbitrary measures**: if X* has the intrinsic Radon–Nikodým property, the pairing is onto for every measure when 1 < p < ∞, because each functional is carried by a σ-finite set ([`HasRNP.bochnerDualMap_surjective`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/BochnerDual.html#TauCeti.HasRNP.bochnerDualMap_surjective)).
- **Reflexive spaces have the Radon–Nikodým property**: this holds over ℝ or ℂ with no separability assumption ([`hasRNP_of_surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Reflexive.html#TauCeti.hasRNP_of_surjective_inclusionInDoubleDual)). Bochner duality therefore holds for reflexive targets and, by a separate theorem, for targets with a separable dual.
- **Pettis's measurability theorem**: a function is strongly measurable exactly when it has separable range and every scalar evaluation is measurable ([`stronglyMeasurable_iff_scalar_tests`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/StronglyMeasurable/ScalarTests.html#TauCeti.stronglyMeasurable_iff_scalar_tests)).
- **Pettis integrability without c₀**: in a Banach space containing no copy of c₀, every a.e. strongly measurable, weakly integrable function is Pettis integrable ([`pettisIntegrable_of_forall_not_antilipschitzWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Existence.html#TauCeti.pettisIntegrable_of_forall_not_antilipschitzWith)).

### Notable definitions and infrastructure

- **The Radon–Nikodým property** [`HasRNPWith`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNPWith) is defined relative to a fixed measure. The intrinsic [`HasRNP`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.html#TauCeti.HasRNP) is defined for [0,1]. Universality, separable determination and the representable-operator criterion connect the two.
- **Pettis integrability** [`PettisIntegrable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Basic.html#TauCeti.PettisIntegrable) requires every set integral to be represented by a vector of X. The existence criteria, the vector measure, Jensen's inequality and the finite-measure exhaustion of set integrals are all stated against this predicate.
- **The support-restricted infinity space** [`linftySigma`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Linfty/Sigma.html#TauCeti.linftySigma) handles the endpoint on arbitrary measures. An example on the infinite point mass shows that it can be strictly smaller than native L∞.

### Roadmap coverage

Layers 1–5, 7 and 8 are done. Layer 7 has:

- universality of the unit interval ([`hasRNP_iff_sigmaFinite_measures`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Universal.html#TauCeti.hasRNP_iff_sigmaFinite_measures));
- the property for separable duals and for all reflexive spaces;
- separable determination;
- the L¹ transport along measure-algebra homomorphisms.

Layer 8 has:

- the norming isometry with its endpoints;
- the σ-finite criterion and the arbitrary-measure interior case;
- the atomic and ℓᵖ-sum dualities;
- norming by an arbitrary norming subspace of X*, as the revised README asks ([`norm_flip_bochnerDualMap_comp_subtypeL`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/BochnerDual/Subspace.html#TauCeti.norm_flip_bochnerDualMap_comp_subtypeL)). This includes simple-function norming of L¹ for arbitrary measures.

Layer 6 is partial. It has:

- the τ(X,Y)-, Dunford and weak-star integrals;
- the Pettis predicate and the Orlicz–Pettis theorem;
- the vector measure with its semivariation bounds;
- the L∞ and L∞_σ adjoint characterizations, now including the norm limit over finite-measure subsets ([`tendsto_pettisIntegral_inter_finiteMeasuredSets`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Exhaustion.html#TauCeti.PettisIntegrable.tendsto_pettisIntegral_inter_finiteMeasuredSets));
- the reflexive and no-c₀ existence criteria;
- convexity, Jensen's inequality and uniqueness.

It lacks the weak-Lᵖ multiplier criterion. A search of the tree found no statement of it.

## The frontier

- **The weak-Lᵖ multiplier criterion**: take f a.e. strongly measurable with every x*∘f in Lᵖ, 1 < p ≤ ∞, and show that φf is Pettis integrable for every φ ∈ L^q. Then build the bounded integration operator L^q → X and deduce the finite-measure corollary. The roadmap suggests the name `pettisIntegrable_smul_of_weak_memLp`. The bounded-multiplier case is already in place ([`PettisIntegrable.smul_of_top_right`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Linfty.html#TauCeti.PettisIntegrable.smul_of_top_right), [`pettisLinftyCLM`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Pettis/Linfty.html#TauCeti.pettisLinftyCLM)).
- **Downstream consumers**: the README names three. Fourier inversion needs Lᵖ convergence of mollifiers. The ℓ^q-valued Doob maximal inequality needs the norming pairing. Duality of Bessel potential spaces needs the RNP duality theorem. All three inputs are available from this roadmap.
