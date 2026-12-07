<!--tauceti-status:v1 {"roadmap":"MarkovRandomFieldsAndAutoModels","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsMarkovRandomField, its agreement with the finite local Markov property, and full conditionals as versions of condDistrib (1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"canonical potential via full conditionals, the Hammersley–Clifford theorem (2.2) and block conditionals (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6060ef58bf3c93929eedc1758c6fdc99ebb80d3ac7cd3a5df872a7e432afdf4a","roadmap":"MarkovRandomFieldsAndAutoModels","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: MarkovRandomFieldsAndAutoModels

This file documents the status of the MarkovRandomFieldsAndAutoModels roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Brook's-lemma part of Layer 1 is done, along with the Möbius-inversion core of Layer 2. Still missing from those layers are the Markov property and its links to Mathlib and to the finite theory, the formula for the potential in terms of full conditionals, the Hammersley–Clifford theorem and the block form. Layers 3–6 (auto-models, Gaussian autoregressions, coding sets and the Gibbs sampler) have not been started.

### Named results

- **Brook's lemma** — the ratio `π(x)/π(y)` is the product, over the sites in order, of ratios of full conditionals at the intermediate configurations, provided those configurations have positive density ([`brook_factorization`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/Brook.html#TauCeti.brook_factorization)). On countable spaces the hypothesis can be replaced by Besag's positivity condition ([`brook_factorization_of_satisfiesPositivity`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/Brook.html#TauCeti.brook_factorization_of_satisfiesPositivity)).
- **Determination by full conditionals** — two densities with the same full conditionals and the same nonzero finite total mass are equal, provided the first is positive and has proper normalizers ([`eq_of_fullConditional_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/Brook.html#TauCeti.eq_of_fullConditional_eq)).
- **Determination under the positivity condition** — on countable state spaces, a law with the positivity condition is determined by its full conditionals and its total mass, so equal full conditionals force equal supports ([`eq_of_fullConditional_eq_of_satisfiesPositivity`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/Brook.html#TauCeti.eq_of_fullConditional_eq_of_satisfiesPositivity)).
- **The canonical potential theorem** — for any density and reference configuration, `log π` is the sum of interaction terms `V_A`, each depending only on the coordinates in `A` and vanishing when one of those coordinates takes its reference value ([`canonicalPotential_spec`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/CanonicalPotential.html#TauCeti.canonicalPotential_spec)).
- **Uniqueness of the canonical potential** — any family with those three properties is the canonical potential ([`eq_canonicalPotential`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/CanonicalPotential.html#TauCeti.eq_canonicalPotential)).

### Notable definitions and infrastructure

- **Pointwise full conditionals** ([`fullConditional`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/FullConditional.html#TauCeti.fullConditional), with [`siteNormalizer`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/FullConditional.html#TauCeti.siteNormalizer)) are defined from a density against a product of reference measures, so countable and continuous state spaces are handled together. They are invariant under rescaling and are probability densities where the normalizer is proper. Everything later in the roadmap is stated in these terms.
- **The positivity condition** ([`SatisfiesPositivity`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/FullConditional.html#TauCeti.SatisfiesPositivity)) says that the support is the product of the marginal supports, defined through [`marginalMass`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/FullConditional.html#TauCeti.marginalMass). It guarantees that a configuration built by mixing coordinates of two supported configurations is itself supported, which is what Brook's lemma needs.
- **The canonical potential** ([`canonicalPotential`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovRandomField/CanonicalPotential.html#TauCeti.canonicalPotential)) is the alternating sum `∑_{B ⊆ A} (−1)^{|A∖B|} log π(x^B)`. It is the object in which the Hammersley–Clifford and auto-model theorems will be stated.

### Roadmap coverage

Layer 1 is partial. Section 1.1 and Brook's lemma with both uniqueness corollaries (1.4) are done. The Markov random field predicate, its agreement with the finite local Markov property (1.2), and the identification of full conditionals with Mathlib's `condDistrib` and `CondIndepFun` (1.3) have not landed. Layer 2 is partial: Möbius inversion and uniqueness from 2.1 are done, but the full-conditional formula for the potential, the Hammersley–Clifford theorem with its canonical and nonnegative forms (2.2), and the block conditionals (2.3) are not. Layers 3, 4, 5 and 6 are untouched. Layer 6 does not depend on Layers 2–5 and could start now.

## The frontier

- **Markov random fields** — define the Markov property for full conditionals given a graph, and prove that with counting measures it agrees with the finite local Markov property of GraphicalModelsAndConditionalIndependence. That needs that roadmap's local definitions.
- **The canonical potential through full conditionals** — express `V_A` as an alternating sum of log ratios of full conditionals for a positive density with proper normalizers. This is the bridge from 2.1 to Hammersley–Clifford.
- **The Hammersley–Clifford theorem** — a positive density with proper normalizers is Markov for a graph exactly when its canonical potential vanishes off cliques, and every product of nonnegative clique functions is Markov. It is blocked on the two items above.
- **Full conditionals as conditional laws** — show that the pointwise full conditionals are versions of Mathlib's `condDistrib` on standard Borel spaces, via Fubini and uniqueness of disintegrations.
- **The finite Gibbs sampler** — single-site update kernels, sweeps and random scans, reversibility and invariance, and Doeblin-type uniform convergence. It does not depend on anything that is missing here.
