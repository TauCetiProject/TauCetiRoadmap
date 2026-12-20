# Roadmap: Bell polynomials and Riordan arrays

**Summary.** Over a commutative ring `R`, the Riordan array `(d, h)` of two power series is the
infinite matrix with entries `[tⁿ] d hᵏ`. When `h(0) = 0` it is lower triangular, and the
fundamental theorem `∑ₖ d_{n,k} aₖ = [tⁿ] d A(h)` holds for every power series `A = ∑ aₖ tᵏ`.
The product of `(d, h)` and `(e, g)` is `(d · e(h), g(h))`. The pairs with `d(0)` a unit, `h(0) = 0`
and `h'(0)` a unit form the Riordan group, the semidirect product of the units of `R⟦t⟧` by the
opposite of Tau Ceti's composition group of formal coordinates. Its inverse is
`(d, h)⁻¹ = (1/d(h̄), h̄)`, and its matrices multiply as the group does. The group's truncations to
`N × N` blocks are homomorphisms. It has the Appell subgroup `(d, t)` and the Lagrange subgroup
`(1, h)`, the latter isomorphic to the composition group through `h ↦ (1, h̄)`.

A lower triangular matrix with unit diagonal is a Riordan array if and only if it has an
`A`-sequence, `d_{n+1,k+1} = ∑ⱼ aⱼ d_{n,k+j}`. Such a matrix always has exactly one `Z`-sequence,
`d_{n+1,0} = ∑ⱼ zⱼ d_{n,j}`. For an element of the group these generate the series with
`h = t A(h)`, `A = t/h̄` and `d (1 − t Z(h)) = d(0)`.

Over a commutative semiring, the partial Bell polynomial `B_{n,k}(x₁, x₂, …)` is the sum over the
partitions of an `n`-element set into `k` blocks of `∏ x_{|B|}`. This roadmap proves:

- Mathlib's closed form `Multiset.bell` counts the set partitions with prescribed block sizes.
- From that count follows the multinomial formula, and, with the fibre decomposition of
  [StirlingLahAndBellNumbers], the number of maps with prescribed fibre sizes: for `∑ⱼ j aⱼ = n` and
  `k = ∑ⱼ aⱼ`, there are `m(m − 1)⋯(m − k + 1) n!/∏ⱼ ((j!)^{aⱼ} aⱼ!)` maps from an `n`-element set
  to an `m`-element set with exactly `aⱼ` fibres of size `j` for every `j ≥ 1`.
- `B_{n,k}` is homogeneous of degree `k` and of weight `n`.
- It satisfies the scaling law and the recurrence
  `B_{n+1,k+1} = ∑ᵣ (n choose r) x_{r+1} B_{n−r,k}`.
- The complete Bell polynomials `Yₙ = ∑ₖ B_{n,k}` are binomial convolutions in their variables.

Over every commutative ring it proves the following, with `gₘ = m! [tᵐ] g`:

- `n! [tⁿ] gᵏ = k! B_{n,k}(g₁, g₂, …)` for `g(0) = 0`.
- The Faà di Bruno formula `hₙ = ∑ₖ fₖ B_{n,k}(g₁, g₂, …)` for `h = f(g)` and `g(0) = 0`.
- The multiplicativity `B(f ∘ g) = B(g) B(f)` of the Bell matrices.

Over a commutative `ℚ`-algebra it proves the inverse moment–cumulant formula: for `μ₀ = 1`,
`κ₀ = 0`, the moment sequence has exponential generating function `exp K` exactly when
`κₙ = ∑ₖ (−1)^(k−1) (k − 1)! B_{n,k}(μ₁, μ₂, …)` for every `n ≥ 1`.

The exponential Riordan array `[g, f]`, with entries `n!/k! [tⁿ] g fᵏ`, is the factorial
conjugate of `(g, f)`. It carries the same group law, so the Riordan group acts a second time by
exponential matrices. Pascal's triangle is `[eᵗ, t]`, the Stirling numbers of the second and
of the first kind are the arrays `[1, eᵗ − 1]` and `[1, log(1/(1 − t))]`, and for `g(0) = 0` the
Bell matrix `[1, g]` has the entries `B_{n,k}(g₁, g₂, …)`. The signed Stirling array
`[1, log(1 + t)]` and the Lah array `[1, t/(1 − t)]` are stated in prose (6.4), over the numbers of
[StirlingLahAndBellNumbers].

## Conventions

- **Series.** `R⟦X⟧` is Mathlib's power series ring, written in the variable `t` in prose;
  `[tⁿ] f` is `coeff n f` and `f(0)` is `constantCoeff f`. `A(h)` is `A.subst h`, Mathlib's
  substitution, used only for `h` with `h(0) = 0`. `h̄` is the compositional inverse
  `PowerSeries.substInvOfIsUnit h`, for `h(0) = 0` and `h'(0) = [t¹] h` a unit.
- **Coefficient rings.** `R` is a commutative ring (Riordan arrays, the Riordan group, powers, Faà
  di Bruno, Bell matrices), `A` a commutative `ℚ`-algebra (exponential Riordan arrays, cumulants,
  egf identities), and Bell polynomials live over a commutative semiring. Each identity is stated
  over the most general ring its route allows. In the fundamental theorems (1.2, 6.2) and for
  `A`-sequences (Layer 3, 6.3), `A` denotes instead a power series.
- **Matrices.** Infinite matrices are `Matrix ℕ ℕ R`. The product of lower triangular matrices is
  written with finite sums `∑ j ∈ range (n + 1)`, because `Matrix ℕ ℕ R` has no multiplication.
  Truncations are `Matrix.submatrix` along `Fin.val`.
- **Riordan group.** `RiordanGroup R` is the semidirect product
  `R⟦X⟧ˣ ⋊[riordanAction R] (TauCeti.FormalCoordinate R)ᵐᵒᵖ`. In Tau Ceti the product `φ * ψ` of
  formal coordinates is the composite `φ(ψ)`, so the opposite group makes
  `(d, h)(e, g) = (d · e(h), g(h))` hold with the semidirect product's multiplication.
  `RiordanGroup.d` and `RiordanGroup.h` are the two components as power series.
- **Bell polynomials.** `MvPolynomial.partialBell R n k` and `MvPolynomial.completeBell R n` are
  polynomials in the variables `X m = xₘ` of `MvPolynomial ℕ R`; the variable `X 0` never occurs.
  For a power series `g`, `B_{n,k}(g)` abbreviates the evaluation at `xₘ = m! [tᵐ] g`, the
  exponential coefficients of `g`; `g(0)` does not enter.
- **Exponential generating functions.** `egf a = ∑ aₙ tⁿ/n!` is the exponential generating
  function of [ExponentialFormulaAndLabelledStructures] 1.1. The name `egf` refers to the verbatim
  local copy in `Suggested.lean`, which also copies that section's block-product sum.
- **Junk values.** `riordanArray d h` and `expRiordanArray g f` are defined for all series; with
  `h(0) ≠ 0` they need not be lower triangular (the negative control of 1.1), and every theorem
  that needs `h(0) = 0` states it. Where a statement contains `A.subst h`, `h(0) = 0` is a
  hypothesis or follows from one; Mathlib's substitution is unspecified when the constant
  coefficient is not nilpotent, and no statement here depends on such a value.

## Layer 1: Riordan arrays

### 1.1 The array `(d, h)`

*Needs:* Mathlib `PowerSeries.coeff_mul`, `PowerSeries.X_pow_dvd_iff`.

**Definition** (`riordanArray`): `riordanArray d h n k = [tⁿ] d hᵏ` (Shapiro et al.,
Definition 3.1, p. 47).

- **Lower triangular** (`riordanArray_eq_zero_of_lt`, proved API): if `h(0) = 0` and `n < k`, then
  `d_{n,k} = 0`.
- **Column zero** (`riordanArray_zero_right`, proved API): `d_{n,0} = [tⁿ] d`.
- **Diagonal** (`riordanArray_self`): if `h(0) = 0`, then `d_{n,n} = d(0) h'(0)ⁿ`.

*Proof route.* `h(0) = 0` makes `tᵏ` divide `hᵏ` (`PowerSeries.X_pow_dvd_iff`), so
`[tⁿ] d hᵏ = 0` for `n < k`. At `n = k` only the product of the constant term of `d` and the
leading term `h'(0)ᵏ tᵏ` of `hᵏ` contributes (`PowerSeries.coeff_mul`).

**Checks.**
- `(2 + t, 3t + t²)` has diagonal `2, 6, 18, 54, 162` (`d(0) h'(0)ⁿ` for `n ≤ 4`).
- At `n = k = 0` every array has entry `d(0)`.
- Column 0 of `(d, 0)` is the coefficient sequence of `d`, and all its other columns vanish.
- Negative control: `(1, 1 + t)`, with `h(0) ≠ 0`, has entry `1` at `(0, 3)` and is not lower
  triangular.

### 1.2 The fundamental theorem and the product

*Needs:* 1.1; Mathlib `PowerSeries.subst`, `PowerSeries.coeff_subst_finite'`,
`PowerSeries.coeff_subst'`, `PowerSeries.subst_mul`, `PowerSeries.subst_pow`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`.

- **The fundamental theorem of Riordan arrays** (`sum_riordanArray_mul_coeff`): if `h(0) = 0`,
  then `∑_{k ≤ n} d_{n,k} aₖ = [tⁿ] d A(h)` for every `A = ∑ aₖ tᵏ` (Shapiro et al., Theorem 3.1,
  p. 50).
- **The product** (`sum_riordanArray_mul_riordanArray`): if `h(0) = 0`, then
  `∑_{j ≤ n} (d, h)_{n,j} (e, g)_{j,k} = (d · e(h), g(h))_{n,k}` (Shapiro et al., (3.1.2),
  p. 51). No hypothesis on `g` is needed.

*Proof route.* Write `[tⁿ] d A(h) = ∑_{i ≤ n} [tⁱ] d · [tⁿ⁻ⁱ] A(h)`. Expand
`[tⁿ⁻ⁱ] A(h) = ∑ₖ aₖ [tⁿ⁻ⁱ] hᵏ` (`PowerSeries.coeff_subst'`, a finite sum by
`PowerSeries.coeff_subst_finite'`), and exchange the finite sums. The terms with `k > n` vanish
by 1.1. For the product, column `k` of `(e, g)` has generating function `e gᵏ`, and the theorem
with `A = e gᵏ` gives `[tⁿ] d · e(h) · g(h)ᵏ` (`PowerSeries.subst_mul`, `PowerSeries.subst_pow`).

**Checks.**
- The fundamental theorem for five random triples `(d, h, A)` over `ℚ` with `h(0) = 0`, for
  `n ≤ 8`.
