<!--tauceti-status:v1 {"roadmap":"AdicEtaleGeometry","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.4, pushout packaging in A0.2, glued coherence isomorphisms in A0.7, base change of the analytic locus, rational clause of A0.6","state":"partial"},{"id":"Layer A1","remaining":"composition in A1.5 and strongly sheafy generality, rational stability in A1.1, Elkik (A1.0.4-5), finite étale strong sheafiness, local-to-global, A1.4, A1.6 onward","state":"partial"},{"id":"Layer A2","remaining":"valuative criteria, composition and base change in A2.1, smooth ball charts in A2.4, A2.5, the rest of A2.6, A2.7 onward","state":"partial"},{"id":"Layer A3","remaining":"pseudo-flatness and sheaves in A3.1; presentation transport, basic pieces and base change in A3.2","state":"partial"},{"id":"Layer A4","remaining":"levelwise tower base change in A4.3; completion, self-product, invariance and descent in A4.5; A4.4; the completed tower in A4.7","state":"partial"}],"readme_sha":"977e910147deda7ac8ed9b32cceaf0f9d173c67b6e8b3452d0e8a5a6a9d0315f","roadmap":"AdicEtaleGeometry","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: AdicEtaleGeometry

This file documents the status of the AdicEtaleGeometry roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has started and none is finished. A4.3's tower lacks only levelwise base change, and A4.5 has the colimit pair but not its completion. A1's étale stability theory is in place except for composition, though only over locally stably sheafy spaces. Elkik's theorem is not proved, and the étale sites and A4.4 have not begun.

### Named results

- **Finite étale algebras split at a finite level**: for any tower over `A` and any finite étale `A`-algebra `S`, some level `A_i` makes `A_i ⊗_A S` totally split ([`exists_level_totallySplit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.exists_level_totallySplit)).
- **The tower's group is a Galois group**: over a nonzero base, the profinite limit of the level groups acts faithfully on the colimit `A_∞`, with open stabilisers, and its invariants are exactly the base ([`isGaloisGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Action.html#TauCeti.FiniteEtaleTorsorTower.isGaloisGroup)).
- **The tensor square of the tower**: `A_∞ ⊗_A A_∞` is the ring of locally constant functions from the limit group to `A_∞`, via `a ⊗ b ↦ (g ↦ a · g•b)` ([`colimTensorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/TensorProduct.html#TauCeti.FiniteEtaleTorsorTower.colimTensorEquiv)).
- **Base change of étale morphisms**: an étale morphism pulled back to a locally stably sheafy adic space is étale, and the fibre product exists ([`of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/Etale.html#TauCeti.AdicSpace.IsEtaleLocalDescription.of_isPullback); finite étale: [`IsFiniteEtale.of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/FiniteEtale.html#TauCeti.AdicSpace.IsFiniteEtale.of_isPullback)).
- **The étale diagonal is an open immersion**: if `X → S` is étale and `X` is locally stably sheafy, its diagonal is an open immersion, closed too in the finite étale case; equalisers and cancellation follow ([`isOpenImmersion_diagonal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale/Diagonal.html#TauCeti.AdicSpace.IsEtaleLocalDescription.isOpenImmersion_diagonal)).

### Notable definitions and infrastructure

- **Étale morphisms of analytic adic spaces** ([`IsEtaleLocalDescription`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale.html#TauCeti.AdicSpace.IsEtaleLocalDescription)) follow Kedlaya and Liu: locally an open immersion, then a finite étale map, then an open immersion. They are [open](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/OpenMap.html#TauCeti.AdicSpace.IsEtaleLocalDescription.isOpenMap).
- **The canonical torsor tower** ([`canonical`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Canonical.html#TauCeti.FiniteEtaleTorsorTower.canonical)) is indexed by finite sets of representatives of finite étale algebras and keeps its presentation.
- **The colimit Huber pair of a tower** ([`colimPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/FiniteEtaleTorsorTower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.colimPair)) is a [uniform](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/FiniteEtaleTorsorTower/Colimit.html#TauCeti.FiniteEtaleTorsorTower.isUniform_colim) Tate pair over a Tate base with continuous group action and a universal property for maps into uniform pairs; its completion will be `(Â_∞, Â_∞⁺)`.

### Roadmap coverage

- **A0 is partial.** It has the analytic locus, the chart identification of fibre products, and the affinoid coherence isomorphisms. Still missing: pullback along rational open immersions (A0.4), pushout packaging in A0.2, the glued coherence isomorphisms, base change of the analytic locus, and the rational clause of A0.6.
- **A1 is partial.** A1.0.0 to A1.0.3, A1.2a, the basic theory of finite étale and étale morphisms, and [strongly sheafy rings](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/StronglySheafy.html#TauCeti.Huber.IsStronglySheafy) are done. A1.5 has base change, the diagonal, equalisers, sections, cancellation and clause (i) of openness, all over locally stably sheafy spaces. Composition and the rest of openness are not proved. Still open elsewhere in A1: rational stability in A1.1, A1.0.3a, Elkik's theorem (A1.0.4, A1.0.5), strong sheafiness of finite étale algebras, and the local-to-global theorem. A1.4 and A1.6 onward are untouched.
- **A2 is partial.** A2.2 and A2.3 have polydiscs, tori and the two-torus cover. A2.1 has separated, [proper](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Proper.html#TauCeti.AdicSpace.IsProper) and partially proper morphisms in Huber's sense, with proper implying partially proper, but no valuative criteria, composition or base change. A2.6 has the dimension of the adic spectrum of a field, and A2.4 only formal smoothness. A2.5 and A2.7 onward are untouched.
- **A3 is partial.** A3.1 reaches stable pseudocoherence, without pseudo-flatness or sheaves. A3.2 has the presentations, but not their transport under perturbation or the rational, finite étale and base-changed pieces.
- **A4 is partial.** A4.2 and A4.2a are done. A4.3 is done except levelwise base change of the tower. A4.5 has the colimit pair (b) and its continuous action, but not the completion, the self-product, invariance or descent. A4.7 has its first target, orbits of torsor spectra. A4.4 is untouched.

## The frontier

- **Levelwise base change of the tower (A4.3).** This is the levelwise case of the existing [base change of finite étale torsors](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Basic.html#TauCeti.Algebra.IsFiniteEtaleTorsor.baseChange).
- **The completed tower pair (A4.5).** Complete the colimit pair, extend the action, and prove the universal property for complete Hausdorff targets; then the uniform tensor square.
- **Composition of étale morphisms (A1.5).** The remaining stability statement; the existing results also need generalising from locally stably to locally strongly sheafy spaces.
- **Rational stability of strong sheafiness (A1.1).** Rational localisations of strongly sheafy rings, rational descent, and open subspaces; this feeds A1.2's local-to-global theorem.
- **Elkik's approximation theorem (A1.0.4, A1.0.5).** The Jacobian ideal, the Newton steps and the `(t, I)`-adic topology on `R[1/t]` are in place. The theorem itself and invariance under henselian completion are not.
