<!--tauceti-status:v1 {"roadmap":"ZerosOfLFunctions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the 1.6 comparison of continuedL with the Hecke L-function","state":"partial"},{"id":"Layer 2","remaining":"the record-level newform specialization 2.4","state":"partial"},{"id":"Layer 3","remaining":"the Hecke case of finite order 3.1 (Dedekind done)","state":"partial"},{"id":"Layer 4","remaining":"the low range of 4.4 and its Dedekind and Hecke cases; the N(T + 1) − N(T) and N(T) bounds of 4.5","state":"partial"},{"id":"Layer 5","remaining":"5.6 and 5.6a for the Dedekind and Hecke families","state":"partial"},{"id":"Layer 6","remaining":"Dedekind and Hecke regions 6.2-6.4, the exceptional-zero predicate 6.3, the edges 6.5 in divisor form","state":"partial"},{"id":"Layer 7","remaining":"the conductor-uniform Dedekind, Hecke and Dirichlet counts of 7.5 and the corollaries 7.6","state":"partial"},{"id":"Layer 8","remaining":"number-field versions of 8.2-8.5 (truncated and Weil formulas, prime ideal theorem), the Hecke instance 8.6, ray-class and Chebotarev counts 8.7-8.8","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"0f3b9b812c571917a8d6ca6a12e98d2d2d936e81599d98d1f58540850b2af9a0","roadmap":"ZerosOfLFunctions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ZerosOfLFunctions

This file documents the status of the ZerosOfLFunctions roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over ℚ the roadmap's arc is essentially complete. It has the classical zero-free regions, the Riemann–von Mangoldt formula, the truncated and Weil explicit formulas, and the prime number theorem with de la Vallée Poussin's error term. Layers 0 and 9 are done. Every other layer is partial, and in each one the gap is the same: the Dedekind and Hecke families, uniformly in the conductor.

### Named results

- **The Riemann–von Mangoldt formula** — the zeros of ζ with `0 < Im ρ ≤ T` number [`(T/2π) log(T/2πe) + O(log T)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Formula.html#TauCeti.LFunctions.riemannVonMangoldt) for every `T ≥ 2`, ordinates included. It rests on the exact identity `N(T) = ϑ(T)/π + 1 + S(T)` and [Backlund's bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Backlund.html#TauCeti.LFunctions.abs_riemannZetaS_le) `|S(T)| ≤ 2 + log(12T + 60)/log(7/6)`.
- **Weil's explicit formula for ζ** — for a `C²` test function compactly supported in `(0, ∞)`, the sum of its Mellin transform over the zeros, with multiplicity, [equals the pole, archimedean and prime terms](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/ExplicitFormula.html#TauCeti.LFunctions.riemannZeta_weilExplicitFormula).
- **The truncated explicit formula** — [Chebyshev's ψ(x) is `x` minus the sum of `x^ρ/ρ` over the zeros up to height `T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/TruncatedExplicitFormula.html#TauCeti.LFunctions.chebyshevPsi_explicitFormula), plus explicit lower-order terms and a truncation error (Davenport §17).
- **The classical zero-free regions** — ζ has [no zero with `Re s ≥ 1 − c/log(|Im s| + 3)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/RiemannZeta.html#TauCeti.LFunctions.riemannZeta_zeroFreeRegion). For Dirichlet L-functions, with one absolute constant, [every zero in that region](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/Dirichlet.html#TauCeti.LFunctions.dirichletLFunction_zeroFreeRegion) is real and simple and belongs to a real character. The exceptional zero is not excluded.
- **The prime number theorem with error term** — [`ψ(x) = x + O(x exp(−c √log x))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log).

### Notable definitions and infrastructure

- [The entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion) of an L-function record is the object that every count, factorization and region concerns. Over it sit [Hadamard's theorem at order one](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/OrderOne.html#TauCeti.hadamard_of_orderLE_one) and the [convexity bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Convexity.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow) in the analytic conductor.
- [The analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Data/AnalyticConductor/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.analyticConductorAt) is comparable to `N(|t| + 3)^n` on vertical strips, with constants chosen before the record. This is what makes the [local zero count at large height](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Counting/Local.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_zeroCount_entireCompletion_closedBall_le_mul_log) uniform in the conductor.
- [The zero multiplicity of ζ](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult) indexes the zero sides of both explicit formulas. Its summability against `(1 + |Im ρ|)⁻²`-decaying families lets the Weil formula use an unconditional `∑'`.

### Roadmap coverage

Layers 0 and 9 are done. All the others are partial, mostly for the Dedekind and Hecke families.

- **Layers 1–3** still lack the 1.6 comparison of `continuedL` with the Hecke L-function, a record-level newform specialization for 2.4, and the Hecke case of finite order in 3.1. The Dedekind case of 3.1 is done.
- **Layer 4** lacks the low range of 4.4, its Dedekind and Hecke cases, and the `N(T + 1) − N(T)` and `N(T)` bounds of 4.5.
- **Layer 5** lacks only the Dedekind and Hecke cases of 5.6–5.6a.
- **Layer 6** has the ζ and Dirichlet regions, with Deuring–Heilbronn and Landau–Page for Dirichlet characters, and a [3-4-1 inequality for ray-class characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Hecke/LogDeriv.html#TauCeti.GlobalNumberFields.RayClassCharacter.threeFourOne_re_neg_logDeriv_LSeries_nonneg) on their Dirichlet series. It lacks the Dedekind and Hecke regions 6.2–6.4, the exceptional-zero predicate 6.3 and the divisor form of the edges 6.5.
- **Layer 7** has 7.1–7.4. It lacks the conductor-uniform counts of 7.5 and the asymptotic corollaries of 7.6. That ζ has [infinitely many zeros](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/InfinitelyManyZeros.html#TauCeti.LFunctions.infinite_support_zetaZeroMult) is already proved.
- **Layer 8** has the ℚ cases of 8.3–8.5, and the [expansion of `Li`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Basic.html#TauCeti.Real.isBigO_logIntegral_sub_mul_sum), which covers 8.9. It lacks the number-field versions of 8.2–8.5 and everything in 8.6–8.8.

## The frontier

- **The rest of the local count (4.4–4.5).** What remains is the low range, by reflection through the functional equation, and the specialization to the Dedekind and Hecke records. Summing then gives `N(T + 1) − N(T)` and `N(T)`. Most of Layers 7 and 8 over a number field waits on this.
- **Riemann–von Mangoldt over a number field (7.5).** The ζ argument has to run on the entire completion of `ζ_K` and of `L(χ, ·)`, with the error taken from 4.4–4.5.
- **The Hecke clauses of Layers 1, 3 and 5.** What remains is the `continuedL` comparison, finite order from the Hecke Mellin kernels, and the Hadamard corollaries 5.6–5.6a for both families.
- **The Dedekind and Hecke zero-free regions (6.2–6.5).** With 3-4-1 in place, these need the family versions of 5.6, the exceptional-zero predicate, and the edges 6.5 in divisor form.
- **The explicit formulas and prime counts over `K` (8.2–8.8).** The ℚ proofs give the template. The number-field versions need 4.5, 5.6a and 6.5 for `Λ_K`, and the ray-class and Chebotarev counts need the Hecke regions as well.
