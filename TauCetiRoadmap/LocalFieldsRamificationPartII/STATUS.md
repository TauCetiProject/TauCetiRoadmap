<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamificationPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"value groups and strict henselization (§1.2); separability, immediacy, unique-prolongation criterion (§1.3); §§1.4–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"maximal extensions and complements, splitting equivalences, Kuhlmann–Pank–Roquette (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","remaining":"continuity of roots and henselian completion (§4.1); decompletion, wildness, splitting and tameness in height one (§§4.2–4.5)","state":"partial"},{"id":"Layer 5","remaining":"finite height over prime fields (§5.3); unramified and tame composition criteria (§§5.4–5.6)","state":"partial"},{"id":"Layer 6","remaining":"tameness of residue-characteristic-zero coarsenings (§6.1); §§6.2–6.5","state":"partial"}],"readme_sha":"ce8fe42622199535660b30a579aabf7bd9cd209669a245e128b686d9937b0d9c","roadmap":"LocalFieldsRamificationPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: LocalFieldsRamificationPartII

This file documents the status of the LocalFieldsRamificationPartII roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done, and Layer 5 is done through its height theory (§§5.1–5.3). Layers 1, 3, 4 and 6 are partial: the henselization of a valued field has its universal property, Krasner's lemma holds over a henselian base, and the residue fields and value groups of `P`-closed fields are understood. The ramification tower of Layer 2 has not begun. Everything that needs it is open, including the Kuhlmann–Pank–Roquette splitting and Temkin's tameness theorem.

### Named results

- **The universal property of the henselization of a valued field** — every extension of valued fields from `(K, V)` into a henselian valued field extends uniquely to `Kʰ`, and `V` is henselian exactly when `K → Kʰ` is bijective ([`existsUnique_henselizationLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.existsUnique_henselizationLift)).
- **Krasner's lemma over a henselian base** — over an ultrametric field whose closed unit ball is a henselian local ring, Krasner's lemma holds without completeness, because conjugates have equal norms ([`IsKrasner.of_henselianLocalRing`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Krasner.html#IsKrasner.of_henselianLocalRing)).
- **The Abhyankar inequality and the height bound** — the rational rank of `Γ_L/Γ_K` plus the residue transcendence degree is at most `trdeg(L/K)` ([`lift_rank_add_lift_trdeg_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#Valuation.HasExtension.lift_rank_add_lift_trdeg_le)). Consequently the height of a valuation ring of `L` is at most that of its restriction to `K` plus `trdeg(L/K)` ([`ringKrullDim_le_ringKrullDim_comap_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#ValuationSubring.ringKrullDim_le_ringKrullDim_comap_add)).
- **Coarsenings are convex subgroups** — the coarsenings of a valuation ring correspond, in order, to the convex subgroups of its value group. At finite height `d` this gives exactly one coarsening of each height `i ≤ d`, whose residue field carries a valuation of height `d − i` ([`overringOrderIsoConvexSubgroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Height.html#ValuationSubring.overringOrderIsoConvexSubgroup)).
- **Sections through pro-`p` kernels** — a continuous surjection of profinite groups with pro-`p` kernel onto a group with `cd_p ≤ 1` has a continuous homomorphic section, with no finite-generation hypothesis (Serre) ([`exists_continuous_section_of_isProP_ker`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Section.html#TauCeti.exists_continuous_section_of_isProP_ker)).

### Notable definitions and infrastructure

- **Composite valuation rings** ([`comapResidue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Composite/Basic.html#ValuationSubring.comapResidue)) — the composite of a valuation ring with a valuation ring of its residue field. The coarsening chain and the composition criteria of §§5.4–5.6 are built on it.
- **The henselization of a valued field as a functor** ([`henselizationMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.henselizationMap)) — `Kʰ` is the fraction field of `Vʰ`, and extensions of valued fields induce maps of henselizations compatibly with identities and composition. Decompletion (§4.2) and Layer 2 work in this setting.
- **`P`-extensions and split towers** ([`IsPExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.IsPExtension), [`IsTowerSplitting`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SplitTower.html#IntermediateField.IsTowerSplitting)) — the language in which the tameness hypothesis and the splitting theorems are stated.

### Roadmap coverage

- **Layer 0 is done.**
- **Layer 1 is partial.** §1.1 is done. §1.2 has the henselization as a valuation ring, but not the bijection on value groups, and nothing on the strict henselization. §1.3 has the universal property, functoriality, algebraicity of `Kʰ/K` and the criterion "henselian iff `K = Kʰ`". Henselian valuation rings are known to have unique prolongations, but the converse was not found, and neither were separability or immediacy of `Kʰ/K`. §§1.4–1.5 are untouched.
- **Layer 3 is partial:** §3.1 is done, and §§3.2–3.5 are untouched.
- **Layer 4 is partial:** §4.1 has Krasner's lemma over a henselian base, but not the continuity of roots or the henselian completion. §§4.2–4.5 are untouched.
- **Layer 5 is partial:** §§5.1–5.3 are done, except the corollary that valuations on fields of finite transcendence degree over the prime field have finite height. §§5.4–5.6 are untouched.
- **Layer 6 is partial:** §6.1 has `p`-divisible value groups and `P`-closed residue fields, but not the tameness of the coarsenings with residue characteristic exponent `1`. §§6.2–6.5 are untouched.
- **Layer 2 is untouched.**

## The frontier

- **Immediacy and separability of `Kʰ/K` (§§1.2–1.3)** — show that étale local rings over a valuation ring, and hence `Aʰ`, keep the value group of `A`. Then `Kʰ/K` is immediate and separable, and unique prolongation implies henselian. The strict henselization as a valuation ring rests on ClassicalAdicEtaleCohomology §5.1.
- **Continuity of roots (§4.1)** — the Krull-valued tolerance statement for nearby monic polynomials is not in the tree. Together with Krasner's lemma it is what decompletion (§4.2) needs.
- **Finite height over prime fields (§5.3)** — derive from the height bound that a valuation on a field of finite transcendence degree over its prime field, or on an algebraic extension of one, has finite height.
- **Tensor decomposition and finite presentation (§§1.4–1.5)** — `L ⊗_K Kʰ ≅ ∏ L_wʰ` needs §1.3 and SchemeAndStackFoundations §0.13. The Raynaud–Gruson finite presentation over domains is independent of the rest of the layer.
- **The ramification tower (Layer 2)** — this waits on §§1.2–1.3. It blocks §§3.2–3.5, §§4.3–4.5, §§5.4–5.6 and the remainder of Layer 6.
