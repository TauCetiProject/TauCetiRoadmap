<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"index-p overring count; §1.1 étale, domain and stabilizer criteria; trace dual and Disc = det² formula; §1.9 maximality and densities; all of §§1.3–1.8, 1.10–1.16","state":"partial"}],"readme_sha":"0de4f3676a938310b7b246c516d2adbb373aa8825bf8a2d3f59306e3f270b9d4","roadmap":"ArithmeticStatisticsPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: ArithmeticStatisticsPartII

This file documents the status of the ArithmeticStatisticsPartII roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cubic part of the roadmap's single layer is now mostly done. The Davenport–Heilbronn maximality criterion is proved, and so are the small-overring lemma behind it, the full index-form API, the properties of U_p over ℤ and ℤ_p, and the count of index-p subrings. Only the index-p overring count and three structural criteria of §1.1 remain in the cubic part. Outside it, the order-comparison introduction and §1.9 are partial, and nothing from quartic rings onward (§§1.3–1.8, 1.10–1.16) has begun.

### Named results

- **The Davenport–Heilbronn criterion**: for an integral binary cubic form f and a prime p, the cubic ring R(f) is maximal at p exactly when f lies in U_p ([isMaximalAt_iff_mem_davenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/CubicMaximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet)).
- **Nonmaximal cubic rings have small overrings**: a cubic ring that is not maximal at p has a basis ⟨1, ω, θ⟩ for which ℤ + ℤ(ω/p) + ℤθ or ℤ + ℤ(ω/p) + ℤ(θ/p) is a ring ([exists_basis_indexForm_dvd_of_not_isMaximalAt](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/CubicMaximality.html#Module.Basis.exists_basis_indexForm_dvd_of_not_isMaximalAt)).
- **Index-p subrings are zeros mod p**: the subrings of index p in R(f) correspond to the zeros of f modulo p on ℙ¹(𝔽_p), so there are p + 1 of them when p divides f ([subringIndexEquiv](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/IndexSubring.html#Cubic.CubicAlgebra.subringIndexEquiv)).
- **The normal basis has index form f**: in the basis ⟨1, −ω, −θ⟩ of R(f), which carries the Bhargava–Shankar–Tsimerman signs, the index form is f ([indexForm_negBasis](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/IndexForm.html#Cubic.CubicAlgebra.indexForm_negBasis)).
- **The p-adic Davenport–Heilbronn set**: it is compact and open in the space of p-adic binary cubics, and its integral points are exactly U_p ([map_intCast_mem_padicDavenportHeilbronnSet_iff](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/Padic.html#TauCeti.Cubic.map_intCast_mem_padicDavenportHeilbronnSet_iff)).

### Notable definitions and infrastructure

- **The index form of a based algebra** ([Module.Basis.indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.indexForm)) is the binary cubic det(1, ξ, ξ²). It turns statements about bases and subrings of a cubic ring into statements about binary cubic forms.
- **The determinant-lattice norm** ([Submodule.detNorm](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/LatticeNorm.html#Submodule.detNorm)) works for any submodule, invertible or not. It is the part of the full-lattice order comparison that is already in place.
- **The p-adic sieve** ([padicDavenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/Padic.html#TauCeti.Cubic.padicDavenportHeilbronnSet)) is defined by allowed residue classes modulo p². It makes U_p a compact open local condition, as later mass computations need.

### Roadmap coverage

Layer 1 is the only layer, and it is partial.

- **§1.2 (cubic maximality and index-p switching)**: done except for the count of index-p overrings by double zeros that also vanish modulo p². The Davenport–Heilbronn sets (including GL₂(ℤ)-invariance and the ℤ_p version), the small-overring lemma, the criterion and the index-p subring count are proved.
- **§1.1 (binary cubics and cubic algebras)**: the free quotient by scalars and the whole index-form API are done. The tree index shows nothing for the stabilizer-coordinate adapter, the zero-divisor criterion or the étale criterion.
- **Full-lattice order comparison (introduction)**: the determinant-lattice norm is done, and a predicate for maximality at an element π, with ideal-theoretic and integral-closure characterizations, is in the tree. The tree index shows no trace dual of an order and no formula Disc(O) = det(M)² Disc(O′).
- **§1.9 (coefficient boxes and local discriminants)**: only the binary quadratic order is in place, not its maximality criterion or the densities.
- **§§1.3–1.8 and §§1.10–1.16**: untouched. The tree index shows no quartic rings, cubic resolvents, ternary pairs or sextic resolvents. The same holds for the acceptance theorems in `Suggested.lean`.

## The frontier

- **Index-p overrings of a cubic ring (§1.2)**: count the overrings of R(f) of index p by the double zeros α of f mod p with f(α′) ≡ 0 mod p² for every lift α′. The small-overring lemma and the subring correspondence it mirrors are in place.
- **Binary quadratic maximality (§1.9)**: R(f) for f = ax² + bxy + cy² is nonmaximal at p exactly when some r has p | 2r + b and p² | r² + br + ac. This is followed by the densities β₂(p) = (1 − p⁻¹)(1 + p⁻¹ − p⁻³) and β₂(2) = 11/16.
- **Remaining §1.1 criteria**: R(f) is étale over a field iff disc(f) ≠ 0, R(f) is a domain iff f has no rational linear factor, and stabilizer matrices are the inverse transposes of automorphism matrices.
- **Full-lattice order comparison**: the trace dual and the formula Disc(O) = det(M)² Disc(O′) for nested orders over ℤ or a DVR.
- **Quartic rings and cubic resolvents (§1.3)**: Bhargava's parametrization by pairs of ternary quadratic forms, the entry point to everything downstream, has not started.
