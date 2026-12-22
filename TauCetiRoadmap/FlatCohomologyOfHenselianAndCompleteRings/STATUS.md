<!--tauceti-status:v1 {"roadmap":"FlatCohomologyOfHenselianAndCompleteRings","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"all of §§1.1–1.7, starting with derived completeness implies henselianity and H² invariance over henselian pairs","state":"untouched"},{"id":"Layer 2","remaining":"§2.0 points functor, coefficient sheaf and flatCohomology; §2.1 finitary completion; henselian invariance, algebraization and §§2.4–2.6","state":"partial"},{"id":"Layer 3","remaining":"discreteness of completely flat perfectoid modules and adic descent with supports","state":"untouched"}],"readme_sha":"36dbc26f31383da1dfab7899b10275cdda59e18c11e6848ab1673cf577845db7","roadmap":"FlatCohomologyOfHenselianAndCompleteRings","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: FlatCohomologyOfHenselianAndCompleteRings

This file documents the status of the FlatCohomologyOfHenselianAndCompleteRings roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebraic half of the foundational §2.0 has landed: Gabber's henselian nonunital subrings and their basic characterisations. Flat cohomology of ordinary algebras is not yet defined. None of the four main theorems has begun: henselian invariance, algebraization, complete continuity and descent with supports. Layers 1 and 3 are untouched.

### Named results

- **Gabber's criterion via unitization**: a nonunital subring B′ satisfies Gabber's henselian criterion exactly when the augmentation ideal of its unitization ℤ ⊕ B′ is henselian, which is how the algebraization theorem's hypothesis connects to Mathlib's henselian rings ([`NonUnitalSubring.isHenselianNonunitalSubring_iff_henselianRing_unitization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.isHenselianNonunitalSubring_iff_henselianRing_unitization)).
- **Henselian ideals are henselian nonunital subrings**: for an ideal I of A, the pair (A, I) is henselian exactly when I satisfies Gabber's criterion ([`Ideal.henselianRing_iff_isHenselianNonunitalSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#Ideal.henselianRing_iff_isHenselianNonunitalSubring)).
- **Ideals of henselian nonunital rings**: if B′ is henselian and J ⊆ B′ is a nonunital subring with B′·J ⊆ J, then J is henselian ([`NonUnitalSubring.IsHenselianNonunitalSubring.of_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.IsHenselianNonunitalSubring.of_le)).

### Notable definitions and infrastructure

- **Henselian nonunital subrings** ([`NonUnitalSubring.IsHenselianNonunitalSubring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/NonUnitalSubring.html#NonUnitalSubring.IsHenselianNonunitalSubring)): every element has a quasi-inverse, and the polynomials Tᴺ(T−1) + a_N Tᴺ + … + a₀ have roots in 1 + B′. This is the hypothesis on the open subring in the algebraization theorem of §2.3.
- **Transfer along ideal bijections and the nonunital Jacobson radical**: these carry henselianity between rings that share an ideal ([`RingHom.henselianRing_iff_of_bijOn`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/CommonIdeal.html#RingHom.henselianRing_iff_of_bijOn)). They also characterise containment in the Jacobson radical by quasi-inverses ([`RingHom.le_jacobson_iff_forall_exists_mul_eq_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Jacobson/NonUnital.html#RingHom.le_jacobson_iff_forall_exists_mul_eq_one)). Together they let the unitization comparison go through.

### Roadmap coverage

Layer 2 is partial. In §2.0 the henselian nonunital subring definition and its three stated laws are done. The other three definitions of §2.0 are absent from the tree index: the points functor, the coefficient sheaf on the affine fppf site, and `flatCohomology`. Also absent are the finitary-functor completion comparison (§2.1), henselian invariance (§2.2), algebraization (§2.3) and the punctured comparisons (§§2.4–2.6). Layer 1 is untouched: the tree index has nothing for complete continuity, the henselian H² lemma, or derived completeness implying henselianity. Layer 3 is also untouched: the index has neither discreteness of completely flat perfectoid modules nor adic descent with supports. The index does hold general tools that later work may use, such as completely flat modules and derived Koszul objects, but nothing that states this roadmap's milestones.

## The frontier

- **Flat cohomology of ordinary algebras (§2.0)**: define the points functor of a commutative finite locally free group, its coefficient sheaf on the affine fppf site, and `flatCohomology` as Ext groups. This is what makes §2.2 and §2.3 statable.
- **Finitary functors and henselian completion (§2.1)**: injectivity of F(A) → F(Â) for finitary F over a Noetherian henselian pair with geometrically regular completion map. It needs the Popescu colimit and henselian smooth lifting from SchemeAndStackFoundations.
- **Derived completeness implies henselianity (§1.1)**: the entry point of Layer 1. It depends on the completed-π₀ comparison of PrismaticCohomologyPartIII §6.38.
- **H² invariance over a henselian pair (§1.2)**: the independent low-degree lemma. It needs the Brauer-group and Weil-restriction inputs listed in the roadmap.
- **The 𝔽_p{t} counterexample (§1.7)**: countable versus uncountable H¹(μ_p). It is a self-contained target once the fppf Kummer sequence is available from SchemeAndStackFoundations.