- The product law for five random quadruples, entries `n, k ≤ 8`.
- `d = 1`, `A = 1`: both sides are `[tⁿ] 1 = δₙ₀`, since `(1, h)` has column `0` equal to `δₙ₀`.
- Negative control: for `h = t + t²`, `g = t + t³`, entry `(4, 1)` of `(1, h)(1, g)` is `3`, that
  of `(1, g(h))` is `3`, and that of `(1, h(g))`, with the composite in the wrong order, is `2`.

### 1.3 Pascal's triangle

*Needs:* 1.1; Mathlib `PowerSeries.mk_one_pow_eq_mk_choose_add`.

- **Pascal** (`riordanArray_mk_one_X_mul_mk_one`): the array `(1/(1 − t), t/(1 − t))`, with
  `1/(1 − t)` written `PowerSeries.mk 1`, has entries `(n choose k)` (Shapiro et al., Example 3.2,
  p. 49).

*Proof route.* `(1/(1 − t)) (t/(1 − t))ᵏ = tᵏ (1/(1 − t))^(k+1)`, whose coefficient of `tⁿ` is
`(n choose k)` by `PowerSeries.mk_one_pow_eq_mk_choose_add`; both sides vanish for `n < k`.

**Checks.**
- Rows `0` to `5`: `1`; `1 1`; `1 2 1`; `1 3 3 1`; `1 4 6 4 1`; `1 5 10 10 5 1`.
- The Catalan array `(C, tC)`, with `C` the Catalan series, has rows `1`; `1 1`; `2 2 1`;
  `5 5 3 1`; `14 14 9 4 1`.
- Negative control: `(1/(1 − t), t)` is the all-ones lower triangle, not Pascal's: entry `(2, 1)`
  is `1`, not `2`.

### Dependencies

Mathlib only.

## Layer 2: the Riordan group

### 2.1 The group of pairs

*Needs:* 1.2; Mathlib `SemidirectProduct`, `PowerSeries.isUnit_iff_constantCoeff`,
`PowerSeries.substInvOfIsUnit`, `PowerSeries.subst_substInvOfIsUnit_left`; Tau Ceti
`TauCeti.FormalCoordinate`, `TauCeti.FormalCoordinate.substAlgEquiv`,
`TauCeti.FormalCoordinate.substAlgEquiv_mul`, `TauCeti.FormalCoordinate.substAlgEquivHom`,
`TauCeti.FormalCoordinate.subst_subst`, `TauCeti.FormalCoordinate.toPowerSeries_mul`,
`TauCeti.FormalCoordinate.toPowerSeries_inv`.

**Definitions.** `riordanAction R` lets a formal coordinate `h` act on the units of `R⟦X⟧` by
`d ↦ d(h)`, through `TauCeti.FormalCoordinate.substAlgEquiv`. `RiordanGroup R` is the semidirect
product. `RiordanGroup.d`, `RiordanGroup.h` are the components, and `RiordanGroup.mk d h` builds
`(d, h)` from `d(0)` a unit, `h(0) = 0` and `h'(0)` a unit.

- **Components** (`RiordanGroup.d_mk`, `RiordanGroup.h_mk`,
  `RiordanGroup.isUnit_constantCoeff_d`, `RiordanGroup.constantCoeff_h`,
  `RiordanGroup.isUnit_coeff_one_h`, `RiordanGroup.ext`, proved API): `mk` has components `d` and
  `h`, every element satisfies the three conditions, and an element is determined by its
  components.
- **Product law** (`RiordanGroup.d_mul`, `RiordanGroup.h_mul`, `RiordanGroup.d_one`,
  `RiordanGroup.h_one`, proved API): `(d, h)(e, g) = (d · e(h), g(h))` and the identity is
  `(1, t)` (Shapiro et al., (3.1.2), p. 51, and Theorem 3.2, p. 52).
- **Inverse** (`RiordanGroup.h_inv`, `RiordanGroup.d_inv_mul_subst`, proved API):
  `(d, h)⁻¹ = (d', h̄)` with `d' · d(h̄) = 1` (Shapiro et al., Theorem 3.8, p. 60).

The proved API lemmas of this section and of 1.1, 2.2, 2.3, 4.1, 4.3, 4.5, 6.1 and 6.3 are proved
in `Suggested.lean`, each by `rfl`, a structure field or a few lines from the definitions; they
are sanity statements of the definitions and are not targets. The proved corollaries of 2.2, 3.1
and 6.3 have complete proofs there from the product theorems of 1.2 and 6.2 and the functional
equation of 3.1, which are targets. Every other theorem that this README names as its own is a
target, stated in `Suggested.lean` with `sorry`.

*Proof route.* The action is the multiplicative part of the algebra automorphism
`TauCeti.FormalCoordinate.substAlgEquiv`. It is a homomorphism from the opposite group because
substitution is associative: `TauCeti.FormalCoordinate.substAlgEquiv_mul`, an antihomomorphism in
Tau Ceti, or directly `TauCeti.FormalCoordinate.subst_subst`. Tau Ceti bundles the automorphisms as
`TauCeti.FormalCoordinate.substAlgEquivHom`, a homomorphism into the opposite of the group of
algebra automorphisms; `riordanAction` is that map on units, with the opposite on the source. The
product law is the definition of the semidirect product's multiplication, read through
`TauCeti.FormalCoordinate.toPowerSeries_mul`. The inverse follows from
`TauCeti.FormalCoordinate.toPowerSeries_inv` and the product law.

**Checks.**
- `h = t + t²` has `h̄ = t − t² + 2t³ − 5t⁴ + 14t⁵ − ⋯`.
- `d = 2 + t − t²`, `h = t + t²`: `(d, h)(1/d(h̄), h̄)` is the identity matrix up to `n = 8`.
- The identity `(1, t)` has matrix the identity.
- `(d, t)(e, t) = (d e, t)`.
- `riordanAction` sends the unit `1/(1 − t)`, under `h = t + t²`, to `1/(1 − t − t²)`, with
  coefficients `1, 1, 2, 3, 5, 8, 13`.
- Negative control for `riordanAction`: the product `h · g` of the opposite group acts by
  `d ↦ d(g(h))`. For `d = 1 + t + t²`, `h = t + t²` and `g = t + t³`, `[t⁴] d(g(h)) = 6`, while the
  composite in the other order has `[t⁴] d(h(g)) = 5`.
- Negative control: with `1/d` in place of `1/d(h̄)`, entry `(2, 0)` of `(d, h)(1/d, h̄)` is
  `−1/2`, not `0`.

### 2.2 Matrices and truncations

*Needs:* 1.1, 1.2, 2.1; Mathlib `Matrix.submatrix`.

**Definition** (`RiordanGroup.toMatrix`): the Riordan array `(d, h)` of an element.

- **Matrix representation** (`RiordanGroup.toMatrix_mul`, proved corollary of 1.2;
  `RiordanGroup.toMatrix_one`, proved API): the matrix of a product is the product of the
  matrices, and the identity has the identity matrix.
- **Faithfulness** (`RiordanGroup.toMatrix_injective`): an element is determined by its matrix.
- **Truncation** (`RiordanGroup.submatrix_toMatrix_mul`, proved corollary of 1.2): the upper left
  `N × N` blocks multiply as the elements do, for every `N` (Shapiro et al., §3.3, pp. 63–64).

*Proof route.* The product is 1.2 with the product law of 2.1, and `(1, t)` has entries `δₙₖ`.
Column `0` is `d` and column `1` is `d h`; since `d` is a unit, `h` is recovered. Truncation: the
matrices are lower triangular, so for `n, k < N` the sum over `j ≤ n` is the sum over `j < N`.

**Checks.**
- The `4 × 4` truncations of a random pair multiply as the pair.
- `N = 0`: both sides are the empty matrix.
- The identity has the identity matrix in every truncation.
- Negative control: faithfulness needs `d(0)` a unit. Outside the group, the arrays `(0, h)` are
  zero for every `h`, so they do not determine `h`.

### 2.3 The Appell and Lagrange subgroups

*Needs:* 2.1, 2.2; Mathlib `SemidirectProduct.inl`, `SemidirectProduct.inr`,
`SemidirectProduct.rightHom`, `SemidirectProduct.range_inl_eq_ker_rightHom`,
`SemidirectProduct.inl_left_mul_inr_right`, `SemidirectProduct.inl_injective`,
`MonoidHom.normal_ker`, `MulEquiv.inv'`.

**Definitions** (`RiordanGroup.appellSubgroup`, `RiordanGroup.lagrangeSubgroup`,
`RiordanGroup.lagrangeHom`): the kernel of the projection to the second factor, the range of the
second factor, and `h ↦ (1, h̄)` from the formal coordinates.

- **Appell subgroup** (`RiordanGroup.mem_appellSubgroup`, `RiordanGroup.d_inl`,
  `RiordanGroup.h_inl`, `RiordanGroup.toMatrix_inl`, proved API): it consists of the `(d, t)`; the
  Appell element of a unit `u` is `(u, t)`, whose matrix is the Toeplitz matrix of `u` (Shapiro et
  al., §3.2, p. 58).
- **Lagrange subgroup** (`RiordanGroup.mem_lagrangeSubgroup`, `RiordanGroup.d_lagrangeHom`,
  `RiordanGroup.h_lagrangeHom`, `RiordanGroup.lagrangeHom_injective`,
  `RiordanGroup.range_lagrangeHom`, all proved API): it consists of the `(1, h)`. The map
  `h ↦ (1, h̄)` is an injective homomorphism onto it (Shapiro et al., §3.2, p. 59).

Corollaries in prose, each one step from Mathlib's semidirect product API:
- The Appell subgroup is normal (Shapiro et al., Theorem 3.6, p. 58), being a kernel
  (`MonoidHom.normal_ker`). It is isomorphic to `R⟦X⟧ˣ` through `SemidirectProduct.inl`
  (`SemidirectProduct.inl_injective`, `SemidirectProduct.range_inl_eq_ker_rightHom`).
- Every element factors as `(d, h) = (d, t)(1, h)` (Shapiro et al., Theorem 3.7, p. 59), by
  `SemidirectProduct.inl_left_mul_inr_right`.
- The Bell subgroup of Shapiro et al., the arrays `(g, tg)` with `g(0)` a unit, is a subgroup
  (Shapiro et al., p. 60): by the product law, `(g₁, tg₁)(g₂, tg₂) = (g₁ g₂(tg₁), tg₁ · g₂(tg₁))`.
  Every element factors as `(d, h) = (td/h, t)(h/t, h)`.

