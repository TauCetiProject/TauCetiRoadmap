<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 product rule and power-series embedding; §§1.2–1.5 (product and forgotten bases, transition matrices, completion, Cauchy kernels)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has started: the stable monomial basis of Λ in §1.1 is in place, with its coordinates read off as coefficients. The rest of §1.1, all of §§1.2–1.5 and Layers 2–5 have not begun, so none of the five headline theorems is proved yet.

### Named results

- **The monomial basis of Λ** — over every degree n, the monomial symmetric functions `m_μ` for `μ ⊢ n` are a basis of the degree-n part ([`stableMsymmBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.stableMsymmBasis)), and together they are a basis of the whole ring ([`SymmetricFunction.monomialBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.SymmetricFunction.monomialBasis)).
- **Monomial coordinates are coefficients** — the coordinate of f at `m_μ` is the coefficient of `x₀^{μ₀} x₁^{μ₁} ⋯` in the specialization of f to any alphabet with at least as many letters as μ has parts ([`stableMsymmBasis_repr_apply`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.stableMsymmBasis_repr_apply)).
- **The vanishing criterion** — over a nontrivial coefficient ring, `m_μ` specializes to zero in d variables exactly when μ has more than d parts ([`stableSymmetricProj_stableMsymm_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.stableSymmetricProj_stableMsymm_eq_zero_iff)).

### Notable definitions and infrastructure

- **The stable monomial function** [`stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.stableMsymm) is the compatible family of the monomial symmetric polynomials of μ in every finite alphabet. It is compatible because of [stability under setting the last variable to zero](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Monomial.html#TauCeti.aeval_snoc_zero_msymm). This gives Λ its first basis besides the Schur basis, and the `h ⊗ m` form of the Cauchy kernel and the transition matrices of §1.3 are stated against it.
- **Naturality in the coefficients**: changing coefficients fixes each `m_μ` and acts on monomial coordinates through the ring map ([`stableMsymmBasis_repr_stableSymmetricMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Monomial.html#TauCeti.stableMsymmBasis_repr_stableSymmetricMap)). This lets later sections prove an expansion over ℤ and transport it.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except for two things: the product rule for monomial functions and the embedding of Λ into `MvPowerSeries ℕ R` with its image. §1.2 (the multiplicative and forgotten bases), §1.3 (transition matrices and Gale–Ryser), §1.4 (the completion and generating series) and §1.5 (Cauchy kernels and dual bases) are untouched. Layers 2 (adjoints, skew functions, determinants), 3 (specializations), 4 (plethysm, internal product, cycle index) and 5 (quasisymmetric and noncommutative symmetric functions) are untouched. Each of them depends on Layer 1.

## The frontier

- **The stable Kostka expansions (§1.3)** — `s_λ = Σ_μ K_(λμ) m_μ` and `h_μ = Σ_λ K_(λμ) s_λ` in Λ. The finite-alphabet expansions are already suppliers, including [`hsymmPart_eq_sum_kostkaNumber_smul_schurPoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HsymmPart.html#TauCeti.hsymmPart_eq_sum_kostkaNumber_smul_schurPoly). Because coordinates are now coefficients, lifting them to Λ should be close.
- **The product rule for `m_μ m_ν` (§1.1)** — the structure constants `a^κ_(μν)` count pairs of exponent vectors summing to κ. This is the last algebraic item of §1.1.
- **The power-series embedding (§1.1)** — the injective algebra map from Λ to `MvPowerSeries ℕ R` and the characterization of its image as the permutation-invariant series of bounded degree. The completion of §1.4 extends this map, so it comes first.
- **The multiplicative and forgotten bases (§1.2)** — `e_μ` and `h_μ` as bases over every ring, `p_μ` over ℚ-algebras, and `f_μ = ω(m_μ)`. These follow from the free generation and power-sum presentation that SchurWeyl §7.5 supplies.
- **The Cauchy identity and dual-basis criterion (§1.5)** — the roadmap's first main theorem. It needs §§1.2–1.3 for the `h ⊗ m` and `p ⊗ p / z` forms.
