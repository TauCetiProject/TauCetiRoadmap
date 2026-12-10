<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reduced homology and unreduced theories (G1.1), G1.2's quotient comparison and equivalence, the Puppe sequence and Mayer-Vietoris, and G1.4-G1.7","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen, level and stable model structures, the stable category, G2.4, G2.6, G2.8, most of G2.9, and G2.11's Bergner/Joyal models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP^n CW structure, quaternionic Grassmannians and bundle classification, G4.0b, and G4.1-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"81d2675848964df4654629db66ea397f61095364b06b6ffccd7f5448453627c5","roadmap":"GeneralizedCohomology","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Reduced cohomology theories on pointed CW complexes are defined, symmetric spectra are nearly complete at the point-set level, and G2.11 has a broad quasicategorical foundation. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category and no theory represented by a spectrum. Layers 3 and 5 have not begun.

### Named results

- **The homotopy sequence of a Kan fibration** — a Kan fibration of simplicial sets has a connecting map from the homotopy groups of the base to those of the fibre ([`HomotopySequence.δ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ)), and the long sequence is exact at the base, the total space and the fibre ([`δ_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ_eq_one_iff)).
- **The first-column fibration of the symplectic groups** — sending a quaternionic unitary matrix to its first column is a locally trivial Serre fibration `Sp(n) → Sp(n+1) → S^(4n+3)` ([`quaternionUnitaryFirstColumn_mem_serreFibrations`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/FirstColumn.html#TauCeti.quaternionUnitaryFirstColumn_mem_serreFibrations)), so the block inclusion `Sp(n) → Sp(n+1)` is `(4n+2)`-connected ([`isNConnected_unitaryOneBlockSucc_quaternion`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/SimplyConnected.html#TauCeti.isNConnected_unitaryOneBlockSucc_quaternion)).
- **Anodyne extensions are Kan–Quillen trivial cofibrations** — with weak equivalences defined through geometric realization, every anodyne extension is a weak equivalence ([`anodyneExtensions_le_trivialCofibrations`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/Realization.html#SSet.modelCategoryQuillen.anodyneExtensions_le_trivialCofibrations)).
- **Joyal's characterization of equivalences** — an edge of a quasicategory is an equivalence exactly when every outer horn `Λ[n+2, 0]` beginning with it can be filled, as in HTT Proposition 1.2.4.3 ([`isEquivalence_iff_hornFilling_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.html#SSet.Edge.isEquivalence_iff_hornFilling_zero)).
- **The mapping-space criterion for limits** — a cone in a quasicategory is a limit exactly when postcomposition induces weak equivalences of mapping spaces, as in HTT Lemma 4.2.4.3 ([`isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/MappingSpace.html#SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp)).

### Notable definitions and infrastructure

- **Reduced cohomology theories** ([`ReducedCohomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/ReducedCohomologyTheory.html#TauCeti.ReducedCohomologyTheory)). Integer-graded functors on the [pointed CW homotopy category](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/PointedHomotopyCat/CWComplex.html#TauCeti.PointedCWHomotopyCat) with suspension isomorphisms, cofibre exactness and the wedge axiom. They make G1's axioms precise before any spectral model exists.
- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). The smash product and function spectra come from general module theory. [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum), the intended fibrant objects of the stable structure, are characterized by mapping spaces.
- **Cone models for slices** ([`sliceModelIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Slice/Model.html#SSet.sliceModelIso)). The slice `X_{/y}` and coslice `X_{x/}` are identified with explicit models built from simplices of `X` ending or starting at a fixed vertex. Each contracts onto its cone point, projects to `X` by a right or left fibration, and contains the corresponding mapping space, which gives G2.11's later slice arguments something concrete to work with.

### Roadmap coverage

**Layer 1 is partial.** G1.1 has the CW structure on wedges, the pointed CW homotopy category with wedges as coproducts, and reduced cohomology theories with their morphisms. Reduced homology theories, unreduced theories on CW pairs, and compatibility of morphisms with connecting maps are missing. G1.2 has `Hᵢ(X) ≅ H̃ᵢ(X₊)` and the split augmentation, but not the quotient comparison or the reduced/unreduced equivalence. G1.3 has the reduced mapping cone and the identification of the next cofibre with `ΣX`, but no Puppe sequence or Mayer–Vietoris. G1.4–G1.7 are untouched.

**Layer 2 is partial.** G2.2 is done except for the model-theoretic transfer. G2.1, G2.3 and G2.10 have their factorization, enrichment and fibration pieces, but no model category. G2.5 and G2.7 have only point-set pieces, and G2.9 has early bar-construction groundwork. G2.11 has extensive quasicategorical theory, including uniqueness of [coCartesian transport](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/CoCartesian/Uniqueness.html#SSet.CoCartesianTransport.exists_isEquivalence) up to equivalence, but none of its model-categorical milestones. G2.4, G2.6 and G2.8 are untouched.

**Layer 4 is partial.** G4.0a has the topology of `Sp(n)`, its transitive action on `HPⁿ`, and `HP¹ ≅ S⁴`. The rest of G4.0 and G4.1–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Puppe sequence and the rest of G1.1.** With the cofibre of `Y → C_f` identified as `ΣX`, iterating gives the Puppe sequence and its long exact sequence for reduced theories. Reduced homology and unreduced theories still need definitions; none of this needs spectra.
- **The Kan–Quillen model structure.** It remains to show that a monomorphism which is a weak equivalence is anodyne.
- **The level and stable model structures on spectra.** The factorizations, enrichment and Ω-spectra are in place. The level structure needs Kan–Quillen; the stable one localizes it.
- **Relative slice fibrations and the Joyal model (G2.11).** [Join data extend across inner horns](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Join/Data.html#SSet.JoinData.exists_precomp_horn_ι_eq), which is the input to the join horn filtration (HTT 2.1.2). The supplied material does not show that the relative slice projection of an inner fibration is a left or right fibration. After that come the Bergner and Joyal models, and straightening and Cat∞ depend on them.
- **The rest of G4.0a.** What remains is the CW structure on `HPⁿ` with Hopf attaching maps, quaternionic Grassmannians, and the classification of quaternionic bundles. That classification needs G2.9's join classifier.
