# Roadmap: the Hartman–Grobman theorem

**Summary.** Near an equilibrium whose linearization has no eigenvalue on the imaginary axis, the
orbits of a vector field are a continuous deformation of the orbits of the linearized flow. This
roadmap proves that theorem, its version for maps, and the topological classification of
hyperbolic linear flows, on a finite-dimensional real normed space `E`. A linear vector field `A`
is *hyperbolic* when no complex root of its characteristic polynomial lies on the imaginary axis;
an invertible linear map is *hyperbolic as a map* when no root lies on the unit circle.

The headline theorems are these.

- **Hartman–Grobman theorem.** Let `f : E → E` vanish at `0` and be strictly differentiable at
  `0` (for instance continuously differentiable near `0`) with hyperbolic derivative `A`. Then
  there are `r > 0` and a homeomorphism `φ` of `E` fixing `0` such that `t ↦ φ (exp (t A) x)`
  solves `x′ = f(x)` at every time at which it lies in the ball of radius `r`, and every solution
  of `x′ = f(x)` that stays in that ball on a time interval from `0` is the image under `φ` of an
  orbit of `exp (t A)`.
- **The global theorem behind it.** For hyperbolic `A` there is `ε > 0` such that for every
  bounded `ε`-Lipschitz `g`, exactly one homeomorphism `φ` with `φ − id` bounded carries the flow
  `exp (t A)` to the flow of `A + g`.
- **Hartman–Grobman theorem for maps.** If `f(0) = 0` and `f` is strictly differentiable at `0`
  with invertible derivative `A` hyperbolic as a map, then `φ(A x) = f(φ(x))` for a homeomorphism
  `φ` fixing `0`, whenever `φ(x)` lies in a fixed ball about `0`.
- **Classification.** Two hyperbolic linear flows on spaces of equal dimension whose stable
  subspaces have equal dimension are topologically conjugate; hence two vector fields that vanish
  at `0` and are strictly differentiable there with hyperbolic derivatives, these dimensions being
  equal, are locally topologically conjugate near `0`.

The roadmap builds on Tau Ceti's flow of a globally Lipschitz vector field, its linear flows
`exp (t A)`, its stable and unstable sets of a flow and their transport under conjugacies, and
its radial retraction onto a ball; Mathlib supplies semiconjugacies of flows, strict
differentiability and the contraction principle. LinearSystemsAndControl (Hurwitz matrices) and
IterativeMethodsForLinearSystems (powers of a matrix) supply the decay of the linear flow and of
the powers on the two spectral pieces. LyapunovStabilityOfODEs, whose indirect method decides
stability from the linearization, lists the Hartman–Grobman theorem among the topics it does not
treat.

Layer 1 is linear: the exponential dichotomy of a hyperbolic linear flow and of a hyperbolic
linear map, and the classification of hyperbolic linear flows. Layer 2 proves the conjugacy lemma
for a hyperbolic linear map perturbed by a small Lipschitz map, and from it the Hartman–Grobman
theorem for maps. Layer 3 passes from the time-one map to the flow, then cuts the vector field off
to prove the local theorem and the local classification.

## Conventions

- **Spaces.** `E` and `F` are finite-dimensional real normed spaces, with arbitrary norms; they are
  complete, so Tau Ceti's flows apply. `A : E →L[ℝ] E` is a continuous linear endomorphism. A
  statement with "there is `ε > 0`" fixes `ε` for the given norm; whether such an `ε` exists does
  not depend on the norm, since all norms on `E` are equivalent.
- **Hyperbolicity.** `IsHyperbolic A`: for every real `y`, the characteristic polynomial
  `LinearMap.charpoly A` does not vanish at `y i`, that is, no complex eigenvalue of `A` has real
  part `0`. `IsHyperbolicMap A`: it does not vanish at any `z` with `|z| = 1`. On `E = 0` the
  characteristic polynomial is `1` and both hold. For `E = n → ℝ` and `A` given by a matrix `M`,
  `LinearMap.charpoly_toMatrix` and `Matrix.mem_spectrum_iff_isRoot_charpoly` identify the roots
  with `spectrum ℂ (M.map (algebraMap ℝ ℂ))`, the convention of LyapunovStabilityOfODEs and
  LinearSystemsAndControl.
- **Linear flows.** `A.flow` is Tau Ceti's `ContinuousLinearMap.flow`, with
  `A.flow t x = exp (t • A) x` (`ContinuousLinearMap.flow_apply`). `stableSubspace A` is the
  submodule whose points are Tau Ceti's stable set of `0` for this flow (`Flow.stableSet`: the
  orbit tends to `0` as `t → ∞`), and `unstableSubspace A` the one for the unstable set
  (`t → −∞`). Both are submodules because the time-`t` maps are linear.
- **Nonlinear flows.** For a globally Lipschitz `v`, `TauCeti.flowOfLipschitz v hv` is the flow of
  `x′ = v(x)` on all of `ℝ`. For `g` that is `ε`-Lipschitz, the field `x ↦ A x + g x` is
  `(‖A‖ + ε)`-Lipschitz (`ContinuousLinearMap.lipschitzWith`, `LipschitzWith.add`), and its flow
  is written `Φ`.
- **Conjugacy.** A topological conjugacy from a flow `φ₁` on `E` to a flow `φ₂` on `F` is a
  homeomorphism `h : E ≃ₜ F` with Mathlib's `Flow.IsSemiconjugacy h φ₁ φ₂`: `h` is continuous and
  surjective and `h (φ₁ t x) = φ₂ t (h x)` for all `t` and `x`. A map `φ : E → E` has *bounded
  displacement* when `‖φ x − x‖ ≤ C` for some `C` and all `x`.
- **Local statements.** Strict differentiability is Mathlib's `HasStrictFDerivAt f A 0`; it holds
  when `f` is `C¹` near `0` (`ContDiffAt.hasStrictFDerivAt`). Solutions on a time interval are
  Mathlib's `IsIntegralCurveOn γ (fun _ ↦ f) (Set.uIcc 0 T)`, with derivatives taken within the
  interval between `0` and `T` (of either sign). For `T = 0` this interval is `{0}`, every curve
  satisfies the condition there, and the conclusions about `γ(0)` hold trivially.
- **Teschl** is Teschl's textbook (References), cited by the numbering and page numbers of the
  author's preliminary version.

## Layer 1: hyperbolic linear flows and maps

### 1.1 The exponential dichotomy of a hyperbolic linear flow

Define `IsHyperbolic`, `stableSubspace` and `unstableSubspace` as in the Conventions. Prove
`exists_exponential_dichotomy`: if `A` is hyperbolic, then `stableSubspace A` and
`unstableSubspace A` are complementary, and there are `K` and `α > 0` such that for all `t ≥ 0`,
`‖exp (t A) x‖ ≤ K e^(−α t) ‖x‖` for `x` in the stable subspace and
`‖exp (−t A) x‖ ≤ K e^(−α t) ‖x‖` for `x` in the unstable subspace (Teschl, Theorem 9.2, p. 254,
with the bound of Corollary 3.6, p. 71, and the description of the convergent orbits of
Theorem 3.4, p. 71).

