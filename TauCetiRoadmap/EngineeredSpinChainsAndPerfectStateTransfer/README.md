# Roadmap: engineered spin chains and perfect state transfer

**Summary.** A chain of `n + 1` spins with nearest-neighbour XX couplings and local fields is
described on one-excitation states by a Jacobi matrix `J` of size `n + 1`: a real symmetric
tridiagonal matrix whose diagonal holds the fields and whose entries next to the diagonal (the
couplings) are positive. The state evolves by `exp(−itJ)`, and the chain has perfect state
transfer (PST) at time `t` when the entry of `exp(−itJ)` in row `n` and column `0` has modulus
`1`: an excitation on the first site arrives with certainty on the last one. This roadmap proves
the classical description of these chains given in Kay's review.

The headline theorems are these.

- **The criterion.** Let the eigenvalues of `J` be `λ₀ < λ₁ < ⋯ < λₙ` (they are always distinct).
  Then `J` has PST at time `t` if and only if `J` is mirror symmetric (persymmetric:
  `J i j = J (n − j) (n − i)`) and every gap `(λ_(k+1) − λ_k) t` is an odd multiple of `π`. In
  that case `exp(−itJ)` is a unimodular number times the reversal: every site `j` is sent to site
  `n − j` with one common phase.
- **Design by spectrum.** For any reals `λ₀ < ⋯ < λₙ` whose gaps times `t` are odd multiples of
  `π`, exactly one Jacobi matrix has these eigenvalues and PST at time `t`. A persymmetric Jacobi
  matrix has no fields (zero diagonal) exactly when its spectrum is symmetric about `0`.
- **The Krawtchouk chain.** With no fields and the coupling `√(k(n + 1 − k))/2` between sites
  `k − 1` and `k`, the eigenvalues are `i − n/2`, `0 ≤ i ≤ n`, and for `n ≥ 1` the chain has PST
  exactly at the odd multiples of `π`.
- **Optimality.** If `n + 1` is even, every Jacobi chain with PST at a time `t > 0` has middle
  coupling at least `(n + 1)π/(4t)`, and the Krawtchouk chain scaled by `π/t` attains this bound
  as its largest coupling.

Two facts about eigenvectors carry the proofs: for an eigenvector `v` of a Jacobi matrix with
eigenvalue `x`, `v₀ vₙ χ′(x) = a₁ ⋯ aₙ ‖v‖²`, where `χ` is the characteristic polynomial and the
`a_k` are the couplings; and for a persymmetric Jacobi matrix the eigenvector of `λ_k` is
symmetric under reversal when `n − k` is even and antisymmetric when it is odd.

The roadmap builds on FiniteJacobiMatricesAndInverseSpectralProblems (Jacobi and persymmetric
matrices, and the theorem of Hochstadt and Hald that a persymmetric Jacobi matrix is determined
by its spectrum), on SpectralQuantumWalks (the evolution `exp(−itA)` of a Hermitian matrix and PST
between two vertices), and on SpecialFunctionsOrthogonalPolynomialsGeneral (the
tridiagonal matrix). Layer 1 defines the chains and proves that PST forces mirror symmetry;
Layer 2 proves the two eigenvector facts; Layer 3 the criterion, the mirror form of the
evolution, the inverse problem and fields; Layer 4 the Krawtchouk chain and optimality.

## Conventions

- **Chains.** Sites are `0, …, n`, a chain has `n + 1 ≥ 1` sites, and `Fin.last n` is site `n`.
  `jac b a (n + 1)` is the symmetric tridiagonal matrix with diagonal `b 0, …, b n` and the entry
  `a k` at `(k − 1, k)` and `(k, k − 1)` for `1 ≤ k ≤ n`, and `IsJacobi J` says that
  `J = jac b a (n + 1)` with `a k > 0` for `1 ≤ k ≤ n` (both copied verbatim from
  FiniteJacobiMatricesAndInverseSpectralProblems 1.1, `jac` resting on the `jacobiMatrix` of
  SpecialFunctionsOrthogonalPolynomialsGeneral 1.3, also copied verbatim). The values of `b`, `a`
  outside these ranges do not enter. `a_k = J (k − 1) k` is the coupling, `b_k = J k k` the field.
  In Checks, `jac (b₀, …, bₙ) (a₁, …, aₙ)` lists the fields and then the couplings.
- **Persymmetry.** `IsPersymmetric J` is `Jᵀ.submatrix Fin.rev Fin.rev = J` (copied verbatim from
  FiniteJacobiMatricesAndInverseSpectralProblems 3.1); for a Jacobi matrix it says
  `b_k = b_(n−k)` and `a_k = a_(n+1−k)`. `R` is the reversal matrix, `R i j = 1` if `i = n − j`
  and `0` otherwise, so `(R v) j = v (n − j)`.
