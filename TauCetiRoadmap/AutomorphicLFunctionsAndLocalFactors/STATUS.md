<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AL.0","remaining":"Bessel transforms (AL.0.5), curve additive analysis (AL.0.6.1), the Θ convolution module (AL.0.3.9), positive-characteristic partial transforms, AL.0.3.7 domination","state":"partial"},{"id":"Layer AL.1","remaining":"epsilon factors and Gauss sums (AL.1.3), archimedean continuation, uniqueness and factors, global distributions and comparisons (AL.1.5–AL.1.7)","state":"partial"},{"id":"Layer AL.2","state":"untouched"},{"id":"Layer AL.3","remaining":"Whittaker models, Rankin–Selberg integrals, multiplicity one, shtuka moduli and Hecke correspondences, HN semicontinuity, cuspidal polynomials","state":"partial"},{"id":"Layer AL.4","state":"untouched"},{"id":"Layer AL.5","state":"untouched"}],"readme_sha":"c575a11d8d4aa80c2cf776f8431db429b6c3026d46dedc17913f38797980176c","roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: AutomorphicLFunctionsAndLocalFactors

This file documents the status of the AutomorphicLFunctionsAndLocalFactors roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The nonarchimedean rank-one Tate theory is done through local uniqueness. That covers the meromorphic functional equation, the unramified and ramified normal forms, dim S′(ω) = 1 and the Fourier transform of z₀. Still missing are the epsilon factor, everything archimedean beyond convergence and the Gaussian values, and the global theory. AL.3 has a few function-field pieces: the open-disc index, Harder–Narasimhan filtrations, and two-leg shtukas with their partial Frobenius maps. AL.2, AL.4 and AL.5 have not begun.

### Named results

