<!--tauceti-status:v1 {"roadmap":"ClassicalErgodicTheory","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Borel marker lemma (descriptive form), the interval-plus-atoms normal form of §0.9, conjugacy along automorphisms (§0.10), factor maps along homomorphisms (§0.11)","state":"partial"},{"id":"Layer 1","remaining":"Markov-shift mixing criteria, rotations of compact abelian groups, natural-extension transfer and relative weak mixing (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"compact abelian rotations beyond the circle, §2.4, Følner-average criteria for weak mixing and Wiener's atom formula (§2.5), densities (§§2.5a–2.5b)","state":"partial"},{"id":"Layer 3","remaining":"eigenfunction and weak-mixing criteria for suspension flows (§3.3 items 2–3)","state":"partial"},{"id":"Layer 4","remaining":"relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman, amenable entropy (§§4.6, 4.7, 4.9)","state":"partial"},{"id":"Layer 5","remaining":"amenable entropy and pressure (§5.6)","state":"partial"},{"id":"Layer 6","remaining":"Abramov's formula for suspension flows","state":"partial"},{"id":"Layer 7","remaining":"amenable variational principle (§7.4)","state":"partial"},{"id":"Layer 8","remaining":"periodic-orbit measures and SFT corollaries of Bowen (§8.4), §8.3, Franco (§8.5), RPF Gibbs measure and §8.6 items 4–6, §§8.7–8.9","state":"partial"}],"readme_sha":"b69cc39f72c4c3742d701c6ea2306eb60a20543a5082a0f55b24afa5cf06f018","roadmap":"ClassicalErgodicTheory","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: ClassicalErgodicTheory

This file documents the status of the ClassicalErgodicTheory roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** These are proved:

- the variational principles for maps and flows;
- Bowen's uniqueness theorem;
- the Ruelle–Perron–Frobenius theorem for one-sided subshifts of finite type, and Sinai's lemma for two-sided ones;
- the Brin–Katok formula;
- the spectral criteria for mixing;
- the Følner mean ergodic theorem;
- Mackey's point realisation for flows.

Every layer is still partial. The amenable entropy branch (§§4.6, 4.9, 5.6, 7.4, 8.3) has not begun, and neither has the Gibbs-measure half of Ruelle–Perron–Frobenius.

### Named results

- **The variational principle for pressure**: for a continuous map of a compact metric space, topological pressure is the supremum over invariant probabilities of measure entropy plus the mean of the potential. The same holds for continuous real flows ([`topologicalPressure_eq_iSup_measureEntropy_add_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Pressure/Variational.html#TauCeti.topologicalPressure_eq_iSup_measureEntropy_add_integral)).
- **Bowen's theorem**: take an expansive homeomorphism with weak specification and a potential with the Bowen property. It has exactly one equilibrium state, and that state is an ergodic Gibbs measure ([`exists_forall_isEquilibriumState_iff_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Ergodic.html#TauCeti.IsExpansive.exists_forall_isEquilibriumState_iff_eq)).
- **The Ruelle–Perron–Frobenius theorem**: take a primitive one-sided subshift of finite type and a `d_θ`-Lipschitz potential. The Ruelle operator has unique positive eigendata (λ, h, ν), its normalised iterates converge to h∫f dν, and the pressure is log λ ([`exists_ruelleOperator_eigen`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/RuelleOperator/PerronFrobenius.html#TauCeti.exists_ruelleOperator_eigen)).
- **The Følner mean ergodic theorem**: for a unitary representation of a group, averages over a Følner family converge in norm to the projection onto the invariant vectors ([`tendsto_foelner_average_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/MeanErgodic/Foelner.html#ContRepresentation.IsUnitary.tendsto_foelner_average_starProjection)). For measure-preserving actions the limit is the [conditional expectation onto the invariant σ-algebra](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/FoelnerAverage.html#IsFoelner.tendsto_eLpNorm_average_smul_sub_condExp).
- **Mackey's point realisation for ℝ**: a measurable family of measure-preserving maps that obeys the group law only almost everywhere agrees, time by time, with a genuine flow on a conull set. That flow is unique up to null sets ([`exists_conullFlow_realization`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ConullFlow/Realization.html#TauCeti.exists_conullFlow_realization)).

### Notable definitions and infrastructure

- [Suspension flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Basic.html#TauCeti.SuspensionSpace.instVAdd) are built under measurable roofs with no positive lower bound, and are [ergodic exactly when their base is](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/SuspensionFlow/Measure.html#TauCeti.ergodicVAdd_suspensionMeasure_iff). [Conull flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ConullFlow/Basic.html#TauCeti.ConullFlow) carry them, and billiard-type flows, through the flow theory.
- The [future map](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/TwoSided/Shift.html#TauCeti.sftFuture) and Sinai's lemma ([`exists_eq_sftFuture_add_coboundary`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/FiniteType/TwoSided/Sinai.html#TauCeti.exists_eq_sftFuture_add_coboundary)) reduce two-sided Lipschitz potentials to one-sided ones. They are the bridge to two-sided thermodynamic formalism.
- [Følner families of finite sets](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Foelner/Count.html#TauCeti.isFoelner_count_iff) are characterised through cardinalities of translation boundaries. [Integer boxes](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Foelner/Int.html#TauCeti.isAddFoelner_pi_int_Icc) whose sides tend to infinity are shown to be Følner. This is the input that the densities of §§2.5a–2.5b need.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.8 are done, and so is §0.9 except the interval-plus-atoms normal form. The descriptive Borel marker lemma, §0.10 and §0.11 are missing.
- **Layer 1** is partial. Markov-shift criteria, general compact abelian rotations, natural-extension transfer and relative weak mixing (§1.5) are missing.
- **Layer 2** is partial:
  - §§2.1–2.3 are done apart from compact abelian rotations other than the circle.
  - The first half of §2.5 is done, the mean ergodic theorem with its specialisations.
  - §2.4, the second half of §2.5 and §§2.5a–2.5b are untouched.
- **Layer 3** is done except §3.3 items 2–3.
- **Layer 4** is partial. Relative entropy and Abramov–Rokhlin (§4.8), countable-label Shannon–McMillan–Breiman and the amenable sections are missing.
- **Layers 5 and 7** are done apart from their amenable sections, §5.6 and §7.4.
- **Layer 6** is done except Abramov's formula for suspension flows.
- **Layer 8** is partial:
  - §§8.1–8.2 are done.
  - In §8.4, Bowen's theorem is done. The periodic-orbit measures, the periodic-orbit formula for pressure and the subshift-of-finite-type corollaries are not.
  - In §8.6, items 1–3 and the cohomology half of item 5 are done.
  - §8.3, §8.5, the rest of §8.6 and §§8.7–8.9 are missing.

## The frontier

- **Gibbs measures from the eigentriple** (§8.6 item 4): prove that hν is the invariant Gibbs equilibrium state. Then come the two-sided equilibrium state as a natural extension (item 5) and the derivative of pressure (item 6).
- **Completing Bowen's theorem** (§8.4): the periodic-orbit measures converging weakly to the equilibrium state, the periodic-orbit formula for pressure, and unique equilibrium states for irreducible subshifts of finite type. After that comes Franco's version for flows (§8.5).
- **Averaged weak mixing and densities** (§§2.5–2.5b): with the Følner mean ergodic theorem in place, what remains is weak mixing through Følner averages of correlations, convergence along density-one sets, Wiener's atom formula, and upper and upper Banach densities.
- **Eigenfunctions of suspension flows** (§3.3 items 2–3): the cohomological equation g∘T = e^{2πiαr}g and the weak-mixing criterion it gives have not landed.
- **Abramov's suspension formula and relative entropy** (§§6.4, 4.8): h(ϕ1) = h(T)/∫r dμ has not landed, and no relative measure entropy exists yet.
