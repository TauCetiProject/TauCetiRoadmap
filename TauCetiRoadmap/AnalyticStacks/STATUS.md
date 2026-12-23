<!--tauceti-status:v1 {"roadmap":"AnalyticStacks","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"both Liu-Zheng gluing theorems of 0.3; geometric setups, correspondences, the kernel bicategory and the six-functor formalism itself (0.1, 0.2, 0.4-0.13)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"analytic rings (2.1-2.9), rational localizations, the solid spectrum and its comparison with Spa (2.10), and 2.11","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"17e9993fd4a6e081c5293ccd57041a315b5cbf497c671ddcb290beadb0982142","roadmap":"AnalyticStacks","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: AnalyticStacks

This file documents the status of the AnalyticStacks roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done. In Layer 2, the topological half of 2.10 is in place: Stone duality for spectral spaces, and the fact that the lattice spectrum turns filtered colimits into limits. In Layer 0, Liu and Zheng's restricted nerves (0.3) have their definitions and API, but neither gluing theorem is proved. Analytic rings, analytic stacks and six-functor formalisms have not begun.

### Named results

- **Stone duality for spectral spaces**: taking quasi-compact open subsets is an equivalence between spectral spaces with spectral maps and the opposite of bounded distributive lattices ([`TauCeti.SpectralSpaceCat.stoneDuality`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/StoneDuality.html#TauCeti.SpectralSpaceCat.stoneDuality)).
- **Hochster's theorem**: every spectral space is homeomorphic to the space of prime filters of its lattice of quasi-compact opens ([`TauCeti.LatticeSpectrum.ofPointHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/StoneDuality.html#TauCeti.LatticeSpectrum.ofPointHomeomorph)).
- **The spectrum of a filtered colimit**: for a filtered diagram of bounded distributive lattices, the spectrum of the colimit is the limit of the spectra in spectral spaces ([`TauCeti.LatticeSpectrum.isLimitSpectralSpaceCatFunctorMapCone`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Limits/LatticeSpectrum.html#TauCeti.LatticeSpectrum.isLimitSpectralSpaceCatFunctorMapCone)). This is the topological input for the claim in 2.10 that the solid spectrum commutes with filtered colimits.
- **The restricted diagonal of Cpt_n**: Liu and Zheng's Example 4.28, that the restricted diagonal of the compactification bisimplex Cpt_n is the nerve of the poset {(i, j) : 0 ≤ i ≤ j ≤ n} ([`TauCeti.restrictedDiagonalCompactificationBisimplexIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/RestrictedDiagonal.html#TauCeti.restrictedDiagonalCompactificationBisimplexIso)).
- **Adjunctions in the 1-cell opposite**: adjunctions f ⊣ g in a bicategory correspond to adjunctions g.op ⊣ f.op in its 1-cell opposite, with the same unit and counit ([`CategoryTheory.Bicategory.Adjunction.opEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Adjunction/Opposite.html#CategoryTheory.Bicategory.Adjunction.opEquiv)). The self-duality of the kernel bicategory in 0.7 will need this swap to exchange suave and prim objects.

### Notable definitions and infrastructure

- **The spectrum of a bounded distributive lattice** ([`TauCeti.LatticeSpectrum`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/LatticeSpectrum.html#TauCeti.LatticeSpectrum)): the spectral space of prime filters, functorial as a [contravariant functor into spectral spaces](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/StoneDuality.html#TauCeti.LatticeSpectrum.spectralSpaceCatFunctor).
- **The restricted diagonal** ([`TauCeti.restrictedDiagonal`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/RestrictedDiagonal.html#TauCeti.restrictedDiagonal)): the simplicial set of maps from Cpt_n into a bisimplicial set. It comes with the [restriction map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/RestrictedDiagonal.html#TauCeti.restrictedDiagonalMap) from the ordinary diagonal. The first gluing theorem of 0.3 is the statement that this map is an equivalence.
- **The cartesian nerve** ([`TauCeti.cartesianNerve`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Cartesian.html#TauCeti.cartesianNerve)): its simplices are grids of pullback squares whose sides lie in two given classes of morphisms. It maps to the ordinary nerve [along the diagonal](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Cartesian.html#TauCeti.cartesianNerveToNerve), and the second gluing theorem of 0.3 is about it.

### Roadmap coverage

**Layer 0** is partial. Section 0.3 has its definitions and the full API the README lists for them. Neither gluing theorem is proved: the index has no `restrictedDiagonalMap_isEquivalence_hoFunctor` and no `cartesianNerveToNerve_isEquivalence_hoFunctor`. Bicategorical support for 0.7–0.8 has started: adjunctions in the 1-cell opposite, an adjunction built from a single triangle identity, and conjugates characterised by their counits. A search of the index finds no geometric setups, correspondences, three- or six-functor formalisms, kernel bicategory, or suave and prim maps (0.1, 0.2, 0.4–0.13).

**Layer 2** is partial. In 2.10, Stone duality and the limit result for filtered colimits are done, but rational localizations, the solid spectrum and its comparison with Spa are not. Nothing is established for 2.1–2.9 or 2.11: the index has no analytic rings, idempotent algebras or solid Huber rings.

**Layers 1 and 3–6** are untouched: the index has no six-functor formalism, analytic stacks, Betti stacks, nuclear modules, Fredholm analytic rings, cotangent complex of analytic rings or solid smoothness.

**Layer 7** is unassessed. The library has classical Cartier duality for finite locally free Hopf algebras, but nothing recognisable as the ∞-categorical statements of 7.1–7.7.

## The frontier

- **Liu and Zheng's first gluing theorem (0.3(1))**: prove that restriction from the diagonal to the restricted diagonal is a categorical equivalence, in the homotopy-category form the README states. The library now has [categorical equivalences of quasicategories](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/CategoricalEquivalence.html#SSet.QCat.IsCategoricalEquivalence), with two-out-of-three and stability under precomposition. Whether that covers all the E0.2–E0.3 calculus the proof needs is unclear.
- **The ordinary case of the second gluing theorem (0.3(2))**: show that the map from the cartesian nerve to the nerve is a categorical equivalence when every morphism factors as one class followed by the other. It needs cofinality (EnhancedDerivedSheaves E3.1).
- **Rational localizations (2.10)**: define A⟨f/g⟩_■ for a solid Huber ring and prove that rational localizations are open immersions, stable under base change and composition. This needs 2.5 and 2.9, and neither has begun.
- **The solid spectrum (2.10)**: the passage from lattice to space and its compatibility with filtered colimits are in place. What remains is the lattice of rational localizations, then the comparison with Spa(A, A⁺), which draws on AdicSpaces §§2.2 and 3.1.
- **Analytic rings (2.1–2.4)**: the basic definitions that the rest of Layer 2, and Layers 3–6, depend on.
