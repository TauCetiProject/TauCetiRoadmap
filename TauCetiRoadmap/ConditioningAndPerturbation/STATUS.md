<!--tauceti-status:v1 {"roadmap":"ConditioningAndPerturbation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2: analytic branch of a simple eigenvalue of A + tE with derivative yᴴ E x / yᴴ x at 0","state":"partial"}],"readme_sha":"81d917004b75300f7610e6fbd4aabf683febcbb7399e8ee0fd821dbd806da50b","roadmap":"ConditioningAndPerturbation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: ConditioningAndPerturbation

This file documents the status of the ConditioningAndPerturbation roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done. That covers the perturbed linear-system bound, the distance to singularity, both backward-error formulas, Bauer–Fike in its general and normal forms, and Gershgorin's count. Layer 4 is partial: the non-orthogonality of left and right eigenvectors of a simple eigenvalue is proved, but the first-order perturbation formula for that eigenvalue is not.

### Named results

- **The Gastinel–Kahan theorem** — on a nonzero Banach space, the perturbations `Δ` that make an invertible operator `A` non-invertible have norms with greatest lower bound `‖A⁻¹‖⁻¹`. In finite dimension the bound [is attained](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/DistanceToNonunits.html#ContinuousLinearMap.isLeast_norm_of_not_isUnit_add) ([`ContinuousLinearMap.isGLB_norm_of_not_isUnit_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/DistanceToNonunits.html#ContinuousLinearMap.isGLB_norm_of_not_isUnit_add)).
- **The Bauer–Fike theorem** — if `V` carries the coordinate vectors of `ℓ^p` to eigenvectors of `A`, every spectral point of `A + Δ` lies within `‖V‖ ‖V⁻¹‖ ‖Δ‖` of an eigenvalue of `A`. A [residual form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul) holds for an arbitrary vector ([`ContinuousLinearMap.exists_norm_sub_le_cond_mul_norm_of_mem_spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_le_cond_mul_norm_of_mem_spectrum)).
- **Gershgorin's count** — if the discs of the rows in `I` are disjoint from the discs of the other rows, their union contains exactly `#I` roots of the characteristic polynomial, counted with multiplicity ([`Matrix.card_filter_roots_charpoly_eq_card_of_disjoint_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GershgorinCount.html#Matrix.card_filter_roots_charpoly_eq_card_of_disjoint_closedBall)).
- **The Oettli–Prager theorem** — for entrywise tolerances `E, f ≥ 0`, the componentwise backward error of an approximate solution `y` is `maxᵢ |(b − A y)ᵢ| / (E |y| + f)ᵢ`, assuming that rows with zero denominator have zero residual ([`Matrix.isLeast_componentwise_backwardError`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/BackwardError.html#Matrix.isLeast_componentwise_backwardError)).
- **The perturbed linear-system bound** — for invertible `A` on a Banach space with `‖A⁻¹‖ ‖ΔA‖ < 1`, the solution moves by at most `‖A⁻¹‖ (‖Δb‖ + ‖ΔA‖ ‖x‖) / (1 − ‖A⁻¹‖ ‖ΔA‖)`. A [relative form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_div_norm_le_of_perturbed_system) is stated in terms of `κ(A)` ([`ContinuousLinearMap.norm_sub_le_of_perturbed_system`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_le_of_perturbed_system)).

### Notable definitions and infrastructure

- **Root counts are constant along connected families** — for polynomials of fixed degree whose coefficients depend continuously on a parameter, the number of roots in a closed set does not change along a preconnected set of parameters. This is the homotopy step behind Gershgorin's count, and it is usable for other root-counting arguments ([`Polynomial.countP_roots_eq_of_isPreconnected`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ContinuityOfRoots/Count.html#Polynomial.countP_roots_eq_of_isPreconnected)).
- **The inverse norm of a normal unit is spectral** — a normal unit `u` in a complex C⋆-algebra has a spectral value of modulus `‖u⁻¹‖⁻¹`. This turns a spectral gap into an invertibility bound in the normal-element inclusion ([`Units.exists_mem_spectrum_norm_eq_inv_norm_inv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#Units.exists_mem_spectrum_norm_eq_inv_norm_inv)).

### Roadmap coverage

Layer 1 is done: 1.1 in absolute and relative forms, and 1.2 with its finite-dimensional attainment. Layer 2 is done: the [Rigal–Gaches normwise formula](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BackwardError.html#ContinuousLinearMap.isLeast_normwise_backwardError) (2.1) and Oettli–Prager (2.2). Layer 3 is done: Bauer–Fike with its residual form (3.1), the [inclusion for normal elements of a C⋆-algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#TauCeti.exists_mem_spectrum_norm_sub_le_of_isStarNormal) (3.2), and Gershgorin's count (3.3). Layer 4 is partial. 4.1 is done: [left and right eigenvectors of a simple eigenvalue satisfy `w x ≠ 0`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Matrix.html#Matrix.dotProduct_ne_zero_of_rootMultiplicity_eq_one) over any field, with a version for adjoint pairs of a bilinear form. 4.2, the first-order perturbation of a simple eigenvalue, is not established here.

## The frontier

- **First-order perturbation of a simple eigenvalue (4.2)** — show that a branch `f` of eigenvalues of `A + tE` through a simple eigenvalue `λ` is analytic at `0` with `f′(0) = yᴴ E x / yᴴ x`. The suppliers the README names are already in Tau Ceti: the analytic implicit root theorem, joint analyticity of polynomial families, Jacobi's formula at singular matrices, and 4.1 for the nonzero denominator. The new step is the rank-one identity `adj(λ − A) = c x yᴴ` with `c yᴴ x = charpoly′(λ)`.
- **The eigenvalue condition number (consequence of 4.2)** — once 4.2 is in, Cauchy–Schwarz gives `|f′(0)| ≤ ‖E‖ ‖x‖ ‖y‖ / |yᴴ x|` in Euclidean norms, with equality for `E = y xᴴ / (‖x‖ ‖y‖)`.
- **Approximation-number reading of 1.2** — the README remarks that, in finite dimension `d ≥ 1`, the attained distance is the approximation number of index `d − 1`. This is a remark rather than a numbered target, and nothing here shows it was stated.
