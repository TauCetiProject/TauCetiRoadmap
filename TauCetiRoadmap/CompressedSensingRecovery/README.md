# Roadmap: Compressed sensing recovery

**Summary.** This roadmap proves when a sparse vector, or a vector close to a sparse one, can be
recovered from few linear measurements, and how many measurements that takes. It starts from the
null space of the measurement matrix: a matrix that recovers every s-sparse vector exactly needs
at least 2s rows, and the stable and robust null space properties are each equivalent to a
comparison inequality from which the error of basis pursuit, with exact or with noisy
measurements, follows in the ℓ¹ norm and in every ℓᵖ norm between 1 and 2. It then defines the
restricted isometry constants as maxima of Gram-matrix deviations and proves that a constant of
order 2s below 4/√41 gives the robust null space property with explicit constants. For random
matrices it takes one-sided Gaussian concentration about the mean from the numerical-analysis
roadmap on low-rank and randomized approximation and proves tail bounds for the extreme singular
values of Gaussian matrices, the restricted isometry property of Gaussian matrices with explicit
constants, and the same property for every random matrix that satisfies a concentration
inequality, in particular for Gaussian, Rademacher and sparse sign entries. For deterministic
matrices it treats coherence: the Welch bound and its equality case, the restricted isometry
constants bounded by the coherence function, and exact recovery by orthogonal matching pursuit
and by basis pursuit under the coherence condition. It ends with Gelfand widths: their relation to
the best worst-case error of any measurement and reconstruction scheme, the lower bound
s log(N/s) on the number of measurements for exact ℓ¹ recovery, and matching upper and lower
bounds for the Gelfand widths of the ℓ¹ ball in ℓᵖ.

Basis pursuit, the null space property and its equivalence with exact recovery, the ℓ²-robust
null space property, stable recovery in ℓ¹ and ℓ², and the restricted isometry property of
sub-Gaussian designs with unspecified constants come from
[MathematicalStatisticsHighDimensional][MSHD], which uses them for the lasso; this roadmap takes
those definitions and returns the explicit constants, the ℓᵖ bounds, the coherence theory and the
lower bounds. The restricted isometry property itself and the best s-term error come from
[MathematicalStatisticsFoundations][MSF]. The expected norm and the expected smallest singular
value of a Gaussian matrix come from [GaussianComparisonInequalities][GCI], and the
distributional Johnson–Lindenstrauss bounds for Gaussian, sign and sparse sign matrices from
[RandomProjectionsAndSketching][RPS]; this roadmap turns both into restricted isometry bounds.
The roadmap is a synthesis of Foucart and Rauhut, Novak and Woźniakowski, Martinsson and Tropp,
Nesterov and Nemirovski, and DeVore; it takes most constants from Foucart and Rauhut and
replaces two of their combinatorial steps by the packing lemma of its supplier.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result and a proof route
for a corollary or adaptation, a *Needs:* line, and **Checks**, sanity checks of the key
definitions and theorems with the values computed for them. The Lean forms
are in `Suggested.lean`; every headline with a Lean name is stated there with every conclusion
attached to it here. `Suggested.lean` is not an exhaustive acceptance test: the headlines without
a Lean name are targets of the same standing, stated in prose.

Layer 1 (null space properties) is deterministic linear algebra on the kernel. Layer 2 (ℓᵖ
bounds) uses Layer 1 and the supplier's ℓ²-robust null space property. Layer 3 (restricted
isometry constants) feeds the supplier's stable recovery theorem and Layer 2. Layer 4 (random
matrices) uses Layer 3 and the Gaussian and Johnson–Lindenstrauss suppliers. Layer 5 (coherence
and orthogonal matching pursuit) uses Layer 3 and the supplier's basis pursuit. Layer 6 (widths)
uses Layers 2–4 for the upper bound and the supplier's packing lemma for the lower bound.

## Conventions

- Signals are vectors of `EuclideanSpace ℝ (Fin N)`; a measurement matrix
  A : `Matrix (Fin m) (Fin N) ℝ` acts by `Matrix.toEuclideanLin`. Only real scalars occur,
  because the suppliers' carriers are real.
- Sparsity of x is `hammingNorm` of `WithLp.ofLp` x. The ℓ¹ norm of x is the local copy
  `restrictedL1Norm` on the full index set, and the restricted ℓ¹ norm on S is
  `restrictedL1Norm` on S; x_S is x on S and 0 off S. The best s-term ℓ¹ error σ_s(x)₁ is the
  local copy `bestSparseL1Error`. The ℓᵖ norm for 1 ≤ p ≤ 2 is `lpNorm`, with restricted form
  `restrictedLpNorm`; ‖·‖ is the Euclidean norm.
- Matrix norms are the ℓ² operator norms of Mathlib's scope `Matrix.Norms.L2Operator`
  (`Matrix.l2_opNorm_def`). Column submatrices are `Matrix.submatrix` along the inclusion of a
  finite set S. Singular values are Mathlib's `LinearMap.singularValues`, zero-indexed and
  decreasing: σ_max is index 0 and σ_min of an m × s matrix is index s − 1.
- The columns of A are the local copy `designCol`. Inner products of columns are real inner
  products.
