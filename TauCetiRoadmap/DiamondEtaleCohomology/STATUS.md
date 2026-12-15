<!--tauceti-status:v1 {"roadmap":"DiamondEtaleCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer C0","remaining":"étale, quasi-pro-étale and v-sites of diamonds and v-stacks; needs DiamondsAndVStacks","state":"untouched"},{"id":"Layer C1","state":"untouched"},{"id":"Layer C2","state":"untouched"},{"id":"Layer C3","state":"untouched"},{"id":"Layer C4","state":"unassessed"},{"id":"Layer C5","state":"untouched"},{"id":"Layer C6","state":"untouched"},{"id":"Layer C7","state":"unassessed"},{"id":"Layer C8","remaining":"C8.4b–C8.4c, C8.5 beyond degree zero, C8.7–C8.41, chain-space cohomology C8.43, Scheiderer bound C8.44, C8.46–C8.51","state":"partial"},{"id":"Layer C9","state":"untouched"}],"readme_sha":"aa3b2500e28f214a6311a14f3acc0054f0a26c39edf326a209d100b7d3d45ac5","roadmap":"DiamondEtaleCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DiamondEtaleCohomology

This file documents the status of the DiamondEtaleCohomology roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All progress so far is in Layer C8. The transcendence invariants (C8.3, C8.4), Temkin's primitive perturbation (C8.4a), finite topological generators (C8.6), the specialization-chain space (C8.42) and the topological dimension drop (C8.45) are in place. None of the four headline theorems has landed: proper base change, base-field invariance, the cohomological-dimension bound and compact generation. The tree index has no étale, quasi-pro-étale or `v`-sites of diamonds, so the geometric layers have not begun.

### Named results

- **Temkin's primitive perturbation** — if `t′` is closer to `t` than the distance from `t` to the algebraic elements, then there is [a unique continuous isomorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/PrimitivePerturbation.html#TauCeti.primitivePerturbation_unique) between the closures of `K(t)` and `K(t′)` sending `t` to `t′`. It preserves norms and moves each element by a controlled fraction of its norm.
- **Finite topological generators** — in a complete algebraically closed nonarchimedean field, the topological transcendence degree is at most `m` [exactly when `m` elements generate it](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/TopologicalTrdeg.html#TauCeti.topologicalTrdeg_le_iff_exists_encard_le_forall_eq_top) as a complete algebraically closed field (C8.6).
- **Closures of algebraically closed subfields** — in a complete nonarchimedean field, [the closure of an algebraically closed subfield is algebraically closed](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/IsAlgClosed.html#Subfield.isAlgClosed_topologicalClosure) in every characteristic. This is the positive-characteristic input the README singles out for C8.6.
- **Dimension drop at the boundary of an open stratum** — in a spectral space, the boundary of the stratum cut out of a closed set by a quasi-compact open [has strictly smaller Krull dimension](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/KrullDimension.html#IsCompact.topologicalKrullDim_closure_inter_sdiff_lt) than the closed set. This is the topological content of C8.45.
- **Scholze's quotient lemma for spectral spaces** — if the first projection from the graph of a pro-constructible equivalence relation is open, then [the quotient is again spectral](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Quotient.html#TauCeti.spectralSpace_quotient_of_isOpenMap) (ECD Lemma 2.10), not itself a numbered target.

### Notable definitions and infrastructure

- **The topological transcendence and independence degrees.** The [generating degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalTrdeg) and Temkin's [independence degree](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalIndependenceDegree) are kept separate, as the README requires. They [vanish together](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/Topological.html#TauCeti.topologicalIndependenceDegree_eq_zero_iff_topologicalTrdeg_eq_zero), which is the degree-zero case of Temkin's comparison. The [algebraic radius](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/AlgebraicRadius.html#TauCeti.algebraicRadius) links them to perturbation: it is positive exactly when a singleton is topologically algebraically independent.
- **The simplicial space of specialization chains** — [this simplicial space](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/SpecializationChain.html#TauCeti.specializationChainSpace) has chains of specializations as its simplices, topologized through the constructible topology, and carries a first-vertex quasi-augmentation. It is the input C8.43 needs to compute sheaf cohomology of a spectral space.
- **Topological extension by zero** — the [open extension-by-zero adapter](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/ExtensionByZero.html#TopologicalSpace.Opens.extendByZero) is left adjoint to restriction and has the expected stalks. It is a supplier contract for C1.2 and C7.1.

### Roadmap coverage

Layer C8 is partial. In place are:

- C8.1, in the form that [Krull dimension is the supremum of heights](https://taucetiproject.org/docs/TauCeti/Topology/KrullDimension/Basic.html#TauCeti.topologicalKrullDim_eq_iSup_height) in the specialization order of a quasi-sober space;
- C8.2, through the supplied relative-dimension API, including [invariance under homeomorphic squares](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/RelativeDimension.html#TauCeti.AdicSpace.relDim_eq_of_comp_eq);
- C8.3, C8.4, C8.4a, C8.6 and C8.42;
- C8.45 in its spectral-space form.

C8.5 holds only in degree zero. Nothing realising the following appears in the tree index:

- C8.4b and C8.4c;
- the tower, monotonicity and modified-degree results C8.7–C8.13;
- the geometric transcendence dimension, point stabilizers and wild and tame bounds (C8.14–C8.41);
- chain-space cohomology (C8.43) and Scheiderer's bound (C8.44);
- C8.46–C8.51.

Layers C0–C3, C5, C6 and C9 are untouched: the tree index has no diamond or `v`-stack sites, étale derived category or four operations. Layers C4 and C7 are unassessed. Neither has any diamond-level content, but this report could not check their purely topological opening items: properness for maps of locally compact Hausdorff spaces, and constructible sheaves on a spectral space.

## The frontier

- **C8.4b–C8.4c, perturbing several generators** — extend the primitive perturbation to a set `S` whose elements move by less than their multiradii, and show that multiradii and topological independence are preserved. The singleton case is now available.
- **C8.5, Temkin's comparison** — the inequality and the finite-degree equality between the independence and generating degrees. Its inputs C8.4 and C8.6 are in place, and it waits only on C8.4b–C8.4c.
- **C8.7–C8.8, towers and dense composita** — subadditivity of the topological transcendence degree in towers, and its behaviour under dense composita. Both list only C8.6 as a prerequisite, so they are now unblocked. C8.9 also needs C8.5.
- **C8.43–C8.44, Scheiderer's bound** — show that the normalized cochain complex of sections over the specialization-chain space computes sheaf cohomology of a spectral space, then deduce vanishing above the Krull dimension. This needs `EnhancedDerivedSheaves` Layer E2.
- **Layer C0, the geometric sites** — the étale, quasi-pro-étale and `v`-sites of diamonds and `v`-stacks, which depend on `DiamondsAndVStacks`.
