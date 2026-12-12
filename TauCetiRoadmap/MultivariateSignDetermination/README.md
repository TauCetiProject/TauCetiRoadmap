# Roadmap: multivariate sign determination on zero-dimensional systems

**Summary.** Let a system of polynomial equations over an ordered field have a
finite-dimensional quotient algebra. Given a multiplication table for the quotient and a list
of test polynomials, determine every sign vector attained at a solution in a real closure,
together with the number of distinct solutions realizing it. The system can have multiple
roots or have no real solutions. Hermite's trace pairing computes each signed count over
the coefficient field, and adapted sign queries recover the joint counts with at most
`1 + 2sr` queries for `s` tests and `r` real solutions. A finite monic Gröbner basis provides
a second entry point that constructs the table and reduces the tests to quotient coordinates.

Tau Ceti's work on ZeroDimensionalIdeals supplies the trace-form theorem and the
identification of solutions with algebra maps. GroebnerGeometry supplies division and the
standard-monomial basis.
RealRootCountingAndIsolation supplies the signature computation through Descartes' rule
and Tau Ceti's univariate Hermite matrix gives the comparison in one variable.
The sign-counting theory from RealAlgebraicGeometry supplies the moment matrices
underlying the adapted query step.

Layer 1 builds quotient arithmetic and its Gröbner-basis entry point. Layer 2 computes
Tarski queries from Hermite matrices. Layer 3 builds the executable adapted query procedure.
Layer 4 composes them and compares the answer with univariate sign determination.

## Conventions

- `K` is an ordered field, presented to the algorithms with executable arithmetic, equality
  and order comparisons. `R` is a real closed field with an order-preserving embedding
  `K → R`. The real closure supplies the semantics. The programs use arithmetic over `K`
  and exact rational linear algebra. An existence theorem for an ordered real closure gives
  the usual interpretation even when no extension is supplied.
- For `I ⊆ MvPolynomial (Fin n) K`, write `A = MvPolynomial (Fin n) K ⧸ I` and
  `Z = MvPolynomial.zeroLocus R I`. Zero-dimensionality means `Module.Finite K A`.
  The unit ideal is allowed. Points of `Z` are equivalently the `K`-algebra maps `A → R`.
  Finite-algebra statements use these maps for any finite-dimensional commutative
  `K`-algebra `A`, including the zero algebra.
- Tests are an indexed tuple `q : Fin s → A`. A sign vector is a tuple of Mathlib
  `SignType` values. Rows of a sign matrix are exponent vectors in `Fin s → Fin 3`,
  with exponents `0, 1, 2` and `0^0 = 1`. Use the order negative, zero, positive for
  signs when adjoining candidate columns. Repeated tests retain their positions.
- Output is a finite list of distinct sign vectors with positive natural counts. Its
  value on a missing vector is zero. Signature is the positive index minus the negative
  index in `ℤ`. Each solution contributes its sign once, even in a nonreduced quotient.

## Layer 1: Finite quotient arithmetic

### 1.1 Coordinates and multiplication tables

For a basis `b : Basis (Fin N) K A`, a table consists of the coordinates `u` of `1`
and the constants `c[i,j,k]` with `b_i b_j = ∑_k c[i,j,k] b_k`. Define their realization
against `b` by these equations. Implement coordinate multiplication by bilinear
expansion, `(v w)_k = ∑_{i,j} v_i w_j c[i,j,k]`. Prove that the coordinate formulas for
unit, addition, scalar multiplication, multiplication and natural powers commute with
`b.repr`. In particular they compute products of the test elements entirely in
coordinates. For `v` representing `h`, form the matrix of multiplication by `h`
with column `j` equal to `v · e_j`, where `e_j` is the coordinate basis vector.
Prove agreement with `Algebra.leftMulMatrix` and prove that its trace is
`Algebra.trace K A h`. This realizes BPR, Algorithms 12.4–12.5.

