<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Galois action and FormalLieGroup/Weierstrass comparisons on points (0.2), evaluated logarithm on 𝔪_L (0.3), number-field models (0.4)","state":"partial"},{"id":"Layer 1","remaining":"Galois compatibility of the §1.4 point isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"Hopf structure and group schemes (2.1), Tate module (2.2), G_LT comparison (2.3), character and reciprocity (2.4–2.6)","state":"partial"},{"id":"Layer 3","remaining":"marked deformations, coefficient algebra, cocycles, lifting and torsor (3.1–3.4), tangent space and universal deformation (3.5–3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"58f2966f2b55c0ff5abe68f306f618ea5c7b52c6eda455d57959e69b65d7bcaf","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lubin–Tate construction (Layer 1) is essentially complete, and formal modules (Layer 0) are partial. Layer 2 has the full arithmetic of division fields (degree, splitting, Galois group and total ramification) and free torsion algebras. Group schemes, Tate modules, the character and reciprocity are missing. Layer 3 has only rigidity; Layers 4–9 have not begun.

### Named results

- **The Lubin–Tate theorem** — a Lubin–Tate series f for π determines a formal O-module in which π acts by f, and no other formal group law has f as an endomorphism ([`exists_formalModule_of_isLubinTateSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/FormalModule.html#TauCeti.exists_formalModule_of_isLubinTateSeries)).
- **Lubin–Tate division fields** — let t be a root of the m-th iterate of a Lubin–Tate polynomial but not of the (m − 1)-st. Then K(t) has degree (q − 1)q^(m−1), contains every root of that iterate, and is totally ramified with t as a uniformizer. This is Lubin and Tate's Theorem 2 ([`finrank_adjoin_primitive_lubinTate_root`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/DivisionField.html#TauCeti.finrank_adjoin_primitive_lubinTate_root), [`isTotallyRamified_of_adjoin_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Ramification.html#TauCeti.IsLubinTatePolynomial.isTotallyRamified_of_adjoin_eq_top)).
- **The Galois group of a division field** — K(t)/K is abelian Galois. Its Galois group is identified with (O/𝔪^m)^×, where the class of a acts on every root of the iterate by [a]_f ([`IsLubinTatePolynomial.autAdjoinEquivUnits`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/GaloisGroup.html#TauCeti.IsLubinTatePolynomial.autAdjoinEquivUnits)).
- **Rank of finite-height torsion** — work over a complete local ring with a formal module of height h. Its π^m-torsion algebra R[[X]]/([π^m]) is free of rank q^(hm), with power basis 1, X, …, X^(q^(hm)−1) ([`FormalModule.finrank_torsionAlgebra_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.finrank_torsionAlgebra_pow)).
- **Rigidity of formal-module homomorphisms** — a homomorphism out of a formal module of finite height is determined by its reduction over an 𝔪-adically Hausdorff local algebra of a DVR, with no characteristic hypothesis ([`FormalModule.Hom.eq_of_map_residue_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Rigidity.html#TauCeti.FormalModule.Hom.eq_of_map_residue_eq)).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with a ring action by endomorphisms, satisfying the unit, multiplicativity, additivity and tangent axioms. Homomorphisms, base change and height come with it ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule)).
- **The module of points** — the points whose coordinate lies in an ideal I form a [submodule](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Point.html#TauCeti.FormalModule.idealPointSubmodule) of the convergent points, on which a ↦ [a] acts by evaluation. Coefficient maps and isomorphisms act on it.
- **Torsion algebras** — the coordinate rings R[[X]]/([a]) of a-torsion ([`FormalModule.TorsionAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.TorsionAlgebra)). With counit, level transitions and functoriality, they are the raw material for §2.1's group schemes.

### Roadmap coverage

- **Layer 1 is essentially done.** It has interpolation, the height-one Lubin–Tate module, uniqueness and the comparisons [u]_(f,g). It stays partial only because no Galois action on F(𝔪_K̄) was found, so the comparisons are not shown Galois-compatible on points.
- **Layer 0 is partial.** §0.1 is complete. §0.2 has the point module, functorial in coefficient maps and isomorphisms. Still missing from §0.2 are the Galois action and the comparisons with `FormalLieGroup.Points` and with points of Weierstrass formal groups. §0.3 has only a rescaled integral logarithm on ideal points, not ℓ_F evaluated on 𝔪_L, and §0.4 was not found.
- **Layer 2 is partial.** §2.3 is done for Lubin–Tate polynomials, apart from the comparison with `G_LT`. It covers degree, splitting, Galois group, total ramification and the norm of −t. §2.1 has only the freeness statement: the Hopf structure, the group schemes and their geometric points are missing. §2.2 and §§2.4–2.6 were not found.
- **Layer 3 is partial**, with only the rigidity half of §3.4.
- **Layers 4–9 are untouched.**

## The frontier

- **Torsion group schemes (§2.1)** — give the torsion algebras the comultiplication X ↦ G(X ⊗ 1, 1 ⊗ X) and the antipode, and prove the Hopf axioms. Then build G[π^m], prove exactness across levels, and identify geometric points with torsion in the point module.
- **The `G_LT` comparison (§2.3)** — show that [π] on the module `G_LT` of the Fargues–Fontaine tower is a Lubin–Tate series for π. Then use [1]_(f,g) to identify its division fields with those already built here.
- **Local reciprocity (§2.5)** — its first step is in place: π is a norm from every level of its own tower. What remains is Lubin–Tate's uniformizer-comparison argument over K̂^ur, the explicit law `artinMap_apply_lubinTate_root`, and the norm-group statement `artinMap_fixes_lubinTate_roots_iff`.
- **The Lubin–Tate character (§2.4)** — the finite-level Galois groups exist. They still have to be assembled into χ_π : G_K → O_K^× on the tower, which needs the Tate module of §2.2 and the Galois action on points of §0.2.
- **Lifting and the torsor of lifts (§§3.1–3.4)** — this needs marked deformations of formal O-modules, the coefficient algebra Λ_O and deformation cocycles. Then lift along small extensions, with an H²-torsor of lifts.
