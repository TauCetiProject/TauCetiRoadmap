<!--tauceti-status:v1 {"roadmap":"IntegrableDispersiveEquations","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the zero-curvature identities of §1.2 and isospectrality of −∂ₓ² + u(t) along Schwartz KdV solutions (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"a6215b3de6b5a56c53aee16337eb7fc0816bcaa4695617d6845398f2340f3b75","roadmap":"IntegrableDispersiveEquations","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: IntegrableDispersiveEquations

This file documents the status of the IntegrableDispersiveEquations roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening section of Layer 1 is done: the Lax pair of KdV, its commutator identity, and the Lax form of the equation. The zero-curvature form and isospectrality, which complete Layer 1, are still missing. None of the scattering theory, inverse scattering or soliton results of Layers 2 to 9 exists yet.

### Named results

- **The Lax pair commutator of KdV** — for `u ∈ C³` and `φ ∈ C⁵`, real or complex, `B_u(L_uφ) − L_u(B_uφ) = (6uu_x − u_xxx)φ` at every point, so `[B_u, L_u]` is a multiplication operator ([`laxB_laxL_sub_laxL_laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB_laxL_sub_laxL_laxB)).
- **The Lax form of KdV** — a function `u(t, x)` solves the Korteweg–de Vries equation exactly when `∂ₜL_u = [B_u, L_u]` ([`forall_hasDerivAt_laxL_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.forall_hasDerivAt_laxL_iff)).
- **Skew-symmetry of `B_u`** — `∫(B_uφ)ψ = −∫φ(B_uψ)` on Schwartz functions, for bounded differentiable `u` with bounded derivative ([`integral_laxB_mul_eq_neg_integral_mul_laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.integral_laxB_mul_eq_neg_integral_mul_laxB)). This is the README's check that the term `3u_x` is needed. Together with the commutator, it is what the isospectrality argument of §1.3 uses.

### Notable definitions and infrastructure

- **The Lax operators** [`laxL`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxL) and [`laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB) act pointwise on functions `ℝ → ℂ`. They come with linearity lemmas that hold at a point under local `C²` or `C³` hypotheses, which is the form the eigenfunction computations of §1.3 need.
- From elsewhere in Tau Ceti, [`TauCeti.wronskian_eq_of_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Wronskian.html#TauCeti.wronskian_eq_of_hasDerivAt) gives the constant Wronskian that the README uses to show bound states are simple.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including both of its checks, but §1.2 (the zero-curvature identities for the NLS and mKdV systems) and §1.3 (isospectrality of `−∂ₓ² + u(t)` along Schwartz solutions) are missing. Searches of the tree found no zero-curvature identities, no `IsL2Eigenvalue` and no isospectrality theorem. Layers 2 to 9 are untouched. The tree has no Jost solutions or Jost Volterra equation for `−f″ + qf = k²f`, no Schrödinger scattering coefficients, bound states, Marchenko equation or N-soliton formulas, and no Zakharov–Shabat system. Generic Volterra integral equations and the Dirac scattering functions of the supplier roadmap DiracScatteringAndNonlinearFourierTransform are present, but none of this roadmap's statements is built on them yet.

## The frontier

- **The zero-curvature form (§1.2)** — prove the two matrix identities `Z(V) = U_t − V_x + [U, V]` for the NLS and mKdV choices of `V`. This is a matrix computation with no prerequisites beyond derivatives.
- **Isospectrality (§1.3)** — show that the min–max values of `−∂ₓ² + u(t)` do not depend on `t` along a Schwartz solution of KdV. This needs the self-adjoint operator and min–max principle of SchrodingerOperatorsAndSpectralTypes and the Schwartz solutions of FourierRestrictionSpacesAndKdV. The commutator and skew-symmetry results it uses are in place.
- **Solutions for integrable potentials (§2.1)** — existence, uniqueness and holomorphy in `k` for `−f″ + qf = k²f` with locally integrable `q`, plus the constant Wronskian. This draws on DiracScatteringAndNonlinearFourierTransform §§1.2–1.6.
- **The Jost solutions (§2.2)** — the half-line Volterra equation for `m₊`, with its weighted bound carrying the factor `1 + max(−x, 0)`, and the Pöschl–Teller check `q = −2 sech²x`. The existing generic Volterra integral equations may help, but the bounds here have to be uniform in `k ∈ ℂ̄₊`.
