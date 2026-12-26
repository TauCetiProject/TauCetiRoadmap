<!--tauceti-status:v1 {"roadmap":"AbelianAndTauberianTheoremsForLaplaceIntegrals","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1–1.3 under conditional convergence; blocked on the improper transform of LaplaceTransformConditionalConvergenceAndAbscissae","state":"untouched"},{"id":"Layer 2","remaining":"the prose corollaries of 2.1: final value theorem and Cesàro form in sectors (need the improper transform), and the shifted form","state":"partial"},{"id":"Layer 3","remaining":"Abel to Cesàro for bounded functions (3.1), Hardy–Littlewood (3.2), 3.3, Tauber's equivalence (3.4), the one-sided theorem (3.5), Karamata for functions (3.6)","state":"partial"},{"id":"Layer 4","remaining":"the expansion of the original from the leading singularity (4.1)","state":"untouched"},{"id":"Layer 5","remaining":"the Widder norm with the Lipschitz representation and isometry, the norm identity, Widder's characterization","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"032e1d09d6ee82d2a702c757c7f1cebcfc2b45069b6a8840959f0cbb17602167","roadmap":"AbelianAndTauberianTheoremsForLaplaceIntegrals","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: AbelianAndTauberianTheoremsForLaplaceIntegrals

This file documents the status of the AbelianAndTauberianTheoremsForLaplaceIntegrals roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The heat-kernel pairs of Layer 6 are done, and the Abelian theorem at the origin, the main theorem of Layer 2, is proved. Layer 3 has only the density of the exponentials in `L¹(0, ∞)`. Layers 1, 4 and 5 have not begun. Neither has anything that needs the improper (conditionally convergent) transform, because that transform is not yet in the tree.

### Named results

- **The Abelian theorem at the origin**: if `t^{−ν} f(t) → A` as `t → ∞` with `Re ν > −1`, then `s^{ν+1} F(s) → Γ(ν + 1) A` as `s → 0` in every sector `δ|s| ≤ Re s`, for Banach-valued `f`. It is stated for the Lebesgue integral, which the hypothesis makes absolutely convergent on `Re s > 0` ([tendsto_cpow_smul_setIntegral_cexp_neg_mul_smul_nhdsZero](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Abelian.html#TauCeti.tendsto_cpow_smul_setIntegral_cexp_neg_mul_smul_nhdsZero)).
- **The heat-kernel pair**: for `Re a² > 0` and `Re a > 0`, the first-passage kernel `ψ_a` has Laplace transform `e^{−a√s}`. The transform converges absolutely on the closed half-plane `Re s ≥ 0`, so `∫₀^∞ ψ_a = 1` ([hasLaplace_firstPassageKernel](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/FirstPassageKernel.html#TauCeti.hasLaplace_firstPassageKernel)).
- **The convolution semigroup of first-passage kernels**: `ψ_a ∗ ψ_b = ψ_{a+b}`. This holds for complex `a` and `b` in the sector `Re z² > 0`, `Re z > 0`, which is more than the roadmap's real `a, b > 0` ([posConvolution_firstPassageKernel](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/FirstPassageKernel.html#TauCeti.posConvolution_firstPassageKernel)).
- **The companion pair and Doetsch's counterexample**: `(πt)^{−1/2} e^{−a²/(4t)}` has transform `e^{−a√s}/√s` for `Re a² ≥ 0`, `Re a ≥ 0` ([hasLaplace_cpow_neg_half_mul_cexp](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/HalfPowerGaussian.html#TauCeti.hasLaplace_cpow_neg_half_mul_cexp)). Its boundary case gives the transform of `(πt)^{−1/2} cos(c/t)`, the function showing that the converse of the initial value theorem fails ([hasLaplace_cpow_neg_half_mul_cos_div](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/HalfPowerGaussian.html#TauCeti.hasLaplace_cpow_neg_half_mul_cos_div)).
- **The density of the exponentials**: the functions `e^{−βu}`, `β > 0`, span a dense subspace of `L¹(0, ∞)`. This is the analytic input for the Abel-to-Cesàro theorem 3.1 and for Widder's representation 5.1 ([topologicalClosure_span_exp_neg_mul_eq_top](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/ExponentialDensity.html#TauCeti.topologicalClosure_span_exp_neg_mul_eq_top)).

### Notable definitions and infrastructure

- **The first-passage kernel** `ψ_a(t) = a/(2√π) t^{−3/2} e^{−a²/(4t)}` with complex level `a` ([firstPassageKernel](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/FirstPassageKernel.html#TauCeti.firstPassageKernel)). For real `a ≥ 0` it is identified with the density of the Lévy law of scale `a²/2`. This ties the complex-parameter pairs to the probabilistic first-passage law.

### Roadmap coverage

Layer 6 is done: 6.1–6.3 are proved, with 6.1 and 6.3 in stronger forms than stated. The `erfc` corollary of 6.1 is not a separate theorem. The Bessel pairs of 6.4 are prose corollaries owned by SpecialFunctionsBessel, not targets here. Layer 2 is partial. Its theorem 2.1 is proved, but its prose corollaries are not stated: the final value theorem and the Cesàro form in sectors, and the shifted form. Layer 3 is partial. The density statement of 3.1 is proved, while the Abel-to-Cesàro theorem and 3.2–3.6 are absent. Layers 1, 4 and 5 are untouched. Searches for the improper transform, Watson's lemma under conditional convergence, the singular expansion and the Widder norm find nothing.

## The frontier

- **Abel to Cesàro for bounded functions (3.1)**: what remains is the theorem itself, `x F(x) → A` implies `t⁻¹ ∫₀^t f → A` for essentially bounded `f`. Its key input, the density of the exponentials, is already proved. Boundedness makes the transform absolutely convergent for `x > 0`, so it can be stated for the Lebesgue integral, as 2.1 was.
- **The improper transform**: `HasImproperLaplace`, `ImproperLaplaceConvergent` and `improperLaplace`, with their half-plane, sector-decay and advance rules, are owned by LaplaceTransformConditionalConvergenceAndAbscissae. None of them is in the tree. They block all of Layer 1, the Tauberian theorems 3.2–3.5, and the final value theorem and Cesàro form of Layer 2.
- **The corollaries of 2.1**: the final value theorem in sectors, and the Cesàro form via the integration rule applied to the primitive. Both wait on the improper transform and its integration rule. The shifted form at a vertex `s₀` needs only damping.
- **The Widder norm and Lipschitz representation (5.1)**: not begun. Its suppliers are in place: the density of the exponentials and the Gamma-average identity behind the Post–Widder formula. The uniqueness step for Lipschitz `Φ` still needs the improper-transform uniqueness of the supplier roadmap.
- **The singular expansion (4.1)**: not begun. Hankel's loop integral is in the tree, in a fixed-radius form. The rotation of the contour to the rays `arg s = ±ψ` and the sector form of Cauchy's theorem remain.
