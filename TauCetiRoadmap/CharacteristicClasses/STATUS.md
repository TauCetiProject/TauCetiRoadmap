<!--tauceti-status:v1 {"roadmap":"CharacteristicClasses","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"C1","remaining":"H*(CP∞;Z)=Z[h], H*(RP∞;Z), classification by B_join(G), C1.5a Eilenberg–MacLane comparisons, line-bundle classification","state":"partial"},{"id":"C2","remaining":"integral Thom iso over non-compact bases, primary obstruction, transverse zero loci in general rank, C2.4-C2.6","state":"partial"},{"id":"C3","remaining":"Whitney law for w, complex projective-bundle formula and higher Chern classes, general tensor additivity of c1, Pontryagin classes, C3.3-C3.6","state":"partial"},{"id":"C4","state":"untouched"},{"id":"C5","state":"untouched"},{"id":"C5a","state":"untouched"},{"id":"C6","remaining":"attaching the multiplicative series and Chern character to bundles; suspension characters, Thom correction, Riemann-Roch","state":"partial"},{"id":"C7","remaining":"transport L3 and the pinned genus polynomials to bundle classes and pair with fundamental classes; C7.2-C7.6","state":"partial"}],"readme_sha":"e73fb681c8c93443ab31bf88c46bbae61af0af3133e53f3462b3e790f455c93b","roadmap":"CharacteristicClasses","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: CharacteristicClasses

This file documents the status of the CharacteristicClasses roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For real bundles, the Thom–Euler–Gysin layer is well along. So is the mod 2 projective side: over compact bases, P(E) satisfies the projective-bundle formula and defines Stiefel–Whitney classes. The complex side has c₁ only. The degree-twelve L-polynomial is proved formally. The classification theorem, higher Chern and Pontryagin classes, Chern–Weil theory and the compact-Lie layers have not begun.

### Named results

- **The Euler characteristic theorem.** On a compact boundaryless oriented smooth manifold, the Euler class of the tangent bundle [evaluates on the fundamental class to χ(M)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/EulerClass.html#TauCeti.Manifold.Orientation.evalFundamentalClass_eulerClass_eq_eulerChar). It is deduced from the sum-of-local-indices formula.
- **The Whitney product formula for Euler classes.** For oriented bundles of positive rank, [e(E ⊕ F) = e(E) ⌣ e(F)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Orientation/Whitney.html#TauCeti.VectorBundleOrientation.eulerClass_prod) with integer coefficients.
- **The Thom isomorphism.** The map a ↦ π\*a ⌣ u is bijective in all degrees [over a compact base](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Isomorphism.html#TauCeti.bijective_thomMap_of_compactSpace), and [over any base with field coefficients](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Homology.html#TauCeti.bijective_thomMap_of_field). The Gysin sequence follows wherever the Thom map is bijective.
- **The mod 2 projective-bundle formula.** For a real bundle of rank N + 1 over a compact base, the cohomology of P(E) is [free over the base on 1, a, …, a^N](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/LineClass.html#TauCeti.ProjectiveBundle.lerayHirsch_singularCohomologyPow_modTwoLineClass_bijective), where a is the line class.
- **The degree-twelve L-polynomial.** [L₃ = (62p₃ − 13p₁p₂ + 2p₁³)/945](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/GenusPolynomials.html#TauCeti.multiplicativeSequence_cartier_hirzebruchLSeries_three) as an identity of multiplicative-sequence polynomials. It is also proved in the roots for any number of roots.

### Notable definitions and infrastructure

- The [Stiefel–Whitney classes](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/StiefelWhitney.html#TauCeti.stiefelWhitneyClass) of a real bundle with fibre metric over a compact base are defined by [the projective relation](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/StiefelWhitney.html#TauCeti.singularCohomologyPow_modTwoLineClass_eq_sum) in H\*(P(E); 𝔽₂). They are natural, vanish above the rank and for trivial bundles, and have w₀ = 1. The Whitney sum formula and the comparisons of C3.2 go through this definition.
- The [first Chern class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Orientation/Complex/FirstChernClass.html#TauCeti.firstChernClass) of a complex bundle is c₁ of its determinant line. For a line, c₁ is its Euler class.
- [Milnor's classifying space](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.html#TauCeti.MilnorClassifyingSpace) B_join(G) carries its principal bundle with contractible total space, the carrier for the classification theorem.

### Roadmap coverage

**C1** is partial. The frame and metric-change material of C1.0–C1.1a is in place, and the metric transport is now a continuous linear equivalence. So are the Milnor join and the compact-support Bocksteins. C1.5 has the CPⁿ cell structures, the torus models, w₁ for real lines and the ring [H\*(RP∞; 𝔽₂) = 𝔽₂[a]](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/RealProjective/Cohomology/Infinite.html#TauCeti.RealProjectiveSpace.Infinite.singularCohomologyAlgEquiv). It does not have H\*(CP∞; ℤ) = ℤ[h] or H\*(RP∞; ℤ). The index holds nothing for the classification theorem, C1.5a or line-bundle classification.

**C2** is partial. It has the Thom isomorphism over compact bases and with field coefficients, the Gysin sequence, the integral Thom and Euler product formulas, and e(TM)[M] = χ(M). For oriented plane bundles, the Euler class is the sum of the collapse classes of a section's zero components. Still missing are the integral Thom isomorphism over non-compact bases, the primary obstruction, transverse zero loci in general rank, and C2.4–C2.6.

**C3** is partial. C3.0 has c₁ in every rank, but tensor additivity only for lines with disjointly vanishing sections. C3.1 has Leray–Hirsch over finitely trivialized bases, and the mod 2 projective-bundle formula over compact bases. C3.2 has Stiefel–Whitney classes over compact bases, but no Whitney law and no higher Chern classes. C3.3–C3.6 are untouched.

**C6** is formal only. It has multiplicative sequences, the L, Â and Todd series, and the Chern character polynomials, none of them attached to bundles. **C7** is partial: C7.1's L₃ identity is proved in the formal setting. **C4, C5 and C5a** are untouched.

## The frontier

- **The Whitney sum formula for Stiefel–Whitney classes.** The line class of P(E₁ ⊕ E₂) now restricts correctly to P(E₁) and P(E₂), and classes vanishing on P(Eᵢ) vanish on the open complements. What remains is to assemble the covering argument and deduce w(E ⊕ F) = w(E)w(F).
- **The complex projective-bundle formula and Chern classes.** This needs a degree-two line class on complex P(E), with basis 1, a, …, a^(r−1) over every coefficient ring. That basis then defines c_i for i ≥ 2. Leray–Hirsch beyond compact or finitely trivialized bases is also open.
- **H\*(CP∞; ℤ) = ℤ[h].** Only the finite rings H\*(CPⁿ) are computed. General tensor additivity of c₁ waits on this and on line-bundle classification.
- **Classification by B_join(G).** Prove that numerable principal G-bundles correspond to homotopy classes of maps into Milnor's classifying space.
- **The rest of C2.** This means the integral Thom isomorphism over non-compact bases, transverse zero loci in general rank, and the Euler class as the primary obstruction.
