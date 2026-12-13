<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartI","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.1, 0.24, 0.31b as corollaries of §0.34; the character PNT §0.18 with §0.28 and Siegel–Walfisz §0.32; Siegel's q^(−ε) form; Rosser–Schoenfeld bounds","state":"partial"},{"id":"Layer 1","remaining":"every section; nearest are the cosecant bound at the extremizer for §1.5a and the half-interval explicit formula §1.4","state":"partial"},{"id":"Layer 2","remaining":"the rest of §2.18a (induction, Brauer continuation), the Bessel ODE, Eisenstein series, Hecke continuation, Zaman's bound, Brauer–Siegel","state":"partial"},{"id":"Layer 3","remaining":"Atkinson's formula and the zeta moments, Shiu and Halász bounds, Dickman's asymptotic, the Beurling PNT, Landau–Ramanujan","state":"partial"}],"readme_sha":"0d099093ddd091ef1e976e7bcdc775364249bd1a6a9c83977ba83d18be4643b1","roadmap":"AnalyticNumberTheoryPartI","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: AnalyticNumberTheoryPartI

This file documents the status of the AnalyticNumberTheoryPartI roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The central theorem, the uniform exclusion of Landau–Siegel zeros, is proved, and its first consequences now stand on it: Siegel's theorem, the exception-free zero-free region and the bounded-height Landau–Page theorem. The prime-counting consequences, Siegel–Walfisz among them, have not begun. Layer 3's elementary and definitional sections are largely done, but not its mean-value theorems and moments. Layers 1 and 2 have only isolated ingredients.

### Named results

- **The uniform exclusion of Landau–Siegel zeros** — there is an absolute `c > 0` with `(1 − β) log q ≥ c` for every real zero `β` of `L(s, χ)` and every primitive nonprincipal quadratic character `χ` of conductor `q`, with no conductors set aside. The constant is existential in Lean, so its effectivity is not expressed ([`landau_siegel_exclusion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/LandauSiegel.html#TauCeti.landau_siegel_exclusion)).
- **Siegel's theorem** — `L(1, χ) ≥ c/log N` for every nonprincipal quadratic character of level `N`, primitive or not, with one absolute `c`. The exclusion theorem removes the exceptional character ([`quadratic_LFunction_one_lower_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/EffectiveSiegel.html#TauCeti.quadratic_LFunction_one_lower_bound)).
- **The classical zero-free region for Dirichlet `L`-functions** — every zero of `L(s, χ)`, for nonprincipal `χ` of level `q`, has `Re ρ ≤ 1 − c/log(q(|Im ρ| + 3))`, with no exceptional zero allowed ([`exists_pos_re_le_one_sub_div_log_of_LFunction_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/ExceptionFree.html#TauCeti.LFunctions.exists_pos_re_le_one_sub_div_log_of_LFunction_eq_zero)).
- **The bounded-height Landau–Page theorem** — for `T ≥ 2`, no primitive character of modulus at most `T` has a zero with `|Im ρ| ≤ T` and `Re ρ > 1 − c/log T` ([`landau_page_bounded_height`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/ZeroFreeRegion/ExceptionFree.html#TauCeti.LFunctions.landau_page_bounded_height)).
- **Hadamard's factorization theorem** — a nonzero entire function of order at most `ρ` is `z^m e^(P(z))` times the genus-`⌊ρ⌋` canonical product over its zeros ([`finite_order_hadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/FiniteOrder.html#TauCeti.finite_order_hadamard)).

### Notable definitions and infrastructure

- **The Artin local polynomial** [`localPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArtinRepresentation/LocalPolynomial.html#TauCeti.ArtinRep.localPolynomial) is `det(1 − TΦ | V^I)` on inertia invariants, at ramified places too. It is independent of the prime and the Frobenius lift, and its roots are roots of unity. Artin `L`-functions are built from it in §2.18a.
- **The Dickman function** [`dickman`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Dickman.html#TauCeti.dickman) is the unique solution of `u ρ′(u) = −ρ(u − 1)`. It sets up the asymptotic `Ψ(x, x^(1/u)) ~ ρ(u) x`.
- **The Halász coefficient class** [`HalaszCoefficientClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HalaszClass/Basic.html#TauCeti.HalaszCoefficientClass) consists of the multiplicative `f` whose `−L′/L` coefficients are bounded by `κΛ`. It is the hypothesis class of the Shiu and Halász bounds.

### Roadmap coverage

**Layer 0 is partial.** Done: §0.4; §§0.10–0.12 with §§0.11a–0.11d; §§0.14, 0.15, 0.17 and 0.21–0.23; §0.25 under its finite-range hypothesis; §§0.26, 0.29, 0.33, 0.33a; §0.34 with §§0.34a–0.34c; and now §0.6 and the main statement of §0.9. Siegel's `q^(−ε)` corollary and §0.9's fundamental-discriminant reading are not stated. §0.30a and §0.31b remain partial. Open: §§0.1, 0.24, the character prime-number estimate §0.18 with §§0.28 and 0.32, and the Rosser–Schoenfeld-type bounds. **Layer 1 is partial, by ingredients only.** It has a half-interval Perron formula, Hilbert forms for the mean square, an additive large sieve and now the spectral reduction of the weighted Hilbert inequality, but no section is complete. **Layer 2 is partial.** It has the quadratic class-number values at one, §2.1a except the Bessel equation, the lower Artin conductor, and now the first bullet of §2.18a in part. Hecke and Artin continuation, Zaman's bound and Brauer–Siegel are open. **Layer 3 is partial.** §§3.4, 3.5, 3.7, 3.8, 3.10, 3.11, 3.18–3.22, 3.25, 3.27–3.29, 3.35, 3.38–3.40 and 3.43 are done, among others, and §3.23 has its Atkinson cutoff. The moments of `ζ`, Shiu and Halász, Dickman's asymptotic, the Beurling prime number theorem and Landau–Ramanujan are open.

## The frontier

- **The exceptional predicate and the uniform gap (§§0.1, 0.24, 0.31b)** — with §0.34 in place, the `c`-exceptional predicate is empty up to the exclusion constant, §0.24 holds vacuously, and §0.31b's gap `1 − β ≥ c/log q` is the exclusion theorem read off. All three are short corollaries.
- **The character prime-number estimate and Siegel–Walfisz (§§0.18, 0.28, 0.32)** — the exception-free zero-free region is now in. What remains is the explicit-formula argument that turns it into the bound for `Σ χ(m)Λ(m)`, then the interval estimate and Siegel–Walfisz.
- **The weighted Hilbert inequality (§1.5a)** — the reduction to an extremizing weighted eigenvector is in. The bound at that eigenvector, then doubling and the `ε`-limit, remain. §1.5's mean square and the half-interval explicit formula of §1.4 wait on it.
- **Artin `L`-functions (§2.18a)** — the local polynomials and their basic invariance are in. Multiplicativity in direct sums, induction at every place and Brauer continuation remain.
- **Atkinson's formula (§3.23)** — the summation cutoff is in. The amplitude and phases, the two Atkinson sums and the formula itself remain; the explicit remainder bound also carries `BBRFiniteInput`.
