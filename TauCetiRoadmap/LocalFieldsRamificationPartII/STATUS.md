<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamificationPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"value groups and strict henselization (§1.2), properties of Kʰ (§1.3), tensor decomposition (§1.4), finite presentation over domains (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"maximal extensions and complements, splitting equivalences, Kuhlmann–Pank–Roquette (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"coarsening chain (§5.2), height bound (§5.3), unramified/tame composition criteria (§§5.4–5.6)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"ce8fe42622199535660b30a579aabf7bd9cd209669a245e128b686d9937b0d9c","roadmap":"LocalFieldsRamificationPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: LocalFieldsRamificationPartII

This file documents the status of the LocalFieldsRamificationPartII roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layers 1, 3 and 5 are partial. Normalization, the henselization of a valuation ring as a valuation ring, sections through pro-`p` kernels, composite valuations and the Abhyankar inequality are all in place. The ramification tower of Layer 2 has not begun, and neither has anything that depends on it: the Kuhlmann–Pank–Roquette splitting, the height-one theory and Temkin's tameness theorem.

### Named results

- **The Abhyankar inequality** — for an extension of valued fields `L/K`, the rational rank of `Γ_L/Γ_K` plus the residue transcendence degree is at most `trdeg(L/K)`. It is deduced from Abhyankar's independence lemma ([`lift_rank_add_lift_trdeg_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#Valuation.HasExtension.lift_rank_add_lift_trdeg_le)).
- **The henselization of a valuation ring is a valuation ring** — the proof goes through the fact that local rings of étale, and of ind-étale, algebras over a valuation ring are valuation rings ([`valuationRing_algebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuationRing.html#TauCeti.Henselization.valuationRing_algebra)).
- **Sections through pro-`p` kernels** — a continuous surjection of profinite groups with pro-`p` kernel onto a group with `cd_p ≤ 1` has a continuous homomorphic section. No finite-generation hypothesis is needed (Serre) ([`exists_continuous_section_of_isProP_ker`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Section.html#TauCeti.exists_continuous_section_of_isProP_ker)).
- **Prolongations are the maximal ideals of the normalization** — for algebraic `L/K`, the prolongations of a valuation ring correspond to the maximal ideals `𝔪` of its integral closure, via `𝔪 ↦ B_𝔪` ([`extensionEquivMaximalSpectrum`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Integral/Prufer.html#ValuationSubring.extensionEquivMaximalSpectrum)).
- **Maximal `P`-extensions exist** — inside any extension `M/K`, every `P`-subextension lies in a maximal one. Inside an algebraically or separably closed `M`, such a maximal one is `P`-closed or separably `P`-closed respectively ([`exists_le_maximal_isPExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.exists_le_maximal_isPExtension)).

### Notable definitions and infrastructure

- **Composite valuation rings** ([`comapResidue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Composite/Basic.html#ValuationSubring.comapResidue)) — the elements of `A` whose residue lies in a valuation ring `U` of `κ(A)`. Every valuation ring inside `A` arises this way. The composite has the residue field of `U`, the units of `Γ_U` form the convex kernel of `Γ_C → Γ_A`, and composition is associative. This is what coarsening chains and the composition criteria of Layer 5 are built on.
- **The henselization of a valued field** ([`HenselizationField`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.HenselizationField)) — `Kʰ` is the fraction field of `Vʰ`, with `Vʰ` realised as a valuation subring of `Kʰ` lying over `V`. This is the object §1.3 has to study.
- **`P`-extensions and split towers** ([`IsPExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.IsPExtension), [`IsTowerSplitting`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SplitTower.html#IntermediateField.IsTowerSplitting)) — `P`-extensions come with the tower law, and a splitting is shown to be equivalent to an isomorphism `E ⊗_K M ≅ L`. This is the language in which the tameness hypothesis and the splitting theorems are stated.

### Roadmap coverage

- **Layer 0 is done.** The earlier report listed the existence of maximal `P`-extensions (§0.4) as missing, but the tree holds it.
- **Layer 1 is partial.** §1.1 is done. §1.2 has the henselization as a valuation ring, but not the bijection on value groups, and nothing on the strict henselization. For §1.3, `Kʰ` is defined, but immediacy, separable algebraicity, the universal property and the henselian criterion are not proved. §§1.4–1.5 are untouched.
- **Layer 3 is partial:** §3.1 is done, and §§3.2–3.5 are untouched.
- **Layer 5 is partial.** §5.1 is done, and §5.3 has the Abhyankar inequality but not the height bound. §5.2 and §§5.4–5.6 are untouched.
- **Layers 2, 4 and 6 are untouched.**

## The frontier

- **Value groups under henselization (§1.2)** — show that the étale local rings, and hence `Aʰ`, have the value group of `A`. Then make the strict henselization a valuation ring with the same value group. That second step rests on ClassicalAdicEtaleCohomology §5.1.
- **The henselization of a valued field (§1.3)** — the definition is in place. What remains is that `Kʰ/K` is separable, algebraic and immediate, the universal property among henselian valued fields, and the fact that `K` is henselian exactly when `K = Kʰ`, exactly when prolongations are unique. Immediacy needs the value-group step above.
- **Height and the height bound (§§5.2–5.3)** — construct the chain of coarsenings at finite height. Prove `ringKrullDim W ≤ ringKrullDim (W ∩ K) + trdeg(L/K)` from the Abhyankar inequality. Nothing for either was found in the tree.
- **Tensor decomposition and finite presentation (§§1.4–1.5)** — the decomposition `L ⊗_K Kʰ ≅ ∏ L_wʰ` needs §1.3 and the integral base change and coprime product results of SchemeAndStackFoundations §0.13. The Raynaud–Gruson finite presentation over domains is independent of the rest of the layer, and nothing for it was found.
- **The ramification tower (Layer 2)** — this waits on §§1.2–1.3. It blocks §§3.2–3.5, §§5.4–5.6 and Layer 6.
