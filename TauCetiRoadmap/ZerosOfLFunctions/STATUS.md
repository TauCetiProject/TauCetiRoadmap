<!--tauceti-status:v1 {"roadmap":"ZerosOfLFunctions","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"continuedL comparison with the Hecke L-function in 1.6; no Hecke record exists yet","state":"partial"},{"id":"Layer 2","remaining":"Hecke conductor identification in 2.5","state":"partial"},{"id":"Layer 3","remaining":"the Hecke case of finite order 3.1 (Dedekind proved on the pole-cleared completion)","state":"partial"},{"id":"Layer 4","remaining":"family local counts 4.4 and the N(T + 1) − N(T) and N(T) bounds of 4.5","state":"partial"},{"id":"Layer 5","remaining":"entire-logarithm uniqueness 5.4; 5.6 and 5.6a for the Dedekind and Hecke families","state":"partial"},{"id":"Layer 6","remaining":"3-4-1 for ray-class characters, Dedekind and Hecke regions 6.2-6.4, the exceptional zero 6.3, the edges 6.5","state":"partial"},{"id":"Layer 7","remaining":"Riemann-von Mangoldt 7.4 (the S(T) bound and main term) and its uniform and corollary forms 7.5-7.6","state":"partial"},{"id":"Layer 8","remaining":"the assembled truncated formula, Weil formula, prime ideal theorem over K with Li(x), ray-class and Chebotarev counts","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"31d3f1ca9a2b26cb2e6b8d392261298b10a9a4b9b51cfa542ce5d568d240f614","roadmap":"ZerosOfLFunctions","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: ZerosOfLFunctions

This file documents the status of the ZerosOfLFunctions roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 9 are done. For ζ and primitive Dirichlet L-functions, most of Layers 1–6 is in place: Stirling, uniform convexity, strip growth of the completion, Hadamard's factorization and the classical zero-free regions. The main gaps are the Dedekind and Hecke families, bounds on zero counts, Riemann–von Mangoldt itself, and everything in Layer 8 beyond the prime number theorem over ℚ.

### Named results

- **The classical zero-free regions** — ζ has [no zero with `Re s ≥ 1 − c/log(|Im s| + 3)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/RiemannZeta.html#TauCeti.LFunctions.riemannZeta_zeroFreeRegion) other than its pole at 1. For Dirichlet L-functions, with one absolute constant, [every zero in the corresponding region](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/Dirichlet.html#TauCeti.LFunctions.dirichletLFunction_zeroFreeRegion) is real and simple and belongs to a real character. The exceptional zero is not excluded.
- **The prime number theorem with error term** — [`ψ(x) = x + O(x exp(−c √log x))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log), deduced from the zeta region.
- **The convexity bound** — for a record of finite order without poles near the strip, the continued L-function is [bounded by a power of the analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Convexity.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow), uniformly in the conductor. A companion form holds [above the poles](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/StripGrowth.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow_of_le_abs_im). For primitive Dirichlet characters this gives [`‖L(1/2 + it, χ)‖ ≤ C (q(|t| + 3))^(1/4 + ε)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/Convexity.html#TauCeti.exists_norm_LFunction_one_half_add_mul_I_le_rpow).
- **Growth of the completion on vertical strips** — under finite order and the functional equation, [the completed function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/StripGrowth.html#TauCeti.LFunctions.AnalyticLFunctionData.hasVerticalStripGrowth_completed) and [the entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/StripGrowth.html#TauCeti.LFunctions.AnalyticLFunctionData.hasVerticalStripGrowth_entireCompletion) are bounded at large height on every closed vertical strip by a power of `1 + |Im s|`.
- **Hadamard's theorem at order one** — an entire function of order at most one that is nonzero at 0 is [`exp(a + bs)` times the genus-one product over its zeros](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/OrderOne.html#TauCeti.hadamard_of_orderLE_one).

### Notable definitions and infrastructure

- [The entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion) of a record is the object that every count, factorization and order statement is about. For ζ it [vanishes exactly at the zeta zeros of positive real part](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Basic.html#TauCeti.LFunctions.zetaEntireCompletion_eq_zero_iff).
- [The continued L-function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.continuedL) of a record strips the gamma and conductor factors without dividing junk values. Convexity and strip growth are stated for it.
- [Titchmarsh's `S(T)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Argument.html#TauCeti.LFunctions.riemannZetaS) is the argument term in the Riemann–von Mangoldt formula. Along the same path, [`π N(T)` is the imaginary part of the logarithmic-derivative integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Contour.html#TauCeti.LFunctions.pi_mul_zeroCountingFunction_eq_im_integral_logDeriv_zetaEntireCompletion) of ζ's entire completion at every height avoiding zero ordinates.

### Roadmap coverage

Layers 0 and 9 are done. The other layers are partial:

- **Layers 1 and 2** lack only their Hecke clauses: the comparison of `continuedL` with the Hecke L-function (1.6) and the Hecke conductor identification (2.5). No Hecke record exists yet.
- **Layer 3** has 3.2–3.5, including the wide-strip corollary of 3.4. Of 3.1, it has only the Dedekind case. The Hecke case is missing.
- **Layer 4** has 4.1–4.3, the Nevanlinna comparison 4.6 and the identity `N±(T) = 2N(T)` from 4.5. It has no local count (4.4) and no bound for `N(T + 1) − N(T)` or `N(T)`.
- **Layer 5** lacks uniqueness of the entire logarithm (5.4) and the Dedekind and Hecke cases of 5.6–5.6a.
- **Layer 6** has the ζ and Dirichlet regions and the direct Dirichlet exports (6.4a). It lacks 3-4-1 for ray-class characters, the Dedekind and Hecke regions, the exceptional zero and the edges 6.5.
- **Layer 7** has 7.1–7.3 and the contour expression for `N(T)`, but not 7.4–7.6.
- **Layer 8** has the rational ψ-form of 8.5. Over ℚ it also has a uniform truncated Perron estimate and the contour estimate for ζ, but not the assembled truncated formula.

## The frontier

- **Riemann–von Mangoldt for ζ (7.4).** `N(T)` is now a contour integral along the `S(T)` path, and the wide-strip bound is available. What remains is the main term from Stirling and the `O(log T)` bound on `S(T)`, which needs the local count 4.4.
- **Local zero counts (4.4–4.5).** The inputs are available. What remains is the two-range ratio estimate on the sphere and the summation into the bounds for `N(T + 1) − N(T)` and `N(T)`.
- **The truncated explicit formula over ℚ (8.3).** The Perron truncation and the contour estimate for ζ are in. What remains is to combine them into `chebyshevPsi_explicitFormula`. Weil's formula and general number fields come after.
- **The Hecke record.** Most of the remaining family clauses in Layers 1–3 and 5 need `heckeData χ`, which has not been built.
- **The Dedekind and Hecke zero-free regions (6.1–6.4).** These need 3-4-1 for ray-class characters at a common modulus, the family versions of 5.6 and an exceptional-zero predicate.
