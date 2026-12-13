<!--tauceti-status:v1 {"roadmap":"DeRhamCohomologyAndDuality","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the open-cover locality of having local primitives on manifolds (section 1.1)","state":"partial"},{"id":"Layer 2","remaining":"exists_smooth_inward_deformation on manifolds; the chain-level relative comparison quasiIso_smoothPairToSingular of section 2.4","state":"partial"},{"id":"Layer 3","remaining":"bijectivity of relativeDeRhamHom and its naturality under enlarging W (section 3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the compact-source corollaries of section 5.3: finitely many maps with C^k control, and compact sources with corners","state":"partial"}],"readme_sha":"8aa49fa0eaba55de346043065679b52fbb30d42159325667882f23e799662508","roadmap":"DeRhamCohomologyAndDuality","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DeRhamCohomologyAndDuality

This file documents the status of the DeRhamCohomologyAndDuality roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's main theorems are proved: exactness of `1`-forms with local primitives on simply connected manifolds (Layer 1), and relative parametric transversality on manifolds (Layer 5). Layers 2 and 3 are well under way, but their main theorems, inward domination and the relative de Rham isomorphism, are not yet proved. Layer 4 (fundamental classes) has not begun.

### Named results

- **Global primitives on simply connected manifolds.** On a simply connected `C¹` manifold over any real model with corners, a `1`-form with local primitives has a global primitive. Neither completeness, the Hausdorff property nor finite dimensionality is assumed ([`exists_isPrimitiveOn_univ_of_simplyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/SimplyConnected.html#TauCeti.exists_isPrimitiveOn_univ_of_simplyConnectedSpace)).
- **Parametric transversality relative to a closed set.** Let `f` and `j` be `C^n` maps from boundaryless Lindelöf manifolds over finite-dimensional models, above the Morse–Sard threshold, and let `f` be transverse to `j` wherever a cutoff `β ≥ 0` vanishes. Then `f + βp` is transverse to `j` everywhere for every `p` outside a Haar-null set ([`addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/RelativeTranslate.html#TauCeti.addHaar_setOf_not_forall_isTransverseAt_relativeTranslate_eq_zero)).
- **The monodromy integral.** Integration of a form with local primitives along continuous paths is defined by lifting to the covering space of primitives, and it is invariant under homotopy rel endpoints ([`monodromyIntegral_eq_of_homotopic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Integration/Monodromy.html#TauCeti.monodromyIntegral_eq_of_homotopic)). On a connected manifold, a global primitive exists exactly when all loop integrals vanish ([`exists_isPrimitiveOn_univ_iff_forall_monodromyIntegral_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Integration/Monodromy.html#TauCeti.exists_isPrimitiveOn_univ_iff_forall_monodromyIntegral_eq_zero)).
- **Smoothness of the inward semiflow.** A `C^m` field that is strictly inward to a convex set has a maximal forward semiflow that is jointly `C^m` on its whole domain, including at time `0` and along the boundary ([`Convex.contDiffOn_forwardSemiflow`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/InwardSemiflow/Smooth.html#Convex.contDiffOn_forwardSemiflow)).
- **Transfer of smooth-chain equivalences.** Suppose smooth maps `j`, `r` and a smooth homotopy from `j ∘ r` to the identity are given. Then a smoothing equivalence on the source transfers to one on the target ([`ContMDiff.smoothSingularChainHomotopyEquivOfRetract`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothSingular/Transfer/Basic.html#ContMDiff.smoothSingularChainHomotopyEquivOfRetract)).

### Notable definitions and infrastructure

- [`relativeDeRhamHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/SingularCohomology.html#TauCeti.relativeDeRhamHom) is the map `H^n(M, W) → Hⁿ(M, W; ℝ)` given by relative integration. It already [commutes with the connecting maps](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Relative/SingularCohomology.html#TauCeti.relativeDeRhamHom_δ), signs included, and with the maps to absolute cohomology. These are the squares a five-lemma proof needs.
- [`IsTransverseAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Basic.html#TauCeti.IsTransverseAt) is transversality of a map to a map, which need not be an embedding. It depends only on germs and is invariant under diffeomorphisms. On normed spaces it [agrees with regular incidence parameters](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Transversality/Basic.html#TauCeti.isRegularIncidenceParameter_iff_forall_isTransverseAt), which is how the flat Haar-null theorem passes to manifolds.
- [`strictInwardTangentCone`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/StrictInward.html#TauCeti.strictInwardTangentCone) is the open cone of strictly inward tangent vectors on a manifold with corners. [Smooth fields valued in it exist](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/StrictInward.html#TauCeti.exists_contMDiffSection_mem_strictInwardTangentCone), including [one with bounded speed along a proper exhaustion](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/Rescale.html#TauCeti.exists_isProperMap_mem_strictInwardTangentCone_abs_mvfderiv_le).

### Roadmap coverage

**Layer 1** is done except for one bullet of §1.1: checking local primitives on an open cover of a manifold. §§1.2–1.3, including the holomorphic case, are done.

**Layer 2** is partial:

- Done: §2.1, §2.3 (with the half-line and circle checks) and §2.5 (relative approximation).
- §2.2 is done in a convex model: existence, uniqueness, smoothness, interior entry, global existence and the quadratic deformation. The manifold statement `exists_smooth_inward_deformation` is missing.
- §2.4 is unclear. Layer 3 uses a relative smoothing isomorphism on cohomology, but the chain-level `quasiIso_smoothPairToSingular` is not established here.

**Layer 3** is partial:

- §3.1 is done: the complex, its functoriality, the descriptions in degrees `0` and `1`, and the connecting map.
- §3.2 has the cocone lift with its connecting-map sign, and relative integration.
- In §3.3 the homomorphism exists, but bijectivity and naturality under enlarging `W` do not.

**Layer 5** is done except for the two compact-source corollaries of §5.3. §§5.1–5.2 are done, as are the flat and manifold relative-perturbation theorems.

**Layer 4** is untouched.

## The frontier

- **The relative de Rham isomorphism (§3.3)**: show that `relativeDeRhamHom` is bijective, by the five lemma from the absolute de Rham theorem on `M` and on `W`. Both compatibility squares are already proved. Naturality under enlarging `W` is also still to come.
- **Inward domination (§2.2)**: assemble `exists_smooth_inward_deformation` on manifolds from the convex-model semiflow, the strictly inward field and the bounded-speed exhaustion. The half-line instance is already proved.
- **The relative chain comparison (§2.4)**: state `quasiIso_smoothPairToSingular` in the roadmap's form, together with naturality and the enlargement of `W`. A relative smoothing isomorphism on cohomology may already supply most of it.
- **Compact-source transversality (§5.3)**: the two remaining corollaries are finitely many maps with `C^k`-small perturbations, and compact sources with corners. The second needs relative approximation (done) and the manifold theorem (done).
- **Integration against fundamental classes (Layer 4)**: this needs §3.3, and cannot start until that is proved.
