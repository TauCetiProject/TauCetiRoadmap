# Roadmap: finite difference stability and the method of lines

**Summary.** This roadmap builds the stability theory of finite difference schemes and of the
method of lines that is not tied to periodic grids, together with its tools from matrix analysis:
- the discrete Laplacian: the eigenpairs of tridiagonal Toeplitz matrices and of the five-point
  matrix on the unit square, its extreme eigenvalues and condition number `cot²(πh/2)`, its
  M-matrix property, the truncation error, the discrete maximum principle and the `h²/96` error
  bound of the five-point scheme;
- pseudospectra of an operator on a finite-dimensional normed space: the equivalence of the
  residual, perturbation and resolvent definitions, the smallest singular value in the Euclidean
  norm, the inclusions between pseudospectra and neighbourhoods of the spectrum, and normality as
  the case of equality;
- the Kreiss matrix theorem with Spijker's constant `e N`, for powers and for exponentials, and the
  spectral characterization of power-bounded operators;
- the logarithmic norm: existence, its calculus, its characterizations by exponentials and by
  resolvents, and the formulas for the Euclidean, `ℓ¹` and maximum norms;
- stability by eigenvalues for normal matrices, von Neumann's criterion on `ℓ²(ℤ)`, and the
  θ-method for the heat equation with Dirichlet boundary conditions;
- the Courant–Friedrichs–Lewy condition as a necessary condition for convergence of any local
  scheme, linear or not;
- positivity of backward Euler and of explicit and diagonally implicit Shu–Osher forms, and
  strong stability preservation for convex functionals with time-dependent fields;
- the Barles–Souganidis theorem: monotone, stable and consistent schemes, Lipschitz in the value at
  the point, converge to the viscosity solution of a degenerate elliptic equation that satisfies
  comparison.

