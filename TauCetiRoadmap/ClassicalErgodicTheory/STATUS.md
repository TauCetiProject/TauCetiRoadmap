<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Borel marker lemma (descriptive form), the interval-plus-atoms normal form of §0.9, conjugacy along automorphisms (§0.10), factor maps along homomorphisms (§0.11)","state":"partial"},{"id":"Layer 1","remaining":"Markov-shift mixing criteria, rotations of compact abelian groups, natural-extension transfer and relative weak mixing (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"compact abelian rotations beyond the circle, group-representation criteria (§2.4), Følner mean ergodic theorem and densities (§§2.5–2.5b)","state":"partial"},{"id":"Layer 3","remaining":"eigenfunction and weak-mixing criteria for suspension flows (§3.3 items 2–3), Mackey's point realization (§3.5 item 2)","state":"partial"},{"id":"Layer 4","remaining":"relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman, amenable entropy (§§4.6, 4.7, 4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (§5.6)","state":"partial"},{"id":"Layer 6","remaining":"Abramov's formula for suspension flows","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (§7.4)","state":"partial"},{"id":"Layer 8","remaining":"ergodicity of the Gibbs measure in Bowen's theorem and SFT corollaries, §8.3, Franco's flow version, RPF Gibbs measures/Sinai/derivative, §§8.7–8.9","state":"partial"}],"readme_sha":"30bc55bc41e6c6cf511588db1ebd5db32e39ce2372e0525380f590155d02024b","roadmap":"ClassicalErgodicTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The variational principles for maps and flows, the Brin–Katok formula, the spectral criteria for mixing and the Ruelle–Perron–Frobenius theorem for subshifts of finite type are proved, as are the entropy of toral endomorphisms and the construction of suspension flows. Every layer is still partial. The amenable branch has not begun. Bowen's theorem lacks the step that joins its existence half to its uniqueness half, and the Gibbs-measure half of Ruelle–Perron–Frobenius is open.

### Named results

- **The variational principle for pressure** — for a continuous map of a compact metric space, topological pressure is the supremum over invariant probabilities of measure entropy plus the mean of the potential, and the same holds for continuous real flows ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **The Ruelle–Perron–Frobenius theorem** — for a primitive one-sided subshift of finite type and a `d_θ`-Lipschitz potential, the Ruelle operator has unique positive eigendata (λ, h, ν). Normalised iterates converge to h∫f dν, exponentially fast for Lipschitz f, and the pressure is log λ ([`exists_ruelleOperator_eigen`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/RuelleOperator/PerronFrobenius.html#TauCeti.exists_ruelleOperator_eigen)).
- **The Brin–Katok local entropy formula** — the rate at which Bowen balls lose measure exists almost everywhere and integrates to the measure entropy ([`brinKatok`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/BrinKatok.html#TauCeti.brinKatok)).
- **The entropy of toral endomorphisms** — with nonzero determinant, volume has entropy equal to the sum of log |λ| over the eigenvalues outside the unit circle. This equals the [topological entropy](https://taucetiproject.org/docs/TauCeti/Dynamics/TopologicalEntropy/ToralEndomorphism/Spectral.html#TauCeti.coverEntropy_toralEndomorphism), so volume has maximal entropy ([`measureEntropy_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/ToralEndomorphism.html#TauCeti.measureEntropy_toralEndomorphism)).
- **The spectral criteria for weak mixing and mixing** — a map is weakly mixing exactly when mean-zero L² functions have atomless spectral measures, and mixing exactly when these are Rajchman ([`weakMixing_iff_exists_atomless_spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/WeakMixing/Spectral.html#TauCeti.weakMixing_iff_exists_atomless_spectralMeasure)).

### Notable definitions and infrastructure

- [Suspension flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Basic.html#TauCeti.SuspensionSpace.instVAdd) are built under measurable roofs, with roofs that have no positive lower bound allowed. They are [ergodic exactly when their base is](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Measure.html#TauCeti.ergodicVAdd_suspensionMeasure_iff), and do not depend on the realisation or on null changes to the roof. They are the input to Abramov's suspension formula and to Franco's theorem for flows.
- [Conull flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ConullFlow/Basic.html#TauCeti.ConullFlow) are flows defined off a null set. They let billiard-type flows and suspensions use the flow theory unchanged, because ergodicity, mixing, spectral measures and entropy do not depend on the carrier.
- [Gibbs measures](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Specification.html#TauCeti.IsExpansive.exists_isGibbsMeasure_isEquilibriumState) that are also equilibrium states exist for expansive maps with weak specification and Bowen potentials, and an [ergodic Gibbs measure is the unique equilibrium state](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Unique.html#TauCeti.IsGibbsMeasure.existsUnique_isEquilibriumState). Together these are most of Bowen's theorem.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.8 are done, and so is §0.9 except for the interval-plus-atoms normal form. The Borel marker lemma, §0.10 and §0.11 are missing.
- **Layer 1** is partial. Markov-shift criteria, general compact abelian rotations, natural-extension transfer and relative weak mixing (§1.5) are missing.
- **Layer 2** is partial. §§2.1–2.3 are done apart from rotations of compact abelian groups other than the circle. §§2.4–2.5b are untouched.
- **Layer 3** is partial. §§3.1, 3.2, 3.4, 3.4a and 3.6 are done. §3.3 is done except items 2–3, the eigenfunction equation and the weak-mixing criterion. §3.5 is done except item 2, Mackey's point realisation.
- **Layer 4** is partial. Relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman and the amenable sections are missing.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** is done except Abramov's formula for suspension flows.
- **Layer 8** is partial. §§8.1–8.2 are done, and §8.6 items 1–3 are done. §8.4 has existence and conditional uniqueness. §8.3, §8.5, §8.6 items 4–6 and §§8.7–8.9 are missing.

## The frontier

- **Bowen's uniqueness theorem** (§8.4): what remains is ergodicity of the constructed Gibbs measure from specification, which closes existence and uniqueness. After that come the periodic-orbit formula for pressure and the corollaries for subshifts of finite type. Franco's flow version (§8.5) follows.
- **Gibbs measures from the eigentriple** (§8.6 items 4–6): prove that hν is the invariant Gibbs equilibrium state. Sinai's lemma for two-sided shifts and the derivative of pressure come next.
- **Abramov's suspension formula** (§6.4): suspension flows exist now, so the return-section comparison giving h(ϕ1) = h(T)/∫r dμ is the next step.
- **Eigenfunctions of suspension flows** (§3.3 items 2–3): the cohomological equation g∘T = e^{2πiαr}g, and the weak-mixing criterion it gives, have not landed.
- **Relative entropy and Abramov–Rokhlin** (§4.8): not yet established. The countable-label Shannon–McMillan–Breiman theorem is also open.
