<!--tauceti-status:v1 {"roadmap":"AdicEtaleGeometry","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.4, pushout packaging in A0.2, glued coherence isomorphisms in A0.7, base change of the analytic locus, rational clause of A0.6","state":"partial"},{"id":"Layer A1","remaining":"composition in A1.5, strong sheafiness under rational localisation (A1.1), Elkik (A1.0.4-5), Yoneda-adic spaces in A1.16, A1.4, the sites A1.6 onward","state":"partial"},{"id":"Layer A2","remaining":"valuative criteria, composition and base change in A2.1, smooth ball charts in A2.4, A2.5, the local-ring criterion in A2.6, A2.7 onward","state":"partial"},{"id":"Layer A3","remaining":"pseudoflatness of pro-projective modules and rational localisations, and sheaves, in A3.1; rational subsets of presented pairs in A3.2(d)","state":"partial"},{"id":"Layer A4","remaining":"levelwise tower base change in A4.3; self-product, invariance and descent in A4.5; A4.4; the completed tower in A4.7","state":"partial"}],"readme_sha":"977e910147deda7ac8ed9b32cceaf0f9d173c67b6e8b3452d0e8a5a6a9d0315f","roadmap":"AdicEtaleGeometry","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: AdicEtaleGeometry

This file documents the status of the AdicEtaleGeometry roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has started and none is finished. A4's torsor tower and its completed pair are built, but levelwise base change and the finite étale data of the completion are still missing. A1's étale stability theory lacks only composition and holds only over locally stably sheafy spaces. A1.16's Yoneda-adic framework has its rational site and sheafified spectra, but no Yoneda-adic spaces yet. Elkik's theorem is not proved, and the étale sites and A4.4 have not begun.

### Named results

