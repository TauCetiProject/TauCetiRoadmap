# Roadmap: Widths of function classes

**Summary.** This roadmap computes and estimates the n-widths of Kolmogorov, Gelfand, Bernstein
and Tikhomirov (linear widths) and the entropy numbers of the classical function classes, stated
as s-numbers of operators. It has four layers.

- *Widths compared.* Tikhomirov's theorem that the unit ball of an `(n+1)`-dimensional subspace
  has Kolmogorov widths `1` up to index `n`, the comparison `bₙ ≤ dₙ` with the Bernstein numbers,
  the identity `dₙ = bₙ` on an `(n+1)`-dimensional source, and Carl's inequality, which passes
  polynomial decay from the Kolmogorov numbers to the entropy numbers.
- *Finite-dimensional maps.* Kolmogorov numbers of diagonal maps into a smaller exponent (and,
  by duality, their Gelfand numbers), the Kolmogorov numbers of diagonal maps from `ℓ₁ᴹ` to
  `ℓ₂ᴹ`, the transpose duality between Kolmogorov and Gelfand numbers, Pinkus's lower bound from
  `ℓ₁ᴹ` to `ℓ∞ᴹ`, and the Kashin–Garnaev–Gluskin order of the Kolmogorov numbers into `ℓ∞ᴺ`.
- *Isotropic Sobolev classes on the torus.* The embedding of `Hˢ(𝕋ᵈ)` into `L²(𝕋ᵈ)` as a Fourier
  multiplier: the exact approximation numbers on the circle, two-sided bounds of order
  `n^(-s/d)` with explicit constants, the sharp constant `ω_d^(s/d)` with `ω_d` the volume of the
  unit ball, and the order of the entropy numbers.
- *Hyperbolic crosses and mixed smoothness.* The count of the hyperbolic cross `Γ_d(N)` through
  divisor sums, its bound `3ᵈ N (1 + log N)^(d-1)` and its asymptotic constant `2ᵈ / (d-1)!`, and
  for `Hˢ_mix(𝕋ᵈ)` the Kühn–Sickel–Ullrich asymptotic constant `(2ᵈ / (d-1)!)ˢ`.

The nearest roadmaps are these. [SNumbers][SN] defines the Kolmogorov, Gelfand, Bernstein and
entropy numbers of operators and owns their axioms, their comparisons, duality for compact
operators and the approximation numbers of diagonal maps; the pinned Tau Ceti implements its
definitions and many of its comparisons, and this roadmap consumes them and evaluates them on
concrete operators. [CompressedSensingRecovery][CSR] Layer 6 owns the Gelfand widths of
`ℓ₁ᴺ`-balls in `ℓ_pᴺ` (Kashin, Garnaev–Gluskin); §2.6 here dualizes them.
[ParametricApproximationAndModelReduction][PAMR] §1.1 owns the Kolmogorov width of a subset of a
Banach space; this roadmap works with operators and does not restate it.
[QuasiMonteCarloSparseGridsAndTractability](../QuasiMonteCarloSparseGridsAndTractability/README.md)
§4.1 identifies minimal errors on Hilbert spaces with approximation numbers and §4.4 owns the
singular values of tensor products; Layers 3 and 4 give the approximation numbers that those
results turn into minimal errors. [TopologicalCombinatorics](../TopologicalCombinatorics/README.md)
§4.1 supplies the Borsuk–Ulam theorem behind §1.1.

## How to read the build

Layer 1 is general: it holds for bounded operators between real normed spaces. Layer 2 applies it
and the SNumbers theory to matrices between the spaces `PiLp p (fun _ : Fin N => ℝ)`. Layers 3 and 4
do not use Layer 2, and they use Layer 1 only through §3.4 (Carl's inequality); they reduce every
width of a Fourier multiplier to a counting problem for lattice points, through the approximation
numbers of diagonal operators in Tau Ceti (relabelled in 3.0) and the uniqueness of s-numbers on
Hilbert spaces (Tau Ceti `TauCeti.SNumbers.IsSNumberSequence.eq_singularValue`). Each layer ends
with its Checks; every number in them follows from the definitions by direct computation.

## Conventions

- All width sequences are zero-based and `ℝ≥0`-valued, as in SNumbers and Tau Ceti. For
  `T : X →L Y`, Tau Ceti's `ContinuousLinearMap.kolmogorovNumber` gives `dₙ(T)` (subspaces of
  `Y` of dimension `≤ n`), `ContinuousLinearMap.gelfandNumber` gives `cₙ(T)` (closed subspaces of
  `X` of codimension `≤ n`), `ContinuousLinearMap.bernsteinNumber` gives `bₙ(T)` (subspaces of
  `X` of dimension `n + 1`), `ContinuousLinearMap.entropyNumber` gives the dyadic entropy number
  `eₙ(T)` (at most `2ⁿ` balls), and `ContinuousLinearMap.singularValue` gives the approximation
  number `aₙ(T)` (operators of rank `≤ n`). These are the widths of Pinkus 1985,
  Chapter II, §7, of the image of the unit ball: `dₙ`, `dⁿ`, `bₙ` and the linear width `δₙ`.
  Dũng–Temlyakov–Ullrich write `λ_m` for the linear width with rank `≤ m` ((4.1.1), p. 46), which
  is `aₘ` here.
- The four width definitions are Tau Ceti's implementations of SNumbers SN-A08, SN-A10, SN-A16
  and SN-D01, in `TauCeti/Analysis/Normed/Operator/SNumbers/` (`Gelfand.lean`, `Kolmogorov.lean`,
  `Bernstein.lean`, `Entropy/Basic.lean`). Only `diagOp` (SN-E04) is a verbatim local copy, in the
  namespace `TauCetiRoadmap.WidthsOfFunctionClasses`. The radii admissible in the entropy numbers
  always include `‖T‖`, so `eₙ(T) ≤ ‖T‖` (`ContinuousLinearMap.entropyNumber_le_nnnorm`); for a
  complete target `eₙ(T) → 0` holds only for compact `T`
  (`ContinuousLinearMap.isCompactOperator_iff_tendsto_entropyNumber`, SNumbers SN-D06).
- `matrixCLM p q A` is the real `N × M` matrix `A` from `ℓ_pᴹ` to `ℓ_qᴺ` (source exponent first),
  while the copied `diagOp p q σ` keeps the SNumbers order: target `ℓ_p`, source `ℓ_q`. Pinkus's
  `dₙ(𝒟_p; ℓ_q)` is `dₙ(diagOp q p σ)`.
- Exponents are `ℝ≥0∞` with `[Fact (1 ≤ p)]`. In `1 / p.toReal` the value `p = ∞` gives `0`,
  which is the intended `1/∞`. Real powers are `Real.rpow`, and `0 ^ (-x) = 0` in Lean for
  `x ≠ 0`; every bound of the form `n ^ (-x)` therefore carries `1 ≤ n`.
- The torus is Mathlib's `UnitAddTorus (Fin d)` with Haar measure of mass `1`, and Fourier
  coefficients are taken through the Hilbert basis `UnitAddTorus.mFourierBasis`. A symbol `w`
  bounded by `1` gives the multiplier `torusMultiplier`, which multiplies the coefficient at
  `k ∈ ℤᵈ` by `w k`. The Sobolev space `Hˢ(𝕋ᵈ)` with norm `∑ (1 + |k|²)ˢ |f̂(k)|²` is isometric to
  `L²` by the inverse multiplier, so the widths of its unit ball in `L²` are the s-numbers of the
  multiplier with symbol `(1 + |k|²)^(-s/2)`; likewise for `Hˢ_mix` with
  `∏ (1 + k_j²)^(-s/2)`, the norm (10.2.1) of Dũng–Temlyakov–Ullrich (p. 174).
