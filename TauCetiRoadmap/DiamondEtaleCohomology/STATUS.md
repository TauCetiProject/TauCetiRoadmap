<!--tauceti-status:v1 {"roadmap":"DiamondEtaleCohomology","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C0","remaining":"étale, quasi-pro-étale and v-sites of diamonds and v-stacks; needs DiamondsAndVStacks","state":"untouched"},{"id":"Layer C1","state":"untouched"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","remaining":"everything, from the imported properness API (C4.1) on; needs DiamondsAndVStacks Layer D4","state":"untouched"},{"id":"Layer C5","state":"untouched"},{"id":"Layer C6","state":"untouched"},{"id":"Layer C7","remaining":"C7.1 stability under j_! and closed i_*, with its finite T0 and Cantor checks; C7.2–C7.24","state":"partial"},{"id":"Layer C8","remaining":"C8.4b–C8.5, C8.9–C8.31 bar C8.11a, C8.35–C8.37, C8.39, modified-degree C8.40, C8.41, C8.43 comparison, C8.46–C8.51","state":"partial"},{"id":"Layer C9","state":"untouched"}],"readme_sha":"aa3b2500e28f214a6311a14f3acc0054f0a26c39edf326a209d100b7d3d45ac5","roadmap":"DiamondEtaleCohomology","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: DiamondEtaleCohomology

This file documents the status of the DiamondEtaleCohomology roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. Layer C8 now has Scheiderer's vanishing theorem for spectral spaces, much of the profinite group theory of ECD Proposition 21.16 and the first field-theoretic transcendence results. Layer C7 has constructible sheaves on a spectral space. The four headline theorems have not landed: proper base change, base-field invariance, the cohomological-dimension bound for diamonds and compact generation. The tree index has no diamonds, `v`-stacks or their sites, so every geometric layer is untouched.

### Named results

- **Scheiderer's theorem** — on a spectral space of Krull dimension at most `d`, every abelian sheaf has [cohomology vanishing above degree `d`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/KrullDimension.html#TauCeti.Topology.subsingleton_H_of_topologicalKrullDim_le) (C8.44).
- **Cohomological dimension of a profinite extension** — for a closed normal subgroup `N` of a profinite `G`, [`cd_p G ≤ cd_p N + cd_p (G/N)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/GroupExtension.html#TauCeti.cohomologicalDimensionAt_le_add_quotient) in `ℕ∞` (C8.32, ECD 21.16).
- **The wild kernel is pro-`p`** — for an action on a nonarchimedean field in which `p` has norm less than one, the kernel of the action on leading terms [is pro-`p`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/UltrametricAction.html#TauCeti.isProP_of_norm_map_div_self_sub_one_lt_one) (C8.34).
- **The tame character embedding** — a compact group acting through valuation-preserving maps that are trivial on the residue field maps by a [closed embedding](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/TameCharacter.html#Valuation.exists_isClosedEmbedding_tameCharacter) into characters of the value group (C8.38).
- **Temkin's primitive perturbation** — if `t′` is closer to `t` than `t` is to the algebraic elements, there is [a unique continuous isomorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/PrimitivePerturbation.html#TauCeti.primitivePerturbation_unique) between the closures of `K(t)` and `K(t′)` sending `t` to `t′` (C8.4a).

### Notable definitions and infrastructure

- **The topological transcendence and independence degrees.** The [generating degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalTrdeg) and Temkin's [independence degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalIndependenceDegree) are kept separate, as the README requires. So far they are compared only in degree zero.
- **Constructible sheaves on a spectral space** — a sheaf of modules is [constructible](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Constructible.html#TopCat.Sheaf.IsConstructible) when finitely many constructible locally closed strata make it constant with finitely generated value. It is stable under inverse image along spectral maps. This is the base case that C7.2 and C7.3 transport to perfectoid spaces and `v`-stacks.
- **Specialization chains and their sections** — the [simplicial space of specialization chains](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/SpecializationChain.html#TauCeti.specializationChainSpace) now carries the [cosimplicial object of sections](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cohomology/SpecializationChain.html#TauCeti.specializationChainSpace.cosimplicialSections) that C8.43 asks for. Its normalized cochains are identified with sections supported on nondegenerate chains.

### Roadmap coverage

- **Layer C8 is partial.** In place:
  - C8.1–C8.4, C8.4a and C8.6–C8.8;
  - C8.11a, as [isometric amalgamation into a complete algebraically closed field](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Amalgamation.html#TauCeti.exists_isometry_isAlgClosed);
  - C8.32, C8.34, C8.38, C8.42, C8.44 and C8.45.

  C8.5 holds only in degree zero. C8.40 holds with the topological transcendence degree in place of the modified degree, [via the Abhyankar inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/TopologicalTrdeg/Abhyankar.html#Valuation.HasExtension.toENat_rank_add_toENat_trdeg_le_topologicalTrdeg). C8.43 has its complex but not the comparison with sheaf cohomology. C8.34 rests on a general criterion for actions on ultrametric groups, and the index has no separate statement of C8.33. The index has nothing for C8.4b–C8.4c, C8.9–C8.31 apart from C8.11a, C8.35–C8.37, C8.39, C8.41 or C8.46–C8.51.
- **Layer C7 is partial.** C7.1 has its definitions and checks. It still lacks stability of constructibility under extension by zero from a quasicompact open and under pushforward from a constructible closed subset. C7.2–C7.24 have not started.
- **Layers C0–C6 and C9 are untouched.** The index has no étale, quasi-pro-étale or `v`-sites of diamonds. It also has no étale derived category, four operations or partially proper maps.

## The frontier

- **C8.35, removing a pro-`p` kernel** — prove `cd_ℓ G = cd_ℓ (G/P)` for a closed normal pro-`p` subgroup `P` and `ℓ ≠ p`. C8.32 and the [Sylow comparison](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Sylow/CohomologicalDimension.html#TauCeti.IsProPSylow.cohomologicalDimensionAt_eq) are in place. Together with C8.36–C8.37 and C8.39, this is what C8.41 still needs from group theory.
- **C8.43, the chain-space comparison** — show that the cosimplicial section complex computes the cohomology of a spectral space. The complex and its normalized form are ready, and the README routes the comparison through `EnhancedDerivedSheaves` Layer E2.
- **C8.4b–C8.4c, perturbing several generators** — extend the primitive perturbation to finite sets and show that multiradii and independence survive. These unblock Temkin's comparison C8.5 beyond degree zero, and then C8.9.
- **C8.10, the modified transcendence degree** — it is not defined yet. C8.11–C8.13 and the stated form of C8.40 wait on it, and C8.11a now supplies the amalgams it uses.
- **Finish C7.1** — prove that extension by zero and closed pushforward preserve constructibility, then the finite `T₀` and Cantor-set checks.
