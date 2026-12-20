<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Borel marker lemma in the form the roadmap states it","state":"partial"},{"id":"Layer 1","remaining":"Cesàro and density forms of weak mixing for maps, Markov-shift criteria, relative weak mixing and natural-extension transfer","state":"partial"},{"id":"Layer 2","remaining":"group-representation spectral measures, eigenfunction/atomless and Rajchman criteria, compact abelian group rotations, §§2.4–2.5","state":"partial"},{"id":"Layer 3","remaining":"suspension flows, flows defined almost everywhere, rates of mixing, remaining weak-mixing equivalences via time-t maps","state":"partial"},{"id":"Layer 4","remaining":"Abramov induced-map formula, relative entropy and Abramov-Rokhlin, countable-label SMB, amenable entropy (4.6-4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (5.6)","state":"partial"},{"id":"Layer 6","remaining":"Brin-Katok, Abramov's formula for flows and suspensions, measure entropy of toral endomorphisms","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (7.4)","state":"partial"},{"id":"Layer 8","remaining":"structure of equilibrium sets, amenable equilibria, specification and Bowen uniqueness, Franco's flow version, RPF theorem","state":"partial"}],"readme_sha":"87ba03e3153a975ece2c9d0add408954b97a1aa41e0aa5257c35140a42ce7bc3","roadmap":"ClassicalErgodicTheory","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The variational principles for continuous maps and real flows are proved. Expansive systems have equilibrium states and measures of maximal entropy, and the spectral form of the Halmos–von Neumann theorem is proved. Every layer is partial; the amenable branch, Bowen uniqueness, Ruelle–Perron–Frobenius, Brin–Katok, the Abramov formulas and the spectral mixing criteria for maps are open.

### Named results

- **The variational principle for pressure.** For a continuous map of a compact metric space and a continuous potential, topological pressure is the supremum, over invariant probabilities, of measure entropy plus the mean of the potential. It holds in the extended reals, and there is a matching form for [continuous real flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Variational.html#Flow.flowTopologicalPressure_eq_iSup_measureEntropy_add_integral) ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **Existence of equilibrium states for expansive systems.** An expansive homeomorphism of a compact metric space has an equilibrium state for every continuous potential, and it has a measure of maximal entropy ([`IsExpansive.exists_isEquilibriumState`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Equilibrium/Expansive.html#TauCeti.IsExpansive.exists_isEquilibriumState)).
- **The Halmos–von Neumann theorem, spectral form.** Two ergodic measure-preserving maps with discrete spectrum have unitarily equivalent Koopman isometries exactly when they have the same eigenvalues ([`koopman_linearIsometryEquiv_iff_eigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/DiscreteSpectrum.html#TauCeti.koopman_linearIsometryEquiv_iff_eigenvalues_eq)).
- **The Kolmogorov–Sinai generator theorem.** The entropy of a system equals the entropy rate of any finite-entropy generator ([`measureEntropy_eq_partitionEntropyRate_of_generator`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Generator.html#TauCeti.measureEntropy_eq_partitionEntropyRate_of_generator)).
- **The Rokhlin lemma.** An aperiodic invertible finite-measure system has, for every `n`, a set whose first `n` images are disjoint and cover all but `ε` of the space ([`exists_rokhlinTower_of_aperiodic`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Rokhlin.html#MeasureTheory.MeasurePreserving.exists_rokhlinTower_of_aperiodic)).

### Notable definitions and infrastructure

- The [spectral measure of a linear isometry](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearIsometry/SpectralMeasure.html#LinearIsometry.spectralMeasure) is a measure on the circle whose moments are the correlations of a vector. The [pure point subspace](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearIsometry/PurePoint.html#LinearIsometry.purePointSubspace) splits the space into a pure point part and a continuous part. A vector lies in the continuous part exactly when its spectral measure has no atoms.
- [`NaturalExtensionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/NaturalExtension/Space.html#TauCeti.NaturalExtensionSpace) is the space of backward histories. Natural extensions built on it are unique up to isomorphism mod 0, have the same entropy as the map, and [commute with products](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/NaturalExtension/Prod.html#TauCeti.measurePreserving_naturalExtensionProdEquiv).
- The [relatively independent joining](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/Factor/RelativeProduct.html#TauCeti.relativeIndependentJoining) over a common factor is the planned basis for relative weak mixing.

### Roadmap coverage

- **Layer 0** is partial, with only the Borel marker lemma in the form the roadmap states it outstanding.
- **Layer 1** is partial. Mixing of all orders (§1.2) and the toral and Bernoulli examples are done. Missing are the Cesàro and density forms of weak mixing for maps, the Markov-shift criteria, and relative weak mixing together with its transfer to natural extensions.
- **Layer 2** is partial. Spectral measures of isometries and Wiener's lemma (§§2.1–2.2) are done. From §2.3, the eigenvalue theory of ergodic maps, the pure point/continuous decomposition, discrete spectrum, circle rotations and Halmos–von Neumann are done. Still missing are spectral measures of group representations, the weak-mixing and Rajchman criteria, rotations of general compact abelian groups, and all of §§2.4–2.5.
- **Layer 3** is partial. The eigenfunction criterion for weak mixing of ℝ-actions is in place. Suspension flows, flows defined almost everywhere and rates of mixing are absent.
- **Layer 4** is partial. §§4.0–4.3 are done, and K-systems are mixing of all orders. Abramov's formula exists only as worked checks. Relative entropy, countable-label Shannon–McMillan–Breiman and the amenable sections are not established here.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** has upper semicontinuity for expansive maps and Jacobs' formula. It lacks Brin–Katok, Abramov's formula for flows and the measure entropy of toral endomorphisms.
- **Layer 8** has existence for expansive systems. §§8.2–8.6 are missing.

## The frontier

- **Spectral criteria for weak mixing and mixing** (§2.3, items 1–2): the atom characterisation of the continuous subspace is in place. What remains is weak mixing of a map as having only constant eigenfunctions, or atomless spectral measures on mean-zero functions, and mixing as those measures being Rajchman. The ℝ-action version of the [eigenfunction criterion](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction) is a model.
- **Abramov's formula for induced maps** (§4.4): induced maps, towers and worked checks exist, but the theorem does not. The Abramov–Rokhlin formula (§4.8) also needs relative measure entropy, which is not established here.
- **Brin–Katok and toral measure entropy** (§§6.3–6.4): neither has landed; the L¹ Shannon–McMillan–Breiman theorem and the toral topological upper bound are available inputs.
- **Bowen's uniqueness theorem** (§8.4): it needs specification with periodic shadowing and Gibbs measures for maps. Franco's flow version (§8.5) waits on it. The Ruelle–Perron–Frobenius theorem is not established here either.
- **The amenable branch** (§§4.6–4.10, 5.6, 7.4, 8.3): no action entropy, Følner limit lemma or action pressure yet.
