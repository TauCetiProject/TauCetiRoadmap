# Roadmap: Barnes–Wall lattices

**Summary.** The Barnes–Wall lattices are a family of lattices of rank `2^(n+1)`, one for each
`n ≥ 0`, built from the Gaussian integers `ℤ[i]` and `φ = 1 + i`. This roadmap takes the
Gaussian-integer description of Grigorescu and Peikert: `BW_n` is the set of `ℤ[i]`-vectors
indexed by the `N = 2ⁿ` points of `𝔽₂ⁿ` spanned by the values on `{0, φ}ⁿ` of the multilinear
monomials. It is the `ℤ[i]`-span of the `N` vectors equal to `φ^|S|` on the points whose
coordinates in `S` are all `1`, and `0` elsewhere. As a real lattice it carries the real part of
the Hermitian product.

The headline theorems:

- *Structure.* `BW_{n+1}` consists of the pairs `(u, u + φv)` with `u, v` in `BW_n`; the real
  Gram determinant is `2^(n·2ⁿ)`; Hermitian products are divisible by `φⁿ`; the minimum squared
  norm is `N`; and the dual lattice is `φ⁻ⁿ BW_n`.
- *Symmetry and `E₈`.* Every affine bijection of `𝔽₂ⁿ`, acting on coordinates, preserves `BW_n`.
  With half the inner product, `BW_2` is isometric to the `E₈` root lattice.
- *List decoding.* For a set of points in `ℂ^ι`, `ι` nonempty, at pairwise squared distance at
  least `d`, any ball of squared radius `d/2` contains at most `4|ι|` of them (a Johnson-type
  bound). For `BW_n` this is attained: some ball of squared radius `N/2` contains exactly `4N`
  lattice points. For `ε > 0` every ball of squared radius `(1 − ε)N` contains at most
  `4 (1/ε)^(16n)` lattice points, and for `2⁻ⁿ ≤ ε ≤ 1` some such ball contains at least
  `2^((n − log₂(1/ε)) · log₂(1/(2ε)))`.

The roadmap builds on Tau Ceti's integral lattices, whose classification of even unimodular
lattices of rank eight identifies the `E₈` case, and on Mathlib's Gaussian integers and its
transvection decomposition of matrices. Layer 1 builds the lattice and its invariants, Layer 2
its symmetries and the `E₈` case, Layer 3 the list-decoding bounds.

## Conventions

- Indexing. `BW_n` follows Grigorescu–Peikert: `n` is the number of variables, `N = 2ⁿ` the
  complex dimension, and the real rank is `2N = 2ⁿ⁺¹`. Up to similarity `BW_n` is the real
  Barnes–Wall lattice of dimension `2ⁿ⁺¹`, Nebe–Rains–Sloane's `L_m` with `m = n + 1`, often
  written `BW_{2^m}`: `BW_0` is the square lattice `ℤ²`, `BW_1` is `D₄`, `BW_2` is `E₈` (2.2)
  and `BW_3` is the 16-dimensional Barnes–Wall lattice `Λ₁₆`. Of this identification only
  `n = 2` is a target here.
- `X = 𝔽₂ⁿ` is `Fin n → ZMod 2`, with `N = 2ⁿ` points (one point for `n = 0`); vectors are
  functions `X → ℤ[i]`, with `ℤ[i]` Mathlib's `GaussianInt`, and are compared with complex vectors
  through `GaussianInt.toComplex`. `φ = 1 + i` is `bwPhi`.
- For `S ⊆ Fin n`, `bwGenerator n S x = φ^|S|` if `x i = 1` for all `i ∈ S`, and `0` otherwise;
  `barnesWall n` is their `ℤ[i]`-span. `bwGenerator n ∅` is the all-ones vector `𝟙`.
- `h(w, z) = Σₓ w(x) conj(z(x))` is the Hermitian product, `‖w‖² = Σₓ |w(x)|²`
  (`Zsqrtd.norm`), and the real inner product is `Re h`. A complex vector is a vector of
  `ℝ^(2N)` through real and imaginary parts, and `Re h` is the Euclidean inner product there.
- For `n` and `n + 1`, `𝔽₂ⁿ⁺¹` is split by the first coordinate: `Fin.cons 0 y` and
  `Fin.cons 1 y`, `y ∈ 𝔽₂ⁿ`, are the two halves, and `(u, u')` is the vector equal to `u` on the
  first half and to `u'` on the second.
- `bwList n r η` is the set of `w ∈ BW_n` with `Σₓ |r(x) − w(x)|² ≤ η N`: the list at relative
  squared distance `η` of Grigorescu–Peikert, for a received word `r : X → ℂ`.
- `2 = (1 − i)φ`, `φ² = 2i`, `conj φ = −iφ`: so `2` and `conj φ` are multiples of `φ` in `ℤ[i]`,
  and `φ^m = (2i)^⌊m/2⌋ φ^(m mod 2)`.

## Layer 1: the lattice and its invariants

### 1.1 The squaring construction

`mem_barnesWall_succ_iff`: `w ∈ BW_{n+1}` if and only if there are `u, v ∈ BW_n` with
`w = (u, u + φv)`, that is `w(Fin.cons 0 y) = u(y)` and `w(Fin.cons 1 y) = u(y) + φ v(y)`.

