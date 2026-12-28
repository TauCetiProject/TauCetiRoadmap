<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukas","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer HS0","remaining":"global Hecke and chain stacks; needs G-bundles on the relative Fargues–Fontaine curve. Only HS0.4's lattice-level bounds and GL₂ fibres exist","state":"untouched"},{"id":"Layer HS1","remaining":"HS1.0 for non-abelian Ĝ (integral good filtrations, Satake convergence); HS1.1–HS1.10, of which only HS1.8's G = 1 continuity criterion exists","state":"partial"},{"id":"Layer HS2","remaining":"shtuka towers as v-sheaves, period maps, admissible loci; HS2.16's lemma is done, HS2.6 exists only for topological spaces, HS2.19 only for w = 1","state":"partial"},{"id":"Layer HS3","remaining":"tower complexes C_K and their compactness and duality; only b = 1 checks on permutation modules exist","state":"untouched"},{"id":"Layer HS4","remaining":"all stack-level statements; only the exact-pairing adjunction, legwise induction ranks and lattice HN stability exist","state":"untouched"}],"readme_sha":"0f1dc77ba2fb8a7f6cafbde063f9f41935feba9e4fdb979624f5f26241db67f1","roadmap":"HeckeStacksAndLocalShtukas","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: HeckeStacksAndLocalShtukas

This file documents the status of the HeckeStacksAndLocalShtukas roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's geometric carriers have not begun. The tree has no stack of `G`-bundles on the relative Fargues–Fontaine curve, no Hecke stacks or chain stacks, no solid or lisse sheaves on them, no Satake kernels and no local shtuka towers, so HS0, HS3 and HS4 are untouched. HS1 and HS2 are partial through results that need no geometry. HS1.0's tensor generation holds for tori twisted by finite groups. HS2.16's topological lemma is proved, and HS2.6's tower formalism exists for topological spaces.

### Named results

