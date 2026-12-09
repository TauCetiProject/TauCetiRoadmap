<!--tauceti-status:v1 {"roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"graded parity sign and root-identification class in 1.2; sections 1.1 and 1.3 to 1.8 not established","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"8601c720ba0e405eea836381acd756c64ac922e6bd80119677d234f3c0ec0711","roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SymplecticReidemeisterTorsionModSquares

This file documents the status of the SymplecticReidemeisterTorsionModSquares roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit, the three-dimensional identity between the normalized symplectic torsion and the étale second Chern class, is far off. The only work this report can confirm is the ungraded part of §1.2 in Layer 1: square classes of nonzero vectors in a line. This is the first report on the roadmap, and it sees only the most recent work. Whether anything for the other layers landed earlier is not established here.

### Notable definitions and infrastructure

- **The square-class torsor of a line** — for a one-dimensional vector space L, the nonzero vectors modulo squares of scalars form [a torsor under the multiplicative square-class group](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.instTorsorMultiplicativeSquareClassGroup) with no preferred origin. The [ratio of two classes](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.mk_sdiv_mk) is the scalar square class relating them. This gives "a volume modulo squares" a precise meaning, and the torsion RT(M, ρ) will eventually be such a ratio.
- **The canonical class of a tensor square** — every L ⊗ L carries [a canonical square class](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.tmulSelf), the class of x ⊗ x for any nonzero x, and every class of L squares to it. This is what makes a square-root volume well defined modulo squares.
- **Transport and tensor coherence** — classes [move along linear equivalences](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.map) and multiply under tensor product. They are compatible with commutativity, associativity and [the middle-four interchange](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.map_tensorTensorTensorComm_tmul_tmulSelf) of (L ⊗ L) ⊗ (M ⊗ M). This is the rearrangement API that the determinant-line computations of Layers 1 and 2 will need.

### Roadmap coverage

Layer 1 is partial. Within §1.2, square classes in a line, the canonical class of L ⊗ L, and the ratio of two classes as a scalar class are done. §1.2 still lacks two pieces: the parity sign for swapping graded root lines and the scalar class of a root identification against a chosen generator. §§1.1 and 1.3–1.8 are not established here. Layer 0 (signed Poincaré complexes), Layer 2 (cellular torsion and the boundary theorem) and Layers 3–8 have no work visible to this report and are left unassessed rather than called untouched.

## The frontier

- **Finish §1.2 with graded root lines** — add parity to the line square classes so that swapping two root lines of parities a and b multiplies by [(−1)^(ab)]. Also define the scalar class e/ν_A from a root identification A ⊗ A ≃ L. The sign depends on §1.1.
- **§1.1 parity conventions for graded lines** — compare the supplied inverse evaluation with right-ordered evaluation, with the double inverse acting by (−1)^a. This needs the determinant lines of KTheoryLowDegrees §§14.1–14.4.
- **§1.4 strongly even complexes** — a parity condition on the terms, and its stability under shifts, duals and direct sums. It needs only `CochainComplex`, so it can start now.
- **Layer 0 conventions and symmetric Poincaré complexes (§§0.1–0.2)** — the signed shift, dual and cone conventions everything else is built on. These also rest only on Mathlib's cochain complexes and homology.
- **§1.3 reverse-wedge determinant duality** — the (−1)^(n(n−1)/2) correction and its compatibility with the Cone(id) shift. It shares the KTheoryLowDegrees prerequisite with §1.1.