This is Grigorescu–Peikert's recursive Definition 1.1 (p. 2). The generators used here are the
rows of their Kronecker power `[[1, 1], [0, φ]]^⊗n`, which they say generate `BW_n` (p. 2,
after Definition 1.1); the definition is also their Lemma 1.7 (the multilinear-polynomial form,
p. 5) without its summand `φⁿ ℤ[i]^N`, which 3.4's route shows lies in the span. The statement
is proved, for the same lattice on recursively indexed coordinates, in google-deepmind's
formal-papers-2026 (`mem_barnesWallLattice_succ_iff`; Scope and ownership).

Route (proved here). Write `S ⊆ Fin (n+1)` as `succ '' S'` or `insert 0 (succ '' S')`. In the
first case `bwGenerator (n+1) S (Fin.cons b y) = bwGenerator n S' y` for both `b`, so the generator
is `(g, g)` with `g = bwGenerator n S'`; in the second its value is `0` on the first half and
`φ · bwGenerator n S' y` on the second, so it is `(0, φg)`. The set of pairs `(u, u + φv)` with
`u, v ∈ BW_n` is a `ℤ[i]`-submodule (the conditions are linear in `u, v`) containing every
generator (`v = 0`, resp. `u = 0`), so it contains `BW_{n+1}`. Conversely `u ↦ (u, u)` and
`v ↦ (0, φv)` are `ℤ[i]`-linear and send the generators of `BW_n` to generators of `BW_{n+1}`,
so they map `BW_n` into `BW_{n+1}`, and `(u, u + φv)` is their sum.

*Needs:* nothing beyond the definitions.

### 1.2 Basis and determinant

`basis_and_det_barnesWall`: the `2N` vectors `iᵉ · bwGenerator n S`, `e ∈ {0, 1}`, are
`ℤ`-linearly independent and span `BW_n` over `ℤ`, and the determinant of their Gram matrix for
`Re h` is `2^(n·2ⁿ)`.

The volume of `BW_n` is `2^(nN/2)` (Grigorescu–Peikert, footnote 1, p. 3); the Gram determinant
is its square.

Route (proved here). Spanning: `ℤ[i] = ℤ + ℤi`, so the `ℤ[i]`-span of the generators is the
`ℤ`-span of the generators and their multiples by `i`. Identify a point `x` with its support
`T = {j : x j = 1}`; then `bwGenerator n S` is `φ^|S|` at `T ⊇ S` and `0` elsewhere. Order the
subsets by a linear order extending inclusion, and the real coordinates of the point `T` as
(real, imaginary). The `2N × 2N` real matrix whose rows are the vectors `g_S`, `i g_S` is then
block triangular with `2 × 2` diagonal blocks `[[a, b], [−b, a]]`, `a + bi = φ^|S|`, of
determinant `|φ^|S||² = 2^|S|`. Its determinant is `±∏_S 2^|S| = ±2^(n 2^(n−1))`, which is
nonzero, so the rows are linearly independent over `ℝ`, hence over `ℤ`. The Gram matrix is that
matrix times its transpose, with determinant `2^(n 2ⁿ)`.

*Needs:* nothing beyond the definitions.

Checks.

- The Gram determinants are `1, 4, 256` for `n = 0, 1, 2`, and `2^(n·2ⁿ)` for `n ≤ 5`, computed
  exactly from the generators.
- Without the factors `φ^|S|` the indicator vectors are unitriangular and span all of `ℤ[i]^N`
  (Gram determinant `1`): the factors are what makes the lattice.

### 1.3 Divisibility of inner products and norms

`dvd_inner_and_norm_barnesWall`: for `w, z ∈ BW_n`, `φⁿ` divides `h(w, z)` in `ℤ[i]`; and for
`n ≥ 1`, `2^(⌊n/2⌋ + 1)` divides `‖w‖²`.

So `2^(−⌊n/2⌋) Re h` is an even integral form on `BW_n` for `n ≥ 1`. The first claim is proved
in a rescaled model in google-deepmind's formal-papers-2025
(`one_sub_I_pow_mul_inner_mem_gaussianInt`; Scope and ownership); the norm claim is not.

Route (proved here). Induction on `n` with 1.1; for `n = 0` the first claim is trivial (`φ⁰ = 1`).
For `w = (u, u + φv)` and `z = (u', u' + φv')` with `u, v, u', v' ∈ BW_n`,
`h(w, z) = 2h(u, u') + conj(φ) h(u, v') + φ h(v, u') + 2h(v, v')`. Each of `2`, `conj φ`, `φ` is a
multiple of `φ` and each `h` is a multiple of `φⁿ`, so `h(w, z)` is a multiple of `φⁿ⁺¹`. For the
norms, `‖w‖² = h(w, w) = 2‖u‖² + 2 Re(conj(φ) h(u, v)) + 2‖v‖²`, using `h(v, u) = conj h(u, v)`.
Write `m = n + 1`. The element `conj(φ) h(u, v)` is a multiple of `φ^m = (2i)^⌊m/2⌋ φ^(m mod 2)`,
so its real part is a multiple of `2^⌊m/2⌋`, and the middle term of `2^(⌊m/2⌋+1)`. If `n ≥ 1`, the
induction hypothesis makes `2‖u‖²` and `2‖v‖²` multiples of `2^(⌊n/2⌋+2)`, and
`⌊n/2⌋ + 2 ≥ ⌊m/2⌋ + 1`. If `n = 0`, then `m = 1` and every term is even.

*Needs:* 1.1.

Checks.

- `n = 0` is excluded from the norm claim: `‖𝟙‖² = 1` in `BW_0 = ℤ[i]`.
- For `n ≤ 5`, every entry of the Gram matrix of 1.2 is a multiple of `2^⌊n/2⌋` and every
  diagonal entry of `2^(⌊n/2⌋+1)`, and all Hermitian products of generators are multiples of `φⁿ`.

