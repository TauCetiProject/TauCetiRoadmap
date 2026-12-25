<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived unit triangles, a monoidal structure on the base-change functor, and the model's split Grothendieck ring (1.3)","state":"partial"},{"id":"Layer 2","remaining":"identifying the model's fusion coefficients with N (2.4)","state":"partial"},{"id":"Layer 3","remaining":"classification (3.2), autoequivalences of the model and their kernel (3.3), comparison with Vec^ω_G (3.4)","state":"partial"},{"id":"Layer 4","remaining":"braided model from R-symbols (4.1), pre-R-symbols and model-level hexagon reductions (4.4), R-symbol extraction (4.2), braided classification (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. The monoidal model, extraction, monoidal reconstruction, the round trip, the generator reductions and the gauge group with its equivalences of models are all done. Partial are the model's base change and Grothendieck ring (1.3), its fusion coefficients (2.4), and everything in Layer 3 after 3.1. Braidings have only abstract hexagon lemmas, and rigidity and pivotal structures have not begun.

### Named results

- **Monoidal reconstruction**: a monoidal linear category with a split simple family and a normalized fusion basis is `R`-linearly monoidally equivalent to the model of its extracted F-symbols, with each model simple going to the corresponding `S_a` ([`Reconstruction.extractedEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Monoidal.html#TauCeti.FSymbols.Reconstruction.extractedEquivalenceMonoidal)).
- **The round trip**: extracting F-symbols from the model of `P` in its standard fusion basis returns `P` ([`standardFusionBasis_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/FusionBasis.html#TauCeti.FSymbols.standardFusionBasis_fSymbols)).
- **Gauge equivalence of models**: for a normalized gauge `g`, the models of `P` and `g • P` are monoidally equivalent, by the identity on graded bases and matrices ([`Model.gaugeEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Model.html#TauCeti.FSymbols.Model.gaugeEquivalenceMonoidal)). Conversely, extraction is gauge equivariant, so fusion bases with the same identification of the unit give F-symbols that differ by a gauge ([`FusionBasis.smul_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Extraction.html#TauCeti.FusionBasis.smul_fSymbols)).
- **Generator reduction of the pentagon**: if the pentagon equations hold whenever the fourth outer index is a generator, they hold at every label reachable from the generators, and the same holds in the first slot ([`PreFSymbols.pentagonAt_of_generators`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/GeneratorReduction.html#TauCeti.PreFSymbols.pentagonAt_of_generators)).
- **Monoidal automorphisms of the identity**: those of the model are the families `η : ι → Rˣ` with `η_c = η_a η_b` whenever `N_{ab}^c ≠ 0` ([`Model.monoidalAutEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/MonoidalAut.html#TauCeti.FSymbols.Model.monoidalAutEquiv)).

### Notable definitions and infrastructure

- **The model category** ([`Model.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.instMonoidalCategory)): graded bases with grade-wise matrices, monoidal and `R`-linear for F-symbols satisfying the pentagon. Its pentagon at four objects is [equivalent to the F-matrix pentagon](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.pentagon_iff) at the grades those objects occupy.
- **The group of relabelings and gauges** ([`FusionRules.RelabelingGaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Relabeling.html#TauCeti.FusionRules.RelabelingGaugeGroup)): the semidirect product of the normalized gauges and the automorphisms of the fusion rules, acting on F-symbols.
- **The constructor from generators** ([`FSymbols.ofGenerators`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/GeneratorReduction.html#TauCeti.FSymbols.ofGenerators)), with a first-slot mirror: it lets a pentagon be discharged by checking only the generator instances.

### Roadmap coverage

- **Layer 0 is done.** The index has no pre-R-symbols with pointwise hexagon predicates, which 4.4 uses.
- **Layer 1 is partial.** The model (1.1), its monoidal structure (1.2) and the generator reductions with their constructors (1.4) are done. Of 1.3, the composite rule for the standard bases is proved. The base-change functor between models exists and is additive and semilinear, full or faithful exactly when the ring map is surjective or injective, but it has no monoidal structure. The index has no derived unit triangles `F^{ubc}_d = F^{abu}_d = 1` and no identification of the model's split Grothendieck ring.
- **Layer 2 is partial.** Layers 2.1 to 2.3 are done, including the round trip. Layer 2.4 is done except for identifying the model's fusion coefficients with `N`.
- **Layer 3 is partial.** Layer 3.1 is done. Of 3.3, the monoidal automorphisms of the identity functor are classified. The surjection from relabelings and gauges onto autoequivalences, and its kernel, are absent, and so are the classification (3.2) and the comparison with `Vec^ω_G` (3.4).
- **Layer 4 is partial.** Only the abstract hexagon lemmas of 4.4, [at tensor products](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/HexagonTensor.html#CategoryTheory.MonoidalCategory.hexagon_forward_tensor_iff), exist. The braided model (4.1), R-symbol extraction (4.2) and braided gauge classification (4.3) have not landed.
- **Layers 5 and 6 are untouched.** A rotation calculus for exact pairings exists, but it is general infrastructure rather than a Layer 5 milestone.

## The frontier

- **Classification (3.2)**: show that two models are linearly monoidally equivalent exactly when their F-symbols differ by a relabeling followed by a gauge. Gauge equivalence of models, the round trip and gauge-equivariant extraction are the inputs. What remains is to show that an equivalence sends simples to simples, which defines the relabeling, and to put the pieces together.
- **Autoequivalences (3.3)**: build the homomorphism from relabelings and gauges onto the monoidal autoequivalences of the model, and show that its kernel is the gauges `∂η`. The classification of monoidal automorphisms of the identity is in place. Surjectivity needs 3.2.
- **Braidings from R-symbols (4.1)**: put a braiding on the monoidal model, and introduce the pre-R-symbols that the model-level hexagon reductions of 4.4 need.
- **Remaining parts of 1.3 and 2.4**: derive the unit triangles from the pentagon, make base change monoidal, and identify the model's Grothendieck ring and fusion coefficients with `N`.
- **Comparison with `Vec^ω_G` (3.4)**: identify the model of a 3-cocycle with the free part of `VecTwisted`, and show that cohomologous cocycles are gauge equivalent.
