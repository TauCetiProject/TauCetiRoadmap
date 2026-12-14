<!--tauceti-status:v1 {"roadmap":"ProfiniteCohomology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","remaining":"double-coset formula over several double cosets, the expansion, and the even-degree norm (milestones 3 to 6) when 2 is not 0","state":"partial"}],"readme_sha":"29a6d6a56b1ab62fc566ec168ae2c5b3d5fd03473653f47fe31423bf1a31e7df","roadmap":"ProfiniteCohomology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: ProfiniteCohomology

This file documents the status of the ProfiniteCohomology roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 12 are done. They run from discrete modules and the explicit low-degree theory through Hilbert 90, cohomological dimension and the graded cup product. Layer 13, the Evens norm, is the only partial layer. In characteristic two, every law holds except two: the double-coset formula over several double cosets, and the expansion. The even-degree norm for rings in which `2 ≠ 0` has not begun.

### Named results

- **Hilbert 90 and the Kummer isomorphism** — continuous `H¹(G_K, (Kˢ)ˣ)` vanishes. Hence `Kˣ/(Kˣ)ⁿ ≅ H¹(G_K, μₙ)` when `n` is invertible in `K` ([`TauCeti.hilbert90`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Hilbert90.html#TauCeti.hilbert90), [`TauCeti.kummerIso`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Kummer/Basic.html#TauCeti.kummerIso)).
- **The strict-dimension criterion** — this is NSW (3.3.4). `scd_p G ≤ n` holds exactly when `cd_p G ≤ n` and the `p`-primary part of `H^{n+1}(U, ℤ)` vanishes for every open `U` ([`strictCohomologicalDimensionLE_iff_forall_openSubgroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/IntegralCriterion.html#TauCeti.strictCohomologicalDimensionLE_iff_forall_openSubgroup)).
- **The laws of the characteristic-two Evens norm** — the norm is multiplicative, `N(x ⌣ y) = N x ⌣ N y` in every bidegree ([`evensNormCharTwo_cup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/CharTwo.html#OpenSubgroup.evensNormCharTwo_cup)). It is also transitive, `N_V^G = N_U^G ∘ N_V^U` ([`evensNormCharTwo_trans`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/Transitivity.html#OpenSubgroup.evensNormCharTwo_trans)). Both hold for any discrete commutative `G`-ring with `2 = 0`.
- **Rational dimension shifting** — for compact `G`, the connecting map of `0 → ℤ → ℚ → ℚ/ℤ → 0` is an isomorphism `Hⁿ⁺¹(G, ℚ/ℤ) ≅ Hⁿ⁺²(G, ℤ)` in every positive degree ([`rationalIntegralDeltaIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Bockstein/Rational.html#TauCeti.ContCohomology.rationalIntegralDeltaIso)). It identifies `H²(G, ℤ)` with the [continuous characters `G → ℚ/ℤ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Bockstein/Rational.html#TauCeti.ContCohomology.continuousCohomologyTwoIntEquivContinuousMonoidHom).
- **The Bockstein in every degree** — take trivial `ℤ/n` coefficients. The connecting map of `ℤ/n → ℤ/n² → ℤ/n` vanishes exactly on the classes that lift to `ℤ/n²` ([`cyclicBockstein_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Bockstein/AllDegrees.html#TauCeti.cyclicBockstein_eq_zero_iff)).

### Notable definitions and infrastructure

- **The Evens norm in characteristic two** ([`evensNormCharTwo`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/CharTwo.html#OpenSubgroup.evensNormCharTwo)) is a map `Hⁿ(U, A) → H^{ln}(G, A)` for a discrete commutative `G`-ring `A` with `2 = 0`. It [agrees with the `𝔽₂` norm](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/Comparison.html#OpenSubgroup.evensNormCharTwo_eq_evensNorm) and with the index-two graph-cocycle norm, so there is one norm rather than three.
- **The coefficient-ring action** ([`instModuleOfDiscreteModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/ScalarAction.html#TauCeti.ContinuousCohomology.instModuleOfDiscreteModule)) makes `Hⁿ(G, M)` an `R`-module whenever `M` carries a commuting `R`-action. Restriction, inflation and compatible-pair maps are `R`-linear for it.
- **The Koszul-signed tensor differential** ([`signedDifferential`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/PiTensorProduct/SignedDifferential.html#TauCeti.PiTensorProduct.signedDifferential)) [squares to zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Induction/SignedResolution.html#Subgroup.smoothTensorInducedGradedResolutionSignedDifferential_sq) on the tensor-induced resolution. The even-degree norm when `2 ≠ 0` has to be built on this complex.

### Roadmap coverage

Layers 0 to 12 are done. The latest work, recorded late, adds to layers that were already complete. It includes filtered-colimit preservation for the explicit `H⁰`, `H¹` and `H²` (Layer 4), rational dimension shifting in all positive degrees, and the `ℤ̂` computations `H¹(ℤ̂, ℚ/ℤ) ≅ ℚ/ℤ`. Those computations also include a sign-cocycle example where `cor ∘ res = 2` fails on cocycles but holds on classes.

Layer 13 is partial:
- **What holds.** The index-two form (13.1) is done. Of 13.2, milestones 1, 2 and 8 hold, and so does milestone 7 for general `A` with `2 = 0`. The characteristic-two norm is natural, multiplicative, normalized, transitive and the identity at index one.
- **What remains.** The double-coset formula is proved only for [a single double coset](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/Restriction.html#OpenSubgroup.trivialF2Map_evensNorm_of_surjective). The expansion is not in the index, and milestones 3 to 6 for rings with `2 ≠ 0` have not begun.

## The frontier

- **The double-coset formula over several double cosets** — the norm's restriction can be [computed one double coset at a time through the Mackey subgroups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Induction/DoubleCoset/MackeySubgroup.html#TauCeti.coeffMap_res_smoothTensorInducedDiagonalClass), for coefficients killed by `2`. Two steps remain. First, identify each orbitwise class as a norm from `K ∩ τUτ⁻¹` of a conjugate of `x`. Then assemble these classes as a cup product over `K \ G / U`.
- **The expansion** — the target is `N(1 + χ) = ∑ Nᵢ(χ)` with `N₀ = 1`, `N₁ = cor` and `N_l = N_U^G`. Nothing for it appears in the index, even at `𝔽₂`.
- **The even-degree norm when `2 ≠ 0`** — milestones 3 to 6 need to be built on the signed tensor-induced resolution. The result should then be checked against the `𝔽₃` example of 13.2, where the double-coset formula gives `res_U N(a) = a ⌣ a ≠ 0`.
