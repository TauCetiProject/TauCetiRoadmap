<!--tauceti-status:v1 {"roadmap":"HomotopySpheres","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the iterated Puppe sequence, stem products and Freudenthal, H_*(JX) as a tensor algebra, the James equivalence, EHP, Toda brackets, H = ±1 and the K-theory exclusion","state":"partial"},{"id":"Layer 4","remaining":"stable SO and BSO, the loop and clutching comparisons, smooth stable framings, the real Bott periodicity proof, and stable J","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 9A","remaining":"the seventh stem, Theta_7, Eells-Kuiper, and the E8 cap obstruction beyond the formal L-coefficient","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"33746f31a6960db38f87e3afa4a3ed7910e9b324d352e046c68778c6815b04ca","roadmap":"HomotopySpheres","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: HomotopySpheres

This file documents the status of the HomotopySpheres roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 3 is the active front. The positive half of the parallelizable-spheres theorem is proved there. The Hopf invariant, the Adams–Atiyah test, reduced mapping cones, the James construction and stable stems are in place. What is missing is the step that feeds the test: a map with Hopf invariant ±1 and the K-theory of its cone. Layers 4 and 9A have a few finite ingredients. The h-cobordism theorem, Θₙ, Bott periodicity, framed bordism, surgery and the Kervaire–Milnor sequence have not begun.

### Named results

- **Parallelizability of S¹, S³ and S⁷**: for n in {0, 1, 3, 7}, the unit sphere carries n smooth tangent fields that are linearly independent at every point ([`exists_linearIndependent_contMDiff_sphere_tangentFrame`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Parallelizable.html#TauCeti.exists_linearIndependent_contMDiff_sphere_tangentFrame)).
- **The Adams–Atiyah divisibility test**: suppose ψ² and ψ³ act like Adams operations on a rank-two group with x² = h·y for odd h. Then the half-dimension r is 1, 2 or 4 ([`eq_one_or_eq_two_or_eq_four_of_adamsOperation`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/AdamsOperation.html#TauCeti.eq_one_or_eq_two_or_eq_four_of_adamsOperation)).
- **Precomposition multiplies the Hopf invariant by the degree**: if g : S²ⁿ⁺³ → S²ⁿ⁺³ has degree a, then H(f ∘ g) = a·H(f) ([`hopfInvariant_comp`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/Precomposition.html#TauCeti.hopfInvariant_comp)).
- **The James filtration quotients are smash powers**: for a closed basepoint, J_r X / J_(r−1) X is homeomorphic to the r-fold smash power of X ([`filtrationQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Filtration.html#TauCeti.JamesReducedProduct.filtrationQuotientHomeomorph)).
- **The filtration homology is the tensor powers of the reduced homology**: with field coefficients, H̃_*(X)^⊗(r+1) ≅ H_*(J_(r+1) X, J_r X) as graded modules, naturally in X ([`reducedHomologyTensorPowIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Homology.html#TauCeti.JamesReducedProduct.reducedHomologyTensorPowIso)).

### Notable definitions and infrastructure

- **The integral Hopf invariant**: the integer H(f) with u ⌣ u = H(f)·v on an explicit two-cell CW complex Sⁿ⁺² ∪_f D²ⁿ⁺⁴. It vanishes in odd dimensions ([`hopfInvariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/HopfInvariant/Basic.html#TauCeti.hopfInvariant)).
- **The reduced mapping cone**: C_f for a based map, with its extension criterion and exactness at the cone. The cofiber of Y → C_f is identified with ΣX up to pointed homotopy, and the Puppe sign is pinned ([`reducedMappingCone`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/ReducedMappingCone/Basic.html#TauCeti.BasedTopologicalSpace.reducedMappingCone), [the sign](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/ReducedMappingCone/Puppe.html#TauCeti.BasedTopologicalSpace.reducedMappingCone.homotopicRel_collapse_comp_suspensionToInclCone)).
- **Stable stems**: πₖˢ is the colimit of the groups πₖ₊ⱼ₊₂(Sʲ⁺²) under sphere suspension, with its universal property ([`stableStem`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/StableHomotopy/StableStem.html#TauCeti.stableStem)).

### Roadmap coverage

Layer 3 is partial:

- **3A:** In 3A.2, the reduced mapping cone, the cone extension criterion, exactness at the cone and the comparison C_i ≃ ΣX are in place. The iterated long exact Puppe sequence is not. 3A.3 has the stable stems but not composition products or graded commutativity. 3A.4, Freudenthal, is absent.
- **3B:** 3B.1 and 3B.2 are in place. That includes the smash-power quotients and the [connectivity of the stage inclusions](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Connectivity.html#TauCeti.JamesReducedProduct.isNConnected_subtypeVal_filtration) for CW complexes. 3B.3 has the [James map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/JamesMap.html#TauCeti.JamesReducedProduct.jamesMap) and the tensor-power homology of the filtration. It lacks the assembled tensor algebra H_*(J X) and its compatibility with the James map. 3B.5 has the James–Hopf map without its connectivity. 3B.4 and 3B.6 are absent.
- **3C:** 3C.5 has the frames on S¹, S³ and S⁷, the unital sphere multiplication and its Hopf construction, the Hopf invariant with odd vanishing and the precomposition law, and the divisibility test. Still missing there are the postcomposition law H(b∘f) = b²H(f), H = ±1, and the K-theory of the cone. 3C.1–3C.4 (EHP, Toda brackets, Barratt–Toda) are untouched.

Layer 4 is partial only in 4A's finite comparisons: S³/{±1} ≅ SO(3), UTS² ≅ ℝP³ and the [connectivity of SO(m) → SO(r + m)](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/StiefelFibration/Stability.html#TauCeti.Matrix.SpecialOrthogonalGroup.isNConnected_fromBlocksOne). Layer 9A is partial only through the [top coefficient of the L-polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/GenusPolynomials.html#TauCeti.coeff_single_multiplicativeSequence_cartier_hirzebruchLSeries). Layers 1, 2, 5, 6, 7, 8, 9 and 10 are untouched. Suppliers such as Milnor's regular-band product and a definition of exotic spheres exist elsewhere, but none of these layers' own milestones has landed.

## The frontier

- **H = ±1 for frame Hopf maps**: show that the Hopf map of a strictly unital sphere multiplication has Hopf invariant ±1. This needs the Hopf construction compared with the two-cell model.
- **Postcomposition law**: H(b ∘ f) = b²·H(f) for a degree-b map of the target sphere.
- **Feeding the divisibility test**: compute the K-theory of the two-cell complex with its Adams operations, then finish "Sⁿ is parallelizable only for n = 0, 1, 3, 7". This needs TopologicalKTheory T2.5 and T3–T4 and CharacteristicClasses C6.2–C6.3.
- **Bott–Samelson and the James equivalence (3B.3–3B.5, 3C.1)**: assemble the filtration homology into H_*(J X) as a tensor algebra and compare it with the James map. Then prove the James map is a weak equivalence for path-connected X, and prove the James–Hopf connectivity. EHP follows.
- **Puppe sequences and stem structure (3A.2–3A.4)**: iterate the cone comparisons into the long exact Puppe sequence, then add composition products, graded commutativity and the Freudenthal range.
