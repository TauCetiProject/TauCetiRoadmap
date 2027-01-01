<!--tauceti-status:v1 {"roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"characters, derived convolution, generic vanishing and the negligible quotient; only the shear of A×A exists; needs perverse-sheaf and six-operations suppliers","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the Hodge constraint (5.4) and the fourfold exclusion (5.8)","state":"partial"},{"id":"Layer 6","remaining":"the 45/46 comparisons of 6.2, occupancy ratios (6.1), the n\u003e=5 exclusion (6.3-6.5), classification (6.6) and classical monodromy (6.7)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f924dbd4eb86f781e228183d8a3782d03b64974230ddb6978444bb4f31ad3814","roadmap":"SheafConvolutionOnAbelianVarieties","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SheafConvolutionOnAbelianVarieties

This file documents the status of the SheafConvolutionOnAbelianVarieties roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the elementary combinatorics behind the exterior-power theorem is under way. In Layer 5, everything is done except the Hodge constraint (§5.4) and the fourfold exclusion (§5.8). That includes the surface and threefold classifications of §§5.6–5.7. In Layer 6 the Eulerian comparisons of §6.2 are nearly complete. The sheaf theory of Layers 0–4, the families of Layers 7–8 and the period maps of Layer 9 have not begun. The one geometric ingredient in place is the shear automorphism of A×A.

### Named results

- **The threefold exterior-power classification**: suppose an exterior power ∧ᵏ of m integer weights reproduces d times the Eulerian row 1,4,1. Then the case is either the exterior square of four weights with d=1, or an exceptional Pell pair (a,b) with k=a, m=a+b and d equal to the exceptional degree D_j, j≥1. This is Lawrence–Sawin Lemmas B.5–B.8 ([`threefold_exterior_classification`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/LowDimension.html#TauCeti.threefold_exterior_classification)).
- **The surface exterior-power classification**: for a row of length two, the realization has m=2k and d=binom(2k−1,k). All weights but one are equal, and the last is one step higher. This is Lawrence–Sawin Lemma B.4 ([`surface_exterior_classification`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/LowDimension.html#TauCeti.surface_exterior_classification)).
- **The width equation**: let v be the heaviest weight in a lightest k-subset and v′ the lightest weight in a heaviest one. Then the weight spread outside the extremal subsets, plus k(v′−v), equals n−1. This is Lawrence–Sawin Lemmas B.2–B.3, and both classifications above start from it ([`width_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Extremal.html#TauCeti.hasEulerianExteriorWeights.width_eq)).
- **The classification of exceptional Pell pairs**: a positive ordered pair (a,b) satisfies a²−4ab+b²=a+b exactly when it is the pair at a unique index of the sequence (1,5), (5,20), (20,76), …. This is Lawrence–Sawin Lemma B.7 ([`exceptionalPair_classification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Pair.html#TauCeti.exceptionalPair_classification)).
- **Exactness of the exceptional degrees**: binom(a+b,a) is six times binom(a+b−2,a−1), so D_j=binom(a+b,a)/6 is an integer, with D₁=8855 ([`exceptionalDegree_eq_choose`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceSawin/Exceptional/Degree.html#TauCeti.exceptionalDegree_eq_choose)).

### Notable definitions and infrastructure

- [`hasEulerianExteriorWeights`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Eulerian.html#TauCeti.hasEulerianExteriorWeights): the condition that the exterior-power weight counts are exactly d times the Eulerian row, including the zeros outside it. It is invariant under translation, negation and complementation, so every case analysis can assume 2k≤m. Every statement from §5.5 through §6.6 is phrased through it.
- [`wedgeMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Basic.html#TauCeti.wedgeMultiplicity): the weight multiplicities of the k-th exterior power of a diagonal representation. It comes with the histogram expansion and the extremal count that makes d a single binomial coefficient ([`eq_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExteriorWeights/Extremal.html#TauCeti.hasEulerianExteriorWeights.eq_choose)). This is the language the fourfold exclusion and the occupancy ratios of §6.1 will need.
- [`shearMulRight`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Product.html#TauCeti.AlgebraicGeometry.AbelianVariety.prod.shearMulRight): the automorphism (x,y)↦(x,x+y) of A×A, with its inverse and projection identities. Once sheaf convolution exists, §0.3 uses it to identify convolution with the transform along the difference kernel.

### Roadmap coverage

Layers 0–4 and 7–9 are untouched. Their statements need the constructible adic perverse category, character sheaves and the six operations with compact support, and the tree index has none of these for abelian varieties. Layer 0 has only the shear, a supporting map rather than a milestone. Layer 5 is partial. §§5.1–5.3 and §§5.5–5.7 are done. The Hodge constraint (§5.4) and the fourfold exclusion (§5.8) are open. Layer 6 is partial. All the §6.2 comparisons are proved, some on wider ranges than required, except the two with constants 45 and 46 for n=5 and 6≤n≤10. The occupancy-ratio identities (§6.1), the n≥5 exclusion (§§6.3–6.5), the classification (§6.6) and classical monodromy (§6.7) have not started.

## The frontier

- **The fourfold exclusion** (§5.8): rule out every realization of the row d(1,11,11,1) by a case analysis of the width-3 patterns. It needs only §5.5, which is done, and the new extremal binomial counts should do much of the work.
- **The last §6.2 comparisons**: 27·46²·A₂<4·45²·A₁² for 6≤n≤10, and 6·13·46²·A₂<11·45²·A₁² for n=5. These are finite numerical checks.
- **The occupancy ratios** (§6.1): the rational ratio identities, the product bound and the q=2 five-ratio sum. These are the last inputs the n≥5 exclusion needs.
- **The n≥5 exclusion and the classification** (§§6.3–6.6): these need §6.1 and the remaining §6.2 entries. Once §5.8 is also in, the exterior-power Eulerian classification is a purely combinatorial assembly.
- **Sheaf convolution itself** (Layer 0 onward): blocked on the upstream étale and perverse-sheaf roadmaps. The shear is ready for §0.3, but the derived external product and the compact-support pushforward it compares are not available. The Hodge constraint of §5.4 and all of Layers 7–9 wait on the same foundations.
