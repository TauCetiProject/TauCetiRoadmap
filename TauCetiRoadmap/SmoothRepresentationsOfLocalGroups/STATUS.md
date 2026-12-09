<!--tauceti-status:v1 {"roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer SR.0","remaining":"invariants base change under invertible pro-order, centre action on Ext, exactness of the smooth dual","state":"partial"},{"id":"Layer SR.1","remaining":"convolution form of the Hecke-ring comparison, corner irreducibles, Bernstein centre via corners, l-adic separatedness, SR.1.4 and SR.1.5","state":"partial"},{"id":"Layer SR.0d","state":"untouched"},{"id":"Layer SR.2","state":"untouched"},{"id":"Layer SR.3a","state":"untouched"},{"id":"Layer SR.3","state":"untouched"},{"id":"Layer SR.2a","state":"untouched"},{"id":"Layer SR.4","state":"untouched"},{"id":"Layer SR.5","remaining":"nilpotent exp-log, algebraic composition, Grothendieck monodromy, Frobenius semisimplification, SR.5.1, SR.5.2 families, SR.5.3","state":"partial"},{"id":"Layer SR.6","state":"untouched"}],"readme_sha":"801bc54501adea035cf60cac03a062cde4a9860802121ec29fad6d3a57d990d9","roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: SmoothRepresentationsOfLocalGroups

This file documents the status of the SmoothRepresentationsOfLocalGroups roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer SR.0, the smooth category over a general ring, is essentially complete. SR.1 is done through the equivalence between smooth representations and nondegenerate Hecke modules, but its corner, centre, Iwahori and presentation targets have not started. In SR.5 the operations on raw Weil–Deligne parameters are finished and everything after them is open. Every other layer is untouched.

### Named results

- **Van Dantzig's theorem** — for a Hausdorff topological group, being locally compact and totally disconnected is equivalent to having a neighbourhood basis of compact open subgroups ([`IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/OpenSubgroup/Compact.html#TauCeti.IsTopologicalGroup.locallyCompact_totallyDisconnected_tfae)).
- **The abelian category of smooth representations** — smooth representations form an abelian full subcategory of all representations, closed under kernels, cokernels, subobjects, quotients and colimits ([`SmoothRep.abelian`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Abelian.html#TauCeti.SmoothRep.abelian)).
- **Exactness of invariants** — for a compact subgroup U of invertible pro-order, the averaging projector splits off V^U as a natural direct summand, so taking U-invariants is exact ([`SmoothRep.preservesHomology_invariantsFunctor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Invariants/Exact.html#TauCeti.SmoothRep.preservesHomology_invariantsFunctor)).
- **Smooth representations as Hecke modules** — given a cofinal family of compact open subgroups of invertible pro-order, the integrated action f·v = ∫ f(g) ρ(g) v dμ is an equivalence between smooth representations and nondegenerate H(G, A)-modules ([`heckeModuleEquivalence`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Equivalence.html#TauCeti.HaarMeasureWithValues.heckeModuleEquivalence), TauCeti#51533).
- **The level algebra is the double-coset Hecke ring** — for U commensurated by G, the permutation Hecke algebra H(G, U; A) is isomorphic to Shimura's Hecke ring, and its structure constants are Shimura's multiplicities ([`HeckeAlgebraLevel.toHeckeRingAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/OfMulAction/Hecke/DoubleCoset.html#TauCeti.HeckeAlgebraLevel.toHeckeRingAlgEquiv)).

### Notable definitions and infrastructure

- **The convolution Hecke algebra** — [`HeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/HaarMeasureWithValues/Convolution.html#TauCeti.HeckeAlgebra) is H(G, A), built from finite-sum integration and Fubini. Its normalised indicators e_U are [idempotent](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/HaarMeasureWithValues/Convolution/NormalizedIndicator.html#TauCeti.HeckeAlgebra.isIdempotentElem_normalizedIndicator) and cut out the bi-invariant corners.
- **Nondegenerate modules over idempotented algebras** — they [form a Grothendieck abelian category](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotented/Grothendieck.html#TauCeti.NondegMod.isGrothendieckAbelian) with projective generators He, and [its centre is the centroid of the algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotented/Center.html#TauCeti.NondegMod.centroidEquivCatCenter). Together with the equivalence above, this is the route to the Bernstein centre through Hecke corners.
- **The category of Weil–Deligne parameters** — [`WeilDeligneCat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Category/Basic.html#TauCeti.WeilDeligneCat) carries the full set of operations. These are sums, tensor products, duals, twists, determinants, restriction, [induction with Frobenius reciprocity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Induction/Basic.html#TauCeti.WeilDeligneParameter.restrictIndHomEquiv), scalar extension and inertial type. They also include the special parameters, with [Sym^m Sp(2) ≅ Sp(m+1)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/SymmetricPower/Special.html#TauCeti.WeilDeligneParameter.symSpecialTwoIso) in characteristic zero.

### Roadmap coverage

- **SR.0 is partial, with only small gaps.** The abelian structure, the discrete comparison, the invariants functor, the averaging projector, exact invariants, the admissibility closure results, local admissibility, twists, the σ-twist, the smooth dual functor with biduality, the coefficient-change adjunction and the smooth centre are all in place. The supplied material does not show three things: the invariants comparison under base change for invertible pro-order (only the flat case is shown), the centre acting on Ext groups, and contravariant exactness of the smooth dual.
- **SR.1 is partial.**
  - *Done:* SR.1.1 (integration, convolution, normalised idempotents), *permutation-hecke-algebra*, *locally-unital-algebra* and *hecke-module-equivalence*.
  - *Partly done:* *hecke-ring-comparison* has the algebra isomorphism but not the convolution-corner form. *corner-irreducibles* has exactness and the tensor left adjoint, but not the simple-module correspondence.
  - *Not started:* *bernstein-centre-corners*, *l-adic-separatedness*, SR.1.4 and SR.1.5.
- **SR.5 is partial.** *wd-raw-parameters* and *wd-parameter-operations* are done. *nilpotent-exp-log*, the general *wd-algebraic-composition*, Grothendieck monodromy, the full construction, Frobenius semisimplification, and all of SR.5.1, the SR.5.2 families and SR.5.3 have not started.
- **Untouched:** SR.0d, SR.2, SR.3a, SR.3, SR.2a, SR.4 and SR.6.

## The frontier

- **Hecke corners and irreducibles** (*corner-irreducibles*): the corner functor V ↦ V^U is exact and has a left adjoint. What remains is that the adjunction unit is an isomorphism and, over a field, the bijection between irreducibles with V^U ≠ 0 and simple H(G, U; k)-modules.
- **The Λ-linear Bernstein centre via corners** (*bernstein-centre-corners*): the smooth centre, the centroid description of the centre of nondegenerate modules and the Hecke-module equivalence are all present. Still needed: transporting the centre along the equivalence, and the limit over levels of the centres of H(G, K; Λ).
- **The Grothendieck property** (*grothendieck-abelian*, SR.0d): this is the entry to the derived layer. Under invertible pro-order it should follow from the Hecke-module equivalence, but that is not stated, and the target asks for every coefficient ring through the generators A[G/U].
- **Nilpotent exp-log and algebraic composition** (*nilpotent-exp-log*, *wd-algebraic-composition*): the finite logarithm of a unipotent unit, then composition of parameters with an algebraic representation. Frobenius semisimplification waits on both.
- **Smooth and compact induction** (SR.2.1): nothing has started. The averaging and invariants machinery it needs is now in place.
