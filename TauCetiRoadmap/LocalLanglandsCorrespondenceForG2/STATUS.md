<!--tauceti-status:v1 {"roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Griess's conjugacy theorem itself and its four forms; §§0.1–0.10 (branching, detection, injectivity, weak equivalence, Spin₇ unacceptability, Chenevier)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"84403c0354b095ddf1a59c9230c1ee220f990e2e0d11e1163777b8e92efb986e","roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: LocalLanglandsCorrespondenceForG2

This file documents the status of the LocalLanglandsCorrespondenceForG2 roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has only just begun. The one result so far is in Layer 0: groundwork for Griess's conjugacy theorem that reduces statements about the octonion representation to the seven-dimensional representation v. No milestone theorem of any layer is proved yet. Layers 1–10 are untouched.

### Named results

- **Reduction of octonion semisimplicity to v** — for a homomorphism ρ into the octonion automorphism group, over a field in which 2 ≠ 0, the representation on the octonions is completely reducible exactly when v ∘ ρ is ([`TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.isSemisimpleRepresentation_octonionRep_iff)).
- **Reduction of octonion equivalence to v** — the octonion representations of ρ and ρ′ are equivalent exactly when v ∘ ρ and v ∘ ρ′ are, because the trivial summand cancels ([`TauCeti.Octonion.nonempty_octonionRep_equiv_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.nonempty_octonionRep_equiv_iff)).
- **Cancellation of a finite-length summand** — if τ lives on a module that is both Noetherian and Artinian, then τ ⊕ ρ ≅ τ ⊕ σ exactly when ρ ≅ σ ([`Representation.nonempty_prod_equiv_prod_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Cancellation.html#Representation.nonempty_prod_equiv_prod_iff)).

### Notable definitions and infrastructure

- **The splitting of the octonion representation** — an equivalence of the octonion representation with the trivial line plus the [representation on the imaginary octonions](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.imaginaryRep) ([`TauCeti.Octonion.octonionRepEquivProd`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.octonionRepEquivProd)). It lets Griess's theorem be stated on the eight-dimensional model and applied to the hypotheses on v ∘ ρ that the sources use.
- **Semisimplicity of products** — a product representation is semisimple exactly when both factors are ([`Representation.isSemisimpleRepresentation_prod_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Semisimple.html#Representation.isSemisimpleRepresentation_prod_iff)). This is general-purpose and will also serve the branching decompositions of §0.1.

### Roadmap coverage

Layer 0 is partial, and only in the weakest sense: §0.0 has its second API item, the passage between the octonion representation and v ∘ ρ. Griess's theorem itself has not landed, and neither have its four derived forms. §§0.1–0.10 have not started: the branching rules, A₂ and spin detection, standard injectivity, quadratic rigidity, weak equivalence, the unacceptability of Spin₇, and Chenevier's criteria. Layers 1 through 10 are untouched. That covers globalization, triality and the spin transfer, the parameter map L, the A₂ packets, Kret–Shin parameters, diamond fibres, the main theorem and the PGSp₆ correspondence.

## The frontier

- **Griess's conjugacy theorem (§0.0)** — two homomorphisms into G₂(ℂ) with completely reducible, isomorphic octonion representations are conjugate by a single element. The hypotheses can now be read on v ∘ ρ. The conjugacy argument has not been formalized, and neither has the remaining API item that conjugation by g ∈ G₂(ℂ) intertwines ρ with gρg⁻¹. Its four consequences (transport to fields isomorphic to ℂ, acceptability, conjugacy of semisimple elements, and the Weil–Deligne form) follow from it.
- **Branching of the vector and spin representations (§0.1)** — the restrictions through SL₃, G₂, SL₄ and Spin₇ → Spin₈, transported to Weil–Deligne parameters. The README draws these from ClassicalGroups and SpinRepresentations, and ExceptionalThetaCorrespondencesForG2 §0.6. Layer 2 needs this section.
- **Standard injectivity (§0.4)** — G₂-valued parameters with isomorphic seven-dimensional Weil–Deligne representations are conjugate. Once §0.0 lands, this follows almost directly.
- **Spin₇ is unacceptable (§0.8)** — the local pair of Spin₇-valued parameters that are conjugate element by element but not by a single element. This depends on the Weil group from ClassFieldTheory and on the polar decomposition from SpinRepresentations.
- **Layer 1 globalization** — Layer 1 does not use Layer 0, so it could start in parallel. Its first item is the classification of octonion algebras by their norm forms (§1.1).
