<!--tauceti-status:v1 {"roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Aut(O) as pinned split G2, unitary SU3 stabilizers, PGSp6 Jordan-model parabolic Levis, and sections 0.3, 0.4, 0.6-0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"86cfbdd85f448798205d8f9f7b3219677cd226bfe34ba69f4a955f1e95b887ba","roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ExceptionalThetaCorrespondencesForG2

This file documents the status of the ExceptionalThetaCorrespondencesForG2 roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 0. The null-subspace geometry of §0.2, the split stabilizers of §0.5 and the PGSp₆ Weyl chamber of §0.10 are done, and the Jordan model of §0.9 is partly built. The algebraic group G₂, the unitary stabilizers, the G₂ parabolics and all the dual-group and parameter bookkeeping are still open. Layers 1 to 10 have not begun.

### Named results

- **Conjugacy of null subspaces and null flags.** Over every field, two null subspaces of the split octonions with the same dimension are conjugate under Aut(𝕆). Incident null flags of the same type are also conjugate, by a single automorphism that moves both members ([`IsNullSubspace.exists_map_eq_and_map_eq_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.exists_map_eq_and_map_eq_of_le)). Together with the [dimension bound of two](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.finrank_le_two), this is all of §0.2.
- **The setwise stabilizer of F×F is SL₃ ⋊ C₂.** Over every domain, the automorphisms of 𝕆 that preserve the split quadratic subalgebra are the long-root SL₃, extended by a pinned involution that acts on SL₃ by the graph automorphism ([`specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **The long-root SL₃ as a pointwise stabilizer.** Over every commutative ring, the image of SL₃ in Aut(𝕆) is exactly the subgroup fixing F×F pointwise ([`range_specialLinearAut_eq_fixingSubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.range_specialLinearAut_eq_fixingSubgroup)).
- **The unit stabilizer in the PGSp₆ Jordan model.** Under the twisted action r⁻¹hxhᵀ on alternating 6 × 6 matrices, the stabilizer of the unit e = x₁₆ + x₂₅ + x₃₄ is the similitude group of e ([`jordanRep_JAntidiag_three_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Jordan.html#TauCeti.PGSp6.jordanRep_JAntidiag_three_eq_iff)). The kernel of the action is the centre {(z, z²)}, so the action factors through PGSp₆.
- **The positive Weyl chamber of PGSp₆.** In Siegel-Levi coordinates, a character is strictly positive on all nine positive coroots exactly when s₁ > s₂ > |s₃| ([`forall_pos_pairing_positiveCoroots_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Chamber.html#TauCeti.PGSp6.forall_pos_pairing_positiveCoroots_iff)).

### Notable definitions and infrastructure

- **The automorphism group of a non-associative algebra.** It carries the F-points of G₂ in §0.1 ([`automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/AutomorphismGroup.html#TauCeti.automorphismGroup)). Octonion automorphisms preserve trace, norm and the imaginary part, and they are determined by their action on that part.
- **The Jordan model ∧²F⁶ ⊗ ν⁻¹.** It is the alternating matrices as a subrepresentation of GL₆ × 𝔾ₘ ([`jordanSubrep`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Jordan.html#TauCeti.PGSp6.jordanSubrep)). Its structure group, the pairs with det h = r³, is shown to be the isometry group of the Pfaffian.

### Roadmap coverage

Layer 0 is partial:

- **Done:** §0.2 (definition, dimension bound, and conjugacy of subspaces and flags, over every field) and §0.10 (as coordinate statements on characters and integral cocharacters).
- **§0.1:** the elementary automorphism API and base change of the Zorn model are done. The represented group scheme and its pinned identification with split G₂ are missing.
- **§0.5:** the split case is done, both the pointwise SL₃ and the setwise SL₃ ⋊ C₂. The unitary stabilizers SU₃(K/F) and SU₃(K/F) ⋊ C₂ for a quadratic field K are absent.
- **§0.9:** the model, its Pfaffian, its structure group and its unit stabilizer are done. The three maximal-parabolic Levis and their moduli are absent.
- **§0.3, §0.4, §0.6 to §0.8:** nothing has landed. A search of the tree finds no G₂ parabolics, no binary-cubic Fourier data, no Spin₇ dual-group inclusions, no complex L-parameters and no component groups.

Layers 1 through 10 are untouched.

## The frontier

- **The PGSp₆ parabolics (§0.9).** Identify the stabilizers of the standard isotropic i-planes with Levis GL₃, (GL₂ × GL₂)/{(z, z⁻¹)} and GSp₄ in the stated coordinates, and compute their moduli |det|², |det α det β|⁵ and |ν|³. The twisted action and the unit stabilizer are in place. This would also give the §0.10 chamber its group-theoretic meaning.
- **Unitary stabilizers (§0.5).** For a quadratic field K ⊂ 𝕆, identify the pointwise stabilizer with the quasi-split SU₃(K/F) through the hermitian structure on K⊥, and the setwise stabilizer with SU₃(K/F) ⋊ C₂. The split case is the model to follow.
- **Aut(𝕆) as split G₂ (§0.1).** Represent the automorphism functor by a smooth connected affine group, then compare it with the Chevalley pinning on groups. This needs pinned Chevalley groups from ReductiveGroups Layer 9.
- **The G₂ parabolics P and Q (§0.3).** These are the stabilizers of a null plane and a null line, with their Heisenberg and three-step radicals. The step waits on §0.1.
- **Dual groups and parameters (§§0.6 to 0.8).** These cover the inclusions SL₃ → G₂ → Spin₇ over ℂ, complex L-parameters and component groups. They depend on the spin-representation and dual-root-datum suppliers, not on the octonion work.
