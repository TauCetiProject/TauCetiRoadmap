<!--tauceti-status:v1 {"roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the definitions IsHyperbolic (0.2), artinMazurZeta (0.4) and homoclinicSet (0.5)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the two-dimensional Artin–Mazur zeta function formula (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"homoclinic group isomorphic to Z^d (4.1) and affineness of topological conjugacies (4.2)","state":"untouched"}],"readme_sha":"08fefb24b4f5eb1f964915329e9e4add300667187888d0956d72595802a268d5","roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: PeriodicPointsOfHyperbolicToralAutomorphisms

This file documents the status of the PeriodicPointsOfHyperbolicToralAutomorphisms roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. In Layer 2 the growth theorem is proved but the zeta function in dimension two is not. Layer 0 still lacks the roadmap's own definitions of hyperbolicity, the Artin–Mazur zeta function and the homoclinic set, and nothing has landed for the homoclinic group or the rigidity of conjugacies (Layer 4).

### Named results

- **Exponential growth of the fixed-point counts** — if no complex eigenvalue of the integer matrix `A` has modulus `1`, then `(1/m) log #Fix(f_A^m)` tends to the logarithmic Mahler measure of its characteristic polynomial, `Σ_{|λ|>1} log |λ|` ([`TauCeti.tendsto_log_natCard_fixedPoints_iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/Growth.html#TauCeti.tendsto_log_natCard_fixedPoints_iterate_toralEndomorphism)); target 2.1.
- **Points of least period `m`** — if `det(1 − A^m) ≠ 0`, the number of points of least period `m` is `Σ_{k∣m} μ(m/k) |det(1 − A^k)|` ([`TauCeti.natCard_setOfPred_minimalPeriod_toralEndomorphism_eq_sum_moebius`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/MinimalPeriod.html#TauCeti.natCard_setOfPred_minimalPeriod_toralEndomorphism_eq_sum_moebius)), and `m` divides it ([`Matrix.dvd_sum_moebius_mul_abs_det_one_sub_pow`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/MinimalPeriod.html#Matrix.dvd_sum_moebius_mul_abs_det_one_sub_pow)); target 3.1.
- **Periodic points are the rational points** — for `det A = ±1` with no `det(1 − Aⁿ)` vanishing for `n > 0`, a point of the torus is periodic under `f_A` exactly when it has finite order ([`TauCeti.mem_periodicPts_toralEndomorphism_iff_isOfFinAddOrder`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.mem_periodicPts_toralEndomorphism_iff_isOfFinAddOrder)); target 1.3.
- **The fixed-point count of an iterate** — the `n`-th iterate of `f_A` has `|det(1 − Aⁿ)|` fixed points in the `Nat.card` sense, finitely many exactly when that determinant is nonzero ([`TauCeti.natCard_fixedPoints_iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.natCard_fixedPoints_iterate_toralEndomorphism)); targets 1.1 and 1.2, in the form the later layers use.

### Notable definitions and infrastructure

- **The count as an eigenvalue product** — for every square integer matrix and every `m`, `#Fix(f_A^m) = ∏ |1 − λ^m|` over the complex eigenvalues with multiplicity ([`TauCeti.natCard_fixedPoints_iterate_toralEndomorphism_eq_prod_aroots`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/Growth.html#TauCeti.natCard_fixedPoints_iterate_toralEndomorphism_eq_prod_aroots)). No hyperbolicity is assumed, so the formula is also available for the zeta-function work in 2.2.
- **Möbius inversion for least periods of any map** — for any self-map with finitely many points of period `m`, the number of points of least period `m` is the Möbius sum of the fixed-point counts of the iterates ([`Function.natCard_setOfPred_minimalPeriod_eq_sum_moebius`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/MinimalPeriodCard.html#Function.natCard_setOfPred_minimalPeriod_eq_sum_moebius)). It is not tied to tori.
- **The growth rate of `1 − z^n`** — `log ‖1 − zⁿ‖ / n → log⁺ ‖z‖` whenever `‖z‖ ≠ 1`, in any ring with a multiplicative norm ([`TauCeti.tendsto_log_norm_one_sub_pow_div_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/LogOneSubPow.html#TauCeti.tendsto_log_norm_one_sub_pow_div_atTop)).

### Roadmap coverage

Layer 1 (1.1–1.3) and Layer 3 (3.1) are done. Layer 2 is partial: 2.1 is proved, with hyperbolicity written out as a hypothesis on the eigenvalues, and the expansion rate of 0.3 appears in it as Mathlib's logarithmic Mahler measure, as the roadmap intends. The two-dimensional formula for the Artin–Mazur zeta function (2.2) is not in the tree. Layer 0 is partial: the toral endomorphism and its composition law are in place, but searches of the tree for `IsHyperbolic`, `artinMazurZeta` and `homoclinicSet` (0.2, 0.4, 0.5) find nothing. Layer 4 is untouched.

## The frontier

- **The zeta function in dimension two (2.2)** — define the Artin–Mazur zeta function (0.4) and prove `Z · (1 − |τ|t + δt²) = (1 − σt)(1 − σδt)` for hyperbolic `A ∈ GL(2, ℤ)`. Tau Ceti already has the signed (Lefschetz) zeta function of a linear map of the two-torus ([`AddCircle.subst_exp_finsum_sign_det_id_sub_fixedPointDerivative_iterate_generalLinearGroup_smul_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/TorusAutomorphism.html#AddCircle.subst_exp_finsum_sign_det_id_sub_fixedPointDerivative_iterate_generalLinearGroup_smul_mul)). Evaluated at `σt` and inverted, it gives the roadmap's second route.
- **The remaining Layer 0 definitions** — `IsHyperbolic` (0.2) and `homoclinicSet` (0.5). Once 0.2 is defined, the growth theorem should restate directly in its terms.
- **The homoclinic group is `ℤ^d` (4.1)** — needs `homoclinicSet` and the stable/unstable splitting of a hyperbolic real matrix. The splitting of a real endomorphism into stable and expanding invariant subspaces is in the tree ([`LinearMap.exists_isCompl_restrict_aroots_norm_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/SpectralSplit.html#LinearMap.exists_isCompl_restrict_aroots_norm_le_one)), along with geometric decay bounds for contracting and expanding maps.
- **Conjugacies are affine (4.2)** — the Adler–Palais rigidity theorem. Products of covering maps are covering maps ([`IsCoveringMap.prodMap`](https://taucetiproject.org/docs/TauCeti/Topology/Covering/Prod.html#IsCoveringMap.prodMap)), and maps out of convex sets lift uniquely. What remains is the lift of a torus homeomorphism to `ℝ^d` and the argument that a bounded solution of the conjugacy equation must vanish.
