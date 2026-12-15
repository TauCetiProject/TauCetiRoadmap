<!--tauceti-status:v1 {"roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"characters, derived convolution, generic vanishing and the negligible quotient; needs the perverse-sheaf and six-operations suppliers","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the Hodge constraint (5.4) and the n=2, 3, 4 realizations (5.6-5.8)","state":"partial"},{"id":"Layer 6","remaining":"the 45/46 comparisons of 6.2, occupancy ratios (6.1), the n\u003e=5 exclusion (6.3-6.5), classification (6.6) and classical monodromy (6.7)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1d0c4f53718a320c7313710cb3d77866f620c68a5aeff91c880462b474524fd4","roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: SheafConvolutionOnAbelianVarieties

This file documents the status of the SheafConvolutionOnAbelianVarieties roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the elementary combinatorics behind the exterior-power theorem has begun. In Layer 5, the exterior-weight count with its Eulerian acceptance predicate (§5.1), the Pell sequence and exceptional degrees (§§5.2–5.3) and the extremal-width lemma (§5.5) are done. The Eulerian comparisons of §6.2 are nearly complete. Nothing has landed for the sheaf theory of Layers 0–4, the families of Layers 7–8 or the period maps of Layer 9.

### Named results

- **The width equation** — if the k-subset counts of an integer weight list reproduce the row d·A(n,q), then the weight spread outside the extremal subsets, plus k(v′−v), equals n−1 (Lawrence–Sawin Lemmas B.2–B.3). Here v is the heaviest weight of a lightest k-subset and v′ the lightest weight of a heaviest one. This is the input to the n=2, 3, 4 case analyses ([`width_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Extremal.html#TauCeti.hasEulerianExteriorWeights.width_eq)).
- **The classification of exceptional Pell pairs** — a positive ordered pair (a,b) satisfies a²−4ab+b²=a+b exactly when it is the pair at a unique index of the sequence (1,5), (5,20), (20,76), …, in which (a,b) is followed by (b,4b+1−a). This is Lawrence–Sawin Lemma B.7 ([`exceptionalPair_classification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Pair.html#TauCeti.exceptionalPair_classification)).
- **Exactness of the exceptional degrees** — for each exceptional pair, binom(a+b,a) is six times binom(a+b−2,a−1), so D_j=binom(a+b,a)/6 is an integer, with D₁=8855 ([`exceptionalDegree_eq_choose`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Degree.html#TauCeti.exceptionalDegree_eq_choose)). The converse ratio-six criterion reduces the threefold count to the Pell equation ([`choose_eq_six_mul_iff_pell`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Degree.html#TauCeti.choose_eq_six_mul_iff_pell)).
- **The histogram formula for exterior weights** — the number of k-subsets with weight sum t is a sum, over weight histograms of total occupancy k and total weight t, of products of binomial coefficients ([`wedgeMultiplicity_eq_sum_histograms`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Histogram.html#TauCeti.wedgeMultiplicity_eq_sum_histograms)).
- **The Eulerian square-root comparison for n≥11** — 2A₁+√(48A₃A₁/11)+1+48A₃/(11A₁)+√(96A₅/(11A₁))+1<A₂. This inequality bounds the five second-row occupancy ratios in the first large-ratio exclusion ([`two_mul_eulerianNumber_one_right_add_sqrt_add_div_add_sqrt_lt_eulerianNumber_two_right`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian/SqrtComparisons.html#TauCeti.two_mul_eulerianNumber_one_right_add_sqrt_add_div_add_sqrt_lt_eulerianNumber_two_right)).

### Notable definitions and infrastructure

- [`hasEulerianExteriorWeights`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Eulerian.html#TauCeti.hasEulerianExteriorWeights) — the condition that the exterior-power weight counts are exactly d times the Eulerian row, including zeros outside it. Because it is invariant under translation and under complementation with the row reversed, every later case analysis can assume 2k≤m. Every statement from §5.5 through §6.6 is phrased through it.
- [`wedgeMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Basic.html#TauCeti.wedgeMultiplicity) — the weight multiplicities of the k-th exterior power of a diagonal representation. Together with [`weightHistogram`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Histogram.html#TauCeti.weightHistogram), which records how many indices a subset selects at each weight, it is the language for extremal occupancies (§5.5) and occupancy ratios (§6.1).
- [`eulerianRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Eulerian.html#TauCeti.eulerianRow) — a row of Eulerian numbers computed by the recurrence and proved to agree with A(n,q). It supplies the explicit integers that the bounded-range comparisons need.

### Roadmap coverage

Layers 0–4 and 7–9 are untouched. Their statements need the constructible adic perverse category, character sheaves and the six operations with compact support, which earlier reports found unavailable at the roadmap's pins. Layer 5 is partial. §§5.1–5.3 and §5.5 are done, including the uniqueness of extremal histograms and the inequality v≤v′ under 2k≤m. The Hodge constraint (§5.4) and the n=2, 3, 4 realizations (§§5.6–5.8) are not started. Layer 6 is partial. The §6.2 comparisons are proved, sometimes on wider ranges than required, except the two with constants 45 and 46 for n=5 and 6≤n≤10. The occupancy-ratio identities (§6.1), the n≥5 exclusion (§§6.3–6.5), the classification (§6.6) and classical monodromy (§6.7) are not started.

## The frontier

- **The surface and threefold classifications** (§§5.6–5.7) — these can begin now. The surface case is the width-1 case. The threefold case enumerates the width-2 patterns and then hands off to the ratio-six criterion and the Pell classification that are already proved.
- **The fourfold obstruction** (§5.8) — a case analysis of the width-3 patterns against the row 1,11,11,1. It needs only §5.5.
- **The last §6.2 comparisons and the occupancy ratios** — the comparisons with constants 45 and 46 for n=5 and 6≤n≤10, plus the rational ratio identities and the q=2 five-ratio sum of §6.1.
- **The n≥5 exclusion and the classification** (§§6.3–6.6) — these need §6.1. Once they are proved, the exterior-power Eulerian classification is a purely combinatorial assembly.
- **Sheaf convolution itself** (Layer 0 onward) — blocked on the upstream étale and perverse-sheaf roadmaps. The Hodge constraint of §5.4, which would produce the weight lists that Layer 5 analyses, and everything in Layers 7–9 wait on the same foundations.