The roadmap is a synthesis of Trefethen and Embree, Hundsdorfer and Verwer, Gustafsson, Kreiss and
Oliger, Iserles, Hackbusch, LeVeque, Stoer and Bulirsch, and the survey of Neilan, Salgado and
Zhang (see [References](#references)); it follows none of them section by section. Headlines that
restate a source result cite a theorem, equation or section with its printed page; corollaries
and adaptations carry a proof route.

It rests on Mathlib's operator norms, spectra, singular values, Hermitian eigenvalues, the
continuous functional calculus, the exponential of a Banach algebra, `ℓ^p` spaces and Taylor's
theorem, and on Tau Ceti's condition number.
[LaxEquivalenceAndFiniteDifferenceSchemes](../LaxEquivalenceAndFiniteDifferenceSchemes/README.md)
owns the Lax equivalence theorem, the symbol of a stencil and the von Neumann criterion on
periodic grids, which this roadmap extends to `ℓ²(ℤ)`, normal matrices and Dirichlet problems;
[RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md) supplies the Neumann
series criterion and irreducible diagonal dominance;
[ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) supplies the Bauer–Fike
theorem; [OneStepMethodsForODEs](../OneStepMethodsForODEs/README.md) supplies the stability
function of a Runge–Kutta method, which the θ-method and the Shu–Osher forms instantiate; and
[HamiltonJacobiAndConservationLaws](../HamiltonJacobiAndConservationLaws/README.md) owns the
first-order viscosity theory, of which Layer 8 is the second-order, scheme-oriented counterpart.
[NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
owns the Shu–Osher theorem for autonomous fields, which Layer 7 extends to fields that depend on
time and to forward Euler hypotheses without a step bound.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the other headlines are targets of the
same standing, stated in prose.

Suggested home: `TauCeti/Analysis/Matrix/` for Layers 2–4, `TauCeti/NumericalAnalysis/` (or the
home chosen by LaxEquivalenceAndFiniteDifferenceSchemes) for Layers 1 and 5–7, and
`TauCeti/Analysis/PDE/` for Layer 8.

## How to read the build

Layer 1 is matrix algebra and elementary analysis on grids and uses no other layer. Layers 2, 3
and 4 are operator theory on a finite-dimensional complex normed space and are independent of each
other, except that §3.1 uses the resolvent description of §2.1 for its Checks. Layer 5 uses the
matrices of §1.1 for the θ-method (§5.3) and no other layer. Layer 6 stands alone. Layer 7 is
order theory on `ι → ℝ` and convexity, and uses no other layer. Layer 8 stands alone.

The dependencies inside the layers: §1.2 uses §1.1; §1.3 uses §1.2 for the five-point matrix;
§1.5 uses §1.4; §2.2 and §2.3 use §2.1; §3.3 uses §3.1 and §3.2; §3.4 uses §3.2; §4.2 and §4.3
use §4.1; §5.3 uses §1.1 and §5.1; §6.2 uses §6.1; §7.2 uses §7.1; §8.3 uses §8.2.

## Conventions

The following conventions are copied verbatim from
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
(Conventions), which owns them:

- **Spectral radius.** The spectral radius of a complex square matrix is Mathlib's
  `spectralRadius ℂ A`, valued in `ℝ≥0∞`; it is the largest modulus of an eigenvalue, and `0` for
  `n = 0`. The spectral radius of a real matrix is that of `A.map (algebraMap ℝ ℂ)`. The real
  spectral radius, a supremum over real eigenvalues only, is not used: it is `0` for `2` times a
  rotation by a right angle, whose eigenvalues are `±2i`. This is the convention of
  IterativeMethodsForLinearSystems (Conventions).
- **Condition number.** `κ(A) = ‖A‖ ‖A⁻¹‖` is Tau Ceti's `TauCeti.conditionNumber`, with the norm in
  force; it is `0` at a non-invertible matrix, so every statement about it assumes `IsUnit A`.
- **Inverses.** `A⁻¹` is Mathlib's inverse, `0` at a singular matrix. Every statement containing
  `⁻¹` carries a hypothesis that makes the inverse genuine: `IsUnit A`, `A.det ≠ 0`, or nonzero
  leading principal minors from which it is proved.
- **Order.** The entrywise order on real matrices is the Pi order `≤`. Entrywise strict positivity
  is written as a statement about every entry, never as the strict Pi order, which only asks for
  one strict entry.

The following conventions are owned here:

- **Operators and norms.** The operator theory of Layers 2–4 is stated for `T : E →L[ℂ] E` on a
  finite-dimensional complex normed space `E` with the operator norm, so that every norm on `ℂ^N`
  is covered at once. A complex matrix acts on `EuclideanSpace ℂ (Fin n)` through
  `Matrix.toEuclideanCLM`, whose operator norm is the spectral norm
  (`Matrix.l2_opNorm_toEuclideanCLM`), and on `ℓ^p` through `Matrix.toLpLin`. Measured real
  matrices carry Mathlib's scoped `Matrix.Norms.L2Operator` norm, opened in each statement.
- **Resolvents.** `(z − T)⁻¹` is `Ring.inverse (z • 1 − T)`, `0` at a spectral point. Every
  definition that uses it says what happens at a spectral point: the resolvent description of the
  pseudospectrum adds the spectrum as a disjunct, and the Kreiss constants give a spectral point
  the value `⊤`.
- **Values in `ℝ≥0∞`.** The Kreiss constants and the power bound `sup_k ‖T^k‖` may be infinite and
  take values in `ℝ≥0∞`; no real supremum over an unbounded set occurs. The logarithmic norm is
  real, an infimum of a family bounded below by `−‖T‖` on a nonzero space; every statement about
  it assumes `Nontrivial E`.
- **Grid functions.** Grid functions on the unit square are `ℕ → ℕ → ℝ`, the value at `(i, j)`
  belonging to the point `(i/N, j/N)` with `h = 1/N`; only the values with `i, j ≤ N` enter, and
  the boundary points are those with `i ∈ {0, N}` or `j ∈ {0, N}`. Grid functions on the line
  are `ℤ → ℂ` (Layer 5, with `Memℓp` hypotheses) or `ℤ → ℝ` (Layer 6). Periodic grid functions
  `ZMod N → ℂ` belong to [LaxEquivalenceAndFiniteDifferenceSchemes][lax] (Conventions)
  and are not redefined.
- **Semigroups.** The semigroup of a bounded generator is Tau Ceti's
  `TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded`, whose operator at time `t` is
  `NormedSpace.exp (t • A)` (`TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded_apply`).
  The statements here use `NormedSpace.exp` directly, since their operators are complex-linear,
  and no target of this roadmap consumes the semigroup; the bullet fixes the carrier for the
  family's statements about semigroups of unbounded generators, which use
  `TauCeti.Semigroups.StronglyContinuousSemigroup`.
- **Smooth functions.** Smooth means `ContDiff ℝ ∞`. Mathlib's `ContDiff ℝ ⊤` means
  analytic and is not used for test functions.

## Layer 1: discrete Laplacians, M-matrices and the five-point scheme

### 1.1 Tridiagonal Toeplitz matrices

- **Eigenpairs** (`tridiagonalToeplitz_mulVec_sineVector`). The symmetric tridiagonal Toeplitz
  matrix `tridiagonalToeplitz n a b` of order `n`, with `a` on the diagonal and `b` on the two
  neighbouring diagonals, has for every `j < n` the nonzero eigenvector `sineVector n j`,
  `ℓ ↦ sin(π(j + 1)(ℓ + 1)/(n + 1))`, with eigenvalue `a + 2b cos(π(j + 1)/(n + 1))`
  [Is, Lemma 12.5, p. 264]. Indices are shifted by one from the source.
- **Orthogonality** (`sineVector_dotProduct`): the sine vectors are pairwise orthogonal with
  squared norm `(n + 1)/2`. Route: the product-to-sum formula and the geometric sum of
  `e^(iπk ℓ/(n+1))` over a full period.

*Needs:* Mathlib `Matrix.mulVec`, `Real.sin_add`, `Real.sin_sub`, `geom_sum_eq`.

**Checks.**
- `n = 1`: the matrix is `[a]`, the vector is `(1)`, and the eigenvalue is `a + 2b cos(π/2) = a`.
- `n = 2`, `j = 0`: the vector is `(√3/2, √3/2)` with squared norm `3/2 = (2 + 1)/2`; the
  eigenvalue `a + b` of `[[a, b], [b, a]]` is `a + 2b cos(π/3)`.
- `n = 0`: there is no index and both statements are vacuous.
- Negative control: the squared norm is `(n + 1)/2`, not `n/2`; for `n = 1` the norm is `1`.

### 1.2 The five-point matrix

The five-point matrix `fivePointMatrix N` is the matrix of `−Δ_h` on the `(N − 1)²` interior
points of the unit square with `h = 1/N` and zero boundary values,
`N² (T ⊗ 1 + 1 ⊗ T)` with `T = tridiagonalToeplitz (N − 1) 2 (−1)`, built with `Matrix.kronecker`.

- **Eigenpairs** (`fivePointMatrix_mulVec_gridSine`). The grid sines `gridSine N (j, k)`,
  `2h sin((j + 1)πx) sin((k + 1)πy)` at the interior points, form an orthonormal eigenbasis with
  eigenvalues `4h⁻² (sin²((j + 1)πh/2) + sin²((k + 1)πh/2))` [Ha, Theorem 3.1, pp. 35–36;
  Is, Lemma 8.1, p. 151, without the factor `h⁻²`]. Route: 1.1 for each factor of the Kronecker
  sum, and the half-angle formula `2 − 2 cos θ = 4 sin²(θ/2)`.
- **Extreme eigenvalues and conditioning** (`fivePointMatrix_posDef_and_norm`). For `N ≥ 2` the
  matrix is positive definite, its spectral norm is `8h⁻² cos²(πh/2)`, the spectral norm of its
  inverse is `h²/(8 sin²(πh/2))`, and its spectral condition number is `cot²(πh/2)`
  [Ha, Lemma 3.2, p. 36]. Route: the matrix is symmetric, so its spectral norm is the largest
  eigenvalue and that of its inverse the reciprocal of the smallest; the extreme eigenvalues
  are at `j = k = 0` and `j = k = N − 2`, and `sin((N − 1)πh/2) = cos(πh/2)`.

*Needs:* 1.1; Mathlib `Matrix.kronecker`, `Matrix.mul_kronecker_mul`, `Matrix.PosDef`,
`Matrix.IsHermitian.eigenvalues₀`, the scoped `Matrix.Norms.L2Operator`; Tau Ceti
`TauCeti.conditionNumber`.

**Checks.**
- `N = 2`: one interior point, the matrix is `[16]`, and `κ = 1 = cot²(π/4)`.
- `κ = 3, 5.828, 13.93` for `N = 3, 4, 6`, equal to `cot²(π/6)`, `cot²(π/8)`, `cot²(π/12)`
  (computed); the grid sines are orthonormal for `N = 3, 4, 7` (computed).
- Negative control: without the factor `2h` the grid sines have squared norm `(N/2)²`, not `1`.
- `N = 1`: there are no interior points, and the matrix is empty. It is positive definite, and
  its norm `0` and condition number `0` agree with `8 cos²(π/2) = 0` and `cot²(π/2) = 0`, but
  the norm of its inverse is `0`, not `h²/(8 sin²(π/2)) = 1/8`; that clause is why the headline
  assumes `N ≥ 2`.

### 1.3 M-matrices from irreducible diagonal dominance

`IsIrreduciblyDiagDominant` is copied verbatim from
[RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md) §3.1, which owns it.
That roadmap states nonsingular M-matrices inline, as a matrix with nonpositive off-diagonal
entries that is invertible with entrywise nonnegative inverse (§2.3), and so does this one.

- **Diagonal dominance gives an M-matrix with positive inverse**
  (`isUnit_and_inv_pos_of_isIrreduciblyDiagDominant`). A real matrix with positive diagonal and
  nonpositive off-diagonal entries that is irreducibly diagonally dominant is invertible, and every
  entry of its inverse is positive [Ha, Theorem C.48(b), p. 447, Corollary C.52, p. 449, and
  Remark C.47, p. 447]. Route: the Jacobi matrix `J = 1 − D⁻¹A` is nonnegative and has spectral
  radius below `1` (RegularSplittingsAndMMatrices §3.2); the Neumann series criterion of the same
  roadmap (§1.3) makes `D⁻¹A = 1 − J` invertible with inverse `∑ Jᵏ ≥ 0`; since the pattern of
  `J` is irreducible, for every `(i, j)` some power `Jᵏ` has a positive `(i, j)` entry, so the
  sum is positive, and `A⁻¹ = (∑ Jᵏ) D⁻¹`.
- **The five-point matrix** (`fivePointMatrix_isMMatrix`). For `N ≥ 2` the five-point matrix is
  symmetric with nonpositive off-diagonal entries, irreducibly diagonally dominant, invertible,
  and its inverse is entrywise positive. Route: rows of interior points next to the boundary are
  strictly dominant, the others weakly; the grid graph of the interior points is connected; then
  the previous headline.

*Needs:* 1.2; RegularSplittingsAndMMatrices §§1.3, 3.1, 3.2; Mathlib `Matrix.IsIrreducible`.

**Checks.**
- `[[2, −1], [−1, 2]]` is irreducibly diagonally dominant with inverse `(1/3)[[2, 1], [1, 2]]`.
- Negative control (irreducibility): `diag(1, 1)` is strictly dominant but reducible, and its
  inverse has zero off-diagonal entries.
- Negative control (one strict row): `[[1, −1], [−1, 1]]` is irreducible with every row an
  equality, and singular.
- The inverse of the five-point matrix has smallest entry `0.0625` for `N = 2`, `7.6·10⁻⁵` for
  `N = 6` and `1.4·10⁻⁵` for `N = 8`, all positive (computed).

### 1.4 Truncation error and the discrete maximum principle

`fivePointLaplacian N v i j` is the difference quotient
`h⁻² (v(i+1, j) + v(i−1, j) + v(i, j+1) + v(i, j−1) − 4 v(i, j))`, used at interior points.

- **Additivity** (`fivePointLaplacian_add`), a proved Check.
- **The second difference** (`abs_secondDifference_sub_le`). If `f` is `C⁴` on `[x − h, x + h]`
  with `|f⁽⁴⁾| ≤ M` there, then `|(f(x+h) − 2f(x) + f(x−h))/h² − f''(x)| ≤ h² M/12`
  [SB, (7.4.11), p. 585, in the course of the proof of Theorem (7.4.10)]. Route: Taylor's theorem
  with the Lagrange remainder of order four at `x ± h`, and the intermediate value theorem for
  the mean of the two fourth derivatives.
- **The five-point truncation error** (`abs_fivePointLaplacian_sub_le`). If every horizontal and
  vertical section of `u` is `C⁴` on `[0, 1]` with fourth derivatives bounded by `Mx` and `My`,
  then `|Δ_h u − Δu| ≤ h² (Mx + My)/12` at every interior grid point. Route: the previous
  headline in each direction [Is, (8.16), p. 149, for the order].
- **The discrete maximum principle** (`le_of_fivePointLaplacian_nonneg`). If `Δ_h v ≥ 0` at the
  interior points and `v ≤ M` at the boundary points, then `v ≤ M` at every grid point. Route: at
  an interior maximum the value equals the mean of its four neighbours, so the maximum spreads
  along the connected grid to the boundary. (No local source states the two-dimensional form;
  the one-dimensional monotonicity form is in [QSS, pp. 541–542].)

*Needs:* Mathlib `taylor_mean_remainder_lagrange`, `iteratedDerivWithin`, the intermediate
value theorem; for the maximum principle only finite sums over the grid.

**Checks.**
- `f(x) = x⁴` at `x = 0`: the second difference is `2h²`, `f''(0) = 0`, and the bound
  `h² · 24/12 = 2h²` is attained, so the constant `1/12` cannot be lowered.
- `v(x, y) = −x(1 − x)`: `Δ_h v = 2 ≥ 0`, the boundary maximum is `0`, and the interior values are
  negative.
- Negative control (the sign of the hypothesis): the barrier `φ` of 1.5 has `Δ_h φ = −1`, boundary
  values at most `1/16` and the interior value `φ(1/2, 1/2) = 1/8` for even `N`; with `Δ_h v ≤ 0`
  in place of `Δ_h v ≥ 0` the conclusion fails.

### 1.5 The discrete Dirichlet problem and convergence

- **Existence and uniqueness** (`exists_fivePoint_solution`). For all interior data `f` and
  boundary data `g` the discrete problem `−Δ_h U = f`, `U = g` on the boundary has a solution,
  and two grid functions with the same `Δ_h` at the interior points and the same boundary values
  agree at every grid point. Route: the maximum principle applied to the difference and its
  negative gives uniqueness, and uniqueness gives existence by counting dimensions (or 1.3).
- **Convergence** (`abs_sub_le_of_fivePoint`). With the hypotheses of 1.4, if `−Δ_h U = −Δu` at
  the interior points and `U = u` at the boundary points, then `|u − U| ≤ h² (Mx + My)/96` at
  every grid point, and the scaled Euclidean norm `h (∑ |u − U|²)^(1/2)` of the interior error
  obeys the same bound. Route: the barrier `φ = ¼ (x(1 − x) + y(1 − y))` satisfies `−Δ_h φ = 1`
  exactly and `0 ≤ φ ≤ 1/8`; the maximum principle applied to `±(u − U) − (h²(Mx + My)/12) φ`
  gives the first bound, and the scaled norm sums at most `(N − 1)²` squares. This is the
  two-dimensional analogue of [SB, Theorem (7.4.10), p. 585], proved there by the same comparison
  in one dimension; no local source states the constant `1/96`.

*Needs:* 1.3–1.4; Mathlib `LinearMap.injective_iff_surjective`.

**Checks.**
- `u = sin(πx) e^y` with `Mx = π⁴ e` and `My = e`: the maximum errors are `0.0513`, `0.0132`,
  `0.00334` for `N = 4, 8, 16`, against the bounds `0.174`, `0.0435`, `0.0109` (computed); the
  ratio of successive errors is about `4`.
- The barrier: `−Δ_h φ = 1` holds exactly at every interior point for `N = 3, 4, 7`, and
  `max φ = φ(1/2, 1/2) = 1/8` (computed).
- Negative control: [Is, Theorem 8.2, p. 154] states an `O(h²)` bound for the error in the
  unscaled Euclidean norm on `ℝ^((N−1)²)` (the norm of its §A.1.3.3). That statement is not
  correct as written: the error vector has `(N − 1)²` entries of size about `h²`, so its unscaled
  norm is of order `h`; the proof (p. 155) bounds the norm of the defect vector by `O(h⁴)`,
  which holds for each of its `(N − 1)²` entries but not for its norm. The headline uses the norm
  scaled by `h`, for which the bound holds.

## Layer 2: pseudospectra

### 2.1 Three definitions

`pseudospectrum T ε` is the standard `ε`-pseudospectrum of an operator: for `ε > 0` the spectrum
of `T`, together with the set of `z` with a unit vector `v` such that `‖z v − T v‖ < ε`; for
`ε ≤ 0` it is empty. For `ε > 0` on a Banach space this is the set `‖(z − T)⁻¹‖ > ε⁻¹` with the
resolvent norm read as infinite on the spectrum [BöS, (1)], which is the resolvent description
below. On a finite-dimensional space, the only setting in which this roadmap uses the
pseudospectrum, every spectral point is an eigenvalue, and a unit eigenvector has residual `0`, so
`pseudospectrum T ε` is the residual set `{z | ∃ v, ‖v‖ = 1 ∧ ‖z v − T v‖ < ε}` alone, for every
`ε` [TE, (2.6), p. 16]. The definition names the spectrum because in infinite dimension the residual
set can miss spectral points: for the unilateral right shift `S` on `ℓ²`, `0` is in the spectrum
but `‖S v‖ = 1` for every unit `v`, so `0` is in no residual set with `ε ≤ 1`.

- **Perturbations** (`mem_pseudospectrum_iff_exists_mem_spectrum_add`): `z` is in the
  `ε`-pseudospectrum exactly when it is in the spectrum of `T + Δ` for some `Δ` with `‖Δ‖ < ε`
  [TE, (2.3), p. 14, and Theorem 2.1, p. 16, in any norm]. Route: from a unit `v`, the rank-one
  `Δ = (z v − T v) ⊗ g` with a norming functional `g` of `v` (Hahn–Banach); conversely an
  eigenvector of `T + Δ` for `z`, which exists since `E` is finite-dimensional.
- **Resolvents** (`mem_pseudospectrum_iff_resolvent`): for `ε > 0`, `z` is in the
  `ε`-pseudospectrum exactly when it is in the spectrum or `‖(z − T)⁻¹‖ > ε⁻¹` [TE, (2.1), p. 13,
  with the convention (2.2), and Theorem 2.1, p. 16]. Route: off the spectrum
  `inf_{‖v‖=1} ‖(z − T)v‖ = ‖(z − T)⁻¹‖⁻¹`.
- **Singular values** (`mem_pseudospectrum_toEuclideanCLM_iff`): in the Euclidean norm on
  `ℂ^(n+1)`, `z` is in the `ε`-pseudospectrum of `A` exactly when the smallest singular value
  `σₙ(z − A)` is less than `ε` [TE, (2.10), p. 17]. Route: the smallest singular value is
  `min_{‖v‖=1} ‖(z − A)v‖`, from `LinearMap.singularValues` and the Courant–Fischer
  characterization of the smallest eigenvalue of `(z − A)ᴴ(z − A)`.

*Needs:* Mathlib `exists_dual_vector`, `Module.End.hasEigenvalue_iff_mem_spectrum`,
`Ring.inverse`, `LinearMap.singularValues`, `LinearMap.singularValues_antitone`.

**Checks.**
- `T = 0` on `ℂ`: the pseudospectrum is the open disc of radius `ε`, and the resolvent norm at
  `z ≠ 0` is `1/|z|`.
- Jordan block `J = [[0, 1], [0, 0]]`, `ε = 0.1`: `z = 0.32` is in the pseudospectrum, with
  `σ₁(z − J) = 0.0936`, although its distance `0.32` from the spectrum `{0}` exceeds `ε`; `z = 0.35`
  is not (`σ₁ = 0.110`) (computed).
- Negative control (the spectrum disjunct): without it, the resolvent form would exclude every
  eigenvalue, since `Ring.inverse` is `0` there.
- The zero space: no vector has norm `1` and the spectrum is empty, so the pseudospectrum is
  empty.

### 2.2 Neighbourhoods of the spectrum

- **The spectrum's neighbourhood is inside** (`iUnion_ball_subset_pseudospectrum`): the union of
  the open `ε`-discs about the eigenvalues lies in the `ε`-pseudospectrum, in every norm
  [TE, Theorem 2.2, (2.16), p. 19]. Route: `Δ = (z − μ)·1` in 2.1.
- **Bauer–Fike** (`pseudospectrum_subset_iUnion_ball_conditionNumber`): if `A = V D V⁻¹` with
  `V` invertible and `D = diagonal d`, the Euclidean `ε`-pseudospectrum lies in the union of the
  open discs of radius `ε κ₂(V)` about the `d i` [TE, Theorem 2.3, p. 20]. Route: the residual
  form of [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) §3.1 with `p = 2`
  and the columns of `V` as eigenvectors,
  and `‖V‖ ‖V⁻¹‖ = κ₂(V)`; the inequality is strict because the residual is less than `ε`.
- **Normality is equality** (`pseudospectrum_eq_iUnion_ball_iff_isStarNormal`): the Euclidean
  pseudospectra of `A` are the `ε`-neighbourhoods of the spectrum for every `ε > 0` exactly when
  `A` is normal [TE, Theorem 2.2, (2.17) and the converse, p. 19]. Route: for normal `A` the
  resolvent at `z ∉ Λ` is the continuous function `λ ↦ (z − λ)⁻¹` of `A`, of norm at most
  `1/dist(z, Λ)` (`norm_cfc_le`), and the resolvent description of 2.1 gives the inclusion `⊆`;
  conversely, equality for all `ε` makes `‖(z − A)⁻¹‖ = 1/dist(z, Λ)` for all `z ∉ Λ`, so at
  each eigenvalue `λ` the resolvent has a simple pole whose residue, the spectral projector
  `Pλ`, has norm `1`; a projector of norm `1` in the Euclidean norm is orthogonal, so
  `A = ∑ λ Pλ` with orthogonal `Pλ` summing to `1`, and `A` is normal.

*Needs:* 2.1; [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) §3.1
(residual form); Mathlib `norm_cfc_le`, `IsStarNormal`.

**Checks.**
- `V = [[1, 100], [0, 1]]` has `κ₂(V) ≈ 10002`, so for `A = [[1, 100], [0, 2]]` the Bauer–Fike
  discs have radius `10002 ε` (computed; the same `A` and `V` as the Checks of
  ConditioningAndPerturbation §3.1).
- The Jordan block of 2.1 is not normal, and `z = 0.32` lies in its `0.1`-pseudospectrum but not
  in the `0.1`-neighbourhood of `{0}`: the converse direction in action.
- `n = 0`: both sides are empty and every matrix of order `0` is normal.

### 2.3 Shape

- **Nonempty, open, bounded** (`pseudospectrum_nonempty_isOpen_isBounded`): on a nonzero space
  and for `ε > 0` the pseudospectrum is nonempty, open and bounded [TE, Theorem 2.4(i), p. 20].
  Route: an eigenvalue exists, `z ↦ inf_{‖v‖=1} ‖(z − T)v‖` is continuous (it is `1`-Lipschitz),
  and it exceeds `|z| − ‖T‖`.
- **Components meet the spectrum** (`connectedComponentIn_pseudospectrum`): every connected
  component of the pseudospectrum contains an eigenvalue, so there are at most `dim E` of them
  [TE, Theorem 2.4(i), p. 20]. Route: on a bounded component `U` free of eigenvalues the resolvent
  is holomorphic on a neighbourhood of the closure of `U` (an eigenvalue in the closure would lie
  in `U`, with its `ε`-disc), and on the frontier of `U`, which misses the open pseudospectrum, its
  norm is at most `ε⁻¹`; the maximum principle
  `Complex.norm_le_of_forall_mem_frontier_norm_le` gives `‖(z − T)⁻¹‖ ≤ ε⁻¹` on `U`,
  contradicting the resolvent description of 2.1. TE uses subharmonicity; the maximum modulus
  principle for vector-valued holomorphic functions suffices.

*Needs:* 2.1; Mathlib `Complex.norm_le_of_forall_mem_frontier_norm_le`,
`connectedComponentIn`, `spectrum.isCompact`.

**Checks.**
- `T = diag(0, 1)` on `ℂ²` with the Euclidean norm: the `ε`-pseudospectrum is the union of the
  discs of radius `ε` about `0` and `1`, two components for `ε ≤ 1/2` and one for `ε > 1/2`.
- Negative control: for `ε = 0` the pseudospectrum is empty, which is why the first headline
  assumes `ε > 0`; the second holds vacuously.

## Layer 3: the Kreiss matrix theorem

`kreissConstant T` is `sup_{|z|>1} (|z| − 1) ‖(z − T)⁻¹‖` in `ℝ≥0∞`, with `⊤` at a spectral
point [TE, (18.1), p. 176]; `powerBound T` is `sup_k ‖Tᵏ‖` in `ℝ≥0∞`; and
`halfPlaneKreissConstant T` is `sup_{Re z>0} Re z ‖(z − T)⁻¹‖` [TE, (14.7), p. 138].

### 3.1 The easy half and power-bounded operators

- **The easy half** (`kreissConstant_le_powerBound`): `𝒦(T) ≤ sup_k ‖Tᵏ‖` [TE, Theorem 18.1,
  p. 177]. Route: if the power bound `C` is finite, the spectrum lies in the closed unit disc and
  the Neumann series `(z − T)⁻¹ = ∑ Tᵏ z^(−k−1)` gives `‖(z − T)⁻¹‖ ≤ C/(|z| − 1)` for `|z| > 1`.
- **Power-bounded operators** (`exists_forall_norm_pow_le_iff_spectrum`): the powers of `T` are
  bounded exactly when the spectrum lies in the closed unit disc and every eigenvalue on the
  unit circle is semisimple, its maximal generalized eigenspace being its eigenspace. Route: the
  Jordan decomposition; a Jordan block `λ + N` with `|λ| = 1` and `N ≠ 0` has
  `‖(λ + N)ᵏ‖ ≥ k‖N‖ − ‖N‖²·(…)` growing linearly, and blocks with `|λ| < 1` have powers tending to
  `0`. (No local source states it in this form; [GKO, Theorem 4.2.8, p. 137] lists equivalent
  conditions for families.)

*Needs:* Mathlib `spectrum.isCompact`, `Module.End.maxGenEigenspace`, `Module.End.eigenspace`,
`NormedRing.inverse_one_sub`.

**Checks.**
- `T = 1`: `𝒦(1) = sup (|z| − 1)/|z − 1| = 1`, attained on the real axis, and the power bound is
  `1`.
- Jordan block `J = [[0, 1], [0, 0]]` in the Euclidean norm: `Jᵏ = 0` for `k ≥ 2`, the power bound
  is `1`, and `𝒦(J) = 1` as a supremum that is approached as `|z| → ∞` and not attained; the
  values at `|z| = 2, 10, 100` are `0.640`, `0.946`, `0.995` (computed).
- `T = [[1, 1], [0, 1]]`: the eigenvalue `1` is not semisimple, `‖Tᵏ‖ ≥ k`, the power bound and
  the Kreiss constant are both `⊤`, consistent with the easy half.
- `T = 2` on `ℂ`: the value `⊤` at `z = 2` agrees with the limit of `(|z| − 1)/|z − 2|` at
  `z = 2`, so the convention at spectral points does not change the supremum when the spectral
  point lies outside the closed disc; it only removes the junk value `0` of `Ring.inverse`.
- Negative control (the open exterior): a supremum over `|z| ≥ 1` would give `𝒦(1) = ⊤`, since
  `z = 1` is spectral, although the powers of `1` are bounded.

### 3.2 Spijker's lemma

- **Arc length of a rational function** (`integral_norm_deriv_rational_le`): if `r = p/q` with
  `deg p, deg q ≤ N` and `q` has no zero on the unit circle, the image of the circle has length
  `∫₀^{2π} |d/dθ r(e^{iθ})| dθ ≤ 2πN max_{|z|=1} |r(z)|` [TE, Theorem 18.2, p. 180]. Route:
  [TE, pp. 182–183], Poincaré's formula of integral geometry and the count of at most `2N`
  intersections of the image with a great circle of the Riemann sphere [TE, Lemma 18.4, p. 183].
  A more elementary route for a formalization: the argument principle bounds the number of zeros
  of `Re(e^{−iα} r'(z) z)` on the circle, and a Crofton formula in the plane (Cauchy's formula
  for the length of a curve as the mean of the lengths of its projections) gives the bound.

*Needs:* Mathlib `intervalIntegral`, `deriv`, `Polynomial.eval`; the argument principle for
the count of zeros on the circle is proved here.

**Checks.**
- `r(z) = z^N`: the image is the circle traversed `N` times, with length `2πN = 2πN · 1`, so the
  constant is attained (for `N = 3`, `18.85`, computed).
- `N = 0`: `r` is constant and both sides are `0`.
- Random rational functions of order `1` to `4` satisfy the bound (computed).

### 3.3 The Kreiss matrix theorem

- **The hard half with Spijker's constant**
  (`powerBound_le_exp_one_mul_finrank_mul_kreissConstant`): in any norm on a space of
  dimension `N`, `sup_k ‖Tᵏ‖ ≤ e N 𝒦(T)` [TE, Theorem 18.1, p. 177, proof pp. 178–180]. Route:
  for unit `u` and a unit functional `g`, `g(Tᵏ u) = (1/2πi) ∮_{|z|=1+1/(k+1)} zᵏ g((z − T)⁻¹u) dz`;
  `r(z) = g((z − T)⁻¹ u)` is rational of order `N`; integrate by parts and apply 3.2 on the
  circle of radius `1 + 1/(k+1)`, where `|zᵏ| ≤ e` and `|r| ≤ (k+1)𝒦(T)`.
- **Families** (stated in prose, no Lean name): a family of operators on spaces of one fixed
  dimension is uniformly power bounded exactly when its Kreiss constants are uniformly bounded
  [GKO, Theorem 4.2.8, p. 137]. Route: the two halves.

*Needs:* 3.1–3.2; Mathlib `circleIntegral`, `exists_dual_vector`.

**Checks.**
- Jordan block of size `N` with off-diagonal `γ`: for `N = 2`, `γ = 1`, the power bound is `1`
  and `e N 𝒦 = 2e ≈ 5.44`; for `N = 3`, `γ = 2`, the power bound is `4` (computed).
- `N = 0`: both sides are `0`.
- The factor `N` cannot be removed: [TE, pp. 178–179] shows that the linear growth in `N` is
  attained up to a constant factor.

### 3.4 Exponentials

- **The Kreiss theorem for `e^{tT}`** (`halfPlaneKreissConstant_le_and_le`): with the half-plane
  Kreiss constant, `𝒦(T) ≤ sup_{t≥0} ‖e^{tT}‖ ≤ e N 𝒦(T)` [TE, Theorem 18.5, p. 183]. Route: the
  Laplace transform `(z − T)⁻¹ = ∫₀^∞ e^{−zt} e^{tT} dt` for the easy half; for the hard half,
  the contour `1/t + iℝ` and 3.2 transported to the line by a Möbius map.

*Needs:* 3.2; Mathlib `NormedSpace.exp`, `integral_exp_mul_complex` (the Laplace transform on
`[0, R]`, then `R → ∞`).

**Checks.**
- `T = 0`: `‖e^{t·0}‖ = 1` and `𝒦 = sup Re z/|z| = 1`.
- `T = −1` on `ℂ`: `e^{−t} ≤ 1` and `𝒦 = sup Re z/|z + 1| = 1`, approached as `Re z → ∞`.
- `T = 1` on `ℂ`: the point `z = 1` is spectral and the constant is `⊤`, as is the supremum of
  `e^t`.

## Layer 4: logarithmic norms

`logNorm T` is the infimum over `τ > 0` of `(‖1 + τT‖ − 1)/τ` [HV, (2.25), p. 32].

### 4.1 Existence and calculus

- **The limit** (`tendsto_logNorm`): on a nonzero space the quotient is nondecreasing in `τ > 0`,
  tends to `μ(T)` as `τ ↓ 0`, and `−‖T‖ ≤ μ(T) ≤ ‖T‖` [HV, p. 32, after (2.25)]. Route: for
  `0 < σ < τ`, `1 + σT = (1 − σ/τ)·1 + (σ/τ)(1 + τT)` and the triangle inequality.
- **Calculus** [HV, (2.26)–(2.29), p. 33]: `μ(s + tT) = s + tμ(T)` for real `s` and `t ≥ 0`
  (`logNorm_smul_one_add_smul`); `μ(S + T) ≤ μ(S) + μ(T)` (`logNorm_add_le`);
  `|μ(S) − μ(T)| ≤ ‖S − T‖` (`abs_logNorm_sub_le`); and `‖Tv‖ ≥ −μ(T)‖v‖`
  (`neg_logNorm_mul_norm_le`).
- **Spectral abscissa** (`re_le_logNorm_of_mem_spectrum`): every eigenvalue has real part at most
  `μ(T)`. Route: for an eigenvector `v` with eigenvalue `λ`, `‖(1 + τT)v‖ = |1 + τλ|‖v‖`, and
  `(|1 + τλ| − 1)/τ → Re λ`.

*Needs:* Mathlib `ciInf_le`, `le_ciInf`, `MonotoneOn`, `Filter.Tendsto`.

**Checks.**
- `T = diag(−1, −2)` in any `ℓ^p` norm: `μ = −1`, negative, while `‖T‖ = 2`; the logarithmic norm
  is not a norm.
- Jordan block `J`: `μ₂(J) = 1/2`, `μ₁(J) = μ∞(J) = 1`, while every eigenvalue is `0`; the
  quotients at `τ = 10⁻³, 10⁻⁶` agree with these values (computed).
- The zero space: the quotient is `−1/τ`, unbounded below, which is why every statement assumes
  `Nontrivial E`.

### 4.2 Exponentials and resolvents

- **Exponential bound** (`logNorm_le_iff_norm_exp_le`): on a nonzero Banach space,
  `μ(T) ≤ w` exactly when `‖e^{tT}‖ ≤ e^{tw}` for every `t ≥ 0` [HV, Theorem I.2.4, p. 32].
- **Resolvent bound** (`logNorm_le_iff_norm_resolvent_le`): `μ(T) ≤ w` exactly when for every
  `τ > 0` with `τw < 1`, `1 − τT` is invertible with `‖(1 − τT)⁻¹‖ ≤ 1/(1 − τw)`
  [HV, Theorem I.2.13, p. 41, proof p. 42].

Both are stated on any nonzero complex Banach space, as in the source for `ℂ^m`; the proofs do
not use finite dimension.

*Needs:* 4.1; Mathlib `NormedSpace.exp`, `Units.oneSub`.

**Checks.**
- `T = −1` on `ℂ`, `w = −1`: `‖e^{−t}‖ = e^{−t}` and `(1 + τ)⁻¹ = 1/(1 − τ(−1))`, equality in both.
- The Jordan block in the Euclidean norm, `μ₂(J) = 1/2`: `‖e^{tJ}‖ = ‖[[1, t], [0, 1]]‖` is
  `1.0512` at `t = 0.1`, below `e^{0.05} = 1.0513`, and `1.618` at `t = 1`, below `e^{1/2} = 1.649`;
  with `w = 0.4 < 1/2` the bound fails at `t = 0.1`, where `e^{0.04} = 1.0408` (computed).
- Negative control: the side condition `τw < 1` is needed; for `T = 1` and `w = 1` at `τ = 1`,
  `1 − T = 0` is not invertible.

### 4.3 Formulas for the `ℓ^p` norms

- **Euclidean** (`logNorm_toEuclideanCLM`): `μ₂(A)` is the largest eigenvalue of `(A + Aᴴ)/2`,
  and the largest of `Re ⟨v, Av⟩` over unit vectors [HV, (2.30), p. 33].
- **Maximum norm** (`logNorm_toLpLin_top`): `μ∞(A) = max_i (Re a_ii + ∑_{j≠i} |a_ij|)`
  [HV, (2.30), p. 33].
- **`ℓ¹`** (`logNorm_toLpLin_one`): `μ₁(A) = max_j (Re a_jj + ∑_{i≠j} |a_ij|)`
  [HV, (2.30), p. 33].

Route: from the formulas for the operator norms of `1 + τA` (largest row and column sums;
`‖(1 + τA)v‖² = ‖v‖² + 2τ Re⟨v, Av⟩ + O(τ²)`) and the limit of 4.1. The eigenvalues of the Hermitian
matrix `A + Aᴴ` are Mathlib's `Matrix.IsHermitian.eigenvalues₀` (the family's convention).

*Needs:* 4.1; Mathlib `Matrix.IsHermitian.eigenvalues₀`, `Matrix.isHermitian_add_transpose_self`,
`Matrix.toLpLin`, `Matrix.l2_opNorm_toEuclideanCLM`.

**Checks.**
- `A = [[−3, 1], [2, −4]]`: `μ∞ = max(−2, −2) = −2`, `μ₁ = max(−1, −3) = −1`.
- Jordan block: `μ₂ = 1/2`, the largest eigenvalue of `[[0, 1/2], [1/2, 0]]`.
- Negative control: the moduli of the diagonal are not used, `μ∞(diag(−1)) = −1`, while the
  maximum row sum of moduli is `1`.

## Layer 5: Fourier and normal-matrix stability

### 5.1 Normal step matrices

- **Powers of a normal matrix** (`nnnorm_pow_eq_spectralRadius_pow`): for normal `B` of order
  `n + 1`, `‖Bᵏ‖₂ = ρ(B)ᵏ` [Is, Theorem 16.7, p. 368, proof]. Route: `Bᵏ` is normal, Mathlib's
  `IsStarNormal.spectralRadius_eq_nnNorm`, and the spectral mapping theorem for powers.
- **Von Neumann's condition is sufficient** (`norm_pow_le_exp_of_spectralRadius_le`): if `B` is
  normal and `ρ(B) ≤ 1 + Kτ` with `K, τ ≥ 0`, then `‖Bᵏ‖₂ ≤ e^{KT}` whenever `kτ ≤ T`
  [GKO, Theorem 4.2.7 and Corollary 4.2.1, p. 135; Is, Theorem 16.7, p. 368, with `e^{νΔt}`].
- **Semi-discrete form** (`norm_exp_le_of_isStarNormal`): for normal `P` with every eigenvalue of
  real part at most `η`, `‖e^{tP}‖₂ ≤ e^{ηt}` for `t ≥ 0` [HV, (2.24), p. 32; Is, Theorem 16.8,
  p. 370]. Route: `e^{tP}` is the continuous function `λ ↦ e^{tλ}` of the normal `P`
  (`CFC.complex_exp_eq_normedSpace_exp`), and `norm_cfc_le` bounds its norm by
  `max |e^{tλ}| = e^{t max Re λ}` over the spectrum.

*Needs:* Mathlib `IsStarNormal.spectralRadius_eq_nnNorm`, `norm_cfc_le`,
`CFC.complex_exp_eq_normedSpace_exp`, `spectrum.map_polynomial_aeval`.

**Checks.**
- `B = [[0, 1], [1, 0]]`: `ρ = 1`, `‖Bᵏ‖ = 1`.
- Negative control (normality): the non-normal `J + 1/2` with `J` the Jordan block has `ρ = 1/2`
  and `‖J + 1/2‖ = 1.207 > 1/2` (computed).
- Negative control (order `0`): in the zero algebra `‖B⁰‖ = 0` while `ρ(B)⁰ = 1`, which is why the
  first headline has order `n + 1`; the second holds at order `0`, since `0 ≤ e^{KT}`.

### 5.2 Von Neumann's criterion on `ℓ²(ℤ)`

`stencilSymbol` is copied verbatim from
[LaxEquivalenceAndFiniteDifferenceSchemes](../LaxEquivalenceAndFiniteDifferenceSchemes/README.md)
§2.1, which owns it: `ρ_a(θ) = ∑_m a_m e^{imθ}`. `stencilApply a u` is `j ↦ ∑_m a_m u(j + m)`.

- **The criterion** (`exists_forall_tsum_le_iff`): if `ρ_b` has no zero on the circle, then for
  every square-summable `v` there is exactly one square-summable `w` with `b w = a v`, and the
  square-summable solutions of `b u^{k+1} = a u^k` satisfy `‖u^k‖² ≤ K ‖u^0‖²` for one `K` and
  all `k` exactly when `|ρ_a| ≤ |ρ_b|` everywhere [Is, Theorem 16.11, p. 375]. Route: the Fourier
  series isometry `ℓ²(ℤ) ≅ L²(0, 2π)` (Mathlib's `AddCircle.fourierBasis`), under which
  `stencilApply a` becomes multiplication by `ρ_a(−θ)` up to the sign convention; `1/ρ_b` is
  continuous, so `b` is invertible on `ℓ²`; the step operator is multiplication by `ρ_a/ρ_b`,
  whose operator norm is its sup, and whose powers are unbounded where `|ρ_a/ρ_b| > 1` on a set
  of positive measure.
  The periodic form, uniform in the number of grid points, is
  LaxEquivalenceAndFiniteDifferenceSchemes §2.3.

*Needs:* Mathlib `Memℓp`, `AddCircle.fourierBasis`, `Finsupp.sum`;
LaxEquivalenceAndFiniteDifferenceSchemes §2.1 (`stencilSymbol`, copied).

**Checks.**
- Upwind `a = (1 − ν)δ₀ + νδ₋₁`, `b = δ₀`: `|ρ_a|² = 1 − 4ν(1 − ν) sin²(θ/2)`, at most `1` exactly
  for `0 ≤ ν ≤ 1`.
- Backward Euler for the heat equation, `b = (1 + 2μ)δ₀ − μδ₁ − μδ₋₁`, `a = δ₀`:
  `ρ_b = 1 + 4μ sin²(θ/2) ≥ 1`, stable for every `μ ≥ 0`.
- Negative control: `b = δ₀ − δ₁` has `ρ_b(0) = 0`, and for `a = δ₀` the old level `v = δ₀` has no
  square-summable next level: `w(j) − w(j + 1) = δ₀(j)` forces `w` to be constant `c` for `j ≤ 0`
  and `c − 1` for `j ≥ 1`.

### 5.3 The θ-method with Dirichlet boundary conditions

- **Stability** (`norm_thetaStep_pow_le_one`): let `A = (d/h²) tridiag(1, −2, 1)` of order `m`,
  with `d ≥ 0`, `h > 0`, `τ ≥ 0` and `θ ≥ 0`. Then `1 − θτA` is invertible, and the step
  matrix `R = (1 − θτA)⁻¹(1 + (1 − θ)τA)` has `‖Rᵏ‖₂ ≤ 1` for all `k` if `θ ≥ 1/2`, or if
  `θ < 1/2` and `dτ(2 − 4θ) ≤ h²` [HV, (6.20) and Table 6.1, p. 105, with the eigenvalue criterion
  (6.19), p. 104]. Route: `A` is symmetric with eigenvalues in `(−4d/h², 0]` by 1.1; `R` is a
  rational function of `A`, so symmetric with eigenvalues `r(τλ)`, `r(z) = (1 + (1 − θ)z)/(1 − θz)`,
  the stability function (OneStepMethodsForODEs §5.1) of the θ-method written as a two-stage
  Runge–Kutta method with Butcher rows `(0, 0)`, `(1 − θ, θ)` and weights `(1 − θ, θ)`;
  `|r(z)| ≤ 1` for `z ≤ 0` when `θ ≥ 1/2`, and for `−4dτ/h² ≤ z ≤ 0` under the step condition;
  then 5.1.

The two cases stay separate: `1/(2 − 4θ)` at `θ = 1/2` is the junk value `0`. The upper bound
`θ ≤ 1` of the source is not needed.

*Needs:* 1.1, 5.1; OneStepMethodsForODEs §5.1; Mathlib `Matrix.IsHermitian.eigenvalues₀`,
`IsStarNormal`.

**Checks.**
- For explicit Euler the sufficient step condition is `dτ/h² ≤ 1/2`. Let `m = 9`, write `μ = dτ/h²`,
  and consider `1 ≤ k ≤ 200`. At `μ = 1/(2 − 4θ)` the largest values of `‖R^k‖` are about `0.951057`,
  `0.975225`, and `0.990016` for `θ = 0`, `1/4`, and `2/5`, respectively. At `μ = 1.05/(2 − 4θ)`
  they are about `13266.1`, `115.102`, and `6.67422`. The step eigenvalues are
  `r(−4μ sin²(jπ/20))` for `j = 1, …, 9`, so the largest positive-power norm is the maximum of
  their absolute values at `k = 1` when this maximum is at most `1`, and its `200`th power otherwise.
- `θ = 1/2, 3/4, 1` with `τ = 100`: every power has norm at most `1` (computed).
- Negative control: `θ < 0` is excluded since `1 − θτA` can be singular; for `θ = −1`, `m = 1`,
  `d = h = 1`, `τ = 1/2`, `1 − θτA = 1 + (1/2)(−2) = 0`.

## Layer 6: the Courant–Friedrichs–Lewy condition

### 6.1 Local schemes

`IsLocalScheme S r` says that the updated value at `i` depends only on the old values at the points
within distance `r` of `i`; no linearity is assumed.

- **The identity** (`isLocalScheme_id`), a proved Check.
- **Numerical domain of dependence** (`IsLocalScheme.iterate`): `k` steps of a scheme of radius `r`
  have radius `kr` [LV, §4.4, p. 68]. Route: induction on `k`.

*Needs:* Mathlib `Function.iterate`.

### 6.2 The CFL condition is necessary

- **Necessity** (`abs_mul_le_of_tendsto`): let schemes of radius `r` be run for `k + 1` steps of
  size `Δt = T/(k + 1)` on the grid `Δx = Δt/μ`. If the value at `x = 0` converges, for every
  smooth initial function `f`, to the exact value `f(−aT)` of the solution of `u_t + a u_x = 0`,
  then `|a| μ ≤ r` [LV, §4.4, pp. 68–69; GKO, §1.3, pp. 23–24]. Route: by 6.1 the computed value
  depends on `f` only on `[−rT/μ, rT/μ]`; if `|a|T > rT/μ`, a smooth bump `f` vanishing there with
  `f(−aT) = 1` gives the same computed values as `f = 0`, and the two limits `1` and `0` differ.
- **Not sufficient** (stated in prose, no Lean name): the centred explicit scheme has radius `1`,
  so it satisfies the CFL condition for every `|ν| ≤ 1`, but it is stable only for `ν = 0`
  ([LaxEquivalenceAndFiniteDifferenceSchemes][lax] §2.5) [LV, §4.4, p. 69].

*Needs:* 6.1; Mathlib `ContDiffBump`, `tendsto_nhds_unique`.

**Checks.**
- Upwind with `ν = μa`: radius `1`, and the condition reads `|ν| ≤ 1`, the stability range of
  LaxEquivalenceAndFiniteDifferenceSchemes §2.5 for `ν ≥ 0`.
- The exact shift uⱼ ↦ uⱼ₋₁ (`ν = 1`) is local of radius `1` and converges for `a μ = 1`:
  the condition holds with equality.
- Negative control (all data): the scheme `S u = 0` is local of radius `0` and converges for the
  single datum `f = 0` for every `a`; the hypothesis quantifies over all smooth `f`, and the bump
  of the route is a smooth datum on which it fails.

## Layer 7: positivity and strong stability preserving time stepping

The forward Euler hypothesis throughout: `v + τF(t, v) ≥ 0` for `t ≥ 0`, `v ≥ 0`, `τ ≥ 0` and
`ατ ≤ 1` [HV, (7.14), p. 123]. The solvability hypothesis for implicit stages: for `v ≥ 0`,
`G t τ v` solves `u = v + τF(t, u)` and is continuous in `(τ, v)`; for the stages of 7.2 it is
moreover the only solution [HV, (7.15), p. 123]. The source's `α > 0` is not needed anywhere: for
`α ≤ 0` the hypothesis holds for every step `τ ≥ 0`, which forces `F(t, v) ≥ 0` for `v ≥ 0`.

### 7.1 Backward Euler

- **Unconditional positivity** (`backwardEuler_nonneg`): under the two hypotheses, `G t τ v ≥ 0`
  for all `τ ≥ 0` and `v ≥ 0` [HV, Lemma I.7.4, p. 123]. Route: by continuity it suffices to take
  `v > 0`; if `G t τ v` first loses positivity at `τ₀` in component `i`, then
  `0 = v_i + τ₀ F_i(t, u) > 0`, since `F_i(t, u) ≥ 0` at a nonnegative `u` with u_i = 0, by
  the forward Euler hypothesis at a small step. Uniqueness of the solution is not used.

*Needs:* Mathlib `ContinuousOn`, the intermediate value theorem on `[0, τ]`.

### 7.2 Shu–Osher forms

A Shu–Osher form has stages `v₀ = wₙ` and
`vᵢ = ∑_{j<i} (p_ij v_j + τ q_ij F(t + c_j τ, v_j)) + τ q_i F(t + c_i τ, v_i)`
with `∑_{j<i} p_ij = 1` and nonnegative coefficients [HV, (4.9), p. 189].

- **Explicit forms** (`shuOsher_explicit_nonneg`): if `q_i = 0` and `ατ q_ij ≤ p_ij`, every stage
  is nonnegative [HV, (4.10), p. 189, and Theorem II.4.6, p. 190]. Route: `vᵢ` is a nonnegative
  combination of the forward Euler steps v_j + (τ q_ij/p_ij) F(v_j), each with step
  `α τ q_ij/p_ij ≤ 1`; for `α > 0` the terms with `p_ij = 0` have `τ q_ij = 0`, and for `α ≤ 0`
  every term is nonnegative. The consistency condition `∑_{j<i} p_ij = 1` is not needed.
- **Diagonally implicit forms** (`shuOsher_nonneg`): with `q_i ≥ 0` and the solvability hypothesis
  as in 7.1, the same conclusion [HV, Theorem II.4.6, p. 190, for the form (4.11)]. Route: the
  explicit part is nonnegative as above, and by uniqueness the stage is the backward Euler step
  of 7.1 from it with step `τ q_i`.

The coefficients correspond to those of the Shu–Osher forms of
[NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
§3.1 as follows: its stage `i + 1` is the stage `i + 1` here, its `α i j` and `β i j` are
`p_(i+1) j` and `q_(i+1) j`, its step `h` is `τ`, its forward Euler step is `1/α` (for `α > 0`),
and its coefficient `r` may be taken to be `ατ`, so that its condition `r β i j ≤ α i j` with
`h ≤ r/α` is `ατ q_ij ≤ p_ij`.

*Needs:* 7.1; Mathlib `Finset.sum_nonneg`, induction on `Fin (s + 1)`.

### 7.3 Convex functionals

- **Strong stability preservation for time-dependent fields** (`shuOsher_explicit_le`): if
  forward Euler steps do not increase a convex `Φ` for `t ≥ 0`, `τ ≥ 0` and `ατ ≤ 1`, the stages
  of an explicit Shu–Osher form with `ατ q_ij ≤ p_ij`, the field evaluated at the stage times
  `t + c_j τ`, satisfy `Φ(vᵢ) ≤ Φ(v₀)` [GST, §2.2, (2.9) and Lemma 2.1, p. 92, for a norm and an
  autonomous field; LV, (10.17)–(10.18), p. 195, for two stages and total variation]. For an
  autonomous field and `α > 0` this is the Shu–Osher theorem of
  NonlinearStabilityOfTimeSteppingSchemes §3.1, which owns that case, under the correspondence of
  7.2; the targets here are the dependence on time and the case `α ≤ 0`, in which a term with
  `p_ij = 0 < q_ij` is admitted. Route: as in 7.2 with Jensen's inequality in place of
  positivity, by strong induction on `i`; here `∑_{j<i} p_ij = 1` is used. For `α ≤ 0` each
  `τ q_ij F(v_j)` with `p_ij = 0` is a direction along which `Φ` does not increase from v_j,
  hence from every point (`Φ` is convex and finite), and the convex combination of the other
  terms is treated as before.

*Needs:* 7.2; Mathlib `ConvexOn.map_sum_le` (Jensen's inequality).

**Checks.**
- SSPRK2, `v₁ = v₀ + τF(v₀)`, `v₂ = ½v₀ + ½(v₁ + τF(v₁))`: the coefficients `p = (1; ½, ½)` and
  `q = (1; 0, ½)` give `min p/q = 1`, the step restriction of forward Euler.
- SSPRK3 in Shu–Osher form has `min p/q = 1` and stability polynomial `1 + z + z²/2 + z³/6`, the
  stability function of an explicit three-stage method of order three (OneStepMethodsForODEs §5.1).
  With `F(v) = −αv`, positivity holds at `τα = 1` and fails at `τα = 1.01` (first stage
  `−0.01`) (computed).
- Negative control (`p_ij = 0`): a stage `v₂ = v₁ + τF(v₀)` has `p₂₀ = 0 < ατ q₂₀` for every
  `τ > 0` and is excluded, as it must be: for `F(v) = −αv`, `v₀ = 1` and `ατ = 1` the first stage is
  `v₁ = 0` and then `v₂ = −1`.
- `α = 0`, where `p₂₀ = 0 < q₂₀` is admitted: on `ℝ` with `F = −1` and `Φ(v) = v` every forward
  Euler step decreases `Φ`, and the stages `v₁ = v₀ + τF(v₀)`, `v₂ = v₁ + τF(v₀)` have
  `Φ(v₂) = v₀ − 2τ ≤ Φ(v₀)` for every `τ ≥ 0`.
- The total variation `Φ(u) = ∑ |u_{j+1} − u_j|` is convex, and the two-stage scheme of LeVeque is
  SSPRK2.

## Layer 8: monotone schemes and viscosity solutions

### 8.1 Viscosity solutions on a set

The equation is `F(x, u, Du, D²u) = 0` on a set `K`, with `F` nonincreasing in the Hessian
(degenerate elliptic in the convention of Crandall, Ishii and Lions, `F = −Δu − f` for Poisson's
equation); boundary conditions are incorporated in `F` at the points of `K` that are boundary
points, in the generalized sense of [NSZ, Definition 2.53, p. 172, and p. 181].
`IsViscositySubsolutionOn F K u` says that at every `x₀ ∈ K` where `u − φ` has a local maximum
relative to `K` for a smooth `φ`, `F(x₀, u(x₀), Dφ(x₀), D²φ(x₀)) ≤ 0`;
`IsViscositySupersolutionOn F K u` is the same with minima and `≥ 0` [NSZ, Definition 2.43,
p. 167, and Definition 2.53, p. 172]. NSZ take `F` nondecreasing in the Hessian, with
subsolutions satisfying `F ≥ 0` (Definition 2.10, p. 153), so their `F` is the negative of the one
here. `upperRelaxedLimit u K` and `lowerRelaxedLimit u K` are `limsup` and `liminf` of `u_h(y)` as
`h ↓ 0` and `y → x` in `K` (`Filter.limsup`).

These are second-order and relative to `K`. The first-order predicates of
[HamiltonJacobiAndConservationLaws](../HamiltonJacobiAndConservationLaws/README.md) §4.1 and its
half-relaxed limits for first-order equations (§4.2) are not redefined; they are tested on open
sets with `C¹` functions, and this roadmap neither consumes them nor relates the two.

**Checks.**
- On `K = (−1, 1)`, `u(x) = −|x|` is a supersolution of `−u'' = 0` (no smooth `φ` touches it from
  below at `0`, and `u'' = 0` elsewhere) and not a subsolution: `φ = −x²` makes `u − φ` have a
  local maximum at `0`, where `−φ''(0) = 2 > 0`. With the sign convention of NSZ for subsolutions
  the roles would be exchanged.
- `u(x) = x²` is a classical, hence viscosity, solution of `−u'' + 2 = 0` on every open `K`; on
  `K = [0, 1]` it is not a subsolution: `φ(x) = x − x²` makes `u − φ = 2x² − x` have a local
  maximum at `0` relative to `K`, with `−φ''(0) + 2 = 4 > 0`, which is why boundary conditions
  enter `F`.

*Needs:* Mathlib `IsLocalMaxOn`, `IsLocalMinOn`, `ContDiff`, `fderiv`, `Filter.limsup`,
`Filter.liminf`.

### 8.2 Half-relaxed limits

The scheme `S h x r w` takes `h > 0`, `x ∈ K`, a value `r` and a function `w`. Hypotheses:
- **monotonicity**: `S h x r w ≤ S h x r v` whenever `v ≤ w` on `K`;
- **Lipschitz in the value**: for each `h > 0` and `w` there is `L` with
  `|S h x r w − S h x r' w| ≤ L |r − r'|` for all `x ∈ K` (for the three-point scheme below
  `L = 2/h²`);
- **stability**: for small `h`, `S h x (u_h x) u_h = 0` on `K` and `|u_h| ≤ C` on `K`;
- **consistency**, with lower and upper operators `Flow ≤ Fup`: for smooth `φ` and `x ∈ K`, every
  `c < Flow(x, φ(x), Dφ(x), D²φ(x))` is eventually below `S(h, y, φ(y) + ξ, φ + ξ)`, and every
  `c > Fup(…)` eventually above it, as `h ↓ 0`, `y → x` in `K` and `ξ → 0`.

The consistency limit is written without normalizing `S` by a power of `h`; a normalized scheme
is covered by replacing `S` by its normalization, which monotonicity and the solution equation do
not see. The `u_h` are functions on `K`, not on a finite grid, so `u_h − φ` need not attain its
supremum; the Lipschitz hypothesis lets approximate maxima take its place. NSZ state consistency
[NSZ, Definition 3.1, p. 181] with the envelopes `F_*` and `F^*` [NSZ, Remark 3.2, p. 182, and
Definition 2.47, p. 168], which are `Flow` and `Fup` here; their stability (Definition 3.3,
p. 182) and monotonicity (Definition 3.5, p. 183) have a different form from the hypotheses here.

- **The half-relaxed limits** (`isViscositySubsolutionOn_upperRelaxedLimit`): under these
  hypotheses on a compact `K`, the upper and lower half-relaxed limits are bounded on `K`, upper
  and lower semicontinuous on `K`, a subsolution of `Flow` and a supersolution of `Fup`
  [NSZ, proof of Theorem 3.7, pp. 183–184, on finite grids]. Route: at a local maximum of
  `ū − φ` relative to `K`, make it a strict global maximum relative to `K` with `φ(x₀) = ū(x₀)`
  (add `|x − x₀|⁴`, a constant, and a smooth bump that is large away from `x₀`, using
  `|uₕ| ≤ C`). Let `ξₕ = sup_K (uₕ − φ)` and pick `yₕ` in `K` with
  `uₕ(yₕ) − φ(yₕ) ≥ ξₕ − δₕ`, where `Lₕ δₕ ≤ h`. Along a subsequence `yₕ → x₀` and
  `ξₕ → 0`. Since `uₕ ≤ φ + ξₕ` on `K`, monotonicity and the Lipschitz bound give
  `S(h, yₕ, φ(yₕ) + ξₕ, φ + ξₕ) ≤ S(h, yₕ, uₕ(yₕ), uₕ) + Lₕ δₕ ≤ h`, and lower
  consistency gives `Flow(x₀, ū(x₀), Dφ(x₀), D²φ(x₀)) ≤ 0`.

*Needs:* 8.1; Mathlib `IsCompact.tendsto_subseq`, `ContDiffBump`, `UpperSemicontinuousOn`,
`LowerSemicontinuousOn`.

### 8.3 Convergence

- **The Barles–Souganidis theorem** (`tendstoUniformlyOn_of_monotone_stable_consistent`): if in
  addition bounded upper semicontinuous subsolutions of `Flow` lie below bounded lower
  semicontinuous supersolutions of `Fup` on `K`, the `u_h` converge uniformly on `K` to a
  continuous function that is a subsolution of `Flow` and a supersolution of `Fup`
  [NSZ, Theorem 3.7, p. 183, with the comparison of Definition 2.49, p. 169; BS, Theorem 2.1, as
  cited there]. Route: comparison gives `ū ≤ u̲`, and `u̲ ≤ ū` holds by
  definition, so they are equal and continuous; equality of the half-relaxed limits on the
  compact `K` is uniform convergence.

*Needs:* 8.2; Mathlib `TendstoUniformlyOn`, `IsCompact.elim_finite_subcover`.

**Checks.**
- The monotone three-point scheme for `−u'' = f` on `[0, 1]`,
  `S h x r w = (2r − w(x + h) − w(x − h))/h² − f(x)` at interior points, is nonincreasing in `w`,
  Lipschitz in `r` with constant `2/h²`, and consistent there with `Flow = Fup = −u'' − f`.
- Negative control (monotonicity): the fourth-order scheme
  `(w(x+2h) − 16w(x+h) + 30r − 16w(x−h) + w(x−2h))/(12h²) − f(x)` for `−u'' = f` is increasing in
  `w(x ± 2h)`, so it is not monotone.
- `K = ∅`: every statement is vacuous, and uniform convergence on `∅` holds.

## Downstream consumers

- Stability of methods of lines for parabolic and hyperbolic problems consumes the logarithmic
  norm (Layer 4), the Kreiss theorem (Layer 3) and the normal-matrix criteria (§5.1).
- Iterative solvers and multigrid for elliptic problems consume the five-point matrix, its
  eigenpairs and condition number (§§1.1–1.3).
- Finite difference and finite volume schemes for conservation laws consume the CFL condition
  (Layer 6) and strong stability preservation (Layer 7).
- Numerical methods for fully nonlinear elliptic equations (Monge–Ampère, Hamilton–Jacobi–Bellman)
  consume the Barles–Souganidis theorem (Layer 8).
- Transient growth and nonnormal dynamics consume the pseudospectra (Layer 2) and the Kreiss
  constants (Layer 3).

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns pseudospectra, Kreiss constants and the Kreiss matrix
theorem, logarithmic norms, the stability of normal step matrices, von Neumann's criterion on
`ℓ²(ℤ)`, the θ-method with Dirichlet boundary conditions, the discrete Laplacian with its M-matrix
property and the convergence of the five-point scheme, the CFL condition, positivity and strong
stability preservation of Shu–Osher forms for time-dependent fields and for `α ≤ 0`, and the
Barles–Souganidis theorem.

Inputs, not restated:
- Mathlib: operator norms, `spectrum` and its compactness, `spectralRadius`,
  `LinearMap.singularValues`, Hermitian eigenvalues, the continuous functional calculus of normal
  matrices, `NormedSpace.exp`, `Memℓp`, the Fourier basis, Taylor's theorem, the maximum modulus
  principle, `Filter.limsup`, `IsLocalMaxOn`.
- Tau Ceti: `TauCeti.conditionNumber`.
- [LaxEquivalenceAndFiniteDifferenceSchemes][lax]: the Lax equivalence theorem (Layer 1), the
  stencil symbol (§2.1, copied verbatim), the norm of powers on periodic grids (§2.2), the periodic
  von Neumann criterion (§2.3), the periodic weighted heat scheme (§2.4) and the three transport
  schemes (§2.5).
- [RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md): the Neumann
  series criterion (§1.3), irreducible diagonal dominance (§3.1, copied verbatim) and the Jacobi
  spectral radius under it (§3.2).
- [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md): the Bauer–Fike theorem
  and its residual form (§3.1).
- [OneStepMethodsForODEs](../OneStepMethodsForODEs/README.md) §5: the stability function of a
  Runge–Kutta method.
- [MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
  (Conventions): the spectral radius, condition number, inverse and order conventions, copied
  verbatim.

Left to other roadmaps or outside the family:
- the Lax–Richtmyer equivalence theorem and periodic Fourier stability
  ([LaxEquivalenceAndFiniteDifferenceSchemes][lax]);
- two-point boundary value problems in one dimension, and the classical advection schemes with
  their `ℓ^p` contractivity;
- von Neumann's inequality for rational functions of operators with nonpositive numerical range
  and positivity of linear systems with nonnegative off-diagonal part;
- the Ritt resolvent condition and the Tadmor–Ritt power bound
  ([BanachAlgebras](../BanachAlgebras/README.md) §2.2), which differs from the Kreiss condition
  by the denominator `|z − 1|`;
- the CFL condition as the sufficient condition for the `L²` stability of Friedrichs' scheme for
  symmetric hyperbolic systems
  ([SymmetricHyperbolicSystems](../SymmetricHyperbolicSystems/README.md) §4.2); this roadmap owns
  only its necessity for convergence;
- monotone, `ℓ¹`-contractive and total variation diminishing conservative schemes and the
  Lax–Friedrichs scheme under the CFL condition (FiniteVolumeSchemesAndHyperbolicSystems,
  Layer 3); Layer 7 supplies the time stepping that keeps such semi-discrete properties;
- first-order viscosity solutions, their stability and half-relaxed limits
  ([HamiltonJacobiAndConservationLaws](../HamiltonJacobiAndConservationLaws/README.md) Layer 4);
- Shu–Osher forms as a structure, their coefficient and the Shu–Osher theorem for autonomous
  fields ([NonlinearStabilityOfTimeSteppingSchemes][nss] §3.1), with the barrier on the
  coefficient (§3.2); §7.3 here is the extension to time-dependent fields and to `α ≤ 0`, proved by
  the same convex decomposition and not consuming §3.1.

## Exact supplier contracts

### From Mathlib

- `Matrix.toEuclideanCLM`, `Matrix.l2_opNorm_toEuclideanCLM`, `Matrix.toLpLin`,
  `Matrix.kronecker`, `Matrix.IsIrreducible`, `Matrix.PosDef`, the scoped
  `Matrix.Norms.L2Operator`.
- `spectrum`, `spectrum.isCompact`, `spectralRadius`, `IsStarNormal.spectralRadius_eq_nnNorm`,
  `Ring.inverse`, `Module.End.maxGenEigenspace`, `Module.End.eigenspace`.
- `LinearMap.singularValues`, `LinearMap.singularValues_antitone`,
  `Matrix.IsHermitian.eigenvalues₀`, `Matrix.isHermitian_add_transpose_self`.
- `norm_cfc_le`, `CFC.complex_exp_eq_normedSpace_exp`, `exists_dual_vector`,
  `Module.End.hasEigenvalue_iff_mem_spectrum`.
- `NormedSpace.exp`, `Memℓp`, `AddCircle.fourierBasis`, `taylor_mean_remainder_lagrange`,
  `Complex.norm_le_of_forall_mem_frontier_norm_le`, `connectedComponentIn`.
- `Filter.limsup`, `Filter.liminf`, `IsLocalMaxOn`, `IsLocalMinOn`, `ContDiff`, `ContDiffBump`,
  `TendstoUniformlyOn`, `ConvexOn.map_sum_le`.

### From Tau Ceti

- `TauCeti.conditionNumber` (`0` at non-units).
- `TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded` and
  `TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded_apply`, for the convention on
  semigroups only; no target consumes them.

### From [LaxEquivalenceAndFiniteDifferenceSchemes][lax]

- §2.1: the stencil symbol, copied verbatim as `stencilSymbol`.
- §2.3: the periodic von Neumann criterion, named in the route of §5.2 as the periodic form of its
  criterion.
- §2.5: the stability ranges of the upwind, Lax–Wendroff and centred schemes, used in the Check
  of §6.2 and in its bullet on the insufficiency of the CFL condition.

### From [RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md)

- §1.3: for nonnegative `B`, `ρ(B) < 1` exactly when `1 − B` is invertible with nonnegative
  inverse.
- §3.1: `IsIrreduciblyDiagDominant`, copied verbatim.
- §3.2: the Jacobi matrix of an irreducibly diagonally dominant matrix has spectral radius below
  `1`.

### From [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md)

- §3.1: the Bauer–Fike theorem for an eigenvector basis `V : ℓ^p(ι) ≃L E`, in the residual form.

### From [OneStepMethodsForODEs](../OneStepMethodsForODEs/README.md)

- §5.1: the stability function `R(z) = 1 + z bᵀ(1 − zA)⁻¹𝟙`, named in the route of §5.3 and used
  in the Check of §7.3.

### From [MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)

- Conventions: the spectral radius of a real matrix, the condition number, inverses and the
  entrywise order, copied verbatim.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Kreiss theory for initial boundary value problems**: the Gustafsson–Kreiss–Sundström theory,
  the Laplace transform method and summation-by-parts operators [GKO, Chapters 11–13].
- **Maximum-norm stability**: Thomée's theorem on `ℓ^∞` stability of explicit schemes, and
  stability in `ℓ^p` for `p ≠ 2`.
- **Pseudospectra of Toeplitz operators and of families**: the Reichel–Trefethen limit of
  pseudospectra of banded Toeplitz matrices, and the transient effects of [TE, Part IV] beyond
  the Kreiss theorem.
- **Matrix-valued symbols**: amplification matrices for systems and multistep schemes, and
  Kreiss's theorem for families of amplification matrices.
- **Rates of convergence for monotone schemes**: the Krylov and Barles–Jakobsen error estimates for
  Hamilton–Jacobi–Bellman equations.
- **SSP optimality**: optimal SSP coefficients and order barriers of explicit SSP methods beyond
  the barrier of [NonlinearStabilityOfTimeSteppingSchemes][nss] §3.2.

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, module `NASC/FiniteDifferences.lean`, proves the following without `sorry`,
in its own grid conventions:
- §1.1: the eigenpairs of the tridiagonal Toeplitz matrix (NASC.tridiagonalToeplitz_mulVec_sine);
- §1.4: nonpositivity of a grid function with nonnegative five-point Laplacian and nonpositive
  boundary values (NASC.fivePoint_nonpos_of_boundary_nonpos);
- §1.5: the comparison step of the error bound, from a defect bound to the constant `1/96`
  (NASC.fivePoint_error_le_of_defect);
- §5.3: the power bound of the θ-method for `θ ≤ 1` and `d, τ > 0`
  (NASC.norm_heatThetaMatrix_pow_le_one);
- §6.2: the CFL condition for local schemes of radius one (NASC.cfl_of_threePoint_convergence);
- §7.2: positivity of explicit Shu–Osher forms (NASC.shuOsher_nonneg).

The same module states the Kreiss matrix theorem with `sorry`, and `NASC/ViscositySolutions.lean`
states the convergence of monotone schemes with `sorry`. The modules are a cited source, not the
specification.

## References

- [BS] G. Barles and P. E. Souganidis, *Convergence of approximation schemes for fully nonlinear
  second order equations*, Asymptotic Analysis 4 (1991), 271–283,
  [doi:10.3233/ASY-1991-4305](https://doi.org/10.3233/ASY-1991-4305).
- [BöS] S. Bögli and P. Siegl, *Remarks on the convergence of pseudospectra*,
  [arXiv:1408.3431](https://arxiv.org/abs/1408.3431).
- [GKO] B. Gustafsson, H.-O. Kreiss and J. Oliger, *Time-Dependent Problems and Difference
  Methods*, 2nd ed., Wiley, 2013.
- [GST] S. Gottlieb, C.-W. Shu and E. Tadmor, *Strong stability-preserving high-order time
  discretization methods*, SIAM Review 43 (2001), 89–112,
  [doi:10.1137/S003614450036757X](https://doi.org/10.1137/S003614450036757X); authors' copy
  <https://www.cfm.brown.edu/people/sg/SSPsiamreview.pdf>.
- [Ha] W. Hackbusch, *Iterative Solution of Large Sparse Systems of Equations*, 2nd ed., Springer,
  2016.
- [HV] W. Hundsdorfer and J. Verwer, *Numerical Solution of Time-Dependent
  Advection-Diffusion-Reaction Equations*, Springer, 2003.
- [Is] A. Iserles, *A First Course in the Numerical Analysis of Differential Equations*, 2nd ed.,
  Cambridge University Press, 2008.
- [LV] R. J. LeVeque, *Finite Volume Methods for Hyperbolic Problems*, Cambridge University Press,
  2002.
- [NSZ] M. Neilan, A. J. Salgado and W. Zhang, *Numerical analysis of strongly nonlinear PDEs*,
  Acta Numerica 26 (2017), 137–303.
- [QSS] A. Quarteroni, R. Sacco and F. Saleri, *Numerical Mathematics*, 2nd ed., Springer, 2007.
- [SB] J. Stoer and R. Bulirsch, *Introduction to Numerical Analysis*, 3rd ed., Springer, 2002.
- [TE] L. N. Trefethen and M. Embree, *Spectra and Pseudospectra*, Princeton University Press,
  2005.

[lax]: ../LaxEquivalenceAndFiniteDifferenceSchemes/README.md
[nss]: ../NonlinearStabilityOfTimeSteppingSchemes/README.md
