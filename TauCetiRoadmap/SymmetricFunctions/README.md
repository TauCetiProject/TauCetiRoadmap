# Roadmap: symmetric functions: bases and Cauchy kernels, skew functions, specializations, plethysm and quasisymmetric functions

**Summary.** The ring Λ of symmetric functions over a commutative ring R is the graded ring of
symmetric power series of bounded degree in countably many variables. RepresentationTheory/SchurWeyl
builds Λ with its Schur basis `s_λ`, the generators `e_r`, `h_r` and `p_r`, the Hall form for
which the Schur functions are orthonormal, the involution ω, the Hopf structure and the
Littlewood–Richardson rule. This roadmap
builds the rest of the classical theory on that ring: the monomial basis and the kernels relating
the bases, skew Schur functions, specializations, plethysm, and the quasisymmetric and
noncommutative symmetric functions.

The first main theorem is the Cauchy identity with the criterion for dual bases. For each n, the
element `Σ_(λ ⊢ n) s_λ ⊗ s_λ` of `Λⁿ ⊗ Λⁿ` equals `Σ_λ h_λ ⊗ m_λ`, and over a ℚ-algebra it equals
`Σ_λ p_λ ⊗ p_λ / z_λ`, where `m_λ` is the monomial symmetric function and `z_λ` is the order of
the centralizer of a permutation of cycle type λ. In two finite alphabets it is the degree-n part
of `∏_(i,j) (1 − x_i y_j)⁻¹`. Two families `u_λ`, `v_λ` in `Λⁿ` indexed by the partitions of n are
dual bases for the Hall form exactly when `Σ_λ u_λ ⊗ v_λ` is this element.

The second is the coproduct formula for Schur functions. With `s_(λ/μ)` the generating function of
the semistandard tableaux of the skew shape λ/μ, `Δ s_λ = Σ_μ s_μ ⊗ s_(λ/μ)`, and the Hall form
satisfies `⟨s_(λ/μ), f⟩ = ⟨s_λ, s_μ f⟩` for every f. The skew Jacobi–Trudi identity
`s_(λ/μ) = det(h_(λ_i − μ_j − i + j))` holds for every determinant size at least the number of rows
of λ.

The third is the hook-content formula. For a partition λ with at most n rows,
`s_λ(1, q, …, q^(n−1)) = q^(n(λ)) ∏_(u ∈ λ) (1 − q^(n + c(u))) / (1 − q^(h(u)))`. Here
`n(λ) = Σ_i (i − 1) λ_i`, the cell u in row i and column j has content `c(u) = j − i`, and `h(u)`
is its hook length. The identity is proved in `ℤ[q]` with the denominators cleared.

The fourth is the plethysm of symmetric functions. There is a unique operation `(f, g) ↦ f[g]` on
symmetric functions with integer coefficients such that `f ↦ f[g]` is a ring homomorphism for each
g, `g ↦ p_n[g]` is a ring homomorphism for each n, and `p_n[p_m] = p_(nm)`. With it Λ over ℤ is
the free special λ-ring on the generator `e_1`: for every element a of a special λ-ring A there
is exactly one homomorphism of λ-rings from Λ to A sending `e_1` to a, and it sends `e_n` to
`λⁿ(a)`.

The fifth is Gessel's expansion. For a skew shape λ/μ with n cells,
`s_(λ/μ) = Σ_T F_(Des(T))`, the sum over the standard tableaux T of shape λ/μ. Here `Des(T)` is the
set of i such that i + 1 lies in a lower row than i, and for a subset S of `{1, …, n − 1}` the
fundamental quasisymmetric function `F_S` is the sum of the monomials `x_(i_1) ⋯ x_(i_n)` over the
sequences `i_1 ≤ ⋯ ≤ i_n` with `i_k < i_(k+1)` whenever k is in S. With the hook-content formula
it gives `Σ_T q^(maj(T)) = q^(n(λ)) ∏_(k=1)^n (1 − q^k) / ∏_(u ∈ λ) (1 − q^(h(u)))`, the sum over
the standard tableaux of shape λ, where `maj(T)` is the sum of the descents of T.

The sixth is the plethysm of characters. The wreath product `Sₖ ≀ Sₘ` acts on m blocks of k
letters, permuting the letters inside each block and the blocks among themselves; inside `S_(km)`
it is the normalizer of the Young subgroup `Sₖ × ⋯ × Sₖ`. For representations σ of `Sₖ` and τ of
`Sₘ` with `k ≥ 1`, the representation `σ ≀ τ` of `Sₖ ≀ Sₘ` on `σ^(⊗m) ⊗ τ` has at `(f, v)` the
character `χ_τ(v) ∏_c χ_σ(g_c)`, the product over the cycles c of v with `g_c` the product of the
entries of f along c, and its induction to `S_(km)` has Frobenius characteristic
`(ch χ_τ)[ch χ_σ]`. Consequently, if f and g are nonnegative integer combinations of Schur
functions, so is `f[g]`.

RepresentationTheory/SchurWeyl provides the ring Λ with its Schur basis, Hall form, ω and Hopf
structure, the Littlewood–Richardson rule and the Frobenius characteristic; none of these is
rebuilt here. SchemeKTheoryOperations provides special λ-rings and Adams operations, in which the
plethysm of Layer 4 is evaluated. ArithmeticStatisticsPartIV provides the Gaussian binomial
coefficients that appear in the principal specializations of Layer 3.
LabelledPosetsAndRankSelection provides the decomposition of the order-preserving maps of a
labelled poset by linear extensions, which Layer 5 turns into an expansion in fundamental
quasisymmetric functions. Tau Ceti's wreath products and tensor-induced representations supply the
groups and representations of Layer 6.

Layer 1 builds the monomial, multiplicative and forgotten bases, the transition matrices, the
completion of Λ, the Cauchy kernels in finite and infinite alphabets, and the involution ω in
finitely many variables. Layer 2 builds the adjoints of multiplication, skew Schur functions, the
determinantal formulas and the descents of standard skew tableaux. Layer 3 builds the
specializations. Layer 4 builds the Adams operations, plethysm with its standard substitutions and
the plethystic exponential, the internal product and the cycle index. Layer 5 builds the
quasisymmetric functions with Gessel's expansion, the noncommutative symmetric functions and the
duality between the two. Layer 6 builds the wreath products `Sₖ ≀ Sₘ` inside `S_(km)`, the
representations `σ ≀ τ`, the Frobenius characteristic of a wreath-induced character and the Schur
positivity of plethysm.

## Conventions

- **The ring.** Λ over R is the stable ring `Λ_R` of SchurWeyl §7.5, the direct sum over n of its
  degree-n modules; `Λⁿ` denotes the degree-n summand. An element of `Λⁿ` is
  a family of symmetric homogeneous polynomials of degree n in `Fin d` variables, one for each d,
  compatible under setting the last variable to zero. No second carrier is introduced. A statement
  in finitely many variables is the image under the specialization of `Λ_R` to d variables, the
  algebra map to `MvPolynomial (Fin d) R` of SchurWeyl §7.5. The change of coefficients is the
  map from `Λ_R` to `Λ_S` attached to a ring homomorphism from R to S, which applies it to every
  coefficient. In Tau Ceti these are `TauCeti.SymmetricFunction R`, its summands
  `TauCeti.stableSymmetricSubmodule R n`, `TauCeti.SymmetricFunction.specialization R d` and
  `TauCeti.SymmetricFunction.map`; ω is `TauCeti.SymmetricFunction.omega`, the Hall form
  `TauCeti.SymmetricFunction.hallInner`, the Schur basis `TauCeti.SymmetricFunction.schurBasis` and
  the stable Frobenius characteristic of SchurWeyl §7.6 `TauCeti.stableFrobeniusCharacteristic`.
- **Finite alphabets.** `Λ_d` is the algebra `MvPolynomial.symmetricSubalgebra (Fin d) R` of
  symmetric polynomials in d variables.
- **Partitions and diagrams.** Partitions are `Nat.Partition n`, diagrams are `YoungDiagram`, the
  diagram of a partition is `YoungDiagram.ofPartition`, the transpose is `Nat.Partition.conjugate`
  on partitions and `YoungDiagram.transpose` on diagrams. Cells are zero-indexed pairs `(i, j)`
  with row i and column j, rows numbered downwards, and tableau entries start at 0. The formulas
  of the Summary index rows, columns and entries from 1, as in Macdonald. For a diagram λ, `s_λ`
  is the stable Schur function of SchurWeyl §7.5 at `TauCeti.shapePartition λ`, in degree `|λ|`.
  For diagrams `μ ≤ λ`, the skew shape λ/μ is a horizontal strip when
  `YoungDiagram.InterlacedBy λ μ` holds, a vertical strip when `YoungDiagram.IsVerticalStrip λ μ`
  holds and a rim hook when `YoungDiagram.IsRimHook λ μ` holds; all three take the outer diagram
  first.
- **Families indexed by partitions.** For `μ : Nat.Partition n`, the products `e_μ`, `h_μ`, `p_μ`
  are the products over the parts of μ, as in `MvPolynomial.esymmPart`, `hsymmPart`, `psumPart`. A
  basis of all of Λ is indexed by `Σ n, Nat.Partition n`, as the
  Schur basis of SchurWeyl §7.5 is.
- **Dominance.** `Nat.Partition.Dominates μ ν` reads "μ dominates ν".
- **Hall form.** The Hall form of `Λ_R` of SchurWeyl §7.5, bilinear and not sesquilinear, with
  `⟨s_λ, s_μ⟩ = δ_(λμ)` and different degrees orthogonal. On `Λⁿ ⊗ Λⁿ` and on `Λ ⊗ Λ` the form is
  the tensor square, `⟨a ⊗ b, c ⊗ d⟩ = ⟨a, c⟩ ⟨b, d⟩`.
- **Centralizer orders.** `z_μ = ∏_(j ≥ 1) j^(m_j) m_j!` with `m_j` the multiplicity of j in μ,
  `TauCeti.zPart`. The sign of a cycle type is `ε_μ = (−1)^(n − ℓ(μ))`.
- **Skew shapes.** A skew shape is a pair of diagrams `inner ≤ outer`, in that argument order, as
  in `TauCeti.SkewSemistandardYoungTableau inner outer`. The prose writes λ/μ for outer λ and
  inner μ.
- **Compositions.** Compositions are Mathlib's `Composition n`. The subset of `{1, …, n − 1}`
  attached to a composition `(a_1, …, a_k)` is `{a_1, a_1 + a_2, …, a_1 + ⋯ + a_(k−1)}`, the
  interior of `Composition.boundaries`. A composition β refines α when the subset of α is
  contained in that of β. The reverse `αʳ` reverses the parts, the complement `αᶜ` has the
  complementary subset, and the conjugate is `αᵗ = (αᶜ)ʳ`. Concatenation is `α · β`, and the
  near-concatenation `α ⊙ β` adds the last part of α to the first part of β; it is defined when
  both are nonempty.
- **Descents.** A standard tableau of a shape with n cells has entries `0, …, n − 1`, as
  `TauCeti.StandardYoungTableau` and the standard skew tableaux of SchurWeyl §7.1 do. Its
  zero-indexed descents are the `i < n − 1` such that the entry `i + 1` lies in a row strictly
  below the entry i. The descent d contributes the element `d + 1` to the subset of `{1, …, n − 1}`
  and `d + 1` to the major index (§2.6). A permutation w of `Fin n` has a descent at `i < n − 1`
  when `w i > w (i + 1)`.
- **q-integers.** `[m]_q = 1 + q + ⋯ + q^(m−1)` for a natural number m, so `[0]_q = 0`, and
  `[m]_q! = [1]_q ⋯ [m]_q`. The Gaussian binomial coefficient `[n k]_q` at an element q of a
  commutative semiring is that of ArithmeticStatisticsPartIV §3.2.
- **Wreath products.** For a group D and a type ι, `D ≀ Sym(ι)` is `TauCeti.WreathProduct D ι`,
  the semidirect product of the base group `ι → D` by `Equiv.Perm ι`, with
  `(f, v)(g, u) = (i ↦ f(i) g(v⁻¹ i), v u)`. `Sₖ ≀ Sₘ` is
  `TauCeti.WreathProduct (Equiv.Perm (Fin k)) (Fin m)`. It acts on `Fin m × Fin k` by
  `(f, v)(i, b) = (v i, f(v i) b)`, Tau Ceti's imprimitive action
  `TauCeti.WreathProduct.imprimitiveToPerm`, and on `Fin (m k)` through `finProdFinEquiv`, which
  sends `(i, b)` to `k i + b`; the blocks are the m consecutive intervals of length k. The cycle
  product of `w = (f, v)` at i is the base coordinate at i of `w^ℓ`, where ℓ is the length of the
  cycle of v through i; it is the ordered product `f(i) f(v⁻¹ i) ⋯ f(v^(1−ℓ) i)`.
- **Plethystic brackets.** `f[g]` is the plethysm of Layer 4, and `X = p_1` inside a bracket. The
  coefficients of the outer function f pass through the bracket unchanged. Inside the bracket an
  integer counts letters and a parameter is a letter: `p_n[2 X] = 2 p_n`, while
  `p_n[q X] = qⁿ p_n` for a parameter q, a line element of the coefficient λ-ring (§4.2). The sign
  in `f[−g]` is the negative of an alphabet, `p_n[−g] = −p_n[g]`. It is not the substitution
  `x_i ↦ −x_i`. `Ω = Σ_n h_n` is the element of the completion defined in §1.4.

## Layer 1: bases and Cauchy kernels

### 1.1 The monomial basis and symmetric power series

For `μ : Nat.Partition n` define the stable monomial function `m_μ` in `Λⁿ` with component
`MvPolynomial.msymm (Fin d) R μ` in d variables, and prove compatibility under setting the last
variable to zero. Prove that the `m_μ`, over all n and μ, form an R-basis of Λ for every
commutative ring R, and that the `m_μ` with `μ ⊢ n` form a basis of `Λⁿ`. Prove that the
coordinate of f at `m_μ` is the coefficient, in the specialization of f to `d ≥ ℓ(μ)` variables,
of the monomial `x_0^(μ_0) x_1^(μ_1) ⋯` whose exponents are the parts of μ in decreasing order.
Prove that the specialization of `m_μ` to d variables is zero exactly when μ has more than d
parts, for a nontrivial ring R. Prove naturality in R under the change of coefficients.

Prove the product rule: `m_μ m_ν = Σ_κ a^κ_(μν) m_κ`, where `a^κ_(μν)` is the number of pairs
`(α, β)` of finitely supported functions `ℕ → ℕ` with `α + β` equal to the function
`i ↦ κ_i`, the nonzero values of α being the parts of μ and those of β the parts of ν, as
multisets.

Construct the algebra map from Λ to `MvPowerSeries ℕ R` whose coefficient at a finitely supported
exponent vector is the coefficient of the same monomial in any specialization containing its
support. Prove that it is injective and that its image is the set of power series f of bounded
degree such that `coeff (d.mapDomain σ) f = coeff d f` for every `σ : Equiv.Perm ℕ` and every
exponent vector d. Bounded degree means that only finitely many homogeneous components are
nonzero. (Macdonald I.2; Stanley §§7.1–7.3; Grinberg–Reiner §§2.1–2.2.)

*Needs:* SchurWeyl §7.5 for the stable ring, its specializations and the change of coefficients;
Tau Ceti `TauCeti.msymmBasis`; Mathlib `MvPolynomial.msymm`, `MvPowerSeries`.

**Checks.**

- `m_((1))² = m_((2)) + 2 m_((1,1))` and `m_((1)) m_((1,1)) = m_((2,1)) + 3 m_((1,1,1))`.
- In one variable `m_((1,1))` specializes to 0 and `m_((2))` to `x²`; in the empty alphabet every
  `m_μ` of positive degree specializes to 0 and `m_∅` to 1.
- The power series `∏_i (1 + x_i)` is invariant under every permutation of the variables but has
  unbounded degree, so it is not in the image of Λ; each of its homogeneous components `e_n` is.

### 1.2 Multiplicative bases and the forgotten basis

Define the stable products `e_μ`, `h_μ` and `p_μ`. Prove that the `e_μ` form an R-basis of Λ and
that the `h_μ` do, over every commutative ring, from the free generation of Λ by the `e_r`
and by the `h_r` (SchurWeyl §7.5) and the monomial basis of the polynomial ring, with the partition
whose multiplicity of `r + 1` is the exponent of the generator r. Prove that the `p_μ` form a basis
when R is a ℚ-algebra, from the rational power-sum presentation of SchurWeyl §7.5. Define the
forgotten functions
`f_μ = ω(m_μ)` and prove they form a basis. Prove `ω(e_μ) = h_μ`, `ω(p_μ) = ε_μ p_μ`, and that ω
is an isometry of the Hall form. (Macdonald I.2; Stanley §§7.4–7.7; Grinberg–Reiner, Propositions
2.4.1 and 2.4.3.)

*Needs:* §1.1; SchurWeyl §7.5 for the free generation by the `e_r` and by the `h_r`, the rational
power-sum presentation, ω and `ω(s_λ) = s_(λᵗ)`.

**Checks.**

- Over ℤ in degree 2, `p_((2)) = s_((2)) − s_((1,1))` and `p_((1,1)) = s_((2)) + s_((1,1))` span
  a sublattice of index 2, so the `p_μ` are not a basis of Λ over ℤ. Over 𝔽₂ they are linearly
  dependent, since `p_((2)) = p_((1,1))`.
- `f_((2)) = −m_((2))` and `f_((1,1)) = m_((2)) + m_((1,1))`: the forgotten functions are not
  the monomial functions up to sign.

### 1.3 Transition matrices

All partitions in this section are partitions of the same n. Prove the stable forms of the Kostka
expansions: `s_λ = Σ_μ K_(λμ) m_μ`, `h_μ = Σ_λ K_(λμ) s_λ` and `e_μ = Σ_λ K_(λᵗμ) s_λ`, with
`K_(λμ) = TauCeti.kostkaNumber λ μ`.

Let `N_(λμ)` be the number of matrices of natural numbers with `ℓ(λ)` rows and `ℓ(μ)` columns
whose row sums are the parts of λ and whose column sums are the parts of μ, both in decreasing
order, and let `M_(λμ)` be the number of those with all entries 0 or 1. Prove
`h_λ = Σ_μ N_(λμ) m_μ` and `e_λ = Σ_μ M_(λμ) m_μ`, the symmetries `N_(λμ) = N_(μλ)` and
`M_(λμ) = M_(μλ)`, and `N_(λμ) > 0` for all λ and μ. Prove the Gale–Ryser theorem:
`M_(λμ) > 0` exactly when `λᵗ` dominates μ, and `M_(λ λᵗ) = 1`.

