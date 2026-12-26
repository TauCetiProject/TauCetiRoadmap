# Roadmap: Metzler matrices and positive systems

**Summary.** A real square matrix is Metzler when its off-diagonal entries are nonnegative. These
are exactly the matrices `M` for which the flow of `x' = M x` keeps the nonnegative orthant
invariant: the matrices of compartmental models and of continuous-time Markov chains. A Metzler
matrix is a nonnegative matrix shifted by a multiple of the identity, so Perron–Frobenius theory
moves from the spectral radius to the largest real part of an eigenvalue, and stability becomes a
statement about one eigenvalue and one positive vector. Matrices are real, on a finite index set
that may be empty.

The headline theorems are these.

- *The Metzler–Hurwitz theorem.* For a Metzler `M` the following are equivalent: every eigenvalue
  has negative real part; `M` is invertible and `-M⁻¹` has nonnegative entries; for every `b ≥ 0`
  the equation `M x + b = 0` has exactly one solution `x ≥ 0`; `M ξ < 0` for some `ξ > 0`;
  `ηᵀ M < 0` for some `η > 0`; `Mᵀ P + P M` is negative definite for some positive diagonal `P`;
  every nonzero `ζ ≥ 0` has `(M ζ)ᵢ < 0` for some `i`. Then `(-M⁻¹)ᵢⱼ > 0` exactly when a chain
  of positive off-diagonal entries leads from `i` to `j`. Stability can also be tested on a Schur
  complement of a block decomposition, or on the leading principal minors of `-M`.
- *Positive systems.* The solutions of `x' = M x + B u` stay nonnegative for every nonnegative
  initial state and every continuous input `u ≥ 0` exactly when `M` is Metzler and `B ≥ 0`. If
  moreover `M` is Hurwitz and `C`, `D ≥ 0`, then for `Re s ≥ 0` every entry of the transfer
  matrix `C (s − M)⁻¹ B + D` has modulus at most the corresponding entry of its value at `s = 0`.
- *Compartmental matrices and traps.* If `C` is Metzler with nonpositive column sums, every
  eigenvalue of `C` is `0` or has negative real part; `C` is Hurwitz exactly when from every
  compartment a chain of flows reaches a compartment with outflow; otherwise `0` is a semisimple
  eigenvalue whose algebraic multiplicity is the number of simple traps, the final classes of the
  flow graph without outflow.
- *Kamke–Müller.* If a time-dependent vector field is, at each time, Lipschitz with a common
  constant and quasimonotone on a set closed under the coordinatewise maximum, a sub-solution that
  starts below a super-solution stays below it.

The roadmap builds on Tau Ceti's Perron–Frobenius theorems for nonnegative and irreducible matrices,
its Metzler matrices with their reachability relation and the sign of their exponential, and its
Neumann criterion for `1 − B`; on LinearSystemsAndControl (Hurwitz and Schur stable matrices, the
Lyapunov inequality); and on ReducibleNonnegativeMatrices (classes, substochastic matrices,
multiplicity and index of the spectral radius), which carries the trap theorem. Layer 1 is
Perron–Frobenius, Layer 2 the stability tests, Layer 3 positive systems, Layer 4 Kamke–Müller and
Layer 5 traps.

## Conventions

- **Matrices and vectors.** `n` is a finite type with decidable equality, possibly empty; a
  matrix is `Matrix n n ℝ`, a vector `n → ℝ` with the pointwise order, so `x ≤ y` means `xᵢ ≤ yᵢ`
  for every `i`. `M *ᵥ x` is the column vector `M x` and `w ᵥ* M` the row vector `wᵀ M`. The
  conditions `ξ > 0` and `M ξ < 0` in prose mean every entry positive, every entry negative,
  written entrywise in Lean. `diagonal d` is the diagonal matrix with entries `d`.
- **Metzler, reachability.** Metzler matrices, the relation "leads to" and irreducible
  generators are Tau Ceti's `Matrix.IsMetzler`, `Matrix.LeadsTo` and
  `Matrix.IsIrreducibleGenerator` (the notions of ContinuousTimeMarkovChains 1.1):
  `Matrix.LeadsTo M i j` means that `j` is reached from `i` by a chain, possibly empty, of steps
  `a → b` with `a ≠ b` and `0 < M a b`; the diagonal plays no role.
- **Stability.** `IsHurwitz` and `IsSchurStable` are copied verbatim from LinearSystemsAndControl
  5.1: every complex eigenvalue of the complexified matrix has negative real part, respectively
  modulus less than one. With an empty index set every matrix is both.
- **Inverses.** `M⁻¹` is Mathlib's inverse, `0` for a singular matrix; every statement that uses an
  inverse either assumes or proves invertibility, or is false on both sides at the junk value
  (2.4, where `D` not Hurwitz makes both sides false).
- **Classes.** For Layer 5, `Class A`, its order and `classOf A i` are copied verbatim from the
  Conventions of ReducibleNonnegativeMatrices: the strongly connected components of the quiver
  `Matrix.toQuiver A` (an arrow `i ⟶ j` when `0 < A i j`), ordered by reachability. For a
  compartmental `C` they are taken for `Cᵀ`, whose arrows `i ⟶ j` are the positive flows from
  `i` to `j`; a class is final when it is maximal (`IsMax`).
- **Compartments.** For a compartmental `C` (5.1), `C i j` with `i ≠ j` is the rate of flow from
  `j` to `i` and `fⱼ = −Σᵢ C i j ≥ 0` is the rate of outflow from `j` to the environment; this is
  the column convention of Bullo, Definition 10.9, in which `q' = C q + u` and the total mass
  `Σ qᵢ` changes at rate `−Σ fⱼ qⱼ + Σ uⱼ`.

## Layer 1: the Perron–Frobenius theorem for Metzler matrices

### 1.1 The dominant eigenvalue

Prove `IsMetzler.exists_dominant_eigenvalue`: a Metzler `M` on a nonempty index set has a real
eigenvalue `r` with a nonzero eigenvector `v ≥ 0` and a nonzero left eigenvector `w ≥ 0`
(`wᵀ M = r wᵀ`), and every other complex eigenvalue `μ` has `Re μ < r`.

(Bullo, Theorem 10.2 (i)–(ii), p. 169, with `≥` for the real parts; the strict inequality for
`μ ≠ r` is proved here.)

Route. Pick `γ ≥ 0` with `γ ≥ −M i i` for all `i`; `B = M + γ 1` is nonnegative. Tau Ceti
`Matrix.exists_mulVec_eq_smul_of_nonneg` gives `ρ ≥ 0`, the spectral radius of `B`, and `v ≥ 0`,
`v ≠ 0`, with `B v = ρ v`; put `r = ρ − γ`, so `M v = r v`. If `μ` is an eigenvalue of `M`, then
`μ + γ` is an eigenvalue of `B` (the same eigenvector,
`Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`), so `‖μ + γ‖ ≤ ρ` (`spectralRadius` is the
supremum of the moduli over the spectrum, `le_iSup₂`). Hence `Re μ + γ ≤ ‖μ + γ‖ ≤ ρ`, that is `Re μ ≤ r`; and if `Re μ = r`
then `‖μ + γ‖ = Re (μ + γ)`, so `Im μ = 0` and `μ = r`. For the left eigenvector apply this to
the Metzler matrix `Mᵀ`, which gives `r'` and `w`; `r'` is an eigenvalue of `M`
(`Matrix.spectrum_transpose`) and `r` one of `Mᵀ`, and the strict dominance for both gives
`r = r'`.

