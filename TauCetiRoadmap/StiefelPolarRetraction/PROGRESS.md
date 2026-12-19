# Progress log: StiefelPolarRetraction

An append-only record of what landed on the StiefelPolarRetraction roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f8646dc54c1bb4234bec65f8046e2ccc81258e37","prs":[55141],"roadmap":"StiefelPolarRetraction","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## StiefelPolarRetraction: 2026-12-08 to 2026-12-08 (`f8646dc` to `d5573ad`)

The first piece of this roadmap is the cubic Newton–Schulz step on rectangular real matrices, [`Matrix.newtonSchulz`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz), `A ↦ ½ A (3 − Aᵀ A)`, together with its basic algebra (TauCeti#55141). Writing `E = 1 − Aᵀ A` for the Gram defect, the step [adds half of `A E`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz_eq_add_half_defect) to `A`, and the [new defect is divisible by `E²`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.one_sub_transpose_newtonSchulz_mul_self). This is the exact identity behind the quadratic shrinking of the defect in Layer 5. A matrix with orthonormal columns is [fixed by the step](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz_eq_self).

These are the algebraic identities of target 5.1 and nothing more. The defect bound `ns_defect_le`, which needs operator-norm control and eigenvalue estimates, is still open. The step is defined directly as a matrix formula, not as SpectralSteepestDescent's `oddStep` with the cubic coefficients carried over to matrices, as the roadmap's `nsStep` is, so the two still have to be shown equal before Layer 4 can use the spectral theory. Nothing yet touches the polar retraction itself, Li's perturbation bounds, or the pullback constant.
