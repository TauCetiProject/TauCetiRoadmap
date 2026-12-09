<!--tauceti-status:v1 {"roadmap":"ComplexTori","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone 1","state":"done"},{"id":"Milestone 2","state":"done"},{"id":"Milestone 3","state":"done"},{"id":"Milestone 4","remaining":"naturality of the connecting map under base change in a varying family","state":"partial"},{"id":"Milestone 5","remaining":"normal bundle as the line bundle of the character zeta, triviality of its m-th power, canonical characters and adjunction","state":"partial"},{"id":"Milestone 6","remaining":"lambda mod m-Lambda versus b(0) comparison, regluing into the ambient manifold, independence of choices, induced pi_1 and H_1 maps","state":"partial"}],"readme_sha":"d7e799f621ed02aa92b391170c4f5be8e00933428cabd37845963e944c215d39","roadmap":"ComplexTori","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ComplexTori

This file documents the status of the ComplexTori roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Fixed complex tori, holomorphic families from varying periods, and equivariant descent with its monodromy are done. The cyclic affine algebra is done apart from base change in families. Multiple fibres stop at a pointwise normal character, short of line bundles. Logarithmic transforms have a biholomorphic gauge but no regluing.

### Named results

- **Homology of a complex torus** — for a full lattice `L`, the integral homology of `E/L` is the exterior algebra on `L`, naturally in maps induced by lattice-preserving linear maps ([`orbitRelQuotientHomologyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Torus/ZLattice.html#Submodule.orbitRelQuotientHomologyEquiv)).
- **Non-isotriviality of a varying elliptic family** — for a nonconstant holomorphic `τ`, the family `ℂ/(ℤτ(y) + ℤ)` has no biholomorphism over the base onto a product with one fixed elliptic curve, so the smooth trivialization cannot be made holomorphic in general ([`exists_fst_ne_torusFamilyProjection_periodPair`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/NonIsotrivial.html#TauCeti.exists_fst_ne_torusFamilyProjection_periodPair)).
- **Monodromy of a descended family of tori** — for a free, properly discontinuous action on the base and an affine cocycle on the family, a loop whose lift runs from `y₀` to `g·y₀` acts on the canonical marking as `ρ(g⁻¹)` ([`torusFamilyMarking_loopClass_of_orbitRelQuotient_homotopy`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Torus/Family/Descent.html#TauCeti.torusFamilyMarking_loopClass_of_orbitRelQuotient_homotopy)). On `Hₙ` it acts as the `n`-th exterior power of that map.
- **Multiplicity of the central fibre** — for a free cyclic affine action over the rotated disc, the quotient map `t = z^m` reads as `u^m` in every chart, so the central fibre has multiplicity exactly `m` ([`analyticOrderAt_torusFamilyAffineQuotientLift_rootsOfUnityBall`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/RotatedDisc.html#TauCeti.analyticOrderAt_torusFamilyAffineQuotientLift_rootsOfUnityBall)).
- **The logarithmic gauge is a biholomorphism** — for normalized pure-translation data, `[[z, e]] ↦ [z^m, e − (log z/2πi)Π(z^m)λ]` identifies the punctured cyclic quotient with the punctured family over the punctured disc, biholomorphically for holomorphic periods ([`torusFamilyLogGaugeDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/LogGauge/Diffeomorph.html#TauCeti.torusFamilyLogGaugeDiffeomorph)).

### Notable definitions and infrastructure

- **The manifold structure on a torus family** ([`isManifold_torusFamily`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/Manifold.html#TauCeti.isManifold_torusFamily)) puts the quotient atlas on `(Y × E)/Λ`. With it, the orbit map is a covering and a local biholomorphism, the projection is a holomorphic submersion and a Hurewicz fibration, and the fibres carry markings `Hₙ(T_y) ≅ ⋀ⁿΛ`.
- **The affine action on a torus family** ([`torusFamilyAffineMulAction`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/AffineAction.html#TauCeti.torusFamilyAffineMulAction)) takes a linear cocycle and torus-valued translation sections. Its freeness is decided fibrewise at base stabilizers by the fixed-point criterion for affine maps, so it handles elliptic base points.
- **Descent of trivializations to orbit spaces** ([`Bundle.Trivialization.orbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/OrbitRelQuotient.html#Bundle.Trivialization.orbitRelQuotient)) carries a trivialization of an equivariant map through free quotients, preserving `C^n` regularity. It makes the descended family [smoothly locally trivial](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Family/Descent.html#TauCeti.exists_trivialization_torusFamilyAffineProjection_orbitRelQuotientMap) with fibre `ℝ^d/ℤ^d`.

### Roadmap coverage

Milestones 1, 2 and 3 are done. Milestone 3 now includes the smooth local trivializations of the descended family, its monodromy in every degree, and the reversal law. Milestone 4 is done except naturality of the connecting map `δ` under base change in a varying family. Milestone 5 has items 5.1–5.3: freeness, the quotient and its submersion off zero, the central fibre and its multiplicity `m`. Of 5.4 there is only the normal character on normal spaces, as multiplication by `g`. The normal line bundle, triviality of `N^⊗m`, and all of 5.5 (canonical characters and adjunction) remain. Milestone 6 has the covering identification (6.1), most of the cyclic normalization (6.2), and the downstairs gauge (6.3). The comparison of `λ mod mΛ` with the class of `b(0)` is not established here, and regluing, independence of choices and the `π₁`/`H₁` computations (6.4–6.6) have not started.

## The frontier

- **Regluing.** Glue the cyclic quotient into the ambient manifold through the inverse gauge, and identify the regluing map on smooth collars. The gauge is now ready. This waits on the open-gluing API of ComplexManifolds Milestones 5–6 and on GeometricTopology §§1.1 and 1.3.
- **Normal and canonical characters as line bundles.** Promote the pointwise normal character to an identification of `N_{F/Q}` with the line bundle of `ζ`. Then prove `N^⊗m` trivial, identify `K_F` and `K_Q|_F`, and prove adjunction. This needs ComplexManifolds Milestones 7.4–7.6.
- **The invariant `λ mod mΛ`.** Match it with `b(0) ∈ T_0[m]` under the snake isomorphism and with its class in `H¹(C_m, T_0)`, and compare normalizations for different lifts. This finishes §6.2 and is what §§6.5–6.6 read the twist from.
- **Family base change for the connecting class.** This is the last piece of Milestone 4: fibrewise comparisons of `H¹(C_m, T_y)` and `H²(C_m, Λ)` along a pullback, with `δ` commuting with them.
- **Fundamental group of the transform.** Show that `π₁(Q) = Λ + ℤ·λ/m` and that the meridian maps to `λ/m`. This comes after regluing and the `λ` comparison.
