<!--tauceti-status:v1 {"roadmap":"RelativisticQuantumFieldTheory","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 rational case, energy relation, Hamiltonian; §0.2 e^{1/x²}; §0.4 Hadamard/Schur; §0.5; §0.9 on LF tests and in the angular convention","state":"partial"},{"id":"Layer 1","remaining":"Klein–Gordon retarded and advanced Green operators and the flat hyperbolic Cauchy theory (§1.1–§1.2)","state":"untouched"},{"id":"Layer 2","remaining":"Lorentz-group extension and spinor bundles, rotation and boost lifts, C and T maps, Dirac adjoint, one-particle space","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.16 holomorphy, fourfold continuation and essential singularity; §5.14 W = log Z and effective action; graph combinatorics of §5.2–§5.13","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"708a5677b93f08c86ba15bd07c7715d989d4cb71cfed76dc1ee50644e0819766","roadmap":"RelativisticQuantumFieldTheory","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: RelativisticQuantumFieldTheory

This file documents the status of the RelativisticQuantumFieldTheory roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2 and 5 are partial. Layer 0 has natural units and the real-line boundary values on Schwartz tests, including their Fourier transforms. Layer 2 has the Dirac-matrix and Spin(3,1) conventions, and Layer 5 the asymptotic half of the quartic model. Nothing was found for causal Green operators, free fields, axiomatic models, Euclidean reconstruction, scattering, Shale implementability or spin 2.

### Named results

- **The Sokhotski–Plemelj formula**: as ε → 0⁺, the functions 1/(x ± iε) converge in 𝓢′(ℝ) to PV(1/x) ∓ iπδ ([`tendsto_toTemperedDistribution_inv_add_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.tendsto_toTemperedDistribution_inv_add_mul_I)).
- **The Fourier transforms of the boundary values**: in Mathlib's 2π-normalised transform, 𝓕(1/(x − i0)) = 2πi·1_{ξ<0}, 𝓕(1/(x + i0)) = −2πi·1_{ξ>0}, and hence 𝓕 PV(1/x) = −πi sign ξ ([`fourier_invSubI0`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue/Fourier.html#TemperedDistribution.fourier_invSubI0), [`fourier_principalValueInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue/Fourier.html#TemperedDistribution.fourier_principalValueInv)).
- **The quartic perturbation series is asymptotic but divergent**: on Re g ≥ 0 and for every source j, Z(j, g) differs from its first N terms by at most |g|^N/(24^N N!) ∫ φ^{4N} e^{−φ²/2 + Re(j)φ} dφ ([`norm_quarticIntegral_sub_sum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.norm_quarticIntegral_sub_sum_le)). At zero source the series has radius of convergence zero ([`not_summable_quarticCoefficient_zero_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.not_summable_quarticCoefficient_zero_mul_pow)).
- **Natural units as a quotient**: quotienting the mass, length and time exponents by the speed and action vectors leaves exactly the mass dimension a − b − c ([`quotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.quotientEquiv)).
- **Lorentz covariance of the Dirac matrices**: the matrices with {Γ^μ, Γ^ν} = 2η^{μν}, for η = diag(1, −1, −1, −1), transform as a vector under the Weyl action of Spin(3,1) ([`sum_smul_diracGamma_mul_diracWeyl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Dirac/Covariance.html#TauCeti.sum_smul_diracGamma_mul_diracWeyl)).

### Notable definitions and infrastructure

- The [principal value PV(1/x)](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.principalValueInv) is a tempered distribution, given by the odd-part integral. It and its boundary values feed §1.8, §6.5 and §6.8.
- The [quartic integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/QuarticIntegral.html#TauCeti.quarticIntegral) Z(j, g) = ∫ exp(−φ²/2 − gφ⁴/24 + jφ) dφ, with its perturbative coefficients, is what §5.14 and §5.16 are stated about.
- The [inclusion of test functions into Schwartz space](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TestFunction/Schwartz.html#TestFunction.toSchwartzMapCLM) and the [complex-linear extension of distributions](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/ComplexPairing.html#Distribution.complexPairing) supply the carriers of §0.2.

### Roadmap coverage

**Layer 0 is partial.**

- §0.1 has the integer lattice, the quotient and the uniqueness of ℏ/(mc). Not found: the rational case, the energy relation, and the dimensionful Hamiltonian.
- Most of §0.2 is present, but the e^{1/x²} nonextension example was not found.
- §0.9 is done on Schwartz tests: the limits, the [jump relation](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue.html#TemperedDistribution.invAddI0_sub_invSubI0), and the Fourier transforms with their inverses giving f₋ and f₊. The same module also holds the [transform of the Heaviside function](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/PrincipalValue/Fourier.html#TemperedDistribution.fourier_toLp_indicator_Ici). Not found:
  - the version on compactly supported tests;
  - the conversion to the angular convention F_p through the roadmap's normalisation adapter;
  - a separate statement of f₋ + f₊ = δ, which follows from the jump relation.
- Not found: the Schwartz Hadamard and Schur lemmas of §0.4, and the no-Lebesgue-measure theorem of §0.5.

**Layer 2 is partial.** The gamma convention, chirality, Spin(3,1) ≅ SL₂(ℂ) and covariance are in place; the rest of the layer was not found.

**Layer 5 is partial.** §5.16 has integrability exactly on Re g ≥ 0, the Gaussian value at g = 0, the asymptotic bound and radius zero, but not the continuation. Nothing was found for §5.14 or the graph combinatorics of §5.2–§5.13.

**Layers 1, 3, 4, 7, 8, 10 and 11 are untouched.** The only retarded operators in the tree are Schrödinger and wave estimates, not the Klein–Gordon causal Green operators of §1.1.

**Layers 6 and 9 are unassessed.** Their targets have not been checked one by one.

## The frontier

- **The angular form of the §0.9 transforms**: restate F_p B₋ = 2πi·1_{p<0} and its partners for the roadmap's angular transform through its single normalisation adapter, and record f₋ + f₊ = δ. The Mathlib-normalised versions are already proved.
- **Boundary values on compactly supported tests (§0.9)**: the same limits on the LF test space, in the compact-convergence dual topology. This needs that topology from ComplexKahlerGeometry K5a.
- **The quartic continuation (§5.16)**: joint continuity of Z, holomorphy for Re g > 0, and entire dependence on j. Then the rotated integral on the fourfold cover g = ζ⁴, with monodromy of order four, and the proof that ζ = 0 is an essential singularity.
- **W = log Z and the one-loop effective action (§5.14)**: connected graphs, the Legendre relation, and W and Γ to first order in λ, including the mass correction −λφ²/4.
- **Klein–Gordon causal Green operators (§1.1–§1.2)**: existence and uniqueness of the retarded and advanced solutions, stated in `Suggested.lean` as `existsUnique_retardedSolution` and `existsUnique_advancedSolution`.
