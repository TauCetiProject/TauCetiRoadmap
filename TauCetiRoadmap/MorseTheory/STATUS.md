<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"beyond the roadmap: torsion-aware integral Morse–Bott inequalities and integral lacunary degeneration of the spectral sequence","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done, and the work now goes beyond what the roadmap requires. For compact bands, the strong Morse–Bott inequalities now hold for ranks over ℤ and similar rings when the negative normal bundles carry Thom classes, and an integral lacunary principle gives free homology over principal ideal rings. Nothing here yet records torsion.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, over any field, the alternating partial sums of the Betti numbers are bounded by those of the critical counts. The polynomial form Σcᵢtⁱ = Σbᵢtⁱ + (1+t)Q(t) also holds ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold with a smooth function that has exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C. No orientation of the negative bundles is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The Morse–Bott inequalities**: the homology of a compact manifold, and the relative homology of any compact band even in a noncompact manifold, satisfy the strong inequalities against the twisted counts cₖ = Σ rank H_{k−λ}(C; o(ν⁻) ⊗ K) ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber)). When the negative bundles have Thom classes, the band form holds over any commutative noetherian ring with the rank–nullity property, ℤ included ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_of_isThomClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_of_isThomClass)).

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. The global CW model, the inequalities and the critical-band spectral sequences all rest on it.
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on that level. Every homological statement about Morse–Bott levels starts from it.
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence), in the roadmap's E¹ convention. For a Morse–Bott function its first page is twisted homology over any ring, and in the lacunary case its later differentials vanish. Separately, the inequalities rest on [rank bookkeeping along filtrations](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Finrank.html#Monotone.sum_range_neg_one_pow_mul_finrank_singularHomology_ofInclusion_le), which now works over rings with the rank–nullity property as well as over fields.

### Roadmap coverage

All six layers are done.

- **Layers 1–3**: normal forms and persistence; handles in pushout form, and the CW model; strong approximation, with Morse functions both open and dense in the strong Whitney topology. Milnor's reattachment maps compose up to homotopy, and so does the version over a compact parameter space.
- **Layer 4**: the inequalities, the Lusternik–Schnirelmann bound and both sphere theorems. The complex projective test is in: sublevels of the moment function are homotopy equivalent to ℂℙᵐ, which gives [the Betti numbers of ℂℙⁿ](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Perfect.html#TauCeti.bettiNumber_projectivization_complex).
- **Layer 5**: the intrinsic definition, the normal-bundle Morse lemma, multi-component attachment, the twisted Thom identification over every commutative ring, the critical-band spectral sequence, and the inequalities for closed manifolds and compact bands.
- **Layer 6**: exponential convergence of gradient trajectories, with the sphere-height and endpoint checks.

## The frontier

- **Torsion in the Morse–Bott inequalities**: the integral statements so far are about ranks, Serre classes and freeness. A strong form that records torsion would go beyond the roadmap as written.
- **Integral inequalities with unorientable negative bundles**: the evidence here shows the ℤ-coefficient band inequalities only under Thom-class or orientation hypotheses. A version over ℤ with genuinely twisted coefficients is not established here.
- **Lacunary degeneration over ℤ**: over a principal ideal ring, the integral lacunary principle gives free homology. The vanishing of the spectral-sequence differentials is still proved only over fields and division rings.
- **The Bott complex from trajectories**: an algebraic Bott complex on the critical components exists. Building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
