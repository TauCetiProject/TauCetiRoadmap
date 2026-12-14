<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, nonsqueezing and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality and energy bounds, the empty bigon/rectangle count, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem, including the knot surgery formula; only cone, hypercube, lattice algebra and the chain-level grid–Heegaard identification exist","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are in place: integral Morse homology, smooth stable and unstable manifolds on manifolds, Sard–Smale, Cerf genericity, two-sided Witten bounds and the convergence half of Gromov compactness. Every layer is partial. There is still no Floer strip complex, no holomorphic Heegaard Floer complex and no comparison theorem.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary). Its dual [is the cochain complex with values in the dual system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/LinearDual.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseComplexLinearDualIso).
- **The stable manifold theorem for pseudo-gradient flows**: at a critical point of index `k`, the stable and unstable manifolds [are smoothly embedded open discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Disc.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_unitBall_unstableSet) of dimensions `n − k` and `k`. On their tangent spaces the Hessian is [definite](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Tangent.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_stableSet).
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) with only birth–death degeneracies [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn). At each birth–death point they have [a cubic normal form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/NormalForm.html#TauCeti.HasManifoldBirthDeathCriticalPointsOn.exists_birthDeathPotential_chart).
- **Compactness off bubbling points**: in the local model, bounded-energy `J`-holomorphic curves have a subsequence [converging smoothly away from finitely many points](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Convergence/Smooth.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_iteratedFDeriv_subseq_off_finset), also up to a totally real boundary.
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- [The Maslov-graded complex of a grid diagram's Heegaard diagram is the filtered grid complex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Grid/Minus/Filtered.html#TauCeti.GridDiagram.fullGradedComplexIsoGradedFilteredComplex). This is the combinatorial side of the grid comparison R3.
- **The knot surgery mapping cone**: the complexes `A_s` with [the restricted `CFK^∞` differential](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Knot/MappingCone.html#TauCeti.HeegaardRegionSystem.knotInfinitySurgeryDifferential) and their vertical and horizontal maps. The cone [truncates to a finite cone with the same homology](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Knot/MappingCone.html#TauCeti.HeegaardRegionSystem.exists_toQuotientHomology_knotSurgeryConeTail_bijective), given a quasi-isomorphism `Φ` between the two pointed `CF⁻` complexes.
- [The box tensor product computes the derived tensor product](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/Grading/DerivedTensor.html#TauCeti.TypeDStructure.nonempty_localizedFunctor_boxLocalizerMorphism_iso_derivedTensor) for semi-free type `D` structures in characteristic two.

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has:
  - the complex with local coefficients, continuation, the signed cup product, Künneth and duality;
  - smooth stable and unstable discs;
  - Bott complexes and gluing;
  - Cerf genericity with its normal form, and Witten's two bounds.

  It lacks Cerf chain changes, associativity and composition from counted trajectories, a Witten rank equality, and `I_t` on manifolds.
- **Layer 2** has Sard–Smale, determinant bundles, local properness of semi-Fredholm maps and compact F0.6. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch, linear strip gluing, Peetre's lemma and the relative Maslov index of paths. Index equals minus spectral flow only in finite dimensions.
- **Layer 4** has:
  - the local theory;
  - energy quantization and isoperimetric energy bounds;
  - the convergence half of compactness.

  It lacks bubble trees, transversality, gluing, global Moser and nonsqueezing.
- **Layer 5** has confinement, action–energy identities and [constancy of discs on exact cotangent graphs](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Disc.html#TauCeti.exists_eqOn_const_of_isJHolomorphicAt_differential_graph), but no strip complex.
- **Layers 6 and 7** are combinatorial apart from nearly-symmetric structures, positivity of `n_z` and the rectangle map into `Sym² ℂ`.
- **Layer 8** has hypercube, hyperbox, surgery-cone and lattice algebra, the knot mapping cone and the chain-level grid–Heegaard identification, but no comparison theorem.

## The frontier

- **Geometric Morse associativity**: rigid trees are finite and signed, and one-dimensional tree spaces end in broken trees. What remains is to show that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish, and the same for composing continuations.
- **Cerf chain changes**: the Cerf modules contain only genericity and normal forms. The signed chain changes at birth–death and handle-slide events remain, along with their comparison with continuation maps.
- **The knot surgery formula**: the truncated cone exists. What remains is to construct `Φ` and to identify the cone with the Floer homology of the surgered manifold.
- **Witten's integration comparison**: combine the two bounds into a rank equality on manifolds, then define `I_t` there and prove it is eventually an isomorphism onto the Morse cochain complex.
- **The empty-rectangle count**: the local map into `Sym² ℂ` exists. Uniqueness up to translation, regularity, the bigon model and the exclusion of other index-one domains remain.
