<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVI","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"p-adic local masses; F_p solubility and Hensel; class number one for PGL2 and m = prod m_p; curve and orbit counts; the mean two-Selmer theorem and all later sections","state":"partial"}],"readme_sha":"8fcce84a24dc88c05e913688725193c12a0df6187983506797f504b517b285c3","roadmap":"ArithmeticStatisticsPartVI","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ArithmeticStatisticsPartVI

This file documents the status of the ArithmeticStatisticsPartVI roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, the roadmap's only layer, is partial. The local inputs to the two-Selmer calculation are mostly in place. These are the orbit weights, the doubling index at every place, real solubility of binary quartics, and now the archimedean masses with their factor 1/2. The p-adic masses, the global weight product, the curve and orbit counts and every main theorem have not landed. These include the mean two-Selmer theorem, the rank bounds and the hyperelliptic applications.

### Named results

- **The archimedean Selmer mass is half the archimedean mass**: integrating #(E(ℝ)/2E(ℝ))/#E(ℝ)[2] over a region of invariant pairs gives exactly half its Lebesgue measure, because the ratio is 1/2 off the null curve 4I³ = J². It cancels the factor 2 at p = 2 ([`archimedeanSelmerMass_eq_archimedeanMass_div_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/ArchimedeanMass.html#TauCeti.EllipticFamily.archimedeanSelmerMass_eq_archimedeanMass_div_two)).
- **The archimedean masses of the sign conditions**: the pairs of height below X have measure (8/5)X^{5/6} when Δ > 0, (32/5)X^{5/6} when Δ < 0, and 8X^{5/6} in all ([`archimedeanMass_setOf_disc_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/ArchimedeanMass.html#TauCeti.EllipticFamily.archimedeanMass_setOf_disc_ne_zero)).
- **The local Kummer index over ℚ_p**: for an elliptic curve over ℚ_p and n ≠ 0, E(ℚ_p)/nE(ℚ_p) has #E(ℚ_p)[n]·p^{v_p(n)} elements, so the factor is 2 at p = 2 and 1 at odd p ([`index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/LocalField.html#WeierstrassCurve.index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity)).
- **The real doubling quotient counts the components**: E(ℝ)/2E(ℝ) has two elements when Δ > 0 and one when Δ < 0, while E(ℝ)[2] has twice as many ([`index_range_nsmul_two_eq_realComponentCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Real.html#WeierstrassCurve.index_range_nsmul_two_eq_realComponentCount)).
- **Nonintegral local translates force a square discriminant**: an integral translate of a nonsingular integral quartic by the double coset of diag(1, πᵏ) needs π^{2k} | Δ. So the local weight m_p is finite, and it equals 1 when p² ∤ Δ ([`pow_mul_two_dvd_disc_of_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/LocalTranslates.html#TauCeti.BinaryQuartic.pow_mul_two_dvd_disc_of_mem_doubleCoset)).

### Notable definitions and infrastructure

- **The orbit weight** w_{Γ,Y}(v) ([`Subgroup.orbitWeight`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Weight.html#Subgroup.orbitWeight)). One definition gives both the global weight m and the local weights m_p.
- **Solubility of binary quartics** ([`IsSoluble`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Soluble.html#TauCeti.BinaryQuartic.IsSoluble)), invariant under the twisted PGL₂ action. A real form is soluble exactly when it is [not negative definite](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Soluble.html#TauCeti.BinaryQuartic.isSoluble_real_iff), and an integral form is [locally soluble](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/LocallySoluble.html#TauCeti.BinaryQuartic.isEverywhereLocallySoluble_intCast_iff) exactly when it is soluble over ℝ and every ℚ_p.
- **Averages and upper averages over a height-ordered family** ([`HasAverage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Average.html#TauCeti.ArithmeticFamily.HasAverage)), the language of every mean and rank bound.

### Roadmap coverage

Layer 4 is partial. **§4.1**: the orbit weight, its stabilizer-sum form and height averages are done. The archimedean masses M_∞(F; X) and M_∞(V, F; X) are done, including the three sign values, though stated for scaling-stable subsets of ℝ² rather than a family's sign set. The index has no p-adic mass M_p(V, F) and no sets S(F), S_p(F), S_∞(F). **§4.2**: the Cartan decomposition and the local-translate bound are done. Class number one for PGL₂ over ℚ and m = ∏ m_p are not found. **§4.3**: the count q²(q + 1)(q − 1)² of nonsingular quartics over 𝔽_q is done. Solubility over 𝔽_p and the Hensel step are not found. **§4.4**: the real solubility criterion is done, but local constancy is not found. **§4.6**: the ℤ_p index lemma, the local two-descent index, the real doubling count and the archimedean mass ratio are done. The p-adic mass ratios and the comparison of real quartic stabilizers with E(ℝ)[2] remain. **§4.11**: only the O(X^{1/2}) count of curves with rational two-torsion has landed. **Everything else**, §4.5, §4.7–4.10 (including the mean two-Selmer theorem) and §4.12 onward, shows nothing in the index.

## The frontier

- **The p-adic Selmer mass ratios**: define M_p(V, F) against Haar measure on ℤ_p² and integrate the local Kummer index, giving M_p(V, F) = M_p(F) at odd p and M_2(V, F) = 2M_2(F). The archimedean half is done.
- **Solubility over 𝔽_p and ℚ_p**: the predicate is now in place. What remains is that nonsingular forms over 𝔽_p (p odd) are soluble, and that a Hensel lift gives ℚ_p-solubility whenever p² ∤ Δ.
- **The global weight is the product of the local weights**: the local half of m(f) = ∏_p m_p(f) is done. The global half needs class number one for PGL₂ over ℚ, from AdelicAlgebraicGroups.
- **The locally soluble sets of a family**: S(F), S_p(F) and S_∞(F), with the real stabilizers identified with E(ℝ)[2], so that the masses above attach to a family.
- **The average size of the two-Selmer group is three**: the summit of the elliptic half. It needs everything above, plus Part III's integral orbit counts, the p-adic change of measure of §4.5, and the count of curves in a large family. That count also gives density zero for rational two-torsion.