*Needs:* Mathlib `Basis.repr`, `Algebra.leftMulMatrix`, `Algebra.trace_eq_matrix_trace`,
`Matrix.trace`.

**Check.** For `K[x]/(x² − 2)` with basis `(1,x)`, multiplication by `x` has columns
`(0,1)` and `(2,0)` and trace zero. In dimension zero the unit vector and all products are
empty, and their multiplication traces are zero.

### 1.2 From a finite monic Gröbner basis

Given a list of nonzero monic polynomials in the finite support format of GroebnerGeometry §1.11,
certified to be a Gröbner basis `G` of `I`, compute the basis list of the quotient.
If a leading monomial is `1`, the list is empty. Otherwise require for each variable
`x_i` a pure power `x_i^(d_i)` among the leading monomials, and use the least such
positive `d_i` found by scanning `G`. Enumerate the exponent box `0 ≤ a_i < d_i` in
lexicographic order on the coordinate tuples and retain the monomials divisible by none of
the leading monomials. Specify failure when some bound is missing. Prove that a successful
enumeration gives every standard monomial exactly once. Conversely, if no bound exists
for a variable and the leading monomial `1` is absent, all its pure powers are standard, so
the quotient is infinite-dimensional.

Reduce `1`, each product of two listed monomials, and each input test polynomial by
executable division. Reading the standard-monomial coefficients produces the table and
the test vectors of §1.1. Prove that they are realized by the reindexing of
`IsGroebnerBasis.basisQuotient` along the enumeration. Use the same entry point when
`n = 0`, where the exponent box has one empty tuple.

*Needs:* §1.1; GroebnerGeometry §1.11; Tau Ceti
`MonomialOrder.IsGroebnerBasis.mem_standardMonomials_iff`,
`MonomialOrder.IsGroebnerBasis.basisQuotient`,
`MonomialOrder.IsGroebnerBasis.finite_quotient_iff`.

**Checks.**

- For `G = [x² − y, y² − 1]` in lexicographic order `x > y`, the basis is
  `(1,y,x,xy)` and the table gives `x² = y` and `(xy)² = y`.
- With two variables and `G = [x]`, there is no bound for `y`. With no variables and
  the empty basis of the zero ideal, the quotient basis is `(1)`.

## Layer 2: Hermite matrices and the Tarski query

### 2.1 Weighted Hermite matrices in a basis

For a finite-dimensional commutative `K`-algebra `A`, define
`weightedHermiteMatrix b h` with a finite basis `b` of `A` and weight `h : A` as
`Algebra.traceMatrix K b * Algebra.leftMulMatrix b h`. This is the matrix `H_b(h)`
of the weighted pairing `(Algebra.traceForm K A).compl₂ (Algebra.lmul K A h)`. Apply Mathlib's
`Algebra.traceMatrix_of_basis_mulVec` to each column to get
`H_b(h)[i,j] = Algebra.trace K A (h * b_i * b_j)`. The polynomial entry point
in §4.1 applies this to `A = MvPolynomial (Fin n) K ⧸ I`, the class
`h = Ideal.Quotient.mk I g` of the test polynomial `g`, and the standard-monomial
basis supplied by §1.2.
The same interface in the power basis of a univariate quotient gives the existing
`Polynomial.hermiteMatrix` by §4.2.

Prove symmetry, linearity in `h`,
agreement with `Algebra.traceMatrix K b` at `h = 1`, and the change-of-basis
law `H_(bP)(h) = Pᵀ H_b(h) P` when the columns of `P` are the new basis vectors in old
coordinates. Under extension of scalars the matrix is mapped entrywise in the extended
basis. Use the trace base-change formula on `1 ⊗ (h b_i b_j)`.
For a realized multiplication table, precompute `τ_k = ∑_j c[k,j,j]` and
`D[i,j] = ∑_k c[i,j,k] τ_k`. The latter is `H_b(1)`. If `v` represents `h`,
compute the row `w = vᵀ D` and return `H_b(h)[i,j] = ∑_k c[i,j,k] w_k`.
Prove this by applying the trace functional to `h(b_i b_j)`. The precomputation
and each subsequent matrix use `O(N³)` field operations with dense tables.

