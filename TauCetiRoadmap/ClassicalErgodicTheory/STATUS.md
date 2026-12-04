<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"034b54a96fe4895468ed748e1073a4e77bdc4050","ts":"2026-12-01T17:38:34Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Rokhlin and marker lemmas, relatively independent joinings, natural-extension uniqueness mod 0, two-sided Markov shift","state":"partial"},{"id":"Layer 1","remaining":"equivalent forms of weak mixing for maps, mixing of all orders, cocompact group mixing, relative weak mixing and natural-extension transfer","state":"partial"},{"id":"Layer 2","remaining":"circle spectral measures, Wiener's lemma, spectral criteria for mixing, representation criteria, Folner mean ergodic theorem","state":"untouched"},{"id":"Layer 3","remaining":"suspension flows, flows defined almost everywhere, rates of mixing, remaining weak-mixing equivalences via time-t maps","state":"partial"},{"id":"Layer 4","remaining":"Abramov induced-map formula, K-systems mixing of all orders, relative entropy and Abramov-Rokhlin, amenable entropy and SMB (4.6-4.10)","state":"partial"},{"id":"Layer 5","remaining":"assembled toral-endomorphism entropy bound, liminf form of flow pressure, amenable entropy and pressure (5.6)","state":"partial"},{"id":"Layer 6","remaining":"upper semicontinuity of entropy for expansive maps, Brin-Katok, Abramov's formula for flows, toral entropy","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (7.4)","state":"partial"},{"id":"Layer 8","remaining":"structure of equilibrium sets, amenable equilibria, specification, Bowen and Franco uniqueness, RPF theorem","state":"partial"}],"readme_sha":"87ba03e3153a975ece2c9d0add408954b97a1aa41e0aa5257c35140a42ce7bc3","roadmap":"ClassicalErgodicTheory","to_sha":"034b54a96fe4895468ed748e1073a4e77bdc4050"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `034b54a` (2026-12-01T17:38:34Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The variational principles for continuous maps and real flows are proved, as are the core of Kolmogorov–Sinai entropy theory and most of the systems layer. Every other layer is partial except spectral theory (Layer 2), which has not begun. The amenable-action branch, Bowen's uniqueness theorem and the Ruelle–Perron–Frobenius theorem are all still open.

### Named results

- **The variational principle for pressure** — for a continuous map of a compact metric space and a continuous potential, topological pressure is the supremum over invariant probabilities of measure entropy plus the mean of the potential. It is an equality in the extended reals, so infinite entropy is allowed, and the entropy and ergodic forms follow from it ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **The variational principle for continuous real flows** — flow pressure is the supremum of time-one entropy plus mean potential over flow-invariant probabilities, with no finiteness hypothesis ([`Flow.flowTopologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Variational.html#Flow.flowTopologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **The Kolmogorov–Sinai generator theorem** — a finite-entropy one-sided generator computes the entropy of the system ([`measureEntropy_eq_partitionEntropyRate_of_generator`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Generator.html#TauCeti.measureEntropy_eq_partitionEntropyRate_of_generator)). A [two-sided form](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/TwoSidedGenerator.html#TauCeti.measureEntropy_eq_partitionEntropyRate_of_twoSidedGenerator) covers invertible maps.
- **Entropy of the natural extension** — on a standard Borel probability space, the natural extension has the same entropy as the map ([`measureEntropy_naturalExtension`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/NaturalExtension.html#TauCeti.measureEntropy_naturalExtension)).
- **Kac's lemma for noninvertible maps** — for an ergodic map and a set of positive measure, the return time integrates to one over the set ([`lintegral_positiveReturnTime_eq_one`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/InducedMap/Kac.html#TauCeti.lintegral_positiveReturnTime_eq_one)).

### Notable definitions and infrastructure

- [`NaturalExtensionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/NaturalExtension/Space.html#TauCeti.NaturalExtensionSpace) is the space of backward histories, with its unique history law and a universal property as a factor. The entropy comparison above rests on it.
- [`IsEquilibriumState`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Equilibrium/Basic.html#TauCeti.IsEquilibriumState), together with measures of maximal entropy and their flow analogues, is defined in extended-real form and agrees with the real form when entropy is finite. Its existence for every potential follows from [upper semicontinuity of the entropy map](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Equilibrium/Compact.html#TauCeti.exists_isEquilibriumState).
- [`IsIsomorphicModNull`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/IsomorphicModNull.html#TauCeti.IsIsomorphicModNull) and factor maps, for single maps and monoid actions, along which entropy and ergodicity are transported.

### Roadmap coverage

No layer is finished. Layer 0 is partial:
- factors, Koopman representations, finite orbit observations and Radon probabilities are in place, and natural extensions are nearly complete;
- missing are the Rokhlin and marker lemmas, relatively independent joinings, uniqueness of the natural extension up to isomorphism mod 0, and the two-sided Markov shift.

Layer 1 is partial. Mixing along filters, mixing implying weak mixing, and the mixing of Bernoulli shifts are proved. The equivalent forms of weak mixing for a map, mixing of all orders and relative weak mixing are not.

Layer 2 (spectral theory) is untouched.

Layer 3 is partial. Invariant probabilities of continuous flows are done. Suspension flows, flows defined off a null set and rates of mixing are absent.

Layer 4 is partial:
- done: §§4.0–4.3, including the entropy of countable Bernoulli shifts and of stationary finite-state Markov shifts;
- partial: the Pinsker σ-algebra and K-systems are defined, but K-systems are not yet shown to be mixing of all orders;
- untouched: Abramov's induced-map formula, relative entropy, the Abramov–Rokhlin formula, and the amenable and Shannon–McMillan–Breiman sections §§4.6–4.10.

Layer 5 is done for maps except one item: the toral-endomorphism entropy bound has its pieces but they are not assembled. Unique ergodicity, expansive maps, pressure and flow pressure are proved. The amenable §5.6 is untouched.

Layer 6 has small partitions, expansive generators and Jacobs' formula. It lacks upper semicontinuity for expansive maps, the Brin–Katok formula and Abramov's formula for flows.

Layer 7 is done apart from the amenable variational principle of §7.4.

Layer 8 has its definitions and the existence and compactness of equilibrium states under upper semicontinuity. Specification, Bowen and Gibbs theory, and the Ruelle–Perron–Frobenius theorem are missing.

## The frontier

- **Upper semicontinuity of entropy for expansive maps** (§6.2): the only missing input for unconditional existence of equilibrium states and measures of maximal entropy for expansive systems. The expansive-generator theorems are already present.
- **Bowen's uniqueness theorem** (§8.4): needs specification with periodic shadowing (only weak and strong specification without periodic points exist), Gibbs measures, and the subshift-of-finite-type consequences. Franco's flow version (§8.5) waits on it.
- **The equivalent forms of weak mixing for maps and Wiener's lemma** (§1.1, Layer 2): the circle spectral measure has yet to be built on the supplied Herglotz theorem.
- **Abramov's formulas and the Abramov–Rokhlin addition formula** (§§4.4, 4.8, 6.4): induced maps and Kakutani towers exist, but no entropy statement uses them. Relative entropy is not defined.
- **The amenable branch** (§§4.6–4.10, 5.6, 7.4, 8.3): nothing yet on action entropy, the Følner limit lemma or action pressure.
