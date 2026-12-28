# Roadmap: Hall algebra of finite abelian p-groups

**Summary.** Fix a prime p. Every finite abelian p-group is a product of cyclic groups of orders
p^λ₁, p^λ₂, …, and the partition λ, its type, determines it up to isomorphism. For partitions λ,
μ, ν the Hall number `G^λ_{μν}(p)` counts the subgroups H of the group of type λ such that H has
type ν and the quotient by H has type μ. These counts are the structure constants of the Hall
algebra, the free abelian group on the types with product `u_μ u_ν = Σ_λ G^λ_{μν}(p) u_λ`. This
roadmap asks for the classical theory of Steinitz and Hall.

The headline theorems:

- Symmetry: for every finite abelian group G, exchanging the roles of subgroup and quotient does
  not change the count, so `G^λ_{μν}(p) = G^λ_{νμ}(p)`. With associativity this makes the Hall
  algebra a commutative ring.
- Explicit counts: for ν contained in λ, the number of subgroups of type ν in the group of type
  λ is a product of powers of p and Gaussian binomial coefficients, read off the conjugate
  partitions; and `G^λ_{μ(1^m)}(p)` vanishes unless λ/μ is a vertical strip of m cells, when it
  is given by a similar product.
- Steinitz's theorem: the Hall algebra is the polynomial ring over ℤ in the classes `u_{(1^r)}` of
  the elementary abelian groups, r ≥ 1. The ordered product of these classes along the columns of
  λ is `u_λ` plus classes dominated by λ.
- Hall polynomials: exactly one integer polynomial in p gives `G^λ_{μν}(p)` at every prime.

The theorems about the groups of type λ assume p prime; the symmetry holds for every finite
abelian group.

The roadmap builds on ArithmeticStatisticsPartIV, whose partition classes of finite abelian
p-groups and their cyclic representatives it copies; on Mathlib's structure theorem for finite
abelian groups and its duality for finite abelian groups; and on Tau Ceti's Young diagrams,
vertical strips and dominance order.

Layer 1 proves symmetry and associativity of Hall numbers. Layer 2 gives the two explicit counts.
Layer 3 defines the Hall product and proves Steinitz's theorem. Layer 4 derives the existence and
uniqueness of Hall polynomials.

## Conventions

- A class is a pair `⟨n, λ⟩` with `λ : Nat.Partition n` (`FinAbPGroupClass`, copied verbatim from
  ArithmeticStatisticsPartIV §3.3). Its representative for p is `A_λ = Π_i ZMod (p ^ λ_i)`, the
  parts in decreasing order (`FinAbPGroupClass.toGroup p`, copied verbatim from the same section).
  The empty partition of 0 gives the trivial group. The size `n` is written `|λ|`.
- `λ ⊆ μ` is inclusion of Young diagrams
  (`YoungDiagram.ofPartition λ ≤ YoungDiagram.ofPartition μ`). Conjugate parts are
  `λ'_j = #{i : λ_i ≥ j}` for `j ≥ 1`; in Lean `λ'_{j+1}` is
  `(YoungDiagram.ofPartition λ).colLen j` and the largest part `λ₁` is `rowLen 0`.
- `n(λ) = Σ_i (i − 1) λ_i` with the parts in decreasing order (`partitionN`); `n((1^m)) = m(m−1)/2`.
- `G^λ_{μν}(p)` (`hallCoeff p λ μ ν`) is the number of subgroups `H ≤ A_λ` with `H ≅ A_ν` and
  `A_λ / H ≅ A_μ`: the second index is the cotype (quotient), the third the type (subgroup), as in
  Macdonald. For arbitrary additive groups `hallNumber G A B` counts the subgroups `H ≤ G` with
  `G / H ≅ A` and `H ≅ B` (as a `Nat.card`, zero when there are infinitely many).
- The Gaussian binomial coefficient is that of ArithmeticStatisticsPartIV §3.2. For `0 ≤ k ≤ n`
  and q not a root of unity of order at most n it equals the quotient of products
  `[n; k]_q = Π_{i<k} (q^{n−i} − 1) / Π_{i<k} (q^{i+1} − 1)`, and the Lean statements write it out
  in this form, at `q = p` and at `q = p⁻¹`.
- `μ ⊴ λ` (λ dominates μ) is Tau Ceti's dominance `Nat.Partition.Dominates λ μ` for partitions of
  the same size: every partial sum of the parts of λ is at least that of μ.

## Layer 1: Hall numbers

