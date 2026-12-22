<!--tauceti-status:v1 {"roadmap":"QuasiRiemannHypothesis","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 fixed-numerator characters, §2.3 sextic symbol at composite moduli, §2.4 finite families, §2.5 composite cubic reciprocity and supplements","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"76d39c230b213bb80ca346cb48e956763c6b7e3ba371a1bd5f20df8e184c2268","roadmap":"QuasiRiemannHypothesis","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: QuasiRiemannHypothesis

This file documents the status of the QuasiRiemannHypothesis roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the pure complex analysis behind the method, is complete: zero-free half-planes, the zero abscissa of a family, the continuation principle and the lemma that fixes the height exponent. Layer 2 is partial. Primary elements of ℤ[ω] are done, but none of the power-residue-symbol work has landed. Layers 3–11 have not begun. These run from the kernels and Gauss sums through the probe to the `11/12` half-plane and its consequences.

### Named results

- **The continuation principle** — take a family of L-functions in which each member's average is O(Z^(θ+c)) and lies within O(Z^(β*+c−σ)) of a Mellin–Barnes integral carrying `H/(L·D)`. Then the family's zero abscissa β* is at most θ, with only c, θ and σ fixed before the member. This is §1.3, with meromorphy assumed only on `Re s > θ`: [`zeroAbscissa_le_of_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/ContinuationPrinciple.html#TauCeti.zeroAbscissa_le_of_isBigO).
- **Zero-free half-planes from the growth of a Mellin inverse** — if `L·G` is analytic and nonvanishing and the Mellin inverse of `G` is O(x^(−θ)) at `0`, then `L` has no zero right of θ. This step drives the principle: [`zeroFreeRightOf_of_mellinInv_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/ZeroFree.html#TauCeti.zeroFreeRightOf_of_mellinInv_isBigO).
- **Trading a height loss for half the saving** — this is §1.4, Lemma 11.1 of the source. It turns a family of bounds depending on `N` and `τ` into one saving `m/2`, in the quantifier order that §1.3 needs: [`isBigO_rpow_atTop_of_forall_isBigO_rpow_mul_one_add_rpow_add_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Asymptotics.html#TauCeti.isBigO_rpow_atTop_of_forall_isBigO_rpow_mul_one_add_rpow_add_rpow).
- **The baseline half-plane `Re s > 1`** — the Riemann zeta function and every Dirichlet L-function are zero-free right of 1 in the order-based sense. This is the starting point that the `11/12` theorem is meant to improve: [`zeroFreeRightOf_one_riemannZeta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/Meromorphic.html#TauCeti.zeroFreeRightOf_one_riemannZeta), [`zeroFreeRightOf_one_LFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/ZeroFree.html#DirichletCharacter.zeroFreeRightOf_one_LFunction).
- **Unique primary generators in ℤ[ω]** — every ideal prime to 3 has exactly one generator `≡ 1 (mod 3)`. Every ideal sum in later layers runs over these representatives: [`Ideal.existsUnique_isOneModThree_span_singleton_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/Primary.html#Ideal.existsUnique_isOneModThree_span_singleton_eq).

### Notable definitions and infrastructure

- **Zero-free right of σ** — the predicate reads the meromorphic order rather than values, so principal poles are allowed and junk values at poles are never consulted. It is already linked to Dirichlet L-functions and, for Hecke L-functions, to the primitive character: [`ZeroFreeRightOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.ZeroFreeRightOf).
- **The zero abscissa** — the number β* of the source, with the whole §1.2 API. It is [at most σ exactly when the whole family is zero-free right of σ](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa_le_iff), it is approached by zeros once it exceeds `1/2`, and nonvanishing correction factors leave it unchanged: [`zeroAbscissa`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa).
- **Elements one modulo three** — the multiplicative primary normalisation, with norms `≡ 1 (mod 3)`, `1` as the only primary unit, and a dictionary to the older `IsPrimaryEisenstein` convention through negation. The sextic and cubic symbols of Layer 2 will be indexed by these elements: [`IsOneModThree`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/Primary.html#TauCeti.IsOneModThree).

### Roadmap coverage

Layer 1 is done: §§1.1–1.4 are all in place, and §1.1 now includes its zeta and Dirichlet examples. Layer 2 is partial: §2.2 (primary elements) is done. The rest of the layer is missing: §2.1 (power residue symbols as ray class characters), §2.3 (the sextic symbol at composite moduli), §2.4 (finite fixed-numerator families) and §2.5 (cubic reciprocity at composite moduli, with its supplements). Tau Ceti has cubic reciprocity only for primary primes of different norms and against rational integers. Layers 3 through 11 are untouched.

## The frontier

- **Cubic reciprocity at composite moduli (§2.5)** — extend the prime law to coprime primary `a, b` by multiplicativity. The case the existing law misses is a pair of conjugate primes of one split norm. The supplements for `ω`, `λ` and `4` are also needed.
- **The sextic symbol at composite moduli (§2.3)** — define `χ_c` through `powerResidueSymbolIdeal` with the zero extension. Then prove multiplicativity and the identifications `χ_c² = (·/c)_3` and `χ_c³ = (·/c)_2`.
- **The fixed-numerator theorem (§2.1)** — realise `𝔟 ↦ (a/𝔟)_n` as a ray class character. This waits on global Artin reciprocity and the conductor results of ClassFieldTheory Layer 11 and §13.1, and on the Frobenius action of ClassicalArithmeticCompletion §1.34.
- **Layer 3, smooth profiles and the lattice ℤ[ω]** — separation norms, the Gaussian Mellin weight with `MW_G(s) = e^(s²)`, and Poisson summation on cosets of `b𝓞` with the self-dual measure. The layer is self-contained apart from ThetaSeries Layer 1.
- **The transfer of zero-free half-planes (§5.5)** — pass from primitive Hecke L-functions of an abelian field to all Dirichlet L-functions. It needs the base-change factorization of §5.4. Layer 1 already supplies its §1.1 input.
