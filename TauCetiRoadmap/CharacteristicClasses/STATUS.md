<!--tauceti-status:v1 {"roadmap":"CharacteristicClasses","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"C1","remaining":"H*(CP∞;Z)=Z[h], H*(RP∞;Z), classification by B_join(G), C1.5a Eilenberg–MacLane comparisons, line-bundle classification","state":"partial"},{"id":"C2","remaining":"integral Thom iso over general bases, primary obstruction, transverse zero loci in general rank, C2.4-C2.6","state":"partial"},{"id":"C3","remaining":"complex line class on P(E) and Chern classes c_i (i≥2) with Whitney law, general tensor additivity of c1, Pontryagin classes, C3.3-C3.6","state":"partial"},{"id":"C4","state":"untouched"},{"id":"C5","state":"untouched"},{"id":"C5a","state":"untouched"},{"id":"C6","remaining":"attaching the multiplicative series and Chern character to bundles; suspension characters, Thom correction, Riemann-Roch","state":"partial"},{"id":"C7","remaining":"transport L3 and the pinned genus polynomials to bundle classes and pair with fundamental classes; C7.2-C7.6","state":"partial"}],"readme_sha":"c19f0cdf2661f68b1e1791c70c941d8cdff9e2285b3d5f8a7424fb86ee8a72c0","roadmap":"CharacteristicClasses","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: CharacteristicClasses

This file documents the status of the CharacteristicClasses roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For real bundles, the Thom–Euler–Gysin layer is well along. Over compact bases, the mod 2 Stiefel–Whitney classes now satisfy the Whitney sum formula. The complex side has c₁ and the cohomological projective-bundle formula, but no higher Chern classes. The degree-twelve L-polynomial is proved formally. The classification theorem, Pontryagin classes, Chern–Weil theory and the compact-Lie layers have not begun.

### Named results

- **The Euler characteristic theorem.** On a compact boundaryless oriented smooth manifold, the Euler class of the tangent bundle [evaluates on the fundamental class to χ(M)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/EulerClass.html#TauCeti.Manifold.Orientation.evalFundamentalClass_eulerClass_eq_eulerChar). It is deduced from the sum-of-local-indices formula.
- **The Thom isomorphism.** The map a ↦ π\*a ⌣ u is bijective in all degrees [over a compact base](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Isomorphism.html#TauCeti.bijective_thomMap_of_compactSpace), and [over any base with field coefficients](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Homology.html#TauCeti.bijective_thomMap_of_field). The Gysin sequence follows wherever the Thom map is bijective.
- **The Whitney sum formula for Stiefel–Whitney classes.** For real bundles with fibre metrics over a compact base, [w(E₁ ⊕ E₂) = w(E₁)w(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/WhitneySum.html#TauCeti.stiefelWhitneyClass_hermitianSum).
- **The projective-bundle formula.** Over a compact base, for a real bundle of rank N + 1, the mod 2 cohomology of P(E) is [free over the base on 1, a, …, a^N](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/LineClass.html#TauCeti.ProjectiveBundle.lerayHirsch_singularCohomologyPow_modTwoLineClass_bijective), where a is the line class. For a complex bundle, the cohomology of P(E) with any commutative coefficients is [free on 1, c, …, c^N](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/LerayHirsch/ComplexProjective.html#TauCeti.ProjectiveBundle.lerayHirsch_singularCohomologyPow_bijective_complex) for any degree-two class c that generates on each fibre.
- **The degree-twelve L-polynomial.** [L₃ = (62p₃ − 13p₁p₂ + 2p₁³)/945](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/GenusPolynomials.html#TauCeti.multiplicativeSequence_cartier_hirzebruchLSeries_three) holds as an identity of multiplicative-sequence polynomials, and also in the roots.

### Notable definitions and infrastructure

- The [Stiefel–Whitney classes](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/StiefelWhitney.html#TauCeti.stiefelWhitneyClass) of a real bundle with fibre metric over a compact base are defined by the projective relation in H\*(P(E); 𝔽₂), which [determines them uniquely](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/StiefelWhitney.html#TauCeti.eq_stiefelWhitneyClass_of_sum_eq_zero). They are natural and [independent of the metric](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Isomorphism.html#TauCeti.stiefelWhitneyClass_withFiberMetric), and compact C¹ manifolds get tangent classes.
- The [first Chern class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Orientation/Complex/FirstChernClass.html#TauCeti.firstChernClass) of a complex bundle is c₁ of its determinant line. For a line, c₁ is its Euler class.
- [Milnor's classifying space](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.html#TauCeti.MilnorClassifyingSpace) B_join(G) carries its principal bundle with contractible total space, the carrier for the classification theorem.

### Roadmap coverage

**C1** is partial. It has the frame and metric-change material of C1.0–C1.1a, the Milnor join, the compact-support Bocksteins, the CPⁿ cell structures and cohomology rings, the torus models, w₁ for real lines and [H\*(RP∞; 𝔽₂) = 𝔽₂[a]](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/RealProjective/Cohomology/Infinite.html#TauCeti.RealProjectiveSpace.Infinite.singularCohomologyAlgEquiv). The index holds nothing for H\*(CP∞; ℤ) = ℤ[h], H\*(RP∞; ℤ), the classification theorem, C1.5a or line-bundle classification.

**C2** is partial. It has the Thom isomorphism over compact bases, over finite trivializing covers and with field coefficients. It also has the Gysin sequence, the integral Thom and Euler product formulas, and e(TM)[M] = χ(M). Missing are the integral Thom isomorphism over general bases, the primary obstruction, transverse zero loci in general rank, and C2.4–C2.6.

**C3** is partial. C3.0 has c₁ in every rank, but tensor additivity only for lines with disjointly vanishing sections. C3.1 has Leray–Hirsch over finitely trivialized bases and both projective-bundle formulas over compact bases. C3.2 has Stiefel–Whitney classes with their Whitney law over compact bases, but no complex line class on P(E), no cᵢ for i ≥ 2 and no Whitney law for c. C3.3–C3.6 are untouched.

**C6** is formal only. It has multiplicative sequences, the L, Â and Todd series, and the Chern character polynomials, none of them attached to bundles. **C7** is partial: only C7.1's L₃ identity is proved, in the formal setting. **C4, C5 and C5a** are untouched.

## The frontier

- **Chern classes in every degree.** The complex projective-bundle formula is proved for any fibrewise generator c ∈ H²(P(E)). What remains is to construct c as c₁ of the tautological line on complex P(E), read off cᵢ from the relation, and prove that the degree-two coefficient is C3.0's c₁.
- **The rest of C3.2 for Stiefel–Whitney classes.** This means w_n = e(E) mod 2, w₁ as the orientation-cover class, the comparison with Chern classes, and the extension beyond compact bases.
- **H\*(CP∞; ℤ) = ℤ[h].** Only the finite rings H\*(CPⁿ) are computed. General tensor additivity of c₁ waits on this and on line-bundle classification.
- **Classification by B_join(G).** Prove that numerable principal G-bundles correspond to homotopy classes of maps into Milnor's classifying space.
- **The rest of C2.** This means the integral Thom isomorphism over general bases, transverse zero loci in general rank, and the Euler class as the primary obstruction.
