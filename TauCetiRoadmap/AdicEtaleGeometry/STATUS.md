<!--tauceti-status:v1 {"roadmap":"AdicEtaleGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.2, A0.4, base change of the analytic locus, glued associator/symmetry/unit in A0.7, rational clause of A0.6","state":"partial"},{"id":"Layer A1","remaining":"A1.0.3a, Elkik in A1.0.4 and A1.0.5, A1.1 stability, strong sheafiness in A1.2, local-to-global in A1.3, A1.4 onward","state":"partial"},{"id":"Layer A2","remaining":"A2.1, A2.4, A2.5, the rest of A2.6, and A2.7 onward","state":"partial"},{"id":"Layer A3","remaining":"pseudo-flatness and sheaves in A3.1; presentation transport, basic pieces and base change in A3.2","state":"partial"},{"id":"Layer A4","remaining":"tensor-square, faithful flatness and base change of the tower in A4.3; A4.4, A4.5, the completed tower in A4.7","state":"partial"}],"readme_sha":"a7af882f268f448293f4d6ff99cdb54c78e1d24da9b4d77928644617288d9e35","roadmap":"AdicEtaleGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: AdicEtaleGeometry

This file documents the status of the AdicEtaleGeometry roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun and none is finished. The algebra of A4 is now mostly in place through the torsor tower itself, and A1 and A3 have their central definitions: étale morphisms of adic spaces and standard étale presentations. Their stability theorems, Elkik's theorem, the sites and the completed tower have not begun.

### Named results

- **Existence of the finite étale torsor tower** — every commutative ring has a directed system of finite étale torsors whose colimit has no nonsplit finite étale covers ([`nonempty_tower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Basic.html#TauCeti.FiniteEtaleTorsorTower.nonempty_tower)).
- **The tower's group is a Galois group** — over a nonzero base, the profinite limit of the level groups acts faithfully on the colimit, with open stabilisers and invariants exactly the base ([`isGaloisGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Tower/Action.html#TauCeti.FiniteEtaleTorsorTower.isGaloisGroup)).
- **The splitting torsor** — every finite étale algebra over a commutative ring becomes totally split over some finite étale `S_n`-torsor, the ring-theoretic Galois closure ([`exists_perm_isFiniteEtaleTorsor_isTotallySplit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Splitting.html#TauCeti.Algebra.exists_perm_isFiniteEtaleTorsor_isTotallySplit)).
- **Morphisms into an affinoid** — Huber's Proposition 2.1(ii): morphisms from an adic space `X` to `Spa(A, A⁺)` are the continuous ring maps `A → 𝒪_X(X)` carrying `A⁺` into integral sections ([`homSpaEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Affinoid/Hom/Spa.html#TauCeti.AdicSpace.homSpaEquiv)).
- **The multivariable Newton–Hensel lemma for restricted power series** — a system of `N` integral restricted series in `N` variables with a `ϖ^k`-boundedly invertible Jacobian and a sufficiently good approximate zero has a unique nearby zero ([`existsUnique_weightedEval_tateSeries_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/WeightedRestrictedSeries/TateSeries/Newton.html#TauCeti.Huber.existsUnique_weightedEval_tateSeries_eq_zero)).

### Notable definitions and infrastructure

- **Étale morphisms of analytic adic spaces** ([`IsEtaleLocalDescription`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Etale.html#TauCeti.AdicSpace.IsEtaleLocalDescription)) are, locally on the source, an open immersion followed by a finite étale map and an open immersion. Open immersions and finite étale maps are étale, the notion is local on source and target, and it has unique infinitesimal lifting along square-zero quotients.
- **Standard étale presentations** ([`StandardEtalePresentation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/StandardEtale/Basic.html#TauCeti.Huber.StandardEtalePresentation)) present a complete Huber algebra as `A⟨T₁, …, T_N⟩` modulo the closure of `N` integral equations with boundedly invertible Jacobian, and can be put in explicit-inverse form.
- **Finite étale morphisms of adic spaces** ([`AdicSpace.IsFiniteEtale`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Finite/Etale.html#TauCeti.AdicSpace.IsFiniteEtale)) are, locally on the target, `Spa` of a finite étale Huber pair over a Tate affinoid. They are finite, with finite fibres and clopen image.

### Roadmap coverage

- **A0 is partial.** A0.8 is done apart from base change of the analytic locus. A0.6 has its chart identification without the rational-localisation clause. A0.7 now has the associator, right unitor and symmetry on affinoid charts, but not the isomorphisms of glued fibre products. A0.2 and A0.4 are untouched apart from a dual-numbers check.
- **A1 is partial.** A1.0.0 to A1.0.3 are done; A1.0.3a, Elkik's theorem (A1.0.4) and A1.0.5 are missing. A1.1's stability package and A1.2's strong sheafiness are not established. A1.3 now has both finite étale and étale morphisms with their basic properties, but not the local-to-global theorem. A1.4 onward is untouched, including composition and base change.
- **A2 is partial.** A2.2 and A2.3 have polydiscs, tori and the two-torus cover. A2.6 has the dimension of the adic spectrum of a field. A2.1, A2.4, A2.5 and A2.7 onward are untouched.
- **A3 is partial.** A3.1 has the module theory up to stable pseudocoherence, without pseudo-flatness or sheaves. A3.2 has the Newton lemma with functoriality, perturbation automorphisms and the presentations themselves, but not transport of presentations or presentations of the basic pieces.
- **A4 is partial.** A4.2 and A4.2a are done. A4.3 has the splitting torsor and the tower with its Galois action, but not the tensor-square identification, faithful flatness of the colimit or base change. The first target of A4.7 is done; A4.4, A4.5 and the completed tower are untouched.

## The frontier

- **Completing the tower (A4.3).** Prove that every finite étale algebra splits at some level, that `A_∞ ⊗_A A_∞` is the locally constant functions on the group, faithful flatness of `A_∞`, base change, and the canonical tower.
- **Stability of étale morphisms (A1.3 to A1.5).** Composition, base change, cancellation, openness and the diagonal; then the local-to-global theorem over strongly sheafy affinoids, which waits on strong sheafiness of finite étale algebras (A1.2).
- **Basic standard étale pieces (A3.2).** Transport of presentations under small perturbations, presentations of rational localisations, finite étale algebras and their composites, and base change.
- **Elkik's approximation theorem (A1.0.4, A1.0.5).** Théorèmes 2 and 2 bis, then invariance of finite étale algebras under henselian completion.
- **Fibre products (A0).** The glued associator, symmetry and unit isomorphisms, base change of the analytic locus, the rational clause of chart independence, and pullback along rational open immersions (A0.4).
