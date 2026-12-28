<!--tauceti-status:v1 {"roadmap":"DecisionTreeComplexity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the integer-point lemma (needs Markov's inequality), Nisan–Szegedy bs ≤ 2 deg², and Nisan–Smolensky D ≤ deg² · bs","state":"partial"},{"id":"Layer 5","remaining":"the sensitivity theorem deg(f) ≤ s(f)² and bs(f) ≤ 2 s(f)⁴","state":"partial"}],"readme_sha":"f9f967c9162e98fd3c260a2ca2cf3e25db59106f27d96ab66e768a064acc4676","roadmap":"DecisionTreeComplexity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: DecisionTreeComplexity

This file documents the status of the DecisionTreeComplexity roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done: the chain s ≤ bs ≤ C ≤ D, the degree with deg ≤ D, Nisan's bound and every depth bound from certificates and block sensitivity. Layers 4 and 5 each have only their first step, symmetrization and Huang's theorem. None of the inequalities that combine them is proved, so Nisan–Szegedy, Nisan–Smolensky and the sensitivity theorem deg(f) ≤ s(f)² are all still open.

### Named results

- **Huang's theorem** — any set of more than half of the inputs on n variables contains an input with at least √n neighbours in the set, for every n including n = 0 ([`exists_sqrt_le_card_flipBlock_mem`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Huang.html#TauCeti.exists_sqrt_le_card_flipBlock_mem)). A graph-theoretic form for induced subgraphs of the hypercube is also in the tree ([`sqrt_le_maxDegree_induce_hypercube_of_two_pow_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hypercube/Sensitivity.html#SimpleGraph.sqrt_le_maxDegree_induce_hypercube_of_two_pow_lt)).
- **Nisan's bound** — certificate complexity is at most sensitivity times block sensitivity, C(f) ≤ s(f) · bs(f), because a minimal sensitive block has at most s(f) variables ([`certComplexity_le_sensitivity_mul_blockSensitivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Nisan.html#TauCeti.certComplexity_le_sensitivity_mul_blockSensitivity)).
- **Depth from certificates and block sensitivity** — for each value b, D(f) ≤ C^(b)(f) · bs(f) ([`decisionTreeDepth_le_certComplexityOn_mul_blockSensitivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/DepthBound.html#TauCeti.decisionTreeDepth_le_certComplexityOn_mul_blockSensitivity)). The bounds D(f) ≤ bs(f)³ ([`decisionTreeDepth_le_blockSensitivity_pow_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/DepthBound.html#TauCeti.decisionTreeDepth_le_blockSensitivity_pow_three)) and D(f) ≤ C^(0)(f) · C^(1)(f) follow from it.
- **The degree is at most the depth** — a tree of depth d computes a function represented by a polynomial of degree at most d, so deg(f) ≤ D(f) ([`exactDegree_le_decisionTreeDepth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Degree.html#TauCeti.exactDegree_le_decisionTreeDepth)).
- **Minsky–Papert symmetrization** — every real polynomial on the cube has a one-variable polynomial of no larger degree whose value at k gives the average over the inputs with k true variables ([`exists_natDegree_le_eval_mul_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Symmetrization.html#TauCeti.exists_natDegree_le_eval_mul_choose)).

### Notable definitions and infrastructure

- **The exact degree** — [`exactDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Degree.html#TauCeti.exactDegree) is the roadmap's deg(f), the least total degree of a representing real polynomial. The [unique multilinear representative](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Degree.html#TauCeti.existsUnique_exactlyRepresents) attains it. Both remaining layers start here, through maxonomials and the substitution in Nisan–Szegedy.
- **Restriction lemmas** — fixing a set of variables does not raise certificate complexity, and querying a set first costs only its size ([`decisionTreeDepth_le_card_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Basic.html#TauCeti.decisionTreeDepth_le_card_add)). The Nisan–Smolensky bound needs the same recursion.
- **Fully sensitive inputs** — if some input is sensitive to every bit, the chain forces s = bs = C = D = n ([`decisionTreeDepth_eq_of_sensitivityAt_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/FullSensitivity.html#TauCeti.decisionTreeDepth_eq_of_sensitivityAt_eq)). This computes all four measures for [OR](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Basic.html#TauCeti.orFn) and [AND](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Basic.html#TauCeti.andFn) on any number of variables, and it would do the same for parity once parity is defined.

### Roadmap coverage

Layers 1, 2 and 3 are done. The project's names are `exactDegree` and `ExactlyRepresents` rather than the README's `degree` and `Represents`. Among the worked examples, the OR and AND checks of Layer 1 now hold for every n. A search of the tree found no parity, no majority, no four-variable function with s < bs, and no degree computation for AND or OR. Layer 4 is partial: symmetrization (4.1) is proved. A search found no integer-point lemma (4.2), no Nisan–Szegedy inequality (4.3), no Nisan–Smolensky bound (4.4) and no maxonomials. Layer 5 is partial: Huang's theorem (5.1) is proved, but the tree holds neither deg ≤ s² (5.2) nor bs ≤ 2 s⁴ (5.3). The graph declaration that calls itself "the sensitivity theorem, graph form" is Huang's statement about induced subgraphs of the cube, not 5.2.

## The frontier

- **The sensitivity theorem deg(f) ≤ s(f)² (5.2)** — the multilinear representative, its total degree equal to deg(f), and Huang's theorem stated with `flipBlock` are all in place. What remains is the Shi–Yao inclusion–exclusion step: a top-degree monomial makes the function unbalanced between even and odd inputs.
- **The Nisan–Smolensky bound D(f) ≤ deg(f)² · bs(f) (4.4)** — needs only Layers 1 and 2 and the query-then-restrict lemma above. Missing are maxonomials and the fact that restricting through a hitting set lowers the degree.
- **The integer-point lemma (4.2)** — c · m ≤ deg(p)² · (c + b₂ − b₁) for polynomials bounded at the integers of [0, m]. It is blocked on Markov's inequality for the derivative of a polynomial (`abs_derivative_le_sq_mul`, PolynomialInterpolationAndBestApproximation 4.3). A search of the tree found only the probabilistic Markov inequality, not this one.
- **The Nisan–Szegedy inequality bs(f) ≤ 2 deg(f)² (4.3)** — symmetrization is done. What remains is the substitution into b block variables, plus the integer-point lemma.
- **bs(f) ≤ 2 s(f)⁴ (5.3)** — a one-line combination of 4.3 and 5.2 once both land.
