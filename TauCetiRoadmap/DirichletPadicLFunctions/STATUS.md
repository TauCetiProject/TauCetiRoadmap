<!--tauceti-status:v1 {"roadmap":"DirichletPadicLFunctions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5: tateTrivial_dedekind_comparison and the GL₁ character normalization","state":"partial"},{"id":"Layer 1","remaining":"§1.7 Kummer bounds and nonmeasure obstruction; §1.6 plus corner; §1.3 projector formula and Coleman λ_a comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ba7396ffa3656ff3d167f1929d07736ff65b34b2f6f101f74a70ca80968a2a4e","roadmap":"DirichletPadicLFunctions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: DirichletPadicLFunctions

This file documents the status of the DirichletPadicLFunctions roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except §0.5, the Dedekind and GL₁ normalization, which has not begun. The Iwasawa logarithm of §0.6 is now complete, with its norm–trace law, its exponential comparison and the arithmetic angular coordinate. Layer 1 has the smoothed Bernoulli measures for every p-adic unit, continuous in the unit, and the Kubota–Leopoldt zeta pseudomeasure with its clearing equations. The Kummer bounds of §1.7 are missing, and nothing from Layer 2 onward has begun.

### Named results

- **Dirichlet L-values at the nonpositive integers** — for every Dirichlet character χ and k ≥ 1, L(χ, 1 − k) = −B_{k,χ}/k ([`DirichletCharacter.LFunction_one_sub_natCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.LFunction_one_sub_natCast)).
- **The smoothed Mellin continuation** — for a > 0 the normalized Mellin transform of the smoothed kernel h_a is entire. It equals (1 − a^{1−s})ζ(s) for s ≠ 1 and log a at s = 1 ([`TauCeti.smoothedMellinKernel_normalizedMellin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/SmoothedMellinKernel.html#TauCeti.smoothedMellinKernel_normalizedMellin)).
- **The Iwasawa logarithm on ℂ_p** — ℂ_p has exactly one logarithm that vanishes at p, is additive on nonzero products and agrees with log(1 + z) on principal units ([`TauCeti.existsUnique_isIwasawaLog_padicComplex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/IwasawaLog.html#TauCeti.existsUnique_isIwasawaLog_padicComplex)). On finite extensions F ⊂ F′ of ℚ_p it satisfies the norm–trace law L_F(N x) = Tr(L_{F′} x) ([`TauCeti.localIwasawaLog_norm_eq_trace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/IwasawaLog/Basic.html#TauCeti.localIwasawaLog_norm_eq_trace)).
- **The Kubota–Leopoldt zeta pseudomeasure** — ζ_p on ℤ_p^× satisfies (δ_u − 1)ζ_p = λ_u for every unit u ([`AbstractMeasure.dirac_sub_one_smul_kubotaLeopoldtPseudomeasure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/ZetaPseudomeasure.html#AbstractMeasure.dirac_sub_one_smul_kubotaLeopoldtPseudomeasure)). It is even, and its positive moments are [(1 − p^k)(−B_{k+1}/(k + 1))](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/ZetaPseudomeasure.html#AbstractMeasure.unitCharacterEval_unitsPowCharacter_kubotaLeopoldtPseudomeasure), which determine it.
- **The cocycle of the smoothed Bernoulli measures** — for p-adic units u and v, μ_{uv} = μ_u + u σ_u μ_v ([`Units.padicSmoothedMeasure_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/PadicUnit.html#Units.padicSmoothedMeasure_mul)). On numerators it becomes the cross-relation (δ_v − 1)λ_u = (δ_u − 1)λ_v, which lets ζ_p be cleared by any unit.

### Notable definitions and infrastructure

- **The algebraic Dirichlet value** −B_{k,χ}/k for a character with values in any ℚ-algebra ([`DirichletCharacter.algebraicDirichletValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.html#DirichletCharacter.algebraicDirichletValue)). It lets complex and p-adic values be compared through one number field.
- **The arithmetic unit chart** ℤ_p^× ≅ (ℤ/q)^× × ℤ_p, sending u to (u mod q, log u / log γ) with γ = 1 + p, or 5 at p = 2 ([`TauCeti.arithmeticUnitsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitsDecomposition/Arithmetic.html#TauCeti.arithmeticUnitsEquiv)). Its coordinate is the unique continuous one with value 1 at γ. This is the chart §3.1 uses for analytic branches.
- **Continuity in the smoothing unit** — μ_u, ν_u and λ_u depend continuously on u ∈ ℤ_p^× on every continuous test ([`Units.continuous_padicSmoothedMeasure_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/Continuity.html#Units.continuous_padicSmoothedMeasure_apply)).

### Roadmap coverage

Layer 0 is partial. §§0.1–0.4 and §0.6 are done, the last including the exponential comparison, the Gauss-norm counterexample and the chart's change-of-generator law on weight space. §0.5 is untouched: neither `tateTrivial_dedekind_comparison` nor the GL₁ character normalization appears in the tree index. Layer 1 is partial. §§1.1, 1.4 and 1.5 are done. §1.2 is done except for compatibility with general bounded coefficient extensions. §1.3 lacks the coefficient-projector formula and the comparison with ColemanPowerSeries's λ_a. The numerators are ℤ_p-valued measures, but no separate norm-bound statement appears. §1.6 has the clearing equation for every unit, independence of the parameter, uniqueness, reflection, evaluation at nontrivial characters, vanishing at odd characters and interpolation. Its pseudomeasure is defined from λ_u directly, and the index shows neither a comparison with IntegralIwasawaTheory's object nor the plus-corner comparison at odd p. §1.7 is untouched. Layers 2 to 5 are untouched: no twisted smoothing measures, tame measures, p-adic L-functions, Morita Gamma or Eisenstein measures appear in the tree index.

## The frontier

- **Bounded congruences (§1.7)** — prove `clearingMoment_kummer` by evaluating λ_a, and `zeta_not_bounded_field_measure` using von Staudt–Clausen. The numerators and ζ_p's moments are in place.
- **Finishing §1.6** — the plus-corner comparison at odd p through the measure/completed-algebra equivalence, and the identification of this ζ_p with IntegralIwasawaTheory's Kubota–Leopoldt pseudomeasure.
- **Character moments of the smoothing measure (§2.2)** — the Fourier twisting identity and the twisted moments (χ(a)a^{k+1} − 1)L(χ, −k). This is the entry to Layer 2, and §1.4 and §1.6 now supply what it needs.
- **Closing §1.3** — the coefficient-projector formula and the comparison of λ_a with ColemanPowerSeries's inverse-weighted restriction, which does not appear in the tree index.
- **The Dedekind and GL₁ normalization (§0.5)** — `tateTrivial_dedekind_comparison` and the uniformizer and parity laws for GL₁ characters. It depends on AutomorphicLFunctionsAndLocalFactors Layer AL.1.
