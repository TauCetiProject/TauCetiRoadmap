# Roadmap: solving polynomial equations by radicals

**Summary.** This roadmap builds the classical theory of equations on top of Galois theory. Every
field isomorphism `σ : K → K'` extends to an isomorphism between a splitting field of `f` over
`K` and one of `σ(f)` over `K'`, and the degree of a splitting field of a polynomial of degree
`n` divides `n!`, with no separability hypothesis. For an automorphism `σ` of order `n` of a field
`E/F`, where `F` contains a primitive `n`-th root of unity, the Lagrange resolvents
`(η, y) = ∑_{k<n} ηᵏ σᵏ(y)` satisfy `σ((η, y)) = η⁻¹ (η, y)`, have `n`-th powers in `F` when `σ`
generates `Gal(E/F)`, recover `y` as `(1/n) ∑_η (η, y)`, and a nonzero resolvent at a primitive
`n`-th root of unity generates the cyclic extension. Kummer theory is completed into a
correspondence: in an algebraic closure, if `F` contains a primitive `n`-th root of unity,
`B ↦ F(B^{1/n})` is an inclusion-preserving bijection from the subgroups `F^{×n} ⊆ B ⊆ F^×` onto
the abelian extensions whose Galois group has exponent dividing `n`, and `Gal(F(B^{1/n})/F)` is
isomorphic to `Hom(B/F^{×n}, μₙ)` through the Kummer pairing when `B/F^{×n}` is finite.

The formulas of Cardano and Ferrari are proved over every field where they make sense: if `ω` is a
primitive cube root of unity, `u³ + v³ = −q` and `uv = −p/3`, the roots of `X³ + pX + q` are
`u + v`, `ωu + ω²v` and `ω²u + ωv`, and every factorization arises this way from the Lagrange
resolvents of the roots; the roots of a depressed quartic are half-sums of square roots of the roots
of Ferrari's cubic `X³ + 2bX² + (b² − 4d)X − c²`. Over every field `F` the fixed field of `Sₙ`
acting on `F(t₁, …, tₙ)` is `F(s₁, …, sₙ)`, over which `F(t₁, …, tₙ)` is Galois of degree `n!`; the
general polynomial `Xⁿ + a₁Xⁿ⁻¹ + ⋯ + aₙ` over `F(a₁, …, aₙ)` is irreducible for `n ≥ 1` and has
Galois group `Sₙ` for every `n`, and for `n ≥ 5` none of its roots is expressible by radicals
(Abel–Ruffini). For natural numbers `a`, `b` the quintic `X⁵ − aX + b` has Galois group `S₅` over
`ℚ` whenever it is Eisenstein at a prime and `b < a`. A complex number is constructible with ruler
and compass exactly when it lies in the smallest subfield of `ℂ` closed under square roots, exactly
when it lies in a tower of quadratic extensions of `ℚ`; its degree is then a power of `2`, and the
regular `n`-gon is constructible exactly when `φ(n)` is a power of `2`, that is, when `n` is a power
of `2` times a product of distinct Fermat primes (Gauss–Wantzel). Finally, for a monic integer
polynomial `f` that is separable over `ℚ`, the proportion of primes `p ≤ N` for which `f mod p` is
separable with a given factorization pattern tends to the proportion of elements of `Gal(f/ℚ)` with
that cycle type.

The roadmap rests on Mathlib's splitting fields, Galois correspondence, Dedekind's independence of
characters, cyclotomic fields and the field `solvableByRad` of elements expressible by radicals.
From Tau Ceti it takes the Galois groups of polynomials of the [Galois groups of polynomials]
roadmap (the faithful action on roots, the cubic and quartic classification, the resolvent cubic,
factorization patterns modulo primes), Dedekind's reduction theorem of [Number field arithmetic]
3.10, the Kummer fields `F(B^{1/n})` with their degree and their intermediate fields when `B` is
finite modulo `n`-th powers, and the natural-density Chebotarev theorem of the [Chebotarev] roadmap,
with its density of splitting types in a subfield of a Galois extension, of which the density of
factorization patterns is the polynomial form. The fixed field of `Sₙ` is in Tau Ceti in the
vocabulary of symmetric algebras: the Galois theory of `Sym M` over its invariants for a faithful
representation of a finite group, part of which [Reflection invariant theory] 2.4 uses, and the
invariants of the permutation representation of `Sₙ`, an Example of its Layer 2. 5.2 states it on
`F(t₁, …, tₙ)`. Galois's theorem that a polynomial in characteristic zero is solvable by radicals
exactly when its Galois group is solvable is [Galois groups of polynomials, part III] 3.1–3.2; this
roadmap consumes it and supplies the classical formulas and the general polynomial that make that
theorem concrete. The general polynomial of degree `n` has Galois group `Sₙ`, for every `n` and
every field: 5.3 states it and derives it from the fixed field of `Sₙ`, and the theorem of Abel and
Ruffini follows from it. For `n ≥ 2` and `(n, char F) ≠ (2, 2)` the same group is the first level of
Odoni's theorem, [Arithmetic dynamics] 5.59. Lagrange resolvents for arbitrary characters of a
finite Galois group, with their equivariance and their value at the trivial character, are
[ClassicalArithmeticCompletion] 7.71; the cyclic resolvents here are their explicit form, and what
7.71 states is not a target here.

Layer 1 extends isomorphisms to splitting fields and bounds their degree. Layer 2 builds the
Lagrange resolvents of a cyclic extension, Layer 3 the Kummer correspondence. Layer 4 states the
formulas of Cardano and Ferrari, with proofs in `Suggested.lean`. Layer 5 treats the action of `Sₙ`
on rational functions, the general polynomial and the theorem of Abel and Ruffini. Layer 6 builds
ruler-and-compass constructions and proves the Gauss–Wantzel theorem. Layer 7 proves the density
theorem for factorization patterns modulo primes.

## Conventions

- **Polynomials and Galois groups.** `F[X]` is Mathlib's `Polynomial F`, `Polynomial.Splits` its
  splitting predicate, and `Polynomial.discr` its discriminant. The Galois group of `f` is
  `Polynomial.Gal f`, acting on the roots of `f` in a splitting extension through
  `Polynomial.Gal.galActionHom`. "Galois group `Sₙ`" is Tau Ceti's
  `Polynomial.HasFullSymmetricGaloisGroup`: `f` is separable and every permutation of its roots in
  a splitting field comes from a Galois automorphism.
- **Radicals.** An element of an extension of `F` is expressible by radicals when it lies in
  Mathlib's `solvableByRad F (AlgebraicClosure F)`, the smallest intermediate field closed under
  `n`-th roots for every `n ≥ 1`. This is the convention of
  [Galois groups of polynomials, part III].
- **Rational functions.** `F(t₁, …, tₙ)` is `FractionRing (MvPolynomial (Fin n) F)` with
  `tᵢ₊₁` the variable `i : Fin n`; `sⱼ` is the elementary symmetric polynomial
  `MvPolynomial.esymm (Fin n) F j`. The general polynomial uses the same field: it is Mathlib's
  free monic polynomial `Polynomial.freeMonic F n` read over the field of fractions, so the
  variable `k : Fin n` is the coefficient of `Xᵏ` and `aⱼ` is the variable `n − j`.
- **Kummer fields.** For a subgroup `B` of `F^×`, `F(B^{1/n})` is Tau Ceti's
  `TauCeti.kummerField Ω n B`, the subfield of `Ω` generated by the `n`-th roots of the elements of
  `B`; `F^{×n}` is the range of `powMonoidHom n`, and `μₙ` is `rootsOfUnity n F`.
- **Resolvents.** `(η, y)` is `lagrangeResolvent σ n η y`, an `F`-linear map in `y`. The sum runs
  over `k < n` for the given `n`, which the statements tie to the order of `σ`; at `n = 0` the
  resolvent is `0`.
- **Constructibility.** Points of the plane are complex numbers. A point is constructible when
  `IsRulerCompassConstructible` holds; the regular `n`-gon with centre `0` and vertex `1` is
  constructible when `e^{2πi/n}` is (Stewart, Definition 20.5, p. 231, with the proof of
  Lemma 20.9, p. 232). `constructibleField` is the smallest subfield of `ℂ` that contains a square
  root of each of its elements.
- **Factorization patterns.** For `f ∈ ℤ[X]` and a prime `p`, `Polynomial.factorDegrees f p` is
  the multiset of degrees of the monic irreducible factors of `f mod p`, with multiplicity, and
  `Equiv.Perm.fullCycleType` is the cycle type of a permutation with fixed points counted as
  cycles of length `1`.
- **Characteristic.** Each statement carries the characteristic hypothesis its route needs and no
  more: Cardano needs a primitive cube root of unity (so `3 ≠ 0`), Ferrari's factorization a nonzero
  `w` with `w² = 2u` (so `2 ≠ 0`); the irreducibility of the general polynomial, its Galois group
  `Sₙ` and the Abel–Ruffini theorem hold over every field, since neither Mathlib's direction of
  Galois's theorem nor the fixed field of `Sₙ` of 5.2 has a characteristic hypothesis.

## Layer 1: splitting fields

### 1.1 Extension of isomorphisms

*Needs:* Mathlib `Polynomial.IsSplittingField.lift`, `Polynomial.IsSplittingField.algEquiv`,
`Polynomial.Splits`.

- **Extension of homomorphisms** (`IsSplittingField.exists_ringHom_extend`): if `L` is a
  splitting field of `f` over `K`, `σ : K →+* K'` and `σ(f)` splits over a `K'`-algebra `M` that
  is a field, then there is `τ : L →+* M` with `τ ∘ algebraMap K L = algebraMap K' M ∘ σ`
  (Stewart, Lemma 9.5, p. 131). It is proved in `Suggested.lean` from
  `Polynomial.IsSplittingField.lift` and is API, not a target.
- **Extension of isomorphisms** (`IsSplittingField.exists_ringEquiv_extend`): if `σ : K ≃+* K'`,
  `L` is a splitting field of `f` over `K` and `L'` one of `σ(f)` over `K'`, then `σ` extends to
  an isomorphism `τ : L ≃+* L'` (Stewart, Theorem 9.6, p. 131; for `σ` the identity, Lang,
  Chapter V, Theorem 3.1, p. 236; open account: Conrad, *Splitting fields*, Theorem 3.1, p. 3).
  The case `σ = id` is Mathlib's uniqueness of splitting fields
  over `K` (`Polynomial.IsSplittingField.algEquiv`). It is proved in `Suggested.lean` from that
  uniqueness and is API, not a target.

*Proof route.* View `K'` and `M` as `K`-algebras through `σ`. Then `M` is a `K`-algebra over which
`f` splits, so `Polynomial.IsSplittingField.lift` gives a `K`-algebra map `L → M`, which is the
required `τ`. For the isomorphism view `L'` as a `K`-algebra through `σ`: since `σ` is onto, the
image of `K` in `L'` is that of `K'`, so `L'` is generated over `K` by the roots of `f` and is a
splitting field of `f` over `K`; `τ` is the composite of the two isomorphisms of
`Polynomial.IsSplittingField.algEquiv` with Mathlib's model splitting field.

**Checks.**
- `K = K' = ℚ`, `σ = id`, `f = X² − 2`: the extensions of `id` to `ℚ(√2)` are the two
  automorphisms, so `τ` exists but is not unique.
- `K = ℚ(√2)`, `σ` the conjugation `√2 ↦ −√2`, `f = X² − √2`: `σ(f) = X² + √2`, and `τ` maps a
  root `2^{1/4}` of `f` to a root `±i 2^{1/4}` of `σ(f)`; the splitting fields are `ℚ(2^{1/4})`
  and `ℚ(i 2^{1/4})`, distinct subfields of `ℂ` of degree `2` over `ℚ(√2)`, neither containing
  `i`, and `τ` is an isomorphism between them that is not the identity on `ℚ(√2)`.
- `f = 0` or `f` constant: `L = K`, `L' = K'` and `τ = σ`.
- Negative control: if `L'` is only an extension of `K'` in which `σ(f)` splits but which is not
  generated by its roots (say `L' = ℂ` for `f = X² + 1` over `ℚ`), the homomorphism exists but is
  not onto; generation is what makes `τ` an isomorphism.

### 1.2 The degree divides `n!`

*Needs:* Mathlib `Polynomial.IsSplittingField`,
`IntermediateField.adjoin_rootSet_isSplittingField`; Tau Ceti
`Polynomial.natCard_gal_dvd_factorial_natDegree` (for the comparison).

- **Splitting fields of cofactors** (`IsSplittingField.of_map_eq_mul`): if `L` is a splitting
  field of `f ≠ 0` over `K`, `E` is an intermediate field and `f = r q` over `E` with every root of
  `r` in `L` lying in `E`, then `L` is a splitting field of `q` over `E`. It is proved in
  `Suggested.lean` and is API, not a target.
- **Degree bound** (`IsSplittingField.finrank_dvd_factorial_natDegree`): for every `f ∈ K[X]` of
  degree `n`, `[L : K]` divides `n!` (Lang, Chapter V, Exercise 8, p. 253; Milne, Proposition
  2.7, p. 29, has the weaker bound `[L : K] ≤ n!`). No separability is assumed; for separable `f`
  this is Tau Ceti's `Polynomial.natCard_gal_dvd_factorial_natDegree`, since then
  `[L : K] = |Gal(f/K)|`.

*Proof route.* Strong induction on `n`, over all fields at once. If `n ≤ 1`, `L = K`. If `f` has
an irreducible factor `g` of degree `k`, `1 ≤ k ≤ n`, adjoin a root `α` of `g` in `L`:
`[K(α) : K] = k`, and `L` is a splitting field over `K(α)` of `f/(X − α)` by the cofactor
statement, so `[L : K(α)]` divides `(n − 1)!`; if `k = n` this gives `n · (n − 1)! = n!`. If
`k < n`, let `E ⊆ L` be the subfield generated by the roots of `g`, a splitting field of `g`
(`IntermediateField.adjoin_rootSet_isSplittingField`); `[E : K]` divides `k!`, `L` is a splitting
field over `E` of the cofactor of degree `n − k`, and `k! (n − k)!` divides `n!`.

