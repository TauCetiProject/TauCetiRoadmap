<!--tauceti-status:v1 {"roadmap":"ZerosOfLFunctions","to_sha":"0c703d54281890e99b303ac2f25914c965a19b0a","ts":"2026-12-02T14:22:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"continuedL comparison with the Hecke L-function in 1.6; no Hecke record exists yet","state":"partial"},{"id":"Layer 2","remaining":"Hecke conductor identification in 2.5","state":"partial"},{"id":"Layer 3","remaining":"3.1 for Hecke (Dedekind proved on the pole-cleared completion), the wide-strip corollary of 3.4, completed strip growth 3.5","state":"partial"},{"id":"Layer 4","remaining":"family local counts 4.4, the bounds of 4.5 and the identity N±(T) = 2N(T)","state":"partial"},{"id":"Layer 5","remaining":"entire-logarithm uniqueness 5.4; 5.6 and 5.6a for the Dedekind and Hecke families","state":"partial"},{"id":"Layer 6","remaining":"3-4-1 for ray-class characters, Dedekind and Hecke regions 6.2-6.4, the exceptional zero 6.3, the edges 6.5","state":"partial"},{"id":"Layer 7","remaining":"Riemann-von Mangoldt 7.4 and its uniform and corollary forms 7.5-7.6","state":"partial"},{"id":"Layer 8","remaining":"contour shift, truncated and Weil formulas, prime ideal theorem over K with Li(x), ray-class and Chebotarev counts","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"31d3f1ca9a2b26cb2e6b8d392261298b10a9a4b9b51cfa542ce5d568d240f614","roadmap":"ZerosOfLFunctions","to_sha":"0c703d54281890e99b303ac2f25914c965a19b0a"}-->
# Status: ZerosOfLFunctions

This file documents the status of the ZerosOfLFunctions roadmap up until `0c703d5` (2026-12-02T14:22:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 9 are done. Everything Layers 1–7 need for ζ and for primitive Dirichlet L-functions is now largely in place: Stirling, the continued L-function, uniform convexity, Hadamard's factorization and the classical zero-free regions. What is missing is mostly the Dedekind and Hecke families, the zero-counting bounds and Riemann–von Mangoldt. Layer 8 has only the prime number theorem over ℚ with de la Vallée Poussin's error term.

### Named results

- **The de la Vallée Poussin zero-free region for ζ** — there is `c > 0` such that [ζ has no zero with `Re s ≥ 1 − c/log(|Im s| + 3)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/RiemannZeta.html#TauCeti.LFunctions.riemannZeta_zeroFreeRegion) other than its pole at 1.
- **The zero-free region for Dirichlet L-functions** — with one absolute constant, [every zero with `Re ρ ≥ 1 − c/log(q(|Im ρ| + 3))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/Dirichlet.html#TauCeti.LFunctions.dirichletLFunction_zeroFreeRegion) is real and simple and belongs to a real character; the exceptional zero is not excluded.
- **The prime number theorem with error term** — [`ψ(x) = x + O(x exp(−c √log x))`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log), deduced from the zeta region.
- **The convexity bound** — for a record of finite order without poles near the strip, the continued L-function is [bounded by a power of the analytic conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Convexity.html#TauCeti.LFunctions.AnalyticLFunctionData.exists_norm_continuedL_le_analyticConductorAt_rpow), uniformly in the conductor. For primitive Dirichlet characters this gives [`‖L(1/2 + it, χ)‖ ≤ C (q(|t| + 3))^(1/4 + ε)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/Convexity.html#TauCeti.exists_norm_LFunction_one_half_add_mul_I_le_rpow).
- **Hadamard's theorem at order one** — an entire function of order at most one that is nonzero at 0 is [`exp(a + bs)` times the genus-one product over its zeros](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/OrderOne.html#TauCeti.hadamard_of_orderLE_one). It is instantiated for ξ and for every primitive Dirichlet completion.

### Notable definitions and infrastructure

- [The entire completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion) of a record is the object that every count, factorization and order statement is about.
- [The continued L-function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Continued/Basic.html#TauCeti.LFunctions.AnalyticLFunctionData.continuedL) of a record removes the gamma and conductor factors without dividing junk values. Convexity and the comparison with Mathlib's `L(s, χ)` are stated in terms of it.
- [Titchmarsh's `S(T)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Argument.html#TauCeti.LFunctions.riemannZetaS) is the argument term in the Riemann–von Mangoldt formula. It is shown equal to the variation of any continuous argument of ζ along the standard path.

### Roadmap coverage

Layers 0 and 9 are done. Layer 9 now has GRH as a proposition for the Dedekind and Hecke families. It is stated on the continued functions in the open strip.

The other layers are partial:

- **Layer 1** is complete except for the comparison of `continuedL` with the Hecke L-function. No Hecke record exists yet.
- **Layer 2** lacks the Hecke conductor identification of 2.5.
- **Layer 3** has 3.2–3.4. Of 3.1, it has only the Dedekind case, proved for the pole-cleared completed Dedekind zeta function. It lacks the Hecke case of 3.1, the wide-strip corollary of 3.4 and strip growth 3.5.
- **Layer 4** has 4.1–4.3 and the Nevanlinna comparison 4.6, but no local count (4.4) and no bound for `N(T)` (4.5).
- **Layer 5** lacks uniqueness of the entire logarithm (5.4) and the Dedekind and Hecke cases of 5.6–5.6a. The ζ case of 5.6a is in.
- **Layer 6** has the ζ and Dirichlet regions and the direct Dirichlet exports (6.4a). It lacks 3-4-1 for ray-class characters, the Dedekind and Hecke regions, the exceptional-zero predicate and the edges 6.5.
- **Layer 7** has 7.1–7.3 and lacks 7.4–7.6.
- **Layer 8** has only the rational ψ-form of 8.5.

## The frontier

- **Riemann–von Mangoldt for ζ (7.4).** `S(T)` and the argument-variation form of the argument principle are in place. What remains is the `O(log T)` bound on `S(T)`, which needs the local count 4.4 and the wide-strip corollary of 3.4.
- **Local zero counts (4.4–4.5).** Jensen's bound, Stirling for the record and the convexity bound are all available. What remains is the two-range ratio estimate on the sphere and the summation into `N(T + 1) − N(T)` and `N(T)` bounds.
- **The Hecke record.** Most remaining family clauses in Layers 1–3 and 5 need `heckeData χ`, which has not been built. These are `continuedL`, the conductor, finite order 3.1, and 5.6–5.6a. Dedekind already has its record and its order bound.
- **The Dedekind and Hecke zero-free regions (6.1–6.4).** These need the 3-4-1 inequality for ray-class characters presented at a common modulus. They also need the family versions of 5.6 and an exceptional-zero predicate.
- **The explicit formula and prime ideal counts (8.2–8.5).** Over ℚ the ψ-form is proved. Still missing are the contour shift, Weil's formula, the `Li(x)` form and the extension to a general number field.
