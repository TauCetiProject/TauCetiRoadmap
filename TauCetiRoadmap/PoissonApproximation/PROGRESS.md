# Progress log: PoissonApproximation

An append-only record of what landed on the PoissonApproximation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"62b450ab18c6daec12ae3b0145ebede609354b6f","prs":[52398],"roadmap":"PoissonApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## PoissonApproximation: 2026-12-05 to 2026-12-05 (`62b450a` to `1b93b9e`)

The roadmap's first result has landed: the optimal coupling of a Bernoulli law with the Poisson law of the same mean, from Layer 1. For `p ∈ [0, 1]`, the [Bernoulli–Poisson coupling](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling) keeps mass `1 − p` at `(0, 0)` and moves the rest of `Po(p)` into the row with first coordinate `1`. It is [a coupling of the Bernoulli law with mean `p` and `Po(p)`](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.isCoupling_bernoulliPoissonCoupling), and it [puts mass `p(1 − e^(−p))` off the diagonal](https://taucetiproject.org/docs/TauCeti/Probability/Approximation/Poisson/Basic.html#TauCeti.Probability.bernoulliPoissonCoupling_setOf_ne) (TauCeti#52398). This is the one-coordinate step in the coupling proof of Le Cam's inequality. The masses are nonnegative because a point mass `max(1 − r, 0)` at zero [lies below `Po(r)`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/Basic.html#TauCeti.Probability.smul_dirac_zero_le_poissonMeasure), and that fact also landed with this work.

What is not there yet: the resulting distance bound `tvDist ≤ 2p(1 − e^(−p))` is not stated, because it needs the coupling characterization of total variation from the still-open MarkovChainMixing roadmap. Nothing has landed yet for the Stein equation or for the bounds on counts of events.
