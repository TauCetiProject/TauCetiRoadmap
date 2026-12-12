<!--tauceti-status:v1 {"roadmap":"ModularCharactersAndBlocksPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"bijectivity of the cyclic correspondence (§3.2), the one-element statement (§3.3) and Glauberman's restriction formulas (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"the composition-series correspondence, the p-group case, independence of the series and the Glauberman family; only C_{C_Γ(T)}(S/T) = C_Γ(S) is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2fad79232f241d4daa9ffd631787ef83bed0b90ee31227ec6a32e6594dfb5cbf","roadmap":"ModularCharactersAndBlocksPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ModularCharactersAndBlocksPartII

This file documents the status of the ModularCharactersAndBlocksPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first two layers of the coprime-action strand are done: the action on characters with the fixed-class and permutation lemmas, and the canonical extension with Gallagher's correspondence. The cyclic case is partly built: its coset lemma and Glauberman's sign and correspondent are proved, but bijectivity and the restriction formulas are missing. The solvable case has only groundwork. The degree relations and the whole block strand have not begun.

### Named results

- **Glauberman's canonical extension** — when `S` acts on `Γ` with coprime orders, each `S`-invariant irreducible character of `Γ` has exactly one irreducible extension to `Γ ⋊ S` afforded by a representation of determinant `1` on `S`. That extension has the same field of values as the original character and takes integer values on `S` ([existsUnique_canonicalExtension](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CanonicalExtension/Basic.html#TauCeti.existsUnique_canonicalExtension), [canonicalExtension_values](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/CanonicalExtension/Values.html#TauCeti.canonicalExtension_values)).
- **Glauberman's sign and cyclic correspondent** — for a cyclic coprime `A = ⟨a⟩` and an invariant `χ`, there are a unique sign `ε` and a unique irreducible character `χ*` of `C = C_Γ(A)` with `χ̂(a t) = ε χ*(t)` on `C` (Glauberman's Theorem 3) ([existsUnique_sign_mul_irreducibleCharacter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/Cyclic/Sign.html#TauCeti.IsCanonicalExtension.existsUnique_sign_mul_irreducibleCharacter)).
- **Glauberman's lemma and the fixed-class lemma** — under a coprime action with `S` or `Γ` solvable, the `S`-fixed points of a compatible transitive action form one `C`-orbit. Hence the classes of `C` correspond bijectively to the `S`-invariant classes of `Γ` ([exists_forall_apply_eq_and_inl_smul_eq_of_coprime](https://taucetiproject.org/docs/TauCeti/GroupTheory/CoprimeAction/FixedPoints.html#TauCeti.exists_forall_apply_eq_and_inl_smul_eq_of_coprime), [bijOn_conjClasses_map_subtype_fixedPoints_subgroup_of_coprime](https://taucetiproject.org/docs/TauCeti/GroupTheory/CoprimeAction/FixedPoints.html#TauCeti.bijOn_conjClasses_map_subtype_fixedPoints_subgroup_of_coprime)).
- **Gallagher's correspondence** — if an irreducible character of `G` restricts to `θ` on `N ⊴ G`, multiplying it by the irreducible characters of `G/N` is a bijection onto the irreducible characters of `G` over `θ` ([gallagher_bijOn](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Gallagher.html#TauCeti.gallagher_bijOn)).
- **Brauer's permutation lemma** — an automorphism of a finite group fixes as many irreducible characters as conjugacy classes ([natCard_fixedBy_irreducibleCharacters_eq_natCard_fixedBy_conjClasses](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Automorphism.html#TauCeti.natCard_fixedBy_irreducibleCharacters_eq_natCard_fixedBy_conjClasses)).

### Notable definitions and infrastructure

- **Cosets of a cyclic acting group.** Every element of the coset `a Γ` is conjugate to one in `a C`. Conjugacy and centralisers there are read off from `C`, and sums of `Γ`-invariant functions over the coset reduce to sums over `a C`. It is the counting tool of the cyclic layer ([exists_conj_inr_mul_inl_fixed_of_coprime](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/CyclicCoset.html#SemidirectProduct.exists_conj_inr_mul_inl_fixed_of_coprime)).
- **Gallagher's normalised extension**, proved over any field. It is the engine behind the canonical extension ([existsUnique_semidirectProduct_extension_det_eq_one](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Glauberman/NormalizedExtension.html#Representation.existsUnique_semidirectProduct_extension_det_eq_one)).
- **`SL(2,3) = Q₈ ⋊ C₃` as a worked example.** A certified character table is available, together with formal versions of the README's checks: the canonical extension of the two-dimensional character of `Q₈` is the natural representation. It is ready for checking the cyclic sign `ε = −1` ([isCanonicalExtension_iff_eq](https://taucetiproject.org/docs/TauCeti/Examples/RepresentationTheory/CharacterTable/Glauberman/CanonicalExtension/Quaternion.html#TauCeti.Examples.RepresentationTheory.CanonicalExtensionQuaternion.isCanonicalExtension_iff_eq)).

### Roadmap coverage

**Layers 1 and 2 are done.** Layer 1 covers invariant characters and inertia (§1.1), the fixed-class lemma with its coset statement (§1.2), and Brauer's permutation lemma with its corollaries (§1.3). Layer 2 covers the normalised and canonical extensions, the values of the canonical extension, Gallagher's correspondence, and the degree bounds over a normal subgroup.

**Layer 3 is partial.** §3.1 is proved. For §3.2, the existence and uniqueness of `ε` and `χ*` are proved, but bijectivity of `χ ↦ χ*` is not established here. §3.3 (one element of a noncyclic `A`) and §3.4 (Glauberman's restriction formulas) are absent.

**Layer 4 is partial in only the thinnest sense.** The identification `C_{C_Γ(T)}(S/T) = C_Γ(S)` from §4.1 is proved ([subgroup_quotient_map_subtype](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/FixedPoints.html#FixedPoints.subgroup_quotient_map_subtype)), alongside a diamond lemma for composition steps and product actions as iterated semidirect products. The correspondence itself is absent.

**Layers 5–9 are untouched.** These are the degree relations and the whole block strand.

## The frontier

- **Bijectivity of the cyclic correspondence (§3.2)** — show that `χ ↦ χ*` maps `Irr_A(Γ)` onto `Irr(C)`. Injectivity comes from Gallagher's correspondence, and surjectivity from the counts of §§1.2–1.3. These inputs are all in place.
- **One element and the restriction formulas (§§3.3–3.4)** — §3.3 should follow from §3.2 by restricting the canonical extension to `Γ ⋊ ⟨a⟩`. Corollary 5 then needs the norm-`2` argument for `χ̂ − χ̂ ξ` and the coset statement of §1.2.
- **The composition-series correspondence (§§4.1–4.2)** — build `Λ_C` along a composition series of `S` and prove the `p`-group characterisation by a constituent of multiplicity prime to `p`. The quotient-action and diamond groundwork is in place, but this needs the full cyclic layer first.
- **The Glauberman correspondence (§§4.3–4.5)** — independence of the series, the count of invariant characters, and existence and uniqueness of the compatible family.
- **Block characters and Brauer's theorem on heights (§§6.1–6.2)** — the first block-theory target, with nothing yet: central characters over the `p`-modular system, Osima's formula and defect classes.
