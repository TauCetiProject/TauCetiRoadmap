<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityTotallyReal","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 H¹ transport, Jacobian and scheme model of the twist (function-field form is done); §§1.3–1.6","state":"partial"},{"id":"Layer 2","remaining":"the 3–5 switch needs the fixed-pairing twist and level-15 connectedness; the seeds need Langlands–Tunnell and the Hilbert attachment","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"5aaf6f22d2e075ed502b0bb7f9aa38fb82a52c35c2801d6f266eab39541b5e6f","roadmap":"EllipticCurveModularityTotallyReal","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: EllipticCurveModularityTotallyReal

This file documents the status of the EllipticCurveModularityTotallyReal roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1, the real cyclotomic subfield over a base, is done. The reflection twist of §1.2 exists as a function field with its genus, rotations, quotients and rational point, but has no Jacobian or cohomology. §§1.3–1.6 and Layers 2–4 have not begun, though several inputs to the Layer 2 seeds have landed.

### Named results

- **Cyclotomic extensions of totally real fields are CM, with maximal real subfield k(ζ + ζ⁻¹)**: for k totally real and n > 2, k(μₙ) is a CM field whose maximal real subfield is k(ζ + ζ⁻¹). This is the headline of §1.1 ([`IsCyclotomicExtension.isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsCyclotomicExtension.isCMField), [`IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield)).
- **The real cyclotomic subfield is abelian**: for x of finite order, K(x + x⁻¹)/K is abelian Galois. This was the last missing item of §1.1 ([`IsOfFinOrder.isAbelianGalois_adjoin_add_inv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Adjoin.html#IsOfFinOrder.isAbelianGalois_adjoin_add_inv)).
- **The reflection twist is a geometrically connected curve of genus m**: twisting the cyclic cover y^m = f by its reflection along a sign character gives a function field with exact constant field the base and genus m ([`WeierstrassCurve.Affine.genus_eq_of_algEquiv_coverReflectionTwist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/ReflectionTwist.html#WeierstrassCurve.Affine.genus_eq_of_algEquiv_coverReflectionTwist), [`WeierstrassCurve.Affine.isIntegrallyClosedIn_of_algEquiv_coverReflectionTwist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/ReflectionTwist.html#WeierstrassCurve.Affine.isIntegrallyClosedIn_of_algEquiv_coverReflectionTwist)).
- **The reflection twist has a rational point**: the point (O, 1) of the twist is rational over the base. This is item 6 of §1.2, after Le Hung §3.2 ([`WeierstrassCurve.Affine.degree_coverReflectionTwistOriginPlace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/RationalPoint.html#WeierstrassCurve.Affine.degree_coverReflectionTwistOriginPlace)).
- **Kummer's theorem on the splitting of places** (Stichtenoth 3.3.7): places over P in a simple extension correspond to the irreducible factors of a squarefree reduction of the minimal polynomial. The rational point is proved from it ([`TauCeti.Place.exists_equiv_restrict_eq_of_prod_eq_map_residue`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Extension/Kummer.html#TauCeti.Place.exists_equiv_restrict_eq_of_prod_eq_map_residue)).

### Notable definitions and infrastructure

- **The quadratic twist of an algebra with an involution** ([`AlgEquiv.quadraticTwist`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/QuadraticTwist.html#AlgEquiv.quadraticTwist)): the invariants of the twisted action on A ⊗ M. It is functorial, unique given a twisting isomorphism, and a form of A. It is the twist §1.2 descends along. For elliptic curves it recovers [the function field of the classical quadratic twist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/FunctionField.html#WeierstrassCurve.Affine.nonempty_quadraticTwist_functionField_equiv).
- **The character δ** ([`IsPrimitiveRoot.cyclotomicQuadraticCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Sign.html#IsPrimitiveRoot.cyclotomicQuadraticCharacter)): records whether an automorphism fixes or inverts ζ. It is the cocycle of the reflection twist, and it takes the value −1 at complex conjugation.
- **Checks for the Layer 2 seeds**: [the mod-n representation has cyclotomic determinant](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Determinant.html#WeierstrassCurve.det_torsionGaloisRepresentation). GL₂(F) is solvable exactly when |F| ≤ 3. An image containing SL₂ is absolutely irreducible. And [in characteristic five supersingularity means j = 0](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#WeierstrassCurve.isSupersingular_iff_j_eq_zero_of_char_five). Together these are the group-theoretic and local checks that §§2.4–2.5 perform.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including its checks at levels 9 and 15. Items 1–4 and 6 of §1.2 hold for the function field of the reflection twist:

- existence and uniqueness of the twist;
- rational rotations with the dihedral relation;
- quotient maps compatible with rotations and reflection;
- the quotient by rotations is the twisted elliptic curve, and the quotient by the reflection is C_m/⟨w⟩;
- the rational point (O, 1).

In §1.2 the twist is not a smooth proper scheme. The quotient maps are not shown to carry the rational points to one another. The H¹ transport of item 5 and the Jacobian are absent. §§1.3–1.6 are untouched. Layers 2, 3 and 4 are untouched: no target is proved. `Suggested.lean` records that all of them except the 3–5 switch of §2.3 wait on the Hilbert attachment of Galois representations to cuspidal automorphic representations of GL₂(𝔸_K).

## The frontier

- **The reflection twist as a curve with cohomology (§1.2)**: the function-field theory is in place. What remains is the twist as a smooth proper curve, the compatibility of the rational points under quotient maps, the Jacobian J^δ_m with its rational endomorphisms, and the transport of H¹ with ℤ_ℓ coefficients (item 5). The last needs étale H¹ of higher-genus curves, which `Suggested.lean` lists as absent.
- **The 3–5 switch (§2.3)**: `three_five_switch` is statable now. Hilbert irreducibility over number fields is available as [`TauCeti.isHilbertian_of_numberField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/NumberField.html#TauCeti.isHilbertian_of_numberField), which corrects the last report. A search of the tree found neither the fixed-pairing twist of EllipticCurveModularityImaginaryQuadratic §0.2 nor connectedness of the level-15 fixed-pairing curve.
- **The seeds (§§2.4–2.5)**: their group-theoretic and local checks are in place. The theorems still need Langlands–Tunnell in parallel weight one, which the tree does not contain under that name, and the Hilbert attachment.
- **The descended character systems and everything after (§§1.3–1.6, Layers 3–4)**: these need the H¹ transport of §1.2, étale H¹ with ℚ̄_ℓ coefficients, and for Layers 3–4 the Hilbert attachment.