### 1.4 The minimum

`isLeast_norm_barnesWall`: the least squared norm of a nonzero vector of `BW_n` is `2ⁿ`.

Grigorescu–Peikert, p. 3 ("a simple induction proves that the minimum distance of `BW_n` is
`√N`"). Both bounds are proved in formal-papers-2026, and the lower bound in a rescaled model in
formal-papers-2025 (Scope and ownership).

Route (proved here). `‖𝟙‖² = 2ⁿ` and `𝟙 ∈ BW_n`. Lower bound by induction: a nonzero Gaussian
integer has norm at least `1`. For `w = (u, u + φv) ≠ 0`: if `v = 0`, `u ≠ 0` and
`‖w‖² = 2‖u‖² ≥ 2ⁿ⁺¹`; if `u = 0`, `‖w‖² = ‖φv‖² = 2‖v‖² ≥ 2ⁿ⁺¹`; if `u, v ≠ 0` and
`u + φv ≠ 0`, both halves are nonzero vectors of `BW_n` (`u + φv ∈ BW_n` as `BW_n` is a
`ℤ[i]`-module), so `‖w‖² ≥ 2 · 2ⁿ`; if `u + φv = 0`, `‖w‖² = ‖u‖² = ‖φv‖² = 2‖v‖² ≥ 2ⁿ⁺¹`.

*Needs:* 1.1.

### 1.5 The dual lattice

`dual_barnesWall`: a vector `y : X → ℂ` has `Re h(y, w) ∈ ℤ` for every `w ∈ BW_n` if and only if
`φⁿ y ∈ BW_n`.

So for even `n` the form `2^(−n/2) Re h` makes `BW_n` unimodular, and for odd `n` the dual for
`2^(−(n−1)/2) Re h` is `φ⁻¹ BW_n`, the image of `BW_n` under a similarity halving that form:
`BW_n` is `2`-modular.

formal-papers-2025 proves this statement in a rescaled model with the Hermitian `ℤ[i]`-dual in
place of the real one (`mem_barnesWallLattice_iff_dual`; Scope and ownership).

Route (proved here). If `φⁿ y = w'` with `w' ∈ BW_n`, then `h(y, w) = φ⁻ⁿ h(w', w) ∈ ℤ[i]`
by 1.3, so its real part is an integer. Conversely let `b_1, …, b_{2N}` be the basis of 1.2 and
`Γ` its Gram matrix (`det Γ = 2^(nN)`), and put `e_j = φ⁻ⁿ b_j`. By the first part
`A_{jk} = Re h(e_j, b_k)` is an integer matrix. Multiplication by a complex number `c` on one
coordinate is the real map `[[a, −b], [b, a]]`, `a + bi = c`, of determinant `|c|²`; so
multiplication by `φ⁻ⁿ` on `ℂ^X ≅ ℝ^(2N)` has determinant `2^(−nN)`, and `A = PΓ` with `P` its
matrix in the basis `b`. Hence `det A = 1` and `A⁻¹` is an integer matrix. The `e_j` are a real
basis; write `y = Σ t_j e_j`. The integers `c_k = Re h(y, b_k)` satisfy `c = tA`, so `t = cA⁻¹`
is an integer vector and `φⁿ y = Σ t_j b_j ∈ BW_n`.

*Needs:* 1.2, 1.3.

Check. For `n ≤ 4` the matrix `A`, computed exactly, is an integer matrix of determinant `1`.

### Examples

- `BW_0 = ℤ[i]` (the square lattice of rank `2`), `BW_1` has rank `4` and minimum `2`, `BW_2`
  has rank `8` and minimum `4` (2.2), and `BW_3` has rank `16` and
  minimum `8`.
- Enumeration with 1.1 gives `4, 24, 240, 4320` vectors of minimum norm for `n = 0, 1, 2, 3`.

### Dependencies

Mathlib only (Gaussian integers).

## Layer 2: symmetries and the `E₈` case

### 2.1 Affine symmetries

`comp_affineEquiv_mem_barnesWall_iff`: for every affine bijection `α` of `𝔽₂ⁿ` and every
`w : X → ℤ[i]`, `w ∘ α ∈ BW_n` if and only if `w ∈ BW_n`.

For the real Barnes–Wall lattices, the affine group `AGL(m, 2)` permuting coordinates is among the
generators of the real Clifford group (Nebe–Rains–Sloane, Theorem 2.2, p. 4), which is the
automorphism group of the balanced Barnes–Wall lattice (Proposition 5.3, p. 15); 2.1 is the
corresponding statement in the Gaussian model.

Route (proved here). Composing with a bijection is a `ℤ[i]`-linear map, so it suffices
that for each map in a generating set the generators of `BW_n` are sent into `BW_n`; applying
this to `α` and to `α⁻¹` gives the equivalence. `α(x) = Lx + t` with `L` the linear part. By the
transvection decomposition over the field `ZMod 2`, the matrix of `L` is a product of
transvections, a diagonal matrix and transvections; the diagonal matrix is invertible, so its
entries are nonzero elements of `ZMod 2`, all `1`. So `α` is a composite of translations by
basis vectors `e_j` and transvections `x ↦ x + x_j e_i`, `i ≠ j` (the transvection by `c = 0` is
the identity). Write `g_S = bwGenerator n S` and `[P]` for `1` or `0`.

- Translation by `e_j`: if `j ∉ S`, `g_S(x + e_j) = g_S(x)`. If `j ∈ S`, with `S' = S ∖ {j}`,
  `[x_j + 1 = 1] = 1 − [x_j = 1]`, so `g_S(x + e_j) = φ g_{S'}(x) − g_S(x)`.
- Transvection `x ↦ x'`, `x'_i = x_i + x_j`: if `i ∉ S`, nothing changes. If `i ∈ S`, put
  `S' = S ∖ {i}` and use `[x_i + x_j = 1] = [x_i = 1] + [x_j = 1] − 2[x_i = 1][x_j = 1]`. If
  `j ∈ S'`, `g_S(x') = φ g_{S'}(x) − g_S(x)`. If `j ∉ S'`,
  `g_S(x') = g_S(x) + g_{S' ∪ {j}}(x) − (1 − i) g_{S ∪ {j}}(x)`, as `2φ^|S| = (1 − i)φ^(|S|+1)`.

*Needs:* nothing beyond the definitions; Mathlib's transvection decomposition.

Check. For `n = 1, 2, 3` all `2, 24, 1344` affine bijections of `𝔽₂ⁿ` send every generator into
`BW_n`.

### 2.2 `BW_2` is `E₈`

`exists_equiv_typeE₈RootLattice`: there is a `ℤ`-linear bijection `e` from `BW_2` onto the
carrier of Tau Ceti's `typeE₈RootLattice` with `form(e w, e z) = Re h(w, z) / 2`.

Nebe–Rains–Sloane, p. 14, note that the real Barnes–Wall lattice of rank `8` is a version of the
root lattice `E₈`.

Route (proved here). Let `V = (X × Fin 2 → ℚ)` (real and imaginary parts), and let `b` be the
eight vectors of 1.2 for `n = 2` in `V`; they are a `ℚ`-basis (1.2). Let `G` be half their
Gram matrix. By 1.3 for `n = 2` (`φ² = 2i`), every entry of the Gram matrix is even, so `G` is an
integer symmetric matrix, and every diagonal entry is a multiple of `4`, so the diagonal of `G`
is even. Let `L = IntegralLattice.ofGramMatrix b G`; its carrier is the `ℤ`-span of `b`, which is
`BW_2` (1.2), and its form is half the coordinate dot product of `V` (the two agree on the
basis), so `L` is positive definite. `L` is even (`isEven_iff_forall_norm`: the norm of
`Σ c_j b_j` is `Σ c_j² G_jj + 2 Σ_{j<k} c_j c_k G_jk`), its rank is `8`, and its Gram determinant
is `det G = 2⁸ / 2⁸ = 1` (1.2 with `n = 2`), so it is unimodular
(`isUnimodular_iff_natAbs_gramDet_eq_one`). Tau Ceti's classification of even unimodular positive
definite lattices of rank eight gives an isometry from `typeE₈RootLattice` to `L`; the inverse of
its carrier equivalence (`Isometry.carrierEquiv`, which preserves the forms by `Isometry.map_app`),
composed with the identification of `BW_2` with the carrier of `L`, is `e`.

*Needs:* 1.2, 1.3; Tau Ceti's integral lattices and their `E₈` classification.

Check. Half the Gram matrix of 1.2 for `n = 2` is an integer matrix with even diagonal and
determinant `1`.

### Examples

- With Tau Ceti's `kissingNumber_typeE₈RootLattice`, 2.2 gives `240` vectors of minimum norm in
  `BW_2`, matching the enumeration in Layer 1.
- Transvections and translations generate the action of `AGL(3, 2)`, of order `1344`, on
  `𝔽₂³`; 2.1 makes it act on `BW_3`.
- Grigorescu–Peikert's map `T(w₀, w₁) = (φ/2)(w₀ + w₁, w₀ − w₁)` on the two halves (Fact 3.1,
  p. 10) maps `BW_{n+1}` onto itself, by 1.1: for `w = (u, u + φv)`, `T w = (a, a + φb)` with
  `a = φu + iv` and `b = −u − φv` in `BW_n`, using `φ² = 2i`; and `T²` is multiplication by `i`.

