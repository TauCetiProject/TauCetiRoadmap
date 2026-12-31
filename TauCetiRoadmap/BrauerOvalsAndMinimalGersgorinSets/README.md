# Roadmap: Brauer ovals and minimal Geršgorin sets

**Summary.** Geršgorin's theorem places every eigenvalue of a complex square matrix `A` in the
union of the discs `|z − a_ii| ≤ r_i`, where `r_i = Σ_{j ≠ i} |a_ij|` is the radius of row `i`.
This roadmap states the classical sharpenings of that inclusion and their sharpness: Brauer's
ovals of Cassini, Ostrowski's discs, Brualdi's lemniscates over the circuits of the directed graph
of `A`, and Varga's minimal Geršgorin set, the intersection of the Geršgorin sets of all diagonal
similarity transforms `X⁻¹AX` with `X` positive diagonal.

Headline results, for a complex `n × n` matrix `A`:

- Brauer: if `n ≥ 2`, every eigenvalue lies in an oval `|z − a_ii| |z − a_jj| ≤ r_i r_j` with
  `i ≠ j`. The union of the ovals is exactly the set of eigenvalues of the matrices with the
  diagonal of `A` and row radii at most those of `A`; if `n ≥ 3`, of those with the same row radii.
- Ostrowski: for `0 ≤ α ≤ 1`, every eigenvalue lies in a disc `|z − a_ii| ≤ R_i^α C_i^(1−α)`,
  with `R_i` and `C_i` the radii of row and column `i`.
- Brualdi: if every index lies on a circuit of the directed graph of `A`, every eigenvalue lies in
  a region `Π_(i ∈ γ) |z − a_ii| ≤ Π_(i ∈ γ) r_i` for a circuit `γ`. For every matrix, the union of
  these regions lies in the union of the ovals.
- Varga: the minimal Geršgorin set of `A` is exactly the set of eigenvalues of the matrices with
  the diagonal of `A` and off-diagonal entries of modulus at most those of `A`; each of its
  boundary points is an eigenvalue of a matrix with the diagonal of `A` and off-diagonal entries of
  the same moduli; for a nonempty index set it is characterised by a Perron root; and when every
  index lies on a circuit it lies in Brualdi's union. For an entrywise nonnegative real matrix on
  a nonempty index set, the spectral radius lies on the boundary of the minimal Geršgorin set.

The roadmap rests on Mathlib's Geršgorin theorem, on the Perron–Frobenius theorems of Tau Ceti and
on the roadmap RegularSplittingsAndMMatrices (the inverse of `1 − B` for a nonnegative `B` with
spectral radius below one). Layer 1 treats Brauer's ovals and Ostrowski's discs, Layer 2 Brualdi's
lemniscates, Layer 3 the minimal Geršgorin set.

## Conventions

- `n` is a finite type with decidable equality; matrices are `Matrix n n ℂ` unless said otherwise.
  The radius of row `i` is `r_i(A) = ∑ k ∈ Finset.univ.erase i, ‖A i k‖` and that of column `i` is
  `C_i(A) = ∑ k ∈ Finset.univ.erase i, ‖A k i‖`; `d_i(z) = ‖z − A i i‖`.
