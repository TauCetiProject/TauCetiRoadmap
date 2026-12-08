# Roadmap: foundations of ∞-category theory

**Summary.** This roadmap is the first Part of the InfinityCategoryTheory family. It develops the homotopy
theory of Kan complexes and of ∞-categories (Mathlib's `SSet.Quasicategory`) following Kerodon, chapters 3
and 4, in Kerodon's order and terminology, together with the Joyal model structure and the covariant and
contravariant model structures, which Kerodon does not construct. It builds on Mathlib, on the simplicial-set
and quasicategory library of Tau Ceti and on the ModelCategoryTheory family.

- **Kan complexes (Layers 1–4, Kerodon §3.1–§3.6).** Layer 1: simplicial path categories and the homotopy
  coherent nerve in Kerodon's orientation (§1.0); Kan fibrations, covering maps, the homotopy category `hKan`
  with its cartesian monoidal structure, the ∞-category of spaces `𝒮`, homotopy equivalences and weak homotopy
  equivalences (§1.1); pointed Kan complexes, homotopy groups, contractibility, the long exact sequence and
  Whitehead's theorem (§1.2); braced simplicial sets, subdivision, `Ex` and `Ex^∞`, fiberwise criteria and the
  extension of Kan fibrations (§1.3). Layer 2: homotopy pullback and homotopy pushout squares, Mather's cube
  theorems, semisimplicial sets, excision. Layer 3: connectivity, coskeleta and weak coskeleta, `n`-groupoids,
  fundamental `n`-groupoids, truncated Kan complexes and morphisms, Postnikov towers. Layer 4: finite simplicial
  sets, exactness of geometric realization, Milnor's theorem, the equivalence of `hKan` with the homotopy
  category of CW complexes, Serre fibrations.
- **Fibrations of simplicial sets (Layers 5–8, Kerodon §4.1–§4.4).** Inner fibrations and subcategories of
  ∞-categories; left and right fibrations, fibrations in groupoids, covering maps; joins and slices of
  categories, simplicial sets and topological spaces; isomorphisms, isofibrations of ∞-categories, the core,
  natural isomorphisms, exponentiation; the Duskin nerve (§8.0).
- **The Joyal model structure (Layer 9; Cisinski ch. 3, HTT §2.2.5, §2.4.6).** Equivalences of ∞-categories,
  categorical equivalences and isofibrations of simplicial sets, categorical anodyne extensions, Joyal's
  theorem, the model structure, its cartesian closedness, the comparison with `Cat` and with the Kan–Quillen
  model structure.
- **Equivalence (Layer 10, Kerodon §4.5).** The homotopy category `hQCat`, minimal ∞-categories, categorical
  pullback and pushout squares, isofibrant diagrams, relative exponentiation and exponentiable morphisms.
- **The covariant and contravariant model structures (Layer 11; Cisinski §4.1–§4.4, §5.2–§5.3, Nguyen §4.1,
  HTT §2.1.4).** Existence, the fiberwise criterion, final and initial maps, proper and smooth maps with base
  change, invariance under categorical equivalence, the comparison with HTT's definition by cones.
- **Morphism spaces and what is built on them (Layers 12–15, Kerodon §4.6–§4.9).** Morphism spaces and their
  pinched variants, blunt joins, oriented fiber products, slice diagonals, morphism spaces of homotopy coherent
  nerves, the `hKan`-enriched homotopy category; truncated objects and morphisms, final objects, `n`-categories,
  homotopy `n`-categories; full, faithful, `n`-full and categorically connective functors, the recognition of
  equivalences, the Quillen equivalence `Path ⊣ N^hc` with simplicial categories; small, essentially small and
  locally small ∞-categories and fibrations.

**Headline theorems.**
- The fiberwise criterion for weak homotopy equivalences of Kan fibrations and the extension of Kan fibrations
  along anodyne morphisms (Kerodon, Prop. 3.3.7.1, tag 00ZN; Thm 3.3.8.1, tag 00ZS): §1.3.13, §1.3.16.
- Mather's cube theorems and excision (Kerodon, Thm 3.4.3.3, tag 011M; Thm 3.4.4.4, tag 011U; Thm 3.4.6.1,
  tag 012C): §2.3.2, §2.4.2, §2.6.2.
- Existence and universal property of fundamental `n`-groupoids, and the Postnikov tower (Kerodon,
  Thm 3.5.6.17, tag 054M; Cor. 3.5.8.9, tag 055V): §3.6.7, §3.8.6.
- Milnor's theorem and `hKan ≌ hTop_CW` (Kerodon, Thm 3.6.4.1, tag 0142; Thm 3.6.0.1, tag 012Z): §4.4.1, §4.5.5.
- Joyal's theorems on outer horns, Kan complexes among ∞-categories, and exponentiation for isofibrations
  (Kerodon, Thm 4.4.2.6, tag 019F; Prop. 4.4.2.1, tag 019D; Prop. 4.4.5.1, tag 01F1): §8.2, §8.5.3.
- The Joyal model structure: cofibrations the monomorphisms, weak equivalences the categorical equivalences,
  fibrations the isofibrations, fibrant objects the ∞-categories; combinatorial, left proper, cartesian closed
  (Cisinski, Thm 3.6.1; HTT, Thm 2.2.5.1, p. 89; Thm 2.4.6.1, p. 136): §9.3.1, §9.4.1, §9.4.3, §9.4.4, §9.5.2.
- Existence and uniqueness of minimal models (Kerodon, Prop. 4.5.2.13, tag 03TC; Prop. 4.5.2.15, tag 03TF):
  §10.2.4, §10.2.5.
- The covariant and contravariant model structures, the fiberwise criterion, properness of left fibrations and
  invariance under categorical equivalence (Cisinski, Thms 4.1.5, 4.1.16, 4.4.14, 5.2.14; HTT, Remark 2.1.4.11,
  p. 71): §11.1.4, §11.2.3, §11.4.4, §11.5.4.
- The blunt join and slice diagonal comparisons and the morphism spaces of homotopy coherent nerves (Kerodon,
  Thm 4.6.2.8, tag 01HV; Thm 4.6.4.19, tag 01KU; Thm 4.6.7.5, tag 01LE): §12.2.4, §12.4.7, §12.7.6.
- `C → h_{≤n}(C)` exists and is a local `(n − 1)`-truncation; `n`-categories and locally truncated ∞-categories
  (Kerodon, Cor. 4.7.9.16, tag 059P; Cor. 4.7.8.3, tag 058S): §13.9.8, §13.8.5.
- A functor of ∞-categories is an equivalence exactly when it is fully faithful and essentially surjective
  (Kerodon, Thm 4.8.4.1, tag 01JX): §14.4.2; the canonical factorization (Kerodon, Thm 4.8.7.3, tag 05CS):
  §14.7.2; `Path ⊣ N^hc` is a Quillen equivalence (HTT, Thm 2.2.5.1, p. 89; Thm 2.2.0.1, p. 72): §14.9.8,
  §14.9.11.
- An ∞-category is essentially κ-small exactly when it is locally κ-small with a κ-small set of isomorphism
  classes (Kerodon, Prop. 4.9.7.7, tag 03TW; HTT, Prop. 5.4.1.2, p. 419): §15.7.2.

## Scope and ownership

This roadmap owns the material of Kerodon §3.1–§4.9 that is absent from Mathlib and Tau Ceti, the Joyal model
structure and the covariant and contravariant model structures. Where a notion or statement of Kerodon is
already a library declaration, the layer names the declaration and specifies only the complement. Sections that
mirror a Kerodon subsection whose content is entirely supplied remain in place and say who supplies it.

Boundaries inside the family. Cartesian and cocartesian fibrations, covariant transport and the marked model
structures are Part CartesianFibrations, which also owns Kerodon, Prop. 4.9.8.10 (tag 05PE) and Variant 4.9.8.11
(tag 05PF) in its §3.8. ∞-bicategories, the ∞-category `QC`, the simplicial category attached to a strict
bicategory and the homotopy bicategory of a simplicial category, and the comparison `QC ≅ SSet.catInfty`, are
Part Straightening. Limits, colimits, cofinality (the identification of Kerodon's right cofinal maps with the
final maps of §11.3, Theorem A for ∞-categories) and the description of homotopy pullback and pushout squares as
limits in `𝒮` are Part LimitsAndKanExtensions. The reduction of exponentiability to inner horns (Kerodon,
Cor. 8.7.5.30, tag 05NG) is Part YonedaEmbedding §7.5.

Boundaries with ModelCategoryTheory. That family owns weak factorization systems and the small object argument,
Quillen functors, homotopy cartesian and cocartesian squares, properness, the theorem producing a model
structure from an exact cylinder and a class of anodyne extensions with its slices, final maps and proper maps,
the Kan–Quillen model structure, `Ex^∞`, homotopy groups with the long exact sequence and Whitehead's theorem,
connectivity, Moore's Postnikov sections, Eilenberg–MacLane complexes, monoidal and enriched model categories,
the Dwyer–Kan model structure and Bousfield localization. The Joyal, covariant and contravariant model
structures are instances of its Part CylinderModelStructures; their verification is Layers 9 and 11 here.
Kerodon's intrinsic definitions (homotopy pullback squares, categorical equivalences, isofibrations,
connectivity and truncatedness with integer indices) are the definitions of this family, and each is identified
with its model-categorical counterpart by a labelled statement.

Boundaries with other roadmaps. The AlgebraicTopology roadmap owns the Seifert–van Kampen theorems, excision
and Mayer–Vietoris for singular homology, the CW structure on realizations and the realization-unit theorem for
Kan complexes; the GeneralizedCohomology roadmap owns the Kelley product comparison for realizations, the
identification of `SSet.IsWeakHomotopyEquivalence` with the realization-based weak equivalences and the Quillen
equivalence with topological spaces; the CharacteristicClasses roadmap owns the counit theorem
`|Sing T| → T`. Layers 2 and 4 cite these and state only what Kerodon adds.

## Conventions

- **Terminology** is Kerodon's: ∞-category (`SSet.Quasicategory`), isomorphism of an ∞-category (HTT:
  equivalence; Tau Ceti's `SSet.Edge.IsEquivalence`), isofibration (HTT: categorical fibration), trivial Kan
  fibration (`(MorphismProperty.monomorphisms SSet).rlp`), equivalence of ∞-categories (Tau Ceti's
  `SSet.QCat.IsCategoricalEquivalence`), categorical equivalence of simplicial sets (HTT: weak categorical
  equivalence, shown equal to HTT's categorical equivalences in §14.9.10). Witness that the last two differ from
  simplicial homotopy equivalence: `Δ[1] → Δ[0]`.
- **Directions.** A morphism is an edge from vertex 0 to vertex 1. Left fibrations lift against `Λ[n, i]`,
  `0 ≤ i < n`. Witness: `{1} ⊆ Δ[1]` is a left fibration and not a right fibration. `K ⋆ L` has `K` over the
  vertex 0 of Δ[1]; `K▷ = K ⋆ Δ[0]`. Witness: `(∂Δ[n])▷ ≅ Λ[n+1, n+1]`.
- **Homotopy coherent nerve.** `Path[S]` and `N^hc` are Kerodon's (§1.0): chains ordered by reverse inclusion,
  and a 2-simplex of `N^hc(C)` with edges `f`, `g`, `h` contains an edge of the morphism simplicial set from
  `g ∘ f` to `h`. Mathlib's `SimplicialNerve C` is `N^hc` of the conjugate simplicial category. `𝒮` is
  `N^hc(SSet.SpacesΔ)`; Tau Ceti's `SSet.spaces` is isomorphic to it through `X ↦ Xᵒᵖ` (§1.1.14). Witness: for
  the simplicial category with two objects and `sHom x z = Δ[1]`, the nondegenerate 2-simplex of `N^hc` with
  degenerate face 2 has face 0 the vertex 0 and face 1 the vertex 1.
- **Homotopies and cylinders.** A homotopy from `f` to `g` is Mathlib's `SSet.Homotopy f g`, a map
  `X ⊗ Δ[1] ⟶ Y`; Kerodon writes `Δ[1] × X`. `Fun(B, X)` is `(ihom B).obj X`, whose `n`-simplices are the maps
  `B ⊗ Δ[n] ⟶ X`.
- **Fundamental group.** The group structure on `SSet.KanComplex.π 1 X x` is the library's: `[p] * [q]` is
  "first `p`, then `q`", the opposite of Kerodon's product; the action of `π 1` of the base on `π₀` of a fiber
  is a right action (§1.2.11). Witness: a 2-simplex with faces `(d₀, d₁, d₂) = (q, r, p)` gives `[p] * [q] = [r]`.
- **Indices.** Connectivity and truncatedness take integer indices; `sk_n(S)` is Mathlib's `S.skeleton (n + 1)`.
  Witnesses: `K(ℤ, 2)` is 2-connective and not 3-connective; `sk_0(Δ[1]) = ∂Δ[1]`.
- **Isofibrations.** Kerodon's isofibrations of ∞-categories lift isomorphisms with prescribed target, Tau
  Ceti's `SSet.CategoricalFibration` with prescribed source; they agree over an ∞-category (§8.1.4), and both
  agree there with the isofibrations of simplicial sets of §9.1.5 (§9.4.4). Witness that the notion is not
  vacuous: the inclusion of one object into the codiscrete groupoid on two objects.
- **Final and proper.** Final maps (§11.3) are HTT's cofinal maps and Kerodon's right cofinal maps; right
  anodyne maps are the final monomorphisms; a map is proper if its base changes preserve final maps, so left
  fibrations are proper (HTT calls this smooth). Witness: `{1} → Δ[1]` is final and `{0} → Δ[1]` is not. Tau
  Ceti's `SSet.IsFinal` is the criterion of Theorem A and is compared in Part LimitsAndKanExtensions §2.3.
- **Model structures** are terms `M : HomotopicalAlgebra.ModelCategory C` with stated classes
  (`SSet.joyalModelCategory`, `SSet.contravariantModelCategory A`, `SSet.covariantModelCategory A`), never
  global instances; Mathlib's scoped instances of `SSet.modelCategoryQuillen` remain the Kan–Quillen classes.
- **Sizes.** Simplicial sets are `SSet.{u}`; "small" is `u`-small. A set is κ-small when `HasCardinalLT X κ`
  (strict), a simplicial set when its type `S.N` of nondegenerate simplices is (§15.4.1). Witness: `Δ[1]` is
  ℵ₀-small, ℕ is not.
- **Locators.** Kerodon: number in the PDF of 2026-06-25 and the stable tag, as `(Kerodon, Prop. 4.3.6.1,
  tag 018F)`. HTT: number and printed page. Cisinski: number in *Higher Categories and Homotopical Algebra*.
  Nguyen: arXiv:1908.06879. Dugger–Spivak R and M: *Rigidification of quasi-categories* and *Mapping spaces in
  quasi-categories*.
- **Labels.** A statement is labelled `L.S.K`: layer, section, position. In a layer that mirrors a Kerodon
  section x.y, section `L.S` mirrors Kerodon x.y.S; Layer 1 has sections 1.1, 1.2, 1.3 for Kerodon §3.1, §3.2,
  §3.3. Other Parts cite this one at section level with the Kerodon tag, as
  `Part InfinityCategoryFoundations §7.6 (tag 018F)`. Section `L.0` holds prerequisites from Kerodon
  chapters 1–2.

## Exact supplier contracts

Paths are relative to `Mathlib/` and to `TauCeti/`. Each layer names in its text the further declarations it
uses; the list below fixes the principal ones with the facts that pin them.

### From Mathlib

- `SSet.Quasicategory`, `SSet.KanComplex` (an abbreviation for fibrancy), `SSet.modelCategoryQuillen` with
  `I`, `J`, `fibration_iff`, `cofibration_iff`, `rlp_monomorphisms`
  (`AlgebraicTopology/SimplicialSet/KanComplex.lean`, `…/CategoryWithFibrations.lean`).
  **Checks:** `Fibration f ↔ J.rlp f`; Δ[1] is not a Kan complex; no `ModelCategory SSet` term exists.
- `SSet.anodyneExtensions`, `SSet.innerAnodyneExtensions`, `SSet.innerFibrations`, `SSet.InnerFibration`, their
  small object argument instances at ℵ₀ and pushout-product theorems (`fibration_pullbackObjObjπ`,
  `anodyneExtensions_pushoutObjObjι`, `innerFibration_pullbackObjObjπ`, `innerAnodyneExtensions_pushoutObjObjι`)
  (`…/SimplicialSet/AnodyneExtensions/`, `AlgebraicTopology/Quasicategory/InnerFibration.lean`).
  **Checks:** both anodyne classes are defined as left lifting classes; `Λ[2, 0].ι` is not an inner horn
  inclusion.
- `SSet.Homotopy`, `SSet.RelativeMorphism`, `SSet.π₀`, `SSet.FundamentalGroupoid`, `SSet.Edge`,
  `SSet.Edge.CompStruct`, `SSet.HomotopyCategory`, `SSet.hoFunctor`, `CategoryTheory.nerveAdjunction`,
  `CategoryTheory.hoFunctor.preservesFiniteProducts`, `SSet.IsStrictSegal`, `SSet.opFunctor`.
  **Check:** `CompStruct e₀₁ e₁₂ e₀₂` has `e₀₂` the composite "`e₁₂` after `e₀₁`".
- `SSet.sd`, `SSet.ex`, `SSet.sdExAdjunction` (`…/SimplicialSet/Subdivision.lean`); `SSet.skeleton`,
  `SSet.cosk`, `SSet.coskAdj`, `SimplicialObject.IsCoskeletal`; `SSet.Finite`, `SSet.N`, `SSet.nonDegenerate`.
  **Checks:** `X.skeleton 0 = ⊥`; `SSet.Finite` counts nondegenerate simplices.
- `CategoryTheory.SimplicialCategory`, `SimplicialThickening`, `SimplicialNerve`
  (`AlgebraicTopology/SimplicialNerve.lean`). **Check:** the paths of `SimplicialThickening` are ordered by
  inclusion, so `SimplicialNerve C` is Kerodon's `N^hc(C^c)`.
- `SSet.coherentIso`, `CategoryTheory.WalkingIso`; `SSet.QCat` with its strict bicategory structure
  (`AlgebraicTopology/Quasicategory/StrictBicategory.lean`). **Check:** `coherentIso` has two vertices and an
  edge in each direction.
- `SSet.toTop`, `TopCat.toSSet`, `sSetTopAdj` (`AlgebraicTopology/SingularSet.lean`).
- `HomotopicalAlgebra.ModelCategory`, `ModelCategory.over`; `MorphismProperty.rlp`, `llp`,
  `HasSmallObjectArgument`, `IsCardinalForSmallObjectArgument`, `MorphismProperty.functorCategory`.
- `CategoryTheory.Join`, `Limits.Cone`, `Limits.Cocone`, `WithTerminal`, `WithInitial`,
  `AugmentedSimplexCategory`; `Functor.IsHomLift`, `IsStronglyCartesian`, `Functor.IsFibered`, `Functor.Fiber`;
  `Bicategory`, `StrictlyUnitaryLaxFunctor`, `Bicategory.IsLocallyGroupoid`, `Bicategory.Pith`; `Adhesive`.
  **Checks:** `Cone F` is Kerodon's `C_{/F}`; `WithTerminal C` is the right cone.
- `HasCardinalLT`, `Cardinal.IsRegular`, `Cardinal.IsInaccessible`, `Order.cof`, `Cardinal.univ`, `Small`
  (`SetTheory/Cardinal/`). **Checks:** `HasCardinalLT` is strict; `IsRegular` includes `ℵ₀ ≤ c`;
  `IsInaccessible` requires `ℵ₀ < c`.

### From Tau Ceti

- `SSet.IsWeakHomotopyEquivalence` (Kerodon's definition), `SSet.IsWeaklyContractible`, with two out of three,
  the comparison with homotopy inverses and `anodyneExtensions.isWeakHomotopyEquivalence`
  (`AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`, `…/WeaklyContractible.lean`).
  **Checks:** `∂Δ[1] ⟶ Δ[0]` is not one; `Δ[1] ⟶ Δ[0]` is.
- Trivial Kan fibrations: `SSet.rlp_monomorphisms_iff_fibration_and_isWeaklyContractible_fiber`,
  `exists_homotopy_inverse_of_rlp_monomorphisms`; factorizations
  `hasFunctorialFactorization_anodyneExtensions`, `…_monomorphisms`, `…_innerAnodyneExtensions`.
- `SSet.KanComplex.π` with `π.group`, `π.mul_mk_eq_iff`, `π.mapHom`, and `HomotopySequence.δ` with its
  exactness lemmas (`…/SimplicialSet/KanComplex/`). **Check:** `mk p * mk q = mk r` exactly when a 2-simplex
  has faces `(q, r, p)`.
- `SSet.fiber`, `SSet.ihomOver`, `SSet.ihomOver.fixedRestriction`; `TauCeti.SSet.lastVertex`,
  `sdRealizationHomeomorph`; `TopCat.smallSingularSubcomplex` with its pushout description;
  `TauCeti.isPushout_fundamentalGroupoid`, `TauCeti.isPushout_fundamentalGroup`.
- `SSet.SpacesΔ`, `SSet.spaces`, `SimplicialNerve.quasicategory`, `SimplicialNerve.fromNerve`, `vertexEquiv`,
  `edgeMk`, `homEquiv`, `TauCeti.HornThickening`, `TauCeti.SimplicialHomotopyCategory`,
  `EnrichedFunctor.IsDwyerKanEquivalence`. **Check:** `spaces : SSet.{u+1}`.
- Left and right fibrations: `SSet.LeftFibration`, `SSet.RightFibration`, `leftAnodyneExtensions`,
  `rightAnodyneExtensions` with pushout-products and cylinder lemmas
  (`…/AnodyneExtensions/LeftRight/`). **Check:** `LeftFibration p` lifts against `Λ[n, i].ι` for
  `i < Fin.last n`.
- Joins and slices: `SSet.join`, `join.homEquiv`, `join.associator`, `join.stdSimplexIso`, `SSet.slice`,
  `SSet.coslice`, `slice.homEquiv`, `slice.rightFibration_π`, `slice.quasicategory`.
  **Checks:** `join.inl` lies over the vertex 0; `slice.homEquiv` has the diagram on the right of the join.
- Isomorphisms and isofibrations: `SSet.Edge.IsEquivalence`, `SSet.core`, `SSet.isom`, `isom.rlp_evalAt`,
  the outer horn theorems (`SSet.InnerFibration.hasLift_horn_zero`,
  `Edge.isEquivalence_iff_hornFilling_zero`, `kanComplex_iff_quasicategory_and_forall_isEquivalence`),
  `SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`, `SSet.CategoricalFibration` with
  `fibration_core_map` and `categoricalFibration_pre_app`, `SSet.fullEnhancedSubcategory`
  (`AlgebraicTopology/Quasicategory/`). **Checks:** the nondegenerate edge of Δ[1] is not an isomorphism;
  `(Δ[1]).core` has no nondegenerate edge.
- `SSet.QCat.IsCategoricalEquivalence` with its closure lemmas; `TauCeti.CategoryTheory.Bicategory.Truncation`.
  **Check:** the nerve of a functor is one exactly when the functor is an equivalence of categories.
- Morphism spaces: `SSet.mappingSpace`, `SSet.leftMappingSpace`, `SSet.rightMappingSpace`, the comparison maps
  `toMappingSpace` and their being weak homotopy equivalences, `SSet.triangleSpace`, `SSet.mappingSpace.comp`
  with unitality and associativity up to homotopy, `SSet.IsFullyFaithful`.
  **Check:** for `X = Δ[1]`, `mappingSpace 0 1 ≅ Δ[0]` and `mappingSpace 1 0 = ∅`.
- `SSet.IsTerminalVertex`, `SSet.IsInitialVertex`; `TauCeti.dgNerve` with its mapping spaces;
  `TauCeti.HasSmallSpaceModel`, `SSet.IsLocallySmall`, `SSet.uliftFunctor`.
- Topology: `SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`, `SSet.simplicialRealizationCW`,
  `SSet.exists_finite_subcomplex_of_isCompact`, `ContinuousMap.IsWeakHomotopyEquivalence`,
  `TauCeti.TopCat.serreFibrations`, `TauCeti.CWType`.

### From ModelCategoryTheory

The family is [ModelCategoryTheory](../../ModelCategoryTheory/README.md); a citation `Part P §X.Y.Z` is the statement
with that label in its Part `P`.

- Part AccessibleLimits §3.2.1: isofibrations of categories.
- Part WeakFactorizationSystems §1.1.1 (monotonicity of generated classes), §1.2.1 (pushout-product calculus),
  §2.1.1, §2.1.2 (the small object argument and the weak factorization system it produces), §2.1.4 (for generators
  with finitely presentable sources and targets the factorization commutes with filtered colimits; used in §1.1.25,
  §5.3.2, §6.4.3, §14.8.3).
- Part ModelCategories §1.1.1 (Ken Brown), §1.3.1 (derived bifunctors), §2.1.1, §2.1.3 (Quillen adjunctions and
  derived adjunctions), §2.1.4 (a left adjoint preserving cofibrations whose right adjoint preserves fibrations
  between fibrant objects is left Quillen; used in §14.9.6), §2.2.1 (Quillen equivalences), §2.3.2 (a model
  structure is determined by its cofibrations and its fibrant objects; used in Layer 11), §3.1.1, §3.1.2, §3.1.4
  (homotopy colimit and limit cones), §3.2.2–§3.2.6 (homotopy cocartesian squares, the gluing lemma, sequential
  homotopy colimits), §3.2.7 (homotopy cartesian squares; used in Layers 2 and 10), §3.3.1, §3.3.3, §3.3.4
  (properness, pushouts along cofibrations in a left proper model category, pullbacks along fibrations in a right
  proper one), §4.1.1, §4.1.2 (combinatorial model categories, functorial factorizations), §4.3.2 (the canonical
  model structure on small categories; §9.6.1), §6.1.2 (projective and injective structures).
- Part ReedyCategories §4.1.4, §4.2.3: the Reedy structure on diagrams indexed by an inverse category and on
  simplicial objects is the injective one (§10.7.3, §10.7.9).
- Part CylinderModelStructures §1.1.1, §1.1.4 (exact cylinders, the cylinder of an interval of a presheaf
  category), §1.2.1–§1.2.3 (right and left anodyne classes, classes that are both, the class generated by a set),
  §1.3.1, §1.3.3, §1.3.4 (homotopy, deformation retracts), §1.4.3 (boundary inclusions generate the monomorphisms),
  §1.4.4 (a class of presheaves on an Eilenberg–Zilber category containing the representables and closed under
  coproducts, pushouts along monomorphisms and sequential colimits of monomorphisms contains all presheaves; used
  in §12.2.4, §12.7.5), §2.1.2–§2.1.4, §2.2.1, §2.2.2 (the model structure of a homotopical structure: existence,
  uniqueness, combinatorial, left proper), §2.2.3 (a weak equivalence between fibrant objects is a homotopy
  equivalence for the cylinder; used in §11.2.3), §2.2.4 (the left Quillen criterion, with an arbitrary model
  category as target), §3.1.1 (slices), §3.2.1–§3.2.3 (final maps), §3.3.2 (pullbacks of deformation retracts).
- Part KanQuillen §1.2.1–§1.2.3 (the Kan–Quillen model structure, combinatorial and left proper, its homotopy
  category), §1.3.1 (finite products), §1.4.3 (diagonals of bisimplicial sets), §2.1.1–§2.1.3, §2.2.1–§2.2.3
  (subdivision, `Ex`, `Ex^∞`), §2.3.1 (right properness), §2.3.2 (the fibrations are the Kan fibrations and the
  trivial cofibrations the anodyne extensions), §3.1.1–§3.1.5 (homotopy groups: commutativity, change of base
  point, the fundamental groupoid, homotopy invariance, the end of the long exact sequence), §3.2.1–§3.2.3
  (Whitehead's theorem), §3.3.2 (filtered colimits), §3.4.1 (the simplexwise criterion; §2.2.15, §2.2.16),
  §3.5.1–§3.5.3 (categories of simplices, Quillen's Theorem A for nerves, homotopy colimits by simplicial
  replacement; used in §14.9), §4.1.1, §4.1.2, §4.2.1, §4.3.1 (connectivity), §5.1.1, §5.1.2, §5.2.1
  (truncatedness, Postnikov sections and towers), §5.3.1, §5.3.4–§5.3.6 (Eilenberg–MacLane complexes).
- Part MonoidalModelCategories §1.1.1, §2.1.1 (Quillen adjunctions of two variables, monoidal model categories;
  §9.5.2), §3.1.1, §5.1.1 (simplicial model categories, the Kan–Quillen structure as a monoidal model category;
  §11.7.2).
- Part EnrichedHomotopyTheory §3.1.1, §3.2.2, §4.4.3: the Dwyer–Kan model structure on simplicial categories, its
  generating cofibrations, its fibrant objects and the fibrations between them (§14.9.6, §14.9.11).
- Part BousfieldLocalization §2.1.3: localizations of a model structure (§9.6.4).

The following fact is used in a form which the labelled statements of that family do not contain; it is cited by
Part, with the locator of the literature:
- for a simplicial set `K` and the diagram `(n, σ) ↦ Δ[n]` on its category of simplices, the canonical map from the
  homotopy colimit, formed by simplicial replacement, to the colimit `K` is a weak homotopy equivalence (Part
  KanQuillen, whose §3.5.1 states the comparison through the last-vertex map and whose §3.5.3 states the homotopy
  colimit; Hirschhorn, §18.9); used in §14.9.7.

### From EnrichedCategories

The roadmap is [EnrichedCategories](../../EnrichedCategories/README.md); a citation `EnrichedCategories §X.Y.Z` is
the statement with that label in it.

- EnrichedCategories §7.2.1: the category of small `V`-categories is cocomplete (§1.0.4, for `V = SSet`).

### From other roadmaps

- AlgebraicTopology: Layer 1 (Seifert–van Kampen), Layer 3 (small chains, excision, Mayer–Vietoris), §4.7
  (`simplicialRealizationCW`), §8.2 (the realization-unit theorem for Kan complexes).
- GeneralizedCohomology G2.1: `realizationProductKelleyComparison`, the realization criterion for weak
  homotopy equivalences, the Quillen equivalence between simplicial sets and topological spaces.
- CharacteristicClasses C1.2: the counit `|Sing T| → T` is a weak homotopy equivalence.

## How to read the build

Layers 1–4 are the homotopy theory of Kan complexes. Layer 1 opens with the prerequisites on simplicial
categories that the whole family uses (§1.0) and then follows Kerodon §3.1–§3.3; a large part of it is supplied
by the libraries and by ModelCategoryTheory, Part KanQuillen, and the labelled statements are the complement.
Layers 2 and 3 use only Layer 1. Layer 4 compares with topological spaces and is used afterwards only through
finite simplicial sets (§4.1) and the comparison of `𝒮` with spaces (§4.5).

Layers 5–8 are the combinatorial theory of fibrations of simplicial sets and use no model structure other than
the Kan–Quillen classes of Mathlib. Layer 8 ends with exponentiation for isofibrations of ∞-categories, which
is the input of Joyal's theorem in Layer 9.

Layer 9 constructs the Joyal model structure from the cylinder `J × −`, `J` the nerve of the free-living
isomorphism, by the existence theorem of ModelCategoryTheory, Part CylinderModelStructures §2.2.1, and identifies its
classes with Kerodon's notions; it owns the definitions of equivalence of ∞-categories, categorical equivalence
and isofibration of simplicial sets, and the entries of Kerodon §4.5.4 and §4.5.6 that are properties of the
model structure. Layer 10 contains the rest of Kerodon §4.5 and uses the model structure wherever that shortens
Kerodon's arguments. Layer 11 constructs the covariant and contravariant model structures over a base and
proves their invariance under categorical equivalence without straightening.

Layers 12–15 follow Kerodon §4.6–§4.9. Layer 12 uses Layers 9–11 for the comparison theorems. Layer 13 uses
Layer 3 (truncation of Kan complexes) and Layers 10 and 12. Layer 14 contains, besides Kerodon §4.8, the
comparison of ∞-categories with simplicial categories (§14.9), which rests on §12.7. Layer 15 fixes the
treatment of sizes for the family.

Every layer ends with Examples, which pin the definitions and conventions, and with a paragraph of
Dependencies. A reader who needs a single notion finds its Kerodon subsection x.y.z at section `L.z` of the
layer mirroring Kerodon §x.y.

## Layer 1: Kan complexes

The layer assembles the homotopy theory of Kan complexes in the form in which the rest of the family uses it
(source: Kerodon §3.1, §3.2 and §3.3). Section 1.1 treats Kan fibrations, anodyne morphisms, exponentiation,
covering maps, the homotopy category hKan, the ∞-category of spaces 𝒮, homotopy equivalences, weak homotopy
equivalences and fibrant replacement. Section 1.2 treats pointed Kan complexes, homotopy groups, contractibility,
the long exact sequence of a Kan fibration, Whitehead's theorem and the closure properties of homotopy
equivalences. Section 1.3 treats braced simplicial sets, subdivision, the functors Ex and Ex^∞, the fiberwise
characterizations of weak homotopy equivalences and the extension of Kan fibrations along anodyne morphisms.

A large part of these three sections is supplied. Mathlib supplies Kan complexes, Kan fibrations, anodyne
extensions with their pushout-products, exponentiation, simplicial homotopies, π₀, the fundamental groupoid and
the adjunction Sd ⊣ Ex. Tau Ceti supplies weak homotopy equivalences (in Kerodon's form), weak contractibility,
trivial Kan fibrations and their fibers, the homotopy groups with their group structure, the long exact sequence,
the functorial factorizations, relative function complexes and the last vertex map.
ModelCategoryTheory, Part KanQuillen supplies the Kan–Quillen model structure, Ex^∞, right properness, the
identification of the fibrations and of the trivial cofibrations, the commutativity of the higher homotopy
groups, change of base point, Whitehead's theorem and the stability of weak homotopy equivalences under finite
products and filtered colimits. Each section names its suppliers; the labelled statements are the complement.

The numbering follows Kerodon: section 1.1 is Kerodon §3.1, section 1.2 is Kerodon §3.2, section 1.3 is Kerodon
§3.3, and inside each section the statements follow the order of Kerodon's subsections, each of which is
introduced by a sentence naming it. Throughout, Fun(B, X) is the internal hom `(ihom B).obj X` of `SSet.{u}`, a
trivial Kan fibration is a morphism in `(MorphismProperty.monomorphisms SSet).rlp` (equivalently in
`SSet.modelCategoryQuillen.I.rlp`, by `rlp_monomorphisms` of Mathlib's `CategoryWithFibrations.lean`), a Kan
fibration is a morphism `p` with `HomotopicalAlgebra.Fibration p` for Mathlib's structure
`SSet.modelCategoryQuillen` (`fibration_iff : Fibration f ↔ J.rlp f`), and the fiber X_s of `f : X ⟶ S` over a
vertex `s` is Tau Ceti's subcomplex `SSet.fiber f s`. A homotopy from `f` to `g` is a term of Mathlib's
`SSet.Homotopy f g`, that is a map `h : X ⊗ Δ[1] ⟶ Y` with `ι₀ ≫ h = f` and `ι₁ ≫ h = g`; Kerodon writes the
interval on the left, Δ[1] × X.

### 1.0 Prerequisites

The section fixes, once for the whole family, the simplicial path categories, the homotopy coherent nerve and
its left adjoint (Kerodon §2.4.2–§2.4.6). The libraries supply simplicial categories
(`CategoryTheory.SimplicialCategory`, `CategoryTheory.EnrichedFunctor`, `CategoryTheory.EnrichedCat`), the
simplicial thickening `CategoryTheory.SimplicialThickening J` of a linear order, the simplicial set
`CategoryTheory.SimplicialNerve C` with `simplicialNerveMap`, `simplicialNerveFunctor`,
`SimplicialNerve.vertexEquiv`, `SimplicialNerve.edgeMk`, `SimplicialNerve.homEquiv`, `SimplicialNerve.fromNerve`,
the theorem of Cordier and Porter `SimplicialNerve.quasicategory`, and the homotopy category of a simplicial
category `TauCeti.SimplicialHomotopyCategory` with `EnrichedFunctor.mapHomotopyCategory` (Kerodon,
Constr. 2.4.6.1, tag 00LX). A simplicial category is locally Kan if all its simplicial sets of morphisms
`sHom x y` are Kan complexes (Kerodon, Def. 2.4.1.8, tag 00JY).

Convention. In `SimplicialThickening J` the morphisms from `i` to `j` form the nerve of the set of subsets of
the interval from `i` to `j` containing `i` and `j`, ordered by inclusion (HTT, Def. 1.1.5.1, p. 19). Kerodon
orders these subsets by reverse inclusion (Kerodon, Notation 2.4.3.1, tag 00KN; Rem. 2.4.3.6, tag 00KT). The
family follows Kerodon: `Path[Q]` and `N^hc` are the objects of §1.0.2 and §1.0.3, and `SimplicialNerve C` is
`N^hc(C^c)` for the conjugate simplicial category `C^c` of §1.0.1. Witness: a 2-simplex of `N^hc(C)` with edges
`f : X₀ → X₁`, `g : X₁ → X₂`, `h : X₀ → X₂` contains an edge of `sHom X₀ X₂` from `g ∘ f` to `h`; a 2-simplex of
`SimplicialNerve C` with the same edges contains an edge from `h` to `g ∘ f`. For `C` with two objects `x`, `z`
and `sHom x z = Δ[1]`, the simplicial set `N^hc(C)` has exactly one nondegenerate 2-simplex whose face 2 is
degenerate at `x`; its face 0 is the vertex 0 of Δ[1] and its face 1 is the vertex 1, and in `SimplicialNerve C`
the two are exchanged.

**1.0.1.** Define the conjugate and the opposite of a simplicial category (Kerodon, Ex. 2.4.2.12, tag 00KE;
Rem. 2.4.2.13, tag 00KF). For a simplicial category `C`, the conjugate `C^c` has the objects of `C` and
`sHom_{C^c} X Y = (sHom_C X Y)ᵒᵖ`, with composition the image under `SSet.opFunctor` of that of `C`; the
opposite `Cᵒᵖ` has `sHom_{Cᵒᵖ} X Y = sHom_C Y X`. API: both are involutive functors on small simplicial categories
and commute with each other; `C^c` and `C` have the same underlying category and the same homotopy category;
`C^c` is locally Kan if and only if `C` is (Kerodon, Rem. 2.4.2.15, tag 00KH); an ordinary category `𝒞` is
regarded as the constant simplicial category with discrete simplicial sets of morphisms (Kerodon, Ex. 2.4.2.4,
tag 00K6), this functor is fully faithful and left adjoint to the underlying category functor, simplicial
functors from a constant simplicial category to `D` being the functors to the underlying category of `D`
(Kerodon, Rem. 2.4.2.6, tag 00K8), and the conjugate of a constant simplicial category is itself; more
generally the conjugate of the simplicial category attached to a strict bicategory is the simplicial category
of the conjugate bicategory (Kerodon, Rem. 2.4.2.14, tag 00KG; the simplicial category of a strict bicategory
is Part Straightening §1.0.5); for the simplicial category `SSet.SpacesΔ` of Kan complexes the functor `X ↦ Xᵒᵖ`
with the isomorphisms `Fun(X, Y)ᵒᵖ ≅ Fun(Xᵒᵖ, Yᵒᵖ)` is an isomorphism of simplicial categories from the conjugate
onto `SSet.SpacesΔ` (the corresponding statement for ∞-categories is Part Straightening §2.0.1).

*Needs:* `CategoryTheory.SimplicialCategory`, `CategoryTheory.EnrichedCat`, `SSet.opFunctor`.

**1.0.2.** Define the simplicial path category `Path[Q]` of a partially ordered set `Q` (Kerodon, Notation
2.4.3.1, tag 00KN). Its objects are the elements of `Q`; `sHom i j` is the nerve of the set of finite, nonempty,
linearly ordered subsets `S ⊆ Q` with least element `i` and greatest element `j`, ordered by reverse inclusion
(empty if `i ≰ j`); composition is induced by union. API: functoriality in monotone maps, `S ↦ f(S)`; for a
linear order `J`, an isomorphism of simplicial categories `Path[J] ≅ (SimplicialThickening J)^c` natural in
`J`; `Path[Qᵒᵈ] ≅ Path[Q]ᵒᵖ`; the underlying category of `Path[Q]` is the free category on the directed graph of
pairs `i < j` (Kerodon, Rem. 2.4.3.4, tag 00KR); the simplicial functor `Path[Q] → Q` which is the identity on
objects has weakly contractible or empty simplicial sets of morphisms (each `sHom i j` with `i ≤ j` is the nerve
of a poset with a largest element); for `Q = [n]` the simplicial set `sHom i j` with `i < j` is isomorphic to
the cube `(Δ[1])^{j−i−1}`.

*Needs:* `CategoryTheory.SimplicialThickening`, `CategoryTheory.SimplicialThickening.Path`, §1.0.1.

**1.0.3.** Define the homotopy coherent nerve `N^hc(C)` of a simplicial category `C` (Kerodon, Def. 2.4.3.5, tag
00KS; HTT, Def. 1.1.5.5, p. 22, where the conjugate convention is used). Its `n`-simplices are the simplicial
functors `Path[[n]] → C`; it is realized as `SimplicialNerve (C^c)`, through the isomorphism of §1.0.2 and the
bijection between simplicial functors `D^c → C^c` and `D → C`. API: functoriality in simplicial functors, `N^hc`
being the functor associated with the cosimplicial object `[n] ↦ Path[[n]]` of simplicial categories (Kerodon, Rem.
2.4.3.7, tag 00KU); `N^hc(C^c) ≅ SimplicialNerve C` naturally in `C`; the vertices are the objects of `C` and the
edges are the morphisms of the underlying category, the comparison map `nerve C₀ → N^hc(C)` from the nerve of the
underlying category being a monomorphism bijective in dimensions `≤ 1` (Kerodon, Rem. 2.4.3.8, tag 00KV; Ex.
2.4.3.9, tag 00KW; `SimplicialNerve.fromNerve`, `SimplicialNerve.bijective_fromNerve_app`); for a diagram of
objects and morphisms `f₁₀ : X₀ → X₁`, `f₂₁ : X₁ → X₂`, `f₂₀ : X₀ → X₂`, the 2-simplices of `N^hc(C)` with this
boundary correspond bijectively to the edges of `sHom X₀ X₂` from `f₂₁ ∘ f₁₀` to `f₂₀` (Kerodon, Ex. 2.4.3.10, tag
00KX; Prop. 2.4.6.10, tag 00M5); for `n > 0` the extensions of a map `∂Δ[n] → N^hc(C)` to `Δ[n]` correspond to the
extensions of the induced map from the boundary of the cube `(Δ[1])^{n−1}` to `sHom X₀ X_n` over the whole cube
(Kerodon, Cor. 2.4.6.13, tag 00M8), and the fillers of an inner horn to extensions from the cube with one open face
removed (Kerodon, Cor. 2.4.5.10, tag 00LT); `N^hc(C)` is an ∞-category when `C` is locally Kan (Kerodon, Thm
2.4.5.1, tag 00LJ; `SimplicialNerve.quasicategory` applied to `C^c`); `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`; for a constant
simplicial category `N^hc(C) = nerve C` (Kerodon, Ex. 2.4.3.12, tag 00KZ); the nerve of a full simplicial
subcategory is the full simplicial subset on its objects (`SimplicialNerve.fullSubcategoryIso`), and `N^hc` carries
a simplicial functor that is injective on objects and a monomorphism on morphism simplicial sets to a monomorphism
(`SimplicialNerve.mono_simplicialNerveMap`).

*Needs:* §1.0.1, §1.0.2; `CategoryTheory.SimplicialNerve`, `CategoryTheory.simplicialNerveMap`,
`SimplicialNerve.quasicategory`, `SimplicialNerve.fromNerve`, `SimplicialNerve.fullSubcategoryIso`.

**1.0.4.** Prove that the category of small simplicial categories `EnrichedCat.{u, u + 1, u} SSet.{u}` has small
limits and colimits (Kerodon, Prop. 2.4.1.13, tag 00K3). The route: the forgetful functor to simplicial objects
in `Cat` is an isomorphism onto the simplicial objects whose simplicial set of objects is constant; limits are
computed levelwise; colimits are computed by forming the colimit of the sets of objects and then the levelwise
colimit in `Cat` over the fixed set of objects, using Mathlib's colimits in `Cat`. For colimits this is the case
`V = SSet` of EnrichedCategories §7.2.1.

*Needs:* `CategoryTheory.EnrichedCat`, `HasColimits Cat`.

**1.0.5.** Construct the path category functor `Path : SSet.{u} ⥤ EnrichedCat.{u, u + 1, u} SSet.{u}` and the
adjunction `Path ⊣ N^hc` (Kerodon, Def. 2.4.4.1, tag 00L1; Notation 2.4.4.2, tag 00L2; Prop. 2.4.4.3, tag 00L3;
Cor. 2.4.4.4, tag 00L4; HTT, Def. 1.1.5.5, p. 22). `Path` is the left Kan extension along the Yoneda embedding
of `[n] ↦ Path[[n]]`; a morphism `u : S → N^hc(C)` exhibits `C` as a path category of `S` when composition with
`u` is a bijection from simplicial functors `C → D` to maps `S → N^hc(D)` for every `D`. API: `Path` preserves
colimits; `Path[Δ[n]] ≅ Path[[n]]` (Kerodon, Ex. 2.4.4.6, tag 00L6); the objects of `Path[S]` are the vertices
of `S`; `Path[Sᵒᵖ] ≅ Path[S]ᵒᵖ`; a monomorphism `S → S'` induces a simplicial functor which is injective on
objects and a monomorphism on every simplicial set of morphisms (Kerodon, Rem. 2.4.4.12, tag 01GD); the
conjugate form: `S ↦ Path[S]^c` is left adjoint to `simplicialNerveFunctor`. The route: existence of the left
Kan extension from §1.0.4; the adjunction is the nerve–realization adjunction of the cosimplicial object
`[n] ↦ Path[[n]]`.

*Needs:* §1.0.2, §1.0.3, §1.0.4; Mathlib's left Kan extension along Yoneda (`CategoryTheory.Presheaf`).

**1.0.6.** Prove the explicit description of `Path[S]` (Kerodon, Notation 2.4.4.9, tag 00L9; Thm 2.4.4.10,
tag 00LA). For a simplicial set `S` and `m ≥ 0` let `E(S, m)` be the set of pairs `(σ, I)` where
`σ : Δ[k] → S` is a nondegenerate simplex of dimension `k > 0` and `I = (I₀ ⊇ I₁ ⊇ ⋯ ⊇ I_m)` is a chain of
subsets of `[k]` with `I₀ = [k]` and `I_m = {0, k}`. Then the category of `m`-simplices of `Path[S]` (objects
the vertices of `S`, morphisms the `m`-simplices of the simplicial sets of morphisms) is free on the directed
graph with vertex set `S₀` and edge set `E(S, m)`, the edge `(σ, I)` going from `σ(0)` to `σ(k)`. The route is
Kerodon's: reduction to `S = Δ[n]` by the colimit description of §1.0.5 and the monomorphism clause there, then
a direct count in `Path[[n]]` (Kerodon, Lemma 2.4.4.16, tag 00LF).

*Needs:* §1.0.2, §1.0.5.

**1.0.7.** Prove that for a partially ordered set `Q` the simplicial functor `Path[N(Q)] → Path[Q]`, adjoint to
the map `N(Q) → N^hc(Path[Q])` given on `n`-simplices by functoriality of §1.0.2 along chains `[n] → Q`, is an
isomorphism (Kerodon, Prop. 2.4.4.15, tag 00LE; HTT, Ex. 1.1.5.9, p. 21). The route: both sides have object set
`Q`; the simplicial sets of morphisms are compared by §1.0.6.

*Needs:* §1.0.2, §1.0.5, §1.0.6.

**1.0.8.** Prove the description of the path categories of horns and boundaries (Kerodon, Prop. 2.4.5.8, tag 00LR;
Prop. 2.4.6.12, tag 00M7). Notation (Kerodon, Notation 2.4.5.2, tag 00LK; Notation 2.4.5.5, tag 00LN): for a finite
set `I` the cube `□^I` is `(Δ[1])^I`; its faces are the subcomplexes `{ε} × □^{I∖{i}}`, `ε = 0, 1`; its boundary
`∂□^I` is the union of all faces; for `i ∈ I` the hollow cubes `⊓^I_i` and `⊔^I_i` are the unions of all faces
except `{1} × □^{I∖{i}}`, respectively except `{0} × □^{I∖{i}}`. For `0 < i < n` the simplicial functor `Path[Λ[n,
i]] → Path[Δ[n]]` is bijective on objects, an isomorphism on `sHom j k` unless `(j, k) = (0, n)`, and on `sHom 0 n`
the inclusion into the cube `(Δ[1])^{n−1}` of the union of all its faces except one (the face on which the
coordinate `i` takes the value corresponding to "`i` omitted"). For `n > 0` the functor `Path[∂Δ[n]] → Path[Δ[n]]`
is an isomorphism away from `sHom 0 n`, where it is the inclusion of the boundary of the cube. Consequently each of
these functors is a pushout of `E[A] → E[B]` for the corresponding inclusion `A ⊆ B` of simplicial sets, where
`E[K]` denotes the simplicial category with two objects `x`, `y`, `sHom x y = K`, `sHom y x = ∅` and trivial
endomorphisms (Kerodon, Prop. 2.4.5.9, tag 00LS), and the corollaries on simplices quoted in §1.0.3 follow. The
route: §1.0.6; Tau Ceti's `TauCeti.HornThickening` (`SimplicialNerve/HornThickening/Basic.lean`) contains the horn
case in the conjugate convention.

*Needs:* §1.0.5, §1.0.6; `TauCeti.HornThickening`.

**1.0.9.** Prove that the homotopy category of the homotopy coherent nerve of a locally Kan simplicial category is
the homotopy category of the simplicial category (Kerodon, Prop. 2.4.6.9, tag 00M4; Cor. 2.4.6.8, tag 00M3). Let
`C` be locally Kan. There is an isomorphism of categories from the homotopy category `(N^hc(C)).HomotopyCategory`
of the ∞-category `N^hc(C)` to `TauCeti.SimplicialHomotopyCategory C` which is the identity on objects and sends
the class of the edge of a morphism `f : x ⟶ y` of `C` to `SimplicialHomotopyCategory.homMk` of the vertex of `sHom
x y` corresponding to `f`; it is natural in simplicial functors. In particular two morphisms `f, g : x ⟶ y` of `C`
are homotopic as edges of `N^hc(C)` if and only if the corresponding vertices of `sHom x y` lie in the same
connected component (Kerodon, Ex. 2.4.6.11, tag 00M6). Moreover `C ↦ SimplicialHomotopyCategory C` is left adjoint
to the inclusion of categories into simplicial categories as constant ones, so that for every simplicial set `S`
the homotopy category of the simplicial category `Path[S]` is the homotopy category `S.HomotopyCategory` of `S`.
The route: the functor is defined on edges through the bijection of §1.0.3; it is well defined and faithful because
a 2-simplex of `N^hc(C)` with edges `f`, `𝟙`, `g` is an edge of `sHom x y` between the vertices of `f` and `g`
(§1.0.3), and edges of a Kan complex can be reversed; it is full because every edge comes from a morphism. The
second assertion composes the adjunctions `Path ⊣ N^hc` and `CategoryTheory.nerveAdjunction`, using that `N^hc` of
a constant simplicial category is the nerve.

*Needs:* §1.0.3, §1.0.5; `TauCeti.SimplicialHomotopyCategory`, `SimplicialHomotopyCategory.homEquiv`,
`SSet.HomotopyCategory`, Tau Ceti's `Quasicategory/HomotopyCategory.lean` (`homMk_eq_homMk_iff`),
`CategoryTheory.nerveAdjunction`.

### 1.1 The homotopy theory of Kan complexes

Kerodon §3.1.1 (Kan fibrations). Kan fibrations (Kerodon, Def. 3.1.1.1, tag 00T1) are Mathlib's `Fibration`
for `SSet.modelCategoryQuillen`, and a simplicial set is a Kan complex exactly when its map to Δ[0] is a Kan
fibration (`SSet.KanComplex` is an abbreviation for fibrancy; `isFibrant_iff_of_isTerminal`). Mathlib supplies
the closure of Kan fibrations under isomorphisms, retracts, composition and base change (the instances of
`CategoryWithFibrations.lean` and the general closure properties of `MorphismProperty.rlp`), and
`isFibrant_of_fibration` (the source of a Kan fibration over a Kan complex is a Kan complex); Tau Ceti supplies
`SSet.fiber.kanComplex` (fibers of Kan fibrations are Kan complexes) and `SSet.fibration_fromPreimage`. The
characterization of the inclusions of simplicial subsets that are Kan fibrations (Kerodon, Ex. 3.1.1.4,
tag 01GE) is part of §1.1.9.

**1.1.1.** Prove that Kan fibrations are local on the base (Kerodon, Rem. 3.1.1.7, tag 00ZW). Let `f : X ⟶ S`
be a morphism of simplicial sets. If for every `n` and every simplex `σ : Δ[n] ⟶ S` the projection
`Δ[n] ×_S X ⟶ Δ[n]` is a Kan fibration, then `f` is a Kan fibration. Consequently, for a pullback square with
`f' : X' ⟶ S'` the base change of `f` along `g : S' ⟶ S`, if `g` is surjective on simplices of every dimension
and `f'` is a Kan fibration, then `f` is a Kan fibration. The same two statements hold for trivial Kan
fibrations, with ∂Δ[n] ⊆ Δ[n] in place of the horns. The route: a lifting problem for a horn Λ[n, i] ⊆ Δ[n]
against `f` with bottom map `σ` is a lifting problem against the base change of `f` along `σ`; in the second
statement `σ` lifts to `S'` by surjectivity.

*Needs:* `HomotopicalAlgebra.Fibration`, `SSet.modelCategoryQuillen.fibration_iff`, `CategoryTheory.IsPullback`.

**1.1.2.** Prove that Kan fibrations are closed under filtered colimits (Kerodon, Rem. 3.1.1.8, tag 00X6). Let
`J` be a small filtered category and `F : J ⥤ Arrow SSet.{u}` a functor such that every `F j` is a Kan
fibration. Then the colimit of `F` in `Arrow SSet` is a Kan fibration; in particular a filtered colimit of Kan
complexes is a Kan complex. The same holds for trivial Kan fibrations. The route: Λ[n, i], ∂Δ[n] and Δ[n] have
finitely many nondegenerate simplices, so maps out of them into a filtered colimit, and equalities between such
maps, factor through a stage; a lifting problem against the colimit therefore comes from a lifting problem
against some `F j`.

*Needs:* `SSet.Finite` and the finite presentability of finite simplicial sets
(`Mathlib/AlgebraicTopology/SimplicialSet/Presentable.lean`), `CategoryTheory.IsFiltered`.

Kerodon §3.1.2 (anodyne morphisms). Anodyne morphisms (Kerodon, Def. 3.1.2.1, tag 00UH) are Mathlib's
`SSet.anodyneExtensions`, with `anodyneExtensions_eq_llp_rlp` (Kerodon, Rem. 3.1.2.7, tag 00UN; Cor. 3.1.8.5,
tag 00X8), `anodyneExtensions_eq_retracts_transfiniteCompositions` (the weakly saturated class generated by the
horn inclusions), `anodyneExtensions.horn_ι`, `innerAnodyneExtensions_le` (Kerodon, Ex. 3.1.2.4, tag 00UL) and
Tau Ceti's `SSet.anodyneExtensions_le_monomorphisms` (Kerodon, Rem. 3.1.2.3, tag 00UK). The stability of anodyne
morphisms under pushout-product with monomorphisms (Kerodon, Prop. 3.1.2.9, tag 014D) is Mathlib's
`anodyneExtensions_pushoutObjObjι`, with `anodyneExtensions.whiskerLeft` and `anodyneExtensions.whiskerRight`. The
steps of Kerodon's proof (Kerodon, Lemma 3.1.2.10, tag 00TG: the horn inclusion Λ[n, i] ⊆ Δ[n] is a retract of
its pushout-product with `{0} ⊆ Δ[1]` or `{1} ⊆ Δ[1]`; Lemma 3.1.2.11, tag 03X4; Lemma 3.1.2.12, tag 00TH: the
filtration of `Δ[n] ⊗ Δ[1]` by pushouts of horn inclusions) are contained in Mathlib's proof, the filtration
being the regular pairing of `SSet.prodStdSimplex` in `AnodyneExtensions/PushoutProduct.lean`.

**1.1.3.** Prove that vertex inclusions of simplices are anodyne (Kerodon, Ex. 3.1.2.5, tag 0218). For
`0 ≤ i ≤ n` the map `Δ[0] ⟶ Δ[n]` classifying the vertex `i` is anodyne. The route: an inclusion of
subcomplexes `A ⊆ B` with a retraction `r : B ⟶ A` and a homotopy `h : B ⊗ Δ[1] ⟶ B` between `r` and `𝟙 B`, in
either direction, which is constant along `A`, is a retract of its pushout-product with the inclusion of a
vertex of Δ[1], hence anodyne by `anodyneExtensions_pushoutObjObjι`. Apply this to `{i} ⊆ Δ[{0, …, i}]` (retraction
the constant map, homotopy the nerve of the natural transformation `j ≤ i`) and to `Δ[{0, …, i}] ⊆ Δ[n]`
(retraction `j ↦ min(j, i)`, homotopy the nerve of `min(j, i) ≤ j`).

*Needs:* `SSet.anodyneExtensions`, `anodyneExtensions_pushoutObjObjι`, `CategoryTheory.NatTrans.nerveHomotopy`.

**1.1.4.** Prove that a Kan fibration which is surjective on vertices is surjective on simplices (Kerodon,
Rem. 3.1.2.8, tag 050K). Let `f : X ⟶ S` be a Kan fibration such that `f.app (op ⦋0⦌)` is surjective. Then
`f.app (op ⦋n⦌)` is surjective for every `n`. The route: lift an `n`-simplex of `S` along the anodyne vertex
inclusion `Δ[0] ⟶ Δ[n]` of §1.1.3, starting from a preimage of its vertex 0.

*Needs:* §1.1.3; `anodyneExtensions_eq_llp_rlp`.

Kerodon §3.1.3 (exponentiation for Kan fibrations). Mathlib supplies `fibration_pullbackObjObjπ` (Kerodon,
Thm 3.1.3.1, tag 00TK): for a monomorphism `i : A ⟶ B` and a Kan fibration `f : X ⟶ S` the map
Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X) is a Kan fibration, with the instances for its corollaries
(Kerodon, Cor. 3.1.3.2, tag 00TL; Cor. 3.1.3.3, tag 00TM; Cor. 3.1.3.4, tag 00TN: Fun(B, X) is a Kan complex
when `X` is). Tau Ceti supplies `SSet.rlp_monomorphisms_pullbackObjObjπ` (Kerodon, Thm 3.1.3.5, tag 014E: the
same map is a trivial Kan fibration when `i` is anodyne) and `SSet.rlp_monomorphisms_pre_app` (Kerodon,
Cor. 3.1.3.6, tag 00UT). The relative function complexes of Kerodon, Constr. 3.1.3.7, tag 01AB are Tau Ceti's:
Fun_{/S}(B, X) is `SSet.ihomOver q g` for `q : X ⟶ S` and `g : B ⟶ S`, with vertices the maps over `S`
(`ihomOver.obj₀Equiv`; Kerodon, Rem. 3.1.3.8, tag 01GF) and `ihomOver.kanComplex` (Kerodon, Cor. 3.1.3.15,
tag 01GM); Fun_{A/ /S}(B, X) is `SSet.ihomOver.fixedRestriction i a`, the fiber of the restriction map
`ihomOver.pre i` over the vertex of a map `a : A ⟶ X` over `S` (`fixedRestriction_eq_fiber`; Kerodon,
Rem. 3.1.3.11, tag 01GJ), with vertices the solutions of the lifting problem (`fixedRestriction.obj₀Equiv`).
The homotopy extension lifting property (Kerodon, Rem. 3.1.5.3, tag 014F) is Tau Ceti's
`SSet.exists_lift_cylinder_ι₀_of_mono` and `SSet.exists_lift_cylinder_ι₁_of_mono`.

**1.1.5.** Prove that the simplicial set of solutions of a lifting problem against a Kan fibration is a Kan
complex, contractible when the left map is anodyne (Kerodon, Prop. 3.1.3.13, tag 01GK; Cor. 3.1.3.14,
tag 01GL). Let `i : A ⟶ B` be a monomorphism, `q : X ⟶ S` a Kan fibration, `g : B ⟶ S` a map and `a : A ⟶ X` a
map with `a ≫ q = i ≫ g`. Then `ihomOver.fixedRestriction i a`, as a subcomplex of `ihomOver q g`, is a Kan
complex. If `i` is anodyne, its map to Δ[0] is a trivial Kan fibration; in particular it is nonempty and
weakly contractible (`SSet.IsWeaklyContractible`). API: for `S = Δ[0]` the complex is Kerodon's Fun_{A/}(B, X),
the fiber of Fun(B, X) ⟶ Fun(A, X) over `a`, and `ihomOver.fstIso` identifies Fun_{/Δ[0]}(B, X) with Fun(B, X)
(Kerodon, Rem. 3.1.3.10, tag 01GH); for `B = Δ[0]` mapping to a vertex `s`, Fun_{/S}(Δ[0], X) is isomorphic to
the fiber `SSet.fiber q s` (Kerodon, Ex. 3.1.3.12, tag 01AC); functoriality of `fixedRestriction` under
postcomposition with a map `X ⟶ X'` over `S` and under base change of `q`. The route: the complex is a fiber of
the map Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X), which is a Kan fibration by
`fibration_pullbackObjObjπ` and a trivial Kan fibration for anodyne `i` by
`SSet.rlp_monomorphisms_pullbackObjObjπ`; fibers inherit both properties, and
`SSet.rlp_monomorphisms_iff_kanComplex_and_isWeaklyContractible_of_isTerminal` converts the second.

*Needs:* `SSet.ihomOver`, `SSet.ihomOver.fixedRestriction`, `fibration_pullbackObjObjπ`,
`SSet.rlp_monomorphisms_pullbackObjObjπ`, `SSet.fiber.kanComplex`,
`SSet.rlp_monomorphisms_iff_kanComplex_and_isWeaklyContractible_of_isTerminal`.

Kerodon §3.1.4 (covering maps).

**1.1.6.** Define covering maps of simplicial sets (Kerodon, Def. 3.1.4.1, tag 021A). A morphism `f : X ⟶ S`
is a covering map if for every `n > 0`, every `0 ≤ i ≤ n` and every commutative square from the horn inclusion
Λ[n, i] ⊆ Δ[n] to `f` there is exactly one diagonal filler. The definition is a `MorphismProperty SSet.{u}`.
API: `f` is a covering map if and only if `fᵒᵖ` is (Kerodon, Rem. 3.1.4.2, tag 021B); `f` is a covering map if
and only if both `f` and its relative diagonal `X ⟶ X ×_S X` are Kan fibrations, so covering maps are Kan
fibrations (Kerodon, Rem. 3.1.4.3, tag 021C); covering maps are stable under base change (Kerodon,
Rem. 3.1.4.4, tag 021D) and contain the isomorphisms; if `g` is a covering map then `f` is a covering map if
and only if `f ≫ g` is, so covering maps are closed under composition (Kerodon, Rem. 3.1.4.5, tag 021E); `f` is
a covering map if and only if every commutative square from an anodyne morphism to `f` has exactly one filler
(Kerodon, Rem. 3.1.4.6, tag 021F); the fibers of a covering map are discrete; covering maps are local on the
base in the sense of §1.1.1 (a map is a covering map as soon as its base change to every simplex is).

*Needs:* `HomotopicalAlgebra.Fibration`, `SSet.anodyneExtensions`, `anodyneExtensions_eq_llp_rlp`, `SSet.opFunctor`.

**1.1.7.** Prove exponentiation for covering maps (Kerodon, Prop. 3.1.4.7, tag 021G; Cor. 3.1.4.8, tag 021H).
Let `f : X ⟶ S` be a covering map and `i : A ⟶ B` a monomorphism. Then the map
Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X) is a covering map; in particular Fun(B, X) ⟶ Fun(B, S) is a
covering map for every simplicial set `B`. The route: by the anodyne characterization of §1.1.6, a lifting
problem of an anodyne `i' : A' ⟶ B'` against this map is, by adjunction, a lifting problem of the
pushout-product of `i` and `i'` against `f`; the pushout-product is anodyne by
`anodyneExtensions_pushoutObjObjι`, so the solution exists and is unique.

*Needs:* §1.1.6; `anodyneExtensions_pushoutObjObjι`; the pushout-product and pullback-hom adjunction used by
`fibration_pullbackObjObjπ`.

**1.1.8.** Prove that the singular simplicial set carries covering maps to covering maps (Kerodon,
Prop. 3.1.4.9, tag 021J). Let `f : X ⟶ S` be a continuous map of topological spaces which is a covering map
(Mathlib's `IsCoveringMap`). Then `TopCat.toSSet.map f` is a covering map of simplicial sets. The route: by
the adjunction between geometric realization and `TopCat.toSSet`, a lifting problem for Λ[n, i] ⊆ Δ[n] is a
lifting problem of topological spaces for the inclusion |Λ[n, i]| ⊆ |Δ[n]|; the space |Δ[n]| is contractible,
hence simply connected, and locally path connected and |Λ[n, i]| is nonempty and path connected, so
`IsCoveringMap.existsUnique_continuousMap_lifts` gives a unique lift of the map |Δ[n]| ⟶ S with prescribed
value at one point of the horn, and its restriction to the horn is the given map by uniqueness of lifts on a
connected space.

*Needs:* §1.1.6; `IsCoveringMap`, `IsCoveringMap.existsUnique_continuousMap_lifts`
(`Mathlib/Topology/Homotopy/Lifting.lean`), `SSet.toTop`, `TopCat.toSSet`, `sSetTopAdj`, Tau Ceti's
`SimplexCategory.contractibleSpace` (`TopologicalSimplex.lean`).

**1.1.9.** Prove the local structure of covering maps (Kerodon, Prop. 3.1.4.12, tag 021M; Ex. 3.1.4.13,
tag 021N; Cor. 3.1.4.14, tag 021P; Ex. 3.1.1.4, tag 01GE). For a morphism `f : X ⟶ S` the following are
equivalent: (1) `f` is a covering map; (2) for every morphism `u : ⦋m⦌ ⟶ ⦋n⦌` of the simplex category the square
formed by `X.map u.op`, `S.map u.op` and the components of `f` is a pullback square of sets, that is
`X _⦋n⦌ ⟶ X _⦋m⦌ ×_{S _⦋m⦌} S _⦋n⦌` is bijective; (3) for every simplex `σ : Δ[n] ⟶ S`, the projection
`Δ[n] ×_S X ⟶ Δ[n]` restricts to an isomorphism on every connected component of `Δ[n] ×_S X`, so that
`Δ[n] ×_S X` is isomorphic over Δ[n] to a coproduct of copies of Δ[n] indexed by the fiber of `f` over any
vertex of `σ`. Consequences, each a clause: the map `X ⟶ Δ[0]` is a covering map if and only if `X` is discrete
(isomorphic to a constant simplicial set, equivalently every simplex of positive dimension is degenerate); for
a monomorphism `f : X ⟶ S` the conditions "the image of `f` is a summand of `S`", "`f` is a covering map" and
"`f` is a Kan fibration" are equivalent, where a subcomplex `A` of `S` is a summand if `S` is the coproduct of
`A` and a second subcomplex, equivalently if every simplex of `S` with a vertex in `A` belongs to `A`
(Kerodon, Def. 1.2.1.1, tag 00G6). The route: (1) ⇒ (2) because the vertex inclusions of §1.1.3 are anodyne,
so both the square for a vertex `v` of Δ[m] and the square for `u ∘ v` are pullbacks; (2) ⇒ (3) by base change
to Δ[n], where (2) identifies each simplex of the total space with its first vertex and its image; (3) ⇒ (1)
by locality on the base (§1.1.6) and the evident unique lifting for a coproduct of copies of the identity. For
a monomorphism which is a Kan fibration, lifting edges in both directions shows that the image is closed under
passing to simplices sharing a vertex.

*Needs:* §1.1.3, §1.1.6; `SSet.Subcomplex`; Tau Ceti's `SimplicialSet/Discrete.lean` (constant simplicial sets,
`SSet.isIso_of_bijective_app_zero`); `SSet.π₀`.

Kerodon §3.1.5 (the homotopy category of Kan complexes).

**1.1.10.** Define the homotopy class of a morphism and the relation of being homotopic (Kerodon, Def. 3.1.5.1,
tag 00TS; Def. 3.1.5.2, tag 00TT; Notation 3.1.5.9, tag 00TX). For simplicial sets `X` and `Y` and
`f : X ⟶ Y`, the homotopy class `[f]` is the element `π₀.mk ((ihomObj₀Equiv X Y).symm f)` of
`SSet.π₀ ((ihom X).obj Y)`, and `f`, `g` are homotopic when `[f] = [g]`. API: a homotopy `SSet.Homotopy f g`
gives `[f] = [g]` (`SSet.Homotopy.π₀_mk_ihomObj₀Equiv_symm_eq`), homotopies being the edges of Fun(X, Y)
(`SSet.Homotopy.ihomEdgeEquiv`); `f` and `g` are homotopic if and only if they are joined by a finite zigzag
of homotopies, and if `Y` is a Kan complex if and only if there is a homotopy from `f` to `g` (Kerodon,
Prop. 3.1.5.4, tag 00TU; the second clause is Tau Ceti's `SSet.π₀_mk_ihomObj₀Equiv_symm_eq_iff`, with
`SSet.Homotopy.nonempty_symm` and `SSet.Homotopy.nonempty_trans`); homotopy classes compose,
`[f] = [f']` and `[g] = [g']` imply `[f ≫ g] = [f' ≫ g']`, and are compatible with products, with `opFunctor`
and with the exponential adjunction (`SSet.Homotopy.curry`, `SSet.Homotopy.uncurry`); for functors
`F, G : C ⥤ D`, homotopies from `nerveMap F` to `nerveMap G` correspond bijectively to natural transformations
`F ⟶ G`, extending Tau Ceti's `CategoryTheory.NatTrans.nerveHomotopy` (Kerodon, Ex. 3.1.5.7, tag 00ZX).

*Needs:* `SSet.π₀`, `SSet.Homotopy`, `SSet.ihomObj₀Equiv`, `SSet.Homotopy.ihomEdgeEquiv`,
`SSet.π₀_mk_ihomObj₀Equiv_symm_eq_iff`, `CategoryTheory.NatTrans.nerveHomotopy`.

**1.1.11.** Construct the homotopy category hKan of Kan complexes (Kerodon, Constr. 3.1.5.10, tag 00TY). Its
objects are the Kan complexes in `SSet.{u}`, its morphisms from `X` to `Y` are the homotopy classes `π₀ Fun(X, Y)`,
and composition is `[f] ≫ [g] = [f ≫ g]`. It is realized as `TauCeti.SimplicialHomotopyCategory SSet.SpacesΔ`,
where `SSet.SpacesΔ` is Tau Ceti's simplicial category of Kan complexes (the full simplicial subcategory of `SSet`
on `SSet.KanComplex`, with mapping simplicial sets Fun(A, B)). API: the quotient functor Kan ⥤ hKan from the
ordinary category of Kan complexes, bijective on objects and full, with `[f] = [g]` in hKan if and only if there is
a homotopy from `f` to `g`; hKan has finite products, computed by products of Kan complexes, and is given the
cartesian monoidal structure they define (a term, `CartesianMonoidalCategory` on hKan, with the quotient functor
monoidal), and small products and coproducts, computed in `SSet` (`SSet.π₀ProdEquiv` and its analogue for arbitrary
products of Kan complexes; Kerodon, Cor. 1.2.5.11, tag 00HD); the functors `SSet.π₀Functor` and
`SSet.mapFundamentalGroupoid` factor through hKan (`SSet.Homotopy.mapπ₀_eq`, `SSet.congrMapFundamentalGroupoid`);
the involution `X ↦ Xᵒᵖ` of hKan.

*Needs:* `TauCeti.SimplicialHomotopyCategory`, `SSet.SpacesΔ`, `SSet.SpacesΔ.kanComplex_sHom`, §1.1.10.

**1.1.12.** Prove the universal property of hKan among functors that identify homotopic morphisms (Kerodon,
Rem. 3.1.5.11, tag 012T). For every category `C`, precomposition with the quotient functor Kan ⥤ hKan is an
isomorphism of categories from `hKan ⥤ C` onto the full subcategory of `Kan ⥤ C` spanned by the functors `F`
such that `F.map u₀ = F.map u₁` whenever there is a homotopy from `u₀` to `u₁`. The route: hKan is the quotient
of Kan by the congruence "homotopic" (§1.1.10 and §1.1.11), and Mathlib's `CategoryTheory.Quotient.lift` with its
uniqueness gives the isomorphism.

*Needs:* §1.1.11; `CategoryTheory.Quotient`.

**1.1.13.** Construct the hKan-enrichment of the homotopy category of a locally Kan simplicial category
(Kerodon, Rem. 3.1.5.12, tag 02L1). Let `C` be a simplicial category whose mapping simplicial sets `sHom x y`
are Kan complexes. With hKan cartesian monoidal (§1.1.11), `C` acquires the structure of a category enriched in
hKan: the mapping object from `x` to `y` is the Kan complex `sHom x y`, the composition is the homotopy class of
the composition map `sHom x y ⊗ sHom y z ⟶ sHom x z` and the unit is the class of the identity vertex. API: the
underlying ordinary category of this enriched category, with morphisms hKan(Δ[0], `sHom x y`) = `π₀ (sHom x y)`,
is `TauCeti.SimplicialHomotopyCategory C`; a simplicial functor induces an hKan-enriched functor; for
`C = SSet.SpacesΔ` this is the self-enrichment of hKan given by its cartesian closed structure, with internal
hom Fun(X, Y).

*Needs:* §1.1.11; `CategoryTheory.EnrichedCategory`, `CategoryTheory.EnrichedFunctor`,
`TauCeti.SimplicialHomotopyCategory`.

Kerodon §3.1.6 (the ∞-category of spaces). The comparison of 𝒮 with the homotopy coherent nerve of topological
spaces (Kerodon, Rem. 3.1.6.8, tag 01Z4) is Part InfinityCategoryFoundations §4.5 (tag 0149).

**1.1.14.** Define the ∞-category of spaces 𝒮 (Kerodon, Constr. 3.1.6.1, tag 00TZ; Prop. 3.1.6.2, tag 01YY;
HTT, Def. 1.2.16.1, p. 51). 𝒮 is the homotopy coherent nerve `N^hc(SSet.SpacesΔ.{u})` of §1.0.3 of the
simplicial category of Kan complexes in `SSet.{u}`; it is a simplicial set in `SSet.{u + 1}` and an ∞-category
by §1.0.3, because `SSet.SpacesΔ` is locally Kan (`SSet.SpacesΔ.kanComplex_sHom`). API: the vertices of 𝒮 are
the Kan complexes and the edges from `X` to `Y` are the morphisms `X ⟶ Y`, the map `nerve Kan ⟶ 𝒮` from the
nerve of the ordinary category of Kan complexes being a monomorphism bijective in dimensions `≤ 1`; the
2-simplices of 𝒮 with edges `f : X ⟶ Y` (face 2), `g : Y ⟶ Z` (face 0) and `h : X ⟶ Z` (face 1) correspond
bijectively to the homotopies from `f ≫ g` to `h`, that is to the edges of Fun(X, Z) from the vertex of `f ≫ g`
to the vertex of `h` (Kerodon, Rem. 3.1.6.3, tag 01YZ); comparison with the library: Tau Ceti's
`SSet.spaces = SimplicialNerve SSet.SpacesΔ` is `N^hc` of the conjugate of `SSet.SpacesΔ`, and the isomorphism
of simplicial categories `X ↦ Xᵒᵖ` of §1.0.1 induces an isomorphism of simplicial sets `𝒮 ≅ SSet.spaces` which
sends a Kan complex `X` to `Xᵒᵖ` and a morphism `f` to `fᵒᵖ` (the analogous comparison `QC ≅ SSet.catInfty` is
Part Straightening §2.0.1); 𝒮 does not depend on the choice between the two
up to this isomorphism, and every statement about 𝒮 in this family is made for `N^hc(SSet.SpacesΔ)`. Witness of
the orientation: in 𝒮 the 2-simplex attached to a homotopy `H : X ⊗ Δ[1] ⟶ Z` from `u` to `v` and the edges
`f = 𝟙 X`, `g = u`, `h = v` exists, and the one with `g = v`, `h = u` exists only if there is also a homotopy
from `v` to `u` (always, since Fun(X, Z) is a Kan complex, but it is a different simplex).

*Needs:* §1.0.1, §1.0.3; `SSet.SpacesΔ`, `SSet.SpacesΔ.kanComplex_sHom`, `SSet.spaces`,
`SSet.spaces.quasicategory`, `SSet.Edge`.

**1.1.15.** Prove that the homotopy category of 𝒮 is hKan (Kerodon, Rem. 3.1.6.4, tag 00U0). There is an
isomorphism of categories between the homotopy category of the ∞-category 𝒮 and hKan which is the identity on
objects and sends the class of the edge of a morphism `f` of Kan complexes to `[f]`. In particular two
morphisms `f, g : X ⟶ Y` of Kan complexes are homotopic as edges of the ∞-category 𝒮 if and only if there is a
homotopy from `f` to `g`. The route: §1.0.9 for `C = SSet.SpacesΔ`, which is locally Kan by
`SSet.SpacesΔ.kanComplex_sHom`.

*Needs:* §1.0.9, §1.1.11, §1.1.14.

**1.1.16.** Prove that the isomorphisms of 𝒮 are the homotopy equivalences (Kerodon, Rem. 3.1.6.5, tag 01Z0).
Let `f : X ⟶ Y` be a morphism of Kan complexes. The corresponding edge of 𝒮 is an isomorphism of the ∞-category
𝒮 (Tau Ceti's `SSet.Edge.IsEquivalence`) if and only if `f` is a homotopy equivalence (§1.1.20), if and only if
`f` is a weak homotopy equivalence. The route: an edge of an ∞-category is an isomorphism exactly when its class
in the homotopy category is (`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`), then §1.1.15 and
`SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`.

*Needs:* §1.1.15; `SSet.Edge.IsEquivalence`; `SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`.

**1.1.17.** Construct the embedding of sets into 𝒮 (Kerodon, Rem. 3.1.6.6, tag 01Z2). The functor sending a set
`T` in `Type u` to the constant simplicial set on `T`, a Kan complex by Tau Ceti's `SSet.kanComplex_const`,
is a fully faithful simplicial functor from sets (with discrete mapping simplicial sets) to `SSet.SpacesΔ`,
because Fun(T, T') is the constant simplicial set on `T → T'`. The induced map `nerve (Type u) ⟶ 𝒮` is a
monomorphism and an isomorphism onto the full simplicial subset of 𝒮 spanned by the constant simplicial sets;
the full subcategory of 𝒮 spanned by the discrete Kan complexes is equivalent to it. API: for a Kan complex `X`
and a set `T`, maps `X ⟶ T` in hKan are the functions `π₀ X → T` (`SSet.homConstEquiv`), so `π₀` is left
adjoint to the embedding on homotopy categories.

*Needs:* `SSet.kanComplex_const`, `SSet.constHomEquiv`, `SSet.homConstEquiv`; §1.0.3, §1.1.14.

**1.1.18.** Construct the embedding of groupoids into 𝒮 (Kerodon, Rem. 3.1.6.7, tag 01Z3). Let Gpd_• be the
simplicial category whose objects are the groupoids in `Type u` with morphisms in `Type u` and whose mapping
simplicial set from `C` to `D` is the nerve of the functor category `C ⥤ D` (the case of the strict bicategory of
groupoids of Kerodon, Ex. 2.4.2.8, tag 00KA, whose general form is Part Straightening §1.0.5).
The nerve is a fully faithful simplicial functor Gpd_• ⥤ `SSet.SpacesΔ`: the nerve of a groupoid is a Kan
complex (`CategoryTheory.Nerve.kanComplex` of Tau Ceti's `Nerve/Groupoid.lean`) and
`nerve (C ⥤ D)` is isomorphic to Fun(`nerve C`, `nerve D`) compatibly with composition (Kerodon,
Prop. 1.5.3.3, tag 0062; Tau Ceti's `Nerve/FunctorCategory.lean`). The induced map
`N^hc(Gpd_•) ⟶ 𝒮` is an isomorphism onto the full simplicial subset of 𝒮 spanned by the nerves of
groupoids.

*Needs:* `CategoryTheory.nerve`, Tau Ceti's `Nerve/Groupoid.lean` and `Nerve/FunctorCategory.lean`; §1.0.3,
§1.1.14.

**1.1.19.** Construct the homotopy 2-category h₂Kan of Kan complexes (Kerodon, Variant 3.1.6.9, tag 02BQ;
Rem. 3.1.6.10, tag 02BR; Rem. 3.1.6.11, tag 02BS). It is the strict bicategory (Mathlib's
`Bicategory.Strict`) whose objects are the Kan complexes, whose category of morphisms from `X` to `Y` is the
fundamental groupoid `SSet.FundamentalGroupoid (Fun(X, Y))`, and whose composition functors are induced by the
composition maps Fun(X, Y) ⊗ Fun(Y, Z) ⟶ Fun(X, Z) through the product-preservation of the fundamental
groupoid. API: its 1-morphisms are the morphisms of Kan complexes and its 2-morphisms from `f₀` to `f₁` are the
homotopies from `f₀` to `f₁` up to homotopy relative to `X ⊗ ∂Δ[1]` (§1.2.1); every 2-morphism is invertible;
the category obtained by identifying isomorphic 1-morphisms is hKan; h₂Kan is the case `C = SSet.SpacesΔ` of
the homotopy bicategory of a locally Kan simplicial category (Kerodon, Constr. 2.4.6.16, tag 02BJ), whose
general construction is Part Straightening §1.0.7.

*Needs:* `SSet.FundamentalGroupoid`, `SSet.mapFundamentalGroupoid`, `CategoryTheory.Bicategory.Strict`, §1.1.11.

Kerodon §3.1.7 (homotopy equivalences and weak homotopy equivalences). Weak homotopy equivalences (Kerodon,
Def. 3.1.7.12, tag 00UA) are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`, whose definition is Kerodon's:
precomposition induces a bijection `π₀ Fun(Y, Z) → π₀ Fun(X, Z)` for every Kan complex `Z`. Tau Ceti supplies
two out of three and two out of six (`IsWeakHomotopyEquivalence.comp`, `.of_precomp`, `.of_postcomp`,
`.of_comp_of_comp`; Kerodon, Rem. 3.1.7.16, tag 00UD), the comparison with homotopy inverses
(`IsWeakHomotopyEquivalence.of_homotopy` and `SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`;
Kerodon, Prop. 3.1.7.13, tag 00UB), `SSet.anodyneExtensions.isWeakHomotopyEquivalence` (Kerodon,
Prop. 3.1.7.14, tag 00UP), and `SSet.exists_homotopy_inverse_of_rlp_monomorphisms` together with
`SSet.isWeakHomotopyEquivalence_of_rlp_monomorphisms` (Kerodon, Prop. 3.1.7.10, tag 00U9: a trivial Kan
fibration has a section which is a homotopy inverse). The stability of weak homotopy equivalences under finite
products (Kerodon, Prop. 3.1.7.23, tag 02L2) is ModelCategoryTheory, Part KanQuillen §1.3.1.

**1.1.20.** Define simplicial homotopy inverses and homotopy equivalences (Kerodon, Def. 3.1.7.1, tag 00U2).
For `f : X ⟶ Y`, a morphism `g : Y ⟶ X` is a simplicial homotopy inverse of `f` if `[f ≫ g] = [𝟙 X]` and
`[g ≫ f] = [𝟙 Y]` in the sense of §1.1.10; `f` is a homotopy equivalence if it has a simplicial homotopy
inverse. API: for Kan complexes `X` and `Y` this is the condition
`∃ g, Nonempty (Homotopy (f ≫ g) (𝟙 X)) ∧ Nonempty (Homotopy (g ≫ f) (𝟙 Y))` used by Tau Ceti, and it holds if
and only if `[f]` is an isomorphism of hKan; the property depends only on `[f]`, and a simplicial homotopy
inverse is unique up to homotopy (Kerodon, Rem. 3.1.7.4, tag 00U4); `f` is a homotopy equivalence if and only
if `π₀ Fun(Y, Z) → π₀ Fun(X, Z)` is bijective for every simplicial set `Z`, if and only if
`π₀ Fun(W, X) → π₀ Fun(W, Y)` is bijective for every simplicial set `W`; in particular `mapπ₀ f` is bijective
(Kerodon, Rem. 3.1.7.6, tag 00U5); two out of three (Kerodon, Rem. 3.1.7.7, tag 00U7); a homotopy equivalence
is a weak homotopy equivalence, and conversely between Kan complexes (`SSet.IsWeakHomotopyEquivalence.of_homotopy`
extended to zigzags; Kerodon, Prop. 3.1.7.13, tag 00UB); a homotopy equivalence of Kan complexes induces an
equivalence of fundamental groupoids (Kerodon, Rem. 3.1.7.5, tag 00V1; `SSet.congrMapFundamentalGroupoid`); a
finite product of homotopy equivalences is a homotopy equivalence, and so is an arbitrary product of homotopy
equivalences between Kan complexes (Kerodon, Rem. 3.1.7.8, tag 0193); `f` is a homotopy equivalence if and only
if `fᵒᵖ` is; trivial Kan fibrations are homotopy equivalences
(`SSet.exists_homotopy_inverse_of_rlp_monomorphisms`).

*Needs:* §1.1.10, §1.1.11; `SSet.Homotopy`, `SSet.π₀ProdEquiv`, `SSet.congrMapFundamentalGroupoid`.

**1.1.21.** Prove that a functor with an adjoint induces a homotopy equivalence of nerves (Kerodon,
Prop. 3.1.7.9, tag 00U8). Let `F : C ⥤ D` be a functor which has a left adjoint or a right adjoint `G`. Then
`nerveMap F` is a homotopy equivalence with simplicial homotopy inverse `nerveMap G`; in particular it is a
weak homotopy equivalence. More generally, if `F : C ⥤ D` and `G : D ⥤ C` are functors with natural
transformations between `F ⋙ G` and `𝟭 C` and between `G ⋙ F` and `𝟭 D`, in either direction, then `nerveMap F`
is a homotopy equivalence. The route: the unit and the counit give homotopies by
`CategoryTheory.NatTrans.nerveHomotopy`, and the direction of a homotopy is irrelevant for the relation of
§1.1.10.

*Needs:* §1.1.20; `CategoryTheory.NatTrans.nerveHomotopy`, `CategoryTheory.nerveMap`.

**1.1.22.** Prove that weak homotopy equivalences induce homotopy equivalences of function complexes into Kan
complexes (Kerodon, Prop. 3.1.7.17, tag 03PJ). Let `f : X ⟶ Y` be a morphism of simplicial sets. Then `f` is a
weak homotopy equivalence if and only if for every Kan complex `Z` the map Fun(Y, Z) ⟶ Fun(X, Z) of
precomposition with `f` is a homotopy equivalence of Kan complexes. The route: by the criterion of §1.1.20 it
suffices that `π₀ Fun(A, Fun(Y, Z)) → π₀ Fun(A, Fun(X, Z))` is bijective for every `A`; by the exponential
adjunction this is the map `π₀ Fun(Y, Fun(A, Z)) → π₀ Fun(X, Fun(A, Z))`, and Fun(A, Z) is a Kan complex. The
converse is the case of `π₀`.

*Needs:* §1.1.20; `SSet.IsWeakHomotopyEquivalence`, `SSet.mapπ₀_pre_app_comp`, the Kan complex instance on
`(ihom A).obj Z`.

**1.1.23.** Prove that weak homotopy equivalences induce chain homotopy equivalences of normalized chains
(Kerodon, Prop. 3.1.7.18, tag 00ZZ). Let `f : X ⟶ Y` be a weak homotopy equivalence. Then the induced map
N_*(X; ℤ) ⟶ N_*(Y; ℤ) of normalized chain complexes (the normalized Moore complex of the free simplicial
abelian group on `X`; Kerodon, Constr. 2.5.5.9, tag 00QH) is a chain homotopy equivalence, and so is the map of
alternating face map complexes `X.chainComplex ℤ ⟶ Y.chainComplex ℤ`; hence `f` induces isomorphisms on
homology and cohomology with coefficients in every abelian group. The route: factor `f` as a monomorphism `i`
followed by a trivial Kan fibration `p` (`SSet.hasFunctorialFactorization_monomorphisms`). The map `p` has a
simplicial homotopy inverse, so it induces a chain homotopy equivalence by the homotopy invariance of simplicial
chains (Tau Ceti's `SimplicialSet/Homology/HomotopyInvariance.lean`). The map `i` is a weak homotopy
equivalence by two out of three, hence anodyne (ModelCategoryTheory, Part KanQuillen §2.3.2). The monomorphisms
inducing isomorphisms on integral homology form a weakly saturated class (homology commutes with filtered
colimits; for pushouts use the isomorphism of relative chain complexes) and contain the horn inclusions, both
ends of which have the homology of a point; so `i` is a quasi-isomorphism. A quasi-isomorphism between
bounded below complexes of free abelian groups is a chain homotopy equivalence, and the normalized and
alternating complexes are chain homotopy equivalent (Mathlib's `AlgebraicTopology/DoldKan/HomotopyEquivalence.lean`).

*Needs:* ModelCategoryTheory, Part KanQuillen §2.3.2; `SSet.hasFunctorialFactorization_monomorphisms`;
`SSet.exists_homotopy_inverse_of_rlp_monomorphisms`; Tau Ceti's `SimplicialSet/Homology/` (homotopy invariance,
relative homology, excision); Mathlib's `AlgebraicTopology/DoldKan/`.

**1.1.24.** Prove that weak homotopy equivalences are closed under small coproducts (Kerodon, Rem. 3.1.7.20,
tag 00X7). Let `f i : X i ⟶ Y i` be weak homotopy equivalences indexed by a type `I` in `Type u`. Then the
induced map `∐ X ⟶ ∐ Y` is a weak homotopy equivalence. The same holds for homotopy equivalences. The route:
for a Kan complex `Z`, Fun(∐ X, Z) is the product of the Kan complexes Fun(X i, Z), and `π₀` commutes with
arbitrary products of Kan complexes (Kerodon, Cor. 1.2.5.11, tag 00HD; §1.1.11).

*Needs:* §1.1.11; `SSet.IsWeakHomotopyEquivalence`.

Kerodon §3.1.8 (fibrant replacement). The factorization of a morphism as an anodyne morphism followed by a Kan
fibration, functorially (Kerodon, Prop. 3.1.8.1, tag 00UV; Cor. 3.1.8.2, tag 00UW), is Tau Ceti's
`SSet.hasFunctorialFactorization_anodyneExtensions` with `SSet.isWeakFactorizationSystem_anodyneExtensions`,
obtained from Mathlib's small object argument for `SSet.modelCategoryQuillen.J`; the factorization as a
monomorphism followed by a trivial Kan fibration (Kerodon, Exercise 3.1.8.11, tag 00UY) is
`SSet.hasFunctorialFactorization_monomorphisms` with `SSet.isWeakFactorizationSystem_monomorphisms`. The
identification of the anodyne morphisms with the morphisms having the left lifting property against Kan
fibrations (Kerodon, Cor. 3.1.8.5, tag 00X8) is Mathlib's `anodyneExtensions_eq_llp_rlp`. A functorial fibrant
replacement preserving finite limits is Ex^∞ (§1.3; Kerodon, Rem. 3.1.8.4, tag 00UX).

**1.1.25.** Prove that the anodyne–Kan fibration factorization can be chosen compatible with filtered colimits
(Kerodon, Prop. 3.1.8.1, tag 00UV; HTT, Prop. A.1.2.5, p. 790). There is a functorial factorization
`f = f' ≫ f''` of the morphisms of `SSet.{u}`, with `f'` anodyne and `f''` a Kan fibration, whose middle-object
functor `Q : Arrow SSet ⥤ SSet` preserves filtered colimits. API: for a simplicial set `X`, an anodyne map
`X ⟶ Q` with `Q` a Kan complex is unique up to homotopy equivalence under `X`: if `X ⟶ Q'` is a weak homotopy
equivalence to a Kan complex, it factors through a homotopy equivalence `Q ⟶ Q'` (Kerodon, Warning 3.1.8.3,
tag 04GC). The route: the factorization functor of the small object argument for the set of horn inclusions and
the cardinal ℵ₀ (Mathlib's `IsCardinalForSmallObjectArgument modelCategoryQuillen.J ℵ₀`) is a sequential colimit
of iterates of a functor built from coproducts, pushouts and the sets of commutative squares from horn
inclusions; these sets commute with filtered colimits because horns and simplices are finitely presentable.

*Needs:* Mathlib's small object argument (`HasSmallObjectArgument`, `IsCardinalForSmallObjectArgument`,
`SmallObject`), `SSet.modelCategoryQuillen.J`, finite presentability of finite simplicial sets;
ModelCategoryTheory, Part WeakFactorizationSystems §2.1.4.

**1.1.26.** Prove that a functor on Kan complexes identifies homotopic morphisms if and only if it inverts
homotopy equivalences (Kerodon, Prop. 3.1.8.6, tag 012U). Let `C` be a category and `F : Kan ⥤ C` a functor
on the ordinary category of Kan complexes. Then `F.map u₀ = F.map u₁` for all homotopic `u₀, u₁ : X ⟶ Y` if and
only if `F.map u` is an isomorphism for every homotopy equivalence `u` of Kan complexes. The route: one
direction is functoriality on hKan (§1.1.12). For the other, a homotopy `h : X ⊗ Δ[1] ⟶ Y` corresponds to a map
`X ⟶ Fun(Δ[1], Y)`; the two evaluations `Fun(Δ[1], Y) ⟶ Y` are trivial Kan fibrations
(`SSet.rlp_monomorphisms_pre_app` for the anodyne maps `Δ[0] ⟶ Δ[1]`) with the common section given by constant
paths, so `F` sends both to the inverse of the image of that section, and `F.map u₀ = F.map u₁`.

*Needs:* §1.1.12, §1.1.20; `SSet.rlp_monomorphisms_pre_app`; `anodyneExtensions.horn_ι`.

**1.1.27.** Prove that hKan is the localization of Kan complexes at the homotopy equivalences (Kerodon,
Cor. 3.1.8.7, tag 012V; Rem. 3.1.8.9, tag 012X). The quotient functor Kan ⥤ hKan satisfies
`Functor.IsLocalization` for the class of homotopy equivalences of Kan complexes; more precisely, for every
category `C`, precomposition with it is an isomorphism of categories from `hKan ⥤ C` onto the full subcategory
of `Kan ⥤ C` spanned by the functors carrying homotopy equivalences to isomorphisms. The route: §1.1.12 and
§1.1.26.

*Needs:* §1.1.12, §1.1.26; `CategoryTheory.Functor.IsLocalization`.

**1.1.28.** Prove that hKan is the localization of simplicial sets at the weak homotopy equivalences (Kerodon,
Variant 3.1.8.8, tag 012W; Rem. 3.1.8.9, tag 012X). Let `R : SSet ⥤ Kan` be a functor with a natural weak
homotopy equivalence `X ⟶ R X` (the factorization of §1.1.25 applied to `X ⟶ Δ[0]`, or Ex^∞). Then the
composite `SSet ⥤ Kan ⥤ hKan` is a localization functor for `SSet.IsWeakHomotopyEquivalence`
(`Functor.IsLocalization`), and it does not depend on `R` up to unique natural isomorphism. Equivalently: every
functor `F : SSet ⥤ C` inverting weak homotopy equivalences restricts on Kan to a functor factoring uniquely
through hKan, and this restriction is an equivalence from the category of such functors to `hKan ⥤ C`. API:
the localization functor is the composite of the functor `SSet ⥤ BifibrantObject.HoCat` of the Kan–Quillen
model structure with an equivalence of that category with hKan. The route: weak homotopy equivalences between
Kan complexes are homotopy equivalences, so `R` followed by the quotient inverts weak homotopy equivalences;
restriction along the inclusion `Kan ⥤ SSet` and composition with `R` are inverse equivalences by naturality of
`X ⟶ R X`; conclude with §1.1.27. Alternatively by ModelCategoryTheory, Part KanQuillen §1.2.3.

*Needs:* §1.1.27; `SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`; §1.1.25 or ModelCategoryTheory,
Part KanQuillen §2.2.2, §2.2.3; ModelCategoryTheory, Part KanQuillen §1.2.3.

**1.1.29.** Construct the path fibration of a morphism of Kan complexes (Kerodon, Ex. 3.1.8.10, tag 0101). For
a morphism `f : X ⟶ Y` of simplicial sets with `Y` a Kan complex, let P(f) = X ×_{Fun({0}, Y)} Fun(Δ[1], Y), with
`f' : X ⟶ P(f)` given by the identity of `X` and the constant paths at `f`, and `f'' : P(f) ⟶ Y` evaluation at
the vertex 1, so that `f = f' ≫ f''`. Then the projection P(f) ⟶ X is a trivial Kan fibration with section
`f'`, so `f'` is a monomorphism and a weak homotopy equivalence, hence anodyne; and if `X` is a Kan complex,
`f''` is a Kan fibration. API: functoriality of P(f) in the arrow `f`; the fiber of `f''` over a vertex `y` is
the homotopy fiber X ×_Y Fun(Δ[1], Y) ×_Y {y}; P commutes with base change along maps into `X`. The route: the
projection is a base change of the evaluation Fun(Δ[1], Y) ⟶ Fun({0}, Y), a trivial Kan fibration by
`SSet.rlp_monomorphisms_pre_app`; `f''` is the composite of a base change of Fun(Δ[1], Y) ⟶ Fun(∂Δ[1], Y), a Kan
fibration, with the projection `X × Y ⟶ Y`; `f'` is anodyne by ModelCategoryTheory, Part KanQuillen §2.3.2.

*Needs:* `SSet.rlp_monomorphisms_pre_app`, `fibration_pullbackObjObjπ`,
`SSet.isWeakHomotopyEquivalence_section_comp_iff`; ModelCategoryTheory, Part KanQuillen §2.3.2.

**1.1.30.** Prove the factorization that attaches only cells of dimension greater than `n` (Kerodon,
Variant 3.1.8.12, tag 050L; Ex. 3.1.8.13, tag 050M). Let `f : X ⟶ Y` be a morphism of simplicial sets and `n`
a natural number. Then `f` factors as `f' ≫ f''` where `f'` is a transfinite composite of pushouts of
coproducts of horn inclusions Λ[m, i] ⊆ Δ[m] with `m > n`, hence anodyne and bijective on simplices of
dimension less than `n`, and `f''` has the right lifting property against all horn inclusions Λ[m, i] ⊆ Δ[m]
with `m > n`. If moreover `f` has the right lifting property against the horn inclusions Λ[m, i] ⊆ Δ[m] with
`0 < m ≤ n`, then `f''` is a Kan fibration. In particular a simplicial set `X` in which every horn
Λ[m, i] ⟶ X with `0 < m ≤ n` has a filler admits an anodyne map `X ⟶ Q` to a Kan complex which is bijective on
simplices of dimension less than `n`. The route: the small object argument for the set of horn inclusions of
dimension greater than `n`. A horn inclusion Λ[m, i] ⊆ Δ[m] with `m > n` is bijective on simplices of dimension
at most `m − 2`, hence of dimension less than `n`, and so is `f'`. Given a lifting problem for `f''` against
Λ[m, i] ⊆ Δ[m] with `0 < m ≤ n`, the horn has dimension `m − 1 < n`, so its map to the middle object factors
uniquely through `X`; the resulting lifting problem against `f` has a solution, whose composite with `f'` solves
the original problem.

*Needs:* `HasSmallObjectArgument`, `MorphismProperty.IsSmall`, `SSet.anodyneExtensions`,
`llp_rlp_of_hasSmallObjectArgument`; ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2.

### 1.2 Homotopy groups

The homotopy groups of a pointed Kan complex are Tau Ceti's `SSet.KanComplex.π n X x`
(`SimplicialSet/KanComplex/HomotopyGroup.lean`): the set of homotopy classes of `n`-simplices of `X` whose
boundary is constant at `x` (`SSet.PtSimplex`, `π.mk`, `π.mk_eq_mk_iff`), with `π.zeroEquiv : π 0 X x ≃ π₀ X`,
the group structure `π.group` on `π (n + 1) X x`, functoriality `π.map`, `π.mapHom`, and the connecting map with
the exactness statements of the long exact sequence (`HomotopySequence.δ`, `δHom`, `δ_mk_eq_mk_iff`,
`δ_eq_one_iff`, `map_fiber_ι_eq_one_iff`, `map_eq_one_iff` in `KanComplex/HomotopySequence.lean`).
ModelCategoryTheory, Part KanQuillen supplies the commutativity of `π n` for `n ≥ 2` (§3.1.1), the change of base
point along an edge (§3.1.2–§3.1.4), the end of the long exact sequence at `π₀` (§3.1.5), Whitehead's theorem
(§3.2.1–§3.2.3) and the stability of weak homotopy equivalences under filtered colimits (§3.3.2).

Convention for the fundamental group. In the library `π.mk p * π.mk q = π.mk r` holds exactly when there is a
2-simplex with faces `(d₀, d₁, d₂) = (q, r, p)` (`π.mul_mk_eq_iff`): the product traverses `p` first and then
`q`. Kerodon's product `[g][f]` traverses `f` first (Kerodon, Warning 3.2.2.14, tag 00VX), so the library's
`π 1 X x` is the opposite group of Kerodon's π₁(X, x); for `n ≥ 2` the two groups coincide. Every statement
below is made for the library's group. Witness: for the nerve `X` of a group `G` regarded as a category with one
object, `π 1 X x` is `G` with the product `a * b = a ≫ b` (the composite "first `a`, then `b`").

Kerodon §3.2.1 (pointed Kan complexes).

**1.2.1.** Define homotopy relative to a simplicial subset (Kerodon, Def. 3.2.1.1, tag 050N; Def. 3.2.1.3,
tag 050Q). For `K ⊆ X` a subcomplex and `f₀, f₁ : X ⟶ Y` with the same restriction `f` to `K`, the maps are
homotopic relative to `K` if they lie in the same connected component of the fiber of Fun(X, Y) ⟶ Fun(K, Y) over
`f`; a homotopy `h : X ⊗ Δ[1] ⟶ Y` is constant along `K` if its restriction to `K ⊗ Δ[1]` factors through the
projection to `K`. These are Mathlib's `SSet.RelativeMorphism` and `SSet.RelativeMorphism.Homotopy`
(`RelativeMorphism.lean`), and the definition is their `HomotopyClass`. API: for `K = ∅` this is §1.1.10
(Kerodon, Ex. 3.2.1.2, tag 050P); `f` and `g` are homotopic relative to `K` if and only if they are joined by a
finite zigzag of homotopies constant along `K`, and if `Y` is a Kan complex if and only if there is one such
homotopy from `f` to `g` (Kerodon, Prop. 3.2.1.4, tag 00V9); compatibility with composition on either side.
The route for the last equivalence: the fiber is a Kan complex because Fun(X, Y) ⟶ Fun(K, Y) is a Kan fibration
(`fibration_pullbackObjObjπ`), and its edges are the homotopies constant along `K`.

*Needs:* `SSet.RelativeMorphism`, `SSet.RelativeMorphism.Homotopy`, `fibration_pullbackObjObjπ`,
`SSet.fiber.kanComplex`, `SSet.π₀.mk_eq_mk_iff_nonempty_edge`-type lemmas of Tau Ceti's `PiZero.lean`.

**1.2.2.** Define pointed Kan complexes, pointed homotopy and the homotopy category hKan_* (Kerodon,
Def. 3.2.1.5, tag 00V5; Def. 3.2.1.7, tag 00V7; Notation 3.2.1.10, tag 00VC; Constr. 3.2.1.12, tag 00VE). A
pointed simplicial set is an object of Tau Ceti's `TauCeti.PointedSSet = Under Δ[0]`; pointed maps
`f₀, f₁ : (X, x) ⟶ (Y, y)` are pointed homotopic if they are homotopic relative to `{x}`; `[X, Y]_*` is `π₀` of
the fiber of Fun(X, Y) ⟶ Fun({x}, Y) over `y`, which is the simplicial set of morphisms of Tau Ceti's
simplicial enrichment of `PointedSSet` (`Pointed/Enrichment.lean`); hKan_* has the pointed Kan complexes as
objects and `[X, Y]_*` as morphisms, and is `TauCeti.SimplicialHomotopyCategory` of the full simplicial
subcategory of `PointedSSet` on the pointed Kan complexes. API: the forgetful functor hKan_* ⥤ hKan; `[X, Y]_*`
is functorial in both variables; for pointed topological spaces a pointed homotopy induces a pointed homotopy of
singular simplicial sets (Kerodon, Ex. 3.2.1.9, tag 00VB); the warning that `[X, Y]_*` is not a subset of
`π₀ Fun(X, Y)` (Kerodon, Warning 3.2.1.11, tag 00VD) is a Check: for `X = Δ[1]/∂Δ[1]` and `Y` the nerve of a
nonabelian group the map `[X, Y]_* → π₀ Fun(X, Y)` is the quotient by conjugation.

*Needs:* §1.2.1; `TauCeti.PointedSSet` and its enrichment; `TauCeti.SimplicialHomotopyCategory`.

**1.2.3.** Prove that the forgetful functor hKan_* ⥤ hKan is conservative (Kerodon, Prop. 3.2.1.13, tag 00WW;
Lemma 3.2.1.14, tag 04GD). For a morphism `f : (X, x) ⟶ (Y, y)` of pointed Kan complexes the following are
equivalent: `f` is a homotopy equivalence of simplicial sets; `f` is a pointed homotopy equivalence, that is
`[f]` is an isomorphism of hKan_*. The route is Kerodon's: if `[f]` has a left inverse in hKan, choose
`g : Y ⟶ X` and a homotopy `h` from `f ≫ g` to `𝟙 X`; the edge `h|_{{x} ⊗ Δ[1]}` from `g(y)` to `x` and the
homotopy extension lifting property (`SSet.exists_lift_cylinder_ι₀_of_mono` for `{y} ⊆ Y`) replace `g` by a
homotopic map `g'` with `g'(y) = x` such that `f ≫ g'` is pointed homotopic to the identity; apply this twice.

*Needs:* §1.2.2; `SSet.exists_lift_cylinder_ι₀_of_mono`, `SSet.exists_lift_cylinder_ι₁_of_mono`.

**1.2.4.** Prove that a pointed map into a Kan complex which is nullhomotopic is nullhomotopic as a pointed map
(Kerodon, Prop. 3.2.1.15, tag 02LD). Let `f : (X, x) ⟶ (Y, y)` be a morphism of pointed simplicial sets with `Y`
a Kan complex. If there are a vertex `z` of `Y` and a homotopy from `f` to the constant map at `z`, then there
is a pointed homotopy from `f` to the constant map at `y`. The route: the homotopy restricts to an edge from
`y` to `z`; extend the map `(X ⊗ Λ[2, 1]) ∪ ({x} ⊗ Δ[2]) ⟶ Y` given by the homotopy, the constant homotopy of
the reversed edge and a degenerate 2-simplex over `X ⊗ Δ[2]` (the inclusion is anodyne by
`anodyneExtensions_pushoutObjObjι`) and restrict to `X ⊗ Δ[{0, 2}]`.

*Needs:* §1.2.2; `anodyneExtensions_pushoutObjObjι`, `anodyneExtensions_eq_llp_rlp`.

Kerodon §3.2.2 and §3.2.3 (the homotopy groups and their group structure).

**1.2.5.** Prove that the homotopy groups are pointed homotopy classes of maps from spheres (Kerodon, Notation
3.2.2.1, tag 00VK; Constr. 3.2.2.4, tag 00VN; Notation 3.2.2.5, tag 00VP). For a subcomplex `A ⊆ B` let `B/A`
be the pushout of `B` and Δ[0] along `A`, pointed by the image of Δ[0]. For a pointed Kan complex `(X, x)` and
`n ≥ 0` the map `π.mk` induces a bijection `SSet.KanComplex.π n X x ≃ [Δ[n]/∂Δ[n], X]_*`, natural in `(X, x)`.
API: `B/A` is functorial in pairs and `|B/A|` is the quotient space `|B|/|A|` (Kerodon, Rem. 3.2.2.2, tag 00VL;
Ex. 3.2.2.3, tag 00VM); `π 0 X x ≃ π₀ X` (`π.zeroEquiv`; Kerodon, Ex. 3.2.2.6, tag 00VQ); `π n` is
corepresented on hKan_* by any pointed Kan complex receiving an anodyne map from `Δ[n]/∂Δ[n]` (Kerodon,
Rem. 3.2.2.9, tag 00VT); for a pointed topological space `(T, t)`, `π n (Sing T) t` is the `n`-th homotopy group
of `T` (Kerodon, Ex. 3.2.2.7, tag 00VR; Tau Ceti's `TopCat.toSSetPiEquivHomotopyGroup`, with
`TopCat.toSSetPiMulEquivHomotopyGroupMulOpposite` for the products). The route: pointed maps `Δ[n]/∂Δ[n] ⟶ X`
are the simplices with constant boundary, and both sides are their quotient by homotopies constant along the
boundary (§1.2.1 with `Y = X` a Kan complex, against `PtSimplex.RelStruct₀`).

*Needs:* §1.2.1, §1.2.2; `SSet.KanComplex.π`, `π.mk_eq_mk_iff`, `SSet.PtSimplex`.

**1.2.6.** Prove the characterization of the group structure on the homotopy groups (Kerodon, Thm 3.2.2.10,
tag 00VU). Let `(X, x)` be a pointed Kan complex and `n ≥ 1`. The group structure `π.group` on `π n X x` is
the unique one such that (a) the class of the constant simplex is the unit, and (b) for a tuple
`(σ₀, …, σ_{n+1})` of `n`-simplices with boundary constant at `x`, the map `∂Δ[n+1] ⟶ X` with faces `σ_i`
extends to Δ[n+1] if and only if the product `[σ_{n+1}]^{ε_{n+1}} ⋯ [σ₂]⁻¹ [σ₁] [σ₀]⁻¹`, with exponent
`ε_i = (−1)^{i+1}` on `[σ_i]`, is the unit; for `n ≥ 2` the group is abelian and the order of the factors is
immaterial (ModelCategoryTheory, Part KanQuillen §3.1.1). API: for `n = 1`, `[f] * [g] = [h]` if and only if
there is a 2-simplex with `d₂ = f`, `d₀ = g`, `d₁ = h`, so that `π 1 X x` is the automorphism group of `x` in
`SSet.FundamentalGroupoid X` with the product "first `f`, then `g`" (Kerodon, Ex. 3.2.2.12, tag 00VW);
`[σ] = [σ']` if and only if there is an `(n+1)`-simplex with `d_n = σ`, `d_{n+1} = σ'` and all other faces
constant (Kerodon, Rem. 3.2.2.21, tag 00W1); for a groupoid `G`, `π₀ (nerve G)` is the set of isomorphism classes,
`π 1` is `Aut_G(x)` and `π n` is trivial for `n ≥ 2` (Kerodon, Ex. 3.2.2.13, tag 050R); `π n` is a functor from
pointed Kan complexes to groups which preserves filtered colimits (Kerodon, Rem. 3.2.2.16, tag 00VZ) and is
invariant under homotopy equivalence (Kerodon, Rem. 3.2.2.17, tag 04GE; §1.2.3); an edge `e : x → y` induces
isomorphisms `π n X x ≅ π n X y` through the trivial Kan fibrations `ev₀, ev₁ : Fun(Δ[1], X) ⟶ X`, depending
only on the homotopy class of `e` (Kerodon, Ex. 3.2.2.18, tag 04GF; Warning 3.2.2.19, tag 04GG;
ModelCategoryTheory, Part KanQuillen §3.1.2); the bijection `π n X x ≃ π n Xᵒᵖ x` is an isomorphism for
`n ≥ 2` and an anti-isomorphism for `n = 1` (Kerodon, Rem. 3.2.2.20, tag 00W0); for a chain complex `M` of
abelian groups, `π n` of the Eilenberg–MacLane space `K(M)` at the zero vertex is `H_n(M)` (Kerodon,
Exercise 3.2.2.22, tag 00W2; Tau Ceti's `ChainComplex.doldKanPiAddEquivHomology`). The route: existence is
`π.group`; clause (b) for tuples with three nonconstant faces in positions `n − 1`, `n`, `n + 1` is
`π.mul_mk_eq_iff`, and the general case and uniqueness follow Kerodon's lemmas on the operations `m_i`
(Kerodon, Notation 3.2.3.1, tag 00W4; Lemma 3.2.3.2, tag 00W5; Lemma 3.2.3.4, tag 00W7; Lemma 3.2.3.5,
tag 00W8; Lemma 3.2.3.7, tag 00WA; Lemma 3.2.3.8, tag 00WB; Lemma 3.2.3.9, tag 00WC), which use only horn
filling in `X`.

*Needs:* §1.2.5; `SSet.KanComplex.π.group`, `π.mul_mk_eq_iff`, `π.inv_mk_eq_iff`, `π.mapHom`,
`SSet.PtSimplex.MulStruct`; ModelCategoryTheory, Part KanQuillen §3.1.1, §3.1.2 (commutativity, change of base point).

Kerodon §3.2.4 (contractibility). Weakly contractible simplicial sets (Kerodon, Def. 3.2.4.16, tag 04GW) are
Tau Ceti's `SSet.IsWeaklyContractible`, with `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (the map
to Δ[0] is a weak homotopy equivalence) and `SSet.isWeaklyContractible_iff_of_isWeakHomotopyEquivalence`
(Kerodon, Rem. 3.2.4.18, tag 02L5).

**1.2.7.** Define contractible simplicial sets and nullhomotopic morphisms (Kerodon, Def. 3.2.4.1, tag 04GH;
Def. 3.2.4.5, tag 02L7). `X` is contractible if `X ⟶ Δ[0]` is a homotopy equivalence (§1.1.20); `f : X ⟶ Y` is
nullhomotopic if it is homotopic (§1.1.10) to a constant map at some vertex of `Y`. API: `X` is contractible if
and only if `𝟙 X` is nullhomotopic, if and only if every map out of `X` is nullhomotopic, if and only if every
map into `X` is nullhomotopic (Kerodon, Exercise 3.2.4.8, tag 050S); the nerve of a category with an initial or
a final object is contractible, in particular Δ[n] (Kerodon, Ex. 3.2.4.2, tag 00XA); `∅ ⟶ X` is nullhomotopic
if and only if `X` is nonempty, and `𝟙 ∅` is not nullhomotopic (Kerodon, Ex. 3.2.4.6, tag 02L8);
nullhomotopy depends only on the homotopy class and is stable under composition on either side (Kerodon,
Rem. 3.2.4.9, tag 050T; Rem. 3.2.4.10, tag 02L9); for a pointed Kan complex and `n > 0`, a pointed map
`Δ[n]/∂Δ[n] ⟶ X` is nullhomotopic if and only if its class in `π n X x` is the unit (Kerodon, Ex. 3.2.4.7,
tag 02LE; §1.2.4); contractible implies weakly contractible, with the converse for Kan complexes (Kerodon,
Rem. 3.2.4.17, tag 00WZ); contractibility is invariant under homotopy equivalence; `X` is weakly contractible
if and only if every map from `X` to a Kan complex is nullhomotopic (Kerodon, Rem. 3.2.4.19, tag 050U; this is
the definition of `SSet.IsWeaklyContractible`); horns Λ[n, i] with `n > 0` are weakly contractible (Kerodon,
Ex. 3.2.4.20, tag 02L6), so every map from such a horn to a Kan complex is nullhomotopic (Kerodon,
Lemma 3.2.4.11, tag 050V).

*Needs:* §1.1.10, §1.1.20, §1.2.4; `SSet.IsWeaklyContractible`, `SSet.anodyneExtensions.isWeakHomotopyEquivalence`.

**1.2.8.** Prove the extension criterion for maps from boundaries (Kerodon, Variant 3.2.4.12, tag 050W;
Lemma 3.2.4.13, tag 050X; Variant 3.2.4.14, tag 050Y). Let `X` be a Kan complex. (a) For `n ≥ 0`, a map
`∂Δ[n] ⟶ X` is nullhomotopic if and only if it extends to Δ[n]. (b) For `n ≥ 2`, every map `∂Δ[n] ⟶ X` extends
to Δ[n] if and only if `π (n − 1) X x` is trivial for every vertex `x`. (c) Every map `∂Δ[0] ⟶ X` extends if
and only if `X` is nonempty, and every map `∂Δ[1] ⟶ X` extends if and only if `π₀ X` has at most one element.
The route: (a) by Δ[n] contractible and the homotopy extension lifting property; (b) as in Kerodon: a map
from `∂Δ[n]` is homotopic to one constant on the horn Λ[n, n] (§1.2.7), which is a class in `π (n − 1)`.

*Needs:* §1.2.7; `SSet.exists_lift_cylinder_ι₀_of_mono`; `SSet.KanComplex.π`.

**1.2.9.** Prove the characterization of contractible Kan complexes (Kerodon, Thm 3.2.4.3, tag 04GJ;
Rem. 3.2.4.4, tag 04GK). For a Kan complex `X` the following are equivalent: (1) `X` is contractible; (2) `X` is
connected and `π n X x` is trivial for all `n > 0` and all `x`; (2′) the same for one vertex `x`; (3) `X ⟶ Δ[0]`
is a trivial Kan fibration. The route: (3) ⇔ extension of all maps from boundaries ⇔ (2) by §1.2.8; (1) ⇒ (2)
by homotopy invariance (§1.2.6); (3) ⇒ (1) by `SSet.exists_homotopy_inverse_of_rlp_monomorphisms`; (2′) ⇒ (2) by
change of base point. Tau Ceti's `SSet.rlp_monomorphisms_of_subsingleton_π` and
`SSet.isWeaklyContractible_of_subsingleton_π` contain (2) ⇒ (3).

*Needs:* §1.2.6, §1.2.8; `SSet.rlp_monomorphisms_of_subsingleton_π`,
`SSet.rlp_monomorphisms_iff_kanComplex_and_isWeaklyContractible_of_isTerminal`.

**1.2.10.** Prove that a sequential colimit of Kan complexes along nullhomotopic maps is contractible (Kerodon,
Cor. 3.2.4.15, tag 05NZ). Let `X(0) ⟶ X(1) ⟶ ⋯` be a sequence of Kan complexes in which every transition map is
nullhomotopic. Then the colimit `X` is a contractible Kan complex. The route: `X` is a Kan complex (§1.1.2); a
map `∂Δ[n] ⟶ X` factors through some `X(k)`, becomes nullhomotopic in `X(k + 1)` and extends there by §1.2.8;
conclude with §1.2.9.

*Needs:* §1.1.2, §1.2.8, §1.2.9.

Kerodon §3.2.5 and §3.2.6 (the connecting homomorphism and the long exact sequence). For a Kan fibration
`f : (X, x) ⟶ (S, s)` between pointed Kan complexes, incidence (Kerodon, Def. 3.2.5.1, tag 00WE), the connecting
map `∂ : π (n + 1) S s → π n X_s x` (Kerodon, Prop. 3.2.5.2, tag 00WF; Constr. 3.2.5.3, tag 00WG) and its
multiplicativity for `n ≥ 1` (Kerodon, Prop. 3.2.5.4, tag 00WH) are Tau Ceti's `HomotopySequence.δ`,
`δ_mk_eq_mk_iff` and `δHom`. The exactness of the long sequence (Kerodon, Thm 3.2.6.1, tag 00WM) at its three
kinds of terms (Kerodon, Prop. 3.2.6.2, tag 00WN; Prop. 3.2.6.4, tag 00WQ; Prop. 3.2.6.6, tag 00WS) is
`map_eq_one_iff`, `map_fiber_ι_eq_one_iff` and `δ_eq_one_iff`; the end of the sequence, the action of `π 1 S s` on
`π₀` of the fiber, is ModelCategoryTheory, Part KanQuillen §3.1.5. The connecting map does not commute with passage
to opposite simplicial sets (Kerodon, Warning 3.2.5.6, tag 00WK).

**1.2.11.** Construct the action of the fundamental group of the base on the components of the fiber (Kerodon,
Variant 3.2.5.5, tag 00WJ). Let `f : X ⟶ S` be a Kan fibration between Kan complexes and `s` a vertex of `S`.
There is a unique right action of the group `π 1 S s` (library product) on the set `π₀ X_s` such that
`[x] • η = ∂_x(η)` for every vertex `x` of `X_s` and every `η`, where `∂_x : π 1 S s → π 0 X_s x ≃ π₀ X_s` is the
connecting map based at `x`; equivalently a left action of the opposite group, which is Kerodon's π₁(S, s).
Concretely `[x] • [γ] = [x']` if and only if there is an edge of `X` from `x` to `x'` lying over the loop `γ`.
API: naturality in maps of Kan fibrations; for a covering map this is the monodromy action on the fiber.
Witness of the side: for the nerve of the functor `BG ⟵ EG` of a group acting on itself, the action of
`π 1 = G` (product "first `a`, then `b`") on the fiber `G` is right multiplication.

*Needs:* `HomotopySequence.δ`, `HomotopySequence.δ_mk_eq_mk_iff`, `SSet.KanComplex.π.group`.

**1.2.12.** Prove the low-degree exactness statements of a Kan fibration (Kerodon, Cor. 3.2.6.3, tag 00WP;
Cor. 3.2.6.5, tag 00WR; Cor. 3.2.6.7, tag 00WT). Let `f : X ⟶ S` be a Kan fibration between Kan complexes and
`s` a vertex of `S`. (a) The image of `π₀ X_s → π₀ X` is the fiber of `mapπ₀ f` over `[s]`. (b) Two elements of
`π₀ X_s` have the same image in `π₀ X` if and only if they lie in the same orbit of the action of §1.2.11, so
that the orbit set injects into `π₀ X`. (c) For a vertex `x` of `X_s`, the image of `π 1 X x → π 1 S s` is the
stabilizer of `[x]`. The route: the three exactness lemmas of Tau Ceti's `HomotopySequence.lean` in degree 0
and 1, unwound through §1.2.11.

*Needs:* §1.2.11; `HomotopySequence.map_eq_one_iff`, `map_fiber_ι_eq_one_iff`, `δ_eq_one_iff`.

**1.2.13.** Prove the criteria for the vanishing of the homotopy of a fiber (Kerodon, Cor. 3.2.6.8, tag 050Z;
Variant 3.2.6.9, tag 0510). Let `f : (X, x) ⟶ (S, s)` be a Kan fibration between pointed Kan complexes. (a) For
`n > 0`, `π n X_s x` is trivial if and only if `π n X x → π n S s` is injective and `π (n + 1) X x → π (n + 1) S s`
is surjective. (b) The fiber `X_s` is connected if and only if `[x]` is the only element of `π₀ X` over `[s]` and
`π 1 X x → π 1 S s` is surjective. The route: the long exact sequence and §1.2.12; Tau Ceti's
`SSet.isConnected_fiber_of_bijective_mapπ₀` and `SSet.subsingleton_π_fiber_of_bijective` are the forms used
there.

*Needs:* §1.2.12; ModelCategoryTheory, Part KanQuillen §3.1.5 with Tau Ceti `HomotopySequence` (Kerodon tag 00WM).

Kerodon §3.2.7 (Whitehead's theorem). Whitehead's theorem for Kan complexes (Kerodon, Thm 3.2.7.1, tag 00WV:
a map of Kan complexes is a homotopy equivalence if and only if it is bijective on `π₀` and on all `π n` at all
base points) is ModelCategoryTheory, Part KanQuillen §3.2.3; Tau Ceti has the fibration case
`SSet.rlp_monomorphisms_of_bijective_mapπ₀_of_bijective_π_map`.

**1.2.14.** Prove the characterization of trivial Kan fibrations between Kan complexes (Kerodon,
Prop. 3.2.7.2, tag 00X1). For a Kan fibration `f : X ⟶ Y` between Kan complexes the following are equivalent:
(1) `f` is a trivial Kan fibration; (2) `f` is a homotopy equivalence; (3) `mapπ₀ f` is bijective and
`π n X x → π n Y (f x)` is an isomorphism for all `x` and all `n > 0`; (4) every fiber `X_y` is a contractible
Kan complex. The route: (1) ⇔ (4) is `SSet.rlp_monomorphisms_iff_fibration_and_isWeaklyContractible_fiber` with
§1.2.9; (1) ⇒ (2) §1.1.20; (2) ⇒ (3) §1.2.6; (3) ⇒ (4) §1.2.13 and §1.2.9. The equivalence of (1), (2), (4)
without hypothesis on the base is §1.3.15 (Kerodon, Rem. 3.2.7.3, tag 00X3).

*Needs:* §1.1.20, §1.2.6, §1.2.9, §1.2.13; `SSet.rlp_monomorphisms_iff_fibration_and_isWeaklyContractible_fiber`.

**1.2.15.** Prove that a morphism of chain complexes induces a homotopy equivalence of Eilenberg–MacLane spaces
exactly when it is an isomorphism on homology in nonnegative degrees (Kerodon, Cor. 3.2.7.4, tag 03DZ). Let
`f : C ⟶ D` be a morphism of chain complexes of abelian groups and `K` the functor of Part
InfinityCategoryFoundations §3.0 (Kerodon, Constr. 2.5.6.3, tag 00QT). Then `K(f)` is a homotopy equivalence if
and only if `H_n(f)` is an isomorphism for all `n ≥ 0`. The route: `K(C)` is a simplicial abelian group, hence
a Kan complex whose homotopy groups at every base point are those at zero (translation);
`ChainComplex.doldKanPiAddEquivHomology` and `doldKanPiZeroEquivHomology` compute them; Whitehead's theorem.
The functor `K` is used here only through Mathlib's Dold–Kan functor `Γ` on the truncation `τ_{≥0} C`, so the
statement does not depend on §3.0.

*Needs:* `ChainComplex.doldKanPiAddEquivHomology`, `ChainComplex.doldKanPiZeroEquivHomology`,
`SimplicialObject.kanComplex_comp_forget_moduleCat`; ModelCategoryTheory, Part KanQuillen §3.2.3 (tag 00WV).

Kerodon §3.2.8 (closure properties of homotopy equivalences). Weak homotopy equivalences are closed under
filtered colimits in `Arrow SSet` (Kerodon, Prop. 3.2.8.3, tag 00XE): ModelCategoryTheory, Part KanQuillen §3.3.2.

**1.2.16.** Prove the fiberwise criterion for homotopy equivalences of Kan fibrations between Kan complexes
(Kerodon, Prop. 3.2.8.1, tag 00XC). Let `g : X ⟶ X'` and `h : S ⟶ S'` be morphisms of Kan complexes and
`f : X ⟶ S`, `f' : X' ⟶ S'` Kan fibrations with `g ≫ f' = f ≫ h`, and assume `h` is a homotopy equivalence.
Then `g` is a homotopy equivalence if and only if for every vertex `s` of `S` the map of fibers
`X_s ⟶ X'_{h(s)}` is a homotopy equivalence. The route: Whitehead's theorem reduces both conditions to
bijectivity on `π₀` and `π n`; the map of long exact sequences, the five lemma for the exact sequences of
groups and pointed sets with the orbit description of §1.2.12 in low degrees, and the fact that every component
of `X'` meets a fiber over the image of `h` up to change of base point (§1.2.6). The form without hypothesis on
the bases is §1.3.13 (Kerodon, Rem. 3.2.8.2, tag 00XD).

*Needs:* §1.2.6, §1.2.12; ModelCategoryTheory, Part KanQuillen §3.1.5, §3.2.3 with Tau Ceti `HomotopySequence`
(tags 00WM, 00WV).

**1.2.17.** Prove that weakly contractible simplicial sets are closed under filtered colimits and that nerves of
nonempty linearly ordered sets are weakly contractible (Kerodon, Cor. 3.2.8.4, tag 03PK; Cor. 3.2.8.5,
tag 03PL). The route: the first from ModelCategoryTheory, Part KanQuillen §3.3.2 applied to the maps to Δ[0];
the second because a nonempty linearly ordered set is the filtered union of its nonempty finite subsets, whose
nerves are simplices. More generally the nerve of a filtered category is weakly contractible, by the same
argument applied to its finite subdiagrams admitting a cocone.

*Needs:* ModelCategoryTheory, Part KanQuillen §3.3.2; `SSet.IsWeaklyContractible`, §1.2.7.

### 1.3 The Ex^∞ functor

Mathlib supplies subdivision and its right adjoint (`SSet.sd`, `SSet.ex`, `SSet.sdExAdjunction`; Kerodon,
Constr. 3.3.2.5, tag 00XN; Def. 3.3.3.1, tag 00Y6; Notation 3.3.3.2, tag 00Y7; Prop. 3.3.3.3, tag 00Y8;
Cor. 3.3.3.4, tag 00Y9), built from the nerves of the posets `Chain[n]` of nonempty subsets of `[n]` (Kerodon,
Notation 3.3.2.1, tag 00XJ), so that `Sd(Δ[n]) = N(Chain[n])` (Kerodon, Ex. 3.3.3.5, tag 00YA). Tau Ceti
supplies the last vertex map `TauCeti.SSet.lastVertex : sd ⟶ 𝟭` (Kerodon, Notation 3.3.4.1, tag 00YS;
Constr. 3.3.4.3, tag 00YU), whose mate is `ρ_X : X ⟶ Ex(X)`, the iterates `sdIter`, `SSet.finite_sd` (Kerodon,
Rem. 3.3.3.6, tag 05P0) and the homeomorphism `sdRealizationHomeomorph : |Sd Δ[n]| ≅ |Δ[n]|` (Kerodon,
Prop. 3.3.2.3, tag 00XL). ModelCategoryTheory, Part KanQuillen supplies: `λ_X : Sd(X) ⟶ X` and `ρ_X` are weak
homotopy equivalences, `Sd` preserves anodyne morphisms (through Kerodon, Lemma 3.3.5.9, tag 00Z9) and `Ex`
preserves Kan fibrations and Kan complexes (§2.1.1–§2.1.3 there; Kerodon, Prop. 3.3.4.8, tag 00YZ; Thm 3.3.5.1,
tag 00Z2; Prop. 3.3.5.3, tag 00Z3; Cor. 3.3.5.4, tag 00Z4; Cor. 3.3.5.5, tag 00Z5); the functor Ex^∞ with
`ρ^∞_X : X ⟶ Ex^∞(X)` a weak homotopy equivalence into a Kan complex, preserving Kan fibrations and finite
limits (§2.2.1–§2.2.3 there; Kerodon, Constr. 3.3.6.1, tag 00ZB; Prop. 3.3.6.6, tag 00ZG; Prop. 3.3.6.7, tag 00ZH;
Prop. 3.3.6.9, tag 00ZK); right properness (§2.3.1 there; Kerodon, Cor. 3.3.7.4, tag 0104); and the
identification of the anodyne morphisms with the monomorphisms that are weak homotopy equivalences (§2.3.2 there;
Kerodon, Cor. 3.3.7.7, tag 00ZQ).

Kerodon §3.3.1 (braced simplicial sets).

**1.3.1.** Define semisimplicial sets and braced simplicial sets (Kerodon, Def. 3.3.1.1, tag 00XU; Notation
3.3.1.4, tag 00XX). A semisimplicial set is a functor `SemiSimplexCategoryᵒᵖ ⥤ Type u`; the forgetful functor
from simplicial sets is restriction along `SemiSimplexCategory.toSimplexCategory`. A simplicial set `X` is
braced if every face of a nondegenerate simplex is nondegenerate; then the nondegenerate simplices form a
semisimplicial subset `X^nd` of the underlying semisimplicial set. API: the nerve of a category is braced if and
only if `g ∘ f = id` implies `f = g = id`, in particular nerves of partially ordered sets are braced (Kerodon,
Exercise 3.3.1.2, tag 00XV); simplicial sets of dimension `≤ 1` are braced (Kerodon, Ex. 3.3.1.3, tag 00XW);
subcomplexes, coproducts and products with a braced nerve of a poset; Δ[2] with an edge collapsed is not braced.

*Needs:* `SemiSimplexCategory`, `SemiSimplexCategory.toSimplexCategory`, `SSet.nonDegenerate`.

**1.3.2.** Construct the free simplicial set `S⁺` on a semisimplicial set and prove the adjunction (Kerodon,
Constr. 3.3.1.6, tag 00XZ; Prop. 3.3.1.7, tag 00Y0; Cor. 3.3.1.9, tag 00Y2; Cor. 3.3.1.10, tag 00Y3). For a
semisimplicial set `S`, the `n`-simplices of `S⁺` are the pairs `(α, τ)` with `α : [n] ↠ [m]` a surjection and
`τ ∈ S_m`; for `β : [n'] ⟶ [n]`, `β^*(α, τ) = (α', β'^* τ)` where `β ≫ α = α' ≫ β'` is the factorization into a
surjection followed by an injection. Then `S⁺` is a braced simplicial set, `τ ↦ (id, τ)` is a monomorphism of
semisimplicial sets `ι : S ⟶ S⁺` which is an isomorphism onto `(S⁺)^nd`, and `S ↦ S⁺` is left adjoint to the
forgetful functor with unit `ι`. API: `S ↦ S⁺` is the left Kan extension along
`SemiSimplexCategory.toSimplexCategory`; it preserves colimits and monomorphisms; for a nonunital monoid `M`,
`B(M)⁺ = B(M⁺)` (Kerodon, Ex. 3.3.1.12, tag 04HM).

*Needs:* §1.3.1; the epi–mono factorization of `SimplexCategory`.

**1.3.3.** Prove that braced simplicial sets are the free simplicial sets on semisimplicial sets (Kerodon,
Prop. 3.3.1.5, tag 00XY; Cor. 3.3.1.8, tag 00Y1; Cor. 3.3.1.11, tag 00Y4). For a braced simplicial set `X` and
any simplicial set `Y`, restriction is a bijection from maps `X ⟶ Y` to maps of semisimplicial sets `X^nd ⟶ Y`;
the inclusion `X^nd ⟶ X` extends uniquely to an isomorphism `(X^nd)⁺ ≅ X`; and `X ↦ X^nd` is an equivalence
from the category of braced simplicial sets and maps preserving nondegenerate simplices to semisimplicial sets,
with inverse `S ↦ S⁺`. The route: every simplex of `X` is uniquely a degeneracy of a nondegenerate simplex
(`SSet.exists_nonDegenerate`, `unique_nonDegenerate_*`), so the map `(X^nd)⁺ ⟶ X` is bijective; then §1.3.2.

*Needs:* §1.3.1, §1.3.2; Mathlib's `SimplicialSet/Degenerate.lean`.

Kerodon §3.3.2 and §3.3.3 (subdivision).

**1.3.4.** Prove the elementary properties of Ex (Kerodon, Rem. 3.3.2.7, tag 00XQ; Variant 3.3.2.10,
tag 0102). (a) `SSet.ex` preserves filtered colimits and all limits. (b) For a semisimplicial set `X`, define
`Ex(X)_n` as the set of maps of semisimplicial sets `N(Chain[n])^nd ⟶ X`; this is a functor on semisimplicial
sets, and for a simplicial set `Y` the underlying semisimplicial set of `Ex(Y)` is `Ex` of the underlying
semisimplicial set of `Y`. API: the simplices of `Ex(nerve C)` are the functors `Chain[n] ⥤ C` (Kerodon,
Ex. 3.3.2.8, tag 00XR); for a topological space `T`, the homeomorphisms `sdRealizationHomeomorph` induce an
isomorphism of semisimplicial sets between `Sing(T)` and `Ex(Sing(T))` under which `ρ` corresponds to
barycentric subdivision of singular simplices (Kerodon, Ex. 3.3.2.9, tag 00XS; Rem. 3.3.2.4, tag 00XM);
`Chain` is functorial in monotone maps (Kerodon, Rem. 3.3.2.2, tag 00XK) and `Ex` is the functor associated with
the cosimplicial object `[n] ↦ N(Chain[n])` (Kerodon, Rem. 3.3.2.6, tag 00XP). The route: (a) because
`N(Chain[n])` is a finite simplicial set; (b) because `N(Chain[n])` is braced (§1.3.3).

*Needs:* §1.3.3; `SSet.ex`, `SSet.Finite`, `TauCeti.SSet.stdSimplex.sdRealizationHomeomorph`.

**1.3.5.** Prove that the subdivision of a braced simplicial set has the same geometric realization (Kerodon,
Prop. 3.3.3.7, tag 00YB; Rem. 3.3.3.8, tag 00YC). For every braced simplicial set `X` there is a homeomorphism
`f_X : |Sd(X)| ≅ |X|`, equal to `sdRealizationHomeomorph` for `X = Δ[n]` and natural in maps of braced simplicial
sets that preserve nondegenerate simplices. Naturality fails for general maps (Kerodon, Warning 3.3.3.9,
tag 00YD: the collapse `Δ[1] ⟶ Δ[0]`). The route: `X ≅ (X^nd)⁺` is the colimit of its nondegenerate simplices
over injective maps (§1.3.3), `Sd` and `|−|` preserve colimits, and the homeomorphisms for simplices are natural
for injective maps (Kerodon, Rem. 3.3.2.4, tag 00XM).

*Needs:* §1.3.3; `SSet.sd`, `SSet.toTop`, `sdRealizationHomeomorph`.

**1.3.6.** Construct the comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from the nerve of the category of simplices
(Kerodon, Constr. 3.3.3.10, tag 04HN; Variant 3.3.3.20, tag 04HQ). For a simplicial set `X` let `Δ_X` be its
category of simplices (Mathlib's category of elements of `X`). The map `ψ_X` sends a chain
`Δ[k₀] ⟶ ⋯ ⟶ Δ[k_n] ⟶ X` with last simplex `τ` to the image under `Sd(τ)` of the `n`-simplex
`(S₀ ⊆ ⋯ ⊆ S_n)` of `N(Chain[k_n])`, `S_i` being the image of `[k_i]` in `[k_n]`. It is the unique natural
transformation between the colimit-preserving functors `X ↦ N(Δ_X)` and `Sd` which for `X = Δ[n]` is the nerve
of the functor `Δ_{Δ[n]} ⥤ Chain[n]` taking a map to its image (Kerodon, Ex. 3.3.3.11, tag 04HP). API: the last
vertex map composed with `ψ_X` is the map `N(Δ_X) ⟶ X` sending a chain to the simplex spanned by the last
vertices.

*Needs:* `SSet.sd`, `CategoryTheory.Functor.Elements`, `CategoryTheory.nerve`.

**1.3.7.** Prove that the subdivision of a braced simplicial set is the nerve of its category of nondegenerate
simplices (Kerodon, Prop. 3.3.3.17, tag 00YL; Lemma 3.3.3.19, tag 00YQ). Let `Δ^nd_X ⊆ Δ_X` be the full
subcategory on the nondegenerate simplices (Kerodon, Notation 3.3.3.12, tag 00YE). If `X` is braced, `ψ_X`
restricts to an isomorphism `N(Δ^nd_X) ≅ Sd(X)`. API: for `X = S⁺`, `Δ^nd_X` has objects the simplices of `S` and
morphisms the injective maps over `S` (Kerodon, Ex. 3.3.3.13, tag 00YF); for a poset `Q`,
`Δ^nd_{N(Q)} ≅ Chain[Q]` and `Sd(N(Q)) ≅ N(Chain[Q])`, the last vertex map being the nerve of `Max` (Kerodon,
Ex. 3.3.3.14, tag 00YJ; Ex. 3.3.3.18, tag 00YM; Ex. 3.3.4.5, tag 00YW; Ex. 3.3.4.7, tag 00YY); `X` is braced if
and only if `Δ^nd_X ⊆ Δ_X` has a left adjoint (Kerodon, Exercise 3.3.3.16, tag 00YH); functoriality (Kerodon,
Rem. 3.3.3.21, tag 00YN); the hypothesis cannot be dropped (Kerodon, Warning 3.3.3.22, tag 00YP; Warning
3.3.3.15, tag 00YG). The route: `S ↦ N(Δ^nd_{S⁺})` preserves colimits, so it suffices to treat simplices, where
the statement is `Sd(Δ[n]) = N(Chain[n])`.

*Needs:* §1.3.3, §1.3.6.

Kerodon §3.3.4 and §3.3.5 (the last vertex map and the comparison of `X` with `Ex(X)`). The maps `λ_X` and `ρ_X`
are natural (Kerodon, Rem. 3.3.4.4, tag 00YV; Rem. 3.3.4.2, tag 00YT) and are isomorphisms for discrete `X`
(Kerodon, Ex. 3.3.4.6, tag 00YX).

**1.3.8.** Prove that Ex preserves and detects weak homotopy equivalences (Kerodon, Cor. 3.3.5.2, tag 0103).
A morphism `f : X ⟶ Y` is a weak homotopy equivalence if and only if `Ex(f)` is, and likewise for the functor
`Ex` on semisimplicial sets of §1.3.4 with weak homotopy equivalences detected after `S ↦ S⁺`. The route:
naturality of `ρ` and two out of three, with `ρ_X` a weak homotopy equivalence (ModelCategoryTheory, Part
KanQuillen §2.1.3).

*Needs:* ModelCategoryTheory, Part KanQuillen §2.1.3; `SSet.IsWeakHomotopyEquivalence.of_precomp`, `.of_postcomp`.

**1.3.9.** Prove that the adjunction Sd ⊣ Ex respects homotopy into Kan complexes (Kerodon, Prop. 3.3.5.6,
tag 00Z6; Prop. 3.3.5.7, tag 00Z7). Let `Y` be a Kan complex. Two maps `f, g : Sd(X) ⟶ Y` are homotopic if and
only if their adjoints `X ⟶ Ex(Y)` are homotopic; and `ρ_Y : Y ⟶ Ex(Y)` is a homotopy equivalence. The route:
Kerodon's: precomposition with `λ_X` is a bijection `π₀ Fun(X, Y) ≅ π₀ Fun(Sd X, Y)` and postcomposition with
`ρ_Y` is a bijection `π₀ Fun(X, Y) ≅ π₀ Fun(X, Ex Y)`, both maps being weak homotopy equivalences between
simplicial sets mapping to, respectively out of, Kan complexes; the adjunction intertwines them.

*Needs:* ModelCategoryTheory, Part KanQuillen §2.1.2, §2.1.3; §1.1.20, §1.1.22.

**1.3.10.** Prove that the two maps `Ex(X) ⟶ Ex(Ex(X))` are homotopic (Kerodon, Prop. 3.3.5.8, tag 00Z8). For
every simplicial set `X` there is a homotopy between `ρ_{Ex(X)}` and `Ex(ρ_X)`, natural in `X`. The route:
Kerodon's explicit natural transformation between the two monotone maps `Chain[Chain[n]] → Chain[n]`,
`Max` applied outside and inside.

*Needs:* `SSet.ex`, `TauCeti.SSet.lastVertex`, `CategoryTheory.NatTrans.nerveHomotopy`.

Kerodon §3.3.6 (the functor Ex^∞).

**1.3.11.** Prove the remaining properties of Ex^∞ (Kerodon, Prop. 3.3.6.2, tag 00ZC; Prop. 3.3.6.4, tag 00ZE;
Cor. 3.3.6.5, tag 00ZF; Cor. 3.3.6.8, tag 00ZJ; Cor. 3.3.6.10, tag 00ZL). (a) `ρ^∞_X : X ⟶ Ex^∞(X)` is a
monomorphism, bijective on vertices, and an isomorphism for discrete `X` (Kerodon, Ex. 3.3.6.3, tag 00ZD).
(b) Ex^∞ preserves filtered colimits. (c) For `f : X ⟶ S` and a vertex `s`, the canonical map
`Ex^∞(X_s) ⟶ Ex^∞(X)_s` is an isomorphism. (d) `f` is a weak homotopy equivalence if and only if `Ex^∞(f)` is,
if and only if `Ex^∞(f)` is a homotopy equivalence. (e) For a Kan complex `X`, `ρ^∞_X` is a homotopy
equivalence. The route: (a) `ρ_X` is a monomorphism because `Max : Chain[n] → [n]` is surjective with a
section, and `Ex` is the identity on vertices; (b) §1.3.4 (a); (c) finite limits (ModelCategoryTheory, Part
KanQuillen §2.2.1) and `Ex^∞(Δ[0]) = Δ[0]`; (d), (e) two out of three and §1.1.20.

*Needs:* §1.3.4; ModelCategoryTheory, Part KanQuillen §2.2.1–§2.2.3.

**1.3.12.** Prove that a Kan fibration can be replaced by a Kan fibration between Kan complexes with the same
fibers (Kerodon, Thm 3.3.0.1, tag 00XG). For every Kan fibration `f : X ⟶ S` there is a commutative square
with `g : S ⟶ S'`, `g' : X ⟶ X'`, `f' : X' ⟶ S'` such that `S'`, `X'` are Kan complexes, `g`, `g'` are weak
homotopy equivalences and monomorphisms, `f'` is a Kan fibration, and for every vertex `s` of `S` the map of
fibers `X_s ⟶ X'_{g(s)}` is a homotopy equivalence of Kan complexes; the square is functorial in `f`. The route:
`f' = Ex^∞(f)`, with §1.3.11 (c), (e).

*Needs:* §1.3.11; ModelCategoryTheory, Part KanQuillen §2.2.1–§2.2.3.

Kerodon §3.3.7 (characterizations of weak homotopy equivalences).

**1.3.13.** Prove the fiberwise criterion for weak homotopy equivalences of Kan fibrations (Kerodon,
Prop. 3.3.7.1, tag 00ZN; Cor. 3.3.7.5, tag 0105). Let `u : X ⟶ X'`, `v : S ⟶ S'` be morphisms of simplicial
sets and `f : X ⟶ S`, `f' : X' ⟶ S'` Kan fibrations with `u ≫ f' = f ≫ v`, and assume `v` is a weak homotopy
equivalence. Then `u` is a weak homotopy equivalence if and only if for every vertex `s` of `S` the map of
fibers `X_s ⟶ X'_{v(s)}` is a homotopy equivalence of Kan complexes. In particular a map between Kan fibrations
over the same base is a weak homotopy equivalence if and only if it is a fiberwise homotopy equivalence. The
route: apply Ex^∞ and use §1.3.11 (c), (d), (e) to reduce to §1.2.16.

*Needs:* §1.2.16, §1.3.11.

**1.3.14.** Prove that the fibers of a Kan fibration over a connected base are homotopy equivalent (Kerodon,
Ex. 3.3.7.2, tag 0511; Rem. 3.3.7.3, tag 0512). Let `f : X ⟶ S` be a Kan fibration. (a) If `S` is weakly
contractible, the inclusion `X_s ⟶ X` is a weak homotopy equivalence for every vertex `s`. (b) If `s`, `t` lie
in the same connected component of `S`, the Kan complexes `X_s` and `X_t` are homotopy equivalent; an edge
`e : s → t` determines a homotopy equivalence up to homotopy. The route: (a) is §1.3.13 for the square with
`{s} ⟶ S`; (b) base change along `e` and (a) for `S = Δ[1]`.

*Needs:* §1.3.13.

**1.3.15.** Prove the characterization of trivial Kan fibrations among Kan fibrations (Kerodon,
Prop. 3.3.7.6, tag 00ZP). For a Kan fibration `f : X ⟶ S` of simplicial sets the following are equivalent:
(1) `f` is a trivial Kan fibration; (2) `f` is a homotopy equivalence; (3) `f` is a weak homotopy equivalence;
(4) every fiber `X_s` is a contractible Kan complex. The route: (1) ⇔ (4) is Tau Ceti's
`SSet.rlp_monomorphisms_iff_fibration_and_isWeaklyContractible_fiber` with §1.2.9; (1) ⇒ (2) ⇒ (3) §1.1.20;
(3) ⇒ (4) is §1.3.13 for `v = 𝟙 S`, `f' = 𝟙 S`. Tau Ceti's `SSet.rlp_monomorphisms_iff_isWeakHomotopyEquivalence`
is the case of a Kan complex base.

*Needs:* §1.2.9, §1.3.13; `SSet.rlp_monomorphisms_iff_fibration_and_isWeaklyContractible_fiber`.

Kerodon §3.3.8 (extending Kan fibrations).

**1.3.16.** Prove that Kan fibrations extend along anodyne morphisms (Kerodon, Thm 3.3.8.1, tag 00ZS; Lemma
3.3.8.4, tag 00ZV). Let `f : X ⟶ S` be a Kan fibration and `g : S ⟶ S'` an anodyne morphism. Then there is a
pullback square with `f' : X' ⟶ S'` a Kan fibration whose base change along `g` is `f`. The lemma, a clause of
the statement: let `p : Y ⟶ T` be a Kan fibration and `X ⊆ Y`, `S ⊆ T` subcomplexes such that `p` restricts to a
Kan fibration `X ⟶ S` and the inclusions of fibers `X_s ⊆ Y_s` are homotopy equivalences for all vertices `s` of
`S`; then the subcomplex `Y' ⊆ Y` of simplices `σ` whose restriction to `S ×_T Δ[n]` factors through `X` maps to
`T` by a Kan fibration, and `S ×_T Y' = X`. The route is Kerodon's: extend `S ⟶ Ex^∞(S)` to `S' ⟶ Ex^∞(S)` (the
target is a Kan complex and `g` is anodyne), let `Y = S' ×_{Ex^∞(S)} Ex^∞(X)` and `T = S'`; the map
`X ⟶ S ×_{S'} Y` is a monomorphism and a fiberwise homotopy equivalence by §1.3.11; apply the lemma. The lemma is
proved by reducing a horn lifting problem to `T = Δ[n]` and using §1.3.13, §1.3.15 for the inclusion
`X ⟶ S ×_T Y` (a weak homotopy equivalence between Kan fibrations over `S`, hence after factorization a
deformation retract over `S`).

*Needs:* §1.3.11, §1.3.13, §1.3.15; ModelCategoryTheory, Part KanQuillen §2.2.1–§2.2.3, §2.3.2.

### Examples

- Δ[1] is not a Kan complex: the horn Λ[2, 0] ⟶ Δ[1] with edges `0 → 1` and `0 → 0` has no filler. The
  nondegenerate edge of Δ[1] is a weak homotopy equivalence `Δ[0] ⟶ Δ[1]` in either direction, and
  `∂Δ[1] ⟶ Δ[0]` is not a weak homotopy equivalence (test Kerodon, Def. 3.1.7.12, tag 00UA, against the
  discrete Kan complex `∂Δ[1]`).
- A weak homotopy equivalence which is not a homotopy equivalence: the inclusion `Λ[2, 1] ⟶ Δ[2]`, or the map
  from the nerve of the poset `ℕ` to Δ[0] composed backwards; a weakly contractible simplicial set need not be
  contractible (Kerodon, Exercise 3.1.7.21, tag 00UF; Rem. 3.2.4.17, tag 00WZ).
- The covering map `Sing(ℝ) ⟶ Sing(S¹)` is a covering map of simplicial sets with fiber ℤ (§1.1.8); the map
  `nerve (EG) ⟶ nerve (BG)` is a covering map with fiber `G`, and the action of §1.2.11 is right multiplication
  for the library's product on `π 1`.
- In 𝒮 the 2-simplices with edges `f`, `g`, `h` are the homotopies from `f ≫ g` to `h`; under the isomorphism
  `𝒮 ≅ SSet.spaces` of §1.1.14 they become homotopies from `hᵒᵖ` to `fᵒᵖ ≫ gᵒᵖ` (§1.0).
- For a groupoid `G`, `nerve G` is a Kan complex with `π₀` the isomorphism classes, `π 1 = Aut(x)` and trivial
  higher homotopy groups (§1.2.6); for an abelian group `A`, `K(A, n)` has `π n = A` and no other homotopy
  (Tau Ceti's `DoldKanEilenbergMacLane.piAddEquiv`, `subsingleton_pi`).
- Δ[2] with one edge collapsed is not braced and its subdivision is not the nerve of its category of
  nondegenerate simplices (Kerodon, Warning 3.3.3.22, tag 00YP).
- A morphism of simplicial sets inducing isomorphisms on integral homology need not be a weak homotopy
  equivalence: `X ⟶ Δ[0]` for `X` the singular complex of a nontrivial acyclic space; the converse direction is
  §1.1.23.
- The square formed by a non-commuting pair of maps has empty simplicial set of solutions; for a commuting
  square with anodyne left side and Kan fibration on the right the solutions form a contractible Kan complex
  (§1.1.5; Kerodon, Rem. 3.1.3.9, tag 01GG).

### Dependencies

Mathlib supplies Kan complexes and Kan fibrations as fibrant objects and fibrations of
`SSet.modelCategoryQuillen`, anodyne extensions with the small object argument and their pushout-products,
`SSet.Homotopy`, `SSet.RelativeMorphism`, `SSet.π₀`, the fundamental groupoid, `SSet.sd ⊣ SSet.ex`,
`SimplicialNerve` and `SimplicialThickening`, covering maps of topological spaces and the Dold–Kan
correspondence. Tau Ceti supplies weak homotopy equivalences and weak contractibility, trivial Kan fibrations
and their fiberwise characterization, the functorial factorizations, the homotopy groups with the connecting
map and the exactness lemmas, relative function complexes, `SSet.SpacesΔ` and `SSet.spaces`,
`TauCeti.SimplicialHomotopyCategory`, pointed simplicial sets, the last vertex map and the realization of the
subdivision of a simplex. ModelCategoryTheory supplies, in Part KanQuillen, the Kan–Quillen model structure
(§1.2.1), the homotopy category (§1.2.3), finite products of weak homotopy equivalences (§1.3.1), `Sd ⊣ Ex` and
Ex^∞ (§2.1.1–§2.1.3, §2.2.1–§2.2.3), right properness (§2.3.1), the identification of the fibrations and trivial
cofibrations (§2.3.2), the commutativity of the higher homotopy groups, change of base point, the end of the long
exact sequence and Whitehead's theorem (§3.1.1–§3.2.3) and filtered colimits (§3.3.2); and in Part
WeakFactorizationSystems the small object argument (§2.1.1, §2.1.2) with a factorization commuting with filtered
colimits for finitely presentable generators (§2.1.4). The layer uses no other layer of this Part, except that
§1.2.15 names the functor `K` of §3.0.

## Layer 2: Homotopy pullback and homotopy pushout squares

This layer builds the calculus of homotopy pullback squares and homotopy pushout squares of simplicial sets
(source: Kerodon §3.4). Both notions are defined intrinsically, through Kan fibrations, weak homotopy
equivalences and Kan complexes, and are then identified (§2.1.10, §2.2.4) with the homotopy cartesian and
homotopy cocartesian squares of the category with weak equivalences (`SSet.{u}`, weak homotopy equivalences) in
the sense of ModelCategoryTheory, Part ModelCategories §3.2.2. After these two comparison theorems the formal
part of the calculus (symmetry, transitivity, homotopy invariance, squares with a parallel pair of weak homotopy
equivalences, pushouts along monomorphisms, the gluing lemma) is obtained from the general calculus of that Part
together with the left and right properness of the Kan–Quillen model structure (ModelCategoryTheory, Part
KanQuillen §1.2.2, §2.3.1). What is specific to simplicial sets is proved directly: the homotopy fiber product and
the homotopy pushout as explicit constructions, the fiberwise criteria, the two cube theorems of Mather, weak
homotopy equivalences of semisimplicial sets, excision for singular simplicial sets and the Seifert–van Kampen
theorem.

The order is: prerequisites (§2.0); the homotopy fiber product and homotopy pullback squares (§2.1); the
homotopy pushout and homotopy pushout squares (§2.2); Mather's second and first cube theorems (§2.3, §2.4);
semisimplicial sets (§2.5); excision (§2.6); Seifert–van Kampen and the homological consequences (§2.7).

Throughout, a weak homotopy equivalence is a morphism `f` with `SSet.IsWeakHomotopyEquivalence f`, a Kan
fibration is a morphism with `HomotopicalAlgebra.Fibration f` for the scoped instances of
`SSet.modelCategoryQuillen` (equivalently `SSet.modelCategoryQuillen.J.rlp f`), a Kan complex is a simplicial
set with `SSet.KanComplex`, `Fun(A, X)` is `(ihom A).obj X`, and `Xᵒᵖ` is `SSet.opFunctor.obj X`. A square
`(X₀₁; X₀, X₁; X)` means four morphisms `u : X₀₁ ⟶ X₀`, `v : X₀₁ ⟶ X₁`, `f₀ : X₀ ⟶ X`, `f₁ : X₁ ⟶ X` with
`u ≫ f₀ = v ≫ f₁`; its transpose is `(X₀₁; X₁, X₀; X)`. Dually a square `(A; A₀, A₁; A₀₁)` means
`f₀ : A ⟶ A₀`, `f₁ : A ⟶ A₁`, `g₀ : A₀ ⟶ A₀₁`, `g₁ : A₁ ⟶ A₀₁` with `f₀ ≫ g₀ = f₁ ≫ g₁`. The following facts
of Layer 1 are used under the names given here: the factorization of any morphism as an anodyne extension
followed by a Kan fibration (Kerodon, Prop. 3.1.8.1, tag 00UV) and as a monomorphism followed by a trivial Kan
fibration (Kerodon, Exercise 3.1.8.11, tag 00UY); the mapping criterion, by which `f : A ⟶ B` is a weak
homotopy equivalence if and only if `Fun(B, X) ⟶ Fun(A, X)` is a homotopy equivalence for every Kan complex
`X` (Kerodon, Prop. 3.1.7.17, tag 03PJ); the fiberwise criterion for a morphism between Kan fibrations over
weakly equivalent bases (Kerodon, Prop. 3.3.7.1, tag 00ZN).

### 2.0 Prerequisites

**2.0.1.** Prove that colimits of simplicial sets are universal (Kerodon, Exercise 3.4.3.1, tag 011J): for
every small category `J`, every colimit cocone `c` on a diagram `F : J ⥤ SSet.{u}` and every morphism
`q : D′ ⟶ c.pt`, the cocone on `j ↦ F j ×_{c.pt} D′` with vertex `D′` obtained by base change along `q` is a
colimit cocone; that is, `CategoryTheory.IsUniversalColimit c` holds. In particular the base change of a
pushout square of simplicial sets along any morphism into its final vertex is a pushout square, base change
commutes with coproducts and with filtered colimits, and the same statements hold for semisimplicial sets
(`SemiSimplexCategoryᵒᵖ ⥤ Type u`). The route: limits and colimits in a presheaf category are computed
objectwise, and in `Type u` every colimit is universal (a colimit of sets is a quotient of a disjoint union,
and base change of sets preserves disjoint unions and quotients by equivalence relations).

*Needs:* Mathlib `CategoryTheory.IsUniversalColimit` (`Mathlib/CategoryTheory/Limits/VanKampen.lean`),
objectwise limits and colimits in functor categories.

**2.0.2.** Construct, for every topological space `X`, the isomorphism of categories between the fundamental
groupoid `SSet.FundamentalGroupoid (TopCat.toSSet.obj X)` of the singular simplicial set and the fundamental
groupoid `FundamentalGroupoid X` of Mathlib (Kerodon, Example 1.4.6.14, tag 0054; Exercise 1.3.6.2, tag 00HF).
It is the identity on objects (points of `X`, through `TopCat.toSSetObj₀Equiv`) and sends the class of an edge
`e`, a path `[0, 1] → X` through `TopCat.toSSetObjEquiv`, to the homotopy class of that path relative to its
endpoints. API: naturality in `X` (the isomorphism is a natural isomorphism between
`TopCat.toSSet ⋙ SSet.FundamentalGroupoid` and `FundamentalGroupoid.fundamentalGroupoidFunctor`, as functors
to `Grpd`); for every groupoid `G`, the bijection between morphisms `TopCat.toSSet.obj X ⟶ nerve G` and
functors `FundamentalGroupoid X ⥤ G`, natural in `X` and `G`; the induced group isomorphism between
`π₁(Sing X, x)` and `FundamentalGroup X x`, compatible with `TopCat.toSSetPiMulEquivHomotopyGroup`. The route:
`SSet.FundamentalGroupoid.desc` defines the functor; it is full because every path is an edge, and faithful
because a homotopy of paths relative to endpoints `[0, 1]² → X` is cut along the diagonal into two singular
2-simplices, one of which is degenerate after reparametrization; conversely a singular 2-simplex gives a
homotopy between the composite of two of its edges and the third.

*Needs:* Mathlib `SSet.FundamentalGroupoid`, `SSet.FundamentalGroupoid.desc`,
`SSet.KanComplex.isoCatFundamentalGroupoid`, `FundamentalGroupoid`, `FundamentalGroup`,
`FundamentalGroupoid.fundamentalGroupoidFunctor`, `nerveAdjunction`; Tau Ceti `TopCat.path₁`
(`TauCeti/AlgebraicTopology/SimplicialSet/TopAdj.lean`), `TopCat.toSSetPiMulEquivHomotopyGroup`.

### 2.1 Homotopy pullback squares

This section contains the material of the introduction of Kerodon §3.4 (the homotopy fiber product) and of
Kerodon §3.4.1. The comparison theorem §2.1.10 is placed directly after the definition and the
single-factorization criterion, and the formal statements after it are instances of the general calculus.

**2.1.1.** Prove invariance of pullbacks along Kan fibrations (Kerodon, Prop. 3.4.0.2, tag 0109). Given
cospans `X₀ ⟶ X ⟵ X₁` and `Y₀ ⟶ Y ⟵ Y₁` in which `f : X₀ ⟶ X` and `f′ : Y₀ ⟶ Y` are Kan fibrations, and a
morphism of cospans whose three components `X₀ ⟶ Y₀`, `X ⟶ Y`, `X₁ ⟶ Y₁` are weak homotopy equivalences, the
induced morphism `X₀ ×_X X₁ ⟶ Y₀ ×_Y Y₁` is a weak homotopy equivalence. The route: for the Kan–Quillen model
structure the two pullback squares are pullbacks along fibrations in a right proper model category, hence
homotopy cartesian (ModelCategoryTheory, Part ModelCategories §3.3.4, with Part KanQuillen §2.3.1 and §2.3.2), and
the vertex of a homotopy cartesian square is invariant under levelwise weak equivalence of cospans (Part
ModelCategories §3.2.7). Kerodon's direct proof applies the fiberwise criterion (tag 00ZN) twice.

*Needs:* ModelCategoryTheory, Part ModelCategories §3.2.2, §3.2.7, §3.3.4; Part KanQuillen §1.2.1, §2.3.1, §2.3.2.

**2.1.2.** Construct the homotopy fiber product (Kerodon, Construction 3.4.0.3, tag 010B). For morphisms
`f₀ : X₀ ⟶ X` and `f₁ : X₁ ⟶ X` of simplicial sets, `X₀ ×ʰ_X X₁` is the limit
`X₀ ×_{Fun({0}, X)} Fun(Δ[1], X) ×_{Fun({1}, X)} X₁`, formed with evaluation at the vertices `0` and `1` of
`Δ[1]`: an `n`-simplex is a triple `(x₀, h, x₁)` with `x₀ : Δ[n] ⟶ X₀`, `x₁ : Δ[n] ⟶ X₁` and
`h : Δ[n] ⊗ Δ[1] ⟶ X` restricting to `f₀ x₀` at `0` and to `f₁ x₁` at `1`. The name homotopy fiber product and
the notation `×ʰ` are used when `X` is a Kan complex; for general `X` the same simplicial set is the oriented
fiber product, whose theory is Part InfinityCategoryFoundations §12.4 (tag 01KF), and the homotopy fiber
product of ∞-categories of Part InfinityCategoryFoundations §10.3 (tag 032Z) is a different construction
(Kerodon, Warning 3.4.0.4, tag 0327); nothing in this layer depends on either. API:
- the projections to `X₀`, `X₁` and `Fun(Δ[1], X)`, the universal property as a limit, and functoriality in
  morphisms of cospans;
- the projection `X₀ ×ʰ_X X₁ ⟶ X₀ × X₁` is a pullback of `Fun(Δ[1], X) ⟶ Fun(∂Δ[1], X)`, hence a Kan fibration
  when `X` is a Kan complex; so `X₀ ×ʰ_X X₁` is a Kan complex when `X₀`, `X₁`, `X` are;
- the comparison monomorphism `X₀ ×_X X₁ ⟶ X₀ ×ʰ_X X₁`, `(x₀, x₁) ↦ (x₀, constant path, x₁)`, induced by the
  diagonal `X ⟶ Fun(Δ[1], X)`, natural in the cospan (Kerodon, Remark 3.4.0.6, tag 0328);
- the canonical isomorphism `(X₁ ×ʰ_X X₀)ᵒᵖ ≅ X₀ᵒᵖ ×ʰ_{Xᵒᵖ} X₁ᵒᵖ` induced by `Δ[1]ᵒᵖ ≅ Δ[1]` (Kerodon,
  Warning 3.4.0.10, tag 032C);
- the homotopy fiber `X₀ ×ʰ_X {x}` of `f₀` over a vertex `x`, the path space `X ×ʰ_X {x}` and the loop space
  `{x} ×ʰ_X {x}` as special cases; vertices of `{x} ×ʰ_X {y}` are the edges from `x` to `y`;
- for `X` a Kan complex, the factorization `X₀ ⟶ X₀ ×ʰ_X X ⟶ X` of `f₀`, in which the first morphism is a
  section of the trivial Kan fibration `X₀ ×ʰ_X X ⟶ X₀` and the second, evaluation at `1`, is a Kan fibration
  when `X₀` is a Kan complex (Kerodon, Example 3.1.8.10, tag 0101).

*Needs:* Mathlib `ihom`, `SSet.stdSimplex`, pullbacks in `SSet`; §1.1 (Kerodon, Cor. 3.1.3.3, tag 00TM;
Cor. 3.1.3.6, tag 00UT).

**2.1.3.** Prove that the fiber product along a Kan fibration computes the homotopy fiber product (Kerodon,
Prop. 3.4.0.7, tag 0329). Let `f₀ : X₀ ⟶ X` and `f₁ : X₁ ⟶ X` be morphisms of simplicial sets with `X` a Kan
complex, and assume that `f₀` or `f₁` is a Kan fibration. Then the comparison monomorphism
`X₀ ×_X X₁ ⟶ X₀ ×ʰ_X X₁` of §2.1.2 is a weak homotopy equivalence. The route: assume `f₀` is a Kan fibration;
the evaluation `Fun(Δ[1], X) ⟶ Fun({1}, X)` is a trivial Kan fibration (tag 00UT), so its base change
`Fun(Δ[1], X) ×_{Fun({1}, X)} X₁ ⟶ X₁` is one and its section `s` given by constant paths is a weak homotopy
equivalence; apply §2.1.1 to the morphism of cospans `(id, id, s)` from `X₀ ⟶ X ⟵ X₁` to
`X₀ ⟶ X ⟵ Fun(Δ[1], X) ×_{Fun({1}, X)} X₁`. The case of `f₁` follows by passing to opposites with the
isomorphism of §2.1.2.

*Needs:* §2.1.1, §2.1.2; §1.1 (tag 00UT); opposites preserve Kan fibrations and weak homotopy
equivalences (§1.1).

**2.1.4.** Prove homotopy invariance of the homotopy fiber product (Kerodon, Prop. 3.4.0.9, tag 032B). Given a
morphism of cospans from `X₀ ⟶ X ⟵ X₁` to `Y₀ ⟶ Y ⟵ Y₁` whose three components are weak homotopy
equivalences, with `X` and `Y` Kan complexes, the induced morphism `X₀ ×ʰ_X X₁ ⟶ Y₀ ×ʰ_Y Y₁` is a weak homotopy
equivalence. The route: apply §2.1.1 to the cospans `Fun(Δ[1], X) ⟶ Fun(∂Δ[1], X) ⟵ X₀ × X₁` and its analogue
for `Y`; the left legs are Kan fibrations (tag 00TM), and the components are weak homotopy equivalences because
`Fun(K, −)` preserves homotopy equivalences of Kan complexes and finite products preserve weak homotopy
equivalences.

*Needs:* §2.1.1, §2.1.2; §1.1 (tag 00TM); ModelCategoryTheory, Part KanQuillen §1.3.1.

**2.1.5.** Prove the homotopy fiber criterion for homotopy equivalences (Kerodon, Remark 3.4.0.6, tag 0328). A
morphism `f : X ⟶ Y` of Kan complexes is a homotopy equivalence if and only if, for every vertex `y` of `Y`,
the homotopy fiber `X ×ʰ_Y {y}` is a contractible Kan complex. The route: in the factorization
`X ⟶ X ×ʰ_Y Y ⟶ Y` of §2.1.2 the first morphism is a homotopy equivalence and the second, `π`, is a Kan
fibration with fiber `X ×ʰ_Y {y}` over `y`; `π` is a homotopy equivalence if and only if it is a trivial Kan
fibration, if and only if its fibers are contractible (Kerodon, Prop. 3.3.7.6, tag 00ZP).

*Needs:* §2.1.2; §1.3 (tag 00ZP); Tau Ceti `SSet.Subcomplex.fiber`,
`SSet.rlp_monomorphisms_iff_isWeakHomotopyEquivalence`.

**2.1.6.** Prove that the homotopy fiber product is symmetric up to weak homotopy equivalence (Kerodon,
Warning 3.4.0.10, tag 032C). Let `f₀ : X₀ ⟶ X` and `f₁ : X₁ ⟶ X` be morphisms with `X` a Kan complex, and let
`X₀ ⟶ X₀′ ⟶ X` be a factorization of `f₀` into a weak homotopy equivalence followed by a Kan fibration. Then
all four morphisms in the zigzag
`X₀ ×ʰ_X X₁ ⟶ X₀′ ×ʰ_X X₁ ⟵ X₀′ ×_X X₁ ≅ X₁ ×_X X₀′ ⟶ X₁ ×ʰ_X X₀′ ⟵ X₁ ×ʰ_X X₀` are weak homotopy
equivalences, compatibly with the projections to `X₀′` and `X₁`. The route: §2.1.4 for the outer two and §2.1.3
for the inner two.

*Needs:* §2.1.3, §2.1.4; §1.1 (tag 00UV).

**2.1.7.** Construct the comparison with the topological homotopy pullback (Kerodon, Example 3.4.0.5, tag
01KK; HTT, Example 1.2.13.2, p. 46). For continuous maps `f₀ : X₀ → X` and `f₁ : X₁ → X` of topological spaces,
with `TauCeti.HomotopyPullback f₀ f₁` the space of triples `(x₀, x₁, p)`, `p` a path from `f₀ x₀` to `f₁ x₁`,
in the subspace topology of `X₀ × X₁ × C([0, 1], X)` (compact-open topology), construct an isomorphism of
simplicial sets `Sing(HomotopyPullback f₀ f₁) ≅ Sing(X₀) ×ʰ_{Sing(X)} Sing(X₁)`, where `Sing` is
`TopCat.toSSet`, compatible with the projections to `Sing(X₀)` and `Sing(X₁)` and natural in the cospan. The
route: `Sing` preserves limits, so it suffices to identify `Sing(C([0, 1], X))` with `Fun(Δ[1], Sing X)`
compatibly with evaluation at the endpoints; an `n`-simplex on the left is a continuous map
`|Δ[n]| × [0, 1] → X` (exponential law for the locally compact space `[0, 1]`), on the right a continuous map
`|Δ[n] ⊗ Δ[1]| → X`, and the two agree because the continuous map `SSet.prism` from `|Δ[n]| × [0, 1]` to
`|Δ[n] ⊗ Δ[1]|` is a bijection from a compact space to a Hausdorff space (the prism is the union of its
`n + 1` nondegenerate `(n + 1)`-simplices), hence a homeomorphism, natural in `[n]`.

*Needs:* §2.1.2; Tau Ceti `TauCeti.HomotopyPullback` (`TauCeti/Topology/Homotopy/HomotopyPullback/Basic.lean`),
`SSet.prism`, `SSet.prism_naturality`, `SSet.prism_zero`, `SSet.prism_one`
(`TauCeti/AlgebraicTopology/SimplicialSet/PrismRealization.lean`); Mathlib `sSetTopAdj`, `TopCat.toSSet`.

**2.1.8.** Define homotopy pullback squares (Kerodon, Def. 3.4.1.1, tag 010L). A square `(X₀₁; X₀, X₁; X)` of
simplicial sets, with `q = f₀ : X₀ ⟶ X`, is a homotopy pullback square if for every factorization
`q = w ≫ q′` with `w : X₀ ⟶ X₀′` a weak homotopy equivalence and `q′ : X₀′ ⟶ X` a Kan fibration (`X₀′` in
`SSet.{u}`), the induced morphism `X₀₁ ⟶ X₀′ ×_X X₁` is a weak homotopy equivalence. It is a property of the
four morphisms, stated as a `Prop`-valued structure on a `CategoryTheory.CommSq`. The definition treats the
two legs asymmetrically; §2.1.16 removes the asymmetry. API: invariance under isomorphism of squares; a square
whose two horizontal morphisms `u` and `f₁` are isomorphisms is a homotopy pullback square (take the base
change of any factorization); the remaining basic properties are §2.1.9–§2.1.23.

*Needs:* Tau Ceti `SSet.IsWeakHomotopyEquivalence`; Mathlib `SSet.modelCategoryQuillen`, `CommSq`.

**2.1.9.** Prove that one factorization suffices (Kerodon, Prop. 3.4.1.2, tag 010N). Let `(X₀₁; X₀, X₁; X)` be
a square and `f₀ = w′ ≫ q′` one factorization with `w′ : X₀ ⟶ X₀′` a weak homotopy equivalence and `q′` a Kan
fibration. Then the square is a homotopy pullback square if and only if `X₀₁ ⟶ X₀′ ×_X X₁` is a weak homotopy
equivalence. Since a factorization exists (tag 00UV), the condition of §2.1.8 can be tested on any single one.
The route: for a second factorization `w″ ≫ q″` through `X₀″`, factor `w′` further so that `w′` may be taken
anodyne; a lift `u : X₀′ ⟶ X₀″` with `w′ ≫ u = w″` and `u ≫ q″ = q′` exists, is a weak homotopy equivalence
by two-out-of-three, and `X₀′ ×_X X₁ ⟶ X₀″ ×_X X₁` is a weak homotopy equivalence by §2.1.1.

*Needs:* §2.1.1, §2.1.8; §1.1 (tag 00UV); Tau Ceti `SSet.IsWeakHomotopyEquivalence.of_precomp`,
`SSet.anodyneExtensions.isWeakHomotopyEquivalence`.

**2.1.10.** Prove the comparison with homotopy cartesian squares (Cisinski, Def. 2.3.22; HTT, Remark A.2.4.5,
p. 816). A square of simplicial sets is a homotopy pullback square in the sense of §2.1.8 if and only if it is
a homotopy cartesian square of the category with weak equivalences (`SSet.{u}`, weak homotopy equivalences) in
the sense of ModelCategoryTheory, Part ModelCategories §3.2.2. The route: use the Kan–Quillen model structure,
whose weak equivalences are the weak homotopy equivalences and whose fibrations are the Kan fibrations, and
which is right proper. Choose a factorization `f₀ = w ≫ q′` as in §2.1.9. The pullback square
`(X₀′ ×_X X₁; X₀′, X₁; X)` is a pullback along a fibration, hence homotopy cartesian (Part ModelCategories §3.3.4).
The morphism of cospans `(w, id, id)` is a levelwise weak equivalence, so the given square is homotopy cartesian if
and only if `(X₀₁; X₀′, X₁; X)` is (Part ModelCategories §3.2.7), if and only if the morphism of vertices
`X₀₁ ⟶ X₀′ ×_X X₁` is a weak equivalence (uniqueness of the vertex of a homotopy limit cone, Part ModelCategories
§3.1.2). Conclude with §2.1.9.

*Needs:* §2.1.9; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.2.7, §3.3.4; Part KanQuillen §1.2.1,
§2.3.1, §2.3.2.

**2.1.11.** Prove the criterion for squares along a Kan fibration (Kerodon, Example 3.4.1.3, tag 010U; HTT,
Remark A.2.4.5, p. 816). Let `(X₀₁; X₀, X₁; X)` be a square in which `f₀ : X₀ ⟶ X` is a Kan fibration. Then it
is a homotopy pullback square if and only if `X₀₁ ⟶ X₀ ×_X X₁` is a weak homotopy equivalence. In particular
every pullback square in which `f₀` is a Kan fibration is a homotopy pullback square. The route: §2.1.9 for
the factorization `f₀ = 𝟙 ≫ f₀`.

*Needs:* §2.1.9.

**2.1.12.** Prove the fiberwise criterion for squares of Kan fibrations (Kerodon, Example 3.4.1.4, tag 010S).
Let `(X′; X, S′; S)` be a square in which `q : X ⟶ S` and `q′ : X′ ⟶ S′` are Kan fibrations. Then it is a
homotopy pullback square if and only if, for every vertex `s′` of `S′` with image `s` in `S`, the induced
morphism of fibers `X′_{s′} ⟶ X_s` is a homotopy equivalence of Kan complexes. The route: by §2.1.11 the
condition is that `X′ ⟶ S′ ×_S X` is a weak homotopy equivalence; both sides are Kan fibrations over `S′`, the
fiber of the target over `s′` is `X_s`, and the fiberwise criterion (tag 00ZN) applies.

*Needs:* §2.1.11; §1.3 (tag 00ZN); Tau Ceti `SSet.Subcomplex.fiber`, `SSet.Subcomplex.fiber.isoOfIsPullback`.

**2.1.13.** Prove the criterion for squares with a weak homotopy equivalence (Kerodon, Cor. 3.4.1.5, tag
010Q). Let `(X₀₁; X₀, X₁; X)` be a square in which `f₀ : X₀ ⟶ X` is a weak homotopy equivalence. Then it is a
homotopy pullback square if and only if `v : X₀₁ ⟶ X₁` is a weak homotopy equivalence. The route: §2.1.9 for
the factorization `f₀ = f₀ ≫ 𝟙`; equivalently the statement on squares with two parallel weak equivalences of
ModelCategoryTheory, Part ModelCategories §3.2.7, through §2.1.10.

*Needs:* §2.1.9.

**2.1.14.** Prove the criterion through the homotopy fiber product (Kerodon, Cor. 3.4.1.6, tag 032E). Let
`(X₀₁; X₀, X₁; X)` be a square with `X` a Kan complex. Then it is a homotopy pullback square if and only if the
composite `θ : X₀₁ ⟶ X₀ ×_X X₁ ⟶ X₀ ×ʰ_X X₁` is a weak homotopy equivalence. The route: choose a factorization
`f₀ = w ≫ q′`; in the commutative square formed by `θ`, `X₀₁ ⟶ X₀′ ×_X X₁`, `X₀′ ×_X X₁ ⟶ X₀′ ×ʰ_X X₁` and
`X₀ ×ʰ_X X₁ ⟶ X₀′ ×ʰ_X X₁`, the last two are weak homotopy equivalences by §2.1.3 and §2.1.4; conclude by
two-out-of-three and §2.1.9.

*Needs:* §2.1.3, §2.1.4, §2.1.9.

**2.1.15.** Prove compatibility with opposites (Kerodon, Remark 3.4.1.7, tag 032G). A square
`(X₀₁; X₀, X₁; X)` is a homotopy pullback square if and only if `(X₀₁ᵒᵖ; X₀ᵒᵖ, X₁ᵒᵖ; Xᵒᵖ)` is. The route:
`SSet.opFunctor` is an involutive equivalence preserving pullbacks, Kan fibrations and weak homotopy
equivalences; apply §2.1.9.

*Needs:* §2.1.9; Mathlib `SSet.opFunctor`, `SSet.opFunctorCompOpFunctorIso`; §1.1 (opposites of Kan
fibrations and of weak homotopy equivalences).

**2.1.16.** Prove symmetry (Kerodon, Prop. 3.4.1.9, tag 010Y). A square `(X₀₁; X₀, X₁; X)` is a homotopy
pullback square if and only if its transpose `(X₀₁; X₁, X₀; X)` is. Consequently §2.1.9, §2.1.11 and §2.1.13
hold with the roles of `f₀` and `f₁` exchanged; in particular a pullback square in which `f₁` is a Kan
fibration is a homotopy pullback square. The route: §2.1.10 and the transposition clause of
ModelCategoryTheory, Part ModelCategories §3.2.7. Kerodon's direct proof factors both legs and uses right
properness (Kerodon, Cor. 3.3.7.4, tag 0104).

*Needs:* §2.1.10; ModelCategoryTheory, Part ModelCategories §3.2.7.

**2.1.17.** Prove transitivity (Kerodon, Prop. 3.4.1.11, tag 0110; Remark 3.4.1.10, tag 010Z). Given a
commutative diagram `Z ⟶ Y ⟶ X` over `U ⟶ T ⟶ S` with vertical morphisms `h : Z ⟶ U`, `g : Y ⟶ T`,
`f : X ⟶ S`, in which the right square `(Y; X, T; S)` is a homotopy pullback square, the left square
`(Z; Y, U; T)` is a homotopy pullback square if and only if the outer rectangle `(Z; X, U; S)` is. The same
holds for vertical pasting, by §2.1.16. Special case (tag 010Z): if `w : X₀₁ ⟶ X₀₁′` and `w′ : X₀ ⟶ X₀′` are
weak homotopy equivalences forming a square over a square `(X₀₁′; X₀′, X₁; X)`, the lower square is a homotopy
pullback square if and only if the outer rectangle is. The route: §2.1.10 and the pasting clause of
ModelCategoryTheory, Part ModelCategories §3.2.7; the special case also uses §2.1.13.

*Needs:* §2.1.10, §2.1.13, §2.1.16; ModelCategoryTheory, Part ModelCategories §3.2.7.

**2.1.18.** Prove the converse of transitivity on a surjective base (Kerodon, Remark 3.4.1.12, tag 06QH). In
the diagram of §2.1.17, assume that the left square `(Z; Y, U; T)` and the outer rectangle `(Z; X, U; S)` are
homotopy pullback squares and that `π₀(U) ⟶ π₀(T)` is surjective. Then the right square `(Y; X, T; S)` is a
homotopy pullback square. The route: factor `f` as a weak homotopy equivalence `X ⟶ X′` followed by a Kan
fibration `X′ ⟶ S`, put `Y′ = T ×_S X′`, factor `g` as an anodyne extension `Y ⟶ Y″` followed by a Kan
fibration `Y″ ⟶ T`, and choose a lift `c : Y″ ⟶ Y′` over `T` extending `Y ⟶ Y′`. By §2.1.9 the hypotheses say
that `Z ⟶ U ×_T Y″` and `Z ⟶ U ×_T Y′` are weak homotopy equivalences, so the base change of `c` to `U` is
one; it is a morphism of Kan fibrations over `U`, so by the fiberwise criterion (tag 00ZN) `c` induces
homotopy equivalences `Y″_t ⟶ Y′_t` for every vertex `t` in the image of `U`. The homotopy type of the
morphism of fibers depends only on the connected component of `t` (Kerodon, Remark 3.3.7.3, tag 0512), so by
surjectivity on `π₀` this holds for every vertex of `T`; hence `c` and `Y ⟶ Y′` are weak homotopy equivalences
(tag 00ZN), which is the conclusion by §2.1.9.

*Needs:* §2.1.9; §1.1 (tag 00UV), §1.3 (tags 00ZN, 0512); Mathlib `SSet.π₀`, `SSet.mapπ₀`.

**2.1.19.** Prove homotopy invariance (Kerodon, Cor. 3.4.1.13, tag 0111). Given squares
`(X₀₁; X₀, X₁; X)` and `(Y₀₁; Y₀, Y₁; Y)` and a morphism of squares with components `w₀₁`, `w₀`, `w₁`, `w`, in
which `w₀`, `w₁`, `w` are weak homotopy equivalences, any two of the following imply the third: the first
square is a homotopy pullback square; the second square is a homotopy pullback square; `w₀₁` is a weak homotopy
equivalence. In particular the class of homotopy pullback squares is closed under levelwise weak homotopy
equivalence of squares. The route: §2.1.10; invariance of homotopy limit cones under levelwise weak equivalence of
diagrams, and uniqueness of the vertex (ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.7).

*Needs:* §2.1.10; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.7.

**2.1.20.** Prove the criterion over a weakly contractible base (Kerodon, Example 3.4.1.14, tag 05P1). Let
`(X₀₁; X₀, X₁; X)` be a square with `X` weakly contractible (`SSet.IsWeaklyContractible X`). Then it is a
homotopy pullback square if and only if `(u, v) : X₀₁ ⟶ X₀ × X₁` is a weak homotopy equivalence. The route:
by §2.1.19 applied to the morphism of squares with components `𝟙`, `𝟙`, `𝟙`, `X ⟶ Δ[0]`, reduce to `X = Δ[0]`,
where `X₀ ×ʰ_{Δ[0]} X₁ = X₀ × X₁` and §2.1.14 applies.

*Needs:* §2.1.14, §2.1.19; Tau Ceti `SSet.IsWeaklyContractible`,
`SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`.

**2.1.21.** Prove stability under passage to summands (Kerodon, Prop. 3.4.1.16, tag 01GN). Let
`(X₀₁; X₀, X₁; X)` be a homotopy pullback square, and let `X₀′ ⊆ X₀`, `X₁′ ⊆ X₁`, `X′ ⊆ X` be summands (unions
of connected components, as subcomplexes) with `f₀(X₀′) ⊆ X′` and `f₁(X₁′) ⊆ X′`. Put
`X₀₁′ = u⁻¹(X₀′) ∩ v⁻¹(X₁′)`. Then `(X₀₁′; X₀′, X₁′; X′)` is a homotopy pullback square. The route: the
inclusion of a summand is a Kan fibration (Kerodon, Example 3.1.1.4, tag 01GE), so the pullback squares
expressing `v⁻¹(X₁′)`, `X₀₁′` and `X′ ⊆ X` are homotopy pullback squares by §2.1.11; apply §2.1.17 three
times.

*Needs:* §2.1.11, §2.1.17; §1.1 (tag 01GE); Mathlib `SSet.Subcomplex`, `SSet.Subcomplex.preimage`.

**2.1.22.** Prove stability under coproducts and finite products. (1) If `(X₀₁ⁱ; X₀ⁱ, X₁ⁱ; Xⁱ)`, `i ∈ I`, is a
`u`-small family of homotopy pullback squares, then the square of coproducts is a homotopy pullback square,
and conversely. (2) If `(X₀₁; X₀, X₁; X)` and `(Y₀₁; Y₀, Y₁; Y)` are homotopy pullback squares, so is the
square of products `(X₀₁ × Y₀₁; X₀ × Y₀, X₁ × Y₁; X × Y)`. The route: choose factorizations componentwise and
apply §2.1.9; coproducts and binary products of Kan fibrations are Kan fibrations, coproducts of weak homotopy
equivalences are weak homotopy equivalences and conversely (Kerodon, Remark 3.1.7.20, tag 00X7), binary
products of weak homotopy equivalences are weak homotopy equivalences, and both operations commute with fiber
products (§2.0.1 for coproducts).

*Needs:* §2.0.1, §2.1.9; §1.1 (tag 00X7); ModelCategoryTheory, Part KanQuillen §1.3.1.

**2.1.23.** Prove stability under exponentiation for Kan complexes. Let `(X₀₁; X₀, X₁; X)` be a homotopy
pullback square of Kan complexes and `K` a simplicial set. Then
`(Fun(K, X₀₁); Fun(K, X₀), Fun(K, X₁); Fun(K, X))` is a homotopy pullback square. The route: by §2.1.14 the
morphism `θ : X₀₁ ⟶ X₀ ×ʰ_X X₁` is a weak homotopy equivalence of Kan complexes (§2.1.2), hence a homotopy
equivalence; `Fun(K, −)` preserves homotopy equivalences and limits, and
`Fun(K, X₀ ×ʰ_X X₁) ≅ Fun(K, X₀) ×ʰ_{Fun(K, X)} Fun(K, X₁)` by exchanging `K` and `Δ[1]`; apply §2.1.14 again.

*Needs:* §2.1.2, §2.1.14; §1.1 (tag 00TN); Tau Ceti
`SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`.

### 2.2 Homotopy pushout squares

**2.2.1.** Define homotopy pushout squares (Kerodon, Def. 3.4.2.1, tag 0113). A square `(A; A₀, A₁; A₀₁)` of
simplicial sets is a homotopy pushout square if, for every Kan complex `X` in `SSet.{u}`, the square
`(Fun(A₀₁, X); Fun(A₀, X), Fun(A₁, X); Fun(A, X))` obtained by precomposition is a homotopy pullback square
(§2.1.8); it is a square of Kan complexes (Kerodon, Cor. 3.1.3.4, tag 00TN). API: invariance under isomorphism
of squares; the reformulations §2.2.3 and §2.2.4.

*Needs:* §2.1.8; §1.1 (tag 00TN).

**2.2.2.** Construct the homotopy pushout (Kerodon, Construction 3.4.2.2, tag 032K). For morphisms
`f₀ : A ⟶ A₀` and `f₁ : A ⟶ A₁`, `A₀ ⨿ʰ_A A₁` is the iterated pushout
`A₀ ⨿_{{0} ⊗ A} (Δ[1] ⊗ A) ⨿_{{1} ⊗ A} A₁`, in which `{0} ⊗ A ≅ A` is glued to `A₀` along `f₀` and
`{1} ⊗ A ≅ A` to `A₁` along `f₁`. API:
- the canonical morphisms from `A₀`, `A₁` and `Δ[1] ⊗ A`, the universal property, and functoriality in
  morphisms of spans; `A₀ ⟶ A₀ ⨿ʰ_A A₁` and `A₁ ⟶ A₀ ⨿ʰ_A A₁` are monomorphisms;
- the comparison morphism `A₀ ⨿ʰ_A A₁ ⟶ A₀ ⨿_A A₁` induced by the projection `Δ[1] ⊗ A ⟶ A`; it is an
  epimorphism, natural in the span;
- the presentation as the pushout of `A₀ ⨿ A₁ ⟵ ∂Δ[1] ⊗ A ⟶ Δ[1] ⊗ A`, and the presentation as
  `M(f₀) ⨿_A A₁`, where `M(f₀) = A₀ ⨿_{{0} ⊗ A} (Δ[1] ⊗ A)` is the mapping cylinder, `A ≅ {1} ⊗ A ⟶ M(f₀)` is a
  monomorphism, `A₀ ⟶ M(f₀)` is anodyne and the retraction `M(f₀) ⟶ A₀` is a weak homotopy equivalence;
- for every simplicial set `X`, the canonical isomorphism
  `Fun(A₀ ⨿ʰ_A A₁, X) ≅ Fun(A₀, X) ×_{Fun({0}, Fun(A, X))} Fun(Δ[1], Fun(A, X)) ×_{Fun({1}, Fun(A, X))} Fun(A₁, X)`,
  which for a Kan complex `X` reads `Fun(A₀ ⨿ʰ_A A₁, X) ≅ Fun(A₀, X) ×ʰ_{Fun(A, X)} Fun(A₁, X)` (§2.1.2) and
  under which precomposition with the comparison morphism corresponds to the comparison monomorphism of §2.1.2
  (Kerodon, Remark 3.4.2.3, tag 032L);
- the canonical isomorphism `(A₀ ⨿ʰ_A A₁)ᵒᵖ ≅ A₁ᵒᵖ ⨿ʰ_{Aᵒᵖ} A₀ᵒᵖ` (Kerodon, Remark 3.4.2.4, tag 032M);
- for a simplicial set `K`, the canonical isomorphism `K × (A₀ ⨿ʰ_A A₁) ≅ (K × A₀) ⨿ʰ_{K × A} (K × A₁)`.

*Needs:* §2.1.2; Mathlib pushouts in `SSet`, `SSet.anodyneExtensions` and its stability under pushout, the
closed monoidal structure of `SSet`; Tau Ceti `SSet.anodyneExtensions.isWeakHomotopyEquivalence`.

**2.2.3.** Prove the criterion through the homotopy pushout (Kerodon, Prop. 3.4.2.5, tag 032N). A square
`(A; A₀, A₁; A₀₁)` is a homotopy pushout square if and only if the composite
`θ : A₀ ⨿ʰ_A A₁ ⟶ A₀ ⨿_A A₁ ⟶ A₀₁` is a weak homotopy equivalence. The route: for a Kan complex `X`, §2.1.14
says that the square of §2.2.1 is a homotopy pullback square if and only if
`Fun(A₀₁, X) ⟶ Fun(A₀, X) ×ʰ_{Fun(A, X)} Fun(A₁, X)` is a weak homotopy equivalence; by the isomorphism of
§2.2.2 this morphism is precomposition with `θ`; the mapping criterion (tag 03PJ) concludes.

*Needs:* §2.1.14, §2.2.1, §2.2.2; §1.1 (tag 03PJ).

**2.2.4.** Prove the comparison with homotopy cocartesian squares (Cisinski, Def. 2.3.22; HTT, Prop. A.2.4.4,
p. 816). A square of simplicial sets is a homotopy pushout square in the sense of §2.2.1 if and only if it is
a homotopy cocartesian square of the category with weak equivalences (`SSet.{u}`, weak homotopy equivalences)
in the sense of ModelCategoryTheory, Part ModelCategories §3.2.2. The route: use the Kan–Quillen model
structure, in which every object is cofibrant and which is therefore left proper. With the mapping cylinder
presentation of §2.2.2, the span `M(f₀) ⟵ A ⟶ A₁` has a monomorphic left leg, so its pushout square with
vertex `A₀ ⨿ʰ_A A₁` is homotopy cocartesian (Part ModelCategories §3.3.3). The retraction gives a levelwise
weak equivalence of spans to `A₀ ⟵ A ⟶ A₁`, so the given square is homotopy cocartesian if and only if the
induced square on the span `M(f₀) ⟵ A ⟶ A₁` with vertex `A₀₁` is, if and only if `θ` is a weak equivalence
(invariance and uniqueness of the vertex, Part ModelCategories §3.1.2). Conclude with §2.2.3.

*Needs:* §2.2.2, §2.2.3; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.3.3; Part KanQuillen §1.2.2.

**2.2.5.** Prove compatibility with opposites (Kerodon, Prop. 3.4.2.6, tag 032P). A square
`(A; A₀, A₁; A₀₁)` is a homotopy pushout square if and only if `(Aᵒᵖ; A₀ᵒᵖ, A₁ᵒᵖ; A₀₁ᵒᵖ)` is. The route:
`Fun(Bᵒᵖ, X) ≅ Fun(B, Xᵒᵖ)ᵒᵖ` naturally in `B`, `X ↦ Xᵒᵖ` is a bijection on Kan complexes, and §2.1.15
applies.

*Needs:* §2.1.15, §2.2.1.

**2.2.6.** Prove symmetry (Kerodon, Prop. 3.4.2.7, tag 0114). A square `(A; A₀, A₁; A₀₁)` is a homotopy
pushout square if and only if its transpose `(A; A₁, A₀; A₀₁)` is. The route: §2.1.16 applied to the squares
of §2.2.1; equivalently §2.2.4 and the transposition clause of ModelCategoryTheory, Part ModelCategories §3.2.3.

*Needs:* §2.1.16, §2.2.1.

**2.2.7.** Prove transitivity (Kerodon, Prop. 3.4.2.8, tag 0115). Given a commutative diagram
`A ⟶ B ⟶ C` over `A′ ⟶ B′ ⟶ C′` with vertical morphisms `A ⟶ A′`, `B ⟶ B′`, `C ⟶ C′`, in which the left
square `(A; B, A′; B′)` is a homotopy pushout square, the right square `(B; C, B′; C′)` is a homotopy pushout
square if and only if the outer rectangle `(A; C, A′; C′)` is. The same holds for vertical pasting. The route:
§2.1.17 applied to the squares of §2.2.1; equivalently §2.2.4 and the pasting clause of ModelCategoryTheory,
Part ModelCategories §3.2.4.

*Needs:* §2.1.17, §2.2.1, §2.2.6.

**2.2.8.** Prove homotopy invariance (Kerodon, Prop. 3.4.2.9, tag 0116). Given squares `(A; A₀, A₁; A₀₁)` and
`(B; B₀, B₁; B₀₁)` and a morphism of squares with components `w`, `w₀`, `w₁`, `w₀₁`, in which `w`, `w₀`, `w₁`
are weak homotopy equivalences, any two of the following imply the third: the first square is a homotopy
pushout square; the second square is a homotopy pushout square; `w₀₁` is a weak homotopy equivalence. The
route: §2.2.4 with invariance of homotopy colimit cocones under levelwise weak equivalence and uniqueness of
the vertex (ModelCategoryTheory, Part ModelCategories §3.1.2); Kerodon's proof combines §2.1.19 with the
mapping criterion (tag 03PJ).

*Needs:* §2.2.4; ModelCategoryTheory, Part ModelCategories §3.1.2.

**2.2.9.** Prove the criterion for squares with a weak homotopy equivalence (Kerodon, Prop. 3.4.2.10, tag
0117; HTT, Lemma A.2.4.3, p. 814). Let `(A; B, A′; B′)` be a square in which `f : A ⟶ B` is a weak homotopy
equivalence. Then it is a homotopy pushout square if and only if `f′ : A′ ⟶ B′` is a weak homotopy
equivalence. The route: §2.2.4 and the two statements on parallel weak equivalences of ModelCategoryTheory, Part
ModelCategories §3.2.4 (the "if" direction from the first, the "only if" direction from the second, `f` being a map
out of the initial corner); Kerodon's proof combines §2.1.13 with the mapping criterion.

*Needs:* §2.2.4; ModelCategoryTheory, Part ModelCategories §3.2.4.

**2.2.10.** Prove the criterion for squares along a monomorphism (Kerodon, Prop. 3.4.2.11, tag 011A). Let
`(A; A₀, A₁; A₀₁)` be a square in which `f₀ : A ⟶ A₀` or `f₁ : A ⟶ A₁` is a monomorphism. Then it is a homotopy
pushout square if and only if the induced morphism `A₀ ⨿_A A₁ ⟶ A₀₁` is a weak homotopy equivalence. The
route: by left properness the pushout square is homotopy cocartesian (ModelCategoryTheory, Part ModelCategories
§3.3.3, with Part KanQuillen §1.2.2); conclude by §2.2.4 and uniqueness of the vertex. Kerodon's proof uses that
`Fun(A₀, X) ⟶ Fun(A, X)` is a Kan fibration (tag 00TM) and §2.1.11.

*Needs:* §2.2.4; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.3.3; Part KanQuillen §1.2.2.

**2.2.11.** Prove that pushouts along monomorphisms are homotopy pushouts (Kerodon, Example 3.4.2.12, tag
011D; HTT, Prop. A.2.4.4, p. 816). Every pushout square `(A; A₀, A₁; A₀₁)` of simplicial sets in which `f₀` or
`f₁` is a monomorphism is a homotopy pushout square. The route: the case of §2.2.10 in which the comparison
morphism is an isomorphism.

*Needs:* §2.2.10.

**2.2.12.** Prove that the homotopy pushout computes pushouts along monomorphisms (Kerodon, Cor. 3.4.2.13, tag
032Q). If `f₀ : A ⟶ A₀` or `f₁ : A ⟶ A₁` is a monomorphism, the comparison morphism
`A₀ ⨿ʰ_A A₁ ⟶ A₀ ⨿_A A₁` of §2.2.2 is a weak homotopy equivalence. The route: §2.2.11 and §2.2.3.

*Needs:* §2.2.3, §2.2.11.

**2.2.13.** Prove the gluing lemma for simplicial sets (Kerodon, Cor. 3.4.2.14, tag 032R; HTT, Prop. A.2.4.2,
p. 814). Given spans `A₀ ⟵ A ⟶ A₁` and `B₀ ⟵ B ⟶ B₁` in which `A ⟶ A₀` and `B ⟶ B₀` are monomorphisms, and a
morphism of spans whose three components are weak homotopy equivalences, the induced morphism
`A₀ ⨿_A A₁ ⟶ B₀ ⨿_B B₁` is a weak homotopy equivalence. In particular the pushout of a weak homotopy
equivalence along a monomorphism is a weak homotopy equivalence. The route: the gluing lemma of
ModelCategoryTheory, Part ModelCategories §3.2.5, in the Kan–Quillen model structure, where all objects are
cofibrant; equivalently §2.2.11 with §2.2.8.

*Needs:* §2.2.8, §2.2.11; ModelCategoryTheory, Part ModelCategories §3.2.5; Part KanQuillen §1.2.2.

**2.2.14.** Prove homotopy invariance of the homotopy pushout (Kerodon, Cor. 3.4.2.15, tag 032S). Given a
morphism of spans from `A₀ ⟵ A ⟶ A₁` to `B₀ ⟵ B ⟶ B₁` whose three components are weak homotopy equivalences,
the induced morphism `A₀ ⨿ʰ_A A₁ ⟶ B₀ ⨿ʰ_B B₁` is a weak homotopy equivalence. The route: apply §2.2.13 to the
spans `Δ[1] ⊗ A ⟵ ∂Δ[1] ⊗ A ⟶ A₀ ⨿ A₁` and its analogue for `B` (presentation of §2.2.2); the components are
weak homotopy equivalences by stability under finite products and coproducts.

*Needs:* §2.2.2, §2.2.13; §1.1 (tag 00X7); ModelCategoryTheory, Part KanQuillen §1.3.1.

**2.2.15.** The detection of weak homotopy equivalences on simplices of the base (Kerodon, Prop. 3.4.2.16, tag
032T) is supplied by ModelCategoryTheory, Part KanQuillen §3.4.1, and is cited, not specified, here: let
`f : X ⟶ Y` be a morphism of simplicial sets over a simplicial set `S` such that for every `k ≥ 0` and every
simplex `σ : Δ[k] ⟶ S` the base change `Δ[k] ×_S X ⟶ Δ[k] ×_S Y` of `f` is a weak homotopy equivalence; then `f`
is a weak homotopy equivalence, and so is `S′ ×_S X ⟶ S′ ×_S Y` for every morphism `S′ ⟶ S`, by the same label
over `S′` (the base change along a simplex of `S′` is the base change along its image in `S`).

*Needs:* ModelCategoryTheory, Part KanQuillen §3.4.1.

**2.2.16.** That a morphism with weakly contractible fibers over simplices is a weak homotopy equivalence
(Kerodon, Cor. 3.4.2.17, tag 032U) is supplied by ModelCategoryTheory, Part KanQuillen §3.4.1, and is cited, not
specified, here: if `f : X ⟶ S` is a morphism of simplicial sets such that for every simplex `σ : Δ[k] ⟶ S` the
fiber product `Δ[k] ×_S X` is weakly contractible, then `f` is a weak homotopy equivalence.

*Needs:* ModelCategoryTheory, Part KanQuillen §3.4.1; Tau Ceti `SSet.IsWeaklyContractible`.

**2.2.17.** Prove stability under coproducts and under products with a fixed simplicial set. (1) A
`u`-small coproduct of squares is a homotopy pushout square if and only if each of the squares is. (2) If
`(A; A₀, A₁; A₀₁)` is a homotopy pushout square and `K` is a simplicial set, then
`(K × A; K × A₀, K × A₁; K × A₀₁)` is a homotopy pushout square. The route: §2.2.3; the homotopy pushout
commutes with coproducts and with `K × −` (§2.2.2), coproducts of weak homotopy equivalences are detected
componentwise (tag 00X7) and `K × −` preserves weak homotopy equivalences.

*Needs:* §2.2.2, §2.2.3; §1.1 (tag 00X7); ModelCategoryTheory, Part KanQuillen §1.3.1.

### 2.3 Mather's second cube theorem

The set-theoretic input of Kerodon §3.4.3, that pushout squares are stable under base change (Kerodon,
Exercise 3.4.3.1, tag 011J), is §2.0.1. A cube is a commutative diagram indexed by `[1] × [1] × [1]`; it is
written with top face `(A′; B′, C′; D′)`, bottom face `(A; B, C; D)` and vertical morphisms `A′ ⟶ A`,
`B′ ⟶ B`, `C′ ⟶ C`, `D′ ⟶ D`. Its back face is `(A′; B′, A; B)`, its left face `(A′; C′, A; C)`, its front
face `(C′; D′, C; D)` and its right face `(B′; D′, B; D)`.

**2.3.1.** Prove stability of homotopy pushout squares under base change along Kan fibrations (Kerodon,
Prop. 3.4.3.2, tag 011K). Let `(A; B, C; D)` be a homotopy pushout square of simplicial sets and
`q : D′ ⟶ D` a Kan fibration. Then `(A ×_D D′; B ×_D D′, C ×_D D′; D′)` is a homotopy pushout square. The
route: factor `A ⟶ B` as a monomorphism `A ⟶ B₁` followed by a weak homotopy equivalence `B₁ ⟶ B` (tag 00UY)
and put `D₁ = B₁ ⨿_A C`; `D₁ ⟶ D` is a weak homotopy equivalence (§2.2.10). The base change of the pushout
square `(A; B₁, C; D₁)` along `D₁ ×_D D′ ⟶ D₁` is a pushout square (§2.0.1) along a monomorphism, hence a
homotopy pushout square (§2.2.11). The morphisms `B₁ ×_D D′ ⟶ B ×_D D′` and `D₁ ×_D D′ ⟶ D′` are base changes
of weak homotopy equivalences along Kan fibrations, hence weak homotopy equivalences (right properness:
ModelCategoryTheory, Part KanQuillen §2.3.1; Kerodon, Cor. 3.3.7.4, tag 0104), so the square they span is a
homotopy pushout square (§2.2.9); conclude by §2.2.7.

*Needs:* §2.0.1, §2.2.7, §2.2.9, §2.2.10, §2.2.11; §1.1 (tag 00UY); ModelCategoryTheory, Part KanQuillen §2.3.1,
§2.3.2.

**2.3.2.** Prove Mather's second cube theorem (Kerodon, Thm 3.4.3.3, tag 011M). Let a cube of simplicial sets
be given in which the back, left, front and right faces are homotopy pullback squares and the bottom face
`(A; B, C; D)` is a homotopy pushout square. Then the top face `(A′; B′, C′; D′)` is a homotopy pushout
square. The route: factor `D′ ⟶ D` as a weak homotopy equivalence `D′ ⟶ D″` followed by a Kan fibration
`q″ : D″ ⟶ D`. By §2.3.1 the base change of the bottom face along `q″` is a homotopy pushout square. Each of
the four comparison morphisms from `A′`, `B′`, `C′`, `D′` to `A ×_D D″`, `B ×_D D″`, `C ×_D D″`, `D″` is a weak
homotopy equivalence: for `B′` and `C′` by §2.1.9 applied to the right and front faces, for `A′` by
§2.1.17 applied to the pasting of the back face with the right face. Conclude by §2.2.8.

*Needs:* §2.1.9, §2.1.17, §2.2.8, §2.3.1; §1.1 (tag 00UV).

### 2.4 Mather's first cube theorem

The cube conventions are those of §2.3. The proposition on pushouts of homotopy pullback squares (§2.4.3)
follows the cube theorem (§2.4.2) from which it is deduced.

**2.4.1.** Prove descent for pushouts along monomorphisms (Kerodon, Exercise 3.4.4.1, tag 011R). Let
`C ⟵ A ⟶ B` and `C′ ⟵ A′ ⟶ B′` be spans of simplicial sets and a morphism of spans `(c, a, b)` from the second
to the first such that both squares `(A′; C′, A; C)` and `(A′; B′, A; B)` are pullback squares and `A ⟶ B` is a
monomorphism. Then both squares `(C′; C′ ⨿_{A′} B′, C; C ⨿_A B)` and `(B′; C′ ⨿_{A′} B′, B; C ⨿_A B)` are
pullback squares. The route: `SSet` is adhesive, so the pushout square of `C ⟵ A ⟶ B` is a van Kampen square
(`Adhesive.van_kampen'`), and `IsPushout.isVanKampen_iff` gives the statement; for sets it is elementary.

*Needs:* Mathlib `Adhesive`, `Type.adhesive`, `adhesive_functor`, `Adhesive.van_kampen'`,
`IsPushout.isVanKampen_iff` (`Mathlib/CategoryTheory/Adhesive/Basic.lean`).

**2.4.2.** Prove Mather's first cube theorem (Kerodon, Thm 3.4.4.4, tag 011U). Let a cube of simplicial sets
be given in which the back face `(A′; B′, A; B)` and the left face `(A′; C′, A; C)` are homotopy pullback
squares and the top face `(A′; B′, C′; D′)` and the bottom face `(A; B, C; D)` are homotopy pushout squares.
Then the front face `(C′; D′, C; D)` and the right face `(B′; D′, B; D)` are homotopy pullback squares. The
route, following Kerodon: by §2.1.19 and §2.2.8 the hypotheses and the conclusion are invariant under
replacing the cube by a levelwise weakly equivalent one. Replace successively so that `B′ ⟶ B` and `C′ ⟶ C`
are Kan fibrations (tag 00UV, with `D′` replaced by a pushout); so that `A′ ⟶ A ×_{B × C} (B′ × C′)`, hence
`A′ ⟶ A`, is a Kan fibration; so that `A ⟶ B`, `A ⟶ C`, `A′ ⟶ B′`, `A′ ⟶ C′` are monomorphisms (tag 00UY);
so that the back and left faces are pullback squares, replacing `B′` by the subcomplex of simplices whose
restriction to the preimage of `A` factors through `A′`, which is again a Kan fibration over `B` (Kerodon,
Lemma 3.3.8.4, tag 00ZV) and weakly equivalent to `B′` fiberwise (Kerodon, Cor. 3.3.7.5, tag 0105), and
likewise for `C′`; and so that the top and bottom faces are pushout squares (§2.2.10). Then §2.4.1 shows that
the front and right faces are pullback squares; every base change of `D′ ⟶ D` to a simplex of `D` is a base
change of `B′ ⟶ B` or of `C′ ⟶ C`, so `D′ ⟶ D` is a Kan fibration (Kerodon, Remark 3.1.1.7, tag 00ZW), and
§2.1.11 concludes.

*Needs:* §2.1.11, §2.1.12, §2.1.16, §2.1.19, §2.2.8, §2.2.10, §2.4.1; §1.1 (tags 00UV, 00UY, 00ZW), §1.3 (tags
00ZV, 0105).

**2.4.3.** Prove stability of homotopy pullback squares under pushouts along monomorphisms (Kerodon, Prop.
3.4.4.3, tag 011T; HTT, Lemma 6.1.3.12, p. 549). Let `C ⟵ A ⟶ B` and `C′ ⟵ A′ ⟶ B′` be spans of simplicial
sets and a morphism of spans from the second to the first such that both squares `(A′; C′, A; C)` and
`(A′; B′, A; B)` are homotopy pullback squares, and assume that `A ⟶ B` and `A′ ⟶ B′` are monomorphisms. Then
both squares `(C′; C′ ⨿_{A′} B′, C; C ⨿_A B)` and `(B′; C′ ⨿_{A′} B′, B; C ⨿_A B)` are homotopy pullback
squares. The route: the two pushout squares are homotopy pushout squares (§2.2.11); apply §2.4.2 to the cube
they span.

*Needs:* §2.2.11, §2.4.2.

### 2.5 Digression: weak homotopy equivalences of semisimplicial sets

Semisimplicial sets, the left adjoint `S ↦ S⁺` of the forgetful functor, braced simplicial sets and the functor
`Ex` on semisimplicial sets are those of §1.3 (tags 00XU, 00XZ, 00Y3, 00Y4, 0102). For a simplicial set `X` write
`v_X : X⁺ ⟶ X` for the counit, where `X⁺` is formed from the underlying semisimplicial set of `X`.

**2.5.1.** Define weak homotopy equivalences of semisimplicial sets (Kerodon, Def. 3.4.5.1, tag 0121). A
morphism `f : X ⟶ Y` of semisimplicial sets is a weak homotopy equivalence if `f⁺ : X⁺ ⟶ Y⁺` is a weak
homotopy equivalence of simplicial sets (`SSet.IsWeakHomotopyEquivalence`). API: closure under filtered
colimits, because `S ↦ S⁺` preserves colimits (Kerodon, Rem. 3.4.5.2, tag 0122; ModelCategoryTheory, Part
KanQuillen §3.3.2); two out of three (Kerodon, Rem. 3.4.5.3, tag 0123); isomorphisms are weak homotopy
equivalences.

*Needs:* §1.3 (tags 00XZ, 00Y3); `SSet.IsWeakHomotopyEquivalence`; ModelCategoryTheory, Part KanQuillen §3.3.2.

**2.5.2.** Prove that the counit is a homotopy equivalence for nerves of categories without nontrivial
retractions (Kerodon, Lemma 3.4.5.9, tag 0129; HTT, Lemma 4.4.5.10, p. 307, in the variant used there). Let `C`
be a category in which the non-identity morphisms are closed under composition. Then
`v_{N(C)} : N(C)⁺ ⟶ N(C)` is a homotopy equivalence of simplicial sets. The route is Kerodon's: `N(C)⁺` is the
nerve of the category `C⁺` obtained from the nonunital category of non-identity morphisms of `C` by adjoining
identities (§1.3, tag 00Y4, for the braced simplicial set `N(C⁺)`), `v` is the nerve of the functor `C⁺ ⥤ C`,
and the functor `C ⥤ C⁺` which is the identity on objects and on non-identity morphisms is a section with a
natural transformation from the other composite to the identity; conclude with §1.1 (tag 00U8).

*Needs:* §1.1 (tag 00U8), §1.3 (tags 00XV, 00Y4).

**2.5.3.** Prove that the counit `v_X : X⁺ ⟶ X` is a weak homotopy equivalence for every simplicial set `X`
(Kerodon, Prop. 3.4.5.4, tag 0124). The route: both `X ↦ X⁺` and the identity preserve colimits and
monomorphisms, so by the skeletal filtration (`SSet.skeleton`), the gluing property of homotopy pushout squares
along monomorphisms (§2.2.8, §2.2.11) and filtered colimits (ModelCategoryTheory, Part KanQuillen §3.3.2) it
suffices to treat `X = Δ[n]`, which is §2.5.2 for the poset `[n]`.

*Needs:* §2.2.8, §2.2.11, §2.5.2; `SSet.skeleton`; ModelCategoryTheory, Part KanQuillen §3.3.2.

**2.5.4.** Prove that the two notions of weak homotopy equivalence agree on simplicial sets (Kerodon,
Cor. 3.4.5.5, tag 0125; Cor. 3.4.5.6, tag 0126). (a) A morphism of simplicial sets is a weak homotopy
equivalence if and only if its underlying morphism of semisimplicial sets is one. (b) For every semisimplicial
set `S` the unit `ι : S ⟶ S⁺` is a weak homotopy equivalence of semisimplicial sets. The route: (a) naturality of
`v` and §2.5.3; (b) `ι⁺` is a section of `v_{S⁺}`.

*Needs:* §2.5.1, §2.5.3.

**2.5.5.** Prove that `Ex` preserves and detects weak homotopy equivalences of semisimplicial sets between
simplicial sets (Kerodon, Variant 3.4.5.7, tag 0127; Cor. 3.4.5.8, tag 0128). (a) For a simplicial set `X`, the
map `Ex(ι) : Ex(X) ⟶ Ex(X⁺)` of semisimplicial sets is a weak homotopy equivalence. (b) For simplicial sets
`X`, `Y` and a morphism `f : X ⟶ Y` of the underlying semisimplicial sets, `f` is a weak homotopy equivalence
if and only if `Ex(f)` is. The route: (a) `Ex(ι)` is a section of `Ex(v_X)`, which is a weak homotopy
equivalence of simplicial sets by §2.5.3 and §1.3 (tag 0103); (b) `f` and `f⁺` are related by `ι`, and `f⁺` is a
morphism of simplicial sets, to which §1.3 (tag 0103) applies; then (a) and two out of three.

*Needs:* §2.5.3, §2.5.4; §1.3 (tags 0102, 0103).

### 2.6 Excision

For a topological space `X` and a family `𝒰` of subsets, the simplicial subset `Sing^𝒰(X) ⊆ Sing(X)` of
`𝒰`-small singular simplices (Kerodon, Def. 3.4.6.4, tag 012F) is Tau Ceti's
`TopCat.smallSingularSubcomplex` (`mem_smallSingularSubcomplex_iff`); it is the union of the subcomplexes
`Sing(U)`, `U ∈ 𝒰` (Kerodon, Rem. 3.4.6.5, tag 012G), and for two subsets it is the pushout of `Sing(U)` and
`Sing(V)` along `Sing(U ∩ V)` (`TopCat.isPushout_toSSet_inter_smallSingularSubcomplex`). The chain-level
statements for such covers, excision for singular homology and the Mayer–Vietoris sequence, are owned by the
AlgebraicTopology roadmap (§3.2–§3.4 there; Tau Ceti's `TauCeti.quasiIso_chainComplexMap_smallSingularSubcomplex_ι`,
`TopPair.isIso_singularHomologyMap_excisionMap`).

**2.6.1.** Prove that small singular simplices compute the weak homotopy type (Kerodon, Thm 3.4.6.6,
tag 012H). Let `X` be a topological space and `𝒰` a family of subsets whose interiors cover `X`. Then the
inclusion `Sing^𝒰(X) ⟶ Sing(X)` is a weak homotopy equivalence. The route is Kerodon's. The homeomorphisms
`|N(Chain[n])| ≅ |Δ[n]|` give an isomorphism of semisimplicial sets `φ : Sing(X) ≅ Ex(Sing(X))` (§1.3,
tag 00XS), which restricts to an isomorphism between `Ex(Sing^𝒰(X))` and the semisimplicial subset of simplices
all of whose subdivision pieces are `𝒰`-small. Let `Y(k) ⊆ Sing(X)` be the semisimplicial subset of simplices
whose `k`-fold subdivision is `𝒰`-small, so that `Y(0) = Sing^𝒰(X)`, `Y(k) ≅ Ex^k(Sing^𝒰(X))` and
`Sing(X) = ⋃ Y(k)` by the Lebesgue number lemma and the estimate on diameters of subdivided simplices
(Kerodon, Lemma 3.4.6.7, tag 012J; Tau Ceti's `dist_weights_le_of_mem_support_subdivision_iterate` and
`exists_pos_forall_range_subset_of_dist_weights_lt`). Each inclusion `Y(k) ⊆ Y(k + 1)` corresponds to a map
`Ex^k(Sing^𝒰 X) ⟶ Ex^{k+1}(Sing^𝒰 X)` which is homotopic, through an explicit semisimplicial homotopy, to
`Ex^k(ρ)`; since `ρ` is a weak homotopy equivalence (ModelCategoryTheory, Part KanQuillen §2.1.3) and `Ex`
preserves weak homotopy equivalences of semisimplicial sets (§2.5.5), each inclusion is a weak homotopy
equivalence of semisimplicial sets; conclude by filtered colimits (§2.5.1) and §2.5.4 (a).

*Needs:* §2.5.1, §2.5.4, §2.5.5; §1.3 (tags 00XS, 00XL); `TopCat.smallSingularSubcomplex`; Tau Ceti's
`Singular/Subdivision/Small/Basic.lean`; ModelCategoryTheory, Part KanQuillen §2.1.3.

**2.6.2.** Prove excision for singular simplicial sets (Kerodon, Thm 3.4.6.1, tag 012C). Let `X` be a
topological space and `U, V ⊆ X` subsets whose interiors cover `X`. Then the square of singular simplicial sets
with vertices `Sing(U ∩ V)`, `Sing(U)`, `Sing(V)`, `Sing(X)` is a homotopy pushout square; equivalently the map
from the pushout of `Sing(U)` and `Sing(V)` along `Sing(U ∩ V)` to `Sing(X)` is a weak homotopy equivalence
(Kerodon, Rem. 3.4.6.2, tag 012D). The route: the pushout is `Sing^{U, V}(X)`
(`TopCat.isPushout_toSSet_inter_smallSingularSubcomplex`), a pushout along monomorphisms is a homotopy pushout
(§2.2.11), and §2.6.1 with §2.2.8.

*Needs:* §2.2.8, §2.2.10, §2.2.11, §2.6.1; `TopCat.isPushout_toSSet_inter_smallSingularSubcomplex`.

### 2.7 The Seifert–van Kampen theorem

This subsection of Kerodon is supplied. The groupoid version (Kerodon, Thm 3.4.7.2, tag 012M: for subsets
`A, B ⊆ X` with `interior A ∪ interior B = univ` the square of fundamental groupoids of `A ∩ B`, `A`, `B`, `X`
is a pushout in `Cat`) is Tau Ceti's `TauCeti.isPushout_fundamentalGroupoid`
(`AlgebraicTopology/FundamentalGroupoid/Pushout.lean`), and the group version (Kerodon, Thm 3.4.7.1, tag 012L:
if moreover `A`, `B`, `A ∩ B` are path connected and contain `x`, the square of fundamental groups at `x` is a
pushout of groups) is `TauCeti.isPushout_fundamentalGroup`
(`AlgebraicTopology/FundamentalGroup/VanKampen/Basic.lean`); both, with their versions for arbitrary covers, are
owned by the AlgebraicTopology roadmap (Layer 1 there). Excision for singular homology (Kerodon, Thm 3.4.7.3,
tag 012N) is Tau Ceti's `TopPair.isIso_singularHomologyMap_excisionMap`, and the Mayer–Vietoris sequence
(Kerodon, Rem. 3.4.7.4, tag 012P) is `TopCat.mayerVietorisδ` with `mayerVietoris_exact₁`, `mayerVietoris_exact₂`,
`mayerVietoris_exact₃`; they are owned by the AlgebraicTopology roadmap (Layer 3 there). Through §2.0.2 the
groupoid version is the statement that `SSet.FundamentalGroupoid` carries the homotopy pushout square of §2.6.2
to a pushout of groupoids.

### Examples

- The cospan `{0} ⟶ Δ[1] ⟵ {1}` has empty pullback although it is levelwise weakly equivalent to
  `Δ[0] ⟶ Δ[0] ⟵ Δ[0]`: pullback squares are not invariant under weak homotopy equivalence, which is why
  §2.1.8 replaces one leg by a Kan fibration (Kerodon, Warning 3.4.0.1, tag 0107; Warning 3.4.1.8, tag 010W).
- For a Kan complex `X` with distinct vertices `x`, `y`, the fiber product `{x} ×_X {y}` is empty, while the
  vertices of the homotopy fiber product `{x} ×ʰ_X {y}` are the edges from `x` to `y`: the inclusion
  `X₀ ×_X X₁ ⟶ X₀ ×ʰ_X X₁` is a weak homotopy equivalence only when one of the maps is a Kan fibration
  (Kerodon, Warning 3.4.0.8, tag 032A).
- For a Kan complex `X` with a vertex `x`, let `ΩX = {x} ×ʰ_X {x}` and `P = X ×ʰ_X {x}`. The pullback square
  with vertices `ΩX`, `P`, `{x}`, `X` formed with the inclusion `ι : ΩX ⟶ P` is a homotopy pullback square;
  replacing `ι` by a constant map (which is homotopic to `ι`, `P` being contractible) gives a commutative
  square with the same vertices which is a homotopy pullback square only if `ΩX` is weakly contractible:
  homotopy pullback squares are not determined by their vertices and the homotopy classes of their maps
  (Kerodon, Ex. 3.4.1.15, tag 01YU).
- For a nontrivial group `G` with multiplication `m` and projections `π`, `π′`, the map of spans from
  `G ⟵ G × G ⟶ G` to `∗ ⟵ G ⟶ ∗` given by `π`, `m`, `π′` consists of pullback squares, but the induced squares
  of pushouts are not pullback squares: the monomorphism hypotheses of §2.4.1 and §2.4.3 cannot be dropped
  (Kerodon, Warning 3.4.4.2, tag 011S).
- For the cover of `X = [0, 1]` by `U = [0, 2/3)` and `V = (1/3, 1]`, the identity path is a singular simplex of
  `X` which lies in neither `Sing(U)` nor `Sing(V)`: the square of §2.6.2 is not a pushout square (Kerodon,
  Warning 3.4.6.3, tag 012E).
- The circle covered by two open arcs has `U ∩ V` with two components; the groupoid version of Seifert–van
  Kampen gives `π 1 = ℤ` while the group version does not apply (hypothesis of path connectedness).
- The statement that homotopy pullback and pushout squares of Kan complexes are the pullback and pushout
  squares of the ∞-category 𝒮 (Kerodon, Rem. 3.4.0.11, tag 010J) is Part LimitsAndKanExtensions §6.3 (tags 03G5,
  03G6).

### Dependencies

The layer uses Mathlib's Kan–Quillen classes on `SSet`, the skeletal filtration, `SSet.sd ⊣ SSet.ex`,
adhesivity of `Type` and of functor categories, `SemiSimplexCategory`, the singular simplicial set and the
fundamental groupoids; Tau Ceti's weak homotopy equivalences, weakly contractible simplicial sets, fibers,
`TopCat.smallSingularSubcomplex` with its pushout description and diameter lemmas, and the Seifert–van Kampen,
excision and Mayer–Vietoris theorems. From ModelCategoryTheory it uses Part ModelCategories §3.1.1, §3.1.2, §3.1.4
(homotopy colimit cocones and limit cones), §3.2.2–§3.2.5 (homotopy cocartesian squares: transposition, pasting, two
parallel weak equivalences, the gluing lemma), §3.2.7 (the same for homotopy cartesian squares), §3.3.3 and §3.3.4
(in a left proper model category every pushout along a cofibration is homotopy cocartesian, and in a right proper
one every pullback along a fibration is homotopy cartesian) and Part KanQuillen §1.2.1, §1.2.2, §1.3.1, §2.1.3,
§2.3.1, §2.3.2, §3.3.2, §3.4.1. From this Part it uses Layer 1: fibrant replacement and factorizations (§1.1), the
path fibration (§1.1, tag 0101), the fiberwise criteria and the extension of Kan fibrations (§1.3), semisimplicial
sets and `Ex` (§1.3).

## Layer 3: Truncations and Postnikov towers

This layer develops the two filtrations of the homotopy theory of Kan complexes by degree (source: Kerodon §3.5).
Sections 3.1 and 3.2 treat connectivity: the calculus of `n`-connective simplicial sets and morphisms, and its
description by lifting properties. Sections 3.3 and 3.4 treat coskeletal and weakly coskeletal simplicial sets and
the coskeleton functors `cosk_n` and `cosk°_n`. Sections 3.5 and 3.6 define `n`-groupoids and construct the
fundamental `n`-groupoid `π_{≤n}(X)` of a Kan complex. Section 3.7 treats `n`-truncated Kan complexes and
`n`-truncations, Section 3.8 the Postnikov tower built from the fundamental `n`-groupoids, and Section 3.9
`n`-truncated morphisms.

Homotopy groups, the long exact sequence, Whitehead's theorem, the definition of `n`-connective Kan complexes,
simplicial sets and morphisms, the lifting characterization of `n`-connective Kan fibrations, the stability of
`n`-connective morphisms under homotopy pushout, Moore's Postnikov sections and the Eilenberg–MacLane complexes
`K(G, n)` are supplied by ModelCategoryTheory, Part KanQuillen (§3.1.1–§3.2.3, §4.1.1–§4.3.1, §5.1.1–§5.3.6), and
are cited, not specified, here. This layer specifies Kerodon's remaining notions and statements, and compares
Kerodon's form of a definition with the form of Part KanQuillen wherever the two differ (§3.1.1, §3.4.10, §3.7.3,
§3.8.3).

The following conventions hold throughout. Simplicial sets are `SSet.{u}`; `Fun(K, X)` is `(ihom K).obj X`; a
trivial Kan fibration is a morphism in `(MorphismProperty.monomorphisms SSet).rlp`; a homotopy equivalence of Kan
complexes is a morphism with an inverse up to `SSet.Homotopy`, equivalently an `SSet.IsWeakHomotopyEquivalence`
between Kan complexes. The index `n` of every notion of this layer is an integer. "`n`-connective" is the notion of
ModelCategoryTheory, Part KanQuillen §4.1.1 for simplicial sets and §4.1.2 for morphisms; for `n < 0` every
simplicial set and every morphism is `n`-connective (Kerodon, Remark 3.5.1.2, tag 0518; Example 3.5.1.16, tag
051B). For `n ≥ 0`, the `n`-skeleton `sk_n(S)` of a simplicial set `S` is Mathlib's subcomplex `S.skeleton (n + 1)`
(Mathlib's `S.skeleton d` consists of the simplices of dimension `< d`), and `sk_n(S)` is the empty subcomplex for
`n < 0`. "Dimension `≤ n`" is Mathlib's `SSet.HasDimensionLE`. "`f` is bijective (surjective, injective) on
`m`-simplices" refers to the map `f.app (op ⦋m⦌)`. For `n ≥ 0`, "`n`-coskeletal", `cosk_n` and the unit
`X → cosk_n(X)` are Mathlib's `SimplicialObject.IsCoskeletal X n`, `SSet.cosk n` and `(SSet.coskAdj n).unit.app X`;
for `n < 0` a simplicial set is `n`-coskeletal when it is isomorphic to `Δ[0]`, and `cosk_n(X) = Δ[0]` (Kerodon,
Example 3.5.3.2, tag 0521).

### 3.0 Prerequisites

For a chain complex `A` of abelian groups concentrated in degrees `≥ 0`, an object of
`ChainComplex (ModuleCat ℤ) ℕ`, the Eilenberg–MacLane space `K(A)` (Kerodon, Construction 2.5.6.3, tag 00QT) is
the simplicial set `Idempotents.DoldKan.Γ.obj A ⋙ forget (ModuleCat ℤ)` underlying Mathlib's Dold–Kan simplicial
module. It is a Kan complex by Tau Ceti's `SimplicialObject.kanComplex_comp_forget_moduleCat`, and its homotopy
groups at the zero vertex are the homology groups of `A` by Tau Ceti's `ChainComplex.doldKanPiAddEquivHomology`
and `ChainComplex.doldKanPiZeroEquivHomology`. The complexes `K(G, n)`, for `G` a set (`n = 0`), a group (`n = 1`)
or an abelian group (`n ≥ 2`) (Kerodon, Construction 2.5.6.9, tag 00QX), are those of ModelCategoryTheory, Part
KanQuillen §5.3.1.

**3.0.1.** Prove that the Eilenberg–MacLane functor is right adjoint to normalized chains (Kerodon,
Cor. 2.5.6.13, tag 00R4). For every simplicial set `S` and every `A : ChainComplex (ModuleCat ℤ) ℕ` there is a
bijection, natural in `S` and `A`, between morphisms of simplicial sets `S → K(A)` and morphisms of chain
complexes `N_*(S; ℤ) → A`, where `N_*(S; ℤ)` is the normalized chain complex of the free simplicial abelian group
on `S`. Under this bijection an `m`-simplex of `K(A)` is a chain map `N_*(Δ[m]; ℤ) → A`, and `N_m(Δ[m]; ℤ)` is
free on the nondegenerate simplices of `Δ[m]`, so that a morphism `∂Δ[m] → K(A)` is a chain map out of the
subcomplex spanned by the nondegenerate simplices of dimension `< m`. The route: compose the adjunction between
the free simplicial abelian group functor and the forgetful functor with Mathlib's Dold–Kan equivalence
`CategoryTheory.Abelian.DoldKan.equivalence`.

*Needs:* Mathlib `CategoryTheory.Idempotents.DoldKan.Γ`, `CategoryTheory.Abelian.DoldKan.equivalence`.

### 3.1 Connectivity

The definitions of this section are supplied. ModelCategoryTheory, Part KanQuillen §4.1.1 defines `n`-connective
Kan complexes (Kerodon, Def. 3.5.1.1, tag 04GL) and `n`-connective simplicial sets through the fibrant replacement
`Ex^∞` (Kerodon, Variant 3.5.1.6, tag 04GQ); Part KanQuillen §4.1.2 defines `n`-connective morphisms of simplicial
sets through the fibers of a Kan fibration replacing the morphism (Kerodon, Variant 3.5.1.15, tag 04H1), and
proves: independence of the replacement; invariance under weak homotopy equivalence of arrows; a morphism is a weak
homotopy equivalence exactly when it is `n`-connective for every `n` (Kerodon, Remark 3.5.1.19, tag 04HJ);
transitivity (§3.1.8). A morphism is 0-connective exactly when it is surjective on `π₀` (Kerodon, Example 3.5.1.17,
tag 051C): this is the case `n = 0` of §3.1.1 together with the invariance under weak homotopy equivalence. Part
KanQuillen §4.2.1 proves that a Kan fibration is `n`-connective exactly when each of its fibers `SSet.fiber f y` is
`n`-connective (Kerodon, Prop. 3.5.1.22, tag 04H7).

**3.1.1.** Prove that Kerodon's definition of `n`-connective morphisms through homotopy groups agrees with the
definition of Part KanQuillen §4.1.2 (Kerodon, Def. 3.5.1.13, tag 04GZ; Remark 3.5.1.14, tag 04H0). Let `f : X → Y`
be a morphism of Kan complexes and `n ≥ 0`. Then `f` is `n`-connective if and only if `π₀(f) : π₀ X → π₀ Y` is
surjective and, for every vertex `x` of `X` with image `y`, the map `π_m(X, x) → π_m(Y, y)` is bijective for
`0 < m < n` and surjective for `m = n` (for `n = 0` only the condition on `π₀`). Consequently, for a square of Kan
complexes commuting up to homotopy with vertical maps `f`, `f'` and horizontal homotopy equivalences, `f` is
`n`-connective if and only if `f'` is. The route: by invariance under weak homotopy equivalence of arrows and the
factorization of `f` as an anodyne map followed by a Kan fibration, reduce to a Kan fibration `f` between Kan
complexes; then compare the homotopy groups of `X`, `Y` and of the fibers by the long exact sequence, by
induction on `n` as in the proof of Kerodon, Prop. 3.5.1.22: for `n > 0` and nonempty fibers, `π_n(f)` is
surjective with `π_{n−1}(f)` having trivial kernel at `x` if and only if `π_{n−1}(X_y, x)` is a singleton.

*Needs:* ModelCategoryTheory, Part KanQuillen §4.1.2, §4.2.1, §3.1.5 with Tau Ceti `HomotopySequence` (the long
exact sequence of a Kan fibration; Kerodon, Thm 3.2.6.1, tag 00WM); Tau Ceti `SSet.KanComplex.π`, `SSet.fiber`.

**3.1.2.** Prove the following basic properties of connectivity, for simplicial sets `X`, `Y`, a morphism
`f : X → Y` and an integer `n`.
- `X` is `n`-connective if and only if `X → Δ[0]` is `n`-connective (Kerodon, Example 3.5.1.18, tag 04H3).
- Monotonicity: an `n`-connective simplicial set or morphism is `m`-connective for every `m ≤ n` (Kerodon,
  Remark 3.5.1.21, tag 04H5).
- If `f` and `f'` are homotopic, then `f` is `n`-connective if and only if `f'` is (Kerodon, Remark 3.5.1.20,
  tag 04H4). If `X` and `Y` are weakly homotopy equivalent, then `X` is `n`-connective if and only if `Y` is
  (Kerodon, Remark 3.5.1.5, tag 04GP).
- `X` is 0-connective if and only if it is nonempty; `X` is 1-connective if and only if it is connected, that is
  `π₀ X` is a singleton; a Kan complex `X` is 2-connective if and only if it is connected and `π_1(X, x)` is
  trivial for one, equivalently every, vertex `x` (Kerodon, Examples 3.5.1.7–3.5.1.9, tags 04GR, 04GS, 04GT).
- For a Kan complex `X` and `n > 0`: `X` is `n`-connective if and only if it is connected and `π_m(X, x)` is
  trivial for `0 < m < n` at one vertex `x` (Kerodon, Remark 3.5.1.4, tag 04GN).
- For a Kan fibration `f`: `f` is `n`-connective as soon as the fiber `SSet.fiber f y` is `n`-connective for one
  vertex `y` in each connected component of `Y` (Kerodon, Remark 3.5.1.23, tag 051D).
- `X` is weakly contractible (`SSet.IsWeaklyContractible`) if and only if it is `n`-connective for every `n`
  (Kerodon, Remark 3.5.1.11, tag 051A).

The route: each clause follows from the definitions of Part KanQuillen §4.1.1, §4.1.2, the comparison §3.1.1, the
change of base point isomorphisms of homotopy groups and the invariance of the fibers of a Kan fibration along
edges of the base (Kerodon, Remark 3.3.7.3, tag 0512).

*Needs:* §3.1.1; ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2, §4.2.1, §3.1.2 (change of base point); Tau Ceti
`SSet.IsWeaklyContractible`, `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`; Mathlib `SSet.π₀`.

**3.1.3.** Prove the characterizations of `n`-connective Kan complexes (Kerodon, Prop. 3.5.1.12, tag 04GV). For a
Kan complex `X` and `n ≥ 0` the following are equivalent: (1) `X` is `n`-connective; (2) for every
`0 ≤ m ≤ n`, every morphism `∂Δ[m] → X` extends to `Δ[m]`; (3) for every simplicial set `B` of dimension `≤ n`
and every subcomplex `A ⊆ B`, every morphism `A → X` extends to `B`; (4) for every simplicial set `A` of dimension
`< n`, every morphism `A → X` is nullhomotopic, that is homotopic to a constant map. The route: (1) ⇔ (2) ⇔ (3) is
Part KanQuillen §4.2.1 for the Kan fibration `X → Δ[0]`; (3) ⇒ (4) applies (3) to `∅ ⊆ Δ[0]` and to
`A ⊗ ∂Δ[1] ⊆ A ⊗ Δ[1]`, which has dimension `≤ n` by Mathlib's `SSet.hasDimensionLT_prod`; (4) ⇒ (2) because
a morphism `∂Δ[m] → X` into a Kan complex extends to `Δ[m]` if and only if it is nullhomotopic (Kerodon,
Variant 3.2.4.12, tag 050W).

*Needs:* ModelCategoryTheory, Part KanQuillen §4.2.1; §1.2 (tag 050W);
Mathlib `SSet.hasDimensionLT_prod`, `SSet.HasDimensionLE`.

**3.1.4.** Prove that `n`-connective morphisms are stable under homotopy pullback (Kerodon, Cor. 3.5.1.24,
tag 051E). Let a homotopy pullback square of simplicial sets have vertical maps `f : X → Y` (left) and
`f' : X' → Y'` (right) and lower horizontal map `g : Y → Y'`. If `f'` is `n`-connective, then `f` is
`n`-connective. If `f` is `n`-connective and `π₀(g)` is surjective, then `f'` is `n`-connective. The route:
replace the square by one in which `f` and `f'` are Kan fibrations; then the maps of fibers `X_y → X'_{g(y)}` are
homotopy equivalences (Kerodon, Example 3.4.1.4, tag 010S), and the claim follows from the fiberwise criterion
with the one-vertex-per-component clause of §3.1.2.

*Needs:* §3.1.2; ModelCategoryTheory, Part KanQuillen §4.2.1; Part InfinityCategoryFoundations §2.1 (tags 010L,
010S).

**3.1.5.** Prove the homotopy fiber criterion (Kerodon, Cor. 3.5.1.25, tag 051F). For a morphism `f : X → Y` of Kan
complexes and an integer `n` the following are equivalent: (1) `f` is `n`-connective; (2) for every morphism of
Kan complexes `Y' → Y`, the projection `Y' ×^h_Y X → Y'` from the homotopy fiber product is `n`-connective;
(3) for every vertex `y` of `Y`, the homotopy fiber `{y} ×^h_Y X` is `n`-connective. The route: by the invariance
of homotopy fiber products (Kerodon, Prop. 3.4.0.9, tag 032B) reduce to a Kan fibration `f`, for which homotopy
fiber products are homotopy equivalent to fiber products (Kerodon, Prop. 3.4.0.7, tag 0329); then (1) ⇔ (3) is
the fiberwise criterion and (1) ⇔ (2) is §3.1.4.

*Needs:* §3.1.4; ModelCategoryTheory, Part KanQuillen §4.2.1; Part InfinityCategoryFoundations Layer 2 (tags
010B, 0329, 032B).

**3.1.6.** Prove the two-out-of-three properties relating a morphism and its source and target (Kerodon,
Prop. 3.5.1.26, tag 04H6). For a morphism `f : X → Y` of simplicial sets and an integer `n`: (1) if `Y` and `f`
are `n`-connective, then `X` is `n`-connective; (2) if `X` is `n`-connective and `Y` is `(n + 1)`-connective,
then `f` is `n`-connective; (3) if `f` is `n`-connective and `X` is `(n + 1)`-connective, then `Y` is
`(n + 1)`-connective. The route: reduce to Kan complexes by fibrant replacement and argue on homotopy groups with
§3.1.1, by induction on `n`; for `n < 0` clause (3) says that `Y` is nonempty when `X` is.

*Needs:* §3.1.1; ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2.

**3.1.7.** Prove the pointed criterion for connectivity (Kerodon, Cor. 3.5.1.27, tag 051G). For a simplicial set
`Y` and an integer `n ≥ −1` the following are equivalent: (1) `Y` is `n`-connective; (2) `Y` is nonempty and for
every vertex `y` the inclusion `{y} → Y` is `(n − 1)`-connective; (3) there is a vertex `y` for which the
inclusion `{y} → Y` is `(n − 1)`-connective. The route: §3.1.6 applied to `Δ[0] → Y`, using that `Δ[0]` is
`m`-connective for every `m`.

*Needs:* §3.1.6.

**3.1.8.** Transitivity of connectivity (Kerodon, Cor. 3.5.1.28, tag 04H9) is supplied by ModelCategoryTheory, Part
KanQuillen §4.1.2. For morphisms of simplicial sets `f : X → Y`, `g : Y → Z` and an integer `n`: (1) if `f` and `g`
are `n`-connective, then `g ∘ f` is `n`-connective; (2) if `g ∘ f` is `n`-connective and `g` is
`(n + 1)`-connective, then `f` is `n`-connective; (3) if `f` is `n`-connective and `g ∘ f` is `(n + 1)`-connective,
then `g` is `(n + 1)`-connective.

*Needs:* ModelCategoryTheory, Part KanQuillen §4.1.2.

**3.1.9.** Prove the diagonal criterion for Kan fibrations (Kerodon, Cor. 3.5.1.29, tag 04HA; Cor. 3.5.1.31,
tag 04HL). Let `f : X → Y` be a Kan fibration of simplicial sets and `n ≥ 0`. Then `f` is `n`-connective if and
only if `π₀(f)` is surjective and the relative diagonal `δ_{X/Y} : X → X ×_Y X` is `(n − 1)`-connective.
Consequently `f` is a weak homotopy equivalence if and only if `π₀(f)` is surjective and `δ_{X/Y}` is a weak
homotopy equivalence. The route: when `π₀(f)` is surjective every fiber of `f` is a fiber of the first projection
`q : X ×_Y X → X`, so `f` is `n`-connective if and only if `q` is; apply §3.1.8 to `q ∘ δ_{X/Y} = id`.

*Needs:* §3.1.8; ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2, §4.2.1.

**3.1.10.** Prove the path space criterion (Kerodon, Variant 3.5.1.30, tag 051H). Let `f : X → Y` be a morphism of
Kan complexes with `π₀(f)` surjective and let `n ≥ 0`. The following are equivalent: (1) `f` is `n`-connective;
(2) the map `Fun(Δ[1], X) = X ×^h_X X → X ×^h_Y X` induced by `f` is `(n − 1)`-connective; (3) for all vertices
`x`, `x'` of `X` the map of path spaces `{x} ×^h_X {x'} → {f(x)} ×^h_Y {f(x')}` is `(n − 1)`-connective. The
route: reduce to a Kan fibration `f`; compare the map of (2) with `δ_{X/Y}` through homotopy equivalences and
apply §3.1.9; the map of (2) is a Kan fibration whose fibers are the maps of (3).

*Needs:* §3.1.9; §1.1 (tag 00TK), Layer 2 (tags 010B, 0329, 032B).

**3.1.11.** Prove the absolute diagonal criterion (Kerodon, Cor. 3.5.1.32, tag 04HB; Cor. 3.5.1.33, tag 02LF). For
`n ≥ 0`, a simplicial set `X` is `n`-connective if and only if it is nonempty and the diagonal `X → X × X` is
`(n − 1)`-connective. Consequently `X` is weakly contractible if and only if it is nonempty and the diagonal
`X → X × X` is a weak homotopy equivalence. The route: weak homotopy equivalences are stable under finite
products, so `X` may be replaced by a Kan complex; apply §3.1.9 to `X → Δ[0]` and §3.1.2.

*Needs:* §3.1.9, §3.1.2; ModelCategoryTheory, Part KanQuillen §1.3.1.

### 3.2 Connectivity as a lifting property

The lifting characterization of `n`-connective Kan fibrations (Kerodon, Prop. 3.5.2.1, tag 04HC) is
ModelCategoryTheory, Part KanQuillen §4.2.1: a Kan fibration `f : X → Y` is `n`-connective if and only if it has
the right lifting property against `A ⊆ B` for every `B` of dimension `≤ n`, if and only if it has the right
lifting property against `∂Δ[m] ⊆ Δ[m]` for `0 ≤ m ≤ n`. The stability of `n`-connective morphisms under homotopy
pushout (Kerodon, Cor. 3.5.2.7, tag 051S) is Part KanQuillen §4.3.1.

**3.2.1.** Prove the skeletal criterion (Kerodon, Cor. 3.5.2.2, tag 051L). Let `n` be an integer and `f : X → Y` a
morphism of simplicial sets which is bijective on `k`-simplices for `k < n` and surjective on `n`-simplices. Then
`f` is `n`-connective. In particular the inclusion `sk_n(X) ⊆ X` is `n`-connective (Kerodon, Example 3.5.2.3,
tag 051M), and a Kan complex `X` with `sk_n(X) ≅ Δ[0]` is `(n + 1)`-connective (Kerodon, Example 3.5.1.10,
tag 0519). The route: for `n ≤ 0` this is surjectivity on `π₀`. For `n > 0`, factor `f = f' ∘ i` by the small
object argument for the set of horn inclusions `Λ[m, j] ⊆ Δ[m]` with `m > n`; then `i` is anodyne and bijective
on simplices of dimension `< n`, and `f'` is a Kan fibration (it lifts against horns of dimension `≤ n` because
it is bijective on simplices of dimension `< n` and surjective on `n`-simplices) whose fibers have a single
`k`-simplex for `k < n` and satisfy condition (2) of §3.1.3 (Kerodon, Variant 3.1.8.12, tag 050L).

*Needs:* §3.1.3; ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2, §4.2.1; Mathlib `HasSmallObjectArgument`,
`SSet.anodyneExtensions`.

**3.2.2.** Prove the factorization criterion (Kerodon, Cor. 3.5.2.4, tag 051N). For a Kan fibration `f : X → Z` of
simplicial sets and an integer `n` the following are equivalent: (1) `f` is `n`-connective; (2) `f = f'' ∘ f'`
with `f'` a monomorphism bijective on `k`-simplices for `k ≤ n` and `f''` a trivial Kan fibration; (3)
`f = f'' ∘ f'` with `f'` bijective on `k`-simplices for `k < n` and surjective on `n`-simplices and `f''`
`n`-connective. The route: (2) ⇒ (3) is clear and (3) ⇒ (1) is §3.2.1 with §3.1.8. For (1) ⇒ (2), the small
object argument for the set `{∂Δ[m] ⊆ Δ[m] : m > n}` factors `f` as `f'' ∘ f'` with `f'` a transfinite composite
of pushouts of these inclusions, hence a monomorphism bijective on simplices of dimension `≤ n`, and `f''` with
the right lifting property against `∂Δ[m] ⊆ Δ[m]` for `m > n`; for `m ≤ n` a lifting problem for `f''` is one for
`f`, solved by Part KanQuillen §4.2.1.

*Needs:* §3.2.1, §3.1.8; ModelCategoryTheory, Part KanQuillen §4.2.1; Mathlib `HasSmallObjectArgument`.

**3.2.3.** Prove the absolute form (Kerodon, Cor. 3.5.2.5, tag 051Q). For a Kan complex `X` and an integer `n` the
following are equivalent: (1) `X` is `n`-connective; (2) there is a monomorphism of Kan complexes `X → Y` with `Y`
contractible, bijective on `k`-simplices for `0 ≤ k ≤ n`; (3) there is a morphism of simplicial sets `X → Y` with
`Y` `n`-connective, bijective on `k`-simplices for `k < n` and surjective on `n`-simplices. The route: §3.2.2 for
`Z = Δ[0]`.

*Needs:* §3.2.2, §3.1.2.

**3.2.4.** Prove that `∂Δ[n]` is `(n − 1)`-connective for every `n ≥ 0` (Kerodon, Cor. 3.5.2.6, tag 051R). The
route: `∂Δ[n] ⊆ Δ[n]` is bijective on `k`-simplices for `k < n` and `Δ[n]` is weakly contractible; apply §3.2.1
and §3.1.6 (1).

*Needs:* §3.2.1, §3.1.6; Tau Ceti `SSet.IsWeaklyContractible` (the instance for `Δ[n]`).

**3.2.5.** Define `n`-reduced simplicial sets (Kerodon, Def. 3.5.2.8, tag 051U). For `n ≥ 0`, a simplicial set `X`
is `n`-reduced if it has exactly one `m`-simplex for every `0 ≤ m ≤ n`; equivalently `sk_n(X) ≅ Δ[0]`. API: an
`n`-reduced simplicial set is `m`-reduced for `m ≤ n`; it is nonempty and connected; `K(G, n + 1)` is
`n`-reduced; products of `n`-reduced simplicial sets are `n`-reduced.

*Needs:* Mathlib `SSet.skeleton`.

**3.2.6.** Prove that connective simplicial sets have reduced models (Kerodon, Prop. 3.5.2.9, tag 051V;
Remark 3.5.2.10, tag 051X). For a simplicial set `X` and `n ≥ 0`, `X` is `(n + 1)`-connective if and only if there
is a weak homotopy equivalence `X → Y` with `Y` `n`-reduced; and `Y` can be chosen to be a Kan complex. The
route: if `Y` is `n`-reduced, a vertex inclusion `{y} → Y` is bijective on simplices of dimension `≤ n`, hence
`n`-connective by §3.2.1, so `Y` is `(n + 1)`-connective by §3.1.7. Conversely choose an anodyne map `X → Q` to a
Kan complex and a vertex `x` of `Q`; by ModelCategoryTheory, Part KanQuillen §5.3.4 the subcomplex `E ⊆ Q` of
simplices whose faces of dimension `≤ n` are degenerate at `x` is an `n`-reduced Kan complex with `E ⊆ Q` a weak
homotopy equivalence, and a homotopy inverse `Q → E` composed with `X → Q` is the required map.

*Needs:* §3.2.1, §3.1.7, §3.2.5; ModelCategoryTheory, Part KanQuillen §5.3.4.

**3.2.7.** Prove the connectivity of restriction maps of mapping spaces (Kerodon, Prop. 3.5.2.11, tag 051Y;
Cor. 3.5.2.12, tag 04HF; Cor. 3.5.2.13, tag 04HG; Cor. 3.5.2.14, tag 04HH). Let `m`, `n` be integers,
`f : X → Y` an `(m + n)`-connective morphism of Kan complexes, `B` a simplicial set of dimension `≤ m` (empty if
`m < 0`) and `A ⊆ B` a subcomplex. Then the restriction map
`Fun(B, X) → Fun(A, X) ×_{Fun(A, Y)} Fun(B, Y)` is `n`-connective. Consequently: if `X` is an
`(m + n)`-connective Kan complex, then `Fun(B, X) → Fun(A, X)` is `n`-connective and `Fun(B, X)` is
`n`-connective; and `Fun(B, X) → Fun(B, Y)` is `n`-connective. The route: reduce to a Kan fibration `f`, using
that the map in question is invariant under replacing `X` by a homotopy equivalent Kan complex over `Y`; then
the restriction map is a Kan fibration (Kerodon, Thm 3.1.3.1, tag 00TK), and by Part KanQuillen §4.2.1 its
lifting problems against `A' ⊆ B'` with `B'` of dimension `≤ n` are lifting problems for `f` against
`(A ⊗ B') ∪ (B ⊗ A') ⊆ B ⊗ B'`, of dimension `≤ m + n` by `SSet.hasDimensionLT_prod`.

*Needs:* ModelCategoryTheory, Part KanQuillen §4.2.1; §1.1 (tag 00TK),
Layer 2 (tag 0109); Mathlib `SSet.hasDimensionLT_prod`, `SSet.fibration_pullbackObjObjπ`.

### 3.3 Coskeletal simplicial sets

Mathlib supplies the coskeletal vocabulary for `n ≥ 0`: `SimplicialObject.IsCoskeletal X n` (the simplicial set
`X` is the right Kan extension of its restriction to `(SimplexCategory.Truncated n)ᵒᵖ`), the truncation functor
`SSet.truncation n`, the coskeleton functor `SSet.cosk n`, the adjunction `SSet.coskAdj n` with its instance
`SSet.cosk_reflective`, and `SimplicialObject.isCoskeletal_iff_isIso`. Tau Ceti supplies
`SSet.existsUnique_horn_extension_of_isCoskeletal` (unique fillers of horns of dimension `≥ n + 2` in an
`n`-coskeletal simplicial set). Kerodon defines the notion by unique extension along boundary inclusions; the
comparison is §3.3.1.

**3.3.1.** Prove the characterizations of `n`-coskeletal simplicial sets (Kerodon, Def. 3.5.3.1, tag 0520;
Prop. 3.5.3.10, tag 0529; Remark 3.5.3.11, tag 052A; Cor. 3.5.3.13, tag 052C; Remark 3.5.3.14, tag 052D). For a
simplicial set `X` and `n ≥ 0` the following are equivalent: (1) `SimplicialObject.IsCoskeletal X n`; (2) for
every `m > n`, every morphism `∂Δ[m] → X` extends uniquely to `Δ[m]`; (3) for every simplicial set `S`,
restriction along `sk_n(S) ⊆ S` is a bijection `Hom(S, X) → Hom(sk_n(S), X)`; (4) condition (3) for
`S = Δ[m]`, `m ≥ 0`; (5) for every `m ≥ 0` the map from `X_m` to the limit of `X_k` over the category of
simplices `[k] → [m]` of `Δ[m]` of dimension `k ≤ n` is a bijection. For `n < 0`, condition (2) (for all
`m ≥ 0`) and condition (3) each hold if and only if `X ≅ Δ[0]` (Kerodon, Example 3.5.3.2, tag 0521). The route:
(1) ⇔ (5) is the pointwise formula for right Kan extensions, and (5) ⇔ (4) because `sk_n(Δ[m])` is the colimit
of its simplices of dimension `≤ n`; (3) ⇒ (2) because `sk_n(Δ[m]) = sk_n(∂Δ[m])` for `m > n`; (2) ⇒ (3) by
induction along the skeletal filtration of `S`, each step being a pushout of boundary inclusions of dimension
`> n` (Kerodon, Prop. 1.1.4.12, tag 001B). API:
- monotonicity: an `m`-coskeletal simplicial set is `n`-coskeletal for `n ≥ m` (Kerodon, Remark 3.5.3.6,
  tag 0525);
- `n`-coskeletal simplicial sets are closed under limits in `SSet` (Kerodon, Remark 3.5.3.7, tag 0526);
- for `n > 0`, `X` is `n`-coskeletal if and only if each connected component of `X` is (Kerodon, Remark 3.5.3.8,
  tag 0527);
- the nerve of a partially ordered set, and every discrete simplicial set, is 1-coskeletal (Kerodon,
  Example 3.5.3.3, tag 0522); the nerve of a category is 2-coskeletal, which is Mathlib's instance
  `SimplicialObject.IsCoskeletal (nerve C) 2` (Kerodon, Example 3.5.3.4, tag 0523).

*Needs:* Mathlib `SimplicialObject.IsCoskeletal`, `SimplicialObject.isCoskeletal_iff_isIso`, `SSet.skeleton`,
`SSet.skeletonOfMono`, `SSet.relativeCellComplexOfMono` (the skeletal filtration as a relative cell complex).

**3.3.2.** Prove the coskeletality criterion for Eilenberg–MacLane spaces (Kerodon, Prop. 3.5.3.9, tag 0528). Let
`A : ChainComplex (ModuleCat ℤ) ℕ` with differential `∂` and let `n ≥ 0`. Then `K(A)` is `n`-coskeletal if and
only if `A_m = 0` for `m ≥ n + 2` and `∂ : A_{n+1} → A_n` is injective with image the group of `n`-cycles
(all of `A_0` when `n = 0`). The route: by §3.0.1 the extensions to `Δ[m]` of a morphism `∂Δ[m] → K(A)` with
associated `(m − 1)`-cycle `y` correspond to the elements `x ∈ A_m` with `∂x = y`, and for `m > 0` every
`(m − 1)`-cycle arises; so condition (2) of §3.3.1 for `m` says that `∂ : A_m → A_{m−1}` is injective with image
the `(m − 1)`-cycles.

*Needs:* §3.0.1, §3.3.1.

**3.3.3.** Prove that `Fun(K, X)` is `n`-coskeletal for every simplicial set `K` and every `n`-coskeletal
simplicial set `X` (Kerodon, Cor. 3.5.3.12, tag 052B). The route: by §3.3.1 (3) for `X`, restriction along
`sk_n(S) ⊗ K ⊆ S ⊗ K` is a bijection on morphisms into `X`, because this subcomplex contains `sk_n(S ⊗ K)`.

*Needs:* §3.3.1.

**3.3.4.** Define the notion of a morphism exhibiting an `n`-coskeleton, and prove that Mathlib's unit does
(Kerodon, Def. 3.5.3.15, tag 052E; Prop. 3.5.3.16, tag 052F; Notation 3.5.3.18, tag 052H). A morphism
`f : X → Y` exhibits `Y` as an `n`-coskeleton of `X` if `Y` is `n`-coskeletal and `f` is bijective on
`m`-simplices for `m ≤ n`. For `n ≥ 0` the unit `X → cosk_n(X)` exhibits `cosk_n(X)` as an `n`-coskeleton of `X`;
for `n < 0` the map `X → Δ[0]` does. API:
- for every simplicial set `S` there is a bijection `Hom(S, cosk_n(X)) ≅ Hom(sk_n(S), X)`, natural in `S` and
  `X`, compatible with restriction from `Hom(S, X)`; in particular the `m`-simplices of `cosk_n(X)` are the
  morphisms `sk_n(Δ[m]) → X` (Kerodon, Remark 3.5.3.21, tag 052L);
- the unit `X → cosk_n(X)` is `n`-connective (Kerodon, Remark 3.5.3.22, tag 052M), by §3.2.1;
- for `m ≤ n` there is a unique transition map `cosk_n(X) → cosk_m(X)` compatible with the units, natural in `X`,
  and these maps compose.

*Needs:* §3.3.1, §3.2.1; Mathlib `SSet.cosk`, `SSet.coskAdj`, `SSet.cosk_reflective`.

**3.3.5.** Prove the universal property of the `n`-coskeleton (Kerodon, Prop. 3.5.3.17, tag 052G; Cor. 3.5.3.19,
tag 052J). Let `f : X → Y` be a morphism of simplicial sets with `Y` `n`-coskeletal. The following are
equivalent: (1) `f` exhibits `Y` as an `n`-coskeleton of `X`; (2) for every `n`-coskeletal `Z`, precomposition
with `f` is an isomorphism of simplicial sets `Fun(Y, Z) → Fun(X, Z)`; (3) for every `n`-coskeletal `Z`,
precomposition with `f` is a bijection `Hom(Y, Z) → Hom(X, Z)`. Consequently the full subcategory of
`n`-coskeletal simplicial sets is reflective in `SSet` with reflector `cosk_n`. The route: (2) ⇔ (3) by §3.3.3;
(1) ⇒ (3) by §3.3.1 (3); for (3) ⇒ (1) factor `f` through the unit of §3.3.4, which also satisfies (3), and
conclude that the comparison `cosk_n(X) → Y` is an isomorphism.

*Needs:* §3.3.1, §3.3.3, §3.3.4.

**3.3.6.** Prove the exactness properties of the coskeleton functor (Kerodon, Remark 3.5.3.20, tag 052K). For every
integer `n`, the functor `cosk_n : SSet ⥤ SSet` preserves small limits and filtered colimits; for `n > 0` it
preserves coproducts. The route: by §3.3.4, `cosk_n(X)_m = Hom(sk_n(Δ[m]), X)`; `sk_n(Δ[m])` is a finite
simplicial set, hence a finitely presentable object of `SSet`, and it is connected when `n > 0`.

*Needs:* §3.3.4; Mathlib `SSet.cosk`.

**3.3.7.** Prove that `cosk_n(X)` is a Kan complex for every Kan complex `X` and every integer `n` (Kerodon,
Prop. 3.5.3.23, tag 052N). The route: by §3.3.4 a horn `Λ[m, i] → cosk_n(X)` is a morphism
`sk_n(Λ[m, i]) → X`; if `n < m − 1` then `sk_n(Λ[m, i]) = sk_n(Δ[m])`, and otherwise `sk_n(Λ[m, i]) = Λ[m, i]`
and a filler in `X` restricts to the required morphism `sk_n(Δ[m]) → X`.

*Needs:* §3.3.4; Mathlib `SSet.KanComplex`.

### 3.4 Weakly coskeletal simplicial sets

**3.4.1.** Define weakly `n`-coskeletal simplicial sets (Kerodon, Def. 3.5.4.1, tag 052R). For an integer `n`, a
simplicial set `X` is weakly `n`-coskeletal if the restriction map `Hom(Δ[m], X) → Hom(∂Δ[m], X)` is bijective
for every `m ≥ max(n + 2, 0)` and, when `n ≥ −1`, injective for `m = n + 1`. API:
- an `n`-coskeletal simplicial set is weakly `n`-coskeletal, and a weakly `n`-coskeletal simplicial set is
  `(n + 1)`-coskeletal (Kerodon, Remark 3.5.4.2, tag 052S);
- for `n ≤ −2`, `X` is weakly `n`-coskeletal if and only if `X ≅ Δ[0]`; `X` is weakly `(−1)`-coskeletal if and
  only if `X` is empty or `X ≅ Δ[0]` (Kerodon, Examples 3.5.4.3, 3.5.4.4, tags 052T, 052U);
- the nerve of a partially ordered set, and every discrete simplicial set, is weakly 0-coskeletal; the nerve of
  a category is weakly 1-coskeletal (Kerodon, Examples 3.5.4.5, 3.5.4.6, tags 052V, 052W);
- weakly `n`-coskeletal simplicial sets are closed under limits (Kerodon, Remark 3.5.4.9, tag 052Z);
- for `n ≥ 0`, `X` is weakly `n`-coskeletal if and only if each connected component of `X` is (Kerodon,
  Remark 3.5.4.10, tag 0530);
- for a Kan complex `X` and `n ≥ −1`: `X` is weakly `n`-coskeletal if and only if
  `Hom(Δ[m], X) → Hom(∂Δ[m], X)` is injective for every `m > n` (Kerodon, Exercise 3.5.4.11, tag 0531); for the
  nontrivial direction, given `σ₀ : ∂Δ[m] → X` with `m ≥ n + 2`, fill the horn `Λ[m, 0]` to a simplex `σ` and
  observe that `d₀σ` and `σ₀` restricted to the face opposite to 0 have the same boundary, hence are equal.

*Needs:* §3.3.1; Mathlib `SSet.boundary`.

**3.4.2.** Prove the skeletal characterization of weakly `n`-coskeletal simplicial sets (Kerodon, Prop. 3.5.4.12,
tag 0532). For an integer `n`, a simplicial set `X` is weakly `n`-coskeletal if and only if, for every simplicial
set `S`, the restriction map `θ_S : Hom(S, X) → Hom(sk_n(S), X)` is injective with image the set of morphisms
`sk_n(S) → X` which extend to `sk_{n+1}(S)`. The route: as for §3.3.1, by induction along the skeletal filtration
of `S`: the restriction `Hom(sk_{m+1}(S), X) → Hom(sk_m(S), X)` is injective for `m = n` and bijective for
`m > n`; conversely take `S = Δ[m]`, where `sk_n(Δ[m]) = sk_n(∂Δ[m])` for `m > n` and
`sk_{n+1}(Δ[m]) ⊆ ∂Δ[m]` for `m ≥ n + 2`.

*Needs:* §3.4.1; Mathlib `SSet.skeleton`, `SSet.relativeCellComplexOfMono`.

**3.4.3.** Prove that `Fun(K, X)` is weakly `n`-coskeletal for every simplicial set `K` and every weakly
`n`-coskeletal simplicial set `X` (Kerodon, Cor. 3.5.4.13, tag 0533). The route: `Fun(K, X)` is
`(n + 1)`-coskeletal by §3.3.3, and for `n ≥ −1` the restriction `Hom(Δ[n+1] ⊗ K, X) → Hom(∂Δ[n+1] ⊗ K, X)` is
injective by §3.4.2, because `∂Δ[n+1] ⊗ K` contains the `n`-skeleton of `Δ[n+1] ⊗ K`.

*Needs:* §3.4.2, §3.3.3.

**3.4.4.** Prove the weak coskeletality criterion for Eilenberg–MacLane spaces (Kerodon, Exercise 3.5.4.8,
tag 052Y). Let `A : ChainComplex (ModuleCat ℤ) ℕ` and `n ≥ 0`. Then `K(A)` is weakly `n`-coskeletal if and only if
`A_m = 0` for `m ≥ n + 2` and `∂ : A_{n+1} → A_n` is injective. The route: the description of extensions along
`∂Δ[m] ⊆ Δ[m]` in the route of §3.3.2.

*Needs:* §3.0.1, §3.4.1.

**3.4.5.** Define the notion of a morphism exhibiting a weak `n`-coskeleton, and construct the weak
`n`-coskeleton `cosk°_n(X)` (Kerodon, Def. 3.5.4.14, tag 0534; Prop. 3.5.4.17, tag 0537; Notation 3.5.4.19,
tag 0539). A morphism `f : X → Y` exhibits `Y` as a weak `n`-coskeleton of `X` if `Y` is weakly `n`-coskeletal,
`f` is bijective on `m`-simplices for `m ≤ n` and, when `n ≥ −1`, surjective on `(n + 1)`-simplices. Construct
`cosk°_n(X)` as the image (`SSet.Subcomplex.range`) of the transition map `cosk_{n+1}(X) → cosk_n(X)` of §3.3.4:
for `n ≥ 0` a subcomplex of `cosk_n(X)`; for `n = −1` the image of `cosk_0(X) → Δ[0]`, which is `Δ[0]` if `X` is
nonempty and empty otherwise; for `n ≤ −2` it is `Δ[0]`. Prove that the composite
`X → cosk_{n+1}(X) → cosk°_n(X)` exhibits `cosk°_n(X)` as a weak `n`-coskeleton of `X`. API:
- for every simplicial set `S`, `Hom(S, cosk°_n(X))` is identified, naturally in `S` and `X`, with the set of
  morphisms `sk_n(S) → X` which extend to `sk_{n+1}(S)` (Kerodon, Remark 3.5.4.21, tag 053B);
- the map `X → cosk°_n(X)` is `(n + 1)`-connective (Kerodon, Remark 3.5.4.16, tag 0536), by §3.2.1;
- `cosk°_n(X)` is `(n + 1)`-coskeletal, and `X → cosk°_n(X)` factors uniquely through `X → cosk_{n+1}(X)`;
- a morphism exhibiting an `n`-coskeleton need not exhibit a weak `n`-coskeleton (Kerodon, Warning 3.5.4.15,
  tag 0535): the unit `∂Δ[1] → cosk_0(∂Δ[1])` is not surjective on edges, since `cosk_0(∂Δ[1])` has an edge
  from the vertex 0 to the vertex 1.

The route for the main claim: `X → cosk_{n+1}(X)` is bijective on simplices of dimension `≤ n + 1`, which gives
the conditions on `f`; a morphism `∂Δ[m] → cosk°_n(X)` with `m > n` extends uniquely to an `m`-simplex of
`cosk_n(X)`, which for `m ≥ n + 2` lies in `cosk°_n(X)` because the corresponding morphism `sk_n(Δ[m]) → X`
extends over each nondegenerate `(n + 1)`-simplex of `Δ[m]`, all of which lie in `∂Δ[m]`.

*Needs:* §3.3.4, §3.4.1, §3.2.1; Mathlib `SSet.Subcomplex.range`, `SSet.Subcomplex.toRange`.

**3.4.6.** Prove the universal property of the weak `n`-coskeleton (Kerodon, Prop. 3.5.4.18, tag 0538;
Cor. 3.5.4.20, tag 053A). Let `f : X → Y` be a morphism of simplicial sets with `Y` weakly `n`-coskeletal. The
following are equivalent: (1) `f` exhibits `Y` as a weak `n`-coskeleton of `X`; (2) for every weakly
`n`-coskeletal `Z`, precomposition with `f` is an isomorphism `Fun(Y, Z) → Fun(X, Z)`; (3) for every weakly
`n`-coskeletal `Z`, precomposition with `f` is a bijection `Hom(Y, Z) → Hom(X, Z)`. Consequently `X ↦ cosk°_n(X)`
extends to a functor left adjoint to the inclusion of the full subcategory of weakly `n`-coskeletal simplicial
sets. The route: (2) ⇔ (3) by §3.4.3; (1) ⇒ (3) by §3.4.2 applied to `X` and `Y` mapping to `Z`, the surjectivity
of `f` on `(n + 1)`-simplices matching the two images; (3) ⇒ (1) by factoring through `X → cosk°_n(X)` of §3.4.5.

*Needs:* §3.4.2, §3.4.3, §3.4.5.

**3.4.7.** Prove that the comparison `q : cosk_{n+1}(X) → cosk°_n(X)` is a trivial Kan fibration for every
simplicial set `X` and every integer `n` (Kerodon, Prop. 3.5.4.22, tag 053C), and that `cosk°_n(X)` is a Kan
complex when `X` is (Kerodon, Cor. 3.5.4.23, tag 053E). The route: for a lifting problem against
`∂Δ[m] ⊆ Δ[m]` with bottom simplex `σ`: if `m ≤ n + 1`, lift `σ` to `X`, and its image in `cosk_{n+1}(X)` has
the given boundary because `q` is bijective on simplices of dimension `≤ n`; if `m ≥ n + 2`, the boundary extends
uniquely in the `(n + 1)`-coskeletal `cosk_{n+1}(X)` and the extension maps to `σ` because `cosk°_n(X)` is
`(n + 1)`-coskeletal. The second claim follows from §3.3.7, since the target of a surjective trivial Kan
fibration with Kan source is Kan (Kerodon, Prop. 1.5.5.11, tag 050J).

*Needs:* §3.4.5, §3.3.7; Tau Ceti `SSet.isSplitEpi_of_rlp_monomorphisms`.

**3.4.8.** Prove the comparison of consecutive coskeleta (Kerodon, Cor. 3.5.4.24, tag 053F). For a simplicial set
`X` and an integer `n ≥ −2` the following are equivalent: (1) the comparison `cosk_{n+2}(X) → cosk°_n(X)` is a
trivial Kan fibration; (2) every morphism `∂Δ[n+2] → X` extends to `Δ[n+2]`; (3)
`cosk°_{n+1}(X) = cosk_{n+1}(X)` as subcomplexes of `cosk_{n+1}(X)`. The route: (2) ⇔ (3) by the description of
simplices in §3.4.5; (3) ⇒ (1) by §3.4.7 applied to `n` and `n + 1`; (1) ⇒ (2) by lifting.

*Needs:* §3.4.5, §3.4.7.

**3.4.9.** Prove that `X → cosk°_n(X)` is a Kan fibration for every Kan complex `X` and every integer `n`
(Kerodon, Prop. 3.5.4.26, tag 053H). The route: for a horn `Λ[m, i] → X` over an `m`-simplex `σ` of `cosk°_n(X)`:
if `m ≤ n + 1`, any lift of `σ` to `X` restricts correctly to the horn; if `m ≥ n + 2`, a filler of the horn in
`X` maps to `σ`, since the two agree on `Λ[m, i] ⊇ sk_n(Δ[m])`.

*Needs:* §3.4.5.

**3.4.10.** Prove that the weak coskeleton of a Kan complex is Moore's Postnikov section (Kerodon,
Notation 3.5.4.19, tag 0539; Prop. 3.5.4.26, tag 053H). For a Kan complex `X` and `n ≥ 0`, the map
`X → cosk°_n(X)` is surjective on simplices of every dimension; hence `cosk°_n(X)` equals, as a subcomplex of
`cosk_n(X)`, the image of the unit `X → cosk_n(X)`, which is the Postnikov section `X(n)` of ModelCategoryTheory,
Part KanQuillen §5.1.2, and `X → cosk°_n(X)` is the map `X → X(n)`. For an arbitrary simplicial set `X` the
image of the unit is contained in `cosk°_n(X)`. The route: by §3.4.9 the map is a Kan fibration, it is bijective
on vertices, and a Kan fibration lifts every simplex one of whose vertices lifts (Kerodon, Remark 3.1.2.8,
tag 050K).

*Needs:* §3.4.9, §3.4.5; ModelCategoryTheory, Part KanQuillen §5.1.2.

### 3.5 Higher groupoids

**3.5.1.** Define `n`-groupoids (Kerodon, Def. 3.5.5.1, tag 053M). For `n ≥ 0`, an `n`-groupoid is a Kan complex `X`
such that for every `m > n` and every `0 ≤ i ≤ m` the restriction map `Hom(Δ[m], X) → Hom(Λ[m, i], X)` is
bijective. API:
- a Kan complex `X` is an `n`-groupoid if and only if any two simplices of dimension `m > n` with the same
  restriction to some horn `Λ[m, i]` are equal (Kerodon, Remark 3.5.5.2, tag 053N);
- monotonicity: an `m`-groupoid is an `n`-groupoid for `n ≥ m` (Kerodon, Remark 3.5.5.3, tag 053P);
- `X` is an `n`-groupoid if and only if each connected component of `X` is (Kerodon, Remark 3.5.5.5, tag 053R);
- if `X` is a limit in `SSet` of a diagram of `n`-groupoids and `X` is a Kan complex, then `X` is an
  `n`-groupoid; in particular products of `n`-groupoids and fibers of Kan fibrations between `n`-groupoids are
  `n`-groupoids (Kerodon, Remark 3.5.5.6, tag 053S);
- an isomorphic copy of an `n`-groupoid is an `n`-groupoid, and `Xᵒᵖ` is an `n`-groupoid when `X` is.

*Needs:* Mathlib `SSet.KanComplex`, `SSet.horn`.

**3.5.2.** Prove that a simplicial set is a 0-groupoid if and only if it is discrete, that is isomorphic to a
constant simplicial set `(Functor.const SimplexCategoryᵒᵖ).obj S` for a set `S` (Kerodon, Prop. 3.5.5.7,
tag 053T). The route: reduce to a connected `X`; by induction on `m` any two `m`-simplices agree on `Λ[m, 0]`
for `m > 0`, hence are equal; two vertices are joined by an edge, which agrees with a degenerate edge on
`Λ[1, 1]`.

*Needs:* §3.5.1; Tau Ceti `SSet.kanComplex_const`, `SSet.isIso_of_bijective_app_zero`.

**3.5.3.** Prove the classification of 1-groupoids (Kerodon, Prop. 3.5.5.8, tag 053U). For a simplicial set `X`
the following are equivalent: (1) `X` is isomorphic to the nerve of a groupoid; (2) `X` is a 1-groupoid; (3) `X`
is a Kan complex and the tautological map from `X` to the nerve of its fundamental groupoid
`SSet.FundamentalGroupoid X` is an isomorphism. The route: (1) ⇒ (2): the nerve of a groupoid is a Kan complex
(Tau Ceti `CategoryTheory.nerve.kanComplex_iff`), its horns of dimension `≥ 4` fill uniquely by
`SSet.existsUnique_horn_extension_of_isCoskeletal`, and in dimensions 2 and 3 uniqueness is the fact that two
sides of a commutative triangle in a groupoid determine the third; (2) ⇒ (3): by induction on the dimension, the
case of edges using that a homotopy between edges `e`, `e'` and the degenerate 2-simplex on `e` agree on
`Λ[2, 1]`.

*Needs:* §3.5.1; Tau Ceti `CategoryTheory.nerve.kanComplex_iff`,
`SSet.existsUnique_horn_extension_of_isCoskeletal`; Mathlib `SSet.FundamentalGroupoid`,
`SSet.FundamentalGroupoid.homMk_eq_iff_nonempty_homotopyL`.

**3.5.4.** Prove that, for `A : ChainComplex (ModuleCat ℤ) ℕ` and `n ≥ 0`, the Kan complex `K(A)` is an
`n`-groupoid if and only if `A_m = 0` for every `m > n` (Kerodon, Prop. 3.5.5.9, tag 053V). The route: by §3.0.1,
`N_*(Δ[m]; ℤ)` is the direct sum of `N_*(Λ[m, i]; ℤ)` and the subcomplex spanned by the top simplex and its
boundary, so `Hom(Δ[m], K(A)) ≅ Hom(Λ[m, i], K(A)) × A_m` compatibly with restriction.

*Needs:* §3.0.1, §3.5.1.

**3.5.5.** Prove the comparison of `n`-groupoids with weakly coskeletal Kan complexes (Kerodon, Prop. 3.5.5.10,
tag 053W; Cor. 3.5.5.11, tag 053X). Let `X` be a Kan complex and `n ≥ 0`. If `X` is weakly
`(n − 1)`-coskeletal, then `X` is an `n`-groupoid. If `X` is an `n`-groupoid, then `X` is weakly `n`-coskeletal.
Consequently an `(n − 1)`-coskeletal Kan complex is an `n`-groupoid, and an `n`-groupoid is
`(n + 1)`-coskeletal. The route: for the first claim, two `m`-simplices, `m > n`, agreeing on `Λ[m, i]` have
`i`-th faces with equal boundaries, hence equal `i`-th faces, hence equal boundaries, hence are equal; for the
second, the last API clause of §3.4.1, injectivity following from unique horn filling.

*Needs:* §3.5.1, §3.4.1.

**3.5.6.** Prove the minimality criterion (Kerodon, Prop. 3.5.5.12, tag 053Y). Let `n ≥ 0` and let `X` be a
weakly `n`-coskeletal Kan complex. Then `X` is an `n`-groupoid if and only if any two `n`-simplices
`σ₀, σ₁ : Δ[n] → X` which are homotopic relative to `∂Δ[n]` are equal. The route: if `X` is an `n`-groupoid,
decompose a homotopy `Δ[1] ⊗ Δ[n] → X` constant on `∂Δ[n]` into its `n + 1` nondegenerate `(n + 1)`-simplices
`τ_i` and show `τ_i` is degenerate by comparing it with a degenerate simplex on a horn. Conversely, for
`m`-simplices `τ₀`, `τ₁` agreeing on `Λ[m, i]`, the faces `d_i τ₀`, `d_i τ₁` have the same boundary; for
`m ≥ n + 2` they are equal by weak coskeletality, and for `m = n + 1` they are homotopic relative to the
boundary because `Fun(Δ[m], X) → Fun(Λ[m, i], X)` is a trivial Kan fibration (Kerodon, Cor. 3.1.3.6, tag 00UT).

*Needs:* §3.5.1, §3.4.1; §1.1 (tag 00UT), §1.2 (tag 050Q); Mathlib
`SSet.RelativeMorphism.Homotopy`.

**3.5.7.** Prove exponentiation for `n`-groupoids: for an `n`-groupoid `X` and a simplicial set `K`, `Fun(K, X)` is
an `n`-groupoid (Kerodon, Cor. 3.5.5.13, tag 053Z). The route: `Fun(K, X)` is a Kan complex and is weakly
`n`-coskeletal by §3.5.5 and §3.4.3; verify the criterion of §3.5.6: two morphisms `Δ[n] ⊗ K → X` homotopic
relative to `∂Δ[n] ⊗ K` agree on every simplex of dimension `≤ n`, by §3.5.6 for `X`, hence are equal by §3.4.2.

*Needs:* §3.5.5, §3.5.6, §3.4.2, §3.4.3; §1.1 (tag 00TN).

**3.5.8.** Prove the fibration criterion for maps to an `n`-groupoid (Kerodon, Cor. 3.5.5.14, tag 0540;
Warning 3.5.5.15, tag 069B). Let `n > 0` and let `f : X → Y` be a morphism of Kan complexes with `Y` an
`n`-groupoid and `f` bijective on `m`-simplices for `m < n`. The following are equivalent: (1) `f` is a Kan
fibration; (2) `f` is surjective on `n`-simplices; (3) `f` is `n`-connective. For `n = 0` conditions (2) and (3)
are equivalent and (1) always holds. The route: (1) ⇒ (2) by lifting an `n`-simplex of `Y` from its horn
`Λ[n, 0]`; (2) ⇒ (3) is §3.2.1; (3) ⇒ (1): horns of dimension `m < n` lift by bijectivity, horns of dimension
`m > n` by filling in `X` and uniqueness in `Y`; for `m = n` replace `f` by the path fibration
`X ×_{Fun({0}, Y)} Fun(Δ[1], Y) → Y`, which is `n`-connective by §3.1.6, lift up to a homotopy constant on
`∂Δ[n]` by ModelCategoryTheory, Part KanQuillen §4.2.1, and conclude with §3.5.6.

*Needs:* §3.2.1, §3.1.6, §3.5.6; ModelCategoryTheory, Part KanQuillen §4.2.1; §1.1 (tag 0101).

**3.5.9.** Prove rigidity of `n`-groupoids (Kerodon, Cor. 3.5.5.16, tag 0541). Let `n ≥ 0` and let `f : X → Y` be
a homotopy equivalence of `n`-groupoids which is bijective on `m`-simplices for `m < n`. Then `f` is an
isomorphism. The route: by §3.5.8 `f` is a Kan fibration (for `n = 0` use §3.5.2), hence a trivial Kan fibration
(Kerodon, Prop. 3.2.7.2, tag 00X1); a section `g` of `f` is again a homotopy equivalence of `n`-groupoids
bijective in dimensions `< n`, hence surjective on all simplices by §3.5.8.

*Needs:* §3.5.8, §3.5.2; §1.1 (tag 050K), §1.2 (tag 00X1).

**3.5.10.** Prove the recognition of Eilenberg–MacLane spaces among `n`-groupoids (Kerodon, Prop. 3.5.5.17,
tag 0542). For a Kan complex `X` and `n ≥ 0` the following are equivalent: (1) `X` is isomorphic to `K(G, n)`
for a set `G` (`n = 0`), a group `G` (`n = 1`) or an abelian group `G` (`n ≥ 2`); (2) `X` is an `n`-groupoid with
exactly one `m`-simplex for every `m < n`. In (2) ⇒ (1) the group is `G = π_n(X, x)` for the unique vertex `x`
when `n ≥ 1`. The route: `n = 0` is §3.5.2 and `n = 1` is §3.5.3 for a groupoid with one object; for `n ≥ 2`,
(1) ⇒ (2) is §3.5.4, and for (2) ⇒ (1) the assignment `σ ↦ [σ]` is a bijection from the `n`-simplices of `X` to
`G` by §3.5.6, giving an isomorphism of `n`-skeleta `sk_n(X) ≅ sk_n(K(G, n))`; by the description of the group
law of `π_n` (Kerodon, Thm 3.2.2.10, tag 00VU) a morphism `∂Δ[n+1] → sk_n(X)` extends to an `(n + 1)`-simplex of
`X` exactly when its image extends in `K(G, n)`; by §3.4.2 the isomorphism of skeleta extends to a morphism
`X → K(G, n)` exhibiting a weak `n`-coskeleton, which is an isomorphism by §3.4.6 since `X` is weakly
`n`-coskeletal.

*Needs:* §3.5.2, §3.5.3, §3.5.4, §3.5.5, §3.5.6, §3.4.2, §3.4.4, §3.4.6; ModelCategoryTheory, Part KanQuillen
§5.3.1; Tau Ceti `SSet.KanComplex.π` (the group structure on `π_n`; Kerodon, Thm 3.2.2.10, tag 00VU).

### 3.6 Higher fundamental groupoids

**3.6.1.** Define the notion of a morphism exhibiting a fundamental `n`-groupoid (Kerodon, Def. 3.5.6.1,
tag 0544). Let `X` be a Kan complex and `n ≥ 0`. A morphism of Kan complexes `f : X → Y` exhibits `Y` as a
fundamental `n`-groupoid of `X` if: (a) `Y` is an `n`-groupoid; (b) `f` is bijective on `m`-simplices for
`m < n`; (c) `f` is surjective on `n`-simplices; (d) two `n`-simplices `σ`, `σ'` of `X` with `f(σ) = f(σ')` are
homotopic relative to `∂Δ[n]`. API:
- such an `f` is a Kan fibration and is surjective on simplices of every dimension (Kerodon, Remark 3.5.6.2,
  tag 0545), by §3.5.8 for `n > 0` and §3.5.2 for `n = 0`;
- conversely to (d), `n`-simplices of `X` homotopic relative to `∂Δ[n]` have the same image, by §3.5.6;
- for an `n`-groupoid `X`, the identity exhibits `X` as a fundamental `n`-groupoid of itself (Kerodon,
  Example 3.5.6.4, tag 0547).

*Needs:* §3.5.1, §3.5.2, §3.5.6, §3.5.8; Mathlib `SSet.RelativeMorphism.Homotopy`.

**3.6.2.** Prove the universal property of fundamental `n`-groupoids (Kerodon, Prop. 3.5.6.5, tag 0548). If
`f : X → Y` exhibits `Y` as a fundamental `n`-groupoid of `X`, then for every `n`-groupoid `Z` precomposition
with `f` is an isomorphism of simplicial sets `Fun(Y, Z) → Fun(X, Z)`. Consequently a fundamental `n`-groupoid of
`X` is unique up to unique isomorphism under `X`. The route: by §3.5.7 it suffices to show that
`Hom(Y, Z) → Hom(X, Z)` is bijective; a morphism `h : X → Z` descends uniquely to `sk_n(Y)` because simplices of
`X` of dimension `≤ n` with the same image in `Y` have the same image in `Z` (§3.5.6), and the result extends
uniquely to `Y` by §3.4.2, since `Z` is weakly `n`-coskeletal (§3.5.5) and every `(n + 1)`-simplex of `Y` lifts
to `X`.

*Needs:* §3.6.1, §3.5.5, §3.5.6, §3.5.7, §3.4.2.

**3.6.3.** Construct the fundamental `n`-groupoid `π_{≤n}(X)` of a Kan complex `X`, for `n ≥ 0` (Kerodon,
Construction 3.5.6.10, tag 054D; Notation 3.5.6.6, tag 0549). By §3.4.5 an `m`-simplex of `cosk°_n(X)` is a
morphism `σ : sk_n(Δ[m]) → X` which extends to `sk_{n+1}(Δ[m])`. Write `σ ∼_m σ'` if `σ` and `σ'` are homotopic
relative to `sk_{n−1}(Δ[m])`. The relations `∼_m` are equivalence relations compatible with the simplicial
operators, and `π_{≤n}(X)` is the quotient simplicial set, with `m`-simplices `cosk°_n(X)_m / ∼_m`; it comes
with an epimorphism `q : cosk°_n(X) → π_{≤n}(X)` and the comparison map `v : X → cosk°_n(X) → π_{≤n}(X)`. API:
- `∼_m` is equality for `m < n`, so `v` is bijective on simplices of dimension `< n` and surjective on
  `n`-simplices, and two `n`-simplices of `X` have the same image under `v` if and only if they are homotopic
  relative to `∂Δ[n]` (Kerodon, Remark 3.5.6.11, tag 054E);
- `X ↦ π_{≤n}(X)` is a functor from Kan complexes to simplicial sets, and `q`, `v` are natural.

*Needs:* §3.4.5; Mathlib `SSet.RelativeMorphism.Homotopy`; §1.2 (tag 00V9).

**3.6.4.** Prove the description of morphisms into `π_{≤n}(X)` (Kerodon, Prop. 3.5.6.12, tag 054F; Remark 3.5.6.13,
tag 054G). Let `X` be a Kan complex, `n ≥ 0` and `A` a simplicial set. Then composition with `q` is a surjection
`θ : Hom(A, cosk°_n(X)) → Hom(A, π_{≤n}(X))`; and if `f₀, f₁ : A → cosk°_n(X)` correspond to
`u₀, u₁ : sk_n(A) → X`, then `θ(f₀) = θ(f₁)` if and only if `u₀` and `u₁` are homotopic relative to
`sk_{n−1}(A)`. Thus `Hom(A, π_{≤n}(X))` is the set of morphisms `sk_n(A) → X` extending to `sk_{n+1}(A)`,
modulo homotopy relative to `sk_{n−1}(A)`. The route: lift a morphism `g : A → π_{≤n}(X)` on `sk_n(A)` cell by
cell to `u : sk_n(A) → X`; `u` extends over each `(n + 1)`-simplex of `A` because its boundary is homotopic,
relative to the `(n − 1)`-skeleton, to a nullhomotopic map, and a morphism `∂Δ[n+1] → X` extends if and only if
it is nullhomotopic (Kerodon, Variant 3.2.4.12, tag 050W). The second claim is checked on nondegenerate
`n`-simplices of `A`.

*Needs:* §3.6.3, §3.4.5; §1.2 (tag 050W).

**3.6.5.** Prove that `q : cosk°_n(X) → π_{≤n}(X)` and the composite `cosk_{n+1}(X) → π_{≤n}(X)` are trivial Kan
fibrations, for every Kan complex `X` and `n ≥ 0` (Kerodon, Cor. 3.5.6.14, tag 054H; Cor. 3.5.6.15, tag 054K).
The route: for a lifting problem against `∂Δ[m] ⊆ Δ[m]`, lift the `m`-simplex arbitrarily; for `m ≤ n` it has
the given boundary; for `m > n` it suffices to extend the given boundary `∂Δ[m] → cosk°_n(X)` to an `m`-simplex,
which is automatic for `m ≥ n + 2` and for `m = n + 1` holds because the corresponding map `∂Δ[n+1] → X` is
homotopic relative to `sk_{n−1}` to a nullhomotopic map (§3.6.4). The second claim follows with §3.4.7.

*Needs:* §3.6.4, §3.4.7.

**3.6.6.** Prove that `π_{≤n}(X)` is an `n`-groupoid for every Kan complex `X` and `n ≥ 0` (Kerodon, Cor. 3.5.6.16,
tag 054L). The route: it is a Kan complex as the target of the surjective trivial Kan fibration of §3.6.5 with
Kan source (§3.3.7). For `m`-simplices `σ`, `τ`, `m > n`, agreeing on `Λ[m, i]`, choose representatives
`sk_n(Δ[m]) → X` and, by §3.6.4, a homotopy between their restrictions to `sk_n(Λ[m, i])` relative to
`sk_{n−1}`; for `m ≥ n + 2` this is a homotopy between the representatives, and for `m = n + 1` extend the
representatives to `Δ[n+1]` and the homotopy along the trivial Kan fibration
`Fun(Δ[m], X) → Fun(Λ[m, i], X)`.

*Needs:* §3.6.4, §3.6.5, §3.3.7, §3.5.1; §1.1 (tag 00UT).

**3.6.7.** Prove the existence theorem: for every Kan complex `X` and `n ≥ 0`, the comparison map
`v : X → π_{≤n}(X)` exhibits `π_{≤n}(X)` as a fundamental `n`-groupoid of `X` (Kerodon, Thm 3.5.6.17, tag 054M).
Consequently `π_{≤n}` is left adjoint to the inclusion of the full subcategory of `n`-groupoids into the category
of Kan complexes, with unit `v`, and `v` is an isomorphism if and only if `X` is an `n`-groupoid. The route:
conditions (b), (c), (d) of §3.6.1 are the first API clause of §3.6.3, and (a) is §3.6.6; the adjunction is
§3.6.2.

*Needs:* §3.6.1, §3.6.2, §3.6.3, §3.6.6.

**3.6.8.** Prove the identification of the fundamental `n`-groupoid in low degrees (Kerodon, Example 3.5.6.3,
tag 0546; Warning 3.5.6.7, tag 054A; Example 3.5.6.8, tag 054B). For a Kan complex `X`: the map
`SSet.toπ₀ X : X → (Functor.const SimplexCategoryᵒᵖ).obj (π₀ X)` exhibits the constant simplicial set on `π₀ X`
as a fundamental 0-groupoid of `X`, so `π_{≤0}(X) ≅ π₀ X`; and the tautological map from `X` to the nerve of
`SSet.FundamentalGroupoid X` exhibits that nerve as a fundamental 1-groupoid of `X`, so `π_{≤1}(X)` is
isomorphic to the nerve of the fundamental groupoid. The route: verify (a)–(d) of §3.6.1 using §3.5.2 and
§3.5.3, the tautological map being bijective on vertices, surjective on edges, and identifying two edges exactly
when they are homotopic relative to `∂Δ[1]`; then apply §3.6.2 and §3.6.7.

*Needs:* §3.6.1, §3.6.2, §3.6.7, §3.5.2, §3.5.3; Tau Ceti `SSet.toπ₀`; Mathlib `SSet.FundamentalGroupoid`,
`SSet.FundamentalGroupoid.homMk_surjective`,
`SSet.FundamentalGroupoid.homMk_eq_iff_nonempty_homotopyL`.

### 3.7 Truncated Kan complexes

ModelCategoryTheory, Part KanQuillen §5.1.1 calls a Kan complex `n`-truncated, for `n ≥ 0`, when `π_m(X, x)` is
trivial for all `m > n` and all vertices `x`, `(−1)`-truncated when it is empty or weakly contractible, and
`n`-truncated for `n ≤ −2` when it is weakly contractible. Kerodon's definition is a filling condition, defined for
every integer `n`; it is the definition of this layer, and §3.7.3 proves that the two agree for `n ≥ −1`; for
`n ≤ −2` both mean weakly contractible (Kerodon, Example 3.5.7.3, tag 054R). The characterization of the Kan complexes homotopy equivalent to `K(G, n)` as
the `n`-connective `n`-truncated ones (Kerodon, Prop. 3.5.0.1, tag 0514; Cor. 3.5.7.19, tag 0556) is Part
KanQuillen §5.3.5.

**3.7.1.** Define `n`-truncated Kan complexes (Kerodon, Def. 3.5.7.1, tag 054P). For an integer `n`, a Kan complex
`X` is `n`-truncated if for every integer `m ≥ max(n + 2, 0)` every morphism `∂Δ[m] → X` extends to `Δ[m]`. API:
- monotonicity: an `n`-truncated Kan complex is `m`-truncated for `m ≥ n`;
- an `(n + 1)`-coskeletal Kan complex is `n`-truncated; for `n ≥ 0`, an `n`-groupoid is `n`-truncated, by §3.5.5
  (Kerodon, Example 3.5.7.2, tag 054Q);
- for `n ≤ −2`, `X` is `n`-truncated if and only if it is contractible (Kerodon, Example 3.5.7.3, tag 054R); `X`
  is `(−1)`-truncated if and only if it is empty or contractible (Kerodon, Example 3.5.7.4, tag 054S);
- `n`-truncated Kan complexes are closed under products and filtered colimits (Kerodon, Remark 3.5.7.6,
  tag 054U);
- for `n ≥ 0`, `X` is `n`-truncated if and only if each connected component of `X` is (Kerodon, Remark 3.5.7.13,
  tag 054Z).

*Needs:* Mathlib `SSet.KanComplex`, `SSet.boundary`; §3.3.1, §3.5.5; Tau Ceti
`SSet.rlp_monomorphisms_iff` (trivial Kan fibrations by boundary lifting) for the contractible case.

**3.7.2.** Prove that truncatedness passes to homotopy retracts (Kerodon, Prop. 3.5.7.7, tag 06QJ; Cor. 3.5.7.8,
tag 0550). Let `i : Y → X` be a morphism of Kan complexes admitting a left homotopy inverse `r : X → Y`, that is
`r ∘ i` is homotopic to `id_Y`. If `X` is `n`-truncated, then `Y` is `n`-truncated. Consequently homotopy
equivalent Kan complexes are `n`-truncated simultaneously. The route: a morphism `σ₀ : ∂Δ[m] → Y` extends if and
only if it is nullhomotopic (Kerodon, Variant 3.2.4.12, tag 050W); `σ₀` is homotopic to `r ∘ (i ∘ σ₀)` and
`i ∘ σ₀` extends in `X`.

*Needs:* §3.7.1; §1.2 (tag 050W).

**3.7.3.** Prove the comparison with homotopy groups (Kerodon, Prop. 3.5.7.9, tag 054V; Remark 3.5.7.10, tag 054W;
Remark 3.5.7.11, tag 054X). For a Kan complex `X` and `n ≥ 0`, `X` is `n`-truncated in the sense of §3.7.1 if and
only if `π_m(X, x)` is a singleton for every `m > n` and every vertex `x`; that is, if and only if it is
`n`-truncated in the sense of ModelCategoryTheory, Part KanQuillen §5.1.1. It suffices to test one vertex in each
connected component. For `n = −1`: `X` is `(−1)`-truncated if and only if `π_m(X, x)` is a singleton for every
`m ≥ 0` and every vertex `x`. The route: for `m ≥ 1`, every morphism `∂Δ[m] → X` extends if and only if
`π_{m−1}(X, x)` is a singleton for all `x` (Kerodon, Lemma 3.2.4.13, tag 050X).

*Needs:* §3.7.1; ModelCategoryTheory, Part KanQuillen §5.1.1, §3.1.2 (change of base point); Part
InfinityCategoryFoundations §1.2 (tag 050X); Tau Ceti `SSet.KanComplex.π`.

**3.7.4.** Prove the characterizations of 0-truncated Kan complexes (Kerodon, Example 3.5.7.5, tag 054T). For a Kan
complex `X` the following are equivalent: (1) `X` is 0-truncated; (2) every connected component of `X` is
contractible; (3) `SSet.toπ₀ X : X → π₀ X` is a trivial Kan fibration; (4) `SSet.toπ₀ X` is a homotopy
equivalence; (5) `X` is homotopy equivalent to a discrete simplicial set. The route: (1) ⇔ (2) by the component
clause of §3.7.1 and the case `n ≤ −2`; (2) ⇒ (3) by boundary lifting; (5) ⇒ (1) by §3.7.2.

*Needs:* §3.7.1, §3.7.2; Tau Ceti `SSet.toπ₀`, `SSet.kanComplex_const`.

**3.7.5.** Prove Whitehead's theorem for truncated Kan complexes (Kerodon, Cor. 3.5.7.14, tag 0551). Let `n` be an
integer and `f : X → Y` a morphism of `n`-truncated Kan complexes. Then `f` is a homotopy equivalence if and only
if it is `(n + 1)`-connective. The route: for `n ≤ −2` both are contractible; for `n ≥ −1` combine §3.7.3, §3.1.1
and Whitehead's theorem (Kerodon, Thm 3.2.7.1, tag 00WV).

*Needs:* §3.7.3, §3.1.1; ModelCategoryTheory, Part KanQuillen §3.2.3 (Whitehead's theorem; tag 00WV).

**3.7.6.** Prove that `cosk_n` inverts `n`-connective morphisms of Kan complexes (Kerodon, Cor. 3.5.7.15,
tag 0552): if `f : X → Y` is an `n`-connective morphism of Kan complexes, then `cosk_n(f)` is a homotopy
equivalence. The route: the units are `n`-connective (§3.3.4), so `cosk_n(f)` is `n`-connective by §3.1.8;
`cosk_n(X)` and `cosk_n(Y)` are `(n − 1)`-truncated Kan complexes (§3.3.7, §3.7.1); apply §3.7.5.

*Needs:* §3.3.4, §3.3.7, §3.1.8, §3.7.1, §3.7.5.

**3.7.7.** Prove the coskeletal characterization of truncatedness (Kerodon, Prop. 3.5.7.16, tag 0553). For a Kan
complex `X` and an integer `n` the following are equivalent: (1) `X` is `n`-truncated; (2) `X` is homotopy
equivalent to an `n`-truncated Kan complex; (3) `X` is homotopy equivalent to an `(n + 1)`-coskeletal Kan
complex; (4) the unit `X → cosk_{n+1}(X)` is a homotopy equivalence. The route: (4) ⇒ (3) ⇒ (2) ⇒ (1) by §3.3.7,
§3.7.1, §3.7.2; (1) ⇒ (4) by §3.7.5, the unit being `(n + 1)`-connective.

*Needs:* §3.7.1, §3.7.2, §3.7.5, §3.3.4, §3.3.7.

**3.7.8.** Prove the groupoid characterization of truncatedness (Kerodon, Variant 3.5.7.17, tag 0554;
Example 3.5.7.18, tag 0555). For a Kan complex `X` and `n ≥ 0` the following are equivalent: (1) `X` is
`n`-truncated; (2) there is a homotopy equivalence `X → Y` with `Y` an `n`-groupoid; (3) `v : X → π_{≤n}(X)` is
a homotopy equivalence. In particular `X` is 1-truncated if and only if it is homotopy equivalent to the nerve
of a groupoid, if and only if `X → N(SSet.FundamentalGroupoid X)` is a homotopy equivalence. The route:
(3) ⇒ (2) ⇒ (1) by §3.6.6, §3.7.1, §3.7.2; (1) ⇒ (3) because `v` is the composite of the unit
`X → cosk_{n+1}(X)` with the trivial Kan fibration of §3.6.5, and §3.7.7.

*Needs:* §3.7.7, §3.6.5, §3.6.6, §3.6.8.

**3.7.9.** Define `n`-truncations (Kerodon, Def. 3.5.7.20, tag 0557). For an integer `n`, a morphism of Kan
complexes `f : X → Y` exhibits `Y` as an `n`-truncation of `X` if `Y` is `n`-truncated and `f` is
`(n + 1)`-connective. API:
- for `n ≥ 0`: `f` exhibits `Y` as an `n`-truncation of `X` if and only if `π₀(f)` is bijective, `π_m(f)` is
  bijective at every vertex of `X` for `0 < m ≤ n`, and `π_m(Y, y)` is trivial for `m > n` and every `y`
  (Kerodon, Remark 3.5.7.21, tag 0558);
- the condition depends only on the homotopy class of `f` (Kerodon, Remark 3.5.7.22, tag 0559), and is invariant
  under composition with a homotopy equivalence `Y → Z` (Kerodon, Remark 3.5.7.23, tag 055A);
- `f` exhibits `Y` as a `(−1)`-truncation of `X` if and only if either `X` and `Y` are empty, or `X` is nonempty
  and `Y` is contractible (Kerodon, Example 3.5.7.27, tag 055E); for `n ≤ −2`, if and only if `Y` is
  contractible (Kerodon, Example 3.5.7.28, tag 055F);
- `X → Δ[0]` exhibits `Δ[0]` as an `n`-truncation of `X` if and only if `X` is `(n + 1)`-connective (Kerodon,
  Example 3.5.7.29, tag 055G).

*Needs:* §3.7.1, §3.7.2, §3.7.3, §3.1.1, §3.1.2, §3.1.8.

**3.7.10.** Prove that the three coskeletal constructions are `n`-truncations (Kerodon, Examples 3.5.7.24–3.5.7.26,
tags 055B, 055C, 055D). For a Kan complex `X` and an integer `n`: the unit `X → cosk_{n+1}(X)` exhibits
`cosk_{n+1}(X)` as an `n`-truncation of `X`; the map `X → cosk°_n(X)` exhibits `cosk°_n(X)` as an `n`-truncation
of `X`; and, for `n ≥ 0`, `v : X → π_{≤n}(X)` exhibits `π_{≤n}(X)` as an `n`-truncation of `X`. The route:
`cosk_{n+1}(X)` is an `(n + 1)`-coskeletal Kan complex and the unit is `(n + 1)`-connective (§3.3.4, §3.3.7);
the other two follow by composing with the trivial Kan fibrations of §3.4.7 and §3.6.5 and the invariance clause
of §3.7.9. By §3.4.10 the second statement, for `n ≥ 0`, contains the statement of ModelCategoryTheory, Part
KanQuillen §5.1.2 that `X(n)` is `n`-truncated and that `X → X(n)` induces isomorphisms on `π_m` for `m ≤ n`.

*Needs:* §3.7.9, §3.3.4, §3.3.7, §3.4.7, §3.4.10, §3.6.5.

**3.7.11.** Prove the universal property of `n`-truncations (Kerodon, Prop. 3.5.7.30, tag 055H). Let `n` be an
integer and `f : X → Y` a morphism of Kan complexes with `Y` `n`-truncated. The following are equivalent: (1) `f`
exhibits `Y` as an `n`-truncation of `X`; (2) for every `n`-truncated Kan complex `Z`, precomposition with `f` is
a homotopy equivalence `Fun(Y, Z) → Fun(X, Z)`; (3) for every `n`-truncated Kan complex `Z`, precomposition with
`f` is a bijection `π₀ Fun(Y, Z) → π₀ Fun(X, Z)`. The route: (1) ⇒ (2): by §3.7.7 assume `Z` is
`(n + 1)`-coskeletal; by §3.3.5 the map is identified with precomposition with `cosk_{n+1}(f)`, a homotopy
equivalence by §3.7.6. (3) ⇒ (1): compare `f` with the unit `u : X → cosk_{n+1}(X)` of §3.7.10; (3) gives
`g : Y → cosk_{n+1}(X)` with `g ∘ f` homotopic to `u`, and `g` is an isomorphism in the homotopy category by the
Yoneda lemma on `n`-truncated objects; conclude by the invariance clauses of §3.7.9.

*Needs:* §3.7.6, §3.7.7, §3.7.9, §3.7.10, §3.3.5.

**3.7.12.** Prove that `n`-truncated Kan complexes form a reflective subcategory of the homotopy category
(Kerodon, Cor. 3.5.7.31, tag 055J). Let `hKan` be the homotopy category of Kan complexes (Kerodon,
Construction 3.1.5.10, tag 00TY) and `hKan_{≤n}` its full subcategory on the `n`-truncated Kan complexes. Then
the inclusion `hKan_{≤n} → hKan` has a left adjoint, given on objects by `X ↦ cosk_{n+1}(X)`, with unit the
homotopy class of the unit of `cosk_{n+1}`. The route: §3.7.10 and §3.7.11 (3).

*Needs:* §3.7.10, §3.7.11; §1.1 (tag 00TY).

### 3.8 The Postnikov tower of a Kan complex

A tower is a functor `Y : ℕᵒᵖ ⥤ SSet`, written `⋯ → Y(2) → Y(1) → Y(0)`.

**3.8.1.** Define Postnikov towers (Kerodon, Def. 3.5.8.1, tag 055L). Let `X` be a Kan complex and `Y` a tower of
Kan complexes. A morphism `u : X → lim_n Y(n)`, equivalently a compatible family `u_n : X → Y(n)`, exhibits `Y`
as a Postnikov tower of `X` if for every `n ≥ 0` the morphism `u_n` exhibits `Y(n)` as an `n`-truncation of `X`
(§3.7.9). API: the condition is invariant under replacing `Y` by a levelwise homotopy equivalent tower under `X`;
each transition map `Y(n + 1) → Y(n)` is `(n + 1)`-connective and exhibits `Y(n)` as an `n`-truncation of
`Y(n + 1)` (§3.1.8); for a vertex `x`, `π_m(X, x) → π_m(Y(n), u_n(x))` is bijective for `m ≤ n`.

*Needs:* §3.7.9, §3.1.8.

**3.8.2.** Construct the canonical Postnikov tower (Kerodon, Example 3.5.8.2, tag 055M). For a Kan complex `X`,
since `π_{≤n}(X)` is an `(n + 1)`-groupoid, §3.6.2 gives a unique morphism `r_n : π_{≤n+1}(X) → π_{≤n}(X)` with
`r_n ∘ v_{n+1} = v_n`; these form a tower `⋯ → π_{≤2}(X) → π_{≤1}(X) → π_{≤0}(X)`, functorial in `X`. Prove that
the induced map `X → lim_n π_{≤n}(X)` is an isomorphism of simplicial sets and exhibits the tower as a Postnikov
tower of `X`. The route: `v_n` is bijective on `m`-simplices for `m < n`, and limits of simplicial sets are
computed degreewise; the second claim is §3.7.10.

*Needs:* §3.6.2, §3.6.3, §3.6.7, §3.7.10, §3.8.1.

**3.8.3.** Construct the coskeletal tower and the weakly coskeletal tower and compare the three towers (Kerodon,
Example 3.5.8.4, tag 055P; Example 3.5.8.5, tag 055Q; Remark 3.5.8.6, tag 055R). For a Kan complex `X`: the
transition maps of §3.3.4 form the coskeletal tower `⋯ → cosk_3(X) → cosk_2(X) → cosk_1(X)`, indexed so that its
`n`-th term is `cosk_{n+1}(X)`; the induced maps `cosk°_{n+1}(X) → cosk°_n(X)` form the weakly coskeletal tower
`⋯ → cosk°_2(X) → cosk°_1(X) → cosk°_0(X)`. Prove that `X → lim_n cosk_{n+1}(X)` and `X → lim_n cosk°_n(X)` are
isomorphisms and exhibit these towers as Postnikov towers of `X`; that the maps `cosk_{n+1}(X) → cosk°_n(X)` of
§3.4.7 and `cosk°_n(X) → π_{≤n}(X)` of §3.6.5 are morphisms of towers under `X` which are levelwise trivial Kan
fibrations; and that, by §3.4.10, the weakly coskeletal tower is the tower of Postnikov sections
`⋯ → X(2) → X(1) → X(0)` of ModelCategoryTheory, Part KanQuillen §5.2.1. The route: the units are bijective on
simplices of dimension `≤ n`; §3.7.10; compatibility of the comparison maps follows from the uniqueness clauses
of §3.3.5, §3.4.6 and §3.6.2.

*Needs:* §3.3.4, §3.3.5, §3.4.5, §3.4.6, §3.4.7, §3.4.10, §3.6.2, §3.6.5, §3.7.10, §3.8.1, §3.8.2;
ModelCategoryTheory, Part KanQuillen §5.1.2, §5.2.1.

**3.8.4.** Prove uniqueness of Postnikov towers (Kerodon, Remark 3.5.8.3, tag 055N). Let `u : X → lim_n Y(n)`
exhibit `Y` as a Postnikov tower of the Kan complex `X`. Then there is a diagram of towers
`{π_{≤n}(X)} → {π_{≤n}(Y(n))} ← {Y(n)}`, with maps `π_{≤n}(u_n)` and `v : Y(n) → π_{≤n}(Y(n))`, in which every
map is a homotopy equivalence; the transition maps of the middle tower are the composites
`π_{≤n+1}(Y(n + 1)) → π_{≤n}(Y(n + 1)) → π_{≤n}(Y(n))`. The route: `cosk_{n+1}(u_n)` is a homotopy equivalence by
§3.7.6, hence so is `π_{≤n}(u_n)` by the natural trivial Kan fibrations of §3.6.5; `v` is a homotopy equivalence
by §3.7.8.

*Needs:* §3.7.6, §3.7.8, §3.6.5, §3.8.1, §3.8.2.

**3.8.5.** Prove the structure of the comparison between the fundamental `n`-groupoid and the weak
`(n − 1)`-coskeleton (Kerodon, Prop. 3.5.8.7, tag 055T; Remark 3.5.8.8, tag 055U). Let `X` be a Kan complex and
`n ≥ 0`. Then: (1) the map `X → cosk°_{n−1}(X)` factors uniquely as `X → π_{≤n}(X) → cosk°_{n−1}(X)`, with second
map `f_n`; (2) `f_n` exhibits `cosk°_{n−1}(X)` as a weak `(n − 1)`-coskeleton of `π_{≤n}(X)`; (3) `f_n` is a Kan
fibration; (4) for every vertex `x` of `X`, the fiber of `f_n` over the image of `x` is isomorphic to
`K(G, n)` with `G = π_n(X, x)` (the set `π₀ X` for `n = 0`). The maps `f_n` are compatible with the transition
maps of the canonical and the weakly coskeletal towers. The route: (1) by §3.6.2, as `cosk°_{n−1}(X)` is an
`n`-groupoid (§3.5.5, §3.4.7); (2) by counting simplices; (3) by (2) and §3.4.9 applied to `π_{≤n}(X)`; (4) the
fiber is an `n`-groupoid with one simplex in each dimension `< n`, hence a `K(G, n)` by §3.5.10, and
`G ≅ π_n(π_{≤n}(X), x) ≅ π_n(X, x)` by the long exact sequence and §3.7.10.

*Needs:* §3.6.2, §3.5.5, §3.5.10, §3.4.6, §3.4.7, §3.4.9, §3.7.10; ModelCategoryTheory, Part KanQuillen §3.1.5 with
Tau Ceti `HomotopySequence` (the long exact sequence; tag 00WM).

**3.8.6.** Prove that the canonical Postnikov tower is a tower of Kan fibrations with Eilenberg–MacLane fibers
(Kerodon, Cor. 3.5.8.9, tag 055V). For a Kan complex `X` and `n > 0`, the transition map
`π_{≤n}(X) → π_{≤n−1}(X)` is a Kan fibration, and for every vertex `x` the inclusion of the fiber of `f_n` gives
a homotopy equivalence `K(π_n(X, x), n) → {x} ×_{π_{≤n−1}(X)} π_{≤n}(X)`. The route: the transition map is the
composite of `f_n` (§3.8.5) with the trivial Kan fibration `cosk°_{n−1}(X) → π_{≤n−1}(X)` (§3.6.5); the fiber
of the latter over `x` is contractible, and the pullback of `f_n` along a homotopy equivalence of bases is a
homotopy equivalence (Kerodon, Cor. 3.4.1.5, tag 010Q).

*Needs:* §3.8.5, §3.6.5; Part InfinityCategoryFoundations §2.1 (tag 010Q).

**3.8.7.** Prove that the weakly coskeletal tower is a tower of Kan fibrations whose fibers are homotopy
equivalent to Eilenberg–MacLane spaces (Kerodon, Variant 3.5.8.10, tag 055W). For a Kan complex `X` and `n > 0`,
the map `cosk°_n(X) → cosk°_{n−1}(X)` is a Kan fibration and its fiber over the image of a vertex `x` is homotopy
equivalent to `K(π_n(X, x), n)`. The route: the map is the composite of the trivial Kan fibration
`cosk°_n(X) → π_{≤n}(X)` with `f_n`; alternatively, by §3.4.10, this is ModelCategoryTheory, Part KanQuillen
§5.2.1, §5.3.6.

*Needs:* §3.8.5, §3.6.5, §3.4.10; ModelCategoryTheory, Part KanQuillen §5.2.1, §5.3.6.

### 3.9 Truncated morphisms

The relative form of §3.7. Homotopy fiber products `X₀ ×ʰ_X X₁` and homotopy pullback squares are those of Part
InfinityCategoryFoundations §2.1 (tags 010B, 010L); `n`-connective morphisms of simplicial sets are those of
§3.1 (ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2).

**3.9.1.** Define `n`-truncated morphisms of Kan complexes (Kerodon, Def. 3.5.9.1, tag 055Z). Let `f : X → Y`
be a morphism of Kan complexes and `n` an integer. For `n ≥ −1`, `f` is `n`-truncated if for every vertex `x`
of `X` the map `π_m(X, x) → π_m(Y, f(x))` is injective for `m = n + 1` and bijective for `m > n + 1`. For
`n ≤ −2`, `f` is `n`-truncated if it is `(−1)`-truncated and `π₀(f)` is surjective. API: for `n ≤ −2`, `f` is
`n`-truncated if and only if it is a homotopy equivalence (Kerodon, Ex. 3.5.9.2, tag 0560); `f` is
`(−1)`-truncated if and only if it induces a homotopy equivalence from `X` to a summand of `Y` (Kerodon,
Ex. 3.5.9.3, tag 0561); `X` is `n`-truncated (§3.7.1) if and only if `X → Δ[0]` is `n`-truncated (Kerodon,
Ex. 3.5.9.4, tag 0562; §3.7.3); the property depends only on the homotopy class of `f` (Kerodon, Rem. 3.5.9.5,
tag 0563), is monotone in `n` (Kerodon, Rem. 3.5.9.6, tag 0564), is invariant under passage to opposites
(Kerodon, Rem. 3.5.9.7, tag 0565) and under composition with homotopy equivalences on either side. The
definition is extended to morphisms of arbitrary simplicial sets by applying it to `Ex^∞(f)`; all statements
below are for Kan complexes.

*Needs:* `SSet.KanComplex.π`, `π.mapHom`; §3.7.1, §3.7.3; §1.2 (tags 00WV, 04GF); §1.3 (tag 00ZB).

**3.9.2.** Prove the fiberwise criterion for truncated Kan fibrations (Kerodon, Prop. 3.5.9.8, tag 0566;
Variant 3.5.9.10, tag 0568). Let `f : X → Y` be a Kan fibration between Kan complexes and `n` an integer. Then
`f` is `n`-truncated if and only if every fiber `X_y` is an `n`-truncated Kan complex; it suffices to test one
vertex `y` in each connected component of `Y` (Kerodon, Rem. 3.5.9.9, tag 0567; §1.3, tag 0512). More
generally, for Kan fibrations `X → Z`, `Y → Z` of Kan complexes and a map `f : X → Y` over `Z`, `f` is
`n`-truncated if and only if every `f_z : X_z → Y_z` is. The route: the long exact sequence of `f` and §3.7.3;
for the variant, factor `f` as an anodyne map followed by a Kan fibration (§1.1, tag 00UV) and observe that
the fibers of `f` and of the `f_z` are the same Kan complexes.

*Needs:* §3.9.1, §3.7.3; §1.1 (tag 00UV), §1.3 (tag 0512); ModelCategoryTheory, Part KanQuillen §3.1.5 with Tau
Ceti `HomotopySequence` (tag 00WM).

**3.9.3.** Prove that truncated morphisms are stable under homotopy pullback (Kerodon, Cor. 3.5.9.11,
tag 0569; Cor. 3.5.9.12, tag 056B). Let a homotopy pullback square of Kan complexes be given with vertical maps
`f : X → Y` and `f' : X' → Y'` and bottom map `g : Y → Y'`. If `f'` is `n`-truncated then `f` is `n`-truncated;
the converse holds if `π₀(g)` is surjective. Consequently, for a morphism `f : X → Y` of Kan complexes the
following are equivalent: (1) `f` is `n`-truncated; (2) for every morphism of Kan complexes `Y' → Y` the
projection `Y' ×ʰ_Y X → Y'` is `n`-truncated; (3) for every vertex `y` of `Y` the homotopy fiber `{y} ×ʰ_Y X` is
an `n`-truncated Kan complex. The route: reduce to Kan fibrations; the maps of fibers are homotopy
equivalences (§2.1, tag 010S), truncatedness of Kan complexes is homotopy invariant (§3.7.2), then §3.9.2.

*Needs:* §3.9.2, §3.7.2; §2.1 (tags 010L, 010S).

**3.9.4.** Prove the two-out-of-three properties for truncatedness of a morphism, its source and its target
(Kerodon, Prop. 3.5.9.13, tag 056C; Cor. 3.5.9.14, tag 06QK). Let `f : X → Y` be a morphism of Kan complexes
and `n` an integer. (a) If `Y` and `f` are `n`-truncated, so is `X`. (b) If `X` is `n`-truncated and `Y` is
`(n + 1)`-truncated, then `f` is `n`-truncated. (c) If `X` is `n`-truncated, `f` is `(n − 1)`-truncated and
`π₀(f)` is surjective, then `Y` is `n`-truncated. (d) In a homotopy pullback square of Kan complexes with
vertices `X`, `X'`, `Y`, `Y'` (maps `X → X'`, `X → Y`, `X' → Y'`, `Y → Y'`), if `X'` and `Y` are `n`-truncated
and `Y'` is `(n + 1)`-truncated, then `X` is `n`-truncated. The route: (a)–(c) degree by degree from §3.7.3;
(d) from (b), §3.9.3 and (a).

*Needs:* §3.9.1, §3.9.3, §3.7.3.

**3.9.5.** Prove transitivity of truncated morphisms (Kerodon, Cor. 3.5.9.15, tag 056D). Let `f : X → Y` and
`g : Y → Z` be morphisms of Kan complexes. (a) If `f` and `g` are `n`-truncated, so is `g ∘ f`. (b) If `g ∘ f`
is `n`-truncated and `g` is `(n + 1)`-truncated, then `f` is `n`-truncated. (c) If `g ∘ f` is `n`-truncated,
`f` is `(n − 1)`-truncated and `π₀(f)` is surjective, then `g` is `n`-truncated. The route: reduce to Kan
fibrations and apply §3.9.4 to the maps of fibers over the vertices of `Z` (§3.9.2).

*Needs:* §3.9.2, §3.9.4.

**3.9.6.** Prove the diagonal criterion for truncated Kan complexes (Kerodon, Prop. 3.5.9.16, tag 056E). Let
`X` be a Kan complex, `n` an integer and `k ≥ 0`. If `X` is `n`-truncated, the diagonal
`δ : X → Fun(∂Δ[k], X)` is `(n − k)`-truncated; the converse holds if `k ≤ n + 2`. The route is Kerodon's
induction on `k` through the homotopy pullback squares expressing `Fun(∂Δ[k + 1], X)` by `Fun(∂Δ[k], X)` and
`Fun(Δ[k], X) ≃ X`, with §3.9.3 and §3.9.5.

*Needs:* §3.9.3, §3.9.5; `SSet.fibration_pullbackObjObjπ`.

**3.9.7.** Prove the relative diagonal criteria (Kerodon, Cor. 3.5.9.17, tag 056G; Cor. 3.5.9.18, tag 056H).
Let `f : X → Y` be a Kan fibration between Kan complexes. (a) If `f` is `n`-truncated then for every `k ≥ 0` the
relative diagonal `X → Y ×_{Fun(∂Δ[k], Y)} Fun(∂Δ[k], X)` is `(n − k)`-truncated; the converse holds if
`k ≤ n + 2` (Kerodon prints `k ≥ n + 2`; the proof, through §3.9.6 applied to the fibers, gives `k ≤ n + 2`).
(b) For `n ≥ −1`, `f` is `n`-truncated if and only if the relative diagonal `X → X ×_Y X` is
`(n − 1)`-truncated. API: for a Kan complex `X` and `n ≥ −1` the following are equivalent: `X` is
`n`-truncated; the diagonal `X → X × X` is `(n − 1)`-truncated; for all vertices `x`, `y` the path space
`{x} ×ʰ_X {y}` is `(n − 1)`-truncated (Kerodon, Ex. 3.5.9.19, tag 056J). The route: both maps are maps of Kan
fibrations over `Y`, so §3.9.2 reduces to the fibers, where the statement is §3.9.6 with `k` and with `k = 1`.

*Needs:* §3.9.2, §3.9.6.

**3.9.8.** Prove the restriction criterion (Kerodon, Variant 3.5.9.20, tag 056K). Let `f : X → Y` be a morphism
of Kan complexes, `n` an integer and `k ≥ 0`. If `f` is `n`-truncated, the map
`Fun(Δ[k], X) → Fun(Δ[k], Y) ×_{Fun(∂Δ[k], Y)} Fun(∂Δ[k], X)` is `(n − k)`-truncated; the converse holds if
`k ≤ n + 2`. The route: reduce to a Kan fibration `f`; the diagonal `X → Fun(Δ[k], X)` is a homotopy
equivalence compatible with the maps to the target, so the statement is §3.9.7 (a).

*Needs:* §3.9.7; §1.1 (tag 00UV).

**3.9.9.** Prove the characterization of truncated morphisms by boundaries of simplices (Kerodon,
Cor. 3.5.9.21, tag 056L; Cor. 3.5.9.23, tag 056N). Let `f : X → Y` be a morphism of Kan complexes and `n ≥ −2`.
The following are equivalent: (1) `f` is `n`-truncated; (2) the map
`θ : Fun(Δ[n+2], X) → Fun(Δ[n+2], Y) ×_{Fun(∂Δ[n+2], Y)} Fun(∂Δ[n+2], X)` is a homotopy equivalence; (3) the
square formed by `Fun(Δ[n+2], −)` and `Fun(∂Δ[n+2], −)` applied to `f` is a homotopy pullback square; (4) the
square with vertices `X`, `Fun(∂Δ[n+2], X)`, `Y`, `Fun(∂Δ[n+2], Y)` is a homotopy pullback square. If `f` is a
Kan fibration, `θ` is a Kan fibration and (2) says that `θ` is a trivial Kan fibration (Kerodon, Rem. 3.5.9.22,
tag 056M). In particular a Kan complex `X` is `n`-truncated if and only if `X → Fun(∂Δ[n+2], X)` is a homotopy
equivalence. The route: §3.9.8 with `k = n + 2` and the case `n ≤ −2` of §3.9.1; (2) ⇔ (3) ⇔ (4) by §2.1
(tags 010L, 032E).

*Needs:* §3.9.1, §3.9.8; §2.1 (tags 010L, 032E); §1.2 (tag 00X1).

**3.9.10.** Prove the lifting characterization of truncated Kan fibrations (Kerodon, Cor. 3.5.9.24, tag 056P).
For a Kan fibration `f : X → Y` between Kan complexes and an integer `n` the following are equivalent: (1) `f`
is `n`-truncated; (2) for every `m ≥ max(n + 2, 0)` the map
`Fun(Δ[m], X) → Fun(∂Δ[m], X) ×_{Fun(∂Δ[m], Y)} Fun(Δ[m], Y)` is a trivial Kan fibration; (3) for every such
`m`, every lifting problem of `∂Δ[m] ⊆ Δ[m]` against `f` has a solution; (4) for every simplicial set `B` and
every subcomplex `A ⊆ B` containing the `(n + 1)`-skeleton `sk_{n+1}(B)`, every lifting problem of `A ⊆ B`
against `f` has a solution. The route: (1) ⇔ (2) by §3.9.9 and monotonicity; (2) ⇒ (3) on vertices; (3) ⇒ (4)
by the skeletal filtration; (4) ⇒ (2) by adjunction, the pushout-product of `∂Δ[m] ⊆ Δ[m]` with a monomorphism
containing the `(n + 1)`-skeleton.

*Needs:* §3.9.9; `SSet.skeleton`, `SSet.relativeCellComplexOfMono`.

**3.9.11.** Prove that truncatedness passes to limits of towers of Kan fibrations (Kerodon, Cor. 3.5.9.25,
tag 06QM; Cor. 3.5.9.26, tag 06QN). Let `⋯ → X(2) → X(1) → X(0)` be a tower of Kan complexes whose transition
maps are Kan fibrations. If every transition map is `n`-truncated, then `lim X(k) → X(0)` is an `n`-truncated
Kan fibration; if every `X(k)` is `n`-truncated, then `lim X(k)` is `n`-truncated. The route: condition (3) of
§3.9.10 passes to the limit by successive lifting; the second statement is the case of the tower extended by
`X(0) → Δ[0]` with §3.9.4 (b).

*Needs:* §3.9.10, §3.9.4.

**3.9.12.** Prove that mapping into a truncated fibration along a connective morphism lowers truncatedness
(Kerodon, Prop. 3.5.9.27, tag 056Q; Cor. 3.5.9.28, tag 056R; Cor. 3.5.9.29, tag 05P3; Cor. 3.5.9.30, tag 056S;
Cor. 3.5.9.31, tag 056T). Let `f : X → Y` be an `n`-truncated Kan fibration between Kan complexes, `k` an
integer and `j : A → B` a `(k − 1)`-connective morphism of simplicial sets. Then
`Fun(B, X) → Fun(A, X) ×_{Fun(A, Y)} Fun(B, Y)` is `(n − k)`-truncated. Consequences: for an `n`-truncated Kan
complex `X`, `Fun(B, X) → Fun(A, X)` is `(n − k)`-truncated; for a `(k − 1)`-connective simplicial set `A` the
diagonal `X → Fun(A, X)` is `(n − k)`-truncated; for an `n`-truncated morphism `f` of Kan complexes and any
simplicial set `B`, `Fun(B, X) → Fun(B, Y)` is `n`-truncated; `Fun(B, X)` is `n`-truncated when `X` is. The
route is Kerodon's: factor `j` as a monomorphism bijective on simplices of dimension `< k` followed by a
trivial Kan fibration (§3.2.3), and for such a monomorphism use the skeletal filtration and §3.9.8, §3.9.5,
§3.9.11.

*Needs:* §3.9.5, §3.9.8, §3.9.11, §3.2.3; `SSet.fibration_pullbackObjObjπ`.

**3.9.13.** Prove the characterization of truncated morphisms by connective morphisms (Kerodon, Cor. 3.5.9.32,
tag 056U). For `n ≥ −2` and a morphism `f : X → Y` of Kan complexes the following are equivalent: (1) `f` is
`n`-truncated; (2) for every `(n + 1)`-connective morphism of simplicial sets `A → B` the square with vertices
`Fun(B, X)`, `Fun(A, X)`, `Fun(B, Y)`, `Fun(A, Y)` is a homotopy pullback square; (3) the square with vertices
`X`, `Fun(∂Δ[n+2], X)`, `Y`, `Fun(∂Δ[n+2], Y)` is a homotopy pullback square. The route: (1) ⇒ (2) by §3.9.12
with `k = n + 2` and §3.9.1 for index `≤ −2`; (2) ⇒ (3) because `∂Δ[n+2] → Δ[0]` is `(n + 1)`-connective;
(3) ⇒ (1) is §3.9.9.

*Needs:* §3.9.9, §3.9.12; §3.1 (connectivity of `∂Δ[n+2]`).

**3.9.14.** Prove the characterization of truncated Kan complexes by connective simplicial sets (Kerodon,
Cor. 3.5.9.33, tag 056V). For a Kan complex `X` and `n ≥ −2` the following are equivalent: (1) `X` is
`n`-truncated; (2) for `m ≥ n + 2` every map `∂Δ[m] → X` is nullhomotopic; (3) every map from an
`(n + 1)`-connective simplicial set to `X` is nullhomotopic; (4) for every `(n + 1)`-connective simplicial set
`A` the diagonal `X → Fun(A, X)` is a homotopy equivalence; (5) for every `(n + 1)`-connective morphism
`A → B` the map `Fun(B, X) → Fun(A, X)` is a homotopy equivalence. The route: §3.9.13 for `Y = Δ[0]`, with
§1.2 (tag 050W) for (2).

*Needs:* §3.9.13; §1.2 (tag 050W).

### Examples

- `K(ℤ, 2)` is 2-connective and not 3-connective, 2-truncated and not 1-truncated; the terminology
  "`n`-connective" is shifted by one against the classical "`n`-connected" (Kerodon, Warning 3.5.1.3, tag 04GM).
- `Δ[0] ⊔ Δ[0]` is not 0-coskeletal although each component is: its 0-coskeleton has an edge joining the two
  vertices (Kerodon, Rem. 3.5.3.8, tag 0527).
- `N(ℤ) = K(ℤ, 1)` is a 1-groupoid, 2-coskeletal, 1-truncated and not 0-truncated; the empty Kan complex is
  `(−1)`-truncated and not `(−2)`-truncated.
- For a chain complex `A` of abelian groups, `cosk_n K(A)`, `cosk°_n K(A)` and `π_{≤n} K(A)` are the
  Eilenberg–MacLane spaces of explicit truncations of `A` (Kerodon, Ex. 3.5.3.24, tag 052P; Ex. 3.5.4.25,
  tag 053G; Ex. 3.5.6.9, tag 054C), through the adjunction of §3.0.1.
- The unit `∂Δ[1] → cosk_0(∂Δ[1])`, whose target is the nerve of the codiscrete groupoid on two objects, is
  not a Kan fibration (no edge of the source lifts the edge joining the two vertices): coskeleton towers of a
  Kan complex are not towers of Kan fibrations, which is why §3.8 uses `cosk°_n` and `π_{≤n}` (Kerodon,
  Warning 3.5.4.27, tag 053J; Warning 3.5.8.11, tag 055X). Witness for the second warning:
  `N(ℤ) = cosk_2 N(ℤ) → cosk_1 N(ℤ)`; the horn Λ[2, 1] with edges `a`, `b` does not lift against a 2-simplex of
  `cosk_1` whose third edge is not `a + b`.
- For `X = ∂Δ[2]` and `n = 0`, the image of the unit `X → cosk_0(X)` is strictly smaller than `cosk°_0(X)`: the
  comparison of §3.4.10 with Moore's Postnikov section needs `X` to be a Kan complex.
- `Δ[0] → Δ[0] ⊔ Δ[0]` is a Kan fibration onto a summand of a 0-groupoid; it is `(−1)`-truncated and not
  `(−2)`-truncated (§3.9.1; Kerodon, Ex. 3.5.9.3, tag 0561); it is bijective on simplices of negative dimension
  vacuously and not surjective on vertices, the exceptional case `n = 0` of §3.5 (Kerodon, Warning 3.5.5.15,
  tag 069B).
- The Duskin nerve of a 2-groupoid is a 2-groupoid in the sense of §3.5 and is 3-coskeletal (Kerodon,
  Ex. 3.5.3.5, tag 0524; Ex. 3.5.4.7, tag 052X; Warning 3.5.5.4, tag 053Q); these statements are Part
  InfinityCategoryFoundations §8.0 (tags 00A3, 00AE).

### Dependencies

Mathlib supplies coskeletal simplicial objects (`SimplicialObject.IsCoskeletal`, `SSet.cosk`, `SSet.coskAdj`),
the skeletal filtration, dimension, relative morphisms and homotopies, the fundamental groupoid and the
Dold–Kan functors. Tau Ceti supplies `SSet.existsUnique_horn_extension_of_isCoskeletal`, the homotopy groups,
fibers, weak homotopy equivalences and the homotopy groups of Dold–Kan spaces. ModelCategoryTheory, Part
KanQuillen supplies connectivity for integer indices and arbitrary simplicial sets (§4.1.1, §4.1.2, §4.2.1,
§4.3.1), truncatedness, Moore's Postnikov sections, towers and Eilenberg–MacLane complexes with the Eilenberg
subcomplex (§5.1.1–§5.3.6), change of base point, the end of the long exact sequence and Whitehead's theorem
(§3.1.2, §3.1.5, §3.2.3) and finite products (§1.3.1); Kerodon's description of connective morphisms through
homotopy groups and Kerodon's definition of truncated Kan complexes by a filling condition are stated in this
layer, and §3.1.1 and §3.7.3 are the comparison theorems. From this Part the layer uses Layer 1 (§1.1:
exponentiation, factorizations, `hKan`; §1.2: relative homotopy, the extension criterion for boundaries, trivial
Kan fibrations; §1.3: fibers over a connected base) and Layer 2 (§2.1: homotopy fiber products and homotopy
pullback squares).

## Layer 4: Comparison with topological spaces

This layer compares simplicial sets with topological spaces through the adjunction `sSetTopAdj : SSet.toTop ⊣
TopCat.toSSet` of Mathlib (geometric realization `|X| = SSet.toTop.obj X` and the singular simplicial set
`Sing(T) = TopCat.toSSet.obj T`), following Kerodon §3.6. Its headline is Milnor's theorem (Kerodon, Thm 3.6.0.1,
tag 012Z): geometric realization induces an equivalence from the homotopy category `hKan` of Kan complexes onto
the full subcategory of the homotopy category `hTop` of topological spaces spanned by the spaces of CW type.

The order is Kerodon's. §4.0 supplies the simplicial enrichment of `TopCat` and the category `hTop`. §4.1
develops finite simplicial sets: Mathlib's class `SSet.Finite`, its characterizations, the presentation of every
simplicial set as the filtered union of its finite simplicial subsets, the identification of finite simplicial
sets with the compact objects of `SSet`, and the compact subsets of a geometric realization. §4.2 proves that
geometric realization preserves finite limits on underlying sets and that `|X × Y| → |X| × |Y|` is a
homeomorphism when one factor is finite. §4.3 identifies the weak homotopy equivalences of topological spaces
of Tau Ceti with Kerodon's. §4.4 proves that the unit `X → Sing(|X|)` is a weak homotopy equivalence for every
simplicial set `X`, and §4.5 deduces the comparison of homotopy categories. §4.6 compares Serre fibrations with
Kan fibrations.

The layer rests on the Kan complex theory of Layer 1 (homotopies, `hKan`, homotopy equivalences and weak
homotopy equivalences, fibrant replacement), on ModelCategoryTheory Part KanQuillen §3.1.1–§3.2.3, §3.3.2 (homotopy
groups, Whitehead's theorem for Kan complexes, filtered colimits of weak homotopy equivalences), and on the
topological libraries of Tau Ceti: the CW structure on `|X|`, the realization of simplicial homotopies, weak
homotopy equivalences of spaces, Whitehead's theorem for spaces of CW type, and Serre fibrations. Throughout,
simplicial sets are in `SSet.{u}`, spaces are in `TopCat.{u}`, `|Δⁿ|` denotes the topological simplex
`SimplexCategory.toTop.obj ⦋n⦌` (homeomorphic to `|Δ[n]|` by `SimplexCategory.toTopHomeo` and
`SSet.stdSimplexToTop`), a simplicial subset of `X` is a term of `X.Subcomplex`, and a homotopy of maps of
simplicial sets is Mathlib's `SSet.Homotopy`, a map `X ⊗ Δ[1] ⟶ Y`.

### 4.0 Prerequisites

Kerodon §3.6 uses the simplicial category of topological spaces and its homotopy category, which are defined in
Kerodon §2.4. Mathlib's `CategoryTheory.SimplicialCategory` and Tau Ceti's `SimplicialHomotopyCategory`
(`TauCeti/AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean`) are the carriers.

**4.0.1.** Define the mapping simplicial set `Hom_Top(X, Y)_•` of two topological spaces and the simplicial
category `Top_•` (Kerodon, Ex. 2.4.1.5, tag 00JV; Exerc. 2.4.1.10, tag 00K0). For `X Y : TopCat.{u}`, the
simplicial set `Hom_Top(X, Y)_•` has as `n`-simplices the continuous maps `X × |Δⁿ| → Y`, and a morphism
`α : ⦋m⦌ ⟶ ⦋n⦌` of `SimplexCategory` acts by precomposition with `id_X × |α|`. The composition law
`Hom_Top(X, Y)_• ⊗ Hom_Top(Y, Z)_• ⟶ Hom_Top(X, Z)_•` sends a pair `(f, g)` of `n`-simplices to
`(x, t) ↦ g(f(x, t), t)`, and the identity of `X` is the projection `X × |Δ⁰| → X`. These data form an instance
`CategoryTheory.SimplicialCategory TopCat.{u}` whose underlying category is `TopCat`. API:
- the bijection between vertices of `Hom_Top(X, Y)_•` and continuous maps `X → Y`, and the bijection between
  edges from `f` to `g` and homotopies `ContinuousMap.Homotopy f g`, through the homeomorphism
  `TopCat.stdSimplexHomeomorphI` of `|Δ¹|` with the unit interval (vertex `0` at time `0`);
- functoriality: contravariant in `X`, covariant in `Y`, compatible with the composition law;
- the isomorphism `Hom_Top(pt, Y)_• ≅ Sing(Y)`, natural in `Y`, and for a locally compact space `X` the
  isomorphism `Hom_Top(X, Y)_• ≅ Sing(C(X, Y))`, where `C(X, Y)` carries the compact-open topology (currying,
  `TauCeti/Topology/Category/TopCat/MappingSpace.lean`);
- `Hom_Top(X, Y)_•` carries products in `Y` to products and coproducts in `X` to products;
- `Hom_Top(X, Y)_•` is a Kan complex for all `X` and `Y` (tag 00K0): a map `X × |Λ[n, i]| → Y` extends over
  `X × |Δⁿ|` because the horn is a retract of the simplex in `TopCat`;
- `π₀ Hom_Top(X, Y)_•` is the set of homotopy classes of continuous maps `X → Y`.

*Needs:* Mathlib `SimplexCategory.toTop`, `TopCat.toSSet`, `TopCat.stdSimplexHomeomorphI`,
`CategoryTheory.SimplicialCategory`, `SSet.KanComplex`, `SSet.π₀`.

**4.0.2.** Define the homotopy category `hTop` of topological spaces (Kerodon, Ex. 2.4.6.6, tag 00M1). `hTop` is
the homotopy category `SimplicialHomotopyCategory TopCat.{u}` of the simplicial category of 4.0.1: its objects
are the topological spaces in `TopCat.{u}`, and its morphisms from `X` to `Y` are the homotopy classes of
continuous maps, composed by composing representatives. API:
- the quotient functor `TopCat ⥤ hTop`, the identity on objects and full; two maps have the same image exactly
  when they are homotopic (`ContinuousMap.Homotopic`);
- a continuous map becomes an isomorphism in `hTop` exactly when it is a homotopy equivalence, and isomorphisms
  `X ≅ Y` in `hTop` correspond to homotopy equivalences `ContinuousMap.HomotopyEquiv X Y` up to homotopy;
- universal property: a functor `TopCat ⥤ C` that carries homotopy equivalences to isomorphisms factors
  uniquely through `TopCat ⥤ hTop` (the two inclusions `X → X × [0, 1]` have the common retraction `X × [0, 1] →
  X`, a homotopy equivalence);
- the full subcategory `hTop_CW` of `hTop` spanned by the spaces `X` with `TauCeti.CWType X` (spaces having the
  homotopy type of a CW complex); it is closed under isomorphism in `hTop` by
  `ContinuousMap.HomotopyEquiv.cwType_iff`;
- the comparison with Tau Ceti's `TauCeti.ParacompactHomotopyCat`: the evident functor from it to `hTop` is
  fully faithful.

*Needs:* §4.0.1; Tau Ceti `SimplicialHomotopyCategory`, `TauCeti.CWType`
(`TauCeti/Topology/CWComplex/Classical/CWType.lean`), `TauCeti.ParacompactHomotopyCat`; Mathlib
`ContinuousMap.Homotopic`, `ContinuousMap.HomotopyEquiv`.

### 4.1 Digression: finite simplicial sets

A simplicial set is finite when it has finitely many nondegenerate simplices. This is Mathlib's class
`SSet.Finite` (`Mathlib/AlgebraicTopology/SimplicialSet/Finite.lean`), stated through the type `X.N` of
nondegenerate simplices; Kerodon's definition (Kerodon, Def. 3.6.1.1, tag 0131) is the equivalent condition (c)
of 4.1.1. The library supplies the following facts, which are cited and not targets: standard simplices are
finite (Kerodon, Ex. 3.6.1.2, tag 0132; the instance on `stdSimplex.obj n`); a simplicial subset of a finite
simplicial set is finite, and so is the source of a monomorphism into a finite simplicial set, in particular a
retract (Kerodon, Rem. 3.6.1.3, tag 0133; the instance on `A : X.Subcomplex`, `SSet.finite_of_mono`); finite
coproducts and all colimits of finite diagrams of finite simplicial sets are finite (Kerodon, Rem. 3.6.1.4, tag
0134; `SSet.finite_of_isColimit` and the coproduct instances of
`Mathlib/AlgebraicTopology/SimplicialSet/FiniteColimits.lean`); the target of an epimorphism from a finite
simplicial set is finite (Kerodon, Rem. 3.6.1.5, tag 0135; `SSet.finite_of_epi`); products and pullbacks of
finite simplicial sets are finite (Kerodon, Rem. 3.6.1.6, tag 0136; the instance on `X₁ ⊗ X₂` and
`SSet.finite_of_isPullback` in `Mathlib/AlgebraicTopology/SimplicialSet/FiniteProd.lean`); finiteness is
invariant under isomorphism (`SSet.finite_iff_of_iso`); a finite union of simplicial subsets is finite exactly
when each member is (`SSet.finite_iSup_iff`); the image of a finite simplicial set is finite
(`SSet.finite_range`); the nerve of a finite partial order and the subdivision of a finite simplicial set are
finite (`TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Finite.lean`, `SSet.finite_sd`).

**4.1.1.** Prove the characterizations of finiteness (Kerodon, Prop. 3.6.1.7, tag 0137; Def. 3.6.1.1, tag 0131).
For a simplicial set `X` the following are equivalent:
(a) `X.Finite`, that is, `X` has finitely many nondegenerate simplices;
(b) there are a finite type `I`, a family `n : I → ℕ` and an epimorphism `∐_{i ∈ I} Δ[n i] ⟶ X`;
(c) for every `n` the set `X _⦋n⦌` is finite, and there is `d` with `X.HasDimensionLT d`;
(d) there is `d` with `X.HasDimensionLT d` such that `X.nonDegenerate i` is finite for every `i < d`.
The route: (a) ⇒ (c) is `SSet.hasDimensionLT_of_finite` together with the instance `Finite (X.obj n)`; (c) ⇒ (d)
is immediate; (d) ⇒ (a) is `SSet.finite_of_hasDimensionLT`; (a) ⇒ (b) is the epimorphism from the coproduct of
the nondegenerate simplices constructed in `SSet.Finite.exists_epi_from_isCardinalPresentable`; (b) ⇒ (a) is
`SSet.finite_of_epi` applied to a finite coproduct of standard simplices.

*Needs:* Mathlib `SSet.Finite`, `SSet.HasDimensionLT`, `SSet.finite_of_hasDimensionLT`,
`SSet.hasDimensionLT_of_finite`, `SSet.finite_of_epi`, `SSet.Finite.exists_epi_from_isCardinalPresentable`.

**4.1.2.** Prove the closure properties of finite simplicial sets that complete the library's list. (1) `X` is
finite if and only if `X.op` is finite. (2) `∂Δ[n]`, `Λ[n, i]`, every `Δ[m] ⊗ Δ[n]`, and the simplicial circle
`Δ[1]/∂Δ[1]` are finite. (3) If `X ⟶ Y` is a monomorphism, `X ⟶ X'` is any map, and `X`, `X'`, `Y` are finite,
then the pushout `X' ⊔_X Y` is finite; a simplicial set obtained from a finite one by attaching finitely many
simplices along their boundaries is finite. (4) A finite simplicial set has `HasCardinalLT X.N ℵ₀`, so it is
`κ`-small for every infinite cardinal `κ` in the sense of Tau Ceti's `SSet.IsCardinalFiltered` file. (5) The
universe lift `SSet.uliftFunctor` preserves and reflects finiteness. (6) For a finite simplicial set `X` and a
simplicial set `Y` with finitely many simplices in each dimension, the set of maps `X ⟶ Y` is finite. The
route: (1) the bijection between nondegenerate simplices of `X` and `X.op`; (2) and (3) are instances of the
library facts on simplicial subsets and finite colimits; (6) by 4.1.1 (b) a map out of `X` is determined by
finitely many simplices of `Y`.

*Needs:* §4.1.1; Mathlib `SSet.finite_of_isColimit`, `SSet.finite_iff_of_iso`, `SSet.opFunctor`,
`SSet.uliftFunctor`.

**4.1.3.** Prove that every simplicial set is the filtered union of its finite simplicial subsets (Kerodon, Rem.
3.6.1.8, tag 0138). Let `X` be a simplicial set and let `Fin(X)` be the set of `A : X.Subcomplex` with
`SSet.Finite A`, ordered by inclusion. Then: (1) `⊥ ∈ Fin(X)`, and `Fin(X)` is closed under finite suprema, so
`Fin(X)` is a directed partial order and its category is filtered; (2) every simplex `σ` of `X` lies in
`Subcomplex.ofSimplex σ ∈ Fin(X)`, hence `⨆_{A ∈ Fin(X)} A = ⊤`; (3) the cocone with vertex `X` over the functor
`Fin(X) ⥤ SSet`, `A ↦ A`, given by the inclusions `A.ι`, is a colimit cocone; (4) every map `K ⟶ X` from a
finite simplicial set factors through `A.ι` for some `A ∈ Fin(X)`, namely `A = Subcomplex.range` of the map;
(5) for a map `f : X ⟶ Y`, `A ↦ A.image f` is a monotone map `Fin(X) → Fin(Y)`. The route: (1) by
`SSet.finite_iSup_iff`; (3) because colimits of simplicial sets are computed degreewise and a directed union of
subsets of a set is its colimit.

*Needs:* Mathlib `SSet.Subcomplex`, `SSet.Subcomplex.ofSimplex`, `SSet.finite_iSup_iff`, `SSet.finite_range`.

**4.1.4.** Prove that the finite simplicial sets are the compact objects of `SSet` (Kerodon, Prop. 3.6.1.9, tag
02LG). A simplicial set `X` is finite if and only if it is finitely presentable, `IsFinitelyPresentable.{u} X`:
the functor `Hom(X, −) : SSet.{u} ⥤ Type u` preserves filtered colimits. Consequences to state: the full
subcategory of finite simplicial sets is essentially small; every simplicial set is a filtered colimit of
finitely presentable ones (4.1.3); `SSet.{u}` is locally finitely presentable. The route: finite ⇒ finitely
presentable is Mathlib's instance in `Mathlib/AlgebraicTopology/SimplicialSet/Presentable.lean`. Conversely, if
`X` is finitely presentable, the identity of `X` factors through `A.ι` for some `A ∈ Fin(X)` by 4.1.3 (3), so
`A = ⊤` and `X` is finite (Kerodon's proof).

*Needs:* §4.1.3; Mathlib `CategoryTheory.IsFinitelyPresentable`, the instance `IsFinitelyPresentable X` for
`X.Finite`.

**4.1.5.** Prove that exponentiation by a finite simplicial set commutes with filtered colimits (Kerodon, Cor.
3.6.1.10, tag 03X6). For a finite simplicial set `X`, the functor `Fun(X, −) = (ihom X).obj : SSet ⥤ SSet`
preserves filtered colimits. More generally, for a monomorphism `A ⟶ B` of finite simplicial sets and a map
`p : Y ⟶ S`, the formation of the map `Fun(B, Y) ⟶ Fun(A, Y) ×_{Fun(A, S)} Fun(B, S)` commutes with filtered
colimits in the arrow `p`. The route: colimits in `SSet` are computed degreewise and
`Fun(X, Y) _⦋n⦌ ≃ (Δ[n] ⊗ X ⟶ Y)`; apply 4.1.4 to the finite simplicial set `Δ[n] ⊗ X`; the relative statement
follows because filtered colimits commute with pullbacks in `SSet`.

*Needs:* §4.1.4; Mathlib `SSet` as a `MonoidalClosed` category, the finiteness instance for `X₁ ⊗ X₂`.

**4.1.6.** Prove the description of the compact subsets of a geometric realization (Kerodon, Prop. 3.6.1.11, tag
0139; Lem. 3.6.1.13, tag 013B). Let `X` be a simplicial set. For `A : X.Subcomplex` the map `|A| → |X|` is a
closed embedding (`SSet.isClosedEmbedding_toTop_map`); write `|A| ⊆ |X|` for its range. A subset `K ⊆ |X|` is
compact if and only if it is closed and contained in `|A|` for some finite `A : X.Subcomplex`. The route: if
`A` is finite then `|A|` is the continuous image of a finite coproduct of topological simplices by 4.1.1 (b),
hence compact, and its closed subsets are compact; conversely a compact subset is closed because `|X|` is
Hausdorff (`SSet.t2Space_toTop`) and lies in a finite simplicial subset by Tau Ceti's
`SSet.exists_finite_subcomplex_of_isCompact`, whose proof through the CW structure
`SSet.simplicialRealizationCW` replaces Lemma 3.6.1.13 (a subset of `|X|` meeting the interior of each
nondegenerate simplex in a finite set is closed), which is recorded as a corollary of the same CW structure.

*Needs:* §4.1.1; Tau Ceti `SSet.isClosedEmbedding_toTop_map`, `SSet.t2Space_toTop`,
`SSet.exists_finite_subcomplex_of_isCompact`, `SSet.simplicialRealizationCW`
(`TauCeti/AlgebraicTopology/SimplicialSet/Realization/CWComplex.lean`); AlgebraicTopology §4.7 for the CW
structure on realizations.

**4.1.7.** Prove that a simplicial set is finite if and only if its geometric realization is compact (Kerodon,
Cor. 3.6.1.12, tag 013A): `X.Finite ↔ CompactSpace |X|`. In particular `|X|` is a compact Hausdorff space for
finite `X`, which gives the instances `CompactSpace |X|` for `X.Finite` extending Tau Ceti's instances for
`Δ[n]` and `∂Δ[n]`. The route: apply 4.1.6 to `K = |X|`; if `|X| ⊆ |A|` with `A` finite then `A = ⊤`, because
the open cells of `|X|` are indexed by the nondegenerate simplices of `X` (`SSet.toTopCellEquiv`) and the cell
of a simplex outside `A` does not meet `|A|`.

*Needs:* §4.1.6; Tau Ceti `SSet.toTopCellEquiv` (`TauCeti/AlgebraicTopology/SimplicialSet/Realization/Basic.lean`).

**4.1.8.** Prove that maps from compact spaces into a realization factor through finite simplicial subsets, and
that `Sing(|X|)` is the filtered colimit of the `Sing(|A|)`. Let `X` be a simplicial set. (1) For every compact
space `K` and continuous map `g : K → |X|` there are a finite `A : X.Subcomplex` and a continuous map
`K → |A|` whose composite with `|A| → |X|` is `g`; the factorization through a given `A` is unique. (2) The
canonical map `colim_{A ∈ Fin(X)} Sing(|A|) ⟶ Sing(|X|)` is an isomorphism of simplicial sets, and under this
isomorphism and that of 4.1.3 (3) the unit `X ⟶ Sing(|X|)` is the colimit of the units `A ⟶ Sing(|A|)`. (3) For
every compact space `K`, `Hom_Top(K, |X|)_•` is the filtered colimit of the `Hom_Top(K, |A|)_•`. The route:
(1) the image of `g` is compact, apply 4.1.6 and the closed embedding `|A| → |X|`; (2) and (3) apply (1) to
`K = |Δⁿ|` and to `K × |Δⁿ|`, and use that the maps `Sing(|A|) → Sing(|X|)` are monomorphisms (Kerodon, proof of
Thm 3.6.4.1).

*Needs:* §4.0.1, §4.1.3, §4.1.6.

### 4.2 Exactness of geometric realization

Geometric realization is a left adjoint and preserves colimits. This section proves that it also preserves
finite limits after forgetting the topology, by Drinfeld's description of the points of `|X|`, and compares
`|X × Y|` with `|X| × |Y|`. The product comparison in the category of compactly generated spaces, for arbitrary
`X` and `Y`, is `realizationProductKelleyComparison` of GeneralizedCohomology G2.1; this section proves the
statements about the ordinary product of `TopCat`.

**4.2.1.** Construct the partial geometric realizations and prove that they are evaluation functors (Kerodon,
Constr. 3.6.2.6, tag 013J; Not. 3.6.2.8, tag 013L; Prop. 3.6.2.9, tag 013M). Let `S` be a finite subset of the
unit interval `[0, 1]` containing `0` and `1`, with elements `0 = s₀ < s₁ < ⋯ < s_{m+1} = 1`, so that `[0, 1] ∖ S`
has the `m + 1` connected components `(s_j, s_{j+1})`, linearly ordered by `j ∈ [m]`. For `n ≥ 0` let `|Δⁿ|_S ⊆
|Δⁿ|` be the set of points `(t₀, …, t_n)` all of whose partial sums `t₀ + ⋯ + t_i` (`0 ≤ i ≤ n`) lie in `S`. These
subsets are stable under the cosimplicial structure maps of `|Δ^•|`, so `⦋n⦌ ↦ |Δⁿ|_S` is a functor
`SimplexCategory ⥤ Type`. Prove that it is corepresented by `⦋m⦌`: there is a bijection `|Δⁿ|_S ≃ (⦋m⦌ ⟶ ⦋n⦌)`,
natural in `⦋n⦌`, sending a point `t` to the monotone map `j ↦ min { i : t₀ + ⋯ + t_i ≥ s_{j+1} }` (the index `i`
for which the component `(s_j, s_{j+1})` lies in the interval between the partial sums of index `i − 1` and
`i`). Define the `S`-partial geometric realization `|X|_S` of a simplicial set `X` as the colimit of the `|Δⁿ|_S`
over the category of simplices of `X` (the left Kan extension of `|Δ^•|_S` along the Yoneda embedding), and
deduce the bijection `|X|_S ≃ X _⦋m⦌`, natural in `X`. For `S ⊆ S'` the inclusions `|Δⁿ|_S ⊆ |Δⁿ|_{S'}` induce
maps `|X|_S → |X|_{S'}`, which under these bijections are the maps `X _⦋m⦌ → X _⦋m'⦌` induced by the monotone
surjection `⦋m'⦌ → ⦋m⦌` sending a component of `[0, 1] ∖ S'` to the component of `[0, 1] ∖ S` containing it.

*Needs:* Mathlib `SimplexCategory.toTop`, `SSet.stdSimplex`, the Yoneda lemma for `SSet`.

**4.2.2.** Prove Drinfeld's description of the points of a geometric realization (Kerodon, Rem. 3.6.2.7, tag
013K; Rem. 3.6.2.10, tag 013N). Let `𝒫` be the set of finite subsets `S ⊆ [0, 1]` containing `0` and `1`,
ordered by inclusion; it is directed. (1) For every `n`, `|Δⁿ| = ⋃_{S ∈ 𝒫} |Δⁿ|_S`, so the cosimplicial set
underlying `|Δ^•|` is the filtered colimit of the `|Δ^•|_S`. (2) For every simplicial set `X` the canonical map
`colim_{S ∈ 𝒫} |X|_S → |X|` is a bijection onto the underlying set of `|X|`; with 4.2.1 this is a bijection
`colim_{S ∈ 𝒫} X _⦋m(S)⦌ ≃ |X|`, natural in `X`, where `m(S) + 1` is the number of components of `[0, 1] ∖ S`. (3)
Under this bijection the class of `x ∈ X _⦋m(S)⦌` is the point `SSet.toTopObjMk x w` with `w` the point of
`|Δ^{m(S)}|` whose partial sums are `s₁, …, s_{m+1}`. The route: (1) the partial sums of a point form a finite set;
(2) the forgetful functor `TopCat ⥤ Type` preserves colimits, and colimits commute with colimits.

*Needs:* §4.2.1; Tau Ceti `SSet.toTopObjMk`, `SSet.exists_toTopObjMk`; Mathlib `SSet.toTop`, `SSet.toTopSimplex`.

**4.2.3.** Prove that geometric realization preserves finite limits on underlying sets (Kerodon, Thm 3.6.2.1,
tag 013D). The composite `SSet.toTop ⋙ forget TopCat : SSet.{u} ⥤ Type u` preserves finite limits. In
particular: (1) for maps `X ⟶ Z ⟵ Y` the canonical continuous map `|X ×_Z Y| → |X| ×_{|Z|} |Y|` is a bijection;
(2) `|Δ[0]|` is a point (`Unique |Δ[0]|` in Mathlib); (3) realization carries monomorphisms to injective maps
and equalizers to equalizers of sets; (4) for simplicial subsets `A B : X.Subcomplex`, `|A ⊓ B| = |A| ∩ |B|` as
subsets of `|X|`, and for `f : X ⟶ Y` and `B : Y.Subcomplex`, `|f⁻¹ B| = |f|⁻¹ |B|`. The route: by 4.2.2 the
composite is a filtered colimit of the evaluation functors `X ↦ X _⦋m(S)⦌`; evaluation functors preserve all
limits, and filtered colimits commute with finite limits in `Type u`.

*Needs:* §4.2.2; Mathlib commutation of filtered colimits with finite limits in `Type u`.

**4.2.4.** Prove the comparison of the realization of a product with the product of realizations (Kerodon, Cor.
3.6.2.2, tag 013E; Warn. 3.6.2.3, tag 013F; Rem. 3.6.2.4, tag 013G). For simplicial sets `X` and `Y` let
`θ_{X,Y} : |X ⊗ Y| → |X| × |Y|` be the continuous map with components `|fst|` and `|snd|`. Then: (1) `θ_{X,Y}` is a
continuous bijection, natural in `X` and `Y`, compatible with the associativity and symmetry isomorphisms and
with the identification `|Δ[0]| ≃ pt`; (2) if `X` or `Y` is finite, `θ_{X,Y}` is a homeomorphism; (3) more
generally, for maps `X ⟶ Z ⟵ Y` with `X` and `Y` finite, `|X ×_Z Y| → |X| ×_{|Z|} |Y|` is a homeomorphism; (4) for
`Y = Δ[1]`, the inverse of `θ_{X,Δ[1]}` composed with the homeomorphism `|Δ[1]| ≃ [0, 1]` is Tau Ceti's
`SSet.toTopCylinder X : C(|X| × I, |X ⊗ Δ[1]|)`; (5) `θ_{X,Y}` is the underlying map of
`realizationProductKelleyComparison` of GeneralizedCohomology G2.1 composed with the identity map from the
compactly generated product to the product of `TopCat`. Without a finiteness hypothesis `θ_{X,Y}` need not be a
homeomorphism (tag 013F); it is one when `X` and `Y` have countably many simplices (tag 013G), a case of (5)
which is not a target of this layer. The route: (1) is 4.2.3; (2) and (3) for `X`, `Y` both finite: a continuous
bijection from a compact space (4.1.7) to a Hausdorff space is a homeomorphism; for `X` finite and `Y`
arbitrary, write `|Y|` as the colimit of the `|B|`, `B ∈ Fin(Y)` (4.1.3, realization preserves colimits), and
use that `|X| × −` preserves colimits in `TopCat` because `|X|` is compact Hausdorff, hence locally compact
(the exponential adjunction of `TauCeti/Topology/Category/TopCat/MappingSpace.lean`), so that the inverse of
`θ_{X,Y}` is continuous as the colimit of the inverses of the `θ_{X,B}`.

*Needs:* §4.1.3, §4.1.7, §4.2.3; Tau Ceti `SSet.toTopCylinder`
(`TauCeti/AlgebraicTopology/SimplicialSet/PrismRealization.lean`),
`TauCeti/Topology/Category/TopCat/MappingSpace.lean`; GeneralizedCohomology G2.1 for clause (5).

**4.2.5.** Construct the isomorphism `Hom_Top(|X|, Y)_• ≅ Fun(X, Sing(Y))` (Kerodon, Ex. 3.6.2.5, tag 013H). For
a simplicial set `X` and a topological space `Y`, the bijections
`C(|X| × |Δⁿ|, Y) ≃ C(|X ⊗ Δ[n]|, Y) ≃ (X ⊗ Δ[n] ⟶ Sing(Y)) ≃ Fun(X, Sing(Y)) _⦋n⦌`, given by precomposition with
the homeomorphism `θ_{X,Δ[n]}` of 4.2.4, the adjunction `sSetTopAdj` and the exponential adjunction of `SSet`,
are compatible with the simplicial structure maps and define an isomorphism of simplicial sets, natural in `X`
and `Y`. API: on vertices it is the adjunction bijection `sSetTopAdj.homEquiv X Y`; on edges it is the
correspondence between continuous homotopies and simplicial homotopies of Tau Ceti's
`SSet.nonempty_homotopy_iff_homotopic_homEquiv_symm` (`SSet.Homotopy.toTop`, `SSet.Homotopy.ofTop`); for `X =
Δ[0]` it is the isomorphism `Hom_Top(pt, Y)_• ≅ Sing(Y)` of 4.0.1.

*Needs:* §4.0.1, §4.2.4; Mathlib `sSetTopAdj`; Tau Ceti `SSet.Homotopy.toTop`, `SSet.Homotopy.ofTop`,
`SSet.nonempty_homotopy_iff_homotopic_homEquiv_symm`.

### 4.3 Weak homotopy equivalences in topology

Tau Ceti defines weak homotopy equivalences of topological spaces through homotopy groups:
`ContinuousMap.IsWeakHomotopyEquivalence f` (`TauCeti/Topology/Homotopy/HomotopyGroup/WeakHomotopyEquivalence.lean`)
says that every point of the target is joined by a path to a point of the image and that `f` induces bijections
`π_n(X, x) → π_n(Y, f x)` for all `n ≥ 0` and all `x`; `TauCeti.TopCat.weakEquivalences` is the corresponding
`MorphismProperty TopCat`, with the two-out-of-three property and stability under retracts. Kerodon defines the
notion through the singular simplicial set; 4.3.1 identifies the two, and from there on "weak homotopy
equivalence of topological spaces" means the library's notion. The library supplies: homotopy equivalences are
weak homotopy equivalences (Kerodon, Ex. 3.6.3.3, tag 013S; `ContinuousMap.HomotopyEquiv.isWeakHomotopyEquivalence`;
the simplicial form, that `Sing` carries homotopy equivalences to homotopy equivalences, is Part
InfinityCategoryFoundations §1.1, tag 00U3, through Mathlib's `TopCat.Homotopy.toSSet`); invariance under
homotopy (`ContinuousMap.IsWeakHomotopyEquivalence.of_homotopic`); and Whitehead's theorem for spaces of CW
type, in `TauCeti/AlgebraicTopology/Homotopy/Whitehead.lean`: a weak homotopy equivalence between spaces of CW
type is a homotopy equivalence (Kerodon, Prop. 3.6.3.8, tag 013X;
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`), a map between spaces of CW type is a homotopy
equivalence if and only if it is bijective on path components and on all homotopy groups (Kerodon, Cor.
3.6.3.10, tag 013Z; `ContinuousMap.isWeakHomotopyEquivalence_iff_exists_homotopyEquiv`), and every map from a
space of CW type into the target of a weak homotopy equivalence `f` is homotopic to a map factoring through `f`
(Kerodon, Lem. 3.6.3.11, tag 0140; `ContinuousMap.IsWeakHomotopyEquivalence.exists_comp_homotopic`, with the
uniqueness statement `comp_homotopic_comp_iff`).

**4.3.1.** Prove the comparison of the two definitions of weak homotopy equivalence (Kerodon, Def. 3.6.3.1, tag
013Q; Rem. 3.6.3.2, tag 013R; Rem. 3.6.3.4, tag 013T; HTT, Def. 1.1.3.4, p. 16). For a morphism `f : X ⟶ Y` of
`TopCat.{u}` the following are equivalent:
(1) `f` is a weak homotopy equivalence, `TauCeti.TopCat.weakEquivalences f`: it induces a bijection on path
components and bijections `π_n(X, x) → π_n(Y, f x)` for all `n ≥ 1` and `x ∈ X`;
(2) `Sing(f) : Sing(X) ⟶ Sing(Y)` is a homotopy equivalence of Kan complexes (Kerodon's definition);
(3) `Sing(f)` is a weak homotopy equivalence of simplicial sets, `SSet.IsWeakHomotopyEquivalence`.
Consequently `TauCeti.TopCat.weakEquivalences` is the inverse image under `TopCat.toSSet` of the class of weak
homotopy equivalences of simplicial sets. The route: (2) ⇔ (3) is
`SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`, since `Sing(X)` and `Sing(Y)` are Kan complexes
(`TopCat.kanComplex_toSSet_obj`). (1) ⇔ (2) is Whitehead's theorem for Kan complexes (ModelCategoryTheory, Part
KanQuillen §3.2.3; Kerodon, Thm 3.2.7.1, tag 00WV) applied to `Sing(f)`: the vertices of `Sing(X)` are the points
of `X` (`TopCat.toSSetObj₀Equiv`), `π₀ Sing(X)` is the set of path components (`TopCat.zerothHomotopyEquiv`), and
`π_n(Sing(X), x) ≃ π_n(X, x)` naturally in based maps (`TopCat.toSSetPiEquivHomotopyGroup`,
`TopCat.toSSetPiEquivHomotopyGroup_map`; Kerodon, Ex. 3.2.2.7, tag 00VR).

*Needs:* Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence`, `TauCeti.TopCat.weakEquivalences`,
`TopCat.kanComplex_toSSet_obj`, `TopCat.toSSetPiEquivHomotopyGroup`
(`TauCeti/AlgebraicTopology/Homotopy/SingularSet.lean`), `SSet.IsWeakHomotopyEquivalence`; Mathlib
`TopCat.zerothHomotopyEquiv`; ModelCategoryTheory, Part KanQuillen §3.2.3 (tag 00WV); AlgebraicTopology §8.2
for the Kan and cubical comparison of homotopy groups.

**4.3.2.** Prove the characterizations of weakly contractible spaces (Kerodon, Ex. 3.6.3.5, tag 013U; Rem.
3.6.3.6, tag 013V). For a topological space `X` the following are equivalent: (1) the map `X → pt` is a weak
homotopy equivalence; (2) `Sing(X)` is a contractible Kan complex, equivalently `SSet.IsWeaklyContractible
(Sing(X))`; (3) `X` is nonempty and path connected, and `π_n(X, x)` is trivial for every `n ≥ 1` and one
(equivalently every) point `x`. Every contractible space satisfies these conditions, in particular each `|Δⁿ|`;
a space of CW type satisfying them is contractible. The route: (1) ⇔ (2) is 4.3.1 with `Sing(pt) ≅ Δ[0]` and
`SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`; (1) ⇔ (3) is
`ContinuousMap.isWeakHomotopyEquivalence_iff_forall_bijective`; contractible spaces by
`ContinuousMap.isWeakHomotopyEquivalence_of_contractibleSpace`; the CW case is
`TauCeti.contractibleSpace_of_subsingleton_homotopyGroup`.

*Needs:* §4.3.1; Tau Ceti `SSet.IsWeaklyContractible`, `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`,
`TauCeti.contractibleSpace_of_subsingleton_homotopyGroup`; Mathlib `TopCat.toSSetObj₀Equiv`.

### 4.4 The unit map `u : X → Sing(|X|)`

For a simplicial set `X` write `u_X = sSetTopAdj.unit.app X : X ⟶ Sing(|X|)`, and for a topological space `T`
write `v_T = sSetTopAdj.counit.app T : |Sing(T)| ⟶ T`. Tau Ceti supplies: `u_X` is a monomorphism
(`TauCeti/AlgebraicTopology/SimplicialSet/Realization/Basic.lean`), it is bijective on connected components
(`SSet.bijective_mapπ₀_unit`), and the geometric realization of a weak homotopy equivalence of simplicial sets is
a homotopy equivalence (`SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`).

**4.4.1.** Prove Milnor's theorem on the unit (Kerodon, Thm 3.6.4.1, tag 0142). For every simplicial set `X`,
the unit `u_X : X ⟶ Sing(|X|)` is a weak homotopy equivalence of simplicial sets. If `X` is a Kan complex, `u_X`
is a homotopy equivalence. The route: for a Kan complex `X`, the realization-unit theorem of AlgebraicTopology
§8.2 (`kanRealizationUnitHomotopyIso`) says that `u_X` is bijective on `π₀` and on `π_n` at every vertex, so
`u_X` is a homotopy equivalence by Whitehead's theorem for Kan complexes (ModelCategoryTheory, Part KanQuillen
§3.2.3; tag 00WV). For arbitrary `X` choose an anodyne map `j : X ⟶ Q` with `Q` a Kan complex (the small object
argument for `SSet.modelCategoryQuillen.J`; §1.1, tag 00UV). Then `j` is a weak homotopy equivalence
(`SSet.anodyneExtensions.isWeakHomotopyEquivalence`), `|j|` is a homotopy equivalence
(`SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`), hence `Sing(|j|)` is a homotopy equivalence (§1.1, tag
00U3). In the naturality square `j ≫ u_Q = u_X ≫ Sing(|j|)` three maps are weak homotopy equivalences, so `u_X` is
one by two-out-of-three (`SSet.IsWeakHomotopyEquivalence.of_postcomp`).

*Needs:* AlgebraicTopology §8.2 (realization-unit theorem for Kan complexes); ModelCategoryTheory, Part KanQuillen
§3.2.3 (tag 00WV); §1.1 (tags 00UV, 00U3); Tau Ceti `SSet.anodyneExtensions.isWeakHomotopyEquivalence`,
`SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`
(`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/Realization.lean`),
`SSet.IsWeakHomotopyEquivalence.of_postcomp`; Mathlib `HasSmallObjectArgument SSet.modelCategoryQuillen.J`.

The counit theorem (Kerodon, Cor. 3.6.4.2, tag 0143: for every topological space `T` the counit
`v_T : |Sing(T)| ⟶ T` is a weak homotopy equivalence of topological spaces, equivalently by 4.3.1 `Sing(v_T)` is
a homotopy equivalence of Kan complexes) is owned by the CharacteristicClasses roadmap (C1.2 there, for the same
morphism `sSetTopAdj.counit.app T`) and is cited below as the counit theorem. The equivalence between
`SSet.IsWeakHomotopyEquivalence f` and the realization-based class `SSet.modelCategoryQuillen.weakEquivalences`
of Tau Ceti (`weakEquivalence_iff`: `|f|` is a weak homotopy equivalence of spaces), with the Quillen equivalence
between simplicial sets and topological spaces, is owned by the GeneralizedCohomology roadmap (G2.1 there) and
is cited below as the realization criterion (Kerodon, Cor. 3.6.4.3, tag 03X7, (1) ⇔ (2)).

**4.4.2.** Prove the homotopy-equivalence form and the adjoint form of the realization criterion (Kerodon,
Cor. 3.6.4.3, tag 03X7). (a) A morphism `f : X ⟶ Y` of simplicial sets is a weak homotopy equivalence if and
only if `|f| : |X| ⟶ |Y|` is a homotopy equivalence of topological spaces. (b) For a simplicial set `X`, a space
`T` and a map `g : X ⟶ Sing(T)` with adjoint `g♯ : |X| ⟶ T`, the map `g` is a weak homotopy equivalence of
simplicial sets if and only if `g♯` is a weak homotopy equivalence of spaces. The route: (a) one direction is
`SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`; conversely a homotopy equivalence is a weak homotopy
equivalence (`ContinuousMap.HomotopyEquiv.isWeakHomotopyEquivalence`) and the realization criterion applies.
(b) `g♯ = |g| ≫ v_T`, the counit theorem, two out of three for weak homotopy equivalences of spaces
(`ContinuousMap.IsWeakHomotopyEquivalence.comp`, `.of_postcomp`, `.of_precomp`) and the realization criterion.

*Needs:* the counit theorem (CharacteristicClasses C1.2) and the realization criterion (GeneralizedCohomology
G2.1); Tau Ceti `SSet.IsWeakHomotopyEquivalence.toTopHomotopyEquiv`,
`ContinuousMap.HomotopyEquiv.isWeakHomotopyEquivalence`.

**4.4.3.** Prove that a simplicial set is weakly contractible if and only if its geometric realization is
contractible (Kerodon, Ex. 3.6.4.4, tag 03X8): `SSet.IsWeaklyContractible X ↔ ContractibleSpace |X|`. The route:
apply 4.4.2 (a) to the map `X ⟶ Δ[0]`, using `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` and that
`|Δ[0]|` is a point; a space is contractible exactly when its map to the point is a homotopy equivalence.

*Needs:* §4.4.2; Tau Ceti `SSet.IsWeaklyContractible`, `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`.

### 4.5 Comparison of homotopy categories

The homotopy category `hKan` of Kan complexes (Kerodon, Constr. 3.1.5.10, tag 00TY) is that of Part
InfinityCategoryFoundations §1.1: its objects are the Kan complexes in `SSet.{u}` and its morphisms are
homotopy classes of maps; the functor `Kan ⥤ hKan` exhibits it as the localization of the category of Kan
complexes at the homotopy equivalences (§1.1, tag 012V).

**4.5.1.** Construct geometric realization as a simplicial functor (Kerodon, Constr. 3.6.5.1, tag 0148). For
simplicial sets `X` and `Y` define the map of simplicial sets `θ_{X,Y} : Fun(X, Y) ⟶ Hom_Top(|X|, |Y|)_•` sending an
`n`-simplex, regarded as a map `σ : X ⊗ Δ[n] ⟶ Y`, to the continuous map `|X| × |Δⁿ| → |Y|` obtained from
`|σ| : |X ⊗ Δ[n]| → |Y|` by precomposition with the inverse of the homeomorphism of 4.2.4. Prove that these maps
are compatible with composition and identities, so that they make `SSet.toTop` a simplicial functor from `SSet`
(with its self-enrichment) to the simplicial category `Top_•` of 4.0.1. API:
- on vertices `θ_{X,Y}` is `f ↦ |f|`; on edges it sends a simplicial homotopy `H` to the homotopy `H.toTop` of Tau
  Ceti's `SSet.Homotopy.toTop`;
- under the isomorphism of 4.2.5 for the space `|Y|`, `θ_{X,Y}` is postcomposition with the unit:
  `Fun(X, Y) ⟶ Fun(X, Sing(|Y|))`, `g ↦ g ≫ u_Y`;
- the induced functor on homotopy categories, and its restriction `|−| : hKan ⥤ hTop`, sending the class of `f`
  to the class of `|f|` (through `EnrichedFunctor.mapHomotopyCategory`);
- `Sing` likewise induces a functor `Sing : hTop ⥤ hKan` (homotopic maps have homotopic images by
  `TopCat.Homotopy.toSSet`), and the classes of `u` and `v` are natural transformations exhibiting
  `|−| : hKan ⥤ hTop` as left adjoint to `Sing : hTop ⥤ hKan`.

*Needs:* §4.0.1, §4.0.2, §4.2.4, §4.2.5; Tau Ceti `SSet.Homotopy.toTop`, `EnrichedFunctor.mapHomotopyCategory`;
Mathlib `TopCat.Homotopy.toSSet`; §1.1 (tag 00TY).

**4.5.2.** Prove that realization is homotopically fully faithful on Kan complexes (Kerodon, Prop. 3.6.5.2, tag
0149; Rem. 3.6.5.5, tag 014B). Let `X` and `Y` be simplicial sets with `Y` a Kan complex. Then `θ_{X,Y} : Fun(X, Y)
⟶ Hom_Top(|X|, |Y|)_•` is a homotopy equivalence of Kan complexes. In particular the simplicial functor
`|−| : Kan ⥤ Top_•` between locally Kan simplicial categories induces homotopy equivalences on all mapping
simplicial sets. The route: by 4.5.1 and 4.2.5, `θ_{X,Y}` is isomorphic to postcomposition with `u_Y`; `u_Y` is a
homotopy equivalence of Kan complexes by 4.4.1, and `Fun(X, −)` carries a homotopy equivalence to a homotopy
equivalence, a homotopy inverse of `u_Y` giving a homotopy inverse. The statement that the induced functor of
homotopy coherent nerves `𝒮 = N^hc(Kan) → N^hc(Top_•)` is fully faithful (tag 014B; Kerodon, Rem. 3.1.6.8, tag
01Z4) is the application of Part InfinityCategoryFoundations §14.4 (tag 01Q1) to this proposition and is stated
there.

*Needs:* §4.0.1, §4.2.5, §4.4.1, §4.5.1; Part InfinityCategoryFoundations §1.1 (homotopy equivalences, tag
00U2).

**4.5.3.** Prove the characterization of spaces of CW type (Kerodon, Prop. 3.6.5.3, tag 014A). For a topological
space `T` in `TopCat.{u}` the following are equivalent: (1) the counit `v_T : |Sing(T)| ⟶ T` is a homotopy
equivalence; (2) there are a Kan complex `Y` and a homotopy equivalence `|Y| → T`; (3) there are a simplicial
set `Y` and a homotopy equivalence `|Y| → T`; (4) `TauCeti.CWType T`: `T` is homotopy equivalent to a CW
complex. The route: (1) ⇒ (2) since `Sing(T)` is a Kan complex; (2) ⇒ (3) is trivial; (3) ⇒ (4) by
`SSet.cwType_toTop` and `ContinuousMap.HomotopyEquiv.cwType`; (4) ⇒ (1): `v_T` is a weak homotopy equivalence
(the counit theorem) between spaces of CW type, hence a homotopy equivalence by
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`.

*Needs:* the counit theorem (CharacteristicClasses C1.2); Tau Ceti `SSet.cwType_toTop`, `TauCeti.CWType`,
`ContinuousMap.HomotopyEquiv.cwType`, `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`; AlgebraicTopology
§4.7.

**4.5.4.** Prove the characterization of weak homotopy equivalences by mapping spaces (Kerodon, Cor. 3.6.5.4,
tag 04HV). For a continuous map `f : Y → Z` the following are equivalent: (1) `f` is a weak homotopy
equivalence; (2) for every simplicial set `S`, postcomposition `Fun(S, Sing(Y)) ⟶ Fun(S, Sing(Z))` is a homotopy
equivalence of Kan complexes; (3) for every simplicial set `S`, `Hom_Top(|S|, Y)_• ⟶ Hom_Top(|S|, Z)_•` is a
homotopy equivalence of Kan complexes; (4) for every space `X` with `TauCeti.CWType X`,
`Hom_Top(X, Y)_• ⟶ Hom_Top(X, Z)_•` is a homotopy equivalence of Kan complexes. The route: (1) ⇒ (2) by 4.3.1,
since `Fun(S, −)` preserves homotopy equivalences; (2) ⇒ (1) with `S = Δ[0]`; (2) ⇔ (3) by the natural
isomorphism of 4.2.5; (4) ⇒ (3) by `SSet.cwType_toTop`; (3) ⇒ (4) by 4.5.3 (3), since a homotopy equivalence
`|S| → X` induces homotopy equivalences `Hom_Top(X, Y)_• → Hom_Top(|S|, Y)_•` compatible with `f` (4.0.1).

*Needs:* §4.0.1, §4.2.5, §4.3.1, §4.5.3.

**4.5.5.** Prove Milnor's comparison of homotopy categories (Kerodon, Thm 3.6.0.1, tag 012Z; HTT, Ex. 1.1.3.3,
p. 16). The functor `|−| : hKan ⥤ hTop` of 4.5.1 is fully faithful, and its essential image consists of the
spaces of CW type. Hence it induces an equivalence of categories `hKan ≌ hTop_CW`, with quasi-inverse induced by
`Sing`, unit the class of `u` and counit the class of `v`. The route: on morphisms the functor is `π₀(θ_{X,Y})`,
a bijection by 4.5.2; the essential image is given by 4.5.3 (2) ⇔ (4); for the quasi-inverse, `u_X` is a
homotopy equivalence for Kan `X` (4.4.1) and `v_T` is one for `T` of CW type (4.5.3).

*Needs:* §4.0.2, §4.4.1, §4.5.1, §4.5.2, §4.5.3.

**4.5.6.** Prove that `hKan` is the localization of topological spaces at the weak homotopy equivalences (Kerodon,
Cor. 3.6.5.6, tag 014C). The functor `TopCat ⥤ hKan`, `T ↦ Sing(T)`, is a localization functor for the class
`TauCeti.TopCat.weakEquivalences` (`Functor.IsLocalization`). Equivalently, for every category `C`, writing `E'`
for the full subcategory of `TopCat ⥤ C` on the functors inverting weak homotopy equivalences: (a) for `F ∈ E'` the
composite of `|−| : Kan ⥤ TopCat` with `F` factors uniquely through `Kan ⥤ hKan`, as `F̄`; (b) `F ↦ F̄` is an
equivalence of categories from `E'` to `hKan ⥤ C`. The route: let `E` be the full subcategory of `Kan ⥤ C` on the
functors inverting homotopy equivalences, equivalent to `hKan ⥤ C` by §1.1 (tag 012V). Precomposition with `|−|`
maps `E'` to `E` by the realization criterion, precomposition with `Sing` maps `E` to `E'` by 4.3.1, and the two
are mutually inverse equivalences: whiskering with `v` is an isomorphism on `E'` by the counit theorem, and
whiskering with `u` is an isomorphism on `E` by 4.4.1.

*Needs:* §4.3.1, §4.4.1, §4.4.2; the counit theorem (CharacteristicClasses C1.2); §1.1 (tag 012V); Mathlib
`CategoryTheory.Functor.IsLocalization`.

### 4.6 Serre fibrations

Serre fibrations are Tau Ceti's `TauCeti.TopCat.serreFibrations` (`TauCeti/Topology/Homotopy/SerreFibration/`),
the `MorphismProperty TopCat` of maps with the right lifting property against the inclusions `Dⁿ ⟶ Dⁿ ⊗ I` at
time `0`, for all disks `Dⁿ`; Kan fibrations are the maps of `SSet.modelCategoryQuillen.J.rlp`. The library
supplies: Serre fibrations are stable under base change (Kerodon, Rem. 3.6.6.3, tag 021T; the instance
`IsStableUnderBaseChange` and `TauCeti.TopCat.mem_serreFibrations_pullbackFst`), under composition (Kerodon, Rem.
3.6.6.4, tag 021U; the instance `IsMultiplicative`), under retracts and products; every Hurewicz fibration is a
Serre fibration (Kerodon, Rem. 3.6.6.9, tag 0220; `TauCeti.IsHurewiczFibration.mem_serreFibrations`); a locally
trivial map, in particular the projection of a fibre bundle, is a Serre fibration, with no hypothesis on the
base (Kerodon, Cor. 3.6.6.11, tag 0224; `TauCeti.TopCat.mem_serreFibrations_of_exists_trivialization`,
`TauCeti.TopCat.mem_serreFibrations_proj`); and a Serre fibration has the homotopy lifting property for every
CW complex, relative to a subcomplex (`TauCeti.TopCat.exists_lift_relCWComplex_of_mem_serreFibrations`). The
long exact sequence of homotopy groups of a Serre fibration is in
`TauCeti/Topology/Homotopy/SerreFibration/Exact.lean`.

**4.6.1.** Prove that Tau Ceti's Serre fibrations are Kerodon's (Kerodon, Def. 3.6.6.1, tag 021R; Ex. 3.6.6.2,
tag 021S). A morphism `q : X ⟶ S` of `TopCat.{u}` belongs to `TauCeti.TopCat.serreFibrations` if and only if, for
every `n ≥ 0`, every commutative square from the inclusion `{0} × |Δⁿ| → [0, 1] × |Δⁿ|` to `q` has a diagonal
lift. For every space `X` the map `X → pt` is a Serre fibration. The route: `TauCeti.TopCat.mem_serreFibrations_iff`
expresses membership through homotopy lifting for the closed unit balls, and `|Δⁿ|` is homeomorphic to the
`n`-disk (`SSet.toTopStdSimplexIsoDisk`, `SimplexCategory.toTopHomeo`); lifting problems against a space
homeomorphic to a test space are equivalent. For `X → pt` use `TauCeti.TopCat.mem_serreFibrations_fst`.

*Needs:* Tau Ceti `TauCeti.TopCat.serreFibrations`, `TauCeti.TopCat.mem_serreFibrations_iff`,
`TauCeti.TopCat.mem_serreFibrations_fst`, `SSet.toTopStdSimplexIsoDisk`
(`TauCeti/AlgebraicTopology/SimplicialSet/Realization/Boundary.lean`); AlgebraicTopology supplier contract for
Serre fibrations.

**4.6.2.** Prove that a map is a Serre fibration if and only if its singular map is a Kan fibration (Kerodon,
Prop. 3.6.6.5, tag 021V; Rem. 3.6.6.6, tag 021W; Exerc. 3.6.6.7, tag 021X). For a morphism `q : X ⟶ S` of
`TopCat.{u}`: (1) `q` is a Serre fibration if and only if `Sing(q) : Sing(X) ⟶ Sing(S)` is a Kan fibration; (2)
for `s ∈ S` the fibre of `Sing(q)` over the vertex `s` is `Sing` of the fibre `q⁻¹(s)`; (3) `q` is a Serre
fibration and a weak homotopy equivalence if and only if `Sing(q)` is a trivial Kan fibration, if and only if
`q` has the right lifting property against the maps `|∂Δ[n]| → |Δ[n]|` for all `n ≥ 0`. For `S = pt`, (1) recovers
`TopCat.kanComplex_toSSet_obj` (tag 021W). The route: by the adjunction `sSetTopAdj`, `Sing(q)` has the right
lifting property against a map `i` of simplicial sets exactly when `q` has it against `|i|`. If `Sing(q)` is a
Kan fibration, it lifts against the anodyne maps `Δ[n] ⟶ Δ[n] ⊗ Δ[1]` at the vertex `0` (Mathlib's
`SSet.anodyneExtensions`, stable under pushout-products with monomorphisms; §1.1, tag 014D), whose realizations
are the inclusions `{0} × |Δⁿ| → [0, 1] × |Δⁿ|` by 4.2.4; so `q` is a Serre fibration by 4.6.1. Conversely, for `0
≤ i ≤ n`, `n > 0`, the inclusion `|Λ[n, i]| → |Δ[n]|` is a retract in `Arrow TopCat` of `{0} × |Δⁿ| → [0, 1] × |Δⁿ|`
through the maps `(c, id)` and `h` of Kerodon's proof, where `c(t) = min_{j ≠ i} t_j` and `h(s, t) = t − λ·(1, …, 1)
+ (n + 1)λ·e_i` with `λ = max(0, c(t) − s)`; a Serre fibration lifts against retracts of the test maps. (2)
`Sing` is a right adjoint. (3) by (1), 4.3.1 and the characterization of trivial Kan fibrations among Kan
fibrations of Kan complexes (Part InfinityCategoryFoundations §1.2; Kerodon, Prop. 3.2.7.2, tag 00X1),
applied to the Kan fibration `Sing(q)` between the Kan complexes `Sing(X)` and `Sing(S)`.

*Needs:* §4.2.4, §4.3.1, §4.6.1; Mathlib `sSetTopAdj`, `SSet.anodyneExtensions`,
`SSet.anodyneExtensions_pushoutObjObjι`, `SSet.modelCategoryQuillen.J`; Tau Ceti `SSet.isClosedEmbedding_toTop_map`
(realizations of horns as subspaces of the simplex); Part InfinityCategoryFoundations §1.2 (tag 00X1).

**4.6.3.** Prove the homotopy extension lifting property (Kerodon, Cor. 3.6.6.8, tag 021Y). For a morphism
`q : X ⟶ S` of `TopCat.{u}` the following are equivalent: (1) `q` is a Serre fibration; (2) for every simplicial
set `B`, `q` has the right lifting property against `{0} × |B| → [0, 1] × |B|`; (3) for every monomorphism of
simplicial sets `A ⟶ B`, `q` has the right lifting property against the inclusion
`({0} × |B|) ∪_{{0} × |A|} ([0, 1] × |A|) → [0, 1] × |B|`. The route: (3) ⇒ (2) with `A = ∅` and (2) ⇒ (1) with
`B = Δ[n]` by 4.6.1. (1) ⇒ (3): by 4.2.4 (homeomorphisms `|K ⊗ Δ[1]| ≃ |K| × [0, 1]`, compatible with the
pushout because realization preserves colimits) the lifting problem is the image under realization of the
pushout-product of `A ⟶ B` with the vertex `Δ[0] ⟶ Δ[1]`, which is anodyne
(`SSet.anodyneExtensions_pushoutObjObjι`; §1.1, tag 014D); transpose along `sSetTopAdj` and apply 4.6.2 (1).

*Needs:* §4.2.4, §4.6.1, §4.6.2; Mathlib `SSet.anodyneExtensions_pushoutObjObjι`.

**4.6.4.** Prove that being a Serre fibration is local on the base (Kerodon, Prop. 3.6.6.10, tag 0221). Let
`q : X ⟶ S` be a morphism of `TopCat.{u}`. Suppose every point of `S` has an open neighbourhood `U` such that the
restriction `q⁻¹(U) ⟶ U` of `q` is a Serre fibration. Then `q` is a Serre fibration. Conversely the restriction
of a Serre fibration to any subset of the base is a Serre fibration
(`TauCeti.TopCat.mem_serreFibrations_restrictPreimage`). The route: by
`TauCeti.TopCat.mem_serreFibrations_iff_cube` it suffices to lift homotopies `I × Iⁿ → S` of cubes. By the
Lebesgue number lemma the cube `I × Iⁿ` is subdivided into finitely many boxes each mapped into one of the open
sets `U`; the lift is built box by box in lexicographic order, each step being a relative lifting problem for
a box with a lift prescribed on its bottom and on part of its sides, solved in the Serre fibration over `U` by
`TauCeti.TopCat.exists_lift_openBox_of_mem_serreFibrations`. This is the argument of
`TauCeti/Topology/Homotopy/SerreFibration/FiberBundle.lean` with "trivial over `U`" replaced by "a Serre
fibration over `U`", and it follows Kerodon's proof with cubes in place of iterated subdivisions of simplices.

*Needs:* Tau Ceti `TauCeti.TopCat.mem_serreFibrations_iff_cube`,
`TauCeti.TopCat.exists_lift_openBox_of_mem_serreFibrations`
(`TauCeti/Topology/Homotopy/SerreFibration/RelativeCube.lean`),
`TauCeti.TopCat.mem_serreFibrations_restrictPreimage`.

### Examples

- `Δ[n]` is finite although it has infinitely many simplices: it has `2^{n+1} − 1` nondegenerate simplices
  (Kerodon, Ex. 3.6.1.2, tag 0132). `Δ[0]` has exactly one nondegenerate simplex and one simplex in every
  dimension; counting all simplices would make no nonempty simplicial set finite.
- The nerve of `ℕ` and the constant simplicial set on an infinite set are not finite: the first is not
  finite-dimensional, the second has infinitely many vertices. Their realizations, a half-line-like CW complex
  with cells in every dimension and an infinite discrete space, are not compact, in accordance with 4.1.7. For
  the infinite discrete `X`, `Hom(X, −)` does not commute with the filtered colimit of the finite subsets of `X`:
  the identity of `X` does not factor through a finite stage (4.1.4).
- Drinfeld's description for `X = Δ[1]`: for `S` with `m + 2` elements, `|Δ¹|_S = {(t₀, t₁) : t₀ ∈ S}` has `m + 2`
  points, matching the `m + 2` monotone maps `⦋m⦌ → ⦋1⦌`; the colimit over `S` is the interval `[0, 1]` (4.2.2).
- The comparison `|X ⊗ Y| → |X| × |Y|` is a continuous bijection which is not a homeomorphism in general (Kerodon,
  Warn. 3.6.2.3, tag 013F): Dowker's example is a product of two one-dimensional simplicial sets, one with
  countably many and one with continuum many edges at a common vertex. For `Y = Δ[1]` it is a homeomorphism for
  every `X` (4.2.4).
- Let `X` be a space all of whose paths are constant, for instance the rationals or the Cantor set, and `X^δ`
  the same set with the discrete topology. The identity `X^δ → X` induces an isomorphism on singular simplicial
  sets (`TopCat.toSSetIsoConst` for totally disconnected `X`), so it is a weak homotopy equivalence; it is a
  homotopy equivalence only if `X` is discrete (Kerodon, Ex. 3.6.3.7, tag 013W).
- The CW hypothesis in Whitehead's theorem is necessary (Kerodon, Warn. 3.6.3.9, tag 013Y): for the Cantor set
  `T` the counit `|Sing(T)| → T` is a weak homotopy equivalence from a discrete space and is not a homotopy
  equivalence, so `T` is not of CW type by 4.5.3. The Warsaw circle
  (`TauCeti/AlgebraicTopology/WarsawCircle/`) is weakly contractible and not contractible.
- `∂Δ[2]` is not weakly contractible (`SSet.not_isWeaklyContractible_boundary_two`) and `|∂Δ[2]|` is a circle,
  which is not contractible; `Δ[n]` is weakly contractible and `|Δ[n]|` is contractible (4.4.3). The empty map
  `∅ → pt` is not a weak homotopy equivalence, in either category.
- A Serre fibration need not be a Hurewicz fibration (Kerodon, Rem. 3.6.6.9, tag 0220). A covering map and
  the projection of any fibre bundle are Serre fibrations over an arbitrary base
  (`IsCoveringMap.mem_serreFibrations`, `TauCeti.TopCat.mem_serreFibrations_proj`).

### Dependencies

From Mathlib the layer uses `SSet.toTop`, `TopCat.toSSet`, `sSetTopAdj`, `SSet.Finite` with its closure
properties and the finite presentability of finite simplicial sets, `SSet.Subcomplex`, `SSet.anodyneExtensions`
with the pushout-product theorem, `SSet.modelCategoryQuillen.J` and its small object argument,
`CategoryTheory.SimplicialCategory`, and `Functor.IsLocalization`. From Tau Ceti it uses the CW structure and
Hausdorff property of realizations and the compact-support lemma (`Realization/CWComplex.lean`), the realization
of simplicial homotopies (`PrismRealization.lean`), weak homotopy equivalences of simplicial sets and their
realizations, the Kan property and homotopy groups of singular simplicial sets, weak homotopy equivalences of
spaces, Whitehead's theorem for spaces of CW type, `SimplicialHomotopyCategory`, and Serre fibrations. From
ModelCategoryTheory it uses Part KanQuillen §3.2.2, §3.2.3 (Whitehead's theorem for Kan complexes, trivial Kan
fibrations between Kan complexes). From Layer 1 of this Part it uses homotopies, `hKan` and
its universal property, homotopy equivalences, and fibrant replacement. From other roadmaps it uses
AlgebraicTopology §4.7 (CW structure on realizations) and §8.2 (the realization-unit theorem for Kan complexes
and the comparison of simplicial with topological homotopy groups), and it shares the counit theorem with
CharacteristicClasses C1.2; GeneralizedCohomology G2.1 owns the product comparison in compactly generated spaces
and the Quillen equivalence between simplicial sets and topological spaces.

## Layer 5: Inner fibrations

This layer develops the relative form of the notion of ∞-category (source: Kerodon §4.1). A morphism of simplicial
sets is an inner fibration when it has the right lifting property against the inner horn inclusions
`Λ[n, i] ⊆ Δ[n]`, `0 < i < n`; over `Δ[0]` this is the condition that the source is an ∞-category
(`SSet.Quasicategory`). Section 5.1 records the closure properties of inner fibrations and the criterion that a map
is an inner fibration exactly when its pullback to every simplex of the base is an ∞-category. Section 5.2 builds
the theory of subcategories of an ∞-category: a subcategory is a simplicial subset whose inclusion is an inner
fibration, subcategories of C correspond bijectively to subcategories of the homotopy category hC, a subcategory is
determined by its objects and morphisms, and full and replete subcategories are the subcategories determined by
their objects, respectively closed under isomorphism. Section 5.3 treats inner anodyne morphisms and the weak
factorization system they form with the inner fibrations, Section 5.4 the exponentiation properties of inner
fibrations, and Section 5.5 the inner covering maps, the maps with unique lifts against inner horn inclusions.

Most of the lifting calculus exists in the libraries: Mathlib defines `SSet.innerFibrations`, `SSet.InnerFibration`
and `SSet.innerAnodyneExtensions`, and proves the pushout-product and pullback-hom theorems for them; Tau Ceti
supplies the weak factorization system, the trivial-fibration form of the pullback-hom theorem, the full simplicial
subset spanned by a set of vertices, and the relative functor complexes. The layer cites these and specifies what
is absent: descent and limit statements for inner fibrations, the whole theory of non-full subcategories, the
compatibility of the factorization with filtered colimits, Joyal's `Λ[2, 1]` criterion in relative form, and inner
covering maps. Three facts of Kerodon §1.5 about spines and generators of the inner anodyne class are stated in
§5.0.

### 5.0 Prerequisites

**5.0.1.** Define the spine `Spine[n] ⊆ Δ[n]` (Kerodon, Example 1.5.7.7, tag 00JA): the simplicial subset of
`Δ[n]` whose k-simplices are the monotone maps `σ : [k] → [n]` with `σ(k) ≤ σ(0) + 1`; it consists of all vertices
of `Δ[n]` and the edges `j − 1 → j`, `1 ≤ j ≤ n`, with their degeneracies. Prove that the inclusion
`Spine[n] ⊆ Δ[n]` is inner anodyne for every `n ≥ 0`. API: `Spine[0] = Δ[0]`, `Spine[1] = Δ[1]`,
`Spine[2] = Λ[2, 1]`; for every simplicial set X, maps `Spine[n] → X` correspond bijectively and naturally in X to
paths of length n in X (Mathlib `SSet.Path X n`), in such a way that restriction of an n-simplex along
`Spine[n] ⊆ Δ[n]` is Mathlib's `SSet.spine`; consequently X is strict Segal (`SSet.IsStrictSegal`) exactly when
every map `Spine[n] → X` extends uniquely to `Δ[n]`. The route: the nondegenerate simplices of `Δ[n]` outside
the spine are the subsets `S ⊆ [n]` that are neither a point nor a pair `{j − 1, j}`; with `a = min S`, pairing
S with the symmetric difference `S △ {a + 1}` is a proper regular pairing in which the vertex `a + 1` is neither
the least nor the greatest vertex of the larger simplex, so Mathlib's
`SSet.Subcomplex.Pairing.innerAnodyneExtensions` applies.

*Needs:* Mathlib `SSet.Subcomplex`, `SSet.Path`, `SSet.spine`, `SSet.IsStrictSegal`,
`SSet.innerAnodyneExtensions`, `SSet.Subcomplex.Pairing.innerAnodyneExtensions`.

**5.0.2.** Prove that for an ∞-category C the canonical map `C → N(hC)` (the unit `nerveAdjunction.unit.app C` of
Mathlib's adjunction, with target `nerve C.HomotopyCategory`) is surjective on n-simplices for every `n ≥ 0`
(Kerodon, Remark 1.5.7.10, tag 01C4). The route: by §5.0.1 restriction to the spine is surjective for C and
bijective for the nerve, so it suffices to lift a composable sequence of n morphisms of hC to a composable
sequence of edges of C, which is the surjectivity of `SSet.HomotopyCategory.homMk` on edges
(`SSet.HomotopyCategory.homMk_surjective`).

*Needs:* §5.0.1; Mathlib `CategoryTheory.nerveAdjunction`, `SSet.HomotopyCategory`; Tau Ceti
`SSet.HomotopyCategory.homMk_surjective`.

**5.0.3.** Prove Joyal's generation lemma (Kerodon, Lemma 1.5.6.9, tag 007F): the class
`SSet.innerAnodyneExtensions` is the weakly saturated class generated by the inclusions
`(Δ[m] × Λ[2, 1]) ∪ (∂Δ[m] × Δ[2]) ⊆ Δ[m] × Δ[2]`, `m ≥ 0`; equivalently a morphism of simplicial sets has the
right lifting property against all these inclusions if and only if it is an inner fibration. The route: each such
inclusion is inner anodyne by Mathlib's `SSet.innerAnodyneExtensions_unionProd_ι`; conversely, for `0 < i < n` the
horn inclusion `Λ[n, i] ⊆ Δ[n]` is a retract of `(Δ[n] × Λ[2, 1]) ∪ (Λ[n, i] × Δ[2]) ⊆ Δ[n] × Δ[2]`, through
the maps `Δ[n] → Δ[n] × Δ[2] → Δ[n]` induced by the monotone maps `s : [n] → [n] × [2]`,
`s(j) = (j, 0)` for `j < i`, `(j, 1)` for `j = i`, `(j, 2)` for `j > i`, and `r : [n] × [2] → [n]`,
`r(j, 0) = j` for `j < i` and `i` otherwise, `r(j, 1) = i`, `r(j, 2) = j` for `j > i` and `i` otherwise; and
the latter inclusion lies in the class generated by the displayed ones because the class of monomorphisms
`A ⊆ B` for which `(B × Λ[2, 1]) ∪ (A × Δ[2]) ⊆ B × Δ[2]` lies in it is weakly saturated and contains the
boundary inclusions (source: Kerodon's proof of Lemma 1.5.6.9).

*Needs:* Mathlib `SSet.innerAnodyneExtensions`, `SSet.innerAnodyneExtensions_unionProd_ι`,
`SSet.Subcomplex.unionProd`, `SSet.innerAnodyneExtensions_eq_retracts_transfiniteCompositions`,
`MorphismProperty.rlp`, `MorphismProperty.llp`.

### 5.1 Inner fibrations of simplicial sets

The definition and most of its formal properties are the library's. A morphism `q : X → S` is an inner fibration
(Kerodon, Def. 4.1.1.1, tag 01BA) when it lies in Mathlib's `SSet.innerFibrations`, the class
`SSet.innerHornInclusions.rlp`; the class `SSet.InnerFibration q` carries this as an instance, and Tau Ceti's
`SSet.mem_innerFibrations_iff` unfolds it into lifting against each `Λ[n + 2, i]`, `0 < i < n + 2`. The following
are supplied. The projection `X → Δ[0]` is an inner fibration if and only if X is an ∞-category (Kerodon,
Example 4.1.1.2, tag 01BB): `SSet.quasicategory_iff_of_isTerminal`. A map q is an inner fibration if and only if
`qᵒᵖ` is (Kerodon, Remark 4.1.1.3, tag 01CB): `SSet.innerFibration_opFunctor_map_iff`. Inner fibrations are
closed under retracts (Kerodon, Remark 4.1.1.4, tag 01BD), base change (first half of Kerodon, Remark 4.1.1.5,
tag 01BE; `SSet.InnerFibration.of_isPullback`, `SSet.Subcomplex.innerFibration_fromPreimage`) and composition
(Kerodon, Remark 4.1.1.8, tag 01BH), and contain the isomorphisms: these are the instances
`IsStableUnderRetracts`, `IsStableUnderBaseChange`, `IsMultiplicative`, `RespectsIso` derived for
`SSet.innerFibrations`. The fibers of an inner fibration over vertices are ∞-categories (Kerodon, Remark 4.1.1.6,
tag 01BF): `SSet.fiber.quasicategory`. The source of an inner fibration with target an ∞-category is an
∞-category (Kerodon, Remark 4.1.1.9, tag 01BJ): `SSet.quasicategory_of_innerFibration`. A map from a simplicial
set X to the nerve of a category is an inner fibration if and only if X is an ∞-category (Kerodon,
Prop. 4.1.1.10, tag 01BK; HTT, Prop. 2.3.1.5, p. 97): Tau Ceti's instance `SSet.innerFibration_of_isStrictSegal`
gives this for every strict Segal target, and the converse is `SSet.quasicategory_of_innerFibration`. In
particular the nerve of a functor between categories is an inner fibration (Kerodon, Cor. 4.1.1.11, tag 01NP;
HTT, Example 2.3.0.1, p. 96), and so is the canonical map `C → N(hC)` for an ∞-category C (Kerodon,
Example 4.1.1.12, tag 01CC). Left fibrations and right fibrations are inner fibrations by Tau Ceti's instances.

**5.1.1.** Prove that inner fibrations descend along surjective base change (second half of Kerodon,
Remark 4.1.1.5, tag 01BE): given a pullback square of simplicial sets with horizontal maps `X' → X` and
`f : S' → S` and vertical maps `q' : X' → S'` and `q : X → S`, if `q'` is an inner fibration and f is an
epimorphism (surjective on simplices in every dimension), then q is an inner fibration. The route: an n-simplex
of S lifts to an n-simplex of `S'`; a lifting problem for q against `Λ[n, i] ⊆ Δ[n]` then lifts, through the
universal property of the pullback, to a lifting problem for `q'`, whose solution composed with `X' → X` solves
the given one.

*Needs:* Mathlib `SSet.InnerFibration`, `CategoryTheory.IsPullback`.

**5.1.2.** Prove that inner fibrations are closed under filtered colimits in the arrow category (Kerodon,
Remark 4.1.1.7, tag 01BG): for every small filtered category J, the class `SSet.innerFibrations` is stable under
colimits of shape J (`MorphismProperty.IsStableUnderColimitsOfShape`). Record the consequence that a filtered
colimit of ∞-categories is an ∞-category. The route: `Λ[n, i]` and `Δ[n]` are finitely presentable simplicial
sets, so every lifting problem against the colimit arrow factors through one stage of the diagram, where it has
a solution; state and prove the lemma in the generality of `I.rlp` for a class I of morphisms between finitely
presentable objects of a category with filtered colimits.

*Needs:* Mathlib `SSet.innerFibrations`, `CategoryTheory.IsFinitelyPresentable` and its instances for horns and
standard simplices, `MorphismProperty.IsStableUnderColimitsOfShape`.

**5.1.3.** Prove that inner fibrations are closed under limits of towers, small products and small coproducts
(Kerodon, Remark 4.1.1.14, tag 0225). (a) For an inverse system `⋯ → X(2) → X(1) → X(0)` of simplicial sets in
which every transition map is an inner fibration, each projection `lim X(n) → X(m)` is an inner fibration; in
particular, if some `X(m)` is an ∞-category then so is `lim X(n)`. (b) A product of a small family of inner
fibrations `q_a : X_a → S_a` is an inner fibration `∏ X_a → ∏ S_a`, and a product of ∞-categories is an
∞-category. (c) A coproduct of a small family of inner fibrations is an inner fibration `∐ X_a → ∐ S_a`, and a
coproduct of ∞-categories is an ∞-category. The route: (a) and (b) hold for every class of the form `I.rlp`
(solve the lifting problem stage by stage, respectively factor by factor); (c) holds because `Δ[n]` is connected,
so every simplex of a coproduct lies in one summand.

*Needs:* Mathlib `SSet.innerFibrations`, `MorphismProperty.rlp` and its stability instances.

**5.1.4.** Prove the simplexwise criterion for inner fibrations (Kerodon, Remark 4.1.1.13, tag 01BL): for a
morphism `q : X → S` of simplicial sets the following are equivalent: (1) q is an inner fibration; (2) for every
`n ≥ 0` and every simplex `σ : Δ[n] → S`, the projection `Δ[n] ×_S X → Δ[n]` is an inner fibration; (3) for
every `n ≥ 0` and every simplex `σ : Δ[n] → S`, the fiber product `Δ[n] ×_S X` is an ∞-category. The route:
(1) ⇒ (2) is base change; (2) ⇒ (1) because a lifting problem against `Λ[n, i] ⊆ Δ[n]` over σ is a lifting
problem for the pullback of q along σ; (2) ⇔ (3) is the criterion for maps into the strict Segal simplicial set
`Δ[n]` (`SSet.innerFibration_of_isStrictSegal`, `SSet.stdSimplex.isStrictSegal`,
`SSet.quasicategory_of_innerFibration`).

*Needs:* Mathlib `SSet.InnerFibration`, `SSet.quasicategory_of_innerFibration`; Tau Ceti
`SSet.InnerFibration.of_isPullback`, `SSet.innerFibration_of_isStrictSegal`, `SSet.stdSimplex.isStrictSegal`.

### 5.2 Subcategories of ∞-categories

Simplicial subsets are Mathlib's `SSet.Subcomplex`; the inverse image of a simplicial subset `A ⊆ S` under
`f : X → S` is `A.preimage f`, and the inclusion is `A.ι`. For an ∞-category C, the homotopy category hC is
Mathlib's `C.HomotopyCategory`, the canonical map `C → N(hC)` is `nerveAdjunction.unit.app C`, objects of C are
vertices, morphisms of C are edges (`SSet.Edge x y`, or 1-simplices), a 2-simplex witnessing h as a composition
of g and f is a term of `SSet.Edge.CompStruct f g h`, and two morphisms `f, g : x → y` are homotopic when
`SSet.Edge.CompStruct f (SSet.Edge.id y) g` is nonempty, equivalently when they have the same class in hC
(`SSet.HomotopyCategory.homMk_eq_homMk_iff`).

**5.2.1.** Define subcategories of an ordinary category (Kerodon, Remark 4.1.2.1, tag 01CE). A subcategory D' of
a category D is a collection of objects of D together with a collection of morphisms of D such that: the source
and target of every morphism of D' are objects of D'; the identity of every object of D' is a morphism of D';
the composite of two composable morphisms of D' is a morphism of D'. It is a structure on D in the manner of
Mathlib's `CategoryTheory.Subgroupoid`, not a category equipped with a functor. API:
- the category underlying D' (objects and morphisms are subtypes) and its inclusion functor into D, which is
  faithful and injective on objects; conversely a faithful functor injective on objects has an image subcategory
  through which it factors by an isomorphism of categories;
- subcategories of D form a complete lattice under inclusion, with intersections computed on objects and on
  morphisms; the largest element is D and the least is empty;
- the subcategory generated by a collection of objects and a collection of morphisms;
- the full subcategory on a collection of objects (`CategoryTheory.ObjectProperty`), and the predicate "D' is
  full" (every morphism of D between objects of D' is in D'), which holds exactly for these; the comparison of
  the underlying category with `ObjectProperty.FullSubcategory`;
- the wide subcategory on a multiplicative `CategoryTheory.MorphismProperty` and the comparison with
  `CategoryTheory.WideSubcategory`;
- the predicate "D' is replete": every isomorphism of D whose target is an object of D' is a morphism of D';
  then the same holds for isomorphisms whose source is in D', and the inverse of an isomorphism of D lying in D'
  lies in D';
- the inverse image of a subcategory under a functor, its compatibility with composition of functors, with
  intersections, with fullness and with repleteness; the opposite subcategory of `Dᵒᵖ`; products;
- the nerve `N(D') ⊆ N(D)` as a simplicial subset of `nerve D`: the simplices `[n] → D` all of whose objects and
  morphisms are in D'; it is the image of the nerve of the inclusion functor, which is a monomorphism, and it is
  compatible with inverse images, intersections and opposites.

*Needs:* Mathlib `CategoryTheory.ObjectProperty`, `CategoryTheory.MorphismProperty`,
`CategoryTheory.WideSubcategory`, `CategoryTheory.nerve`, `SSet.Subcomplex`.

**5.2.2.** Define subcategories of an ∞-category (Kerodon, Def. 4.1.2.2, tag 01CF; HTT, §1.2.11, p. 44). For
an ∞-category C, a simplicial subset `C' ⊆ C` is a subcategory when the inclusion `C' ⊆ C` is an inner
fibration. State the predicate for a simplicial subset of an arbitrary simplicial set. API:
- a subcategory of an ∞-category is an ∞-category (Kerodon, Remark 4.1.2.3, tag 01CG);
- `C' ⊆ C` is a subcategory if and only if every n-simplex of C, `n ≥ 2`, whose restriction to some inner horn
  `Λ[n, i]` lies in C' lies in C'; equivalently the inclusion has unique lifts against inner horn inclusions
  (Kerodon, Example 4.1.5.6, tag 022C);
- inverse images (Kerodon, Remark 4.1.2.6, tag 01CK): for a morphism `F : C → D` and a subcategory `D' ⊆ D`,
  `F⁻¹(D')` is a subcategory of C;
- C is a subcategory of itself; an intersection of any family of subcategories is a subcategory; a subcategory
  of a subcategory is a subcategory; `C'ᵒᵖ ⊆ Cᵒᵖ` is a subcategory if and only if `C' ⊆ C` is; a product of
  subcategories is a subcategory of the product; the image of a subcategory under an isomorphism of simplicial
  sets is a subcategory;
- composition (Kerodon, Remark 4.1.2.7, tag 01CL): if a 2-simplex σ of C witnesses h as a composition of g and
  f, and f and g belong to C', then σ and h belong to C';
- homotopy (Kerodon, Remark 4.1.2.8, tag 01CM): if `f, g : x → y` are homotopic in C and f belongs to C', then
  g belongs to C' and f, g are homotopic in the ∞-category C';
- the core of an ∞-category (Tau Ceti `SSet.core`) is a subcategory (`InnerFibration X.core.ι`);
- nerves (Kerodon, Example 4.1.2.4, tag 01CH): for a category D and a subcategory `D' ⊆ D` (§5.2.1), the
  simplicial subset `N(D') ⊆ N(D)` is a subcategory of the ∞-category `N(D)`, because `N(D')` is isomorphic to
  the nerve of the category underlying D' and every map from an ∞-category to a nerve is an inner fibration
  (`SSet.innerFibration_of_isStrictSegal`).
A subcategory of an ∞-category is in general not the nerve of a category (Kerodon, Warning 4.1.2.5, tag 01CJ).

*Needs:* Mathlib `SSet.Subcomplex`, `SSet.InnerFibration`, `SSet.Edge.CompStruct`; Tau Ceti
`SSet.Subcomplex.innerFibration_fromPreimage`, `SSet.innerFibration_opFunctor_map_iff`, `SSet.core`.

**5.2.3.** Prove that membership in a subcategory is detected on edges (Kerodon, Remark 4.1.2.9, tag 01CN). Let
C be an ∞-category, `C' ⊆ C` a subcategory and `σ : Δ[n] → C` an n-simplex with `n > 0`. The following are
equivalent: (1) σ is contained in C'; (2) for all `0 ≤ i < j ≤ n` the edge `σ|{i < j}` is contained in C';
(3) for all `1 ≤ j ≤ n` the edge `σ|{j − 1 < j}` is contained in C'. Consequently a map `f : K → C` from a
simplicial set factors through C' if and only if it carries every vertex of K to a vertex of C' and every edge
of K to an edge of C', and two subcategories of C with the same vertices and the same edges are equal. The
route: (3) ⇒ (1) is the unique lifting of the inclusion `C' ⊆ C` against the inner anodyne inclusion
`Spine[n] ⊆ Δ[n]` of §5.0.1.

*Needs:* §5.0.1, §5.2.2; Mathlib `SSet.innerAnodyneExtensions`.

**5.2.4.** Construct the subcategory of the homotopy category determined by a subcategory (Kerodon, proof of
Prop. 4.1.2.10, tag 01CP). For an ∞-category C and a subcategory `C' ⊆ C`, the functor `hC' → hC` induced by the
inclusion is injective on objects and faithful; its image is the subcategory `h(C') ⊆ hC` (§5.2.1) whose objects
are the vertices of C' and whose morphisms are the homotopy classes of the edges of C', and `hC' → h(C')` is an
isomorphism of categories. An edge of C belongs to C' if and only if its homotopy class is a morphism of
`h(C')`. The route: faithfulness is the homotopy clause of §5.2.2 (two edges of C' homotopic in C are homotopic
in C'); the last assertion is the same clause read in the other direction.

*Needs:* §5.2.1, §5.2.2; Mathlib `SSet.HomotopyCategory`, `SSet.mapHomotopyCategory`; Tau Ceti
`SSet.HomotopyCategory.homMk_surjective`, `SSet.HomotopyCategory.homMk_eq_homMk_iff`.

**5.2.5.** Prove the classification of subcategories (Kerodon, Prop. 4.1.2.10, tag 01CP; HTT, §1.2.11, p. 44).
Let C be an ∞-category and `F : C → N(hC)` the canonical map. The construction `D ↦ F⁻¹(N(D))` is an isomorphism
of partially ordered sets from the subcategories of the ordinary category hC (§5.2.1) to the subcategories of
the ∞-category C (§5.2.2), with inverse `C' ↦ h(C')` (§5.2.4). It commutes with intersections, and for a functor
`G : C → E` of ∞-categories and a subcategory `D ⊆ hE` the inverse image under G of the subcategory of E
corresponding to D corresponds to the inverse image of D under `hG`. The route: `N(D) ⊆ N(hC)` is a subcategory
by the nerve clause of §5.2.2, so `F⁻¹(N(D))` is one; D is recovered from
`F⁻¹(N(D))` because F is surjective on simplices (§5.0.2); and `C' = F⁻¹(N(h(C')))` because both sides are
subcategories of C with the same vertices and, by the last assertion of §5.2.4, the same edges (§5.2.3).

*Needs:* §5.0.2, §5.2.1–§5.2.4; Mathlib `CategoryTheory.nerveAdjunction`, `SSet.Subcomplex.preimage`.

**5.2.6.** Prove that subcategories of the nerve of a category are nerves of subcategories (Kerodon,
Cor. 4.1.2.11, tag 01CQ). For a category D, the construction `D' ↦ N(D')` is an isomorphism of partially ordered
sets from the subcategories of D (§5.2.1) to the subcategories of the ∞-category `N(D)` (§5.2.2). The route: the
map is well defined by the nerve clause of §5.2.2 and injective because D' is read off from the vertices and
edges of `N(D')`; for a subcategory `A ⊆ N(D)`, the vertices and edges of A form a subcategory D' of D by the
composition clause of §5.2.2 (a 2-simplex of a nerve is determined by its two outer edges), and `A = N(D')` by
§5.2.3. Under the equivalence `h(N(D)) ≌ D` (Tau Ceti `SSet.nerveHomotopyCategoryEquiv`) this is the
classification of §5.2.5.

*Needs:* §5.2.1, §5.2.2, §5.2.3; Tau Ceti `SSet.innerFibration_of_isStrictSegal`.

**5.2.7.** Prove the criterion for a collection of objects and morphisms to form a subcategory (Kerodon,
Cor. 4.1.2.12, tag 01CR). Let C be an ∞-category, S a set of objects of C and T a set of morphisms of C. There
is a subcategory `C' ⊆ C` whose vertices are the elements of S and whose edges are the elements of T if and only
if: (1) for each `x ∈ S` the identity (degenerate edge) `id_x` belongs to T; (2) the source and target of every
element of T belong to S; (3) every morphism of C homotopic to an element of T belongs to T; (4) for
`f : x → y` and `g : y → z` in T, some composition of g and f (the third edge of some 2-simplex with edges f and
g) belongs to T. In that case C' is unique. The route: necessity is §5.2.2; conversely (1), (2), (4) say that S
and the homotopy classes of elements of T form a subcategory D of hC, the subcategory of C corresponding to D
under §5.2.5 has vertex set S, and by (3) its edge set is T; uniqueness is §5.2.3.

*Needs:* §5.2.2, §5.2.3, §5.2.5.

**5.2.8.** Define the subcategory spanned by objects and morphisms (Kerodon, Def. 4.1.2.13, tag 01CS). For an
∞-category C and sets S of objects and T of morphisms satisfying conditions (1)–(4) of §5.2.7, the subcategory
of C spanned by the objects of S and the morphisms of T is the simplicial subset of C whose n-simplices are the
simplices all of whose vertices lie in S and all of whose edges lie in T. API:
- it is a subcategory of C with vertex set S and edge set T, and it is the subcategory corresponding under
  §5.2.5 to the subcategory of hC with objects S and morphisms the classes of elements of T;
- a map `f : K → C` factors through it if and only if f carries every vertex of K into S and every edge of K
  into T (Kerodon, Remark 4.1.2.14, tag 01CT);
- every subcategory of C is spanned by its vertices and its edges;
- when S is the set of all objects, condition (2) is empty and the result is the wide subcategory spanned by a
  class of morphisms containing the identities and closed under homotopy and composition; the core is the case
  where T is the set of isomorphisms;
- monotonicity in (S, T), intersections, inverse images along functors, opposites.

*Needs:* §5.2.3, §5.2.5, §5.2.7; Mathlib `SSet.Subcomplex`.

**5.2.9.** Define full simplicial subsets and full subcategories (Kerodon, Def. 4.1.2.15, tag 01CU;
Prop. 4.1.2.16, tag 01CV; Def. 4.1.2.17, tag 01CW). A simplicial subset `C' ⊆ C` of a simplicial set C is full
when every simplex of C all of whose vertices belong to C' belongs to C'. The full simplicial subset spanned by
a set S of vertices is Tau Ceti's `SSet.fullEnhancedSubcategory`, applied to the predicate of membership in S;
when C is an ∞-category it is called the full subcategory of C spanned by S. API:
- a simplicial subset is full if and only if it equals the full simplicial subset spanned by its vertices; so
  for every S there is exactly one full simplicial subset with vertex set S, and `S ↦` (full simplicial subset
  spanned by S) is an isomorphism of partially ordered sets from sets of vertices of C to full simplicial subsets
  of C;
- the inclusion of a full simplicial subset is an inner fibration (Tau Ceti instance for
  `(X.fullEnhancedSubcategory P).ι`), so a full simplicial subset of an ∞-category is a subcategory; it is the
  subcategory spanned (§5.2.8) by S and all morphisms between elements of S;
- a map `f : K → C` factors through the full simplicial subset spanned by S if and only if f carries every
  vertex of K into S (Kerodon, Remark 4.1.2.18, tag 01CX; `SSet.range_le_fullEnhancedSubcategory_iff`);
- the inclusion of a full simplicial subset has the right lifting property against every morphism `A → B` that
  is surjective on vertices (`SSet.hasLiftingProperty_fullEnhancedSubcategory_ι`), in particular against
  `∂Δ[n] ⊆ Δ[n]` for `n ≥ 1` and against all horn inclusions `Λ[n, i] ⊆ Δ[n]` with `n ≥ 2`;
- inverse images of full simplicial subsets are full, with vertex set the inverse image; intersections,
  opposites and products of full simplicial subsets are full; a full simplicial subset of a full simplicial
  subset is full; `SSet.fullEnhancedSubcategory_mono`, `SSet.fullEnhancedSubcategory_top`,
  `SSet.fullEnhancedSubcategory_bot`;
- for an ∞-category C, a subcategory `C' ⊆ C` is full if and only if every edge of C between vertices of C'
  belongs to C' (by §5.2.3), if and only if the corresponding subcategory of hC (§5.2.5) is full.

*Needs:* §5.2.2, §5.2.3, §5.2.5; Tau Ceti `SSet.fullEnhancedSubcategory` and the lemmas named above.

**5.2.10.** Prove that full subcategories of a nerve are nerves of full subcategories (Kerodon, Remark 4.1.2.19,
tag 01CY). For a category D, `D' ↦ N(D')` is a bijection from the full subcategories of D to the full
subcategories of `N(D)`; for a property P of objects of D, the nerve of `P.FullSubcategory` is identified with
the full simplicial subset of `N(D)` spanned by the objects satisfying P by Tau Ceti's
`CategoryTheory.ObjectProperty.nerveFullSubcategoryIso`. The route: §5.2.6 together with the last clause of
§5.2.9.

*Needs:* §5.2.6, §5.2.9; Tau Ceti `CategoryTheory.ObjectProperty.nerveFullSubcategoryIso`.

**5.2.11.** Define replete subcategories (Kerodon, Example 4.4.1.12, tag 01EX, conditions (2) and (3)). A
subcategory `C' ⊆ C` of an ∞-category is replete when every isomorphism `u : x → y` of C whose target y belongs
to C' belongs to C'. Isomorphisms of C are the edges satisfying Tau Ceti's `SSet.Edge.IsEquivalence`,
equivalently the edges whose class in hC is an isomorphism
(`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`). API:
- `C'` is replete if and only if every isomorphism of C whose source belongs to C' belongs to C', if and only
  if the corresponding subcategory of hC (§5.2.5) is replete in the sense of §5.2.1;
- a full subcategory is replete if and only if its set of objects is closed under isomorphism in C: an object
  isomorphic to an object of C' belongs to C';
- an edge of a replete subcategory C' is an isomorphism of C' if and only if it is an isomorphism of C; for a
  full subcategory this holds without repleteness (`SSet.Edge.isEquivalence_map_fullEnhancedSubcategory_ι_iff`);
- inverse images, intersections and opposites of replete subcategories are replete; C is replete in itself; the
  core of C is a replete subcategory;
- the replete full subcategory generated by a set S of objects: the full subcategory spanned by the objects
  isomorphic to an element of S.
The equivalence of repleteness with the inclusion being an isofibration is Part InfinityCategoryFoundations §8.1
(tag 01EX).

*Needs:* §5.2.1, §5.2.2, §5.2.5, §5.2.9; Tau Ceti `SSet.Edge.IsEquivalence`,
`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`, `SSet.core`.

**5.2.12.** Prove that subcategories are stable under exponentiation. Let C be an ∞-category, `C' ⊆ C` a
subcategory and K a simplicial set. The map `Fun(K, C') → Fun(K, C)` induced by the inclusion is a monomorphism
and an inner fibration, so its image is a subcategory of the ∞-category `Fun(K, C)`; its n-simplices are the
maps `K × Δ[n] → C` that factor through C'. If C' is full, the image is the full subcategory of `Fun(K, C)`
spanned by the maps `K → C` that carry every vertex of K into C'. The route: the internal hom preserves
monomorphisms and inner fibrations (Mathlib's instance
`InnerFibration ((ihom X).map p)`); for the full case, every vertex of `K × Δ[n]` lies in some `K × {i}`.

*Needs:* §5.2.2, §5.2.9; Mathlib `SSet.Quasicategory` instance on `(ihom A).obj X`, the instance
`InnerFibration ((ihom X).map p)`.

### 5.3 Inner anodyne morphisms

The class of inner anodyne morphisms is Mathlib's `SSet.innerAnodyneExtensions`, defined as
`SSet.innerFibrations.llp`. Kerodon defines it as the weakly saturated class generated by the inner horn
inclusions (Kerodon, Def. 1.5.6.4, tag 007C); the two agree by
`SSet.innerAnodyneExtensions_eq_retracts_transfiniteCompositions`, so the lifting characterization of inner
anodyne morphisms (Kerodon, Cor. 4.1.3.4, tag 01BR; HTT, Def. 2.0.0.3) is Mathlib's definition. A morphism is an
inner fibration if and only if it has the right lifting property against every inner anodyne morphism (Kerodon,
Prop. 4.1.3.1, tag 01BN): one direction is the definition of `SSet.innerAnodyneExtensions`, the other is
`SSet.innerAnodyneExtensions.horn_ι`. Inner anodyne morphisms are closed under composition, base change along
pushouts, retracts, coproducts and transfinite composition (instances derived for the class), contain the
isomorphisms (`SSet.innerAnodyneExtensions.of_isIso`), are anodyne (`SSet.innerAnodyneExtensions_le`), hence
monomorphisms (Kerodon, Remark 1.5.6.5, tag 007D; `SSet.anodyneExtensions_le_monomorphisms`), are left anodyne
and right anodyne (`SSet.innerAnodyneExtensions_le_leftAnodyneExtensions`,
`SSet.innerAnodyneExtensions_le_rightAnodyneExtensions`), and are stable under product with a simplicial set
(`SSet.innerAnodyneExtensions.whiskerLeft`, `SSet.innerAnodyneExtensions.whiskerRight`). Every morphism of
simplicial sets factors functorially as an inner anodyne morphism followed by an inner fibration (first
assertion of Kerodon, Prop. 4.1.3.2, tag 01BP; HTT, Remark 2.0.0.6, p. 54), and the two classes form a weak
factorization system: Tau Ceti's `SSet.hasFunctorialFactorization_innerAnodyneExtensions` and
`SSet.isWeakFactorizationSystem_innerAnodyneExtensions`, obtained from Mathlib's small object argument for
`SSet.innerHornInclusions` (`HasSmallObjectArgument`; ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1,
§2.1.2).

**5.3.1.** Prove that an inner anodyne morphism `f : A → B` is bijective on vertices (Kerodon, Exercise 1.5.6.6,
tag 01C3), and that f is inner anodyne if and only if `fᵒᵖ : Aᵒᵖ → Bᵒᵖ` is inner anodyne. The route: the
monomorphisms that are bijective on vertices form a class closed under pushouts, coproducts, transfinite
compositions and retracts (evaluation at `[0]` preserves colimits) which contains `Λ[n, i] ⊆ Δ[n]` for `n ≥ 2`,
so it contains `SSet.innerAnodyneExtensions` by
`SSet.innerAnodyneExtensions_eq_retracts_transfiniteCompositions`; the second assertion follows from
`SSet.innerFibration_opFunctor_map_iff` and the fact that `SSet.opFunctor` is an equivalence.

*Needs:* Mathlib `SSet.innerAnodyneExtensions`,
`SSet.innerAnodyneExtensions_eq_retracts_transfiniteCompositions`, `SSet.opFunctor`; Tau Ceti
`SSet.innerFibration_opFunctor_map_iff`.

**5.3.2.** Prove that the factorization commutes with filtered colimits (second assertion of Kerodon,
Prop. 4.1.3.2, tag 01BP). There are a functor `Q : Arrow SSet ⥤ SSet` and natural transformations
`f' : X → Q(f)` and `f'' : Q(f) → Y`, for `f : X → Y`, such that `f'' ∘ f' = f`, `f'` is inner anodyne, `f''`
is an inner fibration, and Q preserves filtered colimits. The route: Mathlib's instance
`IsCardinalForSmallObjectArgument SSet.innerHornInclusions Cardinal.aleph0` presents the factorization of the
small object argument as the colimit of a sequence indexed by ℕ of iterates of the one-step functor (a pushout
of a coproduct of inner horn inclusions indexed by the commutative squares from inner horn inclusions to the
given arrow); the one-step functor preserves filtered colimits because horns and simplices are finitely
presentable, hence so does the colimit of its iterates (ModelCategoryTheory, Part WeakFactorizationSystems §2.1.4,
at the cardinal ℵ₀). The factorization is not obtained by a separate construction.

*Needs:* Mathlib `SSet.innerHornInclusions`, `IsCardinalForSmallObjectArgument`, `HasSmallObjectArgument`,
`MorphismProperty.FunctorialFactorizationData`; Tau Ceti `SSet.hasFunctorialFactorization_innerAnodyneExtensions`;
ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4.

**5.3.3.** Construct the functorial replacement of a simplicial set by an ∞-category (Kerodon, Cor. 4.1.3.3,
tag 01BQ; HTT, Remark 1.1.5.18, p. 25): a functor `Q : SSet ⥤ SSet` and a natural transformation
`η_X : X → Q(X)` such that every `Q(X)` is an ∞-category, every `η_X` is inner anodyne, and Q preserves filtered
colimits; it is §5.3.2 applied to the maps `X → Δ[0]`. API: `η_X` is a monomorphism and bijective on vertices
(§5.3.1); for every ∞-category C, restriction along `η_X` is a trivial Kan fibration `Fun(Q(X), C) → Fun(X, C)`
(`SSet.innerAnodyneExtensions.rlp_monomorphisms_pre_app`; Kerodon, Prop. 1.5.7.6, tag 00J9), so every map
`X → C` extends along `η_X` (Kerodon, Prop. 1.5.6.7, tag 007E); if X is an ∞-category then `η_X` admits a
retraction.

*Needs:* §5.3.1, §5.3.2; Tau Ceti `SSet.innerAnodyneExtensions.rlp_monomorphisms_pre_app`.

### 5.4 Exponentiation for inner fibrations

`Fun(B, X)` is the internal hom `(ihom B).obj X` of `SSet`. For `i : A → B` and `q : X → S`, the restriction map
`ρ : Fun(B, X) → Fun(A, X) ×_{Fun(A, S)} Fun(B, S)` is the pullback-hom, in Mathlib the map `sq.π` of any
`MonoidalClosed.internalHom.PullbackObjObj i q`. A trivial Kan fibration is a morphism in
`(MorphismProperty.monomorphisms SSet).rlp`, equivalently in the right lifting class of the boundary inclusions
(`SSet.modelCategoryQuillen.I.rlp`). The following are supplied. If q is an inner fibration and i a
monomorphism, ρ is an inner fibration (Kerodon, Prop. 4.1.4.1, tag 01BT; first assertion of HTT, Cor. 2.3.2.5,
p. 101): `SSet.innerFibration_pullbackObjObjπ`. For an ∞-category C and a monomorphism i, restriction
`Fun(B, C) → Fun(A, C)` is an inner fibration (Kerodon, Cor. 4.1.4.2, tag 01BU), and for an inner fibration q and
any B, `Fun(B, X) → Fun(B, S)` is an inner fibration (Kerodon, Cor. 4.1.4.3, tag 01BV): Mathlib's instances for
`(MonoidalClosed.pre i).app X` and `(ihom X).map p`; in particular `Fun(B, C)` is an ∞-category (Kerodon,
Thm 1.5.3.7, tag 0066). If q is an inner fibration and i is inner anodyne, ρ is a trivial Kan fibration (Kerodon,
Prop. 4.1.4.4, tag 01BW; second assertion of HTT, Cor. 2.3.2.5, p. 101): Tau Ceti's
`SSet.innerAnodyneExtensions.rlp_monomorphisms_pullbackObjObjπ`. The pushout-product of a monomorphism with an
inner anodyne morphism is inner anodyne (Kerodon, Lemma 1.5.7.5, tag 00J8):
`SSet.innerAnodyneExtensions_pushoutObjObjι`, `SSet.innerAnodyneExtensions_pushoutObjObjι'`. For an inner
fibration `q : X → S` and a map `g : B → S`, the simplicial set `Fun_{/S}(B, X)` (Tau Ceti `SSet.ihomOver q g`)
is an ∞-category (Kerodon, Cor. 4.1.4.8, tag 01GS): `SSet.ihomOver.quasicategory`; restriction
`Fun_{/S}(B, X) → Fun_{/S}(A, X)` along a monomorphism is an inner fibration (`SSet.ihomOver.innerFibration_pre`).
For a commutative square with `i : A → B` a monomorphism, `f : A → X`, `g : B → S` and q an inner fibration, the
simplicial set `Fun_{A/ /S}(B, X)` (Tau Ceti `SSet.ihomOver.fixedRestriction i f`, the fiber of the restriction
`Fun_{/S}(B, X) → Fun_{/S}(A, X)` over f) is an ∞-category (first assertion of Kerodon, Prop. 4.1.4.6, tag 01GQ):
`SSet.ihomOver.fixedRestriction.quasicategory`.

**5.4.1.** Prove Joyal's criterion in relative form (Kerodon, Prop. 4.1.4.5, tag 01BX; HTT, Cor. 2.3.2.2,
p. 100). A morphism `q : X → S` of simplicial sets is an inner fibration if and only if the restriction map
`Fun(Δ[2], X) → Fun(Λ[2, 1], X) ×_{Fun(Λ[2, 1], S)} Fun(Δ[2], S)` is a trivial Kan fibration. In particular
(the case `S = Δ[0]`; Kerodon, Thm 1.5.6.1, tag 0079) a simplicial set C is an ∞-category if and only if
`Fun(Δ[2], C) → Fun(Λ[2, 1], C)` is a trivial Kan fibration; then for composable morphisms f, g of C the
simplicial set of 2-simplices with outer edges f and g, the fiber of this map over `(g, •, f)`, is a
contractible Kan complex (Kerodon, Cor. 1.5.6.2, tag 007A). The route: "only if" is
`SSet.innerAnodyneExtensions.rlp_monomorphisms_pullbackObjObjπ`; conversely, by the adjunction
`MonoidalClosed.internalHomAdjunction₂`, the restriction map has the right lifting property against
`∂Δ[m] ⊆ Δ[m]` if and only if q has it against `(Δ[m] × Λ[2, 1]) ∪ (∂Δ[m] × Δ[2]) ⊆ Δ[m] × Δ[2]`, and these
inclusions generate the inner anodyne class (§5.0.3).

*Needs:* §5.0.3; Mathlib `MonoidalClosed.internalHomAdjunction₂`, `SSet.Subcomplex.unionProd.pushoutObjObj`;
Tau Ceti `SSet.innerAnodyneExtensions.rlp_monomorphisms_pullbackObjObjπ`.

**5.4.2.** Prove that relative extension complexes along inner anodyne morphisms are contractible (second
assertion of Kerodon, Prop. 4.1.4.6, tag 01GQ; Cor. 4.1.4.7, tag 01GR). Given a commutative square with
`i : A → B` inner anodyne, `f : A → X`, `g : B → S` and `q : X → S` an inner fibration, the projection
`Fun_{A/ /S}(B, X) → Δ[0]` is a trivial Kan fibration; in particular `Fun_{A/ /S}(B, X)` is a nonempty Kan
complex, and any two solutions of the lifting problem are joined by an edge of it. For `S = Δ[0]`: if C is an
∞-category, `A ⊆ B` a simplicial subset and `f : A → C` a map, then `Fun_{A/}(B, C)`, the fiber of
`Fun(B, C) → Fun(A, C)` over f, is an ∞-category, and it is a contractible Kan complex when `A ⊆ B` is inner
anodyne. The route: `Fun_{A/ /S}(B, X)` is a fiber of the pullback-hom ρ (`SSet.ihomOver.fixedRestriction_eq_fiber`
and the base change presenting `SSet.ihomOver.pre i` as a pullback of ρ), ρ is a trivial Kan fibration, and
trivial Kan fibrations are stable under base change.

*Needs:* Tau Ceti `SSet.ihomOver`, `SSet.ihomOver.fixedRestriction`, `SSet.ihomOver.fixedRestriction_eq_fiber`,
`SSet.innerAnodyneExtensions.rlp_monomorphisms_pullbackObjObjπ`, `SSet.fiber`.

### 5.5 Inner covering maps

**5.5.1.** Define inner covering maps (Kerodon, Def. 4.1.5.1, tag 0227). A morphism `f : X → S` of simplicial
sets is an inner covering map when, for all `0 < i < n`, every lifting problem of `Λ[n, i] ⊆ Δ[n]` against f
(a commutative square from the horn inclusion to f) has exactly one solution. Provide the class of inner
covering maps as a `MorphismProperty SSet` and a type class in the style of `SSet.InnerFibration`. API:
- every inner covering map is an inner fibration; every isomorphism is an inner covering map;
- f is an inner covering map if and only if `fᵒᵖ` is (Kerodon, Remark 4.1.5.4, tag 022A);
- stability under base change (Kerodon, Remark 4.1.5.7, tag 022D), and descent along base change by an
  epimorphism (as in §5.1.1);
- stability under retracts, small products, small coproducts, limits of towers and filtered colimits in the
  arrow category (as in §5.1.2, §5.1.3);
- a monomorphism is an inner covering map if and only if it is an inner fibration (Kerodon, Example 4.1.5.6,
  tag 022C); in particular the inclusion of a subcategory of an ∞-category (§5.2.2) is an inner covering map;
- the fibers of an inner covering map over vertices are strict Segal simplicial sets;
- every covering map of simplicial sets (Part InfinityCategoryFoundations §1.1, tag 021A) is
  an inner covering map (Kerodon, Example 4.1.5.2, tag 0228), since a covering map has unique lifts against all
  horn inclusions.

*Needs:* Mathlib `SSet.InnerFibration`, `SSet.innerHornInclusions`, `CategoryTheory.CommSq.LiftStruct`; §5.1.1–§5.1.3.

**5.5.2.** Prove the diagonal criterion (Kerodon, Remark 4.1.5.5, tag 022B): a morphism `f : X → S` is an inner
covering map if and only if both f and its relative diagonal `δ : X → X ×_S X` are inner fibrations. The route:
two solutions of a lifting problem for f against `Λ[n, i] ⊆ Δ[n]` form a simplex of `X ×_S X` whose restriction
to the horn lies in the diagonal, and a lift of it against δ is the equality of the two solutions; conversely a
lifting problem against δ is a pair of solutions of one lifting problem against f.

*Needs:* §5.5.1.

**5.5.3.** Prove the composition and cancellation property (Kerodon, Remark 4.1.5.8, tag 022E): for
`f : X → Y` and `g : Y → Z` with g an inner covering map, f is an inner covering map if and only if `g ∘ f` is.
In particular inner covering maps are closed under composition. The route: because g has unique lifts, the
solutions of a lifting problem against f are the solutions of the composed lifting problem against `g ∘ f`.

*Needs:* §5.5.1.

**5.5.4.** Prove unique lifting against inner anodyne morphisms (Kerodon, Remark 4.1.5.9, tag 022F): a morphism
`f : X → S` is an inner covering map if and only if every lifting problem of an inner anodyne morphism
`i : A → B` against f has exactly one solution. The route: existence because f is an inner fibration;
for uniqueness, two solutions define a map `B → X ×_S X` whose restriction to A factors through the relative
diagonal δ, and a lift against the inner fibration δ (§5.5.2) shows that they are equal.

*Needs:* §5.5.1, §5.5.2; Mathlib `SSet.innerAnodyneExtensions`.

**5.5.5.** Prove the characterization of inner covering maps over nerves (Kerodon, Example 4.1.5.3, tag 0229;
Prop. 4.1.5.10, tag 022G; Prop. 1.3.4.1, tag 0031). (a) For a simplicial set X the following are equivalent: the
projection `X → Δ[0]` is an inner covering map; X is strict Segal (`SSet.IsStrictSegal`); X is isomorphic to
the nerve of a category (`SSet.mem_essImage_nerveFunctor_iff`). (b) For a category C and a morphism
`f : X → N(C)`, f is an inner covering map if and only if X is isomorphic to the nerve of a category. In
particular the nerve of every functor between categories is an inner covering map. The route: (a) if `X → Δ[0]`
is an inner covering map then by §5.5.4 every map `Spine[n] → X` extends uniquely to `Δ[n]`, which is strict
Segality (§5.0.1); conversely a strict Segal simplicial set is an ∞-category (`SSet.StrictSegal.quasicategory'`)
and its inner horn fillers are unique (`SSet.IsStrictSegal.hom_ext_of_innerHorn`); (b) follows from (a) for
`N(C)` and §5.5.3.

*Needs:* §5.0.1, §5.5.3, §5.5.4; Mathlib `SSet.IsStrictSegal`, `SSet.StrictSegal.quasicategory'`; Tau Ceti
`SSet.IsStrictSegal.hom_ext_of_innerHorn`, `SSet.mem_essImage_nerveFunctor_iff`.

**5.5.6.** Prove the simplexwise criterion for inner covering maps (Kerodon, Cor. 4.1.5.11, tag 022H): a
morphism `f : X → S` is an inner covering map if and only if, for every `n ≥ 0` and every simplex
`σ : Δ[n] → S`, the fiber product `Δ[n] ×_S X` is isomorphic to the nerve of a category (is strict Segal). The
route: "only if" by base change and §5.5.5 (b) for `Δ[n] = N([n])`; "if" because a lifting problem against
`Λ[n, i] ⊆ Δ[n]` over σ is a lifting problem for the projection `Δ[n] ×_S X → Δ[n]`, an inner covering map by
§5.5.5 (b).

*Needs:* §5.5.1, §5.5.5; Tau Ceti `SSet.stdSimplex.isStrictSegal`.

**5.5.7.** Prove the exponentiation property of inner covering maps (Kerodon, Exercise 4.1.5.12, tag 022J). Let
`f : X → S` be an inner covering map and `i : A → B` a monomorphism of simplicial sets. Then the restriction map
`θ : Fun(B, X) → Fun(B, S) ×_{Fun(A, S)} Fun(A, X)` is an inner covering map; if i is inner anodyne, θ is an
isomorphism. In particular `Fun(B, X) → Fun(B, S)` is an inner covering map, and `Fun(B, N(C))` is isomorphic to
the nerve of a category for every category C (Tau Ceti `SSet.isStrictSegal_ihom_nerve`). The route: by
`MonoidalClosed.internalHomAdjunction₂`, lifting problems of a morphism j against θ and their solutions
correspond bijectively to lifting problems of the pushout-product of i and j against f and their solutions; for
j an inner horn inclusion the pushout-product is inner anodyne (`SSet.innerAnodyneExtensions_pushoutObjObjι`),
so §5.5.4 applies; for i inner anodyne and j the inclusion `∅ ⊆ Δ[n]` the pushout-product is `i × Δ[n]`, inner
anodyne, so θ is bijective on n-simplices.

*Needs:* §5.5.4; Mathlib `MonoidalClosed.internalHomAdjunction₂`, `SSet.innerAnodyneExtensions_pushoutObjObjι`,
`SSet.innerAnodyneExtensions_pushoutObjObjι'`, `SSet.innerAnodyneExtensions.whiskerRight`.

### Examples

- `Δ[1] → Δ[0]` is an inner fibration and an inner covering map; it is not a left fibration, a right fibration or
  a covering map. `∂Δ[2] → Δ[0]` is not an inner fibration: the inclusion `Λ[2, 1] ⊆ ∂Δ[2]` has no extension to
  `Δ[2]` (Kerodon, Example 4.1.1.2, tag 01BB).
- The simplicial subset `Λ[2, 1] ⊆ Δ[2]` contains the edges `0 → 1` and `1 → 2` but not their composite, so it
  is not a subcategory; `∂Δ[2] ⊆ Δ[2]` contains all edges but not the 2-simplex, so it is not a subcategory
  either. The full subcategory of `Δ[2]` spanned by the vertices 0 and 2 is the edge `Δ[{0, 2}] ≅ Δ[1]`. The
  subcategories of `Δ[n]` are the nerves of the subcategories of the poset `[n]` (§5.2.6).
- For the horn `Λ[2, 1]` with `0 < 1 < 2` inner, the witness for the direction conventions: in `N(C)` the
  2-simplex of composable morphisms `f : x → y`, `g : y → z` has faces `d₂ = f`, `d₀ = g`, `d₁ = g ∘ f`, and it
  is the unique filler of the horn `(g, •, f)`; the horn `Λ[2, 0]` given by f and `g ∘ f` has a filler only
  when `g ∘ f` factors through f, so `Λ[2, 0] ⊆ Δ[2]` is not inner anodyne: `Λ[2, 0]` is the nerve of the poset
  `1 ← 0 → 2`, an ∞-category, and its identity map does not extend to `Δ[2]`.
- `{0} ⊆ Δ[1]` is anodyne and is not inner anodyne, since it is not bijective on vertices (§5.3.1).
- Let J be the category with two objects 0, 1 and a unique isomorphism between them. For a Kan complex X, a
  subcategory of X is the inverse image of a subcategory of the fundamental groupoid `hX`; it need not be a Kan
  complex (`N([1]) ⊆ N(J)`) and need not be the nerve of a category (X itself; Kerodon, Warning 4.1.2.5,
  tag 01CJ). The subcategory of X consisting of all vertices and the edges homotopic to degenerate edges is the
  inverse image of the discrete subcategory of `hX`.
- With J as above, `{0} ⊆ N(J)` is a full subcategory which is not replete; the wide subcategory of
  `N([1] × [1])` spanned by the morphisms `(0, j) → (1, j)` and the identities is a subcategory which is replete
  and not full.
- For an ∞-category C the canonical map `C → N(hC)` is an inner fibration (Kerodon, Example 4.1.1.12,
  tag 01CC); it is an inner covering map if and only if it is an isomorphism, that is, if and only if C is
  strict Segal (§5.5.5).
- The nerve `N(F) : N(C) → N(D)` of any functor is an inner fibration and an inner covering map (Kerodon,
  Cor. 4.1.1.11, tag 01NP; §5.5.5), with no condition on F; for the inclusion `{0} ⊆ J` of the category J above
  it is not an isofibration.

### Dependencies

The layer uses Mathlib's `SSet.innerFibrations`, `SSet.InnerFibration`, `SSet.innerAnodyneExtensions`, their
pushout-product and pullback-hom theorems, the pairing criterion for inner anodyne inclusions, the small object
argument for `SSet.innerHornInclusions`, `SSet.Subcomplex`, `SSet.Path`, strict Segal simplicial sets, the
homotopy category functor and the nerve adjunction; and Tau Ceti's weak factorization system of inner anodyne
morphisms and inner fibrations, the trivial-fibration form of the pullback-hom theorem,
`SSet.fullEnhancedSubcategory`, `SSet.innerFibration_of_isStrictSegal`, the homotopy category lemmas for
∞-categories, `SSet.Edge.IsEquivalence`, `SSet.core`, `SSet.ihomOver` and `SSet.ihomOver.fixedRestriction`. From
ModelCategoryTheory it uses Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 for the small object argument and
the accessibility of its factorization functor. From Layer 1 of this Part it uses only the definition of
covering maps of simplicial sets (Kerodon §3.1.4, tag 021A), in one clause of §5.5.1. The prerequisites of
Kerodon §1.5 are stated in §5.0.

## Layer 6: Left and right fibrations

This layer develops the two one-sided relatives of Kan fibrations (source: Kerodon §4.2). A morphism of simplicial
sets is a left fibration when it lifts against the horn inclusions `Λ[n, i] ⊆ Δ[n]` with `0 ≤ i < n`, and a right
fibration when it lifts against those with `0 < i ≤ n`; the definitions, the classes of left and right anodyne
extensions and their pushout-product theorems are Tau Ceti's (`SSet.LeftFibration`, `SSet.RightFibration`,
`SSet.leftAnodyneExtensions`, `SSet.rightAnodyneExtensions`). The layer completes their basic theory: the
comparison with Kan fibrations, locality on the base, the weak factorization systems, the identification of the
anodyne classes with the weakly saturated classes generated by horns, exponentiation, and the characterization of
left and right fibrations by the homotopy extension lifting property.

The layer also treats the classical antecedents. A functor between ordinary categories is a fibration in groupoids
exactly when its nerve is a right fibration (§6.2); the notion is expressed in Mathlib's vocabulary of fibered
categories (`CategoryTheory.Functor.IsFibered`, `IsStronglyCartesian`, `Functor.Fiber`). Left and right covering
functors and left and right covering maps of simplicial sets, the versions with unique lifting, are developed with
their full API in §6.3 and are followed through §6.4–§6.6 (unique lifting against anodyne maps, exponentiation,
evaluation maps that are isomorphisms).

The order is that of Kerodon: fibrations (§6.1), fibrations in groupoids (§6.2), covering maps (§6.3), anodyne
morphisms (§6.4), exponentiation (§6.5), the homotopy extension lifting property (§6.6). The layer rests on inner
fibrations and inner covering maps (Part InfinityCategoryFoundations §5.1, §5.3, §5.5), on Kan fibrations and
covering maps of simplicial sets (Part InfinityCategoryFoundations §1.1; Kerodon §3.1.1–§3.1.4) and on the small
object argument. Throughout, `Fun(B, X)` is the internal hom `(ihom B).obj X` of `SSet`, a trivial Kan fibration is
a morphism in `(MorphismProperty.monomorphisms SSet).rlp`, and `{k} ⊆ Δ[1]` is the horn inclusion `Λ[1, k].ι`.

### 6.1 Left and right fibrations of simplicial sets

Tau Ceti supplies the definitions and the formal closure properties, and they are not restated: the classes
`SSet.leftFibrations = SSet.leftHornInclusions.rlp` and `SSet.rightFibrations = SSet.rightHornInclusions.rlp` with
the type classes `SSet.LeftFibration p`, `SSet.RightFibration p` and the criteria
`SSet.leftFibration_iff_hasLiftingProperty`, `SSet.rightFibration_iff_hasLiftingProperty` (Kerodon, Def. 4.2.1.1,
tag 00T9); isomorphisms are left and right fibrations (Kerodon, Example 4.2.1.2, tag 014K); the opposite functor
exchanges the two classes, `SSet.leftFibration_opFunctor_map_iff` and `SSet.rightFibration_opFunctor_map_iff`
(Kerodon, Remark 4.2.1.3, tag 00TA); left and right fibrations are inner fibrations (instances), so that by
Mathlib's `SSet.quasicategory_of_innerFibration` the source of a left or right fibration over an ∞-category is an
∞-category and by `SSet.fiber.quasicategory` every fiber is an ∞-category (Kerodon, Remark 4.2.1.4, tag 01GU); the
classes are stable under retracts (the derived instance `IsStableUnderRetracts`; Kerodon, Remark 4.2.1.7,
tag 014M), under base change (`SSet.LeftFibration.of_isPullback`, `SSet.RightFibration.of_isPullback`,
`SSet.leftFibration_fromPreimage`, `SSet.rightFibration_fromPreimage`; Kerodon, Remark 4.2.1.8, tag 014N) and under
composition (instances; Kerodon, Remark 4.2.1.11, tag 014R); every Kan fibration is a left and a right fibration
(instances). The targets of this section are the remaining statements.

**6.1.1.** Prove the comparison with Kan fibrations (Kerodon, Example 4.2.1.5, tag 014L). A morphism
`f : X ⟶ S` of simplicial sets is a Kan fibration (`HomotopicalAlgebra.Fibration f` for the fibrations of `SSet`)
if and only if it is both a left fibration and a right fibration. The route: one direction is the pair of library
instances; conversely `SSet.modelCategoryQuillen.rlp_J_iff` reduces a Kan fibration to lifting against every
`Λ[n, i].ι` with `n ≥ 1`, and each index satisfies `i < n` or `0 < i`.

*Needs:* Tau Ceti `SSet.LeftFibration`, `SSet.RightFibration`, `SSet.modelCategoryQuillen.rlp_J_iff`,
`SSet.leftFibration_iff_hasLiftingProperty`, `SSet.rightFibration_iff_hasLiftingProperty`.

**6.1.2.** Prove the path lifting properties (Kerodon, §4.2 introduction, tag 014H). Let `f : X ⟶ S` be a left
fibration, `x` a vertex of `X` and `e` an edge of `S` with source `f(x)` and target `y`. Then there are a vertex
`ȳ` of `X` and an edge `ē : x → ȳ` of `X` (a term of `X.Edge x ȳ`) with `f(ē) = e`; in particular `f(ȳ) = y`.
Dually, for a right fibration `f`, a vertex `y` of `X` and an edge `e` of `S` with target `f(y)`, there is an edge
`ē` of `X` with target `y` and `f(ē) = e`. The route: the case `n = 1` of the definition, since `Λ[1, 0]` and
`Λ[1, 1]` are the vertices `0` and `1` of `Δ[1]`; the right form is Tau Ceti's
`SSet.Edge.exists_edge_of_hasLiftingProperty_horn₁₁`, and the left form follows from it by passing to opposites
(`SSet.rightFibration_opFunctor_map_iff`, `SSet.Edge.opEquiv`).

*Needs:* Tau Ceti `SSet.Edge.exists_edge_of_hasLiftingProperty_horn₁₁`, `SSet.rightFibration_opFunctor_map_iff`,
`SSet.Edge.opEquiv`; Mathlib `SSet.Edge`.

**6.1.3.** Prove that left and right fibrations are local on the base (Kerodon, Remark 4.2.1.9, tag 014P). For a
morphism `f : X ⟶ S` the following are equivalent: (1) `f` is a left fibration; (2) for every `n` and every simplex
`σ : Δ[n] ⟶ S`, the base change `Δ[n] ×_S X ⟶ Δ[n]` of `f` along `σ` is a left fibration. Consequently, given a
pullback square with horizontal maps `X' ⟶ X` and `g : S' ⟶ S` and vertical maps `f' : X' ⟶ S'` and `f`, if `g`
is an epimorphism (surjective on simplices of every dimension) and `f'` is a left fibration, then `f` is a left
fibration. The same statements hold for right fibrations. The route: a lifting problem for `Λ[n, i].ι` against `f`
with bottom map `σ` is a lifting problem against the base change along `σ`; in the consequence, `σ` factors
through `g` by the Yoneda lemma, so the base change of `f` along `σ` is a base change of `f'`. The argument is
that of Part InfinityCategoryFoundations §5.1 (tag 01BL) for inner fibrations.

*Needs:* Tau Ceti `SSet.LeftFibration.of_isPullback`, `SSet.RightFibration.of_isPullback`; Mathlib
`SSet.yonedaEquiv`.

**6.1.4.** Prove that left and right fibrations are closed under filtered colimits (Kerodon, Remark 4.2.1.10,
tag 014Q). Let `J` be a small filtered category and `F : J ⥤ Arrow SSet` a diagram with colimit `f : X ⟶ S` in
`Arrow SSet`. If every `F.obj j` is a left fibration, then `f` is a left fibration; if every `F.obj j` is a right
fibration, then `f` is a right fibration. The route: `Λ[n, i]` and `Δ[n]` are finitely presentable (the instances
used for `IsCardinalForSmallObjectArgument SSet.leftHornInclusions Cardinal.aleph0`), so every commutative square
from a horn inclusion to `f` factors through a square to some `F.obj j`, where it has a lift; the argument is that
of Part InfinityCategoryFoundations §5.1 (tag 01BG).

*Needs:* Tau Ceti `SSet.leftHornInclusions`, `SSet.rightHornInclusions` with their
`IsCardinalForSmallObjectArgument` instances; Mathlib `CategoryTheory.IsFinitelyPresentable`,
`CategoryTheory.Arrow`.

**6.1.5.** Prove closure under products and coproducts. For a family `f_j : X_j ⟶ S_j` of left fibrations indexed
by a type in `Type u`, the product `∏ f_j : ∏ X_j ⟶ ∏ S_j` and the coproduct `∐ f_j : ∐ X_j ⟶ ∐ S_j` are left
fibrations; in particular `f × g` is a left fibration when `f` and `g` are, and for a simplicial set `K` the map
`K ⊗ f` is a left fibration. The same holds for right fibrations. The route: a right lifting class is stable under
products; for coproducts, `Δ[n]` is connected, so a simplex of `∐ S_j` lies in one summand and the base change of
`∐ f_j` along it is a base change of one `f_j`, and §6.1.3 applies.

*Needs:* §6.1.3; Tau Ceti `SSet.leftFibrations`, `SSet.rightFibrations`; Mathlib `MorphismProperty.rlp`.

### 6.2 Fibrations in groupoids

This section treats functors `U : E ⥤ C` between ordinary categories. Mathlib supplies the language: `U.IsHomLift f
φ` (the morphism `φ` of `E` lies over the morphism `f` of `C`), `U.IsStronglyCartesian f φ`,
`U.IsStronglyCocartesian f φ`, the class `U.IsFibered` and the strict fiber `U.Fiber c` (objects `a` of `E` with
`U.obj a = c`, morphisms over `𝟙 c`), which is Kerodon's fiber `{c} ×_C E`. Mathlib has no notion of fibration in
groupoids; it is defined here in that vocabulary.

**6.2.1.** Define fibrations in groupoids (Kerodon, Def. 4.2.2.1, tag 0157). A functor `U : E ⥤ C` is a fibration
in groupoids when (A) for every object `Y` of `E` and every morphism `f : X₀ ⟶ U.obj Y` of `C` there are an object
`X` of `E` and a morphism `φ : X ⟶ Y` with `U.IsHomLift f φ` (so `U.obj X = X₀`), and (B) for every morphism
`g : Y ⟶ Z` of `E` and every object `X` of `E` the square of sets with corners `Hom_E(X, Y)`, `Hom_E(X, Z)`,
`Hom_C(U X, U Y)`, `Hom_C(U X, U Z)`, formed by composition with `g` and with `U.map g` and by `U`, is a pullback
square. The definition is a `Prop`-valued class on functors. API: (B) for `g` is the assertion
`U.IsStronglyCartesian (U.map g) g`; equivalently, for all morphisms `g : Y ⟶ Z` and `h : X ⟶ Z` of `E` and every
morphism
`f̄ : U X ⟶ U Y` of `C` with `f̄ ≫ U.map g = U.map h`, there is a unique morphism `f : X ⟶ Y` of `E` with
`U.map f = f̄` and `f ≫ g = h` (Kerodon, Remark 4.2.2.3, tag 0159); isomorphisms of categories
are fibrations in groupoids and fibrations in groupoids are closed under composition; for an `IsPullback` square in
`Cat` with vertical functors `U' : E' ⥤ C'` and `U : E ⥤ C`, if `U` is a fibration in groupoids then so is `U'`
(Kerodon, Remark 4.2.2.8, tag 015D); the functor from `E` to the terminal category is a fibration in groupoids if
and only if `E` is a groupoid (`CategoryTheory.IsGroupoid E`) (Kerodon, Example 4.2.2.7, tag 015C); the property
is not invariant under equivalence of categories (Kerodon, Warning 4.2.2.2, tag 015L; see Examples).

*Needs:* Mathlib `CategoryTheory.Functor.IsHomLift`, `CategoryTheory.Functor.IsStronglyCartesian`,
`CategoryTheory.IsGroupoid`, `CategoryTheory.Cat`.

**6.2.2.** Define opfibrations in groupoids (Kerodon, Variant 4.2.2.4, tag 015A; HTT, Def. 2.1.1.1, p. 56, where
`E` is said to be cofibered in groupoids over `C`). A functor `U : E ⥤ C` is an opfibration in groupoids when (A′)
for every object `X` of `E` and every morphism `f : U.obj X ⟶ Y₀` of `C` there are an object `Y` of `E` and a
morphism `φ : X ⟶ Y` with `U.IsHomLift f φ`, and (B′) for every morphism `g : X ⟶ Y` of `E` and every object `Z` of
`E` the square of sets with corners `Hom_E(Y, Z)`, `Hom_E(X, Z)`, `Hom_C(U Y, U Z)`, `Hom_C(U X, U Z)`, formed by
precomposition with `g` and with `U.map g` and by `U`, is a pullback square; (B′) for `g` is the assertion
`U.IsStronglyCocartesian (U.map g) g`. API: `U` is an opfibration in groupoids if and only if `U.op : Eᵒᵖ ⥤ Cᵒᵖ` is
a fibration in groupoids (Kerodon, Remark 4.2.2.6, tag 01SV); closure under isomorphisms, composition and base
change in `Cat` (Kerodon, Remark 4.2.2.8, tag 015D); the functor from `E` to the terminal category is an
opfibration in groupoids if and only if `E` is a groupoid (Kerodon, Example 4.2.2.7, tag 015C). The word
"cofibration" is not used for this notion (Kerodon, Warning 4.2.2.5, tag 015B).

*Needs:* §6.2.1; Mathlib `CategoryTheory.Functor.IsStronglyCocartesian`, `CategoryTheory.Functor.op`.

**6.2.3.** Prove the comparison with Mathlib's fibered categories. For a functor `U : E ⥤ C` the following are
equivalent: (1) `U` is a fibration in groupoids (§6.2.1); (2) `U.IsFibered` holds and every morphism `φ` of `E`
satisfies `U.IsStronglyCartesian (U.map φ) φ`; (3) `U.IsFibered` holds and for every object `c` of `C` the fiber
`U.Fiber c` is a groupoid. Dually, `U` is an opfibration in groupoids if and only if every morphism of `E` is
strongly cocartesian over its image and every morphism `U.obj X ⟶ Y₀` has a lift with source `X`, if and only if
`U.op` satisfies (3). The route: (1) ⇔ (2) is a reformulation, through
`Functor.IsFibered.of_exists_isStronglyCartesian`; (2) ⇒ (3) by `IsStronglyCartesian.isIso_of_base_isIso`, whose
inverse
lies over the identity (`IsHomLift.lift_id_inv_isIso`); (3) ⇒ (2): a morphism `φ` over `f` factors as a morphism
of the fiber, which is invertible, followed by a cartesian lift of `f`, which is strongly cartesian by
`Functor.IsFibered.isStronglyCartesian_of_isCartesian`, and strongly cartesian morphisms are stable under
precomposition with isomorphisms (`IsStronglyCartesian.of_iso`, `IsStronglyCartesian.comp`).

*Needs:* §6.2.1, §6.2.2; Mathlib `CategoryTheory.Functor.IsFibered`, `CategoryTheory.Functor.IsPreFibered`,
`CategoryTheory.Functor.Fiber`, `CategoryTheory.Functor.IsStronglyCartesian.isIso_of_base_isIso`,
`CategoryTheory.Functor.IsFibered.isStronglyCartesian_of_isCartesian`,
`CategoryTheory.Functor.IsFibered.of_exists_isStronglyCartesian`.

**6.2.4.** Prove the nerve criterion (Kerodon, Prop. 4.2.2.9, tag 015H; HTT, Prop. 2.1.1.3, p. 57). Let
`U : E ⥤ C` be a functor between categories. Then (1) `U` is a fibration in groupoids if and only if
`nerveMap U : nerve E ⟶ nerve C` is a right fibration; (2) `U` is an opfibration in groupoids if and only if
`nerveMap U` is a left fibration. The route (Kerodon's proof of (1); (2) follows through `nerve.opIso` and §6.2.2):
lifting against `Λ[1, 1].ι` is condition (A); lifting against `Λ[2, 2].ι` together with the uniqueness forced by
`Λ[3, 3].ι` is condition (B) in the form of tag 0159; for inner horns the lift exists because nerves have unique
inner horn fillers (they are strict Segal) and maps into a nerve are determined on inner horns; for `Λ[3, 3]` the
missing identity `f₂₀ = f₂₁ ∘ f₁₀` follows from the injectivity part of (B); for `n ≥ 4` the horn `Λ[n, n]`
contains the 2-skeleton of `Δ[n]` and nerves are 2-coskeletal.

*Needs:* §6.2.1, §6.2.2; Mathlib `CategoryTheory.nerve`, `CategoryTheory.nerveMap`, the strict Segal property
and the 2-coskeletality of nerves (`Mathlib/AlgebraicTopology/SimplicialSet/Coskeletal.lean`); Tau Ceti
`CategoryTheory.nerve.opIso`, `CategoryTheory.nerve.homEquiv`,
`CategoryTheory.Functor.isHomLift_nerveHomEquiv_iff`, `SSet.rightFibration_iff_hasLiftingProperty`,
`SSet.Edge.exists_compStruct_of_hasLiftingProperty_horn₂₂`, `SSet.Edge.exists_edge_of_hasLiftingProperty_horn₁₁`.

### 6.3 Left and right covering maps

A covering map of simplicial sets is a morphism with unique lifts against all horn inclusions `Λ[n, i] ⊆ Δ[n]`,
`n > 0` (Part InfinityCategoryFoundations §1.1; Kerodon, Def. 3.1.4.1, tag 021A), and an inner covering map is
one with unique lifts against the inner horn inclusions (Part InfinityCategoryFoundations §5.5, tag 0227). This
section defines the one-sided versions, first for functors and then for simplicial sets, and gives their complete
API. A simplicial set `Y` is called discrete when the canonical map from the constant simplicial set
`(Functor.const SimplexCategoryᵒᵖ).obj (Y _⦋0⦌)` to `Y` (Tau Ceti `SSet.constHomEquiv`) is an isomorphism,
equivalently when every simplex of `Y` is the degeneracy of a vertex.

**6.3.1.** Define left and right covering functors (Kerodon, Def. 4.2.3.1, tag 01QH). A functor `U : E ⥤ C` is a
left covering functor when for every object `X` of `E` and every morphism `f : U.obj X ⟶ Y₀` of `C` there is
exactly one pair `(Y, φ)` consisting of an object `Y` of `E` and a morphism `φ : X ⟶ Y` with `U.IsHomLift f φ`. It
is a right covering functor when for every object `Y` of `E` and every morphism `f : X₀ ⟶ U.obj Y` of `C` there is
exactly one pair `(X, φ)` with `φ : X ⟶ Y` and `U.IsHomLift f φ`. Both are `Prop`-valued classes on functors.
API: `U` is a right covering functor if and only if `U.op` is a left covering functor (Kerodon, Remark 4.2.3.2,
tag 022L); the forgetful functor from pointed types to types (Mathlib `Pointed`) is a left covering functor
(Kerodon, Example 4.2.3.3, tag 01QL); the functor from `E` to the terminal category is a left covering functor if
and only if it is a right covering functor, if and only if `E` is discrete (`CategoryTheory.IsDiscrete E`)
(Kerodon, Example 4.2.3.4, tag 01QM); `U` is an isomorphism of categories if and only if it is a left covering
functor that is bijective on objects, if and only if it is a right covering functor that is bijective on objects
(Kerodon, Remark 4.2.3.5, tag 022M); for an `IsPullback` square in `Cat` with vertical functors `U'` and `U`, if `U`
is a left (right) covering functor then so is `U'` (Kerodon, Remark 4.2.3.6, tag 01QN); left and right covering
functors are closed under composition, and if `V` and `U ⋙ V` are left covering functors then so is `U`.

*Needs:* Mathlib `CategoryTheory.Functor.IsHomLift`, `CategoryTheory.IsDiscrete`, `Pointed`, `CategoryTheory.Cat`.

**6.3.2.** Prove the fiberwise characterization of covering functors (Kerodon, Prop. 4.2.3.7, tag 01RS). A functor
`U : E ⥤ C` is a right covering functor if and only if it is a fibration in groupoids (§6.2.1) and for every object
`c` of `C` the fiber `U.Fiber c` is a discrete category (`CategoryTheory.IsDiscrete`). It is a left covering functor
if and only if it is an opfibration in groupoids (§6.2.2) and every fiber `U.Fiber c` is discrete. The route
(Kerodon's proof): for a right covering functor, the unique lift of an identity is an identity, which gives
discrete fibers, and uniqueness of lifts of `f̄` and of `f̄ ≫ U.map g` gives condition (B); conversely two lifts
`φ : X ⟶ Y` and `φ' : X' ⟶ Y` of `f` differ by a morphism `X ⟶ X'` over an identity by (B), which is an identity
because the fiber is discrete. The left form follows by opposites.

*Needs:* §6.2.1, §6.2.2, §6.3.1; Mathlib `CategoryTheory.Functor.Fiber`, `CategoryTheory.IsDiscrete`.

**6.3.3.** Define left and right covering maps of simplicial sets (Kerodon, Def. 4.2.3.8, tag 022N). A morphism
`f : X ⟶ S` of simplicial sets is a left covering map when for all `0 ≤ i < n` every commutative square from
`Λ[n, i].ι` to `f` has exactly one lift, and a right covering map when the same holds for all `0 < i ≤ n`. Both
are `Prop`-valued classes on morphisms, with the associated `MorphismProperty SSet`. API: isomorphisms are left and
right covering maps, and the classes are stable under retracts; `f` is a left covering map if and only if
`SSet.opFunctor.map f` is a right covering map (Kerodon, Remark 4.2.3.9, tag 022P); every left covering map is a
left fibration and every right covering map is a right fibration; a left or right covering map is an inner covering
map (Kerodon, Remark 4.2.3.13, tag 022T); a monomorphism is a left covering map if and only if it is a left
fibration, and a right covering map if and only if it is a right fibration (Kerodon, Example 4.2.3.12, tag 022S);
if `g : Y ⟶ Z` is a left covering map, then `f : X ⟶ Y` is a left covering map if and only if `f ≫ g` is, and
likewise for right covering maps, so that both classes are closed under composition (Kerodon, Remark 4.2.3.14,
tag 022U); the classes are closed under products and coproducts indexed by types in `Type u` and under filtered
colimits in `Arrow SSet` (as in §6.1.4, §6.1.5, the uniqueness of lifts passing through the same reductions).

*Needs:* Tau Ceti `SSet.LeftFibration`, `SSet.RightFibration`, `SSet.hasLiftingProperty_horn_ι_opFunctor_map_iff`
and the isomorphisms of `TauCeti/AlgebraicTopology/SimplicialSet/Op.lean` between the opposite of a horn and a
horn; Part InfinityCategoryFoundations §5.5 (tag 0227); §6.1.4, §6.1.5.

**6.3.4.** Prove the diagonal criterion (Kerodon, Remark 4.2.3.11, tag 022R). Let `f : X ⟶ S` be a morphism of
simplicial sets and `δ : X ⟶ X ×_S X` its relative diagonal. Then `f` is a left covering map if and only if `f` and
`δ` are left fibrations, and a right covering map if and only if `f` and `δ` are right fibrations. The route: for a
monomorphism `i : A ⟶ B`, two lifts of a square from `i` to `f` are a square from `i` to `δ`, and a lift of that
square is an equality of the two lifts; so uniqueness of lifts against `i` for `f` is the lifting property of `δ`
against `i`. This is the argument of Part InfinityCategoryFoundations §5.5 (tag 022B).

*Needs:* §6.3.3; Mathlib `CategoryTheory.Limits.pullback.diagonal`.

**6.3.5.** Prove that left and right covering maps are stable under base change and local on the base (Kerodon,
Remark 4.2.3.15, tag 022V). For a pullback square with vertical maps `f' : X' ⟶ S'` and `f : X ⟶ S`, if `f` is a
left (right) covering map then so is `f'`. Conversely, if for every `n` and every simplex `σ : Δ[n] ⟶ S` the base
change `Δ[n] ×_S X ⟶ Δ[n]` of `f` along `σ` is a left (right) covering map, then `f` is a left (right) covering
map; consequently a morphism whose base change along an epimorphism `S' ⟶ S` is a left (right) covering map is
one. The route: lifts of a square against `f'` correspond bijectively to lifts of the composite square against
`f`; the converse is as in §6.1.3.

*Needs:* §6.3.3; §6.1.3.

**6.3.6.** Prove the comparison with covering maps (Kerodon, Remark 4.2.3.10, tag 022Q). A morphism of simplicial
sets is a covering map (Part InfinityCategoryFoundations §1.1; Kerodon, Def. 3.1.4.1, tag 021A) if and only if
it is both a left covering map and a right covering map. The route: every horn `Λ[n, i]` with `n > 0` has `i < n`
or `0 < i`.

*Needs:* §6.3.3; Part InfinityCategoryFoundations §1.1 (tag 021A).

**6.3.7.** Prove the nerve criterion for covering maps (Kerodon, Prop. 4.2.3.16, tag 022W). (a) For a functor
`F : E ⥤ C` between categories, `nerveMap F` is a left covering map if and only if `F` is a left covering functor,
and a right covering map if and only if `F` is a right covering functor. (b) For a small category `C` and a
morphism `f : X ⟶ nerve C` of simplicial sets, `f` is a left (right) covering map if and only if `X` is isomorphic
to the nerve of a category (`X.IsStrictSegal`, Tau Ceti `SSet.mem_essImage_nerveFunctor_iff`) and the functor
`X.HomotopyCategory ⥤ C` corresponding to `f` under `nerveAdjunction` is a left (right) covering functor. The route
(Kerodon's proof): a left covering map is an inner covering map (§6.3.3), so its source is a nerve by Part
InfinityCategoryFoundations §5.5 (tag 022G) and `f` is the nerve of a functor because the nerve functor is fully
faithful; unique lifting against `Λ[1, 0].ι` is the definition of a left covering functor. Conversely a left
covering functor is an opfibration in groupoids (§6.3.2), so its nerve is a left fibration (§6.2.4), and two lifts of
a simplex that agree on `Λ[n, i]`, hence at the vertex `j` of every edge `j < k`, agree on that edge by uniqueness
of lifts of morphisms with prescribed source.

*Needs:* §6.2.4, §6.3.1, §6.3.2, §6.3.3; Part InfinityCategoryFoundations §5.5 (tag 022G); Mathlib
`CategoryTheory.nerveFunctor.fullyfaithful`, `CategoryTheory.nerveAdjunction`, `SSet.HomotopyCategory`; Tau Ceti
`SSet.mem_essImage_nerveFunctor_iff`, `SSet.isIso_nerveAdjunction_unit_app_iff`.

**6.3.8.** Prove that the fibers of a covering map are discrete (Kerodon, Remark 4.2.3.17, tag 022X). Let
`f : X ⟶ S` be a left covering map or a right covering map. Then for every vertex `s` of `S` the fiber
`SSet.fiber f s` is a discrete simplicial set. The route: by §6.3.5 the fiber is a left covering map to `Δ[0]`,
which is the nerve of the terminal category; by §6.3.7 the fiber is the nerve of a category whose functor to the
terminal category is a left covering functor, hence of a discrete category (§6.3.1, tag 01QM), and the nerve of a
discrete category is a constant simplicial set (Tau Ceti `CategoryTheory.nerve.isDiscreteIso`).

*Needs:* §6.3.1, §6.3.5, §6.3.7; Tau Ceti `SSet.fiber`, `SSet.fiber.isPullback`, `CategoryTheory.nerve.isDiscreteIso`.

**6.3.9.** Prove the characterization of covering maps by nerves (Kerodon, Cor. 4.2.3.18, tag 022Y). For a
morphism `f : X ⟶ S` of simplicial sets the following are equivalent: (1) `f` is a left covering map; (2) for every
small category `C` and every morphism `nerve C ⟶ S`, the pullback `nerve C ×_S X` is isomorphic to the nerve of a
category `E` and the projection to `nerve C` is the nerve of a left covering functor `E ⥤ C`; (3) for every `n` and
every simplex `Δ[n] ⟶ S`, the pullback `Δ[n] ×_S X` is isomorphic to the nerve of a category `E` and the
projection, read through `SSet.stdSimplex.isoNerve`, is the nerve of a left covering functor from `E` to the linear
order `Fin (n + 1)`. The same holds with right in place of left. The route: §6.3.5 and §6.3.7.

*Needs:* §6.3.5, §6.3.7; Mathlib `SSet.stdSimplex.isoNerve`.

**6.3.10.** Prove that a covering map bijective on vertices is an isomorphism (Kerodon, Prop. 4.2.3.19, tag 022Z).
For a morphism `f : X ⟶ S` of simplicial sets the following are equivalent: (1) `f` is an isomorphism; (2) `f` is a
left covering map and is bijective on vertices; (3) `f` is a right covering map and is bijective on vertices. The
route (Kerodon's proof): for (2) ⇒ (1) it suffices that every simplex `σ : Δ[n] ⟶ S` has a unique lift; by §6.3.5
and §6.3.9 the base change along `σ` is the nerve of a left covering functor to `Fin (n + 1)` which is bijective on
objects, hence an isomorphism of categories (§6.3.1, tag 022M).

*Needs:* §6.3.1, §6.3.5, §6.3.9.

**6.3.11.** Prove the comparison of covering maps with left covering Kan fibrations (Kerodon, Cor. 4.2.3.20,
tag 0230). For a morphism `f : X ⟶ S` of simplicial sets the following are equivalent: (1) `f` is a covering map;
(2) `f` is a left covering map and a Kan fibration; (3) `f` is a right covering map and a Kan fibration. The route
(Kerodon's proof): (1) ⇒ (2) by §6.3.6 and the diagonal criterion for covering maps (Kerodon, Remark 3.1.4.3,
tag 021C). For (2) ⇒ (1) it suffices by tag 021C that the relative diagonal `δ` is a Kan fibration; `δ` is a
monomorphism and a left fibration (§6.3.4), hence a left covering map (§6.3.3), and it is an isomorphism onto the
smallest summand `D` of `X ×_S X` containing its image by §6.3.10, once `δ : X ⟶ D` is bijective on vertices: for
an edge `(e, e')` of `X ×_S X` from `(x, x')` to `(y, y')`, `x = x'` gives `e = e'` by uniqueness of lifts, and
`y = y'` gives `x = x'` because a filler of the horn `Λ[2, 2]` formed by `e` and `e'` over a degenerate 2-simplex
yields an edge from `x` to `x'` in a fiber, which is discrete by §6.3.8. The inclusion of a summand is a covering
map (Kerodon, Cor. 3.1.4.14, tag 021P).

*Needs:* §6.3.3, §6.3.4, §6.3.6, §6.3.8, §6.3.10; §6.1.1; Part InfinityCategoryFoundations §1.1 (Kerodon §3.1.4,
tags 021C, 021P).

### 6.4 Left anodyne and right anodyne morphisms

Tau Ceti defines the left anodyne extensions as `SSet.leftAnodyneExtensions = SSet.leftFibrations.llp` and the right
anodyne extensions as `SSet.rightAnodyneExtensions = SSet.rightFibrations.llp` (HTT, Def. 2.0.0.3); with this
definition the two lifting characterizations (Kerodon, Prop. 4.2.4.5, tag 014X; Cor. 4.2.4.9, tag 0151) hold by
construction, through `SSet.leftAnodyneExtensions_eq_llp_rlp`, `SSet.leftAnodyneExtensions.hasLiftingProperty`
and Mathlib's `MorphismProperty.rlp_llp_rlp`, and likewise on the right. The library also supplies: the horn
inclusions (`SSet.leftAnodyneExtensions.horn_ι`, `SSet.rightAnodyneExtensions.horn_ι`); stability under
composition, cobase change, retracts, transfinite composition and coproducts (derived instances); the inclusions
of classes `SSet.innerAnodyneExtensions_le_leftAnodyneExtensions`,
`SSet.innerAnodyneExtensions_le_rightAnodyneExtensions`, `SSet.leftAnodyneExtensions_le_anodyneExtensions`,
`SSet.rightAnodyneExtensions_le_anodyneExtensions`, hence with `SSet.anodyneExtensions_le_monomorphisms` and
`SSet.anodyneExtensions.isWeakHomotopyEquivalence` that left and right anodyne extensions are monomorphisms and
weak homotopy equivalences (Kerodon, Remark 4.2.4.4, tag 014W); the small object argument instances
`HasSmallObjectArgument SSet.leftHornInclusions` and `HasSmallObjectArgument SSet.rightHornInclusions`; and the
cell description `SSet.leftAnodyneExtensions_eq_retracts_transfiniteCompositionsOfShape` with its right analogue.
The strictness of the four inclusions of tag 014W is recorded in the Examples.

**6.4.1.** Prove that the left anodyne extensions are the weakly saturated class generated by the left horn
inclusions (Kerodon, Def. 4.2.4.1, tag 014T; Variant 4.2.4.2, tag 014U; Cor. 4.2.4.9, tag 0151). Let `W` be a
`MorphismProperty SSet` that is stable under cobase change, retracts and transfinite composition
(`IsStableUnderCobaseChange`, `IsStableUnderRetracts`, `IsStableUnderTransfiniteComposition`). If `W` contains
`Λ[n, i].ι` for all `0 ≤ i < n`, then `SSet.leftAnodyneExtensions ≤ W`; if `W` contains `Λ[n, i].ι` for all
`0 < i ≤ n`, then `SSet.rightAnodyneExtensions ≤ W`. Since the two classes are themselves weakly saturated and
contain the respective horn inclusions, they are the smallest such classes, which is Kerodon's definition. The
route: `SSet.leftAnodyneExtensions_eq_retracts_transfiniteCompositionsOfShape`, a coproduct of maps of `W` being a
transfinite composition of cobase changes of maps of `W`.

*Needs:* Tau Ceti `SSet.leftAnodyneExtensions_eq_retracts_transfiniteCompositionsOfShape`,
`SSet.rightAnodyneExtensions_eq_retracts_transfiniteCompositionsOfShape`; Mathlib
`MorphismProperty.IsStableUnderTransfiniteComposition`, `MorphismProperty.IsStableUnderCobaseChange`,
`MorphismProperty.IsStableUnderRetracts`.

**6.4.2.** Prove that the opposite functor exchanges left and right anodyne extensions (Kerodon, Remark 4.2.4.3,
tag 014V). A morphism `f : A ⟶ B` of simplicial sets is left anodyne if and only if `SSet.opFunctor.map f` is right
anodyne, and right anodyne if and only if `SSet.opFunctor.map f` is left anodyne. The route: `SSet.opFunctor` is an
equivalence of categories, so it transports lifting properties, and it exchanges left and right fibrations
(`SSet.leftFibration_opFunctor_map_iff`, `SSet.rightFibration_opFunctor_map_iff`).

*Needs:* Tau Ceti `SSet.opFunctor` with its `IsEquivalence` instance, `SSet.leftFibration_opFunctor_map_iff`,
`SSet.rightFibration_opFunctor_map_iff`, `SSet.leftAnodyneExtensions_eq_llp`, `SSet.rightAnodyneExtensions_eq_llp`.

**6.4.3.** Prove the factorization theorems (Kerodon, Prop. 4.2.4.7, tag 014Z; Variant 4.2.4.8, tag 0150; HTT,
Remark 2.0.0.6, p. 54). The pairs (`SSet.leftAnodyneExtensions`, `SSet.leftFibrations`) and
(`SSet.rightAnodyneExtensions`, `SSet.rightFibrations`) are weak factorization systems with functorial
factorizations: there are instances of `MorphismProperty.IsWeakFactorizationSystem` and
`MorphismProperty.HasFunctorialFactorization` for both pairs. Moreover each pair has a functorial factorization
`f ↦ (X ⟶ Q(f) ⟶ Y)` whose functor `Q : Arrow SSet ⥤ SSet` preserves filtered colimits. The route: the small
object argument for `SSet.leftHornInclusions` and `SSet.rightHornInclusions` (Mathlib's `HasSmallObjectArgument`
instances of Tau Ceti), exactly as Tau Ceti's `SSet.hasFunctorialFactorization_innerAnodyneExtensions` and
`SSet.isWeakFactorizationSystem_innerAnodyneExtensions`; preservation of filtered colimits because the sources and
targets of the horn inclusions are finitely presentable, so each step of the `ℕ`-indexed construction commutes
with filtered colimits (ModelCategoryTheory, Part WeakFactorizationSystems §2.1.4, with the cardinal `ℵ₀`).

*Needs:* Tau Ceti `HasSmallObjectArgument` and `IsCardinalForSmallObjectArgument … Cardinal.aleph0` instances for
`SSet.leftHornInclusions`, `SSet.rightHornInclusions`; Mathlib `MorphismProperty.HasFunctorialFactorization`,
`MorphismProperty.IsWeakFactorizationSystem`, `MorphismProperty.FunctorialFactorizationData`; ModelCategoryTheory,
Part WeakFactorizationSystems §2.1.4.

**6.4.4.** Prove the horn filtration (Kerodon, Prop. 4.2.4.10, tag 05HW). For integers `0 ≤ j < n`, the horn
`Λ[n, j]` has a finite chain of subcomplexes `{0} = X(0) ⊆ X(1) ⊆ … ⊆ X(k) = Λ[n, j]`, where `{0}` is the vertex
`0`, such that every inclusion `X(a − 1) ⊆ X(a)` is a cobase change of a horn inclusion `Λ[m, i].ι` with
`0 ≤ i < m < n`. In particular the inclusion of the vertex `0` into `Λ[n, j]` is left anodyne. Dually, for
`0 < j ≤ n` the horn `Λ[n, j]` has such a chain starting at the vertex `n` with cobase changes of `Λ[m, i].ι`,
`0 < i ≤ m < n`, and the inclusion of the vertex `n` is right anodyne. The route (Kerodon's proof, by induction on
`n`): the face `Δ[j]` spanned by the vertices `0, …, j` is reached from `{0}` by the inductive hypothesis; then
`Y(d) ⊆ Δ[n]`, the union of that face with all faces whose vertex set `J` satisfies `|J \ {j}| ≤ d`, runs from
`Δ[j] = Y(0)` to `Λ[n, j] = Y(n − 1)`, and for `0 < d < n` the step `Y(d − 1) ⊆ Y(d)` attaches each face with
vertex set `J ∋ j`, `|J| = d + 1`, `J ⊄ {0, …, j}`, along the horn `Λ[d, i]`, where `i < d` is the position of `j`
in `J`. The dual statement follows
by §6.4.2.

*Needs:* §6.4.2; Tau Ceti `SSet.leftAnodyneExtensions.horn_ι`; Mathlib `SSet.horn`, `SSet.stdSimplex.face`,
`SSet.Subcomplex`.

**6.4.5.** Prove that the initial vertex of a simplex is left anodyne (Kerodon, Cor. 4.2.4.11, tag 05HX). For every
`n ≥ 0` the inclusion of the vertex `0` into `Δ[n]` is a left anodyne extension, and the inclusion of the vertex
`n` into `Δ[n]` is a right anodyne extension. The route: for `n > 0` compose the inclusion of the vertex `0` into
`Λ[n, 0]` (§6.4.4) with `Λ[n, 0].ι`; the second assertion by §6.4.2.

*Needs:* §6.4.2, §6.4.4; Tau Ceti `SSet.leftAnodyneExtensions.horn_ι`.

**6.4.6.** Prove the characterization of left covering maps by unique lifting (Kerodon, Cor. 4.2.4.12, tag 0231).
For a morphism `q : X ⟶ S` of simplicial sets the following are equivalent: (1) `q` is a left covering map
(§6.3.3); (2) every commutative square from a left anodyne extension `i : A ⟶ B` to `q` has exactly one lift; (3)
for every `n ≥ 0` the square of sets with corners `Hom(Δ[n], X)`, `X _⦋0⦌`, `Hom(Δ[n], S)`, `S _⦋0⦌`, given by
evaluation at the vertex `0` and composition with `q`, is a pullback square: every `n`-simplex of `S` has exactly
one lift with prescribed initial vertex over its initial vertex. The same holds for right covering maps, right
anodyne extensions and the vertex `n`. The route: (1) ⇒ (2): by §6.3.4 both `q` and its relative diagonal are left
fibrations, which gives existence and, as in §6.3.4, uniqueness; (2) ⇒ (3) by §6.4.5; (3) ⇒ (1): given a horn
`σ₀ : Λ[n, i] ⟶ X` over `σ`, let `τ` be the unique lift of `σ` with initial vertex `σ₀(0)`; on every face of the
horn containing the vertex `0`, `τ` and `σ₀` agree by uniqueness in dimension `n − 1`; for `n ≥ 2` the edge
`0 → 1` lies in such a face, so `τ` and `σ₀` agree at the vertex `1`, and then on the face opposite the vertex `0`,
when it belongs to the horn, by uniqueness applied to that face; any lift extending `σ₀` has initial vertex
`σ₀(0)`, hence equals `τ`.

*Needs:* §6.3.3, §6.3.4, §6.4.5; Tau Ceti `SSet.leftAnodyneExtensions.hasLiftingProperty`.

### 6.5 Exponentiation for left and right fibrations

For morphisms `i : A ⟶ B` and `f : X ⟶ S` of simplicial sets, the pullback-hom is the map
`ρ : Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X)`; in the library it is `sq.π` for a term
`sq : MonoidalClosed.internalHom.PullbackObjObj i f`. Tau Ceti supplies the main theorems of this section: if `i`
is a monomorphism and `f` a left (right) fibration, then `ρ` is a left (right) fibration,
`SSet.leftFibration_pullbackObjObjπ` and `SSet.rightFibration_pullbackObjObjπ` (Kerodon, Prop. 4.2.5.1, tag 00TP;
HTT, Cor. 2.1.2.9, p. 65); postcomposition `(ihom B).map f : Fun(B, X) ⟶ Fun(B, S)` with a left (right) fibration is
a left (right) fibration, by instances (Kerodon, Cor. 4.2.5.2, tag 00TQ); the pushout-product of a left (right)
anodyne extension with a monomorphism is left (right) anodyne, `SSet.leftAnodyneExtensions_pushoutObjObjι`,
`SSet.leftAnodyneExtensions_pushoutObjObjι'`, `SSet.rightAnodyneExtensions_pushoutObjObjι`,
`SSet.rightAnodyneExtensions_pushoutObjObjι'`, with the subcomplex forms `SSet.leftAnodyneExtensions_unionProd_ι`,
`SSet.rightAnodyneExtensions_unionProd_ι` and the product forms `SSet.leftAnodyneExtensions.whiskerLeft`,
`SSet.leftAnodyneExtensions.whiskerRight` and their right analogues (Kerodon, Prop. 4.2.5.3, tag 0153; HTT,
Cor. 2.1.2.7, p. 64).

**6.5.1.** Prove that the pullback-hom of a left anodyne extension and a left fibration is a trivial Kan fibration
(Kerodon, Prop. 4.2.5.4, tag 0154; HTT, Cor. 2.1.2.9, p. 65). Let `f : X ⟶ S` and `i : A ⟶ B` be morphisms of
simplicial sets and `ρ : Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X)` the pullback-hom. If `f` is a left fibration
and `i` is left anodyne, then `ρ` is a trivial Kan fibration; if `f` is a right fibration and `i` is right anodyne,
then `ρ` is a trivial Kan fibration. In particular, for a left anodyne `i` and a left fibration `f` the fibers of
`ρ` are contractible Kan complexes. The route: by the adjunction `internalHomAdjunction₂.hasLiftingProperty_iff`, a
lifting problem for a monomorphism `j` against `ρ` is a lifting problem for the pushout-product of `j` and `i`
against `f`, and that pushout-product is left anodyne by `SSet.leftAnodyneExtensions_pushoutObjObjι`; the proof is
that of Tau Ceti's `SSet.innerAnodyneExtensions.rlp_monomorphisms_pullbackObjObjπ`.

*Needs:* Tau Ceti `SSet.leftAnodyneExtensions_pushoutObjObjι`, `SSet.rightAnodyneExtensions_pushoutObjObjι`,
`SSet.leftAnodyneExtensions.hasLiftingProperty`, `SSet.rightAnodyneExtensions.hasLiftingProperty`; Mathlib
`MonoidalClosed.internalHom`, `CategoryTheory.Functor.PullbackObjObj`, `internalHomAdjunction₂`.

**6.5.2.** Prove that the pullback-hom of a monomorphism and a left covering map is a left covering map (the
one-sided form of Kerodon, Prop. 3.1.4.7, tag 021G, and Exercise 4.1.5.12, tag 022J). Let `i : A ⟶ B` be a
monomorphism and `f : X ⟶ S` a left covering map. Then `ρ : Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X)` is a left
covering map; in particular `(ihom B).map f : Fun(B, X) ⟶ Fun(B, S)` is a left covering map. The same holds for
right covering maps. The route: by `internalHomAdjunction₂`, lifts of a square from `Λ[n, k].ι` to `ρ` correspond
bijectively to lifts against `f` of a square from the pushout-product of `Λ[n, k].ι` and `i`, which is left
anodyne for `k < n`; conclude by §6.4.6 (2).

*Needs:* §6.3.3, §6.4.6; Tau Ceti `SSet.leftAnodyneExtensions_pushoutObjObjι'`,
`SSet.rightAnodyneExtensions_pushoutObjObjι'`; Mathlib `internalHomAdjunction₂`.

**6.5.3.** Prove that the pullback-hom of a left anodyne extension and a left covering map is an isomorphism
(Kerodon, Exercise 4.2.5.5, tag 032V). Let `f : X ⟶ S` be a left covering map and `i : A ⟶ B` a left anodyne
extension. Then `ρ : Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X)` is an isomorphism of simplicial sets. The same
holds for a right covering map and a right anodyne extension. The route: an `n`-simplex of the target is a square
from `Δ[n] ⊗ i`, composed with the associator, to `f`, and its preimages under `ρ` are the lifts of that square;
`Δ[n] ⊗ i` is left anodyne (`SSet.leftAnodyneExtensions.whiskerLeft`), so by §6.4.6 (2) there is exactly one lift.
Hence `ρ` is bijective on simplices of every dimension.

*Needs:* §6.4.6; Tau Ceti `SSet.leftAnodyneExtensions.whiskerLeft`, `SSet.rightAnodyneExtensions.whiskerLeft`;
Mathlib `internalHomAdjunction₂`.

### 6.6 The homotopy extension lifting property

**6.6.1.** Construct the evaluation maps (Kerodon, §4.2 introduction, tag 014H; Prop. 4.2.6.1, tag 00TE). For a
morphism `f : X ⟶ S` of simplicial sets and `k ∈ {0, 1}`, the map
`ev_k : Fun(Δ[1], X) ⟶ Fun({k}, X) ×_{Fun({k}, S)} Fun(Δ[1], S)` is the pullback-hom of the vertex inclusion
`Λ[1, k].ι : {k} ⟶ Δ[1]` and `f`. API: `Fun({k}, X) ≅ X` naturally, so the target of `ev_k` is identified with
`X ×_S Fun(Δ[1], S)`, the pullback of `f` and of evaluation at the vertex `k`, and under this identification `ev_k`
has components evaluation at `k` and `(ihom Δ[1]).map f`; on vertices, `ev_0` sends an edge `ē` of `X` to the pair
of its source and the edge `f(ē)` of `S`; `ev_k` is natural in `f` for commutative squares, and for a pullback
square exhibiting `f'` as a base change of `f` the map `ev_k` for `f'` is a base change of `ev_k` for `f`; the
opposite functor carries `ev_0` for `f` to `ev_1` for `SSet.opFunctor.map f`, through the isomorphisms
`Fun(B, X)ᵒᵖ ≅ Fun(Bᵒᵖ, Xᵒᵖ)` and `Δ[1]ᵒᵖ ≅ Δ[1]`.

*Needs:* Mathlib `MonoidalClosed.internalHom`, `CategoryTheory.Functor.PullbackObjObj`, `SSet.horn`; Tau Ceti
`SSet.opFunctor`, `SSet.stdSimplex.opIso`.

**6.6.2.** Prove the characterization of left and right fibrations by evaluation maps (Kerodon, Prop. 4.2.6.1,
tag 00TE; HTT, Cor. 2.1.2.10, p. 65). Let `f : X ⟶ S` be a morphism of simplicial sets. Then `f` is a left
fibration if and only if `ev_0` (§6.6.1) is a trivial Kan fibration, and `f` is a right fibration if and only if
`ev_1` is a trivial Kan fibration. The route: "only if" is §6.5.1 for the left anodyne extension `Λ[1, 0].ι`
(`SSet.leftAnodyneExtensions.horn_ι`). For "if": by `internalHomAdjunction₂`, `f` lifts against the pushout-product
of `{0} ⊆ Δ[1]` with every monomorphism, in particular with `Λ[n, i].ι`, that is against the inclusion of
`(Δ[1] × Λ[n, i]) ∪ ({0} × Δ[n])` into `Δ[1] × Δ[n]`. For `0 ≤ i < n` the horn inclusion `Λ[n, i].ι` is a retract of
this inclusion (the mirror form of Kerodon, Lemma 3.1.2.10, tag 00TG): the section is `Δ[n] ≅ {1} × Δ[n]`, and the
retraction is the nerve of the monotone map `r : Fin 2 × Fin (n + 1) → Fin (n + 1)` with `r(0, k) = min(k, i)` and
`r(1, k) = k`. Lifting properties pass to retracts. The right case uses the section `{0} × Δ[n]` and
`r(1, k) = max(k, i)`, `r(0, k) = k`; it also follows from the left case through the opposite functor (§6.6.1).

*Needs:* §6.5.1, §6.6.1; Tau Ceti `SSet.leftAnodyneExtensions.horn_ι`, `SSet.rightAnodyneExtensions.horn_ι`; Mathlib
`internalHomAdjunction₂`, `SSet.prodStdSimplex`, `CategoryTheory.RetractArrow`.

**6.6.3.** Prove the characterization of Kan fibrations by evaluation maps (Kerodon, Cor. 4.2.6.2, tag 0155). A
morphism `f : X ⟶ S` of simplicial sets is a Kan fibration if and only if both `ev_0` and `ev_1` (§6.6.1) are trivial
Kan fibrations. The route: §6.1.1 and §6.6.2.

*Needs:* §6.1.1, §6.6.2.

**6.6.4.** Prove the homotopy extension lifting property (Kerodon, Remark 4.2.6.3, tag 00TB). For a morphism
`f : X ⟶ S` of simplicial sets the following are equivalent: (1) `f` is a left fibration; (2) `ev_0` has the right
lifting property against every monomorphism `i : A ⟶ B`; (3) `f` has the right lifting property against the
pushout-product of `{0} ⊆ Δ[1]` with every monomorphism `i : A ⟶ B`, that is against the inclusion of
`(Δ[1] × A) ∪ ({0} × B)` into `Δ[1] × B`; (4) for every monomorphism `i : A ⟶ B`, every `u : B ⟶ X`, every homotopy
`h : Δ[1] × B ⟶ S` whose restriction to `{0} × B` is `u ≫ f`, and every `h₀ : Δ[1] × A ⟶ X` lifting the restriction
of `h` and restricting to `i ≫ u` on `{0} × A`, there is `h̄ : Δ[1] × B ⟶ X` with `h̄ ≫ f = h`, with restriction
`u` to `{0} × B` and with restriction `h₀` to `Δ[1] × A`. The same equivalences hold for right fibrations with
`ev_1` and the vertex `1`. The route: (1) ⇔ (2) is §6.6.2; (2) ⇔ (3) is `internalHomAdjunction₂`; (3) ⇔ (4)
unwinds the pushout. The implication (1) ⇒ (4) is Tau Ceti's `SSet.exists_lift_cylinder_ι₀_of_mono`, and its right
analogue `SSet.exists_lift_cylinder_ι₁_of_mono`, stated for the cylinder `B ⊗ Δ[1]` with `ι₀`, `ι₁`; the statements
here are transported along the braiding `Δ[1] ⊗ B ≅ B ⊗ Δ[1]`.

*Needs:* §6.6.1, §6.6.2; Tau Ceti `SSet.exists_lift_cylinder_ι₀_of_mono`, `SSet.exists_lift_cylinder_ι₁_of_mono`,
`SSet.leftAnodyneExtensions_ι₀`, `SSet.rightAnodyneExtensions_ι₁`; Mathlib `internalHomAdjunction₂`.

**6.6.5.** Prove that three sets of maps generate the left anodyne extensions (HTT, Prop. 2.1.2.6, p. 63; Kerodon,
Prop. 4.2.6.1, tag 00TE; Remark 4.2.6.3, tag 00TB; Prop. 4.2.5.3, tag 0153). Consider (a) the left horn inclusions
`SSet.leftHornInclusions`; (b) the inclusions of `(Δ[1] × ∂Δ[m]) ∪ ({0} × Δ[m])` into `Δ[1] × Δ[m]` for `m ≥ 0`,
the pushout-products of `Λ[1, 0].ι` with `∂Δ[m].ι`; (c) the pushout-products of `Λ[1, 0].ι` with all monomorphisms
of `SSet`. Then the three classes have the same right lifting class, namely `SSet.leftFibrations`, and for each of
them the class `rlp.llp` is `SSet.leftAnodyneExtensions`; with §6.4.1, each generates the left anodyne extensions as
a weakly saturated class. The same holds for the right horn inclusions and the vertex `1`. The route: (b) and (c)
have the same right lifting class by adjunction, since both say that `ev_0` lifts against boundary inclusions,
respectively all monomorphisms (Mathlib `SSet.rlp_monomorphisms`); that class is `SSet.leftFibrations` by §6.6.4.

*Needs:* §6.4.1, §6.6.4; Mathlib `SSet.rlp_monomorphisms`, `SSet.modelCategoryQuillen.I`,
`CategoryTheory.Functor.PushoutObjObj`; Tau Ceti `SSet.leftAnodyneExtensions_eq_llp_rlp`.

**6.6.6.** Prove the characterization of covering maps by evaluation maps (Kerodon, Exercise 4.2.6.4, tag 0232).
Let `f : X ⟶ S` be a morphism of simplicial sets. Then `f` is a left covering map if and only if `ev_0` (§6.6.1) is
an isomorphism; `f` is a right covering map if and only if `ev_1` is an isomorphism; `f` is a covering map if and
only if both `ev_0` and `ev_1` are isomorphisms. In particular, for a left covering map `f`, every homotopy
`h : Δ[1] × B ⟶ S` and every `u : B ⟶ X` with `u ≫ f` equal to the restriction of `h` to `{0} × B` admit exactly one
lift `h̄ : Δ[1] × B ⟶ X` of `h` restricting to `u`. The route: "only if" is §6.5.3 for `Λ[1, 0].ι`. For "if": every
square from a monomorphism `j` to the isomorphism `ev_0` has exactly one lift, so by `internalHomAdjunction₂`,
which is a bijection on lifts, every square from the pushout-product of `{0} ⊆ Δ[1]` and `j` to `f` has exactly
one lift; for `j = Λ[n, i].ι` with `i < n`, existence and uniqueness of lifts pass to the retract `Λ[n, i].ι` of
that pushout-product (the retract of §6.6.2). The last assertion by §6.3.6.

*Needs:* §6.3.3, §6.3.6, §6.5.3, §6.6.1, §6.6.2; Mathlib `internalHomAdjunction₂`, `CategoryTheory.RetractArrow`.

### Examples

- The inclusion of the vertex `1` into `Δ[1]` is a left fibration and not a right fibration, hence not a Kan
  fibration: a simplex of `Δ[1]` whose horn `Λ[n, i]`, `i < n`, maps to the vertex `1` has initial vertex `1` and
  is constant, while the square from `Λ[1, 1].ι` given by the edge `0 → 1` has no lift (Kerodon, Warning 4.2.1.6,
  tag 00TD). Dually the inclusion of the vertex `0` is a right fibration and not a left fibration. Being
  monomorphisms, these are also a left covering map that is not a right covering map, and conversely (Kerodon,
  Example 4.2.3.12, tag 022S).
- The inclusion `Λ[1, 0].ι` of the vertex `0` into `Δ[1]` is left anodyne and not right anodyne, hence not inner
  anodyne: it is a right fibration, and the square from it to itself with identity horizontal maps has no lift
  (Kerodon, Example 4.2.4.6, tag 014Y). So the inclusions inner anodyne ⊆ left anodyne ⊆ anodyne and inner anodyne
  ⊆ right anodyne ⊆ anodyne of tag 014W are all strict.
- For a category `E`, the functor to the terminal category is a fibration in groupoids exactly when `E` is a
  groupoid, and a left or right covering functor exactly when `E` is discrete (Kerodon, Example 4.2.2.7, tag 015C;
  Example 4.2.3.4, tag 01QM). Correspondingly `X ⟶ Δ[0]` is a left covering map exactly when `X` is discrete
  (§6.3.8), while the nerve of the groupoid with two objects and a unique morphism between any two objects is a Kan
  complex whose map to `Δ[0]` is a left fibration and not a left covering map.
- The inclusion of one object into the groupoid with two objects and a unique morphism between any two objects is
  an equivalence of categories and is not a fibration in groupoids: the morphism from the other object has no
  lift (Kerodon, Warning 4.2.2.2, tag 015L).
- The forgetful functor from pointed types to types is a left covering functor and not a right covering functor:
  a function `X ⟶ Y` and a point `y` of `Y` do not determine a point of `X` over `y` (Kerodon, Example 4.2.3.3,
  tag 01QL). Its nerve is a left covering map by §6.3.7.
- For a functor `U : E ⥤ C` between groupoids that is an opfibration in groupoids, `nerveMap U` is a left fibration
  between Kan complexes (§6.2.4); the functor from the walking arrow to the terminal category is not an opfibration
  in groupoids, in accordance with `Δ[1] ⟶ Δ[0]` not being a left fibration.
- The map `Δ[1] ⟶ Δ[0]` is an inner fibration that is neither a left nor a right fibration: the horn
  `Λ[2, 0] ⟶ Δ[1]` whose edge `0 → 1` is the nondegenerate edge and whose edge `0 → 2` is degenerate at the vertex
  `0` has no filler, since `Δ[1]` has no edge from its vertex `1` to its vertex `0`. By base change (tag 014N) the
  projection `Δ[1] × Δ[1] ⟶ Δ[1]` is neither a left nor a right fibration.

### Dependencies

The layer uses from Tau Ceti the classes `SSet.LeftFibration`, `SSet.RightFibration`, `SSet.leftAnodyneExtensions`,
`SSet.rightAnodyneExtensions` with their closure properties, opposites, small object argument instances,
pushout-product and pullback-hom theorems and cylinder lifting lemmas, the simplicial fiber `SSet.fiber`, and the
nerve API (`CategoryTheory.nerve.opIso`, `CategoryTheory.nerve.isDiscreteIso`,
`SSet.mem_essImage_nerveFunctor_iff`); from Mathlib the lifting-property calculus of `MorphismProperty`, the small
object argument, the internal hom of `SSet` with `internalHomAdjunction₂`, the nerve and its adjunction, and the
fibered-category vocabulary (`Functor.IsHomLift`, `Functor.IsStronglyCartesian`, `Functor.IsStronglyCocartesian`,
`Functor.IsFibered`, `Functor.Fiber`). From ModelCategoryTheory it uses Part WeakFactorizationSystems
§2.1.4. From earlier layers of this Part it uses Kan fibrations, anodyne morphisms and covering maps of simplicial
sets (§1.1; Kerodon §3.1.1–§3.1.4) and inner fibrations and inner covering maps (§5.1, §5.5). No statement of
this layer uses a model structure.

## Layer 7: The slice and join constructions

This layer builds the join and the slice in three settings and relates them: for categories (§7.1, §7.2), for
simplicial sets (§7.3, §7.5) and for topological spaces (§7.4). It then proves the fibration properties of
slices that make them usable in the theory of ∞-categories: for an ∞-category `C` and a diagram `f : K ⟶ C` the
projections `C_{/f} ⟶ C` and `C_{f/} ⟶ C` are a right and a left fibration (§7.6), with relative versions over
an inner fibration, and the corresponding statements for left and right fibrations, Kan complexes, weakly
contractible diagrams and trivial Kan fibrations (§7.7). All of these come from one mechanism: a lifting
problem against a map of slices is an extension problem along a pushout-join, and the pushout-joins of horn and
boundary inclusions of simplices are horn inclusions. The source is Kerodon §4.3.

The layer rests on the libraries. Mathlib supplies the join of categories `CategoryTheory.Join` (notation
`C ⋆ D`), the slice categories `Over` and `Under`, the categories `Limits.Cone F` and `Limits.Cocone F`, the
cones `WithTerminal` and `WithInitial`, and the monoidal category `AugmentedSimplexCategory`. Tau Ceti supplies
the join `SSet.join K L` of simplicial sets with its universal property, functoriality, associator, opposite
and its values on simplices, horns and boundaries, the slice `SSet.slice p` and coslice `SSet.coslice p` with
their universal properties, and the fibration theorems for slices of inner, left, right and trivial
fibrations. Each section states which Kerodon entries are these declarations, and its labelled statements are
the remaining constructions and compatibilities.

Conventions. A join `K ⋆ L` has `K` over the vertex `0` and `L` over the vertex `1` of `Δ[1]`: there is an edge
from every vertex of `K` to every vertex of `L` and none in the other direction (witness: `Δ[0] ⋆ Δ[0] ≅ Δ[1]`
by `SSet.join.isoOfIsTerminal`, with `SSet.join.inl` the vertex `0`). The left cone is `K◁ = Δ[0] ⋆ K` and
the right cone is `K▷ = K ⋆ Δ[0]` (witness: `(∂Δ[n])▷` is the horn `Λ[n+1, n+1]` and `(∂Δ[n])◁` is the horn
`Λ[n+1, 0]`). The slice `X_{/f}` has as `n`-simplices the maps `Δ[n] ⋆ K ⟶ X` extending `f`, the coslice
`X_{f/}` the maps `K ⋆ Δ[n] ⟶ X` extending `f` (witness: for an object `x` of a category `C`, `N(C)_{/x}` is
the nerve of `Over x` and `N(C)_{x/}` is the nerve of `Under x`).

### 7.1 Slices of categories

The slice category `C_{/S}` of a category `C` over an object `S` (Kerodon, Constr. 4.3.1.1, tag 015P) is
Mathlib's `Over S`, and the coslice category `C_{S/}` (Kerodon, Var. 4.3.1.4, tag 015S) is `Under S`, with
forgetful functors `Over.forget S` and `Under.forget S`. Their duality (Kerodon, Rem. 4.3.1.5, tag 015T) is
`Over.opEquivOpUnder` and `Under.opEquivOpOver`. For a functor `F : K ⥤ C`, the slice category `C_{/F}` of
Kerodon (Constr. 4.3.1.8, tag 015V), defined as the fibre product of `C` and `Over F` over the functor category
`K ⥤ C` along the constant-diagram functor, is the category `CostructuredArrow (Functor.const K) F`, which
Mathlib identifies with the category of cones `Limits.Cone F` by `Limits.Cone.equivCostructuredArrow`
(Kerodon, Rem. 4.3.1.11, tag 015Y); dually `C_{F/}` is `Limits.Cocone F`, with
`Limits.Cocone.equivStructuredArrow`. In this roadmap `C_{/F}` means `Limits.Cone F` and `C_{F/}` means
`Limits.Cocone F`; an object of `C_{/F}` is a cone with apex `c.pt` and legs `c.π`, and the forgetful functor
`C_{/F} ⥤ C` is `Limits.Cones.forget F`. The duality between the two (Kerodon, Rem. 4.3.1.9, tag 015W) is
`Limits.coconeEquivalenceOpConeOp`, and the functoriality of `C_{/F}` in `F`, in `K` and in `C` is
`Limits.Cones.postcompose`, `Limits.Cones.whiskering` and `Limits.Cones.functoriality`.

**7.1.1.** Prove that the forgetful functors of slice categories are covering functors (Kerodon, Rem. 4.3.1.6,
tag 0233). Let `C` be a category and `F : K ⥤ C` a functor. Then `Limits.Cones.forget F : Limits.Cone F ⥤ C`
is a right covering functor: for every cone `c` over `F` and every morphism `u : X ⟶ c.pt` of `C` there is a
unique morphism of cones with target `c` whose image in `C` is `u`. Dually `Limits.Cocones.forget F` is a left
covering functor. In particular, for an object `S` of `C`, `Over.forget S` is a right covering functor and
`Under.forget S` is a left covering functor. The route: the lift of `u` is the cone with apex `X` and legs
`u ≫ c.π.app k`; uniqueness is immediate from the definition of a morphism of cones.

*Needs:* `Limits.Cone`, `Limits.Cones.forget`, `Over.forget`, `Under.forget`; left and right covering functors,
Part InfinityCategoryFoundations §6.3 (tag 01QH).

**7.1.2.** Prove that slice categories are fibres of the evaluation functors of the arrow category (Kerodon,
Rem. 4.3.1.7, tag 015U). Let `C` be a category and `S` an object. The functor `Over S ⥤ Arrow C` sending
`f : X ⟶ S` to the arrow `f` is faithful and injective on objects; an arrow is in its image exactly when its
target is `S`, and a morphism of `Arrow C` between two objects of the image is in the image exactly when its
right component is `𝟙 S`. Dually `Under S ⥤ Arrow C` identifies `Under S` with the arrows of source `S` and the
morphisms of arrows with left component `𝟙 S`. In other words `Over S` is the oriented fibre product of
`𝟭 C` and the object `S`, which is how Mathlib defines it (`Over S = CostructuredArrow (𝟭 C) S`, a `Comma`
category).

*Needs:* `Over`, `Under`, `Arrow`, `Comma`.

**7.1.3.** Construct the equivalence between slices over a one-object diagram and slices over an object
(Kerodon, Ex. 4.3.1.10, tag 015X). Let `C` be a category and `S` an object, and let
`F : Discrete PUnit ⥤ C` be the functor with value `S`. Construct equivalences of categories
`Limits.Cone F ≌ Over S` and `Limits.Cocone F ≌ Under S` which are bijective on objects, commute strictly with
the forgetful functors to `C`, and send a cone to its unique leg.

*Needs:* `Limits.Cone`, `Limits.Cocone`, `Over`, `Under`, `Discrete`.

**7.1.4.** Construct the equivalence between the slice over a diagram and the slice over its limit (Kerodon,
Rem. 4.3.1.12, tag 015Z). Let `F : K ⥤ C` be a functor and `c` a limit cone of `F` (`Limits.IsLimit c`).
Construct an equivalence `Over c.pt ≌ Limits.Cone F`, sending `u : X ⟶ c.pt` to the cone with apex `X` and legs
`u ≫ c.π.app k`, commuting strictly with the forgetful functors to `C`, and bijective on objects. Dually, for a
colimit cocone `c` of `F`, construct `Under c.pt ≌ Limits.Cocone F`. The route: the universal property
`Limits.IsLimit.homEquiv` of the limit cone gives the bijection on objects and on morphisms.

*Needs:* `Limits.IsLimit`, `Limits.IsColimit`, `Limits.Cone`, `Over`, `Under`.

### 7.2 Joins of categories

The join `C ⋆ D` of two categories (Kerodon, Def. 4.3.2.1, tag 0161) is Mathlib's `CategoryTheory.Join C D`,
with objects `Join.left c` and `Join.right d`, the fully faithful inclusions `Join.inclLeft C D` and
`Join.inclRight C D` (Kerodon, Rem. 4.3.2.2, tag 0162), the unique morphism `Join.edge c d` from `left c` to
`right d`, and no morphism from `right d` to `left c` (`Join.false_of_right_to_left`). The functoriality
`F ⋆ G` (Kerodon, Rem. 4.3.2.3, tag 0163) is `Join.mapPair F G`, with `Join.mapPairId`, `Join.mapPairComp` and
the pseudofunctors `Join.pseudofunctorLeft` and `Join.pseudofunctorRight`. A functor out of a join is built by
`Join.mkFunctor F G α` from functors `F : C ⥤ E`, `G : D ⥤ E` and a natural transformation
`α : Prod.fst C D ⋙ F ⟶ Prod.snd C D ⋙ G`, the universal such transformation being `Join.edgeTransform`, and
natural transformations between functors out of a join are built by `Join.mkNatTrans`. The compatibility with
opposites `(C ⋆ D)ᵒᵖ ≌ Dᵒᵖ ⋆ Cᵒᵖ` (Kerodon, Warn. 4.3.2.8, tag 0168) is `Join.opEquiv`.

**7.2.1.** Prove the universal property of the join of categories (Kerodon, Prop. 4.3.2.13, tag 016D;
Rem. 4.3.2.14, tag 016E; HTT, Rem. 2.3.1.1, p. 97). Let `C`, `D`, `E` be categories and `F : C ⥤ E`,
`G : D ⥤ E` functors. Then whiskering with `Join.edgeTransform` is a bijection from the set of functors
`U : C ⋆ D ⥤ E` with `Join.inclLeft C D ⋙ U = F` and `Join.inclRight C D ⋙ U = G` to the set of natural
transformations `Prod.fst C D ⋙ F ⟶ Prod.snd C D ⋙ G`, with inverse `Join.mkFunctor F G`. Consequently, for
small categories, the square in `Cat` with corners `(C × D) ⊕ (C × D)`, `C × ULift (Fin 2) × D`, `C ⊕ D` and
`C ⋆ D`, whose top map is the inclusion of the two ends, whose left map is the sum of the two projections, whose
bottom map is `Join.fromSum C D` and whose right map sends `(c, 0, d)` to `left c`, `(c, 1, d)` to `right d`
and the morphism from `(c, 0, d)` to `(c, 1, d)` to `Join.edge c d`, is a pushout square. The route: existence
is `Join.mkFunctor` with `Join.mkFunctor_edgeTransform`; uniqueness follows from `Join.homInduction`, since a
functor out of `C ⋆ D` is determined by its restrictions to the two inclusions and its values on the edges
(Kerodon's proof).

*Needs:* `Join.mkFunctor`, `Join.edgeTransform`, `Join.homInduction`, `Join.fromSum`, `Cat`.

**7.2.2.** Construct the join functor on the category of small categories (Kerodon, Rem. 4.3.2.3, tag 0163).
Prove that `Join.mapPair` is strictly functorial: `Join.mapPair (𝟭 C) (𝟭 D) = 𝟭 (C ⋆ D)` and
`Join.mapPair (F ⋙ F') (G ⋙ G') = Join.mapPair F G ⋙ Join.mapPair F' G'` as equalities of functors, the
isomorphisms `Join.mapPairId` and `Join.mapPairComp` being identities on objects. Construct the resulting
bifunctor `Cat.{v, u} ⥤ Cat.{v, u} ⥤ Cat.{v, u}` with value `Cat.of (C ⋆ D)` on objects, and the natural
transformations `Join.inclLeft` and `Join.inclRight` from the two projections.

*Needs:* `Join.mapPair`, `Join.mapPairId`, `Join.mapPairComp`, `Cat`.

**7.2.3.** Prove that the empty category is a unit for the join (Kerodon, Ex. 4.3.2.4, tag 0164). If `D` is a
category with no objects (`IsEmpty D`), then `Join.inclLeft C D : C ⥤ C ⋆ D` is an equivalence of categories
which is bijective on objects; if `C` has no objects, the same holds for `Join.inclRight C D`. These
equivalences are natural in the other variable.

*Needs:* `Join.inclLeft`, `Join.inclRight`.

**7.2.4.** Construct the associativity isomorphism of joins of categories (Kerodon, Rem. 4.3.2.6, tag 0166).
For categories `C`, `D`, `E` construct an equivalence `(C ⋆ D) ⋆ E ≌ C ⋆ (D ⋆ E)` whose functor and inverse are
bijective on objects and mutually inverse as functors (equalities, not only isomorphisms), which commutes
strictly with the three inclusions of `C`, `D` and `E` into both sides, and is the unique functor with this
property. Prove its naturality with respect to `Join.mapPair` and the pentagon identity for four categories.
The route: both directions are given by `Join.mkFunctor` applied twice; the identities follow from the
uniqueness clause of §7.2.1.

*Needs:* §7.2.1; `Join.mkFunctor`, `Join.mapPair`.

**7.2.5.** Construct the monoidal structure on small categories given by the join (Kerodon, Rem. 4.3.2.7,
tag 0167). Construct a term of `MonoidalCategory Cat.{v, u}` whose tensor product is the bifunctor of §7.2.2,
whose unit is the empty category, whose associator is §7.2.4 and whose unitors are §7.2.3. It is a term and not
an instance, because `Cat` carries its cartesian monoidal structure as an instance. Prove that the full
subcategory of `Cat` on the finite linearly ordered sets `Fin n`, `n ≥ 0`, is closed under this tensor product
and contains the unit, and that the resulting monoidal category is monoidally equivalent to Mathlib's
`AugmentedSimplexCategory` with its monoidal structure, the object `Fin (n + 1)` corresponding to
`WithInitial.of ⦋n⦌` and the empty category to `WithInitial.star` (Kerodon, Rem. 4.3.3.8, tag 016T, first part).

*Needs:* §7.2.2, §7.2.3, §7.2.4; `AugmentedSimplexCategory` and its `MonoidalCategory` instance.

**7.2.6.** Construct the comparison between cones and joins with a point (Kerodon, Ex. 4.3.2.5, tag 0165;
Ex. 4.3.2.15, tag 016F). The right cone `C▷` of a category is Mathlib's `WithTerminal C` and the left cone `C◁`
is `WithInitial C`; the cone points are `WithTerminal.star` and `WithInitial.star`. Construct equivalences
`C ⋆ Discrete PUnit ≌ WithTerminal C` and `Discrete PUnit ⋆ C ≌ WithInitial C`, bijective on objects with
strictly inverse functors, carrying `Join.inclLeft` to `WithTerminal.incl`, respectively `Join.inclRight` to
`WithInitial.incl`, and the object of `Discrete PUnit` to the cone point; prove their compatibility with
opposites (`Join.opEquiv` against the duality between `WithTerminal Cᵒᵖ` and `(WithInitial C)ᵒᵖ`). Prove that
for a small category `C` the square in `Cat` with corners `C`, `C × ULift (Fin 2)`, the terminal category and
`WithTerminal C`, whose top map is the inclusion at `1` and whose right map restricts to `WithTerminal.incl`
at `0` and is constant at the cone point at `1`, is a pushout square, and dually for `WithInitial C` with the
inclusion at `0`.

*Needs:* §7.2.1; `WithTerminal`, `WithInitial`, `WithTerminal.incl`, `WithTerminal.star`.

**7.2.7.** Prove the universal property of the slice category in terms of joins (Kerodon, Prop. 4.3.2.10,
tag 016A; Ex. 4.3.2.11, tag 016B; Ex. 4.3.2.12, tag 016C). Let `C`, `D`, `E` be categories and `G : D ⥤ E` a
functor. For every functor `U : C ⋆ D ⥤ E` with `Join.inclRight C D ⋙ U = G`, the functor
`Φ(U) : C ⥤ Limits.Cone G` sends `c` to the cone with apex `U.obj (left c)` and legs `U.map (Join.edge c d)`.
Then `U ↦ Φ(U)` is a bijection from the set of functors `U : C ⋆ D ⥤ E` with `Join.inclRight C D ⋙ U = G` to
the set of functors `C ⥤ Limits.Cone G`, natural in `C`, and `Φ(U) ⋙ Limits.Cones.forget G =
Join.inclLeft C D ⋙ U`. Two special cases: the objects of `Limits.Cone G` correspond bijectively to the
functors `WithInitial D ⥤ E` whose restriction along `WithInitial.incl` is `G`; and for an object `S` of `E`,
functors `C ⥤ Over S` correspond bijectively to functors `WithTerminal C ⥤ E` sending the cone point to `S`,
which is Mathlib's `WithTerminal.liftFromOver` and `WithTerminal.equivComma`. The route: the inclusion
`Join.inclLeft C D` factors uniquely through `Limits.Cone (Join.inclRight C D)` by the cone of edges (Kerodon,
Lemma 4.3.2.9, tag 0169); composing with `Limits.Cones.functoriality` gives `Φ`, and the inverse is
`Join.mkFunctor` applied to the legs, by §7.2.1.

*Needs:* §7.2.1, §7.2.6; `Limits.Cone`, `Limits.Cones.functoriality`, `WithTerminal.liftFromOver`,
`WithTerminal.equivComma`.

**7.2.8.** Prove the universal property of the coslice category in terms of joins (Kerodon, Cor. 4.3.2.16,
tag 016G). Let `C`, `D`, `E` be categories and `F : C ⥤ E` a functor. Sending a functor `U : C ⋆ D ⥤ E` with
`Join.inclLeft C D ⋙ U = F` to the functor `D ⥤ Limits.Cocone F`, `d ↦` (the cocone with apex
`U.obj (right d)` and legs `U.map (Join.edge c d)`), is a bijection onto the set of functors
`D ⥤ Limits.Cocone F`, natural in `D`. The objects of `Limits.Cocone F` correspond to the functors
`WithTerminal C ⥤ E` restricting to `F`, and functors `D ⥤ Under S` to functors `WithInitial D ⥤ E` sending the
cone point to `S` (`WithInitial.liftFromUnder`). The route: apply §7.2.7 to the opposite categories, using
`Join.opEquiv` and `Limits.coconeEquivalenceOpConeOp`.

*Needs:* §7.2.7; `Join.opEquiv`, `Limits.coconeEquivalenceOpConeOp`, `WithInitial.liftFromUnder`.

**7.2.9.** Prove that the slice and coslice constructions are right adjoint to the join (Kerodon,
Cor. 4.3.2.17, tag 016H). For a small category `D`, the functor `Cat ⥤ Under (Cat.of D)` sending `C` to
`Join.inclRight C D : D ⥤ C ⋆ D` has a right adjoint, given on objects by `(G : D ⥤ E) ↦ Limits.Cone G`. For a
small category `C`, the functor `Cat ⥤ Under (Cat.of C)` sending `D` to `Join.inclLeft C D` has a right
adjoint, given on objects by `(F : C ⥤ E) ↦ Limits.Cocone F`. The route: the natural bijections of §7.2.7 and
§7.2.8 are the hom-set bijections of the adjunctions (`Adjunction.mkOfHomEquiv`), the action of the right
adjoints on morphisms being `Limits.Cones.functoriality` and `Limits.Cones.whiskering`.

*Needs:* §7.2.2, §7.2.7, §7.2.8; `Adjunction.mkOfHomEquiv`, `Under`.

**7.2.10.** Prove that the slice category is a fibre of a restriction functor between functor categories
(Kerodon, Rem. 4.3.2.18, tag 016J). Let `G : D ⥤ E` be a functor. The functor
`Limits.Cone G ⥤ (WithInitial D ⥤ E)` of §7.2.7 is faithful and injective on objects; a functor
`V : WithInitial D ⥤ E` is in its image exactly when `WithInitial.incl ⋙ V = G`, and a natural transformation
between two functors of the image is in the image exactly when its restriction along `WithInitial.incl` is the
identity of `G`. Dually `Limits.Cocone F` is the fibre over `F` of the restriction functor
`(WithTerminal C ⥤ E) ⥤ (C ⥤ E)`. The route: §7.2.7 for objects and `Join.mkNatTrans` with §7.2.6 for
morphisms.

*Needs:* §7.2.6, §7.2.7, §7.2.8; `Join.mkNatTrans`.

### 7.3 Joins of simplicial sets

The join of simplicial sets (Kerodon, Constr. 4.3.3.13, tag 016Y; HTT, Def. 1.2.8.1, p. 40) is Tau Ceti's
`SSet.join K L`. It is defined through its universal property (Kerodon, Rem. 4.3.3.23, tag 0234): a map
`X ⟶ SSet.join K L` is a triple `SSet.JoinData X K L` consisting of a map `p : X ⟶ Δ[1]`, a map to `K` from the
part `SSet.joinFiber p 0` of `X` over the vertex `0` and a map to `L` from the part `SSet.joinFiber p 1` over
the vertex `1`; this is `SSet.join.homEquiv`, natural in `X` (`SSet.join.representableBy`), and the simplices of
the join are the join data on standard simplices (`SSet.join.objEquiv`). The library supplies the projection
`SSet.join.π : K ⋆ L ⟶ Δ[1]`, the monomorphisms `SSet.join.inl` and `SSet.join.inr` with images the two fibres
of `π` (Kerodon, Rem. 4.3.3.16, tag 016Z; `SSet.join.range_inl`, `SSet.join.range_inr`), the functoriality
`SSet.join.map f g` with `SSet.join.map_id` and `SSet.join.map_comp`, which preserves monomorphisms (Kerodon,
Rem. 4.3.3.18, tag 0171; `SSet.join.mono_map`) and pullback squares (`SSet.join.isPullback_map`), the edge
`SSet.join.edgeMk x y` from a vertex of `K` to a vertex of `L`, the unit isomorphisms for an empty factor
(Kerodon, Ex. 4.3.3.15, tag 0174; `SSet.join.isIso_inl`, `SSet.join.isIso_inr`), the compatibility with
opposites `SSet.join.opIso : (K ⋆ L)ᵒᵖ ≅ Lᵒᵖ ⋆ Kᵒᵖ` (Kerodon, Rem. 4.3.3.22, tag 0173), the associator
`SSet.join.associator : (K ⋆ L) ⋆ M ≅ K ⋆ (L ⋆ M)` with its naturality and its restrictions to the three
factors, the triple universal property `SSet.TripleJoinData` with `SSet.join.leftTripleHomEquiv` and
`SSet.join.rightTripleHomEquiv`, the isomorphism `SSet.join.stdSimplexIso n m : Δ[n] ⋆ Δ[m] ≅ Δ[n + m + 1]`
sending the vertex `j` of `Δ[n]` to `j` and the vertex `j` of `Δ[m]` to `n + 1 + j`, and Joyal's theorem that
the join of two ∞-categories is an ∞-category (Kerodon, Cor. 4.3.3.25, tag 02QV; HTT, Prop. 1.2.8.3, p. 41;
`SSet.join.quasicategory`). The statements of this section relate this join to Kerodon's construction through
augmented simplicial sets, organize it into a monoidal structure, and add the compatibilities with nerves,
skeleta, inner fibrations, cones and colimits.

**7.3.1.** Define the join of augmented simplicial sets (Kerodon, Not. 4.3.3.1, tag 016L; Constr. 4.3.3.2,
tag 016M; Ex. 4.3.3.3, tag 016N; Rem. 4.3.3.4, tag 016P; Rem. 4.3.3.5, tag 016Q; Rem. 4.3.3.6, tag 016R;
Rem. 4.3.3.8, tag 016T). Kerodon's category `Lin` of finite linearly ordered sets is replaced by its skeleton,
Mathlib's `AugmentedSimplexCategory`, whose monoidal structure is the ordinal sum (the join of §7.2.5); an
augmented simplicial set is a functor `AugmentedSimplexCategoryᵒᵖ ⥤ Type u`. Define the join `X ⋆ Y` of two
augmented simplicial sets as their Day convolution (`CategoryTheory.MonoidalCategory.DayConvolution`) with
respect to this monoidal structure, and the resulting monoidal structure on
`AugmentedSimplexCategoryᵒᵖ ⥤ Type u`. API: the explicit formula, an element of `(X ⋆ Y)(J)` is a triple
`(I, x, y)` of an initial segment `I ⊑ J` (a downward closed subset), an element `x ∈ X(I)` and an element
`y ∈ Y(J ∖ I)`, a nondecreasing map `α : J' ⟶ J` acting by `(I, x, y) ↦ (α⁻¹(I), X(α|)(x), Y(α|)(y))`; the
unit is the functor `E` with `E(∅)` a point and `E(J)` empty for `J` nonempty; the tensor product preserves
colimits in each variable; the Yoneda embedding is monoidal, that is, the join of the functors represented by
`I` and `J` is represented by `I ⊗ J`; the associator is given on triples by reassociating initial segments
`I ⊑ J' ⊑ K`.

*Needs:* §7.2.5; `AugmentedSimplexCategory` with its `MonoidalCategory` instance,
`CategoryTheory.MonoidalCategory.DayConvolution`.

**7.3.2.** Prove that simplicial sets are the augmented simplicial sets with a one-point value on the empty set
(Kerodon, Not. 4.3.3.9, tag 016U; Rem. 4.3.3.10, tag 016V; Prop. 4.3.3.11, tag 016W; Rem. 4.3.3.12, tag 016X).
Let `Fun_*` be the full subcategory of `AugmentedSimplexCategoryᵒᵖ ⥤ Type u` on the functors `X` for which
`X(WithInitial.star)` has exactly one element. Then restriction along `AugmentedSimplexCategory.inclusion` is an
equivalence of categories `Fun_* ≌ SSet.{u}`, with inverse `X ↦ X⁺`, where `X⁺` agrees with `X` on
`SimplexCategory` and has value `PUnit` on `WithInitial.star`. The subcategory `Fun_*` contains the unit `E` and
is closed under the join of §7.3.1, since `(X ⋆ Y)(∅) = X(∅) × Y(∅)`; it therefore inherits a monoidal
structure. The route: an augmented simplicial set is a simplicial set with a cocone to a set
(`AugmentedSimplexCategory.equivAugmentedSimplicialObject`), and the cocone to a one-point set is unique.

*Needs:* §7.3.1; `AugmentedSimplexCategory.inclusion`, `AugmentedSimplexCategory.equivAugmentedSimplicialObject`.

**7.3.3.** Prove that `SSet.join` is the join of Kerodon and describe its simplices (Kerodon, Constr. 4.3.3.13, tag
016Y; Rem. 4.3.3.17, tag 0170; Rem. 4.3.3.19, tag 0172; HTT, Def. 1.2.8.1, p. 40). For simplicial sets `X` and `Y`
there is an isomorphism, natural in both variables, between `SSet.join X Y` and the restriction to
`SimplexCategoryᵒᵖ` of the join `X⁺ ⋆ Y⁺` of §7.3.1; under it `SSet.join.π` records the initial segment.
Explicitly, for every `n` there is a bijection `(X ⋆ Y)_n ≃ X_n ⊕ (Σ p q, p + 1 + q = n, X_p × Y_q) ⊕ Y_n` in which
the first and last summands are the images of `SSet.join.inl` and `SSet.join.inr` and a pair `(σ₋, σ₊)` of the
middle summand is the simplex `Δ[n] ≅ Δ[p] ⋆ Δ[q] ⟶ X ⋆ Y` given by `SSet.join.stdSimplexIso p q` and
`SSet.join.map σ₋ σ₊`. Thus every simplex of `X ⋆ Y` factors through `X`, or through `Y`, or as `σ₋ ⋆ σ₊` with `p`,
`q`, `σ₋`, `σ₊` unique, and exactly one of the three cases occurs. The face and degeneracy operators act on the
outer summands as in `X` and `Y`, and on the middle summand by `d_i(σ₋, σ₊) = (d_i σ₋, σ₊)` for `i ≤ p` and `(σ₋,
d_{i-1-p} σ₊)` for `i > p`, and `s_i(σ₋, σ₊) = (s_i σ₋, σ₊)` for `i ≤ p` and `(σ₋, s_{i-1-p} σ₊)` for `i > p`; here
the face of a `0`-simplex is the empty simplex, so that for `p = 0` the face `d_0(σ₋, σ₊)` is the simplex `σ₊` of
the summand `Y_{n-1}`, and for `q = 0` the face `d_n(σ₋, σ₊)` is the simplex `σ₋` of the summand `X_{n-1}`. The
route: `SSet.join.objEquiv` identifies a simplex with join data on `Δ[n]`; a map `Δ[n] ⟶ Δ[1]` is an initial
segment of `⦋n⦌`, and its two fibres are the faces on the segment and on its complement
(`SSet.join.exists_eq_comp_inr_or_exists_eq_comp_map`, `SSet.join.stdSimplexIso`).

*Needs:* §7.3.1, §7.3.2; `SSet.join.objEquiv`, `SSet.join.π`, `SSet.join.stdSimplexIso`,
`SSet.join.exists_eq_comp_inr_or_exists_eq_comp_map`.

**7.3.4.** Construct the monoidal structure on simplicial sets given by the join (Kerodon, Rem. 4.3.3.32,
tag 017C; Ex. 4.3.3.15, tag 0174; Constr. 4.3.3.13, tag 016Y). Construct the join bifunctor
`SSet.{u} ⥤ SSet.{u} ⥤ SSet.{u}` from `SSet.join.map`, and a term of `MonoidalCategory SSet.{u}` (a term, not
an instance: `SSet` carries its cartesian monoidal structure as an instance) with this tensor product, the
empty simplicial set as unit, `SSet.join.associator` as associator and the inverses of `SSet.join.inl` and
`SSet.join.inr` for an empty factor as unitors. Prove the pentagon and triangle identities, and prove that the
equivalence `Fun_* ≌ SSet` of §7.3.2 is monoidal for this structure, which characterizes it up to isomorphism.
The route: by `SSet.join.leftTriple_hom_ext` and its fourfold analogue, a map into an iterated join is
determined by its composite to the simplex of `π`-coordinates and its restrictions to the fibres; both sides of
the pentagon restrict to the identity on the four factors (`SSet.join.inl_inl_associator_hom` and its
companions).

*Needs:* §7.3.2, §7.3.3; `SSet.join.map`, `SSet.join.associator`, `SSet.join.map_associator_hom`,
`SSet.join.isIso_inl`, `SSet.join.isIso_inr`, `SSet.join.leftTriple_hom_ext`.

**7.3.5.** Construct the isomorphism between the nerve of a join and the join of nerves (Kerodon, Ex. 4.3.3.7,
tag 016S; Ex. 4.3.3.14, tag 0175). For categories `C` and `D` construct an isomorphism of simplicial sets
`nerve (C ⋆ D) ≅ SSet.join (nerve C) (nerve D)`, natural with respect to `Join.mapPair`, carrying
`nerveMap (Join.inclLeft C D)` to `SSet.join.inl` and `nerveMap (Join.inclRight C D)` to `SSet.join.inr`, and
carrying the nerve of the functor `C ⋆ D ⥤ Fin 2` (constant `0` on `C`, constant `1` on `D`) to `SSet.join.π`.
For `C = Fin (p + 1)` and `D = Fin (q + 1)` it is `SSet.join.stdSimplexIso p q`, which is the unique isomorphism
`Δ[p] ⋆ Δ[q] ≅ Δ[p + 1 + q]` with the stated effect on vertices. Prove that the isomorphism is compatible with
the associators of §7.2.4 and `SSet.join.associator`, and with `Join.opEquiv` and `SSet.join.opIso`. The route:
a functor `Fin (n + 1) ⥤ C ⋆ D` is an initial segment `I` of `Fin (n + 1)` together with functors `I ⥤ C` and
`Fin (n + 1) ∖ I ⥤ D` (§7.2.1 and `Join.false_of_right_to_left`), which is join data on `Δ[n]` by
`SSet.join.objEquiv`.

*Needs:* §7.2.1, §7.2.4, §7.3.3; `nerve`, `nerveMap`, `SSet.join.objEquiv`, `SSet.join.stdSimplexIso`.

**7.3.6.** Prove the description of nondegenerate simplices, skeleta, dimension and finiteness of a join
(Kerodon, Rem. 4.3.3.20, tag 056W; Rem. 4.3.3.21, tag 02LH). Let `X` and `Y` be simplicial sets. A simplex
`σ₋ ⋆ σ₊` of the middle summand of §7.3.3 is nondegenerate if and only if `σ₋` and `σ₊` are nondegenerate, and a
simplex of `X` or of `Y` is nondegenerate in `X ⋆ Y` if and only if it is nondegenerate in `X` or `Y`. For every
`n` the subcomplex `SSet.skeleton (X ⋆ Y) n` is the union of the image of `SSet.skeleton X n`, the image of
`SSet.skeleton Y n`, and the images of `sk_p(X) ⋆ sk_q(Y)` for `p + 1 + q = n`. If `X` has dimension `≤ a` and
`Y` has dimension `≤ b` (`SSet.HasDimensionLE`), then `X ⋆ Y` has dimension `≤ a + 1 + b`, with equality of
dimensions when both are attained; an empty factor counts as dimension `-1`, in accordance with
`SSet.join.isIso_inl`. If `X` and `Y` are finite (`SSet.Finite`), then `X ⋆ Y` is finite.

*Needs:* §7.3.3; `SSet.skeleton`, `SSet.HasDimensionLE`, `SSet.Finite`, `SSet.join.map`.

**7.3.7.** Prove that the join of two inner fibrations is an inner fibration (Kerodon, Prop. 4.3.3.24,
tag 02QU). Let `u : X ⟶ X'` and `v : Y ⟶ Y'` be inner fibrations of simplicial sets. Then
`SSet.join.map u v : X ⋆ Y ⟶ X' ⋆ Y'` is an inner fibration. The case `X' = Y' = Δ[0]`, with
`Δ[0] ⋆ Δ[0] ≅ Δ[1]`, recovers `SSet.join.quasicategory`. The route: a lifting problem for an inner horn
`Λ[n, i] ⟶ Δ[n]` is, by `SSet.join.liftEquiv`, a lifting problem for the join data over a fixed map
`Δ[n] ⟶ Δ[1]`; if all vertices lie over one vertex of `Δ[1]` it is an inner horn lifting problem for `u` or for
`v`, and otherwise both fibres of `Δ[n]` are faces contained in the horn, so the restriction of the given map
to these faces is already the solution (the relative form of `SSet.JoinData.exists_precomp_horn_ι_eq`).

*Needs:* `SSet.join.liftEquiv`, `SSet.JoinData.exists_precomp_horn_ι_eq`, `SSet.InnerFibration`; inner
fibrations, Part InfinityCategoryFoundations §5.1 (tag 01BA).

**7.3.8.** Define the left and right cone of a simplicial set (Kerodon, Constr. 4.3.3.26, tag 0177;
Ex. 4.3.3.28, tag 0179; Rem. 4.3.3.29, tag 017A; HTT, Not. 1.2.8.4, p. 41). For a simplicial set `X` the left
cone `X◁` is `SSet.join Δ[0] X` and the right cone `X▷` is `SSet.join X Δ[0]`, as reducible abbreviations, so
that every statement about joins applies; the cone point of `X◁` is the vertex `SSet.join.inl Δ[0] X` and the
cone point of `X▷` is the vertex `SSet.join.inr X Δ[0]`, and `X` is included by `SSet.join.inr`, respectively
`SSet.join.inl`. API: the cones are functors of `X`; `(X◁)ᵒᵖ ≅ (Xᵒᵖ)▷` carrying cone point to cone point, from
`SSet.join.opIso` and `Δ[0]ᵒᵖ ≅ Δ[0]`; for every vertex `x` of `X` there is an edge from the cone point of `X◁`
to `x` and an edge from `x` to the cone point of `X▷` (`SSet.join.edgeMk`); `(Δ[n])◁ ≅ Δ[n + 1]` with the cone
point the vertex `0` (`SSet.join.coneIso`) and `(Δ[n])▷ ≅ Δ[n + 1]` with the cone point the vertex `n + 1`
(`SSet.join.joinVertexIso`), naturally in `⦋n⦌`; under these isomorphisms `(∂Δ[n])▷` is the horn
`Λ[n + 1, n + 1]` (`SSet.join.preimage_range_map_boundary_ι_id`) and `(∂Δ[n])◁` is the horn `Λ[n + 1, 0]`
(`SSet.join.preimage_range_map_id_boundary_ι`); maps `Δ[0]◁ ⟶ X` are edges (`SSet.join.coneEdgeEquiv`);
`(Λ[2, 2])◁` and `(Λ[2, 0])▷` are the square `Δ[1] ⊗ Δ[1]` (`SSet.square.coneIso`, `SSet.square.coconeIso`).

*Needs:* `SSet.join`, `SSet.join.inl`, `SSet.join.inr`, `SSet.join.opIso`, `SSet.join.coneIso`,
`SSet.join.joinVertexIso`, `SSet.join.edgeMk`.

**7.3.9.** Construct the isomorphisms between nerves of cones and cones of nerves (Kerodon, Ex. 4.3.3.27,
tag 0178). For a category `C` construct isomorphisms of simplicial sets `nerve (WithInitial C) ≅ (nerve C)◁`
and `nerve (WithTerminal C) ≅ (nerve C)▷`, natural in `C`, carrying the cone points `WithInitial.star` and
`WithTerminal.star` to the cone points and the nerves of the inclusions of `C` to the inclusions of `nerve C`.
The route: §7.3.5 applied to the equivalences of §7.2.6, which are bijective on objects and therefore induce
isomorphisms of nerves, together with `nerve (Discrete PUnit) ≅ Δ[0]`.

*Needs:* §7.2.6, §7.3.5, §7.3.8.

**7.3.10.** Prove the pushout description of the skeleta of a cone (Kerodon, Rem. 4.3.3.30, tag 056X). Let `X`
be a simplicial set and `n ≥ 0`. The square of subcomplexes of `X▷` formed by `sk_{n-1}(X)`, `sk_{n-1}(X)▷`,
`sk_n(X)` and `sk_n(X▷)` is bicartesian, so that `sk_n(X▷)` is the pushout of `sk_n(X)` and `sk_{n-1}(X)▷`
along `sk_{n-1}(X)`; for `n = 0` the `(-1)`-skeleton is empty and `sk_0(X▷)` is the disjoint union of
`sk_0(X)` and the cone point. Consequently `X▷` has dimension `≤ n` if and only if `X` has dimension `≤ n - 1`,
and the same statements hold for `X◁`. The route: §7.3.6 with `Y = Δ[0]`.

*Needs:* §7.3.6, §7.3.8; `SSet.skeleton`, `SSet.Subcomplex.BicartSq`.

**7.3.11.** Prove that the join preserves colimits as a functor to simplicial sets under a fixed factor
(Kerodon, Rem. 4.3.3.31, tag 017B; HTT, Rem. 1.2.8.2, p. 40). Let `X` be a simplicial set. The functor
`SSet ⥤ Under X` sending `Y` to `SSet.join.inl X Y : X ⟶ X ⋆ Y` preserves all small colimits, and so does the
functor `SSet ⥤ Under X` sending `Y` to `SSet.join.inr Y X : X ⟶ Y ⋆ X`. Consequently the functors `X ⋆ -` and
`- ⋆ X` from `SSet` to `SSet` preserve connected colimits, in particular pushouts
(`SSet.join.isPushout_map_id_left`, `SSet.join.isPushout_map_id_right`), filtered colimits and transfinite
compositions, and they preserve monomorphisms; they do not preserve the initial object, since `X ⋆ ∅ ≅ X`. The
join functor is determined up to unique isomorphism by these colimit properties together with the isomorphisms
`Δ[p] ⋆ Δ[q] ≅ Δ[p + 1 + q]` and the unit isomorphisms. The route: colimits of simplicial sets are computed
levelwise, and by §7.3.3 the set `(X ⋆ Y)_n` is the coproduct of the constant `X_n` and of the sets
`X_p × Y_q` and `Y_n`, each of which preserves colimits in `Y`; a colimit in `Under X` is the pushout of the
colimit in `SSet` along the codiagonal of the constant diagram at `X`.

*Needs:* §7.3.3, §7.3.4; `Under`, `SSet.join.isPushout_map_id_left`, `SSet.join.isPushout_map_id_right`.

### 7.4 Joins of topological spaces

Neither library has the join of topological spaces. The geometric realization of a simplicial set `X` is
`SSet.toTop.obj X`, written `|X|`, with `SSet.sSetTopAdj : SSet.toTop ⊣ TopCat.toSSet`, and `|Δ[n]|` is the
topological simplex `SimplexCategory.toTop.obj ⦋n⦌` of barycentric coordinates.

**7.4.1.** Define the join of two topological spaces (Kerodon, Constr. 4.3.4.1, tag 017F; Rem. 4.3.4.2,
tag 017G; Rem. 4.3.4.3, tag 017H). For topological spaces `X` and `Y` the join `X ⋆ Y` is the quotient of
`X ⊕ (X × unitInterval × Y) ⊕ Y` by the relation generated by `(x, 0, y) ∼ x` and `(x, 1, y) ∼ y`, with the
quotient topology; equivalently the iterated pushout of `X ⟵ X × {0} × Y ⟶ X × unitInterval × Y ⟵ X × {1} × Y
⟶ Y` in `TopCat`. It is a functor `TopCat ⥤ TopCat ⥤ TopCat`. API: the maps `ι_X : X ⟶ X ⋆ Y` and
`ι_Y : Y ⟶ X ⋆ Y` are closed embeddings with disjoint images; the map `X × unitInterval × Y ⟶ X ⋆ Y` restricts
to an open embedding on `X × (0, 1) × Y`, whose image is the complement of the images of `ι_X` and `ι_Y`;
continuous maps `X ⋆ Y ⟶ Z` correspond bijectively to triples `(f_X, f_Y, h)` of continuous maps `f_X : X ⟶ Z`,
`f_Y : Y ⟶ Z` and a homotopy `h : X × unitInterval × Y ⟶ Z` from `f_X ∘ pr_X` to `f_Y ∘ pr_Y`; there is a
continuous map `X ⋆ Y ⟶ unitInterval` with fibres `X` over `0` and `Y` over `1`; `X ⋆ ∅ ≅ X` and `∅ ⋆ Y ≅ Y`;
the join of two compact spaces is compact, and the join of two compact Hausdorff spaces is compact Hausdorff.

*Needs:* `TopCat`, `unitInterval`, pushouts in `TopCat`.

**7.4.2.** Construct the symmetry of the topological join and the topological cones (Kerodon, Rem. 4.3.4.4,
tag 017J; Ex. 4.3.4.5, tag 017K). For topological spaces `X` and `Y` construct the homeomorphism
`X ⋆ Y ≃ₜ Y ⋆ X` induced by `(x, t, y) ↦ (y, 1 - t, x)`, natural in `X` and `Y`, exchanging `ι_X` and `ι_Y`, and
an involution. Define the cones `X◁ = PUnit ⋆ X` and `X▷ = X ⋆ PUnit`; prove that `X▷` is the pushout of
`X × unitInterval` and a point along `X × {1}`, that `X◁` is the pushout of `unitInterval × X` and a point along
`{0} × X`, that the symmetry identifies them, and that both are contractible for every `X`.

*Needs:* §7.4.1.

**7.4.3.** Prove that the topological join with a locally compact Hausdorff space preserves colimits (Kerodon,
Rem. 4.3.4.6, tag 017L; HTT, Rem. 7.1.5.9, p. 710). Let `X` be a locally compact Hausdorff space. Then the
functors `Y ↦ X × Y` and `Y ↦ X × unitInterval × Y` from `TopCat` to `TopCat` preserve colimits, and the functor
`TopCat ⥤ Under (TopCat.of X)`, `Y ↦ (ι_X : X ⟶ X ⋆ Y)`, preserves colimits. The route: for locally compact
`X` the functor `X × -` is left adjoint to the mapping space with the compact-open topology
(`ContinuousMap.curry`, `ContinuousMap.uncurry`); `X × unitInterval` is again locally compact Hausdorff; the
join is a pushout of colimit-preserving functors.

*Needs:* §7.4.1; `ContinuousMap.curry`, `ContinuousMap.uncurry`, `LocallyCompactSpace`.

**7.4.4.** Prove that the topological join of two simplices is a simplex (Kerodon, Ex. 4.3.4.7, tag 017M;
Prop. 4.3.4.8, tag 017N). For `p, q ≥ 0` let `ι : |Δ[p]| ⟶ |Δ[p + 1 + q]|` and `ι' : |Δ[q]| ⟶ |Δ[p + 1 + q]|`
be the inclusions of the faces on the first `p + 1` and the last `q + 1` vertices, in barycentric coordinates
`ι(u) = (u_0, …, u_p, 0, …, 0)` and `ι'(v) = (0, …, 0, v_0, …, v_q)`, and let `h` be the straight-line homotopy
`h(u, t, v) = ((1 - t) u_0, …, (1 - t) u_p, t v_0, …, t v_q)`. The continuous map
`H_{p,q} : |Δ[p]| ⋆ |Δ[q]| ⟶ |Δ[p + 1 + q]|` corresponding to `(ι, ι', h)` by §7.4.1 is a homeomorphism. For
`q = 0` the homotopy `h` is `SimplexCategory.toTopMoveToLast`. The route: `H_{p,q}` is a continuous bijection
from a compact space to a Hausdorff space; a point `w` of `|Δ[p + 1 + q]|` with `t = w_{p+1} + … + w_{p+1+q}`
strictly between `0` and `1` has the unique preimage `((w_0, …, w_p)/(1 - t), t, (w_{p+1}, …)/t)`, and the
points with `t = 0` or `t = 1` are the images of `ι` and `ι'`.

*Needs:* §7.4.1; `SimplexCategory.toTop`, `SimplexCategory.toTopMoveToLast`, `Continuous.homeoOfEquivCompactToT2`.

**7.4.5.** Construct the join comparison map (Kerodon, Constr. 4.3.4.9, tag 017P; Ex. 4.3.4.10, tag 017Q). For
simplicial sets `X` and `Y` construct a continuous map `T_{X,Y} : |X ⋆ Y| ⟶ |X| ⋆ |Y|`, natural in `X` and `Y`,
as the adjunct under `SSet.sSetTopAdj` of the map of simplicial sets `X ⋆ Y ⟶ TopCat.toSSet.obj (|X| ⋆ |Y|)`
defined on simplices by the three cases of §7.3.3: a simplex `σ` of `X` goes to `ι_{|X|} ∘ |σ|`, a simplex of
`Y` to `ι_{|Y|} ∘ |σ|`, and a simplex `σ₋ ⋆ σ₊` with `σ₋ : Δ[p] ⟶ X`, `σ₊ : Δ[q] ⟶ Y` to
`(|σ₋| ⋆ |σ₊|) ∘ H_{p,q}⁻¹`. Prove that this is compatible with faces and degeneracies, that
`T_{X,Y} ∘ |SSet.join.inl| = ι_{|X|}` and `T_{X,Y} ∘ |SSet.join.inr| = ι_{|Y|}`, that the composite of `T_{X,Y}`
with the map `|X| ⋆ |Y| ⟶ unitInterval` is the realization of `SSet.join.π` under `|Δ[1]| ≅ unitInterval`, and
that for `X = Δ[p]`, `Y = Δ[q]` one has `H_{p,q} ∘ T_{X,Y} = |SSet.join.stdSimplexIso p q|`, so that
`T_{Δ[p],Δ[q]}` is a homeomorphism. The route: compatibility with face and degeneracy operators uses the
formulas of §7.3.3 and the fact that `H_{p,q}` is compatible with the simplicial operators of the two factors,
which is checked in barycentric coordinates.

*Needs:* §7.3.3, §7.4.1, §7.4.4; `SSet.toTop`, `TopCat.toSSet`, `SSet.sSetTopAdj`.

**7.4.6.** Prove that the join comparison map is a homeomorphism when one factor is finite, and a bijection in
general (Kerodon, Prop. 4.3.4.11, tag 017R; Cor. 4.3.4.12, tag 017S; Cor. 4.3.4.13, tag 017T). Let `X` and `Y`
be simplicial sets. (1) If `X` or `Y` is finite, then `T_{X,Y} : |X ⋆ Y| ⟶ |X| ⋆ |Y|` is a homeomorphism.
(2) For every `X`, the maps `T_{Δ[0],X}` and `T_{X,Δ[0]}` are homeomorphisms `|X◁| ≃ₜ |X|◁` and
`|X▷| ≃ₜ |X|▷`, carrying cone points to cone points. (3) For all `X` and `Y`, the map `T_{X,Y}` is a bijection.
The route: for (1), assume `X` finite, so that `|X|` is compact Hausdorff (Part InfinityCategoryFoundations
§4.1, tag 013A); by §7.3.11 and §7.4.3 both sides are colimit-preserving functors of `Y` to spaces under `|X|`,
and `|-|` preserves colimits, so the class of `Y` for which `T_{X,Y}` is a homeomorphism is closed under
colimits; every simplicial set is a colimit of standard simplices, which reduces to `Y = Δ[q]`, and the same
argument in the other variable reduces to `X = Δ[p]`, which is §7.4.5. Statement (2) is the case of the finite
simplicial set `Δ[0]`. For (3), as a map of sets `T_{X,Y}` is the filtered colimit of the maps `T_{X',Y}` over
the finite subcomplexes `X'` of `X` (Part InfinityCategoryFoundations §4.1, tag 0138), each of which is
bijective by (1).

*Needs:* §7.3.11, §7.4.3, §7.4.5; `SSet.Finite`, `SSet.toTop`; Part InfinityCategoryFoundations §4.1
(tags 013A, 0138).

### 7.5 Slices of simplicial sets

For a map `f : K ⟶ X` of simplicial sets, the slice simplicial set `X_{/f}` (Kerodon, Constr. 4.3.5.1,
tag 017W; HTT, Prop. 1.2.9.2, p. 42) is Tau Ceti's `SSet.slice f`, whose `n`-simplices are the maps
`Δ[n] ⋆ K ⟶ X` restricting to `f` along `SSet.join.inr` (`SSet.slice.objEquiv`), and the coslice `X_{f/}`
(Kerodon, Var. 4.3.5.3, tag 017Y; HTT, Rem. 1.2.9.5, p. 43) is `SSet.coslice f`, with simplices the maps
`K ⋆ Δ[n] ⟶ X` restricting to `f` along `SSet.join.inl` (`SSet.coslice.objEquiv`). The projections of Kerodon,
Rem. 4.3.5.2 (tag 017X), are `SSet.slice.π f` and `SSet.coslice.π f`. The universal property (Kerodon,
Prop. 4.3.5.13, tag 0189) is `SSet.slice.homEquiv : (Y ⟶ X_{/f}) ≃ {τ : Y ⋆ K ⟶ X // SSet.join.inr Y K ≫ τ = f}`
and `SSet.coslice.homEquiv : (Y ⟶ X_{f/}) ≃ {τ : K ⋆ Y ⟶ X // SSet.join.inl K Y ≫ τ = f}`, natural in `Y`
(`SSet.slice.representableBy`, `SSet.coslice.representableBy`), under which the projection is restriction to
`Y` (`SSet.slice.comp_π`, `SSet.coslice.comp_π`). The duality `X_{f/} ≅ ((Xᵒᵖ)_{/fᵒᵖ})ᵒᵖ` (Kerodon,
Rem. 4.3.5.4, tag 017Z) is `SSet.coslice.opSliceIso`. The library also supplies the functoriality
`SSet.slice.map i g h : X_{/f} ⟶ X'_{/f'}` for `i : K' ⟶ K`, `g : X ⟶ X'` with `i ≫ f ≫ g = f'` (and
`SSet.coslice.map`), the relative restriction maps
`SSet.slice.restrictionMap i q f : X_{/f} ⟶ X_{/i ≫ f} ×_{S_{/i ≫ f ≫ q}} S_{/f ≫ q}` and
`SSet.coslice.restrictionMap` with their base change and composition rules, the facts that the slice over an
empty diagram is the whole simplicial set (`SSet.slice.isIso_π`), that slices of a terminal simplicial set are
terminal (`SSet.slice.isTerminal`), that slices preserve pullback squares (`SSet.slice.isPullback_map`), and
the identification of iterated slices `(X_{/f})_{/g} ≅ X_{/(g ⋆ f)}` (`SSet.slice.iteratedIso`,
`SSet.coslice.iteratedIso`).

**7.5.1.** Construct the slice and coslice contraction morphisms (Kerodon, Constr. 4.3.5.12, tag 0188;
Prop. 4.3.5.13, tag 0189). For `f : K ⟶ X` the slice contraction morphism `c : X_{/f} ⋆ K ⟶ X` is the map
corresponding to the identity of `X_{/f}` under `SSet.slice.homEquiv`, and the coslice contraction morphism
`c' : K ⋆ X_{f/} ⟶ X` is the map corresponding to the identity of `X_{f/}` under `SSet.coslice.homEquiv`. Prove:
`SSet.join.inr ≫ c = f` and `SSet.join.inl ≫ c = SSet.slice.π f`; on a simplex `σ₋ ⋆ σ₊` of `X_{/f} ⋆ K`, with
`σ₋` corresponding to `τ : Δ[p] ⋆ K ⟶ X`, the value of `c` is the composite of `SSet.join.map (𝟙 Δ[p]) σ₊` with
`τ`; for every `F : Y ⟶ X_{/f}` the map `(SSet.slice.homEquiv F).val` equals `SSet.join.map F (𝟙 K) ≫ c`, so
that the bijection of the universal property is `F ↦ (F ⋆ K) ≫ c`; the contraction morphisms are natural for
`SSet.slice.map`; and `c'` corresponds to `c` for the opposite simplicial sets under `SSet.coslice.opSliceIso`
and `SSet.join.opIso`. The same statements hold for `c'`.

*Needs:* `SSet.slice.homEquiv`, `SSet.slice.homEquiv_comp_coe`, `SSet.slice.comp_π`, `SSet.coslice.homEquiv`,
`SSet.coslice.opSliceIso`.

**7.5.2.** Prove that the slice and coslice constructions are right adjoint to the join (Kerodon,
Cor. 4.3.5.14, tag 018A). Let `K` be a simplicial set. The functor `SSet ⥤ Under K` sending `Y` to
`SSet.join.inr Y K : K ⟶ Y ⋆ K` has a right adjoint, given on objects by `(f : K ⟶ X) ↦ SSet.slice f` and on
morphisms by `SSet.slice.map (𝟙 K) g`, with counit the slice contraction morphism. The functor `SSet ⥤ Under K`
sending `Y` to `SSet.join.inl K Y : K ⟶ K ⋆ Y` has a right adjoint, given on objects by
`(f : K ⟶ X) ↦ SSet.coslice f`, with counit the coslice contraction morphism. Both adjunctions are natural in
`K`, where a map `i : K' ⟶ K` acts on the right adjoints by `SSet.slice.map i (𝟙 X)`. The route:
`Adjunction.mkOfHomEquiv` applied to `SSet.slice.homEquiv` with `SSet.slice.homEquiv_comp_coe` and
`SSet.slice.homEquiv_comp_map_coe`.

*Needs:* §7.5.1; `SSet.slice.homEquiv`, `SSet.slice.map`, `SSet.coslice.homEquiv`, `SSet.coslice.map`, `Under`,
`Adjunction.mkOfHomEquiv`.

**7.5.3.** Define slices over and under a vertex and describe their vertices (Kerodon, Rem. 4.3.5.5,
tag 0180; Not. 4.3.5.6, tag 0181; Ex. 4.3.5.15, tag 018B; HTT, Rem. 1.2.9.4, p. 43). For a vertex `x` of a
simplicial set `X`, `X_{/x}` is `SSet.slice` of the map `Δ[0] ⟶ X` classifying `x` (`yonedaEquiv.symm x`,
equal to `SSet.const x`), and `X_{x/}` is `SSet.coslice` of the same map; for a simplex `σ : Δ[n] ⟶ X` the
notations `X_{/σ}` and `X_{σ/}` mean `SSet.slice σ` and `SSet.coslice σ`. API: for `f : K ⟶ X`, the vertices
of `X_{/f}` are the maps `K◁ ⟶ X` extending `f` and the vertices of `X_{f/}` are the maps `K▷ ⟶ X` extending
`f`; maps `Y ⟶ X_{/x}` are the maps `Y▷ ⟶ X` sending the cone point to `x`, and maps `Y ⟶ X_{x/}` are the maps
`Y◁ ⟶ X` sending the cone point to `x`; an `n`-simplex of `X_{/x}` is an `(n+1)`-simplex of `X` with last
vertex `x`, with projection its face opposite to the last vertex (`SSet.join.joinVertexIso`), and an
`n`-simplex of `X_{x/}` is an `(n+1)`-simplex of `X` with first vertex `x` (`SSet.join.coneIso`); in particular
the vertices of `X_{/x}` are the edges of `X` with target `x` and the vertices of `X_{x/}` are the edges with
source `x` (`SSet.join.coneEdgeEquiv`).

*Needs:* §7.3.8; `SSet.slice.homEquiv`, `SSet.coslice.homEquiv`, `SSet.join.joinVertexIso`,
`SSet.join.coneIso`, `SSet.join.coneEdgeEquiv`.

**7.5.4.** Construct the isomorphism between the nerve of a slice category and the slice of the nerve (Kerodon,
Ex. 4.3.5.7, tag 0182; Ex. 4.3.5.8, tag 0183; HTT, Rem. 1.2.9.6, p. 43). Let `F : K ⥤ C` be a functor between
categories. Construct isomorphisms of simplicial sets `nerve (Limits.Cone F) ≅ SSet.slice (nerveMap F)` and
`nerve (Limits.Cocone F) ≅ SSet.coslice (nerveMap F)`, compatible with the projections to `nerve C` (the nerves
of `Limits.Cones.forget F` and `Limits.Cocones.forget F` on one side, `SSet.slice.π` and `SSet.coslice.π` on
the other) and natural in `F`. For an object `X` of `C` they give `nerve (Over X) ≅ (nerve C)_{/X}` and
`nerve (Under X) ≅ (nerve C)_{X/}`; the second is Tau Ceti's `CategoryTheory.nerve.cosliceIso`, with which the
construction agrees. The route: an `n`-simplex of `SSet.slice (nerveMap F)` is a map
`Δ[n] ⋆ nerve K ⟶ nerve C` extending `nerveMap F`, that is, by §7.3.5 and the full faithfulness of the nerve
(Kerodon, Prop. 1.3.3.1, tag 002Z, a consequence of `CategoryTheory.nerveAdjunction`), a functor `Fin (n + 1) ⋆ K ⥤ C`
extending `F`, that is, by §7.2.7, a functor `Fin (n + 1) ⥤ Limits.Cone F`; these bijections are natural in
`⦋n⦌`. The case of an object uses §7.1.3.

*Needs:* §7.1.3, §7.2.7, §7.2.8, §7.3.5; `nerve`, `nerveMap`, `CategoryTheory.nerveAdjunction`,
`CategoryTheory.nerve.cosliceIso`.

**7.5.5.** Construct the description of slices of a singular simplicial set (Kerodon, Ex. 4.3.5.9, tag 0184;
Ex. 4.3.5.10, tag 0185). Let `K` be a simplicial set, `Y` a topological space and
`f : K ⟶ TopCat.toSSet.obj Y` a map with adjunct `F : |K| ⟶ Y`. Then the `n`-simplices of
`(TopCat.toSSet.obj Y)_{/f}` correspond bijectively, naturally in `⦋n⦌`, to the continuous maps
`|Δ[n]| ⋆ |K| ⟶ Y` restricting to `F` on `|K|`, that is, to pairs of a continuous map `σ : |Δ[n]| ⟶ Y` and a
homotopy `|Δ[n]| × unitInterval × |K| ⟶ Y` from `σ ∘ pr` to `F ∘ pr`. Consequently `(TopCat.toSSet.obj Y)_{/f}`
is isomorphic to the fibre over `f` of the map
`Sing(Y) ×_{Fun(K, Sing(Y))} Fun(Δ[1] ⊗ K, Sing(Y)) ⟶ Fun(K, Sing(Y))` given by evaluation at the vertex `1`
of `Δ[1]`, where `Sing(Y) = TopCat.toSSet.obj Y`, the first map of the fibre product is the constant-diagram
map and the second is evaluation at the vertex `0`. For `K = Δ[0]` and a point `y` of `Y` this identifies
`Sing(Y)_{/y}` with the singular simplicial set of the space of paths in `Y` ending at `y` (compact-open
topology), which is a contractible Kan complex. The route: the adjunction `SSet.sSetTopAdj`, the homeomorphism
`T_{Δ[n],K}` of §7.4.6, the universal property of the topological join (§7.4.1), and the compatibility of
geometric realization with products with the finite simplicial set `Δ[n] ⊗ Δ[1]` (Part
InfinityCategoryFoundations §4.2, tag 013E).

*Needs:* §7.4.1, §7.4.6; `SSet.sSetTopAdj`, `TopCat.toSSet`; Part InfinityCategoryFoundations §4.2 (tag 013E).

**7.5.6.** Prove the formula for slices of coskeleta (Kerodon, Rem. 4.3.5.16, tag 056Y). Let `X` be a
simplicial set with a vertex `x` and let `n ≥ 1`. Then the canonical map
`cosk_n(X)_{/x} ⟶ cosk_{n-1}(X_{/x}) ×_{cosk_{n-1}(X)} cosk_n(X)`, whose components are induced by the unit
`X_{/x} ⟶ cosk_{n-1}(X_{/x})` under the universal property of the coskeleton and by `SSet.slice.π`, is an
isomorphism; the same holds for coslices. The route: for every `Y`, maps from `Y` to both sides are computed by
the universal properties of §7.5.3 and of the coskeleton (Part InfinityCategoryFoundations §3.3, tag 052L), and
the resulting square of sets is a pullback by the pushout description of `sk_n(Y▷)` in §7.3.10.

*Needs:* §7.3.10, §7.5.3; coskeleta, Part InfinityCategoryFoundations §3.3 (tag 052L).

**7.5.7.** Prove that slices of a nerve over an arbitrary diagram are nerves of slice categories (Kerodon,
Cor. 4.3.5.17, tag 018C; Rem. 4.3.6.2, tag 018G). Let `C` be a category, `K` a simplicial set and
`f : K ⟶ nerve C` a map, with adjunct `F : SSet.hoFunctor.obj K ⥤ C` under `CategoryTheory.nerveAdjunction`, so that
`f = η_K ≫ nerveMap F` for the unit `η_K : K ⟶ nerve (SSet.hoFunctor.obj K)`. Then
`SSet.slice.map η_K (𝟙 _) : (nerve C)_{/nerveMap F} ⟶ (nerve C)_{/f}` is an isomorphism, and so is the
corresponding map of coslices. Composing with §7.5.4 gives isomorphisms `nerve (Limits.Cone F) ≅ (nerve C)_{/f}`
and `nerve (Limits.Cocone F) ≅ (nerve C)_{f/}` over `nerve C`. In particular every slice and coslice of the
nerve of a category is isomorphic to the nerve of a category. The same holds with `SSet.hoFunctor.obj K`
replaced by any category `𝒦` with a map `u : K ⟶ nerve 𝒦` exhibiting `𝒦` as the homotopy category of `K`
(composition with `u` is a bijection from functors `𝒦 ⥤ D` to maps `K ⟶ nerve D` for every category `D`).
The route: an `n`-simplex of `(nerve C)_{/f}` with restriction `f₀` to `Δ[n]` is a map `K ⟶ (nerve C)_{f₀/}`;
the target is the nerve of a category by §7.5.4, so the map factors uniquely through `η_K` (Kerodon's proof).

*Needs:* §7.5.4; `SSet.hoFunctor`, `CategoryTheory.nerveAdjunction`, `SSet.slice.map`, `SSet.coslice.homEquiv`.

**7.5.8.** Prove that the homotopy category of a join is the join of the homotopy categories (Kerodon,
Cor. 4.3.5.18, tag 018D). For simplicial sets `A` and `B`, the functor
`SSet.hoFunctor.obj (A ⋆ B) ⥤ SSet.hoFunctor.obj A ⋆ SSet.hoFunctor.obj B` adjunct to the composite of
`SSet.join.map η_A η_B` with the isomorphism of §7.3.5 is an isomorphism of categories, natural in `A` and `B`.
Equivalently, if `u : A ⟶ nerve 𝒜` and `v : B ⟶ nerve ℬ` exhibit `𝒜` and `ℬ` as homotopy categories, then
`A ⋆ B ⟶ nerve 𝒜 ⋆ nerve ℬ ≅ nerve (𝒜 ⋆ ℬ)` exhibits `𝒜 ⋆ ℬ` as the homotopy category of `A ⋆ B`. The
route: a map `A ⋆ B ⟶ nerve C` is a map `A ⟶ (nerve C)_{/g}` for its restriction `g` to `B`; by §7.5.7 for
coslices and slices it factors uniquely through `η_A ⋆ B` and then through `nerve 𝒜 ⋆ η_B`.

*Needs:* §7.3.5, §7.5.7; `SSet.hoFunctor`, `CategoryTheory.nerveAdjunction`.

### 7.6 Slices of ∞-categories

The main theorem of this section (Kerodon, Prop. 4.3.6.1, tag 018F; HTT, Prop. 1.2.9.3, p. 43, first
assertion; Cor. 2.1.2.2, p. 61), that for an ∞-category `C` and a diagram `f : K ⟶ C` the projection
`C_{f/} ⟶ C` is a left fibration, the projection `C_{/f} ⟶ C` is a right fibration, and both slices are
∞-categories, is supplied by `SSet.coslice.leftFibration_π`, `SSet.slice.rightFibration_π`,
`SSet.coslice.quasicategory` and `SSet.slice.quasicategory`. Its relative form (Kerodon, Prop. 4.3.6.8,
tag 01BZ; HTT, Prop. 2.1.2.1, p. 60, first assertion), that for an inner fibration `q : X ⟶ S`, a map
`f : K ⟶ X` and a monomorphism `i : K₀ ⟶ K` the map `X_{/f} ⟶ X_{/f₀} ×_{S_{/q f₀}} S_{/q f}` is a right
fibration and `X_{f/} ⟶ X_{f₀/} ×_{S_{q f₀/}} S_{q f/}` is a left fibration, is
`SSet.slice.rightFibration_restrictionMap` and `SSet.coslice.leftFibration_restrictionMap`; the absolute case
(Kerodon, Cor. 4.3.6.12, tag 018K) is `SSet.slice.rightFibration_map` and `SSet.coslice.leftFibration_map`.
When `i` is left anodyne the relative slice map is a trivial Kan fibration, and when `i` is right anodyne the
relative coslice map is one (Kerodon, Prop. 4.3.6.13, tag 01C1; HTT, Prop. 2.1.2.5, p. 62, first case):
`SSet.slice.rlp_restrictionMap`, `SSet.coslice.rlp_restrictionMap`, with the absolute case (Kerodon,
Cor. 4.3.6.14, tag 018L) `SSet.slice.rlp_map_of_leftAnodyneExtensions` and
`SSet.coslice.rlp_map_of_rightAnodyneExtensions`. Here a trivial Kan fibration is a map in
`(MorphismProperty.monomorphisms SSet).rlp`.

These are proved through two suppliers. First, lifting problems against maps of slices are extension problems
along pushout-joins: `SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.coslice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.slice.forall_hasLiftingProperty_restrictionMap_iff`, and for the maps `X_{/f} ⟶ S_{/q f}` the statements
`SSet.slice.forall_hasLiftingProperty_map_id_iff` and `SSet.coslice.forall_hasLiftingProperty_map_id_iff`.
Second, the pushout-joins of horn and boundary inclusions are horn inclusions (Kerodon, Lemma 4.3.6.16,
tag 018N): under `SSet.join.stdSimplexIso n m`, the subcomplex `(Λ[n, i] ⋆ Δ[m]) ∪ (Δ[n] ⋆ ∂Δ[m])` is
`Λ[n + m + 1, i]` for `n ≠ 0` (`SSet.join.preimage_unionJoin_horn_boundary`), the subcomplex
`(∂Δ[n] ⋆ Δ[m]) ∪ (Δ[n] ⋆ Λ[m, j])` is `Λ[n + m + 1, n + 1 + j]` for `m ≠ 0`
(`SSet.join.preimage_unionJoin_boundary_horn`), and `(∂Δ[n] ⋆ Δ[m]) ∪ (Δ[n] ⋆ ∂Δ[m])` is `∂Δ[n + m + 1]`
(Kerodon, Var. 4.3.6.18, tag 02BU; `SSet.join.preimage_unionJoin_boundary_boundary`); hence
`SSet.join.innerAnodyneExtensions_unionJoin_horn_boundary` and
`SSet.join.innerAnodyneExtensions_unionJoin_boundary_horn`.

**7.6.1.** Prove that the pushout-join of two monomorphisms is a monomorphism (Kerodon, Constr. 4.3.6.3,
tag 018H). For subcomplexes `A ⊆ A'` and `B ⊆ B'` the pushout-join is the inclusion of
`SSet.Subcomplex.unionJoin A B`, the union of the images of `A ⋆ B'` and `A' ⋆ B` in `A' ⋆ B'`, which is their
pushout along `A ⋆ B` (`SSet.Subcomplex.unionJoin.isPushout`) because the two images intersect in the image of
`A ⋆ B` (`SSet.Subcomplex.unionJoin.bicartSq`). Prove the general form: for monomorphisms `f : A ⟶ A'` and
`g : B ⟶ B'` and any pushout `P` of `SSet.join.map (𝟙 A) g` and `SSet.join.map f (𝟙 B)`, the induced map
`θ_{f,g} : P ⟶ A' ⋆ B'` is a monomorphism, and it is isomorphic, as an arrow, to the inclusion of
`SSet.Subcomplex.unionJoin (Subcomplex.range f) (Subcomplex.range g)`. Prove that the opposite of `θ_{f,g}`
is `θ_{gᵒᵖ,fᵒᵖ}` under `SSet.join.opIso`, and that `θ_{f,g}` is an isomorphism when `f` or `g` is an
isomorphism.

*Needs:* `SSet.Subcomplex.unionJoin`, `SSet.Subcomplex.unionJoin.isPushout`,
`SSet.Subcomplex.unionJoin.bicartSq`, `SSet.join.mono_map`, `SSet.join.opIso`.

**7.6.2.** Prove that the pushout-join of a right anodyne map with a monomorphism, or of a monomorphism with a
left anodyne map, is inner anodyne (Kerodon, Prop. 4.3.6.4, tag 018J; Ex. 4.3.6.5, tag 0235; HTT,
Lemma 2.1.2.3, p. 62). Let `f : A ⟶ A'` and `g : B ⟶ B'` be monomorphisms of simplicial sets and
`θ_{f,g} : (A ⋆ B') ⨿_{A ⋆ B} (A' ⋆ B) ⟶ A' ⋆ B'` their pushout-join. If `f` is right anodyne
(`SSet.rightAnodyneExtensions`) or `g` is left anodyne (`SSet.leftAnodyneExtensions`), then `θ_{f,g}` is inner
anodyne (`SSet.innerAnodyneExtensions`). In particular, for `f` right anodyne the map `A▷ ⨿_A A' ⟶ A'▷` is
inner anodyne, and for `g` left anodyne the map `B' ⨿_B B◁ ⟶ B'◁` is inner anodyne. The route: inner anodyne
maps are the maps with the left lifting property against inner fibrations
(`SSet.innerAnodyneExtensions = innerFibrations.llp`); for an inner fibration `q`, by
`SSet.coslice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout` the map `θ_{f,g}` lifts against `q`
as soon as `g` lifts against every relative coslice map of `q` along `f`, respectively
(`SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`) as soon as `f` lifts against every
relative slice map of `q` along `g`; these are left, respectively right, fibrations by
`SSet.coslice.leftFibration_restrictionMap` and `SSet.slice.rightFibration_restrictionMap`.

*Needs:* §7.6.1; `SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.coslice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.slice.rightFibration_restrictionMap`, `SSet.coslice.leftFibration_restrictionMap`,
`SSet.innerAnodyneExtensions`, `SSet.leftAnodyneExtensions`, `SSet.rightAnodyneExtensions`.

**7.6.3.** Prove that the join of an inner anodyne map with a simplicial set is inner anodyne (Kerodon,
Cor. 4.3.6.6, tag 02VK; Ex. 4.3.6.7, tag 02VL). Let `f : A ⟶ B` be an inner anodyne map and `K` a simplicial
set. Then `SSet.join.map f (𝟙 K) : A ⋆ K ⟶ B ⋆ K` and `SSet.join.map (𝟙 K) f : K ⋆ A ⟶ K ⋆ B` are inner
anodyne; in particular `f▷ : A▷ ⟶ B▷` and `f◁ : A◁ ⟶ B◁` are inner anodyne. The route: `f ⋆ K` is the composite
of the pushout `A ⋆ K ⟶ (A ⋆ K) ⨿_A B` of `f` along `SSet.join.inl` with the pushout-join of `f` and
`∅ ⟶ K`, which is inner anodyne by §7.6.2 because inner anodyne maps are right anodyne
(`SSet.innerAnodyneExtensions_le_rightAnodyneExtensions`); the other case uses
`SSet.innerAnodyneExtensions_le_leftAnodyneExtensions`.

*Needs:* §7.6.2; `SSet.innerAnodyneExtensions_le_rightAnodyneExtensions`,
`SSet.innerAnodyneExtensions_le_leftAnodyneExtensions`, `SSet.join.isIso_inl`.

**7.6.4.** Prove the fibration properties of the maps from a slice of an inner fibration to the slice of its
base (Kerodon, Cor. 4.3.6.9, tag 01C0; Cor. 4.3.6.10, tag 01NS; Var. 4.3.6.11, tag 05P4). Let `q : X ⟶ S` be an
inner fibration of simplicial sets and `f : K ⟶ X` a map. (1) The map `X_{/f} ⟶ X ×_S S_{/q f}` with components
`SSet.slice.π f` and `SSet.slice.map (𝟙 K) q` is a right fibration, and the map `X_{f/} ⟶ X ×_S S_{q f/}` is a
left fibration. (2) The maps `X_{/f} ⟶ S_{/q f}` and `X_{f/} ⟶ S_{q f/}` are inner fibrations. (3) If `q` is a
right fibration, then `X_{/f} ⟶ S_{/q f}` is a right fibration; if `q` is a left fibration, then
`X_{f/} ⟶ S_{q f/}` is a left fibration. The route: (1) is `SSet.slice.rightFibration_restrictionMap` for the
inclusion of the empty subcomplex of `K`, with `SSet.slice.isIso_π`; (2) and (3) follow by composing with the
projection `X ×_S S_{/q f} ⟶ S_{/q f}`, a base change of `q`.

*Needs:* `SSet.slice.rightFibration_restrictionMap`, `SSet.coslice.leftFibration_restrictionMap`,
`SSet.slice.isIso_π`, `SSet.coslice.isIso_π`; stability of inner, left and right fibrations under base change
and composition, Part InfinityCategoryFoundations §5.1 (tag 01BA), §6.1 (tag 00T9).

**7.6.5.** Prove the characterization of ∞-categories by their slices over vertices (Kerodon, Cor. 4.3.6.17,
tag 0236). For a simplicial set `C` the following are equivalent: (1) `C` is an ∞-category; (2) for every
vertex `X` of `C` the projection `C_{X/} ⟶ C` is a left fibration; (3) for every vertex `Y` of `C` the
projection `C_{/Y} ⟶ C` is a right fibration. The route: (1) implies (2) and (3) by `SSet.coslice.leftFibration_π`
and `SSet.slice.rightFibration_π`. For (3) implies (1), an inner horn `Λ[n, i] ⟶ C` with last vertex `Y` is,
by `SSet.join.preimage_unionJoin_horn_boundary` for `m = 0` (the horn `Λ[n, i]` is
`Δ[n-1] ∪ (Λ[n-1, i])▷` inside `Δ[n-1]▷`) and `SSet.slice.forall_hasLiftingProperty_map_id_iff`, a lifting
problem for `Λ[n-1, i] ⟶ Δ[n-1]` against `C_{/Y} ⟶ C` with `0 < i ≤ n - 1`, which has a solution; (2) implies
(1) dually.

*Needs:* `SSet.slice.rightFibration_π`, `SSet.coslice.leftFibration_π`,
`SSet.join.preimage_unionJoin_horn_boundary`, `SSet.join.preimage_unionJoin_boundary_horn`,
`SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`.

**7.6.6.** Construct the precomposition and postcomposition functors between slices (Kerodon, Ex. 4.3.6.15,
tag 04Q4). Let `C` be an ∞-category and `f` an edge of `C` from `X` to `Y`, regarded as a map `Δ[1] ⟶ C`. The
inclusions of the vertices `0` and `1` of `Δ[1]` induce restriction maps `e₀ : C_{f/} ⟶ C_{X/}` and
`e₁ : C_{f/} ⟶ C_{Y/}` over `C` (`SSet.coslice.map`). Prove that `e₁` is a trivial Kan fibration and `e₀` is a
left fibration. A precomposition functor along `f` is a map `s ≫ e₀ : C_{Y/} ⟶ C_{X/}` for a section `s` of
`e₁`. Prove: sections exist; a precomposition functor commutes with the projections to `C`; it sends a vertex
`g : Y ⟶ Z` of `C_{Y/}` to an edge `h : X ⟶ Z` for which there is a `2`-simplex of `C` with faces `g`, `h`, `f`
(a composition `SSet.Edge.CompStruct f g h`), and every such `h` arises from some section; any two sections of
`e₁` are homotopic by a homotopy `C_{Y/} ⊗ Δ[1] ⟶ C_{f/}` whose composite with `e₁` is constant, so that any
two precomposition functors along `f` are homotopic over `C`. Dually construct the postcomposition functors
`C_{/X} ⟶ C_{/Y}` from the span `C_{/X} ⟵ C_{/f} ⟶ C_{/Y}`, whose left leg is a trivial Kan fibration
(`SSet.slice.hasLiftingProperty_map_δ_one`); on the fibres over a vertex `W` of `C` this span restricts to the
span of right mapping spaces `SSet.rightMappingSpace.postcompSpace.src`,
`SSet.rightMappingSpace.postcompSpace.tgt`. The route: the inclusion of the vertex `1` in `Δ[1]` is right
anodyne and that of the vertex `0` is left anodyne, so `SSet.coslice.rlp_map_of_rightAnodyneExtensions` and
`SSet.slice.rlp_map_of_leftAnodyneExtensions` apply; `e₀` is a left fibration by `SSet.coslice.leftFibration_map`;
sections of a trivial Kan fibration exist and are unique up to fibrewise homotopy
(`SSet.isSplitEpi_of_rlp_monomorphisms`, `SSet.exists_homotopy_of_rlp_monomorphisms`).

*Needs:* `SSet.coslice.map`, `SSet.coslice.rlp_map_of_rightAnodyneExtensions`,
`SSet.slice.rlp_map_of_leftAnodyneExtensions`, `SSet.coslice.leftFibration_map`,
`SSet.slice.hasLiftingProperty_map_δ_one`, `SSet.Edge.CompStruct`, `SSet.rightMappingSpace.postcompSpace`,
`SSet.isSplitEpi_of_rlp_monomorphisms`, `SSet.exists_homotopy_of_rlp_monomorphisms`.

### 7.7 Slices of left and right fibrations

The pushout-join lemma for anodyne maps (Kerodon, Prop. 4.3.7.1, tag 018Q; HTT, Lemma 2.1.2.4, p. 62;
Lemma 4.2.3.5, p. 251), that for monomorphisms `f : A ⟶ A'` and `g : B ⟶ B'` the pushout-join `θ_{f,g}` is left
anodyne when `f` is anodyne and right anodyne when `g` is anodyne, is supplied by
`SSet.join.leftAnodyneExtensions_of_isPushout` and `SSet.join.rightAnodyneExtensions_of_isPushout` (for any
chosen pushout) and by `SSet.join.leftAnodyneExtensions_unionJoin_ι` and
`SSet.join.rightAnodyneExtensions_unionJoin_ι` (for subcomplexes); here anodyne means
`SSet.anodyneExtensions`, and the generating cases are `SSet.join.leftAnodyneExtensions_unionJoin_horn_boundary`
and `SSet.join.rightAnodyneExtensions_unionJoin_boundary_horn`. The resulting statement for slices (Kerodon,
Prop. 4.3.7.2, tag 018R; HTT, Prop. 2.1.2.1, p. 60, second assertion), that for a left fibration `q : X ⟶ S`
and a monomorphism `K₀ ⟶ K` the relative slice map `X_{/f} ⟶ X_{/f₀} ×_{S_{/q f₀}} S_{/q f}` is a Kan
fibration, and for a right fibration the relative coslice map is a Kan fibration, is
`SSet.slice.fibration_restrictionMap_of_leftFibration` and
`SSet.coslice.fibration_restrictionMap_of_rightFibration`. The cones of a monomorphism (Kerodon,
Lemma 4.3.7.8, tag 0196), `f▷ : A▷ ⟶ B▷` right anodyne and `f◁ : A◁ ⟶ B◁` left anodyne, are
`SSet.join.rightAnodyneExtensions_map_id_stdSimplex_zero` and
`SSet.join.leftAnodyneExtensions_map_id_stdSimplex_zero`. For a right fibration `q : X ⟶ S` and a vertex `x`
the map `X_{/x} ⟶ S_{/q(x)}` is a trivial Kan fibration, and for a left fibration so is `X_{x/} ⟶ S_{q(x)/}`
(Kerodon, Cor. 4.3.7.13, tag 02LK): `SSet.slice.rlp_map_of_rightFibration`,
`SSet.coslice.rlp_map_of_leftFibration`. For a trivial Kan fibration `q` and a subcomplex `K₀ ⊆ K` both
relative maps are trivial Kan fibrations (Kerodon, Prop. 4.3.7.15, tag 018Z):
`SSet.slice.rlp_restrictionMap_of_rlp_monomorphisms`, `SSet.coslice.rlp_restrictionMap_of_rlp_monomorphisms`.

**7.7.1.** Prove the Kan fibration properties of slices of left and right fibrations and of Kan complexes
(Kerodon, Cor. 4.3.7.3, tag 018S; Cor. 4.3.7.4, tag 018T; Cor. 4.3.7.5, tag 018U). Let `f : K ⟶ X` and
`q : X ⟶ S` be maps of simplicial sets and `K₀ ⊆ K` a subcomplex with `f₀ = f|K₀`. (1) If `q` is a left
fibration, then `X_{/f} ⟶ X ×_S S_{/q f}` is a Kan fibration; if `q` is a right fibration, then
`X_{f/} ⟶ X ×_S S_{q f/}` is a Kan fibration. (2) If `X` is a Kan complex, then the restriction maps
`X_{/f} ⟶ X_{/f₀}` and `X_{f/} ⟶ X_{f₀/}` are Kan fibrations. (3) If `X` is a Kan complex, then the projections
`X_{/f} ⟶ X` and `X_{f/} ⟶ X` are Kan fibrations, and `X_{/f}` and `X_{f/}` are Kan complexes. The route:
`SSet.slice.fibration_restrictionMap_of_leftFibration` and its dual, with `K₀ = ∅` and `SSet.slice.isIso_π` for
(1), with `S = Δ[0]` and `SSet.slice.isTerminal` for (2), and both for (3); a Kan complex is a simplicial set
whose map to `Δ[0]` is a left fibration and a right fibration.

*Needs:* `SSet.slice.fibration_restrictionMap_of_leftFibration`,
`SSet.coslice.fibration_restrictionMap_of_rightFibration`, `SSet.slice.isIso_π`, `SSet.slice.isTerminal`,
`SSet.coslice.isTerminal`, `SSet.KanComplex`; Part InfinityCategoryFoundations §6.1 (tag 014L).

**7.7.2.** Prove that slices of right and left fibrations along anodyne maps are trivial Kan fibrations
(Kerodon, Prop. 4.3.7.6, tag 018V; Cor. 4.3.7.7, tag 018W; HTT, Prop. 2.1.2.5, p. 62, second case). Let
`f : K ⟶ X` and `q : X ⟶ S` be maps of simplicial sets and `K₀ ⊆ K` a subcomplex whose inclusion is anodyne,
with `f₀ = f|K₀`. If `q` is a right fibration, then `X_{/f} ⟶ X_{/f₀} ×_{S_{/q f₀}} S_{/q f}` is a trivial Kan
fibration. If `q` is a left fibration, then `X_{f/} ⟶ X_{f₀/} ×_{S_{q f₀/}} S_{q f/}` is a trivial Kan
fibration. In particular, if `X` is a Kan complex, the restriction maps `X_{/f} ⟶ X_{/f₀}` and
`X_{f/} ⟶ X_{f₀/}` are trivial Kan fibrations. The route: by
`SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`, a lifting problem for a monomorphism
`A ⟶ A'` against the relative slice map is an extension problem along the pushout-join of `A ⟶ A'` and
`K₀ ⟶ K`, which is right anodyne by `SSet.join.rightAnodyneExtensions_of_isPushout`; dually with
`SSet.join.leftAnodyneExtensions_of_isPushout`.

*Needs:* `SSet.slice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.coslice.forall_hasLiftingProperty_restrictionMap_iff_of_isPushout`,
`SSet.join.rightAnodyneExtensions_of_isPushout`, `SSet.join.leftAnodyneExtensions_of_isPushout`,
`SSet.slice.isTerminal`.

**7.7.3.** Prove that joining with a weakly contractible simplicial set turns monomorphisms into one-sided
anodyne maps (Kerodon, Prop. 4.3.7.9, tag 0197; Ex. 4.3.7.10, tag 0198; Ex. 4.3.7.11, tag 02LJ; HTT,
Lemma 4.2.3.6, p. 251). Let `X` and `Y` be simplicial sets. If `X` is weakly contractible
(`SSet.IsWeaklyContractible`) and `Y' ⊆ Y` is a subcomplex, then the inclusion `X ⋆ Y' ⟶ X ⋆ Y` is left
anodyne. If `Y` is weakly contractible and `X' ⊆ X` is a subcomplex, then the inclusion `X' ⋆ Y ⟶ X ⋆ Y` is
right anodyne. In particular: for `X` weakly contractible `SSet.join.inl X Y` is left anodyne; for `Y` weakly
contractible `SSet.join.inr X Y` is right anodyne; and for every simplicial set `X` the inclusion of the cone
point into `X▷` is right anodyne and the inclusion of the cone point into `X◁` is left anodyne, so that both
cones are weakly contractible. The route: a weakly contractible simplicial set has a vertex
(`SSet.IsWeaklyContractible.nonempty`) whose inclusion is a monomorphism and a weak homotopy equivalence
(`SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` and two-out-of-three), hence anodyne (Part
InfinityCategoryFoundations §1.3, tag 00ZQ); then apply
`SSet.join.leftAnodyneExtensions_map_id` and `SSet.join.rightAnodyneExtensions_map_id`, which combine the cone
case with the pushout-join lemma as in Kerodon's proof.

*Needs:* `SSet.join.leftAnodyneExtensions_map_id`, `SSet.join.rightAnodyneExtensions_map_id`,
`SSet.IsWeaklyContractible`, `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`; anodyne maps are the
monomorphisms which are weak homotopy equivalences, §1.3 (tag 00ZQ),
equivalently ModelCategoryTheory, Part KanQuillen §2.3.2 (the trivial cofibrations of the Kan–Quillen model
structure).

**7.7.4.** Prove that slices of right and left fibrations over weakly contractible diagrams are trivial Kan
fibrations over the slices of the base (Kerodon, Prop. 4.3.7.12, tag 0199). Let `q : X ⟶ S` and `f : K ⟶ X` be
maps of simplicial sets with `K` weakly contractible. If `q` is a right fibration, then
`SSet.slice.map (𝟙 K) q : X_{/f} ⟶ S_{/q f}` is a trivial Kan fibration. If `q` is a left fibration, then
`X_{f/} ⟶ S_{q f/}` is a trivial Kan fibration. The case `K = Δ[0]` is `SSet.slice.rlp_map_of_rightFibration`
and `SSet.coslice.rlp_map_of_leftFibration`. The route: by `SSet.slice.forall_hasLiftingProperty_map_id_iff`
a lifting problem for `∂Δ[n] ⟶ Δ[n]` is a lifting problem for `∂Δ[n] ⋆ K ⟶ Δ[n] ⋆ K` against `q`, and this map
is right anodyne by §7.7.3.

*Needs:* §7.7.3; `SSet.slice.forall_hasLiftingProperty_map_id_iff`,
`SSet.coslice.forall_hasLiftingProperty_map_id_iff`.

**7.7.5.** Prove that slices of a Kan complex over a vertex are contractible (Kerodon, Cor. 4.3.7.14,
tag 018Y). Let `X` be a Kan complex and `x` a vertex. Then `X_{/x}` and `X_{x/}` are contractible Kan complexes:
their maps to `Δ[0]` are trivial Kan fibrations. The route: `SSet.slice.rlp_map_of_rightFibration` and
`SSet.coslice.rlp_map_of_leftFibration` for `S = Δ[0]`, with `SSet.slice.isTerminal`.

*Needs:* `SSet.slice.rlp_map_of_rightFibration`, `SSet.coslice.rlp_map_of_leftFibration`,
`SSet.slice.isTerminal`, `SSet.coslice.isTerminal`.

**7.7.6.** Prove the consequences for slices of trivial Kan fibrations and of contractible Kan complexes
(Kerodon, Cor. 4.3.7.16, tag 0190; Cor. 4.3.7.17, tag 01NT; Cor. 4.3.7.18, tag 0191; Cor. 4.3.7.19, tag 0192).
Let `q : X ⟶ S` be a trivial Kan fibration and `f : K ⟶ X` a map. (1) The maps `X_{/f} ⟶ X ×_S S_{/q f}` and
`X_{f/} ⟶ X ×_S S_{q f/}` are trivial Kan fibrations; the second is `SSet.coslice.rlp_monomorphisms_lift`.
(2) The maps `X_{/f} ⟶ S_{/q f}` and `X_{f/} ⟶ S_{q f/}` are trivial Kan fibrations. (3) If `X` is a
contractible Kan complex and `K₀ ⊆ K` a subcomplex, the restriction maps `X_{/f} ⟶ X_{/f|K₀}` and
`X_{f/} ⟶ X_{f|K₀/}` are trivial Kan fibrations. (4) If `X` is a contractible Kan complex, the projections
`X_{/f} ⟶ X` and `X_{f/} ⟶ X` are trivial Kan fibrations, and `X_{/f}` and `X_{f/}` are contractible Kan
complexes. The route: `SSet.slice.rlp_restrictionMap_of_rlp_monomorphisms` and its dual with `K₀ = ∅` for (1),
composition with a base change of `q` for (2), `S = Δ[0]` for (3), and both for (4).

*Needs:* `SSet.slice.rlp_restrictionMap_of_rlp_monomorphisms`,
`SSet.coslice.rlp_restrictionMap_of_rlp_monomorphisms`, `SSet.coslice.rlp_monomorphisms_lift`,
`SSet.slice.isIso_π`, `SSet.slice.isTerminal`.

### Examples

- The join is not commutative (Kerodon, Warn. 4.3.2.8, tag 0168). For the discrete category `C` on two objects,
  `WithInitial C` has an initial object and `WithTerminal C` has none, so `C◁` and `C▷` are not equivalent.
  For simplicial sets, `(∂Δ[1])◁ ≅ Λ[2, 0]` and `(∂Δ[1])▷ ≅ Λ[2, 2]` are isomorphic as simplicial sets but not
  compatibly with the inclusions of `∂Δ[1]` and the cone points.
- `Δ[0] ⋆ Δ[0] ≅ Δ[1]` (`SSet.join.isoOfIsTerminal`), `Δ[p] ⋆ Δ[q] ≅ Δ[p + 1 + q]`, `(∂Δ[n])▷ ≅ Λ[n+1, n+1]` and
  `(∂Δ[n])◁ ≅ Λ[n+1, 0]` (Kerodon, Ex. 4.3.3.28, tag 0179). These pin the direction of the join: under the
  opposite convention `(∂Δ[n])▷` would be `Λ[n+1, 0]`.
- The join of simplicial sets is not the pushout that defines the join of categories (Kerodon, Warn. 4.3.3.33,
  tag 017D). For `X = Δ[1]` and `Y = Δ[0]` the pushout of `X ⊔ Y ⟵ (X ⊗ Y) ⊔ (X ⊗ Y) ⟶ Δ[1] ⊗ X ⊗ Y` is the
  square `Δ[1] ⊗ Δ[1]` with one edge collapsed, which has two nondegenerate `2`-simplices, whereas
  `X ⋆ Y ≅ Δ[2]` has one. The comparison map from the pushout to the join is the subject of Part
  InfinityCategoryFoundations §12.2 (tag 01HP).
- For a set `S`, the slice category `Over S` of the category of sets is equivalent to the product of copies of
  the category of sets indexed by `S`, by `(f : X ⟶ S) ↦ (f⁻¹(s))_{s ∈ S}` (Kerodon, Ex. 4.3.1.2, tag 015Q); for
  a general category with finite limits the analogous functor (Kerodon, Rem. 4.3.1.3, tag 015R) is not an
  equivalence.
- For a preorder `P` and a diagram `p : K ⟶ nerve P`, the coslice `(nerve P)_{p/}` is the nerve of the set of
  upper bounds of the vertices of `p` (`CategoryTheory.nerve.upperBoundsCosliceIso`), an instance of §7.5.7.
- For a topological space `Y` with a point `y`, `Sing(Y)_{/y}` is the singular simplicial set of the space of
  paths ending at `y`, a contractible Kan complex (Kerodon, Ex. 4.3.5.10, tag 0185); this is the model case of
  §7.7.5.
- The slice `C_{/F}` of simplicial sets is not the oriented fibre product `C ×_{Fun(K,C)} Fun(Δ[1] ⊗ K, C)
  ×_{Fun(K,C)} {F}` that computes the slice of categories (Kerodon, Warn. 4.3.5.11, tag 0187). The two are
  related by the slice diagonal morphism, which is an isomorphism when `C` is the nerve of a category, an
  equivalence when `C` is an ∞-category (Part InfinityCategoryFoundations §12.4, tags 02GH, 01KU) and in general
  not an isomorphism: for `C = Sing(T)` and `K = Δ[0]`, an `n`-simplex of the slice is a map `|Δ[n + 1]| → T`
  and an `n`-simplex of the oriented fibre product is a map `|Δ[n]| × [0, 1] → T`.
- The join comparison map `|X ⋆ Y| ⟶ |X| ⋆ |Y|` is a homeomorphism for finite `X` but the resulting
  homeomorphism between `|X ⋆ Y|` and the realization of the pushout of the third example is not induced by a
  map of simplicial sets: for `X = Δ[p]`, `Y = Δ[q]` it is the straight-line homotopy of §7.4.4, which is not
  piecewise linear on the prism `|Δ[p]| × |Δ[1]| × |Δ[q]|` (Kerodon, Warn. 4.3.4.14, tag 017U).

### Dependencies

From Mathlib the layer uses `CategoryTheory.Join` with `mkFunctor`, `mapPair`, `edgeTransform` and `opEquiv`,
`Over` and `Under`, `Limits.Cone` and `Limits.Cocone` with `Cone.equivCostructuredArrow`, `WithTerminal` and
`WithInitial`, `AugmentedSimplexCategory` with its monoidal structure, Day convolution, `nerve`,
`SSet.hoFunctor` and `CategoryTheory.nerveAdjunction`, skeleta, dimension and finiteness of simplicial sets, the
adjunction `SSet.sSetTopAdj`, and the classes `SSet.innerAnodyneExtensions` and `SSet.anodyneExtensions`. From
Tau Ceti it uses the files `SimplicialSet/Join/*`, `SimplicialSet/Slice.lean`, `SimplicialSet/Coslice.lean`,
`SimplicialSet/Nerve/Coslice.lean`, `SimplicialSet/AnodyneExtensions/LeftRight/{Basic,Slice,Join}.lean`,
`Quasicategory/Slice.lean`, `SimplicialSet/WeaklyContractible.lean` and
`SimplicialSet/WeakHomotopyEquivalence.lean`. From earlier layers of this Part it uses the characterization of
anodyne maps as monomorphic weak homotopy equivalences (§1.3, tag 00ZQ; equivalently ModelCategoryTheory,
Part KanQuillen §2.3.2), coskeleta (§3.3, tag 052L), finite simplicial sets and the exactness of geometric realization
(§4.1, tags 013A, 0138; §4.2, tag 013E), inner fibrations (§5.1, tag 01BA), left and right fibrations (§6.1,
tags 00T9, 014L) and covering functors (§6.3, tag 01QH).

## Layer 8: Isomorphisms and isofibrations

This layer studies the isomorphisms of an ∞-category and the functors along which they lift (source: Kerodon
§4.4). A morphism `u : X → Y` of an ∞-category `C` is an isomorphism when its class in the homotopy category
`hC` is invertible; the library's predicate for this is `SSet.Edge.IsEquivalence` (an edge with an inverse up
to 2-simplices, `SSet.Edge.InvStruct`), which for a quasicategory is equivalent to invertibility in
`C.HomotopyCategory` (`SSet.Edge.isEquivalence_iff_isIso`). Throughout this layer "isomorphism of `C`" means an
edge `e` with `e.IsEquivalence` (HTT: equivalence).

The order is Kerodon's. Section 8.1 introduces isofibrations (HTT: categorical fibrations) of ordinary
categories and of ∞-categories, their self-duality and replete subcategories. Section 8.2 contains Joyal's
characterization of isomorphisms by fillers of the outer horns `Λ[n, 0]` and `Λ[n, n]`, its relative form for
inner fibrations, conservative functors, and the resulting descriptions of Kan complexes and of the fibers of
left and right fibrations. Section 8.3 treats the core `C^≃`, the largest Kan complex in `C`, and the behaviour
of isofibrations under cores, pullbacks, fibers and slices. Section 8.4 proves that a natural transformation
is an isomorphism of `Fun(X, C)` when all of its components are isomorphisms of `C`, also relative to an inner
fibration. Section 8.5 proves that isofibrations are stable under exponentiation
`Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)`.

Tau Ceti already contains the central theorems of Kerodon §4.4.2–§4.4.4 and parts of Kerodon §4.4.3 and §4.4.5;
each section names the declarations that realize Kerodon's statements and specifies what is missing. Nothing in
this layer uses a model structure on simplicial sets other than the Kan–Quillen structure: the layer is an input of
the Joyal model structure (Layer 9), and every route below is combinatorial or rests on Layers 1–7. Section 8.0
supplies the Duskin nerve of a bicategory, which Kerodon §4.4 uses in two places and which is in neither Mathlib
nor Tau Ceti.

### 8.0 Prerequisites

The bicategorical statements of this layer (§8.2.2, §8.3.2) need the Duskin nerve from Kerodon §2.2.8 and §2.3.
Mathlib supplies bicategories, `CategoryTheory.StrictlyUnitaryLaxFunctor` with its composition, and
`CategoryTheory.Bicategory.IsLocallyGroupoid`; a bicategory with `IsLocallyGroupoid` is what Kerodon calls a
2-category, and is called a (2,1)-category here (Kerodon, Def. 2.2.8.5, tag 009Q). Tau Ceti supplies the
category `TauCeti.CategoryTheory.Bicategory.Truncation B` of objects of `B` and isomorphism classes of
1-morphisms (`Truncation.homMk`, `Truncation.homMk_eq_homMk_iff`); it is Kerodon's homotopy category
`hPith(B)`, and it is Kerodon's coarse homotopy category `hB` when `B` is a (2,1)-category (Kerodon,
Constr. 2.2.8.12, tag 02AW; Ex. 2.2.8.15, tag 02AZ). The orientation of composition constraints is Mathlib's:
a lax functor `F` has `mapComp : F.map f ≫ F.map g ⟶ F.map (f ≫ g)`, which is Kerodon's
`μ : F(g) ∘ F(f) ⇒ F(g ∘ f)`.

**8.0.1.** Define isomorphisms and 2-groupoids in a bicategory (Kerodon, Def. 2.2.8.17, tag 02B1; Def. 2.2.8.24,
tag 02B8). A 1-morphism `f : X ⟶ Y` of a bicategory `B` is an isomorphism if `Truncation.homMk f` is an
isomorphism of `Truncation B`; equivalently there is `g : Y ⟶ X` with `f ≫ g ≅ 𝟙 X` and `g ≫ f ≅ 𝟙 Y` in the
hom-categories. `B` is a 2-groupoid if every 1-morphism is an isomorphism and every 2-morphism is invertible.
API: isomorphisms contain the identities and are closed under composition, under passage to isomorphic
1-morphisms (Kerodon, Rem. 2.2.8.22, tag 02B6; Rem. 2.2.8.23, tag 02B7) and are preserved by pseudofunctors
(Rem. 2.2.8.21, tag 02B5); in a locally discrete bicategory on a category `C` they are the isomorphisms of `C`
(Ex. 2.2.8.18, tag 02B2); `B` is a 2-groupoid if and only if it is a (2,1)-category and `Truncation B` is a
groupoid (Rem. 2.2.8.25, tag 02B9); the locally discrete bicategory on `C` is a 2-groupoid if and only if `C`
is a groupoid (Ex. 2.2.8.26, tag 02BA).

*Needs:* Mathlib `CategoryTheory.Bicategory`, `Bicategory.IsLocallyGroupoid`, `IsGroupoid`,
`LocallyDiscrete`; Tau Ceti `TauCeti.CategoryTheory.Bicategory.Truncation`.

**8.0.2.** Construct the core `B^≃` of a bicategory `B` (Kerodon, Constr. 2.2.8.27, tag 02BB): the bicategory with
the objects of `B`, with `Hom_{B^≃}(X, Y)` the full subcategory of the core `CategoryTheory.Core (X ⟶ Y)`
spanned by the isomorphisms in the sense of §8.0.1, and with composition, associators and unitors restricted
from `B`. API: the inclusion `B^≃ ⟶ B` is a strictly unitary pseudofunctor; `B^≃` is a 2-groupoid (Kerodon,
Rem. 2.2.8.30, tag 02BE); `Truncation (B^≃)` is isomorphic to `Core (Truncation B)` (Rem. 2.2.8.29, tag 02BD);
every pseudofunctor from a 2-groupoid to `B` factors uniquely through `B^≃` (Rem. 2.2.8.31, tag 02BF); for a
locally discrete bicategory on `C` the core is the locally discrete bicategory on `Core C` (Ex. 2.2.8.28,
tag 02BC).

*Needs:* §8.0.1; Mathlib `CategoryTheory.Core`, `CategoryTheory.StrictlyUnitaryPseudofunctor`.

**8.0.3.** Construct the Duskin nerve `N^D(B) : SSet.{u}` of a bicategory `B : Type u` with `Bicategory.{u, u} B`
(Kerodon, Constr. 2.3.1.1, tag 009U): its `n`-simplices are the strictly unitary lax functors from the locally
discrete bicategory on `Fin (n + 1)` to `B`, with simplicial structure by precomposition. API: an `n`-simplex is
the same as objects `X_i`, 1-morphisms `f_{ji} : X_i ⟶ X_j` for `i < j` and 2-morphisms
`μ_{kji} : f_{ji} ≫ f_{kj} ⟶ f_{ki}` for `i < j < k` satisfying the cocycle identity for every `i < j < k < l`
(Kerodon, Prop. 2.3.1.9, tag 00A2); hence vertices are objects, edges are 1-morphisms with `d₁` the source and
`d₀` the target and `s₀ X = 𝟙 X`, and 2-simplices are quadruples `(f, g, h, γ : f ≫ g ⟶ h)` (Ex. 2.3.1.13,
tag 00A6; Ex. 2.3.1.14, tag 00A7; Ex. 2.3.1.15, tag 00A8); the restriction
`Hom(Δ[n], N^D(B)) → Hom(∂Δ[n], N^D(B))` is bijective for `n ≥ 4` and injective for `n = 3` (Cor. 2.3.1.10,
tag 00A3); `N^D` is a functor on bicategories and strictly unitary lax functors (Rem. 2.3.1.6, tag 009Z);
`N^D` of the locally discrete bicategory on a category `C` is `CategoryTheory.nerve C` (Ex. 2.3.1.3, tag 009W);
`N^D(Bᵒᵖ) ≅ N^D(B)ᵒᵖ` for the 1-cell opposite (Rem. 2.3.1.4, tag 009X).

*Needs:* Mathlib `CategoryTheory.StrictlyUnitaryLaxFunctor`, `LocallyDiscrete`, `CategoryTheory.nerve`,
`SSet.opFunctor`.

**8.0.4.** Define thin 2-simplices of a simplicial set (Kerodon, Def. 2.3.2.3, tag 00AD). A 2-simplex `σ` of a
simplicial set `X` is thin if for every `n ≥ 3` and `0 < i < n`, every inner horn `Λ[n, i] → X` whose restriction
to the 2-simplex on the vertices `i − 1, i, i + 1` is `σ` has a filler. API: every degenerate 2-simplex of an
∞-category is thin, and in an ∞-category every 2-simplex is thin; thinness is preserved by isomorphisms of
simplicial sets and by passage to opposites.

*Needs:* Mathlib `SSet.horn`, `SSet.Quasicategory`.

**8.0.5.** Prove the characterization of thin 2-simplices of the Duskin nerve (Kerodon, Thm 2.3.2.5,
tag 00AF). For a bicategory `B`, a 2-simplex `(f, g, h, γ : f ≫ g ⟶ h)` of `N^D(B)` is thin if and only if the
2-morphism `γ` is invertible. The route is Kerodon's: by the description of §8.0.3 a 3-simplex is four
2-simplices satisfying one cocycle identity and simplices of dimension `≥ 4` are determined by their boundary
(tag 00A3); an inner horn in dimension 3 has a filler exactly when the missing 2-morphism can be solved from
the cocycle identity, which is possible for all horns through `σ` if and only if `γ` is invertible; horns of
dimension 4 are filled by checking the cocycle identity of the missing face, and of dimension `≥ 5` by
coskeletality.

*Needs:* §8.0.3, §8.0.4.

**8.0.6.** Prove Duskin's theorem (Kerodon, Thm 2.3.2.1, tag 00AC): for a bicategory `B`, the Duskin nerve
`N^D(B)` is a quasicategory if and only if `B` is a (2,1)-category. The route: every horn `Λ[2, 1] → N^D(B)` has
the filler `(f, g, f ≫ g, 𝟙)`; if every 2-morphism is invertible, every 2-simplex is thin (§8.0.5), which gives
the fillers of inner horns in dimensions `≥ 3`; conversely a non-invertible `γ` gives a non-thin 2-simplex
`(f, g, h, γ)`, so some inner horn has no filler (Kerodon, Ex. 2.3.2.4, tag 00AE).

*Needs:* §8.0.3, §8.0.5; Mathlib `SSet.Quasicategory`.

**8.0.7.** Prove that for a (2,1)-category `B` the homotopy category of `N^D(B)` is `Truncation B` (Kerodon,
Rem. 2.3.2.6, tag 00AG; Cor. 2.3.4.6, tag 02BG): the functor `(N^D(B)).HomotopyCategory ⥤ Truncation B` that is
the identity on objects and sends the class of an edge `f` to `Truncation.homMk f` is an isomorphism of
categories. In particular an edge of `N^D(B)` satisfies `SSet.Edge.IsEquivalence` if and only if the
corresponding 1-morphism is an isomorphism in the sense of §8.0.1. The route: two edges `f, g : X ⟶ Y` of the
quasicategory `N^D(B)` are homotopic if and only if there is a 2-simplex `(f, 𝟙 Y, g, γ)`, that is a 2-morphism
`f ≫ 𝟙 Y ⟶ g`, which is invertible; composing with the right unitor gives the bijection with isomorphisms
`f ≅ g`. Composition in the homotopy category is witnessed by the 2-simplices `(f, g, f ≫ g, 𝟙)`.

*Needs:* §8.0.3, §8.0.6; Mathlib `SSet.HomotopyCategory`; Tau Ceti `SSet.Edge.isEquivalence_iff_isIso`
(`Quasicategory/Core.lean`), `SSet.HomotopyCategory.homMk_surjective`, `homMk_eq_homMk_iff`
(`Quasicategory/HomotopyCategory.lean`).

### 8.1 Isofibrations of ∞-categories

An isofibration is a functor along which isomorphisms lift. For ∞-categories the library's class is
`SSet.CategoricalFibration p` (`TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration.lean`): `p` is an
inner fibration and every isomorphism `e : p x₀ ⟶ y₁` of the target is the image of an isomorphism
`e' : x₀ ⟶ x₁` of the source. The library prescribes the source of the lift, Kerodon the target; the two forms
agree for inner fibrations over a quasicategory (§8.1.4). An isofibration of ∞-categories is a map `p : C ⟶ D`
with `D` a quasicategory and `CategoricalFibration p`; then `C` is a quasicategory
(`SSet.quasicategory_of_innerFibration`). For a target that is not a quasicategory the class
`SSet.CategoricalFibration` is not used in this layer: isofibrations of arbitrary simplicial sets are defined in
Layer 9 (Part InfinityCategoryFoundations §9.1, tag 01FV).

**8.1.1.** Define isofibrations of ordinary categories (Kerodon, Def. 4.4.1.1, tag 01EN; HTT, Def. A.3.2.7,
p. 861). A functor `F : C ⥤ D` is an isofibration, `F.IsIsofibration`, if for every object `c : C` and every
isomorphism `e : d ≅ F.obj c` of `D` there are an object `c'` and an isomorphism `e' : c' ≅ c` of `C` with
`F.obj c' = d` and `F.map e'.hom = e.hom` up to this equality of sources, stated as
`Arrow.mk (F.map e'.hom) = Arrow.mk e.hom`. API:
- `F` is an isofibration if and only if every isomorphism `e : F.obj c ≅ d` is the image of an isomorphism
  `c ≅ c'` (pass to inverses), if and only if `F.op` is an isofibration (Kerodon, Prop. 4.4.1.3, tag 01EQ);
- identities, isomorphisms of categories and composites of isofibrations are isofibrations; an equivalence of
  categories is an isofibration if and only if it is surjective on objects;
- a functor `F` with `F.IsPreFibered` (every morphism into `F.obj c` has a cartesian lift) is an isofibration,
  and so is `F` when `F.op.IsPreFibered`, since a cartesian lift of an isomorphism is an isomorphism; in
  particular fibrations and opfibrations in groupoids are isofibrations (Kerodon, Ex. 4.4.1.2, tag 01EP);
- a functor into a category in which every isomorphism is an identity is an isofibration;
- for a map `f : A → B` of types, the functor `Codiscrete A ⥤ Codiscrete B` is an isofibration if and only if
  `f` is surjective or `A` is empty.

*Needs:* Mathlib `CategoryTheory.Functor`, `CategoryTheory.Iso`, `CategoryTheory.Arrow`,
`CategoryTheory.Functor.IsPreFibered`, `CategoryTheory.Codiscrete`.

**8.1.2.** Define isofibrations of ∞-categories (Kerodon, Def. 4.4.1.4, tag 01ES; HTT: categorical fibration):
the class `SSet.CategoricalFibration p` for `p : C ⟶ D` with `D` a quasicategory, as in the introduction of
this section. The library supplies `SSet.categoricalFibration_iff`, `CategoricalFibration.of_isIso`,
`CategoricalFibration.comp` (Kerodon, Rem. 4.4.1.10, tag 01GW), `CategoricalFibration.of_rlp_monomorphisms`
(trivial Kan fibrations), `SSet.categoricalFibration_iff_of_isTerminal` (`C ⟶ Δ[0]` is an isofibration exactly
when `C` is a quasicategory), `SSet.categoricalFibration_fst`, `SSet.categoricalFibration_snd` and
`CategoricalFibration.surjective_app_zero_of_essSurj`. API to prove:
- for a functor `F : C ⥤ D` of categories, `CategoricalFibration (nerveMap F)` if and only if
  `F.IsIsofibration` (Kerodon, Ex. 4.4.1.5, tag 01ET), from
  `CategoryTheory.nerve.categoricalFibration_nerveMap_iff` and the source form of §8.1.1;
- every map `F : C ⟶ nerve D` from a quasicategory to the nerve of a category in which every isomorphism is an
  identity is an isofibration; in particular every map from a quasicategory to `Δ[n]` is an isofibration
  (Kerodon, Ex. 4.4.1.6, tag 01GV): `F` is an inner fibration by Part InfinityCategoryFoundations §5.1
  (tag 01BK), and an isomorphism of `nerve D` out of `F x₀` is the degenerate edge, which lifts to `id x₀`;
- a left fibration or a right fibration `p : C ⟶ D` whose target is a quasicategory is an isofibration
  (Kerodon, Ex. 4.4.1.11, tag 01EW; HTT, Prop. 2.1.1.6, p. 59): for a right fibration the lift with prescribed
  source is `SSet.RightFibration.hasLift_of_isEquivalence` and it is an isomorphism by
  `SSet.Edge.isEquivalence_map_iff_of_rightFibration`; for a left fibration the lift is a filler of
  `Λ[1, 0] ⟶ Δ[1]` and it is an isomorphism by §8.2.5;
- `CategoricalFibration p` is invariant under isomorphism of `p` in the arrow category.

*Needs:* §8.1.1; Tau Ceti `SSet.CategoricalFibration` and the declarations named above
(`Quasicategory/CategoricalFibration.lean`, `Quasicategory/RightFibration/Basic.lean`); Mathlib
`SSet.InnerFibration`, `SSet.quasicategory_of_innerFibration`; Tau Ceti `SSet.LeftFibration`,
`SSet.RightFibration`; Part InfinityCategoryFoundations §5.1 (tag 01BK).

**8.1.3.** Prove the homotopy category criterion (Kerodon, Prop. 4.4.1.7, tag 01EU). Let `F : C ⟶ D` be an inner
fibration between quasicategories. Then `F` is an isofibration if and only if the functor
`SSet.hoFunctor.map F : hC ⥤ hD` is an isofibration of categories (§8.1.1). The route: every morphism of `hC` is
the class of an edge (`SSet.HomotopyCategory.homMk_surjective`) and an edge is an isomorphism if and only if
its class is (`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`), which gives the forward direction.
Conversely, lift the class of an isomorphism `u` of `D` to the class of an isomorphism `v` of `C`; a homotopy
between `F v` and `u` is a 2-simplex of `D` with one face degenerate, and lifting it along `F` against
`Λ[2, 1] ⟶ Δ[2]` (in the source form: with faces `id` and `v`) produces a lift of `u` which is an isomorphism
by two-out-of-three (`SSet.Edge.CompStruct.isEquivalence₀₂`).

*Needs:* §8.1.1, §8.1.2; Mathlib `SSet.hoFunctor`, `SSet.HomotopyCategory`; Tau Ceti
`Quasicategory/HomotopyCategory.lean`, `Quasicategory/Core.lean`.

**8.1.4.** Prove that isofibrations are self-dual (Kerodon, Cor. 4.4.1.8, tag 01EV; HTT, Cor. 2.4.6.5, p. 137
for the comparison of the two lifting forms). Let `p : C ⟶ D` be a map of simplicial sets with `D` a
quasicategory. Then `CategoricalFibration p` if and only if `CategoricalFibration (SSet.opFunctor.map p)`.
Equivalently, `p` is an isofibration if and only if `p` is an inner fibration and, for every vertex `x₁` of `C`
and every isomorphism `e : y₀ ⟶ p x₁` of `D`, there are a vertex `x₀` and an isomorphism `e' : x₀ ⟶ x₁` of
`C` with `p e' = e`; this second form is Kerodon's definition. The route: inner fibrations are stable under
`opFunctor` (Part InfinityCategoryFoundations §5.1, tag 01CB), the homotopy category of `Cᵒᵖ` is the opposite
of that of `C`, and isofibrations of categories are self-dual (§8.1.1); conclude by §8.1.3. The reformulation
uses `SSet.Edge.isEquivalence_opEquiv_iff`.

*Needs:* §8.1.1, §8.1.3; Tau Ceti `SSet.Edge.isEquivalence_opEquiv_iff` (`Quasicategory/Core.lean`),
`SimplicialSet/Op.lean`; Part InfinityCategoryFoundations §5.1 (tag 01CB).

**8.1.5.** Prove that the comparison with the homotopy category is an isofibration (Kerodon, Cor. 4.4.1.9,
tag 056Z). For a quasicategory `C`, the unit `C ⟶ nerve (C.HomotopyCategory)` of the adjunction
`SSet.nerveAdjunction : hoFunctor ⊣ nerveFunctor` is an isofibration. The route: it is an inner fibration because
its target is the nerve of a category (Part InfinityCategoryFoundations §5.1, tag 01BK), and it induces an
isomorphism on homotopy categories, so §8.1.3 applies.

*Needs:* §8.1.3; Mathlib `CategoryTheory.nerveAdjunction`; Part InfinityCategoryFoundations §5.1 (tag 01BK).

**8.1.6.** Prove that a subcategory is replete if and only if its inclusion is an isofibration (Kerodon,
Ex. 4.4.1.12, tag 01EX). Let `C` be a quasicategory and `A : C.Subcomplex` a subcategory in the sense of Part
InfinityCategoryFoundations §5.2 (tag 01CF), that is with `A.ι` an inner fibration. Then `A` is replete (§5.2,
tag 01EX: every isomorphism `u : X ⟶ Y` of `C` with `Y` in `A` lies in `A`) if and only if
`CategoricalFibration A.ι`. The route: an isomorphism of `C` lying in `A` is an isomorphism of `A` for a
replete `A` (§5.2), so the lifting condition of §8.1.4 is the closure condition. API:
- a full subcategory `C.fullEnhancedSubcategory P` is replete if and only if `P` is invariant under
  isomorphism of objects;
- the core `C.core` is replete (Kerodon, Prop. 4.4.3.6, tag 01D4): `C.core.ι` is an inner fibration by the
  library instance and `C.core` contains every isomorphism (`SSet.Edge.edge_mem_core_iff`);
- intersections of replete subcategories are replete, and the preimage of a replete subcategory under a map of
  quasicategories is replete;
- for a Kan complex `X`, a subcomplex `Y` is a summand of `X` (there is `Y'` with `IsCompl Y Y'` in
  `X.Subcomplex`) if and only if it is a replete full subcategory (Kerodon, Exercise 4.4.1.13, tag 01GX).

*Needs:* §8.1.2, §8.1.4; Mathlib `SSet.Subcomplex`; Tau Ceti `SSet.fullEnhancedSubcategory`
(`Quasicategory/FullSubcategory.lean`), `SSet.core` (`Quasicategory/Core.lean`); Part
InfinityCategoryFoundations §5.2 (tag 01CF).

**8.1.7.** Prove that the isomorphisms form a replete full subcategory of the arrow ∞-category (Kerodon,
Ex. 4.4.1.14, tag 01EY). For a quasicategory `C`, the subcomplex `SSet.isom C` of `Fun(Δ[1], C)`, the full
subcategory spanned by the isomorphisms of `C`, is replete. The route: by §8.1.6 it suffices that a vertex
of `Fun(Δ[1], C)` isomorphic to an isomorphism is an isomorphism; an isomorphism of `Fun(Δ[1], C)` restricts to
a square in `C` whose vertical edges are isomorphisms (images under `SSet.evalAt`), and two-out-of-three in `C`
(`SSet.Edge.CompStruct.isEquivalence₀₁`, `isEquivalence₁₂`, `isEquivalence₀₂`) applied to the two triangles of
the square concludes.

*Needs:* §8.1.6; Tau Ceti `SSet.isom`, `SSet.mem_isom_obj_zero_iff` (`Quasicategory/Isom.lean`), `SSet.evalAt`
(`SimplicialSet/WeaklyContractible.lean`).

### 8.2 Isomorphisms and lifting properties

Joyal's theorem characterizes the isomorphisms of an ∞-category by outer horn filling (Kerodon, Thm 4.4.2.6,
tag 019F; HTT, Prop. 1.2.4.3, p. 34): an edge `u` of a quasicategory `C` is an isomorphism if and only if every
horn `Λ[n, 0] ⟶ C`, `n ≥ 2`, whose edge from `0` to `1` is `u` has a filler, if and only if every horn
`Λ[n, n] ⟶ C`, `n ≥ 2`, whose edge from `n − 1` to `n` is `u` has a filler. Tau Ceti supplies it in
`Quasicategory/OuterHorn/Basic.lean`: `SSet.Quasicategory.hornFilling_zero`,
`SSet.Quasicategory.hornFilling_last`, `SSet.Edge.isEquivalence_iff_hornFilling_zero`,
`SSet.Edge.isEquivalence_iff_hornFilling_last`, and the relative form for `Λ[n, 0]`,
`SSet.InnerFibration.hasLift_horn_zero`. The library also supplies: right fibrations with source a
quasicategory reflect isomorphisms, `SSet.Edge.isEquivalence_map_iff_of_rightFibration` (one half of Kerodon,
Prop. 4.4.2.11, tag 019K); the fibers of left and right fibrations are Kan complexes,
`SSet.fiber.kanComplex_of_leftFibration` and `SSet.fiber.kanComplex_of_rightFibration` (Kerodon, Cor. 4.4.2.3,
tag 019E); and a left or right fibration is a trivial Kan fibration if and only if its fibers are contractible
Kan complexes, `SSet.LeftFibration.rlp_monomorphisms_iff_isWeaklyContractible_fiber` and
`SSet.RightFibration.rlp_monomorphisms_iff_isWeaklyContractible_fiber` (Kerodon, Prop. 4.4.2.14, tag 01NU; HTT,
Lemma 2.1.3.4, p. 66). The targets of this section complete these to Kerodon's statements.

**8.2.1.** Prove Joyal's characterization of Kan complexes (Kerodon, Prop. 4.4.2.1, tag 019D; HTT,
Prop. 1.2.5.1, p. 35). For a simplicial set `X` the following are equivalent: (a) `X ⟶ Δ[0]` is a Kan
fibration; (b) `X` is a Kan complex; (c) `X` is a quasicategory and `X.HomotopyCategory` is a groupoid;
(d) `X` is a quasicategory and every edge of `X` is an isomorphism; (e) `X ⟶ Δ[0]` is a left fibration;
(f) `X ⟶ Δ[0]` is a right fibration. The route: (b) ⇔ (d) is
`SSet.kanComplex_iff_quasicategory_and_forall_isEquivalence`; (a) ⇔ (b) is the definition of
`SSet.KanComplex` as fibrancy; (c) ⇔ (d) follows from `SSet.Edge.isEquivalence_iff_isIso` and surjectivity of
`SSet.HomotopyCategory.homMk`; for (d) ⇔ (e), a left fibration to `Δ[0]` fills `Λ[n, i]` for `0 ≤ i < n`,
which for `n = 1` is automatic, for `0 < i < n` says that `X` is a quasicategory, and for `i = 0`, `n ≥ 2`
says by `SSet.Edge.isEquivalence_iff_hornFilling_zero` that every edge is an isomorphism; (d) ⇔ (f) is the
same argument with `isEquivalence_iff_hornFilling_last`.

*Needs:* Tau Ceti `Quasicategory/OuterHorn/Basic.lean`, `SSet.leftFibration_iff_hasLiftingProperty`,
`SSet.rightFibration_iff_hasLiftingProperty` (`SimplicialSet/AnodyneExtensions/LeftRight/Basic.lean`),
`Quasicategory/HomotopyCategory.lean`; Mathlib `SSet.KanComplex`, `CategoryTheory.IsGroupoid`.

**8.2.2.** Prove Duskin's criterion for 2-groupoids (Kerodon, Cor. 4.4.2.2, tag 02BV). A bicategory `B` is a
2-groupoid (§8.0.1) if and only if its Duskin nerve `N^D(B)` is a Kan complex. The route: `B` is a 2-groupoid if
and only if it is a (2,1)-category with `Truncation B` a groupoid (§8.0.1); the first condition is equivalent to
`N^D(B)` being a quasicategory (§8.0.6), and then `Truncation B` is the homotopy category of `N^D(B)` (§8.0.7);
conclude by (b) ⇔ (c) of §8.2.1.

*Needs:* §8.0.1, §8.0.3, §8.0.6, §8.0.7, §8.2.1.

**8.2.3.** Prove that relative mapping complexes into left and right fibrations are Kan complexes (Kerodon,
Cor. 4.4.2.4, tag 01GY; Cor. 4.4.2.5, tag 01GZ). Let `q : X ⟶ S` and `g : B ⟶ S` be maps of simplicial sets, let
`i : A ⟶ B` be a monomorphism and `f : A ⟶ X` a map with `f ≫ q = i ≫ g`. Let `Fun_{A//S}(B, X)` be the
simplicial set of maps `B ⟶ X` over `S` extending `f`, realized by `SSet.ihomOver.fixedRestriction i ⟨f, _⟩`,
the fiber over `f` of the restriction `SSet.ihomOver.pre i : Fun_{/S}(B, X) ⟶ Fun_{/S}(A, X)` (Part
InfinityCategoryFoundations §1.1, tag 01AB). Then: (1) if `q` is a left fibration or a right fibration,
`Fun_{A//S}(B, X)` is a Kan complex; in particular `Fun_{/S}(B, X) = SSet.ihomOver q g` is a Kan complex (the
case `A = ∅`); (2) if `q` is a left fibration and `i` is left anodyne, or `q` is a right fibration and `i` is
right anodyne, then `Fun_{A//S}(B, X)` is a contractible Kan complex. The route: `Fun_{A//S}(B, X)` is the
fiber over the vertex `(f, g)` of the pullback-power map `Fun(B, X) ⟶ Fun(A, X) ×_{Fun(A, S)} Fun(B, S)`, which is
a left (right) fibration by `SSet.leftFibration_pullbackObjObjπ` (`SSet.rightFibration_pullbackObjObjπ`), so its
fibers are Kan complexes by `SSet.fiber.kanComplex_of_leftFibration`; when `i` is left (right) anodyne the map
is a trivial Kan fibration (Part InfinityCategoryFoundations §6.5, tag 0154) and its fibers are contractible.

*Needs:* Tau Ceti `SSet.ihomOver`, `SSet.ihomOver.pre` (`SimplicialSet/InternalHom/Basic.lean`),
`SSet.ihomOver.fixedRestriction`, `fixedRestriction_eq_fiber` (`SimplicialSet/InternalHom/FixedRestriction.lean`),
`SSet.leftFibration_pullbackObjObjπ`, `SSet.rightFibration_pullbackObjObjπ`
(`SimplicialSet/AnodyneExtensions/LeftRight/PushoutProduct.lean`), `Quasicategory/RightFibration/KanComplex.lean`;
§1.1 (tag 01AB), §6.5 (tag 00TP, tag 0154).

**8.2.4.** Define conservative functors (Kerodon, Def. 4.4.2.7, tag 019G; Cisinski, Def. 3.4.6). A map
`F : C ⟶ D` of simplicial sets is conservative, `SSet.IsConservative F`, if every edge `u` of `C` whose image
`F u` is an isomorphism of `D` is an isomorphism of `C`; with `SSet.Edge.IsEquivalence.map` this says
`(u.map F).IsEquivalence ↔ u.IsEquivalence`. API:
- for quasicategories `C` and `D`, `F` is conservative if and only if `SSet.hoFunctor.map F` reflects
  isomorphisms (`CategoryTheory.Functor.ReflectsIsomorphisms`); in particular a functor `G` of categories
  reflects isomorphisms if and only if `nerveMap G` is conservative;
- isomorphisms and composites of conservative maps are conservative; if `G` is conservative then `F` is
  conservative if and only if `F ≫ G` is (Kerodon, Rem. 4.4.2.10, tag 019J); `F` is conservative if and only if
  `SSet.opFunctor.map F` is;
- for a quasicategory `C`, the unit `C ⟶ nerve (C.HomotopyCategory)` is conservative (Kerodon, Ex. 4.4.2.8,
  tag 019H);
- the inclusion of a replete subcategory is conservative (Kerodon, Ex. 4.4.2.9, tag 02QX): an inverse of `u` in
  `C` lies in the subcategory by §8.1.6, and so do the 2-simplices witnessing invertibility when the
  subcategory is replete; the inclusion of a full subcategory is conservative
  (`SSet.Edge.isEquivalence_map_fullEnhancedSubcategory_ι_iff`), and so is `C.core.ι` (`SSet.core.isEquivalence`);
- every map between Kan complexes is conservative (`SSet.Edge.isEquivalence_of_kanComplex`); `Δ[1] ⟶ Δ[0]` is
  not conservative.

*Needs:* §8.1.6; Tau Ceti `SSet.Edge.IsEquivalence`, `SSet.Edge.IsEquivalence.map`, `SSet.core.isEquivalence`
(`Quasicategory/Core.lean`), `Quasicategory/FullSubcategory.lean`; Mathlib
`CategoryTheory.Functor.ReflectsIsomorphisms`, `SSet.hoFunctor`.

**8.2.5.** Prove that left and right fibrations are conservative (Kerodon, Prop. 4.4.2.11, tag 019K; HTT,
Prop. 2.1.1.5, p. 59; Cisinski, Prop. 3.4.8). Let `F : C ⟶ D` be a left fibration or a right fibration of
simplicial sets with `C` a quasicategory. Then `F` is conservative. The route: for a right fibration this is
`SSet.Edge.isEquivalence_map_iff_of_rightFibration`; for a left fibration apply it to `SSet.opFunctor.map F`,
which is a right fibration (`SSet.rightFibration_opFunctor_map_iff`), and use
`SSet.Edge.isEquivalence_opEquiv_iff`.

*Needs:* §8.2.4; Tau Ceti `Quasicategory/RightFibration/Basic.lean`,
`SimplicialSet/AnodyneExtensions/LeftRight/Basic.lean`, `Quasicategory/Core.lean`.

**8.2.6.** Prove that conservative functors induce conservative functors on slices (Kerodon, Cor. 4.4.2.12,
tag 02BW). Let `F : C ⟶ D` be a conservative map of quasicategories and `q : K ⟶ C` a diagram. Then the induced
maps `C_{/q} ⟶ D_{/(q ≫ F)}` (`SSet.slice.map (𝟙 K) F _`) and `C_{q/} ⟶ D_{(q ≫ F)/}` are conservative. The
route: the projections `C_{/q} ⟶ C` and `D_{/(q ≫ F)} ⟶ D` are right fibrations (`SSet.slice.rightFibration_π`),
hence conservative by §8.2.5; the composite `C_{/q} ⟶ C ⟶ D` is conservative and equals
`C_{/q} ⟶ D_{/(q ≫ F)} ⟶ D`; conclude by the cancellation property of §8.2.4. Dually with
`SSet.coslice.leftFibration_π`.

*Needs:* §8.2.4, §8.2.5; Tau Ceti `SSet.slice`, `SSet.coslice`, `SSet.slice.map`, `SSet.slice.rightFibration_π`,
`SSet.coslice.leftFibration_π` (`SimplicialSet/Slice.lean`, `SimplicialSet/Coslice.lean`,
`Quasicategory/Slice.lean`); Part InfinityCategoryFoundations §7.6 (tag 018F).

**8.2.7.** Prove the relative form of Joyal's lifting theorem at the last vertex (Kerodon, Prop. 4.4.2.13,
tag 01H0; Cisinski, Thm 3.4.18). Let `q : C ⟶ D` be an inner fibration with `D` a quasicategory, let `n ≥ 2`,
and let `σ₀ : Λ[n, n] ⟶ C` and `τ : Δ[n] ⟶ D` satisfy `σ₀ ≫ q = Λ[n, n].ι ≫ τ`. If the edge of `σ₀` from
`n − 1` to `n` is an isomorphism of `C`, there is `σ : Δ[n] ⟶ C` with `Λ[n, n].ι ≫ σ = σ₀` and `σ ≫ q = τ`. The
form for `Λ[n, 0]` and the edge from `0` to `1` is `SSet.InnerFibration.hasLift_horn_zero`. The route: apply
`SSet.InnerFibration.hasLift_horn_zero` to `SSet.opFunctor.map q`, transporting the horn by
`SSet.horn.opIsoLast` and the hypothesis by `SSet.Edge.isEquivalence_mk'_opObjEquiv_symm_iff`, exactly as
`SSet.Quasicategory.hornFilling_last` is deduced from `hornFilling_zero`.

*Needs:* Tau Ceti `SSet.InnerFibration.hasLift_horn_zero`, `SSet.Quasicategory.hornFilling_last`
(`Quasicategory/OuterHorn/Basic.lean`), `SSet.horn.opIsoLast` (`SimplicialSet/Horn.lean`,
`SimplicialSet/Op.lean`); Part InfinityCategoryFoundations §5.1 (tag 01CB).

**8.2.8.** Prove the single-fiber lifting criterion for left and right fibrations (Kerodon, Lemma 4.4.2.15,
tag 01A7). Let `q : X ⟶ S` be a left fibration, let `s` be a vertex of `S` whose fiber `SSet.fiber q s` is a
contractible Kan complex, and let `σ : Δ[n] ⟶ S` be a simplex with last vertex `σ(n) = s`. Then every
`σ₀ : ∂Δ[n] ⟶ X` with `σ₀ ≫ q = ∂Δ[n].ι ≫ σ` extends to `Δ[n] ⟶ X` over `σ`. Dually, for a right fibration `q`
and a simplex with first vertex `σ(0) = s`. The route (Kerodon's): for `n = 0` the fiber is nonempty; for
`n > 0` pull back to `S = Δ[n]`, so that `X` is a quasicategory; with `h : Δ[1] × Δ[n] ⟶ Δ[n]` the homotopy
from the identity to the constant map at `n`, lift `h` on `Δ[1] × ∂Δ[n]` starting from `σ₀` (the inclusion
`{0} × ∂Δ[n] ⟶ Δ[1] × ∂Δ[n]` is left anodyne, Part InfinityCategoryFoundations §6.5, tag 0153), extend over
`{1} × Δ[n]` inside the contractible fiber, and fill the prism `Δ[1] × Δ[n]` along its standard filtration by
`n + 1` horns (Part InfinityCategoryFoundations §1.1, tag 00TH): the first `n` are left horns, and the last is
`Λ[n + 1, n + 1]` with final edge in the Kan complex `SSet.fiber q s`, hence an isomorphism of `X`, so §8.2.7
applies. Kerodon, Prop. 4.4.2.14 (tag 01NU) is the case where every fiber is contractible and is supplied by
the library as stated in the introduction of this section.

*Needs:* §8.2.7; Tau Ceti `SSet.fiber`, `SSet.fiber.kanComplex_of_leftFibration`,
`SSet.Edge.isEquivalence_of_kanComplex`, `SSet.IsWeaklyContractible`; §1.1 (tag 00TH), §6.5 (tag 0153).

### 8.3 The core of an ∞-category

The core `C^≃` of a simplicial set `C` is the subcomplex `SSet.core C` (written `C.core`) of the simplices all of
whose edges are isomorphisms (Kerodon, Constr. 4.4.3.1, tag 01D0; HTT, Prop. 1.2.5.3, p. 35), in
`TauCeti/AlgebraicTopology/Quasicategory/Core.lean`. The library supplies: membership (`SSet.mem_core_iff`,
`SSet.Edge.edge_mem_core_iff`, `SSet.le_core_iff`); functoriality `SSet.core.map`, `SSet.coreFunctor`
(Kerodon, Rem. 4.4.3.5, tag 01D3); `SSet.op_core`, `SSet.core_tensor`, `SSet.core_core`; the nerve of
`CategoryTheory.Core C` is the core of the nerve, `CategoryTheory.Core.nerveIso` (Kerodon, Ex. 4.4.3.3,
tag 01D2); for a quasicategory `C` the inclusion `C.core.ι` is an inner fibration and `C.core` is a
quasicategory (`SSet.core.quasicategory`), which with §8.1.6 is Kerodon, Prop. 4.4.3.6 (tag 01D4); an
isofibration `F : C ⟶ D` of ∞-categories induces a Kan fibration `core.map F : C^≃ ⟶ D^≃`,
`SSet.CategoricalFibration.fibration_core_map` (Kerodon, Prop. 4.4.3.7, tag 01EZ); `C.core` is a Kan complex,
`SSet.core.kanComplex` (Kerodon, Cor. 4.4.3.11, tag 01H1), deduced in the library from §8.2.1 as in Kerodon,
Exercise 4.4.3.12 (tag 01H2); maps from a Kan complex `X` to `C.core` are the maps from `X` to `C`,
`SSet.coreHomEquiv` (Kerodon, Prop. 4.4.3.17, tag 01D8); and `C.core` is the greatest Kan complex contained in
`C`, `SSet.isGreatest_core` (Kerodon, Cor. 4.4.3.18, tag 01D9). The targets below are the remaining statements
of Kerodon §4.4.3.

**8.3.1.** Prove that the core is pulled back from the homotopy category (Kerodon, Rem. 4.4.3.2, tag 01D1). For a
quasicategory `C` with unit `η : C ⟶ nerve (C.HomotopyCategory)`, the subcomplex `C.core` is the preimage under
`η` of `(nerve (C.HomotopyCategory)).core`; with `CategoryTheory.Core.nerveIso` this is a pullback square with
corners `C.core`, `C`, `nerve (Core (C.HomotopyCategory))`, `nerve (C.HomotopyCategory)`. The route:
`SSet.mem_core_iff`, `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk` and
`CategoryTheory.nerve.mem_core_iff`.

*Needs:* Tau Ceti `Quasicategory/Core.lean`, `Quasicategory/HomotopyCategory.lean`; Mathlib
`CategoryTheory.nerveAdjunction`, `SSet.Subcomplex.preimage`.

**8.3.2.** Prove that the Duskin nerve commutes with cores (Kerodon, Ex. 4.4.3.4, tag 02BX). For a
(2,1)-category `B`, the map `N^D(B^≃) ⟶ N^D(B)` induced by the inclusion of the core (§8.0.2) is a monomorphism
with image `(N^D(B)).core`, so `N^D(B^≃) ≅ (N^D(B)).core`. The route: by §8.0.3 a simplex of `N^D(B)` is in the
image if and only if all of its 1-morphisms `f_{ji}` are isomorphisms in the sense of §8.0.1, and by §8.0.7
this says that all of its edges satisfy `SSet.Edge.IsEquivalence`.

*Needs:* §8.0.2, §8.0.3, §8.0.6, §8.0.7; Tau Ceti `SSet.mem_core_iff`.

**8.3.3.** Prove the comparison of fibrations over a Kan complex (Kerodon, Cor. 4.4.3.8, tag 01NV;
Cor. 4.4.3.10, tag 01NW; HTT, Lemma 2.1.3.3, p. 66; Cisinski, Prop. 3.5.5). Let `q : C ⟶ D` be a map of
simplicial sets with `D` a Kan complex. The following are equivalent: (1) `q` is a Kan fibration; (2) `q` is a
left fibration; (3) `q` is a right fibration; (4) `q` is a conservative isofibration. In particular an
isofibration between Kan complexes is a Kan fibration. The route: (1) ⇒ (2), (3) hold for every `D` (Part
InfinityCategoryFoundations §6.1, tag 014L); (2) ⇒ (1) and (3) ⇒ (1) are
`SSet.LeftFibration.fibration_of_kanComplex` and `SSet.RightFibration.fibration_of_kanComplex`; (2) ⇒ (4) and
(3) ⇒ (4) are §8.1.2 and §8.2.5; for (4) ⇒ (1), every edge of `D` is an isomorphism, so by conservativity
`C.core = ⊤` and `D.core = ⊤`, and `q` is identified with `core.map q`, a Kan fibration by
`SSet.CategoricalFibration.fibration_core_map`.

*Needs:* §8.1.2, §8.2.4, §8.2.5; Tau Ceti `Quasicategory/RightFibration/KanComplex.lean`,
`Quasicategory/CategoricalFibration/Core.lean`, `SSet.core_eq_top_iff`; Part InfinityCategoryFoundations §6.1
(tag 014L).

**8.3.4.** Prove the comparison of covering maps over a Kan complex (Kerodon, Cor. 4.4.3.9, tag 0237). Let
`q : C ⟶ D` be a map of simplicial sets with `D` a Kan complex. The following are equivalent: (1) `q` is a
covering map (unique lifting against all horn inclusions `Λ[n, i] ⟶ Δ[n]`, `n > 0`; Part
InfinityCategoryFoundations §1.4, tag 021A); (2) `q` is a left covering map (unique lifting for `0 ≤ i < n`);
(3) `q` is a right covering map (unique lifting for `0 < i ≤ n`; Part InfinityCategoryFoundations §6.3,
tag 022N). The route: a covering map is a left covering map and a Kan fibration, and conversely (Part
InfinityCategoryFoundations §6.3, tag 0230); a left covering map is a left fibration, hence a Kan fibration
over the Kan complex `D` by §8.3.3; dually on the right.

*Needs:* §8.3.3; §1.1 (tag 021A), §6.3 (tag 022N, tag 0230).

**8.3.5.** Prove that the core of a replete subcategory is a summand (Kerodon, Cor. 4.4.3.13, tag 04Q5). Let `C`
be a quasicategory and `C₀` a replete subcategory (§8.1.6). Then the image of `core.map C₀.ι : C₀^≃ ⟶ C^≃` has
a complement in the lattice `(C.core : SSet).Subcomplex`: `C₀^≃` is a union of connected components of `C^≃`.
The route: `C₀.ι` is an isofibration, so `core.map C₀.ι` is a Kan fibration by
`SSet.CategoricalFibration.fibration_core_map`; it is a monomorphism, and a monomorphism which is a Kan
fibration is the inclusion of a summand (Part InfinityCategoryFoundations §1.1, tag 01GE).

*Needs:* §8.1.6; Tau Ceti `SSet.core.map`, `Quasicategory/CategoricalFibration/Core.lean`; Part
InfinityCategoryFoundations §1.1 (tag 01GE).

**8.3.6.** Prove that isomorphisms are the edges that factor through a Kan complex (Kerodon, Cor. 4.4.3.14,
tag 01D6). Let `u : X ⟶ Y` be an edge of a quasicategory `C`. The following are equivalent: (1) `u` is an
isomorphism; (2) there are a Kan complex `E`, an edge `ū` of `E` and a map `F : E ⟶ C` with `F ū = u`;
(3) the same with `E` a contractible Kan complex; (4) `u` extends along `SSet.coherentIso.edgeInclusion` to a
map `SSet.coherentIso ⟶ C` from the nerve of the walking isomorphism. The route: (1) ⇔ (4) is
`SSet.exists_extension_coherentIso_iff`; (4) ⇒ (3) because `coherentIso` is the nerve of a groupoid, hence a
Kan complex (`CategoryTheory.nerve.kanComplex_iff`), and is contractible
(`SSet.coherentIso.rlp_monomorphisms_of_isTerminal`); (3) ⇒ (2) is trivial; (2) ⇒ (1) is
`SSet.Edge.isEquivalence_of_kanComplex` and `SSet.Edge.IsEquivalence.map`.

*Needs:* Tau Ceti `Quasicategory/CoherentIso.lean`, `SimplicialSet/CoherentIso.lean`,
`SimplicialSet/Nerve/Groupoid.lean`, `Quasicategory/Core.lean`; Mathlib `SSet.coherentIso`.

**8.3.7.** Prove the characterization of isomorphic objects (Kerodon, Cor. 4.4.3.15, tag 01H3). Let `X` and `Y`
be vertices of a quasicategory `C`. The following are equivalent: (1) there is an isomorphism `X ⟶ Y` in `C`;
(2) there are a connected Kan complex `E`, vertices `X̄`, `Ȳ` of `E` and a map `f : E ⟶ C` with `f X̄ = X` and
`f Ȳ = Y`; (3) the same with `E` a contractible Kan complex. The route: (1) ⇒ (3) by §8.3.6; (3) ⇒ (2)
because contractible Kan complexes are connected (`SSet.IsWeaklyContractible.isConnected`); (2) ⇒ (1) because
two vertices in the same component of a Kan complex are joined by an edge
(`SSet.π₀.mk_eq_mk_iff_nonempty_edge`), whose image is an isomorphism.

*Needs:* §8.3.6; Tau Ceti `SSet.π₀.mk_eq_mk_iff_nonempty_edge` (`Quasicategory/Core.lean`),
`SimplicialSet/WeaklyContractible.lean`.

**8.3.8.** Construct the bijection between `π₀(C^≃)` and the isomorphism classes of objects (Kerodon,
Notation 4.4.3.16, tag 01D7). For a quasicategory `C`, the map sending a vertex of `C.core` to the class of its
image in `C.HomotopyCategory` induces a bijection `SSet.π₀ (C.core) ≃ Quotient (isIsomorphicSetoid
C.HomotopyCategory)`. API: two vertices `x`, `y` of `C` have the same class in `π₀ (C.core)` if and only if
there is an isomorphism `x ⟶ y` in `C`; the bijection is natural in `C`; `π₀ ((Δ[n]).core) ≃ Fin (n + 1)` is
`SSet.stdSimplex.π₀CoreEquiv`. The route: `SSet.π₀.mk_eq_mk_iff_nonempty_edge` in the Kan complex `C.core`,
`SSet.Edge.edge_mem_core_iff`, and `SSet.HomotopyCategory.nonempty_iso_mk_iff`.

*Needs:* Tau Ceti `Quasicategory/Core.lean`, `Quasicategory/OuterHorn/Basic.lean`,
`SSet.HomotopyCategory.nonempty_iso_mk_iff` (`Quasicategory/HomotopyCategory.lean`); Mathlib `SSet.π₀`,
`CategoryTheory.isIsomorphicSetoid`.

**8.3.9.** Prove that isofibrations are stable under pullback (Kerodon, Cor. 4.4.3.19, tag 01H4). Let

    C' --F--> C
    |q'       |q
    D' --F'-> D

be a pullback square of simplicial sets in which `D` and `D'` are quasicategories and `q` is an isofibration.
Then: (1) `C'` is a quasicategory; (2) the square of cores with corners `C'^≃`, `C^≃`, `D'^≃`, `D^≃` is a
pullback square and a homotopy pullback square of Kan complexes; (3) an edge `u` of `C'` is an isomorphism if
and only if `F u` is an isomorphism of `C` and `q' u` is an isomorphism of `D'`; (4) `q'` is an isofibration.
The route: `q'` is an inner fibration (`SSet.InnerFibration.of_isPullback`), which gives (1). The fiber product
`E = C^≃ ×_{D^≃} D'^≃`, a subcomplex of `C'`, maps to the Kan complex `D'^≃` by a pullback of the Kan fibration
`core.map q` (`SSet.CategoricalFibration.fibration_core_map`), so `E` is a Kan complex and `E ≤ C'.core` by
`SSet.le_core_of_kanComplex`; the reverse inclusion is functoriality of the core. A pullback square with a Kan
fibration as one leg is a homotopy pullback square (Part InfinityCategoryFoundations §2.1, tag 010U). (3)
restates (2) on edges. For (4), lift an isomorphism `F' e` of `D` to an isomorphism of `C` with the prescribed
endpoint and use (3).

*Needs:* §8.1.2; Tau Ceti `SSet.InnerFibration.of_isPullback` (`Quasicategory/InnerFibration.lean`),
`SSet.le_core_of_kanComplex`, `SSet.image_core_le` (`Quasicategory/Core.lean`),
`Quasicategory/CategoricalFibration/Core.lean`; Part InfinityCategoryFoundations §2.1 (tag 010U).

**8.3.10.** Prove that the fibers of an isofibration detect isomorphisms (Kerodon, Cor. 4.4.3.20, tag 01H6). Let
`q : C ⟶ D` be an isofibration of ∞-categories and `d` a vertex of `D`. Then the inclusion
`(SSet.fiber q d).ι : C_d ⟶ C` is conservative, and `(C_d).core` is the preimage of `C.core` in `C_d`, that is
the fiber of `core.map q` over `d`. The route: §8.3.9 for the pullback of `q` along `d : Δ[0] ⟶ D`
(`SSet.fiber.isPullback`), where every edge of `Δ[0]` is an isomorphism.

*Needs:* §8.2.4, §8.3.9; Tau Ceti `SSet.fiber`, `SSet.fiber.isPullback` (`SimplicialSet/Fiber.lean`).

**8.3.11.** Prove that isofibrations induce isofibrations on slices (Kerodon, Cor. 4.4.3.21, tag 069C; HTT,
Lemma 5.4.5.3, p. 436). Let `U : C ⟶ D` be an isofibration of ∞-categories and `f : K ⟶ C` a diagram. Then the
induced maps `C_{/f} ⟶ D_{/(f ≫ U)}` and `C_{f/} ⟶ D_{(f ≫ U)/}` are isofibrations. The route: the first map
factors as `C_{/f} ⟶ C ×_D D_{/(f ≫ U)} ⟶ D_{/(f ≫ U)}`; the first factor is a right fibration (the relative
slice map of the inner fibration `U` for `∅ ⟶ K`, Part InfinityCategoryFoundations §7.6, tag 01BZ) with target
a quasicategory, hence an isofibration by §8.1.2; the second is a pullback of `U`, an isofibration by §8.3.9;
isofibrations compose (`SSet.CategoricalFibration.comp`). The coslice statement follows by §8.1.4.

*Needs:* §8.1.2, §8.1.4, §8.3.9; Tau Ceti `SSet.slice.map`, `SSet.slice.restrictionMap`
(`Quasicategory/Slice.lean`); Part InfinityCategoryFoundations §7.6 (tag 01BZ).

**8.3.12.** Prove that the fibers of a conservative isofibration are Kan complexes (Kerodon, Cor. 4.4.3.22,
tag 04HW). Let `q : C ⟶ D` be a conservative isofibration of ∞-categories. Then for every vertex `d` of `D` the
fiber `SSet.fiber q d` is a Kan complex. The route: the fiber is a quasicategory (`SSet.fiber.quasicategory`);
an edge of the fiber maps to a degenerate edge of `D`, so it is an isomorphism of `C` by conservativity and an
isomorphism of the fiber by §8.3.10; conclude by §8.2.1.

*Needs:* §8.2.1, §8.2.4, §8.3.10; Tau Ceti `SSet.fiber.quasicategory` (`SimplicialSet/Fiber.lean`).

**8.3.13.** Prove that the core commutes with exponentiation by a Kan complex (Kerodon, Prop. 4.4.3.23,
tag 01DA; Rem. 4.4.3.24, tag 01DB). Let `C` be a quasicategory and `X` a simplicial set. The map
`(ihom X).map C.core.ι : Fun(X, C^≃) ⟶ Fun(X, C)` is a monomorphism whose range is contained in
`(Fun(X, C)).core`; if `X` is a Kan complex the range is equal to `(Fun(X, C)).core`, so
`Fun(X, C^≃) ≅ Fun(X, C)^≃`. On vertices the equality is `SSet.coreHomEquiv`. The route: `Fun(X, C^≃)` is a Kan
complex (Part InfinityCategoryFoundations §1.1, tag 00TN), so its image lies in the core by
`SSet.range_le_core_of_kanComplex`. Conversely let `σ : Y ⟶ Fun(X, C)^≃` correspond to `G : X × Y ⟶ C`; an edge
`(a, b)` of `X × Y` factors in `X × Y` as a composite of `(a, id)` and `(id, b)`; `G (a, id)` is an isomorphism
because `G` restricted to `X × {y}` is a map from a Kan complex, and `G (id, b)` is an isomorphism because it
is a component of the image of `b` under `σ`, an isomorphism of `Fun(X, C)`; isomorphisms compose
(`SSet.Edge.CompStruct.isEquivalence₀₂`), so `G` factors through `C.core`.

*Needs:* Tau Ceti `SSet.coreHomEquiv`, `SSet.range_le_core_of_kanComplex`, `SSet.range_le_core_iff`
(`Quasicategory/Core.lean`), `SSet.evalAt`; Mathlib `MonoidalClosed` structure on `SSet`
(`CategoryTheory.ihom`); §1.1 (tag 00TN).

### 8.4 Natural isomorphisms

Tau Ceti supplies the pointwise criterion (Kerodon, Thm 4.4.4.4, tag 01DK): for an ∞-category `C`, a simplicial
set `X` and an edge `u` of `Fun(X, C)`, `u` is an isomorphism if and only if its image under every evaluation
`SSet.evalAt` at a vertex of `X` is an isomorphism of `C`
(`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`). The prism filtration used in its proof
(Kerodon, Lemma 4.4.4.7, tag 01DN) is Mathlib's regular pairing of `SSet.prodStdSimplex`.

**8.4.1.** Define natural transformations and natural isomorphisms of diagrams in an ∞-category (Kerodon,
Def. 4.4.4.1, tag 01DG). For an ∞-category `C`, a simplicial set `X` and diagrams `f, f' : X ⟶ C`, a natural
transformation from `f` to `f'` is an edge of `Fun(X, C) = (ihom X).obj C` from the vertex of `f` to the vertex
of `f'`, that is a `SSet.Edge`; it is a natural isomorphism if it satisfies `SSet.Edge.IsEquivalence`; `f` and
`f'` are naturally isomorphic if a natural isomorphism exists. No wrapper structure is introduced. API: natural
transformations from `f` to `f'` are the homotopies `SSet.Homotopy f f'`, through `SSet.Homotopy.ihomEdgeEquiv`
(Kerodon, Rem. 4.4.4.2, tag 01DH); for `C = nerve D` they are the families `u_x : f(x) ⟶ f'(x)` compatible
with the edges of `X`, and for `X = nerve E` the natural transformations of functors `E ⥤ D`, natural
isomorphisms corresponding to natural isomorphisms (Kerodon, Ex. 4.4.4.3, tag 01DJ); "naturally isomorphic" is
an equivalence relation on maps `X ⟶ C`, stable under precomposition with maps `X' ⟶ X` and postcomposition
with functors `C ⟶ C'`; it is the relation "equal in `π₀ (Fun(X, C))^≃`"; a natural isomorphism between functors
`F, G : C ⟶ D` of ∞-categories restricts to a homotopy between `core.map F` and `core.map G` (Kerodon,
Rem. 4.4.4.5, tag 01DL).

*Needs:* `SSet.Edge`, `SSet.Edge.IsEquivalence`, `SSet.Homotopy.ihomEdgeEquiv`, `SSet.core`, `SSet.core.map`,
`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`; Mathlib's `Quasicategory ((ihom X).obj C)`.

**8.4.2.** Prove that the cores of functor ∞-categories carry colimits to limits (Kerodon, Cor. 4.4.4.6,
tag 01DM). For an ∞-category `C`, the functor `X ↦ Fun(X, C)^≃` from `SSetᵒᵖ` to simplicial sets preserves
limits: for a colimit cocone `X_j ⟶ X` in `SSet`, `Fun(X, C)^≃` is the limit of the Kan complexes
`Fun(X_j, C)^≃`. The route: `Fun(−, C)` carries colimits to limits; a simplex of `Fun(X, C)` belongs to the core
if and only if all its edges are isomorphisms, which by the pointwise criterion is tested at the vertices of
`X`, and every vertex of a colimit comes from some `X_j`.

*Needs:* §8.4.1; `SSet.core`, `SSet.mem_core_iff`.

**8.4.3.** Prove the relative pointwise criterion (Kerodon, Prop. 4.4.4.9, tag 023A; Lemma 4.4.4.8,
tag 01DP). Let `q : X ⟶ S` be an inner fibration of simplicial sets and `F : B ⟶ S` a morphism, so that
`Fun_{/S}(B, X) = SSet.ihomOver q F` is an ∞-category. An edge `u : G → G'` of `Fun_{/S}(B, X)` is an isomorphism
if and only if for every vertex `b` of `B` the edge `u_b : G(b) → G'(b)` is an isomorphism of the ∞-category
`SSet.fiber q (F b)`. The lemma, a clause: for an inner fibration `r : Y ⟶ S`, a morphism `F : B ⟶ S`, a
subcomplex `A ⊆ B` and `n ≥ 2`, a lifting problem of `(A ⊗ Δ[n]) ∪ (B ⊗ Λ[n, 0]) ⊆ B ⊗ Δ[n]` against `r` whose
bottom map is `F` composed with the projection has a solution, provided that for every vertex `b` of `B` not in
`A` the edge `{b} ⊗ Δ[{0, 1}]` is sent to an isomorphism of the fiber `Y_{F(b)}`. The route is Kerodon's: for the
lemma, cell induction reduces to `B = Δ[m]`, `A = ∂Δ[m]`, and base change to `Δ[m]` makes `Y` an ∞-category;
the prism filtration presents the inclusion as a composite of pushouts of inner horns, filled by `r`, and of
horns Λ[q, 0] whose initial edge is the given isomorphism, filled by `SSet.InnerFibration.hasLift_horn_zero`
(isomorphisms of a fiber are isomorphisms of the total ∞-category). The proposition follows from the lemma and
`SSet.Edge.isEquivalence_iff_hornFilling_zero` in `Fun_{/S}(B, X)`; the converse direction is functoriality of
evaluation. Tau Ceti's `SSet.exists_lift_ihomOver_pre_horn_zero` treats the case of a base map constant in the
other direction and is not this statement.

*Needs:* §8.2 (tags 019F, 01H0); `SSet.ihomOver`, `SSet.ihomOver.quasicategory`, `SSet.fiber.quasicategory`,
`SSet.InnerFibration.hasLift_horn_zero`, `SSet.Edge.isEquivalence_iff_hornFilling_zero`,
`SSet.relativeCellComplexOfMono`.

### 8.5 Exponentiation for isofibrations

Tau Ceti supplies `SSet.categoricalFibration_pre_app` (Kerodon, Cor. 4.4.5.3, tag 01F3: for an ∞-category `C`
and a monomorphism `A ⟶ B`, `Fun(B, C) ⟶ Fun(A, C)` is an isofibration) and `SSet.isom.rlp_evalAt` (Kerodon,
Cor. 4.4.5.10, tag 02BY: both evaluations `Isom(C) ⟶ C` are trivial Kan fibrations, where `Isom(C)` is
`SSet.isom C`). Everything in this section is proved with the material of §8.1–§8.4 only; the form for
isofibrations of arbitrary simplicial sets (Kerodon, Rem. 4.4.5.2, tag 01F2) is Part InfinityCategoryFoundations
§9.5 (tag 01G3). The cylinder is written `Δ[1] × B` as in Kerodon; in the library it is `B ⊗ Δ[1]`.

**8.5.1.** Prove the isomorphism extension property for inner fibrations (Kerodon, Prop. 4.4.5.8, tag 01NX).
Let `F : C ⟶ D` be an inner fibration of ∞-categories, `B` a simplicial set and `A ⊆ B` a subcomplex containing
every vertex of `B`. Let `h₀ : (Δ[1] × A) ∪ ({1} × B) ⟶ C` and `h̄ : Δ[1] × B ⟶ D` be compatible maps such that
for every simplex `τ : Δ[n] ⟶ B` not contained in `A`, with last vertex `b = τ(n)`, the edge `h₀|_{Δ[1] × {b}}` is
an isomorphism of `C`. Then `h₀` extends to `h : Δ[1] × B ⟶ C` with `h ≫ F = h̄`. The route is Kerodon's: cell
induction reduces to `B = Δ[n]`, `A = ∂Δ[n]`, `n ≥ 1`; the prism filtration of `Δ[1] × Δ[n]` (Part
InfinityCategoryFoundations §1.1, tag 00TH) presents the inclusion as a composite of pushouts of inner horns
followed by one pushout of the horn Λ[n+1, n+1] whose last edge is `Δ[1] × {n}`, filled by §8.2.7.

*Needs:* §8.2.7; §1.1 (tag 00TH); `SSet.relativeCellComplexOfMono`.

**8.5.2.** Prove the isomorphism extension property for isofibrations (Kerodon, Cor. 4.4.5.9, tag 01NY). Let
`F : C ⟶ D` be an isofibration of ∞-categories, `A ⊆ B` any subcomplex, and `h₀`, `h̄` as in §8.5.1, such that
`h₀|_{Δ[1] × {a}}` is an isomorphism of `C` for every vertex `a` of `A` and `h̄|_{Δ[1] × {b}}` is an isomorphism of
`D` for every vertex `b` of `B`. Then `h₀` extends to `h : Δ[1] × B ⟶ C` over `h̄` such that `h|_{Δ[1] × {b}}` is an
isomorphism of `C` for every vertex `b`; such an `h` is an isomorphism of `Fun(B, C)` by the pointwise
criterion. The route: lift the isomorphisms `h̄|_{Δ[1] × {b}}` for the vertices `b` not in `A`, with prescribed
target `h₀(1, b)` (§8.1.4), which enlarges `A` to a subcomplex containing all vertices; then §8.5.1.

*Needs:* §8.1.4, §8.5.1.

**8.5.3.** Prove exponentiation for isofibrations of ∞-categories (Kerodon, Prop. 4.4.5.1, tag 01F1;
Cor. 4.4.5.6, tag 01H7). Let `F : C ⟶ D` be an isofibration of ∞-categories and
`i : A ⟶ B` a monomorphism of simplicial sets. Then the map
`Fun(B, C) ⟶ Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an isofibration of ∞-categories; in particular
`Fun(B, C) ⟶ Fun(B, D)` is an isofibration for every simplicial set `B`. The route: the map is an inner
fibration between ∞-categories (`SSet.innerFibration_pullbackObjObjπ`, `SSet.quasicategory_of_innerFibration`);
by §8.1.4 it remains to lift an isomorphism of the target with prescribed target vertex, which is a lifting
problem as in §8.5.2, whose hypotheses hold because the projections of the fiber product preserve isomorphisms
and by the pointwise criterion in `Fun(A, C)` and `Fun(B, D)`; the lift is an isomorphism of `Fun(B, C)`.

*Needs:* §8.1.4, §8.5.2; `SSet.innerFibration_pullbackObjObjπ`, `SSet.quasicategory_of_innerFibration`,
`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`.

**8.5.4.** Prove that exponentiation of isofibrations induces Kan fibrations on cores (Kerodon, Cor. 4.4.5.4,
tag 01F4; Cor. 4.4.5.7, tag 02QZ). Let `F : C ⟶ D` be an isofibration of ∞-categories and `i : A ⟶ B` a
monomorphism. Then `Fun(B, C)^≃ ⟶ Fun(A, C)^≃ ×_{Fun(A, D)^≃} Fun(B, D)^≃` is a Kan fibration between Kan
complexes; in particular `Fun(B, C)^≃ ⟶ Fun(A, C)^≃` and `Fun(B, C)^≃ ⟶ Fun(B, D)^≃` are Kan fibrations. The
route: §8.5.3, `SSet.CategoricalFibration.fibration_core_map` (Kerodon, Prop. 4.4.3.7, tag 01EZ) and the
identification of the core of a fiber product along an isofibration with the fiber product of the cores (§8.3.9).

*Needs:* §8.5.3, §8.3.9; `SSet.CategoricalFibration.fibration_core_map`.

**8.5.5.** Prove that `Isom(C) ⟶ C × C` is an isofibration (Kerodon, Cor. 4.4.5.5, tag 02QY). For an
∞-category `C`, the restriction `SSet.isom C ⟶ Fun(∂Δ[1], C) ≅ C × C` is an isofibration of ∞-categories. The
route: `Fun(Δ[1], C) ⟶ Fun(∂Δ[1], C)` is an isofibration (`SSet.categoricalFibration_pre_app`) and `Isom(C)` is
a replete full subcategory of `Fun(Δ[1], C)` (the pointwise criterion and two out of three for isomorphisms), so
§8.1.6 and composition apply.

*Needs:* §8.1.6; `SSet.isom`, `SSet.categoricalFibration_pre_app`, `SSet.CategoricalFibration.comp`.

**8.5.6.** Prove the characterization of isofibrations by the path object of isomorphisms (relative form of
Kerodon, Cor. 4.4.5.10, tag 02BY). Let `F : C ⟶ D` be an inner fibration of ∞-categories. Then `F` is an
isofibration if and only if the map `Isom(C) ⟶ C ×_D Isom(D)` induced by evaluation at the vertex 1 and by `F`
is a trivial Kan fibration, if and only if the same holds for evaluation at the vertex 0. The route: a lifting
problem of `∂Δ[n] ⊆ Δ[n]` against this map is a lifting problem of §8.5.2 for `A = ∂Δ[n] ⊆ B = Δ[n]`, the
conditions on isomorphisms being the membership in `Isom`; conversely surjectivity on vertices is the lifting
of isomorphisms with prescribed target (§8.1.4). The two evaluations are exchanged by passage to opposites.

*Needs:* §8.1.4, §8.5.2; `SSet.isom`, `SSet.mem_isom_obj_zero_iff`.

**8.5.7.** Prove exponentiation for inner fibrations along subcomplexes containing all vertices (Kerodon,
Variant 4.4.5.11, tag 01NZ). Let `F : C ⟶ D` be an inner fibration of ∞-categories and `A ⊆ B` a subcomplex
containing every vertex of `B`. Then `Fun(B, C) ⟶ Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an isofibration of
∞-categories. The route: as §8.5.3, with §8.5.1 in place of §8.5.2.

*Needs:* §8.1.4, §8.5.1; `SSet.innerFibration_pullbackObjObjπ`.

**8.5.8.** Prove that restriction of relative functor ∞-categories is an isofibration (Kerodon,
Cor. 4.4.5.12, tag 069D). Let `F : C ⟶ D` be an inner fibration of ∞-categories, `B ⟶ D` a morphism of
simplicial sets and `A ⊆ B` a subcomplex. Then `SSet.ihomOver.pre : Fun_{/D}(B, C) ⟶ Fun_{/D}(A, C)` is an
isofibration of ∞-categories. The route: let `V` be the discrete subcomplex of the vertices of `B` not in `A`;
the map factors through `Fun_{/D}(A ∪ V, C) ≅ Fun_{/D}(A, C) × ∏_{v ∈ V} C_v`, whose projection is an
isofibration because each fiber `C_v` is an ∞-category, and the first map is a base change of the map of §8.5.7
for `A ∪ V ⊆ B` along a functor of ∞-categories (§8.3.9).

*Needs:* §8.5.7, §8.3.9; `SSet.ihomOver`, `SSet.ihomOver.pre`, `SSet.ihomOver.quasicategory`,
`SSet.fiber.quasicategory`.

### Examples

- The horn `Λ[2, 0] ⟶ Δ[1]` with vertices `(0, 1, 0)` has a degenerate edge `0 → 2` and no filler: Joyal's
  condition for `Λ[n, 0]` concerns the edge `0 → 1`, which here is not an isomorphism.
- `nerveMap` of the inclusion of one object into the codiscrete groupoid on two objects is an inner fibration
  and not an isofibration (`not_categoricalFibration_nerveMap_functorOfFun_const`); `{0} ⟶ Δ[1]` is an
  isofibration (Kerodon, Ex. 4.4.1.6, tag 01GV), because Δ[1] has no nondegenerate isomorphism.
- `Δ[1] ⟶ Δ[0]` is an isofibration which is not conservative, hence not a Kan fibration (§8.3.3).
- For an ∞-category `C`, the map `C ⟶ N(hC)` is an isofibration and is conservative (Kerodon, Ex. 4.4.1.7,
  tag 056Z; Ex. 4.4.2.9, tag 019H).
- For `X = C = Δ[1]`, `Fun(Δ[1], (Δ[1])^≃)` has two vertices and `Fun(Δ[1], Δ[1])^≃` has three: the core does
  not commute with `Fun(X, −)` (Kerodon, Warning 4.4.3.25, tag 01DC), although it commutes with limits in `X`
  (§8.4.2).
- The nerve of a groupoid is a Kan complex; the Duskin nerve of a (2,1)-category is an ∞-category and that of a
  2-groupoid is a Kan complex (§8.0.6, §8.2.2).
- The natural transformation `Δ[1] ⊗ Δ[1] ⟶ Δ[1]`, `(i, j) ↦ max(i, j)`, from the identity to the constant
  functor at `1`, is not a natural isomorphism: its component at `0` is the nondegenerate edge.

### Dependencies

The layer uses Tau Ceti's `SSet.Edge.IsEquivalence`, `SSet.core`, the outer horn theorems
(`Quasicategory/OuterHorn/`), `SSet.CategoricalFibration` with its core and exponentiation lemmas, `SSet.isom`,
the coherent isomorphism, the right-fibration lemmas, `SSet.ihomOver`, fibers, slices and
`TauCeti.CategoryTheory.Bicategory.Truncation`; Mathlib's quasicategories, inner fibrations and their
pushout-products, bicategories, lax functors and `CategoryTheory.Core`. From this Part it uses Layer 1 (§1.1:
summands, the prism filtration, relative function complexes, covering maps), Layer 2 (§2.1: pullbacks along Kan
fibrations are homotopy pullbacks), Layer 5 (§5.1, §5.2: inner fibrations, subcategories, replete
subcategories), Layer 6 (§6.1, §6.3, §6.5) and Layer 7 (§7.6: slice projections). It does not use Layers 9
and 10; Layer 9 uses §8.1, §8.3 and §8.5.3–§8.5.6. The Duskin nerve of §8.0 is the one used throughout the
family.

## Layer 9: The Joyal model structure

This layer constructs the Joyal model structure on `SSet.{u}` as a term of `HomotopicalAlgebra.ModelCategory` and
identifies its classes with intrinsic notions. It first fixes the three definitions on which the homotopy theory
of ∞-categories rests: equivalences of ∞-categories, categorical equivalences of simplicial sets and
isofibrations of simplicial sets, each stated without reference to a model structure. It then introduces the
interval J (the nerve of the free-living isomorphism, `SSet.coherentIso`), the cylinder `J × −` and the class of
categorical anodyne extensions, and feeds them to the theorem of ModelCategoryTheory, Part CylinderModelStructures
§2.2.1. The one input that is not formal is Joyal's theorem that the maps with the right lifting property against
categorical anodyne extensions, over an ∞-category, are the isofibrations of ∞-categories; it is obtained from the
exponentiation of isofibrations and the Kan fibration of cores of Layer 8.

The resulting model structure has the monomorphisms as cofibrations, the categorical equivalences as weak
equivalences, the isofibrations of simplicial sets as fibrations and the ∞-categories as fibrant objects; it is
combinatorial, left proper and cartesian closed, and it is stable under passage to opposites. The layer ends
with the two comparisons: the Quillen adjunction with the canonical model structure on small categories given
by the homotopy category and the nerve, and the Kan–Quillen model structure as a left Bousfield localization.
Sources: Cisinski, §3.3, §3.5 and §3.6; HTT, §2.2.5 and §2.4.6 for the statements; the definitions are those of
Kerodon §4.5.1, §4.5.4 and §4.5.6. The theory of categorical equivalences, categorical pullback and pushout
squares and isofibrations that Kerodon develops from these definitions is Layer 10, which uses this layer.

### 9.1 Equivalences, categorical equivalences and isofibrations

The objects are the library's: an ∞-category is a simplicial set with `SSet.Quasicategory`, `Fun(X, C)` is the
internal hom `(ihom X).obj C` of `SSet`, an isomorphism of an ∞-category is an edge with `SSet.Edge.IsEquivalence`,
the core `C^≃` is `SSet.core C` (Part InfinityCategoryFoundations §8.3, tag 01D0) and `π₀` is `SSet.π₀`. Two
vertices of an ∞-category are isomorphic when an isomorphism joins them; for vertices f, g of `Fun(X, C)` this
means that f and g have the same class in `π₀(Fun(X, C)^≃)`.

**9.1.1.** Define homotopy inverses and equivalences of ∞-categories (Kerodon, Def. 4.5.1.10, tag 01DY). Let F : C
→ D be a functor of ∞-categories. A functor G : D → C is a homotopy inverse of F when G ∘ F is isomorphic to `id_C`
as an object of `Fun(C, C)` and F ∘ G is isomorphic to `id_D` as an object of `Fun(D, D)`. The functor F is an
equivalence of ∞-categories when it has a homotopy inverse; C and D are equivalent when there is an equivalence
from C to D. The notion is realized by `SSet.QCat.IsCategoricalEquivalence`, the equivalences of the strict
bicategory `SSet.QCat` whose hom-categories are the homotopy categories of the ∞-categories `Fun(C, D)`. API: an
isomorphism of simplicial sets between ∞-categories is an equivalence (Kerodon, Ex. 4.5.1.11, tag 01E0;
`SSet.QCat.IsCategoricalEquivalence.of_isIso`); a functor isomorphic in `Fun(C, D)` to an equivalence is an
equivalence (Kerodon, Rem. 4.5.1.15, tag 02R0; `SSet.QCat.IsCategoricalEquivalence.of_isEquivalence`); two out of
three (Kerodon, Rem. 4.5.1.18, tag 01E5; `SSet.QCat.IsCategoricalEquivalence.comp`, `.of_comp_left`,
`.of_comp_right`); an equivalence induces an equivalence of homotopy categories and preserves and detects
isomorphisms (Kerodon, Rem. 4.5.1.20, tag 01HB;
`SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`, `.isEquivalence_map_iff`); the nerve of a
functor between categories is an equivalence of ∞-categories exactly when the functor is an equivalence of
categories (Kerodon, Ex. 4.5.1.12, tag 01E1; `SSet.QCat.isCategoricalEquivalence_homMk_nerveMap_iff`). The
remaining theory of Kerodon §4.5.1 is Part InfinityCategoryFoundations §10.1.

*Needs:* `SSet.Quasicategory`, `SSet.QCat`, `SSet.QCat.bicategory`, `SSet.Edge.IsEquivalence`;
`SSet.QCat.IsCategoricalEquivalence` with the lemmas named above.

**9.1.2.** Prove the comparison of the forms of 9.1.1. For a functor F : C → D of ∞-categories, with
`f : (⟨C, _⟩ : SSet.QCat) ⟶ ⟨D, _⟩` the corresponding 1-morphism, the following are equivalent: (a)
`SSet.QCat.IsCategoricalEquivalence f`; (b) there is G : D → C together with an isomorphism from `id_C` to G ∘ F
in the ∞-category `Fun(C, C)` and an isomorphism from F ∘ G to `id_D` in `Fun(D, D)`; (c) there are G : D → C and
maps h : J × C → C and k : J × D → D, with J the interval of §9.2.1, such that h restricts to `id_C` on `{0} × C`
and to G ∘ F on `{1} × C`, and k restricts to F ∘ G on `{0} × D` and to `id_D` on `{1} × D`. The route: (a) ⇔ (b)
because an isomorphism of the homotopy category of an ∞-category is the class of an isomorphism
(`SSet.QCat.exists_isEquivalence_of_iso`, `SSet.QCat.nonempty_iso_of_isEquivalence`); (b) ⇔ (c) because an edge
of an ∞-category is an isomorphism exactly when it extends along `Δ[1] → J`
(`SSet.exists_extension_coherentIso_iff`), applied to `Fun(C, C)` and `Fun(D, D)`.

*Needs:* §9.1.1; `SSet.QCat.exists_isEquivalence_of_iso`, `SSet.QCat.nonempty_iso_of_isEquivalence`,
`SSet.exists_extension_coherentIso_iff`, `SSet.coherentIso`.

**9.1.3.** Define categorical equivalences of simplicial sets (Kerodon, Def. 4.5.4.1, tag 01E8; HTT: weak
categorical equivalence, the categorical equivalences of HTT being defined through simplicial categories). A
morphism f : X → Y of simplicial sets is a categorical equivalence when, for every ∞-category C in `SSet.{u}`,
precomposition with f induces a bijection `π₀(Fun(Y, C)^≃) → π₀(Fun(X, C)^≃)`. The class is a
`MorphismProperty SSet.{u}` named `SSet.categoricalEquivalences`. API, each immediate from the definition: every
isomorphism is a categorical equivalence (Kerodon, Ex. 4.5.4.2, tag 01E9); two out of three (Kerodon,
Rem. 4.5.4.5, tag 01ED); stability under retracts (Kerodon, Rem. 4.5.4.6, tag 02R1); for a categorical
equivalence f and any simplicial set K the map f × K is a categorical equivalence, through the isomorphism
`Fun(Y × K, C) ≅ Fun(Y, Fun(K, C))` and the fact that `Fun(K, C)` is an ∞-category (Kerodon, Rem. 4.5.4.7,
tag 01EE; HTT, Cor. 2.2.5.4, p. 92); every categorical equivalence is a weak homotopy equivalence
(`SSet.IsWeakHomotopyEquivalence`), because a Kan complex K is an ∞-category with `Fun(X, K)^≃ = Fun(X, K)`
(Kerodon, Rem. 4.5.4.4, tag 01EB). The homotopy equivalence form `Fun(Y, C)^≃ → Fun(X, C)^≃` of the definition
is §9.5.5.

*Needs:* `SSet.Quasicategory`, `SSet.core`, `SSet.core.map`, `SSet.π₀`, `SSet.mapπ₀`, `MonoidalClosed.pre`;
Mathlib's instance that `(ihom A).obj X` is a quasicategory when X is; `SSet.core_eq_top`;
`SSet.IsWeakHomotopyEquivalence`.

**9.1.4.** Prove that a functor F : C → D of ∞-categories is a categorical equivalence of simplicial sets
(§9.1.3) if and only if it is an equivalence of ∞-categories (§9.1.1) (Kerodon, Ex. 4.5.4.3, tag 01EA; Cisinski,
Cor. 3.6.6). The route: if G is a homotopy inverse, precomposition with G is inverse to precomposition with F on
`π₀(Fun(−, E)^≃)`, since precomposition `Fun(C, E) → Fun(C, E)` with two isomorphic functors C → C gives
isomorphic objects (`SSet.QCat.nonempty_iso_homMk_pre_app`). Conversely, surjectivity for E = C gives G : D → C
with G ∘ F isomorphic to `id_C`; then F ∘ G ∘ F is isomorphic to F, and injectivity for E = D gives that F ∘ G is
isomorphic to `id_D`.

*Needs:* §9.1.1, §9.1.3; `SSet.QCat.nonempty_iso_homMk_pre_app`.

**9.1.5.** Define isofibrations of simplicial sets (Kerodon, Def. 4.5.6.5, tag 01FV; HTT: categorical fibration).
A morphism q : X → S of simplicial sets is an isofibration when it has the right lifting property against every
monomorphism of simplicial sets that is a categorical equivalence (§9.1.3). The class is the `MorphismProperty`
`SSet.isofibrations`, defined as `(MorphismProperty.monomorphisms SSet ⊓ SSet.categoricalEquivalences).rlp`. API,
formal consequences of the definition as a right lifting class: isomorphisms are isofibrations; isofibrations
are stable under retracts (Kerodon, Rem. 4.5.6.10, tag 01G0), under base change (Kerodon, Rem. 4.5.6.11,
tag 01G1), under composition (Kerodon, Rem. 4.5.6.13, tag 01G2) and under small products. For ∞-categories
Kerodon, Def. 4.4.1.4 (tag 01ES) gives a second meaning to the word, an inner fibration along which isomorphisms
lift; §9.4.4 proves that the two agree whenever S is an ∞-category (Kerodon, Rem. 4.5.6.6, tag 01FW). Tau Ceti's
`SSet.CategoricalFibration` is the condition of Def. 4.4.1.4 imposed on arbitrary maps with prescribed source; it
agrees with `SSet.isofibrations` over an ∞-category (§9.4.4) and is strictly weaker in general (Examples).

*Needs:* §9.1.3; `MorphismProperty.rlp`, `MorphismProperty.monomorphisms`.

### 9.2 The interval J and categorical anodyne extensions

For monomorphisms i : K → L and j : U → V of simplicial sets, i □ j denotes the pushout-product
`K × V ∪ L × U → L × V` (Mathlib: `Functor.PushoutObjObj` for the tensor bifunctor, `SSet.Subcomplex.unionProd`
for subcomplexes). The pushout-product is associative and symmetric up to isomorphism of arrows.

The interval of this layer is the nerve of the free-living isomorphism. Cisinski's Def. 3.3.3 uses instead the
simplicial set `Δ¹[f⁻¹]` obtained from Δ[1] by adjoining an inverse to its edge (which is not an ∞-category), and
introduces the nerve as the interval `J′` in his 4.1.6. The locators to Cisinski, Def. 3.3.3, Rem. 3.3.4,
Props 3.3.5, 3.3.6 and Rem. 3.3.8 below point to the statements of which §9.2.3–§9.2.7 are the analogues for the
nerve; the routes given here are complete for the nerve and use only that `{ε} → J` is anodyne and that maps
from `J` to an ∞-category land in its core. The layer does not assert that the two classes of categorical
anodyne extensions coincide; the model structure of §9.4.1 is the one of Cisinski, Def. 3.3.7 because both have
the monomorphisms as cofibrations and the ∞-categories as fibrant objects (§9.4.4).

**9.2.1.** Define the interval J (Cisinski, Def. 3.3.3 and the interval J′ of §4.1; Kerodon, Cor. 4.4.3.14,
tag 01D6 for its role). J is `SSet.coherentIso`, the nerve of the free-living isomorphism
`CategoryTheory.WalkingIso` (the codiscrete category on two objects), with vertices 0 = `SSet.coherentIso.x₀` and
1 = `SSet.coherentIso.x₁`, the edge `SSet.coherentIso.hom` from 0 to 1 and the map
`SSet.coherentIso.edgeInclusion : Δ[1] → J` classifying it. API: the two vertices are distinct, so
`∂J = {0} ⨿ {1} → J` is a monomorphism and J, with the projection `J → Δ[0]`, is an interval of `SSet` in the
sense of ModelCategoryTheory, Part CylinderModelStructures §1.1.4; J is a contractible Kan complex, that is
`J → Δ[0]` has the right lifting property against monomorphisms (`SSet.coherentIso.rlp_monomorphisms_of_isTerminal`);
the inclusions `{0} → J` and `{1} → J` are anodyne, being composites of a horn inclusion `Λ[1, i] → Δ[1]` with the
anodyne map `Δ[1] → J` (`SSet.coherentIso.anodyneExtensions_edgeInclusion`); the automorphism of J exchanging
0 and 1, and the isomorphism `Jᵒᵖ ≅ J` exchanging them, both induced by automorphisms of the codiscrete
category; an edge of an ∞-category C is an isomorphism if and only if it extends along `Δ[1] → J`
(`SSet.exists_extension_coherentIso_iff`), and every edge in the image of a map `J → X`, X any simplicial set,
is an isomorphism (`SSet.isEquivalence_of_extension_coherentIso`); every map from J to an ∞-category C factors
through `C^≃` (`SSet.coreHomEquiv`).

*Needs:* `SSet.coherentIso`, `CategoryTheory.WalkingIso`, and the Tau Ceti declarations named above
(`TauCeti/AlgebraicTopology/SimplicialSet/CoherentIso.lean`, `…/Quasicategory/CoherentIso.lean`,
`…/Quasicategory/Core.lean`); ModelCategoryTheory, Part CylinderModelStructures §1.1.4.

**9.2.2.** Prove that the functor `J × − : SSet ⥤ SSet`, with the natural maps `X ⨿ X → J × X` induced by the
two vertices and `J × X → X` the projection, is an exact cylinder for the weak factorization system
(monomorphisms, trivial Kan fibrations) of `SSet` (Cisinski, Ex. 2.4.10, Def. 3.3.7). The route: the instance of
ModelCategoryTheory, Part CylinderModelStructures §1.1.4 for the presheaf category `SSet` and the interval J of
§9.2.1. The standing data of that Part hold for `SSet`: it is locally presentable, the monomorphisms are the
saturation of the boundary inclusions `∂Δ[n] → Δ[n]` (ModelCategoryTheory, Part CylinderModelStructures §1.4.3;
Mathlib's `SSet.modelCategoryQuillen.I`), and every `∅ → X` is a monomorphism. API: the projection `J × X → X` is a
trivial Kan fibration (base change of `J → Δ[0]`); a J-homotopy between f, g : X → Y is a map h : J × X → Y
restricting to f on `{0} × X` and to g on `{1} × X` (ModelCategoryTheory, Part CylinderModelStructures §1.3.1).

*Needs:* §9.2.1; ModelCategoryTheory, Part CylinderModelStructures §1.1.1, §1.1.4, §1.3.1; Part
CylinderModelStructures §1.4.3.

**9.2.3.** Define the class of categorical anodyne extensions (Cisinski, Def. 3.3.3): the smallest class of
J-anodyne extensions, in the two-sided sense of ModelCategoryTheory, Part CylinderModelStructures §1.2.2,
that contains the inner horn inclusions `Λ[n, k] → Δ[n]`, n ≥ 2, 0 < k < n (`SSet.innerHornInclusions`). It exists
by ModelCategoryTheory, Part CylinderModelStructures §1.2.3 and is named `SSet.categoricalAnodyneExtensions`.
Unfolded: it is the smallest class An of monomorphisms that is of the form `Λ.rlp.llp` for a small set Λ,
contains the inner horn inclusions, contains `({ε} → J) □ i` for every monomorphism i and ε = 0, 1, and contains
`(∂J → J) □ i` for every i in An. The pair (`J × −`, categorical anodyne extensions) is a homotopical structure
on `SSet`; the maps with the right lifting property against all categorical anodyne extensions are its
J-fibrations and the simplicial sets X with `X → Δ[0]` such a map are its J-fibrant objects.

*Needs:* §9.2.2; `SSet.innerHornInclusions`; ModelCategoryTheory, Part CylinderModelStructures §1.2.2, §1.2.3.

**9.2.4.** Prove that the categorical anodyne extensions are the saturation (`rlp.llp`, equivalently the closure
under pushouts, transfinite compositions and retracts) of the set consisting of the inner horn inclusions
`Λ[n, k] → Δ[n]`, n ≥ 2, 0 < k < n, and the maps `({ε} → J) □ (∂Δ[n] → Δ[n])`, that is
`J × ∂Δ[n] ∪ {ε} × Δ[n] → J × Δ[n]`, for n ≥ 0 and ε = 0, 1 (Cisinski, Rem. 3.3.4). The route: let S be the
saturation of this set. For a fixed monomorphism a, the class of monomorphisms i with a □ i in S is saturated;
since monomorphisms are the saturation of the boundary inclusions, S contains `({ε} → J) □ i` for every
monomorphism i. For the last closure property it suffices to treat generators: `(∂J → J) □ (Λ[n, k] → Δ[n])` is
inner anodyne by Mathlib's `SSet.innerAnodyneExtensions_pushoutObjObjι`, hence in S, and
`(∂J → J) □ (({ε} → J) □ (∂Δ[n] → Δ[n])) ≅ ({ε} → J) □ ((∂J → J) □ (∂Δ[n] → Δ[n]))` is in S by the first step.
So S is a class of J-anodyne extensions containing the inner horns, and it is contained in every such class.
This replaces the generating set of ModelCategoryTheory, Part CylinderModelStructures §1.2.3 by an explicit
countable one, each of whose sources is a finite simplicial set, so the set has `HasSmallObjectArgument`.

*Needs:* §9.2.3; `SSet.innerAnodyneExtensions`, `SSet.innerAnodyneExtensions_pushoutObjObjι`,
`SSet.innerAnodyneExtensions_eq_llp_rlp`; ModelCategoryTheory, Part CylinderModelStructures §1.4.3, Part
WeakFactorizationSystems §1.1.1, §1.2.1 (generated classes and pushout-products).

**9.2.5.** Prove that for a categorical anodyne extension K → L and a monomorphism U → V the pushout-product
`K × V ∪ L × U → L × V` is a categorical anodyne extension (Cisinski, Prop. 3.3.5). The route: by saturation in
the first variable it suffices to treat the generators of §9.2.4; for inner horns this is
`SSet.innerAnodyneExtensions_pushoutObjObjι'`, and for `({ε} → J) □ (∂Δ[n] → Δ[n])` associativity of the
pushout-product reduces to the first step of §9.2.4.

*Needs:* §9.2.4; `SSet.innerAnodyneExtensions_pushoutObjObjι'`.

**9.2.6.** Prove the inclusions inner anodyne ⊆ categorical anodyne ⊆ anodyne: every map of
`SSet.innerAnodyneExtensions` is a categorical anodyne extension, and every categorical anodyne extension is in
`SSet.anodyneExtensions` (Cisinski, Prop. 3.3.6). The route: the first by §9.2.3; the second on the generators of
§9.2.4, where inner horn inclusions are anodyne (`SSet.innerAnodyneExtensions_le`) and
`({ε} → J) □ (∂Δ[n] → Δ[n])` is anodyne because `{ε} → J` is (§9.2.1) and anodyne maps are stable under
pushout-product with monomorphisms (`SSet.anodyneExtensions_pushoutObjObjι'`). Both inclusions are strict
(Examples).

*Needs:* §9.2.1, §9.2.4; `SSet.innerAnodyneExtensions_le`, `SSet.anodyneExtensions_pushoutObjObjι'`.

**9.2.7.** Prove the description of J-fibrations by function complexes (Cisinski, Rem. 3.3.8, with Cor. 3.2.8
for the inner part). A morphism p : X → Y of simplicial sets has the right lifting property against all
categorical anodyne extensions if and only if p is an inner fibration and, for ε = 0, 1, the map
`Fun(J, X) → X ×_Y Fun(J, Y)` induced by evaluation at ε and by p has the right lifting property against all
monomorphisms. In particular X is J-fibrant if and only if X is an ∞-category and the two evaluation maps
`Fun(J, X) → X` are trivial Kan fibrations. The route: §9.2.4 and the adjunction between pushout-products and
pullback-homs (Mathlib's `internalHomAdjunction₂.hasLiftingProperty_iff`).

*Needs:* §9.2.4; `SSet.InnerFibration`, `SSet.innerFibrations`; Mathlib's `Functor.PullbackObjObj` and
`internalHomAdjunction₂`.

### 9.3 Joyal's theorem on J-fibrations

This section identifies the J-fibrant objects and the J-fibrations between them, and computes J-homotopy classes
of maps into an ∞-category. These are the two facts that turn the output of the general existence theorem into
statements about ∞-categories.

**9.3.1.** Prove Joyal's theorem (Cisinski, Thm 3.5.11, Cor. 3.5.13 and the proof of Thm 3.6.1, with Rem. 3.3.17).
Let p : X → Y be a morphism of simplicial sets with Y an ∞-category. The following are equivalent: (a) p has the
right lifting property against every categorical anodyne extension (§9.2.3); (b) X is an ∞-category and p is an
isofibration of ∞-categories in the sense of Kerodon, Def. 4.4.1.4 (tag 01ES): an inner fibration such that every
isomorphism u : y → p(x) of Y lifts to an isomorphism of X with target x; (c) `SSet.CategoricalFibration p`: an
inner fibration such that every isomorphism u : p(x) → y of Y lifts to an isomorphism of X with source x. In
particular a simplicial set is J-fibrant if and only if it is an ∞-category. The route: (b) ⇔ (c) is the
invariance of isofibrations of ∞-categories under opposites (Part InfinityCategoryFoundations §8.1, tag 01EV).
(a) ⇒ (b): inner horn inclusions are categorical anodyne, so p is an inner fibration and X is an ∞-category; an
isomorphism u : y → p(x) extends to g : J → Y (§9.2.1), the inclusion `{1} → J` is the generator of §9.2.4 with
n = 0, a lift J → X of g through x exists, and its value on the edge of J is an isomorphism lifting u. (b) ⇒ (a):
by §9.2.4 and inner horn lifting it suffices to lift against `({ε} → J) □ (K → L)` for a monomorphism K → L, that
is, to lift `{ε} → J` against q : `Fun(L, X) → P`, where `P = Fun(K, X) ×_{Fun(K, Y)} Fun(L, Y)`. The map q is an
isofibration of ∞-categories (Part InfinityCategoryFoundations §8.5, tag 01F1), so the induced map of cores
`Fun(L, X)^≃ → P^≃` is a Kan fibration (Part InfinityCategoryFoundations §8.3, tag 01EZ;
`SSet.CategoricalFibration.fibration_core_map`). Every map J → P factors through `P^≃` and every vertex lies in the
core, so the lifting problem is one against the map of cores, and it has a solution because `{ε} → J` is anodyne.

*Needs:* §9.2.1, §9.2.4, §9.2.7; `SSet.CategoricalFibration`, `SSet.CategoricalFibration.fibration_core_map`,
`SSet.coreHomEquiv`, `SSet.mem_core_obj_zero`, `SSet.quasicategory_of_innerFibration`; Part
InfinityCategoryFoundations §8.1 (tags 01ES, 01EV), §8.3 (tag 01EZ), §8.5 (tag 01F1).

**9.3.2.** Prove the identification of J-homotopy classes (HTT, Prop. 2.2.5.7, p. 93; Cisinski, Rem. 3.6.5). Let X
be a simplicial set and C an ∞-category. For maps f, g : X → C the following are equivalent: there is a
J-homotopy from f to g (§9.2.2); f and g are isomorphic objects of `Fun(X, C)`; f and g have the same image in
`π₀(Fun(X, C)^≃)`. Hence J-homotopy is an equivalence relation on `Hom(X, C)` and the set `[X, C]` of J-homotopy
classes of ModelCategoryTheory, Part CylinderModelStructures §1.3.1 is `π₀(Fun(X, C)^≃)`, naturally in X and in
C. Consequently a morphism of simplicial sets induces bijections on J-homotopy classes of maps into every
J-fibrant object if and only if it is a categorical equivalence (§9.1.3), and a functor of ∞-categories is a
J-homotopy equivalence if and only if it is an equivalence of ∞-categories (§9.1.2). The route: a J-homotopy is
a map `J → Fun(X, C)` with endpoints f and g; apply `SSet.exists_extension_coherentIso_iff` to the ∞-category
`Fun(X, C)`, and `SSet.π₀.mk_eq_mk_iff_nonempty_edge` to the Kan complex `Fun(X, C)^≃`; then §9.3.1 for the
J-fibrant objects.

*Needs:* §9.1.2, §9.1.3, §9.2.2, §9.3.1; `SSet.exists_extension_coherentIso_iff`,
`SSet.π₀.mk_eq_mk_iff_nonempty_edge`, `SSet.core.quasicategory`, the Kan complex structure on the core (Part
InfinityCategoryFoundations §8.3, tag 01H1); ModelCategoryTheory, Part CylinderModelStructures §1.3.1.

### 9.4 The Joyal model structure

**9.4.1.** Construct the Joyal model structure (Cisinski, Def. 3.3.7, Thm 3.6.1; HTT, Thm 2.2.5.1, p. 89, the
clauses on the model structure): a term `SSet.joyalModelCategory : HomotopicalAlgebra.ModelCategory SSet.{u}` such
that (C) its cofibrations are the monomorphisms; (W) its weak equivalences are the categorical equivalences of
simplicial sets (§9.1.3); it is combinatorial, with the boundary inclusions `∂Δ[n] → Δ[n]` as generating
cofibrations; it is left proper, that is, the pushout of a categorical equivalence along a monomorphism is a
categorical equivalence (Kerodon, Rem. 4.5.5.13, tag 01HE). The term is not an instance: Mathlib's
`SSet.modelCategoryQuillen` supplies the instances of cofibrations and fibrations on `SSet`, and every statement
about the Joyal classes names `SSet.joyalModelCategory` explicitly. The route: apply ModelCategoryTheory, Part
CylinderModelStructures §2.2.1 and §2.2.2 to the homotopical structure of §9.2.3. They give the model structure
with cofibrations the monomorphisms and weak equivalences the maps inducing bijections on J-homotopy classes of
maps into J-fibrant objects, combinatorial and left proper; §9.3.2 identifies these weak equivalences with the
categorical equivalences. API: the model structure with these cofibrations and weak equivalences is unique;
its weak equivalences between ∞-categories are the equivalences of ∞-categories (§9.1.4); every object is
cofibrant; `J × X`, with the maps of §9.2.2, is a cylinder object of X; a small set of generating trivial
cofibrations exists, and none is named.

*Needs:* §9.1.3, §9.1.4, §9.2.2, §9.2.3, §9.3.2; `HomotopicalAlgebra.ModelCategory`; ModelCategoryTheory, Part
CylinderModelStructures §2.2.1, §2.2.2, Part ModelCategories §3.3.1 (left properness), §4.1.1 (combinatorial model
categories).

**9.4.2.** Prove that every categorical anodyne extension, and in particular every inner anodyne map, is a
monomorphism and a categorical equivalence (HTT, Lemma 2.2.5.2, p. 89; Kerodon, Cor. 4.5.4.14, tag 01EJ; Cisinski,
Prop. 3.3.6), and that a monomorphism whose codomain is an ∞-category is a categorical equivalence if and only
if it is a categorical anodyne extension. The route: ModelCategoryTheory, Part CylinderModelStructures §2.1.2
(anodyne extensions are weak equivalences) and §2.1.4 (a cofibration with fibrant codomain is a weak equivalence if
and only if it is anodyne), with §9.2.6 and §9.3.1. API: for every simplicial set X the small object argument for
`SSet.innerHornInclusions` gives an inner anodyne map X → C to an ∞-category, which is a fibrant replacement of X
in `SSet.joyalModelCategory`.

*Needs:* §9.2.6, §9.3.1, §9.4.1; `SSet.innerAnodyneExtensions`, Mathlib's `HasSmallObjectArgument` instance for
`SSet.innerHornInclusions`; ModelCategoryTheory, Part CylinderModelStructures §2.1.2, §2.1.4.

**9.4.3.** Prove the description of the fibrations and of the two weak factorization systems of
`SSet.joyalModelCategory`. (a) The fibrations are the isofibrations of simplicial sets (§9.1.5; HTT's categorical
fibrations). (b) The trivial fibrations are the trivial Kan fibrations, that is the maps with the right lifting
property against monomorphisms; equivalently, a morphism is a trivial Kan fibration if and only if it is an
isofibration and a categorical equivalence (Kerodon, Prop. 4.5.6.20, tag 01G7), and every trivial Kan fibration
is a categorical equivalence (Kerodon, Prop. 4.5.4.11, tag 01EG). (c) The trivial cofibrations are the
monomorphisms that are categorical equivalences. (d) Every morphism of simplicial sets factors as a monomorphism
that is a categorical equivalence followed by an isofibration, and as a monomorphism followed by a trivial Kan
fibration, functorially. The route: (a), (b) and (c) are the lifting characterizations of the classes of a
model category applied to §9.4.1 and §9.1.5; (d) is the factorization axiom together with ModelCategoryTheory,
Part ModelCategories §4.1.2. API: every isofibration of simplicial sets is an inner fibration, by §9.4.2; hence
its fibers are ∞-categories and its source is an ∞-category when its target is (Kerodon, Rem. 4.5.6.7,
tag 01FX).

*Needs:* §9.1.5, §9.4.1, §9.4.2; `SSet.quasicategory_of_innerFibration`; ModelCategoryTheory, Part ModelCategories
§4.1.2.

**9.4.4.** Prove the description of the fibrant objects and of the fibrations over an ∞-category (Cisinski,
Thm 3.6.1; HTT, Thm 2.4.6.1, p. 136 and Cor. 2.4.6.5, p. 137; Kerodon, Prop. 4.5.6.1, tag 01FR; Prop. 4.5.6.4,
tag 02R2). (a) A simplicial set is a fibrant object of `SSet.joyalModelCategory` if and only if it is an
∞-category. (b) Let p : X → Y be a morphism of simplicial sets with Y an ∞-category. Then p is an isofibration
of simplicial sets (§9.1.5) if and only if p is an inner fibration and every isomorphism u : p(x) → y of Y lifts
to an isomorphism of X with source x, that is `SSet.CategoricalFibration p`; equivalently, X is an ∞-category and
p is an isofibration of ∞-categories in the sense of Kerodon, Def. 4.4.1.4 (tag 01ES). (c) A monomorphism of
simplicial sets is a categorical equivalence if and only if it has the left lifting property against every
isofibration of ∞-categories. The route: by ModelCategoryTheory, Part CylinderModelStructures §2.2.1 the fibrant
objects are the J-fibrant objects and the fibrations between fibrant objects are the J-fibrations; conclude (a)
and (b) with §9.3.1 and §9.4.3 (a), noting that in (b) an isofibration of simplicial sets over an ∞-category has
an ∞-category as source (§9.4.3). Statement (c) is ModelCategoryTheory, Part CylinderModelStructures §2.1.4 (a
cofibration is a weak equivalence if and only if it lifts against fibrations with fibrant codomain). API: for an
∞-category C and a monomorphism A → B that is a categorical equivalence, every map A → C extends to B (Kerodon,
Lemma 4.5.6.2, tag 01FS).

*Needs:* §9.3.1, §9.4.1, §9.4.3; `SSet.CategoricalFibration`; ModelCategoryTheory, Part CylinderModelStructures
§2.1.4, §2.2.1.

**9.4.5.** Prove the axiomatic characterization of categorical equivalences (Cisinski, Prop. 3.6.2; Kerodon,
Rem. 4.5.4.17, tag 01EL). The class of categorical equivalences is the smallest class W of morphisms of
simplicial sets that has the two-out-of-three property, contains every inner anodyne map and contains every
trivial Kan fibration between ∞-categories. Moreover, for a commutative square with horizontal inner anodyne
maps X → C and Y → D to ∞-categories, vertical maps f : X → Y and F : C → D, the map f is a categorical
equivalence if and only if F is an equivalence of ∞-categories. The route: the second statement is two out of
three with §9.4.2 and §9.1.4; such squares exist by the small object argument. For the first, factor F as a
section of a trivial Kan fibration between ∞-categories followed by an isofibration q of ∞-categories, by the
factorization lemma of K. Brown for fibrant objects (Mathlib's `AlgebraicTopology/ModelCategory/BrownLemma.lean`;
Cisinski, proof of Prop. 2.2.7); then F is a categorical equivalence if and only if q is a trivial Kan
fibration (§9.4.3 (b)), and in that case f lies in W.

*Needs:* §9.1.4, §9.4.1, §9.4.2, §9.4.3, §9.4.4; Mathlib's Brown factorization
(`AlgebraicTopology/ModelCategory/BrownLemma.lean`).

### 9.5 Products, function complexes and opposites

**9.5.1.** Prove that categorical equivalences are stable under finite products (Cisinski, Cor. 3.6.3; HTT,
Cor. 2.2.5.4, p. 92): if f : X → Y and f′ : X′ → Y′ are categorical equivalences of simplicial sets, then so is
f × f′ : X × X′ → Y × Y′. The route: f × f′ is the composite of f × X′ and Y × f′, each a categorical equivalence
by the product clause of §9.1.3.

*Needs:* §9.1.3.

**9.5.2.** Prove the pushout-product property (Cisinski, Cor. 3.6.4, first assertion; Kerodon, Cor. 4.5.5.15, tag
01FL, for two monomorphisms): for monomorphisms i : K → L and j : U → V of simplicial sets the pushout-product `K ×
V ∪ L × U → L × V` is a monomorphism, and it is a categorical equivalence if i or j is. Hence
`SSet.joyalModelCategory`, with the cartesian product and the unit `Δ[0]`, is a cartesian closed monoidal model
category in the sense of ModelCategoryTheory, Part MonoidalModelCategories §2.1.1, and the product `SSet × SSet ⥤
SSet` is a left Quillen bifunctor. The route: if i is a categorical equivalence, `K × U → L × U` and `K × V → L ×
V` are categorical equivalences (§9.1.3); the first is a monomorphism, so its pushout `K × V → K × V ∪ L × U` is a
trivial cofibration (§9.4.3); conclude by two out of three. The unit `Δ[0]` is cofibrant, so the unit axiom holds
(Part MonoidalModelCategories §2.1.1).

*Needs:* §9.1.3, §9.4.1, §9.4.3; ModelCategoryTheory, Part MonoidalModelCategories §1.1.1, §2.1.1.

**9.5.3.** Prove the exponentiation of isofibrations of simplicial sets (Cisinski, Cor. 3.6.4, second assertion;
Kerodon, Prop. 4.5.6.14, tag 01G3; Prop. 4.5.6.18, tag 01G5). Let q : X → S be an isofibration of simplicial sets
and i : A → B a monomorphism. Then the restriction map `Fun(B, X) → Fun(A, X) ×_{Fun(A, S)} Fun(B, S)` is an
isofibration of simplicial sets, and it is a trivial Kan fibration if i or q is a categorical equivalence. The
route: adjunction between pushout-products and pullback-homs, with §9.5.2 and §9.4.3. API: `Fun(B, −)` preserves
isofibrations and trivial Kan fibrations, so `B × − ⊣ Fun(B, −)` is a Quillen adjunction of
`SSet.joyalModelCategory` with itself (Kerodon, Cor. 4.5.6.15, tag 01G4); for an ∞-category C the map
`Fun(B, C) → Fun(A, C)` is an isofibration of ∞-categories, and a trivial Kan fibration when i is a categorical
equivalence (Kerodon, Cor. 4.5.6.19, tag 01G6); `Fun(−, C)` carries categorical equivalences to equivalences of
∞-categories and `Fun(B, −)` carries equivalences of ∞-categories to equivalences of ∞-categories, by K. Brown's
lemma (ModelCategoryTheory, Part ModelCategories §1.1.1).

*Needs:* §9.4.3, §9.4.4, §9.5.2; Mathlib's `internalHomAdjunction₂`; ModelCategoryTheory, Part ModelCategories
§1.1.1, §2.1.1.

**9.5.4.** Prove stability under opposites (Kerodon, Rem. 4.5.6.9, tag 01FZ; Cisinski, Cor. 3.3.19). A morphism f
of simplicial sets is a categorical equivalence, respectively an isofibration of simplicial sets, a categorical
anodyne extension, if and only if `fᵒᵖ` is; a functor of ∞-categories is an equivalence if and only if its
opposite is. Hence `SSet.opFunctor` is an isomorphism of `SSet.joyalModelCategory` with itself, in particular a
left and a right Quillen equivalence. The route: `Fun(X, C)ᵒᵖ ≅ Fun(Xᵒᵖ, Cᵒᵖ)`, the core of an opposite is the
opposite of the core (`SSet.op_core`), `π₀(Kᵒᵖ) ≅ π₀(K)`, and C is an ∞-category if and only if `Cᵒᵖ` is; this
gives the statement for categorical equivalences, and the one for isofibrations follows since `opFunctor`
preserves monomorphisms and transposes lifting problems. For categorical anodyne extensions use the generators
of §9.2.4, `Jᵒᵖ ≅ J` (§9.2.1) and the fact that the opposite of an inner horn inclusion is an inner horn
inclusion.

*Needs:* §9.1.3, §9.1.5, §9.2.1, §9.2.4, §9.4.1; `SSet.opFunctor`, `SSet.op_core`, `SSet.core.opIso`.

**9.5.5.** Prove the characterization of categorical equivalences by function complexes (Cisinski, Thm 3.6.8;
HTT, Prop. 2.2.5.8, p. 94; Kerodon, Prop. 4.5.4.8, tag 01EF). For a morphism f : X → Y of simplicial sets the
following are equivalent: (i) f is a categorical equivalence (§9.1.3); (ii) for every ∞-category C the functor
`Fun(Y, C) → Fun(X, C)` is an equivalence of ∞-categories; (iii) for every ∞-category C the functor of homotopy
categories `hFun(Y, C) → hFun(X, C)` is an equivalence of categories; (iv) for every ∞-category C the map of Kan
complexes `Fun(Y, C)^≃ → Fun(X, C)^≃` is a homotopy equivalence. The route: (i) ⇒ (ii) is the API of §9.5.3.
(ii) ⇒ (iii) by `SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`. (ii) ⇒ (iv): the
J-homotopies of §9.1.2 (c) restrict to the cores, since a map from the Kan complex `J × K^≃` to an ∞-category
factors through its core, and J-homotopic maps of Kan complexes are homotopic through `Δ[1] → J` (Kerodon,
Rem. 4.5.1.19, tag 01E6). (iii) ⇒ (i) and (iv) ⇒ (i): the set `π₀(Fun(X, C)^≃)` is the set of isomorphism classes
of objects of `hFun(X, C)` and the set of connected components of `Fun(X, C)^≃`.

*Needs:* §9.1.2, §9.1.3, §9.5.3; `SSet.hoFunctor`,
`SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`, `SSet.Edge.isEquivalence_iff_isIso`,
`SSet.coreHomEquiv`.

### 9.6 Comparison with categories and with the Kan–Quillen model structure

**9.6.1.** The canonical model structure on the category `Cat.{u, u}` of small categories (Cisinski, Thm 3.3.10,
Def. 3.3.11; also called the folk model structure) is supplied by ModelCategoryTheory, Part ModelCategories §4.3.2,
and is cited, not specified, here: a term of `HomotopicalAlgebra.ModelCategory Cat` whose weak equivalences are the
functors that are equivalences of categories, whose cofibrations are the functors injective on objects and whose
fibrations are the isofibrations of categories (ModelCategoryTheory, Part AccessibleLimits §3.2.1; Kerodon, Def.
4.4.1.1, tag 01EN). It is combinatorial: with E the free-living isomorphism `CategoryTheory.WalkingIso`, [1] the
arrow category and S the free category on two parallel arrows 0 ⇉ 1, the fibrations are the maps with the right
lifting property against `[0] → E` (the inclusion of the object 0), and the trivial fibrations, which are the
equivalences surjective on objects, are the maps with the right lifting property against `∅ → [0]`, `{0, 1} → [1]`
and `S → [1]`. Every object is fibrant and cofibrant, and the structure is left and right proper.

*Needs:* Mathlib's `CategoryTheory.Cat`, its limits and colimits (`CategoryTheory/Category/Cat/Limit.lean`,
`Colimit.lean`), `CategoryTheory.WalkingIso`; ModelCategoryTheory, Part ModelCategories §4.3.2, Part
AccessibleLimits §3.2.1.

**9.6.2.** Prove that the adjunction `SSet.nerveAdjunction : SSet.hoFunctor ⊣ CategoryTheory.nerveFunctor` is a
Quillen adjunction from `SSet.joyalModelCategory` to the canonical model structure of §9.6.1 (Cisinski, Prop.
3.3.14, with Lemma 3.3.12). Consequences: the homotopy category functor carries categorical equivalences of
simplicial sets to equivalences of categories; the nerve carries equivalences of categories to equivalences of
∞-categories and isofibrations of categories to isofibrations (Kerodon, Ex. 4.4.1.5, tag 01ET); since the counit of
the adjunction is an isomorphism, the derived counit is an isomorphism. The route: ModelCategoryTheory, Part
CylinderModelStructures §2.2.4. The functor `SSet.hoFunctor` preserves colimits and sends monomorphisms to functors
injective on objects, the objects of `hoFunctor X` being the vertices of X. It sends inner anodyne maps A → B to
isomorphisms: the nerve of a category D has unique fillers of inner horns, so `Hom(B, N(D)) → Hom(A, N(D))` is
bijective for every D, and the adjunction with the Yoneda lemma concludes. It sends the generator `J × ∂Δ[n] ∪ {ε}
× Δ[n] → J × Δ[n]` of §9.2.4 to a trivial cofibration: `SSet.hoFunctor` preserves finite products (Mathlib's
`CategoryTheory.hoFunctor.preservesFiniteProducts`) and `hoFunctor J ≅ E` is equivalent to the terminal category,
so `hoFunctor` of `{ε} × K → J × K` is an equivalence injective on objects for every K; apply this to `K = ∂Δ[n]`
and `K = Δ[n]`, push out, and use two out of three.

*Needs:* §9.2.4, §9.4.1, §9.6.1; `SSet.hoFunctor`, `CategoryTheory.nerveAdjunction`, `CategoryTheory.nerveFunctor`,
`CategoryTheory.nerveAdjunction.isIso_counit`, the finite product preservation of `SSet.hoFunctor`
(`Mathlib/AlgebraicTopology/SimplicialSet/NerveAdjunction.lean`), `SSet.StrictSegal` for nerves; ModelCategoryTheory,
Part CylinderModelStructures §2.2.4, Part ModelCategories §1.1.1, §2.1.1.

**9.6.3.** Prove the comparison of classes with the Kan–Quillen model structure (ModelCategoryTheory, Part
KanQuillen §1.2.1, §2.3.2). (a) Every categorical equivalence is a weak homotopy equivalence (§9.1.3; Kerodon, Rem.
4.5.4.4, tag 01EB). (b) Every Kan fibration is an isofibration of simplicial sets (Kerodon, Ex. 4.5.6.8, tag 01FY).
(c) The identity functor of `SSet` is a left Quillen functor from `SSet.joyalModelCategory` to the Kan–Quillen
model structure. (d) A functor between Kan complexes is an equivalence of ∞-categories if and only if it is a
homotopy equivalence (Kerodon, Ex. 4.5.1.13, tag 01E2), and a morphism between Kan complexes is an isofibration if
and only if it is a Kan fibration (Kerodon, Cor. 4.4.3.10, tag 01NW). The route: (a) is in §9.1.3. (b): a
monomorphism that is a categorical equivalence is a monomorphism and a weak homotopy equivalence, hence anodyne by
ModelCategoryTheory, Part KanQuillen §2.3.2, and Kan fibrations lift against anodyne maps. (c): the two structures
have the same cofibrations, and (a). (d): the first by §9.1.2 (c), since J-homotopic maps into a Kan complex are
homotopic and conversely a homotopy `Δ[1] × X → K` into a Kan complex extends along the anodyne map
`Δ[1] × X → J × X`; the second by (b), §9.4.4 (b) and Part InfinityCategoryFoundations §8.3 (tag 01NW).

*Needs:* §9.1.2, §9.1.3, §9.2.1, §9.4.1, §9.4.3, §9.4.4; `SSet.IsWeakHomotopyEquivalence`, `SSet.anodyneExtensions`,
`SSet.KanComplex`; ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2, Part ModelCategories §2.1.1; Part
InfinityCategoryFoundations §8.3 (tag 01NW).

**9.6.4.** Prove that the Kan–Quillen model structure is the left Bousfield localization of
`SSet.joyalModelCategory` at the single map s : Δ[1] → Δ[0]. It is a localization of `SSet.joyalModelCategory` in
the sense of ModelCategoryTheory, Part BousfieldLocalization §2.1.3, by §9.6.3; local objects and local
equivalences are those defined by the mapping spaces `Fun(−, −)^≃`. Explicitly: (a) an ∞-category C is a Kan
complex if and only if it is s-local, meaning that the map `C^≃ ≅ Fun(Δ[0], C)^≃ → Fun(Δ[1], C)^≃` induced by s is
a homotopy equivalence of Kan complexes; (b) a morphism f : X → Y of simplicial sets is a weak homotopy equivalence
if and only if it is an s-local equivalence, meaning that `Fun(Y, K)^≃ → Fun(X, K)^≃` is a homotopy equivalence for
every s-local ∞-category K; (c) the two model structures have the same cofibrations, and the fibrant objects of the
Kan–Quillen structure are the s-local fibrant objects of the Joyal structure. The route: (a) if C is a Kan
complex, evaluation at 0 is a trivial Kan fibration `Fun(Δ[1], C) → C` (`{0} → Δ[1]` is anodyne) of which the map
induced by s is a section; conversely, if the map is surjective on `π₀`, every morphism of C is isomorphic in
`Fun(Δ[1], C)` to an identity morphism, hence is an isomorphism because the full subcategory `Isom(C)` is replete
(Part InfinityCategoryFoundations §8.1, tag 01EY), and an ∞-category all of whose morphisms are isomorphisms is a
Kan complex (Part InfinityCategoryFoundations §8.2, tag 019D). (b) for a Kan complex K the simplicial set
`Fun(X, K)` is a Kan complex equal to its core; `Fun(−, K)` sends anodyne maps to trivial Kan fibrations
(Mathlib's pushout-product theorem for anodyne maps), so by K. Brown's lemma it sends weak homotopy equivalences
to homotopy equivalences; the converse is the definition of `SSet.IsWeakHomotopyEquivalence` after applying `π₀`.
(c) follows from (a), §9.4.4 (a) and ModelCategoryTheory, Part KanQuillen §1.2.1.

*Needs:* §9.4.1, §9.4.4, §9.6.3; `SSet.IsWeakHomotopyEquivalence`, `SSet.isom`, `SSet.core_eq_top`,
`SSet.anodyneExtensions_pushoutObjObjι`; Part InfinityCategoryFoundations §8.1 (tag 01EY), §8.2 (tag 019D);
ModelCategoryTheory, Part KanQuillen §1.2.1, Part ModelCategories §1.1.1, Part BousfieldLocalization §2.1.3.

### Examples

- The map `Δ[1] → Δ[0]` is a weak homotopy equivalence, and a homotopy equivalence of simplicial sets, but it is
  not a categorical equivalence: for `C = Δ[1]` the set `π₀(Fun(Δ[1], C)^≃)` has three elements and
  `π₀(Fun(Δ[0], C)^≃)` has two (Kerodon, Warning 4.5.1.14, tag 01E3). In contrast `J → Δ[0]` is a trivial Kan
  fibration, hence a categorical equivalence.
- The inclusion `{0} → J` is a categorical anodyne extension that is not inner anodyne, since inner anodyne maps
  are bijective on vertices; the inclusion `{0} → Δ[1]` is anodyne and not a categorical equivalence. So both
  inclusions of §9.2.6 are strict.
- The inclusion `{0} → J` is an inner fibration, being the nerve of a functor, and is not an isofibration: the
  isomorphism 0 → 1 of J has no lift (Kerodon, Ex. 4.4.1.5, tag 01ET;
  `CategoryTheory.Codiscrete.not_categoricalFibration_nerveMap_functorOfFun_const`).
- Let X be the quotient of `Δ[2]` collapsing the edge `Δ^{1,2}` to a point, and e : Δ[1] → X the image of the edge
  `Δ^{0,2}`. Then e is a monomorphism, bijective on vertices, a categorical equivalence and an inner fibration,
  and it is not inner anodyne (Kerodon, Ex. 4.5.4.16, tag 01HD; Warning 4.5.4.15, tag 01EK). It is not an
  isofibration of simplicial sets, since the lifting problem of e against itself with identity horizontal maps
  has no solution; but `SSet.CategoricalFibration e` holds, the only isomorphisms of X being degenerate edges.
  So the two notions compared in §9.4.4 (b) differ when the target is not an ∞-category.
- The Joyal model structure is not right proper: `Λ[2, 1] → Δ[2]` is a categorical equivalence, the inclusion
  `Δ^{0,2} → Δ[2]` is an isofibration of ∞-categories, and the base change of the former along the latter is
  `∂Δ[1] → Δ[1]`, which is not a categorical equivalence (HTT, Rem. 2.2.5.3, p. 92). Likewise isofibrations of
  simplicial sets are not stable under the formation of categorical equivalences by base change (Kerodon,
  Warning 4.5.6.12, tag 01J1).
- For a functor F between small categories, `N(F)` is an equivalence of ∞-categories exactly when F is an
  equivalence of categories, and an isofibration exactly when F is an isofibration; the nerve of the codiscrete
  category on any nonempty set in `Type u` is equivalent to `Δ[0]`.
- For Kan complexes the Joyal notions reduce to the classical ones: equivalences are homotopy equivalences,
  isofibrations are Kan fibrations (§9.6.3 (d)).

### Dependencies

From Mathlib: `SSet`, its cartesian closed monoidal structure and `ihom`, `SSet.Quasicategory`, `SSet.QCat` and its
strict bicategory, inner horn inclusions, inner fibrations and inner anodyne extensions with their pushout-product
theorem and small object argument, anodyne extensions with theirs, `SSet.coherentIso`, `SSet.hoFunctor` with
`CategoryTheory.nerveAdjunction` and its preservation of finite products, `SSet.π₀`, `SSet.opFunctor`,
`HomotopicalAlgebra.ModelCategory` and Brown's factorization lemma. From Tau Ceti: `SSet.Edge.IsEquivalence` and
the core (`Quasicategory/Core.lean`), `SSet.QCat.IsCategoricalEquivalence`
(`Quasicategory/CategoricalEquivalence.lean`), `SSet.CategoricalFibration` and the Kan fibration of cores
(`Quasicategory/CategoricalFibration.lean`, `Quasicategory/CategoricalFibration/Core.lean`), the coherent
isomorphism as an anodyne extension of `Δ[1]` and the extension criterion for isomorphisms
(`SimplicialSet/CoherentIso.lean`, `Quasicategory/CoherentIso.lean`), `SSet.isom` (`Quasicategory/Isom.lean`),
`SSet.IsWeakHomotopyEquivalence`. From ModelCategoryTheory: Part CylinderModelStructures §1.1.1, §1.1.4 (exact
cylinders), §1.2.2, §1.2.3 (classes of anodyne extensions), §1.3.1 (homotopy), §1.4.3 (boundary inclusions generate
the monomorphisms), §2.1.2, §2.1.4, §2.2.1, §2.2.2 (the existence theorem) and §2.2.4 (the left Quillen criterion);
Part ModelCategories §1.1.1 (K. Brown's lemma), §2.1.1 (Quillen adjunctions), §3.3.1 (left properness), §4.1.1
(combinatorial model categories), §4.1.2 (functorial factorizations) and §4.3.2 (the canonical model structure on
small categories); Part WeakFactorizationSystems §1.1.1, §1.2.1 (generated classes, pushout-products); Part AccessibleLimits §3.2.1
(isofibrations of categories); Part KanQuillen §1.2.1, §2.3.2; Part MonoidalModelCategories §1.1.1, §2.1.1
(monoidal model categories); Part BousfieldLocalization §2.1.3 (localizations of a model structure). From earlier
layers of this Part: §8.1 (isofibrations of ∞-categories and their invariance under opposites, replete
subcategories), §8.2 (Kan complexes as ∞-categories whose morphisms are isomorphisms), §8.3 (the core, the Kan
fibration of cores induced by an isofibration, isofibrations between Kan complexes), §8.5 (exponentiation of
isofibrations of ∞-categories).

## Layer 10: Equivalence

This layer develops the notions of ∞-category theory that are invariant under equivalence, in the order of
Kerodon §4.5: equivalences of ∞-categories and the homotopy category `hQCat` (§10.1), minimal ∞-categories
(§10.2), homotopy fiber products and categorical pullback squares (§10.3), categorical equivalences of
simplicial sets (§10.4), categorical pushout squares (§10.5), isofibrations of simplicial sets (§10.6),
isofibrant diagrams and their limits (§10.7), and the relative exponential `Fun(C/B, D)` with the
exponentiable morphisms (§10.8).

Layer 9 makes three definitions of Kerodon §4.5, which are not repeated: equivalence of ∞-categories (§9.1;
Kerodon, Def. 4.5.1.10, tag 01DY), categorical equivalence of simplicial sets (§9.1; Kerodon, Def. 4.5.4.1,
tag 01E8) and isofibration of simplicial sets (§9.1; Kerodon, Def. 4.5.6.5, tag 01FV). It also constructs the
Joyal model structure, a term `SSet.joyalModelCategory : HomotopicalAlgebra.ModelCategory SSet.{u}` whose
cofibrations are the monomorphisms, whose weak equivalences are the categorical equivalences, whose fibrations
are the isofibrations of simplicial sets, whose fibrant objects are the ∞-categories and whose fibrations
between fibrant objects are the isofibrations of ∞-categories (Kerodon, Def. 4.4.1.4, tag 01ES); it is
combinatorial, left proper and cartesian closed, and every inner anodyne map is a trivial cofibration (§9.4,
§9.5; HTT, Thm 2.2.5.1, p. 89; Cisinski, Thm 3.6.1). Layer 9 states and proves the entries of Kerodon §4.5.4
and §4.5.6 which are properties of this model structure; §10.4 and §10.6 cite them and contain the remaining
entries. The intrinsic definitions of Kerodon stay the definitions; the routes use the Joyal model structure
and the general theory of ModelCategoryTheory wherever that is shorter, and each homotopy-invariant notion of
the layer (categorical pullback square, categorical pushout square, isofibrant diagram) is identified with its
model-categorical counterpart by a labelled statement.

Notation: `Fun(K, C)` is `(ihom K).obj C`; `C^≃` is the core `C.core` of §8.3; `Isom(C) ⊆ Fun(Δ[1], C)` is
the full subcategory spanned by the isomorphisms, `SSet.isom C`; `Fun_{/S}(B, X)` is `SSet.ihomOver`; for
`A ⊆ B` and a diagram `g : A ⟶ C`, `Fun_{A/}(B, C)` is the fibre over `g` of the restriction map
`Fun(B, C) ⟶ Fun(A, C)`; `π₀` is `SSet.π₀`. HTT writes "categorical fibration" for isofibration and
"equivalence" for an isomorphism of an ∞-category; an isomorphism of an ∞-category is an edge satisfying
`SSet.Edge.IsEquivalence`.

### 10.1 Equivalences of ∞-Categories

The ∞-categories in `SSet.{u}` form Mathlib's category `SSet.QCat`, which carries the strict bicategory
structure `SSet.QCat.bicategory` with hom-categories the homotopy categories `hFun(C, D)`. The equivalences
of ∞-categories of §9.1 (tag 01DY) are the equivalences of this bicategory; Tau Ceti's predicate is
`SSet.QCat.IsCategoricalEquivalence`, with `SSet.QCat.isCategoricalEquivalence_iff_exists_equivalence`.

**10.1.1.** Construct the homotopy category of ∞-categories `hQCat` (Kerodon, Constr. 4.5.1.1, tag 01DR;
Constr. 4.5.1.23, tag 02BZ; Rem. 4.5.1.25, tag 02C1) as the 1-truncation
`TauCeti.CategoryTheory.Bicategory.Truncation SSet.QCat` of the strict bicategory `SSet.QCat.bicategory`:
its objects are the ∞-categories in `SSet.{u}`, its morphisms `C ⟶ D` are the isomorphism classes `[F]` of
objects of `hFun(C, D)`, and `[G] ∘ [F] = [G ∘ F]`. The strict bicategory `SSet.QCat.bicategory` is Kerodon's
homotopy bicategory `h₂QCat`, and `CategoryTheory.Bicategory.Pith SSet.QCat` is its pith, the homotopy
(2,1)-category of ∞-categories. API:
- A natural bijection `Hom_hQCat(C, D) ≃ π₀(Fun(C, D)^≃)`, sending `[F]` to the component of the vertex `F`;
  two functors have the same class if and only if they are joined by an edge of `Fun(C, D)` which is an
  isomorphism (from `SSet.QCat.exists_isEquivalence_of_iso` and `SSet.QCat.nonempty_iso_of_isEquivalence`).
- The 1-morphisms of `h₂QCat` are the functors, and the 2-morphisms from `F₀` to `F₁` are the homotopy classes
  of natural transformations, that is the morphisms from `F₀` to `F₁` in `hFun(C, D)`; in the pith they are
  the classes of natural isomorphisms (Kerodon, Rem. 4.5.1.24, tag 02C0; `SSet.QCat.homEquiv_eq_mk`,
  `SSet.HomotopyCategory.homMk_surjective`, `SSet.HomotopyCategory.homMk_eq_homMk_iff`).
- A functor `F : C ⟶ D` of ∞-categories is an equivalence of ∞-categories if and only if `[F]` is an
  isomorphism of `hQCat`, and `G` is a homotopy inverse of `F` if and only if `[G] = [F]⁻¹` (tag 01DY).
- For every simplicial set `X`, `C ↦ Fun(X, C)` is a functor `hQCat ⥤ hQCat`, and for every ∞-category `E`,
  `C ↦ Fun(C, E)` is a functor `hQCatᵒᵖ ⥤ hQCat` (Kerodon, Rem. 4.5.1.16, tag 01HA;
  `SSet.QCat.nonempty_iso_homMk_pre_app`).
- `hQCat` has products indexed by every set in `Type u`, computed by products of simplicial sets
  (`SSet.quasicategory_piObj`), and `C ↦ Cᵒᵖ` is an involution of `hQCat`.

*Needs:* Mathlib `SSet.QCat`, `SSet.QCat.bicategory`, `SSet.QCat.strictBicategory`,
`CategoryTheory.Bicategory.Pith`; Tau Ceti `TauCeti.CategoryTheory.Bicategory.Truncation`,
`SSet.QCat.homotopyCategoryFunctor`, `SSet.core`; §8.4 (tag 01DK) for the pointwise criterion for natural
isomorphisms, `SSet.isEquivalence_iff_forall_isEquivalence_map_evalAt`.

**10.1.2.** Prove that `hQCat` is the homotopy category of the Joyal model structure. The functor `SSet.QCat ⥤
hQCat`, `F ↦ [F]`, sends equivalences of ∞-categories to isomorphisms, and the induced functor from the
localization of `SSet.{u}` at the categorical equivalences to `hQCat` (defined through a fibrant replacement in the
Joyal model structure) is an equivalence of categories; equivalently, for ∞-categories `C` and `D` two functors `F,
G : C ⟶ D` are isomorphic in `Fun(C, D)` if and only if they are right homotopic in the Joyal model structure, if
and only if they are left homotopic in the Joyal model structure. The route: the ∞-categories are the bifibrant
objects of the Joyal model structure, so the localization is `HomotopicalAlgebra.BifibrantObject.HoCat` with
morphisms the homotopy classes (`homRel_iff_rightHomotopyRel`); the factorization `D ⟶ Isom(D) ⟶ D × D` is a path
object for `D`, because the diagonal is a section of the trivial Kan fibration `Isom(D) ⟶ D` (§8.5, tag 02BY),
hence a categorical equivalence, and `Isom(D) ⟶ D × D` is an isofibration (§8.5, tag 02QY); a right homotopy
through it is an isomorphism of `Fun(C, D)` by §8.4 (tag 01DK).

*Needs:* §9.4; §10.1.1; §8.4 (tag 01DK); §8.5 (tags 02BY, 02QY); Tau Ceti `SSet.isom.rlp_evalAt`,
`SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`; Mathlib
`HomotopicalAlgebra.BifibrantObject.HoCat`, `HomotopicalAlgebra.BifibrantObject.toHoCat`.

**10.1.3.** Prove that the nerve embeds the bicategory of categories into `h₂QCat` (Kerodon, Rem. 4.5.1.26,
tag 02C2). For categories `𝒜`, `ℬ` in `Cat.{u, u}` the nerve induces an isomorphism of categories
`Fun(𝒜, ℬ) ≅ hFun(N(𝒜), N(ℬ))`, compatible with composition and identities, so that `𝒜 ↦ N(𝒜)` is a strict
pseudofunctor from `Cat` to `SSet.QCat.bicategory` which is an isomorphism onto the full sub-bicategory spanned
by the nerves. In particular a functor `F` is an equivalence of categories if and only if `N(F)` is an
equivalence of ∞-categories (Kerodon, Ex. 4.5.1.12, tag 01E1), which is
`SSet.QCat.isCategoricalEquivalence_homMk_nerveMap_iff`. The route: `Fun(N(𝒜), N(ℬ)) ≅ N(Fun(𝒜, ℬ))` and
`h N(𝒟) ≅ 𝒟`.

*Needs:* Tau Ceti `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/FunctorCategory.lean`,
`CategoryTheory.Iso.nerveMap`; Mathlib `SSet.hoFunctor`, `CategoryTheory.nerveAdjunction`.

**10.1.4.** Prove that the nerve induces a fully faithful functor from the 1-truncation of the bicategory `Cat`
(categories and isomorphism classes of functors) to `hQCat`, and that this functor has a left adjoint sending
an ∞-category `C` to its homotopy category `hC` (Kerodon, Rem. 4.5.1.3, tag 01P0): for every ∞-category `C`
and category `𝒟`, composition with the unit `C ⟶ N(hC)` induces a bijection between isomorphism classes of
functors `hC ⥤ 𝒟` and `Hom_hQCat(C, N(𝒟))`. The route: full faithfulness is §10.1.3; the bijection follows
from `Fun(C, N(𝒟)) ≅ N(Fun(hC, 𝒟))`, a consequence of the adjunction `h ⊣ N` and of the compatibility of `h`
with finite products.

*Needs:* §10.1.1; §10.1.3; Mathlib `CategoryTheory.nerveAdjunction`,
`Mathlib/AlgebraicTopology/SimplicialSet/HoFunctorMonoidal.lean`; Tau Ceti
`TauCeti/AlgebraicTopology/SimplicialSet/HoFunctorIhom.lean`.

**10.1.5.** Prove that the homotopy category of Kan complexes `hKan` of §1.1 (Kerodon, Constr. 3.1.5.10, tag 00TY)
is the full subcategory of `hQCat` spanned by the Kan complexes (Kerodon, Rem. 4.5.1.4, tag 01DT): for a simplicial
set `X` and a Kan complex `Y`, two maps `f, g : X ⟶ Y` are isomorphic as objects of `Fun(X, Y)` if and only if they
are homotopic. Likewise the homotopy bicategory of Kan complexes `h₂Kan` (Kerodon, Variant 3.1.6.9, tag 02BQ) is
the full sub-bicategory of `h₂QCat` spanned by the Kan complexes; it is locally a groupoid, hence contained in the
pith (Kerodon, Rem. 4.5.1.27, tag 02C3). Consequently a map of Kan complexes is a homotopy equivalence if and only
if it is an equivalence of ∞-categories, with the same homotopy inverses (Kerodon, Ex. 4.5.1.13, tag 01E2). The
route: `Fun(X, Y)` is a Kan complex, so every edge of it is an isomorphism
(`SSet.Edge.isEquivalence_of_kanComplex`), and homotopies are edges of `Fun(X, Y)` (§1.1, tag 00TU).

*Needs:* §10.1.1; §1.1 (tags 00TY, 00TU, 02BQ); Tau Ceti `SSet.core_sHom_eq_top`,
`SSet.Edge.isEquivalence_of_kanComplex`.

**10.1.6.** Prove that the inclusion `hKan ⥤ hQCat` has a right adjoint given on objects by the core
`C ↦ C^≃` (Kerodon, Prop. 4.5.1.5, tag 01DU; Cor. 4.5.1.6, tag 01DV): for every Kan complex `X` and
∞-category `C`, composition with `C^≃ ⟶ C` induces a bijection `Hom_hKan(X, C^≃) ≃ Hom_hQCat(X, C)`. On
morphisms the right adjoint sends `[F]` to the homotopy class of `F^≃ = SSet.core.map F`, which depends only
on the isomorphism class of `F` (Kerodon, Rem. 4.5.1.7, tag 01DW). The route: postcomposition with the
inclusion is an isomorphism `Fun(X, C^≃) ≅ Fun(X, C)^≃` (§8.3, tag 01DA); pass to `π₀`.

*Needs:* §10.1.5; §8.3 (tag 01DA); §8.4 (tag 01DL); Tau Ceti `SSet.coreHomEquiv`, `SSet.core.map`.

**10.1.7.** Prove that the inclusion `hKan ⥤ hQCat` has a left adjoint (Kerodon, Prop. 4.5.1.8, tag 01DX):
for every ∞-category `C` (more generally every simplicial set, with `Hom_hQCat` read as `π₀(Fun(−, Y)^≃)`)
and every weak homotopy equivalence `u : C ⟶ X` to a Kan complex, precomposition with `u` induces a bijection
`Hom_hKan(X, Y) ≃ π₀(Fun(C, Y)^≃)` for every Kan complex `Y`; such a `u` exists. The route: `Fun(C, Y)` is a
Kan complex, so `π₀(Fun(C, Y)^≃) = π₀(Fun(C, Y))`, and the bijection is the definition of weak homotopy
equivalence; existence is the fibrant replacement of the Kan–Quillen model structure.

*Needs:* §10.1.5; Tau Ceti `SSet.IsWeakHomotopyEquivalence`; ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3
(fibrant replacement, `Ex^∞`); §1.1 (tag 00UW).

**10.1.8.** Prove the closure properties of equivalences of ∞-categories. Let `F : C ⟶ D`, `G : D ⟶ E` be
functors of ∞-categories.
- The clauses recorded in §9.1 are not repeated: isomorphisms are equivalences, invariance under isomorphism
  of functors and two out of three (Kerodon, Ex. 4.5.1.11, tag 01E0; Rem. 4.5.1.15, tag 02R0; Rem. 4.5.1.18,
  tag 01E5).
- If `F` is an equivalence, then `Fun(X, C) ⟶ Fun(X, D)` is an equivalence for every simplicial set `X`, and
  `Fun(D, 𝒯) ⟶ Fun(C, 𝒯)` is an equivalence for every ∞-category `𝒯` (Kerodon, Rem. 4.5.1.16, tag 01HA).
- For a family `Fᵢ : Cᵢ ⟶ Dᵢ` of equivalences of ∞-categories indexed by a set, the product
  `∏ Cᵢ ⟶ ∏ Dᵢ` is an equivalence (Kerodon, Rem. 4.5.1.17, tag 023B).
- `F` is an equivalence if and only if `Fᵒᵖ : Cᵒᵖ ⟶ Dᵒᵖ` is.

The route: all clauses are statements about isomorphisms in `hQCat` and the functors of §10.1.1. The
library has `SSet.QCat.IsCategoricalEquivalence.id`, `.comp`, `.of_isIso`, `.of_iso`, `.of_isEquivalence`,
`.of_comp_left`, `.of_comp_right`, `.pre_app`.

*Needs:* §10.1.1; Tau Ceti `SSet.QCat.IsCategoricalEquivalence` and the lemmas named.

**10.1.9.** Prove the invariants of an equivalence of ∞-categories `F : C ⟶ D`.
- The map of cores `F^≃ : C^≃ ⟶ D^≃` is a homotopy equivalence of Kan complexes (Kerodon, Rem. 4.5.1.19,
  tag 01E6).
- Every object of `D` is isomorphic to an object in the image of `F`; that `hF : hC ⥤ hD` is an equivalence of
  categories and that `F` preserves and detects isomorphisms is recorded in §9.1 (Kerodon, Rem. 4.5.1.20,
  tag 01HB).
- `C` is a Kan complex if and only if `D` is a Kan complex (Kerodon, Rem. 4.5.1.21, tag 01HC).
- Every homotopy inverse `G` of `F` is a simplicial homotopy inverse of `F`; in particular `F` is a homotopy
  equivalence, and a weak homotopy equivalence, of simplicial sets (Kerodon, Warning 4.5.1.14, tag 01E3).

The route: the first clause applies the functor `hQCat ⥤ hKan` of §10.1.6; the second is
`SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`, `.isEquivalence_map_iff` and
`.exists_isEquivalence`; the third follows from the second and Joyal's criterion that an ∞-category is a Kan
complex if and only if all its morphisms are isomorphisms (§8.2, tag 019D); the fourth holds because an
isomorphism of `Fun(C, C)` is in particular an edge, that is a simplicial homotopy.

*Needs:* §10.1.6; §8.2 (tag 019D); Tau Ceti lemmas named; §1.1 (tag 00U2).

**10.1.10.** Prove the characterization of equivalences by mapping spaces (Kerodon, Prop. 4.5.1.22, tag 032X;
HTT, Lemma 3.1.3.2, p. 154). For a functor of ∞-categories `F : C ⟶ D` the following are equivalent:
1. `F` is an equivalence of ∞-categories;
2. for every simplicial set `X`, `Fun(X, C) ⟶ Fun(X, D)` is an equivalence of ∞-categories;
3. for every simplicial set `X`, `Fun(X, C)^≃ ⟶ Fun(X, D)^≃` is a homotopy equivalence of Kan complexes;
4. for every ∞-category `B`, `Fun(B, C)^≃ ⟶ Fun(B, D)^≃` is a homotopy equivalence of Kan complexes;
5. for every ∞-category `B`, `π₀(Fun(B, C)^≃) ⟶ π₀(Fun(B, D)^≃)` is a bijection.

The route: (1)⇒(2) and (2)⇒(3) are §10.1.8 and §10.1.9; (3)⇒(4)⇒(5) are immediate; (5)⇒(1) is the Yoneda
lemma in `hQCat`.

*Needs:* §10.1.1; §10.1.8; §10.1.9.

**10.1.11.** Prove the description of equivalences of ∞-categories through `hQCat`. A functor `F : C ⟶ D` of
∞-categories is an equivalence of ∞-categories, equivalently a categorical equivalence of simplicial sets
(§9.1, tag 01EA), if and only if `[F]` is an isomorphism of `hQCat`, if and only if for every ∞-category `E`
precomposition with `F` is a bijection `Hom_hQCat(D, E) ⟶ Hom_hQCat(C, E)`. The route: by §10.1.1 the map
`π₀(Fun(D, E)^≃) ⟶ π₀(Fun(C, E)^≃)` of the definition of categorical equivalence is the map
`Hom_hQCat(D, E) ⟶ Hom_hQCat(C, E)`; conclude by the Yoneda lemma in `hQCat`.

*Needs:* §10.1.1; §9.1 (tags 01DY, 01E8, 01EA).

### 10.2 Minimal ∞-Categories

Every equivalence class of ∞-categories contains a minimal representative, unique up to isomorphism of
simplicial sets. The section is self-contained modulo §8.5; it supplies the minimal models used for the size
estimates of §15 and for the minimal fibrations of Part CartesianFibrations §3.8. A minimal model of an
∞-category `D` is a minimal ∞-category `C` together with an equivalence of ∞-categories `C ⟶ D`.

**10.2.1.** Define isomorphism relative to a simplicial subset (Kerodon, Def. 4.5.2.1, tag 0575). Let `C` be an
∞-category, `B` a simplicial set, `A ⊆ B` a simplicial subset and `f₀, f₁ : B ⟶ C` diagrams. An isomorphism
of `f₀` with `f₁` relative to `A` is an isomorphism `u : f₀ ⟶ f₁` of the ∞-category `Fun(B, C)` whose image
in `Fun(A, C)` is an identity (degenerate) edge; `f₀` is isomorphic to `f₁` relative to `A` if such a `u`
exists. HTT calls this "homotopic relative to `A`" (HTT, Notation 2.3.4.11, p. 110). API:
- `f₀` and `f₁` are isomorphic relative to `A` if and only if `f₀|A = f₁|A =: f` and `f₀`, `f₁` are
  isomorphic as objects of the ∞-category `Fun_{A/}(B, C) = Fun(B, C) ×_{Fun(A, C)} {f}` (Kerodon,
  Rem. 4.5.2.2, tag 0576); in particular the relation is an equivalence relation on `Hom(B, C)`.
- Diagrams isomorphic relative to `A` are homotopic relative to `A` in the sense of §1.2 (tag 050N); the
  converse holds when `Fun(B, C) ⟶ Fun(A, C)` is conservative, in particular when `C` is a Kan complex or
  when `A` contains every vertex of `B` (Kerodon, Rem. 4.5.2.3, tag 0577).
- The relation is preserved by postcomposition with a functor `C ⟶ C'` and by precomposition with a map of
  pairs `(B', A') ⟶ (B, A)`.

*Needs:* Tau Ceti `SSet.ihomOver.fixedRestriction`, `SSet.Edge.IsEquivalence`; §8.5 (tag 01F3) for the
isofibration `Fun(B, C) ⟶ Fun(A, C)`; §8.4 (tag 01DK).

**10.2.2.** Define minimal ∞-categories (Kerodon, Def. 4.5.2.4, tag 03T2; HTT, Def. 2.3.3.1, p. 101). An
∞-category `C` is minimal in dimension `n ≥ 0` if any two `n`-simplices `σ₀, σ₁ : Δ[n] ⟶ C` which are
isomorphic relative to `∂Δ[n]` are equal; `C` is minimal if it is minimal in every dimension. API:
- `C` is minimal in dimension 0 if and only if isomorphic objects of `C` are equal (Kerodon, Ex. 4.5.2.6,
  tag 03T3).
- `C` is minimal in dimension 1 if and only if homotopic morphisms `f, g : X ⟶ Y` of `C` are equal (Kerodon,
  Ex. 4.5.2.7, tag 03T4).
- The nerve of a category `𝒜` is minimal in every dimension `n > 0`; it is minimal if and only if isomorphic
  objects of `𝒜` are equal (Kerodon, Exercise 4.5.2.8, tag 03T5).
- A simplicial subset of a minimal ∞-category which is an ∞-category is minimal (Kerodon, Rem. 4.5.2.9,
  tag 03T6); products and coproducts of families of minimal ∞-categories are minimal (Kerodon, Rem. 4.5.2.10,
  tag 03T7); `C` is minimal if and only if `Cᵒᵖ` is; minimality is invariant under isomorphism of simplicial
  sets.

*Needs:* §10.2.1; Mathlib `SSet.boundary`, `CategoryTheory.nerve`.

**10.2.3.** Prove that an equivalence out of a minimal ∞-category is a monomorphism (Kerodon, Lemma 4.5.2.12,
tag 03T9; HTT, Lemma 2.3.3.5, p. 102). Let `F : C ⟶ D` be an equivalence of ∞-categories with `C` minimal.
Then `F` is a monomorphism of simplicial sets. The route: induction on the dimension `n` of two simplices
`σ, σ'` with `F(σ) = F(σ')`; with `G` a homotopy inverse and inverse isomorphisms `α : id ⟶ G ∘ F`,
`β : G ∘ F ⟶ id`, lift the 2-simplex `(α(σ₀), β(σ₀), id)` of `Fun(∂Δ[n], C)` to `Fun(Δ[n], C)` along the
inner fibration `Fun(Δ[n], C) ⟶ Fun(∂Δ[n], C)` with prescribed edges `α(σ)`, `β(σ')`; the third edge is an
isomorphism `σ ⟶ σ'` relative to `∂Δ[n]`.

*Needs:* §10.2.2; §10.1.1; §8.5 (tag 01F3); §5.4 (tag 01BU) for the inner fibration
`Fun(Δ[n], C) ⟶ Fun(∂Δ[n], C)`.

**10.2.4.** Prove uniqueness of minimal models (Kerodon, Prop. 4.5.2.13, tag 03TC; Cor. 4.5.2.14, tag 03TE;
HTT, Prop. 2.3.3.7, p. 103). An equivalence of ∞-categories between minimal ∞-categories is an isomorphism of
simplicial sets. Hence two minimal ∞-categories are equivalent if and only if they are isomorphic. The route:
by §10.2.3 `F` and a homotopy inverse `G` are monomorphisms; `F ∘ G` is surjective on simplices by induction
on dimension, lifting the isomorphism `α(τ₀)` of `Fun(∂Δ[n], D)` to an isomorphism with source `σ` in
`Fun(Δ[n], D)` (§8.5, tag 01NY) and filling a 2-simplex as in §10.2.3.

*Needs:* §10.2.3; §8.5 (tag 01NY).

**10.2.5.** Prove existence of minimal models (Kerodon, Prop. 4.5.2.15, tag 03TF; HTT, Prop. 2.3.3.8, p. 103).
For every ∞-category `D` there is a simplicial subset `C ⊆ D` which is a minimal ∞-category and a map
`H : Δ[1] × D ⟶ D` such that `H|{0} × D = id`, `H|{1} × D` factors through `C`, `H|Δ[1] × C` is the projection
to `C`, and `H|Δ[1] × {d}` is an isomorphism of `D` for every object `d`. In particular the inclusion
`C ⟶ D` is an equivalence of ∞-categories with homotopy inverse the retraction `H|{1} × D`. The route:
choose for each `n` a set `R(n)` of `n`-simplices containing the degenerate ones and exactly one member of
each class for "isomorphic relative to `∂Δ[n]`"; `C` consists of the simplices all of whose faces lie in the
sets `R(m)`. `C` is an ∞-category by lifting isomorphisms along `Fun(Δ[n], D) ⟶ Fun(Λ[n, i], D)` (§8.5,
tag 01NX); `H` is built by Zorn's lemma over simplicial subsets `C ⊆ S ⊆ D`, extending over one
nondegenerate simplex at a time with §8.5 (tag 01NX) and an inner horn filling in `Fun(Δ[n], D)`.

*Needs:* §10.2.2; §8.5 (tag 01NX); §8.4 (tag 01DK); Mathlib `zorn_le₀` or `zorn_subset`.

**10.2.6.** Prove the classification of ∞-categories by minimal models (Kerodon, Cor. 4.5.2.16, tag 03TG).
Every ∞-category has a minimal model, any two minimal models of an ∞-category `D` are isomorphic as
simplicial sets, and the inclusion of the minimal ∞-categories into all ∞-categories induces a bijection from
isomorphism classes of minimal ∞-categories in `SSet.{u}` to equivalence classes of ∞-categories in
`SSet.{u}`. The route: §10.2.4 and §10.2.5.

*Needs:* §10.2.4; §10.2.5.

### 10.3 Categorical Pullback Squares

The fiber product of ∞-categories is not invariant under equivalence. This section replaces it by the homotopy
fiber product and defines categorical pullback squares; §10.3.4 identifies them with the homotopy cartesian squares
of the Joyal model structure, and most of the formal properties are then instances of ModelCategoryTheory, Part
ModelCategories §3.2.7. The homotopy pullback squares of Kan complexes are those of §2.1 (Kerodon, Def. 3.4.1.1,
tag 010L).

**10.3.1.** Construct the homotopy fiber product of ∞-categories (Kerodon, Constr. 4.5.3.1, tag 032Z). For
functors of ∞-categories `F₀ : C₀ ⟶ C` and `F₁ : C₁ ⟶ C`, set
`C₀ ×ʰ_C C₁ := C₀ ×_{Fun({0}, C)} Isom(C) ×_{Fun({1}, C)} C₁`, the limit of
`C₀ ⟶ C ⟵ Isom(C) ⟶ C ⟵ C₁` with the two evaluation maps, together with its projections to `C₀`, `C₁` and
`Isom(C)` and the comparison map `C₀ ×_C C₁ ⟶ C₀ ×ʰ_C C₁` induced by the diagonal `C ⟶ Isom(C)`. API:
- The comparison map is a monomorphism; the projection `C₀ ×ʰ_C C₁ ⟶ C₀ × C₁` is an isofibration, so
  `C₀ ×ʰ_C C₁` is an ∞-category; its objects are the triples `(c₀, c₁, e)` with `e : F₀(c₀) ⟶ F₁(c₁)` an
  isomorphism of `C` (Kerodon, Rem. 4.5.3.2, tag 0330). The route: base change of the isofibration
  `Isom(C) ⟶ C × C` of §8.5 (tag 02QY).
- If `C` is a Kan complex, then `Isom(C) = Fun(Δ[1], C)` and `C₀ ×ʰ_C C₁` is the homotopy fiber product of §2
  (Kerodon, Constr. 3.4.0.3, tag 010B) (Kerodon, Ex. 4.5.3.3, tag 0331).
- For functors of categories `F₀ : 𝒜₀ ⥤ 𝒜`, `F₁ : 𝒜₁ ⥤ 𝒜`, `N(𝒜₀) ×ʰ_{N(𝒜)} N(𝒜₁)` is the nerve of the
  category of triples `(a₀, a₁, e : F₀(a₀) ≅ F₁(a₁))` with morphisms the pairs `(f₀, f₁)` compatible with the
  isomorphisms (Kerodon, Ex. 4.5.3.4, tag 04HX).
- `(C₀ ×ʰ_C C₁)ᵒᵖ ≅ C₁ᵒᵖ ×ʰ_{Cᵒᵖ} C₀ᵒᵖ`, the factors being exchanged (Kerodon, Rem. 4.5.3.5, tag 0332), and
  `C₀ ×ʰ_C C₁ ≃ C₁ ×ʰ_C C₀` by an equivalence induced by inversion of isomorphisms (§10.3.9).
- `Fun(X, C₀ ×ʰ_C C₁) ≅ Fun(X, C₀) ×ʰ_{Fun(X, C)} Fun(X, C₁)` for every simplicial set `X`, from
  `Fun(X, Isom(C)) ≅ Isom(Fun(X, C))` (Kerodon, Rem. 4.5.3.6, tag 0333; §8.4, tag 01DK;
  `SSet.range_ihomSwapEquiv_le_isom_iff`).
- `(C₀ ×ʰ_C C₁)^≃ ≅ C₀^≃ ×ʰ_{C^≃} C₁^≃` (Kerodon, Rem. 4.5.3.7, tag 0334), by the compatibility of cores with
  pullbacks along isofibrations (§8.3, tag 01H4).
- Functoriality in maps of cospans, and compatibility with products of cospans.

*Needs:* Tau Ceti `SSet.isom`, `SSet.isom.rlp_evalAt`, `SSet.core`; §8.5 (tag 02QY); §8.3 (tag 01H4); §8.4
(tag 01DK); §2 (tag 010B).

**10.3.2.** Define categorical pullback squares (Kerodon, Def. 4.5.3.8, tag 0335). A commutative square of
∞-categories with vertices `C₀₁`, `C₀`, `C₁`, `C` (maps `C₀₁ ⟶ C₀ ⟶ C` and `C₀₁ ⟶ C₁ ⟶ C`) is a categorical
pullback square if the composite `C₀₁ ⟶ C₀ ×_C C₁ ⟶ C₀ ×ʰ_C C₁` is an equivalence of ∞-categories. HTT says
"homotopy Cartesian" (with respect to the Joyal model structure). API:
- If a square is a categorical pullback square, so is its image under `Fun(X, −)` for every simplicial set
  `X` (Kerodon, Rem. 4.5.3.9, tag 0337; from §10.3.1 and §10.1.8).
- The product of a family of categorical pullback squares indexed by a set is a categorical pullback square
  (Kerodon, Rem. 4.5.3.10, tag 069E).
- The property is invariant under isomorphism of squares.

*Needs:* §10.3.1; §9.1 (tag 01DY); §10.1.8.

**10.3.3.** Prove the path factorization of a functor (Kerodon, Cor. 4.5.3.23, tag 0570). Let `F : C ⟶ D` be a
functor of ∞-categories and let `P := C ×ʰ_D D = C ×_{Fun({0}, D)} Isom(D)`, the simplicial subset of
`C ×_{Fun({0}, D)} Fun(Δ[1], D)` whose objects are the triples `(c, d, u : F(c) ⟶ d)` with `u` an isomorphism.
Then the map `δ : C ⟶ P`, `c ↦ (c, F(c), id)`, is a monomorphism and an equivalence of ∞-categories, the
projection `P ⟶ C` is a trivial Kan fibration with section `δ`, and the evaluation `U : P ⟶ D`,
`(c, d, u) ↦ d`, is an isofibration with `U ∘ δ = F`. The same holds for `D ×ʰ_D C = Isom(D) ×_{Fun({1}, D)} C`
with evaluation at the source. The route: `P ⟶ C` is a base change of the evaluation `Isom(D) ⟶ D`, a
trivial Kan fibration (§8.5, tag 02BY; `SSet.isom.rlp_evalAt`), hence an equivalence
(`SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`), and `δ` is an equivalence by two-out-of-three;
`P ⟶ C × D` is an isofibration by §10.3.1 and `C × D ⟶ D` is one because `C` is an ∞-category
(`SSet.categoricalFibration_snd`).

*Needs:* §10.3.1; §10.1.8; §8.5 (tag 02BY); Tau Ceti `SSet.isom.rlp_evalAt`,
`SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`, `SSet.categoricalFibration_snd`.

**10.3.4.** Prove that a commutative square of ∞-categories is a categorical pullback square if and only if it is a
homotopy cartesian square of the model category `(SSet, J)` in the sense of ModelCategoryTheory, Part
ModelCategories §3.2.2 (HTT, Rem. A.2.4.5, p. 816). The route: by §10.3.3 the map `F₁ : C₁ ⟶ C` factors as an
equivalence `C₁ ⟶ P₁ := Isom(C) ×_{Fun({1}, C)} C₁` followed by an isofibration `P₁ ⟶ C`, and `C₀ ×ʰ_C C₁ = C₀ ×_C
P₁`. All objects are fibrant in the Joyal model structure, so by §3.2.2 the square is homotopy cartesian if and
only if `C₀₁ ⟶ C₀ ×_C P₁` is a weak equivalence of the Joyal model structure, which between ∞-categories means an
equivalence of ∞-categories (§10.1.11).

*Needs:* §10.3.2; §10.3.3; §10.1.11; §9.4; ModelCategoryTheory, Part ModelCategories §3.2.2, §3.2.7.

**10.3.5.** Prove that a commutative square of Kan complexes is a categorical pullback square if and only if it
is a homotopy pullback square (Kerodon, Prop. 4.5.3.11, tag 0338). The route: for Kan complexes the two
homotopy fiber products agree (§10.3.1), equivalences of ∞-categories are homotopy equivalences (§10.1.5), and
a square of Kan complexes is a homotopy pullback square if and only if `X₀₁ ⟶ X₀ ×ʰ_X X₁` is a homotopy
equivalence (§2.1, tag 032E).

*Needs:* §10.3.1; §10.3.2; §10.1.5; §2.1 (tag 032E).

**10.3.6.** Prove (Kerodon, Variant 4.5.3.12, tag 046L): a categorical pullback square of ∞-categories whose
vertex `C` is a Kan complex is a homotopy pullback square of simplicial sets. The route: `C₀₁ ⟶ C₀ ×ʰ_C C₁` is
an equivalence of ∞-categories, hence a weak homotopy equivalence (§10.1.9), and `C₀ ×ʰ_C C₁` is the homotopy
fiber product of §2 because `C` is a Kan complex; conclude by §2.1 (tag 032E).

*Needs:* §10.3.1; §10.1.9; §2.1 (tag 032E).

**10.3.7.** Prove the mapping-space criterion (Kerodon, Prop. 4.5.3.15, tag 033C). A commutative square of
∞-categories with vertices `C₀₁`, `C₀`, `C₁`, `C` is a categorical pullback square if and only if for every
simplicial set `X` the square of Kan complexes with vertices `Fun(X, C₀₁)^≃`, `Fun(X, C₀)^≃`, `Fun(X, C₁)^≃`,
`Fun(X, C)^≃` is a homotopy pullback square; it suffices to test this for ∞-categories `X` (Kerodon,
Rem. 4.5.3.16, tag 033F). The route: by §10.1.10 the comparison map `θ` is an equivalence if and only if each
`Fun(X, θ)^≃` is a homotopy equivalence (for all `X`, or for all ∞-categories `X`); by §10.3.1 the target of
`Fun(X, θ)^≃` is the homotopy fiber product of the cores; conclude by §2.1 (tag 032E).

*Needs:* §10.3.1; §10.3.2; §10.1.10; §2.1 (tag 032E).

**10.3.8.** Prove (Kerodon, Prop. 4.5.3.17, tag 033G): a commutative square of ∞-categories is a categorical
pullback square if and only if the square of opposite ∞-categories is. The route: §10.3.7 and the invariance of
homotopy pullback squares of Kan complexes under opposites (§2.1, tag 032G), with
`Fun(X, C)^≃ᵒᵖ ≅ Fun(Xᵒᵖ, Cᵒᵖ)^≃` (`SSet.core.opIso`).

*Needs:* §10.3.7; §2.1 (tag 032G); Tau Ceti `SSet.core.opIso`.

**10.3.9.** Prove symmetry (Kerodon, Prop. 4.5.3.18, tag 033H): a commutative square of ∞-categories is a
categorical pullback square if and only if the transposed square (with `C₀` and `C₁` exchanged) is. The
route: transposition of homotopy cartesian squares (§10.3.4; ModelCategories §3.2.7), or §10.3.7 with §2.1
(tag 010Y).

*Needs:* §10.3.4; ModelCategoryTheory, Part ModelCategories §3.2.7.

**10.3.10.** Prove transitivity (Kerodon, Prop. 4.5.3.19, tag 033J). Given a commutative diagram of ∞-categories
`C ⟶ C' ⟶ C''` over `D ⟶ D' ⟶ D''` whose right square is a categorical pullback square, the left square is a
categorical pullback square if and only if the outer rectangle is. The route: pasting of homotopy cartesian
squares (§10.3.4; ModelCategories §3.2.7).

*Needs:* §10.3.4; ModelCategoryTheory, Part ModelCategories §3.2.7.

**10.3.11.** Prove homotopy invariance (Kerodon, Prop. 4.5.3.20, tag 033K; Cor. 4.5.3.21, tag 033L). Let a
natural transformation between two commutative squares of ∞-categories have components `F₀₁`, `F₀`, `F₁`, `F`
with `F₀`, `F₁`, `F` equivalences. Then any two of the following imply the third: the source square is a
categorical pullback square; the target square is a categorical pullback square; `F₀₁` is an equivalence. In
particular a map of cospans of ∞-categories which is a levelwise equivalence induces an equivalence
`C₀ ×ʰ_C C₁ ⟶ D₀ ×ʰ_D D₁`. The route: invariance of homotopy cartesian squares under levelwise weak
equivalences and uniqueness of the homotopy limit vertex (§10.3.4; ModelCategories §3.2.7, with §3.1.2).

*Needs:* §10.3.4; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.7.

**10.3.12.** Prove (Kerodon, Prop. 4.5.3.22, tag 033M): a commutative square of ∞-categories with vertical maps
`F' : C' ⟶ D'` and `F : C ⟶ D`, in which `F` is an equivalence, is a categorical pullback square if and only
if `F'` is an equivalence. The route: squares with two parallel weak equivalences (§10.3.4; ModelCategories §3.2.7).

*Needs:* §10.3.4; ModelCategoryTheory, Part ModelCategories §3.2.7.

**10.3.13.** Prove the factorization of a map into a categorical equivalence followed by an isofibration (Kerodon,
Cor. 4.5.3.24, tag 02VM; Rem. 4.5.3.26, tag 037Y; HTT, Thm 2.2.5.1, p. 89). Every morphism of simplicial sets `f :
X ⟶ Z` factors as `X ⟶ Y ⟶ Z` with `X ⟶ Y` a monomorphism and a categorical equivalence and `Y ⟶ Z` an isofibration
of simplicial sets, functorially in `f`. If `Z` is an ∞-category, then `Y` is an ∞-category and `Y ⟶ Z` is an
isofibration of ∞-categories; if moreover `X` is an ∞-category, the factorization of §10.3.3 is another one, with
`X ⟶ Y` an equivalence of ∞-categories. The route: the factorization axiom of the Joyal model structure into a
trivial cofibration followed by a fibration, obtained from the small object argument in §9.4.

*Needs:* §9.4; §10.3.3.

**10.3.14.** Prove the criterion for squares containing an isofibration (Kerodon, Prop. 4.5.3.27, tag 033P;
Cor. 4.5.3.28, tag 033R; Cor. 4.5.3.29, tag 033T). Let a commutative square of ∞-categories have vertical maps
`C' ⟶ D'` and `U : C ⟶ D` with `U` an isofibration. Then the square is a categorical pullback square if and
only if `C' ⟶ C ×_D D'` is an equivalence of ∞-categories. In particular a pullback square of ∞-categories in
which `U` is an isofibration is a categorical pullback square, and if `F₀` or `F₁` is an isofibration the
comparison map `C₀ ×_C C₁ ⟶ C₀ ×ʰ_C C₁` is an equivalence of ∞-categories. The route: `C ×_D D'` is an
∞-category, and a square of fibrant objects one of whose legs is a fibration is homotopy cartesian if and only
if the map to the pullback is a weak equivalence (§10.3.4; ModelCategories §3.2.7, §3.3.4).

*Needs:* §10.3.4; §9.4; ModelCategoryTheory, Part ModelCategories §3.2.7, §3.3.4.

**10.3.15.** Prove that categorical pullback squares induce equivalences on fibres (Kerodon, Cor. 4.5.3.30,
tag 033U). Let a categorical pullback square of ∞-categories have vertical maps `U : C̃ ⟶ C` and
`V : D̃ ⟶ D`, both isofibrations, and horizontal maps `F̃ : C̃ ⟶ D̃`, `F : C ⟶ D`. For every object `c` of `C`
with image `d = F(c)`, the map of fibres `C̃_c ⟶ D̃_d` is an equivalence of ∞-categories. The route: paste with
the pullback square of the fibre `C̃_c ⟶ {c}` (a categorical pullback square by §10.3.14), apply §10.3.10 and
then §10.3.14 to the outer rectangle.

*Needs:* §10.3.10; §10.3.14; Tau Ceti `SSet.Subcomplex.fiber`.

**10.3.16.** Prove (Kerodon, Cor. 4.5.3.31, tag 01HK): in a commutative square of ∞-categories with vertical
isofibrations `U : C̃ ⟶ C`, `V : D̃ ⟶ D` and horizontal equivalences `F̃`, `F`, the map of fibres
`C̃_c ⟶ D̃_{F(c)}` is an equivalence of ∞-categories for every object `c` of `C`. The route: §10.3.12 and
§10.3.15.

*Needs:* §10.3.12; §10.3.15.

**10.3.17.** Prove that equivalences are stable under base change along isofibrations (Kerodon, Cor. 4.5.3.33,
tag 01HJ; HTT, Cor. 2.4.4.5, p. 132). In a pullback square of ∞-categories with `U : C ⟶ D` an isofibration,
`F : D' ⟶ D` and `F' : C' = C ×_D D' ⟶ C`, if `F` is an equivalence of ∞-categories then so is `F'`. The
route: §10.3.14 and §10.3.12; equivalently, in a model category the base change of a weak equivalence between
fibrant objects along a fibration is a weak equivalence (ModelCategories §3.3.4).

*Needs:* §10.3.12; §10.3.14.

**10.3.18.** Prove (Kerodon, Cor. 4.5.3.34, tag 03PM): given a map of cospans of ∞-categories
`(C₀ ⟶ C ⟵ C₁) ⟶ (D₀ ⟶ D ⟵ D₁)` which is a levelwise equivalence and in which `C₀ ⟶ C` and `D₀ ⟶ D` are
isofibrations, the induced map `C₀ ×_C C₁ ⟶ D₀ ×_D D₁` is an equivalence of ∞-categories. The route:
§10.3.11 and §10.3.14.

*Needs:* §10.3.11; §10.3.14.

**10.3.19.** Prove invariance of relative functor ∞-categories in the source (Kerodon, Cor. 4.5.3.35, tag 033V).
Let `U : E ⟶ C` be an isofibration of ∞-categories, `B ⟶ C` a diagram and `f : A ⟶ B` a categorical equivalence of
simplicial sets. Then precomposition with `f` is an equivalence of ∞-categories `Fun_{/C}(B, E) ⟶ Fun_{/C}(A, E)`.
The route: apply §10.3.16 to the square `Fun(B, E) ⟶ Fun(A, E)` over `Fun(B, C) ⟶ Fun(A, C)`, whose vertical maps
are isofibrations (§8.5, tag 01H7) and whose horizontal maps are equivalences of ∞-categories by the
pushout-product property of the Joyal model structure (§9.5) and Ken Brown's lemma (ModelCategoryTheory, Part
ModelCategories §1.1.1): `Fun(−, E)` sends trivial cofibrations to trivial fibrations and every object of the Joyal
model structure is cofibrant.

*Needs:* §10.3.16; §9.4; ModelCategoryTheory, Part ModelCategories §1.1.1; §8.5 (tag 01H7); Tau Ceti
`SSet.ihomOver`, `SSet.ihomOver.pre`.

**10.3.20.** Prove invariance of functor ∞-categories with fixed restriction in the target (Kerodon,
Cor. 4.5.3.36, tag 02C5). Let `F : C ⟶ D` be an equivalence of ∞-categories, `A ⊆ B` simplicial sets and
`g : A ⟶ C` a diagram. Then postcomposition with `F` is an equivalence of ∞-categories
`Fun_{A/}(B, C) ⟶ Fun_{A/}(B, D)`. The route: apply §10.3.16 to the square `Fun(B, C) ⟶ Fun(B, D)` over
`Fun(A, C) ⟶ Fun(A, D)`, whose vertical maps are isofibrations (§8.5, tag 01F3) and whose horizontal maps are
equivalences (§10.1.8).

*Needs:* §10.3.16; §10.1.8; §8.5 (tag 01F3); Tau Ceti `SSet.ihomOver.fixedRestriction`.

**10.3.21.** Define categorical pullback squares of simplicial sets (Kerodon, Rem. 4.5.3.37, tag 033W). A
commutative square of simplicial sets `σ` is a categorical pullback square if there is a natural
transformation `σ ⟶ τ` of squares whose four components are inner anodyne and whose target `τ` is a square of
∞-categories which is a categorical pullback square in the sense of §10.3.2. Such `σ ⟶ τ` exist for every
`σ`, by applying the factorization into an inner anodyne map followed by an inner fibration (§5.3, tag 01BP)
to `X ⟶ Δ[0]`, then to `X₀ ⟶ C` and `X₁ ⟶ C`, then to `X₀₁ ⟶ C₀ ×_C C₁`.

*Needs:* §10.3.2; §5.3 (tag 01BP).

**10.3.22.** Prove that a commutative square of simplicial sets is a categorical pullback square (§10.3.21) if and
only if it is a homotopy cartesian square of `(SSet, J)` (HTT, Cor. 3.3.1.4, p. 206, for the terminology).
Consequently the condition of §10.3.21 holds for one choice of `σ ⟶ τ` if and only if it holds for every choice, it
agrees with §10.3.2 for squares of ∞-categories, and it is invariant under levelwise categorical equivalences of
squares, under transposition and under passage to opposites, and satisfies the pasting property of §10.3.10. The
route: inner anodyne maps are weak equivalences of the Joyal model structure (§9.4, tag 01EJ), homotopy cartesian
squares are invariant under levelwise weak equivalences (ModelCategories §3.2.7), and §10.3.4.

*Needs:* §10.3.21; §10.3.4; §9.4; ModelCategoryTheory, Part ModelCategories §3.2.7.

### 10.4 Categorical Equivalence

Categorical equivalences of simplicial sets are defined in §9.1 (Kerodon, Def. 4.5.4.1, tag 01E8). Layer 9
contains: isomorphisms, two out of three, retracts, products with a fixed simplicial set, and the fact that a
categorical equivalence is a weak homotopy equivalence (§9.1; Kerodon, Ex. 4.5.4.2, tag 01E9; Rem. 4.5.4.5,
tag 01ED; Rem. 4.5.4.6, tag 02R1; Rem. 4.5.4.7, tag 01EE; Rem. 4.5.4.4, tag 01EB); the agreement with
equivalences of ∞-categories (§9.1; Kerodon, Ex. 4.5.4.3, tag 01EA); inner anodyne maps and trivial Kan
fibrations are categorical equivalences (§9.4; Kerodon, Cor. 4.5.4.14, tag 01EJ; Prop. 4.5.4.11, tag 01EG;
Cor. 4.5.4.12, tag 01EH, which for ∞-categories is `SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`);
the axiomatic characterization (§9.4; Kerodon, Rem. 4.5.4.17, tag 01EL); stability under finite products and
opposites (§9.5); and the characterization by function complexes (§9.5; Kerodon, Prop. 4.5.4.8, tag 01EF):
`f : X ⟶ Y` is a categorical equivalence if and only if `Fun(Y, C) ⟶ Fun(X, C)` is an equivalence of
∞-categories for every ∞-category `C`, if and only if `Fun(Y, C)^≃ ⟶ Fun(X, C)^≃` is a homotopy equivalence for
every ∞-category `C`. This section contains the remaining entries.

**10.4.1.** Prove that categorical equivalences are closed under coproducts (Kerodon, Cor. 4.5.4.10,
tag 023C). A coproduct of a family of categorical equivalences indexed by a set in `Type u` is a categorical
equivalence. The route: `Fun(∐ Yᵢ, C) ≅ ∏ Fun(Yᵢ, C)`, the core of a product is the product of the cores
(`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_π`) and `π₀` of a product of Kan complexes is the product
of the `π₀` (§1.1, tag 00TY), so the defining map is a product of bijections.

*Needs:* §9.1 (tag 01E8); §1.1 (tag 00TY); Tau Ceti `SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_π`.

**10.4.2.** Prove that being a categorical equivalence is invariant under isomorphism of diagrams (Kerodon,
Cor. 4.5.4.9, tag 033Z). Let `C` be an ∞-category, `K` a simplicial set and `f, f' : K ⟶ C` diagrams which are
isomorphic as objects of `Fun(K, C)`. Then `f` is a categorical equivalence if and only if `f'` is. The route:
for every ∞-category `E`, the functors `Fun(C, E) ⟶ Fun(K, E)` induced by `f` and `f'` are isomorphic
(composition `Fun(C, E) × Fun(K, C) ⟶ Fun(K, E)` preserves isomorphisms), so one is an equivalence if and only
if the other is (§9.1, tag 02R0); conclude by §9.5 (tag 01EF).

*Needs:* §9.1 (tag 02R0), §9.5 (tag 01EF).

**10.4.3.** Prove that the diagonal embedding into `Isom(C)` is an equivalence (Kerodon, Cor. 4.5.4.13,
tag 02C4). For every ∞-category `C` the map `δ : C ⟶ Isom(C)`, `c ↦ id_c`, is an equivalence of ∞-categories.
The route: `δ` is a section of the evaluation `Isom(C) ⟶ C`, which is a trivial Kan fibration (§8.5, tag 02BY),
hence an equivalence (§9.4, tag 01EG); two out of three. This is the case `F = id` of §10.3.3.

*Needs:* §9.4 (tag 01EG); §8.5 (tag 02BY); Tau Ceti `SSet.isom.range_constMaps_le`, `SSet.isom.rlp_evalAt`.

### 10.5 Categorical Pushout Squares

Categorical pushout squares are the dual of the categorical pullback squares of §10.3; §10.5.10 identifies them
with the homotopy cocartesian squares of the Joyal model structure. The homotopy pushout squares of simplicial sets
are those of §2.2 (Kerodon, Def. 3.4.2.1, tag 0113). §9.4 supplies left properness of the Joyal model structure: in
a pushout square of simplicial sets with maps `f : A ⟶ A₀` and `g : A ⟶ A₁`, if `f` is a monomorphism and `g` is a
categorical equivalence, then `A₀ ⟶ A₀ ⊔_A A₁` is a categorical equivalence (Kerodon, Rem. 4.5.5.13, tag 01HE; HTT,
Prop. A.2.4.2, p. 814).

**10.5.1.** Define categorical pushout squares (Kerodon, Def. 4.5.5.1, tag 01F7). A commutative square of
simplicial sets with vertices `A`, `A₀`, `A₁`, `A₀₁` (maps `A ⟶ A₀ ⟶ A₀₁` and `A ⟶ A₁ ⟶ A₀₁`) is a categorical
pushout square if for every ∞-category `C` the square of Kan complexes with vertices `Fun(A₀₁, C)^≃`,
`Fun(A₀, C)^≃`, `Fun(A₁, C)^≃`, `Fun(A, C)^≃` is a homotopy pullback square. API:
- Every categorical pushout square is a homotopy pushout square of simplicial sets (Kerodon, Rem. 4.5.5.2,
  tag 01F8).
- If a square is a categorical pushout square, so is its product with any simplicial set `K` (Kerodon,
  Rem. 4.5.5.3, tag 02VN; apply the definition to `Fun(K, C)`).
- The property is invariant under isomorphism of squares.

*Needs:* §2.1 (tag 010L); §2.2 (tag 0113); §8.3 (tag 01D0) for cores; Tau Ceti `SSet.core`.

**10.5.2.** Prove (Kerodon, Prop. 4.5.5.4, tag 0340): a commutative square of simplicial sets is a categorical
pushout square if and only if for every ∞-category `C` the square of ∞-categories with vertices
`Fun(A₀₁, C)`, `Fun(A₀, C)`, `Fun(A₁, C)`, `Fun(A, C)` is a categorical pullback square. The route: §10.3.7
applied to these squares, with `Fun(X, Fun(A, C)) ≅ Fun(A, Fun(X, C))`.

*Needs:* §10.5.1; §10.3.7.

**10.5.3.** Prove (Kerodon, Cor. 4.5.5.5, tag 02VP): let a categorical pushout square of simplicial sets have
horizontal monomorphisms `A ⟶ B` and `A' ⟶ B'` and vertical maps `A ⟶ A'`, `B ⟶ B'`, and let `C` be an
∞-category. For every diagram `A' ⟶ C`, restriction is an equivalence of ∞-categories
`Fun_{A'/}(B', C) ⟶ Fun_{A/}(B, C)`. The route: by §10.5.2 the square `Fun(B', C) ⟶ Fun(B, C)` over
`Fun(A', C) ⟶ Fun(A, C)` is a categorical pullback square with vertical isofibrations (§8.5, tag 01F3); apply
§10.3.15.

*Needs:* §10.5.2; §10.3.15; §8.5 (tag 01F3).

**10.5.4.** Prove (Kerodon, Prop. 4.5.5.6, tag 0344): a commutative square of simplicial sets is a categorical
pushout square if and only if the square of opposite simplicial sets is. The route: §2.1 (tag 032G) and
`Fun(Aᵒᵖ, C)^≃ ≅ (Fun(A, Cᵒᵖ)^≃)ᵒᵖ`.

*Needs:* §10.5.1; §2.1 (tag 032G); Tau Ceti `SSet.core.opIso`.

**10.5.5.** Prove symmetry (Kerodon, Prop. 4.5.5.7, tag 01F9): a commutative square of simplicial sets is a
categorical pushout square if and only if the transposed square is. The route: §2.1 (tag 010Y).

*Needs:* §10.5.1; §2.1 (tag 010Y).

**10.5.6.** Prove transitivity (Kerodon, Prop. 4.5.5.8, tag 01FA): given a commutative diagram of simplicial
sets `A ⟶ B ⟶ C` over `A' ⟶ B' ⟶ C'` whose left square is a categorical pushout square, the right square is a
categorical pushout square if and only if the outer rectangle is. The route: §2.1 (tag 0110).

*Needs:* §10.5.1; §2.1 (tag 0110).

**10.5.7.** Prove homotopy invariance (Kerodon, Prop. 4.5.5.9, tag 01FB). Let a natural transformation between
two commutative squares of simplicial sets have components `w`, `w₀`, `w₁`, `w₀₁` (at `A`, `A₀`, `A₁`, `A₀₁`)
with `w`, `w₀`, `w₁` categorical equivalences. Then any two of the following imply the third: the source square
is a categorical pushout square; the target square is a categorical pushout square; `w₀₁` is a categorical
equivalence. The route: §2.1 (tag 0111) and §9.5 (tag 01EF).

*Needs:* §10.5.1; §9.5 (tag 01EF); §2.1 (tag 0111).

**10.5.8.** Prove (Kerodon, Prop. 4.5.5.10, tag 01FC): a commutative square of simplicial sets with maps
`f : A ⟶ A₀` and `f' : A₁ ⟶ A₀₁`, in which `f` is a categorical equivalence, is a categorical pushout square
if and only if `f'` is a categorical equivalence. The route: §9.5 (tag 01EF) and §2.1 (tag 010Q).

*Needs:* §10.5.1; §9.5 (tag 01EF); §2.1 (tag 010Q).

**10.5.9.** Prove the criterion for squares containing a monomorphism (Kerodon, Prop. 4.5.5.11, tag 01FF;
Ex. 4.5.5.12, tag 01FJ). A commutative square of simplicial sets in which `f : A ⟶ A₀` is a monomorphism is a
categorical pushout square if and only if `A₀ ⊔_A A₁ ⟶ A₀₁` is a categorical equivalence. In particular every
pushout square of simplicial sets one of whose legs is a monomorphism is a categorical pushout square. The
route: `Fun(A₀, C) ⟶ Fun(A, C)` is an isofibration (§8.5, tag 01F3), so by §10.5.2 and §10.3.14 the condition
is that `Fun(A₀₁, C) ⟶ Fun(A₀ ⊔_A A₁, C)` be an equivalence for every ∞-category `C`; conclude by §9.5 (tag 01EF).

*Needs:* §10.5.2; §10.3.14; §9.5 (tag 01EF); §8.5 (tag 01F3).

**10.5.10.** Prove that a commutative square of simplicial sets is a categorical pushout square if and only if
it is a homotopy cocartesian square of the model category `(SSet, J)` in the sense of ModelCategoryTheory, Part
ModelCategories §3.2.2 (HTT, Prop. A.2.4.4, p. 816). The route: factor `A ⟶ A₀` as a monomorphism `A ⟶ A₀'`
followed by a trivial Kan fibration `A₀' ⟶ A₀`; both notions are invariant under replacing `A₀` by `A₀'`
(§10.5.7 with §9.4 (tag 01EG); ModelCategories §3.1.2); for the square with the monomorphism `A ⟶ A₀'` both notions
say that `A₀' ⊔_A A₁ ⟶ A₀₁` is a categorical equivalence (§10.5.9; ModelCategories §3.1.2 and §3.3.3, every
object of the Joyal model structure being cofibrant and the Joyal model structure left proper).

*Needs:* §10.5.7; §10.5.9; §9.4 (tag 01EG); §9.4; ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.3.3.

**10.5.11.** Prove the gluing lemma (Kerodon, Cor. 4.5.5.14, tag 0345). Given a map of spans of simplicial sets
`(A₀ ⟵ A ⟶ A₁) ⟶ (B₀ ⟵ B ⟶ B₁)` whose three components are categorical equivalences and in which `A ⟶ A₀` and
`B ⟶ B₀` are monomorphisms, the induced map `A₀ ⊔_A A₁ ⟶ B₀ ⊔_B B₁` is a categorical equivalence. The route:
§10.5.9 and §10.5.7; equivalently the gluing lemma of ModelCategories §3.2.5 in the Joyal model structure.

*Needs:* §10.5.7; §10.5.9.

**10.5.12.** Prove the pushout-product property in its general form (Kerodon, Cor. 4.5.5.15, tag 01FL; HTT,
Ex. A.3.2.23, p. 864). Let `i : A ⟶ B` and `i' : A' ⟶ B'` be morphisms of simplicial sets with `i` a
monomorphism, and assume that `i` or `i'` is a categorical equivalence. Then
`(A × B') ⊔_{A × A'} (B × A') ⟶ B × B'` is a categorical equivalence. The route: by §10.5.9 it suffices that
the square with vertices `A × A'`, `B × A'`, `A × B'`, `B × B'` be a categorical pushout square, which holds
by §10.5.8 and §10.5.5 since `i × K` and `K × i'` are categorical equivalences when `i`, respectively `i'`, is
(§9.1, tag 01EE). When `i'` is also a monomorphism this is the pushout-product property of §9.5.

*Needs:* §10.5.5; §10.5.8; §10.5.9; §9.1 (tag 01EE).

### 10.6 Isofibrations of Simplicial Sets

Isofibrations of simplicial sets are defined in §9.1 (Kerodon, Def. 4.5.6.5, tag 01FV; HTT: categorical fibration)
as the maps with the right lifting property against the monomorphisms which are categorical equivalences. Layer 9
contains: closure under retracts, base change, composition and products (§9.1; Kerodon, Rem. 4.5.6.10, tag 01G0;
Rem. 4.5.6.11, tag 01G1; Rem. 4.5.6.13, tag 01G2); the identification with the fibrations of the Joyal model
structure, the fact that an isofibration is an inner fibration with ∞-categories as fibers, and that a map is a
trivial Kan fibration if and only if it is an isofibration and a categorical equivalence (§9.4; Kerodon, Rem.
4.5.6.7, tag 01FX; Prop. 4.5.6.20, tag 01G7); the comparison with isofibrations of ∞-categories over an ∞-category
(§9.4; Kerodon, Prop. 4.5.6.1, tag 01FR; Rem. 4.5.6.6, tag 01FW; HTT, Cor. 2.4.6.5, p. 137); the extension of
diagrams in an ∞-category along monic categorical equivalences and the lifting characterization of monic
categorical equivalences (§9.4; Kerodon, Lemma 4.5.6.2, tag 01FS; Prop. 4.5.6.4, tag 02R2); exponentiation (§9.5;
Kerodon, Prop. 4.5.6.14, tag 01G3; Cor. 4.5.6.15, tag 01G4; Prop. 4.5.6.18, tag 01G5; Cor. 4.5.6.19, tag 01G6);
opposites (§9.5; Kerodon, Rem. 4.5.6.9, tag 01FZ); Kan fibrations are isofibrations (§9.6; Kerodon, Ex. 4.5.6.8,
tag 01FY). Tau Ceti's class `SSet.CategoricalFibration` is the lifting condition of Kerodon, Def. 4.4.1.4 (tag
01ES), stated for arbitrary simplicial sets; it is used in this family only when the target is an ∞-category, where
the two notions agree. This section contains the remaining entries.

**10.6.1.** Prove the extension of natural transformations along monic categorical equivalences (Kerodon,
Lemma 4.5.6.3, tag 01FT; HTT, Lemma 2.4.6.4, p. 137). Let `C` be an ∞-category and `A ⊆ B` a simplicial subset
whose inclusion is a categorical equivalence. For diagrams `f, g : B ⟶ C` and a natural transformation
`u₀ : f|A ⟶ g|A` there is a natural transformation `u : f ⟶ g` extending `u₀`, and if `u₀` is a natural
isomorphism then every such `u` is a natural isomorphism. The route: the inclusion
`(Δ[1] × A) ⊔_{∂Δ[1] × A} (∂Δ[1] × B) ⟶ Δ[1] × B` is a monic categorical equivalence by the pushout-product
property (§9.5, tag 01FL) and `C` is fibrant (§9.4). If `u₀` is an isomorphism, the corresponding map
`v : B ⟶ Fun(Δ[1], C)` agrees on `A` with a map `v' : B ⟶ Isom(C)`, so `v` and `v'` are isomorphic in
`Fun(B, Fun(Δ[1], C))`, restriction to `A` being a trivial Kan fibration (§9.5, tag 01G6), and `Isom(C)` is a
replete full subcategory (§8.1, tag 01EX).

*Needs:* §9.4, §9.5 (tags 01FL, 01G6); §8.1 (tag 01EX); §8.4 (tag 01DK); Tau Ceti `SSet.isom`.

**10.6.2.** Prove that restriction of relative functor ∞-categories along an isofibration of simplicial sets is
an isofibration (Kerodon, Cor. 4.5.6.16, tag 02VQ). Let `q : X ⟶ S` be an isofibration of simplicial sets,
`B ⟶ S` a morphism and `A ⊆ B` a simplicial subset. Then `Fun_{/S}(B, X) ⟶ Fun_{/S}(A, X)` is an isofibration of
∞-categories. Consequently, for a lifting problem with left map the inclusion `A ⊆ B`, right map `q`, bottom
map `B ⟶ S` and top map `f : A ⟶ X`, the existence of a solution depends only on the isomorphism class of `f` in
the ∞-category `Fun_{/S}(A, X)` (Kerodon, Rem. 4.5.6.17, tag 02VR). The route: the restriction map is a base
change of the isofibration `Fun(B, X) ⟶ Fun(A, X) ×_{Fun(A, S)} Fun(B, S)` of §9.5 (tag 01G3); source and target
are ∞-categories because `q` is an inner fibration (§5.4, tag 01GQ; `SSet.ihomOver.quasicategory`), so §9.4
(tag 01FR) applies; the vertices of `Fun_{/S}(A, X)` which lift to `Fun_{/S}(B, X)` form a set closed under
isomorphism because isomorphisms lift.

*Needs:* §9.1 (tag 01G1), §9.4 (tag 01FR), §9.5 (tag 01G3); Tau Ceti `SSet.ihomOver`, `SSet.ihomOver.pre`,
`SSet.ihomOver.quasicategory`.

### 10.7 Isofibrant Diagrams

Throughout this section `𝒞` is a small category and diagrams are functors `𝒞 ⥤ SSet.{u}`. The simplicial set
of morphisms `Hom(ℰ, ℱ)_•` between diagrams, with `n`-simplices the natural transformations `Δ[n] × ℰ ⟶ ℱ`, is
Mathlib's `CategoryTheory.Enriched.FunctorCategory.enrichedHom` for the enrichment of `𝒞 ⥤ SSet` in `SSet`
(Kerodon, Ex. 2.4.2.2, tag 0323); for the constant diagram at Δ[0] it is the limit, `Hom(Δ[0], ℱ)_• ≅ lim ℱ`.

**10.7.1.** Define levelwise properties of natural transformations and isofibrant diagrams (Kerodon,
Def. 4.5.7.1, tag 0347; Def. 4.5.7.3, tag 0349). For a property `P` of morphisms of simplicial sets, a natural
transformation `α : ℱ ⟶ 𝒢` has `P` levelwise if every component `α_C` has `P`; this is Mathlib's
`MorphismProperty.functorCategory` (Kerodon, Rem. 4.5.7.2, tag 0348), and for `P` the categorical equivalences
it gives the levelwise categorical equivalences. A diagram `ℱ : 𝒞 ⥤ SSet` is isofibrant if for every diagram `ℰ`
and every subfunctor `ℰ₀ ⊆ ℰ` whose inclusion is a levelwise categorical equivalence, every natural
transformation `ℰ₀ ⟶ ℱ` extends to `ℰ`. API: for `𝒞` the terminal category, `ℱ` is isofibrant if and only if
its value is an ∞-category (Kerodon, Ex. 4.5.7.4, tag 034A); every value `ℱ(C)` of an isofibrant diagram is an
∞-category, by testing against `Δ[n] × Hom_𝒞(C, −)` and its subfunctor on an inner horn (Kerodon,
Rem. 4.5.7.5, tag 034B); isofibrant diagrams are closed under products, retracts and `K ↦ Fun(K, ℱ(−))`;
restriction along a functor `𝒞' ⥤ 𝒞` whose left Kan extension preserves levelwise monic levelwise categorical
equivalences preserves isofibrant diagrams.

*Needs:* §9.1 (tag 01E8); `MorphismProperty.functorCategory`.

**10.7.2.** Prove that the isofibrant diagrams are the fibrant objects of the injective model structure
(HTT, Def. A.3.3.1, p. 867, for the Joyal model structure). The injective model structure on `𝒞 ⥤ SSet` induced
by `SSet.joyalModelCategory` (ModelCategoryTheory, Part ModelCategories §6.1.2) has the levelwise monomorphisms
as cofibrations and the levelwise categorical equivalences as weak equivalences; a diagram is isofibrant if and
only if it is fibrant for it. The route: the definition is the right lifting property of `ℱ ⟶ Δ[0]` against
the trivial cofibrations of that structure, monomorphisms of diagrams being inclusions of subfunctors up to
isomorphism.

*Needs:* §10.7.1; §9.4; ModelCategoryTheory, Part ModelCategories §6.1.2.

**10.7.3.** Prove the characterization of isofibrant diagrams indexed by a well-founded partially ordered set
(Kerodon, Prop. 4.5.7.6, tag 034D). Let `Q` be a partially ordered set whose order is well-founded
(`WellFoundedLT Q`). A diagram `ℱ : Qᵒᵖ ⥤ SSet` is isofibrant if and only if for each `q` the map
`ℱ(q) ⟶ lim_{p < q} ℱ(p)` is an isofibration of simplicial sets. Clauses: a commutative square of ∞-categories
with vertices `E₀₁`, `E₀`, `E₁`, `E`, as a diagram indexed by `[1] × [1]`, is isofibrant if and only if
`E₀ ⟶ E` and `E₁ ⟶ E` are isofibrations of ∞-categories and `E₀₁ ⟶ E₀ ×_E E₁` is an isofibration (Kerodon,
Ex. 4.5.7.7, tag 034F); a tower `⋯ ⟶ ℱ(1) ⟶ ℱ(0)` is isofibrant if and only if `ℱ(0)` is an ∞-category and all
transition maps are isofibrations (Kerodon, Ex. 4.5.7.8, tag 034E). The route is Kerodon's: "if" by well-founded
recursion, extending a transformation over the elements of `Q` one at a time (the set of pairs of a downward
closed subset and an extension over it is inductively ordered, `zorn_le₀`); "only if" by testing the
definition on diagrams left Kan extended from `{p ≤ q}`. Where ModelCategoryTheory, Part ReedyCategories §4.1.4
identifies the injective structure on an inverse category with the Reedy structure, this is its fibrancy
criterion.

*Needs:* §10.7.1; §9.1 (tags 01FV, 01G1, 01G2); `zorn_le₀`, `WellFoundedLT`.

**10.7.4.** Prove that mapping into an isofibrant diagram is an isofibration (Kerodon, Prop. 4.5.7.11,
tag 034H; Cor. 4.5.7.12, tag 034K; Cor. 4.5.7.13, tag 034L). Let `ℱ` be an isofibrant diagram, `ℰ` a diagram and
`ℰ₀ ⊆ ℰ` a subfunctor. Then the restriction `Hom(ℰ, ℱ)_• ⟶ Hom(ℰ₀, ℱ)_•` is an isofibration of simplicial sets,
and a trivial Kan fibration if the inclusion `ℰ₀ ⊆ ℰ` is a levelwise categorical equivalence. In particular
`Hom(ℰ, ℱ)_•` is an ∞-category for every diagram `ℰ`, and `lim ℱ` is an ∞-category. The route: by adjunction a
lifting problem against `A ⊆ B` is an extension problem for the subfunctor `(B × ℰ₀) ∪ (A × ℰ) ⊆ B × ℰ`, whose
inclusion is a levelwise categorical equivalence if `A ⊆ B` or `ℰ₀ ⊆ ℰ` is one (§9.5, tag 01FL, levelwise).

*Needs:* §10.7.1; §9.5 (tag 01FL); `CategoryTheory.Enriched.FunctorCategory.enrichedHom`.

**10.7.5.** Prove invariance of the mapping ∞-categories in the source (Kerodon, Prop. 4.5.7.14, tag 034M).
Let `ℱ` be an isofibrant diagram and `α : ℰ ⟶ ℰ'` a levelwise categorical equivalence. Then precomposition with
`α` is an equivalence of ∞-categories `Hom(ℰ', ℱ)_• ⟶ Hom(ℰ, ℱ)_•`. The route: by §10.7.4 the functor
`Hom(−, ℱ)_•` carries levelwise monic levelwise categorical equivalences to trivial Kan fibrations; every
diagram is cofibrant in the injective structure, so Ken Brown's lemma (ModelCategoryTheory, Part ModelCategories
§1.1.1, in its form for a contravariant functor) gives the statement for all levelwise categorical equivalences.

*Needs:* §10.7.2, §10.7.4; §9.4 (tag 01EG); ModelCategoryTheory, Part ModelCategories §1.1.1.

**10.7.6.** Prove that a levelwise categorical equivalence of isofibrant diagrams has a homotopy inverse
(Kerodon, Cor. 4.5.7.15, tag 034N; Cor. 4.5.7.16, tag 034P; Cor. 4.5.7.17, tag 034Q). Let `α : ℱ ⟶ 𝒢` be a
levelwise categorical equivalence of isofibrant diagrams. Then there is `β : 𝒢 ⟶ ℱ` such that `α ∘ β` and
`β ∘ α` are isomorphic to the identities as objects of the ∞-categories `Hom(𝒢, 𝒢)_•` and `Hom(ℱ, ℱ)_•`.
Consequently composition with `α` is an equivalence of ∞-categories `Hom(ℰ, ℱ)_• ⟶ Hom(ℰ, 𝒢)_•` for every
diagram `ℰ`, and `lim α : lim ℱ ⟶ lim 𝒢` is an equivalence of ∞-categories; in particular a levelwise
equivalence between towers of isofibrations of ∞-categories induces an equivalence of the limits (Kerodon,
Ex. 4.5.7.18, tag 034R). The route: by §10.7.5 precomposition with `α` is bijective on isomorphism classes of
objects of `Hom(−, ℱ)_•` and of `Hom(−, 𝒢)_•`, which produces `β` and the two isomorphisms as in §9.1
(tag 01EA); the consequences are formal, with `ℰ` the constant diagram Δ[0] for the limit.

*Needs:* §10.7.4, §10.7.5.

**10.7.7.** Prove that a sequential limit along isofibrations is a categorical pullback (Kerodon,
Cor. 4.5.7.19, tag 069F). Let `⋯ ⟶ C₂ ⟶ C₁ ⟶ C₀` be a tower of ∞-categories with transition functors `F_n`,
`C = ∏ C_n` and `S : C ⟶ C` the shift `(c_n) ↦ (F_n(c_{n+1}))`. If every `F_n` is an isofibration, the pullback
square with vertices `lim C_n`, `C`, `C`, `C × C` and maps `(id, id)`, `(id, S)` is a categorical pullback
square of ∞-categories. The route is Kerodon's: replace the tower by the tower of iterated homotopy fiber
products `D_n = C_n ×ʰ_{C_{n−1}} D_{n−1}`, levelwise equivalent to it (§10.3, tags 033T, 033L), and compare the
limits by §10.7.6 and §10.7.3.

*Needs:* §10.3.1, §10.3.11, §10.3.14, §10.7.3, §10.7.6.

**10.7.8.** Prove the Kan complex and core clauses (Kerodon, Prop. 4.5.7.20, tag 034S; Cor. 4.5.7.21,
tag 034T; Cor. 4.5.7.22, tag 034U; Cor. 4.5.7.23, tag 0238). Let `ℱ` be an isofibrant diagram. (a) If every
`ℱ(C)` is a Kan complex, then `Hom(ℰ, ℱ)_•` is a Kan complex for every `ℰ`, and `lim ℱ` is a Kan complex.
(b) The diagram `ℱ^≃ : C ↦ ℱ(C)^≃` is isofibrant, and `lim ℱ^≃ ⟶ lim ℱ` is an isomorphism onto the core of
`lim ℱ`. (c) For a tower of isofibrations of ∞-categories `C(n)`, a morphism of `lim C(n)` is an isomorphism if
and only if its image in every `C(n)` is. The route: (a) every morphism of `Hom(ℰ, ℱ)_•` is an isomorphism by
the pointwise criterion applied levelwise after reduction, through §10.7.4, to representable `ℰ`; Kerodon's
argument uses that an ∞-category in which every morphism is an isomorphism is a Kan complex (§8.2, tag 019D)
and the extension of §10.7.1 along `Δ[1] × ℰ ⊆ J × ℰ`, with `J` the interval of §9.2; (b) from (a) and the
universal property of the core (`SSet.coreHomEquiv`); (c) is (b) for a tower.

*Needs:* §10.7.1, §10.7.4; §8.2 (tag 019D), §8.3 (tag 01D8); §9.2.

**10.7.9.** Prove the characterization of isofibrant simplicial objects (Kerodon, Prop. 4.5.7.24, tag 05HY).
A diagram `ℱ : SimplexCategoryᵒᵖ ⥤ SSet` is isofibrant if and only if for each `n ≥ 0` the map
`ℱ([n]) ⟶ lim_{[m] ↪ [n]} ℱ([m])`, the limit over the non-bijective strictly increasing maps, is an isofibration
of simplicial sets. API: for `n = 0` the condition says that `ℱ([0])` is an ∞-category, for `n = 1` that
`ℱ([1]) ⟶ ℱ([0]) × ℱ([0])` is an isofibration (Kerodon, Rem. 4.5.7.25, tag 05HZ); the map is the restriction
`Hom(Δ[n], ℱ)_• ⟶ Hom(∂Δ[n], ℱ)_•` for the diagrams `[m] ↦ Hom(Δ[m], S)` of constant simplicial sets, so for
isofibrant `ℱ` it is an isofibration of ∞-categories, and a Kan fibration if `ℱ` is levelwise Kan (Kerodon,
Rem. 4.5.7.26, tag 05J0). The route is Kerodon's skeletal induction on the subfunctor `ℰ₀ ⊆ ℰ`, attaching cells
`Δ[n] × B ∪ ∂Δ[n] × A` and using left properness of the Joyal model structure (§9.4, tag 01HE) and coproducts
(§10.4.1); alternatively ModelCategoryTheory, Part ReedyCategories §4.2.3 for the Reedy category
`SimplexCategoryᵒᵖ`, whose Reedy and injective structures coincide for a model category with monomorphisms as
cofibrations.

*Needs:* §10.7.1, §10.7.4; §10.4.1; §9.4 (tag 01HE); `SSet.skeleton`.

### 10.8 Relative Exponentiation

**10.8.1.** Construct the relative exponential `Fun(C/B, D)` (Kerodon, Constr. 4.5.8.1, tag 046N). Let
`U : C ⟶ B` be a morphism of simplicial sets and `D` a simplicial set. The `n`-simplices of `Fun(C/B, D)` are
the pairs `(σ, f)` with `σ : Δ[n] ⟶ B` and `f : Δ[n] ×_B C ⟶ D`; a map `α : [m] ⟶ [n]` acts by
`(σ, f) ↦ (α^*σ, f ∘ (α × id))`. It comes with the projection `π : Fun(C/B, D) ⟶ B`, `(σ, f) ↦ σ`, and the
evaluation `ev : C ×_B Fun(C/B, D) ⟶ D`. API: `Fun(C/Δ[0], D) ≅ Fun(C, D)` (Kerodon, Ex. 4.5.8.2, tag 02TT);
`Fun(C/C, D) ≅ C × D` (Kerodon, Ex. 4.5.8.3, tag 046P); `π : Fun(C/B, Δ[0]) ⟶ B` is an isomorphism (Kerodon,
Ex. 4.5.8.4, tag 02TS); for a pullback square with `U' : C' ⟶ B'` the base change of `U`,
`Fun(C'/B', D) ≅ B' ×_B Fun(C/B, D)` (Kerodon, Rem. 4.5.8.7, tag 02TU); the fiber of `π` over a vertex `b` is
`Fun(C_b, D)`, an ∞-category when `D` is (Kerodon, Rem. 4.5.8.8, tag 02TV); functoriality, covariant in `D` and
contravariant in `C` over `B`; `D ↦ Fun(C/B, D)` preserves limits and monomorphisms. The construction is the
right adjoint of base change along `U` followed by the forgetful functor: `Fun(C/B, D) = U_*(C × D ⟶ C)` in
`Over B`, for Mathlib's `CategoryTheory.ExponentiableMorphism` structure on morphisms of a presheaf category.

*Needs:* `CategoryTheory.Over`, `Over.pullback`; Mathlib's
`CategoryTheory/LocallyCartesianClosed/ExponentiableMorphism.lean`.

**10.8.2.** Prove the universal property of the relative exponential (Kerodon, Prop. 4.5.8.5, tag 02TP;
Rem. 4.5.8.6, tag 02TQ). For every `B' ⟶ B`, composition with `ev` is a bijection from maps `B' ⟶ Fun(C/B, D)`
over `B` to maps `C ×_B B' ⟶ D`, natural in `B'` and `D`; and it is induced by an isomorphism of simplicial sets
`Fun_{/B}(B', Fun(C/B, D)) ≅ Fun(C ×_B B', D)`. The route: for `B' = Δ[n]` this is the definition; both sides
carry colimits in `B'` over `B` to limits; the simplicial form by applying the bijection to `B' × Δ[n]`.

*Needs:* §10.8.1; `SSet.ihomOver`.

**10.8.3.** Define exponentiable morphisms of simplicial sets (Kerodon, Def. 4.5.8.10, tag 02TX). A morphism `U : C
⟶ B` is exponentiable if for every `B'' ⟶ B' ⟶ B` with first map `F` a categorical equivalence, the base change `C
×_B B'' ⟶ C ×_B B'` of `F` is a categorical equivalence. The notion differs from Mathlib's
`CategoryTheory.ExponentiableMorphism`, which holds for every morphism of simplicial sets; the class is a
`MorphismProperty SSet.{u}` with a name distinct from Mathlib's, `SSet.categoricallyExponentiable`. API: closed
under composition (Kerodon, Rem. 4.5.8.13, tag 02TZ), base change (Kerodon, Rem. 4.5.8.14, tag 02U0) and retracts
(Kerodon, Rem. 4.5.8.15, tag 02U1); every `C ⟶ Δ[0]` is exponentiable (Kerodon, Ex. 4.5.8.16, tag 02U2; §9.1, tag
01EE); isomorphisms are exponentiable; an exponentiable inner fibration of ∞-categories is an isofibration
(Kerodon, Rem. 4.5.8.12, tag 05J1), by reduction to a contractible Kan complex base through the interval of §9.2
and Kerodon, Cor. 4.4.3.14, tag 01D6. The reduction of the definition to the inner horn Λ[2, 1] ⊆ Δ[2] for inner
fibrations (Kerodon, Rem. 4.5.8.11, tag 02TY) is Part YonedaEmbedding §7.5 (tag 05NG).

*Needs:* §9.1 (tags 01E8, 01EE), §9.2; §8.3 (tag 01D6).

**10.8.4.** Prove the characterization of exponentiable morphisms by relative exponentials (Kerodon,
Prop. 4.5.8.18, tag 046Q; Cor. 4.5.8.19, tag 02U8). For a morphism `U : C ⟶ B` the following are equivalent:
(1) `U` is exponentiable; (2) for every isofibration of simplicial sets `V : D ⟶ E` the map
`Fun(C/B, D) ⟶ Fun(C/B, E)` is an isofibration of simplicial sets; (3) the same for every isofibration of
∞-categories `V`. In particular, for exponentiable `U` and an ∞-category `D` the projection
`π : Fun(C/B, D) ⟶ B` is an isofibration of simplicial sets, so `Fun(C/B, D)` is an ∞-category when `B` is. The
route: by §10.8.2 a lifting problem of a monic categorical equivalence `B'' ⟶ B'` over `B` against
`Fun(C/B, D) ⟶ Fun(C/B, E)` is a lifting problem of `C ×_B B'' ⟶ C ×_B B'` against `V`; base change preserves
monomorphisms, so (1) ⇒ (2) by the definition of isofibrations (§9.1, tag 01FV), and (3) ⇒ (1) by the lifting
characterization of monic categorical equivalences (§9.4, tag 02R2) after factoring `F` as a monomorphism
followed by a trivial Kan fibration, whose base changes are trivial Kan fibrations. The corollary is the case
`E = Δ[0]` with §10.8.1.

*Needs:* §10.8.2, §10.8.3; §9.1 (tag 01FV), §9.4 (tags 02R2, 01EG).

### Examples

- `Δ[1] ⟶ Δ[0]` is a homotopy equivalence of simplicial sets and not an equivalence of ∞-categories: a homotopy
  inverse in the sense of §9.1 requires natural isomorphisms, not natural transformations (Kerodon,
  Warning 4.5.1.14, tag 01E3).
- Minimal ∞-categories have poor closure properties: for a minimal ∞-category `C`, the ∞-categories
  `Fun(Δ[1], C)`, `C_{/x}` and `C_{x/}` need not be minimal, and an ∞-category equivalent to `C` need not be
  minimal (Kerodon, Warning 4.5.2.11, tag 03T8).
- The square with vertices `∅`, `{0}`, `{1}`, Δ[1] is a categorical pullback square which is not a homotopy
  pullback square; the square with vertices `{0}`, Δ[1], Δ[1], Δ[1] (identity maps on Δ[1], the inclusion of
  `{0}`) is a homotopy pullback square which is not a categorical pullback square (Kerodon, Exercise 4.5.3.13,
  tag 033A; Exercise 4.5.3.14, tag 033B).
- In a commutative square of ∞-categories whose vertical maps are isofibrations and whose bottom map is an
  equivalence, the top map is an equivalence only if it induces equivalences on fibers (§10.3.16), and the
  converse fails: for `∂Δ[1] ⟶ Δ[1]` over the identity of Δ[1], both vertical maps are isofibrations and the maps
  of fibers are isomorphisms, but `∂Δ[1] ⟶ Δ[1]` is not an equivalence (Kerodon, Warning 4.5.3.32, tag 01HL).
  For an inner fibration factored as an equivalence followed by an isofibration, the induced maps on fibers
  are fully faithful but need not be equivalences (Kerodon, Rem. 4.5.3.25, tag 0479; §14.3, tag 06SP).
- An inner anodyne map is a categorical equivalence, but a categorical equivalence which is a monomorphism need
  not be inner anodyne, and a weak homotopy equivalence need not be a categorical equivalence: for the
  simplicial set `X` obtained from Δ[2] by collapsing the edge `1 → 2`, the map `Δ[1] ⟶ X` classifying the image
  of the edge `0 → 1` is a categorical equivalence which is not inner anodyne (Kerodon, Warning 4.5.4.15,
  tag 01EK; Ex. 4.5.4.16, tag 01HD).
- The base change of an isofibration of simplicial sets along an arbitrary map is an isofibration, but base
  change does not preserve categorical equivalences: `N({0 < 2}) ⟶ Δ[2]` is an isofibration of ∞-categories
  whose base change along the categorical equivalence `Λ[2, 1] ⟶ Δ[2]` is `{0} ⊔ {2} ⟶ N({0 < 2})`, not a
  categorical equivalence; so it is not exponentiable (Kerodon, Warning 4.5.6.12, tag 01J1; Ex. 4.5.8.17,
  tag 02U4). For the same map, `Fun(C/B, Δ[1])` is not an ∞-category (Kerodon, Exercise 4.5.8.9, tag 02TW).
- The Postnikov tower `⋯ ⟶ π_{≤2}(X) ⟶ π_{≤1}(X) ⟶ π₀(X)` of a Kan complex and the weakly coskeletal tower are
  isofibrant diagrams; the coskeletal tower is not (Kerodon, Ex. 4.5.7.9, tag 0571; Variant 4.5.7.10, tag 0572;
  §3.8).

### Dependencies

Mathlib supplies the strict bicategory `SSet.QCat`, the pith of a bicategory, the enrichment of functor
categories in `SSet`, `MorphismProperty.functorCategory`, the bifibrant homotopy category of a model category
and Zorn's lemma. Tau Ceti supplies `Bicategory.Truncation`, `SSet.QCat.IsCategoricalEquivalence` with its
lemmas, `SSet.CategoricalFibration`, `SSet.core`, `SSet.isom`, the pointwise criterion and `SSet.ihomOver`. From
ModelCategoryTheory the layer uses Part ModelCategories §1.1.1 (Ken Brown's lemma), §3.1.2 and §3.2.2–§3.2.5
(homotopy cocartesian squares), §3.2.7 (homotopy cartesian squares: transposition, pasting, squares with two
parallel weak equivalences, invariance under levelwise weak equivalence), §3.3.3 and §3.3.4 (pushouts along
cofibrations in a left proper model category, pullbacks of weak equivalences between fibrant objects along
fibrations) and §6.1.2 (the injective structure); Part ReedyCategories §4.1.4, §4.2.3. From this Part it uses Layer
1 (§1.1: `hKan`, homotopy equivalences), Layer 2 (§2.1, §2.2: homotopy pullback and pushout squares of Kan
complexes), Layer 5 (§5.3, §5.4), Layer 8 (§8.1–§8.5) and Layer 9 (the definitions of §9.1, the interval of §9.2,
the Joyal model structure and its properties, §9.4, §9.5).

## Layer 11: The covariant and contravariant model structures

For every simplicial set `A` the layer constructs two model structures on `Over A`: the contravariant one, whose
fibrant objects are the right fibrations over `A`, and the covariant one, whose fibrant objects are the left
fibrations over `A`. Both are instances of the theorem of ModelCategoryTheory, Part CylinderModelStructures §2.2.1
and §3.1.1, for the cylinder `Δ[1] × −` and the right, respectively left, anodyne morphisms, sliced over `A`. The
layer then develops what that theorem gives in this instance: the weak equivalences and their fiberwise
description, final and initial maps, functoriality in `A`, proper and smooth maps with their base change formulas,
invariance under categorical equivalence, the comparison with the Joyal and Kan–Quillen structures and with the
definition by cones, and the simplicial enrichment.

Sources: Nguyen, *Covariant & contravariant homotopy theories*, §2–§3 and §4.1; Cisinski, §4.1, §4.4, §4.5.1,
§5.2.1, §5.2.14 and §5.3.1–§5.3.3; HTT §2.1.4, §2.2.3, §4.1.2 for statements. Left and right fibrations, left and
right anodyne morphisms and their exponentiation are those of §6 (Kerodon §4.2); they are realized by
`SSet.LeftFibration`, `SSet.RightFibration`, `SSet.leftAnodyneExtensions`, `SSet.rightAnodyneExtensions`. Every
model structure is a term; no instance of `ModelCategory (Over A)` is declared. Throughout, "over `A`" refers to
objects and morphisms of `Over A`, the fiber of `p : X ⟶ A` at a vertex `a` is `SSet.fiber p a`, and
`Fun_{/A}(X, Y)` is the simplicial set of maps over `A` of §1.1 (Kerodon, Constr. 3.1.3.7, tag 01AB).

### 11.1 The homotopical structures and the two model structures

**11.1.1.** Prove (Nguyen, Lemma 4.3; Cisinski, Lemma 3.1.3; Kerodon, Prop. 4.2.6.1, tag 00TE). The class
`SSet.rightAnodyneExtensions` is the smallest class of morphisms of `SSet` closed under pushouts, transfinite
compositions and retracts that contains the maps `(Δ[1] × ∂Δ[n]) ∪ ({1} × Δ[n]) ⟶ Δ[1] × Δ[n]`, `n ≥ 0`; the
class `SSet.leftAnodyneExtensions` is generated in the same way by the maps
`(Δ[1] × ∂Δ[n]) ∪ ({0} × Δ[n]) ⟶ Δ[1] × Δ[n]`. The route: the generators are right anodyne by the pushout-product
theorem (`SSet.rightAnodyneExtensions_unionProd_ι`); conversely a map with the right lifting property against
the generators has `ev₁ : Fun(Δ[1], X) ⟶ X ×_S Fun(Δ[1], S)` a trivial Kan fibration, hence is a right
fibration by §6.6 (tag 00TE), and `rightAnodyneExtensions = rightFibrations.llp`.

*Needs:* `SSet.rightAnodyneExtensions_unionProd_ι`, `SSet.leftAnodyneExtensions_unionProd_ι`,
`SSet.rightAnodyneExtensions_eq_llp_rlp`; §6.6 (tag 00T8).

**11.1.2.** Construct (Nguyen, 4.2, 4.4, Def. 2.9, Def. 2.11, Ex. 2.36). The right homotopical structure on
`SSet`: the exact cylinder `Δ[1] × −` for the weak factorization system (monomorphisms, trivial Kan fibrations),
with endpoints `∂₀`, `∂₁` the inclusions of `{0}`, `{1}`, together with the class of right anodyne morphisms as
class of right `Δ[1]`-anodyne extensions; and the left homotopical structure, with the same cylinder and the
left anodyne morphisms. To verify, for the right structure: the class is `llp(rlp(Λ))` for the small set `Λ` of
right horn inclusions; for every monomorphism `K ⟶ L` the map `(Δ[1] × K) ∪ ({1} × L) ⟶ Δ[1] × L` is right
anodyne; for every right anodyne `K ⟶ L` the map `(Δ[1] × K) ∪ (∂Δ[1] × L) ⟶ Δ[1] × L` is right anodyne.
API: the right structure is the one generated by the elementary homotopical datum `(Δ[1], ∅)`, by 11.1.1; its
fibrations are the right fibrations, its fibrant objects the Kan complexes (§8.2, tag 019D); the functor
`X ↦ Xᵒᵖ` exchanges the two structures, the cylinder `Δ[1] × −` being carried to itself by the isomorphism
`Δ[1]ᵒᵖ ≅ Δ[1]` that exchanges the endpoints.

*Needs:* ModelCategoryTheory, Part CylinderModelStructures §1.1.4, §1.2.1, §1.2.3; 11.1.1;
`SSet.rightAnodyneExtensions_pushoutObjObjι`, `SSet.leftAnodyneExtensions_pushoutObjObjι`,
`SSet.rightAnodyneExtensions_ι₁`, `SSet.leftAnodyneExtensions_ι₀`, `SSet.leftFibration_opFunctor_map_iff`.

**11.1.3.** Define (Nguyen, Def. 2.38, Def. 4.7; Cisinski, Thm 4.1.5; HTT, Def. 2.1.4.5, p. 68, Remark 2.1.4.12,
p. 71, where the definition is by cones, see 11.6.5). Let `A` be a simplicial set. A morphism `f : X ⟶ Y` of
`Over A` is a contravariant equivalence over `A` if for every right fibration `W ⟶ A` the map
`π₀ Fun_{/A}(Y, W) ⟶ π₀ Fun_{/A}(X, W)` induced by `f` is bijective. It is a covariant equivalence over `A` if
the same holds for every left fibration `W ⟶ A`. API: `π₀ Fun_{/A}(X, W)` is the set of maps `X ⟶ W` over `A`
modulo the equivalence relation generated by homotopies `Δ[1] × X ⟶ W` over `A`, and for `W ⟶ A` a right or
left fibration this relation is already an equivalence relation; both classes contain the isomorphisms, have
the two-out-of-three property and are closed under retracts; `f` is a contravariant equivalence over `A` if
and only if `fᵒᵖ` is a covariant equivalence over `Aᵒᵖ`; a homotopy equivalence over `A` (for homotopies
`Δ[1] × X ⟶ Y` over `A`) is both.

*Needs:* §1.1 (tag 01AB); §8.2 (tag 01GZ); ModelCategoryTheory, Part CylinderModelStructures §1.3.1.

**11.1.4.** Prove (Nguyen, Thm 3.3, Thm 4.5; Cisinski, Thm 4.1.5; HTT, Prop. 2.1.4.7, p. 69, Remark 2.1.4.12,
p. 71, Cor. 2.2.3.12, p. 85, Cor. 2.2.3.14, p. 86). For every simplicial set `A` there is a model structure
`SSet.contravariantModelCategory A : ModelCategory (Over A)`, the contravariant model structure, such that:
the cofibrations are the morphisms whose underlying map is a monomorphism; the weak equivalences are the
contravariant equivalences over `A`; an object `X ⟶ A` is fibrant if and only if it is a right fibration; a
morphism between fibrant objects is a fibration if and only if its underlying map is a right fibration; the
structure is combinatorial and left proper; it is the unique model structure on `Over A` with these
cofibrations and these fibrant objects. API: every morphism over `A` whose underlying map is right anodyne is
a trivial cofibration; every fibration has a right fibration as underlying map; a cofibration with fibrant
codomain is a weak equivalence if and only if it is right anodyne; a morphism with fibrant codomain whose
underlying map is a right fibration is a weak equivalence if and only if it is a trivial Kan fibration; a
cofibration is a weak equivalence if and only if it has the left lifting property against the right
fibrations `X ⟶ Y` with `Y ⟶ A` a right fibration; a weak equivalence between fibrant objects is a homotopy
equivalence over `A`; fibrant replacements are obtained by factoring `X ⟶ A` as a right anodyne morphism
followed by a right fibration (§6.4, tag 014S). The route: slice the right homotopical structure of 11.1.2
over `A` and apply the existence theorem; the uniqueness clause is the fact that a model structure is
determined by its cofibrations and its fibrant objects (ModelCategoryTheory, Part ModelCategories §2.3.2; Joyal, *The
theory of quasi-categories and its applications*, Prop. E.1.10; Riehl, *Categorical homotopy theory*,
Thm 15.3.1).

*Needs:* 11.1.2, 11.1.3; ModelCategoryTheory, Part CylinderModelStructures §2.1.2–§2.1.4, §2.2.1–§2.2.3, §3.1.1;
ModelCategoryTheory, Part ModelCategories §2.3.2, §3.3.1, §4.1.1.

**11.1.5.** Prove (Nguyen, Thm 4.5; Cisinski, Thm 4.4.14; HTT, Prop. 2.1.4.7, p. 69, Prop. 2.1.4.9, p. 70). For
every simplicial set `A` there is a model structure `SSet.covariantModelCategory A : ModelCategory (Over A)`,
the covariant model structure, with the statement and API of 11.1.4 in which right fibrations, right anodyne
morphisms and contravariant equivalences are replaced by left fibrations, left anodyne morphisms and
covariant equivalences. The route: the left homotopical structure of 11.1.2, sliced over `A`.

*Needs:* 11.1.2, 11.1.3; ModelCategoryTheory, Part CylinderModelStructures §2.2.1, §3.1.1.

**11.1.6.** Prove (Cisinski, 4.4.19, proof of Thm 4.4.14; HTT, Remark 2.1.4.12, p. 71). The equivalence of
categories `Over A ≌ Over Aᵒᵖ` induced by `SSet.opFunctor` carries the covariant model structure over `A` to
the contravariant model structure over `Aᵒᵖ`: it preserves and reflects cofibrations, weak equivalences and
fibrations. The route: it carries monomorphisms to monomorphisms and left fibrations to right fibrations, and
11.1.3; then uniqueness in 11.1.4.

*Needs:* 11.1.4, 11.1.5; `SSet.opFunctor`, `SSet.leftFibration_opFunctor_map_iff`,
`SSet.rightFibration_opFunctor_map_iff`.

**11.1.7.** Prove (Cisinski, 4.1.6, 4.4.21.2). Under the equivalence `Over Δ[0] ≌ SSet`, the contravariant and
the covariant model structures over `Δ[0]` both coincide with the Kan–Quillen model structure: the
contravariant and the covariant equivalences over `Δ[0]` are the weak homotopy equivalences
(`SSet.IsWeakHomotopyEquivalence`). The route: the three structures have the monomorphisms as cofibrations and
the Kan complexes as fibrant objects (§8.2, tag 019D), and a model structure is determined by these.

*Needs:* 11.1.4, 11.1.5; ModelCategoryTheory, Part KanQuillen §1.2.1, Part ModelCategories §2.3.2; §8.2 (tag 019D).

### 11.2 Weak equivalences

**11.2.1.** Prove (Cisinski, Prop. 4.1.13, Prop. 4.1.14). Let `G ⟶ A` be a right fibration. (a) For every
monomorphism `X ⟶ X′` over `A` the restriction map `Fun_{/A}(X′, G) ⟶ Fun_{/A}(X, G)` is a Kan fibration between
Kan complexes; it is a trivial Kan fibration if `X ⟶ X′` is right anodyne. (b) The functor `Fun_{/A}(−, G)` is
a left Quillen functor from the contravariant model structure over `A` to the opposite of the Kan–Quillen
model structure; hence it carries every contravariant equivalence over `A` to a homotopy equivalence of Kan
complexes. The same holds for a left fibration `G ⟶ A`, left anodyne morphisms and the covariant structure.
The route: (a) the restriction map is a pullback of `Fun(X′, G) ⟶ Fun(X, G) ×_{Fun(X, A)} Fun(X′, A)`, a right
fibration by §6.5 (tag 00TP) and a trivial Kan fibration in the anodyne case (tag 0154), and a right fibration
over a Kan complex is a Kan fibration (§8.3, tag 01NV); (b) from (a) by the left Quillen criterion.

*Needs:* §6.5 (tag 0152); §8.2 (tag 01GZ); §8.3 (tag 01NV; `SSet.RightFibration.fibration_of_kanComplex`);
ModelCategoryTheory, Part CylinderModelStructures §2.2.4; 11.1.4.

**11.2.2.** Prove (Cisinski, Thm 4.1.16, (i) ⇔ (iii), with 4.4.8.1). (a) A morphism `f : X ⟶ Y` over `A` is a
contravariant equivalence over `A` if and only if for every right fibration `G ⟶ A` the map
`Fun_{/A}(Y, G) ⟶ Fun_{/A}(X, G)` is a homotopy equivalence of Kan complexes. (b) A morphism `φ : F ⟶ G`
between right fibrations over `A` is a contravariant equivalence if and only if for every `X` over `A` the
map `Fun_{/A}(X, F) ⟶ Fun_{/A}(X, G)` is a homotopy equivalence of Kan complexes. (c) For `X` over `A` and a right
fibration `G ⟶ A`, the set of morphisms from `X` to `G` in a localization of `Over A` at the contravariant
equivalences is `π₀ Fun_{/A}(X, G)`. Dually for the covariant structure. The route: (a) from 11.2.1 (b) and
11.1.3; (b) `Fun_{/A}(X, −)` preserves trivial Kan fibrations and homotopies over `A`, and 11.1.4; (c) all
objects are cofibrant and `Δ[1] × X` is a cylinder object.

*Needs:* 11.2.1, 11.1.4.

**11.2.3.** Prove (Cisinski, Thm 4.1.16, (i) ⇔ (ii), Thm 4.4.14; HTT, Cor. 2.2.3.13, p. 86). Let `φ : F ⟶ G` be
a morphism over `A` between right fibrations over `A`. Then `φ` is a contravariant equivalence over `A` if
and only if for every vertex `a` of `A` the map of fibers `F_a ⟶ G_a` is a homotopy equivalence of Kan
complexes. The same holds for left fibrations and covariant equivalences. The route: factor `φ` as a right
anodyne `i : F ⟶ F′` followed by a right fibration `p : F′ ⟶ G`. The morphism `i` is a weak equivalence between
fibrant objects, hence a homotopy equivalence over `A` for the cylinder of the structure (ModelCategoryTheory,
Part CylinderModelStructures §2.2.3: a weak equivalence between fibrant objects is a homotopy equivalence for the
cylinder; Cisinski, Prop. 2.4.26), hence a homotopy equivalence on every fiber. So `φ`
is a fiberwise equivalence if and only if `p` is, and `φ` is a weak equivalence if and only if `p` is, that
is, if and only if `p` is a trivial Kan fibration (11.1.4). A right fibration between right fibrations over
`A` is a trivial Kan fibration if and only if it is a weak homotopy equivalence on fibers
(`SSet.RightFibration.rlp_monomorphisms_iff_forall_isWeakHomotopyEquivalence_fiber_map`).

*Needs:* 11.1.4; `SSet.RightFibration.rlp_monomorphisms_iff_forall_isWeakHomotopyEquivalence_fiber_map`,
`SSet.LeftFibration.rlp_monomorphisms_iff_forall_isWeakHomotopyEquivalence_fiber_map`,
`SSet.fiber.kanComplex_of_rightFibration`; §8.2 (tag 019E, tag 01NU).

**11.2.4.** Prove (Cisinski, Cor. 4.1.17). The contravariant equivalences over `A`, and the covariant
equivalences over `A`, are closed under small filtered colimits in the arrow category of `Over A`. The
route: the factorization (right anodyne, right fibration) produced by the small object argument for the right
horn inclusions commutes with filtered colimits, right fibrations are closed under filtered colimits (§6.1,
tag 014Q), fibers commute with filtered colimits; conclude by 11.2.3 and the stability of weak homotopy
equivalences under filtered colimits.

*Needs:* 11.2.3; §6.1 (tag 014Q); §6.4 (tag 014S); ModelCategoryTheory, Part KanQuillen §3.3.2;
ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2.

### 11.3 Final and initial maps

**11.3.1.** Define (Cisinski, Def. 4.1.8, Def. 4.4.13; Nguyen, Def. 3.5, Def. 4.10, Remark 3.6). A morphism of
simplicial sets `f : X ⟶ Y` is final if for every simplicial set `A` and every morphism `p : Y ⟶ A`, the morphism
`f : (X, f ≫ p) ⟶ (Y, p)` is a contravariant equivalence over `A`. It is initial if in the same situation it is
always a covariant equivalence over `A`. Since the contravariant model structure over `A` (11.1.4) is the sliced
structure of ModelCategoryTheory, Part CylinderModelStructures §3.1.1 for the right homotopical structure of
11.1.2, these are the final and initial maps of Part CylinderModelStructures §3.2.1 for that structure and its left
counterpart. (HTT: cofinal means final. Cisinski: cofinal means initial. Part LimitsAndKanExtensions §2.1 (tag
02N0) defines right cofinal and left cofinal morphisms by the criterion of 11.3.5 and proves the agreement with
final and initial.) API: `f` is final if and only if `fᵒᵖ` is initial; isomorphisms are final and initial; both
classes are closed under retracts; a vertex `x` of `X` is called final (initial) if `Δ[0] ⟶ X` is a final (initial)
map.

*Needs:* 11.1.2, 11.1.3, 11.1.4, 11.1.6; ModelCategoryTheory, Part CylinderModelStructures §3.1.1, §3.2.1.

**11.3.2.** Prove (Cisinski, Cor. 4.1.9, first part; Nguyen, Lemma 3.8; HTT, Prop. 4.1.2.1, p. 228). (a) A
monomorphism of simplicial sets is final if and only if it is right anodyne; equivalently, if and only if it
is a trivial cofibration of the contravariant model structure over its codomain. (b) A right fibration is
final if and only if it is a trivial Kan fibration. Dually: initial monomorphisms are the left anodyne
morphisms, and an initial left fibration is a trivial Kan fibration. The route: the general statement for
sliced homotopical structures, with 11.1.4.

*Needs:* 11.3.1, 11.1.4; ModelCategoryTheory, Part CylinderModelStructures §3.2.1–§3.2.3.

**11.3.3.** Prove (Cisinski, Cor. 4.1.9, second part, Cor. 4.1.10; Nguyen, Prop. 3.9, Prop. 3.11; HTT,
Prop. 4.1.1.3, p. 223, Cor. 4.1.1.12, p. 228, Cor. 4.1.2.2, p. 229). (a) Final maps are closed under
composition. (b) Right cancellation: if `f : X ⟶ Y` is final and `g : Y ⟶ Z` is any morphism, then `g` is
final if and only if `f ≫ g` is final. (c) A morphism is final if and only if it factors as a right anodyne
morphism followed by a trivial Kan fibration. (d) The class of final maps is the smallest class of morphisms
that contains the right anodyne morphisms, is closed under composition and satisfies: `f` and `f ≫ g` in the
class imply `g` in the class. (e) If `f` and `g` are composable monomorphisms and `f` is right anodyne, then
`g` is right anodyne if and only if `f ≫ g` is. Dually for initial maps and left anodyne morphisms. The
route: the general statements for sliced homotopical structures.

*Needs:* 11.3.2; ModelCategoryTheory, Part CylinderModelStructures §3.2.1–§3.2.3.

**11.3.4.** Prove (Cisinski, Prop. 4.1.11; HTT, Prop. 4.1.2.5, p. 230). Let `f : X ⟶ Y` be a morphism of
simplicial sets and `p : Y ⟶ A` a right fibration. Then `f` is final if and only if `f : (X, f ≫ p) ⟶ (Y, p)`
is a contravariant equivalence over `A`. In particular `f` is final if and only if it is a contravariant
equivalence over `Y`, that is, if and only if `(X, f)` is weakly equivalent to the terminal object of
`Over Y`. Dually for initial maps and left fibrations. The route: factor `f` as a right anodyne morphism
followed by a right fibration `q`; `q` is a weak equivalence between fibrant objects over `A`, hence a trivial
Kan fibration by 11.1.4; conclude by 11.3.3 (c).

*Needs:* 11.3.3, 11.1.4.

**11.3.5.** Prove (Cisinski, Prop. 4.1.14, Prop. 4.1.11; Kerodon, Def. 7.2.1.1, tag 02N1, for the form of the
criterion). A morphism `f : A ⟶ B` of simplicial sets is final if and only if for every right fibration
`E ⟶ B` the restriction map `Fun_{/B}(B, E) ⟶ Fun_{/B}(A, E)` is a homotopy equivalence of Kan complexes. It is
initial if and only if the same holds for every left fibration `E ⟶ B`. The route: 11.3.4 for `p = 𝟙 B` and
11.2.2 (a).

*Needs:* 11.3.4, 11.2.2.

**11.3.6.** Prove (HTT, Prop. 4.1.1.3 (3), p. 223, Cor. 4.1.2.6, p. 230, Cor. 4.1.2.7, p. 230, Cor. 4.1.1.13;
Cisinski, Prop. 4.4.12 for products). (a) Every final map and every initial map is a weak homotopy
equivalence. (b) If `f : X ⟶ Y` is final then `f × 𝟙 K : X × K ⟶ Y × K` is final for every simplicial set `K`.
(c) In a pushout square in which `f : X ⟶ Y` is final and `f` or the map `X ⟶ X′` is a monomorphism, the
pushout `X′ ⟶ Y′` of `f` is final. (d) Final maps are closed under small coproducts and small filtered
colimits in the arrow category. Dually for initial maps. The route: (a) push forward along `Y ⟶ Δ[0]` and use
11.1.7; (b) by 11.3.3 (c), since right anodyne morphisms and trivial Kan fibrations are stable under `− × K`;
(c) left properness of the contravariant structure over `Y′` and 11.3.4; (d) 11.3.3 (c) and 11.2.4.

*Needs:* 11.3.3, 11.3.4, 11.1.7, 11.2.4; `SSet.rightAnodyneExtensions.whiskerRight`.

### 11.4 Functoriality in the base, proper and smooth maps

For `p : A ⟶ B`, `p_! : Over A ⥤ Over B` is `Over.map p`, its right adjoint `p^*` is `Over.pullback p`, and
`p_*` is the right adjoint of `p^*`.

**11.4.1.** Prove (Cisinski, Prop. 4.4.6, Prop. 4.4.17; HTT, Prop. 2.1.4.10, p. 71). For every morphism
`p : A ⟶ B` of simplicial sets, `p_! ⊣ p^*` is a Quillen adjunction for the contravariant model structures and
for the covariant model structures. API: `p_!` preserves all weak equivalences; `(p ≫ q)_! = p_! ⋙ q_!`; the
right derived functor of `p^*` is computed on right (left) fibrations by pullback. The route: `p_!` preserves
colimits, monomorphisms and right (left) anodyne morphisms; left Quillen criterion.

*Needs:* 11.1.4, 11.1.5; ModelCategoryTheory, Part CylinderModelStructures §2.2.4; ModelCategoryTheory, Part
ModelCategories §2.1.1, §2.1.3.

**11.4.2.** Define (Cisinski, Def. 4.4.1, Def. 4.4.15; Nguyen, Def. 3.12, 4.11, Remark 3.13). A morphism
`p : A ⟶ B` of simplicial sets is proper if for all cartesian squares `A″ ⟶ A′ ⟶ A` over `B″ ⟶ B′ ⟶ B`
(with `v′ : B″ ⟶ B′`, `u′ : A″ ⟶ A′` its pullback), `u′` is final whenever `v′` is final. It is smooth if in the
same situation `u′` is initial whenever `v′` is initial. (HTT calls smooth what is called proper here.) API
(Cisinski, Prop. 4.4.2): proper morphisms and smooth morphisms are closed under composition and base change
and contain the isomorphisms; `p` is proper if and only if `pᵒᵖ` is smooth.

*Needs:* 11.3.1.

**11.4.3.** Prove (Cisinski, Prop. 4.4.4; HTT, Prop. 4.1.2.8, p. 231). For `p : A ⟶ B` the following are
equivalent: (i) `p` is proper; (ii) in the situation of 11.4.2, `u′` is right anodyne whenever `v′` is right
anodyne; (iii) in the situation of 11.4.2, `u′` is right anodyne whenever `v′` is a right horn inclusion
`Λ[n, k] ⟶ Δ[n]`, `0 < k ≤ n`; (iv) in the situation of 11.4.2 with `B″ = Δ[0]`, `u′` is final whenever
`v′` is final. Dually for smooth morphisms with left anodyne morphisms and left horn inclusions. The route
(Cisinski): (i) ⇔ (ii) by 11.3.2 and 11.3.3 (c); (iii) ⇒ (i) by saturation of the monomorphisms `v′` with
universally final pullback and 11.3.3 (d); (iv) ⇒ (iii) because the vertex `n` is final in `Λ[n, k]` and in
`Δ[n]` (§6.4, tags 05HW, 05HX, in dual form) and 11.3.3 (b).

*Needs:* 11.4.2, 11.3.2, 11.3.3; §6.4 (tag 014S).

**11.4.4.** Prove (Cisinski, Prop. 4.4.11, Remark 4.4.16; Nguyen, Prop. 4.12; HTT, Prop. 4.1.2.15, p. 234, for
the statement). Every left fibration is proper and every right fibration is smooth. The route (Nguyen): by
11.4.3 and right cancellation it suffices that the pullback of `{1} × K ⟶ Δ[1] × K` along a left fibration is
right anodyne; this inclusion is a right deformation retract, its pullback along a left fibration is a
monomorphism and hence a right deformation retract, and right deformation retracts are right anodyne.

*Needs:* 11.4.3, 11.1.1; ModelCategoryTheory, Part CylinderModelStructures §1.3.4, §3.3.2.

**11.4.5.** Prove (Cisinski, Prop. 4.4.12, Remark 4.4.16). For all simplicial sets `A`, `B` the projection
`A × B ⟶ B` is proper and smooth. The route: reduce to `B = Δ[0]` by base change; 11.4.3 (iii) and the
pushout-product theorem.

*Needs:* 11.4.3; `SSet.rightAnodyneExtensions.whiskerLeft`, `SSet.leftAnodyneExtensions.whiskerLeft`.

**11.4.6.** Prove (Cisinski, Prop. 4.4.7, Prop. 4.4.18, 4.4.8.3; HTT, Prop. 4.1.2.8 (2), (3), p. 231). If
`p : A ⟶ B` is proper, then `p^* ⊣ p_*` is a Quillen adjunction for the contravariant model structures, and
`p^*` preserves contravariant equivalences. If `p` is smooth, the same holds for the covariant model
structures. The route: `p^*` preserves colimits, monomorphisms and, by 11.4.3 (ii), right anodyne morphisms.

*Needs:* 11.4.3; ModelCategoryTheory, Part CylinderModelStructures §2.2.4.

**11.4.7.** Prove (Cisinski, Cor. 4.4.25, Thm 4.4.24, Lemma 4.4.22, Lemma 4.4.23; dually Cor. 4.4.27,
Thm 4.4.26). Proper base change. Let `p : A ⟶ B` be proper, `X ⟶ A` and `Y ⟶ B` left fibrations and `f : X ⟶ Y`
an initial map over `p`. Then for every `v : B′ ⟶ B` the induced map `B′ ×_B X ⟶ B′ ×_B Y` is initial.
Equivalently: for the cartesian square with `u : A′ ⟶ A`, `q : A′ ⟶ B′`, the base change transformation
`L q_! ∘ R u^* ⟶ R v^* ∘ L p_!` between the derived functors of the covariant model structures is an
isomorphism. Dually, for `p` smooth, right fibrations and final maps, and the contravariant structures. The
route (Cisinski): by 11.2.3 it suffices to compare fibers over vertices of `B′`, which reduces to
`B′ = Δ[0]`; factor a vertex `a : Δ[0] ⟶ B` as a right anodyne map into a right fibration `R ⟶ B`; pullback
along `R ⟶ B` preserves initial maps (11.4.4), and pullback of the right anodyne `Δ[0] ⟶ R` along the proper
maps `A ×_B R ⟶ R` and `Y ×_B R ⟶ R` is right anodyne, hence a weak homotopy equivalence (11.3.6).

*Needs:* 11.4.2–11.4.4, 11.2.3, 11.3.6, 11.4.1.

**11.4.8.** Prove (Cisinski, Cor. 4.4.9, Cor. 4.4.20). Let `p : A ⟶ B` be proper and `v : B′ ⟶ B` any morphism,
with pullback square `u : A′ ⟶ A`, `q : A′ ⟶ B′`. Then the base change transformation
`L u_! ∘ R q^* ⟶ R p^* ∘ L v_!` between the derived functors of the contravariant model structures is an
isomorphism. Dually for `p` smooth and the covariant structures. The route: `p^*` and `q^*` preserve weak
equivalences (11.4.6), and `u_! q^* ≅ p^* v_!` holds before deriving.

*Needs:* 11.4.6, 11.4.1.

**11.4.9.** Prove (Cisinski, Cor. 4.4.28). Let `f : X ⟶ Y` be a morphism over `A` with `X ⟶ A` and `Y ⟶ A`
proper. Then `f` is a covariant equivalence over `A` if and only if `X_a ⟶ Y_a` is a weak homotopy
equivalence for every vertex `a` of `A`. If `X ⟶ A` and `Y ⟶ A` are smooth, the same holds for contravariant
equivalences. The route (Cisinski): replace `Y` and then `X` by left fibrations along initial maps; these are
fiberwise weak homotopy equivalences by 11.4.7; conclude by 11.2.3.

*Needs:* 11.4.7, 11.2.3.

**11.4.10.** Construct (Cisinski, 4.4.29, Prop. 4.4.33). The pairing `⟨E, F⟩ := X ×_A Y` for `E = (X ⟶ A)`,
`F = (Y ⟶ A)`, a functor `Over A × Over A ⥤ SSet`. To prove: (a) if `E` is a right fibration, `⟨E, −⟩` is left
Quillen from the covariant structure over `A` to the Kan–Quillen structure; if `F` is a left fibration,
`⟨−, F⟩` is left Quillen from the contravariant structure; (b) hence the pairing has a total right derived
functor `R⟨−, −⟩` on (contravariant, covariant) weak equivalences, computed by `⟨E, F⟩` as soon as `E` is a
right fibration or `F` is a left fibration; (c) for a vertex `a` and a right fibration `E`,
`⟨E, (Δ[0], a)⟩ = E_a`; (d) for `u : A ⟶ B`, `⟨E, u^* F⟩ = ⟨u_! E, F⟩`, hence
`R⟨E, R u^* F⟩ ≅ R⟨L u_! E, F⟩` and `R⟨F′, L u_! E′⟩ ≅ R⟨R u^* F′, E′⟩`. The route: (a) is 11.4.4 and 11.4.6 in
the form: pullback along a right fibration preserves left anodyne morphisms.

*Needs:* 11.4.4, 11.4.6, 11.1.7; ModelCategoryTheory, Part ModelCategories §1.3.1.

**11.4.11.** Prove (Cisinski, Prop. 4.4.30, 4.4.29.7). For a morphism `φ : F ⟶ G` over `A` the following are
equivalent: (i) `φ` is a covariant equivalence; (ii) for every right fibration `E ⟶ A`, `X_E ×_A F ⟶ X_E ×_A G`
is a weak homotopy equivalence; (iii) for every vertex `a` of `A` and one (equivalently every) factorization
of `a : Δ[0] ⟶ A` as a right anodyne map followed by a right fibration `R_a ⟶ A`, the map
`R_a ×_A F ⟶ R_a ×_A G` is a weak homotopy equivalence. Dually for contravariant equivalences, left
fibrations and left anodyne maps. The route: for `F` a left fibration `F_a ⟶ R_a ×_A F` is right anodyne
(11.4.4); in general replace `F` by a left fibration along a left anodyne map, whose pullback to `R_a` is
left anodyne; then 11.2.3.

*Needs:* 11.4.10, 11.4.4, 11.2.3.

**11.4.12.** Prove (Cisinski, Prop. 4.4.34). A morphism `p : A ⟶ B` is proper if and only if the conclusion of
11.4.7 holds for every base change of `p`, if and only if the conclusion of 11.4.8 holds for every base
change of `p`. The route: Cisinski's, through 11.4.10 (d) and 11.4.11.

*Needs:* 11.4.7, 11.4.8, 11.4.10, 11.4.11.

**11.4.13.** Prove (Cisinski, Prop. 4.5.1). For `u : A ⟶ B` the following are equivalent: (i) the derived unit
`E ⟶ R u^* L u_! E` is an isomorphism for every object of the contravariant homotopy category over `A`; (ii)
it is an isomorphism for every `E = (Δ[0], a)`, `a` a vertex of `A`; (iii) the derived unit of the covariant
structures is an isomorphism for every object. The route: 11.4.10 (d) and 11.4.11.

*Needs:* 11.4.10, 11.4.11, 11.4.1.

### 11.5 Invariance under categorical equivalence

**11.5.1.** Prove (Cisinski, proof of Thm 5.2.14, part (iii), Remark 4.5.7, Cor. 4.5.6). If `q : A ⟶ B` is a
trivial Kan fibration, then `q_! ⊣ q^*` is a Quillen equivalence for the contravariant and for the covariant
model structures. Consequently the same holds for every equivalence of ∞-categories. The route: `q` is a left
and a right fibration, so `q^*` preserves weak equivalences (11.4.4, 11.4.6); `q^*` reflects weak equivalences
between fibrant objects by 11.2.3 since `q` is surjective on vertices; the unit `X ⟶ A ×_B X` is a section
of a trivial Kan fibration, hence a left and right deformation retract, hence a weak equivalence. For an
equivalence of ∞-categories use Ken Brown's factorization in the Joyal model structure into a section of a
trivial Kan fibration followed by a trivial Kan fibration, and two-out-of-three for Quillen equivalences.

*Needs:* 11.4.1, 11.4.4, 11.4.6, 11.2.3; ModelCategoryTheory, Part CylinderModelStructures §1.3.3, §1.3.4, §3.3.2;
ModelCategoryTheory, Part ModelCategories §2.2.1; §9.4 (the Joyal model structure; its fibrant objects are the
∞-categories).

**11.5.2.** Prove (Cisinski, Prop. 5.2.1, Cor. 5.2.2). For `0 < k < n` and `i : Λ[n, k] ⟶ Δ[n]`, `i_! ⊣ i^*` is a
Quillen equivalence for the contravariant and for the covariant model structures. Consequently, for every
right fibration `Y ⟶ Δ[n]` the inclusion `Λ[n, k] ×_{Δ[n]} Y ⟶ Y` is right anodyne, and for every left
fibration it is left anodyne. The route (Cisinski): `R i^*` is conservative by 11.2.3 because `i` is
bijective on vertices; by 11.4.13 it suffices that the derived unit is an isomorphism on each `(Δ[0], a)`; a
fibrant replacement of `a` over `Δ[n]` is the face `Δ[{0, …, a}]`, a right fibration into `Δ[n]` in which `a`
is final, and `a` is final in `Λ[n, k] ∩ Δ[{0, …, a}]`, which is `Δ[{0, …, a}]` for `a < n` and `Λ[n, k]` for
`a = n` (§6.4, tag 05HW in dual form). The consequence is 11.3.4 applied to the derived counit.

*Needs:* 11.4.13, 11.2.3, 11.3.4; §6.4 (tags 05HW, 05HX).

**11.5.3.** Prove (Cisinski, proof of Thm 5.2.14, part (ii)). Let `i : A ⟶ B` be inner anodyne. (a) For every
right fibration `Y ⟶ B` the inclusion `A ×_B Y ⟶ Y` is right anodyne; for every left fibration it is left
anodyne. (b) For every right fibration `X ⟶ A` there are a right fibration `Y ⟶ B` and a right anodyne
morphism `X ⟶ A ×_B Y` over `A`; dually for left fibrations. The route: (a) the class of monomorphisms
`j : K ⟶ L` such that for every right fibration `Y ⟶ L` the inclusion `K ×_L Y ⟶ Y` is right anodyne is
saturated, because pullback along `Y ⟶ L` preserves pushouts and transfinite compositions of monomorphisms
(universality of colimits in `SSet`), and it contains the inner horn inclusions by 11.5.2. (b) By the small
object argument `i` is a retract, under `A`, of a transfinite composition of pushouts of coproducts of inner
horn inclusions, and (b) passes to such retracts by pulling `Y` back along the section. Three steps remain.

Step 1, a pushout. Let `h : Λ ⟶ Δ` be a coproduct of inner horn inclusions, `u : Λ ⟶ A` a map, `B = A ⊔_Λ Δ`
with `v : Δ ⟶ B`. Since `Over` of a coproduct is the product of the slices, 11.5.2 gives that `h_! ⊣ h^*` is a
Quillen equivalence. Put `Z_0 = X`. Given a right fibration `Z_n ⟶ A` (and, for `n > 0`, a right fibration
`F_{n−1} ⟶ Δ` with a monomorphism `h^* F_{n−1} ⟶ u^* Z_n` over `Λ`), let `P_n` be the pushout of `F_{n−1}` and
`u^* Z_n` along `h^* F_{n−1}` (for `n = 0`, `P_0 = u^* Z_0`), regarded over `Δ`, and let `P_n ⟶ F_n` be a right
anodyne map to a right fibration over `Δ` (11.1.4). The map `u^* Z_n ⟶ P_n` is a pushout of `h^* F_{n−1} ⟶ F_{n−1}`,
right anodyne by 11.5.2, so `u^* Z_n ⟶ F_n` is right anodyne over `Δ`, and the induced monomorphism
`u^* Z_n ⟶ h^* F_n` is the derived unit of the Quillen equivalence at `u^* Z_n`, hence a contravariant
equivalence over `Λ`, hence right anodyne (11.3.2). Let `Q_n` be the pushout of `Z_n` and `h^* F_n` along
`u^* Z_n`, regarded over `A`, and `Q_n ⟶ Z_{n+1}` a right anodyne map to a right fibration over `A`. Then
`Z_n ⟶ Z_{n+1}` is right anodyne, and `h^* F_n ⟶ u^* Z_{n+1}` is a monomorphism (on the complement of `u^* Z_n`
the map `h^* F_n ⟶ Q_n` is injective, and on `u^* Z_n = Λ ×_A Z_n` the pair of the projection to `Λ` and the map
to `Z_n` is injective). The squares defining `P_n` and `Q_n` show that the monomorphisms
`u^* Z_n ⟶ h^* F_n ⟶ u^* Z_{n+1} ⟶ h^* F_{n+1}` over `Λ` are compatible with `u^*(Z_n ⟶ Z_{n+1})` and
`h^*(F_n ⟶ F_{n+1})`. The colimits `Z_∞ ⟶ A` and `F_∞ ⟶ Δ` are right fibrations (§6.1, tag 014Q), and since
pullbacks commute with filtered colimits `u^* Z_∞ ≅ h^* F_∞` over `Λ`. Let `Y` be the pushout of `Z_∞` and
`F_∞` along this simplicial set, with its map to `B`. Because `h` is a monomorphism the pushout square
defining `B` is a van Kampen square (Mathlib's `Adhesive` structure on `SSet`, as in §2.4, tag 011R), so
`A ×_B Y ≅ Z_∞` and `Δ ×_B Y ≅ F_∞`. Every simplex of `B` factors through `A` or through `Δ`, so the base
change of `Y ⟶ B` to every simplex is a right fibration and `Y ⟶ B` is a right fibration (§6.1, tag 014P).
Finally `X = Z_0 ⟶ Z_∞ ≅ A ×_B Y` is right anodyne.

Step 2, a monomorphism between right fibrations over the same base which is a contravariant equivalence is a
fiberwise homotopy equivalence (11.2.3) and stays one after any base change; being a monomorphism into a
fibrant object it is right anodyne (11.3.2).

Step 3, a transfinite composition `A = A_0 ⟶ A_1 ⟶ ⋯ ⟶ A_λ = B` of maps as in Step 1. Construct by transfinite
recursion right fibrations `Y_α ⟶ A_α` and right anodyne monomorphisms `Y_α ⟶ A_α ×_{A_β} Y_β` for `α ≤ β`,
compatible with composition: at successors by Step 1, the maps from earlier stages being right anodyne by
Step 2; at a limit ordinal `Y_β = colim_{α < β} Y_α`, which is a right fibration over `A_β = colim A_α` because
the maps `A_α ⟶ A_β` are monomorphisms and horns and simplices are finite, and
`A_α ×_{A_β} Y_β = colim_γ A_α ×_{A_γ} Y_γ` receives `Y_α` by a transfinite composition of right anodyne maps.
Then `Y = Y_λ` and `X = Y_0 ⟶ A ×_B Y` is right anodyne.

*Needs:* 11.5.2, 11.2.3, 11.3.2, 11.1.4; §2.4 (tag 011R); §6.1 (tags 014P, 014Q); §5.3 (tag 01BM); Mathlib `Adhesive`;
ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2.

**11.5.4.** Prove (HTT, Remark 2.1.4.11, p. 71; Cisinski, Thm 5.2.14). If `f : A ⟶ B` is a categorical
equivalence of simplicial sets, then `f_! ⊣ f^*` is a Quillen equivalence for the contravariant model
structures and for the covariant model structures. The route: for `i` inner anodyne, 11.5.3 (a) says that
the derived counit is an isomorphism and 11.5.3 (b) that `R i^*` is essentially surjective, so `i_! ⊣ i^*` is
a Quillen equivalence. In general choose inner anodyne maps `A ⟶ A′`, `B ⟶ B′` into ∞-categories and
`f′ : A′ ⟶ B′` compatible with `f`; `f′` is an equivalence of ∞-categories; conclude by 11.5.1 and
two-out-of-three (Cisinski, Prop. 3.6.2).

*Needs:* 11.5.1, 11.5.3; §9.1 (tag 01E8); §9.4; ModelCategoryTheory, Part ModelCategories §2.2.1.

**11.5.5.** Prove (Cisinski, Prop. 5.3.1, Cor. 5.3.2; Kerodon, Cor. 7.2.1.13, tag 02NC, for the statement).
Every categorical equivalence of simplicial sets is final and initial. If `i : A′ ⟶ A` and `j : B ⟶ B′` are
categorical equivalences, a morphism `f : A ⟶ B` is final if and only if `i ≫ f ≫ j` is final. In particular
a monomorphism that is a categorical equivalence is left anodyne and right anodyne. The route: for a
categorical equivalence `u : X ⟶ Y`, the derived counit of `u_! ⊣ u^*` at the terminal object of `Over Y` is
the class of `u : (X, u) ⟶ (Y, 𝟙)`; it is an isomorphism by 11.5.4; conclude by 11.3.4. The second statement:
right cancellation for `i`, and `L j_!` is an equivalence carrying `f` to `f ≫ j`.

*Needs:* 11.5.4, 11.3.4, 11.3.3, 11.3.2.

**11.5.6.** Prove (Cisinski, Cor. 5.3.3; HTT, Prop. 3.3.1.7, p. 209, in the case of left and right
fibrations). Every left fibration and every right fibration of simplicial sets is an isofibration of
simplicial sets in the sense of §9.1 (tag 01FV): it has the right lifting property against every
monomorphism that is a categorical equivalence. The route: 11.5.5.

*Needs:* 11.5.5; §9.1 (tag 01FV).

### 11.6 Comparison with the Joyal and Kan–Quillen structures and with cones

**11.6.1.** Prove (Cisinski, Prop. 4.1.7, Prop. 5.3.1, Cor. 5.3.3). For every simplicial set `A`, the identity
functor of `Over A` is a left Quillen functor from the model structure induced on `Over A` by the Joyal model
structure to the contravariant model structure over `A`, and to the covariant model structure over `A`, and
it preserves all weak equivalences: the three structures have the same cofibrations, and every morphism over
`A` whose underlying map is a categorical equivalence is a contravariant and a covariant equivalence over
`A`. Thus the contravariant (covariant) structure is a left Bousfield localization of the sliced Joyal
structure; its fibrant objects are the right (left) fibrations over `A`, all of which are fibrant for the
sliced Joyal structure. API: for the interval `J` of §9.2 (`SSet.coherentIso`) and every monomorphism `K ⟶ L`,
the maps `(J × K) ∪ ({ε} × L) ⟶ J × L`, `ε = 0, 1`, are left and right anodyne (Cisinski, Prop. 4.1.7). The
route: 11.5.5 and 11.5.6.

*Needs:* 11.5.5, 11.5.6, 11.1.4, 11.1.5; §9.4; `HomotopicalAlgebra.ModelCategory.over`.

**11.6.2.** Prove (Cisinski, 4.1.6, §4.6 introduction; HTT, Cor. 4.1.2.6, p. 230). Let `A` be a Kan complex.
Then the contravariant model structure over `A`, the covariant model structure over `A` and the model
structure induced on `Over A` by the Kan–Quillen model structure coincide: the contravariant and covariant
equivalences over `A` are the morphisms whose underlying map is a weak homotopy equivalence. Consequently a
morphism with codomain a Kan complex is final if and only if it is initial, if and only if it is a weak
homotopy equivalence. For an arbitrary simplicial set `A`, every Kan fibration `X ⟶ A` is fibrant in both
structures, and the identity functor is left Quillen from each of them to the sliced Kan–Quillen structure.
The route: over a Kan complex left fibrations, right fibrations and Kan fibrations coincide (§8.3, tag 01NV;
`SSet.RightFibration.fibration_of_kanComplex`, `SSet.LeftFibration.fibration_of_kanComplex`), so the three
structures have the same cofibrations and fibrant objects.

*Needs:* 11.1.4, 11.1.5, 11.3.4; §8.3 (tag 01NV); ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2, Part
ModelCategories §2.3.2.

**11.6.3.** Define (HTT, Def. 2.1.4.2, p. 68, Remark 2.1.4.3, Ex. 2.1.4.4). For `f : X ⟶ S` the left cone
`C◁(f) := S ⊔_X X◁` and the right cone `C▷(f) := S ⊔_X X▷`, with `X◁ = Δ[0] ⋆ X`, `X▷ = X ⋆ Δ[0]` (§7.3,
tag 016K). API: `S ⟶ C◁(f)` is a monomorphism and `C◁(f)` has exactly one vertex outside `S`, the cone point;
`C◁(𝟙 S) = S◁`; `C◁` is a functor `Over S ⥤ Under (S ⊔ Δ[0])` that preserves colimits and monomorphisms, with
right adjoint `(C, v) ↦ S ×_C C_{v/}`; `C◁(f)ᵒᵖ ≅ C▷(fᵒᵖ)`; the inclusion of `S` in `C◁(f)` is a left
fibration and the map `X◁ ⟶ C◁(f)` pulls back to `X` over `S`.

*Needs:* §7.3 (tag 016K), §7.5 (tag 017V).

**11.6.4.** Prove (HTT, Lemma 2.1.4.6, p. 69). The functor `C◁ : Over S ⥤ Under (S ⊔ Δ[0])` is left Quillen from
the covariant model structure over `S` to the model structure induced by the Joyal model structure; hence
for every covariant equivalence `X ⟶ Y` over `S` the map `C◁(X) ⟶ C◁(Y)` is a categorical equivalence. Dually
`C▷` and the contravariant structure. The route: for a left horn inclusion `Λ[n, i] ⟶ Δ[n]` over `S`, the map
of left cones is a pushout of the inner horn inclusion `Λ[n+1, i+1] ⟶ Δ[n+1]` (§7.6, tag 0235); left Quillen
criterion.

*Needs:* 11.6.3, 11.1.5; §7.6 (tag 018E); §9.4; ModelCategoryTheory, Part CylinderModelStructures §2.2.4.

**11.6.5.** Prove (HTT, Def. 2.1.4.5, p. 68, with Prop. 2.1.4.7, p. 69, and Cor. 2.2.3.12, p. 85). A morphism
`f : X ⟶ Y` over `S` is a covariant equivalence over `S` if and only if `C◁(X) ⟶ C◁(Y)` is a categorical
equivalence; it is a contravariant equivalence if and only if `C▷(X) ⟶ C▷(Y)` is a categorical equivalence.
The "only if" direction is 11.6.4. The route for "if": replacing `X` and `Y` by left anodyne maps into left
fibrations over `S` changes neither hypothesis nor conclusion (11.6.4 and two out of three), so `p_X : X ⟶ S` and
`p_Y : Y ⟶ S` may be taken to be left fibrations. Step 1: for a left fibration `p : X ⟶ S` the map
`q : X◁ ⟶ C◁(p)` is proper. By 11.4.3 (iii) consider a simplex `σ : Δ[n] ⟶ C◁(p)` and a right horn
`Λ[n, k] ⊆ Δ[n]`, `0 < k ≤ n`. If `σ` lies in `S`, the base change of `q` along `σ` is a base change of `p`
(the square formed by `X ⟶ X◁`, `p`, `q` and `S ⟶ C◁(p)` is cartesian, 11.6.3), which is proper by 11.4.4.
Otherwise `σ` comes from a simplex of `X◁` whose vertices `0, …, a` are the cone point and whose face
`B = Δ[{a + 1, …, n}]` is a simplex `τ` of `X`; then `Δ[n] ×_{C◁(p)} X◁` is the pushout of Δ[n] and `B ×_S X` along
the section `B ⟶ B ×_S X` given by `τ`, the face `B` is contained in `Λ[n, k]` because `k > 0`, and the base
change of the horn inclusion is a pushout of the horn inclusion, hence right anodyne. Step 2: let
`X◁ ⟶ F_X` be a left anodyne map to a left fibration over `C◁(p_X)`. Proper base change 11.4.7, applied to the
proper map `q`, the left fibrations `𝟙 : X◁ ⟶ X◁` and `F_X ⟶ C◁(p_X)`, the initial map `X◁ ⟶ F_X` and
`v : S ⟶ C◁(p_X)`, shows that `X ⟶ S ×_{C◁(p_X)} F_X` is initial, hence a covariant equivalence over `S`.
Likewise for `Y`. Step 3: let `c = C◁(f)`. The cone point inclusions `Δ[0] ⟶ X◁` and `Δ[0] ⟶ Y◁` are left
anodyne (§7.7, tag 0196), so `X◁ ⟶ Y◁` is a covariant equivalence over `C◁(p_Y)`. Choose `F_X ⟶ c^* F_Y` over
`C◁(p_X)` extending `X◁ ⟶ Y◁ ⟶ F_Y`. If `c` is a categorical equivalence, `c_! ⊣ c^*` is a Quillen equivalence
(11.5.4), so the adjunct `X◁ ⟶ c^* F_Y` of the weak equivalence `c_!(X◁) ⟶ F_Y` is a covariant equivalence over
`C◁(p_X)`, and so is `F_X ⟶ c^* F_Y`. Between left fibrations this is a fiberwise homotopy equivalence
(11.2.3), so its base change `S ×_{C◁(p_X)} F_X ⟶ S ×_{C◁(p_Y)} F_Y` is a covariant equivalence over `S`. The
square formed by this map, `f` and the two maps of Step 2 commutes, and two out of three gives that `f` is a
covariant equivalence.

*Needs:* 11.6.3, 11.6.4, 11.4.3, 11.4.4, 11.4.7, 11.5.4, 11.2.3; §7.7 (tag 0196).

### 11.7 Simplicial enrichment

**11.7.1.** Prove (Cisinski, Prop. 4.6.1; HTT, proof of Prop. 2.1.4.8, p. 70). For every weak homotopy
equivalence `K ⟶ L` of simplicial sets and every `X ⟶ A`, the map `K × X ⟶ L × X` is a contravariant and a
covariant equivalence over `X`, hence over `A`. The route: the class of maps `g` with `g × 𝟙 X` a
contravariant equivalence over `X` has the two-out-of-three property, its monomorphisms form a saturated
class, it contains the trivial Kan fibrations and, since `{n} × X ⟶ Δ[n] × X` is right anodyne, every map
`Δ[0] ⟶ Δ[n]`; such a class contains all weak homotopy equivalences (Cisinski, Prop. 4.6.1).

*Needs:* 11.1.4, 11.3.2; ModelCategoryTheory, Part KanQuillen §2.3.2.

**11.7.2.** Prove (HTT, Prop. 2.1.4.8, p. 70, Remark 2.1.4.12, p. 71). `Over A` with the tensoring
`K ⊗ (X ⟶ A) := (K × X ⟶ X ⟶ A)`, the mapping spaces `Fun_{/A}(X, Y)` and the corresponding cotensoring is a
simplicial model category for the contravariant model structure and for the covariant model structure, with
respect to the Kan–Quillen model structure on `SSet`. The route: the pushout-product of monomorphisms is a
monomorphism; `K ⊗ −` is left Quillen by the left Quillen criterion, since it preserves right anodyne
morphisms; `− ⊗ X` carries anodyne morphisms to trivial cofibrations by 11.7.1; the pushout-product axiom
follows by two-out-of-three. API: for `Y ⟶ A` fibrant and `X ⟶ X′` a cofibration,
`Fun_{/A}(X′, Y) ⟶ Fun_{/A}(X, Y)` is a Kan fibration, recovering 11.2.1.

*Needs:* 11.7.1, 11.1.4, 11.1.5; ModelCategoryTheory, Part MonoidalModelCategories §3.1.1, §5.1.1;
ModelCategoryTheory, Part CylinderModelStructures §2.2.4.

### Examples

- The inclusion `{1} ⟶ Δ[1]` is right anodyne and final; the inclusion `{0} ⟶ Δ[1]` is left anodyne and
  initial, and it is not final: `Δ[1] ⟶ Δ[1]` is a right fibration and the fiber over `1` of the pullback
  of `{0}` is empty (Kerodon, Ex. 4.2.4.6, tag 014Y; Warning 7.2.1.8, tag 02N8;
  `SSet.stdSimplex.not_isFinal_const_zero` for the criterion of Quillen's Theorem A).
- The projection `Δ[1] ⟶ Δ[0]` and the composite `{0} ⟶ Δ[1] ⟶ Δ[0]` are final while `{0} ⟶ Δ[1]` is not:
  final maps satisfy right cancellation and not two-out-of-three (Kerodon, Warning 7.2.1.8, tag 02N8).
- The inclusion `{0} ⟶ Δ[1]` is a right fibration, hence smooth; it is not proper, since the pullback of the
  final map `{1} ⟶ Δ[1]` along it is `∅ ⟶ {0}`. Dually `{1} ⟶ Δ[1]` is a left fibration, proper and not
  smooth. This pins the convention of 11.4.2.
- Over `A = Δ[1]`, the objects `{0} ⟶ Δ[1]` and `𝟙 : Δ[1] ⟶ Δ[1]` are weakly equivalent for the covariant
  structure and not for the contravariant structure; the two structures over `Δ[1]` differ, and both differ
  from the sliced Kan–Quillen structure, in which `{0} ⟶ Δ[1]` is not fibrant.
- For `A = Δ[0]` and a Kan complex `X`, `C◁(X ⟶ Δ[0])` has two vertices `v`, `s` and 11.6.5 identifies `X`,
  up to weak homotopy equivalence, with the fiber over `s` of a left fibrant replacement of `v`.
- For an ordinary category `C` and a presheaf of sets `F` on `C`, the nerve of the category of elements of
  `F` is a right fibration over the nerve of `C` (Cisinski, Cor. 4.1.3; §6.2, tag 0156).

### Dependencies

Tau Ceti: left and right fibrations, left and right anodyne morphisms with their pushout-products
(`AnodyneExtensions/LeftRight/`), the fiberwise criteria of `Quasicategory/RightFibration/`, fibers of
simplicial sets. Mathlib: `HomotopicalAlgebra.ModelCategory`, its `Over` instance as a construction,
`Over.map`, `Over.pullback`, `SSet.opFunctor`. ModelCategoryTheory: Part CylinderModelStructures §1.1.4, §1.2.1,
§1.2.3 (cylinders, anodyne classes), §1.3.1, §1.3.3, §1.3.4 (homotopy, deformation retracts), §2.1.2–§2.1.4,
§2.2.1–§2.2.3 (the existence theorem), §2.2.4 (the left Quillen criterion), §3.1.1 (slices), §3.2.1–§3.2.3 (final
maps), §3.3.2 (pullbacks of deformation retracts); Part ModelCategories §1.3.1, §2.1.1, §2.1.3, §2.2.1 (Quillen
functors and equivalences, derived functors), §2.3.2 (a model structure is determined by its cofibrations and
fibrant objects), §3.3.1, §4.1.1 (properness, combinatorial model categories); Part KanQuillen §1.2.1, §2.3.2,
§3.3.2 (the Kan–Quillen structure, its trivial cofibrations, filtered colimits); Part MonoidalModelCategories
§3.1.1, §5.1.1 (simplicial model categories); Part WeakFactorizationSystems §2.1.1, §2.1.2 (small object argument).
Earlier layers: §6 (left and right fibrations, anodyne morphisms, exponentiation), §7 (joins, cones, slices), §8
(fibers of left and right fibrations, fibrations over Kan complexes), §9.4 (the Joyal model structure), §9.1 and
§10 (categorical equivalences, isofibrations of simplicial sets).

## Layer 12: Morphism spaces

The layer builds the morphism spaces of an ∞-category and everything that compares their models (source:
Kerodon §4.6). For vertices `X`, `Y` of a simplicial set `C` there are three models: the morphism space
`Hom_C(X, Y)`, a fiber of `Fun(Δ[1], C) → Fun(∂Δ[1], C)`; the left-pinched space `Hom^L_C(X, Y)`, a fiber of
the coslice `C_{X/} → C`; and the right-pinched space `Hom^R_C(X, Y)`, a fiber of the slice `C_{/Y} → C`.
Tau Ceti supplies the three objects (`SSet.mappingSpace`, `SSet.leftMappingSpace`, `SSet.rightMappingSpace`),
their Kan property for an ∞-category, the comparison maps and the composition law up to homotopy. The layer
adds the general constructions through which Kerodon organizes them and which the Parts above use: the blunt
join `X ⋄ Y` with the comparison `X ⋄ Y → X ⋆ Y` (§12.2), categorical mapping cylinders (§12.3), the oriented
fiber product `C ×⃗_E D` with its fibration and invariance properties and the slice diagonal
`C_{/F} → C ×⃗_{Fun(K, C)} {F}` (§12.4), the comparison of the three models (§12.5), diagrams in slice
∞-categories (§12.6), the comparison of `Hom_C(X, Y)` with the morphism spaces of the homotopy coherent nerve
of a simplicial category (§12.7), and the composition law with the `hKan`-enriched homotopy category (§12.8).

The order is Kerodon's. The proofs use the Joyal model structure of Layer 9 and the fiberwise criterion of
Layer 11 wherever these shorten Kerodon's arguments: the comparison `X ⋄ Y → X ⋆ Y` is treated as a natural
weak equivalence between left Quillen functors, so that the comparison of the adjoint slice constructions is
formal (Cisinski, §4.2); categorical mapping cylinders are cylinder objects of the Joyal model structure on a
category of simplicial sets under `A` and over `S`.

Throughout, `Fun(K, C)` is the internal hom `(ihom K).obj C` of `SSet.{u}`, an ∞-category is a
`SSet.Quasicategory`, a categorical equivalence is the notion of Part InfinityCategoryFoundations §9.1 (tag
01E8), an isofibration of simplicial sets is the notion of §9.1 (tag 01FV), which Layer 9 identifies with the
fibrations of the Joyal model structure, and an equivalence of ∞-categories is a categorical equivalence
between ∞-categories (§9.1, tag 01EA). A homotopy equivalence of Kan complexes is the same as a weak homotopy
equivalence between Kan complexes (`SSet.IsWeakHomotopyEquivalence`; Part InfinityCategoryFoundations Layer 1
and §10.1, tag 01E2). The simplicial path category `Path[S]`, the homotopy
coherent nerve `N^hc(C)` of a simplicial category `C` and the adjunction `Path ⊣ N^hc` are those of Part
InfinityCategoryFoundations §1.0 (tags 00L2, 00KS, 00L4), in Kerodon's orientation; Mathlib's
`CategoryTheory.SimplicialNerve C` is `N^hc` of the conjugate of `C`.

### 12.0 Prerequisites

The simplicial path categories and the homotopy coherent nerve are those of §1.0. The following construction
of Kerodon §2.5.9 is used only in §12.7.6 and §12.8.11.

**12.0.1.** Construct the simplicial category of a differential graded category and its comparison with the
differential graded nerve (Kerodon, Prop. 2.5.9.1, tag 00SD; Constr. 2.5.9.2, tag 00SE; Prop. 2.5.9.10,
tag 00SN). The Eilenberg–MacLane functor `K` from chain complexes of abelian groups to simplicial sets (Part
InfinityCategoryFoundations §3.0, tag 00QT) carries a lax monoidal structure, given by the Alexander–Whitney
maps, for the tensor product of chain complexes and the cartesian product of simplicial sets. For a
differential graded category `𝒞` over `ℤ`, applying `K` to the morphism complexes gives a locally Kan
simplicial category `𝒞^Δ` with `sHom X Y = K(Hom_𝒞(X, Y)_*)`. There is a map of simplicial sets
`N^hc(𝒞^Δ) ⟶ N^dg(𝒞)` to the differential graded nerve (`TauCeti.dgNerve`) which is the identity on vertices
and edges and is a trivial Kan fibration. The route is Kerodon's.

*Needs:* §1.0.3; `TauCeti.dgNerve`; Tau Ceti's `SimplicialSet/EilenbergZilber.lean`; Mathlib's Dold–Kan
correspondence.

### 12.1 Morphism spaces

The morphism space of Kerodon, Constr. 4.6.1.1 (tag 01J5) is Tau Ceti's `SSet.mappingSpace X x y`, a
subcomplex of `(ihom Δ[1]).obj X` (`SSet.mem_mappingSpace_iff`, `SSet.range_le_mappingSpace_iff`); its
`n`-simplices are the maps `Δ[1] ⊗ Δ[n] → X` constant at `x` on `{0} × Δ[n]` and at `y` on `{1} × Δ[n]`
(`SSet.mappingSpace.objEquiv`), its vertices are the edges from `x` to `y` (`SSet.mappingSpace.obj₀Equiv`;
Kerodon, Rem. 4.6.1.2, tag 01J6), and it is functorial (`SSet.mappingSpace.map`, `map_id`, `map_comp`). For an
∞-category it is a Kan complex (`SSet.mappingSpace.kanComplex`; Kerodon, Prop. 4.6.1.10, tag 01JC).

**12.1.1.** Construct the basic isomorphisms of morphism spaces (Kerodon, Constr. 4.6.1.1, tag 01J5). For
vertices `X`, `Y` of a simplicial set `C`:
- the square with vertices `Hom_C(X, Y)`, `Fun(Δ[1], C)`, `Δ[0]`, `Fun(∂Δ[1], C) ≅ C × C` is a pullback
  (`IsPullback`), the right map being restriction along `∂Δ[1] ⊆ Δ[1]` and the bottom map `(X, Y)`;
- `End_C(X) = Hom_C(X, X)` is the fiber over `X` of `Fun(Δ[1] / ∂Δ[1], C) → C` (Kerodon, Variant 4.6.1.3,
  tag 03X9);
- `Hom_{Cᵒᵖ}(X, Y) ≅ Hom_C(Y, X)ᵒᵖ` (Kerodon, Rem. 4.6.1.8, tag 01JB);
- `Hom_{∏ C_i}((X_i), (Y_i)) ≅ ∏ Hom_{C_i}(X_i, Y_i)` for a family indexed by a `u`-small set (Kerodon,
  Rem. 4.6.1.9, tag 034Y);
- `Hom_{Fun(K, C)}(X̲, Y̲) ≅ Fun(K, Hom_C(X, Y))` for the constant diagrams `X̲`, `Y̲ : K → C` (Kerodon,
  Ex. 4.6.1.7, tag 01JA);
- for an ordinary category `𝒜` with objects `X`, `Y`, the morphism space `Hom_{N(𝒜)}(X, Y)` is the constant
  simplicial set on the set `X ⟶ Y`, compatibly with composition of functors (Kerodon, Ex. 4.6.1.4, tag 01J7);
- for simplicial sets `C`, `D`: `Hom_{C ⋆ D}(X, Y)` is `Hom_C(X, Y)` for `X, Y ∈ C`, `Hom_D(X, Y)` for
  `X, Y ∈ D`, `Δ[0]` for `X ∈ C`, `Y ∈ D`, and empty for `X ∈ D`, `Y ∈ C` (Kerodon, Ex. 4.6.1.6, tag 01J9);
- for a subcomplex `A ⊆ C` which is full (a simplex lies in `A` when its vertices do; in particular for
  `SSet.Subcomplex.fullEnhancedSubcategory`), `Hom_A(X, Y) → Hom_C(X, Y)` is an isomorphism.
Each isomorphism is natural in the data and compatible with `SSet.mappingSpace.obj₀Equiv`.

*Needs:* `SSet.mappingSpace`, `SSet.mappingSpace.objEquiv`, `SSet.opFunctor`, `SSet.join`, `SSet.join.π`,
`CategoryTheory.nerve`; Part InfinityCategoryFoundations §7.3 (tag 016Y).

**12.1.2.** Prove that relative diagram spaces with all vertices fixed are Kan complexes (Kerodon,
Prop. 4.6.1.11, tag 01P1). Let `C` be an ∞-category, `B` a simplicial set, `A ⊆ B` a subcomplex containing
every vertex of `B`, and `f : A → C`. Then the fiber `Fun(B, C) ×_{Fun(A, C)} {f}` is a Kan complex. The route:
the fiber is an ∞-category because restriction is an isofibration (§8.5, tag 01F3; Tau Ceti:
`SSet.ihomOver.fixedRestriction` with its `quasicategory` instance for `S = Δ[0]`); every edge `u` of it is an
isomorphism, because its image in `Fun(B, C)` is a natural transformation whose value at every vertex `b` is
the identity of `f(b)`, hence a natural isomorphism (§8.4, tag 01DK), and isomorphisms are detected in the
total space of an isofibration (§8.3, tag 01H6); conclude by Joyal's criterion (§8.2, tag 019D). The case
`B = Δ[1]`, `A = ∂Δ[1]` is `SSet.mappingSpace.kanComplex`.

*Needs:* `SSet.ihomOver.fixedRestriction`; Part InfinityCategoryFoundations §8.2 (tag 019D), §8.3 (tag
01H6), §8.4 (tag 01DK), §8.5 (tag 01F3).

**12.1.3.** Construct the bijection `π₀ Hom_C(X, Y) ≃ Hom_{hC}(X, Y)` for an ∞-category `C` (Kerodon,
Rem. 4.6.1.12, tag 01JD): two morphisms `f, g : X → Y` are homotopic if and only if they lie in the same
connected component of `Hom_C(X, Y)`, and `SSet.mappingSpace.obj₀Equiv` induces a bijection of
`SSet.π₀ (C.mappingSpace X Y)` with the morphisms `mk X ⟶ mk Y` of `C.HomotopyCategory`, natural in `C`. The
route: compose `SSet.rightMappingSpace.bijective_mapπ₀_toMappingSpace` with
`SSet.rightMappingSpace.π₀Equiv`; the same bijection is obtained from the left-pinched model.

*Needs:* `SSet.rightMappingSpace.π₀Equiv`, `SSet.rightMappingSpace.bijective_mapπ₀_toMappingSpace`,
`SSet.leftMappingSpace.π₀Equiv`, `SSet.leftMappingSpace.bijective_mapπ₀_toMappingSpace`,
`SSet.HomotopyCategory.homMk_eq_homMk_iff`.

**12.1.4.** Prove the loop space formula (Kerodon, Ex. 4.6.1.13, tag 01JE). For a Kan complex `X` with vertex
`x`, the Kan complex `Ω(X, x) = Hom_X(x, x)` is the fiber over `x` of the evaluation
`{x} ×_{Fun({0}, X)} Fun(Δ[1], X) → X` at `1`, which is a Kan fibration with contractible source; the long
exact sequence gives isomorphisms `π_n(Hom_X(x, x), id_x) ≅ π_{n+1}(X, x)` for `n ≥ 0`, of groups for
`n ≥ 1` and of pointed sets for `n = 0`, natural in `(X, x)`. More generally, for vertices `x`, `y` and an
edge `p : x → y`, `π_n(Hom_X(x, y), p) ≅ π_{n+1}(X, y)`.

*Needs:* `SSet.mappingSpace`; ModelCategoryTheory, Part KanQuillen §3.1.5 with Tau Ceti `HomotopySequence` (long
exact sequence of a Kan fibration; Kerodon, Thm 3.2.6.1, tag 00WM); Part InfinityCategoryFoundations §1.1 (path
fibrations, tag 0101).

**12.1.5.** Prove that morphism spaces are invariant under equivalence (Kerodon, Prop. 4.6.1.14, tag 06QP).
If `F : C → D` is an equivalence of ∞-categories, then for all objects `X`, `Y` of `C` the map
`Hom_C(X, Y) → Hom_D(F X, F Y)` is a homotopy equivalence of Kan complexes. The route: Tau Ceti's
`SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` with
`SSet.isFullyFaithful_iff_weakEquivalence_mappingSpace_map`; the comparison of Tau Ceti's
`IsCategoricalEquivalence` for ∞-categories with the notion of §10.1 is part of Layer 10. Kerodon's route is
the square of `Fun(Δ[1], −) → Fun(∂Δ[1], −)` with isofibrations as vertical maps and equivalences as
horizontal maps (§10.3, tag 033U).

*Needs:* `SSet.IsFullyFaithful`, `SSet.isFullyFaithful_iff_weakEquivalence_mappingSpace_map`,
`SSet.mappingSpace.kanComplex`; Part InfinityCategoryFoundations §10.1 (tag 01E2), §10.3 (tag 033U).

**12.1.6.** Prove the formula for morphism spaces in a homotopy fiber product (Kerodon, Rem. 4.6.1.15, tag
046R). Let `F₀ : C₀ → C`, `F₁ : C₁ → C` be functors of ∞-categories and `C₀₁ = C₀ ×^h_C C₁ =
C₀ ×_C Isom(C) ×_C C₁` their homotopy fiber product (§10.3, tag 032Z). Let `X₀₁ = (X₀, X₁, e)` and
`Y₀₁ = (Y₀, Y₁, e')` be objects, with `e : F₀ X₀ → F₁ X₁` and `e' : F₀ Y₀ → F₁ Y₁` isomorphisms of `C`. Then
`Hom_{C₀₁}(X₀₁, Y₀₁) ≅ Hom_{C₀}(X₀, Y₀) ×_{Hom_C(F₀X₀, F₀Y₀)} Hom_{Isom(C)}(e, e') ×_{Hom_C(F₁X₁, F₁Y₁)}
Hom_{C₁}(X₁, Y₁)`, and the two evaluation maps out of `Hom_{Isom(C)}(e, e')` are trivial Kan fibrations. When
`F₀X₀ = X = F₁X₁`, `F₀Y₀ = Y = F₁Y₁`, `e = id_X` and `e' = id_Y`, the map `Hom_C(X, Y) →
Hom_{Isom(C)}(id_X, id_Y)` induced by the diagonal `C → Isom(C)` is a homotopy equivalence, the map
`Hom_{Isom(C)}(id_X, id_Y) → Hom_C(X, Y) × Hom_C(X, Y)` is a Kan fibration, and `Hom_{C₀₁}(X₀₁, Y₀₁)` is
homotopy equivalent, compatibly with the projections, to the homotopy fiber product
`Hom_{C₀}(X₀, Y₀) ×^h_{Hom_C(X, Y)} Hom_{C₁}(X₁, Y₁)` of Kan complexes. The route: `Fun(Δ[1], −)` and fibers
commute with limits; the evaluations `Isom(C) → C` are trivial Kan fibrations and `Isom(C) → C × C` is an
isofibration (§8.5, tag 02BY), so 12.1.10 and 12.1.5 apply; the last clause is the invariance of homotopy
fiber products of Kan complexes under replacing the diagonal by a path fibration (§2.1, tag 010L).

*Needs:* 12.1.1, 12.1.5, 12.1.10; `SSet.isom`, `SSet.rlp_evalAt`; Part InfinityCategoryFoundations §10.3
(tag 032Z), §8.5 (tag 02BY), §2.1 (tag 010L).

**12.1.7.** Define the relative morphism space (Kerodon, Constr. 4.6.1.16, tag 01P2). For `q : C → D`, vertices
`X`, `Y` of `C` and an edge `e : q(X) → q(Y)` of `D`, `Hom_C(X, Y)_e` is the fiber of
`Hom_C(X, Y) → Hom_D(qX, qY)` over the vertex `e`, a subcomplex of `Hom_C(X, Y)` whose vertices are the edges
of `C` over `e`. API:
- if `Hom_D(qX, qY) ≅ Δ[0]`, for instance for `D` the nerve of a partially ordered set, the inclusion
  `Hom_C(X, Y)_e → Hom_C(X, Y)` is an isomorphism (Kerodon, Ex. 4.6.1.17, tag 01P3);
- if `q(X) = q(Y) = d`, then `Hom_C(X, Y)_{id_d} ≅ Hom_{C_d}(X, Y)` for the fiber `C_d` (Kerodon,
  Ex. 4.6.1.18, tag 01P4);
- for a pullback square `C → C'`, `D → D'` along `F`, composition with `F` is an isomorphism
  `Hom_C(X, Y)_e ≅ Hom_{C'}(F X, F Y)_{F e}` (Kerodon, Rem. 4.6.1.19, tag 01P5);
- with `C' = Δ[1] ×_D C` along `e`, `Hom_C(X, Y)_e ≅ Hom_{C'}(X̃, Ỹ)` for the lifts `X̃`, `Ỹ` over `0`, `1`
  (Kerodon, Rem. 4.6.1.20, tag 01P6);
- functoriality in maps over `D`, and the comparison with the right-pinched relative space
  `SSet.rightMappingSpaceOver q e` through the restriction of `SSet.rightMappingSpace.toMappingSpace`.

*Needs:* `SSet.mappingSpace.map`, `SSet.fiber`, `SSet.rightMappingSpaceOver`.

**12.1.8.** Prove that relative morphism spaces of an inner fibration are Kan complexes (Kerodon,
Prop. 4.6.1.21, tag 01P7). If `q : C → D` is an inner fibration of simplicial sets, then `Hom_C(X, Y)_e` is a
Kan complex for all `X`, `Y`, `e`. The route: `C' = Δ[1] ×_D C` is an ∞-category; apply the last isomorphism
of 12.1.7 and `SSet.mappingSpace.kanComplex`.

*Needs:* 12.1.7; `SSet.mappingSpace.kanComplex`; Part InfinityCategoryFoundations §5.1 (tag 01BA).

**12.1.9.** Prove the fibration property of relative diagram spaces (Kerodon, Prop. 4.6.1.24, tag 01PC). Let
`q : C → D` be an inner fibration of ∞-categories, `A ⊆ B` a subcomplex containing every vertex of `B`, and
`f : A → C`. Then `Fun(B, C) ×_{Fun(A, C)} {f} → Fun(B, D) ×_{Fun(A, D)} {q ∘ f}` is a Kan fibration. The route:
both sides are Kan complexes by 12.1.2; the map is a pullback of `Fun(B, C) → Fun(B, D) ×_{Fun(A, D)} Fun(A, C)`,
which is an isofibration (§8.5, tag 01NZ); an isofibration between Kan complexes is a Kan fibration (§8.3,
tag 01NW).

*Needs:* 12.1.2; Part InfinityCategoryFoundations §8.3 (tag 01NW), §8.5 (tag 01NZ).

**12.1.10.** Prove that an inner fibration of ∞-categories induces Kan fibrations on morphism spaces (Kerodon,
Prop. 4.6.1.22, tag 01P8; Rem. 4.6.1.23, tag 01P9; HTT, Prop. 2.4.4.2, p. 131 for the fiber sequence). If
`q : C → D` is an inner fibration of ∞-categories, then `Hom_C(X, Y) → Hom_D(qX, qY)` is a Kan fibration, and
for every `e : qX → qY` the pullback square with vertices `Hom_C(X, Y)_e`, `Hom_C(X, Y)`, `{e}`,
`Hom_D(qX, qY)` is a homotopy pullback square of Kan complexes. If `q` is a trivial Kan fibration, so is the
map of morphism spaces. The route: 12.1.9 for `B = Δ[1]`, `A = ∂Δ[1]`; the last clause by pulling back
`Fun(Δ[1], C) → Fun(Δ[1], D) ×_{Fun(∂Δ[1], D)} Fun(∂Δ[1], C)`.

*Needs:* 12.1.9; Part InfinityCategoryFoundations §2.1 (tag 010U).

**12.1.11.** Prove that an isofibration of simplicial sets induces Kan fibrations on morphism spaces
(Kerodon, Exercise 4.6.1.25, tag 01PB). If `q : C → D` is an isofibration of simplicial sets (`D` arbitrary),
then `Hom_C(X, Y) → Hom_D(qX, qY)` is a Kan fibration for all vertices `X`, `Y` of `C`. The route: for a
simplicial set `A` let `P(A) = (A × Δ[1]) ∐_{A × ∂Δ[1]} ∂Δ[1]`; lifting problems of `A → B` against the map of
morphism spaces are lifting problems of `P(A) → P(B)` against `q`. For `A → B` anodyne, `P(A) → P(B)` is a
monomorphism with the left lifting property against every isofibration `q'` between ∞-categories, since such
a lifting problem is a lifting problem of `A → B` against a map of morphism spaces of `q'`, a Kan fibration
by 12.1.10; hence it is a trivial cofibration of the Joyal model structure (ModelCategoryTheory, Part
CylinderModelStructures §2.1.4, for the structure of Layer 9) and lifts against `q`.

*Needs:* 12.1.10; §9.4 (Joyal model structure; fibrations are the
isofibrations of simplicial sets); ModelCategoryTheory, Part CylinderModelStructures §2.1.4.

### 12.2 Digression: Universal property of the join

The join `X ⋆ Y` is Tau Ceti's `SSet.join X Y`, with `SSet.join.inl`, `SSet.join.inr`, the projection
`SSet.join.π : X ⋆ Y → Δ[1]` and the universal property `SSet.join.homEquiv`: a map `Z → X ⋆ Y` is a map
`p : Z → Δ[1]` together with maps `p⁻¹(0) → X` and `p⁻¹(1) → Y` (`SSet.JoinData`). The section describes maps
out of the join up to categorical equivalence: `X ⋆ Y` is a model for the pushout of
`X ← X × Y → Y` taken along the two ends of `X × Δ[1] × Y`.

**12.2.1.** Construct the collapse map `c : X × Δ[1] × Y → X ⋆ Y` (Kerodon, Constr. 4.6.2.1, tag 01HN;
Cisinski, Prop. 4.2.2). It is the map corresponding under `SSet.join.homEquiv` to the projection
`X × Δ[1] × Y → Δ[1]` with the projections `X × {0} × Y → X` and `X × {1} × Y → Y`. It is the unique map with
`c|_{X × {0} × Y} = inl ∘ π_X` and `c|_{X × {1} × Y} = inr ∘ π_Y`; on an `n`-simplex `(σ_X, σ_Δ, σ_Y)` it is the
join of the restriction of `σ_X` to `σ_Δ⁻¹(0)` with the restriction of `σ_Y` to `σ_Δ⁻¹(1)`. API: naturality in
`X` and `Y`; compatibility with `SSet.join.π`; compatibility with `SSet.join.opIso` and the flip of `Δ[1]`;
for `X = Δ[m]`, `Y = Δ[n]` the collapse map is the nerve of the monotone map
`[m] × [1] × [n] → [m + 1 + n]`, `(i, 0, j) ↦ i`, `(i, 1, j) ↦ m + 1 + j`.

*Needs:* `SSet.join`, `SSet.join.homEquiv`, `SSet.JoinData`, `SSet.join.inl`, `SSet.join.inr`, `SSet.join.π`,
`SSet.join.opIso`.

**12.2.2.** Define the blunt join `X ⋄ Y` and the comparison map `c_{X,Y} : X ⋄ Y → X ⋆ Y` (Kerodon, Notation
4.6.2.3, tag 01HR; HTT, Def. 4.2.1.1, p. 239, where it is the alternative join; Cisinski 4.2.1). `X ⋄ Y` is the
pushout of `X × Δ[1] × Y ← X × ∂Δ[1] × Y → X ∐ Y`, the right map being the two projections; `c_{X,Y}` is
induced by the collapse map 12.2.1 and by `inl`, `inr`. API:
- `⋄` is a functor `SSet × SSet ⥤ SSet` with natural maps `X → X ⋄ Y ← Y` (monomorphisms) and a projection
  `X ⋄ Y → Δ[1]` whose fibers over `0` and `1` are `X` and `Y`; `c_{X,Y}` is natural and compatible with
  these maps; `Δ[0] ⋄ Δ[0] ≅ Δ[1]`;
- if `X` or `Y` is empty then `X ⋄ Y` is `Y`, respectively `X`, and `c_{X,Y}` is an isomorphism (Kerodon,
  Ex. 4.6.2.4, tag 01HS);
- `c_{X,Y}` is an epimorphism (Kerodon, Exercise 4.6.2.5, tag 02GG);
- for fixed `X` the functor `Y ↦ X ⋄ Y` preserves monomorphisms, filtered colimits and pushouts, and as a
  functor `SSet ⥤ Under X` it preserves all colimits; symmetrically in `X` (Kerodon, Rem. 4.6.2.6, tag 01HT);
- `(X ⋄ Y)ᵒᵖ ≅ Yᵒᵖ ⋄ Xᵒᵖ`, compatibly with `c` and `SSet.join.opIso`;
- `(X × Δ[1] × Y) ∐_{X × {1} × Y} Y`, the blunt join with only the `Y`-end collapsed, maps to `X ⋄ Y` by a
  pushout of `X × Y → X`.
Witness for the direction: the fiber of `X ⋄ Y → Δ[1]` over `0` is `X`; under the other convention
`Δ[0] ⋄ ∅` and `∅ ⋄ Δ[0]` would be exchanged over `Δ[1]`.

*Needs:* 12.2.1; `SSet.join`, `SSet.join.opIso`; Mathlib's pushouts in `SSet`.

**12.2.3.** Prove that the blunt join preserves categorical equivalences (Kerodon, Rem. 4.6.2.7, tag 01HU;
Cisinski, Prop. 4.2.4). If `f : X → X'` and `g : Y → Y'` are categorical equivalences of simplicial sets, so is
`f ⋄ g : X ⋄ Y → X' ⋄ Y'`. The route: the defining square of `X ⋄ Y` is a pushout along the monomorphism
`X × ∂Δ[1] × Y → X × Δ[1] × Y`, hence homotopy cocartesian for the Joyal model structure, which is left
proper; products and coproducts of categorical equivalences are categorical equivalences (§10.4, tag 023C);
conclude by the gluing lemma.

*Needs:* 12.2.2; §9.4 (Joyal model structure, left proper, cartesian),
§10.4 (tag 023C), §10.5 (tag 01FB); ModelCategoryTheory, Part ModelCategories §3.2.5, §3.3.3.

**12.2.4.** Prove that the comparison map `c_{X,Y} : X ⋄ Y → X ⋆ Y` is a categorical equivalence for all
simplicial sets `X` and `Y` (Kerodon, Thm 4.6.2.8, tag 01HV; Prop. 4.6.2.2, tag 01HP; HTT, Prop. 4.2.1.2,
p. 240; Cisinski, Prop. 4.2.3). Equivalently, the square with vertices `X × ∂Δ[1] × Y`, `X × Δ[1] × Y`,
`X ∐ Y`, `X ⋆ Y` is a categorical pushout square (§10.5, tag 01F7). In particular `X ⋄ Δ[0] → X ⋆ Δ[0]` is a
categorical equivalence (Kerodon, Prop. 4.6.2.12, tag 01HZ). The route (Cisinski): for fixed `Y`, the functors
`− ⋄ Y` and `− ⋆ Y` preserve monomorphisms and connected colimits and `c` is an isomorphism for `X = ∅`, so
the class of `X` for which `c_{X,Y}` is a categorical equivalence is closed under coproducts, pushouts along
monomorphisms and sequential unions (homotopy cocartesian squares and sequential homotopy colimits in the
left proper Joyal model structure); it therefore contains every simplicial set once it contains the
simplices (Cisinski, Cor. 1.3.10). The same in `Y`. For `X = Δ[m]`, `Y = Δ[n]`: the collapse map of 12.2.1 has
the section `s(x) = (x, 0, 0)` for `x ≤ m`, `s(x) = (m, 1, x − m − 1)` for `x > m`, inducing a section `σ` of
`γ = c_{Δ[m],Δ[n]}`; the endomorphism `p(x, u, y) = (x, u, u y)` of `[m] × [1] × [n]` receives natural
transformations to the identity and to `s c`, which descend to `Δ[m] ⋄ Δ[n]` and become invertible in every
∞-category `C` receiving a map from `Δ[m] ⋄ Δ[n]`, so `σ γ` induces the identity on isomorphism classes of
`Fun(Δ[m] ⋄ Δ[n], C)`, and `γ` is a categorical equivalence. Kerodon's proof instead reduces to
`Δ[1] ⋄ Δ[0] → Δ[2]` (Lemma 4.6.2.10, tag 01HX; Lemma 4.6.2.11, tag 01HY).

*Needs:* 12.2.1, 12.2.2; `SSet.join` and its colimit properties (Part InfinityCategoryFoundations §7.3, tag
016Y; §7.5, tag 018A); §9.4; §9.1 (tag 01E8), §10.5 (tag 01F7, tag 01FF); ModelCategoryTheory, Part ModelCategories
§3.2.5, §3.2.6, §3.3.3, Part CylinderModelStructures §1.4.4.

**12.2.5.** Prove that the join preserves categorical equivalences (Kerodon, Cor. 4.6.2.9, tag 01HW; HTT,
Cor. 4.2.1.3, p. 240; Cisinski, Cor. 4.2.5). If `f : X → X'` and `g : Y → Y'` are categorical equivalences of
simplicial sets, then `f ⋆ g : X ⋆ Y → X' ⋆ Y'` is a categorical equivalence. Consequently, for a fixed
simplicial set `K`, the functors `− ⋆ K` and `− ⋄ K : SSet ⥤ Under K` are left Quillen for the Joyal model
structure and the structure it induces on `Under K`, and `c_{−,K}` is a natural weak equivalence between
them; symmetrically for `K ⋆ −` and `K ⋄ −`. The route: 12.2.3, 12.2.4 and two out of three.

*Needs:* 12.2.3, 12.2.4; §9.4; Mathlib's model structure on `Under K`; ModelCategoryTheory, Part ModelCategories
§2.1.1.

**12.2.6.** Prove the pushout-blunt-join property (Kerodon, Cor. 4.6.2.14, tag 01J0; Cisinski, proof of
Prop. 4.2.7; HTT, proof of Prop. 4.2.1.6, p. 241). Let `i : U → V` and `j : S → T` be monomorphisms of
simplicial sets. If `i` is right anodyne or `j` is left anodyne, then
`(V ⋄ S) ∐_{U ⋄ S} (U ⋄ T) → V ⋄ T` is a monomorphism and a categorical equivalence. Kerodon's statement is the
case `S = ∅`, `T = Δ[0]`: for `A → B` right anodyne, `B ∐_A (A ⋄ Δ[0]) → B ⋄ Δ[0]` is a categorical
equivalence. The route: the comparison maps `c` give a map from this square to the corresponding square of
joins, a levelwise categorical equivalence by 12.2.4; both pushouts are homotopy pushouts; the map
`(V ⋆ S) ∐_{U ⋆ S} (U ⋆ T) → V ⋆ T` is inner anodyne (§7.6, tag 018J).

*Needs:* 12.2.2, 12.2.4; Part InfinityCategoryFoundations §7.6 (tag 018J), §9.4 (tag 01EJ), §9.4;
ModelCategoryTheory, Part ModelCategories §3.2.5.

### 12.3 Digression: Categorical mapping cylinders

Two diagrams `f₀, f₁ : B → C` in an ∞-category are isomorphic as objects of `Fun(B, C)` exactly when they are
homotopic for the Joyal model structure (Kerodon, Rem. 4.6.3.2, tag 01K4). The section makes this usable with
an arbitrary cylinder, relative to a subcomplex and over a base.

**12.3.1.** Define categorical mapping cylinders (Kerodon, Def. 4.6.3.3, tag 01K5). For a monomorphism
`i : A → B`, a categorical mapping cylinder for `B` relative to `A` is a simplicial set `B̄` with a map
`π : B̄ → B` and two sections `s₀, s₁ : B → B̄` of `π` such that `π` is a categorical equivalence,
`s₀ ∘ i = s₁ ∘ i`, and `(s₀, s₁) : B ∐_A B → B̄` is a monomorphism; for `A = ∅` it is a categorical mapping
cylinder for `B`. API:
- the last two conditions hold if and only if the square `A → B`, `A → B`, `s₀`, `s₁` is a pullback (Kerodon,
  Rem. 4.6.3.4, tag 01K6);
- the data are the same as a factorization of the fold map `B ∐_A B → B` into a monomorphism followed by a
  categorical equivalence; such factorizations exist, with `π` a trivial Kan fibration (Kerodon,
  Rem. 4.6.3.5, tag 01K7; existence by the small object argument, `SSet` factorization of Mathlib);
- for a contractible Kan complex `Q` with two distinct vertices `x₀ ≠ x₁`, the pushout
  `B̄ = A ∐_{Q × A} (Q × B)` with `s_ε = (x_ε, id)` is a categorical mapping cylinder relative to `A` (Kerodon,
  Ex. 4.6.3.6, tag 01K8); this applies to `Q = SSet.coherentIso`;
- a categorical mapping cylinder relative to `A` is a good cylinder object, in the sense of Mathlib's
  `HomotopicalAlgebra.Cylinder`, of the object `A → B` in `Under A` for the Joyal model structure, and
  conversely;
- if `(B̄, π, s₀, s₁)` is a categorical mapping cylinder for `B`, then for every simplicial set `K` the
  simplicial sets `B̄ ⋆ K`, `K ⋆ B̄`, `B̄ ⋄ K`, `B̄ × K` with the induced maps are categorical mapping cylinders
  for `B ⋆ K` relative to `K`, for `K ⋆ B` relative to `K`, for `B ⋄ K` relative to `K`, and for `B × K`.

*Needs:* 12.2.3, 12.2.5; `SSet.coherentIso`; §9.4; Part InfinityCategoryFoundations §9.4 (tag 01EG),
§10.5 (tag 01FF); Mathlib's `HomotopicalAlgebra.Cylinder`.

**12.3.2.** Prove the characterization of isomorphic diagrams by cylinders (Kerodon, Thm 4.6.3.8, tag 01KA;
Prop. 4.6.3.1, tag 01K3; Cor. 4.6.3.9, tag 01KB; HTT, Prop. 2.2.5.7, p. 93 and Prop. A.2.2.1, p. 811). Let
`q : X → S` be an isofibration of simplicial sets, `g : B → S` a map, `A ⊆ B` a subcomplex and `f₀, f₁ : B → X`
maps with `q f₀ = g = q f₁` and `f₀|_A = f₁|_A`. The following are equivalent:
(1) `f₀` and `f₁` are isomorphic as objects of the ∞-category `Fun_{A//S}(B, X)`, the fiber of
`Fun(B, X) → Fun(A, X) ×_{Fun(A, S)} Fun(B, S)` over `(f₀|_A, g)` (§5.4, tag 01GQ);
(2) there is a factorization `B ∐_A B → B̄ → B` of the fold map, by `(s₀, s₁)` and a categorical equivalence
`π`, and a map `f : B̄ → X` with `f s₀ = f₀`, `f s₁ = f₁` and `q f = g π`;
(3) for every factorization `B ∐_A B → B̄ → B` of the fold map with `(s₀, s₁)` a monomorphism, there is such an
`f`.
The case `S = Δ[0]` is Kerodon's Corollary 4.6.3.9; the case `S = Δ[0]`, `A = ∅` is Proposition 4.6.3.1. The
route: in the category of simplicial sets under `A` and over `S`, with the model structure induced by the
Joyal model structure, `B` is cofibrant, `X` is fibrant, and a factorization as in (2) is a cylinder object
of `B`, good when `(s₀, s₁)` is a monomorphism; so (2) says that `f₀` and `f₁` are left homotopic, and (3)
follows from (2) because left homotopy from a cofibrant to a fibrant object is realized on every good
cylinder (Mathlib's `HomotopicalAlgebra` homotopy API). For (1) ⇔ (2) use the cylinder
`A ∐_{J × A} (J × B)` of 12.3.1 with `J = SSet.coherentIso`: maps out of it over `S` extending `(f₀, f₁)` are
the maps `J → Fun_{A//S}(B, X)` restricting to `f₀`, `f₁` at the two vertices, and an edge of an ∞-category is
an isomorphism if and only if it extends over `J` (`SSet.exists_extension_coherentIso_iff`). Kerodon's direct
proof is not used.

*Needs:* 12.3.1; `SSet.ihomOver.fixedRestriction`, `SSet.coherentIso`,
`SSet.exists_extension_coherentIso_iff`; §9.4 (fibrations of the Joyal model structure are the
isofibrations of simplicial sets); Mathlib's model structures on `Over` and `Under` and left homotopies
(`HomotopicalAlgebra.LeftHomotopyRel`); Part InfinityCategoryFoundations §5.4 (tag 01GQ).

**12.3.3.** Prove the criterion for a fixed categorical mapping cylinder (Kerodon, Cor. 4.6.3.10, tag 01KC;
Cor. 4.6.3.11, tag 01KD; Cor. 4.6.3.7, tag 01K9). In the situation of 12.3.2 let `(B̄, π, s₀, s₁)` be a
categorical mapping cylinder for `B` relative to `A`. Then `f₀` and `f₁` are isomorphic in `Fun_{A//S}(B, X)`
if and only if the lifting problem with top map `(f₀, f₁) : B ∐_A B → X`, left map `(s₀, s₁)`, right map `q`
and bottom map `g π : B̄ → S` has a solution; in particular the existence of a solution does not depend on the
cylinder. For `S = Δ[0]` and an ∞-category `C`: `f₀, f₁ : B → C` with `f₀|_A = f₁|_A` are isomorphic in
`Fun_{A/}(B, C)` if and only if there is `f : B̄ → C` with `f s₀ = f₀` and `f s₁ = f₁` (Corollary 4.6.3.11),
and for `A = ∅` they are isomorphic in `Fun(B, C)` under the same condition (Corollary 4.6.3.7). The route:
(1) ⇒ (3) and (2) ⇒ (1) of 12.3.2.

*Needs:* 12.3.1, 12.3.2.

### 12.4 Oriented fiber products

**12.4.1.** Define the oriented fiber product (Kerodon, Def. 4.6.4.1, tag 01KF). For maps of simplicial sets
`F : C → E` and `G : D → E`, `C ×⃗_E D = C ×_{Fun({0}, E)} Fun(Δ[1], E) ×_{Fun({1}, E)} D`, with projections to
`C`, `D` and `Fun(Δ[1], E)`. For a diagram `F : K → C`, regarded as a vertex of `Fun(K, C)`, and the diagonal
`C → Fun(K, C)`, the simplicial sets `C ×⃗_{Fun(K, C)} {F}` and `{F} ×⃗_{Fun(K, C)} C` are the fat slice and fat
coslice of HTT §4.2.1 (HTT, Rem. 4.2.1.9, p. 242). API:
- the square with vertices `C ×⃗_E D`, `Fun(Δ[1], E)`, `C × D`, `E × E` is a pullback; vertices are triples
  `(c, d, e : F c → G d)` (Kerodon, Rem. 4.6.4.5, tag 034Z);
- functoriality in the cospan `C → E ← D`; base change: for `C' → C`, `D' → D`,
  `C' ×⃗_E D' ≅ (C' × D') ×_{C × D} (C ×⃗_E D)`; `Fun(J, C ×⃗_E D) ≅ Fun(J, C) ×⃗_{Fun(J, E)} Fun(J, D)`;
- for ∞-categories, the homotopy fiber product `C ×^h_E D` (§10.3, tag 032Z) is the full subcomplex of
  `C ×⃗_E D` on the triples with `e` an isomorphism (Kerodon, Rem. 4.6.4.5, tag 034Z);
- `(C ×⃗_E D)ᵒᵖ ≅ Dᵒᵖ ×⃗_{Eᵒᵖ} Cᵒᵖ` (Kerodon, Rem. 4.6.4.8, tag 01KL);
- `C ×⃗_{Δ[0]} D ≅ C × D` (Kerodon, Ex. 4.6.4.7, tag 02C6);
- `{X} ×⃗_C {Y} = Hom_C(X, Y)` for vertices `X`, `Y` of `C`, as subcomplexes of `Fun(Δ[1], C)` (Kerodon,
  Ex. 4.6.4.12, tag 01KP);
- for functors of ordinary categories, `N(Comma F G) ≅ N(𝒞) ×⃗_{N(ℰ)} N(𝒟)` with Mathlib's
  `CategoryTheory.Comma` (Kerodon, Ex. 4.6.4.6, tag 01KJ);
- `Fun(J ⋄ K, C) ≅ Fun(J, C) ×⃗_{Fun(J × K, C)} Fun(K, C)`, the maps being induced by the projections of
  `J × K` (Kerodon, Ex. 4.6.4.9, tag 05YH);
- universal property (Kerodon, Rem. 4.6.4.11, tag 01KN; HTT, p. 241): for `F : K → C` and every `J`, natural
  isomorphisms `Fun(J, C ×⃗_{Fun(K, C)} {F}) ≅ Fun_{K/}(J ⋄ K, C)` and
  `Fun(J, {F} ×⃗_{Fun(K, C)} C) ≅ Fun_{K/}(K ⋄ J, C)`; on vertices, maps `J → C ×⃗_{Fun(K, C)} {F}` are the maps
  `J ⋄ K → C` restricting to `F` on `K`. Thus `C ↦ C ×⃗_{Fun(K, C)} {F}` is right adjoint to
  `− ⋄ K : SSet ⥤ Under K`.
Witness for the orientation: for `C = Δ[1]`, `{0} ×⃗_C {1} = Δ[0]` and `{1} ×⃗_C {0} = ∅`.

*Needs:* 12.2.2; `SSet.mappingSpace`, `SSet.ihomOver.fixedRestriction`, `CategoryTheory.Comma`,
`CategoryTheory.nerve`, `SSet.opFunctor`; Part InfinityCategoryFoundations §10.3 (tag 032Z).

**12.4.2.** Prove that the projection of an oriented fiber product is an isofibration (Kerodon, Prop. 4.6.4.2,
tag 01KG; Cor. 4.6.4.3, tag 01KH). Let `E` be an ∞-category and `F : C → E`, `G : D → E` maps of simplicial
sets. Then `θ : C ×⃗_E D → C × D` is an isofibration of simplicial sets. If `C` and `D` are ∞-categories, then
`C ×⃗_E D` is an ∞-category. The route: `θ` is a pullback of `Fun(Δ[1], E) → Fun(∂Δ[1], E)`, an isofibration of
∞-categories (§8.5, tag 01F3), and the fibrations of the Joyal model structure are stable under pullback.

*Needs:* 12.4.1; Part InfinityCategoryFoundations §8.5 (tag 01F3), §9.4, §9.1 (tag 01FV).

**12.4.3.** Prove the homotopy invariance of oriented fiber products (Kerodon, Rem. 4.6.4.4, tag 03PN). For a
commutative diagram of ∞-categories with rows `C → E ← D` and `C' → E' ← D'` whose three vertical maps are
equivalences of ∞-categories, the induced map `C ×⃗_E D → C' ×⃗_{E'} D'` is an equivalence of ∞-categories.
The route: apply the invariance of pullbacks along isofibrations (§10.3, tag 03PM) to the cospans
`C × D → Fun(∂Δ[1], E) ← Fun(Δ[1], E)`.

*Needs:* 12.4.1, 12.4.2; Part InfinityCategoryFoundations §10.3 (tag 03PM), §8.5 (tag 01F3).

**12.4.4.** Prove the oriented fiber product description of diagrams on a join (Kerodon, Ex. 4.6.4.9, tag
05YH). For simplicial sets `J`, `K` and an ∞-category `C`, precomposition with `c_{J,K} : J ⋄ K → J ⋆ K`,
followed by the isomorphism of 12.4.1, is an equivalence of ∞-categories
`Fun(J ⋆ K, C) → Fun(J, C) ×⃗_{Fun(J × K, C)} Fun(K, C)`. For `K = Δ[0]` this reads
`Fun(J ⋆ Δ[0], C) ≃ Fun(J, C) ×⃗_{Fun(J, C)} C`. The route: 12.2.4 and the definition of categorical
equivalence.

*Needs:* 12.2.4, 12.4.1; Part InfinityCategoryFoundations §9.1 (tag 01E8).

**12.4.5.** Prove that the projections from fat slices are left and right fibrations (Kerodon, Prop. 4.6.4.13,
tag 01KQ; Cor. 4.6.4.14, tag 01KR; HTT, Prop. 4.2.1.6, p. 241; Cisinski, Prop. 4.2.7). Let `q : X → S` be an
isofibration of simplicial sets, `K₀ ⊆ K` a subcomplex, `p : K → X` a diagram, `p₀ = p|_{K₀}`, `r = q p`,
`r₀ = q p₀`. Then the canonical map
`{p} ×⃗_{Fun(K, X)} X → ({p₀} ×⃗_{Fun(K₀, X)} X) ×_{{r₀} ×⃗_{Fun(K₀, S)} S} ({r} ×⃗_{Fun(K, S)} S)`
is a left fibration, and dually
`X ×⃗_{Fun(K, X)} {p} → (X ×⃗_{Fun(K₀, X)} {p₀}) ×_{S ×⃗_{Fun(K₀, S)} {r₀}} (S ×⃗_{Fun(K, S)} {r})`
is a right fibration. In particular (`S = Δ[0]`, `K₀ = ∅`), for an ∞-category `C` and `F : K → C` the
projections `{F} ×⃗_{Fun(K, C)} C → C` and `C ×⃗_{Fun(K, C)} {F} → C` are a left and a right fibration; and for
an ∞-category `D` with an object `X` and any map of simplicial sets `F : C → D`, the projection
`{X} ×⃗_D C → C` is a left fibration and `C ×⃗_D {X} → C` is a right fibration (Kerodon's statements, the
second by base change along `F`). The route: by the universal property of 12.4.1, a lifting problem against
a left anodyne `U → V` is a lifting problem of `(K ⋄ U) ∐_{K₀ ⋄ U} (K₀ ⋄ V) → K ⋄ V` against `q`; this map is a
trivial cofibration of the Joyal model structure by 12.2.6.

*Needs:* 12.2.6, 12.4.1; §9.4; Part InfinityCategoryFoundations §6.1 (tag 00T9), §6.4 (tag 014X).

**12.4.6.** Construct the slice diagonal and coslice diagonal morphisms (Kerodon, Constr. 4.6.4.15, tag 02GH).
For `F : K → C`, the composite `C_{/F} ⋄ K → C_{/F} ⋆ K → C` of `c` with the counit of the slice adjunction
corresponds by 12.4.1 to `δ_{/F} : C_{/F} → C ×⃗_{Fun(K, C)} {F}`; dually `K ⋄ C_{F/} → K ⋆ C_{F/} → C` gives
`δ_{F/} : C_{F/} → {F} ×⃗_{Fun(K, C)} C`. Here `C_{/F}` and `C_{F/}` are `SSet.slice F` and `SSet.coslice F`.
API:
- on maps from `J`, `δ_{/F}` is precomposition with `c_{J,K}` from `Hom_{K/}(J ⋆ K, C)` to
  `Hom_{K/}(J ⋄ K, C)` (Kerodon, Rem. 4.6.4.16, tag 02GJ); `δ_{/F}` is the mate of the natural transformation
  `c_{−,K}` between the left adjoints;
- `δ_{/F}` and `δ_{F/}` are monomorphisms (Kerodon, Rem. 4.6.4.17, tag 01KT), commute with the projections to
  `C`, are natural in `C` and `K`, and are exchanged by passage to opposites;
- writing `F̂` for `F` as a vertex of `Fun(K, C)`, `δ_{/F}` factors uniquely through the monomorphism
  `C ×_{Fun(K, C)} Fun(K, C)_{/F̂} → C ×⃗_{Fun(K, C)} {F̂}` induced by the slice diagonal of `Fun(K, C)` at `F̂`,
  giving `C_{/F} → C ×_{Fun(K, C)} Fun(K, C)_{/F̂}`; dually `C_{F/} → Fun(K, C)_{F̂/} ×_{Fun(K, C)} C` (Kerodon,
  Exercise 4.6.4.18, tag 02GK);
- for an ordinary category `𝒞` and a functor `F`, `δ_{/F}` and `δ_{F/}` for `N(𝒞)` are isomorphisms (Kerodon,
  Ex. 4.6.5.11, tag 01L6; §7.1, tag 015Y).

*Needs:* 12.2.2, 12.4.1; `SSet.slice`, `SSet.slice.homEquiv`, `SSet.coslice`, `SSet.coslice.homEquiv`,
`SSet.slice.π`, `SSet.coslice.π`; Part InfinityCategoryFoundations §7.5 (tag 017W, tag 0189).

**12.4.7.** Prove that the slice and coslice diagonal morphisms are equivalences (Kerodon, Thm 4.6.4.19, tag
01KU; Cor. 4.6.4.20, tag 02VT; HTT, Prop. 4.2.1.5, p. 241; Cisinski, Prop. 4.2.9). For an ∞-category `C` and a
diagram `F : K → C`, the maps `δ_{/F} : C_{/F} → C ×⃗_{Fun(K, C)} {F}` and
`δ_{F/} : C_{F/} → {F} ×⃗_{Fun(K, C)} C` are equivalences of ∞-categories; in particular, for an object `X`,
`C_{/X} → C ×⃗_C {X}` and `C_{X/} → {X} ×⃗_C C` are equivalences. The route (Cisinski): `− ⋆ K` and `− ⋄ K` are
left Quillen functors `SSet ⥤ Under K` and `c_{−,K}` is a natural weak equivalence between them (12.2.5);
their right adjoints send `K → C` to `C_{/F}` and to `C ×⃗_{Fun(K, C)} {F}`, and the mate of a natural weak
equivalence between left Quillen functors is a weak equivalence on fibrant objects, because the total derived
functors are isomorphic. Source and target are ∞-categories (§7.6, tag 018F; 12.4.2). Kerodon's route
(Lemma 4.6.4.25, tag 01KV, with 12.3.3) is recorded in 12.6.3.

*Needs:* 12.2.5, 12.4.1, 12.4.2, 12.4.6; §9.4; ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.3;
Part InfinityCategoryFoundations §7.6 (tag 018F), §9.1 (tag 01EA).

**12.4.8.** Prove that slices are invariant under equivalence (Kerodon, Cor. 4.6.4.21, tag 02GL; HTT,
Prop. 1.2.9.3, p. 43). If `G : C → D` is an equivalence of ∞-categories and `F : K → C` a diagram, then
`C_{/F} → D_{/(G F)}` and `C_{F/} → D_{(G F)/}` are equivalences of ∞-categories. The route: by 12.4.7 it
suffices to treat `C ×⃗_{Fun(K, C)} {F} → D ×⃗_{Fun(K, D)} {G F}`, which is 12.4.3.

*Needs:* 12.4.3, 12.4.7; Part InfinityCategoryFoundations §10.1 (tag 01HA).

**12.4.9.** Prove that slices preserve categorical pullback squares (Kerodon, Cor. 4.6.4.22, tag 069H; HTT,
Lemma 5.4.5.4, p. 436). Given a categorical pullback square of ∞-categories with vertices `C'`, `C`, `D'`, `D`
(maps `G : C' → C`, `F' : C' → D'`, `F : C → D`, `G' : D' → D`) and a diagram `q : K → C'`, the square of slice
∞-categories `C'_{/q}`, `C_{/(G q)}`, `D'_{/(F' q)}`, `D_{/(F G q)}` is a categorical pullback square; likewise
for coslices. The route (Kerodon): factor `F` as an equivalence followed by an isofibration (§10.3, tag
02VM), use 12.4.8 and homotopy invariance of categorical pullback squares (§10.3, tag 033K) to reduce to a
strict pullback square with `F` an isofibration; then the square of slices is a strict pullback along an
isofibration (§8.3, tag 069C; §10.3, tag 033R).

*Needs:* 12.4.8; Part InfinityCategoryFoundations §8.3 (tag 069C), §10.3 (tag 02VM, tag 033K, tag 033P, tag
033R).

**12.4.10.** Prove the truncatedness of slices of right fibrations (Kerodon, Cor. 4.6.4.23, tag 06QQ). Let
`U : E → C` be a right fibration of ∞-categories, `F : K → E` a diagram, and `n`, `k` integers such that `K` is
`(k − 1)`-connective and every fiber of `U` is `n`-truncated. Then `U_{/F} : E_{/F} → C_{/(U F)}` is a right
fibration and each of its fibers is `(n − k)`-truncated. The route (Kerodon): the first assertion is §7.6
(tag 05P4); by 12.4.7 the fibers may be computed for
`E ×⃗_{Fun(K, E)} {F} → C ×⃗_{Fun(K, C)} {U F}`; over an object `c` of `C` this map factors as an inclusion `ι`
followed by a trivial Kan fibration (a pullback of
`Fun(Δ[1] × K, E) → Fun(Δ[1] × K, C) ×_{Fun({1} × K, C)} Fun({1} × K, E)`, §6.6, tag 00TE), and `ι` is a
homotopy pullback of the diagonal `E_c → Fun(K, E_c)`, which is `(n − k)`-truncated (§3.9, tag 05P3; §3.9,
tag 0569).

*Needs:* 12.4.7, 12.1.2; Part InfinityCategoryFoundations §3.1 (tag 04GL), §3.7 (tag 054P), §3.9 (tag 055Z,
tag 0569, tag 05P3), §6.6 (tag 00TE), §7.6 (tag 05P4), §8.3 (tag 01NV), §2.1 (tag 010U).

**12.4.11.** Prove that slices of sufficiently truncated right fibrations are trivial (Kerodon,
Cor. 4.6.4.24, tag 05YA). Let `U : E → C` be a right fibration of ∞-categories and `F : K → E` a diagram. If
every fiber of `U` is `n`-truncated and `K` is `(n + 1)`-connective, then `U_{/F} : E_{/F} → C_{/(U F)}` is a
trivial Kan fibration. The route: by 12.4.10 with `k = n + 2` the fibers are `(−2)`-truncated, that is
contractible Kan complexes; a right fibration with contractible fibers is a trivial Kan fibration (§8.2, tag
01NU).

*Needs:* 12.4.10; Part InfinityCategoryFoundations §8.2 (tag 01NU).

### 12.5 Pinched morphism spaces

For vertices `X`, `Y` of a simplicial set `C`, the left-pinched space `Hom^L_C(X, Y) = C_{X/} ×_C {Y}` and the
right-pinched space `Hom^R_C(X, Y) = {X} ×_C C_{/Y}` (Kerodon, Constr. 4.6.5.1, tag 01KX) are Tau Ceti's
`SSet.leftMappingSpace` and `SSet.rightMappingSpace`, with `leftMappingSpace.cosliceFiberIso` and
`rightMappingSpace.sliceFiberIso`. Their `n`-simplices are the `(n + 1)`-simplices of `C` with first vertex `X`
and constant face `d₀` at `Y`, respectively last vertex `Y` and constant face `d_{n+1}` at `X` (Kerodon,
Rem. 4.6.5.2, tag 01KY; `map_const_zero`, `map_const_succ`, `map_const_castSucc`, `map_const_last`), and their
vertices are the edges from `X` to `Y` (`obj₀Equiv`). For an ∞-category `C` both are Kan complexes (Kerodon,
Prop. 4.6.5.5, tag 01L0; `leftMappingSpace.kanComplex`, `rightMappingSpace.kanComplex`), their `π₀` is
`Hom_{hC}(X, Y)` (Kerodon, Rem. 4.6.5.6, tag 01L1; `π₀Equiv`), and the pinch inclusions
`ι^L : Hom^L_C(X, Y) ⟶ Hom_C(X, Y)` and `ι^R : Hom^R_C(X, Y) ⟶ Hom_C(X, Y)`
(`leftMappingSpace.toMappingSpace`, `rightMappingSpace.toMappingSpace`) are monomorphisms, bijective on
vertices (Kerodon, Rem. 4.6.5.8, tag 01L3; Rem. 4.6.5.9, tag 01L4) and homotopy equivalences (Kerodon,
Prop. 4.6.5.10, tag 01L5; `leftMappingSpace.isWeakHomotopyEquivalence_toMappingSpace`,
`rightMappingSpace.isWeakHomotopyEquivalence_toMappingSpace`). For the differential graded nerve the
left-pinched space is the Eilenberg–MacLane space of the morphism complex (Kerodon, Ex. 4.6.5.14, tag 01L9;
`TauCeti.dgNerve.leftMappingSpaceIso`, `leftMappingSpaceIsoCochainToSSet`).

**12.5.1.** Prove the remaining formal properties of the pinched morphism spaces (Kerodon, Rem. 4.6.5.3,
tag 01KZ; Rem. 4.6.5.4, tag 0574; Ex. 4.6.5.11, tag 01L6). (a) `Hom^L_{Cᵒᵖ}(X, Y) ≅ Hom^R_C(Y, X)ᵒᵖ` and
`Hom^R_{Cᵒᵖ}(X, Y) ≅ Hom^L_C(Y, X)ᵒᵖ`, compatibly with the pinch inclusions and with
`Hom_{Cᵒᵖ}(X, Y) ≅ Hom_C(Y, X)ᵒᵖ` (the first is `leftMappingSpace.rightMappingSpaceOpIso`). (b) For `n ≥ 0`,
`Hom^L_{cosk_n(C)}(X, Y) ≅ cosk_{n−1}(Hom^L_C(X, Y))` and likewise for `Hom^R`; in particular the pinched spaces
of an `n`-coskeletal simplicial set are `(n − 1)`-coskeletal. (c) Both constructions are functorial in `C`,
commute with products and with limits of diagrams of simplicial sets, and a monomorphism `C ⟶ D` induces
monomorphisms. (d) For the nerve of a category, more generally for a strict Segal simplicial set, both pinched
spaces are the constant simplicial sets on the set of morphisms (`rightMappingSpace.constEdgeIso`), and the
slice and coslice diagonals of §12.4.6 are isomorphisms. The route: (a) from `SSet.join.opIso` and the
definitions; (b) from the description of slices of coskeleta (§7.5, tag 056Y).

*Needs:* `SSet.leftMappingSpace`, `SSet.rightMappingSpace`, `SSet.join.opIso`; §7.5 (tag 056Y); §3.3
(tag 052L).

**12.5.2.** Prove that the library's pinch inclusions are the restrictions of the slice and coslice diagonals
(Kerodon, Constr. 4.6.5.7, tag 01L2). For vertices `X`, `Y` of a simplicial set `C`, the coslice diagonal
`δ_{X/} : C_{X/} ⟶ {X} ×⃗_C C` and the slice diagonal `δ_{/Y} : C_{/Y} ⟶ C ×⃗_C {Y}` of §12.4.6 restrict on the
fibers over `Y` and `X` to maps `Hom^L_C(X, Y) ⟶ Hom_C(X, Y)` and `Hom^R_C(X, Y) ⟶ Hom_C(X, Y)`, which are equal to
`leftMappingSpace.toMappingSpace` and `rightMappingSpace.toMappingSpace`. Consequently, for an ∞-category `C`,
Prop. 4.6.5.10 is the statement that the equivalences of §12.4.7 induce homotopy equivalences on fibers.

*Needs:* §12.4.6; `leftMappingSpace.toMappingSpace`, `rightMappingSpace.toMappingSpace`.

**12.5.3.** Prove the comparison of the fibers of a slice with the fibers of the oriented fiber product (HTT,
Cor. 4.2.1.7, p. 242; Kerodon, Thm 4.6.4.19, tag 01KU, on fibers). Let `C` be an ∞-category, `p : K ⟶ C` a
diagram and `v` a vertex of `C`. Then the maps
`C_{p/} ×_C {v} ⟶ ({p} ×⃗_{Fun(K, C)} C) ×_C {v}` and `{v} ×_C C_{/p} ⟶ {v} ×_C (C ×⃗_{Fun(K, C)} {p})` induced by the
coslice and slice diagonals are homotopy equivalences of Kan complexes. The route: both sides are left,
respectively right, fibrations over `C` (§7.6, tag 018F; §12.4.5), the diagonal is an equivalence of
∞-categories over `C` (§12.4.7), hence a covariant, respectively contravariant, equivalence (§11.6.1), and the
fiberwise criterion §11.2.3 applies.

*Needs:* §12.4.5, §12.4.7; §11.2 (Cisinski, Thm 4.1.16), §11.6; §7.6 (tag 018F).

### 12.6 Digression: diagrams in slice ∞-categories

**12.6.1.** Define the two-sided slice `C_{f₋/ /f₊}` (Kerodon, Notation 4.6.6.1, tag 04HZ; Rem. 4.6.6.2,
tag 01NR). Let `f± : K₋ ⋆ K₊ ⟶ C` be a map of simplicial sets with restrictions `f₋`, `f₊`. It determines
`f̃₋ : K₋ ⟶ C_{/f₊}` and `f̃₊ : K₊ ⟶ C_{f₋/}`, and `C_{f₋/ /f₊}` is the coslice `(C_{/f₊})_{f̃₋/}`. API: maps
`Y ⟶ C_{f₋/ /f₊}` correspond bijectively to maps `K₋ ⋆ Y ⋆ K₊ ⟶ C` restricting to `f±` on `K₋ ⋆ K₊`, naturally in
`Y`; hence a canonical isomorphism `(C_{/f₊})_{f̃₋/} ≅ (C_{f₋/})_{/f̃₊}` (Tau Ceti's `slice.iteratedIso`,
`coslice.iteratedIso`, `join.leftTripleHomEquiv`, `join.rightTripleHomEquiv`); for an ∞-category `C` it is an
∞-category; it depends on `f±`, not only on `f₋` and `f₊` (Kerodon, Warning 4.6.6.3, tag 04J0): for
`K₋ = K₊ = Δ[0]` it is `Hom`-like data over the chosen edge.

*Needs:* `SSet.slice`, `SSet.coslice`, `SSet.slice.iteratedIso`, `SSet.TripleJoinData`.

**12.6.2.** Construct the comparison map `θ : Fun(K, C_{f₋/ /f₊}) ⟶ Fun(K₋ ⋆ K ⋆ K₊, C) ×_{Fun(K₋ ⋆ K₊, C)} {f±}`
(Kerodon, Constr. 4.6.6.4, tag 04J1). With `M = Fun(K, C_{f₋/ /f₊})`, it classifies the composite
`M × (K₋ ⋆ K ⋆ K₊) ⟶ (M × K₋) ⋆ (M × K) ⋆ (M × K₊) ⟶ K₋ ⋆ C_{f₋/ /f₊} ⋆ K₊ ⟶ C` of the comparison of a product with
a join (§7.3), the join of the projections with the evaluation, and the map of §12.6.1. API: naturality in
`K`; for `K = Δ[0]` it is a map `C_{f₋/ /f₊} ⟶ Fun(K₋ ⋆ Δ[0] ⋆ K₊, C) ×_{Fun(K₋ ⋆ K₊, C)} {f±}`.

*Needs:* §12.6.1; §7.3 (tag 016K).

**12.6.3.** Prove that `θ` is an equivalence when `K₋` is empty (Kerodon, Lemma 4.6.6.7, tag 04J4;
Lemma 4.6.4.25, tag 01KV). Let `C` be an ∞-category and `f₊ : K₊ ⟶ C` a diagram. For every simplicial set `K`
the map `θ : Fun(K, C_{/f₊}) ⟶ Fun(K ⋆ K₊, C) ×_{Fun(K₊, C)} {f₊}` is an equivalence of ∞-categories; for
`K = Δ[0]`, `C_{/f₊} ⟶ Fun(K₊◁, C) ×_{Fun(K₊, C)} {f₊}` is an equivalence (Kerodon, Ex. 4.6.6.8, tag 04J5). The
route is Kerodon's: the blunt join comparison `K ⋄ K₊ ⟶ K ⋆ K₊` is a categorical equivalence (§12.2.4), which
identifies the target up to equivalence with `Fun(K, C) ×⃗_{Fun(K × K₊, C)} {f₊ ∘ pr}`; the slice diagonal of
§12.4.7 for the ∞-category `Fun(K, C)` and the isomorphism `Fun(K, C_{/f₊}) ⟶ Fun(K, C)_{/…}` over it, with the
fiber statement of §10.3 (tag 01HK), conclude.

*Needs:* §12.2.4, §12.4.7; §10.3 (tags 01HK, 033P).

**12.6.4.** Prove that `θ` is an equivalence in general (Kerodon, Thm 4.6.6.5, tag 04J2; Ex. 4.6.6.6,
tag 04J3). Let `C` be an ∞-category and `f± : K₋ ⋆ K₊ ⟶ C` a diagram. For every simplicial set `K` the comparison
map `θ` of §12.6.2 is an equivalence of ∞-categories; in particular
`C_{f₋/ /f₊} ⟶ Fun(K₋ ⋆ Δ[0] ⋆ K₊, C) ×_{Fun(K₋ ⋆ K₊, C)} {f±}` is an equivalence. The route: apply §12.6.3 to
`C_{/f₊}` in its coslice form and then to `C`, and paste the resulting categorical pullback squares (§10.3,
tags 033P, 033J).

*Needs:* §12.6.2, §12.6.3; §10.3 (tags 033P, 033J).

**12.6.5.** Prove the categorical pullback square for restriction (Kerodon, Cor. 4.6.6.9, tag 04J6). Let `C` be
an ∞-category, `f± : K₋ ⋆ K₊ ⟶ C` a diagram and `A ⊆ B` simplicial sets. Then the square with vertices
`Fun(B, C_{f₋/ /f₊})`, `Fun(K₋ ⋆ B ⋆ K₊, C)`, `Fun(A, C_{f₋/ /f₊})`, `Fun(K₋ ⋆ A ⋆ K₊, C)` is a categorical pullback
square. The route: §12.6.4 for `A` and `B`, the restriction maps being isofibrations (§8.5, tag 01F3), and
§10.3 (tag 033P).

*Needs:* §12.6.4; §8.5 (tag 01F3); §10.3 (tag 033P).

**12.6.6.** Prove the comparison of a slice with the slice of the functor ∞-category (Kerodon,
Variant 4.6.6.10, tag 02GN; Cisinski, Prop. 4.2.12 for an object). Let `C` be an ∞-category and `f : K ⟶ C` a
diagram, regarded as an object `F` of `Fun(K, C)`. Then the functors
`C_{/f} ⟶ C ×_{Fun(K, C)} Fun(K, C)_{/F}` and `C_{f/} ⟶ Fun(K, C)_{F/} ×_{Fun(K, C)} C` of §12.4.6 are equivalences
of ∞-categories. The route: compose with the slice diagonal of the ∞-category `Fun(K, C)`, an equivalence
(§12.4.7) which is stable under the base change along the isofibration (§12.4.5; §10.3, tag 033M), to obtain
the slice diagonal of `C`, an equivalence by §12.4.7; two out of three.

*Needs:* §12.4.5, §12.4.6, §12.4.7; §10.3 (tag 033M).

### 12.7 Morphism spaces in the homotopy coherent nerve

`Path[S]`, `N^hc` and their orientation are those of §1.0; in particular `Path[Q]` for a partially ordered set
orders chains by reverse inclusion.

**12.7.1.** Define the simplicial category `E[K]` (Kerodon, Notation 4.6.7.1, tag 01LB). For a simplicial set
`K`, `E[K]` has two objects `x`, `y`, with `sHom x y = K`, `sHom y x = ∅` and `sHom x x = sHom y y = Δ[0]`. API:
for a simplicial category `C` with objects `X`, `Y`, simplicial functors `E[K] ⟶ C` sending `x`, `y` to `X`, `Y`
correspond bijectively to maps `K ⟶ sHom X Y`, naturally in `K` and `C` (Kerodon, Rem. 4.6.7.2, tag 01LC;
§1.0.8, tag 00LS); `K ↦ E[K]` preserves connected colimits and monomorphisms.

*Needs:* `CategoryTheory.SimplicialCategory`, `CategoryTheory.EnrichedFunctor`; §1.0.8.

**12.7.2.** Construct the comparison map `θ : sHom X Y ⟶ Hom^L_{N^hc(C)}(X, Y)` (Kerodon, Constr. 4.6.7.3,
tag 01LD). For `n ≥ 0` let `{x} ⋆ [n]` be `[n]` with a least element `x` adjoined, and let
`π : Path[{x} ⋆ [n]] ⟶ E[Δ[n]]` be the simplicial functor with `π(x) = x`, `π(i) = y`, given on
`sHom x m` by the nerve of the monotone map `S = {x < i₀ < ⋯ < i_k = m} ↦ i₀` from chains ordered by reverse
inclusion to `[n]`, and constant on `sHom i j` for `i ≤ j` in `[n]`. For an `n`-simplex `σ` of `sHom X Y` with
classifying functor `F_σ : E[Δ[n]] ⟶ C`, `θ(σ)` is the `(n + 1)`-simplex `F_σ ∘ π` of `N^hc(C)`, an `n`-simplex of
the left-pinched space. API: `θ` is a map of simplicial sets, natural in simplicial functors; on vertices it is
the identification of morphisms of `C` with edges of `N^hc(C)`; the opposite form: applying the construction to
`Cᵒᵖ` gives `θ' : (sHom X Y)ᵒᵖ ⟶ Hom^R_{N^hc(C)}(X, Y)` (Kerodon, Rem. 4.6.7.9, tag 01LH); in terms of the
library, `θ'` for the conjugate simplicial category is a map `sHom X Y ⟶ Hom^R_{SimplicialNerve C}(X, Y)` (HTT,
Prop. 2.2.2.13, p. 78).

*Needs:* §12.7.1; §1.0.2, §1.0.3; `SSet.leftMappingSpace`.

**12.7.3.** Construct the suspension `Σ(K)` and the functor `Φ` (Kerodon, Constr. 4.6.7.10, tag 01LJ). For a
simplicial set `K`, `Σ(K)` is the pushout of `{x} ⋆ K` and `{y}` along `K`, and
`Φ(K) = sHom_{Path[Σ(K)]} x y`. API: `Σ(Δ[0]) = Δ[1]` and `Φ(Δ[0]) = Δ[0]` (Kerodon, Ex. 4.6.7.11, tag 01LK);
for a simplicial set `D` with vertices `X`, `Y`, maps `K ⟶ Hom^L_D(X, Y)` correspond bijectively to maps
`Σ(K) ⟶ D` sending `x`, `y` to `X`, `Y` (Kerodon, Rem. 4.6.7.12, tag 01LL); `Path[Σ(K)] ≅ E[Φ(K)]`, and the
`m`-simplices of `Φ(K)` are the pairs `(σ, I)` of §1.0.6 for `S = Σ(K)` (Kerodon, Rem. 4.6.7.13, tag 01LM);
`Φ` preserves monomorphisms (Kerodon, Rem. 4.6.7.14, tag 01LN); the `m`-simplices of `Φ(Δ[n])` are the chains
`S₀ ⊇ ⋯ ⊇ S_m` of nonempty subsets of `[n]` with `S_m` a singleton `{s}` and `s = min S_i` for all `i` (Kerodon,
Ex. 4.6.7.27, tag 01M0).

*Needs:* §1.0.5, §1.0.6; §12.7.1; `SSet.join`.

**12.7.4.** Prove the adjunction between `Φ` and left-pinched morphism spaces of homotopy coherent nerves
(Kerodon, Lemma 4.6.7.15, tag 01LP; Cor. 4.6.7.16, tag 01LQ; Cor. 4.6.7.18, tag 01LR; Cor. 4.6.7.19, tag 01LS;
Cor. 4.6.7.21, tag 01LU). For a simplicial set `K` and a simplicial category `C` with objects `X`, `Y`: simplicial
functors `Path[Σ(K)] ⟶ C` sending `x`, `y` to `X`, `Y` correspond to maps `Φ(K) ⟶ sHom X Y`; hence maps
`K ⟶ Hom^L_{N^hc(C)}(X, Y)` correspond bijectively to maps `Φ(K) ⟶ sHom X Y`, naturally in `K` and `C`. In
particular `Hom^L_{N^hc(C)}(X, Y)` depends only on the simplicial set `sHom X Y` (Kerodon, Rem. 4.6.7.17,
tag 03LK), `Φ` is left adjoint to `B ↦ Hom^L_{N^hc(E[B])}(x, y)`, the latter is the functor associated with the
cosimplicial object `[n] ↦ Φ(Δ[n])` (Kerodon, Rem. 4.6.7.20, tag 01LT), and `Φ` preserves colimits. The route:
§12.7.3 and the adjunction `Path ⊣ N^hc`.

*Needs:* §12.7.1, §12.7.3; §1.0.5.

**12.7.5.** Prove that `ρ_K : Φ(K) ⟶ K` is a categorical equivalence (Kerodon, Constr. 4.6.7.22, tag 01LV;
Prop. 4.6.7.23, tag 01LW; Cor. 4.6.7.24, tag 01LX; HTT, Prop. 2.2.2.7, p. 76). Let `ρ_K : Φ(K) ⟶ K` be the map
corresponding under §12.7.4 to the comparison map `θ` of §12.7.2 for `E[K]`. Then `ρ_K` is a categorical
equivalence of simplicial sets for every `K`; consequently `Φ` preserves categorical equivalences. The route:
`Φ` and the identity preserve colimits and monomorphisms and `ρ` is natural, so by the skeletal filtration, the
gluing lemma for categorical pushout squares (§10.5, tag 0345), coproducts (§10.4, tag 023C) and sequential
colimits along monomorphisms (ModelCategoryTheory, Part ModelCategories §3.2.6, for the Joyal model structure)
it suffices to treat `K = Δ[n]` (the saturation principle of ModelCategoryTheory, Part CylinderModelStructures §1.4.4;
Cisinski, Cor. 1.3.10). There Kerodon's map `Φ(Δ[n]) × Δ[1] ⟶ Φ(Δ[n+1])` (Kerodon, Constr. 4.6.7.28, tag 01M1)
exhibits `Φ(Δ[n+1])` as the blunt join `Δ[0] ⋄ Φ(Δ[n])` (Kerodon, Lemma 4.6.7.29, tag 01M2; Rem. 4.6.7.30,
tag 01M3), compatibly with `Δ[n+1] = Δ[0] ⋆ Δ[n]`, and the comparison of the blunt join with the join
(§12.2.4) gives the induction step.

*Needs:* §12.7.2, §12.7.4; §12.2.3, §12.2.4; §10.4 (tag 023C), §10.5 (tag 0345); ModelCategoryTheory, Part
ModelCategories §3.2.6, Part CylinderModelStructures §1.4.4.

**12.7.6.** Prove the comparison theorem for morphism spaces of the homotopy coherent nerve (Kerodon,
Thm 4.6.7.8, tag 01LG; Cor. 4.6.7.25, tag 01LY; Cor. 4.6.7.26, tag 01LZ; Thm 4.6.7.5, tag 01LE). Let `C` be a
simplicial category with objects `X`, `Y`. (a) If `sHom X Y` is an ∞-category, then `Hom^L_{N^hc(C)}(X, Y)` is an
∞-category and `θ : sHom X Y ⟶ Hom^L_{N^hc(C)}(X, Y)` is an equivalence of ∞-categories; two maps
`K ⟶ Hom^L_{N^hc(C)}(X, Y)` are isomorphic as diagrams if and only if the corresponding maps `Φ(K) ⟶ sHom X Y`
are. (b) If `C` is locally Kan, `θ` is a homotopy equivalence of Kan complexes, and so is its composite with
the pinch inclusion, `sHom X Y ⟶ Hom_{N^hc(C)}(X, Y)` (Kerodon, Rem. 4.6.7.6, tag 01LF). (c) For Kan complexes
`X`, `Y` this gives a homotopy equivalence `Fun(X, Y) ⟶ Hom_𝒮(X, Y)`, which is not an isomorphism (Kerodon,
Ex. 4.6.7.7, tag 06QR). (d) For a differential graded category `𝒞` the isomorphism
`K(Hom_𝒞(X, Y)_*) ≅ Hom^L_{N^dg(𝒞)}(X, Y)` factors as `θ` for `𝒞^Δ` followed by the map induced by the trivial
Kan fibration of §12.0.1 (Kerodon, Exercise 4.6.7.4, tag 01PZ). The route: by §12.7.4 and §12.7.5, `Φ` is a left
Quillen functor of the Joyal model structure to itself, so its right adjoint preserves fibrant objects, and
`ρ : Φ ⇒ id` is a natural weak equivalence between left Quillen functors; hence its mate, which is `θ` for
`E[B]`, is a weak equivalence on fibrant `B` (ModelCategoryTheory, Part ModelCategories §2.1.3), and the general
case follows from the dependence on `sHom X Y` only. The opposite form of Kerodon, Rem. 4.6.7.9 (tag 01LH) is
the equivalence `(sHom X Y)ᵒᵖ ⟶ Hom^R_{N^hc(C)}(X, Y)`.

*Needs:* §12.7.2, §12.7.4, §12.7.5; §12.0.1; §9.4, §9.5; ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.3;
Tau Ceti `leftMappingSpace.isWeakHomotopyEquivalence_toMappingSpace`.

### 12.8 Composition of morphisms

The library states composition in diagrammatic order, `Hom(X, Y) ⊗ Hom(Y, Z) ⟶ Hom(X, Z)`
(`SSet.mappingSpace.comp`, Mathlib's `EnrichedCategory.eComp`); Kerodon writes
`Hom(Y, Z) × Hom(X, Y) → Hom(X, Z)`. The statements below are in the library's order.

**12.8.1.** Define the simplicial set of composable chains `Hom_C(X₀, X₁, …, X_n)` (Kerodon, Notation 4.6.8.1,
tag 01PG). For vertices `X₀, …, X_n` of a simplicial set `C` it is the fiber of
`Fun(Δ[n], C) ⟶ Fun(sk_0 Δ[n], C)` over `(X₀, …, X_n)`. API: for `n = 1` it is `SSet.mappingSpace` (Kerodon,
Ex. 4.6.8.2, tag 01PH), for `n = 0` it is Δ[0] (Kerodon, Ex. 4.6.8.3, tag 01PJ), for `n = 2` it is Tau Ceti's
`SSet.triangleSpace`; restriction maps `Hom_C(X₀, …, X_n) ⟶ Hom_C(X_i, X_j)` for `i < j`, and along any monotone
map `[m] ⟶ [n]`; functoriality in `C`.

*Needs:* `SSet.mappingSpace`, `SSet.triangleSpace`.

**12.8.2.** Prove the Segal condition for chains (Kerodon, Prop. 4.6.8.4, tag 01PK; Cor. 4.6.8.5, tag 01PL;
Cor. 4.6.8.8, tag 01PP). Let `q : C ⟶ D` be an inner fibration and `X₀, …, X_n` vertices of `C` with images
`X̄_i`. Then the map from `Hom_C(X₀, …, X_n)` to the fiber product of `Hom_D(X̄₀, …, X̄_n)` and
`∏ Hom_C(X_{i−1}, X_i)` over `∏ Hom_D(X̄_{i−1}, X̄_i)` is a trivial Kan fibration. In particular for an ∞-category
`C` the restriction `Hom_C(X₀, …, X_n) ⟶ ∏ Hom_C(X_{i−1}, X_i)` is a trivial Kan fibration and
`Hom_C(X₀, …, X_n)` is a Kan complex; for the nerve of a category it is an isomorphism of discrete simplicial
sets (Kerodon, Ex. 4.6.8.6, tag 01PM); the objects of `C` with these simplicial sets satisfy the Segal
conditions (Kerodon, Rem. 4.6.8.7, tag 01PN). The route: the spine inclusion is inner anodyne (§5.0, tag 00JA),
so the pullback-hom of the spine inclusion and `q` is a trivial Kan fibration (§5.4, tag 01BW), and the map is
a base change of it. For `n = 2` and `D = Δ[0]` this is `SSet.triangleSpace.rlp_monomorphisms_spine`.

*Needs:* §12.8.1; §5.0 (tag 00JA), §5.4 (tag 01BW).

**12.8.3.** Construct the composition law and prove that it is unital and associative (Kerodon,
Constr. 4.6.8.9, tag 01PQ; Prop. 4.6.8.11, tag 01PS; Prop. 4.6.8.12, tag 01PT). For objects `X`, `Y`, `Z` of an
∞-category `C`, the composition law is the morphism `Hom_C(X, Y) × Hom_C(Y, Z) ⟶ Hom_C(X, Z)` of `hKan` obtained
by inverting the class of the trivial Kan fibration `Hom_C(X, Y, Z) ⟶ Hom_C(X, Y) × Hom_C(Y, Z)` and composing
with the class of the restriction to `Hom_C(X, Z)`; it is the class of `SSet.mappingSpace.comp`
(`mappingSpace.exists_homotopy_comp`). On `π₀` it is the composition of `hC` (Kerodon, Rem. 4.6.8.10,
tag 01PR; `mappingSpace.comp_compStruct`). Composition with the identity on either side is the identity of
`hKan` (`mappingSpace.exists_homotopy_id_comp`, `exists_homotopy_comp_id`), and the two composites
`Hom(W, X) × Hom(X, Y) × Hom(Y, Z) ⟶ Hom(W, Z)` agree in `hKan` (`mappingSpace.exists_homotopy_comp_assoc`). The
route: the library lemmas; associativity through `Hom_C(W, X, Y, Z)` and §12.8.2.

*Needs:* §12.8.2; §1.1 (tag 00TY); `SSet.mappingSpace.comp` and the lemmas named.

**12.8.4.** Construct the `hKan`-enriched homotopy category of an ∞-category (Kerodon, Constr. 4.6.8.13,
tag 01PV). For an ∞-category `C`, the objects of `C` with the Kan complexes `Hom_C(X, Y)`, the units
`Δ[0] ⟶ Hom_C(X, X)` at the identities and the composition law of §12.8.3 form a category enriched over `hKan`
with its cartesian monoidal structure (§1.1, tag 00TY): an `EnrichedCategory hKan` structure on the type of
vertices of `C`. API: its underlying category, with morphisms `hKan(Δ[0], Hom_C(X, Y)) = π₀ Hom_C(X, Y)`, is the
homotopy category `C.HomotopyCategory` (Kerodon, Rem. 4.6.8.14, tag 01PW); a functor of ∞-categories induces an
`hKan`-enriched functor, and naturally isomorphic functors induce the same enriched functor up to enriched
natural isomorphism; opposites: the enriched homotopy category of `Cᵒᵖ` is the opposite, with
`Hom_{Cᵒᵖ}(X, Y) ≅ Hom_C(Y, X)ᵒᵖ`.

*Needs:* §12.8.3; §1.1 (tags 00TY, 02L1); `CategoryTheory.EnrichedCategory`, `SSet.HomotopyCategory`.

**12.8.5.** Define precomposition and postcomposition maps (Kerodon, Notation 4.6.8.15, tag 01TP). For a
morphism `f : X ⟶ Y` of an ∞-category `C` and an object `Z`, precomposition `∘[f] : Hom_C(Y, Z) ⟶ Hom_C(X, Z)` is
the morphism of `hKan` obtained from the composition law by restricting to the vertex `f`; for `g : Y ⟶ Z`,
postcomposition `[g]∘ : Hom_C(X, Y) ⟶ Hom_C(X, Z)` likewise. Both depend only on the homotopy class of the
morphism, are functorial in it, and are represented by Tau Ceti's spans `SSet.rightMappingSpace.postcompSpace`,
`SSet.slice.postcompSpace`, `SSet.coslice.precompSpace` (with `rlp_src`: the source leg is a trivial Kan
fibration). API: `f` is an isomorphism if and only if `∘[f]` is an isomorphism of `hKan` for every `Z`, if and
only if `[f]∘` is for every source.

*Needs:* §12.8.3; `SSet.rightMappingSpace.postcompSpace`, `SSet.coslice.precompSpace`.

**12.8.6.** Prove the description of precomposition through coslices (Kerodon, Prop. 4.6.8.16, tag 02LL;
Rem. 4.6.8.17, tag 02LM). Let `f : X ⟶ Y` be a morphism of an ∞-category `C` and `Z` an object. In the diagram
`C_{Y/} ×_C {Z} ⟵ C_{f/} ×_C {Z} ⟶ C_{X/} ×_C {Z}` the left map is a trivial Kan fibration (§7.6, tag 018L;
`coslice.rlp_map_of_rightAnodyneExtensions`), and the square
formed with the left-pinch inclusions and `∘[f] : Hom_C(Y, Z) ⟶ Hom_C(X, Z)` commutes in `hKan`; this
characterizes `∘[f]`. Dually for postcomposition and slices. The route is Kerodon's, through
`Hom_C(X, Y, Z)` and the coslice diagonal.

*Needs:* §12.8.5, §12.5.2; §7.6; `SSet.coslice.rlp_map_of_rightAnodyneExtensions`.

**12.8.7.** Prove the description of morphism spaces of a coslice as homotopy fibers (Kerodon, Cor. 4.6.8.18,
tag 02R3; HTT, Lemma 5.5.5.12, p. 489). Let `f : X ⟶ Y` and `g : X ⟶ Z` be morphisms of an ∞-category `C`,
regarded as objects of `C_{X/}`. Then `Hom_{C_{X/}}(f, g)` is homotopy equivalent to the homotopy fiber of
`∘[f] : Hom_C(Y, Z) ⟶ Hom_C(X, Z)` over `g`: there is a homotopy pullback square of Kan complexes with vertices
`Hom_{C_{X/}}(f, g)`, `Hom_C(Y, Z)`, `{g}`, `Hom_C(X, Z)`. Dually for slices and postcomposition. The route:
`Hom^L_{C_{X/}}(f, g) ≅ C_{f/} ×_{C_{X/}} {g}` is the fiber over `g` of the left fibration
`C_{f/} ×_C {Z} ⟶ C_{X/} ×_C {Z}`, a Kan fibration between Kan complexes (§8.3, tag 01NV), and §12.8.6 with §2.1
(tag 010U).

*Needs:* §12.8.6, §12.5; §8.3 (tag 01NV); §2.1 (tag 010U).

**12.8.8.** Prove that the comparison with the homotopy coherent nerve respects composition (Kerodon,
Prop. 4.6.8.19, tag 02LN; Cor. 4.6.8.20, tag 02LP). Let `C` be a locally Kan simplicial category and
`θ_{X,Y} : sHom X Y ⟶ Hom_{N^hc(C)}(X, Y)` the homotopy equivalences of §12.7.6 (b). Then for objects `X`, `Y`, `Z`
the square formed by the composition of `C`, `θ_{X,Y} × θ_{Y,Z}`, `θ_{X,Z}` and the composition law of
`N^hc(C)` commutes in `hKan`. Consequently the isomorphism `hN^hc(C) ≅ hC` of §1.0.9 is promoted by the `θ_{X,Y}`
to an isomorphism of `hKan`-enriched categories between the enriched homotopy category of §12.8.4 for
`N^hc(C)` and `C` with the `hKan`-enrichment of §1.1 (tag 02L1). The route is Kerodon's: a simplicial functor
out of `Path[Δ[2] × Δ[n]]`, computed through `Path[N(Q)] ≅ Path[Q]` (§1.0.7), produces a map
`sHom X Y × sHom Y Z ⟶ Hom_{N^hc(C)}(X, Y, Z)` lifting both paths around the square.

*Needs:* §12.7.6, §12.8.3, §12.8.4; §1.0.7, §1.0.9; §1.1 (tag 02L1).

**12.8.9.** Prove the description of the composition law of the differential graded nerve (Kerodon,
Prop. 4.6.8.21, tag 03E0; Rem. 4.6.8.22, tag 03E2). Let `𝒞` be a differential graded category with objects `X`,
`Y`, `Z`, and let `ρ_{X,Y} : K(Hom_𝒞(X, Y)_*) ⟶ Hom_{N^dg(𝒞)}(X, Y)` be the composite of the isomorphism onto the
left-pinched space with the pinch inclusion, a homotopy equivalence. Then the square formed by the bilinear map
`μ : K(Hom(X, Y)) × K(Hom(Y, Z)) ⟶ K(Hom(X, Z))` induced by the composition of `𝒞` and the lax monoidal structure
of §12.0.1, by `ρ × ρ`, by `ρ` and by the composition law of `N^dg(𝒞)` commutes in `hKan`; this determines the
enriched homotopy category of `N^dg(𝒞)`. The route: §12.8.8 for `𝒞^Δ`, §12.7.6 (d) and invariance of the
enriched homotopy category under the trivial Kan fibration `N^hc(𝒞^Δ) ⟶ N^dg(𝒞)`.

*Needs:* §12.0.1, §12.7.6, §12.8.4, §12.8.8; `TauCeti.dgNerve.leftMappingSpaceIso`.

### Examples

- For `C = Δ[1]`: `Hom_C(0, 1) ≅ Δ[0]`, `Hom_C(1, 0) = ∅`, `Hom_C(0, 0) ≅ Δ[0]`. For the nerve of a category all
  three models of the morphism space are the constant simplicial set on the set of morphisms (Kerodon,
  Ex. 4.6.1.4, tag 01J7; Ex. 4.6.5.11, tag 01L6).
- For a topological space `T` and points `x`, `y`, `Hom_{Sing(T)}(x, y)`, `Hom^L` and `Hom^R` are all isomorphic to
  the singular simplicial set of the space of paths from `x` to `y`, but the pinch inclusions are not the
  identity under these isomorphisms, only homotopic to it (Kerodon, Ex. 4.6.1.5, tag 01J8; Ex. 4.6.5.13,
  tag 01L8).
- The pinch inclusions are bijective on vertices and not on edges: an edge of `Hom_C(X, Y)` is a square
  `Δ[1] × Δ[1] ⟶ C` with two degenerate sides, made of two triangles `σ`, `τ`; it lies in the image of `ι^L` if
  and only if `τ` is degenerate, and of `ι^R` if and only if `σ` is (Kerodon, Rem. 4.6.5.9, tag 01L4).
- `Δ[1] ⋄ Δ[0] ⟶ Δ[1] ⋆ Δ[0] = Δ[2]` is a categorical equivalence which is not an isomorphism: the source is
  `Δ[1] × Δ[1]` with one edge collapsed (Kerodon, Ex. 4.6.2.5, tag 01HY).
- The oriented fiber product is not symmetric: for `C = Δ[1]`, `{0} ×⃗_C {1} = Δ[0]` and `{1} ×⃗_C {0} = ∅`; for an
  ∞-category `C`, `{X} ×⃗_C {Y} = Hom_C(X, Y)`.
- For Kan complexes `X`, `Y`, the homotopy equivalence `Fun(X, Y) ⟶ Hom_𝒮(X, Y)` is not an isomorphism: an edge
  of `Hom_𝒮(X, Y)` consists of four maps and two homotopies (Kerodon, Ex. 4.6.7.7, tag 06QR).
- For a bicategory `𝒞` the right-pinched morphism spaces of the Duskin nerve (§8.0) are computed by the nerves
  of the categories of 1-morphisms `Hom_𝒞(X, Y)` (Kerodon, Ex. 4.6.5.12, tag 01L7).
- The simplicial set `C_{f₋/ /f₊}` depends on the whole diagram `f± : K₋ ⋆ K₊ ⟶ C`: for `K₋ = K₊ = Δ[0]` and two
  different edges `e`, `e'` from `X` to `Y`, the two-sided slices are the ∞-categories of factorizations of `e`
  and of `e'` (Kerodon, Warning 4.6.6.3, tag 04J0).

### Dependencies

Tau Ceti supplies the three models of the morphism space with their Kan property, the pinch inclusions and
their being weak homotopy equivalences, the triangle space and the composition law with unitality and
associativity up to homotopy, the postcomposition and precomposition spans, slices, coslices, joins and their
iterated forms, relative function complexes, the differential graded nerve and its pinched morphism spaces.
From this Part the layer uses §1.0 (path categories and the homotopy coherent nerve) and §1.1 (`hKan` with its
cartesian monoidal structure and the `hKan`-enrichment of locally Kan simplicial categories), Layer 2
(homotopy pullback squares), Layer 3 (truncated morphisms, coskeleta), Layers 5–8 (inner, left and right
fibrations, slices, joins, isofibrations, the pointwise criterion), Layer 9 (the Joyal model structure, left
proper and cartesian closed), Layer 10 (categorical pullback and pushout squares) and Layer 11 (the fiberwise
criterion and the comparison of the covariant and contravariant structures with the Joyal structure). From
ModelCategoryTheory it uses Part ModelCategories §2.1.1, §2.1.3 (Quillen adjunctions, derived adjunctions and
mates), §3.2.5, §3.2.6 (the gluing lemma, sequential homotopy colimits), §3.3.3; Part CylinderModelStructures
§1.4.4 (the saturation of classes of presheaves by monomorphisms; Cisinski, Cor. 1.3.10), §2.1.4; Part KanQuillen
§3.1.5.

## Layer 13: Truncated objects and higher homotopy categories

This layer transports the truncation theory of Kan complexes (Layer 3) to an arbitrary ∞-category `C` through
its morphism spaces `Hom_C(X, Y)` (Layer 12). It defines `n`-truncated objects and `n`-truncated morphisms and
proves that both are detected by filling conditions (§13.1, §13.2); it treats the three lowest cases in
detail: final and initial objects (§13.3), subterminal and discrete objects (§13.4), monomorphisms and
subobjects (§13.5). It then studies the ∞-categories all of whose objects are `n`-truncated, the locally
`n`-truncated ∞-categories, and their universal approximations, the local `n`-truncations, which are computed
by coskeleta (§13.6). The strict counterparts are the `n`-categories (§13.7): ∞-categories whose inner horns
of dimension `> n` have unique fillers. An ∞-category is locally `(n − 1)`-truncated exactly when it is
equivalent to an `n`-category; this is proved twice, through minimal models (§13.8) and through the homotopy
`n`-category `h_{≤n}(C)`, which comes with a universal functor `C → h_{≤n}(C)` to an `n`-category (§13.9). The
source is Kerodon §4.7.

Throughout, an ∞-category is a simplicial set `C : SSet.{u}` with `[C.Quasicategory]`, an object is a vertex
`X : C _⦋0⦌`, a morphism `f : X → Y` is an edge `f : C.Edge X Y`, an isomorphism is an edge with
`SSet.Edge.IsEquivalence`, and `Hom_C(X, Y)` is the Kan complex `SSet.mappingSpace C X Y`
(`TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/Basic.lean`), the fibre of `Fun(Δ[1], C) → Fun(∂Δ[1], C)`
over `(X, Y)`. The right-pinched space `Hom^R_C(X, Y) = {X} ×_C C_{/Y}` is `SSet.rightMappingSpace` and the
left-pinched space `Hom^L_C(X, Y) = C_{X/} ×_C {Y}` is `SSet.leftMappingSpace`; the three are homotopy
equivalent (Part InfinityCategoryFoundations §12.5, tag 01L5). The truncation index `n` is an integer; an
`n`-truncated Kan complex is one in which every `∂Δ[m] → X` with `m ≥ n + 2` extends to `Δ[m]` (Part
InfinityCategoryFoundations §3.7, tag 054P), and an `n`-truncated morphism of Kan complexes is the notion of
Part InfinityCategoryFoundations §3.9 (tag 055Z). A contractible Kan complex is a simplicial set `K` whose map
`K → Δ[0]` is a trivial Kan fibration, that is, lies in `(MorphismProperty.monomorphisms SSet).rlp`.

The homotopy `n`-categories of an ∞-category `C` form a tower `⋯ → h_{≤3}(C) → h_{≤2}(C) → h_{≤1}(C) = N(hC)`
of isofibrations with limit `C`, which for a Kan complex is its canonical Postnikov tower (Kerodon,
Rem. 4.7.0.1, tag 06QS); this is §13.9.13.

### 13.1 Truncated Objects

**13.1.1.** Define `n`-truncated objects (Kerodon, Def. 4.7.1.1, tag 05EC). Let `C` be an ∞-category and `n` an
integer. An object `X` of `C` is `n`-truncated if, for every object `C₀` of `C`, the Kan complex
`Hom_C(C₀, X)` is `n`-truncated. API:
- the condition is unchanged when `Hom_C(C₀, X)` is replaced by `Hom^R_C(C₀, X)`, by `Hom^L_C(C₀, X)`, or by
  any Kan complex homotopy equivalent to it (Kerodon, Rem. 4.7.1.2, tag 05ED);
- for `n ≤ −2`, `X` is `n`-truncated if and only if it is `(−2)`-truncated, if and only if every
  `Hom_C(C₀, X)` is contractible (Kerodon, Rem. 4.7.1.3, tag 06QT);
- monotonicity: an `m`-truncated object is `n`-truncated for `n ≥ m` (Kerodon, Rem. 4.7.1.14, tag 05EL);
- isomorphism invariance: if `X` and `Y` are isomorphic objects, `X` is `n`-truncated if and only if `Y` is
  (Kerodon, Rem. 4.7.1.12, tag 05EG);
- full subcategories: if `C′ ⊆ C` is a full subcategory (`SSet.fullEnhancedSubcategory`) containing `X` and
  `X` is `n`-truncated in `C`, then `X` is `n`-truncated in `C′`;
- nerves: in `N(𝒜)` for a category `𝒜`, every object is `n`-truncated for `n ≥ 0`; an object `X` is
  `(−1)`-truncated if and only if every set `Hom_𝒜(A, X)` has at most one element; `X` is `n`-truncated for
  `n ≤ −2` if and only if it is a terminal object of `𝒜` (Kerodon, Ex. 4.7.1.4, tag 06QU);
- products: an object `(X_i)` of `∏ C_i` is `n`-truncated if and only if each `X_i` is `n`-truncated in `C_i`
  (Kerodon, Ex. 4.7.1.11, tag 069L);
- joins: for ∞-categories `C` and `D`, an object of `D` is `n`-truncated in `D` if and only if it is
  `n`-truncated in `C ⋆ D`; for `n ≥ −1`, an object of `C` is `n`-truncated in `C` if and only if it is
  `n`-truncated in `C ⋆ D` (Kerodon, Ex. 4.7.1.10, tag 02MW);
- Kan complexes: a vertex `x` of a Kan complex `X` is an `n`-truncated object of `X` if and only if the
  inclusion `{x} ↪ X` is an `n`-truncated morphism of Kan complexes; for `n ≥ −1` this holds if and only if
  the connected component of `x` is an `(n + 1)`-truncated Kan complex (Kerodon, Ex. 4.7.1.9, tag 06QX).

*Needs:* `SSet.mappingSpace`, `SSet.rightMappingSpace`, `SSet.leftMappingSpace`,
`SSet.fullEnhancedSubcategory`; Part InfinityCategoryFoundations §3.7 (tags 054P, 054U), §3.9 (tags 056B, 056C,
0564), §12.1 (tags 01J7, 01J9), §12.5 (tag 01L5).

**13.1.2.** Prove invariance under equivalence (Kerodon, Rem. 4.7.1.13, tag 05EJ). Let `F : C → D` be an
equivalence of ∞-categories and `X` an object of `C`. Then `X` is `n`-truncated in `C` if and only if `F(X)`
is `n`-truncated in `D`. The route: `F` induces homotopy equivalences `Hom_C(C₀, X) → Hom_D(F C₀, F X)` (Part
InfinityCategoryFoundations §12.1, tag 06QP), which gives "if"; for "only if" every object `D₀` of `D` is
isomorphic to some `F(C₀)` and `Hom_D(−, F X)` carries isomorphic objects to homotopy equivalent Kan complexes,
or, as in Kerodon, one applies "if" to a homotopy inverse `G` and uses the isomorphism `G F X ≅ X` with
§13.1.1.

*Needs:* §13.1.1; Part InfinityCategoryFoundations §10.1, §12.1 (tag 06QP).

**13.1.3.** Prove the filling criterion for truncated objects (Kerodon, Prop. 4.7.1.15, tag 05ET; the case
`n = −2` is HTT, Prop. 1.2.12.4, p. 45). Let `C` be an ∞-category, `X` an object and `n ≥ −2` an integer. Then
`X` is `n`-truncated if and only if, for every `m ≥ n + 3`, every map `σ₀ : ∂Δ[m] → C` whose last vertex
`σ₀(m)` is `X` extends to an `m`-simplex of `C`. The route: set `U : C_{/X} → C`, a right fibration (Part
InfinityCategoryFoundations §7.6, tag 018F) with fibres `U⁻¹{C₀} = Hom^R_C(C₀, X)`; under
`Δ[k] ⋆ Δ[0] ≅ Δ[k + 1]` the condition says that `U` has the right lifting property against `∂Δ[k] ↪ Δ[k]` for
`k ≥ n + 2` (the join computation is the one of `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`). If the
lifting property holds, each fibre is `n`-truncated. Conversely, given a lifting problem `(σ₀, σ̄)`, the map
`R : Δ[1] × Δ[k] → Δ[k]`, `R(i, j) = i·j`, gives a homotopy from the constant simplex at `C₀ = σ̄(0)` to `σ̄`;
lift it over `∂Δ[k]` using the homotopy extension lifting property of the right fibration `U` (Part
InfinityCategoryFoundations §6.6, tag 00TB), fill the resulting `∂Δ[k] → Hom^R_C(C₀, X)` by truncatedness, and
extend the homotopy over `Δ[1] × Δ[k]` by Part InfinityCategoryFoundations §8.5 (tag 01NX), which applies
because `U` is an isofibration (Part InfinityCategoryFoundations §8.1, tag 01EW) and the edge over the vertex
`0` lies in a Kan complex.

*Needs:* §13.1.1; `SSet.slice`, `SSet.slice.π`, `SSet.rightMappingSpace.sliceFiberIso`; Part
InfinityCategoryFoundations §6.6 (tag 00TB), §7.6 (tag 018F), §8.1 (tag 01EW), §8.5 (tag 01NX).

**13.1.4.** Prove the description of truncated objects of homotopy coherent nerves (Kerodon, Ex. 4.7.1.6,
tag 06QV). Let `𝒞` be a locally Kan simplicial category, `X` an object and `n` an integer. Then `X` is an
`n`-truncated object of the ∞-category `N^hc(𝒞)` (Part InfinityCategoryFoundations §1.0, tags 00KS, 00LJ) if
and only if the Kan complex
`Hom_𝒞(C₀, X)` is `n`-truncated for every object `C₀`. The route: §13.1.1 (homotopy invariance) and the
comparison `Hom_𝒞(C₀, X) ≃ Hom^L_{N^hc(𝒞)}(C₀, X)` of Part InfinityCategoryFoundations §12.7 (tag 01LE).

*Needs:* §13.1.1; Part InfinityCategoryFoundations §12.7 (tag 01LE).

**13.1.5.** Prove the characterization of truncated Kan complexes as truncated objects of `𝒮` (Kerodon,
Ex. 4.7.1.7, tag 05EF). For a Kan complex `X` and an integer `n` the following are equivalent: (1) `X` is
`n`-truncated; (2) `Fun(K, X)` is `n`-truncated for every Kan complex `K`; (3) `Fun(K, X)` is `n`-truncated
for every simplicial set `K`; (4) `X` is an `n`-truncated object of the ∞-category of spaces `𝒮`
(`SSet.spaces`). The route: (3) ⇒ (2) ⇒ (1) are immediate (`K = Δ[0]`), (1) ⇒ (3) is Part
InfinityCategoryFoundations §3.9 (tag 056T), and (2) ⇔ (4) is §13.1.4 for the simplicial category of Kan
complexes.

*Needs:* §13.1.4; `SSet.spaces`; Part InfinityCategoryFoundations §3.9 (tag 056T).

**13.1.6.** Prove the description of truncated objects of differential graded nerves (Kerodon, Ex. 4.7.1.8,
tag 06QW). Let `𝒞` be a differential graded category over a commutative ring `R`, with cochain complexes of
morphisms `dgHomComplex R X Y`, and let `n ≥ −1`. An object `X` is an `n`-truncated object of the ∞-category
`TauCeti.dgNerve R 𝒞` if and only if, for every object `C₀`, the cohomology of `dgHomComplex R C₀ X`
vanishes in every degree `d < −n` (in Kerodon's homological grading: `H_m(Hom_𝒞(C₀, X)) = 0` for `m > n`).
The route: `TauCeti.dgNerve.rightMappingSpaceIsoCochainToSSet` identifies `Hom^R(C₀, X)` with the Dold–Kan
space of the truncation `τ^{≤0}` of the morphism complex, whose homotopy groups at any base point are
`π_m = H^{−m}` (Part InfinityCategoryFoundations §3.7, tag 054Y); conclude by §13.1.1.

*Needs:* §13.1.1; `TauCeti.dgNerve`, `TauCeti.dgNerve.rightMappingSpaceIsoCochainToSSet`
(`TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace.lean`); Part InfinityCategoryFoundations §3.7 (tag 054Y).

### 13.2 Truncated Morphisms

For a morphism `f : X → Y` of an ∞-category `C` and an object `C₀`, composition with the homotopy class `[f]`
is a morphism `Hom_C(C₀, X) → Hom_C(C₀, Y)` of the homotopy category of Kan complexes (Part
InfinityCategoryFoundations §12.8, tag 01TP). In the library it is represented by the span
`Hom^R_C(C₀, X) ← postcompSpace → Hom^R_C(C₀, Y)` of `TauCeti/AlgebraicTopology/Quasicategory/Postcomposition.lean`
(`SSet.rightMappingSpace.postcompSpace`, with legs `postcompSpace.src`, a trivial Kan fibration by
`postcompSpace.rlp_src`, and `postcompSpace.tgt`).

**13.2.1.** Define `n`-truncated morphisms (Kerodon, Def. 4.7.2.1, tag 05F9). Let `C` be an ∞-category and `n`
an integer. A morphism `f : X → Y` of `C` is `n`-truncated if, for every object `C₀`, some (equivalently
every) representative `Hom_C(C₀, X) → Hom_C(C₀, Y)` of composition with `[f]` is an `n`-truncated morphism of
Kan complexes. API:
- the condition does not depend on the representative, because `n`-truncatedness of a morphism of Kan
  complexes depends only on its homotopy class (Kerodon, Rem. 4.7.2.2, tag 05FA); equivalently, the leg `tgt`
  of the library span is `n`-truncated for every `C₀`;
- the condition depends only on the class `[f]` in `hC`: homotopic morphisms are simultaneously `n`-truncated
  (Kerodon, Rem. 4.7.2.3, tag 05FB);
- monotonicity in `n` (Kerodon, Rem. 4.7.2.4, tag 05FC);
- for `n ≤ −2`, `f` is `n`-truncated if and only if `f` is an isomorphism (Kerodon, Ex. 4.7.2.5, tag 05FD):
  an `n`-truncated morphism of Kan complexes with `n ≤ −2` is a homotopy equivalence, and `f` is an
  isomorphism if and only if `[f]∘` is a homotopy equivalence for all `C₀` (Yoneda in the enriched homotopy
  category);
- if `C` has a final object `Y`, an object `X` is `n`-truncated if and only if a (hence every) morphism
  `X → Y` is `n`-truncated (Kerodon, Ex. 4.7.2.13, tag 05FP; a case of §13.2.6).

*Needs:* §13.1.1; `SSet.rightMappingSpace.postcompSpace`; Part InfinityCategoryFoundations §3.9 (tags 055Z, 0560,
0563, 0564), §12.8 (tag 01TP).

**13.2.2.** Prove that truncated morphisms are truncated objects of slices (Kerodon, Prop. 4.7.2.7,
tag 05FF). Let `f : X → Y` be a morphism of an ∞-category `C` and `n` an integer. Then `f` is `n`-truncated if
and only if `f` is an `n`-truncated object of the slice ∞-category `C_{/Y}`. The route: for `g : C₀ → Y`, the
space `Hom_{C_{/Y}}(g, f)` is the homotopy fibre of `[f]∘ : Hom_C(C₀, X) → Hom_C(C₀, Y)` over `g` (Part
InfinityCategoryFoundations §12.8, tag 02R3); a morphism of Kan complexes is `n`-truncated if and only if all
its homotopy fibres are (Part InfinityCategoryFoundations §3.9, tag 056B).

*Needs:* §13.1.1, §13.2.1; `SSet.slice`; Part InfinityCategoryFoundations §3.9 (tag 056B), §12.8 (tag 02R3).

**13.2.3.** Prove invariance of truncated morphisms under equivalence (Kerodon, Cor. 4.7.2.8, tag 05FG). Let
`F : C → D` be an equivalence of ∞-categories and `f : X → Y` a morphism of `C`. Then `f` is `n`-truncated if
and only if `F(f)` is. The route: `F` induces an equivalence `C_{/Y} → D_{/F(Y)}` (Part
InfinityCategoryFoundations §12.4, tag 02GL); apply §13.2.2 and §13.1.2.

*Needs:* §13.1.2, §13.2.2; Part InfinityCategoryFoundations §12.4 (tag 02GL).

**13.2.4.** Prove that right fibrations detect truncated morphisms (Kerodon, Cor. 4.7.2.9, tag 05FJ). Let
`U : C → D` be a right fibration of ∞-categories and `f : X → Y` a morphism of `C`. Then `f` is `n`-truncated
if and only if `U(f)` is `n`-truncated. The route: `C_{/Y} → D_{/U(Y)}` is a trivial Kan fibration (Part
InfinityCategoryFoundations §7.7, tag 02LK), hence an equivalence; apply §13.2.2 and §13.1.2.

*Needs:* §13.1.2, §13.2.2; Part InfinityCategoryFoundations §7.7 (tag 02LK).

**13.2.5.** Prove the horn-filling criterion for truncated morphisms (Kerodon, Cor. 4.7.2.10, tag 05FL). Let
`f : X → Y` be a morphism of an ∞-category `C` and `n ≥ −2`. Then `f` is `n`-truncated if and only if, for
every `m ≥ n + 4`, every map `σ₀ : Λ[m, m] → C` whose restriction to the edge `{m − 1 < m}` is `f` extends to
an `m`-simplex. The route: §13.2.2 and §13.1.3 for the object `f` of `C_{/Y}`, using
`∂Δ[m − 1] ⋆ Δ[0] ≅ Λ[m, m]`, under which the cone edge over the last vertex of `∂Δ[m − 1]` is the edge
`{m − 1 < m}`.

*Needs:* §13.1.3, §13.2.2; `SSet.join`, `SSet.slice.homEquiv`.

**13.2.6.** Prove the relation between truncated morphisms and truncated objects (Kerodon, Prop. 4.7.2.11,
tag 05FM; Cor. 4.7.2.12, tag 05FN). Let `f : X → Y` be a morphism of an ∞-category `C` and `n` an integer.
(1) If `Y` is an `n`-truncated object and `f` an `n`-truncated morphism, then `X` is an `n`-truncated object.
(2) If `X` is `n`-truncated and `Y` is `(n + 1)`-truncated, then `f` is `n`-truncated. (3) Consequently, if
`Y` is `n`-truncated, then `f` is `n`-truncated if and only if `X` is `n`-truncated. The route: apply the
corresponding statements for the morphisms of Kan complexes `[f]∘` (Part InfinityCategoryFoundations §3.9,
tag 056C) for each `C₀`.

*Needs:* §13.1.1, §13.2.1; Part InfinityCategoryFoundations §3.9 (tag 056C).

**13.2.7.** Prove the composition properties of truncated morphisms (Kerodon, Cor. 4.7.2.14, tag 05FQ). Let
`σ` be a 2-simplex of an ∞-category `C` with edges `f : X → Y`, `g : Y → Z`, `h : X → Z` (so `h` is a
composite of `f` and `g`, `SSet.Edge.CompStruct f g h`), and `n` an integer. (1) If `f` and `g` are
`n`-truncated, so is `h`. (2) If `h` is `n`-truncated and `g` is `(n + 1)`-truncated, then `f` is
`n`-truncated. The route: `σ` is a morphism `h → g` of `C_{/Z}` lying over `f`; apply §13.2.6 in `C_{/Z}`,
§13.2.2, and §13.2.4 for the right fibration `C_{/Z} → C`.

*Needs:* §13.2.2, §13.2.4, §13.2.6.

**13.2.8.** Prove the characterization of truncated morphisms of Kan complexes as truncated morphisms of `𝒮`
(Kerodon, Ex. 4.7.2.6, tag 05FE). For a morphism `f : X → Y` of Kan complexes and an integer `n` the following
are equivalent: (1) `f` is `n`-truncated; (2) `Fun(K, X) → Fun(K, Y)` is `n`-truncated for every Kan complex
`K`; (3) the same for every simplicial set `K`; (4) `f` is an `n`-truncated morphism of the ∞-category `𝒮`.
The route: (1) ⇒ (3) is Part InfinityCategoryFoundations §3.9 (tag 056S); (2) ⇔ (4) follows from the
identification of composition in `𝒮` with composition of function complexes (Part InfinityCategoryFoundations
§12.7, tag 06QR).

*Needs:* §13.2.1; `SSet.spaces`; Part InfinityCategoryFoundations §3.9 (tag 056S), §12.7 (tag 06QR).

### 13.3 Initial and Final Objects

Kerodon defines final and initial objects of an ∞-category through morphism spaces. The library defines, for
an arbitrary simplicial set `X`, the terminal vertices `SSet.IsTerminalVertex`
(`TauCeti/AlgebraicTopology/Quasicategory/TerminalVertex.lean`: every `∂Δ[m] → X`, `m ≥ 1`, with last vertex
`x` extends to `Δ[m]`; this is the strongly final vertex of HTT, Def. 1.2.12.3, p. 45) and the initial
vertices `SSet.IsInitialVertex` (`TauCeti/AlgebraicTopology/Quasicategory/InitialVertex.lean`: the same with
the first vertex). In this roadmap "final object" means `SSet.IsTerminalVertex` and "initial object" means
`SSet.IsInitialVertex`; §13.3.1 identifies them with Kerodon's notions when `X` is an ∞-category. The library
supplies: the duality `SSet.isInitialVertex_iff_isTerminalVertex_op` and `SSet.isInitialVertex_op_iff`
(Kerodon, Rem. 4.7.3.3, tag 02H8); the slice criteria `SSet.isTerminalVertex_iff_rlp_monomorphisms_π` and
`SSet.isInitialVertex_iff_rlp_monomorphisms_π`, which say that `x` is final (initial) if and only if
`X_{/x} → X` (`X_{x/} → X`) is a trivial Kan fibration (Kerodon, Cor. 4.7.3.12, tag 06R2; HTT, Def. 1.2.12.3,
p. 45), for every simplicial set `X`; the case of nerves `CategoryTheory.nerve.isTerminalVertex_iff` and
`CategoryTheory.nerve.isInitialVertex_iff` (Kerodon, Ex. 4.7.3.5, tag 02H9; HTT, Ex. 1.2.12.7, p. 45);
invariance under isomorphisms of simplicial sets `SSet.IsTerminalVertex.map_iso`; the vertices
`SSet.stdSimplex.isTerminalVertex_last` and `SSet.stdSimplex.isInitialVertex_zero` of `Δ[n]`; and zero
vertices `SSet.IsZeroVertex` (`TauCeti/AlgebraicTopology/Quasicategory/ZeroVertex.lean`). The library's
`SSet.IsFinal` (`TauCeti/AlgebraicTopology/Quasicategory/Final.lean`) is a property of maps of simplicial sets
(Kerodon: right cofinal) and is a different notion. When a final object of `C` exists it is written `1_C`, and
an initial object `∅_C` (Kerodon, Notation 4.7.3.15, tag 02HP); by §13.3.8 and §13.3.9 it is unique up to a
contractible space of choices.

**13.3.1.** Prove the comparison of final and initial objects with the morphism-space definition (Kerodon,
Def. 4.7.3.1, tag 02H7; Prop. 4.7.3.11, tag 06R1; Rem. 4.7.3.2, tag 06QZ; HTT, Prop. 1.2.12.4, p. 45;
Cor. 1.2.12.5, p. 45). Let `C` be an ∞-category and `X` an object. The following are equivalent: (1)
`C.IsTerminalVertex X`; (2) for every object `C₀`, `Hom_C(C₀, X)` is a contractible Kan complex; (3) the same
for `Hom^R_C(C₀, X)`; (4) the same for `Hom^L_C(C₀, X)`; (5) `X` is `(−2)`-truncated; (6) `X` is `n`-truncated
for every integer `n`. Dually, `C.IsInitialVertex X` holds if and only if `Hom_C(X, D₀)` is contractible for
every object `D₀`. The route: (2)–(6) are equivalent by §13.1.1 because a Kan complex is `(−2)`-truncated if
and only if it is contractible (Part InfinityCategoryFoundations §3.7, tag 054R); (1) ⇔ (5) is §13.1.3 with
`n = −2`. The initial case follows by passing to `Cᵒᵖ` with `Hom_{Cᵒᵖ}(Y, X) ≅ Hom_C(X, Y)ᵒᵖ`.

*Needs:* §13.1.1, §13.1.3; `SSet.IsTerminalVertex`, `SSet.IsInitialVertex`,
`SSet.isInitialVertex_iff_isTerminalVertex_op`; Part InfinityCategoryFoundations §3.7 (tag 054R), §12.1.

**13.3.2.** Prove that cone points are final and initial (Kerodon, Ex. 4.7.3.4, tag 02MX). For every
simplicial set `K`, the cone point of `K ⋆ Δ[0]` is a terminal vertex and the cone point of `Δ[0] ⋆ K` is an
initial vertex. The route: a simplex of `K ⋆ Δ[0]` is a simplex of `K`, the cone point, or `τ ⋆ v` for a
simplex `τ` of `K`. Given `σ₀ : ∂Δ[m] → K ⋆ Δ[0]` with last vertex the cone point `v` and `m ≥ 2`, the face
opposite to the last vertex lies in `K`, call it `τ`, and `τ ⋆ v` extends `σ₀`; for `m = 1` use the edge
`y ⋆ v` or the degenerate edge at `v`. For ∞-categories this is also the case `D = Δ[0]` of the join bullet of
§13.1.1.

*Needs:* `SSet.join`, `SSet.IsTerminalVertex`, `SSet.IsInitialVertex`.

**13.3.3.** Prove the description of final and initial objects of homotopy coherent nerves (Kerodon,
Ex. 4.7.3.6, tag 02HB). Let `𝒞` be a locally Kan simplicial category and `X` an object. Then `X` is final in
`N^hc(𝒞)` if and only if `Hom_𝒞(C₀, X)` is a contractible Kan complex for every object `C₀`, and initial if
and only if `Hom_𝒞(X, D₀)` is contractible for every `D₀`. The route: §13.3.1 and §13.1.4 at `n = −2`; the
initial case uses `N^hc(𝒞)ᵒᵖ ≅ N^hc(𝒞ᵒᵖ)`.

*Needs:* §13.1.4, §13.3.1.

**13.3.4.** Prove the description of initial and final objects of `𝒮` (Kerodon, Ex. 4.7.3.7, tag 06R0). A Kan
complex `X`, regarded as an object of `𝒮`, is initial if and only if it is empty, and final if and only if it
is contractible. The route: §13.3.3; `Fun(K, X)` is contractible for all Kan complexes `K` if and only if `X`
is contractible (take `K = Δ[0]`; conversely `Fun(K, −)` preserves trivial Kan fibrations), and `Fun(X, K)` is
contractible for all `K` if and only if `X` is empty (take `K = ∂Δ[1]`).

*Needs:* §13.3.3; `SSet.spaces`.

**13.3.5.** Prove the description of initial and final objects of differential graded nerves (Kerodon,
Prop. 4.7.3.8, tag 02HE). Let `𝒞` be a differential graded category over `R` and `X` an object. The following
are equivalent: (1) `X` is an initial object of `TauCeti.dgNerve R 𝒞`; (2) `X` is a final object of
`TauCeti.dgNerve R 𝒞`; (3) the identity of `X` is a coboundary: there is `e` of degree `−1` in
`dgHomComplex R X X` with `d e = id_X`. The route: by `TauCeti.dgNerve.isTerminalVertex_iff`, (2) says that
`dgHomComplex R Y X` is exact in every degree `d ≤ 0` for every `Y`; with `Y = X` and the cocycle `id_X` this
gives (3). Conversely `g ↦ e ∘ g` is a contracting homotopy of `dgHomComplex R Y X`, which gives exactness in
all degrees. (1) ⇔ (3) follows by applying (2) ⇔ (3) to `𝒞ᵒᵖ` through `TauCeti.dgNerve.opIso`. In particular
such an object is a zero vertex (`SSet.IsZeroVertex`).

*Needs:* `TauCeti.dgNerve.isTerminalVertex_iff` (`TauCeti/AlgebraicTopology/DGNerve/TerminalVertex.lean`),
`TauCeti.dgNerve.opIso` (`TauCeti/AlgebraicTopology/DGNerve/Opposite.lean`),
`SSet.isInitialVertex_iff_isTerminalVertex_op`.

**13.3.6.** Prove invariance of initial and final objects under equivalence (Kerodon, Prop. 4.7.3.9,
tag 02HS; Cor. 4.7.3.10, tag 02MY). Let `F : C → D` be an equivalence of ∞-categories and `X` an object of
`C`. Then `X` is final (initial) in `C` if and only if `F(X)` is final (initial) in `D`. Consequently, if `C`
and `D` are equivalent ∞-categories, `C` has a final (initial) object if and only if `D` has one. The route:
§13.3.1 and §13.1.2 at `n = −2`, and the same for `Fᵒᵖ`; for the consequence, an object `Y` final in `D` is
isomorphic to `F(G(Y))` for a homotopy inverse `G`, so `F(G(Y))` is final by §13.1.1 and `G(Y)` is final.

*Needs:* §13.1.1, §13.1.2, §13.3.1.

**13.3.7.** Prove the description of initial and final objects of Kan complexes (Kerodon, Cor. 4.7.3.13,
tag 02HJ). For a Kan complex `X` and a vertex `x` the following are equivalent: (1) `x` is initial; (2) `x` is
final; (3) `X` is contractible. The route: if `X` is contractible, `X_{/x} → X` is a trivial Kan fibration
(Part InfinityCategoryFoundations §7.7, tag 0192); conversely, if `X_{/x} → X` is a trivial Kan fibration,
then `X` is contractible because `X_{/x}` is (Part InfinityCategoryFoundations §7.7, tag 018Y). Dually for (1).

*Needs:* `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`, `SSet.isInitialVertex_iff_rlp_monomorphisms_π`; Part
InfinityCategoryFoundations §7.7 (tags 0192, 018Y).

**13.3.8.** Prove that final objects form a contractible Kan complex (Kerodon, Cor. 4.7.3.14, tag 02HM; HTT,
Prop. 1.2.12.9, p. 46). Let `X` be a simplicial set, `X^fin = X.fullEnhancedSubcategory IsTerminalVertex` the
full simplicial subset spanned by the terminal vertices and `X^init` the one spanned by the initial vertices.
If `X` has a terminal vertex, then `X^fin` is a contractible Kan complex; if `X` has an initial vertex, then
`X^init` is a contractible Kan complex. In general each of them is empty or a contractible Kan complex. The
route: a map `∂Δ[m] → X^fin` with `m ≥ 1` has terminal last vertex, hence extends to `Δ[m] → X`, and the
extension lies in the full simplicial subset; for `m = 0` use the hypothesis.

*Needs:* `SSet.IsTerminalVertex`, `SSet.IsInitialVertex`, `SSet.fullEnhancedSubcategory`.

**13.3.9.** Prove uniqueness of final objects up to isomorphism (Kerodon, Cor. 4.7.3.16, tag 02HN). Let `C`
be an ∞-category and `X` a final object. An object `Y` is final if and only if it is isomorphic to `X`; the
same holds for initial objects. The route: if both are final there is an edge `Y → X`
(`SSet.IsTerminalVertex.nonempty_edge`) and it is an isomorphism (`SSet.IsTerminalVertex.nonempty_invStruct`);
the converse is the isomorphism invariance of §13.1.1 with §13.3.1.

*Needs:* §13.1.1, §13.3.1; `SSet.IsTerminalVertex.nonempty_edge`, `SSet.IsTerminalVertex.nonempty_invStruct`,
`SSet.IsInitialVertex.nonempty_invStruct`.

**13.3.10.** Prove the comparison with final objects of the homotopy category (Kerodon, Cor. 4.7.3.17,
tag 02HQ). Let `C` be an ∞-category and `X` an object. (1) If `X` is final in `C`, its image is a terminal
object of the category `hC` (`SSet.HomotopyCategory C`, `CategoryTheory.Limits.IsTerminal`). (2) If `C` has a
final object and the image of `X` is terminal in `hC`, then `X` is final in `C`. The same holds for initial
objects. The hypothesis in (2) cannot be removed: in a simply connected, non-contractible Kan complex every
vertex is terminal in `hC` and none is final (Kerodon, Warning 4.7.3.18, tag 02HR). The route: (1) from
`π₀ Hom_C(C₀, X) = Hom_{hC}(C₀, X)`; (2) from §13.3.9, since terminal objects of `hC` are isomorphic and
isomorphisms of `hC` lift to isomorphisms of `C`
(`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`).

*Needs:* §13.3.1, §13.3.7, §13.3.9; `SSet.HomotopyCategory`,
`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`.

**13.3.11.** Prove that final objects lift to final objects of coslices (Kerodon, Cor. 4.7.3.19, tag 02HG).
Let `C` be a simplicial set, `f : K → C` a map, `U : C_{f/} → C` the projection and `X` a terminal vertex of
`C`. Then (1) there is a vertex `X̃` of `C_{f/}` with `U(X̃) = X`; (2) every such `X̃` is a terminal vertex of
`C_{f/}`. Dually, an initial vertex of `C` lifts to `C_{/f}` and every lift is initial. The route: (1) says
that `f` lifts along the trivial Kan fibration `C_{/X} → C`; for (2), a lifting problem of `A ↪ B` against
`(C_{f/})_{/X̃} → C_{f/}` is, by the universal property of joins and slices, a lifting problem of
`K ⋆ A ↪ K ⋆ B` against `C_{/X} → C`.

*Needs:* `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`, `SSet.slice`, `SSet.coslice`
(`TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean`), `SSet.slice.homEquiv`,
`TauCeti/AlgebraicTopology/SimplicialSet/Join/IteratedSlice.lean`.

**13.3.12.** Prove the characterization of isomorphisms as final and initial objects (Kerodon,
Prop. 4.7.3.20, tag 02J2). Let `f : X → Y` be a morphism of an ∞-category `C`. The following are equivalent:
(1) `f` is an isomorphism; (2) `f` is a final object of `C_{/Y}`; (2′) `f` is a final object of the oriented
fiber product `C ×⃗_C {Y}`; (3) `f` is an initial object of `C_{X/}`; (3′) `f` is an initial object of
`{X} ×⃗_C C`. In particular `id_X` is final in `C_{/X}` and initial in `C_{X/}`. The route: (1) ⇔ (2) is
§13.2.2 at `n = −2` with the bullet "`n ≤ −2`" of §13.2.1 and §13.3.1; (1) ⇔ (3) is the same in `Cᵒᵖ`;
(2) ⇔ (2′) and (3) ⇔ (3′) follow from §13.3.6 and the equivalences `C_{/Y} → C ×⃗_C {Y}`,
`C_{X/} → {X} ×⃗_C C` (Part InfinityCategoryFoundations §12.4, tag 02VT).

*Needs:* §13.2.1, §13.2.2, §13.3.1, §13.3.6; Part InfinityCategoryFoundations §12.4 (tag 02VT).

**13.3.13.** Prove the section criterion for final objects (Kerodon, Cor. 4.7.3.21, tag 02J4). Let `C` be an
∞-category and `X` an object. (1) `X` is final if and only if the projection `C_{/X} → C` admits a section `G`
with `G(X) = id_X`. (2) `X` is initial if and only if `C_{X/} → C` admits a section `G′` with `G′(X) = id_X`.
The route: if `X` is final, extend `X ↦ id_X` along `{X} ↪ C` against the trivial Kan fibration `C_{/X} → C`.
Conversely, `G` and the projection exhibit `Hom_C(C₀, X)` as a retract of `Hom_{C_{/X}}(G(C₀), id_X)`, which
is contractible by §13.3.12; a retract of a contractible Kan complex is contractible.

*Needs:* §13.3.1, §13.3.12; `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`.

**13.3.14.** Prove the right anodyne criterion for final objects (Kerodon, Cor. 4.7.3.22, tag 02J5). Let `C`
be an ∞-category and `X` an object. The following are equivalent: (1) `X` is final; (2) there is a map
`F : C ⋆ Δ[0] → C` with `F|_C = id_C` whose restriction to `{X} ⋆ Δ[0] ≅ Δ[1]` is the degenerate edge `id_X`;
(3) the inclusion `{X} ↪ C` is right anodyne (`SSet.rightAnodyneExtensions`). Dually `X` is initial if and
only if `{X} ↪ C` is left anodyne. The implications (1) ⇒ (2) ⇒ (3) hold for every simplicial set `C` and
every terminal vertex `X`. The route: (1) ⇔ (2) is §13.3.13 read through `SSet.slice.homEquiv`; (2) ⇒ (3):
`{X} ↪ C` is a retract of `{X} ⋆ Δ[0] ↪ C ⋆ Δ[0]`, which is right anodyne (Part InfinityCategoryFoundations
§7.7, tag 0196); (3) ⇒ (2): the inclusion `({X} ⋆ Δ[0]) ⊔_{{X}} C ↪ C ⋆ Δ[0]` is inner anodyne (Part
InfinityCategoryFoundations §7.6, tag 018J) and `C` is an ∞-category. The library statement
`SSet.IsTerminalVertex.isFinal_const` (the inclusion of a terminal vertex is a final map) is the weaker
consequence of (3) for right cofinality.

*Needs:* §13.3.13; `SSet.rightAnodyneExtensions`, `SSet.leftAnodyneExtensions`
(`TauCeti/AlgebraicTopology/SimplicialSet/AnodyneExtensions/LeftRight/Basic.lean`), `SSet.slice.homEquiv`;
Part InfinityCategoryFoundations §7.6 (tag 018J), §7.7 (tag 0196).

**13.3.15.** Prove that a simplicial set with an initial or a terminal vertex is weakly contractible
(Kerodon, Cor. 4.7.3.23, tag 02P2). If a simplicial set `C` has a terminal vertex or an initial vertex, then
`C` is weakly contractible (`SSet.IsWeaklyContractible`). The route: by §13.3.14 the inclusion of the vertex
is right (left) anodyne, hence anodyne, hence a weak homotopy equivalence;
`SSet.isWeaklyContractible_iff_of_isWeakHomotopyEquivalence` concludes.

*Needs:* §13.3.14; `SSet.IsWeaklyContractible`,
`SSet.isWeaklyContractible_iff_of_isWeakHomotopyEquivalence`
(`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`).

### 13.4 Discrete and Subterminal Objects

**13.4.1.** Define subterminal objects (Kerodon, Def. 4.7.4.1, tag 04UY). An object `X` of an ∞-category `C`
is subterminal if, for every object `C₀`, the Kan complex `Hom_C(C₀, X)` is empty or contractible.
Equivalently `X` is `(−1)`-truncated (Kerodon, Rem. 4.7.4.2, tag 05EZ; a Kan complex is `(−1)`-truncated if
and only if it is empty or contractible), and the predicate is the case `n = −1` of §13.1.1 with this
characterization as its unfolding. API:
- every final object is subterminal (Kerodon, Ex. 4.7.4.3, tag 04V0);
- an object of a category `𝒜` is subterminal in `N(𝒜)` if and only if every `Hom_𝒜(A, X)` has at most one
  element (Kerodon, Ex. 4.7.4.4, tag 05F0);
- invariance under isomorphism of objects (Kerodon, Rem. 4.7.4.5, tag 04V2) and under equivalence of
  ∞-categories (Kerodon, Rem. 4.7.4.6, tag 04V3), from §13.1.1 and §13.1.2;
- filling criterion: `X` is subterminal if and only if every `∂Δ[m] → C` with last vertex `X` and `m ≥ 2`
  extends to `Δ[m]` (Kerodon, Rem. 4.7.4.7, tag 04V4), from §13.1.3;
- a Kan complex is a subterminal object of `𝒮` if and only if it is empty or contractible (Kerodon,
  Ex. 4.7.4.17, tag 04V1), from §13.1.5.

*Needs:* §13.1.1, §13.1.2, §13.1.3, §13.1.5; Part InfinityCategoryFoundations §3.7.

**13.4.2.** Prove the characterization of subterminal objects through slices (Kerodon, Prop. 4.7.4.8,
tag 06R3). Let `X` be an object of an ∞-category `C` and `C′ ⊆ C` the full subcategory spanned by the objects
`C₀` admitting a morphism `C₀ → X`. The following are equivalent: (1) `X` is subterminal in `C`; (2) `X` is a
final object of `C′`; (3) the projection `C_{/X} → C′` is a trivial Kan fibration; (4) the projection
`C_{/X} → C′` is an equivalence of ∞-categories. The route: (1) ⇔ (2) by the definitions and §13.3.1, since
`Hom_{C′} = Hom_C` on objects of `C′`; (2) ⇔ (3) is `SSet.isTerminalVertex_iff_rlp_monomorphisms_π` with
`C′_{/X} = C_{/X}`; (3) ⇔ (4) because the projection is a right fibration, hence an isofibration, and an
isofibration is a trivial Kan fibration if and only if it is a categorical equivalence (Part
InfinityCategoryFoundations §9.4, tag 01G7).

*Needs:* §13.3.1, §13.4.1; `SSet.fullEnhancedSubcategory`, `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`;
Part InfinityCategoryFoundations §7.6 (tag 018F), §9.4 (tag 01G7).

**13.4.3.** Define the partially ordered set `Sub(C)` (Kerodon, Notation 4.7.4.9, tag 04V9). For an
∞-category `C`, `Sub(C)` is the set of isomorphism classes `[X]` of subterminal objects of `C`, with
`[X] ⊆ [X′]` if and only if there is a morphism `X → X′` in `C`. The relation is well defined on classes and
is a partial order (antisymmetry: morphisms `X → X′ → X` between subterminal objects compose to endomorphisms
homotopic to identities, because `Hom_C(X, X)` and `Hom_C(X′, X′)` are contractible). API: `Sub(C)` carries a
`PartialOrder` instance; if `C` has a final object `1_C` then `[1_C]` is the largest element (Kerodon,
Ex. 4.7.4.10, tag 06R4); an equivalence `C → D` induces an isomorphism of partially ordered sets
`Sub(C) ≅ Sub(D)`.

*Needs:* §13.4.1.

**13.4.4.** Prove that subterminal objects form a partially ordered set (Kerodon, Prop. 4.7.4.11, tag 06R5). Let
`C` be an ∞-category and `C′ ⊆ C` the full subcategory spanned by the subterminal objects. Then `X ↦ [X]` extends
uniquely to a map `C′ → N(Sub(C))`, and this map is a trivial Kan fibration. The route: maps into the nerve of a
preorder are monotone maps on vertices (`TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Preorder.lean`). Lifting
against `∂Δ[m] ↪ Δ[m]`: `m = 0` is surjectivity on classes, `m = 1` is the definition of the order, and `m ≥ 2` is
the filling criterion of §13.4.1 together with the fact that the nerve of a partially ordered set is 1-coskeletal
(Part InfinityCategoryFoundations §3.3, tag 0522).

*Needs:* §13.4.1, §13.4.3; `SSet.fullEnhancedSubcategory`; Part InfinityCategoryFoundations §3.3 (tag 0522).

**13.4.5.** Prove the characterization of ∞-categories equivalent to partially ordered sets (Kerodon,
Cor. 4.7.4.12, tag 06R6). For an ∞-category `C` the following are equivalent: (1) every object of `C` is
subterminal; (2) for all objects `X, Y`, `Hom_C(X, Y)` is empty or contractible; (3) `C` is equivalent to the
nerve of a partially ordered set. Under (1) the map `C → N(Sub(C))` is a trivial Kan fibration. The route:
(1) ⇔ (2) is the definition; (1) ⇒ (3) is §13.4.4; (3) ⇒ (1) by §13.1.2 and the nerve bullet of §13.4.1.

*Needs:* §13.1.2, §13.4.1, §13.4.4.

**13.4.6.** Define discrete objects (Kerodon, Def. 4.7.4.13, tag 05EY). An object `X` of an ∞-category `C` is
discrete if, for every object `C₀`, the Kan complex `Hom_C(C₀, X)` is a disjoint union of contractible Kan
complexes, that is, `Hom_C(C₀, X) → π₀ Hom_C(C₀, X)` is a homotopy equivalence. Equivalently `X` is
`0`-truncated (Kerodon, Rem. 4.7.4.14, tag 06R7), and the predicate is the case `n = 0` of §13.1.1 with this
characterization as its unfolding. API:
- subterminal objects and final objects are discrete (Kerodon, Ex. 4.7.4.15, tag 06R8);
- every object of the nerve of a category is discrete (Kerodon, Ex. 4.7.4.16, tag 06R9);
- invariance under isomorphism of objects (Kerodon, Rem. 4.7.4.18, tag 06RA) and under equivalence of
  ∞-categories (Kerodon, Rem. 4.7.4.19, tag 06RB);
- filling criterion: `X` is discrete if and only if every `∂Δ[m] → C` with last vertex `X` and `m ≥ 3` extends
  to `Δ[m]` (Kerodon, Rem. 4.7.4.20, tag 06RC);
- a Kan complex `X` is a discrete object of `𝒮` if and only if `X → π₀(X)` is a homotopy equivalence
  (Kerodon, Ex. 4.7.4.17, tag 04V1).

*Needs:* §13.1.1, §13.1.2, §13.1.3, §13.1.5, §13.4.1; Part InfinityCategoryFoundations §3.7 (tag 054T).

**13.4.7.** Define the heart of an ∞-category (Kerodon, Notation 4.7.4.21, tag 05F6). The heart `C^♡` of an
∞-category `C` is the full subcategory spanned by the discrete objects,
`C.fullEnhancedSubcategory` of the predicate of §13.4.6. API: `C^♡` is an ∞-category; every object of `C^♡`
is discrete in `C^♡`; an equivalence `F : C → D` restricts to an equivalence `C^♡ → D^♡`; `(N(𝒜))^♡ = N(𝒜)`.

*Needs:* §13.4.6; `SSet.fullEnhancedSubcategory`.

**13.4.8.** Prove that the heart is a category (Kerodon, Prop. 4.7.4.22, tag 06RD). Let `C` be an ∞-category
and `𝒜 = h(C^♡)` the homotopy category of its heart. Then the unit map `C^♡ → N(𝒜)` (the unit of
`CategoryTheory.nerveAdjunction`) is a trivial Kan fibration. The route: lifting against `∂Δ[m] ↪ Δ[m]`: for `m ≤ 1`
the map is bijective on vertices and surjective on edges (`SSet.HomotopyCategory.homMk_surjective`); for
`m = 2` it is the definition of composition in the homotopy category; for `m ≥ 3` it is the filling criterion
of §13.4.6, because every `∂Δ[m] → N(𝒜)` with `m ≥ 3` extends uniquely.

*Needs:* §13.4.6, §13.4.7; `CategoryTheory.nerveAdjunction`, `SSet.HomotopyCategory`,
`SSet.HomotopyCategory.homMk_surjective`, `SSet.HomotopyCategory.homMk_eq_homMk_iff`.

**13.4.9.** Prove the characterization of ∞-categories equivalent to ordinary categories (Kerodon,
Cor. 4.7.4.23, tag 06RE). For an ∞-category `C` the following are equivalent: (1) `C` is equivalent to the
nerve of a category; (2) every object of `C` is discrete; (3) the unit map `C → N(hC)` is a trivial Kan
fibration; (4) the unit map `C → N(hC)` is an equivalence of ∞-categories. The route: (1) ⇒ (2) by §13.1.2 and
the nerve bullet of §13.4.6; (2) ⇒ (3) is §13.4.8; (3) ⇒ (4) is
`SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`; (4) ⇒ (1) is trivial.

*Needs:* §13.1.2, §13.4.6, §13.4.8; `CategoryTheory.nerveAdjunction`.

### 13.5 Monomorphisms

**13.5.1.** Define monomorphisms of an ∞-category (Kerodon, Def. 4.7.5.1, tag 04VE). A morphism `f : X → Y` of
an ∞-category `C` is a monomorphism if, for every object `C₀`, composition with `[f]` induces a homotopy
equivalence of `Hom_C(C₀, X)` with a summand (a union of connected components) of `Hom_C(C₀, Y)`.
Equivalently `f` is `(−1)`-truncated (Kerodon, Rem. 4.7.5.4, tag 05FV; Part InfinityCategoryFoundations §3.9,
tag 0561), and the predicate is the case `n = −1` of §13.2.1 with this characterization as its unfolding.
Monomorphisms are written `X ↪ Y` (Kerodon, Notation 4.7.5.2, tag 04VG). API:
- a morphism of a category `𝒜` is a monomorphism of `N(𝒜)` if and only if it is a monomorphism of `𝒜`
  (`CategoryTheory.Mono`) (Kerodon, Ex. 4.7.5.5, tag 04VH);
- every isomorphism is a monomorphism (Kerodon, Ex. 4.7.5.11, tag 04VL);
- if `f` is a monomorphism of `C`, then `[f]` is a monomorphism of the category `hC`; the converse fails
  (Kerodon, Rem. 4.7.5.12, tag 04VN);
- the condition depends only on `[f]` (Kerodon, Rem. 4.7.5.14, tag 04VP) and is invariant under equivalences
  of ∞-categories (Kerodon, Rem. 4.7.5.13, tag 04VQ; §13.2.3);
- for a 2-simplex with edges `f : X → Y`, `g : Y → Z`, `h : X → Z` and `g` a monomorphism, `f` is a
  monomorphism if and only if `h` is; in particular monomorphisms are closed under composition (Kerodon,
  Rem. 4.7.5.15, tag 04VR; §13.2.7);
- `f` is a monomorphism if and only if it is a subterminal object of `C_{/Y}` (Kerodon, Rem. 4.7.5.16,
  tag 05FX; §13.2.2);
- `f` is a monomorphism if and only if, for every `m ≥ 3`, every `Λ[m, m] → C` whose edge `{m − 1 < m}` is `f`
  extends to `Δ[m]` (Kerodon, Rem. 4.7.5.17, tag 05FY; §13.2.5);
- for a right fibration `U : C → D`, `f` is a monomorphism if and only if `U(f)` is (Kerodon, Rem. 4.7.5.18,
  tag 05G1; §13.2.4);
- if `Y` is subterminal and `f` is a monomorphism then `X` is subterminal; if `X` is subterminal and `Y` is
  discrete then `f` is a monomorphism; if `Y` is subterminal, `f` is a monomorphism if and only if `X` is
  subterminal (Kerodon, Ex. 4.7.5.9, tag 04VJ; §13.2.6); if `C` has a final object `1`, a morphism `X → 1` is
  a monomorphism if and only if `X` is subterminal (Kerodon, Ex. 4.7.5.10, tag 04VK).

*Needs:* §13.2.1–§13.2.7, §13.4.1, §13.4.6; Part InfinityCategoryFoundations §3.9 (tag 0561).

**13.5.2.** Define epimorphisms of an ∞-category (Kerodon, Variant 4.7.5.3, tag 04VS). A morphism
`f : X → Y` of an ∞-category `C` is an epimorphism if it is a monomorphism of `Cᵒᵖ`: for every object `C₀`,
precomposition with `[f]` induces a homotopy equivalence of `Hom_C(Y, C₀)` with a summand of `Hom_C(X, C₀)`.
API: the duals of the bullets of §13.5.1 (nerves and `CategoryTheory.Epi`, isomorphisms, dependence on `[f]`,
equivalence invariance, two-out-of-three along a 2-simplex whose first edge is an epimorphism, the
characterization as a subterminal object of `(C_{X/})ᵒᵖ`, left fibrations).

*Needs:* §13.5.1.

**13.5.3.** Prove the description of monomorphisms of `𝒮` (Kerodon, Ex. 4.7.5.6, tag 05FW). A morphism of Kan
complexes `f : X → Y` is a monomorphism of the ∞-category `𝒮` if and only if `f` induces a homotopy
equivalence of `X` with a summand of `Y`. The route: §13.2.8 and the description of `(−1)`-truncated morphisms
of Kan complexes (Part InfinityCategoryFoundations §3.9, tag 0561).

*Needs:* §13.2.8, §13.5.1; Part InfinityCategoryFoundations §3.9 (tag 0561).

**13.5.4.** Define subobjects and the partially ordered set `Sub(Y)` (Kerodon, Def. 4.7.5.19, tag 04W8;
Notation 4.7.5.20, tag 04W9). Let `Y` be an object of an ∞-category `C`. A subobject of `Y` is a subterminal
object of `C_{/Y}`, that is, a monomorphism `f : X ↪ Y`. `Sub(Y)` is the partially ordered set `Sub(C_{/Y})`
of §13.4.3; `[X] ∈ Sub(Y)` denotes the class of `f`. API:
- for monomorphisms `f₀ : X₀ ↪ Y` and `f₁ : X₁ ↪ Y`, `[X₀] ⊆ [X₁]` if and only if there is a 2-simplex of `C`
  with edges `g : X₀ → X₁`, `f₁`, `f₀`; such a `g` is a monomorphism;
- the full subcategory of `C_{/Y}` spanned by the monomorphisms maps to `N(Sub(Y))` by a trivial Kan fibration
  (§13.4.4);
- `id_Y` is a subobject and `[Y]` is the largest element of `Sub(Y)` (Kerodon, Rem. 4.7.5.22, tag 04WB);
- an equivalence `F : C → D` induces an isomorphism `Sub(Y) ≅ Sub(F(Y))`.

*Needs:* §13.3.12, §13.4.3, §13.4.4, §13.5.1; `SSet.slice`.

**13.5.5.** Prove the description of subobjects in `𝒮` (Kerodon, Ex. 4.7.5.21, tag 04WA). For a Kan complex
`X`, regarded as an object of `𝒮`, the partially ordered set `Sub(X)` is isomorphic to the set of summands of
`X` ordered by inclusion, equivalently to the power set of `π₀(X)`. The route: §13.5.3 assigns to a
monomorphism `f : X₀ → X` the image of `π₀(f)`, an injection; a summand inclusion is a monomorphism of `𝒮`;
two monomorphisms with the same image on `π₀` are isomorphic in `𝒮_{/X}` because each is a homotopy
equivalence onto the same summand, and the order is inclusion by the first bullet of §13.5.4.

*Needs:* §13.5.3, §13.5.4; `SSet.spaces`.

### 13.6 Locally Truncated ∞-Categories

The `n`-coskeleton of a simplicial set, for `n ≥ 0`, is Mathlib's `SSet.cosk n` with unit `X → cosk_n(X)` from
`SSet.coskAdj n`, and "`n`-coskeletal" is `SimplicialObject.IsCoskeletal X n`; their comparison with Kerodon's
description through boundaries (`θ_m : Hom(Δ[m], X) → Hom(∂Δ[m], X)` bijective for `m > n`) and the universal
property of `X → cosk_n(X)` among maps to `n`-coskeletal simplicial sets are Part InfinityCategoryFoundations
§3.3 (tags 0520, 052G, 052H).

**13.6.1.** Define locally `n`-truncated ∞-categories (Kerodon, Def. 4.7.6.1, tag 0584). Let `n` be an integer.
An ∞-category `C` is locally `n`-truncated if `Hom_C(X, Y)` is an `n`-truncated Kan complex for all objects
`X, Y`. API:
- `C` is locally `n`-truncated if and only if every object of `C` is `n`-truncated (Kerodon, Rem. 4.7.6.2,
  tag 05EK); the pinched spaces may be used instead of `Hom_C`;
- monotonicity in `n`; a full subcategory of a locally `n`-truncated ∞-category is locally `n`-truncated;
- `C` is locally `n`-truncated if and only if `Cᵒᵖ` is (Kerodon, Rem. 4.7.6.3, tag 06RF);
- invariance under equivalence of ∞-categories (Kerodon, Rem. 4.7.6.4, tag 0586), from Part
  InfinityCategoryFoundations §12.1 (tag 06QP);
- `C` is locally `(−2)`-truncated if and only if it is empty or a contractible Kan complex (Kerodon,
  Ex. 4.7.6.5, tag 06RG), from §13.3.8 with `C = C^fin`;
- `C` is locally `(−1)`-truncated if and only if it is equivalent to the nerve of a partially ordered set
  (Kerodon, Ex. 4.7.6.6, tag 06RH; §13.4.5);
- `C` is locally `0`-truncated if and only if it is equivalent to the nerve of a category (Kerodon,
  Ex. 4.7.6.7, tag 06RJ; §13.4.9);
- for `n ≥ −1`, a Kan complex is `n`-truncated if and only if it is locally `(n − 1)`-truncated as an
  ∞-category (Kerodon, Ex. 4.7.6.10, tag 0587; Part InfinityCategoryFoundations §3.9, tag 056J);
- filling criterion: for `n ≥ −2`, `C` is locally `n`-truncated if and only if `θ_m : Hom(Δ[m], C) →
  Hom(∂Δ[m], C)` is surjective for every `m ≥ n + 3` (Kerodon, Rem. 4.7.6.11, tag 06RL), from §13.1.3;
- locally `n`-truncated ∞-categories are closed under products and under filtered colimits of simplicial sets
  (Kerodon, Rem. 4.7.6.12, tag 05YQ); for `n ≥ −2` this follows from the filling criterion because `∂Δ[m]` and
  `Δ[m]` are finite simplicial sets.

*Needs:* §13.1.1, §13.1.3, §13.3.8, §13.4.5, §13.4.9; Part InfinityCategoryFoundations §3.7 (tag 054U), §3.9
(tag 056J), §12.1 (tag 06QP).

**13.6.2.** Prove the criterion for homotopy coherent nerves to be locally truncated (Kerodon, Ex. 4.7.6.8,
tag 06RK). For a locally Kan simplicial category `𝒞` and an integer `n`, `N^hc(𝒞)` is locally `n`-truncated
if and only if every Kan complex `Hom_𝒞(X, Y)` is `n`-truncated. The route: §13.1.4 for all objects.

*Needs:* §13.1.4, §13.6.1.

**13.6.3.** Prove the criterion for differential graded nerves to be locally truncated (Kerodon,
Variant 4.7.6.9, tag 058A). For a differential graded category `𝒞` over `R` and `n ≥ −1`,
`TauCeti.dgNerve R 𝒞` is locally `n`-truncated if and only if, for all objects `X, Y`, the cohomology of
`dgHomComplex R X Y` vanishes in every degree `d < −n`. The route: §13.1.6 for all objects.

*Needs:* §13.1.6, §13.6.1.

**13.6.4.** Define local `n`-truncations (Kerodon, Def. 4.7.6.13, tag 058C). Let `n` be an integer. A functor
of ∞-categories `F : C → D` exhibits `D` as a local `n`-truncation of `C` if (1) `D` is locally `n`-truncated
and (2) for every locally `n`-truncated ∞-category `E`, precomposition with `F` is an equivalence of
∞-categories `Fun(D, E) → Fun(C, E)`. API:
- uniqueness: if `F : C → D` and `F′ : C → D′` are local `n`-truncations, there is an equivalence
  `G : D → D′` with `G ∘ F` isomorphic to `F′` in `Fun(C, D′)`, unique up to isomorphism;
- if `F` is a local `n`-truncation, `G : D → D′` an equivalence and `H : C′ → C` an equivalence, then `G ∘ F`
  and `F ∘ H` are local `n`-truncations; a functor isomorphic to a local `n`-truncation is one;
- `C` is locally `n`-truncated if and only if `id_C` is a local `n`-truncation, if and only if some (every)
  local `n`-truncation of `C` is an equivalence.

*Needs:* §13.6.1; Part InfinityCategoryFoundations §10.1.

**13.6.5.** Prove that the homotopy category is a local `0`-truncation (Kerodon, Ex. 4.7.6.14, tag 058E). For
an ∞-category `C`, the unit map `C → N(hC)` of `CategoryTheory.nerveAdjunction` exhibits `N(hC)` as a local
`0`-truncation of `C`. The route: by §13.4.9 and equivalence invariance of `Fun(K, −)` it suffices to treat
`E = N(ℰ)` for a category `ℰ`; then `Fun(N(hC), N(ℰ)) → Fun(C, N(ℰ))` is an isomorphism of simplicial sets,
because `Fun(K, N(ℰ)) ≅ N(Fun(hK, ℰ))` naturally in `K` and `h(C) → h(N(hC))` is an isomorphism
(`TauCeti/AlgebraicTopology/SimplicialSet/HoFunctorIhom.lean`,
`TauCeti/AlgebraicTopology/SimplicialSet/Nerve/FunctorCategory.lean`).

*Needs:* §13.4.9, §13.6.4; `CategoryTheory.nerveAdjunction`, `SSet.hoFunctor`.

**13.6.6.** Prove the coskeletal criterion for local truncatedness (Kerodon, Prop. 4.7.6.15, tag 06RM;
Cor. 4.7.6.16, tag 06RN). Let `C` be an ∞-category and `n ≥ 0`. Then `C` is locally `(n − 2)`-truncated if and
only if the unit map `C → cosk_n(C)` is a trivial Kan fibration. In particular an `n`-coskeletal ∞-category is
locally `(n − 2)`-truncated. The route: a lifting problem of `∂Δ[m] ↪ Δ[m]` against `C → cosk_n(C)` is
uniquely solvable data for `m ≤ n` and is an extension problem `∂Δ[m] → C` for `m > n` (Part
InfinityCategoryFoundations §3.3, tag 052L); conclude by the filling criterion of §13.6.1.

*Needs:* §13.6.1; `SSet.cosk`, `SSet.coskAdj`; Part InfinityCategoryFoundations §3.3 (tag 052L).

**13.6.7.** Prove that coskeleta of ∞-categories are ∞-categories (Kerodon, Cor. 4.7.6.17, tag 06RP). For an
∞-category `C` and `n ≥ 0`, `cosk_n(C)` is an ∞-category, and it is locally `(n − 2)`-truncated. The route: a
horn `Λ[m, i] → cosk_n(C)` with `0 < i < m` is a map `sk_n(Λ[m, i]) → C`; if `n < m − 1` then
`sk_n(Λ[m, i]) = sk_n(Δ[m])`, and otherwise `sk_n(Λ[m, i]) = Λ[m, i]` and a filler in `C` restricts to the
`n`-skeleton. The second assertion is §13.6.6.

*Needs:* §13.6.6; `SSet.cosk`; Part InfinityCategoryFoundations §3.3 (tag 052L).

**13.6.8.** Prove the equivalent forms of local truncatedness (Kerodon, Cor. 4.7.6.18, tag 058L). For an
∞-category `C` and `n ≥ 0` the following are equivalent: (1) `C` is locally `(n − 2)`-truncated; (2)
`C → cosk_n(C)` is a trivial Kan fibration; (3) `C → cosk_n(C)` is an equivalence of ∞-categories; (4) `C` is
equivalent to an `n`-coskeletal ∞-category. The route: (1) ⇔ (2) is §13.6.6; (2) ⇒ (3) by §13.6.7 and
`SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`; (3) ⇒ (4) trivial; (4) ⇒ (1) by §13.6.6 and
equivalence invariance (§13.6.1).

*Needs:* §13.6.1, §13.6.6, §13.6.7.

**13.6.9.** Prove the existence of local truncations (Kerodon, Prop. 4.7.6.19, tag 058G). For an ∞-category
`C` and `n ≥ 0`, the unit map `C → cosk_n(C)` exhibits `cosk_n(C)` as a local `(n − 2)`-truncation of `C`.
Consequently every ∞-category has a local `k`-truncation for every integer `k` (for `k ≤ −2` use `n = 0`).
The route: `cosk_n(C)` is a locally `(n − 2)`-truncated ∞-category by §13.6.7. For a locally
`(n − 2)`-truncated `E`, the trivial Kan fibration `E → cosk_n(E)` of §13.6.8 reduces to `E` `n`-coskeletal,
and then `Fun(cosk_n(C), E) → Fun(C, E)` is an isomorphism of simplicial sets, because `Fun(K, E)` is
`n`-coskeletal-valued in the sense that `Hom(K × Δ[m], E)` depends only on the `n`-skeleton (Part
InfinityCategoryFoundations §3.3, tags 052B, 052G).

*Needs:* §13.6.4, §13.6.7, §13.6.8; Part InfinityCategoryFoundations §3.3 (tags 052B, 052G).

**13.6.10.** Prove that local truncation is a left adjoint on the homotopy category of ∞-categories (Kerodon,
Cor. 4.7.6.20, tag 058N). Let `n ≥ −2`, let `hQCat` be the homotopy category of ∞-categories (objects:
∞-categories in `SSet.{u}`; morphisms: isomorphism classes of functors; Part InfinityCategoryFoundations
§10.1, tag 01DR) and `hQCat′` the full subcategory of locally `n`-truncated ∞-categories. Then the inclusion
`hQCat′ ↪ hQCat` has a left adjoint, given on objects by `C ↦ cosk_{n+2}(C)` with unit the class of
`C → cosk_{n+2}(C)`. The route: §13.6.9 and `π₀` of the cores of the equivalences
`Fun(cosk_{n+2}(C), E) → Fun(C, E)`.

*Needs:* §13.6.9; Part InfinityCategoryFoundations §10.1 (tag 01DR).

**13.6.11.** Prove the comparison of local truncations with truncations of Kan complexes (Kerodon,
Cor. 4.7.6.22, tag 06RR). Let `F : C → D` be a functor of ∞-categories with `C` a Kan complex and let
`n ≥ −2`. Then `F` exhibits `D` as a local `n`-truncation of `C` if and only if `D` is a Kan complex and `F`
exhibits `D` as an `(n + 1)`-truncation of `C` (Part InfinityCategoryFoundations §3.7, tag 0557). The statement
fails for `n = −3`: `id : ∅ → ∅` is a local `(−3)`-truncation and not a `(−2)`-truncation (Kerodon,
Warning 4.7.6.23, tag 06RS). The route: by the uniqueness bullet of §13.6.4 and §13.6.9, reduce to
`F : C → cosk_{n+2}(C)`, which is a Kan complex (Part InfinityCategoryFoundations §3.3, tag 052N) and an
`(n + 1)`-truncation (Part InfinityCategoryFoundations §3.7, tag 055B); an ∞-category equivalent to a Kan
complex is a Kan complex, and both properties are invariant under composition with equivalences.

*Needs:* §13.6.4, §13.6.9; Part InfinityCategoryFoundations §3.3 (tag 052N), §3.7 (tags 0557, 055A, 055B).

**13.6.12.** Prove that local truncations truncate morphism spaces (Kerodon, Cor. 4.7.6.24, tag 06RT). Let
`n ≥ −2` and let `F : C → D` exhibit `D` as a local `n`-truncation of `C`. Then for all objects `X, Y` of `C`
the map `Hom_C(X, Y) → Hom_D(F X, F Y)` exhibits its target as an `n`-truncation of its source; the same holds
for the maps of left-pinched and of right-pinched morphism spaces. The route: the target is `n`-truncated; for
`(n + 1)`-connectivity reduce by §13.6.4 and §13.6.9 to `F : C → cosk_{n+2}(C)`, which is bijective on
simplices of dimension `≤ n + 2`; then `Hom^L_C(X, Y) → Hom^L_D(F X, F Y)` is bijective on simplices of
dimension `≤ n + 1`, hence `(n + 1)`-connective (Part InfinityCategoryFoundations §3.2, tag 051L); transfer to
`Hom` by Part InfinityCategoryFoundations §12.5 (tag 01L5).

*Needs:* §13.6.4, §13.6.9; `SSet.leftMappingSpace`; Part InfinityCategoryFoundations §3.2 (tag 051L), §3.7
(tag 0557), §12.5 (tag 01L5).

**13.6.13.** Prove the one-dimensional filling criterion (Kerodon, Cor. 4.7.6.25, tag 0590). Let `C` be an
∞-category and `n ≥ 0`. The following are equivalent: (1) for every morphism `f : X → Y` of `C`, the set
`π_n(Hom_C(X, Y), f)` has one element; (2) every map `∂Δ[n + 2] → C` extends to `Δ[n + 2]`. The route: both
conditions are unchanged when `C` is replaced by `cosk_{n+2}(C)` ((1) by §13.6.12, (2) because the unit is
bijective on simplices of dimension `≤ n + 2`); for a locally `n`-truncated `C`, (1) says that `C` is locally
`(n − 1)`-truncated, and the filling criterion of §13.6.1 gives the equivalence with (2).

*Needs:* §13.6.1, §13.6.7, §13.6.12.

### 13.7 n-Categories

The inputs from earlier layers are: weakly `n`-coskeletal simplicial sets (`θ_m` bijective for `m ≥ n + 2` and
injective for `m = n + 1`; Part InfinityCategoryFoundations §3.4, tag 052R), the weak `n`-coskeleton
`cosk°_n(X)` (Part InfinityCategoryFoundations §3.4, tag 0539), `n`-groupoids (Part
InfinityCategoryFoundations §3.5, tag 053M), and minimality: an ∞-category `C` is minimal in dimension `k ≥ 0`
if two `k`-simplices which are isomorphic relative to `∂Δ[k]` are equal, and minimal if this holds for all `k`
(Part InfinityCategoryFoundations §10.2, tags 0575, 03T2).

**13.7.1.** Define `n`-categories (Kerodon, Def. 4.7.7.9, tag 057M; Def. 4.7.7.1, tag 057E). Let `n` be an
integer. A simplicial set `C` is an `n`-category if it is an ∞-category which is weakly `n`-coskeletal and, if
`n ≥ 0`, minimal in dimension `n`. All higher morphisms of an `n`-category in this sense are invertible; in
the literature these are the `(n, 1)`-categories (Kerodon, Warning 4.7.7.2, tag 06RU). API:
- a `(−1)`-category is `∅` or isomorphic to `Δ[0]` (Kerodon, Ex. 4.7.7.10, tag 057N); for `n ≤ −2` an
  `n`-category is isomorphic to `Δ[0]` (Kerodon, Ex. 4.7.7.11, tag 057P);
- a simplicial set is a 1-category if and only if it is isomorphic to the nerve of a category, if and only if
  it is `SSet.IsStrictSegal`; the category is unique up to unique isomorphism (Kerodon, Ex. 4.7.7.4,
  tag 057G);
- for `n ≥ 0`, a Kan complex is an `n`-category if and only if it is an `n`-groupoid (Kerodon, Ex. 4.7.7.12,
  tag 057Q; Part InfinityCategoryFoundations §3.5, tag 053Y);
- monotonicity: an `m`-category is an `n`-category for `n ≥ m` (Kerodon, Rem. 4.7.7.13, tag 057R);
- `Cᵒᵖ` is an `n`-category if `C` is (Kerodon, Rem. 4.7.7.14, tag 057S);
- products of `n`-categories are `n`-categories (Kerodon, Rem. 4.7.7.15, tag 057T);
- for `n ≥ −1`, a simplicial subset of an `n`-category which is an ∞-category is an `n`-category (Kerodon,
  Rem. 4.7.7.17, tag 057V); in particular full subcategories of `n`-categories are `n`-categories;
- for `n ≥ 0`, the core `C^≃` of an `n`-category is an `n`-groupoid (Kerodon, Ex. 4.7.7.18, tag 057W);
- if `C = lim C_j` is a limit of simplicial sets, each `C_j` is an `n`-category and `C` is an ∞-category, then
  `C` is an `n`-category (Kerodon, Rem. 4.7.7.19, tag 057X);
- an `n`-category is `(n + 1)`-coskeletal, hence locally `(n − 1)`-truncated by §13.6.6.

*Needs:* §13.6.6; `SSet.Quasicategory`, `SSet.IsStrictSegal`; Part InfinityCategoryFoundations §3.4
(tags 052R, 052T, 052U), §3.5 (tags 053M, 053Y), §8.3 (tag 01D0), §10.2 (tag 03T2).

**13.7.2.** Prove the horn-filling characterization of `n`-categories (Kerodon, Prop. 4.7.7.8, tag 057L;
Rem. 4.7.7.3, tag 057F). Let `n ≥ 1` and let `C` be a simplicial set. Then `C` is an `n`-category if and only
if, for all `0 < i < m`, every `Λ[m, i] → C` extends to `Δ[m]`, and the extension is unique when `m > n`.
Equivalently, an ∞-category `C` is an `n`-category if and only if `Hom(Δ[m], C) → Hom(Λ[m, i], C)` is injective
for all `0 < i < m` with `m > n`. The route (Kerodon's): if inner horns of dimension `> n` fill uniquely, then
`θ_m` is injective for `m > n` and, filling `Λ[m, 1]` and comparing on the missing face, surjective for
`m ≥ n + 2`; minimality in dimension `n` follows by cutting an isomorphism `h : Δ[1] × Δ[n] → C` relative to
`∂Δ[n]` into its `n + 1` nondegenerate `(n + 1)`-simplices `τ_i` and showing `τ_i = s_i(ρ_i)` by uniqueness on
an inner horn. Conversely, if two `m`-simplices agree on `Λ[m, i]`, their `i`-th faces have the same boundary;
for `m ≥ n + 2` conclude by weak coskeletality, and for `m = n + 1` use that `Fun(Δ[m], C) → Fun(Λ[m, i], C)`
is a trivial Kan fibration (Kerodon, Prop. 1.5.7.6, tag 00J9) to get an isomorphism of the two faces relative
to the boundary, and minimality in dimension `n`.

*Needs:* §13.7.1; Part InfinityCategoryFoundations §5.3 (tag 00J9), §10.2 (tags 0575, 03T2).

**13.7.3.** Prove the classification of 0-categories (Kerodon, Prop. 4.7.7.16, tag 057U). A simplicial set is
a 0-category if and only if it is isomorphic to the nerve of a partially ordered set. The route: by
monotonicity and the 1-category bullet of §13.7.1, `C ≅ N(𝒜)`; then `θ_1` injective and `θ_2` bijective both
say that `𝒜` is a preorder, and minimality in dimension 0 says that isomorphic objects are equal.

*Needs:* §13.7.1.

**13.7.4.** Prove that pinched morphism spaces of `n`-categories are `(n − 1)`-groupoids (Kerodon,
Prop. 4.7.7.20, tag 057Y). Let `n ≥ 1` and let `C` be an `n`-category. For all objects `X, Y`, the Kan
complexes `Hom^L_C(X, Y)` and `Hom^R_C(X, Y)` are `(n − 1)`-groupoids; for `n ≤ 0` they are empty or
isomorphic to `Δ[0]` (for `n ≤ −1`: isomorphic to `Δ[0]`). In particular `Hom_C(X, Y)` is homotopy equivalent
to an `(n − 1)`-groupoid, although for `n ≥ 2` it is in general not itself an `(n − 1)`-groupoid (Kerodon,
Warning 4.7.7.21, tag 0580). The route: for `n = 1`, `SSet.rightMappingSpace.constEdgeIso` identifies
`Hom^R` with a discrete simplicial set; for `n > 1`, two `m`-simplices of `Hom^R_C(X, Y)` with `m ≥ n`
agreeing on `Λ[m, i]`, `0 < i < m`, are `(m + 1)`-simplices of `C` agreeing on `Λ[m + 1, i]`, hence equal by
§13.7.2; this makes the Kan complex `Hom^R_C(X, Y)` an `(n − 1)`-category, hence an `(n − 1)`-groupoid by
§13.7.1.

*Needs:* §13.7.1, §13.7.2, §13.7.3; `SSet.rightMappingSpace`, `SSet.leftMappingSpace`,
`SSet.rightMappingSpace.constEdgeIso`.

**13.7.5.** Prove exponentiation for `n`-categories (Kerodon, Prop. 4.7.7.22, tag 0581). Let `n` be an integer,
`C` an `n`-category and `K` a simplicial set. Then `Fun(K, C)` is an `n`-category. The route: `Fun(K, C)` is
an ∞-category and is weakly `n`-coskeletal (Part InfinityCategoryFoundations §3.4, tag 0533). For minimality
in dimension `n ≥ 0`: two `n`-simplices `f₀, f₁ : Δ[n] × K → C` isomorphic relative to `∂Δ[n] × K` agree on
every simplex `(τ′, τ″)` of dimension `≤ n` (if `τ′` lies in `∂Δ[n]` by hypothesis, otherwise `τ′ = id` and
the two values are isomorphic relative to the boundary, hence equal by minimality of `C`), and a map into a
weakly `n`-coskeletal simplicial set is determined by its restriction to the `n`-skeleton.

*Needs:* §13.7.1; Part InfinityCategoryFoundations §3.4 (tags 0533, 053B), §10.2 (tag 0575).

**13.7.6.** Prove that oriented and homotopy fiber products of `n`-categories are `n`-categories (Kerodon,
Cor. 4.7.7.23, tag 0582). Let `F₀ : C₀ → C` and `F₁ : C₁ → C` be functors of `n`-categories. Then the oriented
fiber product `C₀ ×⃗_C C₁ = C₀ ×_{Fun({0}, C)} Fun(Δ[1], C) ×_{Fun({1}, C)} C₁` (Part
InfinityCategoryFoundations §12.4, tag 01KF) and the homotopy fiber product `C₀ ×^h_C C₁` (Part
InfinityCategoryFoundations §10.3, tag 032Z) are `n`-categories. The route: §13.7.5 and the limit bullet of
§13.7.1 for the oriented fiber product; the homotopy fiber product is a full subcategory of it (equal to it
for `n ≤ −1`), so the subset bullet of §13.7.1 applies.

*Needs:* §13.7.1, §13.7.5; Part InfinityCategoryFoundations §10.3 (tag 032Z), §12.4 (tag 01KF).

**13.7.7.** Prove that slices of `n`-categories are `n`-categories (Kerodon, Cor. 4.7.7.24, tag 06RV). Let `C`
be an `n`-category and `f : K → C` a diagram. Then `C_{f/}` and `C_{/f}` are `n`-categories. The route: for
`n ≤ −2` trivial; for `n ≥ −1` the slice diagonal maps `C_{/f} → C ×⃗_{Fun(K, C)} {f}` and
`C_{f/} → {f} ×⃗_{Fun(K, C)} C` are monomorphisms of simplicial sets (Part InfinityCategoryFoundations §12.4,
tags 02GH, 01KT), their targets are `n`-categories by §13.7.5 and §13.7.6, and the subset bullet of §13.7.1
applies.

*Needs:* §13.7.1, §13.7.5, §13.7.6; `SSet.slice`, `SSet.coslice`; Part InfinityCategoryFoundations §12.4
(tags 02GH, 01KT).

### 13.8 Minimality Conditions

For an ∞-category `C` and an integer `n` there are implications: `n`-category ⇒ weakly `n`-coskeletal ⇒
`(n + 1)`-coskeletal ⇒ locally `(n − 1)`-truncated. None is reversible; the gaps are measured by minimality
(§13.8.2). The statement on the restriction maps `θ_m` on which this rests is placed first.

**13.8.1.** Prove the injectivity criterion for restriction to the boundary (Kerodon, Prop. 4.7.8.6, tag 0592;
Rem. 4.7.8.7, tag 0593). Let `C` be an ∞-category and `θ_m : Hom(Δ[m], C) → Hom(∂Δ[m], C)` the restriction
maps. (a) For `m > 0`, `θ_m` is injective if and only if `C` is minimal in dimension `m` and `θ_{m+1}` is
surjective. (b) `θ_0` is injective (`C` has at most one object) if and only if `C` is minimal in dimension 0
and any two objects of `C` are isomorphic. The route: if `θ_m` is injective, minimality is immediate, and a
map `∂Δ[m + 1] → C` agrees with any filler of its restriction to an inner horn `Λ[m + 1, i]` on the missing
face, since the two have the same boundary. Conversely, for `σ₀, σ₁` with the same boundary, build
`h : Δ[1] × Δ[m] → C` from `σ₁` and the constant homotopy on `∂Δ[m]` along the inner anodyne steps of the prism
filtration (Part InfinityCategoryFoundations §1.1, tag 00TH) and fill the last step, a
`∂Δ[m + 1]`, with `σ₀` as the missing face by surjectivity of `θ_{m+1}`; `h` is an isomorphism relative to
`∂Δ[m]`, so `σ₀ = σ₁`.

*Needs:* Part InfinityCategoryFoundations §10.2 (tags 0575, 03T2).

**13.8.2.** Prove the minimality characterization of coskeletal conditions (Kerodon, Prop. 4.7.8.1, tag 058Q).
Let `n` be an integer and `C` an ∞-category, nonempty if `n ≤ −2`. Then: (1) `C` is `(n + 1)`-coskeletal if
and only if it is locally `(n − 1)`-truncated and minimal in every dimension `≥ n + 2`; (2) `C` is weakly
`n`-coskeletal if and only if it is locally `(n − 1)`-truncated and minimal in every dimension `≥ n + 1`; (3)
`C` is an `n`-category if and only if it is locally `(n − 1)`-truncated and minimal in every dimension `≥ n`.
(Dimensions are nonnegative; a condition on negative dimensions is void.) The route: by the filling criterion
of §13.6.1, `θ_m` is surjective for all `m ≥ n + 2` if and only if `C` is locally `(n − 1)`-truncated (and
nonempty when `n ≤ −2`); given this, §13.8.1 converts injectivity of `θ_m` for `m ≥ n + 2` (resp. `m ≥ n + 1`)
into minimality in those dimensions, and (3) follows from (2) and §13.7.1.

*Needs:* §13.6.1, §13.7.1, §13.8.1.

**13.8.3.** Prove the comparison with the definition of `n`-categories by injectivity (HTT, Def. 2.3.4.1,
p. 106; Rem. 2.3.4.4, p. 107; Kerodon, Prop. 4.7.8.6, tag 0592). Let `n ≥ −1` and let `C` be an ∞-category.
Then `C` is an `n`-category if and only if (i) if `n ≥ 0`, `C` is minimal in dimension `n`, and (ii) `θ_m` is
injective for every `m > n`. The route: an `n`-category satisfies (i) and (ii) by definition. Conversely (ii)
gives surjectivity of `θ_m` for `m ≥ n + 2` by §13.8.1, so `C` is weakly `n`-coskeletal.

*Needs:* §13.7.1, §13.8.1.

**13.8.4.** Prove that minimal locally truncated ∞-categories are `n`-categories (Kerodon, Cor. 4.7.8.2,
tag 058R). Let `C` be a minimal ∞-category and `n ≥ −1`. Then `C` is an `n`-category if and only if it is
locally `(n − 1)`-truncated. The route: §13.8.2 (3).

*Needs:* §13.8.2.

**13.8.5.** Prove that locally truncated ∞-categories are those equivalent to `n`-categories (Kerodon,
Cor. 4.7.8.3, tag 058S; HTT, Prop. 2.3.4.18, p. 112). Let `C` be an ∞-category and `n ≥ −1`. Then `C` is
locally `(n − 1)`-truncated if and only if there is an equivalence of ∞-categories `D → C` with `D` an
`n`-category; `D` can be taken to be a minimal model of `C`, and then `D → C` is a monomorphism. In particular
a Kan complex is `n`-truncated (`n ≥ −1`) if and only if it is equivalent to an `n`-category (HTT,
Cor. 2.3.4.19, p. 113). The route: a minimal model exists (Part InfinityCategoryFoundations §10.2, tag 03TF);
apply §13.8.4 and equivalence invariance (§13.6.1); "if" uses the last bullet of §13.7.1.

*Needs:* §13.6.1, §13.7.1, §13.8.4; Part InfinityCategoryFoundations §10.2 (tags 03T9, 03TF).

**13.8.6.** Prove that weakly `(n − 1)`-coskeletal ∞-categories are `n`-categories (Kerodon, Cor. 4.7.8.4,
tag 058T). Let `n` be an integer and `C` a weakly `(n − 1)`-coskeletal ∞-category. Then `C` is an `n`-category.
The route: weakly `(n − 1)`-coskeletal implies weakly `n`-coskeletal, and for `n ≥ 0` injectivity of `θ_n`
gives minimality in dimension `n`.

*Needs:* §13.7.1.

**13.8.7.** Prove that morphism spaces of `n`-categories are weakly coskeletal (Kerodon, Cor. 4.7.8.5,
tag 058U). Let `C` be an `n`-category. For all objects `X, Y`, the Kan complex `Hom_C(X, Y)` is weakly
`(n − 1)`-coskeletal. The route: for `n < 0` trivial. For `n ≥ 0`, `Hom_C(X, Y) = {X} ×⃗_C {Y}` is an
`n`-category by §13.7.6, hence minimal in dimensions `≥ n`; it is `(n − 1)`-truncated, hence locally
`(n − 2)`-truncated (§13.6.1); apply §13.8.2 (2) with `n − 1`.

*Needs:* §13.6.1, §13.7.6, §13.8.2.

**13.8.8.** Prove the characterization of reduced Kan complexes (Kerodon, Cor. 4.7.8.8, tag 0594;
Cor. 4.7.8.9, tag 0595). Let `X` be a Kan complex and `n ≥ 0`. Then `X` is `n`-reduced (it has exactly one
`m`-simplex for each `0 ≤ m ≤ n`; Part InfinityCategoryFoundations §3.2, tag 051U) if and only if `X` is
`(n + 1)`-connective and minimal in every dimension `≤ n`. In particular a minimal Kan complex is `n`-reduced
if and only if it is `(n + 1)`-connective. The route: for nonempty `X`, `n`-reduced means `θ_m` injective for
`m ≤ n`; by §13.8.1 this is minimality in dimensions `≤ n`, connectedness, and surjectivity of `θ_m` for
`1 ≤ m ≤ n + 1`, which is `(n + 1)`-connectivity (Part InfinityCategoryFoundations §3.1, tag 04GV).

*Needs:* §13.8.1; Part InfinityCategoryFoundations §3.1 (tag 04GV), §3.2 (tag 051U).

**13.8.9.** Prove that the weak coskeleton is a local truncation (Kerodon, Prop. 4.7.8.10, tag 058V). Let `C`
be an ∞-category, `n` an integer and `F : C → cosk°_n(C)` the tautological map to the weak `n`-coskeleton.
Then: (1) `cosk°_n(C)` is an ∞-category; (2) `F` is an inner fibration; (3) if `n ≥ −1`, `F` exhibits
`cosk°_n(C)` as a local `(n − 1)`-truncation of `C`; (4) if `n ≠ 0`, `F` is an isofibration. For `n = 0` the
map `F` is in general not an isofibration (Kerodon, Warning 4.7.8.11, tag 058X), and the map
`C → cosk_{n+1}(C)` is in general not an inner fibration (Kerodon, Warning 4.7.8.12, tag 058Y). The route: for
`n < 0` the target is `∅` or `Δ[0]`. For `n ≥ 0`, `F` factors as `C → cosk_{n+1}(C) → cosk°_n(C)` with second
map a trivial Kan fibration (Part InfinityCategoryFoundations §3.4, tag 053C); (1) because the image of an
∞-category under a trivial Kan fibration is an ∞-category (Kerodon, Prop. 1.5.5.11, tag 050J) and §13.6.7;
(2) by cases `m ≤ n + 1` (lift the simplex; `F` is bijective in dimensions `≤ n`) and `m ≥ n + 2` (fill in
`C`; the image is determined by its `n`-skeleton); (3) from §13.6.9 and the API of §13.6.4; (4) for `n ≥ 1`,
`F` is bijective on vertices and edges, and an edge `u` of `C` with `F(u)` an isomorphism is an isomorphism
because `C → N(hC)` factors through `cosk°_n(C)` (`N(hC)` is weakly 1-coskeletal; Part
InfinityCategoryFoundations §3.4, tags 052W, 0538).

*Needs:* §13.6.4, §13.6.7, §13.6.9; Part InfinityCategoryFoundations §3.4 (tags 0539, 053C, 0538, 052W), §8.1
(tag 01ES); Kerodon, Prop. 1.5.5.11 (tag 050J), which is immediate from the lifting property of trivial Kan
fibrations and their surjectivity on simplices.

### 13.9 Higher Homotopy Categories

**13.9.1.** Define the functors that exhibit a homotopy `n`-category (Kerodon, Def. 4.7.9.1, tag 0597). Let
`F : C → C′` be a functor of ∞-categories and `n` an integer. `F` exhibits `C′` as a homotopy `n`-category of
`C` if `C′` is an `n`-category (§13.7) and for every `n`-category `D` precomposition with `F` is a bijection from
maps `C′ → D` to maps `C → D`. API: `C′` is unique up to unique isomorphism under `C`; the comparison
`C → N(hC)` exhibits `N(hC)` as a homotopy 1-category (Kerodon, Ex. 4.7.9.3, tag 0599; `SSet.nerveAdjunction`
in the form of `CategoryTheory.nerveAdjunction`); for `n ≤ −2` the map `C → Δ[0]` exhibits a homotopy
`n`-category, for `n = −1` the map to Δ[0] if `C` is nonempty and to `∅` if `C` is empty (Kerodon, Ex. 4.7.9.5,
tag 059B); for a Kan complex `X` and `n ≥ 0` the map `X → π_{≤n}(X)` to the fundamental `n`-groupoid exhibits a
homotopy `n`-category (Kerodon, Ex. 4.7.9.6, tag 059C), by reduction to the core of `D` and the universal
property of `π_{≤n}` (§3.6, tag 0548).

*Needs:* §13.7 (tags 057G, 057Q); §3.6 (tag 0548); §8.3 (tag 01D8); `CategoryTheory.nerveAdjunction`.

**13.9.2.** Prove the description of the homotopy 0-category (Kerodon, Exercise 4.7.9.4, tag 059A). For an
∞-category `C`, let `Q` be the quotient of the set of objects by the relation "`Hom_C(X, Y)` and `Hom_C(Y, X)` are
both nonempty", ordered by `[X] ≤ [Y]` if and only if there is a morphism from `X` to `Y`. Then `Q` is a
partially ordered set, there is a unique functor `C → N(Q)` sending `X` to `[X]`, and it exhibits `N(Q)` as a
homotopy 0-category of `C`. The route: a 0-category is the nerve of a partially ordered set up to isomorphism
(§13.7), and a functor to such a nerve is a monotone map on objects for the preorder "there is a morphism".

*Needs:* §13.9.1; §13.7.

**13.9.3.** Prove the enriched form of the universal property (Kerodon, Prop. 4.7.9.7, tag 059D). For a
functor `F : C → C′` of ∞-categories and an integer `n` the following are equivalent: (1) for every `n`-category
`D` precomposition with `F` is a bijection `Hom(C′, D) → Hom(C, D)`; (2) for every `n`-category `D` precomposition
with `F` is an isomorphism of simplicial sets `Fun(C′, D) → Fun(C, D)`. The route: `Fun(K, D)` is an `n`-category
for every simplicial set `K` when `D` is (§13.7), so (1) for `Fun(Δ[m], D)` gives (2) on `m`-simplices.

*Needs:* §13.9.1; §13.7.

**13.9.4.** Prove that a homotopy `n`-category is a local truncation (Kerodon, Cor. 4.7.9.8, tag 059E). Let
`n ≥ −1` and let `F : C → C′` exhibit `C′` as a homotopy `n`-category of `C`. Then `F` exhibits `C′` as a local
`(n − 1)`-truncation of `C` (§13.6): `C′` is locally `(n − 1)`-truncated and for every locally `(n − 1)`-truncated
∞-category `D` precomposition with `F` is an equivalence `Fun(C′, D) → Fun(C, D)`. The route: every locally
`(n − 1)`-truncated ∞-category is equivalent to an `n`-category (§13.8.5), and §13.9.3.

*Needs:* §13.9.3; §13.6, §13.8.5.

**13.9.5.** Construct the simplicial set `h_{≤n}(C)` for `n > 0` (Kerodon, Constr. 4.7.9.9, tag 059F). Let `C` be
an ∞-category and `n` a positive integer. Identify the `m`-simplices of the weak coskeleton `cosk°_n(C)` (§3.4)
with the maps `sk_n(Δ[m]) → C` that extend to `sk_{n+1}(Δ[m])`, and call two of them equivalent if they are
isomorphic relative to `sk_{n−1}(Δ[m])` (§10.2, tag 0575). The quotients form a simplicial set `h_{≤n}(C)` with an
epimorphism `cosk°_n(C) → h_{≤n}(C)` and a comparison map `C → h_{≤n}(C)`. API: the comparison map is bijective on
simplices of dimension `< n` and surjective on simplices of dimension `n` (Kerodon, Rem. 4.7.9.10, tag 059G);
functoriality in `C`.

*Needs:* §3.4 (tags 053B, 053C); §10.2 (tag 0575).

**13.9.6.** Prove the description of maps into `h_{≤n}(C)` (Kerodon, Prop. 4.7.9.11, tag 059H; Cor. 4.7.9.13,
tag 059K). Let `C` be an ∞-category, `n > 0` and `A` a simplicial set. The map
`Hom(A, cosk°_n(C)) → Hom(A, h_{≤n}(C))` is surjective, and two maps `A → cosk°_n(C)`, corresponding to diagrams
`u₀, u₁ : sk_n(A) → C`, have the same image if and only if `u₀` and `u₁` are isomorphic relative to `sk_{n−1}(A)`.
Thus maps `A → h_{≤n}(C)` are the diagrams `sk_n(A) → C` extending to `sk_{n+1}(A)`, up to isomorphism relative to
`sk_{n−1}(A)` (Kerodon, Rem. 4.7.9.12, tag 059J). Consequently `cosk°_n(C) → h_{≤n}(C)` is a trivial Kan
fibration. The route is Kerodon's: induction over the cells of `A`, using that isomorphisms relative to a
subcomplex can be extended and transported (§10.2; §8.5, tag 01NX).

*Needs:* §13.9.5; §10.2 (tags 0575, 03T9); §8.5 (tag 01NX).

**13.9.7.** Prove that `h_{≤n}(C)` is the homotopy `n`-category (Kerodon, Cor. 4.7.9.14, tag 059M;
Prop. 4.7.9.15, tag 059N). For an ∞-category `C` and `n > 0`, `h_{≤n}(C)` is an `n`-category and the comparison map
`C → h_{≤n}(C)` exhibits it as a homotopy `n`-category of `C`. The route: `h_{≤n}(C)` is an ∞-category as the image
of the ∞-category `cosk°_n(C)` (§13.8.9) under a trivial Kan fibration; it is weakly `n`-coskeletal and minimal
in dimension `n` by §13.9.6, hence an `n`-category (§13.8.2); for the universal property, a map from `C` to an
`n`-category `D` factors through `cosk°_n(C)` because `D` is weakly `n`-coskeletal, and is constant on the
equivalence classes because `D` is minimal in dimension `n`.

*Needs:* §13.9.5, §13.9.6; §13.8.2, §13.8.9; §13.7.

**13.9.8.** Define the functor `h_{≤n}` and prove its properties (Kerodon, Notation 4.7.9.2, tag 0598;
Cor. 4.7.9.16, tag 059P). For every ∞-category `C` and every integer `n` a homotopy `n`-category
`F : C → h_{≤n}(C)` exists: it is §13.9.7 for `n > 0`, §13.9.2 for `n = 0` and the examples of §13.9.1 for
`n < 0`; `h_{≤n}` is a functor from ∞-categories to `n`-categories, left adjoint to the inclusion, with unit `F`.
Moreover: (1) `F` is bijective on `m`-simplices for `m < n`; (2) `F` factors uniquely as
`C → cosk°_n(C) → h_{≤n}(C)`, the first map being the inner fibration of §13.8.9; (3) the second map is a trivial
Kan fibration; (4) for `n ≥ −1`, `F` exhibits `h_{≤n}(C)` as a local `(n − 1)`-truncation of `C`, so `C` is locally
`(n − 1)`-truncated if and only if `F` is an equivalence of ∞-categories; (5) `F` is an isofibration. API:
`h_{≤1}(C) ≅ N(hC)`; `h_{≤n}` of an `n`-category is itself; `h_{≤n}` commutes with products (Kerodon,
Rem. 4.7.9.18, tag 059R); for a full subcategory `C₀ ⊆ C` and `n ≥ −1`, `h_{≤n}(C₀)` is the full subcategory of
`h_{≤n}(C)` spanned by the images of the objects of `C₀` (Kerodon, Rem. 4.7.9.19, tag 059S); `h_{≤n}` carries
equivalences of ∞-categories to equivalences, by (4) and two out of three; `h_{≤n}(X) = π_{≤n}(X)` for a Kan
complex `X`. The route: (1)–(3) from §13.9.5–§13.9.7 for `n > 0` and by inspection for `n ≤ 0`; (4) is §13.9.4;
(5) an inner fibration between ∞-categories which is bijective on vertices and edges for `n ≥ 2`, and for
`n ≤ 1` the map to the nerve of a category in which isomorphisms lift (§8.1, tag 056Z), is an isofibration.

*Needs:* §13.9.1, §13.9.2, §13.9.4, §13.9.7; §13.8.9; §8.1 (tags 01ES, 056Z).

**13.9.9.** Prove the lifting property of the comparison map (Kerodon, Cor. 4.7.9.17, tag 059Q). Let `C` be an
∞-category, `n` an integer and `A ⊆ B` simplicial sets. If `B` has dimension `≤ n + 1`, every lifting problem of
`A ⊆ B` against `C → h_{≤n}(C)` has a solution; if `B` has dimension `≤ n − 1` the solution is unique. The route:
§13.9.8 (1)–(3) and the lifting properties of `C → cosk°_n(C)` (§3.4).

*Needs:* §13.9.8; §3.4 (tag 053C).

**13.9.10.** Prove that `h_{≤n}` preserves pullbacks over an `n`-category (Kerodon, Prop. 4.7.9.20, tag 059T;
Cor. 4.7.9.21, tag 06RW). Let a pullback square of ∞-categories with vertices `C₀₁`, `C₀`, `C₁`, `C` be given.
(a) If `C` is an `n`-category, the square of the `h_{≤n}` is a pullback square. (b) If `C₁ → C` exhibits `C` as a
homotopy `n`-category of `C₁`, then `h_{≤n}(C₀₁) → h_{≤n}(C₀)` is an isomorphism. The route is Kerodon's: (a) for
`n > 0` from the description of §13.9.6, the weak coskeleton and relative isomorphism being compatible with
fiber products over an `n`-category; (b) from (a) applied to the square with `C₁` replaced by `h_{≤n}(C₁) = C`.

*Needs:* §13.9.6, §13.9.8.

**13.9.11.** Prove the characterization of truncated objects through the homotopy `n`-category (Kerodon,
Prop. 4.7.9.22, tag 05K2). Let `C` be an ∞-category, `n` an integer and `X` an object of `C`, with image `X` in
`h_{≤n}(C)`. Then `X` is `(n − 1)`-truncated if and only if the square with vertices `C_{/X}`, `(h_{≤n}C)_{/X}`, `C`,
`h_{≤n}(C)` is a categorical pullback square. The route: the vertical maps are right fibrations, hence
isofibrations (§11.5.6), so by §10.3 (tag 033P) the square is a categorical pullback if and only if
`C_{/X} → C ×_{h_{≤n}C} (h_{≤n}C)_{/X}` is an equivalence of ∞-categories; both sides are right fibrations over
`C`, so by the fiberwise criterion (§11.2.3 with §11.6.1) this holds if and only if for every object `Y` the
map of fibers `Hom^R_C(Y, X) → Hom^R_{h_{≤n}C}(Y, X)` is a homotopy equivalence; this map is an
`(n − 1)`-truncation of Kan complexes for `n ≥ 0` (§13.6.12 and §13.9.8 (4)), so it is a homotopy equivalence
exactly when `Hom_C(Y, X)` is `(n − 1)`-truncated; the cases `n < 0` are direct.

*Needs:* §13.9.8; §13.6.12; §10.3 (tag 033P); §11.2, §11.5, §11.6; §12.5 (tag 01L5); §3.7 (tag 055H).

**13.9.12.** Prove the comparison of slices (Kerodon, Cor. 4.7.9.23, tag 05K4). Let `C` be an ∞-category, `n`
an integer and `X` an `(n − 1)`-truncated object of `C`. Then the canonical map
`h_{≤n}(C_{/X}) → h_{≤n}(C)_{/X}` is an equivalence of ∞-categories; for a discrete object `X`,
`h(C_{/X}) → (hC)_{/X}` is an equivalence of categories (Kerodon, Ex. 4.7.9.24, tag 06RX). The route: by
§13.9.11 `C_{/X}` is equivalent to the pullback `C ×_{h_{≤n}C} (h_{≤n}C)_{/X}`; `h_{≤n}` carries equivalences to
equivalences (§13.9.8) and the pullback to `(h_{≤n}C)_{/X}` by §13.9.10 (b), the slice of an `n`-category being
an `n`-category (§13.7).

*Needs:* §13.9.8, §13.9.10, §13.9.11; §13.7.

**13.9.13.** Prove that an ∞-category is the limit of its tower of homotopy `n`-categories (Kerodon,
Rem. 4.7.0.1, tag 06QS). For an ∞-category `C` the functors `h_{≤n+1}(C) → h_{≤n}(C)`, `n ≥ 1`, induced by the
universal property, are isofibrations, the tower `⋯ → h_{≤3}(C) → h_{≤2}(C) → h_{≤1}(C) = N(hC)` is an isofibrant
diagram (§10.7.3), and the map `C → lim_n h_{≤n}(C)` is an isomorphism of simplicial sets. For a Kan complex `X`
the tower is the Postnikov tower of fundamental `n`-groupoids of §3.8. The route: `C → h_{≤n}(C)` is bijective
on simplices of dimension `< n` (§13.9.8 (1)), which gives the isomorphism in each dimension; the transition
maps are isofibrations by §13.9.8 (5) applied to `h_{≤n+1}(C)`, whose homotopy `n`-category is `h_{≤n}(C)`.

*Needs:* §13.9.8; §10.7.3; §3.8.

### Examples

- In Δ[1] the vertex `1` is final, that is `(−2)`-truncated, and the vertex `0` is `(−1)`-truncated and not
  final: truncatedness of an object is a condition on morphisms into it.
- `N(BG)` for a nontrivial group `G` is a 1-category, 2-coskeletal and locally 0-truncated; it is not locally
  `(−1)`-truncated and not 1-coskeletal. This pins the index shifts of §13.6 and §13.7.
- A Kan complex is a subterminal object of `𝒮` if and only if it is empty or contractible, and discrete if and
  only if `X → π₀(X)` is a homotopy equivalence; `{x} → S¹` is a monomorphism of simplicial sets and not a
  monomorphism of `𝒮` (§13.4, §13.5).
- For a morphism `f` of Kan complexes, being a monomorphism of simplicial sets and being a monomorphism of `𝒮`
  are unrelated conditions; and a morphism of an ∞-category with a left homotopy inverse need not be a
  monomorphism: for a pointed Kan complex `(X, x)` the inclusion `{x} → X` has a left inverse and is a
  monomorphism of `𝒮` only if the component of `x` is contractible (Kerodon, Warning 4.7.5.7, tag 04VF;
  Warning 4.7.5.8, tag 04VM).
- For an ∞-category `C`, both `N(hC)` and `cosk_2(C)` are local 0-truncations of `C`; they are equivalent and in
  general not isomorphic as simplicial sets (Kerodon, Warning 4.7.6.21, tag 06RQ).
- The differential graded nerve of a differential graded category whose morphism complexes vanish in degrees
  `≥ n` (homological grading) is an `n`-category (Kerodon, Exercise 4.7.7.7, tag 057K); for Tau Ceti's cochain
  grading the condition is vanishing in degrees `≤ −n`.
- For a (2,1)-category `𝒞`, the Duskin nerve (§8.0) is a 2-category in the sense of §13.7, and conversely every
  2-category in the sense of §13.7 is isomorphic to such a nerve, so the two meanings of the word agree; every
  object of the Duskin nerve is 1-truncated, and an object `X` is 0-truncated if and only if every groupoid
  `Hom_𝒞(C, X)` has only identity automorphisms (Kerodon, Ex. 4.7.1.5, tag 02HD; Ex. 4.7.7.5, tag 057H;
  Warning 4.7.7.6, tag 057J).
- The homotopy 0-category of the nerve of a category is the nerve of the partially ordered set of its
  objects up to mutual existence of morphisms; for the nerve of a group it is Δ[0].

### Dependencies

Tau Ceti supplies terminal, initial and zero vertices (`SSet.IsTerminalVertex`, `SSet.IsInitialVertex`,
`SSet.IsZeroVertex`), the morphism spaces and their pinched variants with the comparison theorems, the
postcomposition span, full subcategories, slices and coslices, `SSet.spaces` and the differential graded nerve
with its mapping spaces. Mathlib supplies coskeleta, the homotopy category with `CategoryTheory.nerveAdjunction`
and strict Segal simplicial sets. From this Part the layer uses Layer 1 (§1.0: the homotopy coherent nerve;
§1.1: 𝒮 and `hKan`), Layer 3 (connectivity, coskeleta, weak coskeleta, `n`-groupoids, fundamental `n`-groupoids,
truncated Kan complexes and truncated morphisms), Layers 6–8 (fibrations, slices, isofibrations, the
isomorphism extension property), Layer 10 (equivalences, minimal ∞-categories, categorical pullback squares,
isofibrant towers), Layer 11 (the fiberwise criterion; left and right fibrations are isofibrations) and Layer
12 (morphism spaces, oriented fiber products, the comparison with homotopy coherent nerves, composition). It
cites ModelCategoryTheory only through these layers.

## Layer 14: Full, faithful and essentially surjective functors

This layer formulates and proves the ∞-categorical form of the statement that a functor is an equivalence
exactly when it is essentially surjective, full and faithful (source: Kerodon §4.8). A functor of ∞-categories
`F : C → D` is graded by a hierarchy of conditions: `F` is `0`-full when it is essentially surjective, `1`-full
when it is full, and `n`-full for `n ≥ 2` when it is injective on `π_{n−2}` and surjective on `π_{n−1}` of all
morphism spaces. `F` is `n`-faithful when it is `m`-full for all `m > n`, and categorically `n`-connective when
it is `m`-full for all `m ≤ n`. The main theorem (§14.4) says that `F` is an equivalence if and only if it is
`n`-full for all `n`; for an isofibration, `n`-fullness is the solvability of all lifting problems against
`∂Δ[n] ⊆ Δ[n]`. The sections then treat categorically connective functors (§14.5), `n`-categorical inner
fibrations and relative homotopy `n`-categories (§14.6), the factorization of a functor as a categorically
`n`-connective functor followed by an `n`-faithful one (§14.7), and categorically connective morphisms of
arbitrary simplicial sets (§14.8).

Section 14.9 compares ∞-categories with simplicial categories: for an ∞-category `S` the morphism spaces of
`Path[S]` are those of `S`, the counit `Path[N^hc(C)] → C` is a weak equivalence for locally Kan `C`, a
morphism of simplicial sets is a categorical equivalence exactly when `Path` carries it to a weak equivalence of
simplicial categories, and `Path ⊣ N^hc` is a Quillen equivalence between the Joyal model structure and the
Dwyer–Kan model structure on simplicial categories.

The layer rests on the morphism spaces `Hom_C(X, Y)` and their pinched variants (Part
InfinityCategoryFoundations Layer 12), on truncated and connective morphisms of Kan complexes (Layer 3), on
categorical pullback squares and isofibrations (Layers 8 and 10), on locally truncated ∞-categories,
`n`-categories and homotopy `n`-categories (Layer 13), and on the Joyal model structure (Layer 9).

### 14.0 Prerequisites

The layer takes no prerequisite of its own from Kerodon chapters 1–2. The simplicial path category `Path[S]`,
the homotopy coherent nerve `N^hc`, the adjunction `Path ⊣ N^hc`, the description of the simplices of `Path[S]`,
the path categories of horns and boundaries and the comparison of homotopy categories are those of Part
InfinityCategoryFoundations §1.0 (tags 00L2, 00KS, 00L4, 00LA, 00LR, 00M7, 00M4, 00M3); they are used in §14.4
and §14.9.

### 14.1 Essentially surjective functors

Throughout, a functor of ∞-categories is a morphism `F : C ⟶ D` of `SSet.{u}` with `C.Quasicategory` and
`D.Quasicategory`; an isomorphism of `C` is an edge satisfying Tau Ceti's `SSet.Edge.IsEquivalence`.

**14.1.1.** Define essentially surjective functors (Kerodon, Def. 4.8.1.1, tag 01JQ). A functor of ∞-categories
`F : C → D` is essentially surjective if for every object `d` of `D` there is an object `c` of `C` and an
isomorphism `F(c) → d` in `D`. API:
- `F` is essentially surjective if and only if `SSet.mapHomotopyCategory F` is essentially surjective in
  Mathlib's sense `Functor.EssSurj` (Remark 4.8.1.3, tag 01JS), if and only if the map of cores `C^≃ → D^≃` is
  (Remark 4.8.1.5, tag 01JT);
- for a functor of categories `F₀`, the nerve of `F₀` is essentially surjective if and only if `F₀` is
  (Example 4.8.1.2, tag 01JU); a morphism of Kan complexes is essentially surjective if and only if it is
  surjective on `π₀` (Example 4.8.1.4, tag 01JV);
- a functor surjective on objects is essentially surjective, and an essentially surjective isofibration is
  surjective on objects (Remark 4.8.1.6, tag 06S0; the second half is Tau Ceti's
  `SSet.CategoricalFibration.surjective_app_zero_of_essSurj`);
- composites of essentially surjective functors are essentially surjective; if `G ∘ F` is essentially
  surjective so is `G`; if `G ∘ F` is essentially surjective and `G` is an equivalence then `F` is essentially
  surjective (Remark 4.8.1.7, tag 01JW);
- isomorphic functors (as objects of `Fun(C, D)`) are essentially surjective together (Remark 4.8.1.8,
  tag 06S1).

*Needs:* Tau Ceti `SSet.Edge.IsEquivalence`, `SSet.core`; Mathlib `SSet.mapHomotopyCategory`.

**14.1.2.** Prove that essential surjectivity is stable under categorical pullback (Kerodon, Remark 4.8.1.9,
tag 0573). Given a categorical pullback square of ∞-categories with vertical functors `F′ : C′ → D′` and
`F : C → D` and horizontal functors `C′ → C`, `D′ → D`: if `F` is essentially surjective then `F′` is. The
route: the square of cores is a homotopy pullback square of Kan complexes, and surjectivity on `π₀` (that is,
`0`-connectivity) is stable under homotopy pullback.

*Needs:* §14.1.1; Part InfinityCategoryFoundations §10.3 (tag 033C); §3.1 (tag 051E).

**14.1.3.** Prove the fiberwise criterion (Kerodon, Remark 4.8.1.10, tag 01PE). Let `F : C → D` be a functor of
∞-categories over a functor `F̄ : C̄ → D̄`, through an inner fibration `U : C → C̄` and an isofibration
`V : D → D̄` with `V ∘ F = F̄ ∘ U`. If `F̄` is essentially surjective and for every object `c̄` of `C̄` the
functor of fibers `C_{c̄} → D_{F̄(c̄)}` is essentially surjective, then `F` is essentially surjective. The route:
lift an isomorphism `F̄(c̄) → V(d)` to an isomorphism of `D` ending at `d`, then use the fiber.

*Needs:* §14.1.1; Part InfinityCategoryFoundations §8.1 (tag 01ES).

**14.1.4.** Define the essential image (Kerodon, Def. 4.8.1.11, tag 06S2). The essential image of a functor of
∞-categories `F : C → D` is the full subcategory of `D` (Tau Ceti's `SSet.fullEnhancedSubcategory`) spanned by
the objects isomorphic to `F(c)` for some object `c` of `C`. API: it is replete, `F` factors through it by an
essentially surjective functor, and it is the only full subcategory with these properties (Remark 4.8.1.12,
tag 01JR); `F` is essentially surjective if and only if its essential image is `D` (Remark 4.8.1.13,
tag 06S3).

*Needs:* §14.1.1; Tau Ceti `SSet.fullEnhancedSubcategory`; Part InfinityCategoryFoundations §8.1 (tag 01EX).

### 14.2 Full functors

For a functor of ∞-categories `F : C → D` and objects `X, Y` of `C`, write
`F_{X,Y} : Hom_C(X, Y) → Hom_D(F X, F Y)` for the induced morphism of Kan complexes (`SSet.mappingSpace.map`).

**14.2.1.** Define full functors (Kerodon, Def. 4.8.2.1, tag 059V). `F` is full if every `F_{X,Y}` is surjective
on `π₀`. API:
- `F` is full if and only if `SSet.mapHomotopyCategory F` is `Functor.Full` (Remark 4.8.2.3, tag 059Z); the
  nerve of a functor of categories is full if and only if the functor is (Example 4.8.2.2, tag 059Y);
- if every `F_{X,Y}` is surjective on vertices then `F` is full, and conversely when `F` is an inner fibration
  (Remark 4.8.2.4, tag 06S4);
- if `G ∘ F` is full and `F` is essentially surjective then `G` is full (Remark 4.8.2.5, tag 05A0);
- a morphism of Kan complexes `f : X → Y` is full if and only if `π₀(f)` is injective and `π₁(f)` is
  surjective at every base point (Exercise 4.8.2.6, tag 05A1).

*Needs:* Tau Ceti `SSet.mappingSpace`, `SSet.mappingSpace.map`; Part InfinityCategoryFoundations §12.1
(tags 01J5, 01P8).

**14.2.2.** Define `n`-full functors for natural numbers `n` (Kerodon, Def. 4.8.2.7, tag 05A5; the preliminary
form for isofibrations is Def. 4.8.0.4, tag 057B, compared in §14.4.1). `F` is `0`-full if it is essentially
surjective; `1`-full if it is full; and for `n ≥ 2`, `n`-full if for every morphism `u : X → Y` of `C` the map
`π_m(Hom_C(X, Y), u) → π_m(Hom_D(F X, F Y), F u)` is injective for `m = n − 2` and surjective for `m = n − 1`.
API:
- for `n ≥ 2` the condition at `u` depends only on the isomorphism class of `u` in `Fun(Δ[1], C)` (Remark
  4.8.2.19, tag 05AE);
- the nerve of a functor of categories `F₀` is `0`-full, `1`-full, `2`-full exactly when `F₀` is essentially
  surjective, full, faithful, and is `n`-full for all `n ≥ 3` (Example 4.8.2.8, tag 06S5);
- `F` is `n`-full if and only if `Fᵒᵖ` is (Remark 4.8.2.9, tag 05A9);
- a product of `n`-full functors is `n`-full, with converse when all sources are nonempty (Remark 4.8.2.10,
  tag 06S6); a coproduct is `n`-full if and only if each summand is (Remark 4.8.2.11, tag 06S7); a filtered
  colimit, in the arrow category of `SSet`, of `n`-full functors of ∞-categories is `n`-full (Remark 4.8.2.12,
  tag 06S8);
- identities are `n`-full (Example 4.8.2.13, tag 06S9) and composites of `n`-full functors are `n`-full
  (Remark 4.8.2.14, tag 05AA);
- if `G` is an equivalence of ∞-categories, `F` is `n`-full if and only if `G ∘ F` is (Remark 4.8.2.15,
  tag 05AB); if `F` is an equivalence, `G` is `n`-full if and only if `G ∘ F` is (Remark 4.8.2.18, tag 05AD);
  equivalences are `n`-full for all `n` (Example 4.8.2.16, tag 06SA);
- isomorphic functors are `n`-full together (Remark 4.8.2.17, tag 05AC), by factoring both through
  `Isom(D)` (Tau Ceti's `SSet.isom`).

*Needs:* §14.1.1, §14.2.1; Tau Ceti `SSet.KanComplex.π`, `SSet.isom`, `SSet.isom.rlp_evalAt`; Part
InfinityCategoryFoundations §12.1 (tag 06QP).

**14.2.3.** Prove the description for Kan complexes (Kerodon, Prop. 4.8.2.20, tag 05AF). A morphism of Kan
complexes `f : X → Y` is `0`-full if and only if `π₀(f)` is surjective, and for `n ≥ 1` it is `n`-full if and
only if for every vertex `x` the map `π_m(X, x) → π_m(Y, f x)` is injective for `m = n − 1` and surjective for
`m = n`. If `f` is a Kan fibration this says: every fiber is nonempty (`n = 0`); `π_{n−1}(X_{f x}, x)` is a
single element for every `x` (`n ≥ 1`) (Remark 4.8.2.21, tag 05AG). The route: by tag 05AE reduce to
`u = id_x` and use `π_{m−1}(Hom_X(x, x), id_x) ≅ π_m(X, x)`; the fibration form is the long exact sequence.

*Needs:* §14.2.2; ModelCategoryTheory, Part KanQuillen §3.1.5 with Tau Ceti `HomotopySequence`; §1.2 (tag 050Z).

**14.2.4.** Prove that for `n ≥ 1` a functor `F` is `n`-full if and only if every `F_{X,Y}` is an
`(n − 1)`-full morphism of Kan complexes (Kerodon, Cor. 4.8.2.22, tag 05AH; Remark 4.8.2.23, tag 05AJ). The
route: §14.2.3 applied to `F_{X,Y}`.

*Needs:* §14.2.3.

**14.2.5.** Prove that an inner fibration of ∞-categories `F : C → D` is `n`-full, `n ≥ 2`, if and only if for
every morphism `u : X → Y` of `C` the set `π_{n−2}(Hom_C(X, Y)_{F u}, u)` has one element, where
`Hom_C(X, Y)_{F u}` is the fiber of `F_{X,Y}` over `F u` (Kerodon, Cor. 4.8.2.24, tag 05AL). The route:
`F_{X,Y}` is a Kan fibration (tag 01P8); apply §14.2.4 and tag 05AG.

*Needs:* §14.2.3, §14.2.4; Part InfinityCategoryFoundations §12.1 (tag 01P8).

**14.2.6.** Prove the base change criterion (Kerodon, Prop. 4.8.2.25, tag 05AN). For an inner fibration of
∞-categories `F : C → D` and `n ≥ 1` the following are equivalent: `F` is `n`-full; every pullback
`D′ ×_D C → D′` along a functor of ∞-categories `D′ → D` is `n`-full; every pullback `Δ[1] ×_D C → Δ[1]` along
an edge of `D` is `n`-full. The route: §14.2.5 for `n ≥ 2` and tag 06S4 for `n = 1`, since the fibers of the
maps of morphism spaces do not change under base change.

*Needs:* §14.2.1, §14.2.5.

**14.2.7.** Prove the relative form (Kerodon, Cor. 4.8.2.26, tag 05J2). Let `F : C → D` be a functor of
∞-categories over `E`, with `C → E` and `D → E` inner fibrations, and let `n ≥ 1`. Then `F` is `n`-full if and
only if for every edge `u : Δ[1] → E` the functor `Δ[1] ×_E C → Δ[1] ×_E D` is `n`-full. The route: factor `F`
as inner anodyne followed by inner fibration (small object argument) and apply §14.2.6.

*Needs:* §14.2.6; Part InfinityCategoryFoundations §5.3 (tag 01BP).

**14.2.8.** Prove stability under categorical pullback (Kerodon, Cor. 4.8.2.27, tag 05AP). In a categorical
pullback square of ∞-categories with vertical functors `F′ : C′ → D′`, `F : C → D` and lower horizontal functor
`G : D′ → D`, if `F` is `n`-full (`n ≥ 0`) then `F′` is `n`-full; the converse holds if `G` is full and
essentially surjective. The route: `n = 0` is §14.1.2; for `n ≥ 1` replace `F` and `G` by isofibrations, reduce
to a strict pullback by tag 05AD, and apply §14.2.6.

*Needs:* §14.1.2, §14.2.6; Part InfinityCategoryFoundations §10.3 (tags 02VM, 033P).

**14.2.9.** Prove left cancellation (Kerodon, Prop. 4.8.2.28, tag 05AS). For functors of ∞-categories
`F : C → D`, `G : D → E` and `n ≥ 1`: if `G ∘ F` is `n`-full and `G` is `(n + 1)`-full then `F` is `n`-full.
The route: Kerodon's; for `n ≥ 2` reduce to inner fibrations over `E = Δ[m]` by §14.2.6 and use the long exact
sequence of the fibers of the morphism spaces.

*Needs:* §14.2.5, §14.2.6.

**14.2.10.** Prove that if `G` is full and conservative and `G ∘ F` is essentially surjective then `F` is
essentially surjective (Kerodon, Exercise 4.8.2.29, tag 05AT).

*Needs:* §14.1.1, §14.2.1; Part InfinityCategoryFoundations §8.2 (tag 019G).

**14.2.11.** Prove right cancellation (Kerodon, Prop. 4.8.2.30, tag 05AU; Remark 4.8.2.31, tag 05AV). For
`n ≥ 2`: if `G ∘ F` is `n`-full and `F` is essentially surjective, full and `(n − 1)`-full, then `G` is
`n`-full. For `n = 0`: if `G ∘ F` is `0`-full then `G` is. For `n = 1`: if `G ∘ F` is `1`-full and `F` is
`0`-full then `G` is `1`-full. The route: Kerodon's, through §14.2.5 and §14.2.6.

*Needs:* §14.1.1, §14.2.1, §14.2.5, §14.2.6.

### 14.3 Faithful functors

**14.3.1.** Define fully faithful functors (Kerodon, Def. 4.8.3.1, tag 01JH; HTT, Def. 1.2.10.1, p. 43). `F` is
fully faithful if every `F_{X,Y}` is a homotopy equivalence of Kan complexes. This is Tau Ceti's
`SSet.IsFullyFaithful` (stated with right-pinched morphism spaces, for arbitrary maps of simplicial sets); the
agreement for ∞-categories is `SSet.isFullyFaithful_iff_weakEquivalence_mappingSpace_map`. API:
- the inclusion of a full subcategory is fully faithful, and induces isomorphisms of morphism spaces (Example
  4.8.3.2, tag 01JJ; `SSet.IsFullyFaithful.fullEnhancedSubcategory_ι`);
- the nerve of a functor of categories `F₀` is fully faithful if and only if `F₀` is (Example 4.8.3.3,
  tag 01JK; one direction is `SSet.IsFullyFaithful.nerveMap`);
- if `F` is fully faithful then `SSet.mapHomotopyCategory F` is fully faithful (Remark 4.8.3.4, tag 01JL;
  `SSet.IsFullyFaithful.faithful_mapHomotopyCategory`, `SSet.IsFullyFaithful.full_mapHomotopyCategory`).

*Needs:* Tau Ceti `SSet.IsFullyFaithful` and the declarations named above.

**14.3.2.** Prove that a fully faithful functor of ∞-categories is conservative (Kerodon, Prop. 4.8.3.5,
tag 01JN). Supplied by Tau Ceti's `SSet.Edge.isEquivalence_map_iff_of_isFullyFaithful`.

*Needs:* §14.3.1.

**14.3.3.** Prove the criterion for homotopy fiber products (Kerodon, Remark 4.8.3.6, tag 046S). For a
commutative square of ∞-categories with corner `C₀₁` over `C₀ → C ← C₁`, the induced functor
`C₀₁ → C₀ ×^h_C C₁` is fully faithful if and only if for all objects `X₀₁, Y₀₁` of `C₀₁` the square of morphism
spaces `Hom_{C₀₁}(X₀₁, Y₀₁)`, `Hom_{C₀}(X₀, Y₀)`, `Hom_{C₁}(X₁, Y₁)`, `Hom_C(X, Y)` is a homotopy pullback
square of Kan complexes.

*Needs:* §14.3.1; Part InfinityCategoryFoundations §12.1 (tag 046R); §10.3 (tag 032Z); §2.1 (tag 032E).

**14.3.4.** Prove that for an inner fibration of ∞-categories `U : E → C` and a functor of ∞-categories
`F : C′ → C` the inclusion `C′ ×_C E → C′ ×^h_C E` is fully faithful (Kerodon, Prop. 4.8.3.7, tag 05P5). The
route: §14.3.3 with tag 01P8.

*Needs:* §14.3.3; Part InfinityCategoryFoundations §12.1 (tag 01P8); §2.1 (tag 010U).

**14.3.5.** Define faithful functors (Kerodon, Def. 4.8.3.8, tag 059W). `F` is faithful if every `F_{X,Y}` is a
homotopy equivalence of `Hom_C(X, Y)` onto a summand (a union of connected components) of `Hom_D(F X, F Y)`.
API: `F` is fully faithful if and only if it is full and faithful (Remark 4.8.3.9, tag 059X); the nerve of a
functor of categories `F₀` is faithful if and only if `F₀` is (Example 4.8.3.10, tag 06SB); if `F` is faithful
then `SSet.mapHomotopyCategory F` is `Functor.Faithful` (Warning 4.8.3.11, tag 06SC).

*Needs:* §14.2.1, §14.3.1.

**14.3.6.** Define `n`-faithful functors for integers `n` (Kerodon, Def. 4.8.3.12, tag 05AX; Variant 4.8.3.15,
tag 06SD). For `n ≥ 0`, `F` is `n`-faithful if every `F_{X,Y}` is an `(n − 2)`-truncated morphism of Kan
complexes; for `n < 0`, `F` is `n`-faithful if it is fully faithful and essentially surjective. API:
- `F` is `n`-faithful if and only if it is `m`-full for every natural number `m > n` (Remark 4.8.3.16,
  tag 06SE);
- `1`-faithful is faithful and `0`-faithful is fully faithful (Example 4.8.3.13, tag 05AY); `C → Δ[0]` is
  `n`-faithful, `n ≥ 0`, if and only if `C` is locally `(n − 2)`-truncated (Example 4.8.3.14, tag 05AZ);
- a morphism of Kan complexes is `n`-faithful if and only if it is `(n − 1)`-truncated (Example 4.8.3.17,
  tag 06SF);
- symmetry under opposites (Remark 4.8.3.18, tag 05B1); `m`-faithful implies `n`-faithful for `m ≤ n` (Remark
  4.8.3.19, tag 05B2); for `n ≥ 0`, `(n − 1)`-faithful if and only if `n`-faithful and `n`-full (Remark
  4.8.3.20, tag 06SG);
- invariance under composition with equivalences on either side (Remark 4.8.3.21, tag 05B6) and under
  isomorphism of functors (Remark 4.8.3.22, tag 05B7);
- products, with converse for nonempty sources (Remark 4.8.3.23, tag 06SH); coproducts (Remark 4.8.3.24,
  tag 06SJ); filtered colimits in the arrow category (Remark 4.8.3.25, tag 06SK).

*Needs:* §14.2.2, §14.2.3, §14.3.1; Part InfinityCategoryFoundations §3.9 (tags 055Z, 0560, 0561); §13.6
(tag 0584).

**14.3.7.** Prove transitivity (Kerodon, Remark 4.8.3.26, tag 05B3). For functors of ∞-categories `F : C → D`,
`G : D → E` and an integer `n`: (a) if `F` and `G` are `n`-faithful so is `G ∘ F`; (b) if `G ∘ F` is
`n`-faithful and `G` is `(n + 1)`-faithful then `F` is `n`-faithful; (c) if `G ∘ F` is `n`-faithful and `F` is
`(n − 1)`-faithful, full and essentially surjective then `G` is `n`-faithful. The route: (a) tag 05AA; (b)
§14.2.9, with §14.2.10 and §14.3.2 for `n < 0`; (c) §14.2.11. Consequences, each an API statement:
- if `F`, `G` are fully faithful so is `G ∘ F`; if `G ∘ F` is fully faithful and `G` is faithful then `F` is
  fully faithful; if `G ∘ F` is fully faithful and `F` is an equivalence then `G` is fully faithful (Example
  4.8.3.27, tag 06SL; compare `SSet.IsFullyFaithful.comp`, `SSet.IsFullyFaithful.of_comp`);
- the three statements relating `n`-faithfulness of `F` to local truncatedness of `C` and `D` (Example
  4.8.3.28, tag 06SM);
- if `G` is `n`-faithful, then `F` is `n`-faithful if and only if `G ∘ F` is (Remark 4.8.3.29, tag 05B4); if
  `D` is locally `(n − 2)`-truncated, `n ≥ 0`, then `F` is `n`-faithful if and only if `C` is locally
  `(n − 2)`-truncated (Example 4.8.3.30, tag 05B5).

*Needs:* §14.2.9–§14.2.11, §14.3.2, §14.3.6.

**14.3.8.** Prove stability under pullback (Kerodon, Remark 4.8.3.31, tag 05BC; Variant 4.8.3.32, tag 06SN).
(a) In a categorical pullback square of ∞-categories with vertical functors `F′`, `F`, if `F` is `n`-faithful
(any integer `n`) then `F′` is. (b) In a strict pullback square of ∞-categories in which `F : C → D` or
`G : D′ → D` is an inner fibration, the squares of morphism spaces are pullback squares in which one pair of
parallel maps consists of Kan fibrations, hence homotopy pullback squares; so if `F` is `n`-faithful for some
`n ≥ 0` then `F′` is. The route: (a) §14.2.8; (b) stability of truncated morphisms under homotopy pullback.

*Needs:* §14.2.8, §14.3.6; Part InfinityCategoryFoundations §3.9 (tag 0569); §2.1 (tag 010U).

**14.3.9.** Prove the diagonal criterion (Kerodon, Remark 4.8.3.33, tag 05B9; Variant 4.8.3.35, tag 05BB). For
`n > 0`: an inner fibration of ∞-categories `F : C → D` is `n`-faithful if and only if the diagonal
`C → C ×_D C` is `(n − 1)`-faithful; an arbitrary functor of ∞-categories `F` is `n`-faithful if and only if
`C → C ×^h_D C` is `(n − 1)`-faithful. The route: the diagonal criterion for truncated Kan fibrations, then
reduction to isofibrations.

*Needs:* §14.3.6; Part InfinityCategoryFoundations §3.9 (tag 056H); §10.3 (tags 02VM, 033L, 033T).

**14.3.10.** Prove the base change criterion (Kerodon, Prop. 4.8.3.36, tag 05BD). For an inner fibration of
∞-categories `F : C → D` and `n > 0` the following are equivalent: (1) `F` is `n`-faithful; (2) every pullback
of `F` along a functor of ∞-categories is `n`-faithful; (3) for every pullback `C′ → D′` with `D′` locally
`(n − 2)`-truncated, `C′` is locally `(n − 2)`-truncated; (4) for every edge `Δ[1] → D` the ∞-category
`Δ[1] ×_D C` is locally `(n − 2)`-truncated. The equivalence of (1) and (2) also holds for `n = 0`. The route:
§14.2.6 with tag 05B5.

*Needs:* §14.2.6, §14.3.7.

**14.3.11.** Prove the relative form (Kerodon, Variant 4.8.3.38, tag 05J3). For a functor `F : C → D` of
∞-categories over `E` with `C → E`, `D → E` inner fibrations and `n ≥ 0`: `F` is `n`-faithful if and only if
for every edge `u` of `E` the functor `Δ[1] ×_E C → Δ[1] ×_E D` is `n`-faithful. The route: §14.2.7.

*Needs:* §14.2.7, §14.3.6.

**14.3.12.** Prove the statement on fibers (Kerodon, Cor. 4.8.3.39, tag 06SP). In a commutative square of
∞-categories with `F : C → D` over `F̄ : C̄ → D̄` through inner fibrations `U : C → C̄`, `V : D → D̄`, if `F`
and `F̄` are `n`-faithful for some `n ≥ 0`, then for every object `X` of `C̄` the functor of fibers
`C_X → D_{F̄(X)}` is `n`-faithful. The route: factor `F` through `C̄ ×_{D̄} D`, apply §14.3.8(b), tag 05B4 and
§14.3.11.

*Needs:* §14.3.7, §14.3.8, §14.3.11.

### 14.4 Detecting equivalences of ∞-categories

**14.4.1.** Prove the lifting criterion (Kerodon, Prop. 4.8.4.5, tag 05AR). An inner fibration of ∞-categories
`F : C → D` is `n`-full, `n ≥ 1`, if and only if every lifting problem of `∂Δ[n] ⊆ Δ[n]` against `F` has a
solution; if `F` is an isofibration this also holds for `n = 0`. The route: `n = 0, 1` are tags 06S0 and 06S4;
for `n ≥ 2` reduce by §14.2.6 to `D = Δ[m]`, use §14.2.5, and conclude with the characterization of locally
truncated ∞-categories by boundary fillers.

*Needs:* §14.1.1, §14.2.1, §14.2.5, §14.2.6; Part InfinityCategoryFoundations §13.6 (tag 0590).

**14.4.2.** Prove the main theorem (Kerodon, Thm 4.8.4.1, tag 01JX). For a functor of ∞-categories `F : C → D`
the following are equivalent: (1) `F` is an equivalence of ∞-categories; (2) `F` is essentially surjective and
fully faithful; (3) `F` is essentially surjective, full and faithful; (4) `F` is `n`-full for every `n ≥ 0`.
The route: (2), (3), (4) are equivalent by tags 059X and 06SE; (1) implies (4) by tag 06SA; for (4) implies (1)
factor `F` as an equivalence followed by an isofibration `F̄` (tag 02VM); `F̄` is `n`-full for all `n`, hence by
§14.4.1 has the right lifting property against all `∂Δ[n] ⊆ Δ[n]`, so it is a trivial Kan fibration. The
implication (1) ⇒ (2) is Tau Ceti's `SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` and
`SSet.QCat.IsCategoricalEquivalence.exists_isEquivalence`.

*Needs:* §14.4.1, §14.3.5, §14.3.6; Part InfinityCategoryFoundations §9.1 (tag 01DY); §10.3 (tag 02VM); §9.4
(tag 01EG).

**14.4.3.** Prove that `F` is fully faithful if and only if it induces an equivalence of `C` onto its essential
image (Kerodon, Cor. 4.8.4.4, tag 01K0).

*Needs:* §14.1.4, §14.4.2.

**14.4.4.** Prove that `F` is an equivalence of ∞-categories if and only if
`Fun(Δ[1], C)^≃ → Fun(Δ[1], D)^≃` is a homotopy equivalence of Kan complexes (Kerodon, Thm 4.8.4.6,
tag 01HG). The route: the map of cores is a retract of this map, giving essential surjectivity; full
faithfulness follows by comparing the fibers of the Kan fibrations to `Fun(∂Δ[1], −)^≃`.

*Needs:* §14.4.2; Part InfinityCategoryFoundations §10.1 (tag 032X); §1.2 (tag 00XE), §1.3 (tag 00ZN).

**14.4.5.** Prove that a commutative square of ∞-categories is a categorical pullback square if and only if
the induced square of Kan complexes `Fun(Δ[1], −)^≃` is a homotopy pullback square (Kerodon, Cor. 4.8.4.7,
tag 034V). The route: §14.4.4 applied to the map to the homotopy fiber product.

*Needs:* §14.4.4; Part InfinityCategoryFoundations §10.3 (tags 0335, 0333, 0334); §2.1 (tag 032E).

**14.4.6.** Define weak equivalences of simplicial categories (Kerodon, Def. 4.8.4.8, tag 01Q0; HTT, Def.
1.1.4.4, p. 19). A simplicial functor `F : C → D` is weakly fully faithful if every map of mapping simplicial
sets is a weak homotopy equivalence, weakly essentially surjective if the functor of homotopy categories is
essentially surjective, and a weak equivalence if both hold. The last notion is Tau Ceti's
`CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`, whose two fields are the first two notions. API:
identities, composition and two out of three (`IsDwyerKanEquivalence.id`, `.comp`, `.of_comp` and the remaining
case); closure under finite products.

*Needs:* Tau Ceti `CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`, `TauCeti.SimplicialHomotopyCategory`.

**14.4.7.** Prove the comparison for homotopy coherent nerves (Kerodon, Cor. 4.8.4.9, tag 01Q1). For a
simplicial functor `F : C → D` of locally Kan simplicial categories: `N^hc(F)` is fully faithful if and only if
`F` is weakly fully faithful; `N^hc(F)` is essentially surjective if and only if `F` is weakly essentially
surjective; `N^hc(F)` is an equivalence of ∞-categories if and only if `F` is a weak equivalence. The route:
the natural homotopy equivalences `Hom_C(X, Y) → Hom_{N^hc(C)}(X, Y)`, §1.0 (tag 00M4), and §14.4.2. In
particular, for the simplicial categories of Kan complexes and of topological spaces, the map
`𝒮 = N^hc(Kan) → N^hc(Top_•)` induced by geometric realization is fully faithful (Kerodon, Rem. 3.6.5.5,
tag 014B; Rem. 3.1.6.8, tag 01Z4), by §4.5.

*Needs:* §14.4.2, §14.4.6; Part InfinityCategoryFoundations §1.0 (tag 00M4), §4.5 (tag 0149), §12.7 (tags 01LE,
01LF).

**14.4.8.** Prove that `F : C → D` exhibits `D` as a local `n`-truncation of `C` if and only if `F` is
essentially surjective and every `F_{X,Y}` exhibits `Hom_D(F X, F Y)` as an `n`-truncation of `Hom_C(X, Y)`
(Kerodon, Prop. 4.8.4.10, tag 058M).

*Needs:* §14.4.2; Part InfinityCategoryFoundations §13.6 (tags 058C, 058G, 06RT).

**14.4.9.** Prove that `F` is faithful if and only if `SSet.mapHomotopyCategory F` is faithful and the square
with corners `C`, `N(hC)`, `D`, `N(hD)` is a categorical pullback square (Kerodon, Prop. 4.8.4.11, tag 05A2).
API: the second condition is equivalent to `C → N(hC) ×_{N(hD)} D` being an equivalence, and to each map
`Hom_C(X, Y) → π₀(Hom_C(X, Y)) ×_{π₀(Hom_D(F X, F Y))} Hom_D(F X, F Y)` being a homotopy equivalence (Remark
4.8.4.12, tag 05A4).

*Needs:* §14.3.5, §14.4.2; Part InfinityCategoryFoundations §8.1 (tag 056Z); §10.3 (tag 033P).

**14.4.10.** Prove the lifting characterization of `n`-faithful inner fibrations (Kerodon, Prop. 4.8.4.13,
tag 05BF). For an inner fibration of ∞-categories `F : C → D` and `n ≥ 0` the following are equivalent: `F` is
`n`-faithful; `F` has the right lifting property against `∂Δ[m] ⊆ Δ[m]` for all `m > n`; `F` has the right
lifting property against every inclusion `A ⊆ B` with `A` containing the `n`-skeleton of `B`.

*Needs:* §14.3.6, §14.4.1.

**14.4.11.** Prove exponentiation (Kerodon, Cor. 4.8.4.14, tag 05BG; Cor. 4.8.4.15, tag 04Q6). If `F : C → D`
is `n`-faithful and `A ⊆ B` are simplicial sets, then `Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is
`n`-faithful, and is an equivalence of ∞-categories if `A` contains the `n`-skeleton of `B`. In particular
`Fun(B, C) → Fun(B, D)` is `n`-faithful, and fully faithful if `F` is.

*Needs:* §14.4.2, §14.4.10; Part InfinityCategoryFoundations §10.3 (tag 03PM).

**14.4.12.** Prove that if `F : C → D` is `n`-faithful, `n ≥ 0`, then for every diagram `B → D` the ∞-category
`Fun_{/D}(B, C)` is locally `(n − 2)`-truncated (Kerodon, Cor. 4.8.4.16, tag 05BK; HTT, Cor. 2.3.4.20, p. 114,
is the case `D = Δ[0]`).

*Needs:* §14.3.10, §14.4.11.

**14.4.13.** Prove that if `G : C → D` is `n`-faithful and `F : K → C` is a diagram, then
`C_{/F} → D_{/(G ∘ F)}` and `C_{F/} → D_{(G ∘ F)/}` are `n`-faithful (Kerodon, Cor. 4.8.4.17, tag 02C8).

*Needs:* §14.4.2, §14.4.10; Part InfinityCategoryFoundations §12.4 (tag 02GL); §7.6.

### 14.5 Categorically connective functors

**14.5.1.** Define categorically `n`-connective functors (Kerodon, Def. 4.8.5.1, tag 05BZ). A functor
`F : C → D` of ∞-categories is categorically `n`-connective, `n` an integer, if it is `m`-full for every
`0 ≤ m ≤ n` (§14.2). API: for `n < 0` every functor is; for `n = 0` it means essentially surjective, for `n = 1`
full and essentially surjective (Kerodon, Ex. 4.8.5.2, tag 05C0); a morphism of Kan complexes is categorically
`n`-connective if and only if it is `n`-connective (Kerodon, Ex. 4.8.5.3, tag 05C1; §14.2, tag 05AA);
`F` is categorically `n`-connective if and only if it is essentially surjective (for `n ≥ 0`) and every map
`Hom_C(X, Y) → Hom_D(F X, F Y)` is `(n − 1)`-connective (Kerodon, Rem. 4.8.5.5, tag 05C3); invariance under
opposites (Kerodon, Rem. 4.8.5.6, tag 05C4); monotonicity in `n` (Kerodon, Rem. 4.8.5.7, tag 05C5); `F` is an
equivalence if and only if it is categorically `n`-connective for all `n` (Kerodon, Rem. 4.8.5.8, tag 05C6;
§14.4.2); products, with the converse when all sources are nonempty, coproducts and filtered colimits in
`Arrow SSet` (Kerodon, Rem. 4.8.5.9, tag 06SU; Rem. 4.8.5.10, tag 06SV; Rem. 4.8.5.11, tag 06SW); a
categorically `(n + 1)`-connective functor induces an equivalence `h_{≤n}(C) → h_{≤n}(D)`, in particular of
homotopy categories for `n = 1` (Kerodon, Rem. 4.8.5.12, tag 05C7; §13.9); if `F` is categorically 1-connective
and `C` is a Kan complex then `D` is, and if `F` is categorically 2-connective then `C` is a Kan complex if and
only if `D` is (Kerodon, Rem. 4.8.5.13, tag 05C8); in a categorical pullback square with vertical maps `F'`,
`F` and bottom map `G`, `F'` is categorically `n`-connective if `F` is, and conversely if `G` is full and
essentially surjective (Kerodon, Rem. 4.8.5.14, tag 05C9). All clauses follow from the corresponding clauses
for `m`-full functors in §14.2.

*Needs:* §14.1, §14.2, §14.4.2; §13.9 (tag 059P); §3.1 (connectivity).

**14.5.2.** Prove transitivity of categorical connectivity (Kerodon, Prop. 4.8.5.15, tag 05CA). Let
`F : C → D` and `G : D → E` be functors of ∞-categories. (1) If `F` and `G` are categorically `n`-connective, so
is `G ∘ F`. (2) If `G ∘ F` is categorically `n`-connective, `G` is categorically `(n + 1)`-connective and `n ≥ 1`,
then `F` is categorically `n`-connective. (3) If `G ∘ F` is categorically `n`-connective and `F` is categorically
`(n − 1)`-connective, then `G` is categorically `n`-connective. The route: through the description by
connectivity of the maps of morphism spaces (§14.5.1) and the corresponding statements for connective
morphisms of Kan complexes (§3.1), essential surjectivity being handled by §14.1; in (3), full and essentially
surjective `F` makes every pair of objects of `D` isomorphic to a pair in the image.

*Needs:* §14.5.1; §14.1, §14.2; §3.1.

**14.5.3.** Prove the lifting characterization for isofibrations (Kerodon, Prop. 4.8.5.17, tag 05CC). For an
isofibration `F : C → D` of ∞-categories and an integer `n` the following are equivalent: (1) `F` is
categorically `n`-connective; (2) for `0 ≤ m ≤ n` every lifting problem of `∂Δ[m] ⊆ Δ[m]` against `F` has a
solution; (3) for every simplicial set `B` of dimension `≤ n` and every subcomplex `A ⊆ B`, every lifting
problem of `A ⊆ B` against `F` has a solution. The route: (1) ⇔ (2) is §14.4.1 for each `m`; (2) ⇔ (3) by the
skeletal filtration.

*Needs:* §14.4.1, §14.5.1; `SSet.relativeCellComplexOfMono`.

**14.5.4.** Prove that functors bijective in low dimensions are categorically connective (Kerodon,
Prop. 4.8.5.18, tag 05CB). Let `F : C → D` be a functor of ∞-categories and `n ≥ 0`. If `F` is bijective on
simplices of dimension `< n` and surjective on simplices of dimension `n`, then `F` is categorically
`n`-connective. In particular a functor exhibiting `D` as a local `n`-truncation of `C` is categorically
`(n + 2)`-connective (Kerodon, Ex. 4.8.5.19, tag 05A7; §13.6, tag 058G). The route: `F` is bijective on objects
for `n ≥ 1`; the maps of morphism spaces are bijective on simplices of dimension `< n − 1` and surjective in
dimension `n − 1`, hence `(n − 1)`-connective (§3.2, tag 051L).

*Needs:* §14.5.1; §3.2 (tag 051L); §13.6 (tag 058G).

**14.5.5.** Prove the factorization characterization for isofibrations (Kerodon, Prop. 4.8.5.20, tag 05CD).
For an isofibration `F : C → D` of ∞-categories and an integer `n` the following are equivalent: (1) `F` is
categorically `n`-connective; (2) `F = U ∘ F'` with `F'` a monomorphism bijective on `m`-simplices for `m ≤ n`
and `U` a trivial Kan fibration; (3) `F = U ∘ F'` with `F'` bijective on `m`-simplices for `m < n`, surjective on
`n`-simplices, and `U` categorically `n`-connective. The route: (1) ⇒ (2) by the small object argument for the
boundary inclusions `∂Δ[m] ⊆ Δ[m]`, `m > n`, applied to `F`, the resulting right map lifting against all
boundary inclusions by §14.5.3; (2) ⇒ (3) trivially; (3) ⇒ (1) by §14.5.4 and §14.5.2.

*Needs:* §14.5.2, §14.5.3, §14.5.4; `HasSmallObjectArgument`.

**14.5.6.** Prove the factorization characterization in general (Kerodon, Cor. 4.8.5.21, tag 05CF;
Cor. 4.8.5.22, tag 05CG). A functor `F : C → D` of ∞-categories is categorically `n`-connective if and only if it
factors as `C → C' → D' → D` with first and last maps equivalences of ∞-categories and middle map bijective on
simplices of dimension `≤ n`; the first two can be taken to be monomorphisms and the last a trivial Kan
fibration. Consequently a categorically `n`-connective functor is an `n`-connective morphism of simplicial
sets (§3.1). The route: factor `F` as an equivalence followed by an isofibration (§10.3, tag 033N) and apply
§14.5.5; for the consequence, a map bijective on simplices of dimension `≤ n` is `n`-connective (§3.2,
tag 051L) and equivalences are weak homotopy equivalences.

*Needs:* §14.5.5; §10.3 (tag 033N); §3.1, §3.2 (tag 051L).

**14.5.7.** Prove the orthogonality of categorically connective and faithful functors (Kerodon, Cor. 4.8.5.23,
tag 05CH). Let `F : A → B` be a categorically `n`-connective functor and `G : C → D` an `n`-faithful functor of
∞-categories. Then the square with vertices `Fun(B, C)`, `Fun(A, C)`, `Fun(B, D)`, `Fun(A, D)` is a categorical
pullback square. If `F` is a monomorphism or `G` is an isofibration this says that
`V : Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an equivalence of ∞-categories; if both hold, `V` is a
trivial Kan fibration and every lifting problem of `F` against `G` has a solution (Kerodon, Rem. 4.8.5.24,
tag 05CK). The route: by §14.5.6 and invariance of categorical pullback squares (§10.3, tag 033K) reduce to `F`
a monomorphism bijective on simplices of dimension `≤ n` and `G` an isofibration; then `V` is an isofibration
(§8.5, tag 01F1) whose lifting problems against `∂Δ[m] ⊆ Δ[m]` are lifting problems for `G` against a
monomorphism which is bijective on simplices of dimension `≤ n`, solvable because `G` is `m`-full for `m > n`
(§14.4.4).

*Needs:* §14.5.6; §14.4.1, §14.4.4; §8.5 (tag 01F1); §10.3 (tags 033K, 033P).

**14.5.8.** Prove that exponentiation lowers categorical connectivity by the dimension (Kerodon,
Prop. 4.8.5.25, tag 05CL; Cor. 4.8.5.26, tag 05CN). Let `F : C → D` be a categorically `(m + n)`-connective
functor of ∞-categories, `m, n ≥ 0`, `B` a simplicial set of dimension `≤ m` and `A ⊆ B` a subcomplex. Then
`Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is categorically `n`-connective; in particular
`Fun(B, C) → Fun(B, D)` is. The route: reduce to an isofibration `F` (§14.5.6); then the map is an isofibration
and by §14.5.3 the lifting problems against `∂Δ[k] ⊆ Δ[k]`, `k ≤ n`, are lifting problems for `F` against
inclusions of simplicial sets of dimension `≤ m + n`.

*Needs:* §14.5.3, §14.5.6; §8.5 (tag 01F1).

### 14.6 Digression: `n`-categorical fibrations

**14.6.1.** Define `n`-categorical inner fibrations (Kerodon, Def. 4.8.6.1, tag 05BL; Variant 4.8.6.2,
tag 05BM). For `n > 0`, a morphism `F : C → D` of simplicial sets is an `n`-categorical inner fibration if it is
an inner fibration and for `0 < i < m` with `m > n` the solution of every lifting problem of
`Λ[m, i] ⊆ Δ[m]` against `F` is unique. `F` is a 0-categorical inner fibration if for every `Δ[m] → D` the fiber
product `Δ[m] ×_D C` is isomorphic to the nerve of a partially ordered set; a `(−1)`-categorical inner fibration
if it is an isomorphism onto a full simplicial subset of `D`; for `n ≤ −2`, if it is an isomorphism. API:
`C → Δ[0]` is `n`-categorical if and only if `C` is an `n`-category (Kerodon, Ex. 4.8.6.3, tag 05BN; §13.7); the
1-categorical inner fibrations are the inner covering maps of §5.5 (Kerodon, Ex. 4.8.6.4, tag 05BP);
monotonicity in `n` (Kerodon, Rem. 4.8.6.5, tag 05BQ); stability under base change (Kerodon, Rem. 4.8.6.6,
tag 05BR); the fibers are `n`-categories, the converse failing (Kerodon, Rem. 4.8.6.7, tag 05BS); invariance
under opposites (Kerodon, Rem. 4.8.6.8, tag 05BT); `F` is `n`-categorical if and only if its base change to
every simplex of `D` is, which for `n ≥ 0` means that every `Δ[m] ×_D C` is an `n`-category (Kerodon,
Rem. 4.8.6.10, tag 05BV).

*Needs:* `SSet.InnerFibration`; §5.5 (tag 0227); §13.7 (tags 057G, 057Q).

**14.6.2.** Prove that inner fibrations over `n`-categories are `n`-categorical exactly when the source is an
`n`-category (Kerodon, Prop. 4.8.6.9, tag 05BU). Let `D` be an `n`-category and `F : C → D` an inner fibration of
∞-categories. Then `F` is `n`-categorical if and only if `C` is an `n`-category. The route: for `n > 0`, uniqueness
of inner horn fillers in `C` over `D` is equivalent to uniqueness in `C`, because fillers in `D` are unique in
dimensions `> n`; the cases `n ≤ 0` by the descriptions of §13.7.

*Needs:* §14.6.1; §13.7.

**14.6.3.** Prove transitivity (Kerodon, Cor. 4.8.6.11, tag 05BW). Let `F : C → D` and `G : D → E` be inner
fibrations of simplicial sets with `G` `n`-categorical. Then `F` is `n`-categorical if and only if `G ∘ F` is. The
route: test on simplices of `E` (§14.6.1) and apply §14.6.2.

*Needs:* §14.6.1, §14.6.2.

**14.6.4.** Prove that `n`-categorical inner fibrations are `(n + 1)`-faithful (Kerodon, Prop. 4.8.6.12,
tag 05BX). Let `F : C → D` be an `n`-categorical inner fibration of ∞-categories. Then `F` is `(n + 1)`-faithful.
The route: the maps `Hom_C(X, Y) → Hom_D(F X, F Y)` have fibers the morphism spaces of the pullback of `F` to an
edge of `D`, an `n`-category over Δ[1], which are `(n − 1)`-truncated (§13.7, §13.8.5); conclude by §14.3 and
§3.9 (tag 0566).

*Needs:* §14.6.1; §14.3; §13.7; §3.9 (tag 0566).

**14.6.5.** Construct the relative homotopy `n`-category `h_{≤n}(C/D)` (Kerodon, Constr. 4.8.6.13, tag 05CZ).
Let `F : C → D` be an inner fibration of simplicial sets and `n ≥ 0`. The `m`-simplices of `h_{≤n}(C/D)` are the
pairs `(σ, τ)` with `σ : Δ[m] → D` and `τ` a section of `h_{≤n}(Δ[m] ×_D C) → h_{≤n}(Δ[m]) = Δ[m]`, with the evident
functoriality; for `n = −1` it is the full simplicial subset of `D` on the image of `F`, and for `n ≤ −2` it is
`D`. It comes with `G : h_{≤n}(C/D) → D` and `F' : C → h_{≤n}(C/D)` with `G ∘ F' = F` (Kerodon, Rem. 4.8.6.18,
tag 05D4). API: for ∞-categories there is a comparison map `h_{≤n}(C/D) → h_{≤n}(C)`, an isomorphism when `D` is
an `n`-category, in particular `h_{≤n}(C/Δ[0]) ≅ h_{≤n}(C)` (Kerodon, Ex. 4.8.6.14, tag 05D0; Ex. 4.8.6.15,
tag 05D1; §13.9, tag 059T); base change: `h_{≤n}(C'/D') ≅ D' ×_D h_{≤n}(C/D)`, so the fiber over a vertex `d` is
`h_{≤n}(C_d)` (Kerodon, Rem. 4.8.6.16, tag 05D2).

*Needs:* §13.9 (tags 0598, 059T); `SSet.InnerFibration`.

**14.6.6.** Prove the basic properties of the relative homotopy `n`-category (Kerodon, Prop. 4.8.6.17,
tag 05D3; Rem. 4.8.6.21, tag 05D6; Prop. 4.8.6.22, tag 05D7; Prop. 4.8.6.20, tag 05D5). Let `F : C → D` be an
inner fibration of simplicial sets and `n` an integer. (a) `G : h_{≤n}(C/D) → D` is an `n`-categorical inner
fibration. (b) For `A ⊆ B` with `B` of dimension `≤ n + 1` every lifting problem against `F' : C → h_{≤n}(C/D)` has
a solution, unique if `B` has dimension `≤ n − 1`. (c) `F'` is an inner fibration. (d) For every `n`-categorical
inner fibration `D' → D`, precomposition with `F'` is an isomorphism
`Fun_{/D}(h_{≤n}(C/D), D') → Fun_{/D}(C, D')`. The route is Kerodon's: all statements are tested on simplices of
`D` (base change, §14.6.5), where `D = Δ[m]` is an `n`-category, `h_{≤n}(C/D) = h_{≤n}(C)` and the statements are
those of §13.9 (tags 059M, 059Q, 059P, 059D) with §14.6.2.

*Needs:* §14.6.1, §14.6.2, §14.6.5; §13.9 (tags 059D, 059M, 059P, 059Q).

**14.6.7.** Prove that the relative homotopy `n`-category of ∞-categories is an ∞-category and that the
comparison functor is categorically connective (Kerodon, Cor. 4.8.6.19, tag 05D8). Let `F : C → D` be an inner
fibration of ∞-categories. Then `h_{≤n}(C/D)` is an ∞-category and `F' : C → h_{≤n}(C/D)` is categorically
`(n + 1)`-connective. The route: `G` is an inner fibration (§14.6.6 (a)) to an ∞-category; `F'` is an inner
fibration (§14.6.6 (c)) with the lifting property of §14.6.6 (b), so it lifts isomorphisms for `n ≥ 0` and is an
isofibration, and §14.5.3 applies; the cases `n < 0` are direct.

*Needs:* §14.6.6; §14.5.3.

**14.6.8.** Prove that the relative homotopy `n`-category inherits fibration properties (Kerodon,
Prop. 4.8.6.23, tag 05DA). Let `F : C → D` be an inner fibration of simplicial sets and `G : h_{≤n}(C/D) → D`.
If `F` is a left fibration, a right fibration or a Kan fibration, so is `G`; if `F` is an isofibration of
∞-categories, so is `G`. The route is Kerodon's: lifting problems for `G` against horns of dimension `≤ n + 1`
are lifted through `F'` by §14.6.6 (b), and in higher dimensions outer horn fillers exist and are unique by
the coskeletal description of the fibers; for isofibrations, isomorphisms of `h_{≤n}(C/D)` lift to `C` when
`n ≥ 1` and the cases `n ≤ 0` are direct.

*Needs:* §14.6.6; §6.1; §8.1.

**14.6.9.** Prove the characterization of `(n + 1)`-faithful functors (Kerodon, Prop. 4.8.6.24, tag 05DC;
Cor. 4.8.6.25, tag 05DD). (a) For an inner fibration `F : C → D` of ∞-categories, `F` is `(n + 1)`-faithful if and
only if `F' : C → h_{≤n}(C/D)` is an equivalence of ∞-categories. (b) A functor `F : C → D` of ∞-categories is
`(n + 1)`-faithful if and only if it factors as an equivalence of ∞-categories followed by an `n`-categorical
isofibration. The route: `G` is `(n + 1)`-faithful (§14.6.4, §14.6.6 (a)) and `F'` is categorically
`(n + 1)`-connective (§14.6.7); if `F` is `(n + 1)`-faithful then so is `F'` (§14.3), hence `F'` is `m`-full for all
`m` and an equivalence (§14.4.2); the converse because equivalences are `m`-full for all `m`. (b) factor `F` as
an equivalence followed by an isofibration (§10.3, tag 033N) and apply (a) with §14.6.8.

*Needs:* §14.6.4, §14.6.6, §14.6.7, §14.6.8; §14.3, §14.4.2; §10.3 (tag 033N).

**14.6.10.** Prove invariance of the relative homotopy `n`-category (Kerodon, Prop. 4.8.6.26, tag 05DE;
Cor. 4.8.6.27, tag 05DF). Let `C → E` and `D → E` be inner fibrations of ∞-categories and `F : C → D` a functor
over `E`. If `F` is categorically `(n + 1)`-connective, the induced functor `h_{≤n}(C/E) → h_{≤n}(D/E)` is an
equivalence of ∞-categories. Consequently, for an inner fibration `F : C → D` of ∞-categories,
`G : h_{≤n}(C/D) → D` is an equivalence if and only if `F` is categorically `(n + 1)`-connective. The route: the
induced functor is categorically `(n + 1)`-connective by §14.6.7 and §14.5.2, and `(n + 1)`-faithful as a
functor between `n`-categorical inner fibrations over `E` (§14.6.4, §14.3); conclude by §14.4.2. The corollary
is the case `D = E`.

*Needs:* §14.6.4, §14.6.7; §14.5.2; §14.3, §14.4.2.

### 14.7 Canonical factorizations

**14.7.1.** Prove the factorization of a functor of ordinary categories (Kerodon, Prop. 4.8.7.1, tag 05CQ;
Exercise 4.8.7.2, tag 05CR). Every functor `F : 𝒞 ⥤ 𝒟` factors as `𝒞 ⥤ 𝒟' ⥤ 𝒟` with the second functor faithful
and the first full and bijective on objects; these properties determine `𝒟'` up to unique isomorphism under
`𝒞` and over `𝒟`. The route: `𝒟'` has the objects of `𝒞` and morphisms the images of the maps on morphism sets;
this is Mathlib's factorization of a functor through its image on morphisms where available
(`CategoryTheory.Functor.EssImageSubcategory` treats objects only, so the construction is a target).

*Needs:* `CategoryTheory.Functor.Full`, `CategoryTheory.Functor.Faithful`.

**14.7.2.** Prove the canonical factorization of a functor of ∞-categories (Kerodon, Thm 4.8.7.3, tag 05CS).
Let `F : C → D` be a functor of ∞-categories and `n` an integer. Then `F` factors as `C → D' → D` with the first
functor categorically `n`-connective and the second `n`-faithful. API: for `n < 0` take `D' = D` (Kerodon,
Ex. 4.8.7.4, tag 05CT); for `n = 0` the essential image of `F` (Kerodon, Ex. 4.8.7.5, tag 05CU; §14.1); for
`n = 1` the fiber product of `D` with the nerve of the factorization of `hF` of §14.7.1 over `N(hD)` (Kerodon,
Ex. 4.8.7.6, tag 05CV); for `D = Δ[0]` the factorization `C → h_{≤n−1}(C) → Δ[0]` (Kerodon, Ex. 4.8.7.7,
tag 05CW). The route: factor `F` as an inner anodyne map followed by an inner fibration `F₁ : C₁ → D` by the
small object argument (§5.3, tag 01BP); the first map is an equivalence of ∞-categories; then
`C₁ → h_{≤n−1}(C₁/D) → D` has first map categorically `n`-connective (§14.6.7) and second map `n`-faithful
(§14.6.6 (a), §14.6.4).

*Needs:* §14.6.4, §14.6.6, §14.6.7; §5.3 (tag 01BP); §9.4 (tag 01EJ).

**14.7.3.** Prove the factorization of a morphism of Kan complexes (Kerodon, Cor. 4.8.7.8, tag 05CY). Every
morphism `f : X → Z` of Kan complexes factors as `X → Y → Z` with `Y` a Kan complex, the first map `n`-connective
and the second `(n − 1)`-truncated. The route: §14.7.2 with §14.5.1 and §14.3 for Kan complexes; `Y` is a Kan
complex by §14.5.1 (tag 05C8) for `n ≥ 1` and directly otherwise.

*Needs:* §14.7.2; §14.3, §14.5.1; §3.9 (tag 055Z).

**14.7.4.** Prove uniqueness of the canonical factorization (Kerodon, Rem. 4.8.7.9, tag 05CX). If
`C → D'₀ → D` and `C → D'₁ → D` are two factorizations of `F` as in §14.7.2, there are an ∞-category `D'₀₁`, a
factorization `C → D'₀₁ → D` and equivalences of ∞-categories `D'₀ ← D'₀₁ → D'₁` compatible with the maps from `C`
and to `D`. The route is Kerodon's: reduce to the first functor of one factorization a monomorphism and the
second functor of the other an isofibration, and use the lifting property of §14.5.7.

*Needs:* §14.7.2, §14.5.7; §10.3 (tag 033N).

### 14.8 Categorically connective morphisms of simplicial sets

**14.8.1.** Prove the characterization of categorically connective functors by orthogonality (Kerodon,
Prop. 4.8.8.1, tag 05DH). For a functor `F : A → B` of ∞-categories and an integer `n` the following are
equivalent: (1) `F` is categorically `n`-connective; (2) for every `n`-faithful functor `U : C → D` of
∞-categories the square with vertices `Fun(B, C)`, `Fun(A, C)`, `Fun(B, D)`, `Fun(A, D)` is a categorical pullback
square; (3) for every `(n − 1)`-categorical isofibration `U : C → B`, precomposition with `F` is an equivalence
`Fun_{/B}(B, C) → Fun_{/B}(A, C)`. The route: (1) ⇒ (2) is §14.5.7; (2) ⇒ (3) on fibers over `id_B` (§10.3,
tag 01HK) with §14.6.4; (3) ⇒ (1): reduce to an inner fibration `F`, apply (3) to
`U = G : h_{≤n−1}(A/B) → B` (§14.6.8) to obtain a section of `G` up to isomorphism, and conclude with §14.6.10.

*Needs:* §14.5.7, §14.6.4, §14.6.8, §14.6.10; §10.3 (tag 01HK).

**14.8.2.** Define categorically `n`-connective morphisms of simplicial sets (Kerodon, Def. 4.8.8.2,
tag 05DJ). A morphism `f : A → B` of simplicial sets is categorically `n`-connective if for every `n`-faithful
functor `U : C → D` of ∞-categories the square with vertices `Fun(B, C)`, `Fun(A, C)`, `Fun(B, D)`, `Fun(A, D)` is
a categorical pullback square. API: `U` may be restricted to `(n − 1)`-categorical isofibrations (Kerodon,
Rem. 4.8.8.3, tag 05DK); for functors of ∞-categories the notion is that of §14.5.1, and it is invariant under
categorical equivalence of arrows; these two properties determine it (Kerodon, Rem. 4.8.8.4, tag 05DL); a
categorically `n`-connective morphism is `n`-connective (Kerodon, Rem. 4.8.8.5, tag 05DM); transitivity as in
§14.5.2 (Kerodon, Rem. 4.8.8.6, tag 05DN); `f` is a categorical equivalence if and only if it is categorically
`n`-connective for all `n` (Kerodon, Rem. 4.8.8.7, tag 06SZ); finite products, with the converse for nonempty
sources, and coproducts (Kerodon, Rem. 4.8.8.8, tag 06T0; Rem. 4.8.8.9, tag 06T1).

*Needs:* §14.8.1; §14.3, §14.5.1, §14.5.2; §10.3 (tags 0335, 033K); §9.1 (tag 01EE), §10.4 (tag 023C).

**14.8.3.** Prove stability under filtered colimits (Kerodon, Prop. 4.8.8.10, tag 06T2; Cor. 4.8.8.11,
tag 01HH). The categorically `n`-connective morphisms are closed under filtered colimits in `Arrow SSet`; hence
so are the categorical equivalences. The route: the functorial factorization of §5.3 (tag 01BP) gives a
fibrant replacement functor for the Joyal model structure which commutes with filtered colimits and is a
categorical equivalence on each object (§9.4, tag 01EJ), which reduces to functors of ∞-categories, where the
statement is the filtered colimit clause of §14.5.1; filtered colimits of ∞-categories are ∞-categories and
morphism spaces and homotopy groups commute with filtered colimits (§1.2, tag 00VZ). Cisinski's proof of
Cor. 3.9.8 is the same reduction.

*Needs:* §14.5.1, §14.8.2; §5.3 (tag 01BP); §9.4 (tag 01EJ); §1.2 (tag 00VZ).

**14.8.4.** Prove stability under categorical pushouts (Kerodon, Prop. 4.8.8.12, tag 05DP). In a categorical
pushout square of simplicial sets with parallel maps `f : A → B` and `f' : A' → B'`, if `f` is categorically
`n`-connective then so is `f'`. The route: `Fun(−, C)` carries the categorical pushout square to a categorical
pullback square (§10.5, tag 01F7), and categorical pullback squares paste (§10.3, tag 033J).

*Needs:* §14.8.2; §10.5 (tag 01F7); §10.3 (tag 033J).

**14.8.5.** Prove that categorical connectivity is detected on simplices of the base (Kerodon,
Cor. 4.8.8.13, tag 06T3; Cor. 4.8.8.14, tag 023D; HTT, Prop. 3.2.2.8, p. 181). Let `f : X → Y` be a morphism
over a simplicial set `S` such that for every simplex `σ : Δ[k] → S` the map `Δ[k] ×_S X → Δ[k] ×_S Y` is
categorically `n`-connective. Then `f` is categorically `n`-connective. In particular, if all these maps are
categorical equivalences, `f` is a categorical equivalence. The route: by the skeletal filtration of `S`,
universality of colimits in `SSet`, §14.8.4 for the cell attachments (pushouts along monomorphisms are
categorical pushouts, §10.5, tag 01FF), coproducts (§14.8.2) and filtered colimits (§14.8.3).

*Needs:* §14.8.2, §14.8.3, §14.8.4; §10.5 (tag 01FF); `SSet.skeleton`.

**14.8.6.** Prove the characterization of categorically connective monomorphisms (Kerodon, Prop. 4.8.8.15,
tag 05DR). For a monomorphism `f : A → B` of simplicial sets and an integer `n` the following are equivalent:
(1) `f` is categorically `n`-connective; (2) for every `n`-faithful functor `U : C → D` of ∞-categories,
`V : Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an equivalence of ∞-categories; (3) for every `n`-faithful
isofibration `U`, `V` is a trivial Kan fibration; (4) every lifting problem of `f` against an `n`-faithful
isofibration of ∞-categories has a solution. In particular an inclusion `A ⊆ B` containing the `n`-skeleton of
`B` is categorically `n`-connective (Kerodon, Ex. 4.8.8.16, tag 05DT). The route: (1) ⇔ (2) by §10.3 (tag 033P),
the restriction maps along `f` being isofibrations; (2) ⇔ (3) for isofibrations `U`, where `V` is an
isofibration (§8.5, tag 01F1), and the general `U` by factorization; (3) ⇒ (4) on vertices; (4) ⇒ (3) by
applying (4) to the pushout-products of `f` with boundary inclusions and to the isofibrations
`Fun(Δ[m], C) → Fun(∂Δ[m], C) ×_{Fun(∂Δ[m], D)} Fun(Δ[m], D)`, which are `n`-faithful (§14.3). The example by
§14.4.4.

*Needs:* §14.8.2; §14.3, §14.4.4; §8.5 (tag 01F1); §10.3 (tag 033P).

**14.8.7.** Prove that morphisms bijective in low dimensions are categorically connective (Kerodon,
Prop. 4.8.8.17, tag 05DU). Let `n ≥ 0` and let `f : A → B` be a morphism of simplicial sets which is bijective on
simplices of dimension `< n` and surjective on `n`-simplices. Then `f` is categorically `n`-connective. The
route is Kerodon's: `sk_n(A) → sk_n(B)` is treated by attaching the `n`-cells, the inclusions of skeleta are
categorically `n`-connective (§14.8.6), and transitivity (§14.8.2).

*Needs:* §14.8.2, §14.8.4, §14.8.6.

### 14.9 The Quillen equivalence with simplicial categories

Kerodon's Cor. 4.8.4.9 (§14.4.7) compares weak equivalences of locally Kan simplicial categories with
equivalences of their homotopy coherent nerves. This section proves the converse comparisons, in the generality
of HTT. Notation from Part InfinityCategoryFoundations §12.7: for a simplicial set `K`, `Σ(K)` is the pushout of
`{x} ⋆ K ← K → {y}`, `Φ(K) = Hom_{Path[Σ(K)]}(x, y)`, so that `Path[Σ(K)] = E[Φ(K)]` (tags 01LJ, 01LM); maps
`K → Hom^L_S(x, y)` into the left-pinched morphism space correspond to maps `Σ(K) → S` carrying `x, y` to the
given vertices (tag 01LL); `ρ_K : Φ(K) → K` is the natural categorical equivalence of tags 01LV, 01LW; and
`θ : Hom_C(X, Y) → Hom^L_{N^hc(C)}(X, Y)` is the comparison map of tag 01LD. A bipointed simplicial set is a
simplicial set `Y` with two vertices `α, ω`, that is, an object of the coslice category of `SSet` under
`∂Δ[1]`.

The section uses the following facts about homotopy colimits of simplicial sets, supplied by ModelCategoryTheory,
Part KanQuillen. For a small category `𝒥` and `D : 𝒥 ⥤ SSet`, `hocolim D` is the diagonal of the simplicial
replacement, the bisimplicial set whose `(p, l)`-simplices are the pairs of a chain `j₀ → ⋯ → j_p` in `𝒥` and an
`l`-simplex of `D(j₀)`; with its natural cocone it exhibits a homotopy colimit of `D` for the Kan–Quillen model
structure (§3.5.3 there; Bousfield–Kan, *Homotopy limits, completions and localizations*, XII.5.2). (H1) A natural
transformation which is objectwise a weak homotopy equivalence induces a weak homotopy equivalence of homotopy
colimits (§1.4.3 there, the simplicial replacements being levelwise coproducts; Bousfield–Kan, XII.4.2). (H2)
`hocolim` of the constant diagram Δ[0] is the nerve of `𝒥` (§3.5.3 there), so by (H1) `hocolim D → N(𝒥)` is a weak
homotopy equivalence when all `D(j)` are weakly contractible. (H3) There is a natural map `hocolim D → colim D`,
induced by the cocone of §3.5.3 there and compatible with restriction along functors `𝒥′ → 𝒥`. (H4) For a
simplicial set `K`, the last-vertex map `N(Δ ↓ K) → K` from the nerve of the category of simplices is a weak
homotopy equivalence, natural in `K` (§3.5.1 there); and for the diagram `(n, σ) ↦ Δ[n]` on `Δ ↓ K` the map
`hocolim → colim = K` of (H3) is a weak homotopy equivalence (Hirschhorn, *Model categories and their
localizations*, §18.9; this second form is cited from the literature). (H5) Quillen's Theorem A: if `u : 𝒜 → ℬ` is
a functor of small categories such that the nerve of every comma category `u ↓ b` is weakly contractible, then
`N(u)` is a weak homotopy equivalence (§3.5.2 there; Quillen, *Higher algebraic K-theory I*, Theorem A). (H6)
Functors related by a natural transformation induce homotopic maps of nerves (Part InfinityCategoryFoundations
§1.1, tag 00ZX).

**14.9.1.** Define necklaces (Dugger–Spivak R, §3; Dugger–Spivak M, §1.3). A necklace is a bipointed simplicial
set of the form `T = Δ[n₁] ∨ ⋯ ∨ Δ[n_k]`, `n_i ≥ 1` (or `T = Δ[0]`), in which the last vertex of each bead is
glued to the first vertex of the next; `α` is the first and `ω` the last vertex. `Nec` is the full subcategory
of bipointed simplicial sets on the necklaces. API: the vertices of `T` are linearly ordered; the joints `J_T`
are the first and last vertices of the beads; `Δ[T]` is the simplex on the ordered vertex set of `T`; the wedge
`T ∨ U` is a necklace. For a simplicial set `S` with vertices `x, y`, `(Nec ↓ S)_{x,y}` is the category of pairs
`(T, T → S)` with `T` a necklace and `T → S` a map carrying `α, ω` to `x, y`; the same notation `(𝒢 ↓ S)_{x,y}`
is used for any full subcategory `𝒢` of bipointed simplicial sets.

*Needs:* Mathlib `SSet.stdSimplex`, `CategoryTheory.Under`.

**14.9.2.** Prove the factorization of maps out of necklaces (Dugger–Spivak R, Prop. 4.7). Every map from a
necklace `T` to a simplicial set `S` factors as a surjection of necklaces `T → T′`, preserving `α` and `ω`,
followed by a map `T′ → S` which is nondegenerate on every bead, and this factorization is unique. The route:
the unique factorization of each bead as a degeneracy followed by a nondegenerate simplex
(`SSet.exists_nonDegenerate` and its uniqueness), beads sent to vertices being collapsed.

*Needs:* §14.9.1; Mathlib's `SimplicialSet/Degenerate.lean`.

**14.9.3.** Prove that for a necklace `T` the simplicial set `Hom_{Path[T]}(α, ω)` is the nerve of the poset of
subsets of the vertex set of `T` containing `J_T`, ordered by reverse inclusion, a cube, hence weakly
contractible (Dugger–Spivak R, Prop. 3.7, Cor. 3.8); and that `T → Δ[T]` is inner anodyne (Dugger–Spivak M,
Lemma 9.2). The route: `Path` preserves the pushouts defining `T`, and `Path[Δ[n]] = Path[[n]]` (§1.0, tags
00KN, 00L6); the second statement by induction on the number of beads, the inclusion `Δ[m] ∨ Δ[n] ⊆ Δ[m + n]`
being inner anodyne (it contains the spine; §5.0, tag 00JA, and the right cancellation property of inner
anodyne maps among monomorphisms containing the spine).

*Needs:* §14.9.1; Part InfinityCategoryFoundations §1.0 (tags 00KN, 00L2, 00L6), §5.0 (tag 00JA).

**14.9.4.** Prove the necklace formula (Dugger–Spivak R, Prop. 4.3, Cor. 4.4). For every simplicial set `S` and
vertices `x, y`, the canonical map `colim_{(T → S) ∈ (Nec ↓ S)_{x,y}} Hom_{Path[T]}(α, ω) → Hom_{Path[S]}(x, y)`
is an isomorphism, and under it composition in `Path[S]` is induced by the wedge of necklaces. The route: by
§1.0 (tag 00LA) an `m`-simplex of `Hom_{Path[S]}(x, y)` is a composable string of generators `(σ_j, I^j)`, that is
a map of a necklace to `S` nondegenerate on each bead together with a flag of vertex sets; this is the colimit
by the uniqueness clause of §14.9.2.

*Needs:* §14.9.1, §14.9.2, §14.9.3; Part InfinityCategoryFoundations §1.0 (tag 00LA).

**14.9.5.** Prove the necklace model of the morphism spaces of `Path[S]` (Dugger–Spivak R, Thm 5.2, Prop. 5.5,
Thm 1.2). Let `𝒢` be a full subcategory of bipointed simplicial sets which contains `Nec` and such that
`Hom_{Path[Y]}(α, ω)` is weakly contractible for every `Y` in `𝒢`. Then for every simplicial set `S` and
vertices `x, y`, in the natural diagram
`Hom_{Path[S]}(x, y) ← hocolim_{(𝒢 ↓ S)_{x,y}} Hom_{Path[Y]}(α, ω) → N((𝒢 ↓ S)_{x,y})`
both maps are weak homotopy equivalences, and `N((Nec ↓ S)_{x,y}) → N((𝒢 ↓ S)_{x,y})` is a weak homotopy
equivalence. For `𝒢 = Nec` these maps are the components of a zigzag of weak equivalences of simplicial
categories `Path[S] ← Path^hoc[S] → Path^nec[S]`, where `Path^nec[S]` has mapping simplicial sets
`N((Nec ↓ S)_{x,y})` and composition the wedge. The route: for `𝒢 = Nec`, the left map is in each simplicial
degree `l` the map from the nerve of the category of necklaces over `S` with a flag of length `l` to its set of
components, and each component of that category has a terminal object after passing to flanked flags
(Dugger–Spivak R, Lemma 4.5, Cor. 4.8, Prop. 4.10), so (H1), (H2) apply; for general `𝒢`, Theorem A applies to
`(Nec ↓ S) → (𝒢 ↓ S)`, whose comma categories are `(Nec ↓ Y)_{α,ω}`, and the colimit over `(𝒢 ↓ S)` equals the
colimit over `(Nec ↓ S)` by §14.9.4 applied to each `Y`; in detail, (H5) shows that
`N((Nec ↓ S)_{x,y}) → N((𝒢 ↓ S)_{x,y})` is a weak homotopy equivalence, both homotopy colimits map to these nerves by
weak homotopy equivalences (H2), and two out of three with the case `𝒢 = Nec` gives the statement for `𝒢`.

*Needs:* §14.9.2, §14.9.3, §14.9.4; ModelCategoryTheory, Part KanQuillen §1.4.3, §3.5.2, §3.5.3 (the facts (H1)–(H5)).

**14.9.6.** Prove that `Path ⊣ N^hc` is a Quillen adjunction between the Joyal model structure and the Dwyer–Kan
model structure on simplicial categories (HTT, Thm 2.2.5.1, p. 89, first half; Dugger–Spivak R, Prop. 6.6).
Consequently `Path` carries categorical equivalences of simplicial sets to weak equivalences of simplicial
categories. The route: `Path` carries `∂Δ[n] ⊆ Δ[n]` to a pushout of `E[∂(Δ[1])^{n−1}] → E[(Δ[1])^{n−1}]` (§1.0,
tag 00M7), which is a cofibration, being the free simplicial functor on a monomorphism of simplicial sets
(ModelCategoryTheory, Part EnrichedHomotopyTheory §3.1.1), so it preserves cofibrations; `N^hc` carries a fibration
between locally Kan simplicial categories to an inner fibration (§1.0, tag 00LR, for inner horns) which lifts
isomorphisms (§1.0, tag 00M4), that is to an isofibration of ∞-categories; a left adjoint which preserves
cofibrations and whose right adjoint preserves fibrations between fibrant objects is left Quillen
(ModelCategoryTheory, Part ModelCategories §2.1.4); all simplicial sets are cofibrant.

*Needs:* Part InfinityCategoryFoundations §1.0 (tags 00LR, 00M7, 00M4); §9.4 (the Joyal model structure; fibrations
between fibrant objects are the isofibrations of ∞-categories); ModelCategoryTheory, Part EnrichedHomotopyTheory
§3.1.1, §3.2.2 (the Dwyer–Kan model structure, its generating cofibrations) and §4.4.3 (its fibrant objects and the
fibrations between them); ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.4.

**14.9.7.** Prove the comparison of morphism spaces (HTT, Prop. 2.2.4.1, p. 88; Dugger–Spivak M, Prop. 5.2, Cor.
5.3, Thm 1.4). Let `S` be a simplicial set with vertices `x, y`, let `K = Hom^L_S(x, y)`, let `c : Σ(K) → S` be the
map corresponding to the identity of `K`, and let `β_S = Hom_{Path[c]}(x, y) : Φ(K) → Hom_{Path[S]}(x, y)`. If `S`
is an ∞-category then `β_S` is a weak homotopy equivalence. Hence for an ∞-category `S` there is a zigzag of weak
homotopy equivalences `Hom_S(x, y) ← Hom^L_S(x, y) ←ρ— Φ(Hom^L_S(x, y)) —β→ Hom_{Path[S]}(x, y)`, natural in `(S,
x, y)`; the right-pinched form follows by passing to opposites. The route, in steps:
- Let `𝒴` be the full subcategory of bipointed simplicial sets `Y` such that `Hom_{Path[Y]}(α, ω)` is weakly
  contractible and `Hom^L_{Ŷ}(α, ω)` is weakly contractible, `Y → Ŷ` being the functorial inner anodyne map to an
  ∞-category; let `𝒲 ⊆ 𝒴` consist of those `Y` for which moreover `Hom^L_Y(α, ω)` is weakly contractible, and `𝒴_f
  ⊆ 𝒲` of those which are ∞-categories. `𝒴` contains `Nec` (§14.9.3: `T̂` is equivalent to `Δ[T]` under `T`, and
  `Hom^L_{Δ[n]}(0, n) = Δ[0]`), and `𝒲` contains every `Σ(Δ[n])`: `Φ(Δ[n])` is weakly contractible by `ρ`,
  `Hom^L_{Σ(Δ[n])}(x, y) ≅ Δ[n]`, and `Σ(Δ[n]) → Σ(Δ[0]) = Δ[1]` is a categorical equivalence, because `Σ(K)` is
  the left cone `C◁(K → Δ[0])` and `C◁` carries weak homotopy equivalences over Δ[0] to categorical equivalences
  (§11.6; HTT, Lemma 2.1.4.6, p. 69; Dugger–Spivak M, Lemma 9.3, case `k = 0`).
- For every simplicial set `S`, the functor `t : Δ ↓ Hom^L_S(x, y) → (𝒲 ↓ S)_{x,y}`, `(n, σ) ↦ (Σ(Δ[n]) → S)`,
  induces a weak homotopy equivalence of nerves: its comma category over `(Y → S)` is `Δ ↓ Hom^L_Y(α, ω)` ((H4),
  (H5)).
- If `S` is an ∞-category, the inclusions `(𝒴_f ↓ S) ⊆ (𝒲 ↓ S) ⊆ (𝒴 ↓ S)` induce homotopy equivalences of nerves:
  choose a retraction `r : Ŝ → S`; `Y ↦ (Ŷ → Ŝ → S)` is a functor `(𝒴 ↓ S) → (𝒴_f ↓ S)` (it lands in `𝒴_f` by
  §14.9.6, since `Path` carries the categorical equivalence `Y → Ŷ` to a weak equivalence), and `Y → Ŷ` gives
  natural transformations from the identities ((H6)).
- For every simplicial set `K`, the functor `s : Δ ↓ K → (𝒴 ↓ Σ(K))_{x,y}`, `(n, σ) ↦ Σ(σ)`, induces a weak
  homotopy equivalence of nerves: `hocolim_{Δ ↓ K} Φ(Δ[n]) → Φ(K)` is a weak homotopy equivalence (compare with
  (H4) through the natural weak homotopy equivalence `ρ` and (H1); `Φ` preserves colimits, tag 01LU), it factors
  through `hocolim_{(𝒴 ↓ Σ(K))} Hom_{Path[Y]}(α, ω) → Φ(K)`, a weak homotopy equivalence by §14.9.5, and both
  homotopy colimits map by weak homotopy equivalences to the nerves.
- For an ∞-category `S` and `K = Hom^L_S(x, y)`, composition with `c` is a functor `c_* : (𝒴 ↓ Σ(K)) → (𝒴 ↓ S)`
  with `c_* ∘ s` equal to `t` followed by the inclusion; by the three previous steps `N(c_*)` is a weak homotopy
  equivalence, and by naturality of §14.9.5 so is `β_S`.

*Needs:* §14.9.3, §14.9.5, §14.9.6; ModelCategoryTheory, Part KanQuillen §1.4.3, §3.5.1–§3.5.3 (the facts
(H1)–(H6)); Part InfinityCategoryFoundations §11.6; §12.5 (tags 01KX, 01L0, 01L2, 01L5); §12.7 (tags 01LJ, 01LL,
01LM, 01LU, 01LV, 01LW); §12.1 (tag 06QP); §9.4.

**14.9.8.** Prove that the counit is a weak equivalence (HTT, Thm 2.2.0.1, p. 72; Dugger–Spivak M,
Prop. 5.8). For every locally Kan simplicial category `C`, the counit `Path[N^hc(C)] → C` is a weak equivalence
of simplicial categories; it is bijective on objects, so the statement is that for all objects `X, Y` the map
`ε_{X,Y} : Hom_{Path[N^hc(C)]}(X, Y) → Hom_C(X, Y)` is a weak homotopy equivalence. The route: put
`L = Hom^L_{N^hc(C)}(X, Y)`. Under the bijection of tag 01LQ the identity of `L` corresponds to
`ε′ = ε_{X,Y} ∘ β_{N^hc(C)} : Φ(L) → Hom_C(X, Y)`, and `θ` corresponds to `ρ_{Hom_C(X,Y)}`, so
`ε′ ∘ Φ(θ) = ρ`. Here `ρ` is a categorical equivalence (tag 01LW), `θ` is a homotopy equivalence of Kan
complexes (tag 01LE), and `Φ` preserves categorical equivalences (tag 01LX); so `ε′` is a weak homotopy
equivalence, and `β` is one by §14.9.7.

*Needs:* §14.9.7; Part InfinityCategoryFoundations §12.7 (tags 01LD, 01LE, 01LQ, 01LW, 01LX).

**14.9.9.** Prove that the derived unit is an equivalence. For every simplicial set `S` and every weak
equivalence of simplicial categories `j : Path[S] → D` with `D` locally Kan, the adjoint map `S → N^hc(D)` is a
categorical equivalence of simplicial sets. In particular every ∞-category is equivalent to the homotopy
coherent nerve of a locally Kan simplicial category. The route: by §14.9.6 reduce to an ∞-category `S`. Then
`u : S → N^hc(D)` is essentially surjective by §1.0 (tags 00M4, 00M3). For vertices `x, y` let
`v : Hom^L_S(x, y) → Hom^L_{N^hc(D)}(x, y)` be induced by `u`; with `ε′` as in §14.9.8 for `D`, the composite
`ε′ ∘ Φ(v)` is `j_{x,y} ∘ β_S`, a weak homotopy equivalence by §14.9.7; `ε′` is one by §14.9.8; so `Φ(v)` and,
by naturality of `ρ`, `v` are weak homotopy equivalences. So `u` is fully faithful, and §14.4.2 applies.

*Needs:* §1.0 (tags 00M4, 00M3), §14.4.2, §14.9.6, §14.9.7, §14.9.8; Part InfinityCategoryFoundations §12.5 (tag
01L5).

**14.9.10.** Prove the agreement of the two definitions of categorical equivalence (HTT, Def. 1.1.5.14, p. 25;
Prop. 2.2.5.8, p. 94; Dugger–Spivak M, Prop. 8.1). A morphism of simplicial sets `f : A → B` is a categorical
equivalence (Part InfinityCategoryFoundations §9.1, tag 01E8) if and only if `Path[f] : Path[A] → Path[B]` is a
weak equivalence of simplicial categories. Moreover, for an ∞-category `S`, the `hKan`-enriched homotopy
category of `S` (Part InfinityCategoryFoundations §12.8, tag 01PV) is equivalent, as an `hKan`-enriched
category and naturally in `S`, to the one obtained from `Path[S]` by passing to the homotopy types of its
mapping simplicial sets. The route: "only if" is §14.9.6. For "if", choose functorially weak equivalences
`Path[A] → D_A`, `Path[B] → D_B` to locally Kan simplicial categories; `D_A → D_B` is a weak equivalence, so
`N^hc(D_A) → N^hc(D_B)` is an equivalence (§14.4.7), and `A → N^hc(D_A)`, `B → N^hc(D_B)` are categorical
equivalences (§14.9.9); conclude by two out of three. The enriched statement: `S → N^hc(D_S)` is an
equivalence, and the enriched homotopy category of `N^hc(D_S)` is that of `D_S` (tag 02LP).

*Needs:* §14.4.7, §14.9.6, §14.9.9; Part InfinityCategoryFoundations §12.8 (tags 01PV, 02LP).

**14.9.11.** Prove the Quillen equivalence (HTT, Thm 2.2.5.1, p. 89; Dugger–Spivak M, Cor. 8.2). The adjunction
`Path ⊣ N^hc` is a Quillen equivalence between `SSet` with the Joyal model structure and simplicial categories
with the Dwyer–Kan model structure. API: `Path[X × Y] → Path[X] × Path[Y]` is a weak equivalence of simplicial
categories for all simplicial sets `X, Y` (HTT, Cor. 2.2.5.6, p. 93; Dugger–Spivak R, Prop. 6.2). The route:
§14.9.6 gives the Quillen adjunction; `N^hc` reflects weak equivalences between fibrant objects (§14.4.7); the
derived unit is a weak equivalence (§14.9.9); apply the criterion for Quillen equivalences. The product
statement follows because the derived left adjoint preserves products, weak equivalences of simplicial
categories are stable under finite products, and the Joyal model structure is cartesian.

*Needs:* §14.4.7, §14.9.6, §14.9.9; ModelCategoryTheory, Part ModelCategories §2.2.1; Part EnrichedHomotopyTheory
§3.2.2, §4.4.3; §9.4.

### Examples

- For a functor of ordinary categories `F₀`, the nerve is `0`-, `1`-, `2`-full exactly when `F₀` is essentially
  surjective, full, faithful, and §14.4.2 is the classical theorem (Kerodon, Thm 4.8.0.1, tag 06RY; Example
  4.8.4.2, tag 06SR). `F₀` is faithful if and only if every triangle of `C` whose image commutes is commutative
  (Exercise 4.8.0.2, tag 057A).
- For Kan complexes, §14.4.2 is Whitehead's theorem (Kerodon, Example 4.8.4.3, tag 06SS).
- For a subcategory `C ⊆ D` of an ∞-category the diagonal `C → C ×_D C` is an isomorphism, but the inclusion is
  fully faithful only if `C` is full: §14.3.9 fails for `n = 0` (Kerodon, Warning 4.8.3.34, tag 05BA).
- An inner fibration whose fibers are all locally `(n − 2)`-truncated need not be `n`-faithful (Kerodon,
  Warning 4.8.3.37, tag 05BE).
- `Δ[1] → Δ[0]` is a homotopy equivalence of simplicial sets, hence `n`-connective for every `n`, but as a
  functor of ∞-categories it is `0`-full and `1`-full and not `2`-full, so it is not categorically 2-connective:
  categorical connectivity is not connectivity of the underlying simplicial sets (Kerodon, Warning 4.8.5.4,
  tag 05C2).

### Dependencies

The layer uses Tau Ceti's morphism spaces, `SSet.IsFullyFaithful`, `SSet.QCat.IsCategoricalEquivalence`,
`SSet.fullEnhancedSubcategory`, `SSet.Edge.IsEquivalence`, homotopy groups `SSet.KanComplex.π` and
`CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`; Mathlib's homotopy category and simplicial nerve; from
ModelCategoryTheory the Kan–Quillen model structure with the diagonal lemma, homotopy colimits by simplicial
replacement and Theorem A (Part KanQuillen §1.4.3, §3.5.1–§3.5.3), Quillen adjunctions and equivalences (Part
ModelCategories §2.1.1, §2.1.4, §2.2.1), and the Dwyer–Kan model structure on simplicial categories (Part
EnrichedHomotopyTheory §3.2.2, §4.4.3); from this Part, Layers 1–3 (Kan complexes, homotopy pullbacks, truncated
and connective morphisms), Layers 5 and 8 (inner fibrations, isofibrations), Layer 9 (the Joyal model structure),
Layer 10 (equivalences, categorical pullbacks), Layer 12 (morphism spaces, `Path`, `N^hc`, the comparison theorem)
and Layer 13 (local truncations, `n`-categories, homotopy `n`-categories).

## Layer 15: Size conditions on ∞-categories

This layer fixes how sizes are measured in the family and proves the size estimates used by every Part that
follows (source: Kerodon §4.9). Sections 15.1–15.3 treat ordinals, cardinals, cofinality, regular and
inaccessible cardinals and κ-small sets; almost all of it is Mathlib's set theory, and those sections say which
Mathlib declaration realizes each notion of Kerodon and specify what is missing: the comparison of Kerodon's
cofinality of a linear order with `Order.cof`, coproducts indexed by sets smaller than the cofinality, and the
exponential cofinality `ecf(λ)`. Sections 15.4–15.8 treat κ-small simplicial sets, essentially κ-small
simplicial sets, the homotopy-group criterion for Kan complexes, locally κ-small ∞-categories with the
recognition theorem for essential κ-smallness, and the relative notions for inner fibrations.

Sizes are expressed in two forms, and every notion of the layer is given in both, with a comparison theorem.
The cardinal form takes a cardinal `κ : Cardinal.{w}` in an arbitrary universe and a simplicial set
`S : SSet.{v}` in an arbitrary universe: a type `X` is κ-small when `HasCardinalLT X κ`, and `S` is κ-small
when `HasCardinalLT S.N κ`, where `S.N` is Mathlib's type of nondegenerate simplices of `S`. "Infinite" is
`ℵ₀ ≤ κ`, "uncountable" is `ℵ₀ < κ`, "regular" is `κ.IsRegular`, supplied as `[Fact κ.IsRegular]` in the
statements where Mathlib's `HasCardinalLT` lemmas ask for it. The universe form fixes a universe level `u`:
"small" means `u`-small, that is `Small.{u}` for types and membership in `SSet.{u}`, up to isomorphism after
`SSet.uliftFunctor`, for simplicial sets. The two forms are related by the cardinal
`Cardinal.univ.{u, w}`, which is inaccessible (`Cardinal.IsInaccessible.univ`): a type is `u`-small exactly
when it is `Cardinal.univ.{u, w}`-small (§15.3.7). This cardinal plays the role of the strongly inaccessible
cardinal fixed in (Kerodon, Remark 4.9.0.4, tag 03PU; HTT, Remark 1.2.15.1, p. 51), and "essentially small",
"locally small", "small fibration" are the cardinal notions at this cardinal (§15.5.15, §15.6.4, §15.7.6,
§15.8.9). The motivating distinction (Kerodon, Example 4.9.0.1, tag 03PQ) is recorded in the Examples.

The layer rests on Mathlib's `Ordinal`, `Cardinal`, `Order.cof`, `HasCardinalLT`, `Small`, on Tau Ceti's
`TauCeti.HasSmallSpaceModel` and `SSet.IsLocallySmall`, on the Joyal model structure (Layer 9), on minimal
∞-categories and categorical equivalences (Layer 10), on morphism spaces and oriented fiber products (Layer 12)
and on fully faithful functors (Layer 14). Section numbers without a Part name refer to this Part.

### 15.1 Ordinals and well-orderings

Kerodon §4.9.1 is supplied by Mathlib, with the following dictionary. Well-founded partial orders (Kerodon, Def.
4.9.1.1, tag 034C) are `WellFoundedLT`; the characterization by descending sequences (Exercise 4.9.1.2, tag 03PW)
is `wellFounded_iff_isEmpty_descending_chain`. Well-ordered sets (Def. 4.9.1.6, tag 03Q0) are linear orders with
`WellFoundedLT`, or relations with `IsWellOrder`. Ordinals and order types (Def. 4.9.1.7, tag 03Q1) are `Ordinal`
and `Ordinal.type`; the finite ordinals and ω (Examples 4.9.1.9, 4.9.1.10, tags 03Q3, 03Q4) are the natural number
casts with `Ordinal.type_fin`, and `Ordinal.omega0` with `Ordinal.type_nat_lt`. Initial segment embeddings (Def.
4.9.1.11, tag 03Q5) are `InitialSeg`, and the proper ones are `PrincipalSeg`; rigidity (Cor. 4.9.1.15, tag 03Q9;
Cor. 4.9.1.16, tag 03QA) is the `Subsingleton` instance on `InitialSeg` into a well-order, which contains the
comparison `f(s) ≤ f'(s)` of an initial segment embedding with any strictly increasing map (Prop. 4.9.1.14, tag
03Q8) as a proof step; comparability (Cor. 4.9.1.17, tag 03QB; Remark 4.9.1.18, tag 03QC) is `InitialSeg.total` and
`InitialSeg.antisymm`. The order on ordinals (Def. 4.9.1.19, tag 03QD; Prop. 4.9.1.20, tag 03QE) is Mathlib's
linear order on `Ordinal`, with `Ordinal.type_le_iff` and, for strictly increasing maps (Remark 4.9.1.21, tag
03QF), `Ordinal.type_le_iff'`. The identification of a well-ordered set of type α with the ordinals below α (Prop.
4.9.1.22, tag 03QG; Cor. 4.9.1.23, tag 03QH) is `Ordinal.typein`, `Ordinal.enum`, `Ordinal.ToType.mk` and
`Ordinal.type_toType`. Well-foundedness of the ordinals (Cor. 4.9.1.24, tag 03QJ) is the instance `Ordinal.lt_wf`,
and the Burali-Forti paradox (Warning 4.9.1.25, tag 03QK) is `not_small_ordinal`. The well-ordering theorem (Thm
4.9.1.34, tag 03QU) is `exists_wellFoundedLT`, with the chosen relation `WellOrderingRel`, and its refinement for
well-founded relations (Prop. 4.9.1.35, tag 03QV) is `exists_well_order_ge`.

Cofinality is Mathlib's `Order.cof α : Cardinal`, the least cardinality of a cofinal subset (`IsCofinal`) of a
preorder, and `Ordinal.cof`, related by `Ordinal.cof_type`. Kerodon's cofinal functions (Def. 4.9.1.26,
tag 03QL) are monotone maps whose range is `IsCofinal`. The small cases (Examples 4.9.1.30, 4.9.1.31,
tags 03QQ, 03QR) are `Order.cof_eq_zero_iff` and `Order.cof_eq_one_iff`, and `Order.cof_nat` gives the value
ℵ₀ for ℕ. Kerodon defines the cofinality of a linear order as an ordinal, by well-ordered cofinal maps; the
comparison is the one target of this section.

**15.1.1.** Prove the comparison of cofinalities (Kerodon, Prop. 4.9.1.27, tag 03QM; Def. 4.9.1.28, tag 03QN;
Prop. 4.9.1.33, tag 03QT; Example 4.9.3.15, tag 03RS). Let `T` be a linear order. (a) There is a cofinal subset
`s` of `T` which is well-ordered by the induced order and has order type `(Order.cof T).ord`. (b) For every
type `S` and every function `f : S → T` whose range is cofinal, `Order.cof T ≤ #S` (with universe lifts); in
particular, for every well-ordered `S` and every monotone `f : S → T` with cofinal range,
`(Order.cof T).ord ≤ Ordinal.type S`. Hence `(Order.cof T).ord` is the least order type of a well-ordered set
with a cofinal map to `T`, and also the least order type of a well-ordered set with an unbounded, not
necessarily monotone, map to `T`. (c) The countable case (Kerodon, Example 4.9.1.32, tag 03QS):
`Order.cof T = ℵ₀` exactly when `T` has a strictly increasing sequence `t₀ < t₁ < …` with cofinal range.
(d) If `T` is nonempty and has no greatest element, then `Order.cof T` is a regular
cardinal. The route: (b) is `Order.cof_le` applied to the range of `f`. For (a), take a cofinal subset of
cardinality `Order.cof T` (`Order.exists_cof_eq`), well-order it in order type `(Order.cof T).ord`
(`Cardinal.exists_ord_eq`), and keep the elements that are larger in `T` than all their predecessors; this is
the argument of `Ordinal.exists_ord_cof_eq`, which does not use that `T` is well-founded. (d) follows from (a),
`Order.cof_eq_of_isCofinal`, `Ordinal.cof_type` and `Order.aleph0_le_cof`.

*Needs:* Mathlib `Order.cof`, `IsCofinal`, `Order.exists_cof_eq`, `Order.cof_le`, `Order.cof_eq_of_isCofinal`,
`Order.aleph0_le_cof`, `Cardinal.exists_ord_eq`, `Ordinal.exists_ord_cof_eq`, `Ordinal.cof_type`,
`Cardinal.IsRegular`.

### 15.2 Cardinals and cardinality

Kerodon §4.9.2 is supplied by Mathlib. Kerodon regards a cardinal as an ordinal, the least order type of a
well-ordering (Kerodon, Def. 4.9.2.1, tag 03QX; Remark 4.9.2.6, tag 03R2); Mathlib has a separate type
`Cardinal` with `Cardinal.mk`, and the passage between the two views is the Galois connection
`Cardinal.gc_ord_card` between `Cardinal.ord` and `Ordinal.card`, with `Cardinal.ord_eq_iInf`,
`Cardinal.card_ord`, `Cardinal.ord_le`, `Cardinal.lt_ord` and `Ordinal.card_type` (Cor. 4.9.2.5, tag 03R1).
Every statement of this family is phrased with `Cardinal`; an ordinal of Kerodon that "is a cardinal" is
`κ.ord`, and the cofinality of a cardinal λ is `λ.ord.cof`. Comparison of cardinalities by injections and
bijections (Prop. 4.9.2.3, tag 03QZ; Cor. 4.9.2.4, tag 03R0) is `Cardinal.le_def` and the definition of
`Cardinal` as a quotient by `Equiv`. Finite cardinals (Example 4.9.2.7, tag 03R3) are the natural number casts,
with `Cardinal.lt_aleph0_iff_finite`. Cantor's theorem (Prop. 4.9.2.8, tag 03R4) is `Cardinal.cantor` with
`Cardinal.mk_set`. The well-ordering of cardinals (Remark 4.9.2.9, tag 03R5) is Mathlib's instance; ℵ₀
(Example 4.9.2.10, tag 03R6) is `Cardinal.aleph0` with `Cardinal.ord_aleph0`; the successor κ⁺
(Example 4.9.2.11, tag 03R7) is `Order.succ κ`; ℵ₁ (Example 4.9.2.12, tag 03R8) is `ℵ₁` with
`Cardinal.lt_aleph_one_iff` and `Cardinal.mk_le_aleph0_iff`. That a cofinality is a cardinal
(Prop. 4.9.2.15, tag 03RA) holds by the type of `Order.cof`, with `Ordinal.cof_ord_cof`. The continuum
(Remark 4.9.2.13, tag 03R9) is `Cardinal.continuum` with `Cardinal.mk_real`. This section has no targets.

### 15.3 Small sets

A set is κ-small (Kerodon, Def. 4.9.3.1, tag 03RC) when `HasCardinalLT X κ`
(`Mathlib/SetTheory/Cardinal/HasCardinalLT.lean`); for `X` and `κ` in the same universe this is `#X < κ`
(`hasCardinalLT_iff_cardinal_mk_lt`). No further predicate is introduced. Finite and countable sets
(Examples 4.9.3.2, 4.9.3.3, tags 03RD, 03RE) are `hasCardinalLT_aleph0_iff` and `Cardinal.lt_aleph_one_iff`.
Closure under subsets, quotients and enlarging κ (Remark 4.9.3.4, tag 03RF) is `HasCardinalLT.of_injective`,
`HasCardinalLT.of_surjective`, `HasCardinalLT.of_le`; under finite products and finite coproducts for infinite
κ (Prop. 4.9.3.5, tag 03RG; Cor. 4.9.3.6, tag 03RH) it is `hasCardinalLT_prod` and `hasCardinalLT_sum_iff`,
resting on `Cardinal.mul_lt_of_lt` and `Cardinal.add_lt_of_lt`. Regular and singular cardinals
(Def. 4.9.3.10, tag 03RM) are `Cardinal.IsRegular` and `Cardinal.IsSingular`; closure of κ-small sets under
κ-small coproducts for regular κ (Remark 4.9.3.11, tag 03RN) is `hasCardinalLT_sigma`, with
`hasCardinalLT_iUnion`; the regularity of ℵ₀, of successors and of ℵ₁ (Examples 4.9.3.12–4.9.3.14, tags 03RP,
03RQ, 03RR) is `Cardinal.isRegular_aleph0`, `Cardinal.isRegular_succ`, `Cardinal.isRegular_aleph_one`.
Strongly inaccessible cardinals (Def. 4.9.3.21, tag 03RW) are `Cardinal.IsInaccessible`, which Mathlib defines
as uncountable, regular and strong limit (`Cardinal.isInaccessible_def`, `Cardinal.IsStrongLimit`); the
comparison with Kerodon's definition is §15.3.6. Lean's universes provide inaccessible cardinals
(`Cardinal.IsInaccessible.univ`), so the unprovability recorded in (Kerodon, Warning 4.9.3.24, tag 03RZ)
does not constrain the family.

**15.3.1.** Prove the cofinality criterion for coproducts (Kerodon, Prop. 4.9.3.7, tag 03RJ; Cor. 4.9.3.8,
tag 03RK; Cor. 4.9.3.9, tag 03RL). Let λ be an infinite cardinal. (a) If `ι` is a type with
`HasCardinalLT ι λ.ord.cof` and `α : ι → Type*` is a family with `HasCardinalLT (α i) λ` for all `i`, then
`HasCardinalLT (Σ i, α i) λ`; the types `ι`, `α i` and the cardinal λ may lie in three different universes.
(b) Conversely there are a type `ι` of cardinality `λ.ord.cof` and a family of λ-small types indexed by `ι`
whose sum is not λ-small; so `λ.ord.cof` is the least cardinal κ for which λ-small sets are not closed under
coproducts indexed by sets of cardinality κ, and λ is regular exactly when λ-small sets are closed under
λ-small coproducts (Kerodon, Remark 4.9.3.11, tag 03RN). The route for (a): the cardinals `#(α i)` have
supremum below λ by `Cardinal.iSup_lt_of_lt_cof_ord`, the sum is at most `#ι` times this supremum, and
`#ι < λ.ord.cof ≤ λ` (`Ordinal.cof_ord_le`), so `Cardinal.mul_lt_of_lt` applies; universes are handled as in
the proof of `hasCardinalLT_sigma`. For (b) take a cofinal subset of `λ.ord.ToType` of cardinality
`λ.ord.cof` and the family of initial segments below its elements (Kerodon, proof of Prop. 4.9.3.7).

*Needs:* Mathlib `HasCardinalLT`, `Ordinal.cof`, `Cardinal.iSup_lt_of_lt_cof_ord`, `Ordinal.cof_ord_le`,
`Cardinal.mul_lt_of_lt`, `Order.exists_cof_eq`, `Cardinal.mk_ord_toType`, `Cardinal.card_typein_lt`.

**15.3.2.** Define the exponential cofinality (Kerodon, Def. 4.9.3.16, tag 03RT; HTT, Def. A.2.6.3, p. 819).
For an infinite cardinal `λ : Cardinal.{u}`, `ecf(λ)` is the least cardinal κ for which there are a type
`ι : Type u` of cardinality κ and a family `α : ι → Type u` with `#(α i) < λ` for all `i` and
`λ ≤ #(Π i, α i)`. The set of such κ is nonempty, since λ copies of a two-element set have product of
cardinality `2 ^ λ > λ` (`Cardinal.cantor`). HTT writes κ ≪ λ, and in its appendix κ ◁ λ, for
"`κ ≤ ecf(λ)`" between regular cardinals; Kerodon's own relation ◁ of §9.1.7 is a different one. API:
`ℵ₀ ≤ ecf(λ) ≤ λ.ord.cof ≤ λ` (Kerodon, Remark 4.9.3.17, tag 03RU), the first inequality from
`hasCardinalLT_prod` and the second by embedding a coproduct `Σ i, α i` into the product of the types
`Option (α i)`, with §15.3.1 (b); `ecf` commutes with `Cardinal.lift`; `ecf(ℵ₀) = ℵ₀`; `ecf(ℵ₁) = ℵ₀`, and
more generally `ecf(λ) ≤ κ` whenever `μ ^ κ ≥ λ` for some `μ < λ`; `ecf(Order.succ (2 ^ κ)) > κ` (§15.3.5);
`ecf(λ) = λ` for inaccessible λ (§15.3.6).

*Needs:* Mathlib `Cardinal`, `Cardinal.mk_pi`, `Cardinal.prod`, `Cardinal.cantor`, `hasCardinalLT_prod`;
§15.3.1.

**15.3.3.** Prove the characterization of the exponential cofinality by products (Kerodon, Remark 4.9.3.18,
tag 03RV). Let κ and λ be infinite cardinals, possibly in different universes. Then `κ ≤ ecf(λ)`, compared
after `Cardinal.lift`, if and only if for every type `ι` with `HasCardinalLT ι κ` and every family
`α : ι → Type*` with `HasCardinalLT (α i) λ` for all `i`, one has `HasCardinalLT (Π i, α i) λ`, for `ι` and
`α i` in arbitrary universes. This is the form in which `ecf` is used in every statement of the family. The
route: unfold the definition; a product over `ι` embeds in a product over any larger index type by adding
one-point factors, and families in other universes are transported with `hasCardinalLT_lift_iff` and
`HasCardinalLT.small`.

*Needs:* §15.3.2; Mathlib `HasCardinalLT`, `hasCardinalLT_lift_iff`, `hasCardinalLT_iff_of_equiv`.

**15.3.4.** Prove that the exponential cofinality is regular (Kerodon, Prop. 4.9.3.20, tag 03S0): for every
infinite cardinal λ, `ecf(λ)` is a regular cardinal. The route: if `ecf(λ)` were singular, a type of
cardinality `ecf(λ)` would be a sum of fewer than `ecf(λ)` types each of cardinality less than `ecf(λ)`
(§15.3.1 (b)); a product over it is an iterated product, λ-small by two applications of §15.3.3, contradicting
the definition.

*Needs:* §15.3.1, §15.3.3; Mathlib `Cardinal.IsRegular`, `Cardinal.isRegular_or_isSingular`.

**15.3.5.** Prove that exponential cofinalities are unbounded (Kerodon, Remark 4.9.3.19, tag 03UQ; HTT,
Def. A.2.6.3, p. 819): for every infinite cardinal κ, the cardinal `λ = Order.succ (2 ^ κ)` is regular and
satisfies `κ < ecf(λ)`; hence for every cardinal μ there is a regular cardinal `λ > μ` with `κ < ecf(λ)`. The
route: a set is λ-small exactly when it has cardinality at most `2 ^ κ`, and a product of at most κ sets of
cardinality at most `2 ^ κ` has cardinality at most `(2 ^ κ) ^ κ = 2 ^ (κ * κ) = 2 ^ κ`; conclude with
§15.3.3 applied to `Order.succ κ`. For the second assertion replace κ by `max κ μ`.

*Needs:* §15.3.3; Mathlib `Cardinal.isRegular_succ`, `Order.lt_succ_iff`, `Cardinal.prod_le_prod`,
`Cardinal.mul_lt_of_lt`, cardinal power laws.

**15.3.6.** Prove the comparison of the two definitions of inaccessibility (Kerodon, Def. 4.9.3.21, tag 03RW;
Prop. 4.9.3.22, tag 05YL; HTT, Remark A.2.6.4, p. 819). For a cardinal κ: `κ.IsInaccessible` if and only if
`ℵ₀ < κ` and `κ ≤ ecf(κ)`, and then `ecf(κ) = κ`. Consequently, for inaccessible κ, a product of a κ-small
family of κ-small types is κ-small, in the `HasCardinalLT` form of §15.3.3; for `κ = Cardinal.univ.{u, w}`
this is the instance `small_Pi`. The route: if `κ ≤ ecf(κ)` then κ is regular by §15.3.4 and
`ecf(κ) ≤ κ.ord.cof ≤ κ`, and the power set of a κ-small set is a κ-small product of two-element sets, so κ
is a strong limit; conversely, for regular strong limit κ, a κ-small product of κ-small sets embeds in the
power set of their coproduct, which is κ-small by `hasCardinalLT_sigma` and the strong limit property. An
uncountable regular cardinal which is a limit cardinal (Kerodon, Remark 4.9.3.23, tag 05YM, weakly
inaccessible) is not used in the family.

*Needs:* §15.3.2–§15.3.4; Mathlib `Cardinal.IsInaccessible`, `Cardinal.isInaccessible_def`,
`Cardinal.IsStrongLimit`, `Cardinal.mk_set`, `hasCardinalLT_sigma`, `Cardinal.IsInaccessible.univ`, `small_Pi`.

**15.3.7.** Prove the universe form of smallness for sets (Kerodon, Remark 4.9.0.4, tag 03PU). For a type
`X : Type v` and universe levels `u`, `w` the following are equivalent: (a) `Small.{u} X`;
(b) `HasCardinalLT X Cardinal.univ.{u, w}`; (c) there is a cardinal `κ : Cardinal.{u}` with
`HasCardinalLT X κ`; (d) there is a regular cardinal `κ : Cardinal.{u}` with `HasCardinalLT X κ`. Moreover
`Cardinal.univ.{u, w}` is inaccessible and every `κ : Cardinal.{u}` satisfies
`Cardinal.lift κ < Cardinal.univ.{u, w}`. The route: (a) ⇔ (b) is `Cardinal.small_iff_lift_mk_lt_univ` with
`Cardinal.lift_univ`; (c) ⇒ (a) is `HasCardinalLT.small`; (a) ⇒ (d) is
`HasCardinalLT.exists_regular_cardinal`; the last assertions are `Cardinal.IsInaccessible.univ` and
`Cardinal.lift_lt_univ'`.

*Needs:* Mathlib `Small`, `Cardinal.univ`, `Cardinal.small_iff_lift_mk_lt_univ`, `Cardinal.lift_univ`,
`HasCardinalLT.small`, `HasCardinalLT.exists_regular_cardinal`, `Cardinal.IsInaccessible.univ`,
`Cardinal.lift_lt_univ'`.

### 15.4 Small simplicial sets

Mathlib supplies the nondegenerate simplices: `SSet.nonDegenerate`, the type `SSet.N` of all nondegenerate
simplices of a simplicial set, in all dimensions, with its order by inclusion of generated subcomplexes
(`Mathlib/AlgebraicTopology/SimplicialSet/NonDegenerateSimplices.lean`), and finite simplicial sets
`SSet.Finite` (`Mathlib/AlgebraicTopology/SimplicialSet/Finite.lean`), which realize (Kerodon, Def. 3.6.1.1,
tag 0131). Tau Ceti's `SSet.IsCardinalFiltered` already measures simplicial sets by `HasCardinalLT Y.N κ`.

**15.4.1.** Define κ-small simplicial sets (Kerodon, Def. 4.9.4.1, tag 03S2; Remark 4.9.4.2, tag 03S3). For a
cardinal κ and a simplicial set `S`, in arbitrary universes, `S` is κ-small when `HasCardinalLT S.N κ`: the
set of nondegenerate simplices of `S`, of all dimensions together, has cardinality less than κ. This
proposition is used as it stands; no predicate wraps it. The definition makes sense for every cardinal; the
statements of this layer assume κ infinite unless a stronger hypothesis is stated. API:
- `S` is ℵ₀-small if and only if `S.Finite` (Kerodon, Example 4.9.4.4, tag 03S5); `Δ[n]`, `∂Δ[n]`, `Λ[n, i]`
  are κ-small for every infinite κ, and `Δ[0]` is κ-small exactly when `1 < κ`.
- `S` is κ-small if and only if `Sᵒᵖ` is (Kerodon, Remark 4.9.4.3, tag 03S4), by `SSet.N.opEquiv`; κ-smallness
  is invariant under isomorphism (`SSet.N.orderIsoOfIso`) and under `SSet.uliftFunctor`.
- If `T` is κ-small, then so is the source of every monomorphism `S ⟶ T`, in particular every subcomplex, so is
  the target of every epimorphism `T ⟶ S`, and `T` is λ-small for every `λ ≥ κ` (Kerodon, Remark 4.9.4.8,
  tag 03S9); these extend `SSet.finite_of_mono` and `SSet.finite_of_epi`. For the epimorphism, every
  nondegenerate simplex of `S` is the image of a nondegenerate simplex of `T`.
- For every simplicial set `S` there is a least infinite cardinal κ such that `S` is κ-small: ℵ₀ if `S` is
  finite and `Order.succ #S.N` otherwise; it is regular (Kerodon, Remark 4.9.4.7, tag 03S8). The same holds
  for the least uncountable such cardinal, which is ℵ₁ or `Order.succ #S.N`.

*Needs:* Mathlib `SSet.N`, `SSet.N.opEquiv`, `SSet.N.orderIsoOfIso`, `SSet.Finite`, `HasCardinalLT`,
`hasCardinalLT_aleph0_iff`, `Cardinal.isRegular_succ`, `Cardinal.isRegular_aleph_one`; Tau Ceti
`SSet.uliftFunctor` API (`TauCeti/AlgebraicTopology/SimplicialSet/ULift.lean`).

**15.4.2.** Prove that small simplicial sets are closed under small colimits (Kerodon, Remark 4.9.4.5,
tag 03S6; Remark 4.9.4.6, tag 03S7). Let κ be an infinite cardinal. (a) If `{S i}` is a family of κ-small
simplicial sets indexed by a type `ι` with `HasCardinalLT ι κ.ord.cof`, then the coproduct `∐ S i` is κ-small.
(b) If `F : J ⥤ SSet` is a diagram of κ-small simplicial sets indexed by a category `J` whose type of objects
satisfies `HasCardinalLT J κ.ord.cof`, then `colimit F` is κ-small. In particular κ-small simplicial sets are
closed under finite coproducts, pushouts and coequalizers; under sequential colimits when `ℵ₀ < κ.ord.cof`;
and, for regular κ, under colimits indexed by categories with a κ-small set of objects. The route: the
nondegenerate simplices of a coproduct are the disjoint union of those of the summands, so (a) is §15.3.1 (a);
a colimit is the target of an epimorphism from the coproduct of its terms, so (b) follows from (a) and the
quotient clause of §15.4.1.

*Needs:* §15.3.1, §15.4.1; Mathlib `hasCardinalLT_sigma`, colimits in `SSet`.

**15.4.3.** Prove the fiberwise criterion for smallness (Kerodon, Remark 4.9.4.9, tag 05P6). Let κ and λ be
infinite cardinals with `κ ≤ λ.ord.cof`, let `S` be a κ-small simplicial set and `f : X ⟶ S` a morphism of
simplicial sets. If for every nondegenerate simplex `σ : Δ[n] ⟶ S` the fiber product `Δ[n] ×_S X` is λ-small,
then `X` is λ-small. The route: `X` is the target of an epimorphism from the coproduct of the simplicial sets
`Δ[n] ×_S X` over `σ ∈ S.N`, since every simplex of `S` factors through a nondegenerate one; apply
§15.4.2 (a) and §15.4.1.

*Needs:* §15.4.1, §15.4.2; Mathlib `SSet.N`.

**15.4.4.** Prove the levelwise criterion for smallness (Kerodon, Prop. 4.9.4.10, tag 03SA; Warning 4.9.4.11,
tag 03SB). Let κ be an infinite cardinal and `S` a simplicial set. Consider: (1) `S` is κ-small; (2) for every
`n`, the set `S _⦋n⦌` of `n`-simplices is κ-small; (3) for every finite simplicial set `K`, the set of
morphisms `K ⟶ S` is κ-small. Then (1) ⇒ (2) ⇔ (3) for every infinite κ, and (2) ⇒ (1) if `ℵ₀ < κ.ord.cof`,
in particular if κ is uncountable and regular. The route: an `n`-simplex is uniquely a degeneracy of a
nondegenerate simplex (Mathlib's `SSet.exists_nonDegenerate` and its uniqueness companion), so `S _⦋n⦌` is a
finite coproduct of copies of the sets `S.nonDegenerate m`, `m ≤ n`; conversely `S.N` is a countable coproduct
of subsets of the `S _⦋n⦌`, small by §15.3.1 (a); for (2) ⇒ (3) a finite `K` receives an epimorphism from a
finite coproduct of standard simplices (Kerodon, Prop. 3.6.1.7, tag 0137; Mathlib's
`SSet.exists_epi_from_isCardinalPresentable`), so `K ⟶ S` embeds in a finite product of sets `S _⦋nᵢ⦌`.

*Needs:* §15.3.1, §15.4.1; Mathlib `SSet.Finite`, `SSet.exists_epi_from_isCardinalPresentable`,
`hasCardinalLT_prod`; Part InfinityCategoryFoundations §4.1 (tag 0137).

**15.4.5.** Prove that small simplicial sets are closed under finite products (Kerodon, Cor. 4.9.4.12,
tag 03SC). Let κ be an infinite cardinal and `K`, `L` κ-small simplicial sets. Then `K ⊗ L` is κ-small; hence
so are finite products and, by §15.4.1, fiber products `K ×_S L` over any simplicial set `S`. The route, uniform
in κ: sending a nondegenerate simplex `(x, y)` of `K ⊗ L` to the pair of nondegenerate simplices of which `x`
and `y` are degeneracies defines a map `(K ⊗ L).N → K.N × L.N` whose fibers are finite, the fiber over
`(x', y')` being contained in the nondegenerate simplices of `Δ[p] ⊗ Δ[q]`, a finite simplicial set (Mathlib's
instance `(X₁ ⊗ X₂).Finite`); a set with a finite-to-one map to a κ-small set is κ-small.

*Needs:* §15.4.1; Mathlib `hasCardinalLT_prod`, the `SSet.Finite` instance for products
(`Mathlib/AlgebraicTopology/SimplicialSet/FiniteProd.lean`).

**15.4.6.** Prove that small simplicial sets are closed under joins (Kerodon, Cor. 4.9.4.13, tag 05P7). Let κ
be an infinite cardinal and `K`, `L` κ-small simplicial sets. Then the join `K ⋆ L` is κ-small; in particular
the cones `K ⋆ Δ[0]` and `Δ[0] ⋆ K` are κ-small. The route: the nondegenerate simplices of `K ⋆ L` are those of
`K`, those of `L`, and the joins of a nondegenerate simplex of `K` with one of `L`
(Part InfinityCategoryFoundations §7.3, tag 056W), so `(K ⋆ L).N ≃ K.N ⊕ L.N ⊕ K.N × L.N`; conclude with
`hasCardinalLT_sum_iff` and `hasCardinalLT_prod`.

*Needs:* §15.4.1; Tau Ceti `SSet.join`; Part InfinityCategoryFoundations §7.3 (tag 056W).

**15.4.7.** Prove that functions out of a finite simplicial set preserve smallness (Kerodon, Cor. 4.9.4.14,
tag 03SD; Warning 4.9.4.15, tag 03SE). Let κ be an uncountable cardinal, `S` a κ-small simplicial set and `K`
a finite simplicial set. Then `Fun(K, S)` is κ-small. The route: replace κ by the least uncountable cardinal
for which `S` is small, which is regular (§15.4.1); then by §15.4.4 it suffices that the sets of morphisms
`L ⟶ Fun(K, S)`, that is `K ⊗ L ⟶ S`, are κ-small for finite `L`, which is §15.4.4 (3) for the finite
simplicial set `K ⊗ L`. The hypothesis that κ is uncountable is necessary: see the Examples.

*Needs:* §15.4.1, §15.4.4; Mathlib internal hom of `SSet` and the `SSet.Finite` instance for products.

**15.4.8.** Prove that `Ex^∞` preserves smallness (Kerodon, Cor. 4.9.4.16, tag 05P8; Warning 4.9.4.17,
tag 05P9; HTT, Cor. 5.4.1.5, p. 421). Let κ be an uncountable cardinal and `S` a κ-small simplicial set. Then
`Ex^∞ S` is a κ-small Kan complex, so `S` admits a weak homotopy equivalence, which is anodyne, to a κ-small
Kan complex. The route: reduce to κ regular as in §15.4.7; `Ex^∞ S` is a sequential colimit of the `Exⁿ S`,
so by §15.4.2 it suffices that each `Exⁿ S` is κ-small; by §15.4.4 this holds because morphisms
`K ⟶ Exⁿ S` are morphisms `Sdⁿ K ⟶ S` and `Sd` preserves finite simplicial sets (it preserves colimits and
monomorphisms, and `Sd Δ[m]` is the nerve of a finite partially ordered set; Kerodon, Remark 3.3.3.6,
tag 05P0).

*Needs:* §15.4.2, §15.4.4; ModelCategoryTheory, Part KanQuillen §2.1.1, §2.2.1.

**15.4.9.** Prove that small simplicial sets are closed under products of exponentially cofinal size (Kerodon,
Cor. 4.9.4.18, tag 03SF). Let λ be an infinite cardinal and `{S i}` a family of λ-small simplicial sets indexed
by a type `ι` with `HasCardinalLT ι ecf(λ)`. Then the product `∏ S i` is λ-small. The route: if `ecf(λ) = ℵ₀`
this is §15.4.5. Otherwise `λ.ord.cof ≥ ecf(λ) > ℵ₀` (§15.3.2), so by §15.4.4 it suffices that the sets of
`n`-simplices of the product, which are the products of the sets `(S i) _⦋n⦌`, are λ-small; this is §15.3.3.

*Needs:* §15.3.2, §15.3.3, §15.4.4, §15.4.5.

**15.4.10.** Prove that functions out of a small simplicial set preserve smallness (Kerodon, Cor. 4.9.4.19,
tag 03SG). Let λ be an uncountable cardinal, `S` a λ-small simplicial set and `K` a simplicial set which is
`ecf(λ)`-small. Then `Fun(K, S)` is λ-small. The route: `K` receives an epimorphism from the coproduct of the
standard simplices indexed by `K.N`, so `Fun(K, S)` is a subcomplex of the product of the simplicial sets
`Fun(Δ[nᵢ], S)` over `K.N`; each factor is λ-small by §15.4.7 and the product is λ-small by §15.4.9.

*Needs:* §15.4.1, §15.4.7, §15.4.9.

**15.4.11.** Prove the bound on the number of small simplicial sets (Kerodon, Prop. 4.9.4.20, tag 05YN;
Variant 4.9.4.21, tag 05YP; Remark 4.9.4.22, tag 0614). (a) Let `κ : Cardinal.{u}` be infinite. The set of
isomorphism classes of `Order.succ κ`-small simplicial sets in `SSet.{u}` has cardinality at most `2 ^ κ`;
precisely, there is a family `F : ι → SSet.{u}` with `#ι ≤ 2 ^ κ` such that every `Order.succ κ`-small
simplicial set, in any universe, is isomorphic after `SSet.uliftFunctor` to some `F i`. (b) For all `n`, `d`
there are finitely many isomorphism classes of simplicial sets of dimension at most `d` with exactly `n`
nondegenerate simplices; the set of isomorphism classes of finite simplicial sets is countable. (c) If
`κ < λ` are infinite cardinals with λ regular and `κ ≤ ecf(λ)`, then the set of isomorphism classes of κ-small
simplicial sets is λ-small. The route: (a) by §15.4.4 such a simplicial set has at most κ simplices in each
dimension, so is isomorphic to one whose sets of simplices are subsets of a fixed set of cardinality κ; such a
structure is given by countably many subsets and countably many self-maps of that set. (b) by induction on
`n`, attaching one cell (Mathlib's skeletal filtration of a simplicial set). (c) for `κ = ℵ₀` by (b); otherwise
a κ-small simplicial set is `Order.succ μ`-small for an infinite `μ < κ`, the classes for a given μ number at
most `2 ^ μ < λ` by §15.3.3, and there are fewer than λ cardinals μ, so §15.3.1 (a) applies.

*Needs:* §15.3.1, §15.3.3, §15.4.1, §15.4.4; Mathlib `Cardinal.mk_set`, `Cardinal.mk_arrow`, `SSet.Finite`,
`SSet.HasDimensionLT`.

**15.4.12.** Prove the universe form of smallness for simplicial sets (Kerodon, Remark 4.9.0.4, tag 03PU). For
a simplicial set `S : SSet.{v}` and universe levels `u`, `w` the following are equivalent: (a) `Small.{u} S.N`;
(b) `Small.{u} (S _⦋n⦌)` for every `n`; (c) there is `S' : SSet.{u}` with
`SSet.uliftFunctor.{v, u}.obj S' ≅ SSet.uliftFunctor.{u, v}.obj S`; (d) `S` is `Cardinal.univ.{u, w}`-small;
(e) there is a regular cardinal `κ : Cardinal.{u}` such that `S` is κ-small. A simplicial set with these
properties is called `u`-small, or small when `u` is understood; every object of `SSet.{u}` is `u`-small, and
`u`-small simplicial sets are closed under `u`-small colimits, `u`-small products, `Fun(K, −)` for `u`-small
`K`, joins, subcomplexes and quotients. The route: (a) ⇔ (d) ⇔ (e) is §15.3.7; (a) ⇔ (b) is §15.4.4 for the
regular uncountable cardinal `Cardinal.univ`, or directly `small_sigma`; (b) ⇒ (c) transports the simplicial
structure along `equivShrink`; the closure properties are those of this section at `Cardinal.univ`, using
§15.3.6.

*Needs:* §15.3.6, §15.3.7, §15.4.1–§15.4.10; Mathlib `Small`, `Shrink`, `equivShrink`, `small_sigma`; Tau Ceti
`SSet.uliftFunctor` API.

### 15.5 Essential smallness

Throughout §15.5–§15.8, κ and λ are cardinals in an arbitrary universe, simplicial sets live in an arbitrary
universe, and "uncountable" means `ℵ₀ < κ`. Categorical equivalences of simplicial sets are those of §9.1
(tag 01E8) and minimal ∞-categories those of §10.2 (tags 03T2, 03TF).

**15.5.1.** Define essentially κ-small simplicial sets (Kerodon, Def. 4.9.5.1, tag 03SJ; HTT, Def. 5.4.1.3,
p. 421). For an uncountable cardinal κ, a simplicial set `C : SSet.{v}` is essentially κ-small if there is a
categorical equivalence `C → D` with `D : SSet.{v}` a κ-small ∞-category (`HasCardinalLT D.N κ`). API: `C` is
essentially κ-small if and only if `Cᵒᵖ` is (Kerodon, Rem. 4.9.5.3, tag 03SL); monotonicity in κ; a coproduct
of essentially κ-small simplicial sets indexed by a set of cardinality `< κ.ord.cof` is essentially κ-small, in
particular finite coproducts, and κ-small coproducts for regular κ (Kerodon, Rem. 4.9.5.9, tag 03SQ; §10.4,
tag 023C; §15.3.1); finite products (Kerodon, Rem. 4.9.5.10, tag 03SR; §9.5); joins (Kerodon, Rem. 4.9.5.12,
tag 05PA; §12.2, tag 01HW; §15.4, tag 056W); invariance under `SSet.uliftFunctor`.

*Needs:* §15.4.1; §9.1 (tag 01E8), §9.5; §10.4 (tag 023C); §12.2 (tag 01HW).

**15.5.2.** Prove invariance of essential smallness under categorical equivalence (Kerodon, Rem. 4.9.5.2,
tag 03SK). Let κ be uncountable and `F : C → D` a categorical equivalence of simplicial sets. Then `C` is
essentially κ-small if and only if `D` is. The route: one direction by composition. For the other, let
`g : C → C'` be a categorical equivalence to a κ-small ∞-category; factor `F` as a monomorphism `i : C → D₁`
followed by a trivial Kan fibration `p : D₁ → D` (§9.4); `i` is a trivial cofibration of the Joyal model
structure and `C'` is fibrant, so `g` extends to `g₁ : D₁ → C'`, a categorical equivalence by two out of three;
`p` has a section `s`, a categorical equivalence, and `g₁ ∘ s : D → C'` is the required map.

*Needs:* §15.5.1; §9.4 (tags 01EJ, 01G7).

**15.5.3.** Prove that a minimal ∞-category is essentially κ-small exactly when it is κ-small (Kerodon,
Prop. 4.9.5.4, tag 06T4). The route: if `C → D` is an equivalence to a κ-small ∞-category, a minimal model
`D₀ ⊆ D` (§10.2, tag 03TF) is κ-small as a subcomplex (§15.4.2) and is isomorphic to `C` by uniqueness of
minimal models (§10.2, tag 03TC).

*Needs:* §15.5.1; §10.2 (tags 03T2, 03TC, 03TF); §15.4.2.

**15.5.4.** Prove the equivalent forms of essential smallness for an ∞-category (HTT, Prop. 5.4.1.2, p. 419,
conditions on models). For an ∞-category `C` and an uncountable κ the following are equivalent: (1) `C` is
essentially κ-small; (2) a minimal model of `C` is κ-small; (3) there is an equivalence of ∞-categories
`D → C` with `D` a κ-small ∞-category; (4) there is a categorical equivalence `K → C` with `K` a κ-small
simplicial set; (5) there is a κ-small ∞-category `D`, in any universe, and a zigzag of categorical
equivalences between the images of `C` and `D` under `SSet.uliftFunctor` in a common universe. The route:
(1) ⇔ (2) by §15.5.2, §15.5.3; (2) ⇒ (3) ⇒ (4) trivially; (4) ⇒ (1) by §15.5.6 and §15.5.2; (5) by invariance of
all notions under `SSet.uliftFunctor`.

*Needs:* §15.5.2, §15.5.3, §15.5.6; Tau Ceti `SSet.uliftFunctor` API.

**15.5.5.** Prove the existence of a least cardinal of essential smallness (Kerodon, Cor. 4.9.5.5, tag 03TH).
For every simplicial set `C` there is a least uncountable cardinal κ for which `C` is essentially κ-small, and
it is a successor cardinal, hence regular. The route: for a minimal model `M` of an ∞-category receiving a
categorical equivalence from `C`, `C` is essentially κ-small if and only if `#M.N < κ` (§15.5.2, §15.5.3); the
least such uncountable κ is the larger of `ℵ₁` and the successor of `#M.N`.

*Needs:* §15.5.2, §15.5.3; `Cardinal.isRegular_succ`, `Cardinal.isRegular_aleph_one`.

**15.5.6.** Prove that κ-small simplicial sets are essentially κ-small (Kerodon, Prop. 4.9.5.7, tag 03SN). Let
κ be uncountable and `C` a κ-small simplicial set. Then there is an inner anodyne map `C → D` with `D` a κ-small
∞-category. The route: the countable iteration of the small object argument for the inner horn inclusions
(§5.3, tag 01BP); if `μ` is an infinite cardinal with `#C.N ≤ μ < κ`, each stage has at most `μ` nondegenerate
simplices, because the set of maps from a finite simplicial set to a simplicial set with at most `μ`
nondegenerate simplices has at most `μ` elements (§15.4.4), and so has the countable colimit. The statement
fails for `κ = ℵ₀` (Kerodon, Warning 4.9.5.8, tag 03SP).

*Needs:* §15.4.2, §15.4.4; §5.3 (tag 01BP).

**15.5.7.** Prove that essentially κ-small ∞-categories are closed under products indexed by sets smaller than
the exponential cofinality (Kerodon, Variant 4.9.5.11, tag 03SS). Let κ be uncountable and `C_i`, `i ∈ I`,
essentially κ-small ∞-categories with `#I < ecf(κ)`. Then `∏ C_i` is essentially κ-small. The route: products of
equivalences of ∞-categories are equivalences (§10.1, tag 023B) and products of κ-small simplicial sets indexed
by such `I` are κ-small (§15.4, tag 03SF; §15.3.3).

*Needs:* §15.5.1; §15.3.3, §15.4; §10.1 (tag 023B).

**15.5.8.** Prove that functor ∞-categories out of small simplicial sets are essentially small (Kerodon,
Rem. 4.9.5.13, tag 03ST). Let λ be uncountable, `C` an essentially λ-small ∞-category and `K` a simplicial set
which is κ-small for `κ = ecf(λ)`. Then `Fun(K, C)` is essentially λ-small; if κ is uncountable it suffices that
`K` be essentially κ-small. The route: `Fun(K, −)` preserves equivalences of ∞-categories (§10.1, tag 01HA), so
`C` may be taken λ-small, where the statement is §15.4 (tag 03SG); for essentially κ-small `K` use that
`Fun(−, C)` carries categorical equivalences to equivalences (§9.5, tag 01EF).

*Needs:* §15.5.1; §15.4; §10.1 (tag 01HA); §9.5 (tag 01EF).

**15.5.9.** Prove that replete subcategories and cores of essentially κ-small ∞-categories are essentially
κ-small (Kerodon, Prop. 4.9.5.14, tag 03SU; Cor. 4.9.5.15, tag 03SV). Let κ be uncountable and `C` an
essentially κ-small ∞-category. Then every replete subcategory `C₀ ⊆ C` is essentially κ-small; in particular
the core `C^≃` is an essentially κ-small Kan complex. The route: let `M ⊆ C` be a minimal model, κ-small by
§15.5.3; the inclusion `C₀ ⊆ C` is an isofibration (§8.1, tag 01EX), so `M ∩ C₀ → C₀` is an equivalence
(§10.3, tag 01HJ) from a subcomplex of `M`, which is a κ-small ∞-category.

*Needs:* §15.5.3; §8.1 (tag 01EX), §8.3 (tag 01D4); §10.3 (tag 01HJ).

**15.5.10.** Prove that full subcategories of essentially κ-small ∞-categories are essentially κ-small
(Kerodon, Cor. 4.9.5.16, tag 03SW). The route: the full subcategory on the objects isomorphic to objects of
`C₀` is replete, hence essentially κ-small by §15.5.9, and `C₀` is included in it by a fully faithful and
essentially surjective functor, an equivalence by §14.4 (tag 01JX); conclude by §15.5.2.

*Needs:* §15.5.2, §15.5.9; §14.4 (tag 01JX).

**15.5.11.** Prove that oriented fiber products of essentially κ-small ∞-categories are essentially κ-small
(Kerodon, Prop. 4.9.5.17, tag 03SX). Let `F₀ : C₀ → C` and `F₁ : C₁ → C` be functors of ∞-categories with `C₀`,
`C₁`, `C` essentially κ-small, κ uncountable. Then `C₀ ×⃗_C C₁` is essentially κ-small. The route: the oriented
fiber product is invariant under equivalence in all three variables (§12.4, tag 03PN), so the three may be
taken κ-small; then `C₀ ×_C Fun(Δ[1], C) ×_C C₁` is a κ-small ∞-category (§15.4).

*Needs:* §15.5.4; §12.4 (tags 01KF, 03PN); §15.4.

**15.5.12.** Prove that homotopy fiber products and categorical pullbacks of essentially κ-small ∞-categories
are essentially κ-small (Kerodon, Cor. 4.9.5.18, tag 03SY; Cor. 4.9.5.19, tag 03SZ). For functors as in
§15.5.11 the homotopy fiber product `C₀ ×ʰ_C C₁` is essentially κ-small; and in a categorical pullback square
of ∞-categories with vertices `C₀₁`, `C₀`, `C₁`, `C`, if `C₀`, `C₁`, `C` are essentially κ-small then so is `C₀₁`.
The route: the homotopy fiber product is the replete full subcategory of the oriented fiber product on the
triples whose morphism is an isomorphism (§10.3, tag 032Z); §15.5.11, §15.5.9, and §15.5.2 for the square
(§10.3, tag 0335).

*Needs:* §15.5.2, §15.5.9, §15.5.11; §10.3 (tags 032Z, 0335).

**15.5.13.** Prove that slices of essentially λ-small ∞-categories over small diagrams are essentially
λ-small (Kerodon, Cor. 4.9.5.20, tag 04J8; Ex. 4.9.5.21, tag 04J9). Let λ be uncountable, `C` an essentially
λ-small ∞-category and `f : K → C` a diagram with `K` κ-small for `κ = ecf(λ)` (or essentially κ-small if κ is
uncountable). Then `C_{f/}` and `C_{/f}` are essentially λ-small; in particular `C_{/X}` and `C_{X/}` for every
object `X`. The route: the slice diagonal `C_{/f} → C ×⃗_{Fun(K, C)} {f}` is an equivalence (§12.4, tag 01KU),
`Fun(K, C)` is essentially λ-small (§15.5.8), then §15.5.11.

*Needs:* §15.5.2, §15.5.8, §15.5.11; §12.4 (tag 01KU).

**15.5.14.** Define essentially small simplicial sets (Kerodon, Variant 4.9.5.6, tag 03SM; HTT, Def. 5.4.1.3,
p. 421). For a universe level `u`, a simplicial set `C : SSet.{v}` is essentially `u`-small if there are an
∞-category `D : SSet.{u}` and a categorical equivalence between `C` and `D` after applying `SSet.uliftFunctor`
to a common universe, in the sense of a categorical equivalence `uliftFunctor C → uliftFunctor D`. API:
invariance under categorical equivalence and under `uliftFunctor`; every `C : SSet.{u}` is essentially
`u`-small (inner anodyne replacement).

*Needs:* §15.5.1; Tau Ceti `SSet.uliftFunctor`, `quasicategory_uliftFunctor_obj_iff`.

**15.5.15.** Prove the comparison of the universe form with the cardinal form. For `C : SSet.{v}` the following
are equivalent: (1) `C` is essentially `u`-small; (2) `C` is essentially `Cardinal.univ.{u, w}`-small for one,
equivalently every, `w` with the universes arranged so that the statement typechecks; (3) `C` is essentially
`κ`-small for the lift of some uncountable `κ : Cardinal.{u}`. Moreover the nerve of a category `𝒞` is
essentially `u`-small if and only if `CategoryTheory.EssentiallySmall.{u} 𝒞`. The route: (1) ⇔ (2) by §15.4.12
applied to the model `D` and §15.5.4 (5); (2) ⇔ (3) because a `u`-small type has cardinality below the lift of
some `κ : Cardinal.{u}` and conversely (§15.3.7); for nerves, an equivalence of ∞-categories between nerves is
the nerve of an equivalence of categories (§9.1, tag 01E1) and a minimal model of a nerve is the nerve of a
skeleton.

*Needs:* §15.5.4, §15.5.14; §15.3.7, §15.4.12; §9.1 (tag 01E1); `CategoryTheory.EssentiallySmall`.

### 15.6 Small Kan complexes

**15.6.1.** Prove the homotopy-group criterion (Kerodon, Prop. 4.9.6.1, tag 03TK). Let `X` be a Kan complex and
κ an uncountable regular cardinal. Then `X` is essentially κ-small if and only if `π₀(X)` is κ-small and
`π_n(X, x)` is κ-small for every vertex `x` and every `n > 0`. The route is Kerodon's. "Only if": the conditions
are invariant under homotopy equivalence and hold for a κ-small Kan complex, whose sets of simplices are
κ-small (§15.4.4). "If": a minimal model `M` of `X` has `M₀ ≅ π₀(X)`; by induction on `n` the set of maps
`∂Δ[n] → M` is κ-small, and for each such map `b` the set of `n`-simplices with boundary `b` injects into `π₀` of
the fiber over `b` of the Kan fibration `Fun(Δ[n], M) → Fun(∂Δ[n], M)`, which is κ-small by the long exact
sequence, the homotopy groups of `Fun(∂Δ[n], M)` being κ-small by induction over the cells of `∂Δ[n]`;
regularity gives that `M_n` is κ-small, and `ℵ₀ < κ` that `M.N` is. Where Kerodon compares fibers over vertices
in the same component by Prop. 5.2.2.19, use §1.3 (tag 0512).

*Needs:* §15.5.3, §15.4.4; §10.2 (tag 03TF); §1.2 (tags 00WM, 00WR), §1.3 (tag 0512); `Cardinal.IsRegular`.

**15.6.2.** Prove the fibration criterion (Kerodon, Cor. 4.9.6.2, tag 03TL; Exercise 4.9.6.3, tag 03TM). Let κ
be an uncountable regular cardinal and `f : X → Y` a Kan fibration between Kan complexes. (a) If `Y` is
essentially κ-small, then `X` is essentially κ-small if and only if every fiber `X_y` is. (b) If `X` and all
fibers are essentially κ-small and `π₀(f)` is surjective, then `Y` is essentially κ-small. The route: §15.6.1
and the long exact sequence, with the description of `π₀` of the total space by orbits (§1.2, tags 00WP, 00WR)
and regularity of κ.

*Needs:* §15.6.1; §1.2 (tags 00WM, 00WP, 00WR).

**15.6.3.** Prove the equivalent forms for Kan complexes (HTT, Cor. 5.4.1.5, p. 421). For a Kan complex `X` and
an uncountable regular κ the following are equivalent: (1) `X` is essentially κ-small; (2) `X` is homotopy
equivalent to a κ-small Kan complex; (3) there is a weak homotopy equivalence `K → X` with `K` a κ-small
simplicial set; (4) the criterion of §15.6.1. The route: (1) ⇔ (2) because equivalences of ∞-categories between
Kan complexes are the homotopy equivalences and an ∞-category equivalent to a Kan complex is one (§10.1,
tags 01E2, 01HC); (2) ⇒ (3) trivially; (3) ⇒ (4) because `Ex^∞(K)` is a κ-small Kan complex (§15.4.8) homotopy
equivalent to `X`.

*Needs:* §15.6.1; §15.4.8; §10.1 (tags 01E2, 01HC).

**15.6.4.** Prove the universe form for Kan complexes. For a Kan complex `X : SSet.{v}` the following are
equivalent: (1) `TauCeti.HasSmallSpaceModel.{u} X`; (2) `X` is essentially `u`-small (§15.5.14); (3) `π₀(X)` and
all `π_n(X, x)` are `u`-small. The route: (1) ⇔ (2) by unfolding (a simplicial homotopy equivalence between Kan
complexes after `uliftFunctor` is an equivalence of ∞-categories, and an ∞-category equivalent to a Kan complex
is a Kan complex); (2) ⇔ (3) by §15.5.15 and §15.6.1 for a regular uncountable `κ : Cardinal.{u}` bounding the
countably many sets involved, respectively `Cardinal.univ`.

*Needs:* §15.5.15, §15.6.1; Tau Ceti `TauCeti.HasSmallSpaceModel`, `HasSmallSpaceModel.small_π₀`,
`SSet.KanComplex.π` and its `uliftEquiv`.

### 15.7 Local smallness

**15.7.1.** Define locally κ-small ∞-categories (Kerodon, Def. 4.9.7.1, tag 03TP). For an uncountable κ, an
∞-category `C` is locally κ-small if for all objects `X`, `Y` the Kan complex `Hom_C(X, Y)`
(`SSet.mappingSpace`) is essentially κ-small. API: equivalently with the left-pinched or the right-pinched
morphism spaces (§12.5, tag 01L5); the nerve of a category is locally κ-small if and only if all its sets of
morphisms are κ-small (Kerodon, Ex. 4.9.7.2, tag 03TQ); for regular κ a Kan complex is locally κ-small if and
only if all `π_n(X, x)`, `n > 0`, are κ-small (Kerodon, Ex. 4.9.7.3, tag 03TR); an essentially κ-small
∞-category is locally κ-small (Kerodon, Ex. 4.9.7.4, tag 03TS; §15.5.11 for `{X} ×⃗_C {Y}`); invariance under
equivalence of ∞-categories (Kerodon, Rem. 4.9.7.5, tag 03TT); opposites; full subcategories.

*Needs:* §15.5.1, §15.5.11, §15.6.1; `SSet.mappingSpace`; §12.5 (tag 01L5).

**15.7.2.** Prove the recognition theorem for essential smallness (Kerodon, Prop. 4.9.7.7, tag 03TW; HTT,
Prop. 5.4.1.2, p. 419). Let κ be an uncountable regular cardinal and `C` an ∞-category. The following are
equivalent: (1) `C` is essentially κ-small; (2) `C` is locally κ-small and `π₀(C^≃)` is κ-small; (3) the Kan
complex `Fun(Δ[1], C)^≃` is essentially κ-small; (4) for every finite simplicial set `K` the Kan complex
`Fun(K, C)^≃` is essentially κ-small; (5) for every `n ≥ 0` the set `π₀(Fun(Δ[n], C)^≃)` is κ-small and for every
`b : ∂Δ[n] → C` the group `π₁(Fun(∂Δ[n], C)^≃, b)` is κ-small. The route is Kerodon's: (1) ⇒ (4) by §15.5.8 and
§15.5.9; (4) ⇒ (3) trivially; (3) ⇒ (2): `C^≃` is a retract of `Fun(Δ[1], C)^≃`, so it is essentially κ-small by
§15.6.1, and `Hom_C(X, Y)` is a fiber of the Kan fibration `Fun(Δ[1], C)^≃ → C^≃ × C^≃` (§8.5, tag 01F4), so
§15.6.2 applies; (2) ⇒ (5) by induction over cells with §15.6.2; (5) ⇒ (1) by showing that a minimal model is
κ-small, its `n`-simplices with given boundary `b` being classified by `π₀` of the fiber of
`Fun(Δ[n], C)^≃ → Fun(∂Δ[n], C)^≃` over `b` (§10.2, tag 0575), with regularity of κ.

*Needs:* §15.5.3, §15.5.8, §15.5.9, §15.6.1, §15.6.2, §15.7.1; §8.5 (tag 01F4); §10.2 (tags 0575, 03TF).

**15.7.3.** Prove the characterization of local smallness by small full subcategories (HTT, Prop. 5.4.1.7,
p. 423). Let κ be an uncountable regular cardinal. An ∞-category `C` is locally κ-small if and only if for
every κ-small set `S` of objects the full subcategory of `C` spanned by `S` is essentially κ-small. The route:
§15.7.2 (2) for the full subcategory, whose isomorphism classes are a quotient of `S`; conversely take
`S = {X, Y}`.

*Needs:* §15.7.1, §15.7.2.

**15.7.4.** Prove that functor ∞-categories into locally small ∞-categories are locally small (Kerodon,
Cor. 4.9.7.8, tag 03UR). Let κ be an infinite cardinal, λ an uncountable cardinal with `κ ≤ ecf(λ)`, `C` a
locally λ-small ∞-category and `K` a κ-small simplicial set (or essentially κ-small, if κ is uncountable). Then
`Fun(K, C)` is locally λ-small. The route: for functors `F, G : K → C`, replace `C` by the full subcategory `C₀`
on the images of the vertices of `K`, which has fewer than κ objects. Since `κ ≤ ecf(λ) ≤ λ.ord.cof`, the
essentially λ-small morphism spaces of `C₀` are all essentially `λ'`-small for one uncountable regular
`λ' ≤ λ` with `κ ≤ ecf(λ')` or `λ' = λ` (each morphism space has a least cardinal of essential smallness, a
successor, §15.5.5, and fewer than `cf(λ)` such cardinals have supremum below λ); by §15.7.2 at `λ'` the
∞-category `C₀` is essentially `λ'`-small, so `Fun(K, C₀)` is essentially λ-small by §15.5.8, hence locally
λ-small, and `Fun(K, C₀) ⊆ Fun(K, C)` is a full subcategory containing `F` and `G`. Kerodon applies
Prop. 4.9.7.7 at λ, which need not be regular; the passage to `λ'` supplies the missing step.

*Needs:* §15.5.5, §15.5.8, §15.7.1, §15.7.2; §15.3.3.

**15.7.5.** Prove that slices of locally λ-small ∞-categories over small diagrams are locally λ-small
(Kerodon, Variant 4.9.7.10, tag 04JA; Ex. 4.9.7.11, tag 04JB). Let λ be uncountable, `C` a locally λ-small
∞-category and `f : K → C` a diagram with `K` κ-small for `κ = ecf(λ)` (or essentially κ-small if κ is
uncountable). Then `C_{f/}` and `C_{/f}` are locally λ-small; in particular `C_{/X}` and `C_{X/}`. The route:
morphism spaces of `C_{/f}` are homotopy fibers of maps between morphism spaces of `C` and of `Fun(K, C)`
(§12.8, tag 02R3, and §12.4, tag 01KU), which are essentially λ-small by §15.7.4; apply §15.6.2 at a regular
cardinal as in §15.7.4.

*Needs:* §15.7.4, §15.6.2; §12.4 (tag 01KU), §12.8 (tag 02R3).

**15.7.6.** Define locally small ∞-categories and compare with the library (Kerodon, Variant 4.9.7.6,
tag 03TU). An ∞-category `C` is locally `u`-small if every `Hom_C(X, Y)` is essentially `u`-small (§15.5.14).
Prove: `C` is locally `u`-small if and only if `SSet.IsLocallySmall.{u} C`, if and only if `C` is locally
`Cardinal.univ.{u}`-small. The route: `SSet.IsLocallySmall` asks for `TauCeti.HasSmallSpaceModel` of the
right-pinched spaces `SSet.rightMappingSpace`, which are homotopy equivalent to `Hom_C(X, Y)` (§12.5, tag 01L5);
then §15.6.4 and §15.5.15.

*Needs:* §15.5.15, §15.6.4, §15.7.1; Tau Ceti `SSet.IsLocallySmall`, `SSet.rightMappingSpace`; §12.5 (tag 01L5).

**15.7.7.** Prove that functors from an essentially small to a locally small ∞-category form a locally small
∞-category (Kerodon, Cor. 4.9.7.9, tag 03US; HTT, Ex. 5.4.1.8, p. 423). If `C` is essentially `u`-small and `D`
is locally `u`-small, then `Fun(C, D)` is locally `u`-small. The route: §15.7.4 with `λ = Cardinal.univ.{u}`,
which is inaccessible, so `ecf(λ) = λ` (§15.3.6), and κ an uncountable cardinal below it for which `C` is
essentially κ-small.

*Needs:* §15.7.4, §15.7.6; §15.3.6.

### 15.8 Small fibrations

Kerodon, Prop. 4.9.8.10 (tag 05PE) and Variant 4.9.8.11 (tag 05PF), on the total space and the ∞-category of
sections of an essentially λ-small inner fibration over a small base, use minimal models of inner fibrations
and are targets of Part CartesianFibrations §3.8.

**15.8.1.** Define essentially κ-small and locally κ-small inner fibrations (Kerodon, Def. 4.9.8.1,
tag 047B). Let `U : E → C` be an inner fibration of simplicial sets and κ uncountable. `U` is essentially
κ-small, respectively locally κ-small, if for every simplex `σ : Δ[n] → C` the ∞-category `Δ[n] ×_C E` is
essentially κ-small, respectively locally κ-small. API: stability under base change (Kerodon, Rem. 4.9.8.3,
tag 047D); `E → Δ[0]` is essentially (locally) κ-small if and only if the ∞-category `E` is (Kerodon,
Ex. 4.9.8.4, tag 05PB); the fibers of an essentially κ-small inner fibration are essentially κ-small, and the
converse fails (Kerodon, Warning 4.9.8.9, tag 03TY).

*Needs:* §15.5.1, §15.7.1; `SSet.InnerFibration`.

**15.8.2.** Prove that an inner fibration between essentially κ-small ∞-categories is essentially κ-small
(Kerodon, Ex. 4.9.8.5, tag 05PC). The route: for a simplex `σ` the functor `Δ[n] ×_C E → Δ[n] ×ʰ_C E` is fully
faithful (§14.3, tag 05P5), the target is essentially κ-small (§15.5.12), and the essential image is a full
subcategory (§15.5.10, §15.5.2).

*Needs:* §15.5.2, §15.5.10, §15.5.12; §14.3 (tag 05P5), §14.4 (tag 01JX).

**15.8.3.** Prove that local smallness is tested on edges (Kerodon, Prop. 4.9.8.7, tag 05PD). An inner
fibration `U : E → C` of simplicial sets is locally κ-small if and only if for every edge `e : Δ[1] → C` the
∞-category `Δ[1] ×_C E` is locally κ-small. The route: for objects `X`, `Y` of `Δ[n] ×_C E` over vertices `i`,
`j`, the morphism space is empty if `i > j` and is the morphism space in the pullback to the edge `i → j`
otherwise.

*Needs:* §15.8.1; `SSet.mappingSpace`.

**15.8.4.** Prove the criteria for essential smallness of an inner fibration (Kerodon, Rem. 4.9.8.6, tag 047E;
Cor. 4.9.8.8, tag 047N). Let `U : E → C` be an inner fibration of simplicial sets. (a) For κ uncountable and
regular, `U` is essentially κ-small if and only if it is locally κ-small and `π₀(E_c^≃)` is κ-small for every
vertex `c`. (b) For κ uncountable, `U` is essentially κ-small if and only if `Δ[1] ×_C E` is essentially κ-small
for every edge of `C`. The route: (a) §15.7.2 for `Δ[n] ×_C E`, whose isomorphisms lie over degenerate edges, so
that `π₀` of its core is the finite coproduct of the `π₀(E_c^≃)` over the vertices; (b) for a simplex `σ`, the
finitely many edges give finitely many least cardinals of essential smallness (§15.5.5), all successors below
κ; apply (a) and §15.8.3 at their maximum.

*Needs:* §15.5.5, §15.7.2, §15.8.1, §15.8.3.

**15.8.5.** Prove that local smallness of an inner fibration over a locally small ∞-category is local
smallness of the total space (Kerodon, Prop. 4.9.8.15, tag 047F). Let κ be uncountable and regular, `C` a
locally κ-small ∞-category and `U : E → C` an inner fibration. Then `U` is locally κ-small if and only if `E` is
locally κ-small. The route: for objects `X`, `Y` of `E` the map `Hom_E(X, Y) → Hom_C(UX, UY)` is a Kan fibration
between Kan complexes (§12.1, tag 01P8) whose fiber over an edge `e` is the morphism space in `Δ[1] ×_C E`;
§15.6.2 (a) and §15.8.3.

*Needs:* §15.6.2, §15.8.3; §12.1 (tag 01P8).

**15.8.6.** Prove that the total space of an essentially small isofibration over an essentially small base is
essentially small (Kerodon, Cor. 4.9.8.12, tag 047G). Let κ be uncountable and regular and `U : E → C` an
isofibration of ∞-categories with `C` essentially κ-small and `U` essentially κ-small. Then `E` is essentially
κ-small. The route: by §15.7.2 it suffices that `E` is locally κ-small, which is §15.8.5 with §15.8.4 (a), and
that `π₀(E^≃)` is κ-small: the map `π₀(E^≃) → π₀(C^≃)` has κ-small target, and since `U` lifts isomorphisms the
fiber over the class of `c` is a quotient of `π₀(E_c^≃)`, κ-small by §15.8.4 (a); regularity concludes. The
hypothesis that `U` is an isofibration cannot be dropped (Kerodon, Warning 4.9.8.13, tag 047H).

*Needs:* §15.7.2, §15.8.4, §15.8.5; §8.1 (tag 01ES).

**15.8.7.** Prove transitivity of essential smallness (Kerodon, Cor. 4.9.8.14, tag 05PG). Let `V : E → D` and
`U : D → C` be inner fibrations of simplicial sets, κ uncountable, `U` essentially κ-small. If `U ∘ V` is
essentially κ-small then `V` is; the converse holds if κ is regular and `V` is an isofibration of simplicial
sets. The route: by base change to simplices of `C` reduce to `C = Δ[n]`, where `D` and, in the first case,
`E` are essentially κ-small ∞-categories; then §15.8.2 for `V`, and §15.8.6 for the converse.

*Needs:* §15.8.1, §15.8.2, §15.8.6.

**15.8.8.** Prove transitivity of local smallness (Kerodon, Cor. 4.9.8.16, tag 047K). Let `V : E → D` and
`U : D → C` be inner fibrations of simplicial sets, κ uncountable and regular, `U` locally κ-small. Then `V` is
locally κ-small if and only if `U ∘ V` is. The route: reduce to `C = Δ[n]`, where `D` is a locally κ-small
∞-category, and apply §15.8.5 to `V`.

*Needs:* §15.8.1, §15.8.5.

**15.8.9.** Define essentially small and locally small inner fibrations and compare (Kerodon,
Variant 4.9.8.2, tag 047C). An inner fibration `U : E → C` is essentially `u`-small, respectively locally
`u`-small, if every `Δ[n] ×_C E` is essentially `u`-small (§15.5.14), respectively locally `u`-small (§15.7.6).
Prove that these are the notions of §15.8.1 at the cardinal `Cardinal.univ.{u}`, and that §15.8.2–§15.8.8 hold
in the universe form. The route: §15.5.15, §15.7.6; `Cardinal.univ` is regular and uncountable.

*Needs:* §15.5.15, §15.7.6, §15.8.1; `Cardinal.IsInaccessible.univ`.

### Examples

- The category of `u`-small sets is not `u`-small and its nerve is not essentially `u`-small, but it is locally
  `u`-small; the nerve of the codiscrete category on `Type u` has a `u`-small model although its set of
  vertices is not `u`-small (Kerodon, Ex. 4.9.0.1, tag 03PQ; Tau Ceti's
  `exists_hasSmallSpaceModel_not_small_vertices`).
- ℕ is ℵ₁-small and not ℵ₀-small: κ-smallness is the strict inequality `HasCardinalLT`.
- Δ[1] is ℵ₀-small as a simplicial set although it has infinitely many simplices; the nerve of the group `ℤ/2`
  has finitely many simplices in each dimension and is not ℵ₀-small (Kerodon, Warning 4.9.4.11, tag 03SB).
- `ecf(ℵ₁) = ℵ₀` while `cf(ℵ₁) = ℵ₁`: a countable product of two-element sets is uncountable. So a countable
  product of ℵ₁-small ∞-categories need not be essentially ℵ₁-small, while a countable coproduct is.
- A finite simplicial set need not admit a weak homotopy equivalence to a finite Kan complex (for
  `Δ[2]/∂Δ[2]` the target would have infinitely many nontrivial homotopy groups), nor a categorical equivalence
  to a finite ∞-category: essential smallness is defined for uncountable κ only (Kerodon, Warning 4.9.4.17,
  tag 05P9; Warning 4.9.5.8, tag 03SP).
- For a set `S`, the category with two objects `X`, `Y` and `Hom(X, Y) = S` maps to Δ[1] by an isofibration
  whose fibers are points; its nerve is essentially κ-small if and only if `S` is κ-small: smallness of an inner
  fibration is tested on simplices, not on fibers (Kerodon, Warning 4.9.8.9, tag 03TY).
- For an essentially κ-small category `𝒞₀` with more than κ objects, the inclusion `sk_0 N(𝒞₀) → N(𝒞₀)` is an
  essentially κ-small inner fibration over an essentially κ-small base whose total space is not essentially
  κ-small (Kerodon, Warning 4.9.8.13, tag 047H).

### Dependencies

Mathlib supplies ordinals, cardinals, cofinality, regular and inaccessible cardinals, `HasCardinalLT` with its
closure lemmas, `Small` and `Shrink`, `Cardinal.univ`, the type `SSet.N` of nondegenerate simplices and finite
simplicial sets. Tau Ceti supplies `TauCeti.HasSmallSpaceModel`, `SSet.IsLocallySmall`, the `SSet.uliftFunctor` API
with the invariance of homotopy groups, and `SSet.IsCardinalFiltered`, which uses the same convention for κ-small
simplicial sets. ModelCategoryTheory supplies `Sd ⊣ Ex` and `Ex^∞` (Part KanQuillen §2.1.1, §2.2.1–§2.2.3) and the
small object argument. From this Part the layer uses Layer 1 (§1.2, §1.3: the long exact sequence, fibers over a
connected base), Layer 4 (§4.1: finite simplicial sets), Layer 5 (§5.3: the inner anodyne factorization), Layer 7
(joins), Layer 8 (replete subcategories, cores, Kan fibrations on cores), Layer 9 (the Joyal model structure),
Layer 10 (equivalences, minimal ∞-categories, homotopy fiber products), Layer 12 (morphism spaces, oriented fiber
products, slice diagonals, pinched morphism spaces) and Layer 14 (fully faithful functors and the recognition of
equivalences). Kerodon, Prop. 4.9.8.10 (tag 05PE) and Variant 4.9.8.11 (tag 05PF) are Part CartesianFibrations
§3.8.

## Downstream consumers

Every other Part of the InfinityCategoryTheory family uses this one and lists what it uses in its own supplier
contracts. Part CartesianFibrations uses Layers 5–12 and 14–15 and takes over Kerodon, Prop. 4.9.8.10 and
Variant 4.9.8.11. Part Straightening uses §1.0 (path categories and the homotopy coherent nerve), §1.1 (`𝒮`),
§8.0 (the Duskin nerve), Layers 9–12 and 14. Part AdjunctionsAndLocalizations uses §8.0 and Layers 9–14. Part
LimitsAndKanExtensions uses Layers 2, 7 and 9–15, identifies the final maps of §11.3 with Kerodon's right
cofinal maps and proves that the homotopy pullback and pushout squares of Layer 2 are the pullback and pushout
squares of `𝒮`. Parts YonedaEmbedding and AccessibleAndPresentable use Layers 10–15, the latter in particular
§4.1 (finite simplicial sets) and Layer 15 (sizes).

## References

- **Kerodon.** Jacob Lurie, *Kerodon*, [kerodon.net](https://kerodon.net), PDF of 2026-06-25. Statements are
  cited by their number in this PDF together with their stable four-character tag, as
  `(Kerodon, Prop. 4.3.6.1, tag 018F)`; the tag identifies the statement at `kerodon.net/tag/018F` independently
  of renumbering. Chapters 3 and 4 are the source of Layers 1–8, 10 and 12–15; §2.2–§2.5 of the prerequisites
  in §1.0, §3.0, §4.0, §8.0 and §12.0.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press,
  2009; cited by statement number and printed page. Used for §2.1.4 (covariant model structure), §2.2 (the
  comparison with simplicial categories), §2.2.5 and §2.4.6 (the Joyal model structure), §4.1.2 (smooth and
  proper maps), §5.4.1 (essential smallness) and for the statements that are more general than Kerodon's.
- **Cisinski.** Denis-Charles Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in
  Advanced Mathematics 180, Cambridge University Press, 2019. Chapter 2 (model structures from cylinders),
  chapter 3 (the Joyal model structure), §4.1–§4.4 (the contravariant model structure, final maps, proper and
  smooth maps), §5.2–§5.3 (invariance under weak categorical equivalence).
- **Nguyen.** Hoang Kim Nguyen, *Covariant & contravariant homotopy theories*, arXiv:1908.06879.
- **Dugger–Spivak R.** Daniel Dugger and David I. Spivak, *Rigidification of quasi-categories*, Algebraic &
  Geometric Topology 11 (2011), 225–261.
- **Dugger–Spivak M.** Daniel Dugger and David I. Spivak, *Mapping spaces in quasi-categories*, Algebraic &
  Geometric Topology 11 (2011), 263–325.
- **Joyal.** André Joyal, *The theory of quasi-categories and its applications*, lecture notes, CRM Barcelona,
  2008.
- **Bousfield–Kan.** A. K. Bousfield and D. M. Kan, *Homotopy limits, completions and localizations*, Lecture
  Notes in Mathematics 304, Springer, 1972.
- **Hirschhorn.** Philip S. Hirschhorn, *Model categories and their localizations*, Mathematical Surveys and
  Monographs 99, American Mathematical Society, 2003.
- **Quillen.** Daniel Quillen, *Higher algebraic K-theory I*, Lecture Notes in Mathematics 341, Springer, 1973.
- **Riehl.** Emily Riehl, *Categorical homotopy theory*, New Mathematical Monographs 24, Cambridge University
  Press, 2014.
