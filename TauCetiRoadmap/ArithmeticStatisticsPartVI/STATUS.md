<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVI","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"class number one for PGL2 and m = prod m_p; archimedean and local Selmer mass ratios; local masses; curve and orbit counts; the mean two-Selmer theorem and all later sections","state":"partial"}],"readme_sha":"bc6b3f0fd5fbf5501ee11d0514c09177804d1ce66f953f26733a9abedd181c0f","roadmap":"ArithmeticStatisticsPartVI","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArithmeticStatisticsPartVI

This file documents the status of the ArithmeticStatisticsPartVI roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, the roadmap's single layer, has begun. The groundwork for the two-Selmer calculation is in place: orbit weights, local weights of binary quartics, the local Kummer index over ℚ_p and averages over height-ordered families. None of the main theorems has landed. These are the mean two-Selmer theorem, the rank bounds, the higher Selmer means, and the hyperelliptic and plane-cubic applications.

### Named results

- **The local Kummer index over ℚ_p**: for an elliptic curve over ℚ_p and n ≠ 0, the quotient E(ℚ_p)/nE(ℚ_p) has #E(ℚ_p)[n]·p^{v_p(n)} elements. It comes from the same count for any abelian group containing ℤ_p with finite index. For n = 2 it gives the factor 2 at the prime 2 in the local Selmer masses ([`index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/LocalField.html#WeierstrassCurve.index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity)).
- **Rational two-torsion is rare**: at most 15√X integer pairs (A, B) with max(4|A|³, 27B²) < X give a curve with a rational point of order two. The family has about X^{5/6} members up to that height ([`ncard_shortCurve_torsionBy_two_ne_bot_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/RationalTwoTorsion.html#TauCeti.ncard_shortCurve_torsionBy_two_ne_bot_le)).
- **The orbit weight as a stabilizer sum**: the number of cosets Γg that move v into Y is a sum, over the Γ-orbits of G·v ∩ Y, of stabilizer indices. The weight therefore equals the orbit count exactly when Γ contains those stabilizers ([`orbitWeight_eq_finsum_relIndex`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Weight.html#Subgroup.orbitWeight_eq_finsum_relIndex)).
- **Nonintegral local translates force a square discriminant**: if a nonsingular integral quartic over a discrete valuation ring is moved to an integral quartic by an element of the Cartan double coset of diag(1, πᵏ), then π^{2k} divides its discriminant. So the local weight m_p is finite, and it is 1 when p² ∤ Δ ([`pow_mul_two_dvd_disc_of_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/LocalTranslates.html#TauCeti.BinaryQuartic.pow_mul_two_dvd_disc_of_mem_doubleCoset)).

### Notable definitions and infrastructure

- **The orbit weight** w_{Γ,Y}(v) ([`Subgroup.orbitWeight`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Weight.html#Subgroup.orbitWeight)) and its binary-quartic specialization ([`integralOrbitWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/OrbitWeight.html#TauCeti.BinaryQuartic.integralOrbitWeight)), taken relative to any coefficient map. One definition gives both the global weight m and the local weights m_p used to count Selmer elements as integral orbits.
- **Averages and upper averages over a height-ordered family** ([`HasAverage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Average.html#TauCeti.ArithmeticFamily.HasAverage), [`upperAverage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Average.html#TauCeti.ArithmeticFamily.upperAverage)). With linearity, monotonicity and rescaling invariance, they are the language for every mean and rank bound in the layer.
- **The Cartan decomposition over a discrete valuation ring**: existence and uniqueness for PGL₂, with each nontrivial double coset a union of q^{k−1}(q+1) right cosets. Uniqueness now also holds for GLₙ ([`existsUnique_monotone_mem_doubleCoset_diagGL_zpow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Cartan/DiscreteValuationRing.html#TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow)). This is the tool behind the local-translate bound.

### Roadmap coverage

Layer 4 is partial. In §4.1, the rational orbit weight, its stabilizer-sum form and the height average are done. The locally soluble sets S(F), S_p(F), S_∞(F) and the local masses M_p(V, F) are not evidenced. In §4.2, the Cartan decomposition of PGL₂ and the local-translate bound are done. Class number one for PGL₂ over ℚ and the product formula m = ∏ m_p are missing. In §4.6, the abstract ℤ_p index lemma and the local two-descent index are done. The archimedean ratio 1/2 and the local Selmer mass ratios are missing. In §4.11, only the O(X^{1/2}) count of curves with rational two-torsion has landed. No supporting declarations appear in the available material for §4.3–4.5, §4.7–4.10 (including the mean two-Selmer theorem) or §4.12–4.28 (height moments, higher Selmer means, and the hyperelliptic, parity, rank-one and plane-cubic sections).

## The frontier

- **The global weight is the product of the local weights**: m(f) = ∏_p m_p(f) for nonsingular integral quartics. The local half is done. This needs class number one for PGL₂ over ℚ, which the README takes from the GLₙ class-number-one statement of AdelicAlgebraicGroups.
- **The archimedean Selmer ratio and the local Selmer mass ratios**: #E(ℝ)/2E(ℝ) = #E(ℝ)[2]/2. With the local Kummer index, this gives M_p(V, F) = M_p(F) for odd p, M_2(V, F) = 2M_2(F) and M_∞(V, F) = M_∞(F)/2, which completes §4.6.
- **Rational two-torsion has density zero**: the O(X^{1/2}) count is proved. What remains is dividing by N(F; X) ≫ X^{5/6}, which requires the count of curves in a large family (§4.8).
- **Locally soluble sets and local masses**: the definitions of S(F), S_p(F) and M_p(V, F), with the solubility of nonsingular quartics over finite fields (§4.3). These feed the Selmer-count-as-orbit-count step.
- **The average size of the two-Selmer group is three**: the summit of the elliptic half. It needs everything above, together with the integral orbit counts of Part III and the p-adic change-of-measure formula of §4.5.
