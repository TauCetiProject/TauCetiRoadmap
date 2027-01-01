<!--tauceti-status:v1 {"roadmap":"EllipticCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"stack comparison, étale-site cohomology and duality, cobar-to-stack comparison, Hodge descent, nodal Riemann–Roch, Tate–Messing and Serre–Tate deformations","state":"partial"},{"id":"Layer 2","remaining":"the Mbar_ell form of the flat Landweber theorem, E(2)-locality, the represented homology theory and all spectral targets","state":"partial"},{"id":"Layer 3","remaining":"the four level-4 closed points and stabilizer ≅ G₂₄, O^top and hyperdescent, TMF/Tmf/tmf, descent spectral sequences, KO[[q]] q-expansion, K(2)-local equivalence","state":"partial"},{"id":"Layer 4","remaining":"stack cohomology, compactified negative-weight groups, descent and Gap computations","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"log structures and sites, Hill–Lawson extension, C₄[3] = C₄(𝔽₄) and the SL₂(𝔽₃) action, the K(2)-local level-three comparison","state":"partial"}],"readme_sha":"3ca7e1210d3703ebffc50308febb2abdf040f21e323b34baa501d68b2c8e4e48","roadmap":"EllipticCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: EllipticCohomology

This file documents the status of the EllipticCohomology roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core of Layer 1 is in place on the Weierstrass atlas: Deligne's integral modular forms, the q-expansion comparisons, the height strata, and the Hopf algebroid with its cobar complex. Layers 2, 3, 4 and 6 have only algebraic inputs, among them most of the prime-3 algebra. No stack theory or spectrum has been built, and Layer 5 has none of its milestones.

### Named results

