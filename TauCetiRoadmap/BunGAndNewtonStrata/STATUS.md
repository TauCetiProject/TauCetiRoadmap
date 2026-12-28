<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relative tensor torsors (0.2), the B(G) class map and v-stackification of isocrystal families (0.8), profinite classifying stacks (0.9)","state":"partial"},{"id":"Layer 1","remaining":"straight Weyl comparison with B(G), general (nu, kappa) classification, reductivity and base change of J_b, B(G,{mu}) for reductive G","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The GL_n arithmetic of B(G) is done. For a general affine group over a local field, B(G), the Newton morphism, basic classes, rational Newton representatives and a representable σ-centralizer J_b are in place. Layers 0 and 1 are partial for reductive G: there is no comparison of straight classes with B(G), no (ν, κ) classification, and no proof that J_b is reductive. Layers 2–4 on Bun_G have not begun.

### Named results

- **The Newton classification for GL_n** — φ-conjugacy classes in GL_n over the Witt fraction field, or over Ĕ, [correspond to Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv). The proof rests on the Dieudonné–Manin theorem that [every isocrystal has Newton slopes](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Existence.html#LinearMap.exists_hasNewtonSlopes).
- **The acceptable set B(GL_n, {μ})** — this is the set of classes satisfying Kottwitz's two conditions. It is finite and has exactly one basic class, and the Newton vector maps it [bijectively onto the admissible Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/TwistedConjClasses/LocalField.html#TauCeti.MaxUnramifiedCompletion.bijOn_newtonVectorEquiv_acceptableClasses).
- **The slope decomposition and the Newton morphism** — for every affine group G over E and every b ∈ G(Ĕ), the slope spaces of each representation are the weight spaces of a unique [Newton morphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Existence.html#TauCeti.MaxUnramifiedCompletion.newtonHom) ν_b.
- **Basic classes have central rational representatives** — a class is basic exactly when it has [a central E-rational Newton representative](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Rational.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.isBasic_iff_exists_isNewtonRepresentative_isCentralPoint), and that representative is unique. Every class of B(GL_n) has [exactly one diagonal decreasing representative](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Rational.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.existsUnique_antitone_isNewtonRepresentative).
- **Representations detect Newton dominance** — for smooth connected G, one Newton orbit lies below another [exactly when this holds for the slope tuples in every representation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/HighestWeight/SlopeTuple.html#BialgHom.newtonOrbit_le_iff_forall_dominates_slopeTuple).

### Notable definitions and infrastructure

- **The algebraic σ-centralizer** ([`frobeniusCentralizer`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer.html#TauCeti.MaxUnramifiedCompletion.frobeniusCentralizer)): for decent b, this affine E-group [represents](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer.html#TauCeti.MaxUnramifiedCompletion.frobeniusCentralizerPointsMulEquiv) A ↦ {g : g b = b σ(g)}. Its rational points are [tensor automorphisms commuting with bσ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/TwistedCentralizer.html#TauCeti.Tannaka.twistedCentralizerEquivFrobeniusTensorAut), and it is what Layer 2's automorphism groups need.
- **Kottwitz's set and its groupoid** ([`KottwitzSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet)): this is B(G) for an affine group over a local field. It is compatible with [unramified Weil restriction](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/WeilRestriction.html#TauCeti.MaxUnramifiedCompletion.kottwitzSetWeilRestrictionEquiv) through a Shapiro lemma for σ-classes.
- **Families of G-isocrystals** ([`isocrystalPrestack`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/IsocrystalFamily.html#TauCeti.MaxUnramifiedCompletion.isocrystalPrestack)): this prestack sends a perfect algebra R to the groupoid of G-torsors over L_R with a Frobenius. It is the object that Layer 2's isocrystal-family descent works with.

### Roadmap coverage

**Layer 0 is partial.** §§0.6 and 0.7 are done, §0.7 on an arbitrary site. §0.8 has its prestack and coefficient rings, but there is no map from geometric points to B(G) and no v-stackification. I find nothing for relative tensor torsors (§0.2) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** The following are done:
- the GL_n cases of §§1.11, 1.12, 1.23 and 1.33;
- §§1.4, 1.5, 1.9, 1.16, 1.22 and 1.42;
- §1.8 for abstract groups and §1.36 for unramified tori;
- parts 1–2 of §1.1;
- §1.14 at the level of functors;
- §1.30 for unramified Weil restriction and for σ-classes of products;
- the definition of §1.18 and its adjoint criterion;
- the basic and GL_n cases of §1.34;
- the root-datum form of §1.25.

§1.13 is partial: J_b is representable for decent b, but its Ĕ-base change, its reductivity and the inner-form statement are not proved. §1.17 exists only on points. §1.10 has straight classes, and the basic straight classes are classified by κ, but there is no bijection to B(G). The general (ν, κ) injectivity of §1.11 and B(G, {μ}) for reductive G are not found.

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **Finishing J_b** (§§1.13, 1.17): show that J_b ⊗ Ĕ is the centralizer of ν_b and that J_b is reductive, an inner form of a Levi. Then descend the central Newton morphism from points to a morphism D → J_b.
- **Straight Weyl comparison** (§1.10): straightness, Newton points and κ on the Iwahori–Weyl group are in place. The map from straight classes to B(G), and the proof that it is a bijection, are missing. They depend on ReductiveGroupsPartII RG2.3–RG2.4.
- **The (ν, κ) classification and B(G, {μ}) for reductive G** (§§1.11, 1.23, 1.25): both the root-datum maximum and the classification of basic straight classes need §1.10 to be transported to B(G).
- **Basic classes by κ** (§1.18): the unique basic class with a given integral κ, and its central slope κ ⊗ 1, still need the reductive Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5.
- **The rest of Layer 0** (§§0.2, 0.8, 0.9): the geometric class map of the isocrystal prestack, relative tensor torsors and profinite classifying stacks. Layer 2's descent and uniformization need all three.
