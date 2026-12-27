<!--tauceti-status:v1 {"roadmap":"LaplaceTransformConditionalConvergenceAndAbscissae","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the improper transform and bridge, the bounded-primitive representation, the abscissae, the growth characterisation and holomorphy","state":"untouched"},{"id":"Layer 2","remaining":"sector decay of the improper transform and the o(|y|) bound on vertical lines","state":"untouched"},{"id":"Layer 3","remaining":"the four improper substitution rules, integration and differentiation of the original, the extended convolution theorem","state":"untouched"},{"id":"Layer 4","remaining":"integrated inversion 4.1 with conditional uniqueness, inversion by residues 4.3, Post–Widder at Lebesgue points 4.4","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the sin(at) and cos(at) pairs with complex a, and the Laguerre pair","state":"partial"}],"readme_sha":"fb6f38ddecc2a93f460691aaca496a0edc6e8bbfb2e8504626ab4f889a0edff6","roadmap":"LaplaceTransformConditionalConvergenceAndAbscissae","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: LaplaceTransformConditionalConvergenceAndAbscissae

This file documents the status of the LaplaceTransformConditionalConvergenceAndAbscissae roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The one-sided Parseval formula (Layer 5) is done, and so is the support theorem of Layer 4. Layer 6 has the logarithmic pairs but not the trigonometric or Laguerre pairs. The roadmap's foundation has not begun: there is no improper-transform predicate and there are no abscissae. Layers 1–3 and the rest of Layer 4 are untouched as a result.

### Named results

- **Functions vanishing on a half-line** (Doetsch, Theorem 27.3) — a Banach-valued `f` with convergent Laplace integral vanishes almost everywhere on `(h, ∞)` exactly when its transform extends to an entire function that is bounded on the right half-plane and `O(e^{hx})` on the left ([`TauCeti.ae_eq_zero_Ioi_iff_exists_entire`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/HalfLineSupport.html#TauCeti.ae_eq_zero_Ioi_iff_exists_entire)). The transform appears as a limit of truncated integrals rather than through the roadmap's `HasImproperLaplace`. The proof uses a Liouville theorem at linear growth, not the integrated inversion formula.
- **The one-sided Parseval formula** — if `e^{−2x₂t}‖f(t)‖²` is integrable, then on every line `Re s = x > x₂` the transform converges absolutely and `∫₀^∞ e^{−2xt}‖f‖² = ∫ ‖F(x + 2πiξ)‖² dξ`. It is stated for Hilbert-space-valued `f`, more generally than the roadmap's `f : ℝ → ℂ` ([`TauCeti.integral_norm_sq_laplace`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Parseval.html#TauCeti.integral_norm_sq_laplace)).
- **The transform of `t^ν log t`** — for `Re ν > −1` and `Re s > 0` it is `Γ(ν + 1) s^{−ν−1}(ψ(ν + 1) − log s)` ([`TauCeti.hasLaplace_cpow_mul_log`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/PowerLog.html#TauCeti.hasLaplace_cpow_mul_log)). It has the companions [`log t ↦ −(γ + log s)/s`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/PowerLog.html#TauCeti.hasLaplace_log) and [`t^ν e^{at} ↦ Γ(ν + 1)(s − a)^{−ν−1}`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Elementary.html#TauCeti.hasLaplace_cpow_mul_cexp).

### Notable definitions and infrastructure

- **Convergence from a growing primitive** — if `‖∫₀^T g‖ ≤ M e^{σT}`, the truncated Laplace integrals of `g` converge for `Re s > σ`, to `s` times the transform of the primitive ([`TauCeti.tendsto_intervalIntegral_cexp_neg_mul_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Basic.html#TauCeti.tendsto_intervalIntegral_cexp_neg_mul_smul)). This is the "growth gives convergence" half of the abscissa characterisation 1.4, and it is ready to use once the abscissa is defined.
- **Truncated transforms are entire** ([`TauCeti.differentiable_intervalIntegral_cexp_neg_mul_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/LaplaceTransform/Truncated.html#TauCeti.differentiable_intervalIntegral_cexp_neg_mul_smul)), with norm bounds on both half-planes. This is the starting point for holomorphy of the improper transform (1.5) by locally uniform limits.

### Roadmap coverage

Layer 5 is done. Layer 4 is partial: the support theorem 4.2 is proved, but the integrated inversion formula 4.1 and its conditional uniqueness corollary, inversion by residues 4.3 and the Post–Widder formula at Lebesgue points 4.4 are not. For Post–Widder, only the Lipschitz error bound the roadmap consumes is present. Layer 6 is partial: the pairs for `t^ν log t`, `log t` and `t^ν e^{at}` are present, while those for `sin(at)` and `cos(at)` with complex `a` and the Laguerre pair are not. Layers 1, 2 and 3 are untouched. A search finds no improper-transform predicate, no abscissa of convergence or absolute convergence, no growth bound `expGrowthBound`, no sector decay or `o(|y|)` bound, and none of the improper substitution, integration, differentiation or convolution rules. The only work so far is the supporting lemmas above.

## The frontier

- **The improper transform and the bridge (1.1)** — define `HasImproperLaplace`, `ImproperLaplaceConvergent` and `improperLaplace`, and prove that the absolutely convergent transform is the improper one plus integrability. Every result in Layers 1–3 and 4.1 depends on this. The support theorem should then be restated in its terms.
- **The representation through the bounded primitive (1.2) and the abscissae (1.3)** — this is the step that turns conditional convergence at `s₀` into absolute convergence at `s − s₀`. It gives the half-plane of convergence, `σ_c ≤ σ_a` with equality for nonnegative `f`, and Doetsch's example.
- **The sine and cosine pairs at complex rate, and the Laguerre pair (6.1, 6.3)** — these are independent of everything above and need only the exponential and power pairs that are already in place.
- **The integrated inversion formula (4.1)** — the line integral of `e^{st}F(s)/s` recovers `∫₀^t f`. It needs 1.4 and 3.2 from this roadmap, and it consumes the pointwise inversion at points of bounded variation of AnalyticNumberTheoryPartIII §7.3.
- **Inversion by residues (4.3)** — for transforms with finitely many singularities that decay like a negative power. It consumes the same §7.3 inversion and needs no improper theory.