- **Deligne's theorem on integral modular forms**: a polynomial in a₁, …, a₆ transforms with weight k under every coordinate change over every ring exactly when it lies in ℤ[c₄, c₆, Δ] and is weighted homogeneous of weight k ([`isIntegralModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm.html#WeierstrassCurve.isIntegralModularForm_iff)).
- **Height strata of elliptic curves**: in characteristic p an elliptic curve is supersingular exactly when its formal group has height two ([`isSupersingular_iff_height_formalGroup_eq_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Supersingular.html#WeierstrassCurve.isSupersingular_iff_height_formalGroup_eq_two)).
- **Landweber exactness for flat classifying maps**: if an elliptic Weierstrass curve has a flat classifying map from ℤ[a₁, …, a₆], its formal group is Landweber exact ([`isLandweberRegular_formalGroup_of_flat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Landweber.html#WeierstrassCurve.isLandweberRegular_formalGroup_of_flat)).
- **The supersingular curve in characteristic three**: over a separably closed field of characteristic three, y² = x³ − x is the only supersingular elliptic curve up to isomorphism ([`isSupersingular_iff_exists_smul_curve_eq_of_char_three`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CurveX3SubX/CharThree.html#TauCeti.CurveX3SubX.isSupersingular_iff_exists_smul_curve_eq_of_char_three)). Over 𝔽₉ its twelve automorphisms form a dicyclic group.
- **The level-four count at the prime three**: over 𝔽₉ the 96 ordered bases of the 4-torsion of y² = x³ − x form eight free orbits under its automorphisms ([`natCard_orbitRel_quotient_basis_of_natCard_eq_nine`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CurveX3SubX/LevelFour.html#TauCeti.CurveX3SubX.natCard_orbitRel_quotient_basis_of_natCard_eq_nine)). It follows from general theorems on curves of Frobenius trace zero.

### Notable definitions and infrastructure

- **The weighted cobar complex** ([`weightedCobarComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Basic.html#TauCeti.WeierstrassHopfAlgebroid.weightedCobarComplex)): its degree-zero cocycles are the integral modular forms, and in negative weight it is contractible ([`acyclic_weightedCobarComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Homotopy.html#TauCeti.WeierstrassHopfAlgebroid.acyclic_weightedCobarComplex)).
- **The group G₂₄ = Aut(C₉) ⋊ Gal(𝔽₉/𝔽₃)** ([`G₂₄`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CurveX3SubX/SemilinearAut.html#TauCeti.CurveX3SubX.G₂₄)), non-commutative of order 24: the group whose homotopy fixed points should give K(2)-local TMF at 3.
- **Semilinear automorphisms of formal groups** ([`semilinearAutGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/SemilinearAut.html#FormalGroup.semilinearAutGroup)): these are pairs of a ring automorphism σ and an isomorphism σ^*F ≅ F, the algebraic form of the README's 𝔾(k, Γ₀). For any extension L/K, the group Aut(W_L) ⋊ Gal(L/K) embeds in it ([`semilinearAutToFormalGroupSemilinearAutGroup_injective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/SemilinearAut.html#WeierstrassCurve.semilinearAutToFormalGroupSemilinearAutGroup_injective)), and so G₂₄ does too.

### Roadmap coverage

**Layer 1 is partial.** Its atlas results are listed above, with the weakly holomorphic forms and the analytic comparison. The moduli-stack comparison, the étale site, stack cohomology and duality, Hodge-line descent, nodal Riemann–Roch, and the Tate–Messing and Serre–Tate deformations have not started.

**Layer 2 is partial.** It has the Landweber condition over the atlas, v₁ as the Hasse invariant, and semilinear automorphisms of formal group laws. E(2)-locality, the represented theory and all spectral targets are missing.

**Layer 3 is partial, with algebraic inputs only.** At p = 3 it has the curve, its uniqueness and automorphisms, G₂₄ with its embedding, and the eight free level-four orbits. Missing: the four closed points and their stabilizer, O^top, the global spectra, descent spectral sequences and the KO⟦q⟧ q-expansion.

**Layer 4 is partial.** It has the cubic negative-weight vanishing, the Γ₁(3) presentation and ℤ[c₄, c₆, Δ, Δ⁻¹], all on the atlas only.

**Layer 6 is partial, with one algebraic input.** In characteristic two, y² + y = x³ has 24 automorphisms ([`card_autGroup_ofJ0_of_char_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/OfJ0/CharTwo.html#WeierstrassCurve.card_autGroup_ofJ0_of_char_two)), and modulo ±1 they act as the alternating group on the roots of the 3-division polynomial. Log structures and all spectral content are missing.

**Layer 5 is untouched.** The modularity of the Witten genus as a characteristic number exists ([`exists_qExpansion_eq_wittenGenus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/WittenGenus.html#LinearMap.exists_qExpansion_eq_wittenGenus)), but MString and the orientation do not.

## The frontier

- **The supersingular closed points at level four**: use the bound on deg(π − α) to show that no orbit of bases of C₉[4] is defined over 𝔽₃. Then identify the stabilizer of one of the four closed points with G₂₄, using ModularCurves' Y_full(4).
- **The level-three inputs at p = 2**: prove that y² + y = x³ has Frobenius trace zero over 𝔽₂, so the trace-zero theorems give C₄(𝔽₄) = C₄[3]. Then identify Aut(C₄) acting on C₄[3] with SL₂(𝔽₃).
- **From Landweber exactness to elliptic homology**: pass the flat-map theorem through BordismFormalGroups F5's exact-functor theorem to get the represented theory, then use F6's height bound for E(2)-locality.
- **The stack forms of the atlas computations**: identify H⁰(Mbar_ell, ω^k) with Deligne's ring and the cobar complex with stack cohomology, then derive the compactified negative-weight groups. Blocked on the stack carrier, Hodge-line descent and the étale site.
- **Deformations and spectral realization**: prove the Tate–Messing and Serre–Tate deformation theorems, then build Morava E-theory at heights one and two for G₂₄ to act on. This waits on ModularCurves §§7.1–7.5, GeneralizedCohomology and BordismFormalGroups F6.
