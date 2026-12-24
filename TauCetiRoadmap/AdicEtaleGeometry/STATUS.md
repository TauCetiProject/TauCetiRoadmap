<!--tauceti-status:v1 {"roadmap":"AdicEtaleGeometry","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.4, pushout packaging in A0.2, glued associator/symmetry/unit in A0.7, base change of the analytic locus, rational clause of A0.6","state":"partial"},{"id":"Layer A1","remaining":"rational stability in A1.1, Elkik (A1.0.4-5), finite étale strong sheafiness, local-to-global, composition and base change, A1.4, A1.6 onward","state":"partial"},{"id":"Layer A2","remaining":"properness and valuative criteria in A2.1, smooth ball charts in A2.4, A2.5, the rest of A2.6, A2.7 onward","state":"partial"},{"id":"Layer A3","remaining":"pseudo-flatness and sheaves in A3.1; presentation transport, basic pieces and base change in A3.2","state":"partial"},{"id":"Layer A4","remaining":"levelwise base change and the canonical tower with its finite-subset presentation in A4.3; A4.4, A4.5, the completed tower in A4.7","state":"partial"}],"readme_sha":"977e910147deda7ac8ed9b32cceaf0f9d173c67b6e8b3452d0e8a5a6a9d0315f","roadmap":"AdicEtaleGeometry","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: AdicEtaleGeometry

This file documents the status of the AdicEtaleGeometry roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has started and none is finished. A4's algebra is furthest along. The torsor tower exists, its group is Galois, its tensor square is identified, and every finite étale algebra splits at a finite level, so only base change and the canonical tower remain in A4.3. A1 has strongly sheafy rings and open étale morphisms. Still to come: stability of étale morphisms, Elkik's theorem, the sites, uniform completion and the completed tower.

### Named results

- **Existence of the finite étale torsor tower**: every commutative ring has a directed system of finite étale torsors whose colimit has no nonsplit finite étale covers ([`nonempty_tower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Basic.html#TauCeti.FiniteEtaleTorsorTower.nonempty_tower)).
- **Finite étale algebras split at a finite level**: for any tower over `A` and any finite étale `A`-algebra `S`, some level `A_i` makes `A_i ⊗_A S` totally split ([`exists_level_totallySplit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.exists_level_totallySplit)).
- **The tower's group is a Galois group**: over a nonzero base, the profinite limit of the level groups acts faithfully on the colimit `A_∞`, with open stabilisers and invariants exactly the base ([`isGaloisGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Action.html#TauCeti.FiniteEtaleTorsorTower.isGaloisGroup)).
- **The tensor square of the tower**: `A_∞ ⊗_A A_∞` is the ring of locally constant functions from the limit group to `A_∞`, by `a ⊗ b ↦ (g ↦ a · g•b)` ([`colimTensorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/TensorProduct.html#TauCeti.FiniteEtaleTorsorTower.colimTensorEquiv)).
- **Étale morphisms are open**: an étale morphism of analytic adic spaces, in Kedlaya and Liu's sense, maps open sets to open sets ([`IsEtaleLocalDescription.isOpenMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/OpenMap.html#TauCeti.AdicSpace.IsEtaleLocalDescription.isOpenMap)).

### Notable definitions and infrastructure

- **Étale morphisms of analytic adic spaces** ([`IsEtaleLocalDescription`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale.html#TauCeti.AdicSpace.IsEtaleLocalDescription)) are defined locally as an open immersion, then a finite étale map, then an open immersion. The notion is local and has unique infinitesimal lifting.
- **Strongly sheafy rings** ([`IsStronglySheafy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/StronglySheafy.html#TauCeti.Huber.IsStronglySheafy)) are the Huber rings over which finite étale geometry is expected to behave. The class contains strongly noetherian and stably sheafy rings, and [locally noetherian analytic spaces are locally strongly sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyStronglySheafy.html#TauCeti.AdicSpace.IsLocallyNoetherianAnalytic.isLocallyStronglySheafy).
- **Standard étale presentations** ([`StandardEtalePresentation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/StandardEtale/Basic.html#TauCeti.Huber.StandardEtalePresentation)) present a complete Huber algebra as `A⟨T₁, …, T_N⟩` modulo `N` integral equations with boundedly invertible Jacobian.

### Roadmap coverage

- **A0 is partial.** It has the analytic locus, the chart identification of fibre products, and the affinoid associator, unitor and symmetry. A0.2 has the universal property of the uniform completed tensor product but not its pushout packaging. Still missing: pullback along rational open immersions (A0.4), the glued coherence isomorphisms, base change of the analytic locus, and the rational clause of A0.6.
- **A1 is partial.** A1.0.0 to A1.0.3, A1.2a and the basic theory of finite étale and étale morphisms are done. A1.1 lacks only stability under rational localisation, rational descent and restriction to open subspaces. Still open: A1.0.3a, Elkik's theorem (A1.0.4, A1.0.5), strong sheafiness of finite étale algebras, the local-to-global theorem, and composition and base change of étale morphisms. Openness gives only clause (i) of A1.5's openness target. A1.4 and A1.6 onward are untouched.
- **A2 is partial.** A2.2 and A2.3 have polydiscs, tori and the two-torus cover. A2.1 has [separated morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Separated.html#TauCeti.AdicSpace.IsSeparated) with closed diagonal, but no properness and no valuative criteria. A2.6 has the dimension of the adic spectrum of a field. A2.4 has only formal smoothness of Huber-pair morphisms. A2.5 and A2.7 onward are untouched.
- **A3 is partial.** A3.1 reaches stable pseudocoherence, without pseudo-flatness or sheaves. A3.2 has the presentations, but not their transport under perturbation or the rational, finite étale and base-changed pieces.
- **A4 is partial.** A4.2 and A4.2a are done. A4.3 has the tower, its Galois action, the tensor square, level splitting, and a colimit that is [faithfully flat](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.faithfullyFlat_colim) and ind-étale. It lacks the tower's levelwise base change and the canonical tower with its finite-subset presentation. A4.7 has its first target. A4.4 and A4.5 are untouched.

## The frontier

- **Finishing the tower (A4.3).** Levelwise base change, which should follow from the general [base change of finite étale torsors](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Basic.html#TauCeti.Algebra.IsFiniteEtaleTorsor.baseChange), and the canonical tower `FiniteEtaleTorsorTower.canonical` with its `FiniteSubsetPresentation`.
- **Stability of étale morphisms (A1.5).** Composition, base change, cancellation and the diagonal. Then the local-to-global theorem, which waits on strong sheafiness of finite étale algebras (A1.2).
- **Rational stability of strong sheafiness (A1.1).** Rational localisations of strongly sheafy rings are strongly sheafy, rational descent holds, and open subspaces of locally strongly sheafy spaces are locally strongly sheafy.
- **Basic standard étale pieces (A3.2).** Transport of presentations under small perturbations, and presentations of rational localisations, finite étale algebras and their base changes.
- **Elkik's approximation theorem (A1.0.4, A1.0.5).** The Jacobian ideal and the Newton steps are in place, but the theorem and invariance under henselian completion are not.
