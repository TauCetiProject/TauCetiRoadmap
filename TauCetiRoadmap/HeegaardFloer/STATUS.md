<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, and Witten's integration map I_t on manifolds with its Morse comparison","state":"partial"},{"id":"Lane M","remaining":"Cerf chain changes, vanishing of associativity defects in the critical index, and Witten's integration map I_t on manifolds with its Morse comparison","state":"partial"},{"id":"Layer 2","remaining":"density for noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness of moduli spaces, transversality, analytic gluing, the nonsqueezing theorem and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip transversality on manifolds, strip moduli and gluing, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality, regularity and count of bigon/rectangle discs, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem beyond the one-vertex lattice case, including the knot surgery formula and grid homology equals knot Floer homology","state":"partial"}],"readme_sha":"61ef0844290dd2641d8207f5941d03ff71e2cb825204ee4b9c01d0cdab51f5ea","roadmap":"HeegaardFloer","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations include integral Morse homology with local coefficients, smooth stable manifolds, Cerf genericity, Witten's eigenform count, Sard–Smale, global Moser, puncture removal and the convergence half of Gromov compactness. Floer strips have their asymptotics and the surjectivity input for transversality. Every layer is partial. No Floer strip complex, holomorphic Heegaard Floer complex or Floer comparison theorem exists yet.

### Named results

- **The Morse complex with local coefficients**: under Morse–Smale transversality, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary).
- **The stable manifold theorem for pseudo-gradient flows**: at a critical point of index `k`, the stable and unstable manifolds [are smoothly embedded open discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Disc.html#TauCeti.IsAdaptedPseudoGradient.exists_isSmoothEmbedding_unitBall_unstableSet) of dimensions `n − k` and `k`.
- **Witten's count of low-lying eigenforms**: on a closed oriented Riemannian manifold, for large `t` the Witten Laplacian has [as many low-energy `k`-forms as there are critical points of index `k`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Count.html#TauCeti.eventually_exists_finrank_eq_ncard_and_forall_rank_le_ncard_wittenLaplacian), with [a gap linear in `t`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.exists_eventually_forall_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian) above them.
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) whose only degeneracies are births and deaths [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn).
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- **Floer strips, analytically**: a finite-energy half-strip [converges to a chord](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/HalfStrip.html#TauCeti.SymplecticForm.exists_mem_mem_hasDerivWithinAt_tendstoUniformlyOn_atTop_of_floer) when chords are isolated. With boundary on two subspaces of a linear target, the linearized operator [becomes onto after adding Hamiltonian variations](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Transversality/Surjective.html#TauCeti.SymplecticForm.range_floerStripSobolevOperator_sup_span_hamiltonianVariations_eq_top).
- **Bigons as strips**: a Jordan domain bounded by two arcs [is the conformal image of a strip](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Strip.html#TauCeti.exists_continuousOn_bijOn_strip_image_setOf_im_eq_zero_eq_frontier_diff). This gives a [holomorphic disc in the symmetric product](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SymmetricPower/Bigon.html#TauCeti.exists_contMDiffOn_bijOn_cons_image_strip).
- **Completed lattice homology**: over `𝔽₂[[U]]`, the lattice complex of an `n`-framed vertex [is the surgery mapping cone of the unknot](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Covector/UnknotSurgery.html#TauCeti.oneVertexCompletedCovectorHomologyEquiv).

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has the complex with local coefficients, continuation, the signed cup product, Künneth, Bott complexes, Cerf genericity with the birth–death normal form, and Witten's count and gap. It lacks Cerf chain changes, vanishing of the associativity defects, and the integration map `I_t` on manifolds with its comparison to the Morse complex.
- **Layer 2** has Sard–Smale, determinant bundles, local properness, compact closed-return genericity (F0.6) and local parametric transversality for trajectories. Noncompact F0.6 has its `Gδ` half but not density. Manifold trajectory charts and F0.4 are missing.
- **Layer 3** has disc Riemann–Roch, linear strip gluing, path Maslov indices and index equals spectral flow in special cases. It lacks the general symmetric-path case, surface Riemann–Roch and weighted ends.
- **Layer 4** has the local theory, energy quantization, puncture removal, the convergence half of compactness, [global Moser stability](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Moser/Isotopy.html#TauCeti.SmoothTwoForm.exists_isotopy_mpullback_eq), and the ingredients of nonsqueezing. It lacks compactness of moduli spaces by bubble trees, transversality, gluing, nonsqueezing itself and the contraction of `G₀`.
- **Layer 5** has action–energy identities, strip asymptotics and the surjectivity of the universal linearized operator. It has no strip moduli spaces and no complex.
- **Layer 6** is mainly combinatorial: admissibility, the Maslov index, triangle and rectangle domains, bigon and rectangle disc models, and worked triangle maps.
- **Layer 7** has the strands algebra with its refined grading, Morse–Bott orbit families, finiteness of stable bordered domain types, and confinement of curves with holomorphic projection to the strip.
- **Layer 8** has the hypercube, the knot mapping cone, the chain-level grid–Heegaard identification, the unknot surgery maps and the one-vertex lattice comparison. It has no comparison theorem between Floer theories.

## The frontier

- **The exact strip complex**: what remains is the transversality theorem on manifolds, strip moduli spaces and their gluing, the differential, continuation, and `HF(L, φ(L)) ≅ H_*(L)`.
- **Witten's integration map**: the count and gap exist. `I_t(ω)(p) = ∫_{D(p)} e^{tf} ω` on manifolds, its cochain identity and its eventual isomorphism with the Morse complex remain.
- **The empty bigon and rectangle count**: the disc models exist. Their regularity, the exclusion of other index-one domains and the count itself remain.
- **Geometric Morse associativity and Cerf chain changes**: what remains is to show that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish in the critical index. The signed chain changes at birth–death and handle-slide events are also missing.
- **The lattice and knot surgery comparisons**: the one-vertex case and the truncated knot cone exist. What remains is the lattice comparison for general plumbing trees, the construction of the identification `Φ`, and identifying the cone with the Floer homology of the surgered manifold.
