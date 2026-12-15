<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reduced homology and unreduced theories (G1.1), G1.2's quotient comparison, the assembled Puppe sequence and Mayer-Vietoris, and G1.4-G1.7","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen, level and stable model structures, the stable category, G2.4, G2.6, G2.8, most of G2.9, and G2.11's marked, Joyal and Bergner models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP^n CW structure, quaternionic Grassmannians and bundle classification, G4.0b, and G4.1-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8176c028a7cd6cbe379c3901aeb6d5624c9362074141c8a31bcc3d957a31c6b3","roadmap":"GeneralizedCohomology","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Reduced cohomology theories on pointed CW complexes are defined. Symmetric spectra are nearly complete at the point-set level, and G2.11's native quasicategory theory now reaches relative slice fibrations and the basic calculus of Cartesian edges. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category and no theory represented by a spectrum. Layers 3 and 5 have not begun.

### Named results

- **The homotopy sequence of a Kan fibration** — a Kan fibration of simplicial sets has a [connecting map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ) from the homotopy groups of the base to those of the fibre, and the long sequence is exact at the base, the total space and the fibre ([`δ_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ_eq_one_iff)).
- **The first-column fibration of the symplectic groups** — sending a quaternionic unitary matrix to its first column is a locally trivial Serre fibration `Sp(n) → Sp(n+1) → S^(4n+3)` ([`quaternionUnitaryFirstColumn_mem_serreFibrations`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/FirstColumn.html#TauCeti.quaternionUnitaryFirstColumn_mem_serreFibrations)).
- **Relative slices of inner fibrations are right fibrations** — for an inner fibration and a monomorphism of indexing simplicial sets, the relative slice map is a right fibration (HTT Proposition 2.1.2.1) ([`rightFibration_restrictionMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/AnodyneExtensions/LeftRight/Slice.html#SSet.slice.rightFibration_restrictionMap)). The relative coslice map is [a left fibration](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/AnodyneExtensions/LeftRight/Slice.html#SSet.coslice.leftFibration_restrictionMap).
- **Joyal's characterization of equivalences** — an edge of a quasicategory is an equivalence exactly when every outer horn `Λ[n+2, 0]` beginning with it can be filled, as in HTT Proposition 1.2.4.3 ([`isEquivalence_iff_hornFilling_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.html#SSet.Edge.isEquivalence_iff_hornFilling_zero)).
- **Composition of Cartesian edges** — over a quasicategory, the long edge of a 2-simplex whose two short edges are Cartesian is Cartesian (HTT Proposition 2.4.1.7) ([`IsCartesian.of_compStruct`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Composition.html#SSet.Edge.IsCartesian.of_compStruct)), and dually for coCartesian edges.

### Notable definitions and infrastructure

- **Reduced cohomology theories** ([`ReducedCohomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/ReducedCohomologyTheory.html#TauCeti.ReducedCohomologyTheory)). These are integer-graded functors on the [pointed CW homotopy category](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/PointedHomotopyCat/CWComplex.html#TauCeti.PointedCWHomotopyCat) with suspension isomorphisms, cofibre exactness and the wedge axiom.
- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum), the intended fibrant objects of the stable structure, are characterized by mapping spaces.
- **Cartesian fibrations** ([`CartesianFibration`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Basic.html#SSet.CartesianFibration)). They are closed under composition and [base change](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Basic.html#SSet.CartesianFibration.of_isPullback), and Cartesian edges have their [mapping-space criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/MappingSpace.html#SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison) (HTT Proposition 2.4.4.3).

### Roadmap coverage

**Layer 1 is partial.** G1.1 has the CW structure on wedges, the pointed CW homotopy category with wedges as coproducts, and reduced cohomology theories with their morphisms. Reduced homology theories, unreduced theories on CW pairs, and compatibility of morphisms with connecting maps are missing. G1.2 has `Hᵢ(X) ≅ H̃ᵢ(X₊)` and the split augmentation, but not the quotient comparison or the reduced/unreduced equivalence. G1.3 has the reduced mapping cone, the identification of the next cofibre with `ΣX`, and the sign relating its collapse map to `Σf`. It has no assembled Puppe sequence and no Mayer–Vietoris for these theories. G1.4–G1.7 are untouched.

**Layer 2 is partial.** G2.2 is done except for the model-theoretic transfer. G2.1, G2.3 and G2.10 have their factorization, enrichment and fibration pieces, but no model category. G2.5 and G2.7 have only point-set pieces, and G2.9 has early bar-construction groundwork. G2.11 has a broad native quasicategory theory, but none of its model-categorical milestones. G2.4, G2.6 and G2.8 are untouched.

**Layer 4 is partial.** G4.0a has the topology of `Sp(n)`, its transitive action on `HPⁿ`, and `HP¹ ≅ S⁴`. The rest of G4.0 and G4.1–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Puppe sequence and the rest of G1.1.** The cofibre of `Y → C_f` is identified with `ΣX`, and the sign of the next map is known. What remains is to iterate these into the Puppe sequence and its long exact sequence for reduced theories. Reduced homology and unreduced theories still need definitions.
- **The Kan–Quillen model structure.** Both factorization systems are in place, and anodyne extensions are weak equivalences. It remains to show that a monomorphism which is a weak equivalence is anodyne, and then to assemble the model category.
- **The level and stable model structures on spectra.** The factorizations, enrichment and Ω-spectra are in place. The level structure needs Kan–Quillen, and the stable structure localizes it.
- **Marked Cartesian models and the Joyal model (G2.11).** For Cartesian edges, composition and base change are done. What remains is contractibility of lift choices, the fibrewise equivalence criterion, and the marked models over each base. The supplied material does not show slice invariance under categorical equivalences (HTT 1.2.9.3), which the Joyal fibrancy argument uses. The Bergner model and straightening come later.
- **The rest of G4.0a.** The CW structure on `HPⁿ` with Hopf attaching maps, quaternionic Grassmannians and the classification of quaternionic bundles all remain. That classification needs G2.9's join classifier.
