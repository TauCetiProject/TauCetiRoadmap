# Roadmap: Counting subspaces, flags and matrices over finite fields

**Summary.** Linear algebra over a finite field 𝔽_q is a source of q-analogues: where the
symmetric group has n! elements, the complete flags of 𝔽_qⁿ number
`[n]_q! = (1)(1 + q)⋯(1 + q + ⋯ + q^(n−1))`, and where permutations have cycle types, matrices
have orbit types. This roadmap builds both sides of that analogy.

The first side is subspaces and flags. Over a field with q elements the chains of subspaces of
𝔽_qⁿ of prescribed dimensions are counted by q-multinomial coefficients, the complete flags by
`[n]_q!`, and the ordered bases adapted to a given complete flag by `q^(n choose 2) (q − 1)ⁿ`, so
that `|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ [n]_q!`. Over every field the general linear group is
the disjoint union of the double cosets `B P_w B` of the upper triangular group B, one for each
permutation w; the flags in the cell of w are those in relative position w to the standard flag,
and over 𝔽_q there are `q^(ℓ(w))` of them, ℓ(w) the number of inversions. In every cell other than
B itself the trace takes each value equally often, so the invertible matrices of trace zero number
`(|GL_n(𝔽_q)| + (−1)ⁿ (q − 1) q^(n choose 2)) / q`.

The second side is conjugacy classes of matrices. An endomorphism g of a finite-dimensional vector
space over any field K makes the space a module over K[X], a direct sum of modules `K[X]/(fᵉ)`
with f monic irreducible; the exponents attached to f form a partition `Φ_g(f)`, and the function
`Φ_g` (the orbit type) is a complete invariant of similarity. Every finitely supported Φ with
`Σ_f |Φ(f)| deg f = n` occurs. Over 𝔽_q the number of conjugacy classes of n × n matrices is
`Σ_(λ ⊢ n) q^(ℓ(λ))`, with generating function `∏_(j ≥ 1) (1 − q xʲ)⁻¹`.

The third side is the cycle index. Over a principal ideal domain R with an irreducible f whose
residue field has Q elements, the module `⊕_i R/(f^(λ_i))` has
`Q^(Σ_j (λ′_j)²) ∏_i ∏_(s=1)^(m_i) (1 − Q^(−s))` automorphisms, and these modules, over all λ ⊢ n,
have total mass `Σ 1/|Aut| = Q^(n choose 2) / ∏_(i=1)^n (Q^i − 1)`, which for R = ℤ is Hall's
identity for abelian p-groups. With `R = 𝔽_q[X]` the automorphism counts are the centralizer
orders `c_f(λ)` of matrices, and the cycle index theorem follows: for weights `t_(f,λ)` in a
commutative ℚ-algebra,
`Σ_n x^n |GL_n(𝔽_q)|⁻¹ Σ_(M ∈ Mat_n(𝔽_q)) ∏_f t_(f,Φ_M(f)) = ∏_f Σ_λ t_(f,λ) x^(|λ| deg f) / c_f(λ)`.
Its specializations count scalar, nilpotent, invertible and diagonalizable matrices and give the
identity `1/(1 − x) = ∏_(n ≥ 1) ∏_(r ≥ 1) (1 − q^(−rn) xⁿ)^(−β*(n,q))`, β*(n,q) being the number
of monic irreducible polynomials of degree n other than X.

Tau Ceti already provides most of the ground: Gaussian binomial coefficients with the subspace
count, q-factorials and the reciprocal q-Pochhammer series, the counts of monic irreducible
polynomials, the order of `GL_n(𝔽_q)`, the index `[n]_q!` of the upper triangular group, the
Bruhat cells with their point counts, the similarity classes of endomorphisms, and the
Fine–Herstein count of nilpotent matrices with its mass form. WordAndPermutationStatistics
supplies the q-multinomial coefficients that count partial flags. ArithmeticStatisticsPartIV
states the automorphism count and Hall's identity for abelian p-groups, which Layer 3 extends to
every principal ideal domain and every value of the variable. DeligneLusztigTheory counts the
conjugacy classes of `GL_n(𝔽_q)` itself. LabelledPosetsAndRankSelection and
IncidenceAlgebrasAndBinomialPosets use the flag counts of Layer 1.

Layer 1 counts subspaces, intervals of the subspace lattice, complements, injective linear maps,
partial and complete flags and the bases adapted to a flag (§§1.1–1.2, which need nothing else from
this roadmap), then studies the action of the general linear group on flags, proves the
uniqueness half of the Bruhat decomposition with its relative-position description and the
cardinalities of the double cosets, and counts invertible matrices of trace zero cell by cell.
Layer 2 defines the orbit type of an endomorphism over any field, proves that it classifies
similarity classes and that every type occurs, and counts the conjugacy classes of matrices over a
finite field. Layer 3 counts automorphisms of finite torsion modules over a principal ideal domain,
extends the identity of successive Durfee squares and Hall's identity to that generality, computes
centralizers of matrices over 𝔽_q, and proves the cycle index theorem and its specializations.

## Conventions

- **Fields and counts.** K is any field and F a finite field with `q = Nat.card F` elements.
  Vector spaces are finite-dimensional. Counts are `Nat.card`, as natural numbers; identities that
  need division are stated in ℚ, or in ℤ with the denominator cleared.
- **The group and its action.** For a space V, `GL(V)` is the unit group `(Module.End K V)ˣ`,
  acting on `Module.End K V` by conjugation through `ConjAct`, as in Tau Ceti
  `Module.AEval'.stabilizerMulEquiv`. The class of g is `MulAction.orbit`, its centralizer
  `MulAction.stabilizer`. For matrices, `GL (Fin n) K` is Mathlib's
  `Matrix.GeneralLinearGroup`, matrices act on `Fin n → K` by `Matrix.toLin'`, and the conjugacy
  classes of the monoid `Matrix (Fin n) (Fin n) K` are Mathlib's `ConjClasses`, which are the
  orbits of `GL (Fin n) K`. Every statement about endomorphisms of V comes with its matrix form,
  the case `V = Fin n → K`; the similarity classes of all sizes are Tau Ceti's
  `TauCeti.SimilarityClass K`, with `TauCeti.SimilarityClass.ofEnd`.
- **Monic irreducible polynomials.** `I(K)` is the subtype `{f : K[X] // f.Monic ∧ Irreducible f}`,
  named `MonicIrreducible K`; its element X is `monicIrreducibleX K`. Over F, `β(n, q)` is the
  cardinality `Set.ncard` of Tau Ceti's `Polynomial.monicIrreduciblesOfDegree F n`, and `β*(n, q)`
  that of the same set minus `{X}`.
- **Partitions.** A partition of any size is an element of `Σ m, Nat.Partition m`; ∅ is the
  partition of 0, `|λ|` the size, `ℓ(λ)` the number of parts, `m_i(λ)` the multiplicity of the part
  i, `λ′_i` the number of parts at least i (the parts of the conjugate partition, `conjPart λ i`),
  and `h_i(λ) = λ′_1 + ⋯ + λ′_i = Σ_j min(λ_j, i)`. The partition `1ᵏ` with k parts equal to 1 is
  the conjugate of `Nat.Partition.indiscrete k`.
- **q-analogues.** The Gaussian binomial coefficient `[n, k]_q` is Tau Ceti's
  `TauCeti.gaussianBinomial q n k`, the q-factorial `[n]_q!` is `TauCeti.qFactorial q n`, and the
  q-Pochhammer product is `TauCeti.qPochhammer x q n = ∏_(i < n) (1 − x qⁱ)`, so that
  `(u; u)_m = ∏_(i=1)^m (1 − uⁱ)`. The reciprocal q-Pochhammer series
  `U_u(t) = Σ_k tᵏ / (u; u)_k` is `TauCeti.qPochhammerInvSeries u`; `U_u(u t)` is its image under
  `PowerSeries.rescale u`. The q-multinomial coefficient `[n; a_0, …, a_k]_q` is that of
  WordAndPermutationStatistics §1.3. All of them are evaluated at `q = Nat.card F` in ℕ, never at
  the image of q in F.
