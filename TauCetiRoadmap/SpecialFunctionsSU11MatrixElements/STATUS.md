<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"principal-series identification (1.1), hypergeometric forms (1.2), associated Legendre (1.3), transposition and reflection (1.4), integral degree (1.5)","state":"partial"},{"id":"Layer 2","remaining":"column unitarity, the complementary series and the boundedness range (2.1); the discrete series (2.2)","state":"partial"},{"id":"Layer 3","remaining":"the addition theorem (3.1) and the multiplication formulas with the triangle kernel (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the second-order equation in z = cosh t (4.2) and the reading as Legendre contiguous relations","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7e4aba4a04637e0288e53336060e3d8a8807eca552161a9afb59aae29df82182","roadmap":"SpecialFunctionsSU11MatrixElements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsSU11MatrixElements

This file documents the status of the SpecialFunctionsSU11MatrixElements roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The function 𝔓^τ_{mn}(cosh t) is defined, and everything that follows from its circle integral alone is largely in place: the generating functions and the convolution in the degree (3.3) are done, and so are the derivatives, ladder relations and three-term recurrences (4.1–4.2). Two things everything else rests on have not started: the identification with principal-series matrix elements and the hypergeometric forms. So the addition theorem, the discrete series and the Mehler–Fock transform are untouched.

### Named results

- **The generating function**: for real n, t, θ, Σ_k 𝔓^τ_{n+k,n}(cosh t) e^{−ikθ} = A_t(θ)^{τ+n} A_t(−θ)^{τ−n}. The row sums e^{±τt} and the first-column sums cosh^τ t are its values at θ = 0, π, ∓π/2 ([`SU11.hasSum_boostMatrixElement_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/GeneratingFunction.html#TauCeti.SU11.hasSum_boostMatrixElement_fourier)).
- **The convolution in the degree**: 𝔓^{τ₁+τ₂} is the convolution over the first index of 𝔓^{τ₁} and 𝔓^{τ₂}. The shift of the degree by 1/2 is also proved ([`SU11.hasSum_boostMatrixElement_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/GeneratingFunction.html#TauCeti.SU11.hasSum_boostMatrixElement_degree), [`SU11.boostMatrixElement_degree_shift`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/GeneratingFunction.html#TauCeti.SU11.boostMatrixElement_degree_shift)).
- **The unitarity relation for the rows of the principal series**: on Re τ = −1/2, Σ_k |𝔓^τ_{n+k,n}(cosh t)|² = 1 for every real n, by Parseval on the circle. The [bound |𝔓| ≤ 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.norm_boostMatrixElement_le_one) follows from it. A [general version](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_row_re_zero_zero) gives the row sum of squares as Re 𝔓^{2 Re τ}_{00} for every degree ([`SU11.hasSum_norm_sq_boostMatrixElement_row`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/Unitarity.html#TauCeti.SU11.hasSum_norm_sq_boostMatrixElement_row)).
- **The three-term recurrences**: for t ≠ 0, recurrences in the first and second index, obtained from the derivatives and the [ladder relations](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Recurrences.html#TauCeti.SU11.boostMatrixElement_ladder_raise) ([`SU11.boostMatrixElement_recurrence_left`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Recurrences.html#TauCeti.SU11.boostMatrixElement_recurrence_left), [`SU11.boostMatrixElement_recurrence_right`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Recurrences.html#TauCeti.SU11.boostMatrixElement_recurrence_right)).
- **Laplace's integral**: 𝔓^τ_{00}(cosh t) = π⁻¹ ∫₀^π (cosh t + sinh t cos φ)^τ dφ. It is the classical integral for the Legendre function P_τ(cosh t), but the comparison with the Legendre roadmap's P_τ has not been made ([`SU11.boostMatrixElement_zero_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostMatrixElement_zero_zero)).

### Notable definitions and infrastructure

- **The matrix element 𝔓^τ_{mn}(cosh t)** ([`SU11.boostMatrixElement`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostMatrixElement)) is a circle integral defined for every complex τ, with no junk values. It is entire in τ and real analytic in t, and it is the k-th [Fourier coefficient](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.fourierCoeffOn_boostFactor_cpow_mul) of its integrand. Every result above is built on that fact.
- **The base A_t(θ) = cosh(t/2) + sinh(t/2) e^{iθ}** ([`SU11.boostFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SU11/BoostMatrixElement/Basic.html#TauCeti.SU11.boostFactor)) has positive real part, so its principal powers are smooth and multiply. Its conjugate powers combine to (cosh t + sinh t cos θ)^s. This makes the generating function, the convolution and Laplace's integral formal consequences.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: the analytic properties of 1.1, the sign-reversal and conjugation symmetries, realness for real τ, and Laplace's integral.
  - Still open:
    - the principal-series identification (1.1);
    - both hypergeometric forms (1.2);
    - the associated Legendre and spherical-function readings (1.3);
    - transposition and reflection of the degree (1.4);
    - all of integral and half-integral degree (1.5).
- **Layer 2 is partial.** Of 2.1, the row relation and the bound are proved. The column relation, the complementary series and the boundedness range are not, and the discrete series (2.2) is untouched.
- **Layer 3 is partial.** 3.3 is done. The addition theorem (3.1) and the multiplication formulas (3.2) are untouched.
- **Layer 4 is partial.** 4.1 is done, apart from its reading as the Legendre contiguous relations. Of 4.2, both recurrences are proved, but the second-order equation in z = cosh t is not.
- **Layer 5 is untouched.**

## The frontier

- **Principal-series identification (1.1)**: prove that 𝔓^τ_{m'm}(cosh t), times the Euler phase, is the circle-model matrix element of `principalSeries τ e`. This step gates the discrete series, the addition theorem and the other subgroups. It needs SpecialFunctionsGroupModels' circle model and Euler factorization.
- **Hypergeometric forms (1.2)**: the tanh² form and, by Pfaff's transformation, the −sinh² form. These unlock transposition and reflection (1.4), the associated Legendre functions (1.3) and the Jacobi forms of 1.5. The −sinh² form needs SpecialFunctionsHypergeometric 5.1.
- **The rest of 2.1**: the column relation reduces to the row relation through transposition (1.4). The complementary series needs the complementary weights of SpecialFunctionsGroupModels §2.2.
- **The equation in z = cosh t (4.2)**: the remaining item of Layer 4. Layer 5 also uses it, to get the decay of the Mehler–Fock transform.
- **Mehler–Fock transform (5.2–5.3)**: Parseval and inversion, of order 0 and of integer order. It needs NoncompactQuantumSymmetry M4.P's Plancherel theorem for SL(2, ℝ), as well as 1.3, 1.4 and the equation in z.