*Proof route.* Membership: the second component is the identity coordinate exactly when `h = t`;
an element lies in the range of `SemidirectProduct.inr` exactly when its first component is `1`.
The Toeplitz form is `[tⁿ] u tᵏ = [tⁿ⁻ᵏ] u`. `lagrangeHom` is `SemidirectProduct.inr` after
`MulEquiv.inv'`, so it is a homomorphism; its second component is `h̄` by
`TauCeti.FormalCoordinate.toPowerSeries_inv`.

**Checks.**
- The Appell matrix of `3 + t + 4t² + t³ + 5t⁴` has rows `3`; `1 3`; `4 1 3`; `1 4 1 3`;
  `5 1 4 1 3`.
- `(1 + 2t, t + 2t²)(1 − t², t − t³)` has `h = t d` (Bell subgroup closure).
- Negative control: `h ↦ (1, h)`, without the inverse, reverses products. By the product law
  `(1, h)(1, g) = (1, g(h))`, the composite `g ∘ h` rather than `h ∘ g`.

### Dependencies

Layer 1, Mathlib, Tau Ceti.

## Layer 3: `A`- and `Z`-sequences

### 3.1 The `A`-sequence of an element

*Needs:* 1.1, 1.2, 2.1; Mathlib `PowerSeries.subst_comp_subst_apply`,
`PowerSeries.subst_substInvOfIsUnit_left`, `PowerSeries.subst_substInvOfIsUnit_right`,
`PowerSeries.X_mul_cancel`; Tau Ceti `PowerSeries.subst_eq_iff_eq_subst_substInvOfIsUnit`.

**Definition** (`RiordanGroup.aSeries`): `A = (h/t)(h̄)`, the generating function of the
`A`-sequence.

- **Recurrence** (`riordanArray_succ_succ`): if `h = t A(h)` (which forces `h(0) = 0`), then
  `d_{n+1,k+1} = ∑_{j ≤ n} aⱼ d_{n,k+j}` (Shapiro et al., Theorem 4.1, p. 70).
- **Functional equation** (`RiordanGroup.h_eq_X_mul_subst_aSeries`): `h = t A(h)` (Shapiro et
  al., (4.1.2), p. 71).
- **Reversion** (`RiordanGroup.aSeries_mul_h_inv`, `RiordanGroup.constantCoeff_aSeries`):
  `A h̄ = t`, that is `A = t/h̄` (Shapiro et al., Theorem 4.3, p. 72), and `A(0) = h'(0)`.
- **Uniqueness** (`RiordanGroup.eq_aSeries_of_h_eq`, proved corollary of the functional
  equation): every `A'` with `h = t A'(h)` is `A`.

Remark (not a target). By the functional equation and the uniqueness clause of
[FormalLagrangeInversion] 4.1, `h` is the solution of `h = t A(h)` there, so the power corollary of
[FormalLagrangeInversion] 4.3 gives the entries of the Lagrange array `(1, h)`: for `1 ≤ k ≤ n`,
`n [tⁿ] hᵏ = k [tⁿ⁻ᵏ] Aⁿ`. Both results are owned there and not restated here.

*Proof route.* Recurrence: `[tⁿ⁺¹] d hᵏ · t A(h) = [tⁿ] d hᵏ A(h)`, and the fundamental theorem
1.2 for the array `(d hᵏ, h)` gives `∑ⱼ aⱼ [tⁿ] d h^(k+j)`. Functional equation:
`t A(h) = t · (h/t)(h̄(h)) = t · (h/t) = h` by associativity
(`PowerSeries.subst_comp_subst_apply`) and `PowerSeries.subst_substInvOfIsUnit_left`.
Reversion: `A h̄ = ((h/t) t)(h̄) = h(h̄) = t` (`PowerSeries.subst_substInvOfIsUnit_right`).
Uniqueness: cancel `t` (`PowerSeries.X_mul_cancel`), so `A(h) = A'(h) = G`. Since `h(0) = 0` and
`h'(0)` is a unit, `F(h) = G` holds exactly when `F = G(h̄)`
(`PowerSeries.subst_eq_iff_eq_subst_substInvOfIsUnit`); its forward direction gives `A = G(h̄)`
and `A' = G(h̄)`.

**Checks.**
- Pascal `(1/(1 − t), t/(1 − t))` has `A = 1 + t` and satisfies the recurrence for `n, k ≤ 7`.
- Catalan `(C, tC)` has `A = 1/(1 − t)` and satisfies the recurrence for `n, k ≤ 7`.
- `h = 3t + t²`: `A(0) = 3`.
- The identity `(1, t)` has `A = 1`.
- Lagrange entries: `n [tⁿ] hᵏ = k [tⁿ⁻ᵏ] Aⁿ` for `A = 1/(1 − t)`, `1 + t` and `2 + t − t³`,
  `1 ≤ k ≤ n ≤ 8`.
- Negative control: `h/t` itself is not the `A`-sequence; for Pascal it is `1/(1 − t)`, while
  `A = 1 + t`.

### 3.2 Rogers' characterization

*Needs:* 2.1, 2.2, 3.1; Mathlib `PowerSeries.substInvOfIsUnit`,
`PowerSeries.subst_substInvOfIsUnit_right`, `PowerSeries.coeff_one_substInvOfIsUnit`,
`PowerSeries.subst_mul`, `PowerSeries.isUnit_iff_constantCoeff`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`.

- **Rogers' theorem** (`exists_toMatrix_eq_iff_exists_aSequence`): a lower triangular matrix with
  unit diagonal is the matrix of an element of the Riordan group if and only if some sequence
  `(aⱼ)` gives `M_{n+1,k+1} = ∑_{j ≤ n} aⱼ M_{n,k+j}` for all `n, k` (Shapiro et al.,
  Theorem 4.1, p. 70).

*Proof route.* Forward: 3.1 with `aⱼ = [tʲ] A`. Backward: the diagonal entries satisfy
`M_{n+1,n+1} = a₀ M_{n,n}`, so `a₀` is a unit, and so is `A = ∑ aⱼ tʲ`
(`PowerSeries.isUnit_iff_constantCoeff`). Let `h` be the compositional inverse
`PowerSeries.substInvOfIsUnit` of `t A⁻¹`, whose linear coefficient is the unit `a₀⁻¹`. Then
`(t A⁻¹)(h) = t` (`PowerSeries.subst_substInvOfIsUnit_right`) reads `h · A⁻¹(h) = t`
(`PowerSeries.subst_mul`); multiplying by `A(h)` gives `h = t A(h)`, and `h'(0) = a₀`
(`PowerSeries.coeff_one_substInvOfIsUnit`); `h` has constant coefficient `0`, so it can be
substituted (`PowerSeries.HasSubst.of_constantCoeff_zero'`). Let `d` be column `0`. Then `(d, h)` is
in the group, its matrix satisfies the same recurrence by 3.1, and the recurrence with column `0`
determines every row from the previous one. The source's hypothesis `a₀ ≠ 0` on a nontrivial ring is
a consequence here, not a hypothesis.

**Checks.**
- The identity matrix has `A`-sequence `1, 0, 0, …`.
- Pascal and Catalan satisfy the recurrence with `1 + t` and `1/(1 − t)`.
- Negative control: without the unit diagonal the backward direction fails. The matrix with
  `M_{0,0} = 1` and every other entry `0` satisfies the recurrence with `a = 0`, but it is not the
  matrix of an element, whose diagonal entries are units.

### 3.3 The `Z`-sequence

*Needs:* 1.2, 2.2.

- **Existence and uniqueness** (`existsUnique_zSequence`): a matrix with unit diagonal has exactly
  one sequence `(zⱼ)` with `M_{n+1,0} = ∑_{j ≤ n} zⱼ M_{n,j}` (Shapiro et al.,
  Theorem 4.4, p. 74).
- **Column zero** (`RiordanGroup.d_mul_one_sub_X_mul_subst`): for the `Z`-sequence of an element,
  `d (1 − t Z(h)) = d(0)` (Shapiro et al., Theorem 4.5, p. 75).

*Proof route.* Row `n` of the defining equation determines `zₙ`, since `M_{n,n}` is a unit. Summing
`M_{n+1,0} tⁿ⁺¹` gives `d − d(0) = t ∑ⱼ zⱼ d hʲ = t d Z(h)`, using the fundamental theorem 1.2
column by column.

**Checks.**
- Pascal has `Z = 1`.
- Catalan has `Z = 1/(1 − t)`.
- `d = 2 + t − t²`, `h = t + t²`: `d (1 − t Z(h)) = 2` up to `t⁸`.
- The identity matrix has `Z = 0`.

### Dependencies

Layers 1–2, Mathlib, Tau Ceti. [FormalLagrangeInversion] 4.1 and 4.3 enter only the remark of 3.1,
not a target.

## Layer 4: partial and complete Bell polynomials

### 4.1 Partial Bell polynomials

*Needs:* Mathlib `Finpartition`, `MvPolynomial`.

**Definition** (`MvPolynomial.partialBell`): `B_{n,k}` is the sum over the partitions `P` of
`Fin n` with `k` parts of `∏_{B ∈ P} x_{|B|}` (Pitman, (1.7), p. 16).

- **Relabelling** (`MvPolynomial.sum_finpartition_prod_X_eq_partialBell`): the same sum over the
  partitions of any finite set `s` is `B_{|s|,k}`.
- **Boundary values** (`MvPolynomial.partialBell_zero_zero`, `MvPolynomial.partialBell_succ_zero`,
  `MvPolynomial.partialBell_eq_zero_of_lt`, proved API): `B_{0,0} = 1`, `B_{n+1,0} = 0` and
  `B_{n,k} = 0` for `n < k`.
- **First and last column** (`MvPolynomial.partialBell_one_right`,
  `MvPolynomial.partialBell_self`, proved API): `B_{n,1} = xₙ` for `n ≥ 1` and `B_{n,n} = x₁ⁿ`
  (Comtet, p. 135).
- **Variables** (`MvPolynomial.vars_partialBell`): `B_{n,k}` involves only `x₁, …, x_{n−k+1}`.
- **Coefficients** (`MvPolynomial.map_partialBell`, proved API): `B_{n,k}` commutes with ring
  homomorphisms of coefficients.

*Proof route.* Relabelling: an equivalence `s ≃ Fin |s|` maps partitions to partitions, preserving
block sizes; Tau Ceti has the pullback of a partition along a map, with its product over the parts,
in `TauCeti/Order/Partition/Finpartition.lean`. Boundary values: the only partition of the empty set
is `⊥` with no parts; a nonempty set has no partition with zero parts; `k` nonempty disjoint blocks
need `k` elements; the only partition into one block is `{s}`, and into `n` blocks is the discrete
one. Every block has size at least `1`, and a block of size `m` leaves `n − m` elements for `k − 1`
nonempty blocks, so `m ≤ n − k + 1`.

