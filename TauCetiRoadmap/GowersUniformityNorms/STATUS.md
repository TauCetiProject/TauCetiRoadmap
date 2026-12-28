<!--tauceti-status:v1 {"roadmap":"GowersUniformityNorms","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"only the checks: the k = 2 finite expectation formula, boxNorm_tensor, and the Fin 2 examples","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3988b0df0ed280d7fe0de264b12eb83465a060baecdeb1a922aea107b014c6b6","roadmap":"GowersUniformityNorms","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: GowersUniformityNorms

This file documents the status of the GowersUniformityNorms roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete, and every theorem of Layer 1 is proved: box norms on products of probability spaces have their inductive formula, Gowers–Cauchy–Schwarz, the norm properties, cut-norm control and definiteness. Only Layer 1's checks remain there. Directional box norms, Gowers norms and everything built on them (Layers 2 to 7) have not begun.

### Named results

- **The Gowers–Cauchy–Schwarz inequality for box norms** — in positive dimension, for a cube-indexed family in `L^{2^k}` on a finite product of probability spaces, the box inner product is bounded by the product of the box norms of the family ([`norm_boxInner_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/CauchySchwarz.html#TauCeti.MeasureTheory.norm_boxInner_le); Green–Tao 2010, Lemma B.2).
- **The triangle inequality for box norms** — `‖F + F'‖_□ ≤ ‖F‖_□ + ‖F'‖_□` in `L^{2^k}`. It is proved by expanding the inner product multilinearly ([`boxInner_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxInner_add)) and applying Gowers–Cauchy–Schwarz to each term ([`boxNorm_add_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/Seminorm.html#TauCeti.MeasureTheory.boxNorm_add_le)).
- **Cut-norm control** — `‖∫ F ∏_j u_j‖ ≤ ‖F‖_□` for 1-bounded `u_j` that do not depend on the `j`-th coordinate ([`norm_integral_mul_prod_le_boxNorm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/CutNorm.html#TauCeti.MeasureTheory.norm_integral_mul_prod_le_boxNorm); Green–Tao 2010, (B.7)).
- **Definiteness of box norms** — in dimension at least two, the box norm of a function in `L^{2^k}` vanishes exactly when the function is zero almost everywhere ([`boxNorm_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/CutNorm.html#TauCeti.MeasureTheory.boxNorm_eq_zero_iff)).
- **The inductive formula for box norms** — the `2^(k+1)`-th power of a box norm is the average, over pairs of first coordinates `(a, a')`, of the `2^k`-th power of the box norm of `y ↦ F(a, y) · conj F(a', y)` ([`boxNorm_pow_eq_integral_boxNorm_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxNorm_pow_eq_integral_boxNorm_pow); Green–Tao 2010, (B.2)).

### Notable definitions and infrastructure

- **The box inner product and box norm** — [`boxInner`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxInner) averages the conjugated product of a cube-indexed family over a random box, and [`boxNorm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxNorm) is the `2^k`-th root of its real part on a constant family. Layer 2's directional box norms are to be averages of these, so the whole seminorm package is ready to be applied for each base point.
- **Hölder's inequality for products over the cube** — [the bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/Integrability.html#TauCeti.DiscreteCube.integral_norm_prod_conjPow_comp_le) of `∫ ‖∏_ω conjPow ω (F_ω ∘ v_ω)‖` by `∏_ω ‖F_ω‖_{L^{2^k}}` for measure-preserving `v_ω`. It has versions for boxes, Gowers cubes and directional cubes, which makes every cube integral in Layers 2 and 3 absolutely convergent.
- **Uniqueness of invariant probability measures** — two left-invariant probability measures on a measurable group [are equal](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.Measure.isAddLeftInvariant_eq_of_isProbabilityMeasure). Negation invariance and absorption of convolution follow from it, and it comes with the [change of variables for cubes](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.measurePreserving_add_comp_prod_sub) that Layer 2's alternative formula needs.

### Roadmap coverage

Layer 0 is done. Every theorem of Layer 1 has landed, so it lacks only its checks: §1.1 and §1.3 are complete, and §1.4 has the triangle inequality, homogeneity, conjugation invariance, the `L^{2^k}` bound and the bound for bounded functions. It also has cut-norm control, definiteness for `k ≥ 2`, and invariance under measure-preserving coordinate maps and permutations. The tree still lacks the `k = 2` expectation formula for finite sets in §1.2. A general-dimension measure-theoretic analogue [is there](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxInner_const_eq_integral_norm_sq). Also missing are the tensor-product formula `boxNorm_tensor` and the two `Fin 2` examples. Layers 2 to 7 are untouched. A search of the tree finds no directional box norm, Haar direction, multiplicative derivative, Gowers norm, relative Gowers norm or cubes of a finite set.

## The frontier

- **Directional box norms (§2.1–2.2)** — define `dirBoxInner` as the `μ`-average of `boxInner` over base points. The inequality `norm_dirBoxInner_le`, the triangle inequality and the `L^{2^k}` bound then follow from Layer 1 for each base point, together with Hölder in that point. Both inputs are in place.
- **Multiplicative derivatives (§3.1)** — `mulDeriv` and the product formula for iterated derivatives depend only on the completed §0.1, and could proceed in parallel with Layer 2.
- **Haar directions (§2.3)** — `IsHaarDirection` and the alternative formula need §2.1. The change of variables for cubes they rely on already exists.
- **The Layer 1 checks** — the `k = 2` expectation formula for finite sets, `boxNorm_tensor` for `k ≥ 2`, and the examples showing that `k = 1` is not definite and that `‖F‖_□ = 1` while `∫ F = 0` for `(−1)^{x+y}`.
- **Smoothing the directions (§2.4)** — `dirBoxNorm_conv_le` needs §2.2's inductive formula and permutation invariance. It is the step that §3.5 uses to compare Gowers norms with directional box norms.
