<!--tauceti-status:v1 {"roadmap":"ConditioningAndPerturbation","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"81d917004b75300f7610e6fbd4aabf683febcbb7399e8ee0fd821dbd806da50b","roadmap":"ConditioningAndPerturbation","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: ConditioningAndPerturbation

This file documents the status of the ConditioningAndPerturbation roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. Every numbered target in the README is proved: the linear-system and distance-to-singularity bounds, both backward-error formulas, the three eigenvalue inclusion theorems, and both simple-eigenvalue results, including the first-order perturbation formula. What remains are two consequences or remarks that the README records without numbering them.

### Named results

- **First-order perturbation of a simple eigenvalue** — if `λ` is a simple eigenvalue of a complex matrix `A`, with right eigenvector `x` and left eigenvector `yᴴ`, the eigenvalue branch of `A + tE` through `λ` is analytic at `0` with derivative `yᴴ E x / yᴴ x`. A [version along any analytic curve of matrices](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Perturbation.html#Matrix.exists_analyticAt_eigenvalue_hasDerivAt) and a [Rayleigh-quotient form for normal matrices](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Perturbation.html#Matrix.exists_eigenvalue_branch_hasDerivAt_of_isStarNormal) accompany it ([`Matrix.exists_eigenvalue_branch_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Perturbation.html#Matrix.exists_eigenvalue_branch_hasDerivAt)).
- **The Bauer–Fike theorem** — if `V` carries the coordinate vectors of `ℓ^p` to eigenvectors of `A`, every spectral point of `A + Δ` lies within `‖V‖ ‖V⁻¹‖ ‖Δ‖` of an eigenvalue of `A`. A [residual form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul) also holds ([`ContinuousLinearMap.exists_norm_sub_le_cond_mul_norm_of_mem_spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_le_cond_mul_norm_of_mem_spectrum)).
- **The Gastinel–Kahan theorem** — on a nonzero Banach space, the perturbations that make an invertible `A` non-invertible have norms with greatest lower bound `‖A⁻¹‖⁻¹`. In finite dimension the bound [is attained](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/DistanceToNonunits.html#ContinuousLinearMap.isLeast_norm_of_not_isUnit_add) ([`ContinuousLinearMap.isGLB_norm_of_not_isUnit_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/DistanceToNonunits.html#ContinuousLinearMap.isGLB_norm_of_not_isUnit_add)).
- **Gershgorin's count** — if the discs of the rows in `I` are disjoint from those of the other rows, their union contains exactly `#I` eigenvalues, counted with multiplicity ([`Matrix.card_filter_roots_charpoly_eq_card_of_disjoint_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GershgorinCount.html#Matrix.card_filter_roots_charpoly_eq_card_of_disjoint_closedBall)).
- **The Oettli–Prager theorem** — the componentwise backward error of an approximate solution `y` is `maxᵢ |(b − A y)ᵢ| / (E |y| + f)ᵢ`, provided that every row with zero denominator has zero residual ([`Matrix.isLeast_componentwise_backwardError`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BackwardError.html#Matrix.isLeast_componentwise_backwardError)).

### Notable definitions and infrastructure

- **Analytic eigenvalue and eigenvector branches** — near a simple eigenvalue of an analytic matrix family, the roots of the characteristic polynomial [form an analytic graph](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Charpoly/Analytic.html#Matrix.exists_analyticAt_isRoot_charpoly). When the eigenspace is a line, such a root [lifts to an analytic eigenvector](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Perturbation.html#Matrix.exists_analyticAt_mulVec_eq_smul_of_eventually_isRoot). That lift is what replaces the README's adjugate computation for the derivative, and it also gives analytic eigenvector curves for other perturbation arguments.
- **Root counts are constant along connected families** — for polynomials of fixed degree with continuously varying coefficients, the number of roots in a closed set does not change along a preconnected set of parameters ([`Polynomial.countP_roots_eq_of_isPreconnected`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ContinuityOfRoots/Count.html#Polynomial.countP_roots_eq_of_isPreconnected)). This is the homotopy step behind Gershgorin's count.
- **The inverse norm of a normal unit is spectral** — a normal unit `u` in a complex C⋆-algebra has a spectral value of modulus `‖u⁻¹‖⁻¹` ([`Units.exists_mem_spectrum_norm_eq_inv_norm_inv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#Units.exists_mem_spectrum_norm_eq_inv_norm_inv)). This turns a spectral gap into the invertibility bound for normal elements.

### Roadmap coverage

All four layers are done.

- **Layer 1:** 1.1 in [absolute](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_le_of_perturbed_system) and relative forms, and 1.2 with its attainment in finite dimension.
- **Layer 2:** the [Rigal–Gaches normwise formula](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BackwardError.html#ContinuousLinearMap.isLeast_normwise_backwardError) (2.1) and Oettli–Prager (2.2).
- **Layer 3:** Bauer–Fike with its residual form (3.1), the [inclusion for normal elements of a C⋆-algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#TauCeti.exists_mem_spectrum_norm_sub_le_of_isStarNormal) (3.2), and Gershgorin's count (3.3).
- **Layer 4:** [left and right eigenvectors of a simple eigenvalue satisfy `w x ≠ 0`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Matrix.html#Matrix.dotProduct_ne_zero_of_rootMultiplicity_eq_one) over any field (4.1), and the derivative formula (4.2). The README's checks for 4.2 are formal examples: the derivative `−100` in its worked example, and the [absence of any differentiable branch](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Matrix/SimpleEigenvalue.html#TauCeti.Examples.SimpleEigenvalue.not_exists_differentiableAt_eigenvalue_jordan) for the perturbed Jordan block.

## The frontier

- **The eigenvalue condition number** — prove the Cauchy–Schwarz consequence of 4.2 that the README records: in Euclidean norms, `|f′(0)| ≤ ‖E‖ ‖x‖ ‖y‖ / |yᴴ x|`, with equality for `E = y xᴴ / (‖x‖ ‖y‖)`. The derivative formula it needs is now in place. A search of the tree finds no statement of this bound.
- **The approximation-number reading of 1.2** — in finite dimension `d ≥ 1`, the attained distance to singularity equals the approximation number of index `d − 1`. This is a remark rather than a numbered target, and nothing in the tree states it. A Euclidean ingredient is in place: the [minimal stretch of an invertible map is `‖A⁻¹‖⁻¹`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularValues/Least.html#LinearMap.minimalStretch_mul_norm_symm). The README's form is for every norm.
