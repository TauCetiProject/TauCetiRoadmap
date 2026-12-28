# Roadmap: multivariate sign determination on zero-dimensional systems

**Summary.** Let a system of polynomial equations over an ordered field have a
finite-dimensional quotient algebra. Hermite's trace pairing on the quotient expresses
the sum of the signs of a test polynomial over the distinct solutions in a real closure
as a matrix signature over the coefficient field. For a tuple of tests, the numbers of
points realizing all sign vectors are determined by at most `1 + 2sr` such signatures,
where `s` is the number of tests and `r` is the number of distinct real solutions. The
quotient may be nonreduced or have an empty real zero locus.

ZeroDimensionalIdeals supplies the weighted trace-signature theorem and the identification
of solutions with algebra maps. GroebnerGeometry supplies the standard-monomial basis
and the division theorem relating its coordinates to normal forms.
RealRootCountingAndIsolation supplies the formula for matrix signatures through Descartes'
rule and the univariate Hermite matrix. The sign-counting theory from
RealAlgebraicGeometry supplies the moment matrices underlying the adapted query step.

Layer 1 identifies multiplication and trace in quotient coordinates. Layer 2 expresses
each Tarski query as a weighted Hermite signature. Layer 3 proves the sparse reconstruction
theorem and its query bound. Layer 4 applies it to polynomial quotients and identifies the
univariate specialization.

## Conventions

- `K` is an ordered field and `R` is a real closed field with an order-preserving
  embedding `K → R`. The assertions apply to any such extension.
- For `I ⊆ MvPolynomial (Fin n) K`, write `A = MvPolynomial (Fin n) K ⧸ I` and
  `Z = MvPolynomial.zeroLocus R I`. Zero-dimensionality means `Module.Finite K A`.
  The unit ideal is allowed. Points of `Z` are equivalently the `K`-algebra maps `A → R`.
  Finite-algebra statements use these maps for any finite-dimensional commutative
  `K`-algebra `A`, including the zero algebra.
- Tests are an indexed tuple `q : Fin s → A`. A sign vector is a tuple of Mathlib
  `SignType` values. Rows of a sign matrix are exponent vectors in `Fin s → Fin 3`,
  with exponents `0, 1, 2` and `0^0 = 1`. Repeated tests retain their positions.
- A count table assigns a natural number to each sign vector. Its support is the set
  of sign vectors with positive count. Signature is the positive index minus the
  negative index in `ℤ`. Each solution contributes its sign once, even in a nonreduced
  quotient.

## Layer 1: Finite quotient arithmetic

### 1.1 Coordinates and multiplication tables

For a basis `b : Module.Basis (Fin N) K A`, a `MultiplicationTable` records a
unit vector `u` and constants `c[i,j,k]`. The relation `MultiplicationTable.Represents`
says that `u` gives the coordinates of `1` and `b_i b_j = ∑_k c[i,j,k] b_k`.
The coordinate product `MultiplicationTable.mulCoords` of `v` and `w` has
`k`-th entry `∑_{i,j} v_i w_j c[i,j,k]`. Prove agreement with `b.repr`
for the unit, addition, scalar multiplication, multiplication and natural powers.
For `v` representing `h`, `MultiplicationTable.leftMulMatrix` has `(k,j)`-entry
`∑_i v_i c[i,j,k]`. It equals `Algebra.leftMulMatrix b h`, so its trace is
`Algebra.trace K A h`. These identities underlie BPR, Algorithms 12.4–12.5, pp. 453–454.

*Needs:* Mathlib `Module.Basis.repr`, `Algebra.leftMulMatrix`, `Algebra.trace_eq_matrix_trace`,
`Matrix.trace`.

**Check.** For `K[x]/(x² − 2)` with basis `(1,x)`, multiplication by `x` has columns
`(0,1)` and `(2,0)` and trace zero. In dimension zero the unit vector and all products are
empty, and their multiplication traces are zero.

### 1.2 Standard monomials in a finite exponent box

