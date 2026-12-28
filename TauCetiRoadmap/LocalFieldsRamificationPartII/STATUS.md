<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamificationPartII","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"value groups and strict henselization (§1.2); separability, immediacy, unique-prolongation criterion (§1.3); §§1.4–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"maximal extensions and complements, splitting equivalences, Kuhlmann–Pank–Roquette (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","remaining":"Krull-valued continuity of roots and henselian completion (§4.1); decompletion, wildness, splitting, tameness, Galois group of the completion (§§4.2–4.6)","state":"partial"},{"id":"Layer 5","remaining":"finite height over prime fields (§5.3); unramified and tame composition criteria (§§5.4–5.6)","state":"partial"},{"id":"Layer 6","remaining":"tameness of residue-characteristic-zero coarsenings (§6.1); §§6.2–6.5","state":"partial"}],"readme_sha":"68975a3fac4ecd1c2f72ec9c7194b54eba2a09cd3b12f80978320ff9b4874d45","roadmap":"LocalFieldsRamificationPartII","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: LocalFieldsRamificationPartII

This file documents the status of the LocalFieldsRamificationPartII roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done, and Layer 5 is done through its height theory (§§5.1–5.3), except for one corollary. Layers 1, 3, 4 and 6 are partial. The ramification tower of Layer 2 has not begun. Everything that needs it is open, including the Kuhlmann–Pank–Roquette splitting and Temkin's tameness theorem.

### Named results

- **The universal property of the henselization of a valued field**: every extension of valued fields from `(K, V)` into a henselian valued field extends uniquely to `Kʰ`, and `V` is henselian exactly when `K → Kʰ` is bijective ([`existsUnique_henselizationLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.existsUnique_henselizationLift)).
- **Krasner's lemma over a henselian base**: over an ultrametric field whose closed unit ball is a henselian local ring, Krasner's lemma holds without completeness, because conjugates have equal norms ([`IsKrasner.of_henselianLocalRing`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Krasner.html#IsKrasner.of_henselianLocalRing)).
- **The Abhyankar inequality and the height bound**: the rational rank of `Γ_L/Γ_K` plus the residue transcendence degree is at most `trdeg(L/K)` ([`lift_rank_add_lift_trdeg_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#Valuation.HasExtension.lift_rank_add_lift_trdeg_le)). So the height of a valuation ring of `L` is at most the height of its restriction to `K` plus `trdeg(L/K)` ([`ringKrullDim_le_ringKrullDim_comap_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#ValuationSubring.ringKrullDim_le_ringKrullDim_comap_add)).
- **Coarsenings are convex subgroups**: the coarsenings of a valuation ring correspond, in order, to the convex subgroups of its value group. At finite height `d` there is exactly one coarsening of each height `i ≤ d` ([`overringOrderIsoConvexSubgroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Height.html#ValuationSubring.overringOrderIsoConvexSubgroup)).
- **Sections through pro-`p` kernels**: a continuous surjection of profinite groups with pro-`p` kernel, onto a group with `cd_p ≤ 1`, has a continuous homomorphic section, with no finite-generation hypothesis (Serre) ([`exists_continuous_section_of_isProP_ker`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Section.html#TauCeti.exists_continuous_section_of_isProP_ker)).

### Notable definitions and infrastructure

- **Composite valuation rings** ([`comapResidue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Composite/Basic.html#ValuationSubring.comapResidue)): the composite of a valuation ring with a valuation ring of its residue field. The coarsening chain and §§5.4–5.6 build on it.
- **The henselization of a valued field as a functor** ([`henselizationMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.henselizationMap)): `Kʰ` is the fraction field of `Vʰ`, and extensions of valued fields induce maps of henselizations that respect identities and composition.
- **`P`-extensions, `P`-closed fields and split towers** ([`IsPExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.IsPExtension), [`IsPClosed`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Closed.html#TauCeti.IsPClosed), [`IsTowerSplitting`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SplitTower.html#IntermediateField.IsTowerSplitting)): the tameness hypothesis and the splitting theorems are stated in these terms. Maximal `P`-subextensions exist and are `P`-closed.

### Roadmap coverage

- **Layer 0 is done.**
- **Layer 1 is partial.** §1.1 is done. §1.2 has the henselization as a valuation ring, but not the bijection on value groups, and has nothing on the strict henselization. Henselization is known to preserve the order of principal quotients `V/aV` ([`natCard_quotient_span_henselizationEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.natCard_quotient_span_henselizationEquiv)). §1.3 has the universal property, functoriality, the algebraicity of `Kʰ/K` and the criterion "henselian iff `K = Kʰ`". The search found no separability or immediacy of `Kʰ/K`, and no proof that unique prolongation implies henselian. §§1.4–1.5 are untouched.
- **Layer 3 is partial.** §3.1 is done, and §§3.2–3.5 are untouched.
- **Layer 4 is partial.** §4.1 has Krasner's lemma over a henselian base. Continuity of roots is in the tree only in normed form ([`Monic.exists_rel_roots_norm_sub_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.html#Polynomial.Monic.exists_rel_roots_norm_sub_lt)), not in the Krull-valued tolerance form with uniqueness, and the henselian completion is missing. §§4.2–4.6 are untouched.
- **Layer 5 is partial.** §§5.1–5.3 are done, except the corollary that a valuation on a field of finite transcendence degree over its prime field has finite height. §§5.4–5.6 are untouched.
- **Layer 6 is partial.** §6.1 has `p`-divisible value groups and `P`-closed residue fields. It lacks the tameness of the coarsenings with residue characteristic exponent `1`. §§6.2–6.5 are untouched.
- **Layer 2 is untouched.**

## The frontier

- **Immediacy and separability of `Kʰ/K` (§§1.2–1.3)**: show that étale local rings over a valuation ring, and hence `Aʰ`, keep the value group of `A`. Then `Kʰ/K` is immediate and separable, and unique prolongation implies henselian. The strict henselization as a valuation ring rests on ClassicalAdicEtaleCohomology §5.1.
- **Krull-valued continuity of roots (§4.1)**: the tolerance statement with threshold `ε_{f,g}`, valued in the divisible hull of `Γ_K`, in both directions and with uniqueness above `kras(f)`. Decompletion (§4.2) and §4.6 need it together with Krasner's lemma.
- **Finite height over prime fields (§5.3)**: derive from the height bound that a valuation on a field of finite transcendence degree over its prime field, or on an algebraic extension of one, has finite height.
- **Tensor decomposition and finite presentation (§§1.4–1.5)**: `L ⊗_K Kʰ ≅ ∏ L_wʰ` needs §1.3 and SchemeAndStackFoundations §0.13. The Raynaud–Gruson finite presentation over domains does not depend on the rest of the layer.
- **The ramification tower (Layer 2)**: waits on §§1.2–1.3. It blocks §§3.2–3.5, §§4.3–4.5, §§5.4–5.6 and the rest of Layer 6.
