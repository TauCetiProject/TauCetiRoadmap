<!--tauceti-status:v1 {"roadmap":"QuasiHopfAlgebrasAndTwists","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"quasi-bialgebra structure, morphisms and Φ normalizations; tensor/associator representation category and finite abelian Rep_fd","state":"untouched"},{"id":"Layer 1","remaining":"quasi-antipode API, rigid finite modules, one-sided rigidity and bijectivity of S","state":"untouched"},{"id":"Layer 2","remaining":"normalized twists giving quasi-bialgebras, Rep(Hᴶ) ≃ Rep(H), gauge comparisons, convolution-cocycle dictionary","state":"untouched"},{"id":"Layer 3","remaining":"quasi-R-matrices, quasi-hexagons, braiding on Rep(H), braided twisting","state":"untouched"},{"id":"Layer 4","remaining":"k^G_ω, D^ω(G) and its centre equivalence, projective simples and S/T, assembled |G| bound, μ_n coverage and finiteness","state":"partial"}],"readme_sha":"35f20b8e869cf287c6cd6d7a81960191368c2bc7e3309ca4a18bec0ab1017844","roadmap":"QuasiHopfAlgebrasAndTwists","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: QuasiHopfAlgebrasAndTwists

This file documents the status of the QuasiHopfAlgebrasAndTwists roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core has not been started. The tree index has no quasi-bialgebra structure, associator laws, quasi-antipode, twist or quasi-R-matrix; the roadmap's `QuasiData`, `IsQuasiBialgebra` and `normalized_twist` exist only as suggested statements. So Layers 0–3 are untouched. Layer 4 has its first group-theoretic ingredients: the 3-cocycle transgression for the twisted double, and most of the combinatorics behind the §4.4 order bound.

### Named results

- **The transgression is a twisted 2-cocycle.** For a 3-cocycle with trivial action, the conjugation transgression satisfies b_x(g,h) b_x(gh,l) = b_x(g,hl) b_{g⁻¹xg}(h,l). This is the identity §4.2 uses to build the multiplication of D^ω(G) ([`IsMulCocycle₃.conjTransgression_mul_conjTransgression`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/DegreeThree/ConjTransgression.html#TauCeti.groupCohomology.IsMulCocycle₃.conjTransgression_mul_conjTransgression)). Normalization b_1 = 1 and b_a(1,g) = b_a(h,1) = 1 holds for normalized cocycles ([`conjTransgression_one_conj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/DegreeThree/ConjTransgression.html#TauCeti.groupCohomology.IsMulCocycle₃.conjTransgression_one_conj)).
- **Doubly exponential denominator bound.** If each residual 1 − Σ_{i<m} 1/d_i is at most k/d_m, and multiplying it by the product of the earlier d_i gives at least 1, then d_n ≤ k^(2^n). This is the unit-fraction step of §4.4's class-equation argument ([`denominator_le_pow_two_pow_of_residual`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EgyptianFraction/DenominatorBound.html#TauCeti.denominator_le_pow_two_pow_of_residual)).
- **Finitely many groups of bounded order.** There are only finitely many isomorphism classes of groups of order at most B, each with a chosen finite carrier ([`instFiniteBoundedGroupIsoClass`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteGroupFamily.html#TauCeti.instFiniteBoundedGroupIsoClass)). This rests on finiteness of the group structures on a finite type ([`Group.instFinite`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/FiniteStructure.html#Group.instFinite)).

### Notable definitions and infrastructure

- **Sorted centralizer orders.** [`centralizerOrders`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Conj/CentralizerOrders.html#TauCeti.centralizerOrders) lists the centralizer orders of the conjugacy classes in nondecreasing order, ending at |G|, with sums over classes transported to the list. This is the d₁ ≤ ⋯ ≤ d_k sequence that §4.4 feeds into the denominator bound.
- **Cocycle-twisted graded actions.** On a module spanned by graded pieces V_x, a family T_g with T_1 = id that composes up to unit scalars b(g,h,x) [is bijective](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/TwistedAction.html#TauCeti.TwistedGradedAction.bijective), with an explicit inverse. This is the shape of the twisted double's modules as graded spaces with a cocycle-conjugation action.
- **The supplier category of graded spaces.** [`VecTwisted`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted.html#TauCeti.VecTwisted), the twisted category of G-graded modules, is in the tree. §4.1 must identify the modules of k^G_ω with it once that algebra exists.

### Roadmap coverage

Layer 0 (quasi-bialgebras and their representation category), Layer 1 (quasi-antipodes, rigid finite modules and the one-sided-rigidity theorem), Layer 2 (twists, gauge equivalence and the convolution-cocycle comparison) and Layer 3 (quasi-hexagons and braided twisting) are untouched. Searches for quasi-bialgebra, associator, quasi-antipode, twist and quasi-R-matrix declarations found nothing. Layer 4 is partial, and only in its group-theoretic preliminaries:
- §4.2 has the transgression and its twisted cocycle identity, but no D^ω(G).
- §4.4 has the centralizer-order list, the denominator bound and finitely many bounded-order groups. The assembled order bound |G| ≤ Q^(2^(Q−1)), the μ_n cocycle coverage and the finiteness theorem are absent.
- §4.1 (twisted function algebras) and §4.3 (projective simples and S/T matrices) have nothing yet.

## The frontier

- **The class-equation order bound (§4.4).** Prove Σ 1/d_i = 1 over the sorted centralizer orders, derive the residual inequality d_j ≤ (k−j+1)·d₁⋯d_(j−1), and apply the denominator bound to get |G| ≤ k^(2^(k−1)) and hence |G| ≤ Q^(2^(Q−1)). All the pieces this needs are present, and none of it depends on quasi-Hopf structures.
- **Quasi-bialgebra structure and morphisms (§0.1).** Turn the suggested `QuasiData`/`IsQuasiBialgebra` statements into real declarations. Then derive the remaining normalizations of Φ, the tensor-leg reassociation lemmas and the Φ = 1 comparison with ordinary bialgebras. Every later layer except §4.4's group theory waits on this.
- **The representation category (§0.2).** Build tensor products through Δ, the Φ-associator, pentagon and triangle on modules, and the comparison at Φ = 1 with the existing bialgebra module category. This is the carrier for the headline Rep(Hᴶ) ≃ Rep(H).
- **The twisted double's multiplication (§4.2).** Build the crossed product on functions and group elements from the transgression already in hand, and prove dim D^ω(G) = |G|². Its quasi-Hopf structure and the centre equivalence Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω) additionally need Layers 0, 1 and 3.
- **μ_n-valued cocycle coverage (§4.4).** Show that every U(1)-valued 3-class has a normalized μ_n-valued representative, using the corestriction annihilation already in Tau Ceti. With the order bound and the finite group families, this gives the finite set of pairs (G, [α]) to filter by projective-simple rank. That filtering in turn needs §4.3.