**Checks.**
- `X³ − 2` over `ℚ`: `[L : ℚ] = 6 = 3!`.
- Over `𝔽₂(s, t)`, `f = (X² − s)(X² − t)` is inseparable, its splitting field `𝔽₂(√s, √t)` has
  degree `4`, and `4` divides `4! = 24`; Tau Ceti's statement bounds the group, of order `1`
  here, not the degree.
- `X^p − t` over `𝔽_p(t)`: the splitting field has degree `p`, which divides `p!`, while the Galois
  group is trivial; the degree, not the group order, is what the theorem bounds.
- Negative control: `[L : K] ≤ n` is false (`X³ − 2` over `ℚ` gives `6 > 3`); divisibility of
  `n!` is the right bound.

### Dependencies

Mathlib splitting fields. 1.1 has no target; the target of 1.2 is the degree bound, and its
route uses the cofactor statement.

## Layer 2: Lagrange resolvents and cyclic extensions

### 2.1 Resolvents

*Needs:* Mathlib `IsPrimitiveRoot.card_nthRootsFinset`, `IsGalois`, `Polynomial.nthRootsFinset`.

**Definition** (`lagrangeResolvent`): for `σ : E ≃ₐ[F] E`, `n : ℕ` and `η : F`, the `F`-linear map
`y ↦ (η, y) = ∑_{k<n} ηᵏ σᵏ(y)` (Escofier, §10.6.1, p. 183), with the defining formula
`lagrangeResolvent_apply`, proved in `Suggested.lean`.

- **Eigenvector** (`lagrangeResolvent_apply_mul`): if `σⁿ = 1` and `ηⁿ = 1`, then
  `η σ((η, y)) = (η, y)`, that is `σ((η, y)) = η⁻¹ (η, y)` (Escofier, §10.6.2, property 1,
  p. 183), for every automorphism `σ` of an extension `E/F`, Galois or not. It is proved in
  `Suggested.lean` by shifting the sum and is API, not a target.
- **Values in the base field** (`lagrangeResolvent_mem_range`): if `E/F` is finite Galois, `σ`
  generates `Gal(E/F)`, `orderOf σ = n` and `ηⁿ = 1`, then `(η, y)ⁿ` and `(η, y)(η⁻¹, y)` lie in
  `F` (Escofier, §10.6.2, properties 3 and 4, p. 183). It is proved in `Suggested.lean` from the
  eigenvector identity and is API, not a target.
- **Inversion** (`sum_inv_pow_mul_lagrangeResolvent`): if `ζ ∈ F` is a primitive `n`-th root of
  unity and `r < n`, then `∑_{η ∈ μₙ} η⁻ʳ (η, y) = n σʳ(y)` for every `σ`, the sum over the `n`-th
  roots of unity in `F` (Escofier, §10.6.2, property 5, p. 183). The case `r = 0` recovers `y`
  as `(1/n) ∑_η (η, y)` when `n ≠ 0` in `F`.

*Remarks.* Two statements about the Galois case are [ClassicalArithmeticCompletion] 7.71 and are
not targets here. Let `E/F` be finite Galois and let `σ` generate `Gal(E/F)`, of order `n`, with
`ηⁿ = 1`. Then `(η, y)` is the resolvent `⟨y | χ⟩ = ∑_τ χ(τ⁻¹) τ(y)` of 7.71 for the character
`χ(σᵏ) = η⁻ᵏ`. The eigenvector identity is the equivariance `⟨σ(y) | χ⟩ = χ(σ) ⟨y | χ⟩` of 7.71,
because `σ((η, y)) = (η, σ(y))`. Escofier's property 2, `(1, y) ∈ F`, is the statement of 7.71
that the resolvent at the trivial character is the trace: `(1, y) = ∑_τ τ(y)` is the trace of `y`
from `E` to `F`.

*Proof route.* The eigenvector identity is the shift `η σ(ηᵏ σᵏ(y)) = ηᵏ⁺¹ σᵏ⁺¹(y)` summed over
`k < n`, with `ηⁿ σⁿ = 1` closing the cycle. Every element fixed by `σ` is fixed by `Gal(E/F)`,
hence lies in `F` (`IsGalois`); `(η, y)ⁿ` and `(η, y)(η⁻¹, y)` are fixed by the eigenvector
identity. For the inversion exchange the sums: `∑_η η^{k−r} = n` if `k = r` and `0`
otherwise, because `μₙ` consists of the `n` distinct powers of `ζ`
(`IsPrimitiveRoot.card_nthRootsFinset`) and `∑_{j<n} ζ^{jm} = 0` for `n ∤ m`.

**Checks.** In `E = ℚ(i)(β)`, `β⁴ = 2`, over `F = ℚ(i)` with `σ(β) = iβ`:
- `(−i, β) = 4β` and `(i, β³) = 4β³`, while `(i, β) = 0`.
- For `y = 3 − β + (2 + i)β² + (5/7)β³` and every `η ∈ {1, i, −1, −i}`, `η σ((η, y)) = (η, y)`,
  `(η, y)⁴ ∈ F` and `(η, y)(η⁻¹, y) ∈ F`.
- For the same `y` and `r = 0, 1, 2, 3`, `∑_η η⁻ʳ (η, y) = 4σʳ(y)`.
- For the same `y`, `(1, y) = 12`, the trace of `y` from `E` to `F` (the powers `β`, `β²`, `β³`
  have trace `0`), as the second remark says.
- Negative control: `(i, 1) = 1 + i − 1 − i = 0`, so not every element has a nonzero resolvent at
  a given `η ≠ 1`; 2.2 has to choose `y`.

### 2.2 Cyclic extensions are generated by resolvents

*Needs:* 2.1; Mathlib `linearIndependent_toLinearMap`, `isCyclic_tfae`, `IsGalois`.

- **A nonzero resolvent exists** (`exists_lagrangeResolvent_ne_zero`): if `σ` has finite order
  `n > 0`, then for every `η ∈ F` some `y` has `(η, y) ≠ 0`. It is proved in `Suggested.lean`
  from Dedekind's independence and is API, not a target.
- **The resolvent generates** (`adjoin_lagrangeResolvent_eq_top`): if `E/F` is finite Galois, `σ`
  generates `Gal(E/F)`, `ζ ∈ F` is a primitive root of unity of order `n = orderOf σ` and
  `r = (ζ, y) ≠ 0`, then `E = F(r)` and `rⁿ ∈ F` (Escofier, §10.5, p. 182; Lang, Chapter VI,
  Theorem 6.2 (i), p. 289). The route differs from both sources, which obtain a generator from
  Hilbert's Theorem 90; Escofier's commentary in §10.6.1, p. 183, identifies that generator
  with a Lagrange resolvent. The route here is that of Milne, Proposition 5.27, p. 74, whose
  generator is the resolvent `∑ ζⁱ σⁱ(γ) ≠ 0` given by Dedekind's independence.

*Proof route.* The automorphisms `σᵏ`, `k < n`, are distinct, so by Dedekind's independence
(`linearIndependent_toLinearMap`) the combination `∑ ηᵏ σᵏ` is not the zero map. For the
generator, `σᵏ(r) = ζ⁻ᵏ r` by 2.1, and these `n` conjugates are distinct, so
`[F(r) : F] ≥ n = [E : F]`; `rⁿ ∈ F` is 2.1. This is the explicit form of the characterization of
cyclic extensions in Mathlib's `isCyclic_tfae`, which this layer does not restate.

**Checks.**
- For `E = ℚ(i)(β)` above, `r = (−i, β) = 4β` generates `E` and `r⁴ = 512 ∈ F`.
- The cyclic cubic field of `X³ − 3X + 1` over `ℚ(ω)`: with `σ(α) = α² − 2`, the resolvent
  `(ω, α)` is nonzero and its cube lies in `ℚ(ω)`; this is the computation of Escofier, §10.7,
  carried out for a cubic with group `A₃`.
- Negative control: without roots of unity in `F` the conclusion fails: `ℚ(2^{1/3})/ℚ` is
  generated by a cube root but is not Galois (`X³ − 2` has a single root in it), and the cyclic
  cubic field of `X³ − 3X + 1` over `ℚ` contains no `x ∉ ℚ` with `x³ ∈ ℚ`.

### Dependencies

Mathlib Galois theory and roots of unity; 2.2 uses 2.1. The targets are the inversion formula
of 2.1 and the generation statement of 2.2.

## Layer 3: the Kummer correspondence

Throughout, `Ω` is an algebraic closure of `F`, `n ≥ 1`, and `F` contains a primitive `n`-th root
of unity (`HasEnoughRootsOfUnity F n`), which forces `n ≠ 0` in `F`.

### 3.1 Abelian extensions of exponent dividing `n`

*Needs:* 2.2; Mathlib `IsAbelianGalois`, `HasEnoughRootsOfUnity`,
`CommGroup.equiv_prod_multiplicative_zmod_of_finite`, the Galois correspondence.

- **Generation by `n`-th roots** (`adjoin_pow_eq_algebraMap_eq_top`): a finite abelian extension
  `M/F` whose Galois group has exponent dividing `n` is generated by the elements `x ∈ M` with
  `xⁿ ∈ F` (Lang, Chapter VI, proof of Theorem 8.2, p. 295; open account: Milne, proof of
  Theorem 5.30, p. 76).

*Proof route.* Lang's route: a finite abelian group is a product of cyclic groups
(`CommGroup.equiv_prod_multiplicative_zmod_of_finite`), so `M` is the
compositum of the fixed fields of the complements of the cyclic factors, each cyclic over `F` of
degree dividing `n`; by 2.2 (with the `d`-th roots of unity, `d ∣ n`) each is `F(x)` with
`xᵈ ∈ F`, hence `xⁿ ∈ F`.

**Checks.**
- `ℚ(√2, √3)/ℚ`, `n = 2`: the group is `V₄` of exponent `2`, and `√2, √3, √6` have squares in `ℚ`.
- `ℚ(i, 2^{1/4})/ℚ(i)`, `n = 4`: cyclic of order `4`, generated by `2^{1/4}`.
- Negative control: `ℚ(ζ₅)/ℚ` is cyclic of order `4`, but `ℚ` lacks `i`. The elements
  `x ∈ ℚ(ζ₅)` with `x⁴ ∈ ℚ` generate only `ℚ(√5)`: if `x⁴ = a`, then `x² = ±√a` lies in a field
  with the single quadratic subfield `ℚ(√5)`, and `ℚ(x)` would be `ℚ(a^{1/4})`, not Galois over
  `ℚ` unless it is at most quadratic. The roots of unity in `F` are needed.

### 3.2 The correspondence

*Needs:* 3.1; Tau Ceti `TauCeti.kummerField`, `TauCeti.kummerField_mono`,
`TauCeti.kummerField_le_iff`, `TauCeti.finrank_kummerField`, `TauCeti.kummerField_inf_comap_eq`,
`TauCeti.finrank_eq_relIndex_inf_comap`, `TauCeti.isAbelianGalois_kummerField`,
`TauCeti.exponent_algEquiv_kummerField_dvd`; Mathlib `IsAlgClosed.exists_pow_nat_eq`.

For a subgroup `Δ` of `F^×` with `Δ/(Δ ∩ F^{×n})` finite, Tau Ceti has the correspondence inside
the finite Kummer field `F(Δ^{1/n})`: every intermediate field `L` of `F(Δ^{1/n})/F` is
`F((Δ ∩ L^{×n})^{1/n})` (`TauCeti.kummerField_inf_comap_eq`), of degree
`[Δ ∩ L^{×n} : Δ ∩ F^{×n}]` (`TauCeti.finrank_eq_relIndex_inf_comap`). That is the image
statement below for the subfields of a finite Kummer field, and it is not restated. The content
of the two statements below is the passage to every abelian extension of exponent dividing `n`,
not assumed to lie in a Kummer field (through 3.1), and to subgroups `B` of infinite index over
`F^{×n}`; the route for inclusions uses the Tau Ceti degree formulas.

- **Inclusions** (`kummerField_le_kummerField_iff`): for subgroups `B, B'` of `F^×` with
  `F^{×n} ⊆ B'`, `F(B^{1/n}) ⊆ F(B'^{1/n})` exactly when `B ⊆ B'` (Lang, Chapter VI, Theorem 8.2,
  p. 295, for `B` and `B'` both containing `F^{×n}`; the route uses no hypothesis on `B`). In
  particular `B ↦ F(B^{1/n})` is injective on the subgroups containing `F^{×n}`.
- **Image** (`exists_eq_kummerField_iff`): an intermediate field `L` of `Ω/F`, finite or not, is
  `F(B^{1/n})` for some `F^{×n} ⊆ B ⊆ F^×` exactly when `L/F` is abelian (`IsAbelianGalois F L`)
  and its Galois group has exponent dividing `n` (Lang, Chapter VI, Theorem 8.2, p. 295).
- Open account of both: Milne, Theorem 5.30, pp. 75–76, the correspondence between finite
  abelian extensions of exponent dividing `n` and the `B` of finite index over `F^{×n}`, with
  `[F(B^{1/n}) : F] = [B : F^{×n}]`; the statements here also cover infinite index.