### 1.1 Symmetry of Hall numbers

For every finite abelian group G and all abelian groups A and B, the number of subgroups H of G
with `G / H ≅ A` and `H ≅ B` equals the number with `G / H ≅ B` and `H ≅ A`. In particular
`G^λ_{μν}(p) = G^λ_{νμ}(p)`.

Lean: `hallNumber_comm`.

Route. Let `Ĝ` be the group of characters `G → ℂ` (Mathlib `AddChar G ℂ`). For `H ≤ G` let
`H^⊥ ≤ Ĝ` be the characters trivial on H. Characters trivial on H are the characters of `G / H`, so
`H^⊥ ≅ (G/H)^`. Restriction `Ĝ → Ĥ` has kernel `H^⊥`; its image has order
`|Ĝ| / |H^⊥| = |G| / |G/H| = |H| = |Ĥ|` (Mathlib `AddChar.card_eq`), so it is onto and
`Ĝ / H^⊥ ≅ Ĥ`. The map `H ↦ H^⊥` is a bijection from subgroups of G to subgroups of `Ĝ`, inverse
to taking the subgroup of `G ≅ Ĝ^` (Mathlib `AddChar.doubleDualEquiv`) annihilated by a subgroup
of `Ĝ`; the two maps are mutually inverse by the same order count. A finite abelian group is
isomorphic to its character group: by the structure theorem (Mathlib
`AddCommGroup.equiv_directSum_zmod_of_finite`) it is a finite product of groups `ZMod n` with
`n ≥ 1`, each isomorphic to its character group (Mathlib `AddChar.zmodAddEquiv`), and characters
of a finite product are products of characters. Hence `H ≅ B` and `G/H ≅ A` hold exactly when
`Ĝ / H^⊥ ≅ B` and `H^⊥ ≅ A`, so `hallNumber G A B = hallNumber Ĝ B A`; and
`hallNumber Ĝ B A = hallNumber G B A` because an isomorphism `G ≅ Ĝ` carries subgroups to
subgroups and preserves both conditions.

*Needs:* `AddChar.card_eq`, `AddChar.doubleDualEquiv`, `AddChar.zmodAddEquiv`,
`AddCommGroup.equiv_directSum_zmod_of_finite` (Mathlib).

(Schiffmann [S], Theorem 2.6 i) and its proof, for nilpotent modules over `𝔽_q[t]`, with the
transpose in place of characters.)

**Checks.**

- Finiteness of G is needed: for `G = ℤ`, `A = ZMod 2`, `B = ℤ` the subgroup `2ℤ` is the only
  subgroup with `ℤ / H ≅ ZMod 2` and `H ≅ ℤ`, so `hallNumber ℤ A B = 1`, while no subgroup of ℤ is
  isomorphic to `ZMod 2`, so `hallNumber ℤ B A = 0`.
- `G^{(2,1)}_{(2)(1)}(p) = G^{(2,1)}_{(1)(2)}(p) = p`: in `ZMod (p²) × ZMod p` the p + 1 subgroups
  of order p are the lines of the socle, and all but `p·ZMod (p²) × 0` have cyclic quotient; dually
  there are p cyclic subgroups of order p², each with quotient of order p.

### 1.2 Associativity of Hall numbers

For p prime and all classes λ, μ, ν, ρ,

`Σ_{β ⊢ |μ|+|ν|} G^β_{μν}(p) G^λ_{βρ}(p) = Σ_{γ ⊢ |ν|+|ρ|} G^λ_{μγ}(p) G^γ_{νρ}(p)`.

Lean: `hallCoeff_assoc`.

Route. Both sides count the chains `K ≤ L ≤ A_λ` with `K ≅ A_ρ`, `L / K ≅ A_ν` and
`A_λ / L ≅ A_μ`. On the left, sort the chains by the type β of `A_λ / K`: there are `G^λ_{βρ}(p)`
choices of K, and the subgroups `L / K` of `A_λ / K ≅ A_β` with type ν and cotype μ are
`G^β_{μν}(p)` in number, by the correspondence theorem. On the right, sort by the type γ of L:
there are `G^λ_{μγ}(p)` choices of L and then `G^γ_{νρ}(p)` choices of K inside `L ≅ A_γ`. Both
sorts need the classification step: a group of order `p^k` all of whose elements have p-power
order is isomorphic to `A_β` for exactly one partition β of k. Existence is the structure theorem
(Mathlib `AddCommGroup.equiv_directSum_zmod_of_finite`) with every prime power a power of p.
Uniqueness holds because `|p^{j−1}A_β / p^j A_β| = p^{β'_j}` is an isomorphism invariant and β is
determined by β' (ArithmeticStatisticsPartIV §3.3 lists both facts; the proof is this one). A
subgroup of `A_λ` and a quotient of it have p-power order, so the classification applies to H, L,
K and the quotients, and the sorting over β (resp. γ) is a partition of the set of chains. Hall
numbers are invariant under isomorphism of the ambient group, which identifies
`G^β_{μν}(p)` with the count inside `A_λ / K`.

