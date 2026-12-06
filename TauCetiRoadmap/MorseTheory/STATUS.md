<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are now done. The last gap was in Morse–Bott theory, Layer 5: the integral twisted Thom identification for non-orientable negative bundles. It is now proved over every commutative ring, so Bott's description of a critical level holds over ℤ with no orientation hypothesis. The strong Morse–Bott inequalities themselves are still stated over fields.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, over any field, the alternating partial sums of Betti numbers are bounded by those of the critical counts. The polynomial form Σcᵢtⁱ = Σbᵢtⁱ + (1+t)Q(t) holds as well ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold with a smooth function that has exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C, where λ is the index of C. No orientation of the negative bundles ν⁻ is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The Morse–Bott inequalities**: on a compact manifold, over a field in which 2 is invertible, the Betti numbers satisfy the strong inequalities against cₖ = Σ dim H_{k−λ}(C; o(ν⁻)). In characteristic two the [untwisted form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Inequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum) holds ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber)).

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. The global CW model, the inequalities and the critical-band spectral sequences all rest on it.
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on it. Every homological statement about Morse–Bott levels starts from it.
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence). It uses the roadmap's E¹ convention, with naturality, a comparison theorem and finite convergence. For a Morse–Bott function, [its first page is twisted homology over any ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/SpectralSequence.html#TauCeti.IsMorseBottFamily.nonempty_filteredSpaceHomologicalSpectralSequence_page_one_X_iso_sigma_twistedHomology), and the graded pieces of Hₙ(M; K) are subquotients of it.

### Roadmap coverage

All six layers are done.

- **Layers 1–3**: normal forms and persistence; handles, in pushout form, and the CW model; strong approximation, with Morse functions [open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Persistence.html#TauCeti.isOpen_setOf_isMorse_manifoldStrongWhitney) as well as dense in the strong Whitney topology.
- **Layer 4**: the inequalities, the Lusternik–Schnirelmann bound and both sphere theorems.
- **Layer 6**: exponential convergence of gradient trajectories.
- **Layer 5**: it now has the intrinsic definition and its equivalence with the family form, the normal splitting and normal-bundle Morse lemma, and attachment for several components on a level. It also has the twisted Thom identification over every commutative ring, the critical-band spectral sequence with twisted first page, the inequalities over fields, and the README's checks, including the integral ℤ/2 phenomena for ℝP² and ℝPᴺ.

## The frontier

- **Integral Morse–Bott inequalities**: the strong Morse–Bott inequalities are proved over fields. Over ℤ there are the [weak inequalities modulo a Serre class](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.prop_singularHomology_of_forall_prop_twistedHomology) and the subquotient description of graded homology. A torsion-aware strong form would go beyond the roadmap as written.
- **The Bott complex**: an algebraic Bott complex on the critical components exists, with the first page of its critical-value spectral sequence (TauCeti#53560). Building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
