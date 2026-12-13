<!--tauceti-status:v1 {"roadmap":"ExplicitPrimeCounting","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Brun–Titchmarsh with constant 2 (weighted large sieve, diagonal asymptotic), C(q, a) and §0.7, Büthe's transfers, §0.6 agreement lemmas","state":"partial"},{"id":"Layer 1","remaining":"the remaining finite-range propositions, gap bounds and tables, progression tabulations, enclosures of γ and B","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the general scheme of §3.1 and its Rosser–Schoenfeld and Dusart instances","state":"untouched"},{"id":"Layer 4","remaining":"one-sided Rosser–Schoenfeld sums, Ramaré's bounds, Vanlalngaia's zero-free-region corollaries, sums of primes, RH forms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"6a3cf674c5f7a27b5c5374f3922f690a45bc611edbb16e58d0423ea9bda2ceeb","roadmap":"ExplicitPrimeCounting","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: ExplicitPrimeCounting

This file documents the status of the ExplicitPrimeCounting roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's carriers and exact identities are mostly in place, including the half-weight functions. Its headline, the Brun–Titchmarsh inequality with constant 2, has two of its sieve steps but not the inequality. Vanlalngaia's explicit form of Mertens' second theorem is the first of the roadmap's suggested headline theorems to be proved, conditionally on its θ-input and its finite range. None of the numerically explicit ψ- and θ-bounds of Layers 2 and 3 has begun, conditional or unconditional.

### Named results

- **Vanlalngaia's explicit second theorem of Mertens**: [|∑_{p ≤ x} 1/p − log log x − B| ≤ 4/log³ x for x ≥ 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/ThetaTransfer.html#TauCeti.VanlalngaiaRange.abs_sum_primesLE_inv_sub_log_log_sub_le), with 2.3 from x = 1000 and 1 from x = 24 284. It assumes |θ(t) − t| ≤ t/log³ t beyond 89 967 803 and the finite-range proposition [`VanlalngaiaRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/ThetaTransfer.html#TauCeti.VanlalngaiaRange) below it. It is an instance of the [general transfer of a θ-bound to the sum of 1/p](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/ThetaTransfer.html#TauCeti.abs_sum_primesLE_inv_sub_log_log_sub_meisselMertensConstant_le).
- **Montgomery's inequality for a squarefree modulus**: when a sequence avoids prescribed residue classes modulo each prime p ∣ q, the [square of its sum is controlled by its exponential sums at the reduced fractions a/q](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LargeSieve/ForbiddenResidues.html#TauCeti.prod_card_div_mul_norm_sum_sq_le_sum_units).
- **The exact remainder between π and Li**: [π(x) − Li x = (θ(x) − x)/log x + ∫₂ˣ (θ(t) − t)/(t log² t) dt + 2/log 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/ThetaTransfer.html#Chebyshev.primeCounting_sub_logIntegral_eq).
- **Chebyshev's explicit bounds**: [0.92129 x − 5 log x + 5 ≤ ψ(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.mul_sub_le_psi) for x ≥ 30 holds unconditionally, and [ψ(x) ≤ 1.11 x](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.WeightRange.psi_le_mul) holds under a finite range up to 11 723.
- **The size of the n-th prime**: [p_n ∼ n log n](https://taucetiproject.org/docs/TauCeti/NumberTheory/NthPrime.html#Nat.isEquivalent_nth_prime).

### Notable definitions and infrastructure

- The half-weight functions ψ₀, θ₀, π₀ and π*₀, for example [`psiHalf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/HalfWeight.html#TauCeti.psiHalf). Each equals the average of its step function and the left limit. Bounds on intervals (a, x] pass to them, and π*₀ has [Abel summation against ψ₀](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/HalfWeight.html#TauCeti.riemannPrimeCountHalf_eq_psiHalf_div_log_add_integral). This is the normalisation that Büthe's statements and the explicit formula of Layer 2 use.
- [`li`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Unoffset.html#TauCeti.Real.li), the unoffset logarithmic integral, the normalisation in which Schoenfeld, Büthe and Trudgian state their bounds.
- [`weightedSieveDiagonal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/Weighted.html#TauCeti.weightedSieveDiagonal), Montgomery–Vaughan's weighted diagonal sum L_k(Q). Since dropping the coprimality condition costs at most k/φ(k), the Brun–Titchmarsh count reduces to a statement about y/k alone.

### Roadmap coverage

Layer 0 is partial. The following parts are done: ψ − θ (§0.3), li (§0.3a), the n-th prime (§0.3b), the remainder identity and its transfers apart from Büthe's two (§0.4), the ψ-to-θ-and-π scheme (§0.5), the half-weight functions of §0.6, and Chebyshev's weight method (§0.8). The agreement lemmas of §0.6 are not established here. Brun–Titchmarsh (§0.1) has Montgomery's inequality and the coprime reduction of the diagonal. The constant C(q, a) (§0.2) and the general-modulus transfer (§0.7) are missing. Layer 1 is partial: `VanlalngaiaRange` is stated, and §1.4 has the first prime before a gap together with its small values and parity facts. The other finite-range propositions, the gap bounds and tables, the progression tabulations and the enclosures of γ and B are not. Layer 4 is partial: the exact forms of ∑ Λ(n)/n and ∑ 1/p, the elementary Mertens bounds and Vanlalngaia's headline are done. Still missing are the one-sided Rosser–Schoenfeld sums, Ramaré's bounds, Vanlalngaia's zero-free-region corollaries, the sums of primes and the Riemann-hypothesis forms. Layers 2, 3, 5, 6 and 7 are untouched.

## The frontier

- **The Brun–Titchmarsh inequality with constant 2 (§0.1)**: this still needs the weighted large sieve with c = 3/2 from ExplicitZetaBounds §6.5, Büthe's explicit asymptotic for the diagonal sum S(u), the two finite-range propositions, and the final one-variable inequality.
- **Büthe's transfers (§0.4)**: the √x-normalised transfer and the positivity transfer. With these, the identities part of Layer 0 is closed.
- **The Mertens constant of a progression (§§0.2, 0.7)**: the limit of [`logPsiAP`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/LogPsiAP.html#Chebyshev.logPsiAP) is known only under an integrability hypothesis. That hypothesis has to be discharged via Siegel–Walfisz before C(q, a), Ramaré's closed form and the exact transfer can follow.
- **The rest of Layer 1**: the finite-range, prime-gap and tabulation propositions and the decimal enclosures of γ and B. These are pure statements; the gap tables can now be phrased through the first prime before a gap.
- **The general unconditional scheme (§3.1)**: the roadmap's central result, not begun. It needs the zero-free regions, zero counts and densities of ExplicitZetaBounds and the explicit formula of ZerosOfLFunctions. Until it lands, Vanlalngaia's θ-input remains an assumption rather than Dusart's row (3, 1, 89 967 803).