*Needs:* `AddCommGroup.equiv_directSum_zmod_of_finite` (Mathlib); ArithmeticStatisticsPartIV §3.3
(partition classes and representatives).

(Schiffmann [S], Proposition 1.1 (Ringel) and its proof, for the Hall algebra of any finitary
abelian category.)

**Checks.**

- The prime is needed: at `p = 1` every representative is the trivial group, every Hall number is
  `1`, and for `μ = (2)`, `ν = ρ = ∅` the left side is the number of partitions of 2, namely 2,
  while the right side is the number of partitions of 0, namely 1.
- `μ = ν = ρ = (1)`, `λ = (1,1,1)`: the left side is
  `G^{(1,1)}_{(1)(1)} G^{(1,1,1)}_{(1,1)(1)} = (p+1)(p²+p+1)`, the right side is
  `G^{(1,1,1)}_{(1)(1,1)} G^{(1,1)}_{(1)(1)} = (p²+p+1)(p+1)`: both count complete flags in `𝔽_p³`.

### Examples

At `p = 2, 3, 5`: `G^{(1,1)}_{(1)(1)} = p + 1` (values 3, 4, 6), `G^{(2,1)}_{(1)(1,1)} = 1`,
`G^{(2,2)}_{(2)(2)} = p² + p` (values 6 and 12 at `p = 2, 3`).

### Dependencies

- Mathlib: `AddChar.card_eq`, `AddChar.doubleDualEquiv`, `AddChar.zmodAddEquiv`,
  `AddCommGroup.equiv_directSum_zmod_of_finite`.
- ArithmeticStatisticsPartIV §3.3.

## Layer 2: explicit Hall numbers

### 2.1 Subgroups of a given type

Let p be prime and `ν ⊆ λ`. Write `a_j = λ'_j` and `b_j = ν'_j`. The number of subgroups of `A_λ`
isomorphic to `A_ν` is

`Π_{j=1}^{λ₁} p^{(a_j − b_j) b_{j+1}} [a_j − b_{j+1}; b_j − b_{j+1}]_p`.

Lean: `card_addSubgroup_of_type`.

Route. A subgroup isomorphic to `A_ν` is the image of an injective homomorphism `A_ν → A_λ`, and
two such maps have the same image exactly when they differ by an automorphism of `A_ν`. So the
number is `|Inj(A_ν, A_λ)| / |Aut(A_ν)|`. Choose images of the standard generators `x_1, …, x_ℓ` of
`A_ν`, of orders `p^{e_1} ≥ … ≥ p^{e_ℓ}` (`e_k = ν_k`), in that order. The map is injective iff it
is injective on the socle `A_ν[p]`, that is, iff the elements `p^{e_k − 1} y_k` are linearly
independent over `𝔽_p`. The image `y_k` of `x_k` lies in `A_λ[p^{e_k}]`, of order
`p^{a_1 + … + a_{e_k}}`; multiplication by `p^{e_k − 1}` maps it onto the `a_{e_k}`-dimensional
space `p^{e_k−1}A_λ ∩ A_λ[p]`, which contains the k − 1 earlier socle images. So
`|Inj(A_ν, A_λ)| = Π_k (p^{a_{e_k}} − p^{k−1}) p^{a_1 + … + a_{e_k − 1}}`, and `|Aut(A_ν)|` is the
case `λ = ν`. Grouping the factors by the value `e_k = j`, for which k runs over
`b_{j+1} < k ≤ b_j`, the quotient is the displayed product.

*Needs:* §1.2 (classification step); ArithmeticStatisticsPartIV §3.3.

(Tărnăuceanu and Tóth [TT], Theorem 2.1, citing Delsarte, Djubjuk and Yeh.)

**Checks.**

- `ν ⊆ λ` is needed: for `λ = (1)`, `ν = (2)` the product is 1 (one factor `p^0 [0; 0]_p`), while
  `ZMod p` has no subgroup of order p².
