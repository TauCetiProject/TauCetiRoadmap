<!--tauceti-status:v1 {"roadmap":"RandomWalksOnFiniteGroups","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: convergence of μ^{*t} to U iff the support generates G and lies in no coset of a proper normal subgroup","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the hypercube walk, its Fourier coefficients 1 − |S|/n, the upper and lower bounds and cutoff at (1/2) n log n","state":"untouched"},{"id":"Layer 4","remaining":"the random transposition measure, the Diaconis–Shahshahani bound (4.2), the fixed-point lower bound (4.3) and cutoff (4.4)","state":"partial"}],"readme_sha":"11e3aef51baf556c304675138dfe001737f40fc194e59980c1feffca5372785a","roadmap":"RandomWalksOnFiniteGroups","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: RandomWalksOnFiniteGroups

This file documents the status of the RandomWalksOnFiniteGroups roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The character-theoretic core is done. Layer 2, the upper bound lemma both for a single measure and for the convolution powers of a measure constant on conjugacy classes, is complete. So is Frobenius's formula at a transposition (4.1). Layer 1 now has convolution powers, the random walk kernel and its distance to stationarity, but not the convergence criterion. Nothing about the hypercube walk (Layer 3) has begun, and neither has anything about the random transposition walk itself (4.2–4.4).

### Named results

- **The upper bound lemma for central measures** — if μ is constant on conjugacy classes, then 4‖μ^{*t} − U‖² ≤ Σ_{χ≠1} χ(1)²|r_χ|^{2t} with r_χ = Σ_g μ(g)χ(g)/χ(1). ([`four_mul_sq_tvDist_mconvolutionPower_div_two_le`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.four_mul_sq_tvDist_mconvolutionPower_div_two_le)).
- **Plancherel's identity for convolution powers** — for the same μ, |G| Σ_g (μ^{*t}(g) − 1/|G|)² equals that character sum exactly ([`card_mul_sum_sq_mconvolutionPower_sub_inv_card_eq`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.card_mul_sum_sq_mconvolutionPower_sub_inv_card_eq)).
- **The Diaconis–Shahshahani upper bound lemma** — for any probability measure ν on a finite group, 4‖ν − U‖² is at most the real part of the Plancherel sum ([`four_mul_sq_tvDist_div_two_le_re_plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.four_mul_sq_tvDist_div_two_le_re_plancherelSum)).
- **Frobenius's formula at a transposition** — n(n − 1) χ^λ((i j)) = 2·(content sum of λ)·χ^λ(1), which gives the eigenvalues r_λ of the random transposition walk ([`mul_spechtChar_swap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Transposition.html#TauCeti.mul_spechtChar_swap)).
- **Distance to stationarity of a random walk on a group** — against a left-invariant law π, the worst-case distance d(n) of the walk is tvDist(μ^{*n}, π)/2, independent of the starting point ([`tvToStationary_multiplicativeWalk`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RandomWalk.html#MeasureTheory.Measure.tvToStationary_multiplicativeWalk)).

### Notable definitions and infrastructure

- **Multiplicative convolution powers** — μ^{*t} on a monoid, the noncommutative form of Tau Ceti's additive powers. Every statement about the walk's law is phrased in terms of them ([`mconvolutionPower`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Convolution/Power.html#MeasureTheory.Measure.mconvolutionPower)).
- **The random walk kernel** — the walk moves from a to a·b with b of law μ. It is a Markov kernel, its n-th power is μ^{*n} translated by the start, and every right-invariant measure is stationary for it. ([`multiplicativeWalk`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RandomWalk.html#MeasureTheory.Measure.multiplicativeWalk)).
- **The Plancherel sum** — the sum over nontrivial irreducible characters of χ(1) Σ_{h,k} ν(h)ν(k)χ(hk⁻¹). For a class function it [reduces to a sum of squared moduli of Fourier coefficients](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/ConjInvariant.html#MeasureTheory.Measure.plancherelSum_eq_sum_sq_norm) ([`plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.plancherelSum)).

### Roadmap coverage

Layer 2 is done: 2.1 (Plancherel's identity and the upper bound lemma) and 2.2 (their form for convolution powers of a measure constant on conjugacy classes) are both proved.

Layer 1 is partial. 1.1 is done in substance: the convolution powers, the walk kernel, the n-step law, and the distance identity against any left-invariant law, with left-invariance of the uniform law supplied. Stationarity is proved for right-invariant measures. The index records no separate right-invariance instance for the uniform law, so U's stationarity rests on that general statement. The convergence criterion 1.2 has not been found in the tree index.

Layer 4 is partial: 4.1 is done, and the random transposition measure, the Diaconis–Shahshahani bound (4.2), the fixed-point lower bound (4.3) and the cutoff (4.4) are absent.

Layer 3 is untouched. The index has no hypercube walk and no lazy walk on (ℤ/2)ⁿ.

## The frontier

- **The Diaconis–Shahshahani bound (4.2)** — define the random transposition measure. Then evaluate r_λ = 1/n + ((n − 1)/n)·χ^λ((1 2))/d_λ through Frobenius's formula, and bound Σ_{λ≠(n)} d_λ² r_λ^{2k} by (A e^{−c})² at k = (n/2)(log n + c). Both inputs, 2.2 and 4.1, are now in place. What remains is reading the irreducible complex characters as Specht characters, plus the analytic estimate over partitions.
- **The hypercube Fourier coefficients and upper bound (3.1, 3.2)** — on (ℤ/2)ⁿ every measure is a class function. The upper bound reduces to showing that μ̂_n(χ_S) = 1 − |S|/n and to the elementary estimate (1 + e^{−2t/n})ⁿ − 1 ≤ exp(e^{−2c}) − 1. The additive walk already exists. The kernel `hypercubeWalk` of MarkovChainMixing does not, so it has to be defined or replaced.
- **The convergence criterion (1.2)** — μ^{*t} → U exactly when the support of μ generates G and lies in no coset of a proper normal subgroup. The forward direction needs irreducibility and aperiodicity from these group conditions, and can then use Tau Ceti's [convergence theorem for irreducible positive-recurrent chains](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Convergence.html#ProbabilityTheory.HasLaw.tendsto_tvDist_map_of_isPositiveRecurrent).
- **The lower bounds (3.3, 4.3)** — the distinguishing-statistic bound ‖μ − ν‖ ≥ 1 − 8/r², and the variance bound for the number of coupons missed, are both still to be proved. Each lower bound needs one of them.
- **Cutoff (3.4, 4.4)** — this combines the matching upper and lower bounds through `mixingTime_le_iff`, which is available. It waits on the four bounds above.
