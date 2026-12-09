<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsClebschGordan","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 coupled basis: coupledVector, intertwining, completeness, unitary decomposition, uniqueness; uniqueness by recursion (§1.7)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"c915514d68447cba26630907b75bf1b567ceef47d16c7412ccf647c8abc380f2","roadmap":"SpecialFunctionsClebschGordan","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsClebschGordan

This file documents the status of the SpecialFunctionsClebschGordan roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done at the level of the coefficients themselves. The Clebsch–Gordan coefficient is defined, and its orthogonality, symmetries, recursions and special values are proved. The coupled basis in the tensor product, which gives those coefficients their representation-theoretic meaning, has not landed. Layers 2 to 6 (the 3-j symbol, products of matrix elements, Hahn polynomials, the 6-j symbol and Racah polynomials) have not begun.

### Named results

- **Orthogonality of the Clebsch–Gordan coefficients** — in the coupled indices, for an admissible triple and an in-range magnetic number, the sum over product indices gives δ_{jj'}δ_{mm'} ([`sum_clebschGordan_mul_clebschGordan`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Orthogonality.html#TauCeti.SU2.sum_clebschGordan_mul_clebschGordan)); in the product indices, the sum over all admissible j and m gives δ_{m₁m₁'}δ_{m₂m₂'} ([`sum_clebschGordan_mul_clebschGordan_right`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Orthogonality.html#TauCeti.SU2.sum_clebschGordan_mul_clebschGordan_right)). Edmonds (3.5.3)–(3.5.4).
- **The symmetries of the coefficient** — exchanging the two spins or reversing all magnetic numbers multiplies the coefficient by (−1)^{j₁+j₂−j}, and exchanging the second spin with the coupled one introduces (−1)^{j₁−m₁}√((2j+1)/(2j₂+1)) ([`clebschGordan_swap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Symmetry.html#TauCeti.SU2.clebschGordan_swap), [`clebschGordan_reflect`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Symmetry.html#TauCeti.SU2.clebschGordan_reflect), [`clebschGordan_rotate`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Symmetry.html#TauCeti.SU2.clebschGordan_rotate)).
- **The raising and lowering recursions** — Edmonds (3.5.9)–(3.5.10), shifted so that no index goes negative and proved for all indices ([`clebschGordan_raising`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recursion.html#TauCeti.SU2.clebschGordan_raising), [`clebschGordan_lowering`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Recursion.html#TauCeti.SU2.clebschGordan_lowering)).
- **The Condon–Shortley phase** — the coefficient (j₁ j₁ j₂ (j−j₁) | j j) is positive for every admissible triple, so Racah's formula carries the standard sign convention ([`clebschGordan_pos`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SpecialValues.html#TauCeti.SU2.clebschGordan_pos)).
- **The stretched coefficient** — for j = j₁ + j₂ the coefficient is the positive square root of an explicit ratio of factorials. Its spin-one-half case, and the values for coupling with and to spin zero, are also proved ([`clebschGordan_stretched`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/SpecialValues.html#TauCeti.SU2.clebschGordan_stretched)).

### Notable definitions and infrastructure

- **The Clebsch–Gordan coefficient by Racah's formula** ([`clebschGordan`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Basic.html#TauCeti.SU2.clebschGordan)) — a total, real-valued function of doubled spins and indices, with the selection rules and an evaluation lemma for the case where a single summand contributes. Every special value above is computed from that lemma.
- **Admissible triples** ([`IsTriad`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Triad.html#TauCeti.SU2.IsTriad)) — the triangle-and-parity condition, with an explicit index k and [the dimension count](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Triad.html#TauCeti.SU2.sum_isTriad_succ) Σ(2j+1) = (2j₁+1)(2j₂+1). It also supplies the reindexing that turns sums over admissible j into sums over a range, which the product-index orthogonality uses.
- **The triangle coefficient** ([`triangleCoefficient`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ClebschGordan/Basic.html#TauCeti.SU2.triangleCoefficient)) — DLMF's Δ, positive and invariant under permutations of its spins. The 3-j and 6-j formulas of Layers 2 and 5 will reuse it.

### Roadmap coverage

Layer 1 is partial. §§1.1, 1.2, 1.4, 1.5 and 1.6 are done, and so are both recursions of §1.7. The Condon–Shortley phase from §1.3 is also proved. The rest of §1.3 has not appeared: the coupled vector, its intertwining property, completeness, the unitary decomposition of the tensor product, and uniqueness of the coupled basis. Neither has the "uniqueness by recursion" statement of §1.7. Layers 2, 3, 4, 5 and 6 are untouched.

## The frontier

- **The 3-j symbol (Layer 2)** — the definition, its conversions to DLMF 34.1.1 and 34.2.4, its permutation and reversal symmetries, and its orthogonality. These follow from §§1.2, 1.4 and 1.5, which are all now available, so this is the nearest layer.
- **The coupled basis (§1.3)** — the coupled vector in the algebraic tensor product, the intertwining property, completeness, the unitary decomposition and uniqueness. The intertwining property needs the raising and lowering operators of SpecialFunctionsSU2MatrixElements and Tau Ceti's tensor product of continuous representations. The coefficient-level orthogonality already proved should give orthonormality directly.
- **Hahn polynomials (Layer 4)** — defining `hahn` and identifying the coefficients with Hahn polynomials, then Hahn orthogonality from §1.4. §4.1 also needs the 3-j symbol of §§2.1 and 2.4 and the terminating series of SpecialFunctionsGeneralizedHypergeometric.
- **The 6-j symbol (Layer 5)** — Racah's formula, the recoupling theorem and the sum rules, built on Layers 1 and 2. A q-deformed 6-j theory for U_q(sl₂), including a Biedenharn–Elliott pentagon identity at generic q, already exists in Tau Ceti under QuantumGroups. It is not the classical SU(2) symbol of this roadmap.
- **Products of matrix elements (Layer 3)** — the Clebsch–Gordan series and the integral of three matrix elements. These wait on the coupled basis of §1.3 and on the 3-j symbol.
