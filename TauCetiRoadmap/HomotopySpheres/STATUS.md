<!--tauceti-status:v1 {"roadmap":"HomotopySpheres","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Puppe sequences, stem products and Freudenthal, the James equivalence, EHP, Toda brackets, H = ±1 and the K-theoretic Hopf-invariant-one exclusion","state":"partial"},{"id":"Layer 4","remaining":"stable SO and BSO, the loop and clutching comparisons, smooth stable framings, the real Bott periodicity proof, and stable J","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 9A","remaining":"the seventh stem, Theta_7, Eells-Kuiper, and the E8 cap obstruction beyond the formal L-coefficient","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"3fa6e66e4da11be2260052094c05184dd22eb456eb41273959ef6a7ba7b4fad0","roadmap":"HomotopySpheres","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: HomotopySpheres

This file documents the status of the HomotopySpheres roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. In Layer 3, the positive half of the parallelizable-spheres theorem is proved, and the Hopf invariant, the Adams–Atiyah test, the James map and stable stems are in place. The step that links the Hopf invariant to the test is missing. Layers 4 and 9A have a few finite ingredients. The h-cobordism theorem, Θₙ, Bott periodicity, framed bordism, surgery and the Kervaire–Milnor sequence have not begun.

### Named results

- **Parallelizability of S¹, S³ and S⁷** — for n in {0, 1, 3, 7}, the unit sphere carries n smooth tangent fields that are linearly independent at every point ([`exists_linearIndependent_contMDiff_sphere_tangentFrame`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Parallelizable.html#TauCeti.exists_linearIndependent_contMDiff_sphere_tangentFrame)). The frames are [orthonormal Clifford–Hurwitz frames](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Parallelizable.html#TauCeti.exists_orthonormal_contMDiff_sphere_tangentFrame).
- **The Hopf invariant vanishes in odd dimensions** — for f : S²ᵈ⁻¹ → Sᵈ with d odd, H(f) = 0, by graded commutativity of the cup product ([`hopfInvariant_eq_zero_of_odd`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/Basic.html#TauCeti.hopfInvariant_eq_zero_of_odd)).
- **The Adams–Atiyah divisibility test** — suppose ψ² and ψ³ act like Adams operations on a rank-two group with x² = h·y for odd h. Then the half-dimension r is 1, 2 or 4 ([`eq_one_or_eq_two_or_eq_four_of_adamsOperation`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/AdamsOperation.html#TauCeti.eq_one_or_eq_two_or_eq_four_of_adamsOperation)). No K-group supplies its hypotheses yet.
- **Tangent frames give sphere H-spaces** — n tangent fields on Sⁿ that are independent everywhere give a continuous multiplication with a strict two-sided unit ([`exists_continuous_unital_mul_of_tangentFrame`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/HSpace.html#TauCeti.exists_continuous_unital_mul_of_tangentFrame)).
- **The James filtration quotients are smash powers** — for a closed basepoint, J_r X / J_(r−1) X is homeomorphic to the r-fold smash power of X ([`filtrationQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Filtration.html#TauCeti.JamesReducedProduct.filtrationQuotientHomeomorph)).

### Notable definitions and infrastructure

- **The integral Hopf invariant** — the integer H(f) with u ⌣ u = H(f)·v on an explicit two-cell CW complex Sⁿ⁺² ∪_f D²ⁿ⁺⁴, whose homology and cohomology are computed ([`hopfInvariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/Basic.html#TauCeti.hopfInvariant)).
- **Stable stems** — πₖˢ is the colimit of the groups πₖ₊ⱼ₊₂(Sʲ⁺²) under the sphere suspension homomorphism, and it comes with its universal property ([`stableStem`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/StableHomotopy/StableStem.html#TauCeti.stableStem)).
- **The James map** — a continuous injective monoid map from J X to the Moore loops of ΣX, natural up to homotopy ([`jamesMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/JamesMap.html#TauCeti.JamesReducedProduct.jamesMap)). The James equivalence concerns this map.

### Roadmap coverage

Layer 3 is partial:

- **3A:** 3A.3 has the stable stems and their structure maps but not composition products or graded commutativity. 3A.2, the pointed cones and Puppe sequences, and 3A.4, Freudenthal, are absent.
- **3B:** 3B.1 and 3B.2 are in place. Multiplication is [continuous in compactly generated spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Basic.html#TauCeti.JamesReducedProduct.continuous_mul_compactlyGenerated), and the filtration quotients are smash powers. Missing there are the subcomplex statement for CW inputs and the connectivity estimates. 3B.3 has the James map but not its homology calculation. 3B.5 has the James–Hopf map without its connectivity. 3B.4 and 3B.6 are absent.
- **3C:** In 3C.5, the frames on S¹, S³ and S⁷, the H-space, the Hopf construction, the Hopf invariant with its odd-dimensional vanishing, and the divisibility test have landed. H = ±1 and the K-theory of the cone have not. 3C.1–3C.4 (EHP, Toda brackets, Barratt–Toda) are untouched.

Layer 4 is partial in 4A's finite comparisons. Those are S³/{±1} ≅ SO(3), UTS² ≅ ℝP³, and the [connectivity of SO(m) → SO(r + m)](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/StiefelFibration/Stability.html#TauCeti.Matrix.SpecialOrthogonalGroup.isNConnected_fromBlocksOne). Stable SO, BSO, clutching, Bott periodicity and J are absent. Layer 9A is partial only through the [top coefficient of the L-polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/GenusPolynomials.html#TauCeti.coeff_single_multiplicativeSequence_cartier_hirzebruchLSeries). Layers 1, 2, 5, 6, 7, 8, 9 and 10 are untouched. A Pontryagin–Thom collapse for framed tubes exists elsewhere in the tree, but none of Layer 5's own comparisons do.

## The frontier

- **H = ±1 for frame Hopf maps** — show that the Hopf map of a strictly unital sphere multiplication has Hopf invariant ±1. This needs the Hopf construction compared with the two-cell CW model.
- **Feeding the divisibility test** — compute the reduced K-theory of the two-cell complex with its basis x, y and Adams operations, then apply the landed test to finish "Sⁿ is parallelizable only for n = 0, 1, 3, 7". This needs TopologicalKTheory T2.5 and T3–T4, and CharacteristicClasses C6.2–C6.3.
- **The James equivalence and EHP (3B.4–3B.5, 3C.1)** — with the James map built, prove that it is a weak equivalence for path-connected X and prove the James–Hopf connectivity. EHP follows.
- **Structure of the stable stems (3A.3–3A.4)** — composition products, graded commutativity and the Freudenthal range. These would give π₀ˢ ≅ ℤ.
- **Pointed cones and Puppe sequences (3A.2)** — the reduced mapping cone and its exact Puppe sequence. The James splitting and the K-theory argument both use them.
