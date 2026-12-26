<!--tauceti-status:v1 {"roadmap":"ModularCharactersAndBlocksPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"bijectivity and the count for arbitrary solvable S, Corollary 7 equivariance, the Glauberman family (§4.5) and §4.6","state":"partial"},{"id":"Layer 5","remaining":"the degree bound for solvable S (cyclic case proved) and Glauberman degree-divisibility (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the Min–Max inclusions and §§7.2–7.6; only defect groups growing under block induction is in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"9bd4649d781b8fa41c82db8bef1e7f59ffb28136b81345739e6923bfa4ce8baf","roadmap":"ModularCharactersAndBlocksPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: ModularCharactersAndBlocksPartII

This file documents the status of the ModularCharactersAndBlocksPartII roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The coprime-action strand is done through the cyclic case. Most of the solvable case is in: Glauberman's character is irreducible, independent of the composition series and transitive, and the `p`-group restriction formula holds. Bijectivity and the count are proved only along series with `S`-normal terms, and the Glauberman family is absent. The block strand, Layers 6–9, has essentially not begun.

### Named results

- **Independence of the composition series** — for solvable `S` acting coprimely on `Γ`, Glauberman's character `Λ(θ)` is the same along any two composition series of `S`, and for cyclic `S` it is the inverse cyclic correspondence; these are Glauberman's Theorem 4 (c) and (b) ([glaubermanLift_eq_glaubermanLift](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Independence.html#TauCeti.GroupCompositionSeries.glaubermanLift_eq_glaubermanLift), [glaubermanLift_eq_cyclicCorrespondentInv](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Independence.html#TauCeti.GroupCompositionSeries.glaubermanLift_eq_cyclicCorrespondentInv)).
- **Glauberman's Lemma 5** — along a series whose terms are all normal in `S`, `θ ↦ Λ(θ)` is a bijection from `Irr(C_Γ(S))` onto `Irr_S(Γ)`, so both sets have the same size ([glaubermanLift_bijOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Step.html#TauCeti.GroupCompositionSeries.glaubermanLift_bijOn), [natCard_invariantIrreducibleCharacters_eq_natCard_irreducibleCharacters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Step.html#TauCeti.GroupCompositionSeries.natCard_invariantIrreducibleCharacters_eq_natCard_irreducibleCharacters)).
- **The `p`-group restriction formula** — for a `p`-group `S`, `Λ(λ)|_C − ελ` is `p` times a character, and `λ` is the only constituent of `Λ(λ)|_C` of multiplicity prime to `p` ([glaubermanLift_exists_sub_smul_eq_nsmul_character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/PGroup.html#TauCeti.GroupCompositionSeries.glaubermanLift_exists_sub_smul_eq_nsmul_character), [glaubermanLift_existsUnique_restrict_pairing_not_dvd](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/PGroup.html#TauCeti.GroupCompositionSeries.glaubermanLift_existsUnique_restrict_pairing_not_dvd)).
- **Glauberman's cyclic correspondence** — for cyclic `S` coprime to `Γ`, `χ ↦ χ*` is a bijection from `Irr_S(Γ)` onto `Irr(C_Γ(S))` ([cyclicCorrespondent_bijOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Correspondence.html#TauCeti.cyclicCorrespondent_bijOn)).
- **Glauberman's canonical extension** — each `S`-invariant irreducible character of `Γ` has exactly one irreducible extension to `Γ ⋊ S` of determinant `1` on `S` ([existsUnique_canonicalExtension](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CanonicalExtension/Basic.html#TauCeti.existsUnique_canonicalExtension)).

### Notable definitions and infrastructure

- **Glauberman's character `Λ(θ)`.** It is built one inverse cyclic correspondence per composition factor ([glaubermanLift](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CompositionSeries.html#TauCeti.GroupCompositionSeries.glaubermanLift)). Its single steps are equivariant and compatible with subgroups, quotients and equivariant isomorphisms, and every result above is stated through it.
- **Transitivity through a normal subgroup.** `Λ_S = Λ_T ∘ Λ_{S/T}` for `T ⊴ S` ([glaubermanLift_eq_glaubermanLift_glaubermanLift](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Transitivity.html#TauCeti.GroupCompositionSeries.glaubermanLift_eq_glaubermanLift_glaubermanLift)). This is the compatibility law §4.5 asks of the Glauberman family, and the reduction §5.1 uses to pass to prime order.
- **Characters modulo `p`.** The Frobenius congruence `χ(g)^{p^n} ≡ χ(g^{p^n})` ([map_character_pow_char_pow](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/ModPrime.html#Representation.map_character_pow_char_pow)) is in. So is the fact that, for a group of order prime to `p`, irreducible characters are determined up to a factor by their reductions ([eq_of_map_eq_mul_of_mem_irreducibleCharacters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/ModPrime.html#TauCeti.eq_of_map_eq_mul_of_mem_irreducibleCharacters)). Together they drive the independence proof.

### Roadmap coverage

**Layers 1–3 are done**, including Gallagher's correspondence and both cyclic restriction formulas.

**Layer 4 is partial.** §§4.1–4.3 are done.
- §4.4 has bijectivity and the count only for series with `S`-normal terms. `p`-groups have such series, but not every solvable group does (`A₄` does not).
- Equivariance under an ambient group, Corollary 7, is not in the index.
- §§4.5–4.6 are absent: searches for `IsGlaubermanFamily` and `ncard_invariantIrreducibleCharacters` found nothing.

**Layer 5 is partial.** The degree bound of §5.1 is proved only for cyclic `S` ([index_mul_cyclicCorrespondent_one_eq_nat_mul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Degree.html#TauCeti.index_mul_cyclicCorrespondent_one_eq_nat_mul)), and §5.2 is absent.

**Layer 7 is partial, barely.** Only defect groups growing under block induction is in ([exists_isDefectGroup_le](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GroupAlgebra/Block/Induction.html#TauCeti.IsInducedBlock.exists_isDefectGroup_le)). The base already proves Martínez's theorem identifying defect groups with Sylow subgroups of defect-class centralisers, but the two Min–Max inclusions are not stated. §§7.2–7.6 are absent.

**Layers 6, 8 and 9 are untouched.** The base supplies block characters and defect classes, but the index has no Osima formula, Brauer height theorem, Reynolds theorem or height-zero predicate.

## The frontier

- **Bijectivity and the count for every solvable `S` (§4.4, Corollaries 8–9).** Remove the hypothesis that the series terms are normal in `S`, and state `ncard_invariantIrreducibleCharacters`. Independence and transitivity are in place.
- **Equivariance under an ambient group (§4.4, Corollary 7).** Show `Λ(β · λ) = β · Λ(λ)` when `S ⊴ B`. The per-step equivariance already exists.
- **The Glauberman family (§4.5).** This needs existence and uniqueness of `IsGlaubermanFamily`. The `p`-group property and the compatibility law already hold for `Λ`, so what remains is bijectivity in general and the uniqueness induction.
- **§4.6 and the general degree bound (§5.1).** These cover automorphisms, Galois conjugation, fields of values and `[θ|_C, θ*] ≠ 0`. The degree bound should follow from the cyclic case once the family exists.
- **Block characters and Brauer's theorem on heights (§§6.1–6.2), then the Min–Max theorem (§7.1).** The first step is Osima's formula and `p`-regularity of defect classes. The Min–Max inclusions need §6.1.