- `λ = (2,1)`: one subgroup of type ∅; `p + 1` of type (1) (`a = (2,1)`, `b = (1,0)`: factors
  `[2;1]_p` and 1); p of type (2) (factors `p·[1;0]_p` and `[1;1]_p`); one of type (2,1).
- `λ = (1^4)`, `ν = (1,1)`: `[4;2]_p = (p⁴−1)(p³−1)/((p−1)(p²−1))`, which is 35 at `p = 2` and 130
  at `p = 3`.
- The embedding count at `λ = ν = (2,1)`, `e = (2,1)`, `a = (2,1)`: `(p^{a_2} − 1) p^{a_1}` for
  `k = 1` and `(p^{a_1} − p)` for `k = 2`, product `(p − 1)p²(p² − p) = p³(p − 1)²`, which is
  ArithmeticStatisticsPartIV's value of `|Aut(ℤ/p² × ℤ/p)|`.

### 2.2 Elementary abelian subgroups

Let p be prime, μ a partition and `m ≥ 0`. If `λ / μ` is not a vertical strip of m cells (that is,
unless `μ ⊆ λ`, `λ_i − μ_i ≤ 1` for every i and `|λ| = |μ| + m`), then `G^λ_{μ(1^m)}(p) = 0`.
If it is, then

`G^λ_{μ(1^m)}(p) = p^{n(λ) − n(μ) − n((1^m))} Π_{j=1}^{λ₁} [λ'_j − λ'_{j+1}; λ'_j − μ'_j]_{p⁻¹}`.

Lean: `hallCoeff_columnClass` (the exponent is an integer, the power taken in ℚ).

Route. A subgroup `R ≅ (ZMod p)^m` of `A_λ` lies in the socle `K = A_λ[p]`, an `𝔽_p`-space of
dimension `λ'_1` with the flag `K_i = K ∩ p^i A_λ`, `dim K_i = λ'_{i+1}`. The type of `A_λ / R` is
determined by the dimensions `r_i = dim(R ∩ K_i)`: the number of parts of `A_λ / R` that are at
least j, which is `log_p |p^{j−1}(A_λ/R) / p^j(A_λ/R)|`, equals `λ'_j − r_{j−1} + r_j`. So the
cotype is μ exactly when `r_{j−1} − r_j = λ'_j − μ'_j` for all `j ≥ 1`; this forces
`μ'_j ≤ λ'_j` and `λ'_{j+1} ≤ μ'_j`, the vertical-strip condition, and otherwise the count is 0.
The subspaces R with prescribed `dim(R ∩ K_i)` are counted by projecting to the successive
quotients `K_{j−1} / K_j`, of dimension `λ'_j − λ'_{j+1}`, where R contributes a subspace of
dimension `λ'_j − μ'_j`: each projection fibre is an affine space over `𝔽_p`, which gives a power
of p times `Π_j [λ'_j − λ'_{j+1}; λ'_j − μ'_j]_p`. Rewriting `[n;k]_p = p^{k(n−k)} [n;k]_{p⁻¹}` and
collecting exponents gives `n(λ) − n(μ) − m(m−1)/2`.

*Needs:* §1.2 (classification step).

(Schiffmann [S], Example 2.4, proves the count for nilpotent `𝔽_q[t]`-modules in the form
`q^t Π_i [l_i; r_{i−1} − r_i]_q` with the exponent t of his (2.3); the form at `p⁻¹` is Macdonald's
[M].)

**Checks.**

- `m = 0`: the hypothesis forces `λ = μ`, and the formula gives 1, the trivial subgroup.
- `λ = (1,1)`, `μ = (1)`, `m = 1`: `p^{1−0−0} [2;1]_{p⁻¹} = p(1 + p⁻¹) = p + 1`.
- `λ = (2,1)`, `μ = (2)`, `m = 1`: `λ' = (2,1)`, `μ' = (1,1)`; the exponent is `1 − 0 − 0`, the
  factors are `[1;1]_{p⁻¹}` and `[1;0]_{p⁻¹}`, giving p. `λ = (2,1)`, `μ = (1,1)`: exponent 0,
  factors `[1;0]` and `[1;1]`, giving 1.
- `λ = (2,2)`, `μ = (2)`, `m = 2`: `λ / μ` has two cells in the second row, so it is not a vertical
  strip, and `G^{(2,2)}_{(2)(1,1)}(p) = 0` (0 at `p = 2, 3`).

