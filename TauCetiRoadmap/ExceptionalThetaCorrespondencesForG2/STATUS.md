<!--tauceti-status:v1 {"roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Aut(O) as pinned split G2, null-subspace and flag conjugacy, unitary SU3 stabilizers, and sections 0.3, 0.4, 0.6-0.9","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f450511ea467b3aa0a90d4fc7a71542c3658ea9bb0846d5fec03d43c76ee3845","roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: ExceptionalThetaCorrespondencesForG2

This file documents the status of the ExceptionalThetaCorrespondencesForG2 roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work is confined to Layer 0. The automorphism theory of the split octonions over a fixed ring is substantial, the split-case stabilizers of §0.5 and the PGSp₆ Weyl chamber of §0.10 are done, and the null-subspace dimension bound is proved. The algebraic group G₂, conjugacy of null subspaces and the parameter bookkeeping are still open, and Layers 1 to 10 have not begun.

### Named results

- **The setwise stabilizer of F×F is SL₃ ⋊ C₂.** Over every domain, the automorphisms of 𝕆 preserving the split quadratic subalgebra are the long-root SL₃ extended by a pinned involution that acts on it by the graph automorphism ([`specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **The long-root SL₃ as a pointwise stabilizer.** Over every commutative ring, the image of SL₃ in Aut(𝕆) is exactly the subgroup fixing F×F pointwise, and equally the stabilizer of the idempotent ⟨1, 0, 0, 0⟩ ([`range_specialLinearAut_eq_fixingSubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.range_specialLinearAut_eq_fixingSubgroup)).
- **The positive Weyl chamber of PGSp₆.** In Siegel-Levi coordinates, a character is strictly positive on all nine positive coroots exactly when s₁ > s₂ > |s₃| ([`forall_pos_pairing_positiveCoroots_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6Chamber.html#TauCeti.PGSp6.forall_pos_pairing_positiveCoroots_iff)).
- **The dimension bound for null subspaces.** A subspace of the imaginary split octonions in which every product vanishes has dimension at most two. This holds over every field, and the bound is attained ([`IsNullSubspace.finrank_le_two`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.finrank_le_two)).
- **Transitivity on trace-one idempotents.** Over a local ring, Aut(𝕆) moves ⟨1, 0, 0, 0⟩ to every idempotent of trace one, so each such stabilizer is a conjugate of the long-root SL₃ ([`exists_map_diagIdempotent_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_map_diagIdempotent_eq)).

### Notable definitions and infrastructure

- **The automorphism group of a non-associative algebra.** It carries the F-points of G₂ in §0.1. Octonion automorphisms preserve trace, norm and the imaginary part, and they are determined by their action on that part ([`automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/AutomorphismGroup.html#TauCeti.automorphismGroup)).
- **Unipotent automorphisms beyond SL₃.** The upper and lower vector automorphisms, exponentials of the vector derivations, sit alongside the long-root SL₃. They are the elementary operations the conjugacy argument of §0.2 calls for ([`upperAut`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.upperAut)).
- **Der 𝕆 as the split Lie algebra of type G₂.** In characteristic zero, the derivation algebra is identified with the Serre-presented G₂, and the imaginary octonions are an irreducible module for it ([`g₂EquivDerivationLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/G2.html#TauCeti.Octonion.g₂EquivDerivationLieAlgebra)). The roadmap asks for the comparison on groups, so this does not settle §0.1.

### Roadmap coverage

Layer 0 is partial, section by section:

- **§0.1:** the elementary automorphism API is done, together with base change of the Zorn model. The represented group scheme and its pinned identification with split G₂ are missing.
- **§0.2:** the definition, the norm-zero property, invariance and the dimension bound are done. Conjugacy of equal-dimensional null subspaces and of null flags is not.
- **§0.5:** the split case is done, both the pointwise SL₃ and the setwise SL₃ ⋊ C₂. The unitary stabilizers SU₃(K/F) and SU₃(K/F) ⋊ C₂ for a quadratic field K are absent.
- **§0.10:** done as coordinate statements on characters and integral cocharacters.
- **§0.3, §0.4, §0.6 to §0.9:** nothing has landed. A search finds no G₂ parabolics, binary-cubic Fourier data, Spin₇ dual-group inclusions, G₂ L-parameters, component groups or Pfaffian Jordan model for PGSp₆.

Layers 1 through 10 are untouched.

## The frontier

- **Conjugacy of null subspaces (§0.2).** Show that equal-dimensional null subspaces, and incident null line-plane flags, are conjugate under Aut(𝕆). The dimension bound, the explicit null plane, the long-root SL₃ and the short-root vector automorphisms are all in place, so this looks within reach.
- **Unitary stabilizers (§0.5).** For a quadratic field K ⊂ 𝕆, identify the pointwise stabilizer with the quasi-split SU₃(K/F) through the hermitian structure on K⊥, and the setwise one with SU₃(K/F) ⋊ C₂. The split-case argument is the model to follow.
- **The PGSp₆ Jordan model (§0.9).** Build J = ∧²F⁶ ⊗ ν⁻¹ with its Pfaffian cubic, the unit stabilizer PGSp₆ and the three maximal-parabolic Levis. A Pfaffian API exists in the tree. This would also give the §0.10 chamber its group-theoretic meaning.
- **Aut(𝕆) as split G₂ (§0.1).** Represent the automorphism functor by a smooth connected affine group and compare it on groups with the Chevalley pinning. This needs pinned Chevalley groups from ReductiveGroups Layer 9, and it then unblocks the parabolics P and Q of §0.3.
- **Dual groups and parameters (§§0.6 to 0.8).** These cover the inclusions SL₃ → G₂ → Spin₇ over ℂ, complex L-parameters and component groups. They depend on the spin-representation and dual-root-datum suppliers rather than on the octonion work.
