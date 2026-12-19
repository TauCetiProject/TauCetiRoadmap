# Roadmap: Hermite–Korkine–Zolotarev and slide-reduced bases

**Summary.** A lattice basis here is a linearly independent family `b_0, …, b_{n−1}` in a real
inner product space, its lattice `L` is the set of integer combinations, `b*_i` are its
Gram–Schmidt vectors, and `γ_k` is Hermite's constant of rank `k` (the supremum of
`λ_1(M)² / covol(M)^{2/k}` over lattices `M` of rank `k`). The roadmap builds two reduction
notions, Hermite–Korkine–Zolotarev reduction and Gama and Nguyen's slide reduction, and proves the
inequalities that make them useful.

A basis is Hermite–Korkine–Zolotarev (HKZ) reduced when it is size-reduced and each `b*_i` is a
shortest nonzero vector of the lattice obtained by projecting `L` orthogonally to
`b_0, …, b_{i−1}`. Every lattice spanned by finitely many independent vectors has such a basis, and its vectors approximate the successive
minima within a factor that grows linearly in the index: for a basis of a full-rank lattice,
`4/(i+4) · λ_i² ≤ ‖b_i‖² ≤ (i+4)/4 · λ_i²` for every `i`, counting from `0`. Schnorr's bound
controls the whole Gram–Schmidt profile by Hermite constants.

A basis is slide-reduced with block size `k` and slack `1 + ε` when it is size-reduced, every block of `k` consecutive projected vectors starting at a
multiple of `k` has its first Gram–Schmidt vector shortest in the block's lattice, and for every
block shifted by one the reciprocal of its last Gram–Schmidt norm is at most `1 + ε` times the
length of a shortest nonzero vector of the block's dual lattice; such a block forces `ε ≥ 0`. When
`k ≥ 2` divides the rank `n`, the first vector satisfies Gama and Nguyen's algorithmic form of
Mordell's inequality,
`‖b_0‖ ≤ γ_k^{(n−1)/(2(k−1))} (1+ε)^{(n−k)/(2(k−1))} covol(L)^{1/n}`, and is within the factor
`((1+ε) γ_k)^{(n−k)/(k−1)}` of the shortest nonzero vector of `L`.

The Hermite constant, its finiteness through Hermite's inequality, and Mordell's inequality are
LatticePackingsAndPerfectForms Layers 1–2. The setting of independent families is that of
GeometryOfNumbersAndQuadraticArithmetic Layer 5. Positive definite forms and their minima,
Gram–Schmidt coefficients, LLL reduction and its approximation factor, the Euclidean unit ball and
successive minima are Tau Ceti's. Everything is a statement about reduced bases; no algorithm
is specified.

Layer 1 shows that projected blocks keep their Gram–Schmidt vectors, bounds the shortest vector of
a family and of its dual by Hermite's constant, and identifies the Gram–Schmidt vectors of the
reversed dual basis. Layer 2 treats HKZ bases: existence, the successive-minima bounds and
Schnorr's profile bound. Layer 3 treats slide-reduced bases: the two local inequalities, the
Hermite and approximation factors, and the fact that HKZ bases are slide-reduced for block size 2.

## Conventions

- `E` is a real inner product space, not assumed finite-dimensional except in 2.2, where
  successive minima need a full-rank lattice. A basis is `b : Fin n → E`; indices run from `0`.
  `L(b)` is `span ℤ (range b)`. `b*_i` is Mathlib's `gramSchmidt ℝ b i`, and `μ_{ij}` is
  Tau Ceti's `InnerProductSpace.lllCoefficient b i j = ⟪b_i, b*_j⟫ / ‖b*_j‖²`.
- `π_i` (`basisProj b i`) is the orthogonal projection onto the orthogonal complement of the real
  span of `b_0, …, b_{i−1}`; `π_0` is the identity. For `i + m ≤ n` the projected block
  `B[i, i+m)` (`projBlock b i m h`) is the family `π_i b_i, …, π_i b_{i+m−1}`.
- Size-reduced means `|μ_{ij}| ≤ 1/2` for all `j < i`.
- `γ_k` is `hermiteConstant k`, the constant of LatticePackingsAndPerfectForms 2.1: `1` for
  `k = 0`, and otherwise the supremum over positive definite real `k × k` matrices `A` (Tau Ceti's
  `TauCeti.PosDefForm k`) of the Hermite invariant `hermite A = min A / (det A)^{1/k}` of
  LatticePackingsAndPerfectForms 1.5. Here `min A` is Tau Ceti's `TauCeti.PosDefForm.minimum`, the
  infimum of `xᵀAx` over nonzero integer vectors `x`, which is the `min` of
  LatticePackingsAndPerfectForms 1.1. It is a squared-length constant: `γ_2 = 2/√3`, `γ_2² = 4/3`,
  `γ_3³ = 2`, `γ_4⁴ = 4` (LatticePackingsAndPerfectForms 2.3, 4.10). Exponents are real powers.
- The Euclidean unit ball of a finite-dimensional `E`, as a convex body, is Tau Ceti's
  `ConvexBody.closedUnitBall E`.
- The dual lattice of a linearly independent family `c` is the set of `w` in the real span of `c`
  with every `⟪w, c_j⟫` an integer. Its nonzero vectors are the `w` with `w ≠ 0`.
- The covolume of `L(b)` is `∏_i ‖b*_i‖`, the square root of the Gram determinant (proved in the
  route of 1.2); statements write the product.
- In Layer 3 the slack `ε` is any real number; the sources assume `ε ≥ 0`. A slide-reduced basis
  that has a dual block `B[j+1, j+k+1)` has `ε ≥ 0`: the vector `b*_{j+k}/‖b*_{j+k}‖²` lies in
  the real span of the block, is orthogonal to `π_{j+1} b_i` for `j < i < j+k` and pairs to `1`
  with `π_{j+1} b_{j+k}`, so it is a nonzero vector of the block's dual lattice, and the dual
  condition at it reads `1 ≤ 1 + ε`. So in 3.1, 3.2 and 3.4 with `n > k`, and in 3.3 with
  `n ≥ 2k`, one may assume `ε ≥ 0`.