Let `G` be a finite monic Gröbner basis of `I`. If a leading monomial of `G` is `1`,
the set of standard monomials is empty. Otherwise the quotient is finite-dimensional
if and only if for every variable `x_i` some leading monomial of `G` is a pure power
`x_i^(d_i)` with `d_i > 0`. In that case the standard monomials are exactly those in
the box `0 ≤ a_i < d_i` divisible by none of the leading monomials of `G`. If a
variable has no such bound, all its pure powers are standard. This proves the equivalence
by the finite-index criterion for the standard-monomial basis (BPR, Propositions 12.5
and 12.7, pp. 450–451).

For a finite quotient, fix the basis obtained by reindexing
`IsGroebnerBasis.basisQuotient` by the lexicographic order of the exponent tuples in
that finite set. The normal forms of `1`, of products of two basis monomials, and
of the test polynomials give, respectively, the unit vector, the structure constants
of §1.1, and the test vectors. By the division theorem of GroebnerGeometry, every
maximal leading-term division chain gives those same coefficients. When `n = 0`,
the exponent box contains one empty tuple.

*Needs:* §1.1; GroebnerGeometry §1.11; Tau Ceti
`MonomialOrder.IsGroebnerBasis.mem_standardMonomials_iff`,
`MonomialOrder.IsGroebnerBasis.basisQuotient`,
`MonomialOrder.IsGroebnerBasis.basisQuotient_repr_mk`,
`MonomialOrder.IsGroebnerBasis.finite_quotient_iff`.

**Checks.**

- For `G = {x² − y, y² − 1}` in lexicographic order `x > y`, the basis is
  `(1,y,x,xy)` and the table gives `x² = y` and `(xy)² = y`.
- With two variables and `G = {x}`, every power of `y` is standard. With no variables and
  the empty Gröbner basis of the zero ideal, the quotient basis is `(1)`.

## Layer 2: Hermite matrices and the Tarski query

### 2.1 Weighted Hermite matrices in a basis

For a finite-dimensional commutative `K`-algebra `A`, define
`weightedHermiteMatrix b h` with a finite basis `b` and weight `h : A` as
`Algebra.traceMatrix K b * Algebra.leftMulMatrix b h`. This is the matrix `H_b(h)`
of `(Algebra.traceForm K A).compl₂ (Algebra.lmul K A h)`. Apply Mathlib's
`Algebra.traceMatrix_of_basis_mulVec` to each column to get
`H_b(h)[i,j] = Algebra.trace K A (h * b_i * b_j)`. For a test polynomial `g`
in a finite quotient the weight is `Ideal.Quotient.mk I g` (BPR, §4.6, p. 150).

Prove symmetry, linearity in `h`, agreement with `Algebra.traceMatrix K b` at
`h = 1`, and the change-of-basis law `H_(bP)(h) = Pᵀ H_b(h) P` when the columns
of `P` are the new basis vectors in old coordinates. Under extension of scalars the
matrix maps entrywise in the extended basis, by the trace identity on
`1 ⊗ (h b_i b_j)`.

The table formula `MultiplicationTable.hermiteMatrix` uses `τ_k = ∑_j c[k,j,j]` and
`D[i,j] = ∑_k c[i,j,k] τ_k`. Then `D = H_b(1)`. If `v` represents `h`, put
`w = vᵀ D`. The identity `H_b(h)[i,j] = ∑_k c[i,j,k] w_k` follows by applying
the trace functional to `h(b_i b_j)`.

*Needs:* §1.1; Mathlib `Algebra.traceForm`, `Algebra.traceMatrix`,
`Algebra.traceMatrix_of_basis_mulVec`, `Algebra.leftMulMatrix`, `LinearMap.BilinForm.toMatrix`,
`Algebra.TensorProduct.basis`; Tau Ceti `TauCeti.Algebra.trace_baseChange_tmul`.

### 2.2 The Tarski query as a signature