**Checks.**
- `M = [[0, 1], [0, 0]]`: `r = 0`, `v = (1, 0)`, `w = (0, 1)`.
- The strict inequality fails without the Metzler condition: `[[0, −1], [1, 0]]` has eigenvalues
  `±i`, both of real part `0` and neither real.

*Needs:* Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
`Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`; Mathlib `Matrix.spectrum_transpose`,
`spectralRadius`, `le_iSup₂`.

### 1.2 Irreducible Metzler matrices

Prove `IsMetzler.exists_perron_of_isIrreducibleGenerator`: if moreover every index leads to every
index (`Matrix.IsIrreducibleGenerator M`), there are `r`, `v` and `w` with all entries of `v` and
`w` positive, `M v = r v`, `wᵀ M = r wᵀ`, `r` a simple root of the characteristic polynomial of `M`,
and every nonzero `x ≥ 0` with `M x = μ x` for a real `μ` has `μ = r` and `x = c v` with `c > 0`.

(Bullo, Theorem 10.2 (iii)–(iv), p. 169.)

Route. Pick `γ > max (−M i i)`, so `B = M + γ 1` is nonnegative with positive diagonal. A chain from
`i` to `j` for `Matrix.LeadsTo M` is a path of positive entries of `B`, and for `i = j` the loop at
`i` is one, so `B` is irreducible in Mathlib's sense (`Matrix.IsIrreducible`, paths of positive
length). Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul` gives `ρ > 0` and `v` with positive
entries, `B v = ρ v`; put `r = ρ − γ`. The same for `Bᵀ` (`Matrix.IsIrreducible.transpose`) gives
`w > 0` and `σ` with `Bᵀ w = σ w`; pairing, `σ (w ⬝ v) = w ⬝ (B v) = ρ (w ⬝ v)` with `w ⬝ v > 0`, so
`σ = ρ`. Simplicity: `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one` for `B` at `ρ`, and
`M.charpoly = B.charpoly.comp (X + C γ)` (`Matrix.charpoly_sub_scalar`, as `M = B − γ 1`), so
`Polynomial.rootMultiplicity_eq_rootMultiplicity` gives the multiplicity of `r` for `M` as that of
`ρ = r + γ` for `B`. The last clause: `B x = (μ + γ) x`, and
`Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul` and
`Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg` give `x = c v` with `c > 0` and `μ + γ = ρ`.

**Checks.**
- On one index every matrix is an irreducible generator: `M = [[a]]`, `r = a`, `v = w = (1)`.
- `M = [[−1, 1], [1, −1]]`: `r = 0`, `v = w = (1, 1)`; the other eigenvalue is `−2`.
- Without irreducibility simplicity fails: the zero `2 × 2` matrix has the double root `0`.

*Needs:* Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`,
`Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`,
`Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`; Mathlib `Matrix.IsIrreducible`,
`Matrix.IsIrreducible.transpose`, `Matrix.charpoly_sub_scalar`,
`Polynomial.rootMultiplicity_eq_rootMultiplicity`.

### Examples

The Laplacian `L` of a strongly connected weighted digraph gives the irreducible Metzler `−L` with
`r = 0` and `v = (1, …, 1)`; `−L − diagonal f` with `f ≥ 0`, `f ≠ 0`, has `r < 0` (5.2, applied
to its transpose, which is compartmental).

### Dependencies

Tau Ceti's Perron–Frobenius files, and its Metzler and communication files (definitions).

## Layer 2: stability of Metzler and nonnegative matrices

### 2.1 The Metzler–Hurwitz theorem

Prove `IsMetzler.tfae_isHurwitz`: for a Metzler `M` the seven conditions of the Summary are
equivalent: (i) `M` is Hurwitz; (ii) `M` is invertible and `-M⁻¹ ≥ 0`; (iii) for every `b ≥ 0`
exactly one `x ≥ 0` has `M x + b = 0`; (iv) some `ξ > 0` has `M ξ < 0`; (v) some `η > 0` has
`ηᵀ M < 0`; (vi) some `d > 0` makes `−(Mᵀ diagonal d + diagonal d M)` positive definite; (vii)
every nonzero `ζ ≥ 0` has a negative entry in `M ζ`.

(Bullo, Theorem 10.3, pp. 169–170, and Theorem 10.14, pp. 177–178; Rantzer, Proposition 1. The
proof of (vii) is omitted in Bullo and is given here.)

Route. The empty index set satisfies all seven, so assume it nonempty, and let `r` be the dominant
eigenvalue of 1.1. (i) ⇒ (ii): `r < 0`. With `γ > 0`, `γ ≥ −M i i`, the matrix `G = γ⁻¹ (M + γ 1)`
is nonnegative, and Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg` gives its spectral radius `ρ`
with `G v = ρ v` for some `v ≥ 0`, `v ≠ 0`. Then `M v = γ (ρ − 1) v`, so `γ (ρ − 1)` is a real
eigenvalue of `M` and `γ (ρ − 1) ≤ r < 0` by 1.1: `ρ < 1`. The Neumann criterion (Tau Ceti
`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`) makes `1 − G = −γ⁻¹ M`
invertible with nonnegative inverse, so `−M⁻¹ = γ⁻¹ (1 − G)⁻¹ ≥ 0`. (ii) ⇒ (i): take `v` of 1.1;
`r ≠ 0` since `M` is invertible, and `v = r M⁻¹ v = −r (−M⁻¹ v)` with `−M⁻¹ v ≥ 0` and some
`vᵢ > 0`, so `r < 0`, and every eigenvalue has real part at most `r`. (ii) ⇒ (iii): `x = −M⁻¹ b`,
unique since `M` is invertible. (iii) ⇒ (ii): the solutions `xⱼ ≥ 0` of `M xⱼ = −eⱼ` are the columns
of a matrix `X ≥ 0` with `M X = −1`. (ii) ⇒ (iv): `ξ = −M⁻¹ 1`; no row of the invertible `−M⁻¹ ≥ 0`
is zero, so `ξ > 0`, and `M ξ = −1`. (iv) ⇒ (i), Bullo's argument: for `M z = μ z`, `z ≠ 0` complex,
let `ℓ` maximise `|zᵢ|/ξᵢ`; row `ℓ` gives `|μ − M ℓ ℓ| ξ_ℓ ≤ Σ_(j ≠ ℓ) M ℓ j ξⱼ < −M ℓ ℓ ξ_ℓ`, so
`μ` lies in the open disc of centre `M ℓ ℓ < 0` and radius `−M ℓ ℓ`, and `Re μ < 0`. (iv) ⇔ (v): (v)
for `M` is (iv) for the Metzler `Mᵀ`, and `M`, `Mᵀ` have the same spectrum. (iv) and (v) ⇒ (vi):
with `dᵢ = ηᵢ/ξᵢ`, `S = Mᵀ diagonal d + diagonal d M` is symmetric and Metzler with
`S ξ = Mᵀ η + diagonal d (M ξ) < 0`, so `S` is Hurwitz by (iv) ⇒ (i); its eigenvalues are real
(`Matrix.IsHermitian.eigenvalues_mem_spectrum_real`) and negative, so `−S` is positive definite
(`Matrix.IsHermitian.posDef_iff_eigenvalues_pos`). (vi) ⇒ (i): `diagonal d` is positive definite,
and LinearSystemsAndControl 5.2
(`TauCetiRoadmap.LinearSystemsAndControl.isHurwitz_iff_exists_posDef`) applies. (i) ⇒ (vii), proved
here: if `ζ ≥ 0`, `ζ ≠ 0` and `M ζ ≥ 0`, take `η` of (v); then `ηᵀ (M ζ) ≥ 0`, while `(ηᵀ M) ζ < 0`
because `ηᵀ M < 0` and `ζ ≥ 0` has a positive entry. (vii) ⇒ (i), proved here: if `r ≥ 0`, the
vector `v` of 1.1 is nonzero, nonnegative, and `M v = r v ≥ 0` has no negative entry.

**Checks.**
- `M = [[−1, 1], [0, −1]]`: Hurwitz, `−M⁻¹ = [[1, 1], [0, 1]]`, `ξ = (2, 1)` gives `M ξ = (−1, −1)`,
  `η = (1, 2)` gives `ηᵀ M = (−1, −1)`, and `d = (1/2, 2)` makes
  `−(Mᵀ diagonal d + diagonal d M) = [[1, −1/2], [−1/2, 4]]` positive definite.
- `M = [[0, 1], [1, 0]]` is Metzler and not Hurwitz; `ζ = (1, 1)` has `M ζ = (1, 1)`, so (vii)
  fails, and `−M⁻¹ = [[0, −1], [−1, 0]]` is not nonnegative, so (ii) fails.
- The Metzler hypothesis is needed for (ii) ⇒ (i): `M = [[1, −2], [−2, 1]]` has
  `−M⁻¹ = (1/3) [[1, 2], [2, 1]] ≥ 0` while `M` has the eigenvalue `3`.
- In (iii) uniqueness is among nonnegative solutions; for invertible `M` it is uniqueness.

*Needs:* 1.1; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`; LinearSystemsAndControl 5.2
(`TauCetiRoadmap.LinearSystemsAndControl.isHurwitz_iff_exists_posDef`);
Mathlib `Matrix.spectrum_transpose`,
`Matrix.IsHermitian.eigenvalues_mem_spectrum_real`, `Matrix.IsHermitian.posDef_iff_eigenvalues_pos`.

