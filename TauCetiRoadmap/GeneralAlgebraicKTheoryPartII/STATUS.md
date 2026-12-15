<!--tauceti-status:v1 {"roadmap":"GeneralAlgebraicKTheoryPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Thomason–Neeman localization; needs enhanced stable categories and nonconnective K-theory from suppliers","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"James theorem, CW structure of J(W), stable James splitting, telescopes and Theorem A; only parts of §4.30b have landed","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1cbbdacd33b86a9befde754cf52a8e3d53679941d5f84986dddb503ace97d07d","roadmap":"GeneralAlgebraicKTheoryPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: GeneralAlgebraicKTheoryPartII

This file documents the status of the GeneralAlgebraicKTheoryPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work so far is on the James reduced product of §4.30b, the one part of the roadmap that the README says can be stated in Lean without spectral foundations. There, the topological-monoid structure and several properties of the James map are proved, but the James theorem itself is not established in the material available here. The chromatic and K-theoretic content of Layers 0–9 (Theorem A, the vanishing theorem, purity, redshift and what follows from them) has not begun.

### Named results

- **The James reduced product is a topological monoid** — for a Hausdorff CW complex W with countably many cells, concatenation on J(W) is continuous for the ordinary product topology, as §4.30b asks ([`JamesReducedProduct.continuousMul`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/TopologicalMonoid.html#TauCeti.JamesReducedProduct.continuousMul)). The same holds for any Hausdorff k_ω-space ([`continuousMul_of_isCoherentWith`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/TopologicalMonoid.html#TauCeti.JamesReducedProduct.continuousMul_of_isCoherentWith)).
- **Injectivity of the James map** — a reduced word is determined by its image in the Moore loops on the reduced suspension, the concatenation of the Moore meridians through its letters ([`jamesMap_injective`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/JamesMap.html#TauCeti.JamesReducedProduct.jamesMap_injective)).
- **Independence of the time function** — two choices of the function d vanishing exactly at the basepoint give James maps that are homotopic through continuous monoid homomorphisms ([`jamesMap_homotopicWith`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/JamesMap.html#TauCeti.JamesReducedProduct.jamesMap_homotopicWith)).
- **Naturality of the James map** — for a based map g, the two routes from J(X) to the Moore loops on ΣY are homotopic through continuous monoid homomorphisms ([`jamesMap_comp_map_homotopicWith`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/JamesMap.html#TauCeti.JamesReducedProduct.jamesMap_comp_map_homotopicWith)).
- **Hausdorffness of the James reduced product** — J(W) is Hausdorff for every completely regular T₁ space W, which covers metric spaces and Hausdorff CW complexes ([`JamesReducedProduct.instT2Space`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/JamesReducedProduct/Hausdorff.html#TauCeti.JamesReducedProduct.instT2Space)).

### Notable definitions and infrastructure

- **Countable CW complexes are k_ω-spaces** — such a complex is an increasing union of compact sets, each a finite union of closed cells, and carries the coherent topology ([`exists_isCoherentWith_monotone_isCompact`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Countable.html#TauCeti.exists_isCoherentWith_monotone_isCompact)). Together with [products of k_ω-spaces](https://taucetiproject.org/docs/TauCeti/Topology/Coherent.html#Topology.IsCoherentWith.prod), this is what turns separate continuity of multiplication into joint continuity on J(W)×J(W).
- **Hausdorff reduced suspensions and Moore loop spaces** — the reduced suspension of a completely regular T₁ space is Hausdorff ([`ReducedSuspension.instT2Space`](https://taucetiproject.org/docs/TauCeti/Topology/Constructions/ReducedSuspension.html#TauCeti.ReducedSuspension.instT2Space)), and so are the Moore path and loop spaces of a Hausdorff space ([`MooreLoopSpace.instT2Space`](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore.html#TauCeti.MooreLoopSpace.instT2Space)). These make the target of the James map a reasonable space for the homotopy-theoretic comparison.

### Roadmap coverage

Layer 4 is partial, and only in §4.30b. That section has the topological monoid for countably many cells, Hausdorffness, and the James map's injectivity, independence of choices and naturality up to homotopy. The definition of J(W), its functoriality and the James map predate the evidence available here and are used by this work. The following are not established in the material available here: the universal property, the CW structure and filtration quotients, the comparison of j with the unit W→ΩΣW, and the James theorem. The rest of Layer 4 has not begun, including the telescopes, the Bousfield–Kuhn functor, the stable James splitting of §4.30c and Theorem A. Layers 0–3 and 5–9 are untouched. The README says each of them needs spectral or enhanced categorical carriers that the library does not yet have.

## The frontier

- **The James theorem** — for a connected Hausdorff CW complex W whose basepoint is a 0-cell, the James map J(W)→Ω^MΣW is a weak homotopy equivalence and then a homotopy equivalence. The README's route needs the tensor-algebra computation of H_*(J(W);F), the Bott–Samelson theorem and Whitehead's theorem for abelian spaces. These are prerequisites from the AlgebraicTopology roadmap (Stages 2, 5 and 8).
- **The CW structure of J(W)** — the cells are products of cells of W other than the basepoint, and the filtration quotients are J_rW/J_(r−1)W≅W^∧r. This is needed for the homology computation and for the connectivity of the stages used in §4.32.
- **The James map and the unit** — the restriction of j to J₁W≅W, compared with unit-interval loops, should be homotopic to W→ΩΣW. This is the last item in the James-map interface, and the homology argument for the James theorem uses it.
- **The universal property of J(W)** — continuous monoid maps J(W)→M correspond to based maps W→M. Whether this has been proved is not established here.
- **Everything beyond §4.30b** — the stable James splitting (§4.30c) and all chromatic and K-theoretic targets wait on spectra, the derived smash product and enhanced stable categories from GeneralizedCohomology, RefinedTraceMethods and EnhancedDerivedSheaves. Without those carriers they cannot yet be stated.
