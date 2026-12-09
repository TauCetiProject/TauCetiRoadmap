<!--tauceti-status:v1 {"roadmap":"HyperellipticCurves","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weighted-projective model, smoothness criterion, function field and genus, genus-1 bridge, points at infinity and Weierstrass points","state":"partial"},{"id":"Layer 1","remaining":"scheme isomorphism for the action, isomorphisms are coordinate changes (1.3), automorphism groups (1.4), twists (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"0c17e93bba43f4656205efb44732d3cd407f5f197397864961a0e8fa4b563272","roadmap":"HyperellipticCurves","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HyperellipticCurves

This file documents the status of the HyperellipticCurves roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of equations is in place: models, the binary-form discriminant, the integral model discriminant, and the group of coordinate changes with its transformation law. Nothing geometric has landed yet, meaning no weighted-projective curve, smoothness criterion or function field. Genus-2 invariants, minimal models, cluster pictures and Jacobians have not begun.

### Named results

- **Integrality of the model discriminant** — for the universal model of genus `g`, the degree-`2g + 2` discriminant of the Weierstrass form `4f + h²` is `2^{4(g+1)}` times an integer polynomial. This gives a division-free discriminant that is valid in characteristic 2 ([`two_pow_mul_universalΔ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.two_pow_mul_universalΔ)).
- **The transformation law of the discriminant** — a change of coordinates `(M, e, t)` multiplies `Δ` by `e^{-4(2g+1)} det(M)^{(2g+1)(2g+2)}` in every characteristic, so having a unit discriminant is preserved ([`CoordChange.Δ_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange.Δ_smul)).
- **GL₂-covariance of the binary-form discriminant** — substituting a matrix `M` into a binary form of degree `n` multiplies its discriminant by `det(M)^{n(n−1)}` ([`Polynomial.formDiscr_homogSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Covariance.html#Polynomial.formDiscr_homogSubst)).
- **The root-product formula** — a binary form of exact degree `n` has discriminant `lc^{2n−2} ∏_{i<j}(rᵢ − rⱼ)²`. Companion degree-drop formulas cover a simple root at infinity (`lc² · discr`) and a multiple one (zero) ([`Polynomial.formDiscr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq_of_natDegree_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/FormDiscriminant.html#Polynomial.formDiscr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq_of_natDegree_eq)).
- **The Weierstrass form after a change of coordinates** — `4f' + h'²` of `γ • W` is `e⁻² · (4f + h²) ∘ M`, so the shear `t` drops out. This is the bridge from model invariants to binary-form invariants ([`CoordChange.weierstrassForm_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange.weierstrassForm_smul)).

### Notable definitions and infrastructure

- **Weierstrass models over a ring** ([`HyperellipticCurve.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model)). Each comes with base change and a [universal model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model.universal) over `ℤ[f_i, h_j]`. Any identity of integer polynomials in the coefficients can therefore be proved once, universally, and specialised.
- **The coordinate-change group** ([`HyperellipticCurve.CoordChange`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/CoordChange.html#TauCeti.HyperellipticCurve.CoordChange)). It acts on models, and its matrix part maps onto `GL₂` with the order of multiplication reversed. The scalar triples are central and act trivially, and the hyperelliptic involution is the element `(1, −1, −h)`. This is the object that isomorphisms, automorphism groups and minimal models will all be phrased through.
- **Division-free homogeneous substitution** ([`Polynomial.homogSubst`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Homogenize/Substitution.html#Polynomial.homogSubst)). It is proved to agree with Tau Ceti's `linearSubstRep` action on binary forms. Both the group law and the covariance statements rest on it.

### Roadmap coverage

**Layer 0 is partial.** Milestone 0.1, the binary-form discriminant, is done, including its comparison with `linearSubstRep`. From 0.2 the model, its Weierstrass form, coefficient maps and base change are there, but the weighted-projective scheme and its charts are not. From 0.3 the integral discriminant, its compatibility with ring maps and the `y² = f(x)` formula are there, but the smoothness criterion is not. Milestones 0.4 (function field and genus) and 0.5 (genus 1 as Mathlib's Weierstrass curve) are untouched. Milestone 0.6 has only affine points and the involution on them, with no points at infinity or Weierstrass points. **Layer 1 is partial.** Milestone 1.1, the group, is done. From 1.2 the action, its compatibility with ring maps and the transformation law are there. The isomorphism of projective curves and the completed-square statements are not established. Milestones 1.3–1.5 (isomorphisms, automorphism groups, twists) are untouched. **Layers 2–5 are untouched:** Igusa invariants, minimal models, cluster pictures and the Jacobian.

## The frontier

- **The genus-1 bridge (0.5)** — define `ofWeierstrass`, prove that its discriminant equals Mathlib's `WeierstrassCurve.Δ`, and embed `VariableChange` into the coordinate-change group. Everything this needs exists already.
- **Smoothness (0.3)** — define `IsSmooth` as a unit discriminant and prove the criterion over a field. In odd characteristic, `Δ ≠ 0` should be equivalent to `4f + h²` being separable of degree at least `2g + 1`. The characteristic-2 form and the scheme-level statement wait on the weighted-projective model.
- **Quadratic twists (1.5, algebraic part)** — the model `(D f − n h², t h)` and the formula `Δ = D^{2(2g+1)} Δ(W)`. This should follow from the Weierstrass form being `D · (4f + h²)` together with the homogeneity already proved.
- **The weighted-projective model and Weierstrass points (0.2, 0.6)** — the closed subscheme of `ℙ(1, g+1, 1)`, its points at infinity, and the fixed points of the involution. This needs weighted `Proj` and the JacobianChallenge Layer A curve vocabulary.
- **Function field and genus (0.4)** — irreducibility of the equation, exact constants and `genus = g`. This is the gateway to 1.3 (isomorphisms are coordinate changes). It depends on AlgebraicCurves Layers 10 and 12.
