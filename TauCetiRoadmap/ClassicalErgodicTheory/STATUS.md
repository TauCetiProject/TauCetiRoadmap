<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Borel marker lemma (descriptive form), the interval-plus-atoms normal form of §0.9, conjugacy along automorphisms (§0.10), factor maps along homomorphisms (§0.11)","state":"partial"},{"id":"Layer 1","remaining":"Markov-shift mixing criteria, rotations of compact abelian groups, natural-extension transfer and relative weak mixing (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"compact abelian rotations beyond the circle, group-representation criteria (§2.4), Følner mean ergodic theorem and densities (§§2.5–2.5b)","state":"partial"},{"id":"Layer 3","remaining":"eigenfunction and weak-mixing criteria for suspension flows (§3.3 items 2–3), Mackey's point realization (§3.5 item 2)","state":"partial"},{"id":"Layer 4","remaining":"relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman, amenable entropy (§§4.6, 4.7, 4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (§5.6)","state":"partial"},{"id":"Layer 6","remaining":"Abramov's formula for suspension flows","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (§7.4)","state":"partial"},{"id":"Layer 8","remaining":"Gibbs-measure ergodicity in Bowen's theorem, §8.3, Franco (§8.5), RPF Gibbs measure, two-sided equilibrium state, derivative of pressure, §§8.7–8.9","state":"partial"}],"readme_sha":"c0de550f216306c12a82f9c709d6586128582330799e17aa9649660f1f8228a1","roadmap":"ClassicalErgodicTheory","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** These are proved: the variational principles for maps and flows, the Brin–Katok formula, the spectral criteria for mixing, the entropy of toral endomorphisms, the Ruelle–Perron–Frobenius theorem for one-sided subshifts of finite type, and now Sinai's lemma for two-sided ones. Every layer is still partial, and the amenable branch has not begun. Bowen's theorem still lacks the step that joins its existence half to its uniqueness half, and the Gibbs-measure half of Ruelle–Perron–Frobenius is still open.

### Named results

- **The variational principle for pressure** — for a continuous map of a compact metric space, topological pressure is the supremum over invariant probabilities of measure entropy plus the mean of the potential. The same holds for continuous real flows ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **The Ruelle–Perron–Frobenius theorem** — for a primitive one-sided subshift of finite type and a `d_θ`-Lipschitz potential, the Ruelle operator has unique positive eigendata (λ, h, ν). Its normalised iterates converge to h∫f dν, exponentially fast for Lipschitz f, and the pressure is log λ ([`exists_ruelleOperator_eigen`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/RuelleOperator/PerronFrobenius.html#TauCeti.exists_ruelleOperator_eigen)).
- **Sinai's lemma** — on a two-sided subshift of finite type, every `d_θ`-Lipschitz potential is cohomologous to a function of the future, with the new potential and the transfer function both `d_√θ`-Lipschitz ([`exists_eq_sftFuture_add_coboundary`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/TwoSided/Sinai.html#TauCeti.exists_eq_sftFuture_add_coboundary)).
- **The Brin–Katok local entropy formula** — the rate at which Bowen balls lose measure exists almost everywhere and integrates to the measure entropy ([`brinKatok`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/BrinKatok.html#TauCeti.brinKatok)).
- **The spectral criteria for weak mixing and mixing** — a map is weakly mixing exactly when mean-zero L² functions have atomless spectral measures, and mixing exactly when these are Rajchman ([`weakMixing_iff_exists_atomless_spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/WeakMixing/Spectral.html#TauCeti.weakMixing_iff_exists_atomless_spectralMeasure)).

### Notable definitions and infrastructure

- [Suspension flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Basic.html#TauCeti.SuspensionSpace.instVAdd) are built under measurable roofs, including roofs with no positive lower bound. They are [ergodic exactly when their base is](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Measure.html#TauCeti.ergodicVAdd_suspensionMeasure_iff). [Conull flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ConullFlow/Basic.html#TauCeti.ConullFlow) carry them, and billiard-type flows, through the flow theory unchanged.
- [Gibbs measures](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Specification.html#TauCeti.IsExpansive.exists_isGibbsMeasure_isEquilibriumState) that are also equilibrium states exist for expansive maps with weak specification and Bowen potentials. An [ergodic Gibbs measure is the unique equilibrium state](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Unique.html#TauCeti.IsGibbsMeasure.existsUnique_isEquilibriumState). Together these are most of Bowen's theorem.
- The [`d_θ`-Lipschitz functions on a two-sided subshift of finite type](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/TwoSided/Lipschitz.html#TauCeti.sftTwoSidedLipschitz) and their one-sided counterparts are linked by the [future map](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/TwoSided/Shift.html#TauCeti.sftFuture). This is the bridge needed to pass one-sided thermodynamic formalism to two-sided shifts.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.8 are done, and so is §0.9 except for the interval-plus-atoms normal form. The descriptive Borel marker lemma, §0.10 and §0.11 are missing.
- **Layer 1** is partial. Markov-shift criteria, general compact abelian rotations, natural-extension transfer and relative weak mixing (§1.5) are missing.
- **Layer 2** is partial. §§2.1–2.3 are done apart from rotations of compact abelian groups other than the circle. §§2.4–2.5b are untouched.
- **Layer 3** is partial. §§3.1, 3.2, 3.4, 3.4a and 3.6 are done. §3.3 is done except items 2–3, and §3.5 except item 2, Mackey's point realisation.
- **Layer 4** is partial. Relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman and the amenable sections are missing.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** is done except Abramov's formula for suspension flows. Jacobs' formula now covers mixtures on countably generated spaces.
- **Layer 8** is partial. §§8.1–8.2 are done, as are §8.6 items 1–3 and the cohomology half of item 5. §8.4 has existence and conditional uniqueness. §8.3, §8.5, the rest of §8.6 and §§8.7–8.9 are missing.

## The frontier

- **Bowen's uniqueness theorem** (§8.4): what remains is the ergodicity of the constructed Gibbs measure from specification, which joins existence to uniqueness. The periodic-orbit formula for pressure and the corollaries for subshifts of finite type follow, then Franco's flow version (§8.5).
- **Gibbs measures from the eigentriple** (§8.6 item 4): prove that hν is the invariant Gibbs equilibrium state. With Sinai's lemma in place, the two-sided equilibrium state as the natural extension of the one-sided one (item 5) and the derivative of pressure (item 6) come next.
- **Abramov's suspension formula** (§6.4): the return-section comparison giving h(ϕ1) = h(T)/∫r dμ for suspension flows has not landed.
- **Eigenfunctions of suspension flows** (§3.3 items 2–3): the cohomological equation g∘T = e^{2πiαr}g has not landed, and neither has the weak-mixing criterion it gives. The [eigenfunction criterion for general real flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Diagonal.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction) is available to build on.
- **Relative entropy and Abramov–Rokhlin** (§4.8): no relative measure entropy exists yet. The countable-label Shannon–McMillan–Breiman theorem is also open.
