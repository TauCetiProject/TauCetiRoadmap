# Roadmap: bounded tensor homotopy categories

**Summary.** This roadmap constructs the bounded homotopy category of an additive linear monoidal category, with its tensor product, shifts, cones and triangulated structure. If the starting category is rigid and symmetric, the resulting category is rigid and symmetric with the cochain Koszul signs. It also proves that bounded complexes over a semisimple abelian category split into their cohomology, and supplies exactness and nonzero-object detection for extending tensor functors to hearts.

DeligneInterpolationCategories supplies examples of additive rigid diagram inputs, rather than a dependency of the infrastructure here. EtaleDualityAndPerverseSheaves supplies the abstract heart and its short exact sequences. QuantumGroupsAtRootsOfUnity uses bounded tilting complexes, and DeligneAbelianEnvelopesAndTensorIdeals uses their block comparison. Layer 0 constructs bounded complexes and triangles; Layer 1 supplies tensor structures, splitting and detection.

## Conventions

Use Mathlib's `CochainComplex C ℤ`, `HomotopyCategory C (ComplexShape.up ℤ)`, quotient functor and `CategoryTheory.Triangulated.TStructure`. C is preadditive with a zero object and finite biproducts. Linear assertions carry a commutative coefficient ring and native `Linear` and `MonoidalLinear` instances. Use the existing strict carrier `TauCeti.HomotopyCategory.Bounded C`, whose underlying homotopy-category objects have strictly bounded cochain representatives. A replete closure is a separate comparison target, not a replacement carrier. Our convention is K[a]ⁿ=Kⁿ⁺ᵃ, with differential (−1)ᵃd; A[a] is concentrated in degree −a.

## Layer 0: bounded complexes and triangles

### 0.1 Bounded representatives and functors

Use `TauCeti.HomotopyCategory.Bounded C` and `Bounded.quotient`, already full, essentially surjective and a localization at homotopy equivalences. Reuse `Bounded.singleFunctors`, `CategoryTheory.Functor.mapHomotopyCategoryBounded`, its additive, shift and triangulated structures, `mapHomotopyCategoryBoundedCompIso`, `mapHomotopyCategoryBoundedSingleFunctorIso` and `CategoryTheory.Equivalence.mapHomotopyCategoryBounded`. Remaining targets are finite biproducts on this strict carrier, full faithfulness of the single-degree functor, lifting natural transformations with their coherence, and a common finite interval for a finite diagram of bounded representatives. As a comparison target, prove the inclusion into its replete closure is an equivalence; do not rebuild the supplied carrier.

Source: Comes–Ostrik §4.1 for the bounded-complex setting; pinned Tau Ceti `HomotopyCategory/Bounded/Basic.lean` and `Functor.lean` for the existing carrier and functors.

*Needs:* Mathlib `CochainComplex`, `HomotopyCategory`, `ObjectProperty.FullSubcategory`, `HasZeroObject`, finite biproducts and additive functor mapping of homological complexes.

**Check.** A zero complex is isomorphic in the ambient homotopy category to an unbounded contractible complex. The latter lies in the replete closure but not in the strict carrier; the comparison is an equivalence of categories, not equality of object predicates.

### 0.2 Shifts, cones and the triangulated subcategory

Reuse strict bounded shift and mapping-cone closure, `CochainComplex.bounded_mappingCone`, `CochainComplex.isStrictlyLE_mappingCone`, the pretriangulated structure and `Bounded.mem_distTriang_iff`. Reuse the supplied distinguished double-complex and generation triangles `Bounded.double_distinguished` and `Bounded.exists_distTriang_top`, and the triangulated structure of `mapHomotopyCategoryBounded` for additive functors. Remaining targets are the octahedral `IsTriangulated` instance on the bounded carrier and the general degreewise-split short-exact-sequence triangle with explicit support bounds. Exactness of an additive input functor is not required.

Source: Comes–Ostrik §4.1; pinned Tau Ceti `HomotopyCategory/Bounded/MappingCone.lean`, `Double.lean`, `Generation.lean` and `Functor.lean`.

