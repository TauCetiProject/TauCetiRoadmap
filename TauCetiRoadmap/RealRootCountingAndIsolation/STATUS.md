<!--tauceti-status:v1 {"roadmap":"RealRootCountingAndIsolation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.4: inertia of a symmetric matrix from the sign variations of its characteristic polynomial, with orthogonal diagonalization over R","state":"partial"},{"id":"Layer 3","remaining":"§3.3–3.4 the Budan–Fourier theorem over real closed and ordered fields, on intervals and half-lines, with the split equality case","state":"partial"},{"id":"Layer 4","remaining":"§4.3 inertia and signature of Her(f, g) as the Tarski query, and the semidefinite and definite criteria for g = 1","state":"partial"},{"id":"Layer 5","remaining":"the even-excess form of Descartes' rule on an interval over a real closed field; its inputs now exist","state":"partial"},{"id":"Layer 6","remaining":"§6.1 normal polynomials and the sector, V_{a,b} = 0 and = 1 from the proved root-location halves, short intervals, termination of bisection","state":"partial"},{"id":"Layer 7","remaining":"Vincent's theorem and its isolation corollary; only the continued-fraction denominator and convergent estimates exist","state":"partial"}],"readme_sha":"72da62f04338b5b04f85e3981d62c8c9322da34c9b484c1fc3b81df1094f26ba","roadmap":"RealRootCountingAndIsolation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: RealRootCountingAndIsolation

This file documents the status of the RealRootCountingAndIsolation roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (real closed fields) is done. Descartes' rule of signs is proved over real closed fields, with its parity statements. Layer 2 lacks only the matrix-signature target §2.4, which the README has newly added. Layers 3–5 lack their real-closed refinements: Budan–Fourier, Hermite's inertia and signature, and the even excess on an interval. In Layer 6 the theorem of three circles is proved in its root-location form, but not yet as a statement about sign variations. Vincent's theorem (Layer 7) has only its continued-fraction groundwork.

### Named results

- **The Artin–Schreier theorem** — a field is real closed exactly when `−1` is not a sum of squares in it and no proper algebraic extension keeps this property (Basu–Pollack–Roy, Theorem 2.11); [`isRealClosed_iff_isSemireal_and_maximal`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/MaximalReal.html#TauCeti.RealClosure.isRealClosed_iff_isSemireal_and_maximal).
- **Descartes' rule of signs** — over a real closed field, `Var(f)` is the number of positive roots, counted with multiplicity, plus a nonnegative even number. The parity of that number is read off the signs of the lowest nonzero and the leading coefficient ([`even_countP_pos_roots_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/RuleOfSigns.html#Polynomial.even_countP_pos_roots_iff)); [`exists_signVariations_eq_countP_pos_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/RuleOfSigns.html#Polynomial.exists_signVariations_eq_countP_pos_add_two_mul).
- **Hermite's theorem on rank** — in characteristic `0` or above `deg f`, the rank of `Her(f, g)` is the number of distinct roots of `f` at which `g` does not vanish; [`rank_hermiteMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.rank_hermiteMatrix).
- **Descartes' rule on an interval** — over every ordered field, `V_{a,b}(f)` bounds the number of roots in `(a, b)`. This bound is also the number of sign variations of the Bernstein coefficients of `f` on `[a, b]`; [`countP_roots_Ioo_le_intervalSignVariations`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Coeff/IntervalSignVariations.html#Polynomial.countP_roots_Ioo_le_intervalSignVariations).
- **The three circles, root-location form** — suppose `f` is squarefree, nonzero at `a` and `b`, and has exactly one complex root in the circumscribed discs. Then the transform `(1 + y)ⁿ f((a + by)/(1 + y))` has one positive root, and all its other roots lie in the open sector of half-angle `π/3` about the negative axis. [`exists_roots_map_homogSubst_eq_cons`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/ThreeCircles.html#TauCeti.exists_roots_map_homogSubst_eq_cons).

### Notable definitions and infrastructure

- **Hermite's matrix** — the matrix of traces of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)`. It is the object of the inertia theorem still to come; [`hermiteMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/HermiteMatrix.html#Polynomial.hermiteMatrix).
- **The Fourier sequence** — `f, f′, …, f⁽ⁿ⁾`, with its variations at `0`, at `±∞` and on either side of a point. These are exactly the local inputs of Budan–Fourier; [`fourierSequence`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/FourierSequence.html#Polynomial.fourierSequence).
- **The homographic transform and its roots** — the README's transform is [`homogSubst`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Homogenize/Substitution.html#Polynomial.homogSubst), substitution along a `2 × 2` matrix. Its roots are the Möbius images of the roots of `f`, the bridge from disc geometry to the transform; [`roots_map_homogSubst_natDegree_eq_map_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Homogenize/Roots.html#Polynomial.roots_map_homogSubst_natDegree_eq_map_div).

### Roadmap coverage

Layer 1 is done.

- **Layer 2** is done except §2.4, the inertia of a symmetric matrix from the sign variations of its characteristic polynomial; nothing for it was found.
- **Layer 3** has §3.1–3.2; Budan–Fourier itself (§3.3–3.4) is missing.
- **Layer 4** has §4.1, §4.2 and §4.4; inertia, signature and the definiteness criteria (§4.3) are missing.
- **Layer 5** is done except the even-excess form of Descartes on an interval over a real closed field.
- **Layer 6** has the discs, their Möbius images and the root-location halves of §6.2. Normal polynomials and the sector (§6.1) are missing, and so are the sign-variation statements `V_{a,b} = 0` and `V_{a,b} = 1`, short intervals and termination of bisection.
- **Layer 7** has only the continued-fraction estimates.

## The frontier

- **Descartes on an interval with even excess (§5.2)** — prove that `V_{a,b}(f)` exceeds the number of roots in `(a, b)` by an even number over a real closed field. Both inputs exist: Descartes' rule above and [the correspondence of positive roots of the transform with roots in `(a, b)`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Coeff/IntervalSignVariations.html#Polynomial.countP_pos_roots_homogSubst).
- **Normal polynomials and the sector (§6.1), then the three circles (§6.2)** — define `IsNormal` and the sector. Prove the lemmas of Basu–Pollack–Roy, Propositions 2.39–2.44. With the root-location results already proved, they give `V_{a,b} = 0` and `V_{a,b} = 1`. Short intervals, termination of bisection and Vincent's theorem (which needs §6.3) follow from that.
- **Budan–Fourier (§3.3–3.4)** — what remains is the theorem on `(a, b]` and on half-lines, and its transfer to ordered fields with the split equality case.
- **Hermite's inertia and signature (§4.3)** — specialize [the signature of the twisted trace form](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/RealAlgebra.html#TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul) to `K[X]/(f)` and identify it with the Tarski query. Then derive the semidefinite and definite criteria for `g = 1`.
- **Matrix signatures through Descartes (§2.4)** — prove orthogonal diagonalization over a real closed field. Then apply the split-polynomial equality of §2.2 to the characteristic polynomial and its reflection.