- **Flags and permutations.** A complete flag of V is an element of Mathlib's
  `Flag (Submodule K V)`, a maximal chain of subspaces. A partial flag of type
  `(a_0, …, a_k)`, a weak composition of `dim V`, is a monotone family `W_0 ≤ ⋯ ≤ W_(k−1)` with
  `dim W_i = a_0 + ⋯ + a_i`; zero parts are allowed and repeat a subspace. On `Kⁿ = Fin n → K` the
  standard basis is `Pi.basisFun K (Fin n)` with vectors `e_0, …, e_(n−1)`, and the standard flag
  is `E_i = (Pi.basisFun K (Fin n)).flag i`, the span of `e_0, …, e_(i−1)`. A basis
  `b : Module.Basis (Fin n) K V` is adapted to a complete flag Φ when `b.toFlag = Φ`. The flag of
  `g ∈ GL_n(K)` is `g E`, spanned by the initial segments of the columns of g, which is
  `Module.Basis.toFlag` of the basis of columns. B is Tau Ceti's
  `TauCeti.upperTriangularGroup (Fin n) K`, the stabilizer of E. The permutation matrix of
  `w ∈ Equiv.Perm (Fin n)` is `P_w = TauCeti.permutationGL w`, with `P_w e_k = e_(w k)`, so that
  `P_v P_w = P_(vw)`. The length `ℓ(w)` is `(TauCeti.permCoxeterSystem n).length w`, the number of
  inversions of w by `TauCeti.permCoxeterSystem_length_eq_card_inversion`. Stanley works with the
  flag of row spaces and the lower triangular group; his statements are the transposes of the ones
  here, with the same permutation. His flag `ψ(A)` of a matrix A is the flag `Aᵀ E` here; his
  w-reduced matrices (`A_(i,w(i)) = 1`, `A_(ij) = 0` for `j > w(i)`, `A_(j,w(i)) = 0` for `j > i`)
  are the transposes `(j P_w)ᵀ` with j in Tau Ceti's `TauCeti.unitriangularInversionGroup K w`; his
  Schubert cell `Ω_w` is the set of flags in relative position w to E below; and his Bruhat cell
  `Γ_w` is `{A : Aᵀ ∈ B P_w B}`.
- **Infinite products of power series.** A product over `I(F)` of power series with constant term
  1, in which only finitely many factors differ from 1 modulo `x^N` for each N, is stated as
  `HasProd` for the topology of `PowerSeries.WithPiTopology`, for every topology on the coefficient
  ring. Products over `r ≥ 1` of factors `(1 − uʳ y)⁻¹` converge only for an analytic topology;
  they are stated in `𝕜⟦x⟧` for a complete normed field 𝕜 with `‖u‖ < 1`, and each one also has a
  formal form with `U_u`, which is the primary statement.
- **A corrected statement.** In the product formula for `1/(1 − x)` (EC1 Corollary 1.10.11(a)) the
  exponent is `q^(−rn)`, the form that the proof establishes; the printed `q^(rn)` is false already
  at the coefficient of x.

## Layer 1: Subspaces and flags

### 1.1 Subspaces, intervals, complements and injective maps

Let V have dimension n over F. Prove that for subspaces `W ≤ U` and `dim W ≤ k`, the subspaces Y
with `W ≤ Y ≤ U` and `dim Y = k` number `[dim U − dim W, k − dim W]_q`, from the order isomorphism
of the interval `[W, U]` with the subspaces of `U/W`
(`Submodule.iccOrderIsoQuotientOfMapEq`) and the subspace count. Prove that a subspace W of
dimension k has exactly `q^(k(n − k))` complements, as the graphs of the linear maps from a fixed
complement to W. Prove that the injective linear maps from `F^k` to V number
`∏_(i < k) (qⁿ − qⁱ)` for every k (the product vanishes for `k > n`), by the bijection with the
linearly independent k-tuples counted by Mathlib's `card_linearIndependent`.

*Source:* EC1 Prop 1.7.2 and its proof (p. 64); M. Aigner, *A Course in Enumeration*, Exercise 1.74
(p. 43); K. Morrison, *Integer sequences and matrices over finite fields*,
§1.3; Axiom `FiniteFieldMatrix/SubspaceCount.lean`.

*Needs:* Tau Ceti `TauCeti.card_submodule_finrank_eq_gaussianBinomial`,
`Submodule.iccOrderIsoQuotientOfMapEq`, `TauCeti.gaussianBinomial`; Mathlib
`card_linearIndependent`, `IsCompl`, `LinearMap.graph`.

*Suggested form:* `card_submodule_Icc_finrank_eq_gaussianBinomial`, `card_isCompl`.

**Checks.**

- In `𝔽_2³` the planes containing a fixed line number `[2, 1]_2 = 3`, and a line has
  `2^(1·2) = 4` complementary planes, of the 7 planes.
- With `k < dim W` there is no such subspace, while `[dim U − dim W, 0]_q = 1` for the truncated
  index `k − dim W = 0`: the hypothesis `dim W ≤ k` cannot be dropped.

### 1.2 Counting flags and adapted bases

Over any field K and for V of dimension n, prove that each complete flag of V contains exactly one
subspace of each dimension `0, …, n`, so that `Flag (Submodule K V)` is in bijection with the
strictly increasing sequences `V_0 < V_1 < ⋯ < V_n` with `dim V_i = i`, and that every complete
flag is `b.toFlag` for a basis b of V; a basis b is adapted to the flag `(V_i)` exactly when
`b_i ∈ V_(i+1) \ V_i` for every `i < n`.

Over F, prove:

- the partial flags of type `(a_0, …, a_k)` number the q-multinomial coefficient
  `[n; a_0, …, a_k]_q`, equivalently `[n]_q! / ∏_j [a_j]_q!` and equivalently
  `∏_(i < k) [a_0 + ⋯ + a_(i+1), a_(i+1)]_q`, by choosing the largest subspace `W_(k−1)` first and
  applying §1.1 inside it;
- the complete flags number `[n]_q!`, the case of all `a_j` equal to 1 through the bijection
  above (EC1 Prop 1.10.12);
- the bases adapted to a fixed complete flag number `q^(n choose 2) (q − 1)ⁿ`, choosing `b_i` in
  `V_(i+1) \ V_i` in `q^(i+1) − qⁱ` ways;
- hence, counting ordered bases by their flags, `|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ [n]_q!`
  (EC1 Prop 1.10.1), the ordered bases of `Fⁿ` being the columns of the invertible matrices.

These counts are the ones other roadmaps use for the subspace lattice: its maximal chains and its
chains with prescribed ranks.

*Source:* EC1 Props 1.10.1 and 1.10.12 (pp. 89, 101) and §3.13 (flag f-vector of the subspace
lattice); Morrison, §§1.2 and 1.5; Axiom `FiniteFieldMatrix/SubspaceChains.lean`,
`GeneralLinearGroup.lean`.

*Needs:* §1.1; WordAndPermutationStatistics §1.3; Mathlib `Flag`, `Module.Basis.flag`,
`Module.Basis.toFlag`, `Matrix.card_GL_field`; Tau Ceti
`TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`, `TauCeti.qFactorial`,
`TauCeti.natCard_GL`.

*Suggested form:* `card_partialFlag_mul_prod_qFactorial` (the form with the q-factorials
cleared), `card_flag_submodule`, `card_basis_toFlag_eq`, `natCard_GL_eq_mul_qFactorial`.

**Checks.**

- `k = 1`: the subspaces of dimension `a_0` number `[n, a_0]_q`; in `𝔽_2⁴`, `[4, 2]_2 = 35`.
- In `𝔽_2³` the chains line ≤ plane number `[3; 1, 1, 1]_2 = 21 = 1 · 3 · 7`, the complete flags
  (7 lines, each in 3 planes), while the chains with `a = (1, 0, 2)` (a line repeated) number
  `[3, 1]_2 = 7`.
- `𝔽_2²` has 3 complete flags, each with `2^1 · 1² = 2` adapted bases, and
  `|GL_2(𝔽_2)| = 2 · 1 · 3 = 6`; in `𝔽_2³` each flag has `2³ = 8` adapted bases and
  `8 · 21 = 168 = |GL_3(𝔽_2)|`.
- `Flag (Submodule K V)` for `V = 0` has exactly one element, and `[0]_q! = 1`.

### 1.3 The general linear group acting on flags

Over any field K, construct the action of `GL(V)` on `Flag (Submodule K V)` by images of
subspaces, and prove that it is transitive and that the stabilizer of `b.toFlag` is the group of
automorphisms whose matrix in the basis b is upper triangular. For `V = Kⁿ`, prove that
`g ↦ g E` induces a bijection from `GL_n(K) ⧸ B` onto the complete flags: it is surjective, and
`g E = g′ E` exactly when `g⁻¹ g′ ∈ B`. The adapted bases of E are the columns of the elements of
B, so over F, `|B| = q^(n choose 2) (q − 1)ⁿ` by §1.2, in agreement with
`TauCeti.natCard_upperUnitriangularGroup` and the index of the unitriangular group, and the index
`[n]_q!` of B (`TauCeti.index_upperTriangularGroup_eq_qFactorial`) is the flag count of §1.2.

Prove that `GL(V)` acts transitively on the partial flags of each type, and that for `V = Fⁿ` the
stabilizer of the chain of coordinate subspaces is the block upper triangular group
`TauCeti.blockTriangularGroup` of the composition (zero parts removed), so that its index is the
partial-flag count of §1.2.

*Source:* EC1 §1.10, pp. 100–101; Axiom `FiniteFieldMatrix/BruhatDecomposition.lean`,
`SubspaceChains.lean`.

*Needs:* §§1.1–1.2; Mathlib `Matrix.GeneralLinearGroup.toLin`, `MulAction.index_stabilizer`;
Tau Ceti `TauCeti.upperTriangularGroup`, `TauCeti.blockTriangularGroup`,
`TauCeti.index_upperTriangularGroup_eq_qFactorial`,
`TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup`,
`TauCeti.natCard_upperUnitriangularGroup`.

