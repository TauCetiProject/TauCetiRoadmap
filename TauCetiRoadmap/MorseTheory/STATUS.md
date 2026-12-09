<!--tauceti-status:v1 {"roadmap":"MorseTheory","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"343c43ea7c1b2fd41e9465378d0790aa34b6a3f66f849fb9f8c3a741604decb0","roadmap":"MorseTheory","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: MorseTheory

This file documents the status of the MorseTheory roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. Work now extends results past what the roadmap requires. The twisted Morse–Bott inequalities and the lacunary principle now hold for compact bands in manifolds that need not be compact, and lacunary degeneration has been proved for the critical-band spectral sequence. The strong Morse–Bott inequalities are still stated over fields.

### Named results

- **Milnor's CW model**: a manifold with a proper, bounded-below Morse function is homotopy equivalent to a CW complex with one m-cell for each critical point of index m ([`IsMorse.exists_cwComplex_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CWModel/Proper.html#TauCeti.IsMorse.exists_cwComplex_homotopyEquiv)).
- **The strong Morse inequalities**: on a compact boundaryless manifold, over any field, the alternating partial sums of Betti numbers are bounded by those of the critical counts. The polynomial form Σcᵢtⁱ = Σbᵢtⁱ + (1+t)Q(t) holds as well ([`IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Inequalities.html#TauCeti.IsMorse.sum_range_neg_one_pow_mul_finrank_singularHomology_le)).
- **Reeb's sphere theorem for degenerate critical points**: a compact boundaryless manifold with a smooth function that has exactly two critical points, however degenerate, is homeomorphic to a sphere ([`nonempty_homeomorph_sphere_of_two_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/TwoCriticalPoints.html#TauCeti.nonempty_homeomorph_sphere_of_two_criticalPoints)).
- **Bott's description of a critical level, over any ring**: across a Morse–Bott critical band, the relative homology with coefficients in any commutative ring K is the sum of the twisted homologies H_{n−λ}(C; o(ν⁻) ⊗ K) of the critical submanifolds C, where λ is the index of C. No orientation of the negative bundles is assumed ([`IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/Thom/TwistedHomology.html#TauCeti.IsMorseBottFamily.nonempty_singularHomology_sublevelPair_iso_sigma_twistedHomology_of_isCriticalBand)).
- **The twisted Morse–Bott inequalities**: over a field in which 2 is invertible, the homology of a compact manifold satisfies the strong inequalities against cₖ = Σ dim H_{k−λ}(C; o(ν⁻) ⊗ K) ([`IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_bettiNumber_le_sum_twistedBettiNumber)). The same is true of [the relative homology of any compact band](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.sum_range_neg_one_pow_mul_finrank_singularHomology_sublevelPair_le_finsum_twistedBettiNumber), even in a noncompact manifold. Both also have polynomial and lacunary forms.

### Notable definitions and infrastructure

- [The Morse relative CW complex](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/RelCWComplex.html#TauCeti.morseRelCWComplex) of a critical level. The global CW model, the inequalities and the critical-band spectral sequences all rest on it.
- [Morse–Bott attachment](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/DiscBundle.html#TauCeti.IsMorseBottFamily.exists_sublevel_union_iUnion_negativeDiscBundle_deformation): crossing a critical level attaches the negative disc bundles of the critical submanifolds on it. Every homological statement about Morse–Bott levels starts from it.
- [The homological spectral sequence of a filtered space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/FilteredSpace/Homological.html#TauCeti.filteredSpaceHomologicalSpectralSequence). It uses the roadmap's E¹ convention. For a Morse–Bott function, [its first page is twisted homology over any ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/SpectralSequence.html#TauCeti.IsMorseBottFamily.nonempty_filteredSpaceHomologicalSpectralSequence_page_one_X_iso_sigma_twistedHomology). When the twisted counts are lacunary, [its later differentials vanish](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/SpectralSequence/Dimension.html#TauCeti.IsMorseBottFamily.filteredSpaceSpectralSequence_page_d_eq_zero_of_forall_twistedBettiNumber_eq_zero_or_eq_zero), and the dimensions of the graded homology can then be read off.

### Roadmap coverage

All six layers are done.

- **Layers 1–3**: normal forms and persistence; handles, in pushout form, and the CW model; strong approximation, with Morse functions open as well as dense in the strong Whitney topology. The deformation layer also compares [adapted pseudo-gradient deformations with the normalized-gradient one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Deformation/Normalized.html#TauCeti.IsAdaptedPseudoGradient.exists_sublevelRetraction_homotopicRel_neg_mgradient). The handle-to-cell comparison is a homotopy equivalence at every admissible width.
- **Layer 4**: the inequalities, the Lusternik–Schnirelmann bound and both sphere theorems.
- **Layer 5**: the intrinsic definition and its equivalence with the family form, and the normal-bundle Morse lemma. It also has multi-component attachment, the twisted Thom identification over every commutative ring and the critical-band spectral sequence. The inequalities over fields are done for closed manifolds and compact bands, and the README's integral ℤ/2 checks for ℝP² and ℝPᴺ pass.
- **Layer 6**: exponential convergence of gradient trajectories. Its checks include [the sphere's height function](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Sphere/GradientFlow.html#IsMIntegralCurveOn.tendsto_neg_mgradient_sphereHeight), whose forward trajectories converge to the south pole for any C¹ metric unless they start at the north pole.

## The frontier

- **Integral Morse–Bott inequalities**: the strong Morse–Bott inequalities are proved over fields. Over ℤ there are [weak inequalities modulo a Serre class](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Bott/TwistedInequalities.html#TauCeti.IsMorseBottFamily.prop_singularHomology_sublevelPair_of_forall_prop_twistedHomology), now also for compact bands, and the subquotient description of graded homology. A torsion-aware strong form would go beyond the roadmap as written.
- **Lacunary degeneration beyond fields**: the spectral-sequence degeneration is proved over fields and division rings. An integral version is not established here.
- **The Bott complex**: there is an algebraic Bott complex on the critical components, together with the first page of its critical-value spectral sequence (TauCeti#53560). Building it from trajectory spaces belongs to HeegaardFloer, not to this roadmap.