### 2.2 The sign pattern of the inverse

Prove `IsMetzler.neg_inv_apply_pos_iff`: for a Hurwitz Metzler `M`, `(−M⁻¹)ᵢⱼ > 0` if and only if
`Matrix.LeadsTo M i j`; otherwise the entry is `0` (2.1 (ii)). In particular `−M⁻¹` has positive
diagonal, and it has all entries positive when every index leads to every index.

(Bullo, Theorem 10.3, the final claim, p. 170, for the irreducible case; the pattern is proved
here.)

Route. As in 2.1 let `G = γ⁻¹ (M + γ 1) ≥ 0` with positive diagonal, spectral radius below one and
`N = (1 − G)⁻¹ ≥ 0`, so `−M⁻¹ = γ⁻¹ N`. From `N = 1 + G N`, by induction
`N = Σ_(k < K) Gᵏ + Gᴷ N ≥ Gᵏ` for every `k < K`. If `Matrix.LeadsTo M i j`, then `i` leads to
`j` for `G`, whose off-diagonal entries are those of `M` times `γ⁻¹ > 0` (Tau Ceti
`Matrix.leadsTo_add_diagonal_iff`, `Matrix.leadsTo_smul_iff`), so `(Gᵏ)ᵢⱼ > 0` for some `k`
(Tau Ceti `Matrix.leadsTo_iff_exists_pow_apply_pos`, as `G ≥ 0`) and `Nᵢⱼ > 0`. Conversely, let
`R` be the set of indices to which `i` leads. For `a ∈ R` and `b ∉ R`, `M a b` is not positive
(else `i` would lead to `b`) and not negative (Metzler), so `M a b = 0`: listing `R` first,
`−M` is block lower triangular, and so is its inverse
(`Matrix.blockTriangular_inv_of_blockTriangular`, with `R` given the larger label, since
`Matrix.BlockTriangular` asks for zero entries `(a, b)` when `b` has the smaller label); the entry
`(i, j)` with `i ∈ R`, `j ∉ R` is `0`.

**Checks.**
- `M = [[−1, 1], [0, −1]]`: `−M⁻¹ = [[1, 1], [0, 1]]`; `0` leads to `1`, `1` does not lead to `0`.
- `M = [[−2, 1], [1, −2]]`: `−M⁻¹ = (1/3) [[2, 1], [1, 2]] > 0`.

*Needs:* 2.1; Tau Ceti `Matrix.leadsTo_add_diagonal_iff`, `Matrix.leadsTo_smul_iff`,
`Matrix.leadsTo_iff_exists_pow_apply_pos`; Mathlib `Matrix.blockTriangular_inv_of_blockTriangular`.
(Proved here.)

### 2.3 Nonnegative matrices in discrete time

Prove `tfae_isSchurStable_of_nonneg`: for an entrywise nonnegative `A` the following are
equivalent: `A` is Schur stable; `A ξ < ξ` for some `ξ > 0`; `ηᵀ A < ηᵀ` for some `η > 0`;
`diagonal d − Aᵀ diagonal d A` is positive definite for some `d > 0`.

(Rantzer, Proposition 2, (2.1)–(2.4), p. 3, with its proof; the equivalence of Schur stability
with `(1 − A)⁻¹ ≥ 0` is the Neumann criterion of Tau Ceti and is not restated.)

Route. Schur stable means spectral radius below one (the spectrum is finite, and nonempty unless
the index set is empty: `spectralRadius_lt_of_forall_lt_of_nonempty`). Schur ⇒ `ξ`: by Tau Ceti
`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`, `N = (1 − A)⁻¹ ≥ 0`;
`ξ = N 1 = 1 + A ξ ≥ 1 > 0` and `ξ − A ξ = 1`. `ξ` ⇒ Schur: `A ξ ≤ θ ξ` with
`θ = maxᵢ (A ξ)ᵢ/ξᵢ < 1`, and Tau Ceti `Matrix.norm_le_of_mulVec_le_smul` bounds every eigenvalue
modulus by `θ`. The transpose has the same spectrum, which gives `η`. `ξ` and `η` ⇒ `d`: with
`dᵢ = ηᵢ/ξᵢ`, `S = Aᵀ diagonal d A − diagonal d` is symmetric and Metzler (its off-diagonal
entries are those of `Aᵀ diagonal d A ≥ 0`), and
`Aᵀ diagonal d (A ξ) ≤ Aᵀ diagonal d ξ = Aᵀ η < η = diagonal d ξ` (the first step uses `A ξ ≤ ξ`
and `Aᵀ diagonal d ≥ 0`), so `S ξ < 0`; by 2.1 `S` is Hurwitz and `−S` positive definite. `d` ⇒
Schur: for `A z = μ z`, `z ≠ 0` complex, `z* (diagonal d − Aᵀ diagonal d A) z =
(1 − ‖μ‖²) z* diagonal d z`, and both quadratic forms are positive because a real symmetric
positive definite `P` has `z* P z = xᵀ P x + yᵀ P y > 0` for `z = x + i y ≠ 0`; so `‖μ‖ < 1`.

**Checks.**
- `A = [[0, 1], [1/4, 0]]`: eigenvalues `±1/2`; `ξ = (2, 1)` gives `A ξ = (1, 1/2) < ξ`.
- `A = [[1/2, 1], [0, 1]]` has the eigenvalue `1`; `(A ξ)₂ = ξ₂` for every `ξ`, so no `ξ` works.
- Nonnegativity is needed: `A = [[−2]]` has `(1 − A)⁻¹ = [[1/3]] ≥ 0` and `ξ = (1)` with
  `A ξ < ξ`, but `‖−2‖ > 1`.

