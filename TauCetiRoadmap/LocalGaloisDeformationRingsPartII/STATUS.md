<!--tauceti-status:v1 {"roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tame inertial types, genericity and orientation, depth loss, and Jordan–Hölder weights of σ(τ)","state":"untouched"},{"id":"Layer 1","remaining":"normalized Frobenius matrices, shapes, and existence of gauge bases","state":"untouched"},{"id":"Layer 2","remaining":"monodromy derivation, monodromy condition, and explicit jet equations with remainders","state":"untouched"},{"id":"Layer 3","remaining":"monomial étale φ-modules, tame monomial representations, unramified twists, the classification, and restriction to G_{K∞} (§§3.3–3.7)","state":"partial"},{"id":"Layer 4","remaining":"admissible types, semisimple residual Kisin modules, and the weight–shape matching","state":"untouched"},{"id":"Layer 5","remaining":"small-Hodge quotient, chart matrices and I∞, unconditional crossing primality, the model-to-chart map, and §§5.6–5.8","state":"partial"},{"id":"Layer 6","remaining":"single-type presentation, Hodge-labelled components, and reduced special fibres","state":"untouched"},{"id":"Layer 7","remaining":"common charts, multiple-type presentation, and the integral membership of p","state":"untouched"}],"readme_sha":"67977c0f7ae1ca4807a88cda04a9142e23ee7e6933f6b0746087caa3c21c67c2","roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: LocalGaloisDeformationRingsPartII

This file documents the status of the LocalGaloisDeformationRingsPartII roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic half of Layer 5 is mostly in place. The crossing lemma, the polynomial chart model, its effective Jacobian bound and effective approximation are all proved. Layer 3 has its first two sections, on good presentations. Nothing has started on anything that needs Galois deformation rings, Kisin modules or tame inertial types: Layers 0–2 and 4, the actual chart and comparisons of Layer 5, and the presentation theorems of Layers 6–7.

### Named results

- **The effective Jacobian bound** — when 2 is a unit and the starred coordinate dividing the last chart equation is inverted, p³ lies in the chart ideal plus the ideal of 5 × 5 Jacobian minors, in every chart. In the two outer charts p² already lies in the minor ideal. This is BHHMS23, Lemma 4.2.3 ([`TauCeti.GaugeChart.apply_C_pow_three_mem_map_ideal_sup_jacobianMinorsIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/JacobianBound.html#TauCeti.GaugeChart.apply_C_pow_three_mem_map_ideal_sup_jacobianMinorsIdeal)).
- **Effective approximation in the gauge charts** — an approximate zero of the chart equations modulo a high power of p, at a point where the inverted coordinate is a unit, lifts to an exact zero. This is Elkik's lemma with h = 3, as in the proof of BHHMS23, Proposition 4.2.1 ([`TauCeti.GaugeChart.exists_aeval_equations_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/Approximation.html#TauCeti.GaugeChart.exists_aeval_equations_eq_zero)).
- **Alcove presentations are good** — every presentation whose weights lie in the lowest alcove passes the orbit-sum non-divisibility test (BHHMS23, Lemma 3.2.3) ([`TauCeti.TamePresentation.isGood_of_lowestAlcove`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/GoodPresentation.html#TauCeti.TamePresentation.isGood_of_lowestAlcove)).
- **The crossing lemma** — `X i * X j + C (ϖ ^ d) * u` is irreducible over any domain, and prime once the power-series ring is factorial. Its ideal is never a coordinate ideal, and different unit residues give different ideals (BHHMS23, Lemma 3.3.1) ([`MvPowerSeries.prime_X_mul_X_add_C_pow_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.prime_X_mul_X_add_C_pow_mul)).
- **The crossing hypersurface has two components** — under the same factoriality hypothesis, a product of two crossing elements generates a radical ideal. Its minimal primes are exactly the two factors, and its quotient is torsion-free. This is the local shape of the middle chart ([`MvPowerSeries.minimalPrimes_span_X_mul_X_add_C_pow_mul_mul_X_mul_X_add_C_pow_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.minimalPrimes_span_X_mul_X_add_C_pow_mul_mul_X_mul_X_add_C_pow_mul)).

### Notable definitions and infrastructure

- **The polynomial gauge charts** — the five chart equations for each admissible shape, in eight parameters with a free constant a. They come with the chart ideal and the component ideals of Hodge weights (2,1) and (3,0), and they are the objects that the bound and the approximation are stated for ([`TauCeti.GaugeChart.equations`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/Basic.html#TauCeti.GaugeChart.equations), [`TauCeti.GaugeChart.ideal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/Basic.html#TauCeti.GaugeChart.ideal)).
- **Good tame presentations** — the orbit-sum condition of §3.1, with its two degenerate cases, s_τ = 1 and the rank-two transposition. This is the hypothesis the classification of §3.6 needs ([`TauCeti.TamePresentation.IsGood`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/GoodPresentation.html#TauCeti.TamePresentation.IsGood)).

### Roadmap coverage

Layer 5 is partial. The following are done:

- §5.3's crossing lemma, with primality conditional on factoriality.
- §5.4 in full.
- §5.5's approximation statement.
- From §5.2, the model equations and component ideals.

Still missing in Layer 5:

- §5.1's small-Hodge quotient.
- §5.2's chart matrices, finite-height equations and congruence with I∞.
- The map from the model onto the actual chart in §5.5.
- §§5.6–5.8.

Layer 3 is partial: §§3.1–3.2 are done and §§3.3–3.7 are not started. Layers 0, 1, 2, 4, 6 and 7 are untouched.

## The frontier

- **Unconditional crossing primality** — the tree now holds both inputs as instances: [power series over a regular local ring are regular local](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/MvPowerSeries.html#TauCeti.MvPowerSeries.isRegularLocalRing), and [regular local rings are factorial](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.html#TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid). The factoriality hypothesis should therefore discharge for 𝒪⟦x₁, …, xₙ⟧ over a discrete valuation ring. What remains is to state that specialization, the roadmap's `crossing_prime`; no declaration states it yet.
- **Reduced flat two-component model charts** — §5.8's route needs each model chart to be reduced, 𝒪-flat and with two components. The crossing-hypersurface results supply this in power-series form. What remains is eliminating the four solved coordinates and passing from the polynomial chart ideal to the eight-variable power-series ring.
- **Chart matrices and finite-height equations (§5.2)** — the three matrices `A₁, A₂, A₃` and the fact that the lower coefficients of their determinants give the finite-height equations can be written now. The congruence of each `G_i` with I∞ modulo `p^{N−5}` needs the gauge bases and monodromy jets of Layers 1–2.
- **Monomial étale φ-modules (§3.3)** — this is the next step towards the classification of §3.6, which consumes goodness. It needs the étale φ-module category and its realization functor from `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.39.
- **Tame inertial types (§0.1)** — the tame and Kummer characters of inertia are in the tree, but no Teichmüller-sum type `τ(s, μ+η)` is. The roadmap records the Artin normalization of fundamental characters as gap:fundamental-character-artin. Layers 6–7 remain unstatable until framed deformation rings with potentially crystalline quotients are available.