### Dependencies

Layer 1; Mathlib's transvections; Tau Ceti's `IntegralLattice` (`ofGramMatrix`, evenness,
unimodularity, isometries) and its `E₈` root lattice.

## Layer 3: list decoding

### 3.1 A Johnson-type bound

`johnson_bound`: let `ι` be a nonempty finite type and `A ⊆ ℂ^ι` with
`Σᵢ |a_i − b_i|² ≥ d` for distinct `a, b ∈ A`. For every `r ∈ ℂ^ι`, at most `4|ι|` points of `A`
lie within squared distance `d/2` of `r`; and for `ε > 0` and `d > 0`, the points of `A` within
squared distance `d(1/2 − ε)` of `r` are finitely many, at most `1/(2ε)`.

Grigorescu–Peikert, Lemma 2.3, p. 7, state this for lattices and refer to other works for the
proof; it holds for any such set.

Route (proved here). Write `⟨·, ·⟩ = Re h` on `ℂ^ι ≅ ℝ^(2|ι|)`, `y_a = a − r`. If two distinct
points `a, b` are in a list, `2⟨y_a, y_b⟩ = ‖y_a‖² + ‖y_b‖² − ‖a − b‖²`.

- First claim. For distinct `a, b` in the list, `⟨y_a, y_b⟩ ≤ 0`. If some `y_a = 0`, any other
  `b` has `d ≤ ‖y_b‖² ≤ d/2`, so `d ≤ 0`, `y_b = 0` and `b = a`: the list is `{a}`, and
  `1 ≤ 4|ι|`. Otherwise the vectors are nonzero with pairwise nonpositive inner products, and
  every finite subfamily has at most `2 · 2|ι|` members by the lemma: *in a real inner product
  space of dimension `m`, a finite family of nonzero vectors with pairwise `⟨y_j, y_k⟩ ≤ 0` has at
  most `2m` members.* Proof by induction on `m` (`m = 0`: no nonzero vectors). Fix a member `v`
  and project the others to `v^⊥`, `y'_j = y_j − (⟨y_j, v⟩/‖v‖²)v`; then
  `⟨y'_j, y'_k⟩ = ⟨y_j, y_k⟩ − ⟨y_j, v⟩⟨y_k, v⟩/‖v‖² ≤ 0`. `y'_j = 0` means `y_j = cv` with
  `c < 0`; two such `j, k` would give `⟨y_j, y_k⟩ = cc'‖v‖² > 0`, so at most one is dropped, and
  the rest is a family as in the lemma in dimension `m − 1`: at most `2m − 2` members. So the
  list is finite with at most `4|ι|` points.