*Needs:* §0.1; Mathlib `HomotopyCategory.Shift`, `HomotopyCategory.MappingCone`, `HomotopyCategory.Triangulated` and `HomotopyCategory.DegreewiseSplit`.

## Layer 1: tensor products, splitting and detection

### 1.1 Total tensor product and rigidity

Assume C is monoidal and tensoring is additive in both variables. Reuse Mathlib `HomologicalComplex.monoidalCategory` with `ComplexShape.TensorSigns (ComplexShape.up ℤ)`, whose differential is d_K⊗id+(−1)ⁱid⊗d_L, and `mapBifunctorMapHomotopy₁`/`₂`. Reuse Tau Ceti `CategoryTheory.Functor.map₂HomotopyCategory`, its unitor and associator comparisons, and `TauCeti.koszulBraidedCategory`/`koszulSymmetricCategory` with sign (−1)ⁱʲ and their proved hexagons. New bounded targets are: establish `HasTensor K L` from finite biproducts alone when K and L have finite support, without assuming arbitrary coproducts; restrict and descend the supplied monoidal, braided and symmetric structures to `TauCeti.HomotopyCategory.Bounded C`; prove independence of support bounds and compatibility with shifts and mapping-cone triangles; construct signed reversed-degree duals with evaluation, coevaluation and triangle identities; and lift linear strong monoidal functors with supplied braidings.

Source: Comes–Ostrik §4.1; Mathlib `Algebra/Homology/Monoidal.lean`; Tau Ceti `HomotopyCategory/Bifunctor.lean` and `Monoidal/Braiding.lean`.

*Needs:* §§0.1–0.2; Mathlib `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear`, `BraidedCategory`, `SymmetricCategory`, `RigidCategory` and finite biproducts.

**Check.** Two objects concentrated in degree one cross with minus the original braiding; omitting this sign fails to commute with tensor differentials in general.

### 1.2 Splitting over semisimple categories

For an abelian category in which every short exact sequence splits, prove every bounded complex is homotopy equivalent to the finite biproduct of its cohomology objects in their corresponding degrees. Construct the equivalence from splittings of cycles and boundaries; distinguish these choices from canonical cohomology. Identify Kᵇ(C) with Dᵇ(C) and its standard t-structure. The suggested acceptance forms are `split` and `homVanishing_nonpositive` in `Suggested.lean`; the latter states the Hom-detection theorem after finite coproducts on the bounded carrier have been supplied. Prove that an additive functor factoring through a semisimple abelian category sends every bounded complex to a split one; the factorization and semisimplicity, not additivity alone, supply the splitting. Detect concentration in degrees ≤0, respectively ≥0, by vanishing of Hom into all A[n] for n<0, respectively n>0.

Source: Comes–Ostrik proof of Proposition 4.1 for splitting, and Proposition 4.4 for Hom-vanishing detection.

*Needs:* §§0.1–0.2; Mathlib `Abelian`, homology, `DerivedCategory.Bounded`, native shifts and split short exact sequences; Tau Ceti `TauCeti.DerivedCategory.Bounded.Qh`.

### 1.3 Exact tensoring and nonzero-object detection

For an abelian rigid monoidal category with simple unit and bilinear tensor product, prove tensoring on either side is exact by its duality adjoints. Apply the existing `TauCeti.not_isZero_tensorObj`: in a right-rigid monoidal preadditive category with kernels and simple unit, the tensor of two nonzero objects is nonzero. Its weaker hypotheses supply the nonvanishing input; do not restate it as a new theorem. Derive faithful tensoring by a nonzero object, detection of zero cohomology after tensoring, and Hⁱ(K⊗Y)≅Hⁱ(K)⊗Y for an object Y placed in degree zero. For a Hom-finite, finite-length, rigid linear abelian category with End(𝟙)=k, prove its unit is simple and apply these results. End(𝟙)=k alone in an arbitrary additive category is not the simplicity hypothesis.

Source: Comes–Ostrik proof of Corollary 4.3(b) for nonzero-object detection; EGNO Theorem 4.3.8(i), following Deligne–Milne Proposition 1.17, for simplicity of the unit.

