<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, the nonsqueezing theorem and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality, regularity and count of bigon/rectangle discs, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem, including the knot surgery formula and grid homology equals knot Floer homology","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations include integral Morse homology with local coefficients, smooth stable manifolds, Sard–Smale, Cerf genericity, finite-energy puncture removal, the convergence half of Gromov compactness, and the strip and bigon domain models for the Heegaard Floer count. Every layer is partial. No Floer strip complex, holomorphic Heegaard Floer complex or comparison theorem exists yet.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary).
- **The stable manifold theorem for pseudo-gradient flows**: at a critical point of index `k`, the stable and unstable manifolds [are smoothly embedded open discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Disc.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_unitBall_unstableSet) of dimensions `n − k` and `k`.
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) whose only degeneracies are births and deaths [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn).
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).
- **The index of cylinder operators**: for a path of asymptotic operators, the Fredholm index [is a difference of Conley–Zehnder indices](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/AsymptoticOperator/ContinuousPath.html#TauCeti.Floer.index_familyDomainTrajectoryOperator_eq_conleyZehnderIndex_sub).

### Notable definitions and infrastructure

- **Bigons as strips**: a Jordan domain bounded by two arcs [is the conformal image of a strip](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Strip.html#TauCeti.exists_continuousOn_bijOn_strip_image_setOf_im_eq_zero_eq_frontier_diff), uniquely up to translation, and gives a [holomorphic disc in the symmetric product](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SymmetricPower/Bigon.html#TauCeti.exists_contMDiffOn_bijOn_cons_image_strip). Jordan rectangles already had the corresponding map into `Sym² ℂ`. These model the index-one discs counted by `ĈF`.
- **The refined grading of the strands algebra**: [grading refinement data](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/StrandsAlgebra/RefinedGrading.html#TauCeti.MatchedGradingRefinement) grade the bordered algebra by the Lipshitz–Ozsváth–Thurston group `G(Z)`. Bordered type `A` and type `D` modules need this grading.
- **The knot surgery mapping cone**: the complexes `A_s` carry [the restricted `CFK^∞` differential](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Knot/MappingCone.html#TauCeti.HeegaardRegionSystem.knotInfinitySurgeryDifferential), and given an identification `Φ`, the infinite cone has the homology of a finite truncation.

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has the complex with local coefficients, continuation, the signed cup product, Künneth, duality, Bott complexes, Cerf genericity and Witten's two bounds. It now also has genericity of continuation maps in submersive families. It lacks Cerf chain changes, vanishing of the associativity defects in the critical index, a Witten rank equality and `I_t` on manifolds.
- **Layer 2** has Sard–Smale, determinant bundles, local properness and compact F0.6, and now local parametric transversality for Euclidean trajectories. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch, linear strip gluing and Maslov indices of paths. Index equals spectral flow in finite dimensions, and for compactly embedded domains along shifts, for invertible paths and when the crossings lie in a finite-dimensional block. Cylinder operators have the Conley–Zehnder formula. The general statement for symmetric paths, general surface Riemann–Roch and weighted-end comparisons are not established here.
- **Layer 4** has the local theory, energy quantization, puncture removal (now also at curved totally real boundaries) and the convergence half of compactness. It also has the ingredients of nonsqueezing. It lacks bubble trees, transversality, gluing, global Moser, nonsqueezing itself and the contraction of `G₀`.
- **Layer 5** has confinement and action–energy identities, but no strip complex.
- **Layer 6** is mainly combinatorial. It has admissibility, the Maslov index, quadruple diagrams with their rectangle domains, and now the bigon and rectangle disc models.
- **Layer 7** has the strands algebra with its refined grading. Its compactness theory has begun, with Morse–Bott orbit families in stable Hamiltonian structures and finiteness of stable bordered domain types.
- **Layer 8** has the hypercube, the lattice algebra, the knot mapping cone, the chain-level grid–Heegaard identification and admissibility of grid diagrams. It has no comparison theorem.

## The frontier

- **The empty bigon and rectangle count**: the disc models now exist and are unique up to translation. What remains is their regularity, excluding other index-one domains, and the count itself.
- **Geometric Morse associativity**: the remaining step is to show that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish in the critical index. Composing continuation maps needs the same step.
- **Cerf chain changes**: genericity, normal forms and the kernel of the linearization along a newborn trajectory exist. The signed chain changes at birth–death and handle-slide events remain.
- **The knot surgery formula**: the truncated cone exists. What remains is to construct `Φ` and to identify the cone with the Floer homology of the surgered manifold.
- **Nonsqueezing**: what remains is to show that evaluation on class-`A` spheres is onto for a generic tame `J`, which waits on transversality and bubbling control.