Let `L_(λμ)` be the number of functions φ from `Fin ℓ(λ)` to `Fin ℓ(μ)` such that, for every j,
the parts `λ_i` with `φ(i) = j` sum to `μ_j`. Prove `p_λ = Σ_μ L_(λμ) m_μ`, that `L_(λμ) ≠ 0`
implies that μ dominates λ, and `L_(λλ) = ∏_j m_j(λ)!`. Prove that this count agrees with the
fixed-point count of `TauCeti.psumPart_eq_sum_card_fixedPoints_smul_msymm`. (Macdonald I.6 and
I.7; Stanley §§7.4–7.7.)

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.kostkaNumber`, `TauCeti.kostkaNumber_self`,
`TauCeti.kostkaNumber_ne_zero_iff`, `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`,
`TauCeti.hsymmPart_eq_sum_kostkaNumber_smul_schurPoly`,
`TauCeti.psumPart_eq_sum_card_fixedPoints_smul_msymm`, `Nat.Partition.Dominates`.

*Suggested form:* the Gale–Ryser theorem is `exists_zeroOne_matrix_iff_dominates` in
`Suggested.lean`.

**Checks.**

- `h_((2)) = m_((2)) + m_((1,1))` and `h_((1,1)) = m_((2)) + 2 m_((1,1))`.
- `e_((2)) = m_((1,1))`: `M_((2),(2)) = 0` because a single row with entries 0 or 1 in one
  column cannot sum to 2, and `(2)ᵗ = (1,1)` does not dominate `(2)`. And
  `e_((1,1)) = m_((2)) + 2 m_((1,1))`.
- `p_((1,1)) = m_((2)) + 2 m_((1,1))`, with `L_((1,1),(1,1)) = 2! = 2`, and `p_((2)) = m_((2))`,
  with `L_((2),(1,1)) = 0`.

### 1.4 The completion and generating series

Define the completion `Λ̂` of Λ as the R-module of all families `(f_n)` with `f_n` in `Λⁿ`, with
the convolution product `(fg)_n = Σ_(i+j=n) f_i g_j` computed by the graded multiplication of
`Λ_R`. Prove that it is a commutative R-algebra, that Λ embeds as the
families of finite support, that the map to `MvPowerSeries ℕ R` of §1.1 extends to an injective
algebra map from `Λ̂` whose image is the set of all power series invariant under every
permutation of the variables, and that an element is a unit exactly when its degree-0 component
is. Extend ω and the change of coefficients to `Λ̂`, degree by
degree. For each d construct the algebra map from `Λ̂` to `MvPowerSeries (Fin d) R` extending
the specialization to d variables, and prove that it is the map to
`MvPowerSeries ℕ R` followed by setting the variables of index at least d to zero.

In `Λ̂` put `Ω = Σ_n h_n`, so that `ω Ω = Σ_n e_n`. Prove `Ω · Σ_n (−1)ⁿ e_n = 1`, and that in d
variables the image of Ω in `MvPowerSeries (Fin d) R` is the inverse of `∏_i (1 − x_i)` and the
image of `ω Ω` is `∏_i (1 + x_i)`. In the power series ring `Λ⟦t⟧` put `H(t) = Σ h_n tⁿ`,
`E(t) = Σ e_n tⁿ` and `P(t) = Σ_(n ≥ 1) p_n t^(n−1)`. Prove `H(t) E(−t) = 1`, `H′(t) = P(t) H(t)`
and `E′(t) = P(−t) E(t)`, where `′` is `PowerSeries.derivative`. For R a ℚ-algebra prove
`H(t) = exp(Σ_(k ≥ 1) p_k tᵏ/k)` and `E(t) = exp(Σ_(k ≥ 1) (−1)^(k−1) p_k tᵏ/k)` in `Λ⟦t⟧`, the
closed forms `h_n = Σ_(λ ⊢ n) z_λ⁻¹ p_λ` and `e_n = Σ_(λ ⊢ n) ε_λ z_λ⁻¹ p_λ`, and
`Ω = exp(Σ_(k ≥ 1) p_k/k)` in `Λ̂`, the exponential series being computed degree by degree.
(Macdonald I.2; Stanley §§7.4–7.7; Grinberg–Reiner, Exercises 2.5.21 and 2.5.26.)

*Needs:* §1.1; SchurWeyl §7.5 for `Σ_(i=0)^r (−1)^i e_i h_(r−i) = δ_(r,0)` and Newton's
recursion between the `e_r` and the `p_r`; Mathlib `PowerSeries.derivative`.

**Checks.**

- The coefficient of `t²` in `H′(t) = P(t) H(t)` reads `3 h_3 = p_1 h_2 + p_2 h_1 + p_3`.
- `h_2 = e_1² − e_2`, `h_3 = e_1³ − 2 e_1 e_2 + e_3` and, applying ω,
  `e_3 = h_1³ − 2 h_1 h_2 + h_3`, from `H(t) E(−t) = 1`. At three variables equal to 1,
  `(e_1, e_2, e_3) = (3, 3, 1)` and `h_3 = 27 − 18 + 1 = 10 = C(5, 3)`. (Comtet, p. 207
  <!-- UNVERIFIED: page locator -->.)
- `Σ_n p_n` for `n ≥ 1` is in `Λ̂` and not in Λ. There is no `p_0` in either.
- `h_2 = p_1²/2 + p_2/2` and `e_2 = p_1²/2 − p_2/2`, with `z_((1,1)) = z_((2)) = 2`. In one
  variable Ω is `1/(1 − x)` and `ω Ω` is `1 + x`.

### 1.5 Cauchy kernels and dual bases

Define the Cauchy element `C_n = Σ_(λ ⊢ n) s_λ ⊗ s_λ` in `Λⁿ ⊗[R] Λⁿ` and the dual Cauchy element
`C′_n = Σ_(λ ⊢ n) s_λ ⊗ s_(λᵗ)`, so that `C′_n = (id ⊗ ω) C_n`.

Prove the reproducing property: `C_n` is the unique element of `Λⁿ ⊗ Λⁿ` with
`(⟨f, ·⟩ ⊗ id)(C_n) = f` for every f in `Λⁿ`, and it is fixed by the swap of the two factors.
Prove the dual-basis criterion: for families `u`, `v` in `Λⁿ` indexed by `Nat.Partition n`, the
equality `Σ_λ u_λ ⊗ v_λ = C_n` holds exactly when both families are bases and
`⟨u_λ, v_μ⟩ = δ_(λμ)`; no basis hypothesis is assumed on the left.

Prove `C_n = Σ_λ h_λ ⊗ m_λ` and, for R a ℚ-algebra, `C_n = Σ_λ z_λ⁻¹ p_λ ⊗ p_λ`. Deduce
`⟨h_λ, m_μ⟩ = δ_(λμ)` and `⟨e_λ, f_μ⟩ = δ_(λμ)`. Prove `C′_n = Σ_λ e_λ ⊗ m_λ = Σ_λ h_λ ⊗ f_λ`
and, for R a ℚ-algebra, `C′_n = Σ_λ ε_λ z_λ⁻¹ p_λ ⊗ p_λ`.

Prove the specializations. Under the specialization of `Λ ⊗ Λ` to two alphabets, the algebra map to
`MvPolynomial (Fin d ⊕ Fin e) R` that specializes the first factor to the variables of `Fin d` and
the second to those of `Fin e` and through which SchurWeyl §7.7 compares Δ with the splitting of
an alphabet, the image
of `C_n` in `MvPolynomial (Fin d ⊕ Fin e) R` is the value of
`MvPolynomial.hsymm (Fin d × Fin e) R n` at the products `x_i y_j`, and the image of `C′_n` is
the value of `MvPolynomial.esymm (Fin d × Fin e) R n` there. Deduce the polynomial identity
`∏_(i,j) (1 + x_i y_j) = Σ_λ s_λ(x) s_(λᵗ)(y)` in `MvPolynomial (Fin d ⊕ Fin e) R`, the sum over
the diagrams with at most d rows and at most e columns.

Prove that over ℤ the elements of `Λⁿ` with `⟨f, f⟩ = 1` are exactly the `± s_λ`, and that over an
ordered field the Hall form is positive definite. (Macdonald I.4, (4.7); Stanley §§7.9 and 7.12
and Theorem 7.14.3; Grinberg–Reiner, Theorem 2.5.1, Proposition 2.5.15 and Corollary 2.5.17.)

*Needs:* §§1.1–1.3; SchurWeyl §7.5 for the Hall form, the orthonormality of the Schur basis and
`⟨p_μ, p_ν⟩ = δ_(μν) z_μ`, and §7.7 for the specialization to two alphabets; Tau Ceti
`TauCeti.sum_aeval_schurPoly_mul_aeval_schurPoly`, `TauCeti.hallInner_hsymmPart_msymm`, and
`TauCeti.aeval_hsymm_prod_eq_sum_finsuppAntidiag`, the expansion of `h_n` of a family of products
over exponent vectors, from which the `h ⊗ m` form in two alphabets follows by grouping the
exponent vectors by their partition.

*Suggested form:* the two-alphabet identities are `sum_hsymmPart_mul_msymm` and
`sum_schur_mul_schur_transpose` in `Suggested.lean`, with `productAlphabet` the family of
products `x_i y_j`.

**Checks.**

- `n = 2`: with `s_((2)) = h_((2))`, `s_((1,1)) = h_((1,1)) − h_((2)) = m_((1,1))` and
  `s_((2)) = m_((2)) + m_((1,1))`, the Schur form of `C_2` is
  `h_((2)) ⊗ m_((2)) + h_((1,1)) ⊗ m_((1,1))`; and
  `(p_((1,1)) ⊗ p_((1,1)) + p_((2)) ⊗ p_((2))) / 2` is the same element.
- `Σ_λ m_λ ⊗ m_λ` is not `C_2`:
  `⟨m_((2)), m_((2))⟩ = ⟨s_((2)) − s_((1,1)), s_((2)) − s_((1,1))⟩ = 2`.
- `d = e = 1`: `C_n` specializes to `(xy)ⁿ` and `C′_n` to `xy` for `n = 1` and to 0 for `n ≥ 2`.
- Over 𝔽₂ the power-sum form of `C_2` has no meaning, since `z_((2)) = 2`; the Schur and `h ⊗ m`
  forms hold.

### 1.6 The Cauchy kernels in two infinite alphabets

Write `R⟦x, y⟧` for `MvPowerSeries (ℕ ⊕ ℕ) R`, with `x_i` the variable `Sum.inl i` and `y_j` the
variable `Sum.inr j`. Construct the algebra map `κ : Λ ⊗[R] Λ → R⟦x, y⟧` sending `f ⊗ g` to
`f(x) g(y)`, the product of the power series of §1.1 renamed along `Sum.inl` and along `Sum.inr`
(`MvPowerSeries.rename`). Prove that κ is injective for every commutative ring R, that `κ(f ⊗ g)`
is homogeneous of degree m in x and n in y for f in `Λᵐ` and g in `Λⁿ`, and that setting the
variables outside `Fin d ⊕ Fin e` to zero (`MvPowerSeries.killCompl`) turns κ into the
specialization of `Λ ⊗ Λ` to two alphabets of §1.5.

Define the Cauchy kernel `K = Σ_n κ(C_n)` and the dual Cauchy kernel `K′ = Σ_n κ(C′_n)` in
`R⟦x, y⟧`, with `C_n`, `C′_n` the elements of §1.5; each coefficient involves one n, since
`κ(C_n)` is homogeneous of total degree 2n. Prove:

- `K · ∏_(i<d, j<e) (1 − x_i y_j) = 1` and `K′ = ∏_(i<d, j<e) (1 + x_i y_j)` after the variables
  outside `Fin d ⊕ Fin e` are set to zero, for all d and e. Every coefficient involves finitely
  many variables, so these identities determine K and K′; they are the meaning given here to
  `K = ∏_(i,j) (1 − x_i y_j)⁻¹` and `K′ = ∏_(i,j) (1 + x_i y_j)`.
- The coefficient of `x^a y^b` in K is the number of finitely supported matrices
  `A : ℕ × ℕ →₀ ℕ` with row sums a and column sums b, and in K′ the number of those with all
  entries 0 or 1.
- `K = Σ_λ s_λ(x) s_λ(y) = Σ_λ h_λ(x) m_λ(y) = Σ_λ m_λ(x) h_λ(y)` and
  `K′ = Σ_λ s_λ(x) s_(λᵗ)(y) = Σ_λ e_λ(x) m_λ(y) = Σ_λ m_λ(x) e_λ(y)`, the sums over all
  partitions, finite in each coefficient.
- For R a ℚ-algebra, `K = Σ_λ z_λ⁻¹ p_λ(x) p_λ(y)` and `K′ = Σ_λ ε_λ z_λ⁻¹ p_λ(x) p_λ(y)`, and K
  is the exponential of `L = Σ_(k ≥ 1) p_k(x) p_k(y)/k` and K′ that of
  `Σ_(k ≥ 1) (−1)^(k−1) p_k(x) p_k(y)/k`: the substitution of these series, whose constant
  coefficients vanish, into `PowerSeries.exp` (`PowerSeries.subst`).

(Macdonald I.4; Grinberg–Reiner, Theorem 2.5.1 and Proposition 2.5.15 for K and Exercise 2.7.12 for
K′; Stanley, Propositions 7.4.3, 7.5.3 and 7.7.4, Theorems 7.12.1 and 7.14.3.)

*Source:* Macdonald I.4 and the three results of Grinberg–Reiner; Sagan §4.8 and Fulton §4.3 prove
the Schur form through the Knuth correspondence <!-- UNVERIFIED: Sagan and Fulton locators -->;
EC2 (7.4), (7.5), (7.9), (7.10), (7.20), (7.21), (7.44); Axiom
`EnumerativeCombinatorics/SymmetricFunction/CauchyIdentity.lean`,
`EnumerativeCombinatorics/SymmetricFunction/DualCauchyIdentity.lean` and the directory
`EnumerativeCombinatorics/SymmetricFunction/Cauchy/`.

*Needs:* §§1.1–1.5; SchurWeyl §7.7 for the specialization of `Λ ⊗ Λ` to two alphabets; Tau Ceti
`TauCeti.SymmetricFunction.toMvPowerSeries`, `TauCeti.stableCauchy`, `TauCeti.stableDualCauchy`,
`TauCeti.SymmetricFunction.splitSpecialization`, `Nat.Partition.natMatrixCount`,
`Nat.Partition.zeroOneMatrixCount`; Mathlib `MvPowerSeries.rename`, `MvPowerSeries.killCompl`,
`PowerSeries.exp`, `PowerSeries.subst`.

*Suggested form:* `twoAlphabetMap`, `cauchyKernel`, `dualCauchyKernel`,
`killCompl_cauchyKernel_mul_prod`, `killCompl_dualCauchyKernel` and `coeff_cauchyKernel` in
`Suggested.lean`.

**Checks.**

- The coefficient of `x_0 x_1 y_0 y_1` in K is 2, from the identity and the antidiagonal
  matrix, and equals `Σ_λ K_(λ,(1,1))² = 1 + 1`. The coefficient of `x_0² y_0²` is 1 in K, from
  the matrix `(2)`, and 0 in K′.
- `d = e = 1`: K becomes `(1 − x_0 y_0)⁻¹` and K′ becomes `1 + x_0 y_0`.
- K has no monomial `x^a y^b` with `|a| ≠ |b|`, while `κ(h_1 ⊗ 1) = Σ_i x_i` has one.

### 1.7 Finitely many variables: the involution ω_d and the multiplicative bases

Prove that the `e_μ`, over the partitions μ all of whose parts are at most d, form an R-basis of
`Λ_d` for every commutative ring R, that the `h_μ` over the same partitions do, and that the
`p_μ` over them do when R is a ℚ-algebra; in degree n the index set is the partitions of n with
largest part at most d. Prove that the specialization to d variables sends `e_μ` to 0 when the
largest part of μ exceeds d.

Define `ω_d : Λ_d →ₐ[R] Λ_d` as the algebra map with `ω_d(e_k) = h_k` for `1 ≤ k ≤ d`, through the
presentation `MvPolynomial.esymmAlgEquiv`. Prove that `ω_d` is an involution, that
`ω_d(h_k) = e_k` and `ω_d(p_k) = (−1)^(k−1) p_k` for `1 ≤ k ≤ d`, hence `ω_d(e_μ) = h_μ`,
`ω_d(h_μ) = e_μ` and `ω_d(p_μ) = ε_μ p_μ` for μ with all parts at most d, and that `ω_d` commutes
with the specialization in degrees at most d: for f in `Λⁿ` with `n ≤ d`, the specialization of
`ω f` to d variables is `ω_d` of the specialization of f. The bounds are needed: for `d ≥ 1` and
R nontrivial, `ω_d(h_(d+1)) ≠ 0 = e_(d+1)`, `ω_d` being injective and `h_(d+1)` nonzero in d
variables (Checks).

One route: the `e_μ` basis is the fundamental theorem of symmetric polynomials. The relation
`Σ_(r=0)^k (−1)^(k−r) h_r e_(k−r) = 0` for `k ≥ 1` determines `h_1, …, h_d` from `e_1, …, e_d` and
conversely by the same recursion up to sign, so `ω_d(h_k) = e_k` for `k ≤ d` and `ω_d` is an
involution; it carries the basis `e_μ` to the `h_μ`. Newton's identity gives the values `ω_d(p_k)`.
Over a ℚ-algebra the `p_μ` span, since `p_1, …, p_d` generate `Λ_d`; in degree n they are as many
as the `e_μ`, and a spanning family of a finite free module with as many members as the rank is a
basis. (Macdonald I.2; Grinberg–Reiner, Remark 2.3.9; Stanley, Proposition 7.8.2.)

*Source:* Macdonald I.2, (2.4)–(2.8) <!-- UNVERIFIED: equation numbers -->; Grinberg–Reiner, Remark
2.3.9(c) and (f), for the bases `e_μ` and `p_μ`; EC2 Prop 7.8.2; Axiom
`EnumerativeCombinatorics/SymmetricFunction/FiniteVariables/` (`ElementaryBasis.lean`,
`PowerSumBasis.lean`, `OmegaFin.lean`, `OmegaFinPowerSum.lean`).

*Needs:* §1.2; SchurWeyl §7.5 for ω and the specializations; Tau Ceti
`TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm`,
`TauCeti.adjoin_psum_Icc_eq_symmetricSubalgebra`, `TauCeti.SymmetricFunction.omega`,
`TauCeti.SymmetricFunction.specialization`, `TauCeti.stableSymmetricProj_injective`; Mathlib
`MvPolynomial.esymmAlgEquiv`, `MvPolynomial.psum_eq_mul_esymm_sub_sum`,
`MvPolynomial.symmetricSubalgebra`.

*Suggested form:* `finiteOmega`, `finiteOmega_finiteOmega`, `finiteOmega_hsymmSym`,
`finiteOmega_psum`, `finiteOmega_specialization`, `exists_basis_esymmPart` and
`exists_basis_hsymmPart` in `Suggested.lean`.

**Checks.**

- `d = 2`, degree 2: the bases `{e_2, e_1²}`, `{h_2, h_1²}` and over ℚ `{p_2, p_1²}`. `d = 1`,
  degree 2: only `(1,1)` qualifies, giving `x²`, and `e_2 = 0`.
- `d = 2`: `ω_2(h_2) = ω_2(e_1² − e_2) = h_1² − h_2 = x_0 x_1 = e_2`.
- `d = 1`: `ω_1` is the identity, so `ω_1(h_2) = x² ≠ 0 = e_2`, and `ω_1(p_2) = p_2 ≠ −p_2` when
  `2 ≠ 0` in R; and
  the specialization of `ω(h_2) = e_2` to one variable is 0 while `ω_1(h_2) = x²`. The bound
  `n ≤ d` in the compatibility with specialization cannot be dropped
  (`finiteOmega_one_hsymmSym_two` in `Suggested.lean`).

### Examples

`C_1 = s_((1)) ⊗ s_((1)) = h_1 ⊗ m_((1)) = p_1 ⊗ p_1`. In degree 3 the Kostka matrix from `s` to
`m`, rows and columns ordered `(3), (2,1), (1,1,1)`, is `[[1,1,1],[0,1,2],[0,0,1]]`.

### Dependencies

SchurWeyl §7.5 for the stable ring, its Hall form and the power-sum norms, and §7.7 for the
specialization to two alphabets; Tau Ceti's finite Schur theory. No earlier layer.

## Layer 2: adjoints, skew functions and determinants

### 2.1 Self-duality and the adjoint of multiplication

Prove that the Hall form makes Λ a self-dual Hopf algebra: `⟨f g, h⟩ = ⟨f ⊗ g, Δ h⟩`,
`⟨1, f⟩ = ε(f)` and `⟨S f, g⟩ = ⟨f, S g⟩`, for the comultiplication Δ, counit ε and antipode S of
the Hopf structure of SchurWeyl §7.7. Prove `S f = (−1)ⁿ ω f` for f in `Λⁿ`.

For f in Λ define the adjoint `f^⊥ : Λ →ₗ[R] Λ` by `f^⊥ g = (⟨f, ·⟩ ⊗ id)(Δ g)`. Prove
`⟨f^⊥ g, h⟩ = ⟨g, f h⟩`, that this property determines `f^⊥`, that `f^⊥` lowers degree by n for
f in `Λⁿ`, that `f ↦ f^⊥` is an R-algebra homomorphism from Λ to the endomorphisms of Λ with
commuting image, and the Leibniz rule `f^⊥(g h) = Σ (f₁^⊥ g)(f₂^⊥ h)` for `Δ f = Σ f₁ ⊗ f₂`.
Deduce that `p_n^⊥` is a derivation for `n ≥ 1`, that `p_m^⊥ ∘ p_n − p_n ∘ p_m^⊥` is
multiplication by `n δ_(mn)` over every R, and that for R a ℚ-algebra `p_n^⊥` corresponds under
the rational power-sum presentation of SchurWeyl §7.5 to `n ∂/∂X_(n−1)`. Prove, for `k ≥ 1`,
`h_k^⊥ m_μ = m_ν` when ν is μ with one
part equal to k removed, and 0 when μ has no part k. Prove the commutation rules
`h_m^⊥ ∘ h_n = Σ_(k ≥ 0) h_(n−k) ∘ h_(m−k)^⊥` and, for `m ≥ 1`,
`e_m^⊥ ∘ h_n = h_n ∘ e_m^⊥ + h_(n−1) ∘ e_(m−1)^⊥`, where `h_n` on the left of a composition
denotes multiplication by `h_n`, and their images under ω.

For an integer m define the Bernstein operator `B_m = Σ_(i ≥ 0) (−1)^i h_(m+i) ∘ e_i^⊥`, with
the convention `h_k = 0` and `e_k = 0` for `k < 0`; the sum is finite on each
element. For an integer sequence `α = (α_0, …, α_(l−1))` define
`s_α = det(h_(α_i − i + j))_(i,j < l)`. Prove `B_(α_0) ∘ ⋯ ∘ B_(α_(l−1))(1) = s_α`, the relation
`B_m ∘ B_n = − B_(n−1) ∘ B_(m+1)`, and the straightening rule: with `β_i = α_i + l − 1 − i`, the
function `s_α` is 0 if some `β_i` is negative or two of them are equal, and otherwise is
`sgn(σ) s_λ`, where σ sorts β into decreasing order and `λ_i = β_(σ(i)) − (l − 1 − i)`. (Macdonald
I.5, Example 29; Zelevinsky, *Representations of finite classical groups*, §4.20; Grinberg–Reiner,
Corollary 2.5.14, Definition 2.8.1 and Exercise 2.9.1.)

*Needs:* Layer 1; SchurWeyl §7.7 for the Hopf structure with Δ and S on the `e_n`, `h_n` and
`p_n`, and §7.5 for the Jacobi–Trudi identity `s_λ = det(h_(λ_i − i + j))`; Mathlib
`LinearMap.BilinForm`, `HopfAlgebra`.

**Checks.**

- `B_1(1) = h_1` and `B_1(h_1) = h_1² − h_2 = s_((1,1))`, using `e_1^⊥ h_1 = 1`.
- `s_((1,2)) = h_1 h_2 − h_2 h_1 = 0`, the case `B_m ∘ B_(m+1) = 0`; and
  `s_((0,2)) = h_0 h_2 − h_1 h_1 = − s_((1,1))`, with `β = (1, 2)`.
- `p_1^⊥ (p_1²) = 2 p_1` over ℤ. `p_2^⊥ (p_1²) = 0`.
- `⟨S h_2, e_2⟩ = ⟨e_2, e_2⟩ = 1 = ⟨h_2, S e_2⟩`; a sign-free antipode `S = ω` in odd degree
  fails at `S p_1 = −p_1`.

### 2.2 Skew Schur functions

For diagrams μ and λ of any sizes define `s_(λ/μ) = s_μ^⊥ s_λ` in Λ. Prove that it is 0 unless
`μ ≤ λ`, that it is homogeneous of degree `|λ| − |μ|`, and that its specialization to d variables
is the skew Schur polynomial of SchurWeyl §7.1, the sum of the weights of the semistandard tableaux
of shape
λ/μ with entries below d. One route splits a semistandard tableau of shape λ in the alphabet
`Fin d ⊕ Fin e` at the letters of the first alphabet, which gives
`s_λ(x, y) = Σ_μ s_μ(x) s_(λ/μ)(y)` for the tableau sums, and compares with
the specialization of Δ to two alphabets (SchurWeyl §7.7) and §2.1.

Prove `Δ s_λ = Σ_(μ ≤ λ) s_μ ⊗ s_(λ/μ)` and `Δ s_(λ/μ) = Σ_(μ ≤ ν ≤ λ) s_(ν/μ) ⊗ s_(λ/ν)`.
Prove `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν`, where `c^λ_(μν)` is the Littlewood–Richardson coefficient
`Nat.card (TauCeti.LRTableau μ λ ν)` of SchurWeyl §7.2. Prove `ω s_(λ/μ) = s_(λᵗ/μᵗ)`. Prove the
monomial expansion: the coefficient of `m_ν` in `s_(λ/μ)` is the number of semistandard
tableaux of shape λ/μ and content ν. Prove that if the cell sets `λ \ μ` and `λ′ \ μ′` of two
pairs of diagrams are translates of each other then `s_(λ/μ) = s_(λ′/μ′)`; that the same holds
if one cell set is the image of the other under a half turn of the plane; and that if `λ \ μ`
is the union of translates of `λ′ \ μ′` and `λ″ \ μ″` with no cell of one in the same row or
column as a cell of the other, then `s_(λ/μ) = s_(λ′/μ′) s_(λ″/μ″)`.

Prove the adjoint Pieri and Murnaghan–Nakayama rules: `h_n^⊥ s_λ` is the sum of the `s_μ` with λ/μ
a horizontal strip of n cells, `e_n^⊥ s_λ` the same for vertical strips, and
`p_r^⊥ s_λ = Σ_μ (−1)^(ht(λ/μ)) s_μ` over the μ with λ/μ a rim hook of r cells, with
`YoungDiagram.IsRimHook` and `YoungDiagram.rimHookHeight`, and its multiplication form
`s_μ p_r = Σ_λ (−1)^(ht(λ/μ)) s_λ` over the λ with λ/μ a rim hook of r cells, for `r ≥ 1` and
every commutative ring, from `TauCeti.psum_mul_schurPoly` in `d ≥ |μ| + r` variables, where
projection in degree `|μ| + r` is injective. Prove that `⟨s_(λ/μ), h_1ⁿ⟩` for
`n = |λ| − |μ|` is the number of standard skew tableaux of shape λ/μ
in the sense of SchurWeyl §7.1. (Macdonald I.5; Stanley §§7.10 and 7.15;
Grinberg–Reiner, Definition 2.3.1, Exercises 2.3.4, 2.3.5 and 2.3.7, Proposition 2.8.3 and
Corollary 5.2.22.)

*Needs:* §2.1; SchurWeyl §7.1 for bounded skew tableaux, the skew Schur polynomial and standard
skew tableaux, §7.2 for the Littlewood–Richardson rule, §7.5 for the two Pieri rules in Λ and
§7.7 for the specialization of Δ to two alphabets; Tau Ceti `TauCeti.LRTableau`,
`TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`,
`TauCeti.hsymm_mul_schurPoly`, `TauCeti.esymm_mul_schurPoly`, `TauCeti.psum_mul_schurPoly`.

**Checks.**

- `s_((2,1)/(1)) = s_((2)) + s_((1,1)) = h_1² = m_((2)) + 2 m_((1,1))`. In one variable it is
  `x²`: the two cells share no row or column, and the filling with both entries equal is counted.
- `s_((2,2)/(1)) = s_((2,1))`: the three cells, rotated by a half turn, form the diagram `(2,1)`.
- `s_((1,1)/(2)) = 0` although `|(1,1)| = |(2)|`; and `s_(λ/λ) = 1`.
- `p_2^⊥ s_((2,1)) = 0`: the only diagram μ with `(2,1)/μ` of two cells is `(1)`, and the cells
  `(0,1)` and `(1,0)` of `(2,1)/(1)` are not adjacent, so it is not a rim hook.
- `s_((1)) p_2 = s_((3)) − s_((1,1,1))`: of the diagrams λ with `λ/(1)` of two cells, `(3)` gives a
  horizontal domino of height 0, `(1,1,1)` a vertical one of height 1, and `(2,1)/(1)` is not a
  rim hook.

### 2.3 Determinantal formulas

Prove the skew Jacobi–Trudi identity: for diagrams `μ ≤ λ` and every l at least the number of
rows of λ, `s_(λ/μ) = det(h_(λ_i − μ_j − i + j))_(i,j < l)`, with `λ_i`, `μ_j` the row lengths
and `h_k = 0` for `k < 0`. Prove the dual identity
`s_(λ/μ) = det(e_(λᵗ_i − μᵗ_j − i + j))_(i,j < l)` for every l at least the number of columns of
λ.

Define the Frobenius coordinates of a diagram λ: with r the number of cells `(i, i)` in λ, the
pairs `(a_i | b_i)` for `i < r` with `a_i = YoungDiagram.armLength λ (i, i)` and
`b_i = YoungDiagram.legLength λ (i, i)`. Prove that both sequences are strictly decreasing, that
`|λ| = r + Σ a_i + Σ b_i`, that the coordinates determine λ, and that transposition exchanges
them. Write `(a | b)` for the hook diagram with one row of `a + 1` cells and b further cells in
the first column. Prove `s_((a|b)) = Σ_(k=0)^b (−1)^k h_(a+1+k) e_(b−k)` and Giambelli's formula
`s_λ = det(s_((a_i | b_j)))_(i,j < r)`.

For a composition `α = (α_0, …, α_(k−1))` of n define the ribbon of α as the skew shape with k
rows in which row i, counted from the bottom, has `α_i` cells and the first cell of each row lies
directly above the last cell of the row below it. Define the ribbon Schur function `r_α` as its
skew Schur function. Prove `r_α = Σ_β (−1)^(ℓ(α) − ℓ(β)) h_β`, the sum over the compositions β
that α refines, with `h_β` the product of the `h` of the parts; `ω r_α = r_(αᵗ)`; and
`r_α r_β = r_(α · β) + r_(α ⊙ β)` for nonempty α and β. (Macdonald I.3 and I.5, (5.4); Stanley
§7.16, Theorem 7.16.1; Grinberg–Reiner, Theorem 2.4.6 and Exercise 2.9.14; Kung–Rota–Yan, p. 232
<!-- UNVERIFIED: page locator -->.)

*Needs:* §§2.1–2.2; SchurWeyl §7.5 for both Jacobi–Trudi identities of a straight shape in Λ;
Tau Ceti `YoungDiagram.armLength`, `YoungDiagram.legLength`; Mathlib `Matrix.det`, `Composition`.

**Checks.**

- `λ = (2,1)`, `μ = (1)`, `l = 2`: the matrix is `[[h_1, h_3], [0, h_1]]`, with the entry
  `h_(−1) = 0`, and the determinant is `h_1²`.
- `(2,2)` has Frobenius coordinates `(1, 0 | 1, 0)`, and
  `s_((2,1)) s_((1)) − s_((2)) s_((1,1)) = s_((2,2))`.
- `r_((2,1)) = h_2 h_1 − h_3 = s_((2,1))` and `r_((1,2)) = h_1 h_2 − h_3 = s_((2,1))`: distinct
  compositions can have equal ribbon functions. `r_((1)) r_((1)) = r_((1,1)) + r_((2))`.

### 2.4 The skew Cauchy identity

Prove, for diagrams λ and μ and natural numbers a and b with `a + |λ| = b + |μ|`, the identity in
`Λᵃ ⊗ Λᵇ`

```text
Σ_ρ s_(ρ/λ) ⊗ s_(ρ/μ) = Σ_(k ≥ 0) Σ_τ C_k · (s_(μ/τ) ⊗ s_(λ/τ)),
```

where ρ runs over the diagrams of size `a + |λ|`, τ over the diagrams with `|μ| − |τ| = a − k`,
and `C_k` is the Cauchy element of §1.5, multiplied in `Λ ⊗ Λ`. Prove the dual form, the image of
this identity under `id ⊗ ω`:
`Σ_ρ s_(ρ/λ) ⊗ s_(ρᵗ/μᵗ) = Σ_(k ≥ 0) Σ_τ C′_k · (s_(μ/τ) ⊗ s_(λᵗ/τᵗ))`. (Macdonald I.5, Example
26; Stanley, Exercise 7.27; Grinberg–Reiner, Exercise 2.5.11.)

*Needs:* §§1.5, 2.1–2.2.

**Checks.**

- `λ = μ = ∅`: the identity is the definition of `C_a`.
- `λ = μ = (1)`, `a = b = 1`: the left side is
  `s_((2)/(1)) ⊗ s_((2)/(1)) + s_((1,1)/(1)) ⊗ s_((1,1)/(1)) = 2 s_((1)) ⊗ s_((1))`; on the right
  `k = 0`, `τ = ∅` gives `s_((1)) ⊗ s_((1))` and `k = 1`, `τ = (1)` gives `C_1`.

### 2.5 Products with complete and elementary functions

For diagrams ν and λ and a partition μ, let `K_(λ/ν, μ)` be the number of semistandard tableaux of
shape λ/ν and content μ, which is 0 unless `ν ≤ λ`; by §2.2 it is the coefficient of `m_μ` in
`s_(λ/ν)`. Prove `s_ν h_μ = Σ_λ K_(λ/ν, μ) s_λ` and `s_ν e_μ = Σ_λ K_(λᵗ/νᵗ, μ) s_λ`, the sums over
the diagrams λ with `|λ| = |ν| + |μ|`. For `ν = ∅` these are the expansions of `h_μ` and `e_μ` of
§1.3. One route pairs with `s_λ`: `⟨s_ν h_μ, s_λ⟩ = ⟨h_μ, s_(λ/ν)⟩ = K_(λ/ν, μ)` by §§1.5 and 2.2, and ω
gives the second expansion from the first. Another iterates the Pieri rules over the parts of μ, a
semistandard tableau of shape λ/ν and content μ being a chain of horizontal strips from ν to λ.
(Macdonald I.5; Stanley §7.15; Grinberg–Reiner, Theorem 2.7.1 and, for `ν = ∅`, Exercise 2.7.10.)

*Source:* Macdonald I.5; Grinberg–Reiner, Theorem 2.7.1, iterated; EC2 Cor 7.15.3, (7.59), for the
`e_μ` form and (7.61) for `⟨h_μ, s_(λ/ν)⟩ = K_(λ/ν, μ)`; Axiom
`EnumerativeCombinatorics/SymmetricFunction/Schur/SkewAdjoint.lean`.

*Needs:* §§1.3, 1.5, 2.2.

**Checks.**

- `s_((1)) h_2 = s_((3)) + s_((2,1))`: `K_((3)/(1),(2)) = K_((2,1)/(1),(2)) = 1`, while
  `K_((1,1,1)/(1),(2)) = 0`, the two cells of `(1,1,1)/(1)` lying in one column.
- `s_((1)) e_2 = s_((2,1)) + s_((1,1,1))`, with `K_((2,1)/(1),(2)) = K_((3)/(1),(2)) = 1` for the
  transposes; for `λ = (3)` the transpose `(1,1,1)` gives 0.

### 2.6 Descents of standard skew tableaux

Let T be a standard skew tableau of shape λ/μ with `n = |λ| − |μ|` cells, its entries being
`0, …, n − 1`. Define its set of descents `Des(T)`: the i with `i + 1 < n` such that the entry
`i + 1` lies in a row strictly below the row of the entry i. Define the descent composition
`comp(T)`, the composition of n with subset `{i + 1 : i ∈ Des(T)}` of `{1, …, n − 1}`, the major
index `maj(T) = Σ_(i ∈ Des(T)) (i + 1)` and the comajor index
`comaj(T) = Σ_(i ∈ Des(T)) (n − 1 − i)`. Prove:

- *Dichotomy.* For `i + 1 < n`, exactly one of the following holds: the entry `i + 1` lies in a row
  strictly below i, or it lies in a column strictly to the right of i. So i is a descent exactly
  when `i + 1` lies in a column weakly to the left of i.
- *Transposition.* `Des(Tᵗ) = {0, …, n − 2} \ Des(T)`, so `comp(Tᵗ) = comp(T)ᶜ` and
  `maj(T) + maj(Tᵗ) = n(n − 1)/2`.
- *Straight shapes.* For `μ = ∅` the descents are those of the standard Young tableau with the same
  entries, under `TauCeti.SkewStandardYoungTableau.botEquiv`.

The descents of a tableau are a notion of their own, independent of the quasisymmetric functions in
which §5.3 uses them. (Gessel; Stanley §7.19; Grinberg–Reiner, Remark 6.6.52, for straight shapes.)

*Source:* Gessel 1984; Grinberg–Reiner, Remark 6.6.52(a); EC2 p. 361; Adin and Roichman, §14.2
<!-- UNVERIFIED: section in the Handbook chapter -->.

*Needs:* SchurWeyl §7.1 for standard skew tableaux; Tau Ceti `TauCeti.SkewStandardYoungTableau`,
`TauCeti.SkewStandardYoungTableau.transpose`, `TauCeti.SkewStandardYoungTableau.botEquiv`,
`TauCeti.StandardYoungTableau`; Mathlib `Composition`.

*Suggested form:* `skewDescents`, `mem_skewDescents_iff_col_le`, `skewDescents_transpose`,
`descents` and `descents_botEquiv` in `Suggested.lean`.

**Checks.**

- The shape `(2,1)/(1)` has the cells `(0,1)` and `(1,0)` and two standard tableaux. With 0 at
  `(0,1)` and 1 at `(1,0)` there is a descent, although the two cells are not in one column; with
  the entries exchanged there is none. Requiring `i + 1` to lie directly below i would give no
  descent in either.
- A single row has no descent, and a single column of n cells has the descents `0, …, n − 2`. An
  empty shape has one tableau, with no descent and the empty composition.
- `λ = (2,2)`: the tableaux `0 1 / 2 3` and `0 2 / 1 3` have descent sets `{1}` and `{0, 2}`. They
  are transposes of each other, the sets are complementary in `{0, 1, 2}`, and the major indices 2
  and 4 have sum 6.
- In a shape with two rows, i is a descent exactly when i lies in the top row and `i + 1` in the
  bottom row.

### Examples

`Δ s_((2,1)) = s_((2,1)) ⊗ 1 + s_((2)) ⊗ s_((1)) + s_((1,1)) ⊗ s_((1)) + s_((1)) ⊗ (s_((2)) + s_((1,1))) + 1 ⊗ s_((2,1))`.

### Dependencies

Layer 1; SchurWeyl §7.1 for the skew Schur polynomial and standard skew tableaux, §7.2, §7.5 for
the Pieri rules and Jacobi–Trudi identities and §7.7 for the Hopf structure; Tau Ceti's skew
tableaux and Littlewood–Richardson tableaux.

## Layer 3: specializations

### 3.1 Specializations and their convolution

A specialization with values in a commutative R-algebra A is an R-algebra homomorphism from Λ to
A. Prove that it is determined by, and may be prescribed freely on, the `e_n` for `n ≥ 1`, and
likewise the `h_n`; and for R a ℚ-algebra the `p_n`. For `a : Fin d → A` define the evaluation
`eval_a`, the specialization to d variables followed by `MvPolynomial.aeval a`, and prove that it
is unchanged under permutations of a and under adjoining zeros. Define the convolution
`φ ∗ φ′ = (φ ⊗ φ′) ∘ Δ` and prove that the specializations with values in A form a commutative
group under it, with identity ε and inverse `φ ∘ S`; that `eval_a ∗ eval_b` is the evaluation at
the concatenated family; and that `(φ ∗ φ′)(p_n) = φ(p_n) + φ′(p_n)`. Prove that
`φ ↦ Σ_n φ(h_n) tⁿ` is a group isomorphism from the specializations onto the power series over A
with constant term 1 under multiplication. (Macdonald I.2; Stanley §7.8.)

*Needs:* Layer 1, §2.1; SchurWeyl §7.5 for the free generation by the `e_r` and by the `h_r`, the
rational power-sum presentation and the specializations, and §7.7 for the Hopf structure.

**Checks.**

- The inverse of the evaluation at one variable x sends `h_1` to `−x`, `h_n` to 0 for `n ≥ 2`
  and `e_n` to `(−x)ⁿ` for every n. When A is a domain and `x ≠ 0` it is not the evaluation at
  any finite family, since an evaluation at k variables sends `e_n` to 0 for `n > k`.
- The specialization `p_1 ↦ 1`, `p_n ↦ 0` for `n ≥ 2` over ℚ has `h_n ↦ 1/n!`, so its series is
  `exp(t)`.

### 3.2 The principal specialization and the hook-content formula

For q in a commutative ring A and a natural number n, the principal specialization `ps_(n,q)` is
the evaluation at `(1, q, …, q^(n−1))`. Prove
`ps_(n,q)(e_r) = q^(r(r−1)/2) · [n r]_q`,
`ps_(n,q)(h_r) = [n + r − 1  r]_q` for `n ≥ 1`, and
`ps_(n,q)(p_r) = Σ_(i < n) q^(ri)`.

Prove the hook-content formula in `ℤ[q]`, and by coefficient change in every commutative ring:
for every diagram λ,

```text
ps_(n,q)(s_λ) · ∏_(u ∈ λ) [h(u)]_q = q^(n(λ)) · ∏_((i,j) ∈ λ) [n + j − i]_q,
```

with `h(u) = YoungDiagram.hookLength λ u`, `n(λ) = Σ_((i,j) ∈ λ) i`, and `n + j − i` the
subtraction of natural numbers. No bound on the number of rows is assumed: when λ has more than n
rows the cell `(n, 0)` contributes `[0]_q = 0` and `ps_(n,q)(s_λ) = 0`; when λ has at most n rows
every `n + j − i` is positive and the subtraction is exact. One route evaluates the bialternant
`TauCeti.schurPoly_mul_alternant` at the powers of q, where both alternants are Vandermonde
determinants, and converts the beta numbers to hook lengths. (Macdonald I.3, Examples; Stanley
§7.21.)

*Needs:* §3.1; ArithmeticStatisticsPartIV §3.2 for the Gaussian binomial coefficients; Tau Ceti
`TauCeti.schurPoly_mul_alternant`, `YoungDiagram.hookLength`, the beta numbers of
`Combinatorics/Young/HookLength/BetaNumbers.lean`; Mathlib `Matrix.det_vandermonde`.

*Suggested form:* the hook-content formula is
`principalSpecialization_diagramSchurPoly_mul_prod_hookLength` in `Suggested.lean`, with `qInt`
the q-integer and `principalSpecialization` the map `ps_(n,q)` into `ℤ[q]`.

**Checks.**

- At `q = 1` the formula reads
  `Nat.card (TauCeti.BoundedSSYT n λ) · ∏_u h(u) = ∏_((i,j)) (n + j − i)`. This agrees with the
  library's count of semistandard tableaux, `TauCeti.finrank_weylModuleOfShape` with
  `TauCeti.finrank_weylModuleOfShape_eq_prod_div` and
  `TauCeti.weylDimension_weightOfShape_mul_prod_hookLength`, including for diagrams with more than
  n rows.

- `λ = (2,1)`, `n = 2`: `ps(s_λ) = q + q²`. The cells `(0,0)`, `(0,1)`, `(1,0)` have hook
  lengths 3, 1, 1 and `n + j − i` equal to 2, 3, 1, and `n(λ) = 1`:
  `(q + q²) [3]_q = q [2]_q [3]_q`.
- `λ = (1,1)`, `n = 2`: `ps(e_2) = q`, and both sides are `q · [2]_q [1]_q`. For `n = 1` both
  sides are 0: `e_2` vanishes in one variable, and the cell `(1,0)` has `n + j − i = 0`.
- `q = 1`, `λ = (2,1)`, `n = 3`: `8 · 3 = 3 · 4 · 2`.
- `ps_(0,q)(h_0) = 1` and `ps_(0,q)(h_r) = 0` for `r ≥ 1`. The formula for `h_r` assumes
  `n ≥ 1` because `n + r − 1` is not a natural number at `n = r = 0`.

### 3.3 The stable principal specialization

Define the stable principal specialization `ps_q : Λ → R⟦q⟧`, the specialization with
`ps_q(h_r) · ∏_(i=1)^r (1 − q^i) = 1`. Prove `ps_q(e_r) · ∏_(i=1)^r (1 − q^i) = q^(r(r−1)/2)`,
`ps_q(p_r) · (1 − q^r) = 1`, and `ps_q(s_λ) · ∏_(u ∈ λ) (1 − q^(h(u))) = q^(n(λ))`. Prove that for
f in Λ the coefficient of `q^k` in `ps_q(f)` equals the coefficient of `q^k` in `ps_(n,q)(f)`,
computed in `R[q]`, for every `n > k`. The value on `s_λ` over ℤ is the q-hook formula that
FiniteReductiveGroups §5.5 states in `ℤ⟦t⟧` inside its degree formula; here it is a value of the
specialization `ps_q`, over every commutative ring, deduced from the polynomial identity of §3.2.
(Macdonald I.3, Examples; Stanley §7.21.)

*Needs:* §§3.1–3.2; Mathlib `PowerSeries`.

**Checks.**

- `ps_q(s_((1))) = 1/(1 − q)` and `ps_q(s_((1,1))) = q / ((1 − q)(1 − q²))`.
- `ps_q(s_((2,1))) = q / ((1 − q)²(1 − q³))`, with first coefficients `0, 1, 2, 3`.

### 3.4 The exponential specialization

For f in `Λⁿ` let `sf(f) = ⟨f, h_1ⁿ⟩`, which is the coordinate of f at `m_((1ⁿ))`. Prove
`sf(f g) = C(n + m, n) · sf(f) · sf(g)` for f in `Λⁿ` and g in `Λᵐ`, over every commutative ring.
For R a ℚ-algebra define the exponential specialization `ex : Λ → R⟦t⟧` by
`ex(f) = Σ_n sf(f_n) tⁿ / n!`, and prove that it is the specialization with `ex(p_1) = t` and
`ex(p_n) = 0` for `n ≥ 2`, that `ex(h_n) = ex(e_n) = tⁿ/n!`, and that `ex(s_λ) = f^λ tⁿ / n!` with
`f^λ = TauCeti.standardCount`. (Macdonald I.3, Examples; Stanley §7.8.)

*Needs:* §§1.5, 2.2, 3.1; Tau Ceti `TauCeti.standardCount`.

**Checks.**

- `sf(h_1 · h_1) = C(2,1) · 1 · 1 = 2`, the coefficient of `m_((1,1))` in `h_1²`.
- `ex(s_((2,1))) = 2 t³/6`. Over ℤ the map `ex` is not defined, but `sf` is.

### 3.5 Plane partitions in a box

For natural numbers a, b, c, a plane partition in the `a × b × c` box is here an antitone map
`π : Fin a × Fin b → Fin (c + 1)`, for the product order: it is weakly decreasing in each argument.
Its size `|π|` is the sum of its values. Construct the equivalence of these maps with
`TauCeti.BoundedSSYT (a + c)` of the rectangular diagram with a rows and b columns, sending π to
the tableau T with

```text
T(i, j) = π(a − 1 − i, b − 1 − j) + i    for i < a, j < b.
```

Prove that it shifts the size by a constant, `Σ_(i,j) T(i, j) = |π| + b · C(a, 2)`, the entries of T
being numbered from zero. Prove MacMahon's formula in `ℤ[q]`, with both products multiplied out:

```text
(Σ_π q^(|π|)) · ∏_(i < a) ∏_(j < b) [i + j + 1]_q = ∏_(i < a) ∏_(j < b) [i + j + c + 1]_q.
```

The sides a, b, c may be zero.

One route is §3.2 for the rectangle at `n = a + c`. The left side there is
`q^(b · C(a, 2)) Σ_π q^(|π|)`, and `n(λ) = b · C(a, 2)` too, so the power of q cancels in `ℤ[q]`; the
cell `(i, j)` has hook length `(a − 1 − i) + (b − 1 − j) + 1` and `n + j − i = (a − 1 − i) + j + c + 1`,
and reversing the rows and columns gives the two products. (Macdonald I.5, Examples; Stanley
§§7.20–7.21, Theorem 7.21.7; Bressoud, for MacMahon's formula and its history.)

*Source:* Macdonald I.5, Example 13 <!-- UNVERIFIED: example number -->; Bressoud, Chapter 1
<!-- UNVERIFIED: chapter locator -->; EC2 Thm 7.21.7.

*Needs:* §3.2; Tau Ceti `TauCeti.BoundedSSYT`, `YoungDiagram.rect`.

*Suggested form:* the equivalence is `exists_equiv_boundedSSYT_rect` and MacMahon's box formula is
`sum_planePartition_mul_prod` in `Suggested.lean`.

**Checks.**

- `a = b = c = 1`: `(1 + q) · [1]_q = [2]_q`.
- `a = 1`, `b = 2`, `c = 1`: the three plane partitions `00`, `10`, `11` give `1 + q + q²`, and
  `[2]_q [3]_q = (1 + q + q²) · [1]_q [2]_q`. The increasing pair `01` is excluded.
- `c = 0`: one plane partition, and both products agree. `a = 0` or `b = 0`: one map, from the empty
  set, of size 0, and both products are empty.
- `a = 2`, `b = c = 1`: π with `(π(0,0), π(1,0))` equal to `(0,0)`, `(1,0)`, `(1,1)` goes to the
  columns with entries `0 1`, `0 2`, `1 2`, of sums `1, 2, 3 = |π| + 1 · C(2, 2)`. Without the
  reversal of the rows, `(1,0)` would go to the column `1 1`, which is not semistandard.

### 3.6 Further values of specializations

Prove, for a partition μ of length at most n with multiplicities `m_i(μ)`,
`m_μ(1ⁿ) · (n − ℓ(μ))! · ∏_i m_i(μ)! = n!`, where `m_μ(1ⁿ)` is the evaluation of §3.1 at n letters
equal to 1; it vanishes when `ℓ(μ) > n`.

For a diagram λ let `c_λ(X) = ∏_(u ∈ λ) (X + c(u))` in `ℤ[X]`, with `c(u) = j − i` the content of
the cell `u = (i, j)`. Prove that `s_λ(1ⁿ) · ∏_(u ∈ λ) h(u) = c_λ(n)` for every natural number n,
so that the polynomial `c_λ(X) / ∏_u h(u)` in `ℚ[X]` takes the value `s_λ(1ⁿ)` at every n, has
degree `|λ|`, and has as roots exactly the integers `−c(u)`, with multiplicity.

Prove Aitken's formula: for diagrams `μ ≤ λ`, `N = |λ| − |μ|` and every l at least the number of
rows of λ, the number `f^(λ/μ)` of standard skew tableaux of shape λ/μ (SchurWeyl §7.1) satisfies
`f^(λ/μ) = N! · det(1/(λ_i − μ_j − i + j)!)_(i,j < l)` in ℚ, with `1/k! = 0` for `k < 0`.

For R a ℚ-algebra, extend the exponential specialization of §3.4 to the completion `Λ̂` of §1.4 by
`ex(f) = Σ_n sf(f_n) tⁿ/n!`. Prove that it is an algebra map from `Λ̂` to `R⟦t⟧` and that
`ex(Ω) = ex(ω Ω) = exp(t)`.

For every commutative ring R define the q-exponential specialization `ex_q : Λ → R⟦q⟧⟦t⟧` as the
specialization of §3.1 with `ex_q(h_n) · [n]_q! = tⁿ`; `[n]_q!` is a unit of `R⟦q⟧`, its constant
coefficient being 1. Prove `ex_q(f) = (1 − q)ⁿ tⁿ ps_q(f)` for f in `Λⁿ`, with `ps_q` of §3.3, and
`ex_q(e_n) · [n]_q! = q^(n(n−1)/2) tⁿ`. (Macdonald I.3, Example 4, for the content polynomial; Aitken
for the determinant; Stanley, Propositions 7.8.3 and 7.8.4, (7.28)–(7.29),
Corollaries 7.16.3 and 7.21.4.)

*Source:* Macdonald I.3, Examples 4 and 5 <!-- UNVERIFIED: example numbers -->; Aitken 1943; Sagan
§3.11, for the determinantal formula of a straight shape <!-- UNVERIFIED: section number -->; EC2 Props
7.8.3–7.8.4, Cors 7.16.3, 7.21.4; Axiom
`EnumerativeCombinatorics/SymmetricFunction/Specialization/{EvalOnesMonomial,Exponential,QExponential}.lean`,
`SymmetricFunction/JacobiTrudi/SkewSYTCount.lean`, `PlanePartition/HookContent.lean`.

*Needs:* §§1.4, 2.2–2.3, 3.1–3.4; SchurWeyl §7.1 for standard skew tableaux; Tau Ceti
`YoungDiagram.hookLength`; Mathlib `PowerSeries.exp`, `Polynomial.roots`.

*Suggested form:* the value of `m_μ` is `eval_one_msymm_mul` in `Suggested.lean`.

**Checks.**

- `m_((2,1))(1³) = 6`, the six monomials `x_i² x_j` with `i ≠ j`, and `6 · 1! · (1! · 1!) = 3!`;
  `m_((1,1))(1¹) = 0`.
- `λ = (2,1)`: contents 0, 1, −1 and hook product 3, so `c_λ(X)/3 = X (X + 1)(X − 1)/3` takes the
  values 0, 2, 8 at 1, 2, 3, as in the Checks of §3.2.
- `λ/μ = (2,1)/(1)`, `l = 2`: the matrix is `[[1/1!, 1/3!], [1/(−1)!, 1/1!]] = [[1, 1/6], [0, 1]]`
  and `f = 2! · 1 = 2`, the two fillings of two cells in different rows and columns; reading
  `1/(−1)!` as 1 would give `2 · 5/6`. For `μ = ∅` the determinant is `1/2 − 1/6` and `3! · 1/3 = 2`.
- `ex_q(h_2) · (1 + q) = t²` and `ex_q(e_2) · (1 + q) = q t²`, in agreement with
  `(1 − q)² t² ps_q(h_2)` and `(1 − q)² t² ps_q(e_2)`. Over ℤ, `ex_q` is defined and `ex` is not.

### Examples

At `q = 1` the formula of §3.5 for `a = b = c = 2` counts 20 plane partitions:
`(3 · 4 · 4 · 5) / (1 · 2 · 2 · 3) = 20`.

### Dependencies

Layers 1–2; SchurWeyl §§7.5 and 7.7; ArithmeticStatisticsPartIV §3.2.

## Layer 4: plethysm, the internal product and the cycle index

### 4.1 Adams operations

For `n ≥ 1` define `ψ_n : Λ →ₐ[R] Λ` with component `MvPolynomial.expand n` in each finite
alphabet, the substitution `x_i ↦ x_iⁿ`, and prove its compatibility with setting the last
variable to zero. Prove `ψ_1 = id`, `ψ_n ∘ ψ_m = ψ_(nm)`, `ψ_n(p_m) = p_(nm)`, that `ψ_n`
multiplies degree by n and is a morphism of Hopf algebras, that
`ω(ψ_n f) = (−1)^((n−1) k) ψ_n(ω f)` for f in `Λᵏ`, and that for a prime p and f in Λ over ℤ,
`ψ_p f − f^p` lies in `p Λ`. Define the adjoint `V_n` of `ψ_n` for the Hall form and prove
`V_n(h_m) = h_(m/n)` when n divides m and 0 otherwise, `V_n(p_m) = n p_(m/n)` when n divides m and
0 otherwise, and that `V_n` is an algebra homomorphism. (Macdonald I.8; Grinberg–Reiner, Exercises
2.9.9 and 2.9.10.)

*Needs:* Layer 1, §2.1; Mathlib `MvPolynomial.expand`.

**Checks.**

- `ψ_2(h_1) = p_2` and `ψ_2(e_2) = m_((2,2))`; `ψ_2` is not homogeneous of degree 0.
- `ψ_2(h_1) − h_1² = −2 e_2`, in `2Λ`.
- `V_2(h_2) = h_1` and `⟨ψ_2 h_1, h_2⟩ = ⟨p_2, h_2⟩ = 1 = ⟨h_1, h_1⟩`.

### 4.2 The λ-ring structure and the universal property

Prove that for every commutative monoid N the line-monomial structure
of SchemeKTheoryOperations §6.2.1 on `MonoidAlgebra ℤ N` is special in the sense of
SchemeKTheoryOperations §6.2.2. More generally, for a special λ-ring A construct the
line-monomial structure on `MonoidAlgebra A N`, whose total operation on `Σ_u a_u u`, with `a_u`
in A and u in N, is `∏_u Σ_k λᵏ(a_u) uᵏ tᵏ`. Prove that it is special and that it is the only
special λ-ring structure on `MonoidAlgebra A N` for which the coefficient map from A is a morphism
of λ-rings and every u in N is a line element.

Transport this structure to `MvPolynomial (Fin d) A` from the monoid algebra of
`Multiplicative (Fin d →₀ ℕ)`. Prove that the symmetric polynomials form a λ-subring, that the
span of the monomials divisible by the last variable is a λ-ideal, so that setting the last
variable to zero is a morphism of λ-rings, and that the λ-operations therefore define a special
λ-ring structure on Λ over A in which each degree component of `λᵏ(f)` is computed in any
sufficiently large finite alphabet. Prove that it is the only special λ-ring structure on Λ over
A for which the coefficient map from A and the base change from Λ over ℤ are morphisms of
λ-rings, the structure on Λ over ℤ being the case `A = ℤ` with the binomial structure. Prove
`λⁿ(e_1) = e_n` and that the Adams operations are `a f ↦ ψⁿ(a) ψ_n(f)` for a in A and f in Λ
over ℤ, with `ψ_n` as in §4.1.

Prove the universal property: for a special λ-ring A and a in A there is exactly one morphism of
λ-rings `ev_a` from Λ over ℤ to A with `ev_a(e_1) = a`, and `ev_a(e_n) = λⁿ(a)`,
`ev_a(p_n) = ψⁿ(a)`, `ev_a(h_n) = (−1)ⁿ λⁿ(−a)`. Prove that `ev_a` is natural in A under
morphisms of λ-rings. (Macdonald I.2 and I.8; Knutson,
*λ-rings and the representation theory of the symmetric group*, Chapter I.)

*Needs:* §4.1; SchemeKTheoryOperations §6.2.1 for pre-λ-structures and the line-monomial
structure on a monoid algebra over ℤ, and §6.2.2 for special λ-rings and the Adams operations;
SchurWeyl §7.5 for the free generation of Λ by the `e_r`.

**Checks.**

- `A = ℤ` with the binomial structure and `a = d ≥ 0`: `ev_d(e_n) = C(d, n)`, the value of
  `e_n` at d variables equal to 1, and `ev_d(p_n) = d`.
- `a = −1` in ℤ: `ev(e_n) = (−1)ⁿ`, `ev(h_1) = −1`, `ev(h_n) = 0` for `n ≥ 2`, and
  `ev(p_n) = −1`. This is not the evaluation at one variable equal to −1, which has
  `p_2 ↦ 1`.
- A line element u of A: `ev_u(e_n) = 0` for `n ≥ 2` and `ev_u(p_n) = uⁿ`.
- In `MonoidAlgebra ℤ N` with N free on q, `λ²(1 + q) = q` and `λ²(2) = 1`.

### 4.3 Plethysm

For a commutative ring A, an A-algebra B with a special λ-ring structure, f in Λ over A and g in
B, define the plethysm `f[g]` as the image of f under the A-linear extension of `ev_g`: the
coefficients of the outer function pass through the bracket. Prove that `f ↦ f[g]` is an
A-algebra homomorphism and that `p_n[g] = ψⁿ(g)`, `e_n[g] = λⁿ(g)` and
`h_n[g] = (−1)ⁿ λⁿ(−g)`. The case used throughout is B the ring Λ over A, with A a special
λ-ring and the structure of §4.2; there `f[p_1] = f`.

For f and g in Λ over ℤ and h in a special λ-ring prove `(f[g])[h] = f[g[h]]`, and prove
`p_n[f] = f[p_n] = ψ_n(f)` and `p_n[p_m] = p_(nm)`. Prove uniqueness: a function `P : Λ × Λ → Λ`
over ℤ such that `f ↦ P(f, g)` is a ring homomorphism for each g, `g ↦ P(p_n, g)` is a ring
homomorphism for each `n ≥ 1`, and `P(p_n, p_m) = p_(nm)`, is the plethysm. For f in Λ over A with
`Δ f = Σ f₁ ⊗ f₂`, and g, h in B, prove `f[g + h] = Σ f₁[g] f₂[h]`, `f[−g] = (S f)[g]` and
`f[0] = ε(f)`. For an integer c prove `p_n[c g] = c p_n[g]`, and for a line element t of B prove
`p_n[t g] = tⁿ p_n[g]`. For f in Λ over ℤ and g in Λ over ℤ homogeneous of degree d prove
`ω(f[g]) = f[ω g]` when d is even and `ω(f[g]) = (ω f)[ω g]` when d is odd. (Macdonald I.8;
Stanley, Chapter 7, Appendix 2; Loehr and Remmel, *A computational and combinatorial exposé of
plethystic calculus*.)

*Needs:* §§2.1, 4.1–4.2.

**Checks.**

- `h_2[h_2] = s_((4)) + s_((2,2))`, `e_2[h_2] = s_((3,1))`, `h_2[e_2] = s_((2,2)) + s_((1,1,1,1))`
  and `e_2[e_2] = s_((2,1,1))`. The first two satisfy
  `h_2[h_2] − e_2[h_2] = p_2[h_2] = m_((4)) + m_((2,2))` and `h_2[h_2] + e_2[h_2] = h_2²`.
- `h_2[2 p_1] = 2 h_2 + h_1²`, not `4 h_2`; `p_2[2 p_1] = 2 p_2`, not `4 p_2`; and for a line
  element q, `p_2[q p_1] = q² p_2` and `h_2[q p_1] = q² h_2`.
- `p_2[−p_1] = −p_2`, while the substitution `x_i ↦ −x_i` fixes `p_2`.
- Plethysm is not commutative: `h_2[e_2] ≠ e_2[h_2]`.
- `ω(h_2[h_2]) = s_((1,1,1,1)) + s_((2,2)) = h_2[e_2]`, with `h_2` of even degree, and
  `ω(h_2[h_1]) = e_2 = (ω h_2)[ω h_1]`, with `h_1` of odd degree.

### 4.4 Plethysm by monomials and the standard substitutions

Let N be a commutative monoid and `P = Σ_u c_u u` an element of `MonoidAlgebra ℤ N`, read as an
alphabet in which the letter u occurs `c_u` times, `c_u` an integer. For f in Λ over a
commutative ring A define `f[P]` in `MonoidAlgebra A N` as the image of f under the A-linear
extension of `ev_P`, for the line-monomial structure of §4.2 on `MonoidAlgebra ℤ N`; no λ-ring
structure on A is used. Prove the description by substitution of monomials: `f ↦ f[P]` is the
specialization of §3.1 with

```text
Σ_n h_n[P] tⁿ = ∏_u (1 − u t)^(−c_u),    Σ_n e_n[P] tⁿ = ∏_u (1 + u t)^(c_u),
```

the products over the support of P, and `p_n[P] = Σ_u c_u uⁿ`. When every `c_u` is nonnegative,
`f[P]` is the value `eval` of f at the family in which each letter u is repeated `c_u` times.
Deduce, for g in Λ over ℤ and every d, that the specialization of `f[g]` to d variables is
`f[P]` for P the specialization of g, an integer combination of monomials in the `x_i`; and that
if f and g, both over ℤ, have nonnegative monomial coordinates, then so has `f[g]`.

Write `X = p_1`, let A be a special λ-ring, and let f be in `Λⁿ` over A. Prove the following
standard substitutions.

- **Sum of alphabets.** Under the identification of `Λ ⊗ Λ` with functions symmetric separately
  in two alphabets, by the specialization of §1.5, the coproduct `Δ f` is
  `f[X + Y]`: its image in the polynomial ring on `Fin d ⊕ Fin e` is `f[P]` for
  `P = Σ_i x_i + Σ_j y_j`. This holds over every commutative ring A.
- **Negative alphabet.** `f[−X] = S f = (−1)ⁿ ω f`, so `ω f = (−1)ⁿ f[−X]`,
  `h_n[−X] = (−1)ⁿ e_n` and `p_n[−X] = −p_n`.
- **Scaling.** For a line element t of A, `f[t X] = tⁿ f`.
- **The alphabet `X(1 − t)`.** For a line element t of A, `f ↦ f[X(1 − t)]` is the A-algebra
  endomorphism of Λ over A with `h_n ↦ Σ_(i+j=n) (−t)^j h_i e_j`, and it sends `p_k` to
  `(1 − tᵏ) p_k`.
- **Finite geometric alphabets.** For a line element q of A and `k ≥ 0`,
  `f[1 + q + ⋯ + q^(k−1)]` is the principal specialization `ps_(k,q)(f)` of §3.2, and `f[k]` is
  the value of f at k variables equal to 1.
- **The alphabets `1/(1 − q)` and `X/(1 − q)`.** Take `A = ℤ[q]` with q a line element and f in
  Λ over ℤ. The coefficient of each power of q in `f[1 + q + ⋯ + q^(k−1)]` is constant for large
  k, and the limit in `ℤ⟦q⟧` is the stable principal specialization `ps_q(f)` of §3.3; it is
  written `f[1/(1 − q)]`. Likewise `f[X(1 + q + ⋯ + q^(k−1))]` converges coefficientwise in Λ
  over `ℤ⟦q⟧` as k grows; the limit is written `f[X/(1 − q)]`. It is the ring homomorphism from Λ
  over ℤ to Λ over `ℤ⟦q⟧` with `h_n ↦ Σ_(μ ⊢ n) ps_q(m_μ) h_μ`, it sends `p_r` to
  `p_r (1 − qʳ)⁻¹`, and its `ℤ⟦q⟧`-linear extension is inverse to the `ℤ⟦q⟧`-linear extension of
  `f ↦ f[X(1 − q)]`.

(Macdonald I.8; Loehr and Remmel.)

*Needs:* §§1.5, 2.1, 3.1–3.3, 4.2–4.3; SchemeKTheoryOperations §§6.2.1–6.2.2; SchurWeyl §7.7 for
the specialization of Δ to two alphabets; Mathlib `MonoidAlgebra`, `PowerSeries`.

**Checks.**

- N free on one generator q: `h_2[1 + q] = 1 + q + q²`, `e_2[1 + q] = q`, `p_2[1 + q] = 1 + q²`,
  the values at the two letters 1 and q, and `h_2[1 + q] = ps_(2,q)(h_2)`.
- Integers count letters and elements of N are letters: `p_2[2] = 2` and `h_2[2] = 3`, while
  `p_2[q] = q²` and `h_2[q] = q²`.
- `h_1[−1] = −1` and `h_n[−1] = 0` for `n ≥ 2`, from the series `1 − t`; and `p_2[−1] = −1`.
  The value of `p_2` at one variable equal to −1 is 1: the alphabet `−1` is not the letter −1.
- `h_n[1 − q] = 1 − q` for every `n ≥ 1`, from `(1 − q t)/(1 − t)`.
- `h_2[X(1 − t)] = h_2 − t h_1 e_1 + t² e_2`; setting `t = 1` in the result gives
  `h_2 − h_1² + e_2 = 0`, the value `ε(h_2)` at the empty alphabet.
- `h_1[1/(1 − q)] = 1 + q + q² + ⋯`, and `h_1[X/(1 − q)] = h_1 (1 − q)⁻¹`, with
  `ps_q(m_((1))) = (1 − q)⁻¹`.

### 4.5 The plethystic exponential

Let A be a special λ-ring and work in the completion `Λ̂` of §1.4 over A. Prove that the λ-ring
structure of Λ over A extends uniquely to a special λ-ring structure on `Λ̂` in which, for every
k and d, the degree-d component of `λᵏ(g)` depends only on the components of g of degree at most
d; with it the plethysm `f[g]` of §4.3 is defined for f in Λ over A and g in `Λ̂`. Let `Λ̂⁺` be
the ideal of the families with degree-0 component zero. Prove that for f in `Λⁿ` and g in `Λ̂⁺`
the degree-k component of `f[g]` vanishes for `k < n`, and define `f[g] = Σ_n f_n[g]` for f in
`Λ̂` and g in `Λ̂⁺`. For `Ω = Σ_n h_n` of §1.4 this is the plethystic exponential
`Ω[g] = Σ_n h_n[g]`.

Prove `Ω[X] = Ω`, `Ω[f + g] = Ω[f] Ω[g]`, `Ω[−X] = Σ_n (−1)ⁿ e_n = Ω⁻¹`, and that `Ω[·]` is a
bijection from `Λ̂⁺` onto the elements of `Λ̂` with degree-0 component 1; define the plethystic
logarithm as its inverse. Prove, for a line element t of A, that the degree-n components of
`Ω[t X]`, `(ω Ω)[t X]` and `Ω[X(1 − t)]` are `h_n tⁿ`, `e_n tⁿ` and
`Σ_(i+j=n) (−t)^j h_i e_j`; for `A = ℤ[t]` with t a line element, the first two are the
coefficients of the series `H(t)` and `E(t)` of §1.4. Prove that when A is a ℚ-algebra,
`Ω[g] = exp(Σ_(k ≥ 1) p_k[g]/k)`.

Prove Littlewood's identities in `Λ̂` over ℤ: `Σ_λ s_λ = Ω[h_1 + e_2]`, the sum over all
partitions; `Σ_λ s_λ = Ω[h_2]`, the sum over the partitions with all parts even; and
`Σ_λ s_λ = Ω[e_2]`, the sum over the partitions whose conjugate has all parts even. Prove that
in d variables, under the map of §1.4, the three right sides are
`∏_i (1 − x_i)⁻¹ ∏_(i<j) (1 − x_i x_j)⁻¹`, `∏_(i ≤ j) (1 − x_i x_j)⁻¹` and
`∏_(i<j) (1 − x_i x_j)⁻¹`. One route proves the first from the symmetry
`RSK(Aᵀ) = (Q(A), P(A))` of SchurWeyl §7.2, under which the symmetric matrices of natural numbers
correspond to single semistandard tableaux; the third from the first by the Pieri rule, since
every diagram λ contains exactly one diagram μ whose columns all have even length with λ/μ a
horizontal strip, so that the first sum is Ω times the third; and the second from the third by
the rule `ω(f[g]) = f[ω g]` of §4.3. (Macdonald I.2, I.5 and I.8; Loehr and Remmel.)

*Needs:* §§1.4, 4.2–4.4; SchurWeyl §7.2, and §7.5 for the Pieri rule for `h_r s_μ` in Λ.

**Checks.**

- The degree-2 component of `Ω[X + X]` is `2 h_2 + h_1²`, as in §4.3.
- `Ω[p_2]` has components `h_n[p_2] = ψ_2(h_n)` in degree `2n` and 0 in odd degrees.
- Degree 2 of the Littlewood identities: `h_2 + e_2 = s_((2)) + s_((1,1))`, `h_2 = s_((2))` and
  `e_2 = s_((1,1))`. Degree 4 of the second: `h_2[h_2] = s_((4)) + s_((2,2))`.
- `Ω[X(1 − t)]` has degree-1 component `(1 − t) h_1`, and every component of positive degree
  becomes 0 on setting `t = 1`.
- The diagram `(3)` contains `∅` and no other diagram with all columns of even length; `(3)/∅`
  is a horizontal strip. The diagram `(2,1)` contains `(1,1)`, with `(2,1)/(1,1)` a horizontal
  strip, while `(2,1)/∅` is not one.

### 4.6 The internal coproduct, the internal product and Kronecker coefficients

Define the internal coproduct `δ : Λ →ₐ[R] Λ ⊗[R] Λ` as the algebra homomorphism with
`δ(h_n) = C_n`, the Cauchy element of §1.5, using the free generation of Λ by the `h_r`. Prove
`δ(e_n) = C′_n` and
`δ(p_n) = p_n ⊗ p_n`; that δ is coassociative and cocommutative with counit the specialization
`h_n ↦ 1`, the evaluation at the single variable 1; and that under the specialization of §1.5 to two
alphabets the image of `δ(f)` is the value of f at the family of products `x_i y_j`, which is `f[P]`
of
§4.4 for `P = Σ_(i,j) x_i y_j` and is written `f[XY]`. In this notation the Cauchy identity of
§1.5 reads `h_n[XY] = Σ_(λ ⊢ n) s_λ[X] s_λ[Y]` for every n, the degree-n part of the identity
usually written `Ω[XY] = Σ_λ s_λ[X] s_λ[Y]`, and `p_n[XY] = p_n[X] p_n[Y]`. Prove the
distributivity `(Δ ⊗ id) ∘ δ = (id ⊗ id ⊗ m) ∘ (id ⊗ τ ⊗ id) ∘ (δ ⊗ δ) ∘ Δ`, with m the
multiplication and τ the swap of the middle factors.

Define the internal product `∗` on `Λⁿ` by `⟨f ∗ g, h⟩ = ⟨f ⊗ g, δ h⟩`, and extend it to Λ with
products of elements of different degrees equal to 0. Prove that on `Λⁿ` it is commutative and
associative with unit `h_n`, that `⟨f ∗ g, h⟩` is symmetric in its three arguments, that
`e_n ∗ f = ω f` and `ω(f ∗ g) = (ω f) ∗ g`, and that `p_λ ∗ p_μ` is `z_λ p_λ` when `λ = μ` and 0
otherwise. Define the Kronecker coefficient `g(λ, μ, ν) = ⟨s_λ ∗ s_μ, s_ν⟩` over ℤ for partitions
of the same n. Prove that it is symmetric in its three arguments, that `g(λ, μ, (n))` is 1 when
`λ = μ` and 0 otherwise, `g(λ, μ, (1ⁿ))` is 1 when `λ = μᵗ` and 0 otherwise,
`g(λᵗ, μᵗ, ν) = g(λ, μ, ν)`, and `δ(s_λ) = Σ_(μ,ν) g(λ, μ, ν) s_μ ⊗ s_ν`.

Prove that the Frobenius characteristic carries the pointwise product of class functions to the
internal product: for class functions φ, φ′ on `Equiv.Perm (Fin n)` over ℂ,
`ch(φ φ′) = ch(φ) ∗ ch(φ′)` for ch the stable Frobenius characteristic of SchurWeyl §7.6. Deduce
that
`g(λ, μ, ν)` is the multiplicity of the Specht character `χ^ν` in `χ^λ χ^μ`, a natural number.
(Macdonald I.7; Grinberg–Reiner, Exercise 2.9.4 and Remark 2.9.5.)

*Needs:* §§1.5, 2.1, 3.1, 4.4; SchurWeyl §7.5 for the free generation by the `h_r`, §7.6 for the
stable Frobenius characteristic with `ch(χ^λ) = s_λ`, and SchurWeyl
§4.4, whose
Kronecker transpose comparisons of Specht modules give the two transpose identities for
`g(λ, μ, ν)` on taking characters.

**Checks.**

- `s_((2,1)) ∗ s_((2,1)) = s_((3)) + s_((2,1)) + s_((1,1,1))`: the square of the character with
  values `(2, 0, −1)` is `(4, 0, 1)`.
- `s_((1,1)) ∗ s_((1,1)) = s_((2))`, the unit of `Λ²`.
- `δ(h_1²) = (h_1 ⊗ h_1)² = h_1² ⊗ h_1²`, while `Δ(h_1²) = h_1² ⊗ 1 + 2 h_1 ⊗ h_1 + 1 ⊗ h_1²`:
  the two coproducts differ.
- Over 𝔽₂ the formula for `p_λ ∗ p_μ` gives `p_((2)) ∗ p_((2)) = 0`, consistent
  with `p_((2)) = p_((1,1))` there and `p_((1,1)) ∗ p_((1,1)) = 2 p_((1,1)) = 0`.

### 4.7 Permutation characters and the cycle index

Let `Equiv.Perm (Fin n)` act on a finite set Y. Prove that the Frobenius characteristic of the
permutation character `σ ↦ #{y ∈ Y : σ y = y}` is `Σ_(μ ⊢ n) o_μ m_μ`, where `o_μ` is the number of
orbits on Y of the Young subgroup of μ, the sum being read in Λ over ℂ. For a subgroup G of
`Equiv.Perm (Fin n)` define the cycle index `Z_G` in `Λⁿ` over ℤ as `Σ_(μ ⊢ n) o_μ m_μ` for Y
the set of cosets of G, so that its image over ℂ is the characteristic of the permutation
character on the cosets. Prove that in Λ over ℚ, `|G| · Z_G = Σ_(g ∈ G) p_(cyc(g))`, with
`cyc(g) = Equiv.Perm.partition g` the partition of n formed by the cycle lengths of g, fixed
points included. Prove Pólya's theorem: for every commutative ring A and `x : Fin d → A`, the
value at x of the image of `Z_G` in Λ over A, under `eval_x` of §3.1, is
`Σ_c ∏_(i) x_(c(i))` over a set of representatives c of the orbits of G on the colourings
`Fin n → Fin d`.

