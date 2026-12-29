<!--tauceti-status:v1 {"roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.4 conditionally i.i.d. categorical draws with a Dir(a) parameter form a Pólya urn","state":"partial"},{"id":"Layer 3","remaining":"3.2 a.s. Dirichlet limit, 3.3 conditional i.i.d. given the limit, 3.4 proportion as conditional expectation, 3.5 posterior Dir(a + k)","state":"partial"},{"id":"Layer 4","remaining":"4.1 rule of succession via coinKernel mixtures; 4.2 Beta limit with coin flips given it","state":"untouched"}],"readme_sha":"52de44574c946924da1ba7783ec90c6f0ce8e71b834cd6b6cbde5fb44a48418a","roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: PolyaUrnsAndExchangeableSequences

This file documents the status of the PolyaUrnsAndExchangeableSequences roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the law of the draws, is done for any finite number of colours. Layer 2 is done except for 2.4: the predictive rule, its converse and the Dirichlet-mixture law of the path are all proved. Layer 3 has only the martingale. The almost-sure Dirichlet limit and the results built on it have not begun, and neither has Layer 4.

### Named results

- **The law of a Pólya urn** — with positive weights `a`, a process with measurable draws is a Pólya urn exactly when its path law is the mixture over `Θ ~ Dir(a)` of i.i.d. categorical draws with parameter `Θ`. In particular Pólya urns exist ([`isPolyaUrn_iff_pathLaw_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Mixture.html#TauCeti.Probability.isPolyaUrn_iff_pathLaw_eq), [`isPolyaUrn_polyaUrnLaw`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Mixture.html#TauCeti.Probability.isPolyaUrn_polyaUrnLaw)).
- **The predictive rule and its converse** — given the first `n` draws, the next draw has colour `c` with conditional probability `(a c + S_n^c)/(A + n)`. Conversely, a process whose predictive probabilities are these proportions, for a filtration that sees each draw one step late, is a Pólya urn ([`IsPolyaUrn.condExp_indicator_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.IsPolyaUrn.condExp_indicator_eq), [`isPolyaUrn_of_condExp_indicator`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.isPolyaUrn_of_condExp_indicator)).
- **The martingale of proportions** — for each colour, the urn proportion is a martingale for the filtration of past draws ([`IsPolyaUrn.martingale_urnProportion`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.IsPolyaUrn.martingale_urnProportion)).
- **The Pólya word-probability formula and exchangeability** — a word with `k_c` draws of colour `c` has probability `∏ c, (a c)⁽ᵏᶜ⁾ / A⁽ⁿ⁾`, equivalently a ratio of Gamma values. It depends only on the counts, so the draws are exchangeable ([`polyaWordProb_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.polyaWordProb_eq), [`IsPolyaUrn.exchangeable`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn.exchangeable)).
- **The Dirichlet–multinomial law of the counts** — the colour counts among the first `n` draws are Dirichlet–multinomial with parameters `a`, and a block of colours has a beta-binomial count ([`IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure), [`IsPolyaUrn.map_card_eq_betaBinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_card_eq_betaBinomialMeasure)).

### Notable definitions and infrastructure

- **The Pólya urn predicate**: [`IsPolyaUrn`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn) fixes the probability of every finite prefix by the word probability, so no conditional probability enters the definition. The predictive rule connects it to the conditional-expectation picture, and the mixture law connects it to path space.
- **The Dirichlet mixture**: [`polyaUrnLaw`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Mixture.html#TauCeti.Probability.polyaUrnLaw) is the concrete law on `ℕ → ι` that every urn transports to. Layer 3's limit argument is planned to run on it: the strong law for each i.i.d. component, followed by integration over `Dir(a)`.
- **Proportions and the filtration of past draws**: [`urnProportion`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.urnProportion) and [`drawFiltration`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Draw.html#TauCeti.Probability.drawFiltration) are the martingale and its filtration. The filtration is identified with a pullback along the prefix map, which turns conditional expectations into finite sums over prefix events.

### Roadmap coverage

Layer 1 is done (1.1–1.5). Layer 2 is partial: the predictive rule (2.1), recognition (2.2) and the law of the urn (2.3) are proved. The tree index has no `isPolyaUrn_of_conditionallyIIDWith`, so the converse for Dirichlet-categorical draws (2.4) remains. Layer 3 is partial: the martingale (3.1) is proved, but the index has none of `exists_tendsto_dirichletMeasure`, `conditionallyIIDWith_limit`, `urnProportion_ae_eq_condExp` or `cond_map_weightVector_eq_dirichletMeasure` (3.2–3.5). Layer 4 is untouched: neither `isPolyaUrn_of_conditionallyIIDWith_coinKernel` (4.1) nor `exists_tendsto_betaMeasure` (4.2) is present.

## The frontier

- **The Dirichlet limit (3.2)**: prove that the proportions and the empirical frequencies converge almost surely to a simplex point with law `Dir(a)`. Its prerequisite, the mixture law 2.3, is now proved. What remains is the strong law on path space under `polyaUrnLaw`, transported to the urn.
- **Dirichlet-categorical draws form an urn (2.4)**: show that draws that are conditionally i.i.d. categorical given a parameter with law `Dir(a)` satisfy `IsPolyaUrn`. The supplier `ConditionallyIIDWith.jointLaw_eq_disintegration` and the Dirichlet moment identity [`integral_prod_pow_dirichletMeasure_eq_polyaWordProb`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Mixture.html#TauCeti.Probability.integral_prod_pow_dirichletMeasure_eq_polyaWordProb) are both in the tree.
- **The rule of succession (4.1)**: the two-colour coin-flip version of 2.4, with a Beta prior. It needs only 1.1 and 2.1, both proved, and `coinKernel` is available.
- **Conditional i.i.d. given the limit, and the proportion as a conditional expectation (3.3, 3.4)**: 3.3 waits on 3.2. 3.4 needs only the martingale 3.1 and the convergence theorem, given an almost-sure limit.
- **The posterior and the Beta limit (3.5, 4.2)**: 4.2 follows from 3.2 and 3.3. The posterior `Dir(a + k)` also needs `posterior_multinomial_dirichletMeasure` from the ConjugatePriorsAndPosteriorUpdates roadmap, which the tree index does not hold.
