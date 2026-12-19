# Roadmap: Jacobi operators and indeterminate moment problems

**Summary.** This roadmap builds the operator theory of the Hamburger moment problem: the Jacobi
operator of a three-term recurrence on `ℓ²`, the correspondence between determinacy of the
moment problem and essential self-adjointness, Carleman's criteria, and the description of all
solutions of an indeterminate problem.

- *Jacobi operators.* For real sequences `aₙ > 0` and `bₙ`, the expression
  `(τu)ₙ = aₙ uₙ₊₁ + bₙ uₙ + aₙ₋₁ uₙ₋₁` defines a minimal operator on finitely supported
  sequences and a maximal operator on `{u ∈ ℓ² : τu ∈ ℓ²}`; the maximal operator is the adjoint
  of the minimal one, with Green's formula expressed by the Wronskian. The orthonormal
  polynomials `pₙ` and the polynomials of the second kind `qₙ` solve `τp = zp` and
  `τq = e₀ + zq`; the minimal operator is essentially self-adjoint exactly when `(pₙ(z))ₙ ∉ ℓ²`
  for nonreal `z`, and `(pₙ(z))ₙ, (qₙ(z))ₙ` lie in `ℓ²` either for no nonreal `z` or for every
  complex `z` (the limit-point/limit-circle alternative). Bounded coefficients give a bounded
  operator with `‖T‖ ≤ sup |bₙ| + 2 sup aₙ`.
- *Determinacy.* The spectral measure at `e₀` of every self-adjoint extension in `ℓ²` solves the
  moment problem of `sₙ = (τⁿe₀)₀`; the problem is determinate exactly when the minimal operator
  is essentially self-adjoint, and then the polynomials are dense in `L²(μ)` (M. Riesz); a
  measure is determinate exactly when the polynomials are dense in `L²((1 + x²)μ)`. Carleman's
  criteria follow from the operator picture: `∑ 1/aₙ = ∞` gives determinacy, the moment bound
  `∑ s₂ₙ^(−1/(2n)) ≤ e ∑ 1/aₖ` turns this into Carleman's condition for the Hamburger problem,
  and symmetrization gives the Stieltjes form.
- *The indeterminate case.* The four Nevanlinna functions `A, B, C, D` are entire with
  `AD − BC = 1`; every solution satisfies the Weyl inequality, with equality exactly for the
  von Neumann solutions, those in whose `L²` the polynomials are dense; these are the spectral
  measures `μ_t`, `t ∈ ℝ ∪ {∞}`, of the self-adjoint extensions in `ℓ²`, with transform
  `−(A + tC)/(B + tD)`, purely atomic on the zeros of `B + tD` with masses `(∑ pₙ(x)²)⁻¹`, and they
  carry the largest possible point mass at each of their atoms. A Pick function with the
  asymptotic expansion of a moment sequence is the transform of a solution
  (Hamburger–Nevanlinna), and the solutions correspond exactly to the Pick functions and `∞`
  through `−(A + φC)/(B + φD)` (Nevanlinna's parametrization).

The roadmap is a synthesis of Schmüdgen (*The Moment Problem*, Chapters 4–7), Schmüdgen
(*Unbounded Self-adjoint Operators on Hilbert Space*, Chapter 16), Ismail (*Classical and
Quantum Orthogonal Polynomials in One Variable*, §11.2 and §21.1) and Koosis (*The Logarithmic
Integral I*, Chapter V). The layers follow proof dependency, with one exception: the Weyl
inequality of 4.3, which needs only Layer 1, is used in 2.4. The order is recurrence identities,
then the operators on `ℓ²`, then determinacy, then the indeterminate case.

The nearest roadmaps are these. [SpecialFunctionsOrthogonalPolynomialsGeneral][GEN] owns the
recurrence polynomials, the orthogonal polynomials of a measure, Favard's and Hamburger's
existence theorems and uniqueness for bounded coefficients. Its recurrence polynomials
`monicThreeTerm` and `corecursive` (§§1.1–1.2), their Casoratian (§1.2) and the
Christoffel–Darboux identity of a recurrence (§4.1) are in the pinned Tau Ceti and are used from
there; this roadmap consumes General's monic extremal property (§2.5), the orthonormal recurrence
and the Jacobi matrix of a measure (§§3.3–3.4), the Christoffel function (§4.3), the functional of
a recurrence and Favard's theorem (§§7.1–7.2) and the associated polynomials as integrals (§9.1).
[HankelFormsAndRealMomentProblems][HANKEL] owns the existence side of the Hamburger, Stieltjes
and Hausdorff problems and names the indeterminate problem, Nevanlinna's parametrization and
Carleman's criterion as outside its scope; nothing passes between it and this roadmap.
[UnboundedOperators][UO] §4.3 supplies the extension theory of symmetric operators. The spectral
measure of an unbounded self-adjoint operator with its resolvent formula
([SelfAdjointSpectralTheory][SAST] Part E) and the deficiency subspaces with von Neumann's
criterion ([UnboundedOperators][UO] §4.1) are in the pinned Tau Ceti and are used from there.
[SchrodingerOperatorsAndSpectralTypes][SCHR] treats continuous Schrödinger operators and has no
Jacobi operators.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/InnerProductSpace/Jacobi/` for Layers 1–2 and
`TauCeti/Probability/Moments/Indeterminate/` for Layers 3–4.

## How to read the build

Layer 1 defines the Jacobi expression, the polynomials of the first and second kind, the
Wronskian and the moment sequence of a Jacobi matrix, and proves the recurrence identities and
the orthonormality characterization of the solutions. Layer 2 defines the minimal and maximal
operators on `ℓ²(ℕ, ℂ)`, computes the adjoint, proves Green's formula, the limit-point/limit-circle
alternative and the criterion for essential self-adjointness, and treats bounded coefficients.
Layer 3 ties the spectral measures of self-adjoint extensions to the solutions, proves that
determinacy is essential self-adjointness, M. Riesz's density theorems and Carleman's criteria.
Layer 4 treats the indeterminate case: the Nevanlinna functions, the Weyl inequality, the von
Neumann solutions and their atoms, the Hamburger–Nevanlinna theorem and Nevanlinna's
parametrization. Each subsection has bold headlines with a Lean name, a locator with its printed
page or a proof route, and a *Needs:* line; each layer ends with a Checks subsection and
*Dependencies*.

## Conventions

- **Jacobi matrices.** A Jacobi matrix is a pair `a, b : ℕ → ℝ` with `aₙ > 0`. The Jacobi
  expression on complex sequences is `(τu)₀ = a₀u₁ + b₀u₀` and
  `(τu)ₙ₊₁ = aₙ₊₁uₙ₊₂ + bₙ₊₁uₙ₊₁ + aₙuₙ`, the matrix with `bₙ` on the diagonal and `aₙ` at
  `(n, n + 1)` and `(n + 1, n)` (Schmüdgen 2017, (5.24), p. 102; Schmüdgen 2012, (16.8),
  p. 368). The convention `(Ju)ₙ = aₙ₊₁uₙ₊₁ + bₙuₙ + aₙuₙ₋₁`, with the index of `a` shifted by one,
  is a different matrix (negative control in the Checks of Layer 1). The relation to the monic
  recurrence `monicThreeTerm` of SpecialFunctionsOrthogonalPolynomialsGeneral §1.1, in Tau Ceti
  as `Polynomial.monicThreeTerm`, is `α = b`, `β_{n+1} = aₙ²`.
- **Polynomials.** `pₙ = firstKind a b n` and `qₙ = secondKind a b n` are real polynomials with
  `p₀ = 1`, `p₁ = (X − b₀)/a₀`, `q₀ = 0`, `q₁ = 1/a₀` and
  `pₙ₊₁ = ((X − bₙ)pₙ − aₙ₋₁pₙ₋₁)/aₙ`; the sequences `p_z = (pₙ(z))ₙ` and `q_z = (qₙ(z))ₙ` are
  `firstKindSeq a b z` and `secondKindSeq a b z`. The sources normalize by `s₀`; here `s₀ = 1`.
- **Moments and solutions.** `sₙ = jacobiMoment a b n = (τⁿe₀)₀`, and `jacobiMeasures a b` is the
  set of probability measures `μ` on `ℝ` with integrable powers and `∫ xⁿ dμ = sₙ` (Schmüdgen's
  set of representing measures). The problem is *determinate* when this set is a subsingleton;
  *indeterminate* is `¬ (jacobiMeasures a b).Subsingleton`, which by 1.4 means at least two
  solutions. For a single measure, determinacy is Tau Ceti's
  `MeasureTheory.Measure.IsMomentDeterminate` (`TauCeti/Probability/Moments/Determinacy.lean`).
- **Hilbert space and operators.** The Hilbert space is Mathlib's `ℓ²(ℕ, ℂ)`, with inner product
  conjugate-linear in the first argument (Schmüdgen's is linear in the first). Operators are
  Mathlib's partial linear maps `ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ)`, with `LinearPMap.adjoint`,
  `LinearPMap.closure` and `IsSelfAdjoint`; *essentially self-adjoint* means that the closure is
  self-adjoint. `e₀ = lp.single 2 0 1`.
- **Transforms.** The transform of a finite measure is Mathlib's `resolventTransform μ z`, equal to
  `∫ (x − z)⁻¹ dμ(x)`, which is Schmüdgen's `I_μ(z)`. A finite measure `ν` is the spectral measure
  of `A` at `ξ` (`IsSpectralMeasureAt A ξ ν`) when `⟪ξ, u⟫ = ∫ (x − z)⁻¹ dν(x)` whenever `z` is
  nonreal and `Au − zu = ξ`; this pins the sign of the resolvent (see the Checks of Layer 3). It
  is not a second notion of spectral measure: for a self-adjoint `A` it holds exactly for the
  diagonal measure at `ξ` of Tau Ceti's projection-valued spectral measure `LinearPMap.spectralPVM`
  (`TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean`; SA-E05 of
  [SelfAdjointSpectralTheory][SAST]), by Tau Ceti
  `IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform` and Stieltjes inversion. Being a
  property of a measure, it keeps the proof of self-adjointness out of the statements.
- **Pick functions.** A Pick function is `φ : ℂ → ℂ` holomorphic on Mathlib's
  `UpperHalfPlane.upperHalfPlaneSet` with `Im φ ≥ 0` there, the hypotheses of Tau Ceti's
  Nevanlinna representation; constant real functions are included. The value `∞` of the
  parameter is encoded as `none : Option ℝ` in 4.4 and as a separate alternative in 4.7.
- **Junk values.** The Nevanlinna functions are `tsum`s; in the determinate case the series need not
  converge, and where one does not, `tsum` is `0`; for the Gaussian `nevD = 0`. (A series can
  converge in the determinate case: if `x` and `0` are atoms of the solution, then `p_z ∈ ℓ²` at
  `z = x` and at `z = 0`; Ismail, Theorem 11.2.1, p. 295.) Every statement about them carries the
  indeterminacy hypothesis. Carleman's conditions are stated as `∑' … = ∞` in `ℝ≥0∞`, where a
  vanishing moment gives `0 ^ (negative) = ⊤`; the real `rpow` would give `0` there. The sum over
  `n ≥ 1` avoids the exponent `−1/0`. Point masses use `μ.real {x}` and `(∑' ‖pₙ(x)‖²)⁻¹`, both real
  and finite in the indeterminate case.