Route (proved here; Teschl reduces to the Jordan form, the route below avoids it).
- *Splitting.* Factor the monic characteristic polynomial `χ` of `A` into monic irreducible real
  factors. Each has degree at most `2` (`Irreducible.natDegree_le_two`), so its complex roots are
  one real number or a conjugate pair, with one common real part, which is not `0` by
  hyperbolicity. Let `p₋` be the product of the factors (with multiplicity) whose roots have
  negative real part and `p₊` the product of the others. They have no common complex root, so
  they are coprime in `ℝ[X]` (a nonconstant common divisor would have a complex root). By
  Cayley–Hamilton (`LinearMap.aeval_self_charpoly`) and
  `Polynomial.sup_ker_aeval_eq_ker_aeval_mul_of_coprime`,
  `Polynomial.disjoint_ker_aeval_of_isCoprime`, `E` is the direct sum of `Eₛ = ker p₋(A)` and
  `Eᵤ = ker p₊(A)`. Both are invariant under `A` and under every `exp (t A)`, which commute with
  `p₋(A)` and `p₊(A)`.
- *Decay on `Eₛ`.* Let `M` be the matrix of the restriction of `A` to `Eₛ` in a basis. If `μ` is
  a complex eigenvalue of `M` with complex eigenvector `v`, then
  `0 = p₋(M) v = p₋(μ) v` (`Module.End.aeval_apply_of_hasEigenvector`), so `p₋(μ) = 0` and
  `Re μ < 0`; that is, `M` is Hurwitz in the sense of LinearSystemsAndControl 5.1, and that
  roadmap's `isHurwitz_iff_tendsto_exp` gives `exp (t M) → 0`. On `Eₛ`, `Aⁿ x` is the `n`-th power
  of the restriction applied to `x`, so by the power series `exp (t A) x` is the exponential of `t`
  times the restriction applied to `x`, whose matrix is `exp (t M)`
  (`LinearMap.toMatrix` is a continuous algebra isomorphism). So there is `T > 0` with
  `‖exp (T A) x‖ ≤ ‖x‖/2` on `Eₛ`; with `C` the maximum over `s ∈ [0, T]` of the norm of
  `exp (s A)` on `Eₛ`, writing `t = kT + s` gives `‖exp (t A) x‖ ≤ 2C e^(−(log 2/T) t) ‖x‖` for
  `t ≥ 0`. The same argument for `−A` on `Eᵤ`, where `p₊` has roots of positive real part, gives
  the backward bound.
- *Identification.* The bounds give `Eₛ ⊆ stableSubspace A` and `Eᵤ ⊆ unstableSubspace A`. If
  `x = xₛ + xᵤ` lies in the stable subspace, `exp (t A) xᵤ = exp (t A) x − exp (t A) xₛ → 0`,
  while the backward bound applied to `exp (t A) xᵤ ∈ Eᵤ` gives
  `‖xᵤ‖ ≤ K e^(−α t) ‖exp (t A) xᵤ‖`, so `‖exp (t A) xᵤ‖ ≥ K⁻¹ e^(α t) ‖xᵤ‖`; hence `xᵤ = 0`.
  So `stableSubspace A = Eₛ`, symmetrically `unstableSubspace A = Eᵤ`, and the two are
  complementary.

**Checks.**
- For `A = [[−1, 1], [0, 1]]` on `ℝ²` the characteristic polynomial is `(λ + 1)(λ − 1)`, so `A` is
  hyperbolic; `exp (t A) = [[e^(−t), sinh t], [0, e^t]]`, the stable subspace is spanned by
  `(1, 0)` (eigenvalue `−1`) and the unstable one by `(1, 2)` (eigenvalue `1`).
- The rotation generator `[[0, 1], [−1, 0]]` has the roots `±i` and is not hyperbolic; its stable
  and unstable subspaces are both `0`, which are not complementary in `ℝ²`. A definition through
  real eigenvalues only would call it hyperbolic, since it has none.

*Needs:* Mathlib `LinearMap.charpoly`, `LinearMap.aeval_self_charpoly`,
`Irreducible.natDegree_le_two`, `Polynomial.sup_ker_aeval_eq_ker_aeval_mul_of_coprime`,
`Polynomial.disjoint_ker_aeval_of_isCoprime`, `Module.End.aeval_apply_of_hasEigenvector`;
Tau Ceti `ContinuousLinearMap.flow`, `ContinuousLinearMap.flow_apply`, `Flow.stableSet`,
`Flow.unstableSet`; LinearSystemsAndControl 5.1.

### 1.2 The dichotomy of a hyperbolic linear map

Define `IsHyperbolicMap` as in the Conventions. Prove `exists_discrete_dichotomy`: if
`A : E ≃L[ℝ] E` is hyperbolic as a map, there are complementary subspaces `Eₛ` and `Eᵤ`, each
mapped into itself by `A`, and `K`, `0 ≤ λ < 1`, such that for every `n ∈ ℕ`,
`‖Aⁿ x‖ ≤ K λⁿ ‖x‖` on `Eₛ` and `‖A⁻ⁿ x‖ ≤ K λⁿ ‖x‖` on `Eᵤ` (Teschl, §9.3, p. 262, the opening
paragraph, and §10.2, p. 284, the definition of a hyperbolic periodic point).

Route (proved here; Teschl cites his Problem 3.48 for an adapted norm, which the route replaces by
the powers of the restrictions).
- *Splitting.* As in 1.1, with `p₋` the product of the irreducible factors whose roots have
  modulus less than `1` and `p₊` the product of those whose roots have modulus greater than `1`
  (each irreducible real factor has roots of one modulus: one real root, or a conjugate pair); set
  `Eₛ = ker p₋(A)` and `Eᵤ = ker p₊(A)`.
- *Powers on `Eₛ`.* The matrix `M` of `A` on `Eₛ` has every complex eigenvalue a root of `p₋`, as
  in 1.1, so its spectrum over `ℂ`, a finite set (empty when `Eₛ = 0`), lies in the open unit disc
  and its spectral radius is less than `1`. IterativeMethodsForLinearSystems 1.2
  (`tendsto_pow_atTop_nhds_zero_iff_spectralRadius_map_lt_one`) gives `Mᵏ → 0`, hence `N ≥ 1` with
  `‖Aᴺ x‖ ≤ ‖x‖/2` on `Eₛ`, and `‖Aⁿ x‖ ≤ 2 C 2^(−n/N) ‖x‖` with `C` the maximum norm of `Aʲ` on
  `Eₛ` for `j < N`; so `λ = 2^(−1/N)`.
- *Inverse powers on `Eᵤ`.* `A` maps `Eᵤ` injectively into itself, hence onto it (finite
  dimension, `LinearMap.injective_iff_surjective`), so `A⁻¹` maps `Eᵤ` into itself. If
  `A⁻¹ v = ν v` for a complex `v ≠ 0`, then `A v = ν⁻¹ v`, and `ν⁻¹` is a root of `p₊`, so
  `|ν| < 1`; the previous step applied to `A⁻¹` on `Eᵤ` gives the bound. Take the larger `K`
  and `λ`.

**Checks.**
- `diag(2, 1/2)` is hyperbolic as a map, with `Eₛ` the second axis, `Eᵤ` the first, `K = 1` and
  `λ = 1/2`; `diag(2, 1)` is not, the root `1` lying on the unit circle.
- For `A = [[−1, 1], [0, 1]]` of 1.1, `exp A = [[e^(−1), sinh 1], [0, e]]` is hyperbolic as a map
  (roots `e^(−1)` and `e`), while `A` itself is not hyperbolic as a map (roots `−1` and `1`): the two
  notions differ.

*Needs:* the Mathlib declarations of 1.1, `LinearMap.injective_iff_surjective`;
IterativeMethodsForLinearSystems 1.2.

