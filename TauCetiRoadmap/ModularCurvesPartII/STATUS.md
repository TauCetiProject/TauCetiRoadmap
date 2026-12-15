<!--tauceti-status:v1 {"roadmap":"ModularCurvesPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the étale-local quotient structure of DM stacks, and Serre's criterion for regular local rings (only the linear vector-space case exists)","state":"untouched"},{"id":"Layer 1","remaining":"the lattice Weierstrass model, pointed uniformization, homotheties, periods and the analytic Weil-pairing comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"all stack-theoretic sections: integral level stacks, Tate n-gons, level-H structures and the open analytic comparison","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the integral coarse curves (§§5.1–5.5, 5.7–5.22), and in §5.6 the elliptic-curve criterion and the Y₀(m)_ℚ normalisation","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","remaining":"modular Jacobians, the Pic⁰ norm with f_*f^* = [deg f], and Hecke operators; only general degree-zero Picard pullback exists","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","remaining":"the SL2 amalgam, congruence subgroup property, Lyndon sequence, congruence invariance and the Ihara theorems","state":"partial"},{"id":"Layer 16","state":"untouched"},{"id":"Layer 17","state":"untouched"}],"readme_sha":"06db4f2e503c9bf3de89929b9878f28d0e581016217089ecf1ac491944016132","roadmap":"ModularCurvesPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: ModularCurvesPartII

This file documents the status of the ModularCurvesPartII roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over ℂ, the cyclic modular polynomial of §5.6 is done: it is irreducible and symmetric with the right bidegree, and its plane curve has the function field of X₀(n). Its elliptic-curve criterion and the algebraic normalisation statement are still open. Single sections of Layers 1, 3 and 15 are done, and general Picard pullback in degree zero now exists for Layer 13 to specialise. Nothing geometric over ℤ has begun. None of the three headline theorems (integral X_H, the perfect Hecke pairing, Ihara's lemma) has started.

### Named results

- **The function field of X₀(n)**: the meromorphic function field of the compactified X₀(n) is isomorphic to the function field of the plane curve Φ_n = 0, with coordinates j(τ) and j(nτ) ([`modularPolynomialPlaneCompactifiedEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Compactified.html#TauCeti.ModularForm.modularPolynomialPlaneCompactifiedEquiv)). This is the analytic form of ℂ(X₀(m)) = ℂ(j, j′). The roadmap's statement over ℚ needs the algebraic curve.
- **Irreducibility of the modular polynomial**: Φ_n is the minimal polynomial of j(nτ) over ℂ(j) ([`modularPolynomialOverJ_eq_minpoly`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/FunctionField.html#TauCeti.ModularForm.modularPolynomialOverJ_eq_minpoly)), and over any subring of ℂ it [cuts out a prime ideal](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Basic.html#TauCeti.ModularForm.instIsPrimePolynomialModularPolynomialPlaneIdeal).
- **Kronecker's congruence**: for a prime p, Φ_p reduces modulo p to the product of the equations of the Frobenius graph and its transpose ([`modularPolynomial_map_zmod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Kronecker.html#TauCeti.ModularForm.modularPolynomial_map_zmod)).
- **Legendre's relation**: for a positively oriented period basis, η(ω₁)ω₂ − η(ω₂)ω₁ = 2πi ([`PeriodPair.quasiPeriod_legendre`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Legendre.html#PeriodPair.quasiPeriod_legendre)). With the quasi-periodicity of σ, this is what the Weil-pairing computation of §1.5 needs.
- **Vanishing of congruence classes at principal level**: if multiplication by 6N is injective on A, the congruence classes in H¹(Γ(N), A) are zero ([`CongruenceSubgroup.congruenceClassesH1_Gamma_eq_bot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/CongruenceClasses/Principal.html#CongruenceSubgroup.congruenceClassesH1_Gamma_eq_bot)).

### Notable definitions and infrastructure

- **The modular polynomial** ([`modularPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Basic.html#TauCeti.ModularForm.modularPolynomial)): Φ_n ∈ ℤ[X][Y] is characterised by its specialisation at X = j(τ). For n > 1 it is monic and [symmetric](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Symmetry.html#TauCeti.ModularForm.swap_modularPolynomial). These are the inputs §9.8 needs to extend the Fricke involution over ℤ. Its [plane curve](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/ModularPolynomial/Plane/Basic.html#TauCeti.ModularForm.modularPolynomialPlane) is the object whose normalisation §5.6 identifies with Y₀(m).
- **Congruence classes** ([`CongruenceSubgroup.congruenceClasses`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/CongruenceClasses/Basic.html#CongruenceSubgroup.congruenceClasses)): the characters vanishing on some Γ ∩ Γ(m), viewed as a subspace of H¹. Every Ihara kernel bound in Layer 15 is stated against this object.
- **Degree-zero Picard pullback** ([`relativePicardDegreeZeroRepresentedPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Fppf/Pullback.html#TauCeti.AlgebraicGeometry.relativePicardDegreeZeroRepresentedPullback)): when both degree-zero Picard sheaves are represented, pullback is a homomorphism of the representing group schemes. It is functorial and compatible with base change. It is the general form of §13.1's `jacobianPull`.

### Roadmap coverage

Layers 1, 3, 5 and 15 are partial.

- **Layer 1** has §1.4a (σ, quasi-periods, Legendre). The Weierstrass model, uniformization, homotheties, periods and the analytic Weil pairing (§§1.1–1.5) have nothing proved.
- **Layer 3** has §3.8, the finite group theory of level subgroups, and no stack-theoretic section.
- **Layer 5**: §5.6 is done except for the elliptic-curve criterion and the normalisation of Y₀(m)_ℚ. §§5.1–5.5 and 5.7–5.22 are untouched.
- **Layer 15** has §15.5. The amalgam, the congruence subgroup property and the Lyndon sequence wait on other roadmaps' Bruhat–Tits tree and strong approximation. The Ihara theorems and §15.9 are untouched.

Layers 0, 2, 4, 6–14, 16 and 17 have no target proved. Layer 13 has the general Picard pullback it will specialise, but no modular Jacobian, norm or Hecke operator.

## The frontier

- **The elliptic-curve criterion for Φ_m (§5.6)**: Φ_m(j(E), j(E′)) = 0 exactly when a cyclic m-isogeny exists over K̄. The criterion over ℍ is proved. Moving it to curves over ℂ needs Layer 1's uniformization, and the README's algebraic route needs §2.8 and §5.2.
- **Normalisation of Y₀(m)_ℚ and the rational function field (§§5.6, 8.2)**: the plane curve, its primality and its function field are in place. Still missing are the algebraic curve X₀(m)_ℚ, which comes from §5.2, and the formal q-expansion field of §8.2.
- **The analytic Weil-pairing comparison (§1.5)**: σ, η and Legendre are available, so the computation e_N(S,T) = exp((η(λ)μ − η(μ)λ)/N) is within reach. The full statement also needs §§1.2 and 1.4.
- **Serre's regularity criterion (§0.2)**: the linear case is in the tree. For a finite group acting linearly on a vector space, the quotient is [regular at the origin exactly when the group is generated by pseudoreflections](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/ShephardTodd.html#Representation.pseudoreflectionSubgroup_eq_top_iff_isRegularLocalRing). §0.2 asks for an arbitrary regular local ring, including mixed characteristic, and explicitly rules out reducing to polynomial invariants. That version is still open.
- **Jacobian norm and its degree identity (§13.1)**: pullback exists in general form. Still missing are the restriction of the line-bundle norm to Pic⁰, the identities f_*f^* = [deg f] and polarization duality, and the modular curves over ℤ[1/N] themselves, which come from §5.2.