*Needs:* §1.1; Mathlib `Algebra.traceForm`, `Algebra.traceMatrix`, `Algebra.traceMatrix_of_basis_mulVec`,
`Algebra.leftMulMatrix`, `LinearMap.BilinForm.toMatrix`, `Algebra.TensorProduct.basis`;
Tau Ceti `TauCeti.Algebra.trace_baseChange_tmul`.

### 2.2 The executable query

For `h ∈ A`, the result of the query is the integer
`∑_{φ : A →ₐ[K] R} (SignType.sign (φ h) : ℤ)`. Compute it from the table by applying
the signature-through-Descartes procedure to the matrix of §2.1. Correctness follows by
extending scalars, using the tensor product equivalence
`(R ⊗[K] A →ₐ[R] R) ≃ (A →ₐ[K] R)`, then applying Tau Ceti's
`sigPos_sub_sigNeg_traceForm_compl₂_lmul` over the real closed field `R`.
This theorem gives the difference of the counts of positive and negative evaluations,
which is the indicated sum of signs. Give the point-evaluation form for `A = K[x₁, …, xₙ] / I`.
Prove basis independence and independence of the ordered real closed extension.
Give the query formulas for zero, one, negation, and squares. In particular `TaQ(h²)`
counts the real points where `h` is nonzero, whereas `TaQ(h)` is a signed sum.
For a polynomial representative prove invariance under adding an element of `I`.

*Needs:* §2.1; RealRootCountingAndIsolation §2.4; Mathlib
`card_algHom_le_finrank` and the tensor product universal property;
Tau Ceti `TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul`,
`Ideal.zeroLocusEquivAlgHom`, `Ideal.finite_zeroLocus`.

**Checks.**

- For `A = ℚ[x]/(x² − 2)`, `H(x) = [[0,4],[4,0]]`. The queries for `1, x, x²`
  are `2, 0, 2`, although neither real point has `x = 0`.
- For `A = ℚ[x]/(x² + 1)`, the form for `1` has inertia `(1,1)` and the query is zero.
  For `A = ℚ[x]/(x²)`, the query for `1` is one and that for `x` is zero.

## Layer 3: Executable adapted sign queries

### 3.1 The finite-sample interface

Let `S` be a finite type of samples and let `B` be a type of query inputs with a designated
unit and multiplication. The evaluation `ev_a : B → R` of each sample must preserve
these operations. This includes coordinate arithmetic, where evaluation first decodes
the basis coordinates. For a test tuple `q` in `B`, use
`Function.occCount` of `a ↦ (j ↦ SignType.sign (ev_a (q_j)))` for the
specification of its counts. An exact oracle on `B` returns the sum over `S` of the signs
of the given input. For any distinct candidate columns containing every attained vector,
prove that their count vector solves the indicated rows of the moment system over `ℚ`.
For a row `e` the right side is the oracle value on `∏_j q_j^(e_j)`,
formed with the supplied operations in coordinate order. Apply
`Function.mulVec_occCount` and multiplicativity of sign, using Tau Ceti's `fullMatrix`
for the entries and `signMatrix` for a single coordinate.

*Needs:* Mathlib `SignType.sign`, `signHom`; Tau Ceti `Function.occCount`,
`Function.mulVec_occCount`, `TauCeti.SignDetermination.fullMatrix_apply`,
`TauCeti.SignDetermination.signInverse_mul_signMatrix`.

### 3.2 Sparse recursion and the query bound

