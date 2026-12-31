<!--tauceti-status:v1 {"roadmap":"OneParameterSemigroups","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","state":"done"},{"id":"Part B","state":"done"},{"id":"Part C","state":"done"}],"readme_sha":"64dcf2b302696412696efc052986a673abe4f628079d9d6b47d318232ef51307","roadmap":"OneParameterSemigroups","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: OneParameterSemigroups

This file documents the status of the OneParameterSemigroups roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three parts are done. Every named milestone is proved, along with three stretch results: Stone's theorem, Bochner's theorem on locally compact abelian groups, and Herglotz's theorem on `ℤ`. Recent work only refines the existing API, most recently the integral-closure statements for completely monotone functions.

### Named results

- **The Hille–Yosida characterization** — a densely defined operator on a real Banach space generates a C₀ semigroup with `‖S(t)‖ ≤ M e^{ωt}` exactly when `M ≥ 1`, `(ω, ∞)` lies in its resolvent set, and `‖R(λ,A)ⁿ‖ ≤ M/(λ−ω)ⁿ` for all `n ≥ 1` ([`hilleYosida_generation_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Generation/HilleYosida/Generation.html#TauCeti.Semigroups.hilleYosida_generation_iff)). The contraction form, `‖R(λ,A)‖ ≤ 1/λ`, is a separate corollary ([`exists_contractionSemigroup_generator_eq_iff_forall_norm_resolvent_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Generation/HilleYosida/Contraction.html#TauCeti.Semigroups.exists_contractionSemigroup_generator_eq_iff_forall_norm_resolvent_le)).
- **Stone's theorem** — an operator `A` on a complex Hilbert space is self-adjoint exactly when `iA` generates a unitary C₀ group, and that group is unique ([`isSelfAdjoint_iff_exists_isUnitary_complexGenerator_eq_I_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/Group/Stone/Unbounded.html#LinearPMap.isSelfAdjoint_iff_exists_isUnitary_complexGenerator_eq_I_smul)).
- **The Hausdorff–Bernstein–Widder theorem** — a function is continuous on `[0, ∞)` and completely monotone on `(0, ∞)` exactly when it is the Laplace transform of a unique finite positive measure on `ℝ≥0` ([`hausdorff_bernstein_widder`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Bernstein/HausdorffBernsteinWidder.html#TauCeti.hausdorff_bernstein_widder)).
- **Bochner's theorem** — on a finite-dimensional real inner-product space `V`, a function is continuous and positive definite exactly when it is the Fourier transform of a unique finite Borel measure ([`bochner`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/BochnerTheorem.html#TauCeti.bochner)). It also holds on every locally compact abelian group, with a unique finite inner regular measure on the Pontryagin dual ([`continuous_and_isPositiveDefiniteSub_iff_existsUnique_innerRegular_pontryaginMeasureTransform_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/LocallyCompactGroup.html#TauCeti.continuous_and_isPositiveDefiniteSub_iff_existsUnique_innerRegular_pontryaginMeasureTransform_eq)). On `ℤ` this gives Herglotz's theorem: the positive-definite sequences are exactly the moment sequences of finite measures on the circle ([`isPositiveDefiniteSub_iff_exists_isFiniteMeasure_integral_zpow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/Herglotz.html#TauCeti.isPositiveDefiniteSub_iff_exists_isFiniteMeasure_integral_zpow_eq)).
- **The Berg–Christensen–Ressel representation** — a function on `ℝ≥0 × V` is bounded, continuous and positive definite exactly when it is the Laplace–Fourier transform of a unique finite measure ([`bcr_semigroup_bochner`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/SemigroupGroup/FourierLaplace/Existence.html#TauCeti.bcr_semigroup_bochner)).

### Notable definitions and infrastructure

- The [continuous resolvent set](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/LinearPMap/Resolvent/Basic.html#LinearPMap.continuousResolventSet) of a partial linear map is the set of points where `λI − A` has a continuous linear inverse. It is the shared core the README asks for, and there the continuous resolvent [is Mathlib's algebraic resolvent](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/LinearPMap/Resolvent/Basic.html#LinearPMap.toLinearMap_resolvent). The resolvent identity, analyticity, perturbation and the generation theorems are all built on it.
- The [complexification](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Complex/Complexification.html#TauCeti.Complexification) of a real space carries the Taylor norm. It lets the theory, which is developed over real Banach spaces first, have a holomorphic resolvent that satisfies the Hille–Yosida bounds on a half-plane.
- The [Bernstein kernel](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Bernstein/KernelApproximation.html#TauCeti.bernsteinKernel) `max(1 − xp/(n−1), 0)ⁿ⁻¹` converges uniformly to `e^{−xp}`. It gives the existence half of Bernstein's theorem a concrete approximation route.

### Roadmap coverage

Parts A, B and C are done.

- **Part A** has both generation theorems and the API around them. That includes generator uniqueness, dissipativity in duality-map and resolvent form, bounded perturbation, a holomorphic complex resolvent, density of smooth vectors, the abstract Cauchy problem and elementary orbit facts. Its acceptance examples include multiplication semigroups on `Lᵖ`.
- **Part B** has Bernstein's theorem with the closure properties the README lists. Integral closure is among them: an integrable completely monotone function on `(0, ∞)` has a [tail integral that is continuous on `[0, ∞)` and completely monotone](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Integral/Tail.html#TauCeti.IsCompletelyMonotoneOnIoi.isContinuousCompletelyMonotoneOnIoi_integral_Ioi). Part B also has Lévy–Khintchine, the Stieltjes and complete Bernstein correspondences, and the exponentials as extreme rays.
- **Part C** has Bochner on `V` in both Fourier conventions and BCR with uniqueness. It also has all three acceptance examples and the normalization `F(0) = 1`, with the [bound by `1`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Normalize.html#TauCeti.IsPositiveDefinite.norm_normalize_apply_le_one_of_star_eq_neg) after normalizing.

## The frontier

- **Bochner-measure operations on LCA groups**: on locally compact abelian groups, the Fourier–Stieltjes transform of finite measures has only a few operations: addition, nonnegative scalars, point masses, continuity, a norm bound, injectivity, and the circle pushforward used for Herglotz. A search of the index finds no product, pullback, reflection or modulation rules, though the finite-dimensional Bochner measure has them. This is optional API, not a roadmap milestone.
- **Handing the resolvent core across**: the README assigns the scalar generalization of the shared resolvent core to `OperatorTheory/SelfAdjointSpectralTheory`. The core here is stated for topological modules and is compatible with restriction of scalars, so that roadmap can use it directly. Whether it needs more is for its own report to say.
