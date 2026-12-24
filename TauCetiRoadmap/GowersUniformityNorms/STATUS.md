<!--tauceti-status:v1 {"roadmap":"GowersUniformityNorms","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"§1.4: triangle inequality, homogeneity, L^(2^k) bound, cut-norm control, definiteness, invariance under coordinate maps; k = 2 and tensor checks","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5167d187369c0cd3a3e80e00422659a60b0d2203feba94c0a13e7a0a12c32af4","roadmap":"GowersUniformityNorms","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: GowersUniformityNorms

This file documents the status of the GowersUniformityNorms roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete. Layer 1 has its definitions, its inductive formula and the Gowers–Cauchy–Schwarz inequality, but none of the §1.4 norm properties except permutation invariance. Directional box norms, Gowers norms and everything built on them (Layers 2 to 7) have not begun.

### Named results

- **The Gowers–Cauchy–Schwarz inequality for box norms** — in positive dimension, for a cube-indexed family of functions in `L^{2^k}` on a finite product of probability spaces, `‖boxInner μ F‖ ≤ ∏_ω boxNorm μ (F ω)` ([`norm_boxInner_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/CauchySchwarz.html#TauCeti.MeasureTheory.norm_boxInner_le); Green–Tao 2010, Lemma B.2). The triangle inequality, cut-norm control and definiteness of §1.4 all depend on it.
- **The inductive formula for box norms** — the `2^(k+1)`-th power of a box norm is the average, over pairs of first coordinates `(a, a')`, of the `2^k`-th power of the box norm of `y ↦ F(a, y) · conj F(a', y)` in the remaining coordinates ([`boxNorm_pow_eq_integral_boxNorm_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxNorm_pow_eq_integral_boxNorm_pow); Green–Tao 2010, (B.2)). It has a [mixed form](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/CauchySchwarz.html#TauCeti.MeasureTheory.integral_boxNorm_mul_conj_pow_le) for two functions `f` and `g`, which is an inequality.
- **Hölder's inequality for products over the cube** — if each `v_ω` preserves measure and each `F_ω` lies in `L^{2^k}`, then the integral of the norm of `∏_ω conjPow ω (F_ω ∘ v_ω)` is at most `∏_ω ‖F_ω‖_{L^{2^k}}` ([`integral_norm_prod_conjPow_comp_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/Integrability.html#TauCeti.DiscreteCube.integral_norm_prod_conjPow_comp_le)). It has versions for boxes, Gowers cubes and directional cubes.
- **Permutation invariance of box norms** — permuting the coordinate spaces together with their measures preserves the box norm ([`boxNorm_perm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/Permutation.html#TauCeti.MeasureTheory.boxNorm_perm)). The Cauchy–Schwarz induction uses it.
- **Uniqueness of invariant probability measures** — two left-invariant probability measures on a measurable group are equal ([`isAddLeftInvariant_eq_of_isProbabilityMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.Measure.isAddLeftInvariant_eq_of_isProbabilityMeasure)). Negation invariance, absorption of convolution and preservation by surjective homomorphisms all follow from it. Alongside it is the [change of variables for cubes](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.measurePreserving_add_comp_prod_sub) that Layer 2's alternative formula needs.

### Notable definitions and infrastructure

- **The box inner product and box norm** — [`boxInner`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxInner) averages the conjugated product of a cube-indexed family over a random box, and [`boxNorm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/BoxNorm.html#TauCeti.MeasureTheory.boxNorm) is the `2^k`-th root of its real part on a constant family. Layer 2 will define directional box norms as averages of these.
- **The cube operations** [`conjPow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.conjPow), [`shift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.shift) and [`select`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.select). Each has a rule for splitting off the first coordinate. Vertex parity is Mathlib's Hamming weight, and exactly [`2^(k-1)` vertices have even weight](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming.html#TauCeti.natCard_even_hammingNorm).
- **The finite-group bridge** — integrating against the uniform measure on a finite group [is the average](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Finite/Basic.html#TauCeti.Probability.integral_uniformOn_univ_eq_expect) `𝔼 x, f x`, so the measure-theoretic results specialise to finite combinatorics.

### Roadmap coverage

Layer 0 is done: the cube combinatorics of §0.1, including the even-weight count, the measured-group facts of §0.2 and the Hölder integrability of §0.3. Layer 1 is partial. Three sections are in place: §1.1, §1.2 (except its `k = 2` finite check) and §1.3. In §1.4 only permutation invariance has landed. A search of the tree finds none of these: the triangle inequality, homogeneity, conjugation invariance, the `L^{2^k}` bound, cut-norm control, definiteness for `k ≥ 2`, invariance under measure-preserving coordinate maps, or the tensor-product check. Layers 2 to 7 are untouched. The tree has no directional box norm, Haar direction, multiplicative derivative, Gowers norm or relative Gowers norm.

## The frontier

- **Norm properties and cut-norm control (§1.4)** — the triangle inequality (by multilinear expansion and Gowers–Cauchy–Schwarz on each term), homogeneity, conjugation invariance, `boxNorm ≤ ‖F‖_{L^{2^k}}`, the cut-norm bound and definiteness for `k ≥ 2`. Nothing blocks any of them now.
- **Directional box norms (§2.1–2.2)** — define `dirBoxInner` as an average of `boxInner`. Its Gowers–Cauchy–Schwarz inequality is the box-norm inequality applied for each `x`, followed by Hölder in `x`, and both pieces are available.
- **Multiplicative derivatives (§3.1)** — these depend only on §0.1, which is complete. `mulDeriv` and the product formula for iterated derivatives could be developed alongside Layer 1.
- **The Layer 1 checks** — the `k = 2` finite formula of §1.2, the tensor-product formula `boxNorm_tensor`, and the examples showing that `k = 1` is not definite.
- **Haar directions (§2.3)** — the alternative formula needs §2.1 and the change of variables for cubes, which is already in place.
