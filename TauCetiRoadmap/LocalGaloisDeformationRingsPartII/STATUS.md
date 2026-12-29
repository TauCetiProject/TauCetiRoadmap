<!--tauceti-status:v1 {"roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the tame inertial type as an inertia representation (§0.1), genericity (§0.2), depth loss (§0.4), and the weights of a type (§0.5)","state":"partial"},{"id":"Layer 1","remaining":"normalized Frobenius matrices, shapes, and existence of gauge bases","state":"untouched"},{"id":"Layer 2","remaining":"monodromy derivation, monodromy condition, and explicit jet equations with remainders","state":"untouched"},{"id":"Layer 3","remaining":"§§3.3–3.10: monomial φ-modules, Kummer-tower tame quotients, classification, cyclotomic freeness, restriction to G_{K∞}","state":"partial"},{"id":"Layer 4","remaining":"admissible types, semisimple residual Kisin modules, and the weight–shape matching","state":"untouched"},{"id":"Layer 5","remaining":"small-Hodge quotient, chart matrices and I∞, the tensor product over embeddings, the model-to-chart map, and §§5.6–5.8","state":"partial"},{"id":"Layer 6","remaining":"single-type presentation, Hodge-labelled components, and reduced special fibres","state":"untouched"},{"id":"Layer 7","remaining":"common charts, multiple-type presentation, and the integral membership of p","state":"untouched"}],"readme_sha":"a582b528be4af41c88a72e1217526ee124ba5ad4293e3988ef0b44753bf4b30f","roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: LocalGaloisDeformationRingsPartII

This file documents the status of the LocalGaloisDeformationRingsPartII roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic side of Layer 5 is largely in place for a single embedding. That covers the crossing lemma, the polynomial chart model with its Jacobian bound and effective approximation, and its reduced, flat, two-component power-series form. The combinatorics of tame presentations is done for goodness (Layer 3) and for the orientation (Layer 0). Nothing has started that needs tame inertial types as representations, Kisin modules or Galois deformation rings: Layers 1, 2 and 4, the actual chart of Layer 5, and the presentation theorems of Layers 6–7.

### Named results

