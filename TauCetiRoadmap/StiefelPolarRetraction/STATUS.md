<!--tauceti-status:v1 {"roadmap":"StiefelPolarRetraction","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Li's rectangular bound 2.2, the Frobenius form 2.3, and the p \u003c n case of the Stiefel instance 2.5","state":"partial"},{"id":"Layer 3","remaining":"the stated pullback constant (L + G)/2 (polar_pullback_le) and the rate sum_sq_norm_rgrad_le with polarStepSeq","state":"partial"},{"id":"Layer 4","remaining":"the Newton–Schulz pullback bound ns_pullback_le (4.2)","state":"partial"},{"id":"Layer 5","remaining":"the pairing identity of 5.1, nsDescentSeq with feasibility 5.2, and the rate 5.3","state":"partial"}],"readme_sha":"8b20dcc7d0d5d3fb8899c8f5b34256a06f2b57f135425733511c37e83c2da706","roadmap":"StiefelPolarRetraction","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: StiefelPolarRetraction

This file documents the status of the StiefelPolarRetraction roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the polar retraction at matrix level has its formula and both distance constants. Layers 2 to 5 are partial, and none of the three headline theorems is yet stated in its final form.

### Named results

- **The two constants of the polar retraction**: let `X` have orthonormal columns, let `Z` be tangent at `X`, and let `R` be the polar factor of `X + Z`. Then `‖R − X‖_F ≤ ‖Z‖_F`, and `‖R − X − Z‖ ≤ ½ ‖Z‖²` in both the Frobenius and the operator norm. ([`Matrix.frobenius_norm_polarFactor_add_sub_le_of_tangent`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel/Distance.html#Matrix.frobenius_norm_polarFactor_add_sub_le_of_tangent)).
- **Li's perturbation bound for the polar factor**: for maps between spaces of equal dimension and every unitarily invariant seminorm `N`, `N(U_A − U_B) ≤ 2/(σₙ + σ̃ₙ) · N(A − B)`. The bound is attained at two isometric equivalences, and a one-sided form also landed ([`TauCeti.UnitarilyInvariantSeminorm.map_polarFactor_sub_le_of_finrank_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Perturbation.html#TauCeti.UnitarilyInvariantSeminorm.map_polarFactor_sub_le_of_finrank_eq)). Its Stiefel consequence is that the square polar retraction is [1-Lipschitz in the tangent vector](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel/Perturbation.html#Matrix.map_toEuclideanLin_polarFactor_add_sub_polarFactor_add_le_of_tangent).
- **Newton–Schulz keeps the polar retraction**: if `‖Z‖_op < √2`, every Newton–Schulz iterate of `X + Z` has polar factor `R`, and the bound `√2` is sharp. After at least one step, the iterate lies within `(3/8) ‖Z‖_op² ‖Z‖_F²` of `R`, a better constant than the README's `(2 + √3)/8` ([`Matrix.polarFactor_newtonSchulz_iterate_add_of_tangent`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel/NewtonSchulz.html#Matrix.polarFactor_newtonSchulz_iterate_add_of_tangent)).
- **The Newton–Schulz defect inequality**: when `‖A‖_op² ≤ 8`, the Gram defect after one step is at most the square of the defect before it. This is the non-strict form of the inequality Su and Huang quote from Higham and Schreiber ([`Matrix.frobenius_norm_one_sub_transpose_newtonSchulz_mul_self_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/NewtonSchulz.html#Matrix.frobenius_norm_one_sub_transpose_newtonSchulz_mul_self_le)).
- **The stationarity measure**: at a point, `½ ‖grad‖_F² ≤ ‖skew(G Xᵀ)‖_F² ≤ ‖grad‖_F²`. It lets the Layer 5 rate control the Riemannian gradient ([`Matrix.frobenius_norm_skew_mul_transpose_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Stiefel/Gradient.html#Matrix.frobenius_norm_skew_mul_transpose_sq_le)).

### Notable definitions and infrastructure

- **The standing cost hypotheses** [`TauCeti.SmoothOnOpBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SmoothOnOpBall.html#TauCeti.SmoothOnOpBall) live on the operator-norm unit ball [`TauCeti.opUnitBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OpUnitBall.html#TauCeti.opUnitBall). They come with the descent lemma, the mean value bound, and the Boumal–Absil–Cartis lemma that turns retraction constants `α`, `β` into a [pullback constant](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SmoothOnOpBall.html#TauCeti.SmoothOnOpBall.le_add_trace_add_mul_sq).
- **The bridge from Newton–Schulz to odd steps** [`Matrix.oddStep_cubicCoeffs`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/NewtonSchulz.html#Matrix.oddStep_cubicCoeffs) identifies `A ↦ ½ A (3 − Aᵀ A)` with the odd step with cubic coefficients. With it, the spectral theory of odd iterations applies to the roadmap's `nsStep`.
- **The polar factor at a tangent step** is [`R = (X + Z)(1 + Zᵀ Z)^(-1/2)`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel/Basic.html#Matrix.polarFactor_add_eq_mul_inv_sqrt_of_tangent), with singular values `√(1 + sᵢ²)`. Every exact distance computation starts from it.

### Roadmap coverage

Layer 1 is done. All of 1.1 is in, and the nearest-point property comes from Tau Ceti's [`LinearMap.frobenius_sub_polarFactor_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/NearestIsometry.html#LinearMap.frobenius_sub_polarFactor_le), as the README allows.

Layer 2 is partial: 2.1, 2.4 and the square case of 2.5 are proved. The rectangular bound 2.2, the Frobenius form 2.3 and the `p < n` case of 2.5 are absent from the tree index.

Layer 3 is partial. The polar pullback is [proved](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel/Pullback.html#TauCeti.SmoothOnOpBall.apply_polarFactor_add_le_of_tangent) with `(L/2) ‖R − X‖²` not yet bounded by `(L/2) ‖Z‖²`. The constant `(L + G)/2` is not stated, and the rate 3.2 is not stated.

Layer 4 is partial: 4.1 is done, and the pullback bound 4.2 is open.

Layer 5 is partial. Two parts of 5.1 are in: the tangency of `W Y`, and the contraction and defect bound for one step. Target 5.4 is done. The pairing identity of 5.1, feasibility 5.2 and the rate 5.3 are not in the index.

## The frontier

- **The pullback constant `L + G` (3.1)**: state `f(R) ≤ f(X) + ⟪∇f(X), Z⟫ + ((L + G)/2) ‖Z‖_F²`. It follows from the existing polar pullback and 1.2.
- **The rate of polar gradient descent (3.2)**: define `polarStepSeq` and telescope the 3.1 bound with `Z = −η grad_k`. The tangency of `grad_k` and the pairing `⟪∇f(X), grad⟫ = ‖grad‖_F²` still have to be written.
- **The Newton–Schulz pullback (4.2)**: combine 3.1 with the [mean value bound on the ball](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/SmoothOnOpBall.html#TauCeti.SmoothOnOpBall.abs_sub_le) and the quartic Frobenius bound.
- **The infeasible iteration (5.2, 5.3)**: define `nsDescentSeq` and prove the pairing `⟪∇f(Y), W Y⟫ = ⟪skew(∇f(Y) Yᵀ), W⟫`. Then induct with the one-step defect bound to get `D_k ≤ 4 (η G)⁴`, and sum for the rate. Whether the landed defect bound has the exact `(D + ‖Z‖_F²)²` shape is not visible here.
- **Li's rectangular bounds (2.2, 2.3)**: these need the extra term for the component orthogonal to the range, and they give the `p < n` Stiefel constants `2` and `√2`.
