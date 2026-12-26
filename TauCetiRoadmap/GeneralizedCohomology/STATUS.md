<!--tauceti-status:v1 {"roadmap":"GeneralizedCohomology","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"unreduced theories on CW pairs and E(X,A) ≅ Ẽ(X/A), the Puppe sequence and Mayer-Vietoris, G1.4-G1.6, and G1.7's E*(S¹) and σ² = 0","state":"partial"},{"id":"Layer 2","remaining":"Kan-Quillen model and properness (G2.12), level/stable structures, G2.4, G2.6, G2.8, most of G2.9, and G2.11's Joyal, marked and Bergner models and straightening","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"HP∞, quaternionic Grassmannians and bundle classification, G4.0b, G4.2's Thom space comparisons, and G4.1, G4.3-G4.6","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"025bf092d7498fb9ba801f913b7b9847c8e947a2a585616f80643b538fa8d4bd","roadmap":"GeneralizedCohomology","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: GeneralizedCohomology

This file documents the status of the GeneralizedCohomology roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Reduced homology and cohomology theories on pointed CW complexes exist and are evaluated on spheres. Symmetric spectra are nearly complete at the point-set level. G2.11's native quasicategory theory now has right Kan extensions, functorial localizations and objectwise limits in functor quasicategories. `HPⁿ` has its CW structure. Layers 1, 2 and 4 are partial. No model structure has been assembled, so there is no stable category and no represented theory yet. Layers 3 and 5 have not begun.

### Named results

- **Suspension on spheres** — for any reduced cohomology theory, applying the suspension isomorphism `r` times identifies `Eⁿ(Sʳ)` with `Eⁿ⁻ʳ(S⁰)` ([`sphereIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/Sphere.html#TauCeti.ReducedCohomologyTheory.sphereIso)).
- **Serre fibrations are detected by singular complexes** — a map of spaces is a Serre fibration exactly when its singular map is a Kan fibration ([`mem_serreFibrations_iff_fibration_toSSet_map`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/SerreFibration.html#TauCeti.TopCat.mem_serreFibrations_iff_fibration_toSSet_map)).
- **Existence of right Kan extensions** — in a quasicategory with limits, every diagram has a pointwise right Kan extension along any map into a quasicategory. This generalizes HTT 4.3.2.13 beyond full subcategories ([`exists_isRightKanExtension_of_hasLimitsOfSize`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/RightKanExtension/Basic.html#SSet.exists_isRightKanExtension_of_hasLimitsOfSize)).
- **Localizations and their universal property** — every simplicial set has a [localization](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Localization/Existence.html#SSet.exists_isLocalization) at any set of edges, and it can be chosen functorially in the pair `(C, W)`. A map to a quasicategory extends along it [exactly when it inverts `W`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Localization/Uniqueness.html#SSet.IsLocalization.exists_extension_iff).
- **Limits in functor quasicategories are objectwise** — a cone in `Fun(S, C)` is a limit exactly when every evaluation is one, so `Fun(S, C)` inherits the limits and colimits of `C` ([`isLimit_iff_forall_evalAt`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/Objectwise.html#SSet.slice.isLimit_iff_forall_evalAt)).

### Notable definitions and infrastructure

- **Reduced homology and cohomology theories** ([`ReducedHomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/HomologyTheory.html#TauCeti.ReducedHomologyTheory), [`ReducedCohomologyTheory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GeneralizedCohomology/Reduced/CohomologyTheory.html#TauCeti.ReducedCohomologyTheory)). Both live on the pointed CW homotopy category, where spheres are objects and `ΣSⁿ ≅ Sⁿ⁺¹`. Homology sends wedges to direct sums.
- **Symmetric spectra as sphere modules** ([`SymmetricSpectrum`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.html#TauCeti.SymmetricSpectrum)). They come with free spectra, a smash product, Eilenberg–MacLane spectra and a level factorization system. [Ω-spectra](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/OmegaSpectrum.html#TauCeti.SymmetricSpectrum.IsOmegaSpectrum) are characterized by mapping spaces.
- **The CW structure on `HPⁿ`** ([`cwComplex`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/QuaternionicProjective.html#TauCeti.QuaternionicProjectiveSpace.cwComplex)). It has one cell in each dimension `0, 4, …, 4n`, with explicit characteristic maps and skeleta. This is the cellular input that G4.0a asks for.

### Roadmap coverage

**Layer 1 is partial.** G1.1 has CW wedges and reduced theories with their morphisms, but no unreduced theories on CW pairs. G1.2 has `Hᵢ(X) ≅ H̃ᵢ(X₊)`, the natural split augmentation for pretheories and a [five-lemma comparison](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EilenbergSteenrod/Comparison.html#TopPair.HomologyPretheory.Hom.isIso_homₚ_app) on relative groups. It lacks `Eⁿ(X,A) ≅ Ẽⁿ(X/A)` and the reduced/unreduced equivalence. G1.3 has the mapping cone and its cofibre `ΣX`, but no Puppe sequence or Mayer–Vietoris. G1.7 has the sphere identification in reduced form only, without `E*(S¹)` or `σ² = 0`. G1.4–G1.6 are untouched.

**Layer 2 is partial.** G2.2 is done except the model-theoretic transfer. G2.1 has both factorization systems but no Kan–Quillen model category. G2.3, G2.10 and G2.11 have substantial pieces. G2.11 has Cartesian fibrations, right Kan extensions, localizations, objectwise limits, symmetric monoidal nerves and now weighted nerves and the last vertex map. It has none of its model-categorical milestones and no straightening. G2.5, G2.7 and G2.9 have only groundwork. G2.4, G2.6, G2.8 and G2.12 are untouched.

**Layer 4 is partial.** G4.0a has the topology of `Sp(n)`, the first-column fibration, the transitive action on `HPⁿ`, `HP¹ ≅ S⁴` and now the CW structure on `HPⁿ`. G4.2's Thom space `D(E)/S(E)` exists over a CW base. G4.2's comparisons and G4.1, G4.3–G4.6 are untouched.

**Layers 3 and 5 are untouched.**

## The frontier

- **The Kan–Quillen model structure.** A monomorphism into a Kan complex is [anodyne exactly when it is a weak homotopy equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/TrivialFibration.html#SSet.anodyneExtensions_iff_isWeakHomotopyEquivalence). What remains is the same statement for an arbitrary target, then assembling the model category and proving G2.12's properness.
- **Unreduced theories and the Puppe sequence (G1.1–G1.3).** Unreduced theories on CW pairs, the comparison of `Eⁿ(X,A)` with `Ẽⁿ(X/A)`, and the iterated cofibre sequence and Mayer–Vietoris all remain. These would also give the roadmap's `Ẽⁿ(Sʳ) ≅ Eⁿ⁻ʳ(*)`.
- **Straightening (G2.11).** The [weighted nerve](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Weighted.html#CategoryTheory.Functor.weightedNerve) and its comparison map from `N(E)` over `N(B)` exist, but nothing yet shows that the comparison is an equivalence. The [last vertex map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/CategoryOfSimplices.html#TauCeti.SSet.lastVertexMap) is not yet shown to be a localization. Left Kan extensions are not established.
- **The Joyal model (G2.11).** Slice invariance and the inner anodyne factorization system are in place. What remains is model recognition for categorical equivalences and the proof that the fibrant objects are exactly the quasicategories.
- **The rest of G4.0a.** `HP∞`, quaternionic Grassmannians with `HPⁿ ≅ Gr_ℍ(1, n+1)`, and the classification of quaternionic bundles remain. The classification needs G2.9's join classifier.
