<!--tauceti-status:v1 {"roadmap":"HyperellipticCurves","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weighted-projective model, char-2 and scheme smoothness, function field and genus, IsSmooth ↔ IsElliptic, points at infinity and Weierstrass points","state":"partial"},{"id":"Layer 1","remaining":"scheme isomorphism for the action, completed square, isomorphisms are coordinate changes (1.3), automorphism groups (1.4), twists (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"a7d2ddc4c792bbe2e537d21854ec0e9fae26c17cc0fcc836b3f168452161c639","roadmap":"HyperellipticCurves","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: HyperellipticCurves

This file documents the status of the HyperellipticCurves roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of equations is in place. That covers models, the integral discriminant, the coordinate-change group with its transformation law, the algebraic smoothness criterion away from characteristic 2, and most of the genus-1 bridge to Mathlib's Weierstrass curves. The geometry has not begun: there is no weighted-projective curve, no function field and no genus. Genus-2 invariants, minimal models, cluster pictures and Jacobians are all untouched.

### Named results

- **Integrality of the model discriminant**: for the universal model of genus `g`, the degree-`2g + 2` discriminant of `4f + h²` is `2^{4(g+1)}` times an integer polynomial. It gives a division-free discriminant valid in characteristic 2 ([`two_pow_mul_universalΔ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.two_pow_mul_universalΔ)).
- **The transformation law of the discriminant**: a change of coordinates `(M, e, t)` multiplies `Δ` by `e^{-4(2g+1)} det(M)^{(2g+1)(2g+2)}` in every characteristic ([`CoordChange.Δ_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange.Δ_smul)).
- **The smoothness criterion away from characteristic 2**: over a field with `2 ≠ 0`, a model is smooth exactly when `4f + h²` is separable of degree at least `2g + 1`, which means it has `2g + 2` distinct roots on `ℙ¹` ([`Model.isSmooth_iff_separable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Smooth.html#TauCeti.HyperellipticCurve.Model.isSmooth_iff_separable)). It rests on a [separability criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/FormDiscriminant.html#Polynomial.formDiscr_ne_zero_iff) for binary forms with nonzero discriminant.
- **Smoothness is fibrewise smoothness**: over any ring, a model is smooth exactly when its reduction to the residue field at every prime is smooth ([`Model.isSmooth_iff_forall_isSmooth_map_residueField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Smooth.html#TauCeti.HyperellipticCurve.Model.isSmooth_iff_forall_isSmooth_map_residueField)).
- **The genus-1 discriminant agrees with Mathlib's**: the model of a Weierstrass curve has discriminant `WeierstrassCurve.Δ` in every characteristic ([`Model.Δ_ofWeierstrass`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/WeierstrassCurve.html#TauCeti.HyperellipticCurve.Model.Δ_ofWeierstrass)).

### Notable definitions and infrastructure

- **Weierstrass models over a ring** ([`HyperellipticCurve.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model)). There is a [universal model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model.universal) over `ℤ[f_i, h_j]`, so an identity of integer polynomials in the coefficients can be proved once and then specialised.
- **The coordinate-change group** ([`HyperellipticCurve.CoordChange`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange)). It acts on models and preserves [smoothness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Smooth.html#TauCeti.HyperellipticCurve.Model.IsSmooth). It contains the hyperelliptic involution as `(1, −1, −h)`.
- **The genus-1 embedding** ([`Model.ofWeierstrass`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/WeierstrassCurve.html#TauCeti.HyperellipticCurve.Model.ofWeierstrass), with [`CoordChange.ofVariableChange`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/WeierstrassCurve.html#TauCeti.HyperellipticCurve.CoordChange.ofVariableChange)). Weierstrass curves become genus-one models, Mathlib's variable changes become coordinate changes, and the two actions agree.

### Roadmap coverage

**Layer 0 is partial.** Milestone 0.1, the binary-form discriminant, is done. From 0.2 the model, its Weierstrass form and base change are there, but the weighted-projective scheme is not. From 0.3 the integral discriminant, `IsSmooth`, the field criterion `Δ ≠ 0`, the odd-characteristic separability criterion and fibrewise smoothness are there. Still missing from 0.3 are the characteristic-2 criterion, smoothness of the scheme and geometric integrality. Milestone 0.4 (function field and genus) is untouched. Milestone 0.5 has the embedding and its inverse, agreement of the discriminants, and the intertwining of variable changes. It still needs `IsSmooth ↔ IsElliptic`, and it has not been established that the embedding is a group homomorphism. Milestone 0.6 has affine points and the involution only. **Layer 1 is partial.** Milestone 1.1 is done. From 1.2 the action, the transformation law and the invariance of smoothness are there, but the isomorphism of schemes and the completed-square statements are not. Milestones 1.3–1.5 are untouched. **Layers 2–5 are untouched.**

## The frontier

- **Close the genus-1 bridge (0.5)**: prove `IsSmooth (ofWeierstrass W) ↔ W.IsElliptic`, and show that the embedding of variable changes is a group homomorphism. The discriminant identity and the intertwining are already proved.
- **Completing the square (1.2)**: when 2 is a unit, `y² = 4f + h²` is `(1, 1/2, −h/2) • W`, with discriminant `2^{4(2g+1)} Δ(W)`, so the simplified model is never minimal at 2.
- **Quadratic twists (1.5, algebraic part)**: the model `(D f − n h², t h)` and the formula `Δ = D^{2(2g+1)} Δ(W)`. This should follow from the Weierstrass-form identity and the homogeneity already proved.
- **The weighted-projective model (0.2, 0.3, 0.6)**: the closed subscheme of `ℙ(1, g+1, 1)` and its points at infinity, then the scheme-level and characteristic-2 smoothness criteria and the Weierstrass points. This needs weighted `Proj` and the curve vocabulary of JacobianChallenge Layer A.
- **Function field and genus (0.4)**: irreducibility of the equation, exact constants and `genus = g`. This is the gateway to 1.3, which shows that isomorphisms are coordinate changes. It depends on AlgebraicCurves Layers 10 and 12.