*Proof route.* Every element of `F^×` has an `n`-th root in `Ω` (`IsAlgClosed.exists_pow_nat_eq`),
which is the root hypothesis of the Tau Ceti theorems. For inclusions, `B ⊆ B'` gives the
inclusion of the fields by `TauCeti.kummerField_mono`. Conversely let `b ∈ B` and `βⁿ = b`;
`β` lies in `L = F(B₂^{1/n})` for a subgroup `F^{×n} ⊆ B₂ ⊆ B'` with `B₂/F^{×n}` finite. Put
`Δ = ⟨B₂, b⟩`. Then `L ⊆ F(Δ^{1/n})` and every element of `Δ` is an `n`-th power in `L`, so
`[L : F] = [Δ : F^{×n}]` by `TauCeti.finrank_eq_relIndex_inf_comap`, while
`[L : F] = [B₂ : F^{×n}]` by `TauCeti.finrank_kummerField`; hence `Δ = B₂` and `b ∈ B'`. For the
image, `F(B^{1/n})` is abelian of exponent dividing `n` by Tau Ceti
(`TauCeti.isAbelianGalois_kummerField`, `TauCeti.exponent_algEquiv_kummerField_dvd`). Conversely,
given `L`, take `B` the elements of `F^×` with an `n`-th root in `L`; all their `n`-th roots
lie in `L`, since `F` contains a primitive `n`-th root of unity, so `F(B^{1/n}) ⊆ L` by
`TauCeti.kummerField_le_iff`. Every element of `L` lies in a finite Galois subextension `M`, which
is abelian of exponent dividing `n` and so, by 3.1, is generated by elements `x` with `xⁿ ∈ F`;
then `xⁿ ∈ B`, so `x ∈ F(B^{1/n})` and `M ⊆ F(B^{1/n})`.

**Checks.**
- `F = ℚ`, `n = 2`: `B = ⟨2, 3⟩ ℚ^{×2}` gives `ℚ(√2, √3)` of degree `4 = [B : ℚ^{×2}]`, and
  `B = ⟨−1, 2⟩ ℚ^{×2}` gives `ℚ(i, √2)`, also of degree `4`.
- `B = ⟨2, 8⟩ ℚ^{×2} = ⟨2⟩ ℚ^{×2}` gives `ℚ(√2)` of degree `2`: the correspondence sees the
  subgroup, not its generators.
- The whole group `B = F^×` corresponds to the maximal abelian extension of exponent dividing `n`.
- Negative control: without the hypothesis `F^{×n} ⊆ B'` the inclusion is not reflected:
  `⟨2⟩` and `⟨2, 9⟩` (as subgroups of `ℚ^×`) give the same field `ℚ(√2)` for `n = 2`, since
  `√9 ∈ ℚ`, so `B = ⟨2, 9⟩` and `B' = ⟨2⟩` have `F(B^{1/2}) ⊆ F(B'^{1/2})` but `B ⊄ B'`.

### 3.3 The Galois group and the Kummer pairing

*Needs:* 3.2; Tau Ceti `AlgEquiv.apply_div_self_eq_of_pow_eq`, `TauCeti.finrank_kummerField`;
Mathlib `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`.

- **Galois group** (`exists_algEquiv_kummerField_mulEquiv`): if `F^{×n} ⊆ B` and `F^{×n}` has finite
  index in `B` (`Subgroup.IsFiniteRelIndex`, the hypothesis of `TauCeti.finrank_kummerField`), there
  is an isomorphism `e : Gal(F(B^{1/n})/F) ≃* Hom(B/F^{×n}, μₙ)` with `τ(β) = e(τ)(b) · β` for every
  `τ`, every `b ∈ B` and every `β` with `βⁿ = b` (Lang, Chapter VI, Theorem 8.1, pp. 294–295;
  open account: Milne, the isomorphism in the proof of Theorem 5.30, p. 76, and the pairing of
  Remark 5.32, p. 76). Hence
  `[F(B^{1/n}) : F] = |B/F^{×n}|`, which is Tau Ceti's `TauCeti.finrank_kummerField`.

*Proof route.* The pairing `⟨τ, b⟩ = τ(β)/β` does not depend on the choice of `β` and is bilinear
(`AlgEquiv.apply_div_self_eq_of_pow_eq`). Its left kernel is trivial because the `β`
generate `F(B^{1/n})`, so `τ ↦ ⟨τ, ·⟩` is injective; both sides have `[B : F^{×n}]` elements, the
group by Tau Ceti's degree formula and `Hom(B/F^{×n}, μₙ)` by Mathlib's count of the characters of
a finite abelian group with enough roots of unity
(`CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`; a homomorphism from a group of exponent
dividing `n` to `F^×` has values in `μₙ`), so it is bijective. Lang states the isomorphism of
`B/F^{×n}` with the dual of the Galois group; the two forms are equivalent by the duality of
finite abelian groups.

**Checks.**
- `F = ℚ`, `n = 2`, `B = ⟨2, 3⟩ ℚ^{×2}`: `Hom(B/ℚ^{×2}, {±1})` has four elements, matching
  `Gal(ℚ(√2, √3)/ℚ) ≅ V₄`; the automorphism `√2 ↦ −√2`, `√3 ↦ √3` is the character with values
  `−1` at `2` and `1` at `3`.
- `F = ℚ(ω)`, `n = 3`, `B = ⟨2⟩ F^{×3}`: the group is cyclic of order `3` and
  `τ(2^{1/3}) = ω 2^{1/3}` for a generator.
- Negative control: over `ℚ`, which lacks `ω`, and `B = ⟨2⟩ ℚ^{×3}`, the field generated by all
  cube roots of the elements of `B` is `ℚ(2^{1/3}, ω)`, of degree `6` with the nonabelian group
  `S₃`, while `[B : ℚ^{×3}] = 3` and `Hom(B/ℚ^{×3}, μ₃(ℚ))` is trivial; without the roots of unity
  neither the degree nor the group matches.

### Dependencies

Layer 2 (for 3.1); Tau Ceti Kummer fields; 3.2 uses 3.1, 3.3 uses 3.2.

## Layer 4: cubic and quartic equations

### 4.1 Cardano's formula

*Needs:* Mathlib `IsPrimitiveRoot`, `IsAlgClosed`, `Polynomial.discr`; Tau Ceti
`Polynomial.isSplittingField_comp_X_add_C_iff`; [Galois groups of polynomials] Layers 3 and 6
(for the classification named below).

The substitution `X ↦ X − a/3` turns `X³ + aX² + bX + c` into `X³ + pX + q` with the same
splitting field (Tau Ceti `Polynomial.isSplittingField_comp_X_add_C_iff`), and the discriminant of
`X³ + pX + q` is `−4p³ − 27q²` (Mathlib `Polynomial.discr`). The Galois group of a cubic is
classified in [Galois groups of polynomials] Layers 3 (the discriminant test) and 6 (the labels).
The three statements below are proved in `Suggested.lean`; they are API, not targets.

- **Cardano's formula** (`cardano`): over a field, if `ω` is a primitive cube root of unity,
  `u³ + v³ = −q` and `uv = −p/3`, then
  `X³ + pX + q = (X − (u + v))(X − (ωu + ω²v))(X − (ω²u + ωv))` (Stewart, §1.4, (1.3)–(1.8),
  pp. 25–26, and the three roots, p. 27; Stewart's `u`, `v` are the cubes of the `u`, `v` here,
  so that his (1.7) reads `uv = −p³/27`).
- **Existence** (`exists_cardano`): over an algebraically closed field with `3 ≠ 0`, every `p, q`
  admit such `u, v`: `u³` is a root of `t² + qt − p³/27` (Stewart, §1.4, (1.6)–(1.7), pp. 25–26,
  with the same change of notation). The hypothesis `3 ≠ 0` keeps `−p/3` a quotient: if `3 = 0`,
  Lean's `−p/3` is `0`, and `u = 0`, `v³ = −q` would satisfy both equations without giving the
  roots of the cubic.
- **Resolvent form** (`exists_cardano_of_roots`): if `X³ + pX + q = (X − α₀)(X − α₁)(X − α₂)` and
  `3u = α₀ + ωα₁ + ω²α₂`, `3v = α₀ + ω²α₁ + ωα₂`, then `u³ + v³ = −q`, `uv = −p/3`,
  `α₀ = u + v`, `α₁ = ω²u + ωv` and `α₂ = ωu + ω²v` (Escofier, §10.7, pp. 184–186).

*Proof route.* Expand the product: the coefficient of `X²` is `(1 + ω + ω²)(u + v) = 0`, that of
`X` is `−3uv` and the constant is `−(u³ + v³)`, using `ω³ = 1` and `1 + ω + ω²= 0`. A primitive
cube root of unity forces `3 ≠ 0`, so `/3` is honest. For existence pick a root `t` of the
quadratic and `u` with `u³ = t`; if `u ≠ 0` put `v = −p/(3u)`, else `p = 0` and `v` is a cube root
of `−q`. The resolvent form is Vieta's formulas (`α₀ + α₁ + α₂ = 0`) and the same expansion.

*Remarks.* When the cyclic permutation `α₀ ↦ α₁ ↦ α₂` of the roots is induced by an automorphism
`σ` of the splitting field, `3u` and `3v` are the Lagrange resolvents `(ω, α₀)` and `(ω², α₀)`
of 2.1; the statement itself needs no automorphism. The Mathlib Archive has Cardano's formula
in the form of an equivalence for the roots (`Theorems100.cubic_eq_zero_iff`, under
`Invertible 2` and `Invertible 3`, in `Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`);
the Archive is not part of Mathlib and cannot be imported. The statements here are
factorizations, hold in characteristic `2`, and include `p = 0`.

**Checks.**
- The symbolic identities, including the resolvent form, reduce to `0` modulo `ω² + ω + 1`.
- `X³ − 3X + 1` (discriminant `81`) and `X³ − X + 1` (discriminant `−23`) over `ℚ`: irreducible by
  the rational root test, with groups `A₃` and `S₃` by [Galois groups of polynomials] Layers 3
  and 6.
- `p = 0`: `u = 0`, `v³ = −q`, and the roots are the three cube roots of `−q`.
- Negative control: in the resolvent form, `α₁ = ωu + ω²v` is false (the difference reduces to
  `α₀ + 2α₁` modulo `ω² + ω + 1`); the powers of `ω` must be paired as stated.
- Over `𝔽₄`, which contains a primitive cube root of unity `ω`, the formula holds: Cardano needs
  only `3 ≠ 0`.

### 4.2 Ferrari's method

*Needs:* Tau Ceti `TauCeti.quartic_comp_X_sub_C`, `TauCeti.resolventCubic`,
`TauCeti.quarticD4Spec_specialize_depressed`.

Substituting `X − a/4` removes the cubic term of a quartic (Tau Ceti
`TauCeti.quartic_comp_X_sub_C`).
Let `X⁴ + bX² + cX + d = ∏ⱼ (X − αⱼ)` over a commutative ring. Comparing coefficients gives
Vieta's formulas `∑ αⱼ = 0`, `b = ∑_{j<k} αⱼαₖ`, `c = −∑_{j<k<l} αⱼαₖαₗ` and `d = ∏ αⱼ`
(`vieta_of_X_pow_four_add`), which the statements below use. All statements of 4.2 are proved in
`Suggested.lean`; they are API, not targets.

- **Ferrari's cubic** (`ferrari_prod_X_sub_C_sq`): for each `i`, the squares `(αᵢ + αⱼ)²`,
  `j ≠ i`, are the roots of `X³ + 2bX² + (b² − 4d)X − c²` (Escofier, §10.8, pp. 186–188, whose
  resolvent cubic `y³ − 2py² + (p² − 4r)y + q²`, p. 188, has the roots `−(αᵢ + αⱼ)²`).
- **Product** (`ferrari_prod`): `∏_{j ≠ i} (αᵢ + αⱼ) = −c`.
- **Sum** (`ferrari_sum`): `∑_{j ≠ i} (αᵢ + αⱼ) = 2αᵢ`. Over a field with `2 ≠ 0` this gives
  `αᵢ = ½ ∑_{j ≠ i} (αᵢ + αⱼ)`: the roots of a quartic are half-sums of square roots of the roots
  of a cubic, with signs fixed by the product.
- **Factorization** (`ferrari_factorization`): over a field, if
  `8u³ + 8pu² + (2p² − 8r)u − q² = 0`, `w² = 2u` and `w ≠ 0`, then `X⁴ + pX² + qX + r` is the
  product of `X² − wX + (p/2 + u + q/(2w))` and `X² + wX + (p/2 + u − q/(2w))` (Stewart, §1.4,
  (1.11)–(1.12), pp. 28–29). The hypotheses force `2 ≠ 0`, since `w² = 2u` and `w ≠ 0`. The
  cubic is Stewart's (1.12) with the coefficient `2p² − 8r` that his derivation gives; the
  printed (1.12) has `2p − 8r`.

*Proof route.* Ferrari's cubic, like the product and the sum, is a polynomial identity in the
roots after eliminating one root through `∑ αⱼ = 0` with Vieta's formulas
(`vieta_of_X_pow_four_add`); for instance
`(α₀ + α₁)² = −(α₀ + α₁)(α₂ + α₃) = θ − b` with `θ = α₀α₁ + α₂α₃` a root of the resolvent cubic.
For the factorization the product is `(X² + p/2 + u)² − (wX − q/(2w))²`, whose constant term is
`(p/2 + u)² − q²/(8u)`, equal to `r` exactly by the cubic equation.

*Remark.* The Mathlib Archive has Ferrari's method in the form of an equivalence for the roots
(`Theorems100.quartic_eq_zero_iff`, under `Invertible 2`, in
`Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`), through the resolvent cubic
`u³ − pu² − 4ru + 4pr − q²`, which is the form of `TauCeti.resolventCubic`; the Archive cannot
be imported. The statements here are identities between polynomials: Ferrari's cubic through
the roots over every commutative ring, and Stewart's factorization.

**Checks.**
- The identities hold symbolically for `i = 0, 1, 2, 3`.
- Ferrari's cubic is Tau Ceti's resolvent cubic `X³ − bX² − 4dX + 4bd − c²`
  (`TauCeti.resolventCubic`) shifted by `X ↦ X + b`.
- `X⁴ − 10X² + 1` (roots `±√2 ± √3`): Ferrari's cubic is `X³ − 20X² + 96X = X(X − 8)(X − 12)`;
  for `α₀ = √2 + √3` the squares `(α₀ + αⱼ)²` are `(2√2)² = 8`, `(2√3)² = 12` and `0`. The
  Galois group is `V₄` by [Galois groups of polynomials] Layer 4 (the resolvent cubic splits over
  `ℚ`).
