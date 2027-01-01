<!--tauceti-status:v1 {"roadmap":"CartesianDoubleCategories","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"IsCartesian/IsPrecartesian/IsCocartesian, the main theorem of 0.1, cartesian double functors (0.2); only LooseProduct exists","state":"partial"},{"id":"Layer 1","remaining":"1.1 products of cartesian cells, the converse and flat infima of 1.2, local coproducts (1.3), the Frobenius cell (1.4)","state":"partial"},{"id":"Layer 2","remaining":"tabulators of restrictions and m ∧ n, span/cospan tabulator checks, monos are inclusions under strong tabulators (2.4.2), cartesian items of 2.3","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"spans commuter check, commuter closure under composition and cells between companions (4.2), comonoid homomorphisms (4.3)","state":"partial"},{"id":"Layer 5","remaining":"cartesian and cocartesian structure, Beck–Chevalley and the remaining tabulator facts for spans, cospans and profunctors","state":"partial"}],"readme_sha":"2005ae0a38ce8e5fdcd5154cafeee2a41d34e58d00ab251336fb064813eb07a2","roadmap":"CartesianDoubleCategories","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: CartesianDoubleCategories

This file documents the status of the CartesianDoubleCategories roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tabulators, strong tabulators, unit-purity and local products are in place, and the basic theory of commuters has begun. Layers 0, 1, 2, 4 and 5 are each partial. The cartesian double categories of Layer 0 do not yet exist as a class, and the Beck–Chevalley conditions (Layer 3) have not begun.

### Named results

- **Tabulators as a right adjoint**: every loose arrow has a tabulator exactly when the loose-unit functor into the category of loose arrows has a right adjoint ([`hasTabulators_iff_isLeftAdjoint_unit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Basic.html#TauCeti.hasTabulators_iff_isLeftAdjoint_unit)).
- **The local product formula**: a product m × n of loose arrows, restricted along the diagonals, is a local product (Δ_a)_! ⊙ (m × n) ⊙ (Δ_b)^* of m and n ([`exists_localProduct_of_looseProduct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.exists_localProduct_of_looseProduct)).
- **The unit-purity theorem**: an equipment is unit-pure exactly when globular cells between companions of parallel tight arrows exist only for equal arrows and are then unique. Equivalently, the same holds for conjoints, or the tight 2-category is locally discrete ([`full_unit_iff_companion`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/UnitPure.html#TauCeti.full_unit_iff_companion), [`full_unit_iff_conjoint`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/UnitPure.html#TauCeti.full_unit_iff_conjoint), [`TightBicat.isLocallyDiscrete_iff_full_unit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/TightBicat.html#TauCeti.TightBicat.isLocallyDiscrete_iff_full_unit)).
- **Strong tabulators, two ways**: the tabulating cell is opcartesian exactly when the comparison l^* ⊙ r_! ⟶ m is invertible ([`Tabulator.isStrong_iff_isIsoCell_strongCell`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Strong.html#TauCeti.Tabulator.isStrong_iff_isIsoCell_strongCell)).
- **Invertible cells are commuters**: a cell whose frames are isomorphisms with companions is a commuter exactly when it is invertible ([`isCommuter_iff_isIsoCell`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Commuter/Basic.html#TauCeti.isCommuter_iff_isIsoCell)).

### Notable definitions and infrastructure

- [`LocalProduct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.LocalProduct) and [`LocalTerminal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Cartesian/Local/Product.html#TauCeti.LocalTerminal) carry the universal property for cells with arbitrary frames. The Frobenius cell and the comonoid-homomorphism results need this form.
- [`Tabulator.IsStrong`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Strong.html#TauCeti.Tabulator.IsStrong) and [`HasStrongTabulators`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/Strong.html#TauCeti.HasStrongTabulators) come with the extension description and the correspondence between cells out of m and cells out of the loose unit on the apex. Together with unit-purity, these are the inputs to the second half of 2.4 and to 3.2.
- [`IsCommuter`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Commuter/Basic.html#TauCeti.IsCommuter) and [`IsCocommuter`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Commuter/Basic.html#TauCeti.IsCocommuter) do not depend on the choice of companions or conjoints.

### Roadmap coverage

- **Layer 0** is partial. Only the `LooseProduct` structure exists. The classes of cartesian, precartesian and cocartesian double categories, the main theorem of 0.1 and cartesian double functors are all missing.
- **Layer 1** is unchanged and partial. In 1.2 the universal property, the product formula, finite products in D(a, b) and the whiskering cells are done. Products of cartesian cells (1.1), the converse and flat-infimum parts of 1.2, local coproducts (1.3) and the Frobenius cell (1.4) are not.
- **Layer 2** is partial.
  - 2.1 is done except for tabulators of restrictions, of m ∧ n and of ⊤.
  - 2.2 is done in general, but the checks for spans and cospans are missing.
  - 2.3 is done except for its statements about cartesian double categories (projection cells and the middle projection), which wait on Layer 0, and the monoidal check.
  - In 2.4 the first item is done ([`mono_of_isInclusion`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/UnitPure.html#TauCeti.mono_of_isInclusion), [`epi_of_isCover`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/UnitPure.html#TauCeti.epi_of_isCover)). The second item, that strong tabulators make every monomorphism an inclusion, and functional completeness are not.
- **Layer 3** is untouched.
- **Layer 4** is partial. 4.1 is done except for the spans check; the relations check is [proved](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Rel/Commuter.html#TauCeti.RelDbl.isCommuter_iff). For 4.2, the pasting and naturality laws for sliding exist in Equipments ([`slideCompanionEquiv_hcomp`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Equipment/Sliding/Pasting.html#TauCeti.slideCompanionEquiv_hcomp)), but closure of commuters under composition and the cells-between-companions bijection are not stated. 4.3 has not begun.
- **Layer 5** is partial. Relations have strong tabulators; relations, spans and cospans are unit-pure, and profunctors [are not](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Examples/Profunctor/UnitPure.html#TauCeti.ProfDbl.not_full_unit). None of the four examples is yet shown to be cartesian or cocartesian.

## The frontier

- **Monomorphisms are inclusions (2.4, item 2).** Every ingredient the roadmap's proof uses is now present: unit-purity, strong tabulators and the [tabulator of a loose identity](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Tabulator/UnitPure.html#TauCeti.looseIdTabulator).
- **Cartesian double categories (0.1).** Define `IsCartesian` and `IsPrecartesian` through the products in `DblCat` that Equipments supplies, and prove the main theorem relating them to `LooseProduct` and the comparison cells. The rest of Layer 2.3, the converse of 1.2 and all of 4.3 wait on this.
- **Commuter calculus (4.2).** The sliding pasting laws already exist, so the remaining step is short: commuters are closed under loose and tight composition and under globular isomorphisms. The bijection for cells between companions is also still needed.
- **Tabulators in spans and cospans.** Spans need tabulators, and those tabulators need to be shown strong. Cospans need tabulators by pullback and the counterexample ∅ → PUnit ← ∅ to strongness. Tabulators of restrictions and of m ∧ n also remain from 2.1.
- **The internal Beck–Chevalley condition (3.1–3.3).** `HasBeckChevalley` and its consequences are missing, though Equipments supplies the comparison β. The two prerequisites of 3.2, unit-purity and strong tabulators, are now available.