*Needs:* §1.1; Tau Ceti `TauCeti.not_isZero_tensorObj` (`CategoryTheory/Monoidal/Rigid/Simple.lean`); Mathlib `Abelian`, adjunctions, `Simple`, homology, exact functors, native duality adjunctions and finite-length object theory.

### 1.4 Bounded derived tensor product

Let C be an abelian monoidal category whose tensor product is exact in each variable, with its native additive and linear structures. Use Mathlib `DerivedCategory.Bounded C` and Tau Ceti’s localization `TauCeti.DerivedCategory.Bounded.Qh : TauCeti.HomotopyCategory.Bounded C ⥤ DerivedCategory.Bounded C` on the strict carrier of §0.1. Prove that §1.1’s total tensor of bounded complexes preserves quasi-isomorphisms separately in both variables by finite filtration and exactness. Descend it along Qh to a monoidal structure on Dᵇ(C), descend associator and unitors and their coherence, and make Qh strong monoidal. Supply the analogous braided or symmetric structures when C has them. This monoidal structure is a target, not an existing instance on unbounded `DerivedCategory C`.

*Needs:* §§0.1–0.2, 1.1; Mathlib `DerivedCategory.Bounded`, `HasDerivedCategory`, quasi-isomorphisms and localization; Tau Ceti `TauCeti.HomotopyCategory.Bounded`, `TauCeti.DerivedCategory.Bounded.Qh` (`TauCeti/Algebra/Homology/DerivedCategory/Bounded/Localization.lean`); biexact tensor on C.

## Scope and ownership

This roadmap owns bounded tensor homotopy infrastructure, the stated splitting and detection lemmas, and the bounded-derived tensor product for biexact abelian tensor categories (§1.4). It does not assert that arbitrary Kᵇ(C) has a t-structure or that every strong monoidal functor between abelian categories is exact. EtaleDualityAndPerverseSheaves owns the abstract heart theorem. No generic abelian envelope of an arbitrary Karoubian category is asserted.

## Exact supplier contracts

### From Mathlib

Use native cochain complexes, homotopies and `HomotopyCategory`; its `Shift`, `MappingCone`, `DegreewiseSplit` and `Triangulated` modules; finite biproducts, full subcategories, monoidal categories, rigidity, `Abelian` and homology. The total tensor and its signs already exist. The remaining bounded restrictions, finite-support existence, rigidity and comparison theorems are targets here.

### From Tau Ceti

Use `TauCeti.HomotopyCategory.Bounded`, `Bounded.quotient`, `Bounded.singleFunctors`, the strict bounded shifts, cones and pretriangulated structure; `CategoryTheory.Functor.mapHomotopyCategoryBounded`, its composition and single-functor comparisons, and `CategoryTheory.Equivalence.mapHomotopyCategoryBounded`; `Bounded.mem_distTriang_iff`, `Bounded.double_distinguished` and `Bounded.exists_distTriang_top`. Use `CategoryTheory.Functor.map₂HomotopyCategory` with its unitor and associator comparisons, `TauCeti.koszulBraidedCategory`, `TauCeti.koszulSymmetricCategory` and their hexagons. `TauCeti.not_isZero_tensorObj` supplies nonvanishing under right rigidity, kernels and simple unit. `TauCeti.DerivedCategory.Bounded.Qh` supplies bounded localization; no bounded derived monoidal instance is asserted.

### From EtaleDualityAndPerverseSheaves

Section 2.1 supplies the abstract heart and short-exact-sequence/triangle comparison for downstream consumers; it is not needed to construct Kᵇ(C).

## References

- J. Comes and V. Ostrik, *On Deligne's category Repᵃᵇ(S_d)*, [arXiv:1304.3491](https://arxiv.org/abs/1304.3491), §4.1 and Proposition 4.1 for the bounded-complex application.
- V. Ostrik, *Module categories over representations of SL_q(2) in the non-semisimple case*, [arXiv:math/0509530](https://arxiv.org/abs/math/0509530), §2.4, Proposition 2.7, for bounded tilting complexes.
- M. Kashiwara and P. Schapira, *Categories and Sheaves*, §11; native Mathlib homotopy and triangulated APIs supply the conventions.
