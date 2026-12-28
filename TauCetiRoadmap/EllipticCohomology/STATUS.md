<!--tauceti-status:v1 {"roadmap":"EllipticCohomology","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"stack comparison, étale-site cohomology and duality, cobar-to-stack comparison, Hodge descent, nodal Riemann–Roch, Tate–Messing and Serre–Tate deformations","state":"partial"},{"id":"Layer 2","remaining":"the Mbar_ell form of the flat Landweber theorem, E(2)-locality, the represented homology theory and all spectral targets","state":"partial"},{"id":"Layer 3","remaining":"G₂₄ and the level-4 count, O^top and its hyperdescent, TMF/Tmf/tmf, descent spectral sequences, KO[[q]] q-expansion, the K(2)-local equivalence","state":"partial"},{"id":"Layer 4","remaining":"stack cohomology, negative-weight groups, descent and Gap computations","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3ca7e1210d3703ebffc50308febb2abdf040f21e323b34baa501d68b2c8e4e48","roadmap":"EllipticCohomology","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: EllipticCohomology

This file documents the status of the EllipticCohomology roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core of Layer 1 is in place on the Weierstrass atlas. It covers Deligne's integral modular forms and their weakly holomorphic extension, the q-expansion comparisons, the height strata, and the Hopf algebroid with its cobar complex. Layer 1's stack and deformation theory have not started. Layers 2, 3 and 4 have algebraic inputs only: the Landweber condition, the prime-3 supersingular curve and the cobar weights. No spectrum has been constructed, and Layers 5 and 6 have none of their milestones.

### Named results

- **Deligne's theorem on integral modular forms**: a polynomial in a₁, …, a₆ transforms with weight k under every coordinate change over every ring exactly when it lies in ℤ[c₄, c₆, Δ] and is weighted homogeneous of weight k ([`isIntegralModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm.html#WeierstrassCurve.isIntegralModularForm_iff)). The only relation is c₄³ − c₆² = 1728Δ.
- **Holomorphy at the cusp**: weakly holomorphic forms are exactly the quotients pΔ⁻ⁿ of integral ones ([`isWeaklyHolomorphicModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm/WeaklyHolomorphic.html#WeierstrassCurve.isWeaklyHolomorphicModularForm_iff)). Such a form is integral exactly when its Tate expansion has no pole at q = 0 ([`specializeElliptic_tateCurve_mem_range_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/HolomorphicAtCusp.html#WeierstrassCurve.IsWeaklyHolomorphicModularForm.specializeElliptic_tateCurve_mem_range_iff)).
- **Height strata of elliptic curves**: in characteristic p an elliptic curve is supersingular exactly when its formal group has height two ([`isSupersingular_iff_height_formalGroup_eq_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Supersingular.html#WeierstrassCurve.isSupersingular_iff_height_formalGroup_eq_two)).
- **Landweber exactness for flat classifying maps**: an elliptic Weierstrass curve whose classifying map from ℤ[a₁, …, a₆] is flat has a Landweber-exact formal group ([`isLandweberRegular_formalGroup_of_flat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Landweber.html#WeierstrassCurve.isLandweberRegular_formalGroup_of_flat)).
- **The supersingular curve in characteristic three**: over a separably closed field of characteristic three, y² = x³ − x is the only supersingular elliptic curve up to isomorphism ([`isSupersingular_iff_exists_smul_curve_eq_of_char_three`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CurveX3SubX/CharThree.html#TauCeti.CurveX3SubX.isSupersingular_iff_exists_smul_curve_eq_of_char_three)). Over 𝔽₉ its automorphism group is dicyclic of order twelve ([`autGroupMulEquivQuaternionGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CurveX3SubX/CharThree.html#TauCeti.CurveX3SubX.autGroupMulEquivQuaternionGroup)).

### Notable definitions and infrastructure

- **The Weierstrass groupoid scheme**: its coproduct is coassociative. Composition, defined on the fibre product of composable pairs, is associative ([`composition_assoc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Composition.html#TauCeti.WeierstrassHopfAlgebroid.composition_assoc)) and has identities and inverses.
- **The weighted cobar complex** ([`weightedCobarComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Basic.html#TauCeti.WeierstrassHopfAlgebroid.weightedCobarComplex)): its degree-zero cocycles are the integral modular forms, and it has no components of negative weight.
- **The Γ₁(3) arrow ring** ([`ArrowRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/GammaOneThree.html#TauCeti.GammaOneThreeHopfAlgebroid.ArrowRing)): when 3 is invertible it is free of rank eight, and its trace transfer is computed on that basis.

### Roadmap coverage

**Layer 1 is partial.** On the atlas it has:
- the Hopf algebroid and its cobar complex
- the Hartogs extension at the cusp
- Deligne's ring and its weakly holomorphic extension
- the analytic comparison ([`complexAdjoinC₄C₆ΔEquivModularForms`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/QExpansion.html#TauCeti.complexAdjoinC₄C₆ΔEquivModularForms))
- the height strata

None of these has started: the moduli-stack comparison, the étale site, stack cohomology and duality, Hodge-line descent, nodal Riemann–Roch, and the Tate–Messing and Serre–Tate deformations.

**Layer 2 is partial.** It has the Landweber condition over the atlas and v₁ as the Hasse invariant. The Mbar_ell form, E(2)-locality, the represented theory and every spectral target are missing.

**Layer 3 is partial, with algebraic inputs only.** For item 1 at p = 3 it has the supersingular curve, its uniqueness and its automorphisms. The group G₂₄, the sheaf O^top, the three global spectra, the descent spectral sequences and the KO⟦q⟧ q-expansion have not started.

**Layer 4 is partial.** It has its algebraic inputs: the absence of negative cobar weights, the Γ₁(3) presentation and ℤ[c₄, c₆, Δ, Δ⁻¹] on the atlas.

**Layers 5 and 6 are untouched.** Witten's characteristic series exists, with its logarithm computed ([`coeff_two_mul_logOf_wittenSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WittenSeries.html#TauCeti.coeff_two_mul_logOf_wittenSeries)), but no part of the orientation does.

## The frontier

- **The group G₂₄ at the prime 3**: adjoin Gal(𝔽₉/𝔽₃) to the twelve automorphisms of y² = x³ − x. Then count the level-four structures: eight free orbits of bases of C₉[4], giving four closed points over 𝔽₉. The embedding into 𝔾(𝔽₉, Ĉ₉) needs Layer 2's automorphism group of a formal-group pair. The analogous Layer 6 input in characteristic 2 has not started either: the 24 automorphisms of y² + y = x³ over 𝔽₄, acting through SL₂(𝔽₃).
- **From Landweber exactness to elliptic homology**: pass the flat-map theorem through BordismFormalGroups F5's exact-functor theorem to get the represented theory, then apply F6's height bound to get E(2)-locality.
- **The stack forms of the modular-form rings**: identify H⁰(Mbar_ell, ω^k) and H⁰(M_ell, ω^k) with the atlas computations, and the cobar complex with stack cohomology. This is blocked on the stack carrier, the stable genus-one stack, Hodge-line descent and the étale site.
- **Formal deformations**: prove Tate–Messing, then split into the supersingular and ordinary cases with residue-field descent. This needs ModularCurves §§7.1–7.5 and F5.
- **Spectral realization**: Morava E-theory at heights one and two, and the K(1)-local constructions. These wait on GeneralizedCohomology and BordismFormalGroups F6.
