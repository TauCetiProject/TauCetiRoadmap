<!--tauceti-status:v1 {"roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cone duality (§0.1), algebraic boundary (§0.3), strictification (§0.5), parity for strict complexes (§0.6), splitting (§0.7), cellular pairing (§0.8)","state":"partial"},{"id":"Layer 1","remaining":"graded parity sign and root-identification class in §1.2; §§1.1, 1.3 and 1.5–1.8 not established","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0f8b843a8257f059b3ddebdf37b45b4dfbec1131b76dc86de6efca2b8dc3e9fe","roadmap":"SymplecticReidemeisterTorsionModSquares","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: SymplecticReidemeisterTorsionModSquares

This file documents the status of the SymplecticReidemeisterTorsionModSquares roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is still far off. It is the dimension-three identity between normalized symplectic torsion and the étale second Chern class. Layers 0 and 1 are partial. Symmetric Poincaré complexes, the semicharacteristic, the dual-shift sign, strongly even complexes and ungraded square classes of lines are in place. The boundary construction, strictification, the parity theorem itself and everything involving determinant lines are not. Layers 2–8 have not begun.

### Named results

- **Even Euler characteristic of strongly even complexes** — a bounded complex of finite flat modules whose terms have even rank at every prime has [even cohomological Euler characteristic on every fibre](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/StronglyEven.html#HomologicalComplex.IsStronglyEven.even_homologyEulerChar_fiber).
- **The parity criterion for the semicharacteristic** — in characteristic other than two, χ≤m has the parity of the unsigned sum of term ranks through degree m once (x, y) ↦ P(dx, y) is skew and P separates boundaries ([`homologyEulerCharLE_modEq_sum_finrank_of_skew`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Cancellation.html#CochainComplex.homologyEulerCharLE_modEq_sum_finrank_of_skew)). It comes from [Euler cancellation](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Cancellation.html#CochainComplex.sum_Icc_finrank_X_eq_homologyEulerCharLE_add), and it is the linear-algebra core of §0.6.
- **Quasi-isomorphism invariance of the semicharacteristic** — the truncated Euler characteristic χ≤m = ∑_{q≤m} (−1)^q dim H^q is [unchanged under quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Semicharacteristic.html#CochainComplex.homologyEulerCharLE_eq_of_quasiIso) and [equals dim H⁰ − dim H¹ at cutoff one](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/EulerCharacteristic/Semicharacteristic.html#CochainComplex.homologyEulerCharLE_one) when there is no negative-degree cohomology.

### Notable definitions and infrastructure

- **Symmetric Poincaré complexes.** An [ε-symmetric structure of dimension n](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/SymmetricStructure.html#CochainComplex.SymmetricStructure) is a pairing C ⊗ C → R[−n] with an [adjoint](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/SymmetricStructure.html#CochainComplex.SymmetricStructure.adjoint) C → C∨[−n]. It is Poincaré or strict according as the adjoint is a quasi-isomorphism or an isomorphism. [Shifting by a](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/SymmetricStructure.html#CochainComplex.SymmetricStructure.shift) turns (ε, n) into ((−1)^a ε, n − 2a) and preserves both predicates. Everything from the algebraic boundary to the Lagrangian volume is built on this.
- **The signed dual-shift comparison.** [(K⟦a⟧)∨ ≅ K∨⟦−a⟧](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LinearHomComplex/Shift.html#TauCeti.linearHomComplexLeftShiftIso) carries the sign (−1)^(an + a(a−1)/2), which is (−1)^n in the shift by one, and it is natural in both arguments. This pins down the §0.1 convention that the shift of a symmetric structure uses.
- **The square-class torsor of a line.** The nonzero vectors of a line modulo square scalars form [a torsor under the square-class group](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.instTorsorMultiplicativeSquareClassGroup). Every L ⊗ L has [a canonical class](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Line.html#TauCeti.SquareClassLine.tmulSelf), and RT(M, ρ) will eventually be a ratio of two such classes.

### Roadmap coverage

**Layer 0 is partial.**
- §§0.2 and 0.4 are done. The one exception is the strict hyperbolic example L ⊕ L∨[−n], which was not found.
- §0.1 is half done. The dual-shift comparison is in, but the signed cone-duality isomorphism is not. A related comparison exists: the [Hom complex out of a mapping cone is a mapping cocone of precomposition](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LinearHomComplex/MappingConePrecomp.html#TauCeti.linearHomComplexMappingConePrecompIso).
- §0.6 has its linear-algebra core but not the statement for strict symmetric complexes or local constancy.
- §0.5 has only an input: [minimal deformation retracts over local rings](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv).
- §§0.3, 0.7 and 0.8 are not found.

**Layer 1 is partial.**
- §1.4 is done.
- §1.2 is done except for the graded parity sign [(−1)^(ab)] and the scalar class of a root identification.
- §§1.1, 1.3 and 1.5–1.8 are not found.

**Layers 2–8 are untouched.** The library has a classical [Reidemeister torsion of based complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Basic.html#HomologicalComplex.reidemeisterTorsion), but not the determinant-line square-class torsion that Layer 2 defines.

## The frontier

- **§0.6 parity for strict symmetric complexes.** Apply the parity criterion to a strict symmetric structure of dimension one, using the form T(d⁰x, y) on C⁰. The closedness law [`pairing_d_eq_neg_pairing_d`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CochainComplex/SymmetricStructure.html#CochainComplex.SymmetricStructure.pairing_d_eq_neg_pairing_d) should supply the skewness. Local constancy over rings waits on §0.5.
- **§0.1 cone duality.** Give the isomorphism Cone(f)∨ ≅ Cone(f∨) up to shift, with the displayed summand interchange and Koszul sign. The mapping-cone Hom comparisons are a natural starting point.
- **§0.3 the algebraic boundary.** Put the strict ε-symmetric dimension-(n − 1) structure on the cone of the adjoint, with Lagrangian C∨[−n] and quotient C[1]. It needs cone duality.
- **§0.5 local strictification and §0.7 splitting.** Minimal models exist over local rings. What remains is transferring the pairing through the retraction, averaging it with 1/2 and spreading out to a Zariski neighbourhood. §0.7 needs only §0.2 and can start now.
- **§§1.1–1.3 graded lines and reverse-wedge duality.** These are the parity sign for graded root lines, the root-identification class and the (−1)^(n(n−1)/2) correction. All of them rest on KTheoryLowDegrees §§14.1–14.4.