- Negative control: with `w = 0` the factorization fails: `u = 0`, the cubic equation forces
  `q = 0`, and `(X² + p/2)²` equals `X⁴ + pX² + r` only if `r = p²/4`.

### Dependencies

Tau Ceti depression and resolvent cubic, named for the reductions; no other layer. The reading
of the resolvent form of 4.1 through 2.1 is a remark. The layer has no target: its statements
are proved in `Suggested.lean`.

## Layer 5: the general polynomial and the theorem of Abel and Ruffini

### 5.1 Elementary symmetric polynomials

*Needs:* Tau Ceti `MvPolynomial.algebraicIndependent_esymm`.

Over every commutative ring `R`, `s₁, …, sₙ ∈ R[t₁, …, tₙ]` are algebraically independent
(Stewart, Lemma 18.13, p. 210, over a field; Milne, footnote 6, p. 81, over a field). This is
Tau Ceti's `MvPolynomial.algebraicIndependent_esymm`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, for `n` elementary
symmetric polynomials in at least `n` variables), proved there from Mathlib's
`MvPolynomial.esymmAlgHom_injective` (the fundamental theorem of symmetric polynomials) through
`algebraicIndependent_iff_injective_aeval`; it is consumed, not a target. Over a field `F` it
says that `aⱼ ↦ (−1)ʲ sⱼ` extends to an `F`-isomorphism `F(a₁, …, aₙ) ≅ F(s₁, …, sₙ)`, which
carries the general polynomial of 5.3 to `∏ᵢ (X − tᵢ)`.
5.3 uses it, with the degree `n!` of 5.2, for the Galois group of the general polynomial.

**Checks.**
- `n = 0`: the empty family is independent.
- `n = 2`: `s₁ = t₁ + t₂`, `s₂ = t₁t₂`, and `t₁, t₂` are roots of `X² − s₁X + s₂`, so
  `R[s₁, s₂] → R[t₁, t₂]` is injective with image the symmetric polynomials.
- Negative control: the power sums `p₁, p₂` over `𝔽₂` are not independent, since `p₂ = p₁²`; the
  statement is about the elementary symmetric polynomials.

### 5.2 The symmetric group acting on rational functions

*Needs:* Mathlib `IsFractionRing.fieldEquivOfAlgEquivHom`, `IsGaloisGroup.to_isFractionRing`,
`MvPolynomial.esymmAlgHom_surjective`, `FixedPoints.finrank_eq_card`,
`IsGalois.of_fixed_field`; the Tau Ceti declarations named below (the same theorem for
symmetric algebras; they belong to the material of [Reflection invariant theory] 2.4 and of the
Examples of its Layer 2); 1.2 for the alternative route only.

**Definitions.** `MvPolynomial.permAlgEquivHom F n : Sₙ →* Aut_F F(t₁, …, tₙ)` renames the
variables; `MvPolynomial.symmetricSubfield F n` is `F(s₁, …, sₙ)`. On a polynomial the action
is the renaming of its variables, which holds by unfolding the definition. The API
`MvPolynomial.permAlgEquivHom_injective` (the action is faithful) is proved in `Suggested.lean`.

Tau Ceti has the content of this section for symmetric algebras. For a faithful representation
`ρ` of a finite group `G` on `M` with `Sym M` a domain, `Frac(Sym M)` is Galois over
`Frac(Sym(M)^G)` with group `G` and degree `|G|`
(`Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
`Representation.isGalois_fractionRing_symmetricAlgebraInvariants`,
`Representation.finrank_fractionRing_symmetricAlgebraInvariants`); for the permutation
representation of `Sₙ`, over every commutative ring, the coordinates carry the invariants onto
the symmetric polynomials, a polynomial algebra on `e₁, …, eₙ`
(`Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
`Representation.esymmSymmetricAlgebraInvariantsEquiv`). 5.2 owns the form of that theorem on
`FractionRing (MvPolynomial (Fin n) F)`, the field over which 5.3 states the general polynomial:
the action `MvPolynomial.permAlgEquivHom` and the fixed field as the intermediate field
`MvPolynomial.symmetricSubfield` generated by `s₁, …, sₙ`.

- **Fixed field** (`MvPolynomial.fixedField_range_permAlgEquivHom`): the fixed field of `Sₙ` is
  `F(s₁, …, sₙ)` (Lang, Chapter VI, §2, Example 4, p. 272; Escofier, §12.5.4, p. 211; open
  account: Milne, Theorem 5.38, p. 79). This is the target of 5.2.
- **Galois of degree `n!`** (`MvPolynomial.isGalois_symmetricSubfield`):
  `F(t₁, …, tₙ)/F(s₁, …, sₙ)` is Galois and `[F(t) : F(s)] = n!` (Stewart, Theorem 18.15,
  p. 210; Milne, Corollary 5.39, p. 80). It is derived in `Suggested.lean` from the fixed field
  and is not a separate target: the action is faithful, so Artin's theorem
  (`FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`) gives both conclusions over the fixed
  field.

*Proof route.* The route of the Tau Ceti theorem, on `F[t₁, …, tₙ]`. `Sₙ` acts on `F[t]` by
renaming, faithfully, and the invariants are the symmetric polynomials by definition, so `Sₙ` is
a Galois group of `F[t]` over the symmetric polynomials in the sense of Mathlib's `IsGaloisGroup`.
`IsGaloisGroup.to_isFractionRing` passes to the fraction fields: an element of `F(t)` fixed by
`Sₙ` is a quotient of two symmetric polynomials. The symmetric polynomials are the polynomials in
`s₁, …, sₙ` (`MvPolynomial.esymmAlgHom_surjective`), so the quotient lies in `F(s)`; the inclusion
`F(s) ⊆ F(t)^{Sₙ}` holds because the `sⱼ` are symmetric. What remains beyond the pinned theorems
is this bookkeeping: the action on `F(t)` induced from `F[t]` is `MvPolynomial.permAlgEquivHom`
(it renames the variables of a polynomial), and the fraction field of the symmetric
polynomials, embedded in `F(t)`, is the intermediate field `F(s)`. Alternatively, transport the
Tau Ceti theorems along the coordinate isomorphism of `Sym` with `F[t]`. A third route is
Escofier's count: `[F(t) : F(t)^{Sₙ}] = n!` by Artin's theorem, `F(t)` is a splitting field of
`∏(X − tᵢ)` over `F(s)`, so `[F(t) : F(s)]` divides `n!` by 1.2, and `F(s) ⊆ F(t)^{Sₙ}`.

**Checks.**
- `n = 0, 1`: `F(t) = F(s)` and the group is trivial.
- `n = 2`: `[F(t₁, t₂) : F(t₁ + t₂, t₁t₂)] = 2`, and the fixed field of the transposition is
  `F(s₁, s₂)` in every characteristic, including `2`.
- Negative control: the fixed field of `Aₙ` is larger than `F(s)` for `n ≥ 2` (it contains
  `∏_{i<j}(tᵢ − tⱼ)` when `2 ≠ 0`), so the fixed-field statement depends on taking all of `Sₙ`.

### 5.3 The general polynomial and Abel–Ruffini

*Needs:* 1.1 (the extension of isomorphisms), 5.1 and 5.2 (the Galois group `Sₙ`); Mathlib
`Polynomial.freeMonic`, `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`,
`Polynomial.Monic.irreducible_of_irreducible_map`, `Polynomial.irreducible_of_eisenstein_criterion`,
`Polynomial.Gal.card_of_separable`, `isSolvable_gal_of_irreducible`,
`Equiv.Perm.not_isSolvable`; Tau Ceti `Polynomial.HasFullSymmetricGaloisGroup`,
`Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`,
`Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`; for the Checks,
`Polynomial.isSolvable_gal_of_natDegree_le_four` and [Galois groups of polynomials, part III] 3.2
(Tau Ceti `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`).

**Definition** (`genericPolynomial F n`): `Xⁿ + a₁Xⁿ⁻¹ + ⋯ + aₙ` over `F(a₁, …, aₙ)`, the image
of Mathlib's `Polynomial.freeMonic F n` in the polynomial ring over the field of fractions.

- **Irreducibility** (`irreducible_genericPolynomial`): over every field `F` and for `n ≥ 1`, the
  general polynomial is irreducible. The sources do not state it; it follows from the Galois
  group `Sₙ` of the next item, which is transitive on the roots, and the route below is direct.
- **Galois group `Sₙ`** (`hasFullSymmetricGaloisGroup_genericPolynomial`): for every `n` and over
  every field `F`, the general polynomial has Galois group `Sₙ` (Lang, Chapter VI, §2, Example 4,
  p. 272; Stewart, Theorem 18.15, p. 210; Escofier, §12.5.4, p. 211, over `ℚ`; open account:
  Milne, Theorem 5.40, pp. 80–81, for `Xⁿ − t₁Xⁿ⁻¹ + ⋯ + (−1)ⁿtₙ`).
- **Abel–Ruffini** (`notMem_solvableByRad_of_mem_rootSet_genericPolynomial`): for `n ≥ 5`, no root
  of the general polynomial in an algebraic closure of `F(a₁, …, aₙ)` is expressible by radicals
  (Stewart, Theorem 18.16, p. 211, and Escofier, §12.5.4, p. 211, in characteristic `0`; Milne,
  p. 80, before Theorem 5.40, through his Theorem 5.34, p. 77; the statement here holds over
  every field). It is derived in `Suggested.lean` from the two items
  above and is not a separate target.

*Proof route.* The Galois group follows from 5.1, 5.2 and 1.1 by the criterion by the order `n!`. By
5.1 the isomorphism `aⱼ ↦ (−1)ʲ sⱼ` of `F(a₁, …, aₙ)` with `F(s₁, …, sₙ)` carries the general
polynomial to `∏ᵢ (X − tᵢ)`. The `tᵢ` are distinct, so this polynomial is separable, and so is the
general polynomial; `F(t₁, …, tₙ)` is generated over `F(s)` by the `tᵢ`, so it is a splitting field
of `∏ᵢ (X − tᵢ)` over `F(s)`, of degree `n!` by 5.2. By 1.1 the isomorphism extends to one of a
splitting field of the general polynomial with `F(t)`, so that splitting field has degree `n!` over
`F(a)`. For a separable polynomial this degree is the order of the Galois group
(`Polynomial.Gal.card_of_separable`), the general polynomial has degree `n`, and
`Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree` concludes. No case
is exceptional: the argument covers `n ≤ 1` and `(n, char F) = (2, 2)`. For `n ≥ 2` and
`(n, char F) ≠ (2, 2)` the same group is the first level of Odoni's theorem,
[Arithmetic dynamics] 5.59, read through its 5.42; the route here does not use it.

The route to irreducibility does not use the Galois group and is not taken from the sources,
which do not state irreducibility. The free monic polynomial is monic over the unique
factorization domain `F[a₁, …, aₙ]`, so by Gauss's lemma
(`Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`) it is enough that it is
irreducible there. Sending `a₁, …, aₙ₋₁` to `0` and `aₙ` to `t` is a ring homomorphism to `F[t]`
that maps it to `Xⁿ + t`, and a monic polynomial with an irreducible image is irreducible
(`Polynomial.Monic.irreducible_of_irreducible_map`); `Xⁿ + t` is irreducible by Eisenstein's
criterion at the prime ideal `(t)` (`Polynomial.irreducible_of_eisenstein_criterion`). For
Abel–Ruffini, a root in `solvableByRad` of the irreducible general polynomial would make its
Galois group solvable (Mathlib `isSolvable_gal_of_irreducible`, with no characteristic
hypothesis). The Galois group is isomorphic to the group of permutations of `n` points, by
`hasFullSymmetricGaloisGroup_genericPolynomial` and
`Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`, and for `n ≥ 5` that group is not
solvable (`Equiv.Perm.not_isSolvable`).

**Checks.**
- `n = 1`: `X + a₁` is irreducible. `n = 0`: the general polynomial is `1`, which is not
  irreducible; `n ≥ 1` is needed.
- `n = 2` and `2 ≠ 0` in `F`: the discriminant `a₁² − 4a₂` is not a square in `F(a₁, a₂)`, so the
  group is `S₂`.
- `n = 3` and `2 ≠ 0` in `F`: the discriminant `a₁²a₂² − 4a₂³ − 4a₁³a₃ + 18a₁a₂a₃ − 27a₃²` is not
  a square and the cubic is irreducible, so the group is `S₃`.
- `n = 2` in characteristic `2`: the discriminant `a₁²` is a square, and the group is still `S₂`:
  `X² + a₁X + a₂` is separable and irreducible. The discriminant test of the two Checks above
  needs `2 ≠ 0`; in characteristic `2` the discriminant of the general polynomial is a square for
  every `n`, since `∏_{i<j} (tᵢ − tⱼ) = ∏_{i<j} (tᵢ + tⱼ)` is symmetric.
- `n = 0, 1`: the general polynomial is `1` or `X + a₁`, separable with at most one root; its
  splitting field is `F(a)` itself, of degree `1 = 0! = 1!`, and the Galois group is trivial.
- `n ≤ 4` over a field `F` of characteristic `0`: the Galois group is solvable (Tau Ceti's
  `Polynomial.isSolvable_gal_of_natDegree_le_four`), so the roots are expressible by radicals by
  [Galois groups of polynomials, part III] 3.2 (Tau Ceti's
  `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`), and `n ≥ 5` cannot be weakened
  there.
- Negative control: specializing coefficients can shrink the group and destroy irreducibility
  (`X³ − 3X + 1` over `ℚ` has group `A₃`, and `X² − 1` is reducible); the statements are about
  independent indeterminates.

### 5.4 A family of quintics

*Needs:* Mathlib `Polynomial.Gal.galActionHom_bijective_of_prime_degree'`, Eisenstein's criterion;
Tau Ceti `Polynomial.HasFullSymmetricGaloisGroup`,
`Irreducible.notMem_solvableByRad_of_prime_degree` (for the remark on radicals).