For `h ∈ A`, define the query over `R` by the integer
`∑_{φ : A →ₐ[K] R} (SignType.sign (φ h) : ℤ)`. Let `p` be the characteristic
polynomial of `H_b(h)`. Prove that the query equals `Var(p(X)) − Var(p(−X))`,
with both variations over `K` (BPR, Algorithm 12.7, p. 455).
`MultiplicationTable.tarskiQuery` expresses this difference using the table matrix
of §2.1. Extend scalars and use `AlgHom.liftEquiv` and `AlgHom.liftEquiv_symm_apply`
to identify evaluation
of `1 ⊗ h` under `R`-algebra maps with evaluation of `h` under `K`-algebra
maps, and apply the weighted trace-signature theorem and the Descartes inertia identity.

Give the point-evaluation form for `A = K[x₁, …, xₙ] / I`. Prove basis independence,
independence of the ordered real closed extension, and invariance under changing the
polynomial representative of a weight by an element of `I`. Give the query identities
for zero, one, negation, and squares. In particular `TaQ(h²)` counts the real points
where `h` is nonzero.

*Needs:* §2.1; ZeroDimensionalIdeals §3.3; RealRootCountingAndIsolation §2.4; Mathlib
`card_algHom_le_finrank`, `AlgHom.liftEquiv`, `AlgHom.liftEquiv_symm_apply`;
Tau Ceti `Ideal.zeroLocusEquivAlgHom`, `Ideal.finite_zeroLocus`.

**Checks.**

- For `A = ℚ[x]/(x² − 2)`, `H_b(x) = [[0,4],[4,0]]` in the basis `(1,x)`. The
  queries for `1, x, x²` are `2, 0, 2`, although neither real point has `x = 0`.
- For `A = ℚ[x]/(x² + 1)`, the form for `1` has inertia `(1,1)` and the query is zero.
  For `A = ℚ[x]/(x²)`, the query for `1` is one and that for `x` is zero.

## Layer 3: Reconstruction from sign moments

### 3.1 The finite-sample matrix identity

Let `S` be a finite type of samples and `B` a commutative monoid of query inputs.
Each sample has a monoid homomorphism `ev_a : B →* R` into the multiplicative
monoid of a linearly ordered commutative ring.
For a test tuple `q` in `B`, let `cσ` be the
`Function.occCount` of `a ↦ (j ↦ SignType.sign (ev_a (q_j)))` at `σ`.
For a row `e ∈ {0,1,2}^s`, its moment is the sum of the signs of
`ev_a (∏_j q_j^(e_j))` over `a ∈ S`.

For distinct candidate columns containing every attained vector, prove that their count
vector solves the moment system over `ℚ` on any selected rows
(BPR, Proposition 10.59, p. 384). The matrix entry
at `(e,σ)` is `∏_j σ_j^(e_j)`. Apply `Function.mulVec_occCount` and multiplicativity
of sign, using Tau Ceti's `fullMatrix` for the entries and `signMatrix` for a single
coordinate. Any invertible square restriction to the candidate columns determines
their counts uniquely. Give the unrestricted adapted-row result by applying
`exists_isUnit_fullMatrix_submatrix` when all exponent rows are available, and identify
the one-variable version with `Finset.exists_inv_fullMatrix_submatrix_mulVec_signSum`.

*Needs:* Mathlib `SignType.sign`, `signHom`; Tau Ceti `Function.occCount`,
`Function.mulVec_occCount`, `TauCeti.SignDetermination.fullMatrix_apply`,
`TauCeti.SignDetermination.linearIndependent_fullMatrix_columns`,
`TauCeti.SignDetermination.rank_fullMatrix_columns`,
`TauCeti.SignDetermination.exists_isUnit_fullMatrix_submatrix`,
`Finset.exists_inv_fullMatrix_submatrix_mulVec_signSum`.

### 3.2 Adapted rows and the query bound

