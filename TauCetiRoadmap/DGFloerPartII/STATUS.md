<!--tauceti-status:v1 {"roadmap":"DGFloerPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"exponential law without separation axiom; smash closed monoidal structure; 1.1 homotopy/chain isomorphisms; 1.2 James ring; 1.3 quotients and Hopf metrics; 1.5 collapses","state":"partial"},{"id":"Layer 2","remaining":"Morse–Bott critical manifolds of the loop-space energy, perfectness and calibrated generators, differentials, and the sphere family of 2.6","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Theorems H, I and G; Propositions 6.17, 6.23, 6.31, 6.36, 6.38–6.39 and 7.5","state":"partial"}],"readme_sha":"e65cde79ba45412c04dc78a2aae32b5a8ff94705206ecac045e39837b9fa916b","roadmap":"DGFloerPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: DGFloerPartII

This file documents the status of the DGFloerPartII roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the headline theorems (B, G, H or I) is proved yet. Layer 4 has the definition of abundance, most of the abundance criteria that feed Theorem I (odd spheres, group actions, products and fibered families), and now the metric independence of finite capacity that Theorem I's "for every Riemannian metric" needs. Layer 1 is partial: most of its convenient category is in place, and the Stiefel-domain degree is computed. Layer 2 has the loop homology of `CPⁿ` and `HPⁿ`, but not the Morse–Bott analysis it is supposed to come from. Layer 3 has not begun.

### Named results

- **Odd-dimensional spheres are abundant with 2-spheres** — Proposition 6.34 of the source paper ([`isAbundantWithTwoSpheres_sphere_of_odd`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/Abundant/OddSphere.html#TauCeti.isAbundantWithTwoSpheres_sphere_of_odd)). It comes from the rotation family, which covers `Sⁿ` by diffeomorphisms.
- **Abundance from group actions** — a manifold that is not aspherical and is covered by a group action is abundant with 2-spheres (Proposition 6.29, [`isAbundantWithTwoSpheres_of_exists_nontrivial_homotopyGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/Abundant/Action.html#TauCeti.HomologicalOrientation.isAbundantWithTwoSpheres_of_exists_nontrivial_homotopyGroup)), and so is every topological group that is not aspherical (Example 6.30, [`isAbundantWithTwoSpheres_of_not_isAspherical`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/Abundant/Group.html#TauCeti.HomologicalOrientation.isAbundantWithTwoSpheres_of_not_isAspherical)).
- **Fibered families of 2-spheres give abundance** — Proposition 6.15 ([`isAbundantWithTwoSpheres_of_fiberedFamily`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/Abundant/FiberedFamily.html#TauCeti.isAbundantWithTwoSpheres_of_fiberedFamily)). It is applied to spheres with two orthonormal tangent fields.
- **Finite capacity of the codisc bundle does not depend on the metric** — on a compact manifold, if `D*M` has finite `π₁`-sensitive Hofer–Zehnder capacity for one continuous Riemannian metric, it does for every metric ([`contractibleHZCapacity_codiscBundle_lt_top_of_lt_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Capacity/Codisc.html#TauCeti.CotangentBundle.contractibleHZCapacity_codiscBundle_lt_top_of_lt_top)). The proof goes through fibre dilation, which scales capacities.
- **The loop homology of the projective spaces** — `H_{2nj}(ΩCPⁿ; R) ≅ R` ([`ComplexProjectiveSpace.singularHomologyMooreLoopSpaceIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/LoopSpace/ComplexProjectiveSpace.html#TauCeti.ComplexProjectiveSpace.singularHomologyMooreLoopSpaceIso)), with the matching quaternionic result. Both are proved through the looped Hopf map rather than the energy functional.

### Notable definitions and infrastructure

- **Abundance with 2-spheres** — Definition 6.11 ([`IsAbundantWithTwoSpheres`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/Abundant/Basic.html#TauCeti.IsAbundantWithTwoSpheres)). It is the hypothesis of Theorem H.
- **The convenient category is cartesian closed** — compactly generated spaces carry a monoidal closed structure ([`CompactlyGenerated.instMonoidalClosed`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/CartesianClosed.html#CompactlyGenerated.instMonoidalClosed)), and convenient products preserve quotient maps. Loop spaces and mapping spaces are formed in this category.
- **Moore loops in the generated refinement** — lifting Moore loops into the generated topology commutes with concatenation, and the loop comparison is a homeomorphism induced by a monoid map ([`MooreLoopSpace.generatedByHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/GeneratedBy.html#TauCeti.MooreLoopSpace.generatedByHomeomorph)). This is the first piece of the 1.1 carrier comparison.

### Roadmap coverage

- **Layer 1 is partial.** In 1.0, quotient preservation and cartesian closedness are done, and the exponential homeomorphism holds for Hausdorff factors. The exponential law without a separation axiom and the closed symmetric monoidal smash product were not found. In 1.1 only the strict Moore-loop comparison exists. 1.4 is done. No declarations were found for the James ring of 1.2, the frame and projective quotients and Hopf metrics of 1.3, or the collapse comparison of 1.5.
- **Layer 2 is partial.** The additive loop homology of `CPⁿ` and `HPⁿ` is present. Tau Ceti has a general Morse–Bott chart lemma, but the critical manifolds of the energy on these loop spaces, perfectness, the differentials and the sphere family of 2.6 were not found.
- **Layer 3 is untouched.**
- **Layer 4 is partial.** Done: Definition 6.11, Propositions 6.13, 6.15, 6.21, 6.29, 6.33 and 6.34, Lemmas 7.6 and 7.7, and the metric-independence step of 4.5. Missing: Theorems H, I and G, Propositions 6.17, 6.23, 6.31, 6.36, 6.38 and 6.39, and Proposition 7.5.

## The frontier

- **Theorem H (4.1)** — the step that turns abundance into a class living over the fundamental class and killed by evaluation is in place. What remains is to feed that class into the base roadmap's DG Morse fibration theorem and the cotangent form of Theorem M to get `c°_HZ(D*Q) < ∞`. Once that exists, the new metric-independence result extends it to every metric.
- **Even spheres and sphere bundles (Propositions 6.17, 6.23)** — the Stiefel degree and the sphere-bundle family exist. No abundance statements combining them were found.
- **Theorem I for Lie groups and projective spaces (4.3–4.5)** — Proposition 6.31 should reduce to the criterion for groups that are not aspherical, through the base roadmap's finite cover `T × K → G`. Propositions 6.38–6.39 need Layer 2's calibrated generators and the sphere family of 2.6.
- **The 1.1 comparison** — extend the strict Moore-loop comparison to isomorphisms on based homotopy groups and on singular and cubical chains.
- **Theorem B (Layer 3)** — the rational realization of 3.1 waits on GeneralizedCohomology G5 and on TangentialBordism B5 and B6.3.