- **Local uniqueness at finite places**: for every quasi-character ω of a nonarchimedean local field, [S′(ω) is one-dimensional](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Uniqueness.html#TauCeti.TateZeta.finrank_eigendistributions), and [S′(ωω_s) is spanned by z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Uniqueness.html#TauCeti.TateZeta.eigendistributions_eq_span_normalizedZetaFunctional) for every s.
- **Tate's local functional equation, meromorphic form**: at a nonarchimedean local field, the zeta integral and γ(s, ω, ψ) [continue meromorphically to ℂ](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_meromorphic_localZetaIntegral_functional_equation). The identity z(1 − s, ω⁻¹; 𝓕f) = γ(s, ω, ψ) z(s, ω; f) holds as germs at every point, poles included.
- **The Fourier transform of z₀**: [ẑ₀(1 − s, ω⁻¹) is a nonzero multiple of z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Uniqueness.html#TauCeti.TateZeta.exists_dualMap_fourierCompactlySupported_normalizedZetaFunctional_eq_smul). This rests on the [equivalence S′(ω) ≃ S′(ω⁻¹ω₁)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Fourier.html#TauCeti.TateZeta.fourierEigendistributions) induced by T ↦ T ∘ 𝓕.
- **The invariant distributions**: [S′(ω₀) = ℂ·δ₀](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Uniqueness.html#TauCeti.TateZeta.eigendistributions_one_eq_span), so [d^×x has no invariant extension to S(F)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.exists_apply_extendByZeroUnits_ne_integral).
- **The unramified and ramified local theory**: for unramified ω, [z(s, ω) = L(s, ω) z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.smul_localZetaFunctional_eq_normalizedZetaFunctional_of_unramified) with z₀ entire. For ramified ω, [z = z₀, so L(s, ω) = 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.localZetaFunctional_eq_normalizedZetaFunctional_of_ramified).

### Notable definitions and infrastructure

- [Kudla's normalized zeta distribution z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.normalizedZetaFunctional) is an entire family and is now a basis vector of S′(ωω_s). Ratios of its Fourier transform to it are what the epsilon factor will be.
- The [eigenline for smooth characters](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/HaarMeasureWithValues/CharEigendistribution.html#TauCeti.charEigenspace_dual_compactlySupportedRep_eq_span_charIntegral) is general: on any weakly locally compact nonarchimedean group, the eigendistributions are the multiples of ω dν. It should serve again for higher-rank uniqueness on tori.
- [Two-leg shtukas](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Shtuka/TwoLeg/Basic.html#TauCeti.AlgebraicGeometry.TwoLegShtuka) are defined as diagrams E₀ → E₁ ← E₂ of rank-r bundles on S × X. They come with base change, a [comparison with global shtukas](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Shtuka/Global/TwoLeg.html#TauCeti.AlgebraicGeometry.TwoLegShtuka.equivalenceIsTwoLeg), and [commuting partial Frobenius functors](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Shtuka/TwoLeg/PartialFrobenius.html#TauCeti.AlgebraicGeometry.TwoLegShtuka.partialFrobeniusCommIso) whose composites are the total Frobenius, for disjoint legs.

### Roadmap coverage

**AL.0 is partial.** Done: the annihilator and compact-open identities (AL.0.1), nonarchimedean lattice duality, self-dual measures and inversion (AL.0.3.1), and point-supported tempered distributions (AL.0.3.6). Searches of the index found nothing for the Bessel transforms (AL.0.5), curve additive analysis (AL.0.6.1) or the convolution-module isomorphism Θ (AL.0.3.9). Partial Fourier transforms for self-dual pairings exist on real Schwartz space, but the positive-characteristic S(V) form of AL.0.3.8 and the domination of AL.0.3.7 are not clearly established.

**AL.1 is partial.** At finite places, AL.1.1.1–AL.1.1.4, the nonarchimedean case of AL.1.1.5, AL.1.2.1–AL.1.2.3, AL.1.2.5, AL.1.2.6 and the γ-form of AL.1.3.2 are done. No epsilon factor or local Gauss sum appears in the index (AL.1.3.1, AL.1.3.3–AL.1.3.5). Also missing are the archimedean continuation, uniqueness and factors (AL.1.1.5(ii)–(iii), AL.1.2.4 beyond the Gaussian values, AL.1.4) and the global parts (AL.1.5–AL.1.7).

**AL.3 is partial.** The open-disc index (AL.3.13.1) is done. [Harder–Narasimhan filtrations of coherent sheaves on curves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/CoherentSheaf/HarderNarasimhan.html#TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf.hnFiltration) exist with uniqueness, covering the core of AL.3.10.5. AL.3.10.8 has the shtuka objects and their partial Frobenius maps, but no moduli stack or Hecke correspondences. Nothing was found for polygon semicontinuity, Whittaker models, the Rankin–Selberg integrals, multiplicity one or the cuspidal polynomials.

**AL.2, AL.4 and AL.5 are untouched.** Searches found no matrix zeta integral, GL₂ newvector, L-group Euler factor or finite Euler correction.

## The frontier

- **The ε-factor (AL.1.3.1, AL.1.3.3)**: at finite places nothing blocks it now. Define ε(s, ω, ψ) as the constant in ẑ₀(1 − s, ω⁻¹) = ε z₀(s, ω), then prove its twist and ψ-dependence laws, ε(s, ω, ψ)ε(1 − s, ω⁻¹, ψ) = ω(−1), and γ = ε·L(1 − s, ω⁻¹)/L(s, ω).
- **Gauss sums and explicit ε (AL.1.3.4–AL.1.3.5)**: the transform of ω⁻¹1_{O^×} and |𝔤(ω, ψ)| = 1. Both follow the ε-factor.
- **Archimedean local theory (AL.1.1.5(ii)–(iii), AL.1.2.4, AL.1.4)**: continuation of z(s, ω), its residues, uniqueness and the functional equation over ℝ and ℂ. These need AL.0.3.7's domination for Schwartz parameter integrals.
- **Two-leg shtuka moduli (AL.3.10.6–AL.3.10.8)**: the stack and its Hecke correspondences, smoothness of relative dimension 2r − 2 over X × X, and HN-polygon semicontinuity and boundedness for the truncations.
- **The Godement–Jacquet zeta integral (AL.2.1)**: matrix Fourier inversion for the trace form is ready. The matrix zeta integral needs matrix coefficients from SmoothRepresentationsOfLocalGroups.