- **Density.** `PolynomialsDense μ` says that every `f` with `MemLp f 2 μ` is within any `ε > 0`
  of a polynomial with complex coefficients in `eLpNorm`, so that no element of `Lp` has to be
  built.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.JacobiOperatorsAndIndeterminateMomentProblems`.

## Layer 1: Recurrence polynomials and the moment sequence

### 1.1 The Jacobi expression and the polynomials of both kinds

**Definitions** (`jacobiSeq`, `jacobiExpr`, `firstKind`, `secondKind`, `firstKindSeq`,
`secondKindSeq`): the expression `τ` as a `ℂ`-linear map of `ℕ → ℂ` and the two families of
polynomials of the Conventions (Schmüdgen 2017, Proposition 5.6, p. 98, and §5.4, p. 104).

- **Monic form** (`firstKind_eq_monicThreeTerm`): `pₙ = (a₀ ⋯ aₙ₋₁)⁻¹ Pₙ` and
  `qₙ = (a₀ ⋯ aₙ₋₁)⁻¹ Qₙ`, where `Pₙ = monicThreeTerm b β n` and `Qₙ = corecursive b β n` with
  `β_{k} = a_{k−1}²` (Schmüdgen 2017, Corollary 5.7, p. 98, for the leading coefficient). This
  holds for every real sequence `a`, without `aₙ > 0`: if `aₘ = 0`, both sides vanish from
  `n = m + 1` on.
- **Eigen-relations** (`jacobiExpr_firstKindSeq`): `τ p_z = z p_z` and `τ q_z = e₀ + z q_z` for
  every complex `z` (Schmüdgen 2017, Lemma 5.16, p. 105).

*Proof route.* Induction on `n` with the two recurrences; the eigen-relations are the recurrences
read at `n` and `n + 1`, with `q₁ = 1/a₀` producing the `e₀` term at `n = 0`.

*Needs:* Mathlib `Polynomial.aeval`; Tau Ceti `Polynomial.monicThreeTerm`,
`Polynomial.corecursive` (`TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.lean`).

### 1.2 The Wronskian

**Definition** (`wronskian`): `W(γ, β)ₙ = aₙ(γₙ₊₁βₙ − γₙβₙ₊₁)` (Schmüdgen 2017, §5.5, p. 108).

- **Green sum** (`sum_jacobiExpr_mul_sub`): `∑_{k ≤ n} ((τγ)ₖβₖ − γₖ(τβ)ₖ) = W(γ, β)ₙ` for all
  complex sequences (Schmüdgen 2017, Lemma 5.23, p. 108).
- Target in prose: the Wronskian of the two kinds,
  `aₙ(pₙ(z)qₙ₊₁(z) − pₙ₊₁(z)qₙ(z)) = 1` (Schmüdgen 2017, Corollary 5.25, (5.52), p. 110). It is
  the Casoratian `Pₙ Qₙ₊₁ − Pₙ₊₁ Qₙ = β₁ ⋯ βₙ` in the notation of 1.1 (Tau Ceti
  `Polynomial.monicThreeTerm_mul_corecursive_sub_mul_corecursive`), divided by `(a₀ ⋯ aₙ₋₁)² aₙ`
  through the monic form of 1.1; equivalently, it is the Green sum above with `γ = q_z`,
  `β = p_z`.

*Proof route.* The Green sum telescopes. For the Wronskian of the two kinds, by 1.1 the summand of
the Green sum with `γ = q_z`, `β = p_z` is `(e₀)ₖ (p_z)ₖ = δₖ₀`, so the sum is `p₀ = 1`.

*Needs:* §1.1; Tau Ceti `Polynomial.monicThreeTerm_mul_corecursive_sub_mul_corecursive`.

### 1.3 The polynomials `Aₙ, Bₙ, Cₙ, Dₙ`

- Target in prose: for `z, w ∈ ℂ` set `Aₙ(z, w) = (z − w)∑_{k ≤ n} qₖ(z)qₖ(w)`,
  `Bₙ(z, w) = −1 + (z − w)∑_{k ≤ n} pₖ(z)qₖ(w)`, `Cₙ(z, w) = 1 + (z − w)∑_{k ≤ n} qₖ(z)pₖ(w)`,
  `Dₙ(z, w) = (z − w)∑_{k ≤ n} pₖ(z)pₖ(w)`. Then each has the closed form of Schmüdgen 2017,
  Proposition 5.24, p. 109 (for example `Dₙ(z, w) = aₙ(pₙ₊₁(z)pₙ(w) − pₙ(z)pₙ₊₁(w))`, which is
  Tau Ceti's Christoffel–Darboux identity of a recurrence,
  `TauCeti.christoffelDarboux_of_recurrence`, for the orthonormal system), the identities
  (5.53)–(5.54) of Corollary 5.26, p. 111, hold, and
  `Aₙ(z, w)Dₙ(z, w) − Bₙ(z, w)Cₙ(z, w) = 1` (Corollary 5.27, p. 112; Ismail, (21.1.9), p. 531).

*Proof route.* Each closed form is the Green sum of 1.2 for the pair of solutions of
`τu = zu` and `τu = wu` (Schmüdgen 2017, proof of Proposition 5.24, p. 110); the determinant
identity follows from the closed forms and 1.2 (proof of Corollary 5.27).

*Needs:* §1.2; Tau Ceti `TauCeti.christoffelDarboux_of_recurrence` (for `Dₙ`).

### 1.4 The moment sequence and its solutions

**Definitions** (`jacobiMoment`, `jacobiMeasures`): `sₙ = (τⁿe₀)₀` and the set of solutions
(Schmüdgen 2017, §5.3, p. 103).

- **Orthonormality** (`mem_jacobiMeasures_iff`): a probability measure with integrable powers
  solves the problem exactly when `∫ pₘpₙ dμ = δₘₙ` (Schmüdgen 2017, Theorem 5.14, p. 104, with
  Proposition 5.6, p. 98).
- Target in prose: every Jacobi matrix has a solution (Favard; Schmüdgen 2017, Theorem 5.14 and
  Remark 5.15, p. 104). It is Favard's theorem of SpecialFunctionsOrthogonalPolynomialsGeneral
  §7.2, in its orthonormal form, composed with the orthonormality headline.
- Target in prose: the moment bound `s₂ₙ ≥ (a₀ ⋯ aₙ₋₁)²` for every `n` (Schmüdgen 2017, (6.11),
  p. 132). It is the monic extremal property of General §2.5, `∫ x²ⁿ dμ ≥ ∫ Pₙ² dμ`, with
  `∫ Pₙ² dμ = β₁ ⋯ βₙ = (a₀ ⋯ aₙ₋₁)²` (General §7.1), for any solution `μ`.

*Proof route.* For orthonormality, `sₙ = ⟪e₀, τⁿe₀⟫` and the vectors `eₙ` correspond to `pₙ`:
`τ eₙ = aₙ₋₁eₙ₋₁ + bₙeₙ + aₙeₙ₊₁` matches `x pₙ = aₙ₋₁pₙ₋₁ + bₙpₙ + aₙpₙ₊₁`, so
`∫ pₘpₙ dμ = ⟪eₘ, eₙ⟫` once the moments agree, and conversely orthonormality determines the
recurrence coefficients and hence the moments (SpecialFunctionsOrthogonalPolynomialsGeneral
§3.3, the orthonormal recurrence; the direction from the moments to orthonormality is General
§7.1, `L(PₘPₙ) = δₘₙ β₁ ⋯ βₙ`, through the monic form of 1.1). Existence is Favard's theorem of
General §7.2 with `α = b`, `β_{n+1} = aₙ²`, transported by the monic form of 1.1 and
orthonormality. For the moment bound, Schmüdgen's own route (p. 132): `(a₀ ⋯ aₙ₋₁)⁻¹ xⁿ − pₙ` has
degree `< n`, so `1 = ∫ (a₀ ⋯ aₙ₋₁)⁻¹ xⁿ pₙ dμ`, and Cauchy–Schwarz gives
`1 ≤ (a₀ ⋯ aₙ₋₁)⁻² s₂ₙ`.

*Needs:* §1.1; SpecialFunctionsOrthogonalPolynomialsGeneral §2.5 (the monic extremal property),
§3.3 (the orthonormal recurrence), §7.1 (the functional of a recurrence) and §7.2 (Favard's
theorem).

### Checks

- `τe₀ = (b₀, a₀, 0, …)` and `τe₁ = (a₀, b₁, a₁, 0, …)`.
- Negative control: the shifted convention `(Ju)ₙ = aₙ₊₁uₙ₊₁ + bₙuₙ + aₙuₙ₋₁` gives
  `(Je₀)₁ = a₁`, not `a₀`.
- `s₀ = 1`, `s₁ = b₀`, `s₂ = b₀² + a₀²`, `s₃ = b₀³ + 2a₀²b₀ + a₀²b₁` (Schmüdgen 2017, p. 103;
  recomputed for `a = (0.7, 1.3, 2.1, 0.5, …)`, `b = (0.4, −0.9, 0.25, …)` to `10⁻⁶⁰`).
- Negative control: with `b₁` replaced by `b₀` the formula for `s₃` is off by `0.637` for these
  parameters.
- For `aₙ = √(n + 1)`, `b = 0` (the standard Gaussian), `s₂ₙ = (2n − 1)!!` and `s₂ₙ₊₁ = 0` for
  `n ≤ 6`.
- For the Gaussian parameters, `p₃ = (x³ − 3x)/√6`, and `∫ p₃² dN(0, 1) = 1`.
- Negative control: `aₙ = n + 1`, `b = 0` gives `s₄ = 5`, not the Gaussian `3`.
- `q₁ = 1/a₀` and `q₂ = (X − b₁)/(a₀a₁)`.
- Negative control: `(X − b₁)/a₁`, missing `1/a₀`, is off from `q₂` by `0.419` at `x = 0.37` for
  the parameters above.
- The monic form of 1.1 holds for `n ≤ 6` at `z = 0.3 + 0.8i` to `10⁻⁶⁰` for both kinds.
- The monic form of 1.1 does not use `aₙ > 0`: for `a ≡ −1`, `b = 0`, `p₁ = −X = (−1)⁻¹P₁` and
  `p₂ = X² − 1 = P₂ = ((−1)(−1))⁻¹P₂`; for `a = (1, 0, 1, …)` with Lean's `0⁻¹ = 0`, `pₙ = 0` and
  `(a₀ ⋯ aₙ₋₁)⁻¹ = 0` for `n ≥ 2`. Exact for random integer and zero `a`, `n ≤ 8`.
- `W(q_z, p_z)ₙ = 1` for `n < 10` at `z = 0.3 + 0.8i`.
- Negative control: the opposite order gives `W(p_z, q_z)₀ = −1`.
- `W(γ, γ)ₙ = 0` for every sequence `γ`.
- Green sum for the parameters above with `γ = (1 + i, 2, −i, 0.5, 0, …)` and
  `β = (0.3, −1 + 2i, 1, i, 0, …)`: both sides are `2.52 − 0.7i`, `1.3i`, `−1.05` at
  `n = 0, 1, 2`. Negative control: the Wronskian with the opposite sign, `aₙ(γₙβₙ₊₁ − γₙ₊₁βₙ)`,
  gives `1.05` at `n = 2`.
- For `aₙ ≡ 1/2`, `b = 0`, `s₂ₙ = Cₙ/4ⁿ` with `Cₙ` the Catalan numbers, the moments of the
  semicircle law `(2/π)√(1 − x²)` on `[−1, 1]`.
- For the Gaussian, `N(0, 1) ∈ jacobiMeasures`; `N(0, 2)` is not (`s₂ = 2 ≠ 1`).

*Dependencies:* SpecialFunctionsOrthogonalPolynomialsGeneral §2.5, §3.3, §§7.1–7.2; Tau Ceti
recurrence polynomials, Casoratian and Christoffel–Darboux identity.

## Layer 2: The Jacobi operators on `ℓ²`

### 2.1 The minimal and maximal operators

**Definitions** (`jacobiMaxDomain`, `jacobiMax`, `jacobiMin`): the maximal operator is `τ` on
`{u ∈ ℓ² : τu ∈ ℓ²}`, and the minimal operator is its restriction to the span of the unit
vectors (Schmüdgen 2017, (6.4), p. 123; Schmüdgen 2012, (16.7)–(16.8), p. 368).

- **Domain and symmetry** (`jacobiMin_domain`): the domain of the minimal operator is the span of
  the unit vectors, and the minimal operator is symmetric.

*Proof route.* `τ eₙ` is finitely supported, so the span lies in the maximal domain. Symmetry is
the Green sum of 1.2 for finitely supported sequences, whose Wronskian vanishes for large `n`.

*Needs:* §1.2; Mathlib `lp.single`, `LinearPMap.domRestrict`, `LinearPMap.IsFormalAdjoint`.

### 2.2 The adjoint and Green's formula

- **Adjoint** (`adjoint_jacobiMin`): the adjoint of the minimal operator is the maximal operator
  (Schmüdgen 2017, Proposition 6.5, p. 123; Schmüdgen 2012, Proposition 16.7, p. 370).
- **Green's formula** (`tendsto_wronskian`): for `u, v` in the maximal domain,
  `W(ū, v)ₙ → ⟪T_max u, v⟫ − ⟪u, T_max v⟫` (Schmüdgen 2017, Proposition 6.5, p. 124, in Mathlib's
  convention for the inner product).

*Proof route.* `⟪T_min eₙ, v⟫ = (τv)ₙ` for every `v ∈ ℓ²` since `τ` is formally symmetric, so
`v` lies in the adjoint domain exactly when `τv ∈ ℓ²`. Green's formula is the Green sum of 1.2
with `γ = ū`, `β = v`, using `conj (τu) = τū` for real coefficients; both sides of the sum
converge since `u, v, τu, τv ∈ ℓ²`.

*Needs:* §§1.2, 2.1; Mathlib `LinearPMap.adjoint`.

### 2.3 Eigensolutions and deficiency indices

- **Eigensolutions** (`eq_smul_firstKindSeq`): if `T_max u = zu`, then `u = u₀ p_z` (Schmüdgen 2017,
  Proposition 6.6, p. 124).
- Target in prose: the minimal operator has deficiency indices `(0, 0)` or `(1, 1)`, the latter
  exactly when `p_z ∈ ℓ²` for nonreal `z` (Schmüdgen 2017, Corollary 6.7, p. 124; Schmüdgen 2012,
  Corollary 16.9, p. 371): the deficiency subspace `LinearPMap.deficiencySubspace` of Tau Ceti at
  `z` consists of the `c p_z ∈ ℓ²`.

*Proof route.* `τu = zu` determines `uₙ₊₁` from `uₙ, uₙ₋₁` since `aₙ > 0`, and `p_z` solves it with
`p₀ = 1`. The deficiency subspaces are the kernels of `T_max − z` by 2.2 and Tau Ceti
`LinearPMap.mem_deficiencySubspace_iff_adjoint` (the minimal domain is dense), and the complex
conjugation `u ↦ ū` exchanges those for `z` and `z̄`.

*Needs:* §§1.1, 2.2; Tau Ceti `LinearPMap.mem_deficiencySubspace_iff_adjoint`.

### 2.4 The limit-point/limit-circle alternative

- **Alternative** (`memℓp_firstKindSeq_iff`): if `p_z ∈ ℓ²` for one nonreal `z`, or `q_z ∈ ℓ²` for
  one nonreal `z`, or `p_x, q_x ∈ ℓ²` for one real `x`, then `p_z, q_z ∈ ℓ²` for every complex `z`
  (Schmüdgen 2017, Theorem 6.16 (iii)–(vi), pp. 130–131).
- **Essential self-adjointness** (`isSelfAdjoint_closure_jacobiMin_iff`): the minimal operator is
  essentially self-adjoint exactly when `p_z ∉ ℓ²` for every nonreal `z` (Schmüdgen 2017,
  Corollary 6.7, p. 124).

*Proof route.* For the alternative: `p_z ∈ ℓ²` and `q_z ∈ ℓ²` are equivalent for nonreal `z` by the
Weyl inequality of 4.3 applied to any solution (Schmüdgen 2017, Corollary 5.22, p. 108). If
`p_z, q_z ∈ ℓ²` for one `z ∈ ℂ`, write `p_x` by the variation-of-constants identity (5.53) of 1.3,
`pₙ₊₁(x) = pₙ₊₁(z) + (x − z)qₙ₊₁(z)∑_{k ≤ n}pₖ(z)pₖ(x) + (z − x)pₙ₊₁(z)∑_{k ≤ n}qₖ(z)pₖ(x)`, and
apply the discrete Grönwall-type Lemma 6.15 (p. 129) to get `p_x ∈ ℓ²`; likewise `q_x` from
(5.54) (Schmüdgen 2017, proof of Theorem 6.16, p. 131). Essential self-adjointness is von
Neumann's criterion for the closure, a closed symmetric operator (Tau Ceti
`isSelfAdjoint_iff_deficiencySubspace_eq_bot_and_deficiencySubspace_eq_bot`, in the namespace
`LinearPMap.IsFormalAdjoint`), whose deficiency subspaces are those of the minimal operator
(the shifts have the same closed range), with 2.3.

*Needs:* §§1.3, 1.4 (existence of a solution), 2.3, 4.3 (the Weyl inequality, whose proof does
not use 2.4); Tau Ceti
`isSelfAdjoint_iff_deficiencySubspace_eq_bot_and_deficiencySubspace_eq_bot`.

### 2.5 Bounded coefficients

- **Bounded operators** (`jacobiMax_bounded`): if `aₙ ≤ α` and `|bₙ| ≤ β`, the maximal domain is
  all of `ℓ²`, `‖T_max u‖ ≤ (β + 2α)‖u‖`, and `T_max` is self-adjoint (adaptation of Schmüdgen
  2017, Proposition 6.21, p. 133, whose bound is `3 max(α, β)`).
- **Converse** (`abs_le_of_norm_jacobiMin_le`): if `‖T_min u‖ ≤ c‖u‖` on the minimal domain, then
  `|bₙ| ≤ c` and `aₙ ≤ c` (Schmüdgen 2017, Proposition 6.21, p. 133); this holds for every real
  sequence `a`, without `aₙ > 0`.

*Proof route.* `τ = S + M + S*` with `S` the weighted shift `eₙ ↦ aₙeₙ₊₁` of norm
`sup aₙ` and `M` the diagonal operator of norm `sup |bₙ|`; a bounded symmetric operator defined
everywhere is self-adjoint. For the converse, `‖T eₙ‖² = aₙ₋₁² + bₙ² + aₙ²` (Schmüdgen 2017,
p. 133).

*Needs:* §§2.1–2.2; Tau Ceti `LinearPMap.isSelfAdjoint_of_surjective_addSub`
(`TauCeti/Analysis/InnerProductSpace/LinearPMap/PairShift.lean`): for bounded symmetric `T`
defined everywhere, `‖(T ± i)u‖ ≥ ‖u‖` gives a closed range, and a vector orthogonal to it is an
eigenvector of `T` for `∓i`, hence `0`.

### Checks

- `jacobiMax` on `e₀` gives `b₀e₀ + a₀e₁`.
- `e₀` lies in the minimal domain.
- The converse of 2.5 does not use `aₙ > 0`: `‖T_min eₙ‖² = aₙ₋₁² + bₙ² + aₙ²` (with `a₋₁ = 0`)
  for every real `a`, so `|bₙ| ≤ c` and `aₙ ≤ |aₙ| ≤ c`; for `a ≡ −1`, `b = 0` the hypothesis
  holds with `c = 2` (`‖S + S*‖ ≤ 2` for the unweighted shift `S`) and `aₙ = −1 ≤ 2`.
- For `aₙ ≡ 1/2`, `b = 0`, the truncations have norm `0.99978…` at size 150, approaching the bound
  `sup |b| + 2 sup a = 1` of 2.5; Schmüdgen's `3M = 3/2` is not sharp.
- For `aₙ ≡ 1`, `bₙ ≡ 1` the truncations approach the bound `3` (`2.99957…` at size 150).
- For the Gaussian (`aₙ = √(n + 1)`), the partial sums of `∑ |pₙ(i)|²` are `68.6`, `939`,
  `3.8·10⁴`, `7.2·10⁶` at `10, 20, 40, 80` terms: the limit-point case.
- For the lognormal parameters of the Checks of Layer 4, `∑ |pₙ(i)|² = 2.4502522746…`: the
  limit-circle case.
- For the same parameters, `∑ pₙ(0)² = 1.9824409074…` and `∑ qₙ(0)² = 0.4501204952…`, so the
  sequences `p_z`, `q_z` at `z = 0` lie in `ℓ²`.
- Negative control: in the limit-circle case `p_z` at `z = 0` lies in the maximal domain but not in
  the domain of the closure of the minimal operator (Schmüdgen 2017, Lemma 6.22, p. 134), so the two
  operators differ.

*Dependencies:* Layer 1; Tau Ceti deficiency subspaces and self-adjointness criteria; the
Weyl inequality of 4.3, whose *Needs:* are §§1.1 and 1.4 only, so no target of Layer 2 waits
for Layers 3–4.

## Layer 3: Self-adjoint extensions and determinacy

### 3.1 Spectral measures of self-adjoint extensions

**Definition** (`IsSpectralMeasureAt`): `ν` is finite and `⟪ξ, u⟫ = ∫ (x − z)⁻¹ dν(x)` whenever `z`
is nonreal and `Au − zu = ξ`.

- **Solutions from extensions** (`mem_jacobiMeasures_of_isSpectralMeasureAt`): if `A` is a
  self-adjoint extension of the minimal operator in `ℓ²` and `ν` is its spectral measure at `e₀`,
  then `ν` solves the moment problem and the polynomials are dense in `L²(ν)` (Schmüdgen 2017,
  Theorem 6.1, p. 121, Corollary 6.3, p. 123, and Definition 6.4, p. 123).
- That every self-adjoint `A` has a spectral measure at every `ξ`, unique by Stieltjes inversion,
  is not a target: it is the diagonal measure `(A.spectralPVM hA).diag ξ` of Tau Ceti's
  `LinearPMap.spectralPVM`, by `IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform`,
  unique by `MeasureTheory.Measure.ext_of_resolventTransform` (see *Conventions*).
- Target in prose: every solution is the spectral measure at `e₀` of a self-adjoint extension of
  the minimal operator in a possibly larger Hilbert space, multiplication by `x` on `L²(μ)`
  (Tau Ceti `MeasureTheory.Lp.maximalMultiplication`) through the isometry `eₙ ↦ pₙ`
  (Schmüdgen 2017, Proposition 6.2, p. 122, and Corollary 6.3, p. 123). It is a step of the route
  of 3.2.

*Proof route.* The spectral measure is the diagonal measure of Tau Ceti's `LinearPMap.spectralPVM`
(`TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean`), which satisfies the
resolvent formula by `IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform` and is unique
by Tau Ceti `MeasureTheory.Measure.ext_of_resolventTransform`. Its moments are
`∫ xⁿ dν = ⟪e₀, Aⁿe₀⟫ = (τⁿe₀)₀` because `e₀` lies in the domain of every power of `A` and `A`
agrees with `τ` on finitely supported sequences; `A` is the spectral integral of `x`
(`IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`), and the diagonal measure of `Aξ` is
`x² dν_ξ` (`TauCeti.ProjValMeasure.diag_spectralIntegral`), so `‖Aⁿe₀‖² = ∫ x²ⁿ dν` and every
power is integrable. The unitary `eₙ ↦ pₙ` of `ℓ²` onto `L²(ν)` intertwines `A` with
multiplication by `x` and has dense range since `e₀` is cyclic for a self-adjoint extension in
`ℓ²`; this is the density.

*Needs:* §§1.4, 2.1; Tau Ceti `LinearPMap.spectralPVM`,
`IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform`,
`IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`, `TauCeti.ProjValMeasure.diag_spectralIntegral`,
`ext_of_resolventTransform`.

### 3.2 Determinacy and essential self-adjointness

- **Correspondence** (`jacobiMeasures_subsingleton_iff`): the moment problem is determinate exactly
  when the minimal operator is essentially self-adjoint (Schmüdgen 2017, Theorem 6.10,
  pp. 126–127; Schmüdgen 2012, Theorem 16.11, p. 372).
- Target in prose: the forms "for one nonreal `z`" of 2.4, and the criterion that the problem is
  indeterminate exactly when `p_z, q_z ∈ ℓ²` at `z = 0` (Schmüdgen 2017, Theorem 6.16 (i)⇔(v),
  p. 130); it is the composition of this headline with 2.4.

*Proof route.* If the closure `T̄` is self-adjoint, every solution `μ` gives, by 3.1 in the larger
space, a self-adjoint extension `A_μ ⊇ T̄`; then `T̄` is a reducing part, and
`I_μ(z) = ⟪e₀, (T̄ − z)⁻¹e₀⟫` is the same for all solutions (Schmüdgen 2017, proof of
Theorem 6.10, (6.8), p. 127), so `μ` is unique by `ext_of_resolventTransform`. If `T̄` is not
self-adjoint, its deficiency indices are `(1, 1)` (2.3), it has a one-parameter family of
self-adjoint extensions in `ℓ²` (UnboundedOperators §4.3, UO-D02), and two of them have different
spectral measures at `e₀` since their resolvents at `e₀` differ (Schmüdgen 2017, Lemma 6.8,
p. 125); by 3.1 both are solutions.

*Needs:* §§2.3, 3.1; [UnboundedOperators][UO] §4.3 (UO-D02); Tau Ceti
`ext_of_resolventTransform`.

### 3.3 M. Riesz's density theorems

**Definition** (`PolynomialsDense`): the polynomials are dense in `L²(μ)`, in the functional form of
the Conventions.

- **Density** (`polynomialsDense_of_subsingleton`): in the determinate case the polynomials are
  dense in `L²(μ)` for the solution `μ` (Schmüdgen 2017, Theorem 6.10, p. 126).
- **Riesz's criterion** (`isMomentDeterminate_iff_polynomialsDense`): a measure with finite moments
  is moment-determinate exactly when the polynomials are dense in `L²((1 + x²)μ)` (Schmüdgen 2017,
  Corollary 6.11, p. 127).

*Proof route.* In the determinate case the closure is the unique self-adjoint extension, so the
solution is the spectral measure of an extension in `ℓ²`, and 3.1 gives the density. For the
criterion: if `μ` has finite support, both sides hold: `μ` is moment-determinate by Tau Ceti
`MeasureTheory.Measure.IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`, and density
holds in finite dimension. Otherwise
normalize `μ` to a probability measure, take its Jacobi matrix from
SpecialFunctionsOrthogonalPolynomialsGeneral §3.4, and use 3.2: determinacy is density of
`(x ± i)ℂ[x]` in the closure of `ℂ[x]` in `L²(μ)`, which is density of `ℂ[x]` in `L²((1 + x²)μ)` by
approximating compactly supported continuous functions (Schmüdgen 2017, proof of Corollary 6.11,
p. 127).

*Needs:* §§1.4, 3.1–3.2; SpecialFunctionsOrthogonalPolynomialsGeneral §3.4; Tau Ceti
`IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`.

### 3.4 Carleman's condition for Jacobi matrices

- **Carleman** (`determinate_of_tsum_inv_eq_top`): if `∑ 1/aₙ = ∞`, the minimal operator is
  essentially self-adjoint and the moment problem is determinate (Schmüdgen 2017, Corollary 6.19,
  pp. 131–132).

*Proof route.* Otherwise `p_z, q_z ∈ ℓ²` for nonreal `z` by 2.4, and by the Wronskian identity
of 1.2, `∑ 1/aₙ = ∑ (pₙqₙ₊₁ − pₙ₊₁qₙ) ≤ 2‖p_z‖‖q_z‖ < ∞` by Cauchy–Schwarz (Schmüdgen 2017,
p. 132); then 3.2.

*Needs:* §§1.2, 2.4, 3.2.

### 3.5 Carleman's condition for moment sequences

- **Moment bound** (`sum_jacobiMoment_rpow_le`):
  `∑_{n=1}^{N} s₂ₙ^(−1/(2n)) ≤ e ∑_{k<N} 1/aₖ` (adaptation of Schmüdgen 2017, (6.11)–(6.13),
  pp. 132–133, whose constant is `2e`: Carleman's inequality replaces (6.12)–(6.13)).
- **Hamburger** (`isMomentDeterminate_of_tsum_eq_top`): if `∑_{n ≥ 1} s₂ₙ^(−1/(2n)) = ∞`, the
  measure is moment-determinate (Schmüdgen 2017, Theorem 4.3 (i), p. 80, with the second proof,
  pp. 132–133; Koosis, Chapter V, §C.1, p. 126).
- **Stieltjes** (`eq_of_tsum_eq_top_stieltjes`): for `μ` on `[0, ∞)`, if
  `∑_{n ≥ 1} sₙ^(−1/(2n)) = ∞`, then `μ` is the only measure on `[0, ∞)` with its moments
  (Schmüdgen 2017, Theorem 4.3 (ii), p. 80).

*Proof route.* The moment bound: by 1.4, `s₂ₙ^(−1/(2n)) ≤ (a₀ ⋯ aₙ₋₁)^(−1/n)` (6.11); Tau Ceti's
Carleman inequality for finite sections, `TauCeti.carleman_sum_range_le_sum_one_add_inv_pow`
(`TauCeti/Analysis/Inequalities/Carleman.lean`), applied to `cₖ = 1/aₖ` in `ℝ≥0∞`, gives
`∑_{n=1}^{N} (c₀ ⋯ cₙ₋₁)^(1/n) ≤ ∑_{k<N} (1 + 1/(k + 1))^(k+1) cₖ`, and
`(1 + 1/m)^m ≤ e` is Mathlib `Real.one_add_inv_pow_le_exp`. Hamburger: a measure with finite
support is determinate by Tau Ceti
`MeasureTheory.Measure.IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`; otherwise
normalize to a probability
measure, take its Jacobi matrix (General §3.4); a divergent left side forces `∑ 1/aₖ = ∞`, and
3.4 with 1.4 gives uniqueness among probability measures, hence among all measures with the same
moments after scaling. Stieltjes: the symmetrization
`σ(B) = (μ({x ≥ 0 : √x ∈ B}) + μ({x ≥ 0 : −√x ∈ B}))/2`, the image of `μ` under `x ↦ ±√x` with
equal weights, has moments `σ₂ₙ = sₙ` and `σ₂ₙ₊₁ = 0`, so the Hamburger form
applies to `σ`; the symmetrization of another solution `ν` on `[0, ∞)` has the same moments, and
`μ`, `ν` are the images of their symmetrizations under `x ↦ x²` (Schmüdgen 2017, Propositions
3.18–3.19, p. 68, used in the proof of Theorem 4.3, p. 81).

*Needs:* §§1.4, 3.4; SpecialFunctionsOrthogonalPolynomialsGeneral §3.4; Mathlib
`Real.one_add_inv_pow_le_exp`; Tau Ceti `TauCeti.carleman_sum_range_le_sum_one_add_inv_pow`,
`IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`.

### Checks

- `IsSpectralMeasureAt`: for `aₙ ≡ 1/2`, `b = 0`, the semicircle law `(2/π)√(1 − x²) dx` is the
  spectral measure at `e₀`: at `z = 0.3 + 0.5i` the continued fraction for `⟪e₀, (T − z)⁻¹e₀⟫`
  and `∫ (x − z)⁻¹ dν` both equal `−0.3237201996… + 1.1717114284…i`. Negative control: the
  convention `(A − z)⁻¹` replaced by `(z − A)⁻¹` changes the sign and misses by `2.43`.
- `IsSpectralMeasureAt` for `A = c · id` on `ℓ²` (domain everything) and `ξ = e₀` holds for `δ_c`,
  since `u = e₀/(c − z)`, and fails for `δ_{c'}` with `c' ≠ c`: the definition pins the measure.
- `PolynomialsDense` holds for the Gaussian (an exponential moment; General §8.1).
- `PolynomialsDense` holds for every finitely supported measure.
- Negative control: `PolynomialsDense` fails for the lognormal law, an absolutely continuous
  solution of an indeterminate problem, which by 4.5 is not a von Neumann solution.
- `IsMomentDeterminate` holds for every Gaussian law (Tau Ceti
  `TauCeti.Probability.isMomentDeterminate_gaussianReal`,
  `TauCeti/Probability/Distributions/Gaussian/Moments.lean`), so the criterion of 3.3 gives
  `PolynomialsDense` for `(1 + x²)N(0, 1)`.
- Negative control: the standard lognormal law is not moment-determinate (Tau Ceti
  `TauCeti.Probability.not_isMomentDeterminate_logNormalMeasure`,
  `TauCeti/Probability/Distributions/LogNormal/MomentIndeterminacy.lean`), so by 3.3 the
  polynomials are not dense in `L²((1 + x²)μ)` for it.
- Carleman for `e^(−|x|)/2`, with `s₂ₙ = (2n)!`: the partial sums of `∑ s₂ₙ^(−1/(2n))` are
  `2.73, 5.65, 9.69` at `10, 100, 2000` terms and `n s₂ₙ^(−1/(2n)) → e/2 = 1.359`: divergent,
  hence determinate.
- Carleman for `e^(−|x|^(1/2))/4`, with `s₂ₙ = (4n + 1)!`: the partial sums are
  `0.2076, 0.2402, 0.2445`, convergent, as they must be, since this law is indeterminate by
  Krein's criterion (Schmüdgen 2017, Example 4.18, p. 88).
- Negative control: the Stieltjes terms `sₙ^(−1/(2n)) = e^(−n/4)` of the lognormal law sum to
  `3.52`, so the Stieltjes form does not apply to that indeterminate law.
- The moment bound of 3.5 for the lognormal parameters: `0.57806 ≤ 1.42494` at `N = 5` and
  `0.58198 ≤ 1.42499` at `N = 17` (Schmüdgen's `2e` gives `2.84987` and `2.84998`).
- (6.11) for the lognormal parameters: `s₂ₙ^(1/(2n)) = e^n` against
  `(a₀ ⋯ aₙ₋₁)^(1/n) = 2.16, 6.35, 138.7` at `n = 1, 2, 5`.

*Dependencies:* Layers 1–2; [UnboundedOperators][UO] §4.3;
SpecialFunctionsOrthogonalPolynomialsGeneral §3.4; Tau Ceti spectral measures, moment
determinacy and Carleman's inequality.

## Layer 4: The indeterminate case

Throughout this layer the moment problem is indeterminate. By 3.2 and 2.4, `p_z, q_z ∈ ℓ²` for every
complex `z`.

### 4.1 The Nevanlinna functions

**Definitions** (`nevA`, `nevB`, `nevC`, `nevD`): `A(z) = z∑ qₙ(z)qₙ(0)`,
`B(z) = −1 + z∑ pₙ(z)qₙ(0)`, `C(z) = 1 + z∑ qₙ(z)pₙ(0)`, `D(z) = z∑ pₙ(z)pₙ(0)`, the
limits at `w = 0` of the polynomials of 1.3 (Schmüdgen 2017, §7.1, p. 147; Ismail,
(21.1.1)–(21.1.4), pp. 530–531).

- **Entire functions** (`nevanlinna_entire`): `A, B, C, D` are entire and `AD − BC = 1`
  (Schmüdgen 2017, Lemma 7.2, p. 146, and (7.2), p. 147; Ismail, Theorem 21.1.1, p. 531).

*Proof route.* `∑ |pₙ(z)|²` and `∑ |qₙ(z)|²` are bounded on compact sets (Schmüdgen 2017, Lemma 7.1,
p. 145), so the series converge locally uniformly and the limits are entire; `AD − BC = 1` is the
limit of 1.3.

*Needs:* §§1.3, 2.4, 3.2.

### 4.2 Zeros of the Nevanlinna functions

- **Nonvanishing** (`nevD_ne_zero`): `B(z)D(z)‾ − B(z)‾D(z) = (z − z̄)‖p_z‖²`; for nonreal `z`,
  `D(z) ≠ 0` and `B(z) + tD(z) ≠ 0` for real `t`; and `D(z)ζ + B(z) ≠ 0` for `Im z > 0`,
  `Im ζ ≥ 0` (Schmüdgen 2017, Proposition 7.4 (iii)–(v), pp. 147–148).

*Proof route.* The identity is the limit of the closed forms of 1.3 at `w = z̄`, where
`p_z̄ = p̄_z`, with 4.1. If `D(z)ζ + B(z) = 0`, substituting `B = −ζD` turns the left side into
`−2i Im ζ |D(z)|²` while the right side is `2i Im z ‖p_z‖²` with `‖p_z‖ ≥ |p₀| = 1`; for
`Im z > 0` this forces `Im ζ < 0`. The other two claims are the cases `ζ = t` real and, when
`D(z) = 0`, the identity itself (Schmüdgen 2017, p. 148).

*Needs:* §§1.3, 4.1.

### 4.3 The Weyl inequality and von Neumann solutions

- **Weyl inequality** (`tsum_norm_sq_le`): for every solution `μ` and nonreal `z`,
  `∑ |qₙ(z) + I_μ(z)pₙ(z)|² ≤ Im I_μ(z)/Im z` (Schmüdgen 2017, Proposition 5.21, (5.39), p. 107);
  it holds in the determinate case as well.
- **Von Neumann criterion** (`polynomialsDense_iff`): the polynomials are dense in `L²(μ)` exactly
  when equality holds in the Weyl inequality, and exactly when `(x − z)⁻¹` is an `L²(μ)` limit of
  polynomials, for any one nonreal `z` (Schmüdgen 2017, Theorem 6.13, p. 128, and Proposition 7.10,
  p. 151).

*Proof route.* `⟨(x − z)⁻¹, pₙ⟩_{L²(μ)} = qₙ(z) + I_μ(z)pₙ(z)` (Schmüdgen 2017, Proposition 5.21,
p. 107, from `qₙ(z) = L_x((pₙ(x) − pₙ(z))/(x − z))`, Proposition 5.18, p. 106, which is the
integral formula for the associated polynomials of SpecialFunctionsOrthogonalPolynomialsGeneral
§9.1 in orthonormal normalization), and Bessel's
inequality in `L²(μ)` with `‖(x − z)⁻¹‖² = Im I_μ(z)/Im z`. Equality is `(x − z)⁻¹` in the closure
of the polynomials; one such `z` gives all powers `(x − z)⁻ᵏ` and their conjugates, whose span is
dense (Schmüdgen 2017, proof of Theorem 6.13 and Lemma 6.9, pp. 125–128).

*Needs:* §§1.1, 1.4; SpecialFunctionsOrthogonalPolynomialsGeneral §9.1 (associated polynomials as
integrals); Mathlib Bessel's inequality `Orthonormal.tsum_inner_products_le`.

### 4.4 The von Neumann solutions

**Definitions** (`nevNum`, `nevDenom`): `A + tC` and `B + tD` for `t ∈ ℝ`, and `C`, `D` for `t = ∞`.

- **Von Neumann solutions** (`vonNeumann_solutions`): for each `t ∈ ℝ ∪ {∞}` there is a self-adjoint
  extension `Tₜ` of the minimal operator inside the maximal one whose spectral measure `μ_t` at
  `e₀` is a solution with `I_{μ_t}(z) = −(A(z) + tC(z))/(B(z) + tD(z))` (`−C(z)/D(z)` for `t = ∞`);
  and a solution has dense polynomials exactly when its transform is one of these (Schmüdgen 2017,
  Theorem 6.23, pp. 134–135, and Theorem 7.6, p. 149; Schmüdgen 2012, Corollary 16.27 and
  Theorem 16.28, p. 382).
- Target in prose: the maximal domain is the direct sum of the domain of the closure of the minimal
  operator and the span of the sequences `p = p_z`, `q = q_z` at `z = 0` (Schmüdgen 2017,
  Lemma 6.22, p. 134); the self-adjoint extensions in `ℓ²` are exactly the restrictions `Tₜ` of
  `T_max` to the closure domain plus `ℂ(q + tp)`, and `ℂp` for `t = ∞` (Theorem 6.23, p. 134); and
  for a von Neumann solution `μ` and nonreal `z, w`,
  `I_μ(z) = −(A(z, w) + I_μ(w)C(z, w))/(B(z, w) + I_μ(w)D(z, w))` (Proposition 7.5, p. 148). The
  identity fails for other solutions: for the lognormal law at `z = 0.5 + i`, `w = −1 + 0.5i` the
  left side is `0.2056486242 + 0.6470315977i` and the right side `0.2038333901 + 0.7395898734i`.

*Proof route.* Lemma 6.22 from 2.2 and 2.3 (deficiency `(1, 1)`, and for `p = p_z`, `q = q_z` at
`z = 0`, `T_max p = 0` and `T_max q = e₀`); Theorem 6.23 by the boundary form `W(ū, v)_∞` of 2.2
restricted to the two-dimensional quotient, with UnboundedOperators §4.3 (UO-D02) for the count of
extensions. The transform formula: Proposition 7.5 from Proposition 5.21, Parseval in `L²(μ_t)` (the
`pₙ` are an orthonormal basis there since `μ_t` is a von Neumann solution) and 1.3, then
`w = iy → 0` with `I_{μ_t}(iy) → t` (Schmüdgen 2017, Lemma 6.24, p. 135) and 4.2 for the
denominators. The criterion: von Neumann solutions are the spectral measures of the `Tₜ` by 3.1 and
the unitary `ℓ² → L²(μ)` of a von Neumann solution (Definition 6.4, p. 123), and the transform
determines the measure.

*Needs:* §§2.2–2.3, 3.1, 4.1–4.3; [UnboundedOperators][UO] §4.3 (UO-D02); Tau Ceti
`ext_of_resolventTransform`.

### 4.5 Atoms and maximal masses

- **Atoms** (`vonNeumann_atoms`): `μ_t` is carried by the zeros of `B + tD` (of `D` for `t = ∞`), a
  set with finitely many points in every bounded interval; the atoms of `μ_t` are exactly these
  zeros, with masses `μ_t{x} = (∑ pₙ(x)²)⁻¹` (Schmüdgen 2017, Theorem 7.7 (i), (iii), pp. 149–150).
- **Maximal masses** (`measureReal_singleton_le`): every solution has `μ{x} ≤ (∑ pₙ(x)²)⁻¹`, with
  equality exactly when `μ` is a von Neumann solution with an atom at `x` (Schmüdgen 2017,
  Theorem 7.15, p. 158, and Corollary 7.17, p. 159).
- **Removing an atom** (`isMomentDeterminate_restrict_compl_singleton`): a von Neumann solution
  with one atom removed is moment-determinate (Schmüdgen 2017, Corollary 7.18, p. 160).
- Target in prose: each real `x` lies in the support of exactly one `μ_t`, so the supports of the
  von Neumann solutions partition `ℝ` (Schmüdgen 2017, Theorem 7.7 (ii), p. 150).

*Proof route.* Atoms: the transform `−(A + tC)/(B + tD)` is meromorphic with no common zeros of
numerator and denominator (`AD − BC = 1`), so the support is the zero set of the denominator
(Stieltjes inversion; Tau Ceti `tendsto_mul_im_resolventTransform` recovers the atoms),
discrete since the denominator is a nonzero entire function; an atom `x` is an eigenvalue of
`Tₜ` with eigenvector `p_x` by 2.3, and `μ_t{x} = |⟪e₀, p_x⟫|²/‖p_x‖² = ‖p_x‖⁻²`. Maximal
masses: `μ{x} ≤ (∑_{k ≤ n} pₖ(x)²)⁻¹` for every `n` is the Christoffel bound
(SpecialFunctionsOrthogonalPolynomialsGeneral §4.3, the Christoffel function, with
`q = K_n(·, x)/K_n(x, x)`); the equality case follows Schmüdgen's
comparison (7.20)–(7.25) of `μ{x}` with `μ_t{x}` through the Pick parameter of 4.7 and
Lemma 7.16, p. 158. Removing an atom: if `μ − μ{x}δ_x` were indeterminate, adding a larger mass at
`x` to one of its von Neumann solutions would give a solution of the original problem with mass
exceeding the maximum (Schmüdgen 2017, proof of Corollary 7.18, p. 160).

*Needs:* §§2.3, 4.1, 4.4, 4.7; SpecialFunctionsOrthogonalPolynomialsGeneral §4.3
(the Christoffel function); Tau Ceti `tendsto_mul_im_resolventTransform`.

### 4.6 The Hamburger–Nevanlinna theorem

- **Asymptotic characterization** (`exists_measure_of_tendsto`): a Pick function `F` with
  `y^(n+1)(F(iy) + ∑_{k ≤ n} sₖ(iy)^(−(k+1))) → 0` as `y → ∞` for every `n` is the transform of a
  finite measure with moments `sₖ` (Schmüdgen 2017, Proposition 7.12 (ii), pp. 154–155).
- Target in prose: conversely, every solution satisfies these asymptotics, uniformly over the
  solutions for fixed `n` (Proposition 7.12 (i), p. 153); for a single measure this is Tau Ceti
  `tendsto_mul_I_pow_mul_resolventTransform_add_sum` with `r = n + 1`.

*Proof route.* Write `F` by Tau Ceti's Nevanlinna representation
`F(z) = bz + ∫ (1 + xz)/(x − z) dρ(x) + c` (`exists_isFiniteMeasure_eq_nevanlinnaKernel_add`); the
case `n = 0` gives `y |F(iy)|` bounded, which forces `b = 0`, `∫ (1 + x²) dρ < ∞` and `F = I_μ` with
`dμ = (1 + x²)dρ`: `Im F(iy)/y → 0` gives `b = 0`; `y Im F(iy) = ∫ y²(1 + x²)/(x² + y²) dρ` bounded
gives `∫ (1 + x²) dρ < ∞` by monotone convergence; then `(1 + xz)/(x − z) = (1 + x²)/(x − z) − x`
turns the representation into `I_μ(z)` plus a constant, which vanishes since `F(iy) → 0` (Schmüdgen
2017, Theorem A.14, p. 503, stated there without proof). The even-order conditions then
give `∫ x²ⁿ dμ = s₂ₙ` by monotone convergence, (7.14), and the odd-order ones the remaining moments
(Schmüdgen 2017, pp. 154–155).

*Needs:* Tau Ceti `exists_isFiniteMeasure_eq_nevanlinnaKernel_add`,
`tendsto_mul_I_pow_mul_resolventTransform_add_sum`.

### 4.7 The Nevanlinna parametrization

- **Parametrization** (`nevanlinna_parametrization`): every Pick function `φ` gives a solution with
  `I_μ(z) = −(A(z) + φ(z)C(z))/(B(z) + φ(z)D(z))` on the upper half-plane, and every solution is of
  this form for some Pick function or has `I_μ = −C/D` (Schmüdgen 2017, Theorem 7.13, p. 156;
  Schmüdgen 2012, Theorem 16.34, p. 388; Ismail, Theorem 21.1.2, p. 531, in a different sign
  convention, Schmüdgen 2017, Remark 7.14, p. 157).
- Target in prose: the Pick function is determined by the solution,
  `φ = −(A + I_μB)/(C + I_μD)` on the upper half-plane, so the correspondence is a bijection; the
  constant real parameters and `∞` give the von Neumann solutions (Schmüdgen 2017, pp. 156–157).

*Proof route.* Write `H_z(ζ) = −(A(z) + ζC(z))/(B(z) + ζD(z))` for `Im z > 0`. By Schmüdgen 2017,
Lemma 7.11, p. 153, `H_z` maps the open upper half-plane onto the interior of the Weyl disc `K_z`
and `ℝ ∪ {∞}` onto its boundary; by Proposition 7.10, p. 151 (the Weyl inequality of 4.3
rewritten with 4.2 and `AD − BC = 1`), `I_μ(z)` lies in `K_z` for every solution, on the boundary
exactly for von Neumann solutions. Given a Pick function `φ`: a real constant `t` is the von
Neumann solution `μ_t` of 4.4; otherwise `I(z) = H_z(φ(z))` is holomorphic with values in the
interior of `K_z` (denominator nonzero by 4.2), hence a Pick function. It satisfies the
asymptotics of 4.6: it is a convex combination of two boundary values `I_{μ_t}(z)` (Lemma 7.11),
and the asymptotics of 4.6 hold uniformly over all solutions (Proposition 7.12 (i)); 4.6 gives
the solution (Schmüdgen 2017, proof of Theorem 7.13, p. 156). Conversely, a von Neumann solution
is `μ_t` by 4.4, the case `t = ∞` being the alternative `−C/D`; for any other solution `μ` set
`φ = −(A + I_μB)/(C + I_μD)`, the inverse of `H_z` at `I_μ(z)`. Since `I_μ(z)` is interior to
`K_z` and `−C/D = H_z(∞)` lies on its boundary, `C + I_μD ≠ 0`, and `φ` maps into the open upper
half-plane by Lemma 7.11, so it is a Pick function.

*Needs:* §§4.2–4.4, 4.6 (including its prose target, the uniform asymptotics).

### Checks

- At `z = 0`: `A(0) = 0`, `B(0) = −1`, `C(0) = 1`, `D(0) = 0`.
- Hence `0` is an atom of `μ_∞` and of no other `μ_t`.
- Lognormal law (`sₙ = e^(n²/2)`; Schmüdgen 2017, Examples 4.22–4.23, pp. 89–90): the Jacobi
  parameters, computed from the moments at 3500 digits (stable to `10⁻²⁵⁰⁰` against 2500 digits),
  are `a₀ = 2.1611974158…`, `b₀ = e^(1/2)` and `aₙ₊₁/aₙ → e² = 7.389056…`.
- For the lognormal parameters `∑ 1/aₙ = 0.5242239503904…`: Carleman's condition of 3.4 fails.
- With 36 terms, `|AD − BC − 1| < 2·10⁻⁶⁰` at `z = 0.4 + 0.3i`, `−2 + i` and `1.7`.
- `|D(i)| = 2.0792572712`.
- Proposition 7.4 (iii) holds at `z = i` to `10⁻⁶⁰`.
- Weyl inequality at `z = 0.5 + i` for the lognormal law itself: `I_μ(z)` is
  `0.2056486242 + 0.6470315977i`, and `∑ |qₙ + I_μpₙ|² = 0.5521832794` is less than
  `Im I_μ/Im z = 0.6470315977` (strict: the lognormal law is not a von Neumann solution).
- Weyl equality at `z = 0.5 + i`: for `μ_0`, `μ_{−1.5}` and `μ_∞` the two sides agree
  (`0.2413510531`, `0.3556260026`, `0.4637129328`).
- Negative control for the hypothesis of the transform identity of 4.4: for the lognormal law at
  `z = 0.5 + i`, `w = −1 + 0.5i`, the right side is `0.2038333901 + 0.7395898734i`, not
  `I_μ(z)`; for `μ_0` both sides are `0.1689526856 + 0.2413510531i`.
- Negative control: dropping the minus sign in `−A/B` gives `Im I/Im z = −0.2414 < 0`, which is
  not the transform of a positive measure.
- The atoms of `μ_0` are the zeros of `B`: `−0.9016500763`, `2.4554138277`, `27.367287283`,
  `228.99813601`, ….
- The masses `(∑ pₙ(x)²)⁻¹` at these atoms sum to `1.0000000000`.
- The first two moments of that atomic measure are `1.6487212707 = e^(1/2)` and
  `7.3890560989 = e²`, as they must be.
- Negative control for the indeterminacy hypothesis: for the Gaussian, `∑ pₙ(i)pₙ(0)` diverges,
  `tsum` is `0`, and `nevD = 0` everywhere, so `nevD_ne_zero` fails without it.
- For the Gaussian none of the four series is absolutely summable at `z ≠ 0` (on the real line
  `|pₙ(x)|` is of order `n^(−1/4)` by the Hermite asymptotics; tested at
  `z = 0.3, 1, −2.5, 2 + i, 0.1i`): the partial sums of the absolute values at
  `z = 0.3` are `12.0, 23.8, 46.3` (for `nevD`) at `500, 2000, 8000` terms, growing like `√N` on the
  real line, and exponentially off it (`4.2·10⁹, 2.2·10¹⁹, 5.9·10³⁸` at `z = 2 + i`). So `A = 0`,
  `B = −1`, `C = 1`, `D = 0` at every `z`, and these junk values still satisfy `AD − BC = 1`.

*Dependencies:* Layers 1–3 (the Weyl inequality of 4.3 needs Layer 1 only, and Layer 2 uses it);
within the layer, 4.5 uses 4.7, which does not use 4.5; [UnboundedOperators][UO] §4.3; Tau Ceti Pick
functions and resolvent transforms; SpecialFunctionsOrthogonalPolynomialsGeneral §4.3, §9.1.

## Downstream consumers

- Natural later consumers: the essential spectrum of Jacobi operators with convergent
  coefficients (Blumenthal–Weyl), which needs the operators of 2.1 and the bounded case 2.5.
- [ChebyshevSeriesAndRationalApproximation][CHEB] §10.4 proves the convergence of Padé
  approximants of Stieltjes functions under Carleman's condition, citing the criterion from
  Baker–Graves-Morris; the Stieltjes form of 3.5 here could supply that step.
- Discrete Schrödinger operators on the half-line are the case `aₙ ≡ 1` of Layer 2.
- [MultivariateMomentProblemsAndPositivstellensatze][MULTI] §4.1 consumes Riesz's criterion of 3.3
  and the Hamburger form of Carleman's criterion of 3.5.
- [AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials][APT] and
  [OrthogonalPolynomialsOnTheUnitCircle][OPUC] name this roadmap as the owner of the Jacobi
  operator on `ℓ²` and consume none of its targets; the first leaves Blumenthal's theorem, through
  Weyl's theorem for compact perturbations of the operators of 2.1, in its *Beyond*.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the Jacobi expression, the polynomials of the second kind with the Wronskian and Green-sum
  identities, the polynomials `Aₙ, Bₙ, Cₙ, Dₙ`, the moment sequence of a Jacobi matrix and its
  solution set with the orthonormality characterization and the moment bound (Layer 1);
- the minimal and maximal Jacobi operators on `ℓ²(ℕ, ℂ)`, the adjoint and Green's formula,
  eigensolutions and deficiency indices, the limit-point/limit-circle alternative, essential
  self-adjointness and the bounded case (Layer 2);
- spectral measures of self-adjoint extensions as solutions, the correspondence of determinacy
  with essential self-adjointness, M. Riesz's density theorems, and Carleman's criteria for
  Jacobi matrices and for the Hamburger and Stieltjes problems (Layer 3);
- the Nevanlinna functions, the Weyl inequality, the von Neumann solutions with their atoms and
  maximal masses, the Hamburger–Nevanlinna theorem and Nevanlinna's parametrization (Layer 4).

**Not owned here.**

- [SpecialFunctionsOrthogonalPolynomialsGeneral][GEN] owns the recurrence polynomials and their
  Casoratian (§§1.1–1.2), the orthogonal polynomials of a measure and their recurrence (Layers
  2–3), Christoffel–Darboux and the Christoffel function (Layer 4), Gauss quadrature (Layer 5),
  Favard's and Hamburger's theorems and uniqueness for bounded coefficients (§§7.1–7.4),
  completeness under an exponential moment (§8.1) and Markov's theorem for
  compact support (§§9.2–9.3). Its *Beyond* names M. Riesz's theorem and the indeterminate
  problem, which are owned here. Its recurrence polynomials, their Casoratian and the
  Christoffel–Darboux identity of a recurrence are in the pinned Tau Ceti
  (`TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.lean`). Layer 1 defines the orthonormal
  polynomials from the Jacobi matrix and relates them to its monic ones (1.1); the Wronskian of
  the two kinds (1.2), the Christoffel–Darboux form of `Dₙ` (1.3), the existence of a solution and
  the moment bound (1.4) are the Casoratian, the Christoffel–Darboux identity, Favard's theorem
  and the monic extremal property in orthonormal normalization, and are stated here in prose only.
  The Green sum (1.2) and the orthonormality characterization of the solutions (1.4) are owned
  here.
- [HankelFormsAndRealMomentProblems][HANKEL] owns the existence theorems of Hamburger, Stieltjes
  and Hausdorff with Hankel positivity and the truncated problem, and names the indeterminate
  problem, Nevanlinna's parametrization and Carleman's and Krein's criteria as outside its scope.
- [UnboundedOperators][UO] owns deficiency indices, extensions of symmetric operators and the
  spectral integral; [SelfAdjointSpectralTheory][SAST] owns the spectral measure of an unbounded
  self-adjoint operator. The extension theory (UO §4.3) is consumed; the deficiency subspaces, the
  spectral measure and the spectral integral are consumed from their Tau Ceti implementations.
- Formalized in Tau Ceti and consumed, not restated: the predicate `IsMomentDeterminate`, moment
  determinacy under an exponential moment, for compact support and for Gaussian laws, the
  lognormal counterexample, Carleman's inequality, Stieltjes inversion and the asymptotic
  expansion of resolvent transforms, the Nevanlinna representation of Pick functions, the spectral
  measure of a self-adjoint partial linear map, deficiency subspaces and von Neumann's
  self-adjointness criteria (see *Exact supplier contracts*).
- Finite Jacobi matrices and their inverse spectral problems belong to the roadmap
  FiniteJacobiMatricesAndInverseSpectralProblems, and Lanczos' method as Gauss quadrature to
  [KrylovMethodsAndOrthogonalPolynomials][KRY]; nothing passes between them and this roadmap.
- Nevanlinna–Pick interpolation in the disc (Schur's algorithm) belongs to the roadmap
  NevanlinnaPickInterpolation, which excludes moment problems on the line.

## Exact supplier contracts

### From Mathlib

- `lp`, `Memℓp`, `lp.single`, `lp.coeFn_add`, `lp.coeFn_smul`
  (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`): the space `ℓ²(ℕ, ℂ)` with its inner product
  (`Mathlib/Analysis/InnerProductSpace/l2Space.lean`). Used throughout Layers 2–4.
