<!--tauceti-status:v1 {"roadmap":"ModularCharactersAndBlocksPartII","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Lemma 5 (invariance of Λ_C), the p-group case, independence of the series, the solvable count, the Glauberman family and §4.6","state":"partial"},{"id":"Layer 5","remaining":"the degree bound for solvable S via the family (cyclic case proved) and Glauberman degree-divisibility (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the Min–Max theorem and §§7.2–7.6; only defect groups growing under block induction is in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"9bd4649d781b8fa41c82db8bef1e7f59ffb28136b81345739e6923bfa4ce8baf","roadmap":"ModularCharactersAndBlocksPartII","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: ModularCharactersAndBlocksPartII

This file documents the status of the ModularCharactersAndBlocksPartII roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first three layers are done: the action on characters, the canonical extension with Gallagher's correspondence, and the whole cyclic case, including both of Glauberman's restriction formulas. The solvable case is partial: its composition-series character exists, is irreducible and is injective, but it is not yet known to be invariant, independent of the series or surjective. The block strand has essentially not begun.

### Named results

- **Glauberman's restriction formulas** — for cyclic `S` acting coprimely, with every element outside a proper subgroup `B` having fixed points `C`, the canonical extension is `ε θ(a) χ*(t)` at `a t` off `B`, and `χ|_C − ε χ*` is `|S : B|` times a character ([exists_mul_cyclicCorrespondent_and_sub_smul_eq_index_nsmul_character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Restriction.html#TauCeti.IsCanonicalExtension.exists_mul_cyclicCorrespondent_and_sub_smul_eq_index_nsmul_character)).
- **Irreducibility and injectivity of Glauberman's construction** — for solvable `S` coprime to `Γ`, the character `Λ(θ)` built along any composition series is irreducible, and `θ ↦ Λ(θ)` is injective on `Irr(C_Γ(S))` ([glaubermanLift_mem_irreducibleCharacters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CompositionSeries.html#TauCeti.GroupCompositionSeries.glaubermanLift_mem_irreducibleCharacters), [glaubermanLift_injOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CompositionSeries.html#TauCeti.GroupCompositionSeries.glaubermanLift_injOn)).
- **Glauberman's cyclic correspondence** — for cyclic `S` coprime to `Γ`, `χ ↦ χ*` is a bijection from `Irr_S(Γ)` onto `Irr(C_Γ(S))` ([cyclicCorrespondent_bijOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Correspondence.html#TauCeti.cyclicCorrespondent_bijOn)).
- **Glauberman's canonical extension** — each `S`-invariant irreducible character of `Γ` has exactly one irreducible extension to `Γ ⋊ S` of determinant `1` on `S` ([existsUnique_canonicalExtension](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CanonicalExtension/Basic.html#TauCeti.existsUnique_canonicalExtension)).
- **Gallagher's correspondence** — multiplying an extension of `θ` by the irreducible characters of `G/N` gives exactly the irreducible characters of `G` over `θ` ([gallagher_bijOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Gallagher.html#TauCeti.gallagher_bijOn)).

### Notable definitions and infrastructure

- **The inverse cyclic correspondence** `Λ^{cyc}`. It is the single step of the composition-series construction. It is equivariant under an ambient group. For a normal subgroup it gives a bijection between the ambient-invariant characters and the quotient-invariant characters of the fixed subgroup, which is what the invariance of `Λ` needs ([cyclicCorrespondentInv](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Correspondence.html#TauCeti.cyclicCorrespondentInv), [cyclicCorrespondent_bijOn_invariantIrreducibleCharacters_quotient](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Equivariance.html#TauCeti.cyclicCorrespondent_bijOn_invariantIrreducibleCharacters_quotient)).
- **Norms of virtual characters.** A virtual character of degree `0` and norm `2` is a difference of two distinct irreducibles. This is the argument both restriction formulas run on ([exists_ne_and_eq_irreducibleCharacter_sub_irreducibleCharacter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/VirtualCharacter.html#TauCeti.exists_ne_and_eq_irreducibleCharacter_sub_irreducibleCharacter)).
- **The `p`-group restriction formula.** For a cyclic `p`-group, `χ|_C − ε χ*` is `p` times a character. This is the exact input §4.2 asks for ([exists_sub_smul_cyclicCorrespondent_eq_nsmul_character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Restriction.html#TauCeti.IsCanonicalExtension.exists_sub_smul_cyclicCorrespondent_eq_nsmul_character)).

### Roadmap coverage

**Layers 1–3 are done.** The last piece of Layer 3 was the divisibility half of §3.4 (b), and it is now proved.

**Layer 4 is partial.** §4.1 has `Λ_C`, with irreducibility of every stage and injectivity, plus Glauberman's Lemma 4. Lemma 5 is not in the index: the stages are not yet shown to be `S`-invariant, and the inverse construction on `Irr_S(Γ)` is not yet shown to invert `Λ_C`. §§4.2–4.6 are absent apart from the count for cyclic `S`. A search for `IsGlaubermanFamily` and `ncard_invariantIrreducibleCharacters` found nothing.

**Layer 5 is partial.** The degree bound §5.1 is proved for cyclic `S` ([index_mul_cyclicCorrespondent_one_eq_nat_mul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Degree.html#TauCeti.index_mul_cyclicCorrespondent_one_eq_nat_mul)), and §5.2 is absent.

**Layer 7 is partial, barely.** One half of §7.1 is in the index: defect groups of `b` lie in defect groups of `b^G` ([exists_isDefectGroup_le](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GroupAlgebra/Block/Induction.html#TauCeti.IsInducedBlock.exists_isDefectGroup_le)). It sits with the base's block induction. The Min–Max theorem and §§7.2–7.6 are not in the index.

**Layers 6, 8 and 9 are untouched.** The index has no block characters, Osima's formula, heights, Reynolds' theorem or height-zero predicates.

## The frontier

- **Invariance and inversion of `Λ_C` (§4.1, Glauberman's Lemma 5)** — show that each stage is `S`-invariant when the series terms are normal in `S`, and that the inverse construction inverts `Λ_C`. The quotient-invariant bijection for one cyclic step is in place.
- **The `p`-group case (§4.2)** — `(Λ_C(λ)|_C − ελ)/p` is zero or a character, by induction through the first term of the series. It is no longer blocked: §3.4 (b) and its `p`-group form are proved.
- **Independence, the count and the Glauberman family (§§4.3–4.5)** — agreement with the cyclic case, independence of the series, bijectivity onto `Irr_S(Γ)`, and existence and uniqueness of the family. The general degree bound of §5.1 should then follow from the cyclic one.
- **Block characters and Brauer's theorem on heights (§§6.1–6.2)** — `blockCharacters`, Osima's formula and defect classes over a splitting `p`-modular system. None of it has started.
- **The Min–Max theorem (§7.1)** — the containment between block defect groups and Sylow subgroups of centralisers, read off from central characters. It needs §6.1.