*Suggested form:* `flagOf`, `flagOf_surjective`, `flagOf_eq_flagOf_iff`,
`natCard_upperTriangularGroup`.

**Checks.**

- `𝔽_2²`: `|B| = 2` and `[GL_2(𝔽_2) : B] = 3`, the three lines.
- For the type `(1, 2)` of `𝔽_2³` the stabilizer of the coordinate line has
  `|GL_1| |GL_2| 2^(1·2) = 1 · 6 · 4 = 24` elements and index `168 / 24 = 7 = [3, 1]_2`.

### 1.4 The Bruhat decomposition and Schubert cells

Over any field K, prove that every `g ∈ GL_n(K)` lies in exactly one double coset `B P_w B`:
existence is Tau Ceti's `TauCeti.exists_mem_doubleCoset_permutationGL`, and uniqueness is the
target, over every field including 𝔽_2. When `Kˣ` is nontrivial, uniqueness with the cells indexed
by the Weyl group of the Tits system is Tau Ceti's `TauCeti.TitsSystem.existsUnique_mem_bruhatCell`
for `TauCeti.glTitsSystem`; over 𝔽_2 the upper triangular group and the normalizer of the diagonal
torus do not form a Tits system, and the target is stated with the permutation matrices directly.
Prove the relative-position description: `g ∈ B P_w B` exactly when
`dim (E_j ∩ g E_i) = #{k < i : w(k) < j}` for all `0 ≤ i, j ≤ n`. The forward direction holds
because both sides are unchanged under `g ↦ b g b′` for `b, b′ ∈ B` and agree at `g = P_w`; it
already gives uniqueness, since these dimensions determine w.

