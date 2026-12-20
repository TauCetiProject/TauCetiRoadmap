<!--tauceti-status:v1 {"roadmap":"SphericalCodesAndKissingNumbers","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the equality case 2.2 (IsSphericalCode.eval_eq_zero_of_card_eq); its zonal-vanishing step is already proved","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"inner-product values and counts for codes of 240 points in R^8 and 196560 in R^24, from 2.2","state":"untouched"}],"readme_sha":"5d9be04685166ac45367e41e3677ae15d5bfd8088b85f2da2d9a41624466e782","roadmap":"SphericalCodesAndKissingNumbers","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: SphericalCodesAndKissingNumbers

This file documents the status of the SphericalCodesAndKissingNumbers roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached: the kissing numbers of `ℝ²`, `ℝ⁸` and `ℝ²⁴` are proved, through the linear programming bound, on top of a finished Layer 1. What remains is the equality case of the bound, whose key step is already proved, and the inner-product rigidity of the optimal codes in Layer 4, which has not begun.

### Named results

- **The Delsarte–Goethals–Seidel linear programming bound**: a spherical code with inner-product bound `s` has at most `h(1)/c₀` points when `h` has nonnegative zonal coefficients, `c₀ > 0`, and `h ≤ 0` on `[−1, s]` ([`card_le_eval_one_div`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/LinearProgramming.html#TauCeti.IsSphericalCode.card_le_eval_one_div)).
- **The kissing numbers of `ℝ⁸` and `ℝ²⁴`**: configurations of `240` and `196560` touching unit balls exist, and none is larger. This is the theorem of Levenshtein and of Odlyzko and Sloane ([`isGreatest_card_kissingConfiguration_eight`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/KissingNumbers.html#TauCeti.isGreatest_card_kissingConfiguration_eight), [`isGreatest_card_kissingConfiguration_twentyFour`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/KissingNumbers.html#TauCeti.isGreatest_card_kissingConfiguration_twentyFour)).
- **The kissing number of the plane is 6**: the regular hexagon of circumradius `2` attains it, and no configuration is larger ([`isGreatest_card_kissingConfiguration_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Plane.html#TauCeti.isGreatest_card_kissingConfiguration_two)).
- **Positivity of zonal double sums**: for any finite set of unit vectors, the sum of a normalised zonal polynomial over all ordered pairs is nonnegative in every degree. This is the positivity behind the bound, proved through the Fischer pairing rather than through integrals over the sphere ([`sum_sum_zonalPolynomial_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Fischer.html#TauCeti.sum_sum_zonalPolynomial_nonneg)).
- **The minimal vectors of a lattice form a spherical code**: in a positive definite integral lattice of rank `n`, the minimal vectors, scaled to unit length in `ℝⁿ`, form a code with bound `1/2` whose size is the lattice kissing number ([`exists_isSphericalCode_card_eq_kissingNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/MinimalVectors.html#TauCeti.IntegralLattice.exists_isSphericalCode_card_eq_kissingNumber)).

### Notable definitions and infrastructure

- **Spherical codes and kissing configurations** ([`IsSphericalCode`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsSphericalCode), [`IsKissingConfiguration`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsKissingConfiguration)). They are linked by [the halving correspondence](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.exists_isKissingConfiguration_card_iff), under which a kissing configuration of a given size exists exactly when a code with bound `1/2` of that size does. This turns every kissing-number bound into a code bound.
- **Zonal harmonics under the Fischer pairing** ([`fischerRe_zonalHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Fischer.html#TauCeti.fischerRe_zonalHarmonic)): on the harmonic polynomials of degree `k`, pairing with a zonal harmonic is evaluation at its axis, up to a positive factor. This turns a zonal double sum into the squared norm of a sum of zonal harmonics, and it gives both the positivity used by the bound and the vanishing needed for its equality case.
- **Explicit zonal expansions** for the polynomials of dimensions `8` and `24` ([`zonalCoeffTwentyFour`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/KissingNumbers.html#TauCeti.zonalCoeffTwentyFour)). Each comes with its expansion identity and the positivity of its coefficients, which Layer 4 needs again.

### Roadmap coverage

Layer 1 (codes, kissing configurations, minimal vectors) and Layer 3 (all three kissing numbers) are done. Layer 2 is partial. Milestone 2.1, the bound itself, is proved. Milestone 2.2, the equality case, is not stated. Its second clause rests on [the vanishing lemma](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Fischer.html#TauCeti.sum_zonalPolynomial_eq_zero_of_sum_sum_eq_zero) (a zero double zonal sum forces the zonal sum at every unit axis to vanish), which is now proved. Layer 4 is untouched: no inner-product values or counts for codes of `240` or `196560` points are in the tree.

## The frontier

- **The equality case (2.2).** If a code has exactly `h(1)/c₀` points, show that `h(⟨x, y⟩) = 0` for distinct points and that the zonal sums vanish for every `k` with `c_k > 0`. The decomposition of the double sum ([`sum_sum_eval_eq_of_zonalPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Fischer.html#TauCeti.sum_sum_eval_eq_of_zonalPolynomial)) and the vanishing lemma are both proved. What remains is to make the inequality chain of 2.1 an equality and to read off each clause.
- **Codes of 240 points in `ℝ⁸` (4.1).** Show that the inner products are `−1, −1/2, 0, 1/2`, with counts `1, 56, 126, 56` from every point. This needs 2.2 and the `4 × 4` linear system printed in the README. The zonal expansion of the polynomial is already proved ([`sum_zonalCoeffEight_mul_eval_zonalPolynomial`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/KissingNumbers.html#TauCeti.sum_zonalCoeffEight_mul_eval_zonalPolynomial)).
- **Codes of 196560 points in `ℝ²⁴` (4.2).** The same argument applies, with six inner-product values and the `6 × 6` system of the README. It is blocked only by 2.2.
