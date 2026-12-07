<!--tauceti-status:v1 {"roadmap":"FiniteGibbsPointProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"standard Borel, measurable configuration operations, the bridge to the general Poisson process, densities and the Georgii–Nguyen–Zessin formula","state":"partial"},{"id":"Layer 2","remaining":"normalisability (2.2): Ruelle integrability, the constant bound h(∅)e^{(β−1)μ(W)}, and 0 \u003c ∫ h \u003c ∞","state":"partial"},{"id":"Layer 3","remaining":"conditional independence of unrelated regions for a Markov density (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"72a3117ea7570863bd9c242fc14ccebaa8424c2fb9b8117625af2c5aa6faba3f","roadmap":"FiniteGibbsPointProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: FiniteGibbsPointProcesses

This file documents the status of the FiniteGibbsPointProcesses roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is in place: the Hammersley–Clifford–Ripley–Kelly theorem and the first stability section (2.1) are proved, and the Poisson reference law exists with its normalisation and Poisson sums. Layers 1–3 are each only partly done. The analytic results that turn these into probability (normalisability, the Georgii–Nguyen–Zessin formula, conditional independence) have not landed. Layers 4–8 (models, Gibbs measures, likelihood, kernel ergodicity, birth–death sampler) have not begun.

### Named results

- **The Hammersley–Clifford–Ripley–Kelly theorem**: for a reflexive relation, a function on finite sets is a Markov function exactly when it is a product of interactions over subsets, with the interaction equal to `1` off the cliques ([`isMarkovFunction_iff`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Markov.html#TauCeti.Probability.isMarkovFunction_iff)).
- **Factorisation by the conditional intensity**: a hereditary function equals its value at `∅` times its Papangelou intensities along any enumeration of the points ([`eq_mul_prod_papangelou`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Papangelou.html#TauCeti.Probability.eq_mul_prod_papangelou)).
- **The generating function of the point count**: under the Poisson law of a window whose intensity has no atoms there, `∫ β^{n(x)} = e^{(β−1)μ(W)}` ([`lintegral_pow_card_poissonConfigLaw`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PoissonConfigLaw.html#TauCeti.lintegral_pow_card_poissonConfigLaw)).
- **Local stability implies Ruelle stability**: a locally stable function satisfies `h(x) ≤ h(∅) ∏_{ξ ∈ x} φ(ξ)` on the window ([`IsLocallyStable.isRuelleStable`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Stability.html#TauCeti.Probability.IsLocallyStable.isRuelleStable)). The other two consequences in the README, heredity and the bound on the Papangelou intensity, are proved as separate lemmas rather than one combined statement.
- **Factorisation across unrelated sets**: a Markov function splits as `g(x ∖ B) k(x ∖ A)` when no point of `A` is related to a point of `B`. This is the algebraic step towards the global Markov property ([`markov_density_factorization`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Markov.html#TauCeti.Probability.markov_density_factorization)).

### Notable definitions and infrastructure

- **The configuration σ-algebra** ([`configMeasurableSpace`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PoissonConfigLaw.html#TauCeti.configMeasurableSpace)): the final σ-algebra of the maps sending a tuple to its set of entries. It contains Mathlib's membership σ-algebra, and it makes the point count measurable. Every law in the roadmap lives on it.
- **The Poisson reference law** ([`poissonConfigLaw`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PoissonConfigLaw.html#TauCeti.poissonConfigLaw)): the Poisson sum over tuples that every later density is taken against. Its integral formula ([`lintegral_poissonConfigLaw`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PoissonConfigLaw.html#TauCeti.lintegral_poissonConfigLaw)) is the tool for the integrability bounds of Layer 2 and the Georgii–Nguyen–Zessin formula.
- **The Papangelou intensity** ([`papangelou`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Papangelou.html#TauCeti.Probability.papangelou)): `f(x ∪ {ξ})/f(x)`, read as `0` where `f(x) = 0`. Stability, the Markov property and later the Gibbs characterisation are all phrased through it.

### Roadmap coverage

Layer 1 is partial. In 1.1, `toConfig`, the configuration σ-algebra and its universal property are done, and the point count is measurable. Standard Borelness, the other measurable operations, measurable sums over the points and the point-measure conversions are not. In 1.2, the law, its normalisation, the Poisson sums and the count generating function are done, but the bridge to the general Poisson process is not. In 1.3, heredity, the Papangelou intensity and its factorisation are done, but configuration densities, Poisson densities, the Georgii–Nguyen–Zessin formula and determination of the law by the intensity are not. Layer 2 is partial: 2.1 is done and 2.2 (normalisability) is untouched. Layer 3 is partial: 3.1 is done, and in 3.2 the factorisation is done but conditional independence is not. Layers 4–8 are untouched.

## The frontier

- **Normalisability (2.2)**: integrability under Ruelle stability, the explicit bound `∫ h ≤ h(∅) e^{(β−1)μ(W)}` for a constant bound, and `0 < ∫ h < ∞`. The pointwise bound by `h(∅) ∏ φ` and the count generating function are already proved, so the constant-bound case should follow directly.
- **Measurable structure of configurations (1.1)**: standard Borelness of `Finset S` and measurability of adding, removing and restricting points. The Georgii–Nguyen–Zessin formula and conditional independence both need these.
- **Densities and the Georgii–Nguyen–Zessin formula (1.3)**: `HasConfigDensity`, Poisson densities, the formula itself, and determination of the law by the Papangelou intensity. They depend on the measurable sums over points from 1.1.
- **Conditional independence for Markov densities (3.2)**: the algebraic factorisation is done. What remains is the probabilistic statement, which needs the measurable restrictions of 1.1 and the density framework of 1.3.
- **The Strauss and hard-core processes (4.1)**: the Markov and local-stability machinery they instantiate is available. Integrability needs 2.2, and the non-integrability for `γ > 1` is a separate argument.
