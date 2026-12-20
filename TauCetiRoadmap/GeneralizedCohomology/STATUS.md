<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"unreduced theories on CW pairs (G1.1), G1.2's quotient comparison, the assembled Puppe sequence and Mayer-Vietoris, and G1.4-G1.7","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen model and its properness (G2.12), level/stable structures, G2.4, G2.6, G2.8, most of G2.9, and G2.11's Joyal, marked and Bergner models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP^n CW structure, quaternionic Grassmannians and bundle classification, G4.0b, and G4.1-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"025bf092d7498fb9ba801f913b7b9847c8e947a2a585616f80643b538fa8d4bd","roadmap":"GeneralizedCohomology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Reduced homology and cohomology theories on pointed CW complexes are defined, and symmetric spectra are nearly complete at the point-set level. G2.11's native quasicategory theory now reaches Cartesian fibrations and right Kan extensions. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category or represented theory yet. Layers 3 and 5 have not begun.

### Named results

- **The homotopy sequence of a Kan fibration** — a Kan fibration of simplicial sets has a [connecting map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ) from the homotopy groups of the base to those of the fibre, and the resulting long sequence is exact ([`δ_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ_eq_one_iff)).
- **Serre fibrations are detected by singular complexes** — a map of spaces is a Serre fibration exactly when its map of singular simplicial sets is a Kan fibration ([`mem_serreFibrations_iff_fibration_toSSet_map`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/SerreFibration.html#TauCeti.TopCat.mem_serreFibrations_iff_fibration_toSSet_map)).
- **The first-column fibration of the symplectic groups** — sending a quaternionic unitary matrix to its first column is a locally trivial Serre fibration `Sp(n) → Sp(n+1) → S^(4n+3)` ([`quaternionUnitaryFirstColumn_mem_serreFibrations`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Quaternion/Symplectic/FirstColumn.html#TauCeti.quaternionUnitaryFirstColumn_mem_serreFibrations)).
- **Joyal's characterization of equivalences** — an edge of a quasicategory is an equivalence exactly when every outer horn `Λ[n+2, 0]` beginning with it can be filled (HTT 1.2.4.3) ([`isEquivalence_iff_hornFilling_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.html#SSet.Edge.isEquivalence_iff_hornFilling_zero)).
- **Existence of right Kan extensions** — if a quasicategory has limits, then every diagram in it has a pointwise right Kan extension along any map into a quasicategory. This generalizes HTT 4.3.2.13 beyond full subcategories ([`exists_isRightKanExtension_of_hasLimitsOfSize`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/RightKanExtension/Basic.html#SSet.exists_isRightKanExtension_of_hasLimitsOfSize)).

### Notable definitions and infrastructure

- **Reduced homology and cohomology theories** ([`ReducedHomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/HomologyTheory.html#TauCeti.ReducedHomologyTheory), [`ReducedCohomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/CohomologyTheory.html#TauCeti.ReducedCohomologyTheory)). Both are defined on the [pointed CW homotopy category](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/PointedHomotopyCat/CWComplex.html#TauCeti.PointedCWHomotopyCat), and homology theories send wedges to [direct sums](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/HomologyTheory.html#TauCeti.ReducedHomologyTheory.wedgeIsoDirectSum).
- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). They have levelwise limits and colimits, free spectra, a smash product, Eilenberg–MacLane spectra and a level factorization system. [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum), the intended fibrant objects of the stable structure, are characterized by mapping spaces.
- **Cartesian fibrations** ([`CartesianFibration`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Basic.html#SSet.CartesianFibration)). Cartesian edges compose and are stable under base change. An edge is an equivalence [exactly when it is Cartesian and lies over an equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Equivalence.html#SSet.Edge.isEquivalence_iff_isCartesian_and_isEquivalence_map) (HTT 2.4.1.5). These are the inputs to the marked Cartesian models.

### Roadmap coverage

**Layer 1 is partial.** G1.1 has CW wedges, the pointed CW homotopy category, and reduced homology and cohomology theories with their morphisms. It lacks unreduced theories on CW pairs. G1.2 has `Hᵢ(X) ≅ H̃ᵢ(X₊)` and the split augmentation for homology pretheories. G1.3 has the reduced mapping cone and the identification of the next cofibre with `ΣX`, but no assembled Puppe sequence or Mayer–Vietoris. G1.4–G1.7 are untouched.

**Layer 2 is partial.** G2.2 is done except for the model-theoretic transfer. G2.1 has both factorization systems but no Kan–Quillen model category, so G2.12's properness has nothing to apply to yet. G2.3, G2.10 and G2.11 have substantial pieces. G2.11 has broad native quasicategory theory, now including right Kan extensions, the homotopy-category 2-functor, and the marked mapping spaces with their core comparison. It has none of the model-categorical milestones. G2.5, G2.7 and G2.9 have only groundwork, and G2.4, G2.6, G2.8 and G2.12 are untouched.

**Layer 4 is partial.** G4.0a has the topology of `Sp(n)`, its transitive action on `HPⁿ`, and `HP¹ ≅ S⁴`. The rest of G4.0 and G4.1–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Kan–Quillen model structure.** Both factorization systems are in place, and weak homotopy equivalences are [Kan–Quillen weak equivalences](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/Realization.html#SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence). What remains is to show that every monomorphism that is a weak equivalence is anodyne, assemble `kanQuillen_modelCategory`, and then prove G2.12's left and right properness. The level model structure on spectra waits on this.
- **The Puppe sequence and unreduced theories (G1.1–G1.3).** The cofibre of `Y → C_f` is `ΣX` with a known sign. What remains is to iterate this into the Puppe sequence and its long exact sequences, and to define unreduced theories on CW pairs.
- **The rest of G2.11's Kan-extension package.** Left Kan extensions, the functor-space universal property, composition, base change, mapping-space adjunctions and HTT 5.2.7.12 are not yet established.
- **Marked Cartesian models and the Joyal model (G2.11).** The marked cofibrations, marked anodyne extensions and marked mapping spaces exist. What remains is the Cartesian model over each base. The index does not show slice invariance under categorical equivalences (HTT 1.2.9.3), which the Joyal fibrancy argument needs.
- **The rest of G4.0a.** The CW structure on `HPⁿ` with Hopf attaching maps, quaternionic Grassmannians and the classification of quaternionic bundles all remain. That classification needs G2.9's join classifier.
