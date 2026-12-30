<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Galois action and FormalLieGroup/Weierstrass comparisons on points (0.2), evaluated logarithm on 𝔪_L (0.3), number-field models (0.4)","state":"partial"},{"id":"Layer 1","remaining":"Galois compatibility of the §1.4 point isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"Hopf structure and group schemes (2.1), Tate module (2.2), G_LT comparison (2.3–2.4), unit formula χ_π(Art u) = u⁻¹ (2.5), K̂^ur isomorphism and twist (2.6)","state":"partial"},{"id":"Layer 3","remaining":"compatible systems over complete bases (3.1), coefficient algebra (3.2), cocycles (3.3), lifting and torsor (3.4), tangent space and universal deformation (3.5–3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"58f2966f2b55c0ff5abe68f306f618ea5c7b52c6eda455d57959e69b65d7bcaf","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lubin–Tate construction (Layer 1) is essentially complete. Layer 2 is further along than earlier reports said: division fields, the Lubin–Tate character and the norm groups are in the tree. Group schemes, the Tate module, the unit formula and change of uniformizer are missing. Layers 0 and 3 are partial, and Layer 3 now has marked deformations and rigidity. Layers 4–9 have not begun.

### Named results

- **The Lubin–Tate theorem** — a Lubin–Tate series f for π determines a formal O-module in which π acts by f, and no other formal group law has f as an endomorphism ([`exists_formalModule_of_isLubinTateSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/FormalModule.html#TauCeti.exists_formalModule_of_isLubinTateSeries)).
- **Lubin–Tate division fields** — if t is a root of the m-th iterate of a Lubin–Tate polynomial but not of the (m − 1)-st, then K(t) has degree (q − 1)q^(m−1), contains every root of that iterate, and is totally ramified with uniformizer t ([`finrank_adjoin_primitive_lubinTate_root`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/DivisionField.html#TauCeti.finrank_adjoin_primitive_lubinTate_root), [`isTotallyRamified_of_adjoin_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Ramification.html#TauCeti.IsLubinTatePolynomial.isTotallyRamified_of_adjoin_eq_top)).
- **The Lubin–Tate character** — a continuous character χ_π with σ(t) = [χ_π(σ)]_f(t) on all torsion. It does not depend on f, its kernel fixes exactly the tower K_π, and it gives a topological isomorphism Gal(K_π/K) ≅ O^×. For p over ℤ_p it is the cyclotomic character ([`character`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Character/Basic.html#TauCeti.IsLubinTatePolynomial.character), [`autTorsionFieldEquivUnits`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Character/Tower.html#TauCeti.IsLubinTatePolynomial.autTorsionFieldEquivUnits), [`character_eq_cyclotomicCharacter`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Character/Cyclotomic.html#TauCeti.IsLubinTatePolynomial.character_eq_cyclotomicCharacter)).
- **Norm groups of the division fields** — the m-th division field of a Lubin–Tate polynomial for π has norm group U(K,m) · π^ℤ, the norm-group half of §2.5 ([`normGroup_divisionField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/LubinTate.html#TauCeti.ClassFieldTheory.normGroup_divisionField)).
- **Rank of finite-height torsion** — over a complete local ring, the π^m-torsion algebra of a formal module of height h is free of rank q^(hm), with power basis 1, X, …, X^(q^(hm)−1) ([`FormalModule.finrank_torsionAlgebra_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.finrank_torsionAlgebra_pow)).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with a ring action by endomorphisms satisfying the unit, multiplicativity, additivity and tangent axioms. Homomorphisms, base change, height and the point module come with it ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule)).
- **Marked deformations** — marked lifts of a formal module law L₀ modulo coordinate changes. Two lifts are proved to agree exactly when a marked isomorphism joins them ([`MarkedFormalModuleDeformation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Deformation.html#TauCeti.MarkedFormalModuleDeformation)). This is the functor §§3.3–3.6 compute and represent.
- **Torsion algebras** — the coordinate rings R[[X]]/([a]) of a-torsion, with counit, level transitions and functoriality ([`FormalModule.TorsionAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.TorsionAlgebra)).

### Roadmap coverage

- **Layer 1 is essentially done.** It stays partial only because no Galois action on F(𝔪_K̄) was found, so the §1.4 comparisons are not shown Galois-compatible on points.
- **Layer 0 is partial.** §0.1 is complete. §0.2 has the point module, functorial in coefficient maps and isomorphisms, but lacks the Galois action and the comparisons with `FormalLieGroup.Points` and Weierstrass formal-group points. §0.3 has no evaluated logarithm ℓ_F on 𝔪_L. §0.4 was not found.
- **Layer 2 is partial.** §2.3 is done apart from the `G_LT` comparison. §2.4 is done in the division-field formulation, without the Tate-module construction or the RelativeFarguesFontaine comparison. §2.5 has the norm groups and χ_π(Art(π)) = 1, but not the unit formula χ_π(Art(u)) = u⁻¹. §2.6 has only that congruent uniformizers give the same division fields. §2.1 has only freeness, and §2.2 was not found.
- **Layer 3 is partial.** §3.1 is done except for complete bases via compatible systems, and §3.4 has only rigidity. §§3.2–3.3 and 3.5–3.7 were not found.
- **Layers 4–9 are untouched.**

## The frontier

- **Cocycles, lifting and the torsor of lifts (§§3.2–3.4)** — the deformation functor now exists. What remains is the k-space H²_O(G₀; I) of action-sensitive cocycles modulo coboundaries, the coefficient algebra Λ_O, lifting along small extensions and the torsor of lifts. Rigidity is already proved. The extension of §3.1 to compatible systems over R/𝔪^n is still missing too.
- **The explicit reciprocity law (§2.5)** — norm groups and χ_π(Art(π)) = 1 are in place. What remains is χ_π(Art(u)) = u⁻¹ for units u, and with it `artinMap_apply_lubinTate_root`: every lift of Art(π^r u) sends a root t to P(t), with P ≡ [u⁻¹]_f modulo the iterate.
- **Torsion group schemes (§2.1)** — give the torsion algebras a comultiplication and antipode, build G[π^m], and identify its geometric points with torsion in the point module.
- **The Tate module and `G_LT` (§§2.2–2.4)** — define T_π G as a free O-module of rank h with continuous Galois action. Show that [π] on `G_LT` is a Lubin–Tate series, and compare the existing character with the scalar character of the Fargues–Fontaine tower.
- **Change of uniformizer (§2.6)** — construct the isomorphism θ over the integers of K̂^ur with θ^Frob = θ ∘ [u], and prove χ_(π′) = χ_π · η_u.
