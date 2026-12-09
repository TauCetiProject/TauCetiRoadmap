<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 for 1 \u003c p \u003c ∞; §1.3; amplifications, cb norms and bounded extension in §1.4; §1.5","state":"partial"},{"id":"Layer 2","remaining":"general trace formula and AB ∈ S₁; ‖Aᵀ‖_p and Tr(Aᵀ) (§2.3); §2.4; positivity and characterisation in §2.5","state":"partial"},{"id":"Layer 3","remaining":"transpose identity (§3.2); finite-rank sup and bounded extension (§3.3); §3.4; cb norms and everything from §3.5 on","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"94da626a8fd11e6b2a3633426ec0424cd0c5343d713a8f0df58816af4380b33c","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are partly built. The Schatten scale with its compact endpoint, the Hilbert–Schmidt kernel correspondence and the Schur multiplier on `S₂` are done. Transposition and the `S_p` norms of maps and multipliers have begun. Completely bounded norms, bounded extensions to `S_p`, and all four main theorems (Layers 4–11) have not begun.

### Named results

- **The Schur multiplier norm on `S₂`.** `S_M` acts on `S₂` with norm equal to the essential supremum of its symbol, and `M ↦ S_M` is an injective algebra homomorphism ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators.** A bounded `L²(ν) → L²(μ)` operator has a square-integrable kernel exactly when its Schatten `2`-gauge is finite, and the kernel is unique up to null sets ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **The Hilbert–Schmidt endpoint of the multiplier norm.** Measured by the `S_p` norm of maps, `‖S_M‖₂ = ‖M‖_∞` ([`schurMultiplierNorm_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Norm.html#TauCeti.schurMultiplierNorm_two)). For every `p`, `‖S_{MN}‖_p ≤ ‖S_M‖_p ‖S_N‖_p` holds with no exceptional case ([`schurMultiplierNorm_mul_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Norm.html#TauCeti.schurMultiplierNorm_mul_le)). This is the `‖·‖_p` half of `schurNorm_two_eq`; the completely bounded half is not stated.
- **The kernel of the transpose.** The transpose of the integral operator of `K ∈ L²(μ ⊗ ν)` is the integral operator of `(y, x) ↦ K(x, y)` ([`l2Transpose_integralOperatorL2`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Transpose.html#TauCeti.l2Transpose_integralOperatorL2)).
- **Density of finite-rank operators in every `S_p`.** This holds for `1 ≤ p ≤ ∞`, and it is what makes a map of `S_p` norm zero vanish when it is bounded on `S₂` ([`SchattenClass.dense_setOf_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Density.html#TauCeti.SchattenClass.dense_setOf_rank_le)).

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) is the carrier of the extended gauge, so `S_∞` consists of the compact operators. It is a Banach space for every `p` and a two-sided ideal closed under adjoints.
- **The kernel unitary.** [`kernelUnitary`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Unitary.html#TauCeti.kernelUnitary) identifies `L²(μ ⊗ ν)` with `S₂`. Multipliers act on kernels through it, and it gives the kernels of adjoints, products, `D_f A D_g` and transposes.
- **The `S_p` norm of a map on `S₂`.** [`schattenMapNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/MapNorm.html#TauCeti.schattenMapNorm) is the `[0, ∞]`-valued norm `‖T‖_p` of §1.4, with its composition rule and the bounds for two-sided multiplication and isometric conjugation. The multiplier norm `‖S_M‖_p` is defined in the same way, and the completely bounded norms will be built from it.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done. §1.2 covers only `p = 1` and the operator norm, and §1.3 is untouched. §1.4 has the norm `‖T‖_p` and its composition, two-sided multiplication and isometric conjugation bounds. Amplifications, `‖T‖_{cb,p}` and the bounded extension are missing, and §1.5 is untouched.
- **Layer 2 is partial.** §2.1 is done. §2.2 lacks the general trace formula and `AB ∈ S₁`, which are checked only on matrix units. §2.3 has the transpose, its algebraic laws, invariance of the operator norm and the flipped kernel. `‖Aᵀ‖_p = ‖A‖_p`, `Tr(Aᵀ) = Tr(A)` and the matrix case are not established here. §2.4 is untouched. §2.5 lacks positivity and the characterisation; this window added more of its worked Checks.
- **Layer 3 is partial.** §3.1 is done. §3.2 is done except `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)`. §3.3 has the norm `‖S_M‖_p`, its value at `p = 2` and on constant symbols, and its Checks. The finite-rank supremum, the bounded extension and the elementary-symbol bound are missing. Of §3.5, only the product bound for `‖·‖_p` is in. §3.4 and §3.6–§3.8 are untouched.
- **Layers 4–11 are untouched.**

## The frontier

- **Completely bounded maps (§1.4).** What remains is the amplification `T^{(m)}`, the norm `‖T‖_{cb,p}` and the bounded extension to `S_p`. Every completely bounded multiplier norm from §3.5 on depends on them.
- **The bounded extension of a multiplier (§3.3).** What remains is the supremum over finite-rank operators, the unique extension to `S_p`, and `‖S_M‖_p ≤ ‖f‖_∞ ‖g‖_∞` for elementary symbols. Density, the Fatou property, the elementary-symbol identity and the two-sided multiplication bound are all in place.
- **Finishing transposition (§2.3, §3.2).** What remains is invariance of singular values, so `‖Aᵀ‖_p = ‖A‖_p`, together with `Tr(Aᵀ) = Tr(A)` and the matrix case. After that the multiplier identity `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)` should follow from the flipped-kernel formula.
- **Finite index sets (§3.4).** What remains is identifying `S_M` with the Hadamard product on matrices and computing the `2/√3` norm of the `2 × 2` triangular truncation on `S_∞`. So far only the dimension of counting-measure `L²` is in.
- **The general trace formula (§2.2).** `AB ∈ S₁` and `Tr(AC) = ∫∫ k_A(x, y) k_C(y, x)` are still checked only on matrix units. §4.1 trace duality needs them.
