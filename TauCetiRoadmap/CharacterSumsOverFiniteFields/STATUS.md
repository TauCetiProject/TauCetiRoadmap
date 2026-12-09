<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the complex quadratic character eta_F with its uniqueness and parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the sign of phi_2(1), the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the Artin-Schreier Stepanov bound, the multiplicative L-polynomial, Weil's bounds and the point-count corollaries","state":"partial"},{"id":"Layer 5","remaining":"Salie's evaluation, the 2 sqrt(q) bound outside untwisted characteristic two, the Kloosterman angle","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, twisted multiplicativity, prime-power evaluations, the general-modulus Weil bound","state":"partial"}],"readme_sha":"ba96b9f1be4681f4d5d1b3348dc2493f744d05d147f0166af0fcf6a654fef34a","roadmap":"CharacterSumsOverFiniteFields","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hasse–Davenport lifting relation is proved through the polynomial L-series, so Layer 3 is done except for the product formula. The Kloosterman L-polynomial and Stepanov's bound for y^d = f(x) are proved too. Every layer is still partial: Weil's bounds, Salié's evaluation and the Gross–Koblitz evaluation are missing.

### Named results

- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters χ, ψ that are not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ. The same holds for Jacobi sums ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift), [`jacobiSum_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/JacobiSum/HasseDavenport.html#TauCeti.jacobiSum_lift)).
- **The sign of the quadratic Gauss sum**: over 𝔽_q with q = p^f odd, g(η) = (−1)^(f−1)(ε_p√p)^f, where ε_p is 1 or i according to p mod 4. The prime-field case is proved directly, and Hasse–Davenport lifts it to 𝔽_q ([`gauss_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/GaussSum.html#TauCeti.gauss_quadraticChar)).
- **The Kloosterman L-polynomial and lifting relation**: L(T) = 1 + K(χ; a, b) T + χ(−b/a) q T². So the Kloosterman sum over any extension is −(ω₁ⁿ + ω₂ⁿ), where ω₁ and ω₂ are its reciprocal roots ([`kloostermanSum_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/LSeries.html#TauCeti.kloostermanSum_lift)).
- **Stepanov's bound for y^d = f(x)**: when f is not a constant times an ℓ-th power for any ℓ > 1 dividing d, the number of points differs from Q by O(√Q), uniformly over finite extensions of size Q ([`abs_card_filter_pow_eq_eval_map_sub_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Kummer.html#Polynomial.abs_card_filter_pow_eq_eval_map_sub_le)).
- **Jacobsthal's two-squares identity**: for q ≡ 1 (mod 4), q = (φ₂(1)/2)² + (φ₂(r)/2)² for every non-square r ([`jacobsthalPhi_two_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries), with its Euler product and polynomiality criterion. Gauss, Kloosterman and additive polynomial sums now each have a weight whose L-series is a known polynomial.
- [Lifted sums](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.extensionSum) over an extension, identified with the L-series power sums and, through the root-power identity, with powers of reciprocal roots.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr_{F[X]/(g)} f). Newton's identities show that its L-series is a polynomial of degree less than deg f.

### Roadmap coverage

- **Layer 0 is partial.** It lacks only the ℂ-valued quadratic character η_F and its uniqueness and parity API.
- **Layers 1 and 2 are partial.**
  - Layer 1 gained the prime-field sign of g(η). It still lacks some ψ_F-specialised restatements and the order-6 formula.
  - Layer 2 now has the absolute values of Jacobi sums. It still lacks J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q, the cubic norm form, the sign of φ₂(1) and the elliptic Jacobsthal identity.
- **Layer 3 is partial.** 3.1–3.3 and 3.5 are done; the Hasse–Davenport product formula (3.4) is not.
- **Layer 4 is partial.** Done: Hasse derivatives (4.1), Stepanov's Kummer bound (4.2), the power-sum lemma (4.4) and the additive L-polynomial (4.6). Missing: the Artin–Schreier bound (4.3), the multiplicative L-polynomial (4.5), Weil's bounds (4.7–4.8) and the point-count corollaries (4.9).
- **Layer 5 is partial.** 5.1, 5.2, 5.4 and 5.6 are done. Salié's evaluation (5.3) is missing. The bound of 5.5 is proved only for untwisted sums in characteristic two, together with the fact that the endpoint ±2√q is never attained. The Kloosterman angle is also missing.
- **Layer 6 is partial and unchanged.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing.
- **Layer 7 is partial.**
  - Done: Gauss sums of Dirichlet characters, which now multiply across coprime moduli (7.1), and the Gauss–Jacobi relation.
  - Missing: Chinese-remainder multiplicativity of Jacobi sums, twisted multiplicativity of Kloosterman sums, the prime-power evaluations and the general-modulus Weil bound.

## The frontier

- **Weil's bound for multiplicative character sums** (4.5, 4.7). Stepanov's bound, the non-power reduction, the twist averaging and the power-sum lemma are all present. What remains is the resultant-character L-polynomial of degree ≤ m − 1 and the assembly of these pieces.
- **Weil's bound for additive character sums** (4.3, 4.8). The L-polynomial is done. The prerequisite is Stepanov's bound for y^q − y = f(x).
- **|K(χ; a, b)| ≤ 2√q in general** (5.5). The L-polynomial, the lifting relation and the identity expressing the curve count for y^q − y = a z^d + b z^(−d) through Kloosterman sums are proved. Stepanov's bound for that curve (4.3(ii)) is missing.
- **The Hasse–Davenport product formula and Salié's evaluation** (3.4, 5.3). The product formula specialises a relation that the README takes from ClassicalArithmeticCompletion §7.29. Salié's evaluation needs its duplication case.
- **The Gross–Koblitz evaluation** (6.4–6.5) is still blocked on supplied inputs: Morita's p-adic Gamma function and the Gross–Koblitz formula from DirichletPadicLFunctions.
