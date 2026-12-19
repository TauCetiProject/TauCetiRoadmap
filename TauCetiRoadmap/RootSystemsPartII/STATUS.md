<!--tauceti-status:v1 {"roadmap":"RootSystemsPartII","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the even-A reversal realization (3.2), transporting realizations along component cycles (3.3), and general_fold (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the three steps are proved only given a realization; unconditional forms wait on general_fold, and the coroot-named versions are not stated","state":"partial"}],"readme_sha":"2c590b66415726cf3dc88893ab5418aac61a284199055d7f5968839f393b152f","roadmap":"RootSystemsPartII","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: RootSystemsPartII

This file documents the status of the RootSystemsPartII roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: Stembridge's step, and the orthogonal fold with its fixed Weyl group. Layer 3 has its irreducible case theorem but neither the even-A fold nor the general fold. All three of Layer 4's step theorems are now proved for any given orbit-sum realization. Until the general fold exists, that covers only the cases where a realization is known.

### Named results

- **Stembridge's lemma**: between distinct dominant weights λ ≤ μ there is a positive root β with λ + β dominant and still below μ. The endpoints need not be integral, and scalars may come from any linearly ordered ring ([`RootPairing.stembridge_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Stembridge.html#RootPairing.stembridge_step)).
- **The orthogonal orbit-sum fold (Stembridge's Claim 1)**: for a simply laced system and an automorphism permuting the simple roots with pairwise orthogonal simple orbits, the distinct orbit sums form a reduced crystallographic root system on the fixed subspace, based by the simple-orbit sums ([`RootPairing.orthogonalOrbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Orthogonal.html#RootPairing.orthogonalOrbitSumRealization)).
- **Stembridge's fixed Weyl group theorem**: in that setting, restriction to the fixed subspace is an isomorphism from the Weyl elements commuting with σ onto the folded Weyl group ([`RootPairing.OrbitSumRealization.fixedWeylGroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/FixedWeylGroup.html#RootPairing.OrbitSumRealization.fixedWeylGroupEquiv)).
- **The irreducible case theorem**: on an irreducible system, a based automorphism is the identity if there is a multiple edge. Otherwise every simple orbit is orthogonal, unless the system is A₂ₙ and σ reverses it ([`RootPairing.simpleOrbit_pairing_eq_zero_or_typeA_even`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Folding/Irreducible.html#RootPairing.simpleOrbit_pairing_eq_zero_or_typeA_even), with [`RootPairing.Base.eq_one_of_forall_mem_support_of_not_isSimplyLaced`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/Rigidity.html#RootPairing.Base.eq_one_of_forall_mem_support_of_not_isSimplyLaced)).
- **The invariant Stembridge step, relative to a realization**: given an orbit-sum realization of σ, between distinct σ-fixed dominant weights λ ≤ μ one can climb by the orbit sum of one positive root while staying fixed, dominant and below μ ([`RootPairing.OrbitSumRealization.invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.OrbitSumRealization.invariant_step)).

### Notable definitions and infrastructure

- **Orbit-sum realizations** ([`RootPairing.OrbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Realization.html#RootPairing.OrbitSumRealization)): a root system on the fixed subspace whose roots are the orbit sums and whose base is the simple-orbit sums. Realizations are unique, and all of Layer 4 is stated for an arbitrary one, so a general existence theorem would make every step unconditional at once.
- **The component return map** ([`RootPairing.Equiv.componentReturn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Component/Cycle.html#RootPairing.Equiv.componentReturn)): the power of σ that brings a component back to itself. With the cycle sum, which takes its orbit sums to σ-orbit sums and scales invariant forms by the cycle length, it reduces §3.3 from a cycle of components to one.
- **The root-span projection** ([`RootPairing.rootSpanProj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/BaseChange/Balanced/Basic.html#RootPairing.rootSpanProj)): the projection along the common kernel of the coroots. It carries orbit sums to the orbit sums of the restricted pairing, and that is how the ambient and torsion steps reduce to the spanning case.

### Roadmap coverage

Layers 1 and 2 are done. Layer 3 is partial. §3.1 is done, though its non-simply-laced half does not carry the README's name `indexEquiv_eq_self_of_multiple_edge`. §3.2 has the doubled folded coroot and the commuting block reflection for an orbit of adjacent roots, but not the Bₙ realization for the reversal of A₂ₙ. §3.3 has the return map and cycle sum but does not yet transport a realization along a cycle. `general_fold` (§3.4) is absent. Layer 4 is partial. §§4.1–4.2 are proved for any realization. §4.3 and §4.4 are proved as [`invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.OrbitSumRealization.invariant_step), [`ambient_invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.OrbitSumRealization.ambient_invariant_step) and [`torsion_invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.OrbitSumRealization.torsion_invariant_step), each taking a realization as a hypothesis. The unconditional statements, and the coroot versions under the README's names `ambient_coroot_step` and `torsion_lattice_coroot_step`, are not in the tree.

## The frontier

- **The even-A reversal fold (§3.2)**: construct the realization for the reversal of A₂ₙ, with roots ±fᵢ and ±fᵢ ± fⱼ forming Bₙ. The README routes the root-set comparison through ReductiveGroups §9A.1b.
- **Component-cycle transport (§3.3)**: carry a realization of the return map on one component to a realization for σ on the whole cycle.
- **The general fold (§3.4)**: assemble `general_fold` as the orthogonal direct sum over component cycles. It needs both items above.
- **Unconditional invariant steps (§§4.3–4.4)**: the three landed steps take a realization as a hypothesis. What remains is to discharge it from `general_fold`, applied to the root-span restriction in the non-spanning cases. The only blocker is the general fold.
- **The coroot steps (§4.4)**: state `ambient_coroot_step` and `torsion_lattice_coroot_step` by applying the ambient and torsion steps to the flipped pairing.
