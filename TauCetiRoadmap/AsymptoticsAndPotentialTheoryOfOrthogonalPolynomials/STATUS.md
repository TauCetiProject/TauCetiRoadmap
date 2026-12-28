<!--tauceti-status:v1 {"roadmap":"AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"descent, existence/uniqueness of equilibrium measures on compact K ⊆ ℂ, energy −log d(K), Fekete points, Frostman, circle and disc; only [0,1] segment case exists","state":"partial"},{"id":"Layer 2","remaining":"the Green function of 2.1: harmonicity off K and greenFunction − log|z| → −log d(K); Bernstein–Walsh on [−1, 1] is done","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Jacobi generating function (4.1), Darboux's formulas (4.2) and the largest-zero limits n θ_{n,k} → j_{α,k} (4.4)","state":"partial"}],"readme_sha":"b225ff5bf9c4ef0184c0dc1e41599bd174b383920e3d32124e0111b2f87b9f85","roadmap":"AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials

This file documents the status of the AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Mehler–Heine limits of Layer 4 and the Bernstein–Walsh inequality on `[−1, 1]` of Layer 2 are proved. Logarithmic energy and capacity exist in the tree, and the segment's equilibrium measure is identified on `[0, 1]`, but the general equilibrium theory of Layer 1 has not been built. Layer 3 has not begun.

### Named results

- **The Mehler–Heine limit for Laguerre polynomials**: `n^{−α} Lₙ^{(α)}(z/n) → ₀F̃₁(; α + 1; −z) = z^{−α/2} J_α(2√z)` locally uniformly on `ℂ`, for every complex `α`, which is more than the real `α` the roadmap asks for ([`Polynomial.tendstoLocallyUniformly_laguerre_mehlerHeine`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/MehlerHeine.html#Polynomial.tendstoLocallyUniformly_laguerre_mehlerHeine)).
- **The Mehler–Heine limit for Jacobi polynomials**: for real `α, β`, `n^{−α} Pₙ^{(α,β)}(cos(z/n)) → ₀F̃₁(; α + 1; −z²/4)` locally uniformly on `ℂ` ([`TauCeti.tendstoLocallyUniformly_jacobi_mehlerHeine`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/MehlerHeine.html#TauCeti.tendstoLocallyUniformly_jacobi_mehlerHeine)).
- **The Bernstein–Walsh inequality on the segment**: every complex polynomial satisfies `|p(z)| ≤ ‖p‖_{[−1,1]} |z + √(z − 1) √(z + 1)|^{deg p}` at every `z ∈ ℂ` ([`Polynomial.norm_eval_le_mul_norm_joukowski_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/BernsteinWalsh.html#Polynomial.norm_eval_le_mul_norm_joukowski_pow)).
- **The arcsine law as the equilibrium measure of an interval**: among probability measures carried by `[0, 1]`, the arcsine law is the only one that minimizes the logarithmic energy ([`logarithmicEnergy_eq_log_four_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Arcsine/Capacity.html#MeasureTheory.ProbabilityMeasure.logarithmicEnergy_eq_log_four_iff)), and `[a, b]` has capacity `(b − a)/4` ([`TauCeti.logarithmicCapacity_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Arcsine/Capacity.html#TauCeti.logarithmicCapacity_Icc)). This is the segment case of 1.4 in a real-line form, not yet the roadmap's `isEquilibriumMeasure_arcsine` on `ℂ`.

### Notable definitions and infrastructure

- **Tannery's theorem for entire power series**: termwise convergence plus a domination summable against every `Rᵏ` gives locally uniform convergence of the series. This is the dominated-convergence step behind both Mehler–Heine limits ([`TauCeti.tendstoLocallyUniformly_tsum_mul_pow_of_dominated`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Group/Tannery.html#TauCeti.tendstoLocallyUniformly_tsum_mul_pow_of_dominated)).
- **Logarithmic capacity**: the supremum of `exp(−I(μ))` over probability measures on compact subsets, together with logarithmic energy on metric spaces ([`TauCeti.logarithmicCapacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogarithmicPotential/Capacity.html#TauCeti.logarithmicCapacity)). It is defined through energy, not through the transfinite diameter, so the identity "minimal energy = `−log d(K)`" of 1.2 is not available from it.
- **Darboux's method** for circle Laurent coefficients is in the tree ([`TauCeti.tendsto_zpow_smul_circleLaurentCoeff_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Laurent/Darboux.html#TauCeti.tendsto_zpow_smul_circleLaurentCoeff_sub)). It is the tool that 4.2 consumes.

### Roadmap coverage

Layers 1, 2 and 4 are partial, and Layer 3 is untouched.

- **Layer 1:** the general compact-set theory is absent. The index has no descent principle, no existence or uniqueness of equilibrium measures on compact subsets of `ℂ`, no Fekete-point convergence, no Frostman theorem and no circle or disc case. Only the segment case is present, on `[0, 1]`.
- **Layer 2:** done except the Green function of 2.1, whose harmonicity and behaviour at infinity are not in the index.
- **Layer 4:** done for 4.3. The Jacobi generating function (4.1), Darboux's formulas (4.2) and the largest-zero limits (4.4) are not in the index.
- **Layer 3:** the minimal-carrier capacity, the `n`th-root bounds, regularity, Erdős–Turán and the zero distribution of 3.3 have nothing in the index.

## The frontier

- **The Jacobi generating function (4.1).** Not in the index. The suggested route checks the closed form's coefficients against the three-term recurrence. It is the only input 4.2 lacks.
- **The largest Jacobi zeros (4.4).** The Jacobi limit of 4.3 is proved, and so is the fact that the zeros are real, simple and in `(−1, 1)` ([`Polynomial.roots_jacobi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Zeros.html#Polynomial.roots_jacobi)). What remains is the Hurwitz-type counting argument. Its blocker is the enumeration of Bessel zeros `Real.besselJZero`, which the index does not contain.
- **Darboux's formulas (4.2).** Darboux's method is available. Both the inside and outside formulas wait on 4.1.
- **Equilibrium measures on compact sets (1.1–1.3).** The next steps are descent, existence, uniqueness, Frostman and the circle. Linking the existing energy-based capacity to the transfinite diameter of ClassicalArithmeticCompletion also remains; the index has no transfinite diameter.
- **The Green function and Layer 3.** Both wait on Layer 1. Once 1.2 and 1.4 hold on `ℂ`, the zero distribution of 3.3 needs only the Green function, since Bernstein–Walsh is already proved.
