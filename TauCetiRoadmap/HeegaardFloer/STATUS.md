<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, the nonsqueezing theorem and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality and energy bounds, the empty bigon/rectangle count, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem, including the knot surgery formula; only cone, hypercube, lattice algebra and the chain-level grid–Heegaard identification exist","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several pieces are in place: integral Morse homology, smooth stable and unstable manifolds on manifolds, Sard–Smale, Cerf genericity, two-sided Witten bounds, finite-energy puncture removal and the convergence half of Gromov compactness. On the combinatorial side, the bordered strands algebra now has its refined grading. Every layer is partial. No Floer strip complex, holomorphic Heegaard Floer complex or comparison theorem exists yet.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary).
- **The stable manifold theorem for pseudo-gradient flows**: at a critical point of index `k`, the stable and unstable manifolds [are smoothly embedded open discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Disc.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_unitBall_unstableSet) of dimensions `n − k` and `k`.
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) whose only degeneracies are births and deaths [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn), and they have a cubic normal form at each birth–death point.
- **Compactness off bubbling points**: in the local model, bounded-energy `J`-holomorphic curves have a subsequence [converging smoothly away from finitely many points](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Convergence/Smooth.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_iteratedFDeriv_subseq_off_finset).
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- **The refined grading of the strands algebra**: [grading refinement data](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/StrandsAlgebra/RefinedGrading.html#TauCeti.MatchedGradingRefinement) give each strand diagram a grading in the Lipshitz–Ozsváth–Thurston group `G(Z)`. The product is multiplicative for this grading and the differential has degree `λ⁻¹`. This is the grading that bordered type `A` and type `D` modules need rather than an integer grading.
- **The knot surgery mapping cone**: the complexes `A_s` carry [the restricted `CFK^∞` differential](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Knot/MappingCone.html#TauCeti.HeegaardRegionSystem.knotInfinitySurgeryDifferential), together with their vertical and horizontal maps. Given a quasi-isomorphism `Φ` between the two pointed `CF⁻` complexes, the cone [truncates to a finite cone with the same homology](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Knot/MappingCone.html#TauCeti.HeegaardRegionSystem.exists_toQuotientHomology_knotSurgeryConeTail_bijective).
- **The box tensor product**: for semi-free type `D` structures in characteristic two, it [computes the derived tensor product](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/Grading/DerivedTensor.html#TauCeti.TypeDStructure.nonempty_localizedFunctor_boxLocalizerMorphism_iso_derivedTensor).

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has the complex with local coefficients, continuation, the signed cup product, Künneth and duality. It also has smooth stable and unstable discs, Bott complexes, Cerf genericity and Witten's two bounds. It lacks Cerf chain changes, the vanishing of the associativity defects, a Witten rank equality and `I_t` on manifolds.
- **Layer 2** has Sard–Smale, determinant bundles, local properness of semi-Fredholm maps and compact F0.6. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch, linear strip gluing, Peetre's lemma and the relative Maslov index of paths. Index equals minus spectral flow only in finite dimensions.
- **Layer 4** has the local theory, energy quantization and finite-energy puncture removal. It also has the convergence half of compactness and the area and moduli-space ingredients of nonsqueezing. It lacks bubble trees, transversality, gluing, global Moser and the nonsqueezing theorem itself.
- **Layer 5** has confinement, action–energy identities and constancy of discs on exact cotangent graphs, but no strip complex.
- **Layers 6 and 7** are combinatorial, apart from nearly-symmetric structures, positivity of `n_z` and the rectangle map into `Sym² ℂ`. Layer 7's strands algebra has its differential, matched subalgebra, occupancy summands, opposite and refined grading.
- **Layer 8** has the hypercube, hyperbox, surgery-cone and lattice algebra, the knot mapping cone and the chain-level grid–Heegaard identification, but no comparison theorem.

## The frontier

- **Geometric Morse associativity**: rigid trees are finite and signed, and the defects vanish for index reasons. The remaining step is to show that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish in the critical index, and to do the same for composing continuations.
- **Cerf chain changes**: so far the Cerf modules cover only genericity and normal forms. The signed chain changes at birth–death and handle-slide events remain, along with their comparison with continuation maps.
- **The knot surgery formula**: the truncated cone exists. What remains is to construct `Φ` and to identify the cone with the Floer homology of the surgered manifold.
- **Nonsqueezing**: a squeezing embedding is known to miss the evaluation map of class-`A` spheres, and for the product structure that moduli space is compact. The remaining step is to show that evaluation is onto for a generic tame `J`, which waits on transversality and bubbling control.
- **The empty-rectangle count**: the local map into `Sym² ℂ` exists. Uniqueness up to translation, regularity, the bigon model and the exclusion of other index-one domains remain.
