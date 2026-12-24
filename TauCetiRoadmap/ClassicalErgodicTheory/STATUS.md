<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Borel marker lemma (descriptive form), the interval-plus-atoms normal form of §0.9, conjugacy along automorphisms (§0.10), factor maps along homomorphisms (§0.11)","state":"partial"},{"id":"Layer 1","remaining":"Markov-shift mixing criteria, rotations of compact abelian groups, natural-extension transfer and relative weak mixing (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"compact abelian rotations beyond the circle, group-representation criteria (§2.4), Følner mean ergodic theorem and densities (§§2.5–2.5b)","state":"partial"},{"id":"Layer 3","remaining":"suspension flows (§3.3) and flows defined almost everywhere (§3.5)","state":"partial"},{"id":"Layer 4","remaining":"relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman, amenable entropy (§§4.6, 4.7, 4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (§5.6)","state":"partial"},{"id":"Layer 6","remaining":"Abramov's formula for suspension flows and the measure entropy of toral endomorphisms","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (§7.4)","state":"partial"},{"id":"Layer 8","remaining":"Bowen's uniqueness theorem, amenable equilibria (§8.3), Franco's flow version, the general RPF theorem and Gibbs measures, §§8.7–8.9","state":"partial"}],"readme_sha":"30bc55bc41e6c6cf511588db1ebd5db32e39ce2372e0525380f590155d02024b","roadmap":"ClassicalErgodicTheory","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The variational principles for maps and real flows, the structure theory of equilibrium states, the spectral criteria for weak mixing and mixing, the Brin–Katok formula and Abramov's formulas for induced maps and flows are proved. Every layer is partial: the amenable branch has not begun, and suspension flows, relative entropy, Bowen's uniqueness theorem and general Ruelle–Perron–Frobenius are open.

### Named results

- **The variational principle for pressure** — for a continuous map of a compact metric space, topological pressure is the supremum over invariant probabilities of measure entropy plus the mean of the potential. It also holds for [continuous real flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Variational.html#Flow.flowTopologicalPressure_eq_iSup_measureEntropy_add_integral) ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **The Brin–Katok local entropy formula** — for an invariant probability of a map of a compact pseudometric space, the rate at which Bowen balls lose measure exists almost everywhere and integrates to the measure entropy ([`brinKatok`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/BrinKatok.html#TauCeti.brinKatok)).
- **The spectral criteria for weak mixing and mixing** — a map is weakly mixing exactly when every mean-zero L² function has an atomless spectral measure ([`weakMixing_iff_exists_atomless_spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/WeakMixing/Spectral.html#TauCeti.weakMixing_iff_exists_atomless_spectralMeasure)), and strongly mixing exactly when these measures are [Rajchman](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/WeakMixing/Spectral.html#TauCeti.mixing_iff_exists_rajchman_spectralMeasure). Real flows have the analogue.
- **Abramov's formula for induced maps** — the first-return map to a set with conull forward saturation has the map's entropy divided by the set's measure; for measurable flows the time-t map has |t| times the time-one entropy ([`measureEntropy_inducedMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/InducedMap.html#TauCeti.measureEntropy_inducedMap)).
- **The Halmos–von Neumann theorem, spectral form** — ergodic maps with discrete spectrum have unitarily equivalent Koopman isometries exactly when their eigenvalues agree ([`koopman_linearIsometryEquiv_iff_eigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/DiscreteSpectrum.html#TauCeti.koopman_linearIsometryEquiv_iff_eigenvalues_eq)).

### Notable definitions and infrastructure

- [Standard probability spaces](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/StandardProbability.html#MeasureTheory.Measure.IsStandardProbability) are defined through completions, so they are invariant under isomorphism mod 0. A standard probability is [nonatomic standard exactly when it has no atoms](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/StandardProbability.html#MeasureTheory.Measure.isStandardNonatomicProbability_iff).
- The [Ruelle operator](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/RuelleOperator.html#TauCeti.ruelleOperator) on a one-sided subshift of finite type comes with the Lasota–Yorke inequality, an input to the cone-contraction proof of Ruelle–Perron–Frobenius.
- [Correlation bounds](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Correlation/Decay.html#TauCeti.HasCorrelationBound) and exponential mixing for Hölder observables are defined for maps and flows, independent of the exponent and invariant under bi-Lipschitz conjugacy.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.8 are done, and §0.9 is done except that item 4's normal form, an interval with countably many atoms, appears only as a model on ℝ. Still missing are the Borel marker lemma in its descriptive form, conjugacy along automorphisms (§0.10) and factor maps along homomorphisms (§0.11).
- **Layer 1** is partial. All five forms of weak mixing for maps, mixing of all orders and the toral and Bernoulli examples are proved. Missing are the Markov-shift criteria, rotations of general compact abelian groups, the transfer to natural extensions and relative weak mixing (§1.5).
- **Layer 2** is partial. §§2.1–2.3 are done apart from compact abelian rotations beyond the circle; §2.4 and §§2.5–2.5b are untouched.
- **Layer 3** is partial. §§3.1, 3.2, 3.4, 3.4a and 3.6 are done. Suspension flows (§3.3) and almost-everywhere flows (§3.5) are absent.
- **Layer 4** is partial. §§4.0–4.5 and the ergodic decomposition of entropy are done. Missing are relative entropy and Abramov–Rokhlin (§4.8), the countable-label Shannon–McMillan–Breiman theorem and the amenable sections.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** is partial. §§6.1–6.3 are done, as are Abramov's formula for flows and zero entropy for isometries. The suspension formula and the measure entropy of toral endomorphisms are missing.
- **Layer 8** is partial. §§8.1–8.2 are done. The groundwork for §8.4 (the Bowen property, Gibbs measures and specification estimates) has landed, and so have §8.6's finite Perron–Frobenius and Lasota–Yorke steps. Bowen's theorem, §§8.3 and 8.5, the general RPF theorem and §§8.7–8.9 are missing.

## The frontier

- **Bowen's uniqueness theorem** (§8.4): the Bowen property, Gibbs measures and [pressure-sum bounds under specification](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Specification.html#TauCeti.HasWeakSpecification.exists_pressureNetSum_le) exist. The theorem itself remains: the Gibbs property of limits of periodic-orbit measures, ergodicity and uniqueness, then the subshift corollaries. Franco's flow version (§8.5) waits on it.
- **The Ruelle–Perron–Frobenius theorem** (§8.6): [convergence is proved only for potentials of two coordinates](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/RuelleOperator.html#TauCeti.tendsto_inv_pow_smul_ruelleOperator_pow_sftEvalZero). The general case needs the cone contraction, the eigendata and pressure = log λ; Gibbs measures, Sinai's lemma and the derivative of pressure follow.
- **Suspension flows** (§3.3): nothing has landed; they are needed for §6.4's suspension entropy formula and as conull flows in §3.5.
- **Relative entropy and the Abramov–Rokhlin formula** (§4.8): relative measure entropy has not been established, and the countable-label Shannon–McMillan–Breiman theorem (§4.10) is open.
- **Measure entropy of toral endomorphisms** (§6.4): Brin–Katok and the topological upper bound are available; the Bowen-ball volume computation remains.
