<!--tauceti-status:v1 {"roadmap":"BooleanFunctionAnalysis","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the hypercontractive inequality on the cube (4.2), then the moment, small-set and level inequalities (4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"damped weight above a coordinate (5.1), KKL in both forms (5.2, 5.3) and the junta theorem (5.4); all wait on 4.4","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"2085d49ddac2cf62f93a5ac06e1d25b663e027770c258fd05e906e18aa3de640","roadmap":"BooleanFunctionAnalysis","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: BooleanFunctionAnalysis

This file documents the status of the BooleanFunctionAnalysis roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done. Those four are the Walsh expansion, influences with the Poincaré and edge-isoperimetric inequalities, the noise operator, and the layer on linearity testing, Kalai's formula and Arrow's theorem. Hypercontractivity is partial: only the one-dimensional two-point inequality is in place. The theorem of Kahn, Kalai and Linial and the junta theorem have not begun.

### Named results

- **Arrow's theorem** ([`exists_eq_walsh_singleton_of_forall_naeProfiles`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.exists_eq_walsh_singleton_of_forall_naeProfiles)) — Take three candidates and a single sign-valued rule that decides every pairwise contest. If that rule never produces an irrational outcome, it is a coordinate function or the negative of one. The [converse](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.forall_naeProfiles_iff_exists_eq_walsh_singleton) is also proved. The form with three different rules is out of scope.
- **Kalai's formula** ([`card_filter_naeProfiles_div`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.card_filter_naeProfiles_div)) — the probability of an irrational outcome is 3/4 − (3/4) times the noise stability at −1/3. A [bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Arrow.html#TauCeti.card_filter_naeProfiles_div_le) through the weight on singletons comes with it.
- **The Poincaré inequality on the Boolean cube** ([`variance_le_totalInfluence`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.variance_le_totalInfluence)) — variance is at most total influence. [Equality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.variance_eq_totalInfluence_iff) holds exactly in degree at most one. For sign-valued functions, [equality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Influence.html#TauCeti.variance_eq_totalInfluence_iff_of_sign) holds exactly for the constant signs and the signed coordinate functions.
- **The edge-isoperimetric inequality** ([`two_mul_dens_mul_logb_inv_le_totalInfluence`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/EdgeIsoperimetric.html#TauCeti.two_mul_dens_mul_logb_inv_le_totalInfluence)) — a sign-valued function equal to −1 on a fraction α of the cube has total influence at least 2α log₂(1/α).
- **Bonami's two-point inequality** ([`twoPointNorm_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/TwoPoint.html#TauCeti.twoPointNorm_mul_le)) — the noise operator is hypercontractive in dimension one. For 1 < q, p ≤ q and ρ²(q − 1) ≤ p − 1, the Lᵠ norm of a + ρbx is at most the Lᵖ norm of a + bx. This is the base case of the hypercontractive inequality on the whole cube.

### Notable definitions and infrastructure

- **Walsh characters and coefficients** ([`walsh`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Walsh.html#TauCeti.walsh), [`walshCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Walsh.html#TauCeti.walshCoeff)). These come with the [expansion](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Walsh.html#TauCeti.sum_walsh_smul_walshCoeff), Plancherel's identity and the normalized [convolution](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Convolution.html#TauCeti.cubeConvolution). Every spectral formula in the roadmap is a weighted sum of squared coefficients built on them.
- **The noise operator and noise stability** ([`noise`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Noise/Basic.html#TauCeti.noise), [`noiseStability`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Noise/Stability.html#TauCeti.noiseStability)). Both are defined for every real ρ. The operator multiplies the coefficient at S by ρ^|S|. Kalai's formula consumes stability at a negative parameter, and hypercontractivity will consume the operator.
- **The two-point norm** ([`twoPointNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/TwoPoint.html#TauCeti.twoPointNorm)). This is the Lᵖ norm of a + bx for a random sign x. It is [identified](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/TwoPoint.html#TauCeti.cubeNorm_add_mul_walsh_singleton) with the cube norm of a + b·walsh{i} in any dimension, and comes with [Hölder's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/TwoPoint.html#TauCeti.mul_add_mul_le_twoPointNorm_mul_twoPointNorm). These are the ingredients that the induction on dimension in 4.2 conditions on.

### Roadmap coverage

Layers 1, 2, 3 and 6 are done.

- **Layers 1 and 2** were finished this window: convolution (1.4) and the sign-valued Poincaré equality case (2.3) closed their last items.
- **Layer 6** is complete: the three-function identity, the exact acceptance probability and [BLR soundness](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/LinearityTest.html#TauCeti.exists_walsh_dens_ne_le) of the linearity test, Kalai's formula with the 6ⁿ count of profiles, and Arrow's theorem.
- **Layer 4** is partial. The two-point inequality (4.1) is proved. Searching the tree index found nothing for the hypercontractive inequality on the cube (4.2), the moment bounds for bounded degree (4.3), small-set noise sensitivity (4.4) or the level inequalities (4.5).
- **Layer 5** is untouched: no damped-weight bound, KKL theorem or junta theorem appears in the index.

## The frontier

- **The hypercontractive inequality (4.2)** — what remains is extending the two-point inequality to the whole cube. The route is the two-function form, induction on dimension by conditioning on one coordinate, and reduction from negative ρ by the translation identity already in Layer 3. The one-dimensional ingredients are all proved.
- **Moments of bounded-degree functions (4.3)** — the (q − 1)^(k/2) bound for q ≥ 2 and the exp((2/p − 1)k) reverse bound. Both wait on 4.2.
- **Small sets are noise sensitive, and the level inequalities (4.4, 4.5)** — stability at most (𝔼|f|)^(2/(1+ρ)) for functions with values in {−1, 0, 1}, then the level-k weight bound. Both are short consequences of 4.2.
- **The theorem of Kahn, Kalai and Linial (5.1–5.3)** — the damped weight above a coordinate, the edge-isoperimetric form, and then the (1/5)·Var·(ln n)/n bound. Everything here depends on 4.4.
- **Friedgut's junta theorem (5.4)** — the influential set, its cardinality bound and the 2ε approximation by a junta. It needs 5.1.
