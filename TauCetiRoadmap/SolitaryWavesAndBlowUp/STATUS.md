<!--tauceti-status:v1 {"roadmap":"SolitaryWavesAndBlowUp","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Strauss's lemma and radial compactness, vanishing/nonvanishing, concentration-compactness, C² functionals, H¹ solutions (§1.1, §1.3–§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything except the algebraic lemma of §5.5: L₊ and L₋, ground-state substitution, negative eigenvalue, kernel, coercivity, generalized kernel","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ca0eab74e6139700ac1126c3ef28faf57e8e91e3b44400f755f014a00cd1a542","roadmap":"SolitaryWavesAndBlowUp","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SolitaryWavesAndBlowUp

This file documents the status of the SolitaryWavesAndBlowUp roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two self-contained lemmas have landed: the Brezis–Lieb lemma, which completes §1.2 of Layer 1, and the algebraic constrained-positivity lemma of §5.5. Nothing else in the roadmap has begun: no ground state, no sharp inequality, no linearized operator, no stability or blow-up theorem.

### Named results

- **The Brezis–Lieb lemma** — for `0 < p`, a sequence bounded in `Lᵖ` that converges almost everywhere to `f` satisfies `∫ ||f_n|^p − |f_n − f|^p − |f|^p| → 0`, and so `‖f_n‖_p^p − ‖f_n − f‖_p^p → ‖f‖_p^p`. This is the tool that splits the potential energy of a sequence that loses compactness. See [`tendsto_integral_abs_norm_rpow_sub_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/BrezisLieb.html#TauCeti.tendsto_integral_abs_norm_rpow_sub_sub) and its integrated form [`tendsto_integral_norm_rpow_sub_integral_norm_sub_rpow`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/BrezisLieb.html#TauCeti.tendsto_integral_norm_rpow_sub_integral_norm_sub_rpow).
- **Constrained positivity of symmetric forms** — if a symmetric form `B` is nonnegative on the orthogonal complement of a vector `e` and `ℓ = B(h, ·)`, then on `ker ℓ` the form vanishes only on the radical when `B(h, h) < 0` and only on the radical plus `ℝh` when `B(h, h) = 0`, while it takes a negative value when `B(e, e) < 0 < B(h, h)`. This is the algebraic step behind coercivity of `L₊` and both abstract stability and instability theorems. See [`apply_self_eq_zero_iff_mem_ker_of_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.apply_self_eq_zero_iff_mem_ker_of_apply_self_neg), [`apply_self_eq_zero_iff_mem_ker_sup_span_of_apply_self_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.apply_self_eq_zero_iff_mem_ker_sup_span_of_apply_self_eq_zero) and [`exists_apply_eq_zero_and_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.exists_apply_eq_zero_and_apply_self_neg).

### Notable definitions and infrastructure

- **The elementary Brezis–Lieb inequality** — `‖a + b‖^p` differs from `‖b‖^p` by at most `((1 + δ)^p − 1)‖b‖^p + (1 + δ⁻¹)^p‖a‖^p`. This is the pointwise estimate that makes dominated convergence work in the lemma above ([`abs_norm_add_rpow_sub_norm_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Bounds.html#TauCeti.abs_norm_add_rpow_sub_norm_rpow_le)).
- **The Minkowski form's radical** — it is trivial in every dimension ([`ker_minkowskiForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Minkowski.html#TauCeti.ker_minkowskiForm)). Worked examples use it to realise all three cases of the constrained-positivity lemma, generalising the roadmap's `2 × 2` check.

### Roadmap coverage

Layer 1 is partial: the Brezis–Lieb lemma (§1.2) is done. Strauss's radial lemma and radial compactness (§1.1), vanishing and nonvanishing (§1.3), concentration-compactness (§1.4), the `C²` regularity of the functionals (§1.5) and the properties of `H¹` solutions (§1.6) are not started. Layer 5 is partial only in the narrow sense that the algebraic lemma of §5.5 is proved. The linearized operators, the ground-state substitution, the negative eigenvalue and kernel of `L₊`, the application of §5.5 to `L₊`, and the generalized kernel are all untouched. Layers 2, 3, 4, 6, 7 and 8 are untouched: the stationary equation, the sharp Gagliardo–Nirenberg inequality, uniqueness of `Q_ω`, orbital stability, blow-up and Merle's theorem.

## The frontier

- **The abstract stability theorem (§6.2).** Its proof needs only the §5.5 lemma, now available, together with weak compactness and the reflexivity of Hilbert spaces. It does not need any of the NLS-specific layers, which enter only in its check for radial solutions. The abstract instability theorem (§7.4) uses the third case of the same lemma, but also needs §6.2.
- **Vanishing and nonvanishing (§1.3).** These are the other input, with the Brezis–Lieb lemma, to the existence of optimizers (§3.2). They need the Gagliardo–Nirenberg inequality without best constant from NonlinearSchrodingerEquations §3.2, and the compactness theorems of §1.1.
- **Strauss's lemma and radial compactness (§1.1).** These are prerequisites for §1.3 and §1.4. They rest on Tau Ceti's local compactness and on weak compactness of bounded sequences in `H¹` from the VariationalMethods supplier contract.
- **The functionals on `H¹` (§1.5).** This means `C²` regularity of the potential energy `N`, with its derivative formulas. It needs the `C¹` power nonlinearity and the Sobolev embedding of NonlinearSchrodingerEquations §3.1–§3.2.
- **Coercivity of `L₊` (§5.5, application).** The algebraic lemma is ready, but applying it needs the ground state `Q_ω` (§4.5) and §§5.1–5.4, so this is distant.