- A Gaussian matrix is the local copy `toMatrix` applied to a point of
  `EuclideanSpace ℝ (Fin m × Fin N)` drawn from Mathlib's `stdGaussian`, which by
  `stdGaussian_eq_map_pi_orthonormalBasis` is the product of copies of `gaussianReal` with mean
  0 and variance 1 (`Measure.pi`). Other random matrices are functions on a probability space
  whose entries satisfy the local copy `HasIIDEntries` (Mathlib's `iIndepFun` and `HasLaw`) with
  a law allowed by the local copy `IsJLEntryLaw`, built from `gaussianReal`,
  `rademacherMeasure` and `sparseSignMeasure`. Probabilities are `Measure.real`, defined on every
  set, so no event needs a measurability proof. Probabilistic theorems bound the probability of
  the bad event.
- Basis pursuit solutions are the local copy `IsBasisPursuitSolution`; a minimizer of the ℓ¹ norm
  on the noisy feasible set is written with Mathlib's `IsMinOn` together with feasibility, since
  `IsMinOn` alone does not require it.
- Widths take values in ℝ≥0∞, with the extended norm, so suprema over empty or unbounded sets
  are meaningful. Codimension is `Module.rank` of the quotient. The ℓ¹ ball `l1Ball` lives in
  Mathlib's `PiLp`.
- A compound subscript or exponent is written in parentheses: x_(Sᶜ) is x on the complement of
  S and 0 on S, and m^(−1/2) is a power.
- Logarithms are natural. Divisions by a natural number cast to ℝ appear only where the
  hypotheses make the divisor positive, or where the junk value 0 is harmless and said so.

## Layer 1: null space properties

### 1.1 The minimal number of measurements

- **At least 2s rows** (`two_mul_le_of_hasRestrictedNullspace`). If A has the null space property
  `HasRestrictedNullspace` for every S with |S| ≤ s and 2s ≤ N, then 2s ≤ m [FR, Theorem 2.13
  and the remark after it, p. 49]. Route: a 2s-sparse kernel vector v splits into its s largest
  entries on S and the rest, so ‖v_(Sᶜ)‖₁ ≤ ‖v_S‖₁ and v = 0; hence every 2s columns are linearly
  independent and the rank, at most m, is at least 2s.

*Needs:* the local copy `HasRestrictedNullspace`.

**Checks.**

- A = (1 2), m = 1, N = 2, s = 1: the kernel is spanned by (2, −1), whose entry on S = {0} is
  larger than the rest, so the property fails at S = {0} (zero-indexed), consistent with 2 > 1; at
  S = {1} it holds, since ‖v_(Sᶜ)‖₁ = 2|t| > |t| = ‖v_S‖₁ for v = t(2, −1) ≠ 0.
- Negative control: without 2s ≤ N the conclusion fails at N = m = s = 1, A = (1): the kernel
  is 0, the property holds and 2s = 2 > 1.
- m = 3, N = 5, s = 2, A with rows (1, 0, 0, 1, 1), (0, 1, 0, 1, 2), (0, 0, 1, 1, 3): the kernel
  vector v = (1, 1, 1, −1, 0) is 4-sparse and at S = {0, 1} has ‖v_S‖₁ = 2 = ‖v_(Sᶜ)‖₁, so the
  property fails at S, as it must since 2s = 4 > 3 = m.

### 1.2 The stable null space property

- **Stable null space property** (`HasStableNullspace`). ‖v_S‖₁ ≤ ρ‖v_(Sᶜ)‖₁ for every
  v ∈ ker A [FR, Definition 4.11, p. 83].
- **The comparison inequality** (`hasStableNullspace_iff`). For 0 ≤ ρ < 1 the property is
  equivalent to ‖z − x‖₁ ≤ (1 + ρ)/(1 − ρ) (‖z‖₁ − ‖x‖₁ + 2‖x_(Sᶜ)‖₁) whenever Az = Ax
  [FR, Theorem 4.14, p. 83, with Lemma 4.15, p. 84].

*Needs:* the local copy `restrictedL1Norm`.

**Checks.**

- A = (1 2), S = {1}: the kernel vector (2t, −t) gives |t| ≤ 2ρ|t|, so the property holds
  exactly for ρ ≥ 1/2; at S = {0} it needs ρ ≥ 2 and so fails for every ρ < 1.
- Same A, S = {1}, ρ = 1/2, x = (0, 1), z = (2, 0): both sides of the comparison inequality are
  3, so the factor (1 + ρ)/(1 − ρ) is attained.
- Negative control: ρ < 1 is needed. A = (1 1), S = {0}: the property holds with ρ = 1, where
  the factor (1 + ρ)/(1 − ρ) is the junk value 0, and the comparison inequality fails at
  x = (1, 0), z = (0, 1), whose difference has ℓ¹ norm 2.

### 1.3 Stability of basis pursuit

- **ℓ¹ error of basis pursuit** (`restrictedL1Norm_sub_le_of_hasStableNullspace`). If the stable
  null space property holds with 0 ≤ ρ < 1 for every S with |S| ≤ s, every basis pursuit solution
  x♯ for y = Ax satisfies ‖x − x♯‖₁ ≤ 2(1 + ρ)/(1 − ρ) σ_s(x)₁ [FR, Theorem 4.12, p. 83]. Route:
  1.2 with S a set of s largest entries of x, on which σ_s(x)₁ = ‖x_(Sᶜ)‖₁ (the attainment owned
  by [MSF] 9.3), and ‖x♯‖₁ ≤ ‖x‖₁.

*Needs:* 1.2; the local copies `bestSparseL1Error` and `IsBasisPursuitSolution`.

**Checks.**

- s = 0: the property at S = ∅ holds for every A, σ₀(x)₁ = ‖x‖₁, and the claim reduces to
  ‖x − x♯‖₁ ≤ 2‖x‖₁, true by the triangle inequality.
- A = (1 2), s = 1, ρ = 1/2 fails at S = {0}, so the theorem does not apply; indeed x = (2, 0)
  has σ₁(x)₁ = 0 but is not recovered (x♯ = (0, 1)).

### 1.4 From exact recovery to stability

- **Stability comes free** (`exists_hasStableNullspace`). The null space property for S gives the
  stable null space property for S with some 0 ≤ ρ < 1 [FR, Remark 4.16, p. 85]. Route: on the
  compact set of kernel vectors with ‖v‖₁ = 1 the ratio ‖v_S‖₁/‖v‖₁ attains a maximum μ < 1/2,
  and ρ = μ/(1 − μ); for ker A = 0 take ρ = 0. The uniform form over |S| ≤ s takes the largest
  of finitely many ρ.

*Needs:* 1.2; the local copy `HasRestrictedNullspace`.

**Checks.**

- A = (1 2), S = {1}: μ = 1/3 and ρ = 1/2, the optimal constant of 1.2.
- A = (1 1), S = {0}: μ = 1/2, the null space property fails and so does the conclusion.
- A = the identity: ker A = 0 and ρ = 0.

### 1.5 The robust null space property

- **Robust null space property** (`HasRobustNullspaceAt`). ‖v_S‖₁ ≤ ρ‖v_(Sᶜ)‖₁ + τ‖Av‖ for
  every v, with the Euclidean norm on the measurements [FR, Definition 4.17, p. 86].
- **The robust comparison inequality** (`hasRobustNullspaceAt_iff`). For 0 ≤ ρ < 1 the property
  is equivalent to ‖z − x‖₁ ≤ (1 + ρ)/(1 − ρ)(‖z‖₁ − ‖x‖₁ + 2‖x_(Sᶜ)‖₁) +
  2τ/(1 − ρ)‖A(z − x)‖ for all x, z [FR, Theorem 4.20, pp. 86–87]. No sign condition on τ is
  needed: both directions are linear in τ with nonnegative coefficients.

*Needs:* 1.2.

**Checks.**

- A = (1 2), S = {1}: from v₁ = (w − v₀)/2 with w = Av, the property holds with ρ = τ = 1/2.
- Negative control: same A and S with ρ = 1/2, τ = 0.4 fails at v = (−2 + e, 1) for small
  e > 0, where the right side is 1 − 0.1e.
- On ker A the term τ‖Av‖ vanishes, so the robust property with any τ implies the stable property
  of 1.2 with the same ρ.
- Negative control: τ = 0 is not the stable property, since the robust one quantifies over every
  v. For S nonempty it fails at v = e_j with j ∈ S, where it reads 1 ≤ 0; so for A = (1 2),
  S = {1} and ρ = 1/2 the stable property holds and the robust one with τ = 0 fails.

### 1.6 Robustness of basis pursuit

- **ℓ¹ error with noise** (`restrictedL1Norm_sub_le_of_hasRobustNullspaceAt`). If the robust
  null space property holds with 0 ≤ ρ < 1 and τ ≥ 0 for every |S| ≤ s, ‖Ax − y‖ ≤ η, and x♯ is a
  feasible minimizer of ‖z‖₁ subject to ‖Az − y‖ ≤ η, then
  ‖x − x♯‖₁ ≤ 2(1 + ρ)/(1 − ρ) σ_s(x)₁ + 4τ/(1 − ρ) η [FR, Theorem 4.19, p. 86]. Route: 1.5
  with ‖A(x♯ − x)‖ ≤ 2η.

*Needs:* 1.5.

**Checks.**

- η = 0 gives the bound of 1.3: the feasible minimizers are then the basis pursuit solutions, and
  the robust property implies the stable one (1.5).
- Negative control: τ ≥ 0 is needed. At N = 0 every A has the property with τ = −1, ρ = 0, and
  the right side at η = 1 is −4 < 0 = ‖x − x♯‖₁.

## Layer 2: error bounds in ℓᵖ

### 2.1 ℓᵖ norms

- **ℓᵖ norms** (`restrictedLpNorm`, `lpNorm`). (Σ_(j ∈ S) |x_j|ᵖ)^(1/p), and its value on the
  full index set.

*Needs:* the conventions only.

**Checks.**

- x = (3, 4): the ℓ² value is 5, the Euclidean norm, and the ℓ¹ value is 7, `restrictedL1Norm` on
  the full index set.
- On S = ∅ the value is 0 for every p > 0.
- Negative control: at p = 1/2 the value at (1, 1) is 4, more than the sum 2 of the values at
  (1, 0) and (0, 1); the triangle inequality fails, which is why every theorem asks 1 ≤ p.

### 2.2 Stechkin's bound

- **Tail of the s largest entries** (`restrictedLpNorm_compl_le`). For 1 ≤ q, s ≥ 1 and S a set
  of s largest entries of |x|, ‖x_(Sᶜ)‖_q ≤ s^(1/q − 1)‖x‖₁ [FR, Proposition 2.3 with p = 1,
  p. 42, for q > 1, where σ_s(x)_q is attained off a set of s largest entries (p. 42); Theorem 2.5,
  p. 43, sharpens the constant 1 to c_(1,q) ≤ 1; DeVore's weak-type form, D, §2, (2.18)–(2.19),
  p. 59]. The case q = 1 is immediate. For q > 1 it follows from the finite case p = 1 of the
  inequality that ParametricApproximationAndModelReduction 2.3 states for 0 < p < q on ℓᵖ
  families with the factor (n + 1)^(−(1/p − 1/q)); at n = s, extending x by zero, that factor is
  at most s^(1/q − 1).

*Needs:* 2.1.

**Checks.**

- x = (3, 2, 1), s = 1, q = 2: √5 ≈ 2.236 ≤ 6.
- x = (4, 3, 2, 1), s = 2, q = 2: the tail is (2, 1) and √5 ≈ 2.236 ≤ 2^(−1/2) · 10 ≈ 7.071;
  at q = 1 the bound reads 3 ≤ 10.
- Negative control: q ≥ 1 is needed. N = 10, x = (1, …, 1), s = 1, q = 1/2: the left side is
  81 and the right side 10. s ≥ 1 is needed too: at s = 0 the right side is the junk value 0.

### 2.3 The ℓᵖ comparison inequality

- **Comparison in ℓᵖ** (`lpNorm_sub_le_of_hasRobustNullspace`). Under the ℓ²-robust null space
  property of order s ≥ 1 (the local copy `HasRobustNullspace`) with 0 ≤ ρ < 1, for 1 ≤ p ≤ 2 and
  all x, z,
  ‖z − x‖_p ≤ C s^(1/p − 1)(‖z‖₁ − ‖x‖₁ + 2σ_s(x)₁) + D s^(1/p − 1/2)‖A(z − x)‖ with
  C = (1 + ρ)²/(1 − ρ) and D = (3 + ρ)τ/(1 − ρ) [FR, Theorem 4.25 with q = 2, p. 89; NN, §1.2,
  pp. 512–513, for the same scalings under the restricted isometry property].

*Needs:* 1.5, 2.2; the local copy `HasRobustNullspace`.

**Checks.**

- A the 2 × 2 identity, which has the property of order 1 with ρ = 0 and τ = 1; x = (1, 1/2),
  z = 0: at p = 1 the left side is 1.5, and at p = 2 it is √1.25 ≈ 1.118; in both cases the right
  side is (0 − 1.5 + 2 · 1/2) + 3√1.25 ≈ 2.854.
- At p = 1 and p = 2 the right side at z = x♯, with ‖A(x♯ − x)‖ ≤ 2η, is the bound of
  [MSHD] 2.3, which has the constants 2C and 2D.

### 2.4 Robustness in ℓᵖ

- **ℓᵖ error with noise** (`lpNorm_sub_le_of_isMinOn`). Under the hypotheses of 2.3 and τ ≥ 0,
  if ‖Ax − y‖ ≤ η and x♯ is a feasible minimizer of ‖z‖₁ subject to ‖Az − y‖ ≤ η, then
  ‖x − x♯‖_p ≤ 2C s^(1/p − 1) σ_s(x)₁ + 2D s^(1/p − 1/2) η for 1 ≤ p ≤ 2 [FR, Theorem 4.22,
  p. 88, with the constants of Theorem 4.25]. Route: 2.3 at z = x♯. The cases p = 1 and p = 2
  are [MSHD] 2.3; the range in between is owned here.

*Needs:* 2.3.

**Checks.**

- p = 2 gives the ℓ² bound of [MSHD] 2.3 exactly.
- Negative control: τ ≥ 0 is needed, by the N = 0 example of 1.6.

## Layer 3: restricted isometry constants

### 3.1 The restricted isometry constant

- **Gram deviation** (`restrictedGramDeviation`). ‖A_Sᵀ A_S − I‖ in the ℓ² operator norm.
- **Restricted isometry constant** (`restrictedIsometryConstant`). δ_s = max over |S| ≤ s of the
  Gram deviation, a finite maximum [FR, Definition 6.1 and (6.2), p. 133].
- **Agreement with the property** (`hasRIP_iff_restrictedIsometryConstant_le`). For δ ≥ 0, the
  local copy `HasRIP` with constant δ holds exactly when δ_s ≤ δ [FR, (6.2), p. 133]. Route: for
  x supported in S, ‖Ax‖² − ‖x‖² = ⟨(A_SᵀA_S − I)x_S, x_S⟩, and the operator norm of a symmetric
  matrix is its largest absolute Rayleigh quotient.

*Needs:* the local copy `HasRIP`; Mathlib `Matrix.l2_opNorm_def`, `Matrix.submatrix`.

**Checks.**

- A = the identity: δ_s = 0 for every s. A = (2), m = N = 1: δ₁ = 3.
- Columns (1, 0) and (2^(−1/2), 2^(−1/2)): δ₁ = 0 and δ₂ = 2^(−1/2) ≈ 0.7071.
- Negative control: δ ≥ 0 is needed in the equivalence. At s = 0 the property holds for every δ
  (only x = 0 is 0-sparse), while δ₀ = 0 > −1.
- For the same two columns and δ = δ₂ = 2^(−1/2), the lower inequality of the property is attained
  at x = (1, −1): ‖Ax‖² = 2 − √2 ≈ 0.5858 = (1 − δ) · 2.

### 3.2 Near-orthogonality

- **Disjoint supports** (`abs_inner_le_restrictedIsometryConstant`). If u is s-sparse, v is
  t-sparse and their supports are disjoint, then |⟨Au, Av⟩| ≤ δₛ₊ₜ‖u‖‖v‖ [FR, Proposition 6.3,
  p. 135].

*Needs:* 3.1.

**Checks.**

- A = the identity: both sides are 0.
- Columns (1, 0) and (2^(−1/2), 2^(−1/2)), u = (1, 0), v = (0, 1), s = t = 1: |⟨Au, Av⟩| = 2^(−1/2)
  = δ₂‖u‖‖v‖, equality.

### 3.3 Square-root lifting

- **Square-root lifting** (`sqrt_sum_sq_le_of_antitone`). For a₁ ≥ ⋯ ≥ a_n ≥ 0,
  √(Σ a_j²) ≤ (Σ a_j)/√n + (√n/4)(a₁ − a_n) [FR, Lemma 6.14, p. 144].

*Needs:* nothing beyond Mathlib's real square root.

**Checks.**

- a = (1, 1): equality, √2 on both sides. a = (1, 0): 1 ≤ 2^(−1/2) + 2^(1/2)/4 ≈ 1.0607.
- a = (3, 2, 1): √14 ≈ 3.742 ≤ 6/√3 + (√3/4) · 2 ≈ 4.330.
- Negative control: nonnegativity is needed. a = (0, −1) is nonincreasing, the left side is 1
  and the right side −0.3536.

### 3.4 The 4/√41 theorem

- **Explicit robust null space constants**
  (`hasRobustNullspace_of_restrictedIsometryConstant_lt`). If δ = δ₂ₛ(A) < 4/√41 ≈ 0.6247, then
  ρ = δ/(√(1 − δ²) − δ/4) < 1 and A has the ℓ²-robust null space property of order s with ρ and
  τ = √(1 + δ)/(√(1 − δ²) − δ/4) [FR, Theorem 6.13, p. 144, proof pp. 145–147]. The supplier's
  [MSHD] 2.3 states the existence of some ρ and τ; this headline gives them.
- **Explicit stable recovery** (no Lean name). Combined with [MSHD] 2.3, every feasible ℓ¹
  minimizer satisfies ‖x − x♯‖₁ ≤ C′σ_s(x)₁ + D′√s η and ‖x − x♯‖ ≤ C′s^(−1/2)σ_s(x)₁ + D′η with
  C′ = 2(1 + ρ)²/(1 − ρ) and D′ = 2(3 + ρ)τ/(1 − ρ); at η = 0 every s-sparse vector is recovered
  [FR, Theorem 6.12, p. 144]. Route: this headline, then [MSHD] 2.3, for s ≥ 1.

*Needs:* 3.1, 3.2, 3.3.

**Checks.**

- δ = 0: ρ = 0 and τ = 1, and for orthonormal columns ‖v_S‖ ≤ ‖Av‖ = ‖v‖.
- At δ = 4/√41, √(1 − δ²) = 5/√41 and ρ = 1 exactly, so the threshold is sharp for ρ < 1.
- The Mercedes frame of 5.1 (three unit vectors at 120° in ℝ²), s = 1: δ₂ = 1/2, so
  ρ ≈ 0.6747 and τ ≈ 1.6528; on its kernel, spanned by (1, 1, 1), the property reads
  1 ≤ 2ρ ≈ 1.349.

## Layer 4: random matrices

### 4.1 Gaussian concentration

One-sided Gaussian concentration about the mean is consumed, not restated: for an L-Lipschitz
function f on a finite-dimensional real inner product space, L > 0 and t ≥ 0, the standard
Gaussian probability of f ≥ E f + t is at most exp(−t²/(2L²)), which is
LowRankRandomizedAndTensorApproximation §3.2 [FR, Theorem 8.40, (8.86), p. 246]. The one-sided
form, rather than the two-sided bound with the factor 2 of [RM] §2.2, gives the constants of 4.2.

*Needs:* LowRankRandomizedAndTensorApproximation §3.2.

### 4.2 Extreme singular values of Gaussian matrices

- **Tails of σ_max and σ_min** (`singularValues_toMatrix_tail`). For an m × s standard Gaussian
  matrix G with s ≥ 1 and t ≥ 0, the singular values of m^(−1/2)G satisfy
  P(σ_max ≥ 1 + √(s/m) + t) ≤ exp(−mt²/2) and P(σ_min ≤ 1 − √(s/m) − t) ≤ exp(−mt²/2)
  [FR, Theorem 9.26, p. 291; MT, Theorem 8.4, p. 449, for a Gaussian width form]. Route:
  LowRankRandomizedAndTensorApproximation §3.2 with L = 1, applied to ±σ_max and ±σ_min of
  `toMatrix`, which are 1-Lipschitz in the Euclidean norm of the
  entries by `LinearMap.abs_singularValues_sub_singularValues_le` and the bound of the operator
  norm by the Frobenius norm; the means come from [GCI] 5.1
  (E‖G‖ ≤ √m + √s) and 5.3 (E min over unit u of ‖Gu‖ ≥ √m − √s for s ≥ 1), and σ_min is that
  minimum by the variational characterization of singular values. FR assume m > s; the route does
  not need it, since the supplier bounds hold for every m. For 1 ≤ m < s the second event is
  empty, and at m = 0, or m = s with t = 0, the bound is checked directly (below). For m ≥ 1 and
  t > 0 the first conclusion is also a corollary of LowRankRandomizedAndTensorApproximation §3.4,
  the upper Gordon tail with K the unit sphere of ℝˢ, whose Gaussian width a(s) is at most √s;
  the route through [GCI] 5.1 and 5.3 is kept so that both halves have the centring √(s/m), which
  the lower Gordon tail of §3.4, with threshold 1 − (a(s) + 1)/√m − t, does not give.

*Needs:* LowRankRandomizedAndTensorApproximation §3.2 (§3.4 for the alternative route of the
first half); [GCI] 5.1 and 5.3; Mathlib `LinearMap.singularValues`,
`LinearMap.singularValues_antitone`.

**Checks.**

- s = 1, where both singular values are ‖g‖/√m for a standard Gaussian g in ℝᵐ, so the events
  are tails of the chi-squared law: at m = 20 and t = 0.2 the two probabilities are 0.00427 and
  0.00230, below exp(−0.4) ≈ 0.670.
- Negative control: s ≥ 1 is needed. At s = 0 index s − 1 is 0, σ_min is 0, and for t ∈ (0, 1]
  and m ≥ 1 the event has probability 1 > exp(−mt²/2).
- m = 0: the normalized matrix is 0, the first event is empty and the second has probability at
  most 1 = exp(0).
- m = s ≥ 1 and t = 0: the second event is σ_min ≤ 0, the set of singular matrices, which is a null
  set but not empty; the bound is exp(0) = 1.

### 4.3 Gaussian matrices have the restricted isometry property

- **Explicit restricted isometry** (`gaussian_restrictedIsometryConstant_tail`). For 1 ≤ s ≤ N,
  η > 0, ε > 0 and m ≥ 2η⁻²(s log(eN/s) + log(2/ε)), the restricted isometry constant of
  m^(−1/2)G for an m × N standard Gaussian G exceeds 2(1 + γ)η + (1 + γ)²η² with probability at
  most ε, where γ = (2 log(eN/s))^(−1/2) [FR, Theorem 9.27, p. 292]. Route: 4.2 with t = η for
  each S with |S| = s, the inclusion of the eigenvalues of m⁻¹A_SᵀA_S − I in
  [σ_min² − 1, σ_max² − 1], the union bound `measure_biUnion_finset_le` over the C(N, s) ≤
  (eN/s)^s sets [FR, Lemma C.5, p. 580], and monotonicity of the Gram deviation under inclusion,
  so that the maximum over |S| ≤ s is attained at |S| = s. FR also assume m < N and η, ε < 1;
  the route uses none of them (for ε ≥ 1 the claim is trivial).

*Needs:* 3.1, 4.2; Mathlib `measure_biUnion_finset_le`.

**Checks.**

- N = s = 1, ε = 1/2, η = 0.2: γ = 2^(−1/2), the hypothesis reads m ≥ 50(1 + log 4) ≈ 119.3, and
  at m = 120 the bound is 0.7994; δ₁ = |χ²/120 − 1| for a chi-squared variable χ² with 120
  degrees of freedom exceeds it with probability 1.8 · 10⁻⁷ ≤ 1/2.
- N = 12, s = 2, ε = 1/2, η = 0.2: γ ≈ 0.4232, the hypothesis reads m ≥ 348.5 and the bound is
  0.6503.
- For ε < 2 the hypothesis on m is unsatisfiable at m = 0, since s log(eN/s) ≥ s > 0 and
  log(2/ε) > 0. For ε ≥ 2(eN/s)^s it holds at m = 0 (at N = s = 1, η = 1, ε = 2e its left side is
  2(1 − 1) = 0), and the claim, a probability at most ε ≥ 1, is trivial.
- Negative control: s ≤ N is needed. At N = 1, s = 20, ε = 1/2, η = 0.1 the logarithm
  log(e/20) ≈ −1.996 is negative, the square root of a negative number is 0 in Lean, so γ = 0 and
  the bound is 0.21, and the hypothesis on m holds at m = 1 (its left side is about −7706); but
  δ₂₀ = δ₁ = |g² − 1| for a standard Gaussian g, which exceeds 0.21 with probability 0.897 > 1/2.

### 4.4 The simplified Gaussian bound

- **δ_s ≤ δ** (`gaussian_restrictedIsometryConstant_le`). With C = 2(1 + 2^(−1/2)) +
  (1 + 2^(−1/2))² ≈ 6.3284 and C̃ = 2C² ≈ 80.098, for 1 ≤ s ≤ N, 0 < δ ≤ C, ε > 0 and
  m ≥ C̃δ⁻²(s log(eN/s) + log(2/ε)), δ_s(m^(−1/2)G) > δ with probability at most ε [FR,
  Remark 9.28, pp. 292–293]. Route: 4.3 with η = δ/C ≤ 1 and γ ≤ 2^(−1/2). FR state it for
  0 < δ < 1; the route needs only η ≤ 1.

*Needs:* 4.3.

**Checks.**

- C = 6.32843 and C̃ = 80.0980.
- For η ≤ 1, η² ≤ η, and the bound of 4.3 is increasing in γ, so it is at most
  (2(1 + 2^(−1/2)) + (1 + 2^(−1/2))²)η = Cη, with equality at γ = 2^(−1/2) and η = 1.
- The route needs η ≤ 1, that is δ ≤ C: at η = 1.2 and γ = 2^(−1/2) the bound of 4.3 is
  8.29 > 1.2C ≈ 7.59.

### 4.5 Restricted isometry from concentration

- **Restricted isometry from concentration**
  (`restrictedIsometryConstant_tail_of_concentration`).
  Let B be a random m × N matrix such that, for every x and every t ∈ (0, 1), the event
  |‖Bx‖² − ‖x‖²| > t‖x‖² has probability at most 2exp(−ct²m), with c > 0. If s ≤ N, δ, ε ∈ (0, 1)
  and m ≥ (2/(3c))δ⁻²(s(9 + 2 log(N/s)) + 2 log(2/ε)), then δ_s(B) > δ with probability at most ε
  [FR, Theorem 9.11, p. 278]. Route: for one S, a ρ-net of the unit ball of the coordinate
  subspace with at most (1 + 2/ρ)^s points (`TauCeti.exists_finset_isCover_sphere`, or
  `TauCeti.card_le_of_isSeparated_of_subset_closedBall`), the concentration bound on each net
  point, and the bound ‖B_SᵀB_S − I‖ ≤ t/(1 − 2ρ) [FR, Theorem 9.9, pp. 276–277]; then the union
  bound over S as in 4.3, with ρ = 2/(e^(7/2) − 1).
- **Source imprecision.** FR state the concentration hypothesis with a non-strict inequality
  inside the event for all x; at x = 0 that event is the whole space and the hypothesis fails for
  large m. The strict form here holds at x = 0 and is the form in which [RPS] proves it; it gives
  the bad event δ_s > δ rather than δ_s ≥ δ.

*Needs:* 3.1; Tau Ceti `TauCeti.exists_finset_isCover_sphere`.

**Checks.**

- s = 0: δ₀ = 0 < δ, the event is empty, and the hypothesis on m reads m ≥ (4/(3c))δ⁻² log(2/ε).
- Negative control: δ < 1 is needed. Take N = s = m = 1, the constant matrix B = (√101) and
  c = 1/10. The event of the hypothesis is the whole space for x ≠ 0 and empty for x = 0, and
  2exp(−t²/10) ≥ 2e^(−1/10) ≈ 1.81 for t < 1, so the hypothesis holds. At δ = 50 and ε = 1/2 the
  bound on m reads 1 ≥ 0.0314, but δ₁(B) = 100 > 50 with probability 1.
- ρ = 2/(e^(7/2) − 1) ≈ 0.0623: 1/(1 − 2ρ)² ≈ 1.305 ≤ 4/3 and
  log(1 + 2/ρ)/(1 − 2ρ)² ≈ 4.567 ≤ 14/3.

### 4.6 Gaussian, Rademacher and sparse sign matrices

- **Restricted isometry for Johnson–Lindenstrauss laws**
  (`restrictedIsometryConstant_tail_of_isJLEntryLaw`). If A has independent entries with a law
  allowed by `IsJLEntryLaw`, s ≤ N, δ, ε ∈ (0, 1) and m ≥ 8δ⁻²(s(9 + 2 log(N/s)) + 2 log(2/ε)),
  then δ_s(m^(−1/2)A) > δ with probability at most ε. Route: [RPS] 1.2 and 2.2 give the
  concentration hypothesis of 4.5 with exponent −m(t²/2 − t³/3)/2, which is at most −mt²/12
  because t²/6 − t³/6 ≥ 0 for t ≤ 1; so c = 1/12 and 2/(3c) = 8.

*Needs:* 4.5; [RPS] 1.2, 2.2; the local copies `HasIIDEntries`, `IsJLEntryLaw`.

**Checks.**

- min over t ∈ (0, 1] of (t²/2 − t³/3)/2 − t²/12 is 0, at t = 1 (grid of 10⁵ points).
- The Gaussian case overlaps 4.3, with worse constants: for N = 12, s = 2, δ = 0.65 and ε = 1/2
  this theorem asks m ≥ 530, 4.4 asks m ≥ 1322, and 4.3 with η = 0.2 asks m ≥ 349.

## Layer 5: coherence and orthogonal matching pursuit

### 5.1 Coherence

- **Coherence** (`coherence`). μ = max over i ≠ j of |⟨a_i, a_j⟩| [FR, Definition 5.1, p. 111].
- **ℓ¹-coherence function** (`coherenceFunction`). μ₁(s) = max_i max over S ∌ i with |S| ≤ s of
  Σ_(j ∈ S) |⟨a_i, a_j⟩| [FR, Definition 5.2, p. 111]. FR take |S| = s for 1 ≤ s ≤ N − 1; the
  two agree there, and the form with |S| ≤ s is meaningful for every s.

*Needs:* the local copy `designCol`.

**Checks.**

- The Mercedes frame (three unit vectors at 120° in ℝ²): μ = 1/2, μ₁(1) = 1/2, μ₁(2) = 1 and
  μ₁(5) = 1.
- Orthonormal columns: μ = μ₁(s) = 0. N = 1: μ = 0.
- Negative control: coherence depends on the normalization. Columns (2, 0) and (1, 1) give μ = 2;
  after normalization μ = 2^(−1/2). Every theorem that needs it assumes unit columns.

### 5.2 Coherence and the coherence function

- **μ ≤ μ₁(s) ≤ sμ** (`coherence_le_coherenceFunction`). For s ≥ 1 [FR, (5.2), p. 112].

*Needs:* 5.1.

**Checks.**

- Mercedes frame, s = 2: 1/2 ≤ 1 ≤ 1.
- Columns (1, 0), (0.6, 0.8), (0, 1): μ = 0.8, μ₁(1) = 0.8 and μ₁(2) = 1.4, so at s = 2 the chain
  reads 0.8 ≤ 1.4 ≤ 1.6.
- Negative control: s ≥ 1 is needed: μ₁(0) = 0 < μ = 1/2 for the Mercedes frame.

### 5.3 The Welch bound

- **Welch bound** (`welch_bound`). For unit columns and N ≥ 1, μ² ≥ (N − m)/(m(N − 1))
  [FR, Theorem 5.7, p. 114]. Route: the coherence form of the relative bound of
  [EquiangularLinesAndTwoGraphs][ELTG] 4.3, applied to the N columns in ℝᵐ with α = μ. If
  mμ² < 1 it gives N(1 − mμ²) ≤ m(1 − μ²), that is μ²m(N − 1) ≥ N − m. If mμ² ≥ 1, then m ≥ 1
  and (N − m)/(m(N − 1)) ≤ 1/m ≤ μ² for N ≥ 2; at N = 1 the right side is the junk value 0.
- **Equality** (`welch_bound_eq_iff`). For N ≥ 2, equality holds exactly when the columns are
  equiangular, |⟨a_j, a_k⟩| = μ for j ≠ k, and form a tight frame, AAᵀ = (N/m)I [FR, Theorem 5.7
  and Definition 5.6, p. 114].

*Needs:* 5.1; [ELTG] 4.3.

**Checks.**

- Mercedes frame (m = 2, N = 3): μ² = 1/4 = (3 − 2)/(2 · 2) and AAᵀ = (3/2)I, equality.
- m = 1: all columns are ±1, μ = 1 and the bound is (N − 1)/(N − 1) = 1, equality.
- Relative bound at the Mercedes frame: α = 1/2, d = 2, dα² = 1/2 < 1, and
  d(1 − α²)/(1 − dα²) = 3 = N.
- m > N: the bound is negative; for orthonormal columns with m = 5, N = 3, AAᵀ has eigenvalues
  (0, 0, 1, 1, 1) and is not (3/5)I, so both sides of the equivalence are false.
- Negative control: N ≥ 2 is needed for the equivalence. At N = 1 and m ≥ 2, μ = 0 equals the
  junk value 0 of the bound, while AAᵀ has rank 1 and is not (1/m)I.
- A tight frame that is not equiangular: columns (1, 0), (0, 1), (2^(−1/2), 2^(−1/2)),
  (2^(−1/2), −2^(−1/2)) give AAᵀ = 2I = (N/m)I and μ² = 1/2 > 1/3 = (4 − 2)/(2 · 3), strict,
  since the first two columns are orthogonal.

### 5.4 Restricted isometry constants from coherence

- **δ₁ = 0, δ₂ = μ, δ_s ≤ μ₁(s − 1)** (`restrictedIsometryConstant_le_coherenceFunction`). For
  unit columns [FR, Theorem 5.3, p. 112, and Proposition 6.2, p. 134]. Route: Gershgorin's
  theorem `eigenvalue_mem_ball` for A_SᵀA_S, whose diagonal is 1 and whose off-diagonal row sums
  are at most μ₁(s − 1).

*Needs:* 3.1, 5.1.

**Checks.**

- Columns (1, 0) and (2^(−1/2), 2^(−1/2)): δ₂ = μ = 2^(−1/2).
- Columns (1, 0), (0.6, 0.8), (0, 1): δ₂ = μ = 0.8 and δ₃ = 1 ≤ μ₁(2) = 1.4; the off-diagonal
  part of the Gram matrix has eigenvalues −1, 0, 1.
- s = 0: δ₀ = 0 = μ₁(0).

### 5.5 Orthogonal matching pursuit

- **An OMP run** (`IsOMPRun`). S⁰ = ∅, x⁰ = 0; step k + 1 adds an index j maximizing
  |⟨a_j, y − Axᵏ⟩| (any maximizer) and takes for xᵏ⁺¹ any least-squares solution supported on
  Sᵏ⁺¹ [FR, (OMP₁) and (OMP₂), p. 65]. The relation allows every tie-breaking rule.
- **Recovery condition** (`exists_le_eq_of_isOMPRun`). If A_S is injective and, for every nonzero
  r in the range of A_S, max_(j ∈ S)|⟨a_j, r⟩| > max_(l ∉ S)|⟨a_l, r⟩|, then every run of |S| steps
  from y = Ax with x supported on S passes through x [FR, Proposition 3.5, the sufficiency,
  p. 67]. Route: by Lemma 3.4 [FR, p. 67] the residual is orthogonal to the selected columns, so
  the condition forces an unselected index of S at each step until the residual vanishes. The
  necessity direction of FR depends on how ties are broken and is not stated.

*Needs:* the local copy `designCol`.

**Checks.**

- A = the identity, x = (3, −1, 0): the run selects 0, then 1, and x² = x.
- Ties: A = the identity, x = (1, 1): the first step may select either index, and both runs reach
  x in two steps.
- Negative control: columns (1, 0), (0, 1), (2^(−1/2), 2^(−1/2)) and x = (1, 1, 0): the first step
  selects index 2 (|⟨a₂, y⟩| = √2 > 1), the residual then vanishes and the run stays at
  (0, 0, √2) ≠ x; the condition fails, since μ₁(2) + μ₁(1) = 2.12 ≥ 1.

### 5.6 OMP under the coherence condition

- **OMP recovers s-sparse vectors** (`exists_le_eq_of_isOMPRun_of_coherenceFunction`). For unit
  columns with μ₁(s) + μ₁(s − 1) < 1, every run of s steps from y = Ax with x s-sparse passes
  through x [FR, Theorem 5.14, p. 123]. Route: 5.5 for a set S ⊇ supp x with |S| = min(s, N),
  injectivity from 5.4 and the recovery condition from the two coherence sums. Since
  μ₁(s) + μ₁(s − 1) ≤ (2s − 1)μ by 5.2, the condition (2s − 1)μ < 1 suffices.

*Needs:* 5.2, 5.4, 5.5.

**Checks.**

- Mercedes frame, s = 1: μ₁(1) + μ₁(0) = 1/2 < 1, and every 1-sparse vector is found in one step.
- m = 16, N = 17, s = 2, columns the unit vectors and h = (1, …, 1)/4: μ = 1/4,
  μ₁(2) + μ₁(1) = 3/4 < 1. For x = e₀ + e₁₆ (that is, y = e₀ + h) the first step sees the
  correlations 5/4 at indices 0 and 16 and 1/4 elsewhere, a tie inside the support; either choice
  leads to x in two steps.
- The negative control of 5.5 violates the condition.

### 5.7 Basis pursuit under the coherence condition

- **Basis pursuit recovers s-sparse vectors** (`isBasisPursuitSolution_iff_of_coherenceFunction`).
  For unit columns with μ₁(s) + μ₁(s − 1) < 1, every s-sparse x is the unique basis pursuit
  solution for y = Ax [FR, Theorem 5.15, p. 124]. Route: the null space property of order s from
  the two coherence sums, then [MSHD] 2.1.

*Needs:* 5.1; [MSHD] 2.1.

**Checks.**

- Orthonormal columns: μ₁ = 0 and the claim is injectivity.
- Negative control: for the matrix of 5.5 with s = 2, x = (1, 1, 0) is not the basis pursuit
  solution: (0, 0, √2) has ℓ¹ norm 1.414 < 2.

## Layer 6: Gelfand widths and lower bounds

### 6.1 Widths

- **Gelfand width** (`gelfandWidth`). d^m(K) = inf over subspaces L of codimension at most m of
  sup over K ∩ L of ‖x‖ [FR, Definition 10.1, p. 311].
- **Compressive width** (`compressiveWidth`). E^m(K) = inf over linear A : E → ℝᵐ and arbitrary
  Δ : ℝᵐ → E of sup over K of ‖x − Δ(Ax)‖ [FR, Definition 10.2, p. 312]. It is the minimal
  worst-case error with m linear functionals of QuasiMonteCarloSparseGridsAndTractability 4.1 for
  the identity map, the set K and all functionals, when E is finite-dimensional (every linear
  functional is then continuous); that section owns the general notion.

On the ℓ¹ ball the Gelfand width is a Gelfand number: d^m(B₁ᴺ, ℓᵖ) = c_m(id : ℓ¹_N → ℓᵖ_N) for
the zero-based Gelfand numbers of [SNumbers][SN] SN-A08, since the norm of the restriction of id to
L is the supremum of ‖x‖_p over B₁ᴺ ∩ L, and every subspace of a finite-dimensional space is
closed. In an infinite-dimensional E the definitions here also admit non-closed subspaces L and
discontinuous A; the theorems of 6.2 hold as stated for them.

*Needs:* Mathlib `Module.rank`.

**Checks.**

- m = 0: the only admissible L is E, so d⁰(K) = sup over K of ‖x‖; d⁰ of the ℓ¹ ball in ℓᵖ is 1.
- The ℓ¹ ball of ℝ² in ℓ²: d¹ = 2^(−1/2) (attained by L spanned by (1, 1)); in ℓ^∞: d¹ = 1/2.
- If K contains 0 and m ≥ dim E, d^m(K) = 0 (take L = 0).
- Negative control: codimension, not dimension. Bounding the rank of L by m would give d⁰ = 0
  for every K.
- Negative control: K = {x₀} with x₀ ≠ 0 has d⁰ = ‖x₀‖ but E⁰ = 0 (constant Δ = x₀), so the
  symmetry hypothesis of 6.2 cannot be dropped.
- Agreement with the minimal error of QuasiMonteCarloSparseGridsAndTractability 4.1 at m = 0 on
  the ℓ¹ ball of ℝ² in ℓ²: with no functionals Δ is a constant c, and
  max(‖e₀ − c‖, ‖−e₀ − c‖) ≥ 1 with equality at c = 0, so E⁰ and that minimal error are both 1.

### 6.2 Widths and recovery

- **d^m ≤ E^m** (`gelfandWidth_le_compressiveWidth`). For K = −K [FR, Theorem 10.4, p. 313; NW,
  Lemma 4.3, p. 109]. Route: the radius-of-information argument of
  QuasiMonteCarloSparseGridsAndTractability 4.1: x and −x in K ∩ ker A have the same
  measurements, so one of them has error at least ‖x‖.
- **E^m ≤ a d^m** (`compressiveWidth_le_mul_gelfandWidth`). If further K + K ⊆ aK for some a ≥ 0
  [FR, Theorem 10.4, p. 313; NW, Theorem 4.4, p. 111]. The adaptive width is in Beyond.

*Needs:* 6.1.

**Checks.**

- The ℓ¹ ball satisfies both hypotheses with a = 2, so E^m and d^m agree within a factor 2.
- K = ∅: both widths are 0.
- The singleton of 6.1 shows that d ≤ E needs symmetry.

### 6.3 The ℓ¹ ball

- **ℓ¹ ball** (`l1Ball`). {x : Σ|x_j| ≤ 1} as a subset of ℓᵖ on N coordinates.

*Needs:* Mathlib `PiLp`.

**Checks.**

- It contains 0 and is symmetric, and B + B ⊆ 2B.
- The largest ℓᵖ norm on it is 1, at the unit vectors, for every p ≥ 1.
- N = 0: it is {0} and every width vanishes.
- Gelfand numbers: c₁(id : ℓ¹₂ → ℓ²₂) = 2^(−1/2) = d¹(B₁², ℓ²) of 6.1, attained at L spanned by
  (1, 1); c₀ = 1 = ‖id‖ = d⁰.

### 6.4 Measurements needed for exact ℓ¹ recovery

- **m ≥ s log(N/(5s))/log 9** (`le_of_forall_isBasisPursuitSolution`). If every 2s-sparse x is a
  basis pursuit solution for y = Ax, then m ≥ (s/log 9) log(N/(5s)). The bound has content for
  s ≥ 1 and 5s < N; otherwise its right side is at most 0 (with log 0 = 0 at N = 0 or s = 0), so
  no hypothesis on s and N is needed. This adapts [FR, Theorem 10.11, p. 319], which has 4s in
  place of 5s. Route: as in FR, pp. 320–321, the quotient of ℓ¹ by ker A has dimension at most m
  and its norm equals ‖x‖₁ on 2s-sparse x; the points x_S = 1_S/s for a family of s-sets with
  pairwise Hamming distance > s are 1-separated on its unit sphere, so there are at most 3ᵐ of
  them (`TauCeti.card_le_of_isSeparated_of_subset_closedBall`). The family is the packing of
  [MSHD] 1.5, with log of its size at least (s/2) log(N/(5s)), in place of FR's Lemma 10.12.

*Needs:* 6.1; [MSHD] 1.5; the local copy `IsBasisPursuitSolution`.

**Checks.**

- s = 1, N = 100: the bound is 1.363 (FR's 1.465); s = 5, N = 10⁶: 24.11 (FR's 24.62).
- m = 0 makes the hypothesis false for N ≥ 1 and s ≥ 1, since then every z is feasible and only
  0 is a minimizer.
- Negative control: 2s-sparse vectors are needed, s-sparse ones do not suffice. For m = 2,
  N = 10⁶ and the columns (cos θ_j, sin θ_j) with distinct θ_j = πj/N, every ±a_j is a vertex of
  the convex hull of the ±a_k, so every 1-sparse vector is the unique basis pursuit solution; but
  the bound at s = 1 is log(2 · 10⁵)/log 9 ≈ 5.56 > 2.

### 6.5 The lower bound for Gelfand widths

- **Lower bound** (`le_gelfandWidth_l1Ball`). There is c > 0 such that for 1 ≤ p ≤ ∞ and
  1 ≤ m < N, d^m(B₁ᴺ, ℓᵖ) ≥ c min(1, log(eN/m)/m)^(1 − 1/p) [FR, Theorem 10.10, p. 319; the
  two-sided form is FR, Theorem 10.5, p. 315]. Route: FR, pp. 321–322, with 6.4 in place of
  Theorem 10.11. The change of 4s to 5s changes only the absolute constant: FR's estimate
  m ≥ c₁s log(N/m) − c₁s acquires the further term −c₁s log(5/4) ≥ −0.03m (by m ≥ 4s, Theorem
  2.13), which a smaller choice of FR's auxiliary constant 2/(1 + 4 log 9) absorbs; when 5s ≥ N,
  so that 6.4 has no content, m ≥ 4s ≥ 4N/5 gives log(eN/m) ≤ log(5e/4), and FR's choice of s,
  which gives s > m/(2c′ log(eN/m)) with c′ = 2/(1 + 4 log 9), together with s ≤ m/4 would force
  c′ log(5e/4) > 2, which is false. The case m = 0 is excluded because log(eN/0) is the junk
  value 0. FR take p > 1; at p = 1 the exponent is 0 and the claim is c ≤ d^m(B₁ᴺ, ℓ¹) = 1, true
  for c ≤ 1, so the case p = 1 is included.

*Needs:* 6.3, 6.4.

**Checks.**

- p = ∞: the exponent is 1. N = 2, m = 1: min(1, log 2e) = 1 and d¹ = 1/2 in ℓ^∞, so c ≤ 1/2.
- p = 1 and m < N: every admissible L is nonzero and contains a vector of ℓ¹ norm 1, which lies
  in the ball, so d^m = 1.
- Negative control: m < N is needed. For m ≥ N the subspace L = 0 is admissible and d^m = 0,
  while the right side is positive.

### 6.6 The upper bound for Gelfand widths

- **Upper bound** (`gelfandWidth_l1Ball_le`). There is C > 0 such that for 1 ≤ p ≤ 2 and
  m ≥ 1, d^m(B₁ᴺ, ℓᵖ) ≤ C min(1, log(eN/m)/m)^(1 − 1/p) [FR, Theorem 10.9, p. 317, proof
  pp. 317–319]. Route: for m ≤ c log(eN/m) use d^m ≤ d⁰ = 1; otherwise choose s of order
  m/log(eN/m) [FR, Lemma C.6, p. 581], take a matrix with δ₂ₛ below 4/√41 from 4.3 with η = 1/7
  (the bound of 4.3 is then at most 0.548 for every N ≥ 2s), apply 3.4 and 2.4 with η = 0 to
  bound the compressive width, and conclude with 6.2. FR's explicit constant is
  1152√2(1 + e^(−1)) ≈ 2228.5; this route gives another absolute constant.
- **Compressive widths of the ℓ¹ ball** (no Lean name). For 1 < p ≤ 2 and 1 ≤ m < N, E^m(B₁ᴺ, ℓᵖ)
  lies between c and 2C times min(1, log(eN/m)/m)^(1 − 1/p) [FR, Corollary 10.6, p. 315]. Route:
  6.2 with a = 2, 6.5 and this headline.

*Needs:* 2.4, 3.4, 4.3, 6.2.

**Checks.**

- m = 0 is excluded: the junk value log(eN/0) = 0 makes the right side 0 for p > 1, while
  d⁰ = 1.
- p = 1: the exponent is 0 and the claim is d^m ≤ C, true for C ≥ 1.
- η = 1/7 with γ = 2^(−1/2): 2(1 + γ)/7 + (1 + γ)²/49 = 0.5472 < 0.6247; η = 1/6 gives 0.6500,
  above the threshold.

## Downstream consumers

- Sparse approximation and n-term approximation in numerical analysis use Layers 1–3 and 5.
- Sampling theorems for structured random matrices (partial Fourier and circulant matrices) start
  from Layer 3 and 4.5.
- Information-based complexity and optimal recovery use Layer 6.
- High-dimensional statistics uses the explicit constants of 3.4 and 4.3–4.6 in place of the
  existential ones of its own roadmap.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Inputs:
- [MathematicalStatisticsHighDimensional][MSHD]: basis pursuit and the null space property with
  their equivalence (2.1), the ℓ²-robust null space property and stable recovery in ℓ¹ and ℓ²
  (2.3), the sparse packing (1.5), the column map (2.1).
- [MathematicalStatisticsFoundations][MSF] 9.3: the restricted ℓ¹ norm, the best s-term error and
  its attainment, and the restricted isometry property.
- [GaussianComparisonInequalities][GCI]: 5.1 and 5.3, the expected norm and expected smallest
  singular value of a Gaussian matrix, and its matrix map.
- [RandomProjectionsAndSketching][RPS]: 1.2 and 2.2, the distributional Johnson–Lindenstrauss
  bounds, and the entry laws.
- LowRankRandomizedAndTensorApproximation §3.2: one-sided Gaussian concentration about the mean.
- [EquiangularLinesAndTwoGraphs][ELTG] 4.3: the relative bound, of which the Welch bound of 5.3 is
  the coherence form.
- Mathlib: Gaussian measures, product measures, independence, the ℓ² operator norm of matrices,
  singular values, Gershgorin's theorem, quotient spaces and rank. Tau Ceti: covering numbers of
  balls and spheres, and the Lipschitz bound for singular values.

Owned here:
- the 2s lower bound, the stable and robust null space properties per set with their comparison
  inequalities and ℓ¹ error bounds, and the passage from exact recovery to stability;
- the ℓᵖ norms, Stechkin's bound, the ℓᵖ comparison inequality and the ℓᵖ error bound of
  quadratically constrained basis pursuit for 1 ≤ p ≤ 2;
- the restricted isometry constant as a finite maximum, its agreement with the property, the
  near-orthogonality of disjoint supports, square-root lifting and the explicit 4/√41 theorem;
- the extreme singular value tails, the explicit
  restricted isometry property of Gaussian matrices, restricted isometry from concentration, and
  its instance for the Johnson–Lindenstrauss laws;
- coherence, the coherence function, the Welch bound as a corollary of [ELTG] 4.3 and its equality
  case for real unit columns, restricted isometry from coherence, orthogonal matching pursuit with
  its recovery condition, and recovery by orthogonal matching pursuit and basis pursuit under the
  coherence condition;
- Gelfand widths and the compressive width (the identity case of the minimal error of
  QuasiMonteCarloSparseGridsAndTractability 4.1), their comparison, the measurement lower bound
  for exact ℓ¹ recovery and the two-sided bounds for the widths of the ℓ¹ ball.

Not owned:
- basis pursuit, the null space property and its equivalence with exact recovery, the existential
  4/√41 theorem, stable recovery in ℓ¹ and ℓ², and the restricted isometry property of
  sub-Gaussian designs with unspecified constants ([MSHD] 2.1–2.4); the explicit forms here imply
  the existential ones there;
- the restricted isometry property, the best s-term error and injectivity on sparse vectors
  ([MSF] 9.3);
- Slepian, Sudakov–Fernique and Gordon comparison and the expectation bounds for Gaussian matrices
  ([GCI], Layers 2–5);
- the distributional Johnson–Lindenstrauss bounds and the sketching theory ([RPS]);
- one-sided Gaussian concentration about the mean (LowRankRandomizedAndTensorApproximation
  §3.2);
- the logarithmic Sobolev inequality, Herbst's argument and nets for sub-Gaussian matrices
  ([RM] §§2.2, 2.4);
- n-term approximation from a Hilbert basis and Stechkin's characterization of its approximation
  spaces ([ApproximationSpaces](../ApproximationSpaces/README.md), AS-A13);
- Stechkin's inequality for 0 < p < q on ℓᵖ families (ParametricApproximationAndModelReduction
  2.3), which owns it; for q > 1, 2.2 follows from its finite case p = 1, and 2.2 is stated here
  for vectors on a finite index set with a set of s largest entries, the form that 2.3 above
  consumes;
