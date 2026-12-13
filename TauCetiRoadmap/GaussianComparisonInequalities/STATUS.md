<!--tauceti-status:v1 {"roadmap":"GaussianComparisonInequalities","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Slepian's lemma (2.1), the tail comparison under equal variances","state":"partial"},{"id":"Layer 3","remaining":"Gordon's inequality for tails (3.1) and for expectations (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"Sudakov's minoration (4.1); its prerequisite 2.2 is now proved","state":"untouched"},{"id":"Layer 5","remaining":"toMatrix and the bounds 5.1-5.3; 5.1 needs only 2.2, while 5.2 and 5.3 wait on Gordon's 3.2","state":"untouched"}],"readme_sha":"2d6021b908b021e5520b0c63346470fe23cbff917feff01c51ba4933a541d38f","roadmap":"GaussianComparisonInequalities","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: GaussianComparisonInequalities

This file documents the status of the GaussianComparisonInequalities roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Gaussian interpolation (Layer 1) is done, and so is the Sudakov–Fernique half of Layer 2. Slepian's lemma is still missing. Gordon's min–max comparison, Sudakov's minoration and the Gaussian-matrix bounds (Layers 3–5) have not begun.

### Named results

- **The Sudakov–Fernique inequality** — if the increments `S i i + S j j − 2 S i j` of `N(0, S)` are at most those of `N(0, T)`, then `E maxᵢ xᵢ` under `N(0, S)` is at most the same under `N(0, T)`. It holds for any nonempty finite index set, needs no hypothesis on the variances, and only `T` has to be positive semidefinite ([`Matrix.PosSemidef.sudakov_fernique`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SudakovFernique.html#Matrix.PosSemidef.sudakov_fernique), TauCeti#53310).
- **The Gaussian comparison principle** — for positive semidefinite `S`, `T` and a `C²` function `f` with bounded second derivative, `∑ᵢⱼ (S − T)ᵢⱼ ∂ᵢ∂ⱼ f ≥ 0` everywhere implies `∫ f dN(0, T) ≤ ∫ f dN(0, S)`. This is the engine behind every comparison inequality in the roadmap ([`integral_le_integral_multivariateGaussian_of_sum_nonneg`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.integral_le_integral_multivariateGaussian_of_sum_nonneg)).
- **The Gaussian interpolation formula** — `s ↦ ∫ f dN(0, sS + (1 − s)T)` has derivative `(1/2) ∑ᵢⱼ (S − T)ᵢⱼ ∫ ∂ᵢ∂ⱼ f` on `(0, 1)`, singular covariances included ([`hasDerivAt_integral_multivariateGaussian_interpolate`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.hasDerivAt_integral_multivariateGaussian_interpolate)).
- **Gaussian integration by parts along linear maps** — for `w ~ N(0, B)`, `E[f′(Lw)(Dw)] = ∑ᵢⱼ (L B Dᵀ)ᵢⱼ E[∂ᵢ∂ⱼ f(Lw)]`. The roadmap expected to import this step from MathematicalStatisticsFoundations; instead it was proved here in the form the interpolation needs ([`integral_fderiv_toEuclideanLin_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/IntegrationByParts/Linear.html#TauCeti.Probability.integral_fderiv_toEuclideanLin_multivariateGaussian)).

### Notable definitions and infrastructure

- **The soft maximum** `β⁻¹ log ∑ e^(β xᵢ)` ([`softMaximum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.html#TauCeti.softMaximum)). It is smooth, lies between `maxᵢ xᵢ` and `maxᵢ xᵢ + log n / β`, and has Hessian of [norm at most `2β`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.html#TauCeti.norm_iteratedFDeriv_two_softMaximum_le). A [sign lemma for its Hessian contracted against increment-type matrices](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.html#TauCeti.sum_sum_mul_iteratedFDeriv_two_softMaximum_single_nonneg) is exactly what feeds the comparison principle. It is reusable for the Sudakov-minoration and operator-norm steps, which also compare expected maxima.
- **The block-diagonal coupling** — `N(0, sS + (1 − s)T)` is the image of `N(0, diag(S, T))` under `w ↦ √s w₁ + √(1 − s) w₂` ([`map_toEuclideanLin_multivariateGaussian_fromBlocks`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.map_toEuclideanLin_multivariateGaussian_fromBlocks)). This is the README's coupling `Z(s) = √s X + √(1 − s) Y`, stated as a single Gaussian on a doubled space.
- **Quadratic-growth integrability** — `C²` functions with bounded second derivative grow at most quadratically and are [integrable under every Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Integrable.html#ProbabilityTheory.IsGaussian.integrable_of_norm_le_quadratic). This discharges the integrability side conditions that every application of the comparison principle carries.

### Roadmap coverage

Layer 1 is done: both the interpolation formula (1.1) and the comparison principle (1.2) are proved, with continuity and monotonicity of the interpolated integral on `[0, 1]`. Layer 2 is partial: the Sudakov–Fernique inequality (2.2) is proved, but Slepian's lemma (2.1) is not. Layers 3 (Gordon), 4 (Sudakov's minoration) and 5 (Gaussian matrices) are untouched.

## The frontier

- **Sudakov's minoration (4.1)** — the whole of Layer 4 remains. Its only roadmap prerequisite, 2.2, is now available. What is left is to compare with `N(0, (ε²/2) I)` and to turn Tau Ceti's bound `√(log n)/32 ≤ E maxᵢ |gᵢ|` into a lower bound on `E maxᵢ gᵢ`.
- **Slepian's lemma (2.1)** — remains entirely. It needs a smooth nonincreasing cutoff `h`, the sign of the mixed partials of `∏ᵢ h(xᵢ)` fed into 1.2, and a dominated-convergence limit to the tail event `{∃ i, τ ≤ xᵢ}`.
- **Gaussian operator norm `E‖G‖ ≤ √m + √n` (5.1)** — remains, including the definition `toMatrix`. It depends on 2.2 only, plus exhausting the unit spheres by finite sets and the chi-mean bound `aₖ ≤ √k`.
- **Gordon's inequality (3.1, then 3.2)** — both the tail and the expectation forms remain. It uses the same cutoff machinery as Slepian's lemma with the product `∏ᵤ (1 − ∏ₜ h)`, so it is best done right after 2.1. The expectation form then follows by the layer-cake formula.
- **Escape through a mesh and the smallest singular value (5.2, 5.3)** — these are blocked on 3.2. Step 5.3 also needs the roadmap's own proof that `aₖ − √k` is nondecreasing, which neither source supplies.
