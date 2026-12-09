<!--tauceti-status:v1 {"roadmap":"DerivedModuleAlgebra","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived tensor exactness and monoidal structure, Lπ_!F comparison, S.1 edge maps, §0.2.2, Dold–Puppe as a functor on D^(≤0)","state":"partial"},{"id":"Layer 2","remaining":"the full cotangent complex (§0.4) and everything built on it, §§0.6–0.25","state":"partial"},{"id":"Layer 3","remaining":"derived completion reflector and §§1.3–1.6, laws of §1.7, headline of §1.8, §1.9, tower-map compatibility of Rlim","state":"partial"},{"id":"Layer 4","remaining":"retracts, pseudo-coherence, Tor amplitude, compatible finite-free models, strict tower limits, effectivity","state":"partial"},{"id":"Layer 5","remaining":"the completion adjunction, and the complex and equivariant forms of §1.M.1","state":"partial"}],"readme_sha":"b084d8076bffbe4204890035c76805138a463af3b0289cb6c80a386d035f87f4","roadmap":"DerivedModuleAlgebra","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: DerivedModuleAlgebra

This file documents the status of the DerivedModuleAlgebra roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is finished. Matlis duality for modules is complete apart from the completion adjunction. The derived tensor product, derived base change and the derived tensor–Hom adjunction are all in place. The simplicial comparisons, derived completeness, perfect complexes and complete flatness are each partly built. The cotangent complex, the derived completion reflector and effectivity have not begun.

### Named results

**The derived tensor–Hom adjunction**: for every `L` in `D(A)`, [derived tensoring with `L` is left adjoint to `RHom_A(L, −)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.html#TauCeti.nonempty_derivedTensorHomAdj), with no boundedness or perfectness assumed on `L` (Stacks 0A65).

**Matlis duality over the completion**: over any Noetherian local ring, with any residue field, `Hom(−, E)` into the injective hull of the residue field is [an exact anti-equivalence between Artinian `R`-modules and finitely generated `R̂`-modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/MatlisDuality/Completion.html#TauCeti.IsInjectiveEnvelope.adicCompletionMatlisDuality), and evaluation into the double dual is bijective on both sides.

**The Dold–Puppe theorem**: [any functor, additive or not, carries quasi-isomorphisms between degreewise projective simplicial objects to quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DoldKan/Projective/WeakEquivalences.html#CategoryTheory.SimplicialObject.quasiIso_whiskering_of_projective). This is the input that makes non-additive derived functors well defined.

**Existence of the derived tensor product**: over any commutative ring, the totalised tensor product of possibly unbounded complexes [has a left derived bifunctor on `D(R)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensor.html#TauCeti.hasLeftDerivedFunctor₂_tensor), computed on K-flat models.

**Roby representability**: composition with the universal law [identifies linear maps `Γ^d_R(M) → N` with homogeneous degree-`d` polynomial laws `M → N`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Representability.html#DividedPowerAlgebra.homogeneousLawEquiv), with no flatness of `M`.

### Notable definitions and infrastructure

- The [K-flat left derivability structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/DerivabilityStructure.html#CochainComplex.KFlat.isLeftDerivabilityStructure_localizerMorphism) derives any functor on complexes that inverts quasi-isomorphisms between K-flat complexes. The derived tensor product, derived base change and the tensor–Hom adjunction were all built through it.
- The Koszul complex is now a differential graded algebra, and the [maps it induces are maps of differential graded algebras](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/DGAlgebra.html#TauCeti.koszulComplex.mapDGAlgHom). This closes Layer 0.
- [Perfect complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect.html#TauCeti.DerivedDeRham.IsPerfect) form a triangulated subcategory of `D(A)` and are [preserved by derived base change](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/BaseChange.html#TauCeti.DerivedDeRham.IsPerfect.baseChange).

### Roadmap coverage

**Layer 0** is done. **Layer 1** is partial:
- Lazard's theorem (§0.2.1) is done.
- §0.2 has existence, the base-change adjunction and unitors. It lacks exactness in each variable, the symmetric monoidal structure and K-flatness of totalised bicomplexes.
- §0.I.1 lacks compatibility with the bounded-below construction.
- In §0.1 the standard resolution is proved to be a resolution, but the `Lπ_!F` comparison is open.
- §S.1 has its `E₂` term but not its edge maps or five-term sequence.
- §0.3 has the Dold–Puppe invariance, agreement with the classical derived functor for additive `F`, and the degree-zero and constant-functor laws, all at chain level. These are not yet assembled into a functor on `D^(≤0)(R)`.
- §0.2.2 is untouched.

**Layer 2** is partial: only §0.5, on square-zero extensions, is present.

**Layer 3** is partial:
- §1.1 has exactness of the derived limit but not its compatibility with tower maps.
- §1.1.1 is done except naturality in `L`.
- §1.2 is done except closure under derived limits.
- §1.7 has its definitions, flat implies completely flat, and its `ℤ_p` and `A/(f)` checks. Its completion and base-change laws are open.
- §1.8 has the amplitude definition but not its headline.
- §§1.3–1.6 and §1.9 are untouched.

**Layer 4** is partial. Perfect complexes exist, are closed under shifts and triangles, and are stable under base change. Unit reflection for ring tower limits is proved. Retracts, pseudo-coherence, Tor amplitude, compatible finite-free models, strict tower limits, the residue criterion and effectivity are open.

**Layer 5** is partial. The module-level duality of §1.M.2 is done except the completion adjunction. §1.M.1 lacks its complex and equivariant forms.

## The frontier

- **The completion adjunction** (§1.M.2). Construct `Hom_{R̂}(N̂, E) ≅ Hom_R(N, E)` for finite `N`. The [double-dual description of `N̂`](https://taucetiproject.org/docs/TauCeti/RingTheory/MatlisDuality/Completion/Basic.html#TauCeti.IsInjectiveEnvelope.adicCompletionEquivBidualOfFinite) is already present. After that come the termwise complex form and the equivariant form of §1.M.1.
- **Non-additive derived functors on `D^(≤0)`** (§§0.1, 0.3). Assemble the Dold–Puppe construction into a functor that is independent of the resolution in the derived category. Then compare polynomial resolutions through `Lπ_!F`. Both are prerequisites for the cotangent complex (§0.4).
- **Finishing the derived tensor product** (§§0.2, 1.1.1). Prove exactness in each variable and the symmetric monoidal structure, and make the tensor–Hom adjunction natural in `L`.
- **Finite models for perfect systems** (§1.E.0). Add closure under retracts, pseudo-coherence and Tor amplitude. Then construct compatible finite-free models and their strict tower limits, using the unit reflection already proved, before attempting effectivity (§1.E.1).
- **The derived completion reflector** (§1.3). Its absence blocks the completion law of §1.7, the bounded-torsion headline of §1.8 and the descent statement of §1.9.
