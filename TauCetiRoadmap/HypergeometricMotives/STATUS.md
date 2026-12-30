<!--tauceti-status:v1 {"roadmap":"HypergeometricMotives","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.7-1.10 p-parts, rotation number, primitive datum, interlacing; their part of 1.12","state":"partial"},{"id":"Layer 2","remaining":"weight formula of 2.3, Hodge symmetry, both parity laws and delta, swap/scaling, weight zero iff interlace, Hodge polygon","state":"partial"},{"id":"Layer 3","remaining":"bezoutMatrix D and the Bézout module; companion matrices, Levelt triple and theorem, Hermitian form, Beukers-Heckman, 3.9-3.10","state":"partial"},{"id":"Layer 4","remaining":"admissibility 4.1, character independence and rationality, gamma-vector form, Landau bound and integrality, Greene comparison","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eb4db0ceb88f94b618ecd7e1457c346fa01a5909b0b4f9fedea3ec199f36f2b6","roadmap":"HypergeometricMotives","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: HypergeometricMotives

This file documents the status of the HypergeometricMotives roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun, and none is finished. Layer 1 has everything about its carriers, dictionary, gamma vector, reciprocity, wild primes and specialization cusps. It still lacks `p`-parts, the rotation number, the primitive datum and interlacing. Layers 2–4 each have their objects: the zigzag with its weight and Hodge vector, the general Bézout matrix, and Katz's sums together with the Beukers–Cohen–Mellit sums. None of these layers yet has its symmetry, parity or arithmetic theorems. The Frobenius and Euler-factor layer (Layer 5) and the point counts (Layer 6) have not begun.

### Named results

- **Beukers–Cohen–Mellit Proposition 3.1** — for `t ≠ 0`, Katz's exponential sum over the torus `t ∏ xᵢ = ∏ yⱼ` equals `ω(−1)^{∑ b} S_q(a, b | t)`. A consequence is that [`S_q` is an algebraic integer](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.isIntegral_katzSum). [`katzExpSum_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.katzExpSum_eq)
- **The cyclotomic dictionary** — the parameter pairs that come from cyclotomic data are exactly the Galois-stable ones, and each comes from a unique datum. [`range_toParameters`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.range_toParameters)
- **The Beukers–Cohen–Mellit Pochhammer identity** — the Pochhammer quotient of a datum is `M⁻ⁿ` times the factorial ratio with exponents `γ`. [`prod_ascPochhammer_div_eq_mul_prod_factorial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Pochhammer.html#TauCeti.Hypergeometric.CyclotomicData.prod_ascPochhammer_div_eq_mul_prod_factorial)
- **The good/tame/wild trichotomy** — for a datum and a specialization `t`, every prime is good, tame or wild, and at `t = 1` no prime is tame. [`isGood_or_isTame_or_isWild`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Specialization.html#TauCeti.Hypergeometric.CyclotomicData.isGood_or_isTame_or_isWild)
- **The Bézout determinant formula** — for polynomials of degree at most `d`, the determinant of the Bézout matrix is `(−1)^{d(d−1)/2}` times the resultant, so it is nonzero for coprime polynomials over a domain. [`det_bezout`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Bezout/Basic.html#Polynomial.det_bezout)

### Notable definitions and infrastructure

- **Parameter pairs and cyclotomic data.** These are the two carriers. [Parameter pairs](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parameters.html#TauCeti.Hypergeometric.Parameters) come with swap, negation, shift and unit scaling, and [cyclotomic data](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/CyclotomicData.html#TauCeti.Hypergeometric.CyclotomicData) come with `Φ_A` and `Φ_B`. Every later layer is stated over one of them.
- **The zigzag walk and the [Hodge vector](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/HodgeVector.html#TauCeti.Hypergeometric.Parameters.hodgeVector).** The recorded heights fill an interval, the Hodge numbers sum to the degree, and shifting leaves the vector unchanged. Hodge symmetry and the parity laws will be stated for this vector.
- **The [cusp of `t` at `p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Specialization.html#TauCeti.Hypergeometric.cuspAt).** It is read off from the valuations of `t` and `t − 1`, and it defines good and tame primes. Layer 5's bad primes will be stated in these terms.

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1–1.6 and 1.11 are done.
  - 1.5 now has the signed reciprocity [`reverse_phiA`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Reciprocity.html#TauCeti.Hypergeometric.CyclotomicData.reverse_phiA). It also has the prime-power formula for [`Φ_A(1)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Reciprocity.html#TauCeti.Hypergeometric.CyclotomicData.eval_one_phiA) and the corresponding statements for `Φ_B`.
  - Of 1.12, the parts about objects already defined are in. Swap negates `γ` and preserves the wild set, goodness and tameness. Inverting `t` preserves goodness and tameness.
  - Sections 1.7–1.10 have not begun. No `p`-part, rotation number, primitive datum or interlacing predicate was found in the tree.
- **Layer 2 is partial.** Sections 2.1–2.2 and the walk half of 2.3 are done. The `max Z − min Z − 1` weight formula and 2.4–2.9 remain.
- **Layer 3 is partial.** Only the general-polynomial half of 3.8 is in. `bezoutMatrix D`, the Bézout module and the rest of the layer have not begun.
- **Layer 4 is partial.** Sections 4.2–4.3 are done for integer parameter vectors. Admissibility (4.1) and 4.4–4.12 remain.
- **Layers 5 and 6 are untouched.**

## The frontier

- **Hodge symmetry and the parity laws (2.3–2.6)**: the algebraic inputs from 1.5 are now proved. What remains is the weight formula `max Z − min Z − 1`, then `h_p = h_{w−p}`, the two parity laws, the type and the twist `δ ≥ 0`. Everything about `q^δ H_q` waits on `δ`.
- **The Bézout module (rest of 3.8)**: specialize `bezout` to `Φ_A` and `Φ_B`. Then prove that `ℤ^d / bezoutMatrix D · ℤ^d` is finite of order the absolute determinant, and record its invariant factors. The coprimality input is [already proved](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/CyclotomicData.html#TauCeti.Hypergeometric.CyclotomicData.isCoprime_phiA_phiB).
- **Admissibility (4.1)**: define the integer parameter vectors of an admissible pair, and show that for cyclotomic data admissibility means `N ∣ q − 1`. [Some power of every non-wild prime satisfies this](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/WildPrimes.html#TauCeti.Hypergeometric.CyclotomicData.exists_pos_denominator_dvd_pow_sub_one), so admissibility is what will connect the existing sums to cyclotomic data. Character independence and rationality (4.4–4.5) follow from it.
- **Rotation number, primitive datum and interlacing (1.8–1.10, 2.8)**: these need only Layer 1 and the counting function. They would finish the datum-level half of 1.12.
- **Levelt's theorem and the gamma-vector form (Layer 3, 4.7–4.9)**: the Levelt triple needs the companion matrices of `ClassicalArithmeticCompletion`. Integrality needs `δ` and the Gauss-sum valuation from the same roadmap. This report does not establish whether those are available.