- The pinned Tau Ceti has the circle Sobolev spaces `TauCeti.CircleSobolev` with the weight
  `(1 + |k|)^(2s)` and the inclusions `TauCeti.CircleSobolev.inclusion`. For `d = 1` its
  `Hˢ → H⁰` inclusion is the multiplier with symbol `(1 + |k|)^(-s)`, whose approximation numbers
  are `(1 + ⌈n/2⌉)^(-s)` by the same rearrangement as in 3.0. Its weight and `(1 + k²)^(s/2)`
  differ by a factor between `1` and `2^(s/2)`, so the two normalizations give the same orders and
  different constants. The multiplier model is used because it covers every `d` and the weight
  `(1 + |k|²)ˢ` of (10.2.1), which `TauCeti.CircleSobolev` does not.
- On a Hilbert space every s-number sequence is the approximation-number sequence
  (`TauCeti.SNumbers.IsSNumberSequence.eq_singularValue`, SNumbers SN-B03); in particular
  `dₙ = cₙ = bₙ = aₙ` for the multipliers of Layers 3 and 4, and every statement there about `aₙ` is
  a statement about all four widths.

## Layer 1: widths of operators compared

### 1.1 Tikhomirov's theorem

- **Tikhomirov's theorem** (`kolmogorovNumber_subtypeL_eq_one`): for a subspace `M` of a real
  normed space `X` with `finrank M = n + 1` and `k ≤ n`, the inclusion of `M` into `X` has
  `d_k = 1` (Pinkus 1985, Chapter II, Theorem 1.5, p. 12).

*Proof route.* `d_k ≤ d₀ = 1` is the norm of the inclusion, and `d_k` is antitone in `k`, so it
suffices to show `dₙ ≥ 1`. Fix an `n`-dimensional subspace `V` of `X`. Replace the norm of `X` on
the finite-dimensional space `M + V` by the strictly convex norm `‖y‖ + ε |y|₂` for a Euclidean
norm `|·|₂`; then every `x ∈ M` has a unique best approximation `P_ε x ∈ V`, and `P_ε` is odd
and continuous on the unit sphere of `M`. The Borsuk–Ulam theorem (TopologicalCombinatorics
§4.1, with `finrank V < finrank M`) gives `x` on the sphere with `P_ε x = P_ε (-x) = -P_ε x`, so
`P_ε x = 0` and the distance from `x` to `V` in the perturbed norm is at least `1`. Let `ε → 0`
along a sequence and pass to a limit point of the chosen `x` by compactness of the sphere of `M`.

*Needs:* TopologicalCombinatorics §4.1; Tau Ceti
`ContinuousLinearMap.kolmogorovNumber_eq_iInf_sSup_infNndist` (unit-ball form); Mathlib compactness
of spheres in finite dimension.

### 1.2 Bernstein numbers below Kolmogorov numbers

- **Bernstein below Kolmogorov** (`bernsteinNumber_le_kolmogorovNumber`): `bₙ(T) ≤ dₙ(T)` for
  every bounded operator `T` between real normed spaces (Pinkus 1985, Chapter II,
  Proposition 1.6, p. 13).

*Proof route.* If `T` has gain at least `γ` on an `(n+1)`-dimensional `M`, then `T(B_X)` contains
`γ` times the unit ball of the `(n+1)`-dimensional space `T M`, and §1.1 applied to `T M` gives
`dₙ(T) ≥ γ`.

*Needs:* §1.1; Tau Ceti `ContinuousLinearMap.kolmogorovNumber_eq_iInf_sSup_infNndist`,
`ContinuousLinearMap.bernsteinNumber`.

### 1.3 Widths on an (n+1)-dimensional source

- **Kolmogorov equals Bernstein in dimension n + 1**
  (`kolmogorovNumber_eq_bernsteinNumber_of_finrank`): if `finrank X = n + 1` then
  `dₙ(T) = bₙ(T)` (Pinkus 1985, Chapter II, Theorem 2.1, p. 16, stated there for a convex body of
  an `(n+1)`-dimensional subspace; here for its image under `T`).
- In this case `bₙ(T)` is the least gain `inf_{x ≠ 0} ‖T x‖ / ‖x‖`, since `X` is its only
  `(n+1)`-dimensional subspace.

*Proof route.* `≥` is 1.2. For `≤`, if `T` is not injective both sides vanish because `T X` has
dimension `≤ n`. Otherwise let `γ` be the least gain, attained at a unit vector `x₀` by compactness
of the unit sphere of `X`. By Hahn–Banach choose `g ∈ X*` with `‖g‖ = 1` and `g x₀ = 1`, and put
`V = T (ker g)`, of dimension `n`. Every `x` is `g(x) x₀ + y` with `y ∈ ker g`, so the distance from
`T x` to `V` is at most `|g x| ‖T x₀‖ ≤ γ` for `‖x‖ ≤ 1`. (A norming functional of `T x₀` on the
target does not work: for `id : ℓ₂² → ℓ∞²` and `n = 1`, `γ = 1/√2`, the functional `(1, 0)` norms
`T x₀ = (1, 1)/√2`, and its kernel leaves distance `1`.)

*Needs:* §1.2; Mathlib Hahn–Banach `exists_dual_vector`.

### 1.4 Carl's inequality

- **Carl's inequality** (`entropyNumber_le_of_kolmogorovNumber_le`): for every `r > 0` there is
  `C` such that for all real Banach spaces `E`, `F`, every `T : E →L[ℝ] F`, every `n` and every
  `B`, if `m^r d_{m-1}(T) ≤ B` for `1 ≤ m ≤ n` then `k^r e_k(T) ≤ C B` for `1 ≤ k ≤ n`
  (Dũng–Temlyakov–Ullrich 2018, Theorem 6.1.5, p. 97, due to Carl 1981).

*Proof route.* DTU states the theorem without proof; the route is Carl's argument. Let
`d_{m-1}(T) ≤ B m^(-r)` for `m ≤ n`. For each `j` with `2^j ≤ n` choose a subspace `V_j` of
dimension `< 2^j` with `‖π_{V_j} T‖ ≤ 2 B 2^(-jr)`, and put `W_j = V₀ + … + V_j`, of dimension
`< 2^(j+1)`. Best approximations from finite-dimensional subspaces exist, so `T x` with
`‖x‖ ≤ 1` is `u₀ + (u₁ − u₀) + … + (u_J − u_{J−1}) + (T x − u_J)` with `u_j ∈ W_j` a best
approximation from `W_j`; the increment `u_j − u_{j−1}` lies in the ball of radius
`R_j = 4 B 2^(-(j−1)r)` of `W_j`, and the last term has norm `≤ 2 B 2^(-Jr)`. Cover the level-`j`
ball at radius `ε_j = B 2^(-Jr) 2^(-(J−j))` by at most `(1 + 2 R_j / ε_j)^(2^(j+1))` points (Tau
Ceti `TauCeti.coveringNumber_le_of_subset_closedBall`). The total bit count
`∑_{j ≤ J} 2^(j+1) log₂(1 + 2 R_j / ε_j)` is at most `c(r) 2^J`, since
`log₂(R_j/ε_j) ≲ (r + 1)(J − j)`; choose `2^J ≈ k / c(r)` so that it is at most `k`. The radii sum
to `≲ B 2^(-Jr) ≲_r B k^(-r)`, which is `e_k(T) ≤ C B k^(-r)`. For `k < c(r)` the bound follows
from `e_k(T) ≤ ‖T‖ = d₀(T) ≤ B`.

*Needs:* Tau Ceti `ContinuousLinearMap.kolmogorovNumber_eq_iInf_sSup_infNndist`,
`ContinuousLinearMap.entropyNumber`, `TauCeti.coveringNumber_le_of_subset_closedBall`.

### Checks

- Tikhomirov at `n = 0`: a one-dimensional subspace has `d₀ = 1`, the norm of the inclusion.
- For `id : ℓ₁³ → ℓ₂³`, `d₁ = √(2/3) = 0.8164965809…` (Pinkus 1985, Chapter II, Example 1,
  p. 22).
- For the same map, `b₁ = 1/√2 = 0.7071067811…`, attained on `span {e₁, e₂}`; it is at most
  `d₁ = 0.8164965809…`, as 1.2 requires.
