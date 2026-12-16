<!--tauceti-status:v1 {"roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3 path law equals polyaUrnLaw (Dirichlet mixture, existence of urns); 2.4 Dirichlet-categorical conditionally i.i.d. draws form an urn","state":"partial"},{"id":"Layer 3","remaining":"3.2 a.s. Dirichlet limit, 3.3 conditional i.i.d. given the limit, 3.4 proportion as conditional expectation, 3.5 posterior Dir(a + k)","state":"partial"},{"id":"Layer 4","remaining":"4.1 rule of succession via coinKernel mixtures; 4.2 Beta limit with coin flips given it","state":"untouched"}],"readme_sha":"52de44574c946924da1ba7783ec90c6f0ce8e71b834cd6b6cbde5fb44a48418a","roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: PolyaUrnsAndExchangeableSequences

This file documents the status of the PolyaUrnsAndExchangeableSequences roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the law of the draws, is done for any finite number of colours. Layer 2 has its conditional-probability half: the predictive rule and its converse are proved, but the Dirichlet-mixture law of the path is not. Layer 3 has only the martingale. The almost-sure Dirichlet limit and everything built on it have not begun, and neither has Layer 4.

### Named results

- **The predictive rule** — given the first `n` draws, the next draw has colour `c` with conditional probability `(a c + S_n^c)/(A + n)`, the current proportion of that colour ([`IsPolyaUrn.condExp_indicator_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.IsPolyaUrn.condExp_indicator_eq)).
- **Recognition from the predictive probabilities** — under a probability measure with positive weights, a process whose predictive probabilities are these proportions, for a filtration that sees each draw one step late, is a Pólya urn. Together with the predictive rule, this characterises the urn ([`isPolyaUrn_of_condExp_indicator`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.isPolyaUrn_of_condExp_indicator)).
- **The martingale of proportions** — for each colour, the urn proportion is a martingale for the filtration of past draws ([`IsPolyaUrn.martingale_urnProportion`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.IsPolyaUrn.martingale_urnProportion)).
- **The Pólya word-probability formula and exchangeability** — a word with `k_c` draws of colour `c` has probability `∏ c, (a c)⁽ᵏᶜ⁾ / A⁽ⁿ⁾`. This depends only on the counts, so the draws are exchangeable ([`polyaWordProb_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.polyaWordProb_eq), [`IsPolyaUrn.exchangeable`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn.exchangeable)).
- **The Dirichlet–multinomial law of the counts** — the colour counts among the first `n` draws are Dirichlet–multinomial with parameters `a`. Grouping colours into a block gives a beta-binomial count ([`IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure), [`IsPolyaUrn.map_card_eq_betaBinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_card_eq_betaBinomialMeasure)).

### Notable definitions and infrastructure

- **The Pólya urn predicate**: [`IsPolyaUrn`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn) fixes the probability of every finite prefix by the word probability, so no conditional probability enters the definition. The predictive rule is what connects it to the conditional-expectation picture.
- **The urn proportion**: [`urnProportion`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Predictive.html#TauCeti.Probability.urnProportion), with its one-step update, bounds and integrability, is the process whose almost-sure limit Layer 3 is about.
- **The filtration of past draws**: [`drawFiltration`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Draw.html#TauCeti.Probability.drawFiltration) is the σ-algebra of the draws strictly before time `n`, identified with the pullback of the product σ-algebra along the prefix map. This turns conditional expectations into finite sums over prefix events.

### Roadmap coverage

Layer 1 is done (1.1–1.5). Layer 2 is partial: the predictive rule (2.1) and recognition (2.2) are proved. The tree index has no `polyaUrnLaw` and no `isPolyaUrn_iff_pathLaw_eq` or `isPolyaUrn_of_conditionallyIIDWith`, so the path law as a Dirichlet mixture (2.3) and the converse for Dirichlet-categorical draws (2.4) remain. Layer 3 is partial: the martingale (3.1) is proved, but the index has none of `exists_tendsto_dirichletMeasure`, `conditionallyIIDWith_limit`, `urnProportion_ae_eq_condExp` or `cond_map_weightVector_eq_dirichletMeasure` (3.2–3.5). Layer 4 is untouched: neither `isPolyaUrn_of_conditionallyIIDWith_coinKernel` (4.1) nor `exists_tendsto_betaMeasure` (4.2) is present.

## The frontier

- **The path law as a Dirichlet mixture (2.3)**: show that the path law of an urn is `polyaUrnLaw`, the mixture over `Θ ~ Dir(a)` of i.i.d. categorical draws. This also proves that Pólya urns exist. The Tau Ceti suppliers the README names, among them `integral_prod_pow_dirichletMeasure` and `measurable_infinitePi_const`, are in the tree.
- **Dirichlet-categorical draws form an urn (2.4)**: conditionally i.i.d. categorical draws whose parameter has law `Dir(a)` satisfy `IsPolyaUrn`. This is a direct computation via `ConditionallyIIDWith.jointLaw_eq_disintegration`, which is available.
- **The Dirichlet limit (3.2)**: prove that proportions and empirical frequencies converge almost surely to a `Dir(a)`-distributed simplex point. It rests on 2.3 and the strong law on path space.
- **Conditional i.i.d. given the limit, and the posterior (3.3–3.5)**: these follow 3.2. The posterior `Dir(a + k)` (3.5) relies on `posterior_multinomial_dirichletMeasure` from the ConjugatePriorsAndPosteriorUpdates roadmap, which the tree index does not yet hold.
- **Two colours (4.1, 4.2)**: the rule of succession needs only 1.1 and 2.1, both proved, and could be done now. The Beta limit waits on 3.2 and 3.3.
