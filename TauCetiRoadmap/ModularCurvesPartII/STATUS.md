<!--tauceti-status:v1 {"roadmap":"ModularCurvesPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 étale-local quotient structure; in §0.2 the completion comparison and the pseudo-reflection (cotangent-rank) form","state":"partial"},{"id":"Layer 1","remaining":"periods by integration (§1.4), holomorphic vs algebraic morphisms (§1.2), Weil-pairing compatibility with isogenies and duals (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"integral level stacks, Tate n-gons, level-H structures, the marked torus family, and the full-level and Γ₀ open comparisons","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the integral coarse curves (§§5.1–5.5, 5.7–5.22); in §5.6 the criterion over K itself and normalization as the coarse Y₀(m)_ℚ","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§§7.1–7.4 and the rational realization of the Hecke pairing on differentials of X₀(N)_ℚ","state":"partial"},{"id":"Layer 8","remaining":"qExpansionField over arbitrary K, the function field of the algebraic X₀(N)_K, Galois, degeneracy and Fricke actions; §§8.1, 8.3–8.8","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"modular Jacobians, the Pic⁰ norm with f_*f^* = [deg f], and Hecke operators; only general degree-zero Picard pullback exists","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"congruence subgroup property of SL₂(ℤ[1/p]), the modular Lyndon sequence, and the Ihara theorems §§15.6–15.10","state":"partial"},{"id":"Layer 16","state":"untouched"},{"id":"Layer 17","state":"untouched"},{"id":"Layer 18","remaining":"Jacobi's Θ and its analytic laws, the Jacobi line bundles on the universal curve, the integral sections Θ¹², Θ²⁴ and the torsion products F_r","state":"untouched"}],"readme_sha":"ae961388ffd1d172dfa431e17cfca3c176bbedace8f185d4b22c577dfb0cdc8d","roadmap":"ModularCurvesPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: ModularCurvesPartII

This file documents the status of the ModularCurvesPartII roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is in the tree. The cyclic modular polynomial of §5.6 is done except its rational form over K and its identification with the moduli curve Y₀(m)_ℚ. Of the three headline theorems, the perfect Hecke pairing is proved over ℂ and over subfields, but not on differentials of X₀(N)_ℚ. Ihara's lemma has its principal-level amalgam and nothing beyond it. Integral X_H, and with it everything geometric over ℤ, has not begun.

### Named results

- **Complex uniformization**: for a lattice Λ the Weierstrass point map gives [a biholomorphic group isomorphism ℂ/Λ ≅ E_Λ(ℂ)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Holomorphic.html#PeriodPair.weierstrassPointDiffeomorph)., and [isogenies between lattice curves are unique scalars](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Isogeny.html#PeriodPair.existsUnique_scalarIsogeny).
- **The elliptic-curve criterion for the modular polynomial**: over a field of characteristic zero, [Φ_n(j(E), j(E′)) = 0 exactly when there is a cyclic isogeny of degree n between the curves over an algebraic closure](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/CyclicIsogeny.html#TauCeti.ModularForm.aevalAeval_modularPolynomial_eq_zero_iff_exists_isogeny_baseChange).
- **Perfection of the full Hecke pairing**: (T, f) ↦ a₁(Tf) is [a perfect pairing between the full Hecke algebra, bad-prime operators included, and S_k(N, χ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Pairing.html#TauCeti.isPerfPair_firstCoefficientHeckePairing). This generalises §7.6's complex statement to every weight and character, and the pairing is also [perfect over a subfield K](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Integral/Hecke/Pairing.html#TauCeti.CuspForm.isPerfPair_firstCoefficientHeckePairingDefinedOver) on the forms with coefficients in K.
- **The principal-level amalgam**: for a prime p not dividing N and A = diag(p, 1), [Γ_N(ℤ[1/p]) ≅ Γ(N) ∗_{Γ(N)∩Γ₀(p)} A⁻¹Γ(N)A](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Amalgam.html#TauCeti.gammaAwayAmalgamEquiv). Pairs of characters that agree on the edge group [descend to Γ_N(ℤ[1/p])](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Amalgam.html#TauCeti.existsUnique_comp_gammaAwayVertexHom_eq).
- **Serre's criterion for regular invariants**: for a tame action trivial on the residue field, the invariants of a regular local ring [are regular exactly when the elements with principal displacement ideal generate the group](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Invariant.html#TauCeti.FixedPoints.isRegularLocalRing_subring_iff_closure_isPrincipal_eq_top).

### Notable definitions and infrastructure

- **The modular polynomial** ([`modularPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Basic.html#TauCeti.ModularForm.modularPolynomial)): Φ_n ∈ ℤ[X][Y]. Over ℚ, the normalization of its plane curve is [the spectrum of the modular functions on X₀(n) with rational q-coefficients and no poles on ℍ](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Rational/AnalyticNormalization.html#TauCeti.ModularForm.rationalModularPolynomialOverNormalizationIso), which is an analytic model for Y₀(n)_ℚ.
- **Quotients of elliptic curves by subgroup schemes** ([`SubgroupQuotient.toAbelianScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/SubgroupQuotient/AbelianScheme.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.toAbelianScheme)): over any base, the quotient by a finite locally free subgroup scheme killed by some n ≠ 0 is an abelian scheme, and for a cyclic subgroup of order N [the projection is an isogeny of degree N](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/CyclicSubgroup/Quotient/Basic.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.isogenyOfDegree_projectionHom).
- **The tree of SL₂ over a local field** ([`LatticeClass.gTree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Standard.html#TauCeti.LatticeClass.gTree)): homothety classes of lattices in K², as a tree acted on through a map to SL₂(K).

### Roadmap coverage

Layers 0, 1, 3, 5, 7, 8 and 15 are partial; the others are untouched.

- **Layer 0** has §0.2's freeness criterion and the principal-inertia criterion. §0.1, the completion comparison and the pseudo-reflection form on m/m² were not found in the tree.
- **Layer 1** has §§1.1, 1.3 and 1.4a, most of §1.2, and the formula and change of level for the Weil pairing.
- **Layer 3** has §3.8, the Γ₁(N) part of §3.14 and the pointwise change of marking; no stacks.
- **Layer 5** has §5.6 except the criterion over K itself and the identification of the normalization with a coarse Y₀(m)_ℚ. §§5.1–5.5 and 5.7–5.22 are not begun.
- **Layer 7** has §§7.5–7.6 in analytic form. Not begun: §§7.1–7.4 and the rational realization on differentials.
- **Layer 8** has only an analytic piece of §8.2: [j(τ) and j(nτ) generate the modular functions on X₀(n) with coefficients in K](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/ArithmeticFunctionField.html#TauCeti.ModularForm.adjoin_jMeromorphicFunction_scaledJMeromorphicFunction_eq_coeffIntermediateField).
- **Layer 15** has §15.2 and §15.5. The congruence subgroup property, the modular Lyndon sequence and §§15.6–15.10 are open.

Layer 13 has only general degree-zero Picard pullback, and Layer 18 lacks Jacobi's Θ.

## The frontier

- **Principal-level Ihara modulo congruence classes (§15.6)**: the amalgam and the descent of agreeing characters are in place. The blocker is the congruence subgroup property of SL₂(ℤ[1/p]) (§15.3), which was not found in the tree.
- **The rational Hecke pairing (§7.5)**: realise β on regular differentials of X₀(N)_ℚ and compare it with the analytic pairing, which needs the integral curves of §5.2 and the GAGA comparison.
- **§5.6 over K itself**: a cyclic degree-m isogeny E → E′ over K should correspond to a K-rational cyclic subgroup scheme C with E/C ≅ E′. Cyclic quotients now exist; the factorization through the kernel remains.
- **The pseudo-reflection form of Serre's criterion (§0.2)**: what remains is the cotangent comparison, that (σa − a) is principal exactly when 1 − σ has rank at most one on m/m², and the completion comparison.
- **Finishing Layer 1 (§§1.2, 1.4, 1.5)**: periods by integration over H₁, agreement of holomorphic and algebraic morphisms, and the Weil pairing under isogenies and duals.