Prove the following refinement of §3.1. Suppose the count table of a tail of the test
tuple has support `Σ`, and an exponent family `E` is adapted to `Σ`, meaning that it
gives a square invertible sign matrix on those columns. After adjoining one test, the
candidate sign columns are the three extensions of each column of `Σ`. The candidate
rows are the exponent-zero, exponent-one and exponent-two extensions of each row of
`E`. Their sign matrix is the tensor product of `signMatrix` and the old matrix,
with the adjoined coordinate first in each pair, as in `fullMatrix_fin_succ`.
The extended matrix is invertible. By §3.1 its inverse applied to the extended
moments gives the new counts on these candidates.
All other counts are zero, and the new support consists precisely of the columns with
positive count.

Show that the new support admits adapted rows **within the candidate rows**
(`exists_adapted_rows_succ`). Restrict the extended matrix to its positive count
columns. These columns are independent as
a subset of the columns of an invertible matrix. The pivot columns in a row reduction
of its transpose then select a square invertible restriction of the original matrix.
This follows from preservation of row span and the identity submatrix on the pivot
columns of a reduced matrix. The selected rows keep their known moment values.
This proves the support and adapted-row invariants for the next suffix.

For an empty tuple, the unit moment gives `r = |S|`. When `r > 0` the empty exponent
and empty sign vector give the matrix `[1]`. When `r = 0` all supports and adapted
families are empty. Prove by induction that the counts for a tuple of length `s` on
`r` points are determined by at most `1 + 2sr` adaptively selected moments of products
of test elements and their squares. The unit accounts for one moment. At every suffix
the adapted family has at most `r` rows, and the exponent-zero extensions have the old
moment values, so at most `2r` further moments are needed. The candidate matrices have
size at most `3r`. In the one-variable specialization the counts agree with those of
Tau Ceti's recursive sign determination. This is the sparse reconstruction statement
underlying BPR, Algorithm 10.11, pp. 390–391.

*Needs:* §3.1; Mathlib `Matrix` rank and invertibility; Tau Ceti
`TauCeti.SignDetermination.fullMatrix_fin_succ`,
`TauCeti.SignDetermination.signMatrix_mul_signInverse`,
`TauCeti.span_rowReduce`, `TauCeti.isPivotedBy_rowReduceMatrix`,
`TauCeti.SignDetermination.determineSigns_eq_signCount`.

**Check.** For sample points `−1, 0, 1` and tests `(x,x)`, the positive columns are
`(−,−), (0,0), (+,+)`, each with count one. The candidate matrix contains the mixed
signs and the matrix on the realized columns admits three adapted rows.

## Layer 4: Multivariate sign determination

### 4.1 Counts on finite polynomial quotients

Apply §3.2 to the sample of `K`-algebra maps `A → R` and the moment identities of
§2.2. Prove that the recovered count at each `σ` is the number of maps `φ`
with `SignType.sign (φ(q_j)) = σ_j` for all `j`. These maps form a finite type,
of cardinality at most `dim_K A` by `card_algHom_le_finrank`. This identifies
the support and cardinalities from at most `1 + 2s dim_K A` weighted signatures.
For a supplied finite monic Gröbner basis, the coordinates of §1.2 and the Hermite
identity of §2.1 express the same moments using the standard-monomial table.
Transport through `Ideal.zeroLocusEquivAlgHom` to obtain the count formula on `Z`.
The counts are independent of the basis, polynomial representatives, and ordered
real closed extension. Summing all entries gives the number of distinct real points,
and the sum over sign vectors satisfying a Boolean test counts the points satisfying
that test. This is the correctness assertion associated with BPR, Algorithm 12.8, p. 456.

*Needs:* §§1.1–1.2, 2.1–2.2, 3.2; Mathlib `card_algHom_le_finrank`; Tau Ceti
`Ideal.zeroLocusEquivAlgHom`, `Ideal.zeroLocusEquivAlgHom_apply_mk`.

### 4.2 Agreement with univariate Hermite and Sturm–Tarski