For natural numbers `m ≥ 1` and n prove that the characteristic of the permutation character of
`Equiv.Perm (Fin (m n))` on the set partitions of `Fin (m n)` into n blocks of m elements is
`h_n[h_m]`, and for all m and n that the coefficient of `m_γ` in `h_n[h_m]` is the number of
multisets of n multisets of m natural numbers in which each `i` occurs `γ_i` times in total.
(Macdonald I.7 and I.8; Stanley §7.24.)

*Needs:* §§1.1, 1.5, 3.1, 4.3–4.4; SchurWeyl §7.6 for the stable Frobenius characteristic; Tau Ceti
`RepresentationTheory/Symmetric/YoungSubgroup.lean`, `TauCeti.zPart`; Mathlib
`Equiv.Perm.partition`, `MulAction.orbitRel`, `Finpartition`.

**Checks.**

- `G` trivial: `Z_G = p_1ⁿ`, and the orbit count is `dⁿ`. `G` the whole group: `Z_G = h_n`.
- `G` generated by a 4-cycle in `Equiv.Perm (Fin 4)`: `Z_G = (p_1⁴ + p_2² + 2 p_4)/4`, and at
  two colours `(16 + 4 + 4)/4 = 6` necklaces.
- `m = n = 2`: three set partitions of four points into two pairs, and
  `h_2[h_2] = s_((4)) + s_((2,2))` has value `1 + 2 = 3` at the identity.

