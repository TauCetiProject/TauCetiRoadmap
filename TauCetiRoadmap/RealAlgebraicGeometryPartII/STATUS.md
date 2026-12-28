<!--tauceti-status:v1 {"roadmap":"RealAlgebraicGeometryPartII","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 cell of a point and collins_cell; §1.4 comparison across the base and lifting fiber coverings; sign on a non-root section","state":"partial"},{"id":"Layer 2","remaining":"Lazard root positions and cell descriptions, mcCallum_cell, lazard_cell","state":"untouched"}],"readme_sha":"35a835de762edcdef274af3427563361469af8178c8afbc09a2165415948c3cd","roadmap":"RealAlgebraicGeometryPartII","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: RealAlgebraicGeometryPartII

This file documents the status of the RealAlgebraicGeometryPartII roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The member-by-member description of a delineation's cells is in place: root positions and indexed roots (§1.1), and the section, sector and sign descriptions (§1.2). Layer 1 is still partial, because the cell of a given point, the Collins cell corollary and the comparison of indexed roots across the base (§§1.3–1.4) have not begun. Layer 2, which covers McCallum and Lazard cells, is untouched.

### Named results

- **Indexed roots are stack roots**: the `b`-th distinct real root of a member, in increasing order, is the stack's root function at the member's `b`-th root position, at every point of the base and with no nonvanishing hypothesis ([`orderEmbOfFin_roots_toFinset`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.orderEmbOfFin_roots_toFinset)). A natural-number rank certified at one point is in range everywhere ([`mem_roots_toFinset_and_card_filter_lt_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.mem_roots_toFinset_and_card_filter_lt_iff)).
- **Sectors by root counts**: a point lies in sector `j` exactly when no member vanishes there and each member has a prescribed number of distinct roots below the height ([`mem_sectorSet_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Cells.html#TauCeti.Delineation.mem_sectorSet_iff)). This covers members that share roots and the empty family.
- **Sectors between indexed roots**: a bounded sector is the open region strictly between the indexed root expressions that label its two adjacent sections ([`sectorSet_eq_setOf_lt_lt`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Cells.html#TauCeti.Delineation.sectorSet_eq_setOf_lt_lt)). It has bottom, top and ambient `cylinder S` versions.
- **The sign formula for real polynomials**: away from its roots, `p` has the sign of its leading coefficient times `(-1)` raised to the number of roots above `t`, counted with multiplicity ([`sign_eval_of_notMem_roots_toFinset`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/Sign.html#Polynomial.sign_eval_of_notMem_roots_toFinset)).
- **Signs on sectors**: on sector `j`, each member's sign is determined by its leading coefficient and its multiplicities on the sections from `j` upward ([`sign_eval_of_mem_sectorSet`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Cells.html#TauCeti.Delineation.sign_eval_of_mem_sectorSet)).

### Notable definitions and infrastructure

- **Root positions of a member** ([`rootIndices`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.rootIndices)) and their **increasing enumeration** ([`rootOrderEmb`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.rootOrderEmb)). These name, independently of the base point, which section carries a member's `b`-th root. Every later statement in the roadmap is phrased through them.

### Roadmap coverage

§§1.1 and 1.2 of Layer 1 are done, including the ambient descriptions of sections and sectors over `cylinder S`. On a section, a member [vanishes exactly when it is nullified or the section is one of its root positions](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Cells.html#TauCeti.Delineation.eval_eq_zero_iff_of_mem_sectionSet). A separate statement of the sign formula on a section where the member has no root was not found. The rest of Layer 1 has not begun: §1.3 (the cell of a point and `collins_cell`) and §1.4 (comparison across the base, unions of cells, lifting fiber coverings, `exists_forall_compare_eq`). Layer 2 is untouched. The index holds no Lazard counterpart of root positions, and nothing named `mcCallum_cell` or `lazard_cell`. The suppliers that Layer 2 needs, such as [Lazard lifting](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/Lazard/Lifting.html#TauCeti.nonempty_lazardDelineation_of_lazardProjection) and [McCallum lifting](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/McCallum/Lifting.html#Finset.IsSquarefreeBasis.exists_delineation_orderAt_eq_of_mcCallumProjection), are present.

## The frontier

- **The cell of a point (§1.3)**: given `(x, t)`, return the section or sector containing it, described by indexed root expressions computed from the fiber over `x`. The root-count and sector descriptions now in place should supply most of the argument.
- **Collins cells (`collins_cell`)**: combine §1.3 with [Collins delineability](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/Delineability.html#TauCeti.nonempty_delineation_of_signInvariant_collinsProjection) to get a delineation-free statement: the cell is connected, sign-invariant, and semialgebraic when the base is.
- **Comparing indexed roots across the base (§1.4)**: order and equality of two indexed roots at one point hold everywhere, regions between indexed roots are explicit unions of cells, and fiber coverings lift. The comparison-pattern lemma `exists_forall_compare_eq` is the stated key step.
- **Sign on a non-root section**: the remaining clause of §1.2, the sign formula on section `i` when `i` is not a root position of the member.
- **McCallum and Lazard cells (Layer 2)**: this needs §§1.1–1.4 redone for `LazardDelineation`, whose degrees may vary along the base, and then `mcCallum_cell` and `lazard_cell`. The supplier lifting theorems are available.