*Needs:* 2.1; Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`;
Mathlib `spectralRadius_lt_of_forall_lt_of_nonempty`, `Matrix.spectrum_transpose`.

### 2.4 The Schur-complement test

Prove `isHurwitz_fromBlocks_iff`: if `M = [[A, B], [C, D]]` (blocks on `m ⊕ p`) is Metzler, then
`M` is Hurwitz if and only if `D` is Hurwitz and `A − B D⁻¹ C` is Hurwitz.

(Bullo, Lemma 10.17, p. 180, for a scalar block `d`, where the Schur complement is misprinted as
`A − d b cᵀ`; it is `A − d⁻¹ b cᵀ`. The general block form and the converse, left to the reader
there, are proved here.)

Route. `A` and `D` are Metzler and `B`, `C ≥ 0`. (⇒) By 2.1 (iv) take `ξ = (ξ₁, ξ₂) > 0` with
`M ξ < 0`. Then `D ξ₂ < −C ξ₁ ≤ 0`, so `D` is Hurwitz and `−D⁻¹ ≥ 0` by 2.1. The Schur complement
`S = A + B (−D⁻¹) C` is Metzler. Write `C ξ₁ + D ξ₂ = −w` with `w > 0`; then
`ξ₂ = −D⁻¹ C ξ₁ − D⁻¹ w`, and `A ξ₁ + B ξ₂ < 0` becomes `S ξ₁ < B D⁻¹ w ≤ 0`; 2.1 gives `S`
Hurwitz. (⇐) Take `ξ₁ > 0` with `S ξ₁ < 0` and `ζ > 0` with `D ζ < 0` (2.1), and put
`ξ₂ = −D⁻¹ C ξ₁ + ε ζ ≥ ε ζ > 0`. Then `C ξ₁ + D ξ₂ = ε D ζ < 0` and
`A ξ₁ + B ξ₂ = S ξ₁ + ε B ζ < 0` for `ε > 0` small, so `M` is Hurwitz by 2.1. An empty `m` or `p`
is covered by the same argument with the empty block omitted. If `D` is not Hurwitz, both sides
are false.

**Checks.**
- `M = [[−1, 2], [2, −1]]` (`A = (−1)`, `D = (−1)`): `A − B D⁻¹ C = (−1 + 4) = (3)` is not
  Hurwitz, and `M` has the eigenvalue `1`.
- `M = [[−3, 2], [2, −3]]`: `−3 + 4/3 = −5/3 < 0`; `M` has eigenvalues `−1` and `−5`.

*Needs:* 2.1; Mathlib `Matrix.fromBlocks`, `Matrix.fromBlocks_mulVec`. (Proved here.)

### 2.5 The leading-minor test

Prove `IsMetzler.isHurwitz_iff_leadingMinors_pos`: a Metzler `M` on `Fin k` is Hurwitz if and only
if every leading principal minor of `−M`, of every size `j ≤ k`, is positive.

(Bullo, Lemma 10.18, p. 181, which omits the proof; the proof is written here.)

Route. Induction on `k`; for `k = 0` both sides hold (the only minor is the empty determinant
`1`). For `k + 1`, split off the last index: `M = [[A, b], [cᵀ, d]]` with `A` the leading block
(a reindexing by `Fin (k + 1) ≃ Fin k ⊕ Fin 1`, which keeps the characteristic polynomial,
`Matrix.charpoly_reindex`, hence the spectrum, `Matrix.mem_spectrum_iff_isRoot_charpoly`).
The minors of `−M` of size `j ≤ k` are those of `−A`. By 2.4, with the blocks swapped,
`M` is Hurwitz iff `A` is Hurwitz and `d − cᵀ A⁻¹ b < 0`. If `A` is Hurwitz, `det (−A) > 0` by
induction and `det (−M) = det (−A) · (−(d − cᵀ A⁻¹ b))` (`Matrix.det_fromBlocks₁₁`), so the last
condition is `det (−M) > 0`. If `A` is not Hurwitz, both sides fail.

**Checks.**
- `M = [[−1, 2], [2, −1]]`: minors of `−M` are `1`, `1`, `−3`; not Hurwitz.
- The Metzler hypothesis is needed: `M = [[−1, 4], [−1, 1]]`, not Metzler, has the eigenvalues
  `±i√3` while the leading minors of `−M` are `1`, `1`, `3`.

*Needs:* 2.4; Mathlib `Matrix.det_fromBlocks₁₁`, `Matrix.charpoly_reindex`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`. (Proved here.)

### Examples

`[[−1, 1], [0, −1]]`, `[[−2, 1], [1, −2]]` (Hurwitz), `[[0, 1], [1, 0]]` (not); for discrete time
`[[0, 1], [1/4, 0]]` (Schur stable) and `[[1/2, 1], [0, 1]]` (not).

### Dependencies

Layer 1; LinearSystemsAndControl 5.1 (definitions) and 5.2; Tau Ceti's Perron–Frobenius,
Neumann-series and communication files.

## Layer 3: positive linear systems

### 3.1 Positivity of linear systems with inputs

Prove `forall_nonneg_solution_iff`: for `M : Matrix n n ℝ` and `B : Matrix n m ℝ`, every solution
`x` on `[0, ∞)` of `x' = M x + B u`, with derivatives within `[0, ∞)`, a continuous input `u ≥ 0`
and `x 0 ≥ 0`, has `x t ≥ 0` for all `t ≥ 0`, if and only if `M` is Metzler and `B ≥ 0`.

(Bullo, Theorem 10.6 (i) ⇔ (ii), p. 171, for a constant input `B u = b`; the route here takes
time-varying inputs.)

Route. (⇐) The derivative within `[0, ∞)` of `z t = exp (−t M) x t` is `exp (−t M) B u t`
(`hasDerivAt_exp_smul_const'` and the product rule; `M` commutes with its exponential), which is
continuous, so `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le` gives
`x t = exp (t M) x 0 + ∫₀ᵗ exp ((t − s) M) B u s ds`. By Tau Ceti
`Matrix.exp_smul_nonneg_iff_isMetzler` every `exp (τ M)` with `τ ≥ 0` is nonnegative, so both terms
are. (⇒) For `u = 0` and `x 0 = eⱼ`, the solution `x t = exp (t M) eⱼ` is the column `j` of
`exp (t M)`; nonnegative for all `j` and `t ≥ 0`, so `M` is Metzler by the same theorem. For the
constant input `u = eₖ` and `x 0 = 0`, `x t = (∫₀ᵗ exp (s M) ds) B eₖ` is a solution with
`x 0 = 0` and right derivative `B eₖ` at `0`; `x t ≥ 0` for `t > 0` forces `B i k ≥ 0`.

**Checks.**
- `M = [[0, −1], [0, 0]]`, `B = 0`, `x 0 = (0, 1)`: `x t = (−t, 1)` leaves the orthant.
- `M = 0`, `B = (−1)`, `u = 1`, `x 0 = 0`: `x t = −t`.
- The mass balance of compartmental systems is the case `M = C`, `B = 1` of Layer 5.

*Needs:* Tau Ceti `Matrix.exp_smul_nonneg_iff_isMetzler`; Mathlib `hasDerivAt_exp_smul_const'`,
`intervalIntegral.integral_hasDerivAt_right`,
`intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`.
(Proved here, after Bullo.)

### 3.2 Domination by the static gain

Prove `norm_transfer_apply_le`: let `A` be a Hurwitz Metzler matrix and `B`, `C`, `D` entrywise
nonnegative. For every complex `s` with `Re s ≥ 0` the matrix `s − A` is invertible and
`‖(C (s − A)⁻¹ B + D)ᵢₖ‖ ≤ (C (−A⁻¹) B + D)ᵢₖ` for all `i`, `k`. The transfer matrix of the
positive system `(A, B, C, D)` is thus positively dominated in Rantzer's sense:
`|Gᵢₖ(iω)| ≤ Gᵢₖ(0)`.

