<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"logarithm convergence (0.3), number-field models (0.4), comparison of point modules with FormalLieGroup.Points (0.2)","state":"partial"},{"id":"Layer 1","remaining":"confirm Galois compatibility of the §1.4 point isomorphisms; the construction, uniqueness and comparisons appear in the published documentation","state":"partial"},{"id":"Layer 2","remaining":"finite-height torsion schemes (2.1), Tate module (2.2), primitive generators (2.3), Lubin–Tate character and Artin comparison (2.4–2.6)","state":"partial"},{"id":"Layer 3","remaining":"marked deformations, coefficient algebra, cocycles, lifting and torsor (3.1–3.4), tangent space and universal deformation (3.5–3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f1f2b68933d3fe02cab87de6485691d550bd1464e1b19890a47db113b02226ff","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundation layers are close to complete: formal modules (Layer 0) and the Lubin–Tate construction (Layer 1). Rigidity has opened the deformation layer, and Layer 2 has its division-field degree theorem. Torsion schemes, Tate modules, the reciprocity comparison and everything from Honda theory onward (Layers 4–9) have not begun. One caveat: much of the Layer 0–2 material below appears in the library's published documentation but was never recorded through this roadmap's progress log. Those results are named here without links.

### Named results

- **The Lubin–Tate theorem** — a Lubin–Tate series f for π determines a formal group law with a formal O-module structure on which π acts by f, and this is the only law that admits f as an endomorphism (`exists_formalModule_of_isLubinTateSeries`, in the published documentation).
- **Lubin–Tate interpolation** — for Lubin–Tate series f and g for the same π, there is a series H with prescribed linear part and f(H) = H(g, …, g). This is Lubin and Tate's Lemma 1 ([`exists_lubinTate_interpolation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Interpolation.html#TauCeti.exists_lubinTate_interpolation)).
- **Lubin–Tate division fields** — if t is a root of the m-th iterate of a Lubin–Tate polynomial but not of the (m − 1)-st, then K(t) has degree (q − 1)q^(m−1) over K and contains every root of that iterate. This is LT65, Theorem 2 (`finrank_adjoin_primitive_lubinTate_root`, in the published documentation).
- **Rigidity of formal-module homomorphisms** — over an 𝔪-adically Hausdorff local algebra of a discrete valuation ring, a homomorphism out of a formal module of finite height is determined by its reduction. The statement has no characteristic hypothesis ([`FormalModule.Hom.eq_of_map_residue_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Rigidity.html#TauCeti.FormalModule.Hom.eq_of_map_residue_eq)).
- **Coordinate independence** — for two Lubin–Tate series for the same π, the comparison [1]_(f,g) is the unique strict isomorphism of their formal modules, and the comparisons compose as a cocycle (`IsLubinTateSeries.eq_formalGroupIso_one`, in the published documentation).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with an action of a ring by endomorphisms that is unital, multiplicative, additive for the formal sum and correct on linear coefficients. It comes with homomorphisms, base change and restriction of scalars ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule)). Every later layer is stated in these terms.
- **Height of a formal module** — the height is read from the reduced action of π on the special fibre. It is invariant under base change and coordinate change, and multiplying by the extension rank under restriction of scalars recovers the ordinary p-height ([`FormalModule.height`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Height/Basic.html#TauCeti.FormalModule.height)).
- **Generalised formal-group rigidity** — a homomorphism that intertwines two endomorphisms is determined by its reduction, given that the source endomorphism is nonzero modulo 𝔪 and the target endomorphism's linear coefficient lies in 𝔪 ([`FormalGroupHom.eq_of_comp_eq_comp_of_map_residue_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Rigidity.html#TauCeti.FormalGroupHom.eq_of_comp_eq_comp_of_map_residue_eq)). This lets [π] replace [p] in the rigidity argument.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 appears complete, including heights and restriction of scalars. §0.2 has the O-module structure on convergent points and on ideal points, but its comparison with `FormalLieGroup.Points` is not established here. §0.3 (convergence of the logarithm) and §0.4 (number-field models) have not been seen.
- **Layer 1 appears essentially done.** It has the polynomial predicate, interpolation, the Lubin–Tate module with height one, uniqueness, and the unit comparisons [u]_(f,g). It is kept at partial only because the Galois compatibility of the §1.4 point isomorphisms is not confirmed.
- **Layer 2 is partial.** It has the §2.3 degree-and-splitting theorem and nothing else: no torsion schemes, Tate module, character or Artin comparison.
- **Layer 3 is partial.** It has only the rigidity part of §3.4.
- **Layers 4–9 are untouched.**

## The frontier

- **Lifting and the torsor of lifts (§§3.1–3.4)** — define marked deformations and the coefficient algebra and cocycles of formal O-modules. Then prove that deformations lift along small extensions, with isomorphism classes forming an H²-torsor. Rigidity, the input for uniqueness, is now in place.
- **Finite-height torsion (§2.1)** — show that R[[X]]/([π^m]) is free of rank q^(hm), and build the torsion group schemes with their Hopf structure. The rest of Layer 2 depends on this.
- **The Lubin–Tate character and local reciprocity (§§2.4–2.5)** — the Galois action on division points through [a]_f, compared with the Artin map. This needs §2.3's primitive-generator refinement beyond the degree theorem.
- **Convergence of the formal logarithm (§0.3) and number-field models (§0.4)** — independent of Layers 1–3.
- **Point comparisons (§0.2, §1.4)** — identify the native point modules with `FormalLieGroup.Points`, and check that the coordinate-change isomorphisms are compatible with the Galois action.
