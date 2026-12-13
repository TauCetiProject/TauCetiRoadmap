<!--tauceti-status:v1 {"roadmap":"HypergeometricMotives","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5 signed reciprocity for Φ_A and Φ_A(1); 1.7-1.10 p-parts, rotation number, primitive datum, interlacing; their part of 1.12","state":"partial"},{"id":"Layer 2","remaining":"weight formula of 2.3, Hodge symmetry, both parity laws and delta, swap/scaling, weight zero iff interlace, Hodge polygon","state":"partial"},{"id":"Layer 3","remaining":"bezoutMatrix D and the Bézout module; companion matrices, Levelt triple and theorem, Hermitian form, Beukers-Heckman, 3.9-3.10","state":"partial"},{"id":"Layer 4","remaining":"admissibility 4.1, character independence and rationality, gamma-vector form, Landau bound and integrality, Greene comparison","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eb4db0ceb88f94b618ecd7e1457c346fa01a5909b0b4f9fedea3ec199f36f2b6","roadmap":"HypergeometricMotives","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: HypergeometricMotives

This file documents the status of the HypergeometricMotives roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun and none is finished. Layer 1 has its carriers, dictionary, gamma vector, wild primes and good/tame/wild classification. Layer 2 has the zigzag, the weight and the Hodge vector. Layer 3 has the general Bézout matrix. Layer 4 has Katz's sum and the Beukers–Cohen–Mellit sums. None of them yet has its symmetry, parity or arithmetic theorems. The Frobenius and Euler-factor layer (Layer 5) and the point counts (Layer 6) have not begun.

### Named results

- **Beukers–Cohen–Mellit Proposition 3.1** — for `t ≠ 0`, Katz's exponential sum over the torus `t ∏ xᵢ = ∏ yⱼ` equals `ω(−1)^{∑ b} S_q(a, b | t)`, and as a consequence [`S_q` is an algebraic integer](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.isIntegral_katzSum). [`katzExpSum_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.katzExpSum_eq)
- **The cyclotomic dictionary** — the parameter pairs that come from cyclotomic data are exactly the Galois-stable ones, and each comes from a unique datum. [`range_toParameters`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.range_toParameters)
- **The Beukers–Cohen–Mellit Pochhammer identity** — the Pochhammer quotient of a datum is `M⁻ⁿ` times the factorial ratio with exponents `γ`. It rests on [the uniqueness of the gamma vector](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/GammaVector.html#TauCeti.Hypergeometric.CyclotomicData.eq_gamma_of_phiA_mul_prod_eq_phiB_mul_prod). [`prod_ascPochhammer_div_eq_mul_prod_factorial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Pochhammer.html#TauCeti.Hypergeometric.CyclotomicData.prod_ascPochhammer_div_eq_mul_prod_factorial)
- **The good/tame/wild trichotomy** — for a datum and a specialization `t`, every prime is good, tame or wild, and at `t = 1` no prime is tame. [`isGood_or_isTame_or_isWild`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Specialization.html#TauCeti.Hypergeometric.CyclotomicData.isGood_or_isTame_or_isWild)
- **The Bézout determinant formula** — for polynomials of degree at most `d`, the determinant of the Bézout matrix is `(−1)^{d(d−1)/2}` times the resultant, so it is nonzero for coprime polynomials over a domain. [`det_bezout`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Bezout.html#Polynomial.det_bezout)

### Notable definitions and infrastructure

- **Parameter pairs and cyclotomic data.** These are the two carriers: [parameter pairs](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parameters.html#TauCeti.Hypergeometric.Parameters) with swap, negation, shift and unit scaling, and [cyclotomic data](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/CyclotomicData.html#TauCeti.Hypergeometric.CyclotomicData) with `Φ_A`, `Φ_B`. Every later layer is stated over one of them.
- **The zigzag walk and the [Hodge vector](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/HodgeVector.html#TauCeti.Hypergeometric.Parameters.hodgeVector).** The recorded heights fill an interval, the Hodge numbers sum to the degree, and shifting leaves the vector unchanged.
- **The [cusp of `t` at `p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Specialization.html#TauCeti.Hypergeometric.cuspAt).** It is read off from the valuations of `t` and `t − 1`, and it defines good and tame primes. Inversion exchanges the zero and infinity cusps. Layer 5's bad primes will be stated in these terms.

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1–1.4, 1.6 and 1.11 are done.
  - Of 1.5, the negation-stability of `α(A)` is in ([`neg_toParameters`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.neg_toParameters)), and so is the reciprocity of [products of `Φ_n` with `n ≠ 1`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Reflect.html#Polynomial.reverse_prod_cyclotomic). The signed identity for `Φ_A` and the values `Φ_A(1)` were not found.
  - Of 1.12, the parts that concern objects already defined are in: swap negates `γ` and preserves the wild set, goodness and tameness, and inversion of `t` preserves goodness and tameness.
  - Sections 1.7–1.10 have not begun: `p`-parts, rotation number, primitive datum and interlacing.
- **Layer 2 is partial.** Sections 2.1–2.2 and the walk half of 2.3 are done. The `max Z − min Z − 1` weight formula and 2.4–2.9 remain.
- **Layer 3 is partial.** Only the general-polynomial half of 3.8 is in. `bezoutMatrix D`, the Bézout module and the rest of the layer have not begun.
- **Layer 4 is partial.** Sections 4.2–4.3 are done for integer parameter vectors. Admissibility 4.1 and 4.4–4.12 remain.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The Bézout module (rest of 3.8)**: specialize `bezout` to `Φ_A`, `Φ_B`. Then prove that `ℤ^d / bezoutMatrix D · ℤ^d` is finite of order the absolute determinant, and record its invariant factors. The coprimality input is [already proved](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/CyclotomicData.html#TauCeti.Hypergeometric.CyclotomicData.isCoprime_phiA_phiB).
- **Reciprocity, Hodge symmetry and the parity laws (1.5, 2.4–2.6)**: lift the reciprocity of the `Φ_n` to `X^d Φ_A(1/X) = (−1)^{m_A} Φ_A(X)` and evaluate `Φ_A(1)`. Then prove `h_p = h_{w−p}`, the two parity laws, the type and the twist `δ ≥ 0`. Everything about `q^δ H_q` waits on `δ`.
- **Admissibility (4.1)**: define the integer parameter vectors of an admissible pair, and show that for cyclotomic data admissibility means `N ∣ q − 1`. [Some power of every non-wild prime satisfies this](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/WildPrimes.html#TauCeti.Hypergeometric.CyclotomicData.exists_pos_denominator_dvd_pow_sub_one), so this step now connects the existing sums to cyclotomic data. Character independence and rationality (4.4–4.5) follow from it.
- **Rotation number, primitive datum and interlacing (1.8–1.10, 2.8)**: these need only Layer 1 and the counting function, and they would finish the datum-level half of 1.12.
- **Levelt's theorem and the gamma-vector form (Layer 3, 4.7–4.9)**: the Levelt triple needs the companion matrices of `ClassicalArithmeticCompletion`, and integrality needs `δ` and the Gauss-sum valuation from the same roadmap. This report does not establish whether those are available.
