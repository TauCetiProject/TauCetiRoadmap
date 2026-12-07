<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGroupModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"SU(1,1) Haar measure, unimodularity, boostY and Lie algebra; ax+b, Heisenberg, oscillator and motion groups (0.2, 0.3)","state":"partial"},{"id":"Layer 1","remaining":"quasi-invariant measures (1.1), L² realization, unitarity criterion and strong continuity (1.3), cohomologous multipliers (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"weights under a circle subgroup and Euler factorization of matrix elements (3.3); SU(2) instance comparison","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b46ddbb947146b2f271668b668feeed1330126d8f5aae2bee5a77330b06db596","roadmap":"SpecialFunctionsGroupModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsGroupModels

This file documents the status of the SpecialFunctionsGroupModels roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general part of Layer 3 is in place: matrix elements in a Hilbert basis, with the addition theorem and the unitarity relations. Layers 0 and 1 have begun with `SU(1,1)` in Euler coordinates and the multiplier representation law. None of the function-space models (Layer 2), infinitesimal operators (Layer 4) or Gel'fand-pair theory (Layer 5) has started.

### Named results

- **The addition theorem for matrix elements** — [`hasSum_matrixElement_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.hasSum_matrixElement_mul): for any representation on a Hilbert space, `D_{mn}(gh) = Σₖ D_{mk}(g) D_{kn}(h)`, and the series converges absolutely.
- **The unitarity relations** — [`isUnitary_iff_hasSum_matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.isUnitary_iff_hasSum_matrixElement): a representation is unitary exactly when the columns of its matrix in a Hilbert basis are orthonormal at every `g`. For unitary representations the [row form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.IsUnitary.hasSum_matrixElement_mul_conj_matrixElement) and [`D(g⁻¹) = D(g)*`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.IsUnitary.matrixElement_inv) follow.
- **The representation law for multipliers** — [`multiplierAction_law_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier.html#TauCeti.multiplierAction_law_iff): `(T(g) f)(x) = α(g, x) f(g⁻¹ • x)` is an action on functions exactly when `α` is a multiplier cocycle.
- **Euler angles on `SU(1,1)`** — [`SU11.bijOn_euler`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Euler.html#TauCeti.SU11.bijOn_euler): the map `(α, t, γ) ↦ k_α b_t k_γ` is a bijection from the positive-boost domain onto the elements with nonzero off-diagonal entry. [Existence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Euler.html#TauCeti.SU11.exists_euler_eq) holds in the full ranges, including `t = 0`.
- **`SU(1,1)` as an isometry group** — [`mem_su11_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Basic.html#TauCeti.mem_su11_iff): an element of `SL(2, ℂ)` lies in `SU(1,1)` exactly when it preserves the form `|z₀|² − |z₁|²`.

### Notable definitions and infrastructure

- [`ContRepresentation.matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.matrixElement) is a plain function, so it applies to the strongly continuous models this roadmap needs, which are not norm-continuous. It agrees with the older matrix coefficient in the norm-continuous case.
- [`continuousMultiplierRepresentation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier.html#TauCeti.continuousMultiplierRepresentation) realizes a multiplier representation on `C(X, k)`. Its orbits are [continuous](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier.html#TauCeti.continuous_continuousMultiplierRepresentation_apply) in the compact-open topology when the action and the cocycle are jointly continuous.
- [`su11`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Basic.html#TauCeti.su11) works with an element through the two entries `a, b` of its top row. It also provides the [rotation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Euler.html#TauCeti.SU11.rotation) and [boost](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Euler.html#TauCeti.SU11.boost) subgroups that later layers parametrize by.

### Roadmap coverage

Layer 3 is partial. Sections 3.1 and 3.2 are done apart from the comparison with the `SU(2)` matrix elements of SpecialFunctionsSU2MatrixElements. Change of basis appears as an iterated-sum expansion of `⟪w, U g v⟫` in which both sums converge absolutely. Section 3.3, weights under a circle subgroup, is untouched. Layer 0 is partial. Its 0.1 has the group, the Euler factorization, existence and uniqueness of Euler angles, and the one-parameter laws for rotations and boosts. Still missing from 0.1 are `boostY` and the `SU(2)` conversion, the Haar measure `eulerHaar` with unimodularity, and the Lie algebra. Nothing has landed for 0.2 (the `ax + b`, Heisenberg and oscillator groups) or 0.3 (the motion groups). Layer 1 is partial: 1.2 has the representation law and the version on continuous functions, but not the versions on smooth or polynomial functions. Sections 1.1, 1.3 and 1.4 are untouched. Layers 2, 4 and 5 are untouched.

## The frontier

- **Weights under a circle subgroup (3.3)** — the weight spaces, the Hilbert-sum decomposition for unitary representations, and the weight law `D_{m'm}(κ u₁ g κ u₂) = u₁^{j'} u₂^{j} D_{m'm}(g)`. The general statements need only 3.1–3.2. The `SU(1,1)` Euler factorization of matrix elements also needs the principal series.
- **Quasi-invariant measures and the `L²` realization (1.1, 1.3)** — the Radon–Nikodym cocycle, `multiplierRep`, the unitarity criterion `|α|² = ρ`, and strong continuity. Every model in Layer 2 depends on these.
- **The rest of `SU(1,1)` in coordinates (0.1)** — `boostY` and the conversion to `SU(2)` Euler angles, the Haar measure `(8π²)⁻¹ sinh t dα dt dγ` and its right invariance, and the brackets of `su(1,1)`.
- **The principal series on the circle (2.1)** — the circle action, the Poisson density, the unitarity range `Re τ = −1/2` and the Hermitian adjoint. This is blocked on 1.1 and 1.3.
- **Gel'fand's criterion (5.1)** — according to the README this needs only Mathlib's Haar measure and Layer 0, so it can start independently of the models.