- **Quintics with group `S₅`** (`hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C`): if a
  prime `p` divides `a` and `b` in `ℕ`, `p²` does not divide `b`, and `b < a`, then `X⁵ − aX + b`
  has Galois group `S₅` over `ℚ`. Its roots are not expressible by radicals, by the prime-degree
  form of [Galois groups of polynomials, part III] 3.2, which is Tau Ceti's
  `Irreducible.notMem_solvableByRad_of_prime_degree`. The sources state the criterion, that an
  irreducible polynomial of prime degree `p` over `ℚ` with exactly two nonreal roots has Galois
  group `S_p` (Stewart, Lemma 15.9, p. 176; Lang, Chapter VI, §2, Example 6, p. 273; open
  accounts: Milne, Proposition 4.16, p. 52; Conrad, *Galois groups as permutation groups*,
  Theorem 3.2, p. 4), and one
  quintic each: `X⁵ − 6X + 3` (Stewart, Theorem 15.10, p. 177) and `X⁵ − 4X + 2` (Lang, in the
  same example). The family with these hypotheses is that of the Mathlib Archive,
  `AbelRuffini.irreducible_Phi` and `AbelRuffini.gal_Phi`.

*Prior formalization.* The Mathlib Archive proves this statement with the same hypotheses, in
`Archive/Wiedijk100Theorems/AbelRuffini.lean`: `AbelRuffini.irreducible_Phi` (irreducibility)
and `AbelRuffini.gal_Phi` (the Galois group acts on the five complex roots as `S₅`), with
`AbelRuffini.not_solvable_by_rad` for the roots. The Archive is not part of Mathlib and cannot be
imported from Tau Ceti, so the statement is a target, with the conclusion
`Polynomial.HasFullSymmetricGaloisGroup`.

*Proof route.* The route of the Archive proof. Eisenstein at `p` gives irreducibility. The
polynomial is positive at `0`, at most `0` at `1` (as `b + 1 ≤ a`), and nonzero there by
irreducibility, so it has a real root in each of `(−∞, 0)`, `(0, 1)` and `(1, ∞)`; by Rolle it has
at most three real roots, since its derivative `5X⁴ − a` has two. Exactly two nonreal roots and
prime degree give `S₅` by `Polynomial.Gal.galActionHom_bijective_of_prime_degree'`.

**Checks.**
- `X⁵ − 4X + 2`, `X⁵ − 6X + 3` and `X⁵ − 10X + 5` are the cases `(a, b, p)` equal to `(4, 2, 2)`,
  `(6, 3, 3)` and `(10, 5, 5)`; each has three real roots, and the discriminants are `−212144`,
  `−1737531` and `−23646875`.
- All `430` pairs `(a, b)` with `a ≤ 60` that satisfy the hypotheses for some prime `p` give
  irreducible quintics with three real roots.
- `X⁵ − 2X + 2` (`b = a`) is Eisenstein at `2` but has one real root, so the route does not apply
  to it, although its Galois group is `S₅`; `b < a` is the hypothesis that gives three real roots.
- Negative control: Eisenstein's criterion and prime degree do not give `S₅` without the count of
  real roots. `X⁵ + 15X + 12` is Eisenstein at `3`, has one real root, and its Galois group has
  order `20`; modulo the `427` primes `7 ≤ p < 3000` its factorization patterns are only `(1, 4)`,
  `(1, 2, 2)`, `(5)` and `(1, 1, 1, 1, 1)`, at `0.515`, `0.237`, `0.204` and `0.044`.

### Dependencies

Tau Ceti's Galois theory of symmetric algebras for 5.2, whose route is the one of that theorem;
Layer 1 enters 5.2 only through the alternative route by 1.2, and 5.3 through 1.1; 5.3 uses 5.1
and 5.2 for the Galois group of the general polynomial; 5.4 uses only Mathlib and Tau Ceti.

## Layer 6: constructible numbers and the theorem of Gauss and Wantzel

### 6.1 Ruler and compass

*Needs:* Mathlib `Subfield`, affine lines `line[ℝ, a, b]`, `Metric.sphere`.

**Definitions.** `IsRulerCompassConstructible z` (Stewart, Definitions 7.2 and 7.4, pp. 91–92;
Escofier, §5.1, p. 79): `0` and `1` are constructible, and so is every intersection point of two
distinct lines through constructible points, of such a line with a circle whose centre is
constructible and whose radius is the distance between two distinct constructible points, and of
two distinct such circles. `constructibleField`: the smallest subfield of `ℂ` that contains a square
root of each of its elements (Stewart's Pythagorean closure of `ℚ`, Definition 7.6, p. 92). By
the definition as an infimum it contains every `z` with `z² ∈ constructibleField`, and it lies in
every subfield of `ℂ` closed under square roots.

- **Geometry and algebra agree** (`isRulerCompassConstructible_iff`): `z` is constructible exactly
  when `z ∈ constructibleField` (Stewart, Theorem 7.7, p. 93; Escofier, §5.5, p. 83, and §5.7,
  p. 85; Milne, Lemma 1.36 and Theorem 1.37, p. 22, for constructible real lengths).

*Proof route.* Stewart's two stages. Constructible points form a subfield closed under square roots
and complex conjugation, by explicit constructions (sum, product and inverse through parallels and
similar triangles, square roots through the mean proportional). Conversely each
intersection point is the solution of a linear or quadratic equation over the field generated by
the coordinates of the earlier points and their conjugates, so an induction on the construction
keeps it in `constructibleField`; the field is stable under conjugation, because conjugation maps
it to a subfield closed under square roots.

**Checks.**
- One step from `{0, 1}` gives `−1`, `2` and `(1 ± i√3)/2` (circle–circle and line–circle
  intersections), and all of them lie in `constructibleField`.
- `i` is constructible: it lies on the circle of radius `1` around `0` and on the perpendicular
  bisector of `−1` and `1`, which is the line through the two intersection points of the circles
  of radius `2` around `−1` and `1`.
- `constructibleField` is stable under complex conjugation.
- Negative control: allowing circles of radius `0` adds nothing, but allowing intersections of a
  line with itself would make every point of the line through `0` and `1` constructible,
  including `∛2`; the distinctness conditions are essential.

### 6.2 Quadratic towers and degrees

*Needs:* 6.1; Mathlib `IntermediateField.adjoin`, `minpoly`.

- **Towers** (`mem_constructibleField_iff_exists_tower`): `z ∈ constructibleField` exactly when
  there are `β₀, …, β_{r−1} ∈ ℂ` with `βᵢ² ∈ ℚ(β₀, …, β_{i−1})` and `z ∈ ℚ(β₀, …, β_{r−1})`
  (Stewart, Theorem 7.11, p. 97; Milne, Theorem 1.37 (b), pp. 22–23, for real numbers and
  positive radicands).
- **Degrees** (`exists_natDegree_minpoly_eq_two_pow`): a constructible number is algebraic over
  `ℚ` and its minimal polynomial has degree a power of `2` (Stewart, Theorem 7.12, p. 98;
  Escofier, §5.5, p. 83; Milne, Corollary 1.38, p. 23).

*Proof route.* The union of all such towers is a subfield closed under square roots, which gives
`⊆`; each tower lies in every subfield closed under square roots, which gives `⊇`. In a tower each
step has degree `1` or `2`, so `[ℚ(β) : ℚ]` is a power of `2` and so is the degree of `z`, which
divides it.

**Checks.**
- `∛2` has degree `3`, so the cube cannot be duplicated (Stewart, Theorem 7.13, p. 99).
- `cos(2π/9)` has degree `3`, so the angle `2π/3` cannot be trisected (Stewart, Theorem 7.14,
  p. 99).
- Negative control: degree a power of `2` is not sufficient: a root of an irreducible quartic over
  `ℚ` with group `S₄` (`X⁴ + X + 1`) has degree `4` but is not constructible, since its Galois
  closure has degree `24`.

### 6.3 Galois extensions of degree `2ᵏ`

*Needs:* 6.2; Mathlib `Sylow.exists_subgroup_card_pow_succ`, the Galois correspondence; Tau Ceti
`TauCeti.IntermediateField.exists_sq_mem_range_adjoin_simple_eq_of_finrank_eq_two`.

- **Galois `2`-extensions are constructible** (`le_constructibleField_of_finrank_eq_two_pow`): if
  `L ⊆ ℂ` is finite Galois over `ℚ` of degree `2ᵏ`, then `L ⊆ constructibleField` (Stewart,
  Proposition 20.4, p. 231, stated for normal extensions, which are the Galois extensions in
  characteristic `0`, and Theorem 20.1, p. 230; Milne, Theorem 3.24 with Lemma 3.25, p. 44, for
  subfields of `ℝ`).

*Proof route.* A group of order `2ᵏ` has a chain of subgroups `1 = G₀ ⊂ G₁ ⊂ ⋯ ⊂ G_k = G` with
`|Gᵢ| = 2ⁱ` (`Sylow.exists_subgroup_card_pow_succ`; each `Gᵢ` has index `2` in `Gᵢ₊₁`). The fixed
fields form a tower of quadratic extensions from `ℚ` to `L`, and a quadratic extension in which
`2 ≠ 0` is generated by a square root
(`TauCeti.IntermediateField.exists_sq_mem_range_adjoin_simple_eq_of_finrank_eq_two`); 6.2
concludes.

**Checks.**
- `ℚ(ζ₁₇)` has degree `16`, so `ζ₁₇` is constructible.
- `ℚ(√2, √3)` has degree `4` and lies in `constructibleField`.
- Negative control: Galois is needed: `ℚ(α)` for a root `α` of `X⁴ + X + 1` has degree `4` but is
  not contained in `constructibleField` (6.2, third Check).

### 6.4 The theorem of Gauss and Wantzel

*Needs:* 6.1, 6.2, 6.3; Mathlib `IsCyclotomicExtension.finrank`,
`Polynomial.cyclotomic.irreducible_rat`, `Nat.pow_of_pow_add_prime`, `Nat.fermatNumber`, the
multiplicativity of the totient and its value at prime powers.

- **Algebraic form** (`exp_mem_constructibleField_iff_totient`): for `n ≠ 0`,
  `e^{2πi/n} ∈ constructibleField` exactly when `φ(n)` is a power of `2`.
- **Number theory** (`Nat.totient_eq_two_pow_iff`): `φ(n)` is a power of `2` exactly when
  `n = 2ᵏ p₁ ⋯ p_r` with distinct Fermat primes `pᵢ = 2^{2^m} + 1`, `m ≥ 0`.

Composing them with 6.1 gives the theorem of Gauss and Wantzel
(`isRulerCompassConstructible_exp_iff`): for `n ≠ 0`, and in particular for `n ≥ 3`, the regular
`n`-gon is constructible with ruler and compass exactly when `n` is a power of `2` times a product
of distinct Fermat primes (Stewart, Theorem 20.13, p. 234; Milne, Theorem 5.12, pp. 66–67). It
is derived in `Suggested.lean`
from the two statements above and 6.1, and is not a separate target. Stewart states only this
Fermat-prime form, and the two statements above are the totient form of its two halves. The
exponent `m = 0` is allowed, so that `3 = 2^{2^0} + 1` is a Fermat prime and the triangle is
constructible; the printed statement, which asks for positive exponents, leaves out `3`.

*Proof route.* The route differs from Stewart's proof (p. 234), which treats the prime powers
dividing `n` one at a time and does not use the totient; it is the route of Milne's proof of
Theorem 5.12, p. 67. `ℚ(e^{2πi/n})` is Galois over `ℚ` of
degree `φ(n)`, by the irreducibility of the cyclotomic polynomial
(`Polynomial.cyclotomic.irreducible_rat`, `IsCyclotomicExtension.finrank`).
If `φ(n) = 2ᵏ`, 6.3 applies; conversely the degree of a constructible number is a power of `2` by
6.2. For the number theory, write `n = 2ᵏ ∏ pᵢ^{eᵢ}`; `φ` is multiplicative and
`φ(pᵉ) = p^{e−1}(p − 1)`, both in Mathlib, so `φ(n)` is a power of `2` exactly when every odd
`eᵢ = 1` and every `pᵢ − 1` is a power of `2`, and a prime `2ʲ + 1` has `j` a power of `2`
(`Nat.pow_of_pow_add_prime`), so it is the Fermat number `Nat.fermatNumber m`.

**Checks.**
- For `n ≤ 100000` the set of `n` with `φ(n)` a power of `2` is exactly the set of
  `2ᵏ p₁ ⋯ p_r` with distinct `pᵢ ∈ {3, 5, 17, 257, 65537}`; it has `147` elements, and those in
  `[3, 40]` are `3, 4, 5, 6, 8, 10, 12, 15, 16, 17, 20, 24, 30, 32, 34, 40`.
- `n = 7` and `n = 9`: `φ(n) = 6`, so the regular heptagon and nonagon are not constructible.
- `n = 1, 2`: `e^{2πi/n} = 1, −1` are constructible and `φ(n) = 1 = 2⁰`.
- Negative control: `n = 0` is excluded: `φ(0) = 0` is not a power of `2`, but `e^{2πi/0} = 1`
  (division by `0` is `0`) is constructible.

### Dependencies

6.2 uses 6.1, 6.3 uses 6.2, 6.4 uses 6.1, 6.2 and 6.3; Mathlib cyclotomic fields and Sylow theory.

## Layer 7: densities of factorization patterns

### 7.1 Counting primes over `ℚ`

*Needs:* Tau Ceti `NumberField.Set.HasNaturalDensity`, `TauCeti.primeCount`,
`TauCeti.image_absNorm_primesLE_rat`, `TauCeti.primeCount_rat_univ`; Mathlib
`Rat.HeightOneSpectrum.primesEquiv`.

- **Densities as proportions of rational primes**
  (`tendsto_card_filter_div_of_hasNaturalDensity`): if `P` holds only for primes and the primes
  of `𝓞 ℚ` whose norm satisfies `P` have natural density `δ`, then the proportion of the primes
  `p ≤ N` with `P p` tends to `δ`.
- **Class functions** (`sum_natCard_carrier_filter`): for a class function `φ` on a finite group,
  the sizes of the conjugacy classes on which `φ = b` add up to the number of elements with
  `φ = b`. It is proved in `Suggested.lean` and is API, not a target.

*Proof route.* Mathlib's `Rat.HeightOneSpectrum.primesEquiv` identifies the primes of `𝓞 ℚ` with
the rational primes through their norms, and Tau Ceti's `TauCeti.image_absNorm_primesLE_rat`
carries the primes of norm at most `x` onto the rational primes `p ≤ ⌊x⌋`. So
`TauCeti.primeCount` of the set counts the `p ≤ N` with `P p`, and the denominator is
`π(N)` by `TauCeti.primeCount_rat_univ`; pass from the real cutoff to integer `N`. The
class-function sum is a partition of `{φ = b}` into conjugacy classes.

**Checks.**
- `P` true on all primes: both sides give density `1`.
- `P p ↔ p ≡ 1 mod 4`: density `1/2` by the Chebotarev theorem for `ℚ(i)`.
- Negative control: `P n ↔ n` odd gives prime-ideal density `1`, but the proportion of odd
  `n ≤ N` among the primes `p ≤ N` tends to infinity; `P` must hold only for primes.

### 7.2 The Frobenius density theorem

*Needs:* 7.1; [Number field arithmetic] 3.10 (Dedekind's theorem, through the Tau Ceti
declaration below); Tau Ceti `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`,
`NumberField.Chebotarev.frobeniusPrimeSet`,
`NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`,
`NumberField.Chebotarev.mem_frobeniusPrimeSet_iff_artinSymbol_eq`,
`NumberField.Chebotarev.ramifiedPrimes`,
`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq` (the model of the density
step), `NumberField.Set.hasNaturalDensity_biUnion_finset`,
`NumberField.Set.HasNaturalDensity.of_finite_symmDiff`,
`TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`,
`Equiv.Perm.fullCycleType_eq_of_isConj`, `Polynomial.factorDegrees`.

- **Factorization patterns** (`tendsto_card_primes_factorDegrees`): if `f ∈ ℤ[X]` is monic and
  separable over `ℚ`, then for every multiset `λ` the proportion of primes `p ≤ N` for which
  `f mod p` is separable with `Polynomial.factorDegrees f p = λ` tends, as `N → ∞`, to the
  proportion of elements of `Gal(f/ℚ)` whose full cycle type on the complex roots of `f` is `λ`
  (Pohst–Zassenhaus, p. 130, stated without proof as a consequence of Chebotarev's theorem;
  Prasolov, p. 218, reports Frobenius's theorem for irreducible `f` without the value of the
  density; open account: Stevenhagen–Lenstra, §3, Theorem of Frobenius, p. 11, for separable
  `f` and natural density). `f` may be reducible.

Tau Ceti has this density in the vocabulary of residue degrees
(`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`): for an intermediate field
`E` of a finite Galois extension `L/K` of number fields, the primes of `K` whose multiset of
residue degrees in `E` is `μ` have natural density `∑ #C/#Gal(L/K)`, over the conjugacy classes
`C` that act on the cosets of `Gal(L/E)` with full cycle type `μ`. For irreducible `f` and
`E = ℚ(α)` the statement above follows from it by the theorem of Dedekind and Kummer and the
identification of the cosets with the roots. The target adds the polynomial form: factor degrees
of `f mod p` in place of residue degrees, reducible `f` (several orbits of roots, where no
single field `E` carries the pattern), the count of group elements in place of the sum over
classes, and, by 7.1, the proportion among the rational primes `p ≤ N`.

*Proof route.* The route does not pass through the residue-degree theorem, because Tau Ceti's form
of Dedekind's theorem is stated for factor degrees and covers reducible `f`; it repeats the
density step of that theorem for another family of classes. Let `L` be the splitting field of `f`
and `U` the union of the Frobenius prime sets of the conjugacy classes of `Gal(L/ℚ)` whose
restriction to the roots has full cycle type `λ`; by Chebotarev
(`NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`), disjointness
(`NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`) and finite additivity
(`NumberField.Set.hasNaturalDensity_biUnion_finset`), `U` has density the stated proportion (with
7.1 for the class sum). Outside the finitely many primes ramified in `L` or dividing the
discriminant of `f`, Dedekind's theorem ([Number field arithmetic] 3.10, in the Tau Ceti form
`TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`) says that a prime is in
`U` exactly when `f mod p` has factor degrees `λ`, and separability mod `p` holds there. Finitely
many primes do not change a density (`NumberField.Set.HasNaturalDensity.of_finite_symmDiff`), and
7.1 converts to rational primes.

