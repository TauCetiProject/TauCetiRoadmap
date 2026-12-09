# Progress log: ConditioningAndPerturbation

An append-only record of what landed on the ConditioningAndPerturbation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5c71712fa18bafa704d8212d56c6451eeecb5487","prs":[52921,53182],"roadmap":"ConditioningAndPerturbation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## ConditioningAndPerturbation: 2026-12-04 to 2026-12-05 (`5c71712` to `1b93b9e`)

Two of the roadmap's headline perturbation bounds landed. For a linear system on a Banach space, the [perturbed-system bound](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_le_of_perturbed_system) says that if `A x = b`, `(A + ΔA) x' = b + Δb` and `‖A⁻¹‖ ‖ΔA‖ < 1`, the solution moves by at most `‖A⁻¹‖ (‖Δb‖ + ‖ΔA‖ ‖x‖) / (1 − ‖A⁻¹‖ ‖ΔA‖)`; its [relative form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PerturbedSystem.html#ContinuousLinearMap.norm_sub_div_norm_le_of_perturbed_system) bounds `‖x' − x‖ / ‖x‖` through the condition number and the relative perturbations of the operator and the right-hand side. Together they settle item 1.1.

On the eigenvalue side, the normal case of Bauer–Fike is in: in a complex C⋆-algebra, if `a` is normal then [every point of the spectrum of `a + b` lies within `‖b‖` of the spectrum of `a`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#TauCeti.exists_mem_spectrum_norm_sub_le_of_isStarNormal), with no condition on `b`. The step that makes it work is stated on its own: [a normal unit `u` has a spectral value of modulus `‖u⁻¹‖⁻¹`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Perturbation.html#Units.exists_mem_spectrum_norm_eq_inv_norm_inv), so the norm of its inverse is read off from the spectrum. The general Bauer–Fike theorem with an `ℓ^p` eigenvector basis, the Gastinel–Kahan distance to singularity, the backward-error formulas, Gershgorin's count and the simple-eigenvalue results did not appear in this window.