### Examples

`G^{(1^t)}_{(1^{t−r})(1^r)}(p) = [t; r]_p`, the number of r-dimensional subspaces of `𝔽_p^t`
(2.2 with `λ = (1^t)`, or 2.1 with `λ = (1^t)`, `ν = (1^r)`).

### Dependencies

- §1.2 (classification step).
- ArithmeticStatisticsPartIV §§3.2–3.3.

## Layer 3: the Hall algebra and Steinitz's theorem

### 3.1 Unitriangularity of column products

The Hall product on finitely supported integer functions of classes is
`u_μ u_ν = Σ_{β ⊢ |μ|+|ν|} G^β_{μν}(p) u_β`, extended bilinearly (`hallMul p`). For a class λ let
`e_λ = u_{(1^{λ'_1})} u_{(1^{λ'_2})} ⋯ u_{(1^{λ'_{λ₁}})}`, the product taken from the left starting
from `u_∅` (`elementaryProduct p λ`). For p prime the coefficient of `u_λ` in `e_λ` is 1, and every
class with a nonzero coefficient in `e_λ` has size `|λ|` and is dominated by λ.

Lean: `elementaryProduct_unitriangular`.

Route. Let `k = λ₁`. By §§1.1–1.2 the product is commutative and associative, so `e_λ` equals
the product `u_{(1^{λ'_k})} ⋯ u_{(1^{λ'_1})}` taken from the left. By induction on the number of
factors, using the correspondence theorem and the classification step of §1.2, the coefficient
of `u_β` in this product is the number of chains `0 = V_0 ≤ V_1 ≤ … ≤ V_k = A_β` of subgroups
with `V_i / V_{i−1} ≅ (ZMod p)^{λ'_i}` (the last factor of a product is the bottom of the chain).
Such a chain gives `|A_β| = p^{λ'_1 + … + λ'_k} = p^{|λ|}`, so `|β| = |λ|`. Each layer is killed by
p, so `p^i V_i = 0` and `V_i ≤ A_β[p^i]`. Now `|A_β[p^i]| = p^{Σ_r min(i, β_r)}` and
`|V_i| = p^{λ'_1 + … + λ'_i} = p^{Σ_r min(i, λ_r)}`, so `Σ_r min(i, λ_r) ≤ Σ_r min(i, β_r)` for
every i, which is `λ ⊵ β` by Tau Ceti's `Nat.Partition.dominates_iff_forall_sum_map_min_le`. If
`β = λ` the orders agree, so `V_i = A_λ[p^i]` for every i: there is exactly one chain, and it
qualifies because `A_λ[p^i] / A_λ[p^{i−1}]` is killed by p and has order `p^{λ'_i}`. So the
coefficient of `u_λ` is 1.

*Needs:* §§1.1–1.2; `Nat.Partition.dominates_iff_forall_sum_map_min_le` (Tau Ceti).

(Schiffmann [S], proof of Theorem 2.6 ii).)

**Checks.**

- `λ = (2)`: `e_λ = u_{(1)} u_{(1)} = u_{(2)} + (p + 1) u_{(1,1)}`; the coefficient of `u_{(2)}` is
  1 and `(1,1)` is dominated by `(2)`.
- `λ = (1,1)`: `e_λ = u_{(1,1)}`, one factor.
- `λ = (2,1)`: `e_λ = u_{(1,1)} u_{(1)} = u_{(2,1)} + (p² + p + 1) u_{(1,1,1)}`; with the other
  order, `u_{(1)} u_{(1,1)}` has the same expansion, since
  `G^{(2,1)}_{(1)(1,1)} = G^{(2,1)}_{(1,1)(1)} = 1`.

### 3.2 Steinitz's theorem

Let p be prime. The additive map from the integer polynomial ring in variables `X_0, X_1, …` to
the Hall algebra that sends a monomial `X_{r_1} ⋯ X_{r_k}` (`r_1 ≤ … ≤ r_k`) to the product
`u_{(1^{r_1+1})} ⋯ u_{(1^{r_k+1})}`, taken from the left starting from `u_∅` (`steinitzMap p`), is
bijective and multiplicative: the Hall algebra is the polynomial ring over ℤ in the classes
`u_{(1^r)}`, `r ≥ 1`.

Lean: `steinitzMap_bijective_mul`.

