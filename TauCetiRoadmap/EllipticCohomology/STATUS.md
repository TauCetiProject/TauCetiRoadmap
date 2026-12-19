<!--tauceti-status:v1 {"roadmap":"EllipticCohomology","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"stack comparison, étale-site cohomology and duality, cobar-to-stack comparison, Hodge descent, nodal Riemann–Roch, Tate–Messing and Serre–Tate deformations","state":"partial"},{"id":"Layer 2","remaining":"the Mbar_ell form of the flat Landweber theorem, E(2)-locality, the represented homology theory and all spectral targets","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"stack cohomology, negative-weight groups, descent and Gap computations","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e335b9ab04e2870f6d0a0ec7276a49738f7a743bc540c6518bd1b8b1c3f4e7ef","roadmap":"EllipticCohomology","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: EllipticCohomology

This file documents the status of the EllipticCohomology roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core of Layer 1 is in place. On the Weierstrass atlas it covers Deligne's integral modular forms, weakly holomorphic forms with their holomorphy criterion at the cusp, both q-expansion comparisons, the height strata, and the Hopf algebroid as a groupoid in schemes with its cobar complex. Layer 1's stack and deformation theory have not started. Layer 2 has the Landweber condition for flat maps but nothing spectral, and Layer 4 has algebraic inputs only. Layers 3, 5 and 6 have none of their milestones.

### Named results

- **Deligne's theorem on integral modular forms**: a polynomial in a₁, …, a₆ transforms with weight k under every coordinate change over every ring exactly when it lies in ℤ[c₄, c₆, Δ] and is weighted homogeneous of weight k ([`isIntegralModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm.html#WeierstrassCurve.isIntegralModularForm_iff)). The only relation is c₄³ − c₆² = 1728Δ.
- **Weakly holomorphic forms and holomorphy at the cusp**: modular forms on the elliptic locus are exactly the quotients pΔ⁻ⁿ of integral ones ([`isWeaklyHolomorphicModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm/WeaklyHolomorphic.html#WeierstrassCurve.isWeaklyHolomorphicModularForm_iff)). Such a form is integral exactly when its Tate expansion has no pole at q = 0 ([`specializeElliptic_tateCurve_mem_range_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/HolomorphicAtCusp.html#WeierstrassCurve.IsWeaklyHolomorphicModularForm.specializeElliptic_tateCurve_mem_range_iff)), so holomorphic forms of negative weight vanish.
- **The comparison with analytic modular forms**: ℂ ⊗ ℤ[c₄, c₆, Δ] is isomorphic to the graded ring of level-one modular forms, and the proof uses no complex uniformization ([`complexAdjoinC₄C₆ΔEquivModularForms`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/QExpansion.html#TauCeti.complexAdjoinC₄C₆ΔEquivModularForms)).
- **Height strata of Weierstrass curves**: in characteristic p an elliptic curve is supersingular exactly when its formal group has height two ([`isSupersingular_iff_height_formalGroup_eq_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Supersingular.html#WeierstrassCurve.isSupersingular_iff_height_formalGroup_eq_two)).
- **Landweber exactness for flat classifying maps**: an elliptic Weierstrass curve whose classifying map from ℤ[a₁, …, a₆] is flat has a Landweber-exact formal group ([`isLandweberRegular_formalGroup_of_flat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Landweber.html#WeierstrassCurve.isLandweberRegular_formalGroup_of_flat)).

### Notable definitions and infrastructure

- **The Weierstrass groupoid scheme**: its coproduct is coassociative. Composition is defined on the fibre product of composable pairs, is associative on composable triples ([`composition_assoc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Composition.html#TauCeti.WeierstrassHopfAlgebroid.composition_assoc)) and has identities and inverses.
- **The weighted cobar complex** ([`weightedCobarComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Basic.html#TauCeti.WeierstrassHopfAlgebroid.weightedCobarComplex)): its degree-zero cocycles are exactly the integral modular forms. A scaling coaction splits it into weight components, and none has negative weight.
- **The Γ₁(3) arrow ring** ([`ArrowRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/GammaOneThree.html#TauCeti.GammaOneThreeHopfAlgebroid.ArrowRing)): when 3 is invertible it is free of rank eight, and its trace transfer is computed on that basis.

### Roadmap coverage

**Layer 1 is partial.** On the atlas, the following are done:
- the Hopf algebroid with its groupoid-scheme laws, strict form and cobar complex
- the Hartogs extension at the cusp
- Deligne's invariant ring and its weakly holomorphic extension
- the q-expansion comparisons, including holomorphy at the cusp
- the height strata

These have not started: the moduli-stack comparison, the étale site, stack cohomology and duality, the cobar-to-stack comparison, Hodge-line descent, nodal Riemann–Roch, and Tate–Messing/Serre–Tate deformations.

**Layer 2 is partial.** It has the Landweber condition over the atlas and the cubic quotient stack, v₁ as the Hasse invariant, and the completion lemmas. The Mbar_ell form, E(2)-locality, the represented homology theory and all spectral constructions are missing.

**Layer 4 is partial, with algebraic inputs only.** It has the absence of negative cobar weights, the Γ₁(3) presentation and its trace, and now the atlas form ℤ[c₄, c₆, Δ, Δ⁻¹] of the periodic edge map's target. Stack cohomology, the negative-weight groups, descent and the Gap Theorem have not started.

**Layers 3, 5 and 6 have no milestones proved.** The tree does hold the identity that the logarithm of Witten's characteristic series is Σ 2G₂ₖ(q)x²ᵏ/(2k)! ([`coeff_two_mul_logOf_wittenSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WittenSeries.html#TauCeti.coeff_two_mul_logOf_wittenSeries)). Layer 5's genus computation needs it, but nothing of the orientation exists.

## The frontier

- **From Landweber exactness to elliptic homology**: feed the flat-map theorem through BordismFormalGroups F5's exact-functor theorem to get the represented theory, then apply F6's height bound to get E(2)-locality. The statement over Mbar_ell waits for the stack.
- **The stack forms of the modular-form rings**: identify H⁰(Mbar_ell, ω^k) with the integral forms and H⁰(M_ell, ω^k) with the weakly holomorphic ones. Both atlas computations are done. What blocks this is the stack carrier, the stable genus-one stack and Hodge-line descent.
- **Cobar comparison**: identify the existing cobar complex with stack cohomology. This needs E1's étale site and cohomology on SchemeAndStackFoundations' stack carrier.
- **Formal deformations**: the Tate–Messing equivalence, and the split into supersingular and ordinary cases with residue-field descent. These need ModularCurves §§7C–7F and F5.
- **Spectral realization**: Morava E-theory at heights one and two, and the K(1)-local constructions. These wait on GeneralizedCohomology and BordismFormalGroups F6.