**Checks.** Proportions among the `2262` primes below `20000`:
- `X² + 1` (group `S₂`): patterns `(1, 1)` and `(2)` at `0.497` and `0.502`, limits `1/2` each.
- `X³ − 2` (group `S₃`): `(1, 1, 1)`, `(1, 2)`, `(3)` at `0.163`, `0.502`, `0.334`, limits `1/6`,
  `1/2`, `1/3`, as in the table of Pohst–Zassenhaus, Example (9.43), p. 130.
- `X³ − 3X + 1` (group `A₃`): `(1, 1, 1)` and `(3)` at `0.330` and `0.669`, limits `1/3`, `2/3`;
  the pattern `(1, 2)` never occurs.
- `X⁴ − 10X² + 1` (group `V₄`): `(1, 1, 1, 1)` and `(2, 2)` at `0.243` and `0.756`, limits `1/4`
  and `3/4`, although `X⁴ − 10X² + 1` is irreducible over `ℚ`.
- Negative control: the limit is not uniform over the partitions of `n` (for `X³ − 2` it would be
  `1/3` each), and patterns outside the cycle types of the group have density `0`.

### Dependencies

7.2 uses 7.1; Tau Ceti's Chebotarev theorem and Dedekind's theorem ([Number field arithmetic]
3.10). The targets are the passage to rational primes of 7.1 and the density theorem of 7.2.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved. The statements that `Suggested.lean` proves are part of the
roadmap as API and move to Tau Ceti with their proofs; the targets are the statements it admits.

Owned here: the extension of isomorphisms to splitting fields and the degree bound `[L : K] ∣ n!`
(Layer 1); `lagrangeResolvent` with its identities and the generation of cyclic extensions by
resolvents (Layer 2); the Kummer correspondence as an inclusion-preserving bijection with its image,
and the Galois group of a Kummer extension as the character group with the explicit pairing (Layer
3); the formulas of Cardano and Ferrari (Layer 4); `MvPolynomial.permAlgEquivHom`,
`MvPolynomial.symmetricSubfield` and the fixed field of `Sₙ` in the form on rational functions,
`genericPolynomial` with its irreducibility and its Galois group `Sₙ` for every `n` and every
field, the Abel–Ruffini theorem for it over every field and
the quintic family (Layer 5); ruler-and-compass constructibility, with
`IsRulerCompassConstructible`, `constructibleField`, the tower and degree characterizations and the
Gauss–Wantzel theorem (Layer 6); the density theorem for factorization patterns (Layer 7).

**Not owned here.**
- Galois's theorem in both directions, the radical criterion for finite Galois extensions and its
  polynomial forms, the prime-degree corollary and Dummit's criterion for quintics are
  [Galois groups of polynomials, part III] 3.1–3.3, consumed here; 3.1–3.2 are in Tau Ceti
  (`TauCeti.isSolvable_iff_forall_mem_solvableByRad`,
  `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`, in
  `TauCeti/FieldTheory/AbelRuffini.lean`; `Irreducible.notMem_solvableByRad_of_prime_degree`, in
  `TauCeti/FieldTheory/AbelRuffini/PrimeDegree.lean`). The route to Abel–Ruffini uses only
  Mathlib's direction (`isSolvable_gal_of_irreducible`); that the roots of polynomials of degree
  at most four in characteristic `0` are expressible by radicals is its 3.2 applied to Tau Ceti's
  `Polynomial.isSolvable_gal_of_natDegree_le_four`, and Layer 4 gives the explicit formulas. That
  the roots of the quintics of 5.4 are not expressible by radicals is the prime-degree corollary
  of its 3.2.
- The Galois groups of cubics and quartics (by discriminant and resolvent cubic), the resolvent
  cubic itself, the factorization patterns `Polynomial.factorDegrees` and the realization of `Sₙ`
  over `ℚ` are [Galois groups of polynomials] Layers 3–6 and 9, consumed through their Tau Ceti
  declarations. The Galois groups over finite fields are outside this roadmap. The action of
  `Sₙ` on polynomials by renaming the variables, with the stabilizer of a polynomial
  (`MvPolynomial.renameStabilizer`), is used there for resolvents; 5.2 owns the action on the
  field of rational functions over a field.
- Dedekind's reduction theorem, that for a monic `f ∈ ℤ[X]` and a prime `p` not dividing its
  discriminant the degrees of the irreducible factors of `f mod p` are the cycle lengths of an
  element of the Galois group, is [Number field arithmetic] 3.10
  (`TauCeti.NumberField.exists_gal_fullCycleType_eq_factorizationType`); 7.2 consumes its form
  for an arithmetic Frobenius and does not restate it.
- The algebraic independence of the elementary symmetric polynomials is Tau Ceti's
  (`MvPolynomial.algebraicIndependent_esymm`, from Mathlib's fundamental theorem of symmetric
  polynomials `MvPolynomial.esymmAlgHom_injective`); 5.1 consumes it, and 5.3 uses it for the
  Galois group of the general polynomial.
- The intermediate fields of a finite Kummer extension `F(Δ^{1/n})/F`, each the Kummer field of
  `Δ ∩ L^{×n}` with degree `[Δ ∩ L^{×n} : Δ ∩ F^{×n}]`, are Tau Ceti's
  (`TauCeti.kummerField_inf_comap_eq`, `TauCeti.finrank_eq_relIndex_inf_comap`), as are the degree
  `[F(Δ^{1/n}) : F] = [Δ : Δ ∩ F^{×n}]` and the Kummer pairing. Layer 3 adds the extensions that
  are not given inside a Kummer field, the subgroups of infinite index, and the Galois group as
  the character group.
- Lagrange resolvents `⟨a | χ⟩ = ∑_σ χ(σ⁻¹) σ(a)` for a character `χ` of an arbitrary finite
  Galois group, with the equivariance `⟨τ(a) | χ⟩ = χ(τ) ⟨a | χ⟩` and normal bases, are
  [ClassicalArithmeticCompletion] 7.71, as is the trace as the resolvent at the trivial
  character. When `σ` generates `Gal(E/F)` of order `n`, `(η, y)` is `⟨y | χ⟩` for the character
  `χ(σᵏ) = η⁻ᵏ`; the eigenvector identity of 2.1 is then that equivariance at `τ = σ`, and
  `(1, y) ∈ F` is the trace. Neither is a target of 2.1, which names 7.71 for both; the
  eigenvector identity is proved there for every automorphism with `σⁿ = 1` of an arbitrary
  extension. The other statements of Layer 2 are what 7.71 does not state: `(η, y)ⁿ` and
  `(η, y)(η⁻¹, y)` in `F`, the inversion formula, and the cyclic generation of 2.2; the last
  two are its targets.
- The cohomological Kummer theory of [Local Galois groups] (Kummer isomorphisms with
  coefficients in `μₙ`) is a different formulation; Layer 3 is field-theoretic.
- The Chebotarev density theorem, in natural and Dirichlet density, is the [Chebotarev] roadmap;
  Layer 7 is its consequence for polynomials over `ℚ`. That roadmap also has the density of
  splitting types: the primes with a given multiset of residue degrees in a subfield `E` of a
  Galois extension have natural density the proportion of the Galois group acting on the cosets
  of `Gal(L/E)` with that cycle type
  (`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`). 7.2 does not restate
  it; it owns the form for factor degrees of a monic integer polynomial, reducible or not, as a
  proportion of rational primes.
- For a faithful representation of a finite group `G`, that `Frac(Sym M)` is Galois over
  `Frac(Sym(M)^G)` with group `G` and degree `|G|`, and that the invariants of the permutation
  representation of `Sₙ` are a polynomial algebra on the elementary symmetric polynomials, are
  Tau Ceti's (`Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
  `Representation.esymmSymmetricAlgebraInvariantsEquiv`). [Reflection invariant theory] 2.4
  uses the Galois correspondence of the same Tau Ceti module, and the Examples of its Layer 2
  state the second. 5.2 owns only the
  form on `FractionRing (MvPolynomial (Fin n) F)`, with the action by renaming and the fixed
  field as an intermediate field, which 5.3 uses.
- The Mathlib Archive contains the quintics of 5.4 and the root forms of Cardano's and
  Ferrari's formulas (see *Prior formalization*). The Archive cannot be imported, so 5.4 is a
  target with the Archive proof as its route, and Layer 4 is stated and proved here in the form
  of factorizations.
- Hilbert irreducibility and the specialization of the general polynomial to number fields with
  group `Sₙ` are [Inverse Galois] IG.2.4 and IG.2.6; Layer 5 is over
  the field of rational functions.
- The splitting field and Galois group of `Xⁿ − 1`, `[ℚ(ζₙ) : ℚ] = φ(n)` and the Galois group of
  `Xⁿ − a` (cyclic of degree dividing `n` when `F` contains a primitive `n`-th root of unity) are
  Mathlib and Tau Ceti (`TauCeti.isCyclic_of_pow_eq_of_adjoin_eq_top`,
  `TauCeti.finrank_eq_of_pow_eq_of_adjoin_eq_top`). So is the converse step that an automorphism
  multiplying a nonzero element by a primitive `[L : K]`-th root of unity generates `Gal(L/K)`
  (`TauCeti.forall_mem_zpowers_of_apply_eq_mul`, `TauCeti.isGalois_of_apply_eq_mul`, in
  `TauCeti/FieldTheory/Kummer/Cyclic.lean`); 2.2 owns the generation of `E` by a resolvent.
