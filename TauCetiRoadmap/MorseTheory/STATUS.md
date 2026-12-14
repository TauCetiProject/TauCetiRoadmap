<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"beyond the roadmap: torsion-aware integral Morse–Bott inequalities, and integral inequalities with non-orientable negative bundles","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done, and the work now goes beyond what the roadmap requires. The Morse inequalities hold for ranks over rings such as ℤ, both for Morse functions and, under Thom-class hypotheses, for Morse–Bott bands. Lacunary degeneration of the Morse–Bott spectral sequence holds over any ring. What is still missing is any statement that records torsion.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, the alternating partial sums of the ranks of H(M; V) are bounded by those of the critical counts weighted by rank V. Here V is a finitely generated module over a field or a ring such as ℤ. The polynomial identity Σcᵢtⁱ = Σbᵢtⁱ + (1+t)Q(t) holds in the same generality ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold with a smooth function that has exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C. No orientation of the negative bundles is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The Morse–Bott inequalities**: the homology of a compact manifold, and the relative homology of any compact band even in a noncompact manifold, satisfy the strong inequalities against the twisted counts cₖ = Σ rank H_{k−λ}(C; o(ν⁻) ⊗ K) ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber)). When the negative bundles have Thom classes, the band form holds over any commutative noetherian ring with the rank–nullity property, ℤ included ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_of_isThomClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_of_isThomClass)).

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. The global CW model, the inequalities and the critical-band spectral sequences all rest on it.
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on that level. Every homological statement about Morse–Bott levels starts from it.
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence), in the roadmap's E¹ convention. For a Morse–Bott function its first page is twisted homology over any ring, and in the lacunary case [its later differentials vanish over any ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/SpectralSequence.html#TauCeti.IsMorseBottFamily.filteredSpaceSpectralSequence_page_d_eq_zero_of_forall_isZero_twistedHomology_or_isZero).

### Roadmap coverage

All six layers are done.

- **Layers 1–3**: normal forms and persistence; handles in pushout form, the CW model, and sublevels at regular values as closed cofibrations; strong approximation, with Morse functions both open and dense in the strong Whitney topology. Milnor's reattachment maps compose up to homotopy, and so does the version over a compact parameter space.
- **Layer 4**: the inequalities, the Lusternik–Schnirelmann bound and both sphere theorems. Perfect Morse functions have the fewest critical points of each index. On ℝℙᴺ (N ≥ 2) none is perfect when 2 ≠ 0 in the coefficients, while the moment function is perfect in characteristic two. The complex projective test matches the standard cells: [crossing the critical value m attaches a piece of the standard 2m-cell](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Projectivization/CellChart.html#TauCeti.exists_sublevel_union_projectiveMomentCell_deformation_projectiveMomentFunction), and the sublevels retract onto the skeleta.
- **Layer 5**: the intrinsic definition, the normal-bundle Morse lemma, multi-component attachment, the twisted Thom identification over every commutative ring, the critical-band spectral sequence, and the inequalities for closed manifolds and compact bands.
- **Layer 6**: exponential convergence of gradient trajectories, with the sphere-height and endpoint checks.

## The frontier

- **Torsion in the Morse and Morse–Bott inequalities**: every integral statement found here concerns ranks, Serre classes or freeness. No form of the inequalities that records torsion was found in the index. Such a form would go beyond the roadmap as written.
- **Integral Morse–Bott inequalities with unorientable negative bundles**: the evidence here shows the ℤ-coefficient band inequalities only under Thom-class or orientation hypotheses. A strong form over ℤ with genuinely twisted coefficients is not established here.
- **The Bott complex from trajectories**: an algebraic Bott complex on the critical components exists. Building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
