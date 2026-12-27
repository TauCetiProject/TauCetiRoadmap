<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived unit triangles, a monoidal structure on the base-change functor, and the model's split Grothendieck ring (1.3)","state":"partial"},{"id":"Layer 2","remaining":"identifying the model's fusion coefficients with N (2.4)","state":"partial"},{"id":"Layer 3","remaining":"classification (3.2), autoequivalences of the model and their kernel (3.3), comparison with Vec^ω_G (3.4)","state":"partial"},{"id":"Layer 4","remaining":"braided model from R-symbols (4.1), R-symbol extraction (4.2), braided gauge equivalence and classification (4.3), hexagon generator reductions on data (4.4)","state":"partial"},{"id":"Layer 5","remaining":"the converse (5.3): a rigid category's extracted data admits an involution with unit zigzag scalars","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the monoidal model, extraction, monoidal reconstruction with its round trip, the pentagon generator reductions and the gauge group are done, and the model is now rigid. Still partial: the classification and autoequivalences (3.2–3.4), braidings, which exist only at the level of matrix data, and the converse of rigidity (5.3). Pivotal and spherical structures (Layer 6) have not begun.

### Named results

- **Monoidal reconstruction**: a monoidal linear category with a split simple family and a normalized fusion basis is `R`-linearly monoidally equivalent to the model of its extracted F-symbols ([`Reconstruction.extractedEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Monoidal.html#TauCeti.FSymbols.Reconstruction.extractedEquivalenceMonoidal)).
- **The round trip**: extracting F-symbols from the model of `P` in its standard fusion basis returns `P` ([`standardFusionBasis_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/FusionBasis.html#TauCeti.FSymbols.standardFusionBasis_fSymbols)).
- **Rigidity of the model**: if the labels have an involution `a ↦ ā` with the unit occurring once in `ā ⊗ a` and the zigzag scalars units, the model is a rigid category ([`IsDuality.rigidCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Rigid.html#TauCeti.FSymbols.IsDuality.rigidCategory)). It rests on the **criterion for duality**: when the unit occurs in both products of `S_a` and `S_b`, `S_b` is a right dual of `S_a` exactly when one F-matrix entry is a unit ([`FusionBasis.nonempty_exactPairing_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Duality.html#TauCeti.FusionBasis.nonempty_exactPairing_iff)).
- **Gauge equivalence of models**: the models of `P` and `g • P` are monoidally equivalent, by the identity on graded bases and matrices ([`Model.gaugeEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Model.html#TauCeti.FSymbols.Model.gaugeEquivalenceMonoidal)), and extraction is gauge equivariant ([`FusionBasis.smul_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Extraction.html#TauCeti.FusionBasis.smul_fSymbols)).
- **Generator reduction of the pentagon**: pentagons with a generator in the fourth (or first) slot imply the pentagons at every reachable label ([`PreFSymbols.pentagonAt_of_generators`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/GeneratorReduction.html#TauCeti.PreFSymbols.pentagonAt_of_generators)).

### Notable definitions and infrastructure

- **The model category** ([`Model.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.instMonoidalCategory)): graded bases with grade-wise matrices, monoidal and `R`-linear for F-symbols satisfying the pentagon.
- **Pre-R-symbols** ([`PreRSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Defs.html#TauCeti.PreRSymbols)): invertible R-matrices without the hexagons, with pointwise hexagon predicates restated [as matrix identities](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Hexagon.html#TauCeti.PreRSymbols.hexagonForwardAt_iff_mul). The braided model and 4.4 need them.
- **The group of relabelings and gauges** ([`FusionRules.RelabelingGaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Relabeling.html#TauCeti.FusionRules.RelabelingGaugeGroup)): the semidirect product acting on F-symbols. Gauges also [act on F- and R-symbols together](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/RSymbols.html#TauCeti.FusionRules.gaugeGroup.instMulActionSigmaRSymbols), preserving both hexagons.

### Roadmap coverage

- **Layer 0 is done**, now including the pre-R-symbols with pointwise hexagon predicates.
- **Layers 1 and 2 are partial, each with one gap.** Of 1.3 the composite rule holds and a base-change functor exists. The index has no derived unit triangles `F^{ubc}_d = F^{abu}_d = 1`, no monoidal structure on base change and no identification of the model's split Grothendieck ring. Layer 2 lacks only the identification of the model's fusion coefficients with `N` (2.4).
- **Layer 3 is partial.** 3.1 is done, including the trivial action of coboundaries. For 3.2 the ingredients are in place: an object of the model with scalar endomorphisms is [isomorphic to exactly one simple](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Basic.html#TauCeti.FSymbols.Model.existsUnique_nonempty_iso_simple), extraction commutes with relabeling, and natural isomorphisms extend from a split simple family. The classification theorem is not there. In 3.3 only the monoidal automorphisms of the identity are classified, and 3.4 is absent.
- **Layer 4 is partial.** It has pre-R-symbols, the hexagons as matrix identities, gauge invariance of the hexagons, and the abstract hexagon lemmas at tensor products. There is no braided model (4.1), no R-symbol extraction (4.2), no braided gauge equivalence (4.3) and no generator reduction for the hexagon data (4.4).
- **Layer 5 is partial.** The criterion (5.1) and rigidity (5.2) are done. Of the converse (5.3) only the step that a dual pair of simples contains the unit exactly once has landed.
- **Layer 6 is untouched.** Nothing about pivotal structures on the model exists yet.

## The frontier

- **Classification (3.2)**: show that two models are linearly monoidally equivalent exactly when their F-symbols differ by a relabeling followed by a gauge. The fact that defines the relabeling, that each object with scalar endomorphisms is a single simple, is in place; what remains is the assembly with equivariant extraction and the round trip.
- **Braidings from R-symbols (4.1)**: braid the model using R-symbols, matching its hexagons on simples with the matrix identities already proved; then R-symbol extraction (4.2) and the hexagon reductions on data (4.4).
- **Converse of rigidity (5.3)**: show that a rigid category's extracted data admits an involution whose zigzag scalars are units.
- **Pivotal structures (6.1)**: on the rigid model, put pivotal structures in bijection with families of units satisfying the double-dual condition. The rotation matrices of the Conventions are needed.
- **Autoequivalences (3.3) and the remaining parts of 1.3, 2.4 and 3.4**: the surjection from relabelings and gauges onto autoequivalences with kernel `∂η` (which needs 3.2), the unit triangles, monoidal base change, the Grothendieck ring and fusion coefficients, and the comparison with `Vec^ω_G`.
