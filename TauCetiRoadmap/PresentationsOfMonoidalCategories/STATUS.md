<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the derived unit triangles F^{ubc}_d = F^{abu}_d = 1 and a monoidal structure on the base-change functor (1.3)","state":"partial"},{"id":"Layer 2","remaining":"identifying the model's fusion coefficients with N (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the surjection from relabelings and gauges onto autoequivalences of the model, with kernel the coboundaries (3.3)","state":"partial"},{"id":"Layer 4","remaining":"braided reconstruction (4.2), braided gauge equivalence and classification (4.3)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"pivotal structures (6.1), dimensions (6.2) and spherical structures (6.3); the double-dual matrix they need is in place","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 5 are done, and Layer 3 is done apart from the description of autoequivalences (3.3). Monoidal categories with a split simple family are now classified by their F-symbols up to relabeling and gauge. Braidings exist on the model and can be extracted, but braided reconstruction and braided classification are missing. Layers 1 and 2 each have small gaps, and pivotal and spherical structures (Layer 6) have not begun.

### Named results

- **The classification of models** — over a nontrivial commutative ring, two models are `R`-linearly monoidally equivalent exactly when their F-symbols differ by a relabeling of the fusion rules followed by a normalized gauge ([`Model.exists_linear_monoidal_equivalence_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Classification.html#TauCeti.FSymbols.Model.exists_linear_monoidal_equivalence_iff)).
- **Monoidal reconstruction** — a monoidal linear category with a split simple family and a normalized fusion basis is `R`-linearly monoidally equivalent to the model of its extracted F-symbols ([`Reconstruction.extractedEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Monoidal.html#TauCeti.FSymbols.Reconstruction.extractedEquivalenceMonoidal)). Extracting from a model in its standard basis [returns the original data](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/FusionBasis.html#TauCeti.FSymbols.standardFusionBasis_fSymbols).
- **Rigidity in terms of F-symbols** — a category with a fusion basis is rigid exactly when its labels have an involution `a ↦ ā` with the unit occurring once in `ā ⊗ a` and every zigzag scalar a unit ([`FusionBasis.nonempty_rigidCategory_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Rigidity.html#TauCeti.FusionBasis.nonempty_rigidCategory_iff)).
- **Comparison with `Vec^ω_G`** — the model of the F-symbols of a normalized 3-cocycle is monoidally equivalent to the free objects of `Vec^ω_G` ([`VecTwisted.modelEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/FSymbols.html#TauCeti.VecTwisted.modelEquivalenceMonoidal)), and cohomologous cocycles give gauge-equivalent F-symbols.
- **Extraction of R-symbols** — a braided category with a fusion basis has exactly one system of R-symbols expressing each fusion basis in the braided one ([`FusionBasis.existsUnique_rSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/RSymbols/Extraction.html#TauCeti.FusionBasis.existsUnique_rSymbols)). Conversely, R-symbols [braid the model](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Braiding/Basic.html#TauCeti.RSymbols.braidedCategory).

### Notable definitions and infrastructure

- **The model category** ([`Model.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.instMonoidalCategory)): graded bases with grade-wise matrices. It is monoidal and `R`-linear for F-symbols that satisfy the pentagon, and every classification and comparison statement above is about it.
- **The group of relabelings and gauges** ([`FusionRules.RelabelingGaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Relabeling.html#TauCeti.FusionRules.RelabelingGaugeGroup)): the semidirect product acting on F-symbols, whose orbits the classification identifies with equivalence classes of models.
- **The double-dual matrix** ([`IsDuality.doubleDual`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/DoubleDual.html#TauCeti.FSymbols.IsDuality.doubleDual)): `D^{ab}_c`, built from the rotation matrices, computes the double mate of each fusion basis vector. It is the matrix in the pivotal condition of 6.1.

### Roadmap coverage

- **Layers 0 and 5 are done.** Layer 5 now includes the converse (5.3).
- **Layer 1 is partial.** 1.1, 1.2 and the generator reductions (1.4) are done. Of 1.3, the composite rule holds and the model's split Grothendieck ring [has the fusion multiplicities as structure constants](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/GrothendieckRing.html#TauCeti.FSymbols.Model.splitK0Basis_mul_splitK0Basis). The index has no derived unit triangles `F^{ubc}_d = F^{abu}_d = 1`, and base change is a functor between models but not a monoidal one.
- **Layer 2 is partial**, lacking only the identification `fusionCoeff k = N` for the model (2.4).
- **Layer 3 is partial.** 3.1, 3.2 and 3.4 are done. For 3.3, the monoidal automorphisms of the identity are classified, there is a group of monoidal autoequivalences up to monoidal isomorphism, and coboundaries are exactly the gauges that come from automorphisms of the family. The surjection onto autoequivalences and the computation of its kernel are missing.
- **Layer 4 is partial.** The braided model (4.1) and the hexagon generator reductions (4.4) are done. 4.2 has extraction but not braided reconstruction, and 4.3 (braided gauge equivalence and classification) has nothing on the model.
- **Layer 6 is untouched**: no pivotal structure on the model exists yet.

## The frontier

- **Autoequivalences (3.3)**: show that relabelings and gauges map onto the linear monoidal autoequivalences of the model, with kernel the coboundaries `∂η`. The classification, the coboundary characterization and the [criterion for monoidal isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/FusionBasis/Functor/Natural.html#TauCeti.FusionBasis.exists_iso_isMonoidal_iff) are in place.
- **Pivotal structures (6.1)**: put pivotal structures on the rigid model in bijection with families of units `t` satisfying `t_a t_b • D^{ab}_c = t_c • 1`. The double-dual matrix now exists. Dimensions (6.2) and sphericality (6.3) follow from it.
- **Braided reconstruction and classification (4.2, 4.3)**: make the reconstruction equivalence braided, show that `Model P ≌ Model (g • P)` is braided, and carry the classification over to pairs `(P, R)`. 4.3 needs 3.3.
- **Unit triangles and monoidal base change (1.3)**: derive `F^{ubc}_d = F^{abu}_d = 1` from the triangle and pentagon, and make the base-change functor monoidal.
- **Fusion coefficients of the model (2.4)**: over a field, identify `fusionCoeff k` of the model with `N`. The model is already abelian and finite semisimple, with simple classes indexed by the labels.
