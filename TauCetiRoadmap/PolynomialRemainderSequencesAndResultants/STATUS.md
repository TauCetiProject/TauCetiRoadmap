<!--tauceti-status:v1 {"roadmap":"PolynomialRemainderSequencesAndResultants","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2 gcd with the derivative (separable_squarefreeFactor, gcd_derivative_eq_prod_squarefreeFactor_pow) and 4.3 Yun's algorithm","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.2: signature_bezout_eq_add and signature_bezout_eq_cauchyIndex","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"45f9cfe04e4011f229d86d17dcd32cef85822aa393899c1b8a61c9909466dcea","roadmap":"PolynomialRemainderSequencesAndResultants","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: PolynomialRemainderSequencesAndResultants

This file documents the status of the PolynomialRemainderSequencesAndResultants roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the seven layers are done: Newton's form of the interpolant (Layer 1), pseudo-division (Layer 2), the Euclidean algorithm with its signed and pseudo-remainder sequences (Layer 3), the Mason–Stothers theorem (Layer 5), and resultants under specialization with binomial resultants and trinomial discriminants (Layer 7). Two layers are partial. Squarefree decomposition has the decomposition itself but not the gcd with the derivative or Yun's algorithm. The Bézout matrix has its rank but not its signature.

### Named results

- **The Mason–Stothers theorem** — over any field, if `a + b + c = 0` with `a, b` coprime and `a′, b′, c′` not all zero, then the largest degree plus one is at most the number of distinct roots of `abc`. Davenport's inequality and Fermat's theorem for polynomials follow from it ([`mason_stothers`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/MasonStothers.html#TauCeti.Polynomial.mason_stothers)).
- **Swan's formula** — over any commutative ring, the discriminant of `Xⁿ + aXᵏ + b` is `(−1)^{n(n−1)/2} b^{k−1} S^d` with `d = gcd(n, k)` and `S` explicit. It is built on the resultant of two binomials `Xʳ − a`, `Xˢ − b` ([`discr_X_pow_add_C_mul_X_pow_add_C`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Trinomial.html#Polynomial.discr_X_pow_add_C_mul_X_pow_add_C), [`resultant_X_pow_sub_C_X_pow_sub_C`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Trinomial.html#Polynomial.resultant_X_pow_sub_C_X_pow_sub_C)).
- **Resultants under specialization** — a resultant over a commutative ring maps to zero in an algebraically closed field exactly when both top coefficients vanish there or the images share a root. This yields the extension theorem for two polynomials ([`map_resultant_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Specialization.html#Polynomial.map_resultant_eq_zero_iff), [`eval_resultant_finSuccEquiv_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Specialization.html#MvPolynomial.eval_resultant_finSuccEquiv_eq_zero_iff)).
- **The rank of the Bézout matrix** — if `deg g ≤ deg f`, the Bézout matrix of `f, g` at size `deg f` has rank `deg f − deg gcd(f, g)` (Basu–Pollack–Roy, Theorem 9.4; [`rank_bezout`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Bezout/Rank.html#Polynomial.rank_bezout)).
- **The squarefree decomposition** — over a field, `f = lc(f) ∏ gᵢⁱ`, where `gᵢ` is the product of the monic irreducible factors of multiplicity exactly `i`. It is unique among monic, squarefree, pairwise coprime families ([`C_leadingCoeff_mul_prod_squarefreeFactor_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Squarefree/Decomposition.html#Polynomial.C_leadingCoeff_mul_prod_squarefreeFactor_pow), [`squarefreeFactor_eq_of_C_mul_prod_pow_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Squarefree/Decomposition.html#Polynomial.squarefreeFactor_eq_of_C_mul_prod_pow_eq)).

### Notable definitions and infrastructure

- **Pseudo-division over a commutative ring.** [`pseudoQuo`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PseudoDivision.html#Polynomial.pseudoQuo) and [`pseudoRem`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PseudoDivision.html#Polynomial.pseudoRem) satisfy [`lc(g)^δ f = q g + r`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PseudoDivision.html#Polynomial.C_leadingCoeff_pow_mul_eq). Over a field they reduce to scalar multiples of Euclidean division, and they commute with degree-preserving base change.
- **The Euclidean remainder sequence and its relatives.** [`xgcdRemainder`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.xgcdRemainder) and [`IsXgcdLength`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength) carry the Bézout, determinant and gcd invariants and the degree theory. Mathlib's Sturm sequence is [identified with these remainders](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Sturm/Sequence.html#Polynomial.IsXgcdLength.sturmSeq_eq) under the signs `+, +, −, −, …`. The [pseudo-remainder sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PseudoDivision.html#Polynomial.pseudoRemSeq) is [the same sequence up to nonzero scalars](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength.exists_pseudoRemSeq_eq) over a field, and over a domain [after mapping to the fraction field](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength.exists_map_pseudoRemSeq_eq).
- **Signatures of antitriangular and Hankel matrices.** An antitriangular matrix with positive antidiagonal has an [explicit signature](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Antitriangular.html#Matrix.signature_of_antitriangular) (BPR, Lemma 9.5). The Hankel matrix of a polynomial of degree `d` has [signature](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Signature.html#Polynomial.signature_hankelMatrix_coeff_succ) `sign(lc)` for odd `d` and `0` for even `d`. This is the block computation the signature step of 6.2 uses.

### Roadmap coverage

Layers 1, 2, 3, 5 and 7 are done.
- **Layer 1:** the divided-difference recurrence and Newton's form.
- **Layer 2:** the identity, degree bound, uniqueness, common divisors and base change.
- **Layer 3:** remainders and cofactors with their invariants, degrees and length, the signed remainder sequence, and the pseudo-remainder sequence with its domain corollary.
- **Layer 5:** Mason–Stothers, Davenport and the Fermat corollary. Lang's coprimality-free form of Davenport, a prose corollary, is not in the index.
- **Layer 7:** specialization, binomials and Swan's formula, with the `k = 1` case and the extension corollary.

Layer 4 is done for 4.1, the squarefree factors with existence, uniqueness and the radical. Sections 4.2 and 4.3 are untouched: the index has no `separable_squarefreeFactor`, `gcd_derivative_eq_prod_squarefreeFactor_pow`, `div_gcd_derivative_eq`, or Yun definitions.

Layer 6 has 6.1, the rank and its Euclidean step. 6.2 is missing: neither `signature_bezout_eq_add` nor `signature_bezout_eq_cauchyIndex` is in the index.

## The frontier

- **The signature step of the Bézout matrix (6.2)** — `signature_bezout_eq_add` over an ordered field. The antitriangular and Hankel signatures it needs have landed.
- **Signature equals Cauchy index (6.2)** — `signature_bezout_eq_cauchyIndex` over a real closed field, by induction from the step. Tau Ceti's Cauchy-index recurrence `cauchyIndex_univ_eq_add_cauchyIndex_neg_mod` is the other ingredient.
- **The gcd with the derivative (4.2)** — separability of each `gᵢ` and the formula `gcd(f, f′) = ∏ gᵢ^{i−1}` when `char F = 0` or `deg f < char F`, with the squarefree part `f / gcd(f, f′)`. The squarefree decomposition it refines is in place.
- **Yun's algorithm (4.3)** — `yunV`, `yunW`, `yunFactor`, their invariants and `yunFactor_eq_squarefreeFactor`. This needs 4.2.