### 1.3 Topological classification of hyperbolic linear flows

Prove `exists_homeomorph_isSemiconjugacy_flow`: let `A` on `E` and `B` on `F` be hyperbolic, with
`dim E = dim F` and `dim stableSubspace A = dim stableSubspace B`. Then there is a homeomorphism
`φ : E ≃ₜ F` with `φ 0 = 0` that conjugates the flow `exp (t A)` to the flow `exp (t B)`
(Teschl, Theorem 9.10, pp. 266–267). The two spaces are different types, as in Teschl's
statement for two matrices.

Route (after Teschl; his adapted norm, which rests on his Problem 3.48, and his smooth crossing
time, which rests on his Lemma 6.9, are replaced by the integral below and a continuity argument).
- *The contracting case.* Suppose first that `E ≠ 0` and `‖exp (t A) x‖ ≤ K e^(−α t) ‖x‖` for some
  `K` and `α > 0`, all `t ≥ 0` and all `x` (by 1.1 this holds when `stableSubspace A = E`); then
  `K ≥ 1`. Put
  `N_A(x) = ∫₀^∞ ‖exp (s A) x‖ ds`. Then `N_A(c x) = |c| N_A(x)`, and `N_A` is `(K/α)`-Lipschitz,
  hence continuous. For `x ≠ 0` the function `n(t) = N_A(exp (t A) x) = ∫ₜ^∞ ‖exp (s A) x‖ ds` is
  continuous and strictly decreasing (its integrand is positive, `exp (s A)` being invertible),
  tends to `0` as `t → ∞` (it is at most `(K/α) K e^(−α t) ‖x‖`), and tends to `∞` as `t → −∞`:
  for `s ≤ 0`, `‖x‖ = ‖exp (−s A) exp (s A) x‖ ≤ K ‖exp (s A) x‖`, so `n(t) ≥ |t| ‖x‖ / K` for
  `t ≤ 0`. By `intermediate_value_Icc` there is exactly one `τ_A(x)` with
  `N_A(exp (τ_A(x) A) x) = 1`, and `τ_A(exp (s A) x) = τ_A(x) − s`. The function `τ_A` is
  continuous on `E ∖ {0}`: given `x₀ ≠ 0` and `δ > 0`, the strict inequalities
  `N_A(exp ((τ₀ − δ) A) x₀) > 1 > N_A(exp ((τ₀ + δ) A) x₀)`, `τ₀ = τ_A(x₀)`, persist for `x` near
  `x₀`, and then `τ_A(x) ∈ (τ₀ − δ, τ₀ + δ)`. Moreover `τ_A(x) → −∞` as `x → 0`: for each `t`,
  `N_A(exp (t A) x) ≤ (K/α) ‖exp (t A)‖ ‖x‖ < 1` once `x` is small, and then `τ_A(x) < t`.
  The same holds for `B` on `F`, assumed to satisfy a bound of the same kind; moreover
  `N_B(z) ≥ e^(−‖B‖) ‖z‖`, because `‖z‖ ≤ e^(s‖B‖) ‖exp (s B) z‖`, so the set
  `S_B = {N_B = 1}` is bounded. Let `L : E → F` be a linear isomorphism
  (`LinearEquiv.ofFinrankEq`). The map `k(y) = L y / N_B(L y)` sends `S_A = {N_A = 1}` onto `S_B`
  with inverse `z ↦ L⁻¹ z / N_A(L⁻¹ z)`. Put `h(0) = 0` and, for `x ≠ 0`,
  `h(x) = exp (−τ_A(x) B) k(exp (τ_A(x) A) x)`, and define `h′` symmetrically from `B` to `A`.
  Since `exp (τ_A(x) B) h(x) ∈ S_B`, `τ_B(h(x)) = τ_A(x)`, and then `h′(h(x)) = x`; symmetrically
  `h(h′(z)) = z`. Both are continuous away from `0` by continuity of `τ`, `N`, `k` and the
  exponentials, and at `0` because
  `‖h(x)‖ ≤ ‖exp (−τ_A(x) B)‖ e^(‖B‖) ≤ K_B e^(α_B τ_A(x)) e^(‖B‖) → 0`. Finally
  `h(exp (t A) x) = exp ((t − τ_A(x)) B) k(exp (τ_A(x) A) x) = exp (t B) h(x)`.
- *The expanding case.* If `unstableSubspace A = E` and `unstableSubspace B = F`, the previous
  case applied to `−A` and `−B` (whose flows are the reversed flows, `ContinuousLinearMap.flow_neg`)
  gives `h` with `h(exp (−t A) x) = exp (−t B) h(x)` for all real `t`, which is the conjugacy.
- *General case.* By 1.1 and the dimension hypotheses, `E = Eₛ ⊕ Eᵤ` and `F = Fₛ ⊕ Fᵤ` with
  `dim Eₛ = dim Fₛ` and `dim Eᵤ = dim Fᵤ`, all four invariant under the flows. The restriction of
  `A` to `Eₛ` satisfies the bound of the contracting case and the restriction to `Eᵤ` the
  backward one (estimates of 1.1), and likewise for `B`; the two cases give `hₛ : Eₛ → Fₛ` and
  `hᵤ : Eᵤ → Fᵤ` (the identity of `0` when a summand is `0`). With
  `P` the projection of `E` onto `Eₛ` along `Eᵤ` (continuous, by `Submodule.prodEquivOfIsCompl`
  in finite dimension), `φ(x) = hₛ(P x) + hᵤ(x − P x)` is a homeomorphism with `φ 0 = 0`, and it
  conjugates the flows because `P` commutes with `exp (t A)`.

**Checks.**
- `A = −1` and `B = 1` on `ℝ` are hyperbolic with stable subspaces of dimensions `1` and `0`;
  their flows are not topologically conjugate, since a conjugacy carries the stable set `ℝ` of
  `0` onto the stable set `{0}` of `0` (Tau Ceti `Homeomorph.image_stableSet_eq`, with the fixed
  point `0` going to the fixed point `0`). The dimension hypothesis cannot be dropped.
- `A = −1` on `ℝ` and `B = diag(−1, 1)` on `ℝ²` are hyperbolic with stable subspaces of dimension
  `1` each, but no homeomorphism `ℝ ≃ₜ ℝ²` exists at all (removing a point disconnects `ℝ` but not
  `ℝ²`): the hypothesis `dim E = dim F` cannot be dropped.

*Needs:* 1.1; Mathlib `intermediate_value_Icc`, `LinearEquiv.ofFinrankEq`,
`Submodule.prodEquivOfIsCompl`, `Flow.IsSemiconjugacy`; Tau Ceti `ContinuousLinearMap.flow_neg`.

### Examples

The planar field of 1.1 with eigenvalues `±1`, the rotation generator, the diagonal maps of 1.2
and the scalar flows of 1.3.

### Dependencies

Mathlib characteristic polynomials, kernels of polynomials in an endomorphism, irreducible real
polynomials, semiconjugacies of flows; Tau Ceti linear flows and stable and unstable sets;
LinearSystemsAndControl 5.1; IterativeMethodsForLinearSystems 1.2.

## Layer 2: the conjugacy lemma and the theorem for maps

### 2.1 The conjugacy lemma

