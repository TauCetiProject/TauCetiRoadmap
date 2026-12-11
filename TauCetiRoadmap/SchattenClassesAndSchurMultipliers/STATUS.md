<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 for 1 \u003c p \u003c ∞; §1.3; the bounded extension to S_p and the transpose Check in §1.4; §1.5","state":"partial"},{"id":"Layer 2","remaining":"general trace formula and AB ∈ S₁; ‖Aᵀ‖_p and Tr(Aᵀ) (§2.3); §2.4; positivity and characterisation in §2.5","state":"partial"},{"id":"Layer 3","remaining":"transpose identity (§3.2); finite-rank sup and bounded extension (§3.3); §3.4; cb norms and everything from §3.5 on","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"f408945ec55bd8d2d1b4fc72a8e0f476900a60686031957f750d35c1e74e8be7","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are partly built. The Schatten scale with its compact endpoint, the Hilbert–Schmidt kernel correspondence and the Schur multiplier on `S₂` are done, and maps on `S₂` now have both their `S_p` norms and their completely bounded norms. Transposition and the `S_p` norms of multipliers have begun. Bounded extensions to `S_p`, the completely bounded norm of a multiplier, and all four main theorems (Layers 4–11) have not begun.

### Named results

- **The Schur multiplier norm on `S₂`** — `S_M` acts on `S₂` with norm equal to the essential supremum of its symbol, and `M ↦ S_M` is an injective algebra homomorphism ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators** — a bounded `L²(ν) → L²(μ)` operator has a square-integrable kernel exactly when its Schatten `2`-gauge is finite, and the kernel is unique up to null sets ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **The Hilbert–Schmidt endpoint of the multiplier norm** — measured by the `S_p` norm of maps, `‖S_M‖₂ = ‖M‖_∞` ([`schurMultiplierNorm_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Norm.html#TauCeti.schurMultiplierNorm_two)), and `‖S_{MN}‖_p ≤ ‖S_M‖_p ‖S_N‖_p` with no exceptional case ([`schurMultiplierNorm_mul_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Norm.html#TauCeti.schurMultiplierNorm_mul_le)); the completely bounded half of `schurNorm_two_eq` is not stated.
- **Composition of completely bounded maps** — `‖S ∘ T‖_{cb,p} ≤ ‖S‖_{cb,p} ‖T‖_{cb,p}` in `[0, ∞]`, except when `‖S‖_{cb,p} = 0` and `‖T‖_{cb,p} = ∞` ([`schattenMapCbNorm_comp_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.schattenMapCbNorm_comp_le)), with no exception when `S` is bounded on `S₂` ([`schattenMapCbNorm_coe_comp_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.schattenMapCbNorm_coe_comp_le)).
- **Density of finite-rank operators in every `S_p`** — for `1 ≤ p ≤ ∞`; it makes a map of `S_p` norm zero vanish when it is bounded on `S₂` ([`SchattenClass.dense_setOf_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Density.html#TauCeti.SchattenClass.dense_setOf_rank_le)).

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) is the carrier of the extended gauge, so `S_∞` consists of the compact operators. It is a Banach space for every `p` and a two-sided ideal closed under adjoints.
- **The kernel unitary.** [`kernelUnitary`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Unitary.html#TauCeti.kernelUnitary) identifies `L²(μ ⊗ ν)` with `S₂`. Multipliers act on kernels through it, and it gives the kernels of adjoints, products, `D_f A D_g` and transposes.
- **The `S_p` and completely bounded norms of a map on `S₂`.** [`schattenMapNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/MapNorm.html#TauCeti.schattenMapNorm) is `‖T‖_p`, and [`schattenMapCbNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.schattenMapCbNorm) is the supremum of `‖T^{(m)}‖_p` over the blockwise [amplifications](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.SchattenClass.amplify). The multiplier norm `‖S_M‖_p` is built from the first, and §3.5 will build `‖S_M‖_{cb,p}` from the second.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done. §1.2 covers only `p = 1` and the operator norm, and §1.3 is untouched. §1.4 is done except the bounded extension of a map with finite `‖T‖_p` to `S_p` and the transpose Check (`‖t‖_{cb,∞} = n`). §1.5 is untouched.
- **Layer 2 is partial.** §2.1 is done. §2.2 lacks the general trace formula and `AB ∈ S₁`, which are checked only on matrix units. §2.3 has the transpose, its algebraic laws, invariance of the operator norm and the flipped kernel, but not `‖Aᵀ‖_p = ‖A‖_p`, `Tr(Aᵀ) = Tr(A)` or the matrix case. §2.4 is untouched. §2.5 lacks positivity and the characterisation.
- **Layer 3 is partial.** §3.1 is done. §3.2 is done except `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)`. §3.3 has `‖S_M‖_p`, its value at `p = 2` and on constant symbols, but not the finite-rank supremum, the bounded extension or the elementary-symbol bound. Of §3.5 only the product bound for `‖·‖_p` is in; §3.4 and §3.6–§3.8 are untouched.
- **Layers 4–11 are untouched.**

## The frontier

- **The completely bounded norm of a multiplier (§3.5).** The amplification and `‖T‖_{cb,p}` of §1.4 are now in place. What remains is the amplified symbol `M_m`, the identification `L²(Ω × Fin m) = L²(Ω)^m` that makes `S_{M_m}` the amplification of `S_M`, and `‖S_M‖_{cb,2} = ‖M‖_∞`, the missing half of `schurNorm_two_eq`.
- **Bounded extensions (§1.4, §3.3).** What remains is the unique continuous extension of a map with finite `‖T‖_p` to `S_p`, the supremum over finite-rank operators, and `‖S_M‖_p ≤ ‖f‖_∞ ‖g‖_∞` for elementary symbols.
- **Finishing transposition (§2.3, §3.2).** What remains is invariance of singular values, so `‖Aᵀ‖_p = ‖A‖_p`, with `Tr(Aᵀ) = Tr(A)` and the matrix case; the multiplier identity `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)` should then follow from the flipped-kernel formula.
- **Finite index sets (§3.4).** What remains is identifying `S_M` with the Hadamard product on matrices and computing the `2/√3` norm of the `2 × 2` triangular truncation on `S_∞`.
- **The general trace formula (§2.2).** `AB ∈ S₁` and `Tr(AC) = ∫∫ k_A(x, y) k_C(y, x)` are still checked only on matrix units; §4.1 trace duality and §1.5 duality need them, together with §1.2 for `1 < p < ∞`.
