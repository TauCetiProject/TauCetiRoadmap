<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityTotallyReal","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: rotations and quotient maps as curve morphisms, rotations on J^δ_m, H¹ transport (item 5); §§1.3–1.6 on H¹","state":"partial"},{"id":"Layer 2","remaining":"the 3–5 switch needs the fixed-pairing twist and level-15 connectedness; the seeds need Langlands–Tunnell and the Hilbert attachment","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.3 Hecke character and automorphic induction; §§4.1, 4.2, 4.4","state":"partial"}],"readme_sha":"5aaf6f22d2e075ed502b0bb7f9aa38fb82a52c35c2801d6f266eab39541b5e6f","roadmap":"EllipticCurveModularityTotallyReal","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: EllipticCurveModularityTotallyReal

This file documents the status of the EllipticCurveModularityTotallyReal roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1, the real cyclotomic subfield over a base, is done. The reflection twist of §1.2 now exists as a smooth proper curve of genus m with a rational point and a Jacobian of dimension m. Its rotations are rational only at the level of function fields, and the H¹ transport is absent. §§1.3–1.6 have abstract linear algebra but no cohomology. Layers 2 and 3 have not begun. Layer 4 has only the Galois side of the CM case.

### Named results

- **Cyclotomic extensions of totally real fields are CM, with maximal real subfield k(ζ + ζ⁻¹)**: for k totally real and n > 2, k(μₙ) is a CM field and k(ζ + ζ⁻¹) is its maximal real subfield. ([`IsCyclotomicExtension.isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsCyclotomicExtension.isCMField), [`IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield)).
- **The reflection twist is a curve of genus m**: the twist C^δ_m of the cyclic cover by its reflection along δ is a regular proper, geometrically integral curve of genus m ([`WeierstrassCurve.Affine.coverReflectionTwistCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Curve.html#WeierstrassCurve.Affine.coverReflectionTwistCurve), [`WeierstrassCurve.Affine.genus_coverReflectionTwistCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Curve.html#WeierstrassCurve.Affine.genus_coverReflectionTwistCurve)).
- **The reflection twist has a rational point**: exactly one rational point of C^δ_m becomes (O, 1) over M. This is item 6 of §1.2 ([`WeierstrassCurve.Affine.existsUnique_coverReflectionTwistCurve_point`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Curve.html#WeierstrassCurve.Affine.existsUnique_coverReflectionTwistCurve_point)).
- **The Jacobian of the reflection twist has dimension m**: J^δ_m = Pic⁰(C^δ_m) is an abelian variety of dimension m, and the reflection acts on it as an involution ([`WeierstrassCurve.Affine.dim_coverReflectionTwistJacobian`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Jacobian.html#WeierstrassCurve.Affine.dim_coverReflectionTwistJacobian)).
- **The Tate module of a CM curve over a formally real field is induced**: it is induced from an eigenline of a CM endomorphism, from an index-two subgroup. This is the Galois side of §4.3 ([`WeierstrassCurve.HasGeometricCM.exists_nonempty_equiv_ind_tateModuleEigenspaceSubrepresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/ComplexMultiplication.html#WeierstrassCurve.HasGeometricCM.exists_nonempty_equiv_ind_tateModuleEigenspaceSubrepresentation)).

### Notable definitions and infrastructure

- **The quadratic twist of a curve with an involution** ([`TauCeti.AlgebraicGeometry.RegularProperCurveCat.quadraticTwist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/QuadraticTwist.html#TauCeti.AlgebraicGeometry.RegularProperCurveCat.quadraticTwist)): it is unique up to unique isomorphism, functorial, and comes with Galois descent of points, morphisms and isomorphisms. It is what will let the rotations and quotient maps of §1.2 descend to curves.
- **The quadratic twist of a representation** ([`Representation.quadraticTwist`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/QuadraticTwist/Basic.html#Representation.quadraticTwist)): the action g ↦ w^{e(g)}ρ(g) and its restriction to the rotation eigenspaces. A separate result gives [its determinant on a rank-two eigenspace](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/QuadraticTwist/Determinant.html#Representation.det_quadraticTwistCharEigenspaceRep) from a pairing with the reflection inserted. Applied to H¹, this is the algebra behind §1.3 and the determinant in §1.4.
- **Mod-n images under specialization** ([`TauCeti.IsHilbertian.infinite_setOf_j_range_torsionGaloisRepresentation_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Specialization.html#TauCeti.IsHilbertian.infinite_setOf_j_range_torsionGaloisRepresentation_eq)): over a Hilbertian field, infinitely many j-invariants occur among specializations of a curve over K(T) that keep its mod-n Galois image. This is the last step of §2.3.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done. In §1.2, the following are done:

- the twist as a curve, with existence and uniqueness (item 1);
- the quotients by the rotations and by the reflection (item 4), in function-field form;
- the rational point (item 6);
- the Jacobian, with the reflection acting on it.

Items 2–3 hold only for function fields: the rotations are rational, and the quotient maps intertwine them and carry (O, 1) to (O, 1). They are not yet morphisms of curves, and the rotations do not act on J^δ_m. The H¹ transport (item 5) is absent. §§1.3–1.6 have their linear algebra but no eigenspaces of H¹.

**Layers 2 and 3 are untouched**: some ingredients have landed, but no target is proved.

**Layer 4 is partial.** In §4.3, the curve has no CM over the totally real field itself, and the Tate module is induced from an eigenline. The Hecke character, the automorphic induction, and §§4.1, 4.2 and 4.4 are absent.

## The frontier

- **Rotations and quotient maps as morphisms of curves (§1.2 items 2–3)**: the function-field versions and Galois descent of morphisms are both in place. What remains is to descend them to C^δ_m and to induce the rotations on J^δ_m through [`TauCeti.AlgebraicGeometry.jacobianMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Picard/JacobianMap.html#TauCeti.AlgebraicGeometry.jacobianMap). A tree search found neither.
- **The H¹ transport (§1.2(5)) and §§1.3–1.6**: the representation-theoretic twist is ready. These sections need étale H¹ of curves of higher genus with ℤ_ℓ and ℚ̄_ℓ coefficients, which a tree search did not find.
- **The 3–5 switch (§2.3)**: Hilbert irreducibility over number fields and the specialization step are available. A tree search found neither the fixed-pairing twist of EllipticCurveModularityImaginaryQuadratic §0.2 nor connectedness of the level-15 fixed-pairing curve.
- **CM curves (§4.3)**: what remains is the algebraic Hecke character of KT realising the eigenline and its automorphic induction to a cuspidal representation of type (2,0).
- **The seeds and Layers 3–4**: they still wait on Langlands–Tunnell in parallel weight one, which the tree does not contain under that name, and on the Hilbert attachment of Galois representations to cuspidal automorphic representations of GL₂(𝔸_K).
