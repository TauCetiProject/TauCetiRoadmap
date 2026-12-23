<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartII","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 étale, domain and stabilizer criteria; trace dual fullness and Disc = det² Disc'; §1.9 densities for n ≥ 3; all of §§1.3–1.8, 1.10–1.17","state":"partial"}],"readme_sha":"81acd93101e7de3a0b6bc184d726efce87b18b89f95011c82ebe8df1853a1bb8","roadmap":"ArithmeticStatisticsPartII","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: ArithmeticStatisticsPartII

This file documents the status of the ArithmeticStatisticsPartII roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The binary-cubic maximality theory of §1.2 is now complete: the Davenport–Heilbronn criterion, the small-overring lemma, and the counts of index-p subrings and index-p overrings. The binary quadratic part of §1.9 is also done. Three structural criteria of §1.1, part of the order-comparison introduction and the higher-degree density formulas are still missing. None of the dictionaries from quartic rings onward (§§1.3–1.8, §§1.10–1.17) has started.

### Named results

- **The Davenport–Heilbronn criterion**: for an integral binary cubic form f and a prime p, the cubic ring R(f) is maximal at p exactly when f lies in U_p ([isMaximalAt_iff_mem_davenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/Maximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet)).
- **Nonmaximal cubic rings have small overrings**: a cubic ring that is not maximal at p has a basis ⟨1, ω, θ⟩ for which ℤ + ℤ(ω/p) + ℤθ or ℤ + ℤ(ω/p) + ℤ(θ/p) is a ring ([exists_basis_indexForm_dvd_of_not_isMaximalAt](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/Maximality.html#Module.Basis.exists_basis_indexForm_dvd_of_not_isMaximalAt)).
- **Index-p subrings are zeros mod p**: the subrings of index p in R(f) correspond to the zeros of f modulo p on ℙ¹(𝔽_p) ([subringIndexEquiv](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Index/Subring.html#Cubic.CubicAlgebra.subringIndexEquiv)).
- **Index-p overrings are zeros mod p²**: the rings containing R(f) with index p correspond to the points of ℙ¹(𝔽_p) at which every integral lift is a zero of f modulo p² ([card_overring_index_eq_card_projectiveZerosModSq](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Index/Overring.html#Cubic.CubicAlgebra.card_overring_index_eq_card_projectiveZerosModSq)).
- **Binary quadratic maximality**: the order of ax² + bxy + cy² fails to be maximal at p exactly when some residue r has p | 2r + b and p² | r² + br + ac ([isMaximalAt_rootAlgebra_iff](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/QuadraticMaximality.html#TauCeti.BinaryQuadraticForm.isMaximalAt_rootAlgebra_iff)). The proportion of maximal forms is β₂(p) = (1 − p⁻¹)(1 + p⁻¹ − p⁻³), which gives 11/16 at p = 2 ([maximalProportion_eq](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/QuadraticMaximality.html#TauCeti.BinaryQuadraticForm.maximalProportion_eq)).

### Notable definitions and infrastructure

- **The index form of a based algebra** ([Module.Basis.indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.indexForm)) is the binary cubic det(1, ξ, ξ²). It turns statements about bases, subrings and overrings of a cubic ring into statements about binary cubic forms.
- **Overrings of index n as ideals** ([RingHom.overringEquivIdeal](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/OverringIdeal.html#RingHom.overringEquivIdeal)) applies to any injective ring map in which n is invertible. It reduces the search for overrings to a search for ideals, and is the mechanism behind the overring count.
- **The p-adic Davenport–Heilbronn set** ([padicDavenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/Padic.html#TauCeti.Cubic.padicDavenportHeilbronnSet)) is compact and open, and its integral points are exactly U_p. This makes U_p a local condition of the kind later mass computations need.

### Roadmap coverage

Layer 1 is the only layer, and it is partial.

- **§1.2 (cubic maximality and index-p switching)**: done.
- **§1.1 (binary cubics and cubic algebras)**: the free quotient by scalars and the whole index-form API are done. The tree index holds nothing for the stabilizer-coordinate adapter, the zero-divisor (domain) criterion or the étale criterion.
- **Full-lattice order comparison (introduction)**: done here are the determinant-lattice norm with its change-of-basis and scaling rules, and maximality at a uniformizer. A trace dual of submodules is defined in the tree, but its fullness and finiteness for orders in étale algebras are not proved. The tree index also has no order-level formula Disc(O) = det(M)² Disc(O′).
- **§1.9 (coefficient boxes and local discriminants)**: the binary quadratic order, its maximality criterion and β₂ are done. The binary density formulas α_n(p) and β_n(p) for n ≥ 3 are not in the tree index.
- **§§1.3–1.8 and §§1.10–1.17**: untouched. Only the pinned binary-quartic carriers are in place: the invariants I and J and the curve E_{I,J}. There are no quartic rings, cubic resolvents, quartic cubic invariants, ternary cubics, ternary pairs or sextic resolvents.

## The frontier

- **Remaining §1.1 criteria**: show that R(f) over a field is étale iff disc(f) ≠ 0, and that R(f) is a domain iff f has no rational linear factor. Also show that stabilizer matrices are the inverse transposes of automorphism matrices. The index form and the trace discriminant of R(f) are already available.
- **Binary density formulas (§1.9)**: prove α_n(p) and β_n(p) = (1 − p⁻²)(1 − p⁻³) for n ≥ 3, with the separate prime-2 cases. This needs Part I's binary local proportion and binary form order.
- **Full-lattice order comparison**: prove that the trace dual of an order is full and finite, and prove Disc(O) = det(M)² Disc(O′) for nested orders over ℤ or a DVR.
- **Quartic rings and cubic resolvents (§1.3)**: Bhargava's parametrization by pairs of ternary quadratic forms, the entry point to everything downstream, has not started.
- **Binary quartic orbits (§1.5)**: the covariants, the cubic invariant and the classification of PGL₂-orbits by it. These can build on the pinned invariants I and J and the curve E_{I,J}.