Define the Schubert cell `Ω_w` as the set of complete flags of `Kⁿ` in relative position w to E,
that is the image of Tau Ceti's `TauCeti.bruhatCell K w` under the bijection of §1.3. Prove that
the complete flags are the disjoint union of the `Ω_w`, and that every complete flag is
`j P_w E` for exactly one w and exactly one j in `TauCeti.unitriangularInversionGroup K w`. The
columns of such a `j P_w` are Stanley's canonical basis of the flag: its transpose is his
w-reduced matrix, for the same w. For a fixed w, the uniqueness of j is Tau Ceti's
`TauCeti.unitriangularInversionGroupEquivBruhatCell`, and the factorization `g = j P_w b` of an
element of `B P_w B` with unique `j ∈ U_w` and `b ∈ B` (the transpose of Stanley's `A = LM`) is
`TauCeti.mem_doubleCoset_permutationGL_iff` with `TauCeti.eq_and_eq_of_mul_permutationGL_mul_eq`.

Over F, prove `|Ω_w| = q^(ℓ(w))` (from `TauCeti.natCard_bruhatCell_eq_pow_length`) and
`|B P_w B| = q^(n choose 2) (q − 1)ⁿ q^(ℓ(w))`.

*Source:* EC1 §1.10, (1.115)–(1.117), pp. 101–102; Axiom
`FiniteFieldMatrix/BruhatDecomposition.lean`.

*Needs:* §1.3; Tau Ceti `TauCeti.exists_mem_doubleCoset_permutationGL`,
`TauCeti.mem_doubleCoset_permutationGL_iff`, `TauCeti.bruhatCell`, `TauCeti.iUnion_bruhatCell`,
`TauCeti.natCard_bruhatCell_eq_pow_length`, `TauCeti.unitriangularInversionGroup`,
`TauCeti.unitriangularInversionGroupEquivBruhatCell`,
`TauCeti.eq_and_eq_of_mul_permutationGL_mul_eq`, `TauCeti.permutationGL`,
`TauCeti.permCoxeterSystem`, `TauCeti.glTitsSystem`,
`TauCeti.TitsSystem.existsUnique_mem_bruhatCell`; Mathlib `DoubleCoset.doubleCoset`.

*Suggested form:* `existsUnique_mem_doubleCoset_permutationGL`,
`mem_doubleCoset_permutationGL_iff_finrank`, `natCard_doubleCoset_permutationGL`.

**Checks.**

- Over 𝔽_2 with n = 2, `B P_1 B = B` has 2 elements and `B P_s B` has 4, for the transposition s;
  `2 + 4 = 6 = |GL_2(𝔽_2)|`, so the two cosets are disjoint although the Tits system axioms fail.
- `|Ω_1| = 1` (the flag E) and `|Ω_(w_0)| = q^(n choose 2)` for the longest permutation `w_0`,
  the flags in general position to E.
- n = 3 and w with `w(0) = 1`, `w(1) = 2`, `w(2) = 0` (Stanley's word 231, `ℓ(w) = 2`): the j of
  `U_w` have free entries at (0, 1) and (0, 2), and `j P_w` has columns `(x, 1, 0)`, `(y, 0, 1)`,
  `(1, 0, 0)`. Their transpose, with rows `(x, 1, 0)`, `(y, 0, 1)`, `(1, 0, 0)`, is w-reduced in
  Stanley's sense for this w and not for `w⁻¹` (word 312), so the dictionary of the Conventions
  does not exchange w and `w⁻¹`.
- Summing the double cosets gives `|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ Σ_w q^(ℓ(w))` (EC1
  (1.117)); compared with §1.2 this is `Σ_w q^(ℓ(w)) = [n]_q!`, Tau Ceti's
  `TauCeti.sum_pow_permCoxeterSystem_length` at `x = q`.

### 1.5 Invertible matrices of trace zero

Over F, let `a_n` be the number of `(α_1, …, α_n) ∈ (F^×)ⁿ` with `Σ α_i = 0`. Prove
`q a_n = (q − 1)ⁿ + (−1)ⁿ (q − 1)` in ℤ, from the recursion `a_(n+1) = (q − 1)ⁿ − a_n`.

Prove that the trace is equidistributed on every double coset other than B: for `w ≠ 1` and every
`c ∈ F`, the elements of `B P_w B` of trace c number `|B P_w B| / q`. Write `g = j P_w b` with
`j ∈ U_w` and `b ∈ B` (§1.4), and let r be the least index with `w(r) ≠ r`; then `w(r) > r` and
`w⁻¹(r) > r`, so the entry `x = j_(r, w(r))` is free in `U_w`, it is the diagonal entry
`(j P_w)_(rr)`, and `tr g = b_(rr) x + (terms not involving x)` with `b_(rr) ≠ 0`. On B the
elements of trace 0 number `q^(n choose 2) a_n`, the diagonal entries being units.

Let `γ_0(n, q)` be the number of `g ∈ GL(V)` with trace 0, V of dimension n. Deduce
`q γ_0(n, q) = |GL_n(𝔽_q)| + (−1)ⁿ (q − 1) q^(n choose 2)` in ℤ, and that for each `c ≠ 0` the
elements of trace c number `(|GL_n(𝔽_q)| − γ_0(n, q)) / (q − 1)`, since `g ↦ c⁻¹ g` is a
bijection from the elements of trace c onto those of trace 1.

*Source:* EC1 Lemma 1.10.14 and Prop 1.10.15 with its proof (p. 103); Axiom
`FiniteFieldMatrix/GeneralLinearGroup.lean`.

*Needs:* §1.4; Mathlib `LinearMap.trace`, `Matrix.trace`.

*Suggested form:* `natCard_mul_card_units_sum_eq_zero`, `natCard_doubleCoset_trace_eq`,
`natCard_mul_card_GL_trace_eq_zero`.

**Checks.**

- `a_0 = 1`, `a_1 = 0`, and over 𝔽_2 `a_2 = 1`: `2 · 1 = 1 + 1`.
- `γ_0(1, q) = 0` and `γ_0(0, q) = 1`. Over 𝔽_2, `γ_0(2, 2) = 4`: the identity (trace `1 + 1 = 0`)
  and the three involutions of `GL_2(𝔽_2) ≅ S_3`, against `(6 + 2)/2 = 4`; of them 2 lie in B
  (`2^1 · a_2 = 2`) and 2 in the cell of 4 elements.
- Over 𝔽_3 with n = 3: `|GL_3(𝔽_3)| = 11232`, `|B| = 216` with `3³ · a_3 = 27 · 2 = 54` elements
  of trace 0, and `3 γ_0 = 11232 − 2 · 27 = 11178`; on B the trace is not equidistributed
  (`54 ≠ 216/3`), so the exclusion of `w = 1` is needed.

## Layer 2: Orbit types and conjugacy classes

### 2.1 The orbit type of an endomorphism

Let g be an endomorphism of V over any field K, and `f ∈ I(K)` of degree d. Write `k_i` for
`dim ker f(g)ⁱ`. Define the orbit type `Φ_g(f)` as the partition whose conjugate has parts
`λ′_i = (k_i − k_(i−1))/d`, and prove that this is well defined: d divides each `k_i − k_(i−1)`,
the differences are non-increasing, and they vanish for `i > dim V`. Prove the characterization
`k_i = d Σ_j min(λ_j, i)` for all i, which determines `Φ_g(f)`.

Prove the decomposition: the `K[X]`-module `Module.AEval' g` is isomorphic to
`⊕_f ⊕_i K[X]/(f^(λ_i(f)))` with `λ(f) = Φ_g(f)`, only finitely many summands nonzero; and
conversely, if `Module.AEval' g` is isomorphic to `⊕_(j ∈ J) K[X]/(p_j^(e_j))` for a finite J,
monic irreducible `p_j` and `e_j ≥ 1`, then the parts of `Φ_g(f)` are the `e_j` with `p_j = f`,
with multiplicity. The existence half is Mathlib's `Module.equiv_directSum_of_isTorsion`; the
converse needs only `dim ker f(g)ⁱ` on each summand.

Prove the standard consequences: `Φ_g` has finite support, the irreducible factors of the
characteristic polynomial; `charpoly g = ∏_f f^(|Φ_g(f)|)`; the minimal polynomial is
`∏_f f^(λ_1(f))`; g is invertible exactly when `Φ_g(X) = ∅`; g is nilpotent exactly when `Φ_g` is
supported at X; g is the scalar `a · 1` exactly when `Φ_g(X − a) = 1^(dim V)` and `Φ_g(f) = ∅` for
`f ≠ X − a`; g is semisimple (`Module.End.IsSemisimple`) exactly when every part is 1; V is
spanned by eigenvectors of g exactly when `Φ_g` is supported on polynomials of degree 1 with all
parts 1. Prove invariance, `Φ_(e g e⁻¹) = Φ_g` for every linear isomorphism e, and additivity, the
orbit type of `g ⊕ g′` (`LinearMap.prodMap`) having at each f the union of the parts of `Φ_g(f)`
and `Φ_(g′)(f)`.

*Source:* EC1 §1.10, pp. 90–91, (1.101); J. Fulman, *Random matrix theory over finite fields*,
§2.1; I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter IV, §2;
Axiom `FiniteFieldMatrix/OrbitType.lean`.

*Needs:* Mathlib `Module.AEval'`, `Module.equiv_directSum_of_isTorsion`, `LinearMap.charpoly`,
`minpoly`, `Module.End.IsSemisimple`, `Module.End.eigenspace`, `Nat.Partition`,
`Nat.Partition.conjugate`; Tau Ceti `TauCeti.SimilarityClass.charpoly_ofEnd`.

*Suggested form:* `orbitType` (a definition through the kernel dimensions),
`finrank_ker_pow_aeval`, `charpoly_eq_finprod_orbitType`, `isUnit_iff_orbitType_X`.

**Checks.**

- The zero endomorphism of `K²` has `Φ(X) = (1, 1)`; the nilpotent Jordan block of size 2 has
  `Φ(X) = (2)`; both have characteristic polynomial X², so the characteristic polynomial does not
  determine the orbit type.
- Over ℝ, rotation by a quarter turn has `Φ(X² + 1) = (1)`, a single part although the space has
  dimension 2: the parts count summands, and the size `|Φ(f)|` is weighted by `deg f = 2`.
- The identity of `Kⁿ` has `Φ(X − 1) = 1ⁿ` and `Φ(f) = ∅` for every other f.

### 2.2 Classification of similarity classes

Prove that endomorphisms g of V and g′ of V′ have the same orbit type exactly when
`TauCeti.SimilarityClass.ofEnd g = TauCeti.SimilarityClass.ofEnd g′`, that is, exactly when some
linear isomorphism intertwines them, exactly when `Module.AEval' g ≅ Module.AEval' g′`. Prove that
every Φ from `I(K)` to partitions with finite support and `Σ_f |Φ(f)| deg f = n` is the orbit type
of an n × n matrix, a block diagonal matrix of companion blocks. Deduce the bijection between the
similarity classes of size n and these functions, and in matrix form between
`ConjClasses (Matrix (Fin n) (Fin n) K)` and these functions. The companion block of a monic
polynomial p is the matrix of multiplication by the root in the power basis of `AdjoinRoot p`, the
convention of ClassicalArithmeticCompletion §3.56; the block for the summand `K[X]/(fᵉ)` is that
of `fᵉ`. Two invertible matrices are conjugate in the monoid of matrices exactly when they are
conjugate in `GL_n(K)` (Tau Ceti `TauCeti.SimilarityClass.isConj_of_ofEnd_toLin'_eq`); the
parametrization and the count of the conjugacy classes of `GL_n(𝔽_q)` are DeligneLusztigTheory
§2.1.

*Source:* EC1 §1.10, pp. 90–91; Fulman, §2.1; Green, §1; Axiom
`FiniteFieldMatrix/OrbitType.lean`.

*Needs:* §2.1; Tau Ceti `TauCeti.SimilarityClass.ofEnd`, `TauCeti.SimilarityClass.ofEnd_eq_iff`,
`TauCeti.SimilarityClass.ofEnd_toLin'`, `TauCeti.SimilarityClass.isConj_of_ofEnd_toLin'_eq`,
`Module.AEval'.nonempty_linearEquiv_iff`, `Module.AEval'.orbitRel_iff_nonempty_linearEquiv`;
Mathlib `ConjClasses`, `Matrix.toLin'`, `AdjoinRoot.powerBasis`, `Algebra.leftMulMatrix`.

*Suggested form:* `orbitType_eq_orbitType_iff`, `exists_orbitType_eq`.

**Checks.**

- `diag(1, 1)` and `[[1, 1], [0, 1]]` have orbit types `(X − 1) ↦ (1, 1)` and `(X − 1) ↦ (2)`: not
  similar, with equal characteristic polynomials.
- A function Φ with `Φ(X² + 1) = (1)` over ℝ and n = 1 violates `Σ |Φ(f)| deg f = n`: no 1 × 1
  matrix has it.

### 2.3 Counting conjugacy classes over a finite field

Over F, prove that unique factorization is a bijection between the multisets of monic irreducible
polynomials of total degree k and the monic polynomials of degree k, which number `q^k` (Tau Ceti
`TauCeti.Polynomial.card_monicsOfDegree`), and that the functions Φ of §2.2 with
`Σ |Φ(f)| deg f = n` number `Σ_(λ ⊢ n) q^(ℓ(λ))`: Φ is determined by the monic polynomials
`g_i = ∏_f f^(m_i(Φ(f)))`, subject only to `Σ_i i deg g_i = n`. Deduce:
`ω(n, q) = |ConjClasses (Matrix (Fin n) (Fin n) F)| = Σ_(j) p_j(n) q^j`, `p_j(n)` the number of
partitions of n into j parts, and `Σ_n ω(n, q) xⁿ = ∏_(j ≥ 1) (1 − q xʲ)⁻¹`, stated in ℤ⟦x⟧ as
`(Σ_n ω(n, q) xⁿ) ∏_(j ≥ 1) (1 − q xʲ) = 1`.

Prove `β*(1, q) = q − 1` and `β*(n, q) = β(n, q)` for `n ≥ 2`, so that
`n β*(n, q) = Σ_(d ∣ n) μ(n/d) q^d` for `n ≥ 2`, from Tau Ceti's
`n β*(n, q) = Σ_(d ∣ n) μ(n/d) (q^d − 1)` and `Σ_(d ∣ n) μ(n/d) = 0` for `n ≥ 2`.

*Source:* EC1 Prop 1.10.2, (1.103), (1.112) (pp. 91, 99); Morrison, §1.16 and Theorem 2.10;
Axiom `FiniteFieldMatrix/OrbitTypeCount.lean`.

*Needs:* §2.2; Tau Ceti `TauCeti.Polynomial.card_monicsOfDegree`,
`Polynomial.monicIrreduciblesOfDegree`, `Polynomial.sum_divisors_mul_ncard_monicIrreduciblesOfDegree`,
`Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`,
`Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree_sdiff_singleton_X`,
`Polynomial.monicIrreduciblesOfDegree_sdiff_singleton_X`; Mathlib
`UniqueFactorizationMonoid.normalizedFactors`, `Nat.Partition.genFun`,
`Nat.Partition.hasProd_genFun`, `PowerSeries.WithPiTopology`.

*Suggested form:* `natCard_conjClasses_matrix`, `natCard_conjClasses_matrix_genFun`.

**Checks.**

- `ω(1, q) = q` and `ω(2, q) = q² + q`. Over 𝔽_2 the six classes of 2 × 2 matrices are those of 0,
  1, the two nonzero nilpotent-plus-scalar types `X ↦ (2)` and `X + 1 ↦ (2)`, `diag(0, 1)` and the
  companion matrix of `X² + X + 1`.
- The count differs from that of `GL_2(𝔽_2)`, which has 3 classes; the invertible classes are the
  types with `Φ(X) = ∅`.

## Layer 3: Centralizers and the cycle index

### 3.1 Automorphisms of finite torsion modules over a principal ideal domain

Let R be a principal ideal domain, f an irreducible element with `R/(f)` finite of cardinality Q,
and `e : ι → ℕ` a family of exponents over a finite type. Put `M_e = ⊕_i R/(f^(e_i))`,
`m_k = #{i : e_i = k}` and `h_k = Σ_i min(e_i, k)`. Prove `|R/(fᵉ)| = Q^e` and that the elements
of `M_e` killed by `f^r` number `Q^(h_r)`.

Prove the injective-map count: for a finite R-module W with `T_r = |W[f^r]|` and all `e_i ≥ 1`,
the injective R-linear maps `M_e → W` number
`∏_(k ≥ 1) ∏_(j=0)^(m_k − 1) (T_k − Q^(#{i : e_i > k} + j) T_(k−1))`. The route places the
summands in order of decreasing exponent. A linear map is injective exactly when it is injective on
the socle `M_e[f]`. When the summands of exponent greater than k and j of those of exponent k are
placed, the socle images already chosen span a subspace of dimension `#{i : e_i > k} + j` of the
`R/(f)`-space `f^(k−1) W[f^k]`, which lies in `W[f]`; the next generator, of exponent k, goes to
an element of `W[f^k]` whose image under `f^(k−1)` avoids that subspace, and these number
`T_k − Q^(#{i : e_i > k} + j) T_(k−1)` independently of the earlier choices. In increasing order
the number of choices at a step depends on the earlier ones.

Taking `W = M_e`, prove

`|Aut_R(M_e)| = ∏_(k ≥ 1) ∏_(j=1)^(m_k) (Q^(h_k) − Q^(h_k − j)) = Q^(Σ_k (λ′_k)²) ∏_k ∏_(s=1)^(m_k) (1 − Q^(−s))`,

λ the partition formed by the nonzero `e_i`, the second form in ℚ. For `R = ℤ` and `f = p` these are
the automorphism count of ArithmeticStatisticsPartIV §3.3, whose exact surjection count is proved
there by the same largest-exponent-first choice of images, and the injective-map count with
`W = A_λ` a finite abelian p-group is the one in the route of HallAlgebraOfFiniteAbelianPGroups
§2.1; this section states both counts for every principal ideal domain with finite residue field.
The f-primary torsion modules are modules over the localization `R_(f)`, a discrete valuation ring
with the same residue field, which is the setting of Macdonald's treatment.

*Source:* EC1 Thm 1.10.7 and its proof (pp. 95–97); Macdonald, Chapter II, §1, (1.6);
C. Hillar, D. Rhea, *Automorphisms of finite abelian groups*, Theorem 4.1
(the case R = ℤ); Axiom `FiniteFieldMatrix/InjectiveLinearMapCount.lean`,
`CentralizerCount.lean`.

*Needs:* Mathlib `IsPrincipalIdealRing`, `Irreducible`, `Submodule.torsionBy`, `Ideal.Quotient`,
`LinearEquiv`, `Nat.card`.

*Suggested form:* `natCard_linearEquiv_pi_quotient`.

**Checks.**

- `|Aut(R/(fᵏ))| = Q^k − Q^(k−1)` for `k ≥ 1`, and `|Aut((R/(f))^m)| = |GL_m(𝔽_Q)|`.
- `R = ℤ, f = 2, e = (2, 1)`: `λ′ = (2, 1)`, `h_1 = 2`, `h_2 = 3`, and
  `(2² − 2)(2³ − 2²) = 8 = |Aut(ℤ/4 × ℤ/2)|`, and the second form gives
  `2^(2² + 1²) (1 − 2⁻¹)(1 − 2⁻¹) = 8` (`m_1 = m_2 = 1`).
- `e = (1, 2)` into `W = ℤ/2 × ℤ/4` (`T_1 = 4`, `T_2 = 8`): `(4 − 2 · 1)(8 − 1 · 4) = 8` injective
  maps. Placing the summand `ℤ/2` first leaves 3 choices for its image, after which the generator
  of `ℤ/4` has 0 choices if that image is `(0, 2)` and 4 otherwise: the total is 8, but not a
  product of the stated factors.
- `e = (1, 2)` into `W = ℤ/4 × ℤ/4` (`T_1 = 4`, `T_2 = 16`): `(4 − 2 · 1)(16 − 1 · 4) = 24`, the
  number of injective homomorphisms `ℤ/2 × ℤ/4 → ℤ/4 × ℤ/4`.
- Zero exponents add trivial summands and do not change the count.

### 3.2 Successive Durfee squares and Hall's identity in general

Prove the identity of successive Durfee squares in ℤ[u]: for `n ≥ 0` and every partition λ of n,
`∏_i (u; u)_(m_i(λ))` divides `(u; u)_n`, and

`Σ_(λ ⊢ n) u^(Σ_j (λ′_j)²) (u; u)_n / ∏_i (u; u)_(m_i(λ)) = uⁿ`.

The quotient is `∏_(i = ℓ(λ)+1)^n (1 − uⁱ)` times a product of Gaussian binomial coefficients in u,
from `TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`. Deduce the identity in every
commutative ring, the form `Σ_(λ ⊢ n) u^(Σ_j (λ′_j)²) / ∏_i (u; u)_(m_i(λ)) = uⁿ / (u; u)_n` in a
field when `uⁱ ≠ 1` for `1 ≤ i ≤ n` (EC1 (1.111)), and the same form in `ℤ⟦u⟧`, where every
`(u; u)_m` is a unit.

The route specializes ArithmeticStatisticsPartIV §3.3: at `u = 1/p` for a prime p, Hall's
partition identity there gives `Σ_(λ ⊢ n) 1/|Aut A_λ| = f_n(1/p)`, the left side is the left side
above by the automorphism count, and `f_n(u)`, the generating function of the partitions with
largest part exactly n, is `uⁿ / (u; u)_n`, the partitions of `N − n` into parts at most n
(Mathlib `Nat.Partition.hasProd_powerSeriesMk_card_restricted`). The polynomial
`Σ_λ u^(Σ_j (λ′_j)²) (u; u)_n / ∏_i (u; u)_(m_i(λ)) − uⁿ` therefore vanishes at infinitely many
rational points and is zero.

The decomposition of a partition with largest part n into successive Durfee squares, which proves
the identity at `u = 1/p` in ArithmeticStatisticsPartIV §3.3, also proves the formal form in
`ℤ⟦u⟧` directly; either route discharges the target.

Prove Hall's identity over a principal ideal domain: with R, f, Q as in §3.1, the modules
`⊕_i R/(f^(λ_i))` with `λ ⊢ n` have total mass

`Σ_(λ ⊢ n) 1 / |Aut_R(⊕_i R/(f^(λ_i)))| = Q^(n choose 2) / ∏_(i=1)^n (Q^i − 1)`,

from §3.1 and the identity above at `u = Q⁻¹`. For `R = ℤ`, `f = p` this is the identity of
ArithmeticStatisticsPartIV §3.3; here the residue field may have any prime-power cardinality.

Prove Euler's product: for a complete normed field 𝕜 and `‖u‖ < 1`, in `𝕜⟦x⟧` with the
coefficientwise topology, `∏_(r ≥ 1) (1 − uʳ x)⁻¹ = U_u(u x) = Σ_k uᵏ xᵏ / (u; u)_k`, the product
converging; at each coefficient this is Tau Ceti's `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`
expanded in x.

*Source:* EC1 (1.111) and the proof of Lemma 1.10.9 (pp. 97–98), and Prop 1.8.6(a) (p. 72);
P. Hall, *A partition formula connected with Abelian groups*; Macdonald, Chapter III, §3,
Example 1; Axiom `FiniteFieldMatrix/CentralizerCount.lean`.

*Needs:* §3.1; ArithmeticStatisticsPartIV §3.3; Tau Ceti `TauCeti.qPochhammer`,
`TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`, `TauCeti.qPochhammerInvSeries`,
`TauCeti.one_sub_X_mul_qPochhammerInvSeries`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`;
Mathlib `Nat.Partition`, `Nat.Partition.hasProd_powerSeriesMk_card_restricted`,
`Polynomial.eq_zero_of_infinite_isRoot`, `PowerSeries.rescale`, `PowerSeries.WithPiTopology`.

*Suggested form:* `sum_partition_pow_sum_sq_conjPart`, `sum_partition_pow_sum_sq_conjPart_powerSeries`,
`sum_inv_natCard_linearEquiv`, `hasProd_inv_one_sub_pow_mul_X`.

**Checks.**

- `n = 2`: `u² (1 − u²) + u⁴ = u²`, the terms of `(2)` (with `λ′ = (1, 1)`, quotient
  `(1 − u)(1 − u²)/(1 − u) = 1 − u²`) and `(1, 1)` (with `λ′ = (2)`, quotient 1). The cleared form
  holds in ℤ[u] for all `n ≤ 8` by direct expansion.
- Hall at `n = 2`: `1/(Q² − Q) + 1/((Q² − 1)(Q² − Q)) = Q/((Q − 1)(Q² − 1))`; at `Q = 2` this is
  `1/2 + 1/6 = 2/3`, the masses of `ℤ/4` and `(ℤ/2)²`, and at `Q = 4` (`R = 𝔽_2[X]`,
  `f = X² + X + 1`), `1/12 + 1/180 = 4/45`, a residue field that is not of prime order.
- At `u = 1` the cleared form reads `Σ_λ 0 + [λ = (1ⁿ)] · 1 = 1`, true, while `(u; u)_1 = 0`: the
  field form is not claimed at roots of unity.

### 3.3 Centralizers of endomorphisms

Over F, for `f ∈ I(F)` of degree d and a partition λ, define `c_f(λ)` as the number of
automorphisms of the `F[X]`-module `⊕_i F[X]/(f^(λ_i))`. Prove
`c_f(λ) = ∏_(i ≥ 1) ∏_(j=1)^(m_i) (q^(h_i d) − q^((h_i − j) d))` (EC1 Thm 1.10.7), the case
`R = F[X]`, `Q = q^d` of §3.1. Prove that the centralizer of g in `GL(V)` has
`∏_f c_f(Φ_g(f))` elements, from `Module.AEval'.stabilizerMulEquiv`, the decomposition of §2.1
and the vanishing of homomorphisms between primary components for distinct f. Prove that the
class of g has `|GL(V)| / ∏_f c_f(Φ_g(f))` elements (EC1 (1.107)), by the orbit–stabilizer
theorem. Prove `c_(X − a)(1ᵏ) = |GL_k(𝔽_q)|` (EC1 Lemma 1.10.5), and more generally
`c_f(1ᵏ) = |GL_k(𝔽_(q^d))|`.

*Source:* EC1 Thm 1.10.7, Lemma 1.10.5, (1.107) (pp. 94–95); Fulman, §2.1 (the centralizer order
in the form `q^(d Σ_i (λ′_i)²) ∏_i ∏_(s=1)^(m_i) (1 − q^(−ds))`); Macdonald, Chapter IV, §2;
Axiom `FiniteFieldMatrix/CentralizerCount.lean`.

*Needs:* §§2.1–2.2, 3.1; Tau Ceti `Module.AEval'.stabilizerMulEquiv`, `TauCeti.natCard_GL`;
Mathlib `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `ConjAct`.

*Suggested form:* `centralizerCount`, `centralizerCount_eq_prod`, `natCard_stabilizer_conjAct`,
`natCard_orbit_conjAct_mul`, `centralizerCount_X_sub_C_ones`.

**Checks.**

- `c_X((1)) = q − 1`, `c_f((2)) = q^(2d) − q^d`, `c_f((1, 1)) = (q^(2d) − 1)(q^(2d) − q^d)`.
- A scalar matrix `a · 1` has orbit type `(X − a) ↦ 1ⁿ`, its centralizer is all of `GL_n(𝔽_q)`
  and its class has one element: `c_(X − a)(1ⁿ) = |GL_n(𝔽_q)|`, which is Lemma 1.10.5.
- Over 𝔽_2 the class of `diag(0, 1)` has `6 / (1 · 1) = 6` elements, the class of the companion
  matrix of `X² + X + 1` has `6 / (2² − 1) = 2`, and the class of a nonzero nilpotent has
  `6 / (2² − 2) = 3`.

### 3.4 The cycle index of the matrix algebra

Let A be a commutative ℚ-algebra and t a family of weights `t_(f,λ) ∈ A` for `f ∈ I(F)` and λ a
partition, with `t_(f,∅) = 1`. For g an endomorphism of V put `t^(Φ_g) = ∏_f t_(f, Φ_g(f))`, a
finite product, and define the cycle index `Z(V; t) = |GL(V)|⁻¹ Σ_(g ∈ End V) t^(Φ_g)`; it depends
only on `dim V`, and `Z_n(t)` is its value for `V = Fⁿ`, the sum over matrices. Prove the class
form `Z_n(t) = Σ_Φ t^Φ / ∏_f c_f(Φ(f))` over the functions Φ of §2.2 with `Σ |Φ(f)| deg f = n`.
Prove the cycle index theorem: in `A⟦x⟧`, for every topology on A,

`Σ_n Z_n(t) xⁿ = ∏_(f ∈ I(F)) Σ_λ t_(f,λ) x^(|λ| deg f) / c_f(λ)`,

the product converging. Define the universal cycle index as the case of the polynomial ring over
ℚ in variables `t_(f,λ)`, λ nonempty, and deduce the identity of polynomials.

*Source:* EC1 Thm 1.10.4 (p. 93); J. P. S. Kung, *The cycle structure of a linear transformation
over a finite field*; R. Stong, *Some asymptotic results on finite vector spaces*; Fulman, §2.1;
Morrison, §2.1; Axiom `FiniteFieldMatrix/CycleIndicator.lean`.

*Needs:* §§2.1, 2.3, 3.3; Mathlib `PowerSeries.WithPiTopology`, `HasProd`, `finprod`,
`MvPolynomial`.

*Suggested form:* `cycleMonomial`, `cycleIndex`, `hasProd_cycleIndex`.

**Checks.**

- `Z_1(t) = Σ_(a ∈ F) t_(X−a,(1)) / (q − 1)`, the coefficient of x on both sides.
- Scalar matrices: for a fixed a, the weights `t_(X−a, 1ᵏ) = 1` and every other nonempty weight 0
  select the scalar matrices `a · 1`, one in each dimension, so `Z_n = 1/|GL_n(𝔽_q)|`, and the
  product reduces to the factor of `X − a`, `Σ_k xᵏ / c_(X−a)(1ᵏ)`: the centralizer of a scalar
  matrix is the full general linear group.
- Nilpotent matrices: the weights `t_(X,λ) = 1` and `t_(f,λ) = 0` for `f ≠ X`, λ nonempty, select
  the nilpotent matrices, and the product reduces to the single primary factor of X:
  `Σ_n q^(n(n−1)) xⁿ / |GL_n(𝔽_q)| = Σ_λ x^(|λ|) / c_X(λ)`, which at xⁿ is
  `q^(n choose 2) / ∏_(i=1)^n (qⁱ − 1)` on both sides (Fine–Herstein and §3.2).
- With every weight 1, `Z_n = q^(n²) / |GL_n(𝔽_q)|`, so
  `Σ_n q^(n²) xⁿ / |GL_n(𝔽_q)| = ∏_f Σ_λ x^(|λ| deg f) / c_f(λ)`; over 𝔽_2 the coefficient of x² is
  `16/6`, matching the class sizes `1 + 1 + 3 + 3 + 6 + 2 = 16` of §2.3.

### 3.5 Diagonalizable matrices

Over F, let `d_n` be the number of n × n matrices M such that `Fⁿ` is spanned by eigenvectors of
`Matrix.toLin' M`. Prove `Σ_n d_n xⁿ / |GL_n(𝔽_q)| = (Σ_k xᵏ / |GL_k(𝔽_q)|)^q` in ℚ⟦x⟧ (EC1
Cor 1.10.6), from the specialization of §3.4 with `t_(X−a, 1ᵏ) = 1` and all other nonempty
weights 0, together with `c_(X−a)(1ᵏ) = |GL_k(𝔽_q)|` of §3.3.

*Source:* EC1 Cor 1.10.6 (p. 94); Morrison, §1.9 and Theorem 2.3; Axiom
`FiniteFieldMatrix/Diagonalizable.lean`.

*Needs:* §§2.1, 3.3–3.4; Mathlib `Module.End.eigenspace`.

*Suggested form:* `diagonalizable_genFun`.

**Checks.**

- Over 𝔽_2, `d_2 = 8`: 0, 1 and the 6 conjugates of `diag(0, 1)`; and
  `6 · [x²] (1 + x + x²/6)² = 6 · (1 + 2/6) = 8`.
- Matrices with a single eigenvalue need not be diagonalizable: `[[1, 1], [0, 1]]` is not counted.

### 3.6 Specializations: sums over partitions, invertible and nilpotent matrices, and the product for 1/(1 − x)

Over F, with `f ∈ I(F)` of degree d and `u = q^(−d)`, prove
`Σ_(λ ⊢ k) 1 / c_f(λ) = q^(d (k choose 2)) / ∏_(i=1)^k (q^(di) − 1)` (EC1 Lemma 1.10.9), the case
`R = F[X]` of Hall's identity of §3.2; in ℚ⟦x⟧, `Σ_λ x^(|λ|) / c_f(λ) = U_u(u x)`; and the
product form `Σ_λ x^(|λ|) / c_f(λ) = ∏_(r ≥ 1) (1 − x q^(−rd))⁻¹` in `ℝ⟦x⟧`, from Euler's product.
At `f = X` the coefficientwise identity is, in mass form, Tau Ceti's
`TauCeti.nilpotentMass_eq_qPochhammer` (the mass `q⁻ᵏ / (q⁻¹; q⁻¹)_k` of the nilpotent classes),
through §3.3.

For weights `t_f` in a commutative ℚ-algebra A, let `Ẑ_n(t)` be `Z_n` at `t_(f,λ) = t_f^(|λ|)`.
Prove in its formal form `Σ_n Ẑ_n xⁿ = ∏_f U_(u_f)(u_f t_f x^(deg f))` in `A⟦x⟧` with
`u_f = q^(−deg f)` (EC1 Cor 1.10.10), and the product form
`∏_f ∏_(r ≥ 1) (1 − t_f x^(deg f) q^(−r deg f))⁻¹` in `ℝ⟦x⟧` for real weights.

Prove the product formula for `1/(1 − x)` in the corrected form (EC1 Cor 1.10.11(a)): in ℚ⟦x⟧,
`(1 − x)⁻¹ = ∏_(n ≥ 1) U_(u_n)(u_n xⁿ)^(β*(n, q))` with `u_n = q^(−n)`, and in `ℝ⟦x⟧`,
`(1 − x)⁻¹ = ∏_(n ≥ 1) ∏_(r ≥ 1) (1 − q^(−rn) xⁿ)^(−β*(n, q))`, each product converging. The proof
specializes the previous paragraph to `t_X = 0` and `t_f = 1` otherwise, for which `Ẑ_n` is
`|GL_n(𝔽_q)|⁻¹` times the number of invertible matrices, that is 1: excluding the factor of X
leaves the invertible matrices.

The number `q^(n(n−1))` of nilpotent n × n matrices (EC1 Cor 1.10.11(b)) is Tau Ceti's
`TauCeti.natCard_isNilpotent_end`; its derivation here, at `t_X = 1` and `t_f = 0` otherwise, is
a Check.

*Source:* EC1 Lemma 1.10.9, Cors 1.10.10, 1.10.11 (pp. 97–100); Fulman, §2.1; Morrison, §1.12;
N. J. Fine, I. N. Herstein, *The probability that a matrix be nilpotent*; Axiom
`FiniteFieldMatrix/CentralizerCount.lean`.

*Needs:* §§2.3, 3.2–3.4; Tau Ceti `TauCeti.qPochhammerInvSeries`,
`TauCeti.nilpotentMass_eq_qPochhammer`, `Polynomial.monicIrreduciblesOfDegree`.

*Suggested form:* `sum_inv_centralizerCount`, `hasProd_inv_one_sub_X`.

**Checks.**

- Coefficient of x in the product formula for `1/(1 − x)`: `(q − 1) · q⁻¹/(1 − q⁻¹) = 1`. The
  printed exponent `q^(rn)` would give `(q − 1) Σ_(r ≥ 1) q^r`, which diverges.
- `t_X = 1`, `t_f = 0` for `f ≠ X`: `Ẑ_n = U_(1/q)(x/q)` at xⁿ, `q^(n choose 2) / ∏_(i=1)^n (qⁱ − 1)`,
  and multiplying by `|GL_n(𝔽_q)|` gives `q^(n(n−1))` nilpotent matrices, 4 for `n = q = 2`, in
  agreement with `TauCeti.natCard_isNilpotent_end`.
- At `d = 1`, `k = 2`, `q = 2`: `1/c_X((2)) + 1/c_X((1, 1)) = 1/2 + 1/6 = 2/3 = 2/((2 − 1)(4 − 1))`.

## Worked examples

- **The 16 matrices of `Mat_2(𝔽_2)`.** Six classes (§2.3): 0 and 1 (one element each), the types
  `X ↦ (2)` and `X + 1 ↦ (2)` (three each, centralizer order 2), `diag(0, 1)` (six, centralizer
  order 1) and the companion matrix of `X² + X + 1` (two, centralizer order 3) (§3.3). The
  invertible ones number `1 + 3 + 2 = 6`, the nilpotent ones `1 + 3 = 4 = 2^(2·1)`, the
  diagonalizable ones `1 + 1 + 6 = 8` (§3.5), and the invertible ones of trace zero `1 + 3 = 4`
  (§1.5).
- **Flags of `𝔽_2³`.** 21 complete flags (§1.2), in Schubert cells of sizes `2^(ℓ(w))`:
  `1 + 2 + 2 + 4 + 4 + 8 = 21` (§1.4); each has 8 adapted bases, and `21 · 8 = 168 = |GL_3(𝔽_2)|`.

## Downstream consumers

- LabelledPosetsAndRankSelection uses the counts of partial and complete flags of §1.2 for the flag
  vectors of the subspace lattice.
- IncidenceAlgebrasAndBinomialPosets uses the interval isomorphism of §1.1 and the count `[n]_q!` of
  §1.2 for the binomial poset of subspaces.

## Scope and ownership

This roadmap owns, over a finite field: the counts of subspaces in intervals, complements,
injective linear maps, partial and complete flags and bases adapted to a flag; over every field:
the action of the general linear group on flags, the uniqueness half of the Bruhat decomposition
with relative positions and Schubert cells; over a finite field: the double coset sizes and the
invertible matrices of trace zero (Layer 1). It owns the orbit type of an endomorphism over any
field, its decomposition, the classification of similarity classes by orbit types and the
existence of every type, and the count of conjugacy classes of `Mat_n(𝔽_q)` with its generating
function (Layer 2). It owns, for finite torsion modules over a principal ideal domain with finite
residue field, the injective-map and automorphism counts and Hall's identity; the identity of
successive Durfee squares as a polynomial identity and in every commutative ring; Euler's product
in a complete normed field; centralizers and class sizes of matrices over 𝔽_q; the cycle index of
`Mat_n(𝔽_q)` and its specializations (Layer 3).

Left to named owners: Gaussian binomial coefficients and the count of subspaces of a given
dimension belong to ArithmeticStatisticsPartIV §3.2, implemented in Tau Ceti. The q-multinomial
coefficients belong to WordAndPermutationStatistics §1.3. The order of `GL_n(𝔽_q)`, the index of
B, the existence half of the Bruhat decomposition, the Bruhat cells with their point counts, the
Tits system of `GL_(n+1)(k)` for `kˣ` nontrivial, the similarity classes of endomorphisms, the
counts of monic irreducible polynomials, the Fine–Herstein count of nilpotent matrices and their
mass are Tau Ceti library material (the nilpotent count is also stated by
CountingBundlesAndHallAlgebrasOfCurves §1.4). The conjugacy classes of `GL_n(𝔽_q)`, their number
and generating function and the semisimple classes belong to DeligneLusztigTheory §2.1. The
automorphism count of finite abelian p-groups, the exact surjection count and Hall's identity at
`q = 1/p` with its proof by successive Durfee squares belong to ArithmeticStatisticsPartIV §3.3;
§3.2 here uses that identity and extends it to every value of the variable and every residue field.
The number of subgroups of a given type of a finite abelian p-group, with the count of embeddings
between such groups in its route, belongs to HallAlgebraOfFiniteAbelianPGroups §2.1; the
injective-map count of §3.1 is its form over any principal ideal domain with finite residue field.
The invariant factors, the rational canonical form and the classification of similarity by
invariant factors belong to ClassicalArithmeticCompletion §§3.49, 3.56 and 3.59; the orbit type
here is the elementary-divisor form. The q-series E_q and U_q belong to HabiroCyclotomicCompletions
§1.1, implemented in Tau Ceti. The grading of the subspace lattice and its rank-generating function
belong to GradedPosetsAndGeometricLattices §1.4, its Möbius function `(−1)ⁿ q^(n choose 2)` to
MobiusFunctionsOfLattices §3.1, its flag h-vector and rank selection to
LabelledPosetsAndRankSelection, and the binomial poset of subspaces to
IncidenceAlgebrasAndBinomialPosets.

Outside this roadmap: Green's character theory of `GL_n(𝔽_q)` and the Hall algebra; asymptotic
probabilities of random matrices over finite fields; Jordan types and counts of matrices over
finite rings other than fields.

## Exact supplier contracts

### From Mathlib

- **Linear algebra.** `Module.End`, `Module.AEval'`, `Module.equiv_directSum_of_isTorsion`,
  `LinearMap.charpoly`, `minpoly`, `Module.End.IsSemisimple`, `Module.End.eigenspace`,
  `LinearMap.trace`, `LinearMap.prodMap`, `LinearMap.graph`, `IsCompl`, `Submodule.torsionBy`.
- **Matrices and groups.** `Matrix.GeneralLinearGroup`, `Matrix.GeneralLinearGroup.toLin`,
  `Matrix.toLin'`, `Matrix.trace`, `Matrix.card_GL_field`, `card_linearIndependent`,
  `ConjClasses`, `ConjAct`, `MulAction.orbit`, `MulAction.stabilizer`,
  `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `MulAction.index_stabilizer`,
  `DoubleCoset.doubleCoset`, `Equiv.Perm`.
- **Flags.** `Flag`, `Module.Basis.flag`, `Module.Basis.toFlag`, `Pi.basisFun`.
- **Polynomials and partitions.** `Polynomial.Monic`, `Irreducible`, `AdjoinRoot.powerBasis`,
  `Algebra.leftMulMatrix`, `Polynomial.eq_zero_of_infinite_isRoot`,
  `UniqueFactorizationMonoid.normalizedFactors`, `IsPrincipalIdealRing`, `Nat.Partition`,
  `Nat.Partition.conjugate`, `Nat.Partition.indiscrete`, `Nat.Partition.genFun`,
  `Nat.Partition.hasProd_genFun`, `Nat.Partition.hasProd_powerSeriesMk_card_restricted`.
- **Power series.** `PowerSeries`, `PowerSeries.rescale`, `PowerSeries.WithPiTopology`, `HasProd`,
  `Multipliable`, `MvPolynomial`.

### From Tau Ceti

- **q-analogues** (`RingTheory/Polynomial/GaussianBinomial/Basic.lean`,
  `Algebra/Ring/QPochhammer/Basic.lean`, `RingTheory/QCalculus/Series.lean`,
  `Analysis/SpecialFunctions/QPochhammer.lean`): `TauCeti.gaussianBinomial`,
  `TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`, `TauCeti.qFactorial`,
  `TauCeti.qPochhammer`, `TauCeti.qPochhammerInvSeries`,
  `TauCeti.one_sub_X_mul_qPochhammerInvSeries`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`.
- **Subspaces** (`LinearAlgebra/Submodule/CardFinrank.lean`,
  `Algebra/Module/Submodule/Quotient/Basic.lean`): `TauCeti.card_submodule_finrank_eq_gaussianBinomial`,
  `Submodule.iccOrderIsoQuotientOfMapEq`.
- **The general linear group** (`LinearAlgebra/Matrix/GeneralLinearGroup/`): `TauCeti.natCard_GL`,
  `TauCeti.upperTriangularGroup`, `TauCeti.blockTriangularGroup`,
  `TauCeti.index_upperTriangularGroup_eq_qFactorial`,
  `TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup`,
  `TauCeti.natCard_upperUnitriangularGroup` (`UpperUnitriangular/Card.lean`), `TauCeti.permutationGL`,
  `TauCeti.exists_mem_doubleCoset_permutationGL` (`Diagonal/Bruhat.lean`),
  `TauCeti.mem_doubleCoset_permutationGL_iff`, `TauCeti.eq_and_eq_of_mul_permutationGL_mul_eq`,
  `TauCeti.bruhatCell`, `TauCeti.iUnion_bruhatCell`, `TauCeti.natCard_bruhatCell_eq_pow_length`,
  `TauCeti.unitriangularInversionGroup`, `TauCeti.unitriangularInversionGroupEquivBruhatCell`
  (`UpperUnitriangular/BruhatCell.lean`), `TauCeti.glTitsSystem` (`Diagonal/TitsSystem.lean`).
- **Tits systems** (`GroupTheory/TitsSystem/Bruhat/Uniqueness.lean`):
  `TauCeti.TitsSystem.existsUnique_mem_bruhatCell`.
- **Permutations** (`GroupTheory/Perm/Coxeter.lean`, `Poincare.lean`): `TauCeti.permCoxeterSystem`,
  `TauCeti.permCoxeterSystem_length_eq_card_inversion`, `TauCeti.sum_pow_permCoxeterSystem_length`.
- **Similarity** (`LinearAlgebra/Matrix/SimilarityClass.lean`, `Algebra/Polynomial/Module/AEval.lean`):
  `TauCeti.SimilarityClass`, `TauCeti.SimilarityClass.ofEnd`, `TauCeti.SimilarityClass.ofEnd_eq_iff`,
  `TauCeti.SimilarityClass.ofEnd_toLin'`, `TauCeti.SimilarityClass.charpoly_ofEnd`,
  `TauCeti.SimilarityClass.isConj_of_ofEnd_toLin'_eq`, `Module.AEval'.nonempty_linearEquiv_iff`,
  `Module.AEval'.stabilizerMulEquiv`, `Module.AEval'.orbitRel_iff_nonempty_linearEquiv`.
- **Polynomials over finite fields** (`RingTheory/Polynomial/Monic/Irreducible.lean`,
  `RingTheory/Polynomial/Monic/OfCoeff/Basic.lean`, `FieldTheory/Finite/Irreducible/Count.lean`):
  `Polynomial.monicIrreduciblesOfDegree`, `Polynomial.monicIrreduciblesOfDegree_sdiff_singleton_X`,
  `TauCeti.Polynomial.card_monicsOfDegree`,
  `Polynomial.sum_divisors_mul_ncard_monicIrreduciblesOfDegree`,
  `Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`,
  `Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree_sdiff_singleton_X`.
- **Nilpotent matrices** (`LinearAlgebra/Matrix/Nilpotent/Card.lean`, `Mass.lean`):
  `TauCeti.natCard_isNilpotent_end`, `TauCeti.nilpotent_matrix_count`, `TauCeti.nilpotentMass`,
  `TauCeti.nilpotentMass_eq_qPochhammer`.

### From WordAndPermutationStatistics

Section 1.3 supplies the q-multinomial coefficient `Multiset.qMultinomial q`, which
`[n; a_0, …, a_k]_q` denotes for the multiset `{a_0, …, a_k}`, a product of Gaussian binomial
coefficients, with `[m.sum]_q! = qMultinomial q m · ∏_(a ∈ m) [a]_q!` over a commutative semiring:
§1.2.

### From ArithmeticStatisticsPartIV

Section 3.3 supplies the classes `A_λ = ⊕_i ℤ/p^(λ_i)` of finite abelian p-groups, the count
`|Aut A_λ| = p^(Σ_i (λ′_i)²) ∏_i ∏_(s=1)^(m_i) (1 − p^(−s))`, and Hall's partition identity
`Σ_(λ ⊢ n) 1/|Aut A_λ| = f_n(1/p)` in ℝ, `f_n(u) = Σ_N b_(N,n) u^N` with `b_(N,n)` the number of
partitions of N with largest part exactly n: §3.2.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof can be read. It is
a reading aid only: Axiom works with `Matrix (Fin n) (Fin n) F`, list-indexed direct sums and row
flags, and its definitions are not prescriptive.

| Section | Axiom files (`EnumerativeCombinatorics/FiniteFieldMatrix/`) |
|---|---|
| 1.1 | `SubspaceCount.lean` |
| 1.2 | `SubspaceChains.lean`, `GeneralLinearGroup.lean` |
| 1.3, 1.4 | `BruhatDecomposition.lean`, `SubspaceChains.lean` |
| 1.5 | `GeneralLinearGroup.lean` |
| 2.1–2.2 | `OrbitType.lean` |
| 2.3 | `OrbitTypeCount.lean`, `OrbitType.lean` |
| 3.1 | `InjectiveLinearMapCount.lean`, `CentralizerCount.lean` |
| 3.2, 3.6 | `CentralizerCount.lean` |
| 3.3–3.4 | `CycleIndicator.lean`, `CentralizerCount.lean` |
| 3.5 | `Diagonalizable.lean` |

## References

The locators into Aigner, Green and Macdonald are unconfirmed: they have not been compared with the
text of those works.

- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  §1.7, Prop 1.7.2; §1.8, Prop 1.8.6; §1.10 (Props 1.10.1, 1.10.2, 1.10.12, 1.10.15; Thms 1.10.4,
  1.10.7; Lemmas 1.10.5, 1.10.9, 1.10.14; Cors 1.10.6, 1.10.10, 1.10.11; equations
  (1.101)–(1.117)). Page numbers refer to the author's version of 15 July 2011
  (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with the printed
  second edition.
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007. Exercise 1.74 (p. 43, the number of subspaces) and Exercise 5.37 (p. 201, the Möbius
  function of the subspace lattice).
- F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in M. Bóna (ed.),
  *Handbook of Enumerative Combinatorics*, CRC Press, 2015, Chapter 1; the subspace lattice
  `L(𝔽_qⁿ)` among its examples of posets, with its Möbius function by Weisner's theorem (§4.5.4,
  item 8, after Proposition 4.5.5); arXiv:1409.2562.
- K. E. Morrison, *Integer sequences and matrices over finite fields*, J. Integer Seq. 9 (2006),
  Article 06.2.1. §§1.2, 1.3, 1.5 (invertible matrices, subspaces, flags), §1.9 and Theorem 2.3
  (diagonalizable matrices), §1.12 (nilpotent matrices), §1.16 and Theorem 2.10 (conjugacy
  classes), §2.1 (the cycle index). Theorem numbers are those of the journal's version; in
  arXiv:math/0606056v1 the two theorems are Theorem 13 of §2.3 and Theorem 20 of §2.9.
- J. Fulman, *Random matrix theory over finite fields*, Bull. Amer. Math. Soc. 39 (2002), 51–85;
  arXiv:math/0003195. §2.1: the conjugacy class data of a matrix, its centralizer order and the
  cycle indices of `GL(n, q)` and `Mat(n, q)` (section number of the arXiv version).
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press,
  1995. Chapter II, §1 (finite modules over a discrete valuation ring and their automorphisms),
  Chapter III, §3 and Chapter IV, §2 (conjugacy classes of `GL_n(𝔽_q)`).
- J. P. S. Kung, *The cycle structure of a linear transformation over a finite field*, Linear
  Algebra Appl. 36 (1981), 141–155.
- R. Stong, *Some asymptotic results on finite vector spaces*, Adv. in Appl. Math. 9 (1988),
  167–199.
- J. A. Green, *The characters of the finite general linear groups*, Trans. Amer. Math. Soc. 80
  (1955), 402–447.
- P. Hall, *A partition formula connected with Abelian groups*, Comment. Math. Helv. 11 (1938/39),
  126–129.
- C. Hillar, D. Rhea, *Automorphisms of finite abelian groups*, Amer. Math. Monthly 114 (2007),
  917–923; arXiv:math/0605185.
- N. J. Fine, I. N. Herstein, *The probability that a matrix be nilpotent*, Illinois J. Math. 2
  (1958), 499–504.
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
