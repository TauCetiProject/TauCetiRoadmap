# Progress log: LinearMultistepMethods

An append-only record of what landed on the LinearMultistepMethods roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2aac1e52cfafc85ac23b05750a3e11854ad9ccfb","prs":[53066],"roadmap":"LinearMultistepMethods","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## LinearMultistepMethods: 2026-12-04 to 2026-12-05 (`2aac1e5` to `68e6e89`)

The roadmap's first code is the basic setting (TauCeti#53066). A [linear multistep method](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod) is now a pair of coefficient vectors `α`, `β` with no normalisation built in. Along with it come the first and second characteristic polynomials [ρ](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod.rho) and [σ](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod.sigma), [explicitness](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod.IsExplicit) (the newest `β` coefficient vanishes) and the uniform-mesh [residual](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod.residual) of a sequence, taken as left side minus right side. The supporting lemmas cover coefficients, evaluation and degree bounds. Two of them are the facts that consistency will be stated in: `ρ(1)` is the sum of the `α_j`, and [`ρ′(1)` is the index-weighted sum](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod.derivative_rho_eval_one). A third shows that `ρ` has degree exactly `k` when `α_k ≠ 0`.

Layer 1.1 is not yet complete. The residual has not been shown to be linear in the coefficients. Nor has anyone proved that an explicit method with `α_k ≠ 0` generates exactly one sequence from given starting values. The order conditions, consistency and the defect bound have not been started.
