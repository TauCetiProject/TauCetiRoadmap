<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, the nonsqueezing theorem and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli with transversality and gluing, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality, regularity and count of bigon/rectangle discs, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem, including the knot surgery formula and grid homology equals knot Floer homology","state":"partial"}],"readme_sha":"61ef0844290dd2641d8207f5941d03ff71e2cb825204ee4b9c01d0cdab51f5ea","roadmap":"HeegaardFloer","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations include integral Morse homology with local coefficients, smooth stable manifolds, Sard–Smale, Cerf genericity, finite-energy puncture removal and the convergence half of Gromov compactness. Floer strips now have their asymptotics, and the bigon and strip domain models for the Heegaard Floer count exist. Every layer is partial. No Floer strip complex, holomorphic Heegaard Floer complex or comparison theorem exists yet.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary).
- **The stable manifold theorem for pseudo-gradient flows**: at a critical point of index `k`, the stable and unstable manifolds [are smoothly embedded open discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Disc.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_unitBall_unstableSet) of dimensions `n − k` and `k`.
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) whose only degeneracies are births and deaths [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn). At each degeneracy a [pair of critical points of adjacent index is born or dies](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Fold.html#TauCeti.HasManifoldBirthDeathCriticalPointsOn.exists_mem_nhds_criticalPoints_inter_eq_pair).
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).
- **Asymptotics of Floer strips**: a finite-energy half-strip [converges to a chord](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/HalfStrip.html#TauCeti.SymplecticForm.exists_mem_mem_hasDerivWithinAt_tendstoUniformlyOn_atTop_of_floer) when the chords are isolated. At a nondegenerate chord between isotropic boundaries, its energy [decays exponentially](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/ExponentialDecay/Strip.html#TauCeti.SymplecticForm.exists_pos_eventually_setLIntegral_floerEnergyDensity_Ici_le_exp_of_disjoint).

### Notable definitions and infrastructure

- **Bigons as strips**: a Jordan domain bounded by two arcs [is the conformal image of a strip](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Strip.html#TauCeti.exists_continuousOn_bijOn_strip_image_setOf_im_eq_zero_eq_frontier_diff), uniquely up to translation. It gives a [holomorphic disc in the symmetric product](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SymmetricPower/Bigon.html#TauCeti.exists_contMDiffOn_bijOn_cons_image_strip). Rectangles have the analogous map into `Sym² ℂ`.
- **The refined grading of the strands algebra**: [grading refinement data](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/StrandsAlgebra/RefinedGrading.html#TauCeti.MatchedGradingRefinement) grade the bordered algebra by the Lipshitz–Ozsváth–Thurston group `G(Z)`.
- **The completed minus triangle map**: the [triangle map over `𝔽₂⟦U⟧`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Triple/Completed.html#TauCeti.HeegaardTripleRegionSystem.completedMinusTriangleMap) accommodates infinite domain counts, which occur [even for strongly admissible triples](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Triple/TwoHandle.html#TauCeti.HeegaardTripleRegionSystem.infinite_minusTriangleDomains_twoHandleTriple).

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has the complex with local coefficients, continuation, the signed cup product, Künneth, duality, Bott complexes with their reduction to finite models, Cerf genericity and Witten's two bounds. It also has the Hodge duality `⋆Δ_t = Δ_{−t}⋆`. It lacks Cerf chain changes, vanishing of the associativity defects in the critical index, a Witten rank equality and `I_t` on manifolds.
- **Layer 2** has Sard–Smale, determinant bundles with composition charts, local properness, compact F0.6 and local parametric transversality for Euclidean trajectories. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch, linear strip gluing, path Maslov indices and index equals spectral flow in special cases. It lacks the general symmetric-path case, surface Riemann–Roch and weighted ends.
- **Layer 4** has the local theory, energy quantization, puncture removal and the convergence half of compactness. It also has the chain `E(u) ≥ Area(u) ≥ ∫u*ω`, [with equality exactly for pseudoholomorphic maps](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Energy/Area.html#TauCeti.SmoothTwoForm.Compatible.energy_eq_area_and_area_eq_iff), and the ingredients of nonsqueezing. It lacks bubble trees, transversality, gluing, global Moser, nonsqueezing itself and the contraction of `G₀`.
- **Layer 5** has confinement, action–energy identities and strip asymptotics, but no strip moduli or complex.
- **Layer 6** is mainly combinatorial: admissibility, the Maslov index, triangle and rectangle domains, the bigon and rectangle disc models, and worked triangle maps.
- **Layer 7** has the strands algebra with its refined grading, Morse–Bott orbit families, finiteness of stable bordered domain types and the identification of the symplectization form with Lipshitz's split form.
- **Layer 8** has the hypercube, the lattice algebra, the knot mapping cone, the chain-level grid–Heegaard identification and admissibility of grid diagrams. It has no comparison theorem.

## The frontier

- **The exact strip complex**: the action, energy and asymptotics of strips now exist. Strip moduli spaces, their transversality and gluing, the differential, continuation and `HF(L, φ(L)) ≅ H_*(L)` remain.
- **The empty bigon and rectangle count**: the disc models exist and are unique up to translation. Their regularity, the exclusion of other index-one domains and the count itself remain.
- **Geometric Morse associativity**: the remaining step is to show that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish in the critical index.
- **Cerf chain changes**: genericity, the normal form and the local birth or death of a critical pair exist. The signed chain changes at birth–death and handle-slide events remain.
- **The knot surgery formula**: the truncated cone exists. What remains is to construct the identification `Φ` and to identify the cone with the Floer homology of the surgered manifold.
