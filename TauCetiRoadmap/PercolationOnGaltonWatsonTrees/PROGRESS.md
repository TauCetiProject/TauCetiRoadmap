# Progress log: PercolationOnGaltonWatsonTrees

An append-only record of what landed on the PercolationOnGaltonWatsonTrees roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"90ebdc7ecf63af1b1ec874ca9636ce359d3620a8","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#18839"],"roadmap":"PercolationOnGaltonWatsonTrees","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
## PercolationOnGaltonWatsonTrees: 2026-12-22 to 2026-12-22 (`90ebdc7` to `4439b07`)

The roadmap's first layer is in: the binomial thinning [`thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.thinLaw) of an offspring law, the law of `Bin(L, p)` with `L ~ ν`, which describes how many children survive when each edge is kept with probability `p`. Its mean is `p m` in `[0, ∞]` with no moment assumption ([`offspringMean_thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.offspringMean_thinLaw)), and on `[-1, 1]` its generating function is `s ↦ f(1 − p + p s)` ([`pgf_thinLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.pgf_thinLaw)), both in https://git.taucetiproject.org/taucetiproject/tauceti/pulls/18839.

Around these sit the facts later layers will need: thinning a probability measure gives a probability measure, keeping everyone changes nothing ([`thinLaw_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Thinning.html#TauCeti.Probability.thinLaw_one)), keeping no one gives the point mass at `0`, and thinning a point mass `δ_n` gives `Bin(n, p)`. The thinning is also additive and commutes with scaling. Two binomial edge cases, `Bin(n, 0)` and `Bin(n, 1)`, were added along the way. Nothing yet touches the random tree itself: the bond field, the cluster tree and the later layers are still to come.
