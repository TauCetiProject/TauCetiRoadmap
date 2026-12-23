# Roadmap: backward error analysis of matrix algorithms

**Summary.** This roadmap proves that the basic algorithms of dense numerical linear algebra,
run in floating-point arithmetic, compute the exact answer to a slightly perturbed problem, and
supplies the perturbation theory that turns such statements into error bounds. It builds:
- Skeel's componentwise condition numbers of a linear system, the condition number of matrix
  inversion, Wedin's perturbation theorem for least squares problems, and Wedin's theorem on the
  rotation of singular subspaces;
- the backward error of an inner product, of a residual c − Σ aᵢbᵢ and of matrix–vector and
  matrix products computed with the additions in any order, and the sharper bound n·u for
  rounding to nearest;
- the backward error of forward and back substitution, with bounds that depend on the row;
- LU and Cholesky factorization and the solution of linear systems with them, including a
  corrected constant for the solve, the role of the growth factor, and Demmel's criteria for
  the success or failure of Cholesky factorization;
- rank-one updates, reflectors and rotations applied with computed data, the accumulation of
  errors over a sequence of orthogonal steps, and the backward stability of Householder QR;
- one step of iterative refinement in mixed precision and its limiting accuracy;
- the backward stability of the reduction to Hessenberg form and of symmetric diagonalization
  by orthogonal similarities, with the eigenvalue errors that follow by Weyl's inequality.

