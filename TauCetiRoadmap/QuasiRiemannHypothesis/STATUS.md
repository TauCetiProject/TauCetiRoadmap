<!--tauceti-status:v1 {"roadmap":"QuasiRiemannHypothesis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 fixed-numerator characters, §2.3 sextic symbol at composite moduli, §2.4 finite families, §2.5 composite cubic reciprocity and supplements","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"76d39c230b213bb80ca346cb48e956763c6b7e3ba371a1bd5f20df8e184c2268","roadmap":"QuasiRiemannHypothesis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: QuasiRiemannHypothesis

This file documents the status of the QuasiRiemannHypothesis roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the pure complex analysis behind the method, is complete. It covers zero-free half-planes, the zero abscissa of a family, the continuation principle and the lemma that fixes the height exponent. Layer 2 is partial: primary elements of ℤ[ω] are done, but none of the power-residue-symbol work has landed. Layers 3–11 have not begun. These are the kernels, Gauss sums, Hecke bounds and the transfer, large sieves, zero detection, theta functions on ℍ³, the probe, the `11/12` half-plane and its consequences.

### Named results

- **The continuation principle**: [`zeroAbscissa_le_of_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/ContinuationPrinciple.html#TauCeti.zeroAbscissa_le_of_isBigO). Take a family of L-functions in which each member has an average that is O(Z^(θ+c)) and is within O(Z^(β*+c−σ)) of a Mellin–Barnes integral carrying `H/(L·D)`. Then the family's zero abscissa β* is at most θ. Only c, θ and σ are fixed before the member. This is §1.3, with meromorphy assumed only on `Re s > θ`.
- **Zero-free half-planes from the growth of a Mellin inverse**: [`zeroFreeRightOf_of_mellinInv_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/ZeroFree.html#TauCeti.zeroFreeRightOf_of_mellinInv_isBigO). Suppose `L·G` is analytic and nonvanishing, and the Mellin inverse of `G` is O(x^(−θ)) at `0`. Then `L` has no zero right of θ. This single-function step drives the principle.
- **Trading a height loss for half the saving**: [`isBigO_rpow_atTop_of_forall_isBigO_rpow_mul_one_add_rpow_add_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Asymptotics.html#TauCeti.isBigO_rpow_atTop_of_forall_isBigO_rpow_mul_one_add_rpow_add_rpow). This is §1.4, Lemma 11.1 of the source. It turns a family of bounds depending on `N` and `τ` into one saving `m/2`, in the quantifier order that §1.3 needs.
- **Unique primary generators in ℤ[ω]**: [`Ideal.existsUnique_isOneModThree_span_singleton_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/Primary.html#Ideal.existsUnique_isOneModThree_span_singleton_eq). Every ideal prime to 3 has exactly one generator `≡ 1 (mod 3)`, which is the representative that every ideal sum in later layers runs over.

### Notable definitions and infrastructure

- **Zero-free right of σ**: [`ZeroFreeRightOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.ZeroFreeRightOf). The predicate reads the meromorphic order rather than values, so principal poles are allowed and junk values at poles are never consulted. Tau Ceti already relates it to nonvanishing of Dirichlet L-functions, and for Hecke L-functions to the primitive character, which are the §1.1 bridges the final theorem will use.
- **The zero abscissa**: [`zeroAbscissa`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa). This is the number β* of the source, and its API covers all of §1.2. It is [at most σ exactly when the whole family is zero-free right of σ](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa_le_iff), it is approached by zeros when it exceeds `1/2`, and it is unchanged by nonvanishing correction factors.
- **Elements one modulo three**: [`IsOneModThree`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/Primary.html#TauCeti.IsOneModThree). This is the multiplicative primary normalisation, with norms `≡ 1 (mod 3)`, `1` as the only primary unit, and a dictionary to the older `IsPrimaryEisenstein` convention through negation. The sextic and cubic symbols of Layer 2 are indexed by these elements.

### Roadmap coverage

Layer 1 is done: §§1.1–1.4 are all in place. Layer 2 is partial: §2.2 (primary elements) is done. Still missing are §2.1 (power residue symbols as ray class characters), §2.3 (the sextic symbol at composite moduli), §2.4 (finite fixed-numerator families) and §2.5 (cubic reciprocity at composite moduli with its supplements). Tau Ceti has cubic reciprocity only for primary primes of different norms and against rational integers. Layers 3 through 11 are untouched.

## The frontier

- **Cubic reciprocity at composite moduli (§2.5)**: extend Tau Ceti's prime law to coprime primary `a, b` by multiplicativity. The case the existing law misses is a pair of conjugate primes of one split norm. The supplements for `ω`, `λ` and `4` are also needed.
- **The sextic symbol at composite moduli (§2.3)**: define `χ_c` through `powerResidueSymbolIdeal` with the zero extension, and prove the multiplicativity and the identifications `χ_c² = (·/c)_3` and `χ_c³ = (·/c)_2`. Primary generators are now available to index it.
- **The fixed-numerator theorem (§2.1)**: realise `𝔟 ↦ (a/𝔟)_n` as a ray class character. This waits on global Artin reciprocity and the conductor results of ClassFieldTheory Layer 11 and §13.1, and on the Frobenius action of ClassicalArithmeticCompletion §1.34.
- **Layer 3, smooth profiles and the lattice ℤ[ω]**: separation norms, the Gaussian Mellin weight with `MW_G(s) = e^(s²)`, and Poisson summation on cosets of `b𝓞`. The layer is self-contained apart from ThetaSeries Layer 1.
- **The transfer of zero-free half-planes (§5.5)**: pass from primitive Hecke L-functions of an abelian field to all Dirichlet L-functions. It needs the base-change factorization of §5.4. Layer 1 now supplies its §1.1 input.
