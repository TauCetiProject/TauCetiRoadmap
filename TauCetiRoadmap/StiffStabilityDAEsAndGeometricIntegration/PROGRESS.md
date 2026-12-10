# Progress log: StiffStabilityDAEsAndGeometricIntegration

An append-only record of what landed on the StiffStabilityDAEsAndGeometricIntegration roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8ca393d783d9e5ac166f2d5c7cca81d4d3515d2f","prs":[53513,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#11784"],"roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## StiffStabilityDAEsAndGeometricIntegration: 2026-12-04 to 2026-12-05 (`8ca393d` to `2b41f50`)

The first work on this roadmap is in its linear differential-algebraic layer. The [existence of the Weierstrass form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.nonempty_weierstrassForm) is now proved: a regular pencil `λ B + A` can be brought by invertible `P`, `Q` to `P B Q = diag (1, N)` and `P A Q = diag (C, 1)` with `N` nilpotent, the data bundled as [`WeierstrassForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.WeierstrassForm) (TauCeti#53513). The proof goes through the Fitting decomposition in matrix form, which splits any endomorphism of a finite-dimensional space into an [invertible block and a nilpotent block](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Fitting/Matrix.html#Module.End.exists_basis_toMatrix_eq_fromBlocks) in a suitable basis.

Alongside it came [the solution formula for the algebraic part](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DAE/NilpotentBlock.html#TauCeti.forall_mulVec_deriv_add_eq_iff): when `N^ν = 0`, a curve solves `N w' + w = δ` exactly when `w = ∑_{i<ν} (−N)^i δ^(i)`, so the nilpotent block has no freedom and no nonzero homogeneous solution. Still missing from the layer are the invariance of the nilpotency index across Weierstrass forms and the differentiation index.
