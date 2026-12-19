<!--tauceti-status:v1 {"roadmap":"CstConjectureForDaggerVarieties","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 tensor, dual and specialisation to Fⁿʳ/B_dR⁺/B_dR; the bundle E(M,L) of §0.2 and §§0.3–0.9","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ea3328db02396cda9f9b4cccda0ff6c9eb8819aac12a53ddb3c440c1c54a89fc","roadmap":"CstConjectureForDaggerVarieties","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: CstConjectureForDaggerVarieties

This file documents the status of the CstConjectureForDaggerVarieties roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's theorems has been proved. Layer 0 has started: the category of (φ,N)-modules with a lattice from §0.1 is defined, along with its morphisms, its isomorphism criterion and the lattice algebra needed for tensor products. Layers 1 to 5 have not begun.

### Notable definitions and infrastructure

- **(φ,N)-modules with a lattice** — [`TauCeti.PhiNLatticeModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule) is the category of finite isocrystals with monodromy Nφ=cφN and a free full A-lattice in B⊗M, whose morphisms carry lattice into lattice. The lattice has rank dim M, and an isomorphism is exactly a bijection whose extension carries one lattice onto the other ([`isIso_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.isIso_iff)). It is the carrier for every later object in Layer 0. It is stated for general coefficients and has not yet been specialised to Fⁿʳ, B_dR⁺ and B_dR with c=p.
- **The unit line and its lattices** — [`trivialLine`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.trivialLine) is the unit isocrystal with the lattice spanned by a unit u. Two such lattices agree exactly when the units differ by a unit of A ([`lattice_trivialLine_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/PhiNLatticeModule/Basic.html#TauCeti.PhiNLatticeModule.lattice_trivialLine_eq_iff)). These are the test objects tᵐB_dR⁺ that should later give the bundles O(−m).
- **Tensor products of full lattices** — for a free full lattice L and any submodule L′, [`Submodule.tensorProductEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.tensorProductEquiv) identifies L⊗L′ with the span of the pure tensors. Over a localization such as B_dR over B_dR⁺, that span is again a [full lattice](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.isFullLattice_map₂_tensorProductMk_of_isLocalization). This is the input for the tensor product that §0.1 requires.

### Roadmap coverage

Layer 0 (filtered period modules and modified bundles) is partial. From §0.1 it has construction, extensionality of morphisms, the lattice as a functor and the natural identification of its localization with B⊗M. It does not yet have tensor products, duals or the passage from filtered modules over K. §0.2 (the bundle on the Fargues–Fontaine curve) through §0.9 (period reconstruction modulo tᵏ) are all absent. Layers 1 to 5 are untouched: the analytic fundamental diagram, the qBC filtration and comparison criteria, the geometric classes with nonnegative de Rham slopes, the inverse-limit and proper-times-Stein theorems, and period recovery. The roadmap's [Suggested.lean](Suggested.lean) records that most headline statements still lack their carriers. Among them are the coherent geometric Fargues–Fontaine curve, the VS/TVS categories on sympathetic algebras and the analytic cohomology of dagger spaces.

## The frontier

- **Finish §0.1** — specialise the lattice-module category to Fⁿʳ, B_dR⁺ and B_dR with c=p, then add tensor products with diagonal operators (the lattice algebra is ready) and duals with the B_dR⁺-dual lattice. The comparison L=Fil⁰(M_K⊗B_dR) for filtered modules over K needs PadicHodgeTheory's period structures.
- **The bundle of a filtered module (§0.2)** — glue (M⊗B_st)^(N=0,φ=1) to L on the geometric Fargues–Fontaine curve. This is blocked on the period-lattice-gluing contract from VectorBundlesAndIsocrystals.
- **Weak admissibility and acyclicity (§§0.3–0.4)** — the slope predicates and their cohomological criteria. These need Harder–Narasimhan filtrations and the classification of geometric bundles from VectorBundlesAndIsocrystals.
- **Bounded eigenspaces and period-Hom (§§0.5–0.9)** — these need the VS category on sympathetic algebras and the nonpositive-curvature period-Hom rank formula from VectorBundlesAndIsocrystalsPartII.
- **The analytic fundamental diagram (Layer 1)** — this cannot start until the dagger-analytic-complexes and stable-range period-map contracts are supplied, along with the strict derived left heart from LocallyAnalyticDistributions.