- Eigenvalues are the points of `spectrum ℂ A`, the spectrum of `A` in the algebra of matrices;
  `μ ∈ spectrum ℂ A` if and only if `A *ᵥ v = μ • v` for some `v ≠ 0`
  (Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`).
- A circuit of the directed graph of `A` (arcs `i → j` for `i ≠ j` with `A i j ≠ 0`) is encoded
  as a cyclic permutation `c` (`Equiv.Perm.IsCycle`) with `A i (c i) ≠ 0` for every `i` in its
  support: the support is the vertex set of the circuit and `c` is its successor map. A cyclic
  permutation moves every point of its support and its support has at least two points.
- Powers `R ^ α` with real exponents are `Real.rpow`; `0 ^ 0 = 1`, so the radius of 1.2 is `C_i`
  at `α = 0` and `R_i` at `α = 1`.
- `ρ(M)` is `spectralRadius ℂ M` (an extended nonnegative real); for a real matrix `M` it is taken
  of `M.map ((↑) : ℝ → ℂ)`.

## Layer 1: Brauer's ovals of Cassini

### 1.1 Brauer's theorem

Define `brauerSet A`, the set of `z` with `‖z − A i i‖ * ‖z − A j j‖ ≤ r_i(A) * r_j(A)` for some
`i ≠ j` (the union of the ovals of Cassini `K_ij(A)`). Prove `spectrum_subset_brauerSet`: if `n`
has at least two elements, `spectrum ℂ A ⊆ brauerSet A`. (Varga 2001, (1.3) and (1.4), stated
there and attributed to Brauer.)

Route: let `A x = λ x` with `x ≠ 0`, `i` an index with `‖x i‖` maximal, so `x i ≠ 0`, and `j ≠ i`
an index with `‖x j‖` maximal among the indices other than `i`. Row `i` of `(λ − A) x = 0` gives
`d_i(λ) ‖x i‖ ≤ Σ_(k ≠ i) ‖A i k‖ ‖x k‖ ≤ r_i ‖x j‖`. If `x j = 0`, then `d_i(λ) = 0` and the
product `d_i(λ) d_j(λ) = 0 ≤ r_i r_j`. Otherwise row `j` gives `d_j(λ) ‖x j‖ ≤ r_j ‖x i‖`, since
every `‖x k‖` is at most `‖x i‖`. Multiplying, `d_i d_j ‖x i‖ ‖x j‖ ≤ r_i r_j ‖x i‖ ‖x j‖`, and
dividing by `‖x i‖ ‖x j‖ > 0` gives `λ ∈ K_ij(A)`.

**Checks.**
- `A = [[2, 1], [1, −2]]`: `r = (1, 1)`, eigenvalues `±√5`, and
  `|√5 − 2| |√5 + 2| = 1`, so both eigenvalues lie on the oval `|z − 2| |z + 2| = 1`. The point
  `3` lies in the Geršgorin disc `|z − 2| ≤ 1` but not in the oval: `|3 − 2| |3 + 2| = 5 > 1`.
- Two indices are needed: for `n = 1` the set has no pairs and is empty, while `A = [a]` has the
  eigenvalue `a`.

*Needs:* Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`. (Proved here.)

### 1.2 Ostrowski's discs

Prove `exists_norm_sub_diag_le_rpow_mul_rpow`: if `0 ≤ α ≤ 1` and `μ ∈ spectrum ℂ A`, then
`‖μ − A i i‖ ≤ r_i(A) ^ α * C_i(A) ^ (1 − α)` for some `i`. (Ostrowski 1951, Satz III, (9),
p. 210, with `Z_μ` and `S_μ` the row and column radii, (2).)

Route: let `A x = μ x` with `x ≠ 0`, write `a_ij = ‖A i j‖` for `j ≠ i`, `R_i = r_i`, `C_i` the
column radius, and suppose `d_i := d_i(μ) > R_i ^ α C_i ^ (1 − α)` for every `i`. For `α = 1`
this contradicts Geršgorin's theorem (Mathlib `eigenvalue_mem_ball`, through
`Module.End.hasEigenvalue_of_hasEigenvector`); for `α = 0` it contradicts Geršgorin's theorem for
the transpose, which has the same spectrum (Mathlib `Matrix.spectrum_transpose`) and whose row
radii are the `C_i`. Let `0 < α < 1` and `q = 1/(1 − α)`. Row `i` gives
`d_i ‖x i‖ ≤ Σ_(j ≠ i) a_ij ‖x j‖ = Σ_(j ≠ i) a_ij^α (a_ij^(1−α) ‖x j‖)`, and Hölder's inequality
with exponents `1/α` and `q` (Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg`) bounds the sum by
`R_i^α (Σ_(j ≠ i) a_ij ‖x j‖^q)^(1/q)`. If `x i ≠ 0`, then `d_i ‖x i‖ > 0` (as `d_i > 0`), so
`R_i > 0`, and raising to the power `q`, `d_i^q ‖x i‖^q ≤ R_i^(αq) Σ_(j ≠ i) a_ij ‖x j‖^q`; from
`d_i^q > R_i^(αq) C_i` and `R_i > 0` this gives `C_i ‖x i‖^q < Σ_(j ≠ i) a_ij ‖x j‖^q`. If
`x i = 0`, the same inequality holds with `≤`. Some `x i` is nonzero, so summing over `i`,
`Σ_i C_i ‖x i‖^q < Σ_i Σ_(j ≠ i) a_ij ‖x j‖^q = Σ_j C_j ‖x j‖^q`, a contradiction.

**Checks.**
- The range of `α` is needed. `A = [[0, 2, 2], [1, 4, 4], [1, 4, 4]]` has characteristic
  polynomial `z (z² − 8z − 4)` and the eigenvalue `λ = 4 + 2√5`; `R = (4, 5, 5)` and
  `C = (2, 6, 6)`. For `α = 2` the radii `R_i² / C_i` are `(8, 25/6, 25/6)`, while `|λ − 0| > 8`
  (`2√5 > 4`) and `|λ − 4| = 2√5 > 25/6` (`20 > 625/36`). The transpose of `A` with `α = −1` has
  the same radii and the same eigenvalue.
- `α = 1/2` on `A = [[0, 1], [4, 0]]`: `R = (1, 4)`, `C = (4, 1)`, both radii equal `2`, and the
  eigenvalues `±2` lie on the circle `|z| = 2`.

*Needs:* Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`; Mathlib `eigenvalue_mem_ball`,
`Module.End.hasEigenvalue_of_hasEigenvector`, `Matrix.spectrum_transpose`,
`Real.inner_le_Lp_mul_Lq_of_nonneg`. (Ostrowski 1951, Satz III; the route is the Hölder argument
for Satz I, written out here.)

### 1.3 The ovals are filled by matrices with smaller row radii

Prove `setOf_mem_spectrum_rowRadius_le_eq_brauerSet`: if `n` has at least two elements, the set of
`z` that are eigenvalues of some `B` with `B i i = A i i` and `r_i(B) ≤ r_i(A)` for every `i`
equals `brauerSet A`. (Varga 2001, Theorem B, (1.16).)

Route: if `B` is such a matrix, `spectrum ℂ B ⊆ brauerSet B` by 1.1, and `brauerSet B ⊆ brauerSet
A` because the centres agree and the radii do not increase. Conversely let `z ∈ K_ij(A)`, `i ≠ j`,
and `w = (z − a_ii)(z − a_jj)`, so `|w| ≤ r_i r_j`. If `w = 0` put `s = t = 0`; otherwise
`r_i, r_j > 0`, and put `s = r_i θ` and `t = w / s` with `θ = (|w| / (r_i r_j))^(1/2) ≤ 1`, so
that `|s| ≤ r_i`, `|t| = r_j θ ≤ r_j` and `s t = w`. Let `B` have the diagonal of `A`,
`B i j = s`, `B j i = t` and all other off-diagonal entries zero. The block
`[[a_ii, s], [t, a_jj]]` has determinant `(z − a_ii)(z − a_jj) − s t = 0` after subtracting `z`,
so it has an eigenvector `(u, v) ≠ 0`; the vector with entries `u` at `i`, `v` at `j` and `0`
elsewhere is an eigenvector of `B` for `z`, since the other rows of `B` vanish at `i` and `j`. The
row radii of `B` are `|s| ≤ r_i`, `|t| ≤ r_j` and `0`.

**Checks.** Two indices are needed: for `n = 1` the left side is `{a}` (the only such `B` is `A`)
and `brauerSet A` is empty.

*Needs:* 1.1; Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`. (Varga 2001, Theorem B,
(1.16); the construction is written out here.)

### 1.4 With at least three indices the row radii can be kept

Prove `setOf_mem_spectrum_rowRadius_eq_eq_brauerSet`: if `n` has at least three elements, the set
of `z` that are eigenvalues of some `B` with `B i i = A i i` and `r_i(B) = r_i(A)` for every `i`
equals `brauerSet A`. (Varga and Krautstengl 1999, Theorem 2.1, (2.8), p. 17.)

Route: `⊆` is the first step of 1.3. For `⊇` let `z ∈ K_ij(A)` with `i ≠ j`, and fix `k ∉ {i, j}`.
Every matrix below has the diagonal of `A`, and only the off-diagonal entries named are nonzero.

- If `z = a_ii`, take `x = e_i`. For each row `ℓ` choose a column `m(ℓ) ∉ {ℓ, i}` (possible since
  `n ≥ 3`) and put `B ℓ m(ℓ) = r_ℓ`. Column `i` of `B` has no off-diagonal entry, so
  `B e_i = a_ii e_i = z e_i`, and every row radius is `r_ℓ`. The case `z = a_jj` is symmetric.
- Otherwise `d_i(z), d_j(z) > 0`, hence `r_i r_j ≥ d_i d_j > 0`, and the interval
  `[d_j / r_j, r_i / d_i]` is nonempty with a positive left end; take `t` in it. Let `x` have
  `x i = t`, `x j = 1` and zeros elsewhere. Put `B i j = (z − a_ii) t` (modulus `d_i t ≤ r_i`),
  `B i k = r_i − d_i t`, `B j i = (z − a_jj) / t` (modulus `d_j / t ≤ r_j`), `B j k = r_j − d_j/t`,
  and for every row `ℓ ∉ {i, j}`, `B ℓ i = r_ℓ / (1 + t)` and `B ℓ j = −r_ℓ t / (1 + t)`. Then
  `(B x)_i = a_ii t + (z − a_ii) t = z t`, `(B x)_j = (z − a_jj) + a_jj = z`, and for
  `ℓ ∉ {i, j}`, `(B x)_ℓ = r_ℓ t / (1 + t) − r_ℓ t / (1 + t) = 0 = z x_ℓ`, since `x k = 0` for
  `k ∉ {i, j}`. Every row radius of `B` is `r_ℓ`.

**Checks.** Three indices are needed: for `A = [[0, 1], [1, 0]]` the ovals give the closed unit
disc, but every `B` with zero diagonal and `|B 0 1| = |B 1 0| = 1` has eigenvalues `±(st)^(1/2)`
of modulus one, so `0 ∈ brauerSet A` is not attained (Varga and Krautstengl, (2.7), p. 17: for `n = 2`
the attained set is the boundary of the oval).

*Needs:* 1.1; Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`. (Varga and Krautstengl
1999, Theorem 2.1; the construction is written out here.)

### Examples

- For a diagonal `A` every radius is zero and `brauerSet A` is the set of diagonal entries, the
  spectrum, when `n ≥ 2`.
- For a `2 × 2` matrix, `brauerSet A` is the single oval `K_01(A)` (`K_10(A)` is the same set).

### Dependencies

1.3 and 1.4 use 1.1. All four targets use Tau Ceti; 1.2 uses Mathlib's Geršgorin theorem.

## Layer 2: Brualdi's lemniscates

### 2.1 Brualdi's theorem

Define `IsWeaklyIrreducible A`: every index lies in the support of a cyclic permutation `c` with
`A j (c j) ≠ 0` on its support (every vertex lies on a circuit). Define `brualdiSet A`, the set of
`z` such that `Π_(i ∈ supp c) ‖z − A i i‖ ≤ Π_(i ∈ supp c) r_i(A)` for some cyclic permutation `c`
with `A i (c i) ≠ 0` on its support. Prove `spectrum_subset_brualdiSet`: if `A` is weakly
irreducible, `spectrum ℂ A ⊆ brualdiSet A`. (Varga 2001, Theorem C, (2.7), which attributes it to
Brualdi 1982.)

Route: let `A x = λ x` with `x ≠ 0`. For each `i` the set `S_i = {k ≠ i : A i k ≠ 0}` is nonempty
(a cyclic `c` through `i` gives `c i ≠ i` and `A i (c i) ≠ 0`); choose `s(i) ∈ S_i` with
`‖x s(i)‖ = max_(k ∈ S_i) ‖x k‖`. Row `i` gives
`d_i(λ) ‖x i‖ ≤ Σ_(k ∈ S_i) ‖A i k‖ ‖x k‖ ≤ r_i ‖x s(i)‖`.

- If some `i` has `x i ≠ 0` and `x s(i) = 0`, then `d_i(λ) = 0`; for a cyclic `c` through `i`
  with `A j (c j) ≠ 0` on its support, the left product contains the factor `0` and the right
  product is nonnegative, so `λ ∈ brualdiSet A`.
- Otherwise `x s(i) ≠ 0` whenever `x i ≠ 0`. Starting from `i_0` with `x i_0 ≠ 0`, the sequence
  `i_(m+1) = s(i_m)` stays where `x` is nonzero and repeats; take `p < q` with `i_p = i_q` and `q`
  least. The points `i_p, …, i_(q−1)` are distinct, `q − p ≥ 2` since `s(i) ≠ i`, and the
  permutation `c` sending `i_m` to `i_(m+1)` for `p ≤ m < q` and fixing all other points is cyclic
  with support `{i_p, …, i_(q−1)}` and `A i (c i) ≠ 0` there. Multiplying the row inequalities over
  the support `U`, `Π_U d_i(λ) Π_U ‖x i‖ ≤ Π_U r_i Π_U ‖x (c i)‖ = Π_U r_i Π_U ‖x i‖`, as `c`
  permutes `U`; dividing by `Π_U ‖x i‖ > 0` gives `λ ∈ brualdiSet A`.

**Checks.**
- Weak irreducibility is needed: `A = [[1, 1, 0], [1, 1, 0], [0, 0, 5]]` has eigenvalues
  `0, 2, 5`; its only circuit is `(0 1)`, so `brualdiSet A = {z : |z − 1|² ≤ 1}`, which misses `5`.
- Products of three radii without circuits fail (Varga 2001, (2.4), an example of M. Newman):
  `B = [[1, 1, 0, 0], [1, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]` has eigenvalues `0, 1, 1, 2` and
  radii `(1, 1, 0, 0)`; every product of three distinct radii is `0`, so the union of the sets
  `|z − 1|³ ≤ r_i r_j r_k` is `{1}`.

*Needs:* Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`; Mathlib `Equiv.Perm.IsCycle`.
(Brualdi's theorem as stated in Varga 2001, Theorem C; the proof is written out here.)

### 2.2 Lemniscates and ovals

Prove `brualdiSet_subset_brauerSet`: for every `A`, `brualdiSet A ⊆ brauerSet A`. (Varga 2001,
Theorem 1, (3.1), stated for weakly irreducible `A` with `n ≥ 2`; the proof below uses neither
hypothesis.)

Route: let `z` satisfy `Π_U d_i ≤ Π_U r_i` for a cyclic `c` with support `U`. Then
`Π_(i ∈ U) d_i d_(c i) = (Π_U d_i)² ≤ (Π_U r_i)² = Π_(i ∈ U) r_i r_(c i)`, because `c` permutes
`U`. If `d_i d_(c i) > r_i r_(c i) ≥ 0` held for every `i ∈ U`, the left product would be
strictly larger than the right one (`U` is nonempty), so some `i ∈ U` has
`d_i d_(c i) ≤ r_i r_(c i)` with `c i ≠ i`, and `z ∈ K_(i, c i)(A)`.

**Checks.** `A = [[1, 1, 0], [0, −1, 1], [1, 0, 0]]` has every radius `1` and the single circuit
`0 → 1 → 2 → 0`, so `brualdiSet A = {z : |z − 1| |z + 1| |z| ≤ 1}`. The point `3/2` is not in it
(`(1/2)(5/2)(3/2) = 15/8 > 1`) but lies in the oval `|z − 1| |z| ≤ 1` (`(1/2)(3/2) = 3/4`).

*Needs:* nothing beyond the definitions. (Varga 2001, Theorem 1; the route is his.)

### Examples

- `brauerSet A` lies in the union of the Geršgorin discs `closedBall (A i i) r_i(A)`: if
  `d_i d_j ≤ r_i r_j` while `d_i > r_i` and `d_j > r_j`, then `d_i d_j > r_i r_j`, as both radii
  are nonnegative (Varga 2001, Theorem A, (1.6), stated there for every `A` with `n ≥ 2`). With
  2.2, the Brualdi set lies in the union of the discs.
- If every off-diagonal entry of `A` is nonzero and `n ≥ 3`, then `brualdiSet A = brauerSet A`:
  each pair `i ≠ j` is a circuit of length two (Varga 2001, (3.8)).

### Dependencies

2.1 uses Tau Ceti; 2.2 uses nothing.

## Layer 3: the minimal Geršgorin set

### 3.1 Varga's Perron-root criterion

Define `minimalGersgorinSet A`, the intersection over all `x : n → ℝ` with positive entries of
the union of the discs `closedBall (A i i) ((Σ_(j ≠ i) ‖A i j‖ x j) / x i)`, the Geršgorin set
`G^x(A)` of `X⁻¹ A X` with `X = diag x`. Prove `mem_minimalGersgorinSet_iff`: if `n` is nonempty
and `d_i(z) ≤ c` for every `i`, then `z ∈ minimalGersgorinSet A` if and only if
`ENNReal.ofReal c ≤ ρ(P)`, where `P` is the real matrix with `P i i = c − d_i(z)` and
`P i j = ‖A i j‖` for `i ≠ j`. (Varga 1965, (4) and Theorem 1, for irreducible `A`, with
`ν(σ) ≥ 0` for the Perron root `ν` of `P − c`.)

Route: `P` is entrywise nonnegative because `d_i(z) ≤ c`. First a lemma: if `v ≥ 0`, `v ≠ 0` and
`d_i(z) v i ≤ Σ_(j ≠ i) ‖A i j‖ v j` for every `i`, then `z ∈ minimalGersgorinSet A`. Indeed, for
`x` with positive entries take `i` maximizing `v i / x i`; then `v i > 0` and
`d_i(z) v i ≤ (v i / x i) Σ_(j ≠ i) ‖A i j‖ x j`, so `z ∈ closedBall (A i i)` of radius
`(Σ_(j ≠ i) ‖A i j‖ x j) / x i`.

- If `ENNReal.ofReal c ≤ ρ(P)`: by Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg` there are
  `r ≥ 0` with `ρ(P) = ENNReal.ofReal r` and `v ≥ 0`, `v ≠ 0` with `P v = r v`; then `c ≤ r`, and
  row `i` reads `(c − d_i) v i + Σ_(j ≠ i) ‖A i j‖ v j = r v i ≥ c v i`, which is the hypothesis of
  the lemma.
- If `ρ(P) < ENNReal.ofReal c`: then `c > 0`, and `B = c⁻¹ P` is nonnegative with `ρ(B) < 1`
  (the spectrum of `c⁻¹ M` is `c⁻¹` times that of `M`, Mathlib `spectrum.unit_smul_eq_smul`). By
  RegularSplittingsAndMMatrices 1.3, `1 − B` is invertible with nonnegative inverse. Put
  `x = (1 − B)⁻¹ 𝟙`; then `x ≥ 0`, so `x = 𝟙 + B x ≥ 𝟙` has positive entries, and
  `(c − P) x = c 𝟙`, that is `d_i(z) x i − Σ_(j ≠ i) ‖A i j‖ x j = c > 0` for every `i`. So `z`
  lies in no disc of `G^x(A)`, and `z ∉ minimalGersgorinSet A`.

**Checks.**
- Nonemptiness is needed: for empty `n` and `c = 0` the right side is `0 ≤ 0`, while
  `minimalGersgorinSet A` is empty (one `x`, an empty union).
- `d_i(z) ≤ c` is needed: `A = [0]`, `z = 5`, `c = 0` gives `P = [−5]` and `ρ(P) = 5 ≥ 0`, while
  `minimalGersgorinSet A = {0}`.

*Needs:* Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`; RegularSplittingsAndMMatrices 1.3
(`spectralRadius_map_lt_one_iff`); Mathlib `spectrum.unit_smul_eq_smul`. (Varga 1965, Theorem 1;
the route, which needs no irreducibility, is written out here.)

### 3.2 The minimal set is the spectrum of the dominated matrices

Prove `minimalGersgorinSet_eq_setOf_mem_spectrum`: `minimalGersgorinSet A` is the set of `z` that
are eigenvalues of some `B` with `B i i = A i i` for every `i` and `‖B i j‖ ≤ ‖A i j‖` for `i ≠ j`.
(Varga 1965, Theorem 6, with the extended set (23).)

Route: let `B` be such a matrix, `B v = z v`, `v ≠ 0`. For `x` with positive entries take `i`
maximizing `‖v i‖ / x i`; then `d_i(z) ‖v i‖ ≤ Σ_(j ≠ i) ‖A i j‖ ‖v j‖ ≤
(‖v i‖ / x i) Σ_(j ≠ i) ‖A i j‖ x j`, so `z ∈ G^x(A)`. Conversely let
`z ∈ minimalGersgorinSet A`; then `n` is nonempty (for empty `n` the set is empty). With
`c = Σ_k d_k(z)`, 3.1 gives `ENNReal.ofReal c ≤ ρ(P)`, and as in its route a vector `y ≥ 0`,
`y ≠ 0` with `d_i(z) y i ≤ S_i := Σ_(j ≠ i) ‖A i j‖ y j` for every `i`. Put `t_i = d_i(z) y i / S_i`
if `S_i > 0` and `t_i = 0` otherwise; then `0 ≤ t_i ≤ 1` and `t_i S_i = d_i(z) y i` (if `S_i = 0`
both sides vanish). Let `e_i = (z − A i i) / d_i(z)` if `d_i(z) ≠ 0` and `e_i = 1` otherwise, and
`B i i = A i i`, `B i j = t_i ‖A i j‖ e_i` for `i ≠ j`. Then `‖B i j‖ ≤ ‖A i j‖` and
`(B y)_i = A i i y i + e_i t_i S_i = A i i y i + e_i d_i(z) y i = z y i`, so `z` is an eigenvalue
of `B`.

**Checks.** `A = [[0, 1], [1, 0]]`: `G^x(A)` is the disc `|z| ≤ max(x₁/x₀, x₀/x₁)`, so
`minimalGersgorinSet A` is the closed unit disc, which is also `brauerSet A` and, by 1.3, the set
of eigenvalues of the matrices `[[0, s], [t, 0]]` with `|s|, |t| ≤ 1`.

*Needs:* 3.1; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
`Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`. (Varga 1965, Theorem 6; the route, which avoids
the reduction to irreducible blocks, is written out here.)

### 3.3 Boundary points are eigenvalues of equimodular matrices

Prove `frontier_minimalGersgorinSet_subset`: every point of the frontier of
`minimalGersgorinSet A` is an eigenvalue of some `B` with `B i i = A i i` for every `i` and
`‖B i j‖ = ‖A i j‖` for `i ≠ j`. (Varga 1965, Theorem 4, with Corollary 2 and Theorem 2 for the
irreducible case.)

Route: the set is closed, so a frontier point `σ` lies in it. Call `i` and `j` linked if each
reaches the other along arcs `k → l` with `k ≠ l` and `A k l ≠ 0` (paths of length zero allowed);
the classes `C` of this relation are the strongly connected classes, and for each class let `A_C`
be the principal submatrix on `C`.

- `minimalGersgorinSet A` is the union over the classes of `minimalGersgorinSet A_C`. If
  `z ∈ minimalGersgorinSet A_C` and `x` has positive entries, some `i ∈ C` has
  `d_i(z) ≤ (Σ_(j ∈ C, j ≠ i) ‖A i j‖ x j) / x i`, which is at most the radius of `G^x(A)` at `i`.
  Conversely, for `z ∈ minimalGersgorinSet A` take `y` as in the route of 3.2 and, among the
  classes meeting the support of `y`, a class `C` from which no arc leads to another of them (the
  classes are partially ordered by reachability). For `i ∈ C` every `j ≠ i` with `A i j ≠ 0` and
  `y j > 0` lies in `C`, so `y` restricted to `C` satisfies the lemma of 3.1 for `A_C`.
- A finite union of closed sets: `σ` lies in some `minimalGersgorinSet A_C` and is not interior
  to it, because its interior lies in the interior of the union.
- If `C = {i}`, then `minimalGersgorinSet A_C = {A i i}` and `σ = A i i`.
- If `C` has at least two points, the matrix `P` of 3.1 for `A_C`, `σ` and `c = Σ_(k ∈ C) d_k(σ)`
  is irreducible (Mathlib `Matrix.IsIrreducible`: its off-diagonal pattern is the strongly
  connected pattern of `A_C`, and with two or more points every vertex has a cycle of positive
  length). By Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul` and
  `Matrix.spectralRadius_eq_of_mulVec_eq_smul` there is `y` with positive entries and
  `P y = r y`, `ρ(P) = ENNReal.ofReal r`, and `r ≥ c` by 3.1. If `r > c`, put `ν = r − c`; for
  `|z − σ| < ν`, row `i` gives `d_i(z) y i ≤ d_i(σ) y i + |z − σ| y i <
  Σ_(j ∈ C, j ≠ i) ‖A i j‖ y j`, so by the lemma of 3.1 the open ball of radius `ν` about `σ` lies
  in `minimalGersgorinSet A_C`, against the previous step. So `r = c` and
  `d_i(σ) y i = Σ_(j ∈ C, j ≠ i) ‖A i j‖ y j` for every `i ∈ C`. With `e_i` as in 3.2, the matrix
  `B_C` with diagonal `A i i` and entries `‖A i j‖ e_i` has `B_C y = σ y` (Varga 1965,
  Theorem 2).
- Let `B` agree with `B_C` on `C × C` and with `A` elsewhere. Number the classes along a linear
  order extending reachability, and let `b(i)` be the number of the class of `i`. An entry
  `B i j ≠ 0` with `i ≠ j` is an arc from `i` to `j`, so `b(i) ≤ b(j)`: `σ − B` is block triangular
  for `b`, and by Mathlib `Matrix.BlockTriangular.det` its determinant is the product of the
  determinants of its diagonal blocks. The block of `C` is `σ − B_C`, which is singular, so `σ` is
  an eigenvalue of `B`, and `‖B i j‖ = ‖A i j‖` off the diagonal.

**Checks.**
- `A = [[0, 1], [1, 0]]`: a boundary point `e^(iθ)` of the unit disc is an eigenvalue of
  `[[0, e^(iθ)], [e^(iθ), 0]]`. The interior point `0` is an eigenvalue of no `B` with zero
  diagonal and off-diagonal moduli `1` (the eigenvalues are `±(st)^(1/2)`, of modulus one), so
  the frontier cannot be replaced by the whole set.
- A reducible case: `A = [[1, 1], [0, 2]]` has classes `{0}` and `{1}`. For `x = (1, ε)` the set
  `G^x(A)` is the disc `|z − 1| ≤ ε` together with the point `2`, so the minimal Geršgorin set is
  `{1, 2}`; both points are eigenvalues of `A` itself.

*Needs:* 3.1 and its lemma; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`;
Mathlib `Matrix.IsIrreducible`, `Matrix.BlockTriangular.det`. (Varga 1965, Theorem 4; the route
follows his reduction to irreducible blocks, (19)–(20), and is written out here.)

### 3.4 The minimal set lies in Brualdi's union

Prove `minimalGersgorinSet_subset_brualdiSet`: if `A` is weakly irreducible, then
`minimalGersgorinSet A ⊆ brualdiSet A`. (Varga 2001, Theorem 4, (5.9).)

Route: by 3.2, a point `z` of the minimal set is an eigenvalue of some `B` with the diagonal of `A`
and `‖B i j‖ ≤ ‖A i j‖` off the diagonal; let `B v = z v`, `v ≠ 0`. Run the route of 2.1 for `v`
with the sets `S_i = {k ≠ i : A i k ≠ 0}` of `A` (nonempty by weak irreducibility): `B i k = 0`
whenever `A i k = 0`, so row `i` gives `d_i(z) ‖v i‖ ≤ Σ_(k ∈ S_i) ‖A i k‖ ‖v k‖ ≤
r_i(A) ‖v s(i)‖`, and the two cases of 2.1 produce a cyclic `c` with `A i (c i) ≠ 0` on its support
and `Π d_i(z) ≤ Π r_i(A)` over it. (Varga derives the theorem from 3.2 and the sharpness of
Brualdi's set; the direct route above replaces the second input.)

**Checks.**
- Weak irreducibility is needed: for the first matrix of the Checks of 2.1 the eigenvalue `5` lies
  in the minimal set (3.2 with `B = A`) but not in `brualdiSet A = {z : |z − 1|² ≤ 1}`.
- For the matrix of the Check of 2.2 every radius is `1`, so `x = 𝟙` shows that the minimal set
  lies in the union of the unit discs about `1`, `−1` and `0`; by this theorem it lies in
  `{z : |z − 1| |z + 1| |z| ≤ 1}`, which excludes `3/2`.

*Needs:* 3.2; the route of 2.1. (Varga 2001, Theorem 4.)

### 3.5 The spectral radius of a nonnegative matrix is a boundary point

Prove `ofReal_mem_frontier_minimalGersgorinSet`: if `n` is nonempty, `A` is a real matrix with
nonnegative entries, `r ≥ 0` and `ρ(A) = ENNReal.ofReal r`, then `r` lies on the frontier of the
minimal Geršgorin set of `A`, viewed as a complex matrix. (Varga 1965, Corollary 3, for irreducible
`A`.)

Route: by Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg` there are `r' ≥ 0` with
`ρ(A) = ENNReal.ofReal r'` and `v ≥ 0`, `v ≠ 0` with `A v = r' v`; so `r' = r`, and `r` is an
eigenvalue of `A`, hence lies in the minimal set by 3.2 (with `B = A`). For `δ > 0` let
`s = r + δ`: the matrix `s⁻¹ A` is nonnegative with `ρ(s⁻¹ A) = r / s < 1`, so by
RegularSplittingsAndMMatrices 1.3 the vector `x = (1 − s⁻¹ A)⁻¹ 𝟙` satisfies `x ≥ 𝟙` and
`(s − A) x = s 𝟙`. Row `i` gives `|s − A i i| x i ≥ (s − A i i) x i = s + Σ_(j ≠ i) A i j x j >
Σ_(j ≠ i) A i j x j`, so `s` lies in no disc of `G^x` and not in the minimal set. As `δ → 0` these
points tend to `r`, so `r` is not interior.

**Checks.**
- Nonemptiness is needed: for empty `n`, `ρ(A) = 0` and the minimal set is empty.
- `r ≥ 0` is needed: `A = [0]` has `ρ(A) = 0 = ENNReal.ofReal (−1)`, while the minimal set is
  `{0}`, whose frontier does not contain `−1`.
- `A = [[0, 1], [1, 0]]`: `ρ(A) = 1`, on the boundary of the unit disc of the Check of 3.2.

*Needs:* 3.2; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`; RegularSplittingsAndMMatrices
1.3 (`spectralRadius_map_lt_one_iff`); Mathlib `spectrum.unit_smul_eq_smul`. (Varga 1965,
Corollary 3, whose proof uses the positive Perron vector of an irreducible matrix; the route here
works for every nonnegative matrix and is written out.)

### Examples

- For `A = [[0, 1], [1, 0]]` all three sets coincide: Geršgorin discs, the oval and the minimal
  set are the closed unit disc.
- For a matrix whose only nonzero off-diagonal entries are `A i (c i)` for a cyclic `c` through
  all indices, with `Π_i ‖A i (c i)‖ = 1` (Varga 1965, (27)), the radii of `G^x(A)` multiply to
  `1` for every `x`, and the boundary of the minimal set lies on the curve
  `Π_i |σ − A i i| = 1` (Varga 1965, (30)).

### Dependencies

3.2 uses 3.1; 3.3 uses 3.1; 3.4 uses 3.2 and the route of 2.1; 3.5 uses 3.2. 3.1 and 3.5 use
RegularSplittingsAndMMatrices 1.3; 3.1, 3.2, 3.3 and 3.5 use Tau Ceti.

## Scope and ownership

Already in the libraries or on main, and therefore not targets:

- Geršgorin's theorem `eigenvalue_mem_ball` and the nonsingularity of strictly diagonally dominant
  matrices by rows and by columns (Mathlib).
- The count of eigenvalues in a union of Geršgorin discs disjoint from the others, and the
  Bauer–Fike theorem (ConditioningAndPerturbation 3.3 and 3.1).
- Taussky's theorem, that an irreducibly diagonally dominant matrix is nonsingular
  (RegularSplittingsAndMMatrices 3.1); its eigenvalue form (an eigenvalue of an irreducible matrix
  on the boundary of the union of the discs lies on every circle) follows from it and is not
  restated.
- The Perron–Frobenius theorems for nonnegative and irreducible matrices (Tau Ceti), used in
  Layer 3.

The Ostrowski–Taussky inequality of EigenvalueAndSingularValueInequalities is a determinant
inequality for positive semidefinite Hermitian parts, unrelated to 1.2.

Not treated here: Ostrowski's ovals with mixed row and column radii (Ostrowski 1951, Satz V) and
his nonsingularity criteria (Satz I, II); the sharpness of Brualdi's set through closures of
matrix families (Varga 2001, Theorem 2); the boundary theorems of Brauer and Brualdi for
irreducible matrices; the count of eigenvalues in the components of a disconnected minimal set
(Varga 1965, Theorem 5); minimal sets for column sums or other norms.

**Prior formalization.** Three public Lean developments touch this material; none states
Brauer's ovals, Ostrowski's discs, Brualdi's lemniscates or minimal Geršgorin sets.

- [lean-NASC](https://github.com/bjbraams/lean-NASC) by Bastiaan Braams (Apache-2.0, Lean
  4.36.0; read at commit 609a366). `NASC/Conditioning.lean` defines `gershgorinDisc` (the closed
  disc of row `i` of a complex matrix) and proves the Geršgorin count
  (`card_roots_filter_mem_gershgorinDiscs`) and a Bauer–Fike bound
  (`exists_norm_sub_eigenvalue_le_of_diagonalization`), the two statements owned on main by
  ConditioningAndPerturbation; neither proof contains `sorry` (five other theorems of the file
  do). Nothing there proves a target of this roadmap.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0; read at commit
  e192f96). Its blueprint has Markdown pages, without Lean statements, on Geršgorin's theorem,
  the Geršgorin count and the Taussky boundary theorem
  (`blueprint/roadmap/Analysis/numerical-analysis/`); the file
  `MathlibExt/LinearAlgebra/Matrix/PerronFrobenius.lean` proves a Perron–Frobenius theorem for
  irreducible matrices without `sorry`, and
  `Atlas/StatisticalMechanics/Code/Exact3D/MatrixCertificate.lean` proves Geršgorin row bounds
  for real eigenvalues of real matrices on `Fin n` as numerical certificates. Tau Ceti's
  Perron–Frobenius theorems are used here.
- [MCMC](https://github.com/or4nge19/MCMC) by Matteo Cipollina (Apache-2.0, Lean 4.34.1; read at
  commit 581afc0). `MCMC/PF/LinearAlgebra/Matrix/PerronFrobenius/` develops the Perron root of a
  nonnegative matrix through the Collatz–Wielandt function, irreducible matrices and, in
  `Leontief.lean`, the nonnegativity of the resolvent `(s − A)⁻¹` when the Perron root is below
  `s` (`resolvent_nonneg_of_perronRoot_lt`), which rests on a convergence lemma stated with
  `sorry`. That nonnegativity is the input that 3.1 and 3.5 take from
  RegularSplittingsAndMMatrices 1.3.

An implementer may reuse the Geršgorin-disc API of lean-NASC for the disc unions of Layer 3.

## Exact supplier contracts

### From Mathlib

- `eigenvalue_mem_ball` (`Mathlib/LinearAlgebra/Matrix/Gershgorin.lean`): for `[NormedField K]`,
  `[Fintype n] [DecidableEq n]`, `A : Matrix n n K` and
  `Module.End.HasEigenvalue (Matrix.toLin' A) μ`, some `k` has
  `μ ∈ Metric.closedBall (A k k) (∑ j ∈ Finset.univ.erase k, ‖A k j‖)`.
- `Module.End.hasEigenvalue_of_hasEigenvector` (`Mathlib/LinearAlgebra/Eigenspace/Basic.lean`).
- `Matrix.spectrum_transpose` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`): over a field,
  `spectrum K Aᵀ = spectrum K A`.
- `Real.inner_le_Lp_mul_Lq_of_nonneg` (`Mathlib/Analysis/MeanInequalities.lean`): for
  `p.HolderConjugate q` and nonnegative `f`, `g` on `s`,
  `∑ i ∈ s, f i * g i ≤ (∑ i ∈ s, f i ^ p) ^ (1 / p) * (∑ i ∈ s, g i ^ q) ^ (1 / q)`.
- `spectrum.unit_smul_eq_smul` (`Mathlib/Algebra/Algebra/Spectrum/Basic.lean`):
  `spectrum R (r • a) = r • spectrum R a` for a unit `r`.
- `Matrix.BlockTriangular.det` (`Mathlib/LinearAlgebra/Matrix/Block.lean`): for `M` block
  triangular for `b` into a linear order, `M.det` is the product of the determinants of the
  diagonal blocks `M.toSquareBlock b a`.
- `Matrix.IsIrreducible` (`Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`): entrywise
  nonnegative, and the quiver of positive entries is strongly connected by paths of positive
  length.
- `Equiv.Perm.IsCycle`, `Equiv.Perm.IsCycle.two_le_card_support`
  (`Mathlib/GroupTheory/Perm/Cycle/Basic.lean`).

### From Tau Ceti

- `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul` (`TauCeti/LinearAlgebra/Eigenspace/Matrix.lean`):
  over a field, `μ ∈ spectrum K A ↔ ∃ v, v ≠ 0 ∧ A *ᵥ v = μ • v`.
- `Matrix.exists_mulVec_eq_smul_of_nonneg`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`): for `[Nonempty n]` and a real
  `A` with nonnegative entries, there is `r ≥ 0` with
  `spectralRadius ℂ (A.map (↑)) = ENNReal.ofReal r` and `v ≥ 0`, `v ≠ 0`, `A *ᵥ v = r • v`.
- `Matrix.IsIrreducible.exists_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`): for `[Nonempty n]` and an
  irreducible real `A`, there are `r > 0` and `v` with positive entries and `A *ᵥ v = r • v`.
