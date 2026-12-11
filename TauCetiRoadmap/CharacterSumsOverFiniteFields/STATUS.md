<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the named complex quadratic character eta_F and its parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the sign of phi_2(1), the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4)","state":"partial"},{"id":"Layer 4","remaining":"two-sided Artin-Schreier Stepanov bounds (4.3), the multiplicative L-polynomial, Weil's bounds and the point-count corollaries","state":"partial"},{"id":"Layer 5","remaining":"Salie's evaluation, the 2 sqrt(q) bound outside untwisted characteristic two, the Kloosterman angle","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, twisted multiplicativity, odd-exponent Salie and twisted prime-power bounds, the general-modulus Weil bound","state":"partial"}],"readme_sha":"ba96b9f1be4681f4d5d1b3348dc2493f744d05d147f0166af0fcf6a654fef34a","roadmap":"CharacterSumsOverFiniteFields","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done except for the product formula, with the Hasse–Davenport lifting relation proved through the polynomial L-series. The Kloosterman L-polynomial, Stepanov's bound for y^d = f(x) and Salié's evaluation modulo even prime powers are also proved. Every layer is still partial: Weil's bounds, Salié's finite-field evaluation and Gross–Koblitz are missing.

### Named results

- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters χ, ψ that are not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ. The same relation holds for Jacobi sums ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift), [`jacobiSum_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/JacobiSum/HasseDavenport.html#TauCeti.jacobiSum_lift)).
- **The sign of the quadratic Gauss sum**: over 𝔽_q with q = p^f odd, g(η) = (−1)^(f−1)(ε_p√p)^f. It is lifted from the prime field by Hasse–Davenport ([`gauss_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/GaussSum.html#TauCeti.gauss_quadraticChar)).
- **The Kloosterman L-polynomial and lifting relation**: L(T) = 1 + K(χ; a, b) T + χ(−b/a) q T². So the Kloosterman sum over a degree-n extension is −(ω₁ⁿ + ω₂ⁿ) ([`kloostermanSum_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/LSeries.html#TauCeti.kloostermanSum_lift)).
- **Stepanov's bound for y^d = f(x)**: suppose f is not a constant times an ℓ-th power for any ℓ > 1 dividing d. Then the number of points differs from Q by O(√Q), uniformly over finite extensions of size Q ([`abs_card_filter_pow_eq_eval_map_sub_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Kummer.html#Polynomial.abs_card_filter_pow_eq_eval_map_sub_le)).
- **Salié's evaluation modulo p^{2h}**: for p an odd prime, mn a unit and ℓ² = mn, S(m, n; p^{2h}) = 2p^h Re e(2ℓ/p^{2h}). The sum vanishes when mn is a non-square modulo p ([`kloostermanSum_one_zmod_prime_pow_two_mul_eq_re`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PrimePower.html#TauCeti.kloostermanSum_one_zmod_prime_pow_two_mul_eq_re)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries), with its Euler product and root-power identity, carries every lifting relation in the roadmap.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr_{F[X]/(g)} f) has a polynomial L-series of degree less than deg f, the additive L-polynomial of 4.6.
- The [Frobenius sum](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/Auxiliary.html#Polynomial.frobeniusTracePoly) f + f^q + ⋯ + f^{q^n} represents the relative trace. Its Hasse derivatives have degree bounds independent of n, which is what lets Stepanov's method count solutions of Tr(f(x)) = b.

### Roadmap coverage

- **Layer 0 is partial.** Characters with values in {0, ±1} are now shown to be [trivial or quadratic](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Basic.html#MulChar.isQuadratic_iff_eq_one_or_eq_quadraticChar). The named complex quadratic character η_F and its parity API are not established here.
- **Layers 1 and 2 are partial.** Layer 1 lacks some ψ_F-specialised restatements and the order-6 formula. Layer 2 has [Jacobsthal's two-squares identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq) but lacks J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q, the cubic norm form, the sign of φ₂(1) and the elliptic Jacobsthal identity.
- **Layer 3 is partial.** Only the product formula (3.4) is missing.
- **Layer 4 is partial.** 4.1, 4.2, 4.4 and 4.6 are done. 4.3 has a one-sided [bound for Tr(f(x)) = b](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/PointCount.html#Polynomial.mul_card_filter_trace_eval_eq_le) and absolute irreducibility of both Artin–Schreier equations, but not its two-sided bounds. 4.5 and 4.7–4.9 are missing.
- **Layer 5 is partial.** 5.1, 5.2, 5.4 and 5.6 are done. The 2√q bound (5.5) is proved only for untwisted sums in characteristic two; 5.3 and the Kloosterman angle are missing.
- **Layer 6 is partial.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing.
- **Layer 7 is partial.** 7.1 and the Gauss–Jacobi relation are done, and 7.5 has its untwisted even-exponent case and the non-square vanishing. Missing: Chinese-remainder multiplicativity of Jacobi sums, 7.4, the rest of 7.5, and 7.6.

## The frontier

- **Stepanov's bound for Artin–Schreier equations** (4.3): what remains is turning the one-sided trace count into |N − Q| ≤ C√Q for y^q − y = f(x), and the same for y^q − y = ax^d + bx^{−d}.
- **Weil's bounds for additive and Kloosterman sums** (4.8, 5.5): both L-polynomials are done, so each waits on its case of 4.3. In odd characteristic the curve with d = 1 is [rewritten](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/DiscriminantCurve.html#TauCeti.unitMulAddDivEquivSqEqSqSubMul) as z² = (y^q − y)² − 4ab with separable right side, a possible route through Stepanov's bound for y² = f(x).
- **Weil's bound for multiplicative character sums** (4.5, 4.7): the resultant-character L-polynomial of degree ≤ m − 1 remains, then the assembly.
- **Kloosterman sums modulo p^k** (7.4–7.6): odd-exponent Salié, the twisted prime-power bounds and twisted multiplicativity remain before the general-modulus Weil bound.
- **The Hasse–Davenport product formula and Salié's finite-field evaluation** (3.4, 5.3): the product formula specialises ClassicalArithmeticCompletion §7.29, and 5.3 needs its duplication case. Gross–Koblitz (6.4–6.5) stays blocked on inputs from DirichletPadicLFunctions.
