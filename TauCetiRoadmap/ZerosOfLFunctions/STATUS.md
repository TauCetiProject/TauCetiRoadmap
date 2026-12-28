<!--tauceti-status:v1 {"roadmap":"ZerosOfLFunctions","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the 1.6 comparison of continuedL with the Hecke L-function","state":"partial"},{"id":"Layer 2","remaining":"the record-level newform specialization 2.4","state":"partial"},{"id":"Layer 3","remaining":"the Hecke case of finite order 3.1 (Dedekind done)","state":"partial"},{"id":"Layer 4","remaining":"the low range of 4.4 and its Dedekind and Hecke cases; the N(T + 1) − N(T) and N(T) bounds of 4.5","state":"partial"},{"id":"Layer 5","remaining":"5.6 and 5.6a for the Dedekind and Hecke families","state":"partial"},{"id":"Layer 6","remaining":"3-4-1 for ray-class characters, Dedekind and Hecke regions 6.2-6.4, the exceptional zero 6.3, the edges 6.5","state":"partial"},{"id":"Layer 7","remaining":"the main term and statement of Riemann-von Mangoldt 7.4, and its uniform and corollary forms 7.5-7.6","state":"partial"},{"id":"Layer 8","remaining":"the assembled truncated formula, Weil formula, prime ideal theorem over K with Li(x), ray-class and Chebotarev counts","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"7c3d4d00bc39678c6abe273037887826cb0b5c7e85dd2240f4ad45b373341581","roadmap":"ZerosOfLFunctions","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ZerosOfLFunctions

This file documents the status of the ZerosOfLFunctions roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 9 are done. For ζ and primitive Dirichlet L-functions, most of Layers 1–7 is in place, including Stirling, uniform convexity, Hadamard's factorization, the classical zero-free regions and both error inputs to Riemann–von Mangoldt. The Dedekind and Hecke families are still largely missing. So are the assembled Riemann–von Mangoldt formula and everything in Layer 8 beyond the prime number theorem over ℚ.

### Named results

- **The classical zero-free regions**: ζ has [no zero with `Re s ≥ 1 − c/log(|Im s| + 3)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/RiemannZeta.html#TauCeti.LFunctions.riemannZeta_zeroFreeRegion) other than its pole at 1. For Dirichlet L-functions, with one absolute constant, [every zero in the corresponding region](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/Dirichlet.html#TauCeti.LFunctions.dirichletLFunction_zeroFreeRegion) is real and simple and belongs to a real character. The exceptional zero is not excluded.
- **The prime number theorem with error term**: [`ψ(x) = x + O(x exp(−c √log x))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log).
- **Backlund's bound for `S(T)`**: at every height `T ≥ 2` that is not the ordinate of a zeta zero with `1/2 ≤ Re s < 1`, [`|S(T)| ≤ 2 + log(12T + 60)/log(7/6)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Backlund.html#TauCeti.LFunctions.abs_riemannZetaS_le).
- **The convexity bound**: for a record of finite order without poles near the strip, the continued L-function is [bounded by a power of the analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Convexity.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow), uniformly in the conductor.
- **Hadamard's theorem at order one**: an entire function of order at most one that is nonzero at 0 is [`exp(a + bs)` times the genus-one product over its zeros](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/OrderOne.html#TauCeti.hadamard_of_orderLE_one).

### Notable definitions and infrastructure

- [The entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion) of a record is what every count and factorization is about; a record has [finite order](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/FiniteOrder.html#TauCeti.LFunctions.AnalyticLFunctionData.IsFiniteOrder) when its entire completion does.
- [The analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Data/AnalyticConductor/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.analyticConductorAt) is comparable to `N(|t| + 3)^n` on vertical strips [with constants chosen before the record](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Data/AnalyticConductor/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_analyticConductorAt_strip_bounds). This makes convexity and the local zero count uniform in the conductor.
- **The local zero count at large height**: for records of a fixed degree with bounded gamma shifts, the unit disc about `1/2 + iT` holds [`O(log analyticConductorAt d (iT))` zeros](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Counting/Local.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_zeroCount_entireCompletion_closedBall_le_mul_log) of the entire completion. This is the high range of 4.4, proved through a conductor-power ratio bound and a ratio form of Jensen's bound.

### Roadmap coverage

Layers 0 and 9 are done. The other layers are partial:

- **Layers 1–3**: the [Hecke record](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Hecke/Data/Basic.html#TauCeti.LFunctions.heckeData) exists, and its conductor lemmas supply the family identification in 2.5. Still missing are the 1.6 comparison between `continuedL` and the Hecke L-function, the Hecke case of finite order in 3.1 (the Dedekind case is done), and a record-level newform specialization for 2.4.
- **Layer 4** has 4.1–4.3, 4.6, `N±(T) = 2N(T)` and a [uniform band count for primitive Dirichlet L-functions](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Counting/Dirichlet.html#TauCeti.exists_sum_analyticOrderNatAt_LFunction_le_mul_log). It also has the high-range part of 4.4 for general records. Still missing are the low range of 4.4, its Dedekind and Hecke specializations, and the bounds for `N(T + 1) − N(T)` and `N(T)` in 4.5.
- **Layer 5**: only the Dedekind and Hecke cases of 5.6–5.6a remain.
- **Layer 6** has the ζ and Dirichlet regions, together with Deuring–Heilbronn and Landau–Page results for Dirichlet characters. It lacks 3-4-1 for ray-class characters, the Dedekind and Hecke regions, the family exceptional-zero predicate of 6.3, and the edges 6.5.
- **Layer 7** has 7.1–7.3, the contour expression for `N(T)` and Backlund's bound. It does not yet have the statement of 7.4, or 7.5–7.6.
- **Layer 8** has the rational ψ-form of 8.5, a truncated Perron estimate and the contour estimate for ζ. The truncated formula has not been assembled.

## The frontier

- **Riemann–von Mangoldt for ζ (7.4).** The contour expression for `N(T)` and the bound on `S(T)` are in. What remains is to get the main term `(T/2π) log(T/2πe)` from Stirling, assemble the formula, and pass to ordinate heights by right-continuity.
- **The rest of the local count (4.4–4.5).** What remains is the low range of 4.4, through reflection by the functional equation, and the specialization to the Dedekind and Hecke records. Summing then gives the bounds of 4.5.
- **The truncated explicit formula over ℚ (8.3).** What remains is to combine the Perron truncation with the contour estimate for ζ.
- **The Hecke clauses of Layers 1, 3 and 5.** What remains is the `continuedL` comparison, finite order from the Hecke Mellin kernels, and the Hadamard corollaries for both families.
- **The Dedekind and Hecke zero-free regions (6.1–6.5).** These need 3-4-1 for ray-class characters at a common modulus, the family versions of 5.6 and the exceptional-zero predicate.
