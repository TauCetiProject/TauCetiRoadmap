# Progress log: IntegrableDispersiveEquations

An append-only record of what landed on the IntegrableDispersiveEquations roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"428d73d9548ebd52f733754321ba22f7488d9a01","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#15996"],"roadmap":"IntegrableDispersiveEquations","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
## IntegrableDispersiveEquations: 2026-12-15 to 2026-12-15 (`428d73d` to `e615ac6`)

The roadmap's first result is the Lax pair of the Korteweg–de Vries equation (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/15996). With the Schrödinger operator [`L_u = −∂ₓ² + u`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxL) and [`B_u = −4∂ₓ³ + 6u∂ₓ + 3u_x`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB), the [commutator identity](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB_laxL_sub_laxL_laxB) says that for `u ∈ C³` and `φ ∈ C⁵` the commutator `[B_u, L_u]` is multiplication by `6uu_x − u_xxx`. From it comes the [Lax form of KdV](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.forall_hasDerivAt_laxL_iff): `u` solves the equation exactly when `∂ₜL_u = [B_u, L_u]`. The README's check that [`B_u` is skew-symmetric on Schwartz functions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.integral_laxB_mul_eq_neg_integral_mul_laxB) is also proved, for bounded differentiable `u` with bounded derivative. The rest of the work is pointwise linearity lemmas for the two operators.

This completes §1.1. The rest of Layer 1 has not started: there is no zero-curvature form for the NLS and mKdV systems and no isospectrality theorem. Nothing from the scattering theory of Layers 2 to 9 has landed yet.
