<!--tauceti-status:v1 {"roadmap":"ModularCurvesPartII","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 étale-local quotient structure of DM stacks; in §0.2 the completion comparison B̂ = (Â)^G","state":"partial"},{"id":"Layer 1","remaining":"period homomorphism on H₁ (§1.4), holomorphic vs algebraic morphisms (§1.2), Weil pairing under isogenies and duals (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"integral level stacks, Tate n-gons, level-H structures, the marked torus family, and §3.14 as analytic isomorphisms","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the integral coarse curves (§§5.1–5.5, 5.7–5.22); in §5.6 the criterion over K and normalization as the coarse Y₀(m)_ℚ","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§§7.1–7.4 and the rational realization of the Hecke pairing on differentials of X₀(N)_ℚ","state":"partial"},{"id":"Layer 8","remaining":"qExpansionField over arbitrary K, the function field of the algebraic X₀(N)_K, Galois, degeneracy and Fricke actions; §§8.1, 8.3–8.8","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"modular Jacobians, the Pic⁰ norm with f_*f^* = [deg f], and Hecke operators; only general degree-zero Picard pullback exists","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"congruence subgroup property of SL₂(ℤ[1/p]), double-coset equivariance of the Lyndon sequence, and §§15.6–15.10","state":"partial"},{"id":"Layer 16","state":"untouched"},{"id":"Layer 17","state":"untouched"},{"id":"Layer 18","remaining":"the Jacobi line bundles of §18.1, the integral sections Θ¹² and Θ²⁴ on the universal curve, and the torsion products F_r of §18.3","state":"partial"}],"readme_sha":"ae961388ffd1d172dfa431e17cfca3c176bbedace8f185d4b22c577dfb0cdc8d","roadmap":"ModularCurvesPartII","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: ModularCurvesPartII

This file documents the status of the ModularCurvesPartII roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's regular-invariants criterion is proved, Layer 1 is mostly in the tree, and the analytic laws of Jacobi's Θ have landed. Two headline theorems have pieces in place. The perfect Hecke pairing is proved over ℂ and over subfields but not on differentials of X₀(N)_ℚ. Ihara's lemma has the principal-level amalgam and its Lyndon sequence but not the congruence subgroup property. Nothing integral has begun: no level stacks, no X_H over ℤ, no modular Jacobians.

### Named results

- **Serre's pseudo-reflection criterion**: for a finite group of invertible order acting on a regular local ring, trivially on the residue field, the invariants [are regular exactly when pseudo-reflections generate the image of the group in GL(m/m²)](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Invariant.html#TauCeti.FixedPoints.isRegularLocalRing_subring_iff_pseudoreflectionSubgroup_sup_ker_eq_top).
- **Perfection of the full Hecke pairing**: (T, f) ↦ a₁(Tf) is [a perfect pairing between the full Hecke algebra, bad-prime operators included, and S_k(N, χ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Pairing.html#TauCeti.isPerfPair_firstCoefficientHeckePairing). It is also [perfect over a subfield K](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Integral/Hecke/Pairing.html#TauCeti.CuspForm.isPerfPair_firstCoefficientHeckePairingDefinedOver).
- **The elliptic-curve criterion for the modular polynomial**: over a field of characteristic zero, [Φ_n(j(E), j(E′)) = 0 exactly when there is a cyclic degree-n isogeny between the curves over an algebraic closure](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/CyclicIsogeny.html#TauCeti.ModularForm.aevalAeval_modularPolynomial_eq_zero_iff_exists_isogeny_baseChange).
- **The principal-level amalgam and its Lyndon sequence**: [Γ_N(ℤ[1/p]) ≅ Γ(N) ∗_{Γ(N)∩Γ₀(p)} A⁻¹Γ(N)A](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Amalgam.html#TauCeti.gammaAwayAmalgamEquiv) for p ∤ N. Classes in Hⁿ(Γ(N), M) that agree on the edge group [descend to Γ_N(ℤ[1/p])](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/LyndonSequence.html#Rep.exists_map_gammaAwayVertexHom_eq_iff).
- **The moduli bijection for Γ(N)**: z ↦ (E_z, z/N, 1/N) gives [a bijection from Γ(N)\ℍ to complex elliptic curves with a frame of Weil pairing ζ_N](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/FullLevel/Moduli.html#TauCeti.gammaQuotientEquivWeilPairingEq). Γ₁(N) and Γ₀(N) have analogues.

### Notable definitions and infrastructure

- **Jacobi's theta function** ([`normalizedJacobiTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Normalized/Basic.html#TauCeti.normalizedJacobiTheta)): Θ = iθ₁(πz|τ)/η(τ), with its elliptic and modular laws, its zeros, and the integral q-expansion of Θ¹².
- **The modular polynomial** ([`modularPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Basic.html#TauCeti.ModularForm.modularPolynomial)): Φ_n ∈ ℤ[X][Y]. Over ℚ its normalization is [the spectrum of the rational modular functions on X₀(n) with no poles on ℍ](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Rational/AnalyticNormalization.html#TauCeti.ModularForm.rationalModularPolynomialOverNormalizationIso), an analytic stand-in for Y₀(n)_ℚ.
- **Quotients by subgroup schemes** ([`SubgroupQuotient.toAbelianScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/SubgroupQuotient/AbelianScheme.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.toAbelianScheme)): the quotient of an elliptic curve by a finite locally free subgroup scheme is an abelian scheme.

### Roadmap coverage

Layers 0, 1, 3, 5, 7, 8, 15 and 18 are partial; Layers 2, 4, 6, 9–14, 16 and 17 are untouched.

- **Layer 0**: §0.2 is done except the completion comparison B̂ = (Â)^G. §0.1 was not found.
- **Layer 1**: §§1.1, 1.3 and 1.4a are done, and so is most of §1.2. §1.5 is done except compatibility with isogenies and duals. For §1.4, the invariant differential pulls back to dz along the exponential, but the period homomorphism on H₁(E^an, ℤ) was not found.
- **Layer 3**: §3.8 is in place, as are the pointwise change of marking and the point-level comparisons of §3.14 for Γ(N), Γ₁(N) and Γ₀(N). There are no stacks, no marked torus family and no analytic isomorphisms.
- **Layer 5**: §5.6 is done except the criterion over K itself and the identification of the normalization with a coarse Y₀(m)_ℚ.
- **Layers 7 and 8**: §§7.5–7.6 hold in analytic form, and §8.2 holds for modular functions over ℂ.
- **Layer 15**: §§15.2 and 15.5 are done. §15.4 is done except equivariance under double-coset maps. The congruence subgroup property and §§15.6–15.10 are open.
- **Layer 18**: §18.2's analytic laws and expansions are done. §18.1, the integral sections Θ¹² and Θ²⁴, and §18.3 are not begun.

## The frontier

- **Congruence subgroup property of SL₂(ℤ[1/p]) (§15.3)**: The congruence kernel of SL(n, A) is defined, with [the criterion that its triviality is the congruence subgroup property](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Congruence/Kernel.html#TauCeti.SpecialLinearGroup.congruenceKernel_eq_bot_iff). Serre's Mennicke-symbol computation for S = {∞, p} remains.
- **Jacobi line bundles (§18.1)**: build 𝒥_{k,m} from the Poincaré bundle on the universal curve and its trivialization on ℍ × ℂ. Θ's analytic laws are ready; Θ¹² then becomes an integral section.
- **§5.6 over K**: show that a cyclic degree-m isogeny E → E′ over K corresponds to a K-rational cyclic subgroup scheme C with E/C ≅ E′. The universal property of quotients by subgroup schemes is in the tree, but the equivalence was not found.
- **Analytic §3.14**: upgrade the point bijections to isomorphisms of analytic curves. This needs the marked torus family of §3.13 and the algebraic level curves.
- **The rational Hecke pairing (§7.5)**: realise the pairing on regular differentials of X₀(N)_ℚ and compare it with the analytic one. This waits on the integral curves of §5.2 and the GAGA comparison.
