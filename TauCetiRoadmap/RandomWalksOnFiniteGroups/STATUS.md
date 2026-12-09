<!--tauceti-status:v1 {"roadmap":"RandomWalksOnFiniteGroups","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"convPow, randomWalk and the distance identity (1.1); the generation and normal-coset convergence criterion (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"2.2: the Plancherel sum of μ^{*t} for μ constant on conjugacy classes, Σ_{χ≠1} χ(1)²|r_χ|^{2t}","state":"partial"},{"id":"Layer 3","remaining":"the hypercube walk's Fourier coefficients, upper and lower bounds, and cutoff at (1/2) n log n","state":"untouched"},{"id":"Layer 4","remaining":"Frobenius's formula at a transposition, the Diaconis–Shahshahani bound, the fixed-point lower bound and cutoff","state":"untouched"}],"readme_sha":"11e3aef51baf556c304675138dfe001737f40fc194e59980c1feffca5372785a","roadmap":"RandomWalksOnFiniteGroups","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: RandomWalksOnFiniteGroups

This file documents the status of the RandomWalksOnFiniteGroups roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first half of Layer 2 is done: Plancherel's identity and the Diaconis–Shahshahani upper bound lemma hold for every probability measure on a finite group. The rest of Layer 2 is missing: its form for measures constant on conjugacy classes. Nothing has landed for the random walk itself (Layer 1), the hypercube (Layer 3) or random transpositions (Layer 4).

### Named results

- **The upper bound lemma** — for a probability measure ν on a finite group G, 4‖ν − U‖² ≤ Re(plancherelSum ν), where U is the uniform law and ‖·‖ is total variation normalised to [0, 1] ([`four_mul_sq_tvDist_div_two_le_re_plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.four_mul_sq_tvDist_div_two_le_re_plancherelSum)).
- **Plancherel's identity for a probability measure** — |G| Σ_g (ν(g) − 1/|G|)² equals the Plancherel sum, so the ℓ² distance to uniformity can be read off the nontrivial characters ([`card_mul_sum_sq_sub_inv_card_eq_plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.card_mul_sum_sq_sub_inv_card_eq_plancherelSum)).
- **Plancherel's identity in character form** — for functions f, f′ on G, Σ_i χ_i(1) Σ_{h,x} f(h) f′(x) χ_i(hx⁻¹) = |G| Σ_h f(h) f′(h). This is the column-orthogonality computation behind the identity above, and it lives in the general character table ([`sum_characterDegree_mul_sum_sum_mul_irreducibleCharacter_mul_inv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Table.html#TauCeti.sum_characterDegree_mul_sum_sum_mul_irreducibleCharacter_mul_inv)).

### Notable definitions and infrastructure

- **The Plancherel sum** — the sum over the nontrivial irreducible complex characters χ of χ(1) Σ_{h,k} ν(h)ν(k)χ(hk⁻¹), defined for any measure. Its value for an arbitrary measure, |G| Σ ν(g)² − (Σ ν(g))², is also proved. Item 2.2 has to evaluate this sum for convolution powers ([`plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.plancherelSum)).
- **Total variation against ℓ²** — on a finite type, the squared total variation distance is at most the cardinality times the sum of squared differences of point masses. This Cauchy–Schwarz step turns the ℓ² identity into a total variation bound ([`tvDist_sq_le_card_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.tvDist_sq_le_card_mul_sum_sq)).

### Roadmap coverage

Layer 2 is partial: item 2.1 (the Plancherel sum, the identity and the upper bound lemma) is done, and item 2.2 (the identity for convolution powers of a measure constant on conjugacy classes) is not. Layers 1, 3 and 4 are untouched. No convolution powers or random-walk kernel have landed, and so there is no convergence criterion, no hypercube walk and no random transposition walk, and Frobenius's formula at a transposition is not there either.

## The frontier

- **Convolution powers and the walk (1.1)** — define `convPow` and `randomWalk` and prove that the walk's distance to stationarity is tvDist(μ^{*t}, U)/2. Everything after Layer 2.1 depends on this. It relies on the definitions of distance to stationarity and mixing time from MarkovChainMixing, an open roadmap, which are to be copied into this one.
- **The class-function form of the upper bound lemma (2.2)** — show that for μ constant on conjugacy classes the Plancherel sum of μ^{*t} is Σ_{χ≠1} χ(1)²|r_χ|^{2t}, using the central-character action on irreducible representations. This needs 1.1 for μ^{*t}; the 2.1 half is already in place.
- **Frobenius's formula at a transposition (4.1)** — n(n − 1)χ^λ((i j)) = 2·(content sum of λ)·χ^λ(1). This is pure character theory of S_n, proved by induction with the Murnaghan–Nakayama rule and the hook-length formula. It depends on nothing else in this roadmap, so work on it can start now.
- **The convergence criterion (1.2)** — μ^{*t} → U exactly when the support of μ generates G and lies in no coset of a proper normal subgroup. The forward direction relies on the convergence theorem for irreducible aperiodic chains from MarkovChainsAndRenewal.
- **The two cutoffs (3.4, 4.4)** — the hypercube bounds need 2.2 and a distinguishing-statistic lower bound. For random transpositions, Diaconis and Shahshahani's estimate of the character sum also needs 4.1.
