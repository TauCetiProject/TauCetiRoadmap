<!--tauceti-status:v1 {"roadmap":"ThompsonGroupF","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"dyadic subdivisions from binary trees, ofTreePair and reduced pairs, and generation by x 0 and x 1","state":"untouched"},{"id":"Layer 3","remaining":"the infinite presentation with the normal form, and the two-relator finite presentation","state":"untouched"},{"id":"Layer 4","remaining":"shift non-surjectivity and F × F ↪ F; abelianization via endpoint slopes; torsion-freeness, wreath products; normal and free subgroups; growth","state":"partial"}],"readme_sha":"bf8a83d5797d32ee437a14b9fb0393fc1b3f17eeaf591186bf254827922794fa","roadmap":"ThompsonGroupF","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ThompsonGroupF

This file documents the status of the ThompsonGroupF roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the group, its generators and their relations. Layer 4 has a start in the shift. Tree pairs (Layer 2) and the presentations and normal form (Layer 3) have not begun.

### Named results

- **The unit-interval description** — restriction to [0, 1] is an injective homomorphism into the homeomorphisms of the interval, and its image is exactly the dyadic piecewise linear homeomorphisms, so the subgroup of order automorphisms of ℝ is the textbook group ([`ThompsonF.mem_range_restrictUnitInterval_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Basic.html#TauCeti.ThompsonF.mem_range_restrictUnitInterval_iff)).
- **The generator recursion** — each xₙ₊₁ is the conjugate x₀⁻ⁿ x₁ x₀ⁿ of x₁ ([`ThompsonF.x_succ_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.x_succ_eq)).
- **The infinite family of relations** — xₖ⁻¹ xₙ xₖ = xₙ₊₁ whenever k < n. Layer 3 will show that these relations present F ([`ThompsonF.inv_x_mul_x_mul_x`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.inv_x_mul_x_mul_x)).
- **Disjoint supports commute** — elements whose supports are disjoint commute. In particular x₀x₁⁻¹ commutes with xₙ for n ≥ 2, which is what makes the two relators of the finite presentation hold ([`ThompsonF.commute_of_forall_apply_eq_or`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.commute_of_forall_apply_eq_or)).
- **Conjugating the shift** — x₀⁻¹ · shift f · x₀ = shift (shift f) ([`ThompsonF.inv_x_zero_mul_shift_mul_x_zero`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.inv_x_zero_mul_shift_mul_x_zero)).

### Notable definitions and infrastructure

- **Thompson's group F** ([`ThompsonF`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Basic.html#TauCeti.ThompsonF)) sits inside the order automorphisms of ℝ, as the conventions require, so Mathlib's multiplication fixes the direction of every relation. Its elements fix 0 and 1, preserve [0, 1], and map dyadic numbers exactly onto dyadic numbers.
- **Dyadic piecewise linear maps** ([`IsDyadicPL`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Basic.html#TauCeti.IsDyadicPL)) are closed under composition and inversion. The inverse's breakpoints are the images of the original breakpoints. This predicate is what proves the subgroup axioms, and it is the natural input for building elements from tree pairs.
- **The shift** ([`ThompsonF.shift`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.shift)) rescales an element onto [1/2, 1]. It is injective and sends xₙ to xₙ₊₁. This makes it the tool for the inductive arguments about the generators.

### Roadmap coverage

Layer 1 is done. §1.1 has the subgroup, its fixed points and dyadic invariance, inversion, and the restriction to the unit interval with its range. §1.2 has the generators, their recursion, the relations for k < n, and commutation for disjoint supports. Layer 4 is partial. In §4.2 the shift is defined, is injective, satisfies shift xₙ = xₙ₊₁ and the conjugation identity; it has not been shown to be non-surjective, and F × F has not been embedded in F. A search of the tree turned up nothing for §§4.1, 4.3, 4.4 or 4.5. Layers 2 and 3 are untouched: the tree holds no dyadic subdivisions of binary trees, no tree pairs, no generation theorem, and no presentation or normal form for F.

## The frontier

- **Dyadic subdivisions from binary trees (§2.1)** — define the leaf intervals of a `BinaryTree Unit` and show that they give exactly the standard dyadic subdivisions of [0, 1]. Every later layer except the shift runs through this.
- **Tree pairs (§2.2)** — `ofTreePair S T`, with invariance under expansion, the existence of a pair for each element, and uniqueness of the reduced pair. The dyadic piecewise linear API should supply membership in F.
- **Two-generation (§2.3)** — the right-vine formula `ofTreePair Rₙ T = x₀^b₀ ⋯ xₙ^bₙ` and `Subgroup.closure {x 0, x 1} = ⊤`. This needs §2.2.
- **Finishing the shift (§4.2)** — show that the shift is not surjective, since its range misses x₀, and embed F × F in F by rescaling onto the two halves of [0, 1].
- **Torsion-freeness and abelian subgroups (§4.3)** — these need only §§1.2 and 4.2, and the commuting-support lemma is already there. The wreath-product part also waits on LamplighterGroups §1.1.
