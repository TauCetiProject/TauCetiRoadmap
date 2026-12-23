<!--tauceti-status:v1 {"roadmap":"OddOrderTheorem","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"Prop 1.5 (coprime Hall); rest of §1.6 (Lemma 1.21(a),(c)-(e), 6.5, 6.6(b)-(d)); §1.2-§1.5 and §1.7-§1.10","state":"partial"},{"id":"Layer 2","remaining":"restriction of Dade data (2.11); Peterfalvi §1 items (1.2)-(1.8); coherence and the cyclic TI isometry (§2.5-§2.8)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3e837c52033bfe246df11fea5bf0843094505a12561fd8de38a771ed333b6a30","roadmap":"OddOrderTheorem","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: OddOrderTheorem

This file documents the status of the OddOrderTheorem roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: the problem is reduced to minimal odd simple groups. In Layer 2 the Dade isometry is now complete, with existence, uniqueness, integrality and the expansion through induction. Peterfalvi §1 and everything from coherence onwards are still to come. Layer 1 has its cores, the upper `p`-series and the first lemmas on `p`-length. Layers 3–6 have not begun, so the odd order theorem itself remains open.

### Named results

- **The three forms of the odd order theorem are equivalent.** "No minimal odd simple group exists", "every finite group of odd order is solvable" and "every nonabelian simple group has even order" are proved equivalent, which fixes the final target ([`not_isMinimalOddSimple_tfae`](https://taucetiproject.org/docs/TauCeti/GroupTheory/OddOrder/MinimalOddSimple.html#TauCeti.not_isMinimalOddSimple_tfae)).
- **Reduction to minimal odd simple groups.** A nonsolvable group of odd order has a section that is a minimal odd simple group ([`exists_isMinimalOddSimple_quotient_of_not_isSolvable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/OddOrder/MinimalOddSimple.html#TauCeti.exists_isMinimalOddSimple_quotient_of_not_isSolvable)).
- **Existence and uniqueness of the Dade isometry.** For every Dade datum, the Dade map of Peterfalvi (2.5) preserves the normalized pairing, extends each `f ∈ CF(L, A)` on its support and sends virtual characters to virtual characters. It is the only map that does so (Peterfalvi (2.6)) ([`isDadeExtension_iff_eq_dadeMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Expansion.html#TauCeti.DadeDatum.isDadeExtension_iff_eq_dadeMap)).
- **The Dade map as a signed sum of inductions.** The Dade map is a signed sum of inductions from the subgroups `M(B) = H(B) ⋊ N_L(B)`, over nonempty `B ⊆ A` (Peterfalvi (2.8), (2.10)). This is how integrality is proved ([`dadeMap_eq_sum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Expansion.html#TauCeti.DadeDatum.dadeMap_eq_sum)).
- **Induction is the Dade isometry for trivial complements.** When every `H a` is trivial, induction from `L` restricted to `CF(L, A)` is the Dade isometry (Peterfalvi (2.3); Isaacs 7.7). The datum is the only hypothesis, which is the form the Brauer–Suzuki argument needs ([`isDadeExtension_indClassFunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Induction.html#TauCeti.DadeDatum.isDadeExtension_indClassFunction)).

### Notable definitions and infrastructure

- **The Dade map** ([`dadeMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Isometry.html#TauCeti.dadeMap)) is built on [Dade data](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Basic.html#TauCeti.DadeDatum). Every later isometry argument in Peterfalvi can therefore be written as a computation with one concrete map that is known to be the Dade isometry.
- **The subgroups `H(B)` and `M(B)`** ([`dadeKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Subsets.html#TauCeti.dadeKernel), [`dadeSubgroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Subsets.html#TauCeti.dadeSubgroup)) come with their semidirect decomposition and the projection `M(B) → N_L(B)`. They are where the local structure of a Dade datum meets ordinary induction.
- **`p`-length at most one** ([`HasPLengthAtMostOne`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PLength.html#TauCeti.HasPLengthAtMostOne)) comes with the upper `p`-series `O_{p',p}` and `O_{p',p,p'}`, the roadmap's equivalent forms, Lemma 1.21(b) and Lemma 6.6(a). The Layer 3 statements about `p`-length will be written in this language.

### Roadmap coverage

Layer 0 is done.

Layer 1 is partial. In §1.1, the `π`-cores and the upper `p`-series are done, but the coprime-action Hall theorem (Proposition 1.5) is not. §1.6 has the definition, its normal-Sylow forms, passage to quotients, Lemma 1.21(b) and Lemma 6.6(a). It lacks passage to subgroups, Lemma 1.21(c)–(e), Lemma 6.5 and Lemma 6.6(b)–(d). No search of the tree index found anything for §1.2–§1.5 or §1.7–§1.10, and no group-theoretic Fitting subgroup turned up.

Layer 2 is partial. §2.2 and §2.4 are done. §2.3 is done except for the restriction of a datum to an `L`-invariant subset (2.11). In §2.1, the library's [count of real-valued irreducible characters in odd order](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/RealClasses.html#TauCeti.card_realValued_of_odd_card) gives (1.1). Nothing was found for (1.2)–(1.8) or for §2.5–§2.8.

Layers 3, 4, 5 and 6 are untouched.

## The frontier

- **Restriction of Dade data (2.11).** This is the last item of §2.3: restricting a datum to an `L`-invariant `A₁ ⊆ A`, and showing that the two Dade maps agree on `CF(L, A₁)`.
- **Peterfalvi §1 preliminaries (§2.1).** (1.2)–(1.6) and the degree bound (1.8) remain. The norm-two decomposition (1.4) is the one coherence needs first. These need InductionRestriction's Frobenius reciprocity and Clifford theory.
- **Integral spans and coherence (§2.5).** This needs the definitions of `ℤ[S, A]` and coherent extensions, the degree-zero theorem for the Layer 4 families, and restriction to subfamilies. It waits on (1.4). The cyclic T.I. isometry and the coherence theorems (§2.6–§2.8) build on it.
- **The rest of `p`-length at most one (§1.6).** The remaining items are passage to subgroups, Lemma 1.21(c)–(e), Lemma 6.5 and Lemma 6.6(b)–(d). The conjugacy parts, 6.5(c) and 6.6(c)–(d), need Hall conjugacy from Proposition 1.5.
- **The coprime-action Hall theorem (Proposition 1.5).** The tree already has the [conjugacy of coprime complements](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Conjugacy.html#Subgroup.IsComplement'.exists_mem_conj_smul_eq_of_isSolvable), one of the two suppliers. No Hall-subgroup predicate from FiniteGroupInvariants §2.1 was found, so that supplier still blocks it.
