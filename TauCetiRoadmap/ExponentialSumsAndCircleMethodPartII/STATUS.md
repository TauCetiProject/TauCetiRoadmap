<!--tauceti-status:v1 {"roadmap":"ExponentialSumsAndCircleMethodPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"determinantal scheme model and closedness (4.1-4.2), exact-denominator chart U_m and dim A_m\u003c=2m (4.6-4.7)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"66a72296ef6c84683bb5eed959306ff2345f086e555c79eb4532b091591116c6","roadmap":"ExponentialSumsAndCircleMethodPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ExponentialSumsAndCircleMethodPartII

This file documents the status of the ExponentialSumsAndCircleMethodPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have work so far. The prime choices of Layer 2 are done. Layer 4's Hankel-rank arcs are done as sets of field points, through the Padé characterization and uniqueness on rank strata, but not as schemes or charts. The geometric circle method itself has not begun: the mapping scheme, the Fourier complex, Weyl differencing, the minor arcs, the irreducibility theorem and the topological layers are all untouched.

### Named results

- **Hankel rank and Padé approximation** — a frequency vector lies in the Hankel-rank arc A_m exactly when its frequency α has a Padé approximant h₁/h₂ of level m, with h₂ monic of degree m′≤m and error O(T^(−L−1+m−m′)), as in BS20 Lemma 2.4(4) ([`mem_hankelArc_iff_exists_isFrequencyPadeApproximant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.mem_hankelArc_iff_exists_isFrequencyPadeApproximant)).
- **Uniqueness of the reduced Padé approximant** — for 2m≤L, each point of the stratum A_m∖A_(m−1) has exactly one approximant of level m. It is coprime, and when its denominator degree is below m the error has exactly the predicted leading term ([`existsUnique_isFrequencyPadeApproximant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.existsUnique_isFrequencyPadeApproximant), [`IsFrequencyPadeApproximant.inftyValuation_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.IsFrequencyPadeApproximant.inftyValuation_eq)).
- **The automatic-full range** — A_m is all of K^L exactly when L≤2m. This is the ceiling threshold the roadmap substitutes for BS20's printed floor, and a single-entry vector shows it is sharp ([`hankelArc_eq_univ_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.hankelArc_eq_univ_iff), [`pi_single_notMem_hankelArc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.pi_single_notMem_hankelArc)).
- **Coefficient primes of order two** — for q>2 there are arbitrarily large primes ℓ≡−1 mod q, whose residue has order exactly two ([`Nat.forall_exists_prime_gt_and_eq_neg_one_and_orderOf_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/EvenOrder.html#Nat.forall_exists_prime_gt_and_eq_neg_one_and_orderOf_eq_two)).
- **Residue primes of even order** — for a fixed prime ℓ there are arbitrarily large primes p modulo which ℓ is a non-square and so has even order. Spreading out needs exactly this ([`Nat.forall_exists_prime_gt_and_not_isSquare_and_even_orderOf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/EvenOrder.html#Nat.forall_exists_prime_gt_and_not_isSquare_and_even_orderOf)).

### Notable definitions and infrastructure

- **The Hankel-rank arc** [`hankelArc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.hankelArc) is the set of b∈K^L whose Hankel matrix [`frequencyHankelMatrix`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.frequencyHankelMatrix) has rank at most m. It is nested in m and invariant under field extension, which is the field-point shadow of the base-change compatibility that Layer 4 asks of its schemes.
- **Padé approximants of a frequency**: [`IsFrequencyPadeApproximant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/HankelArc.html#TauCeti.IsFrequencyPadeApproximant) records the rational-approximation data that defines the major arcs. It comes with an equivalent polynomial-degree form, which is the form the exact-denominator chart U_m should be built on.

### Roadmap coverage

Layer 2 is done: both prime choices (§§2.1–2.2) are proved, with the finite bad set of §2.2 handled by taking p above any bound. Layer 4 is partial. §§4.3–4.5 are proved, and §§4.1–4.2 are proved for field points only: the determinantal scheme D_m, its reduction A_m and closedness are not there. The exact-denominator open U_m, its polynomial-pair chart and the bound dim A_m≤2m (§§4.6–4.7) have not been started. Nothing has been recorded for the preliminary Layers 0, 1 and 3, or for Layers 5–13, which hold the main theorems.

## The frontier

- **The exact-denominator chart (§4.6)** — use uniqueness of the reduced approximant to identify U_m with coprime pairs (h₁,h₂), h₂ monic of degree m, by taking the first L Laurent coefficients of h₁/h₂. Everything needed at the level of field points is now in place.
- **Polynomial lattices and successive minima (§§1.2–1.5)** — orthogonal bases, adjoint minima reversed, and the shrinking inequality for symmetric lattices. This layer is self-contained over 𝔽_q((T⁻¹)) and needs only Laurent series and the valuation at infinity.
- **The determinantal model of the arcs (§§4.1–4.2)** — promote `hankelArc` to the closed scheme cut out by (m+1)-minors and its reduction, and prove closedness. This waits on the scheme foundations of SchemeAndStackFoundations §§0.2–0.9.
- **Affine dimension and grid degree bounds (Layer 0)** — the intersection dimension inequality and the cumulative-degree point bound on S^N, which Layer 1's polynomial point bound and the dimension estimate dim A_m≤2m both use. The fibre-strata adapter (§0.3) is blocked on a gap marked in SchemeAndStackFoundations.
- **The polynomial mapping scheme (§3.1)** — define the coefficient ideal of Mor_(d,x) and its functor of points. This opens the Fourier side of the method, whose later steps depend on EtaleCohomologyFoundations and FourierDeligneTransform.