- the relative bound for families of unit vectors with bounded inner products and the
  equiangular-line theory ([ELTG] Layers 4–5, the relative bound in 4.3);
- Gelfand numbers of operators and their s-number theory ([SN] SN-A08); 6.1 gives their value for
  the inclusion ℓ¹_N → ℓᵖ_N as a width, and 6.5 and 6.6 bound them;
- the minimal worst-case error of algorithms with linear information for a general solution
  operator, information complexity and tractability (QuasiMonteCarloSparseGridsAndTractability
  4.1); E^m of 6.1 is its case of the identity map, and 6.2 is kept here.

Boundary in one sentence: this roadmap owns the recovery guarantees of compressed sensing with
explicit constants, their random and deterministic sufficient conditions, and the lower bounds
through Gelfand widths, and the definitions of basis pursuit, the null space and restricted
isometry properties and the Gaussian and Johnson–Lindenstrauss estimates stay with their owners.

## Exact supplier contracts

### From [MathematicalStatisticsHighDimensional][MSHD]

- 2.1: the definitions `HasRestrictedNullspace`, `IsBasisPursuitSolution` and `designCol`, copied
  verbatim; the equivalence of the null space property for S with exact recovery of every vector
  supported on S, consumed in 5.7.
- 2.3: the definition `HasRobustNullspace`, copied verbatim; stable recovery with constants
  2(1 + ρ)²/(1 − ρ) and 2(3 + ρ)τ/(1 − ρ) for p = 1 and p = 2, compared in 2.3 and 2.4 and
  consumed in 3.4.