- **Finite étale algebras split at a finite level**: for any tower over `A` and any finite étale `A`-algebra `S`, some level `A_i` makes `A_i ⊗_A S` totally split ([`exists_level_totallySplit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.exists_level_totallySplit)).
- **The tower's group is a Galois group**: over a nonzero base, the profinite limit of the level groups acts faithfully on the colimit `A_∞`, with open stabilisers, and its invariants are exactly the base ([`isGaloisGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Action.html#TauCeti.FiniteEtaleTorsorTower.isGaloisGroup)).
- **Base change of étale morphisms**: an étale morphism pulled back to a locally stably sheafy adic space is étale, and the fibre product exists. The diagonal is an open immersion ([`of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/Etale.html#TauCeti.AdicSpace.IsEtaleLocalDescription.of_isPullback), [`isOpenImmersion_diagonal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale/Diagonal.html#TauCeti.AdicSpace.IsEtaleLocalDescription.isOpenImmersion_diagonal)).
- **Standard étale presentations compose**: a presentation of `(C, C⁺)` over `(A, A⁺)` followed by one of `(D, D⁺)` over `(C, C⁺)` gives one of `(D, D⁺)` over `(A, A⁺)`. This joins the existing presentations of [finite étale algebras](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/StandardEtale/FiniteEtale.html#TauCeti.Huber.StandardEtalePresentation.nonempty_of_finite_etale) and rational localisations ([`nonempty_of_comp`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/StandardEtale/Composite.html#TauCeti.Huber.StandardEtalePresentation.nonempty_of_comp)).
- **Rational localisation preserves sheafiness**: if `A` is a sheafy Tate ring, so is every completed rational localisation `A⟨T/s⟩`. One plus ring already decides sheafiness ([`isSheafyRing_completion_locTopology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/Rational/PlusIndependence.html#TauCeti.Huber.PairOfDefinition.isSheafyRing_completion_locTopology), [`isSheafyRing_iff_isSheafyForEveryPresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/Rational/PlusIndependence.html#TauCeti.Huber.isSheafyRing_iff_isSheafyForEveryPresentation)).

### Notable definitions and infrastructure

- **Étale morphisms of analytic adic spaces** ([`IsEtaleLocalDescription`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale/Basic.html#TauCeti.AdicSpace.IsEtaleLocalDescription)) follow Kedlaya and Liu: locally an open immersion, then a finite étale map, then an open immersion. They are [open](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/OpenMap.html#TauCeti.AdicSpace.IsEtaleLocalDescription.isOpenMap).
- **The rational topology on complete Huber pairs** ([`rationalTopology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Localization/RationalSite.html#TauCeti.CompleteSeparatedHuberPairCat.rationalTopology)) is generated by finite coverings by rational localisations, for morphisms that need not be adic. Its sheafified representables [`spaY`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Yoneda/Spectrum.html#TauCeti.YonedaAdicSpace.spaY) are the affinoids from which Yoneda-adic spaces are to be glued.
- **The completed tower pair** ([`completion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/FiniteEtaleTorsorTower/Completion.html#TauCeti.FiniteEtaleTorsorTower.completion)) `(Â_∞, Â_∞⁺)` is the uniformization of the colimit pair. It has a continuous action of the limit group and the expected universal property.

### Roadmap coverage

- **A0 is partial.** Still missing: pullback along rational open immersions (A0.4), pushout packaging in A0.2, the glued coherence isomorphisms, base change of the analytic locus, and the rational clause of A0.6.
- **A1 is partial.** A1.0.0 to A1.0.3, A1.2a, the basic theory of finite étale and étale morphisms, and strongly sheafy rings are done. A1.5 has everything except composition. Still open:
  - stability of strong sheafiness under rational localisation (A1.1), although plain sheafiness is now stable;
  - Elkik's theorem (A1.0.4, A1.0.5);
  - strong sheafiness of finite étale algebras;
  - the local-to-global theorem.

  A1.16 has its rational site and sheafified spectra. A1.11 has the [transfinite filtration of profinite groups](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Category/ProfiniteGrp/Filtration.html#ProfiniteGrp.exists_transfiniteFiltration). The sites of A1.6 and the rest of A1.7 onward are untouched.
- **A2 is partial.** A2.2 and A2.3 have polydiscs and tori. A2.1 lacks valuative criteria, composition and base change. A2.6 has pure dimension and [classical stalk dimensions of affinoids](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/KrullDimension.html#TauCeti.AffinoidSubdomain.ringKrullDim_stalk), but not the local-ring criterion for pure dimension. A2.4 has only formal smoothness. A2.5 and A2.7 onward are untouched.
- **A3 is partial.** A3.1 reaches stable pseudocoherence and the definition of [pseudoflatness](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/ModuleTopology/PseudoFlat.html#TauCeti.Huber.IsPseudoFlat). It does not yet have pseudoflatness of pro-projective modules or rational localisations, nor the sheaves. A3.2 lacks only clause (d) of its basic-pieces target, the presentations of rational subsets of a presented pair.
- **A4 is partial.** A4.2 and A4.2a are done, and A4.3 is done except levelwise base change. A4.5 has the completed pair but not the self-product, invariance or descent. A4.7 has orbits of torsor spectra, and A4.4 is untouched.

## The frontier

- **Rational subsets of presented pairs (A3.2(d)).** This should follow from [`ofRational`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/StandardEtale/RationalLocalization.html#TauCeti.Huber.StandardEtalePresentation.ofRational) over `C` and the new composite theorem.
- **Levelwise base change of the tower (A4.3).** This is the levelwise case of the existing [base change of finite étale torsors](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Basic.html#TauCeti.Algebra.IsFiniteEtaleTorsor.baseChange).
- **Yoneda-adic spaces (A1.16).** Still to come: open subsheaves and open immersions, the predicate of being Yoneda-adic, global functions, and the criterion that `𝒪` is a rational sheaf at a complete Tate pair exactly when the pair is sheafy.
- **Strong sheafiness under rational localisation (A1.1).** Only the trivial-denominator case [`A⟨T/1⟩`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/StronglySheafy.html#TauCeti.Huber.PairOfDefinition.isStronglySheafy_completion_locTopology_denom_one) is in. Rational descent is also missing.
- **The uniform self-product and finite étale invariance along the completed tower (A4.5).** This needs A1.0.5's completion theorem, and hence Elkik.
