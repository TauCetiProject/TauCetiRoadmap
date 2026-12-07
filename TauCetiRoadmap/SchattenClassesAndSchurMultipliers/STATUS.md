<!--tauceti-status:v1 {"roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 norming for 1 \u003c p \u003c ∞; §1.3 interpolation with the compact endpoint; §1.4–§1.5 completely bounded maps","state":"partial"},{"id":"Layer 2","remaining":"general trace formula and AB ∈ S₁ (§2.2); transposition (§2.3); change of measure and sub-σ-algebras (§2.4); rest of §2.5","state":"partial"},{"id":"Layer 3","remaining":"elementary symbols, bimodularity, transpose identity (§3.1–§3.2); norms on S_p, cb norms and everything from §3.3 on","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"94da626a8fd11e6b2a3633426ec0424cd0c5343d713a8f0df58816af4380b33c","roadmap":"SchattenClassesAndSchurMultipliers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SchattenClassesAndSchurMultipliers

This file documents the status of the SchattenClassesAndSchurMultipliers roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are partly built. The Schatten scale with its compact endpoint (§1.1) is done, the Hilbert–Schmidt kernel correspondence (§2.1) is done, and the Schur multiplier on `S₂` with its norm and algebra structure (§3.1–§3.2) is in place apart from a few identities. Completely bounded maps, multiplier norms on `S_p` for `p ≠ 2`, and all four main theorems (Layers 4–11) have not begun.

### Named results

- **The Schur multiplier norm on `S₂`.** The multiplier `S_M`, acting on `S₂` as an operator, has norm equal to the essential supremum of its symbol, and `M ↦ S_M` is injective and multiplicative. This is the starting point of every later norm computation ([`norm_schurMultiplierOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.norm_schurMultiplierOperator)).
- **Hilbert–Schmidt operators are the `L²`-kernel integral operators.** A bounded `L²(ν) → L²(μ)` operator is the integral operator of a square-integrable kernel exactly when its Schatten `2`-gauge is finite, and the kernel is then unique up to null sets ([`exists_isKernelOperatorL2_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/HilbertSchmidt.html#TauCeti.exists_isKernelOperatorL2_iff)).
- **Density of finite-rank operators in every `S_p`.** This holds for `1 ≤ p ≤ ∞`, by approximation by compressions ([`SchattenClass.dense_setOf_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Density.html#TauCeti.SchattenClass.dense_setOf_rank_le)).
- **The Fatou property of Schatten gauges.** Under strong convergence, `‖X‖_p ≤ liminf ‖T_i‖_p` for `1 ≤ p < ∞` ([`schattenGauge_le_liminf_schattenGauge_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Compression.html#TauCeti.schattenGauge_le_liminf_schattenGauge_of_tendsto)). A companion result shows the [compression bound fails at `p = ∞`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Projection.html#TauCeti.not_schattenGauge_top_id_le_liminf), as the README warns.
- **Norming the trace norm by finite-rank operators.** `‖X‖₁` is the supremum of `|Tr(XB)|` over finite-rank contractions `B`, and dually for the operator norm ([`nuclearENorm_eq_iSup_trace_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Norming.html#ContinuousLinearMap.nuclearENorm_eq_iSup_trace_comp)).

### Notable definitions and infrastructure

- **The Schatten class with its compact endpoint.** [`SchattenClass`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.SchattenClass) is the carrier of the [extended gauge](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.html#TauCeti.schattenGauge), so `S_∞` consists of the compact operators and not all of `B(H)`. It is a Banach space for every `p`, and it carries adjoint invariance and the two-sided ideal inequality.
- **The kernel unitary.** [`kernelUnitary`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Unitary.html#TauCeti.kernelUnitary) identifies `L²(μ ⊗ ν)` with `S₂(L²(ν), L²(μ))`. It is how a multiplier acts on kernels, and it already gives the kernels of adjoints, products and `D_f A D_g`.
- **Schur multipliers as an algebra homomorphism.** [`schurMultiplierAlgHom`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/SchurMultiplier/Basic.html#TauCeti.schurMultiplierAlgHom) defines `S_M` as multiplication by `M` transported along the kernel unitary, which makes the algebraic identities of §3.2 nearly formal.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done: monotonicity in `p`, the ideal and adjoint properties, completeness, density, and the compression bound with its `p = ∞` failure. §1.2 covers only `p = 1` and the operator norm. §1.3–§1.5 (interpolation and completely bounded maps) are untouched.
- **Layer 2 is partial.** §2.1 is done. In §2.2, the kernels of adjoints, products and `D_f A D_g` are proved, but the general trace formula and `AB ∈ S₁` are not; the trace formula is checked only on matrix units. §2.3 and §2.4 are untouched. In §2.5 the tower law, conjugation, module property, change of density and finite equivalent measure have landed; positivity and the characterisation are not established here.
- **Layer 3 is partial.** §3.1 and §3.2 are done except the elementary-symbol and bimodularity identities and `S_M(A)^T = S_{M^t}(A^T)`. §3.3–§3.8 are untouched.
- **Layers 4–11 are untouched.**

## The frontier

- **Completely bounded maps (§1.4).** Amplification, the norms `‖T‖_p` and `‖T‖_{cb,p}`, and the bounded extension to `S_p` all remain. Every multiplier norm in §3.3 and §3.5 is defined through these, so this is the gate to Layers 3–11.
- **Schur multiplier norms on `S_p` (§3.3, §3.5).** `‖S_M‖_p`, the bounded extension and the completely bounded norm remain to be built. They need §1.4 and nothing else not yet in place.
- **The rest of §3.1–§3.2.** The remaining items are elementary symbols `f(x)g(y)` acting as `D_f A D_g`, bimodularity, and the transpose identity. The kernel of `D_f A D_g` is already proved; the transpose identity waits on §2.3.
- **Transposition, change of measure and sub-σ-algebras (§2.3–§2.4).** `A^T = J A* J` with its kernel `k_A(y, x)` remains, as do the change-of-density, measure-isomorphism and sub-σ-algebra kernel formulas. These also need §1.4 for the complete-isometry claims.
- **Norming and interpolation for `1 < p < ∞` (§1.2–§1.3).** These need the noncommutative `Lᵖ` duality and complex interpolation supplied by NoncommutativeIntegration.
