<!--tauceti-status:v1 {"roadmap":"HypergeometricMotives","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.7-1.10: p-parts, rotation number, primitive datum, interlacing; their part of 1.12","state":"partial"},{"id":"Layer 2","remaining":"2.8 weight zero iff interlace; 2.9 Hodge polygon and special Hodge vector","state":"partial"},{"id":"Layer 3","remaining":"companion rank formula (3.1), Levelt converse, Hermitian form and signature, Beukers-Heckman criterion, Bezout module, 3.9-3.10","state":"partial"},{"id":"Layer 4","remaining":"admissibility 4.1, character independence and rationality, gamma-vector form, Landau bound and integrality, Greene comparison","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eb4db0ceb88f94b618ecd7e1457c346fa01a5909b0b4f9fedea3ec199f36f2b6","roadmap":"HypergeometricMotives","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: HypergeometricMotives

This file documents the status of the HypergeometricMotives roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun, and none is finished. The core of the zigzag layer (Layer 2) is now done: Hodge symmetry, both parity laws, the type and the twist `δ`. The core of the monodromy layer (Layer 3) is done too: the Levelt triple, the hypergeometric group and Levelt's theorem. Interlacing, the invariant form and finiteness, the Bézout module and admissibility are still open. The Frobenius and Euler-factor layer (Layer 5) and the point counts (Layer 6) have not begun.

### Named results

- **Levelt's theorem** — the hypergeometric group has a rigid generating triple. A triple with product one, the right characteristic polynomials at the two ends and a pseudoreflection in the middle is conjugate to the Levelt triple (Beukers–Heckman Theorem 3.5). In positive degree the group also [acts absolutely irreducibly](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/LeveltTriple.html#TauCeti.Hypergeometric.Parameters.isAbsolutelyIrreducible_hypergeometricGroup). The roadmap's general-field forms, [`levelt_rigidity_field`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Matrix.GeneralLinearGroup.levelt_rigidity_field) and [`levelt_irreducible_field`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Polynomial.levelt_irreducible_field), are in the tree as well. [`exists_conj_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/LeveltTriple.html#TauCeti.Hypergeometric.Parameters.exists_conj_eq)
- **The two parity laws** — for a cyclotomic datum of positive degree, the weight is even exactly when `1` occurs an odd number of times in `A ∪ B`, and [odd weight forces even degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parity.html#TauCeti.Hypergeometric.CyclotomicData.even_degree_of_odd_weight). [`even_weight_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parity.html#TauCeti.Hypergeometric.CyclotomicData.even_weight_iff)
- **Symmetry of the Hodge numbers** — for a pair stable under negation, and so for every cyclotomic datum, `h_p = h_{w−p}`. [`hodgeNumber_symm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/HodgeVector.html#TauCeti.Hypergeometric.Parameters.hodgeNumber_symm)
- **Beukers–Cohen–Mellit Proposition 3.1** — for `t ≠ 0`, Katz's exponential sum over the torus `t ∏ xᵢ = ∏ yⱼ` equals `ω(−1)^{∑ b} S_q(a, b | t)`. So `S_q` is an algebraic integer. [`katzExpSum_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/FiniteSum.html#TauCeti.Hypergeometric.katzExpSum_eq)
- **The cyclotomic dictionary** — the parameter pairs that come from cyclotomic data are exactly the Galois-stable ones. [`range_toParameters`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Dictionary.html#TauCeti.Hypergeometric.CyclotomicData.range_toParameters)

### Notable definitions and infrastructure

- **The [hypergeometric group](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/LeveltTriple.html#TauCeti.Hypergeometric.Parameters.hypergeometricGroup) and its integral form.** For a cyclotomic datum the group is [the scalar extension of a subgroup of `GL_d(ℤ)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/LeveltTriple.html#TauCeti.Hypergeometric.CyclotomicData.map_hypergeometricGroupInt). The determinant signs `(−1)^{d+m_A}`, `(−1)^{d+m_B}` and `(−1)^{m_A+m_B}` are computed.
- **The [Hodge twist `δ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parity.html#TauCeti.Hypergeometric.CyclotomicData.hodgeTwist) and the [type](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Parity.html#TauCeti.Hypergeometric.CyclotomicData.type).** The twist is a natural number satisfying `2δ + m_A + m_B = w + 1`, and it equals `−m` when `1 ∉ A`. The Frobenius trace `q^δ H_q` and the integrality theorems of Layer 4 need exactly this.
- **Parameter pairs, cyclotomic data and [the cusp of `t` at `p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hypergeometric/Specialization.html#TauCeti.Hypergeometric.cuspAt).** The two carriers, and the good/tame/wild classification Layer 5's bad primes will use.

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1–1.6 and 1.11 are done, as are the parts of 1.12 about objects already defined. A search of the tree found no `p`-part, rotation number, primitive datum or interlacing predicate (1.7–1.10).
- **Layer 2 is partial.** Sections 2.1–2.7 are done, except that 2.7's unit scaling is not stated separately. Interlacing and weight zero (2.8), the Hodge polygon and the special Hodge vector (2.9) remain.
- **Layer 3 is partial.** Sections 3.2–3.4 are done. The converse (iii) of 3.4 was not found. Section 3.1 has cyclicity of companion matrices and cyclic-vector conjugacy, but not the rank formula for `C(f)^k − 1`. Section 3.8 has the general Bézout matrix and its determinant. The Hermitian form, signature and finiteness criterion (3.5–3.7), the Bézout module, imprimitivity (3.9) and reduction mod `ℓ` (3.10) have not begun.
- **Layer 4 is partial.** Sections 4.2–4.3 are done for integer parameter vectors. Admissibility (4.1) and 4.4–4.12 remain.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The invariant Hermitian form and the signature count (3.5–3.6)**: construct `F` in the cyclic basis and the rational bilinear form of the right parity. Irreducibility, now proved, should give uniqueness up to a real scalar. Then prove `|p − q| = bhSignatureDefect`.
- **Interlacing, rotation number and primitive datum (1.8–1.10, 2.8)**: these need only Layer 1 and the counting function. `weight = 0 ⟺ Interlace` is the cyclotomic input to the Beukers–Heckman finiteness criterion (3.7), and the rotation number is the input to imprimitivity (3.9).
- **The Bézout module (rest of 3.8)**: specialize `bezout` to `Φ_A`, `Φ_B`, and prove that the cokernel is finite of order `|bezoutDeterminant D|`.
- **Admissibility (4.1) and integrality (4.8–4.9)**: admissibility would connect the existing sums to cyclotomic data. Now that `δ` exists, the exponent of the integrality theorem is defined. The gamma-vector form (4.7) and the Gauss-sum valuation come from `ClassicalArithmeticCompletion`, and whether those are available is not established here.
- **The companion rank formula (3.1)**: `rank (C(f)^k − 1) = d − #{ζ : f(ζ) = 0, ζ^k = 1}` in characteristic zero. Layer 5's tame conductor exponents read this formula.
