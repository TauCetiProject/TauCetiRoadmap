<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the named complex quadratic character eta_F and its parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4) for m \u003e= 3; the duplication case is done","state":"partial"},{"id":"Layer 4","remaining":"two-sided Artin-Schreier Stepanov bound 4.3(i) and 4.3(ii) for d \u003e 1, Weil's additive bound (4.8), the point-count corollaries (4.9)","state":"partial"},{"id":"Layer 5","remaining":"Salie's evaluation (5.3), the 2 sqrt(q) bound for twisted sums, the Kloosterman angle","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, twisted multiplicativity, odd-exponent Salie and twisted prime-power bounds, the general-modulus Weil bound","state":"partial"}],"readme_sha":"5098eddb7b9aa3895d1d8dab838d1a97224c9bfc9d5dfa1fc4f6f7b7c70a5021","roadmap":"CharacterSumsOverFiniteFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Weil's three bounds are proved: the bound for multiplicative character sums, and the 2√q bound for untwisted Kloosterman sums over every finite field. The Hasse–Davenport lifting relation and the duplication formula are also proved. Every layer is still partial. The main gaps are Weil's additive bound, the twisted Kloosterman bound, Salié's finite-field evaluation, the general Hasse–Davenport product formula, Gross–Koblitz and the general-modulus bound.

### Named results

- **Weil's bound for multiplicative character sums**: if f is not a constant times an (ord χ)-th power and has m distinct roots, then |∑ χ(f(x))| ≤ (m − 1)√q ([`norm_sum_apply_eval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_eval_le)).
- **Weil's bound for untwisted Kloosterman sums**: |K(a, b)| ≤ 2√q over every finite field, for a nontrivial additive character and (a, b) ≠ (0, 0) ([`norm_kloostermanSum_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/WeilBound.html#TauCeti.norm_kloostermanSum_one_le)). In odd characteristic it comes from Stepanov's method, through the fact that [both reciprocal roots have modulus √q](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/WeilBound.html#TauCeti.norm_eq_sqrt_card_of_add_eq_neg_kloostermanSum_one).
- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift)).
- **The Hasse–Davenport duplication formula**: in odd characteristic, g(χ) g(χη) = χ(4)⁻¹ g(χ²) g(η) for every χ, including χ² = 1 ([`gauss_mul_gauss_mul_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/Duplication.html#MulChar.gauss_mul_gauss_mul_quadraticChar)).
- **Jacobsthal's theorem with its sign**: for q ≡ 1 (mod 4), q = (φ₂(1)/2)² + (φ₂(r)/2)² for every non-square r ([`jacobsthalPhi_two_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq)). Over 𝔽_p, φ₂(1) = −2a when p = a² + b² with a ≡ 1 (mod 4) ([`jacobsthalPhi_two_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Sign.html#TauCeti.jacobsthalPhi_two_one)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries) carries every lifting relation in the roadmap and both of Weil's bounds proved so far.
- The [resultant character](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/LSeries.html#MulChar.normWeight) g ↦ χ(N_{F[X]/(g)} f) has a polynomial L-series of degree less than the number of distinct roots of f. This is 4.5's L-polynomial.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr f) is the additive counterpart (4.6). Together with the [Frobenius sum](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/Auxiliary.html#Polynomial.frobeniusTracePoly), which represents the relative trace, it is in place for the additive Weil bound.

### Roadmap coverage

- **Layers 0 and 1 are partial.** The named complex quadratic character η_F and its parity API are not in the tree. Layer 1 lacks g(χ)g(χ⁻¹) = χ(−1)q against ψ_F and the order-6 formula.
- **Layer 2 is partial.** It now has χ(4) J(χ, χ) = J(χ, η). Still missing: J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q, the cubic norm form a² − ab + b² = q, and the elliptic reading of φ₂.
- **Layer 3 is partial.** Of 3.4, only the duplication case m = 2 is done. The product formula for m ≥ 3, which this roadmap takes from ClassicalArithmeticCompletion §7.29, is not in the tree.
- **Layer 4 is partial.** 4.1, 4.2 and 4.4–4.7 are done. 4.3 has a one-sided [bound for Tr(f(x)) = b](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/PointCount.html#Polynomial.mul_card_filter_trace_eval_eq_le) and the d = 1 case of (ii) in odd characteristic, but not the two-sided bound (i) or (ii) for d > 1. 4.8 and 4.9 are missing.
- **Layer 5 is partial.** 5.1, 5.2, 5.4 and 5.6 are done, and the untwisted case of 5.5 holds in every characteristic. Still missing: the bound for χ ≠ 1, the Kloosterman angle, and Salié's evaluation (5.3).
- **Layers 6 and 7 are partial.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing. Modulo c, 7.1, the Gauss–Jacobi relation and [Salié's evaluation modulo p^{2h}](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PrimePower.html#TauCeti.kloostermanSum_one_zmod_prime_pow_two_mul_eq_re) are done. Still missing: Chinese-remainder multiplicativity of Jacobi sums, 7.4, the rest of 7.5, and 7.6.

## The frontier

- **Salié's evaluation over a finite field** (5.3): its input, the duplication formula, is now proved. What remains is the computation through the Gauss-sum expansion.
- **The point-count corollary for y^d = f(x)** (4.9, first half): Weil's bound and the [character-sum count](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#TauCeti.card_filter_pow_eq_eval_map_eq_add_sum_mulChar) are both in place. What remains is summing them to |N − q| ≤ (d − 1)(m − 1)√q.
- **The twisted Kloosterman bound and the angle** (5.5): the [curve count with twists](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PointCount.html#TauCeti.natCard_sigma_pow_card_sub_eq_sum_kloostermanSum) is in place, but it still needs Stepanov's bound for y^q − y = ax^d + bx^{−d} with d > 1. The angle only needs defining from the modulus-√q roots.
- **Weil's bound for additive sums** (4.3 (i), 4.8, then the second half of 4.9): the L-polynomial is done. The remaining piece is the two-sided Artin–Schreier point-count bound.
- **The Hasse–Davenport product formula for m ≥ 3 and Gross–Koblitz** (3.4, 6.4–6.5): both depend on supplier roadmaps, ClassicalArithmeticCompletion §7.29 and DirichletPadicLFunctions.
