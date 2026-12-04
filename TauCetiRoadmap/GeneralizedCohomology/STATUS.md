<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"G1.1 theory categories, the G1.2 quotient comparison and reduced/unreduced equivalence, the G1.3 Puppe sequence and Mayer-Vietoris, and G1.4-G1.7","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen, level and stable model structures, the stable category, G2.4, G2.6, G2.8, G2.9, and G2.11's Bergner/Joyal models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP^n CW structure, quaternionic Grassmannians and bundle classification, G4.0b, and G4.1-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"81d2675848964df4654629db66ea397f61095364b06b6ffccd7f5448453627c5","roadmap":"GeneralizedCohomology","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The point-set theory of symmetric spectra is nearly complete, and a broad quasicategorical foundation for G2.11 now exists. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category and no cohomology theory on CW complexes yet. Layer 3 and Layer 5 have not begun.

### Named results

- **The homotopy sequence of a Kan fibration.** For a Kan fibration of simplicial sets there is a connecting map from the homotopy groups of the base to those of the fibre ([`HomotopySequence.δ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ)). The resulting long sequence is exact at the base, the total space and the fibre ([`δ_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ_eq_one_iff)).
- **The first-column fibration of the symplectic groups.** Sending a quaternionic unitary matrix to its first column is a locally trivial Serre fibration `Sp(n) → Sp(n+1) → S^(4n+3)` ([`quaternionUnitaryFirstColumn_mem_serreFibrations`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/FirstColumn.html#TauCeti.quaternionUnitaryFirstColumn_mem_serreFibrations)). From it, the block inclusion `Sp(n) → Sp(n+1)` is `(4n+2)`-connected ([`isNConnected_unitaryOneBlockSucc_quaternion`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/SimplyConnected.html#TauCeti.isNConnected_unitaryOneBlockSucc_quaternion)).
- **The quaternionic projective line is the 4-sphere.** The quaternionic Hopf map `S⁷ → S⁴` descends to a homeomorphism `HP¹ ≅ S⁴` ([`homeomorphSphere4`](https://taucetiproject.org/docs/TauCeti/Topology/QuaternionicProjectiveSpace/Sphere4.html#TauCeti.QuaternionicProjectiveSpace.homeomorphSphere4)). The diffeomorphism version is not there.
- **Equivalences are Cartesian edges over a point.** An edge of a quasicategory is an equivalence exactly when it is Cartesian over a point, as in HTT Proposition 2.4.1.5 ([`isEquivalence_iff_isCartesian`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/EquivalenceCartesian.html#SSet.Edge.isEquivalence_iff_isCartesian)).
- **Anodyne extensions are Kan–Quillen trivial cofibrations.** With weak equivalences defined through geometric realization, every anodyne extension is a weak equivalence ([`anodyneExtensions_le_trivialCofibrations`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/Realization.html#SSet.modelCategoryQuillen.anodyneExtensions_le_trivialCofibrations)).

### Notable definitions and infrastructure

- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). The smash product and function spectra come from general module theory, with simplicial enrichment compatible with the level factorization systems. [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum) are characterized by mapping spaces out of the stabilization maps, and these are the intended fibrant objects of the stable structure.
- **Mapping spaces of quasicategories** ([`mappingSpace.kanComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/Basic.html#SSet.mappingSpace.kanComplex)). They are Kan complexes with homotopy-associative composition. They give limits, colimits and localizations of quasicategories a working language.
- **∞-operads and symmetric monoidal quasicategories** ([`InfinityOperad`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad.html#SSet.InfinityOperad), [`SymmetricMonoidal`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/SymmetricMonoidal.html#SSet.SymmetricMonoidal)). These are defined over `N(Fin_*)` by the Segal condition. The categories of operators of the associative and left-module operads are built, which is the setting for G2.11's `LM^⊗`-algebras.

### Roadmap coverage

**Layer 1 is partial.** For homology pretheories it has the long exact sequence of a triple, `Hᵢ(X) ≅ H̃ᵢ(X₊)` and the split augmentation. It also has G1.1's first item: wedge sums of pointed CW complexes are CW complexes and coproducts in the pointed homotopy category. G1.3's reduced mapping cone is defined. Still missing are the theory categories of G1.1, G1.2's quotient comparison and reduced/unreduced equivalence, the Puppe sequence and Mayer–Vietoris, and all of G1.4–G1.7.

**Layer 2 is partial.**
- G2.2 is done except for the model-theoretic transfer theorems.
- G2.1 has its factorization systems, weak-equivalence facts and the Kan-fibration homotopy sequence, but no model category.
- G2.3 has the level factorization systems, simplicial enrichment and Ω-spectra, but no model structure.
- G2.10 has transport, relative lifting and the fibre/path-fibre comparison.
- G2.5 and G2.7 have only point-set pieces.
- G2.11 has its quasicategorical vocabulary, but none of its model-categorical milestones (the Bergner and Joyal models, straightening, Cat∞).
- G2.4, G2.6, G2.8 and G2.9 are untouched.

**Layer 4 is partial.** Within G4.0a, the following are in place: the topology of `Sp(n)`, the transitive action on `HPⁿ`, and `HP¹ ≅ S⁴`. The rest of G4.0 and all of G4.1–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Kan–Quillen model structure.** It remains to show that a monomorphism which is a weak equivalence is anodyne. After that come the pointed version, the Kan-group criterion for weak equivalences and the realization ⊣ Sing Quillen equivalence.
- **The level and stable model structures on spectra.** The factorizations, the enrichment and the definition of Ω-spectra are in place. What remains is to assemble the level projective structure, which needs Kan–Quillen, and then localize it to the stable one.
- **G1 axiomatic theories on CW complexes.** The wedge-sum CW structure and coproducts in the pointed homotopy category are ready. What remains is to define reduced and unreduced integer-graded theories with their wedge axioms, and to build the Puppe sequence on the reduced mapping cone. None of this needs the spectral model.
- **The rest of G4.0a.** Remaining are the CW structure on `HPⁿ` with Hopf attaching maps, quaternionic Grassmannians and the classification of quaternionic bundles. Bundle classification needs G2.9's join classifier.
- **G2.11's model categories.** The Bergner model on simplicially enriched categories and the Joyal model are the next milestones. Straightening and Cat∞ depend on them.
