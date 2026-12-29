<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the named complex quadratic character eta_F and its parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F and the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"general J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"the Hasse-Davenport product formula (3.4) for m \u003e= 3; the duplication case is done","state":"partial"},{"id":"Layer 4","remaining":"two-sided Artin-Schreier bound 4.3(i), 4.3(ii) for d \u003e 1, Weil's additive bound (4.8), the Artin-Schreier half of 4.9","state":"partial"},{"id":"Layer 5","remaining":"the 2 sqrt(q) bound for twisted Kloosterman sums K(chi; a, b) with chi nontrivial","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT for Jacobi sums, twisted multiplicativity, odd-exponent Salie and twisted prime-power bounds, the general-modulus Weil bound","state":"partial"}],"readme_sha":"0303e0901ffefb7e0408f49e1f069026fb15f61e9e9249904c2241e5bfb07f26","roadmap":"CharacterSumsOverFiniteFields","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Weil's three bounds are proved: the bound for multiplicative character sums, together with its point-count corollary for y^d = f(x), and the 2√q bound for untwisted Kloosterman sums over every finite field. Salié's evaluation and the Hasse–Davenport lifting and duplication formulas are also proved. Every layer is still partial. The main gaps are Weil's additive bound, the twisted Kloosterman bound, the general Hasse–Davenport product formula, Gross–Koblitz and the general-modulus bound.

### Named results

- **Weil's bound for multiplicative character sums**: if f is not a constant times an (ord χ)-th power and has m distinct roots, then |∑ χ(f(x))| ≤ (m − 1)√q ([`norm_sum_apply_eval_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#MulChar.norm_sum_apply_eval_le)). The resulting [point count for y^d = f(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#TauCeti.abs_card_filter_pow_eq_eval_sub_le_mul_sqrt) holds for every d ≠ 0 through d′ = gcd(q − 1, d).
- **Weil's bound for untwisted Kloosterman sums**: |K(a, b)| ≤ 2√q over every finite field, for a nontrivial additive character and (a, b) ≠ (0, 0) ([`norm_kloostermanSum_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/WeilBound.html#TauCeti.norm_kloostermanSum_one_le)).
- **Salié's evaluation**: in odd characteristic, for every a and every b ≠ 0, K(η; a, b) = η(b) g(η) ∑_{y² = 4ab} ψ(y) ([`kloostermanSum_quadraticChar_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Salie.html#TauCeti.kloostermanSum_quadraticChar_eq)).
- **The Hasse–Davenport lifting relation**: for a degree-n extension E/F and characters not both trivial, −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))ⁿ ([`hasseDavenport_lift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/HasseDavenport.html#TauCeti.hasseDavenport_lift)).
- **The Hasse–Davenport duplication formula**: in odd characteristic, g(χ) g(χη) = χ(4)⁻¹ g(χ²) g(η) for every χ, including χ² = 1 ([`gauss_mul_gauss_mul_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/Duplication.html#MulChar.gauss_mul_gauss_mul_quadraticChar)).

### Notable definitions and infrastructure

- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries) carries every lifting relation and both Weil bounds proved so far. Its multiplicative instance, the [resultant character](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/LSeries.html#MulChar.normWeight), gives the L-polynomial of 4.5.
- The [Kloosterman angle](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Angle.html#AddChar.kloostermanAngle) θ ∈ [0, π] is defined by K = −2√q cos θ.
- The [trace weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LSeries.html#AddChar.traceWeight) g ↦ ψ(Tr f) is the additive counterpart of the resultant character (4.6). With the [Frobenius sum](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/Auxiliary.html#Polynomial.frobeniusTracePoly) for the relative trace, it is ready for the additive Weil bound.

### Roadmap coverage

- **Layers 0 and 1 are partial.** The named complex quadratic character η_F and its parity API are not in the tree. Layer 1 lacks g(χ)g(χ⁻¹) = χ(−1)q against ψ_F, and it lacks the order-6 formula.
- **Layer 2 is partial.** [Jacobsthal's two-squares identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq) and its sign are done, and the diagonal-equation count covers every b. The general J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q is missing. Only [its power-residue case J(χ, χ)J(χ⁻¹, χ⁻¹) = N P](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/JacobiSum.html#Ideal.jacobiSum_powerResidueSymbol_mul_jacobiSum_inv) is in the tree. The cubic norm form and the elliptic reading of φ₂ are also missing.
- **Layer 3 is partial.** Of 3.4, only the duplication case m = 2 is done. The product formula for m ≥ 3 is not in the tree; this roadmap takes it from ClassicalArithmeticCompletion §7.29.
- **Layer 4 is partial.** 4.1, 4.2, 4.4–4.7 and the multiplicative half of 4.9 are done, including [the hyperelliptic count](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/WeilBound.html#TauCeti.abs_card_filter_sq_eq_eval_sub_le_mul_sqrt). Of 4.3 there is only a one-sided [bound for Tr(f(x)) = b](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Stepanov/Trace/PointCount.html#Polynomial.mul_card_filter_trace_eval_eq_le) and the d = 1 case of (ii) in odd characteristic. The two-sided bound (i), (ii) for d > 1, 4.8 and the Artin–Schreier half of 4.9 are missing.
- **Layer 5 is partial.** 5.1–5.4 and 5.6 are done, and so are the angle and [its extension formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Angle.html#TauCeti.kloostermanSum_one_liftTrace_eq) from 5.5. The bound for χ ≠ 1 is missing.
- **Layers 6 and 7 are partial.** Stickelberger's theorem holds at one prime above p. The twisted valuations, the Jacobi multiplicity in 𝓞_K and Gross–Koblitz are missing. For sums modulo c, 7.1, the Gauss–Jacobi relation and Salié's evaluation modulo p^{2h} are done. Missing: Chinese-remainder multiplicativity of Jacobi sums, 7.4, the rest of 7.5, and 7.6.

## The frontier

- **The two-sided Artin–Schreier bound** (4.3 (i)): the one-sided Stepanov bound for Tr(f(x)) = b is in place. What remains is the two-sided estimate |N − Q| ≤ C√Q.
- **Weil's bound for additive sums and the Artin–Schreier point count** (4.8, then the second half of 4.9): the L-polynomial is done; both wait only on 4.3 (i).
- **The twisted Kloosterman bound** (5.5 for χ ≠ 1): the [curve count with twists](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/PointCount.html#TauCeti.natCard_sigma_pow_card_sub_eq_sum_kloostermanSum) is in place. It needs Stepanov's bound for y^q − y = ax^d + bx^{−d} with d > 1.
- **The Jacobi-sum identities of Layer 2**: the general J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q and the cubic norm form a² − ab + b² = q are not in the tree. The [absolute value of a Jacobi sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/JacobiSum/Norm.html#TauCeti.norm_jacobiSum) is.
- **The Hasse–Davenport product formula for m ≥ 3 and Gross–Koblitz** (3.4, 6.4–6.5): both depend on supplier roadmaps, ClassicalArithmeticCompletion §7.29 and DirichletPadicLFunctions.