- Second claim. For distinct `a, b`, `⟨y_a, y_b⟩ ≤ d(1/2 − ε) − d/2 = −εd`. For `m` points,
  `0 ≤ ‖Σ y_a‖² ≤ m d(1/2 − ε) − m(m − 1)εd`; for `m ≥ 1` divide by `md > 0` to get `mε ≤ 1/2`.
  Every finite subset has at most `1/(2ε)` points, so the list is finite with that bound.

*Needs:* nothing beyond Mathlib's inner product spaces.

Checks.

- `ι` nonempty is needed: for `ι` empty and `d = 1`, `ℂ^ι` has one point, `A` = that point
  satisfies the hypothesis, and the list has `1 > 4 · 0` points.
- `d > 0` is needed in the second claim: `d = 0`, `ε = 1`, `A = {r}` gives a list of `1` point,
  and `1 > 1/2`.

### 3.2 The radius `N/2`

`encard_bwList_half`: for `r₀` the constant word `φ/2`, the list `bwList n r₀ (1/2)` has exactly
`4N = 2^(n+2)` points.

Grigorescu–Peikert, Corollary 2.4, p. 7 (the exact value by "an easy inductive argument").

Route (proved here). For a Gaussian integer `c = a + bi`,
`|c − φ/2|² = (a − 1/2)² + (b − 1/2)² ≥ 1/2`, with equality exactly for `c ∈ R = {0, 1, i, φ}`. So
`‖w − r₀‖² ≥ N/2` with equality exactly when all entries lie in `R`, and the list `L_n` is
`BW_n ∩ R^X`. `|L_0| = 4`. By 1.1, `(u, u')` is in `L_{n+1}` if and only if `u, u' ∈ L_n` and
`u' − u ∈ φBW_n`. For `u ∈ L_n`, `ū = φ𝟙 − u` is in `L_n` (`c ↦ φ − c` permutes `R`), differs from
`u` (`φ/2 ∉ ℤ[i]`), and `ū − u = φ(𝟙 − (1 − i)u) ∈ φBW_n`. If `u' ∈ L_n`, `u' ≠ u` and
`u' − u ∈ φBW_n`, then `‖u' − u‖² ≥ 2 · 2ⁿ` (1.4, as `‖φz‖² = 2‖z‖²`), while each entry has
`|u'_x − u_x|² ≤ 2` (differences within `R`); so every entry has `|u'_x − u_x|² = 2`, which in `R`
forces `u'_x = φ − u_x`, and `u' = ū`. Each `u` has exactly two partners, so `|L_{n+1}| = 2|L_n|`.

*Needs:* 1.1, 1.4.

Check. `|L_n| = 4, 8, 16, 32` for `n = 0, 1, 2, 3`, by enumeration of `BW_n ∩ R^X` (with 1.1 for
`n = 3`).

### 3.3 Polynomial list size below the minimum distance

`bwList_one_sub_le`: for `ε > 0` and every received word `r`, `bwList n r (1 − ε)` is finite with
at most `4 (1/ε)^(16n)` points.

Grigorescu–Peikert, Theorem 1.2, p. 3, proof pp. 8–9, with Lemmas 2.1, 2.5 and 2.6, pp. 7–8.

Route. Write `ℓ_n(η)` for a bound valid for `|bwList n r η|` uniformly in `r`, and `rsd` for
squared distance divided by the number of coordinates.

- Splitting (Lemma 2.1): for `r = (r₀, r₁)` and `w = (u, u + φv)` (1.1), the rsd `η` of `r, w`
  is `η₀/2 + η₁`, with `η₀` the rsd of `r₀, u` and `η₁` that of `(r₁ − u)/φ, v`, since
  `|φ|² = 2`. Swapping halves preserves `BW_{n+1}` (2.1 with the translation by `e_0`); so a
  list vector has rsd at most `η` on one half, and at a cost of a factor `2` that half is the
  first.
- Small radii: by 3.1 with `d = N` (1.4; `GaussianInt.toComplex` is injective), lists at rsd
  `1/2 −   δ`, `δ > 0`, have at most `1/(2δ)` points: `ℓ(5/12) ≤ 6`, `ℓ(1/4) ≤ 2`, `ℓ(7/16) ≤ 8`,
  `ℓ(1/2 −   ε) ≤ 1/(2ε)`, `ℓ(1/2 − ε/4) ≤ 2/ε`. A disk of squared radius below `1` contains at
  most `4` Gaussian integers (points at squared distance below `4` differ by at most `1` in each
  coordinate), so `ℓ_0(η) ≤ 4` for `η < 1`.
