<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"principal-series identification (1.1), associated Legendre and spherical functions (1.3), invariant subspace, SU(2) and Jacobi-polynomial forms (1.5)","state":"partial"},{"id":"Layer 2","remaining":"column relation, complementary series and boundedness range (2.1); the discrete series (2.2)","state":"partial"},{"id":"Layer 3","remaining":"the addition theorem (3.1) and the multiplication formulas with the triangle kernel (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the reading of the ladder relations as Legendre contiguous relations, which waits on 1.3","state":"partial"},{"id":"Layer 5","remaining":"matrix elements on the parabolic and second hyperbolic subgroups (5.1); the Mehler–Fock transforms (5.2–5.3)","state":"partial"}],"readme_sha":"905a985a9afc81e4273e83406de2aba979e7ee21796a01e6eaf1a4e6ad8bca9d","roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: SpecialFunctionsSU11MatrixElements

This file documents the status of the SpecialFunctionsSU11MatrixElements roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that follows from the circle integral for 𝔓^τ_{mn}(cosh t) is now largely in place. That covers the hypergeometric forms, all the symmetries of 1.4, the generating functions and the convolution in the degree, and every recurrence and the second-order equation of Layer 4. The identification with the matrix elements of the principal series is still missing, and it gates most of what remains. The addition theorem, the discrete series and the Mehler–Fock transform have not begun.

### Named results

- **The tanh² form**: for m = n + k with k natural, 𝔓^τ_{mn}(cosh t) is (τ − m + 1)_k / k! · cosh^{2τ}(t/2) tanh^k(t/2) times F(−τ − n, −τ + m; k + 1; tanh²(t/2)). The −sinh² form also exists, written as a [Jacobi function](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/JacobiFunction.html#TauCeti.SU11.boostMatrixElement_eq_jacobiFunction) of argument t/2 ([`SU11.boostMatrixElement_eq_hypergeometric`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Hypergeometric.html#TauCeti.SU11.boostMatrixElement_eq_hypergeometric)).
- **Transposition and reflection of the degree**: 𝔓^τ_{mn} and 𝔓^τ_{nm}, and 𝔓^τ and 𝔓^{−τ−1}, are related through reciprocal Gamma factors, so both identities hold for every complex τ, including at the poles. ([`SU11.boostMatrixElement_swap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Symmetry.html#TauCeti.SU11.boostMatrixElement_swap), [`SU11.boostMatrixElement_reflect`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Symmetry.html#TauCeti.SU11.boostMatrixElement_reflect)).
- **The generating function and the convolution in the degree**: a row sums to A_t(θ)^{τ+n} A_t(−θ)^{τ−n}, and 𝔓^{τ₁+τ₂} is the convolution of 𝔓^{τ₁} and 𝔓^{τ₂} ([`SU11.hasSum_boostMatrixElement_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/GeneratingFunction.html#TauCeti.SU11.hasSum_boostMatrixElement_fourier), [`SU11.hasSum_boostMatrixElement_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/GeneratingFunction.html#TauCeti.SU11.hasSum_boostMatrixElement_degree)).
- **The unitarity relation for the rows of the principal series**: on Re τ = −1/2, Σ_k |𝔓^τ_{n+k,n}(cosh t)|² = 1. This is Parseval on the circle, and it gives the [bound |𝔓| ≤ 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.norm_boostMatrixElement_le_one) ([`SU11.hasSum_norm_sq_boostMatrixElement_row`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_row)).
- **The equation in z = cosh t**: (z² − 1) w″ + 2z w′ − (m² + n² − 2mnz)/(z² − 1) · w = τ(τ + 1) w. At m = n = 0 this is [Legendre's equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/DifferentialEquation.html#TauCeti.SU11.boostMatrixElement_zero_zero_arcosh_ode). ([`SU11.boostMatrixElement_arcosh_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/DifferentialEquation.html#TauCeti.SU11.boostMatrixElement_arcosh_ode)).

### Notable definitions and infrastructure

- **The matrix element 𝔓^τ_{mn}(cosh t)** ([`SU11.boostMatrixElement`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostMatrixElement)) is a circle integral with no junk values. It is entire in τ, and its values are the [Fourier coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.fourierCoeffOn_boostFactor_cpow_mul) of its integrand; Layers 2–4 rest on that.
- **The base A_t(θ) = cosh(t/2) + sinh(t/2) e^{iθ}** ([`SU11.boostFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostFactor)) has positive real part, so its principal powers are smooth and multiply.
- **The parabolic elements** ([`SU11.parabolic`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Parabolic.html#TauCeti.SU11.parabolic)) form a one-parameter subgroup and are [written in Euler angles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU11/Parabolic.html#TauCeti.SU11.parabolic_eq_euler).

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: 1.2 and 1.4. Also done are Laplace's integral and the analytic properties of 1.1.
  - Of 1.5, only the vanishing is done.
  - Open: the principal-series identification (1.1), and the associated Legendre and spherical-function readings (1.3). The comparison with SpecialFunctionsLegendre's P_τ is also open: the tree has only Legendre polynomials.
  - Also open: the invariant subspace, the SU(2) formula and the Jacobi-polynomial form of 1.5.
- **Layer 2 is partial.** The row relation and the bound are proved. The column relation, the complementary series, the boundedness range and 2.2 are not.
- **Layer 3 is partial.** 3.3 is done. The addition theorem (3.1) and the multiplication formulas (3.2) are untouched.
- **Layer 4 is done except for one reading.** The derivatives, ladder relations, recurrences and equation in z are all proved. Their reading as Legendre contiguous relations, which waits on 1.3, is not.
- **Layer 5 is partial.** Of 5.1, the parabolic subgroup and its Euler angles are done. The matrix elements on it and on the second hyperbolic subgroup are not. The Mehler–Fock transforms (5.2–5.3) are untouched.

## The frontier

- **Principal-series identification (1.1)**: show that the circle-model matrix element of `principalSeries τ e` at g(α, t, γ) is the Euler phase times 𝔓^τ_{m'm}(cosh t). The circle model is in the tree, but no Euler factorization of its matrix elements was found. This step gates 1.3's spherical functions, 2.2, 3.1 and the matrix elements of 5.1.
- **Column unitarity (2.1)**: transposition is now proved, so off the poles |𝔓^τ_{n,n+k}| = |𝔓^τ_{n+k,n}| on Re τ = −1/2. That reduces the column sum to the row sum, with continuity in τ handling the poles. The complementary series and the boundedness range remain after that.
- **The rest of integral degree (1.5)**: the (2ℓ + 1)-dimensional invariant subspace, the SU(2) formula, and the Jacobi-polynomial form, which is the terminating tanh² form.
- **Associated Legendre functions (1.3)**: compare the first column with SpecialFunctionsLegendre's P^{−m}_τ. This needs that roadmap's functions of general degree, which were not found in the tree. Once done, it also gives the Legendre-contiguous reading of 4.1.
- **Mehler–Fock transform (5.2–5.3)**: the equation in z that the decay argument uses is now available. What still blocks Parseval and inversion is NoncompactQuantumSymmetry M4.P's Plancherel theorem, together with 1.3 and the column relation of 2.1.
