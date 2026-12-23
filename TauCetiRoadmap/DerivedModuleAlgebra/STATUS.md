<!--tauceti-status:v1 {"roadmap":"DerivedModuleAlgebra","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"⊗^L exactness and symmetric monoidal structure, Lπ_!F comparison, five-term sequence for double complexes (§0.26), §0.2.2, Dold–Puppe on D^(≤0)","state":"partial"},{"id":"Layer 2","remaining":"the full cotangent complex (§0.4) and everything built on it, §§0.6–0.25","state":"partial"},{"id":"Layer 3","remaining":"completion for finitely generated ideals and derived Nakayama (§1.3), §§1.4–1.6, laws of §1.7, §1.8 headline, §§1.9–1.14","state":"partial"},{"id":"Layer 4","remaining":"retracts, pseudo-coherence, Tor amplitude, compatible finite-free models, strict tower limits, effectivity","state":"partial"},{"id":"Layer 5","remaining":"the completion adjunction, and the complex and equivariant forms of §1.M.1","state":"partial"}],"readme_sha":"004778b7eb99b672733aa5562affffe3061f6ac333e50d710941d22dd2a57d33","roadmap":"DerivedModuleAlgebra","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: DerivedModuleAlgebra

This file documents the status of the DerivedModuleAlgebra roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is finished. Matlis duality for modules is complete apart from the completion adjunction. The derived tensor product, derived base change and the derived tensor–Hom adjunction are in place, but `⊗^L` has no associator or symmetry yet. Derived completion exists for a single element but not for a general finitely generated ideal. Simplicial comparisons, perfect complexes and complete flatness are partly built. The cotangent complex, effectivity and §§1.4–1.6, 1.9–1.14 have not begun.

### Named results

**The derived tensor–Hom adjunction** — for every `L` in `D(A)`, [derived tensoring with `L` is left adjoint to `RHom_A(L, −)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.html#TauCeti.nonempty_derivedTensorHomAdj), with no boundedness or perfectness assumed on `L`.

**Matlis duality over the completion** — over any Noetherian local ring, with any residue field, `Hom(−, E)` into the injective hull of the residue field is [an exact anti-equivalence between Artinian `R`-modules and finitely generated `R̂`-modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/MatlisDuality/Completion.html#TauCeti.IsInjectiveEnvelope.adicCompletionMatlisDuality).

**The Dold–Puppe theorem** — [any functor, additive or not, carries quasi-isomorphisms between degreewise projective simplicial objects to quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DoldKan/Projective/WeakEquivalences.html#CategoryTheory.SimplicialObject.quasiIso_whiskering_of_projective).

**Existence of the derived tensor product** — the totalised tensor product of possibly unbounded complexes [has a left derived bifunctor](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor.html#TauCeti.hasLeftDerivedFunctor₂_tensor) computed on K-flat models. It is now stated for braided monoidal abelian categories, modules included.

**Roby representability** — composition with the universal law [identifies linear maps `Γ^d_R(M) → N` with homogeneous degree-`d` polynomial laws `M → N`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Representability.html#DividedPowerAlgebra.homogeneousLawEquiv), with no flatness assumed on `M`.

### Notable definitions and infrastructure

- The [K-flat left derivability structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/DerivabilityStructure.html#CochainComplex.KFlat.isLeftDerivabilityStructure_localizerMorphism) derives any functor on complexes that inverts quasi-isomorphisms between K-flat complexes. K-flat complexes are now also [closed under tensor products](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/Basic.html#CochainComplex.isKFlat_tensor) without boundedness, so iterated derived tensor products can be computed on K-flat models.
- [Derived completion at a multiplicative set `S`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompletionAt) makes the derived `S`-complete objects [a reflective subcategory of `D(A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompleteAtReflective). For the powers of `f` this [is derived `(f)`-completeness](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompleteAt_powers), which gives the §1.3 reflector for principal ideals.
- [Perfect complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/Basic.html#TauCeti.DerivedDeRham.IsPerfect) form a triangulated subcategory of `D(A)`. They are [compact](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/Compact.html#TauCeti.DerivedDeRham.IsPerfect.isCompactForCoproducts) and [preserved by derived base change](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/BaseChange.html#TauCeti.DerivedDeRham.IsPerfect.baseChange).

### Roadmap coverage

**Layer 0** is done. Layers 1–5 are partial.

- **Layer 1.**
  - Lazard's theorem (§0.2.1) is done.
  - §0.2 has existence, flat-model comparisons, unitors, the base-change adjunction and closure of K-flat complexes under tensor products. Exactness in each variable and the symmetric monoidal structure were not found.
  - §0.1 proves the standard resolution resolves, but lacks the `Lπ_!F` comparison.
  - §0.3 has Dold–Puppe invariance and additive agreement at chain level, not yet a functor on `D^(≤0)`.
  - §S.1 has its second page, and both filtrations of a bicomplex have [edge maps](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Bicomplex/Edge.html#HomologicalComplex₂.rowFiltrationEdge) and collapse criteria. The [five-term sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/FirstQuadrant.html#CategoryTheory.SpectralSequence.Convergence.fiveTerm_exact) exists for abstract first-quadrant spectral sequences, but not in the double-complex form of §0.26.
  - §0.2.2 is untouched.
- **Layer 2** has only §0.5, on square-zero extensions.
- **Layer 3.**
  - §1.1 has exactness of the derived limit but not compatibility with the homotopy-square tower maps.
  - §1.1.1 is done except naturality in `L`.
  - §1.2 is done except closure under derived limits.
  - §1.3 has its reflector only for principal ideals. Derived Nakayama exists for modules but not in `D(A)`.
  - §1.7 has definitions and test cases, not its completion and base-change laws.
  - §1.8 has only its definition.
  - §§1.4–1.6 and 1.9–1.14 are untouched.
- **Layer 4** has perfect complexes with shifts, triangles, compactness and base change, plus unit reflection for ring tower limits. Retracts, pseudo-coherence and Tor amplitude in `D(A)`, finite models and effectivity were not found.
- **Layer 5** has the module-level duality of §1.M.2 apart from the completion adjunction. §1.M.1 lacks its complex and equivariant forms.

## The frontier

- **Monoidal structure on `⊗^L`** (§0.2). Unitors and K-flat closure under tensor products are in place. The associator, symmetry, coherence and exactness in each variable remain, as does naturality of the tensor–Hom adjunction in `L` (§1.1.1).
- **The completion adjunction** (§1.M.2). It remains to show `Hom_{R̂}(N̂, E) ≅ Hom_R(N, E)` for finite `N`. The [double-dual description of `N̂`](https://taucetiproject.org/docs/TauCeti/RingTheory/MatlisDuality/Completion/Basic.html#TauCeti.IsInjectiveEnvelope.adicCompletionEquivBidualOfFinite) is already present.
- **Derived completion for finitely generated ideals** (§1.3). The reflector exists for one element. What remains is `Λ_I` for `I = (f₁, …, f_r)`, its independence of generators, and derived Nakayama in `D(A)`. §§1.4, 1.10 and the descent statements wait on these.
- **Non-additive derived functors on `D^(≤0)`** (§§0.1, 0.3). Dold–Puppe has to become a resolution-independent functor, and polynomial resolutions must be compared through `Lπ_!F`, before the cotangent complex (§0.4).
- **Finite models for perfect systems** (§1.E.0). Retracts, pseudo-coherence and Tor amplitude come first, then compatible finite-free models and their strict tower limits, then effectivity (§1.E.1).
