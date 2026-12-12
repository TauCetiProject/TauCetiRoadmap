<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Borel marker lemma as stated; natural extensions of products","state":"partial"},{"id":"Layer 1","remaining":"Cesàro and density forms of weak mixing, Markov-shift ergodicity and mixing criteria, relative weak mixing and natural-extension transfer","state":"partial"},{"id":"Layer 2","remaining":"spectral measures of group representations, spectral criteria for weak mixing and mixing, representation criteria, Følner mean ergodic theorem","state":"partial"},{"id":"Layer 3","remaining":"suspension flows, flows defined almost everywhere, rates of mixing, remaining weak-mixing equivalences via time-t maps","state":"partial"},{"id":"Layer 4","remaining":"Abramov induced-map formula, relative entropy and Abramov-Rokhlin, countable-label SMB and entropy decomposition, amenable entropy (4.6-4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (5.6)","state":"partial"},{"id":"Layer 6","remaining":"Brin-Katok, Abramov's formula for flows and suspensions, measure entropy of toral endomorphisms","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (7.4)","state":"partial"},{"id":"Layer 8","remaining":"structure of equilibrium sets, amenable equilibria, specification and Bowen uniqueness, Franco's flow version, RPF theorem","state":"partial"}],"readme_sha":"87ba03e3153a975ece2c9d0add408954b97a1aa41e0aa5257c35140a42ce7bc3","roadmap":"ClassicalErgodicTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The variational principles for continuous maps and real flows are proved. Equilibrium states and measures of maximal entropy now exist unconditionally for expansive systems. Every layer is partial; the amenable branch, Bowen's uniqueness theorem, the Ruelle–Perron–Frobenius theorem, Brin–Katok and the Abramov formulas are open.

### Named results

- **The variational principle for pressure.** For a continuous map of a compact metric space and a continuous potential, topological pressure is the supremum of measure entropy plus mean potential over invariant probabilities. It holds in the extended reals, and there is a matching form for [continuous real flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Variational.html#Flow.flowTopologicalPressure_eq_iSup_measureEntropy_add_integral) ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **Existence of equilibrium states for expansive systems.** An expansive homeomorphism of a compact metric space has an equilibrium state for every continuous potential, and it has a measure of maximal entropy. Positively expansive maps are covered too ([`IsExpansive.exists_isEquilibriumState`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Equilibrium/Expansive.html#TauCeti.IsExpansive.exists_isEquilibriumState)).
- **The Kolmogorov–Sinai generator theorem.** The entropy of a system equals the entropy rate of any finite-entropy generator ([`measureEntropy_eq_partitionEntropyRate_of_generator`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Generator.html#TauCeti.measureEntropy_eq_partitionEntropyRate_of_generator)).
- **The Rokhlin lemma.** An aperiodic invertible finite-measure system has, for every `n`, a set whose first `n` images are disjoint and cover all but `ε` of the space ([`exists_rokhlinTower_of_aperiodic`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Rokhlin.html#MeasureTheory.MeasurePreserving.exists_rokhlinTower_of_aperiodic)).
- **Wiener's lemma.** For a finite measure on the circle, the Cesàro means of the squared moduli of its moments converge to the sum of its squared atoms ([`tendsto_average_norm_integral_pow_sq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Circle/Wiener.html#MeasureTheory.Measure.tendsto_average_norm_integral_pow_sq)).

### Notable definitions and infrastructure

- [`NaturalExtensionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/NaturalExtension/Space.html#TauCeti.NaturalExtensionSpace) is the space of backward histories. Natural extensions built on it are unique up to isomorphism mod 0 and have the same entropy as the map.
- The [spectral measure of a linear isometry](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearIsometry/SpectralMeasure.html#LinearIsometry.spectralMeasure) is a measure on the circle whose moments are the correlations of a vector. Its atoms are the squared norms of the eigenspace projections.
- The [relatively independent joining](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/Factor/RelativeProduct.html#TauCeti.relativeIndependentJoining) over a common factor comes with its marginals, invariance, conditional-integral identity and associativity. Relative weak mixing will be defined on top of it.

### Roadmap coverage

- **Layer 0** is nearly done. Two items are not established here: the Borel marker lemma in the form the roadmap states it, and the compatibility of natural extensions with products.
- **Layer 1** is partial. Mixing of all orders (§1.2) is done, with Bernoulli shifts and the Ledrappier counterexample. So are the toral and Bernoulli examples. Missing are the Cesàro and density forms of weak mixing, the Markov-shift criteria, and relative weak mixing together with its transfer to natural extensions.
- **Layer 2** is partial. §§2.1–2.2 are done for isometries. Spectral measures for group representations are missing, and §§2.3–2.5 are untouched.
- **Layer 3** is unchanged and partial: suspension flows, flows defined almost everywhere and rates of mixing are absent.
- **Layer 4** is partial. §§4.0–4.3 are done, and K-systems are now mixing of all orders. Abramov's formula exists only as checks. Relative entropy, the amenable sections and the countable-label Shannon–McMillan–Breiman theorem are missing; the finite-label theorem now has its L¹ form.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** has upper semicontinuity for expansive maps and Jacobs' formula. It lacks Brin–Katok, Abramov's formula for flows and toral measure entropy.
- **Layer 8** has existence of equilibrium states and measures of maximal entropy for expansive systems. §§8.2–8.6 are missing.

## The frontier

- **Spectral criteria for weak mixing and mixing** (§2.3, with §1.1): the spectral measure and Wiener's lemma are in place. Still needed are their Koopman specialization, the eigenfunction and Rajchman characterizations, and the Cesàro forms of weak mixing.
- **Abramov's formula for induced maps** (§4.4): induced maps, towers and the worked checks exist, but the theorem does not. The Abramov–Rokhlin formula (§4.8) also needs relative entropy, which is not established here.
- **Brin–Katok and toral measure entropy** (§§6.3–6.4): the Shannon–McMillan–Breiman theorem is available in L¹. Together with the topological upper bound, it should give the entropy of Haar measure for toral endomorphisms.
- **Bowen's uniqueness theorem** (§8.4): it needs specification with periodic shadowing and Gibbs measures. Perron–Frobenius convergence for primitive matrices and the Parry process (TauCeti#49759) are now available inputs for the subshift case. Franco's flow version (§8.5) waits on it.
- **The amenable branch** (§§4.6–4.10, 5.6, 7.4, 8.3): no action entropy, Følner limit lemma or action pressure yet.
