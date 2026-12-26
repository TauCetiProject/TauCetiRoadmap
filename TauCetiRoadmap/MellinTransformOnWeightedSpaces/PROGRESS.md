# Progress log: MellinTransformOnWeightedSpaces

An append-only record of what landed on the MellinTransformOnWeightedSpaces roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"3f5d10397e37a91572a0aa60d50ea31d3e1d61fe","prs":[61293],"roadmap":"MellinTransformOnWeightedSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## MellinTransformOnWeightedSpaces: 2026-12-19 to 2026-12-19 (`3f5d103` to `9c8134d`)

The roadmap's first result is Plancherel's identity for the Mellin transform on the line `Re s = c` (TauCeti#61293): if the transform of `f` converges absolutely at `c` and `f` is square integrable against `x^{2c−1} dx` on `(0, ∞)`, then the transform on that line is square integrable, and `∫₀^∞ ‖f(x)‖² x^{2c−1} dx` equals `(2π)⁻¹` times its squared `L²` norm ([`MellinConvergent.integral_norm_sq_mul_rpow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_norm_sq_mul_rpow_eq)). The polarized Parseval identity for inner products came with it ([`MellinConvergent.integral_rpow_smul_inner_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_rpow_smul_inner_eq)). It rests on a general polarization lemma for integrals of inner products of `L²` functions ([`MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/Integral.html#MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four)).

The weighted space `X²_c` is now `L²` of a named measure, [`TauCeti.mellinL2Measure`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#TauCeti.mellinL2Measure), the measure `x^{2c−1} dx` on the half-line. It comes with a small API: σ-finiteness, the same null sets as Lebesgue measure, its `L²` norm as the unweighted norm of `x^{c−1/2} f`, and Lebesgue measure at `c = 1/2`. Together these complete §4.1. The transform on all of `X²_c` as a limit in mean (§4.2) and the convolution bound (§4.3) have not landed, and no other layer has begun.
