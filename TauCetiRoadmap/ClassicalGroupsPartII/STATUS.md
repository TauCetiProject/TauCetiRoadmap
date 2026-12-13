<!--tauceti-status:v1 {"roadmap":"ClassicalGroupsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CG.0","remaining":"GSp coordinate Hopf algebra, central isogeny and reductivity, diagonal maximal torus, normalizer Weyl group, descent along the central cover","state":"partial"},{"id":"Layer CG.1","state":"untouched"},{"id":"Layer CG.2","remaining":"full invariant presentation over Z[t^±1], formal torus character, injectivity, primitive characters, rational character isomorphism","state":"partial"},{"id":"Layer CG.3","state":"untouched"}],"readme_sha":"5d0b742553df2be1d742a224c41366db81f0593843842aece52e6612ebe7f193","roadmap":"ClassicalGroupsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ClassicalGroupsPartII

This file documents the status of the ClassicalGroupsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The integral Laurent side of Layer CG.0 is in place: the weight lattice, the root order, the central-cover parity criterion and the Weyl action on the Laurent character algebra. So is the fundamental-exterior-character milestone of Layer CG.2. No representation theory has started. There is no GSp coordinate Hopf algebra, central isogeny, comodule category or torus character yet. None of the three statable Laurent headlines (the full and positive invariant presentations and the support criterion) has landed.

### Named results

- **The exterior-character generating function**: the exterior characters E_k, elementary symmetric in the 2g letters z_i and t/z_i, satisfy ΣE_kU^k = ∏ᵢ(1 + x_iU + tU²), with x_i = z_i + t/z_i. This is the identity behind Yu's triangular change of generators ([`mk_exteriorCharacter_eq_prod`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ExteriorCharacter.html#TauCeti.SymplecticSimilitude.mk_exteriorCharacter_eq_prod)).
- **E_d as an exterior-power trace**: for a torus point over a field acting diagonally on the symplectic basis, E_d evaluates to the trace on Λᵈ of the standard representation. This is pointwise, not yet a statement about formal characters of comodules ([`character_extPowerRep_diagGL_letterWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ExteriorCharacter.html#TauCeti.SymplecticSimilitude.character_extPowerRep_diagGL_letterWeight)).
- **Weyl invariance of the fundamental characters**: F_k = E_k − tE_{k−2} is fixed by every signed permutation of the pairs, as are all E_k ([`fundamentalCharacter_mem_invariantSubring`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ExteriorCharacter.html#TauCeti.SymplecticSimilitude.fundamentalCharacter_mem_invariantSubring)). The top character is E_{2g} = t^g ([`exteriorCharacter_two_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ExteriorCharacter.html#TauCeti.SymplecticSimilitude.exteriorCharacter_two_mul)).
- **The central-cover parity criterion**: pulling weights back along Sp₂g × 𝔾_m → GSp₂g, (m,u) ↦ (u, 2m+Σu_i), is injective. Its image is exactly the pairs with d ≡ Σu_i mod 2 ([`mem_range_coverPullback`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/Weight.html#TauCeti.SymplecticSimilitude.mem_range_coverPullback)). This is the lattice-level statement only; descent of representations (CG.0.6) is not here.
- **Dominant weights are the dominant chamber**: the weights with u₁ ≥ ⋯ ≥ u_g ≥ 0 and arbitrary m are exactly those on which every simple coroot of the existing GSp root base is nonnegative ([`mem_dominantWeights_iff_mem_dominantChamber`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/Weight.html#TauCeti.SymplecticSimilitude.mem_dominantWeights_iff_mem_dominantChamber)).

### Notable definitions and infrastructure

- **The Laurent character algebra with its Weyl action**: ℤ[X_g] as a monoid algebra, with signed permutations acting by algebra automorphisms that fix t ([`weylLaurent`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/WeylAction.html#TauCeti.SymplecticSimilitude.weylLaurent)). It is the common carrier for every fixed-ring theorem in CG.2 and CG.3.
- **The Weyl-invariant subring**: invariance is proved equivalent to being fixed by pair permutations and pair flips ([`invariantSubring`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/WeylAction.html#TauCeti.SymplecticSimilitude.invariantSubring)). This generator test is how the full presentation will check invariance.
- **The comparison with the GSp root datum**: the lattice is identified with the character lattice of the existing GSp root datum, and the hand-written root order is that datum's root order. The general root-pairing lemmas therefore apply ([`toGspCharacterLattice`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/Weight.html#TauCeti.SymplecticSimilitude.toGspCharacterLattice)).

### Roadmap coverage

Layer CG.0 is partial. The weight lattice (CG.0.3) is done, and the Laurent-algebra Weyl action (CG.0.5) is done except possibly the identification with the normalizer quotient N(T)/T, which the declarations here do not show. The matrix-group targets have not started: the GSp coordinate Hopf algebra (CG.0.1), the central isogeny and reductivity (CG.0.2), the diagonal maximal torus (CG.0.4) and cover descent (CG.0.6). Layer CG.2 is partial. Fundamental exterior characters (CG.2.3) are done, with the trace link only pointwise, and the full invariant presentation (CG.2.4) is open. Everything that needs a torus character of comodules is also open. Layers CG.1 and CG.3 are untouched.

## The frontier

- **The full invariant presentation** (`fullInvariantPresentation`, CG.2.4): the carriers, F_k and the generating function are all here. What remains is the one-pair orbit-sum recurrence, the symmetric-polynomial step over ℤ[t^±1] and the triangular change from e_k(x) to F_k.
- **The positive subring and support criterion** (CG.3.1, `mem_positiveSubring`): this is pure Laurent algebra, and it needs only the Weyl action that has already landed.
- **The positive invariant presentation** (CG.3.2): it follows the same integral argument as CG.2.4 over ℤ[t], so it is best done alongside it.
- **The GSp coordinate Hopf algebra and central isogeny** (CG.0.1–CG.0.2): these block all of CG.1 and the representation-theoretic half of CG.2 and CG.3. The README records that this carrier is not in the pinned libraries.
- **The normalizer Weyl group** (CG.0.5): identifying the signed-permutation group with N(T)(K)/T(K) for the diagonal GSp torus, which needs the torus of CG.0.4.
