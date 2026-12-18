# Roadmap: Counting subspaces, flags and matrices over finite fields

**Summary.** Linear algebra over a finite field 𝔽_q is a source of q-analogues: where the
symmetric group has n! elements, the complete flags of 𝔽_qⁿ number
`[n]_q! = (1)(1 + q)⋯(1 + q + ⋯ + q^(n−1))`, and where permutations have cycle types, matrices
have orbit types. This roadmap builds both sides of that analogy, following Stanley,
*Enumerative Combinatorics* vol. 1, §1.10.

The first side is subspaces and flags. Over a field with q elements the chains of subspaces of
𝔽_qⁿ of prescribed dimensions are counted by q-multinomial coefficients, and the complete flags by
`[n]_q!`. Over every field the general linear group is the disjoint union of the double cosets
`B P_w B` of the upper triangular group B, one for each permutation w; the flags in the cell of w
are those in relative position w to the standard flag, and over 𝔽_q there are `q^(ℓ(w))` of them,
ℓ(w) the number of inversions. Hence `|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ Σ_w q^(ℓ(w))`. The
invertible matrices of trace zero number `(|GL_n(𝔽_q)| + (−1)ⁿ (q − 1) q^(n choose 2)) / q`.

The second side is conjugacy classes of matrices. An endomorphism g of a finite-dimensional vector
space over any field K makes the space a module over K[X], a direct sum of modules `K[X]/(fᵉ)`
with f monic irreducible; the exponents attached to f form a partition `Φ_g(f)`, and the function
`Φ_g` (the orbit type) is a complete invariant of similarity. Every finitely supported Φ with
`Σ_f |Φ(f)| deg f = n` occurs. Over 𝔽_q the number of conjugacy classes of n × n matrices is
`Σ_(λ ⊢ n) q^(ℓ(λ))`, with generating function `∏_(j ≥ 1) (1 − q xʲ)⁻¹`.

The third side is the cycle index. Over a principal ideal domain R with an irreducible f whose
residue field has Q elements, the module `⊕_i R/(f^(λ_i))` has
`Q^(Σ_j (λ′_j)²) ∏_i ∏_(s=1)^(m_i) (1 − Q^(−s))` automorphisms, and these modules, over all λ ⊢ n,
have total mass `Σ 1/|Aut| = Q^(n choose 2) / ∏_(i=1)^n (Q^i − 1)`; for R = ℤ this is Hall's
identity for abelian p-groups. With `R = 𝔽_q[X]` the automorphism counts are the centralizer
orders `c_f(λ)` of matrices, and Stanley's cycle index theorem follows: for weights `t_(f,λ)` in
a commutative ℚ-algebra,
`Σ_n x^n |GL_n(𝔽_q)|⁻¹ Σ_(M ∈ Mat_n(𝔽_q)) ∏_f t_(f,Φ_M(f)) = ∏_f Σ_λ t_(f,λ) x^(|λ| deg f) / c_f(λ)`.
Its specializations count diagonalizable matrices and give the identity
`1/(1 − x) = ∏_(n ≥ 1) ∏_(r ≥ 1) (1 − q^(−rn) xⁿ)^(−β*(n,q))`, β*(n,q) being the number of monic
irreducible polynomials of degree n other than X.

Tau Ceti already provides most of the ground: Gaussian binomial coefficients with the subspace
count, q-factorials and the reciprocal q-Pochhammer series, the counts of monic irreducible
polynomials, the order of `GL_n(𝔽_q)`, the index `[n]_q!` of the upper triangular group, the
Bruhat cells with their point counts, the similarity classes of endomorphisms, and the
Fine–Herstein count of nilpotent matrices. PermutationStatistics supplies the q-multinomial
coefficients that count partial flags. ArithmeticStatisticsPartIV states the automorphism count
and Hall's identity for abelian p-groups, which Layer 3 generalizes. DeligneLusztigTheory counts
the conjugacy classes of `GL_n(𝔽_q)` itself.

Layer 1 counts subspaces, intervals of the subspace lattice, complements, complete and partial
flags, proves the uniqueness half of the Bruhat decomposition with its relative-position
description and the cardinalities of the double cosets, and counts invertible matrices of trace
zero. Layer 2 defines the orbit type of an endomorphism over any field, proves that it classifies
similarity classes and that every type occurs, and counts the conjugacy classes of matrices over a
finite field. Layer 3 counts automorphisms of finite torsion modules over a principal ideal domain,
proves the identity of successive Durfee squares and Hall's identity in that generality, computes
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
  named `MonicIrreducible K`. Over F, `β(n, q)` is the cardinality `Set.ncard` of Tau Ceti's
  `Polynomial.monicIrreduciblesOfDegree F n`, and `β*(n, q)` that of the same set minus `{X}`.
- **Partitions.** A partition of any size is an element of `Σ m, Nat.Partition m`; ∅ is the
  partition of 0, `|λ|` the size, `ℓ(λ)` the number of parts, `m_i(λ)` the multiplicity of the
  part i, `λ′_i` the number of parts at least i (the parts of the conjugate partition), and
  `h_i(λ) = λ′_1 + ⋯ + λ′_i = Σ_j min(λ_j, i)`. The partition `1ᵏ` with k parts equal to 1 is the
  conjugate of `Nat.Partition.indiscrete k`.
- **q-analogues.** The Gaussian binomial coefficient `[n, k]_q` is Tau Ceti's
  `TauCeti.gaussianBinomial q n k`, the q-factorial `[n]_q!` is `TauCeti.qFactorial q n`, and the
  q-Pochhammer product is `TauCeti.qPochhammer x q n = ∏_(i < n) (1 − x qⁱ)`, so that
  `(u; u)_m = ∏_(i=1)^m (1 − uⁱ)`. The reciprocal q-Pochhammer series
  `U_u(t) = Σ_k tᵏ / (u; u)_k` is `TauCeti.qPochhammerInvSeries u`; `U_u(u t)` is its image under
  `PowerSeries.rescale u`. The q-multinomial coefficient is that of PermutationStatistics §5.1.
  All of them are evaluated at `q = Nat.card F` in ℕ, never at the image of q in F.
