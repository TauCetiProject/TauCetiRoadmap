<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"logarithm convergence (0.3), number-field models (0.4), comparison of point modules with FormalLieGroup.Points (0.2)","state":"partial"},{"id":"Layer 1","remaining":"confirm Galois compatibility of the §1.4 point isomorphisms","state":"partial"},{"id":"Layer 2","remaining":"Hopf structure, group schemes, exactness and geometric points (2.1); Tate module (2.2); primitive generators (2.3); character and Artin comparison (2.4–2.6)","state":"partial"},{"id":"Layer 3","remaining":"marked deformations, coefficient algebra, cocycles, lifting and torsor (3.1–3.4), tangent space and universal deformation (3.5–3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"eda353f146b0a5124e14f38a43a1fa6d86b2b0f952a8fa4245373db1b1b3a835","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundation layers are close to complete: formal modules (Layer 0) and the Lubin–Tate construction (Layer 1). Layer 2 has the division-field degree and the rank of finite-height torsion, but no torsion group schemes, Tate modules or reciprocity comparison. Layer 3 has only rigidity, and Layers 4–9 have not begun. Some Layer 0–2 results below appear in the published documentation but were never recorded in the progress log, so they are named without links.

### Named results

- **The Lubin–Tate theorem** — a Lubin–Tate series f for π determines a formal group law with a formal O-module structure in which π acts by f, and no other formal group law has f as an endomorphism (`exists_formalModule_of_isLubinTateSeries`, in the published documentation).
- **Lubin–Tate interpolation** — for Lubin–Tate series f and g for the same π, there is a series H with prescribed linear part and f(H) = H(g, …, g). This is Lubin and Tate's Lemma 1 ([`exists_lubinTate_interpolation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Interpolation.html#TauCeti.exists_lubinTate_interpolation)).
- **Lubin–Tate division fields** — if t is a root of the m-th iterate of a Lubin–Tate polynomial but not of the (m − 1)-st, then K(t) has degree (q − 1)q^(m−1) over K and contains every root of that iterate. This is Lubin and Tate's Theorem 2 (`finrank_adjoin_primitive_lubinTate_root`, in the published documentation).
- **Rank of finite-height torsion** — over a complete local ring R, the π^m-torsion algebra R[[X]]/([π^m]) of a formal module of height h is free of rank q^(hm), with power basis 1, X, …, X^(q^(hm)−1) ([`FormalModule.finrank_torsionAlgebra_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.finrank_torsionAlgebra_pow)).
- **Rigidity of formal-module homomorphisms** — over an 𝔪-adically Hausdorff local algebra of a discrete valuation ring, a homomorphism out of a formal module of finite height is determined by its reduction. The statement has no characteristic hypothesis ([`FormalModule.Hom.eq_of_map_residue_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Rigidity.html#TauCeti.FormalModule.Hom.eq_of_map_residue_eq)).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with an action of a ring by endomorphisms that is unital, multiplicative, additive for the formal sum and correct on linear coefficients. It comes with homomorphisms, base change and restriction of scalars ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule)).
- **Height of a formal module** — the height is read from the reduced action of π on the special fibre. It is invariant under base change and coordinate change ([`FormalModule.height`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Height/Basic.html#TauCeti.FormalModule.height)).
- **Torsion algebras** — the coordinate ring R[[X]]/([a]) of the a-torsion ([`FormalModule.TorsionAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Torsion.html#TauCeti.FormalModule.TorsionAlgebra)). Its counit, transition maps between levels, multiplication maps and functoriality are what the §2.1 group schemes will be built from.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 appears complete, including heights and restriction of scalars. §0.2 has point modules but not their comparison with `FormalLieGroup.Points`. §0.3 (convergence of the logarithm) and §0.4 (number-field models) have not been seen.
- **Layer 1 appears essentially done.** It has the polynomial predicate, interpolation, the Lubin–Tate module with height one, uniqueness, and the unit comparisons [u]_(f,g), which compose as a cocycle. It stays at partial only because the Galois compatibility of the §1.4 point isomorphisms has not been confirmed.
- **Layer 2 is partial.** It has the §2.3 degree-and-splitting theorem and the freeness and rank statement of §2.1. It has no comultiplication or antipode on the torsion algebras, no group schemes, Tate module, character or Artin comparison.
- **Layer 3 is partial.** It has only the rigidity part of §3.4.
- **Layers 4–9 are untouched.**

## The frontier

- **Torsion group schemes (§2.1)** — add the comultiplication X ↦ G(X ⊗ 1, 1 ⊗ X) and the antipode to the torsion algebras, and prove the Hopf axioms. Then build G[π^m] as a finite locally free group scheme, prove exactness across levels, and identify its geometric points with torsion in the §0.2 point module.
- **Lifting and the torsor of lifts (§§3.1–3.4)** — define marked deformations and the coefficient algebra and cocycles of formal O-modules. Then prove that deformations lift along small extensions, with lifts forming an H²-torsor.
- **The π-adic Tate module (§2.2)** — needs the geometric points of §2.1 and the point modules of §0.2. The étaleness of the generic fibre then gives freeness of rank h.
- **The Lubin–Tate character and local reciprocity (§§2.4–2.5)** — the Galois action on division points through [a]_f, compared with the Artin map. This needs §2.3's refinement to primitive generators, which goes beyond the degree theorem.
- **Convergence of the formal logarithm and point comparisons (§§0.2–0.4, §1.4)** — convergence of the logarithm, number-field models, comparison with `FormalLieGroup.Points` and Galois compatibility of the coordinate changes, all independent of Layers 2–3.
