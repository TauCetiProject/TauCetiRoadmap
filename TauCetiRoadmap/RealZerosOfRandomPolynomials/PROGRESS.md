# Progress log: RealZerosOfRandomPolynomials

An append-only record of what landed on the RealZerosOfRandomPolynomials roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d1f8a19a3556ca72423b1c07e245d3d2b50bacf9","prs":[59593],"roadmap":"RealZerosOfRandomPolynomials","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
## RealZerosOfRandomPolynomials: 2026-12-15 to 2026-12-15 (`d1f8a19` to `c123f34`)

The roadmap's first result is the closure step of its last layer: [almost sure limits of Gaussian processes are Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.isGaussianProcess_of_ae_tendsto) (TauCeti#59593). If Gaussian processes converge almost surely at every index, the limit is a Gaussian process. The processes need not be centred, and degenerate limits such as Dirac masses are allowed. The same holds for random vectors, as [the closure for Gaussian laws](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.hasGaussianLaw_of_ae_tendsto). Underneath is a one-dimensional statement about characteristic functions: if the characteristic functions of real Gaussian laws `N(mₙ, vₙ)` converge pointwise to that of a measure `μ`, then [the means and variances converge and `μ` is the limiting Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.exists_tendsto_and_eq_gaussianReal_of_tendsto_charFun). Its supporting facts are the modulus `exp(−v t²/2)` of a Gaussian characteristic function and [a boundedness lemma for sequences whose characters `exp(i u mₙ)` converge](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/CharacterLimit.html#TauCeti.exists_eventually_abs_le_of_tendsto_cexp) to a continuous limit.

This is §5.1, and it is the input to Gaussian random power series (§5.2). Nothing else in the roadmap has landed. The Edelman–Kostlan formulas, Kac's formula, Kostlan's `√n` and the Shub–Smale theorem all wait on the Gaussian Kac–Rice formula, which belongs to GaussianFieldsSupremaAndExcursions and does not appear in the documentation index.
