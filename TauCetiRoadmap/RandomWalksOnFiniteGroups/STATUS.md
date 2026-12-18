<!--tauceti-status:v1 {"roadmap":"RandomWalksOnFiniteGroups","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"convPow, randomWalk and the distance identity (1.1); the generation and normal-coset convergence criterion (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"2.2: the Plancherel sum of μ^{*t} for μ constant on conjugacy classes, Σ_{χ≠1} χ(1)²|r_χ|^{2t}","state":"partial"},{"id":"Layer 3","remaining":"the hypercube walk's Fourier coefficients, upper and lower bounds, and cutoff at (1/2) n log n","state":"untouched"},{"id":"Layer 4","remaining":"the random transposition measure, the Diaconis–Shahshahani bound (4.2), the fixed-point lower bound (4.3) and cutoff (4.4)","state":"partial"}],"readme_sha":"11e3aef51baf556c304675138dfe001737f40fc194e59980c1feffca5372785a","roadmap":"RandomWalksOnFiniteGroups","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: RandomWalksOnFiniteGroups

This file documents the status of the RandomWalksOnFiniteGroups roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two pieces of character theory are done: the Diaconis–Shahshahani upper bound lemma for a single probability measure on a finite group (2.1) and Frobenius's formula for the characters of S_n at a transposition (4.1). Nothing yet involves an actual walk. There are no convolution powers or random-walk kernel (Layer 1), no form of the upper bound lemma for measures constant on conjugacy classes (2.2), no hypercube walk (Layer 3), and no random transposition walk or cutoff (4.2–4.4).

### Named results

- **The upper bound lemma** — for a probability measure ν on a finite group G, 4‖ν − U‖² is at most the real part of the Plancherel sum, where U is the uniform law and ‖·‖ is total variation normalised to [0, 1] ([`four_mul_sq_tvDist_div_two_le_re_plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.four_mul_sq_tvDist_div_two_le_re_plancherelSum)).
- **Plancherel's identity for a probability measure** — |G| Σ_g (ν(g) − 1/|G|)² equals the Plancherel sum, so the ℓ² distance to uniformity is read off the nontrivial characters ([`card_mul_sum_sq_sub_inv_card_eq_plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.card_mul_sum_sq_sub_inv_card_eq_plancherelSum)).
- **Frobenius's formula at a transposition** — for a partition μ of n, n(n − 1) χ^μ((i j)) = 2·(content sum of μ)·χ^μ(1). This is the eigenvalue input to the random transposition bound ([`mul_spechtChar_swap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Transposition.html#TauCeti.mul_spechtChar_swap)).
- **Plancherel's identity in character form** — for functions f, f′ on G, Σ_i χ_i(1) Σ_{h,x} f(h) f′(x) χ_i(hx⁻¹) = |G| Σ_h f(h) f′(h), the column-orthogonality computation behind the identity above ([`sum_characterDegree_mul_sum_sum_mul_irreducibleCharacter_mul_inv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Table.html#TauCeti.sum_characterDegree_mul_sum_sum_mul_irreducibleCharacter_mul_inv)).

### Notable definitions and infrastructure

- **The Plancherel sum** — the sum over the nontrivial irreducible complex characters χ of χ(1) Σ_{h,k} ν(h)ν(k)χ(hk⁻¹), defined for any measure. Item 2.2 has to evaluate it on convolution powers ([`plancherelSum`](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.plancherelSum)).
- **Total variation against ℓ²** — on a finite type, the squared total variation distance is at most the cardinality times the sum of squared differences of point masses. This Cauchy–Schwarz step turns ℓ² identities into total variation bounds ([`tvDist_sq_le_card_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.tvDist_sq_le_card_mul_sum_sq)).
- **The corner-content identity** — summed over the corners of μ, the number of standard tableaux of μ with that corner removed, weighted by the corner's content, is expressed through the content sum of μ. It is derived from the hook-length formula and is the induction step of Frobenius's formula ([`card_mul_sum_cellContent_mul_standardCount_erase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HookLength/Formula.html#TauCeti.card_mul_sum_cellContent_mul_standardCount_erase)).

### Roadmap coverage

Layer 2 is partial: 2.1 (the Plancherel sum, Plancherel's identity and the upper bound lemma) is done, and 2.2 (the identity for convolution powers of a measure constant on conjugacy classes) is not. Layer 4 is partial: 4.1 (Frobenius's formula) is done, while the random transposition measure, the Diaconis–Shahshahani bound (4.2), the fixed-point lower bound (4.3) and the cutoff (4.4) are not. Layers 1 and 3 are untouched. The tree index has no multiplicative convolution power, no `randomWalk` kernel, no convergence criterion and no hypercube walk. Tau Ceti's additive `convolutionPower` exists, but the roadmap needs its counterpart for noncommutative groups.

## The frontier

- **Convolution powers and the walk (1.1)** — define `convPow` and `randomWalk`, prove that the walk is Markov with stationary law U, and show that its distance to stationarity is tvDist(μ^{*t}, U)/2. Every remaining item depends on this. The distance to stationarity and mixing time are available from Tau Ceti's Markov chain mixing development (`tvToStationary`, `mixingTime`).
- **The class-function form of the upper bound lemma (2.2)** — for μ constant on conjugacy classes, show that the Plancherel sum of μ^{*t} is Σ_{χ≠1} χ(1)²|r_χ|^{2t}, using the central-character action on irreducible representations. This needs 1.1; the 2.1 half is in place.
- **The Diaconis–Shahshahani bound for random transpositions (4.2)** — define the random transposition measure and bound the character sum at k = (n/2)(log n + c) by (A e^{−c})². Frobenius's formula is now available. The bound still needs 1.1 and 2.2, as well as the analytic estimate of the sum over partitions.
- **The convergence criterion (1.2)** — μ^{*t} → U exactly when the support of μ generates G and lies in no coset of a proper normal subgroup. The forward direction can use Tau Ceti's convergence theorem for irreducible aperiodic chains.
- **The hypercube (Layer 3) and the lower bounds (3.3, 4.3)** — the hypercube walk, its Fourier coefficients and both cutoff bounds. The tree index has no hypercube walk to copy from MarkovChainMixing, and the distinguishing-statistic and missed-coupon variance bounds still need proving.
