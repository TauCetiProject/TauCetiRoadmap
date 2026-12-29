<!--tauceti-status:v1 {"roadmap":"Hyperfunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the orientation sheaf and twist, the DerivedCategory.Plus formulation and derived composition of supports, the relative Dolbeault complex as H^q_S(W, Ω^p)","state":"partial"},{"id":"Layer 1","remaining":"the Sato sheaf B_M, bundle coefficients, the analytic scalar sheaf and hyperdensities, and the orientation twist in §1.3","state":"partial"},{"id":"Layer 2","remaining":"harmonic Runge, FS reflexivity and FS-complex duality, Stein polyhedra, H^q_K = 0 for q ≥ 2, compact duality for n ≥ 2, purity, flabbiness","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 3a","state":"untouched"},{"id":"Layer 4","remaining":"the embedding of distributions in dimension n (§§4.1, 4.3–4.6)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cee591efee0bdf0a714b3416f4d3cc65e2594026f71ca9bafceb88d3ac08d123","roadmap":"Hyperfunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: Hyperfunctions

This file documents the status of the Hyperfunctions roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Dimension one is largely in place: hyperfunctions form a sheaf and are local cohomology, distributions embed, and compact duality holds in supported cohomology, natural in the support. Layers 0, 1, 2 and 4 are partial: there is no orientation sheaf, no Sato sheaf in dimension n, and no purity, flabbiness or compact duality for n ≥ 2. Layers 3, 3a and 5 have not begun.

### Named results

- **Compact analytic duality in one variable**: for a compact K in an open V ⊆ ℂ, H¹_K(V, 𝒪) is the space of analytic functionals carried by K, through the contour pairing. Enlarging the support is the transpose of restriction of germs ([`supportedModuleHOneEquivGermDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/CompactDuality.html#TauCeti.Hyperfunction.supportedModuleHOneEquivGermDual), [`supportedModuleHOneEquivGermDual_supportedModuleHPresheafMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/CompactDuality.html#TauCeti.Hyperfunction.supportedModuleHOneEquivGermDual_supportedModuleHPresheafMap)).
- **The one-dimensional distribution embedding**: there is exactly one family of linear maps Db(U) → O(ℂ ∖ ℝ)/O(W(U)) that commutes with restriction and sends each compactly supported u to the class of its Cauchy transform, and it is injective ([`existsUnique_isCauchyEmbedding`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/Embedding.html#TauCeti.Hyperfunction.existsUnique_isCauchyEmbedding), [`IsCauchyEmbedding.injective`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/Embedding.html#TauCeti.Hyperfunction.IsCauchyEmbedding.injective)).
- **The Sokhotski–Plemelj formula**: for a compactly supported distribution u on ℝ, the jump C_u(x + iγ) − C_u(x − iγ) of its Cauchy transform tends to u as γ → 0 ([`tendsto_integral_smul_cauchyTransform_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/Plemelj.html#Distribution.tendsto_integral_smul_cauchyTransform_sub)).
- **One-dimensional hyperfunctions are local cohomology**: O(ℂ ∖ ℝ)/O(W(U)) ≅ H¹_ℝ(W, O) for every open W ⊆ ℂ with W ∩ ℝ = U ([`oneDimBoundaryEquivSupportedModuleHOfPreimageEq`](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/LocalCohomology.html#TauCeti.Hyperfunction.oneDimBoundaryEquivSupportedModuleHOfPreimageEq)). It uses the vanishing of [H¹(W, O)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/StructureSheaf/Leray.html#TauCeti.subsingleton_H'_one_holomorphicStructureSheafModules_complex) on every open subset of the plane.
- **Barrelled Montel spaces are reflexive**: canonical evaluation is an isomorphism onto the strong bidual, for Fréchet–Montel spaces in particular ([`MontelSpace.strongBidualEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Reflexive.html#MontelSpace.strongBidualEquiv)).

### Notable definitions and infrastructure

- **The germ space** [`A[K]`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Germ/InductiveLimit.html#TauCeti.HolomorphicGermSpace) carries its inductive-limit topology, which does not depend on the stage sequence. It is complete and reflexive, it is [the strong dual of a Fréchet space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Germ/InductiveLimit.html#TauCeti.IsGermStageSequence.evalEquiv), and it now has restriction maps A[L] → A[K].
- **The closed-range toolkit**: [closed-range transposition](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/ClosedRange.html#ContinuousLinearMap.isClosed_range_iff_isClosed_map_toWeakDual_range_precomp) for Fréchet spaces, [DFS open mapping](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/ClosedRange.html#ContinuousLinearMap.equivOfBijectiveStrongDual), and [duality for the cohomology](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/CohomologyDuality.html#ContinuousLinearMap.kerLiftQPrecompEquivStrongDual) of a complex whose second map is a closed-range map of Fréchet spaces. §2.1b uses them for compact duality in all degrees.
- **Supported cohomology with module coefficients**, [`supportedModuleH`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/SupportedCohomology/Module.html#CategoryTheory.Sheaf.supportedModuleH), is Ext out of the relative free sheaf Q_S(W). Its support sequences are natural in the support, and it agrees with the abelian theory after forgetting scalars.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has module-coefficient supported and local cohomology, the Ext and flasque computations, support truncation, the edge comparison in every degree and the comparison with abelian coefficients. It also has the underived composition Γ_Z ∘ Γ_S ≅ Γ_Z. It lacks the `DerivedCategory.Plus` formulation, the derived composition of supports and the orientation twist. §0.2 has the [relative Dolbeault complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Dolbeault/Relative.html#TauCeti.relativeDolbeaultComplex) but not its identification with H^q_S(W, Ω^p). §0.3 is untouched. **Layer 1 is partial.** §1.3 is done apart from the orientation twist, since the quotient presheaf [is a sheaf](https://taucetiproject.org/docs/TauCeti/Analysis/Hyperfunction/OneDimensional.html#TauCeti.Hyperfunction.oneDimBoundaryPresheaf_isSheaf). §§1.1, 1.2 and 1.4 are untouched. **Layer 2 is partial.**
- §2.1 is done for n = 1, as cohomology and naturally in K and V, except that the vanishing of H^q_K for q ≥ 2 is not stated.
- §2.0a lacks harmonic Runge.
- §2.0e lacks FS reflexivity in general, FS/DFS stability and the duality for finite FS complexes.
- §2.1a lacks Stein interiors.
- Purity, flabbiness, §§2.0b–2.0d, 2.0f and 2.3 are untouched.

**Layer 4 is partial**: §4.2 is done, while §§4.1 and 4.3–4.6 are untouched. **Layers 3, 3a and 5 are untouched.**

## The frontier

- **Finishing §2.0e**: barrelled Montel spaces are now reflexive, so FS reflexivity reduces to showing that every FS space is Montel. Then come stability under closed subspaces and quotients, and the duality for the cohomology of finite FS complexes (Komatsu, Theorem 19).
- **Malgrange top vanishing**: local Poisson solutions and the Δ-to-∂̄ step are proved; assembling them along an exhaustion needs harmonic Runge approximation, and the (p, q) case for p ≥ 1 also remains.
- **Compact duality for n ≥ 2**: this needs the FS property of smooth sections (§2.0b), compact currents (§2.0c), Stein bundle duality (§2.0f) and Stein interiors for polynomial polyhedra. For n = 1 only the vanishing of H^q_K for q ≥ 2 remains.
- **The relative Dolbeault comparison**: identify the cohomology of the relative Dolbeault complex with H^q_S(W, Ω^p) and fix the cup-product signs. This needs ComplexKahlerGeometry §2.5's Dolbeault resolution.
- **The orientation sheaf**: define or_(M/X) = 𝓗ⁿ_M(ℤ_X), compute its stalks, and prove the square pairing and the twist formula for 𝓗_S^q(F ⊗ L). The Sato sheaf of Layer 1 depends on it.
