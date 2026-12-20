<!--tauceti-status:v1 {"roadmap":"CartesianDoubleCategories","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"IsCartesian/IsPrecartesian/IsCocartesian, the main theorem of 0.1, cartesian double functors (0.2); only LooseProduct exists","state":"partial"},{"id":"Layer 1","remaining":"1.1 products of cartesian cells, the converse and flat infima of 1.2, local coproducts (1.3), the Frobenius cell (1.4)","state":"partial"},{"id":"Layer 2","remaining":"tabulators of restrictions and of m ∧ n, strong tabulators (2.2), unit-purity (2.3), inclusions vs monomorphisms (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything except tabulators of relations: the property table for relations, spans, cospans and profunctors","state":"partial"}],"readme_sha":"2005ae0a38ce8e5fdcd5154cafeee2a41d34e58d00ab251336fb064813eb07a2","roadmap":"CartesianDoubleCategories","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: CartesianDoubleCategories

This file documents the status of the CartesianDoubleCategories roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The one-dimensional theory of tabulators and the universal property of local products are in place. Layers 0, 1 and 2 are each partial, and Layer 5 has one example. The Beck–Chevalley conditions (Layer 3) and commuters (Layer 4) have not begun.

### Named results

- **Tabulators as a right adjoint** — every loose arrow has a tabulator exactly when the loose-unit functor from the tight category to the category of loose arrows has a right adjoint. The tabulator functor is that adjoint ([`hasTabulators_iff_isLeftAdjoint_unit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.hasTabulators_iff_isLeftAdjoint_unit), [`tabAdjunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.tabAdjunction)).
- **The local product formula** — a product m × n of loose arrows, restricted along the diagonals by a companion and a conjoint, gives a local product (Δ_a)_! ⊙ (m × n) ⊙ (Δ_b)^* of m and n ([`exists_localProduct_of_looseProduct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.exists_localProduct_of_looseProduct)).
- **Local finite products** — in an equipment with products of loose arrows and a terminal loose arrow over the terminal object, every D(a, b) has finite products ([`hasFiniteProducts_looseHom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.hasFiniteProducts_looseHom)).
- **Flat tabulators are monic** — in a flat pseudo double category the legs of a tabulator are jointly monic ([`Tabulator.hom_ext_of_isFlat`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.Tabulator.hom_ext_of_isFlat)).
- **Tabulators of relations** — the double category of relations has tabulators, and the tabulator of a relation is the type of pairs it relates, with the two projections as legs ([`RelDbl.subtypeTabulator`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Rel/Tabulator.html#TauCeti.RelDbl.subtypeTabulator)).

### Notable definitions and infrastructure

- [`LocalProduct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.LocalProduct) and [`LocalTerminal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.LocalTerminal) carry the universal property for cells with arbitrary frames, not just globular ones. This is the form that the Frobenius cell, the comonoid-homomorphism results and the downstream roadmaps need.
- [`Tabulator`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.Tabulator) is characterised as a terminal costructured arrow from the loose-unit functor, with the [tabulator functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.tab) and its legs as natural transformations. Strong tabulators and pullbacks from tabulators will build on it.
- [`LooseProduct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/LooseProduct.html#TauCeti.LooseProduct) is a binary product cone of loose arrows lying over products in the tight category. This is the unpacked data of 0.1, and examples can supply it explicitly.

### Roadmap coverage

- **Layer 0** is partial. Only the `LooseProduct` structure exists. Still missing are the classes of cartesian, precartesian and cocartesian double categories, the main theorem relating them to finite products of loose arrows and the invertibility of the comparison cells, and cartesian double functors.
- **Layer 1** is partial. In 1.2 the universal property, the product formula, finite products in D(a, b) and the whiskering cells are done. The converse, the flat infimum description and the checks in relations and spans remain. Sections 1.1, 1.3 and 1.4 (products of cartesian cells, local coproducts and the Frobenius cell) have not begun.
- **Layer 2** is partial. Section 2.1 is done except for tabulators of restrictions, of m ∧ n and of ⊤, and the spans check. Strong tabulators (2.2), unit-purity (2.3) and the inclusion–monomorphism theorem (2.4) are untouched.
- **Layers 3 and 4** are untouched.
- **Layer 5** is partial: so far only the tabulators of relations.

## The frontier

- **Cartesian double categories (0.1).** Define `IsCartesian` and `IsPrecartesian` through the product and terminal objects of `DblCat` that Equipments supplies ([`DblCat.prod`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/DblCat/Prod.html#TauCeti.DblCat.prod), [`DblCat.diag`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/DblCat/Prod.html#TauCeti.DblCat.diag)). Then prove both directions of the main theorem relating them to `LooseProduct` and to the four comparison cells.
- **Finishing local products (1.2) and 1.1.** Remaining are the converse (an equipment is precartesian iff D₀ and every D(a, b) have finite products), the infimum description in flat double categories, and the products of cartesian cells, companions and conjoints that 1.4 and 4.3 rely on.
- **Strong tabulators and unit-purity (2.2, 2.3).** Both are definitions plus short equivalence theorems on top of the existing `Tabulator`. Equipments already proves that the unit functor of relations is full ([`RelDbl.full_unit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Rel/Basic.html#TauCeti.RelDbl.full_unit)), so the unit-purity instance for relations should be immediate.
- **The internal Beck–Chevalley condition (3.1–3.3).** Equipments supplies the comparison β of 3.3 ([`IsEquipment.beckChevalley`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/Calculus/BeckChevalley.html#TauCeti.IsEquipment.beckChevalley)) and the criterion for spans ([`SpanDbl.isIso_commSqComparison_iff_isPullback`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Span/Equipment.html#TauCeti.SpanDbl.isIso_commSqComparison_iff_isPullback)). The class `HasBeckChevalley` and its invertibility consequences are still missing. Pullbacks from tabulators (3.2) need unit-purity first.
- **Commuters (4.1, 4.2).** These depend only on the sliding bijections of Equipments, so they can start independently of everything above.
