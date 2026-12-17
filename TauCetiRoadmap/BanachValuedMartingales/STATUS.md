<!--tauceti-status:v1 {"roadmap":"BanachValuedMartingales","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Paley–Walsh approximation of simple martingales on atomless spaces (paleyWalsh_approximation, §3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the 226pp′ comparison through adjoints and the assembled binary theorem with constant 74; transform_boundedness_iff as one equivalence","state":"partial"},{"id":"Layer 7","remaining":"complex-method interpolation of type and cotype; rmf_of_binary_tests (waits on §3.2 approximation)","state":"partial"},{"id":"Layer 8","remaining":"the weighted cube maximal estimate via adjacent dyadic grids (§8.1)","state":"partial"}],"readme_sha":"261163747241c5feca3d013e7b5246aede6423091853ef8eabe51f5f208581a6","roadmap":"BanachValuedMartingales","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: BanachValuedMartingales

This file documents the status of the BanachValuedMartingales roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 4 and 5 are done. They cover stopping, the Doob and John–Nirenberg inequalities, forward and backward convergence with the Radon–Nikodým criterion, and the Gundy and Davis decompositions on ℤ. Layers 3, 6, 7 and 8 are partial. Extrapolation and the Lᵖ extension of operator-valued transforms are proved, but not the comparison through adjoints. Layer 7 lacks complex interpolation and the binary test for RMF. Layers 3 and 8 each lack one approximation or maximal theorem.

### Named results

- **Extrapolation of maximal martingale transforms**: a weak H^q → L^{q,∞} bound K on finite tests gives ‖T★f‖ₚ ≤ 113p(1+p/q)K‖f★‖ₚ for every 1 ≤ p < ∞, including the H¹ → L¹ endpoint ([`TauCeti.MartingaleOnCover.eLpNorm_iSup_eNorm_martingaleTransform_le_of_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/Maximal/Extrapolation.html#TauCeti.MartingaleOnCover.eLpNorm_iSup_eNorm_martingaleTransform_le_of_le)).
- **The martingale criterion for the Radon–Nikodým property**: a Banach space has the property exactly when Lᵖ-bounded martingales converge almost everywhere ([`TauCeti.hasRNP_iff_forall_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/RadonNikodym.html#TauCeti.hasRNP_iff_forall_ae_tendsto)).
- **The two-sided Davis decomposition**: a martingale on ℤ whose running maxima lie in Lᵖ for one finite p splits into a part with predictably bounded jumps and a part of integrable variation ([`TauCeti.MartingaleOnCover.exists_davis_decomposition`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Davis/TwoSided.html#TauCeti.MartingaleOnCover.exists_davis_decomposition)).
- **Interpolation of martingale type and cotype**: type and cotype bounds on the two spaces of a compatible couple, at exponents p₀ and p₁, give a bound on the Lions–Peetre K-method space at the interpolated exponent ([`TauCeti.martingaleTypeBound_kMethodSpace`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/TypeCotype/Interpolation.html#TauCeti.martingaleTypeBound_kMethodSpace)). Together with change of exponent, this is most of §7.1.
- **The John–Nirenberg inequality on cubes**: on ℝᵈ the BMO^p seminorm is at most K(p,q)·2^(d/q) times the BMO^q seminorm for q ≥ 1, proved along shifted dyadic filtrations ([`TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation/Dyadic.html#TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le)).

### Notable definitions and infrastructure

- **Martingales on a cover** ([`TauCeti.MartingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OnCover.html#TauCeti.MartingaleOnCover)) are martingales on infinite measure spaces with no global L¹ hypothesis. Every layer uses them.
- **The operator-valued martingale transform** ([`TauCeti.martingaleTransform`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/Basic.html#TauCeti.martingaleTransform)) lets predictable operator fields act on martingale differences over windows of ℤ. Its [extension to Lᵖ](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/LpExtension.html#TauCeti.exists_Lp_extension_martingaleTransform) is the unique bounded operator agreeing with finite tests, and its interval sums [converge almost everywhere](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/IntervalSum.html#TauCeti.ae_exists_tendsto_sum_Ioc_of_isRelativeCondExp) for generated martingales when 1 < p < ∞.
- **Finite binary filtrations** ([`TauCeti.BinaryFiltrationThrough`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/PaleyWalsh/FiniteFiltration.html#TauCeti.BinaryFiltrationThrough)) reveal one fair bit per step and may stay flat after the last split. Jump norms on them are predictable, so they serve as the binary testing space for §6.3 and §7.3.

### Roadmap coverage

**Layers 1, 2, 4 and 5 are done.** The other four are partial:

- **Layer 3** has the binary models and Paley–Walsh representation, finite binary filtrations, refinement of dyadic levels and joint scalar-transform approximation. It also has atomless levels obtained by adjoining an atomless factor. It lacks the §3.2 approximation of a simple martingale by a longer Paley–Walsh martingale on an atomless space.
- **Layer 6** has the transform with adjoint pairing, normalization, Cotlar, good-λ, extrapolation, weak (1,1), the Lᵖ extension with complex linearity, and a.e. convergence of interval sums for 1 < p < ∞. On binary filtrations it has extrapolation without decomposition loss, predictable adjoint coefficients and the numerical constant 8(3e+1). It lacks the 226pp′ comparison through adjoints and the binary theorem with constant 74. The boundedness equivalence is also not stated as one theorem.
- **Layer 7** has type and cotype with duality, Bochner transfer, change of exponent, real and K-method interpolation, and RMF change of exponent. It also has both ends of the binary test for RMF: reduction to atomless finitely-valued martingales, and binary bounds on dyadic levels. It lacks complex-method interpolation and the binary test itself.
- **Layer 8** has §8.2 complete and the shifted-grid and uncentred cube maximal functions, but not the weighted cube maximal estimate of §8.1.

## The frontier

- **Paley–Walsh approximation on atomless spaces (§3.2)**: approximate a finitely-valued martingale with atomless levels at selected times by one on dyadic levels. Atomless levels and the dyadic refinement lemmas are in place. This is the one step blocking the RMF binary test.
- **Binary tests suffice for RMF (§7.3)**: [the atomless reduction](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RademacherMaximalFunction/Atomless.html#TauCeti.rmfBound_iff_forall_noAtoms_trim) and [the dyadic-level transfer](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RademacherMaximalFunction/Binary.html#TauCeti.BinaryRMFBound.eLpNorm_le_of_dyadicLevel) need only the §3.2 approximation between them.
- **Strong comparison through adjoints (§6.3)**: assemble the binary bound 74(p/q + p′/q′) from the predictable-jump estimate, predictable adjoints and [the constant 8(3e+1)](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/Maximal/ConjugateFactor.html#TauCeti.min_binary_extrapolation_constants_le). Then prove the general 226pp′‖T‖_{Lq→Lq} comparison and state the boundedness equivalence as one theorem.
- **Complex-method interpolation of type and cotype (§7.1)**: the real and K-method versions are proved. The complex method still needs the Bochner interpolation identities named in the README.
- **The weighted cube maximal estimate (§8.1)**: assemble the weighted 9ᵈ weak and 3ᵈ·3^(d/p)·p′ strong bounds for cubes from weighted Doob on the shifted grids.
