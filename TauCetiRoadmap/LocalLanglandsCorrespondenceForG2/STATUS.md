<!--tauceti-status:v1 {"roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Griess's theorem and its four forms; §0.2 parameter statements; §0.1 and §§0.3–0.10 (branching, spin detection, injectivity, weak equivalence, Spin₇, Chenevier)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"10e8921e546a503e6261dae4c0def5f31c4b0383b74307c2a83960aa467412a8","roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: LocalLanglandsCorrespondenceForG2

This file documents the status of the LocalLanglandsCorrespondenceForG2 roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. §0.0 has all of the API that Griess's conjugacy theorem needs, but not the theorem itself. §0.2 has its dual-group step: the stabilizer of a nonisotropic imaginary octonion is a conjugate of the long-root SL₃. No milestone theorem about parameters is proved yet, and Layers 1–10 are untouched.

### Named results

- **Stabilizers of nonisotropic imaginary octonions** — over an algebraically closed field in which 2 ≠ 0, the stabilizer in Aut(𝕆) of an imaginary octonion of nonzero norm is a conjugate of the long-root SL₃. This is the step of §0.2 that places a parameter with a nonisotropic invariant vector inside a conjugate of j(SL₃) ([`TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero)).
- **Transitivity on spheres of imaginary octonions** — over the same fields, Aut(𝕆) acts transitively on the imaginary octonions of any given nonzero norm. Over a local ring it acts transitively on the idempotents of trace one ([`TauCeti.Octonion.exists_map_eq_of_norm_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_map_eq_of_norm_eq)).
- **The stabilizer of the split quadratic subalgebra** — over a domain, the automorphisms preserving R × R ⊂ 𝕆 form SL₃ ⋊ C₂, where C₂ acts by the graph automorphism. This is the octonion-side model of j(SL₃) ⋊ ⟨duality⟩ ([`TauCeti.Octonion.specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **Reduction of Griess's hypotheses to v** — over a field in which 2 ≠ 0, the octonion representation of ρ is semisimple exactly when v ∘ ρ is ([`TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff)). Two of these representations are equivalent exactly when their v-parts are ([`TauCeti.Octonion.nonempty_octonionRep_equiv_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.nonempty_octonionRep_equiv_iff)).
- **Cancellation of a finite-length summand** — if τ lives on a module that is both Noetherian and Artinian, then τ ⊕ ρ ≅ τ ⊕ σ exactly when ρ ≅ σ ([`Representation.nonempty_prod_equiv_prod_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Cancellation.html#Representation.nonempty_prod_equiv_prod_iff)).

### Notable definitions and infrastructure

- **The splitting of the octonion representation** — the trivial line plus the representation on the imaginary octonions ([`TauCeti.Octonion.octonionRepEquivProd`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.octonionRepEquivProd)). With it, Griess's theorem can be stated on the eight-dimensional model and applied to the hypotheses on v ∘ ρ.
- **The conjugation intertwiner** — an automorphism g intertwines the octonion representation of ρ with that of gρg⁻¹ ([`TauCeti.Octonion.octonionRepConjEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.octonionRepConjEquiv)). This is the third API item of §0.0, which the previous report listed as missing.
- **Upper and lower vector automorphisms** — the exponentials of the two three-parameter families of derivations ([`TauCeti.Octonion.upperAut`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.upperAut), [`TauCeti.Octonion.lowerAut`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.lowerAut)). Together with the long-root SL₃ they move idempotents and imaginary octonions into normal form, which is what the orbit arguments need.

### Roadmap coverage

Layer 0 is partial.

- **§0.0:** all three API items are in the index. Automorphisms preserve the trace, the norm and the imaginary octonions, and restricting to the imaginary octonions is [faithful](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.restrictImaginary_injective). The other two items are the splitting and the conjugation intertwiner. Griess's theorem and its four derived forms are not there.
- **§0.2:** the stabilizer computation and the SL₃ ⋊ C₂ model are in place. The statements about parameters are not: the injection modulo duality, the pole criterion and the component groups.
- **§0.1 and §§0.3–0.10:** I searched the index for branching, Spin₇ detection, weak equivalence, unacceptability and Chenevier's criteria and found nothing.

Layers 1–10 are untouched. Searches for octonion algebras over number fields, the spin transfer, Kret–Shin parameters and Xu's packets turned up nothing.

## The frontier

- **Griess's conjugacy theorem (§0.0)** — the hypotheses can be read on v ∘ ρ, and the intertwiner for conjugation exists. What remains is the conjugacy argument itself, followed by its four forms: transport to fields isomorphic to ℂ, acceptability, conjugacy of semisimple elements and the Weil–Deligne form.
- **Detection of discrete A₂ parameters (§0.2)** — the stabilizer step is done over algebraically closed fields. What remains:
  - identifying the long-root SL₃ with j(SL₃) of ExceptionalThetaCorrespondencesForG2;
  - the normalizer of j(SL₃), for which the stabilizer of R × R is the natural route;
  - injectivity modulo duality, the pole criterion and S_φ ≅ μ₃ or S₃.

  The pole criterion needs the L-factors of EndoscopicTransferAndUnitaryTraceComparison §10.1.
- **Branching of the vector and spin representations (§0.1)** — this transports the restrictions through SL₃, G₂, SL₄ and Spin₇ → Spin₈ to Weil–Deligne parameters. It relies on ClassicalGroups §§6.2, 6.7 and SpinRepresentations, and Layer 2 needs it.
- **Standard injectivity (§0.4)** — follows almost directly once the Weil–Deligne form of §0.0 lands.
- **Layer 1 globalization** — it does not depend on Layer 0, so it can start in parallel. Its first item is the classification of octonion algebras over a number field by their norm forms (§1.1).
