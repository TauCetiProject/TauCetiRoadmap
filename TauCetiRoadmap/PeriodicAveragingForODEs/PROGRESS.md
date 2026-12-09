# Progress log: PeriodicAveragingForODEs

An append-only record of what landed on the PeriodicAveragingForODEs roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b171f308ea1a26f92ef6bdc42817dda26bcbab2e","prs":[52927],"roadmap":"PeriodicAveragingForODEs","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## PeriodicAveragingForODEs: 2026-12-04 to 2026-12-05 (`b171f30` to `2b41f50`)

The first piece of the periodic primitive (PA1.2) has landed. The [mean-subtracted primitive](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.primitive) `Q f t` is the oriented integral from 0 to t of `f s - mean P f`. It comes with its [defining formula](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.primitive_def) and its [vanishing at zero](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.primitive_zero). The [derivative theorem](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.hasDerivAt_primitive) says that for continuous f with values in a complete real normed space, Q has derivative `f t - mean P f` everywhere (TauCeti#52927).

The rest of PA1.2 is still to come: periodicity of the primitive, the `2PM` and mean-zero `PM` bounds, the solvability criterion (a periodic primitive exists exactly when the mean is zero), uniqueness up to a constant, and the centered primitive. Nothing from the half-period symmetry block (PA1.3) or from Layers 2–5 has landed yet.
