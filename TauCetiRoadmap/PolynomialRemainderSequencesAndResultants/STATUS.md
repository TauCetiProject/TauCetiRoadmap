<!--tauceti-status:v1 {"roadmap":"PolynomialRemainderSequencesAndResultants","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"pseudoQuo/pseudoRem with the pseudo-division identity, degree bound, uniqueness, common divisors and base change","state":"untouched"},{"id":"Layer 3","remaining":"3.3: IsXgcdLength.sturmSeq_eq and pseudoRemSeq with exists_pseudoRemSeq_eq","state":"partial"},{"id":"Layer 4","remaining":"squarefreeFactor, gcd with the derivative, and Yun's algorithm (yunV, yunW, yunFactor)","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"rank_bezout and signature_bezout_eq_cauchyIndex with their Euclidean steps","state":"untouched"},{"id":"Layer 7","remaining":"map_resultant_eq_zero_iff, the binomial resultant and Swan's trinomial discriminant formula","state":"untouched"}],"readme_sha":"45f9cfe04e4011f229d86d17dcd32cef85822aa393899c1b8a61c9909466dcea","roadmap":"PolynomialRemainderSequencesAndResultants","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: PolynomialRemainderSequencesAndResultants

This file documents the status of the PolynomialRemainderSequencesAndResultants roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the seven layers are done: Newton's form of the interpolant (Layer 1) and the Mason–Stothers theorem with Davenport's inequality (Layer 5). The Euclidean algorithm (Layer 3) is partial: its remainder and cofactor sequences and their degree theory are proved, but the comparison with signed and pseudo-remainder sequences is missing. Pseudo-division, squarefree decomposition with Yun's algorithm, the rank and signature of the Bézout matrix, and the resultant results of Layer 7 have not begun.

### Named results

- **The Mason–Stothers theorem** — over any field, if `a + b + c = 0` with `a, b` coprime and `a′, b′, c′` not all zero, then `max deg + 1` is at most the number of distinct roots of `abc` ([`mason_stothers`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/MasonStothers.html#TauCeti.Polynomial.mason_stothers)).
- **Davenport's inequality** — `deg f + 2 ≤ 2 deg(f³ − g²)` for coprime `f, g`, not both constant, when `2, 3 ≠ 0` ([`davenport`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/MasonStothers.html#TauCeti.Polynomial.davenport)).
- **Fermat's theorem for polynomials** — if `n ≠ 0` in the field and `uⁿ + vⁿ = wⁿ` with `u, v` coprime and not all three constant, then `n ≤ 2` ([`fermat_le_two`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/MasonStothers.html#TauCeti.Polynomial.fermat_le_two)).
- **Newton's interpolation formula** — on distinct nodes over any field, the Lagrange interpolant is `∑ c(i,k) (X − a_i)⋯(X − a_{i+k−1})`, and its coefficients satisfy the divided-difference recurrence ([`interpolate_Ico_eq_sum_C_coeff_mul_nodal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange/Newton.html#Lagrange.interpolate_Ico_eq_sum_C_coeff_mul_nodal), [`coeff_interpolate_Ico_succ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Lagrange/Newton.html#Lagrange.coeff_interpolate_Ico_succ)).
- **The degree theory of the extended Euclidean algorithm** — if `deg g ≤ deg f`, the quotient degrees satisfy `∑ (deg qᵢ + 1) = deg f − deg r_ℓ + ℓ ≤ deg f + deg g + 1`, and the cofactors have exact degrees, following von zur Gathen–Gerhard ([`IsXgcdLength.sum_natDegree_div_add_one`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength.sum_natDegree_div_add_one)).

### Notable definitions and infrastructure

- **The Euclidean remainder and cofactor sequences** ([`xgcdRemainder`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.xgcdRemainder), [`xgcdCofactorLeft`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.xgcdCofactorLeft), [`xgcdCofactorRight`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.xgcdCofactorRight)) are indexed by `ℕ` and carry the Bézout, determinant and gcd invariants at every index. The Bézout-matrix rank and signature arguments of Layer 6 are designed to run on these sequences.
- **The length predicate** [`IsXgcdLength`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength) marks the last nonzero remainder. It is proved to exist, to be unique and to be at most `deg g + 1`. It also ties the sequences to Mathlib's extended gcd: [`IsXgcdLength.xgcdAux_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExtendedEuclid.html#Polynomial.IsXgcdLength.xgcdAux_eq) identifies `xgcdAux` with `(r_ℓ, t_ℓ, s_ℓ)`.

### Roadmap coverage

Layer 1 is done: the recurrence, the addition of a node and Newton's form are all proved. Layer 5 is done: the Mason–Stothers bound, Davenport's inequality and the Fermat corollary are all proved. Lang's form of Davenport without coprimality, a prose corollary, does not appear in the index. Layer 3 is partial: everything in 3.1 and 3.2 is proved, but 3.3 is not. No declaration identifies `Polynomial.sturmSeq` with the Euclidean sequence, and no `pseudoRemSeq` exists. Layers 2, 4, 6 and 7 are untouched. The index has no `pseudoQuo` or `pseudoRem`, no `squarefreeFactor` or Yun definitions, no general `rank_bezout` or `signature_bezout_eq_cauchyIndex`, and no `map_resultant_eq_zero_iff`, binomial resultant or Swan's formula. The Bézout matrix itself exists from HypergeometricMotives, together with a Hermite-matrix rank lemma, but the general rank theorem of this roadmap does not.

## The frontier

- **Pseudo-division (Layer 2)** — `pseudoQuo` and `pseudoRem` over a commutative ring, with the identity `lc(g)^δ f = q g + r`, the degree bound, uniqueness, common divisors and base change. Nothing blocks this, and the pseudo-remainder half of 3.3 needs it.
- **Signed remainders (3.3)** — the statement `IsXgcdLength.sturmSeq_eq`, which identifies Mathlib's `sturmSeq` with the Euclidean remainders under the sign pattern `+, +, −, −, …`. Layer 3's sequences are now in place, so this is the nearest Layer 3 target.
- **Rank of the Bézout matrix (6.1)** — the Euclidean step `rank_bezout_eq_add_rank_bezout_neg_mod` and `rank_bezout`. These need only Layer 3, which now has what they use, and the Bézout matrix from HypergeometricMotives.
- **Squarefree decomposition and Yun's algorithm (Layer 4)** — `squarefreeFactor` with existence and uniqueness, the formula for `gcd(f, f′)` when `char F = 0` or `deg f < char F`, and the correctness of Yun's algorithm. Nothing has begun.
- **Resultants (Layer 7)** — vanishing under specialization into an algebraically closed field, the binomial resultant and Swan's formula for trinomial discriminants. None of these is in the index.
