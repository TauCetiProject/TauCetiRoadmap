<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Galois action and FormalLieGroup/Weierstrass comparisons on points (0.2), evaluated logarithm on 𝔪_L (0.3), number-field models (0.4)","state":"partial"},{"id":"Layer 1","remaining":"Galois compatibility of the §1.4 point isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"Hopf structure and group schemes (2.1), Tate module (2.2), total ramification and G_LT comparison (2.3), character and reciprocity (2.4–2.6)","state":"partial"},{"id":"Layer 3","remaining":"marked deformations, coefficient algebra, cocycles, lifting and torsor (3.1–3.4), tangent space and universal deformation (3.5–3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7887024d724a3375a30993a6bd8e18c0032abea10828cb001e40ed0c075d9d62","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lubin–Tate construction (Layer 1) is essentially complete and formal modules (Layer 0) are partial. Layer 2 has division fields with their Galois group and free torsion algebras, but no group schemes, Tate modules or reciprocity. Layer 3 has only rigidity; Layers 4–9 have not begun.

### Named results

- **The Lubin–Tate theorem** — a Lubin–Tate series f for π determines a formal O-module in which π acts by f, and no other formal group law has f as an endomorphism ([`exists_formalModule_of_isLubinTateSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/FormalModule.html#TauCeti.exists_formalModule_of_isLubinTateSeries)).
- **Lubin–Tate division fields** — if t is a root of the m-th iterate of a Lubin–Tate polynomial but not of the (m − 1)-st, then K(t) has degree (q − 1)q^(m−1) over K and contains every root of that iterate. This is Lubin and Tate's Theorem 2 ([`finrank_adjoin_primitive_lubinTate_root`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/DivisionField.html#TauCeti.finrank_adjoin_primitive_lubinTate_root)).
- **The Galois group of a division field** — K(t)/K is abelian Galois, and its Galois group is identified with (O/𝔪^m)^×: the class of a acts on every root of the iterate by [a]_f ([`IsLubinTatePolynomial.autAdjoinEquivUnits`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/GaloisGroup.html#TauCeti.IsLubinTatePolynomial.autAdjoinEquivUnits)). The character itself is not yet defined.
- **Rank of finite-height torsion** — over a complete local ring, the π^m-torsion algebra R[[X]]/([π^m]) of a formal module of height h is free of rank q^(hm), with power basis 1, X, …, X^(q^(hm)−1) ([`FormalModule.finrank_torsionAlgebra_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.finrank_torsionAlgebra_pow)).
- **Rigidity of formal-module homomorphisms** — over an 𝔪-adically Hausdorff local algebra of a discrete valuation ring, a homomorphism out of a formal module of finite height is determined by its reduction, with no characteristic hypothesis ([`FormalModule.Hom.eq_of_map_residue_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Rigidity.html#TauCeti.FormalModule.Hom.eq_of_map_residue_eq)).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with a ring action by endomorphisms satisfying the unit, multiplicativity, additivity and tangent axioms. It comes with homomorphisms, base change and height ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule)).
- **The module of points** — the points with coordinate in an ideal I form a [submodule](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Point.html#TauCeti.FormalModule.idealPointSubmodule) of the convergent points, with a ↦ [a] acting by evaluation. Coefficient maps and formal-module isomorphisms act on it; §1.4 and §2.1 build on this.
- **Torsion algebras** — the coordinate rings R[[X]]/([a]) of a-torsion ([`FormalModule.TorsionAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.TorsionAlgebra)). With the counit, level transitions, multiplication maps and functoriality, they are the raw material for the §2.1 group schemes.

### Roadmap coverage

- **Layer 1 is essentially done**: predicates, interpolation, the height-one Lubin–Tate module, uniqueness, and the comparisons [u]_(f,g), which compose and commute with base change. It is held at partial only because the comparisons have not been shown to be Galois-compatible on points: no Galois action on F(𝔪_K̄) was found.
- **Layer 0 is partial.** §0.1 is complete, and §0.2 has the point module with its coefficient-map and isomorphism functoriality. The comparisons with `FormalLieGroup.Points` and with Weierstrass formal-group points were not found, nor was the Galois action. For §0.3 only a rescaled integral logarithm on ideal points exists, not ℓ_F evaluated on 𝔪_L. §0.4 was not found.
- **Layer 2 is partial.** It has the freeness statement of §2.1 and, in §2.3, the degree, splitting, orbit and Galois-group theorems. Still missing: the Hopf structure, group schemes and geometric points of §2.1; the Tate module of §2.2; total ramification with t as uniformizer and the `G_LT` comparison in §2.3; and §§2.4–2.6.
- **Layer 3 is partial**, with only the rigidity half of §3.4.
- **Layers 4–9 are untouched.** Honda's formal group law of height h exists in the library, but the type operators and comparisons of Layer 4 do not.

## The frontier

- **Torsion group schemes (§2.1)** — give the torsion algebras the comultiplication X ↦ G(X ⊗ 1, 1 ⊗ X) and the antipode, and prove the Hopf axioms. Then build G[π^m], prove exactness across levels, and identify geometric points with torsion in the point module.
- **The Lubin–Tate character (§2.4)** — the finite-level Galois groups are in place. What remains is to assemble them into χ_π : G_K → O_K^× on the tower. That needs the Tate module of §2.2 and the Galois action on points of §0.2.
- **Local reciprocity (§2.5)** — the explicit law `artinMap_apply_lubinTate_root` and the norm-group statement. This needs §2.4 and the total-ramification half of §2.3.
- **Lifting and the torsor of lifts (§§3.1–3.4)** — marked deformations, the coefficient algebra Λ_O and deformation cocycles, then lifting along small extensions with an H²-torsor of lifts.
- **Logarithm and number-field models (§§0.3–0.4)** — evaluate ℓ_F on F(𝔪_L) with a deep-ideal inverse, and realise local-field towers as completions of number fields; independent of Layers 2–3.
