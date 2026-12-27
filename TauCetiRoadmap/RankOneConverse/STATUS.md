<!--tauceti-status:v1 {"roadmap":"RankOneConverse","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"apply the abstract restriction theorem to the residual representation over G_K (needs nontrivial residual unipotent inertia); the Heegner normalization","state":"partial"},{"id":"Layer 1","remaining":"arithmetic rank one (§1.2), the semilocal image (§1.3), and the §1.4 kernel comparison on actual Galois cohomology","state":"partial"},{"id":"Layer 2","remaining":"the anticyclotomic Selmer module (§2.1), reverse divisibility (§2.2), finite-error control (§2.3); only the commutative algebra of §2.4 exists","state":"partial"},{"id":"Layer 3","remaining":"Theorem B","state":"untouched"},{"id":"Layer 4","remaining":"the Bump–Friedberg–Hoffstein nonvanishing theorem of §4.1, the auxiliary Heegner field (§4.2), and Theorems A and A′","state":"partial"},{"id":"Layer 5","remaining":"the Selmer-line criterion (§5.1), the residually ramified prime (§5.2), and Theorem C","state":"untouched"},{"id":"Layer 6","remaining":"Theorem E","state":"untouched"}],"readme_sha":"84a0bcc16afe2425b579e2308d718c199952f340a8e3e25e73c7235b7f48e02a","roadmap":"RankOneConverse","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RankOneConverse

This file documents the status of the RankOneConverse roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only foundations exist, all of them abstract or algebraic. Layers 0 and 1 have their linear algebra and group theory, Layer 2 has the commutative algebra of the augmentation obstruction, and Layer 4 has the primitive-quadratic-twist predicate. No arithmetic instance has landed: no Galois representation, Selmer group or Heegner input. Nothing from Layers 3, 5 and 6 has landed either, so none of Theorems A, A′, B, C or E exists.

### Named results

- **Skinner's Lemma 2.3.2, abstract form**: take two localization maps exchanged by a conjugation that swaps their finite subspaces. If the finite image is one-dimensional, [the two one-sided kernels coincide](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one) [and equal the strict kernel](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_prod_eq_ker_left_of_finrank_map_comap_prod_eq_one). If the finite Selmer subspace is also a line, [both maps are injective](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.injective_and_injective_of_finrank_comap_prod_eq_one).
- **Irreducibility on a normal subgroup through a unipotent element**: [a two-dimensional irreducible representation stays irreducible on a normal subgroup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/UnipotentRestriction.html#Representation.IsIrreducible.comp_subtype_of_isNilpotent_sub_one) when the subgroup contains an invertible power of an element acting by a nontrivial unipotent. This is the group theory of Skinner's Lemma 2.8.1.
- **Positive-rank coinvariants from an augmentation divisor**: over O⟦X⟧ with O a noetherian domain, a finitely generated module has [coinvariants of positive O-rank](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Coinvariants.html#TauCeti.Iwasawa.rank_quotSMulTop_X_pos_iff) exactly when it has positive rank or its characteristic ideal lies in (X). [The containment may be taken after inverting p](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Coinvariants.html#TauCeti.Iwasawa.rank_quotSMulTop_X_pos_of_map_charIdeal_le). This is the algebraic step of §2.4.
- **Flat base change of the characteristic ideal**: for a flat map A → B of noetherian unique factorization domains, [the characteristic ideal of B ⊗ M is that of M extended to B](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/BaseChange.html#TauCeti.Iwasawa.charIdeal_baseChange). This is the general form of the comparison between O and unramified coefficients that §2.2 and §2.4 use.
- **Uniqueness of the primitive quadratic twist**: by strong multiplicity one across levels, [a newform has at most one primitive quadratic twist by a given discriminant](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist.exists_level_eq_and_χ_eq_and_coe_eq).

### Notable definitions and infrastructure

- **The rank-one localization condition**: [`IsRankOneLocalization`](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) abstracts hypothesis B(e) of Theorem B as a one-dimensional source with an injective map.
- **The primitive quadratic twist**: [`IsPrimitiveQuadraticTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.IsPrimitiveQuadraticTwist) names the twist of a newform by χ_D through its coefficients at good primes, and it [is always realized](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/PrimitiveQuadraticTwist.html#HeckeRing.GL2.Newform.exists_isPrimitiveQuadraticTwist). This makes the Bump–Friedberg–Hoffstein theorem of §4.1 statable on actual newforms.
- **The zero-or-two dimension lemma**: [a plane containing nonzero vectors on both coordinate axes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/Prod.html#Submodule.finrank_inf_prod_eq_zero_or_eq_two) meets a product of matching finite subspaces in dimension 0 or 2.

### Roadmap coverage

Layers 0, 1, 2 and 4 are partial, each with only abstract input.

- **Layer 0** has the group theory of §0.1, but not its application to the residual representation over G_K, and not the Heegner normalization.
- **Layer 1** has §1.1 and the abstract kernel comparison of §1.4. It lacks arithmetic rank one (§1.2), the semilocal image (§1.3) and the kernels on actual cohomology.
- **Layer 2** has only the commutative algebra of §2.4 and the characteristic-ideal base change. The Selmer module X_∞ of §2.1, the reverse divisibility of §2.2 and the control theorem of §2.3 are missing.
- **Layer 4** has the twist predicate of §4.1 with its uniqueness and existence. The nonvanishing theorem itself is missing, and so are §§4.2–4.4.
- **Layers 3, 5 and 6** are untouched. A search of the tree finds no Bloch–Kato Selmer group, no Heegner point of a newform, no Cassels–Tate pairing, and none of the named theorems.

## The frontier

- **The augmentation obstruction (§2.4)**: the algebra is ready. What remains is the anticyclotomic dual Selmer module X_∞ with its finite generation (§2.1), finite-error control (§2.3), and the reverse divisibility (§2.2). The divisibility is blocked on Wan's divisibility from AutomorphicCongruences.
- **The Bump–Friedberg–Hoffstein twist theorem (§4.1)**: the twist predicate exists. What remains is infinitely many admissible discriminants with twist analytic rank 0, and others with rank 1. It needs the metaplectic double-series inputs of MetaplecticAutomorphicForms §§8.85–8.87.
- **Irreducibility after restriction (§0.1)**: apply the abstract restriction theorem with n = 2 and an inertia element at the nonsplit prime q. The input is the residual carrier with nontrivial unipotent inertia, from AutomorphicGaloisRepresentations.
- **The semilocal image and actual kernels (§§1.3–1.4)**: show that global cohomology has a two-dimensional image in the local H¹ at the primes above p, then feed it into the proved abstract lemma. This needs Poitou–Tate and the Euler characteristic from ArithmeticGaloisDuality.
- **Arithmetic rank one (§1.2)**: deduce the rank-one localization condition from rank d and finite Sha[p^∞]. It depends on the rational Kummer comparison and on the eigenlogarithm theorem from GrossZagierAndArithmeticHeights.
