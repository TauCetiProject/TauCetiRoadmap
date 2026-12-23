<!--tauceti-status:v1 {"roadmap":"DirichletPadicLFunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 Dedekind/GL1 normalization; §0.6 norm–trace law, exponential comparison, arithmetic angular coordinate","state":"partial"},{"id":"Layer 1","remaining":"§1.3 norm bound, projector formula, Coleman λ_a comparison; §1.4 continuity in u; §1.6 removing the parameter; §1.7 congruences","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ba7396ffa3656ff3d167f1929d07736ff65b34b2f6f101f74a70ca80968a2a4e","roadmap":"DirichletPadicLFunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: DirichletPadicLFunctions

This file documents the status of the DirichletPadicLFunctions roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's complex side is finished, and the Iwasawa logarithm now exists on ℂ_p and on every finite extension of ℚ_p. §0.5 and the rest of §0.6 have not begun. Layer 1 has the smoothed Bernoulli measures for every p-adic unit, with their moments, cocycles and numerators. Continuity in the parameter, the zeta pseudomeasure and everything from Layer 2 on have not begun.

### Named results

- **Dirichlet L-values at the nonpositive integers** — for every Dirichlet character χ and k ≥ 1, L(χ, 1 − k) = −B_{k,χ}/k ([`DirichletCharacter.LFunction_one_sub_natCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.LFunction_one_sub_natCast)).
- **The smoothed Mellin continuation** — for a > 0 the normalized Mellin transform of the smoothed kernel h_a is entire. It equals (1 − a^{1−s})ζ(s) for s ≠ 1 and log a at s = 1, so the smoothing cancels the pole of ζ ([`TauCeti.smoothedMellinKernel_normalizedMellin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/SmoothedMellinKernel.html#TauCeti.smoothedMellinKernel_normalizedMellin)).
- **The Iwasawa logarithm on ℂ_p** — ℂ_p has exactly one logarithm that vanishes at 0 and at p, is additive on nonzero products and agrees with log(1 + z) on principal units ([`TauCeti.existsUnique_isIwasawaLog_padicComplex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/IwasawaLog.html#TauCeti.existsUnique_isIwasawaLog_padicComplex)). The general theorem covers every complete field with the Iwasawa decomposition, and the decomposition is proved for [the completion of any algebraic extension of ℚ_p](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/IwasawaLog/Decomposition.html#TauCeti.hasIwasawaDecomposition_completion_of_isAlgebraic).
- **The cocycle of the smoothed Bernoulli measures** — for p-adic units u and v, μ_{uv} = μ_u + u σ_u μ_v, where σ_u is pushforward by multiplication by u ([`Units.padicSmoothedMeasure_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/PadicUnit.html#Units.padicSmoothedMeasure_mul)). On the intrinsic numerators it becomes the [cross-relation (δ_v − 1)λ_u = (δ_u − 1)λ_v](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/Numerator.html#Units.padicIntrinsicNumerator_cross), which is the input for removing the smoothing parameter.
- **Moments with the Euler factor at p** — the intrinsic numerator λ_u on ℤ_p^× has λ_u(x^{k+1}) = (1 − p^k)(1 − u^{k+1})B_{k+1}/(k + 1) in ℚ_p ([`Units.ordinaryMoment_padicIntrinsicNumerator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/Numerator.html#Units.ordinaryMoment_padicIntrinsicNumerator)). The full measure μ_u has [kth moment (1 − u^{k+1})B_{k+1}/(k + 1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/PadicUnit.html#Units.ordinaryMoment_padicSmoothedMeasure).

### Notable definitions and infrastructure

- **The algebraic Dirichlet value** −B_{k,χ}/k for a character with values in any ℚ-algebra ([`DirichletCharacter.algebraicDirichletValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.html#DirichletCharacter.algebraicDirichletValue)). It carries the Euler factors for imprimitive characters and commutes with coefficient maps, so complex and p-adic values can be compared through one number field.
- **The Iwasawa logarithm predicate** ([`TauCeti.IsIwasawaLog`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.IsIwasawaLog)), with the power, inverse and product laws and the branch comparison. It also has equivariance and [restriction to finite subextensions](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/IwasawaLog/Basic.html#TauCeti.IsIwasawaLog.map_algHom_of_finiteDimensional).
- **The binomial smoothing series** F_r, for an exponent r in a binomial ring whose image is a unit ([`PowerSeries.binomialSmoothingSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/CyclotomicSeries.html#PowerSeries.binomialSmoothingSeries)). Its uniqueness, its cocycle and the fact that ψ fixes it are what let the natural-parameter measures extend to every p-adic unit.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.4 are done, and §0.5, the Dedekind and GL₁ normalization, is untouched. §0.6 has the abstract logarithm and its laws, the decomposition and logarithm on finite extensions, on completed algebraic extensions and on ℂ_p, equivariance, and preservation of intermediate fields. It lacks the norm–trace law, the comparison with the exponential and the arithmetic angular coordinate. Layer 1 is partial. §1.1 and §1.5 are done. §1.2 is done except for compatibility with general bounded coefficient extensions. §1.3 now has named unit restrictions and numerators ν_u and λ_u, with support, extension by zero, xν = ρ, ψν = 0 and the moment formulas. It lacks the norm bound, the coefficient-projector formula and the comparison with ColemanPowerSeries's λ_a. §1.4 is done except for continuity in u. §§1.6 and 1.7 are untouched. Layers 2 to 5 are untouched.

## The frontier

- **Continuity in the smoothing parameter (§1.4)** — prove `padicSmoothedMeasure_continuous_apply`, first on binomial tests and then on all continuous tests, using a uniform norm bound and Mahler approximation.
- **Closing §1.3** — prove that the numerators have norm at most 1, prove the coefficient-projector formula, and compare λ_a with ColemanPowerSeries's inverse-weighted restriction. That object does not appear in the tree index.
- **Removing the smoothing parameter (§1.6)** — show (δ_u − 1)ζ_p = λ_u for every unit u. The cross-relation is now in place. What is missing is the Kubota–Leopoldt pseudomeasure of IntegralIwasawaTheory and its comparison at a = p + 1, and neither appears in the tree index.
- **The rest of §0.6** — the norm–trace law L_F(N x) = Tr(L_{F'} x), the statement that the Iwasawa logarithm inverts the exponential on m_K^i, and the transported angular coordinate. Its inputs, equivariance and the ℂ_p logarithm, are in place.
- **Character moments of the smoothing measure (§2.2)** — the Fourier twisting identity and the twisted numerator moments (χ(a)a^k − 1)L(χ, 1 − k). The named numerators of §1.3 are now available to build on.