### 4.8 The cycle index of an action on a finite set

Let a finite group G act on a finite set S with n elements. For a bijection `β : S ≃ Fin n`, the
image of G in `Equiv.Perm (Fin n)` under the action transported by β has a cycle index (§4.7);
prove that it does not depend on β, and call it `Z_(G,S)` in `Λⁿ` over ℤ. Prove
`|G| · Z_(G,S) = Σ_(g ∈ G) p_(cyc(g))` in Λ over ℚ, with `cyc(g)` the partition of n formed by the
cycle lengths of the permutation of S induced by g, fixed points included, and Pólya's theorem for
the colourings `S → Fin d` in the form of §4.7. Deduce that for every natural number c,
`|G| · #(orbits of G on S → Fin c) = Σ_(g ∈ G) c^(ℓ(cyc(g)))`. (Pólya; Macdonald I.7, Examples;
Stanley, Definition 7.24.1, Theorem 7.24.4 and Corollary 7.24.6.)

*Source:* Pólya 1937; Bergeron–Labelle–Leroux, for cycle index series <!-- UNVERIFIED: pp. 87 and
314 for plethysm of cycle indices -->; EC2 §7.24; Axiom
`EnumerativeCombinatorics/SymmetricFunction/PolyaEnumeration.lean`.

*Needs:* §4.7; Mathlib `MulAction.toPermHom`, `Equiv.permCongrHom`, `MulAction.orbitRel`.