Route. Multiplicativity: by §§1.1–1.2 the Hall product is commutative and associative with unit
`u_∅` (`G^β_{∅ν} = [β = ν]`), so the product of the images of two monomials is the image of their
product, in any order of the factors; extend bilinearly. Bijectivity: a monomial
`Π_r X_{r−1}^{m_r}` corresponds to the partition λ whose conjugate has `m_r` parts equal to r, and
by commutativity its image is `e_λ` of §3.1. By §3.1, for each size n the images of the monomials
of degree n form a matrix over the partitions of n that is unitriangular for any linear order
refining dominance, hence invertible over ℤ; the Hall algebra and the polynomial ring are the
direct sums of their degree-n parts.

*Needs:* §§1.1, 1.2, 3.1.

(Schiffmann [S], Theorem 2.6 ii), stated over ℂ; the unitriangularity with 1 on the diagonal gives
it over ℤ.)

**Checks.**

- `X_0² ↦ u_{(1)}² = u_{(2)} + (p + 1) u_{(1,1)}` and `X_1 ↦ u_{(1,1)}`, so
  `u_{(2)} = image of X_0² − (p + 1) X_1`, an integer polynomial.
- In degree 2 the matrix of `e_{(2)}, e_{(1,1)}` against `u_{(2)}, u_{(1,1)}` is
  `[[1, p + 1], [0, 1]]`, of determinant 1.

### Examples

The constant polynomial 1 maps to `u_∅`, the unit. In degree 3 the column products
`e_{(3)} = u_{(1)}³`, `e_{(2,1)} = u_{(1,1)} u_{(1)}` and `e_{(1,1,1)} = u_{(1,1,1)}` form a ℤ-basis
of the degree-3 part.

### Dependencies

- §§1.1–1.2.
- Tau Ceti: `Nat.Partition.Dominates`, `Nat.Partition.ones`.

## Layer 4: Hall polynomials

### 4.1 Existence and uniqueness of Hall polynomials

For all classes λ, μ, ν there is exactly one polynomial `g^λ_{μν} ∈ ℤ[t]` with
`G^λ_{μν}(p) = g^λ_{μν}(p)` for every prime p.

Lean: `existsUnique_hallPolynomial`.

Route. Uniqueness: two polynomials agreeing at the infinitely many primes are equal. Existence:
by §2.2, `G^β_{μ(1^r)}(p)` is `p^{n(β)−n(μ)−n((1^r))}` times a product of Gaussian binomials at
`p⁻¹`; rewriting each as `p^{−k(n−k)}[n;k]_p` shows it is `p^e Q(p)`, where the exponent e depends
only on β, μ and r and Q is a product of Gaussian polynomials of ArithmeticStatisticsPartIV §3.2,
with integer coefficients. Each `[n;k]_p` is `≡ 1 (mod p)` (its constant term is 1), so `Q(p)` is
prime to p, and since the count is an integer, `e ≥ 0` whenever the count is nonzero: the count is
the value at p of the polynomial `t^e Q(t) ∈ ℤ[t]`, or of 0 (Schiffmann's form
`q^t Π [l_i; r_{i−1}−r_i]_q` is visibly polynomial). Hence every product
`u_μ u_{(1^{r_1})} ⋯ u_{(1^{r_k})}` has coefficients given by integer polynomials. By §3.1 the
matrix expressing the `e_λ` in the `u_β` has polynomial entries and is unitriangular, so its
inverse has polynomial entries: `u_ν = Σ_λ Q_{νλ}(p) e_λ` with `Q_{νλ} ∈ ℤ[t]` independent of p.
Then `u_μ u_ν = Σ_λ Q_{νλ}(p) u_μ e_λ` expands in the `u_β` with polynomial coefficients, using
associativity (§1.2).

*Needs:* §§1.2, 2.2, 3.1; ArithmeticStatisticsPartIV §3.2.

(Schiffmann [S], Proposition 2.7 and its proof; Venkateswaran [V], §4, p. 16, states it for finite
modules over a complete discrete valuation ring with finite residue field.)

**Checks.**

- `g^{(1,1)}_{(1)(1)} = t + 1`, `g^{(2,1)}_{(2)(1)} = t`, `g^{(2,1)}_{(1)(1,1)} = 1`,
  `g^{(2,2)}_{(2)(2)} = t² + t`, `g^{(2,1,1)}_{(1,1)(2)} = t²`, `g^{(3,1)}_{(2)(1,1)} = 1`; at
  `p = 2, 3, 5` these agree with the subgroup counts (for example 6 and 12 subgroups of type (2)
  and cotype (2) in `(ZMod 4)²` and `(ZMod 9)²`).

