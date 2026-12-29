<!--tauceti-status:v1 {"roadmap":"HyperellipticCurves","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weighted-projective model, char-2 smoothness and genus, regular proper model comparison, IsSmooth ↔ IsElliptic, points at infinity and Weierstrass points","state":"partial"},{"id":"Layer 1","remaining":"scheme isomorphism for the action, isomorphisms are coordinate changes (1.3), automorphism groups (1.4), Galois descent of twists (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything but an h = 0 point count over finite fields: 2-torsion, descent, Euler factors tied to models, local solvability, conductor, L-function","state":"partial"}],"readme_sha":"a3f1cd0b899b946091c54d895a632307596670c8cd4fc3dfbd42a30cf563027a","roadmap":"HyperellipticCurves","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: HyperellipticCurves

This file documents the status of the HyperellipticCurves roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of equations is in place, and away from characteristic 2 so is the function field. That covers models, the integral discriminant, the coordinate-change group with completing the square, the odd-characteristic smoothness criterion, quadratic twists, most of the genus-1 bridge, and the function field with its genus. There is no weighted-projective curve yet. Genus-2 invariants, minimal models and cluster pictures are untouched, and the Jacobian layer has only an equation-level point count.

### Named results

- **The genus of a smooth model** — over a field with `2 ≠ 0`, the [function field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FunctionField.html#TauCeti.HyperellipticCurve.Model.FunctionField) `k(x)[Y]/(Y² + hY − f)` of a smooth model of genus `g` has exact constants and genus `g`, and for `g ≥ 2` it is hyperelliptic ([`Model.genus_functionField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FunctionField.html#TauCeti.HyperellipticCurve.Model.genus_functionField)).
- **Integrality of the model discriminant** — for the universal model, the binary-form discriminant of `4f + h²`, of degree `2g + 2`, is `2^{4(g+1)}` times an integer polynomial. This gives a division-free `Δ` that also works in characteristic 2 ([`two_pow_mul_universalΔ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.two_pow_mul_universalΔ)).
- **The transformation law of the discriminant** — in every characteristic, a change of coordinates `(M, e, t)` multiplies `Δ` by `e^{-4(2g+1)} det(M)^{(2g+1)(2g+2)}` ([`CoordChange.Δ_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange.Δ_smul)).
- **The smoothness criterion away from characteristic 2** — a model is smooth exactly when `4f + h²` is separable of degree at least `2g + 1` ([`Model.isSmooth_iff_separable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Smooth.html#TauCeti.HyperellipticCurve.Model.isSmooth_iff_separable)).
- **Completing the square is not integral at 2** — the completed square `y² = 4f + h²` has discriminant `2^{4(2g+1)} Δ`. So, when `Δ` is not a zero divisor, a change of coordinates reaches it exactly when 2 is a unit ([`Model.exists_smul_eq_completeSquare_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CompleteSquare.html#TauCeti.HyperellipticCurve.Model.exists_smul_eq_completeSquare_iff)).

### Notable definitions and infrastructure

- **Weierstrass models over a ring** ([`HyperellipticCurve.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model)). Its [universal model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model.universal) lets coefficient identities be proved once over `ℤ` and then specialised.
- **The coordinate-change group** ([`HyperellipticCurve.CoordChange`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange)). It acts on models, preserves smoothness and contains the hyperelliptic involution.
- **The quadratic twist** ([`Model.quadraticTwist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/QuadraticTwist.html#TauCeti.HyperellipticCurve.Model.quadraticTwist)) by `R[T]/(T² − tT + n)`, defined uniformly over any ring. It has discriminant `D^{2(2g+1)} Δ`, is isomorphic to the original model over the quadratic algebra, and matches the genus-1 twists of Weierstrass curves.

### Roadmap coverage

**Layer 0 is partial.**
- 0.1 is done.
- 0.2 has the model, its Weierstrass form and base change, but not the weighted-projective scheme.
- 0.3 lacks the characteristic-2 criterion, smoothness of the scheme and geometric integrality.
- 0.4 is done away from characteristic 2: irreducibility, degree 2, exact constants, genus `g` and the hyperelliptic predicate. It lacks characteristic 2, the comparison with the regular proper model and the converse.
- 0.5 lacks `IsSmooth ↔ IsElliptic` and the statement that the embedding of variable changes is a homomorphism.
- 0.6 has affine points, the involution and the [`2g + 2` branch places](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FunctionField.html#TauCeti.HyperellipticCurve.Model.card_branchPlaces_functionField) over an algebraically closed field of odd characteristic. It lacks points at infinity and Weierstrass points as fixed points of the involution.

**Layer 1 is partial.**
- 1.1 is done.
- 1.2 now lacks only the scheme isomorphism.
- 1.3 and 1.4 are untouched.
- 1.5 has its algebraic part, not Galois descent or the classification of twists.

**Layers 2–4 are untouched.**

**Layer 5 is partial only in a thin sense.** The tree has a [point count](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.hyperellipticPointCount) for `y² = F(x, z)` over finite fields, through the quadratic character in odd characteristic. That is the `h = 0` piece of 5.3. It is not tied to `Model`, and no milestone of the layer is complete.

## The frontier

- **Close the genus-1 bridge (0.5)**: prove `IsSmooth (ofWeierstrass W) ↔ W.IsElliptic` and show that the embedding of variable changes is a group homomorphism.
- **The function field in characteristic 2 (0.4)**: irreducibility and `genus = g` through the Artin–Schreier model. The [genus of `y² + y = u` over `k(x)`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Hyperelliptic/ArtinSchreier.html#TauCeti.two_mul_genus_add_two_eq_sum_of_sq_sub_self_eq) is already in the tree.
- **Isomorphisms are changes of coordinates (1.3)**: for `g ≥ 2`, every isomorphism of function fields comes from some `C ∈ 𝒢_g(k)`. The odd-characteristic function field, the [uniqueness of the degree-2 rational subfield](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Hyperelliptic/RationalSubfield.html#TauCeti.adjoin_eq_adjoin_of_finrank_adjoin_eq_two) and `PGL₂(k) ≅ Aut(k(X)/k)` are all available.
- **The weighted-projective model (0.2, 0.3, 0.6, 1.2)**: the closed subscheme of `ℙ(1, g+1, 1)`, its points at infinity, scheme-level and characteristic-2 smoothness, Weierstrass points, and the scheme isomorphism induced by a change of coordinates. It needs weighted `Proj` and JacobianChallenge Layer A.
- **Twists as Galois descent (1.5)**: show that the quadratic twist is the twist by the cocycle `σ ↦ ι^{[σθ ≠ θ]}`, then classify twists by `H¹(k, Aut)`. This needs 1.3 and 1.4.
