<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartIII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 7","remaining":"7.1 Fourier decay for bounded variation, the bounded-variation forms of 7.3 and its windowed error, 7.4 aliasing bound","state":"partial"},{"id":"Layer 8","remaining":"8.3 Landau's local logarithmic-derivative lemma","state":"partial"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","remaining":"10.3 the logarithmic-derivative bound for Hecke L-functions, blocked by 8.3","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","remaining":"13.1 upper bounds via waste-and-score and the two asymptotics; 13.2 Goldbach ranges","state":"partial"}],"readme_sha":"e60f8a3fe6019aa45a4bd53ceb5ce15f5c3709364b84cddf13e3c0c924bf331c","roadmap":"AnalyticNumberTheoryPartIII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AnalyticNumberTheoryPartIII

This file documents the status of the AnalyticNumberTheoryPartIII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem is proved: Ingham's transfer from a zero-free region to an error term. Layers 9, 11 and 12 are done, and Layer 8 lacks only Landau's lemma. The second main theorem, the logarithmic-derivative bound for Hecke `L`-functions, has not started. Layers 7 and 13 are partial, and the Goldbach ranges of 13.2 are untouched.

### Named results

- **The transfer theorem in Ingham's form** — consider coefficients bounded by `B log(n + 1)` whose Dirichlet series is `G(s) + r/(s − 1)`, with `G` holomorphic and of logarithmic growth on the region of a width `η ≥ a₀ (log t)^{−A}`. Their partial sums are `r x + O(x exp(−c ω_η(x)))`, where `ω_η` is the Ingham exponent ([`norm_sum_sub_mul_le_of_zeroFreeRegion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/SmoothedSum/ZeroFreeRegion.html#TauCeti.LSeries.norm_sum_sub_mul_le_of_zeroFreeRegion)).
- **The rectangle residue theorem** — the four-edge boundary integral of a function meromorphic at finitely many interior points is `2πi` times the sum of its residues, for poles of any order ([`rectangle_boundary_integral_eq_residues`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/Rectangle.html#TauCeti.Contour.rectangle_boundary_integral_eq_residues)).
- **Ramanujan's four-shift identity** — `Σ σ_α(n) σ_β(n) n^{−s} = ζ(s)ζ(s − α)ζ(s − β)ζ(s − α − β)/ζ(2s − α − β)` on the half-plane of absolute convergence, for complex shifts ([`LSeries_sigmaC_mul_sigmaC`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Divisor/Ramanujan.html#TauCeti.LSeries.LSeries_sigmaC_mul_sigmaC)).
- **The Dirichlet series of `d_z`** — for every complex `z` and `Re s > 1`, `Σ d_z(n) n^{−s}` converges absolutely to `ζ(s)^z`, taken through the Euler-product logarithm and not the principal power ([`LSeriesHasSum_generalizedDivisor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Divisor/Generalized.html#TauCeti.LSeries.LSeriesHasSum_generalizedDivisor)).
- **The Hardy–Landau Tauberian theorem** — Cesàro convergence of the partial sums together with `n a_n ≥ −K` gives ordinary convergence ([`tendsto_of_cesaro_of_mul_ge`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Cesaro/Tauberian.html#TauCeti.tendsto_of_cesaro_of_mul_ge)).

### Notable definitions and infrastructure

- **Smoothed cutoffs** ([`smoothCutoff`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/SmoothCutoff.html#TauCeti.smoothCutoff)) — their Mellin transforms decay uniformly in the smoothing parameter. This is what lets a partial sum become a contour integral with controllable tails.
- **The Ingham exponent** ([`inghamExponent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/InghamExponent.html#TauCeti.inghamExponent)) — the saving that a zero-free width buys. It has the lower bound `c₁ (log x)^{1/(1+A)}` that absorbs the logarithmic losses in the transfer theorem.
- **The generalized divisor function** ([`generalizedDivisor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/GeneralizedDivisor.html#TauCeti.ArithmeticFunction.generalizedDivisor)) — the multiplicative `d_z` with `d_z(p^a)` the multiset coefficient. It satisfies `d_{z+w} = d_z ⋆ d_w`, has `d_{−1} = μ`, and is dominated by `ζ^k` whenever `|z| ≤ k`.

### Roadmap coverage

Layers 9 (Mellin smoothing), 11 (the classical Dirichlet series, including the combined 11.4 statements) and 12 (Cesàro summability) are done. Layer 8 is done except for Landau's lemma (8.3). It has the residue calculus of 8.1–8.1b and Carathéodory's inequality with the derivative form of Borel–Carathéodory (8.2). In Layer 10, 10.1 and the transfer theorem 10.2 are done, and 10.3 has not started. Layer 7 has the sine-integral bounds of 7.2 and the Dini-point forms of 7.3, in both Laplace and Mellin versions. It lacks Fourier decay for bounded variation (7.1), the bounded-variation forms of 7.3 with the windowed error, and the aliasing bound (7.4). In Layer 13, 13.1 has `factorialFactorCount`, the API the roadmap lists, and lower bounds for both asymptotics, including the lower half of Erdős problem 392. The upper bounds and the asymptotic statements are missing, and 13.2 is untouched.

## The frontier

- **8.3, Landau's logarithmic-derivative lemma** — the norm bound `|f′/f − Σ_ρ m_ρ/(z − ρ)| ≤ CM/R` against the full local zero sum. With 8.2 now in place, this needs the Jensen zero count of ZerosOfLFunctions §4.3 and a holomorphic logarithm on the zero-free disc.
- **10.3, the bound for Hecke `L`-functions** — `−L′/L = G + δ_χ/(s − 1)` with `|G| ≪ log(|Im s| + 3)` on a classical region. This is blocked by 8.3, and it also uses the zero-free regions and growth bounds of ZerosOfLFunctions. Combined with 10.2, it gives `ψ(x) = x + O(x exp(−c√log x))`.
- **13.1's upper bounds** — the waste-and-score reduction, the initial factorization `A₀` with its balance bounds, and the five-term score estimate. Stirling then gives `factorialFactorCount n n ≤ n − n/log n + o(n/log n)`, and pairing gives the `n²` case. Both asymptotic statements can then be assembled from these and the lower bounds that are already proved.
- **13.2, Goldbach ranges** — define `EvenGoldbachUpTo` and `OddGoldbachUpTo` and prove the interval transfer. This is elementary and independent of the rest of the roadmap.
- **Layer 7's bounded-variation targets** — Fourier decay `‖𝓕f(ξ)‖ ≤ V/(2π|ξ|)` (7.1), then the bounded-variation forms of 7.3 with the windowed error, which use 7.1, and Brown's aliasing bound (7.4).
