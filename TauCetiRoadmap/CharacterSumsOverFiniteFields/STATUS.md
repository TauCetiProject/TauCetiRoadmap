<!--tauceti-status:v1 {"roadmap":"CharacterSumsOverFiniteFields","to_sha":"0c703d54281890e99b303ac2f25914c965a19b0a","ts":"2026-12-02T14:22:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the complex quadratic character eta_F with its uniqueness and parity API","state":"partial"},{"id":"Layer 1","remaining":"g(chi)g(chi^-1) = chi(-1)q against psi_F, the sign of g(eta) over F_p, the order-6 formula","state":"partial"},{"id":"Layer 2","remaining":"J(chi,psi)J(chi^-1,psi^-1) = q, the cubic norm form, the sign of phi_2(1), the elliptic Jacobsthal identity","state":"partial"},{"id":"Layer 3","remaining":"lifted sums, the Hasse-Davenport lifting and product relations, lifting Jacobi sums","state":"partial"},{"id":"Layer 4","remaining":"Stepanov's bounds, the L-polynomials of character sums, Weil's bounds and the point-count corollaries","state":"partial"},{"id":"Layer 5","remaining":"Salie's evaluation, the Kloosterman L-polynomial and lifting relation, the 2 sqrt(q) bound","state":"partial"},{"id":"Layer 6","remaining":"the twisted Stickelberger valuations, the Jacobi multiplicity in O_K, the Gross-Koblitz evaluation","state":"partial"},{"id":"Layer 7","remaining":"CRT multiplicativity, twisted multiplicativity, prime-power evaluations, the general-modulus Weil bound","state":"partial"}],"readme_sha":"ba96b9f1be4681f4d5d1b3348dc2493f744d05d147f0166af0fcf6a654fef34a","roadmap":"CharacterSumsOverFiniteFields","to_sha":"0c703d54281890e99b303ac2f25914c965a19b0a"}-->
# Status: CharacterSumsOverFiniteFields