- `LinearPMap`, `LinearPMap.domRestrict` (`Mathlib/LinearAlgebra/LinearPMap.lean`),
  `LinearPMap.closure` (`Mathlib/Topology/Algebra/Module/LinearPMap.lean`), `LinearPMap.adjoint`,
  `LinearPMap.IsFormalAdjoint`
  (`Mathlib/Analysis/InnerProductSpace/LinearPMap.lean`). Used in Layers 2–4.
- `MeasureTheory.resolventTransform` (`Mathlib/MeasureTheory/Measure/ResolventTransform.lean`):
  `∫ (x − z)⁻¹ dμ`. Used in Layers 3–4.
- `UpperHalfPlane.upperHalfPlaneSet`: the open upper half-plane as a subset of `ℂ`. Used in
  §§4.6–4.7.
- `MeasureTheory.eLpNorm`, `MeasureTheory.MemLp`, `MeasureTheory.Measure.withDensity`: density
  statements.
  Used in §§3.3, 4.3.
- `Real.one_add_inv_pow_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`):
  `(1 + 1/n)ⁿ ≤ e`. Used in §3.5.
- `Orthonormal.tsum_inner_products_le` (`Mathlib/Analysis/InnerProductSpace/Orthonormal.lean`):
  Bessel's inequality. Used in §4.3.

