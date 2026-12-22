<!--tauceti-status:v1 {"roadmap":"DeRhamCohomologyAndDuality","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exists_smooth_inward_deformation on manifolds (§2.2); the chain-level relative comparison quasiIso_smoothPairToSingular (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"naturality of relative integration and of the relative de Rham isomorphism under smooth maps of pairs and enlarging W","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the compact-source corollaries of §5.3: finitely many maps with C^k control, and compact sources with corners","state":"partial"}],"readme_sha":"8aa49fa0eaba55de346043065679b52fbb30d42159325667882f23e799662508","roadmap":"DeRhamCohomologyAndDuality","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: DeRhamCohomologyAndDuality

This file documents the status of the DeRhamCohomologyAndDuality roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the roadmap's main theorems are proved. They are exactness of `1`-forms with local primitives on simply connected manifolds, which completes Layer 1; the relative de Rham isomorphism in Layer 3; and relative parametric transversality on manifolds in Layer 5. Inward domination and the chain-level relative comparison in Layer 2 are still open, as are the compact-source corollaries of Layer 5. Layer 4 (fundamental classes) has not begun.

### Named results

- **The relative de Rham theorem.** Let `W` be an open subset of a Hausdorff σ-compact manifold `M` over a finite-dimensional model with corners. Then relative integration gives a linear isomorphism `H^n(M, W) ≃ Hⁿ(M, W; ℝ)` in every degree ([`relativeDeRhamEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Equiv.html#TauCeti.relativeDeRhamEquiv)). It is compatible with the connecting maps, signs included ([`relativeDeRhamHom_δ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/SingularCohomology.html#TauCeti.relativeDeRhamHom_δ)).
- **Global primitives on simply connected manifolds.** On a simply connected `C¹` manifold over any real model with corners, a `1`-form with local primitives has a global primitive. Completeness, the Hausdorff property and finite dimensionality are not needed ([`exists_isPrimitiveOn_univ_of_simplyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/SimplyConnected.html#TauCeti.exists_isPrimitiveOn_univ_of_simplyConnectedSpace)).
- **Parametric transversality relative to a closed set.** Take `C^n` maps `f`, `j` from boundaryless Lindelöf manifolds, above the Morse–Sard threshold, with `f` transverse to `j` wherever a cutoff `β ≥ 0` vanishes. Then `f + βp` is transverse to `j` everywhere for every `p` outside a Haar-null set ([`addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/RelativeTranslate.html#TauCeti.addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero)).
- **The monodromy integral.** A form with local primitives is integrated along continuous paths by lifting them to the covering space of primitives. The integral is invariant under homotopy rel endpoints ([`monodromyIntegral_eq_of_homotopic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Integration/Monodromy.html#TauCeti.monodromyIntegral_eq_of_homotopic)) and natural under differentiable maps ([`monodromyIntegral_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Integration/Monodromy.html#TauCeti.monodromyIntegral_mpullback)).
- **Smoothness of the inward semiflow.** A `C^m` field that is strictly inward to a convex set has a maximal forward semiflow that is jointly `C^m`, including at time `0` and along the boundary ([`Convex.contDiffOn_forwardSemiflow`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/InwardSemiflow/Smooth.html#Convex.contDiffOn_forwardSemiflow)).

### Notable definitions and infrastructure

- [`relativeDeRhamIntegration`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Integration.html#TauCeti.relativeDeRhamIntegration) is relative integration as a cochain map into the cocone of smooth cochains, and [it is a quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Equiv.html#TauCeti.quasiIso_relativeDeRhamIntegration). Its [evaluation formula](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/Integration.html#TauCeti.relativeSmoothCochainComplex.eval_relativeDeRhamIntegration_f_coord_symm) `∫_c α − ∫_{∂c} β` is the identity that Layer 4's local computation needs.
- [`IsTransverseAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Basic.html#TauCeti.IsTransverseAt) says that one map is transverse to another, which need not be an embedding. On normed spaces it agrees with regular incidence parameters, which is how the flat Haar-null theorem passes to manifolds.
- [`strictInwardTangentCone`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/StrictInward.html#TauCeti.strictInwardTangentCone) is the open cone of strictly inward tangent vectors on a manifold with corners. [Smooth fields valued in it exist](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/StrictInward.html#TauCeti.exists_contMDiffSection_mem_strictInwardTangentCone), which is the starting point for inward domination.

### Roadmap coverage

- **Layer 1** is done. The open-cover locality of local primitives and their pullbacks along differentiable maps were the last missing items, and both are now proved.
- **Layer 3** is done except for naturality. The complex and the connecting map (§3.1), relative integration (§3.2) and the bijectivity of the relative de Rham homomorphism (§3.3) are proved. No naturality of relative integration or of the isomorphism under smooth maps of open pairs or enlarging `W` was found.
- **Layer 2** is partial. §2.1, §2.3 (the transfer lemma) and §2.5 (relative approximation) are done. §2.2 is done in a convex model, and on manifolds only for the half-line. The manifold statement `exists_smooth_inward_deformation` is missing. The chain-level `quasiIso_smoothPairToSingular` of §2.4 is also missing, although a relative smoothing isomorphism on cohomology exists and Layer 3 uses it.
- **Layer 5** is done except for the two compact-source corollaries of §5.3.
- **Layer 4** is untouched. A nearby surface statement exists, [periods on the fundamental class of a closed oriented surface are minus integrals](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/FundamentalClass.html#TauCeti.closedFormHomologyPeriod_intFundamentalClass_eq_neg_integralTopForm), but not the roadmap's.

## The frontier

- **Integration against fundamental classes (§4.1)**: the relative de Rham isomorphism and the evaluation formula are now in place, so this layer can start. It needs three things: the compact formula `∫ η = ⟨deRhamHom [η], [N]_ℝ⟩`, the compact-support formula against `[N]_K`, and independence of `K`. The last of these depends on naturality of relative integration under maps of pairs, which has not been proved.
- **Naturality of the relative de Rham isomorphism (§§3.2–3.3)**: prove compatibility with smooth maps of open pairs, including enlarging `W`.
- **Inward domination (§2.2)**: assemble `exists_smooth_inward_deformation` on manifolds from the convex-model semiflow, the strictly inward field and the bounded-speed exhaustion. Only the half-line instance is proved.
- **The relative chain comparison (§2.4)**: state `quasiIso_smoothPairToSingular` as the roadmap gives it, with its naturality. Layer 3 no longer depends on it.
- **Compact-source transversality (§5.3)**: two corollaries remain, finitely many maps with `C^k`-small perturbations, and compact sources with corners. The second can use relative approximation and the manifold theorem, both of which are proved.