- Lemma 2.5, `ℓ_n(5/8) ≤ 4 · 24ⁿ`: split `η₀ ∈ [0, 5/12)` (then `η₁ ≤ 5/8`) and
  `η₀ ∈ [5/12, 5/8]` (then `η₁ ≤ 5/12`); `ℓ_n(5/8) ≤ 2 · 2 · 6 · ℓ_{n−1}(5/8)`.
- Lemma 2.6, `ℓ_n(3/4) ≤ 4 · 24^(2n)`: split `η₀` at `1/4` and `5/8` (then `η₁ ≤ 3/4, 5/8,
  7/16`); `ℓ_n(3/4) ≤ 2(2ℓ(3/4) + ℓ(5/8)² + 8ℓ(3/4)) ≤ (80 + 32) · 24^(2(n−1)) ≤ 4 · 24^(2n)`.
- Theorem 1.2, by induction on `n` for all `ε > 0` at once. If `ε > 1` the radius is negative
  and the list empty. If `4/5 < ε ≤ 1`, two list vectors are at squared distance at most
  `4N/5 < N`, so the list has at most one point. For `ε ≤ 4/5`, split `η₀` at `1/2 − ε` and
  `1 − 3ε/2` (then `η₁ ≤ 1 − ε`, `< 3/4`, `≤ 1/2 − ε/4`):
  `ℓ_n(1 − ε) ≤ (5/ε) ℓ_{n−1}(1 − ε) + 8 · 24^(2(n−1)) ℓ_{n−1}(1 − 3ε/2)`. With the induction
  hypothesis, at `ε` and at `3ε/2`, and `24² (2/3)^16 < 1`, this is at most
  `(1/ε)^(16(n−1)) (20/ε + 32) ≤ (52/ε)(1/ε)^(16(n−1)) ≤ 4 (1/ε)^(16n)`, the last step because
  `13 ε^15 ≤ 1` for `ε ≤ 4/5`.

Finiteness comes with each bound (3.1 and the product counts).

*Needs:* 1.1, 1.4, 2.1, 3.1.

### 3.4 A quasi-polynomial lower bound

`exists_bwList_one_sub_ge`: for `2⁻ⁿ ≤ ε ≤ 1` there is `r` with
`|bwList n r (1 − ε)| ≥ 2^((n − log₂(1/ε)) · log₂(1/(2ε)))`.

Grigorescu–Peikert, Theorem 1.3, p. 3, proof p. 10. Their proof uses the Reed–Muller description
of `BW_n` and the codewords given by subspaces (their Facts 2.7 and 2.8, from Forney and from
MacWilliams–Sloane); here 2.1 replaces them.

Route (proved here). Let `k` be the integer with `2^(k−1) < 2ⁿε ≤ 2^k`; as `1 ≤ 2ⁿε ≤ 2ⁿ`,
`0 ≤ k ≤ n` and `2ⁿε ≤ 2^k ≤ 2^(n+1)ε`. Let `r = φ^k δ₀`, with `δ₀` the indicator of `0 ∈ X`.

- For a linear subspace `H` of dimension `n − k`, `φ^k 𝟙_H ∈ BW_n`. For
  `H₀ = {x : x_j = 0 for j < k}`, `𝟙_{H₀} = Σ_{T ⊆ {0, …, k−1}} (−1)^|T| [T ⊆ supp x]`, so
  `φ^k 𝟙_{H₀} = Σ_T (−1)^|T| φ^(k−|T|) g_T ∈ BW_n`. Any `H` of the same dimension is `M H₀` for an
  invertible linear `M` (extend bases), and `𝟙_H = 𝟙_{H₀} ∘ M⁻¹`; apply 2.1. In particular
  (`k = n`) `φⁿ δ₀ ∈ BW_n`, and with the translations of 2.1, `φⁿ δ_x ∈ BW_n` for every `x`.
- `‖r − φ^k 𝟙_H‖² = |φ^k|² (|H| − 1) = 2^k(2^(n−k) − 1) = 2ⁿ − 2^k ≤ (1 − ε)2ⁿ`, as `0 ∈ H`.
- Distinct subspaces give distinct vectors, and there are at least `2^(k(n−k))` subspaces of
  dimension `n − k`: for each `k × (n − k)` matrix `C` over `ZMod 2`, the graph
  `{x : (x_j)_{j<k} = C (x_j)_{j≥k}}` has dimension `n − k`, and `C` is read off from it.
- The list is finite (3.3), so its `ncard` is at least `2^(k(n−k))`. Finally `k ≥ n − log₂(1/ε)
  ≥ 0` and `n − k ≥ log₂(1/(2ε))`; if `log₂(1/(2ε)) ≥ 0` the product of the lower bounds is at
  most `k(n − k)`, and otherwise it is `≤ 0 ≤ k(n − k)`.

*Needs:* 2.1, 3.3.

Checks.

- For `n ≤ 4` and every `k`, `φ^k 𝟙_H ∈ BW_n` for every subspace `H` of dimension `n − k`
  (`1, 7, 7, 1` subspaces for `n = 3`); for a hyperplane `H` (`k = 1`) the vector `𝟙_H` itself
  is not in `BW_n`, so the factor `φ^k` is needed.

### Examples

- Every list `bwList n r (1/2)` has at most `4N` points: by 1.4 distinct vectors of `BW_n` are at
  squared distance at least `N`, and `GaussianInt.toComplex` is injective, so 3.1 applies with
  `d = N` and `|X| = N`. With 3.2 the largest list at relative squared distance `1/2` has `4N`
  points (Grigorescu–Peikert, Corollary 2.4).
