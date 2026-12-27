<!--tauceti-status:v1 {"roadmap":"ThompsonGroupF","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3: the right-vine formula and generation of F by x 0 and x 1","state":"partial"},{"id":"Layer 3","remaining":"the infinite presentation with the normal form, and the two-relator finite presentation","state":"untouched"},{"id":"Layer 4","remaining":"abelianization (kernel = commutator on all of F); normal subgroups and simplicity of F'; the ℤ ≀ ℤ subgroup; growth, asdim, non-hyperbolicity","state":"partial"}],"readme_sha":"bf8a83d5797d32ee437a14b9fb0393fc1b3f17eeaf591186bf254827922794fa","roadmap":"ThompsonGroupF","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: ThompsonGroupF

This file documents the status of the ThompsonGroupF roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the group and its generators) is done. In Layer 2, dyadic subdivisions and tree pairs are done, including uniqueness of reduced pairs, but generation by x₀ and x₁ is not. Layer 4 is well under way: the shift, F × F ⊂ F, free abelian subgroups, the trivial centre and the Brin–Squier theorem are in place. The abelianization, simplicity of the commutator subgroup, wreath products and the large-scale results are not. Layer 3, the presentations and the normal form, has not begun.

### Named results

- **Unique reduced tree pairs**: every element of F is given by exactly one reduced pair of binary trees ([`ThompsonF.existsUnique_isReduced_and_ofTreePair_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/TreePair.html#TauCeti.ThompsonF.existsUnique_isReduced_and_ofTreePair_eq)).
- **The Brin–Squier theorem**: F contains no free group on two or more generators. It is deduced from a general statement about groups of order automorphisms of a conditionally complete linear order ([`ThompsonF.not_injective_freeGroup_hom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/FreeSubgroup.html#TauCeti.ThompsonF.not_injective_freeGroup_hom)).
- **Dyadic subdivisions are trees**: every subdivision of [0, 1] into consecutive standard dyadic intervals is the leaf subdivision of a unique binary tree ([`List.IsDyadicSubdivision.existsUnique_dyadicIntervals_eq`](https://taucetiproject.org/docs/TauCeti/Data/Tree/DyadicIntervals.html#List.IsDyadicSubdivision.existsUnique_dyadicIntervals_eq)).
- **F × F embeds in F**: rescaling onto the two halves of [0, 1] gives an injective homomorphism, whose image is the stabiliser of 1/2 ([`ThompsonF.join_injective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Halves.html#TauCeti.ThompsonF.join_injective)).
- **The infinite family of relations**: xₖ⁻¹ xₙ xₖ = xₙ₊₁ whenever k < n. Layer 3 must show that they present F ([`ThompsonF.inv_x_mul_x_mul_x`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Generators.html#TauCeti.ThompsonF.inv_x_mul_x_mul_x)).

### Notable definitions and infrastructure

- **Thompson's group F** ([`ThompsonF`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/Basic.html#TauCeti.ThompsonF)) is a subgroup of the order automorphisms of ℝ, and restriction identifies it with the dyadic piecewise linear homeomorphisms of [0, 1].
- **The element of a tree pair** ([`ThompsonF.ofTreePair`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/TreePair.html#TauCeti.ThompsonF.ofTreePair)) maps the leaf intervals of one tree affinely onto those of the other. It is surjective onto F, compatible with inverses and products, and characterised by these properties.
- **The endpoint slopes** ([`ThompsonF.logSlopeZero`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/ThompsonF/EndpointSlope.html#TauCeti.ThompsonF.logSlopeZero) and its partner at 1) are the base-two logarithms of the slopes at 0 and 1, as homomorphisms to ℤ. They are jointly surjective and take the expected values on the generators, and their common kernel is the set of elements that are the identity near both endpoints. They are the candidate abelianization map.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. §2.1 (leaf intervals, uniqueness of the tree, finite sets of dyadic points as endpoints) and §2.2 (expansions, common expansions, reduced pairs, the product rule, x₀ as a tree pair) are done. §2.3 is open: the tree index has no right-vine formula and no proof that x₀ and x₁ generate F.
- **Layer 3** is untouched.
- **Layer 4** is partial.
  - §4.2 is done: the shift is not surjective, with range the elements that are the identity on [0, 1/2], and F × F embeds.
  - §4.3 is done except for the wreath product. Free abelian subgroups of every finite and of countable rank are in place, and the centre is trivial. Torsion-freeness comes from an instance on the whole group of order automorphisms of a linear order, which contains F ([`OrderIso.instIsMulTorsionFree`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/End.html#OrderIso.instIsMulTorsionFree)).
  - §4.1 is partial. Commutators lie in the kernel of the slopes, but the converse is proved only for elements of the subgroup generated by x₀ and x₁, and there is no abelianization isomorphism.
  - §4.4 has the Brin–Squier theorem and the fact that F is not simple. It lacks the theorem that nontrivial normal subgroups contain the commutator subgroup, and simplicity of the commutator subgroup.
  - §4.5 is untouched.

## The frontier

- **Two-generation (§2.3)**: the right-vine formula `ofTreePair Rₙ T = x₀^b₀ ⋯ xₙ^bₙ`, and `Subgroup.closure {x 0, x 1} = ⊤`. It unblocks the next two items.
- **The abelianization (§4.1)**: once F = ⟨x₀, x₁⟩, the existing restricted characterisation of commutators gives kernel = commutator subgroup for all of F. What remains after that is the isomorphism of the abelianization with ℤ × ℤ.
- **The infinite presentation and the normal form (§3.1)**, then the two-relator finite presentation (§3.2). These need §2.3 and Mathlib's presented groups. The relations and the commutation x₀x₁⁻¹ ↔ xₙ (n ≥ 2) are already proved.
- **Normal subgroups and simplicity (§4.4)**: every nontrivial normal subgroup contains the commutator subgroup, and the commutator subgroup is simple. These need §§3.1 and 4.1.
- **Wreath products and large scale (§§4.3, 4.5)**: the copy of ℤ ≀ ℤ generated by x₀ and an element supported in [1/4, 1/2], then exponential growth, infinite asymptotic dimension and non-hyperbolicity. These wait on LamplighterGroups §1.1 and on the growth, asymptotic-dimension and hyperbolicity roadmaps.