(Rantzer, §VI, the definition of positively dominated transfer matrices; on the imaginary axis
the bound `|G(iω) w| ≤ G(0) |w|` for a nonnegative impulse response is in the proof of Theorem 3,
case `p = 2`, and `e^(At) ≥ 0` for Metzler `A` in the proof of Theorem 4. The statement for
`Re s ≥ 0` and the route below are written here.)

Route. The eigenvalues of `A` have negative real part, so `s` is not one. Let `R = (s − A)⁻¹`,
`γ > 0` with `G = A + γ 1 ≥ 0`, and `N = −A⁻¹ ≥ 0` (2.1). From `(s + γ) R = 1 + G R` and
`‖s + γ‖ ≥ Re s + γ ≥ γ`, the matrix `|R|` of moduli satisfies `γ |R| ≤ 1 + G |R|`, that is
`(−A) |R| ≤ 1`; multiplying by `N ≥ 0` on the left gives `|R| ≤ N`. Then
`|C R B + D| ≤ C |R| B + D ≤ C N B + D`.

**Checks.**
- `A = (−1)`, `B = C = (1)`, `D = 0`: `|1/(s + 1)| ≤ 1` for `Re s ≥ 0`, equality at `s = 0`.
- `A = [[−1, 1], [0, −1]]`, `s = i`: `(s − A)⁻¹ = [[1/(1+i), 1/(1+i)²], [0, 1/(1+i)]]`, with moduli
  `1/√2`, `1/2`, `0`, `1/√2` below `−A⁻¹ = [[1, 1], [0, 1]]`.
- The sign conditions are needed: `A = (−1)`, `B = (1)`, `C = (1)`, `D = (−1)` gives
  `G(0) = 0` while `G(i) = 1/(1 + i) − 1` has modulus `1/√2`.

*Needs:* 2.1. (Proved here.)

### Examples

The two-compartment model with `C = [[−2, 1], [1, −1]]` and inflow `B = (1, 0)ᵀ`: positive,
Hurwitz, with static gain `−C⁻¹ B = (1, 1)ᵀ`.

### Dependencies

§3.2 uses §2.1; §3.1 uses Tau Ceti's exponential of a Metzler matrix.

## Layer 4: the Kamke–Müller comparison theorem

### 4.1 Comparison for quasimonotone fields

Prove `kamke_muller_comparison`: let `D ⊆ ℝⁿ` be closed under the coordinatewise maximum and
let `f(t, ·)`, for every `t ∈ [0, T)`, be Lipschitz on `D` with a constant `L` independent of `t`
and quasimonotone there (`a ≤ b` in `D` with `aᵢ = bᵢ` implies `f(t, a)ᵢ ≤ f(t, b)ᵢ`). If `x`, `y`
are continuous on `[0, T]` with values in `D`, with right derivatives `x'`, `y'` on `[0, T)`
satisfying `x'(t) ≤ f(t, x(t))` and `f(t, y(t)) ≤ y'(t)`, and `x(0) ≤ y(0)`, then `x(t) ≤ y(t)` for
all `t ∈ [0, T]`.

(Angeli and Sontag, Theorem 1 with its orthant form §3.1, conditions (4) and (6), which state
the comparison for solutions of cooperative systems with inputs, and Proposition 3.3 for the
derivative form of the condition; the comparison of a sub-solution with a super-solution and its
proof are written here.)

Route. Let `pᵢ = max (xᵢ − yᵢ) 0` and `E = Σᵢ pᵢ²`; `s ↦ max (s, 0)²` is continuously
differentiable, so `E` has right derivative `2 Σᵢ pᵢ (x'ᵢ − y'ᵢ)` on `[0, T)`. Fix `t` and `i` with
`pᵢ > 0`, write `f` for `f(t, ·)`, and let `v = x ⊔ y ∈ D`. Then `x ≤ v` and `vᵢ = xᵢ`, so
`f(x)ᵢ ≤ f(v)ᵢ`; and `y ≤ v` with `‖v − y‖ = maxⱼ pⱼ` in the sup norm. Hence
`x'ᵢ − y'ᵢ ≤ f(v)ᵢ − f(y)ᵢ ≤ L maxⱼ pⱼ ≤ L √E`, and by Cauchy–Schwarz the right derivative of `E`
is at most `2 L √(card n) E`. Since `E(0) = 0`, Grönwall's inequality
(`le_gronwallBound_of_liminf_deriv_right_le`, its slope hypothesis from
`HasDerivWithinAt.liminf_right_slope_le`) gives `E ≤ 0` on `[0, T]`, so `x ≤ y`.

**Checks.**
- Quasimonotonicity is needed: `f(t, a) = (−a₂, 0)`, which is Lipschitz, with `x(0) = (0, 0)`,
  `y(0) = (0, 1)` gives the solutions `x(t) = (0, 0)` and `y(t) = (−t, 1)`, with `y₁ < x₁` for
  `t > 0`.
- For a linear `f(t, a) = M a`, quasimonotone on `ℝⁿ` means Metzler, and the theorem is the
  monotonicity of the flow behind 3.1; `f(t, a) = M a + B u(t)` with `M` Metzler is the system
  of 3.1.
- For `f(t, ·)` continuously differentiable on an open convex set, quasimonotonicity is the sign
  condition `∂fᵢ/∂aⱼ ≥ 0` for `i ≠ j` (Angeli–Sontag, Proposition 3.3).

*Needs:* Mathlib `LipschitzOnWith`, `le_gronwallBound_of_liminf_deriv_right_le`,
`HasDerivWithinAt.liminf_right_slope_le`. (Proved here.)

### Examples

The linear field `f(t, a) = M a + b(t)` with `M` Metzler; the cooperative field
`f(t, a)ᵢ = −aᵢ + Σⱼ Wᵢⱼ σ(aⱼ)` with `W ≥ 0` off the diagonal and `σ` nondecreasing and
Lipschitz.

### Dependencies

None beyond Mathlib.

## Layer 5: compartmental matrices and traps

### 5.1 Compartmental matrices, outflow and traps

Define `IsCompartmental C`: `C` is Metzler and every column sum `Σᵢ C i j` is at most `0`.
Define `IsOutflowConnected C`: for every `i` some `k` with `Matrix.LeadsTo Cᵀ i k` has
`Σₗ C l k < 0`, that is, a chain of positive flows, possibly empty, leads from `i` to a
compartment with outflow.
Define `IsSimpleTrap C K` for a class `K` of `Cᵀ`: `K` is final and every compartment of `K` has
column sum `0`. These are Bullo's compartmental matrix (Definition 10.9), outflow-connectivity and
simple trap (p. 174): a trap is a set of compartments from which no chain of flows leads to the
environment or out of the set, and a minimal trap is a final class without outflow.

**Checks.**
- `C = [[−1, 0], [1, 0]]` (flow `1 → 2` at rate `1`, no outflow): the class `{2}` is a simple
  trap and `C` is not outflow-connected.
- `C = [[−2, 1], [1, −1]]`: column sums `−1` and `0`; one class, with outflow; outflow-connected.
- The mass balance: for a solution of `q' = C q + u`, `(Σ qᵢ)' = −Σⱼ fⱼ qⱼ + Σⱼ uⱼ`.

*Needs:* Tau Ceti `Matrix.IsMetzler`, `Matrix.LeadsTo`; ReducibleNonnegativeMatrices (Conventions).
(Definitions.)

### 5.2 Stability of compartmental matrices

Prove `IsCompartmental.spectrum_and_tfae`: every eigenvalue of a compartmental `C` is `0` or has
negative real part, and the following are equivalent: `C` is Hurwitz; `C` is outflow-connected;
every final class of `Cᵀ` contains a compartment with outflow.

