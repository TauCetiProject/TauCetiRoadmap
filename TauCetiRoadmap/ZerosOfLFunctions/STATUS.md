<!--tauceti-status:v1 {"roadmap":"ZerosOfLFunctions","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the 1.6 comparison of continuedL with the Hecke L-function (heckeData now exists)","state":"partial"},{"id":"Layer 2","remaining":"the record-level newform specialization 2.4","state":"partial"},{"id":"Layer 3","remaining":"the Hecke case of finite order 3.1 (Dedekind done)","state":"partial"},{"id":"Layer 4","remaining":"Dedekind and Hecke local counts 4.4 and the N(T + 1) − N(T) and N(T) bounds of 4.5","state":"partial"},{"id":"Layer 5","remaining":"5.6 and 5.6a for the Dedekind and Hecke families","state":"partial"},{"id":"Layer 6","remaining":"3-4-1 for ray-class characters, Dedekind and Hecke regions 6.2-6.4, the exceptional zero 6.3, the edges 6.5","state":"partial"},{"id":"Layer 7","remaining":"the main term and statement of Riemann-von Mangoldt 7.4, and its uniform and corollary forms 7.5-7.6","state":"partial"},{"id":"Layer 8","remaining":"the assembled truncated formula, Weil formula, prime ideal theorem over K with Li(x), ray-class and Chebotarev counts","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"7c3d4d00bc39678c6abe273037887826cb0b5c7e85dd2240f4ad45b373341581","roadmap":"ZerosOfLFunctions","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ZerosOfLFunctions

This file documents the status of the ZerosOfLFunctions roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 9 are done. For ζ and primitive Dirichlet L-functions, most of Layers 1–7 is in place, including Stirling, uniform convexity, Hadamard's factorization, the classical zero-free regions and both error inputs to Riemann–von Mangoldt. The Dedekind and Hecke families are largely missing. So are the assembled Riemann–von Mangoldt formula and everything in Layer 8 beyond the prime number theorem over ℚ.

### Named results

- **The classical zero-free regions**: ζ has [no zero with `Re s ≥ 1 − c/log(|Im s| + 3)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/RiemannZeta.html#TauCeti.LFunctions.riemannZeta_zeroFreeRegion) other than its pole at 1. For Dirichlet L-functions, with one absolute constant, [every zero in the corresponding region](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/Dirichlet.html#TauCeti.LFunctions.dirichletLFunction_zeroFreeRegion) is real and simple and belongs to a real character. The exceptional zero is not excluded.
- **The prime number theorem with error term**: [`ψ(x) = x + O(x exp(−c √log x))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log), deduced from the zeta region.
- **Backlund's bound for `S(T)`**: at every height `T ≥ 2` that is not the ordinate of a zeta zero with `1/2 ≤ Re s < 1`, [`|S(T)| ≤ 2 + log(12T + 60)/log(7/6)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Backlund.html#TauCeti.LFunctions.abs_riemannZetaS_le). This gives the `O(log T)` error term in Riemann–von Mangoldt.
- **The convexity bound**: for a record of finite order without poles near the strip, the continued L-function is [bounded by a power of the analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Convexity.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow), uniformly in the conductor.
- **Hadamard's theorem at order one**: an entire function of order at most one that is nonzero at 0 is [`exp(a + bs)` times the genus-one product over its zeros](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/OrderOne.html#TauCeti.hadamard_of_orderLE_one).

### Notable definitions and infrastructure

- [The entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion) of a record is what every count and factorization is about; a record has [finite order](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/FiniteOrder.html#TauCeti.LFunctions.AnalyticLFunctionData.IsFiniteOrder) when its entire completion does, the hypothesis of convexity and strip growth.
- [The continued L-function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.continuedL) strips off the gamma and conductor factors without dividing junk values. Together with the completion, it has [polynomial growth on vertical strips](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/StripGrowth.html#TauCeti.LFunctions.AnalyticLFunctionData.hasVerticalStripGrowth_entireCompletion).
- [The analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Data/AnalyticConductor/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.analyticConductorAt) is comparable to `N(|t| + 3)^n` on vertical strips [with constants chosen before the record](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Data/AnalyticConductor/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_analyticConductorAt_strip_bounds). This makes convexity uniform in the conductor.

### Roadmap coverage

Layers 0 and 9 are done. The other layers are partial:

- **Layers 1–3**: the [Hecke record](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Hecke/Data/Basic.html#TauCeti.LFunctions.heckeData) now exists, and its conductor lemmas supply the family identification in 2.5. Three pieces are still missing. One is the comparison in 1.6 between `continuedL` and the Hecke L-function. Another is the Hecke case of finite order in 3.1; the Dedekind case is done. I also found no record-level newform specialization for 2.4.
- **Layer 4** has 4.1–4.3, 4.6 and `N±(T) = 2N(T)`. It also has a [uniform band count for primitive Dirichlet L-functions](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Counting/Dirichlet.html#TauCeti.exists_sum_analyticOrderNatAt_LFunction_le_mul_log). It lacks the Dedekind and Hecke local count 4.4 and the bounds for `N(T + 1) − N(T)` and `N(T)` in 4.5.
- **Layer 5**: the uniqueness of the entire logarithm in 5.4 follows from the general fact that [two continuous logarithms differ by a constant in `2πiℤ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/Basic.html#TauCeti.exists_int_forall_eq_add_of_exp_eq). Only the Dedekind and Hecke cases of 5.6–5.6a remain.
- **Layer 6** has the ζ and Dirichlet regions, but not the ray-class 3-4-1, the Dedekind and Hecke regions, the exceptional-zero predicate or the edges 6.5.
- **Layer 7** has 7.1–7.3, the contour expression for `N(T)` and Backlund's bound. It does not yet have the statement of 7.4, or 7.5–7.6.
- **Layer 8** has the rational ψ-form of 8.5, a truncated Perron estimate and the contour estimate for ζ, but not the assembled truncated formula.

## The frontier

- **Riemann–von Mangoldt for ζ (7.4).** Both `N(T)` as a contour integral and the `O(log T)` bound on `S(T)` are in. What remains is the main term `(T/2π) log(T/2πe)` from Stirling, the assembly, and the extension to heights that are ordinates by right-continuity.
- **Local zero counts for the families (4.4–4.5).** What remains is the two-range ratio estimate for Dedekind and Hecke completions, then the summation into the `N(T + 1) − N(T)` and `N(T)` bounds.
- **The truncated explicit formula over ℚ (8.3).** The Perron truncation and the contour estimate for ζ are in; what remains is to combine them.
- **The Hecke clauses of Layers 1, 3 and 5.** With `heckeData` built, what remains is the `continuedL` comparison, finite order from the Hecke Mellin kernels, and the Hadamard corollaries for both families.
- **The Dedekind and Hecke zero-free regions (6.1–6.5).** These need 3-4-1 for ray-class characters at a common modulus, the family versions of 5.6 and the exceptional-zero predicate.
