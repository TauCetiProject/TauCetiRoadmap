# Roadmap: bounded tensor homotopy categories

**Summary.** This roadmap constructs the bounded homotopy category of an additive linear monoidal category, with its tensor product, shifts, cones and triangulated structure. If the starting category is rigid and symmetric, the resulting category is rigid and symmetric with the cochain Koszul signs. It also proves that bounded complexes over a semisimple abelian category split into their cohomology, and supplies exactness and nonzero-object detection for extending tensor functors to hearts.

DeligneInterpolationCategories supplies additive rigid diagram categories. EtaleDualityAndPerverseSheaves supplies the abstract heart and its short exact sequences. QuantumGroupsAtRootsOfUnity uses bounded tilting complexes, and DeligneAbelianEnvelopesAndTensorIdeals uses their block comparison. Layer 0 constructs bounded complexes and triangles; Layer 1 supplies tensor structures, splitting and detection.

## Conventions

Use Mathlib's `CochainComplex C ℤ`, `HomotopyCategory C (ComplexShape.up ℤ)`, quotient functor and `CategoryTheory.Triangulated.TStructure`. C is preadditive with a zero object and finite biproducts. Linear assertions carry a commutative coefficient ring and native `Linear` and `MonoidalLinear` instances. Bounded means zero outside a finite integer interval, up to isomorphism in the homotopy category. Use the replete full subcategory of objects admitting bounded representatives. Our convention is K[a]ⁿ=Kⁿ⁺ᵃ, with differential (−1)ᵃd; A[a] is concentrated in degree −a.

## Layer 0: bounded complexes and triangles

### 0.1 Bounded representatives and functors

Define the replete bounded full subcategory of the native homotopy category. Construct the quotient from bounded cochain complexes and prove fullness and essential surjectivity onto this subcategory. Give finite biproducts, a zero object and the fully faithful additive single-degree functor C→Kᵇ(C). Lift additive functors and natural transformations termwise; prove compatibility with composition, equivalences and the single-degree inclusions. Supply a finite interval bound for every finite diagram of chosen bounded representatives.

*Needs:* Mathlib `CochainComplex`, `HomotopyCategory`, `ObjectProperty.FullSubcategory`, `HasZeroObject`, finite biproducts and additive functor mapping of homological complexes.

**Check.** A zero complex is isomorphic in the homotopy category to an unbounded contractible complex. Boundedness is invariant under that isomorphism.

### 0.2 Shifts, cones and the triangulated subcategory

Restrict native shifts, mapping cones and distinguished triangles to Kᵇ(C). Give support bounds for shifts and cones and transfer the native triangulated structure through the full inclusion, including the octahedral axiom. Identify triangles arising from degreewise split short exact sequences. Prove any additive functor C→D induces a triangulated functor Kᵇ(C)→Kᵇ(D); exactness on an abelian source is not required for this assertion.

*Needs:* §0.1; Mathlib `HomotopyCategory.Shift`, `HomotopyCategory.MappingCone`, `HomotopyCategory.Triangulated` and `HomotopyCategory.DegreewiseSplit`.

## Layer 1: tensor products, splitting and detection

### 1.1 Total tensor product and rigidity

Assume C is monoidal and tensoring is additive in both variables. Define (K⊗L)ⁿ=⊕ᵢ₊ⱼ₌ₙ Kⁱ⊗Lʲ with finite support and d(x⊗y)=d_K(x)⊗y+(−1)ⁱx⊗d_L(y) on the (i,j) summand. Specify the differential by biproduct morphisms, prove d²=0 and independence of interval bounds. Tensor chain maps and homotopies and descend to Kᵇ(C). Construct associator and unitors and prove coherence and compatibility with shifts and mapping-cone triangles. If C is braided, use (−1)ⁱʲ times its braiding and prove the hexagons; if symmetric, prove symmetry. If rigid, construct the dual complex with degrees reversed and the signed transpose differential; write evaluation and coevaluation on every summand and verify the triangle identities. Linear strong monoidal functors lift to linear strong monoidal functors, respecting supplied braidings.

*Needs:* §§0.1–0.2; Mathlib `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear`, `BraidedCategory`, `SymmetricCategory`, `RigidCategory` and finite biproducts.

**Check.** Two objects concentrated in degree one cross with minus the original braiding; omitting this sign fails to commute with tensor differentials in general.

### 1.2 Splitting over semisimple categories

For an abelian category in which every short exact sequence splits, prove every bounded complex is homotopy equivalent to the finite biproduct of its cohomology objects in their corresponding degrees. Construct the equivalence from splittings of cycles and boundaries; distinguish these choices from canonical cohomology. Identify Kᵇ(C) with Dᵇ(C) and its standard t-structure. Prove an additive functor from a semisimple category sends split complexes to split complexes with the same support bounds. Detect concentration in degrees ≤0, respectively ≥0, by vanishing of Hom into all A[n] for n<0, respectively n>0.

*Needs:* §§0.1–0.2; Mathlib `Abelian`, homology, `DerivedCategory`, native shifts and split short exact sequences.

### 1.3 Exact tensoring and nonzero-object detection

For an abelian rigid monoidal category with simple unit and bilinear tensor product, prove tensoring on either side is exact by its duality adjoints. Prove X⊗Y≠0 when both X and Y are nonzero: nonzero evaluation onto the simple unit is epic, and exact tensoring prevents X from being killed. Derive faithful tensoring by a nonzero object, detection of zero cohomology after tensoring, and Hⁱ(K⊗Y)≅Hⁱ(K)⊗Y for a single-degree Y. For a characteristic-zero, Hom-finite, finite-length, rigid symmetric linear abelian category with End(𝟙)=k, prove its unit is simple and apply these results. End(𝟙)=k alone in an arbitrary additive category is not the simplicity hypothesis.

*Needs:* §1.1; Mathlib `Abelian`, adjunctions, `Simple`, homology, exact functors, native duality adjunctions and finite-length object theory.

## Scope and ownership

This roadmap owns bounded tensor homotopy infrastructure and the stated splitting and detection lemmas. It does not assert that arbitrary Kᵇ(C) has a t-structure or that every strong monoidal functor between abelian categories is exact. EtaleDualityAndPerverseSheaves owns the abstract heart theorem. No generic abelian envelope of an arbitrary Karoubian category is asserted.

## Exact supplier contracts

### From Mathlib

Use native cochain complexes, homotopies and `HomotopyCategory`; its `Shift`, `MappingCone`, `DegreewiseSplit` and `Triangulated` modules; finite biproducts, full subcategories, monoidal categories, rigidity, `Abelian` and homology. Bounded restrictions, tensor totalization and comparison theorems are targets here.

### From EtaleDualityAndPerverseSheaves

Section 2.1 supplies the abstract heart and short-exact-sequence/triangle comparison for downstream consumers; it is not needed to construct Kᵇ(C).

## References

- J. Comes and V. Ostrik, *On Deligne's category Repᵃᵇ(S_d)*, [arXiv:1304.3491](https://arxiv.org/abs/1304.3491), §4.1 and Proposition 4.1 for the bounded-complex application.
- V. Ostrik, *Module categories over representations of SL_q(2) in the non-semisimple case*, [arXiv:math/0509530](https://arxiv.org/abs/math/0509530), §2.5 for bounded tilting complexes.
- M. Kashiwara and P. Schapira, *Categories and Sheaves*, §11; native Mathlib homotopy and triangulated APIs supply the conventions.
