<!--tauceti-status:v1 {"roadmap":"GowersUniformityNorms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 Hölder integrability of cube products; the count of even-weight cube vertices","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5167d187369c0cd3a3e80e00422659a60b0d2203feba94c0a13e7a0a12c32af4","roadmap":"GowersUniformityNorms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: GowersUniformityNorms

This file documents the status of the GowersUniformityNorms roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations exist so far, and they are mostly in place: the discrete-cube operations, uniqueness of invariant probability measures, and measure preservation for cube maps. The integrability of cube products, the last part of Layer 0, is still missing. No box norm, directional box norm or Gowers norm has been defined, so Layers 1 to 7 have not begun.

### Named results

- **Uniqueness of invariant probability measures** — two left-invariant probability measures on a measurable group are equal ([`isAddLeftInvariant_eq_of_isProbabilityMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.Measure.isAddLeftInvariant_eq_of_isProbabilityMeasure)). The roadmap's other facts about measured groups follow from it: the measure is also invariant under negation, and convolving it with any probability measure returns it.
- **Homomorphisms preserve invariant measures** — a measurable surjective homomorphism carries the invariant probability measure of its source to that of its target ([`AddMonoidHom.measurePreserving_of_isProbabilityMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#AddMonoidHom.measurePreserving_of_isProbabilityMeasure)). Pullback invariance of the Gowers norms in Layer 3 will need it.
- **Mixing two independent samples** — taking each coordinate from one of two independent samples of a product of probability measures gives another sample of that product ([`measurePreserving_piecewise`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi.html#TauCeti.measurePreserving_piecewise)). This shows that the box-vertex maps preserve measure.
- **Change of variables for cubes** — sending `(x, y⁰, y¹)` to `x + Σ y⁰` and the coordinatewise differences `y¹ − y⁰` preserves measure, with each target coordinate following the difference law of its direction ([`measurePreserving_add_comp_prod_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/InvariantProbabilityMeasure.html#MeasureTheory.measurePreserving_add_comp_prod_sub)). Layer 2's difference laws are built on this step.

### Notable definitions and infrastructure

- **The cube operations** [`conjPow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.conjPow), [`shift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.shift) and [`select`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.select) appear in the integrand of every norm on the roadmap. Each has a rule for peeling off the first coordinate, and sums and products over the cube [split in half](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.html#TauCeti.DiscreteCube.prod_cons) the same way, so the inductive formulas can proceed one coordinate at a time. The roadmap's `weight` is the Hamming norm here.
- **The finite-group bridge**: the uniform measure on a finite group is an invariant probability measure, and integrating against it [is the average](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Finite/Basic.html#TauCeti.Probability.integral_uniformOn_univ_eq_expect) `𝔼 x, f x`. Through this, results proved in general measure-theoretic form specialise to finite combinatorics.

### Roadmap coverage

Layer 0 is partly done. §0.1 has its operations and coordinate-splitting identities, but nothing yet counts the `2^(k-1)` even-weight vertices. §0.2 is effectively complete: it has the uniqueness consequences, the measure-preserving cube and box maps, the change of variables to difference laws, and the finite-group case. §0.3, the Hölder bound making cube products integrable, has not been started. Layers 1 through 7 are untouched: box norms, directional box norms, Gowers norms, the `U^2` Fourier identity, the generalised von Neumann theorem, relative Gowers norms with Freiman transport, and concatenation.

## The frontier

- **Integrability of cube products (§0.3)** — show that `∏_ω conjPow ω (F_ω ∘ v_ω)` is integrable with the generalised Hölder bound `∏_ω ‖F_ω‖_{L^{2^k}}`, then apply it to the cube shapes of §0.2. Every later layer depends on this to know that its integrals converge.
- **Even-weight count (§0.1)** — show that for `k ≥ 1`, exactly `2^(k-1)` vertices have even weight. This is a small step that completes the cube API.
- **Box inner product and its inductive formula (§1.1–1.2)** — define `boxInner` and `boxNorm` on a product of probability spaces, and prove that the inner product of a constant family is real and nonnegative. This needs §0.3.
- **Gowers–Cauchy–Schwarz for box norms (§1.3)** — the first headline inequality. It comes after §1.2 and uses the coordinate-permutation invariance of §1.4.
- **Multiplicative derivatives (§3.1)** — they depend only on §0.1, so `mulDeriv` and the product formula for the iterated derivative could start now, alongside Layer 1.
