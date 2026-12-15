<!--tauceti-status:v1 {"roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"predictive rule, recognition from predictive probabilities, path law as the Dirichlet mixture polyaUrnLaw, Dirichlet-categorical draws give an urn","state":"untouched"},{"id":"Layer 3","remaining":"martingale of proportions, a.s. Dirichlet limit, conditional i.i.d. given the limit, proportion as conditional expectation, posterior Dir(a + k)","state":"untouched"},{"id":"Layer 4","remaining":"rule of succession and the Beta limit with coin flips given it, for two colours","state":"untouched"}],"readme_sha":"211da88efe74d45016959bc5e958c848fc8aa62bce8a760974e4f54a9237fc46","roadmap":"PolyaUrnsAndExchangeableSequences","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PolyaUrnsAndExchangeableSequences

This file documents the status of the PolyaUrnsAndExchangeableSequences roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the law of the draws, is done for any finite number of colours: the word probability, exchangeability, the Dirichlet–multinomial and beta-binomial count laws, and the merging of colours are all proved. Layers 2–4 have not begun. These are the predictive rule and the Dirichlet mixture, the martingale and almost-sure limit theory, and the two-colour Beta statements.

### Named results

- **The Pólya word-probability formula**: a sequence of `n` draws with `k_c` draws of colour `c` has probability `∏ c, (a c)⁽ᵏᶜ⁾ / A⁽ⁿ⁾`, which depends only on the counts ([`polyaWordProb_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.polyaWordProb_eq)).
- **Exchangeability of the Pólya urn**: permuting the first `n` draws does not change their joint law, so the urn is the standard example of an exchangeable sequence that is not independent ([`IsPolyaUrn.exchangeable`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn.exchangeable)).
- **The Dirichlet–multinomial law of the counts**: the vector of colour counts among the first `n` draws has the Dirichlet–multinomial law with `n` trials and parameters `a` ([`IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure)).
- **The beta-binomial law of a block count**: for a proper nonempty set `s` of colours, the number of draws in `s` is beta-binomial with parameters the weight of `s` and the weight of its complement ([`IsPolyaUrn.map_card_eq_betaBinomialMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Counts.html#TauCeti.Probability.IsPolyaUrn.map_card_eq_betaBinomialMeasure)).
- **Merging colours**: pushing an urn forward along a surjection of colours gives a Pólya urn whose weights are the fibre sums, so every two-class grouping is a two-colour urn ([`IsPolyaUrn.comp_surjective`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn.comp_surjective)).

### Notable definitions and infrastructure

- **The Pólya urn predicate**: [`IsPolyaUrn`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.IsPolyaUrn) characterises a draw process by the probabilities of its finite prefixes, with no conditional probability in the definition. Every later layer states its results for processes satisfying it.
- **The word probability and its one-step recursion**: [`polyaWordProb`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.polyaWordProb), together with [`polyaWordProb_snoc`](https://taucetiproject.org/docs/TauCeti/Probability/PolyaUrn/Basic.html#TauCeti.Probability.polyaWordProb_snoc), which says that appending a colour multiplies by `(a c + k_c)/(A + n)`. This is the computation behind the predictive rule (2.1) and the recognition theorem (2.2).

### Roadmap coverage

Layer 1 is done: all five milestones (1.1–1.5) are in the tree under their roadmap names. Layers 2, 3 and 4 are untouched. A search of the tree index finds none of their target declarations: no `urnProportion`, `drawFiltration` or `polyaUrnLaw`, no predictive-rule or path-law theorem, no martingale or limit theorem, and no two-colour Beta statement.

## The frontier

- **The predictive rule (2.1) and recognition (2.2)**: prove that given the first `n` draws, the next colour is `c` with conditional probability `(a c + S_n^c)/(A + n)`, and its converse for filtrations adapted with one step of delay. This needs the definitions `drawFiltration` and `urnProportion`; the prefix recursion is already available.
- **The path law as a Dirichlet mixture (2.3, 2.4)**: identify the path law with `polyaUrnLaw`, the mixture over `Θ ~ Dir(a)` of i.i.d. categorical draws. This gives existence of Pólya urns; the converse is that conditionally i.i.d. categorical draws with a Dirichlet parameter form an urn.
- **The martingale (3.1)**: show that each colour proportion is a martingale for the draw filtration. It follows directly from 2.1.
- **The Blackwell–MacQueen limit (3.2–3.5)**: prove almost-sure convergence of proportions and frequencies to a `Dir(a)`-distributed point `Θ`, the draws conditionally i.i.d. given `Θ`, the proportion as `E[Θ_c | past]`, and the posterior `Dir(a + k)`. This depends on 2.3 and 3.1.
- **Two colours (4.1, 4.2)**: state the Bayes–Laplace rule of succession and the Beta limit with coin flips given it. These are specialisations once Layers 2 and 3 are in place.
