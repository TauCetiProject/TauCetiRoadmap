<!--tauceti-status:v1 {"roadmap":"BanachValuedMartingales","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Paley–Walsh approximation of simple martingales on atomless spaces (paleyWalsh_approximation)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"strong Lᵖ maximal-transform bound from good-λ, extrapolation and transform_boundedness_iff, compare_strong_transform, the Lᵖ extension","state":"partial"},{"id":"Layer 7","remaining":"change of exponent for type, cotype and RMF, complex-method interpolation, rmf_of_binary_tests","state":"partial"},{"id":"Layer 8","remaining":"the weighted cube maximal estimate via adjacent dyadic grids (§8.1)","state":"partial"}],"readme_sha":"261163747241c5feca3d013e7b5246aede6423091853ef8eabe51f5f208581a6","roadmap":"BanachValuedMartingales","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: BanachValuedMartingales

This file documents the status of the BanachValuedMartingales roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 4 and 5 are done. Stopping, the Doob and John–Nirenberg inequalities, forward and backward convergence with the Radon–Nikodým criterion, and the Gundy and Davis decompositions on ℤ are all proved. Layer 6 now has the transform, its adjoint pairing, Cotlar and good-λ, but not the strong maximal bound or extrapolation. The exponent-changing results of Layer 7 still wait on those. Layers 3 and 8 each lack one approximation or maximal theorem.

### Named results

- **The martingale criterion for the Radon–Nikodým property**: a Banach space has the property exactly when Lᵖ-bounded martingales converge almost everywhere ([`TauCeti.hasRNP_iff_forall_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/RadonNikodym.html#TauCeti.hasRNP_iff_forall_ae_tendsto)).
- **The two-sided Davis decomposition**: a martingale on ℤ whose running maxima lie in Lᵖ for one finite p splits into a part with predictably bounded jumps and a part of integrable variation. The backward value is included ([`TauCeti.MartingaleOnCover.exists_davis_decomposition`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Davis/TwoSided.html#TauCeti.MartingaleOnCover.exists_davis_decomposition)).
- **Doob's inequality in mixed norms**: running maxima of countable families of submartingale-like processes are bounded in Lᵖ(ℓ^q) for all finite exponents ([`TauCeti.eLpNorm_tsum_biSup_rpow_rpow_inv_le_max`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/MaximalInequality/MixedNorm/BelowDiagonal.html#TauCeti.eLpNorm_tsum_biSup_rpow_rpow_inv_le_max)).
- **Burkholder's good-λ inequality**: for a transform with a predictable majorant, a started distribution bound controls the maximal transform where the input and the majorant are small ([`TauCeti.StartedDistributionBound.goodLambda`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/GoodLambda.html#TauCeti.StartedDistributionBound.goodLambda)).
- **The John–Nirenberg inequality on cubes**: on ℝᵈ the BMO^p seminorm is at most K(p,q)·2^(d/q) times the BMO^q seminorm for q ≥ 1. It follows from the adapted inequality along shifted dyadic filtrations ([`TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation/Dyadic.html#TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le)).

### Notable definitions and infrastructure

- **Martingales on a cover** ([`TauCeti.MartingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OnCover.html#TauCeti.MartingaleOnCover)): martingales on infinite measure spaces with no global L¹ hypothesis. Every layer uses them.
- **The operator-valued martingale transform** ([`TauCeti.martingaleTransform`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/Basic.html#TauCeti.martingaleTransform)): predictable fields of operators act on martingale differences over any integer window. Locality, padding and an [adjoint pairing](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/Adjoint.html#TauCeti.integral_martingaleTransform_adjoint_pairing) make this the domain on which §6.3 can be built.
- **Shifted dyadic filtrations** ([`TauCeti.shiftedDyadicFiltration`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Filtration.html#TauCeti.shiftedDyadicFiltration)): Euclidean cube grids as σ-finite, regular filtrations whose conditional expectations are cube averages. They carry Layer 2 over to Layer 8.

### Roadmap coverage

**Layers 1, 2, 4 and 5 are done.** Layer 2 was closed by the mixed-norm Doob inequality below the diagonal. Layer 5 was closed by Davis on ℤ. The other four layers are partial:

- **Layer 3** lacks Paley–Walsh approximation on atomless spaces (§3.2). Binary models, sign-prefix laws and joint scalar-transform approximation are in.
- **Layer 6** has coefficient normalization, the transform with its adjoint pairing, localized weak bounds and good-λ. It also has Cotlar and weak type (1,1) for maximal truncations from a weak (q,q) bound, on ℕ and on windows of ℤ. It lacks four things: the strong Lᵖ estimate for the maximal transform with a predictable majorant, extrapolation with the boundedness equivalence, the strong comparison through adjoints, and the Lᵖ extension.
- **Layer 7** has type and cotype with duality, real interpolation, the Bochner transfer, the conditional difference projection and RMF on binary models and the dyadic interval. It lacks change of exponent for type, cotype and RMF, complex-method interpolation, and the converse showing that binary tests suffice for RMF.
- **Layer 8** has §8.2 complete. It lacks the weighted cube maximal estimate of §8.1. Shifted-grid maximal functions and the 3ᵈ pointwise comparison with the uncentred maximal function are in.

## The frontier

- **The strong maximal-transform bound and extrapolation (§§6.2–6.3)**: integrate good-λ into the Lᵖ bound for T★ with a predictable majorant. Then combine it with the Davis decomposition to extrapolate a weak bound at one exponent to all interior exponents, and to H¹ and weak L¹. Both decompositions and the weak (1,1) bounds are now in place.
- **The Lᵖ extension of transforms (§6.3)**: the bounded operator on Lᵖ agreeing with finite tests, with ordered limits. This waits on extrapolation.
- **Change of exponent for type, cotype and RMF (§§7.1, 7.3)**: these apply §6.3 to finite-coordinate transforms and wait on it.
- **Paley–Walsh approximation on atomless spaces (§3.2)**: the approximation theorem remains. With it would come the converse binary test for RMF in §7.3.
- **The weighted cube maximal estimate (§8.1)**: weighted Doob, shifted dyadic maximal functions and the 3ᵈ comparison exist. The weighted 9ᵈ weak and 3ᵈ·3^(d/p)·p′ strong bounds for cubes have not been assembled.
