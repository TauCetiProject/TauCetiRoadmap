<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"unreduced theories on CW pairs and E(X,A) ≅ Ẽ(X/A), the Puppe sequence and Mayer-Vietoris, G1.4-G1.6, and G1.7's E*(S¹) and σ² = 0","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen model and properness (G2.12), level/stable structures, G2.4, G2.6, G2.8, most of G2.9, and G2.11's Joyal, marked and Bergner models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP^n CW structure, quaternionic Grassmannians and bundle classification, G4.0b, G4.2's Thom space comparisons, and G4.1, G4.3-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"025bf092d7498fb9ba801f913b7b9847c8e947a2a585616f80643b538fa8d4bd","roadmap":"GeneralizedCohomology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Reduced homology and cohomology theories on pointed CW complexes are defined and evaluated on spheres. Symmetric spectra are nearly complete at the point-set level. G2.11's native quasicategory theory now covers right Kan extensions, localizations and symmetric monoidal nerves. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category and no represented theory yet. Layers 3 and 5 have not begun.

### Named results

- **Suspension on spheres** — for any reduced cohomology theory, applying the suspension isomorphism `r` times identifies `Eⁿ(Sʳ)` with `Eⁿ⁻ʳ(S⁰)` ([`sphereIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/Sphere.html#TauCeti.ReducedCohomologyTheory.sphereIso)).
- **The homotopy sequence of a Kan fibration** — a Kan fibration of simplicial sets has a long exact sequence of homotopy groups with a combinatorial [connecting map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/KanComplex/HomotopySequence.html#SSet.KanComplex.HomotopySequence.δ).
- **Serre fibrations are detected by singular complexes** — a map of spaces is a Serre fibration exactly when its singular map is a Kan fibration ([`mem_serreFibrations_iff_fibration_toSSet_map`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/SerreFibration.html#TauCeti.TopCat.mem_serreFibrations_iff_fibration_toSSet_map)).
- **Existence of right Kan extensions** — in a quasicategory with limits, every diagram has a pointwise right Kan extension along any map into a quasicategory, which generalizes HTT 4.3.2.13 beyond full subcategories ([`exists_isRightKanExtension_of_hasLimitsOfSize`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/RightKanExtension/Basic.html#SSet.exists_isRightKanExtension_of_hasLimitsOfSize)).
- **Existence of localizations** — every simplicial set has a localization at any set of its edges with a quasicategory as target. It is built by attaching walking equivalences ([`exists_isLocalization`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Localization/Existence.html#SSet.exists_isLocalization)).

### Notable definitions and infrastructure

- **Reduced homology and cohomology theories** ([`ReducedHomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/HomologyTheory.html#TauCeti.ReducedHomologyTheory), [`ReducedCohomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/CohomologyTheory.html#TauCeti.ReducedCohomologyTheory)). Both live on the pointed CW homotopy category, where spheres are objects and `ΣSⁿ ≅ Sⁿ⁺¹`. Homology sends wedges to direct sums.
- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). They come with free spectra, a smash product, Eilenberg–MacLane spectra and a level factorization system. [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum) are characterized by mapping spaces.
- **Cartesian fibrations and mapping spaces** ([`CartesianFibration`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Basic.html#SSet.CartesianFibration)). Cartesian edges compose, are stable under base change and satisfy [the mapping-space criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Cartesian/MappingSpace.html#SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison) (HTT 2.4.4.3). Right mapping spaces are functorial up to homotopy, and adjunctions [induce weak equivalences](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Adjunction/MappingSpace.html#CategoryTheory.Bicategory.Adjunction.isWeakHomotopyEquivalence_map_comp_precomp) of them.

### Roadmap coverage

**Layer 1 is partial.** G1.1 has CW wedges and reduced theories with their morphisms, but no unreduced theories on CW pairs. G1.2 has `Hᵢ(X) ≅ H̃ᵢ(X₊)` and the natural split augmentation `Eⁱ(X) ≅ Eⁱ(*) ⊕ Ẽⁱ(X)` for pretheories. Pretheories also have exact pair sequences and a [five-lemma comparison](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EilenbergSteenrod/Comparison.html#TopPair.HomologyPretheory.Hom.isIso_homₚ_app) on relative groups. G1.2 lacks the comparison `Eⁿ(X,A) ≅ Ẽⁿ(X/A)` and the equivalence of reduced and unreduced theories. G1.3 has the mapping cone and its next cofibre `ΣX`, but no Puppe sequence or Mayer–Vietoris. G1.7 has the sphere identification in reduced form only, without `E*(S¹)` or `σ² = 0`. G1.4–G1.6 are untouched.

**Layer 2 is partial.** G2.2 is done except the model-theoretic transfer. G2.1 has both factorization systems but no Kan–Quillen model category. G2.3, G2.10 and G2.11 have substantial pieces. G2.11's native theory now includes localizations, the inner anodyne factorization system, symmetric monoidal nerves of symmetric monoidal categories and left-tensored quasicategories over `LM^⊗`, but none of its model-categorical milestones. G2.5, G2.7 and G2.9 have only groundwork. G2.4, G2.6, G2.8 and G2.12 are untouched.

**Layer 4 is partial.** G4.0a has the topology of `Sp(n)`, the fibration `Sp(n) → Sp(n+1) → S^(4n+3)`, the transitive action on `HPⁿ` and `HP¹ ≅ S⁴`. The Thom space `D(E)/S(E)` that G4.2 uses exists, as a CW complex over a CW base, with its rank-zero case. G4.2's suspension, smash and compactification comparisons and G4.1, G4.3–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Kan–Quillen model structure.** Both factorization systems exist, and weak homotopy equivalences are [Kan–Quillen weak equivalences](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/Realization.html#SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence). What remains is to show that every monomorphic weak equivalence is anodyne, to assemble the model category, and then to prove G2.12's properness.
- **Unreduced theories and the Puppe sequence (G1.1–G1.3).** What remains is to define unreduced theories on CW pairs, compare `Eⁿ(X,A)` with `Ẽⁿ(X/A)`, and iterate the cofibre identification into the Puppe sequence and Mayer–Vietoris. This would also give the roadmap's `Ẽⁿ(Sʳ) ≅ Eⁿ⁻ʳ(*)`.
- **The Joyal model (G2.11).** Slice invariance, outer-horn criteria and the inner anodyne factorization system are in place. What remains is model recognition for categorical equivalences and the proof that the fibrant objects are exactly the quasicategories.
- **Left Kan extensions and straightening (G2.11).** Left Kan extensions and HTT 5.2.7.12 are not established. The homotopy presheaf of a right fibration lands only in the homotopy category of spaces, so the comparison with `Fun(S^op, Spaces)` remains.
- **The rest of G4.0a.** The CW structure on `HPⁿ`, quaternionic Grassmannians and the classification of quaternionic bundles remain. The classification needs G2.9's join classifier.