### Examples

Hall's multiplication of elementary classes: `u_{(1)} u_{(1)} = u_{(2)} + (p + 1) u_{(1,1)}` and
`u_{(1)} u_{(2)} = u_{(3)} + p u_{(2,1)}` (Schiffmann [S], Example 2.5, the same identities for
nilpotent `𝔽_q[t]`-modules with q in place of p).

### Dependencies

- §§1.2, 2.2, 3.1.
- ArithmeticStatisticsPartIV §3.2.

## Scope and ownership

Owned here: Hall numbers of finite abelian p-groups, their symmetry and associativity, the two
explicit counts of Layer 2, the Hall product with Steinitz's theorem over ℤ, and the existence and
uniqueness of Hall polynomials.

Taken from elsewhere and not restated:

- ArithmeticStatisticsPartIV §3.3 defines the partition classes `FinAbPGroupClass` and their
  representatives, copied verbatim here, and owns the automorphism count `|Aut A_λ|` (Hall's
  formula) and Cohen–Lenstra masses. Its §3.2 owns the Gaussian binomial coefficients and the
  count of subspaces of `𝔽_q^n`, which is 2.1 and 2.2 for elementary abelian groups.
- Tau Ceti owns Young diagrams, vertical strips (`YoungDiagram.IsVerticalStrip`), dominance
  (`Nat.Partition.Dominates`), Littlewood–Richardson tableaux and the Littlewood–Richardson rule
  for Schur polynomials.
- CountingBundlesAndHallAlgebrasOfCurves Layer 3 owns the Hall algebra of coherent sheaves on a
  curve over a finite field; torsion sheaves supported at one point are modules over a discrete
  valuation ring, the setting of this roadmap, but that roadmap does not single them out.
- IntegralRepresentationsOfGeneralLinearGroups (ShortGRH) Layer 4 owns the ring of class functions
  on all square matrices over a finite field with the parabolic-induction product, its
  commutativity, Mackey's formula and Green's cuspidal functions. FiniteReductiveGroups places the
  Hall algebra of finite `𝔽_q[t]`-modules outside its scope.
- SmoothRepresentationsOfLocalGroups owns the Hall–Littlewood polynomials `P_λ(X; t)` and
  Macdonald's formula for spherical functions of `GL_n`.

Not treated here: the isomorphism of the Hall algebra with symmetric functions sending `u_{(1^r)}`
to `p^{−r(r−1)/2} e_r` and `u_λ` to a multiple of the Hall–Littlewood polynomial (Macdonald [M]);
the relation of Hall polynomials with Littlewood–Richardson coefficients `c^λ_{μν}` (the Hall
polynomial vanishes when `c^λ_{μν} = 0` and otherwise has degree `n(λ) − n(μ) − n(ν)` and leading
coefficient `c^λ_{μν}`, Macdonald [M], stated in Venkateswaran [V], §4, p. 16, and Klein's
converse); Green's coproduct and the Hopf structure; Hall algebras of other categories (quivers,
Ringel–Hall algebras, quantum groups); positivity questions for the coefficients of Hall
polynomials.

**Prior formalization.** R. Arun's repository and LeanPool's collection prove the commutative-ring
structure of a Hall algebra in a neighbouring setting, finite `k[t]`-modules over a finite field k;
none of them treats finite abelian groups.

- [alpoge-rh-replay](https://github.com/rohanarun/alpoge-rh-replay) (MIT licence; read at commit
  3c37564). `grh/src/Lib/LocalGL/Green/HallAlgebra.lean` defines `New.Hall k`, the complex
  functions on similarity classes of square matrices of all sizes over a field k, with the
  product `(f * h)(g) = Σ_W f(g|_W) h(g|_{V/W})` over g-stable subspaces W, and proves for finite
  k that it is a commutative ring (`instance : CommRing (Hall k)`: associativity by chains of
  stable subspaces, commutativity because g is similar to its dual map), together with the
  invertibility of the constant function 1, Mackey's formula and Frobenius reciprocity. The file
  contains no `sorry`. Its classes are finite `k[t]`-modules, not finite abelian groups, and its
  functions are not finitely supported; restricted to nilpotent classes it is the Hall algebra of
  the Jordan quiver, whose Hall numbers coincide with those of abelian p-groups at `q = p`
  (Schiffmann [S], §2.5), but the coincidence is itself a counting theorem and 1.1–1.2 do not
  follow from that file. It has no counting formulas, no Steinitz theorem and no Hall
  polynomials. Its associativity and commutativity arguments are the routes of 1.1–1.2 in that
  setting and may be adapted.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit 6b2b998).
  `LeanPool/GeneralizedRiemannHypothesis/Lib/LocalGL/Green/MackeyFormula.lean` (L. Alpöge,
  L. Sernau and Anthropic contributors) has the same ring `Hall k` of complex functions on
  similarity classes, with `Hall.mul_assoc` and `Hall.mul_comm` (by the dual map) and Mackey's
  formula, without `sorry`; the same remarks apply.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f6d0497): the files
  `MathlibExt/AlgebraicGeometry/Hall*.lean` model Bridgeland's Hall algebras of stack functions
  (arXiv:1002.4374), a different construction with no Hall numbers of groups.