- 1.5: for 1 ≤ D and 5D < p, a family of 0/1 vectors with D ones, pairwise Hamming distance > D,
  and log of its size at least (D/2) log(p/(5D)); consumed in 6.4 with D = s and p = N.

### From [MathematicalStatisticsFoundations][MSF]

- 9.3: the restricted ℓ¹ norm, the restricted isometry property and the best s-term ℓ¹ error,
  defined there in prose; `restrictedL1Norm`, `HasRIP` and `bestSparseL1Error` are copied verbatim
  from the local copies of [MSHD]; the attainment of σ_s(x)₁ on a set of s largest entries,
  consumed in 1.3 and 2.3.

### From [GaussianComparisonInequalities][GCI]

- 5.1: the definition `toMatrix`, copied verbatim (its Lean docstring numbers it 5.0).
- 5.1: the bound E‖G‖ ≤ √m + √n for every m, n, consumed in 4.2.
- 5.3: for n ≥ 1 and every m, √m − √n ≤ E min over unit u of ‖Gu‖, consumed in 4.2.

### From [RandomProjectionsAndSketching][RPS]

- Conventions and 2.1: the definitions `HasIIDEntries`, `sparseSignMeasure` and `IsJLEntryLaw`,
  copied verbatim.
- 1.2 and 2.2: for independent standard Gaussian, Rademacher or sparse sign entries, every x and
  ε > 0, the probability that |‖Rx‖²/k − ‖x‖²| > ε‖x‖² is at most 2exp(−k(ε²/2 − ε³/3)/2);
  consumed in 4.6.