- **Flags and permutations.** A complete flag of V is an element of Mathlib's
  `Flag (Submodule K V)`, a maximal chain of subspaces. On `Kⁿ = Fin n → K` the standard basis is
  `Pi.basisFun K (Fin n)` with vectors `e_0, …, e_(n−1)`, and the standard flag is
  `E_i = (Pi.basisFun K (Fin n)).flag i`, the span of `e_0, …, e_(i−1)`. The flag of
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
  ring. Stanley's products over `r ≥ 1` of factors `(1 − uʳ y)⁻¹` converge only for an analytic
  topology; they are stated in `𝕜⟦x⟧` for a complete normed field 𝕜 with `‖u‖ < 1`, and each one
  also has a formal form with `U_u`, which is the primary statement.
- **A corrected statement.** In Corollary 1.10.11(a) the exponent is `q^(−rn)`, the form that
  Stanley's proof establishes; the printed `q^(rn)` is false already at the coefficient of x.

## Layer 1: Subspaces and flags

### 1.1 Subspaces, intervals and complements

Let V have dimension n over F. Prove that for subspaces `W ≤ U` and `dim W ≤ k`, the subspaces Y
with `W ≤ Y ≤ U` and `dim Y = k` number `[dim U − dim W, k − dim W]_q`, from the order isomorphism
of the interval `[W, U]` with the subspaces of `U/W`
(`Submodule.iccOrderIsoQuotientOfMapEq`) and the subspace count. Prove that a subspace W of
dimension k has exactly `q^(k(n − k))` complements, as the graphs of the linear maps from a fixed
complement to W. Prove that the injective linear maps from `F^k` to V number
`∏_(i < k) (qⁿ − qⁱ)` for every k (the product vanishes for `k > n`), by the bijection with the
linearly independent k-tuples counted by Mathlib's `card_linearIndependent`.
(Stanley EC1 Prop 1.7.2 and its proof.)

*Source:* EC1 §1.7, Prop 1.7.2; Axiom `EnumerativeCombinatorics/FiniteFieldMatrix/SubspaceCount.lean`,
`SubspaceChains.lean`.

*Needs:* Tau Ceti `TauCeti.card_submodule_finrank_eq_gaussianBinomial`,
`Submodule.iccOrderIsoQuotientOfMapEq`, `TauCeti.gaussianBinomial`; Mathlib
`card_linearIndependent`, `IsCompl`, `LinearMap.graph`.

*Suggested form:* `card_submodule_Icc_finrank_eq_gaussianBinomial`, `card_isCompl`.

**Checks.**

- In `𝔽_2³` the planes containing a fixed line number `[2, 1]_2 = 3`, and a line has
  `2^(1·2) = 4` complementary planes, of the 7 planes.
- With `k < dim W` there is no such subspace, while `[dim U − dim W, 0]_q = 1` for the truncated
  index `k − dim W = 0`: the hypothesis `dim W ≤ k` cannot be dropped.

### 1.2 Complete flags and the order of GL_n(𝔽_q)

Over any field K and for V of dimension n, prove that each complete flag of V contains exactly one
subspace of each dimension `0, …, n`, so that `Flag (Submodule K V)` is in bijection with the
strictly increasing sequences `V_0 < V_1 < ⋯ < V_n` with `dim V_i = i`, and that every complete
flag is `b.toFlag` for a basis b of V. Construct the action of `GL(V)` on
`Flag (Submodule K V)` by images of subspaces, and prove that it is transitive and that the
stabilizer of `b.toFlag` is the group of automorphisms whose matrix in the basis b is upper
triangular. For `V = Kⁿ`, prove that `g ↦ g E` induces a bijection from `GL_n(K) ⧸ B` onto the
complete flags: it is surjective, and `g E = g′ E` exactly when `g⁻¹ g′ ∈ B`.