Implement a sparse version of BPR, §10.3, which retains its query bound. At each step keep
the positive count table for the processed tail of the tuple, an ordered list of exponent
rows giving an invertible square matrix on its columns, and the query products and
oracle values on those rows. Start by querying the unit. When its count is positive,
the empty tuple has one column and one row (the empty exponent), with matrix `[1]`.
When the count is zero the support and row list are empty.

To prepend a test, take all three extensions of each old column and each old row.
The resulting candidate matrix is the tensor product of the old matrix and the
three-by-three `signMatrix`, in pair order with the old index first. Reuse the cached
products and values on the exponent-zero extensions. Form the exponent-one and
exponent-two products by prepending the new test and its square, respectively, and
query them. Solve the square system over `ℚ` with `TauCeti.rowReduce` on the
augmented rows. Its row-space theorem preserves the common solutions of the
original equations and the reduced equations. For an invertible coefficient
matrix, prove that all coefficient columns are pivots and read the solution
from the last column of the reduced rows, indexed by their pivots.
Use §3.1 to show that the solution consists of nonnegative integers. Keep just the
positive entries, converting these exactly to natural numbers.

The retained columns are a subset of the columns of an invertible matrix. To select the
next adapted rows without enumerating any other exponent vectors, apply `TauCeti.rowReduce`
to the transpose of the restricted matrix. The pivot columns in the reduced matrix are
independent. Row-span preservation implies that the corresponding columns of the original
transpose are independent. Using the rank of the restricted matrix, show that the pivot
indices select a square invertible submatrix of the original matrix on the retained columns.
Carry over the known products and values of the selected rows.
The empty matrix is invertible and requires neither pivoting nor queries. Provide the
recursion equations. Return failure if the initial count is negative, a required pivot is
absent, or a solved count is negative or nonintegral. Prove that for an exact oracle the
procedure succeeds and the output has no repeated sign vectors and gives the
count specified in §3.1 at every vector. Over a finite sample in one variable the table,
extended by zero, agrees after casting with Tau Ceti's `determineSigns_eq_signCount`.

Instrument the procedure by the oracle calls it issues. If the sample has size `r`, each
old support has size at most `r`, so at most `2r` new calls are issued per test. Prove
termination after the `s` tail updates and the total bound `1 + 2sr`, including the
unit call. The candidate matrices are at most `3r × 3r`.

*Needs:* §3.1; Mathlib `Matrix` and rank; Tau Ceti `TauCeti.rowReduce`,
`TauCeti.span_rowReduce`, `TauCeti.isPivotedBy_rowReduceMatrix`,
`TauCeti.length_rowReduce_ofFn`,
`TauCeti.SignDetermination.fullMatrix_fin_succ`,
`TauCeti.SignDetermination.signMatrix_mul_signInverse`,
`TauCeti.SignDetermination.determineSigns_eq_signCount`.

**Check.** For sample points `−1, 0, 1` and tests `(x,x)`, the only positive columns are
`(−,−), (0,0), (+,+)`, each with count one. The candidate columns include mixed signs
before solving, and the retained matrix must have three rows after pruning.

## Layer 4: Multivariate sign determination

### 4.1 The table and polynomial interfaces

Run §3.2 with the unit and multiplication of §1.1 and the oracle of §2.2. Prove
that the count at each `σ` is the number of `K`-algebra maps `φ : A → R` such that
`SignType.sign (φ(q_j)) = σ_j` for every `j`. These maps form a finite type, of
cardinality at most `N` by `card_algHom_le_finrank`. Thus the table reports exactly
the realized sign vectors with their cardinalities, and uses at most `1 + 2sN` queries.
From the multiplication table, bound the arithmetic over `K` by
`O((1 + sr)(N+1)⁴)`. Each new product is one dense coordinate multiplication after
squaring the new test once, each Hermite matrix uses the contraction in §2.1, and
successive dense matrix powers for the trace recurrence cost `O((N+1)⁴)` per query.
For a supplied certified Gröbner basis, compose with §1.2 and transport counts through
`Ideal.zeroLocusEquivAlgHom` to obtain the same theorem on `Z`. In particular, output
is invariant under a change of basis or of polynomial representatives and under any
choice of ordered real closed extension. Summing the entries gives the number of distinct
real points, and summing the entries satisfying any Boolean test of signs counts the
points satisfying that test.

