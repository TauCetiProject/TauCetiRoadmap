<!--tauceti-status:v1 {"roadmap":"OrthogonalTamagawaAndLatticeMass","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"algebraic O, SO and Spin of an arbitrary form, point comparisons, and Eichler's theorem (0.1 to 0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the even-unimodular mass formula evenUnimodularMass_eq beyond rank eight","state":"partial"},{"id":"Layer 4","remaining":"coercivity bound, rank-16 automorphism orders and classification, rank-24 classification, rank-32/40 lower bounds","state":"partial"}],"readme_sha":"020ba342dc45bf05044c8de271612b96b9df71c88f8713cdb61e5b5496ceb5ac","roadmap":"OrthogonalTamagawaAndLatticeMass","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: OrthogonalTamagawaAndLatticeMass

This file documents the status of the OrthogonalTamagawaAndLatticeMass roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two finite, self-contained parts are in place: the Weyl group orders of types Dₙ, E₆, E₇ and E₈ (§4.1), and the exact Bernoulli evaluations of the even-unimodular masses M₈ through M₄₀ (§3.2). The adelic core of the roadmap has not begun. That core runs from the algebraic orthogonal and Spin groups to the general mass formula, so the mass of even unimodular lattices is connected to the Bernoulli product only in rank eight.

### Named results

- **Weyl group order of type Dₙ.** Every finite reduced crystallographic root system over ℚ with a base of type Dₙ, n ≥ 4, has a Weyl group of order 2ⁿ⁻¹·n! ([`RootPairing.card_weylGroup_of_hasCartanType_D`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/TypeD/Basic.html#RootPairing.card_weylGroup_of_hasCartanType_D)).
- **Weyl group orders of E₆ and E₇.** These are 51840 and 2903040, obtained from the root count times the order of a root's stabilizer, a parabolic subgroup of type A₅ or D₆ ([`RootPairing.card_weylGroup_of_hasCartanType_E6`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/TypeE/E6.html#RootPairing.card_weylGroup_of_hasCartanType_E6), [`RootPairing.card_weylGroup_of_hasCartanType_E7`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/TypeE/E7.html#RootPairing.card_weylGroup_of_hasCartanType_E7)).
- **Automorphism group of the E₈ root system.** It has order 696729600, because it equals the Weyl group: the E₈ diagram has no symmetry. The Weyl order itself is transported from the pinned datum to every E₈ system over a characteristic-zero domain ([`RootPairing.card_aut_of_hasCartanType_E8`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/TypeE/E8.html#RootPairing.card_aut_of_hasCartanType_E8)).
- **Automorphisms counted as integral matrices.** For a nondegenerate lattice with Gram matrix G, |O(L)| is the number of integral A with AᵀGA = G, even when det G ≠ ±1 ([`TauCeti.IntegralLattice.natCard_isometry_eq_natCard_isometryMatrices`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Isometry/Matrix.html#TauCeti.IntegralLattice.natCard_isometry_eq_natCard_isometryMatrices)). The determinant-one count gives |SO(L)| in the same way.
- **The even-unimodular mass in rank eight.** A positive definite even unimodular lattice of rank eight has mass M₈ = 1/696729600, the Bernoulli product. This is the only rank in which the lattice mass is identified with the product ([`TauCeti.IntegralLattice.IsPosDef.mass_eq_bernoulliFullMass_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/EvenUnimodular/Mass.html#TauCeti.IntegralLattice.IsPosDef.mass_eq_bernoulliFullMass_four)).

### Notable definitions and infrastructure

- **The Bernoulli mass product.** This is M₂ₘ = |Bₘ/(2m)|·∏|B₂ⱼ/(4j)| ([`TauCeti.bernoulliFullMass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/EvenUnimodular/Mass.html#TauCeti.bernoulliFullMass)). It comes with exact values in ranks 8, 16 and 24, the brackets 80618465 < 2M₃₂ < 80618466 and 8·10⁵¹ < 2M₄₀ < 9·10⁵¹, and positivity proved from the alternating sign of the even Bernoulli numbers. These are exactly the numerical inputs Layer 4 needs.
- **The classical model of W(Dₙ).** The Weyl group of the pinned Dₙ datum is identified with the signed permutations that have an even number of sign changes ([`TauCeti.DynkinType.typeDWeylGroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/TypeD/Basic.html#TauCeti.DynkinType.typeDWeylGroupEquiv)). This is the form the rank-16 and rank-24 glue stabilizers need.
- **The matrix form of the isometry group.** Taking matrices in a basis gives a group isomorphism from O(L) onto the units of the integral matrices preserving the Gram matrix ([`TauCeti.IntegralLattice.Isometry.toUnitsIsometryMatrices`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Isometry/Matrix.html#TauCeti.IntegralLattice.Isometry.toUnitsIsometryMatrices)). This finishes §0.0.

### Roadmap coverage

**Layer 0** is partial. §0.0 is done. The algebraic O, SO and Spin groups of an arbitrary form (§0.1), the characteristic-two residue groups (§0.1a), the point comparisons (§0.2) and Eichler's theorem (§0.3) are untouched.

**Layers 1 and 2** are untouched: none of the quotient transport, gauge comparison, binary analytic branch, dyadic smooth models or numerical arbitrary-genus formula has appeared.

**Layer 3** is partial. The exact evaluations of §3.2 are done. The headline `evenUnimodularMass_eq` of §3.1 holds only in rank eight.

**Layer 4** is partial. The Weyl group orders of §4.1 are done. The coercivity bound and the rank-16 automorphism orders and classification in §4.1 have not landed, and neither has anything from §4.2 or §4.3.

## The frontier

- **Rank-16 automorphism orders.** It remains to prove |O(E₈⊕E₈)| = 2·696729600² and |O(D₁₆⁺)| = 2¹⁵·16!, using the root actions and glue stabilizers. All the Weyl inputs are now available, and nothing upstream blocks this. The class-number statement `rank16_classNumber` additionally needs the rank-16 mass, which depends on the general mass formula below.
- **Coercivity bound of §4.1.** This asks for a rational c > 0 with c∑xᵢ² ≤ xᵀGx for a positive Gram matrix G, which then bounds the entries of automorphism matrices. It is self-contained.
- **The general even-unimodular mass formula.** `evenUnimodularMass_eq` beyond rank eight is blocked on Layers 1 and 2, the proper-quotient transport, the gauge comparison and the dyadic local densities. Once it lands, the rank-32 and rank-40 lower bounds follow from the existing brackets and the inequality 2Mₙ ≤ hₙ.
- **Rank-24 automorphism orders.** The twenty-three glue-stabilizer orders of §4.2 now have all their Weyl factors. They still need RootSystems Layer 5 and the Rank24LatticeConstructions inputs, and the Leech and M₂₄ orders come from CFSGBasicProperties and SporadicOrders.
- **Algebraic orthogonal and Spin groups.** §0.1 has not begun. It covers smoothness and reductivity of SO for an arbitrary nondegenerate form, the central isogeny Spin → SO, and simple connectivity in rank at least three.
