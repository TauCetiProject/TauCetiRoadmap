<!--tauceti-status:v1 {"roadmap":"DerivedModuleAlgebra","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived tensor exactness and monoidal structure, Lπ_!F comparison, double-complex edge maps and five-term sequence (§§S.1, 0.26), §0.2.2, Dold–Puppe on D^(≤0)","state":"partial"},{"id":"Layer 2","remaining":"the full cotangent complex (§0.4) and everything built on it, §§0.6–0.25","state":"partial"},{"id":"Layer 3","remaining":"completion for finitely generated ideals and derived Nakayama (§1.3), §§1.4–1.6, laws of §1.7, §1.8 headline, §1.9, §§1.11–1.14","state":"partial"},{"id":"Layer 4","remaining":"retracts, pseudo-coherence, Tor amplitude, compatible finite-free models, strict tower limits, effectivity","state":"partial"},{"id":"Layer 5","remaining":"the completion adjunction, and the complex and equivariant forms of §1.M.1","state":"partial"}],"readme_sha":"a9e87bb4db2b24c3591ffe193ccfe759a865a57c06dc8c7d2b5d2a1f2975683d","roadmap":"DerivedModuleAlgebra","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: DerivedModuleAlgebra

This file documents the status of the DerivedModuleAlgebra roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is finished, and Matlis duality for modules is complete apart from the completion adjunction. The derived tensor product, derived base change and the derived tensor–Hom adjunction are in place. Derived completion exists for a single element but not yet for a general finitely generated ideal. Simplicial comparisons, perfect complexes and complete flatness are partly built. The cotangent complex, effectivity and the new sections §§1.11–1.14 have not begun.

### Named results

**The derived tensor–Hom adjunction**: for every `L` in `D(A)`, [derived tensoring with `L` is left adjoint to `RHom_A(L, −)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.html#TauCeti.nonempty_derivedTensorHomAdj). No boundedness or perfectness is assumed on `L` (Stacks 0A65).

**Matlis duality over the completion**: over any Noetherian local ring, with any residue field, `Hom(−, E)` into the injective hull of the residue field is [an exact anti-equivalence between Artinian `R`-modules and finitely generated `R̂`-modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/MatlisDuality/Completion.html#TauCeti.IsInjectiveEnvelope.adicCompletionMatlisDuality).

**The Dold–Puppe theorem**: [any functor, additive or not, carries quasi-isomorphisms between degreewise projective simplicial objects to quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DoldKan/Projective/WeakEquivalences.html#CategoryTheory.SimplicialObject.quasiIso_whiskering_of_projective).

**Existence of the derived tensor product**: over any commutative ring, the totalised tensor product of possibly unbounded complexes [has a left derived bifunctor on `D(R)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensor.html#TauCeti.hasLeftDerivedFunctor₂_tensor), computed on K-flat models.

**Roby representability**: composition with the universal law [identifies linear maps `Γ^d_R(M) → N` with homogeneous degree-`d` polynomial laws `M → N`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Representability.html#DividedPowerAlgebra.homogeneousLawEquiv), with no flatness assumed on `M`.

### Notable definitions and infrastructure

- The [K-flat left derivability structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/DerivabilityStructure.html#CochainComplex.KFlat.isLeftDerivabilityStructure_localizerMorphism) derives any functor on complexes that inverts quasi-isomorphisms between K-flat complexes. The derived tensor product and its adjunctions were built through it.
- [Derived completion at a multiplicative set `S`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompletionAt) is the cone of evaluation `Hom_A(S⁻¹A, J) → J` on a K-injective replacement. It makes the derived `S`-complete objects [a reflective subcategory of `D(A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompleteAtReflective). For the powers of `f`, completeness at `S` [is derived `(f)`-completeness](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompleteAt_powers), which gives the §1.3 reflector for principal ideals.
- [Perfect complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect.html#TauCeti.DerivedDeRham.IsPerfect) form a triangulated subcategory of `D(A)` and are [preserved by derived base change](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/BaseChange.html#TauCeti.DerivedDeRham.IsPerfect.baseChange).

### Roadmap coverage

**Layer 0** is done. The other five layers are partial.

- **Layer 1.**
  - Lazard's theorem (§0.2.1) is done.
  - §0.2 has existence, the base-change adjunction and unitors. It lacks exactness in each variable and the symmetric monoidal structure.
  - §0.1 proves the standard resolution is a resolution but lacks the `Lπ_!F` comparison.
  - §0.3 has Dold–Puppe invariance and agreement for additive functors at chain level, not yet as a functor on `D^(≤0)`.
  - §S.1 has its second page.
  - The tree has a [five-term exact sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/FirstQuadrant.html#CategoryTheory.SpectralSequence.Convergence.fiveTerm_exact) for general first-quadrant cohomological spectral sequences. Its specialisation to double complexes, including the homological edge morphisms of the new §0.26, was not found.
  - §0.2.2 is untouched.
- **Layer 2** has only §0.5, on square-zero extensions.
- **Layer 3.**
  - §1.1 has exactness of the derived limit but not compatibility with the tower maps.
  - §1.1.1 is done except naturality in `L`.
  - §1.2 is done except closure under derived limits.
  - §1.3 has its reflector only for principal ideals. Finitely generated ideals and derived Nakayama in `D(A)` are open (derived Nakayama exists for modules).
  - §1.7 has its definitions and test cases but not the completion and base-change laws.
  - §1.8 has only its definition.
  - §§1.4–1.6, 1.9 and 1.11–1.14 are untouched.
- **Layer 4** has perfect complexes with shifts, triangles and base change, and unit reflection for ring tower limits. Retracts, pseudo-coherence and Tor amplitude in `D(A)`, finite models and effectivity are open.
- **Layer 5** has the module-level duality of §1.M.2, apart from the completion adjunction. §1.M.1 lacks its complex and equivariant forms.

## The frontier

- **The completion adjunction** (§1.M.2). The remaining step is `Hom_{R̂}(N̂, E) ≅ Hom_R(N, E)` for finite `N`. The [double-dual description of `N̂`](https://taucetiproject.org/docs/TauCeti/RingTheory/MatlisDuality/Completion/Basic.html#TauCeti.IsInjectiveEnvelope.adicCompletionEquivBidualOfFinite) is already present.
- **Derived completion for finitely generated ideals** (§1.3). The reflector exists for one element. What remains is `Λ_I` for `I = (f₁, …, f_r)`, its independence of generators, and derived Nakayama in `D(A)`. Much of Layer 3 waits on these, including §1.4 and the descent statements.
- **Non-additive derived functors on `D^(≤0)`** (§§0.1, 0.3). The Dold–Puppe construction has to become a resolution-independent functor, and polynomial resolutions have to be compared through `Lπ_!F`. Both precede the cotangent complex (§0.4).
- **Finishing the derived tensor product** (§§0.2, 1.1.1). What remains is exactness in each variable, the symmetric monoidal structure, and naturality of the tensor–Hom adjunction in `L`.
- **Finite models for perfect systems** (§1.E.0). Closure under retracts, pseudo-coherence and Tor amplitude come first, then compatible finite-free models and their strict tower limits, and only then effectivity (§1.E.1).
