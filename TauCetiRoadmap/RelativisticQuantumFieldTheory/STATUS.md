<!--tauceti-status:v1 {"roadmap":"RelativisticQuantumFieldTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rest of §0.1 (rational case, dimensionful Hamiltonian and dilation comparison) and all of §0.2–§0.9","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"9dbab51ad6ac72bb0ac0dfcfef473fed510fa5a968943df34110b13e9d09ed8e","roadmap":"RelativisticQuantumFieldTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RelativisticQuantumFieldTheory

This file documents the status of the RelativisticQuantumFieldTheory roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the first report on this roadmap, and the only work it can confirm is the unit lattice of natural units, the first part of Layer 0 §0.1. No layer is complete. The causal Green operators, spinors, free fields, axiomatic frameworks, perturbation theory, renormalization and scattering layers (1–11) are not established here, so this report makes no claim about them either way.

### Named results

- **Natural units as a quotient** — after quotienting the mass, length and time exponents by the speed and action vectors (setting c = ℏ = 1), what remains is exactly the mass dimension a − b − c, [identifying the quotient with the coefficients](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.quotientEquiv); two dimensions coincide in natural units exactly when their [mass dimensions agree](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.quotient_mk_eq_mk_iff).
- **Speed, action and mass form a unit basis** — the three exponent vectors have [determinant one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.det_unitBasis), so every dimension has unique exponents in them, not just a rational combination.
- **Uniqueness of the reduced Compton wavelength** — a product ℏ^a m^b c^d with integer exponents has the dimension of a length only for the exponents of [ℏ/(mc)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.zpow_mul_zpow_mul_zpow_eq_div_of_eq_length), and then it equals ℏ/(mc).

### Notable definitions and infrastructure

- The [mass dimension](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.massDimension), defined as the mass coordinate in the speed-action-mass basis. It is the grading that later layers use for engineering dimensions and power counting.
- The [coordinatewise semilinear map](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/Map.html#LinearMap.compLeftSemilinear) and the induced [change of coefficients on the natural-unit quotients](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/DimensionalAnalysis/NaturalUnits.html#TauCeti.NaturalUnits.quotientMap). Because these commute with the identification, the construction moves between coefficient rings, which is what the roadmap's integer-to-rational comparison needs.

### Roadmap coverage

Layer 0 is partial. In §0.1, the integer unit lattice, its quotient, the determinant-one basis and the uniqueness of ℏ/(mc) are in place, over a general coefficient ring. Still missing from §0.1 are the explicit rational specialisation, the conversion of the relativistic energy relation, the dimensionful free Hamiltonian and its dilation comparison. Nothing for §0.2–§0.9 (test functions and distributions, one-variable primitives, the angular Fourier transform, Gaussian integration and the real-line boundary values) is established here. Layers 1–11 are unassessed: this report sees only one pull request and has no earlier reports to draw on.

## The frontier

- **The dimensionful free Hamiltonian** — define H_ℏ = −ℏ²Δ/(2m) on its self-adjoint domain and prove the dilation identity D_ℏ H_ℏ D_ℏ⁻¹ = H₀ as closed operators, with the matching identity for the evolution groups. This needs QuantumFoundations §8.1–§8.2 (coordinate-change unitaries and H₀ with its domain) and the Schrödinger carrier of §0.2.
- **The rational unit quotient** — specialise the quotient to ℚ coefficients and record compatibility with the integer quotient under ℤ → ℚ. The change-of-coefficients maps already in place should make this short. It is needed for half-integer engineering dimensions in Layer 6.
- **The relativistic energy relation** — convert E_p² = c²|p|² + m²c⁴ to natural units. This is a small remaining item of §0.1.
- **Test functions and distributions (§0.2)** — the continuous inclusion of compactly supported smooth tests into Schwartz space, the complex-linear extension of distributions to complex tests, and the sign convention for distributional derivatives. Most of the later analytic layers are built on these carriers.
- **The remaining Layer 0 carriers (§0.3–§0.9)** — one-variable primitives and point jets, the angular Fourier transform with Plancherel, finite-dimensional Gaussian integration, and the real-line boundary values. These are the carriers that Layer 1's Green operators and scalar distributions build on.
