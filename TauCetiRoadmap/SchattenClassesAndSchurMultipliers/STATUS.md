<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the interpolation estimate of §1.3; the transpose Check ‖t‖_{cb,∞} = n in §1.4; all of §1.5","state":"partial"},{"id":"Layer 2","remaining":"Tr(Aᵀ) = Tr(A) and the identification with Matrix.transpose (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"Kronecker form in §3.5; §3.6; §3.7 beyond ‖S_{Mᵗ}‖_p; §3.8","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"§11.2–§11.5: Littlewood–Paley estimates, twisted multipliers, the BMO endpoint and the theorem","state":"partial"}],"readme_sha":"992f2a1a36333d081784c6650a53825937aafbb530d496a857aed97d8ebb73d1","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the general theory is built: the Schatten scale with its compact endpoint, norming by finite-rank operators, completely bounded maps, the Hilbert–Schmidt kernel calculus with change of measure and sub-σ-algebras, and Schur multipliers with their norms, extensions, completely bounded norms and the finite case. Transposition, interpolation and the remaining invariances are partial. The Hörmander–Mikhlin–Schur norm of Layer 11 is defined, but none of the four main theorems has been started (Layers 4–10, and §11.2–§11.5).

### Named results

- **The Schur multiplier norm on `S₂`.** `S_M` acts on Hilbert–Schmidt operators with norm equal to the essential supremum of its symbol, and `M ↦ S_M` is an injective algebra homomorphism ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators.** A bounded operator `L²(ν) → L²(μ)` has a square-integrable kernel exactly when its Schatten `2`-gauge is finite, and the kernel is then unique ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **The completely bounded Hilbert–Schmidt endpoint.** `‖S_M‖_{cb,2} = ‖M‖_∞` ([`schurMultiplierCbNorm_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/CompletelyBounded.html#TauCeti.schurMultiplierCbNorm_two)). Together with the `S₂` norm above, this is the roadmap's `schurNorm_two_eq`.
- **The triangular truncation of `2 × 2` matrices has norm `2/√3` on `S_∞`.** This is the roadmap's opening example of a multiplier whose `S_∞` norm exceeds the supremum of its symbol ([`schurMultiplierNorm_top_triangle`](https://taucetiproject.org/docs/TauCeti/Examples/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Finite.html#TauCeti.Examples.FiniteSchurMultiplier.schurMultiplierNorm_top_triangle)). It rests on the identification of `‖S_M‖_p` [with the norm of the Hadamard product](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Finite.html#TauCeti.schurMultiplierNorm_schurSymbol_le_iff) for the matrix Schatten norms.
- **Norming the Schatten gauges by finite-rank operators.** For conjugate exponents, `‖X‖_p` is the supremum of `|Tr(XB)|` over finite-rank `B` with `‖B‖_q ≤ 1` ([`schattenGauge_eq_iSup_trace_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Norming.html#ContinuousLinearMap.schattenGauge_eq_iSup_trace_comp)). This is the dual side of [Hölder's inequality for the trace pairing](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Norming.html#ContinuousLinearMap.enorm_trace_comp_le_schattenGauge_mul_schattenGauge).

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) carries the extended gauge, so `S_∞` consists of the compact operators. Finite-rank operators are dense in every class, which every extension argument uses.
- **Change of measure and sub-σ-algebras on `L²`.** The [square-root-density isometry](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/RnDerivL2Isometry.html#TauCeti.rnDerivL2Isometry) and the [inclusion of a sub-σ-algebra](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Trim/Inclusion.html#MeasureTheory.Lp.trimInclusion) come with kernel formulas for the conjugations they induce. They are what the invariances of §3.7 and the conditional expectations of Layer 5 need.
- **The Hörmander–Mikhlin–Schur norm.** [`hmsNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/HormanderMikhlin/Basic.html#TauCeti.hmsNorm) has row and column parts, the symmetries of §11.1 and the multi-index comparison. On Toeplitz symbols it is [twice the Mihlin norm](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/HormanderMikhlin/Basic.html#TauCeti.hmsNorm_toeplitz).

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 and §1.2 are done.
  - §1.4 is done except for the transpose Check `‖t‖_{cb,∞} = n`.
  - Of §1.3 only the compatibility of extensions across exponents is in.
  - §1.5 is untouched.
- **Layer 2 is partial.**
  - §2.1, §2.2, §2.4 and §2.5 are done.
  - In §2.4 the complete-contraction claims follow from the conjugation bounds of §1.4 and are not restated.
  - §2.3 lacks `Tr(Aᵀ) = Tr(A)` and the identification with `Matrix.transpose`.
- **Layer 3 is partial.**
  - §3.1–§3.4 are done.
  - §3.5 is done except the Kronecker-product description for finite index sets.
  - Of §3.7 only `‖S_{Mᵗ}‖_p = ‖S_M‖_p` is in.
  - §3.6 and §3.8 are untouched.
- **Layers 4–10 are untouched.**
- **Layer 11 is partial.**
  - §11.1 is done, with its Checks.
  - The Littlewood–Paley estimates, twisted multipliers, the BMO endpoint and the theorem itself (§11.2–§11.5) are not begun.

## The frontier

- **Invariances (§3.7).** The kernel formulas of §2.4 are now available. They should give invariance under measure-preserving isomorphisms, the change-of-measure comparison and restriction, for both `‖·‖_p` and `‖·‖_{cb,p}`. Conjugate symbols and the transpose invariance of the completely bounded norm also remain.
- **The pairing formula and lower semicontinuity (§3.8).** Norming is now available at every exponent, and the finite-rank formula of §3.3 is in. With the trace formula of §2.2 they should give the pairing formula and lower semicontinuity.
- **Finishing transposition and the finite case (§1.4, §2.3, §3.5).** Three things remain: `Tr(Aᵀ) = Tr(A)`, the identification with `Matrix.transpose`, and the Check `‖t‖_{cb,∞} = n` for the Schatten completely bounded norm. The C*-algebraic counterpart, [that the transpose on `M_n(ℂ)` has cb norm `n`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyBounded/Basic.html#CStarMatrix.cbNorm_transposeₗ), may help. With §3.4 done, the Kronecker form of the amplified symbol is also within reach.
- **Interpolation and duality (§1.3, §1.5, Layer 4).** Two pieces remain: the interpolation estimate with the compact endpoint, and the duality `‖T‖_p = ‖T^♯‖_{p'}` of completely bounded maps. Both rest on NoncommutativeIntegration's complex interpolation, and Layer 4 and §3.6 wait on them.
- **The Hörmander–Mikhlin–Schur theorem (§11.2–§11.5).** The norm is ready. The theorem itself needs trace duality (Layer 4), norm equal to completely bounded norm on atomless spaces (Layer 7) and matrix BMO interpolation (Layer 10), none of which has begun.
