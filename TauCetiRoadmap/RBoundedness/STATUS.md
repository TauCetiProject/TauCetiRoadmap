<!--tauceti-status:v1 {"roadmap":"RBoundedness","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"diagonal_lift: the α⁺α⁻ bound for all length-n diagonals; only the product-randomized array estimate is in","state":"partial"},{"id":"Layer 2","remaining":"lattice square-function comparisons and PowerTest (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"K-convex duality and interpolation (§3.1); Hilbert tensor extensions, phase conditional expectations, ball averages (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"weighted extrapolation and radial_family; weight-selection equivalences built on the minimax theorem","state":"partial"},{"id":"Layer 5","remaining":"integral means from type and cotype (§5.2) and critical Lorentz estimates (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"variation multipliers (§6.1); rectangles and grids (§6.2); dyadic multipliers (§6.3); necessity (§6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"43e55a03cfd334ffe7634a5011e8d6b4f05f66117b4af4a85eabfd5e52abd1c0","roadmap":"RBoundedness","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: RBoundedness

This file documents the status of the RBoundedness roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite tests of Layer 1 are in place, and so are the geometric characterisations of Layer 2 except for lattice square functions. These include Kwapień's theorem that R-bounded operator balls characterise Hilbert space, and the full comparison of γ- and R-bounds. Layers 3 to 6 are genuinely partial: §3.2 and §§5.1 and 5.4 are complete, and Layer 6 has only its interval projections. Layer 7 has not begun.

### Named results

- **Kwapień's characterisation of Hilbert space** — for sign or phase coefficients, the closed unit ball of the operators on a Banach space X is R-bounded exactly when X is isomorphic to a Hilbert space ([`unit_familyBound_closedBall_lt_top_iff_exists_hilbert_equiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Hilbert.html#TauCeti.RBounded.unit_familyBound_closedBall_lt_top_iff_exists_hilbert_equiv)). The Gaussian bound of the ball [bounds the Hilbertian distortion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Hilbert.html#TauCeti.RBounded.exists_hilbert_equiv_of_gaussian_familyBound_closedBall).
- **R-bounded translations** — on Lᵖ(μ; X) with X nonzero, the translations are R-bounded exactly when p = 2 and X is Hilbertian ([`unit_familyBound_translations_lt_top_iff_exists_hilbert_equiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Translation.html#TauCeti.RBounded.unit_familyBound_translations_lt_top_iff_exists_hilbert_equiv)).
- **Uniform bounds versus type and cotype** — every uniformly bounded family between nonzero spaces is R-bounded at moment two exactly when the source has cotype two and the target type two ([`forall_familyBound_two_lt_top_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/TypeCotype.html#TauCeti.RBounded.forall_familyBound_two_lt_top_iff)).
- **γ-bounds versus R-bounds** — Gaussian bounds control R-bounds when the source has finite cotype ([`eLpNorm_one_mul_familyBound_le_of_cot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/FiniteCotype.html#TauCeti.RBounded.eLpNorm_one_mul_familyBound_le_of_cot_le)). Conversely, the implication for all families into a fixed nonzero space [forces finite cotype](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/FiniteCotype.html#TauCeti.RBounded.forall_familyBound_two_lt_top_iff_exists_cot_lt_top).
- **Maximum principle for holomorphic ranges** — on sectors, strips and bounded domains, the R-bound of a holomorphic range is attained on the boundary ([`familyBound_image_setOf_abs_arg_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Holomorphic/Basic.html#TauCeti.RBounded.familyBound_image_setOf_abs_arg_lt)). Sampling estimates along translates are proved on [strips](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Holomorphic/Sampling.html#TauCeti.RBounded.familyBound_image_setOf_abs_im_le_le) and sectors.

### Notable definitions and infrastructure

- **The family bound** ([`familyBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Basic.html#TauCeti.RBounded.familyBound)) is the supremum of finite test ratios for any coefficient law and any pair of moments. One definition therefore covers R-, γ- and phase bounds. It equals [the supremum of the norms of the finite diagonals](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/FiniteDiagonal.html#TauCeti.RBounded.familyBound_eq_iSup_eNorm_finiteDiagonal).
- **Multiplier operator families** ([`multiplierOperators`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Algebra.html#TauCeti.multiplierOperators)) are the operators on Lᵖ realising symbols from a given set. Layer 6 is phrased in terms of them, and limits of symbols [preserve their bounds](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Family.html#TauCeti.familyBound_multiplierOperators_le).
- **Integral means** ([`integralMeans`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Integral.html#TauCeti.RBounded.integralMeans)) integrate an operator field against weights in a unit ball of Lᵃ. They are the family that Layers 5 and 7 study.

### Roadmap coverage

- **Layer 1** is partial.
  - §§1.1 and 1.3 are done, and §1.2 has the reduction to distinct operators and the diagonal-norm identity.
  - For `diagonal_lift`, the tree has only [an array estimate under product randomization](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Diagonal.html#TauCeti.RBounded.doubleNorm_apply_le). The α⁺α⁻ bound for the family of all length-n diagonals was not found.
- **Layer 2** is partial. §§2.1 and 2.2 are done. §2.3 has the scalar Lᵖ-to-L^q square-function comparison, but not the lattice comparisons or `PowerTest`.
- **Layer 3** is partial.
  - §3.2 is done.
  - §3.1 has biduals and [weak-star closure](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/WeakLimit.html#TauCeti.RBounded.familyBound_weakStarOperatorClosure), but neither the duality bound with the K-convexity constant nor interpolation.
  - §3.3 has pointwise multipliers, positive and kernel domination, and the real-sign conditional expectations. It lacks Hilbert tensor extensions, the phase conditional expectations and ball averages.
- **Layer 4** is partial: only Kneser's minimax theorem and radial-envelope domination are in.
- **Layer 5** is partial. §§5.1 and 5.4 are done, and §§5.2–5.3 are untouched.
- **Layer 6** is partial. §6.1 has interval projections bounded by the Hilbert-transform constant and constant operators on intervals. The variation estimate is missing, and so are §§6.2–6.4.
- **Layer 7** is untouched.

## The frontier

- **Lattice square functions (§2.3).** `real_lattice_bounds`, `complex_lattice_bounds` and `PowerTest` remain. The lattice Khintchine–Maurey estimates of TypeCotype appear in the tree. Both `radial_family` (§4.1) and weight selection (§4.2) need these results.
- **Diagonal lift (§1.2).** What remains is to deduce α⁺(p,X)α⁻(p,Y)Rₚ(S) for all length-n diagonals from the array estimate. §6.3 depends on it.
- **Variation multipliers (§6.1).** The interval projections are in. What remains is the disk gauge, BV symbols and the bound M h Rₚ(D). §§6.2–6.3 build on it, and rectangle projections already have a phase-randomized estimate in the tree ([`randomized_rectangleProjection_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Rectangle/Randomized.html#TauCeti.FourierMultiplierBound.randomized_rectangleProjection_le)).
- **Duality and tensor extensions (§§3.1, 3.3).** Four results remain: the K-convex duality bound, interpolation of families, Hilbert tensor extensions, and the phase and ball-average conditional expectations.
- **Integral means from type and cotype (§§5.2–5.3).** These are not begun. They need §3.1's duality, and Layer 7 depends on them.