Over F, prove that the complete flags of V number `[n]_q!` (Stanley's Prop 1.10.12), from the
bijection and `TauCeti.index_upperTriangularGroup_eq_qFactorial`. Prove
`|B| = q^(n choose 2) (q − 1)ⁿ`, from `TauCeti.natCard_upperUnitriangularGroup` and the index of the
unitriangular group, and Stanley's Prop 1.10.1,
`|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ [n]_q!`.

*Source:* EC1 Props 1.10.1 and 1.10.12; Axiom `FiniteFieldMatrix/GeneralLinearGroup.lean`,
`BruhatDecomposition.lean`.

*Needs:* §1.1; Mathlib `Flag`, `Module.Basis.flag`, `Module.Basis.toFlag`,
`Matrix.GeneralLinearGroup.toLin`; Tau Ceti `TauCeti.upperTriangularGroup`,
`TauCeti.index_upperTriangularGroup_eq_qFactorial`,
`TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup`,
`TauCeti.natCard_upperUnitriangularGroup`, `TauCeti.natCard_GL`, `TauCeti.qFactorial`.

*Suggested form:* `card_flag_submodule`, `flagOf`, `flagOf_surjective`, `flagOf_eq_flagOf_iff`,
`natCard_upperTriangularGroup`, `natCard_GL_eq_mul_qFactorial`.

**Checks.**

- `𝔽_2²` has 3 complete flags (its 3 lines), `|B| = 2` and `|GL_2(𝔽_2)| = 2 · 1 · 3 = 6`.
- `𝔽_2³` has `1 · 3 · 7 = 21` complete flags: 7 lines, each in 3 planes.
- `Flag (Submodule K V)` for `V = 0` has exactly one element, and `[0]_q! = 1`.

### 1.3 Partial flags

Let V have dimension n over F and let `a_0, …, a_k` be natural numbers with sum n. Prove that the
chains `W_0 ≤ W_1 ≤ ⋯ ≤ W_(k−1)` of subspaces of V with `dim W_i = a_0 + ⋯ + a_i` number the
q-multinomial coefficient `[n; a_0, …, a_k]_q` of PermutationStatistics §5.1, equivalently
`[n]_q! / ∏_j [a_j]_q!` and equivalently `∏_(i < k) [a_0 + ⋯ + a_(i+1), a_(i+1)]_q`, by choosing
the largest subspace first and applying §1.1. Prove that `GL(V)` acts transitively on these chains,
and that for `V = Fⁿ` the stabilizer of the chain of coordinate subspaces is the block upper
triangular group `TauCeti.blockTriangularGroup` of the composition, so that its index is the same
q-multinomial coefficient. Complete flags are the case of all `a_j` equal to 1.

*Source:* EC1 §1.10 and §3.13 (flag f-vector of the subspace lattice); Axiom
`FiniteFieldMatrix/SubspaceChains.lean`.

*Needs:* §§1.1–1.2; PermutationStatistics §5.1; Tau Ceti `TauCeti.blockTriangularGroup`,
`TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`.

*Suggested form:* `card_partialFlag_mul_prod_qFactorial`, the form with the q-factorials cleared.

**Checks.**

- `k = 1`: the subspaces of dimension `a_0` number `[n, a_0]_q`; in `𝔽_2⁴`, `[4, 2]_2 = 35`.
- In `𝔽_2³` the chains line ≤ plane number `[3; 1, 1, 1]_2 = 21`, the complete flags of §1.2, while
  the chains with `a = (1, 0, 2)` (a line repeated) number `[3, 1]_2 = 7`: zero parts are allowed
  and repeat a subspace.

### 1.4 The Bruhat decomposition and Schubert cells

Over any field K, prove that every `g ∈ GL_n(K)` lies in exactly one double coset `B P_w B`:
existence is Tau Ceti's `TauCeti.exists_mem_doubleCoset_permutationGL`, and uniqueness is the
target, over every field including 𝔽_2, where B and the normalizer of the diagonal torus do not
form a Tits system. Prove the relative-position description: `g ∈ B P_w B` exactly when
`dim (E_j ∩ g E_i) = #{k < i : w(k) < j}` for all `0 ≤ i, j ≤ n`. The forward direction holds
because both sides are unchanged under `g ↦ b g b′` for `b, b′ ∈ B` and agree at `g = P_w`; it
already gives uniqueness, since these dimensions determine w.

Define the Schubert cell `Ω_w` as the set of complete flags of `Kⁿ` in relative position w to E,
that is the image of Tau Ceti's `TauCeti.bruhatCell K w` under the bijection of §1.2. Prove that
the complete flags are the disjoint union of the `Ω_w`, and that every complete flag is
`j P_w E` for exactly one w and exactly one j in `TauCeti.unitriangularInversionGroup K w`. The
columns of such a `j P_w` are Stanley's canonical basis of the flag: its transpose is his
w-reduced matrix, for the same w. For a fixed w, the uniqueness of j is Tau Ceti's
`TauCeti.unitriangularInversionGroupEquivBruhatCell`, and the factorization `g = j P_w b` of an
element of `B P_w B` with unique `j ∈ U_w` and `b ∈ B` (the transpose of Stanley's `A = LM`) is
`TauCeti.mem_doubleCoset_permutationGL_iff` with `TauCeti.eq_and_eq_of_mul_permutationGL_mul_eq`.

Over F, prove `|Ω_w| = q^(ℓ(w))` (from `TauCeti.natCard_bruhatCell_eq_pow_length`),
`|B P_w B| = q^(n choose 2) (q − 1)ⁿ q^(ℓ(w))`, and Stanley's (1.117),
`|GL_n(𝔽_q)| = q^(n choose 2) (q − 1)ⁿ Σ_w q^(ℓ(w))`.

*Source:* EC1 §1.10, (1.115)–(1.117); Axiom `FiniteFieldMatrix/BruhatDecomposition.lean`.

*Needs:* §1.2; Tau Ceti `TauCeti.exists_mem_doubleCoset_permutationGL`,
`TauCeti.mem_doubleCoset_permutationGL_iff`, `TauCeti.bruhatCell`, `TauCeti.iUnion_bruhatCell`,
`TauCeti.natCard_bruhatCell_eq_pow_length`, `TauCeti.unitriangularInversionGroup`,
`TauCeti.unitriangularInversionGroupEquivBruhatCell`,
`TauCeti.eq_and_eq_of_mul_permutationGL_mul_eq`, `TauCeti.permutationGL`,
`TauCeti.permCoxeterSystem`; Mathlib `DoubleCoset.doubleCoset`.

*Suggested form:* `existsUnique_mem_doubleCoset_permutationGL`,
`mem_doubleCoset_permutationGL_iff_finrank`, `natCard_doubleCoset_permutationGL`,
`natCard_GL_eq_sum_pow_length`.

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
- Comparing (1.117) with Prop 1.10.1 gives `Σ_w q^(ℓ(w)) = [n]_q!`, Tau Ceti's
  `TauCeti.sum_pow_permCoxeterSystem_length` at `x = q`.

### 1.5 Invertible matrices of trace zero

Over F, let `a_n` be the number of `(α_1, …, α_n) ∈ (F^×)ⁿ` with `Σ α_i = 0`. Prove Stanley's
Lemma 1.10.14, `q a_n = (q − 1)ⁿ + (−1)ⁿ (q − 1)` in ℤ, from the recursion
`a_(n+1) = (q − 1)ⁿ − a_n`. Let `γ_0(n, q)` be the number of `g ∈ GL(V)` with trace 0, V of
dimension n. Prove Stanley's Prop 1.10.15,
`q γ_0(n, q) = |GL_n(𝔽_q)| + (−1)ⁿ (q − 1) q^(n choose 2)` in ℤ, and that for each `c ≠ 0` the
elements of trace c number `(|GL_n(𝔽_q)| − γ_0(n, q)) / (q − 1)`, since `g ↦ c⁻¹ g` is a
bijection from the elements of trace c onto those of trace 1.

*Source:* EC1 Lemma 1.10.14 and Prop 1.10.15; Axiom `FiniteFieldMatrix/GeneralLinearGroup.lean`.

*Needs:* §1.4; Mathlib `LinearMap.trace`, `Matrix.trace`.

*Suggested form:* `natCard_mul_card_units_sum_eq_zero`, `natCard_mul_card_GL_trace_eq_zero`.

**Checks.**

- `a_0 = 1`, `a_1 = 0`, and over 𝔽_2 `a_2 = 1`: `2 · 1 = 1 + 1`.
- `γ_0(1, q) = 0` and `γ_0(0, q) = 1`. Over 𝔽_2, `γ_0(2, 2) = 4`: the identity (trace `1 + 1 = 0`)
  and the three involutions of `GL_2(𝔽_2) ≅ S_3`, against `(6 + 2)/2 = 4`.

## Layer 2: Orbit types and conjugacy classes

### 2.1 The orbit type of an endomorphism

Let g be an endomorphism of V over any field K, and `f ∈ I(K)` of degree d. Write `k_i` for
`dim ker f(g)ⁱ`. Define the orbit type `Φ_g(f)` as the partition whose conjugate has parts
`λ′_i = (k_i − k_(i−1))/d`, and prove that this is well defined: d divides each `k_i − k_(i−1)`,
the differences are non-increasing, and they vanish for `i > dim V`. Prove the characterization
`k_i = d Σ_j min(λ_j, i)` for all i, which determines `Φ_g(f)`.

Prove the decomposition (1.101): the `K[X]`-module `Module.AEval' g` is isomorphic to
`⊕_f ⊕_i K[X]/(f^(λ_i(f)))` with `λ(f) = Φ_g(f)`, only finitely many summands nonzero; and
conversely, if `Module.AEval' g` is isomorphic to `⊕_(j ∈ J) K[X]/(p_j^(e_j))` for a finite J,
monic irreducible `p_j` and `e_j ≥ 1`, then the parts of `Φ_g(f)` are the `e_j` with `p_j = f`,
with multiplicity. The existence half is Mathlib's `Module.equiv_directSum_of_isTorsion`; the
converse needs only `dim ker f(g)ⁱ` on each summand.

Prove the standard consequences: `Φ_g` has finite support, the irreducible factors of the
characteristic polynomial; `charpoly g = ∏_f f^(|Φ_g(f)|)`; the minimal polynomial is
`∏_f f^(λ_1(f))`; g is invertible exactly when `Φ_g(X) = ∅`; g is nilpotent exactly when `Φ_g` is
supported at X; g is semisimple (`Module.End.IsSemisimple`) exactly when every part is 1; V is
spanned by eigenvectors of g exactly when `Φ_g` is supported on polynomials of degree 1 with all
parts 1. Prove invariance, `Φ_(e g e⁻¹) = Φ_g` for every linear isomorphism e, and additivity, the
orbit type of `g ⊕ g′` (`LinearMap.prodMap`) having at each f the union of the parts of `Φ_g(f)`
and `Φ_(g′)(f)`.

*Source:* EC1 §1.10, pp. 90–91, (1.101); Axiom `FiniteFieldMatrix/OrbitType.lean`.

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
linear isomorphism intertwines them, exactly when `Module.AEval' g ≅ Module.AEval' g′`
(the discussion after (1.101) in EC1 §1.10, pp. 90–91). Prove that every Φ from `I(K)` to partitions with finite support
and `Σ_f |Φ(f)| deg f = n` is the orbit type of an n × n matrix, a block diagonal matrix of
companion blocks. Deduce the bijection between the similarity classes of size n and these
functions, and in matrix form between `ConjClasses (Matrix (Fin n) (Fin n) K)` and these
functions. The companion block of a monic polynomial p is the matrix of multiplication by the root
in the power basis of `AdjoinRoot p`, the convention of ClassicalArithmeticCompletion §3.56; the
block for the summand `K[X]/(fᵉ)` is that of `fᵉ`. Two invertible matrices are conjugate in the
monoid of matrices exactly when they are conjugate in `GL_n(K)` (Tau Ceti
`TauCeti.SimilarityClass.isConj_of_ofEnd_toLin'_eq`); the parametrization and the count of the
conjugacy classes of `GL_n(𝔽_q)` are DeligneLusztigTheory §2.1.

*Source:* EC1 §1.10, pp. 90–91; Axiom `FiniteFieldMatrix/OrbitType.lean`.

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
`TauCeti.Polynomial.card_monicsOfDegree`), and that the functions Φ of §2.2 with `Σ |Φ(f)| deg f = n` number `Σ_(λ ⊢ n) q^(ℓ(λ))`: Φ is
determined by the monic polynomials `g_i = ∏_f f^(m_i(Φ(f)))`, subject only to
`Σ_i i deg g_i = n`. Deduce Stanley's Prop 1.10.2:
`ω(n, q) = |ConjClasses (Matrix (Fin n) (Fin n) F)| = Σ_(j) p_j(n) q^j`, `p_j(n)` the number of
partitions of n into j parts, and `Σ_n ω(n, q) xⁿ = ∏_(j ≥ 1) (1 − q xʲ)⁻¹`, stated in ℤ⟦x⟧ as
`(Σ_n ω(n, q) xⁿ) ∏_(j ≥ 1) (1 − q xʲ) = 1`.

Prove (1.112): `β*(1, q) = q − 1` and `β*(n, q) = β(n, q)` for `n ≥ 2`, so that
`n β*(n, q) = Σ_(d ∣ n) μ(n/d) q^d` for `n ≥ 2`, from Tau Ceti's
`n β*(n, q) = Σ_(d ∣ n) μ(n/d) (q^d − 1)` and `Σ_(d ∣ n) μ(n/d) = 0` for `n ≥ 2`.

*Source:* EC1 Prop 1.10.2, (1.103), (1.112); Axiom `FiniteFieldMatrix/OrbitTypeCount.lean`,
`OrbitType.lean`, `CentralizerCount.lean`.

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
`m_k = #{i : e_i = k}` and `h_k = Σ_i min(e_i, k)`. Prove `|R/(fᵉ)| = Q^e`, that the elements of
`M_e` killed by `f^r` number `Q^(h_r)`, and the injective-map count: for a finite R-module W with
`T_r = |W[f^r]|` and all `e_i ≥ 1`, the injective R-linear maps `M_e → W` number
`∏_(k ≥ 1) ∏_(j=0)^(m_k − 1) (T_k − Q^(#{i : e_i > k} + j) T_(k−1))`, by adding the summands in
order of increasing exponent. Taking `W = M_e`, prove

`|Aut_R(M_e)| = ∏_(k ≥ 1) ∏_(j=1)^(m_k) (Q^(h_k) − Q^(h_k − j)) = Q^(Σ_k (λ′_k)²) ∏_k ∏_(s=1)^(m_k) (1 − Q^(−s))`,

λ the partition formed by the nonzero `e_i`, the second form in ℚ. For `R = ℤ` and `f = p` these
are the automorphism count of ArithmeticStatisticsPartIV §3.3, of which this section is the
generalization to every principal ideal domain with finite residue field.

*Source:* EC1 Thm 1.10.7 and its proof; Axiom `FiniteFieldMatrix/InjectiveLinearMapCount.lean`,
`CentralizerCount.lean`. C. Hillar, D. Rhea, *Automorphisms of finite abelian groups*.

*Needs:* Mathlib `IsPrincipalIdealRing`, `Irreducible`, `Submodule.torsionBy`, `Ideal.Quotient`,
`LinearEquiv`, `Nat.card`.

*Suggested form:* `natCard_linearEquiv_pi_quotient`.

**Checks.**

- `|Aut(R/(fᵏ))| = Q^k − Q^(k−1)` for `k ≥ 1`, and `|Aut((R/(f))^m)| = |GL_m(𝔽_Q)|`.
- `R = ℤ, f = 2, e = (2, 1)`: `λ′ = (2, 1)`, `h_1 = 2`, `h_2 = 3`, and
  `(2² − 2)(2³ − 2²) = 8 = |Aut(ℤ/4 × ℤ/2)|`, and the second form gives
  `2^(2² + 1²) (1 − 2⁻¹)(1 − 2⁻¹) = 8` (`m_1 = m_2 = 1`).
- The injective-map count for `e = (1, 2)` into `W = ℤ/4 × ℤ/4` (`T_1 = 4`, `T_2 = 16`):
  `(4 − 2 · 1)(16 − 1 · 4) = 24`, the number of injective homomorphisms
  `ℤ/2 × ℤ/4 → ℤ/4 × ℤ/4`.
- Zero exponents add trivial summands and do not change the count.

### 3.2 Successive Durfee squares, Hall's identity and Euler's product

Prove the identity of successive Durfee squares, Stanley's (1.111): for `n ≥ 0` and u in a field
with `uⁱ ≠ 1` for `1 ≤ i ≤ n`,

`Σ_(λ ⊢ n) u^(Σ_j (λ′_j)²) / ∏_i (u; u)_(m_i(λ)) = uⁿ / (u; u)_n`,

and its formal form in `ℤ⟦u⟧`, where every `(u; u)_m` is a unit. The proof decomposes the diagram
of a partition with largest part n into successive Durfee squares, the cells beside each square
forming a partition in a rectangle counted by a Gaussian binomial coefficient.

Prove Hall's identity over a principal ideal domain: with R, f, Q as in §3.1, the modules
`⊕_i R/(f^(λ_i))` with `λ ⊢ n` have total mass

`Σ_(λ ⊢ n) 1 / |Aut_R(⊕_i R/(f^(λ_i)))| = Q^(n choose 2) / ∏_(i=1)^n (Q^i − 1)`,

from §3.1 and the identity above at `u = Q⁻¹`. For `R = ℤ`, `f = p` this is Hall's identity of
ArithmeticStatisticsPartIV §3.3, stated there at `q = 1/p` for primes p; here the residue field
may have any prime-power cardinality.

Prove Euler's product, Stanley's specialization of his Prop 1.8.6(a): for a complete normed field
𝕜 and `‖u‖ < 1`, in `𝕜⟦x⟧` with the coefficientwise topology,
`∏_(r ≥ 1) (1 − uʳ x)⁻¹ = U_u(u x) = Σ_k uᵏ xᵏ / (u; u)_k`, the product converging.

*Source:* EC1 (1.111) and the proof of Lemma 1.10.9; Axiom `FiniteFieldMatrix/CentralizerCount.lean`.
P. Hall, *A partition formula connected with Abelian groups* (1938).

*Needs:* §3.1; Tau Ceti `TauCeti.qPochhammer`, `TauCeti.qPochhammerInvSeries`,
`TauCeti.one_sub_X_mul_qPochhammerInvSeries`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`,
`TauCeti.gaussianBinomial`; Mathlib `Nat.Partition`, `PowerSeries.rescale`,
`PowerSeries.WithPiTopology`.

*Suggested form:* `sum_partition_pow_sum_sq_conjPart`, `sum_inv_natCard_linearEquiv`,
`hasProd_inv_one_sub_pow_mul_X`.

**Checks.**

- `n = 2`: `u²/(1 − u) + u⁴/((1 − u)(1 − u²)) = u²/((1 − u)(1 − u²))`, the terms of `(2)` (with
  `λ′ = (1, 1)`) and `(1, 1)` (with `λ′ = (2)`).
- Hall at `n = 2`: `1/(Q² − Q) + 1/((Q² − 1)(Q² − Q)) = Q/((Q − 1)(Q² − 1))`; at `Q = 2` this is
  `1/2 + 1/6 = 2/3`, the masses of `ℤ/4` and `(ℤ/2)²`.
- At `u = 1` the hypothesis fails and `(u; u)_1 = 0`: the identity is not claimed at roots of unity.

### 3.3 Centralizers of endomorphisms

Over F, for `f ∈ I(F)` of degree d and a partition λ, define `c_f(λ)` as the number of
automorphisms of the `F[X]`-module `⊕_i F[X]/(f^(λ_i))`. Prove Stanley's Theorem 1.10.7,
`c_f(λ) = ∏_(i ≥ 1) ∏_(j=1)^(m_i) (q^(h_i d) − q^((h_i − j) d))`, the case `R = F[X]`,
`Q = q^d` of §3.1. Prove that the centralizer of g in `GL(V)` has `∏_f c_f(Φ_g(f))` elements, from
`Module.AEval'.stabilizerMulEquiv`, the decomposition of §2.1 and the vanishing of homomorphisms
between primary components for distinct f. Prove (1.107): the class of g has
`|GL(V)| / ∏_f c_f(Φ_g(f))` elements. Prove Stanley's Lemma 1.10.5, `c_(X − a)(1ᵏ) = |GL_k(𝔽_q)|`,
and more generally `c_f(1ᵏ) = |GL_k(𝔽_(q^d))|`.

*Source:* EC1 Thm 1.10.7, Lemma 1.10.5, (1.107); Axiom `FiniteFieldMatrix/CycleIndicator.lean`,
`CentralizerCount.lean`.

*Needs:* §§2.1–2.2, 3.1; Tau Ceti `Module.AEval'.stabilizerMulEquiv`, `TauCeti.natCard_GL`;
Mathlib `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `ConjAct`.

*Suggested form:* `centralizerCount`, `centralizerCount_eq_prod`, `natCard_stabilizer_conjAct`,
`natCard_orbit_conjAct_mul`, `centralizerCount_X_sub_C_ones`.

**Checks.**

- `c_X((1)) = q − 1`, `c_f((2)) = q^(2d) − q^d`, `c_f((1, 1)) = (q^(2d) − 1)(q^(2d) − q^d)`.
- Over 𝔽_2 the class of `diag(0, 1)` has `6 / (1 · 1) = 6` elements, the class of the companion
  matrix of `X² + X + 1` has `6 / (2² − 1) = 2`, and the class of a nonzero nilpotent has
  `6 / (2² − 2) = 3`.

### 3.4 The cycle index of the matrix algebra

Let A be a commutative ℚ-algebra and t a family of weights `t_(f,λ) ∈ A` for `f ∈ I(F)` and λ a
partition, with `t_(f,∅) = 1`. For g an endomorphism of V put `t^(Φ_g) = ∏_f t_(f, Φ_g(f))`, a
finite product, and define the cycle index `Z(V; t) = |GL(V)|⁻¹ Σ_(g ∈ End V) t^(Φ_g)`; it depends
only on `dim V`, and `Z_n(t)` is its value for `V = Fⁿ`, the sum over matrices. Prove the class
form `Z_n(t) = Σ_Φ t^Φ / ∏_f c_f(Φ(f))` over the functions Φ of §2.2 with `Σ |Φ(f)| deg f = n`.
Prove Stanley's Theorem 1.10.4: in `A⟦x⟧`, for every topology on A,

`Σ_n Z_n(t) xⁿ = ∏_(f ∈ I(F)) Σ_λ t_(f,λ) x^(|λ| deg f) / c_f(λ)`,

the product converging. Define the universal cycle index as the case of the polynomial ring over
ℚ in variables `t_(f,λ)`, λ nonempty, and deduce the polynomial identity of the book.

*Source:* EC1 Thm 1.10.4; Axiom `FiniteFieldMatrix/CycleIndicator.lean`. J. P. S. Kung, *The
cycle index of linear transformations*.

*Needs:* §§2.3, 3.3; Mathlib `PowerSeries.WithPiTopology`, `HasProd`, `finprod`, `MvPolynomial`.

*Suggested form:* `cycleMonomial`, `cycleIndex`, `hasProd_cycleIndex`.

**Checks.**

- `Z_1(t) = Σ_(a ∈ F) t_(X−a,(1)) / (q − 1)`, the coefficient of x on both sides.
- With every weight 1, `Z_n = q^(n²) / |GL_n(𝔽_q)|`, so
  `Σ_n q^(n²) xⁿ / |GL_n(𝔽_q)| = ∏_f Σ_λ x^(|λ| deg f) / c_f(λ)`; over 𝔽_2 the coefficient of x² is
  `16/6`, matching the class sizes `1 + 1 + 3 + 3 + 6 + 2 = 16` of §2.3.

### 3.5 Diagonalizable matrices

Over F, let `d_n` be the number of n × n matrices M such that `Fⁿ` is spanned by eigenvectors of
`Matrix.toLin' M`. Prove Stanley's Corollary 1.10.6: `Σ_n d_n xⁿ / |GL_n(𝔽_q)| =
(Σ_k xᵏ / |GL_k(𝔽_q)|)^q` in ℚ⟦x⟧, from the specialization of §3.4 with `t_(X−a, 1ᵏ) = 1` and
all other nonempty weights 0, together with Lemma 1.10.5 of §3.3.

*Source:* EC1 Cor 1.10.6; Axiom `FiniteFieldMatrix/Diagonalizable.lean`.

*Needs:* §§3.3–3.4; Mathlib `Module.End.eigenspace`.

*Suggested form:* `diagonalizable_genFun`.

**Checks.**

- Over 𝔽_2, `d_2 = 8`: 0, 1 and the 6 conjugates of `diag(0, 1)`; and
  `6 · [x²] (1 + x + x²/6)² = 6 · (1 + 2/6) = 8`.
- Matrices with a single eigenvalue need not be diagonalizable: `[[1, 1], [0, 1]]` is not counted.

### 3.6 Specializations: Lemma 1.10.9 and Corollaries 1.10.10 and 1.10.11

Over F, with `f ∈ I(F)` of degree d and `u = q^(−d)`, prove Stanley's Lemma 1.10.9:
`Σ_(λ ⊢ k) 1 / c_f(λ) = q^(d (k choose 2)) / ∏_(i=1)^k (q^(di) − 1)`, the case `R = F[X]` of
Hall's identity of §3.2; in ℚ⟦x⟧, `Σ_λ x^(|λ|) / c_f(λ) = U_u(u x)`; and Stanley's printed form
`Σ_λ x^(|λ|) / c_f(λ) = ∏_(r ≥ 1) (1 − x q^(−rd))⁻¹` in `ℝ⟦x⟧`, from Euler's product.

For weights `t_f` in a commutative ℚ-algebra A, let `Ẑ_n(t)` be `Z_n` at `t_(f,λ) = t_f^(|λ|)`.
Prove Stanley's Corollary 1.10.10 in its formal form,
`Σ_n Ẑ_n xⁿ = ∏_f U_(u_f)(u_f t_f x^(deg f))` in `A⟦x⟧` with `u_f = q^(−deg f)`, and its printed form
`∏_f ∏_(r ≥ 1) (1 − t_f x^(deg f) q^(−r deg f))⁻¹` in `ℝ⟦x⟧` for real weights.

Prove Corollary 1.10.11(a) in the corrected form: in ℚ⟦x⟧,
`(1 − x)⁻¹ = ∏_(n ≥ 1) U_(u_n)(u_n xⁿ)^(β*(n, q))` with `u_n = q^(−n)`, and in `ℝ⟦x⟧`,
`(1 − x)⁻¹ = ∏_(n ≥ 1) ∏_(r ≥ 1) (1 − q^(−rn) xⁿ)^(−β*(n, q))`, each product converging. The proof
specializes Corollary 1.10.10 to `t_X = 0` and `t_f = 1` otherwise, for which `Ẑ_n` is
`|GL_n(𝔽_q)|⁻¹` times the number of invertible matrices, that is 1.

Corollary 1.10.11(b), the number `q^(n(n−1))` of nilpotent n × n matrices, is Tau Ceti's
`TauCeti.natCard_isNilpotent_end`; its derivation here, from Corollary 1.10.10 at `t_X = 1` and
`t_f = 0` otherwise, is a Check.

*Source:* EC1 Lemma 1.10.9, Cors 1.10.10, 1.10.11; Axiom `FiniteFieldMatrix/CentralizerCount.lean`.

*Needs:* §§2.3, 3.2–3.4; Tau Ceti `TauCeti.qPochhammerInvSeries`,
`Polynomial.monicIrreduciblesOfDegree`.

*Suggested form:* `sum_inv_centralizerCount`, `hasProd_inv_one_sub_X`.

**Checks.**

- Coefficient of x in Corollary 1.10.11(a): `(q − 1) · q⁻¹/(1 − q⁻¹) = 1`. The printed exponent
  `q^(rn)` would give `(q − 1) Σ_(r ≥ 1) q^r`, which diverges.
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
  `1 + 2 + 2 + 4 + 4 + 8 = 21` (§1.4).

## Scope and ownership

This roadmap owns: counts of subspaces in intervals, complements and partial flags, the bijection
of complete flags with `GL_n(K)/B`, the uniqueness half of the Bruhat decomposition with relative
positions and Schubert cells, `|B P_w B|` and (1.117), invertible matrices of trace zero (Layer 1);
the orbit type of an endomorphism over any field, its decomposition, the classification of
similarity classes by orbit types and the existence of every type, the count of conjugacy classes
of `Mat_n(𝔽_q)` with its generating function (Layer 2); automorphism counts and Hall's identity
for finite torsion modules over a principal ideal domain with finite residue field, the identity
of successive Durfee squares, Euler's product in a complete normed field, centralizers and class
sizes of matrices over 𝔽_q, the cycle index of `Mat_n(𝔽_q)` and its specializations (Layer 3).

Left to named owners: Gaussian binomial coefficients and the count of subspaces of a given
dimension belong to ArithmeticStatisticsPartIV §3.2, implemented in Tau Ceti. The q-multinomial
coefficients belong to PermutationStatistics §5.1. The order of `GL_n(𝔽_q)`, the index of B, the
existence half of the Bruhat decomposition, the Bruhat cells with their point counts, the
similarity classes of endomorphisms, the counts of monic irreducible polynomials and the
Fine–Herstein count of nilpotent matrices (Stanley's Corollary 1.10.11(b), also stated by
CountingBundlesAndHallAlgebrasOfCurves §1.4) are Tau Ceti library material. The conjugacy classes
of `GL_n(𝔽_q)`, their number and generating function and the semisimple classes belong to
DeligneLusztigTheory §2.1. The automorphism count of finite abelian p-groups and Hall's identity at
`q = 1/p` belong to ArithmeticStatisticsPartIV §3.3, of which §§3.1–3.2 are the generalization to
every principal ideal domain with finite residue field. The invariant factors, the rational
canonical form and the classification of similarity by invariant factors belong to
ClassicalArithmeticCompletion §§3.49, 3.56 and 3.59; the orbit type here is the elementary-divisor
form. The q-series E_q and U_q belong to HabiroCyclotomicCompletions §1.1, implemented in Tau Ceti.
The grading of the subspace lattice and its rank-generating function belong to
GradedPosetsAndGeometricLattices §1.4, and its flag h-vector (Stanley's Theorem 3.13.3) to
PPartitionsAndBinomialPosets §1.4. The counts of complete and partial flags of subspaces (§§1.2–1.3)
are owned here; the flag f-vector of the subspace lattice is the partial-flag count of §1.3.

Outside this roadmap: Green's character theory of `GL_n(𝔽_q)` and the Hall algebra; asymptotic
probabilities of random matrices over finite fields; Jordan types and counts of matrices over finite
rings other than fields; the book's exercises.

## Exact supplier contracts

### From Mathlib

- **Linear algebra.** `Module.End`, `Module.AEval'`, `Module.equiv_directSum_of_isTorsion`,
  `LinearMap.charpoly`, `minpoly`, `Module.End.IsSemisimple`, `Module.End.eigenspace`,
  `LinearMap.trace`, `LinearMap.prodMap`, `LinearMap.graph`, `IsCompl`, `Submodule.torsionBy`.
- **Matrices and groups.** `Matrix.GeneralLinearGroup`, `Matrix.GeneralLinearGroup.toLin`,
  `Matrix.toLin'`, `Matrix.trace`, `Matrix.card_GL_field`, `card_linearIndependent`,
  `ConjClasses`, `ConjAct`, `MulAction.orbit`, `MulAction.stabilizer`,
  `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `DoubleCoset.doubleCoset`,
  `Equiv.Perm`.
- **Flags.** `Flag`, `Module.Basis.flag`, `Module.Basis.toFlag`, `Pi.basisFun`.
- **Polynomials and partitions.** `Polynomial.Monic`, `Irreducible`, `AdjoinRoot.powerBasis`,
  `Algebra.leftMulMatrix`,
  `UniqueFactorizationMonoid.normalizedFactors`, `IsPrincipalIdealRing`, `Nat.Partition`,
  `Nat.Partition.conjugate`, `Nat.Partition.indiscrete`, `Nat.Partition.genFun`,
  `Nat.Partition.hasProd_genFun`.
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
  `Algebra/Module/Submodule/Quotient.lean`): `TauCeti.card_submodule_finrank_eq_gaussianBinomial`,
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
  (`UpperUnitriangular/BruhatCell.lean`).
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
- **Nilpotent matrices** (`LinearAlgebra/Matrix/Nilpotent/Card.lean`):
  `TauCeti.natCard_isNilpotent_end`, `TauCeti.nilpotent_matrix_count`.

### From PermutationStatistics

Section 5.1 supplies the q-multinomial coefficient `Multiset.qMultinomial q`, which
`[n; a_0, …, a_k]_q` denotes for the multiset `{a_0, …, a_k}`, defined recursively as a product of
Gaussian binomial coefficients, with `[m.sum]_q! = qMultinomial q m · ∏_(a ∈ m) [a]_q!`.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof can be read. It is
a reading aid only: Axiom works with `Matrix (Fin n) (Fin n) F`, list-indexed direct sums and row
flags, and its definitions are not prescriptive.

| Section | Axiom files (`EnumerativeCombinatorics/FiniteFieldMatrix/`) |
|---|---|
| 1.1 | `SubspaceCount.lean`, `SubspaceChains.lean` |
| 1.2, 1.4 | `GeneralLinearGroup.lean`, `BruhatDecomposition.lean` |
| 1.3 | `SubspaceChains.lean` |
| 1.5 | `GeneralLinearGroup.lean` |
| 2.1–2.2 | `OrbitType.lean` |
| 2.3 | `OrbitTypeCount.lean`, `OrbitType.lean` |
| 3.1 | `InjectiveLinearMapCount.lean`, `CentralizerCount.lean` |
| 3.2, 3.6 | `CentralizerCount.lean` |
| 3.3–3.4 | `CycleIndicator.lean` |
| 3.5 | `Diagonalizable.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  §1.10 (Props 1.10.1, 1.10.2, 1.10.12, 1.10.15; Thms 1.10.4, 1.10.7; Lemmas 1.10.5, 1.10.9,
  1.10.14; Cors 1.10.6, 1.10.10, 1.10.11; equations (1.101)–(1.117)); §1.7, Prop 1.7.2; §1.8,
  Prop 1.8.6.
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
- J. A. Green, *The characters of the finite general linear groups*, Trans. Amer. Math. Soc. 80
  (1955), 402–447, §1.
- J. P. S. Kung, *The cycle index of linear transformations*, Linear Algebra Appl. 36 (1981),
  141–155. <!-- UNVERIFIED: volume and pages cited from memory. -->
- R. Stong, *Some asymptotic results on finite vector spaces*, Adv. in Appl. Math. 9 (1988),
  167–199. <!-- UNVERIFIED: volume and pages cited from memory. -->
- P. Hall, *A partition formula connected with Abelian groups*, Comment. Math. Helv. 11 (1938),
  126–129. <!-- UNVERIFIED: volume and pages cited from memory. -->
- C. Hillar, D. Rhea, *Automorphisms of finite abelian groups*, Amer. Math. Monthly 114 (2007),
  917–923.
- N. J. Fine, I. N. Herstein, *The probability that a matrix be nilpotent*, Illinois J. Math. 2
  (1958), 499–504.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press,
  1995. Chapter II, §1 (automorphisms of finite modules over a discrete valuation ring) and
  Chapter IV, §2 (conjugacy classes of `GL_n(𝔽_q)`). <!-- UNVERIFIED: section numbers. -->