This file documents the status of the CharacterSumsOverFiniteFields roadmap up until `0c703d5` (2026-12-02T14:22:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characters of Layer 0 are nearly complete. Much of the algebraic theory of Gauss and Jacobi sums in Layers 1–2 is in place. Every later layer is partial, and none of the roadmap's main theorems is proved yet: the Hasse–Davenport relation, Weil's bounds, Salié's evaluation and the Gross–Koblitz evaluation are all missing.

### Named results

- **Jacobsthal's two-squares identity**: over a field with q ≡ 1 (mod 4) elements, q = (φ₂(1)/2)² + (φ₂(r)/2)² for every non-square r, where φ₂ is the quadratic Jacobsthal sum ([`jacobsthalPhi_two_sq_add_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/Jacobsthal/Basic.html#TauCeti.jacobsthalPhi_two_sq_add_sq)).
- **The Gauss-sum expansion of Kloosterman sums**: on a finite commutative ring, K(χ; a, b) is a normalised sum over multiplicative characters θ of products g(θ) g(χθ) of Gauss sums ([`kloostermanSum_eq_inv_mul_sum_gaussSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/GaussExpansion.html#TauCeti.kloostermanSum_eq_inv_mul_sum_gaussSum)).
- **Multiple Jacobi sums as quotients of Gauss sums**: when the product of the characters is nontrivial, J(χ₁, …, χ_r) = ∏ g(χᵢ) / g(∏ χᵢ). Its absolute value is therefore √q^(r−1) ([`multiJacobiSum_one_eq_prod_gaussSum_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/JacobiSum/Multiple.html#TauCeti.multiJacobiSum_one_eq_prod_gaussSum_div)).
- **Solutions of diagonal equations**: the number of solutions of ∑ aᵢxᵢ^dᵢ = b is given by Jacobi sums, and its deviation from the expected count has a square-root bound ([`abs_card_sum_mul_pow_eq_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/JacobiSum/Diagonal.html#TauCeti.abs_card_sum_mul_pow_eq_sub_le)).
- **The Stickelberger valuation of Jacobi sums**: the valuation of J(ω^{−a}, ω^{−b}) is given by digit sums, (p−1)·v(J) + s(c)·v(p) = (s(a)+s(b))·v(p). This holds at a prime of a Dedekind ring containing ζ_p ([`intValuation_jacobiSum_inv_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaussSum/Stickelberger.html#TauCeti.intValuation_jacobiSum_inv_pow)).

### Notable definitions and infrastructure

- The [canonical additive character](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/FiniteField.html#TauCeti.FiniteField.stdAddChar) ψ_F(x) = e(Tr x/p). Every nontrivial additive character is a unique shift of it, and every unqualified Gauss and Kloosterman sum in the roadmap is taken against it.
- Lifting characters through the [norm](https://taucetiproject.org/docs/TauCeti/NumberTheory/MulChar/LiftNorm.html#MulChar.liftNorm) and the [trace](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LiftTrace.html#AddChar.liftTrace). With their order, injectivity and image, these are exactly the objects the Hasse–Davenport relation compares.
- The [L-series of a function multiplicative on monic polynomials](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/MonicPolynomial.html#TauCeti.Polynomial.lSeries). It has its Euler product, its logarithmic derivative (power sums over irreducibles) and a polynomiality criterion. Both Hasse–Davenport and Weil's bounds run through it.

### Roadmap coverage

- **Layer 0 is partial.** The only gap is the ℂ-valued quadratic character η_F, with its uniqueness and parity facts.
- **Layers 1 and 2 are partial.**
  - Already there: the Gauss sum against ψ_F, its field of definition and Galois action, translated and scaled Jacobi sums, multiple Jacobi sums, diagonal equations, and the Jacobsthal sums with their Jacobi-sum expansions.
  - Still missing: several ψ_F-specialised restatements, such as g(χ)g(χ⁻¹) = χ(−1)q and J(χ, ψ)J(χ⁻¹, ψ⁻¹) = q; the sign of g(η) over 𝔽_p; the order-6 formula; φ₂(1) = −2a; and the elliptic identity ∑ η(x³+ax) = φ₂(a).
- **Layer 3 is partial.** Only 3.1, the L-series, is done. Lifted sums, the Hasse–Davenport lifting and product relations, and Jacobi-sum lifting are absent.
- **Layer 4 is partial.** Hasse derivatives (4.1) and the power-sum lemma (4.4) are done. Stepanov's method for y^d = f(x) has its interpolation step and its auxiliary polynomial but not the bound. The Artin–Schreier case, both L-polynomials, Weil's bounds and the point-count corollaries are untouched.
- **Layer 5 is partial.** Done: the definition, the elementary identities, the degenerate parameters and the Gauss-sum expansion. Missing: the corollaries of the expansion, Salié's evaluation, the Kloosterman L-polynomial and the 2√q bound.
- **Layer 6 is partial.** The Teichmüller character is read as the power residue symbol, and Stickelberger's theorem is available at one prime above p. Missing: the twisted valuations at the other primes, the Jacobi-sum multiplicity in 𝓞_K, and everything built on Gross–Koblitz.
- **Layer 7 is partial.** Done: imprimitive Gauss sums, the Gauss–Jacobi relation and the generic Kloosterman sum. Missing: Chinese-remainder multiplicativity, twisted multiplicativity, the prime-power evaluations and the general-modulus Weil bound.

## The frontier

- **The Hasse–Davenport lifting relation** (3.2–3.3). The lifted characters and the L-series exist. What remains is the lifted sums S_n(λ) as sums over the extension, the root-power identity, and −g(χ∘N, ψ∘Tr) = (−g(χ, ψ))^n.
- **Stepanov's bound for y^d = f(x)** (4.2). The interpolation step and the nonvanishing of the auxiliary polynomial are proved but not yet combined into the point-count bound, uniform over extensions.
- **Weil's bounds for polynomial character sums** (4.5–4.9). They need the L-polynomials of multiplicative and additive character sums, then Stepanov's bound fed through the existing power-sum lemma.
- **Kloosterman sums: Salié's evaluation and |K(a, b)| ≤ 2√q** (5.3–5.5). These two results are what Layer 7's twisted multiplicativity, prime-power evaluation and general-modulus bound τ(c)(m,n,c)^{1/2}c^{1/2} need.
- **The Gross–Koblitz evaluation** (6.4–6.5). It is blocked on supplied inputs: Morita's p-adic Gamma function and the Gross–Koblitz formula from DirichletPadicLFunctions are not in the library.