- For the same map, `b₁ ≤ c₁ = 1/√2` (Pinkus's Example 1 and
  `ContinuousLinearMap.bernsteinNumber_le_gelfandNumber`), with equality.
- Negative control for 1.3: on a two-dimensional source and `n = 0`, `d₀ = ‖T‖`, which is the
  largest gain, not the least; the dimension must be exactly `n + 1`.
- Carl at the identity of `ℓ₂ᴹ` with `n = M`: `d_{m-1} = 1` for `m ≤ M`, so `B = M^r`, and the
  conclusion at `k = M − 1` is `e_{M-1} ≤ C (M/(M−1))^r`; with `e_{M-1} ≥ 1/2`
  (`ContinuousLinearMap.one_half_le_entropyNumber_id`)
  this forces `C ≥ 1/2 · ((M−1)/M)^r` for every `M`, hence `C ≥ 1/2`.
- Negative control for 1.4: the restriction `k ≤ n` is needed. For the identity of `ℓ₂ᴹ` and
  `n = 1` the hypothesis holds with `B = 1`, but `k^r e_k ≤ C` fails for `k = M − 1` and large `M`,
  since `e_{M-1} ≥ 1/2`.

## Layer 2: finite-dimensional maps

### 2.0 Matrices between finite sequence spaces

- `matrixCLM p q A`: for `A : Matrix (Fin N) (Fin M) ℝ`, the continuous version of Mathlib's
  `Matrix.toLpLin p q A` from `PiLp p (fun _ : Fin M => ℝ)` to `PiLp q (fun _ : Fin N => ℝ)`.

### 2.1 Diagonal maps into a smaller exponent

For `1 ≤ p < q ≤ ∞`, `1/r = 1/p − 1/q`, `σ : Fin m → ℝ` with `|σ|` nonincreasing and `n < m`:

- **Kolmogorov numbers** (`kolmogorovNumber_diagOp`): `dₙ(diagOp p q σ) = (∑_{k ≥ n} |σ_k|^r)^(1/r)`
  (Pinkus 1985, Chapter VI, Theorem 2.2, p. 203).
- Target in prose: the Gelfand numbers `cₙ(diagOp p q σ)` are the same tail norm (same
  theorem). It is the headline transported by 2.4: the transpose of a diagonal matrix is itself,
  and `diagOp q' p' σ` has the same `r`, since `1/q' − 1/p' = 1/p − 1/q`.
- **Approximation numbers from ℓ∞** (`singularValue_diagOp_top`): for `p < ∞`,
  `aₙ(diagOp p ∞ σ) = (∑_{k ≥ n} |σ_k|^p)^(1/p)` (same theorem with source exponent `∞`).

*Proof route.* Upper bounds: truncation `diag(σ₀, …, σ_{n-1}, 0, …)` has rank `n` and error
`‖diag(0, …, σ_n, …)‖`, which is the tail norm by Hölder's inequality with `1/p = 1/r + 1/q`; this
bounds `aₙ`, hence `dₙ` and `cₙ` (`ContinuousLinearMap.kolmogorovNumber_le_singularValue`,
`ContinuousLinearMap.gelfandNumber_le_singularValue`). Lower bounds (Pinkus): by the duality 2.4 and
Pinkus's Lemma 2.3, every `n`-codimensional subspace contains a sign-like vector with at most `n`
coordinates off `±1` (the flat vector of SNumbers SN-C20: a subspace of dimension `d` contains a
vector with all coordinates in `[−1, 1]` and at least `d` of them equal to `±1`), and Lemma 2.4
turns it into the lower bound for `dⁿ`; the bound for `dₙ` is the dual statement through 2.4. The
approximation numbers for `q < ∞` are SNumbers SN-E05; the case `q = ∞` is the same argument.

*Needs:* §2.4; SNumbers SN-C20 (the flat vector), SN-E05; Tau Ceti
`ContinuousLinearMap.kolmogorovNumber_le_singularValue`,
`ContinuousLinearMap.gelfandNumber_le_singularValue`; Mathlib Hölder's inequality
`Real.inner_le_Lp_mul_Lq`.

### 2.2 Diagonal maps from ℓ₁ to ℓ₂

- **Kolmogorov numbers** (`kolmogorovNumber_diagOp_one_two`): for `σ_0 ≥ … ≥ σ_{M-1} > 0` and
  `n < M`, `dₙ(diagOp 2 1 σ) = max_{n < r ≤ M} ((r − n) / ∑_{k < r} σ_k^(-2))^(1/2)`
  (Pinkus 1985, Chapter VI, Theorem 2.7, p. 207).
- Target in prose: the approximation numbers `aₙ(diagOp 2 1 σ)` equal the same maximum (Pinkus,
  same theorem); this is the headline combined with the `ℓ₁` lifting identity of 2.3.
- Target in prose: for `σ = 1`, `dₙ = aₙ = ((M − n)/M)^(1/2)` (Pinkus 1985, Chapter VI,
  Corollary 2.11, p. 211); the maximum is attained at `r = M`.

*Proof route.* Pinkus's Lemma 2.8 (Horn's lemma on diagonals of projections): numbers `0 ≤ λ_k ≤ 1`
with sum `n` are the diagonal of a rank-`n` orthogonal projection. This is the Schur–Horn theorem of
Tau Ceti, `LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff`, applied to a
rank-`n` projection, whose spectrum is `n` ones and `M − n` zeros: such `λ` is majorized by it,
since its `j` largest entries sum to at most `min(j, n)`; conjugating by the change of orthonormal
basis gives the projection with diagonal `λ` in the standard basis. For a subspace `V` of dimension
`n` with projection `P`, the distance of `σ_k e_k` to `V` is `σ_k (1 − P_kk)^(1/2)`, and `dₙ` is the
minimum of `max_k σ_k (1 − λ_k)^(1/2)` over admissible diagonals `λ`, a convex problem whose optimum
is the stated maximum.

*Needs:* §2.3 (for the approximation numbers); Tau Ceti
`ContinuousLinearMap.kolmogorovNumber_eq_iInf_sSup_infNndist`,
`LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff`; Mathlib
`Matrix.PosSemidef`, orthogonal projections.

### 2.3 Linear widths from ℓ₁ᴹ

- Target in prose: `aₙ(matrixCLM 1 q A) = dₙ(matrixCLM 1 q A)` for every real matrix `A` and
  every `q` (Pinkus 1985, Chapter VI, Proposition 1.1 (e), p. 198, for square matrices). It is
  Tau Ceti's lifting identity `ContinuousLinearMap.singularValue_lpOne_eq_kolmogorovNumber`
  (`aₙ(S) = dₙ(S)` for every `S` out of `lp (fun _ : ι ↦ 𝕜) 1`), transported to `PiLp 1`.

*Proof route.* Put `S = matrixCLM 1 q A ∘L J` with Mathlib's isometric isomorphism
`J = lpPiLpₗᵢ : lp (fun _ : Fin M => ℝ) 1 ≃ₗᵢ PiLp 1 (fun _ : Fin M => ℝ)`. The lifting identity
gives `aₙ(S) = dₙ(S)`. Composition with `J` and with `J⁻¹` changes neither side:
`ContinuousLinearMap.singularValue_comp_linearIsometryEquiv` for `aₙ`, and the ideal inequality
`ContinuousLinearMap.kolmogorovNumber_comp_comp_le` applied with `J` and with `J⁻¹`, both of norm
`≤ 1`, for `dₙ`.

*Needs:* Tau Ceti `ContinuousLinearMap.singularValue_lpOne_eq_kolmogorovNumber`,
`ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`,
`ContinuousLinearMap.kolmogorovNumber_comp_comp_le`; Mathlib `lpPiLpₗᵢ`.

### 2.4 Transpose duality

- **Duality** (`kolmogorovNumber_matrixCLM_eq_gelfandNumber_transpose`): for conjugate pairs
  `1/p + 1/p' = 1`, `1/q + 1/q' = 1`, `dₙ(matrixCLM p q A) = cₙ(matrixCLM q' p' Aᵀ)` (Pinkus 1985,
  Chapter VI, Proposition 1.1 (c), p. 198; Foucart–Rauhut 2013, Theorem 10.14, p. 323).

