<!--tauceti-status:v1 {"roadmap":"HabiroNahmSeries","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence/uniqueness of the positive solution, coordinate fields and ring, Bloch classes (§1.4), regulators and Rogers extension (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0400e1d6bd4b4bbdb2598ab3d0632fba658a6731d5010e7b6a14016291adab5e","roadmap":"HabiroNahmSeries","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: HabiroNahmSeries

This file documents the status of the HabiroNahmSeries roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has started, and it is partial. The data and quadratic-exponent API of §1.1 is in place. So are the equations and discriminant of §1.2 and the clearing-polynomial algebraicity machinery of §1.3. The existence and uniqueness of the positive Nahm solution, the coordinate fields, Bloch classes and regulators are not. Nothing from Layers 2–7 has landed.

### Named results

- **Finiteness of nondegenerate coherent solutions.** Over a field, the coordinates of a solution of the coherent equations `1 − yᵢ^d = εᵢ ∏ yⱼ^Mᵢⱼ` with nonsingular cleared matrix `B_M` generate a finite extension. This is the algebraicity step of §1.3, still waiting for a positive solution to apply it to ([`finiteDimensional_adjoin_range_of_det_nahmClearedMatrix_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Clearing.html#TauCeti.finiteDimensional_adjoin_range_of_det_nahmClearedMatrix_ne_zero)).
- **Integrality at a nondegenerate zero.** A common zero of a square polynomial system over a field, at which the Jacobian determinant is a unit, has integral coordinates. This is the general bridge behind the previous result, proved by a Jacobian-open algebra route rather than through Kähler differentials ([`isIntegral_of_isUnit_aeval_jacobian`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.isIntegral_of_isUnit_aeval_jacobian)).
- **The cleared Jacobian determinant.** At a torus zero of the clearing polynomials, the Jacobian determinant is `(−1)^N (∏ clearing units)(∏ yᵢ⁻¹) det B_M`, with the sign made explicit ([`aeval_jacobian_nahmClearingPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Clearing.html#TauCeti.aeval_jacobian_nahmClearingPolynomial)).
- **Positivity of the Nahm Hessian.** For positive definite `A`, the matrix `H = A + diag(x/(1−x))` is positive definite on the unit cube and has positive determinant. This is the convexity input to uniqueness and to `B_d = dH` ([`posDef_nahmHessian`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/Equations.html#TauCeti.posDef_nahmHessian)).
- **Twice a denominator is a strong period.** If `dQ` is integer-valued on `ℤ^N`, then `Q` modulo `ℤ` depends only on `n` modulo `2d` ([`IsQuadraticDenominator.isQuadraticStrongPeriod_two_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Datum.html#TauCeti.IsQuadraticDenominator.isQuadraticStrongPeriod_two_mul)).

### Notable definitions and infrastructure

- **Analytic and formal Nahm data.** [`NahmDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Datum.html#TauCeti.NahmDatum) carries a positive definite `A` with `B` and `C`. [`FormalNahmDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Datum.html#TauCeti.FormalNahmDatum) carries only a symmetric integral matrix. Both support reindexing and block sums, and there is an injective passage from positive definite formal data to analytic data. Every later layer starts from one of these two carriers.
- **Nondegenerate signed solutions.** [`NondegenerateNahmSolution`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/Equations.html#TauCeti.NondegenerateNahmSolution) bundles a unit solution of the signed equations whose [Nahm discriminant](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/Equations.html#TauCeti.nahmDiscriminant) is a unit. It is functorial under ring maps and permutations. This is the object over which the Habiro membership of Layer 6 is to be stated.
- **Clearing polynomials.** [`nahmClearingPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Nahm/Clearing.html#TauCeti.nahmClearingPolynomial) encodes the coherent equations on the torus, commutes with change of coefficients and is compatible with multiplying the denominator. It is what turns rational-exponent equations into polynomial algebra.

### Roadmap coverage

Layer 1 is partial. In §1.1 the data, quadratic exponent, denominators and strong periods are in place with permutation and block-sum compatibility. A second, separately namespaced denominator predicate also exists (TauCeti#52747). §1.2 has the unsigned and signed equations, the discriminant, its positivity on the open cube, nondegenerate solutions and Hessian positivity. It lacks `existsUnique_nahmEq`, the localised coordinate ring, and the comparison of `δ` with the Laurent Jacobian. §1.3 has the clearing polynomials, the cleared Jacobian and finiteness for nondegenerate coherent solutions. It lacks the positive root lift and the fields `nahmField` and `coherentNahmField`. §§1.4–1.5 (Bloch classes, the integral model, regulators and the Rogers extension) are untouched. Layers 2–7 are untouched. Only part of the lemma API was visible in the material for this report.

## The frontier

- **Existence and uniqueness of the positive solution.** `existsUnique_nahmEq` for real positive definite `A` remains. The README's route minimises `½sᵀAs + ∑Li₂(e^(−sᵢ))`, and Hessian positivity is already available. It needs a strict-convexity argument on the orthant and a dilogarithm supplier.
- **Algebraicity of the positive solution.** With the existence step, the positive root lift and the coordinate fields `ℚ(x) ⊆ ℚ(y)`, the existing finiteness theorem should give §1.3's conclusion. It still has to be checked that `B_d = dH` at the positive solution.
- **Coordinate ring and the discriminant–Jacobian comparison.** §1.2's localised ring of a nondegenerate solution and the unit-factor identity between `δ` and the Laurent Jacobian remain.
- **Bloch classes and regulators (§§1.4–1.5).** Untouched. This needs the K3BlochGroups integral-comparison contract and the Polylogarithms regulator.
- **Layer 5 formal series.** Untouched. Layer 5 starts from the symmetric integral matrix, which is now defined, so it need not wait for the analytic layers.
