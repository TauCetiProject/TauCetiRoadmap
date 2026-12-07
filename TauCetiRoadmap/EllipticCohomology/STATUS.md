<!--tauceti-status:v1 {"roadmap":"EllipticCohomology","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"stack comparison, étale-site cohomology and duality, cobar-to-stack comparison, Hodge descent, nodal Riemann–Roch, Tate–Messing and Serre–Tate deformations","state":"partial"},{"id":"Layer 2","remaining":"the Mbar_ell form of the flat Landweber theorem, F6 E(2)-locality, the represented homology theory and all spectral targets","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"stack cohomology, negative-weight groups, descent and Gap computations","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a15fb6d766405b015e96123e41f418011751494982fb0f0fe02dd24d4c5acf54","roadmap":"EllipticCohomology","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: EllipticCohomology

This file documents the status of the EllipticCohomology roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core of Layer 1 is in place. That covers Deligne's integral modular forms, both q-expansion comparisons, the height strata, and now the Hopf algebroid's cobar complex. Its stack and deformation theory have not started. Layer 2 now has the Landweber condition for flat maps over the Weierstrass atlas but nothing spectral. Layer 4 has its first algebraic inputs. Layers 3, 5 and 6 are untouched.

### Named results

- **Deligne's theorem on integral modular forms** — a polynomial in a₁, …, a₆ transforms with weight k under every coordinate change over every ring exactly when it lies in ℤ[c₄, c₆, Δ] and is weighted homogeneous of weight k ([`isIntegralModularForm_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularForm.html#WeierstrassCurve.isIntegralModularForm_iff)), with c₄³ − c₆² = 1728Δ the only relation.
- **The comparison with analytic modular forms** — ℂ ⊗ ℤ[c₄, c₆, Δ] is isomorphic to the graded ring of level-one modular forms, without complex uniformization ([`complexAdjoinC₄C₆ΔEquivModularForms`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/QExpansion.html#TauCeti.complexAdjoinC₄C₆ΔEquivModularForms)).
- **Height strata of Weierstrass curves** — in characteristic p an elliptic curve is supersingular exactly when its formal group has height two ([`isSupersingular_iff_height_formalGroup_eq_two`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Supersingular.html#WeierstrassCurve.isSupersingular_iff_height_formalGroup_eq_two)). Including singular cubics, the height is at most two exactly on the smooth-or-nodal locus ([`height_formalGroup_le_two_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Classification.html#WeierstrassCurve.height_formalGroup_le_two_iff)).
- **Landweber exactness for flat classifying maps** — an elliptic Weierstrass curve whose classifying map from ℤ[a₁, …, a₆] is flat has a Landweber-exact formal group ([`isLandweberRegular_formalGroup_of_flat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Landweber.html#WeierstrassCurve.isLandweberRegular_formalGroup_of_flat)). Without flatness, exactness is equivalent to (p, Hasse invariant) being regular at every prime ([`isLandweberRegular_formalGroup_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Height/Landweber.html#WeierstrassCurve.isLandweberRegular_formalGroup_iff)).
- **Integral modular forms as cobar cocycles** — the degree-zero cocycles of the weight-k cobar complex are exactly the integral modular forms of weight k ([`isIntegralModularForm_iff_weightedCobarComplex_d_zero_one_hom_apply_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Basic.html#WeierstrassCurve.isIntegralModularForm_iff_weightedCobarComplex_d_zero_one_hom_apply_eq_zero)).

### Notable definitions and infrastructure

- **The Weierstrass Hopf algebroid**: its coproduct is coassociative ([`coproduct_coassoc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/HopfAlgebroid.html#TauCeti.WeierstrassHopfAlgebroid.coproduct_coassoc)), it restricts to the smooth-or-nodal open, and its strict u = 1 form matches Bauer's conventions ([`isIntegralModularForm_iff_strictRightUnit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/StrictHopfAlgebroid.html#WeierstrassCurve.isIntegralModularForm_iff_strictRightUnit)).
- **The weighted cobar complex** ([`weightedCobarComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Basic.html#TauCeti.WeierstrassHopfAlgebroid.weightedCobarComplex)): its cochain rings corepresent strings of composable coordinate changes, and a scaling coaction splits it into weight components, none of negative weight ([`cobarScalingComponent_eq_zero_of_neg`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/Cobar/Scaling.html#TauCeti.WeierstrassHopfAlgebroid.cobarScalingComponent_eq_zero_of_neg)).
- **The Γ₁(3) arrow ring** ([`ArrowRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/GammaOneThree.html#TauCeti.GammaOneThreeHopfAlgebroid.ArrowRing)): when 3 is invertible it is free of rank eight on 1, s, s², s³, t, st, s²t, s³t, and its trace transfer is computed on that basis ([`trace_basis`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/VariableChange/GammaOneThree.html#TauCeti.GammaOneThreeHopfAlgebroid.ArrowRing.trace_basis)). This is the algebraic start of E4's Γ₁(3)-to-level-one transfer.

### Roadmap coverage

**Layer 1 is partial.** These parts are done:
- the cubic Hopf algebroid with its strict form and cobar complex
- Hartogs extension at the cusp
- Deligne's invariant ring
- the q-expansion comparisons
- the height strata, including singular cubics

These parts have not started: the moduli-stack comparison, the étale site, stack cohomology and duality, the cobar-to-stack comparison, Hodge-line descent, nodal Riemann–Roch, and Tate–Messing/Serre–Tate deformations.

**Layer 2 is partial.** These parts are done:
- the Landweber condition for flat maps to the cubic atlas or cubic quotient stack
- the regular-sequence criterion
- v₁ as the Hasse invariant
- the completion lemmas

The Mbar_ell form, F6's E(2)-locality, the represented homology theory and every spectral construction are missing.

**Layer 4 is partial, with algebraic inputs only.** The cubic cobar complex has no negative weights, and the Γ₁(3) rank-eight presentation and its trace are in. Whether every trace value matches the README's list is not established here.

**Layers 3, 5 and 6 are untouched.**

## The frontier

- **From Landweber exactness to elliptic homology** — feed the flat-map theorem through BordismFormalGroups F5's exact-functor theorem to get the represented theory, then apply F6's height bound for E(2)-locality. The statement over Mbar_ell, rather than the atlas, waits for the stack.
- **Cobar comparison** — the cobar complex now exists. What remains is its identification with stack cohomology, which needs E1's étale site and cohomology on SchemeAndStackFoundations' stack carrier.
- **Formal deformations** — the Tate–Messing equivalence, and the supersingular/ordinary split with residue-field descent. These need ModularCurves §§7C–7F and F5.
- **The stack form of Deligne's theorem** — H⁰(Mbar_ell, ω^k) as the weight-k invariants. This is blocked on the stack carrier, §4.15's stable genus-one stack, and Hodge-line descent.
- **Spectral realization** — Morava E-theory at heights one and two and the K(1)-local constructions. These wait on GeneralizedCohomology and BordismFormalGroups F6.