## Layer 1: Projected blocks, Hermite's bound and the reversed dual basis

### 1.0 Projected blocks

Define `basisProj b i` as the orthogonal projection `π_i` of `E` onto the orthogonal complement of
the real span of `b_j`, `j < i`, and `projBlock b i m h` as the family `l ↦ π_i b_{i+l}` for
`i + m ≤ n` (Nguyen, §1.9.3, p. 43, the notation `B_{[i,j]}`; ALNS20, §2.2).

- `π_i` is the identity for `i = 0` and kills `b_j` for `j < i`; `π_i b_i = b*_i`.
- `B[0, m)` is the first `m` vectors of `b`; `B[i, i+1)` is the single vector `b*_i`.

**Checks.**

- For `b = ((2,0), (1,2))`, `π_1 b_1 = (0, 2) = b*_1`, and `B[1,2)` is `((0,2))`.

### 1.1 Gram–Schmidt vectors of a projected block

Prove `gramSchmidt_projBlock`: for every family `b : Fin n → E`, every `i + m ≤ n` and every
`l < m`, the `l`-th Gram–Schmidt vector of `B[i, i+m)` is `b*_{i+l}`. No independence is assumed.
(Proved here; the block notation is Nguyen's, §1.9.3, p. 43.)
Route: Mathlib's `gramSchmidt_def` and `span_gramSchmidt_Iio` give
`gramSchmidt f l = f_l − P_l f_l`, with `P_l` the orthogonal projection onto the real span of
`f_j`, `j < l`, also when some `f_j` vanish (the sum of projections onto mutually orthogonal
Gram–Schmidt vectors, zero ones contributing zero, is the projection onto their span). Write
`V_i` for the span of `b_j`, `j < i`. The span `W` of `π_i b_{i+j}`, `j < l`, lies in `V_iᗮ`, and
`V_i ⊕ W` is the span of `b_j`, `j < i + l`, an orthogonal sum. Hence the projection onto that span
is `P_{V_i} + P_W`, and `π_i b_{i+l} − P_W π_i b_{i+l} = b_{i+l} − P_{V_i} b_{i+l} − P_W b_{i+l}`,
using `P_W P_{V_i} = 0`; the right side is `b*_{i+l}`.
*Needs:* 1.0; Mathlib `InnerProductSpace.gramSchmidt_def`, `InnerProductSpace.span_gramSchmidt_Iio`,
`InnerProductSpace.gramSchmidt_orthogonal`, `Submodule.starProjection`.

**Checks.**

- For the dependent family `((1,0), (1,0), (0,1))` and `i = 1`, the block `B[1,3)` is
  `((0,0), (0,1))` with Gram–Schmidt vectors `(0,0), (0,1)`, which are `b*_1, b*_2`.

### 1.2 Hermite's bound for a family

Prove `exists_sq_norm_le_hermiteConstant`: if `c : Fin k → E` is linearly independent and
`k ≥ 1`, some nonzero `v ∈ L(c)` has `‖v‖² ≤ γ_k (∏_i ‖c*_i‖²)^{1/k}`.
(Nguyen, §1.2.9, (1.11), p. 12, for the covolume as the product of Gram–Schmidt norms.) This is a
bridge rather than a new theorem: it transports the definition of `γ_k` for forms in
LatticePackingsAndPerfectForms 1.5 and 2.1 to families of vectors.
Route (proved here): the Gram matrix `A` of `c` is positive definite
(`Matrix.posDef_gram_of_linearIndependent`), and `xᵀAx = ‖Σ_j x_j c_j‖²`. As `k ≥ 1`, Tau Ceti's
`TauCeti.PosDefForm.exists_eval_eq_minimum` gives an integer `x ≠ 0` with `xᵀAx = min A`; put
`v = Σ x_j c_j`, nonzero by independence. By LatticePackingsAndPerfectForms 1.8
(`hermite_le_pow`, stated with that roadmap's `min`, which is `min A`) the Hermite invariants of
rank `k` are bounded above, so `hermite A ≤ γ_k` by `le_csSup`, that is
`‖v‖² ≤ γ_k (det A)^{1/k}`. Finally `det A = ∏ ‖c*_i‖²`: with `u_i = c*_i / ‖c*_i‖` (nonzero by
`gramSchmidt_ne_zero`), an orthonormal basis of the span of `c`, `A = MᵀM` for
`M_{ij} = ⟪u_i, c_j⟫`, which is upper triangular (`gramSchmidt_inv_triangular`) with diagonal
`⟪u_i, c_i⟫ = ‖c*_i‖`, because `c_i − c*_i` lies in the span of the `c*_j`, `j < i`.
*Needs:* LatticePackingsAndPerfectForms 1.5, 1.8, 2.1; Tau Ceti
`TauCeti.PosDefForm.exists_eval_eq_minimum`; Mathlib `Matrix.posDef_gram_of_linearIndependent`,
`InnerProductSpace.gramSchmidt_ne_zero`, `InnerProductSpace.gramSchmidt_inv_triangular`,
`Matrix.det_of_isUpperTriangular`, `le_csSup`.

**Checks.**

- For `c = ((1,0), (1/2, √3/2))` (the hexagonal lattice) the product of the `‖c*_i‖²` is `3/4`, and
  `‖c_0‖² = 1 = γ_2 · (3/4)^{1/2}`: equality.
- For `k = 0` the integer span is `{0}`, so the hypothesis `k ≥ 1` is needed.

### 1.3 The reversed dual basis

Prove `gramSchmidt_dual_rev`: let `c : Fin k → E` be linearly independent and `d : Fin k → E` lie
in the real span of `c` with `⟪d_i, c_j⟫ = 1` for `i = j` and `0` otherwise. Then the Gram–Schmidt
vectors of the reversed family `d_{k−1}, …, d_0` are
`(d∘rev)*_l = c*_{k−1−l} / ‖c*_{k−1−l}‖²`; in particular `‖(d∘rev)*_l‖ = 1/‖c*_{k−1−l}‖`.
(GPV08, Lemma 2.2, p. 9, which prints the right side with the index `i` in place of `n−i+1`; the
Check below shows that the reversed index is the correct one; Nguyen, §1.2.9, p. 13, last
paragraph.)
Route (proved here): write `V` for the span of `c` and `W_m` for the span of the last `m` vectors
`c*_{k−m}, …, c*_{k−1}`, which is `V ∩ (span c_{<k−m})ᗮ`. The vectors `d_{k−1}, …, d_{k−m}` are
orthogonal to `c_j` for `j < k − m`, lie in `V`, and are independent (pair with `c`), so they span
the `m`-dimensional `W_m`. By the formula of 1.1, `(d∘rev)*_l` is the component of `d_{k−1−l}` (a
vector of `W_{l+1} = W_l ⊕ ℝ c*_{k−1−l}`) orthogonal to `W_l`, namely
`⟪d_{k−1−l}, c*_{k−1−l}⟫ / ‖c*_{k−1−l}‖² · c*_{k−1−l}`. Finally `⟪d_i, c*_i⟫ = 1`, because
`c_i − c*_i` lies in the span of the `c_j`, `j < i`, on which `d_i` vanishes.
*Needs:* Mathlib `InnerProductSpace.gramSchmidt_def`, `InnerProductSpace.span_gramSchmidt_Iio`,
`InnerProductSpace.gramSchmidt_orthogonal`, `Fin.rev`.

**Checks.**

- For `c = ((1,0), (1,2))`: `c* = ((1,0), (0,2))`, the dual family is `d_0 = (1, −1/2)`,
  `d_1 = (0, 1/2)`, and the reversed family `(d_1, d_0)` has Gram–Schmidt vectors `(0, 1/2)` and
  `(1, 0)`, which are `c*_1/4` and `c*_0/1`. The unreversed index would give `c*_0 = (1,0)` first,
  which differs.

### 1.4 Hermite's bound for the dual

Prove `exists_dual_sq_norm_le_hermiteConstant`: if `c : Fin k → E` is linearly independent and
`k ≥ 1`, its dual lattice has a nonzero vector `w` with `‖w‖² · (∏_i ‖c*_i‖²)^{1/k} ≤ γ_k`.
(Nguyen, §1.9.2, proof of Lemma 10, p. 41, the step from (1.36); the dual of a rank-`k` lattice has
covolume `1/covol`.)
Route (proved here): let `G` be the Gram matrix of `c` (invertible by 1.2's route) and
`d_i = Σ_j (G⁻¹)_{ij} c_j`; then `d_i` lies in the span of `c` and `⟪d_i, c_l⟫ = δ_{il}`, so `d` is
linearly independent and every vector of `L(d)` is in the dual lattice. Apply 1.2 to `d∘rev`, whose
squared Gram–Schmidt norms are `‖c*_{k−1−l}‖^{−2}` by 1.3; reindexing by `Fin.revPerm`, the product
is `(∏ ‖c*_i‖²)^{−1}`, and multiplying through by its `1/k`-th power gives the claim.
*Needs:* 1.2, 1.3; Mathlib `Matrix.gram`, `Matrix.inv`, `Fin.revPerm`, `Real.rpow` arithmetic.

**Checks.**

- For `c = ((1,0), (0,2))` the dual lattice is `ℤ × (1/2)ℤ` with shortest vector of squared length
  `1/4`, and `(1/4) · (1·4)^{1/2} = 1/2 ≤ γ_2`.

### Examples

For the hexagonal family of 1.2 the dual lattice is again hexagonal, scaled by `2/√3`: its shortest
squared length is `4/3`, and `(4/3) · (3/4)^{1/2} = 2/√3 = γ_2`, so 1.4 is an equality there.

### Dependencies

1.1: 1.0, Mathlib Gram–Schmidt. 1.2: LatticePackingsAndPerfectForms 1.5, 1.8, 2.1; Tau Ceti
minima of forms; Mathlib Gram matrices. 1.3: Mathlib Gram–Schmidt. 1.4: 1.2, 1.3.

## Layer 2: Hermite–Korkine–Zolotarev reduced bases

### 2.0 HKZ-reduced bases

Define `IsHKZReduced b`: `b` is linearly independent, size-reduced, and for every `i` and every
`v ∈ L(b)` with `π_i v ≠ 0`, `‖b*_i‖ ≤ ‖π_i v‖`; that is, `b*_i` is a shortest nonzero vector of the
projected lattice `π_i(L)` (Nguyen, Definition 16, p. 19). Equivalently (HS07, §2) `b` is
size-reduced, `b_0` is a shortest vector of `L` and the projection of `b_1, …, b_{n−1}` orthogonally
to `b_0` is HKZ.

- If `b` is HKZ-reduced, so is every projected block `B[i, j)` (Nguyen, p. 19).

**Checks.**

- The basis `((1,0), (1/2, 1))` is HKZ-reduced. The basis `((2,0,0), (0,2,0), (1,1,1))` is
  size-reduced but not HKZ-reduced: `(1,1,1)` has squared length `3 < 4 = ‖b_0‖²`.

### 2.1 Existence

Prove `exists_isHKZReduced`: every linearly independent `b : Fin n → E` has an HKZ-reduced `c` with
`L(c) = L(b)`. (Nguyen, §1.8.3, p. 36: an exact shortest-vector routine yields an HKZ-reduced basis;
here the statement is existence.)
Route (proved here), by induction on `n`; `n = 0` is trivial. The squared lengths of `L(b)` are the
values `xᵀAx` of the Gram form `A`, positive definite by independence, so by Tau Ceti's
`TauCeti.PosDefForm.exists_eval_eq_minimum` a shortest nonzero `v = Σ x_j b_j` exists. Its
coefficient vector is primitive (else `v / g` is shorter), so by Bézout some integer functional
on `L(b)` takes the value `1` at `v`, and Tau Ceti's `Module.Basis.exists_basis_eq_iff` (with
`i = 0`) gives a basis `c'` of `L(b)` with `c'_0 = v`. The
block `B'[1, n)` of `c'` is linearly independent; by induction its lattice has an HKZ basis `e`,
`e = T · B'[1, n)` for an integer unimodular `T`. Put `c_0 = v` and `c_{l+1} = Σ_m T_{lm} c'_{m+1}`;
then `π_1 c_{l+1} = e_l`, and by 1.1 and `π_{l+1} = π^e_l ∘ π_1` (the span of `c_0, …, c_l` is
`ℝ v ⊕` the span of `e_0, …, e_{l−1}`), the HKZ conditions of `c` at `i ≥ 1` are those of `e`, and at
`i = 0` it is the choice of `v`. Finally size-reduce: for `i` from `n−1` down and `j` from `i−1` down
to `0`, subtract `round(μ_{ij}) c_j` from `c_i`. Adding to `c_i` a vector of the span of `c_{<i}`
changes neither the Gram–Schmidt vectors nor the projections `π_i`, so the HKZ conditions and the
lattice are kept, and afterwards `|μ_{ij}| ≤ 1/2`.
*Needs:* 1.0, 1.1, 2.0; Tau Ceti `TauCeti.PosDefForm.exists_eval_eq_minimum`,
`Module.Basis.exists_basis_eq_iff`; Mathlib `Matrix.posDef_gram_of_linearIndependent`, `Int.gcd`
Bézout, `round`.

**Checks.**

- The lattice `ℤ²` with basis `((1,0), (3,1))` has the HKZ basis `((1,0), (0,1))`.

### 2.2 The successive-minima bounds

Prove `IsHKZReduced.sq_norm_bounds`: if `E` is finite-dimensional, `b : Fin (dim E) → E` is
HKZ-reduced, and `λ_i` are the successive minima of `L(b)` for the Euclidean unit ball (Tau Ceti's
`ZLattice.successiveMin` for `ConvexBody.closedUnitBall E`, from `0`), then for every `i`,
`4/(i+4) · λ_i² ≤ ‖b_i‖² ≤ (i+4)/4 · λ_i²`.
(Nguyen, Theorem 6, p. 19, which states `4/(i+3) ≤ ‖b_i‖²/λ_i² ≤ (i+3)/4` counting from `1`, and
gives the proof below, the upper bound attributed to Mahler and the lower to Lagarias–Lenstra–
Schnorr.)
Route: `b` is a basis of `E`, so `L(b)` is a discrete full lattice (Mathlib's instances for
`span ℤ (range b)` of a basis; `basisOfLinearIndependentOfCardEqFinrank`), and the gauge of the
unit ball is the norm (`gauge_closedBall`). Size reduction gives
`‖b_j‖² = ‖b*_j‖² + Σ_{l<j} μ_{jl}² ‖b*_l‖² ≤ ‖b*_j‖² + (1/4) Σ_{l<j} ‖b*_l‖²`.
Upper bound: for `l ≤ i`, Tau Ceti's `exists_linearIndependent_gauge_eq_successiveMin` gives `l + 1`
independent lattice vectors of norms `λ_0, …, λ_l`; one of them is not in the span of `b_{<l}`, so
its projection is nonzero and HKZ gives `‖b*_l‖ ≤ λ_l ≤ λ_i` (`monotone_successiveMin`). Hence
`‖b_i‖² ≤ (1 + i/4) λ_i²`. Lower bound: for `l ≤ i`, `π_l b_i ≠ 0`, so HKZ gives
`‖b*_l‖ ≤ ‖π_l b_i‖ ≤ ‖b_i‖`, and the display gives `‖b_j‖² ≤ (1 + j/4) ‖b_i‖² ≤ (i+4)/4 ‖b_i‖²` for
`j ≤ i`. The `i + 1` independent vectors `b_0, …, b_i` then give
`λ_i² ≤ (i+4)/4 · ‖b_i‖²` by `successiveMin_le`.
*Needs:* 2.0; Tau Ceti `InnerProductSpace.lllCoefficient`, `ConvexBody.closedUnitBall`,
`ZLattice.successiveMin`, `ZLattice.successiveMin_le`,
`ZLattice.exists_linearIndependent_gauge_eq_successiveMin`, `ZLattice.monotone_successiveMin`;
Mathlib `gauge_closedBall`, `basisOfLinearIndependentOfCardEqFinrank`.

**Checks.**

- The HKZ basis `((2,0,0), (1,2,0), (1,1,2))` has squared lengths `4, 5, 6` and squared successive
  minima `4, 5, 5`: `‖b_2‖² = 6 > 5 = λ_2²`, within the factor `6/4`. An HKZ basis need not attain
  the successive minima.
- The HKZ basis `((1,0), (1/2,1))` has `‖b_1‖² = 5/4 = λ_1²`; the factor `(1+4)/4` at `i = 1` is not
  reached here, and with factor `1` in place of `(i+4)/4` the upper bound fails for the first Check.

### 2.3 Schnorr's bound on the Gram–Schmidt profile

Prove `IsHKZReduced.prod_gramSchmidt_le`: if `b` is HKZ-reduced of rank `n` and `1 ≤ k < n`, then
`(∏_{i<k} ‖b*_i‖)^{1/k} ≤ Γ_n(k)^{n/k} · (∏_{i≥k} ‖b*_i‖)^{1/(n−k)}` with
`Γ_n(k) = ∏_{i=n−k}^{n−1} γ_{i+1}^{1/(2i)}`.
(HS07, Definition 2, p. 10, and Lemma 4, p. 11, with its proof in the appendix, pp. 16–17;
HS07 calls it an averaged version of Schnorr 1987, Lemma 4.)
Route: first, for every `j`, HKZ and 1.2 applied to the block `B[j, n)` (Gram–Schmidt vectors
`b*_j, …, b*_{n−1}` by 1.1, lattice inside `π_j(L)`) give
`‖b*_j‖² ≤ γ_{n−j} (∏_{l≥j} ‖b*_l‖²)^{1/(n−j)}`. In logarithms, with `x_j = log ‖b*_j‖`,
`h_m = (1/2) log γ_m` (well defined: `γ_m ≥ 1` by `le_csSup` and LatticePackingsAndPerfectForms
1.8, because the identity form has minimum `1` (Tau Ceti's `TauCeti.PosDefForm.minimum_one`) and
`det = 1`), `A_k` the mean of `x_0, …, x_{k−1}`, `B_k` the mean of
`x_k, …, x_{n−1}` and `Φ_k = Σ_{i=n−k}^{n−1} h_{i+1}/i`, this reads
`(n−j−1) x_j ≤ (n−j) h_{n−j} + Σ_{l>j} x_l`, and the claim is `A_k − B_k ≤ (n/k) Φ_k`. For `k = 1`
it is the case `j = 0`. If it holds for `k` and `k + 1 < n`, then using `k A_k ≤ k B_k + n Φ_k`,
`(n−k) B_k = x_k + (n−k−1) B_{k+1}` and the case `j = k`,
`(k+1)(A_{k+1} − B_{k+1}) ≤ (n/(n−k)) (x_k − B_{k+1}) + n Φ_k ≤ n (h_{n−k}/(n−k−1) + Φ_k) = n Φ_{k+1}`.
*Needs:* 1.1, 1.2, 2.0; LatticePackingsAndPerfectForms 1.8, 2.1; Tau Ceti
`TauCeti.PosDefForm.minimum_one`; Mathlib `Real.rpow`, `Real.log`.

**Checks.**

- `k = 1`, `n = 2`: `Γ_2(1)² = γ_2`, and the claim is `‖b*_0‖ ≤ γ_2 ‖b*_1‖`. For the hexagonal
  basis `‖b*_0‖ = 1`, `‖b*_1‖ = √3/2` and `γ_2 · √3/2 = 1`: equality.

### Examples

The basis `((1,0), (1/2, √3/2))` of the hexagonal lattice is HKZ-reduced; it attains 2.3 and the
equality case of 1.2. Every basis of rank one is HKZ-reduced.

### Dependencies

2.1: 1.0, 1.1, 2.0; Tau Ceti minima of forms and primitive vectors. 2.2: 2.0; Tau Ceti
Gram–Schmidt coefficients, the unit ball and successive minima. 2.3: 1.1, 1.2, 2.0;
LatticePackingsAndPerfectForms 1.8, 2.1; Tau Ceti minima of forms.

## Layer 3: Slide-reduced bases

### 3.0 Slide-reduced bases

Define `IsSlideReduced k ε b`: `b` is linearly independent and size-reduced, and for every
`j < n` that is a multiple of `k`:

- primal condition: if `j + k ≤ n`, `‖b*_j‖ ≤ ‖v‖` for every nonzero `v` in the lattice of the
  block `B[j, j+k)`;
- dual condition: if `j + k < n`, `1 ≤ (1+ε) ‖b*_{j+k}‖ ‖w‖` for every nonzero `w` in the dual
  lattice of the block `B[j+1, j+k+1)`.

This is Nguyen's block-Mordell reduction (Definition 19, p. 43, conditions (1.44) and (1.45)),
the reduction of Gama–Nguyen's slide algorithm; ALNS20 (§4, footnote 5, p. 13) records that
shortest-vector primal blocks suffice where Gama and Nguyen ask for HKZ-reduced ones. The last Gram–Schmidt vector of the dual block is
`b*_{j+k}` by 1.1.

**Checks.**

- With `k = 1` every condition is trivial: the lattice of `B[j, j+1)` is `ℤ b*_j`, and the dual
  lattice of `B[j+1, j+2)` is `ℤ b*_{j+1}/‖b*_{j+1}‖²`, so the dual condition reads `1 ≤ (1+ε) |z|`
  for nonzero integers `z`. Thus `((2,0), (0,1))` is slide-reduced with `k = 1`, `ε = 0`, although
  `‖b*_0‖ = 2 > 1 = ‖b*_1‖`. This is why Layer 3 assumes `k ≥ 2`.

### 3.1 The primal–dual inequality

Prove `IsSlideReduced.norm_gramSchmidt_le`: if `b` is slide-reduced with block size `k ≥ 2`, `j` is
a multiple of `k` and `j + k < n`, then `‖b*_j‖ ≤ ((1+ε) γ_k)^{k/(k−1)} ‖b*_{j+k}‖`.
(Nguyen, Lemma 10 (1.39), p. 40, and Lemma 11 (1.48), p. 44.)
Route: a dual block exists, so `ε ≥ 0` (Conventions). The primal block `B[j, j+k)` has Gram–Schmidt norms `‖b*_j‖, …, ‖b*_{j+k−1}‖` (1.1);
1.2 and the primal condition give `‖b*_j‖^{k−1} ≤ γ_k^{k/2} ∏_{j<i<j+k} ‖b*_i‖`. The dual block
`B[j+1, j+k+1)` has Gram–Schmidt norms `‖b*_{j+1}‖, …, ‖b*_{j+k}‖`; 1.4 and the dual condition give
`∏_{j<i≤j+k} ‖b*_i‖ ≤ ((1+ε)√γ_k)^k ‖b*_{j+k}‖^k`, so
`∏_{j<i<j+k} ‖b*_i‖ ≤ ((1+ε)√γ_k)^k ‖b*_{j+k}‖^{k−1}`. Multiply and take `(k−1)`-th roots.
*Needs:* 1.1, 1.2, 1.4, 3.0.

**Checks.**

- The hypothesis `k ≥ 2` is needed: the `k = 1` example of 3.0 has `‖b*_0‖ = 2`, while the right
  side with the real exponent `1/0 = 0` is `‖b*_1‖ = 1`.

### 3.2 The half-volume inequality

Prove `IsSlideReduced.prod_gramSchmidt_le`: if `b` is slide-reduced with block size `k ≥ 2`, `j` is
a multiple of `k` and `j + 2k ≤ n`, then
`∏_{j≤i<j+k} ‖b*_i‖ ≤ ((1+ε) γ_k)^{k²/(k−1)} ∏_{j+k≤i<j+2k} ‖b*_i‖`.
(Nguyen, Theorem 12 (1.41), p. 42, and Lemma 11 (1.49), p. 44.)
Route: as in 3.1, `ε ≥ 0`. The numerator is at most
`‖b*_{j+k}‖^k ((1+ε)γ_k)^{k/(k−1)} ((1+ε)√γ_k)^k` by 3.1 and the dual inequality of 3.1's route.
The primal condition at `j + k` with 1.2 gives `‖b*_{j+k}‖^{k−1} ≤ γ_k^{k/2} ∏_{j+k<i<j+2k} ‖b*_i‖`,
so the denominator is at least `‖b*_{j+k}‖^k / γ_k^{k/2}`. Divide; the exponents add to
`k/(k−1) + k = k²/(k−1)`.
*Needs:* 1.1, 1.2, 1.4, 3.0, 3.1.

### 3.3 The Hermite factor

Prove `IsSlideReduced.norm_le_covolume`: if `b` is slide-reduced with block size `k ≥ 2` and `k`
divides `n ≥ 1`, then
`‖b_0‖ ≤ γ_k^{(n−1)/(2(k−1))} (1+ε)^{(n−k)/(2(k−1))} (∏_i ‖b*_i‖)^{1/n}`.
(Nguyen, Theorem 13 (1.50), pp. 44–45; Gama–Nguyen 2008, via Nguyen's §1.9.)
Route: if `n = k` this is 1.2 for the single primal block (`b_0 = b*_0`, exponents `1/2` and `0`).
Otherwise `n ≥ 2k`, a dual block exists, and `ε ≥ 0` as in 3.1. Put `p = n/k`,
`S_q = ∏_{qk≤i<(q+1)k} ‖b*_i‖` and `C = ((1+ε)γ_k)^{k²/(k−1)}`. By 3.2, `S_q ≤ C S_{q+1}`, so
`S_0 ≤ C^q S_q` and `S_0^p ≤ C^{p(p−1)/2} ∏_q S_q`, that is `S_0 ≤ C^{(p−1)/2} (∏_i ‖b*_i‖)^{1/p}`. The
primal condition at `0` with 1.2 gives `‖b_0‖ ≤ √γ_k S_0^{1/k}`. Collect exponents:
`γ_k^{1/2 + (n−k)/(2(k−1))} = γ_k^{(n−1)/(2(k−1))}` and `(1+ε)^{(n−k)/(2(k−1))}`.
*Needs:* 1.2, 3.0, 3.2.

**Checks.**

- For `n = k = 2` the bound is `‖b_0‖ ≤ γ_2^{1/2} (‖b*_0‖‖b*_1‖)^{1/2}`; for the hexagonal basis
  both sides are `1`.

### 3.4 The approximation factor

Prove `IsSlideReduced.norm_le_norm`: if `b` is slide-reduced with block size `k ≥ 2` and `k`
divides `n ≥ 1`, then `‖b_0‖ ≤ ((1+ε) γ_k)^{(n−k)/(k−1)} ‖v‖` for every nonzero `v ∈ L(b)`.
(Nguyen, Theorem 13 (1.51), pp. 44–45, for `ε ≥ 0`; Gama–Nguyen 2008.)
Route: if `n = k` the factor is `1` for every `ε`; otherwise a dual block exists and `ε ≥ 0`
(Conventions). Write `v = Σ_{i<m} a_i b_i` with `a_{m−1} ≠ 0` and `q = ⌊(m−1)/k⌋`. Then `π_{qk} v` is a
nonzero vector of the lattice of the primal block `B[qk, qk+k)` (its coefficient on
`π_{qk} b_{m−1}` is `a_{m−1}`), so `‖b*_{qk}‖ ≤ ‖π_{qk} v‖ ≤ ‖v‖`. If `q = 0` this is the claim,
the factor being at least `1` (`γ_k ≥ 1` as in the route of 2.3, and `1 + ε ≥ 1`). Otherwise 3.1
applied `q` times gives `‖b_0‖ ≤ ((1+ε)γ_k)^{qk/(k−1)} ‖b*_{qk}‖`, with `qk ≤ n − k`.
*Needs:* 1.0, 1.1, 3.0, 3.1; LatticePackingsAndPerfectForms 1.8, 2.1; Tau Ceti
`TauCeti.PosDefForm.minimum_one`.

**Checks.**

- For `n = k` the factor is `1` and `b_0` is a shortest vector of `L`.

### 3.5 HKZ bases are slide-reduced for block size two

Prove `IsHKZReduced.isSlideReduced_two`: every HKZ-reduced basis is slide-reduced with `k = 2` and
`ε = 0`. (Proved here.)
Route: independence and size reduction are shared. Primal: `b*_j` lies in the lattice of
`B[j, j+2)`, which is inside `π_j(L)`, where `b*_j` is shortest. Dual: the block `B[j+1, j+3)` is a
pair `c = (c_0, c_1)` with `c*_0 = b*_{j+1}`, `c*_1 = b*_{j+2}` (1.1), spanning a plane `P`. Its dual
lattice is `L(d)` for the dual family `d` of 1.4's route: a vector `w ∈ P` with integer pairings is
`Σ_l ⟪w, c_l⟫ d_l`. With `u_l = c*_l/‖c*_l‖` and `ρ(α u_0 + β u_1) = −β u_0 + α u_1`, the
rotation of `P` by a right angle, `⟪ρx, y⟫ = det(x, y)` in the basis `u` for `x, y ∈ P`, and
`det(c_0, c_1) = D := ‖c*_0‖ ‖c*_1‖`. Hence `ρ c_0 / D` and `ρ c_1 / D` have integer pairings with
`c`, so `ρ c / D = T d` for an integer matrix `T`. Gram determinants give
`det(T)² · D⁻² = D⁻²` (1.2's route and 1.3), so `T` is unimodular and the dual lattice is
`ρ(L(c))/D`. Its nonzero vectors have length at least `λ_1(L(c))/D = ‖c*_0‖/D = 1/‖b*_{j+2}‖`,
because `b*_{j+1}` is shortest in `π_{j+1}(L) ⊇ L(c)`. That is the dual condition with `ε = 0`.
*Needs:* 1.1, 1.2 (route: Gram determinant), 1.3, 2.0, 3.0; Mathlib orthonormal families and
`Matrix.det`.

### Examples

By 2.1 and 3.5 every lattice of even rank has a slide-reduced basis with `k = 2` and `ε = 0`; 3.4
then gives `‖b_0‖ ≤ γ_2^{n−2} λ_1 = (4/3)^{(n−2)/2} λ_1`. The basis `((2,0,0,0), (1,2,0,0),
(0,0,2,0), (0,0,1,2))` is HKZ-reduced, hence slide-reduced with `k = 2`, `ε = 0`.

### Dependencies

3.1: 1.1, 1.2, 1.4, 3.0. 3.2: 1.1, 1.2, 1.4, 3.0, 3.1. 3.3: 1.2, 3.0, 3.2. 3.4: 1.0, 1.1, 3.0, 3.1;
LatticePackingsAndPerfectForms 1.8, 2.1; Tau Ceti minima of forms. 3.5: 1.1, 1.2, 1.3, 2.0, 3.0.

## Scope and ownership

This roadmap owns projected blocks of a lattice basis, HKZ-reduced bases and slide-reduced bases,
and the statements of Layers 1–3.

Owned elsewhere and used here:

- Hermite's constant, Hermite's inequality, the values `γ_2, γ_3, γ_4` and Mordell's inequality
  `γ_n^{n−2} ≤ γ_{n−1}^{n−1}`: LatticePackingsAndPerfectForms 1.8, 2.1, 2.3 and 4.10. Its Layer 4
  "Korkine–Zolotarev" items are the bound on minimal vectors of perfect forms and the rank-four
  classification, not KZ reduction. Its Hermite invariant (1.5) and Hermite constant (2.1) are
  restated here as `hermite` and `hermiteConstant`, on Tau Ceti's minimum of a form, which is its
  `min` (1.1).
- Lattice bases as independent families in an inner product space:
  GeometryOfNumbersAndQuadraticArithmetic 5.1. Lower bounds for distances to a lattice from an
  LLL-reduced basis are EffectiveDiophantineMethods 1.2.
- Already in the libraries: positive definite forms and their minima (Tau Ceti's
  `TauCeti.PosDefForm` and `TauCeti.PosDefForm.minimum`), Gram–Schmidt coefficients and
  LLL-reduced families at `δ = 3/4` (Tau Ceti's `InnerProductSpace.lllCoefficient` and
  `InnerProductSpace.IsLLLReduced`), with the decay `‖b*_j‖² ≤ 2^{i−j} ‖b*_i‖²` for `j ≤ i`
  (`InnerProductSpace.IsLLLReduced.norm_gramSchmidt_sq_le_two_pow_mul`) and the approximation
  factor `‖b_0‖² ≤ 2^{n−1} ‖x‖²` for nonzero lattice vectors `x`
  (`InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq`), Hermite's inequality for
  positive definite integral lattices, the integral counterpart of the real-form bound used here
  (`TauCeti.IntegralLattice.IsPosDef.minimum_le_rpow_mul_determinant_rpow`), the Euclidean unit
  ball as a convex body (Tau Ceti's `ConvexBody.closedUnitBall`) and successive minima of lattices
  (Tau Ceti's `ZLattice.successiveMin`).

Not treated: reduction algorithms and their running times; Babai's nearest-plane algorithm and the
closest vector problem (credited below); block Korkine–Zolotarev (BKZ) reduction and Schnorr's
hierarchy; dual HKZ reduction; Rankin constants; the gluing lemma and the variants of slide
reduction for `n` not a multiple of `k`. The roadmap does not prove that slide-reduced bases exist
for `k ≥ 3`: for block size `2` they exist by 2.1 and 3.5, but for `k ≥ 3` the theorems of Layer 3
are about a notion that this roadmap does not show to be inhabited. Gama and Nguyen obtain such
bases for `ε > 0` from the termination of their algorithm.

**Prior formalization.** Three public Lean developments touch this material.

- anthropics/formal-math (Apache-2.0, "research artifact, not maintained"; files of
  `lattices/proof/QL/` read at commit 487d55985d). On rational Gram matrices and its own machine
  model it formalises Gama–Nguyen's slide algorithm: `IsSlideReduced` in `Cited/GN08/Local.lean`
  (GN08 Definition 1 with the slack fixed at `ε = 1/3`, through the predicates `Sharp` and
  `DualSharp`), the statement that the algorithm returns such a basis (`abides_slideReduce`,
  `Cited/GN08/Reduce.lean`), an HKZ-reduction routine for blocks (`abides_hkzReduce`), the block
  Gram–Schmidt identity `gsSq_block` (`Cited/GN08/Block.lean`, the rational-Gram form of 1.1), and
  Minkowski's bound `γ_m ≤ m` (`exists_quadZ_pow_le`); `Cited/ALNS20/*` treats the DBKZ algorithm.
  `Cited/MV13/Thin.lean` compares, for slide-reduced Gram matrices with `k < n ≤ 2k`, the
  Gram–Schmidt lengths of the two blocks with the constant `16k²` (private `gs_le_gs`), a cruder
  relative of 3.1. Its README states that nothing outside its `Challenge/` folder uses `sorry`.
  None of its declarations in the files read states 2.2, 2.3, 3.1–3.4 or 3.5 with Hermite's
  constant. Definitions here are on inner product spaces and differ in shape.
- cslib-community/cslib-frontier (Apache-2.0, read at commit 2fa0fb67).
  `CslibFrontier/Algorithms/LatticeReduction/NearestPlane.lean` proves Babai's nearest-plane bound
  for `δ`-reduced families (`IsNearestPlane.norm_sq_le`), and
  `CslibFrontier/Foundations/Analysis/InnerProductSpace/GramSchmidtOrtho.lean` proves that the
  Gram determinant is the product of the squared Gram–Schmidt norms
  (`det_gram_eq_prod_norm_gramSchmidt_sq`), used in the route of 1.2. It has no HKZ or slide
  reduction.
- facebookresearch/atlas-lean (read at commit f99a5a5dc) has a nearest-plane map with its
  coordinate guarantee (`CSLibExt/Algorithms/NumericalLinearAlgebra/BabaiNearestPlane.lean`,
  `babaiNearestPlane_spec`) and LLL bounds; no HKZ or slide reduction.

## Exact supplier contracts

### From Mathlib

- `InnerProductSpace.gramSchmidt`, `gramSchmidt_def`, `span_gramSchmidt_Iio`,
  `gramSchmidt_orthogonal`, `gramSchmidt_ne_zero` (independent input), `gramSchmidt_inv_triangular`
  (`Mathlib/Analysis/InnerProductSpace/GramSchmidtOrtho.lean`).
- `Submodule.starProjection` (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`) and
  `FiniteDimensional.span_of_finite`, which supplies the orthogonal projection in `basisProj`.
- `Matrix.gram`, `Matrix.posDef_gram_of_linearIndependent`
  (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean`); `Matrix.det_of_isUpperTriangular`.
- `basisOfLinearIndependentOfCardEqFinrank`; the `DiscreteTopology` and `IsZLattice` instances on
  `span ℤ (Set.range b)` for a basis `b` (`Mathlib/Algebra/Module/ZLattice/Basic.lean`);
  `gauge_closedBall` (`Mathlib/Analysis/Convex/Gauge.lean`).
- `Fin.rev`, `Fin.revPerm`, `Real.rpow`, `Real.log`, `le_csSup`, `Matrix.det`.

### From Tau Ceti

- `ZLattice.successiveMin L K i` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), from
  `0`; `ZLattice.successiveMin_le` (independent vectors in `t • K` bound the minimum),
  `ZLattice.exists_linearIndependent_gauge_eq_successiveMin` and `ZLattice.monotone_successiveMin`
  (discrete full lattice, `0` in the interior of `K`).
- `Module.Basis.exists_basis_eq_iff` (`TauCeti/Algebra/Module/Primitive/Basic.lean`): a vector on
  which an integer functional takes the value `1` is the first vector of some integral basis.
- `TauCeti.PosDefForm` (the subtype of positive definite real `n × n` matrices) and
  `TauCeti.PosDefForm.eval_apply`, `A.eval x = x ⬝ᵥ (A *ᵥ x)`
  (`TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Basic.lean`).
- `TauCeti.PosDefForm.minimum` (the infimum of `A.eval x` over nonzero integer vectors `x`, `0` in
  rank zero), `TauCeti.PosDefForm.exists_eval_eq_minimum` (attained in positive rank) and
  `TauCeti.PosDefForm.minimum_one` (the identity form has minimum `1` in positive rank)
  (`TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Minimum.lean`).
- `InnerProductSpace.lllCoefficient b i j = ⟪b_i, b*_j⟫ / ‖b*_j‖²`
  (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean`).
- `ConvexBody.closedUnitBall E`, the closed ball of radius `1` about `0` in a proper real normed
  space (`TauCeti/Analysis/Convex/Body.lean`).

### From TauCetiRoadmap.LatticePackingsAndPerfectForms

- 1.5 the Hermite invariant and 2.1 Hermite's constant: restated here as `hermite` and
  `hermiteConstant` with Tau Ceti's `TauCeti.PosDefForm.minimum` in place of the minimum of 1.1;
  the two minima are equal, both being the infimum of `xᵀAx` over nonzero integer vectors `x`.
- 1.8 `hermite_le_pow`: its Hermite invariant of `A`, which is `hermite A`, is at most
  `(4/3)^{(n−1)/2}` for `n ≥ 1`, so the range defining
  `hermiteConstant n` is bounded above.

## References

- [Nguyen] P. Q. Nguyen, *Hermite's constant and lattice algorithms*, in P. Q. Nguyen and
  B. Vallée (eds.), *The LLL Algorithm*, Springer, 2010, Chapter 2;
  [author's copy](https://www.di.ens.fr/~pnguyen/Nguyen_HermiteConstant.pdf). §1.2.9, §1.3.4
  (Definition 16, Theorem 6), §1.8.3, §1.9.2–1.9.3 (Definitions 18–19, Lemmas 10–11, Theorems
  12–13). Page numbers are those printed in the author's copy.
- [HS07] G. Hanrot and D. Stehlé, *Improved analysis of Kannan's shortest lattice vector
  algorithm*, [arXiv:0705.0965v2](https://arxiv.org/abs/0705.0965v2), Definition 2, Lemma 4 and its
  proof in the appendix.
- [GPV08] C. Gentry, C. Peikert and V. Vaikuntanathan, *Trapdoors for hard lattices and new
  cryptographic constructions*, STOC 2008;
  [author's copy](https://web.eecs.umich.edu/~cpeikert/pubs/trap_lattice.pdf), Lemma 2.2.
- [ALNS20] D. Aggarwal, J. Li, P. Q. Nguyen and N. Stephens-Davidowitz, *Slide reduction,
  revisited: filling the gaps in SVP approximation*,
  [arXiv:1908.03724v1](https://arxiv.org/abs/1908.03724v1), §2.2 and §4 (footnote 5).
- N. Gama and P. Q. Nguyen, *Finding short lattice vectors within Mordell's inequality*, STOC 2008,
  cited through [Nguyen] §1.9.
- J. C. Lagarias, H. W. Lenstra Jr. and C. P. Schnorr, *Korkin–Zolotarev bases and successive
  minima of a lattice and its reciprocal lattice*, Combinatorica 10 (1990), cited through [Nguyen]
  §1.3.4.
- C. P. Schnorr, *A hierarchy of polynomial time lattice basis reduction algorithms*, Theoret.
  Comput. Sci. 53 (1987), cited through [HS07].
