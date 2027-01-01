<!--tauceti-status:v1 {"roadmap":"TanglesLongKnotsAndSatellites","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§§6.1–6.3 (the links J(k,l), Wirtinger presentation, Alexander polynomial); §6.4 items 4 and 6 and the degree bound of item 3","state":"partial"}],"readme_sha":"fe38100fb5170241038962af87ea0bb002819670c354083dcbfd222da323751a","roadmap":"TanglesLongKnotsAndSatellites","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: TanglesLongKnotsAndSatellites

This file documents the status of the TanglesLongKnotsAndSatellites roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Riley's polynomial (§6.4) is the only part of the roadmap begun so far, and its core is done: the normal form, the criterion, integrality and the Chebyshev recursion for the double twist knot groups `⟨a, b | a wₖⁿ = wₖⁿ b⟩`. The rest of Layer 6 has not been built: the knots `J(k, l)` themselves, their knot-group presentations and their Alexander polynomials. Neither have Layers 1–5 (tangles, long knots, tangle-exterior groups, torus-knot groups, satellites).

### Named results

- **Riley's criterion for `J(k, 2n)`.** Over every commutative ring, Riley's pair of triangular matrices extends to a representation of the double twist group exactly when the Riley value of `wₖ⁻ⁿ` vanishes ([`exists_lift_doubleTwist_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/DoubleTwist.html#TauCeti.exists_lift_doubleTwist_iff)).
- **Riley's normal form.** Over an algebraically closed field, a representation in `SL₂` that sends two conjugate generators to non-commuting matrices is conjugate to Riley's pair (MPvL Proposition 2.1; [`exists_conj_rileyA_rileyB`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/NormalForm.html#TauCeti.exists_conj_rileyA_rileyB)). For the double twist groups this becomes [`exists_conj_rileyRep_of_doubleTwistGroup_hom`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/DoubleTwist.html#TauCeti.exists_conj_rileyRep_of_doubleTwistGroup_hom).
- **The Chebyshev formula for Riley's polynomial.** The Riley value of `wₖ⁻ⁿ` equals `S_{n−1}(zₖ) qₖ − S_{n−2}(zₖ)` evaluated at `u` and `y = λ² + λ⁻²` (MPvL Proposition 3.7; [`rileyValue_doubleTwistWord_zpow_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/DoubleTwist.html#TauCeti.rileyValue_doubleTwistWord_zpow_neg)).
- **Integrality of Riley's polynomial.** The Riley value is one polynomial in `ℤ[u, y]`, the same over every commutative ring, and hence invariant under `λ ↦ λ⁻¹` and `λ ↦ −λ` ([`exists_mvPolynomial_rileyValue_doubleTwist`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/DoubleTwist.html#TauCeti.exists_mvPolynomial_rileyValue_doubleTwist)).
- **Riley's identity.** If `v` is a word fixed by reverse-and-swap and `V` is its image, then `V A − B V = F_v (A − B)`. This identity is the engine behind the criterion ([`coe_rileyRep_mul_rileyA_sub_rileyB_mul_coe_rileyRep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/Basic.html#TauCeti.coe_rileyRep_mul_rileyA_sub_rileyB_mul_coe_rileyRep)).

### Notable definitions and infrastructure

- **The double twist group.** [`DoubleTwistGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/DoubleTwist.html#TauCeti.DoubleTwistGroup) is the presented group `⟨a, b | a wₖⁿ = wₖⁿ b⟩`, with the word `wₖ` of MPvL equation (5). It is a presented group only: nothing yet identifies it with the fundamental group of a knot exterior.
- **Riley's polynomial.** [`doubleTwistRileyPolynomial`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Riley/DoubleTwist.html#TauCeti.doubleTwistRileyPolynomial) is an explicit element of `ℤ[u, y]` with a three-term recursion in `n`. The README's worked examples are checked against it by evaluation.
- **Reverse-and-swap.** [`FreeGroup.revSwap`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/RevSwap.html#FreeGroup.revSwap) is the anti-automorphism of the free group on two letters that reverses words and swaps the letters.

### Roadmap coverage

Layer 6 is partial. In §6.4, items 2 (criterion), 5 (Chebyshev recursion) and the integrality and symmetry part of item 3 are done, and so is the existence part of item 1 (normal form). Still missing are the degree and leading coefficient in item 3, all of item 4 (`F(λ, 0) = ±Δ(λ²)`) and item 6 (existence of irreducible representations), as well as the conjugacy and irreducibility statements of item 1. The knot side of Layer 6 is also missing: §6.1 (the links `J(k, l)` and their two-bridge form), §6.2 (the Wirtinger presentation and its identification with `DoubleTwistGroup`, and the odd-`l` presentation) and §6.3 (Seifert matrices, Alexander polynomial, genus). Layers 1–5 are untouched. The tree index has no declarations for tangles in the cylinder, long knots, string links, tangle-exterior groups, torus-knot group presentations, cable spaces or satellites. Torus knots and the Whitehead link exist only as knots.

## The frontier

- **Riley's polynomial at `u = 0`.** The task is to prove `F(λ, 0) = ±Δ(λ²)` together with the degree `(p − 1)/2` in `u` and its leading coefficient. Together these give §6.4 item 6, the existence of irreducible `SL₂(ℂ)` representations. The step needs an Alexander polynomial for `J(k, 2n)`, either from §6.3 or from GeometricTopology 4.4.8's Fox-derivative computation.
- **Finishing the normal form.** What remains of §6.4 item 1 is three statements: `(λ, u)` and `(λ⁻¹, u)` give conjugate representations when `u ≠ 0`, they are not conjugate when `u = 0` and `λ² ≠ 1`, and a factoring `ρ_{λ,u}` is irreducible iff `u ≠ 0`.
- **The two-generator presentation (§6.2).** No result yet identifies `DoubleTwistGroup k n` with `π₁` of the exterior of `J(k, 2n)`, and the odd-`l` presentation has not been stated. It depends on §6.1's realization of `J(k, l)` and on GeometricTopology 4.4's Wirtinger presentation.
- **Torus-knot groups (§4.1).** The presentation `⟨u, v | uᵖ = v^q⟩` of the group of `TauCeti.torusKnot p q` is missing, along with its meridian and longitude. It depends on GraphsOfSpaces 6.2's van Kampen theorem for gluing along a collared boundary piece.
- **Tangles and long knots (Layers 1–2).** The foundations for Layers 3 and 5 are absent: tangles in the cylinder with the corner comparison, and long knots with the closure bijection. They depend on KnottedSurfaceMovies §1.1, TangentialBordism §2.1 and DiagrammaticCoherence §1.1.
