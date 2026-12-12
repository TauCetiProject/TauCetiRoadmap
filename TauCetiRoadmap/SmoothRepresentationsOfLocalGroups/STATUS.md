<!--tauceti-status:v1 {"roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer SR.0","remaining":"invariants base change under invertible pro-order, centre action on Ext, exactness of the smooth dual","state":"partial"},{"id":"Layer SR.1","remaining":"split-level corner equivalence, convolution form of the Hecke-ring comparison, Bernstein centre via corners, l-adic separatedness, SR.1.4, SR.1.5","state":"partial"},{"id":"Layer SR.0d","state":"untouched"},{"id":"Layer SR.2","remaining":"induction exactness, induction in stages, Mathlib comparison for open H, parabolic invariants, l-sheaf model, Mackey filtration, SR.2.2, SR.2.3","state":"partial"},{"id":"Layer SR.3a","state":"untouched"},{"id":"Layer SR.3","state":"untouched"},{"id":"Layer SR.2a","state":"untouched"},{"id":"Layer SR.4","state":"untouched"},{"id":"Layer SR.5","remaining":"nilpotent exp-log, algebraic composition, Grothendieck monodromy, Frobenius semisimplification, SR.5.1, SR.5.2 families, SR.5.3","state":"partial"},{"id":"Layer SR.6","state":"untouched"}],"readme_sha":"eb8f9e6d589e0362cfed4be166c4fa58aede6d49762fd3f4ea2e93017bd631a7","roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SmoothRepresentationsOfLocalGroups

This file documents the status of the SmoothRepresentationsOfLocalGroups roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer SR.0, the smooth category over a general ring, is essentially complete. SR.1 is done through the Hecke-module equivalence and the correspondence between irreducibles and simple modules over Hecke corners. Its centre, Iwahori and presentation targets have not started. SR.2 has begun, with Frobenius reciprocity and the invariants of induced representations. In SR.5 the operations on raw Weil–Deligne parameters are finished and everything after them is open. Every other layer is untouched.

### Named results

- **Van Dantzig's theorem** — a Hausdorff topological group is locally compact and totally disconnected exactly when it has a neighbourhood basis of compact open subgroups ([`IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/OpenSubgroup/Compact.html#TauCeti.IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae)).
- **Exactness of invariants** — for a compact subgroup U of invertible pro-order, taking U-invariants is exact, split by the averaging projector ([`SmoothRep.preservesHomology_invariantsFunctor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Invariants/Exact.html#TauCeti.SmoothRep.preservesHomology_invariantsFunctor)).
- **Smooth representations as Hecke modules** — given a cofinal family of compact open subgroups of invertible pro-order, the integrated action f·v = ∫ f(g) ρ(g) v dμ is an equivalence between smooth representations and nondegenerate H(G, A)-modules ([`heckeModuleEquivalence`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Equivalence.html#TauCeti.HaarMeasureWithValues.heckeModuleEquivalence)).
- **Irreducibles and simple Hecke-corner modules** — over a field, and for U compact open of invertible pro-order, V ↦ V^U is a bijection between irreducible smooth representations with V^U ≠ 0 and simple H(G, U; k)-modules. The invariants are [simple](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.HeckeAlgebraLevel.isSimpleModule_invariants), every simple module [occurs](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.HeckeAlgebraLevel.exists_isIrreducible_invariants_equiv), and the invariants [determine the representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.HeckeAlgebraLevel.nonempty_equiv_iff_nonempty_invariants_equiv) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12453).
- **Frobenius reciprocity** — restriction is [left adjoint to smooth induction](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Induction.html#TauCeti.SmoothRep.resIndAdjunction), with counit evaluation at 1. For H open, compact induction is [left adjoint to restriction](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactInduction/Frobenius.html#TauCeti.SmoothRep.cIndResAdjunction), with unit the identity-coset embedding.

### Notable definitions and infrastructure

- **The convolution Hecke algebra and its modules** — [`HeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/HaarMeasureWithValues/Convolution.html#TauCeti.HeckeAlgebra) is H(G, A), and its normalised indicators e_U cut out the level corners. Over an idempotented algebra, the nondegenerate modules [form a Grothendieck abelian category](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotented/Grothendieck.html#TauCeti.NondegMod.isGrothendieckAbelian) whose [centre is the centroid](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotented/Center.html#TauCeti.NondegMod.centroidEquivCatCenter). This is the route to the Bernstein centre through corners.
- **The fully faithful Hecke tensor functor** — the unit M → (M ⊗ A[G/U])^U [is an isomorphism](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.SmoothRep.isIso_heckeTensorAdjunction_unit) over any coefficient ring. This needs only that U has invertible pro-order, and it drives the corner correspondence.
- **The category of Weil–Deligne parameters** — [`WeilDeligneCat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Category/Basic.html#TauCeti.WeilDeligneCat) carries the full list of operations on parameters, including the special parameters Sp(n).

### Roadmap coverage

- **SR.0 is partial, with only small gaps.** Three things are not shown in the supplied material: the invariants comparison under base change for invertible pro-order (only the flat case is shown), the centre acting on Ext groups, and contravariant exactness of the smooth dual.
- **SR.1 is partial.**
  - *Done:* SR.1.1, *permutation-hecke-algebra*, *locally-unital-algebra* and *hecke-module-equivalence*.
  - *Partly done:* *corner-irreducibles* is done except for the equivalence with H(G, U; k)-modules when U splits the category. *hecke-ring-comparison* has the isomorphism with Shimura's double-coset ring but not the convolution-corner form.
  - *Not started:* *bernstein-centre-corners*, *l-adic-separatedness*, SR.1.4 and SR.1.5.
- **SR.2 is partial.** *frobenius-reciprocity* has both adjunctions. It lacks the identification with Mathlib's `Rep.indResAdjunction` and the special case Hom_G(A[G/U], π) ≅ π^U. *induced-invariants* has the product and direct-sum formulas and the case G = HK, but not the parabolic Iwahori case. The induction functors exist, but the separate claims of *smooth-induction* and *compact-induction* are not established here. Exactness, induction in stages, the l-sheaf model, the Mackey filtration, SR.2.2 and SR.2.3 have nothing reported.
- **SR.5 is partial.** *wd-raw-parameters* and *wd-parameter-operations* are done. Nilpotent exp-log, algebraic composition, Grothendieck monodromy, Frobenius semisimplification, SR.5.1, the SR.5.2 families and SR.5.3 are open.
- **Untouched:** SR.0d, SR.3a, SR.3, SR.2a, SR.4 and SR.6.

## The frontier

- **Exactness of induction** (*induction-exactness*): c-Ind is exact, and Ind is exact for H\G compact or under invertible pro-order. The roadmap's proof uses invariants under H ∩ gKg⁻¹, which are now computed.
- **The corner equivalence for a splitting level** (*corner-irreducibles*): when the subcategory generated by U-invariants is a direct factor, V ↦ V^U should be an equivalence with H(G, U; k)-modules. This is the last piece of the milestone.
- **The Λ-linear Bernstein centre via corners** (*bernstein-centre-corners*): the smooth centre, the centroid description and the Hecke-module equivalence are present. What remains is transporting the centre along the equivalence and taking the limit over levels of the centres of H(G, K; Λ).
- **Induction in stages and the open-subgroup comparison** (*induction-in-stages*, *compact-induction*): identify c-Ind_H^G for open H with Mathlib's algebraic induction, then compose the two induction functors.
- **Nilpotent exp-log and algebraic composition** (*nilpotent-exp-log*, *wd-algebraic-composition*): Frobenius semisimplification of Weil–Deligne parameters waits on both.
