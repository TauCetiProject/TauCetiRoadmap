<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"associated Legendre and spherical-function readings (1.3); the 2ℓ+1-dimensional invariant subspace and SU(2) formula (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the boundedness range of P_τ (2.1); the discrete series in the Bergman model (2.2)","state":"partial"},{"id":"Layer 3","remaining":"the multiplication formulas and the product formula with the triangle kernel (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the reading of the ladder relations as Legendre contiguous relations, which waits on 1.3","state":"partial"},{"id":"Layer 5","remaining":"the Mehler–Fock transforms of order 0 and m (5.2–5.3), blocked on the Plancherel theorem for SL(2, ℝ)","state":"partial"}],"readme_sha":"905a985a9afc81e4273e83406de2aba979e7ee21796a01e6eaf1a4e6ad8bca9d","roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SpecialFunctionsSU11MatrixElements

This file documents the status of the SpecialFunctionsSU11MatrixElements roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The function 𝔓^τ_{mn}(cosh t) is now identified with the matrix elements of the principal series. Its hypergeometric and Jacobi forms, its symmetries, the generating functions, the recurrences and the addition theorem are all proved, and so are the unitarity relations of the principal and complementary series. Several pieces are only partial: the associated Legendre and spherical-function readings, the SU(2) side of integral degree, the boundedness range and the multiplication formulas. The discrete series and the Mehler–Fock transform have not begun.

### Named results

- **The addition theorem** — if b_{t₁} g(φ, t₂, 0) = g(α, t, γ), then Σ_k 𝔓^τ_{m'k}(cosh t₁) e^{ikφ} 𝔓^τ_{km}(cosh t₂) = e^{i(m'α + mγ)} 𝔓^τ_{m'm}(cosh t) for every complex τ. The Legendre addition theorem and the inverse matrix are its special cases ([`SU11.hasSum_boostMatrixElement_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/AdditionTheorem.html#TauCeti.SU11.hasSum_boostMatrixElement_addition)).
- **The principal-series matrix elements** — in the circle model, D_{m'm}(g(α, t, γ)) = e^{i(m'α + mγ)} 𝔓^τ_{m'm}(cosh t). This makes 𝔓 a representation-theoretic object ([`SU11.principalSeries_matrixElement_euler_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/MatrixElement.html#TauCeti.SU11.principalSeries_matrixElement_euler_eq)).
- **Unitarity of the principal series** — on Re τ = −1/2, the squared moduli along a row and along a column both sum to 1. The row sum is Parseval on the circle, and the column sum reduces to it by the reflection of the degree ([`SU11.hasSum_norm_sq_boostMatrixElement_row`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_row), [`SU11.hasSum_norm_sq_boostMatrixElement_column`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_column)).
- **Unitarity of the complementary series** — for −1 < τ < 0 and integer n, Σ_k w(k)/w(n) · |𝔓^τ_{kn}(cosh t)|² = 1. A weighted bound |𝔓| ≤ (w(n)/w(m))^{1/2} follows ([`SU11.hasSum_complementarySeries_weighted_norm_sq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Complementary/Unitarity.html#TauCeti.SU11.hasSum_complementarySeries_weighted_norm_sq)).
- **The Jacobi form** — when τ − m = j is a natural number and m = n + k, 𝔓^τ_{mn}(cosh t) = sinh^k(t/2) cosh^{2n+k}(t/2) P_j^{(k, 2n+k)}(cosh t). This is the terminating case of the [tanh² form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Hypergeometric.html#TauCeti.SU11.boostMatrixElement_eq_hypergeometric) ([`SU11.boostMatrixElement_eq_jacobi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Jacobi/Polynomial.html#TauCeti.SU11.boostMatrixElement_eq_jacobi)).

### Notable definitions and infrastructure

- **The matrix element 𝔓^τ_{mn}(cosh t)** ([`SU11.boostMatrixElement`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostMatrixElement)) is defined as a circle integral with no junk values and is entire in τ. Its values are Fourier coefficients of the integrand, which is what lets Parseval and Fourier series do most of Layers 2–4.
- **The principal series on L² of the circle** ([`SU11.principalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/PrincipalSeries.html#TauCeti.SU11.principalSeries)) exists for every complex τ. Through it the addition theorem and the matrix elements on the parabolic and second hyperbolic subgroups are read off from the group law.
- **The complementary weights** ([`complementaryWeight`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Complementary/Weight.html#TauCeti.complementaryWeight)) are w(n) = Γ(τ − n + 1)/Γ(−τ − n). They express the reflection τ ↦ −τ − 1 as a diagonal rescaling, which turns the principal-series argument into the complementary one.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: 1.1, 1.2 and 1.4. The principal-series identification, which earlier reports listed as open, is in the tree.
  - Of 1.3 only Laplace's integral is done. The comparison of the first column with P^{−m}_τ and the spherical-function readings are not.
  - Of 1.5 the vanishing and the Jacobi form are done. The (2ℓ + 1)-dimensional invariant subspace and the SU(2) formula are not.
- **Layer 2 is partial.** 2.1 is done except the boundedness range. The discrete series (2.2) is untouched.
- **Layer 3 is partial.** 3.1 and 3.3 are done, and the multiplication formulas of 3.2 are not.
- **Layer 4 is done except one reading.** Every recurrence and the equation in z are proved. Their reading as Legendre contiguous relations waits on 1.3.
- **Layer 5 is partial.** 5.1 is done. The Mehler–Fock transforms (5.2–5.3) are untouched.

## The frontier

- **Multiplication formulas (3.2)**: the addition theorem is in place. Integrating its Legendre case against e^{−ikφ} gives the Fourier-coefficient form, and the substitution cosh s = x(φ) gives the product formula with the triangle kernel.
- **Associated Legendre functions (1.3)**: compare 𝔓^τ_{m0} with P^{−m}_τ through the −sinh² form. SpecialFunctionsLegendre's [`associatedLegendreP`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/FirstKind.html#Complex.associatedLegendreP) is now in the tree, so the earlier blocker is gone. This would also give the contiguous-relation reading of 4.1.
- **The rest of 1.5**: the invariant subspace of dimension 2ℓ + 1 and the SU(2) formula through the continuation β = it of the d-functions. Wigner's small d-functions exist in the tree's SU(2) material.
- **The discrete series (2.2)**: weighted Bergman spaces are in the tree, but no discrete-series action or its matrix elements were found.
- **Boundedness range and Mehler–Fock (2.1, 5.2–5.3)**: the boundedness range needs the behaviour of P_τ at infinity. The Mehler–Fock transform needs NoncompactQuantumSymmetry M4.P's Plancherel theorem for SL(2, ℝ), and that was not found in the tree.
