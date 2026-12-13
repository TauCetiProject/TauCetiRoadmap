<!--tauceti-status:v1 {"roadmap":"TopologicalKTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
# Status: TopologicalKTheory

This file documents the status of the TopologicalKTheory roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of T1, the bundle category, is done. That includes homotopy invariance and the fixed-rank classification of bundles by infinite Grassmannians. Stable classification, clutching and the Stiefel and Schubert structure are still missing. T2 has begun: K⁰ exists as an additive group, but it is not yet a ring. T3, T5, T6 and T7 are untouched, and T4 has only one algebraic ingredient.

### Named results

- **Homotopy invariance of vector bundles**: over a paracompact Hausdorff (more generally paracompact R₁) base, pulling a bundle back along homotopic maps gives isomorphic bundles ([`exists_continuousLinearEquiv_pullback`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/HomotopyInvariance.html#ContinuousMap.Homotopic.exists_continuousLinearEquiv_pullback)).
- **Classification by the infinite Grassmannian**: over a paracompact base, homotopy classes of maps X → Gr_k(𝕜^∞) correspond bijectively to isomorphism classes of rank-k bundles. Equivalently, Gr_k(𝕜^∞) represents rank-k bundles on the paracompact homotopy category ([`classificationEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/Infinite/Classification.html#TauCeti.infiniteGrassmannian.classificationEquiv), [`rankClassFunctorRepresentableBy`](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/Infinite/Representable.html#TauCeti.rankClassFunctorRepresentableBy)).
- **Homotopy invariance of K⁰**: homotopic maps induce the same pullback on K⁰, so [K⁰ of a contractible space is ℤ](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Pullback.html#TauCeti.TopologicalKZero.addEquivIntOfContractibleSpace). This gives the roadmap's check K⁰(ℝ) = ℤ for a non-compact base ([`pullback_eq_of_homotopic`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Pullback.html#TauCeti.TopologicalKZero.pullback_eq_of_homotopic)).
- **Short exact sequences of bundles split**: over a normal paracompact base, 0 → E₁ → E₂ → E₃ → 0 gives E₂ ≅ E₁ ⊕ E₃ ([`exists_bundleHomeomorph_prod_of_exact`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Splitting.html#TauCeti.exists_bundleHomeomorph_prod_of_exact)).
- **Bundles are summands of trivial bundles**: over a compact Hausdorff base, every real or complex bundle has a complement that makes it trivial ([`exists_biprod_iso_trivial`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Complement.html#TauCeti.FiniteRankBundleCore.exists_biprod_iso_trivial)).

### Notable definitions and infrastructure

- **Topological K⁰** ([`TopologicalKZero`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Basic.html#TauCeti.TopologicalKZero)): the split Grothendieck group of finite-rank bundles under Whitney sum, for real or complex scalars. Two classes agree when the bundles become isomorphic after adding a common, not necessarily trivial, summand. It has a [rank map](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/Basic.html#TauCeti.TopologicalKZero.rankHom) onto all locally constant integer functions, split by trivial bundles, and functorial pullbacks. This is the carrier on which the T2 ring structure and everything after it will sit.
- **The atlas equivalence** ([`atlasEquivalence`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Bundle/Atlas.html#TauCeti.FiniteRankBundle.atlasEquivalence)): genuine bundles of locally constant, possibly unbounded rank are equivalent to small coordinate atlases. The atlases form a preadditive category with biproducts, duality and pullback, which makes the bundle category essentially small and lets K⁰ be formed at all.
- **Finite-rank cores** ([`FiniteRankBundleCore`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Basic.html#TauCeti.FiniteRankBundleCore)): the constant-rank coordinate model. It carries the symmetric monoidal tensor product, [Hom bundles](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/FiniteRank/Hom.html#TauCeti.FiniteRankBundleCore.hom), conjugation, realification and complexification, and exterior powers with Λʲ(L⊗E) ≅ L^⊗j ⊗ ΛʲE for line bundles L.

### Roadmap coverage

- **T1.1 is done**: the atlas equivalence with genuine bundles is proved.
- **T1.2 is nearly done**: the operations, including Hom bundles and the line-bundle identity, exist on constant-rank cores. Only duality and Whitney sum have been carried over to variable-rank atlases.
- **T1.3 is done except for the homotopy between choices of metric**: metrics, compact complements and splitting are all in place.
- **T1.4 is partial**: homotopy invariance is done, but clutching is not.
- **T1.5 is partial**: the finite Grassmannian, its realification embedding and the forget-last-vector map with sphere fibres are in place. The general Stiefel fibrations with connectivity bounds and the Schubert cells are not.
- **T1.6 is partial**: the unstable classification and representability are done. The stable carriers ℤ × BU and ℤ × BO, the block sum and the oriented case are not.
- **T2.0 is partial**: the additive K⁰ is done, with its pair relation, rank splitting, pullbacks and homotopy invariance. The tensor-product ring, the dual, conjugate and realification maps, products over disjoint unions and the comparison with compact bases are missing.
- **The rest of T2, and T3, T5, T6 and T7, are untouched.** T4 has only the companion-pencil factorization.

## The frontier

- **The K⁰ ring (T2.0)**: make the tensor product of bundles into the multiplication on K⁰, with the trivial line as unit and pullbacks as ring maps. The tensor product exists on constant-rank cores, but a tensor product on variable-rank atlases is not established here.
- **The rest of T2.0**: dual and conjugation as ring involutions, realification and complexification with r∘c = 2, K⁰ of a disjoint union as a product, and the comparison with the compact bundle category used from T2.1 onwards.
- **Clutching (T1.4)**: build bundles over a suspension from clutching functions. Bott periodicity in T4 needs this together with the companion-pencil algebra.
- **Stable classification (T1.6a–b)**: build the stable Grassmannians ℤ × BU and ℤ × BO, using the existing rank stabilization of the infinite Grassmannian, and transport the block sum to them.
- **Stiefel fibrations and Schubert cells (T1.5)**: show the forget-last-vector map is locally trivial, derive its connectivity bounds, and build the cell structure that T1.6's oriented and cellular arguments use.