- For `n = 3` and `ε = 1/4`: `k = 1`, `r = φδ₀`, and the `7` hyperplanes give `7` lattice vectors
  at squared distance `6 = (1 − 1/4) · 8` from `r`; the bound of 3.4 is `2^((3 − 2) · 1) = 2`.

### Dependencies

Layers 1 and 2; Mathlib's inner product spaces and real powers.

## Scope and ownership

This roadmap defines the Barnes–Wall lattices, in Grigorescu–Peikert's Gaussian-integer model,
and owns their construction, determinant, divisibility and evenness, minimum, dual,
affine symmetries, the identification of `BW_2` with `E₈`, and the list-size bounds above. No
roadmap on main and neither pinned library defines them.

Already in the libraries, and therefore not targets:

- Tau Ceti: integral lattices, their isometries, evenness and unimodularity, the `E₈` root lattice
  with its `240` roots, and the classification of even unimodular positive definite lattices of
  rank eight, on which 2.2 rests.
- Mathlib: the Gaussian integers, their embedding into `ℂ`, and the transvection decomposition of
  matrices over a field.

Not treated: the kissing numbers of `BW_n` for general `n` (only `n = 2`, through `E₈`, appears,
as an Example); the full automorphism groups (investigated by Bolt, Room and Wall, and described
through the real and complex Clifford groups by Nebe–Rains–Sloane), of which only the affine
symmetries of 2.1 are treated; the identification of `BW_n` with the real Barnes–Wall lattices for
`n ≠ 2`, in particular of `BW_3` with `Λ₁₆`; Reed–Muller codes and the construction of `BW_n`
from them; bounded-distance and list-decoding algorithms and their running times.

**Prior formalization.** Four public Lean developments prove statements about Barnes–Wall lattices,
none with `sorry`. Two use the Gaussian-integer lattice of this roadmap, up to the indexing of
coordinates and a scaling, and prove the squaring construction 1.1, the minimum 1.4, the dual 1.5
and the divisibility of Hermitian products in 1.3. The other two treat real Barnes–Wall lattices in
other models. The first two do not have the Gram determinant `2^(n·2ⁿ)` of 1.2 or the norm
divisibility of 1.3, and none of the four has the affine symmetries of 2.1, an isometry of `BW_2`
with `E₈` or the list-size bounds of Layer 3. These are new here, as is Layer 1 for the lattice
indexed by `𝔽₂ⁿ` with the real inner product `Re h`. The definitions here are in
Grigorescu–Peikert's shape and none coincides with the definitions of these developments.

- [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026) by Google DeepMind
  (Apache-2.0), files `arxiv/2608.00601/Papers/arxiv_2608_00601/LatticeEquivalence.lean`,
  `DualDistance.lean` and `CodeDistance.lean`. It defines the lattice as the image of
  `ℤ[i]^(2ⁿ)` under the matrix `B_{n+1} = [[B_n, 0], [B_n, (1 + i) B_n]]`, `B_0 = 1`, on an index
  type built by iterated sums (`barnesWallGenerator`, `barnesWallLattice`). Matching the left
  summand with first coordinate `0`, this is `BW_n`. It proves 1.1 in that indexing
  (`mem_barnesWallLattice_succ_iff`) and 1.4
  (`two_pow_le_gaussianVecNormSq_of_mem_barnesWallLattice`,
  `exists_mem_barnesWallLattice_gaussianVecNormSq_eq_two_pow`). It also proves that its dual
  lattice is the dual for the real part of the Hermitian product (`mem_barnesWallDualLattice_iff`)
  and equals the lattice mapped by `2^(−n/2)` times some unitary map
  (`barnesWallDualLattice_eq_scaled_unitary_image`). That is weaker than 1.5, where the map is
  multiplication by `φ⁻ⁿ`.
- [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) by Google DeepMind
  (Apache-2.0), file `arxiv/2503.04101/Papers/arxiv_2503_04101/BarnesWall.lean`, definitions in
  `Defs.lean`. Its lattice (`barnesWallLattice`) in `ℂ^(2ⁿ)` is the `ℤ[i]`-span of the tensor
  products of `|0⟩` and `(1 + i)⁻¹(|0⟩ + |1⟩)`, which is `φ⁻ⁿ BW_n` after complementing every
  coordinate. It proves 1.5 in this model: a vector lies in the lattice if and only if its
  Hermitian product with every vector of `(1 + i)ⁿ` times the lattice is in `ℤ[i]`
  (`mem_barnesWallLattice_iff_dual`). This is the Hermitian `ℤ[i]`-dual, which equals the dual for
  `Re h` because `Re h(iy, w) = −Im h(y, w)`. It proves the first claim of 1.3
  (`one_sub_I_pow_mul_inner_mem_gaussianInt`), the lower bound of 1.4
  (`norm_ge_one_of_mem_barnesWallLattice`) and the `ℂ`-linear independence of the generators
  (`ketTilde_linearIndependent`), which gives the independence half of 1.2. It also proves that the
  group generated by the gates `S`, `e^(−iπ/4) H` and `CX` preserves the lattice
  (`bwCliffordGroup_mapsTo_barnesWallLattice`). The `CX` gates permute coordinates linearly, but
  that every affine permutation of 2.1 lies in this group is not proved there.
