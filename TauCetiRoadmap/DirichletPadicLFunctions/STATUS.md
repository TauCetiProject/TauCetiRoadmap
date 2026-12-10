<!--tauceti-status:v1 {"roadmap":"DirichletPadicLFunctions","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 Dedekind/GL1 normalization; §0.6 decomposition for finite extensions and C_p, equivariance, norm-trace law, exp comparison, angular coordinate","state":"partial"},{"id":"Layer 1","remaining":"§1.3 named rho_a/nu_a and comparison with intrinsic numerator; §§1.4-1.7: p-adic unit smoothing, residue masses, removing the parameter, congruences","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7661be35d9847c7c5d9b7d9043f54ba65cebfc32c47435eea373a6c07d3ceb62","roadmap":"DirichletPadicLFunctions","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: DirichletPadicLFunctions

This file documents the status of the DirichletPadicLFunctions roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's complex side is finished: the Mellin continuation, the Bernoulli and smoothed kernels and the algebraic special value −B_{k,χ}/k are all proved. The Iwasawa logarithm is proved in the abstract and over ℚ_p, and §0.5 has not begun. In Layer 1 the smoothing measure's moments are done, and so are most of the unit restriction and its moments. Smoothing by p-adic units, the zeta pseudomeasure and everything from Layer 2 on have not begun.

### Named results

- **Dirichlet L-values at the nonpositive integers** — for every Dirichlet character χ and k ≥ 1, L(χ, 1 − k) = −B_{k,χ}/k ([`DirichletCharacter.LFunction_one_sub_natCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.LFunction_one_sub_natCast)).
- **The smoothed Mellin continuation** — for a > 0, the normalized Mellin transform of the smoothed kernel h_a is entire. It equals (1 − a^{1−s})ζ(s) for s ≠ 1 and log a at s = 1, so the smoothing cancels the pole of ζ ([`TauCeti.smoothedMellinKernel_normalizedMellin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/SmoothedMellinKernel.html#TauCeti.smoothedMellinKernel_normalizedMellin)). It rests on the general [normalized Mellin continuation](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/NormalizedContinuation.html#TauCeti.exists_normalizedMellinContinuation).
- **Existence and uniqueness of the Iwasawa logarithm** — a complete normed field over ℚ_p with the Iwasawa decomposition has exactly one logarithm that vanishes at p, is additive on nonzero products and agrees with log(1 + z) on the open disc ([`TauCeti.existsUnique_isIwasawaLog`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.existsUnique_isIwasawaLog)). The decomposition is proved only [for ℚ_p](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.hasIwasawaDecomposition_padic).
- **Moments of the smoothed Bernoulli measure** — a ℤ_p-valued measure whose Amice transform A satisfies T f_a A = f_a − a has kth moment (1 − a^{k+1})B_{k+1}/(k + 1) ([`AbstractMeasure.ordinaryMoment_eq_smoothingMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/SmoothingMoments.html#AbstractMeasure.ordinaryMoment_eq_smoothingMoment)). This is the roadmap's `smoothedMeasure_moment` under another name.
- **Moments on the units** — for the same measure, the restriction to ℤ_p^× has kth moment (1 − p^k)(1 − a^{k+1})B_{k+1}/(k + 1), the Euler factor at p appearing ([`AbstractMeasure.ordinaryMoment_unitRestriction_eq_one_sub_pow_mul_smoothingMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/UnitRestriction.html#AbstractMeasure.ordinaryMoment_unitRestriction_eq_one_sub_pow_mul_smoothingMoment)). The x⁻¹-weighted numerator has the [same value at x^{k+1}](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Smoothing/UnitRestriction.html#AbstractMeasure.ordinaryMoment_inverseWeight_eq_one_sub_pow_mul_smoothingMoment), which is the roadmap's λ_a moment formula after reindexing.

### Notable definitions and infrastructure

- **The algebraic Dirichlet value** −B_{k,χ}/k for a character with values in any ℚ-algebra ([`DirichletCharacter.algebraicDirichletValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.html#DirichletCharacter.algebraicDirichletValue)). It carries the Euler factors for imprimitive characters and commutes with coefficient maps, so complex and p-adic values can be compared through one number field.
- **The Iwasawa logarithm predicate** ([`TauCeti.IsIwasawaLog`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/IwasawaLog.html#TauCeti.IsIwasawaLog)), with the power, inverse and product laws and the branch comparison. Any field shown to have the decomposition gets the whole theory at once.
- **Translation and ψ on Amice transforms** — translating a measure by b multiplies its transform by (1 + T)^b ([`AbstractMeasure.amiceTransform_map_addRight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Translation.html#AbstractMeasure.amiceTransform_map_addRight)), and ψ is semilinear for such factors. This is the input for the §1.5 residue recurrence.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.4 are done. §0.5, the Dedekind and GL₁ normalization, is untouched. §0.6 has the abstract logarithm, its laws and the ℚ_p case. It lacks the decomposition for finite extensions and ℂ_p, equivariance, the norm–trace law, the exponential comparison and the angular coordinate. Layer 1 is partial. §1.1 is done. §1.2 is done except compatibility with general bounded coefficient extensions. §1.3 has ψμ_a = μ_a, ρ_a = μ_a − φμ_a, ψρ_a = 0, zero mass and both moment formulas, all stated for any measure satisfying the Amice equation. It lacks named definitions of ρ_a and ν_a, the comparison with the intrinsic numerator λ_a, the norm bound and the coefficient-projector formula. §§1.4–1.7 are untouched. Layers 2 to 5 are untouched.

## The frontier

- **Closing §1.3** — define `unitSmoothedMeasure` and `smoothedNumerator` on the actual μ_a, and prove that extending ColemanPowerSeries's λ_a by zero gives ν_a on every continuous test. The moment formulas are already in place.
- **Smoothing by every p-adic unit (§1.4)** — extend F_a and μ_a from natural a to every u ∈ ℤ_p^×, with continuity in u and the cocycles, including the cross-relation (δ_v − 1)λ_u = (δ_u − 1)λ_v that §1.6 needs to remove the parameter.
- **Finite residue masses (§1.5)** — compute the finite projections of μ_a and the carry recurrence. The translation formula now supplies the measure-side input.
- **The Iwasawa decomposition beyond ℚ_p (§0.6)** — prove it for finite extensions and for ℂ_p, giving the logarithm there. Equivariance, the norm–trace law and the exponential comparison follow, and Layers 3–5 depend on them.
- **Character moments of the smoothing measure (§2.2)** — the Fourier twisting identity and ∫_U χ(x)x^k dλ_a = (χ(a)a^k − 1)L(χ, 1 − k). It needs the §1.3 numerator packaged as an actual measure.
