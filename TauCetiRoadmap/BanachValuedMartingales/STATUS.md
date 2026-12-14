<!--tauceti-status:v1 {"roadmap":"BanachValuedMartingales","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the sequence Doob inequality in Lᵖ(ℓ^q) for p \u003c q \u003c ∞","state":"partial"},{"id":"Layer 3","remaining":"paleyWalsh_approximation on atomless spaces","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Davis decomposition on ℤ with a backward value","state":"partial"},{"id":"Layer 6","remaining":"transform domain and adjoint pairing, good-λ maximal-transform estimate, extrapolation and the Lᵖ extension","state":"partial"},{"id":"Layer 7","remaining":"change of exponent, complex-method interpolation, rmf_of_binary_tests and rmf_change_exponent","state":"partial"},{"id":"Layer 8","remaining":"the weighted cube maximal estimate via adjacent dyadic grids (§8.1)","state":"partial"}],"readme_sha":"261163747241c5feca3d013e7b5246aede6423091853ef8eabe51f5f208581a6","roadmap":"BanachValuedMartingales","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: BanachValuedMartingales

This file documents the status of the BanachValuedMartingales roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 4 are now done: stopping at times that may equal −∞ is in, and so is the two-sided telescoping expansion. Doob, John–Nirenberg (adapted and on cubes), the Radon–Nikodým criterion and the Gundy decomposition on ℤ are all proved. Layer 6 has its first transform estimates but no extrapolation yet. The exponent-changing results of Layer 7 still wait on it.

### Named results

- **The martingale criterion for the Radon–Nikodým property**: a Banach space has the property exactly when Lᵖ-bounded martingales converge almost everywhere ([`TauCeti.hasRNP_iff_forall_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/RadonNikodym.html#TauCeti.hasRNP_iff_forall_ae_tendsto)).
- **Itô–Nisio for martingales**: an Lᵖ-bounded martingale on a cover converges almost everywhere to g once its scalar tests converge to those of g locally in measure ([`TauCeti.MartingaleOnCover.tendsto_ae_and_eLpNorm_le_liminf_of_tendstoInMeasure_restrict_strongDual`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ItoNisio.html#TauCeti.MartingaleOnCover.tendsto_ae_and_eLpNorm_le_liminf_of_tendstoInMeasure_restrict_strongDual)).
- **The weighted Doob inequality**: the running maximum of a Banach-valued martingale is bounded in Lᵖ(w dμ) by p′ times the terminal value, measured against the maximal conditional weight, and p′ is sharp ([`TauCeti.MartingaleOnCover.eLpNorm_biSup_eNorm_withDensity_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/MaximalInequality/Weighted.html#TauCeti.MartingaleOnCover.eLpNorm_biSup_eNorm_withDensity_le)).
- **The John–Nirenberg inequality on cubes**: on ℝᵈ the BMO^p seminorm is at most K(p,q)·2^(d/q) times the BMO^q seminorm for q ≥ 1, with a matching bound for q ≤ 1. It comes from adapted John–Nirenberg along shifted dyadic filtrations ([`TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation/Dyadic.html#TauCeti.bmoSeminormLp_le_johnNirenbergFactor_mul_of_one_le)).
- **Gundy's decomposition on ℤ**: a Banach-valued martingale on a σ-finite filtration, given its limit at −∞, splits at any height into three martingales for the same filtration ([`MeasureTheory.Martingale.exists_gundy_decomposition_int`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Gundy/TwoSided.html#MeasureTheory.Martingale.exists_gundy_decomposition_int)).

### Notable definitions and infrastructure

- **Martingales on a cover** ([`TauCeti.MartingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OnCover.html#TauCeti.MartingaleOnCover)): martingales on infinite measure spaces with no global L¹ hypothesis. They are used throughout.
- **Two-sided stopping times** ([`TauCeti.IsTwoSidedStoppingTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/TwoSidedStopping.html#TauCeti.IsTwoSidedStoppingTime)): random times in ℤ ∪ {−∞, +∞}, with the stopped path taking a supplied backward value where the time is −∞. This lets ℤ-indexed decompositions and transforms be stopped without ordering assumptions.
- **Shifted dyadic filtrations** ([`TauCeti.shiftedDyadicFiltration`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Filtration.html#TauCeti.shiftedDyadicFiltration)): Euclidean cube grids as σ-finite, regular filtrations whose conditional expectations are cube averages. This carries the martingale inequalities of Layer 2 over to Layer 8.

### Roadmap coverage

**Layers 1 and 4 are done.** Layer 1 gained two-sided stopping with sharp stopping and starting factors. Layer 4 has forward, backward and two-sided convergence, Jessen's theorem, Itô–Nisio and the Radon–Nikodým criterion. The other six layers are partial:

- **Layer 2** lacks only the sequence Doob inequality in Lᵖ(ℓ^q) for p < q < ∞.
- **Layer 3** lacks Paley–Walsh approximation on atomless spaces.
- **Layer 5** has Davis on ℕ and Gundy on both ℕ and ℤ. It lacks Davis on ℤ with a backward value.
- **Layer 6** has coefficient normalization, localized weak bounds, Cotlar's inequality with weak (1,1) for maximal truncations, and a weak L¹ bound for ℕ-indexed transforms. It lacks the transform domain and adjoint pairing, the good-λ maximal-transform estimate, extrapolation and the Lᵖ extension.
- **Layer 7** has type and cotype with duality, real interpolation, the Bochner Lʳ transfer and the conditional difference projection with its sharp factor 2r. It lacks change of exponent, complex-method interpolation and two RMF results: that binary tests suffice, and change of exponent for RMF.
- **Layer 8** has §8.2 complete. It lacks the weighted cube maximal estimate of §8.1.

## The frontier

- **Martingale transforms (§§6.1–6.3)**: the transform operator with its adjoint pairing, the good-λ estimate with a predictable majorant, and extrapolation to all interior exponents. Normalization, localization and Cotlar are ready. Change of exponent for type, cotype and RMF waits on this.
- **The Davis decomposition on ℤ (§5.2)**: the ℕ-indexed theorem and the Davis truncation over an unbounded past are in. Gundy on ℤ shows the pattern for the backward value.
- **Paley–Walsh approximation on atomless spaces (§3.2)**: binary models and sampling of dyadic martingales are in. The approximation theorem remains, and with it the converse binary test for RMF in §7.3.
- **The weighted cube maximal estimate (§8.1)**: weighted Doob, shifted dyadic filtrations and weighted bounds for the uncentred ball maximal function exist. The adjacent-grid argument giving 9ᵈ weak and 3ᵈ·3^(d/p)·p′ strong bounds for cubes has not been assembled.
- **Sequence Doob for p < q < ∞ (§2.2)**: the mixed-norm inequality is proved only for q ≤ p and q = ∞.
