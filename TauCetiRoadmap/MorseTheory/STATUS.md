<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"beyond the roadmap: torsion-aware integral Morse–Bott inequalities, and integral inequalities with non-orientable negative bundles","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done, and the work now goes beyond what the roadmap requires. Over rings such as ℤ, the Morse inequalities hold for ranks for Morse functions, and for Morse–Bott bands when the negative bundles have Thom classes. The projective test cases now identify Morse relative homology with cellular chains. No result found in the index records torsion.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, the alternating partial sums of the ranks of H(M; V) are bounded by the matching sums of critical counts weighted by rank V. Here V is a finitely generated module over a field or over a ring such as ℤ ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold carrying a smooth function with exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C. No orientation of the negative bundles is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The Morse–Bott inequalities**: a compact manifold satisfies the strong inequalities against the twisted counts cₖ = Σ rank H_{k−λ}(C; o(ν⁻) ⊗ K) ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber)), and so does any compact band. With Thom classes on the negative bundles, the band form holds over any commutative noetherian ring with the rank–nullity property, ℤ included ([`…_sublevelPair_le_finsum_of_isThomClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities/Untwisted.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_of_isThomClass)).

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. The global CW model, the inequalities and the critical-band spectral sequences all rest on it. Its cells are now known to be well defined up to homotopy: [characteristic maps of two charts agree up to the polar factor of their transition](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cell/CharacteristicHomotopy.html#TauCeti.exists_homotopy_morseCharacteristicMap_polarFactor).
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on that level. Its twist is carried by [the orientation local system of the negative normal bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Family/NegativeOrientation.html#TauCeti.IsMorseBottFamily.negativeNormalOrientationSystem).
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence), in the roadmap's E¹ convention. For a Morse–Bott function its first page is twisted homology over any ring, and in the lacunary case [its later differentials vanish](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/SpectralSequence.html#TauCeti.IsMorseBottFamily.filteredSpaceSpectralSequence_page_d_eq_zero_of_forall_isZero_twistedHomology_or_isZero).

### Roadmap coverage

All six layers are done.

- **Layers 1–3** cover normal forms, including the parametric Morse lemma along a whole zero section and a Morse–Bott lemma in product coordinates. They also give handles in pushout form, the CW model, and sublevels at regular values as closed cofibrations. Strong approximation is in place, with Morse functions open and dense in the strong Whitney topology. Reattachment maps compose up to homotopy, and the handle-to-cell comparison holds at every admissible width.
- **Layer 4** has the inequalities, the Lusternik–Schnirelmann bound, both sphere theorems and perfect Morse functions. On ℂℙⁿ and ℝℙⁿ, [the cellular chains are the Morse relative homology of the moment function](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Projectivization/Cell/Cellular.html#TauCeti.isIso_singularHomologyMap_projectiveMomentSkeletonPairMap).
- **Layer 5** has the intrinsic definition, the normal-bundle Morse lemma, multi-component attachment, the twisted Thom identification over every commutative ring, the critical-band spectral sequence, the inequalities and the Euler-characteristic formula.
- **Layer 6** has exponential convergence of gradient trajectories.

## The frontier

- **Torsion in the Morse and Morse–Bott inequalities**: the integral statements here concern ranks, Serre classes or freeness. A search of the index found no inequality that records torsion. Such a form would go beyond the roadmap as written.
- **Integral Morse–Bott inequalities with unorientable negative bundles**: the ℤ-coefficient band inequalities are established here only under Thom-class or orientation hypotheses. The index does not show whether the twisted strong form holds over ℤ, so that remains unclear.
- **The Bott complex from trajectories**: building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
