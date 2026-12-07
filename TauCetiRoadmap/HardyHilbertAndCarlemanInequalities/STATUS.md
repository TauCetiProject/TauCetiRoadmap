<!--tauceti-status:v1 {"roadmap":"HardyHilbertAndCarlemanInequalities","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"strictness of the integral theorem, the series theorem (§1.3), the multilinear and reversed forms","state":"partial"},{"id":"Layer 2","remaining":"series best constant, weighted and Copson forms; all integral forms of §2.2 and the derivative form of §2.3","state":"partial"},{"id":"Layer 3","remaining":"the Hilbert kernel constant π / sin(π/p), then the integral and series inequalities","state":"untouched"},{"id":"Layer 4","remaining":"the best constant e (carleman_sharp) and Knopp's integral inequality","state":"partial"},{"id":"Layer 5","remaining":"Muckenhoupt sufficiency with constant 4A, the sharp bound for p = q, the exact norm from L¹","state":"partial"},{"id":"Layer 6","remaining":"equality cases of Opial's inequality and Beesack's weighted form","state":"partial"}],"readme_sha":"eb4c9502df489a362e0d4937b4f41bbc573b44bd1a189dd128b598eb32e38e46","roadmap":"HardyHilbertAndCarlemanInequalities","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HardyHilbertAndCarlemanInequalities

This file documents the status of the HardyHilbertAndCarlemanInequalities roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished, but five of the six have begun: Carleman's inequality, Hardy's inequality for series, Opial's inequality and the Bihari–LaSalle inequality are proved, and Layer 1's kernel theorem holds in its non-strict integral form. Strictness and series forms in Layer 1, every best constant, all of Hilbert's inequality (Layer 3), the integral forms of Hardy's inequality, Knopp's inequality and the sufficiency half of the Muckenhoupt criterion have not begun.

### Named results

- **Carleman's inequality** — a nonzero sequence with ∑ aₙ < ∞ satisfies ∑ (a₀ ⋯ aₙ)^(1/(n+1)) < e ∑ aₙ, derived from [Pólya's bound](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Carleman.html#TauCeti.carleman_le_tsum_one_add_inv_pow) with coefficients (1 + 1/(n+1))^(n+1) ([`carleman_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Carleman.html#TauCeti.carleman_lt)).
- **Hardy's inequality for series, strict form** — for p > 1 and a nonzero sequence with finite ∑ aₙ^p, the averages satisfy ∑ ((a₀ + ⋯ + aₙ)/(n+1))^p < (p/(p−1))^p ∑ aₙ^p ([`tsum_hardy_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy.html#TauCeti.tsum_hardy_lt)); the [finite-section form](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy.html#TauCeti.sum_range_hardy_le) is proved by Elliott's telescoping argument.
- **The operator bound for kernels homogeneous of degree −1** — ∫₀^∞ (∫₀^∞ K(x, y) f(x) dx)^p dy ≤ k^p ∫₀^∞ f^p, Hardy–Littlewood–Pólya's Theorem 319 (b), with the bilinear form (a) and the transposed form (c) alongside ([`lintegral_rpow_lintegral_kernel_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/HomogeneousKernel.html#TauCeti.lintegral_rpow_lintegral_kernel_le)).
- **Opial's inequality** — an absolutely continuous f with f(0) = f(h) = 0 satisfies ∫₀^h |f f′| ≤ (h/4) ∫₀^h f′², from the [one-endpoint form](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Opial.html#TauCeti.opial_half) ([`opial`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Opial.html#TauCeti.opial)).
- **The Bihari–LaSalle inequality** — the nonlinear Grönwall bound for u ≤ k + ∫ f w(u), with [Osgood's uniqueness criterion](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Bihari.html#TauCeti.eq_zero_of_le_integral_of_not_integrableOn_inv) as its k = 0 consequence ([`bihari`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Bihari.html#TauCeti.bihari)).

### Notable definitions and infrastructure

- [`kernelConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/HomogeneousKernel.html#TauCeti.kernelConstant), the constant k = ∫₀^∞ K(x, 1) x^(−1/p) dx, with its [second form](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/HomogeneousKernel.html#TauCeti.kernelConstant_eq_lintegral_one_left) in the other variable; evaluating it is now the main step between a measurable kernel and its Lᵖ bound, as the Hardy kernel (p/(p−1)) and 1/max(x, y) (p + q) already show.
- [Inversion on the half-line](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Lebesgue/InvIoi.html#MeasureTheory.setLIntegral_Ioi_comp_inv), ∫⁻ over (0, ∞) of f(1/y) equals ∫⁻ x⁻² f(x), the substitution behind the second form of the constant.
- A [norming lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Duality.html#AEMeasurable.eLpNorm_le_of_forall_lintegral_mul_le) bounding the Lᵖ norm of a nonnegative function through its integrals against test functions in Lᵖ′, which landed with the [necessity of the Muckenhoupt condition](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/WeightedHardy.html#TauCeti.muckenhouptConst_le).

### Roadmap coverage

Every layer except Layer 3 is partial and Layer 3 is untouched. Layer 1 has §1.1 and the non-strict integral theorem of §1.2, but not its strictness, the series theorem of §1.3, or the multilinear and reversed forms of §1.4. Layer 2 has the finite-section and strict series inequalities of §2.1, but no best constant, weighted series or Copson inequality, and nothing of §2.2 (integrals with power weights, Riemann–Liouville, the reversed inequality) or §2.3 (derivatives). Layer 4 has Pólya's bound and Carleman's inequality; its best constant and Knopp's integral form are open. Layer 5 has only the necessity half of the Muckenhoupt criterion. Layer 6 has Opial's inequality in both forms, Bihari–LaSalle and Osgood's criterion; the two equality cases of Opial and Beesack's weighted form remain.

## The frontier

- **Hilbert's inequality for integrals** — evaluate the Hilbert kernel's constant as π / sin(π/p) from Tau Ceti's second beta integral and the reflection formula; the non-strict inequality is then the bilinear kernel theorem, while the strict form waits on strictness in §1.2.
- **Strictness and the series form of the kernel theorem** — the equality analysis in Hölder (§1.2) and the series theorem under decreasing weighted sections (§1.3); together they gate Hilbert's inequality for series.
- **Weighted Hardy inequalities for integrals** — the power-weight forms of §2.2 follow from the operator bound for the kernel y^(ε−1) x^(−ε) 1_{x ≤ y}; they in turn give Hardy's inequality for derivatives in §2.3.
- **Best constants for Hardy and Carleman** — show (p/(p−1))^p and e cannot be lowered, using the truncated sequences (n+1)^(−1/p) and 1/(n+1).
- **Sufficiency of the Muckenhoupt condition** — the bound ‖T f‖_q ≤ 4A ‖f‖_p by Sawyer's dyadic argument, then the sharp constant for p = q and the exact norm from L¹.
