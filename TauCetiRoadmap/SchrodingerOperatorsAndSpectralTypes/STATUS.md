<!--tauceti-status:v1 {"roadmap":"SchrodingerOperatorsAndSpectralTypes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reduced restrictions (1.3), sc and pp spectra, essential closure, min-max, wave operators, Pearson and Kato-Rosenblum","state":"partial"},{"id":"Layer 2","remaining":"variational formula for the bottom of the spectrum over the form domain of the closed form (2.1)","state":"partial"},{"id":"Layer 3","remaining":"maximal operator, Sobolev spaces and Friedrichs Laplacian, Gaffney essential self-adjointness, compact manifolds, potentials, cusp ends (3.3-3.11)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2e8262a5ee67af459d13908cb6191a324c377ab37ce582d8781a26b5d21755ac","roadmap":"SchrodingerOperatorsAndSpectralTypes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SchrodingerOperatorsAndSpectralTypes

This file documents the status of the SchrodingerOperatorsAndSpectralTypes roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the semibounded perturbation theory, is complete apart from the form-domain version of the variational formula. Layer 1 has the type decomposition of spectral measures and the absolutely continuous half of the spectral parts. Layer 3 has reached the initial Laplacian on test functions. Layer 4 and the deeper parts of Layer 1 (min–max, wave operators, Kato–Rosenblum) have not begun.

### Named results

- **The spectral types realise the Lebesgue decomposition.** For a vector split into absolutely continuous, singular continuous and pure point components, the three spectral measures are exactly the absolutely continuous part, the singular continuous part and the atomic part of the vector's spectral measure ([`withDensity_rnDeriv_diag_of_spectralType`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ProjValMeasure/SpectralType.html#TauCeti.ProjValMeasure.withDensity_rnDeriv_diag_of_spectralType), with its singular continuous and atomic companions).
- **The interval criterion for the absolutely continuous spectrum.** For `a < b`, `[a, b] ⊆ σ_ac` exactly when every nonempty open subset of `(a, b)` carries absolutely continuous mass of some vector. No maximal spectral vector or separability is assumed ([`Icc_subset_acSpectrum_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ProjValMeasure/AcSpectrum.html#TauCeti.ProjValMeasure.Icc_subset_acSpectrum_iff)).
- **The variational characterisation of the bottom of the spectrum.** For a semibounded self-adjoint operator on a nonzero space, `λ₀(A)` is the infimum of the Rayleigh quotient over the unit vectors of any core ([`isGLB_spectralBottom_of_hasCore`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/Bottom.html#IsSelfAdjoint.isGLB_spectralBottom_of_hasCore)).
- **The Kato–Rellich lower bound.** A symmetric perturbation with relative bound `b < 1` shifts the bottom of the spectrum down by at most `max(a/(1 − b), a + b|γ|)` ([`sub_max_le_spectralBottom_add_of_isRelativelyBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/Bottom.html#IsSelfAdjoint.sub_max_le_spectralBottom_add_of_isRelativelyBounded)), and every core of `A` remains a core of `A + V` ([`hasCore_add_of_isRelativelyBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/KatoRellich.html#IsSelfAdjoint.hasCore_add_of_isRelativelyBounded)).
- **Green's formula for the complex Laplacian.** On a manifold without boundary, `∫ conj(v) Δu = ∫ ⟨dv, du⟩_g` when one of the two functions has compact support ([`integral_conj_mul_complexNegLaplacian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Laplacian/Complex/Basic.html#TauCeti.Manifold.integral_conj_mul_complexNegLaplacian)).

### Notable definitions and infrastructure

- **The absolutely continuous spectrum of a projection-valued measure** ([`acSpectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ProjValMeasure/AcSpectrum.html#TauCeti.ProjValMeasure.acSpectrum)) is taken relative to a reference measure. This lets the results on its closedness, perfectness, emptiness and single-vector witnesses apply to any normalized measure, not only to `P_A`.
- **The bottom of the spectrum** ([`spectralBottom`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/Bottom.html#LinearPMap.spectralBottom)), with the nonemptiness of the spectrum of a self-adjoint operator on a nonzero space. Every later lower bound in Layers 2–4 is stated through it.
- **The initial Laplacian** ([`initialNegLaplacian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Laplacian/Initial/Basic.html#TauCeti.Manifold.initialNegLaplacian)) is `Δ` on the `L²` classes of test functions. It is densely defined, because [test functions are dense in `L²`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TestFunction/L2.html#TauCeti.LieTestFunction.denseRange_toL2), and it is symmetric, nonnegative and closable. It commutes with conjugation and with isometries. It is the starting point for the minimal and maximal operators and for essential self-adjointness.

### Roadmap coverage

**Layer 1 is partial.**
- 1.2 is done.
- In 1.1, spectral orthogonality is established. The restriction, bounded-calculus and unitary-transport laws are not established in these reports.
- In 1.4 and 1.5, the absolutely continuous parts are done. That covers closedness, perfectness, emptiness, single-vector witnesses, the interval criterion and its open-set disjointness form. The singular continuous and pure point spectra, essential closures and maximal spectral vectors are missing.
- 1.3 and 1.6–1.9 are untouched.

**Layer 2 is done except one clause of 2.1:** the infimum over the form domain of the closed form.

**Layer 3 is done through 3.2.** Extension by zero from open subsets is not seen. 3.3–3.11 are untouched.

**Layer 4 is untouched.**

## The frontier

- **The reduced restriction (1.3).** Show that the compression of `P_A` to a commuting closed subspace is the spectral measure of the reduced restriction. This is needed to define `σ_ac(A)`, `σ_sc(A)`, `σ_pp(A)` as spectra of `A_ac`, `A_sc`, `A_pp` and match them with the measure-level spectra. It needs SelfAdjointSpectralTheory's reduction and uniqueness results (SA-C12–SA-C19, SA-E44).
- **The rest of the spectral parts (1.4).** The singular continuous and pure point analogues of the `acSpectrum` results, the essential closure `{h > 0}^ess`, and maximal spectral vectors on separable spaces.
- **The maximal Laplacian (3.3).** Prove `Δ₀† = Δ_max` with local `H²` regularity. It needs ComplexKahlerGeometry K5a's distributions and interior regularity. The Sobolev spaces and Friedrichs Laplacian (3.4), Gaffney cutoffs (3.5) and essential self-adjointness on complete manifolds (3.6) follow from it.
- **The form-domain variational formula (2.1).** The one open clause of Layer 2. It needs UnboundedOperators UO-D06's closed form.
- **The min–max principle (1.6) and Layer 4.** Min–max needs the essential spectrum from UnboundedOperators. Layer 4 starts from QuantumFoundations' free Laplacian on `H²(ℝ^d)`.