### From LowRankRandomizedAndTensorApproximation

- §3.2: for an L-Lipschitz function f on a finite-dimensional real inner product space, L > 0 and
  t ≥ 0, the standard Gaussian probability of f ≥ E f + t is at most exp(−t²/(2L²)); consumed in
  4.2 with L = 1 on `EuclideanSpace ℝ (Fin m × Fin s)`.

### From [EquiangularLinesAndTwoGraphs][ELTG]

- 4.3: over ℝ or ℂ, for n unit vectors in an inner product space of finite dimension d with
  |⟨x_i, x_j⟩| ≤ α for i ≠ j and dα² < 1, n ≤ d(1 − α²)/(1 − dα²); consumed in 5.3 with d = m,
  n = N and α = μ.

### From Mathlib and Tau Ceti

- Mathlib: `Matrix.toEuclideanLin`, `Matrix.submatrix`, `Matrix.l2_opNorm_def`, `hammingNorm`,
  `WithLp.ofLp`, `WithLp.toLp`, `PiLp`, `LinearMap.singularValues`,
  `LinearMap.singularValues_antitone`, `stdGaussian`, `stdGaussian_eq_map_pi_orthonormalBasis`,
  `gaussianReal`, `Measure.pi`, `HasLaw`, `iIndepFun`, `Measure.real`,
  `measure_biUnion_finset_le`, `IsMinOn`, `eigenvalue_mem_ball`, `Module.rank`.
