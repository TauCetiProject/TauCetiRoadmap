<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartIII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 7","remaining":"7.1 Fourier decay for bounded variation, the bounded-variation forms of 7.3 with the windowed error, 7.4 Brown's aliasing bound","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","remaining":"10.3 the logarithmic-derivative bound for Hecke L-functions on a classical region","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","state":"done"}],"readme_sha":"e60f8a3fe6019aa45a4bd53ceb5ce15f5c3709364b84cddf13e3c0c924bf331c","roadmap":"AnalyticNumberTheoryPartIII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: AnalyticNumberTheoryPartIII

This file documents the status of the AnalyticNumberTheoryPartIII roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem, Ingham's transfer from a zero-free region to an error term, is proved. Layers 8, 9, 11, 12 and 13 are done, including Landau's local lemma and both factorial-factorization asymptotics. The second main theorem has not started: the logarithmic-derivative bound for Hecke `L`-functions (10.3). The bounded-variation and aliasing parts of Layer 7 are also still open.

### Named results

- **The transfer theorem in Ingham's form**: take coefficients bounded by `B log(n + 1)` whose Dirichlet series is `G(s) + r/(s − 1)`, with `G` holomorphic and of logarithmic growth on a zero-free region of width `η`. Their partial sums are then `r x + O(x exp(−c ω_η(x)))` ([`norm_sum_sub_mul_le_of_zeroFreeRegion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/SmoothedSum/ZeroFreeRegion.html#TauCeti.LSeries.norm_sum_sub_mul_le_of_zeroFreeRegion)).
- **Erdős problem 392**: the least number of factors at most `n²` whose product is `n!` is `n/2 − n/(2 log n) + o(n/log n)` ([`factorialFactorCount_sq_sub_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FactorialFactorization/Asymptotics.html#Nat.factorialFactorCount_sq_sub_isLittleO)). The companion count with factors at most `n` is `n − n/log n + o(n/log n)` ([`factorialFactorCount_self_sub_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FactorialFactorization/Asymptotics.html#Nat.factorialFactorCount_self_sub_isLittleO)).
- **Landau's local logarithmic-derivative lemma**: take `f` analytic on a disc and bounded on its boundary by `M` times its value at the centre. Then `f′/f`, minus the sum of `m_ρ/(z − ρ)` over the nearby zeros, is bounded ([`norm_logDeriv_sub_finsum_divisor_le_of_two_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocalLogDeriv.html#AnalyticOnNhd.norm_logDeriv_sub_finsum_divisor_le_of_two_mul_le)). A [uniform form for nested radii](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocalLogDeriv.html#TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le) is also available.
- **The rectangle residue theorem**: the four-edge boundary integral of a function meromorphic at finitely many interior points is `2πi` times the sum of its residues, for poles of any order ([`rectangle_boundary_integral_eq_residues`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/Rectangle.html#TauCeti.Contour.rectangle_boundary_integral_eq_residues)).
- **The interval transfer of Goldbach ranges**: suppose every interval `(x(1 − 1/Δ), x]` with `x ≥ x₀` contains a prime. Then a verified even range up to `H` gives the odd range up to `(H − 4)Δ + 4` ([`oddGoldbachUpTo_of_primeGaps`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Goldbach.html#TauCeti.oddGoldbachUpTo_of_primeGaps)).

### Notable definitions and infrastructure

- **Smoothed cutoffs** ([`smoothCutoff`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/SmoothCutoff.html#TauCeti.smoothCutoff)): their Mellin transforms decay uniformly in the smoothing parameter. This is what turns a partial sum into a contour integral with controllable tails.
- **The generalized divisor function** ([`generalizedDivisor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/GeneralizedDivisor.html#TauCeti.ArithmeticFunction.generalizedDivisor)): the multiplicative `d_z`, with `d_{z+w} = d_z ⋆ d_w` and Dirichlet series the Euler-product power `ζ(s)^z`.
- **The waste-and-score of an approximate factorization** ([`factorialFactorizationScore`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FactorialFactorization/Score.html#Nat.factorialFactorizationScore)): this potential decreases monotonically while the prime-exponent imbalance is removed. That reduces an exact factorization of `n!` to a cheap approximate one.

### Roadmap coverage

Layers 9 (Mellin smoothing), 11 (the classical Dirichlet series, with Ramanujan's four-shift identity and the combined 11.4 statements) and 12 (the Hardy–Landau Tauberian theorem) are done.

Layer 8 is done: the residue calculus of 8.1–8.1b, Carathéodory's inequality (8.2) and Landau's lemma (8.3). In the tree, 8.3's uniform constant depends on all three radii rather than on their ratios alone.

Layer 13 is done, both 13.1 with its two asymptotics and 13.2's Goldbach ranges. Its worked examples are not formalized: they use explicit short-interval prime theorems as hypotheses.

Layer 10 has 10.1 and the transfer theorem 10.2, and 10.3 has not started.

Layer 7 has the sine-integral bounds of 7.2 and the Dini-point forms of 7.3, in Laplace and Mellin versions. It lacks Fourier decay for bounded variation (7.1), the bounded-variation forms of 7.3 with the windowed error, and Brown's aliasing bound (7.4).

## The frontier

- **10.3, the bound for Hecke `L`-functions**: `−L′/L = G + δ_χ/(s − 1)` with `|G| ≪ log(|Im s| + 3)` on a classical region. Landau's lemma is now available, so what remains is the argument itself. It runs from the zero-free regions and growth bounds of ZerosOfLFunctions, with the reduction to primitive characters. Combined with 10.2, it gives `ψ(x) = x + O(x exp(−c√log x))`.
- **7.1, Fourier decay for bounded variation**: `‖𝓕f(ξ)‖ ≤ V/(2π|ξ|)` for integrable `f` of total variation `V`, with the companion bound for a derivative of bounded variation.
- **7.3's bounded-variation forms**: principal-value inversion at points of local bounded variation, with its windowed error. This uses 7.1.
- **7.4, Brown's aliasing bound**: the sampling series converges symmetrically, and its error is at most `2 ∫_{|ξ|>W} |G|`, with that constant optimal.
- **13.2's worked examples**: Schoenfeld's, Ramaré–Saouter's and Kadiri–Lumley's intervals fed into the transfer. Each depends on ExplicitPrimeCounting Layer 7 and its named hypotheses.