Prove `exists_conjugacy_of_lipschitz`: let `A : E ≃L[ℝ] E`, let `Eₛ` and `Eᵤ` be complementary
subspaces each mapped into itself by `A`, and let `K`, `0 ≤ λ < 1` be such that
`‖Aⁿ x‖ ≤ K λⁿ ‖x‖` on `Eₛ` and `‖A⁻ⁿ x‖ ≤ K λⁿ ‖x‖` on `Eᵤ` for every `n ∈ ℕ` (the conclusion of
1.2). Then there is `ε > 0` such that for every bounded `ε`-Lipschitz `g : E → E` there is a
homeomorphism `φ` of `E` with bounded displacement and `φ(A x) = A φ(x) + g(φ(x))` for all `x`;
`φ(0) = 0` when `g(0) = 0`; and `φ` is the only continuous map with bounded displacement that
satisfies this equation (Teschl, Lemma 9.7, pp. 262–264, and Corollary 9.8, p. 264).

Route (Teschl's, with his adapted norm built from the hypotheses).
- *Adapted norm.* If `Eₛ ≠ 0`, the case `n = 0` gives `K ≥ 1`; likewise for `Eᵤ`. Fix
  `λ < μ < 1`. For `x ∈ Eₛ` put `|x|ₛ = sup over n ≥ 0 of μ^(−n) ‖Aⁿ x‖`; then
  `‖x‖ ≤ |x|ₛ ≤ K ‖x‖` and `|A x|ₛ ≤ μ |x|ₛ` (shift the supremum). For `x ∈ Eᵤ` put
  `|x|ᵤ = sup over n ≥ 0 of μ^(−n) ‖A⁻ⁿ x‖`, where `A⁻¹` maps `Eᵤ` into itself because `A` maps
  the finite-dimensional `Eᵤ` injectively into itself; then `|A⁻¹ x|ᵤ ≤ μ |x|ᵤ`. With `P` the
  projection onto `Eₛ` along `Eᵤ`, `|x|_* = max(|P x|ₛ, |x − P x|ᵤ)` is a norm with
  `c ‖x‖ ≤ |x|_* ≤ c′ ‖x‖` for constants `0 < c ≤ c′`; an `ε`-Lipschitz map for `‖·‖` is
  `(c′/c) ε`-Lipschitz for `|·|_*`. Choose `ε > 0` with `(c′/c) ε < 1 − μ` and `ε ‖A⁻¹‖ < 1`.
- *The linear operator.* On the Banach space `C_b` of bounded continuous maps `E → E` with the
  supremum of `|·|_*` (Mathlib `BoundedContinuousFunction`), let `U h = h ∘ A`, an isometric
  isomorphism, and `(𝒜 h)(x) = A h(x)`. Both preserve the maps with values in `Eₛ` and those with
  values in `Eᵤ`. On the first, `U − 𝒜 = U (I − U⁻¹ 𝒜)` with `‖U⁻¹ 𝒜‖ ≤ μ`; on the second,
  `U − 𝒜 = −𝒜 (I − 𝒜⁻¹ U)` with `‖𝒜⁻¹ U‖ ≤ μ`. Neumann series make `L = U − 𝒜` invertible with
  `‖L⁻¹‖ ≤ 1/(1 − μ)` (the norm `|·|_*` being the maximum of the two components).
- *Existence and uniqueness.* With `φ = id + h`, the equation is `h(A x) − A h(x) = g(x + h(x))`,
  that is `L h = g ∘ (id + h)`. The map `h ↦ L⁻¹ (g ∘ (id + h))` sends `C_b` to itself (`g` is
  bounded and continuous) and is a contraction with constant `(c′/c) ε / (1 − μ) < 1`, so it has a
  unique fixed point (`ContractingWith.fixedPoint`, `ContractingWith.fixedPoint_unique`). A
  continuous `ψ` with bounded displacement satisfying the equation has `ψ − id ∈ C_b` solving the
  same fixed-point equation, so `ψ = φ`.
- *Homeomorphism.* Since `ε ‖A⁻¹‖ < 1`, `f = A + g` is a bijection with continuous inverse
  (`f x = y` means `x = A⁻¹ (y − g x)`, a contraction in `x`). Then `U_f k = k ∘ f` is an isometric
  isomorphism of `C_b`, and `L_f = U_f − 𝒜` is invertible with the same bound. Put
  `ϑ = id + k` with `k = −L_f⁻¹ g`, so that `A ∘ ϑ = ϑ ∘ f`. Then `ϑ ∘ φ` commutes with `A` and
  has bounded displacement, so it is `id` by uniqueness for `g = 0`. Next `χ = φ ∘ ϑ` satisfies
  `χ ∘ f = f ∘ χ`; writing `χ = id + p`, this says `L_f p = g ∘ (id + p) − g`, and
  `p ↦ L_f⁻¹ (g ∘ (id + p) − g)` is a contraction of `C_b` with the fixed point `0`, so `p = 0`.
  Hence `φ` is a homeomorphism with inverse `ϑ`. (The preliminary version derives `φ ∘ ϑ = id` from
  a commutation with `A⁻¹` that the preceding identities do not give; the author's errata replace
  it by `f ∘ φ ∘ ϑ = φ ∘ ϑ ∘ f` and the fixed-point argument for `p` written out here. They also
  replace the space of continuous maps of the proof by that of bounded continuous maps, as here.)
- *The fixed point.* If `g(0) = 0` then `f(0) = 0`, and `ϑ(f(0)) = A ϑ(0)` makes `ϑ(0)` a fixed
  point of `A`. Its components satisfy `A xₛ = xₛ` and `A xᵤ = xᵤ`, so
  `‖xₛ‖ ≤ K λⁿ ‖xₛ‖` and `‖xᵤ‖ ≤ K λⁿ ‖xᵤ‖` for all `n`, which force `xₛ = xᵤ = 0`; hence
  `φ(0) = φ(ϑ(0)) = 0`.

**Checks.**
- Bounded displacement is needed for uniqueness: for `A = 2` on `ℝ` (`Eᵤ = ℝ`, `K = 1`,
  `λ = 1/2`) and `g = 0`, every `ψ(x) = c x` is a homeomorphism for `c ≠ 0` with
  `ψ(2x) = 2 ψ(x)`, but only `c = 1` has bounded displacement.
- A small Lipschitz constant is needed: for `A = 2` on `ℝ` and the bounded `3/2`-Lipschitz
  `g(x) = −(3/2) max(−1, min(1, x))`, the map `f = A + g` has the three fixed points `−3/2`, `0`
  and `3/2`, while `A` has only `0`; a bijection `φ` with `φ ∘ A = f ∘ φ` maps the fixed points of
  `A` bijectively onto those of `f`, so no such `φ` exists.

*Needs:* Mathlib `BoundedContinuousFunction`, `ContractingWith.fixedPoint`,
`ContractingWith.fixedPoint_unique`, `Units.oneSub` (the Neumann series in a complete normed ring),
`LinearMap.injective_iff_surjective`.

### 2.2 The Hartman–Grobman theorem for maps

Prove `hartman_grobman_map`: let `f : E → E` with `f(0) = 0` be strictly differentiable at `0`
with derivative `A : E ≃L[ℝ] E` hyperbolic as a map. Then there are `r > 0` and a homeomorphism
`φ` of `E` with `φ(0) = 0` and bounded displacement such that `φ(A x) = f(φ(x))` for every `x`
with `‖φ(x)‖ < r` (Teschl, Theorem 10.4, pp. 286–287).

Route (Teschl's, with his smooth cut-off replaced by the radial retraction).
- 1.2 gives the dichotomy of `A`, and 2.1 an `ε > 0`.
- The map `g = f − A` vanishes at `0` and has strict derivative `0` there
  (`HasStrictFDerivAt.sub`), so by `HasStrictFDerivAt.exists_lipschitzOnWith_of_nnnorm_lt` it is
  `ε/2`-Lipschitz on a neighbourhood of `0`, hence on a closed ball of some radius `δ > 0`.
- `g̃ = g ∘ TauCeti.radialRetraction δ` is `ε`-Lipschitz on `E`
  (`LipschitzOnWith.comp_radialRetraction`), bounded by `ε δ / 2` (the retraction takes values in
  the closed ball, `TauCeti.norm_radialRetraction`, and `g(0) = 0`), vanishes at `0`, and agrees
  with `g` on the closed ball of radius `δ` (`TauCeti.radialRetraction_of_norm_le`).
- 2.1 applied to `g̃` gives `φ` with bounded displacement, `φ(0) = 0` and
  `φ(A x) = A φ(x) + g̃(φ(x))`. Take `r = δ`: when `‖φ(x)‖ < δ`, `g̃(φ(x)) = g(φ(x))`, and the
  right side is `f(φ(x))`.

**Checks.**
- Hyperbolicity is needed: `f(x) = x − x³` on `ℝ` vanishes at `0` and has derivative `A = 1`
  there, a root on the unit circle. The conclusion `φ(x) = f(φ(x))` whenever `|φ(x)| < r` would
  make every point `y = φ(x)` of the ball of radius `r` (all of them are values, `φ` being onto) a
  fixed point of `f`, while `f(y) = y − y³ ≠ y` for `y ≠ 0`; so it fails for every `r > 0` and
  every homeomorphism `φ`.

*Needs:* 1.2, 2.1; Mathlib `HasStrictFDerivAt.sub`,
`HasStrictFDerivAt.exists_lipschitzOnWith_of_nnnorm_lt`; Tau Ceti `TauCeti.radialRetraction`,
`LipschitzOnWith.comp_radialRetraction`, `TauCeti.norm_radialRetraction`,
`TauCeti.radialRetraction_of_norm_le`.

### Examples

The scalar maps `x ↦ 2x` and `x ↦ 2x − (3/2) max(−1, min(1, x))`, and `x − x³`.

### Dependencies

Layer 1 (1.2); Mathlib bounded continuous functions, the contraction principle and strict
differentiability; Tau Ceti's radial retraction.

## Layer 3: the Hartman–Grobman theorem for flows

### 3.1 The global theorem

Prove `existsUnique_isSemiconjugacy_flowOfLipschitz`: let `A` be hyperbolic. There is `ε > 0`
such that for every bounded `ε`-Lipschitz `g : E → E` there is exactly one homeomorphism `φ` of
`E` with bounded displacement that conjugates the flow `exp (t A)` to the flow `Φ` of
`x′ = A x + g(x)` (Teschl, the proof of Theorem 9.9, pp. 264–266, which reduces to this global
problem after a cut-off).

Route (Teschl's; his estimate of the time-one map through the derivative of the flow and
Gronwall's inequality is replaced by Tau Ceti's Lipschitz bound on the time-`s` maps).
- *Duhamel's formula.* For `y ∈ E` and real `s`,
  `Φ_s(y) = exp (s A) y + ∫₀ˢ exp ((s − σ) A) g(Φ_σ(y)) dσ`: the curve
  `σ ↦ exp ((s − σ) A) Φ_σ(y)` has derivative `exp ((s − σ) A) g(Φ_σ(y))`
  (`hasDerivAt_exp_smul_const`, `TauCeti.hasDerivAt_flowOfLipschitz`), and
  `intervalIntegral.integral_eq_sub_of_hasDerivAt` integrates it. With `M_s` the maximum of
  `‖exp (σ A)‖` over `σ` between `0` and `s` and `C_g` a bound for `g`, this gives
  `‖Φ_s(y) − exp (s A) y‖ ≤ |s| M_s C_g`.
- *The time-one map.* `G = Φ₁ − exp A` is bounded by `M₁ C_g`, and by Duhamel's formula and
  `TauCeti.lipschitzWith_flowOfLipschitz` (the time-`σ` map is `e^((‖A‖ + ε) |σ|)`-Lipschitz)
  it is `M₁ ε e^(‖A‖ + ε)`-Lipschitz.
- *The dichotomy of `exp A`.* By 1.1 the subspaces `Eₛ = stableSubspace A` and
  `Eᵤ = unstableSubspace A` are complementary and invariant under `exp A`, an invertible map with
  inverse `exp (−A)`, and `‖(exp A)ⁿ x‖ = ‖exp (n A) x‖ ≤ K e^(−α n) ‖x‖` on `Eₛ`, likewise for
  `exp (−n A)` on `Eᵤ`. So 2.1 applies with `λ = e^(−α)` and gives `ε₀`. Choose `0 < ε ≤ 1` with
  `M₁ ε e^(‖A‖ + 1) ≤ ε₀`.
- *Conjugacy of the time-one maps.* 2.1 gives a homeomorphism `φ` with bounded displacement and
  `φ ∘ exp A = Φ₁ ∘ φ`. It is the only homeomorphism `ψ` with bounded displacement and
  `ψ ∘ exp A = Φ₁ ∘ ψ`: the inverse of a homeomorphism with displacement bounded by `C` has
  displacement bounded by `C` (`φ⁻¹(y) − y = −(φ(x) − x)` for `x = φ⁻¹(y)`; Teschl, Problem 9.14,
  p. 268), so `φ⁻¹ ∘ ψ` commutes with `exp A` and has bounded displacement, and the uniqueness
  clause of 2.1 for `g = 0`, whose solution is the identity, gives `φ⁻¹ ∘ ψ = id` (Teschl,
  Corollary 9.8, p. 264).
- *All times.* For real `s` put `φ_s = Φ_s ∘ φ ∘ exp (−s A)`, a homeomorphism. Since `exp (s A)`
  commutes with `exp A` and `Φ_s` with `Φ₁`, `φ_s ∘ exp A = Φ₁ ∘ φ_s`. Its displacement is bounded:
  with `y = exp (−s A) x`,
  `φ_s(x) − x = (Φ_s(φ(y)) − Φ_s(y)) + (Φ_s(y) − exp (s A) y)`, where the first term is at most
  `e^((‖A‖ + ε)|s|)` times the displacement bound of `φ` and the second at most `|s| M_s C_g`. So
  `φ_s = φ`, which is `φ ∘ exp (s A) = Φ_s ∘ φ`: `φ` is a conjugacy of the flows. (The preliminary
  version's decomposition of this displacement holds only for linear `Φ_s`; the author's errata
  correct it to a decomposition of the kind used here.)
- *Uniqueness.* A homeomorphism with bounded displacement conjugating the flows conjugates the
  time-one maps, so it is `φ`.

**Checks.**
- For `g = 0` the unique conjugacy is the identity.
- With `g(0) = 0`, the origin is an equilibrium of `Φ`
  (`TauCeti.forall_flowOfLipschitz_eq_self_iff`), so `p = φ⁻¹(0)` satisfies `exp (t A) p = p` for
  all `t`; differentiating at `t = 0` gives `A p = 0`, and `A` is invertible (hyperbolicity at
  `y = 0` says that the constant coefficient of the characteristic polynomial, `±det A` by
  `LinearMap.det_eq_sign_charpoly_coeff`, is not `0`), so `p = 0` and `φ(0) = 0`. Then Tau Ceti's
  `Homeomorph.image_stableSet_eq` shows that
  the stable set of `0` for `Φ` is the image under `φ` of `stableSubspace A`.

*Needs:* 1.1, 2.1; Mathlib `hasDerivAt_exp_smul_const`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`, `Flow.IsSemiconjugacy`; Tau Ceti
`TauCeti.flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz`,
`TauCeti.lipschitzWith_flowOfLipschitz`, `ContinuousLinearMap.flow`.

### 3.2 The Hartman–Grobman theorem

Prove `hartman_grobman`: let `f : E → E` with `f(0) = 0` be strictly differentiable at `0` with
hyperbolic derivative `A`. Then there are `r > 0` and a homeomorphism `φ` of `E` with `φ(0) = 0`
such that
- for every `x` and every time `t` with `‖φ(exp (t A) x)‖ < r`, the curve
  `s ↦ φ(exp (s A) x)` has derivative `f(φ(exp (t A) x))` at `t`;
- every solution `γ` of `x′ = f(x)` on the interval between `0` and `T` that stays in the ball of
  radius `r` satisfies `γ(t) = φ(exp (t A) φ⁻¹(γ(0)))` on that interval

(Teschl, Theorem 9.9, pp. 264–266, stated there for a differentiable field "in a sufficiently
small neighborhood of 0"; his proof uses that the derivative of `f − A` is small near `0`, and the
route below uses only the small Lipschitz constant of `f − A` near `0` that strict
differentiability at `0` gives. No flow of `f` is needed: the statement speaks of solutions of
`x′ = f(x)` only while they stay in the ball, where `f` agrees with a globally Lipschitz field).

Route.
- 3.1 gives `ε`. As in 2.2, `g = f − A` is `ε/2`-Lipschitz on a closed ball of radius `δ > 0`
  with `g(0) = 0`, and `g̃ = g ∘ TauCeti.radialRetraction δ` is bounded, `ε`-Lipschitz, and equal
  to `g` on that ball, and `g̃(0) = 0`. Let `Φ` be the flow of `A + g̃` and `φ` the conjugacy of
  3.1. Then `φ(0) = 0`: the origin is a rest point of `Φ`
  (`TauCeti.forall_flowOfLipschitz_eq_self_iff`), so `p = φ⁻¹(0)` satisfies `exp (t A) p = p` for
  all `t`, hence `A p = 0` (derivative at `t = 0`), hence `p = 0` since `A` is invertible
  (hyperbolicity at `y = 0`, as in the second Check of 3.1). Take `r = δ`.
- First item: `φ(exp (s A) x) = Φ_s(φ(x))`, whose derivative at `t` is
  `A Φ_t(φ x) + g̃(Φ_t(φ x))` (`TauCeti.hasDerivAt_flowOfLipschitz`), which is `f(φ(exp (t A) x))`
  when that point lies in the ball.
- Second item: `A + g̃` agrees with `f` on the ball, so `γ` is also a solution of
  `x′ = A x + g̃(x)` on the interval, and `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn` gives
  `γ(t) = Φ_t(γ(0)) = Φ_t(φ(φ⁻¹(γ(0)))) = φ(exp (t A) φ⁻¹(γ(0)))`.

**Checks.**
- Teschl's example (9.36)–(9.38): for `f(x₁, x₂) = (−x₁ + x₂ + 3x₂², x₂)` the derivative at `0` is
  the matrix `A` of 1.1, and for every `x` the curve `t ↦ ψ(exp (t A) x)` with
  `ψ(x₁, x₂) = (x₁ + x₂², x₂)` solves `x′ = f(x)` for all `t` (exact computation with
  `exp (t A) = [[e^(−t), sinh t], [0, e^t]]`). The map `(x₁ − x₂², x₂)` printed as (9.38) in the
  preliminary version is the inverse `ψ⁻¹`, which carries the nonlinear flow to the linear one; the
  author's errata correct (9.38) to `ψ`, which conjugates in the direction of the theorem. The
  theorem asserts the existence of some `φ`, which need not be `ψ`.
- Hyperbolicity is needed: for `f(x) = −x³` on `ℝ`, `A = 0`, whose orbits are constant. The
  solution `γ(t) = (1/10)(1 + t/50)^(−1/2)` of `x′ = −x³` stays in `(0, 1/10]` for `t ≥ 0` and is
  not constant, so the second item fails for every `φ` and every `r > 1/10`; and for `r ≤ 1/10` the
  solution from `r/2` does the same.

*Needs:* 2.2's cut-off (Mathlib `HasStrictFDerivAt.sub`,
`HasStrictFDerivAt.exists_lipschitzOnWith_of_nnnorm_lt`; Tau Ceti `TauCeti.radialRetraction`,
`LipschitzOnWith.comp_radialRetraction`, `TauCeti.radialRetraction_of_norm_le`), 3.1; Tau Ceti
`TauCeti.hasDerivAt_flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`.

### 3.3 Local topological classification

Prove `exists_local_conjugacy`: let `f₁ : E → E` and `f₂ : F → F` vanish at `0` and be strictly
differentiable there with hyperbolic derivatives `A` and `B`, where `dim E = dim F` and
`dim stableSubspace A = dim stableSubspace B`. Then there are `r > 0` and a homeomorphism
`ψ : E ≃ₜ F` with `ψ(0) = 0` such that `ψ ∘ γ` solves `x′ = f₂(x)` on the interval between `0` and
`T` whenever `γ` solves `x′ = f₁(x)` there with `γ(t)` and `ψ(γ(t))` in the balls of radius `r`
about `0`, and `ψ⁻¹ ∘ η` solves `x′ = f₁(x)` whenever `η` solves `x′ = f₂(x)` with `η(t)` and
`ψ⁻¹(η(t))` in those balls (Teschl, p. 266, the paragraph before Theorem 9.10: the statement
follows from Theorem 9.9, Theorem 9.10 and transitivity; the "only if" half asserted there is not
treated, see Scope).

Route (proved here, writing out Teschl's transitivity argument).
- 3.2 gives `r₁, φ₁` for `f₁` and `r₂, φ₂` for `f₂`; 1.3 gives `L : E ≃ₜ F` with `L(0) = 0`
  conjugating `exp (t A)` to `exp (t B)`. Put `ψ = φ₂ ∘ L ∘ φ₁⁻¹` and `r = min(r₁, r₂)`; then
  `ψ(0) = 0`.
- If `γ` solves `x′ = f₁(x)` on the interval and stays in the ball of radius `r ≤ r₁`, the second
  item of 3.2 gives `γ(t) = φ₁(exp (t A) y)` with `y = φ₁⁻¹(γ(0))`, so
  `ψ(γ(t)) = φ₂(L(exp (t A) y)) = φ₂(exp (t B) L y)`. At each `t` of the interval this point lies
  in the ball of radius `r ≤ r₂`, so the first item of 3.2 for `f₂` gives the derivative
  `f₂(ψ(γ(t)))` of `s ↦ φ₂(exp (s B) L y)` at `t`; this curve agrees with `ψ ∘ γ` on the interval,
  so `ψ ∘ γ` has that derivative within the interval (`HasDerivAt.hasDerivWithinAt`,
  `HasDerivWithinAt.congr_of_mem`).
- The second implication is the same argument with the roles of `f₁` and `f₂` exchanged, since
  `ψ⁻¹ = φ₁ ∘ L⁻¹ ∘ φ₂⁻¹` and `L⁻¹` conjugates `exp (t B)` to `exp (t A)`
  (`Homeomorph.map_flow_symm`).

**Checks.**
- The linear saddle `f₁(x) = (−x₁, x₂)` and Teschl's field `f₂` of 3.2's first Check both have
  stable subspaces of dimension `1` in `ℝ²`, so they are locally conjugate.
- The stable dimensions must agree: `f₁(x) = −x` and `f₂(x) = x` on `ℝ` (dimensions `1` and `0`)
  admit no `r` and `ψ` as in the conclusion. Given them, pick `0 < ρ ≤ r` with `|ψ⁻¹(y)| < r` for
  `|y| < ρ`, and for `n ∈ ℕ` let `η(t) = (ρ/2) e^(t − n)`, a solution of `x′ = x` with `|η| < ρ` on
  `[0, n]`. The second implication makes `ψ⁻¹ ∘ η` a solution of `x′ = −x` there, so
  `ψ⁻¹(ρ/2) = ψ⁻¹(η(n)) = e^(−n) ψ⁻¹(η(0))`, which tends to `0` as `n → ∞`; then
  `ψ⁻¹(ρ/2) = 0 = ψ⁻¹(0)`, against injectivity.

*Needs:* 1.3, 3.2; Mathlib `HasDerivAt.hasDerivWithinAt`, `HasDerivWithinAt.congr_of_mem`;
Tau Ceti `Homeomorph.map_flow_symm`.

### Examples

Teschl's planar saddle `(−x₁ + x₂ + 3x₂², x₂)` with its explicit conjugacy, the cubic field
`−x³`, and the planar sink and saddle.

### Dependencies

Layers 1 (1.1, 1.3) and 2 (2.1, and 2.2's cut-off); Mathlib semiconjugacies, strict
differentiability, integral curves and the fundamental theorem of calculus; Tau Ceti's flow of a
globally Lipschitz field, its radial retraction and its transport of stable sets.

## Scope and ownership

This roadmap owns: hyperbolicity of linear vector fields and of linear maps through their
characteristic polynomials; the stable and unstable subspaces of a linear flow as submodules; the
exponential dichotomy of hyperbolic linear flows and maps (1.1, 1.2); the topological
classification of hyperbolic linear flows (1.3); the conjugacy lemma (2.1); the Hartman–Grobman
theorems for maps and for flows, global and local (2.2, 3.1, 3.2); and the local topological
classification of hyperbolic equilibria (3.3).

Already in the libraries and therefore not targets:

- Mathlib: semiconjugacies and factors of flows (`Flow.IsSemiconjugacy`), integral curves, strict
  differentiability and its local Lipschitz bound, characteristic polynomials and Cayley–Hamilton,
  the contraction principle on complete spaces of bounded continuous maps.
- Tau Ceti: the flow `exp (t A)` of a bounded operator (`ContinuousLinearMap.flow`), the flow of a
  globally Lipschitz field with its uniqueness, Lipschitz and integral-equation statements
  (`TauCeti/Dynamics/Flow/OfLipschitz.lean`), stable and unstable sets of a flow and their
  transport under a conjugacy (`TauCeti/Dynamics/Flow/Stable.lean`,
  `TauCeti/Dynamics/Flow/Conjugacy.lean`), and the radial retraction
  (`TauCeti/Analysis/Normed/Module/Ball/Retraction.lean`). Tau Ceti also proves the stable-manifold
  theorem at a hyperbolic equilibrium by the Lyapunov–Perron method: local stable and unstable sets
  as Lipschitz, and under smoothness `C¹`, graphs over the spectral subspaces
  (`TauCeti/Analysis/ODE/LyapunovPerron/`), and exponential dichotomies of symmetric operators
  (`TauCeti/Analysis/ODE/ExponentialDichotomy.lean`), and `TauCeti/Analysis/ODE/Linear.lean`
  identifies, for a symmetric operator `T`, the stable and unstable sets of `0` for `exp (t T)`
  with the negative and positive spectral subspaces
  (`LinearMap.IsSymmetric.stableSet_flow_eq_negativeSpectralSubspace` and
  `LinearMap.IsSymmetric.unstableSet_flow_eq_positiveSpectralSubspace`), the symmetric case of
  1.1's identification. The Lyapunov–Perron files take the projection and the exponential
  estimates as hypotheses; 1.1 supplies them for every hyperbolic operator. The
  stable-manifold theorem is therefore not a target here.
- LinearSystemsAndControl owns Hurwitz matrices and the decay `exp (t M) → 0` (its 5.1),
  IterativeMethodsForLinearSystems the convergence of matrix powers under spectral radius below
  one (its 1.2); 1.1 and 1.2 consume them for the restrictions to the spectral pieces.
- LyapunovStabilityOfODEs owns stability of equilibria and Lyapunov's indirect method (its 5.2 and
  5.3: stability from Hurwitz linearizations, instability from an eigenvalue of positive real part);
  it lists the Hartman–Grobman theorem as not treated there.
  HyperbolicDynamicsAndThermodynamicFormalism owns hyperbolic sets of diffeomorphisms and flows on
  manifolds, shadowing and structural results on compact hyperbolic sets; a hyperbolic equilibrium
  of a flow is excluded from its hyperbolic sets of flows. Its 7.1 lists, for a fixed point of a
  `C¹` diffeomorphism of a manifold, that the point is a hyperbolic set exactly when the derivative
  has no eigenvalue of modulus `1`; that item carries no Lean statement there, and 1.2 is the
  linear statement on a normed space on which it rests, a target here because 2.2 consumes it.
  PeriodicPointsOfHyperbolicToralAutomorphisms treats hyperbolic linear maps of the torus and their
  conjugacies.

Not treated here: the converse of 1.3 and 3.3 (that conjugate hyperbolic flows have stable
subspaces of equal dimension, and the "if and only if" Teschl states before Theorem 9.10, for which
his text gives no proof; it needs invariance of dimension); smooth linearization (Sternberg's
theorem, Hartman's `C¹` linearization in the plane); center manifolds and non-hyperbolic
equilibria; periodic orbits and the Poincaré map; Hartman–Grobman in infinite-dimensional Banach
spaces; structural stability.

Prior formalization. No Lean formalization of the Hartman–Grobman theorem was found in Mathlib,
Tau Ceti, the roadmaps on main or in open pull requests, or in the public collections atlas-lean,
LeanPool, cslib-frontier, physlib, math-proof/lemma, formal-conjectures and the lean-CA,
lean-CKMA and lean-NASC repositories (where lean-CKMA's gap list names it as missing). The
atlas-lean repository of facebookresearch, read at commit `f99a5a5dc`, proves two nearby results
on Euclidean space:
`MathlibExt/Dynamics/StableUnstableManifolds.lean`, `stable_unstable_manifolds_exist`, that the
local stable and unstable sets of a hyperbolic fixed point of a `C¹` map with invertible derivative
meet only in the point, with its own hyperbolicity predicate for linear maps, and
`MathlibExt/Dynamics/HyperbolicShadowing.lean`, `hyperbolic_has_shadowing`, the shadowing property
of a compact hyperbolic invariant set of a `C¹` diffeomorphism of Euclidean space. Neither treats
conjugacy to the linearization. The Apache-2.0 collection LeanPool/lean-pool, read at commit
`c948577d`, proves without `sorry` in `LeanPool/StableManifold/` the discrete dichotomy of 1.2 on a
finite-dimensional real normed space, for a linear map with no characteristic root on the unit
circle (invertibility not assumed): `ContinuousLinearMap.isCompl_stableSubspace_unstableSubspace`
(`Linear/Splitting.lean`) and `ContinuousLinearMap.nonempty_hyperbolicSplitting`
(`Linear/SplittingConstruction.lean`, a projection and geometric bounds on the two pieces), with
the same factorization of the characteristic polynomial as 1.2's route; and, in `Theorem.lean`,
`Function.exists_nhds_localStableSet_localUnstableSet_eq_graph`, the stable-manifold theorem at a
hyperbolic fixed point of a `Cⁿ` map with invertible derivative. It does not treat conjugacy to
the linearization or flows. It is not a dependency of this repository, so 1.2 stays a target.
The PDEAtlas repository of lean-dojo (`PDE/Analysis/Spectral/UnstableSplitting.lean`) splits a
bounded operator on a real Hilbert space whose complexification has no spectrum on a circle, with
geometric bounds on the powers.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Dynamics/Flow.lean`: `Flow.IsSemiconjugacy π ϕ ψ` (fields: `π` continuous, surjective,
  and `Function.Semiconj π (ϕ t) (ψ t)` for every `t`).
- `Mathlib/Analysis/Calculus/FDeriv/Basic.lean`:
  `HasStrictFDerivAt.exists_lipschitzOnWith_of_nnnorm_lt` (strict derivative `f'` and
  `‖f'‖₊ < K` give a neighbourhood on which `f` is `K`-Lipschitz). `HasStrictFDerivAt.sub`;
  `ContDiffAt.hasStrictFDerivAt` (a `Cⁿ` map, `n ≥ 1`, is strictly differentiable).
- `Mathlib/LinearAlgebra/Charpoly/Basic.lean` and `ToMatrix.lean`: `LinearMap.charpoly`,
  `LinearMap.aeval_self_charpoly` (Cayley–Hamilton), `LinearMap.charpoly_toMatrix`.
  `Mathlib/RingTheory/Polynomial/Basic.lean`:
  `Polynomial.sup_ker_aeval_eq_ker_aeval_mul_of_coprime`,
  `Polynomial.disjoint_ker_aeval_of_isCoprime`. `Irreducible.natDegree_le_two` (irreducible real
  polynomials have degree at most `2`). `Module.End.aeval_apply_of_hasEigenvector`
  (`p(f) x = p(μ) x` for an eigenvector `x` of `f` with eigenvalue `μ`).
  `Matrix.mem_spectrum_iff_isRoot_charpoly`. `LinearMap.injective_iff_surjective` (finite
  dimension). `LinearEquiv.ofFinrankEq`. `Submodule.prodEquivOfIsCompl`.
- `BoundedContinuousFunction` with its complete-space instance; `ContractingWith.fixedPoint`,
  `ContractingWith.fixedPoint_unique` (Banach's fixed-point theorem on a complete metric space).
- `hasDerivAt_exp_smul_const` (derivative of `t ↦ exp (t • A)`),
  `intervalIntegral.integral_eq_sub_of_hasDerivAt`, `intermediate_value_Icc`,
  `HasDerivAt.hasDerivWithinAt`, `HasDerivWithinAt.congr_of_mem`; `IsIntegralCurveOn`
  (`∀ t ∈ s, HasDerivWithinAt γ (v t (γ t)) s t`); `ContinuousLinearMap.lipschitzWith`,
  `LipschitzWith.add`.

### From Tau Ceti

- `TauCeti/Analysis/ODE/Linear.lean`: `ContinuousLinearMap.flow A`, a `Flow ℝ X` on a Banach space
  `X`, with `ContinuousLinearMap.flow_apply` (`A.flow t x = exp (t • A) x`) and
  `ContinuousLinearMap.flow_neg` (`(−A).flow` is the reversed flow).
- `TauCeti/Dynamics/Flow/Stable.lean`: `Flow.stableSet φ x`, `Flow.unstableSet φ x` (convergence to
  `x` as `t → ∞`, `t → −∞`), `Flow.mem_stableSet`, `Flow.mem_unstableSet`;
  `Homeomorph.image_stableSet_eq` (a homeomorphic semiconjugacy `e` maps the stable set of `x` onto
  the stable set of `e x`). `TauCeti/Dynamics/Flow/Conjugacy.lean`: `Homeomorph.map_flow_symm`.
- `TauCeti/Dynamics/Flow/OfLipschitz.lean`, for `hv : LipschitzWith K v` on a Banach space:
  `TauCeti.flowOfLipschitz v hv`; `TauCeti.hasDerivAt_flowOfLipschitz` (each orbit has derivative
  `v` of its value); `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn` (a solution on a set
  containing the interval between `0` and `t` equals the orbit of its initial value at `t`);
  `TauCeti.lipschitzWith_flowOfLipschitz` (the time-`t` map is `e^(K |t|)`-Lipschitz);
  `TauCeti.forall_flowOfLipschitz_eq_self_iff` (rest points are the zeros of `v`).
- `TauCeti/Analysis/Normed/Module/Ball/Retraction.lean`: `TauCeti.radialRetraction r`;
  `LipschitzOnWith.comp_radialRetraction` (for `0 ≤ r`, a map `c`-Lipschitz on the closed ball of
  radius `r` composed with the retraction is `2c`-Lipschitz on the whole space);
  `TauCeti.norm_radialRetraction` (`‖radialRetraction r x‖ = min ‖x‖ r` for `0 ≤ r`);
  `TauCeti.radialRetraction_of_norm_le` (the identity on the closed ball).

### From TauCetiRoadmap.LinearSystemsAndControl

- Section 5.1: `IsHurwitz M` for `M : Matrix n n ℝ` (every `μ ∈ spectrum ℂ (M.map (algebraMap ℝ ℂ))`
  has `μ.re < 0`) and `isHurwitz_iff_tendsto_exp` (`M` is Hurwitz if and only if
  `exp (t • M) → 0` as `t → ∞`), used in 1.1.

### From TauCetiRoadmap.IterativeMethodsForLinearSystems

- Section 1.2: `tendsto_pow_atTop_nhds_zero_iff_spectralRadius_map_lt_one` (the powers of a real
  square matrix tend to `0` if and only if the spectral radius of the matrix over `ℂ` is less than
  `1`), used in 1.2.

## References

- Gerald Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in
  Mathematics 140, American Mathematical Society, 2012; the author's preliminary version, made
  available on his page at the University of Vienna with the publisher's permission. Cited:
  Theorem 3.4 and Corollary 3.6 (p. 71); §9.1, Theorems 9.1 and 9.2 (pp. 253–254); §9.3,
  Lemma 9.7, Corollary 9.8, Theorem 9.9, the example (9.36)–(9.38), Theorem 9.10 and
  Problem 9.14 (pp. 262–268); §10.2 (p. 284); §10.4, Theorem 10.4 (pp. 286–287).
- Gerald Teschl, errata to the book above,
  https://www.mat.univie.ac.at/~gerald/ftp/book-ode/errata.pdf (entries for the proof of
  Lemma 9.7, the proof of Theorem 9.9 and equation (9.38); its page numbers are those of the
  printed book).
- The theorem carries its customary attribution to P. Hartman (1960) and D. M. Grobman (1959);
  these papers were not opened and no locator is given for them.