- Hall numbers of abelian groups, subgroup counts by type, Steinitz's theorem and Hall polynomials
  were not found in the other files of these three repositories, nor in `math-proof/lemma`,
  `cslib-community/cslib-frontier`, `leanprover/cslib`, physlib,
  `google-deepmind/formal-conjectures`, `Arthur742Ramos/Math-Formalization`, `or4nge19/MCMC`,
  `or4nge19/SpinGlass`, or B. Braams's `lean-CA`, `lean-CKMA` and `lean-NASC` (searched by content
  in shallow clones).

## Exact supplier contracts

### From Mathlib

- `AddCommGroup.equiv_directSum_zmod_of_finite` (`Mathlib/GroupTheory/FiniteAbelian/Basic.lean`):
  a finite additive commutative group is isomorphic to a finite direct sum of groups
  `ZMod (q ^ e)` with q prime.
- `AddChar.card_eq` (`Mathlib/Analysis/Fourier/FiniteAbelian/PontryaginDuality.lean`): for a
  finite additive commutative group α, `card (AddChar α ℂ) = card α`.
- `AddChar.doubleDualEquiv` (same file): `α ≃+ AddChar (AddChar α ℂ) ℂ` for finite α.
- `AddChar.zmodAddEquiv` (same file): `ZMod n ≃+ AddChar (ZMod n) ℂ` for `[NeZero n]`.
- `YoungDiagram.ofPartition`, `YoungDiagram.rowLen`, `YoungDiagram.colLen`, `Nat.Partition`,
  `Nat.Partition.indiscrete`, `MvPolynomial`, `Finsupp` (definitions used in the statements).

### From Tau Ceti

- `YoungDiagram.IsVerticalStrip` (`TauCeti/Combinatorics/Young/VerticalStrip.lean`):
  `IsVerticalStrip μ ν` says `ν.rowLen i ≤ μ.rowLen i ≤ ν.rowLen i + 1` for every i.
- `Nat.Partition.Dominates` (`TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`):
  `μ.Dominates ν` for partitions of the same n, every partial sum of the sorted parts of μ at least
  that of ν.
- `TauCeti.Nat.Partition.ones` (`TauCeti/Combinatorics/Enumerative/Partition/Basic.lean`): the
  partition `(1^n)`.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- `FinAbPGroupClass` and `FinAbPGroupClass.toGroup` (§3.3), copied verbatim: the partition classes
  `Σ n, Nat.Partition n` and their representatives `Π_i ZMod (p ^ λ_i)` with the parts sorted
  decreasingly.
- §3.2, the Gaussian binomial coefficient (README item), used in the routes of 2.1, 2.2 and 4.1.
- §3.3, existence and uniqueness of the partition class of a finite abelian p-group (README items),
  with the short proof given in the route of 1.2.

## References

- [M] I. G. Macdonald, *Symmetric functions and Hall polynomials*, second edition, Oxford
  University Press, 1995.
- [S] O. Schiffmann, *Lectures on Hall algebras*, arXiv:math/0611617, Lecture 1 (Proposition 1.1)
  and Lecture 2 (§§2.2–2.5: Examples 2.4–2.5, Theorem 2.6, Proposition 2.7).
- [TT] M. Tărnăuceanu and L. Tóth, *On the number of subgroups of a given exponent in a finite
  abelian group*, arXiv:1507.00532, Theorem 2.1.
- [V] V. Venkateswaran, *A p-adic interpretation of some integral identities for Hall–Littlewood
  polynomials*, arXiv:1407.3755v2, §4 ("Littlewood–Richardson coefficients and Hall
  polynomials", p. 16).