(Bullo, Theorem 10.11 (i)–(ii), p. 175; the general case of the proof is left to the reader
there and is written here.)

Route. Eigenvalues: `μ` is an eigenvalue of `Cᵀ`, and Gershgorin's theorem for its rows
(`eigenvalue_mem_ball`, for the complexified `Cᵀ`) gives `k` with `‖μ − C k k‖ ≤ Σ_(j ≠ k) C j k ≤ c`, `c = −C k k ≥ 0`;
then `(Re μ + c)² + (Im μ)² ≤ c²`, so `Re μ ≤ 0`, with equality only for `μ = 0`. Hurwitz ⇔
outflow-connected: with `γ > 0`, `γ ≥ c` for all `k`, the matrix `P = 1 + γ⁻¹ Cᵀ` is nonnegative
with row sums `1 − γ⁻¹ fᵢ ≤ 1`; its deficient rows are the compartments with outflow, and its
quiver has the arrows of `Cᵀ` and loops, so it has the same reachability.
ReducibleNonnegativeMatrices 4.1 (`spectralRadius_lt_one_iff`) says that `P` has spectral radius
below one exactly when `C` is outflow-connected. If so, an eigenvalue `μ` of `C` with `Re μ ≥ 0` is
`0`, and `1` would be an eigenvalue of `P`: impossible. If not, the spectral radius of `P` is `1`
(row sums at most one), an eigenvalue of `P` by Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
so `0` is an eigenvalue of `C`. The third condition: a final class `K = classOf Cᵀ j` and a chain
from `j` to a compartment `k` with outflow give `classOf Cᵀ k = K` since `K` is maximal;
conversely, from any `i` the up-set of `classOf Cᵀ i` in the finite order of classes has a maximal
element, which is maximal outright and contains a compartment with outflow.

**Checks.**
- `C = [[−1, 0], [1, 0]]`: eigenvalues `−1`, `0`; not outflow-connected; the final class `{2}` has
  no outflow.
- `C = [[−2, 1], [1, −1]]`: eigenvalues `(−3 ± √5)/2 < 0`.
- Closed systems (`f = 0`, nonempty) are never Hurwitz: `1ᵀ C = 0`.

*Needs:* 5.1; ReducibleNonnegativeMatrices 4.1; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`,
`Matrix.norm_le_of_mulVec_le_smul`; Mathlib `eigenvalue_mem_ball`, `Matrix.spectrum_transpose`.

### 5.3 Traps and the eigenvalue zero

Prove `IsCompartmental.rootMultiplicity_zero_eq_card_simpleTrap`: for a compartmental `C`, the
algebraic multiplicity of `0` as a root of the characteristic polynomial is the number of simple
traps, and the generalized eigenspace of `0` equals its eigenspace (`0` is semisimple). If `C` is
Hurwitz both sides of the first equation are `0`.

(Bullo, Theorem 10.11 (iii), p. 175, stated without proof; for `f = 0` it is the theory of
closed classes of Markov chains. The proof is written here.)

Route. With no simple trap, 5.2 makes `C` Hurwitz, `0` is not an eigenvalue, and both spaces
are `0`. Otherwise let `γ > 0`, `γ ≥ −C k k` for all `k`, and `A = Cᵀ + γ 1 ≥ 0`, with row sums
`γ − fᵢ ≤ γ`. The quivers of `A` and `Cᵀ` differ only by loops, so they have the same paths
between distinct indices and the same strongly connected setoid: the identity of the index type
induces an order isomorphism between `Class A` and `Class Cᵀ` matching `classOf A i` with
`classOf Cᵀ i` (proved here), through which the simple traps are classes of `A`.
The spectral radius of `A` is `γ`: at most `γ` by Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`
with the vector `1`, and at least `γ` by Tau Ceti
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`
applied to the indicator `y` of a simple trap, for which `γ y ≤ A y`. A class `K` is basic exactly
when it is a simple trap: the block `A_K` has row sums at most `γ`, with a row below `γ` exactly
when `K` has outflow or a flow leaving `K`; all indices of `K` reach each other, so
ReducibleNonnegativeMatrices 4.1, applied to `γ⁻¹ A_K`, gives radius below `γ` exactly when `K` is
not a simple trap, and for a simple trap the indicator argument gives radius `γ`. By
ReducibleNonnegativeMatrices 3.1 (`rootMultiplicity_charpoly_radius`) the multiplicity of `γ` in
`A` is the number of simple traps; `Cᵀ.charpoly = A.charpoly.comp (X + C γ)`
(`Matrix.charpoly_sub_scalar`) and `Polynomial.rootMultiplicity_eq_rootMultiplicity` move this to
the multiplicity of `0` for `Cᵀ`, which is that for `C` by `Matrix.charpoly_transpose`. Semisimplicity: simple traps
are final, hence pairwise incomparable, so every chain of basic classes has at most one element,
and ReducibleNonnegativeMatrices 3.3 (`isGreatest_basicChain_maxGenEigenspaceIndex`) gives index at
most `1` for `A − γ = Cᵀ` (`Module.End.maxGenEigenspace_eq`): `ker (Cᵀ)²` equals `ker Cᵀ`. Since
`rank (Cᵏ) = rank ((Cᵀ)ᵏ)` (`Matrix.rank_transpose`, `Matrix.transpose_pow`) and `ker C ⊆ ker C²`,
`ker C² = ker C` as well; by induction `ker Cᵏ = ker C` for every `k ≥ 1`, so the maximal
generalized eigenspace of `C` at `0` is its eigenspace.

**Checks.**
- `C = [[−1, 0], [1, 0]]`: one simple trap; `charpoly = X (X + 1)`; multiplicity `1`.
- `C = 0` on two compartments: two simple traps (two singleton final classes without outflow),
  multiplicity `2`, and `ker C` is everything.
- `C = [[−1, 0, 0], [1, 0, 0], [0, 0, 0]]`: two simple traps `{2}` and `{3}`,
  `charpoly = X² (X + 1)`.
- Empty index set: no classes, `charpoly = 1`, multiplicity `0`.
- `C = [[0, 1], [0, −1]]`: flow `2 → 1`; `{1}` is a simple trap, `{2}` is not final; multiplicity
  `1`, and `ker C` is spanned by `(1, 0)`.

*Needs:* 5.1, 5.2; ReducibleNonnegativeMatrices 3.1, 3.3, 4.1; Tau Ceti
`Matrix.norm_le_of_mulVec_le_smul`, `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`; Mathlib
`Matrix.charpoly_transpose`, `Matrix.charpoly_sub_scalar`,
`Polynomial.rootMultiplicity_eq_rootMultiplicity`, `Module.End.maxGenEigenspace_eq`,
`Matrix.rank_transpose`, `Matrix.transpose_pow`.

### Examples

A chain `1 → 2 → 3` with outflow only at `3` is Hurwitz; removing that outflow makes `{3}` a
simple trap and `0` a simple eigenvalue. A closed system (`f = 0`) with `c` final classes has `0`
of multiplicity `c`.

### Dependencies

ReducibleNonnegativeMatrices 3.1, 3.3, 4.1 and Conventions; Tau Ceti's Perron–Frobenius files,
and its Metzler and communication files (definitions).

## Scope and ownership

Pinned Tau Ceti owns the Perron–Frobenius theorems for nonnegative, positive and irreducible
matrices and the Collatz–Wielandt bounds; they are used, not restated. It also has Metzler matrices,
reachability and irreducible generators (`Matrix.IsMetzler`, `Matrix.LeadsTo`,
`Matrix.IsIrreducibleGenerator`, the notions of ContinuousTimeMarkovChains 1.1), the sign of the
exponential of a Metzler matrix (`Matrix.exp_smul_nonneg_iff_isMetzler`, used in 3.1) and the
positivity of its entries (`Matrix.IsMetzler.exp_smul_apply_pos_iff`), and the Neumann criterion
`ρ(B) < 1` iff `(1 − B)⁻¹ ≥ 0` for `B ≥ 0`
(`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`, used in 2.1 and 2.3). Hurwitz
and Schur stable matrices and the Lyapunov inequality are LinearSystemsAndControl 5.1–5.2.
RegularSplittingsAndMMatrices 2.3 treats nonsingular M-matrices as matrices with nonpositive
off-diagonal entries and nonnegative inverse; 2.1 (ii) is the statement that `−M` is such a matrix.
FiniteDifferenceStabilityAndMethodOfLines 1.3 derives the M-matrix property from irreducible
diagonal dominance. ConesOfRankKAndMonotoneFlows §4.2 treats strong monotonicity for abstract cones
by a linearisation hypothesis; 4.1 is the order comparison on the orthant under the difference
condition and does not restate it. ReducibleNonnegativeMatrices owns the classes of a nonnegative
matrix, substochastic matrices and the multiplicity and index of the spectral radius, and 5.2–5.3
rest on them. RouthHurwitzAndStablePolynomials treats Hurwitz polynomials; here stability is that of
matrices with a sign pattern. VonNeumannExpandingEconomy leaves the Hawkins–Simon theorem out; 2.5
is its form for Metzler matrices.

Not treated: the asymptotics of compartmental systems (Bullo, Theorem 10.13: for an
outflow-connected `C`, every solution of `q' = C q + u` tends to `−C⁻¹ u`, which follows from 5.2,
2.2 and LinearSystemsAndControl 5.1); the behaviour inside traps; splitting and perturbation tests
and reproduction numbers (Bullo, Lemmas 10.15–10.16); induced `L¹`, `L²` and `L∞` gains and the
synthesis results of Rantzer; orders given by other orthants and general cones (Angeli–Sontag,
Corollary 3.4 and Theorem 1); and nonlinear positive systems, input-to-state stability and
comparison functions.