- **Evolution and PST.** `unitaryEvolution A t = exp(−itA)` for a complex square matrix `A`, with
  `amplitude A t u v = unitaryEvolution A t v u` and `HasPSTAt A u v t` meaning that this
  amplitude has modulus `1` (all three copied verbatim from SpectralQuantumWalks, Layers 0 and 2;
  `exp` is Mathlib's `NormedSpace.exp`). `IsPST J t` is `HasPSTAt` for the complex matrix
  `J.map (↑)` of `J`, from site `0` to site `n`: the entry `exp(−itJ) n 0` has modulus `1`.
  SpectralQuantumWalks' phase theorem
  (`TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase`) shows that this is the same as
  `exp(−itJ) e₀ = γ eₙ` for some `γ` with `|γ| = 1`. Time `t` may be any real number.
- **Spectra.** `χ_J = J.charpoly = det(X − J)` is monic of degree `n + 1`, and `χ′` is its
  derivative. "The eigenvalues of `J` are `l 0 < ⋯ < l n`" is written `StrictMono l` and
  `J.charpoly = ∏ i, (X − C (l i))`. A gap is `l (k + 1) − l k` for `0 ≤ k < n`.
- **The Krawtchouk chain.** `krawtchoukChain n = jac 0 a (n + 1)` with
  `a k = √(k (n + 1 − k))/2`, the matrix of `J_x` for spin `n/2` in the basis of `J_z`
  (Kay (6)).
- `∏ k : Fin n, J k.castSucc k.succ` is the product `a₁ ⋯ aₙ` of the couplings (`1` for `n = 0`).
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 1: chains and mirror symmetry

### 1.1 Chains and perfect state transfer

Definitions: `jacobiMatrix`, `jac`, `IsJacobi`, `IsPersymmetric` (copied), `unitaryEvolution`,
`amplitude`, `HasPSTAt` (copied), and `IsPST`, as in the Conventions.

**Checks.**
- Two sites, `J = jac (b, b) (a)`: `exp(−itJ) 1 0 = −i e^(−itb) sin(at)`, of modulus
  `|sin(at)|`, so `IsPST J t` exactly when `2at` is an odd multiple of `π`.
- Three sites, no fields, both couplings `a > 0`: `exp(−itJ) 2 0 = (cos(√2 a t) − 1)/2`, which is
  `−1` at `t = π/(√2 a)`.
- One site, `J = (b)`: `exp(−itJ) 0 0 = e^(−itb)`, so `IsPST J t` holds for every `t`.

### 1.2 Mirror symmetry is necessary

For a Jacobi matrix `J` of size `n + 1` and any real `t`, prove `isPersymmetric_of_isPST`: if
`IsPST J t`, then `J` is persymmetric. (Kay, Lemma 2, with proof; the induction there is
written out below.)

Route. Let `A = J.map (↑)`, a Hermitian matrix since `J` is real symmetric, and
`U = unitaryEvolution A t`. *Equal moments at the ends.* By
`TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase` (for `A`, `u = 0`, `v = n`),
`U e₀ = γ eₙ` with `|γ| = 1`. `U` commutes with `A` (Mathlib `Commute.exp_right`) and `Uᴴ U = 1`
(`TauCetiRoadmap.SpectralQuantumWalks.unitaryEvolution_unitary`). Hence for every `m`,
`(A^m) n n = ⟨eₙ, A^m eₙ⟩ = ⟨U e₀, A^m U e₀⟩ = ⟨e₀, Uᴴ U A^m e₀⟩ = (A^m) 0 0`, so
`(J^m) n n = (J^m) 0 0`. *The reversed matrix.* Let `J = jac b a (n + 1)` and
`J′ = J.submatrix Fin.rev Fin.rev`; `J′ = jac b′ a′ (n + 1)` with `b′_k = b_(n−k)` and
`a′_k = a_(n+1−k)`, again a Jacobi matrix, and `(J′^m) 0 0 = (J^m) n n = (J^m) 0 0` for every `m`.
*Walks.* For a Jacobi matrix `K = jac b a (n + 1)`, `(K^m) 0 0` is the sum over walks
`0 = i₀, i₁, …, i_m = 0` with `|i_(s+1) − i_s| ≤ 1` of `∏_s K i_s i_(s+1)`. Let `0 ≤ k ≤ n`. A
closed walk of length `2k` from `0` visits only sites `≤ k`, and visits `k` only as
`0, 1, …, k, …, 1, 0`; so `(K^(2k)) 0 0 = (a₁ ⋯ a_k)² + F_k`, where `F_k` is a polynomial with
integer coefficients, the same for every `K` of size `n + 1`, in `b₀, …, b_(k−1)` and
`a₁, …, a_(k−1)`. A closed walk of length `2k + 1` visits only sites `≤ k`, and exactly one of
them, `0, …, k, k, …, 0`, uses the entry `b_k`; so `(K^(2k+1)) 0 0 = (a₁ ⋯ a_k)² b_k + G_k` with
`G_k` a polynomial, the same for every `K`, in `b₀, …, b_(k−1)` and `a₁, …, a_k`. *Induction.*
Comparing `K = J` and `K = J′` for `m = 1` gives `b′₀ = b₀`. If `b′_j = b_j` for `j < k` and
`a′_j = a_j` for `1 ≤ j < k`, then `m = 2k` gives `(a′₁ ⋯ a′_k)² = (a₁ ⋯ a_k)²`, so `a′_k = a_k`
because all these couplings are positive, and then `m = 2k + 1` gives `b′_k = b_k`. So `J′ = J`,
and since `Jᵀ = J` this is `IsPersymmetric J`.

*Needs:* `TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase`,
`TauCetiRoadmap.SpectralQuantumWalks.unitaryEvolution_unitary`; Mathlib `Commute.exp_right`.

**Checks.**
- `J = jac (1, −1) (1)` is a Jacobi matrix that is not persymmetric. `J² = 2`, so
  `exp(−itJ) = cos(√2 t) − i sin(√2 t) J/√2`, whose entry `(1, 0)` is `−i sin(√2 t)/√2`, of
  modulus at most `1/√2` for every `t`: no PST, as 1.2 requires.
- The walk counts at `k = 1`: `(K²) 0 0 = b₀² + a₁²` and `(K³) 0 0 = b₀³ + 2 a₁² b₀ + a₁² b₁`.

### Examples

- Every Jacobi matrix of size `2` with `b₀ = b₁`, and every one of size `3` with `b₀ = b₂` and
  `a₁ = a₂`, is persymmetric.

### Dependencies

SpectralQuantumWalks (Layers 0 and 2: the three copied definitions and the two theorems above);
FiniteJacobiMatricesAndInverseSpectralProblems 1.1 and 3.1 (copied definitions);
SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 (copied definition); Mathlib.

## Layer 2: the end components of the eigenvectors

### 2.1 Simple spectrum and the end product

For a Jacobi matrix `J` of size `n + 1`, prove `exists_strictMono_charpoly_eq_and_end_product`:
the eigenvalues of `J` are distinct, `χ_J = ∏ (X − l_i)` for some `l 0 < ⋯ < l n`; and for every
real `x` and every real vector `v` with `J v = x v`,
`v₀ vₙ χ_J′(x) = (a₁ ⋯ aₙ) (v · v)`. (Proved here.)

Route. Let `u₀, …, uₙ` be Mathlib's orthonormal eigenbasis of the symmetric `J`
(`Matrix.IsHermitian.eigenvectorBasis`, `Matrix.IsHermitian.mulVec_eigenvectorBasis`) with
eigenvalues `λ₀, …, λₙ`,
so that `χ_J = ∏_k (X − λ_k)` (`Matrix.IsHermitian.charpoly_eq`). *The corner of the resolvent.*
For real `z` not among the `λ_k`, `B = z − J` is invertible and
`B⁻¹ = Σ_k (z − λ_k)⁻¹ u_k u_kᵀ`, so `B⁻¹ n 0 = Σ_k u_k(n) u_k(0)/(z − λ_k)`. Also
`B⁻¹ = (det B)⁻¹ adj B` (`Matrix.inv_def`) with `det B = χ_J(z)` (`Matrix.eval_charpoly`), and
`adj B n 0 = (−1)^n det M` (`Matrix.adjugate_fin_succ_eq_det_submatrix`), where `M` is `B` without
row `0` and column `n`: `M i j = B (i + 1) j` for `i, j < n`. `M i j = 0` for `j < i` (then
`i + 1 − j ≥ 2`) and `M i i = −a_(i+1)`, so `M` is upper triangular with
`det M = (−1)^n a₁ ⋯ aₙ` (`Matrix.det_of_isUpperTriangular`), and `adj B n 0 = a₁ ⋯ aₙ`; for
`n = 0`, `M` is empty and both sides are `1`. Multiplying by `χ_J(z)`,
`Σ_k u_k(n) u_k(0) ∏_(j≠k) (z − λ_j) = a₁ ⋯ aₙ` for all but finitely many `z`, hence as
polynomials (`Polynomial.eq_of_infinite_eval_eq`). *Distinct eigenvalues.* If `λ_k = λ_(k′)` for
some `k ≠ k′`, evaluating at `z = λ_k` makes every term of the left side vanish (the product of
term `j` contains `λ_k − λ_k′` or `λ_k − λ_k`), while the right side is positive; so the `λ_k`
are distinct, and sorting them (Mathlib `Tuple.sort`, `Tuple.monotone_sort`; monotone and
injective is strictly monotone) gives `l`. *The end product.* At `z = λ_k`,
`u_k(n) u_k(0) ∏_(j≠k) (λ_k − λ_j) = a₁ ⋯ aₙ`, and `∏_(j≠k) (λ_k − λ_j) = χ_J′(λ_k)`
(`Lagrange.eval_nodal_derivative_eval_node_eq`). If `J v = x v`, write `v = Σ_k c_k u_k`; then
`Σ_k c_k (λ_k − x) u_k = 0`, so `c_k = 0` unless `λ_k = x`. If `x` is no `λ_k`, `v = 0` and both
sides vanish. Otherwise `x = λ_k` for one `k`, `v = c_k u_k`, and
`v₀ vₙ χ_J′(x) = c_k² a₁ ⋯ aₙ = (a₁ ⋯ aₙ)(v · v)`.

*Needs:* Mathlib `Matrix.IsHermitian.eigenvectorBasis`,
`Matrix.IsHermitian.mulVec_eigenvectorBasis`, `Matrix.IsHermitian.charpoly_eq`,
`Matrix.inv_def`, `Matrix.eval_charpoly`, `Matrix.adjugate_fin_succ_eq_det_submatrix`,
`Matrix.det_of_isUpperTriangular`, `Polynomial.eq_of_infinite_eval_eq`, `Tuple.monotone_sort`,
`Lagrange.eval_nodal_derivative_eval_node_eq`.

**Checks.**
- `J = jac (0, 0, 0) (1, 1)`: `χ_J = X³ − 2X`, `χ_J′ = 3X² − 2`. For `x = √2`, `v = (1, √2, 1)`:
  `1 · 1 · 4 = 4 = 1 · 1 · (1 + 2 + 1)`. For `x = 0`, `v = (1, 0, −1)`: `1 · (−1) · (−2) = 2 =
  1 · 1 · 2`.
- `n = 0`, `J = (b)`: `χ_J′ = 1`, and the identity reads `v₀² = v₀²`.
- Without positive couplings the eigenvalues need not be distinct: `jac (0, 0) (0)` is the zero
  matrix, with `χ = X²`.

### 2.2 Mirror parity

For a persymmetric Jacobi matrix `J` of size `n + 1` with eigenvalues `l 0 < ⋯ < l n`, prove
`eigenvector_rev_eq_neg_one_pow`: if `J v = l_k v`, then `v (n − j) = (−1)^(n−k) v j` for every
`j`. (Proved here.)

Route. Persymmetry and symmetry give `J R = R J`, so `J (R v) = l_k (R v)`. By 2.1 the eigenvalues
are distinct, so (as in its route) the vectors with `J w = l_k w` are the multiples of one unit
vector `u`. If `v = 0` there is nothing to prove; otherwise `v = c u` and `R v = c′ u`, so
`R v = ε v`, and `ε² = 1` since `R² = 1`. Then `vₙ = (R v)₀ = ε v₀`, and 2.1 gives
`ε v₀² χ_J′(l_k) = (a₁ ⋯ aₙ)(v · v) > 0`. Since `χ_J′(l_k) = ∏_(i≠k) (l_k − l_i)` has exactly
`n − k` negative factors (those with `i > k`), its sign is `(−1)^(n−k)`, and `ε = (−1)^(n−k)`.

*Needs:* 2.1; Mathlib `Lagrange.eval_nodal_derivative_eval_node_eq`.

**Checks.**
- `J = jac (0, 0, 0) (1, 1)`, `l = (−√2, 0, √2)`: the eigenvectors `(1, −√2, 1)`, `(1, 0, −1)`,
  `(1, √2, 1)` are symmetric, antisymmetric, symmetric, as `(−1)^(2−k)` predicts.
- Without persymmetry the parity fails: `jac (1, −1) (1)` has the eigenvector `(1 + √2, 1)` for
  `√2`, which is not symmetric.

### Examples

- For a persymmetric Jacobi matrix, the largest eigenvalue `l n` has a symmetric eigenvector,
  and `l (n − 1)` an antisymmetric one (for `n ≥ 1`).

### Dependencies

Layer 1 (definitions); Mathlib.

## Layer 3: the transfer criterion and the inverse problem

### 3.1 The criterion

For a Jacobi matrix `J` of size `n + 1` with eigenvalues `l 0 < ⋯ < l n` and real `t`, prove
`isPST_iff`: `IsPST J t` if and only if `J` is persymmetric and for every `0 ≤ k < n` there is an
integer `m` with `(l (k + 1) − l k) t = (2m + 1)π`. (Kay, Lemma 3 with proof and (4); Kay's
appeal to the sign changes of eigenvectors, his Lemma 4, is replaced by 2.2.)

Route. Let `u_k` be a unit eigenvector of `l_k` (2.1); the `u_k` are orthonormal, and
`e₀ = Σ_k u_k(0) u_k`, `eₙ = Σ_k u_k(n) u_k`. With `A = J.map (↑)`,
`exp(−itA) u_k = e^(−itl_k) u_k`: write `A = W D W⁻¹` with `W` unitary and `D` diagonal
(`Matrix.IsHermitian.spectral_theorem`), so `exp(−itA) = W exp(−itD) W⁻¹` (`Matrix.exp_conj`) and
`exp(−itD)` is diagonal with entries `e^(−itλ)` (`Matrix.exp_diagonal`). By 2.1,
`u_k(0) u_k(n) χ_J′(l_k) = a₁ ⋯ aₙ ≠ 0`, so `u_k(0) ≠ 0`. *Only if.* `J` is persymmetric by 1.2, so
`u_k(n) = (−1)^(n−k) u_k(0)` by 2.2. By
`TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase`, `exp(−itA) e₀ = γ eₙ` with
`|γ| = 1`; comparing coefficients of `u_k`, `e^(−itl_k) u_k(0) = γ (−1)^(n−k) u_k(0)`, so
`e^(−itl_k) = γ (−1)^(n−k)` for every `k`. Dividing two consecutive ones,
`e^(−i(l_(k+1) − l_k)t) = −1`, so `exp(−i(l_(k+1) − l_k)t − iπ) = 1`, and by
`Complex.exp_eq_one_iff` `(l_(k+1) − l_k) t + π = −2πm₀` for an integer `m₀`; take `m = −m₀ − 1`.
*If.* By 2.2 again `eₙ = Σ_k (−1)^(n−k) u_k(0) u_k`. Put `γ = e^(−itl_n)`. Since
`e^(i(l_(k+1) − l_k)t) = e^(i(2m+1)π) = −1`, downward induction gives `e^(−itl_k) = γ (−1)^(n−k)`.
Then `exp(−itA) e₀ = Σ_k e^(−itl_k) u_k(0) u_k = γ eₙ`, its entry `n` is `γ`, of modulus `1`.

*Needs:* 1.2, 2.1, 2.2; `TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase`; Mathlib
`Matrix.IsHermitian.spectral_theorem`, `Matrix.exp_conj`, `Matrix.exp_diagonal`,
`Complex.exp_eq_one_iff`.

**Checks.**
- Both conditions are needed. `J = jac (0, 0, 0) (3/5, 4/5)` has `χ_J = X³ − X`, eigenvalues
  `−1, 0, 1`, gaps `1`, so the gap condition holds at `t = π`; but `J` is not persymmetric, and
  indeed `J³ = J` gives `exp(−itJ) 2 0 = (12/25)(cos t − 1)`, of modulus at most `24/25`.
- The persymmetric `jac (0, 0, 0) (1, 1)` has gaps `√2`, so PST exactly at the odd multiples of
  `π/√2`, in agreement with the three-site Check of 1.1.
- `t = 0` and `n ≥ 1`: both sides are false (`exp 0 = 1` has entry `(n, 0)` equal to `0`, and
  `0 = (2m + 1)π` has no solution). For `n = 0` both sides are true.

### 3.2 The mirror form of the evolution

For a Jacobi matrix `J` of size `n + 1` and real `t`, prove
`isPST_iff_exists_unitaryEvolution_eq`: `IsPST J t` if and only if there is `γ` with `|γ| = 1`
and `exp(−itJ) = γ R`, that is `exp(−itJ) i j = γ` for `i = n − j` and `0` otherwise. (Kay, the
remark in the proof of Lemma 3 that every site is sent to its mirror site; proved here.)

Route. *If:* the entry `(n, 0)` is `γ`. *Only if:* take `l` from 2.1. By 3.1, `J` is persymmetric
and the gaps satisfy the condition, and as in its route `e^(−itl_k) = γ (−1)^(n−k)` with
`γ = e^(−itl_n)`. With the `u_k` of 3.1, `exp(−itA) = Σ_k e^(−itl_k) u_k u_kᵀ`
`= γ Σ_k (−1)^(n−k) u_k u_kᵀ = γ Σ_k (R u_k) u_kᵀ = γ R Σ_k u_k u_kᵀ = γ R`, using
`R u_k = (−1)^(n−k) u_k` (2.2) and `Σ_k u_k u_kᵀ = 1`.

*Needs:* 2.1, 2.2, 3.1; Mathlib `Matrix.IsHermitian.spectral_theorem`, `Matrix.exp_conj`,
`Matrix.exp_diagonal`.

**Checks.**
- Krawtchouk chain with `n = 1` at `t = π`: `exp(−iπJ) = −i R`.
- Krawtchouk chain with `n = 2` at `t = π`: `exp(−iπJ) 2 0 = −1`, so `γ = −1` and
  `exp(−iπJ) = −R`.

### 3.3 Design by spectrum

For `l 0 < ⋯ < l n` and real `t` such that every gap times `t` is an odd multiple of `π`, prove
`existsUnique_isPST`: exactly one Jacobi matrix `J` of size `n + 1` has `χ_J = ∏ (X − l_i)` and
`IsPST J t`. (Kay, §2.3, where existence and uniqueness are stated with a citation of the
inverse eigenvalue problem; here that problem is FiniteJacobiMatricesAndInverseSpectralProblems
3.2.)

Route. *Existence.* FiniteJacobiMatricesAndInverseSpectralProblems 3.2 gives a persymmetric Jacobi
matrix `J₀` with `χ_(J₀) = ∏ (X − l_i)`; by 3.1 (with this `l`), `IsPST J₀ t`. *Uniqueness.* A
Jacobi `J` with `χ_J = ∏ (X − l_i)` and `IsPST J t` is persymmetric by 1.2, so `J = J₀` by the
uniqueness in FiniteJacobiMatricesAndInverseSpectralProblems 3.2.

*Needs:* 1.2, 3.1; FiniteJacobiMatricesAndInverseSpectralProblems 3.2 (the theorem of Hochstadt
and Hald).

**Checks.**
- `l = (−1, 0, 1)`, `t = π`: the chain is `jac (0, 0, 0) (1/√2, 1/√2)`, the Krawtchouk chain with
  `n = 2`.
- Gaps `1` and `2` at `t = π` (an even multiple): no Jacobi matrix with that spectrum has PST at
  `π`, by 3.1.

### 3.4 Fields and symmetric spectra

For a persymmetric Jacobi matrix `J` of size `n + 1`, prove `forall_diag_eq_zero_iff`: every
diagonal entry of `J` is `0` if and only if `χ_J(−X) = (−1)^(n+1) χ_J(X)`, that is, the spectrum
is symmetric about `0`. (Kay, Lemma 5, for the "if" direction, with a proof sketch through odd
moments; the route here is different and complete.)

Route. Let `D = diag((−1)^i)`, so `D² = 1` and `(D J D) i j = (−1)^(i+j) J i j`: `D J D` has the
diagonal of `J` and the negated couplings. Also `χ_J(−X) = det(−X − J) = (−1)^(n+1) det(X + J)
= (−1)^(n+1) χ_(−J)` (`Matrix.det_neg`), so the condition says `χ_(−J) = χ_J`. *Only if* (no
persymmetry used): if the diagonal is `0`, `D J D = −J`, and `χ_J = χ_(DJD) = χ_(−J)`
(`Matrix.charpoly_units_conj`). *If:* `J′ = −D J D = jac (−b) a (n + 1)` is a Jacobi matrix,
persymmetric since `J` is, with `χ_(J′) = χ_(−J) = χ_J`. By 2.1, `χ_J = ∏ (X − l_i)` with
`l` strictly increasing, so `J′ = J` by the uniqueness in
FiniteJacobiMatricesAndInverseSpectralProblems 3.2; hence `−b_i = b_i`, `b_i = 0`.

*Needs:* 2.1; FiniteJacobiMatricesAndInverseSpectralProblems 3.2 (the theorem of Hochstadt and
Hald); Mathlib `Matrix.det_neg`, `Matrix.charpoly_units_conj`.

**Checks.**
- `jac (1, 0, 1) (1, 1)` is persymmetric with nonzero fields: `χ = (X − 2)(X − 1)(X + 1)`, not
  symmetric.
- The "if" direction needs persymmetry: `jac (1, −1) (1)` has `χ = X² − 2`, a symmetric spectrum,
  and nonzero diagonal.
- `n = 0`: `J = (b)`, `χ(−X) = −X − b` and `−χ(X) = −X + b` agree exactly when `b = 0`.

### Examples

- With a symmetric admissible spectrum, the chain of 3.3 has no fields (3.4); this is how Kay
  designs field-free chains.
- For a Jacobi matrix `J`, `exp(−2itJ) = γ² · 1` whenever `IsPST J t` (3.2 and `R² = 1`): the
  state returns to every site at time `2t`.

### Dependencies

Layers 1–2; FiniteJacobiMatricesAndInverseSpectralProblems 3.2;
`TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase`; Mathlib.

## Layer 4: the Krawtchouk chain and optimality

### 4.1 The spectrum of the Krawtchouk chain

Define `krawtchoukChain n`. Prove `charpoly_krawtchoukChain`: its characteristic polynomial is
`∏_(i=0)^n (X − (i − n/2))`. (Kay, (6) and the hypercube argument after it; proved here.)

Route. *The hypercube.* Let `Ω = {0, 1}^n`, `|x|` the number of ones of `x ∈ Ω`, `V` the real
functions on `Ω` with the inner product `Σ_x f(x) g(x)`, `(X_j f)(x) = f(x + e_j)` (flip bit `j`)
and `H = (1/2) Σ_j X_j`. Let `1_w` be the indicator of `{|x| = w}` and
`ψ_w = 1_w / √C(n, w)`, `0 ≤ w ≤ n`, an orthonormal family spanning the space `S` of functions of
`|x|` alone. *The quotient.* `(H 1_w)(y) = (1/2) #{j : |y + e_j| = w}`, which is `(w + 1)/2` if
`|y| = w + 1`, `(n − w + 1)/2` if `|y| = w − 1`, and `0` otherwise. Since
`(w + 1) √(C(n, w + 1)/C(n, w)) = √((w + 1)(n − w))`,
`H ψ_w = (1/2) √((w + 1)(n − w)) ψ_(w+1) + (1/2) √(w (n − w + 1)) ψ_(w−1)` (terms outside
`0 ≤ w ± 1 ≤ n` are absent). So `S` is invariant and the matrix of `H` on `S` in the basis `ψ` is
`krawtchoukChain n` (coupling `√(k (n + 1 − k))/2` between `ψ_(k−1)` and `ψ_k`). *The
Hadamard transform.* Let `(T f)(x) = 2^(−n/2) Σ_y (−1)^(x·y) f(y)`, an orthogonal involution of `V`
with `T X_j T = Z_j`, `(Z_j f)(x) = (−1)^(x_j) f(x)` (substitute `y ↦ y + e_j`). `T` commutes with
every permutation of the bits, so it maps `S`, the functions invariant under these permutations,
onto itself. Hence `H` on `S` is conjugate, by the orthogonal `T|_S`, to `(1/2) Σ_j Z_j` on `S`,
which is diagonal in the basis `1_w` with eigenvalue `(n − 2w)/2` (each `Z_j` multiplies `1_w` at
`x` by `(−1)^(x_j)`, and `Σ_j (−1)^(x_j) = n − 2|x|`). The eigenvalues `n/2 − w`, `0 ≤ w ≤ n`,
are the `i − n/2`, `0 ≤ i ≤ n`, so similar matrices give
`χ = ∏_i (X − (i − n/2))`.

*Needs:* Mathlib `Matrix.charpoly_units_conj`.

**Checks.**
- `n = 1`: `χ = X² − 1/4`. `n = 2`: `χ = X³ − X`. `n = 3`: `χ = X⁴ − (5/2)X² + 9/16`
  `= (X² − 9/4)(X² − 1/4)`. `n = 4`: `χ = X⁵ − 5X³ + 4X`.
- The variant with couplings `√(k (n − k))/2` (Kay's `J_n` read with `N = n` sites) is wrong for
  this indexing: at `n = 2` it gives the couplings `1/2, 0`, not a Jacobi matrix.

### 4.2 Perfect state transfer in the Krawtchouk chain

For `n ≥ 1` and real `t`, prove `isPST_krawtchoukChain_iff`: `IsPST (krawtchoukChain n) t` if and
only if `t = (2m + 1)π` for an integer `m`. (Kay, §2.4: PST at `t₀ = π`, proof by the hypercube;
proved here for all times.)

Route. `krawtchoukChain n = jac 0 a (n + 1)` with `a_k = √(k (n + 1 − k))/2 > 0` for
`1 ≤ k ≤ n`, so it is a Jacobi matrix; `a_(n+1−k) = a_k` and the diagonal is constant, so it is
persymmetric. By 4.1 its eigenvalues are `l i = i − n/2`, strictly increasing with all gaps `1`.
By 3.1, `IsPST` holds exactly when for every `0 ≤ k < n` some integer `m` has `t = (2m + 1)π`;
since `n ≥ 1` there is such a `k`, and the condition is `t ∈ (2ℤ + 1)π`.

*Needs:* 3.1, 4.1.

**Checks.**
- `n = 1`: `exp(−iπJ) 1 0 = −i`. `n = 2`: `exp(−iπJ) 2 0 = −1`.
- `t = 2π` is not a PST time for `n ≥ 1`: there `exp(−2πiJ) = γ² · 1` (Examples of Layer 3)
  has entry `(n, 0)` equal to `0`.
- `n = 0` is excluded: the one-site chain has `IsPST` at every `t`.

### 4.3 The lower bound on the middle coupling

For a Jacobi matrix `J` of size `n + 1` and `t > 0` with `IsPST J t`, and an index `i` with
`2i + 1 = n` (so `n` is odd and the number of sites even), prove `le_middle_coupling_of_isPST`:
the middle coupling `J i (i + 1)` is at least `(n + 1)π/(4t)`. (Kay, §2.5.1, with a short proof;
written out here.)

Route. Take `l` from 2.1; by 1.2 and 3.1, `J` is persymmetric and every gap is `(2m + 1)π/t` with
`2m + 1 > 0` (gap and `t` are positive), hence at least `π/t`. Compute `tr(R J)` twice.
*Entries.* `tr(R J) = Σ_i J (n − i) i`, and `J (n − i) i ≠ 0` only if `|n − 2i| ≤ 1`; for odd `n`
these are `i = (n − 1)/2` and `(n + 1)/2`, and `tr(R J) = 2 J i₀ (i₀ + 1)` with
`2i₀ + 1 = n`. *Spectrum.* With the orthonormal `u_k` of 3.1 and `R u_k = (−1)^(n−k) u_k` (2.2),
`tr(R J) = Σ_k u_kᵀ R J u_k = Σ_k (−1)^(n−k) l_k`, which for odd `n` is
`Σ_(j=0)^((n−1)/2) (l_(2j+1) − l_(2j))`, a sum of `(n + 1)/2` gaps, at least `(n + 1)π/(2t)`.
So `2 J i₀ (i₀ + 1) ≥ (n + 1)π/(2t)`.

*Needs:* 1.2, 2.1, 2.2, 3.1.

**Checks.**
- `n = 1`: `J = jac (b, b) (a)` has PST at `t` exactly when `2at = (2m + 1)π` (Check of 1.1), so
  `a ≥ π/(2t) = (1 + 1)π/(4t)`.
- `n = 3`, Krawtchouk chain at `t = π`: the middle coupling is `√(2 · 2)/2 = 1 = 4π/(4π)`.

### 4.4 Sharpness

For `t > 0`, prove `isPST_smul_krawtchoukChain`: `(π/t) · krawtchoukChain n` has PST at time `t`,
and all its entries are at most `(n + 1)π/(4t)`. (Kay, §2.5.1, where the
analytic scheme is said to attain the bound; proved here.)

Route. `exp(−it (c J)) = exp(−i(ct) J)`, so `IsPST (c J) t ↔ IsPST J (ct)`; with `c = π/t`, 4.2
at `m = 0` gives PST for `n ≥ 1`, and for `n = 0` the matrix is `(0)` with
`exp(0) = 1`. The diagonal is `0`, entries off the three diagonals are `0`, and
`k (n + 1 − k) ≤ ((n + 1)/2)²` gives `√(k (n + 1 − k))/2 ≤ (n + 1)/4`; multiply by `π/t > 0`.

*Needs:* 4.2.

**Checks.**
- `n = 3`, `t = π`: couplings `√3/2, 1, √3/2`, maximum `1 = 4π/(4π)`, attained in the middle,
  so 4.3 is sharp for `n = 3`.
- `n = 2`, `t = π`: couplings `√2/2, √2/2 < 3/4`; the bound of 4.3 is not claimed for odd chain
  lengths.

### Examples

- For a Jacobi chain with PST at `t > 0` the spectral width `l n − l 0` is a sum of `n` gaps,
  each at least `π/t`, so at least `nπ/t`; the scaled Krawtchouk chain has width exactly `nπ/t`.

### Dependencies

Layers 1–3; Mathlib.

## Scope and ownership

**Owned here:** PST between the ends of a Jacobi chain and its consequences: mirror symmetry
(1.2), the end product and simple spectrum of a Jacobi matrix (2.1), mirror parity (2.2), the
spectral criterion (3.1), the mirror form of the evolution (3.2), the PST chain with a prescribed
admissible spectrum (3.3), fields and symmetric spectra (3.4), the Krawtchouk chain (4.1–4.2) and
the coupling bound with its sharpness (4.3–4.4).

**Taken from other roadmaps.** SpectralQuantumWalks (by another contributor) owns the evolution of a
Hermitian matrix and PST between vertices of a general weighted graph; its three definitions are
copied verbatim, and 1.2 and 3.1 use its theorems
`TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase` and
`TauCetiRoadmap.SpectralQuantumWalks.unitaryEvolution_unitary`. It also states, as README targets
without Lean statements, Godsil's general arithmetic criterion for PST, the exact classification of
PST in unweighted paths and cycles, and PST between antipodal vertices of the hypercube; this
roadmap restates none of them. Its Layer 2 item that PST implies strong cospectrality has a
different conclusion from 1.2 (mirror symmetry of the matrix), and its Layer 6 reduction of the
hypercube walk to the Hamming-weight chain is not used. 3.1 is a criterion for Jacobi chains with
its own route, 4.1 proves only the eigenvalues of the Hamming-weight quotient, and the uniform
chain is used only in Checks.
FiniteJacobiMatricesAndInverseSpectralProblems owns Jacobi and persymmetric matrices (copied) and
the persymmetric inverse problem (its 3.2), on which 3.3 and 3.4 rest.
SpecialFunctionsOrthogonalPolynomialsGeneral owns the tridiagonal matrix `jacobiMatrix` (copied).
OscillationMatricesAndSmallVibrations owns the sign changes of eigenvectors of tridiagonal matrices
(its 3.2), which is Kay's Lemma 4; 2.2 needs only the end components and does not use it.
SpecialFunctionsSU2MatrixElements owns the spin matrices and the Wigner functions; the Krawtchouk
chain is the matrix of `J_x` for spin `n/2`, but 4.1 is proved through the hypercube and uses
nothing there. DelsarteTheoryOfCodesAndDesigns and Tau Ceti's `TauCeti.krawtchouk` own the
Krawtchouk polynomials, after which the chain is named; they are not used.

**Boundaries.** Not treated: PST between other pairs of sites, pretty good state transfer,
chains with complex couplings or longer-range couplings, the higher excitation subspaces and the
Jordan–Wigner transformation, Kay's transfer rates (his Lemma 6) and timing errors, noise, and
PST on graphs other than paths (SpectralQuantumWalks' subject).

**Prior formalization.** Three public Lean developments touch these objects; nothing is taken from
them.

-  [Graphplay](https://github.com/emberian/graphplay) (ember arlynx, the author of
  SpectralQuantumWalks; MIT or Apache-2.0; read at commit 14041ea). Its weighted graphs have zero
  diagonal (no fields). `Graphplay/StdLib/Path.lean` proves `Graphplay.StdLib.isPST_CLWPath`: the
  path with couplings `√(k (n + 1 − k))`, twice the Krawtchouk chain, has PST between its ends at
  `π/2`, through the Hamming-weight quotient of the hypercube; this is the case `m = 0` of 4.2,
  after scaling. The same file proves that unweighted paths on at least four vertices have no
  endpoint PST (`path_no_PST_of_ge_three`), and `Graphplay/PST/Cospectrality.lean` proves a
  Godsil-type criterion (`IsStronglyCospectral.isPST_iff_godsilPSTReady`): for a real symmetric
  weighted graph with zero diagonal and a vertex `u` at which every eigenvalue has nonzero
  projection, PST from `u` to `v` at some positive time is equivalent to eigenvalues `b + a k_λ`,
  `a > 0`, with the projector entries at `(u, v)` signed by `(−1)^(k_λ)`; 3.1 is a fixed-time
  criterion for chains with fields, in terms of mirror symmetry. Mirror symmetry, mirror parity, the
  criterion in the form of 3.1, the inverse problem, fields and the coupling bound are not there.
- [spectral-eclipse-frontier](https://github.com/0thernes/spectral-eclipse-frontier) (A. S.
  Donahue; Apache-2.0; read at commit e6f6cab) defines a tridiagonal `jacobiMatrix`, persymmetry
  and transfer amplitudes, proves PST at `π` for an explicit family of five-site chains
  (`SpectralEclipse/NonSymmetricFamily.lean`), and takes mirror parity and the PST phase
  conditions as hypotheses of `ese_ete_duality`. None of the targets above is proved there.
- [qatlib](https://github.com/quantum-atlas-ai/qatlib) (Qatlib Contributors; Apache-2.0; read at
  commit 1b1363f). `Qatlib/Papers/StateTransfer03/MainResults/Source/EngineeredChain.lean` defines
  the chain on `N` sites with couplings `λ √(k (N − k))/2` (`engineeredAdj`), the Krawtchouk chain
  scaled by `λ`, and proves its couplings positive and mirror symmetric
  (`engineeredCoupling_reflect`). `EngineeredAmplitude.lean` in the same folder proves
  `engineered_perfect_transfer`: a sum `Σ_k w_k e^(−itE_k)` built from prescribed energies
  `E_k` and binomial weights `w_k` has modulus `1` at `t = π/λ`; this sum is not related there
  to `engineeredAdj` or to its exponential. `ChainClassification.lean` proves the corresponding
  negative statement for the spectral data of the unweighted path on four or more sites
  (`chain_no_perfect_transfer_four`). `Qatlib/Papers/QWalkDiff01/MainResults/SpectralReduction.lean`
  proves, for one tridiagonal matrix (the reduced glued-tree Hamiltonian), that its eigenspaces are
  lines and that the two end components of an eigenvector agree up to sign (`eigenvector_rev`).
  None of the targets above is proved there.

## Exact supplier contracts

### From Mathlib

- `Matrix.IsHermitian.eigenvectorBasis`, `Matrix.IsHermitian.mulVec_eigenvectorBasis`,
  `Matrix.IsHermitian.charpoly_eq`, `Matrix.IsHermitian.spectral_theorem`
  (`Mathlib/Analysis/Matrix/Spectrum.lean`): for Hermitian `A`, an orthonormal eigenbasis with
  `A v_j = λ_j v_j`, `A.charpoly = ∏ (X − C λ_j)`, and `A` the conjugate of
  `diagonal λ` by `hA.eigenvectorUnitary`.
- `Matrix.exp_conj` (`Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean`): for `IsUnit U`,
  `exp (U * A * U⁻¹) = U * exp A * U⁻¹`, over a complete normed commutative ring;
  `Matrix.exp_diagonal` (same file): `exp (diagonal v) = diagonal (exp v)`.
- `Commute.exp_right` (`Mathlib/Analysis/Normed/Algebra/Exponential.lean`):
  `Commute x y → Commute x (exp y)`.
- `Matrix.inv_def` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`):
  `A⁻¹ = Ring.inverse A.det • A.adjugate`.
- `Matrix.eval_charpoly` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`):
  `M.charpoly.eval t = (scalar t − M).det`; `Matrix.charpoly_units_conj` (same file):
  `(M * N * M⁻¹).charpoly = N.charpoly` for a unit `M`.
- `Matrix.adjugate_fin_succ_eq_det_submatrix` (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`):
  `A.adjugate i j = (−1)^(j + i) * (A.submatrix j.succAbove i.succAbove).det`.
- `Matrix.det_of_isUpperTriangular` (`Mathlib/LinearAlgebra/Matrix/Block.lean`): the determinant
  of an upper triangular matrix is the product of its diagonal.
- `Matrix.det_neg` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`):
  `(−A).det = (−1)^(card n) * A.det`.
- `Polynomial.eq_of_infinite_eval_eq` (`Mathlib/Algebra/Polynomial/Roots.lean`): over a domain,
  polynomials agreeing on an infinite set are equal.
- `Lagrange.eval_nodal_derivative_eval_node_eq` (`Mathlib/LinearAlgebra/Lagrange.lean`): the
  derivative of `∏_(j∈s) (X − v_j)` at `v_i`, `i ∈ s`, is `∏_(j∈s, j≠i) (v_i − v_j)`.
- `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`): `f ∘ Tuple.sort f` is monotone.
- `Complex.exp_eq_one_iff` (`Mathlib/Analysis/SpecialFunctions/Complex/Log.lean`):
  `exp x = 1 ↔ ∃ n : ℤ, x = n * (2π i)`.

### From TauCetiRoadmap.FiniteJacobiMatricesAndInverseSpectralProblems

- `jac`, `IsJacobi` (1.1) and `IsPersymmetric` (3.1), copied verbatim.
- `existsUnique_isPersymmetric` (3.2): for `l : Fin (n + 1) → ℝ` with `StrictMono l`, there is
  exactly one `J` with `IsJacobi J`, `IsPersymmetric J` and `J.charpoly = ∏ i, (X − C (l i))`.

### From TauCetiRoadmap.SpectralQuantumWalks

- `unitaryEvolution`, `amplitude` (Layer 0) and `HasPSTAt` (Layer 2), copied verbatim.
- `TauCetiRoadmap.SpectralQuantumWalks.unitaryEvolution_unitary` (Layer 0): for Hermitian `A`,
  `(unitaryEvolution A t)ᴴ * unitaryEvolution A t = 1`.
- `TauCetiRoadmap.SpectralQuantumWalks.hasPSTAt_iff_exists_phase` (Layer 2): for Hermitian `A`,
  `HasPSTAt A u v t` if and only if
  `(unitaryEvolution A t).mulVec (Pi.single u 1) = γ • Pi.single v 1` for some `γ` with
  `‖γ‖ = 1`.

### From TauCetiRoadmap.SpecialFunctionsOrthogonalPolynomialsGeneral

- `jacobiMatrix a b c n` (1.3), copied verbatim: `b i` on the diagonal, `a i` at `(i, i + 1)`,
  `c i` at `(i, i − 1)`.

## References

- A. Kay, *A review of perfect, efficient, state transfer and its application as a constructive
  tool*, [arXiv:0903.4274v3](https://arxiv.org/abs/0903.4274v3): §2 (the single-excitation matrix),
  §2.2 (Lemma 2, Lemma 3, Lemma 4, (4)), §2.3 (Lemma 5), §2.4 ((6) and the hypercube argument),
  §2.5.1 (the coupling bound).
