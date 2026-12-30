<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 stabilizer coordinates; trace dual fullness and Disc = det² Disc'; §1.5 from the cubic invariant on; odd-p α_n, β_n for n ≥ 3; §§1.3–1.4, 1.6–1.8, 1.10–1.17","state":"partial"}],"readme_sha":"81acd93101e7de3a0b6bc184d726efce87b18b89f95011c82ebe8df1853a1bb8","roadmap":"ArithmeticStatisticsPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ArithmeticStatisticsPartII

This file documents the status of the ArithmeticStatisticsPartII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The binary-cubic theory is nearly finished. §1.2 (Davenport–Heilbronn maximality and index-p switching) is complete, and §1.1 lacks only the stabilizer-coordinate adapter. The binary quartic section §1.5 has its foundations, the order-comparison introduction and §1.9 are partial, and none of the dictionaries from quartic rings onward has started.

### Named results

- **The Davenport–Heilbronn criterion**: for an integral binary cubic form f and a prime p, the cubic ring R(f) is maximal at p exactly when f lies in U_p ([isMaximalAt_iff_mem_davenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/Maximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet)).
- **Index-p switching**: the index-p subrings of R(f) correspond to the zeros of f on ℙ¹(𝔽_p) ([subringIndexEquiv](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Index/Subring.html#Cubic.CubicAlgebra.subringIndexEquiv)). The index-p overrings correspond to the points where every integral lift is a zero of f modulo p² ([card_overring_index_eq_card_projectiveZerosModSq](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Index/Overring.html#Cubic.CubicAlgebra.card_overring_index_eq_card_projectiveZerosModSq)).
- **The étale criterion for cubic algebras**: R(f) is étale exactly when disc(f) is a unit, so over any field, imperfect ones included, exactly when disc(f) ≠ 0 ([etale_iff_isUnit_discr](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Etale.html#Cubic.CubicAlgebra.etale_iff_isUnit_discr), [etale_iff_discr_ne_zero](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Etale.html#Cubic.CubicAlgebra.etale_iff_discr_ne_zero)).
- **The domain criterion**: over an integral domain, R(f) is a domain exactly when f has no nonzero zero. Over a field, R(f) is a field exactly when f has no projective zero ([isDomain_iff_forall_eval_ne_zero](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Domain.html#Cubic.CubicAlgebra.isDomain_iff_forall_eval_ne_zero), [isField_iff_projectiveZeros_eq_empty](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Domain.html#Cubic.CubicAlgebra.isField_iff_projectiveZeros_eq_empty)).
- **Binary quadratic maximality**: the order of ax² + bxy + cy² fails to be maximal at p exactly when some residue r has p | 2r + b and p² | r² + br + ac. The proportion of maximal forms is β₂(p) = (1 − p⁻¹)(1 + p⁻¹ − p⁻³) ([isMaximalAt_rootAlgebra_iff](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/QuadraticMaximality.html#TauCeti.BinaryQuadraticForm.isMaximalAt_rootAlgebra_iff), [maximalProportion_eq](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/QuadraticMaximality.html#TauCeti.BinaryQuadraticForm.maximalProportion_eq)).

### Notable definitions and infrastructure

- **The index form of a based algebra** ([Module.Basis.indexForm](https://taucetiproject.org/docs/TauCeti/RingTheory/CubicRing/IndexForm.html#Module.Basis.indexForm)) is the binary cubic det(1, ξ, ξ²). It turns questions about subrings and overrings of a cubic ring into questions about binary cubic forms.
- **Everywhere local solubility of binary quartics** ([IsEverywhereLocallySoluble](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/LocallySoluble.html#TauCeti.BinaryQuartic.IsEverywhereLocallySoluble)) is solubility of z² = f(x, y) at every place of a number field. Over ℚ it reduces to ℝ and every ℚ_p. It is the local condition the 2-Selmer dictionaries will impose.
- **The p-adic Davenport–Heilbronn set** ([padicDavenportHeilbronnSet](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/DavenportHeilbronn/Padic.html#TauCeti.Cubic.padicDavenportHeilbronnSet)) is compact and open, and its integral points are exactly U_p. This makes U_p a local condition usable in later mass computations.

### Roadmap coverage

Layer 1 is the only layer, and it is partial.

- **§1.2**: done.
- **§1.1**: done except the based coordinates for cubic stabilizers, for which the tree index has nothing.
- **Full-lattice order comparison (introduction)**: the determinant-lattice norm and maximality at a uniformizer are done, including the [equivalence with absence of proper finite overorders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/LocalMaximality.html#TauCeti.IntegralOrder.isMaximalAt_iff_isMaximalOrder) and its ℤ_p specialisation. Still missing are fullness and finiteness of the trace dual, and Disc(O) = det(M)² Disc(O′) for nested orders.
- **§1.5**: the opening items are in the tree. These are the PGL₂ action with invariant I and J (over ℤ its orbits agree with the GL₂(ℤ)-orbits), solubility and local solubility, the covariants g₄ and g₆, and their syzygy. Nothing from the cubic invariant onward is there.
- **§1.9**: the binary quadratic criterion and β₂ are done, as are α₂(2) = 1/2 and α_n(2) = 3/8 for n ≥ 3 ([binaryLocalProportion_two_of_three_le](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/Binary.html#TauCeti.binaryLocalProportion_two_of_three_le)). The odd-prime α_n(p) for n ≥ 3 and β_n(p) for n ≥ 3 are not in the tree index.
- **§§1.3, 1.4, 1.6–1.8 and 1.10–1.17**: untouched; the tree has no quartic rings, cubic resolvents or sextic resolvents.

## The frontier

- **Cubic stabilizer coordinates (§1.1)**: show that an automorphism of R(f) acts on the stabilizer of f by the inverse transpose of its quotient matrix, compatibly with composition. This is the last item of §1.1.
- **Cubic invariant of a binary quartic (§1.5)**: define the square class z(g) through the covariants, prove that it is a PGL₂-orbit invariant and that it determines the orbit when K ≠ 𝔽₅. Its prerequisites are in place.
- **Full-lattice order comparison**: prove that the trace dual of an order in an étale algebra is full and finite, and prove Disc(O) = det(M)² Disc(O′) over ℤ or a DVR.
- **Binary density formulas (§1.9)**: prove the odd-prime α_n(p) for n ≥ 3 and β_n(p) = (1 − p⁻²)(1 − p⁻³). For this, Part I's binary form order must be transferred across the measure-zero loci f₀ = 0 and Δ = 0.
- **Quartic rings and cubic resolvents (§1.3)**: Bhargava's parametrization by pairs of ternary quadratic forms has not started; everything downstream depends on it.
