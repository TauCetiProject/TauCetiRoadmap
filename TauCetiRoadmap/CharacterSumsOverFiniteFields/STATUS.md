<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the named complex quadratic character eta_F and its parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"general J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4) for m \u003e= 3; the duplication case is done","state":"partial"},{"id":"Layer 4","remaining":"4.3(ii) for d \u003e 1, Weil's additive bound (4.8), the Artin-Schreier half of 4.9","state":"partial"},{"id":"Layer 5","remaining":"the 2 sqrt(q) bound for twisted Kloosterman sums K(chi; a, b) with chi nontrivial","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, odd-exponent Salie, dyadic and twisted prime-power bounds (7.5), the general-modulus Weil bound (7.6)","state":"partial"}],"readme_sha":"3af1317cebc6d4de321539f51bcbec34cd53edb12e3b843841cde8aa21398535","roadmap":"CharacterSumsOverFiniteFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Weil's three bounds are proved: the bound for multiplicative character sums, with its point counts, and the 2√q bound for untwisted Kloosterman sums over every finite field. Stepanov's two-sided bound for Artin–Schreier curves, Salié's evaluation and the Hasse–Davenport lifting and duplication formulas are also in. Every layer is still partial. The main gaps are Weil's additive bound, the twisted Kloosterman bound, the general Hasse–Davenport product formula, Gross–Koblitz and the general-modulus bound.

### Named results

- **Weil's bound for multiplicative character sums**: if f is not a constant times an (ord χ)-th power and has m distinct roots, then |∑ χ(f(x))| ≤ (m − 1)√q ([`norm_sum_apply_eval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_eval_le)). The [point count for y^d = f(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#TauCeti.abs_card_filter_pow_eq_eval_sub_le_mul_sqrt) follows for every d ≠ 0.
- **Weil's bound for untwisted Kloosterman sums**: |K(a, b)| ≤ 2√q over every finite field, for a nontrivial additive character and (a, b) ≠ (0, 0) ([`norm_kloostermanSum_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/WeilBound.html#TauCeti.norm_kloostermanSum_one_le)).
- **Stepanov's bound for Artin–Schreier curves**: for f over E of degree m prime to q = |F|, the number of points on y^q − y = f(x) is within 2q²(2qm + m + 1)√Q of Q = |E|, uniformly in E ([`abs_card_filter_pow_sub_eq_eval_sub_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/ArtinSchreier.html#Polynomial.abs_card_filter_pow_sub_eq_eval_sub_le)).
- **Salié's evaluation**: in odd characteristic, for every a and every b ≠ 0, K(η; a, b) = η(b) g(η) ∑_{y² = 4ab} ψ(y) ([`kloostermanSum_quadraticChar_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Salie.html#TauCeti.kloostermanSum_quadraticChar_eq)).
- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries) carries every lifting relation and both Weil bounds proved so far.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr f) is the additive counterpart of the resultant character. Its [L-series is a polynomial of degree less than deg f](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.exists_degree_lt_coe_eq_lSeries_traceWeight_of_ne_one), which is 4.6.
- The [local factors of a Dirichlet character](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LocalFactor.html#DirichletCharacter.localFactor) split χ modulo N into characters modulo the prime powers of N. They are what lets sums modulo c factor over prime powers.

### Roadmap coverage

- **Layers 0 and 1 are partial.** The named complex quadratic character η_F and its parity API are not in the tree. Layer 1 lacks g(χ)g(χ⁻¹) = χ(−1)q against ψ_F, and it lacks the order-6 formula.
- **Layer 2 is partial.** [Jacobsthal's two-squares identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq) and the diagonal-equation count for every b are done. The general J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q, the cubic norm form and the elliptic reading of φ₂ are missing.
- **Layer 3 is partial.** Of 3.4, only the [duplication case](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/Duplication.html#MulChar.gauss_mul_gauss_mul_quadraticChar) m = 2 is done.
- **Layer 4 is partial.** 4.1, 4.2, 4.3 (i), 4.4–4.7 and the multiplicative half of 4.9 are done. Of 4.3 (ii) only d = 1 in odd characteristic is in the tree. Weil's additive bound 4.8 and the Artin–Schreier half of 4.9 are missing.
- **Layer 5 is partial.** 5.1–5.4, 5.6 and the untwisted half of 5.5 are done, including the Kloosterman angle. The bound for χ ≠ 1 is missing.
- **Layers 6 and 7 are partial.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing. For sums modulo c, 7.1, the Gauss–Jacobi relation, [twisted multiplicativity](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Coprime.html#TauCeti.kloostermanSum_zmod_mul) (7.4), the even-exponent Salié evaluation and the non-square vanishing are done. The Chinese-remainder factorisation of Jacobi sums, the rest of 7.5 and 7.6 are missing.

## The frontier

- **Weil's bound for additive sums** (4.8): the two-sided Artin–Schreier bound, the additive L-polynomial and the power-sum lemma are all in the tree. What remains is the counting identity over the shifts ψ_t and the conclusion |∑ ψ(f(x))| ≤ (n − 1)√q. The Artin–Schreier half of 4.9 follows from it.
- **The twisted Kloosterman bound** (5.5 for χ ≠ 1): the [curve count with twists](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PointCount.html#TauCeti.natCard_sigma_pow_card_sub_eq_sum_kloostermanSum) is in place. It needs Stepanov's bound for y^q − y = ax^d + bx^{−d} with d > 1 (4.3 (ii)).
- **Weil's bound for a general modulus** (7.6): multiplicativity now reduces it to prime powers. Still missing are Salié's evaluation for odd exponents, the dyadic bound, and the twisted and conductor-weighted prime-power bounds of 7.5.
- **The Jacobi-sum identities**: the general J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q, the cubic norm form a² − ab + b² = q, and the Chinese-remainder factorisation of Jacobi sums modulo N are not in the tree.
- **The Hasse–Davenport product formula for m ≥ 3 and Gross–Koblitz** (3.4, 6.4–6.5): both depend on supplier roadmaps, ClassicalArithmeticCompletion §7.29 and DirichletPadicLFunctions.
