<!--tauceti-status:v1 {"roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer SR.0","state":"done"},{"id":"Layer SR.1","remaining":"splitting-level corner equivalence, abelian centre Z(G, Λ) ≅ lim Λ[G/K], SR.1.4, SR.1.5","state":"partial"},{"id":"Layer SR.0d","remaining":"Grothendieck property and derived category of SmoothRep, K-injectives, derived invariants, dg enhancement, compact generation, derived duality, derived Hecke algebra","state":"partial"},{"id":"Layer SR.2","remaining":"δ_P and its square root, normalised r_P, parabolic induction, first adjointness, compact induction in stages, Mackey filtration, geometric lemma, most of SR.2.3","state":"partial"},{"id":"Layer SR.3a","remaining":"cuspidals, Harish-Chandra compactness, Jacquet subrepresentation, admissibility of irreducibles, uniform admissibility","state":"partial"},{"id":"Layer SR.3","remaining":"only the generalized Steinberg construction exists; its irreducibility and all other SR.3 milestones remain","state":"partial"},{"id":"Layer SR.2a","state":"untouched"},{"id":"Layer SR.4","remaining":"everything but Hall–Littlewood polynomials: the Satake transform and isomorphism, spherical parameters, GL_n generators, Macdonald formula","state":"partial"},{"id":"Layer SR.5","remaining":"Grothendieck monodromy over complete coefficients, full WD construction, SR.5.1 derivatives, SR.5.2 families, SR.5.3–SR.5.6","state":"partial"},{"id":"Layer SR.6","remaining":"finite-wild discretisation, the cocycle scheme for reductive Ĥ over ℤ[1/p], and all of SR.6.2–SR.6.5","state":"partial"}],"readme_sha":"b2190125778d0929e42a8557c5f06e5e291e49a2ab5f51537e0f5c08abc19137","roadmap":"SmoothRepresentationsOfLocalGroups","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: SmoothRepresentationsOfLocalGroups

This file documents the status of the SmoothRepresentationsOfLocalGroups roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer SR.0, the smooth category over an arbitrary coefficient ring, is complete. SR.1, SR.2 and the Weil–Deligne lane of SR.5 are well advanced. SR.0d, SR.3a, SR.3, SR.4 and SR.6 have early pieces, and SR.2a has not begun.

### Named results

