<!--tauceti-status:v1 {"roadmap":"HypergeometricMotives","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5-1.12: reciprocity, wild primes, p-parts, rotation number, primitive datum, interlacing, cusps, data-level duality","state":"partial"},{"id":"Layer 2","remaining":"weight formula of 2.3, Hodge symmetry, both parity laws and delta, swap/scaling, weight zero iff interlace, Hodge polygon","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"admissibility 4.1, character independence and rationality, gamma-vector form, Landau bound and integrality, Greene comparison","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cc701b0a445da8e1b300a7f7eddccb4609a245d6555768bfd21cd1e0439d0a52","roadmap":"HypergeometricMotives","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: HypergeometricMotives

This file documents the status of the HypergeometricMotives roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of three layers are in. In Layer 1, the carriers, the dictionary between them and the gamma vector are done. In Layer 2, the zigzag defines the weight and Hodge vector. In Layer 4, Katz's sum and the Beukers–Cohen–Mellit sums `S_q`, `H_q` are defined and compared. Each of these layers stops before its symmetry, parity and arithmetic theorems, and the monodromy (Layer 3), the Frobenius and Euler-factor layer (Layer 5) and the point counts (Layer 6) have not begun.

### Named results

- **Beukers–Cohen–Mellit Proposition 3.1**: for a generating character `ω` and `t ≠ 0`, Katz's exponential sum over the torus `t ∏ xᵢ = ∏ yⱼ` equals `ω(−1)^{∑ b} S_q(a, b | t)`. This is Fourier inversion on `Fˣ`, and it is what makes the finite sums arithmetic objects. [`katzExpSum_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.katzExpSum_eq)
- **Integrality of the Katz sum**: for nonzero `t`, `S_q(a, b | t)` is an algebraic integer. [`isIntegral_katzSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.isIntegral_katzSum)
- **The cyclotomic dictionary**: the parameter pairs that come from cyclotomic data are exactly the Galois-stable ones, and each comes from a unique datum. [`range_toParameters`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.range_toParameters), [`existsUnique_toParameters_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.existsUnique_toParameters_eq)
- **Uniqueness of the gamma vector**: in characteristic zero, any finitely supported exponent function satisfying the identity `Φ_A/Φ_B = ∏ (Xⁿ − 1)^{γ(n)}`, with denominators cleared, is the gamma vector. The proof rests on [the multiplicative independence of the `Xⁿ − 1`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/ProdXPowSubOne.html#Polynomial.eq_of_prod_X_pow_sub_one_pow_eq). [`eq_gamma_of_phiA_mul_prod_eq_phiB_mul_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/GammaVector.html#TauCeti.Hypergeometric.CyclotomicData.eq_gamma_of_phiA_mul_prod_eq_phiB_mul_prod)
- **The Beukers–Cohen–Mellit Pochhammer identity**: the Pochhammer quotient of a cyclotomic datum is `M⁻ⁿ` times the factorial ratio with exponents `γ`. This is the source of Chebyshev-type factorial ratios such as Bober's `A = [30]`, `B = [5,3,2,1]`. [`prod_ascPochhammer_div_eq_mul_prod_factorial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Pochhammer.html#TauCeti.Hypergeometric.CyclotomicData.prod_ascPochhammer_div_eq_mul_prod_factorial)

### Notable definitions and infrastructure

- **Parameter pairs and cyclotomic data.** These are the two carriers, with swap, negation, shift, unit scaling and the common denominator on [parameter pairs](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parameters.html#TauCeti.Hypergeometric.Parameters), and the cyclotomic products `Φ_A`, `Φ_B` on [cyclotomic data](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/CyclotomicData.html#TauCeti.Hypergeometric.CyclotomicData). Every later layer is stated over one of them.
- **The zigzag walk and the [Hodge vector](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/HodgeVector.html#TauCeti.Hypergeometric.Parameters.hodgeVector).** The walk is defined in block form, and the recorded heights are proved to be the heights of its up-steps. They fill an interval, the Hodge numbers sum to the degree, and the vector is invariant under shift. This is what the symmetry and parity laws of Layer 2 will be proved about.
- **The normalized finite sum [`hypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.hypergeometricSum).** This is `H_q`, proved equal to the form in Beukers–Cohen–Mellit's Definition 1.1, with a nonvanishing normalizing factor and the value `1/(1 − q)` at `t = 0`. It takes integer parameter vectors, not parameter pairs.

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1–1.4 are done: parameter pairs, cyclotomic data, the dictionary, and the gamma vector with `r`, `s`, `M` and the Pochhammer identity. Sections 1.5–1.12 have not begun: reciprocity, wild primes, `p`-parts, the rotation number, the primitive datum, interlacing, cusps, and the data-level duality.
- **Layer 2 is partial.** Sections 2.1–2.2 are done. Of 2.3, the identification of the recorded heights with the walk is in, but the `max Z − min Z − 1` formula for the weight is not. Sections 2.4–2.9 have not begun.
- **Layer 4 is partial.** Sections 4.2–4.3 are done for integer parameter vectors. The admissibility bridge 4.1 and sections 4.4–4.12 remain.
- **Layers 3, 5 and 6 are untouched.**

## The frontier

- **Reciprocity, Hodge symmetry and the parity laws (1.5, 2.4–2.6)**: prove that `Φ_A` is palindromic up to the sign `(−1)^{m_A}`, hence that `α(A)` is negation-stable. Then prove `h_p = h_{w−p}`, the two parity laws, the type, and the twist `δ` with `δ ≥ 0`. Everything about `q^δ H_q` waits on `δ`.
- **Admissibility (4.1)**: define the integer parameter vectors of an admissible pair, and show that for cyclotomic data admissibility means `N ∣ q − 1`. This connects the existing sums to cyclotomic data, and character independence and rationality (4.4–4.5) follow from it.
- **Wild primes and interlacing (1.6, 1.10, 2.8)**: prove the characterizations of wild primes, and prove that for `d > 0` the weight is zero exactly when the parameters interlace. Both only need what is already in place.
- **Gamma-vector form and integrality (4.7–4.9)**: these need `δ` from 2.5, together with `ClassicalArithmeticCompletion` 7.29 and 7.12 (the Gauss-sum valuation), as the README specifies.
- **Monodromy (Layer 3)**: the Levelt triple, Levelt's theorem and the Beukers–Heckman criterion. These need Layer 1 together with the companion matrices of `ClassicalArithmeticCompletion` 2.46 and 2.60. Whether those are available is not established here.
