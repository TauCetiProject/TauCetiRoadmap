<!--tauceti-status:v1 {"roadmap":"Equipments","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 category of loose arrows and srcTgt; 0.4 duals, products, terminal; 0.5 strict and monoidal comparisons; flatness in 0.3","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"everything; opposite-fibration lemmas for condition 2 are already available","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"8b3685a93bf6893814271058c3c9a86bbc0253bed2a71a29adc6d7244ee7e3ec","roadmap":"Equipments","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: Equipments

This file documents the status of the Equipments roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly done. The lawful definition of a pseudo double category is in place, along with its globular and invertible cells and its loose bicategory. The category of loose arrows, the duals and the comparisons with strict double categories and monoidal categories are still missing. Layers 1–4, which cover double functors, companions and conjoints, Shulman's characterization of equipments and the examples, have not begun. A general opposite-fibration API for Layer 3 has also landed.

### Named results

- **The loose bicategory** — the loose arrows of a pseudo double category, with globular cells as 2-morphisms and the double category's own associator and unitors, form a Mathlib bicategory ([`LooseBicat.instBicategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.LooseBicat.instBicategory)).
- **Coherence for globular cells** — the globular associators and unitors satisfy the pentagon and triangle identities ([`Globular.pentagon`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Basic.html#TauCeti.Globular.pentagon), [`Globular.triangle`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Basic.html#TauCeti.Globular.triangle)).
- **The unitors agree on a loose identity** — the left and right unitors of `U_a` are the same globular cell, as the roadmap's Layer 0 check requires ([`leftUnitor_looseId_eq_rightUnitor_looseId`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.PseudoDoubleCategory.leftUnitor_looseId_eq_rightUnitor_looseId)).
- **Uniqueness of inverse cells** — a left inverse and a right inverse of a cell under tight composition must agree ([`eq_of_vcomp_eq_id`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.eq_of_vcomp_eq_id)).
- **Opfibrations as opposite fibrations** — a functor's opposite is fibered exactly when every arrow out of the image of an object has a strongly cocartesian lift. This lets condition 2 of the equipment theorem be stated with Mathlib's fibration class ([`IsFibered.op_iff_exists_isStronglyCocartesian`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/FiberedCategory/Opposite.html#CategoryTheory.Functor.IsFibered.op_iff_exists_isStronglyCocartesian)).

### Notable definitions and infrastructure

- [`PseudoDoubleCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Basic.html#TauCeti.PseudoDoubleCategory) is the lawful class that every later statement in the roadmap is about. Its tight composition of cells takes the composite frames as arguments with proofs of the frame equalities. [Frame transport](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Basic.html#TauCeti.PseudoDoubleCategoryStruct.Cell.cast) and lemmas showing that composition ignores which proofs are supplied keep the casts out of later statements.
- [`CellIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.CellIso) and the predicate [`IsIsoCell`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Pseudo/Iso.html#TauCeti.IsIsoCell) describe invertible cells over invertible frames. They are closed under both compositions and come with instances for all the coherence cells. This is the notion needed for statements like "a cartesian cell with invertible frames is invertible".
- The [fiber of the opposite functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/FiberedCategory/Fiber.html#CategoryTheory.Functor.Fiber.opEquivalence) is equivalent to the opposite of the fiber, and passing to opposites swaps cartesian and cocartesian morphisms. Restrictions can therefore be dualized to extensions through the tight opposite, as Layer 3 plans.

### Roadmap coverage

Layer 0 is partial. Section 0.1 is essentially complete: the data and axioms, frame transport, globular cells with whiskering, invertible cells, and two of its three checks. In 0.3 the hom-categories `D(a, b)` and the loose bicategory exist, but flatness and the strictness check are not established here. Sections 0.2 (the category of loose arrows and `srcTgt`), 0.4 (duals, products, the terminal double category) and 0.5 (strict double categories and monoidal categories) are untouched. Layers 1, 2, 3 and 4 are untouched. The opposite-fibration lemmas are supporting infrastructure for 3.1–3.2, not a Layer 3 milestone.

## The frontier

- **The category of loose arrows (0.2)** — define `LooseArrow D` with `src`, `tgt`, `srcTgt`, `unit` and `comp`, and identify the fibers of `srcTgt` with the hom-categories `D(a, b)`. Section 3.1 defines cartesian cells through this functor, so it gates all of Layer 3.
- **Duals and the rest of 0.3–0.4** — the tight and loose opposites, products and the terminal double category, plus flatness and the strictness check for the loose bicategory. The proof that condition 2 implies condition 3 in the equipment theorem runs through the tight opposite.
- **Companions and conjoints (2.1)** — these need only Layer 0. Defining them, with their unit and counit cells, opens Layer 2 and supplies condition 3 of Shulman's theorem.
- **Double functors (1.1)** — lax, oplax and pseudo double functors also need only Layer 0. They can proceed in parallel with Layer 2.
- **Strict double categories and monoidal categories (0.5)** — this needs the strict double categories of MatesDoubleCategories M1.1 as a supplier.
