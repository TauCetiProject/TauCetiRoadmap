<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spherical-function readings of 1.3 and the SU(2) formula of 1.5","state":"partial"},{"id":"Layer 2","remaining":"the discrete series in the Bergman model (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the reading of the ladder relations at n = 0 as contiguous relations of P^{−m}_τ","state":"partial"},{"id":"Layer 5","remaining":"the Mehler–Fock transforms of order 0 and m (5.2–5.3), blocked on the Plancherel theorem for SL(2, ℝ)","state":"partial"}],"readme_sha":"905a985a9afc81e4273e83406de2aba979e7ee21796a01e6eaf1a4e6ad8bca9d","roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SpecialFunctionsSU11MatrixElements

This file documents the status of the SpecialFunctionsSU11MatrixElements roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analysis of 𝔓^τ_{mn}(cosh t) through Layers 1–4 is nearly complete. It covers the identification with the principal series, the hypergeometric, Legendre and Jacobi forms, the symmetries, the unitarity of the principal and complementary series, and the addition and multiplication theorems with the product formula. The recurrences are proved as well. Partial: the spherical-function readings, the SU(2) formula at integral degree, and the Legendre reading of the ladder relations. Not begun: the discrete-series matrix elements and the Mehler–Fock transforms.

### Named results

- **The addition theorem** — for every complex τ, if b_{t₁} g(φ, t₂, 0) = g(α, t, γ), then Σ_k 𝔓^τ_{m'k}(cosh t₁) e^{ikφ} 𝔓^τ_{km}(cosh t₂) = e^{i(m'α + mγ)} 𝔓^τ_{m'm}(cosh t). The Legendre addition theorem and the inverse matrix are special cases ([`SU11.hasSum_boostMatrixElement_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/AdditionTheorem.html#TauCeti.SU11.hasSum_boostMatrixElement_addition)).
- **The product formula with the triangle kernel** — P_τ(cosh t₁) P_τ(cosh t₂) = π⁻¹ ∫_{|t₁−t₂|}^{t₁+t₂} P_τ(cosh s) sinh s Δ(s)^{−1/2} ds. It is derived from the Fourier-coefficient form of the multiplication formula by substituting cosh s = x(φ) ([`SU11.boostMatrixElement_product_kernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/MultiplicationFormula.html#TauCeti.SU11.boostMatrixElement_product_kernel)).
- **The principal-series matrix elements** — in the circle model, D_{m'm}(g(α, t, γ)) = e^{i(m'α + mγ)} 𝔓^τ_{m'm}(cosh t). This makes 𝔓 a representation-theoretic object ([`SU11.principalSeries_matrixElement_euler_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/MatrixElement/Basic.html#TauCeti.SU11.principalSeries_matrixElement_euler_eq)).
- **Unitarity of the principal series** — on Re τ = −1/2 the squared moduli along a row and along a column each sum to 1. The complementary series has the weighted analogue ([`SU11.hasSum_norm_sq_boostMatrixElement_row`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_row), [`SU11.hasSum_complementarySeries_weighted_norm_sq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Complementary/Unitarity.html#TauCeti.SU11.hasSum_complementarySeries_weighted_norm_sq)).
- **The first column as associated Legendre functions** — 𝔓^τ_{m0}(cosh t)/Γ(τ + 1) = P^{−m}_τ(cosh t)/Γ(τ − m + 1), with reciprocal Gamma functions so that the identity also holds at the poles. At m = 0, 𝔓^τ_{00} is the Legendre function P_τ ([`SU11.boostMatrixElement_mul_inv_Gamma_eq_associatedLegendreP_mul_inv_Gamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/AssociatedLegendre.html#TauCeti.SU11.boostMatrixElement_mul_inv_Gamma_eq_associatedLegendreP_mul_inv_Gamma)).

### Notable definitions and infrastructure

- **The matrix element 𝔓^τ_{mn}(cosh t)** ([`SU11.boostMatrixElement`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostMatrixElement)) is a circle integral with no junk values and is entire in τ. Its values are Fourier coefficients, so Parseval and Fourier series carry most of Layers 2–4.
- **The principal series on L² of the circle** ([`SU11.principalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/PrincipalSeries.html#TauCeti.SU11.principalSeries)) is defined for every complex τ. The addition theorem, the multiplication formulas and the matrix elements on the other one-parameter subgroups are all read off from it.
- **The finite principal series** ([`SU11.finitePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/FiniteDimensional.html#TauCeti.SU11.finitePrincipalSeries)) is the (N + 1)-dimensional subrepresentation of the principal series of degree N/2 on the weights |m| ≤ N/2. It is the object on which the SU(2) comparison of 1.5 would be stated.

### Roadmap coverage

- **Layer 3 is done.** The addition theorem (3.1) is proved, and so are the generating functions and the degree identities (3.3). The multiplication formulas of 3.2 are proved in Fourier-coefficient, mean-value, general-weight and triangle-kernel forms.
- **Layer 1 is partial.** 1.1, 1.2 and 1.4 are done.
  - Of 1.3, Laplace's integral and both Legendre identifications are done. The zonal and associated spherical-function readings are not: the [Gel'fand pair](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/GelfandPair.html#TauCeti.SU11.isGelfandPair_diagonalSubgroup) is in the tree, but no statement that 𝔓^τ_{00} is its spherical function was found.
  - Of 1.5, the vanishing, the Jacobi form and the invariant subspace of dimension 2ℓ + 1 are done. The SU(2) formula is not.
- **Layer 2 is partial.** 2.1 is done, now including the boundedness range. The discrete series of 2.2 is untouched.
- **Layer 4 is done except one reading.** All recurrences and the equation in z are proved. Their reading as contiguous relations of P^{−m}_τ is not.
- **Layer 5 is partial.** 5.1 is done, and the Mehler–Fock transforms (5.2–5.3) are untouched.

## The frontier

- **Legendre contiguous relations (4.1)**: the ladder relations at n = 0 combined with the first-column identification should give the contiguous relations of P^{−m}_τ. Both ingredients are now in the tree.
- **Spherical functions (1.3)**: show that g ↦ 𝔓^τ_{00}(cosh t) is the spherical function of the principal series τ 0 for (SU(1,1), K), and that e^{imα} 𝔓^τ_{m0} are its associated spherical functions. The Gel'fand pair is available.
- **The SU(2) formula (1.5)**: on the finite principal series, compare 𝔓^ℓ_{m'm}(cosh t) with the d-functions d^ℓ_{m'm}(it). This needs the SU(2) roadmap's finite sum for d^ℓ.
- **The discrete series (2.2)**: the [discrete-series action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/DiscreteSeries.html#TauCeti.SU11.discreteAction) on weighted Bergman spaces is in the tree. Its matrix elements are not: the identification with 𝔓^{−k/2}, the generating function, unitarity and the Jacobi form all remain.
- **Mehler–Fock transforms (5.2–5.3)**: these need NoncompactQuantumSymmetry M4.P's Plancherel theorem for SL(2, ℝ), which was not found in the tree.
