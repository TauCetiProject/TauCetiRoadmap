<!--tauceti-status:v1 {"roadmap":"DirichletPadicLFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 Dedekind/GL1 normalization; §0.6 C_p decomposition, norm-trace law, exponential comparison, angular coordinate","state":"partial"},{"id":"Layer 1","remaining":"§1.3 named rho_a/nu_a and comparison with intrinsic numerator; §1.4 p-adic unit smoothing; §1.6 removing the parameter; §1.7 congruences","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ba7396ffa3656ff3d167f1929d07736ff65b34b2f6f101f74a70ca80968a2a4e","roadmap":"DirichletPadicLFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DirichletPadicLFunctions

This file documents the status of the DirichletPadicLFunctions roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's complex side is finished, and the Iwasawa logarithm now exists over ℚ_p and over every finite extension; §0.5 and the ℂ_p case have not begun. Layer 1 has the smoothing measure's moments, its unit restriction and its finite residue masses. Smoothing by arbitrary p-adic units, the zeta pseudomeasure and everything from Layer 2 on have not begun.

### Named results

- **Dirichlet L-values at the nonpositive integers** — for every Dirichlet character χ and k ≥ 1, L(χ, 1 − k) = −B_{k,χ}/k ([`DirichletCharacter.LFunction_one_sub_natCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.LFunction_one_sub_natCast)).
- **The smoothed Mellin continuation** — for a > 0 the normalized Mellin transform of the smoothed kernel h_a is entire, equal to (1 − a^{1−s})ζ(s) for s ≠ 1 and to log a at s = 1, so the smoothing cancels the pole of ζ ([`TauCeti.smoothedMellinKernel_normalizedMellin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/SmoothedMellinKernel.html#TauCeti.smoothedMellinKernel_normalizedMellin)).
- **Existence and uniqueness of the Iwasawa logarithm** — a complete normed field over ℚ_p with the Iwasawa decomposition has exactly one logarithm that vanishes at p, is additive on nonzero products and agrees with log(1 + z) on the open disc ([`TauCeti.existsUnique_isIwasawaLog`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.existsUnique_isIwasawaLog)). The decomposition is proved for ℚ_p and for [finite extensions with the spectral norm](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/IwasawaLog/Decomposition.html#TauCeti.hasIwasawaDecomposition_finitePadicExtension).
- **Moments of the smoothed Bernoulli measure** — a ℤ_p-valued measure whose Amice transform A satisfies T f_a A = f_a − a has kth moment (1 − a^{k+1})B_{k+1}/(k + 1) ([`AbstractMeasure.ordinaryMoment_eq_smoothingMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/Moments.html#AbstractMeasure.ordinaryMoment_eq_smoothingMoment)). Its restriction to the units has [kth moment (1 − p^k)(1 − a^{k+1})B_{k+1}/(k + 1)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/UnitRestriction.html#AbstractMeasure.ordinaryMoment_unitRestriction_eq_one_sub_pow_mul_smoothingMoment), with the Euler factor at p.
- **Residue masses of the smoothed Bernoulli measure** — for the same measure, the mass of the residue class r modulo p^m is (a − 1)/2 + (r − a·(a⁻¹r))/p^m in least residues ([`AbstractMeasure.finiteProjection_eq_smoothingResidueCandidate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/Residue.html#AbstractMeasure.finiteProjection_eq_smoothingResidueCandidate)). It is proved from the carry recurrence and a uniqueness lemma on ℤ/N.

### Notable definitions and infrastructure

- **The algebraic Dirichlet value** −B_{k,χ}/k for a character with values in any ℚ-algebra ([`DirichletCharacter.algebraicDirichletValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.html#DirichletCharacter.algebraicDirichletValue)). It carries the Euler factors for imprimitive characters and commutes with coefficient maps, so complex and p-adic values can be compared through one number field.
- **The Iwasawa logarithm predicate** ([`TauCeti.IsIwasawaLog`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.IsIwasawaLog)), with the power, inverse and product laws, the branch comparison and [compatibility with continuous field homomorphisms](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.IsIwasawaLog.map_of_continuous). Any field shown to have the decomposition gets the whole theory at once.
- **Translation on Amice transforms** — translating a measure by b multiplies its transform by (1 + T)^b ([`AbstractMeasure.amiceTransform_map_addRight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Translation.html#AbstractMeasure.amiceTransform_map_addRight)). This is what drove the §1.5 carry recurrence.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.4 are done, and §0.5, the Dedekind and GL₁ normalization, is untouched. §0.6 has the abstract logarithm and its laws, the decomposition over ℚ_p and over finite extensions, and equivariance under continuous field maps. It lacks the ℂ_p case, the norm–trace law, a stated comparison with the exponential and the arithmetic angular coordinate. Layer 1 is partial. §1.1 is done. §1.2 is done except compatibility with general bounded coefficient extensions. §1.3 has ψμ_a = μ_a, ρ_a = μ_a − φμ_a, ψρ_a = 0, zero mass and both moment formulas. It lacks named ρ_a and ν_a, the comparison with the intrinsic numerator λ_a, the norm bound and the coefficient-projector formula. §1.5 is done. Like §1.3, it is stated for any measure satisfying the Amice equation. §§1.4, 1.6 and 1.7 are untouched. Layers 2 to 5 are untouched.

## The frontier

- **Closing §1.3** — define `unitSmoothedMeasure` and `smoothedNumerator` on the actual μ_a, and prove that extending ColemanPowerSeries's λ_a by zero gives ν_a on every continuous test. The moment formulas are already in place.
- **Smoothing by every p-adic unit (§1.4)** — extend F_a and μ_a from natural a to every u ∈ ℤ_p^×, with continuity in u and the cocycles. These include the cross-relation (δ_v − 1)λ_u = (δ_u − 1)λ_v that §1.6 needs to remove the parameter.
- **The rest of §0.6** — the decomposition and logarithm on ℂ_p, the norm–trace law and the angular coordinate. Layers 3–5 consume these. The disc-level exponential and logarithm of a complete ultrametric ℚ_p-algebra are already in the tree, but no comparison with the Iwasawa logarithm is stated.
- **Removing the smoothing parameter (§1.6)** — show (δ_u − 1)ζ_p = λ_u for every unit u. This needs §1.4's cross-relation and the Kubota–Leopoldt pseudomeasure of IntegralIwasawaTheory, which does not appear in the tree index.
- **Character moments of the smoothing measure (§2.2)** — the Fourier twisting identity and ∫_U χ(x)x^k dλ_a = (χ(a)a^k − 1)L(χ, 1 − k). It needs the §1.3 numerator packaged as an actual measure.
