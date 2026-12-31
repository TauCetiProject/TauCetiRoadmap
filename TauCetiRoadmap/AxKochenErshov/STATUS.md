<!--tauceti-status:v1 {"roadmap":"AxKochenErshov","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Theory.henselianValuedField (one Hensel sentence per degree) and the refinements T_{0,0}, T_{0,p}, T_{0,p,e}","state":"partial"},{"id":"Layer 1","remaining":"divisible-hull value group of the algebraic closure, Theory.acvf, completions of ACVF, one-variable definable sets","state":"partial"},{"id":"Layer 2","remaining":"Lemma 4.2 and all of 2.3: maximal and algebraically maximal fields, Cor. 4.12–4.18, maximality of Hahn fields","state":"partial"},{"id":"Layer 3","remaining":"3.2–3.5: henselian iff algebraically maximal, Thm. 4.27, uniqueness of maximal immediate extensions, Hahn-field representation","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"good maps, the Equivalence Theorem, coarsening and all three AKE theorems; only the Witt-vector universal property of 5.5 exists","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"031b04ca8dc7a8f0bb6f52593058c7afc94da094d70888fa2b2037c699e4d4b6","roadmap":"AxKochenErshov","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: AxKochenErshov

This file documents the status of the AxKochenErshov roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groundwork for the Kaplansky-theoretic half is now substantial. Layer 0 is done except for the henselian theory, and Kaplansky's theorems on immediate extensions are proved. Layer 3 has its first piece, Hensel configurations. Maximal fields, cross-sections and angular components, and the AKE theorems themselves have not begun. Of Layer 5 only the Witt-vector universal property exists.

### Named results

- **Kaplansky's theorems** — every pseudo-Cauchy family has a pseudolimit in an immediate simple extension of `K`. For transcendental type this is `K(X)` ([`Valuation.IsPseudoCauchy.exists_valuation_ratFunc`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PseudoCauchy/ImmediateExtension.html#Valuation.IsPseudoCauchy.exists_valuation_ratFunc)). For algebraic type it is `K[X]/(f)`, with `f` a minimal polynomial ([`Valuation.IsPseudoMinpoly.exists_valuation_adjoinRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PseudoCauchy/ImmediateExtension.html#Valuation.IsPseudoMinpoly.exists_valuation_adjoinRoot)). In both cases the extension is unique up to isomorphism over `K` (van den Dries Thms. 4.9, 4.10).
- **Roots from Hensel configurations** — in a henselian field, a pair `f, a` in Hensel configuration has a unique root `b` with `|b − a| ≤ |f(a)/f'(a)|`, and equality holds ([`Valuation.IsHenselConfiguration.existsUnique_isRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/HenselConfiguration.html#Valuation.IsHenselConfiguration.existsUnique_isRoot); van den Dries Lem. 4.20).
- **Interpretation of the residue field and the value group** — ring sentences about `k` and ordered-group sentences about `Γ` translate into `L_val` ([`FirstOrder.Language.Sentence.realize_toResidue`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/ResidueField.html#FirstOrder.Language.Sentence.realize_toResidue), [`FirstOrder.Language.Sentence.realize_toValueGroup`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/ValueGroup.html#FirstOrder.Language.Sentence.realize_toValueGroup)). So `K ≡ K'` gives `k ≡ k'` and `Γ ≡ Γ'`, and elementary embeddings pass to [residue fields](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/ElementaryEmbedding.html#FirstOrder.Language.ElementaryEmbedding.residueField) and [value groups](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/ElementaryEmbedding.html#FirstOrder.Language.ElementaryEmbedding.valueGroup). This is the easy direction of AKE.
- **The fundamental inequality** — for a finite extension of valued fields, `[Γ_L : Γ_K]·[k_L : k_K] ≤ [L : K]` ([`Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/FundamentalInequality.html#Valuation.HasExtension.ramificationIdx_mul_finrank_residueField_le_finrank); van den Dries Prop. 3.19).
- **The universal property of Witt vectors** — for perfect `k` of characteristic `p` and `A` complete for an ideal `I ∋ p`, maps `𝕎 k → A` correspond to maps `k → A/I` ([`TauCeti.WittVector.adicLiftEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/AdicLift.html#TauCeti.WittVector.adicLiftEquiv); van den Dries Thm. 6.11).

### Notable definitions and infrastructure

- **The language `L_val` and its embeddings** ([`TauCeti.valLang`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Language.html#TauCeti.valLang), [`ValuationSubring.valEmbeddingEquiv`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/ValuedField/Embedding.html#ValuationSubring.valEmbeddingEquiv)). Structure embeddings are identified with field maps `f` satisfying `W.comap f = V`, which lets the partial isomorphisms of a Layer 5 back-and-forth be handled as valued-field maps.
- **Algebraic type and minimal polynomials** ([`Valuation.IsOfAlgebraicType`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PseudoCauchy/AlgebraicType.html#Valuation.IsOfAlgebraicType), [`Valuation.IsPseudoMinpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PseudoCauchy/AlgebraicType.html#Valuation.IsPseudoMinpoly)). These are the split that Layers 2.3 and 3.2 run on. A minimal polynomial is irreducible, and it is [linear exactly when the family has a pseudolimit in `K`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PseudoCauchy/AlgebraicType.html#Valuation.IsPseudoMinpoly.natDegree_eq_one_iff).
- **Valuations on ultrafilter germs** ([`Valuation.germ`](https://taucetiproject.org/docs/TauCeti/Order/Filter/Germ/Valuation.html#Valuation.germ)). This is the ultrapower of a valued field, in which every pseudo-Cauchy family acquires a pseudolimit. It is what removed the pseudolimit hypothesis from Prop. 4.7.

### Roadmap coverage

**Layer 0** is done except for `Theory.henselianValuedField` and its refinements `T_{0,0}`, `T_{0,p}`, `T_{0,p,e}`. A search found no Hensel sentences. Whether the translations are computable on formula codes is not established here.

**Layer 1** is partial. It has the fundamental inequality and the [algebraic closedness of the residue field](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/ResidueField.html#Valued.instIsAlgClosedResidueField). It still lacks the divisible-hull value group of `Kᵃ`, `Theory.acvf`, the completions and the one-variable definable sets.

**Layer 2** is partial:
- 2.1 is done except Lemma 4.2.
- 2.2 is done.
- 2.3, maximal and algebraically maximal fields, is absent.

**Layer 3** is partial. 3.1 is done; 3.2–3.5 are absent. The supplier's [henselization of a valued field](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/ValuedField.html#ValuationSubring.HenselizationField) is in the tree.

**Layer 5** has only the Witt-vector universal property of 5.5.

**Layers 4 and 6** are untouched. Searches found no cross-sections or angular components of valued fields, and no theorems about `ℚ_p` or power series.

## The frontier

- **Lemma 4.2** — every element of an immediate extension outside `K` is a pseudolimit of a family in `K` with no pseudolimit in `K`. A [first step](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Ramification/Immediate.html#Valuation.HasExtension.exists_map_sub_lt) exists: elements of an immediate extension can be approximated from the base.
- **Maximal fields (2.3)** — the notions of maximal and algebraically maximal fields still have to be defined. The work then needs Cor. 4.12 and Cor. 4.16, which characterise them by pseudolimits, then immediate maximal extensions via Krull's bound, and maximality of Hahn fields. Kaplansky's theorems are the main input, and they are now available.
- **Henselian is algebraically maximal (3.2)** — Prop. 4.21 and Cor. 4.22 in equicharacteristic `0`. They combine the Hensel configurations of 3.1 with algebraic type, and they need the algebraically-maximal notion of 2.3.
- **The henselian theory (0.1)** — one Hensel sentence per degree, the proof that its models are the henselian valued fields, and the characteristic refinements.
- **Algebraic closures and ACVF (Layer 1)** — Cor. 3.20 needs the divisible hull of `Γ_K`. The completions of ACVF need Robinson's quantifier elimination from RigidAnalyticGeometry §8.2, and a search of the tree found no such theorem.
