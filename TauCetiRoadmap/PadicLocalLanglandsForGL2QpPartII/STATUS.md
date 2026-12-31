<!--tauceti-status:v1 {"roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.1, 0.3, 0.4; in §0.2, compatibility with finite extension of L, the type-indexed form, and the level reading of multiplicities","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.2 (N_rig, injectivity of P(∇)), the §1.5 Kirillov model of Π(V), the §1.6 residue pairing, and §1.7 beyond the function-space unipotent lemma","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything except §§4.3 and 4.8: the multiplicity diagram, Steinberg and special types, bounded duals, Banach and Galois multiplicities","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§§6.1–6.2 and 6.4–6.6, including the interpolated Banach dual, the type annihilator and the factorisation","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"05d8177c55cbb335eb699855a8918f2745a1177ffe4fbb2ca06f22cf0f6a61ec","roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: PadicLocalLanglandsForGL2QpPartII

This file documents the status of the PadicLocalLanglandsForGL2QpPartII roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the headline theorems, from the Galois-socle theorem to the factorisation of arithmetic cohomology, has been reached. Each needs objects the tree does not yet have. Self-contained foundations exist in four layers:

- Layer 0: the abstract half of §0.2.
- Layer 1: §§1.3–1.4, and the function-space halves of §§1.5 and 1.7.
- Layer 4: §§4.3 and 4.8.
- Layer 6: §6.3, now in full.

Layers 2, 3, 5 and 7 have not begun.

### Named results

- **Rigidity over finite products of principal ideal domains** (CDN23, Lemme 5.12): over a finite product of principal ideal domains with zero Jacobson radical, two representations of a monoid on finite free modules are equivalent if their fibres at every closed point are equivalent and absolutely irreducible ([`nonempty_equiv_of_nonempty_equiv_baseChange_residueField_of_bijective_pi`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute/Rigidity.html#Representation.nonempty_equiv_of_nonempty_equiv_baseChange_residueField_of_bijective_pi)).
- **The topological isotypic decomposition**: a semisimple continuous representation is built from finitely many pairwise inequivalent absolutely irreducible σ_i. It is homeomorphic to the sum of dim σ_i copies of each multiplicity space Hom_G(σ_i, ρ), and this identification is natural in continuous intertwining maps ([`piMultiplicitySpaceEquivL`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Isotypic/Topology.html#Representation.piMultiplicitySpaceEquivL)).
- **Infinite slope is compact support for Kirillov functions**: a function in LP(ℚ_p^×, X)^Γ has infinite slope exactly when its support is compact in ℚ_p^×. This assumes that ε is trivial on ℤ_p and that ε(p⁻¹) − 1 is a unit ([`mem_infiniteSlope_iff_mem_compactKirillovFunctions`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/Kirillov/InfiniteSlope.html#Representation.mem_infiniteSlope_iff_mem_compactKirillovFunctions)).
- **Dospinescu–Le Bras, Remarque 7.5**: if (u(pⁿ)−1)^k kills v, then (1−u(b))^k v is a compactly supported P-finite vector for every b ∈ ℚ_p ([`one_sub_pow_apply_mem_compactMirabolicFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.one_sub_pow_apply_mem_compactMirabolicFinite)).
- **Extension of a partial operator with prescribed spectrum** (CDN, Lemme 2.18): suppose a partial linear map has a domain containing no nonzero invariant subspace. Then it extends to an operator with any prescribed distinct eigenvalues and an eigenbasis ([`exists_extend_eigenbasis`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearPMap/ExtendEigenbasis.html#LinearPMap.exists_extend_eigenbasis)).

### Notable definitions and infrastructure

- **Π^P-fin and Π_c^P-fin**: these are the [P-finite vectors](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.mirabolicFinite) and their [infinite-slope part](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.compactMirabolicFinite). They will be the domain of the §1.5 Kirillov model.
- **The Kirillov representations of P**: [LP(ℚ_p^×, X)^Γ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/Kirillov/Functions.html#Representation.kirillovSubrep) and its compactly supported part, with abstract locally t-nilpotent coefficients. Their unipotent-fixed vectors and their infinite-slope vectors are characterised, so they are ready to be the target of the Kirillov map once X = D⁻_dif(V).
- **G-bounded vectors**: the [vectors with bounded orbit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BoundedVectors.html#ContRepresentation.boundedVectors) form a subrepresentation, functorial along continuous intertwining maps. On barrelled spaces there is a [Banach–Steinhaus criterion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BoundedVectors.html#ContRepresentation.boundedVectors_eq_top_iff_uniformEquicontinuous) for them. §§4.9–4.10 need them.

### Roadmap coverage

- **Layer 0 (partial).** For §0.2 the following are proved: the topological decomposition into multiplicity spaces, its functoriality, and the Check that H¹(p^ℤ, H⁰) vanishes when p shifts height ([full product](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/HeightShift.html#Rep.InfiniteCyclicGroup.isZero_groupCohomology_one_of_shift) and [bounded functions](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/HeightShift.html#Rep.InfiniteCyclicGroup.isZero_groupCohomology_one_of_bounded_shift)). These results are abstract and not specialised to the types JL(M). Still missing from §0.2 are the compatibility with finite extension of L and the level reading. §§0.1, 0.3 and 0.4 have not begun; no search found Jacquet–Langlands types or V_(M,ℒ).
- **Layer 1 (partial).** §§1.3–1.4 are done over abstract coefficients. §1.7 has only the lemma that [no Kirillov function is fixed by all of u(ℚ_p)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/Kirillov/Functions.html#Representation.eq_zero_of_forall_kirillovAction_inl_eq_self). §§1.1–1.2, 1.5 and 1.6 have not begun.
- **Layer 4 (partial).** §§4.3 and 4.8 are done. §§4.1–4.2, 4.4–4.7 and 4.9–4.15 are untouched.
- **Layer 6 (partial).** §6.3 is done. The README counts the finite-algebra variant as a case of the monoid statement. §§6.1–6.2 and 6.4–6.6 are untouched.
- **Layers 2, 3, 5 and 7** are untouched.

## The frontier

- **The P-finite Kirillov model (§1.5)**: the remaining task is to construct the injection Π(V)^P-fin → LP(ℚ_p^×, D⁻_dif(V))^Γ and prove that it is an isomorphism on Π_c^P-fin. The target spaces are ready. The blocker is that admissible unitary Banach representations, V ↦ Π(V) and D⁺_dif(V) are not in the tree.
- **Finishing the abstract part of §0.2**: the decomposition must be shown to commute with finite extension of L; extension of scalars in stages is now available for this. The type-indexed form waits on §0.1.
- **Étale cohomology as bounded vectors and bounded duals (§§4.9–4.10)**: the G-bounded vectors are ready. §4.9 needs the étale and pro-étale cohomology of the Drinfeld tower, and §4.10 needs universal unitary completions.
- **The unfiltered equation and invertibility of ∂ (§§1.1–1.2)**: the tree has a [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) with Frobenius and derivative. No search found (φ,Γ)-modules over it or N_rig(V), and these sections need them.
- **The headline theorems**: the Galois-socle theorem (§4.14), the realisation for every supercuspidal type (§3.3) and the factorisation (§6.6) cannot be stated yet. They need the Drinfeld tower as a rigid space with its cohomologies, and the base correspondence.