*Needs:* §§1.1–1.2, 2.2, 3.2; Mathlib `card_algHom_le_finrank`; Tau Ceti
`Ideal.zeroLocusEquivAlgHom`, `Ideal.zeroLocusEquivAlgHom_apply_mk`.

### 4.2 Agreement with univariate Hermite and Sturm–Tarski

In one variable, transport along `MvPolynomial (Fin 1) K ≃ₐ[K] K[X]`. For the ideal
generated by a nonzero polynomial `p`, use the induced quotient equivalence to
`AdjoinRoot p`. For a test represented by `h ∈ K[X]`, use
`Polynomial.hermiteMatrix_apply` to prove that §2.1 in the power basis gives Tau Ceti's
`Polynomial.hermiteMatrix p h`. When `p` is a nonzero constant, both matrices have size zero.
The map `a ↦ a 0` identifies the real zero locus with the distinct roots of the scalar
extension of `p` to `R`. Prove that the
query of §2.2 is `Polynomial.tarskiQuery (p.map _) (h.map _)`, hence also the
whole-line Sturm–Tarski signed sum computed by Tau Ceti's Sturm sequence. Use
`determineSigns_tarskiQuery` to identify the output counts with the existing univariate
ones, including non-squarefree `p` and nonzero constants.

*Needs:* §§2.1–2.2, 4.1; Mathlib `MvPolynomial.uniqueAlgEquiv`, `AdjoinRoot`,
`AdjoinRoot.powerBasis`; Tau Ceti `Polynomial.hermiteMatrix`,
`Polynomial.hermiteMatrix_apply`, `Polynomial.tarskiQuery_eq_sum`,
`TauCeti.Sturm.sum_sign_sturmSeq_univ`,
`TauCeti.SignDetermination.determineSigns_tarskiQuery`.

## Worked examples

- For `I = (x² − y, y² − 1)` over `ℚ`, the tests `(x,y,x−1)` give `(−,+,−)` and
  `(+,+,0)`, each with count one. The two nonreal points have `y = −1`.
- For `I = (y, x²(x−1))` and tests `(x,y,x)`, the output is `(0,0,0) ↦ 1` and
  `(+,0,+) ↦ 1`. The quotient has dimension three.
- For `I = (y, x²+1)` the output is empty even for an empty test list. For
  `I = (x²−y, y²−1)` with an empty test list the empty sign vector has count two.
  The unit ideal gives an empty output for every test list.

## Scope and ownership

