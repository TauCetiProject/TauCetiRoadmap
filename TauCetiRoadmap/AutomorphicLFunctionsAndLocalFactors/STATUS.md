<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AL.0","remaining":"Bessel identities (AL.0.5), curve additive analysis (AL.0.6.1), the Θ convolution module (AL.0.3.9), AL.0.3.7 domination, positive-characteristic AL.0.3.8","state":"partial"},{"id":"Layer AL.1","remaining":"archimedean continuation, uniqueness and ε (AL.1.2.4, AL.1.3, AL.1.4), the tateLocalConstant comparison, global parts AL.1.5–AL.1.7","state":"partial"},{"id":"Layer AL.2","state":"untouched"},{"id":"Layer AL.3","remaining":"Whittaker uniqueness, the Rankin–Selberg L-factor and functional equation, the cuspidal Fourier expansion, Eisenstein continuation, shtuka moduli","state":"partial"},{"id":"Layer AL.4","state":"untouched"},{"id":"Layer AL.5","state":"untouched"}],"readme_sha":"c575a11d8d4aa80c2cf776f8431db429b6c3026d46dedc17913f38797980176c","roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: AutomorphicLFunctionsAndLocalFactors

This file documents the status of the AutomorphicLFunctionsAndLocalFactors roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** At nonarchimedean places, the rank-one Tate theory is done through uniqueness, epsilon factors and Gauss sums. What remains there is the archimedean side and the global theory. AL.3 is partial. It has Whittaker models and local Rankin–Selberg integrals at finite places, global Whittaker coefficients, the mirabolic Eisenstein series, and some function-field pieces, but no Rankin–Selberg L-factor. AL.2, AL.4 and AL.5 have not begun.

### Named results