**Checks.**

- The rotations of a square acting on its four vertices, `c = 2`: `4 · 6 = 2⁴ + 2 + 2² + 2`, six
  necklaces. Counting only the nontrivial cycles of the identity would give `2⁰` in place of `2⁴`.
- `S_2 ≀ S_2` acting on `Fin 2 × Fin 2` has cycle index `(p_1⁴ + 2 p_1² p_2 + 3 p_2² + 2 p_4)/8`, which
  is `h_2[h_2] = (h_2² + ψ_2(h_2))/2` for `h_2 = (p_1² + p_2)/2`: the cycle index of the imprimitive
  action is the plethysm of the cycle indices.
- A trivial action of a group of order 3 on S: `3 · cⁿ = 3 cⁿ`, and `Z_(G,S) = p_1ⁿ`; the action
  need not be faithful.

### Examples

`h_2[h_2] = m_((4)) + m_((3,1)) + 2 m_((2,2)) + 2 m_((2,1,1)) + 3 m_((1,1,1,1))`: the coefficient
3 counts the pairings of four distinct letters, and the coefficient 2 of `m_((2,2))` counts
`{{a,a},{b,b}}` and `{{a,b},{a,b}}`.

### Dependencies

Layers 1–3; SchemeKTheoryOperations §§6.2.1–6.2.2; SchurWeyl §§4.4, 7.2 and 7.5–7.7.

