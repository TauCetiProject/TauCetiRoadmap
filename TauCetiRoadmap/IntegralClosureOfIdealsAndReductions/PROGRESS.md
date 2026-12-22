# Progress log: IntegralClosureOfIdealsAndReductions

An append-only record of what landed on the IntegralClosureOfIdealsAndReductions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4d7b49a1a339ab83137fd7ce231e235e200db6f7","prs":[60374],"roadmap":"IntegralClosureOfIdealsAndReductions","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
## IntegralClosureOfIdealsAndReductions: 2026-12-16 to 2026-12-16 (`4d7b49a` to `3950d3e`)

The roadmap's first work brings in the integral closure of an ideal and the closure of the Rees algebra (TauCeti#60374). An element is [integral over an ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.IsIntegralElem) `I` when it is a root of a monic polynomial whose coefficient in codegree `i` lies in `I^i`. The [integral closure](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure) is defined as the ideal these elements span, and [the first main theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_iff) shows that the integral elements already form an ideal (Huneke–Swanson, Corollary 1.3.1). The closure laws follow: the closure lies between `I` and its radical, it is [idempotent](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure_idem), and [the product of closures lies in the closure of the product](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.integralClosure_mul_integralClosure_le).

The second headline describes [the integral closure of the Rees algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/IntegralClosure.html#Ideal.mem_integralClosure_reesAlgebra_iff) `R[It]` in `R[t]`. A polynomial is integral over `R[It]` exactly when its coefficient of `tⁿ` lies in the closure of `Iⁿ` for every `n` (Huneke–Swanson, Proposition 5.2.1). The proof needed some small polynomial lemmas, for example on the coefficients of `f(XY)` and `f(X+Y)` as bivariate polynomials, and on scaling the roots of a monic equation by `tⁿ`.

Reductions are still missing from Layer 1. So are the reduction to minimal primes and the contraction along faithfully flat extensions. Nothing has landed yet for the fibre cone, Rees's characterization or multiplicity.