*Proof route.* SNumbers SN-C13 gives `dₙ(T') = cₙ(T)` for the dual operator `T'`. Take
`T = matrixCLM q' p' Aᵀ`. The dual of `ℓ_rᴷ` is `ℓ_{r'}ᴷ` isometrically, by the finite-dimensional
Hölder duality, which no supplier states and which is proved inside this route from
`Real.inner_le_Lp_mul_Lq` and its equality case; under these identifications `T'` is
`matrixCLM p q A`. Kolmogorov numbers are invariant under composition with isometric isomorphisms,
by the ideal inequality `ContinuousLinearMap.kolmogorovNumber_comp_comp_le`. Foucart–Rauhut give a
direct proof for `A = 1` through the best-approximation characterization (their Lemma 10.15,
p. 323).

*Needs:* SNumbers SN-C13; Tau Ceti `ContinuousLinearMap.kolmogorovNumber_comp_comp_le`; Mathlib
`ENNReal.HolderConjugate`, `Real.inner_le_Lp_mul_Lq`.

### 2.5 Pinkus's lower bound from ℓ₁ to ℓ∞

- **Lower bound** (`le_kolmogorovNumber_id_one_top`): for `n < M`,
  `dₙ(id : ℓ₁ᴹ → ℓ∞ᴹ) ≥ 1 / (1 + ((M − 1) n / (M − n))^(1/2))` (Pinkus 1985, Chapter VI,
  Theorem 2.13, p. 212, stated there over `ℂ`; the real width is at least the complex one).

*Proof route.* Pinkus's proof (p. 213). By 2.4 with `A = 1`, `p = 1`, `q = ∞` (so `q' = 1`,
`p' = ∞`), `dₙ(id : ℓ₁ᴹ → ℓ∞ᴹ) = cₙ(id : ℓ₁ᴹ → ℓ∞ᴹ)`, the minimum over
`n`-dimensional `X_n` of `max_{x ⊥ X_n} ‖x‖∞ / ‖x‖₁`. Separating the largest coordinate and
applying Cauchy–Schwarz to the other `M − 1` gives
`‖x‖₁ ≤ ‖x‖∞ + (‖x‖₂² − ‖x‖∞²)^(1/2) (M − 1)^(1/2)`, so the ratio is at least
`1 / (1 + ((‖x‖₂/‖x‖∞)² − 1)^(1/2) (M − 1)^(1/2))`. The same min-max with `‖x‖₂` in place of
`‖x‖₁` is `cₙ(id : ℓ₂ᴹ → ℓ∞ᴹ) = dₙ(id : ℓ₁ᴹ → ℓ₂ᴹ) = ((M − n)/M)^(1/2)` by 2.4 and the identity
case of 2.2, and substituting gives the bound.

*Needs:* §§2.2, 2.4.

### 2.6 Kolmogorov numbers into ℓ∞ᴺ

- **Kashin–Garnaev–Gluskin order** (`kolmogorovNumber_id_top_asymp`): for `2 ≤ p < ∞` there are
  `c, C > 0` with, for `1 ≤ m < N`,
  `c min(1, log(e N / m)/m)^(1/p) ≤ d_m(id : ℓ_pᴺ → ℓ∞ᴺ) ≤ C min(1, log(e N / m)/m)^(1/p)`
  (Foucart–Rauhut 2013, Theorem 10.16, p. 324).

