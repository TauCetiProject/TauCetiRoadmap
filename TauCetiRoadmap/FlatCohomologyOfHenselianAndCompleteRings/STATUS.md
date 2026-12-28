<!--tauceti-status:v1 {"roadmap":"FlatCohomologyOfHenselianAndCompleteRings","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"all of §§1.1–1.7, starting with derived completeness implies henselianity and H² invariance over henselian pairs","state":"untouched"},{"id":"Layer 2","remaining":"§2.0 exact sequences, slice and scheme comparisons; §2.1 finitary completion; henselian invariance, algebraization and §§2.4–2.6","state":"partial"},{"id":"Layer 3","remaining":"discreteness of completely flat perfectoid modules and adic descent with supports","state":"untouched"}],"readme_sha":"36dbc26f31383da1dfab7899b10275cdda59e18c11e6848ab1673cf577845db7","roadmap":"FlatCohomologyOfHenselianAndCompleteRings","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: FlatCohomologyOfHenselianAndCompleteRings

This file documents the status of the FlatCohomologyOfHenselianAndCompleteRings roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The four definitions of §2.0 are in place, so flat cohomology of ordinary algebras exists with its degree-zero identification: the points functor, the coefficient sheaf, flat cohomology as Ext groups and Gabber's henselian nonunital subrings. None of the roadmap's theorems has begun: henselian invariance, algebraization, complete continuity and descent with supports. Layers 1 and 3 are untouched.

### Named results

- **Degree-zero flat cohomology is the group of points**: H⁰_fppf(A,G) ≅ G(A), naturally in the algebra and in the group ([`flatCohomologyZeroAddEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/FlatCohomology.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.flatCohomologyZeroAddEquiv)).
- **The points of G form an fppf sheaf**: the presheaf Spec A ↦ G(A), with values lifted one universe up, satisfies the fppf sheaf condition, so the coefficient sheaf has the points as its sections ([`pointsAddPresheaf_isSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/FlatCohomology.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.pointsAddPresheaf_isSheaf)).
- **Gabber's criterion via unitization**: a nonunital subring B′ is henselian exactly when the augmentation ideal of ℤ ⊕ B′ is henselian in Mathlib's sense ([`isHenselianNonunitalSubring_iff_henselianRing_unitization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.isHenselianNonunitalSubring_iff_henselianRing_unitization)).
- **Henselian ideals are henselian nonunital subrings**: for an ideal I of A, the pair (A,I) is henselian exactly when I satisfies Gabber's criterion ([`Ideal.henselianRing_iff_isHenselianNonunitalSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#Ideal.henselianRing_iff_isHenselianNonunitalSubring)).
- **Gabber's condition is intrinsic**: it transfers along any ring map injective on B′, so it does not depend on the ambient ring ([`isHenselianNonunitalSubring_map_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.isHenselianNonunitalSubring_map_iff)).

### Notable definitions and infrastructure

- **Flat cohomology of ordinary algebras** ([`flatCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/FlatCohomology.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.flatCohomology)): A ↦ Hⁿ_fppf(A,G), defined as Ext on the affine fppf site from the free sheaf on Spec A, functorial in A and in G. It is the object that henselian invariance (§2.2) and algebraization (§2.3) are statements about, and both can now be stated.
- **The coefficient sheaf** ([`coefficientSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/FlatCohomology.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.coefficientSheaf)): the sheafified convolution group of points, lifted to the universe in which sheafification exists at the pins. It is the place where exact sequences such as Kummer's will live.
- **Henselian nonunital subrings** ([`IsHenselianNonunitalSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.IsHenselianNonunitalSubring)): Gabber's quasi-inverse and root criterion. This is the hypothesis on the open subring in algebraization, and a nonzero ring never satisfies it inside itself.

### Roadmap coverage

Layer 2 is partial. In §2.0, all four definitions are done, along with these laws: the convolution group law, sections of the coefficient sheaf as points, functoriality in the group, the degree-zero isomorphism, and the three henselian nonunital laws. The tree index has none of the following §2.0 laws: the short exact sequence of coefficient sheaves along a faithfully flat map, the long exact sequence, the slice-site identification, the comparisons with PrismaticCohomologyPartIII §6.35 and with SchemeAndStackFoundations §2.9a, and base change. The index also has nothing for §§2.1–2.6: finitary completion, henselian invariance, algebraization and the punctured comparisons. Layers 1 and 3 are untouched. The index has nothing for derived completeness implying henselianity, the henselian H² lemma, complete continuity, the 𝔽_p{t} counterexample, discreteness of completely flat perfectoid modules, or adic descent with supports.

## The frontier

- **Exactness and long exact sequences for §2.0**: show that a faithfully flat G → G″ with kernel G′ gives a short exact sequence of coefficient sheaves, and derive the long exact sequence of Hⁿ_fppf(A,−). Fppf cohomology of schemes ([`Scheme.fppfCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Fppf/Cohomology.html#AlgebraicGeometry.Scheme.fppfCohomology)) already has its long exact sequence and slice-site comparison, which the §2.9a comparison could transport.
- **Comparisons of §2.0**: identify `flatCohomology` with cohomology of the slice site over Spec A, with fppf cohomology of Spec A on the big site of schemes, and with the animated groups. §§2.5–2.6 use these.
- **Finitary functors and henselian completion (§2.1)**: injectivity of F(A) → F(Â) for finitary F over a Noetherian henselian pair with geometrically regular completion map. The index has no Popescu theorem, which is the prerequisite it needs from SchemeAndStackFoundations.
- **Derived completeness implies henselianity (§1.1)**: the entry point of Layer 1. It needs the completed-π₀ comparison of PrismaticCohomologyPartIII §6.38.
- **H² invariance over a henselian pair (§1.2)**: the independent low-degree lemma, needed before henselian invariance. It needs the Brauer-group and Weil-restriction inputs the roadmap lists.