- Odoni's theorem, that every iterate of the general polynomial of degree `d ≥ 2` over
  `k(s₀, …, s_{d−1})` has the full iterated wreath product of `S_d` as Galois group when
  `(d, char k) ≠ (2, 2)`, is [Arithmetic dynamics] 5.59. Its first level is the Galois group `S_d`
  of the general polynomial under those hypotheses, which 5.59 has in prose, as the case of level
  `1` and among its Checks, and not in Lean. The target of 5.3 differs in three ways: it holds for
  every `n` and every field, with `n = 0, 1` and `(n, char F) = (2, 2)` included; it has a Lean
  statement, on Tau Ceti's predicate for Galois group `Sₙ`; and its route is the fixed field of `Sₙ`
  (5.1 and 5.2), not the critical orbits and the specialization of 5.59. No route here uses 5.59.
  5.3 also owns the irreducibility, by a route that does not use the Galois group, and the theorem
  of Abel and Ruffini; 5.2 owns the fixed field of `Sₙ` on `F(t₁, …, tₙ)` and the degree `n!`, which
  5.59 does not state.
- Multiquadratic extensions `K(√d₁, …, √dₙ)` with radicands in the base field, their degree `2ⁿ`
  under square-class independence and their Galois group are the [Multiquadratic] roadmap
  (Tau Ceti's `TauCeti.Multiquadratic.sqrtTower`). The towers of 6.2 are iterated, each radicand
  lying in the field generated by the earlier square roots, so the extension need not be
  abelian. That a quadratic extension with `2 ≠ 0` is generated by a square root is Tau Ceti's,
  and 6.3 consumes it.
- The Galois group over a finite field of a polynomial, of order the least common multiple of
  the degrees of its distinct irreducible factors, is [PolynomialsOverFiniteFields] 6.1, whose
  Scope leaves the density of factorization patterns modulo primes to 7.2 here.
- Symmetric polynomials in finitely many variables beyond the algebraic independence of the
  elementary ones are [SymmetricPolynomialsAndBinaryForms]: its Layer 1 has the generation of the
  symmetric polynomials by the complete homogeneous polynomials and by power sums, and its
  Layer 3 the alternating polynomials, with the invariants of the alternating group (3.3) behind
  the negative control of 5.2. It states neither the fixed field of `Sₙ`
  on rational functions nor the general polynomial, and nothing of it is used here.

## Exact supplier contracts

### From Mathlib

- `Polynomial.IsSplittingField.lift`, `Polynomial.IsSplittingField.algEquiv`, `Polynomial.Splits`:
  splitting fields (1.1). `IntermediateField.adjoin_rootSet_isSplittingField`: the subfield
  generated by the roots of a polynomial that splits is a splitting field of it (1.2).
- `IsPrimitiveRoot.card_nthRootsFinset`, `Polynomial.nthRootsFinset`: roots of unity (2.1).
- `linearIndependent_toLinearMap`: Dedekind's independence of algebra maps (2.2).
- `isCyclic_tfae`: cyclic extensions generated by an `n`-th root (2.2).
- `IsAbelianGalois`, `HasEnoughRootsOfUnity`: abelian extensions and roots of unity in the base
  (Layer 3). `CommGroup.equiv_prod_multiplicative_zmod_of_finite`: a finite abelian group is a
  product of cyclic groups (3.1).
- `Subgroup.IsFiniteRelIndex`: finite index of one subgroup in another (3.3).
- `IsAlgClosed.exists_pow_nat_eq`: `n`-th roots in the algebraic closure (3.2, 3.3).
- `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`: a finite abelian group `G` has `|G|`
  homomorphisms to the units of a commutative monoid with enough roots of unity of order the
  exponent of `G` (3.3).
- `Polynomial.discr`: discriminants (4.1). `IsAlgClosed`: roots of a quadratic and cube roots
  (4.1, existence).
- `MvPolynomial.esymmAlgHom_injective`, `algebraicIndependent_iff_injective_aeval`: the
  fundamental theorem of symmetric polynomials and the criterion for algebraic independence, from
  which Tau Ceti proves the statement 5.1 consumes (named in 5.1).
- `IsFractionRing.fieldEquivOfAlgEquivHom`: the automorphisms of a fraction field induced by
  those of the ring (5.2, the definition).
- `IsGaloisGroup.to_isFractionRing`: if a finite group `G` is a Galois group of a ring `B` over
  `A` (faithful action with invariants `A`), it is a Galois group of the fraction field of `B`
  over that of `A`; `MvPolynomial.esymmAlgHom_surjective`: every symmetric polynomial in `n`
  variables is a polynomial in `s₁, …, sₙ` (5.2, the route).
- `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`: Artin's theorem, that a field has
  degree `|G|` over the fixed field of a finite group `G` acting faithfully and is Galois over
  it (5.2, the degree `n!`).
- `Polynomial.freeMonic`: the free monic polynomial of degree `n` over `R[X₀, …, X_{n−1}]`, whose
  coefficient of `Xᵏ` is the variable `k`; `genericPolynomial` is its image over the field of
  fractions (5.3).
- `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`,
  `Polynomial.Monic.irreducible_of_irreducible_map`,
  `Polynomial.irreducible_of_eisenstein_criterion`: Gauss's lemma for monic polynomials over an
  integrally closed domain, irreducibility of a monic polynomial from that of its image under a
  ring homomorphism of domains, and Eisenstein's criterion at a prime ideal (5.3,
  irreducibility).
- `Polynomial.Gal.card_of_separable`: the Galois group of a separable polynomial has as many
  elements as the degree of its splitting field (5.3, the Galois group).
- `isSolvable_gal_of_irreducible`, `Equiv.Perm.not_isSolvable`: Abel–Ruffini (5.3).
- `Polynomial.Gal.galActionHom_bijective_of_prime_degree'`: the prime-degree criterion (5.4).
- `Sylow.exists_subgroup_card_pow_succ`: subgroups of `2`-groups (6.3).
- `IsCyclotomicExtension.finrank`, `Polynomial.cyclotomic.irreducible_rat`,
  `Nat.pow_of_pow_add_prime`, `Nat.fermatNumber`, with the multiplicativity of the totient and
  its value at prime powers: cyclotomic fields and Fermat primes (6.4).
- `Rat.HeightOneSpectrum.primesEquiv`: the primes of `𝓞 ℚ` are the rational primes (7.1).

### From Tau Ceti

- `Polynomial.natCard_gal_dvd_factorial_natDegree` (`TauCeti/FieldTheory/GaloisGroups/Degree.lean`):
  `|Gal(f/K)|` divides `n!` (1.2, comparison).
- `TauCeti.kummerField`, `TauCeti.kummerField_mono`, `TauCeti.kummerField_le_iff`,
  `TauCeti.finrank_kummerField`, `TauCeti.isAbelianGalois_kummerField`,
  `TauCeti.exponent_algEquiv_kummerField_dvd`, `AlgEquiv.apply_div_self_eq_of_pow_eq`
  (`TauCeti/FieldTheory/Kummer/Degree.lean`): the Kummer field `F(B^{1/n})`, monotone in `B`,
  contained in an intermediate field exactly when that field contains every `n`-th root of every
  element of `B`, abelian of exponent dividing `n` and of degree `[B : B ∩ F^{×n}]` when that
  index is finite (`Subgroup.IsFiniteRelIndex`), and the Kummer pairing (3.2, 3.3).
- `TauCeti.kummerField_inf_comap_eq`, `TauCeti.finrank_eq_relIndex_inf_comap`
  (`TauCeti/FieldTheory/Kummer/IntermediateField.lean`): if `Δ ∩ F^{×n}` has finite index in `Δ`,
  every intermediate field `L` of `F(Δ^{1/n})/F` is the Kummer field of `Δ ∩ L^{×n}`, of degree
  `[Δ ∩ L^{×n} : Δ ∩ F^{×n}]` (3.2, and *Scope*).
- `TauCeti.isCyclic_of_pow_eq_of_adjoin_eq_top`, `TauCeti.finrank_eq_of_pow_eq_of_adjoin_eq_top`,
  `TauCeti.forall_mem_zpowers_of_apply_eq_mul`, `TauCeti.isGalois_of_apply_eq_mul`
  (`TauCeti/FieldTheory/Kummer/Cyclic.lean`): radical extensions `F(α)`, `αⁿ ∈ F`, are cyclic of
  degree dividing `n`, and an automorphism multiplying a nonzero element by a primitive
  `[L : K]`-th root of unity generates `Gal(L/K)` (named in *Scope*).
- `Polynomial.isSplittingField_comp_X_add_C_iff`, `TauCeti.quartic_comp_X_sub_C`
  (`TauCeti/FieldTheory/GaloisGroups/Depression.lean`): depression of cubics and quartics (4.1,
  4.2).
- `TauCeti.resolventCubic`, `TauCeti.quarticD4Spec_specialize_depressed`
  (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quartic/Basic.lean`): the resolvent cubic of a
  depressed quartic (4.2).
- `TauCeti.IntermediateField.exists_sq_mem_range_adjoin_simple_eq_of_finrank_eq_two`
  (`TauCeti/FieldTheory/IntermediateField/Quadratic.lean`): an intermediate field of degree `2`
  over a field with `2 ≠ 0` is generated by an element whose square lies in the base (6.3).
  `TauCeti.Multiquadratic.sqrtTower` (`TauCeti/NumberTheory/Multiquadratic/SquareClass/Basic.lean`):
  the field generated by square roots of elements of the base (named in *Scope*).
- `Polynomial.HasFullSymmetricGaloisGroup`,
  `Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`,
  `Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`
  (`TauCeti/FieldTheory/GaloisGroups/Symmetric/Basic.lean`): Galois group `Sₙ`, that is, a
  separable polynomial whose Galois group induces every permutation of the roots; the
  isomorphism of the Galois group with the permutations of the roots; and the criterion by the
  order `n!` for a separable polynomial of degree `n` (5.3, 5.4).
- `MvPolynomial.algebraicIndependent_esymm`
  (`TauCeti/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`): for `n ≤ |σ|`, the
  elementary symmetric polynomials `e₁, …, eₙ` in the variables `σ` are algebraically independent
  over every commutative ring (5.1, consumed by 5.3).
- `MvPolynomial.renameStabilizer` (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Symmetric.lean`):
  the stabilizer of a polynomial under renaming of the variables (named in *Scope*).
- `Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
  `Representation.isGalois_fractionRing_symmetricAlgebraInvariants`,
  `Representation.finrank_fractionRing_symmetricAlgebraInvariants`
  (`TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`): for a representation `ρ` of a
  finite group `G` on `M` with `Sym M` a domain, `Frac(Sym M)` is Galois over `Frac(Sym(M)^G)`,
  and for faithful `ρ` it has Galois group `G` and degree `|G|`.
  `Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
  `Representation.esymmSymmetricAlgebraInvariantsEquiv`
  (`TauCeti/RepresentationTheory/SymmetricAlgebra/Permutation.lean`): over a commutative ring,
  the invariants of the permutation representation of the symmetric group of a finite set are
  carried by the coordinates onto the symmetric polynomials, and form a polynomial algebra on
  the elementary symmetric invariants. Together they are the theorem of which 5.2 is the form
  on `F(t₁, …, tₙ)` (5.2, and *Scope*).
- `Polynomial.isSolvable_gal_of_natDegree_le_four` (`TauCeti/FieldTheory/GaloisGroups/Degree.lean`):
  degree at most four (5.3, Checks; *Scope*).
- `TauCeti.isSolvable_iff_forall_mem_solvableByRad`,
  `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`
  (`TauCeti/FieldTheory/AbelRuffini.lean`), `Irreducible.notMem_solvableByRad_of_prime_degree`
  (`TauCeti/FieldTheory/AbelRuffini/PrimeDegree.lean`): the radical criterion in characteristic
  `0` for finite Galois extensions and for polynomials, and the prime-degree corollary, the
  Tau Ceti form of [Galois groups of polynomials, part III] 3.1–3.2 (5.3, Checks; 5.4; *Scope*).
- `NumberField.Set.HasNaturalDensity`, `NumberField.Set.hasNaturalDensity_biUnion_finset`,
  `NumberField.Set.HasNaturalDensity.of_finite_symmDiff`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean`), `TauCeti.primeCount`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Counting.lean`): natural density of prime
  ideals and the count of the primes of norm at most `x` in a set (Layer 7).
  `TauCeti.image_absNorm_primesLE_rat`, `TauCeti.primeCount_rat_univ`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Prime/Rat.lean`): over `ℚ` the norm carries
  the primes of norm at most `x` onto the rational primes `p ≤ ⌊x⌋`, and their number is
  `π(⌊x⌋)` (7.1).
- `NumberField.Chebotarev.frobeniusPrimeSet`,
  `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`,
  `NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`,
  `NumberField.Chebotarev.mem_frobeniusPrimeSet_iff_artinSymbol_eq`,
  `NumberField.Chebotarev.ramifiedPrimes` (`TauCeti/NumberTheory/Chebotarev/`): Chebotarev's
  theorem in natural density (7.2).
- `NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`
  (`TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplittingType.lean`): for an intermediate field
  `E` of a finite Galois extension `L/K` of number fields and a multiset `μ`, the primes of `K`
  whose residue degrees in `E` form `μ` have natural density the sum of `#C/#Gal(L/K)` over the
  conjugacy classes `C` whose representative acts on `Gal(L/K)/Gal(L/E)` with full cycle type
  `μ`. It is the residue-degree form of 7.2 and the model of its density step; the route of 7.2
  does not apply it (7.2, and *Scope*).
