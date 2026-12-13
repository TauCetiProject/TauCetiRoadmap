<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVI","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"quartic solubility; local masses and mass ratios; class number one for PGL2 and m = prod m_p; curve and orbit counts; the mean two-Selmer theorem and all later sections","state":"partial"}],"readme_sha":"8fcce84a24dc88c05e913688725193c12a0df6187983506797f504b517b285c3","roadmap":"ArithmeticStatisticsPartVI","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: ArithmeticStatisticsPartVI

This file documents the status of the ArithmeticStatisticsPartVI roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, the roadmap's only layer, is partial. The local groundwork for the two-Selmer calculation is in place: orbit weights, local weights of binary quartics, the doubling index of an elliptic curve at every place, a finite-field count of quartics, and averages over height-ordered families. None of the main theorems has landed. These are the mean two-Selmer theorem, the rank bounds, the higher Selmer means, and the hyperelliptic and plane-cubic applications.

### Named results

- **The local Kummer index over ℚ_p**: for an elliptic curve over ℚ_p and n ≠ 0, E(ℚ_p)/nE(ℚ_p) has #E(ℚ_p)[n]·p^{v_p(n)} elements. For n = 2 this is the factor 2 at the prime 2 in the local Selmer masses ([`index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/LocalField.html#WeierstrassCurve.index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity)).
- **The real doubling quotient counts the components**: over ℝ, E(ℝ)/2E(ℝ) has two elements when Δ > 0 and one when Δ < 0, while [E(ℝ)[2] has twice as many](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/RealPeriod/ComponentCount.html#WeierstrassCurve.natCard_torsionBy_two_eq_two_mul_realComponentCount). So the archimedean Selmer ratio is 1/2, and it cancels the factor 2 at p = 2 ([`index_range_nsmul_two_eq_realComponentCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Real.html#WeierstrassCurve.index_range_nsmul_two_eq_realComponentCount); for general n, [`mul_index_range_nsmul_eq_natCard_torsionBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Real.html#WeierstrassCurve.mul_index_range_nsmul_eq_natCard_torsionBy)).
- **Nonintegral local translates force a square discriminant**: suppose a nonsingular integral quartic is moved to an integral quartic by an element of the Cartan double coset of diag(1, πᵏ). Then π^{2k} divides its discriminant. So the local weight m_p is finite, and it equals 1 when p² ∤ Δ ([`pow_mul_two_dvd_disc_of_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/LocalTranslates.html#TauCeti.BinaryQuartic.pow_mul_two_dvd_disc_of_mem_doubleCoset)).
- **The count of nonsingular binary quartics over a finite field**: exactly q²(q + 1)(q − 1)² binary quartic forms over 𝔽_q have nonzero discriminant ([`ncard_setOf_disc_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/FiniteField.html#TauCeti.BinaryQuartic.ncard_setOf_disc_ne_zero)).
- **Rational two-torsion is rare**: at most 15√X integer pairs (A, B) with max(4|A|³, 27B²) < X give a curve with a rational point of order two ([`ncard_shortCurve_torsionBy_two_ne_bot_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/RationalTwoTorsion.html#TauCeti.ncard_shortCurve_torsionBy_two_ne_bot_le)).

### Notable definitions and infrastructure

- **The orbit weight** w_{Γ,Y}(v) ([`Subgroup.orbitWeight`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Weight.html#Subgroup.orbitWeight)), with its binary-quartic specialization ([`integralOrbitWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/OrbitWeight.html#TauCeti.BinaryQuartic.integralOrbitWeight)). A single definition gives both the global weight m and the local weights m_p, and the weight is proved to be a [sum of stabilizer indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Weight.html#Subgroup.orbitWeight_eq_finsum_relIndex).
- **Averages and upper averages over a height-ordered family** ([`HasAverage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Average.html#TauCeti.ArithmeticFamily.HasAverage), [`upperAverage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Average.html#TauCeti.ArithmeticFamily.upperAverage)). Every mean and rank bound in the layer will be stated in this language.
- **The Cartan decomposition over a discrete valuation ring**, with uniqueness for GLₙ ([`existsUnique_monotone_mem_doubleCoset_diagGL_zpow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Cartan/DiscreteValuationRing.html#TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow)). The local-translate bound rests on it.

### Roadmap coverage

Layer 4 is partial.

- **§4.1:** the rational orbit weight, its stabilizer-sum form and the height average are done. The tree index has no locally soluble sets S(F), S_p(F), S_∞(F) and no local masses M_p(V, F).
- **§4.2:** the Cartan decomposition and the local-translate bound are done. Class number one for PGL₂ over ℚ and the product m = ∏ m_p are not found.
- **§4.3:** the count of nonsingular quartics over 𝔽_q is done. The index has no solubility predicate for binary quartics, so solubility over 𝔽_p and the Hensel step are open.
- **§4.6:** the abstract ℤ_p index lemma, the local two-descent index and the real doubling count are done. Two parts remain: the comparison of real quartic stabilizers with E(ℝ)[2], and the local mass ratios.
- **§4.11:** only the O(X^{1/2}) count of curves with rational two-torsion has landed.
- **Everything else:** the index shows nothing for §4.4–4.5, §4.7–4.10 (including the mean two-Selmer theorem) or §4.12–4.28.

## The frontier

- **The local Selmer mass ratios**: the integrands are now known at every place (1 at odd p, 2 at p = 2, 1/2 at ℝ). What remains is to define M_p(V, F) and M_∞(V, F; X) and integrate, which gives M_2(V, F) = 2M_2(F) and M_∞(V, F; X) = M_∞(F; X)/2. Separately, the real quartic stabilizers still need to be identified with E(ℝ)[2].
- **Solubility of binary quartics**: define K-solubility of z² = f(x, y), prove that nonsingular forms over 𝔽_p (p odd) are soluble, and lift by Hensel's lemma to ℚ_p-solubility whenever p² ∤ Δ. The finite-field count needed for this is in place.
- **The global weight is the product of the local weights**: m(f) = ∏_p m_p(f). The local half is done. The global half needs class number one for PGL₂ over ℚ, which the README takes from AdelicAlgebraicGroups.
- **Rational two-torsion has density zero**: the O(X^{1/2}) count is proved. To finish, divide by N(F; X) ≫ X^{5/6}, which needs the count of curves in a large family (§4.8).
- **The average size of the two-Selmer group is three**: the summit of the elliptic half. It needs everything above, together with Part III's integral orbit counts and the p-adic change of measure of §4.5.