**Prior formalization.** This roadmap restates for Tau Ceti results that PaperLib, the library of
Google DeepMind's formal-papers project (Apache-2.0, commit `91adefe`), has proved in Lean; the
statements here are written in this roadmap's own shape. Paths below are under `PaperLib/`.

- Layer 1 (`LinearAlgebra/Matrix/MetzlerSpectral.lean`, namespace `Matrix.IsMetzler`, with
  PaperLib's `spectralBound` in place of `r`): `exists_mulVec_eq_smul_spectralBound` (a
  nonnegative eigenvector) and `isDominantEigenvalue_spectralBound`, the strict dominance of 1.1
  for every Metzler matrix on a nonempty type; the simplicity and positive eigenvector of 1.2 for
  block-irreducible matrices are the `_of_isBlockIrreducible` versions in the same file, among them
  `rootMultiplicity_spectralBound_eq_one_of_isBlockIrreducible`.
- 2.1 (`LinearAlgebra/Matrix/MetzlerStability.lean`, namespace `PaperLib.Matrix.IsMetzler`, with
  PaperLib's `IsHurwitzStable` and M-matrix predicates): (i) ⇔ (iv) is
  `isHurwitzStable_iff_exists_pos_mulVec_lt_zero`, (i) ⇔ (v) its `transpose` version, and
  (i) ⇔ (ii) goes through `isHurwitzStable_iff_neg_isNonsingularMMatrix` and
  `IsZMatrix.tfae_isNonsingularMMatrix` (`MMatrixSchur.lean`). The diagonal Lyapunov condition
  (vi) for nonsingular M-matrices is `isNonsingularMMatrix_iff_isZMatrix_and_exists_pos_diagonal`
  (`MMatrixLyapunov.lean`).
- 2.2: PaperLib proves the irreducible case, all entries of the inverse positive when the graph is
  strongly connected (`IsNonsingularMMatrix.inv_pos_of_forall_reflTransGen_neg` and
  `IsNonsingularMMatrix.inv_pos_iff_isBlockIrreducible`, `MMatrixInverse.lean`); the entrywise statement of 2.2 is not
  there.
- 2.3: the first three conditions are `IsEntrywiseNonneg.isSchurStable_iff_exists_pos_mulVec_lt`
  and `IsEntrywiseNonneg.isSchurStable_iff_exists_pos_transpose_mulVec_lt`
  (`MetzlerStability.lean`), and the diagonal Stein condition is
  `Matrix.isSchurStable_iff_isDiscreteDiagStable_of_isEntrywiseNonneg`
  (`LinearAlgebra/Matrix/DiagonalStability/Basic.lean`).
- 2.4 in M-matrix form is `isNonsingularMMatrix_fromBlocks_iff_of_isZMatrix₂₂`, which assumes the
  lower block a nonsingular M-matrix (`MMatrixSchur.lean`); 2.5 in M-matrix form is
  `IsZMatrix.isNonsingularMMatrix_iff_forall_leadingPrincipalMinor_pos` and, for `1 − A` with
  `A ≥ 0`, `perronRoot_lt_one_iff_forall_leadingPrincipalMinor_pos` (`MMatrixMinor.lean`). The
  Hawkins–Simon form for `1 − A` is also `Papers.arxiv_2412_13564.hawkinsSimon_tfae` in
  google-deepmind/formal-papers-2024 (commit `f542402`,
  `arxiv/2412.13564/Papers/arxiv_2412_13564/OpenModel.lean`, on `Fin n`).
- 3.1: the case `B = 0` is `Matrix.isMetzler_iff_forall_exp_nonneg` and
  `Matrix.isMetzler_iff_forall_exp_mulVec_nonneg` (`LinearAlgebra/Matrix/Metzler.lean`); for systems
  with inputs, `ODE.isMonotoneControl_iff_ae_metzler_nonneg` (`Analysis/ODE/MonotoneControl.lean`)
  characterizes monotone control systems by Metzler state Jacobians and nonnegative input
  Jacobians (Euclidean, Lipschitz fields on convex sets); for a linear field, comparing with the
  zero solution gives the "if" half of 3.1 with inputs.
- 4.1 is a special case of `ODE.quasimonotone_comparison_le_of_le`
  (`Analysis/ODE/QuasimonotoneComparison.lean`): time-dependent field and domain, right
  derivatives on `[a, b)`, quasimonotonicity in the form `ODE.IsQuasimonotoneNondecreasingOn`
  (the same condition as `hq`, the standard Kamke condition) and a one-sided Lipschitz bound,
  which a Lipschitz `f t` satisfies. Related: `ODE.kamkeComparison_le_of_le`
  (`CooperativeComparison.lean`), `ODE.kamke_muller_le_of_isCtrlQuasimonotoneOn`
  (`KamkeMuller.lean`) and `ODE.kamke_le_of_isCooperativeOn` (`KamkeComparison.lean`).
- 5.3, closed case `f = 0` (zero column sums): `IsKolmogorov.spectral_structure`
  (`LinearAlgebra/Matrix/MetzlerPerturbation.lean`), with the multiplicity of `0` equal to the
  number of closed classes in `KolmogorovNormalForm.rootMultiplicity_zero_charpoly`
  (`KolmogorovEigenspace.lean`).

Not in PaperLib: 3.2, 5.2 and 5.3 with outflow, and the entrywise "only if" half of 2.2.

The repository or4nge19/MCMC by Matteo Cipollina (Apache-2.0, commit `581afc0`) proves, for
irreducible Metzler matrices, there called ML-matrices, a positive right and left eigenvector and
the strict dominance of their eigenvalue
(`MCMC/PF/LinearAlgebra/Matrix/PerronFrobenius/MLMatrix.lean`:
`exists_positive_eigenvector_of_irreducible_mlMatrix`,
`exists_positive_left_eigenvector_of_irreducible_mlMatrix`, `mlPerronRoot_is_spectral_bound`),
the irreducible case of 1.1 and of the eigenvector part of 1.2 (not the simplicity). Its
`Leontief.lean` states the Hawkins–Simon theorem for nonnegative matrices with `sorry`
(`perronRoot_lt_iff_principalMinors_pos`).

**Relation to PaperLib.** PaperLib states stability through its own `IsHurwitzStable` and M-matrix
classes (`IsZMatrix`, `IsNonsingularMMatrix`) and uses `IsEntrywiseNonneg` for nonnegativity. This
roadmap uses Tau Ceti's Metzler matrices and the stability definitions of
LinearSystemsAndControl, states nonnegativity entrywise as in Tau Ceti's Perron–Frobenius files,
works with Metzler matrices rather than their negatives, and phrases reachability by
`Matrix.LeadsTo` and by the classes of ReducibleNonnegativeMatrices rather than by block
irreducibility.

## Exact supplier contracts

### From Mathlib

- `Matrix.spectrum_transpose` (`LinearAlgebra/Matrix/Charpoly/Eigs.lean`):
  `spectrum K Aᵀ = spectrum K A`.
- `Matrix.charpoly_transpose`, `Matrix.charpoly_reindex`
  (`LinearAlgebra/Matrix/Charpoly/Basic.lean`).
- `eigenvalue_mem_ball` (`LinearAlgebra/Matrix/Gershgorin.lean`): an eigenvalue of `toLin' A`
  lies in some closed disc of centre `A k k` and radius `Σ_(j ≠ k) ‖A k j‖`.
- `Matrix.IsIrreducible`, `Matrix.IsIrreducible.transpose`, `Matrix.toQuiver`
  (`LinearAlgebra/Matrix/Irreducible/Defs.lean`).
- `Matrix.blockTriangular_inv_of_blockTriangular` (`LinearAlgebra/Matrix/Block.lean`).
- `Matrix.det_fromBlocks₁₁` (`LinearAlgebra/Matrix/SchurComplement.lean`): for invertible `A`,
  `det [[A, B], [C, D]] = det A · det (D − C A⁻¹ B)`.
- `Matrix.IsHermitian.eigenvalues_mem_spectrum_real` (`Analysis/Matrix/Spectrum.lean`),
  `Matrix.IsHermitian.posDef_iff_eigenvalues_pos` (`Analysis/Matrix/PosDef.lean`).
- `Matrix.rank_transpose` (`LinearAlgebra/Matrix/Rank.lean`), `Matrix.transpose_pow`
  (`Data/Matrix/Basic.lean`).
- `hasDerivAt_exp_smul_const'` (`Analysis/SpecialFunctions/Exponential.lean`),
  `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`
  (`MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`),
  `le_gronwallBound_of_liminf_deriv_right_le` (`Analysis/ODE/Gronwall.lean`).

### From Tau Ceti

- `Matrix.exists_mulVec_eq_smul_of_nonneg`
  (`LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`):
  a nonnegative matrix on a nonempty index type has its spectral radius `r ≥ 0` as an eigenvalue
  with a nonzero nonnegative eigenvector.
- `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` (same file): `t y ≤ A y` with `y ≥ 0`,
  `y ≠ 0`, `A ≥ 0` gives `t ≤ ρ(A)`.
- `Matrix.norm_le_of_mulVec_le_smul` (`PerronFrobenius/Positive.lean`): `A ≥ 0`, `v > 0`,
  `A v ≤ r v` bound every complex eigenvalue modulus by `r`.
- `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
  `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`,
  `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`,
  `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg` (`PerronFrobenius/Irreducible.lean`).
- `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul` (`LinearAlgebra/Eigenspace/Matrix.lean`).
- `Quiver.StronglyConnectedComponent`, its `instPartialOrder` and `mk`
  (`Combinatorics/Quiver/StronglyConnectedComponent.lean`), through the copied `Class`.
- `Matrix.IsMetzler` (`LinearAlgebra/Matrix/Metzler.lean`): every off-diagonal entry is
  nonnegative.
- `Matrix.LeadsTo`, `Matrix.IsIrreducibleGenerator` (`LinearAlgebra/Matrix/Communication.lean`),
  with `Matrix.leadsTo_add_diagonal_iff` and `Matrix.leadsTo_smul_iff (hc : 0 < c)` (adding a
  diagonal matrix or multiplying by `c > 0` does not change `Matrix.LeadsTo`) and
  `Matrix.leadsTo_iff_exists_pow_apply_pos (hA : ∀ i j, 0 ≤ A i j)` (for `A ≥ 0`, `i` leads to
  `j` iff `(Aᵏ)ᵢⱼ > 0` for some `k`), all in the same file.
- `Matrix.exp_smul_nonneg_iff_isMetzler (B)` (`Analysis/Matrix/Exponential/Metzler.lean`):
  `exp (t • B)` is entrywise nonnegative for every `t ≥ 0` iff `Matrix.IsMetzler B`.
- `Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg (hB : ∀ i j, 0 ≤ B i j)`
  (`LinearAlgebra/Matrix/PerronFrobenius/NeumannSeries.lean`): `ρ(B) < 1` iff `IsUnit (1 − B)`
  and `(1 − B)⁻¹ ≥ 0` entrywise.

### From TauCetiRoadmap.LinearSystemsAndControl

- 5.1: `IsHurwitz`, `IsSchurStable` (copied verbatim).
- 5.2: `TauCetiRoadmap.LinearSystemsAndControl.isHurwitz_iff_exists_posDef (A)`:
  `IsHurwitz A` iff some positive definite `P` makes
  `−(Aᵀ P + P A)` positive definite.

### From TauCetiRoadmap.ReducibleNonnegativeMatrices

- Conventions: `Class`, its `PartialOrder` instance, `classOf` (copied verbatim).
- 3.1: `rootMultiplicity_charpoly_radius (hA)`: for `A ≥ 0` the multiplicity of `radius A` is the
  number of basic classes.
- 3.3: `isGreatest_basicChain_maxGenEigenspaceIndex (hA)`: the index of the spectral radius is the
  largest number of basic classes in a chain.
- 4.1: `spectralRadius_lt_one_iff (hA) (hrow)`: for `A ≥ 0` with row sums at most `1`, `ρ(A) < 1`
  iff every index reaches a row with sum below `1`.

## References

- [B] F. Bullo, *Lectures on Network Systems*, edition 1.6, Kindle Direct Publishing, 2022,
  author's page https://fbullo.github.io/lns/ (which serves a later edition, whose numbering may
  differ): Chapter 10 (Definitions 10.1, 10.5, 10.8, 10.9;
  Theorems 10.2, 10.3, 10.6, 10.11, 10.13, 10.14; Lemmas 10.15–10.18).
- [R] A. Rantzer, *Distributed control of positive systems*, arXiv:1203.0047v3 (2014):
  Propositions 1 and 2, Theorems 3 and 4, §VI (positively dominated systems).
- [AS] D. Angeli and E. D. Sontag, *Monotone control systems*, IEEE Trans. Automat. Control 48
  (2003), arXiv:math/0206133v1: Theorem 1, §3.1, conditions (4) and (6), Proposition 3.3.
- J. A. Jacquez and C. P. Simon, *Qualitative theory of compartmental systems*, SIAM Review 35
  (1993), 43–79 (the trap theorem in Bullo's Theorem 10.11).
