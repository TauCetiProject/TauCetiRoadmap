# Roadmap: Multilevel and domain decomposition methods

**Summary.** This roadmap builds the exact convergence theory, before any rounding, of multigrid
methods, subspace correction and Schwarz preconditioners:
- the two-grid method for a hierarchy of matrices: the smoothing and approximation properties,
  two-grid convergence with a rate independent of the level, Richardson's iteration and
  Reusken's bound as smoothers;
- the multigrid cycle, its error recursion, and convergence of the W-cycle by a perturbation
  argument;
- symmetric multigrid in the energy norm: the coarse-grid correction as an energy projection,
  the sharp two-grid bound and the V-cycle bound of Braess and Hackbusch;
- multigrid for finite element discretizations of the Poisson problem, and full multigrid with an
  error of the order of the discretization error at a cost proportional to the number of unknowns;
- additive Schwarz preconditioners: the minimum-energy characterisation and the spectral bounds
  through stable decompositions, with the preconditioned conjugate gradient bound;
- successive subspace correction: the identity of Xu and Zikatanov, the two-level identity and
  the optimal coarse space;
- the abstract Schwarz theory of stable decompositions, strengthened Cauchy–Schwarz inequalities
  and local stability, for additive and multiplicative methods;
- the condition number bounds of overlapping two-level Schwarz methods and of the
  Bramble–Pasciak–Schatz, Neumann–Neumann, BDDC and FETI-DP methods.

