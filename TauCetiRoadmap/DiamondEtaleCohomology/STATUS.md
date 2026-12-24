<!--tauceti-status:v1 {"roadmap":"DiamondEtaleCohomology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C0","remaining":"étale, quasi-pro-étale and v-sites of diamonds and v-stacks; needs DiamondsAndVStacks","state":"untouched"},{"id":"Layer C1","state":"untouched"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","remaining":"everything, from the imported properness API (C4.1) on; needs DiamondsAndVStacks Layer D4","state":"untouched"},{"id":"Layer C5","state":"untouched"},{"id":"Layer C6","state":"untouched"},{"id":"Layer C7","remaining":"C7.1 stability under j_! and closed i_*, with its finite T0 and Cantor checks; C7.2–C7.24","state":"partial"},{"id":"Layer C8","remaining":"C8.4b–C8.4c, C8.5 beyond degree zero, C8.9–C8.41, chain-space cohomology C8.43, Scheiderer bound C8.44, C8.46–C8.51","state":"partial"},{"id":"Layer C9","state":"untouched"}],"readme_sha":"aa3b2500e28f214a6311a14f3acc0054f0a26c39edf326a209d100b7d3d45ac5","roadmap":"DiamondEtaleCohomology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: DiamondEtaleCohomology

This file documents the status of the DiamondEtaleCohomology roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. Layer C8 has its field-theoretic transcendence invariants and the first tower inequalities. It also has the spectral-space inputs to Scheiderer's bound, though not the bound itself. Layer C7 has the definition and basic API of constructible sheaves on a spectral space. None of the four headline theorems has landed: proper base change, base-field invariance, the cohomological-dimension bound and compact generation. The tree index has no diamonds, `v`-stacks or their sites, so every geometric layer is untouched.

### Named results

- **Temkin's primitive perturbation** — if `t′` is closer to `t` than `t` is to the algebraic elements, there is [a unique continuous isomorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/PrimitivePerturbation.html#TauCeti.primitivePerturbation_unique) between the closures of `K(t)` and `K(t′)` sending `t` to `t′` (C8.4a). It preserves norms.
- **Finite topological generators** — in a complete algebraically closed nonarchimedean field, the topological transcendence degree is at most `m` [exactly when `m` elements generate the field](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/TopologicalTrdeg.html#TauCeti.topologicalTrdeg_le_iff_exists_encard_le_forall_eq_top) as a complete algebraically closed field (C8.6).
- **Subadditivity in towers** — for `K → L → M` with `M` complete and algebraically closed, the degree of `M` over `K` is [at most the sum of the degrees of the two steps](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/TopologicalTrdeg.html#TauCeti.topologicalTrdeg_le_add) (C8.7, ECD Lemma 21.3(i)).
- **Degree after a dense compositum** — when the elements algebraic over the compositum are dense, the degree [does not grow under base change](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/TopologicalTrdeg.html#TauCeti.topologicalTrdeg_le_of_continuous_of_dense_setOf_isAlgebraic) (C8.8, ECD Lemma 21.3(ii)).
- **Dimension drop at the boundary of an open stratum** — in a spectral space, the boundary of the stratum cut out of a closed set by a quasicompact open [has strictly smaller Krull dimension](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/KrullDimension.html#IsCompact.topologicalKrullDim_closure_inter_sdiff_lt) than the closed set (C8.45).

### Notable definitions and infrastructure

- **The topological transcendence and independence degrees.** The [generating degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalTrdeg) and Temkin's [independence degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalIndependenceDegree) are kept separate, as the README requires. So far they are compared only in degree zero, where they [vanish together](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalIndependenceDegree_eq_zero_iff_topologicalTrdeg_eq_zero).
- **Constructible sheaves on a spectral space** — a sheaf of modules is [constructible](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Constructible.html#TopCat.Sheaf.IsConstructible) when finitely many constructible locally closed strata make it constant with finitely generated value. It is stable under [inverse image along spectral maps](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Constructible.html#TopCat.Sheaf.IsConstructible.pullback) and has finitely generated stalks. This is the base case that C7.2 and C7.3 transport to perfectoid spaces and `v`-stacks.
- **The simplicial space of specialization chains** — [this simplicial space](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/SpecializationChain.html#TauCeti.specializationChainSpace) has chains of specializations as simplices, topologized through the constructible topology. C8.43 needs it to compute sheaf cohomology of a spectral space.

### Roadmap coverage

- **Layer C8 is partial.** In place:
  - C8.1, as Krull dimension equal to the supremum of heights;
  - C8.2, through the relative-dimension API;
  - C8.3, C8.4, C8.4a, C8.6, C8.7, C8.8 and C8.42;
  - C8.45 in spectral-space form.

  C8.5 holds only in degree zero. The tree index has nothing for C8.4b–C8.4c, C8.9–C8.41, C8.43–C8.44 or C8.46–C8.51.
- **Layer C7 is partial.** C7.1 has its definitions and checks, and the [topological extension by zero](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/ExtensionByZero.html#TopologicalSpace.Opens.extendByZero) adapter it uses is in place. The rest of C7.1 is missing: the stability of constructibility under extension by zero and closed pushforward. So are C7.2–C7.24.
- **Layers C0–C6 and C9 are untouched.** The tree index has no étale, quasi-pro-étale or `v`-sites of diamonds. It also has no étale derived category, no four operations and no partially proper maps. C4's opening topological item, C4.3, is stated for the `v`-sheaves of locally compact Hausdorff spaces, so it waits on the same geometry.

## The frontier

- **C8.4b–C8.4c, perturbing several generators** — extend the primitive perturbation to a set whose elements move by less than their multiradii, and show that multiradii and topological independence survive. These unblock C8.5 and then C8.9.
- **Finish C7.1** — prove that extension by zero from a quasicompact open and pushforward from a constructible closed subset preserve constructibility. Then prove the finite `T₀` and Cantor-set checks. The extension-by-zero adapter and its stalk formulas are ready.
- **C7.5, constructible equals compact on a spectral space** — closure under kernels, cokernels and extensions, and the identification with finitely presentable module sheaves. This needs `DiamondsAndVStacks` §D0.18.
- **C8.43–C8.44, Scheiderer's bound** — show that cochains on the specialization-chain space compute sheaf cohomology of a spectral space, then deduce vanishing above the Krull dimension. This needs `EnhancedDerivedSheaves` Layer E2.
- **Layer C0, the geometric sites** — the étale, quasi-pro-étale and `v`-sites of diamonds and `v`-stacks, which depend on `DiamondsAndVStacks`.
