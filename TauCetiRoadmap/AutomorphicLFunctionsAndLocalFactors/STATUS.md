<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AL.0","remaining":"Bessel transforms (AL.0.5), curve additive analysis (AL.0.6.1), and domination for Schwartz parameter integrals (AL.0.3.7)","state":"partial"},{"id":"Layer AL.1","remaining":"punctured eigenline and local uniqueness, epsilon factors and Gauss sums, archimedean continuation and factors, global distributions","state":"partial"},{"id":"Layer AL.2","state":"untouched"},{"id":"Layer AL.3","remaining":"everything except the open-disc index AL.3.13: Whittaker models, Rankin–Selberg integrals, multiplicity one, function-field polynomials","state":"partial"},{"id":"Layer AL.4","state":"untouched"},{"id":"Layer AL.5","state":"untouched"}],"readme_sha":"3a91e84cb6502546a12a69025af5b2857e0995669d4bdccf8764bd67a1db94bc","roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: AutomorphicLFunctionsAndLocalFactors

This file documents the status of the AutomorphicLFunctionsAndLocalFactors roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the nonarchimedean rank-one Tate theory is done: the meromorphic local functional equation, Kudla's normalized zeta distribution, the unramified and ramified local L-factors, and the action of the Fourier transform on eigendistribution spaces. Local uniqueness, the epsilon factor and the archimedean continuation are still missing. Of the higher layers only one isolated tool exists, the open-disc zero–pole index of AL.3.13; Godement–Jacquet, Rankin–Selberg proper, the parameter comparisons and the global theory have not begun.

### Named results

- **Tate's local functional equation, meromorphic form** — at a nonarchimedean local field, the zeta integral and γ(s, ω, ψ) [continue meromorphically to ℂ](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_meromorphic_localZetaIntegral_functional_equation), and z(1 − s, ω⁻¹; 𝓕f) = γ(s, ω, ψ) z(s, ω; f) holds as germs at every point, poles included.
- **The unramified and ramified local theory** — for unramified ω, [z(s, ω) = L(s, ω) z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.smul_localZetaFunctional_eq_normalizedZetaFunctional_of_unramified) with z₀ entire. For ramified ω, [z = z₀, so L(s, ω) = 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.localZetaFunctional_eq_normalizedZetaFunctional_of_ramified).
- **The Fourier transform of an eigendistribution** — at a nonarchimedean field, T ↦ T ∘ 𝓕 [is an equivalence S′(ω) ≃ S′(ω⁻¹ω₁)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Fourier.html#TauCeti.TateZeta.fourierEigendistributions), and [ẑ₀(1 − s, ω⁻¹) lies in the same eigenspace as z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Fourier.html#TauCeti.TateZeta.dualMap_fourierCompactlySupported_normalizedZetaFunctional_mem_eigendistributions).
- **No invariant extension of d^×x** — [no F^×-invariant distribution on S(F) restricts to multiplicative Haar measure](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.exists_apply_extendByZeroUnits_ne_integral).
- **Fourier inversion on S(V)** — for a nondegenerate pairing over a nonarchimedean local field, the [double transform of f is f(−x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/Fourier.html#VectorFourier.fourierIntegral_fourierIntegral_of_isLocallyConstant) under the self-dual volume condition.

### Notable definitions and infrastructure

- [Kudla's normalized zeta distribution z₀(s, ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.normalizedZetaFunctional) is an entire family and a nonzero eigendistribution for every s.
- The [eigendistribution spaces S′(ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Eigendistribution.html#TauCeti.TateZeta.eigendistributions) come with Kudla's left exact sequence and are [known to be nonzero](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Normalized.html#TauCeti.TateZeta.eigendistributions_ne_bot).
- The [open-disc zero–pole index](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/OpenDiscIndex.html#RatFunc.openDiscIndex) of a rational function counts zeros minus poles in |z| < 1, is additive, changes sign under inversion and [agrees with the meromorphic divisor](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/OpenDiscIndex.html#RatFunc.openDiscIndex_eq_finsum_divisor).

### Roadmap coverage

**AL.0 is partial.** Done: the annihilator and compact-open Fourier identities (AL.0.1); nonarchimedean lattice duality, self-dual measures and inversion (AL.0.3.1); the point-support theorem for tempered distributions (AL.0.3.6). A search of the index found neither the half-order K-Bessel derivative nor the Bessel–Laplace Mellin identity (AL.0.5), and curve additive analysis (AL.0.6.1) has nothing. AL.0.3.7's domination statement is not clearly established.

**AL.1 is partial.** At finite places, done: quasi-characters, the zeta integral and S′(ω) (AL.1.1.1–AL.1.1.3), the supported-at-0 case of AL.1.1.5, the unramified and ramified theory (AL.1.2.1, AL.1.2.3), with z₀ shown nonzero rather than a basis, the eigenspace half of AL.1.2.6, and the nonarchimedean half of AL.1.3.2, with γ as a test-vector ratio. Of AL.1.2.2, λ₀ and the non-extension of d^×x have landed, but not S′(ω₀) = ℂ·δ₀. The index has nothing for the punctured eigenline (AL.1.1.4), local uniqueness (AL.1.2.5), ε and Gauss sums (AL.1.3.1, AL.1.3.4–AL.1.3.5), the archimedean continuation and factors (AL.1.2.4 beyond the standard values, AL.1.4), or the global parts (AL.1.5–AL.1.7).

**AL.3 is partial, but only barely.** The open-disc index AL.3.13.1 is done, with all the API the README asks for. Whittaker models, the Rankin–Selberg integrals, multiplicity one, the function-field polynomials and reciprocity (AL.3.10–AL.3.12) and the Maass adjoint value have nothing.

**AL.2, AL.4 and AL.5 are untouched.** Searches found no matrix zeta integral, GL₂ newvectors, L-group Euler factor or finite Euler corrections.

## The frontier

- **Local uniqueness, dim S′(ω) = 1 (AL.1.2.5)** — at finite places the lower bound is in place; the upper bound, via the punctured eigenline on C_c^∞(F^×) (AL.1.1.4), remains. It would also finish S′(ω₀) = ℂ·δ₀ (AL.1.2.2), make z₀ a basis vector and give ẑ₀(s, ω) ∝ z₀(1 − s, ω⁻¹), the rest of AL.1.2.6. Archimedean places also need AL.1.1.5(ii)–(iii).
- **The ε-factor (AL.1.3.1, AL.1.3.3)** — ẑ₀(1 − s, ω⁻¹) and z₀(s, ω) already share an eigenspace, so only AL.1.2.5 stands between them and the definition ẑ₀(1 − s, ω⁻¹) = ε(s, ω, ψ) z₀(s, ω). Then come the twist and ψ-dependence laws and γ = ε·L(1 − s, ω⁻¹)/L(s, ω).
- **Archimedean local theory (AL.1.2.4, AL.1.4, archimedean AL.1.2.6)** — continuation of z(s, ω) past Re s + r > 0, its residues, the transform of eigendistributions over ℝ and ℂ, and the archimedean functional equation. These need AL.0.3.7's domination for Schwartz parameter integrals.
- **The Godement–Jacquet zeta integral (AL.2.1)** — matrix Fourier inversion for the trace form is ready. The matrix zeta integral and the standard L-factor need matrix coefficients from SmoothRepresentationsOfLocalGroups.
- **The rest of AL.0** — the Bessel transforms (AL.0.5), and curve additive analysis (AL.0.6.1), which needs AlgebraicCurves, ArithmeticGaloisDuality and AdelicAlgebraicGroups.