## Layer 5: quasisymmetric and noncommutative symmetric functions

### 5.1 The ring of quasisymmetric functions

A polynomial p in `MvPolynomial (Fin d) R` is quasisymmetric when, for every k, every
`a : Fin k → ℕ` with all values positive and every pair of strictly increasing maps
`φ, φ′ : Fin k → Fin d`, the coefficients in p of `∏_i x_(φ i)^(a_i)` and of
`∏_i x_(φ′ i)^(a_i)` are equal. Prove that the quasisymmetric polynomials form a subalgebra
containing the symmetric polynomials, stable under setting the last variable to zero. Define
`QSymⁿ` over R as the module of families of quasisymmetric homogeneous polynomials of degree n,
one for each d, compatible under setting the last variable to zero, and QSym as the direct sum,
with its graded commutative R-algebra structure, in the same way as
the degree-n modules and the stable ring `Λ_R` of SchurWeyl §7.5. Construct the injective
graded algebra map `ι : Λ → QSym` and the injective algebra map from QSym to `MvPowerSeries ℕ R`,
and characterize its image as the power series of bounded degree whose coefficients satisfy the
displayed condition for strictly increasing maps into ℕ.

For a composition `α = (a_0, …, a_(k−1))` of n define the monomial quasisymmetric function `M_α`,
the sum of the monomials `∏_i x_(φ i)^(a_i)` over the strictly increasing φ, and the
fundamental quasisymmetric function `F_α = Σ_β M_β` over the compositions β of n that refine α.
Prove that the `M_α` form an R-basis of QSym and the `F_α` do; that
`M_α = Σ_β (−1)^(ℓ(β) − ℓ(α)) F_β` over the β refining α; that `F_α` is the sum of the monomials
`x_(i_1) ⋯ x_(i_n)` over the weakly increasing sequences with `i_j < i_(j+1)` whenever j is in the
subset of α; and that `ι(m_λ) = Σ M_α` over the compositions α whose parts, sorted, are λ.

Prove the product rules. `M_α M_β = Σ_γ M_γ` over the quasi-shuffles of α and β: the sequences
obtained by shuffling the parts of α and β and then replacing any number of disjoint adjacent
pairs consisting of a part of α followed by a part of β by their sums, counted with
multiplicity. For permutations u of `Fin a` and v of `Fin b` with descent compositions α and β,
`F_α F_β = Σ_w F_(comp(w))` over the shuffles w of the word of u with the word of v shifted by
a, where `comp(w)` is the descent composition of w.

Construct the coproduct `Δ M_α = Σ_(i=0)^k M_((a_0, …, a_(i−1))) ⊗ M_((a_i, …, a_(k−1)))`, the
counit, and the Hopf algebra structure on QSym, as Mathlib `Bialgebra` and `HopfAlgebra`
instances. Prove that Δ corresponds to splitting an alphabet into an initial and a final segment,
that `Δ F_α = Σ F_β ⊗ F_γ` over the pairs with `β · γ = α` or `β ⊙ γ = α`, that ι is a morphism of
Hopf algebras, and the antipode formulas `S(M_α) = (−1)^(ℓ(α)) Σ_γ M_γ` over the γ that `αʳ`
refines, and `S(F_α) = (−1)ⁿ F_(αᵗ)`. Construct the involutions ρ with `ρ(F_α) = F_(αʳ)` and κ
with `κ(F_α) = F_(αᶜ)`. Prove that both are algebra automorphisms, that ρ reverses the order of
the variables in every finite alphabet and restricts to the identity on Λ, and that κ restricts to
ω on Λ. (Gessel, *Multipartite P-partitions and inner products of skew Schur functions*; Stanley
§7.19; Grinberg–Reiner, Propositions 5.1.7, 5.2.8 and 5.2.15, Theorem 5.1.11 and Definition 5.2.4;
Malvenuto and Reutenauer; Luoto–Mykytiuk–van Willigenburg, Chapter 3.)

*Needs:* Layer 1; SchurWeyl §7.5 for the construction of the stable ring and §7.7 for its Hopf
structure; Mathlib `Composition`, `Bialgebra`, `HopfAlgebra`, `MvPowerSeries`.

*In Tau Ceti:* for polynomials, `MvPolynomial.IsQuasisymmetric`, the subalgebra
`TauCeti.quasisymmetricSubalgebra`, `MvPolynomial.IsSymmetric.isQuasisymmetric`,
`MvPolynomial.IsQuasisymmetric.aeval_snoc_zero` for setting the last variable to zero, and the
polynomials `M_α` as `TauCeti.monomialQuasisymmetric`; the stable ring, the `F_α`, the Hopf structure
and the involutions are not part of them.

*Suggested form:* in finitely many variables, `F` is `fundamentalQuasisymmetric` in `Suggested.lean`,
with the check `isQuasisymmetric_fundamentalQuasisymmetric`.

**Checks.**

- `F_((2)) = M_((2)) + M_((1,1)) = ι(h_2)` and `F_((1,1)) = M_((1,1)) = ι(e_2)`.
- `M_((2,1))` contains `x_0² x_1` and not `x_0 x_1²`, so it is not symmetric;
  `ι(m_((2,1))) = M_((2,1)) + M_((1,2))`.
- `M_((1)) M_((1)) = M_((2)) + 2 M_((1,1))`, and `F_((1)) F_((1)) = F_((2)) + F_((1,1))` from the
  shuffles `01` and `10`.
- `Δ M_((2,1)) = M_((2,1)) ⊗ 1 + M_((2)) ⊗ M_((1)) + 1 ⊗ M_((2,1))` has no term
  `M_((1)) ⊗ M_((2))`: the coproduct is not cocommutative.
- `S(M_((1,1))) = M_((1,1)) + M_((2))`, which is `S(e_2) = h_2`; and `S(F_((2))) = F_((1,1))`.

### 5.2 P-partitions

Let P be a finite poset with n elements and `γ : P → ℕ` an injective labelling. The
`(P, γ)`-partitions, which are order-preserving maps `P → ℕ`, strict on the pairs `s < t` with
`γ(s) > γ(t)`, the linear extensions `w ∈ LinExt P`, the `(w, γ)`-partitions, and the decomposition of
the set of `(P, γ)`-partitions as the disjoint union over `LinExt P` of the sets of
`(w, γ)`-partitions are those of LabelledPosetsAndRankSelection §§1.1–1.2.

Define `K_(P,γ)` in `QSymⁿ` as the sum of `∏_(s ∈ P) x_(f(s))` over the `(P, γ)`-partitions f, its
component in d variables being the sum over the f with values below d; prove that the components are
quasisymmetric and compatible under setting the last variable to zero. Write `comp(γ ∘ w)` for the
descent composition of the label word of w, whose subset of `{1, …, n − 1}` is the set of the `j + 1`
with `γ(w(j + 1)) < γ(w(j))`. Prove:

- *The sum over one word.* For `w ∈ LinExt P`, the sum of `∏_(s ∈ P) x_(f(s))` over the
  `(w, γ)`-partitions f is `F_(comp(γ ∘ w))`. The substitution `i_(j+1) = f(w(j))` turns the
  `(w, γ)`-partitions into the sequences `i_1 ≤ ⋯ ≤ i_n` of §5.1.
- *The fundamental expansion.* `K_(P,γ) = Σ_(w ∈ LinExt P) F_(comp(γ ∘ w))`, by the decomposition.
- *Products.* For the disjoint union of two labelled posets with no relations between them and an
  injective labelling restricting to the given relative orders, K is the product of the two.
- *Dependence on the labelling.* `K_(P,γ)` depends on γ only through the set of covering pairs
  `s ⋖ t` with `γ(s) > γ(t)`, since the set of `(P, γ)`-partitions does.

(Gessel, Theorem 1; Grinberg–Reiner, Propositions 5.2.9 and 5.2.10, Theorem 5.2.11 and Lemma 5.2.17;
Stanley, *Enumerative Combinatorics* 2, §7.19.)

*Source:* Gessel 1984, Theorem 1; Grinberg–Reiner, Proposition 5.2.10 for one word and Theorem
5.2.11 for the expansion; EC2 Lemma 7.19.3 for one word and Cor 7.19.5 for the expansion, with
Theorem 7.19.4 (2nd ed. p. 395) the decomposition; Axiom
`EnumerativeCombinatorics/PPartition/SkewSchurFundamental.lean`.

*Needs:* §5.1; LabelledPosetsAndRankSelection §§1.1–1.2; Mathlib `PartialOrder`, `Fintype`.

**Checks.**

- A chain `s < t` with `γ(s) < γ(t)`: `K = F_((2))`. With `γ(s) > γ(t)`: `K = F_((1,1))`.
- A two-element antichain: two linear extensions, `K = F_((2)) + F_((1,1)) = F_((1))²`. A constant
  map belongs to the word without descent only, and contributes one `x_i²`, not two.
- `P = {r < s, r < t}` with `γ(r) = 1`, `γ(s) = 0`, `γ(t) = 2`: the label words `1 0 2` and `1 2 0`
  give `K = F_((1,2)) + F_((2,1))`.
- The empty poset: one linear extension, the empty word, and `K = 1`.

### 5.3 Gessel's expansion and the major index

Prove Gessel's expansion: for diagrams `μ ≤ λ` with `|λ| − |μ| = n`,
`ι(s_(λ/μ)) = Σ_T F_(comp(T))`, the sum over the standard skew tableaux T of shape λ/μ (SchurWeyl
§7.1), with `comp(T)` the descent composition of §2.6. One route applies §5.2 to the poset of cells
of λ/μ, ordered componentwise and labelled row by row from the bottom row to the top row, each row
from left to right. The labels then increase along rows and decrease down columns, so the partitions
of this labelled poset are the semistandard tableaux of shape λ/μ. The linear extension w listing
the cells of a standard tableau T in the order of their entries has the label word `γ ∘ w`, and this
word descends at i exactly when i is a descent of T.

Construct the algebra map `ps_q : QSym → R⟦q⟧` whose value on f is the coefficientwise limit of
the values of the components of f at `x_i = q^i`, and prove that its restriction along ι is the
stable principal specialization of §3.3. Prove `ps_q(F_α) · ∏_(k=1)^n (1 − q^k) = q^(comaj(α))`
for a composition α of n, where `comaj(α) = Σ (n − s)` over the s in the subset of α. Deduce, for
a diagram λ with n cells, the identities in `ℤ[q]`

```text
(Σ_T q^(maj(T))) · ∏_(u ∈ λ) [h(u)]_q = q^(n(λ)) · [n]_q!
```

and the same with `comaj(T)` in place of `maj(T)`, the sums over
`T : TauCeti.StandardYoungTableau λ`, with `maj` and `comaj` as in §2.6; the passage from comaj to maj
uses that ρ fixes Λ. (Gessel; Stanley §§7.19 and 7.21; Grinberg–Reiner §5.2.)

*Source:* Gessel 1984; Grinberg–Reiner, Theorem 5.2.11 with the labelled poset of a skew shape in the
proof of Corollary 5.2.22; EC2 Thm 7.19.7 and Cor 7.21.5; Axiom
`EnumerativeCombinatorics/PPartition/SkewSchurFundamental.lean`.

*Needs:* §§2.2, 2.6, 3.3, 5.1–5.2; SchurWeyl §7.1 for standard skew tableaux; Tau Ceti
`TauCeti.StandardYoungTableau`, `YoungDiagram.hookLength`.

*Suggested form:* in finitely many variables, Gessel's expansion is
`skewSchurPoly_eq_sum_fundamentalQuasisymmetric`, with the straight case
`diagramSchurPoly_eq_sum_fundamentalQuasisymmetric`, and the major-index formula is
`sum_pow_majorIndex_mul_prod_hookLength` in `Suggested.lean`, with `majorIndex`.

**Checks.**

- `λ = (2,1)`: the tableau with rows `0 1 / 2` has descent subset `{2}` and composition `(2,1)`;
  the tableau with rows `0 2 / 1` has `{1}` and `(1,2)`. In two variables
  `F_((2,1)) + F_((1,2)) = x_0² x_1 + x_0 x_1²`. The major indices are 2 and 1 and the comajor
  indices 1 and 2: `(q + q²) [3]_q = q · [3]_q!`.
- `λ = (2,2)`: the tableaux `0 1 / 2 3` and `0 2 / 1 3` have major indices 2 and `1 + 3 = 4`,
  and `(q² + q⁴) [3]_q [2]_q [2]_q = q² [4]_q!`.
- The skew shape `(2,1)/(1)`: the two tableaux of §2.6 give `F_((1,1)) + F_((2)) = ι(h_1²)`.
- The column `(1,1)` has one standard tableau, with the entry 1 below the entry 0, so one
  descent, and `ι(e_2) = F_((1,1))`. Counting a descent when `i + 1` lies in a higher row would
  give `F_((2)) = ι(h_2)`.

### 5.4 Noncommutative symmetric functions and duality

Define NSym over R as `FreeAlgebra R ℕ`, the generator r standing for `H_(r+1)`, graded with
`H_n` in degree n. For a composition α define `H_α` as the product of the `H` of its parts, in
order, and prove they form a basis. Construct the Hopf algebra structure with
`Δ H_n = Σ_(i+j=n) H_i ⊗ H_j`, `H_0 = 1`; it is cocommutative and not commutative. Define the
elementary generators by `Σ_(i+j=n) (−1)^i E_i H_j = 0` for `n ≥ 1`, `E_0 = 1`, and the ribbon
basis `R_α = Σ_β (−1)^(ℓ(α) − ℓ(β)) H_β` over the β that α refines. Prove
`H_α = Σ_β R_β` over the β that α refines, `R_α R_β = R_(α · β) + R_(α ⊙ β)` for nonempty α, β,
and `S(H_n) = (−1)ⁿ E_n`.

Construct the pairing `NSym × QSym → R` with `⟨H_α, M_β⟩ = δ_(αβ)`. Prove `⟨R_α, F_β⟩ = δ_(αβ)`,
that the pairing is perfect in each degree, and that it is a Hopf pairing:
`⟨a b, f⟩ = ⟨a ⊗ b, Δ f⟩` and `⟨Δ a, f ⊗ g⟩ = ⟨a, f g⟩`. Construct the surjective Hopf morphism
`π : NSym → Λ` with `π(H_n) = h_n`, and prove `π(E_n) = e_n`, `π(R_α) = r_α`, the ribbon Schur
function of §2.3, and the adjunction `⟨π(a), f⟩ = ⟨a, ι(f)⟩` between the Hall form and the
pairing. Deduce that `⟨r_α, r_β⟩` is the number of permutations w of `Fin n` such that w has
descent composition α and `w⁻¹` has descent composition β. (Gelfand, Krob, Lascoux, Leclerc,
Retakh and Thibon, *Noncommutative symmetric functions*; Grinberg–Reiner, Theorems 5.4.2 and
5.4.10 and Corollary 5.4.3.)

*Needs:* §§2.3, 5.1, 5.3; Mathlib `FreeAlgebra`, `HopfAlgebra`.

**Checks.**

- `H_1 H_2 ≠ H_2 H_1` in NSym, and both map to `h_1 h_2`.
- `R_((1,1)) = H_1 H_1 − H_2 = E_2`, and `π(R_((1,1))) = e_2`.
- `n = 3`: `⟨r_((2,1)), r_((2,1))⟩ = ⟨s_((2,1)), s_((2,1))⟩ = 1`. The permutations with descent
  subset `{2}` are `0 2 1` and `1 2 0` in one-line notation; the first is its own inverse, and
  the inverse of the second is `2 0 1`, with descent subset `{1}`.

### 5.5 The universal property of QSym

Let B be an R-bialgebra with a grading by submodules `B_n`, `n ≥ 0`, for which the multiplication
and comultiplication are graded and the unit map from R to `B_0` is bijective, and let
`ζ : B →ₐ[R] R` be an algebra homomorphism. For a composition `α = (a_0, …, a_(k−1))` let `ζ_α` be
the composite of the iterated comultiplication `B → B^(⊗k)`, the projection onto
`B_(a_0) ⊗ ⋯ ⊗ B_(a_(k−1))`, and `ζ^(⊗k)`. Prove that `Ψ(h) = Σ_(α ⊨ n) ζ_α(h) M_α` for h in `B_n`
defines a morphism of graded bialgebras `Ψ : B → QSym` with `ζ_Q ∘ Ψ = ζ`, where `ζ_Q` is the
evaluation `x_0 ↦ 1`, `x_i ↦ 0` for `i ≥ 1`, and that it is the only one. Prove that the morphism
for `B = Λ` and ζ the evaluation at the single variable 1 is ι. (Aguiar, Bergeron and Sottile,
*Combinatorial Hopf algebras and generalized Dehn–Sommerville relations*, Theorem 4.1, over a
field, with finite-dimensional components; Grinberg–Reiner, Theorem 7.1.3, over a commutative ring.)

*Needs:* §5.1; Mathlib `Bialgebra`, `GradedAlgebra`.

**Checks.**

- `ζ_Q(M_α) = 1` for α with at most one part and 0 otherwise.
- `B = Λ`, `h = h_2`: `ζ_((2))(h_2) = 1` and `ζ_((1,1))(h_2) = ζ(h_1) ζ(h_1) = 1`, so
  `Ψ(h_2) = M_((2)) + M_((1,1))`.
- `B = Λ`, `h = e_2`: `ζ_((2))(e_2) = 0`, since `e_2` vanishes in one variable, and
  `Ψ(e_2) = M_((1,1))`.

### 5.6 The rank of QSym, the image of ι and ribbon coordinates