- **Smooth representations as Hecke modules**: if G has a cofinal family of compact open subgroups of invertible pro-order, integrating against a Haar measure identifies smooth representations with nondegenerate H(G, A)-modules ([`heckeModuleEquivalence`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Equivalence.html#TauCeti.HaarMeasureWithValues.heckeModuleEquivalence)).
- **Irreducibles and simple Hecke-corner modules**: over a field, with U of invertible pro-order, V ↦ V^U matches the irreducible smooth representations that have U-fixed vectors with the simple H(G, U; k)-modules. The invariants [are simple](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.HeckeAlgebraLevel.isSimpleModule_invariants), and they [determine the representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Hecke/Corner.html#TauCeti.HeckeAlgebraLevel.nonempty_equiv_iff_nonempty_invariants_equiv).
- **Jacquet's lemma and exactness of the Jacquet functor**: when N is a directed union of compact subgroups of invertible pro-order, a vector lies in V(N) exactly when some average over one of them kills it ([Jacquet's lemma](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Coinvariants/Exact.html#Representation.mem_coinvariantsKer_comp_subtype_iff_exists_smoothAverage_eq_zero)). It follows that V ↦ V_N is [exact](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Jacquet/Exact.html#TauCeti.SmoothRep.preservesHomology_jacquetFunctor).
- **Frobenius semisimplification of Weil–Deligne parameters**: over a field of characteristic zero, a parameter with finite inertia image has a [Frobenius-semisimple companion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/FrobeniusSemisimplification/Basic.html#TauCeti.WeilDeligneParameter.frobeniusSemisimplification) with the same N and characteristic polynomials. It commutes with ⊕, ⊗, duals, twists, symmetric powers and base change.
- **Compact induction from an open subgroup is algebraic induction**: c-Ind_H^G σ ≅ A[G] ⊗_{A[H]} σ, naturally in σ ([`compactInductionEquivInd`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactInduction/AlgebraicInduction.html#Representation.compactInductionEquivInd)).

### Notable definitions and infrastructure

- **The convolution Hecke algebra and Shimura's Hecke ring**: [`HeckeAlgebra`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/HaarMeasureWithValues/Convolution.html#TauCeti.HeckeAlgebra) is H(G, A). When μ(U) = 1, its corner e_U H(G, A) e_U is [the double-coset Hecke ring](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/Corner/HeckeRing.html#Subgroup.HeckeFunctionAlgebra.cornerHeckeRingAlgEquiv), and Shimura's multiplicities are the convolution structure constants.
- **The conjugation modulus**: [`conjModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/Modulus.html#Subgroup.conjModulus) mod_N(m) is the factor by which conjugation scales Haar measure on N. It comes with the [index formula](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/Modulus.html#Subgroup.conjModulus_apply_eq_indexRatio) and an open kernel.
- **Crossed cocycles**: [`CrossedCocycle`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Basic.html#TauCeti.CrossedCocycle) comes with gauge, twisting, restriction and a representable centraliser. Cocycles with values in a diagonalizable group are [corepresented by a group algebra](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/CharacterGroup.html#TauCeti.CrossedCocycle.CharacterGroup.algHomEquiv).

### Roadmap coverage

- **SR.0 is done.**
- **SR.1 is partial.** Done:
  - SR.1.1, permutation and idempotented Hecke algebras;
  - the Hecke-module equivalence and corner irreducibles over a field;
  - the Hecke-ring comparison in both permutation and convolution form;
  - the centre as a limit of Hecke centres, with separatedness.

  Not found: the splitting-level corner equivalence, the abelian case Z(G, Λ) ≅ lim Λ[G/K], SR.1.4 and SR.1.5.
- **SR.2 is partial.**
  - Done: smooth and compact induction with reciprocity, exactness and the open-subgroup comparison, the conjugation modulus, the unnormalised Jacquet functor and Jacquet's lemma.
  - Not found: compact induction in stages, the l-sheaf model, the Mackey filtration, δ_P for a parabolic and its square root, the normalised r_P, Jacquet transitivity and base change, parabolic induction, first adjointness, the geometric lemma and most of SR.2.3.
- **SR.0d, SR.3a, SR.3 and SR.4 are partial, each with little.**
  - SR.0d has Ext separation by central characters and quasi-isomorphisms detected on invariants, but no derived category.
  - SR.3a has Schur's lemma, and irreducible smooth representations over an uncountable algebraically closed field have a [unique central character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CentralCharacter.html#Representation.IsIrreducible.existsUnique_centralCharacter_of_isSmooth).
  - SR.3 has only the generalized Steinberg construction.
  - SR.4 has [Hall–Littlewood polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/HallLittlewood.html#TauCeti.hallLittlewood) for nonnegative weights over any commutative ring, but no Satake transform.
- **SR.5 is partial.**
  - Done: raw parameters and their operations, symmetric powers including Sym^m Sp(2) ≅ Sp(m+1), composition with an algebraic representation of a single GL_n, and Frobenius semisimplification.
  - Not found: Grothendieck's monodromy theorem over complete coefficients, the full construction, derivatives (SR.5.1), and the families of SR.5.2 onward.
- **SR.6 is partial.** The crossed-cocycle algebra is in place. The finite-wild discretisation, the cocycle scheme for reductive Ĥ over ℤ[1/p], and SR.6.2–SR.6.5 were not found.
- **Untouched:** SR.2a.

## The frontier

- **The parabolic modulus δ_P** (*modulus-character*): specialise the [conjugation modulus](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/Modulus.html#Subgroup.conjModulus) to P = M ⋉ N as an A-valued smooth character., compare it with |det Ad|_F and the modular character, and fix a square root; this needs ReductiveGroupsPartII RG2.4.
- **Normalised Jacquet functor and parabolic induction** (*jacquet-module*, *parabolic-induction*, *first-adjointness*): r_P = δ_P^{−1/2} ⊗ (−)_N, i_P^G and the adjunction, all waiting on δ_P.
- **Compact induction in stages** (*induction-in-stages*): c-Ind_H^G ∘ c-Ind_K^H ≅ c-Ind_K^G and the projection formula. Only the smooth-induction half exists.
- **Grothendieck's monodromy theorem** (*wd-complete-coefficients*): nothing found. The full Weil–Deligne construction waits on it.
- **The corner equivalence at a splitting level** (*corner-irreducibles*): the new [decomposition of a category by central idempotents](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Center/Decomposition.html#CategoryTheory.CatCenter.decompositionEquivalence) is the categorical input, but V ↦ V^U as an equivalence onto H(G, U; k)-modules is not there.