*Proof route.* By 2.4 with `A = 1`, `d_m(id : ℓ_pᴺ → ℓ∞ᴺ) = c_m(id : ℓ₁ᴺ → ℓ_{p'}ᴺ)` with
`1 ≤ p' ≤ 2`. CompressedSensingRecovery §6.1 identifies the latter, in prose through SNumbers SN-A08
(Tau Ceti's `ContinuousLinearMap.gelfandNumber`), with its Gelfand width of the `ℓ₁ᴺ`-ball in
`ℓ_{p'}ᴺ`, and its §6.5 (lower bound, every `p' ≥ 1`) and §6.6 (upper bound, `p' ≤ 2`) give the two
sides with exponent `1 − 1/p' = 1/p`.

*Needs:* §2.4; CompressedSensingRecovery §§6.1, 6.5, 6.6; Tau Ceti
`ContinuousLinearMap.gelfandNumber`.

### Checks

- `matrixCLM`: the identity matrix from `ℓ_pᴺ` to `ℓ_pᴺ` has norm `1`.
- `matrixCLM`: from `ℓ₁²` to `ℓ₂²`, `A = [[1, 1], [0, 0]]` has norm `1`, the largest column `ℓ₂`
  norm; the largest row norm `√2` is the wrong convention (negative control).
- `matrixCLM`: `diagOp p q σ = matrixCLM q p (Matrix.diagonal σ)`; the exponents swap, and
  `matrixCLM p q (Matrix.diagonal σ)` is a different map when `p ≠ q` (negative control).
- 2.1 at `σ = (3, 2, 1)`, `p = 1`, `q = 2` (`r = 2`), `n = 1`: `d₁ = c₁ = √5 = 2.2360679…`; a
  direct minimization of `max ‖D x‖₁` over the hyperplanes of the source, and of the largest
  distance to a line over the lines of the target, gives `2.2360680` for both.
- 2.2 at `σ = 1`: the maximum reproduces `((M − n)/M)^(1/2)` for `M ≤ 5` and all `n < M`, for
  example `√(2/3) = 0.8164965809…` at `M = 3`, `n = 1`.
- 2.2 at `σ = (1, 0.3)`, `n = 1`: `0.3/√1.09 = 0.2873478855…`, which a direct minimization over
  lines confirms.
- 2.2 at `σ = (3, 2, 1)`, `n = 1`: the maximum is `6/√13 = 1.6641005886…` (at `r = 2`), attained by
  the line through `(3, 2, 0)/√13`.
- Negative control for 2.2: with `σ = (1, 0)` the operator has rank `1` and `d₁ = 0`, but Lean's
  `0⁻¹ = 0` makes the formula give `1`; the hypothesis `0 < σ_k` is needed.
- 2.5 at `n = 1` and at `n = M − 1` gives `1/2` and `1/M`, the known values of `d₁` and `d_{M-1}`
  (Pinkus 1985, p. 212); at `M = 10`, `n = 3` it gives `0.3373863542…`, above the older bound
  `max(1/(n+1), (M − n)^(1/2)/M) = 0.2645751311…`.
- 2.6 at `N = 2m`, `p = 2`: the order `min(1, log(2e)/m)^(1/2)` is `1` at `m = 1`,
  `0.4114786969…` at `m = 10` and `0.0411478696…` at `m = 1000`.
- Negative control for 2.6: the approximation numbers are not of this order. By 2.3, 2.4 and the
  identity case of 2.2 (Pinkus 1985, Chapter VI, Proposition 1.1 (b), (e), p. 198),
  `aₘ(id : ℓ₂^{2m} → ℓ∞^{2m}) = aₘ(id : ℓ₁^{2m} → ℓ₂^{2m}) = 1/√2 = 0.7071067811…` for every
  `m`, while `dₘ → 0`.

## Layer 3: isotropic Sobolev classes on the torus

### 3.0 Fourier multipliers

- `torusMultiplier w`: for `w : lp (fun _ : Fin d → ℤ => ℂ) ∞`, the conjugate of the diagonal
  operator `lp.diagonalCLM w` on `ℓ²(ℤᵈ)` by the Hilbert basis `UnitAddTorus.mFourierBasis` of
  `L²(𝕋ᵈ)`.
- `boundedSymbol w hw`: a real symbol with `|w k| ≤ 1` as an element of `ℓ^∞`.
- `sobolevWeight d s k = (1 + ∑_j k_j²)^(-s/2)` for `s : ℝ≥0`, with
  `abs_sobolevWeight_le_one` proved in the file.
- `sobolevMultiplier d s`: the multiplier with symbol `sobolevWeight d s`, the embedding
  `Hˢ(𝕋ᵈ) → L²(𝕋ᵈ)` (Conventions).

- Target in prose (the rearrangement): `aₙ(torusMultiplier w) ≤ t` if and only if at most `n`
  frequencies have `|w k| > t`; and if `e : ℕ ≃ (Fin d → ℤ)` makes `|w (e i)|` nonincreasing in
  `i`, then `aₙ(torusMultiplier w) = |w (e n)|`. For `d ≥ 1`, `sobolevWeight d s` and
  `mixedWeight d s` have such an `e`: the symbol is positive, and for `s > 0` each set
  `{k : w k > t}` with `t > 0` is finite (for `s = 0` the symbol is `1` and every `e` works). For
  `d = 0` the frequency set `Fin 0 → ℤ` has one point and there is no such `e`; the counting form
  still holds. Pinkus 1985, Chapter IV, Theorem 4.1
  (p. 96), is the univariate model, for periodic convolutions with Fourier coefficients already
  in decreasing order. Every headline of Layers 3 and 4 is a lattice-point count through it,
  cited below as the rearrangement of 3.0.

*Proof route.* Composing with `UnitAddTorus.mFourierBasis.repr` leaves the approximation numbers
unchanged (`ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`), so they are those of
`lp.diagonalCLM w` on `ℓ²(ℤᵈ)`. The counting form is the pair of index-set bounds on an arbitrary
index type: `lp.singularValue_diagonalCLM_le` (at most `n` coefficients above `t` give `aₙ ≤ t`) and
`lp.le_singularValue_diagonalCLM` (`n + 1` coefficients of size at least `c` give `aₙ ≥ c`,
applied with `c` the least of `n + 1` coefficients above `t`). For the exact
form, `x ↦ x ∘ e` is a linear isometric equivalence from `ℓ²(ℤᵈ)` to `ℓ²(ℕ)` (unconditional sums
are invariant under bijections) carrying `lp.diagonalCLM w` to `lp.diagonalCLM (w ∘ e)`, and
`lp.singularValue_diagonalCLM` evaluates its approximation numbers for nonincreasing `|w ∘ e|`.

*Needs:* Tau Ceti `lp.singularValue_diagonalCLM`, `lp.singularValue_diagonalCLM_le`,
`lp.le_singularValue_diagonalCLM`, `ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`;
Mathlib `Equiv.tsum_eq`.

### 3.1 The circle

- **Exact values on the circle** (`singularValue_sobolevMultiplier_one`): for `d = 1`,
  `aₙ = (1 + ⌈n/2⌉²)^(-s/2)`, written `(n + 1) / 2` in `ℕ` (adapted from Pinkus 1985, Chapter IV,
  Corollary 4.3, p. 97, where the seminorm `‖f⁽ʳ⁾‖₂` gives `d_{2n-1} = d_{2n} = n^(-r)`).

*Proof route.* The values `1 + k²`, `k ∈ ℤ`, in increasing order are `1, 2, 2, 5, 5, …`, the
value `1 + j²` occupying the indices `2j − 1` and `2j`.

*Needs:* 3.0 rearrangement.

### 3.2 Two-sided bounds

- **Upper bound** (`singularValue_sobolevMultiplier_le`): for `d ≥ 1` and `n ≥ 1`,
  `aₙ ≤ 3ˢ n^(-s/d)`.
- **Lower bound** (`le_singularValue_sobolevMultiplier`): for `d ≥ 1` and all `n`,
  `aₙ ≥ (1 + d)^(-s/2) (n + 1)^(-s/d)`.

Both are adaptations without a printed source in this form; the order `n^(-s/d)` is classical.

*Proof route.* Upper: `aₙ ≤ t` with `t = 3ˢ n^(-s/d)` needs at most `n` lattice points with
`|k|² < n^(2/d)/9 − 1`. If `n^(1/d) < 3` that ball holds at most the origin. Otherwise it lies in
the cube `|k_j| < n^(1/d)/3`, with at most `(2 n^(1/d)/3 + 1)^d ≤ n` points. Lower: with
`L = ⌈((n+1)^(1/d) − 1)/2⌉ ≤ (n+1)^(1/d)`, the cube `|k_j| ≤ L` has at least `n + 1` points, on
each of which the symbol is at least `(1 + d L²)^(-s/2) ≥ (1 + d)^(-s/2) (n+1)^(-s/d)`.

*Needs:* 3.0 rearrangement; Mathlib `Fintype.card_piFinset`, `Int.card_Icc`.

### 3.3 The sharp constant

- **Sharp asymptotics** (`tendsto_singularValue_sobolevMultiplier`): for `d ≥ 1`,
  `n^(s/d) aₙ → ω_d^(s/d)` with `ω_d = π^(d/2) / Γ(d/2 + 1)`.

Adaptation (Weyl's law for the torus); no printed locator in the sources read.

*Proof route.* `aₙ ≤ t` if and only if `#{k : |k|² < t^(-2/s) − 1} ≤ n`. Mathlib's
`ZLattice.covolume.tendsto_card_le_div'` with `F = ‖·‖^d` on `EuclideanSpace ℝ (Fin d)` and the
lattice `ℤᵈ` of covolume `1` gives `#{k : |k| ≤ R} ∼ ω_d R^d`; its hypotheses hold because the
space is nontrivial for `d ≥ 1` and the frontier of the unit ball, the unit sphere, is null.
`EuclideanSpace.volume_ball` evaluates `ω_d`. Inverting the counting function gives the limit; the
case `s = 0` is trivial.

*Needs:* 3.0 rearrangement; Mathlib `ZLattice.covolume.tendsto_card_le_div'`,
`EuclideanSpace.volume_ball`.

### 3.4 Entropy numbers

- **Order of the entropy numbers** (`entropyNumber_sobolevMultiplier`): for `d ≥ 1` and `s ≥ 0`
  there are `c, C > 0` with `c n^(-s/d) ≤ eₙ ≤ C n^(-s/d)` for `n ≥ 1`.

Adaptation; the univariate case is (6.2.1) of Dũng–Temlyakov–Ullrich 2018 (p. 99).

*Proof route.* Lower: `ContinuousLinearMap.singularValue_le_two_mul_entropyNumber` gives `aₙ ≤ 2 eₙ`
between inner product spaces, and 3.2 bounds `aₙ` below. Upper: Carl's inequality 1.4 after
restriction of scalars to `ℝ`. A complex subspace of dimension `n` is a real one of dimension `2n`,
so the real Kolmogorov number of index `2n` is at most the complex one of index `n`, which is `aₙ`
(`TauCeti.SNumbers.IsSNumberSequence.eq_singularValue` with
`TauCeti.SNumbers.isSNumberSequence_kolmogorov`) and is bounded by 3.2. Entropy numbers do not
depend on the scalar field. For `s = 0` the operator is the identity of `L²` and `1/2 ≤ eₙ ≤ 1`
(`ContinuousLinearMap.one_half_le_entropyNumber_id` and
`ContinuousLinearMap.entropyNumber_le_nnnorm`).

*Needs:* §§1.4, 3.2; Tau Ceti `ContinuousLinearMap.singularValue_le_two_mul_entropyNumber`,
`TauCeti.SNumbers.IsSNumberSequence.eq_singularValue`,
`TauCeti.SNumbers.isSNumberSequence_kolmogorov`, `ContinuousLinearMap.one_half_le_entropyNumber_id`,
`ContinuousLinearMap.entropyNumber_le_nnnorm`.

### Checks

- `torusMultiplier`: the symbol `1` gives the identity of `L²`, with `aₙ = 1` for every `n`.
- `torusMultiplier`: the indicator of a finite set `S` of frequencies gives the orthogonal
  projection onto `span {e_k : k ∈ S}`, with `aₙ = 1` for `n < #S` and `0` after.
- `torusMultiplier`: `aₙ` is the `n`-th value of the rearrangement, not `|w|` at the `n`-th
  frequency in any fixed enumeration of `ℤᵈ` (negative control): on the circle with symbol
  `(1 + k²)^(-1/2)`, `a₁ = a₂ = 2^(-1/2)` although `k = 1` and `k = −1` are distinct frequencies.
- `boundedSymbol`: its `ℓ^∞` norm is `sup |w|`, which is `1` for `sobolevWeight` (at `k = 0`).
- `boundedSymbol`: real symbols give self-adjoint multipliers.
- `boundedSymbol`: the constant symbol `2` is excluded by `|w k| ≤ 1` (negative control for an
  unbounded or large symbol).
- `sobolevWeight`: `sobolevWeight d 0 = 1` and `sobolevWeight 1 s 1 = 2^(-s/2)`.
- `sobolevWeight`: `sobolevWeight 2 2 (1, 1) = 1/3`.
- `sobolevWeight` is `(1 + |k|²)^(-s/2)`, not `(1 + |k|²)^(-s)`: the latter squares the norm
  weight and gives `a₁ = 2^(-s)` on the circle instead of `2^(-s/2)` (negative control).
- `sobolevWeight` and Tau Ceti's circle weight: `TauCeti.CircleSobolev` normalizes by
  `(1 + |k|)^(2s)`, whose inclusion into `H⁰` has `a₁ = 2^(-s)` and `a₃ = 3^(-s)`, against
  `2^(-s/2)` and `5^(-s/2)` here; the ratio stays between `1` and `2^(s/2)` (Conventions).
- `sobolevMultiplier`: on the circle with `s = 1`, the first four values `a₀, a₁, a₂, a₃` are
  `1`, `0.7071067811…`, `0.7071067811…` and `0.4472135954…` (3.1).
- `sobolevMultiplier`: with `s = 0` it is the identity and `aₙ = 1`, consistent with 3.2 and 3.3.
- `sobolevMultiplier`: 3.1 with `n / 2` in place of `(n + 1) / 2` gives `a₁ = 1`, wrong
  (negative control).
- 3.2 with `n ≥ 1` holds for `d ≤ 4` and every `n` whose ball is fully enumerated (up to
  `n = 1927296` at `d = 4`): the ratio of the `(n+1)`-th value of `1 + |k|²` to `n^(2/d)/9` has
  infimum `2.25` for `d = 1` (it is `9/4 + 9/n²` at even `n`, never equal to `2.25`) and minimum
  `2.7` (`d = 2`), `3.393…` (`d = 3`), `4.033…` (`d = 4`), and of
  `(1 + d)(n + 1)^(2/d)` to it `4`, `3`, `3.174…`, `3.535…`, attained at `n = 1` for the latter.
- Negative control for 3.2, for `s > 0`: at `n = 0` the right side is `3ˢ · 0^(-s/d) = 0` in
  Lean while `a₀ = 1`; the hypothesis `1 ≤ n` is needed. (At `s = 0` the right side is
  `3⁰ · 0⁰ = 1` and the bound `a₀ ≤ 1` holds.)
- 3.3: the ratio `n / (value)^(d/2)` at the largest enumerated `n` is `1.99999999…` (`d = 1`),
  `3.14154…` (`d = 2`), `4.1872…` (`d = 3`) and `4.927…` (`d = 4`), against
  `ω_d = 2, π, 4π/3, π²/2`.

## Layer 4: hyperbolic crosses and mixed smoothness

### 4.0 Definitions

- `hyperbolicCross d N`: the finite set `{k ∈ ℤᵈ : ∏_j max(1, |k_j|) ≤ N}` of
  Dũng–Temlyakov–Ullrich 2018, (2.3.1) (p. 21), computed inside the box `|k_j| ≤ N`.
- `mixedWeight d s k = ∏_j (1 + k_j²)^(-s/2)`, with `abs_mixedWeight_le_one` proved in the file.
- `mixedMultiplier d s`: the multiplier with symbol `mixedWeight d s`, the embedding of
  `Hˢ_mix(𝕋ᵈ)` with the norm (10.2.1) into `L²(𝕋ᵈ)`.

### 4.1 Counting the hyperbolic cross

- **Decomposition** (`card_hyperbolicCross`): `#Γ_d(N) = ∑_{j ≤ d} C(d, j) 2ʲ D_j(N)`, where
  `D_j(N)` is the number of `j`-tuples of positive integers with product `≤ N`.
- Target in prose: `#Γ_d(N) ≤ 3ᵈ N (1 + log N)^(d−1)` for `d, N ≥ 1` (the upper half of
  Dũng–Temlyakov–Ullrich 2018, (2.3.2), p. 22, with an explicit constant); it is the decomposition
  combined with the sieve bound below.
- **Asymptotic constant** (`tendsto_card_hyperbolicCross`): for `d ≥ 1`,
  `#Γ_d(N) / (N (log N)^(d−1)) → 2ᵈ / (d − 1)!` (sharpens (2.3.2); adaptation).

*Proof route.* Decomposition: choose the set of `j` nonzero coordinates and their signs; the
absolute values are a positive `j`-tuple with product `≤ N`. `D_j(N) = ∑_{n ≤ N} τ_j(n)` with
`τ_j` the `j`-fold divisor function. Upper bound: SieveMethodsAndPrimePatterns §1.1 gives
`D_j(N) ≤ N (1 + log N)^(j−1)` for `j ≥ 1`, and `D₀ = 1 ≤ N`; then `∑_j C(d, j) 2ʲ = 3ᵈ`.
Asymptotics: ArithmeticDirichletSeriesPartII §5.1 gives
`D_d(N) / (N (log N)^(d−1)) → 1/(d − 1)!`, and the terms `j < d` are `O(N (1 + log N)^(d−2))` by the
same sieve bound.

*Needs:* SieveMethodsAndPrimePatterns §1.1; ArithmeticDirichletSeriesPartII §5.1.

### 4.2 Mixed smoothness

For `d ≥ 1` and `s ≥ 0`:

- **Asymptotic constant** (`tendsto_singularValue_mixedMultiplier`):
  `m^s (log m)^(-(d−1)s) aₘ → (2ᵈ / (d − 1)!)ˢ` (Dũng–Temlyakov–Ullrich 2018, (10.2.2), p. 174,
  after Kühn–Sickel–Ullrich; DTU states it without proof, and the route below is this roadmap's).
- Target in prose: the Kolmogorov, Gelfand and linear widths of the unit ball of `Hˢ_mix(𝕋ᵈ)` in
  `L²` are the same numbers (Conventions; `TauCeti.SNumbers.IsSNumberSequence.eq_singularValue`),
  as are the minimal errors of
  QuasiMonteCarloSparseGridsAndTractability §4.1 for this embedding.

*Proof route.* By the rearrangement of 3.0, `aₘ ≤ t` if and only if
`#{k : ∏ (1 + k_j²) < t^(-2/s)} ≤ m`. Since `max(1, |k|)² ≤ 1 + k² ≤ 2 max(1, |k|)²`, this set lies
between `Γ_d(2^(-d/2) T)` and `Γ_d(T)` for `T = t^(-1/s)`, which gives the order. For the
constant, fix `A`: the tuples with some nonzero `|k_j| ≤ A` number `O_A(T (log T)^(d−2))` by the
sieve bound of 4.1, and on the others `∏ (1 + k_j²)^(1/2)` is between `∏ max(1, |k_j|)` and
`(1 + A^(-2))^(d/2)` times it. So the count is `(2ᵈ/(d−1)!) T (log T)^(d−1) (1 + o(1))` as
`T → ∞` and then `A → ∞`, and inverting `T ↦ T (log T)^(d−1)` gives the limit, since
`log T ∼ log m`. For `s = 0` both sides are `1`.

*Needs:* 3.0 rearrangement; 4.1; SieveMethodsAndPrimePatterns §1.1.

### Checks

- `hyperbolicCross`: `Γ₂(1)` has `9` points (all `k ∈ {−1, 0, 1}²`); the variant
  `∏ (1 + |k_j|) ≤ N` of Dũng–Temlyakov–Ullrich's `Γ̃(N, d)` (p. 175) has `1` (negative control).
- `hyperbolicCross`: `Γ_d(0)` is empty, `#Γ₁(N) = 2N + 1` for `N ≥ 1`, and `#Γ₂(N)` for
  `N = 1, …, 6` is `9, 21, 33, 49, 61, 81`.
- `hyperbolicCross`: the decomposition 4.1 agrees with brute force for `d ≤ 3` and `N ≤ 12`.
- 4.1 upper bound: for `d ≤ 4` and `N ≤ 200000` the ratio to `3ᵈ N (1 + log N)^(d−1)` is at most
  `1`, with equality at `N = 1` where `#Γ_d(1) = 3ᵈ`.
- 4.1 asymptotics: the ratio for `d = 2` is `4.67`, `4.50`, `4.40`, `4.38` at `N = 10³`, `10⁴`,
  `10⁵`, `2·10⁵`, decreasing to `4` at the rate `1/log N`.
- `mixedWeight`: for `d = 1` it equals `sobolevWeight 1 s`, so 4.2 at `d = 1` reduces to 3.1
  (limit constant `2ˢ`).
- `mixedWeight`: the first sorted values of `∏ (1 + k_j²)` for `d = 2` are `1`, then `2` four
  times, then `4` four times.
- `mixedWeight`: `mixedWeight 2 s (1, 1) = 2^(-s)`, while `sobolevWeight 2 s (1, 1) = 3^(-s/2)`
  (negative control for confusing the two symbols).
- `mixedMultiplier`: with `s = 0` it is the identity of `L²`, `aₘ = 1` for every `m`, and the
  limit of 4.2 reads `1 → 1`.
- `mixedMultiplier`: the limit of 4.2 is approached slowly, `3.08` at `m ≈ 2.9·10⁶` against
  `4` for `d = 2`, consistent with a `1/log m` correction.
- `mixedMultiplier`: replacing `(d − 1)!` by `d!` in the limit constant would give `2` instead of
  `4` at `d = 2` (negative control); for `d = 2` the count is `4 T log T + O(T)` (4.1), so
  `m aₘ / log m → 4` at `s = 1`, which excludes `2`.

## Downstream consumers

No roadmap consumes this one. QuasiMonteCarloSparseGridsAndTractability §4.1 turns
approximation numbers on Hilbert spaces into minimal errors, and Layers 3 and 4 supply such
numbers for the periodic Sobolev embeddings.

## Scope and ownership

This roadmap owns the evaluations and estimates of widths of concrete operators: Layers 1–4 as
listed, `matrixCLM`, the multipliers and symbols, and `hyperbolicCross`.

- SNumbers owns the definitions of the Kolmogorov, Gelfand, Bernstein, Hilbert and entropy
  numbers, their axioms, `bₙ ≤ cₙ` (SN-B11), `max(cₙ, dₙ) ≤ e(n+1) bₙ` (SN-C12), Pietsch's
  lifting identity (SN-A14), duality (SN-C13–SN-C15), the entropy comparisons (SN-D07, SN-D11,
  SN-D12), the approximation numbers of diagonal maps with equal exponents (SN-E04) and into a
  smaller target exponent from a finite one (SN-E05), and the inclusion `ℓ₁ → ℓ∞`
  (SN-E10–SN-E14). Nothing of these is restated; 2.1 adds the Kolmogorov numbers and the source
  exponent `∞`.
- The pinned Tau Ceti implements the four width definitions, the approximation numbers, the
  comparisons and the lifting identity listed under *From Tau Ceti*, the diagonal operators
  `lp.diagonalCLM` with their approximation numbers, and the circle Sobolev spaces
  `TauCeti.CircleSobolev`. The prose targets of 2.3 and 3.0 are these results transported along
  isometric isomorphisms; 2.3 is the lifting identity on `PiLp 1`.
- [CompressedSensingRecovery][CSR] Layer 6 owns the Gelfand width of a set, the `ℓ₁ᴺ`-ball and
  the two-sided Gelfand widths of `ℓ₁ᴺ`-balls in `ℓ_pᴺ`; 2.6 consumes them and owns only the dual
  statement.
- [ParametricApproximationAndModelReduction][PAMR] §1.1 owns the Kolmogorov width of a set and its
  elementary properties. This roadmap states widths of operators only.
- QuasiMonteCarloSparseGridsAndTractability owns minimal errors (§4.1), tractability
  (§§4.2–4.3), the singular values of tensor products (§4.4) and sparse-grid dimensions
  (Layer 6). The mixed multiplier is a tensor product of circle multipliers, and its
  approximation numbers are the products of 4.2, consistent with §4.4; 4.2 does not use §4.4.
- [SieveMethodsAndPrimePatterns][Sieve] §1.1, [AnalyticNumberTheoryPartI][ANT1] §3.12a and
  [ArithmeticDirichletSeriesPartII][ADS2] §5.1 own the divisor functions `τ_k` and their
  summatory bounds and asymptotics; 4.1 consumes them.
- [MathematicalStatisticsAsymptotic][MSA] §3.2 owns covering and bracketing numbers of function
  classes in `L^r(P)`, a different notion (random-design entropy) not used here.

## Exact supplier contracts

### From SNumbers

- SN-E04: the definition of `diagOp`, copied verbatim.
- SN-C13: `dₙ(T') = cₙ(T)` (2.4).
- SN-C20: in its proof, the flat vector: every subspace of dimension `d` contains a vector whose
  coordinates all have modulus at most `1`, at least `d` of them modulus `1` (`±1` over `ℝ`)
  (Pietsch 1974, Lemma 7.1), as SN-E05 uses it (2.1).
- SN-E05: approximation numbers of diagonal maps into a smaller target exponent (2.1).

The other SNumbers targets this roadmap uses are at the pinned Tau Ceti and are consumed from
there (*From Tau Ceti*).

### From [CompressedSensingRecovery][CSR]

- §6.1: the Gelfand width of a set and, in prose, its identification for the unit ball of `ℓ₁ᴺ`
  with `c_m(id : ℓ₁ᴺ → ℓ_pᴺ)` (2.6).
- §6.5: the lower bound for every `p ≥ 1`; §6.6: the upper bound for `p ≤ 2` (2.6).

### From TopologicalCombinatorics

- §4.1: the Borsuk–Ulam theorem for continuous maps from the sphere of a finite-dimensional real
  normed space `E` to a finite-dimensional real normed space `F` with `finrank F < finrank E`
  (1.1, with `F = V`).

### From SieveMethodsAndPrimePatterns

- §1.1: `∑_{n ≤ Z} τ_k(n) ≤ Z (1 + log Z)^(k−1)` for `k ≥ 1`, `Z ≥ 1` (4.1).

### From ArithmeticDirichletSeriesPartII

- §5.1, the divisor-sum limit: `∑_{n ≤ X} τ_{k+1}(n) / (X (log X)^k) → 1/k!` (4.1).

### From Tau Ceti

All at the pinned revision; the definitions are imported in `Suggested.lean`, the results are
cited by module path.

- `ContinuousLinearMap.kolmogorovNumber`, `ContinuousLinearMap.gelfandNumber`,
  `ContinuousLinearMap.bernsteinNumber`, `ContinuousLinearMap.entropyNumber`
  (`TauCeti/Analysis/Normed/Operator/SNumbers/Kolmogorov.lean`, `Gelfand.lean`, `Bernstein.lean`,
  `Entropy/Basic.lean`; SNumbers SN-A10, SN-A08, SN-A16, SN-D01): the widths of every layer.
- `ContinuousLinearMap.singularValue`
  (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean`): the approximation numbers.
- `ContinuousLinearMap.kolmogorovNumber_eq_iInf_sSup_infNndist` (`SNumbers/Kolmogorov.lean`;
  SN-A11): the unit-ball form (1.1, 1.2, 1.4, 2.2).
- `ContinuousLinearMap.kolmogorovNumber_comp_comp_le` (`SNumbers/Kolmogorov.lean`; the ideal
  property of SN-A12) and `TauCeti.SNumbers.isSNumberSequence_kolmogorov` (SN-A12) (2.3, 2.4,
  3.4).
- `ContinuousLinearMap.kolmogorovNumber_le_singularValue` (`SNumbers/Kolmogorov.lean`) and
  `ContinuousLinearMap.gelfandNumber_le_singularValue` (`SNumbers/Gelfand.lean`): SN-B01 (2.1).
- `ContinuousLinearMap.singularValue_lpOne_eq_kolmogorovNumber` (`SNumbers/Lifting.lean`; SN-A14):
  `aₙ = dₙ` out of scalar `ℓ₁` (2.2, 2.3).
- `TauCeti.SNumbers.IsSNumberSequence.eq_singularValue` (`SNumbers/Uniqueness.lean`; SN-B03):
  uniqueness on Hilbert spaces (3.4, 4.2, Conventions).
- `ContinuousLinearMap.bernsteinNumber_le_gelfandNumber` (`SNumbers/Bernstein.lean`; SN-B11):
  Checks of Layer 1.
- `ContinuousLinearMap.singularValue_le_two_mul_entropyNumber` (`SNumbers/Entropy/Hilbert.lean`;
  SN-D12): `aₙ ≤ 2 eₙ` between inner product spaces (3.4).
- `ContinuousLinearMap.one_half_le_entropyNumber_id`, `ContinuousLinearMap.entropyNumber_le_nnnorm`
  and `ContinuousLinearMap.isCompactOperator_iff_tendsto_entropyNumber`
  (`SNumbers/Entropy/Basic.lean`; SN-D09, SN-D06): 3.4, Conventions and Checks of Layer 1.
- `lp.diagonalCLM` (`TauCeti/Analysis/Normed/Lp/Diagonal/Basic.lean`): the diagonal operator on
  `ℓ²` (3.0).
- `lp.singularValue_diagonalCLM`, `lp.singularValue_diagonalCLM_le` and
  `lp.le_singularValue_diagonalCLM`
  (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Diagonal.lean`): the approximation numbers
  of `lp.diagonalCLM` for nonincreasing `|w|` on `ℕ`, and the index-set bounds on any index type
  (3.0).
- `ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`
  (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Isometry.lean`): invariance under
  isometric isomorphisms (2.3, 3.0).
- `TauCeti.coveringNumber_le_of_subset_closedBall`
  (`TauCeti/Analysis/Normed/Module/CoveringNumber.lean`): the volumetric covering bound (1.4).
- `LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff`
  (`TauCeti/Analysis/InnerProductSpace/SchurHorn.lean`): the Schur–Horn theorem in majorization
  form, a real tuple is the diagonal of a symmetric operator in some orthonormal basis exactly when
  the spectrum majorizes it (2.2, Horn's lemma).
- `TauCeti.CircleSobolev` and `TauCeti.CircleSobolev.inclusion`
  (`TauCeti/Analysis/Sobolev/Circle/Basic.lean`): named in Conventions and a Check only.

### From Mathlib

- `UnitAddTorus.mFourierBasis`, `UnitAddTorus.mFourierBasis_repr`, `Matrix.toLpLin`,
  `exists_dual_vector`, `Equiv.tsum_eq`, `lpPiLpₗᵢ`, `ENNReal.HolderConjugate`,
  `ZLattice.covolume.tendsto_card_le_div'`, `EuclideanSpace.volume_ball`,
  `Real.inner_le_Lp_mul_Lq` (2.1, 2.4), `Matrix.PosSemidef` (2.2), `Fintype.card_piFinset` and
  `Int.card_Icc` (3.2).

## Beyond this roadmap

- Kashin's orders of the widths of Sobolev balls `W_p^r` in `L^q` on an interval (Pinkus 1985,
  Chapter VII, Theorem 1.1, p. 232) and their discretization lower bound (Theorem 2.1, p. 234):
  they need Sobolev classes on `[0, 1]` as operators, which no roadmap defines in this form.
- Widths of `W_p^r` and of mixed classes in `L^q` for `p ≠ 2` or `q ≠ 2`
  (Dũng–Temlyakov–Ullrich 2018, Chapter 4); entropy numbers of mixed classes (Chapter 6, from §6.2
  on), which need Carl's inequality with logarithmic factors.
- Bernstein widths of sets and the Gelfand-width analogue of Tikhomirov's theorem for sets
  (Pinkus 1985, Chapter II, Theorem 3.4, p. 19); no roadmap defines Bernstein widths of sets.
- Schütt's orders of the entropy numbers of the identities `ℓ_pᴺ → ℓ_qᴺ`, `p < q`, in the three
  ranges of `n` (Dũng–Temlyakov–Ullrich 2018, Theorem 6.1.3, p. 96, stated without proof; Schütt,
  *Entropy numbers of diagonal operators between symmetric Banach spaces*). A complete route needs
  the volumes of `ℓ_p` balls, Maurey's lemma with the multiset count and an interpolation
  inequality for entropy numbers (DTU Theorems 6.1.10–6.1.11, p. 98).
- Explicit two-sided bounds for the mixed multiplier, `aₘ ≤ ((3√2)ᵈ/(d−1)!)ˢ (log m)^((d−1)s)/mˢ`
  for `m ≥ 27ᵈ` and a lower bound of the same order for `m > (12e²)ᵈ` (Dũng–Temlyakov–Ullrich 2018,
  Theorem 10.2.2, pp. 174–175, stated without proof; Kühn–Sickel–Ullrich, *Approximation of mixed
  order Sobolev functions on the d-torus*). The counting of 4.1 gives other constants only.
- Preasymptotic upper bounds for `d ≥ 2` and `2 ≤ m ≤ (d/2) 4ᵈ` (Dũng–Temlyakov–Ullrich 2018,
  Theorem 10.2.3, p. 175).

## References

- A. Pinkus, *n-Widths in Approximation Theory*, Ergebnisse der Mathematik 7, Springer, 1985.
- D. Dũng, V. Temlyakov, T. Ullrich, *Hyperbolic Cross Approximation*, Advanced Courses in
  Mathematics CRM Barcelona, Birkhäuser, 2018. Numbers and pages are the book's. The arXiv
  version (arXiv:1601.03978v3) numbers by chapter: Theorems 6.1.3, 6.1.5, 6.1.10–6.1.11, 10.2.2
  and 10.2.3 there are 6.3, 6.5, 6.10–6.11, 10.2 and 10.3, and (2.3.1), (2.3.2), (4.1.1),
  (6.2.1), (10.2.1), (10.2.2) are (2.15), (2.16), (4.1), (6.3), (10.1), (10.2).
- S. Foucart, H. Rauhut, *A Mathematical Introduction to Compressive Sensing*, Birkhäuser, 2013.
- B. Carl, Entropy numbers, s-numbers, and eigenvalue problems, J. Funct. Anal. 41 (1981),
  290–306 (cited through Dũng–Temlyakov–Ullrich, Theorem 6.1.5; not read).
- C. Schütt, Entropy numbers of diagonal operators between symmetric Banach spaces, J. Approx.
  Theory 40 (1984), 121–128 (cited through Dũng–Temlyakov–Ullrich, Theorem 6.1.3, in Beyond; not
  read).
- T. Kühn, W. Sickel, T. Ullrich, Approximation of mixed order Sobolev functions on the d-torus:
  asymptotics, preasymptotics, and d-dependence, Constr. Approx. 42 (2015), 353–398 (cited
  through Dũng–Temlyakov–Ullrich, (10.2.2) and Theorem 10.2.2; not read).

[SN]: ../SNumbers/README.md
[CSR]: ../CompressedSensingRecovery/README.md
[PAMR]: ../ParametricApproximationAndModelReduction/README.md
[Sieve]: ../SieveMethodsAndPrimePatterns/README.md
[ANT1]: ../AnalyticNumberTheoryPartI/README.md
[ADS2]: ../ArithmeticDirichletSeriesPartII/README.md
[MSA]: ../MathematicalStatisticsAsymptotic/README.md
