<!--tauceti-status:v1 {"roadmap":"BanachValuedMartingales","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Paley–Walsh approximation of simple martingales on atomless spaces (paleyWalsh_approximation, §3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"compare_strong_transform (226pp′ via adjoints) and its binary 74 form; transform_boundedness_iff stated as one equivalence","state":"partial"},{"id":"Layer 7","remaining":"complex-method interpolation of type and cotype; rmf_of_binary_tests","state":"partial"},{"id":"Layer 8","remaining":"the weighted cube maximal estimate via adjacent dyadic grids (§8.1)","state":"partial"}],"readme_sha":"261163747241c5feca3d013e7b5246aede6423091853ef8eabe51f5f208581a6","roadmap":"BanachValuedMartingales","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: BanachValuedMartingales

This file documents the status of the BanachValuedMartingales roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 4 and 5 are done: stopping, the Doob and John–Nirenberg inequalities, forward and backward convergence with the Radon–Nikodým criterion, and the Gundy and Davis decompositions on ℤ. Extrapolation of operator-valued transforms and their Lᵖ extension are now proved too, so Layer 6 lacks only its comparison through adjoints. Layer 7 lacks complex interpolation and the binary test for RMF. Layers 3 and 8 each lack one approximation or maximal theorem.

### Named results

- **Extrapolation of maximal martingale transforms**: a weak H^q → L^{q,∞} bound K on finite tests gives ‖T★f‖ₚ ≤ 113p(1+p/q)K‖f★‖ₚ for every 1 ≤ p < ∞, including the H¹ → L¹ endpoint ([`TauCeti.MartingaleOnCover.eLpNorm_iSup_eNorm_martingaleTransform_le_of_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/Maximal/Extrapolation.html#TauCeti.MartingaleOnCover.eLpNorm_iSup_eNorm_martingaleTransform_le_of_le)).
- **Change of exponent for martingale type and cotype**: the outer exponent of a type or cotype bound can be moved to any 1 < p < ∞ at an explicit cost. As a consequence, Lʳ(T; X) has type min(s, r) and cotype max(s, r) ([`TauCeti.MartingaleTypeBound.change_outer_exponent`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/TypeCotype/ChangeExponent.html#TauCeti.MartingaleTypeBound.change_outer_exponent)).
- **The martingale criterion for the Radon–Nikodým property**: a Banach space has the property exactly when Lᵖ-bounded martingales converge almost everywhere ([`TauCeti.hasRNP_iff_forall_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/RadonNikodym.html#TauCeti.hasRNP_iff_forall_ae_tendsto)).
- **The two-sided Davis decomposition**: suppose a martingale on ℤ has running maxima in Lᵖ for one finite p. Then it splits into a part with predictably bounded jumps and a part of integrable variation ([`TauCeti.MartingaleOnCover.exists_davis_decomposition`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Davis/TwoSided.html#TauCeti.MartingaleOnCover.exists_davis_decomposition)).
- **The John–Nirenberg inequality on cubes**: on ℝᵈ the BMO^p seminorm is at most K(p,q)·2^(d/q) times the BMO^q seminorm for q ≥ 1, proved along shifted dyadic filtrations ([`TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation/Dyadic.html#TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le)).

### Notable definitions and infrastructure

- **Martingales on a cover** ([`TauCeti.MartingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OnCover.html#TauCeti.MartingaleOnCover)) are martingales on infinite measure spaces with no global L¹ hypothesis. Every layer uses them.
- **The operator-valued martingale transform** ([`TauCeti.martingaleTransform`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/Basic.html#TauCeti.martingaleTransform)) lets predictable fields of operators act on martingale differences over integer windows. It now has an [extension to Lᵖ](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Transform/OperatorField/LpExtension.html#TauCeti.exists_Lp_extension_martingaleTransform), the unique bounded operator agreeing with finite tests, with independent limits at both ends. This is the form in which the Layer 7 applications use it.
- **Shifted dyadic filtrations** ([`TauCeti.shiftedDyadicFiltration`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Filtration.html#TauCeti.shiftedDyadicFiltration)) present Euclidean cube grids as σ-finite filtrations whose conditional expectations are cube averages. They carry Layer 2 over to Layer 8.

### Roadmap coverage

**Layers 1, 2, 4 and 5 are done.** The other four are partial:

- **Layer 3** lacks Paley–Walsh approximation of simple martingales on atomless spaces (§3.2). In are the binary models, sign-prefix laws, refinement of dyadic levels and joint scalar-transform approximation on dyadic levels.
- **Layer 6** has the transform with its adjoint pairing, coefficient normalization, Cotlar, good-λ and the strong maximal estimate with a predictable majorant. Of §6.3 it has extrapolation of the maximal and terminal transforms, weak type (1,1) on windows of ℤ, and the Lᵖ extension with ordered limits. It also has transfer of terminal bounds between a transform and its adjoint. Not yet assembled are the strong comparison ‖T‖ₚ ≤ 226pp′‖T‖_q through adjoints and its binary form with constant 74. The boundedness equivalence also has no single theorem: its separate implications are present.
- **Layer 7** has type and cotype with duality, real interpolation and Bochner transfer, plus change of exponent for type, cotype and RMF. It lacks complex-method interpolation and the converse showing that binary tests suffice for RMF.
- **Layer 8** has §8.2 complete. It lacks the weighted cube maximal estimate of §8.1, although the shifted-grid maximal functions and the 3ᵈ comparison are in.

## The frontier

- **Strong comparison through adjoints (§6.3)**: combine terminal extrapolation, Doob, and the new transfer of bounds to adjoints to get 226pp′‖T‖_{Lq→Lq}. Then derive the binary coefficient 74(p/q + p′/q′). All the inputs are now in the tree.
- **Paley–Walsh approximation on atomless spaces (§3.2)**: approximate a simple martingale at selected times by a longer Paley–Walsh martingale. Dyadic levels, their refinement lemmas and the binary-model transfer for dyadic levels exist.
- **Binary tests suffice for RMF (§7.3)**: transfer a Paley–Walsh RMF bound to all filtrations with the same constant. This waits on the §3.2 approximation.
- **Complex-method interpolation of type and cotype (§7.1)**: the real-method versions are proved. The complex method still needs the Bochner interpolation identities named in the README.
- **The weighted cube maximal estimate (§8.1)**: assemble the weighted 9ᵈ weak and 3ᵈ·3^(d/p)·p′ strong bounds for cubes from weighted Doob on the shifted grids.