- **The power-series chart has two components.** Over a complete regular local ring with `p = ϖⁿ·(unit)`, the chart ideal of each shape is radical with a torsion-free quotient. Its minimal primes are exactly the (2,1) and (3,0) component ideals, provided 2, a, a − 1, a − 2 and a + 1 are units ([`TauCeti.GaugeChart.minimalPrimes_seriesIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/PowerSeries.html#TauCeti.GaugeChart.minimalPrimes_seriesIdeal), [`TauCeti.GaugeChart.isRadical_seriesIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/PowerSeries.html#TauCeti.GaugeChart.isRadical_seriesIdeal)).
- **The effective Jacobian bound.** When 2 is a unit and the starred coordinate dividing the last equation is inverted, p³ lies in the chart ideal plus the ideal of 5 × 5 Jacobian minors, in every chart. This is BHHMS23, Lemma 4.2.3 ([`TauCeti.GaugeChart.apply_C_pow_three_mem_map_ideal_sup_jacobianMinorsIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/JacobianBound.html#TauCeti.GaugeChart.apply_C_pow_three_mem_map_ideal_sup_jacobianMinorsIdeal)).
- **Effective approximation in the gauge charts.** An approximate zero of the chart equations modulo a high power of p, at which the inverted coordinate is a unit, lifts to an exact zero. This is Elkik's lemma with h = 3 ([`TauCeti.GaugeChart.exists_aeval_equations_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/Approximation.html#TauCeti.GaugeChart.exists_aeval_equations_eq_zero)).
- **The crossing lemma.** `X i * X j + C (ϖ ^ d) * u` is irreducible over any domain, and prime once the power-series ring is factorial, which holds over regular local coefficients. (BHHMS23, Lemma 3.3.1) ([`MvPowerSeries.prime_X_mul_X_add_C_pow_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.prime_X_mul_X_add_C_pow_mul)).
- **Alcove presentations are good.** Every presentation in the lowest alcove passes the orbit-sum non-divisibility test (BHHMS23, Lemma 3.2.3) ([`TauCeti.TamePresentation.isGood_of_lowestAlcove`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/GoodPresentation.html#TauCeti.TamePresentation.isGood_of_lowestAlcove)).

### Notable definitions and infrastructure

- **The gauge charts, polynomial and in power series.** These are the five chart equations for each admissible shape in eight parameters, with the chart ideal and its two Hodge-labelled component ideals. Eliminating four coordinates reduces each chart to one equation in four variables ([`TauCeti.GaugeChart.equations`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/Basic.html#TauCeti.GaugeChart.equations), [`TauCeti.GaugeChart.exists_seriesIdeal_eq_comap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GaugeChart/PowerSeries.html#TauCeti.GaugeChart.exists_seriesIdeal_eq_comap)).
- **Good tame presentations.** The orbit-sum condition of §3.1 is the hypothesis that the classification of §3.6 will consume ([`TauCeti.TamePresentation.IsGood`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/GoodPresentation.html#TauCeti.TamePresentation.IsGood)).
- **Exponent vectors and orientation.** The exponent vectors `a′⁽ʲ⁾` and the orientation `s′_or` are defined, and the orientation provably sorts the exponents. They supply the exponents of the future tame type and the conjugation normalizing the Frobenius matrices of §1.1 ([`TauCeti.TamePresentation.typeExponent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Orientation.html#TauCeti.TamePresentation.typeExponent), [`TauCeti.TamePresentation.strictAnti_typeExponent_comp_orientation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/Orientation.html#TauCeti.TamePresentation.strictAnti_typeExponent_comp_orientation)).

### Roadmap coverage

Three layers are partial and the rest are untouched.

- **Layer 0** has all of §0.3, but from §0.1 only the integer exponent vectors. The tame type itself, genericity (§0.2), depth loss (§0.4) and the weights of a type (§0.5) are missing.
- **Layer 3** has §§3.1–3.2, and §§3.3–3.10 have not started.
- **Layer 5** has these pieces:
  - from §5.2, the model equations and component ideals, now also in the power-series ring of one embedding;
  - §5.3 in substance;
  - all of §5.4;
  - the approximation statement of §5.5;
  - the per-embedding part of the route to §5.8.

  Still missing are §5.1, the chart matrices and I∞ of §5.2, the tensor product over embeddings, the map onto the actual chart, and §§5.6–5.8.
- **Layers 1, 2, 4, 6 and 7** are untouched.

## The frontier

- **The model over all embeddings.** One embedding is done. What remains is the completed tensor product `R = ⊗̂_j R_j` and its `2^f` components of relative dimension `3f`. This needs `DeformationAndDerivedPatchingAlgebra` §§1.12 and 4.6, plus the geometric integrality and relative dimension 3 of each single-embedding component, which nothing states yet.
- **The packaged crossing prime.** The chart proof uses crossing primality over regular local coefficients with no factoriality hypothesis. The roadmap's own statement over 𝒪⟦x₁, …, xₙ⟧ for a complete discrete valuation ring, `crossing_prime`, is still not stated as a declaration. It should be a short specialization.
- **Depth and depth loss (§§0.2, 0.4).** `N`-depth can be stated beside the orientation material. The one-unit loss needs the extended affine Weyl group stabilizing the lowest alcove.
- **Tame inertial types (§0.1).** The exponents exist. What is missing is the sum of Teichmüller lifts of fundamental characters as an inertia representation, with the Artin normalization the roadmap records as gap:fundamental-character-artin.
- **Monomial étale φ-modules (§3.3).** This is the next step towards the classification of §3.6. It needs the étale φ-module category and its realization functor from `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.39.
