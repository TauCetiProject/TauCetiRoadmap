<!--tauceti-status:v1 {"roadmap":"DeRhamCohomologyAndDuality","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exists_smooth_inward_deformation on manifolds with corners (§2.2); only the convex model and the half-line are done","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.1 in the roadmap's orientation convention: the compact formula, the compact-support formula against [N]_K and independence of K; then §4.2","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"54409fbd91b2901bcece7a06f2f75fa34b16bebb390d52deb071ed3c1070037e","roadmap":"DeRhamCohomologyAndDuality","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: DeRhamCohomologyAndDuality

This file documents the status of the DeRhamCohomologyAndDuality roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 5 are done. They end with exactness of `1`-forms with local primitives on simply connected manifolds, the relative de Rham isomorphism with its naturality, and simultaneous relative transversality. Layer 2 lacks only inward domination on manifolds. Layer 4 (fundamental classes) has not begun in the roadmap's own form.

### Named results

- **The relative de Rham theorem.** Let `W` be open in a Hausdorff σ-compact manifold `M` over a finite-dimensional model with corners. Then relative integration is a linear isomorphism `H^n(M, W) ≃ Hⁿ(M, W; ℝ)` in every degree ([`relativeDeRhamEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Equiv.html#TauCeti.relativeDeRhamEquiv)). It commutes with connecting maps, with pullback along smooth maps of open pairs, and with enlarging `W` ([`relativeDeRhamHom_map`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/SingularCohomology.html#TauCeti.relativeDeRhamHom_map)).
- **The relative smoothing theorem.** For `U` open in such an `M`, relative smooth singular chains include quasi-isomorphically into relative singular chains ([`quasiIso_chainComplexMap_smoothSingularPairι`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/Relative.html#TauCeti.quasiIso_chainComplexMap_smoothSingularPairι)).
- **Global primitives on simply connected manifolds.** On a simply connected `C¹` manifold over any real model with corners, a `1`-form with local primitives has a global primitive. No completeness, Hausdorff or finite-dimensionality hypothesis is needed ([`exists_isPrimitiveOn_univ_of_simplyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/SimplyConnected.html#TauCeti.exists_isPrimitiveOn_univ_of_simplyConnectedSpace)).
- **Parametric transversality relative to a closed set.** Suppose `f` is transverse to `j` wherever a cutoff `β ≥ 0` vanishes. Then `f + βp` is transverse to `j` for every `p` outside a Haar-null set ([`addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/RelativeTranslate.html#TauCeti.addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero)).
- **Simultaneous relative transversality with finite-order control.** For a countable family of `C^n` maps, with `n` above the Morse–Sard threshold, one small parameter makes every translate `f_i + βp` transverse to `j`. Each translate is fixed on the zero set of `β` and is `ε`-close in a finite-atlas `C^k` seminorm along the straight-line homotopy. Compactness is not needed ([`exists_forall_isTransverseAt_relativeTranslate_finiteAtlasSeminorm_lt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Simultaneous.html#TauCeti.exists_forall_isTransverseAt_relativeTranslate_finiteAtlasSeminorm_lt)).

### Notable definitions and infrastructure

- [`relativeDeRhamIntegration`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Integration.html#TauCeti.relativeDeRhamIntegration) is relative integration as a cochain map. It satisfies the evaluation formula `∫_c α − ∫_{∂c} β` and is natural in smooth maps of pairs. Layer 4's comparison needs exactly these two facts.
- [`IsTransverseAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Basic.html#TauCeti.IsTransverseAt) is transversality of one map to another map, which need not be an embedding. It is invariant under diffeomorphisms of the sources and of the target.
- The [maximal forward semiflow](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ForwardSemiflow/Basic.html#TauCeti.forwardSemiflow) of a locally Lipschitz field has a cocycle law and gives global existence under compact trapping. For strictly inward fields on a convex model it is [jointly smooth up to the boundary](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/InwardSemiflow/Smooth.html#Convex.contDiffOn_forwardSemiflow). Inward domination is to be assembled from these facts.

### Roadmap coverage

- **Layers 1, 3 and 5** are done. Layer 5's two §5.3 corollaries hold in stronger forms than the roadmap asks. One is the simultaneous theorem above. The other is [transverse approximation relative to the boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Approximation.html#Continuous.exists_contMDiff_approx_and_eventuallyEq_and_isTransverseAt), on σ-compact rather than compact manifolds with corners.
- **Layer 2** is partial. §§2.1 and 2.3–2.5 are done; §2.4 is realised by the relative smoothing theorem. §2.2 is done on a convex model and, on manifolds, only for the half-line. The tree has no `exists_smooth_inward_deformation`.
- **Layer 4** is untouched as stated. The nearest result covers compact connected boundaryless oriented manifolds: [the period on the integral fundamental class is `(−1)^{m(m+1)/2}` times the integral](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/FundamentalClass.html#TauCeti.closedFormHomologyPeriod_intFundamentalClass_eq_neg_one_pow_mul_integralTopForm). That fundamental class comes from Tau Ceti's chart orientation, not from the point-generator orientation the roadmap prescribes. The tree has no compact-support formula against `[N]_K`.

## The frontier

- **The compact integration formula (§4.1)**: prove `∫ η = ⟨deRhamHom [η], [N]_ℝ⟩` with the roadmap's point-generator orientation and real coefficients. The signed period identity above does this for connected `N` in another orientation convention. Comparing the two orientations, and dropping connectedness, may be most of the work.
- **The compact-support formula and independence of `K` (§4.1)**: prove `∫ η = ⟨ℐ_K[η], [N]_K⟩` for forms vanishing outside a compact `K`, and show that the value does not depend on `K`. Nothing blocks this, since relative integration is natural.
- **Inward domination (§2.2)**: assemble `exists_smooth_inward_deformation` on manifolds with corners. The pieces are the convex-model semiflow, smooth strictly inward fields, and a proper exhaustion to rescale against. Only the half-line instance is proved.
- **Smooth-boundary compatibility (§4.2)**: this waits on the compact-support formula of §4.1.
