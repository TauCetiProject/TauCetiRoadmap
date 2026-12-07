<!--tauceti-status:v1 {"roadmap":"ConditioningAndPerturbation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: the Gastinel–Kahan distance to the non-invertible operators, and its attainment in finite dimension","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"3.1 Bauer–Fike for an l^p eigenvector basis with its residual form; 3.3 Gershgorin's count in separated discs","state":"partial"},{"id":"Layer 4","state":"unassessed"}],"readme_sha":"81d917004b75300f7610e6fbd4aabf683febcbb7399e8ee0fd821dbd806da50b","roadmap":"ConditioningAndPerturbation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ConditioningAndPerturbation

This file documents the status of the ConditioningAndPerturbation roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's eight numbered targets are proved: the perturbation bound for linear systems (1.1) and the spectral inclusion for normal elements of a C⋆-algebra (3.2). The evidence available to this report shows nothing yet for the distance to singularity, the backward errors, the general Bauer–Fike theorem, Gershgorin's count or the simple-eigenvalue layer.

### Named results

- **The perturbed linear-system bound** — for an invertible operator `A` on a Banach space with `‖A⁻¹‖ ‖ΔA‖ < 1`, the solutions of `A x = b` and `(A + ΔA) x' = b + Δb` satisfy `‖x' − x‖ ≤ ‖A⁻¹‖ (‖Δb‖ + ‖ΔA‖ ‖x‖) / (1 − ‖A⁻¹‖ ‖ΔA‖)` ([`ContinuousLinearMap.norm_sub_le_of_perturbed_system`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_le_of_perturbed_system)).
- **The relative forward-error bound** — the same estimate in relative terms, bounding `‖x' − x‖ / ‖x‖` by the condition number `κ(A)` and the relative perturbations of the operator and the right-hand side ([`ContinuousLinearMap.norm_sub_div_norm_le_of_perturbed_system`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_div_norm_le_of_perturbed_system)).
- **Spectral perturbation of normal elements** — in a complex C⋆-algebra, if `a` is normal and `b` is arbitrary, every point of the spectrum of `a + b` lies within `‖b‖` of the spectrum of `a`; this is Bauer–Fike with eigenvector condition number `1` ([`TauCeti.exists_mem_spectrum_norm_sub_le_of_isStarNormal`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#TauCeti.exists_mem_spectrum_norm_sub_le_of_isStarNormal)).

### Notable definitions and infrastructure

- **The inverse norm of a normal unit is spectral** — a normal unit `u` in a nontrivial complex C⋆-algebra has a spectral value of modulus `‖u⁻¹‖⁻¹`. This is what turns a gap between `μ` and the spectrum of `a` into an invertibility bound for `a − μ`, and it is the key step of the normal-element inclusion ([`Units.exists_mem_spectrum_norm_eq_inv_norm_inv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#Units.exists_mem_spectrum_norm_eq_inv_norm_inv)).

### Roadmap coverage

Layer 1 is partial: 1.1 is done in both its absolute and relative forms, while 1.2, the Gastinel–Kahan distance to the non-invertible operators and its attainment in finite dimension, is not established here. Layer 3 is partial: 3.2 is done, while 3.1 (Bauer–Fike for an `ℓ^p` eigenvector basis, with its residual form) and 3.3 (Gershgorin's count) are not established here. For Layer 2 (the Rigal–Gaches and Oettli–Prager backward errors) and Layer 4 (left and right eigenvectors of a simple eigenvalue and its first-order perturbation), this is the roadmap's first report and the evidence it sees contains nothing, so their state is not assessed.

## The frontier

- **Distance to singularity (1.2)** — show that the norms of the `Δ` making `A + Δ` non-invertible have greatest lower bound `‖A⁻¹‖⁻¹` on a nonzero real or complex Banach space, by a rank-one perturbation built from a Hahn–Banach functional, then the minimum in finite dimension.
- **Bauer–Fike for an eigenvector basis (3.1)** — the main missing piece is the norm of a diagonal operator on `ℓ^p`, the largest modulus of its entries; the rest follows the same `Units.add` argument as the normal case, and the residual form follows by a rank-one perturbation.
- **The backward-error formulas (Layer 2)** — the Rigal–Gaches normwise formula over normed spaces and the Oettli–Prager componentwise formula for matrices; both are explicit constructions, the first using a Hahn–Banach functional.
- **Gershgorin's count (3.3)** — the number of eigenvalues in a separated union of discs, by a homotopy from the diagonal using Tau Ceti's continuity of roots.
- **Simple eigenvalues (Layer 4)** — first `w x ≠ 0` for left and right eigenvectors of a simple eigenvalue, then the derivative `yᴴ E x / yᴴ x` of the analytic eigenvalue branch, which uses Jacobi's formula at a singular matrix and the analytic implicit root theorem.