The roadmap is a synthesis of Hackbusch's monograph on iterative solution, Brenner and Scott,
Xu and Zikatanov's survey of algebraic multigrid, and Toselli and Widlund (see
[References](#references)); it follows none of them section by section. Headlines that restate a
source result cite a theorem, equation or section with its printed page; corollaries and
adaptations carry a proof route.

It continues [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md),
which supplies the energy norm and Krylov spaces, and whose scope leaves multigrid and
preconditioning to this roadmap.
[KrylovSubspaceMethodsAndOptimalRelaxation](../KrylovSubspaceMethodsAndOptimalRelaxation/README.md)
supplies preconditioned conjugate gradients, and
[GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)
supplies the meshes, finite element spaces, inverse estimates and the Aubin–Nitsche bound that
the finite element applications use.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the other headlines are targets of the
same standing, stated in prose.

Suggested home: `TauCeti/Analysis/Matrix/IterativeMethods/` for Layers 1–5 and
`TauCeti/Analysis/InnerProductSpace/SubspaceCorrection/` for Layers 6–8.

## How to read the build

Layers 1–3 are algebraic multigrid theory for a hierarchy of matrices. Layer 1 isolates the two
estimates on which the two-grid method rests, the smoothing property of the smoother and the
approximation property of the coarse grid, and proves two-grid convergence from them. Layer 2
adds the recursion over levels and proves W-cycle convergence by perturbation of the two-grid
bound. Layer 3 treats symmetric methods in the energy norm, where the coarse-grid correction is a
projection and the V-cycle converges for every number of smoothing steps.

Layer 4 brings the finite element model problem: the stiffness matrices of nested Lagrange
spaces form a Galerkin hierarchy, and the inverse estimate and elliptic regularity give the
smoothing and approximation properties. Full multigrid then reaches the discretization error.

Layers 5–7 are the abstract theory of space decompositions. Layer 5 is the additive
preconditioner and its spectral bounds, Layer 6 the multiplicative (successive) correction with
its exact convergence rate, and Layer 7 the constants of Toselli and Widlund that bound both
variants. Layer 8 applies the abstract theory to overlapping and nonoverlapping domain
decompositions of the model problem.

The dependencies inside the layers: §1.2 uses §1.1; §1.3 uses §1.2; §1.4 uses §1.3; §2.1 uses
§1.1; §2.2 uses §§1.2, 2.1; §3.1 uses §1.1; §3.2 uses §§1.3, 2.1, 3.1; §3.3 uses §§1.3, 3.1;
§4.1 uses §§2.1, 3.1–3.3 and GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1–4.2, 5.3, 6.3;
§4.2 uses §4.1 and GalerkinMethodsAndLagrangeFiniteElements §6.2; §5.2 uses §5.1; §5.3 uses §5.2
and KrylovSubspaceMethodsAndOptimalRelaxation §§6.1, 6.3; §6.2 uses §6.1; §6.3 uses §6.2; §7.2
uses §7.1 and §5.1; §7.3 uses §§6.1, 7.2; §7.4 uses §7.1; §8.1 uses §§5.2, 7.2–7.4 and
GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1, 5.1; §8.2 uses §§5.2, 8.1; §8.3 uses §§7.2,
8.2.

## Conventions

The matrix conventions are those of IterativeMethodsForLinearSystems (Conventions and §3.4), and
the finite element carriers are those of GalerkinMethodsAndLagrangeFiniteElements (Conventions
and §§2.2, 4.1); this roadmap introduces no competing definition.

- **Matrices and scalars.** Layers 1–4 use matrices `Matrix (Fin n) (Fin n) 𝕜` over an `RCLike`
  field `𝕜`, acting on column vectors by `Matrix.mulVec`; Layer 5 uses real matrices.
- **Hierarchies.** A `LevelHierarchy` has, at each level `ℓ`, a size, a system matrix, a
  prolongation from level `ℓ` to level `ℓ + 1`, a restriction back, and the approximate inverse
  of a smoother. Level `0` is the coarsest, as in Hackbusch's numbering, and the two-grid step at
  fine level `ℓ + 1` uses the coarse level `ℓ`. Brenner and Scott number the coarsest level `1`.
  The smoother is the consistent iteration `x ↦ x + N (b − A x)` with iteration matrix
  `S = I − N A`; Hackbusch's smoother with iteration matrix `I − W⁻¹ A` has `N = W⁻¹`.
- **Norms.** The Euclidean norm of a vector is `energyNorm 1 v`, and the energy norm of a
  Hermitian positive definite `A` is `energyNorm A v`, both copied from
  IterativeMethodsForLinearSystems §3.4. Matrix norms are Mathlib's scoped spectral norm
  Matrix.Norms.L2Operator, opened only where a statement uses one. The energy operator norm
  `energyOpNorm A M` is the least `c ≥ 0` with `‖M v‖_A ≤ c ‖v‖_A`.
- **Energy spaces.** Layers 6–8 work in a finite-dimensional real inner product space whose inner
  product is the energy inner product `a(·, ·)`; the sources' `A`-orthogonal projections are
  then Mathlib's `Submodule.starProjection`, and adjoints are `ContinuousLinearMap.adjoint`. A
  matrix statement for `A` and a smoother `R` translates to this form with `T = R A`, whose
  symmetrisation `T̄ = T + T* − T* T` is `R̄ A` in the notation of Xu and Zikatanov.
- **Spectra.** Spectra are Mathlib's `spectrum`; the spectral radius of a symmetric two-grid
  matrix is stated as the greatest absolute value of a spectral point. Eigenvalues of a
  self-adjoint operator are Mathlib's `LinearMap.IsSymmetric.eigenvalues`, indexed by `Fin n` in
  decreasing order; the sources' ascending `μ_1 ≤ ⋯ ≤ μ_n` has `μ_{k+1}` at index `n − 1 − k`.
- **Orders.** The Loewner order of Hermitian matrices is written through `Matrix.PosSemidef` of a
  difference.
- **Inverses.** `A⁻¹` is Mathlib's inverse, `0` at a singular matrix, and `Ring.inverse` is `0` at
  a non-invertible operator; every statement containing an inverse carries a hypothesis that makes
  it genuine or is true at the junk value. The approximation property is written without
  division, as `‖A‖ ‖A⁻¹ − p A_c⁻¹ r‖ ≤ C_A`.
- **Schwarz spectral constants.** The spectral radius `ρ(ℰ)` of the matrix of strengthened
  Cauchy–Schwarz constants enters as the spectral norm `‖ℰ‖`, which equals `ρ(ℰ)` for the
  symmetric matrices of the sources and bounds it for any nonnegative matrix that satisfies the
  inequalities, since the symmetric minimum of `ℰ` and its transpose satisfies them too.

## Layer 1: the two-grid method

### 1.1 Hierarchies and the two-grid matrix

`smoother`, `coarseCorrection` and `twoGridMatrix` are the matrices `S = I − N A`,
`I − p A_ℓ⁻¹ r A_{ℓ+1}` and `M^TG(ν₁, ν₂) = S^ν₂ (I − p A_ℓ⁻¹ r A_{ℓ+1}) S^ν₁` of a
`LevelHierarchy` [Ha, (11.21) and (11.22a), Lemma 11.11 and (11.23), p. 274].

**Checks.**
- `twoGridMatrix_zero_eq`, a proved Check: with no post-smoothing and invertible `A_{ℓ+1}`,
  `M^TG(ν, 0) = (A⁻¹ − p A_c⁻¹ r)(A S^ν)` [Ha, proof of Theorem 11.35, p. 301].
- `A = [[2, −1], [−1, 2]]`, `p = (1, 1)ᵀ`, `r = pᵀ`, `A_c = r A p = 2`, Richardson's smoother with
  `N = I/3`: `‖M^TG(0, 0)‖ = 1` and `‖M^TG(1, 0)‖ = 0`, since the coarse grid removes `(1, 1)` and
  one smoothing step removes `(1, −1)`.

*Needs:* IterativeMethodsForLinearSystems Conventions; Mathlib `Matrix.nonsing_inv_mul`.

### 1.2 Smoothing, approximation and two-grid convergence

`HasSmoothingProperty H η` says that `η ≥ 0`, `η(ν) → 0`, and `‖A_ℓ S_ℓ^ν‖ ≤ η(ν) ‖A_ℓ‖` at every
fine level [Ha, Definition 11.25 with (11.58a–c), p. 294, for `ν̄ = ∞`].
`HasApproximationProperty H C_A` says that `‖A_ℓ‖ ‖A_ℓ⁻¹ − p A_{ℓ−1}⁻¹ r‖ ≤ C_A` at every fine
level [Ha, (11.63), p. 298].

- **Two-grid convergence** (`norm_twoGridMatrix_le`). If every level matrix is invertible and the
  smoothing and approximation properties hold, then `‖M^TG(ν, 0)‖ ≤ C_A η(ν)` at every level, and
  for every `ζ > 0` there is `ν₀` such that `‖M^TG(ν, 0)‖ ≤ ζ` for all `ν ≥ ν₀` and all levels
  [Ha, Theorem 11.35, p. 301].

**Checks.**
- The example of §1.1: `C_A = 1`, and the bound `C_A η₀(1) = 1/4` holds for the value `0`.
- A smoothing function that may be negative is excluded: on an empty level every norm is `0`,
  and a bound `C_A η(ν) < 0` would be false.

*Needs:* §1.1; Mathlib `Matrix.instL2OpNormedRing`.

### 1.3 Richardson's iteration

`richardsonEta ν` is `η₀(ν) = ν^ν/(ν + 1)^(ν + 1)`, with `η₀(0) = 1` [Ha, (11.56), p. 294].

- **The matrix polynomial bound** (`norm_mul_one_sub_pow_le`). For `0 ≤ X ≤ I`,
  `‖X (I − X)^ν‖ ≤ η₀(ν)` [Ha, Lemma 11.23(a), p. 294].
- **Asymptotics** (`richardsonEta_sub_isBigO`). `η₀(ν) = 1/(e ν) + O(ν⁻²)` [Ha, Lemma 11.23(b),
  p. 294].
- **Richardson smoothing** (`hasSmoothingProperty_richardson`). If every level matrix is positive
  definite and `N_ℓ = ‖A_ℓ‖⁻¹ I`, the smoothing property holds with `η = η₀` [Ha, (11.55a,b),
  p. 293, and Theorem 11.27, p. 294].

**Checks.**
- `η₀(0) = 1`, `η₀(1) = 1/4`, `η₀(2) = 4/27` and `η₀(3) = 27/256`.
- The bound is attained at `X = 1/(ν + 1)` in dimension one.
- Negative control: without `X ≤ I`, `X = 3` gives `|3 (−2)^ν|`, which grows.
- `ν² (η₀(ν) − 1/(e ν))` is `−0.1179`, `−0.1739` and `−0.1829` at `ν = 1, 10, 100`, tending to
  `−1/(2e) = −0.1839`.
- Richardson smoothing for `A = diag(1, 3)`, `N = I/3`: `‖A (I − A/3)‖ = 2/3` against
  `η₀(1) ‖A‖ = 3/4`, and `‖A (I − A/3)²‖ = 4/9 = η₀(2) ‖A‖`, attained at the eigenvalue `1`.

*Needs:* §1.2; Mathlib `Matrix.IsHermitian.eigenvalues`.

### 1.4 Other smoothers

- **Reusken's bound** (`norm_mul_smoother_pow_le_reusken`). If `W` is invertible,
  `‖I − 2 W⁻¹ A‖ ≤ 1` and `‖W‖ ≤ C ‖A‖`, then `‖A (I − W⁻¹ A)^ν‖ ≤ C √(2/(π ν)) ‖A‖` for
  `ν ≥ 1` [Ha, Theorem 11.30, (11.61a–c), p. 297, for the spectral norm; the source allows any
  operator norm].
- **Symmetric iterations** (`norm_mul_smoother_pow_le_of_loewner`). If `W` is positive definite
  and `γ W ≤ A ≤ Γ W` with `0 ≤ γ`, then `‖A (I − W⁻¹ A)^ν‖ ≤ ‖W‖ max(η₀(ν), Γ |1 − Γ|^ν)` [Ha,
  Lemma 11.48, p. 307]. The source assumes `Γ < 2`, the case in which the bound tends to `0`; the
  inequality holds for every `Γ`, since `|x (1 − x)^ν|` is at most `η₀(ν)` on `[0, 1]` and
  increasing on `[1, ∞)`.

**Checks.**
- Reusken for `A = diag(1, 3)`, `W = 3I`, `C = 1`: `‖I − 2 W⁻¹ A‖ = 1`, and
  `‖A (I − W⁻¹ A)^ν‖ = 2/3, 4/9` for `ν = 1, 2`, against `3 √(2/(π ν)) = 2.3937, 1.6926`.
- Without invertibility, `W⁻¹ = 0` makes the first two hypotheses hold for every `A` with
  `‖A‖ ≥ ‖W‖/C`, while the conclusion fails for large `ν`.
- Lemma 11.48 for `W = I`, `A = diag(1/2, 3/2)`, `γ = 1/2`, `Γ = 3/2`: `‖A (I − A)^ν‖ = 3/4, 3/8`
  for `ν = 1, 2`, equal to `max(η₀(ν), Γ |1 − Γ|^ν)`, attained by the term `Γ |1 − Γ|^ν`.
- Lemma 11.48 with `Γ ≥ 2`: `W = 1`, `A = 3`, `γ = Γ = 3` give `‖A (I − A)^ν‖ = 3 · 2^ν`, equal to
  the bound, which grows.
- Negative control for `0 ≤ γ`: `W = 1`, `A = −1`, `γ = −1`, `Γ = 0` give `‖A (I − A)^ν‖ = 2^ν`
  against the bound `η₀(ν)`.

*Needs:* §1.3.

## Layer 2: the multigrid cycle

### 2.1 The cycle and its error recursion

`multigridMatrix H ν₁ ν₂ γ ℓ` is `0` at level `0` and
`M_{ℓ+1} = S^ν₂ (I − p (I − M_ℓ^γ) A_ℓ⁻¹ r A_{ℓ+1}) S^ν₁` [Ha, (11.42a,b), p. 286].
`multigridIterate H ν₁ ν₂ γ ℓ b x` is one cycle: an exact solve at level `0`, and at level
`ℓ + 1` the steps `smooth` (`ν₁` times), restriction of the residual, `γ` cycles at level `ℓ`
from `0`, prolongation of the correction, and `ν₂` further smoothing steps [Ha, Theorem 11.19,
p. 286; BS, the kth level iteration of §6.3, p. 160, where `p = 1` is the V-cycle and `p = 2`
the W-cycle].

- **The error recursion** (`multigridIterate_sub_eq`). If every level matrix is invertible, one
  cycle maps the error `x − A_ℓ⁻¹ b` to `M_ℓ (x − A_ℓ⁻¹ b)`, and
  `M_{ℓ+1} = M^TG + S^ν₂ p M_ℓ^γ A_ℓ⁻¹ r A_{ℓ+1} S^ν₁` [Ha, Theorem 11.19, p. 286]. Route:
  induction on `ℓ`; `γ` cycles from `0` on `d = r (b − A x₁)` return
  `(I − M_ℓ^γ) A_ℓ⁻¹ d`.

**Checks.**
- `M₀ = 0`, and one cycle at level `0` returns `A₀⁻¹ b`: the coarsest level is solved exactly.
- The one-dimensional Poisson matrix of order `7` with the Galerkin hierarchy of orders `3, 1`
  under linear interpolation, `N = I/4`, `ν₁ = ν₂ = 1`, `γ = 2`, `b = (1, …, 1)`, `x = 0`: the
  solution is `(3.5, 6, 7.5, 8, 7.5, 6, 3.5)`, one cycle returns
  `(3.0602, 5.3817, 6.9136, 7.4977, 6.9136, 5.3817, 3.0602)`, and the error is `M_2` times the
  initial error to `10⁻¹⁵`; `M_2` has energy norm and spectral radius `0.3066`.

*Needs:* §1.1.

### 2.2 W-cycle convergence

- **The coarse-grid bound** (`norm_coarseSolve_le`). If `‖S^ν‖ ≤ C_S`, `C_p ≥ 0` and
  `‖x‖ ≤ C_p ‖p x‖`, then
  `‖A_ℓ⁻¹ r A_{ℓ+1} S^ν‖ ≤ C_p (C_S + ‖M^TG(ν, 0)‖)` [Ha, Lemma 11.39 and (11.67a–c), p. 302].
  Route: `p A_ℓ⁻¹ r A_{ℓ+1} S^ν = S^ν − M^TG(ν, 0)`.
- **The W-cycle recursion** (`le_of_wCycle_recursion`). If `γ ≥ 2`, `C γ > 1` and
  `0 ≤ ζ ≤ ((γ − 1)/γ)(C γ)^(−1/(γ−1))`, every nonnegative sequence with `z₀ = 0` and
  `z_{ℓ+1} ≤ ζ + C z_ℓ^γ` satisfies `z_ℓ ≤ γ ζ/(γ − 1) < 1` [Ha, Lemma 11.40 with (11.68c),
  p. 302].
- **W-cycle convergence** (`norm_multigridMatrix_le_of_wCycle`). If every level matrix is
  invertible, then under the smoothing and approximation properties, `‖S^ν‖ ≤ C_S` for `ν ≥ 1`,
  `C_p⁻¹ ‖x‖ ≤ ‖p x‖ ≤ C̄_p ‖x‖` and `γ ≥ 2`, for every `ζ > 0` there is `ν₀` such that
  `‖M_ℓ(ν, 0)‖ ≤ ζ` for all `ν ≥ ν₀` and all levels [Ha, Theorem 11.42, p. 303, case `ν̄ = ∞`].
  Route: (11.68a) with `C* = C_p C̄_p (C_S + 1)`, §1.2 and the recursion.

**Checks.**
- `γ = 2`, `C = 1`, `ζ = 1/4` (the threshold): `z = 0, 0.25, 0.3125, 0.3477, …` increases to
  `0.4995` after `2000` steps, below the bound `γ ζ/(γ − 1) = 1/2`, which is the fixed point.
- Negative control: `ζ = 0.26` is above the threshold, and the equality sequence overflows within
  `200` steps.
- Negative control: without `z ≥ 0` the statement fails, since `z₁ = −100` is allowed and then
  `z₂` may be `ζ + 10⁴`.
- Negative control for invertibility: every level of size `1` with `A_ℓ = 0`, `p = r = 1` and
  `N = 0` satisfies the other hypotheses with `η = 0`, `C_A = 0`, `C_S = C_p = C̄_p = 1`, while
  `0⁻¹ = 0` makes the cycle matrix at level `1` the identity for every `ν`.
- Negative control for `C_p ≥ 0`: on an empty coarse level `‖x‖ ≤ C_p ‖p x‖` holds with
  `C_p = −1`, and the coarse-grid bound would make a norm negative.

*Needs:* §§1.2, 2.1.

## Layer 3: symmetric multigrid in the energy norm

### 3.1 The Galerkin setting

`IsGalerkinLevel H ℓ` says that `A_{ℓ+1}` is positive definite, `r = pᴴ`, `A_ℓ = r A_{ℓ+1} p` and
`A_ℓ` is invertible [Ha, (11.75a,b), p. 304]. `IsSymmetricSmoother H W ℓ` says that `W_{ℓ+1}` is
Hermitian, `A_{ℓ+1} ≤ W_{ℓ+1}` and `N_{ℓ+1} = W_{ℓ+1}⁻¹` [Ha, (11.81), p. 308].
`energyOpNorm A M` is the energy operator norm of the Conventions.

- **The coarse-grid correction is an energy projection** (`posSemidef_inv_sub_coarse`). In the
  Galerkin setting `A⁻¹ − p A_c⁻¹ r ≥ 0` [Ha, Lemma 11.53 with (11.84a), p. 308].
- **The weighted approximation property** (`approximationProperty_weighted`). In the Galerkin
  setting with a symmetric smoother, `‖A‖ ‖A⁻¹ − p A_c⁻¹ r‖ ≤ C_A` and `‖W‖ ≤ C_W ‖A‖` give
  `A⁻¹ − p A_c⁻¹ r ≤ C_A C_W W⁻¹` [Ha, Remark 11.57, p. 309, in the form (11.83) of Lemma 11.52,
  p. 308]. Route: `A⁻¹ − p A_c⁻¹ r ≤ (C_A/‖A‖) I` and `W ≤ C_W ‖A‖ I`.

**Checks.**
- The example of §1.1: `A⁻¹ − p A_c⁻¹ r = [[1, −1], [−1, 1]]/6`, of norm `1/3`, and `‖A‖ = 3`.
- Negative control for `r = pᴴ`: the same `A` and `p` with `r = (1, 0)` give `A_c = 1` and
  `A⁻¹ − p A_c⁻¹ r = [[−1, 1], [−2, 2]]/3`, whose symmetric part has the eigenvalue `−0.3604`.
- `W = 4I` for the Poisson matrix of order `7`: `‖A‖ = 3.8478 ≤ 4`, so `A ≤ W`, and
  `C_W = 4/3.8478 = 1.0396`.

*Needs:* §1.1; Mathlib `Matrix.PosSemidef`, `Matrix.PosDef`.

### 3.2 Two-grid and V-cycle convergence

- **Symmetric two-grid convergence** (`symmetricTwoGrid_energyOpNorm`). In the Galerkin setting,
  with a symmetric smoother and `A⁻¹ − p A_c⁻¹ r ≤ C_A W⁻¹`, the two-grid matrix with `m ≥ 1` pre-
  and post-smoothing steps on a nonempty level has energy norm equal to its spectral radius, and
  with `ν = 2m` that norm is at most `C_A η₀(ν)` if `C_A ≤ 1 + ν` and `(1 − 1/C_A)^ν` otherwise;
  the bound is below `1` [Ha, Theorem 11.55, (11.86), p. 309].
- **V-cycle convergence** (`vCycle_energyOpNorm`). If these hypotheses hold at every fine level,
  the symmetric V-cycle with `m ≥ 1` pre- and post-smoothing steps has, at every nonempty level,
  energy norm equal to its spectral radius and at most `C_A/(C_A + 2m)` [Ha, Theorem 11.59,
  pp. 310–311; BS, Theorem 6.6.12, p. 169, gives the finite element form `C*/(m + C*)`].

**Checks.**
- The one-dimensional Poisson matrices of orders `15, 7, 3, 1` with linear interpolation and
  `W = 4I`: the fine two-grid `C_A` is `2`; for `m = 1` the two-grid energy norm is `0.25` against
  the bound `2 η₀(2) = 0.2963`, and the V-cycle energy norm is `0.6483` against `8/(8 + 2) = 0.8`
  with the largest level constant `C_A = 8`.
- The same hierarchy with `m = 2`: the two-grid energy norm is `0.0832` against
  `2 η₀(4) = 0.1638`, and the V-cycle energy norm is `0.4263` against `8/12 = 0.6667`; in both
  cases and for `m = 1` the energy norm equals the spectral radius to `10⁻¹⁵`.
- Negative control: with `m = 0` the two-grid matrix is the projection `I − p A_c⁻¹ r A`, of
  energy norm `1`, and no bound below `1` holds.

*Needs:* §§1.3, 2.1, 3.1.

### 3.3 One-sided smoothing in the energy norm

- **Two-grid convergence with Richardson smoothing** (`energyOpNorm_twoGridMatrix_le_richardson`).
  In the Galerkin setting, with `N = ‖A‖⁻¹ I` and `‖A‖ ‖A⁻¹ − p A_c⁻¹ r‖ ≤ C_A`,
  `‖M^TG(ν₁, ν₂)‖_A ≤ C_A √(η₀(2ν₁) η₀(2ν₂))` and `‖M^TG(ν₁, 0)‖_A ≤ √(C_A η₀(2ν₁))`
  [Ha, Theorem 11.47 and the estimate before it, p. 306, with (11.78a,b) for Richardson's
  iteration].

**Checks.**
- The Poisson matrix of order `7` over order `3`: `‖A‖ = 3.8478`, `C_A = 1.9239`; the energy norms
  for `(ν₁, ν₂) = (1, 1), (2, 2)` are `0.2306, 0.0758` against the bounds
  `C_A √(η₀(2ν₁) η₀(2ν₂))`, which are `0.2850, 0.1576`.
- One-sided: for `ν₁ = 1, 2` the energy norms `0.4802, 0.2753` are below the bounds
  `√(C_A η₀(2ν₁))`, which are `0.5339, 0.3970`.
- Negative control: the reading `√(C_A η₀(2ν₁) η₀(2ν₂))` of the two-sided bound gives `0.2055` at
  `(1, 1)`, below the energy norm `0.2306`.

*Needs:* §§1.3, 3.1.

## Layer 4: finite element multigrid

The model problem is the Poisson equation with homogeneous Dirichlet data on a convex polygon, on
nested quasi-uniform triangulations T_1 ⊂ T_2 ⊂ ⋯ with `h_k = h_{k−1}/2`, and the Lagrange
spaces of degree one of GalerkinMethodsAndLagrangeFiniteElements §§4.1–4.2 [BS, §6.1,
pp. 155–156]; full elliptic regularity is assumed for simplicity [BS, Remark 6.1.8, p. 156]. The
coarse-to-fine operator is the inclusion and the fine-to-coarse operator its transpose for the
mesh-dependent inner products [BS, Definition 6.2.1 with (6.2.2)–(6.2.3), p. 157, and
Definition 6.3.1, pp. 159–160]; in coordinates orthonormal for those inner products the level
operators form a Galerkin hierarchy in the sense of §3.1, and the smoother is Richardson's
iteration with a bound `Λ_k ≥ λ_max(A_k)` [BS, (6.3.2), p. 160].

### 4.1 Smoothing, approximation and the energy W-cycle

- **The spectral bound of the stiffness matrices.** `λ_max(A_k) ≤ C h_k⁻²` with `C` independent
  of `k` [BS, Lemma 6.2.8, p. 158]. Route: the global inverse estimate of
  GalerkinMethodsAndLagrangeFiniteElements §5.3.
- **The approximation property.** For the energy projection `P_{k−1}` onto the coarse space,
  the energy norm of `(I − P_{k−1}) v` is at most `C h_k` times the mesh-dependent norm of order
  two of `v` [BS, Lemma 6.4.3 and Corollary 6.4.4, p. 162]. Route: Aubin–Nitsche duality with the
  H² regularity hypothesis of GalerkinMethodsAndLagrangeFiniteElements §6.3, and Lemma 6.2.7 of
  BS, p. 157.
- **Two-grid convergence.** With `m` Richardson steps, `‖M^TG‖_A ≤ C* m^(−1/2)` with `C*`
  independent of `k` [BS, Theorem 6.5.8, p. 164]. Route: §3.3 with the two previous headlines.
- **W-cycle convergence from the two-grid bound** (`energyOpNorm_multigridMatrix_le_of_twoGrid`).
  In the Galerkin setting at every level, with `N_ℓ = Λ_ℓ⁻¹ I` and `Λ_ℓ ≥ ‖A_ℓ‖`, `γ ≥ 1` and
  `ζ ≥ 0`, if the two-grid energy norm with `m` pre-smoothing steps is at most `ζ − ζ^γ` at
  every level, the multigrid energy norm is at most `ζ` at every level [BS, proof of
  Theorem 6.5.9, p. 165, for `γ = 2`]. Route: §2.1; the energy norm of
  `p M^γ A_c⁻¹ r A S^m` is at most `‖M‖_{A_c}^γ`, since `p` is an energy isometry, `S` is
  energy-nonexpansive and `p A_c⁻¹ r A` is the energy projection.
- **The finite element W-cycle.** For every `0 < ζ < 1` and `m > (C*/(ζ − ζ²))²`, the W-cycle
  contracts the energy norm of the error by `ζ` at every level [BS, Theorem 6.5.9, p. 165].
  Route: the two previous headlines.
- **The finite element V-cycle.** The symmetric V-cycle with `m` smoothing steps contracts by
  `C*/(m + C*)` [BS, Theorem 6.6.12, p. 169]. Route: §3.2.

**Checks.**
- The Poisson hierarchy of orders `15, 7, 3, 1` with `Λ_ℓ = 4` and `γ = 2`: for `m = 16` the
  two-grid energy norms at the levels `1, 2, 3` are `0.2116, 0.1435, 0.1049`, at most `ζ − ζ²` for
  `ζ = 0.3041`, and the W-cycle energy norms `0.2116, 0.1442, 0.1049` are below `ζ`; for `m = 32`,
  `ζ = 0.1340` and the W-cycle energy norms are `0.1160, 0.1055, 0.0720`.
- Negative control for the hypothesis: for `m = 8` the two-grid energy norm `0.3436` at level `1`
  exceeds `1/4`, the largest value of `ζ − ζ²`, and the headline gives nothing.
- The Poisson hierarchy of orders `31, 15, 7, 3, 1` with `Λ_ℓ = 4`: the finest W-cycle energy norms
  for `m = 1, 2, 4, 8` decrease, `0.5796, 0.3545, 0.2139, 0.1499`.

*Needs:* §§2.1, 3.1–3.3; GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1–4.2, 5.3, 6.3.

### 4.2 Full multigrid

- **The full multigrid recursion** (`fullMultigrid_dyadic_error_le`). If `e₀ = 0` and
  `e_{k+1} ≤ ζ^r (c h_{k+1} + e_k)` with `h_{k+1} = h_k/2`, `h₀ ≥ 0`, `c ≥ 0`, `ζ ≥ 0` and
  `2 ζ^r < 1`, then `e_k ≤ c ζ^r/(1 − 2 ζ^r) h_k` [BS, proof of Theorem 6.7.1, p. 170]. Route:
  induction, since `ζ^r (c + 2 c ζ^r/(1 − 2 ζ^r)) = c ζ^r/(1 − 2 ζ^r)`.
- **Full multigrid convergence.** If the level iteration contracts the energy norm by `ζ` at every
  level and `2 ζ^r < 1`, the full multigrid approximation satisfies `‖u_k − û_k‖_A ≤ C h_k |u|_{H²}`
  [BS, Theorem 6.7.1, p. 170]. Route: the recursion with `c = 3 C₀ |u|_{H²}`, from the energy
  error bound `‖u − u_k‖_A ≤ C₀ h_k |u|_{H²}` of GalerkinMethodsAndLagrangeFiniteElements §6.2 at
  levels `k` and `k − 1`.
- **The work recursion** (`fullMultigrid_work_le`). Let `n_k ≥ 0` grow geometrically,
  `4^k n_j ≤ c_n 4^j n_k` for `j ≤ k`, and let `C, c_n, r ≥ 0` and `0 ≤ p < 4`. If `W₀ ≤ C n₀`,
  `W_{k+1} ≤ C n_{k+1} + p W_k`, `Ŵ₀ ≤ r W₀` and `Ŵ_{k+1} ≤ Ŵ_k + r W_{k+1}`, then
  `W_k ≤ 4 C c_n/(4 − p) n_k` and `Ŵ_k ≤ 16 r C c_n²/(3 (4 − p)) n_k` [BS, proof of
  Proposition 6.7.4 with (6.7.3) and (6.7.5)–(6.7.6), p. 171]. With `n_k` the number of unknowns
  at level `k`, `W_k` the work of the level iteration with `p` coarse cycles and `Ŵ_k` that of full
  multigrid with `r` iterations per level, this is the bound `O(n_k)` of the source; the operation
  counts that give the two recursions are not a target (see
  [Beyond this roadmap](#beyond-this-roadmap)). Route: unroll both recursions and sum the
  geometric series in `p/4` and `1/4`.

**Checks.**
- `ζ^r = 1/4`, `c = 1`, equality in the recursion: `e_k/h_k` tends to `0.5 = c ζ^r/(1 − 2 ζ^r)`.
- Negative control: `ζ^r = 1/2` violates `2 ζ^r < 1`, and `e_k/h_k = 15` after `30` levels,
  growing linearly.
- The work recursion with equality, `n_k = 4^k`, `C = c_n = r = 1`, `p = 2` (the W-cycle):
  `W_k/n_k` and `Ŵ_k/n_k` tend to the bounds `2` and `8/3`.
- Negative control: `p = 4` gives `W_k = (k + 1) 4^k`, not `O(n_k)`.

*Needs:* §4.1; GalerkinMethodsAndLagrangeFiniteElements §6.2.

## Layer 5: additive Schwarz preconditioners

### 5.1 The preconditioner

`additiveSchwarz I B` is `B = ∑ⱼ Iⱼ Bⱼ⁻¹ Iⱼᵀ` for maps `Iⱼ` from auxiliary spaces and positive
definite `Bⱼ` [BS, (7.1.7)–(7.1.8), p. 176, in the matrix form of Remark 7.1.10, p. 176].
`SpansSpace I` says that every vector is a sum `∑ⱼ Iⱼ vⱼ` [BS, (7.1.9), p. 176].

- **Positive definiteness** (`additiveSchwarz_posDef`). If the `Bⱼ` are positive definite and the
  `Iⱼ` span, `B` is positive definite [BS, Lemma 7.1.11, pp. 176–177].
- **The minimum-energy characterisation** (`isLeast_inv_additiveSchwarz`). `vᵀ B⁻¹ v` is the least
  value of `∑ⱼ vⱼᵀ Bⱼ vⱼ` over decompositions `v = ∑ⱼ Iⱼ vⱼ`, attained at `vⱼ = Bⱼ⁻¹ Iⱼᵀ B⁻¹ v`
  [BS, Lemma 7.1.14 with (7.1.18)–(7.1.19), pp. 177–178; XZ, Theorem 4.4, p. 613; TW, Lemma 2.5,
  (2.13), p. 41].

**Checks.**
- Jacobi for `A = [[2, −1], [−1, 2]]`: `I₀ = e₀`, `I₁ = e₁`, `B₀ = B₁ = 2`, `B = I/2`; for
  `v = (1, 1)`, `vᵀ B⁻¹ v = 4`, attained at `v₀ = v₁ = 1`.
- `I₀ = e₀`, `I₁ = (1, 1)ᵀ`, `B₀ = B₁ = 2`: `B = [[1, 1/2], [1/2, 1/2]]`, and for `v = (1, 1)`,
  `vᵀ B⁻¹ v = 2`, attained at `v₀ = 0`, `v₁ = 1`.
- Negative control: without spanning, `B` is singular, `B⁻¹ = 0`, and a vector outside the span
  has no decomposition, so the set of energies is empty.

*Needs:* Mathlib `Matrix.PosDef`, `Matrix.nonsing_inv_mul`.

### 5.2 Spectral bounds

- **Positivity** (`spectrum_additiveSchwarz_mul_pos`). For positive definite `A` and `Bⱼ` and
  spanning `Iⱼ`, every eigenvalue of `B A` is positive [BS, Theorem 7.1.20, p. 178].
- **The spectral bounds** (`additiveSchwarz_spectral_bounds`). For positive definite `A` and
  `Bⱼ`, if every `v` has a decomposition
  with `∑ⱼ vⱼᵀ Bⱼ vⱼ ≤ K₀ vᵀ A v` and every decomposition satisfies `vᵀ A v ≤ K₁ ∑ⱼ vⱼᵀ Bⱼ vⱼ`,
  then `K₀⁻¹ B⁻¹ ≤ A ≤ K₁ B⁻¹`, and the spectrum of `B A` lies in `[K₀⁻¹, K₁]` [BS,
  Theorem 7.1.20, (7.1.21)–(7.1.22), p. 178]. Route: §5.1 and the Rayleigh quotient of `B A` in
  the inner product `vᵀ B⁻¹ w`.

**Checks.**
- Both families of §5.1: `B A` has the eigenvalues `1/2` and `3/2`; the least constants are
  `K₀ = λ_max(A⁻¹ B⁻¹) = 2` and `K₁ = λ_max(B A) = 3/2`, so the bounds are attained.
- One space with `I₁ = I` and `B₁ = A`: `B = A⁻¹`, and `K₀ = K₁ = 1`.
- Negative control: `K₀ = 1` fails for the Jacobi family, since `v = (1, 1)` has least energy
  `4 > vᵀ A v = 2`.

*Needs:* §5.1.

### 5.3 Preconditioned conjugate gradients

- **The Schwarz-preconditioned bound** (`IsPCGIterate.energyNorm_sub_le_additiveSchwarz`). Under
  the hypotheses of §5.2, every `k`-th preconditioned conjugate gradient iterate with
  preconditioner matrix `B⁻¹` satisfies
  `‖x − A⁻¹ b‖_A ≤ 2 ((√κ − 1)/(√κ + 1))^k ‖x₀ − A⁻¹ b‖_A` with `κ = K₀ K₁` [BS, §7.1, p. 176,
  with Theorem 7.1.20, p. 178]. Route: KrylovSubspaceMethodsAndOptimalRelaxation §6.3 with
  `M = B⁻¹`, `γ = K₀⁻¹` and `Γ = K₁`, using §5.2; for an empty index both sides are `0`.

**Checks.**
- `K₀ = K₁ = 1`: the bound is `0` for `k ≥ 1`, matching the exact solve of the example of §5.2.
- `IsPCGIterate` is the verbatim copy of KrylovSubspaceMethodsAndOptimalRelaxation §6.1, so the
  preconditioner enters as the matrix `M = B⁻¹`, not `B`.
- The Jacobi family of §5.1, `b = (1, 0)`, `x₀ = 0`: `κ = 3`, and the first iterate has error
  ratio `0.5` against `2 (√3 − 1)/(√3 + 1) = 0.5359`.

*Needs:* §5.2; KrylovSubspaceMethodsAndOptimalRelaxation §§6.1, 6.3.

## Layer 6: successive subspace correction

### 6.1 The Xu–Zikatanov identity

`sweep P` is the product `(I − P_{n−1}) ⋯ (I − P₀)` [XZ, (4.18), p. 613; TW, proof of
Theorem 2.9, p. 44].
`xzConstant W` is `c₀ = sup_{‖v‖=1} inf_{v = ∑ vᵢ} ∑ᵢ ‖Pᵢ ∑_{j>i} vⱼ‖²` for the orthogonal
projections `Pᵢ` onto subspaces `Wᵢ`, the infimum over decompositions with `vᵢ ∈ Wᵢ`.

- **The identity** (`norm_sweep_sq_eq_xuZikatanov`). For subspaces spanning `V`,
  `‖(I − P_{n−1}) ⋯ (I − P₀)‖² = 1 − 1/(1 + c₀)`, and the norm is below `1` [XZ, Theorem 4.5,
  (4.22), p. 613, with the exact-solver form (4.26) of `c₀`, p. 614].

**Checks.**
- With no subspaces the error operator is the identity.
- Two lines in the plane at angle `π/3`: `‖E‖² = 1/4` and `c₀ = cot²(π/3) = 1/3`.
- Two orthogonal lines: `(I − P₁)(I − P₀) = 0` and `c₀ = 0`.
- Negative control: without spanning, `I − P₀` with a proper `W₀` has norm `1`.

*Needs:* Mathlib `Submodule.starProjection`.

### 6.2 The two-level identity

`symmetrized T` is `T̄ = T + T* − T* T`, and `twoLevelConstant T V_c` is
`K(V_c) = sup_{‖v‖=1} inf_{v_c ∈ V_c} ⟨T̄⁻¹ (v − v_c), v − v_c⟩` [XZ, (5.16), p. 620].

- **Convergence of the smoother** (`norm_one_sub_lt_one_iff`). `‖I − T‖ < 1` exactly when `T̄` is
  positive definite [XZ, Theorem 4.1(a) with (4.5)–(4.7), p. 610, where the sentence before the
  theorem prints 0 for 1 as the bound on the spectral radius].
- **The two-level identity** (`norm_twoLevel_sq_eq_coarseOptimization`). If `‖I − T‖ < 1` and
  `V_c ≠ V`, the exact two-level method satisfies `‖(I − T)(I − Π_c)‖² = 1 − 1/K(V_c)` [XZ,
  Lemma 5.2, (5.12), p. 619, and Theorem 5.3, (5.15)–(5.16), p. 620, in the definite case].

**Checks.**
- `one_sub_symmetrized`, a proved Check: `I − T̄ = (I − T)* (I − T)` [XZ, (4.6), p. 610].
- `T = [[0.5, 0.3], [0, 0.5]]`, `V_c = span (1, 1)`: `‖I − T‖ = 0.6720`, `T̄` has the eigenvalues
  `0.5484, 0.8616`, and `‖(I − T)(I − Π_c)‖² = 0.445 = 1 − 1/K(V_c)` with `K(V_c) = 1.8018`.
- `T = 2I`: `‖I − T‖ = 1` and `T̄ = 0`, so both sides of the smoother criterion fail; `T = I/2`
  gives `0.5` and `T̄ = (3/4) I`, and both hold.
- Negative control: for `V_c = V` the left side is `0` and `K(V) = 0`, so Lean's `1 − 1/0 = 1`
  makes the identity false; the hypothesis `V_c ≠ V` is needed.

*Needs:* §6.1; Mathlib `ContinuousLinearMap.adjoint`.

### 6.3 The optimal coarse space

- **The optimal coarse space** (`isLeast_twoLevel_coarseSpace`). Let `T` be any operator,
  `dim V = n` and `n_c < n`. Among coarse spaces of dimension `n_c`, the least value of
  `‖(I − T)(I − Π_c)‖²` is `1 − μ_{n_c+1}`, where `μ_1 ≤ ⋯ ≤ μ_n` are the eigenvalues of `T̄`,
  and it is attained by the span of the eigenvectors of `μ_1, …, μ_{n_c}` [XZ, Theorem 5.6,
  (5.19)–(5.20), pp. 622–623, where `‖I − T‖ < 1` is assumed]. In Mathlib's decreasing order
  `μ_{n_c+1}` has index `n − 1 − n_c`. Route: `‖(I − T)(I − Π_c)‖²` is the largest value of
  `1 − ⟨T̄ v, v⟩` over unit `v ⟂ V_c`, and the Courant–Fischer principle for `T̄` applies to every
  `T`.

**Checks.**
- `isSelfAdjoint_symmetrized`, a proved Check: `T̄` is self-adjoint.
- `T = diag(0.5, 0.2, 0.9)`: `T̄ = diag(0.75, 0.36, 0.99)`, and the optimal values for
  `n_c = 0, 1, 2` are `0.64, 0.25, 0.01`.
- Negative control: for the same `T` and `n_c = 1`, the coarse space `span e₀` gives `0.64`, above
  the optimum `0.25` of `span e₁`.
- `T = 2I`, where `‖I − T‖ = 1`: `T̄ = 0`, and every coarse space `V_c ≠ V` gives `1 = 1 − 0`.

*Needs:* §6.2; Mathlib `LinearMap.IsSymmetric.eigenvalues`,
`LinearMap.IsSymmetric.eigenvectorBasis`.

## Layer 7: the abstract Schwarz theory

### 7.1 The three assumptions

The space `V` carries the energy inner product `a`, the local spaces `Vᵢ`, `0 ≤ i ≤ N`, carry
inner products `ãᵢ`, and `Rt i : Vᵢ → V` are the extension maps; index `0` is the coarse space
[TW, §2.2, pp. 35–37]. `schwarzOp Rt i` is `Pᵢ = Rᵢᵀ P̃ᵢ` with `P̃ᵢ` the adjoint of `Rᵢᵀ`
[TW, (2.8)–(2.10), pp. 37–38]. The assumptions [TW, Assumptions 2.2–2.4, p. 40]:
- `IsStableDecomposition Rt C₀`: every `u` is `∑ᵢ Rᵢᵀ uᵢ` with `∑ᵢ ãᵢ(uᵢ, uᵢ) ≤ C₀² a(u, u)`;
- `IsStrengthenedCauchySchwarz Rt ε`: `0 ≤ εᵢⱼ ≤ 1` and
  `|a(Rᵢᵀ uᵢ, Rⱼᵀ uⱼ)| ≤ εᵢⱼ ‖Rᵢᵀ uᵢ‖_a ‖Rⱼᵀ uⱼ‖_a` for `1 ≤ i, j ≤ N`;
- `IsLocallyStable Rt ω`: `ω > 0` and `a(Rᵢᵀ uᵢ, Rᵢᵀ uᵢ) ≤ ω ãᵢ(uᵢ, uᵢ)` on the range of `P̃ᵢ`.

**Checks.**
- Orthogonal ranges with exact solvers `ãᵢ = a`: `C₀ = 1`, `ε = I` and `ω = 1`.
- In `ℝ²`, `V₀ = 0`, `V₁ = span e₀` and `V₂ = span (1/2, √3/2)` with exact solvers: `C₀² = 2`,
  `ε = [[1, 1/2], [1/2, 1]]` and `ω = 1`; with `ãᵢ = a/(3/2)` instead, `C₀² = 4/3` and `ω = 3/2`.
- Negative control: one space `V₀ = V` with `ã₀ = a/2` is locally stable only for `ω ≥ 2`.

*Needs:* Mathlib `ContinuousLinearMap.adjoint`.

### 7.2 The additive operator

- **The lower bound** (`schwarz_lower`). Under a stable decomposition,
  `a(P_ad u, u) ≥ C₀⁻² a(u, u)`, and `a(P_ad⁻¹ u, u)` is the least value of `∑ᵢ ãᵢ(uᵢ, uᵢ)` over
  decompositions [TW, Lemma 2.5, (2.12)–(2.13), p. 41].
- **The upper bound** (`schwarz_upper`). Under Assumptions 2.3 and 2.4, `‖Pᵢ‖ ≤ ω` and
  `a(P_ad u, u) ≤ ω (ρ(ε) + 1) a(u, u)` [TW, Lemma 2.6, p. 42], with `ρ(ε)` replaced by `‖ε‖` as in
  the Conventions.
- **The condition number bound** (`spectrum_schwarz_subset`). Under Assumptions 2.2–2.4 the
  spectrum of `P_ad` lies in `[C₀⁻², ω (‖ε‖ + 1)]`, so `κ(P_ad) ≤ C₀² ω (‖ε‖ + 1)` [TW,
  Theorem 2.7, p. 43].

**Checks.**
- The two lines of §7.1 with exact solvers: `P_ad` has the spectrum `{1/2, 3/2}`, inside
  `[C₀⁻², ω (‖ε‖ + 1)] = [1/2, 5/2]`; with `ãᵢ = a/(3/2)`, the spectrum `{3/4, 9/4}` lies in
  `[3/4, 15/4]`.
- Orthogonal ranges with exact solvers: `P_ad = I`, `C₀ = ω = 1`, `ε = I`, and the bounds `[1, 2]`.

*Needs:* §§5.1, 7.1.

### 7.3 The multiplicative operator

- **The multiplicative bound** (`norm_sweep_schwarz_sq_le`). Under Assumptions 2.2–2.4 with
  `ω < 2` and `C₀ > 0`, `E = (I − P_N) ⋯ (I − P₀)` satisfies
  `‖E‖_a² ≤ 1 − (2 − ω)/((2 ω̃² ρ(ε)² + 1) C₀²) < 1` with `ω̃ = max(1, ω)` [TW, Theorem 2.9, p. 44,
  proof to p. 46]. The hypothesis `C₀ > 0` excludes only the zero space, where `C₀ = 0` is
  allowed and Lean's `x/0 = 0` makes the bound `1`.

**Checks.**
- The two lines of §7.1: with exact solvers `‖E‖² = 1/4`, against the bound `1 − 1/11 = 0.9091`;
  with `ãᵢ = a/(3/2)`, `ω̃ = 3/2` and `‖E‖² = 0.5206` against `0.9663`.
- Negative control: one space `V₀ = V` with `ã₀ = a/2` has `ω = 2` and `E = −I`, of norm `1`;
  at `ω = 2` the bound is `1`.

*Needs:* §§6.1, 7.2.

### 7.4 Colouring

- **Colouring** (`norm_le_of_card_row_support_le`). A symmetric matrix with entries in `[0, 1]`
  and at most `N_c` nonzero entries in each row has `‖ε‖ ≤ N_c` [TW, Lemma 2.10, p. 47]. The
  hypothesis is the row count of the lemma, not the colouring of the subspaces that precedes it:
  a colouring with `N_c` colours in which equal colours are orthogonal does not bound the number
  of nonzero entries in a row.

**Checks.**
- The all-ones matrix of order `3` has `N_c = 3` and norm `3`, so the bound is attained.
- The tridiagonal matrix of ones of order `4` has `N_c = 3` and norm `1 + 2 cos(π/5) = 2.618`.
- Negative control: the nonsymmetric matrix of order `6` with a single column of ones has one
  nonzero entry per row and spectral norm `√6 = 2.449`; for the spectral radius the source's
  row-sum argument needs no symmetry, but for the spectral norm it does.

*Needs:* §7.1; Mathlib `Matrix.IsHermitian`.

## Layer 8: domain decomposition for the model problem

### 8.1 Overlapping two-level Schwarz

The setting: the Poisson problem with linear elements on a quasi-uniform fine mesh of size `h`,
a coarse mesh of size `H` refined by it, and overlapping subdomains `Ωⱼ` aligned with the fine
mesh, with a partition of unity of gradient at most `C/δ` and at most N_C subdomains at each
point [BS, (7.4.1)–(7.4.10), pp. 186–187; TW, §§3.1–3.3, pp. 55–59, Assumptions 3.1, 3.2 and
3.5].

- **Decomposition.** The local spaces span the fine space [BS, Lemma 7.4.12, p. 187].
- **The two-level bound in two dimensions.** `κ(B_TL A_h) ≤ C (1 + H/δ)²` with `C` independent of
  `h`, `H`, `δ` and the number of subdomains [BS, Theorem 7.4.28, p. 191]. Route: §5.2, with a
  stable decomposition from the partition of unity, the nodal interpolant of
  GalerkinMethodsAndLagrangeFiniteElements §5.1 and the colouring of §7.4.
- **The linear bound.** For subdomains of diameter `Hᵢ` with overlap `δᵢ` and a colouring with
  `N_c` colours, `κ(P_ad) ≤ C (1 + H/δ)` with `H/δ = maxᵢ Hᵢ/δᵢ`, in two and three dimensions
  [TW, Theorem 3.13, p. 69; BS, Remark 7.4.29, p. 191].
- **Sharpness of the linear bound.** On the unit square, with nested uniform triangulations of
  sizes `h = 2^(−k) < H = 2^(−K)`, the nonoverlapping partition equal to the coarse triangulation,
  and `δ/h` at most a given `M`, there is `c > 0` depending only on `M` such that
  `κ(P_ad) ≥ c H/δ` for all `K < k` [TW, p. 70, which prints `K > k`].
- **Multiplicative and hybrid variants.** They converge at rates given by §7.3 [TW, p. 55].

*Needs:* §§5.2, 7.2–7.4; GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1, 5.1.

### 8.2 Nonoverlapping methods in two dimensions

The setting: nonoverlapping shape-regular polygonal subdomains of diameter about `H`, a
quasi-uniform mesh aligned with them, and the Schur complement S_h on the interface [BS,
(7.5.1)–(7.5.4), pp. 191–192, and (7.5.18), p. 193].

- **BPS.** `κ(B_BPS S_h) ≤ C (1 + ln(H/h))²` with `C` independent of `h`, `H` and the number of
  subdomains [BS, Theorem 7.6.20, p. 201].
- **Neumann–Neumann with a coarse space.** The same bound [BS, Theorem 7.7.16, p. 205].
- **The averaging bounds** (`bddc_averaging_spectral_bounds`). If `J : H → W` is an isometric
  embedding, `E : W → H` satisfies `E ∘ J = id` and `‖E w‖ ≤ c ‖w‖`, then
  `‖u‖² ≤ ⟨E E* u, u⟩ ≤ c² ‖u‖²` [BS, (7.8.9)–(7.8.11), p. 207, and the proof of Lemma 7.8.13,
  p. 208, in operator form]. With `H` the interface space in the inner product of S_h, `W` the
  space of piecewise discrete harmonic functions continuous at the cross points in the inner
  product of S_c, `J` the inclusion and `E` the averaging operator P_Γ, `E E*` is
  B_BDDC S_h.
- **BDDC.** `1 ≤ λ_min(B_BDDC S_h)` and `κ(B_BDDC S_h) ≤ C (1 + ln(H/h))²` [BS, Lemma 7.8.11,
  p. 207, Lemma 7.8.13, p. 208, Theorem 7.8.19, p. 210].
  Route: the averaging bounds with `c ≤ C (1 + ln(H/h))`.

**Checks.**
- `E = J*` for a unitary `J`: `c = 1` and `E E* = I`, matching the case of the exact
  preconditioner.
- Negative control: without `E ∘ J = id`, `E = 0` gives `⟨E E* u, u⟩ = 0 < ‖u‖²`.
- `H = ℝ`, `W = ℝ²`, `J u = (u, 0)`, `E w = w₀ + w₁`: `E ∘ J = id`, `c = √2` and `E E* = 2`, so
  `⟨E E* u, u⟩ = 2 u² = c² u²` attains the upper bound.

*Needs:* §§5.2, 8.1.

### 8.3 Three dimensions and FETI-DP

For `−∇·(ρ ∇u)` with `ρ` equal to a positive constant `ρᵢ` on each subdomain:
- **Balancing Neumann–Neumann.** If no subdomain boundary meets the Dirichlet boundary in only a
  point or a few points, `κ ≤ C (1 + log(H/h))²` with `C` independent of `h`, `H` and the `ρᵢ`, and
  the smallest eigenvalue is exactly `1` [TW, Assumption 6.1, p. 136, Theorem 6.4 and Remark 6.5,
  p. 143]. Route: §§7.2–7.3 for the hybrid method.
- **FETI-DP.** With the Dirichlet preconditioner and primal constraints at the subdomain vertices
  and the averages over all edges and faces, `κ ≤ C (1 + log(H/h))²` in three dimensions; with
  primal vertex values the same bound holds in two dimensions [TW, p. 166, Algorithm 6.24, p. 170,
  and Theorem 6.35, p. 180].
- **BDDC and FETI-DP.** Apart from the eigenvalue `1`, the preconditioned BDDC and FETI-DP
  operators with corresponding primal constraints have the same spectrum [BS, Remark 7.8.20,
  p. 210, which states it with references to Mandel, Dohrmann and Tezaur and to Li and Widlund].

*Needs:* §§7.2, 8.2.

## Downstream consumers

- Discretizations of elliptic and parabolic problems consume the V-cycle and W-cycle bounds
  (§§3.2, 4.1) and full multigrid (§4.2) as solvers of optimal complexity.
- Boundary element and mixed finite element solvers consume the abstract Schwarz theory
  (Layers 5 and 7) and the additive preconditioner with conjugate gradients (§5.3).
- Algebraic multigrid and coarse-space design consume the two-level identity and the optimal
  coarse space (§§6.2–6.3).

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns multigrid hierarchies, the two-grid and multigrid
iteration matrices and cycles, the smoothing and approximation properties, Richardson and
Reusken smoothing, W-cycle and V-cycle convergence, the energy-norm theory of symmetric
multigrid, finite element multigrid and full multigrid for the model problem, the additive
Schwarz preconditioner and its spectral bounds, successive subspace correction with the
Xu–Zikatanov and two-level identities and the optimal coarse space, the abstract Schwarz theory,
and the condition number bounds of overlapping and nonoverlapping domain decomposition methods.

Inputs, not restated:
- Mathlib: matrices, `Matrix.PosDef` and `Matrix.PosSemidef`, the scoped spectral norm,
  `spectrum`, inner product spaces, `ContinuousLinearMap.adjoint`, `Submodule.starProjection`,
  `Ring.inverse`, and the eigenvalues and eigenvector bases of self-adjoint operators.
- [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md): the energy
  norm (§3.4) and Krylov spaces (§4.1).
- Preconditioned conjugate gradient iterates (§6.1) and their bound (§6.3), from
[KrylovSubspaceMethodsAndOptimalRelaxation](../KrylovSubspaceMethodsAndOptimalRelaxation/README.md).
- From
  [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md):
  simplicial meshes and shape regularity (§2.2), Lagrange spaces and their conformity
  (§§4.1–4.2), nodal interpolation (§5.1), the global inverse estimate (§5.3), the energy error
  bound (§6.2) and the Aubin–Nitsche bound with its regularity hypothesis (§6.3).

Left to other roadmaps:
- the conjugate gradient bound and stationary iterations
  ([IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md));
- preconditioned conjugate gradients, Layer 6 of
[KrylovSubspaceMethodsAndOptimalRelaxation](../KrylovSubspaceMethodsAndOptimalRelaxation/README.md);
- finite element spaces, interpolation, inverse estimates and Galerkin error bounds, in
  [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md);
- elliptic regularity, which enters only as a hypothesis.

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap).

## Exact supplier contracts

### From Mathlib

- `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.IsHermitian`, `Matrix.nonsing_inv_mul`.
- The scoped spectral norm Matrix.Norms.L2Operator, whose instance is
  `Matrix.instL2OpNormedRing`; `spectrum`.
- `ContinuousLinearMap.adjoint`, `Submodule.starProjection`, `Ring.inverse`.
- `LinearMap.IsSymmetric.eigenvalues`, `LinearMap.IsSymmetric.eigenvalues_antitone` and
  `LinearMap.IsSymmetric.eigenvectorBasis`.

### From Tau Ceti

Nothing beyond the pinned library is consumed.

### From [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md)

- §3.4: `energyNorm`, copied verbatim.
- §4.1: `krylov`, copied verbatim.

### From [KrylovSubspaceMethodsAndOptimalRelaxation](../KrylovSubspaceMethodsAndOptimalRelaxation/README.md)

- §6.1: `IsPCGIterate`, copied verbatim;
- §6.3: for Hermitian `A`, positive definite `M` and `γ M ≤ A ≤ Γ M` with `0 < γ ≤ Γ`, the bound
  `‖x − A⁻¹ b‖_A ≤ 2 ((√κ − 1)/(√κ + 1))^k ‖x₀ − A⁻¹ b‖_A` with `κ = Γ/γ` for every `k`-th
  preconditioned iterate.

### From [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)

- §2.2: simplicial meshes, mesh size, shape regularity and quasi-uniformity;
- §§4.1–4.2: Lagrange spaces and their conformity in the Sobolev space with zero trace;
- §5.1: the nodal interpolant and its error bounds;
- §5.3: the global inverse estimate on quasi-uniform meshes;
- §6.2: the energy error bound of the Galerkin solution of order `h` for H² solutions;
- §6.3: the Aubin–Nitsche bound of order `h²` in L² under the adjoint H² regularity hypothesis.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Multilevel additive preconditioners** (BPX and the hierarchical basis preconditioner) [BS,
  §§7.2–7.3], whose stable decompositions need norm equivalences across all levels.
- **Multigrid without regularity**, for nonconvex domains and nonsmooth coefficients, where the
  approximation property holds only in a weakened form.
- **Algebraic multigrid coarsening** (strength of connection, aggregation) and the convergence
  theory of nonsymmetric multigrid.
- **One-level FETI methods**, whose bound `C (1 + log(H/h))²` is proved in [TW, Theorems 6.15 and
  6.21, pp. 154–159].
- **The fictitious space lemma and auxiliary space preconditioning** [XZ, Lemma 6.1, p. 633, and
  Theorem 6.3, p. 634].
- **Inexact local and coarse solvers** for the domain decomposition methods of Layer 8.
- **Lower bounds for the logarithmic bounds of §8.2**, which Brenner and Scott call sharp with
  references to Brenner and Sung and to Brenner [BS, Remarks 7.6.21, 7.7.17 and 7.8.20,
  pp. 201, 205, 210].
- **Operation counts** of the multigrid and domain decomposition algorithms, which need a cost
  model; §4.2 bounds the work only through its recursion.
- **Rounding errors** and parallel complexity.

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves without `sorry` in `NASC/Multilevel.lean`, in operator form: the
two-grid bound of §1.2 (NASC.norm_twoGrid_le); the symmetric two-grid bound `C η₀(2m)` of §3.2
for a positive smoother (NASC.norm_symmetricTwoGrid_le); a W-cycle recursion bound of the kind
of §2.2 (NASC.exists_wCycle_uniform_bound); the full multigrid recursion of §4.2 in a different
form (NASC.fullMultigrid_dyadic_error_le); the minimum-energy characterisation of §5.1 in Lions'
form (NASC.exists_additiveInverse_isLeast_energy); the Xu–Zikatanov identity of §6.1
(NASC.norm_projectionSweep_sq_eq_xuZikatanov); the two-level identity of §6.2 with the
hypothesis `V_c ≠ V` (NASC.norm_twoLevel_sq_eq_coarseOptimization); the additive Schwarz bounds
of §§5.2 and 7.2 for exact solvers (NASC.schwarz_rayleigh_bounds); an abstract overlapping
condition bound of the kind of §8.1 (NASC.schwarz_condition_bound_of_overlap_decomposition); and
the averaging bounds of §8.2 with the logarithmic constant (NASC.bddc_averaging_spectral_bounds).
Its modules are a cited source, not the specification.

## References

- [BS] S. C. Brenner, L. R. Scott, *The Mathematical Theory of Finite Element Methods*, 3rd ed.,
  Texts in Applied Mathematics 15, Springer, 2008, chapters 6–7.
- [Ha] W. Hackbusch, *Iterative Solution of Large Sparse Systems of Equations*, 2nd ed., Applied
  Mathematical Sciences 95, Springer, 2016, chapter 11.
- [TW] A. Toselli, O. Widlund, *Domain Decomposition Methods — Algorithms and Theory*, Springer
  Series in Computational Mathematics 34, Springer, 2005, chapters 2, 3 and 6.
- [XZ] J. Xu, L. Zikatanov, Algebraic multigrid methods, *Acta Numerica* 26 (2017), 591–721;
  numbers and pages are those of the journal version, whose numbering in Section 5 differs from
  that of the arXiv preprint.