- **Existence of weakly admissible filtrations** — an isocrystal over the Witt-vector fraction field of an algebraically closed field, with Newton slopes `ν`, has a weakly admissible filtration of type `μ` exactly when `ν` is dominated by `μ` ([`WittVector.exists_isWeaklyAdmissible_iff_mem_admissibleNewtonVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/WeaklyAdmissible/Existence.html#WittVector.exists_isWeaklyAdmissible_iff_mem_admissibleNewtonVectors)). This is the `GL_n` case of HS2.15's criterion.
- **Integral tensor generation for twisted tori** — for `D(G) ⋊ Γ`, with `Γ` finite acting on a finitely generated commutative group `G`, one integral representation resolves every representation through its tensor powers, finite sums and retracts, after every base change ([`ConstantGroup.exists_forall_exists_isLeftResolution_tensorPowRetractHull_semidirectProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ConstantGroup/SplitExtension/TensorGeneration.html#TauCeti.ConstantGroup.exists_forall_exists_isLeftResolution_tensorPowRetractHull_semidirectProduct)). This is HS1.0 for a torus dual group with its finite `Q`-action.
- **Transitivity on components** — a compact group acting continuously on any space with preconnected orbit space permutes the connected components transitively, and conversely ([`ConnectedComponents.isPretransitive_iff_preconnectedSpace_orbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/ConnectedComponents.html#ConnectedComponents.isPretransitive_iff_preconnectedSpace_orbitRelQuotient)).
- **Lang's theorem and the trivial affine Deligne–Lusztig locus** — over a complete local ring with algebraically closed residue field, every element of `GLₙ` has the form `x⁻¹ σ(x)` ([`IsLocalRing.exists_generalLinearGroup_map_eq_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Frobenius/Lift.html#TauCeti.IsLocalRing.exists_generalLinearGroup_map_eq_mul)). Consequently the locus for `w = 1` at level `GL_n(𝒪)` is nonempty exactly when `b` is `σ`-conjugate to `1` ([`ADLV.nonempty_affineDeligneLusztigPoints_integralGL_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GeneralLinear.html#TauCeti.ADLV.nonempty_affineDeligneLusztigPoints_integralGL_one_iff)), and it is then a single orbit of the `σ`-centralizer.
- **Test functions as the tower of levels** — `C_c^∞(G, R)` is the colimit of the permutation modules `R[G/K]` along pullback ([`TauCeti.isColimitCosetIndicatorCocone`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactSupport/Level/Tower.html#TauCeti.isColimitCosetIndicatorCocone)). This is HS3.2's check for `b = 1`.

### Notable definitions and infrastructure

- **Kottwitz's set.** [`B(G)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet) is defined as the set of Frobenius-twisted conjugacy classes. The [dominant Newton point](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/NewtonPoint.html#RootPairing.Base.dominantNewtonPoint) is defined on the Iwahori–Weyl group. The Kottwitz map is defined for `GL_n` and tori.
- **Level towers of orbit spaces.** For a group acting on a space, [the tower `X ⧸ H_i`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/LevelTower/Basic.html#TauCeti.levelTower) has `X` as its [inverse limit](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/LevelTower/Limit.html#TauCeti.isLimitLevelTowerCone). Its transitions are finite covers of degree `[K : K']`, torsors for normal levels, and conjugation acts by isomorphisms of towers.
- **Chains of lattice modifications.** [Chains along pairwise coprime ideals are determined by their ends](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Submodule/Modification/Chain.html#Submodule.modificationChainEquiv). Cartan exponents of composites are majorized by the sum of those of the steps, and [every pair within a summed bound is reached by a bounded chain](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors/Chain.html#Submodule.IsTypeLE.exists_chain). These are the pointwise `GL_n` content of HS0.4.

### Roadmap coverage

HS0, HS3 and HS4 are untouched, with algebraic shadows only.

- **HS0:** the lattice-level bound and fibre computations of HS0.4, including both `GL₂` fibres.
- **HS3:** the `b = 1` checks of HS3.2 and HS3.7 on permutation modules, and the failure of compactness without pro-`p` levels. No complex `C_K` is defined.
- **HS4:** the exact-pairing adjunction behind HS4.2, the rank and fusion behaviour of legwise induction for HS4.5, and HN stability of lattices under bounded self-modification for HS4.6. Stacks are missing throughout.

HS1 is partial. HS1.0's algebra holds for twisted tori and finite groups, and HS1.8's `G = 1` continuity criterion holds ([FG-continuity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/FGContinuous.html#Representation.IsFGContinuous) agrees with `ℓ`-adic continuity). Everything else in HS1.1–HS1.10 has not begun.

HS2 is partial. HS2.16's lemma is done. HS2.6 has its tower formalism for spaces. HS2.15 has only the `GL_n` existence. HS2.12 has the equal-characteristic lattice check. HS2.19 has the `w = 1` point loci for `GL_n`.

## The frontier

- **Integral tensor generator (HS1.0).** Tori twisted by finite groups are done. Non-abelian `Ĝ` over `ℤ_ℓ[√q]` remains, and so do good-filtration resolutions and Satake convergence from GeometricSatakeAndFusion.
- **Nonemptiness (HS2.15).** Remaining: the reductive period-domain criterion, the Kottwitz map and Newton point on `B(G)` for general `G`, and the admissible locus, which needs HS2.5's period map.
- **Shtuka level towers (HS2.6, HS2.16).** The limit, covering and conjugation statements are ready for topological spaces. Applying them needs the trivialization torsor `𝓟_η` as a v-sheaf and the one-leg tower over `ℚ_p`.
- **Integral local Shimura varieties (HS2.19).** Lang's theorem settles the `w = 1` locus for `GL_n`. General `μ`, quasi-parahoric models and purity remain.
- **Global Hecke stacks (HS0.1, HS0.4).** The lattice combinatorics of chains is in place. HS0 and HS1.1 onward wait on the stack of `G`-bundles on the relative Fargues–Fontaine curve.