This roadmap owns the table and Gröbner-basis interfaces, weighted Hermite matrix
computation, the Tarski query over finite algebras, and executable sparse sign counts on
finite samples and zero-dimensional systems. GroebnerGeometry owns division and the
standard-monomial theory. ZeroDimensionalIdeals owns weighted trace forms and point
counts. RealRootCountingAndIsolation owns univariate Hermite matrices and the matrix
signature procedure, and RealAlgebraicGeometry owns the univariate sign-counting theory
and CAD. The polynomial entry point takes a supplied certified Gröbner basis. The
geometric scope is finite-dimensional quotient algebras, and the outputs are counts
and sign vectors.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial.zeroLocus`, `MvPolynomial.aeval`, `MvPolynomial.uniqueAlgEquiv`,
  `Ideal.Quotient.mkₐ`, `AdjoinRoot` and `card_algHom_le_finrank` supply
  the polynomial semantics, univariate comparison and cardinality bound.
- `Basis.repr`, `Algebra.leftMulMatrix`, `Algebra.trace_eq_matrix_trace`, `Algebra.traceForm`,
  `Algebra.traceMatrix`, `Algebra.traceMatrix_of_basis_mulVec`,
  `LinearMap.BilinForm.toMatrix`, `Algebra.TensorProduct.basis` and the tensor product
  universal property connect finite data with algebra and base change.
- `SignType.sign`, `signHom`, `Matrix` and exact arithmetic in `ℚ` supply the signs and
  linear algebra used to solve the moment systems.

### From Tau Ceti

- `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean` and
  `TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.lean` supply membership of standard monomials,
  their basis, and the equivalence between a finite basis index and finite dimension.
  `TauCeti/RingTheory/MvPolynomial/ZeroLocus.lean` supplies
  `Ideal.zeroLocusEquivAlgHom`, its evaluation rule and finiteness of the locus.
- `TauCeti/RingTheory/NormTrace/BaseChange.lean` supplies
  `TauCeti.Algebra.trace_baseChange_tmul`; `TauCeti/FieldTheory/RealClosure/Basic.lean`
  supplies `TauCeti.RealClosure.exists_realClosure`.
- `TauCeti/Algebra/Polynomial/HermiteMatrix.lean` supplies
  `Polynomial.hermiteMatrix` and `Polynomial.hermiteMatrix_apply`, the univariate
  matrix and its trace formula on `AdjoinRoot p` used in §4.2.
- `TauCeti/RingTheory/Trace/RealAlgebra.lean` supplies
  `TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul` for any finite commutative
  algebra over an ordered real closed field, including nonreduced algebras and the zero algebra.
- `TauCeti/LinearAlgebra/Matrix/Echelon/RowReduce.lean` supplies `TauCeti.rowReduce`
  and its row-span, pivot and rank theorems for the augmented solve and row selection in §3.2.
- `TauCeti/Data/Matrix/OccCount.lean` supplies `Function.occCount` and
  `Function.mulVec_occCount`. `TauCeti/Geometry/RealAlgebraic/SignDetermination/Moments.lean`
  supplies the ternary and full sign matrices.
  `Recursive.lean` supplies `determineSigns_eq_signCount` and
  `determineSigns_tarskiQuery` as comparison theorems for the univariate procedure.
  `Defs.lean` and `TauCeti/Algebra/Polynomial/Sturm/Infinity.lean` supply
  `Polynomial.tarskiQuery_eq_sum` and `TauCeti.Sturm.sum_sign_sturmSeq_univ`.

### From [GroebnerGeometry](../GroebnerGeometry/README.md)

- §1.11 supplies the executable remainder and its equality with the normal form for a
  supplied finite monic Gröbner basis.

### From [RealRootCountingAndIsolation](../RealRootCountingAndIsolation/README.md)

- §2.4 supplies the executable signature of a symmetric matrix over an ordered field,
  with correctness in any ordered real closed extension.

## References

- S. Basu, R. Pollack, M.-F. Roy, [*Algorithms in Real Algebraic Geometry*](https://doi.org/10.1007/3-540-33099-2),
  2nd ed., Springer, 2006. Use Theorem 4.100 for multivariate Hermite, Algorithm 8.18
  for signatures, §10.3 (especially Proposition 10.59 and Algorithm 10.11) for sign
  determination, and §12.2, Algorithms 12.4–12.8, for the zero-dimensional computation.
  The row selection in §3.2 uses a restricted tensor matrix and elimination to keep
  already computed moments.
- C. Cohen and A. Mahboubi,
  [*Formal proofs in real algebraic geometry: from ordered fields to quantifier elimination*](https://doi.org/10.2168/LMCS-8(1:2)2012),
  LMCS 8(1), 2012. A formal precedent for Tarski queries and sign determination.
- K. Cordwell, Y. K. Tan and A. Platzer,
  [*A Verified Decision Procedure for Univariate Real Arithmetic with the BKR Algorithm*](https://doi.org/10.4230/LIPIcs.ITP.2021.14),
  ITP 2021, §2.2. A formal precedent for recursive adapted queries.