Prove that `QSymⁿ` is free of rank `2^(n−1)` for `n ≥ 1` and of rank 1 for `n = 0`. Prove that an
element of QSym lies in `ι(Λ)` exactly when its coordinates in the basis `M_α` agree on any two
compositions with the same multiset of parts. Prove that for f in `Λⁿ`,
`ι(f) = Σ_α ⟨f, r_α⟩ F_α`, the sum over the compositions α of n, with `r_α` the ribbon Schur
function of §2.3. (Grinberg–Reiner, §5.1, Corollary 5.4.3 and Theorem 5.4.10; Luoto–Mykytiuk–van
Willigenburg, Chapter 3; Stanley, §7.19 and Proposition 7.19.2, Corollary 7.23.6.)

*Source:* Grinberg–Reiner, Definition 5.1.1 and the basis `M_α` after it for the rank, and the
adjunction of Corollary 5.4.3 with Theorem 5.4.10(b) for the ribbon coordinates; EC2 Prop 7.19.2,
Cor 7.23.6; Axiom
`EnumerativeCombinatorics/SymmetricFunction/QuasiSymmetric/{Symmetric,BorderStripSchur}.lean`.

*Needs:* §§2.3, 5.1, 5.4.

**Checks.**

- `n = 3`: `QSym³` has rank 4 and `Λ³` rank 3.
- `ι(h_2) = F_((2))`, since `⟨h_2, r_((2))⟩ = 1` and `⟨h_2, r_((1,1))⟩ = ⟨h_2, e_2⟩ = 0`; and
  `ι(s_((2,1))) = F_((2,1)) + F_((1,2))`, both ribbons being `s_((2,1))`, as in §5.3.
- `M_((2,1))` has coordinates 1 at `(2,1)` and 0 at `(1,2)`, so it is not in `ι(Λ)`.

### Examples

`ι(s_((2,2))) = F_((2,2)) + F_((1,2,1))`, from the two standard tableaux of §5.3.

### Dependencies

Layers 1–3; SchurWeyl §§7.1, 7.5 and 7.7; LabelledPosetsAndRankSelection §§1.1–1.2; Mathlib's
compositions and Hopf algebra classes.

## Layer 6: wreath products and plethysm

### 6.1 The block embedding of Sₖ ≀ Sₘ

Let ι and κ be types. The imprimitive action embeds `Sym(κ) ≀ Sym(ι)` in `Equiv.Perm (ι × κ)`;
Tau Ceti proves the embedding injective when κ is nonempty and identifies its image with the
permutations that permute the fibres `{i} × κ`. Prove that the image of the base group
`ι → Equiv.Perm κ` is the fibre subgroup `TauCeti.fiberSubgroup Prod.fst`, the Young subgroup
`∏_i Sym({i} × κ)`, and that the image of the embedding is the normalizer of the fibre subgroup,
for all ι and κ. For `ι = Fin m`, `κ = Fin k` and `k ≥ 1`, prove that transport along
`finProdFinEquiv` sends the fibre subgroup to `TauCeti.youngSubgroup` of the partition of `km`
into m parts equal to k.

For `w = (f, v)` prove that `w^ℓ` maps `(i, b)` to `(i, g b)`, with ℓ the length of the cycle of v
through i and g the cycle product of w at i; that the cycle products at two points of one cycle
of v are conjugate; and, for finite ι and κ, the cycle type of the block permutation: its
cycle-type partition (`Equiv.Perm.partition`) is the sum, over the cycles c of v, of the parts
`ℓ(c) · a`, a running over the parts of the cycle-type partition of the cycle product at any
point of c, fixed points included. (Macdonald, Chapter I, Appendix B; James–Kerber, Chapter 4;
Stanley, Chapter 7, Appendix 2.)

*Source:* James–Kerber, §§4.1–4.2; Macdonald I, Appendix B
<!-- UNVERIFIED: sections of James–Kerber and Macdonald -->; EC2 p. 449; Axiom
`EnumerativeCombinatorics/SymmetricGroupCharacter/{WreathNormalizer,WreathCycles}.lean`.

*Needs:* Tau Ceti `TauCeti.WreathProduct`, `TauCeti.PermutationWreathProduct.mul_left`,
`TauCeti.WreathProduct.imprimitiveToPerm`, `TauCeti.WreathProduct.imprimitiveToPerm_injective`,
`TauCeti.WreathProduct.mem_range_imprimitiveToPerm_iff`, `TauCeti.fiberSubgroup`,
`TauCeti.youngSubgroup`, `TauCeti.youngSubgroup_eq_fiberSubgroup`; Mathlib
`Subgroup.normalizer`, `Equiv.Perm.partition`, `Function.minimalPeriod`, `finProdFinEquiv`,
`Equiv.permCongrHom`.

*Suggested form:* `cycleProduct`, `range_imprimitiveToPerm_comp_inl`,
`range_imprimitiveToPerm_eq_normalizer` and `parts_partition_imprimitiveToPerm` in
`Suggested.lean`.

**Checks.**

- `Nat.card (Sₖ ≀ Sₘ) = (k!)^m m!` (`TauCeti.WreathProduct.card`). For `k = 1` the embedding is
  onto `Equiv.Perm (Fin m × Fin 1)` and the fibre subgroup is trivial.
- `k = m = 2`: the image in `S_4` has order 8 and is the normalizer of `⟨(0 1), (2 3)⟩`. The
  element with `v` the swap, `f(0) = 1` and `f(1)` the swap is the 4-cycle `(0 3 1 2)`: one cycle
  of v of length 2 with cycle product the swap, of cycle type `(2)`, gives the part `2 · 2`. The
  transposition `(1 2)` is not in the image: it moves 1 to the other block and fixes 0.
- `k = 0`, `m = 2`: the wreath product has order 2 and `Equiv.Perm (Fin 2 × Fin 0)` is trivial,
  so the embedding is not injective.

### 6.2 The representation σ ≀ τ and its character

For a group D, a field k, a representation σ of D on M and a representation τ of `Equiv.Perm ι` on
N, with ι finite, define `σ ≀ τ` as the representation of `D ≀ Sym(ι)` on
`(⨂_(i ∈ ι) M) ⊗ N` given by the tensor product (`Representation.tprod`) of
`Representation.wreathTensor σ ι` with τ pulled back along the projection to the top group
(`SemidirectProduct.rightHom`). Prove that it is functorial in σ and in τ, intertwining maps and
equivalences going to intertwining maps and equivalences, and that for finite-dimensional M and
N it has dimension `(dim M)^|ι| · dim N` and character
`χ_(σ ≀ τ)(f, v) = χ_τ(v) · ∏_c χ_σ(g_c)`, the product over the cycles c of v with `g_c` the
cycle product at any point of c.

Prove the sum over the base group: for D finite, v in `Equiv.Perm ι` and functions `F_c` from D to
a commutative semiring indexed by the cycles of v,
`Σ_(f : ι → D) ∏_c F_c(g_c(f, v)) = |D|^(|ι| − #cycles(v)) · ∏_c Σ_(g ∈ D) F_c(g)`. (Macdonald,
Chapter I, Appendix B; James–Kerber, Chapter 4; Stanley, Chapter 7, Appendix 2.)

The character formula is `Representation.trace_wreathTensor`, whose ordered product along a cycle
is the cycle product at its representative, multiplied by `Representation.char_tensor`.

*Source:* James–Kerber, §4.3, for the character of `σ ≀ τ`; Macdonald I, Appendix B
<!-- UNVERIFIED: sections of James–Kerber and Macdonald -->; EC2 p. 449; Axiom
`EnumerativeCombinatorics/SymmetricGroupCharacter/WreathCycles.lean`.

*Needs:* §6.1; Tau Ceti `Representation.wreathTensor`, `Rep.wreathTensorFunctor`,
`Representation.trace_wreathTensor`; Mathlib `Representation.tprod`,
`Representation.char_tensor`, `SemidirectProduct.rightHom`.

*Suggested form:* `wreathRep`, `character_wreathRep` and `sum_prod_cycleProduct` in
`Suggested.lean`.

**Checks.**

- D trivial, M of dimension 2, `ι = Fin 2`, τ trivial of dimension 1: `σ ≀ τ` at the swap is the
  swap of the two tensor factors, of trace 2, the value at the single cycle; a product over the
  points of ι would give 4.
- `ι = Fin 1`: the character at `(f, 1)` is `χ_τ(1) χ_σ(f(0))`, the case of
  `TauCeti.WreathProduct.finOneEquiv`.
- `D = S_2`, σ the sign, `ι = Fin 2`, v the swap: the cycle product of `(f, v)` is `f(0) f(1)`, so
  the character at `(f, v)` is `χ_τ(v) · sgn(f(0)) sgn(f(1))`.

### 6.3 The Frobenius characteristic of a wreath-induced character

For a subgroup H of `Equiv.Perm (Fin n)` and a complex class function ψ of H, prove
`ch_n(Ind_H ψ) = |H|⁻¹ Σ_(h ∈ H) ψ(h) p_(cyc(h))` in `Λⁿ` over ℂ, with `Ind_H` the induction
`Subgroup.indClassFunction H` and `cyc(h)` the cycle-type partition; this is the stable form of
`TauCeti.frobeniusCharacteristic_indClassFunction`.

Let `k ≥ 1` and `m ≥ 0`, and let `W_(k,m)` be the image of the block embedding of `Sₖ ≀ Sₘ` in
`Equiv.Perm (Fin (m k))` (§6.1, transported along `finProdFinEquiv`), identified with `Sₖ ≀ Sₘ`
through it. Let σ and τ be finite-dimensional complex representations of `Sₖ` and of `Sₘ`. The
Frobenius characteristics of their characters have integral Schur coordinates, so they are the
images of unique G in `Λᵏ` and F in `Λᵐ` over ℤ. Prove Theorem A2.8: the Frobenius characteristic
of `Ind_(W_(k,m)) χ_(σ ≀ τ)` is the image over ℂ of the plethysm `F[G]` of §4.3.

One route: the formula above, the cycle types of §6.1 and `p_ν[g] = ∏_i ψ_(ν_i)(g)` (§4.3) give
`(k!^m m!)⁻¹ Σ_(f,v) χ_τ(v) ∏_c χ_σ(g_c) ψ_(ℓ(c))(p_(cyc(g_c)))`; the base-group sum of §6.2 turns
the sum over f into `k!^m ∏_c ψ_(ℓ(c))(ch χ_σ)`, and the cycle-type formula for `ch χ_τ` finishes.
(Macdonald, Chapter I, §8 and Appendix A; James–Kerber, Chapter 5; Stanley, Theorem A2.8.)

*Source:* Macdonald I, Appendix A; James–Kerber, §5.4
<!-- UNVERIFIED: sections of James–Kerber and Macdonald -->; EC2 Thm A2.8 (2nd ed. Thm A2.2.3, p. 724)
<!-- UNVERIFIED: that the second edition's A2.2.3 is this theorem -->; Axiom
`EnumerativeCombinatorics/SymmetricGroupCharacter/{InducedCharacteristic,WreathInduction}.lean`.

*Needs:* §§4.1, 4.3, 6.1–6.2; SchurWeyl §7.6 for the stable Frobenius characteristic and its
cycle-type formula; Tau Ceti `TauCeti.stableFrobeniusCharacteristic`,
`TauCeti.stableFrobeniusCharacteristic_eq_sum_stablePsumPart`,
`TauCeti.frobeniusCharacteristic_indClassFunction`, `Subgroup.indClassFunction`,
`TauCeti.ClassFunction.ofCharacter`, `TauCeti.ClassFunction.comap`,
`TauCeti.mem_virtualCharacters_iff_forall_exists_stableSchurBasis_repr_eq_intCast`,
`TauCeti.SymmetricFunction.map_injective`; Mathlib `MonoidHom.ofInjective`.

*Suggested form:* `wreathEmbedding`, `wreathEmbedding_injective`, `wreathClassFunction` and
`stableFrobeniusCharacteristic_indClassFunction_wreathClassFunction` in `Suggested.lean`, stated
for every operation with the properties that characterize plethysm in §4.3 (`IsPlethysm`; §4.3's
existence and uniqueness of plethysm is `existsUnique_isPlethysm`).

**Checks.**

- `k = m = 2`, σ and τ trivial: the induced character is the permutation character of `S_4` on
  the three pairings of four points, and its characteristic is `h_2[h_2] = s_((4)) + s_((2,2))`,
  as in §4.7.
- `k = m = 2`, σ the sign and τ trivial: `h_2[e_2] = s_((2,2)) + s_((1,1,1,1))`, of dimension
  `2 + 1 = 3 = 24/8`. With σ trivial and τ the sign it is `e_2[h_2] = s_((3,1))`: the outer
  function comes from the top group, and exchanging the roles changes the answer.
- `m = 1` and τ the trivial representation of dimension 1: `W_(k,1)` is all of `Sₖ`,
  `ch χ_τ = p_1` and the statement is `ch χ_σ = p_1[ch χ_σ]`. `m = 0` and τ of dimension r: both
  sides are r, in degree 0.

### 6.4 Schur positivity of plethysm

Prove that if f and g in Λ over ℤ have nonnegative coordinates in the Schur basis, then so has
`f[g]`; in particular `s_λ[s_μ]` is a nonnegative integer combination of Schur functions for all
diagrams λ and μ. (Macdonald I.8 and Chapter I, Appendix A; Stanley, Theorem A2.7.)

The route is through §6.3. By §4.3 and the Littlewood–Richardson rule it suffices to treat
`f = s_λ`. Writing g as a sum of Schur functions and expanding
`s_λ[g_1 + g_2] = Σ_(α, β) c^λ_(αβ) s_α[g_1] s_β[g_2]` (§4.3 with the coproduct formula of §2.2)
reduces to `g = s_μ`. For `μ = ∅`, `s_λ[1]` is 1 when λ has at most one row and 0 otherwise
(§4.4). For `μ ≠ ∅`, §6.3 with σ and τ the Specht modules of μ and λ gives
`s_λ[s_μ] = ch(Ind χ_(σ ≀ τ))`. Its Schur coordinates are the pairings `⟨χ^ν, Ind χ_(σ ≀ τ)⟩`
(`TauCeti.stableSchurBasis_repr_stableFrobeniusCharacteristic`), by Frobenius reciprocity
(`TauCeti.frobenius_reciprocity_classFunction`) pairings of two characters of `W_(k,m)`, and these
are dimensions of spaces of intertwining maps (`FDRep.scalar_product_char_eq_finrank_equivariant`).

*Source:* Macdonald I.8, with the positivity proved in Appendix A to Chapter I <!-- UNVERIFIED:
placement in Macdonald -->; EC2 Thm A2.7; Axiom
`EnumerativeCombinatorics/SymmetricFunction/Plethysm/SchurPositivity.lean`.

*Needs:* §§2.2, 4.3–4.4, 6.3; SchurWeyl §7.2 for the Littlewood–Richardson rule with natural
coefficients and §7.6 for `ch(χ^λ) = s_λ`; Tau Ceti
`TauCeti.stableFrobeniusCharacteristic_spechtCharacter`,
`TauCeti.stableSchurBasis_repr_stableFrobeniusCharacteristic`,
`TauCeti.frobenius_reciprocity_classFunction`; Mathlib
`FDRep.scalar_product_char_eq_finrank_equivariant`.

A second proof reads `s_λ[s_μ]` as the character of a composite of rational representations of
general linear groups, ClassicalGroups §4.4.

*Suggested form:* `schurBasis_repr_nonneg` in `Suggested.lean`.

**Checks.**

- `h_2[h_2] = s_((4)) + s_((2,2))` and `e_2[h_2] = s_((3,1))` (§4.3).
- The hypothesis on f is needed: `p_2[s_((1))] = p_2 = s_((2)) − s_((1,1))`. So is the hypothesis
  on g: `h_2[p_2] = ψ_2(h_2) = m_((4)) + m_((2,2)) = s_((4)) − s_((3,1)) + s_((2,2))`.
- `s_((1,1))[1] = 0`, `h_3[0] = ε(h_3) = 0` and `1[g] = 1`.

### Examples

For `k = m = 2` the four products of the characters 1 and sgn of `S_2` give, by §6.3,
`h_2[h_2] = s_((4)) + s_((2,2))`, `h_2[e_2] = s_((2,2)) + s_((1,1,1,1))`, `e_2[h_2] = s_((3,1))`
and `e_2[e_2] = s_((2,1,1))`, each of dimension 3, the index of `W_(2,2)` in `S_4`. The four
characters `σ ≀ τ` are the four linear characters of `W_(2,2)`, so the sum
`s_((4)) + s_((3,1)) + 2 s_((2,2)) + s_((2,1,1)) + s_((1,1,1,1)) = (p_1⁴ + p_2²)/2` is the
characteristic of the permutation character of `S_4` on the twelve cosets of the centre
`⟨(0 1)(2 3)⟩` of `W_(2,2)`.

### Dependencies

Layers 2 and 4; SchurWeyl §§7.2 and 7.6; Tau Ceti's wreath products, tensor induction, class
functions and stable Frobenius characteristic.

## Worked examples

- **Degree 2 in every basis.** `s_((2)) = h_2 = m_((2)) + m_((1,1)) = (p_1² + p_2)/2 = F_((2))`
  and `s_((1,1)) = e_2 = m_((1,1)) = (p_1² − p_2)/2 = F_((1,1))`.
- **One plethysm five ways.** `h_2[h_2]` is `s_((4)) + s_((2,2))` (§4.3), the cycle index of the
  dihedral group of order 8 acting on four points (§4.7), the generating function of multisets
  of two unordered pairs (§4.7), the Frobenius characteristic of the trivial character of
  `S_2 ≀ S_2` induced to `S_4` (§6.3), and has value 3 under `sf` (§3.4).
- **The shape (2,1).** Hook lengths 3, 1, 1; two standard tableaux; `q + q²` at the principal
  specialization in two variables (§3.2); `F_((2,1)) + F_((1,2))` (§5.3); ribbon function of both
  `(2,1)` and `(1,2)` (§2.3).

## Scope and ownership

This roadmap owns: the stable monomial basis with the embedding into power series, the product
bases, the forgotten basis, the transition matrices with the Gale–Ryser theorem, the completion of
Λ with the series Ω, the Cauchy and dual Cauchy elements and the dual-basis criterion (Layer 1);
the self-duality of the Hopf structure, the adjoint operators, Bernstein operators and the
straightening rule, skew Schur functions in Λ with the coproduct formula and the adjoint Pieri and
Murnaghan–Nakayama rules, the skew Jacobi–Trudi identities, Frobenius coordinates and Giambelli's
formula, ribbon Schur functions, the skew Cauchy identity and the descents of standard skew
tableaux (Layer 2); specializations and their convolution, the principal specializations with the
hook-content formula in q, the exponential specialization and MacMahon's box formula in q on finite
arrays (Layer 3); the Adams operations and their adjoints, the line-monomial structure over a
special λ-ring, the special λ-ring structure on Λ and its universal property, plethysm with its
description by monomials and its standard substitutions, the plethystic exponential `Ω[·]` on the
completion with Littlewood's identities, the internal coproduct and product, Kronecker
coefficients, the cycle index and Pólya's theorem (Layer 4); quasisymmetric functions with their
two bases and Hopf structure, the quasisymmetric generating function of a labelled poset with its
fundamental expansion, Gessel's expansion and the major-index formula, noncommutative symmetric
functions, their duality with QSym and the universal property of QSym (Layer 5); the block
embedding of `Sₖ ≀ Sₘ` with the normalizer of a Young subgroup and the cycle types of block
permutations, the representation `σ ≀ τ` with its character, the Frobenius characteristic of a
wreath-induced character and the Schur positivity of plethysm (Layer 6). It also owns the Cauchy
kernels in two infinite alphabets and the finite-variable involution `ω_d` with the multiplicative
bases of `Λ_d` (§§1.6–1.7), the expansions of `s_ν h_μ` and `s_ν e_μ` (§2.5), the values `m_μ(1ⁿ)`,
the content polynomial, Aitken's formula, the exponential specialization on `Λ̂` and the
q-exponential specialization (§3.6), the cycle index of an action on a finite set (§4.8), and the
rank of `QSymⁿ`, the image of ι and the ribbon coordinates (§5.6).

