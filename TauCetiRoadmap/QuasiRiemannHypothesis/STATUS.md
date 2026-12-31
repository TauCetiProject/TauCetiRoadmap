<!--tauceti-status:v1 {"roadmap":"QuasiRiemannHypothesis","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 fixed-numerator characters, §2.4 finite families, and the composite supplements of §2.5 (ω, λ mod 9, and χ_c(4))","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"76d39c230b213bb80ca346cb48e956763c6b7e3ba371a1bd5f20df8e184c2268","roadmap":"QuasiRiemannHypothesis","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: QuasiRiemannHypothesis

This file documents the status of the QuasiRiemannHypothesis roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete. It is the complex analysis behind the method: zero-free half-planes, the zero abscissa of a family, the continuation principle and the choice of the height exponent. Layer 2 is mostly in place. Primary elements, the sextic symbol at composite moduli and cubic reciprocity at composite moduli are done. The fixed-numerator theorem, its finite families and the composite supplements are still to come. Layers 3–11 have not begun.

### Named results

- **The continuation principle** — take a family of L-functions in which each member's average is O(Z^(θ+c)) and lies within O(Z^(β*+c−σ)) of a Mellin–Barnes integral carrying `H/(L·D)`. Then the family's zero abscissa β* is at most θ, with only c, θ and σ fixed before the member: [`zeroAbscissa_le_of_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/ContinuationPrinciple.html#TauCeti.zeroAbscissa_le_of_isBigO).
- **Zero-free half-planes from the growth of a Mellin inverse** — if `L·G` is analytic and nonvanishing and the Mellin inverse of `G` is O(x^(−θ)) at `0`, then `L` has no zero right of θ: [`zeroFreeRightOf_of_mellinInv_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/ZeroFree.html#TauCeti.zeroFreeRightOf_of_mellinInv_isBigO).
- **Cubic reciprocity at composite moduli** — `(a/b)_3 = (b/a)_3` for elements of ℤ[ω] congruent to 1 modulo 3, which, unlike the prime law it extends, covers conjugate primes of one split norm: [`IsOneModThree.cubic_reciprocity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/CubicReciprocity.html#TauCeti.IsOneModThree.cubic_reciprocity).
- **The baseline half-plane `Re s > 1`** — the Riemann zeta function and every Dirichlet L-function are zero-free right of 1 in the order-based sense. This is the half-plane the `11/12` theorem is meant to improve: [`zeroFreeRightOf_one_riemannZeta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/Meromorphic.html#TauCeti.zeroFreeRightOf_one_riemannZeta), [`zeroFreeRightOf_one_LFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/ZeroFree.html#DirichletCharacter.zeroFreeRightOf_one_LFunction).
- **Unique primary generators in ℤ[ω]** — every ideal prime to 3 has exactly one generator `≡ 1 (mod 3)`, so the ideal sums of later layers can run over these representatives: [`Ideal.existsUnique_isOneModThree_span_singleton_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/Primary.html#Ideal.existsUnique_isOneModThree_span_singleton_eq).

### Notable definitions and infrastructure

- **Zero-free right of σ** — the predicate reads the meromorphic order rather than values. Principal poles are therefore allowed, and junk values at poles are never consulted: [`ZeroFreeRightOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.ZeroFreeRightOf).
- **The zero abscissa** — the number β* of the source. It is [at most σ exactly when the whole family is zero-free right of σ](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa_le_iff), and nonvanishing correction factors leave it unchanged: [`zeroAbscissa`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa).
- **The sextic residue character** — the character χ_c of the source, defined at any modulus and read in ℂ. Its square is the cubic character and its cube the quadratic one. It is multiplicative in the modulus and has order exactly six at primes away from six. The Gauss sums of Layer 4 and the Kubota character of Layer 8 will be built from it: [`Ideal.sexticResidueSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/Sextic.html#Ideal.sexticResidueSymbol).

### Roadmap coverage

Layer 1 is done: §§1.1–1.4 are in place, with the zeta and Dirichlet examples of §1.1. Layer 2 is partial:

- **Done:** §2.2 (primary elements), §2.3 (the sextic symbol at composite moduli) and the reciprocity law of §2.5.
- **Missing:** §2.1 (power residue symbols as ray class characters) and §2.4 (finite fixed-numerator families, which rest on §2.1).
- **Supplements of §2.5:** Tau Ceti has Eisenstein's supplements only at primary primes and at rational integers. The composite forms `(ω/d)_3 = ω^(α₂)` and `(λ/d)_3 = ω^(−α₃)` are not stated, and neither is `χ_c(4) = (c/(−2))_3`.

Layers 3 through 11 are untouched. A search finds none of their objects, such as separation norms, Gauss sums modulo ideals, the Kubota character or the probe. The tree's `gaussianMellin` is the archimedean gamma factor, not the weight `W_G` of §3.3.

## The frontier

- **The supplements at composite moduli (§2.5)** — prove `(ω/d)_3 = ω^(α₂)` and `(λ/d)_3 = ω^(−α₃)` for `d ≡ 1 + α₂λ² + α₃λ³ (mod 9)`, and `χ_c(4) = (2/c)_3 = (c/(−2))_3`. The prime supplements and composite reciprocity are now both available.
- **Gauss sums modulo ideals and of the sextic symbol (§§4.1, 4.3)** — the sextic symbol and the cube of the cubic Gauss sum are both available. §4.1 also needs the additive character of LFunctions Layer 5.
- **The fixed-numerator theorem (§2.1)** — realise `𝔟 ↦ (a/𝔟)_n` as a ray class character. This waits on global Artin reciprocity and the conductor results of ClassFieldTheory Layer 11 and §13.1, and on the Frobenius action of ClassicalArithmeticCompletion §1.34. §2.4 follows once it is done.
- **Layer 3, smooth profiles and the lattice ℤ[ω]** — separation norms, the Gaussian Mellin weight with `MW_G(s) = e^(s²)`, and Poisson summation on cosets of `b𝓞` with the self-dual measure. Apart from ThetaSeries Layer 1, the layer is self-contained.
- **The transfer of zero-free half-planes (§5.5)** — pass from primitive Hecke L-functions of an abelian field to all Dirichlet L-functions. It needs the base-change factorization of §5.4.