In one variable, transport along `MvPolynomial (Fin 1) K ≃ₐ[K] K[X]`. For the ideal
generated by a nonzero polynomial `p`, use the induced quotient equivalence to
`AdjoinRoot p`. For a test represented by `h ∈ K[X]`, prove that §2.1 in the
power basis is the Hermite matrix of RealRootCountingAndIsolation §4.1 by its entry
formula. When `p` is a nonzero constant, both matrices have size zero.
The map `a ↦ a 0` identifies the real zero locus with the distinct roots of the scalar
extension of `p` to `R`. The query of §2.2 agrees with the univariate Hermite signature
of RealRootCountingAndIsolation §4.3 (BPR, Theorem 4.57, pp. 130–131) and hence with
`Polynomial.tarskiQuery (p.map _) (h.map _)` (`weightedQuery_eq_polynomial_tarskiQuery`),
also given by Tau Ceti's whole-line Sturm–Tarski theorem. Use
`determineSigns_tarskiQuery` to identify the count table with the existing univariate
counts, including non-squarefree `p` and nonzero constants (compare BPR, Algorithm 10.13,
p. 396).

*Needs:* §§2.1–2.2, 4.1; RealRootCountingAndIsolation §§4.1, 4.3; Mathlib
`MvPolynomial.uniqueAlgEquiv`, `AdjoinRoot`, `AdjoinRoot.powerBasis`; Tau Ceti
`Polynomial.tarskiQuery_eq_sum`, `TauCeti.Sturm.sum_sign_sturmSeq_univ`,
`TauCeti.SignDetermination.determineSigns_tarskiQuery`.

## Worked examples

- For `I = (x² − y, y² − 1)` over `ℚ`, the tests `(x,y,x−1)` give `(−,+,−)` and
  `(+,+,0)`, each with count one. The two nonreal points have `y = −1`.
- For `I = (y, x²(x−1))` and tests `(x,y,x)`, the positive counts are
  `(0,0,0) ↦ 1` and `(+,0,+) ↦ 1`. The quotient has dimension three.
- For `I = (y, x²+1)` the support is empty even for an empty test tuple. For
  `I = (x²−y, y²−1)` with an empty test tuple the empty sign vector has count two.
  The unit ideal gives empty support for every tuple.

## Scope and ownership

