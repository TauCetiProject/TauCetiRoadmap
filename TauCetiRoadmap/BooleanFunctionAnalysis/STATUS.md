<!--tauceti-status:v1 {"roadmap":"BooleanFunctionAnalysis","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"moments of bounded-degree functions (4.3), small-set noise sensitivity (4.4) and the level inequalities (4.5); 4.1 and 4.2 are proved","state":"partial"},{"id":"Layer 5","remaining":"damped weight above a coordinate (5.1), both forms of KKL (5.2, 5.3), and the ε weight bound and 2ε junta theorem of 5.4; all wait on 4.4","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"2085d49ddac2cf62f93a5ac06e1d25b663e027770c258fd05e906e18aa3de640","roadmap":"BooleanFunctionAnalysis","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: BooleanFunctionAnalysis

This file documents the status of the BooleanFunctionAnalysis roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: the Walsh expansion, influences, the noise operator, and linearity testing with Arrow's theorem. Hypercontractivity is partial, because the inequality is proved on the whole cube but its consequences (4.3–4.5) are not. Layer 5 is partial too. Preparatory steps toward the theorem of Kahn, Kalai and Linial and toward the junta theorem are in, but neither theorem is stated yet.

### Named results

- **The hypercontractive inequality** ([`cubeNorm_noise_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Hypercontractivity.html#TauCeti.cubeNorm_noise_le)) — for 1 ≤ p ≤ q with q > 1 and ρ²(q − 1) ≤ p − 1, the noise operator does not increase norms from Lᵖ to Lᵠ. Its [two-function form](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Hypercontractivity.html#TauCeti.expect_mul_noise_le_cubeNorm_mul_cubeNorm) and [Bonami's two-point inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/TwoPoint.html#TauCeti.twoPointNorm_mul_le), the base case, are proved too.
- **Arrow's theorem** ([`exists_eq_walsh_singleton_of_forall_naeProfiles`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.exists_eq_walsh_singleton_of_forall_naeProfiles)) — suppose one sign-valued rule decides all three pairwise contests among three candidates and never produces an irrational outcome. Then it is a coordinate function or the negative of one. The [converse](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.forall_naeProfiles_iff_exists_eq_walsh_singleton) also holds. The form with three different rules is out of scope.
- **Kalai's formula** ([`card_filter_naeProfiles_div`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.card_filter_naeProfiles_div)) — the probability of an irrational outcome is 3/4 − (3/4) times the noise stability at −1/3.
- **The Poincaré inequality on the cube** ([`variance_le_totalInfluence`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.variance_le_totalInfluence)) — variance is at most total influence. [Equality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.variance_eq_totalInfluence_iff) holds exactly in degree at most one.
- **The edge-isoperimetric inequality** ([`two_mul_dens_mul_logb_inv_le_totalInfluence`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/EdgeIsoperimetric.html#TauCeti.two_mul_dens_mul_logb_inv_le_totalInfluence)) — a sign-valued function equal to −1 on a fraction α of the cube has total influence at least 2α log₂(1/α).

### Notable definitions and infrastructure

- **Walsh characters and coefficients** ([`walsh`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Walsh.html#TauCeti.walsh), [`walshCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Walsh.html#TauCeti.walshCoeff)). With Plancherel's identity and convolution, they turn every spectral statement in the roadmap into a weighted sum of squared coefficients.
- **The noise operator and noise stability** ([`noise`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Noise/Basic.html#TauCeti.noise), [`noiseStability`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Noise/Stability.html#TauCeti.noiseStability)). The operator multiplies the coefficient at S by ρ^|S|. It drives Kalai's formula, hypercontractivity and the arguments for Layer 5.
- **The derivative in a coordinate direction** ([`cubeDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.cubeDeriv)). Its mean square is the influence, and its [noise stability](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Noise/Stability.html#TauCeti.noiseStability_cubeDeriv) is the damped weight above a coordinate that 5.1 bounds. The KKL and junta arguments go through it.

### Roadmap coverage

Layers 1, 2, 3 and 6 are done. Layer 6 also includes [soundness of the Blum–Luby–Rubinfeld test](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/LinearityTest.html#TauCeti.exists_walsh_dens_ne_le).

Layer 4 is done through 4.2. I searched the tree index for the moment bounds for bounded degree (4.3), small-set noise sensitivity (4.4) and the level inequalities (4.5), and found none of them.

Layer 5 is partial. Within 5.4, the [influential set](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Junta.html#TauCeti.influentialSet) has its [cardinality bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Junta.html#TauCeti.card_influentialSet_mul_sq_le). There is also an [approximation by a sign-valued junta](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Junta.html#TauCeti.exists_dependsOn_dens_ne_le_sum_sq_walshCoeff_add), with error bounded by the low-degree weight outside J plus I/(k + 1). For KKL, the [reduction to the stability of a derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/KahnKalaiLinial.html#TauCeti.exists_variance_mul_rpow_mul_influence_le) and the numerical lemma for the logarithmic form are proved. The index has nothing for the damped-weight bound (5.1), either form of KKL (5.2, 5.3), the ε bound on the weight outside the influential set, or the 2ε junta theorem.

## The frontier

- **Small sets are noise sensitive (4.4)** — the remaining step is to apply 4.2 with exponents 1 + ρ and 2 to a function with values in {−1, 0, 1}. The [norm of |f|ᵖ](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Norm.html#TauCeti.cubeNorm_abs_rpow) identity is in place for this. Every open item in Layer 5 waits on this result.
- **Damped weight above a coordinate (5.1)** — apply 4.4 to the derivative, which takes values in {−1, 0, 1} for sign-valued f. Its stability is already identified with the damped weight.
- **The theorem of Kahn, Kalai and Linial (5.2, 5.3)** — with 5.1, the existing reduction and numerical comparison should yield the edge-isoperimetric form and the (1/5)·Var·(ln n)/n bound. The assembly remains.
- **Friedgut's junta theorem (5.4)** — the remaining parts are the bound by ε on the weight at levels at most k outside the influential set, via [this comparison with derivative stabilities](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Junta.html#TauCeti.pow_mul_sum_sq_walshCoeff_le_sum_noiseStability_cubeDeriv) and 5.1, and then the 2ε approximation.
- **Moments of bounded degree and the level inequalities (4.3, 4.5)** — 4.3 needs 4.2 at p = 2 applied to a rescaled function, and 4.5 needs 4.4 with a choice of ρ.
