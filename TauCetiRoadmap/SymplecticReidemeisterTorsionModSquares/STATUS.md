<!--tauceti-status:v1 {"roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.1–0.3 and 0.5–0.8: sign conventions, symmetric Poincaré complexes, algebraic boundary, strictification, parity, splitting, cellular pairing","state":"partial"},{"id":"Layer 1","remaining":"graded parity sign and root-identification class in §1.2; §§1.1 and 1.3–1.8 not established","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0f8b843a8257f059b3ddebdf37b45b4dfbec1131b76dc86de6efca2b8dc3e9fe","roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SymplecticReidemeisterTorsionModSquares

This file documents the status of the SymplecticReidemeisterTorsionModSquares roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is far off. It is the identity in dimension three between the normalized symplectic torsion and the étale second Chern class. Two foundational pieces are in place: the square-class bookkeeping for lines from §1.2, without grading, and the semicharacteristic of §0.4. The rest of Layers 0 and 1 is partial. Searches of the library find nothing yet for the torsion itself, the boundary theorem, the two transformations, mapping tori or the density argument, so Layers 2–8 have not begun.

### Notable definitions and infrastructure

- **The square-class torsor of a line.** For a one-dimensional vector space L, the nonzero vectors modulo squares of scalars form [a torsor under the multiplicative square-class group](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.instTorsorMultiplicativeSquareClassGroup), with no preferred origin. [The ratio of two classes](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.mk_sdiv_mk) is the scalar class relating them. Classes [move along linear equivalences](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.map) compatibly with the tensor rearrangements. This gives "a volume modulo squares" a precise meaning, and RT(M, ρ) will eventually be such a ratio.
- **The canonical class of a tensor square.** Every L ⊗ L carries [a canonical square class](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.tmulSelf): the class of x ⊗ x for any nonzero x. Every class of L squares to it, and the middle-four interchange preserves it. This is what will make the square-root volume of a Lagrangian in §1.8 well defined modulo squares.
- **The semicharacteristic.** The [truncated Euler characteristic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Semicharacteristic.html#CochainComplex.homologyEulerCharLE) χ≤m = ∑_{q≤m} (−1)^q dim H^q is [invariant under quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Semicharacteristic.html#CochainComplex.homologyEulerCharLE_eq_of_quasiIso) and additive on direct sums. When there is no negative-degree cohomology, it [reduces to dim H⁰ − dim H¹ at cutoff one](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Semicharacteristic.html#CochainComplex.homologyEulerCharLE_one). This is the χ½ whose evenness appears in both the boundary theorem and the normalization [(−1)^(χ½/2)].

### Roadmap coverage

**Layer 0 is partial.** §0.4 is done: the cutoff sum, its finite-interval form, quasi-isomorphism invariance, direct-sum additivity and the dim H⁰ − dim H¹ value. The remaining sections are not in the library: the signed dual-shift and cone-duality comparisons (§0.1), symmetric Poincaré complexes (§0.2), the algebraic boundary (§0.3), local strictification (§0.5), the parity theorem (§0.6), the splitting (§0.7) and the cellular pairing (§0.8).

**Layer 1 is partial.** The ungraded part of §1.2 is done. Two parts of §1.2 remain: the parity sign for swapping graded root lines, and the scalar class of a root identification against a chosen generator. §§1.1 and 1.3–1.8 are not found.

**Layers 2–8 are untouched.** The library does have a [Reidemeister torsion of based complexes of vector spaces](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Basic.html#HomologicalComplex.reidemeisterTorsion). That is the classical based invariant, not the determinant-line square-class torsion of non-acyclic self-dual systems that Layer 2 defines.

## The frontier

- **§0.1 sign conventions.** Give the dual-shift comparison, with (−1)^q in degree q, and the cone-duality isomorphism with its Koszul sign, as identifications on Mathlib's cochain complexes. This needs nothing else.
- **§0.2 symmetric Poincaré complexes, then the §0.6 parity theorem.** Define ε-symmetric dimension-n structures, their adjoint, and the Poincaré and strict predicates. Then prove that for strict symmetric complexes, χ≤0 has the parity of the lower term dimensions. Now that §0.4 is in place, this also needs the local strictification of §0.5.
- **§1.4 strongly even complexes.** Define the even-rank condition on terms, and prove its stability under shifts, duals and direct sums and the evenness of the Euler characteristic. This needs only `CochainComplex`, so it can start now.
- **Finish §1.2 with graded root lines.** Add parity, so that swapping root lines of parities a and b multiplies by [(−1)^(ab)]. Also define the scalar class e/ν_A of a root identification A ⊗ A ≃ L. The sign depends on the graded-line conventions of §1.1, which rest on KTheoryLowDegrees §§14.1–14.4.
- **§1.3 reverse-wedge determinant duality.** Prove the (−1)^(n(n−1)/2) correction and its compatibility with the Cone(id) shift. It has the same KTheoryLowDegrees prerequisite as §1.1.
