<!--tauceti-status:v1 {"roadmap":"DGAInfinity","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the brace relation expressing iterated multi-braces as signed sums","state":"partial"},{"id":"Layer 1","remaining":"nonunital opposite and tensor, modules and bimodules over DG categories with restriction and extension, DG-functor and DGEnd forms of the one-object equivalence","state":"partial"},{"id":"Layer 2","remaining":"tensor of two A-infinity algebras, strict units and matrix algebras, A-infinity transformations and functor categories, modules over categories, Yoneda, bimodule composition","state":"partial"},{"id":"Layer 3","remaining":"planar-tree formulas for transfer, uniqueness of minimal categories and modules, bimodule minimal models, A-infinity homotopy inverses","state":"partial"},{"id":"Layer 4","remaining":"unit C to BΩC as a quasi-isomorphism, U for categories and modules, complete-filtration twisting","state":"partial"},{"id":"Layer 5","remaining":"semi-free models, D(C) for DG categories, D-infinity(A) and its comparison with D(U(A)), Perf and compact objects, H0 of the Karoubi envelope as Perf","state":"partial"},{"id":"Layer 6","remaining":"invariance of derived and perfect categories, the A-infinity case, Morita equivalences, compact generators, the Morita bicategory","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"full Hochschild complex and homology, normalized inclusion, invariance theorems, May and matric Massey products, transport along quasi-isomorphisms","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Koszulity of A!, Ext(S, S) as A!, comparisons of duals with opposites and tensor products, the derived Koszul dual, double duality","state":"partial"}],"readme_sha":"f83fa38969dcb47e83c95f24f2ff69dcf25466ad7052994565d0dfa0f21f1a09","roadmap":"DGAInfinity","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DGAInfinity

This file documents the status of the DGAInfinity roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over a field, Kadeishvili's theorem holds for `A∞` algebras, categories and right modules. The enveloping DG algebra `U(A)` is in place, and so is the derived category of a DG algebra. In Koszul theory, Koszul algebras are now known to be quadratic, and the symmetric algebra is Koszul. Layers 0–6, 8 and 11 are partial; Layer 0 lacks only the brace relation. Layers 7, 9 and 10 are untouched.

### Named results

- **Kadeishvili's theorem**: over a field, the cohomology of an `A∞` algebra carries a [minimal `A∞` structure](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Cohomology.html#TauCeti.AInfinityAlgebra.minimalModel) quasi-isomorphic to the algebra. The same holds for [`A∞` categories](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Transfer/Cohomology.html#TauCeti.AInfinityCategory.minimalModel). With a cohomological unit, the model [can be chosen strictly unital](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Strictification/Basic.html#TauCeti.AInfinityAlgebra.CohomologicalUnit.exists_strictUnit_minimalModel).
- **The bar–cobar resolution**: for an augmented `A∞` algebra, the canonical map `A → U(A, ε)` [is a quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Cobar/Enveloping.html#TauCeti.AInfinityAlgebra.Augmentation.isQuasiIso_toEnveloping) over any commutative ring.
- **Koszul algebras are quadratic**: a nonnegatively graded right Koszul algebra is [canonically the relative quadratic algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Quadraticity.html#TauCeti.InternalGrading.IsRightKoszul.quadraticCoverEquiv) of its degree-one bimodule modulo its degree-two multiplication relations. This is the first theorem of §11.2.
- **Koszulity of the symmetric algebra**: the symmetric algebra of a finite free module [is right Koszul](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/SymmetricAlgebra.html#TauCeti.SymmetricAlgebra.isRightKoszul). The witness is the exterior-power Koszul complex, which is a [linear resolution](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/LinearResolution.html#TauCeti.GradedKoszul.resolution).
- **Kadeishvili's intrinsic formality criterion**: over a field, a graded algebra `H` with `HH^{n,2-n}(H,H) = 0` for all `n ≥ 3` [is intrinsically formal](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/IntrinsicFormality/Criterion.html#TauCeti.AInfinityAlgebra.isIntrinsicallyFormal_of_forall_hochschildVanishesAt).

### Notable definitions and infrastructure

- **Homological transfer** ([`transfer`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Basic.html#TauCeti.AInfinityAlgebra.transfer)) moves an `A∞` structure along a special contraction. A [bimodule version](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Bimodule/Transfer.html#TauCeti.AInfinityBimodule.transfer) also exists, which puts bimodule minimal models within reach.
- **The homotopy category of an `A∞` category** ([`AInfinityHomotopyCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/HomotopyCategory.html#TauCeti.AInfinityHomotopyCategory)) is a linear category `H⁰(𝒞)` for any cohomologically unital `𝒞`. Its composition comes from `m₂` and is associative on classes. Quasi-equivalences of `A∞` categories are judged on it.
- **The derived category of a DG algebra** ([`DerivedCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Module/Right/Derived/Basic.html#TauCeti.DGRightModuleCat.DerivedCategory)) localizes right DG modules at quasi-isomorphisms. `Perf` and Morita theory will be stated in it.

### Roadmap coverage

**Layer 0** now has the [multi-brace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorCoalgebra/MultiBrace.html#TauCeti.ReducedTensorWords.multiBrace). The low-arity Stasheff relations hold for arbitrary inputs through [arity four](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra.html#TauCeti.AInfinityAlgebra.m_one_m_four). Only the brace relation for iterated multi-braces is missing. **Layer 1** has the one-object module equivalence, DG bimodules over DG algebras with their Hom complex, and balanced tensor complexes with an associator. It lacks:

- the DG-functor and `DGEnd` forms of the one-object equivalence;
- nonunital opposites and tensor products;
- modules over DG categories.

**Layer 2** has `A∞` categories with strict units, opposites, strict functors, full subcategories and `H⁰`. It lacks:

- tensor products of two `A∞` algebras;
- strict units and matrix algebras for the DG tensor product;
- `A∞` transformations, modules over `A∞` categories, Yoneda and bimodule composition.

**Layer 3** has planar tree shapes, but not the tree formulas. It also lacks homotopy inverses and bimodule minimal models.

**Layer 4** turns out to have the coalgebra side of bar–cobar: DG algebra maps `ΩC → A` [correspond to](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Cobar/BarTwistingCochain.html#TauCeti.IsNonCounitalDGCoalgebra.cobarHomEquivBarHom) coalgebra maps `C → Tᶜ(sA)`. It lacks the unit quasi-isomorphism `C → BΩC`, `U` for categories and modules, and complete-filtration twisting.

**Layer 5** has `D(A)` but not semi-free models, `D(C)`, `D_∞(A)` or `Perf`. **Layer 6** has only [envelope invariance](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/Twisted/QuasiEquivalence.html#CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapOneSided) and the Karoubi quasi-equivalence. **Layer 8** lacks the full Hochschild complex and invariance. **Layer 11** lacks Koszulity of `A!`, `Ext(S, S) ≅ A!`, dual–tensor comparisons, the derived Koszul dual and double duality. **Layers 7, 9 and 10** are untouched.

## The frontier

- **Koszul duality for quadratic algebras.** Two results remain: the quadratic dual of a Koszul algebra is Koszul, and `Ext(S, S) ≅ A!` with Yoneda multiplication. The canonical quadratic presentation of a Koszul algebra is now available. The roadmap's first check is the symmetric algebra with its exterior dual.
- **The bar–cobar unit.** Prove that `C → BΩC` is a quasi-isomorphism over a field. The adjunction on both sides, through twisting cochains, is already in place.
- **Semi-free models and `Perf`.** Identify `D(A)` with semi-free modules, define `Perf` and compact objects, and compare `D_∞(A)` with `D(U(A))`.
- **Modules over DG categories.** Define left modules and bimodules over a DG category, with restriction and extension along DG functors. `D(C)` and Morita theory need these.
- **`A∞` homotopy inverses.** Over a field, every `A∞` quasi-isomorphism should be invertible up to homotopy. The module isomorphism criterion and the homotopy category are in place.
