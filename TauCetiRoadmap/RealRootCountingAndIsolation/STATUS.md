<!--tauceti-status:v1 {"roadmap":"RealRootCountingAndIsolation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.4: inertia of a symmetric matrix from the sign variations of its characteristic polynomial, with orthogonal diagonalization over R","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"§6.2 V_{a,b} = 0 and = 1 from the proved root-location and sector lemmas; §6.3 short intervals; §6.4 termination of bisection","state":"partial"},{"id":"Layer 7","remaining":"Vincent's theorem itself (at most one variation of the convergent transforms); the isolation corollary is proved","state":"partial"}],"readme_sha":"72da62f04338b5b04f85e3981d62c8c9322da34c9b484c1fc3b81df1094f26ba","roadmap":"RealRootCountingAndIsolation","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RealRootCountingAndIsolation

This file documents the status of the RealRootCountingAndIsolation roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Real closed fields, Budan–Fourier, Hermite's quadratic form and Descartes on an interval (Layers 1, 3, 4 and 5) are done. Descartes' rule of signs lacks only the matrix-signature target §2.4. The theorem of three circles has all of its inputs but not yet its sign-variation statements, and short intervals and termination of bisection are still to come. Vincent's theorem is missing, although its isolation corollary is proved.

### Named results

- **The Artin–Schreier theorem** — a field is real closed exactly when `−1` is not a sum of squares and no proper algebraic extension keeps this property; [`isRealClosed_iff_isSemireal_and_maximal`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/MaximalReal.html#TauCeti.RealClosure.isRealClosed_iff_isSemireal_and_maximal).
- **Descartes' rule of signs** — over a real closed field, `Var(f)` is the number of positive roots, counted with multiplicity, plus a nonnegative even number. The interval form via `V_{a,b}` is [`exists_intervalSignVariations_eq_countP_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/IntervalSignVariations.html#Polynomial.exists_intervalSignVariations_eq_countP_add_two_mul); [`exists_signVariations_eq_countP_pos_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/RuleOfSigns.html#Polynomial.exists_signVariations_eq_countP_pos_add_two_mul).
- **The Budan–Fourier theorem** — over a real closed field, the loss of sign variations of `f, f′, …, f⁽ⁿ⁾` from `a` to `b` is the number of roots in `(a, b]` plus a nonnegative even number. The same holds on half-lines. Over an ordered field it is an inequality, exact for split polynomials; [`budan_fourier`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/BudanFourier.html#Polynomial.budan_fourier).
- **Hermite's theorem on inertia and signature** — the positive and negative indices of `Her(f, g)` count the real roots by the sign of `g`, plus the conjugate pairs. The signature is the Tarski query `TaQ(g, f)`, and for `g = 1` semidefiniteness and definiteness detect real-rootedness; [`sigPos_sigNeg_hermiteMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/HermiteMatrix.html#Polynomial.sigPos_sigNeg_hermiteMatrix).
- **Isolation between convergents** — for squarefree `f` over an archimedean ordered field, the open interval between consecutive convergents of a simple continued fraction with partial denominators at least `1` eventually holds at most one root; [`countP_roots_between_convs_le_one`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/RootIsolation.html#Polynomial.countP_roots_between_convs_le_one).

### Notable definitions and infrastructure

- **Hermite's matrix as a Gram matrix** — `Her(f, g)` is the matrix of the trace form `(a, b) ↦ Tr(a g b)` on `K[X]/(f)`. This turns its inertia into a statement about trace forms over real closed fields; [`hermiteMatrix_eq_toMatrix_traceForm_compl₂_lmul`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.hermiteMatrix_eq_toMatrix_traceForm_compl₂_lmul).
- **Normal polynomials and the sector** — log-concave coefficient sequences without internal zeros. They are exactly what the three-circles transform produces when its roots lie in the sector of half-angle `π/3`, which bounds its sign variations; [`IsNormal`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/NormalPolynomial.html#Polynomial.IsNormal).
- **The interval transform** — `(1 + y)ⁿ f((a + by)/(1 + y))`, defined as substitution along a `2 × 2` matrix. Its roots are the Möbius images of the roots of `f`; [`homogSubst`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Homogenize/Substitution.html#Polynomial.homogSubst).

### Roadmap coverage

Layers 1, 3, 4 and 5 are done.

- **Layer 2** is done except §2.4, the inertia of a symmetric matrix read off the sign variations of its characteristic polynomial. No such statement was found in the tree.
- **Layer 6** has §6.1 and the root-location halves of §6.2. Not yet proved: the statements `V_{a,b}(f) = 0` and `V_{a,b}(f) = 1`, short intervals (§6.3) and termination of bisection (§6.4).
- **Layer 7** has the continued-fraction estimates and the isolation corollary, but not Vincent's sign-variation statement.

## The frontier

- **Three circles in sign-variation form (§6.2)** — state and prove `V_{a,b}(f) = 0` and `V_{a,b}(f) = 1`. Both follow from combining [the root-location halves](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/ThreeCircles.html#TauCeti.exists_roots_map_homogSubst_eq_cons) with [the no-variation lemma](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/Normal.html#Polynomial.signVariations_eq_zero_of_forall_re_nonpos) and [the one-variation lemma](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/Normal.html#Polynomial.signVariations_eq_countP_not_mem_sector). All of these are in place.
- **Short intervals and termination of bisection (§6.3–6.4)** — what remains is `V_{a,b}(f)` as the exact root count on intervals shorter than half the root separation, and then a uniform subdivision with `V ≤ 1` everywhere. Both wait on §6.2. The change-of-ring step through `ℝ` is already [`intervalSignVariations_map`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Coeff/IntervalSignVariations.html#Polynomial.intervalSignVariations_map).
- **Vincent's theorem (§7.1)** — the statement that the convergent transforms eventually have at most one sign variation. It needs §6.3; the denominator and convergent estimates exist.
- **Matrix signatures through Descartes (§2.4)** — prove orthogonal diagonalization over a real closed field, then apply the split Descartes equality to the characteristic polynomial and its reflection. The tree has [orthogonal diagonalization](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Spectrum.html#Matrix.IsSymm.exists_orthogonal_diagonal) only for real matrices.
