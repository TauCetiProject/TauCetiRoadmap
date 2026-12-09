<!--tauceti-status:v1 {"roadmap":"SolidAnalyticRings","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spectral §1.1-1.4; compact projective generator and free solid measures; product tensor, flatness and derived reflection of §1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b28830e186487178e407fe9a8e91f3a8a7d458686a362e7ab72035b6f63dde5d","roadmap":"SolidAnalyticRings","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SolidAnalyticRings

This file documents the status of the SolidAnalyticRings roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Much of the light solid abelian theory (§1.5) is done: the solid category is Grothendieck abelian, solidification exists, and the closed symmetric monoidal reflection is built on the internal projectivity of the null-sequence module. The compact projective generator, the free solid measures and the derived reflection are still open in Layer 1. No spectral work has started, so §1.1–1.4 and Layers 2–7 are untouched.

### Named results

- **Internal projectivity of the convergent sequence** — internal Hom out of the free light condensed module on ℕ∪{∞} preserves epimorphisms in every universe, and so does internal Hom out of the null-sequence module. These are the §1.3 statements ([`internallyProjective_free_liftedSequence`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Sequence.html#TauCeti.internallyProjective_free_liftedSequence), [`internallyProjective_nullSeq`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Projective.html#TauCeti.internallyProjective_nullSeq)).
- **Light solid modules are Grothendieck abelian** — the full subcategory is closed under all small colimits and limits, and also under kernels, cokernels and extensions ([`isGrothendieckAbelian_lightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isGrothendieckAbelian_lightSolid)).
- **Light solidification** — the inclusion of solid modules has a left adjoint ([`isLightSolid_isRightAdjoint`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isLightSolid_isRightAdjoint)).
- **The closed symmetric monoidal reflection** — solid modules carry a closed symmetric monoidal structure for which solidification is strong braided monoidal. The tensor product is the solidified ambient tensor, and the unit is the discrete coefficient ring. Only existence is proved, not uniqueness ([`isLightSolid_closed_monoidal_reflection`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Monoidal.html#TauCeti.isLightSolid_closed_monoidal_reflection)).
- **Discrete modules are solid** — the README's basic example: on a discrete module, 1−σ* is inverted by finite tail sums ([`isLightSolid_discrete`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Discrete.html#ModuleCat.isLightSolid_discrete)).

### Notable definitions and infrastructure

- **Solidity** ([`IsLightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.IsLightSolid)) — invertibility of 1−σ* on internal Hom out of the null-sequence module. It is proved equivalent to unique solvability of the difference equation on test families, and to [locality for the null-sequence test maps](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.isLightSolid_eq_isLocal). The locality form is what makes the reflection an ordinary Bousfield localization.
- **The null-sequence module** ([`nullSeq`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Basic.html#TauCeti.nullSeq)) — the free module on the convergent sequence, reduced at ∞, together with its shift. It is built from a general [reduced free module](https://taucetiproject.org/docs/TauCeti/Condensed/Light/ReducedFree.html#TauCeti.reducedLightFree) that splits off the marked point as a retract.
- **Finite-support computation** ([`nullSeqHomEquivFinsupp`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Discrete/Basic.html#ModuleCat.nullSeqHomEquivFinsupp)) — maps from the null sequence to a discrete module are finitely supported coefficient sequences, uniformly so in profinite families. This pins down the sign and direction of σ* that the README fixes.

### Roadmap coverage

Layer 1 is partial. The integer-coefficient parts have landed: the internal projectivity of §1.3, the solidity test and its equivalent forms, and in §1.5 the abelian structure, the reflection, the closed monoidal reflection, solidity of discrete modules, and closure of solid modules under internal Hom and extensions. Several parts of Layer 1 are not established here:
- the spectral ambient category, discreteness and spectral solidity of §1.1, §1.2 and §1.4;
- the cross-universe comparisons of the marked diagram in §1.3;
- in §1.5, the compact projective generator ∏ℤ and free solid measures, the product-tensor and flatness theorems, solidification of ℝ, and the derived solid subcategory.

Layers 2–7, from solid spectra through the analytic structures, are untouched.

## The frontier

- **The compact projective generator** — prove the §1.5 statement `isLightSolid_reflective_and_generator`. It identifies the free solid measure ℤ■[S] with lim ℤ[S_n] ≅ ∏ℤ, and makes ∏_ℕℤ a solid, projective, finitely presentable separator. The reflection and the finite-support computations are already in place, so the free-measure identification is the remaining work.
- **The derived solid reflection** — prove `derivedLightSolid_isRightAdjoint`: complexes whose cohomology sheaves are all solid form a reflective subcategory. Nothing toward it has landed.
- **Product tensor and flatness** — show that (∏_Iℤ)⊗ᴸ■(∏_Jℤ) ≅ ∏_(I×J)ℤ for countable I and J, and that ∏_ℕℤ is flat for the solid tensor. Both need the generator and the derived tensor.
- **Remaining §1.3–1.5 details** — the marked-diagram comparisons across universes u≤v≤w, the vanishing of ℝ's solidification, and uniqueness of the solid tensor product.
- **Condensed spectra (§1.1–1.4)** — the hypercomplete spectral site, δ, and spectral solidity. This work rests on the EnhancedDerivedSheaves and GeneralizedCohomology suppliers, and it gates all of Layers 2–7.