- Tau Ceti: `rademacherMeasure`, `LinearMap.abs_singularValues_sub_singularValues_le`,
  `TauCeti.card_le_of_isSeparated_of_subset_closedBall`, `TauCeti.exists_finset_isCover_sphere`.

## Beyond this roadmap

No Tau Ceti roadmap owns these topics; each is material for a further roadmap built on this one.

- Complex measurement matrices, and the equivalence of the real and complex null space properties
  for real matrices [FR, Theorem 4.7, p. 80].
- The null space property of Gaussian matrices proved directly by Gordon's escape through the
  mesh, with better constants [FR, §9.4, Theorem 9.29, p. 294].
- Adaptive measurements and the adaptive compressive width [FR, Definition 10.3 and Theorem 10.4,
  p. 313; NW, Theorem 4.4, p. 111], and the removal of the conditions s > c₂ and p > 1 in the
  measurement lower bound [FR, §11.1, Theorem 11.7, p. 336].
- Iterative hard thresholding, compressive sampling matching pursuit and their restricted
  isometry analyses [FR, §6.3, p. 148, and §6.4, p. 156].
- Structured random matrices: partial random Fourier matrices and bounded orthonormal systems
  [FR, Chapter 12, p. 367].
- Recovery of low-rank matrices by nuclear norm minimization [FR, §4.6, p. 102; NN, §1.2].

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) at commit 609a366 (Apache-2.0), by the author of
this roadmap, works in `NASC/SparseRecovery.lean` over real and complex scalars, with its own
restricted norms and robust null space property. It proves without `sorry` square-root lifting
(3.3) as NASC.sqrt_sum_sq_le_div_sqrt_add; Stechkin's bound for q = 2 (2.2) as
NASC.restrictedL2_compl_le_div_sqrt; the comparison inequality of 2.3 for p = 2 and τ > 0, with
the ℓ¹ norm of x off any set of at most s indices in place of σ_s(x)₁, as
NASC.recovery_error_le_of_robustNullSpace, and the ℓ¹ comparison inequality with the constants of
FR, Theorem 4.20, from which the route of 2.3 starts, as NASC.restrictedL1_le_of_robustNullSpace;
and the supplier's equivalence of the null space property with exact recovery ([MSHD] 2.1) as
NASC.nullSpaceProperty_iff_basisPursuit_unique. It states with `sorry` the 4/√41 theorem with the
explicit constants of 3.4 (NASC.hasRobustNullSpaceProperty_of_restrictedIsometry) and the Gaussian
bound of 4.3 with the further hypotheses 0 < m, η < 1 and ε < 1
(NASC.gaussianMatrixLaw_not_restrictedIsometry_le). Nothing is consumed from it.