- `Matrix.spectralRadius_eq_of_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`): for `[Nonempty n]`, a real `A`
  with nonnegative entries and `v` with positive entries, `A *ᵥ v = r • v` gives
  `spectralRadius ℂ (A.map (↑)) = ENNReal.ofReal r`.

### From TauCetiRoadmap.RegularSplittingsAndMMatrices

- 1.3 `spectralRadius_map_lt_one_iff`: for a real `B : Matrix ι ι ℝ` with nonnegative entries,
  `spectralRadius ℂ (B.map (↑)) < 1 ↔ IsUnit (1 − B) ∧ ∀ i j, 0 ≤ (1 − B)⁻¹ i j`.

## References

- [Ostrowski 1951] A. Ostrowski, Ueber das Nichtverschwinden einer Klasse von Determinanten und
  die Lokalisierung der charakteristischen Wurzeln von Matrizen, Compositio Math. 9 (1951),
  209–226. [Numdam](https://www.numdam.org/item/CM_1951__9__209_0/)
- [Varga 1965] R. S. Varga, Minimal Gerschgorin sets, Pacific J. Math. 15 (1965), 719–729.
  [MSP](https://msp.org/pjm/1965/15-2/pjm-v15-n2-p28-p.pdf)
- [Varga and Krautstengl 1999] R. S. Varga and A. Krautstengl, On Geršgorin-type problems and
  ovals of Cassini, Electron. Trans. Numer. Anal. 8 (1999), 15–20.
  [ETNA](https://etna.ricam.oeaw.ac.at/vol.8.1999/pp15-20.dir/pp15-20.pdf)
- [Varga 2001] R. S. Varga, Geršgorin-type eigenvalue inclusion theorems and their sharpness,
  Electron. Trans. Numer. Anal. 12 (2001), 113–133.
  [ETNA](https://etna.ricam.oeaw.ac.at/vol.12.2001/pp113-133.dir/pp113-133.pdf)
- [Brualdi 1982] R. A. Brualdi, Matrices, eigenvalues, and directed graphs, Linear Multilinear
  Algebra 11 (1982), 143–165.
