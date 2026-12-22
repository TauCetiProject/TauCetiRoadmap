<!--tauceti-status:v1 {"roadmap":"FusionExtensionsAndBrauerPicard","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invertible bimodule categories (0.1), BrPic and its 2-group, restricting the centre equivalence to invertibles, the k× identification, and Picard 2-groups (0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"77df681a4e870796760d994e521448b01f50b725db1d3ef365f47e0f2b464e9f","roadmap":"FusionExtensionsAndBrauerPicard","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: FusionExtensionsAndBrauerPicard

This file documents the status of the FusionExtensionsAndBrauerPicard roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has only just begun. The one piece in place belongs to Layer 0: the Drinfeld centre is identified with the bimodule endofunctors of the regular bimodule. Invertible bimodule categories, BrPic(C), the Picard 2-group, the centre comparison, both obstructions and every crossed-extension target are not yet present in the tree.

### Named results

- **The centre as bimodule endofunctors of the regular bimodule** — for a monoidal category C, the Drinfeld centre Z(C) is equivalent to the category of C-bimodule endofunctors of C. A central object goes to tensoring on the right with it, and a bimodule endofunctor F goes to F(𝟙) with a half-braiding built from its lineators ([`centerEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/RegularBimodule.html#TauCeti.RegularBimoduleFunctor.centerEquivalence)).

### Notable definitions and infrastructure

- **Bimodule endofunctors of the regular bimodule** — functors C → C with coherent left and right lineators for the two tensor actions, which commute through the associator. They form a category with [lineator-compatible natural transformations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/RegularBimodule.html#TauCeti.RegularBimoduleFunctor.Hom) as morphisms. This is the carrier on which §0.2 will single out autoequivalences ([`RegularBimoduleFunctor`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/RegularBimodule.html#TauCeti.RegularBimoduleFunctor)).
- **Strengthening lax linear functors** — a lax right-linear functor whose lineators are invertible becomes right-linear ([`RightLinear.ofLaxRightLinear`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/LinearFunctor.html#CategoryTheory.Functor.RightLinear.ofLaxRightLinear)). With it, the regular left and right actions of C on itself are packaged as linear-functor structures that later bimodule-category work can reuse.

### Roadmap coverage

Layer 0 is partial. Of §0.2, only the comparison between the centre and regular-bimodule endofunctors exists. It is not yet restricted to autoequivalences and invertible central objects, and it is not yet natural under conjugation by invertible bimodules. The k× identification of automorphisms of the identity equivalence is also missing. §0.1 (invertible bimodule categories and transport), the BrPic group and its categorical 2-group, and §0.3 (Picard 2-groups and α-induction) have not begun. Searches for invertible bimodule categories, Brauer–Picard and Picard 2-groups, and α-induction found only algebra-level invertible bimodules and modules, which are not the categorical objects this layer needs. Layers 1 through 4 are untouched. The index has nothing yet on centre transport to Aut_br(Z(C)), metric or Lagrangian computations for Vec_A, faithfully graded fusion extensions, product systems, O₃ or O₄, the Pontryagin–Whitehead map, braided G-crossed extensions or Tambara–Yamagami realisations.

## The frontier

- **Invertible central objects as regular-bimodule autoequivalences (§0.2)** — restrict the centre equivalence to autoequivalences on one side and invertible objects of Z(C) on the other. Then prove naturality under conjugation by invertible bimodules, which supplies the coefficient action on Z_inv used by O₃.
- **Invertible bimodule categories (§0.1)** — define C-D bimodule categories with inverse witnesses under the balanced product, as equivalences of bimodules and not merely of underlying categories. This waits on the balanced bimodule products of TensorMoritaAndCentres Layers 0–2.
- **BrPic(C) and its categorical 2-group (§0.2)** — build the group of equivalence classes of invertible C-C bimodules, its 2-group and 1-group truncation, and the identification of the top homotopy group with k× via End(𝟙) = k. This needs §0.1.
- **Picard 2-group of a braided category (§0.3)** — the induced right action, the two α-induction functors and ∂_M, with the isomorphism to Aut_br(B) proved only under nondegeneracy. This needs §§0.1–0.2 and BraidedFusionAndModularData.
- **Faithful gradings and O₃ (Layer 2)** — this cannot start before Layer 0 supplies invertible bimodules and the Z_inv coefficient action.