- `TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`,
  `TauCeti.NumberField.exists_gal_fullCycleType_eq_factorizationType`
  (`TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean`), `Polynomial.factorDegrees`
  (`TauCeti/RingTheory/Polynomial/FactorDegrees.lean`), `Equiv.Perm.fullCycleType`,
  `Equiv.Perm.fullCycleType_eq_of_isConj` (`TauCeti/GroupTheory/Perm/Partition.lean`): Dedekind's
  theorem for an arithmetic Frobenius and factorization patterns (7.2).

### From [Galois groups of polynomials]

- Layers 3 and 6 (the discriminant test and the labels of cubics), Layer 4 (the resolvent cubic
  and the quartic classification), Layer 5 (`Polynomial.factorDegrees`) and Layer 9 (`Sₙ` over
  `ℚ`): the statement of 7.2, Checks of 4.1, 4.2 and 7.2, and *Scope*.

### From [Reflection invariant theory]

- 2.4 uses the Galois correspondence of `Sym M` over `Sym(M)^G` from
  `TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`, and the Examples of its Layer 2
  state the invariants of the permutation representation of `Sₙ`
  (`Representation.esymmSymmetricAlgebraInvariantsEquiv`). 5.2 is the form on rational functions
  of the fraction-field theorems of that module, listed above under Tau Ceti; no statement of
  that roadmap is used in a route.

### From [Number field arithmetic]

- 3.10: Dedekind's reduction theorem, for a monic `f ∈ ℤ[X]` and a prime `p` not dividing the
  discriminant of `f`, consumed in the route of 7.2 through the Tau Ceti declarations of
  `TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean` above.

### From [Galois groups of polynomials, part III]

- 3.1–3.2: Galois's theorem and the radical criterion in characteristic `0`, with the
  prime-degree corollary, through the Tau Ceti declarations listed above, consumed in the
  Conventions, in a Check of 5.3, in 5.4 and in *Scope*;
  the route to Abel–Ruffini uses only Mathlib's direction. 3.3: Dummit's criterion, named in
  *Scope*.

### From [ClassicalArithmeticCompletion]

- 7.71: for a finite Galois extension `L/K` with group `G`, a field `E` containing `L` and a
  character `χ : G → E^×`, the resolvent `⟨a | χ⟩ = ∑_σ χ(σ⁻¹) σ(a)`, its equivariance
  `⟨τ(a) | χ⟩ = χ(τ) ⟨a | χ⟩` and its value at the trivial character, the trace. The remarks of
  2.1 name it for the eigenvector identity in the Galois case and for `(1, y) ∈ F`, which are
  not targets here; no route uses it.

### From [Chebotarev]

- The natural-density Chebotarev theorem, consumed through the Tau Ceti declarations above (7.2),
  and the natural density of splitting types, named in 7.2 and in *Scope*.

### From [Inverse Galois] (InverseGaloisAndArithmeticFundamentalGroups)

- IG.2.4, IG.2.6: Hilbert irreducibility and full-group specialization, named in *Scope*; not used.

### From [Local Galois groups]

- Cohomological Kummer theory, named in *Scope*; not used.

### From [Arithmetic dynamics]

- 5.59: for `d ≥ 2` and a field `k` with `(d, char k) ≠ (2, 2)`, every iterate of
  `x^d + s_{d−1} x^{d−1} + ⋯ + s₀` over `k(s₀, …, s_{d−1})` is separable and its Galois group is
  the full automorphism group of the preimage tree of `0`. At the first level, read through
  5.42 (the level group is `Polynomial.Gal` acting on the roots), this is the Galois group `Sₙ`
  of the general polynomial, which 5.3 states for every `n` and every field, as a target of its
  own with the route through 5.1 and 5.2.
  Named in the Summary, in 5.3 and in *Scope*; not used.

### From [Multiquadratic]

- Layer 0: multiquadratic fields with radicands in the base field, named in *Scope*; not used.

### From [PolynomialsOverFiniteFields]

- 6.1: the order of the Galois group of a polynomial over a finite field, named in *Scope*; not
  used.

### From [SymmetricPolynomialsAndBinaryForms]

- Layers 1 and 3: generators of the symmetric polynomials and alternating polynomials, named in
  *Scope*; not used.

## Beyond this roadmap

- **Solvability by radicals in positive characteristic**, where Artin–Schreier steps join the
  radicals, and the explicit radical formulas for solvable quintics.
- **Constructions with other instruments**: the marked ruler, origami and conics, which solve the
  cubic and the trisection.
- **Effective Chebotarev**: error terms for the density of factorization patterns, which need
  zero-free regions of Artin `L`-functions.

## Prior formalization

[lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), at commit `ee86ee8`, proves
without `sorry` the statements of this roadmap in other forms. It is cited as a source, not as
the specification:
- POLY/Galois/SplittingField.lean: exists_ringEquiv_extend, of_map_eq_mul and
  finrank_dvd_factorial_natDegree; the homomorphism form of 1.1 is not stated separately.
- POLY/Galois/Kummer.lean: lagrangeResolvent as a function rather than a linear map, with
  lagrangeResolvent_apply_mul, lagrangeResolvent_pow_mem_range and sum_lagrangeResolvent (the case
  `r = 0` of the inversion formula); kummerField_le_kummerField_iff, exists_eq_kummerField_iff,
  adjoin_pow_eq_algebraMap_eq_top (with commutation hypotheses in place of `IsAbelianGalois`) and
  nonempty_algEquiv_kummerField_mulEquiv, an isomorphism without the explicit pairing of 3.3.
  Escofier's properties 2 and 4 and Layer 2.2 are not there.
- POLY/Galois/Cubic.lean and Quartic.lean: cardano, ferrari_prod_X_sub_C_sq, ferrari_prod,
  ferrari_sum and ferrari_root_eq, with the examples of the Checks; exists_cardano,
  exists_cardano_of_roots and ferrari_factorization are not there.
- POLY/Galois/GeneralPolynomial.lean and QuinticExamples.lean: permAlgEquivHom, symmetricSubfield,
  genericPolynomial, fixedField_range_permAlgEquivHom, isGalois_symmetricSubfield,
  exists_irreducible_hasFullSymmetricGaloisGroup, hasFullSymmetricGaloisGroup_genericPolynomial
  (the Galois group of 5.3, for every degree and field, by the route given there through the
  fixed field of 5.2), not_solvableByRadicals_genericPolynomial (in
  characteristic `0`, through its own radical-tower predicate) and
  hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C.
- POLY/Galois/Constructible.lean, QuadraticTower.lean and Tower.lean: constructibleField,
  isConstructible_iff_exists_tower, isConstructible_exp_iff_totient, totient_eq_two_pow_iff and
  eq_top_of_finrank_eq_two_pow; the ruler-and-compass definition and 6.1 are not there.
- POLY/Galois/Reduction.lean and FrobeniusDensity.lean: tendsto_card_primes_factorDegrees,
  tendsto_card_filter_div_of_hasNaturalDensity and sum_natCard_carrier_filter.

The Mathlib Archive, which is not part of Mathlib and cannot be imported from Tau Ceti, contains
two of the hundred theorems of Wiedijk's list:
- `Archive/Wiedijk100Theorems/AbelRuffini.lean`: `AbelRuffini.irreducible_Phi`,
  `AbelRuffini.gal_Phi` and `AbelRuffini.not_solvable_by_rad`, for `X⁵ − aX + b` with a prime `p`
  dividing `a` and `b`, `p²` not dividing `b`, and `b < a`. These are the hypotheses of 5.4, and
  the conclusion of `AbelRuffini.gal_Phi`, that the Galois group acts bijectively on the complex
  roots, is that of 5.4 for an irreducible polynomial. That proof is the route of 5.4.
- `Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`: `Theorems100.cubic_eq_zero_iff` and
  `Theorems100.quartic_eq_zero_iff`, the roots of the general cubic over a field in which `2` and
  `3` are invertible and of the general quartic over a field in which `2` is invertible, with
  their depressed forms. Layer 4 states factorizations instead, with the hypotheses each formula
  needs, and Ferrari's cubic through the roots.

## References

- J.-P. Escofier, *Galois Theory*, Graduate Texts in Mathematics 204, Springer, 2001. Used: §5.1,
  p. 79; §5.5, p. 83; §5.7, p. 85; §10.5, p. 182; §10.6, pp. 183–184; §10.7, pp. 184–186; §10.8,
  pp. 186–188; §12.5.4, p. 211.
- S. Lang, *Algebra*, revised 3rd ed., Graduate Texts in Mathematics 211, Springer, 2002. Used:
  Chapter V, Theorem 3.1, p. 236; Chapter V, Exercise 8, p. 253; Chapter VI, §2, Example 4,
  p. 272, and Example 6, p. 273; Theorem 6.2, p. 289; Theorem 8.1,
  pp. 294–295; Theorem 8.2, p. 295.
- M. Pohst and H. Zassenhaus, *Algorithmic Algebraic Number Theory*, Cambridge University Press,
  1989. Used: p. 130, with Example (9.43).
- V. V. Prasolov, *Polynomials*, Algorithms and Computation in Mathematics 11, Springer, 2004.
  Used: p. 218 (the remark on Frobenius's theorem).
- I. Stewart, *Galois Theory*, 4th ed., CRC Press, 2015. Used: §1.4, (1.3)–(1.8), pp. 25–27, and
  (1.11)–(1.12), pp. 28–29; Definitions 7.2, p. 91, 7.4 and 7.6, p. 92; Theorem 7.7, p. 93;
  Theorem 7.11, p. 97; Theorem 7.12, p. 98; Theorems 7.13 and 7.14, p. 99; Lemma 9.5 and
  Theorem 9.6, p. 131; Lemma 15.9, p. 176; Theorem 15.10, p. 177; Lemma 18.13 and Theorem 18.15,
  p. 210; Theorem 18.16, p. 211; Theorem 20.1, p. 230; Proposition 20.4, Definition 20.5, p. 231;
  Lemma 20.9, p. 232; Theorem 20.13, p. 234.

Open-access accounts (secondary sources, for readers without the books above; each was read in
the version named, and the headlines cite them beside the primary locators):
- J. S. Milne, *Fields and Galois Theory*, version 5.10, September 2022, 144 pp.,
  [jmilne.org][Milne FT] (CC BY-NC-SA 4.0; the page numbers are those printed in the PDF).
  Used: Lemma 1.36, Theorem 1.37 and Corollary 1.38, pp. 22–23 (constructible real numbers,
  6.1–6.2); Proposition 2.7, p. 29 (the bound `[L : K] ≤ n!`, 1.2); Theorem 3.24 and Lemma 3.25,
  p. 44 (Galois `2`-extensions inside `ℝ`, 6.3); Proposition 4.16, p. 52 (prime degree with two
  nonreal roots, 5.4); Theorem 5.12, pp. 66–67 (Gauss–Wantzel, by the totient, 6.4); Proposition
  5.27, p. 74 (cyclic extensions generated by a resolvent, 2.2); Theorem 5.30 and Remark 5.32,
  pp. 75–76 (the Kummer correspondence for finite index and the pairing, Layer 3); Theorem 5.34,
  p. 77 (Galois's theorem in characteristic `0`); Theorem 5.38 and Corollary 5.39, pp. 79–80 (the
  fixed field of `Sₙ`, 5.2); Theorem 5.40 and footnote 6, pp. 80–81 (the general polynomial and
  the algebraic independence of the elementary symmetric polynomials, 5.1, 5.3).
- K. Conrad, *Splitting fields*, expository note, [kconrad.math.uconn.edu][Conrad SF]. Used:
  Theorem 3.1, p. 3 (extension of an isomorphism `σ : K → K'` to splitting fields, 1.1).
- K. Conrad, *Galois groups as permutation groups*, expository note,
  [kconrad.math.uconn.edu][Conrad GP]. Used: Theorem 3.2, p. 4 (irreducible of prime degree `p`
  over `ℚ` with all but two roots real has group `S_p`, 5.4).
- P. Stevenhagen and H. W. Lenstra, Jr., *Chebotarëv and his density theorem*, Math.
  Intelligencer 18 (1996), no. 2, 26–37; preprint version of 23 March 1995,
  [math.leidenuniv.nl][SL], whose page numbers are used. Used: §3, Theorem of Frobenius,
  p. 11 (the density of the primes with a given decomposition type of a monic separable
  `f ∈ ℤ[X]` is the proportion of the Galois group with that cycle pattern, 7.2).

The Cardano and Ferrari formulas of Layer 4, the Lagrange resolvents of 2.1 and the
ruler-and-compass definition of 6.1 for points of the plane have no open account cited here;
Layer 4 and the identities of 2.1 other than the inversion are proved in `Suggested.lean`.

[Milne FT]: https://www.jmilne.org/math/CourseNotes/FT.pdf
[Conrad SF]: https://kconrad.math.uconn.edu/blurbs/galoistheory/splittingfields.pdf
[Conrad GP]: https://kconrad.math.uconn.edu/blurbs/galoistheory/galoisaspermgp.pdf
[SL]: https://www.math.leidenuniv.nl/~hwl/papers/cheb.pdf

[Galois groups of polynomials]: ../../Completed/PolynomialGaloisGroups/README.md
[Galois groups of polynomials, part III]: ../PolynomialGaloisGroupsPartIII/README.md
[ClassicalArithmeticCompletion]: ../ClassicalArithmeticCompletion/README.md
[Chebotarev]: ../../Completed/Chebotarev/README.md
[Number field arithmetic]: ../../Completed/NumberFieldArithmetic/README.md
[Inverse Galois]: ../InverseGaloisAndArithmeticFundamentalGroups/README.md
[Local Galois groups]: ../../Completed/LocalGaloisGroups/README.md
[Arithmetic dynamics]: ../ArithmeticDynamics/README.md
[Multiquadratic]: ../../Completed/Multiquadratic/README.md
[Reflection invariant theory]: ../ReflectionInvariantTheory/README.md
[PolynomialsOverFiniteFields]: ../PolynomialsOverFiniteFields/README.md
[SymmetricPolynomialsAndBinaryForms]: ../SymmetricPolynomialsAndBinaryForms/README.md
