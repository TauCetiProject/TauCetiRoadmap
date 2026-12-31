# Progress log: EinsteinEvolutionAndBlackHolesDictionary

An append-only record of what landed on the EinsteinEvolutionAndBlackHolesDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"677e7cf6e31a73ebcfd8434ec5dc179129d66aba","prs":[74542],"roadmap":"EinsteinEvolutionAndBlackHolesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## EinsteinEvolutionAndBlackHolesDictionary: 2026-12-29 to 2026-12-29 (`677e7cf` to `400c973`)

The roadmap's first contribution is the explicit tortoise coordinates of §3.4: each closed-form r_* is checked to be a primitive of 1/D for its spherically symmetric family (TauCeti#74542). For Schwarzschild, the derivative of r + 2M log(r − 2M) is r/(r − 2M) = 1/D, and the [statement](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_schwarzschildTortoise) also covers the flat case and negative mass. For negative mass the formula [has a finite limit at the centre](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.tendsto_schwarzschildTortoise_zero), the value −2|M| log(2|M|) of the roadmap's Checks. The [subextremal Reissner–Nordström coordinate](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_reissnerNordstromTortoise) is written through the two distinct horizon radii. The [extremal one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Tortoise.html#TauCeti.Manifold.hasDerivAt_extremalReissnerNordstromTortoise), at a double horizon, is r + 2M log(r − M) − M²/(r − M). The computations rest on one new lemma, the [derivative of a shifted logarithm](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/Deriv.html#Real.hasDerivAt_log_shift) on either side of the shift.

These are the worked Checks of §3.4, not its main statements. The rewriting of the metric as −D du dv, the resulting double-null chart and the Eddington–Finkelstein forms have not landed. Neither have the asymptotic Checks, including the de Sitter case r_* = artanh r.