### From Tau Ceti

All at the pinned revision. The declarations that statements use are imported and `#check`ed in
`Suggested.lean`; the others are cited by module path.

- `MeasureTheory.Measure.IsMomentDeterminate` (`TauCeti/Probability/Moments/Determinacy.lean`):
  moment determinacy of a measure among all measures with finite moments, used in §§3.3, 3.5,
  4.5; with `MeasureTheory.Measure.IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`
  (same module), compactly supported finite measures are determinate, used in §§3.3, 3.5.
- `TauCeti.Probability.isMomentDeterminate_gaussianReal`
  (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`) and
  `TauCeti.Probability.not_isMomentDeterminate_logNormalMeasure`
  (`TauCeti/Probability/Distributions/LogNormal/MomentIndeterminacy.lean`): Gaussian laws are
  determinate, the standard lognormal law is not. Used in the Checks of Layer 3.
- `Polynomial.monicThreeTerm`, `Polynomial.corecursive`,
  `Polynomial.monicThreeTerm_mul_corecursive_sub_mul_corecursive` and
  `TauCeti.christoffelDarboux_of_recurrence`
  (`TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.lean`):
  the recurrence polynomials of SpecialFunctionsOrthogonalPolynomialsGeneral §§1.1–1.2, their
  Casoratian and the Christoffel–Darboux identity of a recurrence. Used in §§1.1–1.3.
- `TauCeti.carleman_sum_range_le_sum_one_add_inv_pow`
  (`TauCeti/Analysis/Inequalities/Carleman.lean`):
  Pólya's form of Carleman's inequality for finite sections. Used in §3.5.
- `LinearPMap.deficiencySubspace`, `LinearPMap.mem_deficiencySubspace_iff_adjoint`
  (`TauCeti/Analysis/InnerProductSpace/LinearPMap/SelfAdjoint.lean`) and
  `isSelfAdjoint_iff_deficiencySubspace_eq_bot_and_deficiencySubspace_eq_bot`, in the namespace
  `LinearPMap.IsFormalAdjoint`
  (`TauCeti/Analysis/InnerProductSpace/LinearPMap/SymmetricSpectrum.lean`):
  deficiency subspaces and von Neumann's criterion. Used in §§2.3–2.4.
- `LinearPMap.isSelfAdjoint_of_surjective_addSub`
  (`TauCeti/Analysis/InnerProductSpace/LinearPMap/PairShift.lean`): a symmetric operator with
  `A ± i` surjective is self-adjoint. Used in §2.5.
- `LinearPMap.spectralPVM` and `IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform`
  (`TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean`): the spectral measure
  of a self-adjoint partial linear map and the resolvent formula
  `−⟪ξ, R(z)ξ⟫ = resolventTransform μ_ξ z`; `IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`
  (`…/LinearPMap/ProjValMeasure/SpectralIntegral.lean`) and
  `TauCeti.ProjValMeasure.diag_spectralIntegral`
  (`TauCeti/Analysis/InnerProductSpace/ProjValMeasure/SpectralIntegral.lean`): `A` is the spectral
  integral of `x`, and the diagonal measure of a spectral integral. Used in §3.1.
- `MeasureTheory.Lp.maximalMultiplication`
  (`TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean`): multiplication by a
  function on `L²(μ)` as a partial linear map. Used in the prose target of §3.1.
- `MeasureTheory.Measure.ext_of_resolventTransform`
  (`TauCeti/MeasureTheory/Measure/ResolventTransform/Inversion.lean`): a finite measure is
  determined by its transform on the upper half-plane. Used in §§3.1–3.2, 4.4. The atoms of a
  measure from its transform, `MeasureTheory.tendsto_mul_im_resolventTransform`
  (`TauCeti/MeasureTheory/Measure/ResolventTransform/Atoms.lean`), are used in §4.5.
- `MeasureTheory.tendsto_mul_I_pow_mul_resolventTransform_add_sum`
  (`TauCeti/MeasureTheory/Measure/ResolventTransform/Expansion.lean`): the asymptotic expansion of
  the transform along `iy`. Used in §4.6.
- `TauCeti.exists_isFiniteMeasure_eq_nevanlinnaKernel_add`
  (`TauCeti/Analysis/Complex/Pick/Nevanlinna.lean`): the Nevanlinna representation of a Pick
  function. Used in §4.6.

### From other roadmaps

- [SpecialFunctionsOrthogonalPolynomialsGeneral][GEN] §2.5 the monic extremal property (§1.4);
  §3.3 the orthonormal recurrence (§1.4); §3.4 the Jacobi matrix of a measure (§§3.3, 3.5); §4.3
  the Christoffel function (§4.5); §7.1 the functional of a recurrence (§1.4); §7.2 Favard's
  theorem (§1.4); §8.1 completeness under an exponential moment (a Check of Layer 3); §9.1 the
  associated polynomials as integrals (§4.3).
- [UnboundedOperators][UO] §4.3 (UO-D02, extensions of symmetric operators; §§3.2, 4.4).

## Beyond this roadmap

- **Krein's criterion**: an absolutely continuous `μ = f dx` with
  `∫ log f(x)/(1 + x²) dx > −∞` is indeterminate and the polynomials are not dense in `L²(μ)`
  (Schmüdgen 2017, Theorem 4.14, pp. 85–86; Stieltjes form, Theorem 4.17, p. 87; Koosis,
  Chapter V, §C.2, pp. 128–129). The proof needs the Hardy space `H¹` of the upper half-plane: an
  `H¹` function with boundary modulus `f`, the outer function of `log f`, and the vanishing of the
  Fourier transform of an `H¹` boundary function on a half-line (Schmüdgen 2017, proof of
  Theorem 4.14, p. 86). The pinned Tau Ceti has outer functions of the half-plane
  (`TauCeti/Analysis/Complex/UpperHalfPlane/Outer/`) and the `H²` boundary theory, not these `H¹`
  facts; their home is a roadmap on Hardy spaces of the half-plane.
- **The converse to Carleman for Jacobi matrices** under log-concavity and bounded `bₙ`
  (Berezanskii; Schmüdgen 2017, Remark 6.20, p. 132), and Carleman's theorem through
  quasi-analytic classes (Denjoy–Carleman; Schmüdgen 2017, Theorem 4.4, p. 81), the route of
  lean-CKMA (see *Prior formalization*).
- **The indeterminate Stieltjes problem**: Friedrichs and Krein extensions, the Stieltjes
  parametrization (Schmüdgen 2017, §§8.4–8.6, by their titles).
- **Order and type of the Nevanlinna functions**, solutions of finite order, Nevanlinna–Pick
  interpolation on the line (Schmüdgen 2017, §§7.6–7.7, by their titles), the density of the
  solutions of finite order (stated without proof, p. 157), and the extreme points of the solution
  set (Theorem 1.21, p. 21).
- **Markov's theorem for unbounded supports** and continued fractions of the transform
  (Schmüdgen 2017, §§6.6–6.7), extending the compact case of SpecialFunctionsOrthogonalPolynomials
  General §9.2.

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0, commit
  f2c08ab; design ideas and provenance):
  `CKMA/Analysis/OrthogonalPolynomial/MomentExistence/Carleman.lean` proves, without `sorry`,
  Carleman's uniqueness theorems for the Hamburger and Stieltjes problems by Bang's
  quasi-analyticity argument and Carleman's inequality, with the conditions in `ℝ≥0∞` as here.
  It is the starting point for 3.5 if the quasi-analytic route is preferred to the operator route
  of the README; its symmetric square-root pushforward is the symmetrization of 3.5.

[GEN]: ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[HANKEL]: ../HankelFormsAndRealMomentProblems/README.md
[UO]: ../OperatorTheory/UnboundedOperators/README.md
[SAST]: ../OperatorTheory/SelfAdjointSpectralTheory/README.md
[SCHR]: ../SchrodingerOperatorsAndSpectralTypes/README.md
[KRY]: ../KrylovMethodsAndOrthogonalPolynomials/README.md
[MULTI]: ../MultivariateMomentProblemsAndPositivstellensatze/README.md
[APT]: ../AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials/README.md
[OPUC]: ../OrthogonalPolynomialsOnTheUnitCircle/README.md
[CHEB]: ../ChebyshevSeriesAndRationalApproximation/README.md

## References

- K. Schmüdgen, *The Moment Problem*, Graduate Texts in Mathematics 277, Springer, Cham, 2017.
  Used: Theorem 1.21, p. 21; Propositions 3.18–3.19, p. 68; Theorem 4.3, p. 80, proof pp. 80–81;
  Theorem 4.4, p. 81; Theorem 4.14, pp. 85–86; Theorem 4.17, p. 87; Example 4.18, p. 88;
  Examples 4.22–4.23, pp. 89–90; Proposition 5.6 and Corollary 5.7, p. 98; §5.3, pp. 102–104,
  (5.24), p. 102, moments p. 103; Theorem 5.14 and Remark 5.15, p. 104; §5.4, p. 104; Lemma 5.16,
  p. 105; Proposition 5.18, p. 106; Proposition 5.21 and (5.39), p. 107; Corollary 5.22, p. 108;
  §5.5 and Lemma 5.23, p. 108; Proposition 5.24, p. 109, proof p. 110; Corollary 5.25, (5.52),
  p. 110; Corollary 5.26, p. 111; Corollary 5.27, p. 112; Theorem 6.1, pp. 121–122;
  Proposition 6.2, p. 122; Corollary 6.3 and Definition 6.4, p. 123; Proposition 6.5,
  pp. 123–124; Proposition 6.6 and Corollary 6.7, p. 124; Lemmas 6.8–6.9, pp. 125–126;
  Theorem 6.10, pp. 126–127, (6.8), p. 127; Corollary 6.11, p. 127; Theorem 6.13, p. 128;
  Lemma 6.15, p. 129; Theorem 6.16, pp. 130–131; Corollary 6.19, pp. 131–132; Remark 6.20,
  p. 132; second proof of Theorem 4.3, (6.11)–(6.13), pp. 132–133; Proposition 6.21, p. 133;
  Lemma 6.22 and Theorem 6.23, pp. 134–135; Lemma 6.24, pp. 135–136; Lemma 7.1, p. 145;
  Lemma 7.2, p. 146; §7.1 and (7.2), p. 147; Proposition 7.4, pp. 147–148; Proposition 7.5,
  p. 148; Theorem 7.6, p. 149; Theorem 7.7, pp. 149–150; Proposition 7.10, pp. 151–152;
  Lemma 7.11, p. 153; Proposition 7.12, pp. 153–155; Theorem 7.13, p. 156; Remark 7.14, p. 157;
  Theorem 7.15 and Lemma 7.16, p. 158, proof pp. 158–159; Corollary 7.17, p. 159;
  Corollary 7.18, p. 160; Theorem A.14, p. 503.
- K. Schmüdgen, *Unbounded Self-adjoint Operators on Hilbert Space*, Graduate Texts in
  Mathematics 265, Springer, Dordrecht, 2012. Used: Chapter 16, (16.7)–(16.8), p. 368;
  Proposition 16.7, p. 370; Corollary 16.9, p. 371; Theorem 16.11, p. 372; Corollary 16.27 and
  Theorem 16.28, p. 382; Theorem 16.34, p. 388.
- M. E. H. Ismail, *Classical and Quantum Orthogonal Polynomials in One Variable*, Encyclopedia of
  Mathematics and its Applications 98, Cambridge University Press, Cambridge, 2005. Used:
  Theorem 11.2.1, p. 295; (21.1.1)–(21.1.9), pp. 530–531; Theorems 21.1.1–21.1.2, p. 531.
- P. Koosis, *The Logarithmic Integral I*, Cambridge Studies in Advanced Mathematics 12,
  Cambridge University Press, Cambridge, 1988. Used: Chapter V, §C.1, pp. 126–127; §C.2,
  pp. 128–129.
