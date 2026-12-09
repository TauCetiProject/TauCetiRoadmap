<!--tauceti-status:v1 {"roadmap":"ExplicitPrimeCounting","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Brun–Titchmarsh with constant 2, the constant C(q, a) and its closed form, half-weight functions, Büthe's transfers","state":"partial"},{"id":"Layer 1","remaining":"state the finite-range, prime-gap and tabulation propositions and the enclosures of γ and B","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the general scheme of §3.1 and its Rosser–Schoenfeld and Dusart instances","state":"untouched"},{"id":"Layer 4","remaining":"the one-sided Rosser–Schoenfeld sums, Ramaré's bounds for the sum of Λ(n)/n, the Meissel–Mertens instances","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"6a3cf674c5f7a27b5c5374f3922f690a45bc611edbb16e58d0423ea9bda2ceeb","roadmap":"ExplicitPrimeCounting","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ExplicitPrimeCounting

This file documents the status of the ExplicitPrimeCounting roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is in place. That covers li, the exact identities linking ψ, θ, π and Li, Chebyshev's weight method, and p_n ∼ n log n. Its headline, the Brun–Titchmarsh inequality with constant 2, has not been started. Layer 4 has only its exact and elementary forms. None of the numerically explicit bounds has landed yet, neither the conditional ones (Schoenfeld, Büthe) nor the unconditional ones (Rosser–Schoenfeld, Dusart and the general scheme).

### Named results

- **The size of the n-th prime** — [p_n ∼ n log n](https://taucetiproject.org/docs/TauCeti/NumberTheory/NthPrime.html#Nat.isEquivalent_nth_prime). It is derived from the prime ideal theorem at ℚ through the identification of the rational prime count with π(⌊x⌋), [`primeCount_rat_univ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/Prime/Rat.html#TauCeti.primeCount_rat_univ).
- **Chebyshev's explicit bounds** — [0.92129 x − 5 log x + 5 ≤ ψ(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.mul_sub_le_psi) holds for x ≥ 30 unconditionally. [ψ(x) ≤ 1.11 x](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.WeightRange.psi_le_mul) holds for every x > 0, assuming the bound on the bounded range up to 11 723.
- **The exact remainder between π and Li** — [π(x) − Li x = (θ(x) − x)/log x + ∫₂ˣ (θ(t) − t)/(t log² t) dt + 2/log 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/ThetaTransfer.html#Chebyshev.primeCounting_sub_logIntegral_eq). From it, the [transfer of a θ-bound to π](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/ThetaTransfer.html#Chebyshev.abs_primeCounting_sub_logIntegral_le) is proved for an arbitrary error function.
- **Soldner's constant** — the unoffset logarithmic integral [has exactly one zero in (1, ∞)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Unoffset.html#TauCeti.Real.existsUnique_li_eq_zero). The library also has li's principal value, its asymptotic expansion and enclosures of li 2.
- **The difference ψ − θ** — [0 ≤ ψ(x) − θ(x) ≤ (log 4)(√x + (log x/log 2 − 2)⁺ x^{1/3})](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/PsiSubTheta.html#Chebyshev.psi_sub_theta_le_log_four_mul) holds unconditionally. It comes with general-input transfers between θ- and ψ-bounds, and with [at most 6x/log x prime powers up to x](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeCounting/PrimePowers.html#TauCeti.card_filter_isPrimePow_le_six_mul_div_log).

### Notable definitions and infrastructure

- [`li`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Unoffset.html#TauCeti.Real.li), defined by the exponential-integral series. With li x = Li x + li 2, it gives the normalisation that Schoenfeld, Büthe, Trudgian and the later bounds are stated in.
- [`Chebyshev.logPsiAP`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/LogPsiAP.html#Chebyshev.logPsiAP), the sum ψ̃(x; q, a) of Λ(n)/n over a residue class. It has Abel summation and a character expansion. Its limit after removing log x/φ(q) is identified [under an integrability hypothesis](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/LogPsiAP.html#Chebyshev.tendsto_logPsiAP_sub_mul_log_sub), which is the first step towards the Mertens constants of progressions.
- [`Chebyshev.WeightRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.WeightRange), the first of the roadmap's finite-range hypotheses stated as a named proposition. Each theorem that uses it carries it explicitly, as the roadmap requires.

### Roadmap coverage

Layer 0 is partial. Several sections are done or nearly done: the ψ − θ section (§0.3), li (§0.3a), the rational adapter and the n-th prime (§0.3b), the remainder identity and its transfers (§0.4, apart from Büthe's two transfers), the ψ-to-θ-and-π scheme (§0.5) and Chebyshev's weight method (§0.8). Still missing are the Brun–Titchmarsh inequality (§0.1), the constant C(q, a) with its closed form (§0.2), the half-weight functions and agreement lemmas (§0.6), and the general-modulus transfer (§0.7). The level-one case of §0.7 is done. Layer 4 is partial: the exact form of ∑ Λ(n)/n and the elementary Mertens bounds valid from x = 1 exist, and the one-sided Rosser–Schoenfeld sums, Ramaré's bounds, the sums of primes and the Riemann hypothesis forms do not. Layers 1, 2, 3, 5, 6 and 7 are untouched. In particular, none of Layer 1's own hypotheses is stated, although the bounded-height hypotheses it cites exist on the supplier side.

## The frontier

- **The Mertens constant of a progression (§§0.2, 0.7)** — the limit is proved only under an integrability hypothesis. What remains is to define C(q, a), discharge that hypothesis through Siegel–Walfisz (AnalyticNumberTheoryPartI §0.32), prove Ramaré's closed form, and state the exact transfer for every modulus.
- **The Brun–Titchmarsh inequality with constant 2 (§0.1)** — nothing yet. The route needs the weighted large sieve of ExplicitZetaBounds §6.5, Büthe's explicit asymptotic for the diagonal sum, and the two finite-range propositions.
- **Half-weight functions and Büthe's transfers (§§0.6, 0.4)** — these close Layer 0. The half-weight functions are the normalisation of the explicit formula that Layer 2 needs.
- **Layer 1's hypotheses** — the finite-range, prime-gap and tabulation propositions and the decimal enclosures of γ and B. They are pure statements, and the theorems of Layers 2–7 take them as hypotheses.
- **The general unconditional scheme (§3.1)** — the roadmap's central result, not begun. It consumes the zero-free regions, zero counts and densities of ExplicitZetaBounds and the explicit formula of ZerosOfLFunctions.
