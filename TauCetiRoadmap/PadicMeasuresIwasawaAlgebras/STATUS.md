<!--tauceti-status:v1 {"roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"rational averaging over a cyclotomic coefficient field (2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 3a","remaining":"the universal character and generic fibre, supplied by PadicFunctionalAnalysis","state":"partial"},{"id":"Layer 4","remaining":"minimal resolution (4.2); base change, restriction of scalars and isotypic components of characteristic ideals (4.6)","state":"partial"},{"id":"Layer 5","remaining":"determinant lines of perfect complexes, rational trivialization and specialization (5.1)","state":"partial"},{"id":"Layer 6","remaining":"the involution # on character group rings (6.1) and Fitting ideals versus lengths over a DVR (6.5a)","state":"partial"}],"readme_sha":"237334725afa12e6c5d43addb03ebf652033b64188ac6b4dc8da465484c62706","roadmap":"PadicMeasuresIwasawaAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PadicMeasuresIwasawaAlgebras

This file documents the status of the PadicMeasuresIwasawaAlgebras roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 3 are done, and Layer 4 now reaches its summit, Iwasawa's growth formula. It still lacks the minimal resolution and the change-of-coefficients results for characteristic ideals. Layers 2, 3a and 6 each have a few named pieces left. Layer 5 has topological Nakayama but no determinant lines.

### Named results

- **Iwasawa's growth formula** — for a finitely generated torsion O⟦T⟧-module, with O a complete discrete valuation ring with residue field of order q and (p) = 𝔪^e, [#(M/(ω_k/ω_{n₀−1})M) = q^{μp^k + eλk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_of_isTorsion) for all large k, past a cyclotomic cutoff n₀. Over ℤ_p it reads [p^{μp^k + λk + ν}](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Cyclotomic/Cutoff.html#TauCeti.Iwasawa.exists_eventually_natCard_quotSMulTop_growthTransition_eq_padicInt_of_isTorsion).
- **The structure theorem for Iwasawa modules** — every finitely generated O⟦T⟧-module is [pseudo-isomorphic to an elementary module](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Elementary.html#TauCeti.Iwasawa.exists_isPseudoIsomorphism_elementary) Λʳ ⊕ ⨁ Λ/(ϖ^{m_i}) ⊕ ⨁ Λ/(F_j^{n_j}), with each F_j irreducible and distinguished.
- **The characteristic ideal from μ and F_M** — for a torsion module, the [characteristic ideal is (ϖ^μ F_M)](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly). The module is [finite exactly when μ = λ = 0](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.finite_iff_muInvariant_eq_zero_and_lambdaInvariant_eq_zero).
- **Measures are the completed group algebra** — for a profinite group Γ and O finite free over ℤ_p, [D(Γ, O) ≅ O[[Γ]]](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/BaseChange/CompletedGroupAlgebra.html#AbstractMeasure.completedGroupAlgebraEquivOfFreeOfFinite) as O-algebras, by [a homeomorphism from the weak topology](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/BaseChange/CompletedGroupAlgebra.html#AbstractMeasure.isHomeomorph_toCompletedGroupAlgebra_weak_of_free_of_finite).
- **Unit measures are the kernel of ψ** — through the Amice transform, integral measures on ℤ_pˣ are [exactly the integral power series killed by ψ](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Units/Basic.html#AbstractMeasure.unitsMeasureAmiceEquiv), homeomorphically.

### Notable definitions and infrastructure

- **[The λ-invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.lambdaInvariant) and [characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/LambdaInvariant.html#TauCeti.Iwasawa.charPoly)**, beside the [μ-invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/MuInvariant.html#TauCeti.Iwasawa.muInvariant). They are defined intrinsically, and are also [the dimension](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/GenericFiber.html#TauCeti.Iwasawa.lambdaInvariant_eq_finrank) and [characteristic polynomial of T](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/GenericFiber.html#TauCeti.Iwasawa.map_charPoly_eq_charpoly) on M ⊗ Frac O. They are additive and are preserved by twists along automorphisms fixing (ϖ), so they do not depend on the choice of generator.
- **[Extension of coefficients](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/ExtendCoefficients/Basic.html#AbstractMeasure.extendCoefficients)** along bounded ring maps. It identifies integral measures with [the unit ball](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/CoefficientRestriction.html#AbstractMeasure.existsUnique_apply_comp_eq_iff_norm_le_one) and makes pseudo-measures into [functions on weight space](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/WeightSpace/Pseudomeasure.html#TauCeti.WeightSpace.pseudoMeasureFun) with at most a simple pole at the trivial character.
- **[Transposed presentations](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Presentation/Transpose.html#TauCeti.PresentationTranspose)**, alongside quadratic presentations and [compound matrices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Compound.html#Matrix.compound). Their Fitting ideals [are computed](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Presentation/Transpose.html#TauCeti.PresentationTranspose.fittingIdeal_eq_of_projective) even when there are more generators than relations, which is the Fitting-ideal toolkit Dasgupta–Kakde's arguments read off.

### Roadmap coverage

Layers 0, 1 and 3 are done. Layer 1 was completed by finite free base change (§1.7).

Layer 2 is done apart from rational averaging over a cyclotomic coefficient field (§2.4). §2.8 is covered in the general form of coefficient extension, which also commutes with restriction to the units.

Layer 3a has bounded and pseudo-measure functions on the weight space, with O-coefficients. It lacks the universal character and generic fibre, which PadicFunctionalAnalysis is to supply.

Layer 4 has §4.1, §4.3, §4.4, §4.5 and §4.7 done. §4.2 lacks only the minimal resolution. §4.6 lacks base change and restriction of scalars of characteristic ideals, and the isotypic and Galois-orbit components over Λ(H × ℤ_p).

Layer 5 has §5.2 but not §5.1.

Layer 6 has §6.2–§6.7 done apart from §6.5a, Fitting ideals and lengths over discrete valuation rings. §6.1 has the components R_χ but not the involution #.

## The frontier

- **Minimal resolution (§4.2).** Projective dimension at most one is now [equivalent to having no nonzero finite submodule](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/FiniteSubmodules.html#TauCeti.Iwasawa.hasProjectiveDimensionLE_one_iff_forall_finite_eq_bot), via Auslander–Buchsbaum. Still missing are the freeness criterion (M[T] = 0 and M/TM free) and the counts d₀, d₁, d₂, both over ℤ_p and over a general O.
- **Characteristic ideals under change of coefficients (§4.6).** Two statements are missing: that char commutes with base change to a finite extension O′, and that restriction of scalars to ℤ_p⟦T⟧ gives the norm. After those come the isotypic decomposition over Λ(H × ℤ_p) and the nonsplit Galois-orbit components.
- **The involution # and lengths over a DVR (§6.1, §6.5a).** These are the last two gaps in Layer 6. Lemma 6.1 is proved for an abstract ring isomorphism σ and awaits # to be read on character group rings.
- **Determinant lines of perfect complexes (§5.1).** This has not started and is the main gap in Layer 5.
- **Cyclotomic-field averaging (§2.4) and the universal character (Layer 3a).** The first descends the ℂ_p averaging identity to a cyclotomic coefficient field. The second waits on PadicFunctionalAnalysis.
