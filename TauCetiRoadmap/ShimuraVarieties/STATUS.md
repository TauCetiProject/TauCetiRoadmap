<!--tauceti-status:v1 {"roadmap":"ShimuraVarieties","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"arithmeticity of Γ_a (0.1–0.4), finiteness of the plus double cosets, the X⁺ and analytic forms of the 0.5 decomposition, and 0.6","state":"partial"},{"id":"Layer 1","remaining":"complex analytic structure of the tower (1.2) and holomorphy of level maps, translations, Hecke correspondences and datum maps (1.3–1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"definability bridge and definable left inverses in 3.4b; CAD comparison in 3.4c; 3.4d onward","state":"partial"},{"id":"Layer 4","remaining":"4.1 and 4.3 onward, including reciprocity and the canonical-model condition","state":"partial"},{"id":"Layer 5","remaining":"comparison of the CM torus datum's reflex norm with N_Φ in 5.1; then 5.0 and 5.2 onward","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.0b onward, starting with the Taniyama extension","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6b8fb3a23ceb347ae280d6e23d165fbd80ab1433bb23a0692cff5fc9d322d58f","roadmap":"ShimuraVarieties","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: ShimuraVarieties

This file documents the status of the ShimuraVarieties roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The datum-level prerequisites are mostly in place. The Mumford–Tate theory of §P.3a is complete, and the pure datum has its category, products, adjoint data, special points, reflex field and basic examples. Layer 1 has its topological tower, and Layers 0, 3, 4, 5 and 7 are each partly done. The minimal compactification (Layer 2), Hodge- and abelian-type existence (Layer 6) and the arithmetic towers (Layer 8) have not begun.

### Named results

- **Special points are those with toric Mumford–Tate group.** A point of a pure datum is special exactly when its Mumford–Tate group is a torus ([`isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/SpecialPair.html#TauCeti.Shimura.PureDatum.isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **The Mumford–Tate group fixes finitely many Hodge tensors.** For a polarizable rational Hodge structure V, MT(V) is the fixer in GL_V of finitely many Hodge tensors ([`exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/HodgeTensor.html#TauCeti.Hodge.HodgeStructureOn.exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq)).
- **Milne's product formula for the CM reflex norm (Proposition 1.26).** If k ⊆ ℂ contains every φ(E), then N_{k,Φ} is the product over Φ of φ⁻¹ ∘ Nm_{k/φ(E)}. This holds on elements and on fractional ideals ([`idealReflexNorm_apply_eq_finprod_relNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Ideal/Embedding.html#TauCeti.CMType.idealReflexNorm_apply_eq_finprod_relNorm)).
- **The analytic points as arithmetic quotients.** For an open level K, Sh_K(G,X) is homeomorphic to the disjoint union of the quotients Γ_a\X over the double cosets, where Γ_a = G(ℚ) ∩ aKa⁻¹ ([`sigmaFiberHomeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/AnalyticPoints/DoubleCosetFiber.html#TauCeti.Shimura.AnalyticPoints.sigmaFiberHomeomorph)).
- **The cell decomposition theorem.** Finitely many definable sets are partitioned by one cell decomposition, and a definable map is continuous on the cells of a suitable one. It rests on the monotonicity theorem ([`exists_isCellDecomposition`](https://taucetiproject.org/docs/TauCeti/ModelTheory/OMinimal/Cell/Decomposition/Existence.html#TauCeti.OMinimalStructure.exists_isCellDecomposition), [`exists_isCellDecomposition_continuousOn`](https://taucetiproject.org/docs/TauCeti/ModelTheory/OMinimal/Cell/Decomposition/Existence.html#TauCeti.OMinimalStructure.exists_isCellDecomposition_continuousOn)).

### Notable definitions and infrastructure

- **The pure Shimura datum** ([`PureDatum`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum)) is a reductive rational group with a full real conjugacy class satisfying SV1–SV3. The datum has a category of morphisms, [products](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Product.html#TauCeti.Shimura.PureDatum.prod) and adjoint quotients.
- **The analytic tower** ([`AnalyticPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/AnalyticPoints/Basic.html#TauCeti.Shimura.AnalyticPoints), [`analyticTowerTranslation`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/AnalyticPoints/Tower.html#TauCeti.Shimura.PureDatum.analyticTowerTranslation)) is the functor K ↦ Sh_K from compact open levels to spaces, with change of level and right translation by G(𝔸_f) acting as a right action.
- **The reflex norm of a special torus** ([`reflexNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexNorm.html#TauCeti.Shimura.reflexNorm)) is r_h = N_{E/ℚ} ∘ Res μ_h. It has a universal property and a continuous version on finite ideles that is trivial on principal ideles.

### Roadmap coverage

- **Prerequisites.** §P.3a is complete. §P.1 lacks the Hodge- and abelian-type predicates, the connected adjoint convention (C1)–(C3) and the PGL₂ check. In §P.2 the tangent model 𝔤/𝔨 has a G(ℝ)-invariant [complex structure](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/TangentSpace.html#TauCeti.DeligneTorus.HasShimuraAdjointHodgeTypes.almostComplexStructure). Integrability, the Hermitian domains and the component set are not there. §P.3 has the reflex field and the Gaussian-torus check, but no Siegel datum in the tree index.
- **Layer 0 is partial.** It has the topological decomposition above, but not the arithmeticity of Γ_a (§§0.1–0.4), the finiteness of the double cosets, or the X⁺ and analytic forms of §0.5.
- **Layer 1 is partial.** §1.1 is in place, and so are the levels and their conjugation from §1.7. Right translation exists only as a homeomorphism. §1.2 onward has not begun.
- **Layer 3 is partial.** §3.4b lacks the first-order definability bridge and definable left inverses. §3.4c is done except for the comparison with cylindrical algebraic decompositions. §3.4d onward has not begun.
- **Layer 4 is partial.** §4.2 is in place, and the rest has not begun.
- **Layer 5 is partial.** §5.1 is done except for the comparison of the CM torus datum's reflex norm with N_Φ. §5.0 and §5.2 onward have not begun.
- **Layer 7 is partial.** §7.0a is done: the [Serre protorus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SerreTorus/Protorus.html#TauCeti.SerreProtorus.protorus) has its universal cocharacter and finite-level factorization. §7.0b onward has not begun.
- **Layers 2, 6 and 8 are untouched.**

## The frontier

- **The CM reflex-norm comparison (§5.1).** Both sides now exist: the reflex norm of the [CM torus datum](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/CMType.html#TauCeti.CMType.shimuraDatum) and N_Φ. What remains is to prove that they agree as morphisms of tori and on finite ideles.
- **Complex structure on X and on Sh_K (§P.2, §1.2).** The next steps are integrability, the identification of components with Hermitian symmetric domains, and then the analytic structure on Sh_K. That structure is what makes the existing level maps and translations holomorphic.
- **Arithmetic stabilizers (Layer 0).** What remains is the arithmeticity and discreteness of Γ_a in the effective image, the finiteness of G(ℚ)₊\G(𝔸_f)/K, and the decomposition over components X⁺.
- **The rest of §P.1.** The Hodge- and abelian-type predicates are still missing, and the first needs a Siegel datum. The convention (C1)–(C3) is also missing.
- **O-minimal foundations (§§3.4b–3.4d).** What remains is the CAD comparison, the first-order definability bridge, definable left inverses, and then definable dimension.
