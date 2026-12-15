<!--tauceti-status:v1 {"roadmap":"AnalyticCombinatoricsSingularityAnalysis","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"full expansion with polynomial coefficients e_k(alpha), the logarithmic expansion of standardCoeff, and the shifted-harmonic formula","state":"partial"},{"id":"Layer 3","remaining":"big-O and little-o transfer on Delta-domains, algebraic-singularity transfer, several dominant singularities","state":"untouched"},{"id":"Layer 4","remaining":"singular integration (integral_isBigO_of_isBigO) and the termwise-differentiated expansion corollary","state":"partial"},{"id":"Layer 5","remaining":"the Daffodil lemma and tree functions: existence, square-root singularity, coefficient asymptotics","state":"partial"},{"id":"Layer 6","remaining":"Hayman's a(r), b(r), the admissibility predicate, the local Gaussian law, the coefficient theorem, products","state":"untouched"}],"readme_sha":"a8d23a28532c8e7890a9fe4f8fbbde1ed4e5a869806edf7f1b3828064ce9d9bc","roadmap":"AnalyticCombinatoricsSingularityAnalysis","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: AnalyticCombinatoricsSingularityAnalysis

This file documents the status of the AnalyticCombinatoricsSingularityAnalysis roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Δ-domains) is done. Three later layers have their first headline results: the leading term of the standard scale, singular differentiation, and Pringsheim's theorem. The full and logarithmic expansions, singular integration, the Daffodil lemma and tree functions are still open. The transfer theorems (Layer 3) and Hayman's method (Layer 6) have not begun.

### Named results

- **Pringsheim's theorem**: a power series with nonnegative coefficients and radius of convergence `R ∈ (0, ∞)` cannot be continued analytically to a neighbourhood of `R`, so the series is singular at `R` itself ([`not_analyticAt_radius`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/Pringsheim.html#TauCeti.not_analyticAt_radius)).
- **Leading term of the binomial coefficients**: for every complex `α`, `[zⁿ](1 − z)^(−α) ∼ n^(α−1)/Γ(α)`. A [first-order rate](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/RingChoose.html#TauCeti.isBigO_ringChoose_add_sub_one_sub) gives an error of `O(n^(Re α − 2))` ([`isEquivalent_ringChoose_add_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/RingChoose.html#TauCeti.isEquivalent_ringChoose_add_sub_one)).
- **Singular differentiation** (Flajolet–Sedgewick, Theorem VI.8): if `g = O(|1 − z|^A)` on a Δ-domain, then `g′ = O(|1 − z|^(A−1))` on every narrower one ([`isBigO_deriv_of_isBigO_deltaDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/SingularDifferentiation.html#TauCeti.isBigO_deriv_of_isBigO_deltaDomain)).
- **The logarithmic factor**: `λ(z) = −log(1 − z)/z` is holomorphic off `[1, ∞)`, has positive real part on the closed unit disc minus `1`, and equals `∑ zⁿ/(n + 1)` on the disc ([`logFactor_basic`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/LogFactor.html#TauCeti.logFactor_basic)).
- **The basic geometry of Δ-domains**: for `0 ≤ φ ≤ π/2` and `R ≥ 1`, `Δ(φ, R)` is open and star-shaped about `0`, contains the unit disc, and has `1` in its closure ([`deltaDomain_basic`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.deltaDomain_basic)).

### Notable definitions and infrastructure

- **The Δ-domain** `Δ(φ, R)` and its copy at a point `ζ`. Every transfer and closure result is stated on these domains ([`deltaDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.deltaDomain)).
- **The standard functions** `(1 − z)^(−α) λ(z)^β` and their Taylor coefficients. Every standard function is holomorphic on [one common Δ-domain](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/LogFactor.html#TauCeti.exists_one_lt_differentiableOn_standardFn_deltaDomain), which is the input that the multi-singularity theorem of §3.3 needs ([`standardFn`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/LogFactor.html#TauCeti.standardFn)).
- **A rate of convergence from the increments**: if `v n → L` with increments `O(m^(−(k+1)))`, then `v n − L = O(n^(−k))`. This telescoping argument produced the first-order rate and is the natural tool for the higher terms ([`isBigO_sub_of_tendsto_of_isBigO_succ_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/Telescoping.html#TauCeti.isBigO_sub_of_tendsto_of_isBigO_succ_sub)).

### Roadmap coverage

Layer 1 is done.

Layer 2 is partial. The definitions of §2.2 (`logFactor`, `standardFn`, `standardCoeff`) and `logFactor_basic` are proved. Of §2.1, only the leading term and the first-order error are proved. A search of the index finds no `gammaRatioLogCoeff`, `standardScaleCoeff`, full expansion `ringChoose_expansion`, polynomiality of `eₖ`, logarithmic expansion `standardCoeff_expansion`, or the shifted-harmonic formula of §2.3.

Layer 4 is partial. Singular differentiation (§4.1) is proved; its termwise corollary for singular expansions and the whole of singular integration (§4.2) are not.

Layer 5 is partial. Pringsheim's theorem is proved, but the Daffodil lemma and all of §5.2 on tree functions are absent.

Layers 3 and 6 are untouched. The index holds no transfer theorems, nothing for Hayman's `a(r)` and `b(r)`, and no admissibility predicate.

## The frontier

- **Full expansion of `[zⁿ](1 − z)^(−α)` (§2.1)**: what remains is to define the `d_j(α)` and `eₖ(α)`, prove the expansion to every order `N`, and prove that `eₖ` is a polynomial of degree at most `2k`. The leading term and the telescoping rate lemma are already in place. The README routes the higher terms through the power-sum expansions of the AsymptoticExpansions roadmap.
- **Big-O and little-o transfer (§3.1)**: nothing has landed yet. Layer 1 supplies the star-shaped domain for Cauchy's formula, so the contour estimates are what is left. §3.2 then needs only this and the leading term that is already proved.
- **Daffodil lemma (§5.1)**: this elementary strict triangle inequality for aperiodic nonnegative series is now the only missing part of §5.1. It and Pringsheim's theorem are the prerequisites for tree functions (§5.2), and per the README the Daffodil lemma is Layer 6's only internal prerequisite.
- **Singular integration (§4.2)**: Layer 4 has no unmet prerequisites. Star-shape of Δ-domains gives the segment `[0, z]`, and the case split at `A = −1` is all that is left to prove.
- **Hayman admissibility (Layer 6)**: none of it has begun. The saddle-point quantities `a(r)` and `b(r)`, the admissibility predicate and the coefficient theorem are all still to do.