- [trureturing](https://github.com/the-omega-institute/trureturing) by the Omega Institute
  (Apache-2.0), files `D5/S3/VertexAlgebra/TwistedGround/BarnesWall/TensorGram.lean`,
  `TensorGramDet.lean` and `Rank128Lattice.lean`. It takes a rational basis of the real
  Barnes–Wall lattice of rank `2^l`, built from tensor products of `(1, 0)` and `(1, 1)` scaled by
  powers of `2` (after Keller, Roberts and Roberts). For odd `l` it proves that the normalized Gram
  matrix is an integer matrix of determinant `1` (`gram_det_one`), with even diagonal for `l ≥ 3`
  (`gram_diagonal_even`). With `l = n + 1`, this is the even unimodularity for even `n ≥ 2` that
  follows from 1.3 and 1.5 here, in another model.
- [formal-math](https://github.com/anthropics/formal-math) by Anthropic (Apache-2.0, Lean 4.34.1),
  files `lattices/proof/QL/P01/Twostep/BarnesWall.lean` and `BWGroup.lean`. It treats the real
  Barnes–Wall lattices `L_l ⊆ L'_l ⊆ ℚ^(2^l)` of rank `2^l` (the rank `2^(n+1)` of `BW_n` here is `l
  = n + 1`), the rational parts of Nebe–Rains–Sloane's balanced lattice over `ℤ[√2]`, with bases
  `2^⌈|S|/2⌉ u_S` and `2^⌊|S|/2⌋ u_S` built from the Kronecker power of `[[1, 1], [1, 0]]`
  (`isBasis_lat`, `isBasis_lat'`). `BarnesWall.lean` proves the inclusion of `L_l` in `L'_l` and its
  index (`bw_parts`), the action of a group `E` and an element `𝖩` (`bw_group`), and the dual of
  `L_l`, which is `L'_l` or `L_l` according to the parity of `l` (`sharp_lat`), the analogue of 1.5.
  `BWGroup.lean` proves that `E` is an extraspecial `2`-group (`isExtraspecial_pauli`), the
  `2`-modularity of the lattices of rank `4^j`, suitably scaled (`two_modular`), the unimodularity
  of `L_l` for odd `l` (`unimodular`), and that `L_3` is even and unimodular of rank `8`
  (`even_unimodular_three`). With Tau Ceti's classification the last gives an isometry of `L_3` with
  `E₈` in that model; 2.2 is the corresponding statement for `BW_2`.
- Reed–Muller codes are defined in `facebookresearch/atlas-lean`
  (`CSLibExt/Coding/ReedMuller.lean`) and in `cslib-community/cslib-frontier`
  (`CslibFrontier/Foundations/Data/Code/ReedMuller.lean`), and atlas-lean proves the `q`-ary
  Johnson bound for the Hamming metric (`qary_johnson_bound` in
  `MathlibExt/Combinatorics/Coding/JohnsonBound.lean`); none of these concerns lattices.

## Exact supplier contracts

### From Mathlib

- `GaussianInt.toComplex : GaussianInt →+* ℂ` (`NumberTheory/Zsqrtd/GaussianInt.lean`), used in
  the statements, and `GaussianInt.toComplex_injective`, used in 3.3 and in an Example of
  Layer 3.
- `Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec`
  (`LinearAlgebra/Matrix/Transvection.lean`): over a field, every square matrix is a product of
  transvections, a diagonal matrix and transvections; used in 2.1.
- `AffineEquiv.linear` (`LinearAlgebra/AffineSpace/AffineEquiv.lean`): the linear part of an affine
  bijection; used in 2.1.

### From Tau Ceti

All in `TauCeti/LinearAlgebra/IntegralLattice/`, namespace `TauCeti.IntegralLattice`; used in
2.2.

- `ofGramMatrix (b : Basis ι ℚ V) (G : Matrix ι ι ℤ) (hG : G.IsSymm)` (`Basic.lean`): the
  lattice spanned by `b` with Gram matrix `G`.
- `isEven_iff_forall_norm` (`Even.lean`): `L.IsEven ↔ ∀ x, ∃ z, L.norm x = 2 * z`.
- `isUnimodular_iff_natAbs_gramDet_eq_one (e : Basis ι ℤ L)` (`Unimodular.lean`).
- `IsPosDef.nonempty_isometry_typeE₈RootLattice_of_isEven` (`PosDef/SmallRankUnimodular.lean`):
  for `L.IsPosDef`, `L.IsUnimodular`, `L.IsEven` and `finrank ℤ L = 8`, there is an isometry from
  `typeE₈RootLattice` to `L`.
- `Isometry.carrierEquiv` and `Isometry.map_app` (`Isometry/Basic.lean`): the carrier
  equivalence of an isometry and the preservation of the form.
- `typeE₈RootLattice` (`RootLattice/TypeE/Basic.lean`), and `kissingNumber_typeE₈RootLattice`
  (`RootLattice/TypeE/Roots.lean`) for the Example of Layer 2.

## References

- E. Grigorescu and C. Peikert, *List decoding Barnes–Wall lattices*, arXiv:1112.1994v2 (2012);
  Computational Complexity Conference 2012. Definition 1.1, Lemma 1.7, footnote 1, Lemmas
  2.1–2.6, Corollary 2.4, Theorems 1.2 and 1.3, Fact 3.1.
- G. Nebe, E. M. Rains and N. J. A. Sloane, *The invariants of the Clifford groups*,
  arXiv:math/0001038v2 (2000); Des. Codes Cryptogr. 24 (2001), 99–122. Theorem 2.2, Section 5.
- E. S. Barnes and G. E. Wall, *Some extreme forms defined in terms of abelian groups*, J.
  Austral. Math. Soc. 1 (1959), 47–63 (the original construction, cited through the two works
  above).
