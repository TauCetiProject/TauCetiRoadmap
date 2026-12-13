<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the named complex quadratic character eta_F and its parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4)","state":"partial"},{"id":"Layer 4","remaining":"two-sided Artin-Schreier Stepanov bounds (4.3), Weil's additive bound (4.8), the point-count corollaries (4.9)","state":"partial"},{"id":"Layer 5","remaining":"Salie's evaluation, the 2 sqrt(q) bound outside untwisted characteristic two, the Kloosterman angle","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, twisted multiplicativity, odd-exponent Salie and twisted prime-power bounds, the general-modulus Weil bound","state":"partial"}],"readme_sha":"8d3cad1db2af1a86051339ca7563c77718de43c5931c1a2026c466b7cf3d66bd","roadmap":"CharacterSumsOverFiniteFields","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Weil's bound for multiplicative character sums is proved, along with the Hasse–Davenport lifting relation, the Kloosterman L-polynomial, Stepanov's bound for y^d = f(x), Jacobsthal's signed two-squares theorem and Salié's evaluation modulo even prime powers. Every layer is still partial. The main gaps are Weil's bounds for additive and Kloosterman sums, Salié's evaluation over a finite field, the Hasse–Davenport product formula and Gross–Koblitz.

### Named results

- **Weil's bound for multiplicative character sums**: if f is not a constant times an (ord χ)-th power and has m distinct roots, then |∑ χ(f(x))| ≤ (m − 1)√q ([`norm_sum_apply_eval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_eval_le)). The same bound holds over every finite extension ([`norm_sum_apply_norm_aeval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_norm_aeval_le)).
- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ. The same relation holds for Jacobi sums, and it gives the sign of the quadratic Gauss sum over every odd 𝔽_q ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift)).
- **Stepanov's bound for y^d = f(x)**: when f is not a constant times an ℓ-th power for any ℓ > 1 dividing d, the point count differs from Q by O(√Q), uniformly over extensions of size Q ([`abs_card_filter_pow_eq_eval_map_sub_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Kummer.html#Polynomial.abs_card_filter_pow_eq_eval_map_sub_le)).
- **Jacobsthal's theorem with its sign**: for q ≡ 1 (mod 4), q = (φ₂(1)/2)² + (φ₂(r)/2)² for every non-square r ([`jacobsthalPhi_two_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq)). Over a field with p elements, where p = a² + b² and a ≡ 1 (mod 4), φ₂(1) = −2a ([`jacobsthalPhi_two_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Sign.html#TauCeti.jacobsthalPhi_two_one)).
- **Salié's evaluation modulo p^{2h}**: for p an odd prime, mn a unit and ℓ² = mn, S(m, n; p^{2h}) = 2p^h Re e(2ℓ/p^{2h}) ([`kloostermanSum_one_zmod_prime_pow_two_mul_eq_re`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PrimePower.html#TauCeti.kloostermanSum_one_zmod_prime_pow_two_mul_eq_re)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries) carries every lifting relation in the roadmap, and Weil's bound.
- The [resultant character](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/LSeries.html#MulChar.normWeight) g ↦ χ(N_{F[X]/(g)} f) has a [polynomial L-series](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/LSeries.html#MulChar.exists_degree_lt_coe_eq_lSeries_normWeight) of degree less than the number of distinct roots of f. This is 4.5's L-polynomial.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr f) is its additive counterpart (4.6). Together with the [Frobenius sum](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/Auxiliary.html#Polynomial.frobeniusTracePoly), which represents the relative trace, it supplies what the additive Weil bound needs.

### Roadmap coverage

- **Layers 0 and 1 are partial.** Layer 0 has characters with values in {0, ±1} [identified as trivial or quadratic](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Basic.html#MulChar.isQuadratic_iff_eq_one_or_eq_quadraticChar), but the named complex quadratic character η_F and its parity API are not in the tree. Layer 1 lacks g(χ)g(χ⁻¹) = χ(−1)q against ψ_F and the order-6 formula.
- **Layer 2 is partial.** The sign of φ₂(1) is now done. Still missing: J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q for general characters, the cubic norm form a² − ab + b² = q, and the elliptic reading of φ₂.
- **Layer 3 is partial.** Only the product formula (3.4) is missing.
- **Layer 4 is partial.** 4.1, 4.2 and 4.4–4.7 are done. 4.3 has only a one-sided [bound for Tr(f(x)) = b](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/PointCount.html#Polynomial.mul_card_filter_trace_eval_eq_le). 4.8 and the 4.9 point-count bounds are missing, although the [character-sum count of y^d = f(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#TauCeti.card_filter_pow_eq_eval_map_eq_add_sum_mulChar) is in place.
- **Layer 5 is partial.** 5.1, 5.2, 5.4 and 5.6 are done. The 2√q bound holds only for untwisted sums in characteristic two, and 5.3 and the Kloosterman angle are missing.
- **Layer 6 is partial.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing.
- **Layer 7 is partial.** 7.1 and the Gauss–Jacobi relation are done. 7.5 has its untwisted even-exponent case and the non-square vanishing. Still missing: Chinese-remainder multiplicativity of Jacobi sums, 7.4, the rest of 7.5, and 7.6.

## The frontier

- **The point-count corollary for y^d = f(x)** (4.9, first half): Weil's bound and the character-sum count are both in place, so what remains is summing the bounds to get |N − q| ≤ (d − 1)(m − 1)√q and the hyperelliptic special case.
- **Stepanov's bound for Artin–Schreier equations** (4.3): the one-sided trace count still has to become |N − Q| ≤ C√Q for y^q − y = f(x), and likewise for y^q − y = ax^d + bx^{−d}.
- **Weil's bounds for additive and Kloosterman sums** (4.8, 5.5, then the second half of 4.9): both L-polynomials are done, so each waits only on its case of 4.3.
- **Kloosterman sums modulo p^k** (7.4–7.6): odd-exponent Salié, the twisted prime-power bounds and twisted multiplicativity are needed before the general-modulus Weil bound.
- **The Hasse–Davenport product formula and Salié's finite-field evaluation** (3.4, 5.3): 5.3 needs the duplication case of 3.4. Gross–Koblitz (6.4–6.5) remains blocked on inputs from DirichletPadicLFunctions.
