<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relative tensor torsors (0.2), v-stackification of isocrystal families (0.8), locally profinite classifying stacks (0.9)","state":"partial"},{"id":"Layer 1","remaining":"straight Weyl comparison with B(G), general (nu, kappa) classification, J_b as inner form of a Levi, B(G,{mu}) for reductive G","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The B(G) arithmetic for GL_n is done. For a general affine group over a local field we now have B(G), the Newton morphism, basic classes, decent representatives, the defect, and an algebraic σ-centralizer J_b. That J_b becomes the Newton centralizer over Ĕ, and it is reductive in characteristic zero. Layers 0 and 1 are partial for reductive G, because straight classes are not yet compared with B(G) and there is no (ν, κ) classification. Layers 2–4 on Bun_G have not begun.

### Named results

- **The Newton classification for GL_n**: φ-conjugacy classes in GL_n over the Witt fraction field, or over Ĕ, [correspond to Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv). The proof rests on the Dieudonné–Manin theorem that [every isocrystal has Newton slopes](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Existence.html#LinearMap.exists_hasNewtonSlopes).
- **The acceptable set B(GL_n, {μ})**: the classes satisfying Kottwitz's two conditions form a finite set with exactly one basic class. The Newton vector maps this set [bijectively onto the admissible Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/TwistedConjClasses/LocalField.html#TauCeti.MaxUnramifiedCompletion.bijOn_newtonVectorEquiv_acceptableClasses).
- **The slope decomposition and the Newton morphism**: take any affine group G over E and any b ∈ G(Ĕ). The slope spaces of each representation are the weight spaces of a unique [Newton morphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Existence.html#TauCeti.MaxUnramifiedCompletion.newtonHom) ν_b.
- **The structure of J_b**: for decent b, J_b ⊗ Ĕ [is the centralizer of ν_b](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer.html#TauCeti.MaxUnramifiedCompletion.frobeniusCentralizerBaseChangeIso). J_b is [reductive when G is](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer/Reductive.html#TauCeti.MaxUnramifiedCompletion.reductive_sigmaCentralizer), provided E has characteristic zero. It is [a form of G exactly when b is basic](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer.html#TauCeti.MaxUnramifiedCompletion.nonempty_baseChange_frobeniusCentralizer_iso_iff_isBasic).
- **Basic classes have central rational representatives**: a class is basic exactly when it has [a central E-rational Newton representative](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Rational.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.isBasic_iff_exists_isNewtonRepresentative_isCentralPoint), and that representative is unique.

### Notable definitions and infrastructure

- **The algebraic σ-centralizer** ([`sigmaCentralizer`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer.html#TauCeti.MaxUnramifiedCompletion.sigmaCentralizer)): this affine E-group represents A ↦ {g : g b = b σ(g)} for every b ∈ G(Ĕ). It carries the descended [central Newton morphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/CentralMorphism.html#CategoryTheory.Iso.centralNewtonHom) D → J_b.
- **The defect** ([`defect`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/Defect/Basic.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.defect)): it is rank_E G − rank_E J_b, built on a general [split rank](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SplitTorus/Rank/Basic.html#TauCeti.splitRank). It depends only on the class of b, is additive on products, and is computed for GL_n from the denominators of the Newton slopes.
- **Families of G-isocrystals with their class map** ([`isocrystalPrestack`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/IsocrystalFamily.html#TauCeti.MaxUnramifiedCompletion.isocrystalPrestack)): this prestack works on perfect algebras. A geometric point [has a class in B(G)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/IsocrystalFamily.html#TauCeti.MaxUnramifiedCompletion.kottwitzClass) that classifies families with a section up to isomorphism, and the groupoid of B(G) embeds fully faithfully into these families.

### Roadmap coverage

**Layer 0 is partial.** §§0.6 and 0.7 are done, and §0.7 holds on an arbitrary site. §0.8 is done except for the v-stackification to LG/Ad_σ LG. I found nothing for relative tensor torsors (§0.2) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** Done:
- §§1.4, 1.5, 1.9, 1.14, 1.15, 1.16, 1.17, 1.22 and 1.42;
- §1.12 for smooth G;
- the GL_n cases of §§1.11, 1.23 and 1.33;
- §1.8 for abstract groups and §1.36 for unramified tori;
- parts 1–2 of §1.1;
- §1.30;
- the definition of §1.18 and its adjoint criterion;
- the basic and GL_n cases of §1.34;
- the root-datum form of §1.25.

§1.13 is done except for two things: the inner-form-of-a-Levi statement, and reductivity in positive characteristic. On the Iwahori–Weyl side, §1.10 separates straight classes by (ν, κ), but there is no map to B(G). §1.46 exists only in its abstract group-theoretic form. I found no general (ν, κ) injectivity (§1.11), no B(G, {μ}) for reductive G, and no κ-bijection for basic classes (§1.18).

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **Finishing J_b** (§1.13): show that J_b is an inner form of the Levi subgroup M_b of the quasi-split inner form G*. Also remove the characteristic-zero hypothesis from reductivity.
- **Straight Weyl comparison** (§1.10): on root data, two straight elements are already conjugate exactly when ν and κ agree. What is missing is the map from straight classes to B(G) and the proof that it is a bijection. Both depend on ReductiveGroupsPartII RG2.3–RG2.4.
- **The (ν, κ) classification and B(G, {μ}) for reductive G** (§§1.11, 1.23, 1.25): the root-datum maximum and the root-datum separation of straight classes both need §1.10 before they can be transported to B(G).
- **Basic classes by κ** (§1.18): the unique basic class with a given integral κ, and its central slope κ ⊗ 1, still need the reductive Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5.
- **The rest of Layer 0** (§§0.2, 0.8, 0.9): v-stackification of the isocrystal prestack, relative tensor torsors and profinite classifying stacks. Layer 2's descent and uniformization need all three.
