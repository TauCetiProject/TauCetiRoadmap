# Progress log: ScatteredDataKernelInterpolation

An append-only record of what landed on the ScatteredDataKernelInterpolation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1f9e250f08a0b7f4cc12305fab1a48b72ca271bb","prs":[53248],"roadmap":"ScatteredDataKernelInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## ScatteredDataKernelInterpolation: 2026-12-04 to 2026-12-05 (`1f9e250` to `2b41f50`)

The roadmap's first piece of code is the [fill distance](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance) (Wendland's Definition 1.4): the largest distance from a point of the domain to its nearest centre. It is the quantity `h` in which Layer 5's error estimates are written. It takes values in the extended nonnegative reals, so an empty set of centres has [infinite fill distance](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance_empty_right) when the domain is nonempty. The same pull request proves the basic facts: it [vanishes exactly when the domain lies in the closure of the centres](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance_eq_zero_iff), it is monotone in the domain and antitone in the centres, and a [bound on it is equivalent to the same pointwise bound](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/KernelInterpolation/FillDistance.html#TauCeti.fillDistance_le_iff) throughout the domain (TauCeti#53248).

The rest of Layer 5.1 has not been started: the interior cone condition and the ball lemma that goes with it are still missing. No theorem from Layers 1–4 or 6 has landed yet.
