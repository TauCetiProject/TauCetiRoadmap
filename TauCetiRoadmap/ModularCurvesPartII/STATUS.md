<!--tauceti-status:v1 {"roadmap":"ModularCurvesPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the étale-local quotient structure of DM stacks, and Serre's criterion for regular local rings (only the linear vector-space case exists)","state":"untouched"},{"id":"Layer 1","remaining":"periods by integration (§1.4), holomorphic homomorphisms as linear maps, dz pullback, and isogeny and level compatibility of the Weil pairing","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"integral level stacks, Tate n-gons, level-H structures, the marked torus family, and the full-level and Γ₀ open comparisons","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the integral coarse curves (§§5.1–5.5, 5.7–5.22), and in §5.6 the elliptic-curve criterion and the Y₀(m)_ℚ normalisation","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"modular Jacobians, the Pic⁰ norm with f_*f^* = [deg f], and Hecke operators; only general degree-zero Picard pullback exists","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the SL2 amalgam, congruence subgroup property, Lyndon sequence, congruence invariance and the Ihara theorems","state":"partial"},{"id":"Layer 16","state":"untouched"},{"id":"Layer 17","state":"untouched"},{"id":"Layer 18","remaining":"Jacobi's Θ and its analytic laws, the Jacobi line bundles on the universal curve, the integral sections Θ¹², Θ²⁴ and the torsion products F_r","state":"untouched"}],"readme_sha":"ae961388ffd1d172dfa431e17cfca3c176bbedace8f185d4b22c577dfb0cdc8d","roadmap":"ModularCurvesPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: ModularCurvesPartII

This file documents the status of the ModularCurvesPartII roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is in the tree: lattice uniformization, homotheties and the analytic Weil pairing. Over ℂ, §5.6's cyclic modular polynomial is done except for its criterion for elliptic curves and its normalisation statement. Single sections of Layers 3 and 15 are done. Nothing geometric over ℤ has begun, and none of the three headline theorems (integral X_H, the perfect Hecke pairing, Ihara's lemma) has been started.

### Named results