- **The local epsilon factor and its product formula**: at a nonarchimedean local field, [ε(s, ω, ψ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Epsilon.html#TauCeti.TateZeta.epsilonFactor) is the entire, nonzero constant with ẑ₀(1 − s, ω⁻¹) = ε·z₀(s, ω). It satisfies Kudla's laws (3.26)–(3.29) and [ε(s, ω, ψ)ε(1 − s, ω⁻¹, ψ) = ω(−1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Epsilon.html#TauCeti.TateZeta.epsilonFactor_mul_epsilonFactor_inv).
- **Explicit epsilon factors via Gauss sums**: ε is ω(ϖ^ν)q^{(1/2−s)ν} for unramified ω. For ramified ω it is [ω(ϖ^{ν+c})q^{(1/2−s)(ν+c)}𝔤(ω, ψ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/GaussSum.html#TauCeti.TateZeta.epsilonFactor_of_ramified), where the local Gauss sum has [|𝔤(ω, ψ)| = 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/GaussSum.html#TauCeti.TateZeta.norm_localGaussSum).
- **Local uniqueness at finite places**: for every quasi-character ω, [S′(ω) is one-dimensional](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Uniqueness.html#TauCeti.TateZeta.finrank_eigendistributions), spanned by Kudla's z₀.
- **Tate's local functional equation, meromorphic form**: the zeta integral and γ(s, ω, ψ) [continue meromorphically to ℂ](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_meromorphic_localZetaIntegral_functional_equation), and the equation holds as germs at every point, poles included.
- **Shintani's formula**: for a spherical vector of GLₙ₊₁ at a nonarchimedean place, the [spherical Whittaker function on the torus](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Whittaker/Spherical.html#Representation.whittakerMap_apply_diagonal_zpow_eq_diagramSchurPoly) is given by Schur polynomials.

### Notable definitions and infrastructure

- The [Whittaker model](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Whittaker/Model.html#Representation.whittakerModelEquiv) realises an irreducible representation with a nonzero Whittaker functional. Genericity is independent of the nontrivial continuous character.
- The [equal-rank](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/RankinSelberg/EqualRank.html#TauCeti.RankinSelberg.equalRankIntegral) and [unequal-rank](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/RankinSelberg/UnequalRank.html#TauCeti.RankinSelberg.unequalRankIntegral) local Rankin–Selberg integrals come with their twist, bilinearity and GL₁ × GL₁ checks. They [converge absolutely](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/RankinSelberg/Convergence.html#TauCeti.RankinSelberg.exists_forall_integrable_equalRankIntegrand) and are holomorphic on a right half-plane for finitely generated admissible inputs.
- The [mirabolic Eisenstein series](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/MirabolicEisenstein/Basic.html#TauCeti.GlobalNumberFields.mirabolicEisenstein) over a number field converges absolutely, has central character η⁻¹ and is GLₙ(K)-invariant. It [unfolds to its section](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/MirabolicEisenstein/Unfolding.html#TauCeti.GlobalNumberFields.hasSum_mirabolicSection), and for n = 1 it is Tate's zeta integral.

### Roadmap coverage

**AL.0 is partial.** The annihilator identities (AL.0.1), nonarchimedean lattice duality, self-dual measures and inversion (AL.0.3.1), and point-supported distributions (AL.0.3.6) are done. Searches found nothing for the Bessel identities of AL.0.5, curve additive analysis (AL.0.6.1) or the Θ convolution module (AL.0.3.9). AL.0.3.7 and the positive-characteristic form of AL.0.3.8 are not clearly established.

**AL.1 is partial.** At finite places AL.1.1–AL.1.2 are done except for the archimedean parts. AL.1.3.1 and AL.1.3.3–AL.1.3.5 are also done at finite places. Three things are missing: the comparison with the arithmetic `tateLocalConstant`, the c = 1 comparison with Mathlib's Gauss sum, and all archimedean factors (AL.1.1.5(ii)–(iii), AL.1.2.4 beyond the Gaussian values, AL.1.3's real and complex cases, AL.1.4). The global parts (AL.1.5–AL.1.7) are also missing.

**AL.3 is partial.** At finite places AL.3.1.2 and AL.3.2.1 are done. AL.3.2.2 is done in its nonarchimedean half-plane form, without the unitary Re s ≥ 1 boundary or the archimedean case. AL.3.4.1 has Whittaker coefficients, their injectivity and genericity, but not the reconstruction sum. AL.3.5.1 is done. The open-disc index (AL.3.13.1), HN filtrations (AL.3.10.5) and two-leg shtukas with partial Frobenius (part of AL.3.10.8) are done. Nothing was found for Whittaker uniqueness (AL.3.1.1), the local L-factor (AL.3.2.3), Eisenstein continuation (AL.3.5.2), shtuka moduli or the cuspidal polynomials.

**AL.2, AL.4 and AL.5 are untouched.** No Godement–Jacquet matrix zeta integral, GL₂ newvector, L-group Euler factor or general finite Euler correction was found.

## The frontier

- **The Rankin–Selberg local L-factor (AL.3.2.3)**: show that the integrals are rational in q^{−s} with a common denominator P(q^{−s}), P(0) = 1, and that some normalized integral is nonzero at every s₀. Convergence and holomorphy are in place.
- **Local Whittaker uniqueness (AL.3.1.1)**: prove dim Hom_N(π, ψ_N) ≤ 1 for irreducible admissible π. The model already has a [multiplicity-one consequence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Whittaker/Model.html#Representation.whittakerModel_eq_of_rank_le_one) waiting for this bound. It needs the Bernstein–Zelevinsky derivatives from SmoothRepresentationsOfLocalGroups.
- **Global unfolding (AL.3.4.1, AL.3.5.2–AL.3.5.3)**: two pieces come first. One is the cuspidal Fourier expansion φ(g) = Σ W_φ(diag(γ, 1)g). The other is the Poisson-summation continuation of the mirabolic Eisenstein series with its residues at s = 0, 1. Then the global integral can be unfolded to ∏_v Ψ_v.
- **Archimedean rank-one theory (AL.1.2.4, AL.1.3, AL.1.4)**: continuation, uniqueness, ε = iᵃ over ℝ and i^{|k|} over ℂ. These need the domination of AL.0.3.7.
- **The Godement–Jacquet zeta integral (AL.2.1)**: matrix Fourier inversion for the trace form is ready. The matrix zeta integral still needs matrix coefficients from SmoothRepresentationsOfLocalGroups.
