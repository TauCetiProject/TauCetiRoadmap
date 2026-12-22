<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 for 1 \u003c p \u003c ∞; §1.3; the extension of maps of finite ‖T‖_p with norm ‖T‖_p and the transpose Check in §1.4; §1.5","state":"partial"},{"id":"Layer 2","remaining":"‖Aᵀ‖_p = ‖A‖_p, Tr(Aᵀ) = Tr(A) and the matrix case (§2.3); all of §2.4","state":"partial"},{"id":"Layer 3","remaining":"transpose identity (§3.2); finite-rank sup, bounded extension, elementary bound (§3.3); Hadamard norm and 2/√3 (§3.4); cb norms, §3.5–§3.8","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"b38bd20ab285905bd95e6a9db13cc5b62433d6aa1d1412e5d9cb2f016c08ad25","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are mostly built: the Schatten scale with its compact endpoint, the Hilbert–Schmidt kernel correspondence with its trace formula, the `L^∞` conditional expectation, the Schur multiplier on `S₂`, and the `S_p` and completely bounded norms of maps on `S₂`. Partial: bounded extensions, transposition and the `S_p` theory of multipliers. Not begun: the completely bounded norm of a multiplier and all four main theorems (Layers 4–11).

### Named results

- **The Schur multiplier norm on `S₂`.** `S_M` acts on `S₂` with norm equal to the essential supremum of its symbol, and `M ↦ S_M` is an injective algebra homomorphism ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators.** A bounded operator `L²(ν) → L²(μ)` has a square-integrable kernel exactly when its Schatten `2`-gauge is finite and the kernel is unique ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **The trace formula for kernels.** For kernels `K₁ ∈ L²(μ ⊗ ν)` and `K₂ ∈ L²(ν ⊗ μ)`, the product `T_{K₁} T_{K₂}` is trace class, and its trace is the iterated integral of `K₁(x, y) K₂(y, x)` ([`trace_integralOperatorL2_comp_eq_integral_integral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Trace.html#TauCeti.trace_integralOperatorL2_comp_eq_integral_integral)).
- **The Hilbert–Schmidt endpoint of the multiplier norm.** `‖S_M‖₂ = ‖M‖_∞` ([`schurMultiplierNorm_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Norm.html#TauCeti.schurMultiplierNorm_two)), and `‖S_{MN}‖_p ≤ ‖S_M‖_p ‖S_N‖_p` holds with no exceptional case. The completely bounded half of `schurNorm_two_eq` is not stated.
- **Density of finite-rank operators and unique extension.** Finite-rank operators are dense in every `S_p` with `1 ≤ p ≤ ∞` ([`SchattenClass.dense_setOf_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Density.html#TauCeti.SchattenClass.dense_setOf_rank_le)). A map bounded on them therefore has a unique continuous extension to `S_p` ([`schattenExtension_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Extension.html#TauCeti.schattenExtension_unique)).

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) is the carrier of the extended gauge, so `S_∞` consists of the compact operators. Each class is a Banach ideal closed under adjoints, nested by [contractive inclusions](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass.inclusion) with dense range.
- **The kernel unitary.** [`kernelUnitary`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Unitary.html#TauCeti.kernelUnitary) identifies `L²(μ ⊗ ν)` with `S₂`. Multipliers act on kernels through it.
- **The `S_p` and completely bounded norms of a map on `S₂`.** [`schattenMapNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/MapNorm.html#TauCeti.schattenMapNorm) is `‖T‖_p`. [`schattenMapCbNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.schattenMapCbNorm) is the supremum over the blockwise amplifications. It is submultiplicative except in the case the roadmap excludes, and §3.5 will build `‖S_M‖_{cb,p}` from it.

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 is done.
  - §1.2 covers only `p = 1` and the operator norm.
  - Of §1.3 only the compatibility of extensions across exponents is in.
  - §1.4 is done except for two items:
    - the bounded extension of a map of finite `‖T‖_p`, with norm `‖T‖_p`, is not stated, although the general extension from finite-rank operators is in;
    - the transpose Check `‖t‖_{cb,∞} = n` is missing.
  - §1.5 is untouched.
- **Layer 2 is partial.**
  - §2.1, §2.2 (including the [trace of products](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Trace.html#TauCeti.trace_integralOperatorL2_comp)) and §2.5 are done.
  - §2.5 includes [positivity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Linfty/Basic.html#TauCeti.condExpLinftyCLM_nonneg), the [characterisation](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Linfty/Basic.html#TauCeti.ae_eq_condExpLinftyCLM_of_forall_setIntegral_eq) and the module property.
  - §2.3 lacks `‖Aᵀ‖_p = ‖A‖_p`, `Tr(Aᵀ) = Tr(A)` and the matrix case.
  - §2.4 is untouched.
- **Layer 3 is partial.**
  - §3.1 is done.
  - §3.2 is done except `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)`.
  - §3.3 has `‖S_M‖_p`, its value at `p = 2` and on constant symbols. It does not have the finite-rank supremum, the bounded extension or the elementary-symbol bound.
  - §3.4 has the entrywise action on matrices, but not the Hadamard-norm identification or `2/√3`.
  - Of §3.5 only the product bound for `‖·‖_p` is in.
  - §3.6–§3.8 are untouched.
- **Layers 4–11 are untouched.**

## The frontier

- **Bounded extension of multipliers (§1.4, §3.3).** The unique extension from finite-rank operators is in place. Three things remain:
  - specialise it to maps on `S₂` of finite `‖T‖_p` and show its norm is `‖T‖_p`;
  - prove `‖S_M‖_p` is the supremum over finite-rank operators;
  - prove `‖S_M‖_p ≤ ‖f‖_∞ ‖g‖_∞` for elementary symbols.
- **The completely bounded norm of a multiplier (§3.5).** What remains is the amplified symbol `M_m`, the identification making `S_{M_m}` the amplification of `S_M`, and `‖S_M‖_{cb,2} = ‖M‖_∞`.
- **Finishing transposition (§2.3, §3.2).** Invariance of singular values would give `‖Aᵀ‖_p = ‖A‖_p`. `Tr(Aᵀ) = Tr(A)`, the matrix case and `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)` also remain.
- **Finite index sets (§3.4).** What remains is identifying `‖S_M‖_p` with the Schatten norm of the Hadamard product on matrices, and computing the `2/√3` norm of the `2 × 2` triangular truncation on `S_∞`.
- **Norming and interpolation (§1.2, §1.3, §2.4).** Three pieces remain:
  - norming by finite-rank operators for `1 < p < ∞`, which rests on NoncommutativeIntegration's `Lᵖ` duality;
  - the interpolation estimate of §1.3;
  - the change-of-measure and sub-σ-algebra embeddings of §2.4.

  §1.5 and Layer 4 wait on these.
