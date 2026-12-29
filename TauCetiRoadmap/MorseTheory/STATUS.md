<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"beyond the roadmap: torsion-aware integral Morse–Bott inequalities, and integral inequalities with non-orientable negative bundles","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done, and the work now goes beyond the roadmap. Over rings such as ℤ, the Morse inequalities hold for ranks: for Morse functions, and for Morse–Bott bands when the negative bundles have Thom classes. Projective space is a fully worked test case, ℤ/2 torsion included, but no general inequality records torsion.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, the alternating partial sums of the ranks of H(M; V) are bounded by the matching sums of critical counts weighted by rank V. Here V is a finitely generated module over a field or over a ring such as ℤ ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold carrying a smooth function with exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C. No orientation of the negative bundles is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The Lusternik–Schnirelmann minimum on projective spaces**: every smooth function on ℝℙⁿ or ℂℙⁿ has at least n + 1 critical points, degenerate or not, and the moment function attains this ([`minCriticalCount_projectivization_real`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/MinCriticalCount.html#TauCeti.minCriticalCount_projectivization_real), [`minCriticalCount_projectivization_complex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/MinCriticalCount.html#TauCeti.minCriticalCount_projectivization_complex)).

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. Its cells do not depend on the chart up to homotopy, and this holds over compact parameter spaces too: [Milnor's Lemma 3.6 over a compact parameter space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cell/Family/Comparison.html#TauCeti.exists_fiberHomotopyEquiv_fiberwiseCellAttachment_morseFamilyAttachingMap) reattaches the cells of two chart families by a fibre homotopy equivalence.
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on that level. [The rank of each negative bundle is the Morse index](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/NormalSubbundle.html#TauCeti.SmoothEmbedding.IsNondegenerateCriticalSubmanifold.manifoldMorseIndex_eq_card_of_hasLocalSubbundleFrames). Its twist is carried by [the orientation local system of the negative normal bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Family/NegativeOrientation.html#TauCeti.IsMorseBottFamily.negativeNormalOrientationSystem), and the twisted Morse–Bott inequalities are built on it.
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence), in the roadmap's E¹ convention. For a Morse–Bott function, its first page is twisted homology over any ring. On ℝℙⁿ, the sublevel spectral sequence of the moment function [agrees with the skeletal one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Projectivization/RealCellular.html#TauCeti.RealProjectiveSpace.skeletalSpectralSequenceIsoProjectiveMomentFunction) and degenerates at the second page.

### Roadmap coverage

All six layers are done.

- **Layers 1–3** cover normal forms, including the parametric Morse lemma along a whole zero section and a Morse–Bott lemma in product coordinates. They also give handles in pushout form, cell comparisons over compact families of charts, the CW model, and sublevels at regular values as closed cofibrations. Strong approximation is in place, with Morse functions open and dense in the strong Whitney topology.
- **Layer 4** has the inequalities, the Lusternik–Schnirelmann bound, both sphere theorems and perfect Morse functions. The bound also holds on compact sublevels, and the count is exact on both projective spaces. On ℂℙⁿ and ℝℙⁿ the cellular chains are the Morse relative homology of the moment function.
- **Layer 5** has the intrinsic definition, the normal-bundle Morse lemma, multi-component attachment, the twisted Thom identification over every commutative ring, the critical-band spectral sequence, the inequalities and the Euler-characteristic formula.
- **Layer 6** has exponential convergence of gradient trajectories, along with monotonicity lemmas that need only a C¹ metric. On the round sphere the rate is sharp: the distance to the south pole [decays like e^{−t} and no faster](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Sphere/GradientFlow.html#TauCeti.not_exists_riemannianEDist_le_mul_exp_maximalIntegralCurve_neg_mgradient_sphereHeight).

## The frontier

- **Torsion in the Morse and Morse–Bott inequalities**: torsion appears only in worked examples, such as the ℤ/2 terms on the second page of the ℝℙⁿ sublevel spectral sequence. The general integral statements concern ranks, Serre classes or freeness, and a search of the index found no inequality that records torsion. Such a form would go beyond the roadmap as written.
- **Integral Morse–Bott inequalities with unorientable negative bundles**: the ℤ-coefficient band inequalities are established here only under Thom-class or orientation hypotheses. The index does not show whether the twisted strong form holds over ℤ, so that remains unclear.
- **The Bott complex from trajectories**: building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
