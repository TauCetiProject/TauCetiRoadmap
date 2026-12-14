<!--tauceti-status:v1 {"roadmap":"RealRootCountingAndIsolation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 parity of sign variations and §2.3 Descartes' rule with even excess and the parity of positive roots over a real closed field","state":"partial"},{"id":"Layer 3","remaining":"§3.3–3.4 the Budan–Fourier theorem over real closed and ordered fields, on intervals and half-lines, with the split equality case","state":"partial"},{"id":"Layer 4","remaining":"§4.3 inertia and signature of Her(f, g) as the Tarski query, and the semidefinite and definite criteria for g = 1","state":"partial"},{"id":"Layer 5","remaining":"the even-excess form of Descartes' rule on an interval over a real closed field, which waits on §2.3","state":"partial"},{"id":"Layer 6","remaining":"normal polynomials and the sector, the theorem of three circles, short intervals and termination of bisection; only the disc definitions exist","state":"partial"},{"id":"Layer 7","remaining":"Vincent's theorem and its isolation corollary; only the continued-fraction denominator and convergent estimates exist","state":"partial"}],"readme_sha":"c373c0359dd4b01c329685deb442de37766bd9eacf8a27c21a70ad94f5f52391","roadmap":"RealRootCountingAndIsolation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: RealRootCountingAndIsolation

This file documents the status of the RealRootCountingAndIsolation roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (real closed fields) is done. Layers 2–5 have their definitions and the theorems that hold over every ordered field or in every characteristic. Their real-closed refinements are missing: the even excess in Descartes' rule, Budan–Fourier, and Hermite's inertia and signature. Layers 6 and 7 have only groundwork, and neither the theorem of three circles nor Vincent's theorem has been proved.

### Named results

- **The Artin–Schreier theorem** — a field is real closed exactly when `−1` is not a sum of squares in it and every algebraic extension in which this still holds is the field itself (Basu–Pollack–Roy, Theorem 2.11, a ⇔ d); [`isRealClosed_iff_isSemireal_and_maximal`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/MaximalReal.html#TauCeti.RealClosure.isRealClosed_iff_isSemireal_and_maximal).
- **Hermite's theorem on rank** — in characteristic `0` or above `deg f`, the rank of Hermite's matrix `Her(f, g)` is the number of distinct roots of `f` in a splitting field at which `g` does not vanish (Basu–Pollack–Roy, Theorem 4.57); [`rank_hermiteMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.rank_hermiteMatrix).
- **Hermite and Bézout** — the Bézout matrix of `f` and `f′g mod f` is Hermite's matrix conjugated by the Horner matrix, an invertible matrix (Basu–Pollack–Roy, Proposition 9.20); [`bezout_derivative_mul_mod_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.bezout_derivative_mul_mod_eq).
- **Descartes' rule on an interval** — over every ordered field, the number of roots in `(a, b)` is at most `V_{a,b}(f)`, and this equals the number of sign variations of the Bernstein coefficients of `f` on `[a, b]` (Basu–Pollack–Roy, Propositions 10.27 and 10.32); [`countP_roots_Ioo_le_intervalSignVariations`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Coeff/IntervalSignVariations.html#Polynomial.countP_roots_Ioo_le_intervalSignVariations).
- **Descartes' rule is exact for split polynomials** — over an ordered domain, if `f` has `deg f` roots then `Var(f)` counts its positive roots. This is deduced from the reflection bound `Var(f(x)) + Var(f(−x)) + ord₀ f ≤ deg f`; [`signVariations_eq_countP_pos_of_card_roots_eq_natDegree`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RuleOfSigns/Reflection.html#Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree).

### Notable definitions and infrastructure

- **Hermite's matrix** — the matrix of traces of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)`. Over a splitting field it factors as a weighted Vandermonde Gram matrix, the input for the inertia theorem still to come; [`hermiteMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.hermiteMatrix).
- **The Fourier sequence** — `f, f′, …, f⁽ⁿ⁾`. Its variations are computed at `0` and at `±∞`, and on either side of a point: on the left they exceed the variations at the point by the multiplicity of the root plus an even number. These are exactly the local inputs of Budan–Fourier; [`fourierSequence`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/FourierSequence.html#Polynomial.fourierSequence).
- **The Bernstein basis on `[a, b]`** — in characteristic zero every polynomial of degree at most `n` has unique Bernstein coefficients. The README's homographic transform appears under the name [`homogSubst`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Homogenize/Substitution.html#Polynomial.homogSubst), as substitution along a `2 × 2` matrix; [`existsUnique_eq_sum_bernsteinBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Bernstein/Interval.html#TauCeti.Polynomial.existsUnique_eq_sum_bernsteinBasis).

### Roadmap coverage

Layer 1 is done: both the intermediate value characterization ([`isRealClosed_iff_forall_exists_isRoot_Ioo`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/IVT.html#TauCeti.RealClosure.isRealClosed_iff_forall_exists_isRoot_Ioo)) and Artin–Schreier are proved. Layers 2–5 are partial:

- **Layer 2:** §2.2 is done; the parity of sign variations (§2.1) and the real-closed Descartes rule (§2.3) are not.
- **Layer 3:** §3.1–3.2 on the Fourier sequence are done; Budan–Fourier itself (§3.3–3.4) is not.
- **Layer 4:** §4.1, §4.2 and §4.4 are done; inertia, signature and the definiteness criteria (§4.3) are not.
- **Layer 5:** everything is done except the even-excess refinement over a real closed field.

Layers 6 and 7 are partial only in a weak sense: the discs are defined with their Möbius images, and the continued-fraction estimates of Vincent's route are proved, but every theorem of both layers remains.

## The frontier

- **Parity and Descartes over a real closed field (§2.1, §2.3)** — prove that `Var(l)` is even iff the first and last nonzero signs agree. Then prove that `Var(f)` exceeds the number of positive roots by an even number. This in turn gives the even-excess form of Descartes' rule on an interval (§5.2).
- **Budan–Fourier (§3.3–3.4)** — the one-sided variations of the Fourier sequence and the lemma that [variations change only at zeros](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Sturm/Jumps.html#TauCeti.Sturm.signVariationsAt_sub_signVariationsAt_eq_sum) are in place. What remains is the theorem on `(a, b]` and on half-lines, and its transfer to ordered fields through a real closure, including the split equality case.
- **Hermite's inertia and signature (§4.3)** — specialize [the signature of the twisted trace form](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/RealAlgebra.html#TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul), which is proved for any finite-dimensional commutative algebra over a real closed field, to `K[X]/(f)` and `Her(f, g)`. Then identify it with the Tarski query and derive the semidefinite and definite criteria for `g = 1`.
- **Normal polynomials and the three circles (§6.1–6.4)** — define `IsNormal` and the sector, prove both parts of the theorem of three circles from the disc lemmas already there, then short intervals and termination of bisection.
- **Vincent's theorem (§7.1)** — the continued-fraction estimates (Fibonacci growth of denominators, consecutive convergents eventually close) are proved. The theorem needs §6.3.
