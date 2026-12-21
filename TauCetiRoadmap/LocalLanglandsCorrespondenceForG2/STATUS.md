<!--tauceti-status:v1 {"roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Griess's theorem and three of its forms (semisimple form done); §0.2 parameter statements; §0.1 and §§0.3–0.10","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"74868c269490ed17187604e68f77159e0505716ff4a682af1adb15272f0a6884","roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LocalLanglandsCorrespondenceForG2

This file documents the status of the LocalLanglandsCorrespondenceForG2 roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. The §0.0 API is complete, and the semisimple form of Griess's theorem is proved directly, but Griess's theorem for arbitrary groups is not. §0.2 has its dual-group step but none of its statements about parameters. Layers 1–10 are untouched.

### Named results

- **Conjugacy of semisimple G₂ elements** — over an algebraically closed field in which 2 ≠ 0, two semisimple automorphisms of the octonions are conjugate exactly when they have the same characteristic polynomial on the imaginary octonions. §0.0 lists this as the third form of Griess's theorem; here it is proved without that theorem ([`TauCeti.Octonion.isConj_iff_charpoly_restrictImaginary_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Semisimple.html#TauCeti.Octonion.isConj_iff_charpoly_restrictImaginary_eq)).
- **Stabilizers of nonisotropic imaginary octonions** — over the same fields, the stabilizer in Aut(𝕆) of an imaginary octonion of nonzero norm is a conjugate of the long-root SL₃. This is the step of §0.2 that puts a parameter with a nonisotropic invariant vector inside a conjugate of j(SL₃) ([`TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero)).
- **Transitivity on spheres of imaginary octonions** — over the same fields, Aut(𝕆) acts transitively on the imaginary octonions of each nonzero norm ([`TauCeti.Octonion.exists_map_eq_of_norm_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_map_eq_of_norm_eq)).
- **The stabilizer of the split quadratic subalgebra** — over a domain, the automorphisms preserving R × R ⊂ 𝕆 form SL₃ ⋊ C₂, with C₂ acting by the graph automorphism. This is the octonion model of j(SL₃) ⋊ ⟨duality⟩ ([`TauCeti.Octonion.specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **Reduction of Griess's hypotheses to v** — over a field in which 2 ≠ 0, the octonion representation of ρ is semisimple exactly when v ∘ ρ is ([`TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff)). Two such representations are equivalent exactly when their v-parts are. That step uses cancellation of a summand of finite length ([`Representation.nonempty_prod_equiv_prod_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Cancellation.html#Representation.nonempty_prod_equiv_prod_iff)).

### Notable definitions and infrastructure

- **The splitting of the octonion representation** — the trivial line plus the representation on the imaginary octonions ([`TauCeti.Octonion.octonionRepEquivProd`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.octonionRepEquivProd)). It lets Griess's theorem be stated on the eight-dimensional model and applied under the hypotheses on v ∘ ρ.
- **The conjugation intertwiner** — an automorphism g intertwines the octonion representation of ρ with that of gρg⁻¹ ([`TauCeti.Octonion.octonionRepConjEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.octonionRepConjEquiv)). This is the last of the three API items of §0.0.
- **The diagonal torus of the long-root SL₃** — every semisimple automorphism can be [conjugated into it](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Semisimple.html#TauCeti.Octonion.exists_isConj_specialLinearAut_isDiag), and on it the characteristic polynomial on v is [computed explicitly](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Semisimple.html#TauCeti.Octonion.charpoly_restrictImaginary_specialLinearAut_of_isDiag). This torus reduction is the natural tool for the elementwise arguments of §§0.0 and 0.2.

### Roadmap coverage

Layer 0 is partial.

- **§0.0:** all three API items are in the index. Of the four derived forms, only the semisimple-conjugacy form is present, and it was proved directly. There is no `griess_conjugacy` in the index. Transport to fields isomorphic to ℂ, acceptability and the Weil–Deligne form are also missing.
- **§0.2:** the stabilizer computation and the SL₃ ⋊ C₂ model are present. The statements about parameters are not: the injection modulo duality, the pole criterion and the component groups.
- **§0.1 and §§0.3–0.10:** searches of the index for branching, Spin₇ detection, weak equivalence, `spin7_not_acceptable`, `sumSquaresSeven` and Chenevier's criteria found nothing that realises them.

Layers 1–10 are untouched. Searches for octonion algebras over number fields, the spin transfer, Kret–Shin parameters and Xu's packets found nothing.

## The frontier

- **Griess's conjugacy theorem (§0.0)** — the hypotheses can be read off v ∘ ρ, the conjugation intertwiner exists and the case Γ = ℤ is done. What remains is the theorem for arbitrary Γ, then transport to fields isomorphic to ℂ, acceptability and the Weil–Deligne form.
- **Detection of discrete A₂ parameters (§0.2)** — the stabilizer step is done over algebraically closed fields. Three things remain. First, identify the long-root SL₃ with j(SL₃) of ExceptionalThetaCorrespondencesForG2. Second, compute the normalizer of j(SL₃), for which the stabilizer of R × R is the natural route. Third, prove injectivity modulo duality, the pole criterion and S_φ ≅ μ₃ or S₃. The pole criterion needs the L-factors of EndoscopicTransferAndUnitaryTraceComparison §10.1.
- **Branching of the vector and spin representations (§0.1)** — the restrictions through SL₃, G₂, SL₄ and Spin₇ → Spin₈ must be transported to Weil–Deligne parameters. This relies on ClassicalGroups §§6.2, 6.7 and on SpinRepresentations, and Layer 2 needs it.
- **Standard injectivity (§0.4)** — follows almost directly once the Weil–Deligne form of Griess's theorem lands.
- **Layer 1 globalization** — it does not depend on Layer 0, so it can start in parallel. Its first item is the classification of octonion algebras over a number field by their norm forms (§1.1).
