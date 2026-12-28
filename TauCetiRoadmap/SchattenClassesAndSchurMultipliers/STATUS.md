<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 for 1 \u003c p \u003c ∞; the interpolation estimate of §1.3; the transpose Check ‖t‖_{cb,∞} = n in §1.4; all of §1.5","state":"partial"},{"id":"Layer 2","remaining":"Tr(Aᵀ) = Tr(A) and the matrix case (§2.3); all of §2.4","state":"partial"},{"id":"Layer 3","remaining":"Hadamard norm and 2/√3 (§3.4); Kronecker form in §3.5; §3.6; §3.7 beyond ‖S_{Mᵗ}‖_p; §3.8","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"b38bd20ab285905bd95e6a9db13cc5b62433d6aa1d1412e5d9cb2f016c08ad25","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several foundations are built: the Schatten scale with its compact endpoint, the Hilbert–Schmidt kernel correspondence with its trace formula, and Schur multipliers with their norms, bounded extensions and completely bounded norms (§3.1–§3.3, §3.5). Partial: norming, interpolation, transposition, the finite case and the invariances. None of the four main theorems (Layers 4–11) has been started.

### Named results

- **The Schur multiplier norm on `S₂`** — `S_M` acts on Hilbert–Schmidt operators with norm equal to the essential supremum of its symbol, and `M ↦ S_M` is an injective algebra homomorphism ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators** — a bounded operator `L²(ν) → L²(μ)` has a square-integrable kernel exactly when its Schatten `2`-gauge is finite, and the kernel is then unique ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **The completely bounded Hilbert–Schmidt endpoint** — `‖S_M‖_{cb,2} = ‖M‖_∞` ([`schurMultiplierCbNorm_two`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/CompletelyBounded.html#TauCeti.schurMultiplierCbNorm_two)), which together with `‖S_M‖₂ = ‖M‖_∞` is the roadmap's `schurNorm_two_eq`. The multiplier norm built from amplified symbols is [the completely bounded norm of the map `S_M`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/CompletelyBounded.html#TauCeti.schurMultiplierCbNorm_eq_schattenMapCbNorm).
- **The bounded extension of a multiplier to `S_p`** — when `‖S_M‖_p < ∞`, `S_M` extends uniquely to a continuous operator on `S_p` [of norm exactly `‖S_M‖_p`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Extension.html#MeasureTheory.Lp.norm_schurMultiplierExtension), multiplicative in the symbol.
- **Transposing the symbol preserves the norm** — `‖S_{Mᵗ}‖_p = ‖S_M‖_p` for `1 ≤ p ≤ ∞` ([`schurMultiplierNorm_swapKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Transpose.html#TauCeti.schurMultiplierNorm_swapKernel)), because `S_M(A)ᵀ = S_{Mᵗ}(Aᵀ)` and the transpose preserves every Schatten gauge.

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) carries the extended gauge, so `S_∞` consists of the compact operators. Finite-rank operators are dense in every class, and all the extension arguments rest on that density.
- **Norms of maps on `S₂`.** [`schattenMapNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/MapNorm.html#TauCeti.schattenMapNorm) and [`schattenMapCbNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/CompletelyBounded.html#TauCeti.schattenMapCbNorm) give `‖T‖_p` and `‖T‖_{cb,p}` in `[0, ∞]`, with the composition bounds and the bounded extension of §1.4. Multiplier norms are read off from them.
- **The amplified symbol.** [`amplifySymbol`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/CompletelyBounded.html#TauCeti.amplifySymbol) amplifies over arbitrary s-finite factors, not just `Fin m`. The block change of variables `L²(μ ⊗ count) ≅ L²(μ)^ι` ties it to the amplifications of §1.4.

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 and §1.4 are done, except for the transpose Check `‖t‖_{cb,∞} = n`.
  - §1.2 covers only `p = 1` and the operator norm.
  - Of §1.3 only the compatibility of extensions across exponents is in.
  - §1.5 is untouched.
- **Layer 2 is partial.**
  - §2.1, §2.2 and §2.5 are done.
  - §2.3 has the transpose's algebra, its kernel, and the invariance of approximation numbers, Schatten gauges and compactness. It lacks `Tr(Aᵀ) = Tr(A)` and the matrix case.
  - §2.4 is untouched.
- **Layer 3 is partial.**
  - §3.1–§3.3 are done.
  - §3.5 is done except the Kronecker-product description for finite index sets.
  - §3.4 has the entrywise action on matrices, but not the Hadamard-norm identification or `2/√3`.
  - Of §3.7 only `‖S_{Mᵗ}‖_p = ‖S_M‖_p` is in.
  - §3.6 and §3.8 are untouched.
- **Layers 4–11 are untouched.**

## The frontier

- **Finite index sets (§3.4).** Two things remain: identifying `‖S_M‖_p` with the norm of the Hadamard product on `Matrix ι ι ℂ`, and computing the `2/√3` norm of the `2 × 2` triangular truncation on `S_∞`. These also give the Kronecker form of §3.5.
- **Finishing transposition (§1.4, §2.3).** `Tr(Aᵀ) = Tr(A)`, the identification with `Matrix.transpose`, and the Check `‖t‖_{cb,∞} = n` on `M_n` remain.
- **Invariances (§3.7).** Still to come: transpose invariance of the completely bounded norm (via `(Mᵗ)_m = (M_m)ᵗ`), conjugate symbols, measure-preserving isomorphisms, change of measure and restriction. All but the first two wait on §2.4.
- **Change of measure and sub-σ-algebras (§2.4).** The kernel formulas for `√h`-unitaries, composition unitaries and the compressions `ι`, `P` are not begun. Layer 5 also needs them.
- **Norming and interpolation (§1.2, §1.3).** Norming by finite-rank operators for `1 < p < ∞` rests on NoncommutativeIntegration's `Lᵖ` duality, and the interpolation estimate also remains. §1.5, §3.6, §3.8 and Layer 4 wait on these.