The roadmap is a synthesis of Higham's *Accuracy and Stability of Numerical Algorithms*,
Demmel's *Applied Numerical Linear Algebra*, Trefethen and Bau's *Numerical Linear Algebra*,
Stewart and Sun's *Matrix Perturbation Theory*, the survey of mixed precision algorithms by
Higham and Mary and the *Handbook of Floating-Point Arithmetic* (see
[References](#references)); it follows none of them section by section. Headlines that restate a
source result cite a theorem, equation or section with its printed page; corollaries and
adaptations carry a proof route.

The floating-point model comes from the numerical-analysis roadmap
[FloatingPointArithmetic](../FloatingPointArithmetic/README.md): the format-free standard model, the
factors γₙ and summation trees. The exact algorithms come from
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
(LU, pivoting, growth factors, reflectors, least squares) and DenseEigenvalueAlgorithms (Hessenberg
reduction and the shifted QR iteration), and the relative condition number of a map with Rice's
formula from MatrixFunctionsAndMatrixEquations; in return this roadmap states what happens to those
algorithms under rounding.
[ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md)
supplies the normwise perturbation bound for linear systems and the Oettli–Prager theorem,
which this roadmap uses to measure and to refute backward errors;
[SpectralSubspacePerturbation](../OperatorTheory/SpectralSubspacePerturbation/README.md) supplies
singular subspaces and their Gram-based perturbation bound, which Wedin's theorem
sharpens.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the other headlines are targets of the
same standing, stated in prose.

Suggested home: `TauCeti/Numerics/BackwardError/`.

## How to read the build

Layer 1 is exact perturbation theory: nothing in it rounds. Layer 2 is the core of the rounding
analysis. Its first statement, the backward error of a residual c − Σ aᵢbᵢ evaluated on any
summation tree, is used by every subsequent algorithm: inner and matrix products (§2.2),
substitution (§2.3), and the entries of the LU and Cholesky factors (Layer 3). Layer 4 starts again
from the inner product of §2.2 for the rank-one update x − a(bᵀx), the kernel of every reflector,
and accumulates one-sided orthogonal steps. Layer 5 combines a residual bound with an arbitrary
solver and uses only §1.1 for its interpretation. Layer 6 is the two-sided version of Layer 4.

The dependencies: §1.2 consumes the relative condition number; §2.2 and §2.3 use §2.1; the
forward error of §2.3 uses §1.1; §3.1 uses §§2.1 and 2.3; §3.2 uses §§2.1, 2.3 and 3.1; §4.1 uses
§2.2; §4.2 uses §4.1; Layer 5 uses §2.2 for its residual model only through the hypothesis;
§6.1 uses §4.1; §6.2 and §6.3 use §6.1.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace `TauCeti`. `Suggested.lean` states the
  prototypes in the namespace `TauCetiRoadmap.BackwardErrorAnalysisOfMatrixAlgorithms`.
- **Arithmetic model.** The standard model is the one of
  [FloatingPointArithmetic](../FloatingPointArithmetic/README.md) §3.2 and Layer 5: an arbitrary
  `rnd`, and `HasRelativeError` u (exact) (computed) at each operation an algorithm performs. An
  algorithm is a predicate on its computed quantities that records the operations and their model
  hypotheses (`IsComputedDot`, `IsComputedResidual`, `IsRoundedLU`, …), never a function: the
  statements hold for every rounding function and every evaluation order that satisfy the predicate.
  `roundingGamma` u k = ku/(1 − ku) is used only under ku < 1, the hypothesis being stated for each
  index that occurs. Rounding-error statements are about real matrices, as in the sources; complex
  arithmetic is in Beyond.
- **Evaluation orders.** An inner sum is evaluated on a `SumTree` whose `leaves` are a
  permutation of all terms; the residual c − Σ aᵢbᵢ is the tree evaluation of the terms
  `residualTerms`, c and the negated rounded products, so that the right-hand side may be added
  at any point of the sum.
- **Matrices and indices** follow MatrixFactorizationsAndSparseElimination (Conventions): matrices
  `Matrix (Fin m) (Fin n)` with zero-based indices, so row i of a triangular system has i
  earlier unknowns, and the bounds γ_(i+1), γᵢ, γ_(n−i) of §2.3 are the γ_i, γ_(i−1),
  γ_(n−i+1) of the one-based sources. Entrywise absolute values are `|x|` for vectors and
  `A.map abs` for matrices; entrywise inequalities are stated entry by entry.
- **Norms.** Vectors in Fin n → ℝ carry Mathlib's sup norm, the ∞-norm of the sources; the
  Euclidean norm of a vector is the norm of `WithLp.toLp` 2 x. Matrix norms are Mathlib's scoped
  instances opened in each statement: `Matrix.Norms.Operator` (the ∞-operator norm, the largest
  absolute row sum; the 1-norm is that of the transpose), `Matrix.Norms.L2Operator` (spectral)
  and `Matrix.Norms.Frobenius`. The condition number of a square matrix is
  `TauCeti.conditionNumber`; that of an m × n matrix of rank n is `condTwo`, the ratio of its
  largest and smallest singular values.
- **Inverses.** Every `⁻¹` of a matrix appears under a unit hypothesis or a hypothesis that
  implies one (θ < 1 in Layer 5); the junk value of a singular inverse is never used.
- **Possibly infinite quantities.** The componentwise condition number and the relative
  condition number are in ℝ≥0∞, as limits superior of suprema that can be infinite away from 0.
- **Locators** are [H], [D], [TB], [SS], [HM], [M] with a theorem, equation or section and a
  printed page, in the editions under [References](#references); [H] is the first edition of
  1996, whose theorem numbers, pages and constants are the ones cited. A *route* is a proof
  sketch for a corollary or an adaptation.
- **Indices in prose.** A compound subscript or exponent is written in parentheses: γ_(n+1) is
  the factor γ for the index n + 1, and (1 + ζ)^N is a power.

## Layer 1: perturbation theory

### 1.1 Skeel's condition numbers

Sources: [H, Theorem 7.4, (7.9)–(7.10), p. 135; (7.11)–(7.13), p. 136]; [HM, §6, p. 369].

- **Definitions** (`skeelCond`, `skeelCondMat`, `componentwiseSensitivity`, `componentwiseCond`).
  cond(A, x) = ‖ |A⁻¹||A||x| ‖∞ / ‖x‖∞ and cond(A) = ‖ |A⁻¹||A| ‖∞. For tolerances E ≥ 0,
  f ≥ 0, the sensitivity at ε is the supremum, in ℝ≥0∞, of ‖Δx‖∞ / (ε‖x‖∞) over all
  (A + ΔA)(x + Δx) = Ax + Δb with |ΔA| ≤ εE and |Δb| ≤ εf; the componentwise condition number
  cond_(E,f)(A, x) is its limit superior as ε → 0⁺.
- **Componentwise forward error bound** (`norm_sub_le_of_componentwise`). If A is invertible,
  Ax = b, (A + ΔA)y = b + Δb, |ΔA| ≤ εE, |Δb| ≤ εf and ε‖ |A⁻¹|E ‖∞ < 1, then
  ‖x − y‖∞ ≤ ε/(1 − ε‖ |A⁻¹|E ‖∞) · ‖ |A⁻¹|E|x| + |A⁻¹|f ‖∞ [H, Theorem 7.4, (7.9), p. 135].
  This is the componentwise analogue of ConditioningAndPerturbation §1.1.
- **The forward error bound in an absolute norm** (stated in prose, no Lean name). The same bound
  holds for every absolute norm on ℝⁿ (one with ‖ |v| ‖ = ‖v‖) and the operator norm it induces,
  as in the source; the Lean statement is the ∞-norm case. Route: y − x = A⁻¹(Δb − ΔAy) gives
  |x − y| ≤ ε|A⁻¹|(E|x| + f) + ε|A⁻¹|E|x − y| entrywise, and an absolute norm is monotone on
  nonnegative vectors.
- **The componentwise condition number** (`componentwiseCond_eq`). For invertible A the
  sensitivity converges as ε → 0⁺ and cond_(E,f)(A, x) = ‖ |A⁻¹|E|x| + |A⁻¹|f ‖∞ / ‖x‖∞
  [H, (7.10), p. 135]. Route: the upper bound is the forward error bound; the lower bound is the
  first-order attainment in the proof of [H, Theorem 7.4], with ΔA = −εD₁ED₂ and Δb = εD₁f for
  sign matrices D₁ = diag(sign (A⁻¹)ₖⱼ), D₂ = diag(sign xⱼ) at a row k of maximal value.
- **Skeel's condition number and the componentwise one** (`skeelCond_le_componentwiseCond`).
  For E = |A| and f = |b|, cond(A, x) ≤ cond_(|A|,|b|)(A, x) ≤ 2 cond(A, x) [H, p. 136].
  Route: |A⁻¹||b| ≤ |A⁻¹||A||x|.
- **Comparison with the normwise condition number** (`skeelCond_le_skeelCondMat_le`). For
  invertible A, cond(A, x) ≤ cond(A) ≤ κ∞(A) [H, (7.11), p. 136; HM, p. 369].
- **Invariance under row scaling** (`skeelCond_diagonal_mul`). For invertible A and a nonsingular
  diagonal D, cond(DA, x) = cond(A, x) and cond(DA) = cond(A) [H, p. 136].
- **Optimal row scaling** (`isLeast_conditionNumber_diagonal_mul`). For invertible A, cond(A) is
  the least value of κ∞(DA) over nonsingular diagonal D, attained when DA has rows of unit 1-norm
  [H, (7.12), p. 136]. Route: κ∞(DA) ≥ ‖ |A⁻¹D⁻¹||DA| ‖∞ = cond(A), with equality at that D.

**Checks.**

- For a random 3 × 3 system, the perturbation of the attainment route at ε = 10⁻⁷ gives the
  relative change 8.08185 against the formula 8.08186, and cond(A, x) = 5.735 lies between
  half and all of it.
- In 2000 random cases with n ≤ 5: cond(A, x) ≤ cond(A) ≤ κ∞(A), both Skeel numbers are
  unchanged by random row scalings, κ∞(D_R A) = cond(A) for D_R the inverse row sums of |A|, and
  κ∞(DA) − cond(A) ≥ −2 · 10⁻¹⁶ for the random D.
- Explicit instance: A = [[2, 1], [1, 1]], A⁻¹ = [[1, −1], [−1, 2]], |A⁻¹||A| = [[3, 2], [4, 3]]
  and x = (1, 0) give cond(A, x) = 4, cond(A) = 7 and κ∞(A) = 3 · 3 = 9; with b = Ax = (2, 1),
  cond_(|A|,|b|)(A, x) = ‖(3, 4) + (3, 4)‖∞ = 8 = 2 cond(A, x), the upper bound attained; for
  D = diag(1/3, 1/2), the inverse row sums of |A|, κ∞(DA) = 1 · 7 = cond(A).
- Negative control for the invertibility hypothesis: at the singular A = diag(1, 0), with
  Mathlib's inverse 0, the forward error bound fails: ΔA = 0, Δb = 0, E = 0, f = 0, x = (1, 0)
  and y = (1, 1) satisfy every other hypothesis (Ax = Ay = (1, 0)), and the bound reads
  1 ≤ 0. The componentwise condition number at x = (1, 0) is ⊤, since Δx = (0, t) is admissible
  for every t, against the formula's 0, so `componentwiseCond_eq` and the upper bound of
  `skeelCond_le_componentwiseCond` fail too. The comparison, row-scaling and optimal row-scaling
  claims hold there with the junk value 0 on both sides, since DA is singular for every D.

*Needs:* Mathlib `Matrix.diagonal`, the scoped norm `Matrix.Norms.Operator`, `limsup`,
`ENNReal.ofReal`; Tau Ceti `TauCeti.conditionNumber`; for the normwise reading,
[ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) §1.1.

### 1.2 The condition number of matrix inversion

- **The condition number of inversion** (`relativeCondition_inv`). For an invertible real or
  complex matrix and the spectral norm, the relative condition number of X ↦ X⁻¹ at A is κ₂(A).
  Route: Rice's formula of MatrixFunctionsAndMatrixEquations §3.2, stated there over ℝ or ℂ, with
  the derivative E ↦ −A⁻¹EA⁻¹ of Mathlib's `hasFDerivAt_ringInverse`, whose norm is ‖A⁻¹‖₂²,
  attained at the rank-one E = uvᴴ built from the singular vectors of A for its smallest singular
  value (real for real A). The relative condition number is the copy of `relativeCondition`.

**Checks.**

- For a random complex 3 × 3 matrix, the rank-one perturbation of size 10⁻⁷‖A‖₂ changes A⁻¹ by
  the relative amount 3.122195, and κ₂(A) = 3.122196.

*Needs:* MatrixFunctionsAndMatrixEquations §3.2; Mathlib `hasFDerivAt_ringInverse`,
`LinearMap.singularValues`, the scoped norm `Matrix.Norms.L2Operator`.

### 1.3 Perturbation of least squares problems

Sources: [H, Theorem 19.1, (19.1)–(19.2), p. 392].

- **Definition** (`condTwo`). κ₂(A) = σ₀(A)/σ_(n−1)(A) for an m × n matrix.
- **Wedin's least squares perturbation theorem** (`leastSquares_perturbation`). Let A be real
  m × n of rank n, x a least squares solution for (A, b) with x ≠ 0 and residual r, and y one for
  (A + ΔA, b + Δb) with residual s, where ‖ΔA‖₂ ≤ ε‖A‖₂, ‖Δb‖₂ ≤ ε‖b‖₂ and κ₂(A)ε < 1. Then
  A + ΔA has rank n,
  ‖x − y‖₂ ≤ κ₂ε/(1 − κ₂ε) · (2 + (κ₂ + 1)‖r‖₂/(‖A‖₂‖x‖₂)) · ‖x‖₂ and
  ‖r − s‖₂ ≤ (1 + 2κ₂)ε‖b‖₂ [H, Theorem 19.1, p. 392]. The source assumes the rank of A + ΔA;
  it follows from σ_(n−1)(A + ΔA) ≥ σ_(n−1)(A) − ‖ΔA‖₂ > 0. Least squares solutions are the
  copy of `IsLeastSquaresSolution` of MatrixFactorizationsAndSparseElimination §6.1.

**Checks.**

- The term κ₂² is necessary: for A with columns e₀ and ηe₁ in ℝ³, b = (1, 0, 1), Δb = 0 and
  ΔA = δe₂e₁ᵀ with 0 < δ < η, one has κ₂ = 1/η, ε = δ, x = (1, 0) and
  y = (1, δ/(η² + δ²)). At η = 0.1, δ = 0.01 the relative error is 0.9901, against
  κ₂²ε/2 = 0.5 and the bound 1.4444; the residual change ‖r − s‖₂ = 0.0995 is below
  (1 + 2κ₂)ε‖b‖₂ = 0.297 (relative to ‖b‖₂, 0.0704 against 0.21). Higham's
  printed example [H, p. 393] has a stray entry in ΔA and κ₂ε = 1, outside the hypothesis.
- In 20000 random cases with m ≤ 6 columns of scales between e⁻² and e², κ₂ε < 1 and
  perturbations inside the hypotheses, the ratios of the two sides of the two bounds are at most
  0.973 and 0.579.

*Needs:*
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
§6.1 (`IsLeastSquaresSolution`); Mathlib `LinearMap.singularValues`, `Matrix.rank`,
`Matrix.toEuclideanLin`.

### 1.4 Wedin's singular subspace theorem

Sources: [SS, Theorem V.4.4, p. 262; (4.1) and Theorem V.4.1, p. 260].

- **Wedin's sin Θ theorem** (`mul_max_norm_sinThetaMap_singularSubspace_le`). Let A, B be m × n
  over ℝ or ℂ, a ≥ 0 and δ real. Let V_B, U_B be the right and left singular subspaces of B for
  the singular values at least a + δ, and V_A, U_A those of A for the singular values above a.
  Then δ · max(‖sin Θ(V_B, V_A)‖₂, ‖sin Θ(U_B, U_A)‖₂) ≤ ‖B − A‖₂, where the sine of the pair
  (U, V) is Tau Ceti's `Submodule.sinThetaMap`, the projection onto V⊥ after the projection onto
  U. [SS, Theorem V.4.4] bounds the left side by the norms of the residuals R = AṼ₁ − Ũ₁Σ̃₁ and
  S = AᴴŨ₁ − Ṽ₁Σ̃₁ of (4.1); with Ã = B both are at most ‖B − A‖₂. Route: with P, P′ the
  projections onto the complements of V_A, U_A, the restrictions of B to V_B and of Bᴴ to U_B
  expand by at least a + δ, A maps the range of P into that of P′ with norm at most a, and
  P′A = AP; this gives (a + δ)‖P′P_(U_B)‖ ≤ a‖PP_(V_B)‖ + ‖B − A‖₂ and the symmetric
  inequality. No rank or dimension hypothesis is needed: the subspaces are selected by the gap,
  not by an index, so ties among singular values are allowed.

**Checks.**

- In 4000 random complex cases of all shapes up to 5 × 5, a third of them with A rank deficient,
  the ratio of the two sides is at most 0.830.
- Explicit instance, where the bound is attained: A = e₀e₀ᵀ and B = wwᵀ in ℝ^(2×2) with
  w = (cos φ, sin φ), a = 0 and δ = 1. Then V_A = U_A = span e₀ and V_B = U_B = span w, both
  sines are |sin φ|, and ‖B − A‖₂ = |sin φ| (the eigenvalues of wwᵀ − e₀e₀ᵀ are ±sin φ); at
  φ = 0.3 both sides are 0.29552.
- With the dimension-counting form of the source (top r singular vectors) and ties at σ_r the
  subspaces are not determined; the gap selection removes the choice.
- Negative control: for a < 0 the statement fails (A = B with a singular value below 1, a = −1,
  δ = 1 gives 1 ≤ 0), so the hypothesis a ≥ 0 is needed.

*Needs:* [SpectralSubspacePerturbation](../OperatorTheory/SpectralSubspacePerturbation/README.md)
§§D.4–D.5; Tau Ceti `LinearMap.rightSingularSubspace`, `LinearMap.leftSingularSubspace`,
`Submodule.sinThetaMap`.

Tau Ceti's `LinearMap.mul_norm_sinThetaMap_rightSingularSubspace_le`
([SpectralSubspacePerturbation](../OperatorTheory/SpectralSubspacePerturbation/README.md)
§D.12) proves the weaker bound with squared-singular-value gaps and the factor
(‖B‖ + ‖A‖)‖B − A‖.

## Layer 2: inner products and triangular systems

### 2.1 Residuals evaluated in any order

Sources: [H, Lemma 8.4, p. 154].

- **Definitions** (`residualTerms`, `IsComputedResidual`, `IsComputedResidualQuotient`). A
  computed residual of c − Σ_(i<k) aᵢbᵢ is the evaluation of a summation tree on the k + 1 terms
  c, −∘(a₀b₀), …, with the standard model at each multiplication and addition; a computed
  residual quotient divides it by d with one more rounding. `residualTerms_zero` (proved) checks
  that the first term is c.
- **Backward error of a residual** (`IsComputedResidual.exists_eq`). If ku < 1, the computed y
  satisfies y(1 + θ₀) = c − Σ aᵢbᵢ(1 + θᵢ) with all |θ| ≤ γ_k.
- **Backward error of a residual quotient** (`IsComputedResidualQuotient.exists_eq`). If
  (k + 1)u < 1 and d ≠ 0, dy(1 + θ₀) = c − Σ aᵢbᵢ(1 + θᵢ) with all |θ| ≤ γ_(k+1). These are
  [H, Lemma 8.4, p. 154], with k − 1 products there and k here. Route: on the paths from the
  leaf of c and from the leaf of aᵢbᵢ to the root, the rounding factors of the common part
  cancel; the remaining factors, with the product's own, number at most k (`roundingGamma_zero`,
  proved, covers k = 0).

**Checks.**

- On 3000 random trees with up to 10 leaves, the number of rounding factors left on any term
  after cancelling against c is at most k.
- Explicit instance, k = 2 with c added first: y = ((c − p̂₀)(1 + δ₃) − p̂₁)(1 + δ₄) with
  p̂ᵢ = aᵢbᵢ(1 + δ₁₊ᵢ). Dividing by (1 + δ₃)(1 + δ₄) gives
  y(1 + θ₀) = c − a₀b₀(1 + δ₁) − a₁b₁(1 + δ₂)/(1 + δ₃), with two factors on c and on a₁b₁ and
  one on a₀b₀, all within γ₂.
- k = 0: the only tree is the leaf c, y = c, and γ₀ = 0 (`roundingGamma_zero`).

*Needs:* [FloatingPointArithmetic](../FloatingPointArithmetic/README.md) Layer 3
(`HasRelativeError`), Layer 5 (`roundingGamma`) and §6.1 (`SumTree`).

### 2.2 Inner products and matrix products

Sources: [H, (3.4)–(3.5), p. 69; (3.10)–(3.11), p. 76; (3.12) and the following display, p. 78];
[M, §5.1, p. 172].

- **Definitions** (`IsComputedDot`, `IsComputedMulVec`, `IsComputedMul`). A computed inner
  product of x, y ∈ ℝⁿ rounds the n products and adds them on a tree; the empty one is 0. A
  computed matrix–vector or matrix product computes each entry as an inner product.
- **Backward error of an inner product** (`IsComputedDot.exists_eq_sum_mul_perturbed`). If
  nu < 1, the computed value is (x + Δx)ᵀy with |Δx| ≤ γₙ|x|, and also xᵀ(y + Δy) with
  |Δy| ≤ γₙ|y| [H, (3.4), p. 69], for every order of the additions [H, p. 69].
- **Forward error of an inner product** (`IsComputedDot.abs_sub_le`).
  |s − xᵀy| ≤ γₙ |x|ᵀ|y| [H, (3.5), p. 69].
- **The bound nu with rounding to nearest** (`abs_eval_sub_dotProduct_le_nearest`). For a format of
  [FloatingPointArithmetic](../FloatingPointArithmetic/README.md) §1.1, a round-to-nearest function,
  entries in the format, every product zero or in the normal range and no addition above Ω, any
  summation tree gives |ŝ − xᵀy| ≤ nu Σ|xᵢyᵢ| with u the unit roundoff, without a restriction on n
  [M, §5.1, p. 172], where it is due to Jeannerod and Rump. The source excludes overflow and
  underflow; here underflow is excluded only in the products. With gradual underflow an addition
  whose result is below the normal range is exact, and the summation bounds hold with underflow
  [M, p. 172]. It extends Rump's bound of FloatingPointArithmetic §6.1 from sums to inner products.
- **Matrix–vector products** (`IsComputedMulVec.exists_eq`). ŷ = (A + ΔA)x with
  |ΔA| ≤ γₙ|A|, and |ŷ − Ax| ≤ γₙ|A||x| [H, (3.10)–(3.11), p. 76].
- **Matrix products, entrywise** (`IsComputedMul.abs_sub_le`). Each computed column is
  ĉⱼ = (A + ΔAⱼ)bⱼ with |ΔAⱼ| ≤ γₙ|A|, and |AB − Ĉ| ≤ γₙ|A||B| [H, (3.12), p. 78].
- **Matrix products in the ∞- and 1-norms** (`IsComputedMul.norm_sub_le_linfty`).
  ‖AB − Ĉ‖ ≤ γₙ‖A‖‖B‖ in the ∞-norm, and in the 1-norm through the transposes [H, p. 78]. Route:
  the entrywise bound and ‖ |A| ‖ = ‖A‖ for these norms.
- **Matrix products in the Frobenius norm** (`IsComputedMul.norm_sub_le_frobenius`). The same
  bound in the Frobenius norm [H, p. 78].

**Checks.**

- In toy binary formats with 3, 4 and 5 significand bits and rounding to nearest, 4000 random
  inner products each, of length up to 12 on random trees, have error at most
  0.970 · nu Σ|xᵢyᵢ|.
- Explicit instance: binary, 3 significand bits (u = 1/8), ties to even, x = (3/2, 3/2),
  y = (3/2, 7/4). The products 9/4 and 21/8 round to 2 and 5/2, their sum 9/2 rounds to 4, and
  xᵀy = 39/8: the error 7/8 is below nu Σ|xᵢyᵢ| = 39/32 (ratio 0.718).
- Negative control for the spectral norm: [H, p. 78] lists the norms 1, 2 and F. For
  A = B = [[1, 1], [1, −1]]/√2 the standard model admits the error matrix u · [[2, 1], [1, 2]],
  of spectral norm 3u > γ₂‖A‖₂‖B‖₂ ≈ 2u; the spectral norm is not covered.
- The bound nu is not special to radix 2: in toy formats of radix 3, 4 and 10 with 2 or 3 digits,
  under ties to even and ties away, 3000 random trees each give at most 0.723 · nu Σ|xᵢyᵢ|.

*Needs:* §2.1; FloatingPointArithmetic §§1.1, 2.1 (format and rounding to nearest), §6.1 (Rump's
bound, `SumsBoundedBy`); the scoped norms `Matrix.Norms.Operator` and `Matrix.Norms.Frobenius`.

### 2.3 Triangular systems

Sources: [H, Theorem 8.5, p. 154; proof of Theorem 9.4, p. 175]; [TB, Theorem 17.1,
pp. 122–123].

- **Definitions** (`IsRoundedForwardSubstitution`, `IsRoundedUnitForwardSubstitution`,
  `IsRoundedBackSubstitution`). Row i of forward substitution is a computed residual quotient of
  bᵢ − Σ_(j<i) tᵢⱼxⱼ by tᵢᵢ, its sum in any order; the unit lower triangular version omits the
  division; back substitution is forward substitution on the matrix and vectors with reversed
  indices (`Fin.rev`).
- **Forward substitution** (`IsRoundedForwardSubstitution.exists_backwardError`). For T lower
  triangular with nonzero diagonal and nu < 1, (T + E)x̂ = b with |eᵢⱼ| ≤ γ_(i+1)|tᵢⱼ|, hence
  |E| ≤ γₙ|T| [H, Theorem 8.5, p. 154]. Route: §2.1 in each row.
- **Unit lower triangular systems** (`IsRoundedUnitForwardSubstitution.exists_backwardError`).
  Without divisions the row bound is γᵢ [H, p. 175].
- **Back substitution** (`IsRoundedBackSubstitution.exists_backwardError`). For U upper
  triangular with nonzero diagonal, (U + E)x̂ = b with |eᵢⱼ| ≤ γ_(n−i)|uᵢⱼ| ≤ γₙ|uᵢⱼ|
  [H, p. 175; TB, Theorem 17.1, pp. 122–123].
- **Forward error of substitution** (`IsRoundedForwardSubstitution.norm_sub_le`). If Tx = b and
  cond(T)γₙ < 1, ‖x − x̂‖∞ ≤ cond(T, x)γₙ/(1 − cond(T)γₙ) · ‖x‖∞. Route:
  `norm_sub_le_of_componentwise` with E = |T|, f = 0 and ε = γₙ. The same holds for back
  substitution through the reversal.

The roadmap's predicate lets the right-hand side bᵢ enter the sum at any point, as in
[H, Lemma 8.4]; subtracting it last is one tree among the admitted ones.

**Checks.**

- n = 1: x̂ = ∘(b₀/t₀₀) = (b₀/t₀₀)(1 + δ), and E = −δ/(1 + δ) · t₀₀ has |E| ≤ γ₁|t₀₀|.
- Row 0 of forward substitution and row n − 1 of back substitution carry only the division, so
  their row bound is γ₁.

*Needs:* §§1.1, 2.1; Mathlib `Matrix.IsLowerTriangular`, `Matrix.IsUpperTriangular`, `Fin.rev`.

## Layer 3: LU and Cholesky factorizations

### 3.1 LU factorization

Sources: [H, Theorem 9.3, (9.6), p. 175; Theorem 9.4 and its proof, pp. 175–176; (9.8), p. 176];
[D, §2.4.2, pp. 46–48]; [TB, Theorems 22.1–22.2, pp. 164–165].

- **Definition** (`IsRoundedLU`). For an m × n matrix A, n ≤ m, computed factors L (unit lower
  trapezoidal) and U (upper triangular) by Doolittle's formulas with inner sums in any order:
  uᵢⱼ (i ≤ j) a computed residual aᵢⱼ − Σ_(p<i) lᵢₚuₚⱼ and lᵢⱼ (j < i) a computed residual
  quotient of aᵢⱼ − Σ_(p<j) lᵢₚuₚⱼ by uⱼⱼ. All variants of Gaussian elimination perform the same
  operations up to the order of the inner sums [H, p. 175], so this covers them.
- **Backward error of LU factorization** (`IsRoundedLU.abs_residual_le`). If the pivots used as
  divisors are nonzero and nu < 1, |L̂Û − A| ≤ γₙ|L̂||Û| [H, Theorem 9.3, p. 175; D, p. 47].
  Route: §2.1 at each entry.
- **Composition of backward errors** (`exists_backwardError_of_factors`). If
  |LU − A| ≤ α|L||U|, (L + ΔL)y = b with |ΔL| ≤ β|L| and (U + ΔU)x = y with |ΔU| ≤ γ|U|, then
  (A + ΔA)x = b with |ΔA| ≤ (α + β + γ + βγ)|L||U| [H, proof of Theorem 9.4, p. 175].
- **Solution of a linear system by LU factorization** (`IsRoundedLU.exists_solve_backwardError`).
  For square A with nonzero diagonal of Û and nu < 1, solving L̂y = b and Ûx = y by substitution
  gives (A + ΔA)x̂ = b with |ΔA| ≤ (3γₙ + γₙ²)|L̂||Û|. Route: the composition with α = γₙ,
  β = γ_(n−1) (§2.3, unit lower), γ = γₙ (§2.3, back). [H, Theorem 9.4, (9.7), p. 175] states
  the constant 2γₙ, which fails (Check below): its proof bounds L̂ΔU by diag(γ_(n−i+1))|L̂||Û|,
  but the row bound of ΔU applies to the summation index, not to the row of the product.
- **Nonnegative factors** (`IsRoundedLU.abs_mul_abs_le`). If L̂, Û ≥ 0 and nu < 1/2, then
  |L̂||Û| ≤ |A|/(1 − γₙ) [H, (9.8), p. 176]; with the previous headline the solution has
  |ΔA| ≤ (3γₙ + γₙ²)/(1 − γₙ) · |A|, a componentwise relative backward error.
- **Normwise stability and the growth factor** (`IsRoundedLU.exists_solve_norm_le`). If
  |l̂ᵢⱼ| ≤ 1 and |ûᵢⱼ| ≤ ρ max|aᵢⱼ|, then ‖ΔA‖∞ ≤ n²(3γₙ + γₙ²)ρ‖A‖∞ [TB, Theorem 22.2,
  p. 165, in O(ε) form]. Route: ‖ |L̂||Û| ‖∞ ≤ n · nρ max|aᵢⱼ|. The largest entry is the copy of
  `entryMax` of MatrixFactorizationsAndSparseElimination §4.1.
Pivoting is a remark, not a separate target. With partial pivoting the rows are interchanged
before elimination, and a run is a rounded LU factorization of PA, the matrix that is eliminated
without interchanges (MatrixFactorizationsAndSparseElimination §3.1), so the headlines above
apply to PA as stated. In the normwise bound |l̂ᵢⱼ| ≤ 1 stays a hypothesis: the pivot choice
makes every exact quotient by the pivot at most 1 in modulus, but the computed quotient of two
entries of equal modulus may be 1 + u under the standard model.

**Checks.**

- Counterexample to the constant 2γₙ: n = 4, L = I + e₃e₀ᵀ, U = I + e₀e₃ᵀ − (1 − 10⁻³)e₃e₃ᵀ,
  A = LU, b = 1.7 · Ae₃, u = 10⁻⁶. Inner sums are formed with the term of index 0 deepest and
  the right-hand side last. The rounding errors are those of one rounding function, as the
  predicates require: equal arguments of a product or a sum get equal errors ±u (divisions are
  rounded independently). Choosing the errors by hill climbing on the residual gives an x̂
  whose componentwise backward error relative to |L̂||Û|, which is
  max |b − Ax̂|ᵢ / (|L̂||Û||x̂|)ᵢ by the Oettli–Prager theorem (ConditioningAndPerturbation
  §2.2), is 8.976u > 2γ₄ = 8.00003u. For n = 5, 6, with e_(n−1) in place of e₃, it is 11.95u
  and 14.92u, against 10.0001u and 12.0001u, and below the corrected constants 15.0001u and
  18.0001u. The excess grows like (n − 3)u. The factor 1.7 matters: with b = Ae₃ one has
  ŷ₀ = b₀ = 1 = û₀₃ and b₃ = a₃₃, so ŷ₃ and û₃₃ are the same computed residual and one rounding
  function gives ŷ₃ = û₃₃; the largest backward error is then 3.00u.
- With random rather than adversarial signs, 20000 random systems of a similar shape at n = 4 and
  u = 0.002 give at most 4.11u, below 2γ₄; the failure needs the chosen rounding errors.

*Needs:* §§2.1, 2.3;
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
§3.1 (pivoting) and §4.1 (`entryMax`);
[ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) §2.2 for the Checks.

### 3.2 Cholesky factorization

Sources: [H, Theorems 10.3–10.4, (10.5)–(10.7), p. 206; Theorem 10.7, p. 208]; [TB, Theorem 23.2,
p. 176].

- **Definitions** (`IsRoundedCholeskyUpTo`, `IsRoundedCholesky`, `unitDiagonalScaling`). Columns
  of the upper triangular R are computed in order: rᵢⱼ (i < j) a computed residual quotient of
  aᵢⱼ − Σ_(p<i) rₚᵢrₚⱼ by rᵢᵢ, and rⱼⱼ a rounded square root of a positive computed residual
  aⱼⱼ − Σ_(p<j) rₚⱼ². The predicate up to k records columns before k and the off-diagonal part of
  column k; the factorization runs to completion when every column is computed. The scaling is
  H = D⁻¹AD⁻¹ with D = diag(A)^(1/2).
- **Backward error of Cholesky factorization** (`IsRoundedCholesky.abs_residual_le`). For
  symmetric A and (n + 1)u < 1, a completed factorization has |R̂ᵀR̂ − A| ≤ γ_(n+1)|R̂ᵀ||R̂|
  [H, Theorem 10.3, (10.5), p. 206]. Positive definiteness is not needed for this bound. Route:
  §2.1, with the square root contributing two factors on the diagonal [H, p. 206].
- **Solution by Cholesky factorization** (`IsRoundedCholesky.exists_solve_backwardError`). The
  solution by the two substitutions has (A + ΔA)x̂ = b with
  |ΔA| ≤ (3γ_(n+1) + γ²_(n+1))|R̂ᵀ||R̂|. Route: the composition of §3.1 with α = γ_(n+1) and
  β = γ = γₙ. [H, Theorem 10.4, (10.6), p. 206] states 2γ_(n+1), which fails for n ≥ 6 (Check).
- **Normwise backward error** (`IsRoundedCholesky.exists_solve_norm_le`). If also
  nγ_(n+1) < 1, ‖ΔA‖₂ ≤ (3γ_(n+1) + γ²_(n+1)) n/(1 − nγ_(n+1)) · ‖A‖₂ [H, (10.7), p. 206, with
  the corrected constant]. Route: ‖ |R̂ᵀ||R̂| ‖₂ ≤ n‖R̂‖₂² and ‖R̂‖₂² ≤ ‖A‖₂/(1 − nγ_(n+1)).
- **Demmel's success criterion** (`IsRoundedCholeskyUpTo.pos_of_scaling`). Let A be symmetric
  with positive diagonal, (n + 1)u < 1/2 and λ_min(H) > nγ_(n+1)/(1 − γ_(n+1)), stated as a
  bound on the quadratic form of H. Then A is positive definite, and in every partial run the
  next square-root argument is positive, whatever the summation orders: the factorization runs
  to completion [H, Theorem 10.7, p. 208]. Route, by induction on the column k: suppose the
  computed argument s of column k satisfies s ≤ 0, with s(1 + θ₀) = aₖₖ − Σ_(p<k) r̂ₚₖ²(1 + θₚ)
  by §2.1. For t ∈ [0, 1] let A(t) be the leading block of order k + 1 with the off-diagonal part
  of column k scaled by t; its scaled matrix H(t) = tHₖ + (1 − t)diag(Hₖ₋₁, 1) has
  λ_min(H(t)) ≥ λ_min(H) by concavity of λ_min and interlacing. The column t·r̂ satisfies the
  substitution relation of §2.3 for A(t) with the same errors, and
  s(t) = (aₖₖ − t²Σ r̂ₚₖ²(1 + θₚ))/(1 + θ₀) is positive at 0 and at most 0 at 1, so it vanishes at
  some t*. There the factor R̃ with column (t*r̂, 0) satisfies R̃ᵀR̃ = A(t*) + E with
  |E| ≤ γ_(n+1)|R̃ᵀ||R̃| and, from s(t*) = 0, t*²Σ r̂ₚₖ² ≤ aₖₖ/(1 − γ_(n+1)); as in the source,
  λ_min(D⁻¹(A(t*) + E)D⁻¹) ≥ λ_min(H) − nγ_(n+1)/(1 − γ_(n+1)) > 0, while R̃ is singular. The
  source's induction takes the argument's square root to be imaginary and reuses (10.5); that
  bound needs Σ|r̂ᵢₖ|² ≤ aₖₖ/(1 − γ_(n+1)), which fails when the argument is far below 0.
- **Demmel's failure criterion** (`not_isRoundedCholesky_of_scaling`). Under the same
  hypotheses on A and u, if λ_min(H) ≤ −nγ_(n+1)/(1 − γ_(n+1)), no run completes
  [H, Theorem 10.7, p. 208]. The source assumes A positive definite, which makes this clause
  vacuous; it is stated here for symmetric A with positive diagonal. Route: a completed R̂ would
  give H + D⁻¹ΔAD⁻¹ = (R̂D⁻¹)ᵀ(R̂D⁻¹) positive definite with
  ‖D⁻¹ΔAD⁻¹‖₂ ≤ γ_(n+1)‖R̂D⁻¹‖_F² ≤ nγ_(n+1)/(1 − γ_(n+1)), by the diagonal of (10.5).

The hypothesis (n + 1)u < 1/2, that is γ_(n+1) < 1, is not in the source; without it the
threshold nγ_(n+1)/(1 − γ_(n+1)) is not positive and the failure criterion would claim that
Cholesky factorization of the identity fails.

**Checks.**

- A = [[1, 2], [2, 1]] has H = A, λ_min(H) = −1, and the second square-root argument is
  1 − 4 = −3 < 0.
- Counterexample to 2γ_(n+1): n = 6, R = I + e₀e₅ᵀ − 0.97e₅e₅ᵀ, A = RᵀR, b = 1.7 · Ae₅,
  u = 10⁻⁹, with adversarial rounding errors of one rounding function as in §3.1, gives the
  componentwise backward error 14.99u relative to |R̂ᵀ||R̂|, above 2γ₇ = 14.0000u and below
  3γ₇ + γ₇² = 21.0000u; n = 7, with e₆ in place of e₅, gives 17.99u against 16.0000u. Unlike
  LU, the factor 1.7 is not needed: with b = Ae₅ at n = 6 the quotients r̂₀₅ = ∘(a₀₅/r̂₀₀) and
  ŷ₀ = ∘(b₀/r̂₀₀) are divisions, rounded independently, so they may differ, the five roundings
  leading to r̂₅₅ and to ŷ₅ are independent, and the backward error is again 14.99u. Only if
  divisions are also a function of their arguments does b = Ae₅ stay at 5.00u; with b = 1.7 · Ae₅
  the 14.99u holds under either model.

*Needs:* §§2.1, 2.3, 3.1 (composition); Mathlib `Matrix.IsSymm`, `Matrix.PosDef`, the scoped
norm `Matrix.Norms.L2Operator`.

## Layer 4: orthogonal transformations and Householder QR

### 4.1 Rank-one updates, reflectors and rotations

Sources: [H, Lemma 3.8, p. 81; Lemma 18.2 and (18.3), pp. 366–367; Lemmas 18.6–18.7, p. 373].

- **Definitions** (`IsComputedRankOneUpdate`, `givens`, `IsComputedRotation`). The update
  y = (I − abᵀ)x is computed as s ≈ bᵀx by §2.2, then yᵢ = ∘(xᵢ − ∘(aᵢs)). A rotation in the
  plane (p, q) is applied with computed ĉ, ŝ by two rounded products and a rounded sum per
  coordinate.
- **Rank-one updates** (`IsComputedRankOneUpdate.abs_sub_le`). If (m + 3)u < 1,
  |ŷ − y| ≤ γ_(m+3)(|x| + |a||b|ᵀ|x|) and ‖ŷ − y‖₂ ≤ γ_(m+3)(1 + ‖a‖₂‖b‖₂)‖x‖₂
  [H, Lemma 3.8, p. 81].
- **A reflector applied with a computed vector**
  (`IsComputedRankOneUpdate.norm_sub_householder_le`). Let P = I − vvᵀ with vᵀv = 2 (the copy of
  `householder` of MatrixFactorizationsAndSparseElimination §5.1; `householder_eq_one_sub`, proved,
  checks the normalization) and let the computed vector v̂ satisfy |v̂ − v| ≤ η|v|. Applying
  I − v̂v̂ᵀ to x gives ‖ŷ − Px‖₂ ≤ K‖x‖₂ with K = 2η(2 + η) + (1 + 2(1 + η)²)γ_(m+3). This is
  [H, Lemma 18.2, pp. 366–367] with the hypothesis (18.3) on v̂ and an explicit constant in
  place of γ̃_(cm). Route: the rank-one bound and ‖v̂v̂ᵀ − vvᵀ‖₂ ≤ ‖v̂ − v‖₂(‖v̂‖₂ + ‖v‖₂).
- **A rotation applied with computed c and s** (`IsComputedRotation.norm_sub_givens_le`). If
  c² + s² = 1, |ĉ − c| ≤ η|c|, |ŝ − s| ≤ η|s| and 2u < 1, then
  ‖ŷ − Gx‖₂ ≤ √2((1 + η)(1 + γ₂) − 1)‖x‖₂. Adaptation of [H, Lemmas 18.6–18.7, p. 373]. Route:
  each of the four entries of the rotated block carries a relative error at most
  (1 + η)(1 + γ₂) − 1.

The computation of v from a column, and of c, s from two entries, is not modelled: its accuracy
is the hypothesis on η, as in [H, (18.3)].

**Checks.**

- Random cases with m ≤ 7, u, η ∈ [10⁻⁶, 10⁻²] and rounding errors ±u: the ratios of the two
  sides of the three headlines are at most 0.769, 0.913 and 0.806 in 3000 trials each.
- At η = 0 and u = 0 every constant vanishes and the computed results are exact.
- Explicit instance of the rank-one bound: m = 1, a = b = x = 1, so y = 0. The computed
  s = 1 + δ₁, the product a·s rounds to (1 + δ₁)(1 + δ₂), and ŷ = (1 − (1 + δ₁)(1 + δ₂))(1 + δ₃),
  so |ŷ − y| ≤ (2u + u²)(1 + u), below γ₄(|x| + |a||b||x|) = 2γ₄.

*Needs:* §2.2;
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
§5.1 (`householder`); Mathlib `vecMulVec`.

### 4.2 Accumulation and Householder QR

Sources: [H, Lemma 18.3, (18.5)–(18.6), p. 367; Theorem 18.4, p. 368]; [D, Lemma 3.1, p. 123;
Theorem 3.5, p. 124]; [TB, Theorem 16.1, pp. 116–117].

- **Accumulation of one-sided orthogonal steps** (`exists_eq_prod_mul_of_column_steps`). If
  B_(k+1) = P_kB_k + E_k for k < r, with P_k orthogonal and each column of E_k of 2-norm at most
  η times that of B_k, then B_r = P_(r−1)⋯P₀(B₀ + ΔA) with every column of ΔA of 2-norm at most
  ((1 + η)^r − 1) times that of B₀, and ‖ΔA‖_F ≤ ((1 + η)^r − 1)‖B₀‖_F [H, Lemma 18.3, p. 367;
  D, Theorem 3.5, p. 124].
- **Definitions** (`IsHouseholderQRStage`, `IsHouseholderQRRun`). Stage k uses the exact reflector
  of the current computed matrix, the vector v_k with v_k zero above k and vᵀv = 2 annihilating
  column k below the diagonal, applies the computed v̂_k to the columns j ≥ k by computed rank-one
  updates, keeps the columns j < k, and sets to zero the entries below the diagonal of column k.
  Computed entries may be replaced by 0 only where the exact product is 0.
- **Backward stability of Householder QR** (`IsHouseholderQRRun.exists_eq`). If (m + 3)u < 1,
  the final R̂ is upper trapezoidal and, for Q the product of the exact reflectors of the run,
  A + ΔA = QR̂ with each column of ΔA of 2-norm at most ((1 + K)ⁿ − 1) times that of A, hence
  ‖ΔA‖_F ≤ ((1 + K)ⁿ − 1)‖A‖_F and |ΔA| ≤ m((1 + K)ⁿ − 1)G|A| with G = eeᵀ/m, ‖G‖_F = 1,
  stated entrywise as |Δaᵢⱼ| ≤ ((1 + K)ⁿ − 1)Σₗ|aₗⱼ| [H, Theorem 18.4, p. 368; TB, Theorem 16.1,
  pp. 116–117]. K is the constant of §4.1; for nK ≤ 1/2, (1 + K)ⁿ − 1 ≤ 2nK, the form
  nγ̃_(cm) of the source. Route: §4.1 per column, with the zeroed entries contributing no error
  because the exact entries are 0, and the accumulation lemma.

**Checks.**

- In 1000 random runs with m, n, r ≤ 6, steps with random orthogonal P_k and errors E_k of
  exactly the admitted column norms, the ratio of the two sides of the column bound is at most
  1.000; it is reached at r = 1.
- Explicit instance of equality: r = 1, P₀ = I and E₀ = ηB₀ give B₁ = B₀ + ΔA with ΔA = ηB₀,
  each column of 2-norm exactly ((1 + η)¹ − 1) times that of B₀.

*Needs:* §4.1; the scoped norm `Matrix.Norms.Frobenius`; Mathlib `List.ofFn`.

## Layer 5: iterative refinement

Sources: [H, §11.1, (11.1)–(11.4), pp. 232–233]; [D, Theorem 2.7, p. 60; Theorem 2.8, p. 62];
[HM, §6, Algorithm 6.1, (6.1)–(6.3) and Theorem 6.1, p. 369].

### 5.1 One step

- **Definitions** (`IsRefinementStep`, `refinementF`, `refinementG`, `refinementg`). One step
  x ↦ x′ forms the residual s with |s − (b − Ax)| ≤ γ̄_(n+1)(|b| + |A||x|) in a precision ū,
  rounds it to r with |r − s| ≤ u|s|, solves (A + ΔA)d = r by any solver, and rounds the update:
  |x′ − (x + d)| ≤ u|x + d|. F is defined by (A + ΔA)⁻¹ = (I + F)A⁻¹; G and g are the matrices
  of [H, (11.4), p. 233].
- **One step of iterative refinement** (`IsRefinementStep.abs_sub_le`). If A is invertible,
  Ax* = b, (n + 1)ū < 1 and θ = ‖A⁻¹ΔA‖∞ < 1, then A + ΔA is invertible, ‖F‖∞ ≤ θ/(1 − θ), and
  |x′ − x*| ≤ G|x − x*| + g with
  G = (1 + u)|F| + 2uI + (1 + u)(u + (1 + u)γ̄_(n+1))(I + |F|)|A⁻¹||A| and
  g = 2(1 + u)²γ̄_(n+1)(I + |F|)|A⁻¹||A||x*| + u|x*| [H, (11.2)–(11.4), pp. 232–233]. The solver
  enters only through ΔA [H, (11.1), p. 232].

*Needs:* [FloatingPointArithmetic](../FloatingPointArithmetic/README.md) Layer 5 (`roundingGamma`
for γ̄); the scoped norm `Matrix.Norms.Operator`. The Checks of this step are those of §5.2.

### 5.2 Limiting accuracy

- **Limiting accuracy of iterative refinement** (`limsup_norm_sub_le_of_isRefinementStep`). If
  every step satisfies §5.1 with ‖Gᵢ‖∞ ≤ q < 1 and ‖gᵢ‖∞ ≤ c, then
  limsup ‖xᵢ − x*‖∞ ≤ c/(1 − q) [H, p. 233]. With ū = u² the limit is of order u when
  cond(A, x)u is small, and with ū = u it is of order cond(A, x)u [D, Theorems 2.7–2.8,
  pp. 60–62; HM, Theorem 6.1, p. 369, which states the limiting accuracy
  u + 4p cond(A, x)ū approximately]. Route: G ≥ 0 entrywise gives
  ‖G|e|‖∞ ≤ ‖G‖∞‖e‖∞, then an auxiliary step, not a headline
  (`limsup_norm_le_of_refinement_bound`, stated in `Suggested.lean` for the route): in a normed
  group, if ‖x_(i+1) − x*‖ ≤ q‖x_i − x*‖ + c with 0 ≤ q < 1, then
  limsup ‖x_i − x*‖ ≤ c/(1 − q).

**Checks.**

- In 3000 random steps with n ≤ 5, θ < 0.9 and errors drawn inside the model, the inequality of
  §5.1 holds with ratio at most 1.000 and ‖F‖∞ ≤ θ/(1 − θ) always.
- The limit of §5.2 is sharp: for a unit vector e, c ≥ 0, q ∈ [0, 1), x₀ = x* and
  xᵢ₊₁ − x* = q(xᵢ − x*) + ce, the norms c(1 − qⁱ)/(1 − q) tend to c/(1 − q).

*Needs:* §1.1 for the interpretation; the scoped norm `Matrix.Norms.Operator`; Mathlib `limsup`.

## Layer 6: orthogonal similarity transformations

### 6.1 Two-sided steps

Sources: [D, Theorem 3.5, p. 124]; [H, Lemma 18.3, p. 367].

- **Accumulation of two-sided orthogonal steps** (`exists_eq_conj_of_two_sided_steps`). If
  B_(k+1) = P_k(B_k + E_k)P_kᵀ with P_k orthogonal and ‖E_k‖_F ≤ ζ‖B_k‖_F for k < N, then
  B_N = Q(B₀ + ΔA)Qᵀ with Q = P_(N−1)⋯P₀ and ‖ΔA‖_F ≤ ((1 + ζ)^N − 1)‖B₀‖_F
  [D, Theorem 3.5, p. 124, in O(ε) form].
- **Definition** (`IsComputedTwoSidedReflection`). PBP with P = I − vvᵀ is computed with v̂ by
  rank-one updates of the columns of B, then of the rows of the result; computed entries may be
  replaced by 0 only where the exact PBP is 0.
- **One computed two-sided reflection** (`IsComputedTwoSidedReflection.exists_eq`). With K of
  §4.1, B̂′ = P(B + E)P with ‖E‖_F ≤ (2K + K²)‖B‖_F. Route: the left application has
  Frobenius error at most K‖B‖_F by §4.1 per column, the right one at most K(1 + K)‖B‖_F per
  row, and P² = I moves both inside.
- **One computed two-sided rotation.** The same holds for a rotation with
  K_G = √2((1 + η)(1 + γ₂) − 1) in place of K, by §4.1.

*Needs:* §4.1; the scoped norm `Matrix.Norms.Frobenius`.

### 6.2 Hessenberg reduction

Sources: [TB, Theorem 26.1, p. 200]; [D, §4.4.6, pp. 164–166].

- **Definitions** (`IsHessenbergStage`, `IsHessenbergRun`). n − 2 stages; stage k uses the exact
  reflector of the current computed matrix, zero at the coordinates ≤ k, that annihilates column
  k below the subdiagonal (DenseEigenvalueAlgorithms §5.1), applies the computed two-sided
  reflection and sets those entries to 0.
- **Backward stability of the Hessenberg reduction** (`IsHessenbergRun.exists_eq`). If
  (n + 3)u < 1, the final matrix H̃ is upper Hessenberg (Mathlib's `Matrix.IsUpperHessenberg`),
  and for Q the product of the exact reflectors of the run, QH̃Qᵀ = A + ΔA with
  ‖ΔA‖_F ≤ ((1 + 2K + K²)^(n−2) − 1)‖A‖_F [TB, Theorem 26.1, p. 200]. Route: §6.1; the zero
  pattern of earlier columns is preserved exactly because v̂ vanishes where v does and the model
  maps an exact 0 to 0.

*Needs:* §6.1; DenseEigenvalueAlgorithms §5.1; Mathlib `Matrix.IsUpperHessenberg`.

### 6.3 Symmetric diagonalization and eigenvalues

Sources: [TB, Theorem 29.1, p. 223]; [D, Theorem 5.1 and the remark on backward stability,
p. 198; §5.3.1, p. 212].

- **Backward stability of a symmetric diagonalization**
  (`abs_eigenvalues₀_sub_le_of_two_sided_steps`). Let A be real symmetric and B₀ = A, …, B_N a
  sequence of two-sided steps as in §6.1 ending in a diagonal matrix diag(d). Then there is a
  symmetric A + ΔA = Qᵀdiag(d)Q with ‖ΔA‖_F ≤ ((1 + ζ)^N − 1)‖A‖_F, and the sorted entries of d
  differ from the eigenvalues of A, in the same order, by at most ((1 + ζ)^N − 1)‖A‖_F
  [TB, Theorem 29.1, p. 223; D, p. 198]. Route: §6.1 and Weyl's inequality, Tau Ceti's
  `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`, with ‖ΔA‖₂ ≤ ‖ΔA‖_F. The steps cover the
  tridiagonal reduction of §6.2 for symmetric A and every QR sweep by reflectors or rotations
  (DenseEigenvalueAlgorithms §§5.2–5.3), whatever the shift strategy; setting a negligible
  off-diagonal entry to zero is a step with P = I and E the removed entries, admissible when they
  are at most ζ‖B_k‖_F.

**Checks.**

- In 1000 random two-sided runs with n, N ≤ 6 and ζ ∈ [10⁻⁴, 0.31] the ratio of the two sides
  of the accumulation bound is at most 1.000, reached at N = 1.
- For two-sided reflection steps with computed vectors and rounding errors ±u, the ratio of
  ‖B̂′ − PBP‖_F to (2K + K²)‖B‖_F is at most 0.928 in 1500 trials.
- N = 0: the matrix is already diagonal, ΔA = 0, and the claim is that the sorted diagonal of a
  diagonal matrix is its list of eigenvalues.
- Explicit instance: A = diag(1, −1), N = 1, P₀ = I and E₀ = ζA give d = (1 + ζ)(1, −1); each
  sorted entry differs from the eigenvalue by ζ, against the bound ((1 + ζ) − 1)‖A‖_F = √2 ζ.

*Needs:* §6.1; DenseEigenvalueAlgorithms §§5.2–5.3; Tau Ceti
`Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`; Mathlib `Matrix.IsHermitian.eigenvalues₀`.

## Downstream consumers

- Least squares solvers by QR and by the normal equations, and their backward error, consume
  §1.3 and Layer 4.
- Mixed precision solvers (GMRES-based iterative refinement, low precision factorizations)
  consume Layer 5 and the factorization bounds of Layer 3.
- Analyses of eigenvalue algorithms with rounding (Jacobi's method, divide and conquer, the
  nonsymmetric QR algorithm) consume Layer 6.
- Rounding analyses of iterative methods and of solvers for discretized differential equations
  consume §2.2 for matrix–vector products and §3.1 for the direct solves.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Owned here:
- Skeel's condition numbers, the componentwise condition number and its limit, row scaling;
  the condition number of inversion; the least squares perturbation theorem; Wedin's sin Θ
  theorem for singular subspaces selected by a gap;
- computed residuals, inner products, matrix–vector and matrix products, substitution, with the
  backward and forward error bounds, and the bound nu for inner products with rounding to
  nearest;
- the rounding error analysis of LU and Cholesky factorization and of the solves, the
  growth-factor bound and Demmel's criteria;
- rank-one updates, reflectors and rotations with computed data, one- and two-sided
  accumulation, Householder QR, Hessenberg reduction and symmetric diagonalization with the
  eigenvalue consequence;
- the iterative refinement step and its limiting accuracy.

Not owned (consumed or out of scope):
- The format, rounding functions, the standard model, γₙ and summation trees, with the backward
  and Rump bounds for sums, belong to
  [FloatingPointArithmetic](../FloatingPointArithmetic/README.md) (§§1.1, 2.1, 3.2, Layer 5, §6.1).
- Exact LU factorization, pivoting, growth factors in exact arithmetic, reflectors, QR and least
  squares belong to
  [MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
  (§§2.1–2.2, 3.1, 4.1, 5.1–5.2, 6.1).
- Exact Hessenberg reduction, the shifted QR iteration and its convergence belong to
  DenseEigenvalueAlgorithms (§§5.1–5.4).
- The relative condition number of a map and Rice's formula, over ℝ or ℂ, belong to
  MatrixFunctionsAndMatrixEquations §3.2.
- The normwise perturbation of linear systems, the distance to singularity, the normwise
  (Rigal–Gaches) and componentwise (Oettli–Prager) backward errors, Bauer–Fike, Gershgorin and
  simple eigenvalues belong to
  [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md) (Layers 1–4), whose
  Scope leaves Skeel's condition numbers, least squares, Wedin's theorem and rounding errors to
  others.
- Singular subspaces, Hermitian dilations and the sin Θ theorems for eigenspaces belong to
  [SpectralSubspacePerturbation](../OperatorTheory/SpectralSubspacePerturbation/README.md)
  Part D.

Boundary in one sentence: everything about the effect of rounding on a matrix algorithm, and the
perturbation theory needed to read it, is here; exact algorithms and the scalar model are not.

## Exact supplier contracts

### From Mathlib

- **Matrices:** `Matrix.IsUpperTriangular`, `Matrix.IsLowerTriangular`, `Matrix.IsUpperHessenberg`,
  `Matrix.IsHermitian`, `Matrix.IsSymm`, `Matrix.PosDef`, `Matrix.diagonal`, `Matrix.submatrix`,
  `Matrix.toEuclideanLin`, `Matrix.rank`, `vecMulVec`; the scoped norms
  `Matrix.Norms.Operator`, `Matrix.Norms.L2Operator`, `Matrix.Norms.Frobenius`.
- **Analysis:** `hasFDerivAt_ringInverse`, `LinearMap.singularValues`, `limsup`, `ENNReal.ofReal`,
  `WithLp.toLp`, `EuclideanSpace`.
- **Indices:** `Fin.castLE`, `Fin.rev`, `Fin.cons`, `List.Perm`, `List.finRange`, `List.ofFn`.

### From Tau Ceti

- `TauCeti.conditionNumber` (`TauCeti/Analysis/Normed/Ring/StableSequence.lean`).
- `LinearMap.rightSingularSubspace`, `LinearMap.leftSingularSubspace`
  (`TauCeti/Analysis/InnerProductSpace/SingularSubspace/Basic.lean`), `Submodule.sinThetaMap`
  (`TauCeti/Analysis/InnerProductSpace/Projection/PrincipalAngle.lean`) and
  `LinearMap.mul_norm_sinThetaMap_rightSingularSubspace_le`
  (`TauCeti/Analysis/InnerProductSpace/SingularSubspace/Perturbation.lean`).
- `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm` and Mathlib's
  `Matrix.IsHermitian.eigenvalues₀` (`TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean`).

### From [SpectralSubspacePerturbation](../OperatorTheory/SpectralSubspacePerturbation/README.md)

- §§D.4–D.5 (singular subspaces selected by a set of squared singular values) for §1.4, and
  §D.12 (the Gram-based singular subspace bound) as the weaker comparison of §1.4.

### From [ConditioningAndPerturbation](../ConditioningAndPerturbation/README.md)

- §1.1, the normwise perturbation bound for linear systems, as the normwise counterpart of §1.1
  and for normwise readings of the backward errors of Layer 3.
- §2.2, the Oettli–Prager theorem, which identifies the componentwise backward error with
  max |b − Ax̂|ᵢ/(E|x̂| + f)ᵢ; it measures the counterexamples of §§3.1–3.2.

### From [FloatingPointArithmetic](../FloatingPointArithmetic/README.md)

- §1.1 `FloatingPointFormat`, `value`, `Valid`, `numbers`, `minNormal`, `maxFinite`,
  `normalRange`; §2.1 `RoundingMode`, `IsRoundToNearest`, `unitRoundoff`; Layer 3
  `HasRelativeError`; Layer 5 `roundingGamma` and its rules; §6.1 `SumTree` with `leaves`, `eval`,
  `HasStableEvaluation`, `SumsBoundedBy`, and Rump's bound, which §2.2 extends. Local verbatim
  copies of the definitions.

### From MatrixFactorizationsAndSparseElimination

- Conventions (zero-based indices, scoped norms, `TauCeti.conditionNumber` under `IsUnit`);
  §3.1 partial pivoting as LU of PA; §4.1 `entryMax`; §5.1 `householder`; §6.1
  `IsLeastSquaresSolution`. Local verbatim copies of the definitions.

### From DenseEigenvalueAlgorithms

- §5.1, the exact Householder reduction to Hessenberg form, whose reflectors are those of §6.2
  applied to computed matrices; §§5.2–5.3, the shifted QR step and iteration, whose rotations and
  reflectors are the steps of §6.3.

### From MatrixFunctionsAndMatrixEquations

- §3.2 `relativeCondition` (local verbatim copy) and Rice's formula: for F Fréchet differentiable
  at x with derivative L, over a field 𝕜 that is ℝ or ℂ, the relative condition number is
  ‖L‖‖x‖/‖F(x)‖; consumed by §1.2 with 𝕜 the scalars of the matrix.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Complex arithmetic:** the error model for complex operations and the complex versions of all
  bounds [H, §3.6, p. 78]; the Hessenberg reduction of a complex matrix.
- **Computation of reflectors and rotations:** the accuracy of v̂, ĉ, ŝ from the data
  [H, Lemma 18.1, p. 365; Lemma 18.6, p. 373], which depends on the normalization.
- **Least squares by QR and by the normal equations:** backward stability of the QR solution
  [H, Theorem 19.3, p. 395], the seminormal equations, and refinement for least squares.
- **Block, parallel and mixed precision kernels:** block fused multiply-adds and block
  summation [HM, Theorems 4.1–4.2, pp. 361–363], probabilistic error bounds, GMRES-based
  refinement [HM, §7.2, Algorithm 7.2 and Theorem 7.2, pp. 373–375].
- **Sharper componentwise results:** one step of fixed precision refinement gives componentwise
  backward stability [D, Theorem 2.8, p. 62; H, §11.2, p. 235], Skeel's optimal scaling of Gaussian
  elimination, and the equality cases of §1.1 for general absolute norms.
- **Other eigenvalue algorithms:** Jacobi's method, divide and conquer, bisection, the
  nonsymmetric QR algorithm with its Schur form, and the bounds nu for LU, Cholesky and
  substitution [M, pp. 172–173].

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves the following without `sorry`, in its own predicates and with fixed
evaluation orders where noted:
- §2.2: the one-sided backward error of an inner product on any summation tree and the entrywise
  forward error of a matrix product (NASC.SumTree.exists_dotProduct_eq_sum_mul_perturbed and
  NASC.SumTree.abs_mul_apply_sub_eval_le, module NASC/FloatingPoint/RoundingError.lean).
- §2.3: forward substitution with the right-hand side subtracted last and the uniform bound γₙ
  (NASC.IsRoundedForwardSubstitution.exists_add_mulVec_eq, same module).
- §3.1: the backward error |L̂Û − A| ≤ γₙ|L̂||Û| of LU factorization by right-looking elimination
  of an m × n matrix (NASC.IsRoundedElimination.abs_residual_le, module NASC/DirectMethods.lean).
- §3.2: the backward error |R̂ᵀR̂ − A| ≤ γ_(n+1)|R̂ᵀ||R̂| of Cholesky factorization with inner sums
  from left to right (NASC.IsRoundedCholesky.abs_residual_le, same module).
- §4.2: the accumulation of one-sided orthogonal steps in the Frobenius norm, also for exact
  Householder steps (NASC.exists_frobenius_norm_mul_sub_le_of_orthogonal_step and
  NASC.exists_orthogonal_mul_of_householder_step_bound, same module).
- §5.2: the auxiliary limit of a contracting recursion
  (NASC.limsup_norm_le_of_refinement_bound, same module).
- §6.1: the composition of two unitary backward errors over ℝ or ℂ
  (NASC.norm_conjTranspose_mul_sub_le_of_reductions, module NASC/EigenvalueMethods.lean).

The same modules state least squares perturbation and a Wedin-type bound with `sorry`. Its
modules are a cited source, not the specification.

## References

- [D] J. W. Demmel, *Applied Numerical Linear Algebra*, SIAM, 1997.
- [H] N. J. Higham, *Accuracy and Stability of Numerical Algorithms*, SIAM, 1996 (first
  edition).
- [HM] N. J. Higham and T. Mary, Mixed precision algorithms in numerical linear algebra,
  *Acta Numerica* 31 (2022), 347–414. Theorem, algorithm and equation numbers are those of the
  journal version, which numbers theorems and algorithms in separate sequences.
- [M] J.-M. Muller, N. Brunie, F. de Dinechin, C.-P. Jeannerod, M. Joldes, V. Lefèvre,
  G. Melquiond, N. Revol and S. Torres, *Handbook of Floating-Point Arithmetic*, 2nd ed.,
  Birkhäuser, 2018.
- [SS] G. W. Stewart and J.-G. Sun, *Matrix Perturbation Theory*, Academic Press, 1990.
- [TB] L. N. Trefethen and D. Bau, *Numerical Linear Algebra*, SIAM, 1997.
