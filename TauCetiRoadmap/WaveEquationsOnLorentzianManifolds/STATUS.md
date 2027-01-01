<!--tauceti-status:v1 {"roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 local form in coordinates and bicharacteristics; §1.2 Weitzenböck connection; §1.3 adjoints, connection and Hodge d'Alembertians","state":"partial"},{"id":"Layer 2","remaining":"§2.3 uniqueness of fundamental solutions, representation formulas, Cauchy problem vs waveSolution, comparisons; exact supports for generic α","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"bundle-valued T_m[u] on manifolds, divergence identities and commutators (§5.2), energy flux and divergence theorem (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the algebraic Proca factorization is a self-contained first target","state":"untouched"},{"id":"Layer 11","remaining":"the Penrose map on the (t, r) plane is a self-contained first target","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"a2174df41ed070b393a8b8a94aeec066acbbe7021d1a4e7f547f2bbd911a4776","roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: WaveEquationsOnLorentzianManifolds

This file documents the status of the WaveEquationsOnLorentzianManifolds roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and three have begun. Layer 2, the Riesz distributions on Minkowski space, is now mostly done: it has the entire continuation, `R(0) = δ₀`, and the fundamental solutions of the wave and Klein–Gordon operators. It still lacks their uniqueness and the representation formulas. Layer 1 has normally hyperbolic operators and their characteristic hypersurfaces but not the Weitzenböck connection. Layer 5 has the energy–momentum tensor at a single point. The other nine layers have not begun.

### Named results

- **Riesz's analytic continuation.** For each test function `φ`, `α ↦ ∫R(α)φ` extends from `Re α > n − 1` to exactly one entire function ([`existsUnique_entire_rieszPairing`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Continuation.html#TauCeti.Minkowski.existsUnique_entire_rieszPairing)). For every `α` it satisfies `□R(α + 2) = R(α)` and is supported in the closed future cone. In odd space dimension `n ≥ 3`, `R(2)` [is supported on the light cone](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Continuation.html#TauCeti.Minkowski.rieszPairing_two_eq_zero), which is the flat Huygens principle.
- **The Riesz distribution at zero is the Dirac measure.** `R(0) = δ₀` ([`rieszPairing_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/ValueAtZero.html#TauCeti.Minkowski.rieszPairing_zero)). It follows that `R(−2k) = □ᵏδ₀` and that `R(2)` [is a fundamental solution of the d'Alembertian](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/ValueAtZero.html#TauCeti.Minkowski.rieszPairing_two_dAlembertian).
- **The Klein–Gordon fundamental solution.** The series `R^m = Σₖ(−m²)ᵏR(2 + 2k)` converges as a distribution and satisfies `(□ + m²)R^m = δ₀` in every dimension ([`kleinGordonRieszPairing_dAlembertian_add`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/KleinGordon.html#TauCeti.Minkowski.kleinGordonRieszPairing_dAlembertian_add)). Inside the cone it is [a Bessel function](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/KleinGordon.html#TauCeti.Minkowski.kleinGordonRiesz_of_norm_lt), equal to `½J₀(m√γ)` when `n = 1`.
- **Characteristic hypersurfaces are null hypersurfaces.** For a normally hyperbolic operator on a bundle of nonzero rank, a hypersurface is characteristic exactly when it is null ([`isCharacteristicHypersurface_iff_isNullHypersurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic.isCharacteristicHypersurface_iff_isNullHypersurface)).
- **The dominant energy condition.** At a point, the energy–momentum tensor of a real wave is nonnegative on pairs of future causal vectors ([`stressForm_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.IsLorentzian.stressForm_nonneg)).

### Notable definitions and infrastructure

- **The Riesz distribution** ([`rieszPairing`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Continuation.html#TauCeti.Minkowski.rieszPairing)) is defined for every `α` by Riesz's formula `∫R(α + 2k)□ᵏφ`. Layer 3 transplants it to convex domains.
- **Normally hyperbolic operators** ([`IsNormallyHyperbolic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic)) are operators on sections of a bundle whose principal symbol is `−g⁻¹(ξ, ξ) Id`.
- **The d'Alembertian** ([`dAlembertian`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.dAlembertian)) is the README's `□` on `ℝ × E`. Its powers preserve test functions, which the continuation needs.

### Roadmap coverage

- **Layer 2 is partial.** §2.1 is done: local integrability, holomorphy, Lorentz invariance, nonnegativity and the Laplace transform. §2.2 is done for the future family. That covers the continuation, the identities for all `α`, the value at zero, the support in `J⁺(0)`, and support on the light cone at the zeros of the Riesz constant. The past family exists only through time reversal, and the exact support for generic `α` is not stated. From §2.3, `□R(2) = δ₀` and the Klein–Gordon results are proved, including the `n ≤ 2` function forms. Four parts of §2.3 are absent: uniqueness among fundamental solutions supported in `J⁺(0)`, the representation formulas and Kirchhoff's formula, the Cauchy problem compared with `TauCeti.waveSolution`, and the comparisons with other roadmaps.
- **Layer 1 is partial.** Most of §1.1 is proved. Three things are missing: the coordinate form and bicharacteristics of §1.1, the Weitzenböck connection of §1.2, and all of §1.3.
- **Layer 5 is partial.** §5.1's pointwise statements are proved. The tensor of a bundle-valued section is missing, as are §§5.2–5.3.
- **Layers 3, 4 and 6–12 are untouched.** Searches for Hadamard coefficients, Green operators on spacetimes, the Proca factorization, the Penrose map and Gaussian beams find nothing relevant.

## The frontier

- **Uniqueness of the flat fundamental solutions.** The target is to show that `R(2)` and `R^m` are the only fundamental solutions of `□` and `□ + m²` supported in `J⁺(0)`. The route goes through convolution of distributions supported in the future cone. That convolution is not yet in place, and it is also what defines the retarded solution `R(2) * F`.
- **Representation formulas and the Cauchy problem.** Two pieces remain. The first is `R(2) = C(n + 1, n)□^{(n−1)/2}1_{J⁺(0)}` for odd `n`, with its even analogue. The second is the identification of `R(2)(t) * g` with `TauCeti.waveSolution 0 g` for `n ≤ 2`. The iterated recursion they rest on is proved.
- **The Weitzenböck connection.** Show that a normally hyperbolic operator is `∇*∇ + B` for a unique connection `∇`. Layer 3's Hadamard coefficients need it.
- **The rest of §1.1.** Two items remain: the coordinate form `−g^{μν}∂_μ∂_ν + A^μ∂_μ + B`, and the statement that null bicharacteristics project to null geodesics.
- **Flat algebra of Layers 10 and 11.** The Proca factorization in an algebra and the Penrose map on the `(t, r)` plane are self-contained first targets.
