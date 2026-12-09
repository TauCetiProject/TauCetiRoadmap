<!--tauceti-status:v1 {"roadmap":"RootSystemsPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the even-A reversal realization (3.2), transporting realizations along component cycles (3.3), and general_fold (3.4)","state":"partial"},{"id":"Layer 4","remaining":"invariant_step (4.3), ambient_coroot_step and torsion_lattice_coroot_step (4.4); all wait on general_fold","state":"partial"}],"readme_sha":"2c590b66415726cf3dc88893ab5418aac61a284199055d7f5968839f393b152f","roadmap":"RootSystemsPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: RootSystemsPartII

This file documents the status of the RootSystemsPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2, Stembridge's step and the orthogonal fold with its fixed Weyl group, are done. Layer 3 has its irreducible case theorem but neither the even-A fold nor the general fold. Layer 4 has its chamber and cone comparisons, but not the invariant step.

### Named results

- **Stembridge's lemma**: between distinct dominant weights λ ≤ μ there is a positive root β with λ + β dominant and still below μ. Endpoints need not be integral, and scalars may come from any linearly ordered ring ([`RootPairing.stembridge_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Stembridge.html#RootPairing.stembridge_step)).
- **The orthogonal orbit-sum fold (Stembridge's Claim 1)**: for a simply laced system over a linearly ordered field and an automorphism permuting the simple roots with pairwise orthogonal simple orbits, the distinct orbit sums form a reduced crystallographic root system on the fixed subspace, based by the simple-orbit sums ([`RootPairing.orthogonalOrbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Orthogonal.html#RootPairing.orthogonalOrbitSumRealization)).
- **Stembridge's fixed Weyl group theorem**: under the same hypotheses, restriction to the fixed subspace is an isomorphism from the Weyl elements commuting with σ onto the folded Weyl group ([`RootPairing.OrbitSumRealization.fixedWeylGroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/FixedWeylGroup.html#RootPairing.OrbitSumRealization.fixedWeylGroupEquiv)).
- **The irreducible case theorem**: a based automorphism of an irreducible finite reduced crystallographic system is the identity if there is a multiple edge. Otherwise every simple orbit is orthogonal, unless the system is A₂ₙ and the automorphism reverses a Bourbaki numbering ([`RootPairing.simpleOrbit_pairing_eq_zero_or_typeA_even`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Folding/Irreducible.html#RootPairing.simpleOrbit_pairing_eq_zero_or_typeA_even), with [`RootPairing.Base.eq_one_of_forall_mem_support_of_not_isSimplyLaced`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/Rigidity.html#RootPairing.Base.eq_one_of_forall_mem_support_of_not_isSimplyLaced)).
- **Invariant integral cones**: a fixed vector lies in the positive root monoid exactly when it is a natural combination of the simple-orbit sums ([`RootPairing.mem_posRootCone_iff_mem_closure_orbitSum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Cone.html#RootPairing.mem_posRootCone_iff_mem_closure_orbitSum)).

### Notable definitions and infrastructure

- **Orbit-sum realizations** ([`RootPairing.OrbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Realization.html#RootPairing.OrbitSumRealization)): a root system on the fixed subspace whose roots are the orbit sums and whose base is the simple-orbit sums. Realizations are unique, and every Layer 4 comparison is stated for an arbitrary one, so each new fold feeds them directly.
- **The component return map** ([`RootPairing.Equiv.componentReturn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Component/Cycle.html#RootPairing.Equiv.componentReturn)): the power of σ that brings a component back to itself. With the cycle sum, which takes its orbit sums to σ-orbit sums and scales invariant forms by the cycle length, it reduces §3.3 from a cycle of components to one.
- **The root-span projection** ([`RootPairing.rootSpanProj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/BaseChange/Balanced/Basic.html#RootPairing.rootSpanProj)): the projection along the common kernel of the coroots. With the restriction of a pairing to its root span, which keeps dominance, chambers and orbit sums, it is the splitting §4.4 needs for non-spanning systems.

### Roadmap coverage

Layers 1 and 2 are done: §1.1–§1.2, the orbit sums of §2.1, §2.2's realization, and §2.3's fixed Weyl group isomorphism. Layer 3 is partial. §3.1 is done, though its non-simply-laced half is not under the README's name `indexEquiv_eq_self_of_multiple_edge`. §3.2 has the doubled folded coroot and the commuting block reflection for an orbit of adjacent roots, but not the Bₙ realization for the reversal of A₂ₙ. §3.3 has the return map, the cycle sum and its effect on orbit sums and forms. It does not yet transport a realization along the cycle sum. `general_fold` (§3.4) is absent. Layer 4 is partial. The chamber, integrality and cone comparisons of §§4.1–4.2 are proved for any realization, and §4.4's root-span restriction is in place. `invariant_step`, `ambient_coroot_step` and `torsion_lattice_coroot_step` are absent. Until `general_fold` lands, those comparisons apply only where a realization is known to exist, such as the orthogonal simply laced case.

## The frontier

- **The even-A reversal fold (§3.2)**: construct the realization for the reversal of A₂ₙ, with roots ±fᵢ and ±fᵢ ± fⱼ forming Bₙ. The README routes the root-set comparison through ReductiveGroups §9A.1b.
- **Component-cycle transport (§3.3)**: carry a realization of the return map on one component to a realization for σ on the whole cycle.
- **The general fold (§3.4)**: assemble `general_fold` as the orthogonal direct sum over component cycles. It needs both items above.
- **The invariant step (§4.3)**: apply Stembridge's lemma inside the fold and lift the folded root to an original positive root. The chamber and cone comparisons and the positive-root lift already hold for any realization, so the only missing input is `general_fold`.
- **The ambient and torsion steps (§4.4)**: with the root-span restriction in place, these need only §4.3, then the lift of the orbit sum to the abelian group A for the torsion form.