This roadmap owns the coordinate identities, weighted Hermite matrices, the Tarski
query formula over finite algebras, and sparse sign-count reconstruction. GroebnerGeometry
owns division and normal forms. ZeroDimensionalIdeals owns weighted trace signatures
and the correspondence between points and algebra maps. RealRootCountingAndIsolation
owns univariate Hermite matrices and the Descartes inertia identity.
RealAlgebraicGeometry owns the univariate sign-counting theory and CAD.
The polynomial scope is finite-dimensional quotients with a supplied finite monic
Gröbner basis.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial.zeroLocus`, `MvPolynomial.aeval`, `MvPolynomial.uniqueAlgEquiv`,
  `Ideal.Quotient.mkₐ`, `AdjoinRoot` and `card_algHom_le_finrank` supply
  the polynomial semantics, univariate comparison and cardinality bound.
- `Module.Basis.repr`, `Algebra.leftMulMatrix`, `Algebra.trace_eq_matrix_trace`,
  `Algebra.traceForm`, `Algebra.traceMatrix`, `Algebra.traceMatrix_of_basis_mulVec`,
  `LinearMap.BilinForm.toMatrix` and `Algebra.TensorProduct.basis` connect coordinates
  with algebra and base change. `AlgHom.liftEquiv` and `AlgHom.liftEquiv_symm_apply`
  identify algebra maps before and after extending scalars and compare their evaluations.
- `SignType.sign`, `signHom` and matrix rank and invertibility over `ℚ` supply the
  signs and linear algebra of the moment systems.

### From Tau Ceti

- `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean` and
  `TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.lean` supply membership of standard
  monomials, their basis and coordinates, and the equivalence between a finite basis
  index and finite dimension. `TauCeti/RingTheory/MvPolynomial/ZeroLocus.lean` supplies
  `Ideal.zeroLocusEquivAlgHom`, its evaluation rule and finiteness of the locus.
- `TauCeti/RingTheory/NormTrace/BaseChange.lean` supplies
  `TauCeti.Algebra.trace_baseChange_tmul`.
- `TauCeti/Data/Fintype/Fiber.lean` defines `Function.occCount`, and
  `TauCeti/Data/Matrix/OccCount.lean` proves `Function.mulVec_occCount`.
- `TauCeti/Geometry/RealAlgebraic/SignDetermination/Moments.lean` supplies the ternary
  and full sign matrices and their tensor formula. Its companion `Adapted.lean` supplies
  `linearIndependent_fullMatrix_columns`, `rank_fullMatrix_columns`,
  `exists_isUnit_fullMatrix_submatrix` and the univariate
  `Finset.exists_inv_fullMatrix_submatrix_mulVec_signSum`.
  `Recursive.lean` supplies `determineSigns_eq_signCount` and
  `determineSigns_tarskiQuery` for the univariate comparison.
- `TauCeti/LinearAlgebra/Matrix/Echelon/RowReduce.lean` supplies `span_rowReduce`
  and `isPivotedBy_rowReduceMatrix` for choosing adapted rows from the candidate rows.
- `TauCeti/Geometry/RealAlgebraic/SignDetermination/Defs.lean` and
  `TauCeti/Algebra/Polynomial/Sturm/Infinity.lean` supply
  `Polynomial.tarskiQuery_eq_sum` and `TauCeti.Sturm.sum_sign_sturmSeq_univ`.

### From [GroebnerGeometry](../GroebnerGeometry/README.md)

- §1.11 identifies the remainder of every maximal leading-term division chain
  with the normal form for a finite monic Gröbner basis.

### From [ZeroDimensionalIdeals](../ZeroDimensionalIdeals/README.md)

- §3.3 gives the signed count of algebra maps by the weighted trace form over an
  arbitrary real closed field.

### From [RealRootCountingAndIsolation](../RealRootCountingAndIsolation/README.md)

- §2.4 expresses the inertia of a symmetric matrix over an ordered field through
  the sign variations of its characteristic polynomial and its reflection.
- §§4.1 and 4.3 supply the univariate Hermite matrix and its signature identity.

## References

- S. Basu, R. Pollack, M.-F. Roy, [*Algorithms in Real Algebraic Geometry*](https://doi.org/10.1007/3-540-33099-2),
  2nd ed., Springer, 2006. Theorem 4.57, pp. 130–131, and §4.6, pp. 150–152, give
  the univariate and multivariate Hermite formulas. Proposition 8.20 and Algorithm 8.18,
  pp. 300–301, relate inertia to signs.
  Proposition 10.59, p. 384, and Algorithm 10.11, pp. 390–391, give the moment
  identity and the sign determination recurrence. Algorithm 10.13, p. 396, specializes
  to the univariate case. Propositions 12.5 and 12.7, pp. 450–451, characterize the
  quotient basis and its finiteness. Algorithms 12.4–12.5, pp. 453–454, and 12.7–12.8,
  pp. 455–456, give the quotient arithmetic and multivariate sign determination.
- C. Cohen and A. Mahboubi,
  [*Formal proofs in real algebraic geometry: from ordered fields to quantifier elimination*](https://doi.org/10.2168/LMCS-8(1:2)2012),
  LMCS 8(1), 2012. A formal precedent for Tarski queries and sign determination.
- K. Cordwell, Y. K. Tan and A. Platzer,
  [*A Verified Decision Procedure for Univariate Real Arithmetic with the BKR Algorithm*](https://doi.org/10.4230/LIPIcs.ITP.2021.14),
  ITP 2021, §§2.3.1–2.3.4, for the moment equation and the combination and reduction steps.
