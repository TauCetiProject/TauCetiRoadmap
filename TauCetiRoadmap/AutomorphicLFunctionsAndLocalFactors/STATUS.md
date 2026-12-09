<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AL.0","remaining":"Bessel transforms (AL.0.5), curve additive analysis (AL.0.6.1), and domination for Schwartz parameter integrals (AL.0.3.7)","state":"partial"},{"id":"Layer AL.1","remaining":"punctured eigenline, local uniqueness dim S'(w)=1, epsilon factors and Gauss sums, archimedean continuation and factors, global distributions","state":"partial"},{"id":"Layer AL.2","state":"untouched"},{"id":"Layer AL.3","state":"untouched"},{"id":"Layer AL.4","state":"unassessed"},{"id":"Layer AL.5","state":"unassessed"}],"readme_sha":"f868d014f5e73afa9760872cf8b45a58df33d40e6e9517c8055fef2b98c3cc89","roadmap":"AutomorphicLFunctionsAndLocalFactors","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AutomorphicLFunctionsAndLocalFactors

This file documents the status of the AutomorphicLFunctionsAndLocalFactors roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Rank-one Tate theory has started. Most of the nonarchimedean local theory is in place, and it reaches the local functional equation through Tate's own argument, but local uniqueness and the epsilon factor are still missing. The local Fourier analysis it needs is largely done. Godement–Jacquet, Rankin–Selberg and all global theory have not begun.

### Named results

- **Tate's local functional equation** — at a nonarchimedean local field of either characteristic, [z(1 − s, ω⁻¹; 𝓕f) = γ(s, ω, ψ) z(s, ω; f)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/FunctionalEquation.html#TauCeti.TateZeta.localZetaIntegral_functional_equation) for every locally constant compactly supported f, with one γ for all f. It is proved on the strip 0 < Re s + r < 1 from Tate's symmetric identity, not from uniqueness of eigendistributions (TauCeti#47381).
- **The unramified local factor** — for unramified ω and the multiplicative measure giving the units volume one, [z(s, ω; 1_O) = (1 − ω(ϖ)q⁻ˢ)⁻¹](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Nonarchimedean.html#TauCeti.TateZeta.localZetaIntegral_unitsHaar_indicator_integer_of_unramified). For ramified ω the zeta integral [continues to an entire function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_differentiable_eqOn_localZetaIntegral_of_ramified).
- **Fourier inversion on S(V)** — for a nondegenerate pairing on a finite-dimensional vector space over a nonarchimedean local field, the [double transform of f is f(−x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/Fourier.html#VectorFourier.fourierIntegral_fourierIntegral_of_isLocallyConstant) whenever vol(L)·vol(L^∨) = 1 for every lattice L.
- **Tempered distributions supported at a point** — a scalar tempered distribution on a finite-dimensional real space is supported at x [exactly when it is a finite combination of derivatives of δₓ](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/Support.html#Distribution.TemperedDistribution.dsupport_subset_singleton_iff_mem_span).
- **Kudla's normal form for ℂˣ** — every continuous character of ℂˣ is [uniquely z⁻ᵃ z̄⁻ᵇ |z|ˢ_ℂ with min(a, b) = 0](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Complex/ArchimedeanCharacter.html#TauCeti.existsUnique_complexUnits_eq_zpow_mul_zpow_mul_normSq_cpow).

### Notable definitions and infrastructure

- The [local Tate zeta integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Basic.html#TauCeti.TateZeta.localZetaIntegral) is defined once, for any positive modulus, for all three kinds of place. Convergence and holomorphy are proved at each of them, with the Gaussian values Γ_ℝ(s) and πΓ_ℂ(s).
- The [eigendistribution spaces S′(ω)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Eigendistribution.html#TauCeti.TateZeta.eigendistributions) are defined and come with Kudla's left exact sequence. The zeta distribution is a nonzero element of S′(ωω_s), and nothing supported at 0 is an eigendistribution for a nontrivial character.
- The [self-dual measure](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/SelfDualMeasure.html#AddChar.selfDualMeasure) of an additive character is pinned down by its conductor exponent. Every later γ and ε depends on this normalization.

### Roadmap coverage

AL.0 is partial. The annihilator and compact-open Fourier identities (AL.0.1) are done. So are the nonarchimedean lattice duality, self-dual measures and inversion of AL.0.3.1, together with the archimedean dilation actions, and the point-support theorem of AL.0.3.6. The Bessel transforms (AL.0.5) and curve additive analysis (AL.0.6.1) are untouched, and AL.0.3.7's domination statement is not clearly established. AL.1 is partial. Quasi-characters (AL.1.1.1), the zeta integral (AL.1.1.2) and the S′(ω) spaces (AL.1.1.3) are done. Eigendistributions supported at 0 (AL.1.1.5) are done only at finite places. The finite-place continuations of AL.1.2.1 and AL.1.2.3 and the archimedean standard values of AL.1.2.4 have landed, as has a nonarchimedean functional equation with γ. Still missing are the punctured eigenline (AL.1.1.4), AL.1.2.2, local uniqueness (AL.1.2.5), AL.1.2.6, the ε-factor and Gauss sums (AL.1.3), the archimedean factors (AL.1.4) and the global parts (AL.1.5–AL.1.7). AL.2 and AL.3 are untouched: the library has no Godement–Jacquet integral, newvector or Rankin–Selberg integral. Nothing landed for AL.4 or AL.5. Whether general results elsewhere in the library already discharge their targets is not established here.

## The frontier

- **Local uniqueness, dim S′(ω) = 1 (AL.1.2.5)** — what remains is the punctured eigenline on C_c^∞(F^×) (AL.1.1.4) and the invariant-distribution extension (AL.1.2.2). The finite-place supported-at-0 classification is already in place. The archimedean version also needs the jet classification of AL.1.1.5(ii)–(iii) on top of the point-support theorem.
- **The ε-factor and the meromorphic functional equation (AL.1.3.1–AL.1.3.3)** — the nonarchimedean γ exists and is holomorphic on Re s + r < 1. What remains is defining ε through (3.23), proving its twist and ψ-dependence laws, and stating the equation as an identity of meromorphic functions rather than on the strip. The comparison with `tateLocalConstant` depends on ArithmeticGaloisRepresentations §2.7.
- **Archimedean local theory (AL.1.2.4)** — the standard values and holomorphy on Re s + r > 0 are proved. The continuation of z(s, ω) past that half-plane, its residues at the poles of L, and the archimedean functional equation all remain. These need AL.0.3.7's domination for Schwartz parameter integrals.
- **The rest of AL.0** — the Bessel half-order derivative and Bessel–Laplace Mellin identity (AL.0.5), and curve additive analysis (AL.0.6.1). The latter needs AlgebraicCurves, ArithmeticGaloisDuality and AdelicAlgebraicGroups.
- **The Godement–Jacquet zeta integral (AL.2.1)** — matrix Fourier inversion for the trace form is ready. The matrix zeta integral, its convergence and the standard L-factor have not begun, and they need matrix coefficients from SmoothRepresentationsOfLocalGroups.
