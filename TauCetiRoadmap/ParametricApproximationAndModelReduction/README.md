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
spaces on the cube; and LowRankRandomizedAndTensorApproximation (Eckart–Young) and
GalerkinMethodsAndLagrangeFiniteElements (Céa's lemma).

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

`kolmogorovWidth K n` is dₙ(K), the least worst-case distance from K to a subspace of rank at
most n [CD, (1.41), p. 11, and (8.11), p. 134].

- **Elementary properties** (`kolmogorovWidth_spec`). For compact K the widths are nonnegative
  and nonincreasing, d₀(K) is the largest norm on K, and dₙ(K) tends to 0. Route: the only
  subspace of rank 0 is zero; for the limit, cover K by finitely many balls of radius ε and take
  the span of their centres.

**Checks.**
- The ellipsoid K = {Σ xᵢ eᵢ : Σ (xᵢ/aᵢ)² ≤ 1} in ℓ², with a₀ ≥ a₁ ≥ ⋯ > 0 and aᵢ → 0, is
  compact and has dₙ(K) = aₙ: the span of e₀, …, eₙ₋₁ gives aₙ, and every subspace of
  dimension n misses a unit vector of span(e₀, …, eₙ), whose multiple by aₙ lies in K.
- Negative control for the point set: the points aᵢ eᵢ alone have smaller widths; for
  {e₀, e₁} the line through e₀ + e₁ gives d₁ = 1/√2 < 1 = a₁.
- Negative control for the rank: with `Module.finrank` in place of `Module.rank`, the whole of ℓ²
  would count as rank 0, and d₀ of the ellipsoid above would be 0 instead of a₀.

### 1.2 The weak greedy algorithm

`greedySpace g n` is the span of g₀, …, gₙ₋₁, `greedyError K g n` is σₙ, the largest distance
from K to it, and `IsWeakGreedy K γ g` says that each gₙ lies in K and is at distance at least
γ σₙ from the greedy space [CD, (8.7)–(8.10), p. 134].

- **Existence** (`exists_isWeakGreedy`). Weak greedy sequences exist for nonempty compact K and
  every γ ≤ 1. Route: the distance to a closed subspace is continuous, so for γ = 1 a maximiser
  exists on compact K; for γ ≤ 0 any sequence in K works.
- **Monotonicity** (`greedyError_spec`). For compact K and any sequence g, the greedy errors are
  nonincreasing, σ₀ = d₀(K), and dₙ(K) ≤ σₙ. Route: the greedy spaces increase and have rank
  at most n.

**Checks.**
- K = {(2, 0, 0), (1, 1, 0), (1, 1, 1)} in ℝ³ with γ = 1: the greedy sequence is (2, 0, 0),
  (1, 1, 1), (1, 1, 0), and the greedy errors are σ₀ = 2, σ₁ = √2 (the distance of (1, 1, 1) to
  the first axis), σ₂ = 1/√2 (the distance of (1, 1, 0) to the span of the first two) and σ₃ = 0,
  nonincreasing and zero at step 3.
- The bound γ ≤ 1 is needed: for K = {e₀} and γ = 2, the condition at n = 0 asks for
  2 ≤ ‖g₀‖ = 1.

### 1.3 Greedy rates

- **The product inequality** (`prod_greedyError_sq_le`). In a real Hilbert space, for a weak
  greedy sequence with constant γ > 0, every N ≥ 0 and 1 ≤ m < k,
  ∏ᵢ₌₁ᵏ σ_(N+i)² ≤ γ⁻²ᵏ (k/m)^m (k/(k−m))ᵏ⁻ᵐ σ_(N+1)²ᵐ dₘ²ᵏ⁻²ᵐ
  [CD, Theorem 8.3, (8.21), p. 138].
- **Widths control greedy errors** (`greedyError_le_widths`). σₙ ≤ √2 γ⁻¹ d₀^(m/n)
  dₘ^((n−m)/n) for 1 ≤ m < n, and σ₂ₙ ≤ γ⁻¹ √(2 d₀ dₙ) for n ≥ 1 [CD, Corollary 8.4 (i),
  (8.26), p. 139].
- **Polynomial rates** (`greedyError_le_of_widths_le_rpow`). If s > 0 and dₙ ≤ C₀ max(1, n)⁻ˢ
  for all n ≥ 0, then σₙ ≤ γ⁻² 2⁴ˢ⁺¹ C₀ max(1, n)⁻ˢ for all n ≥ 0 [CD, Corollary 8.4
  (ii), (8.27), p. 139].
- **Exponential rates** (`greedyError_le_of_widths_le_exp`). If s > 0 and dₙ ≤ C₀ exp(−c₀ n^s)
  for all n ≥ 0, then σₙ ≤ C₀ max(√2 γ⁻¹, e^(c₁)) exp(−c₁ n^s) with c₁ = (c₀/2) 3⁻ˢ
  [CD, Corollary 8.4 (iii), (8.28), p. 139].

The constant γ > 1 is allowed in this subsection: a weak greedy sequence with γ > 1 forces every
σₙ to vanish, and each inequality holds trivially. No positivity of C₀ or c₀ is assumed: for
C₀ < 0 the hypothesis fails, and for c₀ ≤ 0 the conclusion follows from σₙ ≤ d₀ ≤ C₀.

**Checks.**
- On the ellipsoid of 1.1 in ℝ¹² with aᵢ = 2⁻ⁱ, dₙ = 2⁻ⁿ; with γ = 1 the greedy errors
  are σₙ = 2⁻ⁿ, and (8.21) holds for N ≤ 3, 2 ≤ k ≤ 7 and all 1 ≤ m < k with largest ratio
  of the two sides 0.0625, and (8.26) for 2 ≤ n ≤ 10 with largest ratio 0.25. With γ = 1/2 and
  the admissible choice gₙ = aₙeₙ/2, the greedy errors are the same and the largest ratios are
  0.00390625 and 0.125.
- The case m = 1, n = 2 of (8.26) from (8.21) with N = 0, k = 2: σ₂⁴ ≤ σ₁² σ₂² ≤
  4 γ⁻⁴ σ₁² d₁² and σ₁ ≤ d₀ give σ₂ ≤ √2 γ⁻¹ (d₀ d₁)^(1/2), the constant of (8.26).
- The hypothesis at n = 0 in the polynomial case is needed: for K = {M e₀}, dₙ = 0 for n ≥ 1
  while σ₀ = d₀ = M is arbitrarily large.

## Layer 2: holomorphy and sparse Taylor approximation

### 2.1 Coercive operators

A bounded operator T on a complex Hilbert space with r ‖v‖² ≤ re ⟨v, T v⟩ for some r > 0 is
invertible, and ‖T⁻¹ f‖ ≤ ‖f‖ / r [CD, (2.17)–(2.21), pp. 22–23]. This is Mathlib's
`ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` and
`ContinuousLinearMap.antilipschitz_of_forall_le_inner_map`, whose hypothesis
r ‖v‖² ≤ |⟨T v, v⟩| is weaker, since re ⟨v, T v⟩ ≤ |⟨T v, v⟩|. The combination is proved in
`Suggested.lean` as `isUnit_of_re_coercive` and is not a target; the Checks below
test it.

- **Holomorphy of the solution map** (`differentiableOn_inverse_apply`). The operators with
  coercive real part form an open set on which T ↦ T⁻¹ f is complex differentiable [CD, (2.21),
  p. 23]. Route: a perturbation of norm below r/2 keeps coercivity with constant r/2; inversion is
  differentiable at the units of a Banach algebra (Mathlib's `differentiableAt_inverse`).

**Checks.**
- On ℂ with T = 1 + i, re⟨v, T v⟩ = |v|², r = 1, and |T⁻¹ f| = |f|/√2 ≤ |f|.
- Negative control: T = i on ℂ has re⟨v, T v⟩ = 0 and is invertible, but no r > 0 works, so the
  bound ‖f‖/r is not available; T = 0 shows that coercivity cannot be dropped for invertibility.

### 2.2 Affine parametric families

`affineFamily A₀ Ψ z` is A₀ + Σⱼ zⱼ Ψⱼ and `paramSolution A₀ Ψ f z` is its inverse applied to
f, the abstract form of the affine diffusion problem [CD, (1.5)–(1.9), p. 3, and (2.84)–(2.88),
p. 33].

- **Holomorphy on a polydisc** (`paramSolution_polydisc`). If Σⱼ ‖Ψⱼ‖ < ∞ and the real part of
  T(z) is coercive with constant r > 0 for every z in the closed unit polydisc, then on the
  polydisc T(z) is invertible, ‖u(z)‖ ≤ ‖f‖/r, and u is holomorphic in each variable zⱼ on a disc
  of radius ρ > 1 [CD, (2.89)–(2.96), p. 34, and Theorem 2.8, p. 36]. Route: §2.1, with the
  perturbation (ρ − 1) ‖Ψⱼ‖ < r/2.

The sources assume coercivity for real y in [−1, 1]^ℕ and derive the polydisc bound with real
parts, (2.90); this roadmap takes the complex polydisc hypothesis directly, which is what the
abstract operator form needs.

**Checks.**
- Scalar model: V = ℂ, A₀ = 1, Ψⱼ = aⱼ with a = (0.3, 0.15, 0.08, 0.04), r = 1 − Σ aⱼ = 0.43;
  at the 16 corners of [−1, 1]⁴ the solution 1/(1 + a·y) is at most 1/r.
- Negative control: A₀ = 1, Ψ₀ = 1 is coercive at z = 0 but T(−1) = 0, so the hypothesis must
  hold on the whole polydisc.

### 2.3 Sparse Taylor approximation

`monomial` gives y^ν = ∏_j yⱼ^(νⱼ).

- **Stechkin's inequality** (`tsum_rpow_compl_le`). For 0 < p < q and a nonnegative family in
  ℓ^p, the ℓ^q norm of the family off a set Λ of n largest terms is at most ‖c‖_(ℓᵖ)
  (n + 1)^(−(1/p − 1/q)) [CD, Lemma 3.6, (3.11), p. 43, stated for positive terms; zero terms
  change nothing]. Its finite case p = 1 implies CompressedSensingRecovery §2.2 for q > 1:
  extend the vector by zero and take s = n ≥ 1, where (n + 1)^(1/q − 1) ≤ s^(1/q − 1).
- **Summable Taylor coefficients** (`exists_taylorCoeff`). Under the hypotheses of §2.2 with
  (‖Ψⱼ‖) ∈ ℓ^p, 0 < p < 1, the coefficients t_ν defined by A₀ t₀ = f and
  A₀ t_ν + Σ_(j ∈ supp ν) Ψⱼ t_(ν−eⱼ) = 0 have (‖t_ν‖) ∈ ℓ^p; their Taylor series converges
  unconditionally to u(y) for every y ∈ [−1, 1]^ℕ; and for a set Λ of n largest ‖t_ν‖ the error
  of the truncated series is at most ‖(‖t_ν‖)‖_(ℓᵖ) (n + 1)^(−(1/p − 1)) uniformly in y
  [CD, (3.20)–(3.21), p. 44, Theorem 3.9 (i) and Corollary 3.10, (3.39), p. 47]. Route: the
  recursion is the coefficient comparison in T(z) u(z) = f; summability is the proof of
  Theorem 3.9 (Section 3.7 of [CD]) through Cauchy estimates on polydiscs of radii ρⱼ ≥ 1 adapted
  to ν; the error is Stechkin with q = 1.

The source prints the exponent in (3.11) as s := 1/q − 1/p, which is negative, and (3.14) has the
same sign slip; (3.12)–(3.13) and Remark 3.7, p. 43, give s = 1/p − 1/q, the exponent stated
here.

**Checks.**
- Stechkin for cₖ = (k + 1)⁻³, k < 30, with p = 1/2, q = 1 holds for every n ≤ 29, with largest
  ratio of the two sides 0.2373; for a single nonzero term and n = 0 both sides equal the term,
  so the constant is sharp.
- Scalar model of §2.2: the recursion holds with t_ν = (−1)^|ν| (|ν|!/ν!) a^ν. At
  y = (1, −1, 1, −1), where u(y) = 1/1.19, the truncation errors with n = 1, 5, 20, 80 terms are
  0.1597, 0.0097, 0.0196, 0.0014, below the bound with p = 1/2, which is 235.2/(n + 1) (the
  ℓ^(1/2) quasi-norm of the coefficients is 235.2).
- Negative control: for p = 1 the exponent 1/p − 1 vanishes and no rate follows, which is why
  p < 1.

## Layer 3: proper orthogonal decomposition and residual bounds

### 3.1 Weighted proper orthogonal decomposition

For a snapshot matrix S with nₛ columns in ℝ^(Nₕ) and a weight X = Rᵀ R with R invertible,
`podError` is the snapshot projection error Σᵢ ‖uᵢ − W Wᵀ X uᵢ‖²_X, and `podBasis R S`
is R⁻¹ applied to the first left singular vectors of R S.

- **Optimality** (`isLeast_podError`). For N ≤ Nₕ, the least error over X-orthonormal W with N
  columns is Σ_(i ≥ N) σᵢ(R S)², the `tailSq` of R S [QMN, Proposition 6.2, p. 127; the
  unweighted case Proposition 6.1, p. 125, both for N at most the rank of S; past the rank the
  tail is 0 and the statement still holds]. Route: W ↦ R W is a bijection onto matrices with
  orthonormal columns and podError X S W = ‖R S − (R W)(R W)ᵀ R S‖_F², so the statement is
  Eckart–Young–Mirsky in the Frobenius norm, LowRankRandomizedAndTensorApproximation §1.3.
- **The POD basis** (`podBasis_spec`). For N at most the rank of S, `podBasis R S` is
  X-orthonormal and attains the least error. Route: the left singular vectors of R S with
  nonzero singular value are orthonormal and give the truncated SVD of
  LowRankRandomizedAndTensorApproximation §1.1.

**Checks.**
- S with rows (1, 0, 2, 1), (0, 1, 1, 0), (1, 1, 0, 2), (2, 0, 1, 1), (0, 1, 1, 1), the upper
  triangular R with rows (1, 1, 0, 0, 0), (0, 2, 0, 0, 0), (0, 0, 1, 1, 0), (0, 0, 0, 1, 0),
  (0, 0, 0, 0, 2), and N = 2: the singular values of R S are 6.5559, 3.3923, 1.6668, 0.8565, and
  the POD error of the POD basis and the tail 1.6668² + 0.8565² are both 3.511745; the
  X-orthonormal first two columns of R⁻¹ give 38.
- With X = I the statement is the unweighted POD of [QMN, Proposition 6.1, p. 125].
- Negative control: without the hypothesis N ≤ rank S the left singular vectors past the rank are
  zero, and the POD basis is not X-orthonormal.

### 3.2 Residual bounds

The first two Checks of this subsection close by the definition of the operator norm; they are
proved in `Suggested.lean` as `residual_bounds` and `errorEstimator_bounds` and are not targets.

**Checks.**
- Two-sided residual bound: for A with ‖A‖ ≤ γ and β ‖v‖ ≤ ‖A v‖, A u = f and any u_N,
  ‖f − A u_N‖/γ ≤ ‖u − u_N‖ ≤ ‖f − A u_N‖/β [QMN, (3.71), p. 59].
- Error estimator: with 0 < β_LB ≤ β, the estimator ‖f − A u_N‖/β_LB bounds the error and has
  effectivity at most γ/β_LB [QMN, (3.72)–(3.73), p. 59, and (3.79), p. 63].
- A = diag(1, 2), so β = 1 and γ = 2, u = (1, 1) and u_N = 0: the residual norm is √5 and
  √5/2 ≤ √2 ≤ √5; with β_LB = 0.9 the estimator is 2.4845 ≥ √2 and the effectivity 1.7568 is at
  most γ/β_LB = 2.2222.

## Layer 4: empirical interpolation

### 4.1 Interpolation data

On a compact space X, `IsEIMData ρ t M` says ρᵢ(tᵢ) = 1, ‖ρᵢ‖ ≤ 1 and ρⱼ(tᵢ) = 0 for
i < j < M; `eimMatrix ρ t M` is B_M = (ρⱼ(tᵢ)), `eimCardinal` the cardinal functions
ℓᵢ = Σⱼ ρⱼ (B_M⁻¹)ⱼᵢ, `eimInterp` the interpolant Σᵢ g(tᵢ) ℓᵢ, `eimSpace ρ M` the span
X_M of ρ₀, …, ρ_(M−1), and `lebesgueConst` the sup norm of Σᵢ |ℓᵢ| [QMN, (10.9), p. 199].

- **Cardinal functions** (`eimCardinal_apply`). ℓᵢ(tₖ) = δᵢₖ [QMN, (10.9), p. 199]. Route:
  B_M B_M⁻¹ = I with B_M invertible by `eimMatrix_spec`.
- **Interpolation** (`eimInterp_spec`). The interpolant matches g at the points, lies in X_M and
  reproduces X_M [QMN, p. 197]. Route: the cardinal property, and ρⱼ = Σᵢ ρⱼ(tᵢ) ℓᵢ.

The first Check closes by unfolding and the determinant of a triangular matrix; it is proved in
`Suggested.lean` as `eimMatrix_spec` and is not a target.

**Checks.**
- B_M is lower triangular with unit diagonal and entries of modulus at most 1, so det B_M = 1
  [QMN, Theorem 10.1, p. 198].
- M = 1: ℓ₀ = ρ₀ and the interpolant is g(t₀) ρ₀.

### 4.2 The Lebesgue constant

- **Lebesgue constant** (`lebesgueConst_le`). Λ_M ≤ 2^M − 1, and ‖I_M g‖ ≤ Λ_M ‖g‖
  [QMN, p. 199, and Exercise 3, p. 214, for the first; the second is (10.9) with the definition
  of Λ_M on p. 199]. Route: B_M⁻¹ has columns bounded by the recursion
  |(B⁻¹)ⱼᵢ| ≤ Σ_(i ≤ k < j) |(B⁻¹)ₖᵢ|, so column i has ℓ¹ norm at most 2ᴹ⁻¹⁻ⁱ, and
  ‖ρⱼ‖ ≤ 1.
- **Lebesgue inequality** (`norm_sub_eimInterp_le`). ‖g − I_M g‖ ≤ (1 + Λ_M) dist(g, X_M)
  [QMN, Proposition 10.1, (10.10), p. 199, and Exercise 4, p. 214]. Route: I_M reproduces X_M.

**Checks.**
- The worst case B_M with all subdiagonal entries −1: the column sums of |B_M⁻¹| are
  2ᴹ⁻¹, …, 2, 1, total 2^M − 1, for M = 1, 3, 6 (1, 7, 63).
- M = 1: Λ₁ = ‖ρ₀‖ ≤ 1 = 2^1 − 1.

### 4.3 The greedy construction

- **Greedy empirical interpolation** (`exists_eim_greedy`). On a nonempty compact space X, for a
  compact set G of continuous functions whose span has dimension at least M, there are snapshots
  ξₘ ∈ G, points tₘ and functions ρₘ forming interpolation data, where ξₘ is a worst-approximated
  snapshot for the interpolant with m terms, tₘ maximises the modulus of its residual, ρₘ is the
  residual normalised at tₘ, and the spans of ξ₀, …, ξₘ and ρ₀, …, ρₘ agree [QMN, (10.5)–(10.7),
  p. 197, and Theorem 10.1, p. 198]. Route: the residual map is continuous, so the maxima exist;
  the residual is nonzero because G is not contained in Xₘ for m < M.

[QMN, Theorem 10.1] assumes M strictly below the dimension of the span; the construction works up
to the dimension. Its (10.6) writes t_(M+1) for tₘ₊₁, and (10.8) writes rⱼ(xⱼ) for rⱼ(tⱼ).

**Checks.**
- G = {1, x} on [0, 1]: ξ₀ = x (sup norm 1), t₀ = 1, ρ₀ = x; the residual of 1 is 1 − x, with
  t₁ = 0 and ρ₁ = 1 − x; B₂ = [[1, 0], [0, 1]].
- Negative control: for G = {1, 2} the span has dimension 1, and at m = 1 every residual
  vanishes, so ρ₁ cannot be normalised; the dimension hypothesis is needed.
- Negative control for nonemptiness: on the empty space with G = ∅ and M = 0 every hypothesis
  but X ≠ ∅ holds, and no sequence of points exists. For M ≥ 1 the dimension hypothesis already
  forces X ≠ ∅, since every continuous function on the empty space is 0.

## Layer 5: balanced truncation

### 5.1 Gramians and Hankel singular values

`transferFunction E A B C s` is C (s E − A)⁻¹ B over ℂ, and `realTransfer` is the
transfer function of a real system complexified, with E = I [BGW, (2.19), p. 495]. P and Q solve
A P + P Aᵀ + B Bᵀ = 0 and Aᵀ Q + Q A + Cᵀ C = 0 [BGW, (3.15), p. 501].

- **Positive definite Gramians** (`posDef_gramians`). For Hurwitz, controllable and observable
  systems P and Q are positive definite. [BGW, (3.10)–(3.11), p. 500] define the Gramian integrals
  and note their semidefiniteness (p. 501). Route: LinearSystemsAndControl §5.2 writes P and Q as
  the Gramian integrals, positive definite by §4.1 and §5.3 there, with the duality of §2.2.
- **Hankel singular values** (`charpoly_mul_gramians`). If P = U Uᵀ, Q = L Lᵀ and
  Uᵀ L = Z diag(η) Yᵀ with Z, Y orthogonal and η ≥ 0, then for a controllable and observable
  system every ηᵢ is positive and the characteristic polynomial of P Q is ∏_i (X − ηᵢ²)
  [BGW, (3.16), p. 501]. Route: P Q = U (Uᵀ L Lᵀ) has the characteristic polynomial of
  Uᵀ L Lᵀ U = Z diag(η²) Zᵀ; a vector in the kernel of a positive
  semidefinite solution P is in the kernel of Bᵀ, and the kernel is Aᵀ-invariant, so
  controllability makes P definite without the Hurwitz hypothesis.

**Checks.**
- The Hurwitz system A with rows (−1, 1, 0), (0, −2, 1), (0, 0, −3), B = (0, 0, 1)ᵀ,
  C = (1, 0, 0), controllable and observable, with U and L the lower Cholesky factors of P and Q:
  the singular values of Uᵀ L are η = (0.106869, 0.025647, 0.002111), and the eigenvalues of P Q
  are 0.011421, 0.000658, 0.0000045, their squares.
- Negative control for η ≥ 0: n = 1, A = −1/2, B = C = 1 gives P = Q = 1, and U = L = Z = 1,
  Y = −1, η = −1 satisfy the factorization.
- The Hurwitz hypothesis is needed in `posDef_gramians`: A = 1/2, B = 1 gives P = −1.

### 5.2 Square-root balancing

`btTrial U Z η hr` is V = U Zᵣ Sᵣ^(−1/2) and `btTest L Y η hr` is W = L Yᵣ Sᵣ^(−1/2),
with Zᵣ, Yᵣ the first r columns and Sᵣ = diag(η₀, …, ηᵣ₋₁) [BGW, (3.16), p. 501].

- **Balancing** (`balancedTruncation_spec`). For positive η and r ≤ n, Wᵀ V = Iᵣ, and Sᵣ
  solves both reduced Lyapunov equations for (Wᵀ A V, Wᵀ B, C V). If the reduced state matrix is
  Hurwitz, Sᵣ equals both infinite-horizon Gramians by uniqueness. Route: Lᵀ U = Y diag(η) Zᵀ
  gives Wᵀ V = I. The identities P W = V Sᵣ and Q V = W Sᵣ transform the full equations under
  congruence by W and V, respectively.

**Checks.**
- The example of §5.1 with r = 1 and r = 2: Wᵀ V = I and both reduced Lyapunov residuals are
  below 2 · 10⁻¹⁶.
- r = n: V and W are inverse transposes and the full system is balanced.
- At a tied cutoff, take `A = [[0, 1], [−1, −1]]`, `B = (0, √2)ᵀ`, `C = Bᵀ` and `P = Q = I₂`.
  The full system is Hurwitz, and `A + Aᵀ = −BBᵀ = −CᵀC = diag(0, −2)` verifies both equations.
  With `U = L = Z = Y = I₂`, `η = (1, 1)` and `r = 1`, the projections select the first
  coordinate and give `Aᵣ = Bᵣ = Cᵣ = 0`. Then `Sᵣ = [1]` solves both reduced Lyapunov equations,
  while both infinite-horizon Gramian integrands are identically zero.

### 5.3 Stability and the error bound

- **Stability** (`isHurwitz_balancedTruncation`). For Hurwitz A, positive η and no retained value
  ηᵢ (i < r) equal to a discarded value ηⱼ (j ≥ r), the truncated system is Hurwitz,
  controllable and observable [BGW, p. 501, for nonincreasing η with ηᵣ₋₁ > ηᵣ and the
  stability conclusion]. Route: the reduced Lyapunov equations of §5.2 give re μ ≤ 0 for every
  eigenvalue; an eigenvalue on the imaginary axis gives an invariant subspace of Sᵣ² on which a
  retained and a discarded value of η would coincide (the argument of Pernebo and Silverman, which
  needs only that the two sets of values be disjoint). For Hurwitz Aᵣ the positive definite Sᵣ
  solves both reduced Lyapunov equations, so it is the controllability and the observability
  Gramian of the reduced system, and LinearSystemsAndControl §§4.1, 5.2 give controllability and
  observability.
- **The error bound** (`norm_realTransfer_sub_le`). Under the same hypotheses, for every real ω,
  ‖H(iω) − Hᵣ(iω)‖₂ ≤ 2 Σ_(j ≥ r) ηⱼ [BGW, p. 501]. Route: remove one distinct discarded value
  at a time; each step changes the transfer function by at most twice that value on the imaginary
  axis, by an all-pass dilation of the error system; summing with multiplicity only weakens the
  bound.

Stated pointwise in ω, the bound is the H∞ bound without defining the H∞ norm.

**Checks.**
- The example of §5.1 with r = 1: Aᵣ = −0.27674 is Hurwitz, the error is largest near
  ω = ±0.927, where it is 0.047620, and the bound 2(η₁ + η₂) is 0.055518; the error there
  exceeds η₁ = 0.025647, so the first discarded value alone does not bound it. With r = 2 the
  error at ω = 0 is 0.0042227, equal to the bound 2η₂.
- Negative control for stability: n = 2, A = 0, B = C = 0, P = Q = diag(2, 1),
  U = L = diag(√2, 1), Z = Y = I, η = (2, 1) and r = 1 satisfy every hypothesis except Hurwitz,
  and the truncation Aᵣ = 0 is not Hurwitz.

## Layer 6: rational interpolation by projection

### 6.1 Tangential interpolation

`reducedTransfer V W E A B C s` is the transfer function of (Wᵀ E V, Wᵀ A V, Wᵀ B, C V)
[BGW, (2.6), p. 492]. In each statement both pencils s E − A and s Wᵀ E V − Wᵀ A V are
invertible.

- **Right tangential interpolation** (`transfer_mulVec_eq_of_mem_range`). If (s E − A)⁻¹ B b
  lies in the range of V, then H(s) b = Hᵣ(s) b [BGW, Theorem 3.1 (a), (3.2), p. 498].
- **Left tangential interpolation** (`vecMul_transfer_eq_of_mem_range`). If lᵀ C (s E − A)⁻¹
  lies in the range of W, then lᵀ H(s) = lᵀ Hᵣ(s) [BGW, Theorem 3.1 (b), (3.3), p. 498].

Route for both: with v = (s E − A)⁻¹ B b = V x, the reduced pencil maps x to Wᵀ B b.

**Checks.**
- E = I, A = diag(−1, −2, −3), B with rows (1, 0), (1, 1), (0, 1), C with rows (1, 1, 0),
  (0, 1, 1), s = 1 + i, b = (1, 0), l = (0, 1), V = (s E − A)⁻¹ B b and W = (s E − A)⁻ᵀ Cᵀ l
  (r = 1): H(s) b = Hᵣ(s) b = (0.7 − 0.3i, 0.3 − 0.1i) and
  lᵀ H(s) = lᵀ Hᵣ(s) = (0.3 − 0.1i, 0.535294 − 0.158824i).
- W arbitrary in the right case: the statement uses no condition on W beyond invertibility of the
  reduced pencil.

### 6.2 Hermite and gradient matching

- **Hermite interpolation in s** (`deriv_bitangential_eq`). If both conditions of §6.1 hold at the
  same s, the derivatives of z ↦ lᵀ H(z) b and z ↦ lᵀ Hᵣ(z) b agree at s [BGW, Theorem 3.1 (c),
  (3.5), p. 498]. Route: the derivative is −lᵀ C K⁻¹ E K⁻¹ B b, and both factors are
  reproduced by the projections.
- **Parameter gradients** (`fderiv_bitangential_eq`). For matrices depending on a real parameter,
  entrywise differentiable at p̂, the bitangential conditions at (s, p̂) give equal derivatives at
  p̂ of p ↦ lᵀ H(s, p) b and of its reduced counterpart [BGW, Theorem 3.1 (c), (3.4), p. 498].
  Route: the product rule, with the same cancellation.

[BGW] assumes the matrices continuously differentiable near p̂ with p ∈ ℂ^d; differentiability at
p̂ suffices for the statement, and the parameter space here is a real normed space.

**Checks.**
- The example of §6.1: both derivatives in s are −0.08 + 0.06i. With A(p) = A + p A₁, A₁ with
  rows (0, 1, 0), (1, 0, 1), (0, 1, 0), and the bases of §6.1 fixed, both derivatives in p at
  p̂ = 0 are 0.164706 − 0.141176i.
- Negative control: with V as in §6.1 and W = (1, 1, 1)ᵀ, only the right condition holds; the
  values at s agree (0.3 − 0.1i) but the derivatives in s are −0.08 + 0.06i and −0.09 + 0.08i.

### 6.3 Moment matching

- **Krylov moment matching** (`iteratedDeriv_transfer_eq_of_krylov_le`). If the range of V
  contains the Krylov space Kₖ(M, v) with M = (s E − A)⁻¹ E and v = (s E − A)⁻¹ B b, then
  the derivatives of order j < k of z ↦ H(z) b and z ↦ Hᵣ(z) b agree at s; these are the
  moments of [BGW, (3.1), p. 496], which defines moment matching. Route: the j-th derivative is
  (−1)^j j! C M^j v, and the reduced pencil maps M^j v = V xⱼ to the reduced moment, by
  induction on j < k as in §6.1.

The Arnoldi basis of (M, v) with k columns, of KrylovSubspaceMethodsAndOptimalRelaxation §1.1,
spans Kₖ(M, v) and is therefore an admissible V.

**Checks.**
- The system of §6.1 with b = (1, 1), k = 2, V = (v, M v) and W with rows (1, 0), (0, 1),
  (1, 1): the moments of order 0 and 1 agree, and the first entries of the moments of order 2
  are 0.104 − 0.28i and 0.102733 − 0.300452i, so the bound j < k is sharp.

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
  A(θ)(v, w) = θ⁻¹ v w is coercive with c = 1, but for the constant field X = 1 the integrand
  θ⁻¹ is not integrable, so α is not defined on all of L².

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
- Θ with three atoms of weights 0.2, 0.5, 0.3, U = ℝ², A(θ) the matrices with rows (2, 0),
  (0, 1); (1, 1/2), (1/2, 1); (3, 1), (1, 2), F(θ) = (1, 0), (0, 1), (1, 1), and S the constant
  fields: C = 3.6180 and c = 1/2, and the Galerkin error 0.83354 is below (C/c) times the best
  approximation error 0.75645, which is 5.4738.
- S = {0}: the bound reads ‖X‖ ≤ (C/c) ‖X‖.

## Layer 8: deep ReLU approximation

### 8.1 Networks and bit extraction

`reluClass` is the class Υ^(W,L) of functions ℝ^d → ℝ computed by ReLU networks with L
hidden layers of width W [DHP, §§2.1–2.2, pp. 331–333], and `lipBall` is the unit ball of
Lip 1 on [0, 1] for the norm ‖f‖_C + |f|_Lip [DHP, p. 370].

- **Bit extraction** (`exists_bitExtraction`). For even n ≥ 4 and integer data y₀, …, y_(n²)
  with yⱼₙ = 0 and |yᵢ₊₁ − yᵢ| = 1, some S ∈ Υ^(11, 15n+2) interpolates yᵢ at i/n², and
  |S(t) − S(i/n²)| ≤ 1 on [i/n², (i+1)/n²] [DHP, Theorem 3.13, (3.28), p. 362].

**Checks.**
- The count: Cn parameters interpolate n² + 1 data, which gives the lower bound c L² for the VC
  dimension of [DHP, Theorem 3.12, p. 361].
- Excluded data: for n = 4 the data yᵢ = i violate y₄ = 0. This shows what the hypothesis
  excludes, not that it is needed: the affine S(t) = 16 t interpolates yᵢ = i at i/16 and moves
  by 1 between consecutive nodes.

### 8.2 Super-convergence

- **The rate 6/n²** (`exists_reluClass_lipBall_approx`). For even n ≥ 2, every f in the unit
  ball of Lip 1 is within 6/n² on [0, 1] of some S ∈ Υ^(11, 16n+2) [DHP, Theorem 8.11, (8.45),
  p. 414]. Route: the piecewise linear interpolant at the points j/n lies in Υ^(3,n) [DHP, p. 414,
  citing its Proposition 3.9]; bit extraction (§8.1) encodes the residual at the
  points i/n² as a ±1 walk, with proof on pp. 414–415.
- **Besov classes.** For s > 0, 0 < q ≤ ∞, 0 < τ < p ≤ ∞, 1 ≤ p and δ = s − d/τ + d/p > 0, the
  unit ball of the Besov space B^s_q(L_τ) on [0, 1]^d is approximated in Lₚ by networks of width
  6d with a number of layers proportional to n log₂(n)^β at the rate C n^(−s/d), where
  β = max(1, 2d/(s − δ)) and s − δ = d/τ − d/p > 0 [DHP, Theorem 8.10, (8.29), p. 409, and its
  proof, pp. 409–413]. The Besov space is that of ClassicalApproximationSpaces CA-E10, and the
  proof uses Yarotsky's products, ReLUNetworkExpressivity §§6.1–6.3. This headline has no Lean
  name, since the pinned libraries have no Besov space on the cube.

[DHP, Theorem 8.10] is printed for every 0 < τ ≤ ∞, but s − δ vanishes at τ = p and is negative
for τ > p, and the proof assumes τ < p at the outset (p. 409) and obtains the exponent as
2d/(s − δ), twice the λ of (8.42), p. 411, in its last estimate, p. 413. For τ ≥ p the unit
ball lies in a multiple of the unit ball of B^s_q(L_τ') for every τ' < p, so the headline applies
with δ' = s − d/τ' + d/p, which ranges over (0, s); the exponent it gives,
max(1, 2d/(s − δ')), exceeds 2d/s, and the constant depends on δ'.

[DHP, Theorem 8.11] states (8.45) for every n ≥ 1, and its proof treats even n ≥ 4. Here the
statement is for even n; n = 2 is trivial, since 6/4 exceeds the sup norm of every f in the ball.

**Checks.**
- n = 2: S = 0 lies in the class, and |f| ≤ 1 < 6/4.
- Odd n is not covered: for n = 3 the bound 6/9 is below 1, so the case is not trivial, and the
  proof of [DHP] does not reach it.
- Besov exponent: for d = 1, s = 1, τ = 1 and p = 2, δ = 1/2 = s − δ and β = max(1, 4) = 4.
  Negative control for τ < p: at τ = p = 2 the same s gives δ = s and s − δ = 0, so β is not
  defined.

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
- Lax–Milgram for real coercive forms (Mathlib's `IsCoercive`), for Hermitian forms over
  `RCLike` (OperatorTheory/UnboundedOperators §4.7), and for operators over `RCLike` with
  r ‖v‖² ≤ |⟨T v, v⟩| and no symmetry (Mathlib's
  `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map`), which covers a coercive real part;
  §2.1 adds the openness of the coercive operators and the holomorphy of T ↦ T⁻¹ f.
- Eckart–Young and the truncated SVD (LowRankRandomizedAndTensorApproximation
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
- `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` and
  `ContinuousLinearMap.antilipschitz_of_forall_le_inner_map`: invertibility and the bound
  ‖T⁻¹ f‖ ≤ ‖f‖ / r of §2.1.

### From Tau Ceti

- `LinearMap.leftSingularVector` (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean`), the
  left singular vector σᵢ⁻¹ A vᵢ.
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

- CA-E10: the Besov spaces B^s_(p,q)(Q) on the cube by isotropic moduli of smoothness, for every
  0 < p, q ≤ ∞, used in the prose headline of §8.2.

### From LowRankRandomizedAndTensorApproximation

- Conventions: `tailSq`, copied verbatim;
- §1.1: the truncated singular value expansion;
- §1.3: Eckart–Young–Mirsky, the least Frobenius error of rank-k approximation is the squared
  tail.

### From GalerkinMethodsAndLagrangeFiniteElements

- §1.1: well-posedness of a coercive problem on a Hilbert space (Lax–Milgram);
- §1.3: Céa's lemma ‖u − uₕ‖ ≤ (‖B‖/α) dist(u, X) for a coercive form B with constant α.

### From MatrixFunctionsAndMatrixEquations

- §6.2: the stable Lyapunov equation has a unique solution, given by the Gramian integral;
- §6.3: the reachability Gramian, named in the conventions and not redefined.

### From KrylovSubspaceMethodsAndOptimalRelaxation

- §1.1: the first k Arnoldi vectors span the Krylov space Kₖ, used in §6.3.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **The lower bound c n⁻² for networks of width 11 and depth of order n** on the Lipschitz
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
  327–444. Theorem and proposition numbers are those of the printed text, which in §3 differ
  from those of the arXiv preprint.
- [LPS] G. J. Lord, C. E. Powell, T. Shardlow, *An Introduction to Computational Stochastic PDEs*,
  Cambridge University Press, 2014.
- [QMN] A. Quarteroni, A. Manzoni, F. Negri, *Reduced Basis Methods for Partial Differential
  Equations*, Springer, 2016.
- [Su] T. J. Sullivan, *Introduction to Uncertainty Quantification*, Springer, 2015.
