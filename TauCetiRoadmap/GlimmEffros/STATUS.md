<!--tauceti-status:v1 {"roadmap":"GlimmEffros","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the graphs H_J and E_J, the even/odd choice, odometer generation of E₀, and the analytic parametrization lemmas","state":"untouched"},{"id":"Layer 1","remaining":"§1.2 invariant discrete supersets (Miller's Proposition 2) and §1.3 smoothness from a local coloring","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"93a715347c5b6164e925e2d50f36426946a64e5d4f50b049412dffe543ae6471","roadmap":"GlimmEffros","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GlimmEffros

This file documents the status of the GlimmEffros roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first section of Layer 1, closure of smoothness under countable intersections and refinement by Borel kernels, is proved. The rest of Layer 1 is open. Layers 0 and 2–5 have not begun: the graphs `H_J`, the local G₀ dichotomy, Miller's Proposition 11 and the Glimm–Effros dichotomy itself. The easy half of the dichotomy predates the roadmap: [a relation that E₀ Borel-reduces to is not smooth](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/EZero.html#TauCeti.not_isSmooth_of_borelReducible_eZero).

### Named results

- **Countable intersections of smooth relations are smooth** — if each of countably many equivalence relations Borel-reduces to equality on Cantor space, so does their intersection, through the product of the reductions ([`Setoid.isSmooth_iInf`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_iInf)).
- **Refinement by a Borel kernel preserves smoothness** — intersecting a smooth relation with the kernel of a measurable map into a countably separated space leaves it smooth. This is how §1.3 and the derivative step of §2.2 will produce smooth `F' = F ⊓ ker ψ` ([`Setoid.IsSmooth.inf_ker`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.IsSmooth.inf_ker)).

### Notable definitions and infrastructure

- **Kernels and the top relation are smooth.** The [kernel of a measurable map](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_ker) into a countably separated space is smooth, and [the universal relation](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_top) is smooth. The second is the base case `(⊤, univ)` of the recursion in §2.3.
- **Existing suppliers.** Invariant Lusin separation ([`Setoid.exists_invariant_measurableSet_separating`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/InvariantSeparation.html#Setoid.exists_invariant_measurableSet_separating)) and the [Kechris–Solecki–Todorcevic superset lemma](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelColoring.html#SetRel.exists_measurableSet_isIndependent_superset) are both in place, and these are the inputs §1.2 and §2.2 need.

### Roadmap coverage

Layer 1 is partial: §1.1 is done, including the check that `⊤` is smooth, while §1.2 (invariant discrete supersets, Miller's Proposition 2) and §1.3 (smoothness from a local coloring) are not in the tree. Layer 0 is untouched. A search of the tree index finds no `orientedHJ`, `eJ`, dense pairs of words, even/odd choice, odometer generation of E₀, or the §0.3 parametrization lemmas. Layers 2, 3, 4 and 5 are untouched: there is no local G₀ dichotomy, no Proposition 11, no `glimm_effros`, and no reducibility form. Tau Ceti's [Mycielski theorem](https://taucetiproject.org/docs/TauCeti/Topology/Baire/Mycielski.html#TauCeti.mycielski) exists, but it is not Proposition 11.

## The frontier

- **Invariant discrete supersets (§1.2).** Miller's Proposition 2 remains: an analytic set independent for `F ∖ E` lies in an `E`-invariant Borel independent set, obtained by alternating the independent-superset lemma with `E`-saturation `ω` times. It needs only the §0.3 fact that saturations of analytic sets are analytic.
- **Analytic parametrization (§0.3).** A continuous surjection `(ℕ → ℕ) → X` when `E` has analytic graph, and analyticity of product-σ-algebra sets through it. Small, and it is a prerequisite of §§1.2, 1.3 and 2.2.
- **Smoothness from a local coloring (§1.3).** With §1.2 and §1.1's [refinement lemma](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.IsSmooth.inf_ker), `E = F ⊓ ker ψ` gives smoothness of `E`. Only §1.2 blocks it.
- **The graphs `H_J` and the even/odd choice (§0.1), and the odometer generation of E₀ (§0.2).** These are self-contained combinatorics on Cantor space, and they are needed by Layers 2 and 3.
- **The local G₀ dichotomy (Layer 2).** This is the bulk of the roadmap: approximations, terminality, the countable-length recursion and the fusion argument. It depends on all of Layers 0 and 1.
