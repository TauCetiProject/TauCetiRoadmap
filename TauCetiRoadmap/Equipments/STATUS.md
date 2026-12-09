<!--tauceti-status:v1 {"roadmap":"Equipments","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b","ts":"2026-12-08T20:24:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ofInternal constructor (0.2); dual involutions and LooseArrow of a product (0.4); functoriality comparisons (0.5); grid-pasting check (0.1)","state":"partial"},{"id":"Layer 1","remaining":"tight transformations (1.2), DblCat and its variants (1.3), adjunctions and equivalences (1.4), icon-like 2-cells (1.5)","state":"partial"},{"id":"Layer 2","remaining":"companion-conjoint adjunction (2.3), sliding (2.4), preservation by double functors (2.5), identifications via the opposites (2.1)","state":"partial"},{"id":"Layer 3","remaining":"cartesian cells and the equipment theorem (3.1-3.5); proarrow equipments still lack a double-category instance and round trips (3.6)","state":"partial"},{"id":"Layer 4","remaining":"RelDbl as an equipment; SpanDbl, CospanDbl and ProfDbl as double categories","state":"partial"}],"readme_sha":"8b3685a93bf6893814271058c3c9a86bbc0253bed2a71a29adc6d7244ee7e3ec","roadmap":"Equipments","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b"}-->
# Status: Equipments

This file documents the status of the Equipments roadmap up until `70d9711` (2026-12-08T20:24:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete; only some constructors and comparison API remain. Double functors (Layer 1), companions and conjoints (Layer 2) and the relations example (Layer 4) are all well under way. Tight transformations, the 2-categories of double categories, cartesian cells and Shulman's characterization of equipments have not begun.

### Named results

- **The loose bicategory** — the loose arrows of a pseudo double category and its globular cells form a Mathlib bicategory, with the double category's own associator and unitors ([`LooseBicat.instBicategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.LooseBicat.instBicategory)).
- **Uniqueness of companions** — any two companions of a tight arrow are related by a unique globular isomorphism compatible with their units and counits, and the same holds for conjoints ([`Companion.uniqueUpToIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/Companion/Basic.html#TauCeti.Companion.uniqueUpToIso)).
- **Fibers of the source–target functor** — the fiber of `srcTgt` over a pair of objects is equivalent to the hom-category of loose arrows between them ([`LooseArrow.fiberEquivLooseHom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/LooseArrow/Basic.html#TauCeti.LooseArrow.fiberEquivLooseHom)).
- **Inclusions and covers of relations** — in the double category of relations, a function is an inclusion exactly when it is injective and a cover exactly when it is surjective ([`RelDbl.isIso_graphRelAdjunction_unit_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Rel.html#TauCeti.RelDbl.isIso_graphRelAdjunction_unit_iff), [`RelDbl.isIso_graphRelAdjunction_counit_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Rel.html#TauCeti.RelDbl.isIso_graphRelAdjunction_counit_iff)).
- **Beck–Chevalley for spans** — in Mathlib's span bicategory, the comparison cell of a commutative square is invertible exactly when the square is a pullback ([`SpanBicat.isIso_commSqComparison_iff_isPullback`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Span/Adjunction.html#CategoryTheory.Span.SpanBicat.isIso_commSqComparison_iff_isPullback)).

### Notable definitions and infrastructure

- [`LooseArrow`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/LooseArrow/Basic.html#TauCeti.LooseArrow) is the category of loose arrows, with its [source–target functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/LooseArrow/Basic.html#TauCeti.PseudoDoubleCategory.srcTgt), the unit and loose-composition functors, and the coherence isomorphisms as natural isomorphisms lying over identities. The equipment theorem is about this functor.
- [`PseudoDoubleFunctor`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Functor/Pseudo.html#TauCeti.PseudoDoubleFunctor), together with its lax, oplax and strict variants, normality and strict isomorphisms of double categories. Each strength induces the matching kind of functor between loose bicategories.
- [`Companion`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/Companion/Basic.html#TauCeti.Companion) and its conjoint counterpart, with `HasCompanions` and `HasConjoints`. Chosen companions assemble into [a pseudofunctor from the locally discrete tight bicategory](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/Companion/Pseudofunctor.html#TauCeti.companionPseudofunctor); together the two classes are condition 3 of Shulman's theorem.

### Roadmap coverage

**Layer 0** is partial but close to done. Sections 0.1 and 0.3 are complete apart from the grid-pasting check, which is not established here. Flatness has landed, and so has the theorem that a double category is strict iff its loose bicategory is. Section 0.2 has the category of loose arrows, its fibers and the criterion for isomorphisms, but not the `ofInternal` constructor. Section 0.4 has both opposites, the comparison of the loose opposite with the opposite bicategory, products and the terminal double category. Section 0.5 has strict double categories, monoidal categories and commutative squares, with both of its checks; its functoriality API is missing.

**Layer 1** is partial. Section 1.1 and the loose-bicategory action of 1.5 are in place, but tight transformations, `DblCat` and adjunctions (1.2–1.4) are untouched.

**Layer 2** is partial. Sections 2.1–2.2 are largely done, including the fact that a companion of an isomorphism is a conjoint of its inverse. The adjunction between companion and conjoint, sliding, and preservation by double functors (2.3–2.5) exist only inside the examples.

**Layer 3** is partial only through 3.6. The proarrow-equipment class and its framed cells exist, with cartesian restriction cells, opcartesian extension cells and the double-category laws proved as lemmas. They are not yet packaged as a pseudo double category, and the round trips are not proved. Sections 3.1–3.5 are untouched.

**Layer 4** is partial. Relations (4.1) are flat, with companion and conjoint cells, restriction and extension formulas, and the truncation of the loose bicategory identified with `RelCat`. They are not yet packaged as an equipment. Spans (4.2) and profunctors (4.4) have their checks proved at the bicategory level, but neither has a double-category instance. Cospans (4.3) are untouched.

## The frontier

- **Cartesian cells and restrictions (3.1)** — the source–target functor now exists, so cartesian and opcartesian cells, `Restriction` and `Extension` can be defined through Mathlib's `IsStronglyCartesian`. This opens the characterization of equipments (3.2), whose condition 3 is already available from Layer 2.
- **Tight transformations and `DblCat` (1.2–1.3)** — these need only the double functors now in place.
- **The companion–conjoint adjunction and sliding (2.3–2.4)** — these are proved for relations, spans, profunctors and proarrow equipments, but not for a general pseudo double category.
- **Span and profunctor double categories (4.2, 4.4)** — framed span morphisms and framed profunctor morphisms exist with their laws. What remains is to assemble them into `SpanDbl` and `ProfDbl` and compare these with `SpanBicat` and `ProfCat`.
- **Remaining Layer 0 API** — the `ofInternal` constructor, the involution isomorphisms for the duals, and the 0.5 functoriality comparisons.
