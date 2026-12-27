<!--tauceti-status:v1 {"roadmap":"DerivedModuleAlgebra","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"⊗^L associator, symmetry and exactness; Lπ_!F comparison; double-complex five-term sequence (§0.26); §0.2.2; Dold–Puppe on D^(≤0)","state":"partial"},{"id":"Layer 2","remaining":"independence of the polynomial resolution and the ℤ→ℤ/2 check for §0.4; §0.6, the naive truncation of §0.7, §§0.8–0.25","state":"partial"},{"id":"Layer 3","remaining":"derived Nakayama in D(A) for finitely generated I, the §1.8 headline, §§1.4–1.6, §§1.9–1.14","state":"partial"},{"id":"Layer 4","remaining":"pseudo-coherence and Tor amplitude in D(A), compatible finite-free models, strict tower limits, effectivity","state":"partial"},{"id":"Layer 5","remaining":"the completion adjunction, and the complex and equivariant forms of §1.M.1","state":"partial"}],"readme_sha":"004778b7eb99b672733aa5562affffe3061f6ac333e50d710941d22dd2a57d33","roadmap":"DerivedModuleAlgebra","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: DerivedModuleAlgebra

This file documents the status of the DerivedModuleAlgebra roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is finished. The cotangent complex now exists with its degree-zero and polynomial computations, and derived completion exists for every finitely generated ideal. Matlis duality for modules is complete apart from the completion adjunction. `⊗^L` still has no associator or symmetry. Most of Layer 2 beyond §0.4, effectivity, and §§1.4–1.6 and 1.9–1.14 have not begun.

### Named results

**The cotangent complex** — for an `A`-algebra `B`, [`L_(B/A)` in `D(B)`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Basic.html#Algebra.CotangentComplex) is built from the standard polynomial resolution and keeps all its negative cohomology. Its [`H⁰` is `Ω_(B/A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Basic.html#Algebra.CotangentComplex.homologyZeroIso), and a [polynomial algebra has its free module of differentials in degree zero](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Polynomial.html#Algebra.CotangentComplex.mvPolynomialIso).

**Existence of derived completion** — for a finitely generated ideal `I`, [the inclusion of derived `I`-complete objects into `D(A)` has a left adjoint](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Completion.html#TauCeti.isRightAdjoint_ι_derivedComplete) `Λ_I` (Stacks 091V), which is idempotent and universal among maps to complete objects.

**The derived tensor–Hom adjunction** — for every `L` in `D(A)`, [derived tensoring with `L` is left adjoint to `RHom_A(L, −)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.html#TauCeti.nonempty_derivedTensorHomAdj), with no boundedness or perfectness assumed on `L`.

**Matlis duality over the completion** — over any Noetherian local ring, `Hom(−, E)` is [an exact anti-equivalence between Artinian `R`-modules and finitely generated `R̂`-modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/MatlisDuality/Completion.html#TauCeti.IsInjectiveEnvelope.adicCompletionMatlisDuality).

**The Dold–Puppe theorem** — [any functor, additive or not, carries quasi-isomorphisms between degreewise projective simplicial objects to quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DoldKan/Projective/WeakEquivalences.html#CategoryTheory.SimplicialObject.quasiIso_whiskering_of_projective).

### Notable definitions and infrastructure

- The [K-flat left derivability structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/DerivabilityStructure.html#CochainComplex.KFlat.isLeftDerivabilityStructure_localizerMorphism) derives any functor on complexes that inverts quasi-isomorphisms between K-flat complexes. It underlies `⊗^L`, derived base change, and the base change morphism of the cotangent complex.
- [Complete flatness](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/CompletelyFlat/Basic.html#TauCeti.DerivedDeRham.IsCompletelyFlat) on `D(A)` is [detected on the cohomology of the derived reduction](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/CompletelyFlat/Basic.html#TauCeti.DerivedDeRham.isCompletelyFlat_iff_homology) and is [preserved by completed derived base change](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/CompletelyFlat/BaseChange.html#TauCeti.DerivedDeRham.IsCompletelyFlat.derivedCompletion_derivedExtendScalars). This is the interface that the bounded-torsion and descent sections need.
- [Perfect complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/Basic.html#TauCeti.DerivedDeRham.IsPerfect) form a thick subcategory of `D(A)`, now [closed under retracts](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Perfect/Retract.html#TauCeti.DerivedDeRham.IsPerfect.of_retract). They are compact and preserved by derived base change.

### Roadmap coverage

**Layer 0** is done. Layers 1–5 are partial.

- **Layer 1.** Lazard's theorem is done. §0.2 has the existence of `⊗^L`, unitors, base change with its adjunction and transitivity, and shift and cone compatibilities of totalisation. The associator, symmetry and exactness in each variable were not found. §0.1 lacks the `Lπ_!F` comparison, and §0.3 is not yet a functor on `D^(≤0)`. The five-term sequence exists only for abstract first-quadrant spectral sequences, not in the double-complex form of §0.26. §0.2.2 is untouched.
- **Layer 2** has §0.5 and most of §0.4. That covers the construction, `H⁰`, base change along squares, `L_(A/A) = 0` and polynomial algebras. §0.4 still needs the comparison with an arbitrary polynomial resolution and the `ℤ → ℤ/2` and dual-number checks. §0.6 and §§0.8–0.25 were not found, and §0.7 has only its degree-zero statement.
- **Layer 3.** §1.7's laws are done. §1.3 has `Λ_I` with its adjunction and idempotence. Derived Nakayama in `D(A)` holds only for a nonzerodivisor `f`, through [vanishing of cohomology lifted from the derived reduction](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Reduction.html#TauCeti.isZero_homology_of_isZero_homology_derivedReduction). §1.8 has amplitude statements for a nonzerodivisor, not its headline. §§1.1, 1.1.1 and 1.2 are as before. §§1.4–1.6 and 1.9–1.14 are untouched.
- **Layer 4** has perfect complexes with retracts, compactness and base change, plus unit reflection for ring tower limits. Pseudo-coherence and Tor amplitude in `D(A)`, finite models and effectivity were not found.
- **Layer 5** lacks the completion adjunction of §1.M.2 and the complex and equivariant forms of §1.M.1.

## The frontier

- **Derived Nakayama for finitely generated ideals** (§1.3). `Λ_I` exists. What remains is the vanishing statement in `D(A)` beyond a single nonzerodivisor, the colimit law and the `Λ_(p)ℤ ≃ ℤ_p` checks. §§1.4, 1.8 and 1.10 depend on these.
- **Cotangent complex laws** (§§0.4, 0.6–0.8). The model is in place. What remains is independence of the polynomial resolution, then the universal property for `Der` and `Exal`, the naive truncation and the transitivity triangle.
- **Monoidal structure on `⊗^L`** (§0.2). The cone and shift compatibilities of totalisation are inputs to exactness. The associator, symmetry and coherence are still to come.
- **The completion adjunction** (§1.M.2). It remains to show `Hom_{R̂}(N̂, E) ≅ Hom_R(N, E)` for finite `N`. The double-dual description of `N̂` is already present.
- **Finite models for perfect systems** (§1.E.0). With retracts done, pseudo-coherence and Tor amplitude in `D(A)` come next, then compatible finite-free models and effectivity (§1.E.1).