**Checks.**
- Table for `1 ≤ k ≤ n ≤ 5` agrees with Pitman, Table 1.1, p. 16.
- `B_{4,2} = 4x₁x₃ + 3x₂²`.
- `B_{5,3} = 10x₁²x₃ + 15x₁x₂²`.
- `B_{6,2}` involves exactly `x₁, …, x₅`.
- Negative control: `B_{0,1} = 0`, so `B_{n,1} = xₙ` needs `n ≥ 1` (`x₀` does not occur).

### 4.2 Block sizes and the multinomial formula

*Needs:* 4.1; StirlingLahAndBellNumbers §3.6; Mathlib `Multiset.bell`, `Multiset.bell_eq`,
`Nat.Partition`, `Fintype.card_embedding_eq`.

- **Partitions with given block sizes**
  (`Finpartition.card_filter_map_card_parts_eq_bell`): if `m` is a multiset of positive integers
  with sum `|s|`, the partitions of `s` whose multiset of block sizes is `m` number
  `Multiset.bell m`.
- **Multinomial formula** (`MvPolynomial.partialBell_eq_sum_partition`):
  `B_{n,k} = ∑_p (Multiset.bell p) ∏_{i ∈ p} xᵢ`, over the partitions `p` of `n` into `k` parts
  (Comtet, Theorem 3.3A, [3d]–[3e], p. 134; Charalambides, Definition 11.2, (11.2), p. 412).
- **Maps with given fibre sizes** (`card_fibreSizes_eq_descFactorial_mul_bell`): let `μ` be a
  multiset of `k` positive integers with sum `|N|`. The maps `N → X` whose nonempty fibres have the
  sizes `μ` number `m(m − 1)⋯(m − k + 1) · Multiset.bell μ`, where `m = |X|`. By `Multiset.bell_eq`
  this is `m(m − 1)⋯(m − k + 1) n!/∏ⱼ ((j!)^{aⱼ} aⱼ!)` for `n = |N|` and `aⱼ` the multiplicity of
  `j` in `μ` (Charalambides, pp. 340–343 <!-- UNVERIFIED -->).

*Proof route.* Counting: strong induction on `|s|`. The block containing a fixed element `b` has a
size `j ∈ m` and is chosen in `(|s| − 1 choose j − 1)` ways, and the rest is a partition of the
complement with sizes `m − {j}`. `Multiset.bell` satisfies the same recursion by its closed form
`Multiset.bell_eq`. Multinomial formula: group the partitions of `Fin n` by their multiset of
block sizes, a partition of `n`. Maps: by the profile refinement of [StirlingLahAndBellNumbers]
3.6 the maps correspond to the pairs of a partition of `N` with block sizes `μ` and an injection of
its `k` blocks into `X`. There are `Multiset.bell μ` partitions by the first target, and
`m(m − 1)⋯(m − k + 1)` injections for each (`Fintype.card_embedding_eq`).

**Checks.**
- `Multiset.bell {2, 2} = 3`: the three pairings of a `4`-element set.
- `Multiset.bell {1, 1, 2} = 6`: the six pairs of a `4`-element set.
- The count agrees with `Multiset.bell` for every block-size multiset with sum at most `7`.
- `n = 0`: the empty partition, with `Multiset.bell 0 = 1`, gives `B_{0,0} = 1`.
- Negative control: `m = {0}`, `s = ∅`: the sum is `0 = |s|`, but no partition has a block of
  size `0`, while `Multiset.bell {0} = 1`; the hypothesis `0 ∉ m` is needed.
- Maps, `n = 4`, `m = 3`: the fibre sizes `{4}`, `{3, 1}`, `{2, 2}`, `{2, 1, 1}` give
  `3·1 + 6·4 + 6·3 + 6·6 = 81 = 3⁴`.
- Maps, `n = m = 0`, `μ = 0`: one map. For `k > m` both sides are `0`.
- The count of maps holds for every `μ` with `n ≤ 6`, `m ≤ 4` (brute force).
- Negative control: without the factors `aⱼ!` the count for `{2, 2}` would be `6·6 = 36`, not `18`.

### 4.3 Homogeneity, weight and scaling

*Needs:* 4.1; Mathlib `MvPolynomial.IsHomogeneous`, `MvPolynomial.IsWeightedHomogeneous`,
`MvPolynomial.eval`.

- **Homogeneity** (`MvPolynomial.isHomogeneous_partialBell`, proved API): `B_{n,k}` is homogeneous
  of degree `k` (Comtet, Theorem 3.3A, p. 134).
- **Weight** (`MvPolynomial.isWeightedHomogeneous_partialBell`, proved API): with `xᵢ` of weight
  `i`, `B_{n,k}` is weighted homogeneous of weight `n` (Comtet, Theorem 3.3A, p. 134).
- **Scaling** (`MvPolynomial.eval_partialBell_mul_pow`, proved API):
  `B_{n,k}(ab x₁, ab² x₂, …) = aᵏ bⁿ B_{n,k}(x₁, x₂, …)` (Comtet, p. 135).

*Proof* (as in `Suggested.lean`). Each term `∏_{B ∈ P} x_{|B|}` is a monomial of degree `k` and
weight `∑ |B| = n`; scaling multiplies it by `∏_B a b^|B| = aᵏ bⁿ`.

**Checks.**
- Every monomial of `B_{n,k}` for `n ≤ 7` has degree `k` and weight `n`.
- `B_{5,2}((a bⁱ xᵢ)ᵢ) = a² b⁵ B_{5,2}(x)` symbolically.
- Negative control: scaling every `xᵢ` by the same `a b`, without the exponent `i`, fails. At
  `a = 1`, `b = 2` and all `xᵢ = 1` it gives `2² · 15 = 60`, not `2⁵ · 15 = 480`.
- Negative control: `a⁵ b²`, with the exponents exchanged, fails at `(5, 2)`.

### 4.4 The recurrence and powers of a series

*Needs:* 4.1; Mathlib `PowerSeries.map`, `MvPolynomial.map`, `MvPolynomial.map_injective`;
[ExponentialFormulaAndLabelledStructures] 1.1.

- **Recurrence** (`MvPolynomial.partialBell_succ_succ`):
  `B_{n+1,k+1} = ∑_{r ≤ n} (n choose r) x_{r+1} B_{n−r,k}` (Charalambides, Theorem 11.2(b),
  (11.11), pp. 414–415).