- **Complex uniformization**: for a lattice Λ, the Weierstrass point map gives [a biholomorphic group isomorphism ℂ/Λ ≅ E_Λ(ℂ)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Holomorphic.html#PeriodPair.weierstrassPointDiffeomorph). Conversely, [every complex elliptic curve is holomorphically ℂ modulo its period lattice](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Holomorphic.html#WeierstrassCurve.exists_continuousAddEquiv_periodLattice_contMDiff), and [isomorphic curves come from homothetic lattices](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/LatticeClassification.html#PeriodPair.exists_variableChange_smul_weierstrassCurve_eq_iff). This is the substance of §§1.1–1.2.
- **The analytic Weil pairing**: on ℤτ + ℤ the pairing of the division points of aτ + b and cτ + d is [a power of ζ_N with exponent given by the determinant](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Torsion/WeilPairing.html#UpperHalfPlane.weilPairing_periodPair), and the standard frame (τ/N, 1/N) pairs to ζ_N. The proof uses the σ-quotient [`weilPairingFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/WeilPairingFunction.html#PeriodPair.weilPairingFunction).
- **The function field of X₀(n)**: the meromorphic function field of the compactified X₀(n) is [isomorphic to that of the plane curve Φ_n = 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Compactified.html#TauCeti.ModularForm.modularPolynomialPlaneCompactifiedEquiv), with j(τ) and j(nτ) as coordinates. Φ_n is irreducible there, and [Kronecker's congruence](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Kronecker.html#TauCeti.ModularForm.modularPolynomial_map_zmod) holds modulo p.
- **Open uniformization of Y₁(N)**: for N ≥ 4, z ↦ (E_z, 1/N) gives [a homeomorphism Γ₁(N)\ℍ ≅ Y₁(N)(ℂ)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/YOne/Homeomorph.html#TauCeti.gamma1QuotientHomeomorphYOnePoints), the point-level part of §3.14.
- **Vanishing of congruence classes at principal level**: if multiplication by 6N is injective on A, [the congruence classes in H¹(Γ(N), A) are zero](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/CongruenceClasses/Principal.html#CongruenceSubgroup.congruenceClassesH1_Gamma_eq_bot).

### Notable definitions and infrastructure

- **The modular polynomial** ([`modularPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Basic.html#TauCeti.ModularForm.modularPolynomial)): Φ_n ∈ ℤ[X][Y], characterised by specialising X to j(τ). For n > 1 it is symmetric with bidegree (ψ(n), ψ(n)).
- **Scalar maps of lattice curves** ([`scalarPointHom`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/ScalarMap.html#PeriodPair.scalarPointHom)): for αΛ ⊆ Λ′, the induced homomorphism E_Λ(ℂ) → E_Λ′(ℂ). Its [kernel has [Λ′ : αΛ] elements](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/ScalarMap.html#PeriodPair.natCard_ker_scalarPointHom). This is most of §1.3, and the bridge from lattices to isogenies that §5.6's criterion needs.
- **Degree-zero Picard pullback** ([`relativePicardDegreeZeroRepresentedPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Fppf/Pullback.html#TauCeti.AlgebraicGeometry.relativePicardDegreeZeroRepresentedPullback)): when both degree-zero Picard sheaves are represented, pullback is a homomorphism of the representing group schemes. It is the general form of §13.1's `jacobianPull`.

### Roadmap coverage

Layers 1, 3, 5 and 15 are partial.

- **Layer 1** has §§1.1 and 1.4a. §1.2 lacks the description of every holomorphic homomorphism by a linear map and the agreement of algebraic and analytic morphisms. §1.3 lacks the pullback of dz. §1.4, periods by integration with dx/(2y) ↦ dz, is not found. §1.5 has its formula but not its compatibility with isogenies and change of level.
- **Layer 3** has §3.8 and the Γ₁(N) part of §3.14. The full-level and Γ₀ comparisons, the marked torus family and every stack-theoretic section are open.
- **Layer 5** has §5.6 except the elliptic-curve criterion and the normalisation of Y₀(m)_ℚ.
- **Layer 15** has §15.5. The amalgam, the congruence subgroup property of SL₂(ℤ[1/p]), the Lyndon sequence and the Ihara theorems are open.

Layers 0, 2, 4, 6–14 and 16–18 have no target proved. Layer 18 (Jacobi forms on the universal curve) is new to the README. Its analytic suppliers, θ₁ and the theta product, exist, but Jacobi's Θ = iθ₁(πz)/η has not been defined.

## The frontier

- **The elliptic-curve criterion for Φ_m (§5.6)**: the criterion over ℍ is proved, and the uniformization it was waiting for is now in the tree. What remains is to match cyclic m-isogenies of E_Λ with primitive lattice inclusions, using the scalar maps, and to pass from ℂ to any field of characteristic zero.
- **Finishing Layer 1 (§§1.4, 1.5)**: periods of an invariant differential by integration over H₁, and the compatibility of the Weil-pairing formula with homotheties, isogenies, duals and change of level.
- **Jacobi's theta function (§18.2, item 1)**: θ₁'s lattice, inversion and derivative laws and η's transformation laws are all in the tree, so the analytic laws of Θ are within reach. The integral sections Θ¹² and Θ²⁴ need the stack 𝒴 and §18.1's line bundles.
- **Normalisation of Y₀(m)_ℚ (§§5.6, 8.2)**: the plane curve, its primality and its function field are in place. Still missing are the algebraic curve X₀(m)_ℚ, which comes from §5.2, and the formal q-expansion field of §8.2.
- **Jacobian norm (§13.1)**: pullback exists in general form. The line-bundle norm on Pic⁰, the identity f_*f^* = [deg f] and modular curves over ℤ[1/N] are still missing.
