<!--tauceti-status:v1 {"roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"characters, derived convolution, generic vanishing and the negligible quotient; needs the perverse-sheaf and six-operations suppliers","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"hasEulerianExteriorWeights, the Hodge constraint (5.4), extremal width (5.5) and the n=2,3,4 realizations (5.6-5.8)","state":"partial"},{"id":"Layer 6","remaining":"the 45/46 comparisons of 6.2, occupancy ratios (6.1), the n\u003e=5 exclusion (6.3-6.5), classification (6.6) and classical monodromy (6.7)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"a4b7c00e03157a7ea279dfe2c88ced59991ab505b969f85c80ac6e3e221271b5","roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SheafConvolutionOnAbelianVarieties

This file documents the status of the SheafConvolutionOnAbelianVarieties roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the elementary combinatorics behind the exterior-power theorem has begun. The exceptional Pell sequence and threefold degrees (§§5.2–5.3) are done, the exterior-weight count of §5.1 is in place except for its acceptance predicate, and the Eulerian comparisons of §6.2 are nearly complete. Nothing has landed for the sheaf theory of Layers 0–4, the families of Layers 7–8 or the period maps of Layer 9.

### Named results

- **The classification of exceptional Pell pairs** — a positive ordered pair (a,b) satisfies a²−4ab+b²=a+b exactly when it is the pair at a unique index of the sequence (1,5), (5,20), (20,76), … with (a,b) followed by (b,4b+1−a). This is Lawrence–Sawin Lemma B.7 ([`exceptionalPair_classification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Pair.html#TauCeti.exceptionalPair_classification)).
- **Exactness of the exceptional degrees** — for each exceptional pair, binom(a+b,a) is six times the smaller coefficient binom(a+b−2,a−1), so D_j=binom(a+b,a)/6 is an honest integer, with D₁=8855 ([`exceptionalDegree_eq_choose`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Degree.html#TauCeti.exceptionalDegree_eq_choose)).
- **The ratio-six criterion** — for positive a,b, the condition binom(a+b,a)=6·binom(a+b−2,a−1) is equivalent to the Pell equation above. This is the step that turns the threefold counting problem into the Pell classification ([`choose_eq_six_mul_iff_pell`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Degree.html#TauCeti.choose_eq_six_mul_iff_pell)).
- **The histogram formula for exterior weights** — the number of k-subsets with weight sum t is a sum, over weight histograms of total occupancy k and total weight t, of products of binomial coefficients ([`wedgeMultiplicity_eq_sum_histograms`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Histogram.html#TauCeti.wedgeMultiplicity_eq_sum_histograms)).
- **The Eulerian square-root comparison for n≥11** — 2A₁+√(48A₃A₁/11)+1+48A₃/(11A₁)+√(96A₅/(11A₁))+1<A₂, the inequality that bounds the five second-row occupancy ratios in the first large-ratio exclusion ([`two_mul_eulerianNumber_one_right_add_sqrt_add_div_add_sqrt_lt_eulerianNumber_two_right`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/SqrtComparisons.html#TauCeti.two_mul_eulerianNumber_one_right_add_sqrt_add_div_add_sqrt_lt_eulerianNumber_two_right)).

### Notable definitions and infrastructure

- [`wedgeMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Basic.html#TauCeti.wedgeMultiplicity) — the weight multiplicities of the k-th exterior power of a diagonal representation. Its complement and translation symmetries give the normalization 2k≤m that every later case analysis assumes.
- [`weightHistogram`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Histogram.html#TauCeti.weightHistogram) — records how many indices a subset selects at each weight. Extremal occupancies (§5.5) and occupancy ratios (§6.1) are phrased in this language.
- [`eulerianRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian.html#TauCeti.eulerianRow) — a row of Eulerian numbers computed by the recurrence and proved to agree with A(n,q). It supplies the explicit integers that the bounded-range comparisons need.

### Roadmap coverage

Layers 0–4 and 7–9 are untouched. Their statements need the constructible adic perverse category, character sheaves and the six operations with compact support, and the roadmap's signature file records that these are not yet available at its pins. Layer 5 is partial. The multiplicity count of §5.1 and its API are done, but `hasEulerianExteriorWeights` is not. §§5.2–5.3 are done. The Hodge constraint (§5.4), the extremal-width lemma (§5.5) and the n=2, 3, 4 realizations (§§5.6–5.8) are not started. Layer 6 is partial. The §6.2 comparisons are proved, sometimes on wider ranges than required, except the two with constants 45 and 46 for n=5 and 6≤n≤10. The imported Lemma C.4 product inequality and the 27A₂<A₁² bound for n≥11 are also present in the library. The occupancy-ratio identities (§6.1), the n≥5 exclusion (§§6.3–6.5), the classification (§6.6) and classical monodromy (§6.7) are not started.

## The frontier

- **The Eulerian acceptance predicate** — define `hasEulerianExteriorWeights` (§5.1), with its invariance under translation and under complementation with row reversal. Every statement in §§5.5–6.6 is phrased through it.
- **Extremal occupancies and weight width** (§5.5) — the width equation equal to n−1. It unlocks the surface case (§5.6) and the threefold classification (§5.7), which can now feed directly into the Pell classification and exceptional degrees.
- **The last §6.2 comparisons and the occupancy ratios** — the n=5 and 6≤n≤10 comparisons with constants 45 and 46, plus the rational ratio identities R_a+R_b=A(n,1) and the q=2 five-ratio sum of §6.1.
- **The n≥5 exclusion and the fourfold obstruction** (§§5.8, 6.3–6.5) — these need §§5.5 and 6.1. After them, the exterior-power Eulerian classification (§6.6) becomes a purely combinatorial assembly.
- **Sheaf convolution itself** (Layer 0 onward) — blocked on the upstream étale and perverse-sheaf roadmaps. The Hodge constraint of §5.4 and everything in Layers 7–9 wait on the same foundations.