- **Powers** (`PowerSeries.factorial_mul_coeff_pow`): over every commutative ring, if `g(0) = 0`,
  then `n! [tⁿ] gᵏ = k! B_{n,k}(g)` (Comtet, [3a'], p. 133; Pitman, (1.10), p. 17).

Corollary in prose: over a commutative `ℚ`-algebra,
`∑_{n ≥ k} B_{n,k} tⁿ/n! = (∑_{m ≥ 1} xₘ tᵐ/m!)ᵏ/k!` (Comtet, [3a'], p. 133), the powers
headline over `MvPolynomial ℕ A`.

*Proof route.* Recurrence: remove the block of the last element of `Fin (n + 1)`. It has `r + 1`
elements for some `r ≤ n`, chosen with `r` others in `(n choose r)` ways. The remaining `n − r`
elements carry a partition into `k` blocks, which the relabelling of 4.1 turns into `B_{n−r,k}`.
Powers, by the universal case as in [FormalLagrangeInversion] 4.3: let `G = ∑_{m ≥ 1} yₘ tᵐ` over
`ℤ[y₁, y₂, …]`. Over `ℚ[y₁, y₂, …]`, a `ℚ`-algebra, the identity for `G` is the first conclusion
of [ExponentialFormulaAndLabelledStructures] 1.1 with the weights `c m = m! yₘ`, `c 0 = 0`. Both
sides have coefficients in `ℤ[y₁, y₂, …]`, which embeds in `ℚ[y₁, y₂, …]`
(`MvPolynomial.map_injective`), so the identity holds there. Specializing `yₘ ↦ [tᵐ] g`
(`PowerSeries.map`, with `MvPolynomial.map_partialBell` for the right side) gives it over `R`.

**Checks.**
- The set-partition definition agrees with the recurrence for `n, k ≤ 7`.
- `n = 0`: `B_{1,1} = x₁ B_{0,0} = x₁`.
- `k = 0`: `B_{n+1,1} = x_{n+1}`.
- Negative control: with `(n + 1 choose r)` in place of `(n choose r)`, `B_{3,2}` would be
  `4x₁x₂` instead of `3x₁x₂`.
- Powers: `g = t + t²`, `n = 3`, `k = 2`: `3! [t³] g² = 12 = 2! B_{3,2}(1, 2, 0, …)`.
- Powers: the identity holds for four random series with integer coefficients, `n, k ≤ 6`.
- Negative control: the powers headline needs `g(0) = 0`. For `g = 1 + t`, `1! [t¹] g² = 2`,
  while `2! B_{1,2}(g) = 0`.

### 4.5 Complete Bell polynomials

*Needs:* 4.1, 4.4; [ExponentialFormulaAndLabelledStructures] 1.1.

**Definition** (`MvPolynomial.completeBell`): `Yₙ = ∑_{k ≤ n} B_{n,k}` (Comtet, [3c], p. 134).

- **Block-product sums** (`MvPolynomial.eval_completeBell`, proved API): `Yₙ(c)` is the
  block-product sum of `c` of [ExponentialFormulaAndLabelledStructures] 1.1.
- **Binomial convolution** (`MvPolynomial.eval_completeBell_add`):
  `Yₙ(x + y) = ∑ₖ (n choose k) Yₖ(x) Y_{n−k}(y)`.

Corollaries in prose:
- Over a `ℚ`-algebra, `∑ₙ Yₙ tⁿ/n! = exp(∑_{m ≥ 1} xₘ tᵐ/m!)` (Comtet, [3b], p. 134). This is
  the second conclusion of [ExponentialFormulaAndLabelledStructures] 1.1 with
  `MvPolynomial.eval_completeBell`.
- `Y_{n+1} = ∑ₖ (n choose k) x_{k+1} Y_{n−k}` (Charalambides, Theorem 11.2(a), (11.10),
  pp. 414–415), the sum over `k` of 4.4. [ExponentialFormulaAndLabelledStructures] 1.2 at index
  `n + 1` is the same recurrence multiplied by `n + 1`, for block-product sums.

*Proof route.* `eval_completeBell`: the sum over `k` of the sums over partitions with `k` parts is
the sum over all partitions. Binomial convolution: expand each block factor `x_{|B|} + y_{|B|}`.
A choice of `x` or `y` per block is a set `S` (the union of the `x`-blocks) with a partition of `S`
and a partition of the complement. Grouping by `S` and applying the relabelling of 4.1 gives the
sum, with `(n choose k)` sets `S` of size `k`.

**Checks.**
- `Y₀, …, Y₄`: `1`, `x₁`, `x₁² + x₂`, `x₁³ + 3x₁x₂ + x₃`, `x₁⁴ + 6x₁²x₂ + 4x₁x₃ + 3x₂² + x₄`.
- `Yₙ(1, 1, …)` are the Bell numbers `1, 1, 2, 5, 15, 52, 203, 877`.
- The convolution and the recurrence hold symbolically for `n ≤ 6`.
- Negative control: `Y₂(x + y) = Y₂(x) + 2x₁y₁ + Y₂(y)`; without the coefficient
  `(2 choose 1) = 2` the right side misses one `x₁y₁`.

### Dependencies

Mathlib; [ExponentialFormulaAndLabelledStructures] 1.1; [StirlingLahAndBellNumbers] 3.6 for 4.2.

## Layer 5: Faà di Bruno, Bell matrices and cumulants

### 5.1 The Faà di Bruno formula

*Needs:* 4.4; Mathlib `PowerSeries.coeff_subst'`, `PowerSeries.coeff_subst_finite'`.

- **Faà di Bruno** (`PowerSeries.factorial_mul_coeff_subst`): over every commutative ring, if
  `g(0) = 0` and `h = f(g)`, then `n! [tⁿ] h = ∑_{k ≤ n} k! [tᵏ] f · B_{n,k}(g)`. In exponential
  coefficients this is `hₙ = ∑ₖ fₖ B_{n,k}(g₁, g₂, …)` (Comtet, Theorem 3.4A, [4c], p. 137;
  Charalambides, Theorem 11.4, (11.18), p. 420; Pitman, (1.11), p. 17).

*Proof route.* `[tⁿ] f(g) = ∑ₖ [tᵏ] f · [tⁿ] gᵏ` (`PowerSeries.coeff_subst'`; terms with `k > n`
vanish because `g(0) = 0`). Multiply by `n!` and apply the powers headline of 4.4 to each `k`.

**Checks.**
- Four random pairs `(f, g)` over `ℚ`, `n ≤ 7`.
- `f = eᵗ`, `g = eᵗ − 1`: `hₙ` are the Bell numbers `1, 1, 2, 5, 15, 52, 203, 877`.
- `n = 0`: `h₀ = f₀`, the term `k = 0` with `B_{0,0} = 1`.

### 5.2 The Bell matrix of a composite

*Needs:* 4.4, 5.1; Mathlib `PowerSeries.subst_pow`, `PowerSeries.substInvOfIsUnit`,
`PowerSeries.map_subst`, `PowerSeries.map`, `MvPolynomial.map_injective`.

- **Multiplicativity** (`PowerSeries.eval_partialBell_subst`): over every commutative ring, if
  `g(0) = 0` and `h = f(g)`, then
  `B_{n,k}(h) = ∑_{j ≤ n} B_{n,j}(g) B_{j,k}(f)`, so that `B(f ∘ g) = B(g) B(f)` for the matrices
  `B(g) = (B_{n,k}(g))` (Comtet, Theorem 3.7A, [7e], p. 145; Pitman, Exercise 1.2.4, p. 19).

Corollary in prose: if moreover `g'(0)` is a unit, `B(ḡ)` is the inverse of `B(g)` (Pitman,
Exercise 1.2.4, p. 19), by the theorem with `f = ḡ` (`PowerSeries.substInvOfIsUnit`) and
`B_{n,k}(t) = δₙₖ`.

*Proof route.* First replace `f` by `f₀ = f − f(0)`. Since `g(0) = 0`, `f(g)` and `f₀(g)`
differ only in the constant term, and `B_{n,k}` does not involve `x₀`, so neither side changes.
Then `k! B_{n,k}(h) = n! [tⁿ] f₀(g)ᵏ = n! [tⁿ] (f₀ᵏ)(g)` by 4.4 and `PowerSeries.subst_pow`. By
5.1 this is `∑ⱼ j! [tʲ] f₀ᵏ · B_{n,j}(g)`, and `j! [tʲ] f₀ᵏ = k! B_{j,k}(f₀)` by 4.4. So both sides
agree after multiplication by `k!`. To cancel `k!`, work in the universal case: `f` and `g` with
indeterminate coefficients over `ℤ[x₀, x₁, …; y₁, y₂, …]`, a domain of characteristic `0`. Then
specialize to `R` with `PowerSeries.map_subst` and `MvPolynomial.map_partialBell`, as in 4.4.

**Checks.**
- Three random pairs, `n, k ≤ 6`, and pairs with `f(0) = 5`.
- `B(eᵗ − 1) B(log(1 + t))` is the identity for `n, k ≤ 6`: this is Stirling orthogonality.
- Negative control: the product in the other order fails. For `f = t + t²`, `g = t + t³/2`,
  `B_{4,1}(h) = 24`, while `∑ⱼ B_{4,j}(f) B_{j,1}(g) = 36`.

### 5.3 Moments and cumulants

*Needs:* 4.4, 5.1; Mathlib `PowerSeries.exp`, `PowerSeries.log`, `PowerSeries.logOf`,
`PowerSeries.coeff_log`; Tau Ceti `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`.
For the prose corollaries only: 4.5; [ExponentialFormulaAndLabelledStructures] 1.1 (the forward
formula; the headline uses the local copy of its `egf`, and its formula only through 4.4);
[MobiusFunctionsOfLattices] 4.1 (the Möbius form).

- **Inverse moment–cumulant formula** (`egf_eq_subst_exp_iff`): over a commutative `ℚ`-algebra,
  for sequences with `μ₀ = 1` and `κ₀ = 0`, `egf μ = exp(egf κ)` if and only if
  `κₙ = ∑_{k=1}^{n} (−1)^(k−1) (k − 1)! B_{n,k}(μ₁, μ₂, …)` for every `n ≥ 1` (Pitman,
  Exercise 1.3.1, (1.30), p. 21; Charalambides, (11.22), p. 424, and Example 11.4, p. 426).

Corollaries in prose:
- **The forward formula** `μₙ = Yₙ(κ₁, …, κₙ)` (Pitman, (1.30), p. 21) is the second conclusion
  of [ExponentialFormulaAndLabelledStructures] 1.1 with `MvPolynomial.eval_completeBell`, and is
  not restated.
- **Möbius form.** `(−1)^(k−1) (k − 1)!` is the Möbius function of the partition lattice of a
  `k`-element set from the bottom to the top, [MobiusFunctionsOfLattices] 4.1. So, for `n ≥ 1`,
  `κₙ = ∑_π Möb(π, ⊤) ∏_{B ∈ π} μ_{|B|}` over the set partitions `π` of `Fin n`. At `n = 0` the
  right side is `Möb(⊥, ⊤) = 1`, while `κ₀ = 0`.
- **Additivity.** If `μ` and `ν` have cumulants `κ` and `λ`, the binomial convolution
  `∑ₖ (n choose k) μₖ ν_{n−k}` has cumulants `κ + λ`. This follows from the theorem and
  `exp(K + L) = exp K · exp L`, or from `MvPolynomial.eval_completeBell_add` with the forward
  formula.

*Proof route.* By Tau Ceti `exp` and `logOf` are inverse bijections between series with constant
term `0` and series with constant term `1` (`PowerSeries.subst_exp_logOf`,
`PowerSeries.logOf_subst_exp`). So `egf μ = exp(egf κ)` exactly when `egf κ = logOf(egf μ)`, the
logarithm `log(1 + t)` evaluated at `egf μ − 1`. 5.1 with `f = log(1 + t)` and `g = egf μ − 1`
gives the coefficients. Here `k! [tᵏ] log(1 + t) = (−1)^(k−1) (k − 1)!` for `k ≥ 1`
(`PowerSeries.coeff_log`), and the exponential coefficients of `g` are `μ₁, μ₂, …`. The forward
formula `μ = Y(κ)` is the exponential formula of [ExponentialFormulaAndLabelledStructures] 1.1; this
roadmap owns only the inverse formula and the equivalence.

**Checks.**
- Standard normal law, `μ = 1, 0, 1, 0, 3, 0, 15, 0`: `κ = 0, 0, 1, 0, 0, 0, 0, 0`, and
  `exp(t²/2)` returns `μ`.
- Exponential law `μₙ = n!`: `κₙ = (n − 1)!` for `n = 1, …, 7`.
- Poisson law of mean `1`, `μ` the Bell numbers: `κₙ = 1`.
- Two-point law `P(0) = P(1) = 1/2`: `κ₁, …, κ₆ = 1/2, 1/4, 0, −1/8, 0, 1/4`.
- Negative control: dropping `(k − 1)!` gives `1, 1, 1, −1, −19` for the exponential law.
- Negative control: `μ₀ = 2` with the normal higher moments still yields the normal `κ` by the
  formula, but `egf μ` has constant term `2 ≠ 1`, so `μ₀ = 1` is needed.

### 5.4 Special values

*Needs:* 4.1, 4.4; Mathlib `Nat.stirlingSecond`, `Nat.stirlingFirst`, `PowerSeries.exp`,
`PowerSeries.exp_pow_eq_rescale_exp`; [ExponentialFormulaAndLabelledStructures] 2.1;
[StirlingLahAndBellNumbers] 4.2, 6.1 and 6.4; [FormalLagrangeInversion] 7.2.

Targets in prose, each one step from a supplier with the powers headline of 4.4:
- `B_{n,k}(1, 1, 1, …) = S(n, k)` (Comtet, Theorem 3.3B, [3g], p. 135): each term of the
  definition is `1`, and [ExponentialFormulaAndLabelledStructures] 2.1 counts the partitions.
- `B_{n,k}(0!, 1!, 2!, …) = [n k]` (Comtet, [3i], p. 135): `g = log(1/(1 − t))`, with column
  generating functions from [StirlingLahAndBellNumbers] 4.2.
- `B_{n,k}(1!, 2!, 3!, …) = L(n, k)` (Comtet, [3h], p. 135): `g = t/(1 − t)`, with
  [StirlingLahAndBellNumbers] 6.4.
- `B_{n,k}(1, 2, 3, …) = (n choose k) kⁿ⁻ᵏ` (Comtet, [3i'], p. 135): `g = t eᵗ`, and
  `gᵏ = tᵏ e^(kt)` by `PowerSeries.exp_pow_eq_rescale_exp`.
- `B_{n,k}(1, 2, 9, 64, …) = (n choose k) k nⁿ⁻ᵏ⁻¹` for `1 ≤ k ≤ n`, with `xₘ = mᵐ⁻¹`
  (Pitman, (1.56), p. 29): `g` is the tree function, with [FormalLagrangeInversion] 7.2.

**Checks.**
- All five identities for `n, k ≤ 7` (the last for `1 ≤ k ≤ n`).
- `B_{5,2}(1, 1, 1, …) = S(5, 2) = 15`.
- `B_{5,2}(0!, 1!, 2!, …) = [5 2] = 50`.
- `B_{4,2}(1!, 2!, 3!, …) = L(4, 2) = 36`.
- `B_{4,2}(1, 2, 3, …) = 24`, the idempotent maps counted by `(n choose k) kⁿ⁻ᵏ`.
- `B_{4,2}(1, 2, 9, 64, …) = 48`, the rooted forests counted by `(n choose k) k nⁿ⁻ᵏ⁻¹`.
- Comtet, [3n'], p. 136: `B_{6,3}(0, x₂, 0, …) = 15 x₂³`.
- Negative control: the Lah value is not `(n − 1 choose k − 1)` alone; at `(4, 2)` that is `3`,
  and the factor `n!/k! = 12` gives `36`.

### Dependencies

Layer 4; [ExponentialFormulaAndLabelledStructures] 1.1 and 2.1, [MobiusFunctionsOfLattices] 4.1,
[StirlingLahAndBellNumbers] 4.2, 6.1 and 6.4, [FormalLagrangeInversion] 7.2 (the prose
corollaries of 5.3 and the special values of 5.4 only). Beyond Layer 4, the headlines of 5.1, 5.2
and 5.3 need only Mathlib and Tau Ceti.

## Layer 6: exponential Riordan arrays

### 6.1 The array `[g, f]`

*Needs:* 1.1; [ExponentialFormulaAndLabelledStructures] 1.1.

**Definition** (`expRiordanArray`): `[g, f]_{n,k} = n!/k! [tⁿ] g fᵏ` over a commutative
`ℚ`-algebra (Shapiro et al., (6.1.1), p. 124).

- **Factorial conjugation** (`factorial_mul_expRiordanArray`, proved API):
  `k! [g, f]_{n,k} = n! (g, f)_{n,k}` (Shapiro et al., (6.1.5), p. 128, and Theorem 6.6, p. 134).
- **Columns** (`factorial_smul_egf_expRiordanArray`, proved API): column `k` has exponential
  generating function `g fᵏ/k!` (Shapiro et al., (6.1.1), p. 124).

*Proof route.* Both are the definition: `n!/k!` times `[tⁿ]`, and `egf` divides by `n!`.

**Checks.**
- `k! [g, f]_{n,k} = n! (g, f)_{n,k}` for four random pairs, `n, k ≤ 8`.
- `[1, t]` is the identity matrix.
- `[g, t]` has entries `(n choose k) (n − k)! [tⁿ⁻ᵏ] g`.
- Negative control: the ordinary array `(1, eᵗ − 1)` has entry `1` at `(3, 2)`, not `S(3, 2) = 3`
  (Shapiro et al., Example 3.4, pp. 49–50, with entries `k!/n! S(n, k)`).

### 6.2 The fundamental theorem and the product

*Needs:* 1.2, 6.1.

- **Fundamental theorem** (`sum_expRiordanArray_mul`): if `f(0) = 0`, then
  `∑_{k ≤ n} [g, f]_{n,k} aₖ = n! [tⁿ] g · (egf a)(f)` (Shapiro et al., (6.1.2), p. 125).
- **Product** (`sum_expRiordanArray_mul_expRiordanArray`): if `f(0) = 0`, then
  `[g, f] [e, l] = [g · e(f), l(f)]` (Shapiro et al., p. 125).

Corollary in prose: the row polynomials `∑ₖ [g, f]_{n,k} yᵏ` have exponential generating
function `g e^(y f)`, from the theorem with `aₖ = yᵏ` and `egf a = e^(yt)` over the
`ℚ`-algebra `A[y]`.

*Proof route.* The fundamental theorem 1.2 with `A = egf a`, after multiplying by `n!`. The
product follows from it as in 1.2, or from the conjugation of 6.1 and the product of 1.2.

**Checks.**
- The fundamental theorem and the product law for random data, `n, k ≤ 8`.
- Row polynomials of `[1, eᵗ − 1]`: `1`, `y`, `y² + y`, `y³ + 3y² + y`, `y⁴ + 6y³ + 7y² + y`.
- `[1, t/(1 − t)]² = [1, t/(1 − 2t)]`: both have `24` at `(3, 1)`.

### 6.3 The exponential Riordan group

*Needs:* 2.1, 2.2, 6.1, 6.2; 3.1 for the corollary on the exponential `A`-sequence.

**Definition** (`RiordanGroup.toExpMatrix`): the exponential matrix `[d, h]` of `(d, h)`.

- **Representation** (`RiordanGroup.toExpMatrix_mul`, proved corollary of 6.2;
  `RiordanGroup.toExpMatrix_one`, proved API): the exponential matrix of a product is the product
  of the exponential matrices, and the identity has the identity matrix (Shapiro et al., p. 125).
- **Faithfulness** (`RiordanGroup.toExpMatrix_injective`): an element is determined by its
  exponential matrix.

Corollaries in prose:
- The truncations of exponential matrices multiply as the elements do, as in 2.2.
- **The exponential `A`-sequence.** With `A = t/h̄` of 3.1, `[d, h]_{n+1,k+1}` equals
  `(n + 1)/(k + 1) ∑ⱼ (k + j choose j) j! aⱼ [d, h]_{n,k+j}` (Shapiro et al., Corollary 6.2,
  (6.2.16), p. 137). This is 3.1 transported by the conjugation of 6.1.

*Proof route.* 6.2 with the product law of 2.1. Faithfulness: the conjugation of 6.1 with
invertible factorials reduces to 2.2.

**Checks.**
- `[1, eᵗ − 1]` has `A = t/log(1 + t) = 1 + t/2 − t²/12 + t³/24 − 19t⁴/720 + ⋯`.
- The entries of `[1, eᵗ − 1]` satisfy (6.2.16) with this `A` for `n, k ≤ 7`.
- Negative control: the same entries fail the ordinary recurrence of 3.1 with this `A`.
- `[1, t]` is the identity of the exponential representation.
- Product: for `x = (1 + t, t + t²)` and `y = (1 − t, t + t³)`, entry `(4, 1)` of `[x][y]` and of
  `[x y]` is `0`.
- Negative control: with the composite in the wrong order, `[d · e(h), h(g)]`, entry `(4, 1)` is
  `−24`. (At `(3, 1)` and `(4, 2)` the two orders agree, so `(4, 1)` is the entry to test.)
- `[2 + t, t + t²]` has column `0` equal to `2, 1, 0, …`, with exponential generating function
  `2 + t`.
- `[2 + t, t + t²]` has column `1` equal to `0, 2, 6, 6, 0, …`, with exponential generating
  function `2t + 3t² + t³`.
- Faithfulness: the quotient of these two exponential generating functions recovers `h = t + t²`.

### 6.4 Pascal, Stirling, Lah and Bell arrays

*Needs:* 4.4, 6.1; Mathlib `PowerSeries.coeff_exp`, `PowerSeries.logOf`, `Nat.stirlingSecond`,
`Nat.stirlingFirst`; [ExponentialFormulaAndLabelledStructures] 2.2; [StirlingLahAndBellNumbers] 4.2;
for the targets in prose [StirlingLahAndBellNumbers] 1.1, 1.4, 6.1 and 6.4.

- **Pascal** (`expRiordanArray_exp_X`): `[eᵗ, t]` has entries `(n choose k)` (Shapiro et al.,
  Example 6.1, p. 125).
- **Stirling arrays** (`expRiordanArray_one_exp_sub_one`, `expRiordanArray_one_logOf_mk_one`):
  `[1, eᵗ − 1]` has entries `S(n, k)` (Shapiro et al., p. 154), and `[1, log(1/(1 − t))]`, with
  `log(1/(1 − t))` written `PowerSeries.logOf (PowerSeries.mk 1)`, has entries `[n k]` (the
  unsigned form of the array `[1, log(1 + t)]` of Shapiro et al., pp. 153–154; route below).
- **Bell matrix** (`expRiordanArray_one_eq_eval_partialBell`): for `g(0) = 0`, `[1, g]` has
  entries `B_{n,k}(g)`.

Targets in prose, each one step from 6.1 and a supplier's column generating function:
- **Signed Stirling array.** `[1, log(1 + t)]` has entries `s(n, k)`, by [StirlingLahAndBellNumbers]
  4.2 and 1.1 (Shapiro et al., pp. 153–154). Orthogonality of the Stirling numbers,
  [StirlingLahAndBellNumbers] 1.4, is the product `[1, eᵗ − 1][1, log(1 + t)] = [1, t]`.
- **Lah array.** `[1, t/(1 − t)]` has entries `L(n, k)`, by [StirlingLahAndBellNumbers] 6.4
  (Shapiro et al., p. 170, for `[1, t/(t − 1)]`, entries `(−1)ᵏ L(n, k)`).
- **Bell matrices multiply.** The product law of 6.2 for `[1, g][1, f] = [1, f(g)]` is the
  multiplicativity of 5.2.

*Proof route.* Pascal: `n!/k! [tⁿ] eᵗ tᵏ = n!/(k! (n − k)!)` by `PowerSeries.coeff_exp`. Both sides
vanish for `n < k`. Stirling arrays: by the columns lemma of 6.1, column `k` of `[1, f]` has
exponential generating function `fᵏ/k!`. For `f = eᵗ − 1` this is the column generating function
of `S(n, k)` of [ExponentialFormulaAndLabelledStructures] 2.2, mapped from `ℚ` to the
`ℚ`-algebra, and for `f = log(1/(1 − t))` that of `[n k]` of [StirlingLahAndBellNumbers] 4.2;
compare coefficients and cancel `k!`. Bell matrix: `n! [tⁿ] gᵏ = k! B_{n,k}(g)` by the powers
theorem of 4.4; divide by `k!`.

**Checks.**
- `[eᵗ, t]` agrees with `(n choose k)` for `n, k ≤ 8`.
- `[1, eᵗ − 1]` agrees with `S` for `n, k ≤ 8`.
- `[1, log(1/(1 − t))]` agrees with `[n k]` for `n, k ≤ 8`.
- `[1, log(1 + t)]` agrees with `s` for `n, k ≤ 8`.
- `[1, t/(1 − t)]` agrees with `L` for `n, k ≤ 8`.
- Rows of the Lah array: `1`; `0 1`; `0 2 1`; `0 6 6 1`; `0 24 36 12 1`.
- `[1, eᵗ − 1][1, log(1 + t)]` is the identity up to `n = 8`.
- Bell matrix: `g = t + t²`, entry `(3, 2)`: `3!/2! [t³] g² = 6 = B_{3,2}(1, 2, 0, …)`.
- Negative control: the Bell matrix needs `g(0) = 0`. For `g = 1 + t`, entry `(1, 2)` of `[1, g]`
  is `1!/2! [t¹] g² = 1`, while `B_{1,2}(g) = 0`.
- Negative control: `(eᵗ, t)` as an ordinary array has entries `1/(n − k)!`, not `(n choose k)`;
  the factorial conjugation of 6.1 is needed.

### Dependencies

Layers 1–2, 4, and 3.1 for the corollary of 6.3 on the exponential `A`-sequence;
[ExponentialFormulaAndLabelledStructures] 1.1 and 2.2, [StirlingLahAndBellNumbers] 1.1, 1.4, 4.2,
6.1 and 6.4.

## Downstream consumers

- FiniteOperatorCalculus consumes 1.1 (triangularity and the diagonal), 2.1 and 2.3 (the Riordan
  group with its product law, and the Appell and Lagrange subgroups; it carries verbatim copies
  of their definitions), 6.1 (the exponential array, copied), 6.2 (the fundamental theorem with
  its row-polynomial corollary, and the product), 6.3 (the exponential representation and its
  faithfulness) and 6.4 (the Stirling arrays of both kinds and the Lah array, as instances of its
  connection constants). There the row polynomials of `[g, f]` are the Sheffer sequence of the delta
  operator `f̄(D)`, and umbral composition is the product of 6.3.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved. `Suggested.lean` states every result that the Summary lists as proved,
and the API that carries a Lean name; it is not an exhaustive acceptance test. The targets in
prose are targets as well: the corollaries of 2.3, 4.4, 4.5, 5.2, 5.3, 6.2 and 6.3, the special
values of 5.4, and the signed Stirling array and the Lah array of 6.4.

Owned here:
- `riordanArray` with the fundamental theorem, the product and Pascal's triangle (Layer 1);
- `riordanAction`, `RiordanGroup` with its components, product, inverse, matrices and truncations,
  and the Appell and Lagrange subgroups with `lagrangeHom` (Layer 2);
- `RiordanGroup.aSeries`, the `A`-sequence recurrence, Rogers' theorem and the `Z`-sequence
  (Layer 3);
- `MvPolynomial.partialBell` with its API, the counting interpretation of `Multiset.bell`, the
  multinomial formula, the number of maps with given fibre sizes, homogeneity, weight, scaling and
  the recurrence, and
  `MvPolynomial.completeBell` with its binomial convolution (Layer 4);
- the Faà di Bruno formula, the multiplicativity of Bell matrices, the inverse moment–cumulant
  formula, and the special values of partial Bell polynomials (Layer 5);
- `expRiordanArray`, its conjugation, fundamental theorem and product, `toExpMatrix` and the
  exponential Riordan group, and the Pascal, Stirling, Lah and Bell arrays (Layer 6).

**Not owned here.**
- The exponential formula, its block-product sums, the exponential generating functions of the
  columns of `S(n, k)` and of the Bell numbers, and the count of partitions into `k` blocks are
  the roadmap [ExponentialFormulaAndLabelledStructures], 1.1–1.2 and 2.1–2.2. In the form
  `μₙ = Yₙ(κ)`, the forward moment–cumulant formula is its 1.1; only the inverse formula and the
  equivalence of 5.3 are here. Over a commutative `ℚ`-algebra, the powers headline of 4.4,
  `PowerSeries.factorial_mul_coeff_pow`, is the first conclusion of 1.1 with
  `c m = m! [tᵐ] g` after unfolding `MvPolynomial.partialBell`; what is owned here is its
  extension to every commutative ring, by universal coefficients, not a restatement of 1.1.
- The Möbius function of the partition lattice is [MobiusFunctionsOfLattices] 4.1; 5.3 uses it only
  in a prose corollary.
- Lagrange inversion, the solution operator of `h = t A(h)` and the tree function are
  [FormalLagrangeInversion] 4.1, 4.3 and 7.2. Its Riordan form, the entries of Lagrange arrays, is
  [FormalLagrangeInversion] 4.3 read through 3.1 and is not restated.
- The signed Stirling numbers, the Lah numbers and their column generating functions are
  [StirlingLahAndBellNumbers] 1.1, 4.2, 6.1 and 6.4; the Stirling numbers of both kinds and the
  Bell numbers are Mathlib's (`Nat.stirlingFirst`, `Nat.stirlingSecond`, `Nat.bell`). Tau Ceti
  defines the Lah numbers by their recurrence, with the closed form, in
  `TauCeti/Combinatorics/Enumerative/Lah.lean`; this roadmap uses them only through the column
  generating function of [StirlingLahAndBellNumbers] 6.4, in prose targets.
- Sheffer sequences with their delta operators over a `ℚ`-algebra are
  [SpecialFunctionsOrthogonalPolynomialsGeneral] 10.3, which defines them by the generating
  function `f(t) exp(x u(t))` with `f(0) = 1`, `u(0) = 0` and `u'(0) = 1`, and characterizes them
  by the delta operator `ū(D)`. By the row-polynomial corollary of 6.2, over a nontrivial
  `ℚ`-algebra the row polynomials of `[g, f]` with `g(0) = 1`, `f(0) = 0` and `f'(0) = 1` are
  Sheffer for `g` and `f` in that sense; row `n` has degree `n`, since
  `[g, f]_{n,n} = g(0) f'(0)ⁿ = 1 ≠ 0`. Over the zero algebra every row is the zero polynomial, so
  the degree condition fails. This roadmap restates neither the definition nor the
  characterization.
- The Sheffer correspondence of exponential Riordan arrays with umbral composition, polynomials of
  binomial type and the umbral group are FiniteOperatorCalculus, Layers 3, 4 and 6, which consumes
  1.1, 2.1, 2.3 and 6.1–6.4.
- [SymbolicMethodAndCombinatorialClasses] 4.5 states the compositional formula
  `egf h = (egf f)(egf g)` for `h(n) = ∑_π f(|π|) ∏_{B ∈ π} g(|B|)` and `g(0) = 0` over a
  commutative `ℚ`-algebra, from the exponential formula. It is the sum over `k` of the Faà
  di Bruno formula of 5.1 with `B_{n,k}` unfolded by 4.1. The set-partition form with exponential
  generating functions is owned there; the form with Bell polynomials over every commutative ring
  is owned here.
- The analytic Faà di Bruno formula, for iterated derivatives of composites over normed fields as a
  sum over ordered set partitions, is Mathlib's. So are the moment and cumulant generating functions
  of real random variables. Free cumulants are [FreeProbability]. Layer 5 is formal and makes no
  probabilistic claim.
- Mathlib owns substitution, the compositional inverse `PowerSeries.substInvOfIsUnit`,
  semidirect products, `Multiset.bell` with its closed form, and set partitions (`Finpartition`).
  Tau Ceti owns the composition group `TauCeti.FormalCoordinate` and the inverse pair `exp`,
  `logOf`.
- Cumulants of laws on `ℝ` with finite moments are defined in
  [MathematicalStatisticsHigherOrderAndResampling] 4.1 by a recurrence in the moments. By that
  recurrence, its `κ₁, …, κₖ` are the formal cumulants of 5.3 of the moment sequence; Layer 5
  stays formal.
- The special values of 5.4 and the arrays of 6.4 are the targets that the downstream list of
  [StirlingLahAndBellNumbers] attributes to this roadmap. That roadmap consumes nothing from here.
- [StirlingLahAndBellNumbers] 4.1 turns column generating functions `k! ∑ₙ a(n, k) tⁿ/n! = Lᵏ`
  into the bivariate generating function `exp(yL)`. The row-polynomial corollary of 6.2 is its
  analogue for every `[g, f]`; the Stirling and Lah rows are its case `g = 1`.
- [ExponentialFormulaAndLabelledStructures] 1.2, `n h(n) = ∑ₖ (n choose k) k c(k) h(n − k)` for
  block-product sums, is at index `n + 1` the recurrence of the complete Bell polynomials of 4.5
  multiplied by `n + 1`; 4.5 restates it only in prose.

## Exact supplier contracts

### From Mathlib

- `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
  `PowerSeries.coeff_subst'`, `PowerSeries.coeff_subst_finite'`, `PowerSeries.subst_mul`,
  `PowerSeries.subst_pow`, `PowerSeries.subst_comp_subst_apply`, `PowerSeries.map_subst`:
  substitution and its naturality (Layers 1–3, 5).
- `PowerSeries.substInvOfIsUnit`, `PowerSeries.subst_substInvOfIsUnit_left`,
  `PowerSeries.subst_substInvOfIsUnit_right`, `PowerSeries.coeff_one_substInvOfIsUnit`: the
  compositional inverse for unit linear coefficient (2.1, 3.1, 3.2, 5.2).
- `PowerSeries.isUnit_iff_constantCoeff`, `PowerSeries.coeff_mul`, `PowerSeries.X_pow_dvd_iff`,
  `PowerSeries.X_mul_cancel`, `PowerSeries.mk_one_pow_eq_mk_choose_add`: units, products,
  cancellation of `t` and the powers of `1/(1 − t)` (1.1, 1.3, 2.1, 3.1).
- `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.exp_pow_eq_rescale_exp`,
  `PowerSeries.log`, `PowerSeries.coeff_log`, `PowerSeries.logOf`: exponential and logarithm (5.3,
  5.4, 6.4).
- `SemidirectProduct`, `SemidirectProduct.inl`, `SemidirectProduct.inr`,
  `SemidirectProduct.rightHom`, `SemidirectProduct.range_inl_eq_ker_rightHom`,
  `SemidirectProduct.inl_left_mul_inr_right`, `SemidirectProduct.inl_injective`,
  `MonoidHom.normal_ker`, `MulEquiv.inv'`: the group structure (Layer 2).
- `Matrix.submatrix`: truncations (2.2).
- `Finpartition`, `Nat.Partition`, `Multiset.bell`, `Multiset.bell_eq`: set partitions and
  their counts (Layer 4); `Fintype.card_embedding_eq`: the number of injections (4.2).
- `MvPolynomial.IsHomogeneous`, `MvPolynomial.IsWeightedHomogeneous`, `MvPolynomial.eval`:
  polynomials (Layer 4).
- `PowerSeries.map`, `MvPolynomial.map`, `MvPolynomial.map_injective`: the universal-coefficient
  route (4.4, 5.2).
- `Nat.stirlingFirst`, `Nat.stirlingSecond`, `Nat.bell`: values in 4.5, 5.4 and 6.4.

### From Tau Ceti

- `TauCeti.FormalCoordinate`, `TauCeti.FormalCoordinate.substAlgEquiv`,
  `TauCeti.FormalCoordinate.substAlgEquiv_mul`, `TauCeti.FormalCoordinate.substAlgEquivHom`,
  `TauCeti.FormalCoordinate.subst_subst`, `TauCeti.FormalCoordinate.toPowerSeries_mul`,
  `TauCeti.FormalCoordinate.toPowerSeries_inv`
  (`TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`): the group of series with zero constant
  term and unit linear coefficient under composition, `φ * ψ = φ(ψ)`, with its substitution
  automorphisms (Layer 2).
- `PowerSeries.subst_eq_iff_eq_subst_substInvOfIsUnit`
  (`TauCeti/RingTheory/PowerSeries/Subst/Inv.lean`): for `P(0) = 0` and `P'(0)` a unit,
  `f(P) = g` if and only if `f = g(P̄)` (3.1, the forward direction).
- `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`
  (`TauCeti/RingTheory/PowerSeries/Log/Basic.lean`): `exp` and `logOf` are inverse bijections
  between series with constant term `0` and constant term `1`, over a commutative `ℚ`-algebra
  (5.3; `Suggested.lean` uses both to reduce the headline to the coefficients of `logOf`).
- `TauCeti/Order/Partition/Finpartition.lean` (the pullback of a finite partition along a map and
  the product over its parts) is a route tool for the relabelling of 4.1; no statement uses it.

### From [ExponentialFormulaAndLabelledStructures]

- 1.1: the definitions of the exponential generating function and of the block-product sum
  (verbatim copies). The exponential formula: for weights `c` with `c 0 = 0`,
  `k! ∑_{P with k parts} ∏ c_{|B|} = n! [tⁿ] (egf c)ᵏ` for all `n, k`, and the block-product sums
  have exponential generating function `exp(egf c)`. Used in 4.4, 4.5, 5.3 (the forward formula,
  a prose corollary; the headline states its series with the copied `egf`) and 6.1 (the copied
  `egf`).
- 2.1: the number of partitions of an `n`-element set into `k` blocks is `S(n, k)` (5.4).
- 2.2: over `ℚ`, `k! egf S(·, k) = (eᵗ − 1)ᵏ` (6.4), to be mapped to a `ℚ`-algebra.

### From [MobiusFunctionsOfLattices]

- 4.1: the Möbius function of the lattice of partitions of a finite set,
  `Möb(σ, π) = ∏ (−1)^(k−1) (k − 1)!` over the blocks of `π`, with `k` the number of blocks of `σ`
  inside each block (5.3, prose corollary only).

### From [FormalLagrangeInversion]

- 4.1: the solution operator of `f = t φ(f)` over a commutative ring, with existence and
  uniqueness (3.1, remark only).
- 4.3: the Lagrange inversion formula `n [tⁿ] H(f) = [tⁿ⁻¹] H′ φⁿ` for `n ≥ 1`, with its power
  corollary (3.1, remark only).
- 7.2: the tree function `T = t e^T` with `n [tⁿ] Tᵏ = k nⁿ⁻ᵏ/(n − k)!` for `k ≤ n` (5.4).

### From [StirlingLahAndBellNumbers]

- 3.6: the bijection from the maps `N → X` with fibre sizes `μ` onto the pairs of a partition of `N`
  with block sizes `μ` and an injection of its blocks into `X` (4.2).
- 1.1: the signed Stirling numbers of the first kind `s(n, k) = (−1)^(n−k) [n k]` (6.4, prose).
- 1.4: orthogonality of the Stirling numbers (6.4, prose).
- 4.2: `k! egf [· k] = (log(1/(1 − t)))ᵏ` and `k! egf s(·, k) = (log(1 + t))ᵏ` (5.4, 6.4).
- 6.1: the Lah numbers `L(n, k)` in `ℕ` (5.4, 6.4, prose).
- 6.4: `k! egf L(·, k) = (t/(1 − t))ᵏ` (5.4, 6.4, prose).

## Beyond this roadmap

- **Generalized Riordan arrays** with respect to a sequence `(cₙ)` of nonzero constants, with
  entries `(cₙ/cₖ) [tⁿ] g fᵏ`, and double Riordan arrays (Shapiro et al., §§6.2 and 6.5). The
  ordinary and exponential arrays are the cases `cₙ = 1` and `cₙ = n!` of the former.
- **Production matrices** and the characterization of exponential Riordan arrays by them
  (Shapiro et al., Theorem 6.1, p. 126, and Theorem 6.2, p. 128).
- **The Riordan group as a Lie group** over `ℝ` or `ℂ` (Shapiro et al., §3.3, p. 64, a remark)
  and pseudo-involutions in the Riordan group (Shapiro et al., Exercise 3.7, p. 66).
- **Ordinary Bell polynomials** and Bell polynomials with respect to a reference sequence
  (Comtet, [3o]–[3p'], pp. 136–137), and the potential and logarithmic partition polynomials of
  Charalambides, §§11.3–11.5, beyond the logarithmic case used in 5.3.

## Prior formalization

- [lean-COMB](https://github.com/bjbraams/lean-COMB) (Apache-2.0), by the author of this
  roadmap, at commit 8341dcc, proves without `sorry` most of this roadmap in other forms, written
  to its own statements and cited here as a source, not as the specification:
  - COMB/RiordanArray/Basic.lean: riordanArray with sum_riordanArray_mul_coeff and
    sum_riordanArray_mul_riordanArray; riordanAction and RiordanGroup as the same semidirect
    product, with d, h, mk', d_mul, h_mul, h_inv, d_inv_mul_subst, toArray (with toArray_mul,
    toArray_one in entrywise form, and toArray_injective) and the subgroups appellSubgroup and
    lagrangeSubgroup with the isomorphisms appellEquiv and lagrangeEquiv. Truncations and
    Pascal's triangle as an ordinary array are not there.
  - COMB/RiordanArray/ASequence.lean: riordanArray_succ_succ,
    exists_toArray_eq_iff_exists_aSequence (over a nontrivial ring, with `a₀ ≠ 0`),
    RiordanGroup.h_eq_X_mul_subst_of_aSequence, zSequence_iff, RiordanGroup.existsUnique_zSequence
    (for the matrix of a group element, where 3.3 has any matrix with unit diagonal) and
    d_mul_one_sub_X_mul_subst_of_zSequence. The series `A = t/h̄` is not named there.
  - COMB/RiordanArray/Exponential.lean: expRiordanArray with expRiordanArray_eq,
    sum_expRiordanArray_mul, sum_expRiordanArray_mul_expRiordanArray, toExpArray with
    toExpArray_mul, toExpArray_one and toExpArray_injective, and the arrays expRiordanArray_exp_X,
    expRiordanArray_one_exp_sub_one, expRiordanArray_one_neg_rescale_log and
    expRiordanArray_one_X_mul_mk_one_eq_lahNumber.
  - COMB/RiordanArray/Sheffer.lean: egf_rowPolynomial_expRiordanArray, the row-polynomial
    corollary of 6.2 over a field of characteristic `0`, with the Sheffer correspondence that
    belongs to FiniteOperatorCalculus.
  - COMB/Bell/Polynomial.lean: partialBell defined by the recurrence of 4.4 rather than by set
    partitions, with partialBell_eq_sum_finpartition, partialBell_card_eq_sum_finpartition,
    partialBell_eq_sum_partition, isHomogeneous_partialBell, aeval_partialBell_mul_pow,
    aeval_one_partialBell, completeBell, completeBell_succ, mk_partialBell and mk_completeBell.
  - COMB/Bell/FaaDiBruno.lean, over `ℚ`-algebras where 4.4, 5.1 and 5.2 have every commutative ring:
    coeff_pow_eq_partialBell, factorial_mul_coeff_subst, aeval_partialBell_subst and bellMatrix on
    `Fin N`, bellMatrix_subst, moment_eq_aeval_completeBell and cumulant_eq_sum_partialBell (the
    inverse formula in one direction, without the equivalence of 5.3).

## References

Page numbers are those of the printed books named here; for Pitman they are those of the
Springer volume, not of the author's online lecture notes.

- L. Comtet, *Advanced Combinatorics*, revised and enlarged edition, Reidel, 1974. Used: §3.3,
  [3a]–[3a'], p. 133; [3b]–[3e] and Theorem 3.3A, p. 134; Theorem 3.3B, [3g]–[3i'], p. 135; [3n'],
  p. 136; Theorem 3.4A, [4c], p. 137; Theorem 3.7A, [7e], p. 145.
- Ch. A. Charalambides, *Enumerative Combinatorics*, Chapman & Hall/CRC, 2002. Used:
  Definition 11.2, (11.2), p. 412; Theorem 11.2, (11.10)–(11.11), pp. 414–415; Theorem 11.4,
  (11.18), p. 420; Definition 11.4, (11.22), p. 424; Example 11.4, p. 426.
- J. Pitman, *Combinatorial Stochastic Processes*, Lecture Notes in Mathematics 1875, Springer,
  2006. Used: (1.7) and Table 1.1, p. 16; (1.10)–(1.11), p. 17; Exercise 1.2.4, p. 19;
  Exercise 1.3.1, (1.30), p. 21; (1.56), p. 29.
- L. Shapiro, R. Sprugnoli, P. Barry, G.-S. Cheon, T.-X. He, D. Merlini and W. Wang, *The Riordan
  Group and Applications*, Springer Monographs in Mathematics, 2022. Used: Definition 3.1, p. 47;
  Example 3.2, p. 49; Example 3.4, pp. 49–50; Theorem 3.1, p. 50; (3.1.2), p. 51; Theorem 3.2,
  p. 52; §3.2, Theorem 3.6, p. 58; Theorem 3.7, p. 59; Theorem 3.8, p. 60; §3.3, pp. 63–64;
  Theorem 4.1, p. 70; (4.1.2), p. 71; Theorem 4.3, p. 72; Theorem 4.4, p. 74; Theorem 4.5, p. 75;
  (6.1.1), p. 124; (6.1.2) and Example 6.1, p. 125; Theorem 6.1, p. 126; (6.1.5) and Theorem 6.2,
  p. 128; Theorem 6.6, p. 134; Corollary 6.2, (6.2.16), p. 137; §6.4, pp. 153–154; p. 170.

[ExponentialFormulaAndLabelledStructures]:
  ../ExponentialFormulaAndLabelledStructures/README.md
[FreeProbability]: ../FreeProbability/README.md
[MathematicalStatisticsHigherOrderAndResampling]:
  ../MathematicalStatisticsHigherOrderAndResampling/README.md
[SpecialFunctionsOrthogonalPolynomialsGeneral]:
  ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[MobiusFunctionsOfLattices]: ../MobiusFunctionsOfLattices/README.md
[FormalLagrangeInversion]: ../FormalLagrangeInversion/README.md
[StirlingLahAndBellNumbers]: ../StirlingLahAndBellNumbers/README.md
[SymbolicMethodAndCombinatorialClasses]: ../SymbolicMethodAndCombinatorialClasses/README.md
