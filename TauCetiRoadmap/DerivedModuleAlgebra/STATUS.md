<!--tauceti-status:v1 {"roadmap":"DerivedModuleAlgebra","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"⊗^L associator and coherence; Lπ_!F comparison; double-complex five-term sequence (§0.26); §0.2.2; Dold–Puppe on D^(≤0)","state":"partial"},{"id":"Layer 2","remaining":"resolution independence and dual-number checks (§0.4); Exal for non-surjective maps and the two-term model (§§0.6–0.7); §0.8 onward","state":"partial"},{"id":"Layer 3","remaining":"derived Nakayama for f.g. ideals, the Koszul tower comparison (§1.4), §1.5, §1.6, the §1.8 headline, §§1.9–1.14","state":"partial"},{"id":"Layer 4","remaining":"pseudo-coherence and Tor amplitude in D(A), compatible finite-free models, strict tower limits, effectivity","state":"partial"},{"id":"Layer 5","remaining":"the completion adjunction, and the complex and equivariant forms of §1.M.1","state":"partial"}],"readme_sha":"004778b7eb99b672733aa5562affffe3061f6ac333e50d710941d22dd2a57d33","roadmap":"DerivedModuleAlgebra","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: DerivedModuleAlgebra

This file documents the status of the DerivedModuleAlgebra roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is finished. The cotangent complex exists, and it now has its universal property for derivations and, for quotients, for square-zero extensions. Derived completion exists for every finitely generated ideal, and Matlis duality is complete apart from the completion adjunction. `⊗^L` is exact and braided but has no associator. Most of Layer 2 beyond §§0.4–0.7, effectivity, and §§1.6 and 1.9–1.14 have not begun.

### Named results

**The cotangent universal property in low degrees** — maps from `L_(B/A)` to `M[0]` [are the `A`-derivations `B → M`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Derivation.html#Algebra.CotangentComplex.homAddEquivDerivation). For a surjection `A → B`, maps to `M[1]` [are the square-zero extensions of `B` by `M`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Exal.html#Algebra.CotangentComplex.homAddEquivExal), with Baer sum as addition, via [`H⁻¹ = I/I²`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/HomologyNegOne.html#Algebra.CotangentComplex.homologyNegOneIsoConormal).

**Existence of derived completion** — for a finitely generated ideal `I`, [the inclusion of derived `I`-complete objects into `D(A)` has a left adjoint](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Completion.html#TauCeti.isRightAdjoint_ι_derivedComplete) `Λ_I` (Stacks 091V), which is idempotent.

**The derived tensor–Hom adjunction** — for every `L` in `D(A)`, [derived tensoring with `L` is left adjoint to `RHom_A(L, −)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.html#TauCeti.nonempty_derivedTensorHomAdj), with no boundedness or perfectness assumed on `L`.

**Matlis duality over the completion** — over any Noetherian local ring, `Hom(−, E)` is [an exact anti-equivalence between Artinian `R`-modules and finitely generated `R̂`-modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/MatlisDuality/Completion.html#TauCeti.IsInjectiveEnvelope.adicCompletionMatlisDuality).

**The Dold–Puppe theorem** — [any functor, additive or not, carries quasi-isomorphisms between degreewise projective simplicial objects to quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DoldKan/Projective/WeakEquivalences.html#CategoryTheory.SimplicialObject.quasiIso_whiskering_of_projective).

### Notable definitions and infrastructure

- [The cotangent complex `L_(B/A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Basic.html#Algebra.CotangentComplex) in `D(B)` is built from the standard polynomial resolution and keeps all of its negative cohomology. It comes with [`H⁰ = Ω_(B/A)`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/Basic.html#Algebra.CotangentComplex.homologyZeroIso), a base change morphism, and the polynomial and `ℤ → ℤ/n` computations. Every later cotangent section builds on it.
- The [K-flat left derivability structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/DerivabilityStructure.html#CochainComplex.KFlat.isLeftDerivabilityStructure_localizerMorphism) derives any functor on complexes that inverts quasi-isomorphisms between K-flat complexes. It underlies `⊗^L`, which is now [exact in each variable](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor/Triangulated.html#DerivedCategory.derivedTensor_obj_isTriangulated), and it underlies derived base change, which is now triangulated.
- [Complete flatness](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/CompletelyFlat/Basic.html#TauCeti.DerivedDeRham.IsCompletelyFlat) on `D(A)` is [detected on the derived reduction](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/CompletelyFlat/Basic.html#TauCeti.DerivedDeRham.isCompletelyFlat_iff_homology). It holds for flat modules and is preserved by derived base change, with or without completion. This is the interface the bounded-torsion and descent sections need.

### Roadmap coverage

**Layer 0** is done. Layers 1–5 are partial.

- **Layer 1.** Lazard's theorem is done. §0.2 has `⊗^L` with unitors, exactness in each variable, a braiding, and base change with its adjunction and transitivity, but no associator or monoidal coherence. §0.1 lacks the `Lπ_!F` comparison, and §0.3 is not yet a functor on `D^(≤0)`. The five-term sequence exists only for abstract first-quadrant spectral sequences, not in the double-complex form of §0.26. §0.2.2 is untouched.
- **Layer 2.** §0.5 is done. §0.4 still needs independence of the polynomial resolution and the dual-number checks. §0.6 holds for derivations, for vanishing in positive degrees, and for extensions of quotients. §0.7 has `H⁰` and `H⁻¹`, but not the two-term model. §0.13 has only the conormal basis for a weakly regular sequence. §0.8 onward was not found.
- **Layer 3.** §1.7 and the exactness of the derived limit in §1.1 are done. §1.3 has `Λ_I`, but derived Nakayama only for a nonzerodivisor. §1.4 has its Koszul power tower but not the comparison. §1.11 has the adic-system limit facts for finite `M₁` over a precomplete ring. §1.8 has amplitude statements for a nonzerodivisor, not its headline. §§1.5, 1.6, 1.9, 1.10 and 1.12–1.14 were not found.
- **Layer 4** has perfect complexes with retracts, compactness and base change. Pseudo-coherence and Tor amplitude in `D(A)`, finite models and effectivity were not found.
- **Layer 5** lacks the completion adjunction of §1.M.2 and the complex and equivariant forms of §1.M.1.

## The frontier

- **Extension classes for arbitrary ring maps** (§§0.6–0.7). The surjective case is done. What remains is the two-term model `[J/J² → Ω_(P/A) ⊗_P B]` of `τ_(≥−1)L` for a general presentation, which gives `Exal` for any `A → B`, and naturality in commutative squares.
- **Derived Nakayama and the Koszul completion tower** (§§1.3–1.4). The tower `K(f₁ⁿ, …, f_rⁿ)` exists. What remains is `Λ_I M ≃ Rlim(M ⊗^L K(fⁿ))`, the vanishing statement beyond a single nonzerodivisor, and the `Λ_(p)ℤ ≃ ℤ_p` checks. §§1.5, 1.8 and 1.10 depend on these.
- **The associator for `⊗^L`** (§0.2). Exactness and the braiding are in place. What remains is associativity and the monoidal coherence.
- **The cotangent transitivity triangle** (§0.8), together with independence of the resolution (§0.4). The base change morphism and the derived tensor product it needs already exist.
- **The completion adjunction** (§1.M.2). It remains to show `Hom_{R̂}(N̂, E) ≅ Hom_R(N, E)` for finite `N`.
