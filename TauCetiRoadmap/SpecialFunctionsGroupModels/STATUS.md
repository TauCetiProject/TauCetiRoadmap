<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGroupModels","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"SU(1,1) Haar measure eulerHaar, unimodularity and Lie algebra; ax+b, Heisenberg, oscillator and motion groups (0.2, 0.3)","state":"partial"},{"id":"Layer 1","remaining":"strong continuity, quasi-regular and left regular representations (1.3); G/K measures (1.1); cohomologous multipliers (1.4)","state":"partial"},{"id":"Layer 2","remaining":"L² principal series with unitarity range, adjoint and weights (2.1); complementary and discrete series, ax+b, Schrödinger, sphere models","state":"partial"},{"id":"Layer 3","remaining":"weights under a circle subgroup and Euler factorization of matrix elements (3.3); SU(2) instance comparison","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b7000d08c7dc2d39447637901dfef4766c35725e16a34bfea5f8238244e165cc","roadmap":"SpecialFunctionsGroupModels","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SpecialFunctionsGroupModels

This file documents the status of the SpecialFunctionsGroupModels roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory is largely done: matrix elements in a Hilbert basis (Layer 3, apart from weights), and multiplier representations on `L²` with their unitarity criterion (Layer 1, apart from strong continuity and its consequences). The `SU(1,1)` principal series on the circle has its representation law, but not yet its `L²` realization. Infinitesimal operators (Layer 4) and Gel'fand pairs (Layer 5) have not started.

### Named results

- **The unitarity criterion for multiplier representations** — [`exists_isUnitary_multiplierAction_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier/Rep.html#TauCeti.exists_isUnitary_multiplierAction_iff): for a measurable cocycle `α` and a σ-finite quasi-invariant measure with densities `ρ`, a unitary representation on `L²` realizing `(T(g) f)(x) = α(g, x) f(g⁻¹ • x)` exists exactly when `|α|² = ρ` almost everywhere.
- **The Radon–Nikodym cocycle** — [`IsQuasiInvariantWith.cocycle`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/QuasiInvariant.html#MeasureTheory.Measure.IsQuasiInvariantWith.cocycle): the densities of a σ-finite quasi-invariant measure satisfy `ρ(gh, x) = ρ(g, x) ρ(h, g⁻¹ • x)` almost everywhere.
- **The representation law of the principal series** — [`SU11.principalAction_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/CircleModel.html#TauCeti.SU11.principalAction_mul): the action `f ↦ α(g, θ) f(circleAct g θ)` on functions on the circle satisfies `T(gh) = T(g) T(h)` for every parameter `τ` and parity.
- **The addition theorem for matrix elements** — [`hasSum_matrixElement_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.hasSum_matrixElement_mul): for any representation on a Hilbert space, `D_{mn}(gh) = Σₖ D_{mk}(g) D_{kn}(h)`, and the series converges absolutely.
- **The unitarity relations** — [`isUnitary_iff_hasSum_matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.isUnitary_iff_hasSum_matrixElement): a representation is unitary exactly when the columns of its matrix in a Hilbert basis are orthonormal at every `g`.

### Notable definitions and infrastructure

- [`multiplierRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier/Rep.html#TauCeti.multiplierRep) is the `L²` realization of a multiplier formula. It is unique when it exists, and is the trivial representation when it does not. Building on the [representation law](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Multiplier.html#TauCeti.multiplierAction_law_iff) for multiplier cocycles, it reduces unitarity of a model to a pointwise identity between the multiplier and the Radon–Nikodym density.
- [`ContRepresentation.matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/MatrixCoefficient/HilbertBasis.html#ContRepresentation.matrixElement) is a plain function, so it applies to the strongly continuous models this roadmap needs, which are not norm-continuous.
- [`su11`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Basic.html#TauCeti.su11) gives `SU(1,1)` in coordinates. It comes with Euler angles that are [unique for positive boost](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Euler.html#TauCeti.SU11.bijOn_euler), the imaginary boost [`boostY`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/ImaginaryAngle.html#TauCeti.SU11.boostY) that links them to the `SU(2)` angles, and the [circle action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/CircleModel.html#TauCeti.SU11.circleAct) on which the principal series is built.

### Roadmap coverage

**Layer 0 is partial.** Section 0.1 has the group, Euler factorization, existence and uniqueness of Euler angles, the imaginary boost, and the conversion to `SU(2)` Euler angles. It still lacks the Haar measure `eulerHaar`, unimodularity and the brackets of `su(1,1)`. Nothing has landed for 0.2 (the `ax + b`, Heisenberg and oscillator groups) or 0.3 (motion groups).

**Layer 1 is partial.** Section 1.1 has the cocycle, the almost-everywhere properties, mutual absolute continuity and the upper half-plane example. Missing are the invariant measures on `G/K` and the disc, half-line and line examples. Section 1.2 has the law on all functions and on continuous functions, but not the smooth or polynomial versions. Section 1.3 has existence, uniqueness and the unitarity criterion. Strong continuity, the quasi-regular and left regular representations, and all of 1.4 are missing.

**Layer 2 is partial.** In 2.1, the right action on the circle, the Poisson density, the representation law and the cocycle property are in. The `L²` principal series, its unitarity range, adjoint, weights and the comparison with induced models are missing. Sections 2.2–2.6 are untouched.

**Layer 3 is partial.** Sections 3.1 and 3.2 are done apart from the comparison with SpecialFunctionsSU2MatrixElements. Section 3.3 is untouched.

**Layers 4 and 5 are untouched.**

## The frontier

- **The principal series on `L²` (2.1)** — `SU11.principalSeries` with continuous orbits, unitarity exactly when `Re τ = −1/2`, the Hermitian adjoint and the weights `T(k_α) e_m = e^{imα} e_m`. The Poisson density, the cocycle and the existence and unitarity theorems of 1.3 are now in place for it. Continuous orbits wait on the strong-continuity theorem of 1.3.
- **Strong continuity and the regular representations (1.3)** — continuity of orbits for jointly continuous unitary multipliers, which needs density of compactly supported continuous functions in `L²`. Then the quasi-regular representation `√ρ` and the identification of `multiplierRep μ 1` with the left regular representation.
- **Weights under a circle subgroup (3.3)** — the Hilbert-sum decomposition into weight spaces and the weight law of matrix elements. The general statements need only 3.1–3.2. The `SU(1,1)` Euler factorization also needs the `L²` principal series.
- **The rest of `SU(1,1)` in coordinates (0.1)** — the Haar measure `(8π²)⁻¹ sinh t dα dt dγ`, its right invariance, and the brackets of `su(1,1)`.
- **Gel'fand's criterion (5.1)** — the README says this needs only Mathlib's Haar measure and Layer 0, so it can start independently of the models.
