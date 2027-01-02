<!--tauceti-status:v1 {"roadmap":"QuasiRiemannHypothesis","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§§3.1–3.2 profiles, separation norms and seminorm bounds; the W_G decomposition of §3.3; §3.4 kernel decay; §3.5 Poisson summation on ℤ[ω]","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"76d39c230b213bb80ca346cb48e956763c6b7e3ba371a1bd5f20df8e184c2268","roadmap":"QuasiRiemannHypothesis","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: QuasiRiemannHypothesis

This file documents the status of the QuasiRiemannHypothesis roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are complete. They are the complex analysis of the method and the arithmetic of power residue symbols over ℚ(ω), now including the fixed-numerator theorem. Layer 3 has begun with the Gaussian Mellin weight. Layers 4–11 have not begun.

### Named results

- **The fixed-numerator theorem** — for a nonzero algebraic integer `a` in a field containing the `n`-th roots of unity, `𝔟 ↦ (a/𝔟)_n` is a ray class character whose modulus is supported on the primes dividing `na`: [`exists_rayClassCharacter_powerResidueSymbolIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/RayClass.html#RingHom.exists_rayClassCharacter_powerResidueSymbolIdeal).
- **Finite families of sextic characters over ℚ(ω)** — the sextic symbols whose numerators are built from units and elements with prime factors in a fixed set `S` containing the primes above 2 and 3 are ray class characters of one common modulus supported on `S`: [`exists_rayClassCharacter_sexticResidueSymbol_unit_mul_prod_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/FixedNumeratorFamily.html#RingHom.exists_rayClassCharacter_sexticResidueSymbol_unit_mul_prod_pow).
- **Cubic reciprocity at composite moduli** — `(a/b)_3 = (b/a)_3` for elements of ℤ[ω] congruent to 1 modulo 3. Unlike the prime law it extends, it covers conjugate primes of one split norm: [`IsOneModThree.cubic_reciprocity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/CubicReciprocity.html#TauCeti.IsOneModThree.cubic_reciprocity).
- **The continuation principle** — take a family of L-functions in which each member's average is O(Z^(θ+c)) and lies within O(Z^(β*+c−σ)) of a Mellin–Barnes integral carrying `H/(L·D)`. Then the family's zero abscissa β* is at most θ, with only c, θ and σ fixed before the member: [`zeroAbscissa_le_of_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/ContinuationPrinciple.html#TauCeti.zeroAbscissa_le_of_isBigO).
- **The Mellin transform of the Gaussian weight** — `W_G(y) = (2√π)⁻¹ exp(−(log y)²/4)` has Mellin transform `e^(s²)` at every `s`, and [Mellin inversion recovers it](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/GaussianWeight.html#TauCeti.mellinInv_cexp_sq) on every vertical line: [`hasMellin_gaussianMellinWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/GaussianWeight.html#TauCeti.hasMellin_gaussianMellinWeight).

### Notable definitions and infrastructure

- **The zero abscissa** — the number β* of the source, read through a zero-free predicate that uses meromorphic order, so poles are allowed and junk values are never read: [`zeroAbscissa`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ZeroFree.html#TauCeti.zeroAbscissa).
- **The sextic residue character** — the character χ_c of the source, defined at any modulus and read in ℂ. Its square is the cubic character and its cube the quadratic one. The Gauss sums of Layer 4 and the Kubota character of Layer 8 are to be built from it: [`Ideal.sexticResidueSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/Sextic.html#Ideal.sexticResidueSymbol).
- **Frobenius on Kummer radicals** — an arithmetic Frobenius at a prime away from `n` and `a` acts on an `n`-th root of `a` by the power residue symbol: [`IsArithFrobAt.apply_eq_powerResidueSymbol_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PowerResidueSymbol/Frobenius.html#IsArithFrobAt.apply_eq_powerResidueSymbol_mul).

### Roadmap coverage

Layer 1 is done: §§1.1–1.4 are in place, with the zeta and Dirichlet examples. Layer 2 is done:

- **§2.1:** the fixed-numerator theorem, with its multiplicativity and its triviality on `n`-th powers.
- **§§2.2–2.4:** primary elements, the sextic symbol at composite moduli and the finite families.
- **§2.5:** composite reciprocity, the supplements [`(ω/d)_3 = ω^(α₂)` and `(λ/d)_3 = ω^(−α₃)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/SupplementaryLaws.html#IsPrimitiveRoot.powerResidueSymbolIdeal_mk_toInteger_and_one_add_two_mul_toInteger_of_mod_nine) for `d` modulo 9, and [`χ_c(4)` as a cubic symbol modulo 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Three/SexticSymbol.html#TauCeti.IsOneModThree.sexticResidueSymbol_four).

Whether §2.4's bound `6^(|S|+1)` on the family's size is stated separately is not visible from the documentation.

Layer 3 is partial. In §3.3, the Mellin transform and the Mellin inversion of `W_G` are done. Its decomposition into pieces of compact logarithmic support, with their tail bound, is missing. Nothing has landed for profiles and separation norms (§3.1), the seminorm bounds (§3.2), the kernel decay (§3.4) or Poisson summation on ℤ[ω] (§3.5). Layers 4 through 11 are untouched. A search finds none of their objects, such as Gauss sums modulo ideals or the Kubota character.

## The frontier

- **Profiles and separation norms (§§3.1–3.2)** — define the logarithmic Fourier transform and `‖w‖_{J,sep}`, then prove the seminorm, Sobolev and Mellin-decay bounds. The rest of Layer 3 rests on these.
- **Decomposing the Gaussian weight (§3.3)** — cut `W_G` into pieces `W_G(e^k x) χ(log x)` with one compact logarithmic support and summable seminorms, and bound the tail `|k| > κ log Z − C₀`.
- **The self-dual lattice ℤ[ω] and Poisson on cosets (§3.5)** — Tau Ceti has [the hexagonal lattice with covolume √3/2](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Hexagonal.html#TauCeti.HexagonalLattice.covolume_lattice) and its Euclidean dual. What remains is self-duality for the pairing `e(xy)` under the measure `(2/√3) dx dy`, and coset Poisson summation through ThetaSeries Layer 1.
- **Gauss sums modulo ideals and of the sextic symbol (§§4.1, 4.3)** — the sextic symbol is available; the README routes §4.1 through the additive character of LFunctions Layer 5.
- **The transfer of zero-free half-planes (§5.5)** — pass from primitive Hecke L-functions of an abelian field to all Dirichlet L-functions. It needs the base-change factorization of §5.4.
