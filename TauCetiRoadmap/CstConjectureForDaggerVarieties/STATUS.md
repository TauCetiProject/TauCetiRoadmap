<!--tauceti-status:v1 {"roadmap":"CstConjectureForDaggerVarieties","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 duals, descent from K and specialisation to Fⁿʳ/B_dR⁺/B_dR; the bundle E(M,L) of §0.2 and §§0.3–0.10","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"42e16888185b5e174a7ae755b3b6015cc1453ee260beec21b233334ffd39b2b2","roadmap":"CstConjectureForDaggerVarieties","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CstConjectureForDaggerVarieties

This file documents the status of the CstConjectureForDaggerVarieties roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's theorems has been proved. Layer 0 is under way. The category of (φ,N)-modules with a lattice from §0.1 exists, with its isomorphism criterion and a symmetric monoidal structure, but it has no duals and has not been specialised to the roadmap's period rings. Layers 1 to 5 have not begun.

### Notable definitions and infrastructure

- **(φ,N)-modules with a lattice** — [`TauCeti.PhiNLatticeModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule) is the category of finite isocrystals with monodromy Nφ=cφN and a free full A-lattice in B⊗M. Its morphisms carry lattice into lattice, and a morphism is an isomorphism exactly when it is bijective and its extension carries one lattice onto the other ([`isIso_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.isIso_iff)). Every later object in Layer 0 is built on this category. It is stated for general coefficients A⊆B over L, and has not yet been specialised to B_dR⁺⊆B_dR over Fⁿʳ with c=p.
- **The tensor product of lattice modules** — the category is [symmetric monoidal](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Monoidal.html#TauCeti.PhiNLatticeModule.instSymmetricCategory), with Frobenius φ⊗φ′, diagonal monodromy N⊗1+1⊗N′, and lattice the span of products, which is [naturally Λ⊗_A Λ′](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Monoidal.html#TauCeti.PhiNLatticeModule.latticeTensorObjEquiv). The forgetful functor to finite isocrystals is braided monoidal. This is what the later statements that tensor products of acyclic pairs are acyclic (§0.3) and that the bundle functor is monoidal (§0.2) will be stated against.
- **The unit line and its lattices** — [`trivialLine`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.trivialLine) is the unit isocrystal with the lattice spanned by a unit u. Two such lattices agree exactly when the units differ by a unit of A ([`lattice_trivialLine_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.lattice_trivialLine_eq_iff)). These are the test objects tᵐB_dR⁺ that should later give the bundles O(−m).

### Roadmap coverage

Layer 0 (filtered period modules and modified bundles) is partial. Of §0.1's API it has construction, extensionality of morphisms, the lattice as a functor with its natural localization isomorphism, and the tensor product with diagonal operators. Duals with the B_dR⁺-dual lattice, the passage from filtered modules over K, and extension to period modules are absent, and so is the specialisation to the roadmap's rings. §0.2 (the bundle on the Fargues–Fontaine curve) through §0.10 (arithmetic period-valued Hom) have not been started. Layers 1 to 5 are untouched: the analytic fundamental diagram, the qBC filtration and comparison criteria, the geometric classes with nonnegative de Rham slopes, the inverse-limit and proper-times-Stein theorems, and period recovery. A search of the current tree finds nothing for Hyodo–Kato cohomology of dagger spaces, Banach–Colmez spaces or the fundamental diagram.

## The frontier

- **Finish §0.1** — add duals with the B_dR⁺-dual lattice, and specialise the category to Fⁿʳ, B_dR⁺ and B_dR with c=p. The comparison L=Fil⁰(M_K⊗B_dR) for filtered modules over K needs PadicHodgeTheory's period structures.
- **The bundle of a filtered module (§0.2)** — glue (M⊗B_st)^(N=0,φ=1) to L on the geometric Fargues–Fontaine curve, compatibly with the new tensor product. This needs untilts and completed local rings from VectorBundlesAndIsocrystals, and B-pair gluing from PhiGammaModulesAndIwasawaCohomology.
- **Weak admissibility and acyclicity (§§0.3–0.4)** — the slope predicates and their cohomological criteria, including the bounded sublattice refinement. These need Harder–Narasimhan filtrations and the classification of geometric bundles from VectorBundlesAndIsocrystals.
- **Bounded eigenspaces and period-Hom (§§0.5–0.10)** — these use the VS category on sympathetic algebras. Its carrier now exists in the tree as [`SympatheticVectorSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Sympathetic/VectorSpace.html#TauCeti.SympatheticVectorSpace), functors from sympathetic C-algebras to Q_p-vector spaces. The Hom-vanishing and the nonpositive-curvature period-Hom rank formula from VectorBundlesAndIsocrystals Part II are still needed.
- **The analytic fundamental diagram (Layer 1)** — this cannot start until the dagger-analytic-complexes and stable-range period-map contracts are supplied, along with the strict derived left heart from LocallyAnalyticDistributions.
