# Roadmap: parametric approximation and model reduction

**Summary.** This roadmap builds the approximation theory behind reduced models of parametrized
and large linear problems:
- Kolmogorov widths and the weak greedy algorithm, with the product inequality of DeVore,
  Petrova and Wojtaszczyk and the transfer of polynomial and exponential width rates to greedy
  errors;
- holomorphy of the solution of an affinely parametrized coercive problem in infinitely many
  variables, the summability of its Taylor coefficients and the rate of sparse Taylor
  approximation;
- proper orthogonal decomposition in a weighted inner product, and the two-sided residual bound
  with its error estimator;
- empirical interpolation: the interpolation matrix, cardinal functions, the Lebesgue constant
  and the greedy construction;
- balanced truncation: the Gramians, Hankel singular values, square-root balancing, stability of
  the truncated system and the error bound on the imaginary axis;
- tangential rational interpolation by projection, Hermite and parameter-gradient matching, and
  moment matching through Krylov spaces;
- the stochastic Galerkin method for coercive problems with random coefficients;
- approximation of Lipschitz functions by deep ReLU networks, with the bit-extraction network,
  the super-convergence rate and the lower bound for classes of bounded VC dimension.

The roadmap is a synthesis of Cohen and DeVore, Quarteroni, Manzoni and Negri, Benner, Gugercin
and Willcox, Sullivan, Lord, Powell and Shardlow, and DeVore, Hanin and Petrova (see
[References](#references)); it follows none of them section by section. Headlines that restate a
source result cite a theorem, equation or section with its printed page; corollaries and
adaptations carry a proof route.

The nearest roadmaps are [LinearSystemsAndControl](../LinearSystemsAndControl/README.md), which
supplies controllability, observability, Hurwitz matrices and the real Lyapunov equation;
[ReLUNetworkExpressivity](../ReLUNetworkExpressivity/README.md), which supplies ReLU networks and
Yarotsky's approximation of products;
[ClassicalApproximationSpaces](../ClassicalApproximationSpaces/README.md), which supplies Besov
spaces on the cube; and the family roadmaps LowRankRandomizedAndTensorApproximation (Eckart–Young)
and GalerkinMethodsAndLagrangeFiniteElements (Céa's lemma).

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the other headlines are targets of the
same standing, stated in prose.

Suggested home: `TauCeti/Analysis/Approximation/` for Layers 1, 2, 4 and 8,
`TauCeti/LinearAlgebra/Matrix/` for Layers 3, 5 and 6, and `TauCeti/Probability/` for Layer 7.

## How to read the build

Layer 1 is the abstract theory of reduced bases: widths measure the best possible linear
approximation of a compact set, and the weak greedy algorithm comes within a fixed factor of the
widths' rates. Layer 2 explains why the widths of solution sets of parametrized problems decay:
for an affine coercive family the solution is holomorphic on a polydisc, and its Taylor
coefficients are summable in ℓ^p, which gives an algebraic rate for sparse approximation and hence
for the widths.

Layer 3 builds a reduced basis from snapshots by weighted proper orthogonal decomposition,
reduced to Eckart–Young, and bounds the reduced error from the residual. Layer 4 handles
nonaffine dependence by empirical interpolation, whose greedy construction mirrors Layer 1.

Layers 5 and 6 are model reduction of linear time-invariant systems. Layer 5 is balanced
truncation, built on the Lyapunov theory of LinearSystemsAndControl Layer 5. Layer 6 is
interpolatory projection, in which a choice of trial and test bases matches the transfer function
and its derivatives at chosen points.

Layer 7 is the stochastic Galerkin method, the Lax–Milgram and Céa theory of
GalerkinMethodsAndLagrangeFiniteElements Layer 1 on the Bochner space of square-integrable
random fields. Layer 8 is nonlinear approximation by deep ReLU networks, where depth buys a rate
that linear methods of the same number of parameters cannot reach.

The dependencies inside the layers: §1.3 uses §§1.1–1.2; §2.2 uses §2.1; §2.3 uses §2.2; §3.1
uses LowRankRandomizedAndTensorApproximation §1.3; §4.2 uses §4.1; §4.3 uses §§4.1–4.2; §5.1
uses LinearSystemsAndControl §§2.2, 4.1, 5.2–5.3 and MatrixFunctionsAndMatrixEquations §6.2;
§5.2 uses §5.1; §5.3 uses §§5.1–5.2; §6.2 uses §6.1; §6.3 uses §6.1 and
KrylovSubspaceMethodsAndOptimalRelaxation §1.1; §7.2 uses §7.1 and
GalerkinMethodsAndLagrangeFiniteElements §§1.1, 1.3; §8.2 uses §8.1 and ReLUNetworkExpressivity
§§6.1–6.3; §8.3 uses MathematicalStatisticsAsymptotic §3.5.

## Conventions

- **Widths and greedy errors.** The Kolmogorov width `kolmogorovWidth` is an infimum over
  subspaces `W` with `Module.rank` at most `n`, of a supremum over the set of `Metric.infDist` to
  `W`. The rank is a cardinal, so an infinite-dimensional subspace never counts as rank `0`, as
  it would with `Module.finrank`. Widths and greedy errors are real `⨅` and `⨆`, genuine only for
  bounded sets; every statement about them assumes the set compact. Indexing is zero-based: the
  greedy space after `n` steps is `greedySpace g n`, the span of the first `n` terms.
- **Parametric operators.** Layer 2 works with bounded operators on a complex Hilbert space,
  `V →L[ℂ] V`, and the solution `Ring.inverse T f`, which is genuine where `T` is a unit; every
  statement carries a coercivity hypothesis that makes it so. Multi-indices are finitely
  supported maps `ℕ →₀ ℕ`.
- **Matrices.** Matrices are indexed by `Fin n`. A real system is complexified entrywise with
  `algebraMap ℝ ℂ`, as in LinearSystemsAndControl. Projected matrices use the transpose of the
  test basis, never the conjugate transpose, as in the sources. Every `⁻¹` of a matrix carries an
  invertibility hypothesis through `IsUnit` of its determinant. The norm of a value of a transfer
  function is the spectral norm, the scoped instance `Matrix.Norms.L2Operator`, opened only in
  §5.3. Singular values are Mathlib's `LinearMap.singularValues` of `Matrix.toEuclideanLin`,
  zero-based and nonincreasing.
- **Gramians.** This roadmap defines no Gramian. The controllability Gramian is owned by
  LinearSystemsAndControl §4.1 and the reachability Gramian by MatrixFunctionsAndMatrixEquations
  §6.3; in Layer 5 the Gramians enter as the solutions `P` and `Q` of the two Lyapunov equations,
  which for Hurwitz `A` are unique and equal the Gramian integrals by LinearSystemsAndControl §5.2.
- **Random fields.** Layer 7 works in `MeasureTheory.Lp U 2 P` for a probability measure `P` and
  a real Hilbert space `U`; forms are `U →L[ℝ] U →L[ℝ] ℝ` with explicit constants, as in
  GalerkinMethodsAndLagrangeFiniteElements.
- **Networks.** A network of depth `L + 1` with `L` hidden layers of width `W` is
  ReLUNetworkExpressivity's `ReLUNetComputes` with widths of type `Fin (L + 2)`; the class
  `reluClass` is the sources' class with width `W` and `L` hidden layers. The norm on the
  Lipschitz class is the sup norm plus the Lipschitz constant on the unit interval.
- **Copies.** `reachableSubspace`, `IsControllable`, `unobservableSubspace`, `IsObservable`,
  `IsHurwitz`, `krylov`, `reluSpec`, `ReLUNetComputes`, `vcDimSet` and `tailSq` are verbatim
  copies of the owners' definitions, each with a docstring naming the owner.

## Layer 1: widths and the weak greedy algorithm

### 1.1 Kolmogorov widths

`kolmogorovWidth K n` is d_n(K), the least worst-case distance from K to a subspace of rank at
most n [CD, (1.41), p. 11, and (8.11), p. 134].

- **Elementary properties** (`kolmogorovWidth_spec`). For compact K the widths are nonnegative
  and nonincreasing, d_0(K) is the largest norm on K, and d_n(K) tends to 0. Route: the only
  subspace of rank 0 is zero; for the limit, cover K by finitely many balls of radius ε and take
  the span of their centres.

**Checks.**
- The ellipsoid K = {Σ x_i e_i : Σ (x_i/a_i)² ≤ 1} in ℓ², with a_0 ≥ a_1 ≥ ⋯ > 0 and a_i → 0, is
  compact and has d_n(K) = a_n: the span of e_0, …, e_{n−1} gives a_n, and every subspace of
  dimension n misses a unit vector of span(e_0, …, e_n), whose multiple by a_n lies in K.
- Negative control for the point set: the points a_i e_i alone have smaller widths; for
  {e_0, e_1} the line through e_0 + e_1 gives d_1 = 1/√2 < 1 = a_1.
- Negative control for the rank: with `Module.finrank` in place of `Module.rank`, the whole of ℓ²
  would count as rank 0, and d_0 of the ellipsoid above would be 0 instead of a_0.

### 1.2 The weak greedy algorithm

`greedySpace g n` is the span of g_0, …, g_{n−1}, `greedyError K g n` is σ_n, the largest distance
from K to it, and `IsWeakGreedy K γ g` says that each g_n lies in K and is at distance at least
γ σ_n from the greedy space [CD, (8.7)–(8.10), p. 134].

- **Existence** (`exists_isWeakGreedy`). Weak greedy sequences exist for nonempty compact K and
  every γ ≤ 1. Route: the distance to a closed subspace is continuous, so for γ = 1 a maximiser
  exists on compact K; for γ ≤ 0 any sequence in K works.
- **Monotonicity** (`greedyError_spec`). For compact K and any sequence g, the greedy errors are
  nonincreasing, σ_0 = d_0(K), and d_n(K) ≤ σ_n. Route: the greedy spaces increase and have rank
  at most n.

**Checks.**
- On 40 random points of ℝ⁶ with decaying coordinates and γ = 1, the greedy errors are
  2.8718, 1.6109, 0.6789, 0.4449, 0.1612, 0.0657, 0, nonincreasing and zero at step 6.
- The bound γ ≤ 1 is needed: for K = {e_0} and γ = 2, the condition at n = 0 asks for
  2 ≤ ‖g_0‖ = 1.

### 1.3 Greedy rates

- **The product inequality** (`prod_greedyError_sq_le`). In a real Hilbert space, for a weak
  greedy sequence with constant γ > 0, every N ≥ 0 and 1 ≤ m < k,
  ∏_{i=1}^{k} σ_{N+i}² ≤ γ^{−2k} (k/m)^m (k/(k−m))^{k−m} σ_{N+1}^{2m} d_m^{2k−2m}
  [CD, Theorem 8.3, (8.21), p. 138].
- **Widths control greedy errors** (`greedyError_le_widths`). σ_n ≤ √2 γ^{−1} d_0^{m/n}
  d_m^{(n−m)/n} for 1 ≤ m < n, and σ_{2n} ≤ γ^{−1} √(2 d_0 d_n) for n ≥ 1 [CD, Corollary 8.4 (i),
  (8.26), p. 139].
- **Polynomial rates** (`greedyError_le_of_widths_le_rpow`). If s > 0 and d_n ≤ C_0 max(1, n)^{−s}
  for all n ≥ 0, then σ_n ≤ γ^{−2} 2^{4s+1} C_0 max(1, n)^{−s} for all n ≥ 0 [CD, Corollary 8.4
  (ii), (8.27), p. 139].
- **Exponential rates** (`greedyError_le_of_widths_le_exp`). If s > 0 and d_n ≤ C_0 exp(−c_0 n^s)
  for all n ≥ 0, then σ_n ≤ C_0 max(√2 γ^{−1}, e^{c_1}) exp(−c_1 n^s) with c_1 = (c_0/2) 3^{−s}
  [CD, Corollary 8.4 (iii), (8.28), p. 139].

The constant γ > 1 is allowed in this subsection: a weak greedy sequence with γ > 1 forces every
σ_n to vanish, and each inequality holds trivially. No positivity of C_0 or c_0 is assumed: for
C_0 < 0 the hypothesis fails, and for c_0 ≤ 0 the conclusion follows from σ_n ≤ d_0 ≤ C_0.

**Checks.**
- On the ellipsoid of 1.1 in ℝ¹² with a_i = 2^{−i}, d_n = 2^{−n}; with γ = 1 the greedy errors
  are σ_n = 2^{−n}, and (8.21) holds for N ≤ 3, 2 ≤ k ≤ 7 and all 1 ≤ m < k with largest ratio
  of the two sides 0.0625, and (8.26) for 2 ≤ n ≤ 10 with largest ratio 0.25. With γ = 0.5 and
  random admissible choices (100 runs) the largest ratios are 0.0113 and 0.212.
- The case m = 1, n = 2 of (8.26) from (8.21) with N = 0, k = 2: σ_2⁴ ≤ σ_1² σ_2² ≤
  4 γ^{−4} σ_1² d_1² and σ_1 ≤ d_0 give σ_2 ≤ √2 γ^{−1} (d_0 d_1)^{1/2}, the constant of (8.26).
- The hypothesis at n = 0 in the polynomial case is needed: for K = {M e_0}, d_n = 0 for n ≥ 1
  while σ_0 = d_0 = M is arbitrarily large.

## Layer 2: holomorphy and sparse Taylor approximation

### 2.1 Coercive operators

- **Lax–Milgram for a coercive real part** (`isUnit_of_re_coercive`). If T is a bounded operator
  on a complex Hilbert space with r ‖v‖² ≤ re ⟨v, T v⟩ for some r > 0, then T is invertible and
  ‖T^{−1} f‖ ≤ ‖f‖ / r [CD, (2.17)–(2.21), pp. 22–23]. Route: T is bounded below by r, and so is
  its adjoint, so the range is closed and dense.
- **Holomorphy of the solution map** (`differentiableOn_inverse_apply`). The operators with
  coercive real part form an open set on which T ↦ T^{−1} f is complex differentiable [CD, (2.21),
  p. 23]. Route: a perturbation of norm below r/2 keeps coercivity with constant r/2; inversion is
  differentiable at the units of a Banach algebra (Mathlib's `differentiableAt_inverse`).

**Checks.**
- On ℂ with T = 1 + i, re⟨v, T v⟩ = |v|², r = 1, and |T^{−1} f| = |f|/√2 ≤ |f|.
- Negative control: T = i on ℂ has re⟨v, T v⟩ = 0 and is invertible, but no r > 0 works, so the
  bound ‖f‖/r is not available; T = 0 shows that coercivity cannot be dropped for invertibility.

### 2.2 Affine parametric families

`affineFamily A₀ Ψ z` is A₀ + Σ_j z_j Ψ_j and `paramSolution A₀ Ψ f z` is its inverse applied to
f, the abstract form of the affine diffusion problem [CD, (1.5)–(1.9), p. 3, and (2.84)–(2.88),
p. 33].

- **Holomorphy on a polydisc** (`paramSolution_polydisc`). If Σ_j ‖Ψ_j‖ < ∞ and the real part of
  T(z) is coercive with constant r > 0 for every z in the closed unit polydisc, then on the
  polydisc T(z) is invertible, ‖u(z)‖ ≤ ‖f‖/r, and u is holomorphic in each variable z_j on a disc
  of radius ρ > 1 [CD, (2.89)–(2.96), p. 34, and Theorem 2.8, p. 36]. Route: §2.1, with the
  perturbation (ρ − 1) ‖Ψ_j‖ < r/2.

The sources assume coercivity for real y in [−1, 1]^ℕ and derive the polydisc bound with real
parts, (2.90); this roadmap takes the complex polydisc hypothesis directly, which is what the
abstract operator form needs.

**Checks.**
- Scalar model: V = ℂ, A₀ = 1, Ψ_j = a_j with a = (0.3, 0.15, 0.08, 0.04), r = 1 − Σ a_j = 0.43;
  at the 16 corners of [−1, 1]⁴ the solution 1/(1 + a·y) is at most 1/r.
- Negative control: A₀ = 1, Ψ_0 = 1 is coercive at z = 0 but T(−1) = 0, so the hypothesis must
  hold on the whole polydisc.

### 2.3 Sparse Taylor approximation

`monomial` gives y^ν = ∏_j y_j^{ν_j}.

- **Stechkin's inequality** (`tsum_rpow_compl_le`). For 0 < p < q and a nonnegative family in
  ℓ^p, the ℓ^q norm of the family off a set Λ of n largest terms is at most ‖c‖_{ℓ^p}
  (n + 1)^{−(1/p − 1/q)} [CD, Lemma 3.6, (3.11), p. 43, stated for positive terms; zero terms
  change nothing]. Its finite case p = 1 is CompressedSensingRecovery 2.2 (#3315).
- **Summable Taylor coefficients** (`exists_taylorCoeff`). Under the hypotheses of §2.2 with
  (‖Ψ_j‖) ∈ ℓ^p, 0 < p < 1, the coefficients t_ν defined by A₀ t_0 = f and
  A₀ t_ν + Σ_{j ∈ supp ν} Ψ_j t_{ν−e_j} = 0 have (‖t_ν‖) ∈ ℓ^p; their Taylor series converges
  unconditionally to u(y) for every y ∈ [−1, 1]^ℕ; and for a set Λ of n largest ‖t_ν‖ the error
  of the truncated series is at most ‖(‖t_ν‖)‖_{ℓ^p} (n + 1)^{−(1/p − 1)} uniformly in y
  [CD, (3.20)–(3.21), p. 44, Theorem 3.9 (i) and Corollary 3.10, (3.39), p. 47]. Route: the
  recursion is the coefficient comparison in T(z) u(z) = f; summability is the proof of
  Theorem 3.9 (Section 3.7 of [CD]) through Cauchy estimates on polydiscs of radii ρ_j ≥ 1 adapted
  to ν; the error is Stechkin with q = 1.

The source prints the exponent in (3.11) as s := 1/q − 1/p, which is negative, and (3.14) has the
same sign slip; (3.12)–(3.13) and Remark 3.7, p. 43, give s = 1/p − 1/q, the exponent stated
here.

**Checks.**
- Stechkin on 30 random nonincreasing values with p = 1/2, q = 1 holds for every n; for a single
  nonzero term and n = 0 both sides equal the term, so the constant is sharp.
- Scalar model of §2.2: the recursion holds with t_ν = (−1)^{|ν|} (|ν|!/ν!) a^ν; at a random y the
  truncation errors with n = 1, 5, 20, 80 terms are 0.3751, 0.0535, 0.0065, 0.00029, below the
  bound.
- Negative control: for p = 1 the exponent 1/p − 1 vanishes and no rate follows, which is why
  p < 1.

## Layer 3: proper orthogonal decomposition and residual bounds

### 3.1 Weighted proper orthogonal decomposition

For a snapshot matrix S with n_s columns in ℝ^{N_h} and a weight X = Rᵀ R with R invertible,
`podError` is the snapshot projection error Σ_i ‖u_i − W Wᵀ X u_i‖²_X, and `podBasis R S`
is R^{−1} applied to the first left singular vectors of R S.

- **Optimality** (`isLeast_podError`). For N ≤ N_h, the least error over X-orthonormal W with N
  columns is Σ_{i ≥ N} σ_i(R S)², the `tailSq` of R S [QMN, Proposition 6.2, p. 127; the
  unweighted case Proposition 6.1, p. 125, both for N at most the rank of S; past the rank the
  tail is 0 and the statement still holds]. Route: W ↦ R W is a bijection onto matrices with
  orthonormal columns and podError X S W = ‖R S − (R W)(R W)ᵀ R S‖_F², so the statement is
  Eckart–Young–Mirsky in the Frobenius norm, LowRankRandomizedAndTensorApproximation §1.3.
- **The POD basis** (`podBasis_spec`). For N at most the rank of S, `podBasis R S` is
  X-orthonormal and attains the least error. Route: the left singular vectors of R S with
  nonzero singular value are orthonormal and give the truncated SVD of
  LowRankRandomizedAndTensorApproximation §1.1.

**Checks.**
- Random 5 × 4 snapshots with N = 2 and R = G + 3I: the POD error and the tail are both
  38.425447, and 2000 random X-orthonormal bases give at least 55.35.
- With X = I the statement is the unweighted POD of [QMN, Proposition 6.1, p. 125].
- Negative control: without the hypothesis N ≤ rank S the left singular vectors past the rank are
  zero, and the POD basis is not X-orthonormal.

### 3.2 Residual bounds

The two statements of this subsection close by the definition of the operator norm and are proved
in `Suggested.lean`; they are proved Checks, not targets.

**Checks.**
- `residual_bounds`, a proved Check: for A with ‖A‖ ≤ γ and β ‖v‖ ≤ ‖A v‖, A u = f and any u_N,
  ‖f − A u_N‖/γ ≤ ‖u − u_N‖ ≤ ‖f − A u_N‖/β [QMN, (3.71), p. 59].
- `errorEstimator_bounds`, a proved Check: with 0 < β_LB ≤ β, the estimator ‖f − A u_N‖/β_LB
  bounds the error and has effectivity at most γ/β_LB [QMN, (3.72)–(3.73), p. 59, and (3.79),
  p. 63].
- A random 4 × 4 example with γ and β the extreme singular values satisfies both, with
  β_LB = 0.9 β.

## Layer 4: empirical interpolation

### 4.1 Interpolation data

On a compact space X, `IsEIMData ρ t M` says ρ_i(t_i) = 1, ‖ρ_i‖ ≤ 1 and ρ_j(t_i) = 0 for
i < j < M; `eimMatrix ρ t M` is B_M = (ρ_j(t_i)), `eimCardinal` the cardinal functions
ℓ_i = Σ_j ρ_j (B_M^{−1})_{ji}, `eimInterp` the interpolant Σ_i g(t_i) ℓ_i, `eimSpace ρ M` the span
X_M of ρ_0, …, ρ_{M−1}, and `lebesgueConst` the sup norm of Σ_i |ℓ_i| [QMN, (10.9), p. 199].

- **Cardinal functions** (`eimCardinal_apply`). ℓ_i(t_k) = δ_{ik} [QMN, (10.9), p. 199]. Route:
  B_M B_M^{−1} = I with B_M invertible by `eimMatrix_spec`.
- **Interpolation** (`eimInterp_spec`). The interpolant matches g at the points, lies in X_M and
  reproduces X_M [QMN, p. 197]. Route: the cardinal property, and ρ_j = Σ_i ρ_j(t_i) ℓ_i.

**Checks.**
- `eimMatrix_spec`, a proved Check: B_M is lower triangular with unit diagonal and entries of
  modulus at most 1, so det B_M = 1 [QMN, Theorem 10.1, p. 198].
- M = 1: ℓ_0 = ρ_0 and the interpolant is g(t_0) ρ_0.

### 4.2 The Lebesgue constant

- **Lebesgue constant** (`lebesgueConst_le`). Λ_M ≤ 2^M − 1, and ‖I_M g‖ ≤ Λ_M ‖g‖
  [QMN, p. 199, and Exercise 3, p. 214, for the first; the second is (10.9) with the definition
  of Λ_M on p. 199]. Route: B_M^{−1} has columns bounded by the recursion
  |(B^{−1})_{ji}| ≤ Σ_{i ≤ k < j} |(B^{−1})_{ki}|, so column i has ℓ¹ norm at most 2^{M−1−i}, and
  ‖ρ_j‖ ≤ 1.
- **Lebesgue inequality** (`norm_sub_eimInterp_le`). ‖g − I_M g‖ ≤ (1 + Λ_M) dist(g, X_M)
  [QMN, Proposition 10.1, (10.10), p. 199, and Exercise 4, p. 214]. Route: I_M reproduces X_M.

**Checks.**
- The worst case B_M with all subdiagonal entries −1: the column sums of |B_M^{−1}| are
  2^{M−1}, …, 2, 1, total 2^M − 1, for M = 1, 3, 6 (1, 7, 63).
- M = 1: Λ_1 = ‖ρ_0‖ ≤ 1 = 2^1 − 1.

### 4.3 The greedy construction

- **Greedy empirical interpolation** (`exists_eim_greedy`). For a compact set G of continuous
  functions whose span has dimension at least M, there are snapshots ξ_m ∈ G, points t_m and
  functions ρ_m forming interpolation data, where ξ_m is a worst-approximated snapshot for the
  interpolant with m terms, t_m maximises the modulus of its residual, ρ_m is the residual
  normalised at t_m, and the spans of ξ_0, …, ξ_m and ρ_0, …, ρ_m agree [QMN, (10.5)–(10.7),
  p. 197, and Theorem 10.1, p. 198]. Route: the residual map is continuous, so the maxima exist;
  the residual is nonzero because G is not contained in X_m for m < M.

[QMN, Theorem 10.1] assumes M strictly below the dimension of the span; the construction works up
to the dimension. Its (10.6) writes t_{M+1} for t_{m+1}, and (10.8) writes r_j(x_j) for r_j(t_j).

**Checks.**
- G = {1, x} on [0, 1]: ξ_0 = x (sup norm 1), t_0 = 1, ρ_0 = x; the residual of 1 is 1 − x, with
  t_1 = 0 and ρ_1 = 1 − x; B_2 = [[1, 0], [0, 1]].
- Negative control: for G = {1, 2} the span has dimension 1, and at m = 1 every residual
  vanishes, so ρ_1 cannot be normalised; the dimension hypothesis is needed.

## Layer 5: balanced truncation

### 5.1 Gramians and Hankel singular values

`transferFunction E A B C s` is C (s E − A)^{−1} B over ℂ, and `realTransfer` is the
transfer function of a real system complexified, with E = I [BGW, (2.19), p. 495]. P and Q solve
A P + P Aᵀ + B Bᵀ = 0 and Aᵀ Q + Q A + Cᵀ C = 0 [BGW, (3.15), p. 501].

- **Positive definite Gramians** (`posDef_gramians`). For Hurwitz, controllable and observable
  systems P and Q are positive definite. [BGW, (3.10)–(3.11), p. 500] define the Gramian integrals
  and note their semidefiniteness (p. 501). Route: LinearSystemsAndControl §5.2 writes P and Q as
  the Gramian integrals, positive definite by §4.1 and §5.3 there, with the duality of §2.2.
- **Hankel singular values** (`charpoly_mul_gramians`). If P = U Uᵀ, Q = L Lᵀ and
  Uᵀ L = Z diag(η) Yᵀ with Z, Y orthogonal and η ≥ 0, then for a controllable and observable
  system every η_i is positive and the characteristic polynomial of P Q is ∏_i (X − η_i²)
  [BGW, (3.16), p. 501]. Route: P Q = U (Uᵀ L Lᵀ) has the characteristic polynomial of
  Uᵀ L Lᵀ U = Z diag(η²) Zᵀ; a vector in the kernel of a positive
  semidefinite solution P is in the kernel of Bᵀ, and the kernel is Aᵀ-invariant, so
  controllability makes P definite without the Hurwitz hypothesis.

**Checks.**
- A random Hurwitz system with n = 6, m = q = 2: the eigenvalues of P Q are the squares of the
  singular values of Uᵀ L.
- Negative control for η ≥ 0: n = 1, A = −1/2, B = C = 1 gives P = Q = 1, and U = L = Z = 1,
  Y = −1, η = −1 satisfy the factorization.
- The Hurwitz hypothesis is needed in `posDef_gramians`: A = 1/2, B = 1 gives P = −1.

### 5.2 Square-root balancing

`btTrial U Z η hr` is V = U Z_r S_r^{−1/2} and `btTest L Y η hr` is W = L Y_r S_r^{−1/2},
with Z_r, Y_r the first r columns and S_r = diag(η_0, …, η_{r−1}) [BGW, (3.16), p. 501].

- **Balancing** (`balancedTruncation_spec`). For positive η and r ≤ n, Wᵀ V = I_r, and the
  reduced system (Wᵀ A V, Wᵀ B, C V) has both Gramians equal to S_r. Route: Lᵀ U = Y diag(η) Zᵀ
  gives Wᵀ V = I; P W = V S_r and Q V = W S_r turn Wᵀ (A P + P Aᵀ + B Bᵀ) W = 0 into the reduced
  equation. No stability hypothesis is used.

**Checks.**
- The random example of §5.1 with r = 2: Wᵀ V = I and both reduced Lyapunov residuals vanish to
  rounding.
- r = n: V and W are inverse transposes and the full system is balanced.

### 5.3 Stability and the error bound

- **Stability** (`isHurwitz_balancedTruncation`). For Hurwitz A, positive η and no retained value
  η_i (i < r) equal to a discarded value η_j (j ≥ r), the truncated system is Hurwitz,
  controllable and observable [BGW, p. 501, for nonincreasing η with η_{r−1} > η_r and the
  stability conclusion]. Route: the reduced Lyapunov equations of §5.2 give re μ ≤ 0 for every
  eigenvalue; an eigenvalue on the imaginary axis gives an invariant subspace of S_r² on which a
  retained and a discarded value of η would coincide (the argument of Pernebo and Silverman, which
  needs only that the two sets of values be disjoint). For Hurwitz A_r the positive definite S_r
  solves both reduced Lyapunov equations, so it is the controllability and the observability
  Gramian of the reduced system, and LinearSystemsAndControl §§4.1, 5.2 give controllability and
  observability.
- **The error bound** (`norm_realTransfer_sub_le`). Under the same hypotheses, for every real ω,
  ‖H(iω) − H_r(iω)‖₂ ≤ 2 Σ_{j ≥ r} η_j [BGW, p. 501]. Route: remove one distinct discarded value
  at a time; each step changes the transfer function by at most twice that value on the imaginary
  axis, by an all-pass dilation of the error system; summing with multiplicity only weakens the
  bound.

Stated pointwise in ω, the bound is the H∞ bound without defining the H∞ norm.

**Checks.**
- The random example of §5.1 with r = 2: the reduced A_r is Hurwitz, the largest error over
  4001 frequencies is 2.60892 and the bound is 4.45129; η_r alone is 1.36788, so the factor 2 and
  the full tail are not decorative.
- Negative control for stability: n = 2, A = 0, B = C = 0, P = Q = diag(2, 1),
  U = L = diag(√2, 1), Z = Y = I, η = (2, 1) and r = 1 satisfy every hypothesis except Hurwitz,
  and the truncation A_r = 0 is not Hurwitz.

## Layer 6: rational interpolation by projection

### 6.1 Tangential interpolation

`reducedTransfer V W E A B C s` is the transfer function of (Wᵀ E V, Wᵀ A V, Wᵀ B, C V)
[BGW, (2.6), p. 492]. In each statement both pencils s E − A and s Wᵀ E V − Wᵀ A V are
invertible.

- **Right tangential interpolation** (`transfer_mulVec_eq_of_mem_range`). If (s E − A)^{−1} B b
  lies in the range of V, then H(s) b = H_r(s) b [BGW, Theorem 3.1 (a), (3.2), p. 498].
- **Left tangential interpolation** (`vecMul_transfer_eq_of_mem_range`). If lᵀ C (s E − A)^{−1}
  lies in the range of W, then lᵀ H(s) = lᵀ H_r(s) [BGW, Theorem 3.1 (b), (3.3), p. 498].

Route for both: with v = (s E − A)^{−1} B b = V x, the reduced pencil maps x to Wᵀ B b.

**Checks.**
- A random complex example with n = 7, r = 3 and s = 0.7 + 0.3i satisfies both.
- W arbitrary in the right case: the statement uses no condition on W beyond invertibility of the
  reduced pencil.

### 6.2 Hermite and gradient matching

- **Hermite interpolation in s** (`deriv_bitangential_eq`). If both conditions of §6.1 hold at the
  same s, the derivatives of z ↦ lᵀ H(z) b and z ↦ lᵀ H_r(z) b agree at s [BGW, Theorem 3.1 (c),
  (3.5), p. 498]. Route: the derivative is −lᵀ C K^{−1} E K^{−1} B b, and both factors are
  reproduced by the projections.
- **Parameter gradients** (`fderiv_bitangential_eq`). For matrices depending on a real parameter,
  entrywise differentiable at p̂, the bitangential conditions at (s, p̂) give equal derivatives at
  p̂ of p ↦ lᵀ H(s, p) b and of its reduced counterpart [BGW, Theorem 3.1 (c), (3.4), p. 498].
  Route: the product rule, with the same cancellation.

[BGW] assumes the matrices continuously differentiable near p̂ with p ∈ ℂ^d; differentiability at
p̂ suffices for the statement, and the parameter space here is a real normed space.

**Checks.**
- The example of §6.1 with both conditions: the central differences of the two derivatives agree
  to 10^{−6}.
- Negative control: with only the right condition and W random, the values at s agree but the
  derivatives are 0.7809 − 5.6861i and 56.2949 + 27.8109i.

### 6.3 Moment matching

- **Krylov moment matching** (`iteratedDeriv_transfer_eq_of_krylov_le`). If the range of V
  contains the Krylov space K_k(M, v) with M = (s E − A)^{−1} E and v = (s E − A)^{−1} B b, then
  the derivatives of order j < k of z ↦ H(z) b and z ↦ H_r(z) b agree at s; these are the
  moments of [BGW, (3.1), p. 496], which defines moment matching. Route: the j-th derivative is
  (−1)^j j! C M^j v, and the reduced pencil maps M^j v = V x_j to the reduced moment, by
  induction on j < k as in §6.1.

The Arnoldi basis of (M, v) with k columns, of KrylovSubspaceMethodsAndOptimalRelaxation §1.1,
spans K_k(M, v) and is therefore an admissible V.

**Checks.**
- With n = 7, k = 3, V the Krylov matrix and W random, the moments of order 0, 1, 2 agree and the
  moment of order 3 does not, so the bound j < k is sharp.

## Layer 7: the stochastic Galerkin method

### 7.1 The averaged problem

`stochasticForm A X Y` is α(X, Y) = E[A(θ)(X(θ), Y(θ))] and `stochasticLoad F Y` is
β(Y) = E[F(θ)(Y(θ))] on L²(Θ, P; U) [Su, Theorem 12.13, p. 268].

- **Bounded and coercive** (`stochasticForm_spec`). If A is strongly measurable with
  ‖A(θ)‖ ≤ C and c ‖v‖² ≤ A(θ)(v, v) almost surely, c > 0, the integrands are integrable, α is
  a continuous bilinear form with |α(X, Y)| ≤ C ‖X‖ ‖Y‖ and α(X, X) ≥ c ‖X‖², and β is a
  continuous functional of norm at most ‖F‖ [Su, Theorem 12.13 and its proof, pp. 268–269,
  which do not state the norm of β]. Route: Cauchy–Schwarz in L².

**Checks.**
- Θ a single point: α is A itself, and the statement is Lax–Milgram's hypothesis.
- Negative control for the uniform bound: Θ = (0, 1] with the uniform law, U = ℝ and
  A(θ)(v, w) = θ^{−1} v w is coercive with c = 1, but for the constant field X = 1 the integrand
  θ^{−1} is not integrable, so α is not defined on all of L².

### 7.2 Existence, uniqueness and quasi-optimality

- **Existence and uniqueness** (`existsUnique_stochasticGalerkin`). On every closed subspace S of
  L²(Θ, P; U), including the whole space, there is exactly one X ∈ S with α(X, Y) = β(Y) for all
  Y ∈ S [Su, Theorem 12.13, p. 268; LPS, Theorem 9.43 and Theorem 9.45, p. 396]. Route: §7.1 and
  Lax–Milgram, GalerkinMethodsAndLagrangeFiniteElements §1.1.
- **Céa's bound** (`norm_sub_stochasticGalerkin_le`). If X solves the problem on the whole space
  and X_N ∈ S solves it on S, then ‖X − X_N‖ ≤ (C/c) dist(X, S) [Su, Lemma 12.11, p. 266]. Route:
  GalerkinMethodsAndLagrangeFiniteElements §1.3 applied to the form of §7.1.
- **Energy best approximation** (`stochasticForm_sub_stochasticGalerkin_le`). If A(θ) is
  symmetric and nonnegative almost surely, X_N minimises α(X − Y, X − Y) over Y ∈ S
  [LPS, Theorem 9.46, p. 396]. Route: Galerkin orthogonality and α(X_N − Y, X_N − Y) ≥ 0.

**Checks.**
- Θ with three atoms of weights 0.2, 0.5, 0.3, U = ℝ², S the constant fields: the Galerkin error
  0.4902 is below (C/c) times the best approximation error, 6.19.
- S = {0}: the bound reads ‖X‖ ≤ (C/c) ‖X‖.

## Layer 8: deep ReLU approximation

### 8.1 Networks and bit extraction

`reluClass` is the class Υ^{W,L} of functions ℝ^d → ℝ computed by ReLU networks with L
hidden layers of width W [DHP, §§2.1–2.2, pp. 331–333], and `lipBall` is the unit ball of
Lip 1 on [0, 1] for the norm ‖f‖_C + |f|_Lip [DHP, p. 370].

- **Bit extraction** (`exists_bitExtraction`). For even n ≥ 4 and integer data y_0, …, y_{n²}
  with y_{jn} = 0 and |y_{i+1} − y_i| = 1, some S ∈ Υ^{11, 15n+2} interpolates y_i at i/n², and
  |S(t) − S(i/n²)| ≤ 1 on [i/n², (i+1)/n²] [DHP, Theorem 3.13, (3.28), p. 362].

**Checks.**
- The count: Cn parameters interpolate n² + 1 data, which gives the lower bound c L² for the VC
  dimension of [DHP, Theorem 3.12, p. 361].
- Negative control: for n = 4 the data y_i = i for i ≤ 4 violate y_4 = 0, which the hypothesis
  forbids.

### 8.2 Super-convergence

- **The rate 6/n²** (`exists_reluClass_lipBall_approx`). For even n ≥ 2, every f in the unit
  ball of Lip 1 is within 6/n² on [0, 1] of some S ∈ Υ^{11, 16n+2} [DHP, Theorem 8.11, (8.45),
  p. 414]. Route: the piecewise linear interpolant at the points j/n lies in Υ^{3,n} [DHP, p. 414,
  citing its Proposition 3.9]; bit extraction (§8.1) encodes the residual at the
  points i/n² as a ±1 walk, with proof on pp. 414–415.
- **Besov classes.** For s > 0, 0 < q, τ ≤ ∞, 1 ≤ p ≤ ∞ and δ = s − d/τ + d/p > 0, the unit ball of
  the Besov space B^s_q(L_τ) on [0, 1]^d is approximated in L_p by networks of width 6d with a
  number of layers proportional to n log₂(n)^β at the rate C n^{−s/d}, β = max(1, 2d/(s − δ))
  [DHP, Theorem 8.10, (8.29), p. 409]. The Besov space is that of ClassicalApproximationSpaces
  CA-E10, and the proof uses Yarotsky's products, ReLUNetworkExpressivity §§6.1–6.3.

[DHP, Theorem 8.11] states (8.45) for every n ≥ 1, and its proof treats even n ≥ 4. Here the
statement is for even n; n = 2 is trivial, since 6/4 exceeds the sup norm of every f in the ball.

**Checks.**
- n = 2: S = 0 lies in the class, and |f| ≤ 1 < 6/4.
- Odd n is not covered: for n = 3 the bound 6/9 is below 1, so the case is not trivial, and the
  proof of [DHP] does not reach it.

### 8.3 A lower bound through the VC dimension

- **Classes of bounded VC dimension** (`exists_lipBall_far_of_vcDimSet_le`). If the sets
  {x : 0 < g(x)}, g ∈ F, have VC dimension at most m, then some f in the unit ball of Lip 1 has
  sup distance at least 1/(2m + 3) on [0, 1] from every g ∈ F. Route: the bump argument of
  [DHP, (5.14)–(5.15), pp. 386–387], adapted to Lip 1 on [0, 1] in dimension 1: m + 1 tents of
  half-width 1/(2(m + 1)) and height h have norm h(2m + 3); a sign pattern not picked out by F
  gives the far function.

**Checks.**
- The norm of the bump sum is h + 2(m + 1)h = 1 for h = 1/(2m + 3), for m = 0, …, 4.
- m = 0: VC dimension 0 means that no point is shattered, so at x = 1/2 either every g ∈ F is
  positive or none is; the tent of height 1/3 at 1/2 with the opposite sign is at distance at
  least 1/3 from every g ∈ F.

## Downstream consumers

- Reduced basis methods for parametrized partial differential equations consume the greedy rates
  (§1.3), the residual bounds (§3.2) and empirical interpolation (Layer 4).
- Uncertainty quantification consumes the sparse Taylor rate (§2.3) and the stochastic Galerkin
  method (Layer 7).
- Control and circuit simulation consume balanced truncation (Layer 5) and interpolatory
  projection (Layer 6).
- Approximation theory of neural networks consumes Layer 8 for widths of nonlinear classes.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns Kolmogorov widths and the weak greedy algorithm, the
holomorphy and sparse Taylor approximation of affine parametric solutions, Stechkin's inequality,
weighted proper orthogonal decomposition, empirical interpolation, balanced truncation,
tangential interpolation and moment matching by projection, the stochastic Galerkin method, and
the deep ReLU results of Layer 8.

Inputs, not restated:
- Mathlib: `Metric.infDist`, `Module.rank`, `Ring.inverse`, `LinearMap.singularValues`,
  `Matrix.toEuclideanLin`, `Matrix.charpoly`, `Matrix.PosDef`, `Matrix.orthogonalGroup`,
  `Matrix.Norms.L2Operator`, `MeasureTheory.Lp`, `deriv`, `fderiv`, `iteratedDeriv`.
- Tau Ceti: the left singular vectors `LinearMap.leftSingularVector`, and multilayer perceptron
  specifications.
- LinearSystemsAndControl: controllability, observability, Hurwitz matrices, the controllability
  Gramian and the Lyapunov equation.
- IterativeMethodsForLinearSystems: Krylov spaces.
- ReLUNetworkExpressivity: ReLU networks and Yarotsky's products.
- MathematicalStatisticsAsymptotic: the VC dimension of a family of sets.
- ClassicalApproximationSpaces: Besov spaces on the cube.
- Lax–Milgram for real coercive forms (Mathlib's `IsCoercive`) and for Hermitian forms over
  `RCLike` (OperatorTheory/UnboundedOperators §4.7); §2.1 is the complex case with a coercive
  real part and no symmetry, which neither covers.
- The family roadmaps: Eckart–Young and the truncated SVD (LowRankRandomizedAndTensorApproximation
  §§1.1, 1.3), Lax–Milgram and Céa (GalerkinMethodsAndLagrangeFiniteElements §§1.1, 1.3), the
  stable Lyapunov equation (MatrixFunctionsAndMatrixEquations §6.2), and Arnoldi bases
  (KrylovSubspaceMethodsAndOptimalRelaxation §1.1).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Mathlib

- `Metric.infDist`, `Module.rank`, `Submodule.span`, `Ring.inverse`, `DifferentiableOn`.
- `LinearMap.singularValues` of `Matrix.toEuclideanLin`, `Matrix.rank`, `Matrix.charpoly`,
  `Matrix.PosDef`, `Matrix.orthogonalGroup`, `Matrix.det_of_isLowerTriangular`.
- The scoped norms `Matrix.Norms.L2Operator`.
- `MeasureTheory.Lp`, `MeasureTheory.AEStronglyMeasurable`, `MeasureTheory.Integrable`.
- `deriv`, `fderiv`, `iteratedDeriv`, `differentiableAt_inverse`.

### From Tau Ceti

- `LinearMap.leftSingularVector` (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean`), the
  left singular vector σ_i^{−1} A v_i.
- `TauCeti.Neuromanifold.MLPSpec` (`TauCeti/Geometry/Neuromanifold/MLP/Basic.lean`), the carrier
  of `reluSpec`.

### From [LinearSystemsAndControl](../LinearSystemsAndControl/README.md)

- §1.1: `reachableSubspace` and `IsControllable`, copied verbatim.
- §2.1: `unobservableSubspace` and `IsObservable`, copied verbatim; §2.2: observability of (A, C)
  is controllability of (Aᵀ, Cᵀ).
- §4.1: positive definiteness of the controllability Gramian of a controllable system.
- §5.1: `IsHurwitz`, copied verbatim.
- §5.2: for Hurwitz A, Aᵀ P + P A = −Q holds exactly when P is the Gramian integral; §5.3: the
  Lyapunov equation with an observable output.

### From [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md)

- §4.1: `krylov`, copied verbatim.

### From [ReLUNetworkExpressivity](../ReLUNetworkExpressivity/README.md)

- §1.1: `reluSpec` and `ReLUNetComputes`, copied verbatim.
- §§6.1–6.3: Yarotsky's approximation of the square and of products.

### From [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md)

- §3.5: `vcDimSet`, copied verbatim.

### From [ClassicalApproximationSpaces](../ClassicalApproximationSpaces/README.md)

- CA-E10: the Besov spaces B^s_{p,q}(Q) on the cube by isotropic moduli of smoothness, for every
  0 < p, q ≤ ∞, used in the prose headline of §8.2.

### From LowRankRandomizedAndTensorApproximation

A family roadmap; it supplies:
- Conventions: `tailSq`, copied verbatim;
- §1.1: the truncated singular value expansion;
- §1.3: Eckart–Young–Mirsky, the least Frobenius error of rank-k approximation is the squared
  tail.

### From GalerkinMethodsAndLagrangeFiniteElements

A family roadmap; it supplies:
- §1.1: well-posedness of a coercive problem on a Hilbert space (Lax–Milgram);
- §1.3: Céa's lemma ‖u − u_h‖ ≤ (‖B‖/α) dist(u, X) for a coercive form B with constant α.

### From MatrixFunctionsAndMatrixEquations

A family roadmap; it supplies:
- §6.2: the stable Lyapunov equation has a unique solution, given by the Gramian integral;
- §6.3: the reachability Gramian, named in the conventions and not redefined.

### From KrylovSubspaceMethodsAndOptimalRelaxation

A family roadmap; it supplies:
- §1.1: the first k Arnoldi vectors span the Krylov space K_k, used in §6.3.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **The lower bound c n^{−2} for networks of width 11 and depth of order n** on the Lipschitz
  ball [DHP, (8.49), p. 416, for Hölder classes, and the remark after it]. It needs the upper bound
  C L² for the VC dimension of deep ReLU networks [DHP, Theorem 3.12, p. 361, quoting Bartlett
  et al.], a sign-pattern count in real algebraic geometry that no roadmap owns.
- **Widths of solution manifolds** from the summability of Layer 2 and the a priori convergence of
  empirical interpolation through widths [QMN, Theorem 10.2, (10.11), p. 200].
- **Legendre coefficients** [CD, Theorem 3.9 (ii), p. 47], and holomorphy for nonaffine
  coefficients.
- **Balanced truncation for descriptor systems** with singular E, and the H₂ error of
  interpolatory projection (IRKA).
- **Discrete empirical interpolation** [QMN, §10.3, p. 203].
- **Rounding errors** of every algorithm here.

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves without `sorry`, in NASC/ModelReduction.lean: the second bound of
(8.26) in §1.3 (NASC.weak_greedy_error_two_mul_le, for 0 < γ ≤ 1); the unweighted case X = I of
the POD optimality in §3.1 (NASC.isLeast_pod_snapshot_error_sq); the two-sided residual bound of
§3.2 (NASC.residual_dualNorm_error_bounds); interpolation, reproduction and the bound 2^M − 1 of
§§4.1–4.2 for an interpolation operator (NASC.exists_empiricalInterpolator); and right tangential
interpolation of §6.1 over a field (NASC.projection_transfer_right_interpolation). In
NASC/GaussianApproximation.lean it proves existence and uniqueness of §7.2
(NASC.existsUnique_stochasticGalerkin). NASC.exists_analyticOnNhd_parametric_inverse proves
holomorphy of an affine solution map on its Neumann-series region, a variant of §2.2. The balanced
truncation bound (NASC.balancedTruncation_stable_transfer_error) and the super-convergence rate
(NASC.exists_reluScalarEval_error_le, NASC/NeuralApproximation.lean) are stated with `sorry`.
Its modules are a cited source, not the specification.

## References

- [BGW] P. Benner, S. Gugercin, K. Willcox, A survey of projection-based model reduction methods
  for parametric dynamical systems, *SIAM Review* 57 (2015), 483–531.
- [CD] A. Cohen, R. DeVore, Approximation of high-dimensional parametric PDEs, *Acta Numerica* 24
  (2015), 1–159.
- [DHP] R. DeVore, B. Hanin, G. Petrova, Neural network approximation, *Acta Numerica* 30 (2021),
  327–444.
- [LPS] G. J. Lord, C. E. Powell, T. Shardlow, *An Introduction to Computational Stochastic PDEs*,
  Cambridge University Press, 2014.
- [QMN] A. Quarteroni, A. Manzoni, F. Negri, *Reduced Basis Methods for Partial Differential
  Equations*, Springer, 2016.
- [Su] T. J. Sullivan, *Introduction to Uncertainty Quantification*, Springer, 2015.