## References

- [FR] S. Foucart, H. Rauhut, *A Mathematical Introduction to Compressive Sensing*, Applied and
  Numerical Harmonic Analysis, Birkhäuser, 2013, Chapters 2–6, 8–10 and Appendix C.
- [NW] E. Novak, H. Woźniakowski, *Tractability of Multivariate Problems, Volume I: Linear
  Information*, EMS Tracts in Mathematics 6, European Mathematical Society, 2008, §4.2.
- [MT] P.-G. Martinsson, J. A. Tropp, Randomized numerical linear algebra: foundations and
  algorithms, *Acta Numerica* 29 (2020), 403–572, §8.5.
- [NN] Yu. Nesterov, A. Nemirovski, On first-order algorithms for ℓ₁/nuclear norm minimization,
  *Acta Numerica* 22 (2013), 509–575, §1.2.
- [D] R. A. DeVore, Nonlinear approximation, *Acta Numerica* 7 (1998), 51–150, §2.

[MSHD]: ../MathematicalStatisticsHighDimensional/README.md
[MSF]: ../MathematicalStatisticsFoundations/README.md
[RPS]: ../RandomProjectionsAndSketching/README.md
[RM]: ../RandomMatrices/README.md
[GCI]: ../GaussianComparisonInequalities/README.md
[ELTG]: ../EquiangularLinesAndTwoGraphs/README.md
[SN]: ../SNumbers/README.md
