<!--tauceti-status:v1 {"roadmap":"ShimuraVarieties","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"arithmeticity of Γ_a (0.1–0.4), finiteness of the plus double cosets, the X⁺ and analytic forms of the 0.5 decomposition, and 0.6","state":"partial"},{"id":"Layer 1","remaining":"complex analytic structure (1.2), holomorphy of level maps, translations and datum maps (1.3, 1.4, 1.6), and Hecke correspondences (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.1–3.4a and 3.5 onward, starting with R_an,exp","state":"partial"},{"id":"Layer 4","remaining":"the canonical-model condition (4.4) and everything after it except 4.9","state":"partial"},{"id":"Layer 5","remaining":"rational Siegel moduli (5.0) and 5.2 onward","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the Hasse norm and localization steps of 7.0f; 7.0b–7.0e and 7.0g onward","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6b8fb3a23ceb347ae280d6e23d165fbd80ab1433bb23a0692cff5fc9d322d58f","roadmap":"ShimuraVarieties","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: ShimuraVarieties

This file documents the status of the ShimuraVarieties roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Mumford–Tate groups, pure data with their main examples, special points and reflex norms are in place, reciprocity for torus data is proved at finite level, and the o-minimal foundations through definable choice are done. Layers 0, 1, 3, 4, 5 and 7 are each partly done. The complex structure on the tower, canonical models, the minimal compactification (Layer 2), Hodge- and abelian-type existence (Layer 6) and the arithmetic towers (Layer 8) have not begun.

### Named results

- **Finite-level reciprocity for torus data** — for an open level K, Gal(E^ab/E) has exactly one action on Sh_K(T,h) in which an open subgroup acts trivially and art_E(s) acts by [x,a] ↦ [x, r_h(s)a] ([`reciprocity_finite_action`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/Reciprocity/Torus.html#TauCeti.Shimura.reciprocity_finite_action)).
- **The CM reflex norm is the reflex norm of the CM torus datum** — for (Res_{E/ℚ}𝔾ₘ, h_Φ), the cocharacter reflex norm r_h agrees with N_Φ on points and on finite ideles ([`multiplicativeGroupPoints_mapDomain_torusReflexNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexNorm/CMType.html#TauCeti.CMType.multiplicativeGroupPoints_mapDomain_torusReflexNorm), [`multiplicativeGroupPoints_finiteIdelicReflexNorm_deligneHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexNorm/CMType.html#TauCeti.CMType.multiplicativeGroupPoints_finiteIdelicReflexNorm_deligneHom)).
- **Special points are those with toric Mumford–Tate group** — a point of a pure datum is special exactly when its Mumford–Tate group is a torus ([`isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/SpecialPair.html#TauCeti.Shimura.PureDatum.isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **The Mumford–Tate group fixes finitely many Hodge tensors** — for a polarizable rational Hodge structure V, MT(V) is the fixer in GL_V of finitely many Hodge tensors ([`exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/HodgeTensor.html#TauCeti.Hodge.HodgeStructureOn.exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq)).
- **The cell decomposition theorem** — finitely many definable sets are partitioned by one cell decomposition, on whose cells a given definable map is continuous. ([`exists_isCellDecomposition`](https://taucetiproject.org/docs/TauCeti/ModelTheory/OMinimal/Cell/Decomposition/Existence.html#TauCeti.OMinimalStructure.exists_isCellDecomposition)).

### Notable definitions and infrastructure

- **The pure Shimura datum** ([`PureDatum`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum)) has its category, products, adjoint quotients and weight cocharacter. The [Siegel datum](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Siegel.html#TauCeti.Shimura.PureDatum.siegel) on GSp₂ₘ is now available.
- **The analytic tower** ([`AnalyticPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/AnalyticPoints/Basic.html#TauCeti.Shimura.AnalyticPoints)) is K ↦ Sh_K as topological spaces. It splits into arithmetic quotients Γ_a\X and has right translation, maps induced by morphisms of data, and [proper](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/AnalyticPoints/LevelQuotient.html#TauCeti.Shimura.AnalyticPoints.isProperMap_levelMap) change-of-level maps with finite fibres.
- **The reflex norm of a special torus** ([`reflexNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexNorm.html#TauCeti.Shimura.reflexNorm)) is r_h = N_{E/ℚ} ∘ Res μ_h, with versions on ideles and finite ideles and [functoriality under morphisms of tori](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexNorm/Functoriality.html#TauCeti.Shimura.reflexNorm_comp).

### Roadmap coverage

- **Prerequisites.** §P.3a is complete. §P.1 has the Siegel datum and the weight with its rationality predicate. It still lacks the Hodge- and abelian-type predicates, the connected adjoint convention (C1)–(C3) and the PGL₂ check. §P.2 has a G(ℝ)-invariant complex structure on 𝔤/𝔨, but not its integrability, the Hermitian domains or the component set.
- **Layer 0 is partial.** It has the topological decomposition into Γ_a\X, but not the arithmeticity of Γ_a (§§0.1–0.4), the finiteness of the double cosets, the X⁺ and analytic forms of §0.5, or §0.6.
- **Layer 1 is partial.** §1.1 and the level category of §1.7 are done. The topological content of §§1.3, 1.4 and 1.6 is in place: finite proper level maps with the K/K′ orbit quotient, translation homeomorphisms and maps of data. Nothing is holomorphic, since §1.2 has not begun, and the Hecke correspondences of §1.5 are missing.
- **Layer 3 is partial.** §§3.4b–3.4e are done. §§3.1–3.4a and §3.5 onward have not begun.
- **Layer 4 is partial.** §§4.2, 4.3 and 4.9 are done. §4.1's geometric Artin map is supplied on finite ideles, with norm functoriality, by the class field theory lane's [`finiteIdeleArtinMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/IdeleClass/FiniteArtinMap.html#TauCeti.ClassFieldTheory.finiteIdeleArtinMap). The canonical-model condition (§4.4) and the rest of the layer have not begun.
- **Layer 5 is partial.** §5.1 is done. §5.0 and §5.2 onward have not begun.
- **Layer 7 is partial.** §7.0a is done. §7.0f has its H¹ computation for a quadratic torus, but not the Hasse norm and real-localization steps. The rest has not begun.
- **Layers 2, 6 and 8 are untouched.**

## The frontier

- **The canonical-model condition (§4.4).** The reciprocity law and the conjugate it prescribes at special points both exist. What remains is to state the condition for models over the reflex field, then build torus canonical models (§4.5).
- **Complex structure on X and on Sh_K (§P.2, §1.2).** What remains is integrability, the identification of components with Hermitian domains, and the analytic structure on Sh_K. The level maps, translations and maps of data already exist as continuous maps.
- **The Hodge-type predicate (§P.1).** The Siegel datum it needs now exists, removing the earlier blocker. The abelian-type predicate and (C1)–(C3) are also still to do.
- **Arithmetic stabilizers (Layer 0).** What remains is the arithmeticity and discreteness of Γ_a in the effective image, the finiteness of G(ℚ)₊\G(𝔸_f)/K, and the decomposition over components X⁺.
- **The o-minimal lane past §3.4e.** Next are the structure R_an,exp (§3.5a) and the definability results that feed Borel algebraicity (§§3.5b–3.7).
