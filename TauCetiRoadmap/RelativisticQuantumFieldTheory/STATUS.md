<!--tauceti-status:v1 {"roadmap":"RelativisticQuantumFieldTheory","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 rational case, energy relation, Hamiltonian; §0.4 Hadamard/Schur; §0.5; Fourier transforms and LF-test version of 1/(x±i0) in §0.9","state":"partial"},{"id":"Layer 1","remaining":"Klein–Gordon retarded and advanced Green operators and the flat hyperbolic Cauchy theory (§1.1–§1.2)","state":"untouched"},{"id":"Layer 2","remaining":"Lorentz-group extension and spinor bundles, rotation and boost lifts, C and T maps, Dirac adjoint, one-particle space","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.16 holomorphy, fourfold continuation and essential singularity; §5.14 W = log Z and effective action; graph combinatorics of §5.2–§5.13","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"708a5677b93f08c86ba15bd07c7715d989d4cb71cfed76dc1ee50644e0819766","roadmap":"RelativisticQuantumFieldTheory","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: RelativisticQuantumFieldTheory

This file documents the status of the RelativisticQuantumFieldTheory roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three pieces are in place. In Layer 0 these are the natural-units lattice of §0.1 and the real-line boundary values of §0.9 on Schwartz space. Layer 2 has the Dirac-matrix and Spin(3,1) conventions. Layer 5 now has the asymptotic half of the zero-dimensional quartic model. Searches of the tree find nothing for the causal Green operators, free fields, axiomatic frameworks, Euclidean reconstruction, scattering, Shale implementability or the spin-2 field.

### Named results

- **The Sokhotski–Plemelj formula** — as ε → 0⁺ the functions 1/(x ± iε) converge in 𝓢′(ℝ) to PV(1/x) ∓ iπδ ([`tendsto_toTemperedDistribution_inv_add_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.tendsto_toTemperedDistribution_inv_add_mul_I)).
- **Asymptotic perturbation theory for the quartic integral** — on the closed half-plane Re g ≥ 0 and for every source j, Z(j, g) differs from the first N terms of its perturbation series by at most |g|^N/(24^N N!) ∫ φ^{4N} e^{−φ²/2 + Re(j)φ} dφ ([`norm_quarticIntegral_sub_sum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.norm_quarticIntegral_sub_sum_le)).
- **Divergence of the quartic perturbation series** — at zero source the series Σ aₙ(0) gⁿ is not summable for any nonzero g, so it has radius of convergence zero ([`not_summable_quarticCoefficient_zero_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.not_summable_quarticCoefficient_zero_mul_pow)).
- **Natural units as a quotient** — quotienting the mass, length and time exponents by the speed and action vectors leaves exactly the mass dimension a − b − c ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.quotientEquiv)).
- **Lorentz covariance of the Dirac matrices** — the matrices satisfying {Γ^μ, Γ^ν} = 2η^{μν} for η = diag(1, −1, −1, −1) transform as a vector under the Weyl action of Spin(3,1) ([`sum_smul_diracGamma_mul_diracWeyl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Dirac/Covariance.html#TauCeti.sum_smul_diracGamma_mul_diracWeyl)).

### Notable definitions and infrastructure

- The [principal value PV(1/x)](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.principalValueInv), a tempered distribution given by the odd-part integral. It and its boundary values are the one-variable inputs for §1.8 and for the product checks of §6.5 and §6.8.
- The [quartic integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.quarticIntegral) Z(j, g) = ∫ exp(−φ²/2 − gφ⁴/24 + jφ) dφ, together with its [perturbative coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.quarticCoefficient). The continuation of §5.16 and the computations of §5.14 are stated about these.
- The [inclusion of test functions into Schwartz space](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TestFunction/Schwartz.html#TestFunction.toSchwartzMapCLM) and the [complex-linear extension of distributions](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/ComplexPairing.html#Distribution.complexPairing). They supply the carriers of §0.2.

### Roadmap coverage

**Layer 0 is partial.**

- §0.1 has the integer lattice, the quotient, the unit basis and the uniqueness of the Compton wavelength ℏ/(mc). Not found: the explicit rational case, the energy relation, the dimensionful Hamiltonian and its dilation comparison.
- Most of §0.2 is present, but the e^{1/x²} nonextension example was not found.
- §0.9 is done on Schwartz tests, including the [jump relation](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.invAddI0_sub_invSubI0) 1/(x + i0) − 1/(x − i0) = −2πiδ. Not found: the version on compactly supported tests, and the Fourier transforms of the boundary values.
- Not found: the Schwartz Hadamard and Schur lemmas of §0.4, and the no-Lebesgue-measure theorem of §0.5.

**Layer 2 is partial.** The gamma convention, chirality, Spin(3,1) ≅ SL₂(ℂ) and covariance are in place. Nothing was found for the Lorentz-group extension, spinor bundles, rotation and boost lifts, the Dirac adjoint or the one-particle space.

**Layer 5 is partial.** In §5.16, integrability exactly on Re g ≥ 0, the Gaussian value at g = 0, the asymptotic remainder bound and radius zero are proved. The analytic continuation is not. Searches found nothing for §5.14's W = log Z and effective action, nor for the graph combinatorics and Hopf algebras of §5.2–§5.13.

**Layers 1, 3, 4, 7, 8, 10 and 11 are untouched.**

**Layers 6 and 9 are unassessed.** Their own targets have not been checked one by one.

## The frontier

- **The quartic continuation (§5.16)** — what remains:
  - joint continuity of Z, holomorphy for Re g > 0 and entire dependence on j;
  - the rotated integral F(ζ, j) on the fourfold cover g = ζ⁴, with order-four monodromy;
  - the proof that ζ = 0 is an essential singularity.

  `Suggested.lean` states the continuation as `quarticContinuation_continuation`.
- **W = log Z and the one-loop effective action (§5.14)** — selection of connected graphs, the Legendre relation, and the expansions of W and Γ to first order in λ, including the mass correction −λφ²/4.
- **Fourier transforms of the boundary values (§0.9)** — F_p(1/(x − i0)) = 2πi·1_{p<0} and its partner, f₋ + f₊ = δ, converted to Mathlib's 2π-normalised transform.
- **Boundary values on compactly supported tests (§0.9)** — the same limits on the LF test space, in the compact-convergence dual topology.
- **Klein–Gordon causal Green operators (§1.1–§1.2)** — existence and uniqueness of retarded and advanced solutions, stated in `Suggested.lean` as `existsUnique_retardedSolution` and `existsUnique_advancedSolution`.