Left to named roadmaps: the ring Λ, its Schur basis, the generators `e_r`, `h_r`, `p_r` with their
free generation, the Hall form with the power-sum norms, ω, the Hopf structure, both Jacobi–Trudi
identities for straight shapes, the Pieri rules, the rational power-sum presentation, skew
tableaux, jeu de taquin, Knuth equivalence, the Littlewood–Richardson rule, evacuation, RSK, the
Frobenius characteristic with its induction product and the Murnaghan–Nakayama rule belong to
RepresentationTheory/SchurWeyl Layer 7. Pre-λ-rings, special λ-rings and Adams operations on a
general ring belong to SchemeKTheoryOperations §§6.2.1–6.2.2. Gaussian binomial coefficients
belong to ArithmeticStatisticsPartIV §3.2. Hives, honeycombs and puzzles belong to
TensorProductCombinatorics. The Hall–Littlewood polynomials in finitely many variables belong to
SmoothRepresentationsOfLocalGroups §SR.4.3. FiniteReductiveGroups §5.5 states the q-hook formula
`s_μ(1, t, t², …) = t^(n(μ)) ∏ (1 − t^h)⁻¹` in `ℤ⟦t⟧` as part of Green's degree formula; §3.3
constructs the stable principal specialization over every commutative ring and its values on the
`e_r`, `h_r`, `p_r` and `s_λ`. Lozenge tilings belong to
DimerModelsAndLozengeTilings. Plane partitions as finitely supported arrays, their solid diagrams and
generating functions, reverse plane partitions and the Hillman–Grassl correspondence belong to
PlanePartitions, which also carries the box formula of §3.5 from antitone maps
`Fin a × Fin b → Fin (c + 1)` to its arrays. Labelled posets, linear extensions, `(P, γ)`-partitions,
their decomposition by linear extensions and their generating functions in variables indexed by the
elements of P belong to LabelledPosetsAndRankSelection. The plethystic
calculus on power series in a deformation variable belongs to HabiroNahmSeries §5.1 and
HabiroCyclotomicCompletions §1.1; §4.5 is the plethystic exponential on the completion of Λ.
MotivicStructuresInModuliOfCurves asks RepresentationTheory/SchurWeyl for a completed ring of
symmetric functions with a Laurent variable h and its own filtration; §§1.4 and 4.5 build the
completion `Λ̂` over a special λ-ring of coefficients, with no Laurent variable.

Outside this roadmap: Hall–Littlewood, Jack and Macdonald symmetric functions; LLT polynomials;
Schur P- and Q-functions and shifted tableaux; Schubert and Grothendieck polynomials; polynomial
functors, of which ClassicalGroups §4.4 treats the composites of rational representations of
general linear groups; the classification of the irreducible characters of wreath products `G ≀ Sₙ`,
which belongs to PSHAlgebras §3.3;
the ring structure of the big Witt vectors on the group of §3.1; power sums of the first and
second kind in NSym.

## Exact supplier contracts

### From Mathlib

- **Symmetric polynomials.** `MvPolynomial.IsSymmetric`, `esymm`, `hsymm`, `psum`, `msymm`,
  `esymmPart`, `hsymmPart`, `psumPart` (`RingTheory/MvPolynomial/Symmetric/Defs.lean`);
  `MvPolynomial.psum_eq_mul_esymm_sub_sum` (`Symmetric/NewtonIdentities.lean`);
  `MvPolynomial.expand` (`Algebra/MvPolynomial/Expand.lean`); `MvPolynomial.aeval`.
- **Power series.** `MvPowerSeries`, `PowerSeries`, `PowerSeries.derivative`.
- **Partitions, diagrams and compositions.** `Nat.Partition`, `YoungDiagram`,
  `YoungDiagram.transpose`, `SemistandardYoungTableau`; `Composition`, `Composition.boundaries`,
  `compositionEquiv` (`Combinatorics/Enumerative/Composition.lean`).
- **Coalgebras.** `Coalgebra`, `Bialgebra`, `HopfAlgebra`
  (`RingTheory/Bialgebra/Basic.lean`, `RingTheory/HopfAlgebra/Basic.lean`); `FreeAlgebra`;
  `DirectSum.GAlgebra`, `GradedAlgebra`.
- **Linear algebra.** `LinearMap.BilinForm`, `Module.Basis.toDual`, `Matrix.det`,
  `Matrix.det_vandermonde`, `TensorProduct`.
- **Permutations.** `Equiv.Perm.partition`, `MulAction.orbitRel`, `Finpartition`,
  `Function.minimalPeriod`, `Equiv.permCongrHom`, `finProdFinEquiv`, `MulAction.toPermHom`.
- **Groups and representations.** `SemidirectProduct`, `SemidirectProduct.rightHom`,
  `Subgroup.normalizer`, `MonoidHom.ofInjective`; `Representation.tprod`,
  `Representation.character`, `Representation.char_tensor`,
  `FDRep.scalar_product_char_eq_finrank_equivariant` (`RepresentationTheory/Character.lean`).
- **Power series in two alphabets and finite alphabets.** `MvPowerSeries.rename`,
  `MvPowerSeries.killCompl` (`RingTheory/MvPowerSeries/Rename.lean`), `PowerSeries.exp`,
  `PowerSeries.subst`; `MvPolynomial.symmetricSubalgebra`, `MvPolynomial.esymmAlgEquiv`.

Mathlib states no ring of symmetric functions in infinitely many variables, no quasisymmetric
functions and no plethysm. The fundamental theorem
of symmetric polynomials is Mathlib's (`MvPolynomial.esymmAlgEquiv`,
`RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`). The Lean
Zulip thread "Symmetric Functions" in the stream "Is there code for X?" recommends realising the
symmetric functions as a limit of graded rings of symmetric polynomials or as the free algebra on
the elementary symmetric functions, and advises against taking symmetric power series in
countably many variables as the carrier. The stable ring of SchurWeyl §7.5 follows the first
recommendation, and the power series of §§1.1 and 1.4 are images of it, not a second carrier.

### From Tau Ceti

- **Finite Schur theory** (`RingTheory/MvPolynomial/Symmetric/Schur/*.lean`):
  `TauCeti.schurPoly`, `TauCeti.diagramSchurPoly`, `TauCeti.schurPoly_mul_alternant`,
  `TauCeti.msymmBasis`, `TauCeti.schurPolyBasis`, `TauCeti.hallInner`,
  `TauCeti.hallInner_hsymmPart_msymm`, `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`,
  `TauCeti.hsymmPart_eq_sum_kostkaNumber_smul_schurPoly`,
  `TauCeti.sum_aeval_schurPoly_mul_aeval_schurPoly`,
  `TauCeti.mk_sum_aeval_schurPoly_mul_aeval_schurPoly`,
  `TauCeti.aeval_hsymm_prod_eq_sum_finsuppAntidiag` (`Symmetric/Complete/Basic.lean`),
  `TauCeti.hsymm_mul_schurPoly`,
  `TauCeti.esymm_mul_schurPoly`, `TauCeti.psum_mul_schurPoly`, `TauCeti.skewSchurPoly`
  (`Schur/Skew.lean`), `TauCeti.sum_range_hsymm_mul_neg_one_pow_mul_esymm`
  (`Symmetric/Complete/Elementary.lean`), `TauCeti.adjoin_psum_Icc_eq_symmetricSubalgebra`
  (`Symmetric/PowerSum/Basis.lean`),
  `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`.
- **Tableaux** (`Combinatorics/Young/` and its subdirectories `StandardTableau/`, `HookLength/`,
  `LittlewoodRichardson/`; dominance in `Combinatorics/Enumerative/Partition/Dominance.lean`):
  `TauCeti.shapePartition`, `YoungDiagram.InterlacedBy`, `YoungDiagram.IsVerticalStrip`,
  `TauCeti.BoundedSSYT`, `TauCeti.kostkaNumber`,
  `TauCeti.kostkaNumber_self`, `TauCeti.kostkaNumber_ne_zero_iff`,
  `TauCeti.SkewSemistandardYoungTableau`, `TauCeti.LRTableau`,
  `TauCeti.StandardYoungTableau`, `TauCeti.standardCount`, `YoungDiagram.hookLength`,
  `YoungDiagram.armLength`, `YoungDiagram.legLength`, `YoungDiagram.IsRimHook`,
  `YoungDiagram.rimHookHeight`, `Nat.Partition.Dominates`.
- **Standard skew tableaux and rectangles**: `TauCeti.SkewStandardYoungTableau` with its `transpose` and
  `botEquiv` (`Combinatorics/Young/StandardTableau/Skew.lean`); `YoungDiagram.rect`
  (`Combinatorics/Young/Rect/Basic.lean`).
- **Quasisymmetric polynomials** (`RingTheory/MvPolynomial/Quasisymmetric/`):
  `MvPolynomial.IsQuasisymmetric`, `MvPolynomial.IsSymmetric.isQuasisymmetric`,
  `MvPolynomial.IsQuasisymmetric.aeval_snoc_zero`, `TauCeti.quasisymmetricSubalgebra`,
  `TauCeti.monomialQuasisymmetric`.
- **Characters** (`RepresentationTheory/Symmetric/`): `TauCeti.zPart`, the Young subgroups of
  `YoungSubgroup.lean`, `TauCeti.psumPart_eq_sum_card_fixedPoints_smul_msymm`
  (`PermutationModule/PowerSum.lean`).
- **The stable ring** (`RingTheory/MvPolynomial/Symmetric/Stable/`): `TauCeti.SymmetricFunction`,
  `TauCeti.stableSymmetricSubmodule`, `TauCeti.stableSymmetricProj_injective`, `TauCeti.stablePsum`,
  `TauCeti.SymmetricFunction.specialization`, `TauCeti.SymmetricFunction.map`,
  `TauCeti.SymmetricFunction.map_injective`, `TauCeti.SymmetricFunction.omega`,
  `TauCeti.SymmetricFunction.schurBasis`, `TauCeti.SymmetricFunction.toMvPowerSeries`,
  `TauCeti.SymmetricFunction.splitSpecialization`, `TauCeti.stableCauchy`,
  `TauCeti.stableDualCauchy`; `Nat.Partition.natMatrixCount`, `Nat.Partition.zeroOneMatrixCount`
  (`Combinatorics/Enumerative/Partition/`).
- **Class functions and the Frobenius characteristic**: `TauCeti.ClassFunction`,
  `TauCeti.ClassFunction.ofCharacter`, `TauCeti.ClassFunction.comap`
  (`RepresentationTheory/CharacterTable/ClassFunction/Basic.lean`); `Subgroup.indClassFunction`
  (`RepresentationTheory/Induction/ClassFunction.lean`);
  `TauCeti.frobenius_reciprocity_classFunction` (`RepresentationTheory/Induction/FrobeniusReciprocity.lean`);
  `TauCeti.frobeniusCharacteristic_indClassFunction` (`RepresentationTheory/Symmetric/InductionProduct.lean`);
  `TauCeti.stableFrobeniusCharacteristic`, `TauCeti.stableFrobeniusCharacteristic_spechtCharacter`,
  `TauCeti.stableFrobeniusCharacteristic_eq_sum_stablePsumPart`,
  `TauCeti.stableSchurBasis_repr_stableFrobeniusCharacteristic`,
  `TauCeti.mem_virtualCharacters_iff_forall_exists_stableSchurBasis_repr_eq_intCast`
  (`RepresentationTheory/Symmetric/Stable/FrobeniusCharacteristic.lean`).
- **Wreath products and tensor induction**: `TauCeti.WreathProduct`,
  `TauCeti.PermutationWreathProduct.mul_left`, `TauCeti.WreathProduct.card`,
  `TauCeti.WreathProduct.finOneEquiv`, `TauCeti.WreathProduct.imprimitiveToPerm`,
  `TauCeti.WreathProduct.imprimitiveToPerm_injective`,
  `TauCeti.WreathProduct.mem_range_imprimitiveToPerm_iff` (`GroupTheory/Perm/WreathProduct/Basic.lean`);
  `TauCeti.fiberSubgroup` (`GroupTheory/Perm/FiberSubgroup.lean`); `TauCeti.youngSubgroup`,
  `TauCeti.youngSubgroup_eq_fiberSubgroup` (`RepresentationTheory/Symmetric/YoungSubgroup/Basic.lean`);
  `Representation.wreathTensor`, `Rep.wreathTensorFunctor`, `Representation.trace_wreathTensor`
  (`RepresentationTheory/Tensor/Induction/{Basic,Trace}.lean`).
- **Weyl modules** (`RepresentationTheory/ClassicalGroups/`): `TauCeti.finrank_weylModuleOfShape`
  (`WeylModule/Character.lean`), `TauCeti.finrank_weylModuleOfShape_eq_prod_div`
  (`WeylModule/Dimension.lean`), `TauCeti.weylDimension_weightOfShape_mul_prod_hookLength`
  (`HookContent.lean`).

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.1 supplies bounded skew semistandard tableaux, the skew Schur polynomial as their
weight sum, with its agreement with `TauCeti.diagramSchurPoly` on straight shapes and its
stability under setting the last variable to zero, and standard skew tableaux. Section 7.2
supplies Littlewood–Richardson tableaux and the rule
`s_μ s_ν = Σ_κ c^κ_(μν) s_κ`, with the coefficient the number of Littlewood–Richardson tableaux
of shape κ/μ and content ν. Section 7.5 supplies the stable ring `Λ_R` as the direct sum of its
degree-n modules, with the specializations to each finite alphabet and the change of
coefficients, its Schur basis, the
families `e_r`, `h_r`, `p_r` and their free generation, the relation
`Σ_(i=0)^r (−1)^i e_i h_(r−i) = δ_(r,0)`, the Pieri rules, ω with `ω(s_λ) = s_(λᵗ)`, both
Jacobi–Trudi identities, the Hall form with `⟨s_λ, s_μ⟩ = δ_(λμ)` and
`⟨p_μ, p_ν⟩ = δ_(μν) z_μ`, and the rational
power-sum presentation with Newton's recursion. Section 7.6 supplies the stable Frobenius
characteristic over ℂ, an
isometry sending `χ^λ` to `s_λ` and the class function f to `Σ_μ f(μ) p_μ / z_μ`. Section 7.7
supplies the Hopf structure with its values on the three families of generators and the
comparison of Δ with the splitting of an alphabet `Fin d ⊕ Fin e`. Section 4.4 supplies the
Kronecker transpose comparisons of Specht modules used in §4.6.

### From TauCetiRoadmap.SchemeKTheoryOperations

Section 6.2.1 supplies pre-λ-rings, their morphisms, λ-ideals and quotients, λ-subrings, line
elements, the binomial structure on ℤ and the line-monomial structure on a monoid algebra over
ℤ. Section 6.2.2 supplies the universal product and iteration polynomials, special λ-rings with
their product and inverse-limit structures and the identity principle on line elements, and the
Adams operations with their multiplicativity,
`ψⁿ ψᵐ = ψ^(nm)` and `ψⁿ(l) = lⁿ` on a line element.

### From TauCetiRoadmap.LabelledPosetsAndRankSelection

Section 1.1 supplies labelled posets, the finite type `LinExt P` of linear extensions as bijections
`w : Fin n ≃ P` with `w(i) < w(j)` only if `i < j`, the order-preserving `(P, γ)`-partitions for an
injective labelling γ, and the dependence of their set on the descents of γ along covering pairs.
Section 1.2 supplies the `(w, γ)`-partitions and the statement that every `(P, γ)`-partition is a
`(w, γ)`-partition for exactly one w.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

Section 3.2 supplies the Gaussian polynomial in `ℕ[t]` and the Gaussian binomial coefficient at
an element of a commutative semiring, with the two Pascal recurrences and the product formula.

## Provenance

The main text of Stanley's *Enumerative Combinatorics* is formalized in Lean 4 over Mathlib by Axiom
Math, https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1 (Apache-2.0); blueprint at
https://enumerativecombinatorics.axiommath.ai/blueprint.html. The *Source:* lines point at its files
as places where a proof can be read. Its definitions are not prescriptive, and several differ from
this roadmap's conventions: its symmetric functions are power series in countably many variables, and
its tableau entries and labellings are numbered differently.

## References

EC2 is Stanley's second volume. Its theorem, equation and page numbers are those of the first edition
of 1999, with a locator in the second edition of 2023 added where it is marked `2nd ed.`.

- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press,
  1995. Chapter I, §§2–8 and Appendices A and B.
- R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999; 2nd ed.,
  2023. Chapter 7 with its Appendix 2.
- B. E. Sagan, *The Symmetric Group: Representations, Combinatorial Algorithms, and Symmetric
  Functions*, 2nd ed., Graduate Texts in Mathematics 203, Springer, 2001. Chapters 3 and 4.
- W. Fulton, *Young Tableaux*, London Mathematical Society Student Texts 35, Cambridge University
  Press, 1997. Chapters 2, 4 and 6.
- J. P. S. Kung, G.-C. Rota, C. H. Yan, *Combinatorics: The Rota Way*, Cambridge University Press,
  2009.
- L. Comtet, *Advanced Combinatorics*, Reidel, 1974.
- D. M. Bressoud, *Proofs and Confirmations: The Story of the Alternating Sign Matrix Conjecture*,
  Cambridge University Press, 1999.
- A. C. Aitken, *The monomial expansion of determinantal symmetric functions*, Proc. Roy. Soc.
  Edinburgh Sect. A 61 (1943), 300–310.
- R. M. Adin, Y. Roichman, *Standard Young tableaux*, in M. Bóna (ed.), *Handbook of Enumerative
  Combinatorics*, CRC Press, 2015, Chapter 14.
- G. Pólya, *Kombinatorische Anzahlbestimmungen für Gruppen, Graphen und chemische Verbindungen*,
  Acta Math. 68 (1937), 145–254.
- F. Bergeron, G. Labelle, P. Leroux, *Combinatorial Species and Tree-like Structures*, Encyclopedia
  of Mathematics and its Applications 67, Cambridge University Press, 1998.
- G. James, A. Kerber, *The Representation Theory of the Symmetric Group*, Encyclopedia of
  Mathematics and its Applications 16, Addison–Wesley, 1981. Chapters 4 and 5.
- I. M. Gessel, *Multipartite P-partitions and inner products of skew Schur functions*,
  Contemp. Math. 34 (1984), 289–301.
- I. M. Gelfand, D. Krob, A. Lascoux, B. Leclerc, V. S. Retakh, J.-Y. Thibon, *Noncommutative
  symmetric functions*, Adv. Math. 112 (1995), 218–348.
- M. Aguiar, N. Bergeron, F. Sottile, *Combinatorial Hopf algebras and generalized
  Dehn–Sommerville relations*, Compos. Math. 142 (2006), 1–30.
- D. Grinberg, V. Reiner, *Hopf algebras in combinatorics*, arXiv:1409.8356v7. Chapters 2 and 5,
  §6.6 and Chapter 7; result numbers are those of this version.
- C. Malvenuto, C. Reutenauer, *Duality between quasi-symmetric functions and the Solomon
  descent algebra*, J. Algebra 177 (1995), 967–982.
- K. Luoto, S. Mykytiuk, S. van Willigenburg, *An Introduction to Quasisymmetric Schur
  Functions*, Springer, 2013. Chapter 3.
- A. V. Zelevinsky, *Representations of Finite Classical Groups: A Hopf Algebra Approach*,
  Lecture Notes in Mathematics 869, Springer, 1981.
- N. A. Loehr, J. B. Remmel, *A computational and combinatorial exposé of plethystic calculus*,
  J. Algebraic Combin. 33 (2011), 163–198.
- D. Knutson, *λ-Rings and the Representation Theory of the Symmetric Group*, Lecture Notes in
  Mathematics 308, Springer, 1973.
