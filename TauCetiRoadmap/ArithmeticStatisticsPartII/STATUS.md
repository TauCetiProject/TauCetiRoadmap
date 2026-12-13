<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Davenport-Heilbronn criterion; normal-basis index form; trace dual and discriminant-index formula; all of 1.3-1.8 and 1.10-1.16","state":"partial"}],"readme_sha":"0de4f3676a938310b7b246c516d2adbb373aa8825bf8a2d3f59306e3f270b9d4","roadmap":"ArithmeticStatisticsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArithmeticStatisticsPartII

This file documents the status of the ArithmeticStatisticsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's one layer has only just started. The cubic-ring basics are partly done: free algebras have bases that start with 1, based rings have an index form, lattices have a determinant norm, and two properties of the Davenport–Heilbronn sets are proved. The Davenport–Heilbronn maximality criterion is still open. So is everything from quartic rings onward, including Bhargava's parametrization, the binary-quartic two-descent dictionaries and the symmetric pencils, as far as the record shows.

### Named results

- **The index of ℤ[u] is a value of the index form**: in a ℤ-basis ⟨1, b₁, b₂⟩ of a cubic ring, the index of ℤ[u] is the absolute value of the index form at the coordinates of u ([index_closure_eq_natAbs_indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.index_closure_eq_natAbs_indexForm)).
- **Change of basis for the index form**: the index forms of two bases starting with 1 are related through the determinant of the 2 × 2 transition matrix, which is how the index form changes under the twisted GL₂ action ([det_mul_indexForm_eq_indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.det_mul_indexForm_eq_indexForm)).
- **One extends to a basis**: over a principal ideal domain or a local ring, a finite free algebra has a basis whose first vector is 1. ([exists_basis_zero_eq_one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Basis.html#Module.Free.exists_basis_zero_eq_one)).
- **The norm of a scaled lattice**: multiplying a lattice by c scales its determinant-lattice norm by the algebra norm of c ([detNorm_smul](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/LatticeNorm.html#Submodule.detNorm_smul)).
- **Small discriminants are Davenport–Heilbronn**: an integral cubic form whose discriminant is not divisible by p² lies in U_p ([mem_davenportHeilbronnSet_of_not_sq_dvd_discr](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/CubicMaximality.html#TauCeti.Cubic.mem_davenportHeilbronnSet_of_not_sq_dvd_discr)).

### Notable definitions and infrastructure

- **The index form of a based algebra** ([Module.Basis.indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.indexForm)) is the binary cubic det(1, ξ, ξ²). It links bases of cubic rings to binary cubic forms, as the rest of §§1.1–1.2 requires.
- **The determinant-lattice norm** ([Submodule.detNorm](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/LatticeNorm.html#Submodule.detNorm)) works for any submodule and needs no invertibility. For finitely generated lattices it is a fractional ideal, giving the layer's order comparison a norm that does not assume invertibility.
- **The order of a binary quadratic form** ([BinaryQuadraticForm.RootAlgebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Algebra.html#TauCeti.BinaryQuadraticForm.RootAlgebra)) is D[t]/(t² + bt + ac), with discriminant b² − 4ac. It is the ring needed for the local maximality count in §1.9.

### Roadmap coverage

Layer 1 is the only layer and is partial. In the opening full-lattice order comparison, only the determinant-lattice norm is done: its change of basis, scaling and fractional-ideal statements are proved and its worked examples are checked. The trace dual, the discriminant-index formula and maximality at a uniformizer are open. In §1.1, the free quotient by scalars is done. The index form is done except for the normal-basis identity (that the normal basis of R(f) has index form f). Stabilizer coordinates, the zero-divisor criterion and the étale criterion are not established in the record. §1.2 has the mod-p² and small-discriminant properties of U_p. The maximality criterion, the small-overring lemma and the index-p subring and overring counts are open. §1.9 has the binary quadratic order but not its maximality criterion or density. The record shows nothing for §§1.3–1.8, §§1.10–1.16, or the acceptance theorems in `Suggested.lean`: the quartic two-descent and ternary-pair statements. Earlier work on this roadmap may predate the record. U_p itself was defined before it, for example.

## The frontier

- **Davenport–Heilbronn maximality criterion (§1.2)**: prove that R(f) is maximal at p exactly when f lies in U_p. This needs the lemma that a cubic ring not maximal at p has an overring of index p or p², which is open. It may also need the GL₂(ℤ)-invariance of U_p, which the record does not show.
- **Normal basis has index form f (§1.1)**: show that the basis ⟨1, ω, θ⟩ of R(f) has index form f. This completes the index-form API, and the stabilizer coordinates and index-p counts build on it.
- **Full-lattice order comparison (Layer 1 introduction)**: the trace dual, the formula Disc(O) = det(M)² Disc(O′) for nested orders over ℤ or a DVR, and maximality at a uniformizer. The determinant norm is already in place.
- **Binary quadratic maximality (§1.9)**: the criterion that some r mod p has p | 2r + b and p² | r² + br + ac. Then the proportion β₂(p) = (1 − p⁻¹)(1 + p⁻¹ − p⁻³), with β₂(2) = 11/16.
- **Quartic rings and cubic resolvents (§1.3)**: Bhargava's parametrization by pairs of ternary quadratic forms. Nothing in the record has started on it.
