<!--tauceti-status:v1 {"roadmap":"CharacteristicClasses","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"C1","remaining":"H*(RP∞;Z), classification by B_join(G), C1.5a Eilenberg–MacLane comparisons, C1.6 line classification, Čech/singular comparison","state":"partial"},{"id":"C2","remaining":"integral Thom iso over general bases, primary obstruction, transverse zero loci in general rank, Gysin composition, C2.5-C2.6","state":"partial"},{"id":"C3","remaining":"complex line class on P(E) and Chern classes c_i (i≥2) with Whitney law, general tensor additivity of c1, Pontryagin classes, C3.3-C3.6","state":"partial"},{"id":"C4","state":"untouched"},{"id":"C5","state":"untouched"},{"id":"C5a","state":"untouched"},{"id":"C6","remaining":"attaching the multiplicative series and Chern character to bundles; suspension characters, Thom correction, Riemann-Roch","state":"partial"},{"id":"C7","remaining":"transport L3 and the pinned genus polynomials to bundle classes and pair with fundamental classes; C7.2-C7.6","state":"partial"}],"readme_sha":"c19f0cdf2661f68b1e1791c70c941d8cdff9e2285b3d5f8a7424fb86ee8a72c0","roadmap":"CharacteristicClasses","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: CharacteristicClasses

This file documents the status of the CharacteristicClasses roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The real Thom–Euler–Gysin layer is well along, and mod 2 Stiefel–Whitney classes satisfy the Whitney sum formula over compact bases. The complex side has c₁, the cohomological projective-bundle formula and the ring H\*(CP∞; ℤ) = ℤ[h], but no higher Chern classes. The degree-twelve L-polynomial is proved formally. The classification theorem, Pontryagin classes, Chern–Weil theory and the compact-Lie layers have not begun.

### Named results

- **The Euler characteristic theorem** — on a compact boundaryless oriented smooth manifold, the Euler class of the tangent bundle [evaluates on the fundamental class to χ(M)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/EulerClass.html#TauCeti.Manifold.Orientation.evalFundamentalClass_eulerClass_eq_eulerChar).
- **The Thom isomorphism** — a ↦ π\*a ⌣ u is bijective in all degrees [over a compact base](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Isomorphism.html#TauCeti.bijective_thomMap_of_compactSpace), and [over any base with field coefficients](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Homology.html#TauCeti.bijective_thomMap_of_field).
- **The Whitney sum formula for Stiefel–Whitney classes** — for real bundles with fibre metrics over a compact base, [w(E₁ ⊕ E₂) = w(E₁)w(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/WhitneySum.html#TauCeti.stiefelWhitneyClass_hermitianSum).
- **The projective-bundle formula** — over a compact base, H\*(P(E)) is free over the base on the powers of the line class, [mod 2 for real bundles](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/LineClass.html#TauCeti.ProjectiveBundle.lerayHirsch_singularCohomologyPow_modTwoLineClass_bijective), and [with any coefficients for complex bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/LerayHirsch/ComplexProjective.html#TauCeti.ProjectiveBundle.lerayHirsch_singularCohomologyPow_bijective_complex), given a degree-two class that generates on each fibre.
- **The cohomology of CP∞** — for any generator c of H²(CP∞; K), [K[X] ≅ ⨁ H²ⁱ(CP∞; K)](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/ComplexProjective/Cohomology/Infinite.html#TauCeti.ComplexProjectiveSpace.Infinite.evenSingularCohomologyAlgEquiv), and odd degrees vanish. With K = ℤ this is H\*(CP∞; ℤ) = ℤ[h], beside the earlier [H\*(RP∞; 𝔽₂) = 𝔽₂[a]](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/RealProjective/Cohomology/Infinite.html#TauCeti.RealProjectiveSpace.Infinite.singularCohomologyAlgEquiv).

### Notable definitions and infrastructure

- The [Stiefel–Whitney classes](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/StiefelWhitney.html#TauCeti.stiefelWhitneyClass) of a real bundle with fibre metric over a compact base are defined by the projective relation in H\*(P(E); 𝔽₂). They are unique and metric-independent.
- The [first Chern class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Orientation/Complex/FirstChernClass.html#TauCeti.firstChernClass) of a complex bundle is c₁ of its determinant line; for a line it is the Euler class.
- [Milnor's classifying space](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.html#TauCeti.MilnorClassifyingSpace) B_join(G) carries a principal bundle with contractible total space. For metrizable G its base is [paracompact](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Metrizable.html#TauCeti.instParacompactSpaceMilnorClassifyingSpace).

### Roadmap coverage

**C1** is partial. It has:

- the frame and metric material of C1.0–C1.1a, with continuous fibrewise Gram–Schmidt;
- the Milnor join;
- compact-support Bocksteins;
- the cell structures of CPⁿ and RPⁿ, and the rings of CPⁿ, CP∞ and RP∞ (mod 2);
- the torus models;
- w₁ for real lines.

It does not have H\*(RP∞; ℤ), the classification theorem, the comparisons of C1.5a or the line-bundle classification of C1.6. For C1.2b, a flasque sheafified singular-cochain complex is [exact in positive degrees on locally contractible spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Sheaf/Exact.html#TopCat.isZero_singularCochainSheafComplex_homology_of_locallyContractible), but the Čech/singular comparison is not in.

**C2** is partial. It has:

- the Thom isomorphism over compact bases, over finite trivializing covers and with field coefficients;
- the Gysin sequence;
- the integral Thom and Euler product formulas;
- e(TM)[M] = χ(M);
- for C2.4, [the Gysin map of a tube](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Tube/Basic.html#TauCeti.tubeGysinMap), with isotopy invariance, base change, and the projection and self-intersection formulas.

It is missing the integral Thom isomorphism over general bases, the primary obstruction, transverse zero loci in general rank, the composition law for Gysin maps, and C2.5–C2.6.

**C3** is partial:

- C3.0 has c₁ in every rank, with tensor additivity only for lines that have sections with disjoint zero sets.
- C3.1 has Leray–Hirsch over finitely trivialized bases and both projective-bundle formulas.
- C3.2 has Stiefel–Whitney classes with their Whitney law over compact bases, but no complex line class on P(E) and no cᵢ for i ≥ 2.
- C3.3–C3.6 are untouched.

**C6** is formal only: multiplicative sequences, the L, Â and Todd series and the Chern character polynomials, none attached to bundles. **C7** is partial: only C7.1's L₃ identity is proved, in the formal setting. **C4, C5 and C5a** are untouched.

## The frontier

- **Chern classes in every degree.** The complex projective-bundle formula takes any fibrewise generator c ∈ H²(P(E)). What remains is to build c as c₁ of the tautological line on complex P(E), read off the classes cᵢ, and match the degree-two term with C3.0's c₁.
- **Line-bundle classification and tensor additivity of c₁.** H\*(CP∞; ℤ) = ℤ[h] is proved. What remains is C1.5a's CP∞ ≃ K(ℤ, 2) and RP∞ ≃ K(ℤ/2, 1), then C1.6's classification of lines, which gives general tensor additivity.
- **Classification by B_join(G).** Numerable principal G-bundles should correspond to homotopy classes of maps into Milnor's classifying space.
- **The Čech/singular comparison.** The sheafified cochain complex still needs exactness in degree zero, acyclicity on paracompact spaces and the comparison map to Čech cohomology.
- **The rest of C2.2–C3.2.** The integral Thom isomorphism over general bases, the Euler class as primary obstruction, w_n = e(E) mod 2, and w₁ as the orientation-cover class.
