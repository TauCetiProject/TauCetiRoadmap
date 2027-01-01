# Roadmap: cartesian fibrations

**Summary.** This roadmap develops cartesian and cocartesian fibrations of simplicial sets, the ∞-categorical form
of fibered and opfibered categories, together with the cocartesian and cartesian model structures on marked
simplicial sets, whose fibrant objects they are. Its main objects are cartesian and cocartesian edges of an
arbitrary map of simplicial sets, cartesian and cocartesian fibrations and their locally cartesian variants,
equivalences of inner fibrations over a base, covariant and contravariant transport between fibers, the homotopy
colimit and the weighted nerve of a diagram of simplicial sets indexed by a category, marked simplicial sets with
their marked anodyne extensions, and the relative exponentials, oriented fiber products and minimal inner
fibrations built from these.

Its headline theorems are the following.
- An edge of an inner fibration of ∞-categories is cartesian exactly when composition with it induces homotopy
  pullback squares of morphism spaces. For inner fibrations `p : C → D` and `q : D → E` and an edge `e` of `C`
  whose image `p(e)` is `q`-cartesian, `e` is `p`-cartesian exactly when it is `(q ∘ p)`-cartesian.
- A composite of cartesian fibrations is a cartesian fibration, and an edge is cartesian for the composite
  exactly when it is cartesian for the first map and its image is cartesian for the second. The right
  fibrations are the cartesian fibrations whose fibers are Kan complexes.
- Given a cartesian fibration and an isofibration of ∞-categories over bases related by an equivalence, a functor
  between them over that equivalence is an equivalence exactly when it is an equivalence on every fiber and
  preserves cartesian edges. Over an arbitrary simplicial set, a map of locally cartesian fibrations is an
  equivalence over the base exactly when it is an equivalence on fibers and preserves locally cartesian edges.
- For a cartesian fibration `X → S` and any simplicial set `B`, postcomposition `Fun(B, X) → Fun(B, S)` is a
  cartesian fibration whose cartesian edges are those that are cartesian at every vertex of `B`.
- Along every edge of the base of a cocartesian fibration there is a covariant transport functor between the fibers,
  unique up to isomorphism; a cocartesian fibration of ∞-categories over `Δ[1]` is the mapping cylinder of its
  transport functor; and transport assembles into a functor from the homotopy category of the base to the homotopy
  category of ∞-categories.
- Cocartesian fibrations over the nerve of a category `C` correspond, up to equivalence, to functors from `C` to
  ∞-categories up to levelwise equivalence. The comparison runs through scaffolds, which are exactly the
  categorical equivalences out of the homotopy colimit; for left fibrations and diagrams of Kan complexes it is a
  pair of Quillen equivalences with the projective model structure. Left covering maps over a simplicial set are
  classified by set-valued functors on its homotopy category.
- Over every marked simplicial set there are a cocartesian and a cartesian model structure on marked simplicial
  sets; over a simplicial set with all edges marked, the fibrant objects are the cocartesian (cartesian)
  fibrations with their cocartesian (cartesian) edges marked. A categorical equivalence of bases induces a
  Quillen equivalence of these model structures.
- Over an arbitrary simplicial set, cocartesian fibrations extend along monomorphisms that are categorical
  equivalences, are isofibrations, and are exponentiable. Relative exponentials `Fun(C/B, −)` along a
  cocartesian fibration `C → B` carry cartesian fibrations to cartesian fibrations, oriented fiber products have
  their universal property, and every inner fibration has a minimal model.

The roadmap is the second Part of the InfinityCategoryTheory family. It builds on Part InfinityCategoryFoundations
of that family, which supplies ∞-categories, Kan complexes, inner, left and right fibrations, isofibrations,
morphism spaces, the Joyal model structure and the covariant and contravariant model structures; on the
ModelCategoryTheory family, whose theorem producing a model structure from a cylinder and a class of anodyne
extensions gives the marked model structures, and which supplies Quillen adjunctions, projective model structures
and the Kan–Quillen model structure for the comparisons; and on the quasicategory library of Tau Ceti, which
supplies cartesian and cocartesian edges and fibrations with their horn and slice criteria, witnesses for
covariant transport, and marked simplicial sets with Lurie's marked anodyne morphisms. It feeds Part
Straightening of the family, which uses its transport, its classification over the nerve of a category, its
marked model structures and its extension properties to classify cocartesian fibrations over arbitrary bases by
functors to the ∞-category of ∞-categories; and GeneralizedCohomology, which cites its morphism-space criterion,
fiberwise equivalence theorem, marked anodyne extensions and marked model structures in the quasicategorical part
of its foundations.

Layer 1 treats cartesian edges and fibrations and exponentiation; Layer 2 locally cartesian fibrations and
equivalences over a base; Layer 3 covariant transport and fibrations over `Δ[1]`; Layer 4 cocartesian fibrations
over the nerve of a category; Layer 5 marked simplicial sets and the two model structures; Layer 6 base change,
exponentiability and extension over arbitrary simplicial sets; Layer 7 discrete fibrations, parametrized transport,
path fibrations and minimal fibrations, which the other layers do not use.

## How to read the build

The layers are ordered so that each uses only the libraries, ModelCategoryTheory, Part
InfinityCategoryFoundations and the layers before it; inside a layer every label uses only earlier labels.
Each label is one definition, construction or theorem: the statement with its locators, then either its API
or the route of its proof, then its *Needs*. A route names the source proof followed and the earlier
statements it uses; where a statement follows from a model-categorical fact the route says so. Statements
which the libraries contain are cited by declaration name and are not targets. The `### Examples` of a
layer pin its definitions and conventions; the `### Dependencies` paragraph lists what the layer consumes.

That cartesian fibrations are isofibrations is stated twice: for ∞-categories in §1.3.5, and over an arbitrary
simplicial set in §6.3.3, which rests on the model structures of Layer 5. Layers 1 to 5 use only §1.3.5, together
with the lifting property of §1.3.18 against categorical anodyne extensions, which holds over an arbitrary base.
Exponentiability is stated only in Layer 6, for ∞-categories (§6.1.4) and over an arbitrary simplicial set
(§6.3.4).

The headline targets are:
- The morphism-space criterion for cartesian morphisms (Kerodon, Prop. 5.1.2.1, tag 01TL; §1.2.1) and
  transitivity of cartesian edges (Kerodon, Cor. 5.1.2.6, tag 01TU; §1.2.6).
- Composition of cartesian fibrations, with the description of the cartesian edges (Kerodon, Prop. 5.1.4.14,
  tag 01UL; §1.3.11); right fibrations are the cartesian fibrations with Kan fibers (Kerodon, Prop. 5.1.4.15,
  tag 01UM; §1.3.9).
- Fiberwise equivalence (Kerodon, Thm 5.1.6.1, tag 023M; §2.2.3) and its form for equivalences of inner
  fibrations over an arbitrary base (Kerodon, Prop. 5.1.7.15, tag 028B; HTT, Cor. 2.4.4.4, p. 132; §2.3.10).
- Exponentiation: `Fun(B, X) → Fun(B, S)` is a cartesian fibration with vertexwise cartesian edges (Kerodon,
  Thm 5.2.1.1, tag 01VG; HTT, Prop. 3.1.2.1, p. 151; §1.4.4).
- Existence and uniqueness of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS; §3.1.6); cocartesian
  fibrations over `Δ[1]` are mapping cylinders (Kerodon, Thm 5.2.4.1, tag 024N; §3.2.14).
- Classification of left covering maps: `LCov_C ≃ Fun(hC, Set)` (Kerodon, Cor. 5.2.7.3, tag 027W; §7.2.2).
- Scaffolds are the categorical equivalences `holim→(F) → E` (Kerodon, Thm 5.3.5.7, tag 037Q; HTT,
  Prop. 3.2.2.10, p. 183; §4.3.9) and the classification of cocartesian fibrations over `N(C)` (Kerodon,
  Thm 5.3.5.6, tag 037P; §4.3.12).
- The Quillen equivalences between diagrams of spaces and left fibrations over `N(C)` (Heuts–Moerdijk, Thm C; HTT,
  Prop. 3.2.5.18 (1), p. 203; §4.3.15).
- Relative exponentials `Fun(C/B, D) → Fun(C/B, E)` are cartesian fibrations (Kerodon, Prop. 5.3.6.7, tag 0470;
  HTT, Cor. 3.2.2.12, p. 185; §6.1.5); the universal property of `C ×⃗_D D` (Kerodon, Thm 5.3.7.8, tag 037Z;
  §7.4.9); existence of minimal models (Kerodon, Prop. 5.3.8.11, tag 05PY; HTT, Prop. 2.3.3.8, p. 103; §7.5.6).
- Existence of the cocartesian and cartesian model structures over a marked base, with the cocartesian
  fibrations as fibrant objects over `S^♯` (Nguyen, Thm 4.29; HTT, Prop. 3.1.3.7, p. 157; §5.3.1, §5.3.2).
- A categorical equivalence of bases induces a Quillen equivalence of cocartesian model structures (HTT,
  Prop. 3.3.1.1, p. 204; Nguyen C, Cor. 3.4; §6.2.8).
- Cocartesian fibrations extend along categorical equivalences, are isofibrations and are exponentiable, over
  arbitrary simplicial sets (Kerodon, Prop. 5.6.7.2, tag 029E; Cor. 5.6.7.5, tag 029G; Cor. 5.6.7.6, tag 029H;
  §6.3.1, §6.3.3, §6.3.4).

## Conventions

- **Terminology** is Kerodon's: ∞-category (`SSet.Quasicategory`), isomorphism of an ∞-category
  (`SSet.Edge.IsEquivalence`; HTT: equivalence), isofibration (HTT: categorical fibration), `U`-cartesian and
  `U`-cocartesian edge, weighted nerve (HTT: relative nerve), oriented fiber product. Simplicial sets are
  `SSet.{u}`.
- **Edges.** A morphism is an edge from vertex `0` to vertex `1`. Cartesian edges are tested on the horns
  `Λ[n, n]` with final edge `{n − 1 < n}`, cocartesian edges on the horns `Λ[n, 0]` with initial edge
  `{0 < 1}`. Witness: for the partially ordered set `{x, y, z}` with `x < z`, `y < z` over `[1]` by
  `x, y ↦ 0`, `z ↦ 1`, the edge `y ⟶ z` is cocartesian and not cartesian.
- **Fibrations.** A cartesian fibration has cartesian lifts with prescribed target, a cocartesian fibration has
  cocartesian lifts with prescribed source. Witness: `{y < z} ⊔ {w}` over `[1]` with `y, w ↦ 0`, `z ↦ 1` is a
  cartesian fibration and not a cocartesian fibration.
- **Categories.** Kerodon's `U`-cartesian morphism of a category is Mathlib's
  `CategoryTheory.Functor.IsStronglyCartesian`, and a cartesian fibration of categories is `Functor.IsFibered`;
  Mathlib's `Functor.IsCartesian` is the locally cartesian notion.
- **Duality.** Every statement about cartesian edges and fibrations has a cocartesian dual obtained by passing
  to opposite simplicial sets; each label states one variance and both are targets.
- **Homotopies and transport.** A homotopy parametrized by `K` is a map `K × Δ[1] → E`, parameter first.
  Covariant transport goes from the fiber over the source of an edge to the fiber over its target. Witness: for
  the forgetful functor from pointed sets to sets, transport along `f : X → Y` is the function `f`.
- **Relative join.** In `C ⋆_E D` the simplicial set `C` lies over `0` and `D` over `1`. Witness:
  `Δ[0] ⋆_{Δ[0]} Δ[0] ≅ Δ[1]` with the first factor as the vertex `0`.
- **Categories of elements.** The contravariant category of elements of `F : Cᵒᵖ ⥤ Type` is `(F.Elements)ᵒᵖ`.
  Witness: for a representable presheaf `h_X` it is `Over X`.
- **Homotopy colimit and weighted nerve.** An `n`-simplex of `holim→(F)` is a pair `(σ, τ)` with `τ` a simplex
  of `F(σ(0))`. Witness: for `∅ → Δ[0]` on `[1]` the fiber over `0` is empty. An edge of the weighted nerve
  from `(C, x)` to `(D, y)` is a pair `(f, e : F(f)(x) → y)`. Witness: for the inclusion of the vertex `1` into
  `Δ[1]`, viewed as a diagram on `[1]`, there is one edge `(0, ∗) → (1, 1)` and none `(0, ∗) → (1, 0)`.
- **Transport representations** of cocartesian fibrations over `N(C)` use the coslice categories `C_{C/}`
  (`Under C`). Witness: for the right fibration `{0} ⊆ Δ[1]` the simplicial set
  `Fun_{/Δ[1]}(Δ[1], {0})` is empty while the fiber over `0` is a point.
- **Marked simplicial sets.** `X^♭` has the degenerate edges marked, `X^♯` all edges; `X^♮` denotes a
  cocartesian fibration with its cocartesian edges marked, and a cartesian fibration with its cartesian edges
  marked in statements about cartesian fibrations. Marked left anodyne extensions contain `{0}^♯ → (Δ[1])^♯`
  and correspond to cocartesian fibrations; marked right anodyne extensions contain `{1}^♯ → (Δ[1])^♯` and are
  HTT's marked anodyne morphisms, Tau Ceti's `MarkedSSet.markedAnodyneExtensions`. Witness:
  `MarkedSSet.lastEdgeHornι 0`, a generator of the library class, is `{1}^♯ → (Δ[1])^♯`, which is not marked
  left anodyne.
- **Model structures** are terms `M : HomotopicalAlgebra.ModelCategory C` produced by existence theorems with
  stated classes; no instance is declared. Categorical equivalences, isofibrations and equivalences of inner
  fibrations are defined intrinsically, and the model structures are theorems about them.
- **Locators.** Kerodon is cited by the numbering of the PDF of 2026-06-25 together with the stable tag, as in
  `(Kerodon, Prop. 5.1.4.14, tag 01UL)`. HTT is cited with printed page numbers. `(Cisinski, …)` is Cisinski's
  book, `(Nguyen, …)` is *Covariant & contravariant homotopy theories*, `(Nguyen C, …)` is *A note on
  coCartesian fibrations*, `(Cisinski–Nguyen, …)` is *The universal coCartesian fibration*.
- **Labels.** Labels `L.S.k` are numbered in order of dependency within a section. Within this roadmap a statement is
  cited by its label, as `§1.3.9`. Other Parts are cited by section and Kerodon tag, as
  `Part InfinityCategoryFoundations §5.6 (tag 01BZ)`: the section of that Part which contains the tagged statement.
  Statements of that Part without a Kerodon tag, such as those on the Joyal model structure and on the covariant and
  contravariant model structures, are cited by label, as `Part InfinityCategoryFoundations §7.5.1`.
  ModelCategoryTheory is cited by Part and label.

## Layer 1: Cartesian edges and cartesian fibrations

This layer's targets are the morphism-space criterion for cartesian morphisms (§1.2.1) and the transitivity of
cartesian edges (§1.2.6), the composition theorem for cartesian fibrations with its description of the cartesian edges
(§1.3.11), the characterization of right fibrations as the cartesian fibrations with Kan fibers (§1.3.9), and the
exponentiation theorem: postcomposition `Fun(B, X) → Fun(B, S)` with a cartesian fibration is a cartesian fibration
whose cartesian edges are detected vertexwise (§1.4.4). Every later layer uses them. The order of the sections is the
order in which these proofs use one another. §1.1 gives the elementary calculus of `q`-cartesian and `q`-cocartesian
edges of an arbitrary morphism `q : X ⟶ S`: the definition (§1.1.1), the horn criterion (§1.1.2), isomorphisms
(§1.1.3) and detection over simplices (§1.1.4). §1.2 uses it: the morphism-space criterion §1.2.1 rests on §1.1.1, and
locally cartesian edges (§1.2.7), the base-change invariant notion through which the cartesian edges of a cartesian
fibration are recognized, rest on §1.1.2 and §1.1.3. §1.3 uses §1.2: the definition of cartesian fibrations (§1.3.1)
uses the uniqueness of locally cartesian lifts (§1.2.9), base change (§1.3.3) uses §1.2.7, and the composition theorem
(§1.3.11) uses §1.2.7 and §1.2.9. §1.4 uses §1.2 and §1.3: exponentiation (§1.4.4) follows from the prism lifting
property (§1.4.1) and the functoriality of cartesian lifts in their target (§1.4.2) and the vertexwise criterion
(§1.4.3), together with §1.2.9 and the stability statements §1.3.1, §1.3.6 and §1.3.7.

Every statement has two variances. For `q : X ⟶ S` an edge of `X` is `q`-cocartesian when it is `qᵒᵖ`-cartesian as
an edge of `Xᵒᵖ`, and `q` is a cocartesian fibration when `qᵒᵖ` is a cartesian fibration (Kerodon, Rem. 5.1.0.1,
tag 01T3). Each label below states the cartesian variance in full; the dual statement, obtained by passing to
opposite simplicial sets, is part of the same target.

The layer rests on Tau Ceti's `SSet.Edge.IsCartesian`, `SSet.Edge.IsCoCartesian`, `SSet.CartesianFibration` and
`SSet.CoCartesianFibration` with their horn and mapping-space criteria, on Part InfinityCategoryFoundations (inner,
left and right fibrations, slices and joins, isomorphisms and isofibrations, the Joyal model structure, morphism
spaces), and on the classical notions for categories: a morphism `f` of a category `E` is `U`-cartesian for a
functor `U : E ⥤ C` when composition with `f` exhibits `Hom_E(W, X)` as the pullback of `Hom_E(W, Y)` and `Hom_C(U
W, U X)` over `Hom_C(U W, U Y)` for every `W` (Kerodon, Def. 5.0.0.1, tag 01RF), which is Mathlib's
`CategoryTheory.Functor.IsStronglyCartesian` (dually `IsStronglyCocartesian`), and `U` is a cartesian fibration of
categories when every morphism `X̄ ⟶ U Y` has a `U`-cartesian lift with target `Y` (Kerodon, Def. 5.0.0.3, tag
01RN), which is Mathlib's `CategoryTheory.Functor.IsFibered` (Kerodon, Warning 5.0.0.4, tag 01Q6, records that
other authors say fibration and opfibration). `Fun(K, X)` is the internal hom of `SSet`.

### 1.1 Cartesian edges and their elementary calculus

The notions of this section are Tau Ceti's. The library defines `SSet.Edge.IsCartesian` by the slice condition of
HTT and proves both directions of its equivalence with Kerodon's horn condition; §1.1.2 packages that equivalence,
and the remaining labels complete the elementary calculus of cartesian edges for an arbitrary morphism of
simplicial sets.

**1.1.1.** Define `q`-cartesian and `q`-cocartesian edges (Kerodon, Def. 5.1.1.1, tag 01T5; HTT, Def. 2.4.1.1, p.
115). Let `q : X ⟶ S` be a morphism of simplicial sets and `e : x ⟶ y` an edge of `X`. The edge `e` is
`q`-cartesian when the restriction map `X_{/e} ⟶ X_{/y} ×_{S_{/q(y)}} S_{/q(e)}` is a trivial Kan fibration; it is
`q`-cocartesian when the reversed edge of `Xᵒᵖ` is `qᵒᵖ`-cartesian, equivalently when
`X_{e/} ⟶ X_{x/} ×_{S_{q(x)/}} S_{q(e)/}` is a trivial Kan fibration. These are `SSet.Edge.IsCartesian e q` and
`SSet.Edge.IsCoCartesian e q`; HTT requires `q` to be an inner fibration, Kerodon and the library do not. API:
- opposites: `e` is `q`-cartesian if and only if it is `qᵒᵖ`-cocartesian (Kerodon, Rem. 5.1.1.2, tag 01T6;
  `SSet.Edge.isCoCartesian_iff_isCartesian_opEquiv`), and the property depends only on the underlying 1-simplex
  (`SSet.Edge.IsCartesian.of_edge_eq`);
- every edge is cartesian and cocartesian for an isomorphism (`SSet.Edge.isCartesian_of_isIso`);
- if `q` is a right fibration every edge of `X` is `q`-cartesian, and if `q` is a left fibration every edge is
  `q`-cocartesian (Kerodon, Ex. 5.1.1.3, tag 01T7);
- if `q` restricts to an isomorphism of `X` onto a full simplicial subset of `S`, every edge of `X` is
  `q`-cartesian and `q`-cocartesian (Kerodon, Ex. 5.1.1.5, tag 01T9);
- composition: if `e` is `p`-cartesian for `p : X ⟶ Y` and `p(e)` is `q`-cartesian for `q : Y ⟶ Z`, then `e` is `(q
  ∘ p)`-cartesian (Kerodon, Rem. 5.1.1.6, tag 01TA; `SSet.Edge.IsCartesian.comp`);
- products: for morphisms `q_i : X_i ⟶ S_i` indexed by a set `I` and an edge `e = (e_i)` of `∏ X_i` with every
  `e_i` being `q_i`-cartesian, `e` is `(∏ q_i)`-cartesian (Kerodon, Rem. 5.1.1.7, tag 05PH);
- full simplicial subsets: if `X′ ⊆ X` is full and an edge `e` of `X′` is `q`-cartesian in `X`, then `e` is
  `q|_{X′}`-cartesian (Kerodon, Rem. 5.1.1.8, tag 02R4), by the two preceding bullets on full subsets and
  composition;
- base change: in a pullback square with `f : X′ ⟶ X` over `S′ ⟶ S` and projections `q′`, `q`, an edge `e′` of `X′`
  is `q′`-cartesian whenever `f(e′)` is `q`-cartesian (Kerodon, Rem. 5.1.1.12, tag 01TD;
  `SSet.Edge.IsCartesian.of_isPullback`).

*Needs:* Tau Ceti `SSet.Edge.IsCartesian`, `SSet.Edge.IsCoCartesian`,
`SSet.Edge.isCoCartesian_iff_isCartesian_opEquiv`, `SSet.Edge.IsCartesian.of_edge_eq`,
`SSet.Edge.isCartesian_of_isIso`, `SSet.Edge.IsCartesian.comp`, `SSet.Edge.IsCartesian.of_isPullback`,
`SSet.slice`, `SSet.coslice`, `SSet.slice.restrictionMap`, `SSet.RightFibration`, `SSet.LeftFibration`; Part
InfinityCategoryFoundations §5.1 (tag 01CU).

**1.1.2.** Prove the horn criterion (Kerodon, Prop. 5.1.1.14, tag 01TF), which compares the definition of §1.1.1 with
Kerodon's Def. 5.1.1.1. An edge `e` of `X` is `q`-cartesian if and only if, for every `n ≥ 2`, every lifting problem
of `Λ[n, n] ⟶ X` against `Δ[n] ⟶ S` along `q` whose restriction to the final edge `{n − 1 < n}` of `Λ[n, n]` is `e`
has a solution. Dually `e` is `q`-cocartesian if and only if the same holds for the horns `Λ[n, 0]`, `n ≥ 2`, whose
initial edge `{0 < 1}` is `e`. The route: the two implications are `SSet.Edge.isCartesian_of_hornFilling_last` and
`SSet.Edge.IsCartesian.exists_lift_horn_last` (dually `SSet.Edge.isCoCartesian_of_hornFilling_zero` and
`SSet.Edge.IsCoCartesian.exists_lift_horn_zero`), which rest on the identification of `Λ[n + 2, n + 2] ⊆ Δ[n + 2]`
with the pushout-join of `∂Δ[n] ⊆ Δ[n]` and `{1} ⊆ Δ[1]` (Tau Ceti `SSet.join.preimage_unionJoin_horn_boundary`,
Kerodon tag 018N). The target packages the two library directions as `iff` statements, for cartesian and for
cocartesian edges.

*Needs:* §1.1.1; Tau Ceti `SSet.Edge.isCartesian_of_hornFilling_last`, `SSet.Edge.IsCartesian.exists_lift_horn_last`,
`SSet.Edge.isCoCartesian_of_hornFilling_zero`, `SSet.Edge.IsCoCartesian.exists_lift_horn_zero`.

**1.1.3.** Prove that isomorphisms are the cartesian edges over isomorphisms (Kerodon, Prop. 5.1.1.9, tag 01TB).
Let `q : C ⟶ D` be an inner fibration of ∞-categories and `e : X ⟶ Y` a morphism of `C`. The following are
equivalent: (1) `e` is an isomorphism; (2) `e` is `q`-cartesian and `q(e)` is an isomorphism of `D`; (3) `e` is
`q`-cocartesian and `q(e)` is an isomorphism of `D`. Consequences that are part of the target: for `D = Δ[0]` the
`q`-cartesian edges, the `q`-cocartesian edges and the isomorphisms of `C` coincide (Kerodon, Ex. 5.1.1.4, tag
01T8; `SSet.Edge.isEquivalence_iff_isCartesian`, `SSet.Edge.isEquivalence_iff_isCoCartesian`); every identity
morphism of `C` is `q`-cartesian and `q`-cocartesian (Kerodon, Cor. 5.1.1.10, tag 01TC); if `D` is a Kan complex,
then `e` is an isomorphism if and only if it is `q`-cartesian, if and only if it is `q`-cocartesian (Kerodon, Cor.
5.1.1.11, tag 023H). Isomorphisms are Tau Ceti's `SSet.Edge.IsEquivalence`. The route: (1) ⇒ (2) is the lifting of
outer horns with invertible final edge along an inner fibration of ∞-categories (Part InfinityCategoryFoundations
§7.1, tag 01H0) read through §1.1.2; for (2) ⇒ (1), `q(e)` is cartesian for `D ⟶ Δ[0]` by the library theorem, so
`e` is cartesian for `C ⟶ Δ[0]` by composition (§1.1.1), hence an isomorphism. The Kan case uses
`SSet.Edge.isEquivalence_of_kanComplex`.

*Needs:* §1.1.1, §1.1.2; Tau Ceti `SSet.Edge.IsEquivalence`, `SSet.Edge.isEquivalence_iff_isCartesian`,
`SSet.Edge.isEquivalence_iff_isCoCartesian`, `SSet.Edge.isEquivalence_of_kanComplex`; Part
InfinityCategoryFoundations §7.1 (tags 019F, 01H0).

**1.1.4.** Prove that cartesian edges are detected after base change to simplices (Kerodon, Rem. 5.1.1.13, tag
01TE). For `q : X ⟶ S` and an edge `e` of `X` the following are equivalent: (1) `e` is `q`-cartesian; (2) for every
pullback square with `f : X′ ⟶ X` over `S′ ⟶ S` and every edge `e′` of `X′` with `f(e′) = e`, the edge `e′` is
cartesian for `X′ ⟶ S′`; (3) the same for the squares with `S′ = Δ[n]` a standard simplex. The route: (1) ⇒ (2) is
base change (§1.1.1); (3) ⇒ (1) by §1.1.2, since a lifting problem for `Λ[n, n] ⊆ Δ[n]` against `q` is a lifting
problem against the pullback of `q` along the given simplex `Δ[n] ⟶ S`.

*Needs:* §1.1.1, §1.1.2.

**1.1.5.** Prove that cartesian edges lift to coslices (Kerodon, Cor. 5.1.1.15, tag 01TG). Let `q : X ⟶ S` and
`f : K ⟶ X` be morphisms of simplicial sets and `q′ : X_{f/} ⟶ S_{(q∘f)/}` the induced morphism. If `ē` is an edge of
`X_{f/}` whose image `e` in `X` is `q`-cartesian, then `ē` is `q′`-cartesian. The route (Kerodon's): the map of
§1.1.1 for `ē` and `q′` is the map induced on coslices under `K ⟶ X_{/e}` by the trivial Kan fibration
`X_{/e} ⟶ X_{/y} ×_{S_{/q(y)}} S_{/q(e)}`, and coslices of trivial Kan fibrations are trivial Kan fibrations (Part
InfinityCategoryFoundations §5.6, tag 01NT).

*Needs:* §1.1.1; Tau Ceti `SSet.coslice`; Part InfinityCategoryFoundations §5.6 (tag 01NT).

**1.1.6.** Prove the relative lifting criterion (Kerodon, Cor. 5.1.1.16, tag 01TH; Rem. 5.1.1.17, tag 01TJ). Let `q
: X ⟶ S` and `e : x ⟶ y` an edge of `X`. For a morphism `f : B ⟶ X` and a simplicial subset `A ⊆ B` put
`Y = X_{f|A/} ×_{S_{(q∘f|A)/}} S_{(q∘f)/}`, so that the restriction `X_{f/} ⟶ X` factors as `θ : X_{f/} ⟶ Y` followed by
`ρ : Y ⟶ X`. Then `e` is `q`-cartesian if and only if, for all such `f` and `A`, every lifting problem of
`{1} ⟶ X_{f/}` against an edge `e′ : Δ[1] ⟶ Y` with `ρ(e′) = e` along `θ` has a solution; and it suffices to test the
pairs `(B, A) = (Δ[n], ∂Δ[n])`, `n ≥ 0`. The route: by the adjunction between joins and slices, such a problem is a
lifting problem of `A ⊆ B` against the map of §1.1.1, which is a trivial Kan fibration exactly when it lifts
against all monomorphisms, equivalently against the boundary inclusions (`SSet.rlp_monomorphisms`).

*Needs:* §1.1.1; Tau Ceti `SSet.slice.homEquiv`, `SSet.coslice`; Mathlib `SSet.rlp_monomorphisms`.

### 1.2 The morphism-space criterion, transitivity and locally cartesian edges

This section proves the morphism-space criterion (§1.2.1): for an inner fibration of ∞-categories the cartesian
morphisms are those for which composition induces homotopy pullback squares of morphism spaces. The library proves the
criterion with right-pinched morphism spaces
(`SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison`), and §1.2.1 is Kerodon's form. Its
consequences are the comparison with Mathlib's `IsStronglyCartesian` (§1.2.2), the criterion over a partially ordered
set, the two-out-of-three property, invariance under isomorphism and transitivity (§1.2.3 to §1.2.6). Being cartesian
is inherited by base changes of an edge but is not reflected by them; the base-change invariant notion is that of a
locally cartesian edge (§1.2.7), which only involves the pullback of `q` along the edge `q(e)`. Its two-out-of-three
property, the uniqueness of locally cartesian lifts and the morphism-space criterion for locally cartesian edges
(§1.2.8 to §1.2.12) are what §1.3 uses to recognize the cartesian edges of a cartesian fibration, and what Layer 2
uses for locally cartesian fibrations and the fiberwise criteria.

**1.2.1.** Prove the morphism-space criterion (Kerodon, Prop. 5.1.2.1, tag 01TL). Let `q : C ⟶ D` be an inner
fibration of ∞-categories and `g : Y ⟶ Z` a morphism of `C` with image `ḡ : Ȳ ⟶ Z̄`. For an object `X` of `C` with
image `X̄`, let `Hom_C(X, Y, Z)` be the Kan complex of 2-simplices with vertices `X, Y, Z` (Part
InfinityCategoryFoundations §10.4, tag 01PG), and consider the commutative square of Kan complexes with upper row
`Hom_C(X, Y, Z) ×_{Hom_C(Y, Z)} {g} ⟶ Hom_C(X, Z)` (restriction to the long edge), lower row the same for `D` and
`ḡ`, and vertical maps induced by `q`. Then `g` is `q`-cartesian if and only if this square is a homotopy pullback
square for every object `X` of `C`. Dually `g` is `q`-cocartesian if and only if for every object `W` the square
with upper row `{g} ×_{Hom_C(Y, Z)} Hom_C(Y, Z, W) ⟶ Hom_C(Y, W)` is a homotopy pullback square. The route: the
library theorem `SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison` states the
criterion for the square of right-pinched spaces `{X} ×_C C_{/g} ⟶ {X} ×_C C_{/Z}` over the corresponding square
for `D`, whose right vertical map is a Kan fibration; the maps `{X} ×_C C_{/g} ⟶ Hom_C(X, Y, Z) ×_{Hom_C(Y, Z)} {g}`
of Kerodon's proof and the right-pinch inclusions `{X} ×_C C_{/Z} ⟶ Hom_C(X, Z)` are homotopy equivalences
(Part InfinityCategoryFoundations §10.4, tags 01L5, 01PL) and form a natural transformation of squares,
so homotopy invariance of homotopy pullback squares (Part InfinityCategoryFoundations §2.1, tag 0111) transfers the
criterion.

*Needs:* §1.1.1; Tau Ceti `SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison`,
`SSet.Edge.isCoCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison`,
`SSet.rightMappingSpace.postcompSpace.relativeComparison`; Part
InfinityCategoryFoundations §2.1 (tags 010L, 0111), §10.4 (tags 01L2, 01L5, 01PG, 01PL).

**1.2.2.** Prove the comparison with cartesian morphisms of categories (Kerodon, Cor. 5.1.2.2, tag 01TN). Let `q :
C ⥤ D` be a functor between categories and `g : Y ⟶ Z` a morphism of `C`. Then `g` is `q`-cartesian in the sense of
Kerodon, Def. 5.0.0.1 (tag 01RF), that is `q.IsStronglyCartesian (q.map g) g`, if and only if the edge `g` of
`N(C)` is `N(q)`-cartesian. The dual statement, with `IsStronglyCocartesian` and `N(q)`-cocartesian edges, is
supplied by `CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian` and
`CategoryTheory.nerve.isStronglyCocartesian_of_isCoCartesian_edgeMk`. The route: apply the supplied dual statement
to `qᵒᵖ`, using `CategoryTheory.Functor.isStronglyCartesian_op_iff` (Tau Ceti,
`TauCeti/CategoryTheory/FiberedCategory/Opposite.lean`) and the
identification of `N(Cᵒᵖ)` with `N(C)ᵒᵖ`.

*Needs:* §1.1.1; Mathlib `CategoryTheory.Functor.IsStronglyCartesian`, `IsStronglyCocartesian`,
`CategoryTheory.nerve`, `CategoryTheory.nerveMap`; Tau Ceti
`CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian`,
`CategoryTheory.nerve.isStronglyCocartesian_of_isCoCartesian_edgeMk`,
`CategoryTheory.Functor.isStronglyCartesian_op_iff`.

**1.2.3.** Prove the criterion over a partially ordered set (Kerodon, Cor. 5.1.2.3, tag 01TQ). Let `Q` be a
partially ordered set, `q : C ⟶ N(Q)` an inner fibration (so `C` is an ∞-category) and `g : Y ⟶ Z` a morphism of
`C`. Then `g` is `q`-cartesian if and only if, for every object `X` of `C` with `q(X) ≤ q(Y)`, composition with the
homotopy class of `g` is an isomorphism `Hom_C(X, Y) ⟶ Hom_C(X, Z)` in the homotopy category of Kan complexes (Part
InfinityCategoryFoundations §10.4, tag 01TP). The route: §1.2.1; the lower row of the square is a map between
spaces that are empty when `q(X) ≰ q(Y)` and are `Δ[0]` otherwise, so the square is a homotopy pullback exactly
when its upper row is a homotopy equivalence (Part InfinityCategoryFoundations §2.1, tag 010Q).

*Needs:* §1.2.1; Part InfinityCategoryFoundations §2.1 (tag 010Q), §10.4 (tags 01PL, 01TP).

**1.2.4.** Prove the two-out-of-three property for composites (Kerodon, Cor. 5.1.2.4, tag 01TS). Let `q : C ⟶ D` be
an inner fibration of ∞-categories and `σ` a 2-simplex of `C` with edges `f : X ⟶ Y`, `g : Y ⟶ Z` and `h : X ⟶ Z`.
If `g` is `q`-cartesian, then `f` is `q`-cartesian if and only if `h` is `q`-cartesian. Dually, if `f` is
`q`-cocartesian, then `g` is `q`-cocartesian if and only if `h` is. In particular `q`-cartesian morphisms are
closed under composition. The route (Kerodon's): §1.2.1 for `f`, `g`, `h` and each object `W`, comparing the three
squares through the spaces `Hom_C(W, X, Y, Z) ×_{Hom_C(X, Y, Z)} {σ}` (Part InfinityCategoryFoundations §10.4, tag
01PL) and applying transitivity and homotopy invariance of homotopy pullback squares (Part
InfinityCategoryFoundations §2.1, tags 0110, 0111).

*Needs:* §1.2.1; Part InfinityCategoryFoundations §2.1 (tags 0110, 0111), §10.4 (tag 01PL).

**1.2.5.** Prove invariance under isomorphism of arrows (Kerodon, Cor. 5.1.2.5, tag 01TT). Let `q : C ⟶ D` be an
inner fibration of ∞-categories and `f`, `f′` morphisms of `C` that are isomorphic as objects of `Fun(Δ[1], C)`.
Then `f` is `q`-cartesian if and only if `f′` is, and `f` is `q`-cocartesian if and only if `f′` is. The route: an
isomorphism in `Fun(Δ[1], C)` is a square `Δ[1] × Δ[1] ⟶ C` whose two other sides are isomorphisms, hence
`q`-cartesian and `q`-cocartesian (§1.1.3); apply §1.2.4 to its two triangles.

*Needs:* §1.1.3, §1.2.4; Part InfinityCategoryFoundations §7.2 (tag 023A).

**1.2.6.** Prove transitivity (Kerodon, Cor. 5.1.2.6, tag 01TU). Let `p : C ⟶ D` and `q : D ⟶ E` be inner
fibrations of simplicial sets and `e` an edge of `C` such that `p(e)` is `q`-cartesian. Then `e` is `p`-cartesian
if and only if it is `(q ∘ p)`-cartesian. Dually for cocartesian edges. The route: by §1.1.4 for `q ∘ p` and for
`p`, and base change of `p(e)` (§1.1.1), reduce to `E = Δ[n]`, where `C` and `D` are ∞-categories; then §1.2.1 for
`p`, `q` and `q ∘ p` and transitivity of homotopy pullback squares (Part InfinityCategoryFoundations §2.1, tag
0110).

*Needs:* §1.1.1, §1.1.4, §1.2.1; Part InfinityCategoryFoundations §2.1 (tag 0110), §5.1 (tag 01BJ).

**1.2.7.** Define locally `q`-cartesian and locally `q`-cocartesian edges (Kerodon, Def. 5.1.3.1, tag 01TX). Let `q
: X ⟶ S` be a morphism of simplicial sets and `e` an edge of `X` with image `ē = q(e)`. Let `q′ : X_ē ⟶ Δ[1]` be
the pullback of `q` along `ē : Δ[1] ⟶ S`, and `ẽ` the unique edge of `X_ē` over the nondegenerate edge of `Δ[1]`
with image `e` in `X`. The edge `e` is locally `q`-cartesian when `ẽ` is `q′`-cartesian, and locally
`q`-cocartesian when `ẽ` is `q′`-cocartesian. The definition is stated for Mathlib's chosen pullback together with
the lemma that any `IsPullback` square over `ē` computes it. Equivalently, `e` is locally `q`-cartesian when, in
every pullback square of `q` along `ē`, every edge over `e` is cartesian: if `ē` is nondegenerate this is the edge
`ẽ`, and if `ē` is degenerate at a vertex `s` the pullback is `Δ[1] × X_s` and each of the three edges over `e`
is cartesian exactly when `e` is cartesian for `X_s ⟶ Δ[0]`. The suggested Lean form `IsLocallyCartesian` takes
this second form. API:
- opposites: `e` is locally `q`-cartesian if and only if it is locally `qᵒᵖ`-cocartesian (Kerodon, Rem. 5.1.3.2,
  tag 01TY);
- every `q`-cartesian edge is locally `q`-cartesian (Kerodon, Rem. 5.1.3.3, tag 01U0), by base change (§1.1.1);
- cones: if `S` is isomorphic to a left cone `Δ[0] ⋆ K` and `q` carries the source of `e` to the cone point, then
  `e` is `q`-cartesian if and only if it is locally `q`-cartesian; dually for a right cone `L ⋆ Δ[0]`, the target
  of `e` and cocartesian edges (Kerodon, Rem. 5.1.3.4, tag 01U1). In particular over `S = Δ[1]` an edge lying over
  the nondegenerate edge is cartesian if and only if it is locally cartesian, and over `S = Δ[0]` every edge has
  this property;
- base change: in a pullback square with `f : X′ ⟶ X` over `S′ ⟶ S`, an edge `e′` of `X′` is locally `q′`-cartesian
  if and only if `f(e′)` is locally `q`-cartesian (Kerodon, Rem. 5.1.3.5, tag 01U2);
- degenerate images: if `q(e) = id_s` is degenerate and the fiber `X_s` is an ∞-category (for instance `q` an inner
  fibration), then `e` is locally `q`-cartesian if and only if it is locally `q`-cocartesian, if and only if it is
  an isomorphism of `X_s` (Kerodon, Ex. 5.1.3.6, tag 01U3), by base change to `{s}`, the cone bullet and §1.1.3.
The route for the cone bullet: by §1.1.2 it suffices to solve lifting problems for `Λ[n, n] ⊆ Δ[n]` whose final
edge is `e`; the simplex `Δ[n] ⟶ Δ[0] ⋆ K` sends the vertices `0, …, n − 1` to the cone point or factors through a
simplex of the form `Δ[0] ⋆ τ`, and in both cases the problem is the image of a lifting problem for the pullback of
`q` along `ē`, in which the vertices `0, …, n − 1` lie over `0` and `n` lies over `1`.

*Needs:* §1.1.1, §1.1.2, §1.1.3; Tau Ceti `SSet.fiber`, `SSet.join`; Mathlib `CategoryTheory.IsPullback`.

**1.2.8.** Prove the two-out-of-three property for locally cartesian edges (Kerodon, Prop. 5.1.3.7, tag 01U4). Let
`q : X ⟶ S` be an inner fibration of simplicial sets and `σ` a 2-simplex of `X` with edges `f : x ⟶ y`, `g : y ⟶
z`, `h : x ⟶ z`. If `g` is `q`-cartesian, then `f` is locally `q`-cartesian if and only if `h` is locally
`q`-cartesian. Dually, if `f` is `q`-cocartesian, then `g` is locally `q`-cocartesian if and only if `h` is. The
route: replace `q` by its pullback along `q(σ) : Δ[2] ⟶ S` (§1.1.1, §1.2.7); over `Δ[2]`, a left cone with cone
point `0 = q(x)`, the edges `f` and `h` are locally cartesian if and only if cartesian (§1.2.7), and §1.2.4
applies.

*Needs:* §1.1.1, §1.2.4, §1.2.7.

**1.2.9.** Prove uniqueness of locally cartesian lifts (Kerodon, Rem. 5.1.3.8, tag 01U5). Let `q : X ⟶ S` be an
inner fibration, `g : y ⟶ z` a locally `q`-cartesian edge and `h : x ⟶ z` an edge with `q(h) = q(g)`; put `s = q(x)
= q(y)`. Then there is a 2-simplex `σ` of `X` with `d₀σ = g`, `d₁σ = h` and `q(σ) = s₀(q(g))`, and for every such
`σ` the edge `f = d₂σ` of the ∞-category `X_s` is an isomorphism of `X_s` if and only if `h` is locally
`q`-cartesian. The dual statement concerns locally `q`-cocartesian edges with a common source; for `q`-cocartesian
edges its existence clause and the implication from two cocartesian edges to an isomorphism are
`SSet.Edge.IsCoCartesian.exists_compStruct`, `SSet.Edge.IsCoCartesian.isEquivalence_of_compStruct` and
`SSet.Edge.IsCoCartesian.exists_isEquivalence`. The route: pull back along `q(g) : Δ[1] ⟶ S`, where `g` is
cartesian, so that `σ` exists by §1.1.2 with `n = 2`; `f` is an isomorphism of `X_s` if and only if it is locally
cartesian (§1.2.7), and §1.2.8 concludes.

*Needs:* §1.1.2, §1.2.7, §1.2.8; Tau Ceti `SSet.fiber`, `SSet.Edge.IsCoCartesian.exists_compStruct`,
`SSet.Edge.IsCoCartesian.isEquivalence_of_compStruct`, `SSet.Edge.IsCoCartesian.exists_isEquivalence`; Mathlib
`SSet.Edge.CompStruct`.

**1.2.10.** Prove that a locally cartesian edge is cartesian when a cartesian lift exists (Kerodon, Cor. 5.1.3.9,
tag 01U6). Let `q : X ⟶ S` be an inner fibration, `z` a vertex of `X` and `ē : s ⟶ q(z)` an edge of `S` which
admits a `q`-cartesian lift `g : y ⟶ z`. Then every locally `q`-cartesian edge `h : x ⟶ z` with `q(h) = ē` is
`q`-cartesian. The route: by §1.1.4 reduce to `S = Δ[n]`, so that `X` is an ∞-category; by §1.2.9 `h` is a
composite of `g` with an isomorphism `f` of `X_s`, which is an isomorphism of `X` and hence `q`-cartesian (§1.1.3);
conclude with §1.2.4.

*Needs:* §1.1.3, §1.1.4, §1.2.4, §1.2.9.

**1.2.11.** Construct the composition law of relative morphism spaces (Kerodon, Notation 5.1.3.10, tag 01U7). Let `q
: X ⟶ S` be an inner fibration, `y`, `z` vertices of `X` over `s`, `t`, and `ē : s ⟶ t` an edge of `S`. Write
`Hom_X(y, z)_ē = Hom_X(y, z) ×_{Hom_S(s, t)} {ē}` for the relative morphism space (Part InfinityCategoryFoundations
§10.1, tag 01P2; its right-pinched model is Tau Ceti's `SSet.rightMappingSpaceOver`). For a vertex `x` of `X_s`,
restriction along `Λ[2, 1] ⊆ Δ[2]` is a trivial Kan fibration `θ : Hom_X(x, y, z) ×_{Hom_S(s, s, t)} {s₀ē} ⟶ Hom_X(y, z)_ē × Hom_{X_s}(x, y)`,
and composing a homotopy inverse of `θ` with the restriction to the long edge
gives a morphism `∘ : Hom_X(y, z)_ē × Hom_{X_s}(x, y) ⟶ Hom_X(x, z)_ē` in the homotopy category of Kan complexes.
For an edge `e : y ⟶ z` over `ē` its restriction to `{e} × Hom_{X_s}(x, y)` is the map `[e] ∘ − : Hom_{X_s}(x, y) ⟶ Hom_X(x, z)_ē`,
well defined up to homotopy. API: for `S = Δ[0]` this is the composition law of the ∞-category `X`
(Part InfinityCategoryFoundations §10.4, tag 01TP); the construction is compatible with base change along `S′ ⟶ S`;
the dual law `Hom_{X_t}(z, w) × Hom_X(y, z)_ē ⟶ Hom_X(y, w)_ē`.

*Needs:* Tau Ceti `SSet.fiber`, `SSet.rightMappingSpaceOver`; Part InfinityCategoryFoundations §10.1 (tags 01P2,
01P8), §10.4 (tags 01PG, 01PK).

**1.2.12.** Prove the morphism-space criterion for locally cartesian edges (Kerodon, Prop. 5.1.3.11, tag 01U8). Let
`q : X ⟶ S` be an inner fibration and `e : y ⟶ z` an edge of `X` with image `ē : s ⟶ t`. Then `e` is locally
`q`-cartesian if and only if, for every object `x` of the ∞-category `X_s`, the map `[e] ∘ − : Hom_{X_s}(x, y) ⟶ Hom_X(x, z)_ē`
of §1.2.11 is an isomorphism in the homotopy category of Kan complexes. The route: pull back along
`ē` to reduce to `S = Δ[1]` and `ē` the nondegenerate edge, where locally cartesian means cartesian (§1.2.7) and
the statement is §1.2.3 for `Q = [1]`.

*Needs:* §1.2.3, §1.2.7, §1.2.11.

### 1.3 Cartesian fibrations: stability and relation to right fibrations

Cartesian and cocartesian fibrations are Tau Ceti's `SSet.CartesianFibration` and `SSet.CoCartesianFibration`. The
library proves stability under isomorphisms, base change and composition; this section adds the description of the
cartesian edges in each construction and the remaining stability properties.

**1.3.1.** Define cartesian and cocartesian fibrations (Kerodon, Def. 5.1.4.1, tag 01UA). A morphism `q : X ⟶ S` of
simplicial sets is a cartesian fibration when it is an inner fibration and, for every edge `ē : s ⟶ t` of `S` and
every vertex `z` of `X` with `q(z) = t`, there is a `q`-cartesian edge `e : y ⟶ z` with `q(e) = ē`. It is a
cocartesian fibration when it is an inner fibration and, for every `ē : s ⟶ t` and every vertex `y` with `q(y) =
s`, there is a `q`-cocartesian edge `e : y ⟶ z` with `q(e) = ē`. These are `SSet.CartesianFibration q` and
`SSet.CoCartesianFibration q`. API:
- opposites: `q` is a cartesian fibration if and only if `qᵒᵖ` is a cocartesian fibration (Kerodon, Rem. 5.1.4.4,
  tag 01UD);
- isomorphisms are cartesian and cocartesian fibrations (`SSet.CartesianFibration.of_isIso`);
- `X ⟶ Δ[0]` is a cartesian fibration if and only if it is a cocartesian fibration, if and only if `X` is an
  ∞-category (Kerodon, Ex. 5.1.4.3, tag 01UC), the lifts of the degenerate edge being identities (§1.1.3);
- if `q` is a cartesian fibration, an edge of `X` is `q`-cartesian if and only if it is locally `q`-cartesian
  (Kerodon, Rem. 5.1.4.5, tag 01UE), by §1.2.10;
- products: for cartesian fibrations `q_i : X_i ⟶ S_i` indexed by a set, `∏ q_i` is a cartesian fibration, and an
  edge of `∏ X_i` is cartesian if and only if each of its components is (Kerodon, Rem. 5.1.4.7, tag 05PJ); the
  lifts come from §1.1.1; conversely a cartesian edge `e` and a componentwise cartesian lift `e′` of its image with
  the same target differ by an isomorphism `f` of a fiber of `∏ q_i` (§1.2.9), the components of `f` are
  isomorphisms of the fibers of the `q_i`, so each component of `e` is locally `q_i`-cartesian (§1.2.9) and hence
  `q_i`-cartesian by the preceding bullet.

*Needs:* §1.1.1, §1.1.3, §1.2.9, §1.2.10; Tau Ceti `SSet.CartesianFibration`, `SSet.CoCartesianFibration`,
`SSet.CartesianFibration.of_isIso`; Mathlib `SSet.InnerFibration`.

**1.3.2.** Prove the comparison with cartesian fibrations of categories (Kerodon, Ex. 5.1.4.2, tag 01UB). Let `q :
C ⥤ D` be a functor between categories. Then `N(q) : N(C) ⟶ N(D)` is a cartesian fibration of simplicial sets if
and only if `q` is a cartesian fibration of categories (Kerodon, Def. 5.0.0.3, tag 01RN), that is, every morphism
`X̄ ⟶ q(Y)` of `D` has a `q`-cartesian lift with target `Y`; this condition is equivalent to `q.IsFibered`. The
dual statement is `CategoryTheory.nerve.coCartesianFibration_nerveMap_iff`. The route: the nerve of a functor is an
inner fibration, and cartesian edges of the nerve are the cartesian morphisms by §1.2.2.

*Needs:* §1.2.2, §1.3.1; Mathlib `CategoryTheory.Functor.IsFibered`, `CategoryTheory.Functor.IsStronglyCartesian`;
Tau Ceti `CategoryTheory.nerve.coCartesianFibration_nerveMap_iff`; Part
InfinityCategoryFoundations §4.1 (tag 0157).

**1.3.3.** Prove stability under base change, with cartesian edges (Kerodon, Rem. 5.1.4.6, tag 01UF). In a pullback
square of simplicial sets with `f : X′ ⟶ X` over `S′ ⟶ S` and projections `q′`, `q`, if `q` is a cartesian
fibration then `q′` is a cartesian fibration, and an edge `e′` of `X′` is `q′`-cartesian if and only if `f(e′)` is
`q`-cartesian. The route: the first clause is `SSet.CartesianFibration.of_isPullback`; for the second, cartesian
and locally cartesian edges agree for `q` and `q′` (§1.3.1) and locally cartesian edges are invariant under base
change (§1.2.7).

*Needs:* §1.2.7, §1.3.1; Tau Ceti `SSet.CartesianFibration.of_isPullback`, `SSet.CoCartesianFibration.of_isPullback`.

**1.3.4.** Prove that cartesian fibrations are detected over simplices (Kerodon, Prop. 5.1.4.8, tag 023J). A
morphism `q : X ⟶ S` of simplicial sets is a cartesian fibration if and only if, for every simplex `σ : Δ[n] ⟶ S`,
the projection `Δ[n] ×_S X ⟶ Δ[n]` is a cartesian fibration. The route: one direction is §1.3.3. Conversely `q` is
an inner fibration (Part InfinityCategoryFoundations §5.1, tag 01BL); the case `n = 1` gives locally `q`-cartesian
lifts of all edges; and every locally `q`-cartesian edge is `q`-cartesian by §1.1.4, since its base changes to
simplices are locally cartesian (§1.2.7), hence cartesian (§1.3.1).

*Needs:* §1.1.4, §1.2.7, §1.3.1, §1.3.3; Part InfinityCategoryFoundations §5.1 (tag 01BL).

**1.3.5.** Prove that a cartesian fibration of ∞-categories is an isofibration (Kerodon, Prop. 5.1.4.9, tag 01UG).
Let `q : C ⟶ D` be a cartesian fibration of ∞-categories. Then every isomorphism `X̄ ⟶ q(Y)` of `D` lifts to an
isomorphism of `C` with target `Y`; dually a cocartesian fibration of ∞-categories lifts isomorphisms with
prescribed source. Hence `q` is an isofibration, that is `SSet.CategoricalFibration q`. The route: a `q`-cartesian
lift of an isomorphism is an isomorphism (§1.1.3); the two lifting conditions for an inner fibration of
∞-categories are equivalent (Part InfinityCategoryFoundations §7.1, tag 01EV). The statement for cartesian
fibrations over an arbitrary simplicial set (Kerodon, Rem. 5.1.4.10, tag 01UH) is §6.3.3; nothing before Layer 6
uses it, and the weaker lifting property that they use over an arbitrary base is §1.3.18.

*Needs:* §1.1.3, §1.3.1; Tau Ceti `SSet.CategoricalFibration`; Part InfinityCategoryFoundations §7.1 (tags 01ES,
01EV).

**1.3.6.** Prove the description of cartesian edges over degenerate edges (Kerodon, Prop. 5.1.4.12, tag 01UJ). Let
`q : X ⟶ S` be a cartesian fibration and `e` an edge of `X` with `q(e) = id_s` degenerate. Then `e` is
`q`-cartesian if and only if it is an isomorphism of the ∞-category `X_s`. The route: §1.2.7 (degenerate images)
and §1.3.1.

*Needs:* §1.2.7, §1.3.1.

**1.3.7.** Prove the two-out-of-three property in a cartesian fibration (Kerodon, Prop. 5.1.4.13, tag 01UK). Let `q
: X ⟶ S` be a cartesian fibration and `σ` a 2-simplex of `X` with edges `f : x ⟶ y`, `g : y ⟶ z`, `h : x ⟶ z`. If
`g` is `q`-cartesian, then `f` is `q`-cartesian if and only if `h` is. The route: §1.2.8 and §1.3.1.

*Needs:* §1.2.8, §1.3.1.

**1.3.8.** Prove that over a Kan complex the cartesian fibrations are the isofibrations (Kerodon, Cor. 5.1.4.11,
tag 023K). Let `q : X ⟶ S` be a morphism of simplicial sets with `S` a Kan complex. The following are equivalent:
(1) `q` is an isofibration of ∞-categories; (2) `q` is a cartesian fibration; (3) `q` is a cocartesian fibration.
In that case the `q`-cartesian edges, the `q`-cocartesian edges and the isomorphisms of `X` coincide. The route:
(2) ⇒ (1) is §1.3.5; for (1) ⇒ (2) every edge of `S` is an isomorphism, lifts to an isomorphism of `X`, and
isomorphisms are `q`-cartesian by §1.1.3.

*Needs:* §1.1.3, §1.3.5; Mathlib `SSet.KanComplex`; Tau Ceti `SSet.Edge.isEquivalence_of_kanComplex`.

**1.3.9.** Prove the characterization of right fibrations (Kerodon, Prop. 5.1.4.15, tag 01UM). For a morphism `q :
X ⟶ S` of simplicial sets the following are equivalent: (1) `q` is a right fibration; (2) `q` is a cartesian
fibration and every edge of `X` is `q`-cartesian; (3) `q` is a cartesian fibration and every fiber `X_s` is a Kan
complex. Dually for left fibrations and cocartesian fibrations. For the nerve of a functor `q : C ⥤ D` between
categories this reads, with §1.3.2 (Kerodon, Exercise 5.0.0.6, tag 023F): `q` is a fibration in groupoids if and
only if it is a cartesian fibration of categories all of whose morphisms are `q`-cartesian, if and only if it is a
cartesian fibration of categories whose fibers are groupoids. The route: (1) ⇔ (2) by §1.1.2 and the definition of
right fibrations by the horns `Λ[n, i]`, `0 < i ≤ n`; (2) ⇒ (3) by §1.3.6 and the fact that an ∞-category all of
whose morphisms are isomorphisms is a Kan complex (Part InfinityCategoryFoundations §7.1, tag 019D); (3) ⇒ (2): an
edge `h` factors as a cartesian lift `g` of `q(h)` composed with an edge `f` of a fiber (§1.1.2), `f` is an
isomorphism of the fiber, so `h` is locally cartesian by §1.2.9 and cartesian by §1.3.1.

*Needs:* §1.1.2, §1.2.9, §1.3.1, §1.3.6; Tau Ceti `SSet.RightFibration`, `SSet.LeftFibration`,
`SSet.fiber.kanComplex_of_rightFibration`; Part InfinityCategoryFoundations §7.1 (tag 019D).

**1.3.10.** Prove that the cartesian edges span a right fibration (Kerodon, Cor. 5.1.4.16, tag 01UN). Let `q : X ⟶
S` be a cartesian fibration and `X′ ⊆ X` the simplicial subset of the simplices all of whose edges are
`q`-cartesian. Then `q|_{X′} : X′ ⟶ S` is a right fibration. For `S = Δ[0]` this recovers that the core of an
∞-category is a Kan complex (`SSet.core`). Dually the cocartesian edges of a cocartesian fibration span a left
fibration. The route: a horn `Λ[n, i] ⟶ X′`, `0 < i ≤ n`, over a simplex of `S` has a filler in `X` because `q` is
an inner fibration (`i < n`), because `q` has cartesian lifts (`n = 1`), or by §1.1.2 (`i = n ≥ 2`); the filler
lies in `X′` since for `n ≥ 3` all its edges are in the horn and for `n = 2` by §1.3.7.

*Needs:* §1.1.2, §1.3.1, §1.3.7; Mathlib `SSet.Subcomplex`; Tau Ceti `SSet.RightFibration`, `SSet.core`.

**1.3.11.** Prove the composition theorem (Kerodon, Prop. 5.1.4.14, tag 01UL). Let `p : X ⟶ Y` and `q : Y ⟶ Z` be
cartesian fibrations. Then `q ∘ p` is a cartesian fibration, and an edge `e` of `X` is `(q ∘ p)`-cartesian if and
only if `e` is `p`-cartesian and `p(e)` is `q`-cartesian. The route: the first clause and the "if" part are
`SSet.CartesianFibration.comp` and `SSet.Edge.IsCartesian.comp`. For "only if", compare a `(q ∘ p)`-cartesian edge
`f` with a lift `e` of `(q ∘ p)(f)` that is `p`-cartesian over a `q`-cartesian edge: by §1.2.9 they differ by an
isomorphism `g` of a fiber of `q ∘ p`; `g` is cartesian for the map of fibers (§1.1.3), hence locally `p`-cartesian
(§1.2.7) and `p`-cartesian (§1.3.1), and `p(g)` is `q`-cartesian by §1.3.6; conclude with §1.3.7 for `p` and for
`q`.

*Needs:* §1.1.3, §1.2.7, §1.2.9, §1.3.1, §1.3.6, §1.3.7; Tau Ceti `SSet.CartesianFibration.comp`,
`SSet.CoCartesianFibration.comp`, `SSet.Edge.IsCartesian.comp`.

**1.3.12.** Prove stability under passage to full simplicial subsets (Kerodon, Prop. 5.1.4.17, tag 02R5). Let `q :
X ⟶ S` be a cartesian fibration and `X′ ⊆ X` a full simplicial subset such that for every vertex `y` of `X′` and
every edge `ē : s ⟶ q(y)` of `S` there is a `q`-cartesian edge `e : x ⟶ y` over `ē` with `x` in `X′`. Then
`q′ = q|_{X′}` is a cartesian fibration, and an edge of `X′` is `q′`-cartesian if and only if it is `q`-cartesian. The
route: `X′ ⊆ X` is an inner fibration; `q`-cartesian edges of `X′` are `q′`-cartesian (§1.1.1), which gives the
lifts; a `q′`-cartesian edge differs from such a lift by an isomorphism of a fiber of `q′` (§1.2.9), which is an
isomorphism of the fiber of `q`, and §1.3.6, §1.3.7 conclude.

*Needs:* §1.1.1, §1.2.9, §1.3.6, §1.3.7; Tau Ceti `SSet.fullEnhancedSubcategory`; Part InfinityCategoryFoundations
§5.1 (tag 01CU).

**1.3.13.** Prove stability under slices (Kerodon, Prop. 5.1.4.18, tag 01UP). Let `q : X ⟶ S` be a cartesian
fibration and `f : K ⟶ X` a morphism of simplicial sets. Then `q′ : X_{/f} ⟶ S_{/(q∘f)}` is a cartesian fibration,
and an edge of `X_{/f}` is `q′`-cartesian if and only if its image in `X` is `q`-cartesian. Dually for a
cocartesian fibration and `X_{f/} ⟶ S_{(q∘f)/}`. The route: `q′` is the composite of `X_{/f} ⟶ X ×_S S_{/(q∘f)}`, a
right fibration because `q` is an inner fibration (Part InfinityCategoryFoundations §5.6, tag 01BZ), and a base
change of `q`; apply §1.3.9, §1.3.3 and §1.3.11.

*Needs:* §1.3.3, §1.3.9, §1.3.11; Tau Ceti `SSet.slice`; Part InfinityCategoryFoundations §5.6 (tag 01BZ).

**1.3.14.** Prove that cartesian edges lift to relative coslices (Kerodon, Lemma 5.1.4.19, tag 01UQ). Let
`q : X ⟶ S` be an inner fibration, `f : B ⟶ X` a morphism, `A ⊆ B` a simplicial subset and
`q′ : X_{f/} ⟶ X_{f|A/} ×_{S_{(q∘f|A)/}} S_{(q∘f)/}` the induced map. If `ē` is an edge of `X_{f/}` whose image in `X` is `q`-cartesian,
then `ē` is `q′`-cartesian. The route: let `q″` be the projection of the target of `q′` to `S_{(q∘f)/}`, a base
change of the inner fibration `X_{f|A/} ⟶ S_{(q∘f|A)/}` (Part InfinityCategoryFoundations §5.6, tag 01NS). By
§1.1.5 the edge `ē` is `(q″ ∘ q′)`-cartesian and its image in `X_{f|A/}` is cartesian, so `q′(ē)` is `q″`-cartesian
by base change (§1.1.1), and §1.2.6 applies.

*Needs:* §1.1.1, §1.1.5, §1.2.6; Tau Ceti `SSet.coslice`; Part InfinityCategoryFoundations §5.6 (tags 01BZ, 01NS).

**1.3.15.** Prove stability under coslices (Kerodon, Prop. 5.1.4.20, tag 01UR). Let `q : X ⟶ S` be a cartesian
fibration and `f : K ⟶ X` a morphism of simplicial sets. Then `q′ : X_{f/} ⟶ S_{(q∘f)/}` is a cartesian fibration,
and an edge of `X_{f/}` is `q′`-cartesian if and only if its image in `X` is `q`-cartesian. Dually for a
cocartesian fibration and `X_{/f} ⟶ S_{/(q∘f)}`. The route (Kerodon's): factor `q′` as the left fibration
`u : X_{f/} ⟶ X ×_S S_{(q∘f)/}` followed by a base change `v` of `q`. An edge with `q`-cartesian image is `u`-cartesian
(§1.3.14 with `A = ∅`) over a `v`-cartesian edge (§1.3.3), hence `q′`-cartesian (§1.1.1). A `v`-cartesian lift of
an edge of `S_{(q∘f)/}` lifts along `u` with prescribed target by §1.1.6. A `q′`-cartesian edge differs from such a
lift by an isomorphism of a fiber (§1.2.9); conclude with §1.3.6 and §1.3.7.

*Needs:* §1.1.1, §1.1.6, §1.2.9, §1.3.3, §1.3.6, §1.3.7, §1.3.14; Part InfinityCategoryFoundations §5.6 (tag 01BZ).

**1.3.16.** Prove stability under fiber products (Kerodon, Prop. 5.1.4.21, tag 02VV). Let `F₀ : X₀ ⟶ X` and `F₁ :
X₁ ⟶ X` be morphisms of simplicial sets over `S`, with structure maps `U₀`, `U₁`, `U`, such that `U₀` and `U₁` are
cartesian fibrations, `F₀` carries `U₀`-cartesian edges to `U`-cartesian edges, `F₁` carries `U₁`-cartesian edges
to `U`-cartesian edges, and `F₁` is an isofibration of simplicial sets (Part InfinityCategoryFoundations §7.3, tag
01FV). Then `U₀₁ : X₀ ×_X X₁ ⟶ S` is a cartesian fibration, and an edge `(e₀, e₁)` of `X₀ ×_X X₁` is
`U₀₁`-cartesian if and only if `e₀` is `U₀`-cartesian and `e₁` is `U₁`-cartesian. The route (Kerodon's): the
projection `π : X₀ ×_X X₁ ⟶ X₀` is an isofibration; an edge with cartesian components is `π`-cartesian by base
change and lies over a `U₀`-cartesian edge, hence is `U₀₁`-cartesian (§1.1.1). For the lifts, choose cartesian
lifts `e₀`, `e₁`; `F₀(e₀)` and `F₁(e₁)` differ by an isomorphism `v` of a fiber of `U` (§1.2.9 applied in the
pullback of `U` to the edge, where both are cartesian), `v` lifts to an isomorphism of the fiber of `U₁` because
`F₁` restricts to an isofibration of fibers, and composing gives a `U₁`-cartesian edge (§1.3.6, §1.3.7) matching
`e₀`. The converse is again §1.2.9 with §1.3.6 and §1.3.7 for both projections.

*Needs:* §1.1.1, §1.2.9, §1.3.6, §1.3.7; Part InfinityCategoryFoundations §7.3 (tags 01FV, 01G1), §7.6 (tag 01FX).

**1.3.17.** Prove stability of relative coslices over a second fibration (Kerodon, Cor. 5.1.4.22, tag 03LL). Let `u
: X′ ⟶ X` be a morphism over `S` between cartesian fibrations `q′ : X′ ⟶ S` and `q : X ⟶ S` which carries
`q′`-cartesian edges to `q`-cartesian edges, and let `f : K ⟶ X` be a morphism of simplicial sets. Then the induced
map `X′ ×_X X_{f/} ⟶ S_{(q∘f)/}` is a cartesian fibration, and an edge of `X′ ×_X X_{f/}` is cartesian for it if
and only if its image in `X′` is `q′`-cartesian. The route: apply §1.3.16 over the base `S_{(q∘f)/}` to
`X′ ×_S S_{(q∘f)/} ⟶ X ×_S S_{(q∘f)/} ⟵ X_{f/}`; the two outer objects are cartesian fibrations over `S_{(q∘f)/}` with the
stated cartesian edges by §1.3.3 and §1.3.15, and the right-hand map is a left fibration (Part
InfinityCategoryFoundations §5.6, tag 01BZ), hence an isofibration of simplicial sets (Part
InfinityCategoryFoundations §9.5.6; Cisinski, Cor. 5.3.3).

*Needs:* §1.3.3, §1.3.15, §1.3.16; Part InfinityCategoryFoundations §5.6 (tag 01BZ), §7.3 (tag 01FV), §9.5.6.

**1.3.18.** Prove that cartesian and cocartesian fibrations over an arbitrary simplicial set lift against categorical
anodyne extensions (compare Kerodon, Rem. 5.1.4.10, tag 01UH). Let `q : X ⟶ S` be a cartesian or a cocartesian
fibration of simplicial sets. Then `q` has the right lifting property against every categorical anodyne extension, the
class of categorical anodyne extensions of Part InfinityCategoryFoundations §7.4.3. Consequently, for a monomorphism
`i : A ⟶ B` and a morphism `B ⟶ S`, the restriction map `Fun_{/S}(B, X) ⟶ Fun_{/S}(A, X)` is an isofibration of
∞-categories. The route: the morphisms with the left lifting property against `q` form a saturated class, so by Part
InfinityCategoryFoundations §7.4.4 it suffices to lift against the inner horn inclusions, which holds because `q` is
an inner fibration, and against the maps `({ε} ⟶ J) □ (∂Δ[n] ⟶ Δ[n])` for `n ≥ 0` and `ε = 0, 1`. The target
`J × Δ[n]` of such a map is the nerve of a category, hence an ∞-category. A lifting problem against it over
`g : J × Δ[n] ⟶ S` is a lifting problem for the pullback `q_g : X_g ⟶ J × Δ[n]`, which is a cartesian or cocartesian
fibration (§1.3.3) whose source is an ∞-category (`SSet.quasicategory_of_innerFibration`); so `q_g` is an isofibration
of ∞-categories (§1.3.5) and lifts against every categorical anodyne extension by Joyal's theorem (Part
InfinityCategoryFoundations §7.5.1). For the consequence, `Fun_{/S}(A, X)` is an ∞-category because `q` is an inner
fibration (Part InfinityCategoryFoundations §5.2, tag 01GS), so by Joyal's theorem it suffices that the restriction
map lifts against every categorical anodyne extension `K ⟶ L`; by adjunction this is a lifting problem for `q` against
the pushout-product of `i` with `K ⟶ L`, which is a categorical anodyne extension (Part InfinityCategoryFoundations
§7.4.5). The stronger statement that `q` lifts against every monomorphism which is a categorical equivalence is
§6.3.3.

*Needs:* §1.3.3, §1.3.5; Mathlib `SSet.quasicategory_of_innerFibration`; Part InfinityCategoryFoundations §5.2
(tag 01GS), §7.4.3, §7.4.4, §7.4.5, §7.5.1.

### 1.4 Exponentiation

For a map `q : X → S` and a simplicial set `B`, write `q^B : Fun(B, X) → Fun(B, S)` for postcomposition with `q`.
It is an inner fibration when `q` is (Part InfinityCategoryFoundations §5.2, tag 01BV). An edge of `Fun(B, X)` is a
map `B × Δ[1] → X`; its value at a vertex `b` of `B` is the edge of `X` obtained by restriction to `{b} × Δ[1]`,
the image under evaluation `ev_b : Fun(B, X) → X`.

**1.4.1.** Prove the prism lifting property of cartesian and cocartesian edges (HTT, Prop. 2.4.1.8, p. 118, the
implication from left to right; HTT, Lemma 3.2.1.8, p. 173; it is the lifting problem (5.8) in the proof of
Kerodon, Prop. 5.2.1.3, tag 01VK). Let `q : X → S` be an inner fibration and `n ≥ 0`. (a) Every lifting problem of
`(∂Δ[n] × Δ[1]) ∪ (Δ[n] × {1}) ⊆ Δ[n] × Δ[1]` against `q` whose top map carries the edge `{n} × Δ[1]` to a
`q`-cartesian edge has a solution; for `n = 0` the hypothesis is replaced by: the given edge of `S` has a
`q`-cartesian lift with the prescribed target. (b) Every lifting problem of `(∂Δ[n] × Δ[1]) ∪ (Δ[n] × {0}) ⊆ Δ[n] ×
Δ[1]` against `q` whose top map carries the edge `{0} × Δ[1]` to a `q`-cocartesian edge has a solution, with the
same reading for `n = 0`. The route: for `n ≥ 1` case (b) is Tau Ceti's
`SSet.prodStdSimplex.exists_lift_unionProd_horn_zero` with `m = 0`, after exchanging the two factors of the
product; case (a) follows from (b) applied to `qᵒᵖ`. The underlying argument is the filtration of the prism by
horns (Part InfinityCategoryFoundations §1.1, tag 00TH): all horns are inner except the last (first), which is
an outer horn whose final (initial) edge is the given cartesian (cocartesian) edge.

*Needs:* §1.1.1; Tau Ceti `SSet.prodStdSimplex.exists_lift_unionProd_horn_zero`, `SSet.Edge.IsCartesian`,
`SSet.Edge.IsCoCartesian`, `SSet.Edge.isCoCartesian_iff_isCartesian_opEquiv`.

**1.4.2.** Prove that cartesian lifts depend functorially on their target (Kerodon, Prop. 5.2.1.3, tag 01VK; Remark
5.2.1.4, tag 043C). Let `q : X → S` be an inner fibration, let `Y ⊆ Fun(Δ[1], X)` be the full simplicial subset
spanned by the `q`-cartesian edges, let `θ : Y → Fun(Δ[1], S) ×_{Fun({1}, S)} Fun({1}, X)` be the restriction map
`e ↦ (q ∘ e, e(1))`, and let `Z` be the full simplicial subset of the target spanned by the vertices in the image
of `θ`. Then `θ : Y → Z` is a trivial Kan fibration. Moreover `Z` is the whole fiber product if and only if `q` is
a cartesian fibration, and in that case `θ` is a trivial Kan fibration onto `Fun(Δ[1], S) ×_{Fun({1}, S)} Fun({1}, X)`.
Dually, for the full simplicial subset `Y′` of `q`-cocartesian edges, the map `Y′ → Fun(Δ[1], S) ×_{Fun({0}, S)} Fun({0}, X)`
is a trivial Kan fibration onto the full simplicial subset spanned by its image, which is
everything if and only if `q` is a cocartesian fibration. The route: a lifting problem of `∂Δ[n] ⊆ Δ[n]` against
`θ`, `n ≥ 1`, is a prism lifting problem as in §1.4.1(a) in which all edges `{i} × Δ[1]` go to `q`-cartesian edges;
its solution lies in `Y` because `Y` is full; for `n = 0` surjectivity on vertices holds by the definition of `Z`.

*Needs:* §1.4.1; Tau Ceti `SSet.CartesianFibration`, `SSet.CoCartesianFibration`; Part InfinityCategoryFoundations
§5.1 (tag 01CU).

**1.4.3.** Prove that vertexwise cartesian edges of `Fun(B, X)` are cartesian (Kerodon, Lemma 5.2.1.5, tag 01VM).
Let `q : X → S` be an inner fibration, `B` a simplicial set, and `e` an edge of `Fun(B, X)`. (1) If `ev_b(e)` is
`q`-cartesian for every vertex `b` of `B`, then `e` is `q^B`-cartesian. (2) If `ev_b(e)` is `q`-cocartesian for
every vertex `b`, then `e` is `q^B`-cocartesian. The route: by the horn criterion
(`SSet.Edge.isCoCartesian_of_hornFilling_zero`, `SSet.Edge.isCartesian_of_hornFilling_last`) statement (2) is the
extension of families of horns `B × Λ[n, 0] → X`, `n ≥ 2`, with vertexwise `q`-cocartesian initial edges to `B ×
Δ[n]` over a given map to `S`, which is Tau Ceti's `SSet.exists_lift_tensor_horn_zero`; statement (1) follows by
passing to opposites.

*Needs:* Tau Ceti `SSet.exists_lift_tensor_horn_zero`, `SSet.Edge.isCoCartesian_of_hornFilling_zero`,
`SSet.Edge.isCartesian_of_hornFilling_last`; Part InfinityCategoryFoundations §5.2 (tag 01BV).

**1.4.4.** Prove the exponentiation theorem (Kerodon, Thm 5.2.1.1, tag 01VG; HTT, Prop. 3.1.2.1, p. 151). Let `q :
X → S` be a map of simplicial sets and `B` a simplicial set. (1) If `q` is a cartesian fibration, then `q^B :
Fun(B, X) → Fun(B, S)` is a cartesian fibration. (2) If `q` is a cartesian fibration, an edge `e` of `Fun(B, X)` is
`q^B`-cartesian if and only if `ev_b(e)` is `q`-cartesian for every vertex `b` of `B`. (1′) If `q` is a cocartesian
fibration, then `q^B` is a cocartesian fibration. (2′) If `q` is a cocartesian fibration, an edge `e` of `Fun(B,
X)` is `q^B`-cocartesian if and only if `ev_b(e)` is `q`-cocartesian for every vertex `b`. API: for a map `A → B`
the restriction `Fun(B, X) → Fun(A, X)` carries `q^B`-cartesian edges to `q^A`-cartesian edges (and likewise
cocartesian edges); for `S = Δ[0]` and `X` an ∞-category the statement reduces to: `Fun(B, X)` is an ∞-category
whose isomorphisms are the vertexwise isomorphisms (`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`;
Kerodon, Remark 5.2.1.2, tag 01VH); for every map `g : B → S` the fiber `Fun_{/S}(B, X)` of `q^B` over `g`
(`SSet.ihomOver q g`) is an ∞-category whose isomorphisms are the vertexwise isomorphisms of the fibers of `q`. The
route (cartesian case; the cocartesian case is the opposite): call an edge of `Fun(B, X)` special when it is
vertexwise `q`-cartesian. Special edges are `q^B`-cartesian by §1.4.3. Given a vertex `z` of `Fun(B, X)` and an
edge `ē` of `Fun(B, S)` ending at `q^B(z)`, the pair is a map `B → Fun(Δ[1], S) ×_{Fun({1}, S)} Fun({1}, X)`, which
lifts to `B → Y` by §1.4.2; the lift is a special edge over `ē` ending at `z`. So `q^B` is a cartesian fibration. A
`q^B`-cartesian edge `e` and a special edge `e′` over the same edge with the same target differ by an isomorphism
of a fiber of `q^B` (§1.2.9); evaluating at `b` and using that isomorphisms of fibers are `q`-cartesian
(§1.3.6) and that cartesian edges are closed under composition (§1.3.7), `ev_b(e)` is
`q`-cartesian. The suggested Lean forms `coCartesianFibration_ihom_map` and `isCoCartesian_ihom_map_iff` state
(1′) and (2′), with `ev_b` Tau Ceti's `SSet.evalAt`.

*Needs:* §1.2.9, §1.3.1, §1.3.6, §1.3.7, §1.4.2, §1.4.3; Tau Ceti
`SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`, `SSet.evalAt`, `SSet.ihomOver`.

### Examples

- Let `X` be the partially ordered set `{x, y, z}` with `x < z` and `y < z`, and `q : N(X) ⟶ Δ[1]` given by `x, y ↦
  0`, `z ↦ 1`. The edge `y ⟶ z` is `q`-cocartesian and not `q`-cartesian: the horn `Λ[2, 2] ⟶ N(X)` with edges `x ⟶
  z` and `y ⟶ z` has no filler. This pins the horns of §1.1.2.
- The partially ordered set `{y < z} ⊔ {w}` over `[1]` with `y, w ↦ 0`, `z ↦ 1` is a cartesian fibration and not a
  cocartesian fibration (no edge with source `w` lies over `0 < 1`). This pins "lifts with prescribed target" in
  §1.3.1.
- An edge of `Δ[n]` from `a` to `b > a` is not cartesian for `Δ[n] ⟶ Δ[0]`
  (`SSet.stdSimplex.not_isCartesian_of_lt`), in accordance with §1.1.3.
- A morphism of `C` is cartesian for `C ⟶ Δ[0]` if and only if it is an isomorphism
  (`SSet.Edge.isEquivalence_iff_isCartesian`); for the nerve of a category,
  `CategoryTheory.nerve.isCartesian_edgeMk_iff`.

### Dependencies

The layer uses Tau Ceti's cartesian and cocartesian edges and fibrations with their horn, slice and mapping-space
criteria and their uniqueness lemmas (`Quasicategory/Cartesian/`, `Quasicategory/CoCartesian/`,
`Quasicategory/EquivalenceCartesian.lean`), `SSet.fiber`, `SSet.slice`, `SSet.coslice`, `SSet.join`, `SSet.ihomOver`,
`SSet.core`, `SSet.evalAt`, `SSet.fullEnhancedSubcategory`, `SSet.CategoricalFibration`, `SSet.LeftFibration` and
`SSet.RightFibration`, and Mathlib's inner fibrations, Kan complexes, nerves, fibered categories and
`SSet.rlp_monomorphisms`. From Part InfinityCategoryFoundations it uses homotopy pullback squares of Kan complexes
(§2.1), fibrations in groupoids (§4.1), inner fibrations, full subcategories and exponentiation for inner
fibrations (§5.1, §5.2), slices and coslices (§5.6), isofibrations of ∞-categories and lifting of isomorphisms
(§7.1), the relative pointwise criterion for natural isomorphisms (§7.2), isofibrations of simplicial sets (§7.3),
categorical anodyne extensions (§7.4.3, §7.4.4, §7.4.5), Joyal's theorem (§7.5.1), the lifting property of
isofibrations against monic categorical equivalences (§7.6), the fact that left and right fibrations are
isofibrations (§9.5.6) and morphism spaces, pinched morphism spaces and the composition law (§10.1, §10.4).

## Layer 2: Locally cartesian fibrations and equivalences over a base

This layer's targets are the fiberwise equivalence theorem (§2.2.3): for a cartesian fibration and an isofibration of
∞-categories over bases related by an equivalence, a functor between them over that equivalence is an equivalence
exactly when it preserves cartesian edges and is an equivalence on fibers; the comparison of equivalences of inner
fibrations over a base with categorical equivalences (§2.3.2); and the fiberwise criterion over an arbitrary base
(§2.3.10): a morphism of locally cartesian fibrations over a simplicial set is an equivalence of inner fibrations over
it exactly when it is an equivalence on fibers and preserves locally cartesian edges. §2.3.10 is the reason for the
other two sections: it uses locally cartesian fibrations (§2.1.1), whose pullbacks to the edges of the base are
cartesian fibrations, and the fiberwise equivalence theorem (§2.2.3), applied over each edge of the base. §2.1 rests
on locally cartesian edges (§1.2.7) and on base change and composition (§1.3.3, §1.3.11); besides §2.1.1 it gives the
criterion for a locally cartesian fibration to be cartesian (§2.1.4) and the fiberwise criteria for size,
faithfulness, right fibrations and locally cartesian fibrations (§2.1.8 to §2.1.13). §2.2 rests on the morphism-space
criterion (§1.2.1), on §1.2.5 and on §1.3.5, and is independent of §2.1. §2.3 defines equivalences over a base
intrinsically (§2.3.1), compares them with categorical equivalences (§2.3.2), and proves that the classes of
cartesian, locally cartesian, left and right fibrations are invariant under them (§2.3.9).

### 2.1 Locally cartesian fibrations and their composition criterion

**2.1.1.** Define locally cartesian and locally cocartesian fibrations (Kerodon, Def. 5.1.5.1, tag 01UX; HTT, Def.
2.4.2.6, p. 123). A morphism `q : X ⟶ S` of simplicial sets is a locally cartesian fibration when it is an inner
fibration and, for every edge `ē : s ⟶ t` of `S` and every vertex `z` of `X` with `q(z) = t`, there is a locally
`q`-cartesian edge `e : y ⟶ z` with `q(e) = ē`. It is a locally cocartesian fibration when it is an inner fibration
and every edge `ē : s ⟶ t` has a locally `q`-cocartesian lift with prescribed source over `s`. API:
- every cartesian fibration is a locally cartesian fibration, and dually (Kerodon, Ex. 5.1.5.2, tag 01UY), by
  §1.2.7;
- opposites: `q` is a locally cartesian fibration if and only if `qᵒᵖ` is a locally cocartesian fibration (Kerodon,
  Rem. 5.1.5.4, tag 01V0);
- base change: a pullback of a locally cartesian fibration is a locally cartesian fibration (Kerodon, Rem. 5.1.5.5,
  tag 01V1), by the base-change bullet of §1.2.7;
- edges: for an inner fibration `q` the following are equivalent: `q` is a locally cartesian fibration; every
  pullback of `q` along an edge `Δ[1] ⟶ S` is a locally cartesian fibration; every pullback of `q` along an edge
  `Δ[1] ⟶ S` is a cartesian fibration (Kerodon, Rem. 5.1.5.6, tag 01V2). The last condition is HTT's definition;
  the equivalence holds because over `Δ[1]` locally cartesian edges are cartesian (§1.2.7, cones, for the
  nondegenerate edge; §1.1.3 for the degenerate ones).

*Needs:* §1.1.3, §1.2.7; Mathlib `SSet.InnerFibration`.

**2.1.2.** Prove stability under composition with a cartesian fibration (Kerodon, Rem. 5.1.5.7, tag 01V3). Let `p :
X ⟶ Y` be a cartesian fibration and `q : Y ⟶ Z` a locally cartesian fibration. Then `q ∘ p` is a locally cartesian
fibration, and an edge `e` of `X` is locally `(q ∘ p)`-cartesian if and only if `e` is `p`-cartesian and `p(e)` is
locally `q`-cartesian. The route: both assertions are tested after pullback along an edge of `Z` (§1.2.7, §1.3.3),
where `q` is a cartesian fibration (§2.1.1) and §1.3.11 applies. The composite of two locally cartesian fibrations
is in general not locally cartesian (Kerodon, Warning 5.1.5.8, tag 01V4; see Examples).

*Needs:* §1.2.7, §1.3.3, §1.3.11, §2.1.1.

**2.1.3.** Prove the characterization of cartesian edges of a locally cartesian fibration (Kerodon, Prop. 5.1.5.9,
tag 01V5; HTT, Lemma 2.4.2.7, p. 123). Let `q : C ⟶ D` be a locally cartesian fibration and `g : Y ⟶ Z` an edge of
`C`. The following are equivalent: (1) `g` is `q`-cartesian; (2) for every 2-simplex of `C` with edges `f : X ⟶ Y`,
`g`, `h : X ⟶ Z`, the edge `f` is locally `q`-cartesian if and only if `h` is; (3) for every such 2-simplex, if `f`
is locally `q`-cartesian then `h` is locally `q`-cartesian. The route: (1) ⇒ (2) is §1.2.8. For (3) ⇒ (1) reduce to
`D = Δ[n]` by §1.1.4 (condition (3) passes to pullbacks by §1.2.7), so that `C` is an ∞-category over the poset
`[n]`, and use §1.2.3: for an object `X` with `q(X) ≤ q(Y)` choose a locally `q`-cartesian `f : Y′ ⟶ Y` over
`q(X) ≤ q(Y)`; composition with `f` and with a composite `h` of `f` and `g` induce isomorphisms from `Hom_{C_{q(X)}}(X, Y′)`
to `Hom_C(X, Y)` and to `Hom_C(X, Z)` in `hKan` (§1.2.12), so composition with `g` is an isomorphism by
associativity of the composition law (Part InfinityCategoryFoundations §10.4, tag 01PT).

*Needs:* §1.1.4, §1.2.3, §1.2.7, §1.2.8, §1.2.12, §2.1.1; Part InfinityCategoryFoundations §10.4 (tag 01PT).

**2.1.4.** Prove the criterion for a locally cartesian fibration to be cartesian (Kerodon, Cor. 5.1.5.10, tag 01V6;
HTT, Prop. 2.4.2.8, p. 124). For a locally cartesian fibration `q : X ⟶ S` the following are equivalent: (1) `q` is
a cartesian fibration; (2) every locally `q`-cartesian edge of `X` is `q`-cartesian; (3) for every 2-simplex of `X`
with edges `f : x ⟶ y`, `g : y ⟶ z`, `h : x ⟶ z`, if `f` and `g` are locally `q`-cartesian then `h` is locally
`q`-cartesian. The route: (1) ⇒ (2) is §1.3.1; (2) ⇒ (1) by the definitions; (2) ⇔ (3) by §2.1.3.

*Needs:* §1.3.1, §2.1.1, §2.1.3.

**2.1.5.** Prove that cartesian fibrations are detected over simplices of dimension at most two (Kerodon, Cor.
5.1.5.11, tag 01V7; HTT, Cor. 2.4.2.10, p. 125). An inner fibration `p : X ⟶ S` is a cartesian fibration if and
only if the projection `Δ[n] ×_S X ⟶ Δ[n]` is a cartesian fibration for every simplex `Δ[n] ⟶ S` with `n ≤ 2`. The
route: the case `n = 1` shows that `p` is a locally cartesian fibration (§2.1.1); condition (3) of §2.1.4 concerns
one 2-simplex at a time and holds in the pullback along its image, by §1.3.1 and §2.1.4 there.

*Needs:* §1.2.7, §1.3.3, §2.1.1, §2.1.4.

**2.1.6.** Prove the characterization of right fibrations among locally cartesian fibrations (Kerodon, Cor.
5.1.5.12, tag 046V). For a locally cartesian fibration `q : X ⟶ S` the following are equivalent: (1) `q` is a right
fibration; (2) every fiber `X_s` is a Kan complex; (3) every edge of `X` is locally `q`-cartesian; (4) every edge
of `X` is `q`-cartesian. Dually for locally cocartesian fibrations and left fibrations. The route: (1) ⇒ (2) is
`SSet.fiber.kanComplex_of_rightFibration`; (2) ⇒ (3) by pulling back along an edge and applying §1.3.9 to the
resulting cartesian fibration over `Δ[1]`; (3) ⇒ (4) by §2.1.4; (4) ⇒ (1) by §1.3.9.

*Needs:* §1.3.9, §2.1.1, §2.1.4; Tau Ceti `SSet.fiber.kanComplex_of_rightFibration`; Part InfinityCategoryFoundations
§7.1 (tag 019E).

**2.1.7.** Prove stability under slices (Kerodon, Prop. 5.1.5.13, tag 01V8). Let `q : X ⟶ S` be a locally cartesian
fibration and `f : K ⟶ X` a morphism of simplicial sets. Then `q′ : X_{/f} ⟶ S_{/(q∘f)}` is a locally cartesian
fibration, and an edge of `X_{/f}` is locally `q′`-cartesian if and only if its image in `X` is locally
`q`-cartesian. The route: `q′` is the right fibration `X_{/f} ⟶ X ×_S S_{/(q∘f)}` (Part InfinityCategoryFoundations
§5.6, tag 01BZ), all of whose edges are cartesian (§1.3.9), followed by a base change of `q`; apply §2.1.2 and the
base-change bullet of §1.2.7.

*Needs:* §1.2.7, §1.3.9, §2.1.1, §2.1.2; Part InfinityCategoryFoundations §5.6 (tag 01BZ).

**2.1.8.** Prove the fiberwise criterion for local smallness (Kerodon, Prop. 5.1.5.14, tag 047P). Let `κ` be an
uncountable cardinal and `q : X ⟶ S` a locally cartesian fibration. Then `q` is locally `κ`-small (Part
InfinityCategoryFoundations §14.4, tag 047B) if and only if every fiber `X_s` is a locally `κ`-small ∞-category.
The route: by Part InfinityCategoryFoundations §14.4 (tag 05PD) local `κ`-smallness of `q` is the essential
`κ`-smallness of the relative morphism spaces `Hom_X(x, z)_ē`; for a locally `q`-cartesian lift `e : y ⟶ z` of `ē`,
the space `Hom_X(x, z)_ē` is homotopy equivalent to `Hom_{X_s}(x, y)` (§1.2.12).

*Needs:* §1.2.12, §2.1.1; Part InfinityCategoryFoundations §14.4 (tags 047B, 05PD).

**2.1.9.** Prove the fiberwise criterion for essential smallness (Kerodon, Cor. 5.1.5.15, tag 047Q). Let `κ` be an
uncountable cardinal and `q : X ⟶ S` a locally cartesian fibration. Then `q` is essentially `κ`-small (Part
InfinityCategoryFoundations §14.4, tag 047B) if and only if every fiber `X_s` is an essentially `κ`-small
∞-category. The route (Kerodon's): the forward implication is base change; for the converse reduce to `κ` regular
by Part InfinityCategoryFoundations §14.2 (tag 03TH), where essential `κ`-smallness of `q` is local `κ`-smallness
together with essential `κ`-smallness of the fibers (Part InfinityCategoryFoundations §14.4, tag 047E), and apply
§2.1.8.

*Needs:* §2.1.8; Part InfinityCategoryFoundations §14.2 (tag 03TH), §14.4 (tags 047B, 047E).

**2.1.10.** Prove the smallness of the total ∞-category (Kerodon, Cor. 5.1.5.16, tag 05DV). Let `κ` be an
uncountable regular cardinal and `U : E ⟶ C` a locally cartesian fibration of ∞-categories which is an
isofibration, with `C` essentially `κ`-small. Then `E` is essentially `κ`-small if and only if every fiber `E_C` is
essentially `κ`-small. The route: §2.1.9 with Part InfinityCategoryFoundations §14.4 (tags 05PC, 047G).

*Needs:* §2.1.9; Part InfinityCategoryFoundations §14.4 (tags 05PC, 047G).

**2.1.11.** Prove the fiberwise criterion for `n`-faithfulness (Kerodon, Variant 5.1.5.17, tag 05DW). Let `U : E ⟶ C`
be a locally cartesian fibration of ∞-categories and `n ≥ 0` an integer. Then `U` is `n`-faithful (Part
InfinityCategoryFoundations §12.2, tag 05AX) if and only if every fiber `E_C` is locally `(n − 2)`-truncated (Part
InfinityCategoryFoundations §11.4, tag 0584). The route (Kerodon's): by Part InfinityCategoryFoundations §12.2 (tags
05AN, 05BD), `U` is `n`-faithful if and only if the fibers `Hom_E(X, Z)_ē` of the Kan fibrations
`Hom_E(X, Z) ⟶ Hom_C(U X, U Z)` are `(n − 2)`-truncated (Part InfinityCategoryFoundations §11.1, tag 0562), and these
fibers are homotopy equivalent to morphism spaces of fibers by §1.2.12.

*Needs:* §1.2.12, §2.1.1; Part InfinityCategoryFoundations §11.1 (tag 0562), §10.1 (tag 01P8), §11.4 (tag 0584),
§12.2 (tags 05AN, 05AX, 05BD).

**2.1.12.** Prove the criterion for right fibrations (Kerodon, Cor. 5.1.5.18, tag 05DX). Let `U : E ⟶ C` be a right
fibration of ∞-categories and `n` an integer. Then `U` is `n`-faithful if and only if every fiber `E_C` is an `(n −
1)`-truncated Kan complex. The route: §2.1.11, a Kan complex being `(n − 1)`-truncated if and only if it is locally
`(n − 2)`-truncated (Part InfinityCategoryFoundations §11.4, tag 0587); the cases `n < 0` are checked directly from
the definitions.

*Needs:* §1.3.9, §2.1.11; Part InfinityCategoryFoundations §11.4 (tag 0587).

**2.1.13.** Prove the fiberwise criterion for locally cartesian fibrations (Kerodon, Prop. 5.1.5.19, tag 01V9; HTT,
Prop. 2.4.2.11, p. 125). Let `r : X ⟶ Y` be a morphism over `S`, with structure maps `p : X ⟶ S` and `q : Y ⟶ S`,
such that: `p` and `q` are locally cartesian fibrations and `r` is an inner fibration; `r` carries locally
`p`-cartesian edges to locally `q`-cartesian edges; for every vertex `s` of `S` the map of fibers `r_s : X_s ⟶ Y_s`
is a locally cartesian fibration. Then `r` is a locally cartesian fibration. Moreover an edge `e : x ⟶ z` of `X`
over `ē : s ⟶ t` is locally `r`-cartesian if and only if there is a 2-simplex `σ` of `X` with `p(σ) = s₀(ē)`
degenerate, `d₁σ = e`, `d₀σ : y ⟶ z` locally `p`-cartesian and `d₂σ : x ⟶ y` a locally `r_s`-cartesian edge of
`X_s`. The route (the common proof of Kerodon and HTT): pull back along `ē` (§1.2.7, §2.1.1), so that `S = Δ[1]`
and `p`, `q` are cartesian fibrations; a `p`-cartesian edge `e″` lies over a `q`-cartesian edge and is therefore
`r`-cartesian (§1.2.6); for a 2-simplex as above, `e` is locally `r`-cartesian if and only if `d₂σ` is (§1.2.8),
and local `r`-cartesianness of an edge of the fiber `X_s` is computed in `r_s` (§1.2.7). Existence of lifts: lift
an edge `u : y′ ⟶ r(z)` of `Y` first to a `p`-cartesian edge `y ⟶ z`, compare `u` with its image by §1.2.9 in `Y`,
lift the comparison edge of `Y_s` to a locally `r_s`-cartesian edge, and compose. The analogous statement for
cartesian fibrations is false (Kerodon, Warning 5.1.5.20, tag 01VA; see Examples).

*Needs:* §1.2.6, §1.2.7, §1.2.8, §1.2.9, §1.3.1, §2.1.1.

### 2.2 Equivalences detected on fibers

**2.2.1.** Prove the invariance of cartesian morphisms under equivalence (Kerodon, Prop. 5.1.6.6, tag 023R; Lemma
5.1.6.5, tag 023Q). Consider a commutative square of ∞-categories with horizontal functors `F : C ⟶ C′`, `F̄ : D ⟶
D′` and vertical functors `U : C ⟶ D`, `U′ : C′ ⟶ D′`, and a morphism `g` of `C`. (a) If `U` and `U′` are inner
fibrations and `F`, `F̄` are fully faithful, then `g` is `U`-cartesian whenever `F(g)` is `U′`-cartesian. (b) If
`U` and `U′` are isofibrations and `F`, `F̄` are equivalences of ∞-categories, then `g` is `U`-cartesian if and
only if `F(g)` is `U′`-cartesian. Dually for cocartesian morphisms. The route (Kerodon's): (a) by §1.2.1, the
squares of morphism spaces for `g` and for `F(g)` being related by homotopy equivalences (Part
InfinityCategoryFoundations §2.1, tag 0111). For (b) choose homotopy inverses `G`, `Ḡ` and an isomorphism `U ∘ G ≅
Ḡ ∘ U′`, and replace `G` by an isomorphic functor with `U ∘ G = Ḡ ∘ U′` by lifting the isomorphism along the
isofibration `U` (Part InfinityCategoryFoundations §7.2, tag 01NX); then `G(F(g))` is isomorphic to `g` in
`Fun(Δ[1], C)`, hence `U`-cartesian by §1.2.5, and (a) for the square of `G` gives the claim.

*Needs:* §1.2.1, §1.2.5; Part InfinityCategoryFoundations §2.1 (tag 0111), §7.2 (tag 01NX), §7.3 (tag 01DY),
§12.1.

**2.2.2.** Prove the fiberwise criterion for full faithfulness (Kerodon, Prop. 5.1.6.7, tag 01VB; Rem. 5.1.6.8, tag
023S). Consider a commutative square of ∞-categories with horizontal functors `F : C ⟶ C′`, `F̄ : D ⟶ D′` and
vertical inner fibrations `q : C ⟶ D`, `q′ : C′ ⟶ D′`. Assume that `q` is a cartesian fibration, that `F̄` is fully
faithful, and that for every object `Z` of `C` and every morphism `ū : Ȳ ⟶ q(Z)` of `D` there is a `q`-cartesian
lift `u : Y ⟶ Z` of `ū` such that `F(u)` is locally `q′`-cartesian. Then `F` carries every `q`-cartesian morphism
to a locally `q′`-cartesian morphism, and `F` is fully faithful if and only if for every object `D` of `D` the
functor of fibers `F_D : C_D ⟶ C′_{F̄(D)}` is fully faithful. The route (Kerodon's): the first claim by §1.2.9,
§1.1.3 and §1.2.8 after base change to an edge. "Only if" is Part InfinityCategoryFoundations §12.2 (tag 06SP). For
"if", the maps `Hom_C(X, Z) ⟶ Hom_D(q X, q Z)` are Kan fibrations (Part InfinityCategoryFoundations §10.1, tag
01P8), so by the fiberwise criterion for homotopy equivalences (Part InfinityCategoryFoundations §1.2, tag 00XC) it
suffices to treat the fibers over each `ē`; for a `q`-cartesian lift `g : Y ⟶ Z` of `ē` the fiber is identified
with `Hom_{C_{q X}}(X, Y)` by §1.2.12, compatibly with `F`.

*Needs:* §1.1.3, §1.2.8, §1.2.9, §1.2.12, §1.3.1; Part InfinityCategoryFoundations §1.2 (tag 00XC), §10.1 (tag
01P8), §12.1, §12.2 (tag 06SP).

**2.2.3.** Prove the fiberwise equivalence theorem (Kerodon, Thm 5.1.6.1, tag 023M). Consider a commutative square
of ∞-categories with horizontal functors `F : C ⟶ C′`, `F̄ : D ⟶ D′` and vertical functors `U : C ⟶ D`, `U′ : C′ ⟶
D′`, where `U` is a cartesian fibration, `U′` is an isofibration and `F̄` is an equivalence of ∞-categories. Then
`F` is an equivalence of ∞-categories if and only if (1) for every object `D` of `D` the functor of fibers
`F_D : C_D ⟶ C′_{F̄(D)}` is an equivalence of ∞-categories, and (2) `F` carries `U`-cartesian morphisms to `U′`-cartesian
morphisms. If these conditions hold, `U′` is a cartesian fibration. Dually for cocartesian fibrations. The route
(Kerodon's): if (1) and (2) hold, `F` is fully faithful by §2.2.2 and essentially surjective (Part
InfinityCategoryFoundations §12.1, tag 01PE), hence an equivalence (Part InfinityCategoryFoundations §12.3, tag
01JX). If `F` is an equivalence, (1) is Part InfinityCategoryFoundations §8.2 (tag 01HK) and (2) is §2.2.1 (b),
`U` being an isofibration by §1.3.5. For the last clause, transport a `U`-cartesian lift along isomorphisms chosen
by essential surjectivity, lifting the resulting square along the isofibration `U′` (Part
InfinityCategoryFoundations §7.2, tag 01NY), and conclude by §1.2.5.

*Needs:* §1.2.5, §1.3.5, §2.2.1, §2.2.2; Part InfinityCategoryFoundations §7.2 (tag 01NY), §8.2 (tag 01HK), §12.1
(tag 01PE), §12.3 (tag 01JX).

**2.2.4.** Prove invariance of cartesian fibrations under equivalence (Kerodon, Cor. 5.1.6.2, tag 023N). Consider a
commutative square of ∞-categories as in §2.2.3 in which `U` and `U′` are isofibrations and `F`, `F̄` are
equivalences of ∞-categories. Then `U` is a cartesian fibration if and only if `U′` is, and `U` is a cocartesian
fibration if and only if `U′` is. The route: one direction is the last clause of §2.2.3; for the other, build a
strictly commutative square of homotopy inverses as in §2.2.1 and apply §2.2.3 to it.

*Needs:* §2.2.1, §2.2.3; Part InfinityCategoryFoundations §7.2 (tag 01NX).

**2.2.5.** Prove invariance of right fibrations under equivalence (Kerodon, Cor. 5.1.6.3, tag 023P). In the
situation of §2.2.4, `U` is a right fibration if and only if `U′` is, and `U` is a left fibration if and only if
`U′` is. The route: §2.2.4 and §1.3.9; the fibers of `U` and `U′` over corresponding objects are equivalent
∞-categories (Part InfinityCategoryFoundations §8.2, tag 01HK), and an ∞-category equivalent to a Kan complex is a
Kan complex (Part InfinityCategoryFoundations §7.9, tag 01HC).

*Needs:* §1.3.9, §2.2.4; Part InfinityCategoryFoundations §7.9 (tag 01HC), §8.2 (tag 01HK).

**2.2.6.** Prove the fiberwise criterion for right fibrations of ∞-categories (Kerodon, Cor. 5.1.6.4, tag 01VE).
Consider a commutative square of ∞-categories as in §2.2.3 in which `U` and `U′` are right fibrations and `F̄` is
an equivalence of ∞-categories. Then `F` is an equivalence of ∞-categories if and only if for every object `D` of
`D` the map of fibers `F_D : C_D ⟶ C′_{F̄(D)}` is a homotopy equivalence of Kan complexes. The route: §2.2.3;
condition (2) is automatic since every morphism of `C′` is `U′`-cartesian (§1.3.9), and a right fibration of
∞-categories is an isofibration (§1.3.5).

*Needs:* §1.3.5, §1.3.9, §2.2.3.

### 2.3 Equivalences of inner fibrations over a base

For inner fibrations `U : C ⟶ E` and `V : D ⟶ E` and a morphism `B ⟶ E`, the simplicial set `Fun_{/E}(B, C)` is Tau
Ceti's `SSet.ihomOver`; it is an ∞-category (Part InfinityCategoryFoundations §5.2, tag 01GS), and a morphism
`F : C ⟶ D` over `E` induces functors `Fun_{/E}(B, C) ⟶ Fun_{/E}(B, D)` and `Fun_{/E}(D, B′) ⟶ Fun_{/E}(C, B′)`.

**2.3.1.** Define equivalences of inner fibrations (Kerodon, Def. 5.1.7.1, tag 0281). Let `U : C ⟶ E` and `V : D ⟶
E` be inner fibrations and `F : C ⟶ D` a morphism with `V ∘ F = U`. A morphism `G : D ⟶ C` is a homotopy inverse of
`F` relative to `E` when `U ∘ G = V` and `G ∘ F`, `F ∘ G` are isomorphic to `id_C`, `id_D` as objects of the
∞-categories `Fun_{/E}(C, C)`, `Fun_{/E}(D, D)`. The morphism `F` is an equivalence of inner fibrations over `E`
when it has a homotopy inverse relative to `E`; `U` and `V` are equivalent when such an `F` exists. API:
- for `E = Δ[0]`, `F` is an equivalence of inner fibrations if and only if it is an equivalence of ∞-categories
  (Kerodon, Ex. 5.1.7.2, tag 0282);
- two out of three: for composable morphisms `F`, `F′` over `E` between inner fibrations, if two of `F`, `F′`, `F′
  ∘ F` are equivalences of inner fibrations over `E`, so is the third (Kerodon, Rem. 5.1.7.3, tag 0283); the
  relation "equivalent" is an equivalence relation on inner fibrations over `E`;
- base change: for every morphism `E′ ⟶ E` the induced map `E′ ×_E C ⟶ E′ ×_E D` is an equivalence of inner
  fibrations over `E′`; in particular `F` induces equivalences of ∞-categories on all fibers (Kerodon, Rem.
  5.1.7.4, tag 0284);
- opposites: `F` is an equivalence of inner fibrations over `E` if and only if `Fᵒᵖ` is one over `Eᵒᵖ`.

*Needs:* Tau Ceti `SSet.ihomOver`, `SSet.Edge.IsEquivalence`; Part InfinityCategoryFoundations §5.1 (tag 01BJ), §5.2
(tag 01GS), §7.3 (tag 01DY).

**2.3.2.** Prove the comparison with categorical equivalences (Kerodon, Prop. 5.1.7.5, tag 0285). Let `F : C ⟶ D`
be a morphism over `E`, with structure maps `U`, `V`. (1) If `U` and `V` are inner fibrations and `F` is an
equivalence of inner fibrations over `E`, then `F` is a categorical equivalence of simplicial sets. (2) If `U` and
`V` are isofibrations of simplicial sets and `F` is a categorical equivalence, then `F` is an equivalence of inner
fibrations over `E`. The route: for (1), for every ∞-category `K` precomposition with a homotopy inverse `G`
inverts precomposition with `F` on isomorphism classes of `Fun(−, K)`, because postcomposition with `H : C ⟶ K` is
a functor `Fun_{/E}(C, C) ⟶ Fun(C, K)`. For (2), `U` and `V` are fibrant and cofibrant objects of the model
structure induced on `Over E` by the Joyal model structure, whose fibrations are the isofibrations of simplicial
sets (Part InfinityCategoryFoundations §7.6.1, §7.6.3), and `J × C ⟶ C ⟶ E` is a cylinder object of `C`, with `J`
the interval `SSet.coherentIso` (Part InfinityCategoryFoundations §7.4.1, §7.4.2); a weak
equivalence between fibrant and cofibrant objects is a homotopy equivalence for this cylinder (Whitehead's theorem
in a model category, Mathlib), so there are `G : D ⟶ C` over `E` and maps `J × C ⟶ C`, `J × D ⟶ D` over `E` from
`G ∘ F` to `id_C` and from `F ∘ G` to `id_D`; these are maps `J ⟶ Fun_{/E}(C, C)` and `J ⟶ Fun_{/E}(D, D)`, and every
edge of `J` is carried to an isomorphism. Assertion (2) fails for inner fibrations (Kerodon, Warning 5.1.7.6, tag
0286; see Examples).

*Needs:* §2.3.1; Tau Ceti `SSet.coherentIso`, `SSet.ihomOver`; Mathlib `HomotopicalAlgebra.ModelCategory`, its slice
instance and Whitehead's theorem for fibrant and cofibrant objects; Part InfinityCategoryFoundations §7.3 (tags
01E8, 01FV), §7.4.2, §7.6.1, §7.6.3.

**2.3.3.** Prove the comparison over a simplex (Kerodon, Cor. 5.1.7.8, tag 0287). Let `F : C ⟶ D` be a morphism
over `E = Δ[n]` between inner fibrations `U`, `V`. Then `F` is an equivalence of inner fibrations over `Δ[n]` if
and only if it is an equivalence of ∞-categories. The route: an inner fibration from an ∞-category to the nerve of
a category is an isofibration (Part InfinityCategoryFoundations §7.1, tag 01GV); apply §2.3.2.

*Needs:* §2.3.2; Part InfinityCategoryFoundations §7.1 (tag 01GV), §7.3 (tag 01FW).

**2.3.4.** Prove the characterizations of equivalences of inner fibrations (Kerodon, Prop. 5.1.7.9, tag 0288). Let
`F : C ⟶ D` be a morphism over `E` between inner fibrations `U`, `V`. The following are equivalent: (1) for every
morphism `B ⟶ E`, postcomposition with `F` is a homotopy equivalence of Kan complexes
`Fun_{/E}(B, C)^≃ ⟶ Fun_{/E}(B, D)^≃`; (2) for every `B ⟶ E`, postcomposition with `F` is an equivalence of
∞-categories `Fun_{/E}(B, C) ⟶ Fun_{/E}(B, D)`; (3) `F` is an equivalence of inner fibrations over `E`; (4) for every
simplex `σ : Δ[n] ⟶ E` the map `F_σ : Δ[n] ×_E C ⟶ Δ[n] ×_E D` is an equivalence of ∞-categories. The route
(Kerodon's): (3) ⇒ (2) ⇒ (1) by functoriality and passage to cores (Part InfinityCategoryFoundations §7.9, tag 01E6);
(1) ⇒ (3) by taking `B = D` and then `B = C`; (3) ⇒ (4) by §2.3.1 and §2.3.3. For (4) ⇒ (1): when `B = Δ[n]`,
`Fun_{/E}(B, C)^≃` is the fiber of the Kan fibration `Fun(Δ[n], C_σ)^≃ ⟶ Fun(Δ[n], Δ[n])^≃` (Part
InfinityCategoryFoundations §7.2, tags 01EZ, 01F1), so the claim follows from `F_σ` being an equivalence (Part
InfinityCategoryFoundations §12.3, tag 01HG) and the fiberwise criterion (Part InfinityCategoryFoundations §1.2, tag
00XC); the functor `B ↦ Fun_{/E}(B, C)^≃` carries colimits to limits and monomorphisms to Kan fibrations, so the class
of `B` for which (1) holds is closed under coproducts, pushouts along monomorphisms and sequential unions (Part
InfinityCategoryFoundations §8.2, tag 01HK; §8.3, tags 0238, 034R), and induction on skeleta concludes.

*Needs:* §2.3.1, §2.3.3; Tau Ceti `SSet.core`, `SSet.ihomOver`; Part InfinityCategoryFoundations §1.2 (tag 00XC), §7.2
(tags 01EZ, 01F1), §7.9 (tag 01E6), §8.2 (tag 01HK), §7.10 (tag 02VQ), §8.3 (tags 0238, 034R), §12.3 (tag 01HG).

**2.3.5.** Prove the criterion over an ∞-category (Kerodon, Cor. 5.1.7.10, tag 05J4). Let `F : C ⟶ D` be a functor
of ∞-categories over an ∞-category `E`, with `U`, `V` inner fibrations. Then `F` is an equivalence of inner
fibrations over `E` if and only if `F` is fully faithful and, for every object `E` of `E`, the functor of fibers
`F_E : C_E ⟶ D_E` is an equivalence of ∞-categories. The route: by §2.3.4 (4) and the characterization of
equivalences as fully faithful, essentially surjective functors (Part InfinityCategoryFoundations §12.3, tag 01JX):
the morphism spaces of `Δ[n] ×_E C` are the fibers of the Kan fibrations `Hom_C(X, Y) ⟶ Hom_E(U X, U Y)` over the
edges of the simplex (Part InfinityCategoryFoundations §10.1, tag 01P8), and a map of Kan fibrations over a common
base is a homotopy equivalence if and only if it is one on all fibers (Part InfinityCategoryFoundations §1.2, tag
00XC); essential surjectivity of `F_σ` follows from that of the functors `F_E`.

*Needs:* §2.3.4; Part InfinityCategoryFoundations §1.2 (tag 00XC), §10.1 (tag 01P8), §12.3 (tag 01JX).

**2.3.6.** Prove that the slice and coslice diagonals are equivalences of fibrations (Kerodon, Ex. 5.1.7.7, tag
02LQ). Let `C` be an ∞-category and `F : K ⟶ C` a diagram. The slice diagonal `δ_{/F} : C_{/F} ⟶ C ×⃗_{Fun(K, C)} {F}`
and the coslice diagonal `δ_{F/} : C_{F/} ⟶ {F} ×⃗_{Fun(K, C)} C` (Part InfinityCategoryFoundations §10.3, tag
01KU) are equivalences of right, respectively left, fibrations over `C`. Consequently, for every morphism of
simplicial sets `D ⟶ C` the induced maps `D ×_C C_{/F} ⟶ D ×⃗_{Fun(K, C)} {F}` and `D ×_C C_{F/} ⟶ {F} ×⃗_{Fun(K, C)} D`
are equivalences of inner fibrations over `D` and categorical equivalences of simplicial sets. The route:
the diagonals are equivalences of ∞-categories (tag 01KU) between right (left) fibrations over the ∞-category `C`,
which are isofibrations (§1.3.5, §1.3.9); apply §2.3.2 (2), then §2.3.1 (base change) and §2.3.2 (1).

*Needs:* §1.3.5, §1.3.9, §2.3.1, §2.3.2; Part InfinityCategoryFoundations §10.3 (tag 01KU).

**2.3.7.** Prove that isomorphic functors have equivalent pullbacks (Kerodon, Prop. 5.1.7.11, tag 028E). Let `V :
D̃ ⟶ D` be an isofibration of ∞-categories, `C` a simplicial set and `F, G : C ⟶ D` morphisms which are isomorphic
as objects of `Fun(C, D)`. Then the pullbacks `F^*(D̃) ⟶ C` and `G^*(D̃) ⟶ C` are equivalent inner fibrations. The
route (Kerodon's): an isomorphism gives `H : Q × C ⟶ D` with `Q` a contractible Kan complex and two vertices
restricting to `F` and `G`; the inclusions of `F^*(D̃)` and `G^*(D̃)` into `(Q × C) ×_D D̃` are equivalences of
inner fibrations over `C` by §2.3.4 (4), since over a simplex they are pullbacks of the equivalences `Δ[n] ⟶ Q ×
Δ[n]` along an isofibration (Part InfinityCategoryFoundations §8.2, tag 01HJ). The statement fails for inner
fibrations `V` (Kerodon, Warning 5.1.7.12, tag 028F; see Examples).

*Needs:* §2.3.1, §2.3.3, §2.3.4; Tau Ceti `SSet.coherentIso`; Part InfinityCategoryFoundations §7.2 (tag 01H4),
§8.2 (tag 01HJ).

**2.3.8.** Prove the retraction lemma (Kerodon, Lemma 5.1.7.13, tag 0289). Let `U : D ⟶ E` be an isofibration of
simplicial sets and `F : C ⟶ D` a monomorphism. The following are equivalent: (1) `U ∘ F` is an inner fibration and
`F` is an equivalence of inner fibrations over `E`; (2) there are a morphism `G : D ⟶ C` over `E` with `G ∘ F = id_C`
and an isomorphism `u : id_D ⟶ F ∘ G` in `Fun_{/E}(D, D)` whose image in `Fun_{/E}(C, D)` is the identity of `F`. The
route (Kerodon's): (2) ⇒ (1) because retracts of isofibrations are isofibrations (Part InfinityCategoryFoundations
§7.3, tag 01G0; §7.6, tag 01FX). For (1) ⇒ (2): rectify a homotopy inverse to a retraction by lifting an isomorphism
along `Fun_{/E}(D, C) ⟶ Fun_{/E}(C, C)` (Part InfinityCategoryFoundations §7.2, tag 01NX); `F` is a categorical
equivalence (§2.3.2), so `(Δ[1] × C) ∪ (∂Δ[1] × D) ⟶ Δ[1] × D` is a monomorphism and a categorical equivalence and `u`
exists by the lifting property of `U`; `u` is an isomorphism because it is one on every vertex of `D` (Part
InfinityCategoryFoundations §7.2, tag 023A).

*Needs:* §2.3.1, §2.3.2; Part InfinityCategoryFoundations §7.2 (tags 01NX, 023A), §8.2 (tags 01FC, 01FF), §7.3 (tags
01FV, 01G0), §7.6 (tag 01FX).

**2.3.9.** Prove the invariance of classes of fibrations (Kerodon, Prop. 5.1.7.14, tag 028A). Let `U : C ⟶ E` and
`V : D ⟶ E` be equivalent inner fibrations. Then `U` is an isofibration of simplicial sets if and only if `V` is;
`U` is a cartesian fibration if and only if `V` is; likewise for right fibrations, cocartesian fibrations, left
fibrations and Kan fibrations. The route (Kerodon's): for isofibrations, replace `D` by `D × Q` for a monomorphism
`C ⟶ Q` into a contractible Kan complex, so that `F` is a monomorphism, and apply §2.3.8 and closure under
retracts. For cartesian fibrations reduce to `E = Δ[n]` by §1.3.4, where `U`, `V` are isofibrations of ∞-categories
and `F` is an equivalence (§2.3.3), and apply §2.2.4. For right fibrations use §1.3.9 and the equivalences of
fibers (§2.3.1; Part InfinityCategoryFoundations §7.9, tag 01HC). Kan fibrations are the maps that are both left
and right fibrations (Part InfinityCategoryFoundations §5.3, tag 014L).

*Needs:* §1.3.4, §1.3.9, §2.2.4, §2.3.1, §2.3.3, §2.3.8; Part InfinityCategoryFoundations §5.3 (tag 014L), §7.1
(tag 01GV), §7.9 (tag 01HC), §7.3 (tag 01G0).

**2.3.10.** Prove the fiberwise criterion for equivalences of fibrations (Kerodon, Prop. 5.1.7.15, tag 028B; HTT,
Cor. 2.4.4.4, p. 132). Let `F : C ⟶ D` be a morphism over `E` between locally cartesian fibrations `U : C ⟶ E` and
`V : D ⟶ E`. Then `F` is an equivalence of inner fibrations over `E` if and only if (1) for every vertex `E` of `E`
the map of fibers `F_E : C_E ⟶ D_E` is an equivalence of ∞-categories, and (2) `F` carries locally `U`-cartesian
edges to locally `V`-cartesian edges. When `U` and `V` are cartesian fibrations, (2) says that `F` carries
`U`-cartesian edges to `V`-cartesian edges, which is Kerodon's statement. Dually for locally cocartesian
fibrations. The route: for arbitrary inner fibrations, `F` is an equivalence over `E` if and only if its pullback
`F_e` along every edge `e : Δ[1] ⟶ E` is an equivalence of ∞-categories; this follows from §2.3.4 (4) and Part
InfinityCategoryFoundations §12.3 (tag 01JX), since the preimage in `Δ[n] ×_E C` of a pair of vertices `i ≤ j` is a
full subcategory which is the pullback of `C` along an edge, every object lies in a fiber, and morphism spaces from
a vertex over `j` to a vertex over `i < j` are empty. Over `Δ[1]` the pullbacks of `U` and `V` are cartesian
fibrations of ∞-categories (§2.1.1), hence isofibrations (§1.3.5), their cartesian edges are the locally cartesian
edges of `U`, `V` over `e` and the isomorphisms of the fibers (§1.3.6), and §2.2.3 with `F̄ = id` applies.

*Needs:* §1.3.5, §1.3.6, §2.1.1, §2.2.3, §2.3.4; Part InfinityCategoryFoundations §12.3 (tag 01JX).

**2.3.11.** Prove the fiberwise criterion for right fibrations (Kerodon, Cor. 5.1.7.16, tag 028C). Let `F : C ⟶ D`
be a morphism over `E` between right fibrations. Then `F` is an equivalence of inner fibrations over `E` if and
only if for every vertex `E` of `E` the map of fibers `F_E : C_E ⟶ D_E` is a homotopy equivalence of Kan complexes.
Dually for left fibrations. Equivalently (Part InfinityCategoryFoundations §9.2.3; Cisinski, Thm 4.1.16), `F` is a
contravariant equivalence over `E`. The route: §2.3.10, every edge of `D` being
`V`-cartesian (§1.3.9).

*Needs:* §1.3.9, §2.3.10; Part InfinityCategoryFoundations §9.2.3.

### Examples

- For a partially ordered set `Q`, let `Chain[Q]` be the set of finite nonempty linearly ordered subsets of `Q`,
  ordered by inclusion, and `Max : Chain[Q] ⟶ Q` the map taking the largest element. Then `N(Max)` is a locally
  cocartesian fibration, and for `Q = [n]`, `n ≥ 2`, it is not a cocartesian fibration (Kerodon, Exercise 5.1.5.3,
  tag 01S3): the locally cocartesian edges `{0} ⊆ {0, 1}` and `{0, 1} ⊆ {0, 1, 2}` compose to `{0} ⊆ {0, 1, 2}`,
  which is not locally cocartesian, since `{0} ⊆ {0, 2}` lies over the same edge.
- Let `X` be the partially ordered set generated by `a < b < u < x` and `a < t < x` (so `t` is incomparable with
  `b` and `u`), and `r : N(X) ⟶ Δ[1] × Δ[1]` the map `a, b ↦ (0, 0)`, `u ↦ (1, 0)`, `t ↦ (0, 1)`, `x ↦ (1, 1)`.
  Then `r` is a locally cartesian fibration, the second projection `π₂` and `π₂ ∘ r` are cartesian fibrations over
  `Δ[1]`, `r` carries `(π₂ ∘ r)`-cartesian edges to `π₂`-cartesian edges and is a cartesian fibration on both
  fibers of `π₂ ∘ r`; but `r` is not a cartesian fibration, because the only lift `t ⟶ x` of `(0, 1) ⟶ (1, 1)` is
  not `r`-cartesian (`b ≤ x` and `r(b) ≤ r(t)` while `b ≰ t`). This is Kerodon, Warning 5.1.5.20 (tag 01VA).
  Moreover the first projection `π₁` is a cartesian fibration and `π₁ ∘ r` is not locally cartesian: the elements
  `a, b, t` over `0` below `x` have no largest element. This is Kerodon, Warning 5.1.5.8 (tag 01V4).
- Let `E` be an ∞-category and `E′ ⊊ E` a full subcategory whose inclusion `ι` is an equivalence of ∞-categories
  (for instance one vertex of the nerve of a contractible groupoid with two objects). Then `ι : E′ ⟶ E` is a
  categorical equivalence over `E` between the inner fibrations `ι` and `id_E`, and it is not an equivalence of
  inner fibrations over `E`, since it is not an equivalence on the fibers over the vertices outside `E′`, where
  the empty fiber of `ι` maps to the point (Kerodon, Warning 5.1.7.6, tag 0286). The same example with `V = ι`,
  `C = Δ[0]` and two isomorphic objects, one in `E′` and one outside, shows that §2.3.7 fails for inner fibrations
  (Kerodon, Warning 5.1.7.12, tag 028F).

### Dependencies

The layer uses Tau Ceti's `SSet.ihomOver`, `SSet.core`, `SSet.coherentIso`, `SSet.Edge.IsEquivalence` and
`SSet.fiber.kanComplex_of_rightFibration`, and Mathlib's inner fibrations and `HomotopicalAlgebra.ModelCategory`
with Whitehead's theorem. From Layer 1 it uses cartesian, cocartesian and locally cartesian edges, cartesian
fibrations and their stability properties (§1.1, §1.2, §1.3). From Part InfinityCategoryFoundations it uses the
fiberwise criterion for homotopy equivalences of Kan fibrations (§1.2), homotopy pullback squares of Kan complexes
(§2.1), inner fibrations, inner anodyne maps, left and right fibrations and slices (§5.1, §5.2, §5.3, §5.6),
isofibrations of ∞-categories, cores and natural isomorphisms (§7.1, §7.2), equivalences, categorical
equivalences and isofibrations of simplicial sets (§7.3), the cylinder `J × −` (§7.4.2), the Joyal model structure
with its fibrations and the lifting property of isofibrations (§7.6, §7.6.1, §7.6.3), `hQCat` (§7.9), further
properties of isofibrations (§7.10), categorical pullback squares and isofibrant diagrams (§8.2, §8.3), the
fiberwise criterion for contravariant equivalences (§9.2.3), morphism spaces, oriented fiber products and the
composition law (§10.1, §10.3, §10.4), truncated morphisms of Kan complexes (§11.1), locally truncated
∞-categories (§11.4), fully faithful, `n`-faithful and essentially surjective functors and the recognition of
equivalences (§12.1, §12.2, §12.3) and size conditions on ∞-categories (§14.2, §14.4).

## Layer 3: Covariant transport and fibrations over `Δ[1]`

This layer's targets are the existence and uniqueness of covariant transport (§3.1.6), the theorem that
cocartesian fibrations over `Δ[1]` are mapping cylinders (§3.2.14, §3.2.15), and the homotopy transport
representation `hTr_{E/C} : hC → hQCat` (§3.3.2). Covariant transport along an edge `f : C → D` of the base of a
cocartesian fibration `U : E → C` is a functor `f_! : E_C → E_D`, unique up to isomorphism; §3.1 constructs it
from cocartesian lifts of homotopies, which rest on exponentiation (§1.4), together with contravariant transport
`f^* : E_D → E_C` for cartesian fibrations and the cases of Kan fibrations and covering maps. The mapping-cylinder
theorem needs the relative join `C ⋆_E D`, which realizes a functor of ∞-categories `F : C → D` as the transport
functor of the cocartesian fibration `C ⋆_D D → Δ[1]` and is a model of the mapping cylinder of `F` (§3.2); with
the fiberwise equivalence theorem of Layer 2 it shows that a cocartesian fibration over `Δ[1]` is recovered up to
equivalence from its two fibers and its transport functor. Transport is compatible with composition, so it
assembles into `hTr_{E/C}`, and into `hTr_{E/C} : (hC)ᵒᵖ → hQCat` for a cartesian fibration (§3.3). Layer 4 uses
the relative join and the mapping-cylinder theorem for scaffolds, and Layers 6 and 7 use transport and `hTr`.

The order of the sections is forced as follows. §3.1 rests on Layer 1: the definition of covariant transport
(§3.1.3) uses locally cocartesian edges (§1.2.7) and cocartesian fibrations (§1.3.1), and the cocartesian lifts of
homotopies (§3.1.4, §3.1.5), from which §3.1.6 follows, use exponentiation (§1.4.4). §3.2 uses §3.1 and Layer 2:
the transport functor of `C ⋆_D D → Δ[1]` is identified through §3.1.3 (§3.2.10) and §3.1.8 (§3.2.11), §3.2.15 and
§3.2.16 use §3.1.6, and the mapping-cylinder theorem (§3.2.14) uses the fiberwise equivalence theorem (§2.2.3).
§3.3 uses §3.1 (§3.1.3, §3.1.6 to §3.1.9, §3.1.11 to §3.1.13) and not §3.2.

Throughout, the fiber of `U : E → C` over a vertex `C` is the library's `SSet.fiber U C`, written `E_C`; a homotopy
parametrized by `K` is a map `K × Δ[1] → E`, with the parameter as the first factor as in `SSet.ι₀`, `SSet.ι₁` and
`SSet.CoCartesianTransport.homotopy`; an isomorphism of an ∞-category is an edge satisfying `SSet.Edge.IsEquivalence`.
Layer 7 uses the same notation.

### 3.1 Covariant and contravariant transport

**3.1.1.** Construct covariant transport for a cocartesian fibration of ordinary categories (Kerodon, Prop.
5.2.2.1, tag 01SA; Construction 5.2.2.2, tag 023T). Let `U : E ⥤ C` be a functor of categories, `f : C → D` a
morphism of `C`, and suppose given for every object `X` of the fiber `E_C` (Mathlib's `CategoryTheory.Functor.Fiber
U C`) an object `f_!(X)` of `E_D` and a morphism `f̃_X : X → f_!(X)` of `E` with `U.IsStronglyCocartesian f f̃_X`.
Then there is a unique functor `f_! : E_C ⥤ E_D` with the given values on objects for which `X ↦ f̃_X` is a natural
transformation from the inclusion `E_C ⥤ E` to the composite of `f_!` with the inclusion `E_D ⥤ E`. API: `f_!(u)`
is characterized by `f_!(u) ∘ f̃_X = f̃_Y ∘ u` and lies over `𝟙 D`; for `f = 𝟙 C` and `f̃_X = 𝟙 X` the functor is
the identity; when `U` is a cocartesian fibration (every morphism of `C` has a strongly cocartesian lift with given
source) a system of lifts exists by choice. The route: existence and uniqueness of `f_!(u)` is the universal
property of `f̃_X`; functoriality by uniqueness.

*Needs:* Mathlib `CategoryTheory.Functor.Fiber`, `CategoryTheory.Functor.IsStronglyCocartesian`,
`CategoryTheory.Functor.IsHomLift`.

**3.1.2.** Prove that the transport functor of §3.1.1 does not depend on the system of lifts up to unique
isomorphism (Kerodon, Warning 5.2.2.3, tag 01SC). If `{f̃_X}` and `{f̃′_X}` are two systems of strongly cocartesian
lifts of `f`, with transport functors `f_!` and `f_!′`, there is a unique natural isomorphism `α : f_! ≅ f_!′` with
components in the fiber `E_D` such that `α_X ∘ f̃_X = f̃′_X` for every object `X` of `E_C`. The route: uniqueness
of strongly cocartesian lifts up to unique isomorphism over the identity.

*Needs:* §3.1.1.

**3.1.3.** Define covariant transport along an edge (Kerodon, Def. 5.2.2.4, tag 019N; HTT, Lemma 2.1.1.4, p. 58 for
left fibrations). Let `U : E → C` be an inner fibration of simplicial sets and `f : C → D` an edge of `C`. A map
`F̃ : E_C × Δ[1] → E` witnesses a functor `F : E_C → E_D` as given by covariant transport along `f` when: (1) `U ∘
F̃` is the projection to `Δ[1]` followed by `f : Δ[1] → C`; (2) the restriction of `F̃` to `E_C × {0}` is the
inclusion `E_C ⊆ E` and its restriction to `E_C × {1}` is `F` followed by the inclusion `E_D ⊆ E`; (3) for every
vertex `X` of `E_C` the edge `F̃|_{{X} × Δ[1]}` of `E` is locally `U`-cocartesian. The functor `F` is given by
covariant transport along `f` when a witness exists. The witnesses are packaged as a structure with fields
`functor`, `homotopy` and the three conditions, with the field names and the product order of Tau Ceti's
`SSet.CoCartesianTransport`. API: when `U` is a cocartesian fibration, condition (3) is equivalent to: every edge
`F̃|_{{X} × Δ[1]}` is `U`-cocartesian (§1.3.1), so the witnesses are exactly the terms of
`SSet.CoCartesianTransport U f`, and equivalently the maps `F̃` satisfying (1) and (2) which carry every edge `{X}
× Δ[1]` to a `U`-cocartesian edge (Kerodon, Example 5.2.2.12, tag 02RA); the projection `E_C × Δ[1] → E_C ⊆ E`
witnesses the identity of `E_C` as given by covariant transport along the degenerate edge `id_C` (Kerodon, Example
5.2.2.5, tag 019P; uses §1.2.7); a witness for `f` with respect to `U` is the same as a witness for the
nondegenerate edge of `Δ[1]` with respect to the pullback `Δ[1] ×_C E → Δ[1]` along `f`, and more generally
witnesses pull back along every map `g : C′ → C` and edge `f′` with `g(f′) = f`
(`SSet.CoCartesianTransport.baseChange` for cocartesian fibrations); the notion depends only on the edge `f`
(`SSet.CoCartesianTransport.ofEdgeEq`).

*Needs:* §1.2.7, §1.3.1; Tau Ceti `SSet.fiber`, `SSet.CoCartesianTransport`,
`SSet.CoCartesianTransport.baseChange`, `SSet.CoCartesianTransport.ofEdgeEq`.

**3.1.4.** Define cocartesian lifts of homotopies (Kerodon, Def. 5.2.2.10, tag 02R8; Remark 5.2.2.11, tag 02R9).
Let `U : E → C` be a cocartesian fibration and `K` a simplicial set. A map `H : K × Δ[1] → E` is a `U`-cocartesian
lift of `H̄ = U ∘ H` when for every vertex `x` of `K` the edge `H|_{{x} × Δ[1]}` of `E` is `U`-cocartesian. Dually,
for a cartesian fibration `U`, `H` is a `U`-cartesian lift of `U ∘ H` when all edges `H|_{{x} × Δ[1]}` are
`U`-cartesian. API: `H` is a `U`-cocartesian lift if and only if the corresponding edge of `Fun(K, E)` is
`U^K`-cocartesian (§1.4.4); cocartesian lifts are stable under precomposition with `g × id` for every `g : K′ → K`,
under postcomposition with a map `T : E → E′` over `C` that carries `U`-cocartesian edges to `U′`-cocartesian
edges, and under base change of `U`; the composite of two cocartesian lifts along a family of 2-simplices `K × Δ[2]
→ E` is a cocartesian lift (§1.3.7, dual form).

*Needs:* §1.4.4; Tau Ceti `SSet.Edge.IsCoCartesian`, `SSet.Edge.IsCartesian`.

**3.1.5.** Prove existence and uniqueness of cocartesian lifts of homotopies (Kerodon, Lemma 5.2.2.13, tag 02RB).
Let `U : E → C` be a cocartesian fibration, `K` a simplicial set, `H₀ : K → E` and `H̄ : K × Δ[1] → C` maps with
`H̄|_{K × {0}} = U ∘ H₀`. (1) There is a `U`-cocartesian lift `H : K × Δ[1] → E` of `H̄` with `H|_{K × {0}} = H₀`.
(2) Let `ḡ = H̄|_{K × {1}}`. A vertex `G` of the ∞-category `Fun_{/C}(K, E)` of maps over `ḡ` (`SSet.ihomOver U ḡ`)
is isomorphic in that ∞-category to `H|_{K × {1}}` if and only if `G = H′|_{K × {1}}` for some `U`-cocartesian lift
`H′` of `H̄` with `H′|_{K × {0}} = H₀`. The same holds for cartesian fibrations with the roles of `0` and `1`
exchanged. The route: by §3.1.4 and §1.4.4, replace `U` by the cocartesian fibration `U^K` and `K` by `Δ[0]`; then
(1) is the definition of a cocartesian fibration and (2) is the uniqueness of cocartesian lifts up to isomorphism
in the fiber (§1.2.9, with §1.3.1).

*Needs:* §1.2.9, §1.3.1, §1.4.4, §3.1.4; Tau Ceti `SSet.ihomOver`.

**3.1.6.** Prove existence and uniqueness of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS; Notation
5.2.2.9, tag 023Y). Let `U : E → C` be a cocartesian fibration and `f : C → D` an edge of `C`. (1) There is a
functor `F : E_C → E_D` given by covariant transport along `f`, that is, `SSet.CoCartesianTransport U f` is
nonempty. (2) A functor `F′ : E_C → E_D` is given by covariant transport along `f` if and only if it is isomorphic
to `F` as an object of the ∞-category `Fun(E_C, E_D)`. Accordingly the functors given by covariant transport along
`f` form one isomorphism class `[f_!]` of `Fun(E_C, E_D)`, an element of `π₀(Fun(E_C, E_D)^≃)`; `f_!` denotes a
representative. The route: apply §3.1.5 to `K = E_C`, `H₀` the inclusion and `H̄` the projection to `Δ[1]` followed
by `f`, noting that `Fun_{/C}(E_C, E)` over the constant map at `D` is `Fun(E_C, E_D)`. The implication from left
to right in (2) is also Tau Ceti's `SSet.CoCartesianTransport.exists_isEquivalence`.

*Needs:* §3.1.3, §3.1.5; Tau Ceti `SSet.CoCartesianTransport.exists_isEquivalence`.

**3.1.7.** Prove that covariant transport is functorial in the fibration (Kerodon, Remark 5.2.2.14, tag 05J5). Let
`U : E → C` and `U′ : E′ → C` be cocartesian fibrations and `T : E → E′` a map over `C` carrying `U`-cocartesian
edges to `U′`-cocartesian edges. Let `f : C → D` be an edge of `C` and let `F : E_C → E_D` and `F′ : E′_C → E′_D`
be given by covariant transport along `f`. Then `T_D ∘ F` and `F′ ∘ T_C` are isomorphic objects of `Fun(E_C,
E′_D)`, where `T_C`, `T_D` are the maps of fibers (`SSet.fiber.map`). The route: for witnesses `F̃` and `F̃′`, the
maps `T ∘ F̃` and `F̃′ ∘ (T_C × id)` are `U′`-cocartesian lifts of the same map with the same restriction to `E_C ×
{0}`; apply §3.1.5(2).

*Needs:* §3.1.4, §3.1.5, §3.1.6; Tau Ceti `SSet.fiber.map`.

**3.1.8.** Define contravariant transport along an edge (Kerodon, Def. 5.2.2.15, tag 01VN; HTT, Def. 5.2.1.1, p. 335).
Let `U : E → C` be an inner fibration and `f : C → D` an edge of `C`. A map `F̃ : E_D × Δ[1] → E` witnesses a functor
`F : E_D → E_C` as given by contravariant transport along `f` when: (1) `U ∘ F̃` is the projection to `Δ[1]` followed
by `f`; (2) the restriction of `F̃` to `E_D × {1}` is the inclusion `E_D ⊆ E` and its restriction to `E_D × {0}` is
`F` followed by the inclusion `E_C ⊆ E`; (3) for every vertex `Y` of `E_D` the edge `F̃|_{{Y} × Δ[1]}` is locally
`U`-cartesian. The target of this label is a structure of witnesses, parallel to Tau Ceti's
`SSet.CoCartesianTransport`. API: `F : E_C → E_D` is given by covariant transport along `f` with respect to `U` if and
only if `Fᵒᵖ` is given by contravariant transport along `fᵒᵖ` with respect to `Uᵒᵖ : Eᵒᵖ → Cᵒᵖ`, the witnesses
corresponding under `(K × Δ[1])ᵒᵖ ≅ Kᵒᵖ × Δ[1]` (Kerodon, Remark 5.2.2.16, tag 019W); the identity of `E_C` is given
by contravariant transport along `id_C`; when `U` is a cartesian fibration condition (3) is equivalent to: all edges
`F̃|_{{Y} × Δ[1]}` are `U`-cartesian; base change as in §3.1.3.

*Needs:* §1.2.7, §1.3.1, §3.1.3; Tau Ceti `SSet.Edge.isCoCartesian_iff_isCartesian_opEquiv`.

**3.1.9.** Prove existence and uniqueness of contravariant transport (Kerodon, Prop. 5.2.2.17, tag 019X; Notation
5.2.2.18, tag 019Y; HTT, Prop. 5.2.1.3, p. 336, parts (1) and (2) for fibers). Let `U : E → C` be a cartesian
fibration and `f : C → D` an edge. There is a functor `F : E_D → E_C` given by contravariant transport along `f`,
and a functor `F′ : E_D → E_C` is given by contravariant transport along `f` if and only if it is isomorphic to `F`
in `Fun(E_D, E_C)`. The isomorphism class is written `[f^*]` and a representative `f^*`. The functoriality
statement of §3.1.7 holds for maps `T : E → E′` over `C` between cartesian fibrations that carry cartesian edges to
cartesian edges. The route: apply §3.1.6 and §3.1.7 to `Uᵒᵖ`, using §3.1.8 and `Fun(K, X)ᵒᵖ ≅ Fun(Kᵒᵖ, Xᵒᵖ)`.

*Needs:* §3.1.6, §3.1.7, §3.1.8.

**3.1.10.** Prove that nerves carry ordinary transport functors to transport functors (Kerodon, Example 5.2.2.7,
tag 01VR). Let `U : E ⥤ C` be a cocartesian fibration of categories, `f : C → D` a morphism of `C`, `{f̃_X}` a
system of strongly cocartesian lifts of `f` and `f_! : E_C ⥤ E_D` the functor of §3.1.1. Under the isomorphism
`nerve (E_C) ≅ fiber (nerveMap U) C` (`CategoryTheory.nerve.fiberIso`), the natural transformation `X ↦ f̃_X`,
regarded as a map `nerve(E_C) × Δ[1] → nerve(E)`, witnesses `nerve(f_!)` as given by covariant transport along the
edge `f` of `nerve(C)` with respect to the cocartesian fibration `nerveMap U`. The dual statement holds for
cartesian fibrations of categories and contravariant transport. The route: a strongly cocartesian morphism of `E`
is a `nerveMap U`-cocartesian edge (`CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian`), and
`nerveMap U` is a cocartesian fibration by `CategoryTheory.nerve.coCartesianFibration_nerveMap_iff`.

*Needs:* §3.1.1, §3.1.3; Tau Ceti `CategoryTheory.nerve.fiberIso`,
`CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian`,
`CategoryTheory.nerve.coCartesianFibration_nerveMap_iff`.

**3.1.11.** Construct covariant transport for left covering maps (Kerodon, Construction 5.2.0.1, tag 027S; Example
5.2.0.2, tag 0351; Example 5.2.2.6, tag 0355). Let `U : E → C` be a left covering map of simplicial sets (Part
InfinityCategoryFoundations §5.3, tag 022N): every lifting problem of `{0} ⊆ Δ[n]`, `n ≥ 1`, against `U` has a
unique solution. Each fiber `E_C` is a discrete simplicial set (tag 022X), identified with its set of vertices. For
an edge `f : C → D` of `C` and a vertex `X` of `E_C` there is a unique edge `f̃_X` of `E` with source `X` and
`U(f̃_X) = f`; its target is `f_!(X)`. This defines the covariant transport function `f_! : E_C → E_D`. Prove:
`(id_C)_!` is the identity; `U` is a cocartesian fibration (a left covering map is a left fibration); the map of
discrete simplicial sets determined by `f_!` is the unique functor `E_C → E_D` given by covariant transport along
`f` in the sense of §3.1.3. Dually a right covering map has contravariant transport functions `f^* : E_D → E_C`.
The route: the witness `E_C × Δ[1] → E` is the coproduct over the vertices `X` of the edges `f̃_X`; uniqueness of
the witness is unique lifting of `E_C × {0} ⊆ E_C × Δ[1]`, which is a coproduct of copies of `{0} ⊆ Δ[1]`.

*Needs:* §1.3.9, §3.1.3, §3.1.6; Part InfinityCategoryFoundations §5.3 (tags 022N, 022X).

**3.1.12.** Prove that for a Kan fibration covariant and contravariant transport are mutually inverse (Kerodon, Prop.
5.2.2.19, tag 01A1). Let `U : E → C` be a Kan fibration and `f : C → D` an edge of `C`. Then `U` is a cocartesian and
a cartesian fibration with Kan complexes as fibers, and the classes `[f_!] ∈ Hom_{hKan}(E_C, E_D)` and
`[f^*] ∈ Hom_{hKan}(E_D, E_C)` are inverse isomorphisms of the homotopy category `hKan` of Kan complexes. The route: the
projection `π : Fun(E_C, E) ×_{Fun(E_C, C)} C → C` is a Kan fibration (Mathlib's `SSet.fibration_pullbackObjObjπ`;
Kerodon, Cor. 3.1.3.2, tag 00TL). A witness for `f_!` and the composite of a witness for `f^*` with `f_! × id` are two
edges of the total space over `f` with the same target; filling the horn `Λ[2, 2]` over the degenerate 2-simplex
`s₀(f)` produces an edge over `id_C` from `id_{E_C}` to `f^* ∘ f_!`, which is a homotopy. The other composite is
symmetric.

*Needs:* §1.3.9, §3.1.6, §3.1.9; Mathlib `SSet.fibration_pullbackObjObjπ`; Part InfinityCategoryFoundations
§1.1 (tag 00TY).

**3.1.13.** Prove the transport criterion for Kan fibrations (Kerodon, Thm 5.2.2.20, tag 01A2; HTT, Prop. 2.1.3.1, p.
66). For a map `U : E → C` of simplicial sets the following are equivalent: (1) `U` is a Kan fibration; (2) `U` is a
left fibration and for every edge `f : C → D` of `C` the class `[f_!]` is an isomorphism of `hKan`, that is, `f_!` is
a homotopy equivalence of Kan complexes; (3) `U` is a right fibration and for every edge `f` the class `[f^*]` is an
isomorphism of `hKan`. The route: (1) ⇒ (2) is §3.1.12. For (2) ⇒ (1) it suffices that `U` is a right fibration, that
is, that `θ : Fun(Δ[1], E) → Fun({1}, E) ×_{Fun({1}, C)} Fun(Δ[1], C)` is a trivial Kan fibration (Part
InfinityCategoryFoundations §5.4, tag 00TE). `θ` is a left fibration (Tau Ceti's `SSet.leftFibration_pullbackObjObjπ`,
Kerodon tag 00TP). For an edge `f`, the pullback `θ_f : Fun(Δ[1], E)_f → E_D` is a left fibration over a Kan complex,
hence a Kan fibration (Part InfinityCategoryFoundations §7.2, tag 01NV); evaluation at `0` is a trivial Kan fibration
`Fun(Δ[1], E)_f → E_C`, and `θ_f` composed with a section of it represents `[f_!]`. So `θ_f` is a homotopy equivalence
and its fibers are contractible (Part InfinityCategoryFoundations §1.2, tag 00X1); every fiber of `θ` is a fiber of
some `θ_f`, and a left fibration with contractible fibers is a trivial Kan fibration (Part InfinityCategoryFoundations
§7.1, tag 01NU).

*Needs:* §3.1.6, §3.1.12; Tau Ceti `SSet.leftFibration_pullbackObjObjπ`,
`SSet.IsWeakHomotopyEquivalence.of_comp_of_comp`; Part InfinityCategoryFoundations §1.2 (tag 00X1), §5.3 (tag 014L),
§5.4 (tag 00TE), §7.1 (tags 019E, 01NU), §7.2 (tag 01NV).

**3.1.14.** Prove the transport criterion for covering maps (Kerodon, Cor. 5.2.2.21, tag 0240). For a map `U : E →
C` of simplicial sets the following are equivalent: (1) `U` is a covering map (Part InfinityCategoryFoundations
§1.1, tag 021A); (2) `U` is a left covering map and for every edge `f : C → D` the transport function `f_! : E_C
→ E_D` of §3.1.11 is bijective; (3) `U` is a right covering map and for every edge `f` the transport function `f^*
: E_D → E_C` is bijective. The route: a covering map is the same as a left (or right) covering map that is a Kan
fibration (Part InfinityCategoryFoundations §5.3, tag 0230); combine with §3.1.13 and §3.1.11, a map of discrete
simplicial sets being a homotopy equivalence exactly when it is bijective.

*Needs:* §3.1.11, §3.1.13; Part InfinityCategoryFoundations §1.1 (tag 021A), §5.3 (tags 022N, 0230).

### 3.2 The relative join and cocartesian fibrations over `Δ[1]` as mapping cylinders

This section constructs the relative join `C ⋆_E D` of a cospan `C → E ← D` with its base change, colimit and
morphism-space properties (§3.2.1 to §3.2.7), proves that for a functor of ∞-categories `F : C → D` the
projection `C ⋆_D D → Δ[1]` is a cocartesian fibration whose transport functor is `F` (§3.2.8 to §3.2.11), and
that `C ⋆_D D` is a model of the mapping cylinder of `F` (§3.2.12, §3.2.13). These give the classification of
cocartesian fibrations over `Δ[1]` as mapping cylinders (§3.2.14 to §3.2.16), which the scaffold theorem
(§4.3.9) and the relative exponentials of §6.1 use; the relative join also gives the cone formula for weighted
nerves (§4.2.13).

The join `C ⋆ D` is Tau Ceti's `SSet.join C D`, with its projection `SSet.join.π` to `Δ[1]`, its inclusions
`SSet.join.inl`, `SSet.join.inr` and its universal property `SSet.join.homEquiv`: a map `K → C ⋆ D` is a map `π : K
→ Δ[1]` together with maps `K₀ → C` and `K₁ → D` from the fibers of `π` over `0` and `1` (Part
InfinityCategoryFoundations §5.5, tag 0234). A commutative square of simplicial sets is a categorical pushout
square in the sense of Part InfinityCategoryFoundations §8.2 (tag 01F7). For a map `f : X → Y` the mapping
cylinder is the pushout `(X × Δ[1]) ⊔_{X × {1}} Y`; it maps to `Δ[1]`.

**3.2.1.** Construct the relative join (Kerodon, Construction 5.2.3.1, tag 0242; Remark 5.2.3.2, tag 0243). For a
simplicial set `E` let `ρ_E : E × Δ[1] → E ⋆ E` be the unique map over `Δ[1]` whose restrictions to `E × {0}` and
`E × {1}` are the two inclusions of `E`. For maps `F : C → E` and `G : D → E` the join of `C` and `D` relative to
`E` is the fiber product `C ⋆_E D = (C ⋆ D) ×_{E ⋆ E} (E × Δ[1])` along `F ⋆ G` and `ρ_E`. It carries a projection
`π : C ⋆_E D → Δ[1]` and a map `ρ : C ⋆_E D → E`. API:
- universal property: maps `K → C ⋆_E D` correspond naturally in `K` to triples consisting of a map `π : K → Δ[1]`,
  a map `e : K → E`, and maps `K₀ → C`, `K₁ → D` from the fibers of `π` whose composites with `F`, `G` are the
  restrictions of `e` (tag 0243); in particular an `n`-simplex of `C ⋆_E D` is a simplex of `C`, or a simplex of
  `D`, or a triple `(σ, τ, ε)` with `σ` an `i`-simplex of `C`, `τ` a `j`-simplex of `D`, `i + j + 1 = n`, and `ε`
  an `n`-simplex of `E` with front face `F(σ)` and back face `G(τ)`;
- functoriality in the cospan `C → E ← D`, and compatibility of `π` and `ρ` with it;
- the inclusions `ι_C : C → C ⋆_E D` and `ι_D : D → C ⋆_E D` are monomorphisms, are the fibers of `π` over `0` and
  `1` (both squares over `{0} → Δ[1] ← {1}` are pullbacks), and their images are full simplicial subsets (Kerodon,
  Remark 5.2.3.3, tag 0244); `ρ ∘ ι_C = F` and `ρ ∘ ι_D = G`;
- every edge of `C ⋆_E D` lies in `C`, lies in `D`, or goes from a vertex `X` of `C` to a vertex `Y` of `D` and is
  then the same as an edge `F(X) → G(Y)` of `E`; there is no edge from a vertex of `D` to a vertex of `C`;
- if `D = ∅` then `ι_C` is an isomorphism, and if `C = ∅` then `ι_D` is an isomorphism (Kerodon, Example 5.2.3.4,
  tag 0245);
- for `E = Δ[0]` the projection `C ⋆_{Δ[0]} D → C ⋆ D` is an isomorphism (Kerodon, Example 5.2.3.5, tag 0246);
- for `F = G = id_E` the projection `E ⋆_E E → E × Δ[1]` is an isomorphism (Kerodon, Example 5.2.3.6, tag 0247);
- for a map `π : E → Δ[1]` with fibers `E₀`, `E₁` and their inclusions into `E`, the map `ρ : E₀ ⋆_E E₁ → E` is an
  isomorphism over `Δ[1]` (Kerodon, Example 5.2.3.7, tag 0248);
- opposites: `(C ⋆_E D)ᵒᵖ ≅ Dᵒᵖ ⋆_{Eᵒᵖ} Cᵒᵖ`, compatibly with `π` and the order-reversing automorphism of `Δ[1]`
  and extending `(C ⋆ D)ᵒᵖ ≅ Dᵒᵖ ⋆ Cᵒᵖ`.

*Needs:* Tau Ceti `SSet.join`, `SSet.join.π`, `SSet.join.homEquiv`, `SSet.join.map`, `SSet.join.inl`, `SSet.join.inr`,
the opposite isomorphism of joins of `TauCeti/AlgebraicTopology/SimplicialSet/Join/Op.lean`; Part
InfinityCategoryFoundations §5.5 (tags 016Y, 0234).

**3.2.2.** Prove base change for relative joins (Kerodon, Remark 5.2.3.9, tag 024A). Let `C′ → E′ ← D′` and `C → E
← D` be cospans and let `C′ → C`, `E′ → E`, `D′ → D` be maps for which both squares `C′ → E′` over `C → E` and
`D′ → E′` over `D → E` are pullbacks. Then the square formed by `C′ ⋆_{E′} D′ → E′`, `C ⋆_E D → E` and the induced maps
is a pullback. In particular, for a map `K → E`, the fiber product `K ×_E (C ⋆_E D)` is `(K ×_E C) ⋆_K (K ×_E D)`.
The route: compare maps out of a test object using the universal property of §3.2.1.

*Needs:* §3.2.1.

**3.2.3.** Prove that the relative join preserves colimits in each variable (Kerodon, Remark 5.2.3.10, tag 024B).
For a fixed map `G : D → E`, the functor `(F : C → E) ↦ (D → C ⋆_E D)` from `SSet_{/E}` to `SSet_{D/}` preserves
colimits; in particular `C ↦ C ⋆_E D` preserves monomorphisms, pushouts and filtered colimits and carries `∅` to
`D`. The symmetric statement holds for the variable `D`. The route: by the description of simplices in §3.2.1, the
set of `n`-simplices of `C ⋆_E D` not in `D` is a coproduct over `0 ≤ i ≤ n` of sets `C_i ×_{E_i} P_i`, where `P_i`
depends only on `G`; colimits in `SSet_{/E}` are computed levelwise and pullbacks of sets along a fixed map
preserve colimits.

*Needs:* §3.2.1.

**3.2.4.** Prove the nerve formula for relative joins (Kerodon, Example 5.2.3.8, tag 0249). For functors of
categories `F : C ⥤ E` and `G : D ⥤ E`, define the category `C ⋆_E D` with objects the disjoint union of the
objects of `C` and `D` and with `Hom(X, Y)` equal to `Hom_C(X, Y)` for `X, Y` in `C`, to `Hom_D(X, Y)` for `X, Y`
in `D`, to `Hom_E(F X, G Y)` for `X` in `C` and `Y` in `D`, and empty for `X` in `D` and `Y` in `C`, with
composition induced by `C`, `D`, `E`, `F`, `G`. Then `nerve(C) ⋆_{nerve(E)} nerve(D)` is isomorphic to `nerve(C ⋆_E D)`,
compatibly with the inclusions and the projections to `Δ[1]` and `nerve(E)`. The route: the universal property
of §3.2.1 evaluated on simplices, a functor `[n] ⥤ C ⋆_E D` being a cut of `[n]` together with compatible functors
to `C`, `D` and `E`.

*Needs:* §3.2.1; Mathlib `CategoryTheory.nerve`.

**3.2.5.** Prove that relative joins of inner fibrations are inner fibrations (Kerodon, Lemma 5.2.3.13, tag 02RF,
with Lemma 5.2.3.12, tag 024D). Let `U : C → C′`, `W : E → E′`, `V : D → D′` be inner fibrations forming a map of
cospans from `C → E ← D` to `C′ → E′ ← D′`. Then the induced map `C ⋆_E D → C′ ⋆_{E′} D′` is an inner fibration.
The route: the map factors as `C ⋆_E D → C ⋆_{E′} D → C′ ⋆_{E′} D′`; the first map is a pullback of
`E × Δ[1] = E ⋆_E E → E ⋆_{E′} E` and the second a pullback of `C ⋆ D → C′ ⋆ D′`, an inner fibration by Part
InfinityCategoryFoundations §5.5 (tag 02QU). For the first, an inner horn in `E × Δ[1]` over a simplex of `E ⋆_{E′} E`
with nonconstant projection to `Δ[1]` is filled by filling its `E`-component along `W` (tag 024D); with constant
projection the two sides agree.

*Needs:* §3.2.1; Part InfinityCategoryFoundations §5.5 (tag 02QU).

**3.2.6.** Prove that the relative join of ∞-categories is an ∞-category (Kerodon, Prop. 5.2.3.11, tag 024C). If `F
: C → E` and `G : D → E` are functors of ∞-categories, then `C ⋆_E D` is an ∞-category and `π : C ⋆_E D → Δ[1]` is
an inner fibration, hence an isofibration. The route: §3.2.5 applied to the map of cospans to `Δ[0] → Δ[0] ← Δ[0]`,
whose relative join is `Δ[1]`.

*Needs:* §3.2.5; Part InfinityCategoryFoundations §5.1 (tag 01BJ), §7.1 (tag 01GV).

**3.2.7.** Prove the formula for morphism spaces in a relative join (Kerodon, Remark 5.2.3.14, tag 024F). Let `F :
C → E` and `G : D → E` be maps of simplicial sets and `X`, `Y` vertices of `C ⋆_E D`. There are canonical
isomorphisms of simplicial sets `Hom_{C ⋆_E D}(X, Y) ≅ Hom_C(X, Y)` for `X, Y` in `C`, `≅ Hom_D(X, Y)` for `X, Y`
in `D`, `≅ Hom_E(F X, G Y)` for `X` in `C` and `Y` in `D`, and `Hom_{C ⋆_E D}(X, Y) = ∅` for `X` in `D` and `Y` in
`C`; here `Hom` is `SSet.mappingSpace`. The same four formulas hold for the left-pinched and right-pinched morphism
spaces `Hom^L` and `Hom^R`. The route: a map `K × Δ[1] → C ⋆_E D` constant on `K × {0}` at `X ∈ C` and on `K × {1}`
at `Y ∈ D` has projection to `Δ[1]` the second projection, so by the universal property it is a map `K × Δ[1] → E`
with the corresponding constancy; the pinched cases use the universal property on `K ⋆ Δ[0]` and `Δ[0] ⋆ K`.

*Needs:* §3.2.1; Tau Ceti `SSet.mappingSpace`, `SSet.leftMappingSpace`, `SSet.rightMappingSpaceOver`; Part
InfinityCategoryFoundations §10.1 (tag 01J5), §10.4 (tag 01KX).

**3.2.8.** Prove the criterion for cocartesian edges of a relative join (Kerodon, Lemma 5.2.3.16, tag 02RG). Let `U
: C → C′`, `V : D → D′` be maps of simplicial sets and `F : C → D`, `F′ : C′ → D′` maps with `V ∘ F = F′ ∘ U`, and
let `W : C ⋆_D D → C′ ⋆_{D′} D′` be the induced map (relative joins along `F`, `id_D` and `F′`, `id_{D′}`). Let `e`
be an edge of `C ⋆_D D` such that (1) if `e` lies in `C`, then `e` is `U`-cocartesian as an edge of `C`, and (2)
the image of `e` under `ρ : C ⋆_D D → D` is `V`-cocartesian. Then `e` is `W`-cocartesian. The route: a horn
`Λ[n, 0] → C ⋆_D D` with initial edge `e` over a simplex of `C′ ⋆_{D′} D′` lying in `C′` is filled by (1); over a simplex
not in `C′` the lifting problem is equivalent, through `ρ` and the universal property, to one for `V` with initial
edge `ρ(e)`, filled by (2).

*Needs:* §3.2.1; Tau Ceti `SSet.Edge.isCoCartesian_of_hornFilling_zero`,
`SSet.Edge.IsCoCartesian.exists_lift_horn_zero`.

**3.2.9.** Prove that a relative join of cocartesian fibrations is a cocartesian fibration (Kerodon, Lemma
5.2.3.17, tag 02RH). In the situation of §3.2.8 assume that `U` and `V` are cocartesian fibrations and that `F`
carries `U`-cocartesian edges to `V`-cocartesian edges. Then `W : C ⋆_D D → C′ ⋆_{D′} D′` is a cocartesian
fibration, and an edge of `C ⋆_D D` is `W`-cocartesian if and only if it satisfies conditions (1) and (2) of
§3.2.8. Dually, for cartesian fibrations `U : C → C′`, `V : D → D′` and `G : D → C`, `G′ : D′ → C′` with
`U ∘ G = G′ ∘ V` and `G` preserving cartesian edges, `C ⋆_C D → C′ ⋆_{C′} D′` is a cartesian fibration with the dual
description of cartesian edges. The route: `W` is an inner fibration by §3.2.5; edges satisfying (1) and (2) are
cocartesian by §3.2.8, and lifts of this kind exist in each of the three cases (source and target in `C′`; source
in `C′` and target in `D′`; both in `D′`) by the hypotheses on `U`, `V`, `F`; a `W`-cocartesian edge differs from
such a lift by an isomorphism of a fiber (§1.2.9), which preserves conditions (1) and (2).

*Needs:* §1.2.9, §1.3.1, §3.2.5, §3.2.8.

**3.2.10.** Prove that every functor is a covariant transport functor (Kerodon, Prop. 5.2.3.15, tag 024J; Example
5.2.3.18, tag 02RJ). Let `F : C → D` be a functor of ∞-categories and `M = C ⋆_D D` the relative join along `F` and
`id_D`. (1) The projection `π : M → Δ[1]` is a cocartesian fibration of ∞-categories, with fibers `C` over `0` and
`D` over `1`. (2) A morphism `e : X → Y` of `M` is `π`-cocartesian if and only if either `X, Y ∈ C` and `e` is an
isomorphism of `C`, or `X, Y ∈ D` and `e` is an isomorphism of `D`, or `X ∈ C`, `Y ∈ D` and the corresponding
morphism `F(X) → Y` of `D` is an isomorphism. (3) The map `C × Δ[1] ≅ C ⋆_C C → C ⋆_D D` induced by `F` witnesses
`F` as given by covariant transport along the nondegenerate edge of `Δ[1]`. The route: (1) and (2) are §3.2.9 for
`C′ = D′ = Δ[0]`, cocartesian edges over a point being isomorphisms (§1.1.3); for (3) the edge `{X} × Δ[1]`
corresponds to the identity of `F(X)`.

*Needs:* §1.1.3, §3.1.3, §3.2.1, §3.2.6, §3.2.9.

**3.2.11.** Prove that every functor is a contravariant transport functor (Kerodon, Variant 5.2.3.19, tag 024K;
HTT, Prop. 5.2.1.3, p. 336, part (1)). Let `G : D → C` be a functor of ∞-categories and `M = C ⋆_C D` the relative
join along `id_C` and `G`. Then `π : M → Δ[1]` is a cartesian fibration of ∞-categories with fibers `C` over `0`
and `D` over `1`; a morphism `X → Y` with `X ∈ C`, `Y ∈ D` is `π`-cartesian if and only if the corresponding
morphism `X → G(Y)` of `C` is an isomorphism; and the map `D × Δ[1] ≅ D ⋆_D D → C ⋆_C D` induced by `G` witnesses
`G` as given by contravariant transport along the nondegenerate edge of `Δ[1]`. The route: apply §3.2.10 to `Gᵒᵖ`
and use the opposite isomorphism of §3.2.1 and §3.1.8.

*Needs:* §3.1.8, §3.2.10.

**3.2.12.** Prove that the relative join is a model of the mapping cylinder (Kerodon, Prop. 5.2.4.5, tag 024R). Let `f
: X → Y` be a map of simplicial sets. Then the square with vertices `X × {1}`, `Y`, `X × Δ[1]`, `X ⋆_Y Y`, whose lower
map is `X × Δ[1] ≅ X ⋆_X X → X ⋆_Y Y`, is a categorical pushout square; equivalently the comparison map
`λ_X : (X × Δ[1]) ⊔_{X × {1}} Y → X ⋆_Y Y` is a categorical equivalence. For `Y = Δ[0]` this is the statement that the comparison
`X ⋄ Δ[0] → X ⋆ Δ[0]` from the blunt join is a categorical equivalence (Kerodon, Example 5.2.4.6, tag 024S; Part
InfinityCategoryFoundations §10.2, tag 01HZ). The route is Kerodon's. By the fiberwise criterion for categorical
equivalences (Part InfinityCategoryFoundations §13.3, tag 023D) and base change (§3.2.2), reduce to `Y = Δ[n]`. Both
sides preserve filtered colimits and pushouts along monomorphisms in `X` (§3.2.3), and categorical equivalences are
stable under filtered colimits (Part InfinityCategoryFoundations §13.3, tag 01HH) and homotopy invariant for pushouts
along monomorphisms (Part InfinityCategoryFoundations §8.2, tags 01FB, 01FJ), so by induction on cells reduce to
`f : Δ[m] → Δ[n]`. If `f(m) < n`, then `X ⋆_Y Y` is the right cone on `X ⋆_{Δ[n−1]} Δ[n−1]` and `λ_X` differs from the cone
of the corresponding map for `Δ[n−1]` by an inner anodyne map (Part InfinityCategoryFoundations §5.6, tag 0235, with
Part InfinityCategoryFoundations §5.4, tag 0153), so induct on `n` using Part InfinityCategoryFoundations §10.2 (tag
01HW). If `f(m) = n`, use the filtration of `Δ[m] × Δ[1]` by horns (Part InfinityCategoryFoundations §1.1, tag 00TH),
whose steps before the last are inner anodyne and land in `∂Δ[m] ⋆_Y Y`.

*Needs:* §3.2.1, §3.2.2, §3.2.3; Part InfinityCategoryFoundations §1.1 (tag 00TH), §5.4 (tag 0153), §5.6 (tag
0235), §8.2 (tags 01F7, 01FB, 01FF, 01FJ), §10.2 (tags 01HR, 01HW, 01HZ), §13.3 (tags 01HH, 023D).

**3.2.13.** Prove homotopy invariance of the relative join `X ⋆_Y Y` (Kerodon, Cor. 5.2.4.7, tag 0357). Given a
commutative square with horizontal maps `X → Y` and `X′ → Y′` and vertical maps `X → X′`, `Y → Y′` that are
categorical equivalences, the induced map `X ⋆_Y Y → X′ ⋆_{Y′} Y′` is a categorical equivalence. The route: §3.2.12
and homotopy invariance of categorical pushout squares (Part InfinityCategoryFoundations §8.2, tag 01FB), using
that `X × Δ[1] → X′ × Δ[1]` is a categorical equivalence.

*Needs:* §3.2.12; Part InfinityCategoryFoundations §8.2 (tag 01FB).

**3.2.14.** Prove the classification of mapping cylinders over `Δ[1]` (Kerodon, Thm 5.2.4.1, tag 024N; HTT, Remark
4.3.3.3, p. 286 is the last assertion). Let `U : M → Δ[1]` be a functor of ∞-categories with fibers `M₀`, `M₁`, and
let `F : C → D`, `g : D → M₁` and `h : C × Δ[1] → M` be maps of simplicial sets such that `h` lies over the
projection to `Δ[1]` and `h|_{C × {1}} = g ∘ F`. The square with vertices `C × {1}`, `D`, `C × Δ[1]`, `M` is a
categorical pushout square if and only if: (1) `h|_{C × {0}} : C → M₀` is a categorical equivalence; (2) `g : D → M₁`
is a categorical equivalence; (3) for every vertex `c` of `C` the edge `h|_{{c} × Δ[1]}` is `U`-cocartesian. If
these conditions hold, then `U` is a cocartesian fibration. The dual statement, for squares with vertices `D ×
{0}`, `C`, `D × Δ[1]`, `M` and cartesian edges, holds as well. Since `C × {1} → C × Δ[1]` is a monomorphism, the
square is a categorical pushout square if and only if the comparison map `(C × Δ[1]) ⊔_{C × {1}} D → M` is a
categorical equivalence (Part InfinityCategoryFoundations §8.2, tag 01FF); the suggested Lean form
`categoricalEquivalences_pushoutDesc_iff` states the theorem in that form. The route: replacing `C`, `D` by
∞-categories along inner anodyne maps (obtained from the small object argument) and factoring `F` as a monomorphism
followed by a trivial Kan fibration changes neither side of the equivalence (Part InfinityCategoryFoundations §8.2, tag
01FB).
Then `(C × Δ[1]) ⊔_{C × {1}} D → C ⋆_D D` is a monomorphism and a categorical equivalence (§3.2.12), so `h` and `g`
extend to a functor `G : C ⋆_D D → M` over `Δ[1]` (Part InfinityCategoryFoundations §7.6, tag 01FS), and the
square is a categorical pushout if and only if `G` is an equivalence of ∞-categories. Since `C ⋆_D D → Δ[1]` is a
cocartesian fibration (§3.2.10) and `U` is an isofibration, the fiberwise equivalence criterion (§2.2.3 in
its cocartesian form, with tag 023S) says that `G` is an equivalence if and only if it is an equivalence on fibers
and preserves cocartesian edges, which by §3.2.10(2) is the conjunction of (1), (2), (3); the same criterion gives
that `U` is a cocartesian fibration.

*Needs:* §2.2.2, §2.2.3, §3.2.10, §3.2.12; Part InfinityCategoryFoundations §5.2 (tag 01BQ), §7.1 (tag
01GV), §7.6 (tag 01FS), §8.2 (tags 01F7, 01FB, 01FF).

**3.2.15.** Prove that a cocartesian fibration over `Δ[1]` is the mapping cylinder of its transport functor
(Kerodon, Cor. 5.2.4.2, tag 024P; Remark 5.2.4.3, tag 024Q; HTT, Prop. 5.2.1.3, p. 336, part (3)). Let `U : M →
Δ[1]` be a cocartesian fibration of ∞-categories with fibers `C = M₀` and `D = M₁`, and let `h : C × Δ[1] → M`
witness `F = h|_{C × {1}}` as given by covariant transport along the nondegenerate edge. Then the map
`(C × Δ[1]) ⊔_{C × {1}} D → M` induced by `h` and the inclusion of `D` is a categorical equivalence (suggested Lean form
`categoricalEquivalences_pushoutDesc_coCartesianTransport`, with `h` the homotopy of an
`SSet.CoCartesianTransport`). Together with §3.2.12 this
gives a zigzag of categorical equivalences `C ⋆_D D ← (C × Δ[1]) ⊔_{C × {1}} D → M` over `Δ[1]` and under `C ⊔ D`;
when `F` is a monomorphism the left map is a monomorphism and the zigzag is replaced by an equivalence of
∞-categories `C ⋆_D D → M` over `Δ[1]` restricting to the identity on `C` and `D`. Consequently two cocartesian
fibrations of ∞-categories over `Δ[1]` with the same fibers and isomorphic transport functors are isomorphic in
`hQCat` by an isomorphism compatible with the inclusions of the fibers. Dually, a cartesian fibration `U : M → Δ[1]`
with contravariant transport functor `G : D → C` receives a categorical equivalence from `C ⊔_{D × {0}} (D × Δ[1])`,
which also maps to `C ⋆_C D` by a categorical equivalence. The route: §3.2.14 with `g = id`, and the
characterization of categorical pushout squares with one leg a monomorphism (Part InfinityCategoryFoundations
§8.2, tag 01FF); for `F` a monomorphism the functor from the relative join is the extension of Part
InfinityCategoryFoundations §7.6 (tag 01FS) as in the route of §3.2.14; for the consequence, a functor isomorphic
to a transport functor is a transport functor (§3.1.6), so both fibrations receive categorical equivalences from
the mapping cylinder of one functor `F`.

*Needs:* §3.1.6, §3.2.10, §3.2.11, §3.2.12, §3.2.14; Part InfinityCategoryFoundations §7.6 (tag 01FS), §8.2 (tag
01FF).

**3.2.16.** Prove the retraction characterization of covariant transport over `Δ[1]` (Kerodon, Cor. 5.2.4.4, tag
046W). Let `U : M → Δ[1]` be a cocartesian fibration of ∞-categories and `F : M₀ → M₁` a functor. The following are
equivalent: (1) `F` is given by covariant transport along the nondegenerate edge of `Δ[1]`; (2) there is a functor
`R : M → M₁` with `R|_{M₀} = F`, `R|_{M₁} = id` that carries `U`-cocartesian morphisms of `M` to isomorphisms of `M₁`.
The route: (2) ⇒ (1): for a witness `H` of some transport functor `F′`, `R ∘ H` is a natural transformation `F → F′`
which is vertexwise an isomorphism, hence an isomorphism (Part InfinityCategoryFoundations §7.2, tag 01DK), and §3.1.6
applies. (1) ⇒ (2): by §3.2.14 and pasting (Part InfinityCategoryFoundations §8.2, tags 01FA, 01FJ) the square with
vertices `M₀ ⊔ M₀`, `M₀ ⊔ M₁`, `M₀ × Δ[1]`, `M` is a categorical pushout, so restriction along `H` identifies, up to
equivalence, functors `R : M → M₁` with prescribed restriction `(F, id)` with endomorphisms of `F` in `Fun(M₀, M₁)`
(Part InfinityCategoryFoundations §8.2, tags 0340, 01HK; Part InfinityCategoryFoundations §7.2, tag 01F3); choose `R`
with `R ∘ H` homotopic to the identity of `F`. Every `U`-cocartesian morphism from `M₀` to `M₁` is isomorphic to a
component of `H` (§1.2.9), so `R` carries it to an isomorphism.

*Needs:* §1.2.9, §3.1.6, §3.2.14; Part InfinityCategoryFoundations §7.2 (tags 01DK, 01F3), §8.2 (tags 01HK,
0340, 01FA, 01FJ).

### 3.3 The homotopy transport representation `hTr`

`hC` is the homotopy category `SSet.HomotopyCategory C` of a simplicial set; its morphisms are generated by the
classes `[f]` of edges (`SSet.HomotopyCategory.homMk`), subject to the relations given by 2-simplices. `hQCat` is
the homotopy category of ∞-categories of Part InfinityCategoryFoundations §7.9 (tag 01DR): its objects are the
∞-categories in `SSet.{u}` and `Hom_{hQCat}(A, B) = π₀(Fun(A, B)^≃)`, the set of isomorphism classes of functors;
`hKan ⊆ hQCat` is the full subcategory on the Kan complexes.

**3.3.1.** Prove transitivity of covariant transport (Kerodon, Prop. 5.2.5.1, tag 01VU; HTT, Prop. 5.2.1.5, p. 339,
dual form). Let `U : E → C` be a cocartesian fibration and `σ` a 2-simplex of `C` with edges `f : C → D`, `g : D → E′`
and `h : C → E′` (the faces opposite to the vertices 2, 0, 1). If `f_! : E_C → E_D` and `g_! : E_D → E_{E′}`
are given by covariant transport along `f` and `g`, then `g_! ∘ f_!` is given by covariant transport along `h`.
Dually, for a cartesian fibration, `f^* ∘ g^*` is given by contravariant transport along `h`. The route: pull back
along `σ` to reduce to `C = Δ[2]`, so that `E` is an ∞-category. A witness `u` for `f_!` is a morphism `ι_C → f_!`
of `Fun(E_C, E)` and a witness `v` for `g_!` gives, by precomposition with `f_!`, a morphism `f_! → g_! ∘ f_!`; a
composite `w` of the two in `Fun(E_C, E)` lies over `h` and its components are composites of cocartesian morphisms,
hence cocartesian (§1.2.4), so `w` is a witness.

*Needs:* §1.2.4, §3.1.3, §3.1.6, §3.1.9.

**3.3.2.** Construct the homotopy transport representation of a cocartesian fibration (Kerodon, Construction
5.2.5.2, tag 019U; HTT, Lemma 2.1.1.4, p. 58 for left fibrations). Let `U : E → C` be a cocartesian fibration of
simplicial sets. There is a unique functor `hTr_{E/C} : hC → hQCat` with `hTr_{E/C}(C) = E_C` for every vertex `C`
and `hTr_{E/C}([f]) = [f_!]` for every edge `f : C → D`. API:
- `U` is a left fibration if and only if `hTr_{E/C}` takes values in `hKan`; for a left fibration the resulting
  functor `hC → hKan` is also called the homotopy transport representation (Kerodon, Remark 5.2.5.4, tag 01VY; uses
  §1.3.9);
- for a map `T : E → E′` over `C` between cocartesian fibrations that preserves cocartesian edges, the classes
  `[T_C]` form a natural transformation `hTr_{E/C} → hTr_{E′/C}` (§3.1.7), compatibly with identities and
  composition of such maps; it is a natural isomorphism when `T` is an equivalence on each fiber;
- for `C = Δ[0]` and an ∞-category `E` the functor is the object `E` of `hQCat`; for the projection `C × A → C`
  with `A` an ∞-category it is the constant functor at `A`.

The route: the universal property of `hC` (a functor out of `hC` is an assignment on vertices and edges that sends
degenerate edges to identities and is compatible with 2-simplices: Mathlib's `SSet.Truncated.HomotopyCategory.lift`,
applied to the 2-truncation of `C`, whose homotopy category is `SSet.HomotopyCategory C`), with identities by §3.1.3
and 2-simplices by §3.3.1; well-definedness on edges is §3.1.6.

*Needs:* §1.3.9, §3.1.3, §3.1.6, §3.1.7, §3.3.1; Mathlib `SSet.HomotopyCategory`, `SSet.hoFunctor`,
`SSet.Truncated.HomotopyCategory.lift`; Part InfinityCategoryFoundations §7.9 (tag 01DR).

**3.3.3.** Prove that covariant transport along an isomorphism is an equivalence (Kerodon, Remark 5.2.5.5, tag
02RD). Let `U : E → C` be a cocartesian fibration and `f : C → D` an edge of `C` whose class `[f]` is an
isomorphism of `hC` (for an ∞-category `C`: `f` is an isomorphism of `C`). Then every functor `f_! : E_C → E_D`
given by covariant transport along `f` is an equivalence of ∞-categories. The route: functors preserve
isomorphisms, and the isomorphisms of `hQCat` are the classes of equivalences of ∞-categories (Part
InfinityCategoryFoundations §7.9).

*Needs:* §3.3.2; Tau Ceti `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`; Part InfinityCategoryFoundations
§7.9 (tag 01DR).

**3.3.4.** Prove base change for the homotopy transport representation (Kerodon, Remark 5.2.5.6, tag 0359). Let
`U : E → C` be a cocartesian fibration, `g : C′ → C` a map and `U′ : E′ → C′` the pullback of `U`. Then `hTr_{E′/C′}`
is naturally isomorphic to the composite of `hg : hC′ → hC` with `hTr_{E/C}`, the isomorphism being given on a
vertex `C′` by the isomorphism of fibers `E′_{C′} ≅ E_{g(C′)}` (`SSet.fiber.isoOfIsPullback`). The route: witnesses
pull back (§3.1.3, `SSet.CoCartesianTransport.baseChange`).

*Needs:* §3.3.2; Tau Ceti `SSet.fiber.isoOfIsPullback`, `SSet.CoCartesianTransport.baseChange`,
`SSet.CoCartesianFibration.of_isPullback`.

**3.3.5.** Construct the homotopy transport representation of a left covering map (Kerodon, Prop. 5.2.0.3, tag
0352; Def. 5.2.0.4, tag 0353; Example 5.2.5.3, tag 0358). Let `U : E → C` be a left covering map. There is a unique
functor `hTr_{E/C} : hC → Set` (in Lean, `SSet.HomotopyCategory C ⥤ Type u`) with `hTr_{E/C}(C)` the set of
vertices of `E_C` and `hTr_{E/C}([f])` the transport function `f_!` of §3.1.11. Under the fully faithful embedding
of sets into `hKan` as discrete simplicial sets, it corresponds to the functor of §3.3.2. API: functoriality for
maps of left covering maps over `C`, giving a functor from the full subcategory of `Over C` on the left covering
maps to `Fun(hC, Set)`; base change as in §3.3.4, with equality of the underlying sets replaced by the canonical
bijection; for the forgetful functor from pointed sets, the representation `h(nerve(Type u)) ⥤ Type (u+1)` of
`nerve(Pointed.{u}) → nerve(Type u)` (a left covering map in `SSet.{u+1}`) is isomorphic to the composite of the
canonical equivalence `h(nerve(Type u)) ≃ Type u` with `uliftFunctor.{u+1} : Type u ⥤ Type (u+1)` (Kerodon,
Example 5.2.0.6, tag 0354); the canonical equivalence is `CategoryTheory.nerveFunctorCompHoFunctorIso` at
`ULiftHom.{u+1} (Type u)`, whose nerve is isomorphic to `nerve(Type u)`, followed by `ULiftHom.equiv`; for a right
covering map the transport functions `f^*` form a functor `(hC)ᵒᵖ → Set`. The route: for a 2-simplex with edges
`f`, `g`, `h` and a vertex `X` of `E_C`, the unique lift of the 2-simplex with initial vertex `X` shows
`g_!(f_!(X)) = h_!(X)`.

*Needs:* §3.1.11, §3.3.2; Mathlib `Pointed`, `CategoryTheory.nerve`, `CategoryTheory.nerveFunctorCompHoFunctorIso`,
`CategoryTheory.ULiftHom`, `CategoryTheory.ULiftHom.equiv`, `CategoryTheory.uliftFunctor`; Part
InfinityCategoryFoundations §4.1 (tag 01QL), §5.3 (tag 022N).

**3.3.6.** Construct the homotopy transport representation of a cartesian fibration (Kerodon, Construction 5.2.5.7,
tag 019Z). Let `U : E → C` be a cartesian fibration. There is a unique functor `hTr_{E/C} : (hC)ᵒᵖ → hQCat` with
`hTr_{E/C}(C) = E_C` and `hTr_{E/C}([f]) = [f^*]` for every edge `f : C → D`. API: under `h(Cᵒᵖ) ≅ (hC)ᵒᵖ` and the
automorphism `A ↦ Aᵒᵖ` of `hQCat`, it corresponds to the covariant representation of the cocartesian fibration
`Uᵒᵖ`; `U` is a right fibration if and only if it takes values in `hKan`; naturality in `E` and base change as in
§3.3.2 and §3.3.4. When `U` is both a cartesian and a cocartesian fibration the two representations are
distinguished as the covariant and the contravariant homotopy transport representation of `U` (Kerodon, Warning
5.2.5.8, tag 01VZ). Contravariant transport `f^*` along an edge whose class is an isomorphism of `hC` is an
equivalence of ∞-categories, as in §3.3.3. The route: §3.1.9 and the dual of §3.3.1, or transport of structure from
§3.3.2 for `Uᵒᵖ` via §3.1.8.

*Needs:* §3.1.8, §3.1.9, §3.3.1, §3.3.2; Part InfinityCategoryFoundations §7.9 (tag 01DR).

**3.3.7.** Prove the characterization of Kan fibrations by their transport representations (Kerodon, Example
5.2.5.9, tag 01W0). For a map `U : E → C` of simplicial sets the following are equivalent: (1) `U` is a Kan
fibration; (2) `U` is a cocartesian fibration and `hTr_{E/C} : hC → hQCat` factors through the subcategory `hKan^≃`
of Kan complexes and isomorphisms of `hKan`; (3) `U` is a cartesian fibration and the contravariant representation
`(hC)ᵒᵖ → hQCat` factors through `hKan^≃`. If these hold, the contravariant representation is the composite of the
opposite of the covariant one with the isomorphism `(hKan^≃)ᵒᵖ ≅ hKan^≃` that inverts every morphism. The route:
§3.3.2 (left fibrations), §3.1.13 and §3.1.12.

*Needs:* §3.1.12, §3.1.13, §3.3.2, §3.3.6.

### Examples

- For the forgetful functor `Pointed ⥤ Type u`, covariant transport along a function `f : X → Y` is the function
  `f` itself from the fiber `X` to the fiber `Y` (Kerodon, Example 5.2.0.6, tag 0354). This pins the direction of
  covariant transport: from the fiber over the source to the fiber over the target.
- The relative join `Δ[0] ⋆_{Δ[0]} Δ[0]` is `Δ[1]`, with the first copy of `Δ[0]` as the vertex `0` (Kerodon,
  Example 5.2.3.5, tag 0246). For a simplicial set `E` the relative join `E ⋆_E E` is `E × Δ[1]` (Kerodon, Example
  5.2.3.6, tag 0247).
- For a functor of ∞-categories `F : C → D`, the projection `C ⋆_D D → Δ[1]` is a cocartesian fibration with fibers
  `C` and `D` whose covariant transport functor is `F` (§3.2.10). For `F = id_C` it is the projection `C × Δ[1] →
  Δ[1]`.
- A morphism of simplicial sets that is both a cartesian and a cocartesian fibration has two homotopy transport
  representations, one covariant and one contravariant, and they differ in general (Kerodon, Warning 5.2.5.8, tag
  01VZ): for the projection `C × A → C` both are constant, while for a Kan fibration they are exchanged by
  inverting the morphisms of `hKan^≃` (§3.3.7).

### Dependencies

The layer uses Tau Ceti's `SSet.CoCartesianTransport` with its base change and uniqueness lemmas, the horn criteria
for cocartesian edges, `SSet.leftFibration_pullbackObjObjπ`, `SSet.fiber`, `SSet.ihomOver`, `SSet.join`, the mapping
spaces `SSet.mappingSpace`, `SSet.leftMappingSpace`, `SSet.rightMappingSpaceOver` and the nerve lemmas for cocartesian
fibrations and `SSet.IsWeakHomotopyEquivalence.of_comp_of_comp`, and Mathlib's fibered categories, pointed types,
`SSet.hoFunctor`, `SSet.HomotopyCategory` and `SSet.fibration_pullbackObjObjπ`. From Layer 1 it uses cartesian and
cocartesian edges and fibrations, locally cocartesian edges and exponentiation (§1.1 to §1.4); from Layer 2 the
fiberwise equivalence theorem (§2.2). From Part InfinityCategoryFoundations it uses Kan fibrations, covering maps and
`hKan` (§1.1), contractible fibers (§1.2), covering functors (§4.1), inner fibrations and inner anodyne maps (§5.1,
§5.2), left and right fibrations and left covering maps (§5.3), left and right anodyne maps (§5.4), joins and slices
(§5.5, §5.6), isofibrations of ∞-categories and natural isomorphisms (§7.1, §7.2), the extension property of monic
categorical equivalences (§7.6), `hQCat` (§7.9), categorical pullback and pushout squares (§8.2), morphism spaces, the
blunt join and the composition law (§10.1, §10.2, §10.4) and the detection of categorical equivalences on simplices
and their stability under filtered colimits (§13.3).

## Layer 4: Cocartesian fibrations over the nerve of a category

This layer's targets are the theorem that scaffolds are the categorical equivalences `holim→(F) → E` (§4.3.9),
the classification of cocartesian fibrations over the nerve `N(C)` of a category `C` by diagrams `C → SSet` of
∞-categories up to levelwise equivalence (§4.3.12), and, for left fibrations and diagrams of Kan complexes, the
two Quillen equivalences between the projective structure on `Fun(C, SSet)` and the covariant structure on
`SSet_{/N(C)}` (§4.3.15). The classification needs a construction in each direction. The strict transport
representation `sTr_{E/C}` turns a cocartesian fibration `U : E → N(C)` into a diagram of ∞-categories whose
values are equivalent to the fibers of `U` (§4.1); it uses the simplicial enrichment of `Fun(C, SSet)` (§4.0).
The weighted nerve `N^F(C)` (HTT: relative nerve) turns a diagram of ∞-categories `F` into a cocartesian
fibration over `N(C)`, and the homotopy colimit `holim→(F)` is the common source through which both are compared
(§4.2). The two constructions are adjoint to each other in two ways (Kerodon, Rem. 5.3.0.1, tag 035B): `holim→`
is left adjoint to the weak transport representation `E ↦ wTr_{E/C}` (§4.2.8), and `F ↦ N^F(C)` is right adjoint
to `E ↦ (C ↦ N(C_{/C}) ×_{N(C)} E)` (§4.2.20); these adjunctions are the Quillen adjunctions of §4.3.15.
Scaffolds `holim→(F) → E` connect `holim→(F)` with a cocartesian fibration; the universal scaffold out of
`holim→(sTr_{E/C})` and the taut scaffold into `N^F(C)` are categorical equivalences, which gives the
classification (§4.3). Layer 6 uses scaffolds for base change and exponentiability, and Layer 7 uses the weighted
nerve and the classification for minimal fibrations.

The order of the sections is forced as follows. §4.0.1 supplies the enrichment of `Fun(C, SSet)` used by the weak
transport representation (§4.1.1), the adjunctions of the homotopy colimit (§4.2.7, §4.2.8), the weighted nerve
(§4.2.11) and its left adjoint (§4.2.20). §4.1 supplies the weak and strict transport representations (§4.1.1,
§4.1.10, §4.1.11), which the adjunction §4.2.8 and the universal scaffold (§4.3.2, §4.3.3) use. §4.2 supplies the
homotopy colimit (§4.2.1), the weighted nerve with its fibration theorems (§4.2.11, §4.2.14, §4.2.16) and their
invariance under levelwise equivalence (§4.2.6, §4.2.18), on which scaffolds (§4.3.1, §4.3.4) and the theorems
§4.3.9 to §4.3.12 rest; §4.3.9 also uses the mapping-cylinder theorem (§3.2.14), and §4.3.15 uses §4.2.9 and
§4.2.20.

Throughout, and in Layers 5 to 7, `C` is a category whose nerve `N(C)` (Mathlib's `CategoryTheory.nerve C`) lies
in `SSet.{u}`; `C_{C/}` and `C_{/C}` are Mathlib's `Under C` and `Over C`; a diagram of simplicial sets is a functor
`F : C ⥤ SSet.{u}`, and it is a diagram of ∞-categories (of Kan complexes) when every `F(C)` is an ∞-category (a Kan
complex). For `U : E → S` and a vertex `s`, `E_s` is the fiber `{s} ×_S E` (Tau Ceti's `SSet.fiber`);
`Fun_{/S}(B, E)` is the simplicial set of maps over `S` (Tau Ceti's `SSet.ihomOver`); `U`-cocartesian edges and
cocartesian fibrations are Tau Ceti's `SSet.Edge.IsCoCartesian` and `SSet.CoCartesianFibration` (§1.1, §1.3). The
layer rests on Layers 1 to 3 of this Part and on Part InfinityCategoryFoundations.

### 4.0 Prerequisites: the simplicial enrichment of diagram categories

**4.0.1.** Define the simplicial enrichment of the functor category `Fun(C, SSet)` (Kerodon, Ex. 2.4.2.2, tag
0323). For `G : C ⥤ SSet` and a simplicial set `K`, let `G^K : C ⥤ SSet` be `C ↦ Fun(K, G(C))`, and let `K × F` be
`C ↦ K × F(C)`. For `F, G : C ⥤ SSet`, `Hom_{Fun(C,SSet)}(F, G)_•` is the simplicial set whose `n`-simplices are
the natural transformations `F → G^{Δ[n]}` (equivalently `Δ[n] × F → G`). API: its vertices are the natural
transformations `F → G`; natural bijections `Hom(K, Hom(F, G)_•) ≃ Hom(K × F, G) ≃ Hom(F, G^K)`; composition and
identities making `C ⥤ SSet` an instance of Mathlib's `SimplicialCategory`, with `SSet`'s own instance recovered
for `C` the terminal category; `Hom(F, G)_•` is the end `∫_C Fun(F(C), G(C))`, so `Hom(−, G)_•` carries colimits to
limits and `Hom(F, −)_•` preserves limits; `Hom(h_C × K, G)_• ≅ Fun(K, G(C))` for the corepresentable functor `h_C
= Hom_C(C, −)` (enriched Yoneda); restriction along a functor `T : C′ ⥤ C` induces `Hom(F, G)_• → Hom(F ∘ T, G ∘
T)_•`.

*Needs:* Mathlib `CategoryTheory.SimplicialCategory`, `SSet` internal hom (`ihom`), `Functor` categories.

### 4.1 Weak and strict transport representations

The weak transport representation is defined for every simplicial set over `N(C)`; the strict one is its subfunctor
of cocartesian sections, defined for cocartesian fibrations. The general theory of the ∞-categories
`Fun^{CCart}_{/C}(E′, E)` of maps preserving cocartesian edges over an arbitrary simplicial set `C` is developed
first, since the main result of the section (§4.1.11) is a special case of §4.1.8.

**4.1.1.** Define the weak transport representation (Kerodon, Constr. 5.3.1.1, tag 035E). The assignment
`C ↦ C_{C/}`, `(f : C → D) ↦ (C_{D/} → C_{C/}, g ↦ g ∘ f)` is a functor `Cᵒᵖ ⥤ Cat` over `C` (Mathlib's
`CategoryTheory.Under.mapFunctor` with `Under.forget`). For a morphism of simplicial sets `U : E → N(C)`,
`wTr_{E/C} : C ⥤ SSet` is `C ↦ Fun_{/N(C)}(N(C_{C/}), E)`, with `f : C → D` acting by precomposition with
`N(C_{D/}) → N(C_{C/})`. API:
- `E ↦ wTr_{E/C}` is a functor `SSet_{/N(C)} ⥤ Fun(C, SSet)` which preserves limits, and
  `wTr_{E^K ×_{N(C)^K} N(C) / C} ≅ (wTr_{E/C})^K` for every simplicial set `K`;
- for a functor `T : C′ ⥤ C` and `E′ = N(C′) ×_{N(C)} E`, the functors `C′_{C′/} → C_{T(C′)/}` induce a natural
  transformation `wTr_{E/C} ∘ T → wTr_{E′/C′}`;
- if `U` is an inner fibration, every `wTr_{E/C}(C)` is an ∞-category (Kerodon, Rem. 5.3.1.2, tag 035F);
- evaluation at the object `id_C` of `C_{C/}` is a morphism `ev_C : wTr_{E/C}(C) → E_C`; if `U` is a left
  fibration, `ev_C` is a trivial Kan fibration, so `wTr_{E/C}(C)` is a Kan complex and `ev_C` is a homotopy
  equivalence (Kerodon, Rem. 5.3.1.3, tag 035G); the route is that `{id_C} ↪ N(C_{C/})` is left anodyne because
  `id_C` is initial;
- if `U` is a left covering map, each `ev_C` is an isomorphism, `wTr_{E/C}` takes discrete values, and as a functor
  `C ⥤ Type` it is isomorphic to the homotopy transport representation `hTr_{E/N(C)}` of a left covering map
  (Kerodon, Ex. 5.3.1.4, tag 035H).

*Needs:* §3.3.5, §4.0.1; Tau Ceti `SSet.ihomOver`, `CategoryTheory.nerve.cosliceIso`; Part
InfinityCategoryFoundations §5.2 (tag 01GS), §5.3 (tag 022X), §5.4 (tags 0154, 032V), §11.3 (tag 02J5).

**4.1.2.** Define the ∞-category of maps preserving cocartesian edges (Kerodon, Not. 5.3.1.10, tag 02T1; Var.
5.3.1.11, tag 02T2). Let `U : E → C` and `U′ : E′ → C` be cocartesian fibrations of simplicial sets (here `C` is
any simplicial set). `Fun^{CCart}_{/C}(E′, E)` is the full simplicial subset of the ∞-category `Fun_{/C}(E′, E)`
spanned by the maps `F : E′ → E` over `C` carrying `U′`-cocartesian edges to `U`-cocartesian edges; it is Tau
Ceti's `SSet.coCartesianFunctors U′ U`, and for `E′ = C` it is the ∞-category of cocartesian sections
`SSet.coCartesianSections U`. For cartesian fibrations, `Fun^{Cart}_{/C}(E′, E)` is defined in the same way with
cartesian edges, and `Fun^{Cart}_{/C}(E′, E)ᵒᵖ ≅ Fun^{CCart}_{/Cᵒᵖ}(E′ᵒᵖ, Eᵒᵖ)`; for `E′ = C` it is the ∞-category
of cartesian sections. API:
- for `F : E′ → E` over `C` and an edge `e : X → Y` of `C`, the following are equivalent: `F` carries every
  `U′`-cocartesian edge over `e` to a `U`-cocartesian edge; for every vertex `X̃` over `X` there is a
  `U′`-cocartesian edge `ẽ : X̃ → Ỹ` over `e` with `F(ẽ)` `U`-cocartesian. The edges `e` with this property contain
  the degenerate edges and are closed under composition along 2-simplices of `C` (Kerodon, Rem. 5.3.1.12, tag
  03LM);
- if `U′` is a left fibration, `F` belongs to `Fun^{CCart}_{/C}(E′, E)` if and only if it carries every edge of
  `E′` to a `U`-cocartesian edge (Kerodon, Rem. 5.3.1.13, tag 035P);
- `Fun^{CCart}_{/C}(E′, E)` is a replete full subcategory of `Fun_{/C}(E′, E)`; more precisely, if `F` and `G` are
  isomorphic objects of `Fun_{/C}(E′, E)` and `e` is an edge of `E′`, then `F(e)` is `U`-cocartesian if and only if
  `G(e)` is (Kerodon, Rem. 5.3.1.15, tag 02T3);
- composition `Fun^{CCart}_{/C}(E′, E) × Fun^{CCart}_{/C}(E″, E′) → Fun^{CCart}_{/C}(E″, E)` and identities (Tau
  Ceti's `SSet.coCartesianFunctors.comp`, `SSet.coCartesianFunctors.id`).

*Needs:* §1.2.5, §1.2.9, §1.3.7, §1.3.9; Tau Ceti `SSet.coCartesianFunctors`,
`SSet.coCartesianSections`, `SSet.ihomOver`; Part InfinityCategoryFoundations §5.2 (tag 01GS), §7.1 (tag 01EX).

**4.1.3.** Prove the detection of isomorphisms (Kerodon, Rem. 5.3.1.16, tag 035R). Let `U : E → C` and `U′ : E′ → C`
be cocartesian fibrations of ∞-categories and let `α : F → G` be a morphism of `Fun^{CCart}_{/C}(E′, E)`. The
following are equivalent: `α` is an isomorphism in `Fun^{CCart}_{/C}(E′, E)`; in `Fun_{/C}(E′, E)`; in `Fun(E′, E)`;
for every object `X` of `E′`, `α_X : F(X) → G(X)` is an isomorphism in the fiber of `E` over `U′(X)`; for
every object `X` of `E′`, `α_X` is an isomorphism in `E`. The route: fullness for the first equivalence, the
pullback stability of isofibrations for the second and fourth, and the pointwise criterion for natural isomorphisms
for the third.

*Needs:* §4.1.2; Part InfinityCategoryFoundations §7.2 (tags 01DK, 01H4).

**4.1.4.** Construct the restriction maps and prove that they are isofibrations (Kerodon, Rem. 5.3.1.17, tag 02T4;
Rem. 5.3.1.18, tag 02T5). Let `U : E → C` and `U′ : E′ → C` be cocartesian fibrations of simplicial sets, `T : C₀ → C`
a morphism, `E₀ = C₀ ×_C E`, `E′₀ = C₀ ×_C E′`. Pullback along `T` is a morphism
`T^* : Fun^{CCart}_{/C}(E′, E) → Fun^{CCart}_{/C₀}(E′₀, E₀)`, functorial in `T` and compatible with the composition of §4.1.2. If `T` is a
monomorphism, `T^*` is an isofibration of ∞-categories. The route (Kerodon's, with §1.3.18 in place of Prop.
4.5.6.14, tag 01G3, which needs `U` to be an isofibration of simplicial sets, §6.3.3): `T^*` is well defined because
the cocartesian edges of `E′₀` and `E₀` are those with cocartesian image (§1.3.3); `Fun_{/C₀}(E′₀, E₀) ≅ Fun_{/C}(E′₀, E)`,
and `E′₀ → E′` is a monomorphism, being a pullback of `T`, so restriction `Fun_{/C}(E′, E) → Fun_{/C}(E′₀, E)`
is an isofibration of ∞-categories (§1.3.18), and so is its pullback `P → Fun^{CCart}_{/C₀}(E′₀, E₀)`,
with `P` the fiber product `Fun^{CCart}_{/C₀}(E′₀, E₀) ×_{Fun_{/C}(E′₀, E)} Fun_{/C}(E′, E)` (Part
InfinityCategoryFoundations §7.3, tags 01FW, 01G1); `Fun^{CCart}_{/C}(E′, E)` is a replete full subcategory of `P`
(§4.1.2), whose inclusion is an isofibration (tag 01EX), and composites of isofibrations are isofibrations (tag
01GW).

*Needs:* §1.3.3, §1.3.18, §4.1.2; Part InfinityCategoryFoundations §7.1 (tags 01EX, 01GW), §7.3 (tags 01FW, 01G1).

**4.1.5.** Prove the compatibility with cotensors (Kerodon, Rem. 5.3.1.19, tag 02T6). Let `U : E → C` and `U′ : E′ → C`
be cocartesian fibrations of simplicial sets and `K` a simplicial set. Then the projection `C ×_{Fun(K,C)} Fun(K, E) → C`
(pullback along the constant-diagram map `C → Fun(K, C)`) is a cocartesian fibration, and the
canonical isomorphism `Fun(K, Fun_{/C}(E′, E)) ≅ Fun_{/C}(E′, C ×_{Fun(K,C)} Fun(K, E))` restricts to an
isomorphism `Fun(K, Fun^{CCart}_{/C}(E′, E)) ≅ Fun^{CCart}_{/C}(E′, C ×_{Fun(K,C)} Fun(K, E))`. The route: both
assertions follow from the description of cocartesian edges of `Fun(K, E) → Fun(K, C)` as the pointwise cocartesian
ones.

*Needs:* §1.4.4, §4.1.2.

**4.1.6.** Prove the description of the core of the ∞-category of cocartesian sections (Kerodon, Rem. 5.3.1.20, tag
02T7). Let `U : E → C` be a cocartesian fibration of simplicial sets and `E° ⊆ E` the simplicial subset of
simplices all of whose edges are `U`-cocartesian, so that `U° : E° → C` is a left fibration (the underlying left
fibration of `U`). Then `Fun_{/C}(C, E°)`, as a simplicial subset of `Fun_{/C}(C, E)`, is the core
`Fun^{CCart}_{/C}(C, E)^≃` (Tau Ceti's `SSet.core`). The route: §4.1.3 identifies the isomorphisms of
`Fun^{CCart}_{/C}(C, E)` with the natural transformations which are fiberwise isomorphisms, and an edge of `E` over
a degenerate edge is `U`-cocartesian exactly when it is an isomorphism of the fiber.

*Needs:* §1.2.7, §1.3.10, §4.1.2, §4.1.3; Tau Ceti `SSet.core`.

**4.1.7.** Prove that restriction along a left anodyne map is a trivial Kan fibration on cocartesian sections
(Kerodon, Prop. 5.3.1.21, tag 035S). Let `U : E → C` be a cocartesian fibration of simplicial sets, `T : C₀ → C` a
left anodyne morphism, and `E₀ = C₀ ×_C E`. Then `T^* : Fun^{CCart}_{/C}(C, E) → Fun^{CCart}_{/C₀}(C₀, E₀)` is a
trivial Kan fibration. The route: `T^*` is an isofibration (§4.1.4), so it suffices that it is an equivalence of
∞-categories, that is, that `Fun(X, −)^≃` carries it to a homotopy equivalence for every simplicial set `X`; §4.1.5
reduces this to `X = Δ[0]`, and §4.1.6 identifies the map on cores with `Fun_{/C}(C, E°) → Fun_{/C}(C₀, E°)`, a
trivial Kan fibration because `E° → C` is a left fibration and `T` is left anodyne.

*Needs:* §4.1.4, §4.1.5, §4.1.6; Part InfinityCategoryFoundations §5.4 (tag 0154), §7.6 (tag 01G7), §7.9 (tag 032X).

**4.1.8.** Prove the evaluation theorem for cocartesian maps out of a left fibration with an initial object
(Kerodon, Cor. 5.3.1.22, tag 035T). Let `U : E → C` be a cocartesian fibration of ∞-categories, `U′ : E′ → C` a
left fibration of ∞-categories, and `X` an initial object of `E′`. Then evaluation at `X` is a trivial Kan
fibration `ev_X : Fun^{CCart}_{/C}(E′, E) → {U′(X)} ×_C E`. The route: by §4.1.2 (the criterion for left
fibrations) `Fun^{CCart}_{/C}(E′, E) ≅ Fun^{CCart}_{/E′}(E′, E′ ×_C E)`, so one may assume `U′ = id`; then apply
§4.1.7 to the left anodyne inclusion `{X} ↪ E′`.

*Needs:* §4.1.2, §4.1.7; Part InfinityCategoryFoundations §11.3 (tag 02J5).

**4.1.9.** Prove that cocartesian sections over a left cone are determined by their value at the cone point
(Kerodon, Cor. 5.3.1.23, tag 02TC). Let `C` be a simplicial set and `U : E → C^◁` a cocartesian fibration, where
`C^◁ = Δ[0] ⋆ C` with cone point `0`. Then evaluation at `0` is a trivial Kan fibration
`Fun^{CCart}_{/C^◁}(C^◁, E) → {0} ×_{C^◁} E`. The route: §4.1.7 applied to the left anodyne inclusion `{0} ↪ C^◁`.

*Needs:* §4.1.7; Part InfinityCategoryFoundations §5.6 (tag 02LJ).

**4.1.10.** Define the strict transport representation (Kerodon, Constr. 5.3.1.5, tag 035J; Ex. 5.3.1.14, tag
035Q). Let `U : E → N(C)` be a cocartesian fibration. For an object `C`, `sTr_{E/C}(C)` is the full subcategory
`Fun^{CCart}_{/N(C)}(N(C_{C/}), E)` of `wTr_{E/C}(C)`: the maps `N(C_{C/}) → E` over `N(C)` carrying every morphism
of `C_{C/}` to a `U`-cocartesian morphism (here `N(C_{C/}) → N(C)` is a left fibration, so §4.1.2 applies). The
transition maps of `wTr_{E/C}` preserve these subcategories, and `sTr_{E/C} : C ⥤ SSet` is the resulting diagram of
∞-categories. API:
- `sTr_{E/C} ⊆ wTr_{E/C}` is a levelwise replete full subfunctor; it is all of `wTr_{E/C}` when `U` is a left
  fibration (Kerodon, Rem. 5.3.1.6, tag 035K), and then takes values in Kan complexes;
- a map `T : E → E′` over `N(C)` between cocartesian fibrations which preserves cocartesian edges induces
  `sTr_{E/C} → sTr_{E′/C}`, functorially; an equivalence of cocartesian fibrations over `N(C)` induces a levelwise
  equivalence of ∞-categories;
- for a functor `T : C′ ⥤ C` and `E′ = N(C′) ×_{N(C)} E`, the natural transformation of §4.1.1 restricts to
  `sTr_{E/C} ∘ T → sTr_{E′/C′}`;
- for a cartesian fibration `U : E → N(C)`, the dual construction is the diagram `Cᵒᵖ ⥤ SSet`,
  `C ↦ Fun^{Cart}_{/N(C)}(N(C_{/C}), E) ≅ sTr_{Eᵒᵖ/Cᵒᵖ}(C)ᵒᵖ`.

*Needs:* §4.1.1, §4.1.2; Tau Ceti `CategoryTheory.nerve.opIso`.

**4.1.11.** Prove that the strict transport representation computes the fibers (Kerodon, Prop. 5.3.1.7, tag 035L).
Let `U : E → N(C)` be a cocartesian fibration. Then for every object `C`, the evaluation map `ev_C : sTr_{E/C}(C) → E_C`
of §4.1.1 is a trivial Kan fibration. Consequently, for a functor `T : C′ ⥤ C` and `E′ = N(C′) ×_{N(C)} E`,
the base change map `sTr_{E/C} ∘ T → sTr_{E′/C′}` of §4.1.10 is a levelwise equivalence of ∞-categories. The route:
§4.1.8 for the left fibration `N(C_{C/}) → N(C)` and the initial object `id_C` of `N(C_{C/})`; the base change map
commutes with the evaluation maps to `E_{T(C′)} = E′_{C′}`.

*Needs:* §4.1.8, §4.1.10.

**4.1.12.** Prove that the strict transport representation refines the homotopy transport representation (Kerodon,
Cor. 5.3.1.8, tag 035M). Let `U : E → N(C)` be a cocartesian fibration and `hTr_{E/N(C)} : C → hQCat` its homotopy
transport representation. Then the maps `ev_C` form a natural isomorphism from the composite `C → QCat → hQCat` of
`sTr_{E/C}` with the quotient functor to `hTr_{E/N(C)}`. The route: each `[ev_C]` is invertible by §4.1.11; for
`f : C → D` and a section `s` of `ev_C`, the composite `ev_D ∘ sTr(f) ∘ s : E_C → E_D` is given by covariant transport
along `f`, witnessed by restricting the map `N(C_{C/}) × E_C → E` adjoint to `s` along the edge `id_C → f` of
`N(C_{C/})`.

*Needs:* §3.1.3, §3.3.2, §4.1.11.

**4.1.13.** Prove the functoriality criterion (Kerodon, Cor. 5.3.1.9, tag 035N). Let `T : E → E′` be a functor over
`N(C)` between cocartesian fibrations `U`, `U′`. Then `T` carries `U`-cocartesian morphisms to `U′`-cocartesian
morphisms if and only if the induced map `wTr_{E/C} → wTr_{E′/C}` carries `sTr_{E/C}` into `sTr_{E′/C}`. The route
for the converse: by §4.1.11 every `U`-cocartesian morphism `f` with source `X` over `C` is isomorphic, in
`Fun(Δ[1], E)`, to the image of a morphism of `C_{C/}` under a lift of `X` to `sTr_{E/C}(C)`, and cocartesian
morphisms are invariant under isomorphism.

*Needs:* §1.2.5, §1.2.9, §4.1.10, §4.1.11.

### 4.2 The homotopy colimit `holim→(F)` and the weighted nerve

This section constructs the homotopy colimit `holim→(F)` of a diagram `F : C ⥤ SSet`, with its invariance under
levelwise weak homotopy equivalences and categorical equivalences, its adjunctions and their Quillen property
(§4.2.1 to §4.2.10), and the weighted nerve `N^F(C)`, with the theorem that it is a cocartesian fibration for a
diagram of ∞-categories, its detection of levelwise categorical equivalences and its left adjoint (§4.2.11 to
§4.2.20). The scaffolds and the classification of §4.3 compare `holim→(F)` with `N^F(C)` and with a given
cocartesian fibration, and §4.3.15 uses the adjunctions of §4.2.8, §4.2.9 and §4.2.20; §6.1 uses the base change
property of `holim→`, and §7.5 the weighted nerves of minimal ∞-categories.

**4.2.1.** Define the homotopy colimit of a diagram of simplicial sets (Kerodon, Constr. 5.3.2.1, tag 035V). For `F
: C ⥤ SSet`, the simplicial set `holim→(F)` has as `n`-simplices the pairs `(σ, τ)` with `σ : [n] → C` an
`n`-simplex of `N(C)` and `τ` an `n`-simplex of `F(σ(0))`; for `α : [m] → [n]`, `α^*(σ, τ) = (σ ∘ α, τ′)` where
`τ′` is the image of `α^*τ` under `F(σ(0)) → F(σ(α(0)))`. The projection `U : holim→(F) → N(C)` is `(σ, τ) ↦ σ`.
`holim→(F)` is the diagonal of the simplicial replacement of `F` (ModelCategoryTheory, Part KanQuillen §3.5.3): the
bisimplicial set whose outer degree `n` is `∐_{σ ∈ N(C)_n} F(σ(0))` has as diagonal `n`-simplices exactly the pairs
`(σ, τ)` above, with the same simplicial operators. API:
- base change: for `T : C′ ⥤ C` the square with `holim→(F ∘ T) → holim→(F)` over `N(T)` is a pullback; in
  particular the fiber of `U` over `C` is `F(C)` (Kerodon, Rem. 5.3.2.3, tag 035X);
- for a discrete category, `holim→(F) ≅ ∐_C F(C)` (Kerodon, Ex. 5.3.2.2, tag 035W); for the constant diagram at
  `X`, `holim→(F) ≅ N(C) × X` (Kerodon, Ex. 5.3.2.4, tag 035Y);
- for `F : C ⥤ Type u`, viewed as a diagram of discrete simplicial sets, `holim→(F) ≅ N(F.Elements)` over `N(C)`
  (Kerodon, Ex. 5.3.2.5, tag 035Z); for the corepresentable functor `h_C = Hom_C(C, −)`, `holim→(h_C) ≅ N(C_{C/})`
  (Kerodon, Ex. 5.3.2.6, tag 0360), and `holim→(h_C × K) ≅ N(C_{C/}) × K` for a simplicial set `K`;
- if `F(C) = ∅` for all `C` outside a full subcategory `C₀`, then `holim→(F|_{C₀}) → holim→(F)` is an isomorphism
  (Kerodon, Rem. 5.3.2.7, tag 0361).

*Needs:* Mathlib `CategoryTheory.nerve`, `CategoryTheory.Functor.Elements`, `CategoryTheory.Under`.

**4.2.2.** Prove functoriality of the homotopy colimit (Kerodon, Rem. 5.3.2.8, tag 0362). The construction `F ↦
(holim→(F) → N(C))` is a functor `Fun(C, SSet) ⥤ Over N(C)`; it preserves limits, colimits and monomorphisms, and
for a simplicial set `K` there is a natural isomorphism `holim→(K × F) ≅ K × holim→(F)`. The route: in each degree
`holim→(F)_n` is the coproduct over `σ ∈ N(C)_n` of the sets `F(σ(0))_n`.

*Needs:* §4.2.1.

**4.2.3.** Construct the comparison map with the colimit (Kerodon, Rem. 5.3.2.9, tag 0363). For a colimit cocone
`t_C : F(C) → X`, the map `θ : holim→(F) → X` is the composite of `holim→(F) → holim→(X̲) ≅ N(C) × X`, induced by
the natural transformation `t` to the constant diagram, with the projection to `X`. Its restriction to the fiber
over `C` is `t_C`; `θ` is an epimorphism; for a discrete category `θ` is an isomorphism (Kerodon, Ex. 5.3.2.10, tag
0364). More generally every cocone `F ⟹ X̲` induces a map `holim→(F) → X` in the same way.

*Needs:* §4.2.1, §4.2.2.

**4.2.4.** Prove the pushout description of mapping simplices (Kerodon, Not. 5.3.2.11, tag 0365; Rem. 5.3.2.12, tag
0252; Rem. 5.3.2.14, tag 0367). The mapping simplex of a diagram `X(0) → X(1) → ⋯ → X(n)`, viewed as `F : [n] ⥤
SSet`, is `holim→(F)`; for an arbitrary `F : C ⥤ SSet` and a simplex `C₀ → ⋯ → C_n` of `N(C)`, the pullback
`Δ[n] ×_{N(C)} holim→(F)` is the mapping simplex of `F(C₀) → ⋯ → F(C_n)`. For `n ≥ 1` there is a pushout square with
corners `N({1 < ⋯ < n}) × X(0)`, `holim→(X(1) → ⋯ → X(n))`, `Δ[n] × X(0)` and `holim→(X(0) → ⋯ → X(n))`, whose left
vertical map is a monomorphism; iterating, the mapping simplex is the iterated pushout of the simplicial sets
`Δ[n]_{≥ i} × X(i)` along `Δ[n]_{≥ i+1} × X(i)`. For `n = 1` the mapping cylinder of `f : X → Y` is
`(Δ[1] × X) ⨿_{{1} × X} Y`, the homotopy pushout of `X = X → Y` (Kerodon, Ex. 5.3.2.13, tag 0366; Part
InfinityCategoryFoundations §2.2, tag 032K). For a group `G` acting on `X`, viewed as a functor on the one-object
groupoid, `holim→` is the homotopy quotient `X_{hG}` (Kerodon, Ex. 5.3.2.15, tag 0368). The route: §4.2.2 applied
to the pushout square of diagrams `F₀′ → F₀`, `F′ → F` on `[n]`, with §4.2.1.

*Needs:* §4.2.1, §4.2.2; Part InfinityCategoryFoundations §2.2 (tag 032K).

**4.2.5.** Prove invariance under levelwise weak homotopy equivalence (Kerodon, Prop. 5.3.2.17, tag 036B). If `α :
F → G` is a natural transformation of diagrams `C ⥤ SSet` such that every `α_C` is a weak homotopy equivalence,
then `holim→(α)` is a weak homotopy equivalence. This is the first assertion of ModelCategoryTheory, Part
KanQuillen §3.5.3, read through the identification of `holim→(F)` with the diagonal of the simplicial replacement
(§4.2.1).

*Needs:* §4.2.1; ModelCategoryTheory, Part KanQuillen §3.5.3.

**4.2.6.** Prove invariance under levelwise categorical equivalence (Kerodon, Variant 5.3.2.18, tag 036C). If every
`α_C` is a categorical equivalence of simplicial sets, then `holim→(α)` is a categorical equivalence. The route
(Kerodon's): categorical equivalences over a base are detected on the pullbacks to simplices of the base (Part
InfinityCategoryFoundations §13.3, tag 023D), which reduces to `C = [n]` by §4.2.1; induct on `n` with the pushout
square of §4.2.4, the stability of categorical equivalences under products for the corners `Δ[n] × X(0)`, and the
gluing property of categorical pushout squares along monomorphisms (Part InfinityCategoryFoundations §8.2, tag
0345).

*Needs:* §4.2.1, §4.2.4; Part InfinityCategoryFoundations §7.3 (tag 01EE), §8.2 (tag 0345), §13.3 (tag 023D).

**4.2.7.** Construct the unit of the homotopy colimit and prove its universal property (Kerodon, Constr. 5.3.2.19,
tag 036D; Prop. 5.3.2.20, tag 036E). For `F : C ⥤ SSet` and an object `C`, the map `f_C : N(C_{C/}) × F(C) → holim→(F)`
sends `(σ̃, τ)` to `(σ, τ′)`, with `σ` the image of `σ̃` in `N(C)` and `τ′` the image of `τ` in
`F(σ(0))`; it corresponds to `u_{F,C} : F(C) → Fun_{/N(C)}(N(C_{C/}), holim→(F))`, and the maps `u_{F,C}` form a
natural transformation `u_F : F → wTr_{holim→(F)/C}` (§4.1.1). For every simplicial set `E`, with
`G(C) = Fun(N(C_{C/}), E)`, composition with `u_F` is an isomorphism of simplicial sets
`Φ_F : Fun(holim→(F), E) → Hom_{Fun(C, SSet)}(F, G)_•` (§4.0.1). The route (Kerodon's): both sides carry colimits in `F` to limits (§4.2.2,
§4.0.1), every diagram is a colimit of diagrams `h_C × Δ[m]`, and for these the claim is
`holim→(h_C × K) ≅ N(C_{C/}) × K` and the enriched Yoneda lemma.

*Needs:* §4.0.1, §4.1.1, §4.2.1, §4.2.2.

**4.2.8.** Prove the adjunctions of the homotopy colimit (Kerodon, Cor. 5.3.2.21, tag 036F; Cor. 5.3.2.22, tag
036G; Cor. 5.3.2.23, tag 036H). Let `C` be a small category. (a) The functor `holim→ : Fun(C, SSet) ⥤ SSet` is left
adjoint to `E ↦ (C ↦ Fun(N(C_{C/}), E))`. (b) For `U : E → N(C)` and `F : C ⥤ SSet`, composition with `u_F` is an
isomorphism of simplicial sets `Fun_{/N(C)}(holim→(F), E) → Hom_{Fun(C, SSet)}(F, wTr_{E/C})_•`. (c) The functor
`holim→ : Fun(C, SSet) ⥤ Over N(C)` is left adjoint to the weak transport representation `E ↦ wTr_{E/C}`.
Equivalently `holim→(F)` is the functor tensor product of `F` with the diagram `C ↦ N(C_{C/})` on `Cᵒᵖ`, the coend
of ModelCategoryTheory, Part ModelCategories §6.2.6, for the product of simplicial sets. The route: (a) is §4.2.7
on vertices; (b) is the fiber of the isomorphism of §4.2.7 over `U`, using `holim→` of the constant diagram at
`Δ[0]`; (c) is (b) on vertices.

*Needs:* §4.0.1, §4.1.1, §4.2.7; ModelCategoryTheory, Part ModelCategories §6.2.6.

**4.2.9.** Prove that the homotopy colimit is a left Quillen functor. Let `C` be a small category. (a) For the
projective model structure on `Fun(C, SSet)` induced by the Kan–Quillen model structure, the adjunction (a) of
§4.2.8 is a Quillen adjunction with the Kan–Quillen model structure on `SSet`, and the adjunction (c) is a Quillen
adjunction with the covariant model structure on `Over N(C)`. (b) For the projective model structure induced by the
Joyal model structure, the adjunction (a) of §4.2.8 is a Quillen adjunction with the Joyal model structure, and (c)
is a Quillen adjunction with the model structure induced on `Over N(C)` by the Joyal model structure. The route:
the generating cofibrations and trivial cofibrations of a projective structure are the maps `h_C × (A → B)` with
`A → B` a generating cofibration or trivial cofibration; `holim→` carries them to `N(C_{C/}) × A → N(C_{C/}) × B`
(§4.2.1), which is a monomorphism, and is anodyne (respectively a categorical equivalence) when `A → B` is. For the
covariant structure, `{id_C} × K → N(C_{C/}) × K` is left anodyne because `id_C` is an initial object of `C_{C/}`
(Part InfinityCategoryFoundations §11.3, tag 02J5; §5.4, tag 0153), and `{id_C} × A → {id_C} × B` is the image
under pushforward along `{C} → N(C)` of a weak homotopy equivalence, hence a covariant equivalence over `N(C)`
(Part InfinityCategoryFoundations §9.4.1, §9.1.7: pushforward preserves covariant equivalences, and over `Δ[0]`
these are the weak homotopy equivalences); conclude by two out of three.

*Needs:* §4.2.1, §4.2.2, §4.2.8; ModelCategoryTheory, Part ModelCategories §2.1.1, §6.1.2, §6.1.3, Part KanQuillen
§1.2.1; Part InfinityCategoryFoundations §5.4 (tag 0153), §7.6.1, §9.1.5, §9.1.7, §9.4.1, §11.3 (tag 02J5).

**4.2.10.** Prove the comparison with homotopy colimit cocones. Let `C` be a small category and `F : C ⥤ SSet`. (a)
If `F` is cofibrant for the projective Kan–Quillen structure, the comparison map `θ : holim→(F) → colim F` of
§4.2.3 is a weak homotopy equivalence. (b) A cocone `F ⟹ X̲` exhibits `X` as a homotopy colimit of `F` for the weak
homotopy equivalences (ModelCategoryTheory, Part ModelCategories §3.1.1) if and only if the induced map `holim→(F)
→ X` of §4.2.3 is a weak homotopy equivalence. Both are ModelCategoryTheory, Part KanQuillen §3.5.3, read through
the identification of §4.2.1: (a) is its second assertion, the map `θ` being its map from the diagonal to `colim
F`, and (b) is its conclusion that the diagonal is, naturally in `F`, the homotopy colimit of `F`. For the Joyal
model structure the analogous statement is false (see Examples); `holim→` is there the lax colimit.

*Needs:* §4.2.1, §4.2.3; ModelCategoryTheory, Part ModelCategories §3.1.1, Part KanQuillen §3.5.3.

**4.2.11.** Define the weighted nerve (Kerodon, Def. 5.3.3.1, tag 025X; HTT, Def. 3.2.5.2, p. 195, where it is
called the relative nerve). For `F : C ⥤ SSet`, an `n`-simplex of `N^F(C)` is a pair `(σ, τ)` with `σ = (C₀ → C₁ → ⋯ → C_n)`
an `n`-simplex of `N(C)` and `τ = (τ_j : Δ[j] → F(C_j))_{0 ≤ j ≤ n}` a family such that `τ_j` restricted
to the initial face `Δ[j − 1] ⊆ Δ[j]` is the image of `τ_{j−1}` under `F(C_{j−1}) → F(C_j)`. For `α : [m] → [n]`,
`α^*(σ, τ) = (σ ∘ α, τ′)` with `τ′_i` the composite of `α|_{[i]} : Δ[i] → Δ[α(i)]` with `τ_{α(i)}`. The projection
`N^F(C) → N(C)` is `(σ, τ) ↦ σ`. API:
- for `C = [0]`, `N^F([0]) ≅ F(0)` (Kerodon, Ex. 5.3.3.2, tag 025Y);
- vertices are pairs `(C, x)` with `x` a vertex of `F(C)` (Kerodon, Rem. 5.3.3.3, tag 0267); edges from `(C, x)` to
  `(D, y)` are pairs `(f, e)` with `f : C → D` and `e : F(f)(x) → y` an edge of `F(D)` (Kerodon, Rem. 5.3.3.4, tag
  0268);
- base change: for `T : C′ ⥤ C`, `N^{F∘T}(C′) ≅ N(C′) ×_{N(C)} N^F(C)` (Kerodon, Rem. 5.3.3.7, tag 0261); the fiber
  over `C` is `F(C)` (Kerodon, Ex. 5.3.3.8, tag 0263); for the constant diagram at `X`, `N^F(C) ≅ X × N(C)`
  (Kerodon, Ex. 5.3.3.9, tag 0262);
- cotensors: for a simplicial set `K`, `N^{F^K}(C) ≅ N(C) ×_{Fun(K, N(C))} Fun(K, N^F(C))` (Kerodon, Rem. 5.3.3.5,
  tag 036J);
- for `F(C) = N(C_{/C})`, `N^F(C) ≅ Fun(Δ[1], N(C))` over `N(C)` by evaluation at `1` (Kerodon, Ex. 5.3.3.6, tag
  036K);
- the cartesian form: for `F : Cᵒᵖ ⥤ SSet`, the simplicial set `N^{F′}(Cᵒᵖ)ᵒᵖ → N(C)`, with `F′(C) = F(C)ᵒᵖ`, whose
  edges from `(C, x)` to `(D, y)` are pairs `(f : C → D, e : x → F(f)(y))`.

*Needs:* §4.0.1; Mathlib `CategoryTheory.nerve`, `CategoryTheory.Over`.

**4.2.12.** Prove functoriality of the weighted nerve (Kerodon, Rem. 5.3.3.10, tag 0266). The construction `F ↦
(N^F(C) → N(C))` is a functor `Fun(C, SSet) ⥤ Over N(C)` which preserves limits, filtered colimits and
monomorphisms. The route: an `n`-simplex over `σ` is an element of a finite limit of the sets `F(C_j)_j`.

*Needs:* §4.2.11.

**4.2.13.** Prove the cone formula (Kerodon, Ex. 5.3.3.12, tag 036M; Ex. 5.3.3.13, tag 025Z; Ex. 5.3.3.14, tag
0264). Let `F̄ : C^▷ ⥤ SSet` be a diagram on the right cone of `C`, with restriction `F` to `C` and value `Y` at
the cone point, so that there is a map `N^F(C) → Y`. Then `N^{F̄}(C^▷) ≅ N^F(C) ⋆_Y Y`, the relative join of
§3.2.1. In particular for `f : X → Y`, viewed as a diagram on `[1]`, the weighted nerve is `X ⋆_Y Y`, and for every
`F : C ⥤ SSet` and every morphism `f : C → D` of `C` the pullback of `N^F(C)` along the edge `f` is `F(C) ⋆_{F(D)} F(D)`.
The route: compare simplices, using the description of simplices of a relative join (§3.2.1) and §4.2.11.

*Needs:* §3.2.1, §4.2.11; Mathlib `CategoryTheory.WithTerminal`.

**4.2.14.** Prove the lifting correspondence for weighted nerves and its consequences (Kerodon, Exercise 5.3.3.11,
tag 036L; Cor. 5.3.3.18, tag 046Z; Cor. 5.3.3.19, tag 036N; HTT, Lemma 3.2.5.11, p. 198). Let `α : F → G` be a
natural transformation of diagrams `C ⥤ SSet`, `n ≥ 1`, and `A ⊆ Δ[n]` a simplicial subset containing the face
opposite to the vertex `n`. Then the lifting problems of `A ⊆ Δ[n]` against `N^F(C) → N^G(C)` whose bottom map lies
over a simplex `C₀ → ⋯ → C_n` of `N(C)` correspond bijectively, compatibly with solutions, to the lifting problems
of `A ⊆ Δ[n]` against `α_{C_n} : F(C_n) → G(C_n)`. Consequently: if every `α_C` is a trivial Kan fibration, an
inner fibration or a left fibration, then so is `N^F(C) → N^G(C)`; if every `F(C)` is an ∞-category then `N^F(C) →
N(C)` is an inner fibration; if every `F(C)` is a Kan complex then `N^F(C) → N(C)` is a left fibration. The route:
the face opposite to `n` determines `τ_0, …, τ_{n−1}`, so a simplex of `N^F(C)` over `σ` extending a map on `A` is
a simplex `τ_n` of `F(C_n)` extending the map `A → F(C_n)` formed by the last components; this applies to `A =
∂Δ[n]` and to `A = Λ[n, i]`, `0 ≤ i < n`, and the case `n = 0` of the trivial fibration clause is surjectivity on
vertices.

*Needs:* §4.2.11; Tau Ceti `SSet.LeftFibration`; Mathlib `SSet.InnerFibration`.

**4.2.15.** Prove the relative fibration theorem for weighted nerves (Kerodon, Prop. 5.3.3.15, tag 046X). Let `α : F
→ G` be a natural transformation of diagrams `C ⥤ SSet` such that every `α_C : F(C) → G(C)` is a cocartesian
fibration and every `F(u) : F(C) → F(D)` carries `α_C`-cocartesian edges to `α_D`-cocartesian edges. Then `U :
N^F(C) → N^G(C)` is a cocartesian fibration, and an edge `(f, e) : (C, x) → (D, y)` is `U`-cocartesian if and only
if `e : F(f)(x) → y` is `α_D`-cocartesian. The route: `U` is an inner fibration by §4.2.14. If `e` is
`α_D`-cocartesian, a lifting problem for `Λ[n, 0] ⊆ Δ[n]`, `n ≥ 2`, with initial edge `(f, e)` corresponds by
§4.2.14 to one against `α_{C_n}` whose initial edge is the image of `e` under `F(D) → F(C_n)`, which is cocartesian,
so it has a solution (§1.1.2). Lifts with prescribed source exist because the `α_D` are cocartesian fibrations.
Conversely a `U`-cocartesian edge differs from such a lift by an isomorphism of a fiber of `U`, which is a fiber of
`α_D` (§1.2.9), and §1.3.6, §1.3.7 conclude.

*Needs:* §1.1.2, §1.2.9, §1.3.6, §1.3.7, §4.2.11, §4.2.14.

**4.2.16.** Prove that the weighted nerve of a diagram of ∞-categories is a cocartesian fibration (Kerodon, Cor.
5.3.3.16, tag 046Y; HTT, Prop. 3.2.5.21, p. 204). Let `F : C ⥤ SSet` be a diagram of ∞-categories. Then `U : N^F(C)
→ N(C)` is a cocartesian fibration, an edge `(f, e)` is `U`-cocartesian if and only if `e` is an isomorphism of
`F(D)`, and `N^F(C)` is an ∞-category. Moreover, with `F^≃(C) = F(C)^≃`, the simplicial subset `N^{F^≃}(C) ⊆ N^F(C)`
consists of the simplices all of whose edges are `U`-cocartesian, so that `N^{F^≃}(C) → N(C)` is the
underlying left fibration of `U` (Kerodon, Ex. 5.3.3.21, tag 036Q; §1.3.10). Dually the cartesian form of §4.2.11 is
a cartesian fibration. Moreover, if `α : F → G` is a natural transformation of diagrams of ∞-categories such that
every `α_C` is an isofibration, then `N^F(C) → N^G(C)` is an isofibration of ∞-categories (HTT, Lemma 3.2.5.11 (3),
p. 198). The route: §4.2.15 with `G` the constant diagram at `Δ[0]`, and §1.1.3. For the last clause, the map is an
inner fibration by §4.2.14; an isomorphism of `N^G(C)` is an edge `(f, ē)` with `f` and `ē` isomorphisms, and a lift
`(f, e)` with `e` an isomorphism of `F(D)` over `ē` is cocartesian over an isomorphism of `N(C)`, hence an
isomorphism.

*Needs:* §1.1.3, §1.3.10, §4.2.14, §4.2.15; Tau Ceti `SSet.core`, `SSet.CategoricalFibration`.

**4.2.17.** Prove the comparison with the Grothendieck construction (Kerodon, Exercise 5.3.3.17, tag 05DY; Ex.
5.6.1.9, tag 0260). (a) Let `F : C ⥤ Cat` be a functor. There is an isomorphism of simplicial sets over `N(C)`
between `N^{N∘F}(C)` and the nerve of Mathlib's `CategoryTheory.Grothendieck F`, compatible with
`Grothendieck.forget`. (b) Let `n` be an integer and `F : C ⥤ SSet` a diagram such that every `F(C)` is an `(n,
1)`-category (Part InfinityCategoryFoundations §13.1, tag 057M). Then the cocartesian fibration `N^F(C) → N(C)` is
`n`-categorical (Part InfinityCategoryFoundations §13.2, tag 05BL). The route: (a) compare simplices: a simplex of
the nerve of the Grothendieck construction over `C₀ → ⋯ → C_n` is a chain in `F(C_n)` together with its preimages,
which is the datum `τ` of §4.2.11. (b) by the correspondence of §4.2.14, existence and uniqueness of fillers for
`N^F(C) → N(C)` are those for the simplicial sets `F(C_n)`.

*Needs:* §4.2.11, §4.2.14, §4.2.16; Mathlib `CategoryTheory.Grothendieck`; Part InfinityCategoryFoundations §13.1 (tag
057M), §13.2 (tag 05BL).

**4.2.18.** Prove that the weighted nerve detects levelwise categorical equivalences (Kerodon, Cor. 5.3.3.20, tag
036P). A natural transformation `α : F → F′` of diagrams `C ⥤ SSet` is a levelwise categorical equivalence if and
only if `N^F(C) → N^{F′}(C)` is a categorical equivalence of simplicial sets. The route (Kerodon's): "only if" is
detected on simplices of `N(C)` (Part InfinityCategoryFoundations §13.3, tag 023D), which reduces to `C = [n]`;
induct on `n` using §4.2.13 and the homotopy invariance of `X ⋆_Y Y` (§3.2.13). For "if", replace `F`, `F′`
functorially by diagrams of ∞-categories through inner anodyne maps (small object argument; Part
InfinityCategoryFoundations §5.2, tag 01BP) and use the first half to reduce to diagrams of ∞-categories; then both
weighted nerves are cocartesian fibrations over `N(C)` (§4.2.16), hence isofibrations when pulled back to simplices,
and §2.2.3 applied over each simplex gives that the maps of fibers `α_C` are equivalences.

*Needs:* §2.2.3, §3.2.13, §4.2.11, §4.2.13, §4.2.16; Part InfinityCategoryFoundations §5.2 (tag 01BP), §13.3 (tag
023D).

**4.2.19.** Prove that the weighted nerve realizes a strict diagram as a transport representation (Kerodon, Rem.
5.3.3.22, tag 026C). Let `F : C ⥤ SSet` be a diagram of ∞-categories and `U : N^F(C) → N(C)` the cocartesian
fibration of §4.2.16. Then the homotopy transport representation `hTr_{N^F(C)/N(C)} : C → hQCat` (§3.3.2, with
`h N(C) ≅ C`) is canonically isomorphic to the composite of `F` with the quotient functor to `hQCat`: for every
morphism `f : C → D`, the functor `F(f)` is given by covariant transport along `f`. The route: §4.2.13 and §3.2.10.

*Needs:* §3.2.10, §3.3.2, §4.2.13, §4.2.16.

**4.2.20.** Construct the left adjoint of the weighted nerve and prove its universal property (Kerodon, Not.
5.3.3.23, tag 036R; Prop. 5.3.3.24, tag 036S; Cor. 5.3.3.25, tag 036T; Variant 5.3.3.26, tag 036U; HTT, Rem.
3.2.5.5, p. 196). For `U : E → N(C)` let `G_E : C ⥤ SSet` be `C ↦ N(C_{/C}) ×_{N(C)} E`. The map `u_E : E → N^{G_E}(C)`
over `N(C)` sends an `n`-simplex `σ` over `C₀ → ⋯ → C_n` to the pair `(U(σ), τ)` where `τ_m` is the
`m`-simplex of `G_E(C_m)` formed by the simplex `C₀ → ⋯ → C_m = C_m` of `N(C_{/C_m})` and the initial face of `σ`.
For every `F : C ⥤ SSet`, precomposition with `u_E` is a bijection `Hom(G_E, F) → Hom_{/N(C)}(E, N^F(C))`, and an
isomorphism of simplicial sets `Hom_{Fun(C, SSet)}(G_E, F)_• → Fun_{/N(C)}(E, N^F(C))`. Hence `E ↦ G_E` is left
adjoint to `F ↦ N^F(C)`. The route (Kerodon's): both sides carry colimits in `E` to limits, which reduces to `E =
Δ[n]`, where `G_E` is computed explicitly; the enriched form follows by replacing `E` with `Δ[m] × E`.

*Needs:* §4.0.1, §4.2.11, §4.2.12; Mathlib `CategoryTheory.Over`.

### 4.3 Scaffolds and the classification over `N(C)` by diagrams of ∞-categories

This section defines scaffolds (§4.3.1), constructs the universal and the taut scaffold (§4.3.2 to §4.3.7) and
proves that scaffolds are the categorical equivalences (§4.3.9). With levelwise equivalence of diagrams (§4.3.8)
this gives the classification of cocartesian fibrations over `N(C)` (§4.3.11, §4.3.12), the comparison of functor
∞-categories with natural transformations (§4.3.13, §4.3.14) and the Quillen equivalences of §4.3.15. Layer 6 uses
scaffolds for base change and exponentiability (§6.1.2, §6.1.3), and §7.5.4 uses the classification.

**4.3.1.** Define horizontal edges and scaffolds (Kerodon, Def. 5.3.4.1, tag 036W; Def. 5.3.4.2, tag 0255; HTT,
Def. 3.2.2.6, p. 180). Let `F : C ⥤ SSet` be a diagram. An edge of `holim→(F)`, that is a pair `(f, e)` with `f : C
→ D` a morphism of `C` and `e` an edge of `F(C)`, is horizontal when `e` is degenerate. Let `U : E → N(C)` be a
cocartesian fibration (so that `E` is an ∞-category). A morphism `λ : holim→(F) → E` is a scaffold when (0) `U ∘ λ`
is the projection of `holim→(F)`; (1) `λ` carries horizontal edges to `U`-cocartesian morphisms; (2) for every
object `C` the map of fibers `F(C) → E_C` induced by `λ` is a categorical equivalence of simplicial sets. API:
- isomorphism invariance: if `λ`, `λ′` are isomorphic as objects of `Fun_{/N(C)}(holim→(F), E)`, then `λ` is a
  scaffold if and only if `λ′` is (Kerodon, Rem. 5.3.4.5, tag 036Y), by §1.2.5 and Part InfinityCategoryFoundations
  §7.10 (tag 033Z);
- change of target: if `T : E → E′` is an equivalence of cocartesian fibrations over `N(C)` (§2.3.1), then `λ` is a
  scaffold of `U` if and only if `T ∘ λ` is a scaffold of `U′` (Kerodon, Rem. 5.3.4.6, tag 036Z), by §2.3.10 and
  §2.2.1;
- base change: for `T : C′ ⥤ C` the pullback of a scaffold is a scaffold of the pulled back fibration.

*Needs:* §1.2.5, §2.2.1, §2.3.1, §2.3.10, §4.2.1; Tau Ceti `SSet.CoCartesianFibration`; Part
InfinityCategoryFoundations §7.3 (tag 01E8), §7.10 (tag 033Z).

**4.3.2.** Construct the universal scaffold (Kerodon, Constr. 5.3.4.7, tag 026D; Prop. 5.3.4.8, tag 0370; Cor.
5.3.4.9, tag 0371). Let `U : E → N(C)` be a cocartesian fibration. The map `λ_u : holim→(sTr_{E/C}) → E` sends an
`n`-simplex `(σ, τ)`, with `σ = (C₀ → ⋯ → C_n)` and `τ : Δ[n] × N(C_{C₀/}) → E` an `n`-simplex of `sTr_{E/C}(C₀)`
(§4.1.10), to the composite of `(id, σ̃) : Δ[n] → Δ[n] × N(C_{C₀/})` with `τ`, where `σ̃` is the simplex
`id_{C₀} → (C₀ → C₁) → ⋯ → (C₀ → C_n)` of `N(C_{C₀/})`. Then `λ_u` is a scaffold; it is the map corresponding under §4.2.8 (b)
to the inclusion `sTr_{E/C} ⊆ wTr_{E/C}`. In particular every cocartesian fibration over `N(C)` admits a scaffold
from a diagram of ∞-categories. The route: a horizontal edge is carried to the image of an edge of `N(C_{C/})`
under a map preserving cocartesian edges; on fibers `λ_u` is evaluation at `id_C`, a trivial Kan fibration
`sTr_{E/C}(C) → E_C` (§4.1.11).

*Needs:* §4.1.10, §4.1.11, §4.2.8, §4.3.1.

**4.3.3.** Prove the universality of the universal scaffold (Kerodon, Rem. 5.3.4.10, tag 0372). Let `U : E → N(C)`
be a cocartesian fibration and `F : C ⥤ SSet` a diagram. Under the bijection of §4.2.8 (b) between morphisms
`λ : holim→(F) → E` over `N(C)` and natural transformations `α : F → wTr_{E/C}`, the map `λ` satisfies condition (1) of
§4.3.1 if and only if `α` factors through `sTr_{E/C}`, and then `λ` is a scaffold if and only if `α : F → sTr_{E/C}`
is a levelwise categorical equivalence; the scaffold attached to `α` is `λ_u ∘ holim→(α)`. The route:
unwind §4.2.7; the fiber of `λ` over `C` is `α_C` followed by evaluation at `id_C`, which is a trivial Kan
fibration (§4.1.11).

*Needs:* §4.1.10, §4.1.11, §4.2.7, §4.2.8, §4.3.1, §4.3.2.

**4.3.4.** Construct the taut scaffold (Kerodon, Constr. 5.3.4.11, tag 0373). For `F : C ⥤ SSet`, the map
`λ_t : holim→(F) → N^F(C)` sends `(σ, τ)`, with `τ` an `n`-simplex of `F(C₀)`, to `(σ, (τ_i)_{0 ≤ i ≤ n})` where `τ_i` is
the image in `F(C_i)` of the restriction of `τ` to the initial face `Δ[i] ⊆ Δ[n]`. API:
- `λ_t` commutes with the projections to `N(C)` (Kerodon, Rem. 5.3.4.12, tag 0374) and is natural in `F`;
- for `C = [0]` it is the identity of `F(0)` (Kerodon, Ex. 5.3.4.13, tag 0375); it is compatible with base change
  along functors `C′ ⥤ C` (Kerodon, Rem. 5.3.4.14, tag 0376); hence it is an isomorphism on the fibers over every
  object (Kerodon, Ex. 5.3.4.15, tag 026E);
- for `f : X → Y` on `[1]` it is the map `(Δ[1] × X) ⨿_{{1} × X} Y → X ⋆_Y Y` of §3.2.12 (Kerodon, Ex. 5.3.4.16, tag
  0377).

*Needs:* §3.2.12, §4.2.1, §4.2.11, §4.2.13.

**4.3.5.** Prove that the taut scaffold is a scaffold, and the existence of scaffolds (Kerodon, Prop. 5.3.4.17, tag
0379; Cor. 5.3.4.18, tag 037A; Cor. 5.3.4.19, tag 037B). (a) If `F` is a diagram of ∞-categories, `λ_t` is a
scaffold of the cocartesian fibration `N^F(C) → N(C)`. (b) For every diagram `F : C ⥤ SSet` there are a cocartesian
fibration `U : E → N(C)` and a scaffold `holim→(F) → E`. (c) For a diagram of ∞-categories `F` there is a levelwise
categorical equivalence `F → sTr_{N^F(C)/C}`. The route: (a) horizontal edges go to edges `(f, e)` with `e`
degenerate, which are cocartesian by §4.2.16, and the maps of fibers are isomorphisms (§4.3.4). (b) Choose a natural
transformation `F → F′` to a diagram of ∞-categories which is levelwise inner anodyne (functorial factorization by
the small object argument; Part InfinityCategoryFoundations §5.2, tag 01BP) and compose `holim→(F) → holim→(F′)`
with the taut scaffold of `F′`. (c) is (a) with §4.3.3.

*Needs:* §4.2.16, §4.3.1, §4.3.3, §4.3.4; Part InfinityCategoryFoundations §5.2 (tag 01BP).

**4.3.6.** Prove that the taut scaffold is an isomorphism for left covering transition maps (Kerodon, Prop.
5.3.4.20, tag 037C; Ex. 5.3.4.21, tag 037D; Cor. 5.3.4.22, tag 037E). Let `F : C ⥤ SSet` be a diagram such that
`F(u)` is a left covering map (Part InfinityCategoryFoundations §5.3, tag 022N) for every morphism `u` of `C`. Then
`λ_t : holim→(F) → N^F(C)` is an isomorphism. This applies when `F` takes values in discrete simplicial sets, so
that `N^F(C) ≅ N(F.Elements)`, and when `F` carries every morphism to an isomorphism. The route (Kerodon's): a
simplex `(σ, (τ_i))` of `N^F(C)` is determined by `τ_n`, and `τ_n` lifts uniquely to `F(C₀)` with prescribed
initial vertex because `F(C₀) → F(C_n)` is a left covering map and `{0} ⊆ Δ[n]` is left anodyne (Part
InfinityCategoryFoundations §5.4, tag 0231; §5.6, tag 02LJ).

*Needs:* §4.2.1, §4.2.11, §4.3.4; Part InfinityCategoryFoundations §5.3 (tag 022N), §5.4 (tag 0231), §5.6 (tag 02LJ).

**4.3.7.** Prove that homotopy colimits of Kan complexes over groupoids are Kan complexes (Kerodon, Cor. 5.3.4.23,
tag 037F; Ex. 5.3.4.24, tag 037G). Let `C` be a groupoid and `F : C ⥤ SSet` a diagram of Kan complexes. Then
`holim→(F)` is a Kan complex. In particular the homotopy quotient `X_{hG}` of a Kan complex by a group action is a
Kan complex, isomorphic to `N^F(BG)`. The route: `λ_t` is an isomorphism (§4.3.6); `N^F(C) → N(C)` is a left
fibration (§4.2.14) over a Kan complex (`CategoryTheory.nerve.kanComplex`), hence a Kan fibration (Part
InfinityCategoryFoundations §7.2, tag 01NV).

*Needs:* §4.2.14, §4.3.6; Tau Ceti `CategoryTheory.nerve.kanComplex`; Part InfinityCategoryFoundations §7.2 (tag
01NV).

**4.3.8.** Define levelwise equivalence of diagrams (Kerodon, Def. 5.3.5.1, tag 037J). Two diagrams of ∞-categories
`F₀, F₁ : C ⥤ SSet` are levelwise equivalent when there are a diagram of ∞-categories `F` and natural
transformations `F₀ → F ← F₁` which are levelwise categorical equivalences (Part InfinityCategoryFoundations §8.3,
tag 0347). A levelwise equivalence need not be realized by a single natural transformation in a prescribed
direction (Kerodon, Warning 5.3.5.5, tag 037N; see Examples).

*Needs:* Part InfinityCategoryFoundations §8.3 (tag 0347).

**4.3.9.** Prove that scaffolds are the categorical equivalences (Kerodon, Thm 5.3.5.7, tag 037Q; HTT, Prop.
3.2.2.10, p. 183). Let `F : C ⥤ SSet` be a diagram, `E` an ∞-category, `U : E → N(C)` a functor and `λ : holim→(F)
→ E` a morphism over `N(C)`. The following are equivalent: (1) `U` is a cocartesian fibration and `λ` is a
scaffold; (2) `λ` is a categorical equivalence of simplicial sets. The route (Kerodon's): (1) ⇒ (2) is detected on
simplices of `N(C)` (Part InfinityCategoryFoundations §13.3, tag 023D), which reduces to `C = [n]`; induct on `n`:
with `S = N({1 < ⋯ < n})`, the pushout of §4.2.4 exhibits `holim→(F)` as obtained from
`(Δ[1] × F(0)) ⨿_{{1} × F(0)} holim→(F|_S)` by a pushout of `(Δ[1] ⨿_{{1}} S) × F(0) ⊆ Δ[n] × F(0)`, which is inner anodyne (Part
InfinityCategoryFoundations §5.6, tag 0235; §5.2, tag 00J8; Tau Ceti
`SSet.join.leftAnodyneExtensions_map_id_stdSimplex_zero`, Kerodon tag 0196), and the restricted map is a
categorical equivalence by §3.2.14 applied to the cocartesian fibration `E → Δ[n] → Δ[1]` and the inductive
hypothesis. (2) ⇒ (1): `U` is an isofibration because isomorphisms of `C` lift through `λ`; choose a scaffold `λ′ :
holim→(F) → E′` (§4.3.5), extend it along `λ` to a functor `E → E′` over `N(C)` (Part InfinityCategoryFoundations
§8.2, tag 033V), which is an equivalence by two out of three and the first half; conclude by §2.2.4 and §4.3.1.

*Needs:* §2.2.4, §3.2.14, §4.2.4, §4.3.1, §4.3.5; Part InfinityCategoryFoundations §5.2 (tag 00J8), §5.6 (tag 0235),
§8.2 (tag 033V), §7.10 (tag 033Z), §13.3 (tag 023D).

**4.3.10.** Prove that the universal and the taut scaffolds are categorical equivalences (Kerodon, Cor. 5.3.5.8, tag
037R; Cor. 5.3.5.9, tag 037S). (a) For a cocartesian fibration `U : E → N(C)` the universal scaffold
`λ_u : holim→(sTr_{E/C}) → E` is a categorical equivalence. (b) For every diagram `F : C ⥤ SSet` of simplicial sets the
map `λ_t : holim→(F) → N^F(C)` is a categorical equivalence. The route: (a) §4.3.9 and §4.3.2. (b) for a diagram of
∞-categories, §4.3.9 and §4.3.5; in general choose a levelwise inner anodyne `F → F′` to a diagram of ∞-categories
and use naturality of `λ_t` with §4.2.6 and §4.2.18.

*Needs:* §4.2.6, §4.2.18, §4.3.2, §4.3.5, §4.3.9; Part InfinityCategoryFoundations §5.2 (tag 01BP).

**4.3.11.** Prove that levelwise equivalence corresponds to equivalence of weighted nerves (Kerodon, Prop. 5.3.5.2,
tag 037K; Cor. 5.3.5.3, tag 037L; Exercise 5.3.5.4, tag 037M). Diagrams of ∞-categories `F₀, F₁ : C ⥤ SSet` are
levelwise equivalent if and only if the cocartesian fibrations `N^{F₀}(C) → N(C)` and `N^{F₁}(C) → N(C)` are
equivalent (§2.3.1). Consequently levelwise equivalence is an equivalence relation on diagrams of ∞-categories
indexed by `C`. The route (Kerodon's): if `F₀ → F ← F₁` are levelwise equivalences, the maps of weighted nerves are
categorical equivalences between isofibrations over `N(C)` (§4.2.18, §4.2.14), hence equivalences of inner fibrations
(§2.3.2). Conversely an equivalence `T : N^{F₀}(C) → N^{F₁}(C)` over `N(C)` composed with the taut scaffold of `F₀`
is a scaffold of `N^{F₁}(C)` (§4.3.1), which gives a levelwise equivalence `F₀ → sTr_{N^{F₁}(C)/C}` by §4.3.3,
while §4.3.5 (c) gives `F₁ → sTr_{N^{F₁}(C)/C}`.

*Needs:* §2.3.1, §2.3.2, §4.2.14, §4.2.18, §4.3.1, §4.3.3, §4.3.5, §4.3.8.

**4.3.12.** Prove the classification of cocartesian fibrations over the nerve of a category (Kerodon, Thm 5.3.5.6,
tag 037P). The construction `F ↦ N^F(C)` induces a bijection from the set of levelwise equivalence classes of
diagrams of ∞-categories `C ⥤ SSet.{u}` to the set of equivalence classes of cocartesian fibrations `E → N(C)` with
`E` in `SSet.{u}`; the inverse sends the class of `U : E → N(C)` to the class of `sTr_{E/C}`. The route
(Kerodon's): the map is well defined and injective by §4.3.11. For `U : E → N(C)` put `F = sTr_{E/C}`; the maps
`λ_u : holim→(F) → E` and `λ_t : holim→(F) → N^F(C)` are categorical equivalences (§4.3.10); since `U` is an isofibration
over `N(C)`, `λ_u` extends along `λ_t` up to isomorphism to a functor `N^F(C) → E` over `N(C)` (Part
InfinityCategoryFoundations §8.2, tag 033V), which is a categorical equivalence between isofibrations over `N(C)`,
hence an equivalence of inner fibrations (§2.3.2).

*Needs:* §2.3.2, §4.1.10, §4.2.16, §4.3.10, §4.3.11; Part InfinityCategoryFoundations §8.2 (tag 033V), §7.10 (tag
033Z).

**4.3.13.** Prove the comparison of functor ∞-categories with natural transformations (Kerodon, Cor. 5.3.5.11, tag
037U). Let `U : E → N(C)` be a cocartesian fibration and `U′ : E′ → N(C)` an isofibration of ∞-categories. Then the
composite `Fun_{/N(C)}(E, E′) → Hom(wTr_{E/C}, wTr_{E′/C})_• → Hom(sTr_{E/C}, wTr_{E′/C})_•` of the functoriality
of `wTr` (§4.1.1) with restriction along `sTr_{E/C} ⊆ wTr_{E/C}` is an equivalence of ∞-categories. The route: by
§4.2.8 (b) the target is `Fun_{/N(C)}(holim→(sTr_{E/C}), E′)` and the map is precomposition with `λ_u`, a
categorical equivalence (§4.3.10); apply Part InfinityCategoryFoundations §8.2 (tag 033V).

*Needs:* §4.0.1, §4.1.1, §4.1.10, §4.2.8, §4.3.10; Part InfinityCategoryFoundations §8.2 (tag 033V).

**4.3.14.** Prove the comparison for maps preserving cocartesian edges (Kerodon, Cor. 5.3.5.12, tag 037V). Let
`U : E → N(C)` and `U′ : E′ → N(C)` be cocartesian fibrations. Then the tautological map
`Fun^{CCart}_{/N(C)}(E, E′) → Hom(sTr_{E/C}, sTr_{E′/C})_•` is an equivalence of ∞-categories. The route: both sides are replete full
subcategories of the two sides of §4.3.13 which correspond to each other by §4.3.3 and §4.1.13; apply Part
InfinityCategoryFoundations §8.2 (tag 01HJ).

*Needs:* §4.1.2, §4.1.13, §4.3.3, §4.3.13; Part InfinityCategoryFoundations §7.1 (tag 01EX), §8.2 (tag 01HJ).

**4.3.15.** Prove the Quillen equivalences between diagrams of spaces and left fibrations (Heuts–Moerdijk, Thm C, for
(a); HTT, Prop. 3.2.5.18 (1), p. 203, for (b); Kerodon, Rem. 5.3.0.2, tag 035C, states the correspondence between left
fibrations over `N(C)` and diagrams of Kan complexes without model structures). Let `C` be a small category,
`Fun(C, SSet)` with the projective model structure induced by the Kan–Quillen model structure, and `Over N(C)` with
the covariant model structure. (a) The adjunction `holim→ ⊣ wTr` of §4.2.8 (c) is a Quillen equivalence. (b) The
adjunction `(E ↦ G_E) ⊣ (F ↦ N^F(C))` of §4.2.20 is a
Quillen equivalence. The route: (a) the adjunction is Quillen by §4.2.9. For a left fibration `E → N(C)`, evaluation
at `id_C` is a trivial Kan fibration `wTr_{E/C}(C) → E_C` (§4.1.11, where `sTr = wTr` for left fibrations), so `wTr`
detects weak equivalences between fibrant objects by the fiberwise criterion for covariant equivalences (Part
InfinityCategoryFoundations §9.2.3). For a projectively cofibrant `F` choose a projective trivial cofibration `F → F′`
with `F′` a diagram of Kan complexes; then `holim→(F) → holim→(F′) → N^{F′}(C)` is a covariant equivalence into a left
fibration (§4.2.9, §4.3.10 (b), §4.2.14, and the fact that categorical equivalences over `N(C)` are covariant
equivalences, Part InfinityCategoryFoundations §9.6.1), and the induced map on the fibers over `C` is `F(C) → F′(C)`
(§4.3.4), so the derived unit is a weak equivalence; conclude by the unit criterion for Quillen equivalences. (b)
`N^•` preserves trivial fibrations (§4.2.14), so `G_•` preserves cofibrations; `G_•` carries a left anodyne map over
`N(C)` to a levelwise left anodyne map, because `N(C_{/C}) → N(C)` is a right fibration and left anodyne maps are
stable under pullback along right fibrations (Part InfinityCategoryFoundations §9.4.4); hence the adjunction is
Quillen. For a diagram of Kan complexes `F`, `λ_t : holim→(F) → N^F(C)` is a natural covariant equivalence, so the
right derived functor of `N^•` is isomorphic to the left derived functor of `holim→`, an equivalence by (a).

*Needs:* §4.1.11, §4.2.8, §4.2.9, §4.2.14, §4.2.20, §4.3.4, §4.3.10; ModelCategoryTheory, Part ModelCategories
§2.1.1, §2.1.4, §2.2.1, §6.1.2, Part CylinderModelStructures §2.2.4; Part InfinityCategoryFoundations §9.1.5,
§9.2.3, §9.4.4, §9.6.1.

### Examples

- For the diagram `∅ → Δ[0]` on `[1]`, the fiber of `holim→(F)` over `0` is empty and the fiber over `1` is a
  point. This pins the first-vertex convention of §4.2.1: `τ` is a simplex of `F(σ(0))`.
- For `F : [1] ⥤ SSet` given by the inclusion of the vertex `1` into `Δ[1]`, the weighted nerve has exactly one
  edge from `(0, ∗)` to `(1, 1)` and none from `(0, ∗)` to `(1, 0)`. This pins the direction `e : F(f)(x) → y` in
  §4.2.11.
- For the constant diagram at `Δ[0]` on `[1]`, `holim→(F) = Δ[1]`, while the colimit and the homotopy colimit for
  the Joyal model structure are `Δ[0]`. So §4.2.10 has no analogue for categorical equivalences.
- For a span `A₀ ← A → A₁`, `holim→` is the iterated homotopy pushout `A₀ ⨿^h_A A ⨿^h_A A₁`, and the comparison map
  to the homotopy pushout `A₀ ⨿^h_A A₁` is a weak homotopy equivalence which is an isomorphism only when `A` is
  empty (Kerodon, Ex. 5.3.2.16, tag 0369).
- Let `Q = {(i, j) ∈ [n] × [n] : j ≤ i}` and `U : N(Q) → Δ[n]`, `(i, j) ↦ i`, a cocartesian fibration. For `F(i) =
  Δ[i]` on `[n]`, the unique map `holim→(F) → N(Q)` which is the identity on vertices is a scaffold; it is a
  monomorphism whose image consists of the chains `(i₀, j₀) ≤ ⋯ ≤ (i_m, j_m)` with `j_m ≤ i₀` (Kerodon, Ex.
  5.3.4.3, tag 036X).
- For a cocartesian fibration `U : E → Δ[1]` with transport functor `F : E₀ → E₁` and witness `h : E₀ × Δ[1] → E`,
  the map `(h, id) : (E₀ × Δ[1]) ⨿_{E₀ × {1}} E₁ → E` is a scaffold (Kerodon, Ex. 5.3.4.4, tag 0256); for `C = [1]`
  the theorem of §4.3.9 is §3.2.14 and §4.3.10 (b) is §3.2.12 (Kerodon, Ex. 5.3.5.10, tag 037T).
- Over the one-object groupoid of `ℤ/2`, the diagram `Δ[0]` with trivial action and the nerve of the contractible
  groupoid on `ℤ/2` with its free action are levelwise equivalent, by the projection to `Δ[0]`, and there is no
  natural transformation from the first to the second (Kerodon, Warning 5.3.5.5, tag 037N).
- For the right fibration `{0} ⊆ Δ[1]`, `wTr(0) = Fun_{/Δ[1]}(Δ[1], {0}) = ∅` while the fiber over `0` is a point:
  evaluation `wTr_{E/C}(C) → E_C` is a trivial Kan fibration for cocartesian, not for cartesian, fibrations.

### Dependencies

The layer uses Mathlib's nerve, comma categories `Under` and `Over`, `WithTerminal`, categories of elements, the
Grothendieck construction, simplicial categories and the internal hom of `SSet`, and Tau Ceti's `SSet.ihomOver`,
`SSet.coCartesianFunctors`, `SSet.coCartesianSections`, `SSet.core`, `SSet.CategoricalFibration`,
`SSet.LeftFibration` and the nerve lemmas `CategoryTheory.nerve.cosliceIso`, `CategoryTheory.nerve.opIso` and
`CategoryTheory.nerve.kanComplex`. From ModelCategoryTheory it uses Part ModelCategories §2.1.1, §2.1.4, §2.2.1
(Quillen adjunctions and equivalences), §3.1.1 (homotopy colimit cocones), §6.1.2, §6.1.3 (projective model
structures), §6.2.6 (functor tensor products), the left Quillen criterion (Part CylinderModelStructures §2.2.4),
the Kan–Quillen model structure (Part KanQuillen §1.2.1) and the diagonal of the simplicial replacement (Part
KanQuillen §3.5.3). From this Part it uses cartesian and cocartesian edges and fibrations and exponentiation (§1.1
to §1.4), the fiberwise equivalence theorem and equivalences of inner fibrations over a base (§2.2, §2.3), and
covariant transport, the relative join, fibrations over `Δ[1]` and the homotopy transport representation (§3.1 to
§3.3). From Part InfinityCategoryFoundations it uses homotopy pushout squares of Kan complexes (§2.2), inner
anodyne maps, left and right fibrations, left and right anodyne maps and slices (§5.2, §5.3, §5.4, §5.6),
isofibrations of ∞-categories, natural isomorphisms, categorical equivalences and isofibrations of simplicial sets
(§7.1, §7.2, §7.3), the Joyal model structure (§7.6, §7.6.1), `hQCat` (§7.9), further properties of categorical
equivalences (§7.10), categorical pullback and pushout squares and isofibrant diagrams (§8.2, §8.3), the covariant
model structure, its comparison over `Δ[0]`, the fiberwise criterion, pushforward, the stability of left anodyne
maps under pullback along right fibrations and the comparison with the sliced Joyal structure (§9.1.5, §9.1.7,
§9.2.3, §9.4.1, §9.4.4, §9.6.1),
initial objects (§11.3), `(n, 1)`-categories and `n`-categorical fibrations (§13.1, §13.2) and the detection of
categorical equivalences on simplices (§13.3).

## Layer 5: Marked simplicial sets and the cocartesian and cartesian model structures

This layer's targets are the cocartesian model structure on marked simplicial sets over every marked simplicial set
`B⁺`, whose fibrant objects are the marked left fibrations, and dually the cartesian one (§5.3.1); and, over `S^♯`
for a simplicial set `S`, the identification of its fibrant objects with the cocartesian fibrations `X → S` with
their cocartesian edges marked (§5.3.2). Both structures are instances of the theorem of ModelCategoryTheory, Part
CylinderModelStructures §2.2.1 and §3.1.1, applied to the category of marked simplicial sets with the cylinder
`(Δ[1])^♯ × −`; the layer verifies the hypotheses of that theorem and identifies the resulting classes with the
intrinsic notions of Layers 1 to 3 (cocartesian edges, cocartesian fibrations, fiberwise equivalences). Model
structures are terms `M : HomotopicalAlgebra.ModelCategory _` with stated classes; no instance is declared.

It contains marked simplicial sets (§5.1); marked left and right anodyne extensions and marked fibrations (§5.2);
the model structures (§5.3); marked mapping spaces, the characterization of weak equivalences and the enrichments
(§5.4); and the case of the base `Δ[0]` with the Joyal model structure (§5.5). Base change, the extension
properties of cocartesian fibrations and the comparison over a base are Layer 6. The primary variance is the
cocartesian one; every statement has a cartesian dual obtained through `X ↦ Xᵒᵖ` (§5.1.5, §5.3.3), and the dual
statements are part of each target.

Notation, also used in Layer 6: `sSet⁺` is Tau Ceti's category `TauCeti.MarkedSSet`; `X^♭` and `X^♯` are
`MarkedSSet.flat.obj X` and `MarkedSSet.sharp.obj X`; `U` is `MarkedSSet.forget`; `sSet⁺/B⁺` is `Over B⁺`; a marked
simplicial set is written `X⁺ = (X, E)` with `X` its underlying simplicial set and `E` its set of marked edges; `J`
is the nerve of the groupoid with two objects and a unique isomorphism between them (`SSet.coherentIso`).

### 5.1 Marked simplicial sets

Marked simplicial sets are Tau Ceti's `TauCeti.MarkedSSet` (`SimplicialSet/Marked/Basic.lean`): a structure with
fields `toSSet : SSet.{u}`, `marked : Set (toSSet _⦋1⦌)` and `σ_mem_marked`, with morphisms the maps of simplicial
sets preserving marked edges (HTT, Def. 3.1.0.1, p. 146; Nguyen, 4.19). The library supplies the forgetful functor
`MarkedSSet.forget`, the functors `MarkedSSet.flat` and `MarkedSSet.sharp`, the marking `MarkedSSet.ofEdges X S`
generated by a set of edges, the adjunctions `MarkedSSet.flatForgetAdj` and `MarkedSSet.forgetSharpAdj`, full
faithfulness of `flat` and `sharp`, the natural map `MarkedSSet.flatToSharp`, all limits and colimits with the
description of their marked edges (`Marked/Limits.lean`), the cartesian monoidal structure, and the mapping
simplicial sets `MarkedSSet.mapFlat`, `MarkedSSet.mapSharp` (`Marked/MappingSpace.lean`).

**5.1.1.** Prove the elementary properties of morphisms of marked simplicial sets (Nguyen, 4.19–4.21). A morphism
`f` of `sSet⁺` is a monomorphism if and only if `U f` is a monomorphism, and an epimorphism if and only if `U f`
is; it is an isomorphism if and only if `U f` is an isomorphism and an edge of the source is marked exactly when
its image is (one direction is `MarkedSSet.isoMk`). A morphism `f : X⁺ → Y⁺` with `U f` the identity exists if and
only if `E_X ⊆ E_Y`, and it is then a monomorphism and an epimorphism; in particular `X^♭ → X^♯`
(`MarkedSSet.flatToSharp`) is both, without being an isomorphism in general. The pullback of `Y⁺ → B⁺` along `A⁺ →
B⁺` has underlying simplicial set the pullback, an edge being marked when both its components are
(`MarkedSSet.mem_marked_iff_of_isLimit`).

*Needs:* Tau Ceti `TauCeti.MarkedSSet`, `MarkedSSet.forget`, `MarkedSSet.isoMk`, `MarkedSSet.flatToSharp`,
`MarkedSSet.mem_marked_iff_of_isLimit`.

**5.1.2.** Construct the functor `μ : sSet⁺ ⥤ SSet` and the adjunction `(−)^♯ ⊣ μ` (Nguyen, 4.23). `μ(X, E)` is the
simplicial subset of `X` of the simplices all of whose edges are marked. API: `μ(X^♯) = X`; `μ(X^♭)` is the
simplicial subset of the simplices all of whose edges are degenerate, which is the discrete simplicial set on the
vertices of `X` when `X` is the nerve of a category; `μ` preserves limits; together with the library adjunctions
this gives the chain `(−)^♭ ⊣ U ⊣ (−)^♯ ⊣ μ`, so `(−)^♯` preserves limits and colimits and `(X × Y)^♯ = X^♯ ×
Y^♯`, while `(−)^♭` preserves colimits and finite products: `(X × Y)^♭ → X^♭ × Y^♭` is the identity on underlying
simplicial sets and an isomorphism, since an edge `(a, b)` of `X × Y` is degenerate exactly when `a` and `b` are.

*Needs:* Tau Ceti `MarkedSSet.sharp`, `MarkedSSet.flat`, `MarkedSSet.flatForgetAdj`, `MarkedSSet.forgetSharpAdj`,
`MarkedSSet.mem_tensorObj_marked_iff`; Mathlib `SSet.Subcomplex`.

**5.1.3.** Prove that `sSet⁺` is locally finitely presentable (Nguyen, 4.20; HTT, Rem. 3.1.1.3, p. 148, for the
consequence used). The objects `(Δ[n])^♭`, `n ≥ 0`, and `(Δ[1])^♯` are finitely presentable and form a strong
generator; hence `sSet⁺` and its slices `sSet⁺/B⁺` satisfy Mathlib's `IsLocallyPresentable`. Limits and colimits
are the library's (`MarkedSSet.limitCone`, `MarkedSSet.colimitCocone`, `MarkedSSet.mem_marked_iff_of_isColimit`).
The route: `sSet⁺` is equivalent to the full subcategory of presheaves on the category obtained from the simplex
category by adjoining an object `[1]⁺` with maps `[1] → [1]⁺ → [0]` composing to the degeneracy, consisting of the
presheaves `F` for which `F([1]⁺) → F([1])` is injective. The presheaf category is locally finitely presentable: it
is locally presentable by ModelCategoryTheory, Part AccessibleLimits §7.1.4, and Mathlib's instances of
`IsCardinalLocallyPresentable` for `Type` and for functor categories out of an essentially small category into a
locally `κ`-presentable category with pullbacks give the rank `κ = ℵ₀`. The subcategory is reflective and closed
under filtered colimits, so its inclusion is a fully faithful right adjoint which is `ℵ₀`-accessible, and Mathlib's
`CategoryTheory.Adjunction.isCardinalLocallyPresentable` at `κ = ℵ₀` makes the subcategory locally finitely
presentable. Slices of locally presentable categories are locally presentable.

*Needs:* Tau Ceti `MarkedSSet.limitCone`, `MarkedSSet.colimitCocone`, `MarkedSSet.mem_marked_iff_of_isColimit`;
Mathlib `IsLocallyPresentable`, `IsCardinalPresentable`, `CategoryTheory.Adjunction.isCardinalLocallyPresentable`,
`CategoryTheory.Functor.IsCardinalAccessible`, the `IsCardinalLocallyPresentable` instances of
`Mathlib/CategoryTheory/Presentable/Type.lean` and `Mathlib/CategoryTheory/Presentable/Presheaf.lean`;
ModelCategoryTheory, Part AccessibleLimits §7.1.4.

**5.1.4.** Prove that `sSet⁺` is cartesian closed and locally cartesian closed, and define the relative marked
mapping objects (HTT, §3.1.3, p. 154; Nguyen, 4.20). For every morphism `f : A⁺ → B⁺` the pullback functor `f^* :
sSet⁺/B⁺ ⥤ sSet⁺/A⁺` preserves colimits and has a right adjoint `f_*`; for `B⁺` terminal this gives the internal
hom `Y^X`, whose underlying simplicial set is `Map^♭(X, Y) = (MarkedSSet.mapFlat X).obj Y` and whose simplicial
subset of simplices with marked edges is `Map^♯(X, Y) = (MarkedSSet.mapSharp X).obj Y = μ(Y^X)`, so that `Hom(K,
Map^♭(X, Y)) ≃ Hom(K^♭ × X, Y)` and `Hom(K, Map^♯(X, Y)) ≃ Hom(K^♯ × X, Y)` naturally in `K : SSet` (for `K = Δ[n]`
these are `MarkedSSet.mapFlat.objEquiv`, `MarkedSSet.mapSharp.objEquiv`). For `X`, `Y` over `B⁺`, `Map^♭_B(X, Y)`
and `Map^♯_B(X, Y)` are the fibers of `Map^♭(X, Y) → Map^♭(X, B⁺)` and of `Map^♯(X, Y) → Map^♯(X, B⁺)` over the
structure map of `X`. API: functoriality in both variables; `Map^♯_B ⊆ Map^♭_B` with the same vertices, the
morphisms `X → Y` over `B⁺` (`MarkedSSet.mono_mapSharpToMapFlat_app`); `Map^♭(K^♭, Y^♯) = Fun(K, Y)`; for a
simplicial set `S`, a morphism `g : K → S` and `p : Z → S`, `Map^♭_{S^♯}(K^♭, Z^♯) = Fun_{/S}(K, Z)`
(`SSet.ihomOver p g`). The route for `f_*`: `f^*` preserves colimits, by the description of colimits and pullbacks
in `sSet⁺`, between locally presentable categories (§5.1.3).

*Needs:* §5.1.1, §5.1.2, §5.1.3; Tau Ceti `MarkedSSet.mapFlat`, `MarkedSSet.mapSharp`, `MarkedSSet.mapSharpToMapFlat`,
`MarkedSSet.instCartesianMonoidalCategory`, `MarkedSSet.mem_tensorObj_marked_iff`, `SSet.ihomOver`.

**5.1.5.** Define the opposite `(X, E)ᵒᵖ = (Xᵒᵖ, E)` and prove that it is an involutive automorphism of `sSet⁺`
commuting with `(−)^♭`, `(−)^♯`, `U`, `μ`, products and mapping objects, and inducing equivalences `sSet⁺/B ≌
sSet⁺/Bᵒᵖ` (HTT, Rem. 3.1.1.2, p. 147).

*Needs:* §5.1.1; Mathlib `SSet.opFunctor`, `SSet.opEquivalence`; Tau Ceti `SSet.Edge.opEquiv`.

**5.1.6.** Prove that the morphisms of `sSet⁺` whose underlying map is a monomorphism (the marked cofibrations;
HTT, Def. 3.1.2.2, p. 152) are the left class of a weak factorization system generated by the set `{(∂Δ[n])^♭ →
(Δ[n])^♭ : n ≥ 0} ∪ {(Δ[1])^♭ → (Δ[1])^♯}` (Nguyen, 4.21). The right class is called the class of trivial
fibrations; `p : (X, E) → (Y, E')` is a trivial fibration if and only if `U p` is a trivial Kan fibration and an
edge of `X` is marked exactly when its image is. `∅ → X` is a marked cofibration for every `X`. The same holds in
every slice `sSet⁺/B`, with left class created by the forgetful functor. The route: a marked monomorphism is the
composite of a cell complex of boundary inclusions with flat markings (skeletal filtration of the underlying
monomorphism) and a pushout of a coproduct of copies of `(Δ[1])^♭ → (Δ[1])^♯`; the factorization is the small
object argument.

*Needs:* §5.1.1, §5.1.3; Mathlib `HasSmallObjectArgument`, `MorphismProperty.llp`, `MorphismProperty.rlp`, the
skeletal filtration of `SSet`; ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2, Part
CylinderModelStructures §1.1.4.

**5.1.7.** Define the natural marking: for a morphism `p : X → S` of simplicial sets, `X^♮` is the marked simplicial
set `MarkedSSet.ofEdges X E` with `E` the set of `p`-cocartesian edges (HTT, Def. 3.1.1.8, p. 150, in dual form;
Nguyen, 4.24). The definition makes sense for every morphism and is used for inner fibrations; the suggested Lean
form `naturalMarking` takes any morphism. The notation depends on `p`. The cartesian marking, with `E` the
`p`-cartesian edges, is written `X^♮` in statements about cartesian fibrations and is exchanged with the cocartesian
marking by `(−)ᵒᵖ`. API: `X^♮ → S^♯` is a morphism of `sSet⁺`; base change: for a cocartesian fibration `p` and
`f : S' → S`, `(S' ×_S X)^♮ = S'^♯ ×_{S^♯} X^♮` (§1.3.3); for `S = Δ[0]` and `X` an ∞-category, the marked edges
of `X^♮` are the isomorphisms (§1.1.3); for a left fibration `p`, `X^♮ = X^♯` (§1.3.9); for a
morphism `F : X → Y` of cocartesian fibrations over `S`, `F` is a morphism `X^♮ → Y^♮` if and only if it carries
cocartesian edges to cocartesian edges.

*Needs:* §1.1.1, §1.1.3, §1.3.1, §1.3.3, §1.3.9, §5.1.1; Tau Ceti `MarkedSSet.ofEdges`.

### 5.2 Marked anodyne extensions and marked fibrations

**5.2.1.** Construct the cylinder `I = (Δ[1])^♯ × − : sSet⁺ ⥤ sSet⁺` with `∂₀, ∂₁` induced by the vertices `0, 1`
of `Δ[1]` and `σ` the projection, and prove that it is an exact cylinder for the weak factorization system of
§5.1.6 in the sense of ModelCategoryTheory, Part CylinderModelStructures §1.1.1 (Nguyen, Lemma 4.26). The route:
`I` preserves colimits by §5.1.4; `U` preserves colimits and products, so the pushout-products of a marked
monomorphism with `∂I → I` and with `{ε} → I` have underlying maps the corresponding pushout-products in `SSet`,
which are monomorphisms (ModelCategoryTheory, Part CylinderModelStructures §1.1.4).

*Needs:* §5.1.4, §5.1.6; ModelCategoryTheory, Part CylinderModelStructures §1.1.1, §1.1.4.

**5.2.2.** Define the classes of marked left anodyne extensions and of marked right anodyne extensions (Nguyen,
Def. 4.27, Def. 4.30; Cisinski–Nguyen, Def. 1.6, Rem. 1.10). Let `Σ` be the set consisting of `(Λ[n, k])^♭ →
(Δ[n])^♭` for `0 < k < n` and of `J^♭ → J^♯`. The marked left anodyne extensions are the smallest class of left
`I`-anodyne extensions containing `Σ`, and the marked right anodyne extensions the smallest class of right
`I`-anodyne extensions containing `Σ` (ModelCategoryTheory, Part CylinderModelStructures §1.2.1, §1.2.3). A marked
left (right) fibration is a morphism with the right lifting property against all marked left (right) anodyne
extensions. Convention: `∂₀ ⊠ i` is marked left anodyne for every marked monomorphism `i`, so `{0}^♯ → (Δ[1])^♯` is
marked left anodyne; `{1}^♯ → (Δ[1])^♯` is marked right anodyne and not marked left anodyne. HTT's marked anodyne
morphisms, which form Tau Ceti's class `MarkedSSet.markedAnodyneExtensions`, are right-handed: the library
generator `MarkedSSet.lastEdgeHornι 0` is `{1}^♯ → (Δ[1])^♯`. API: both classes are of the form `llp(rlp(Λ))` for a
small set `Λ`; `f` is marked left anodyne if and only if `fᵒᵖ` is marked right anodyne.

*Needs:* §5.2.1, §5.1.5; ModelCategoryTheory, Part CylinderModelStructures §1.2.1, §1.2.3.

**5.2.3.** Prove the pushout-product property of the explicit generators (Nguyen, Def. 4.32, Lemma 4.33, dualized;
HTT, Prop. 3.1.2.3, p. 152; Cisinski–Nguyen, Def. 1.6). Let `𝒜` be the saturation of the set
(A1) `(Λ[n, k])^♭ → (Δ[n])^♭`, `0 < k < n`; (A2) `J^♭ → J^♯`;
(B1) `(Δ[1])^♯ × (Δ[1])^♭ ∪ {0} × (Δ[1])^♯ → (Δ[1])^♯ × (Δ[1])^♯`;
(B2) `(Δ[1])^♯ × (∂Δ[n])^♭ ∪ {0} × (Δ[n])^♭ → (Δ[1])^♯ × (Δ[n])^♭`, `n ≥ 0`. Then for `f : A → B` in `𝒜` and a
marked monomorphism `g : K → L` the pushout-product `A × L ∪ B × K → B × L` is in `𝒜`. The saturation of (B1) and
(B2) alone, which is the saturation of the maps `∂₀ ⊠ i` for `i` a marked monomorphism, is the class of cellular
maps; it has the same property. Dually with `{1}` in place of `{0}`. The route: by adjunction it suffices to take
`f` a generator and `g` a generator of §5.1.6. (A1) against a flat boundary inclusion is the image under `(−)^♭` of
an inner anodyne map (Part InfinityCategoryFoundations §5.2, tag 00J8); (A1) against `(Δ[1])^♭ → (Δ[1])^♯` and (A2)
against a flat boundary inclusion with `n ≥ 1` are isomorphisms; (A2) against `(Δ[1])^♭ → (Δ[1])^♯` is a composite
of pushouts of maps (B1) and their images under the symmetry of `Δ[1] × Δ[1]`; (B1), (B2) are of the form `∂₀ ⊠ i`
and `(∂₀ ⊠ i) ⊠ g = ∂₀ ⊠ (i ⊠ g)`.

*Needs:* §5.1.4, §5.1.6, §5.2.1; Tau Ceti `SSet.coherentIso`; Part InfinityCategoryFoundations §5.2 (tag 00J8).

**5.2.4.** Prove that the class `𝒜` of §5.2.3 is the class of marked left anodyne extensions (Nguyen, Lemma 4.34,
dualized), and consequently that the pushout-product of a marked left anodyne extension with a marked monomorphism
is marked left anodyne; dually for marked right anodyne extensions. The route: `𝒜` is contained in the marked left
anodyne extensions, (B1) and (B2) being of the form `∂₀ ⊠ i`; conversely `𝒜` contains `Σ` and, by §5.2.3, is closed
under `∂₀ ⊠ −` and `∂I ⊠ −` applied to marked monomorphisms, so it contains the explicit generating set of
ModelCategoryTheory, Part CylinderModelStructures §1.2.3.

*Needs:* §5.2.2, §5.2.3; ModelCategoryTheory, Part CylinderModelStructures §1.2.3.

**5.2.5.** Prove the characterization of marked left fibrations (HTT, Prop. 3.1.1.6, p. 149, dualized; Nguyen,
Prop. 4.37): a morphism `p : (X, E_X) → (B, E_B)` of `sSet⁺` is a marked left fibration if and only if (1) `U p` is
an inner fibration; (2) for every vertex `x` of `X` and every marked edge `e : p(x) → b` of `B` there is a marked
edge `ē : x → y` of `X` with `p(ē) = e`; (3) an edge of `X` is marked if and only if its image is marked and it is
`p`-cocartesian. Dually for marked right fibrations and cartesian edges. The route follows Nguyen: lifting against
(A1) is (1); against (B2) with `n = 0` is (2); against (B2) with `n ≥ 1` says marked edges are cocartesian, by the
characterization of cocartesian edges through the maps `Δ[1] × ∂Δ[n] ∪ {0} × Δ[n] → Δ[1] × Δ[n]` (Nguyen, Prop.
4.14; §1.4.2); the converse half of (3) uses (A2), (B1), the composition and cancellation of
cocartesian edges (§1.3.7) and the fact that over a Kan complex the cocartesian edges are the isomorphisms
(§1.1.3).

*Needs:* §1.1.3, §1.2.4, §1.3.7, §1.4.2, §5.2.3, §5.2.4.

**5.2.6.** Prove (HTT, Rem. 3.1.1.10, p. 151; Nguyen, Cor. 4.38, Cor. 4.39; Cisinski–Nguyen, Rem. 1.9): (a) a
morphism `(X, E) → S^♯` is a marked left fibration if and only if `X → S` is a cocartesian fibration and `(X, E) =
X^♮`; (b) `(X, E) → Δ[0]` is a marked left fibration if and only if it is a marked right fibration, if and only if
`X` is an ∞-category and `E` is its set of isomorphisms; (c) for a left fibration `X → S`, `X^♯ → S^♯` is a marked
left fibration; (d) a marked left fibration `(X, E) → (B, E_B)` with `B` arbitrary restricts over `μ(B, E_B)` to a
cocartesian fibration. Each is §5.2.5 read off.

*Needs:* §5.2.5, §5.1.7.

**5.2.7.** Prove that the marked right anodyne extensions coincide with HTT's marked anodyne morphisms, that is
with Tau Ceti's class `MarkedSSet.markedAnodyneExtensions`, and the marked left anodyne extensions with their
opposites (HTT, Def. 3.1.1.1, p. 147; Prop. 3.1.1.5, p. 148; Prop. 3.1.1.6, p. 149; Cor. 3.1.1.7, p. 150; Rem.
3.1.1.3, 3.1.1.4, p. 148; Cisinski–Nguyen, Rem. 1.7). Explicitly: (a) a morphism has the right lifting property
against `MarkedSSet.markedAnodyneGenerators` if and only if it satisfies the conditions of §5.2.5 for marked right
fibrations; (b) hence `MarkedSSet.markedAnodyneExtensions` is the class of marked right anodyne extensions; (c) in
left form, the marked left anodyne extensions are the saturation of (1) `(Λ[n, k])^♭ → (Δ[n])^♭`, `0 < k < n`; (2)
`(Λ[n, 0], E ∩ Λ[n, 0]) → (Δ[n], E)`, `n > 0`, `E` the degenerate edges together with `Δ^{{0,1}}`; (3)
`(Λ[2, 1])^♯ ∪ (Δ[2])^♭ → (Δ[2])^♯`; (4) `K^♭ → K^♯` for `K` a Kan complex (a set of representatives of countable ones
suffices); (d) the maps (2) are cellular in the sense of §5.2.3: each is a retract of its own pushout-product with
`{0}^♯ → (Δ[1])^♯` (HTT, proof of Prop. 3.1.1.5, with the retraction `r(m, i) = 0` if `(m, i) = (1, 0)` and `r(m,
i) = m` otherwise). Moreover `(Λ[2, 0])^♯ ∪ (Δ[2])^♭ → (Δ[2])^♯` is marked left anodyne, and `A^♭ → B^♭` is marked
left anodyne for every inner anodyne `A → B` (in right form: `MarkedSSet.markedAnodyneExtensions.flat_map`). The
route: (a) is HTT's proof of Prop. 3.1.1.6, whose easy implications are the library lemmas
`MarkedSSet.innerFibration_hom_of_rlp_markedAnodyneExtensions`, `MarkedSSet.isEquivalence_of_mem_marked`,
`MarkedSSet.mem_marked_of_compStruct` and `MarkedSSet.map_mem_marked_of_kanComplex`; (b) and (c) follow because
both classes are of the form `llp(rlp(Λ))` (`MarkedSSet.markedAnodyneExtensions_eq_llp_rlp`) with the same `rlp(Λ)`
by (a) and §5.2.5.

*Needs:* §1.1.2, §1.3.7, §5.2.3, §5.2.5; Tau Ceti `MarkedSSet.markedAnodyneGenerators`,
`MarkedSSet.markedAnodyneExtensions`, `MarkedSSet.lastEdgeHornι`, `MarkedSSet.spineMarkedToSharp`,
`MarkedSSet.markedAnodyneExtensions.flat_map`, `MarkedSSet.innerFibration_hom_of_rlp_markedAnodyneExtensions`,
`MarkedSSet.isEquivalence_of_mem_marked`, `MarkedSSet.mem_marked_of_compStruct`,
`MarkedSSet.map_mem_marked_of_kanComplex`, `MarkedSSet.markedAnodyneExtensions_eq_llp_rlp`.

**5.2.8.** Prove (Nguyen, Lemma 4.35, Lemma 4.41, Lemma 4.42, Def. 4.43, Rem. 4.44): (a) for a Kan complex `K`,
`K^♭ → K^♯` is marked left and marked right anodyne; (b) the underlying map of a marked left anodyne extension is
left anodyne; (c) for a left anodyne `K → L`, `K^♯ → L^♯` is marked left anodyne and cellular (§5.2.3). Dually on
the right. The route: (a) is a pushout of a coproduct of copies of `J^♭ → J^♯` (every edge of a Kan complex extends
to `J`, the inclusion `Δ[1] → J` being anodyne); (b) lifts against `X^♯ → S^♯` for `X → S` a left fibration, by
§5.2.6 (c); (c) `(−)^♯` preserves colimits and products and left anodyne maps are generated by `Δ[1] × ∂Δ[n] ∪ {0}
× Δ[n] → Δ[1] × Δ[n]` (Nguyen, Lemma 4.3; Part InfinityCategoryFoundations §5.4, tag 00TE).

*Needs:* §5.2.3, §5.2.4, §5.2.6; Tau Ceti `SSet.coherentIso`; Part InfinityCategoryFoundations §5.4 (tag 00TE);
ModelCategoryTheory, Part KanQuillen §1.2.1.

### 5.3 The cocartesian and cartesian model structures

**5.3.1.** Construct, for every marked simplicial set `B⁺ = (B, E_B)`, the cocartesian model structure
`M : HomotopicalAlgebra.ModelCategory (sSet⁺/B⁺)` (Nguyen, Thm 4.29, Def. 4.30; Cisinski–Nguyen, Thm 1.11), and prove:
(a) its cofibrations are the morphisms whose underlying map of simplicial sets is a monomorphism; (b) its fibrant
objects are the marked left fibrations `X⁺ → B⁺`; (c) a morphism between fibrant objects is a fibration if and only if
it is a marked left fibration; (d) a morphism `f : X → Y` is a weak equivalence if and only if for every fibrant `W`
the map `[Y, W] → [X, W]` of `(Δ[1])^♯ × −`-homotopy classes over `B⁺` is bijective; (e) the model structure is the
unique one satisfying (a) and (b), it is combinatorial and left proper, and every object is cofibrant. Dually
construct the cartesian model structure, with marked right fibrations. The weak equivalences are called cocartesian
(cartesian) equivalences over `B⁺`. The route: ModelCategoryTheory, Part CylinderModelStructures §3.1.1 (the slice
form of §2.2.1) applied to the left (right) homotopical structure of §5.2.1–§5.2.2. That Part's §1.1.5 and §1.2.4 put
the cylinder `(Δ[1])^♯ × −` and the marked left (right) anodyne extensions on the slice `sSet⁺/B⁺`; its §2.2.1,
applied to the resulting homotopical structure on the slice, gives (a), (b), (c), (d) and the uniqueness clause of
(e); its §2.2.2 gives that the structure is combinatorial and left proper and that every object is cofibrant.

*Needs:* §5.1.3, §5.1.6, §5.2.1, §5.2.2; ModelCategoryTheory, Part CylinderModelStructures §1.1.5, §1.2.4, §2.2.1,
§2.2.2, §3.1.1.

**5.3.2.** Prove that for a simplicial set `S` the fibrant objects of the cocartesian model structure on
`sSet⁺/S^♯` are exactly the objects `X^♮ → S^♯` for `X → S` a cocartesian fibration, and that a morphism `X^♮ →
Y^♮` between them is a fibration if and only if its underlying map `X → Y` is an inner fibration with the lifting
property (2) of §5.2.5 for cocartesian edges (HTT, Prop. 3.1.3.7, p. 157; Prop. 3.1.4.1, p. 160; Warning 3.1.3.8,
Rem. 3.1.3.9, p. 160; all in dual form). Dually for the cartesian model structure and cartesian fibrations.
Immediate from §5.3.1 and §5.2.6. The suggested Lean forms `exists_coCartesianModelCategory` and
`exists_cartesianModelCategory` state the existence over `S^♯` with clause (a) of §5.3.1 and this description of
the fibrant objects; `exists_cartesianModelCategory_of_marked` states the cartesian structure over an arbitrary
`B⁺` with clauses (a) and (b) of §5.3.1, its fibrant objects read through §5.2.7 (b).

*Needs:* §5.3.1, §5.2.5, §5.2.6.

**5.3.3.** Prove that `(−)ᵒᵖ : sSet⁺/B⁺ ≌ sSet⁺/(B⁺)ᵒᵖ` carries the cocartesian model structure to the cartesian
one: cofibrations, fibrations and weak equivalences correspond (HTT, Rem. 3.1.3.9, p. 160).

*Needs:* §5.3.1, §5.1.5, §5.2.2.

**5.3.4.** Prove: (a) every marked left anodyne extension over `B⁺` is a trivial cofibration of the cocartesian
model structure; (b) a cofibration with fibrant codomain is a weak equivalence if and only if it is marked left
anodyne; (c) a marked left fibration with fibrant codomain is a weak equivalence if and only if it is a trivial
fibration; (d) a trivial cofibration between fibrant objects is a left deformation retract with respect to
`(Δ[1])^♯ × −` over `B⁺` (HTT, Rem. 3.1.3.4, p. 155; Nguyen, Prop. 2.23, Prop. 2.29, Lemma 2.31). These are
ModelCategoryTheory, Part CylinderModelStructures §2.1.2–§2.1.4 and §1.3.4 for the present instance.

*Needs:* §5.3.1; ModelCategoryTheory, Part CylinderModelStructures §1.3.4, §2.1.2–§2.1.4.

### 5.4 Mapping spaces, equivalences and enrichment

**5.4.1.** Prove that for `X ∈ sSet⁺/S^♯` and a cocartesian fibration `Z → S`: (a) `Map^♭_S(X, Z^♮)` is an
∞-category, namely the full subcategory of `Fun_{/S}(U X, Z)` spanned by the maps carrying marked edges to
cocartesian edges; (b) `Map^♯_S(X, Z^♮)` is its core, in particular a Kan complex; (c) for a cofibration `X → Y`
the restriction `Map^♯_S(Y, Z^♮) → Map^♯_S(X, Z^♮)` is a Kan fibration, and `Map^♭_S(Y, Z^♮) → Map^♭_S(X, Z^♮)` is
an isofibration, a trivial Kan fibration when `X → Y` is marked left anodyne; (d) `π₀ Map^♯_S(X, Z^♮)` is the set
of `(Δ[1])^♯ × −`-homotopy classes `[X, Z^♮]` (HTT, Rem. 3.1.3.1, p. 154; Rem. 3.1.3.4, p. 155; Lemma 3.1.3.6, p.
157). The route: lifting problems for the restriction maps against `A → B` translate into lifting problems for `Z^♮
→ S^♯` against pushout-products with `A^♯ → B^♯` or `A^♭ → B^♭`, solved by §5.2.4, §5.2.8 (c) and §5.2.7; for (b),
an edge of `Map^♭_S` is an isomorphism if and only if it is pointwise an isomorphism in the fibers of `Z`, that is
pointwise marked.

*Needs:* §4.1.2, §4.1.6, §5.1.4, §5.2.4, §5.2.7, §5.2.8; Part InfinityCategoryFoundations §5.2 (tag 01GS),
§7.2 (tag 023A).

**5.4.2.** Prove that for a morphism `f : X → Y` of `sSet⁺/S^♯` the following are equivalent (HTT, Prop. 3.1.3.3,
p. 155, with Lemma 3.1.3.2, p. 154): (1) `f` is a cocartesian equivalence (§5.3.1 (d)); (2) for every cocartesian
fibration `Z → S`, `Map^♯_S(Y, Z^♮) → Map^♯_S(X, Z^♮)` is a homotopy equivalence of Kan complexes; (3) for every
cocartesian fibration `Z → S`, `Map^♭_S(Y, Z^♮) → Map^♭_S(X, Z^♮)` is an equivalence of ∞-categories. The route:
(2) ⇒ (1) by §5.4.1 (d). (1) ⇒ (2): for a simplicial set `K`, `K^♯ × −` preserves colimits (§5.1.4), cofibrations
and marked left anodyne extensions (§5.2.4), hence is left Quillen (Part CylinderModelStructures §2.2.4) and
preserves weak equivalences (Ken Brown, all objects being cofibrant), so `[K, Map^♯_S(Y, Z^♮)] → [K, Map^♯_S(X, Z^♮)]`
is bijective for all `K`. (2) ⇔ (3): apply (2) to the cocartesian fibrations `Fun(K, Z) ×_{Fun(K, S)} S → S`
(§1.4.4), whose marked mapping ∞-categories are `Fun(K, Map^♭_S(−, Z^♮))`, and use Part
InfinityCategoryFoundations §7.9 (tag 032X): a functor `F` of ∞-categories is an equivalence if and only if `Fun(K,
F)^≃` is a homotopy equivalence for every simplicial set `K`.

*Needs:* §1.4.4, §5.1.4, §5.2.4, §5.3.1, §5.4.1; Part InfinityCategoryFoundations §7.9 (tag 032X);
ModelCategoryTheory, Part ModelCategories §1.1.1, Part CylinderModelStructures §2.2.4.

**5.4.3.** Prove that for cocartesian fibrations `X → S`, `Y → S` and a morphism `F : X → Y` over `S` carrying
cocartesian edges to cocartesian edges, the following are equivalent (HTT, Prop. 3.1.3.5, p. 156; Kerodon, Prop.
5.1.7.15, tag 028B): (1) `F : X^♮ → Y^♮` is a cocartesian equivalence over `S^♯`; (2) `F` admits a homotopy inverse
over `S` with respect to `(Δ[1])^♯ × −`, with marked-edge-preserving homotopies; (3) `F` is an equivalence of inner
fibrations over `S`; (4) for every vertex `s` of `S` the map of fibers `X_s → Y_s` is an equivalence of
∞-categories. The route: (1) ⇔ (2) is the general fact that weak equivalences between fibrant–cofibrant objects are
homotopy equivalences for the cylinder `(Δ[1])^♯ × X^♮`, a cylinder object by §5.3.4 (a); (2) ⇔ (3) because an edge
of `Fun_{/S}(X, X)` between cocartesian-edge-preserving maps is an isomorphism if and only if it is pointwise
marked (§5.4.1 (b)); (3) ⇔ (4) is §2.3.10.

*Needs:* §2.3.1, §2.3.4, §2.3.10, §5.3.2, §5.3.4, §5.4.1.

**5.4.4.** Prove that for simplicial sets `S`, `T`, cofibrations `f` of `sSet⁺/S^♯` and `g` of `sSet⁺/T^♯`, the
pushout-product of `f` and `g` is a cofibration of `sSet⁺/(S × T)^♯`, trivial if `f` or `g` is a cocartesian
equivalence; in particular `− × Z : sSet⁺/S^♯ ⥤ sSet⁺/(S × T)^♯` preserves cocartesian equivalences for every `Z`
over `T^♯` (HTT, Prop. 3.1.4.2, Cor. 3.1.4.3, p. 161). The route: reduce by §5.2.4 and fibrant replacement by
marked left anodyne maps to a weak equivalence between fibrant objects, which has a homotopy inverse (§5.4.3)
preserved by `− × Z`; then use left properness.

*Needs:* §5.2.4, §5.3.1, §5.4.3.

**5.4.5.** Prove that the cocartesian model structure on `sSet⁺/S^♯`, with mapping spaces `Map^♯_S` and tensoring
`(K, X) ↦ K^♯ × X`, is a simplicial model category, that is a `SSet`-model category for the Kan–Quillen structure
in the sense of ModelCategoryTheory, Part MonoidalModelCategories §3.1.1 (HTT, Cor. 3.1.4.4, p. 162). The route: by
§5.4.4 it remains to see that `K^♯ → L^♯` is a cocartesian equivalence over `Δ[0]` for a weak homotopy equivalence
`K → L`, which by §5.4.2 is the statement that `Fun(L, Z^≃) → Fun(K, Z^≃)` is a homotopy equivalence for every
∞-category `Z`.

*Needs:* §5.4.2, §5.4.4; ModelCategoryTheory, Part KanQuillen §1.2.1, Part MonoidalModelCategories §3.1.1, §5.1.1.

### 5.5 The base `Δ[0]` and the Joyal model structure

**5.5.1.** Prove that for a Kan complex `S` the cocartesian and the cartesian model structures on `sSet⁺/S^♯`
coincide, and that `X ↦ Xᵒᵖ` is an equivalence of model categories `sSet⁺ ≌ sSet⁺` for `S = Δ[0]` (HTT, Rem.
3.1.4.6, p. 162). The route: both have the same cofibrations and, by §1.3.8 and §1.1.3, the same
fibrant objects; apply the uniqueness clause §5.3.1 (e).

*Needs:* §1.1.3, §1.3.8, §5.3.1, §5.3.2.

**5.5.2.** Prove (HTT, Thm 3.1.5.1 (A0), p. 163; Prop. 3.1.5.3, p. 165, for `S = Δ[0]`): (a) the adjunction `(−)^♭
: SSet ⇄ sSet⁺ : U` is a Quillen adjunction from the Joyal model structure to the cocartesian model structure on
`sSet⁺ = sSet⁺/Δ[0]`; (b) it is a Quillen equivalence; (c) for an ∞-category `C` the map `C^♭ → C^♮` is marked left
anodyne, so the derived unit and counit are represented by `X → C` and `C^♭ → C^♮` for a categorical fibrant
replacement; (d) a morphism `X → Y` of simplicial sets is a categorical equivalence if and only if `X^♭ → Y^♭` is a
cocartesian equivalence, and a functor `C → D` of ∞-categories is an equivalence if and only if `C^♮ → D^♮` is. The
route: for (a), `(−)^♭` preserves monomorphisms, and for a monic categorical equivalence `X → Y` and an ∞-category
`Z` the map `Fun(Y, Z) → Fun(X, Z) = Map^♭(X^♭, Z^♮)` is a trivial Kan fibration (Part InfinityCategoryFoundations
§7.7, tag 01G6); (c) is a pushout of `K^♭ → K^♯` for `K = C^≃` (§5.2.8 (a)); (b), (d) follow from (c) and §5.4.3
with `S = Δ[0]`.

*Needs:* §5.2.3, §5.2.8, §5.3.2, §5.3.4, §5.4.1, §5.4.2, §5.4.3; Part InfinityCategoryFoundations §7.6.1, §7.7 (tag
01G6); ModelCategoryTheory, Part ModelCategories §2.1.1, §2.2.1.

**5.5.3.** Prove that the cocartesian model structure on `sSet⁺/S^♯`, with mapping objects `Map^♭_S` and tensoring
`(K, X) ↦ K^♭ × X`, is an `SSet`-enriched model category for the Joyal model structure, and that `K ↦ K^♭ × X` does
not carry weak homotopy equivalences to cocartesian equivalences in general (HTT, Rem. 3.1.4.5, p. 162). The route:
§5.4.4 and §5.5.2 (a); for the last clause take `X = Δ[0]` and `Δ[1] → Δ[0]`.

*Needs:* §5.4.4, §5.5.2; Part InfinityCategoryFoundations §7.7.2; ModelCategoryTheory, Part MonoidalModelCategories
§3.1.1.

### Examples

- `{0}^♯ → (Δ[1])^♯` is marked left anodyne and not marked right anodyne: it is itself a marked right fibration
  (`{0} ⊆ Δ[1]` is a right fibration) and has no retraction. Dually `{1}^♯ → (Δ[1])^♯`, which is the library
  generator `MarkedSSet.lastEdgeHornι 0`, is marked right anodyne and not marked left anodyne. This pins the
  handedness of §5.2.2 and of §5.2.7.
- For an ∞-category `C`, `C^♮ → Δ[0]` is fibrant in both model structures, while `C^♭` is fibrant only if every
  isomorphism of `C` is degenerate and `C^♯` only if `C` is a Kan complex (§5.2.6 (b);
  `MarkedSSet.rlp_markedAnodyneExtensions_toUnit_sharp_obj` for the Kan case).
- For a left fibration `X → S`, `X^♮ = X^♯` (§5.1.7); the identity `S → S` gives the fibrant object `S^♯`.

### Dependencies

The layer uses Tau Ceti's marked simplicial sets (`SimplicialSet/Marked/`: `TauCeti.MarkedSSet`, its limits, colimits
and cartesian monoidal structure, `MarkedSSet.markedAnodyneExtensions`, `MarkedSSet.mapFlat`, `MarkedSSet.mapSharp`),
`SSet.coherentIso`, `SSet.ihomOver` and `SSet.Edge.opEquiv`, and Mathlib's small object argument, local
presentability, opposite simplicial sets and `HomotopicalAlgebra.ModelCategory`. From ModelCategoryTheory it uses
Part AccessibleLimits §7.1.4, Part WeakFactorizationSystems §2.1.1, §2.1.2, Part ModelCategories §1.1.1, §2.1.1,
§2.2.1, Part CylinderModelStructures §1.1.1, §1.1.4, §1.1.5, §1.2.1, §1.2.3, §1.2.4, §1.3.4, §2.1.2–§2.1.4, §2.2.1,
§2.2.2, §2.2.4, §3.1.1, Part KanQuillen §1.2.1 and Part MonoidalModelCategories §3.1.1, §5.1.1. From Part
InfinityCategoryFoundations it uses inner anodyne maps and exponentiation for inner fibrations (§5.2), left and
right anodyne maps (§5.4), the relative pointwise criterion (§7.2), the Joyal model structure (§7.6.1), function
complexes and the pushout-product property (§7.7, §7.7.2) and `hQCat` (§7.9). From this Part it uses §1.1, §1.2,
§1.3, §1.4, §2.3 and §4.1.

## Layer 6: Exponentiability, base change and extension

This layer collects what follows from the classification over `N(C)` and from the marked model structures about base
change, exponentials and extension of cocartesian fibrations: cocartesian fibrations of ∞-categories are exponentiable
and relative exponentials `Fun(C/B, D) → Fun(C/B, E)` of cartesian fibrations are cartesian fibrations (§6.1); base
change of the cocartesian model structures, including the Quillen equivalence induced by a categorical equivalence of
bases (§6.2); the extension of cocartesian fibrations along categorical equivalences, and the facts that cocartesian
fibrations over arbitrary simplicial sets are isofibrations and are exponentiable (§6.3); and the comparison with the
sliced Joyal structure and with the covariant structure over a base (§6.4). Notation is that of Layers 4 and 5.

### 6.1 Exponentiability and relative exponentials

**6.1.1.** Prove the base change property of homotopy colimits (Kerodon, Lemma 5.3.6.3, tag 025A; Ex. 5.3.6.4, tag
039E). Let `F : C ⥤ SSet` be a diagram and `f : A → B`, `g : B → N(C)` morphisms of simplicial sets, and
`θ_f : A ×_{N(C)} holim→(F) → B ×_{N(C)} holim→(F)` the induced map. If `f` is right anodyne then `θ_f` is right anodyne,
and if `f` is inner anodyne then `θ_f` is inner anodyne. In particular, if `C` has a final object `C`, the
inclusion of the fiber `F(C) ⊆ holim→(F)` is right anodyne. The route (Kerodon's): by saturation reduce to `f` a
horn inclusion `Λ[n, i] ⊆ Δ[n]`, `0 < i ≤ n`, and `C = [n]`; by the iterated pushout of §4.2.4 the map `θ_f` is a
composite of pushouts of the maps `(Λ[n, i] ∩ Δ[n]_{≥ j}) × F(j) ∪ Δ[n]_{≥ j+1} × F(j) ⊆ Δ[n]_{≥ j} × F(j)`, which
are pushout-products of right (inner) anodyne maps with monomorphisms (Part InfinityCategoryFoundations §5.4, tag
0153; §5.2, tag 00J8).

*Needs:* §4.2.1, §4.2.4; Part InfinityCategoryFoundations §5.2 (tag 00J8), §5.4 (tag 0153), §11.3 (tag 02J5).

**6.1.2.** Prove that scaffolds are stable under arbitrary base change (Kerodon, Lemma 5.3.6.5, tag 037X). Let `λ :
holim→(F) → E` be a scaffold of a cocartesian fibration `U : E → N(C)`. Then for every morphism of simplicial sets
`S → N(C)` the map `S ×_{N(C)} holim→(F) → S ×_{N(C)} E` is a categorical equivalence. The route: detection on
simplices of `S` (Part InfinityCategoryFoundations §13.3, tag 023D) reduces to `S = Δ[n]`, where the pullback of
`λ` is a scaffold over `[n]` (§4.3.1) and §4.3.9 applies.

*Needs:* §4.3.1, §4.3.9; Part InfinityCategoryFoundations §13.3 (tag 023D).

**6.1.3.** Prove base change along inner anodyne maps (Kerodon, Lemma 5.3.6.6, tag 02RK). Consider a pullback square
of simplicial sets with `F : E′ → E` over `F̄ : C′ → C` and vertical maps `U′`, `U`, where `F̄` is inner anodyne and
`U` is a cartesian fibration or a cocartesian fibration. Then `F` is a categorical equivalence. The route (Kerodon's):
the class of monomorphisms `F̄` with this property for all `U` is saturated (Part InfinityCategoryFoundations §13.3,
tag 01HH, and left properness of the Joyal model structure, Part InfinityCategoryFoundations §7.6, tag 01HE), so it
suffices to treat `Λ[n, i] ⊆ Δ[n] = C`, `0 < i < n`; choose a scaffold `λ : holim→(G) → E` (§4.3.2); its pullbacks to
`Λ[n, i]` and `Δ[n]` are categorical equivalences (§6.1.2) and the map of pullbacks of `holim→(G)` is inner anodyne
(§6.1.1).

*Needs:* §4.3.2, §6.1.1, §6.1.2; Part InfinityCategoryFoundations §7.3 (tag 01E8), §7.6 (tags 01EJ, 01HE), §13.3 (tag
01HH).

**6.1.4.** Prove that cartesian and cocartesian fibrations of ∞-categories are exponentiable (Kerodon, Prop.
5.3.6.1, tag 025H). Let `U : E → C` be a functor of ∞-categories which is a cartesian fibration or a cocartesian
fibration. Then `U` is exponentiable (Part InfinityCategoryFoundations §8.3, tag 02TX): for every categorical
equivalence `F̄ : C″ → C′` of simplicial sets over `C`, the induced map `C″ ×_C E → C′ ×_C E` is a categorical
equivalence. The route (Kerodon's): factor `C′ → C` as an inner anodyne map followed by an inner fibration, and
likewise for `C″`, to reduce by §6.1.3 and two out of three to the case where `C′`, `C″` are ∞-categories and `C′ →
C`, `C″ → C′` are functors; there the pullbacks of `U` are isofibrations (§1.3.5) and pullback of an equivalence of
∞-categories along an isofibration is an equivalence (Part InfinityCategoryFoundations §8.2, tag 01HJ). The
statement over an arbitrary simplicial set `C` (Kerodon, Rem. 5.3.6.2, tag 025J) is §6.3.4.

*Needs:* §1.3.5, §6.1.3; Part InfinityCategoryFoundations §5.2 (tag 01BP), §8.2 (tag 01HJ), §8.3 (tag 02TX).

**6.1.5.** Prove that relative exponentials of cartesian fibrations are cartesian fibrations (Kerodon, Prop.
5.3.6.7, tag 0470; Lemma 5.3.6.12, tag 02UA; Lemma 5.3.6.13, tag 02UF; HTT, Cor. 3.2.2.12, p. 185). Let `U : C → B`
be a cocartesian fibration of simplicial sets and `V : D → E` a cartesian fibration of simplicial sets, and let `V′
: Fun(C/B, D) → Fun(C/B, E)` be postcomposition with `V` on relative exponentials (Part InfinityCategoryFoundations
§8.3, tag 046N). Then `V′` is a cartesian fibration, and an edge of `Fun(C/B, D)`, given by an edge `ē` of `B` and
a map `f : Δ[1] ×_B C → D`, is `V′`-cartesian if and only if `f` carries the cocartesian morphisms of `Δ[1] ×_B C →
Δ[1]` to `V`-cartesian edges of `D`. The route (Kerodon's): every lifting problem for `V′` against `A ⊆ Δ[n]` lies
over a simplex `Δ[n] → B` and a map `g : Δ[n] ×_B C → E`, and is a lifting problem for the pullbacks of `U` to
`Δ[n]` and of `V` along `g`; so one may assume `B = Δ[n]` and `E` an ∞-category, where `V` is an isofibration
(§1.3.5, §1.3.3). Then `U` is exponentiable (§6.1.4), so `V′` is an isofibration (Part InfinityCategoryFoundations
§8.3, tag 046Q). Edges satisfying the condition are `V′`-cartesian (tag 02UA: solve the horn problems using §1.4.2
and the mapping cylinder description of `Δ[1] ×_B C`, §3.2.15), and they exist with prescribed target and image (tag
02UF, using §1.4.2 and Part InfinityCategoryFoundations §7.7, tag 01G3); the converse by uniqueness of cartesian
lifts (§1.2.9) and §1.2.5.

*Needs:* §1.2.5, §1.2.9, §1.3.3, §1.3.5, §1.4.2, §3.2.15, §6.1.4; Part InfinityCategoryFoundations §7.7 (tag 01G3),
§8.3 (tags 046N, 046Q, 02TP).

**6.1.6.** Prove that `Fun(C/B, D) → B` is a cartesian fibration (Kerodon, Cor. 5.3.6.9, tag 0472). Let `U : C → B`
be a cocartesian fibration of simplicial sets and `D` an ∞-category. Then the projection `π : Fun(C/B, D) → B` is a
cartesian fibration, and an edge `(ē, f)` is `π`-cartesian if and only if `f : Δ[1] ×_B C → D` carries the
cocartesian morphisms of `Δ[1] ×_B C → Δ[1]` to isomorphisms of `D`. The route: §6.1.5 with `E = Δ[0]`, where
`Fun(C/B, Δ[0]) = B`, and §1.1.3.

*Needs:* §1.1.3, §6.1.5.

**6.1.7.** Prove the description of contravariant transport for relative exponentials (Kerodon, Prop. 5.3.6.10, tag
0473). Let `U : C → B` be a cocartesian fibration, `f : b → b′` an edge of `B` and `f_! : C_b → C_{b′}` a functor
given by covariant transport along `f`. For every ∞-category `D`, precomposition with `f_!`, viewed as a functor
`Fun(C_{b′}, D) → Fun(C_b, D)` between the fibers of `π : Fun(C/B, D) → B`, is given by contravariant transport
along `f`. The route (Kerodon's): pull back to `B = Δ[1]`, use the retraction `Δ[1] ×_B C → C_{b′}` of §3.2.16 to
produce the witness, and §6.1.6 to see that its edges are cartesian.

*Needs:* §3.1.8, §3.2.16, §6.1.6.

**6.1.8.** Prove the formula for the transport representation of a relative exponential (Kerodon, Cor. 5.3.6.11,
tag 0474). Let `U : C → B` be a cocartesian fibration and `D` an ∞-category. The contravariant homotopy transport
representation `(hB)ᵒᵖ → hQCat` of `Fun(C/B, D) → B` (§3.3.6) is the composite of the opposite of
`hTr_{C/B} : hB → hQCat` with `Fun(−, D) : hQCatᵒᵖ → hQCat`. The route: §6.1.7.

*Needs:* §3.3.2, §3.3.6, §6.1.6, §6.1.7.

### 6.2 Base change

**6.2.1.** Prove that for a morphism `f : A⁺ → B⁺` of marked simplicial sets the adjunction `f_! : sSet⁺/A⁺ ⇄
sSet⁺/B⁺ : f^*` (composition with `f`, pullback along `f`) is a Quillen adjunction for the cocartesian model
structures and for the cartesian model structures; `f_!` preserves and reflects cofibrations and preserves marked
anodyne extensions (HTT, §3.1.5 and Prop. 3.3.1.1, p. 204, for the adjunction; Cisinski–Nguyen, Thm 1.14). For `f :
S → T` a map of simplicial sets, `f^*` sends the fibrant object `Y^♮ → T^♯` to the fibrant object `(S ×_T Y)^♮ →
S^♯`, so that the right derived functors satisfy `R(g ∘ f)^* ≅ R f^* ∘ R g^*`. The route: `f_!` preserves colimits,
cofibrations and marked left anodyne extensions; ModelCategoryTheory, Part CylinderModelStructures §2.2.4.

*Needs:* §5.3.1, §5.3.2, §5.1.7; ModelCategoryTheory, Part CylinderModelStructures §2.2.4, Part ModelCategories
§2.1.1, §2.1.3.

**6.2.2.** Prove that in a pullback square of marked simplicial sets with `p : X⁺ → L⁺` a marked left fibration and
`i : K⁺ → L⁺` a cellular marked right anodyne extension, the base change `K⁺ ×_{L⁺} X⁺ → X⁺` is marked right
anodyne; dually with left and right exchanged (Nguyen, Thm 4.45; Cisinski–Nguyen, Lemma 1.13). The route: the class
of `i` over `L⁺` with this property is saturated (pullback preserves colimits, §5.1.4) and has the right
cancellation property, so it suffices to treat `{1} × L⁺ → (Δ[1])^♯ × L⁺`, a right deformation retract whose base
change along `p` is a monomorphism, and apply ModelCategoryTheory, Part CylinderModelStructures §1.3.4, §3.3.2.

*Needs:* §5.2.8, §5.1.4; ModelCategoryTheory, Part CylinderModelStructures §1.3.4, §3.2.2, §3.3.2.

**6.2.3.** Prove that every cocartesian fibration of simplicial sets is proper and every cartesian fibration is
smooth, in Nguyen's terminology (HTT calls the first property smooth): the pullback of a right anodyne map along a
cocartesian fibration is right anodyne, and the pullback of a left anodyne map along a cartesian fibration is left
anodyne (Nguyen, Cor. 4.46; HTT, Prop. 4.1.2.15, p. 234; Kerodon, Cor. 7.2.3.11, tag 02P7). The route: §6.2.2 for
`K^♯ → L^♯` (§5.2.8 (c)) and `X^♮ → L^♯`, then §5.2.8 (b).

*Needs:* §6.2.2, §5.2.8, §5.2.6.

**6.2.4.** Prove that in a pullback square of marked simplicial sets with `q : Y⁺ → B⁺` a marked right fibration
whose underlying map is a right fibration and `i : A⁺ → B⁺` marked left anodyne, the base change `A⁺ ×_{B⁺} Y⁺ → Y⁺`
of `i` is marked left anodyne; dually with left and right exchanged (Nguyen C, Prop. 2.12). The route (Nguyen
C): the class of `i` with this property for all such `q` is saturated, pullback along `q` preserving colimits
(§5.1.4), so it suffices to treat the generators of §5.2.3. For (B1), (B2) it is §6.2.2. For (A2), `Y` is a Kan
complex, `Y⁺ = Y^♯`, and the base change is a pushout of `Y^♭ → Y^♯` (§5.2.8 (a)). For (A1), `Y` is an ∞-category
over `Δ[n]` and the marked edges of `Y⁺` and of its restriction `X⁺` over `Λ[n, k]` are the edges of the fibers,
which are Kan complexes; so `Y⁺ = Y^♮` is fibrant over `Δ[0]` and `X^♭ → X⁺`, `Y^♭ → Y⁺` are pushouts of maps `K^♭
→ K^♯` with `K` a Kan complex, hence marked left anodyne; the underlying map `X → Y` is a monomorphism and a
categorical equivalence by §6.1.3, so `X^♭ → Y^♭` is a trivial cofibration over `Δ[0]` (§5.5.2 (a)); by two out of
three `X⁺ → Y⁺` is a trivial cofibration over `Δ[0]` with fibrant codomain, hence marked left anodyne by §5.3.4
(b).

*Needs:* §1.3.9, §5.1.4, §5.2.3, §5.2.5, §5.2.8, §5.3.4, §5.5.1, §5.5.2, §6.1.3, §6.2.2; Part
InfinityCategoryFoundations §7.2 (tag 01NV).

**6.2.5.** Prove that for a monomorphism `i : A⁺ → B⁺` of marked simplicial sets the right adjoint `i_* : sSet⁺/A⁺
⥤ sSet⁺/B⁺` of `i^*` preserves trivial fibrations, that the counit `i^* i_* ⇒ 𝟭` is an isomorphism, and that for an
infinite regular cardinal `κ`, if all pullbacks of `X → A` along simplices `Δ[n] → A` are `κ`-small simplicial sets
then the same holds for `i_* X → B` (Cisinski–Nguyen, Lemma 2.3). The route: `i^*` preserves monomorphisms; `i_!`
is fully faithful because `i` is a monomorphism, hence so is `i_*`; an `n`-simplex of `i_* X` over `σ : Δ[n] → B`
is a map `Δ[n] ×_B A → X` over `A`, and `Δ[n] ×_B A` has finitely many nondegenerate simplices.

*Needs:* §5.1.4, §5.1.6.

**6.2.6.** Prove the extension of equivalences (Cisinski–Nguyen, Thm 2.4): let `i : K → L` be a monomorphism of
simplicial sets, `Y₁ → L` a cocartesian fibration with restriction `Y₀ = K ×_L Y₁`, `X₀ → K` a cocartesian
fibration and `w₀ : X₀^♮ → Y₀^♮` a cocartesian equivalence over `K^♯`. Then there are a cocartesian fibration `X₁ →
L`, a cocartesian equivalence `w₁ : X₁^♮ → Y₁^♮` over `L^♯` and an isomorphism `X₀ ≅ K ×_L X₁` over `K` identifying
`w₀` with the restriction of `w₁`. If the pullbacks of `X₀` and `Y₁` to simplices are `κ`-small, for an infinite
regular cardinal `κ`, so are those of `X₁`. The route (Cisinski–Nguyen): put `X₁ = Y₁ ×_{i_* Y₀} i_* X₀`, which
restricts to `X₀` by §6.2.5; factor `w₀` as a marked left anodyne map followed by a trivial fibration (a trivial
cofibration with fibrant codomain is marked left anodyne, §5.3.4) and treat the two cases separately. The trivial
fibration case is §6.2.5. In the anodyne case `w₀` is a left deformation retract (§5.3.4 (d)), and the deformation
extends to `Y₁` by lifting against the pushout-product of `{0}^♯ → (Δ[1])^♯` with a monomorphism (§5.2.4),
exhibiting `X₁` as a left deformation retract of `Y₁`; so `w₁` is marked left anodyne and `X₁⁺ → L^♯` is a retract
of a marked left fibration.

*Needs:* §5.2.4, §5.3.2, §5.3.4, §6.2.5.

**6.2.7.** Prove that for an inner anodyne map `i : A → B` of simplicial sets: (a) `i_! ⊣ i^*` is a Quillen
equivalence of cocartesian model structures over `A^♯` and `B^♯`; (b) for every cocartesian fibration `Y → B` the
map `(A ×_B Y)^♮ → Y^♮` is marked left anodyne. Dually for the cartesian model structures, cartesian fibrations and
marked right anodyne maps (Nguyen C, Thm 3.2, Cor. 3.3). The route (Nguyen C). The functor `R i^*` is conservative:
`i` is bijective on vertices and weak equivalences between fibrant objects are detected on fibers (§5.4.3). For the
derived unit let `X → A` be a cocartesian fibration and `j : X^♮ → Y^♮` a marked left anodyne map over `i` with
`Y → B` a cocartesian fibration; it must be shown that `X_a → Y_{i(a)}` is an equivalence of ∞-categories for every
vertex `a`. Factor `{i(a)} → B` as a right anodyne map `{i(a)} → E` followed by a right fibration `E → B`, and put
`F = A ×_B E`. The map `{a} → F` is right anodyne: it is the derived unit, at the object `{a} → A`, of the Quillen
equivalence `i_! ⊣ i^*` of contravariant model structures, and a monomorphism into a right fibration over `A` which
is a contravariant equivalence is right anodyne (Part InfinityCategoryFoundations §9.1.4, §9.5.4). Let `X_F = F ×_A X`
and `Y_E = E ×_B Y`, with the markings pulled back from `X^♮` and `Y^♮`. The map `X_F → Y_E` is the base change of
`j` along `Y_E → Y^♮`, a marked right fibration whose underlying map is a right fibration (§5.2.6 (c)), so it is
marked left anodyne by §6.2.4. The inclusions `X_a → X_F` and `Y_{i(a)} → Y_E` are base changes of the cellular
marked right anodyne maps `{a}^♯ → F^♯`, `{i(a)}^♯ → E^♯` (§5.2.8 (c)) along marked left fibrations, so they are
marked right anodyne by §6.2.2. All four maps are weak equivalences of the model structure over `Δ[0]` (§5.5.1), so
`X_a^♮ → Y_{i(a)}^♮` is one, and `X_a → Y_{i(a)}` is an equivalence by §5.5.2 (d). This proves (a). For (b), the
map is the derived counit of the Quillen equivalence at the fibrant object `Y^♮`, hence a cofibration and a weak
equivalence with fibrant codomain, hence marked left anodyne (§5.3.4 (b)).

*Needs:* §5.2.6, §5.2.8, §5.3.4, §5.4.3, §5.5.1, §5.5.2, §6.2.1, §6.2.2, §6.2.4; Part InfinityCategoryFoundations §5.4
(tag 0150), §9.1.4, §9.5.4; ModelCategoryTheory, Part ModelCategories §2.2.1.

**6.2.8.** Prove that for a categorical equivalence `f : S → T` of simplicial sets the Quillen adjunction `f_! ⊣
f^*` is a Quillen equivalence of cocartesian model structures, and of cartesian model structures (HTT, Prop.
3.3.1.1, p. 204; Cisinski–Nguyen, Thm 1.14; Nguyen C, Cor. 3.4). The route (Nguyen C): the class `W` of maps `f`
with this property has the two-out-of-three property and contains the inner anodyne maps (§6.2.7); by the
characterization of categorical equivalences as the smallest class with two out of three containing the inner
anodyne maps and the trivial Kan fibrations (Part InfinityCategoryFoundations §7.6.5; Cisinski, Prop. 3.6.2) it
remains to show that `W` contains every trivial Kan fibration `p : A → B`. First, if `h : J × A → B` is a map with
restrictions `u`, `v` to the two vertices of `J`, then `R u^* ≅ R v^*`: for a cocartesian fibration `Y → B`, the
composite `h^* Y → J × A → A` is a cocartesian fibration whose cocartesian edges are those of `h^* Y → J × A`
(§1.3.11, the projection being a left fibration), and the inclusions of `u^* Y` and `v^* Y` into `h^* Y` preserve
cocartesian edges and are equivalences on the fibers over `A`, a fiber of `h^* Y` being an isofibration over `J`
(§1.3.8; Part InfinityCategoryFoundations §8.2, tag 01HJ); so they are cocartesian equivalences over `A^♯` by
§5.4.3, naturally in `Y`. Second, `p` has a section `s`, and there is `h : J × A → A` over `B` from `id_A` to `s ∘
p`, by lifting against `∂J × A ⊆ J × A`. Hence `R s^* ∘ R p^* ≅ id` and `R p^* ∘ R s^* ≅ R(s ∘ p)^* ≅ id`, so `R
p^*` is an equivalence of categories.

*Needs:* §1.3.3, §1.3.8, §1.3.11, §5.4.3, §6.2.1, §6.2.7; Tau Ceti `SSet.coherentIso`; Part
InfinityCategoryFoundations §7.6.5, §8.2 (tag 01HJ); ModelCategoryTheory, Part ModelCategories §2.2.1.

**6.2.9.** Prove that for a cartesian fibration `p : X → A` of simplicial sets the pullback functor `p^* :
sSet⁺/A^♯ ⥤ sSet⁺/X^♮` (with `X^♮` the cartesian marking) is left Quillen for the cocartesian model structures;
dually pullback along a cocartesian fibration is left Quillen for the cartesian model structures (Nguyen C, Thm
4.9). The route (Nguyen C): `p^*` is a left adjoint (§5.1.4) preserving cofibrations, so by ModelCategoryTheory,
Part CylinderModelStructures §2.2.4 it suffices to treat the generators of §5.2.3 over `A^♯`. For (B1), (B2):
§6.2.2, the base change of `X^♮` being a marked right fibration. For (A2): the base change of `X^♮` to `J^♯` is an
∞-category `Y` with its isomorphisms marked (§1.3.8), and the map in question marks the isomorphisms of `Y`, a
pushout of `(Y^≃)^♭ → (Y^≃)^♯`. For (A1): as in §6.2.4, with §6.1.3 for the cartesian fibration `Δ[n] ×_A X → Δ[n]`
and §5.5.2 (c).

*Needs:* §1.3.8, §5.1.4, §5.2.3, §5.2.8, §5.3.4, §5.5.2, §6.1.3, §6.2.2; ModelCategoryTheory,
Part CylinderModelStructures §2.2.4.

### 6.3 Extension properties of cocartesian fibrations

This section proves, from the cocartesian model structure and over arbitrary simplicial sets, the extension of
cocartesian fibrations and of their morphisms along monomorphisms which are categorical equivalences (§6.3.1,
§6.3.7), the reduction to cocartesian fibrations of ∞-categories (§6.3.2), and the isofibration, exponentiability,
equivalence and smallness statements (§6.3.3 to §6.3.6). Each has a cartesian dual, which is part of the target.

**6.3.1.** Prove the extension of cocartesian fibrations along categorical equivalences (Kerodon, Prop. 5.6.7.2, tag
029E; Cisinski–Nguyen, Cor. 2.5, Rem. 3.6; HTT, Cor. 3.3.1.2, p. 205). Let `i : K → L` be a monomorphism of simplicial
sets which is a categorical equivalence and `p : X → K` a cocartesian fibration. Then there is a pullback square with
`q : Y → L` a cocartesian fibration and `X = K ×_L Y`. If `κ` is an uncountable regular cardinal and the pullbacks of
`p` to simplices are `κ`-small, `q` can be chosen with the same property. Categorical equivalences are those of Part
InfinityCategoryFoundations §7.3 (tag 01E8), with the suggested Lean form `categoricalEquivalences`; the suggested
Lean forms are `exists_isPullback_coCartesianFibration_of_categoricalEquivalence` for the first statement and
`exists_isPullback_coCartesianFibration_of_categoricalEquivalence_of_hasCardinalLT` for the second, with `κ`-small
read as `HasCardinalLT` on nondegenerate simplices (Part InfinityCategoryFoundations §14.1.1). The route
(Cisinski–Nguyen): factor `X^♮ → L^♯` as a marked left anodyne map followed by a marked left fibration `Y′^♮ → L^♯`
(small object argument); the unit `X^♮ → i^* Y′^♮` is a cocartesian equivalence between fibrant objects by §6.2.8;
apply §6.2.6. For the smallness clause, when `L` is `κ`-small the small object argument can be run so that `Y′ → L`
has `κ`-small pullbacks to simplices whenever `p` has (Cisinski–Nguyen, proof of Cor. 2.5). For an arbitrary `L`,
choose an inner anodyne map `L → L′` to an ∞-category. Then `K → L′` is a monomorphism and a categorical equivalence
into an ∞-category, hence a categorical anodyne extension (Part InfinityCategoryFoundations §7.6.2), hence a retract,
in the category of arrows, of a transfinite composite of pushouts of coproducts of the generators of Part
InfinityCategoryFoundations §7.4.4 (Mathlib's `MorphismProperty.llp_rlp_of_hasSmallObjectArgument`). These generators
are monomorphisms and categorical equivalences (Part InfinityCategoryFoundations §7.6.2) with countable, hence
`κ`-small, targets. Cocartesian fibrations whose pullbacks to simplices are `κ`-small extend, keeping that property,
along each map of this construction: along a coproduct `A → B` of generators summand by summand, by the case of a
`κ`-small base; along its pushout `K₀ → K₀ ⊔_A B` by extending the restriction to `A` over `B` and gluing, where a
levelwise check (the pushout is `K₀` together with the simplices of `B` outside `A`) shows that the glued map
restricts to the two given ones, and §1.3.4 shows that it is a cocartesian fibration, every simplex of `K₀ ⊔_A B`
factoring through `K₀` or through `B`; along a transfinite composite by taking the union, again with §1.3.4; and
along a retract `K → L′` of `K₁ → L₁` by pulling `p` back along the retraction `K₁ → K`, extending over `L₁` and
pulling the result back along `L′ → L₁`. Pulling the extension over `L′` back to `L` gives `q`.

*Needs:* §1.3.4, §5.3.2, §6.2.6, §6.2.8; Part InfinityCategoryFoundations §7.3 (tag 01E8), §7.4.4, §7.6.2, §14.1
(tag 03S2); Mathlib `MorphismProperty.llp_rlp_of_hasSmallObjectArgument`.

**6.3.2.** Prove that every cocartesian fibration is a pullback of a cocartesian fibration of ∞-categories
(Kerodon, Cor. 5.6.7.3, tag 029F; Rem. 5.6.7.4, tag 02LR). Let `U₀ : E₀ → C₀` be a cocartesian fibration of
simplicial sets. Then there is a pullback square with `U : E → C` a cocartesian fibration of ∞-categories and `F :
C₀ → C` inner anodyne. If `U₀` is a left fibration, so is `U`. The route: choose `F` inner anodyne into an
∞-category by the small object argument and apply §6.3.1; `F` is bijective on vertices, so the fibers of `U` are
fibers of `U₀`, and §1.3.9 gives the last clause.

*Needs:* §1.3.9, §6.3.1; Part InfinityCategoryFoundations §5.2 (tag 01BP), §7.6 (tag 01EJ).

**6.3.3.** Prove that cartesian and cocartesian fibrations of simplicial sets are isofibrations (Kerodon, Cor.
5.6.7.5, tag 029G; Rem. 5.1.4.10, tag 01UH; HTT, Prop. 3.3.1.7, p. 209). Every cocartesian fibration `U : E → C` of
simplicial sets has the right lifting property against every monomorphism which is a categorical equivalence
(suggested Lean form `isofibrations_of_coCartesianFibration`, with `isofibrations` copied from the prototype of Part
InfinityCategoryFoundations §7.3.5). The route: §6.3.2; a cocartesian fibration of ∞-categories is an isofibration
(§1.3.5), which for ∞-categories is an isofibration of simplicial sets (Part InfinityCategoryFoundations §7.3, tag
01FW), and isofibrations are stable under pullback (tag 01G1).

*Needs:* §1.3.5, §6.3.2; Part InfinityCategoryFoundations §7.3 (tags 01FV, 01FW, 01G1).

**6.3.4.** Prove that cartesian and cocartesian fibrations of simplicial sets are exponentiable (Kerodon, Cor.
5.6.7.6, tag 029H; Rem. 5.3.6.2, tag 025J; HTT, Prop. 3.3.1.3, p. 205). Let `U : E → C` be a cocartesian fibration
of simplicial sets. Then for every categorical equivalence `C″ → C′` of simplicial sets over `C` the induced map
`C″ ×_C E → C′ ×_C E` is a categorical equivalence. The route: §6.3.2 and §6.1.4, exponentiable morphisms being
stable under pullback.

*Needs:* §6.1.4, §6.3.2; Part InfinityCategoryFoundations §8.3 (tag 02TX).

**6.3.5.** Prove that equivalences of cocartesian fibrations are the categorical equivalences (Kerodon, Cor.
5.6.7.8, tag 029K; HTT, Prop. 3.3.1.5, p. 207). Let `F : D → E` be a morphism over `C` between cocartesian
fibrations `V : D → C` and `U : E → C` of simplicial sets. Then `F` is an equivalence of inner fibrations over `C`
(§2.3.1) if and only if it is a categorical equivalence of simplicial sets; in that case `F` carries
`V`-cocartesian edges to `U`-cocartesian edges, is an equivalence on all fibers, and `F : D^♮ → E^♮` is a
cocartesian equivalence over `C^♯`. The route: `U` and `V` are isofibrations (§6.3.3), so §2.3.2 applies in both
directions; the remaining clauses are §2.3.10 and §5.4.3.

*Needs:* §2.3.2, §2.3.10, §5.4.3, §6.3.3.

**6.3.6.** Prove the smallness criterion over an arbitrary base (Kerodon, Cor. 5.6.7.7, tag 03TX). Let `κ` be an
uncountable regular cardinal and `U : E → C` a cocartesian fibration of simplicial sets with `C` essentially
`κ`-small. Then `E` is essentially `κ`-small if and only if every fiber `E_C` is essentially `κ`-small (suggested Lean
form `isEssentiallyCardinalSmall_iff_forall_fiber`, with `IsEssentiallyCardinalSmall` copied from the prototype of
Part InfinityCategoryFoundations §14.2.1). The route: by §6.3.2 and §6.1.3 the simplicial sets `C` and `E` are
categorically equivalent to the base and total space of a cocartesian fibration of ∞-categories with the same fibers,
which is an isofibration (§1.3.5); apply the dual of §2.1.10.

*Needs:* §1.3.5, §2.1.10, §6.1.3, §6.3.2; Part InfinityCategoryFoundations §14.2 (tags 03SJ, 03SK).

**6.3.7.** Prove the extension of morphisms along categorical equivalences (Cisinski–Nguyen, Prop. 2.7). Let `K →
L` be a monomorphism of simplicial sets which is a categorical equivalence and `X → L` a cocartesian fibration.
Then `(K ×_L X)^♮ → X^♮` is marked left anodyne. Consequently, for cocartesian fibrations `X → L`, `Y → L`, every
morphism `K ×_L X → K ×_L Y` over `K` which carries cocartesian edges to cocartesian edges extends to a morphism `X
→ Y` over `L` with the same property. The route: the map is the derived counit of the Quillen equivalence of §6.2.8
at a fibrant object, hence a trivial cofibration with fibrant codomain; §5.3.4 (b).

*Needs:* §5.3.2, §5.3.4, §6.2.8.

The extension of morphisms of cocartesian fibrations `X → Δ[n]`, `Y → Δ[n]` along the outer horn `Λ[n, 0]`
(respectively `Λ[n, n]`), when the restriction of `X` over the edge `0 → 1` (respectively of `Y` over the edge
`n − 1 → n`) is also a cartesian fibration whose cartesian edges are its cocartesian edges (Cisinski–Nguyen,
Thm 2.9 and Thm 2.11, pp. 10–12), is Part Straightening §6.3; it uses §1.1 to §1.3, the marked fibrations of §5.2
and §6.2.2 of this roadmap.

### 6.4 Comparison over a base

**6.4.1.** Prove that for every simplicial set `S` the adjunction `(−)^♭ : SSet/S ⇄ sSet⁺/S^♯ : U` is a Quillen
adjunction from the model structure induced on `SSet/S` by the Joyal model structure to the cocartesian model
structure, and a Quillen equivalence when `S` is a Kan complex (HTT, Thm 3.1.5.1 (A0), p. 163; Prop. 3.1.5.3, p.
165). The route: `(−)^♭` preserves monomorphisms; for a monomorphism `X → Y` over `S` which is a categorical
equivalence and a cocartesian fibration `Z → S`, the map `Map^♭_S(Y^♭, Z^♮) = Fun_{/S}(Y, Z) → Fun_{/S}(X, Z)` is a
trivial Kan fibration because `Z → S` is an isofibration (§6.3.3; Part InfinityCategoryFoundations §7.7, tag
01G5), so `X^♭ → Y^♭` is a cocartesian equivalence by §5.4.2. If `S` is a Kan complex, the fibrant objects on both
sides are the isofibrations `X → S`, with their isomorphisms marked (§1.3.8); `U` detects weak equivalences between
them (§6.3.5), and for an isofibration `X′ → S` the map `X′^♭ → X′^♮` is marked left anodyne (§5.2.8 (a)), which
identifies the derived unit with a categorical equivalence.

*Needs:* §1.3.8, §5.2.8, §5.4.1, §5.4.2, §6.3.3, §6.3.5; Part InfinityCategoryFoundations §7.6.1, §7.7 (tag 01G5);
ModelCategoryTheory, Part ModelCategories §2.1.1, §2.2.1.

**6.4.2.** Construct the localized model structure on `sSet⁺/S^♯` whose cofibrations are the morphisms with
monomorphic underlying map and whose fibrant objects are the objects `X^♯ → S^♯` with `X → S` a left fibration, and
prove: (a) a morphism `f` is a weak equivalence if and only if `U f` is a covariant equivalence over `S` (Part
InfinityCategoryFoundations §9.1.5), if and only if `(U f)^♯` is a cocartesian equivalence over `S^♯`; (b) every
cocartesian equivalence is a weak equivalence, so that the structure is a left Bousfield localization of the
cocartesian model structure; (c) it is combinatorial and left proper (HTT, Prop. 3.1.5.2, p. 164; Prop. 3.1.5.4, p.
166; Rem. 3.1.5.5, p. 167, in dual form). The route: it is the instance of ModelCategoryTheory, Part
CylinderModelStructures §2.2.1 and §3.1.1 for the cylinder `(Δ[1])^♯ × −` and the smallest class of left anodyne
extensions containing the set `Σ` of §5.2.2 and `(Δ[1])^♭ → (Δ[1])^♯`. A fibrant object is a marked left fibration
all of whose edges are marked, that is `X^♯ → S^♯` with `X → S` a cocartesian fibration all of whose edges are
cocartesian, a left fibration (§1.3.9). Morphisms and `(Δ[1])^♯ × −`-homotopies into `X^♯` over `S^♯` are morphisms
and `Δ[1] × −`-homotopies of underlying simplicial sets into `X` over `S`, which gives the first description in
(a); the second follows from `Map^♯_S(A^♯, Z^♮) = Fun_{/S}(A, Z₀)`, where `Z₀ ⊆ Z` is the left fibration spanned by
the cocartesian edges (§1.3.10), and §5.4.2.

*Needs:* §1.3.9, §1.3.10, §5.2.2, §5.2.6, §5.3.1, §5.4.2; Part InfinityCategoryFoundations §9.1.5, §9.2.2;
ModelCategoryTheory, Part CylinderModelStructures §2.2.1, §3.1.1.

**6.4.3.** Prove that `U : sSet⁺/S^♯ ⇄ SSet/S : (−)^♯` is a Quillen adjunction from the cocartesian model structure
to the covariant model structure over `S`, and a Quillen equivalence from the localized structure of §6.4.2; `U`
preserves weak equivalences and, on the localized structure, reflects them (HTT, Thm 3.1.5.1 (A1), (A2), p. 163;
Prop. 3.1.5.6, p. 167, in dual form). The route: `U` preserves cofibrations and carries marked left anodyne
extensions to left anodyne maps (§5.2.8 (b)), so it is left Quillen on the cocartesian structure
(ModelCategoryTheory, Part CylinderModelStructures §2.2.4); on the localized structure it creates weak equivalences
by §6.4.2 (a), and the counit `U(X^♯) → X` is an isomorphism.

*Needs:* §5.2.8, §6.4.2; Part InfinityCategoryFoundations §9.1.5; ModelCategoryTheory, Part
CylinderModelStructures §2.2.4, Part ModelCategories §2.1.1, §2.2.1.

### Examples

- Let `U : C → B` be the inclusion of the vertex `C = {1}` into `B = Δ[1]`, a cocartesian fibration, and let
  `D = ∂Δ[1]`. Then `Fun(C/B, D) → B` is `Λ[2, 0] → Δ[1]`, with the cone point over `0` and the other two
  vertices over `1`; it is a cartesian fibration and not a cocartesian fibration, which pins the variance in
  §6.1.6.
- `(Δ[1])^♭ → (Δ[1])^♯` is not a cocartesian equivalence over `Δ[0]`, although its underlying map is an
  isomorphism: weak equivalences are not detected by `U` (compare §6.4.3). It is a weak equivalence of the
  localized structure of §6.4.2.
- The inclusion `N({0 < 2}) → Δ[2]` is an isofibration which is not a cocartesian fibration and not exponentiable
  (Kerodon, Ex. 4.5.8.17, tag 02U4); compare §6.3.3 and §6.3.4.

### Dependencies

The layer uses Tau Ceti's marked simplicial sets and `SSet.coherentIso`. From ModelCategoryTheory it uses Part
ModelCategories §2.1.1, §2.1.3, §2.2.1 and Part CylinderModelStructures §1.3.4, §2.2.1, §2.2.4, §3.1.1, §3.2.2,
§3.3.2. From this Part it uses cartesian edges and fibrations and exponentiation (§1.1 to §1.4), locally cartesian
fibrations and equivalences over a base (§2.1, §2.3), transport, relative joins and the transport representation
(§3.1, §3.2, §3.3), the homotopy colimit and scaffolds (§4.2, §4.3) and the marked model structures (§5.1 to §5.5).
From Part InfinityCategoryFoundations it uses inner anodyne maps (§5.2), left and right anodyne maps and the
factorization into a right anodyne map and a right fibration (§5.4), natural isomorphisms (§7.2), categorical
equivalences and isofibrations of simplicial sets (§7.3), the countable generators of the categorical anodyne
extensions and their identification with the monic categorical equivalences into ∞-categories (§7.4.4, §7.6.2), the
Joyal model structure, its left properness and the characterization of categorical equivalences (§7.6, §7.6.1,
§7.6.5), function complexes (§7.7), categorical
pullback squares, isofibrant diagrams and exponentiable morphisms (§8.2, §8.3), the contravariant and covariant
model structures, their characterization of weak equivalences by mapping spaces and their invariance under
categorical equivalence (§9.1.4, §9.1.5, §9.2.2, §9.5.4), initial objects (§11.3), the detection of categorical
equivalences on simplices and their stability under filtered colimits (§13.3) and small and essentially small
simplicial sets (§14.1, §14.2).

## Layer 7: Discrete fibrations, parametrized transport, path fibrations and minimal fibrations

This layer contains the constructions on cartesian fibrations which no later layer of this Part uses and which other
Parts consume. The discrete case: categories of elements of set-valued functors are left covering maps (§7.1), which
gives the classification of left covering maps of a simplicial set and of covering maps of a Kan complex, and the
comparison with covering spaces of a topological space (§7.2), using the comparison of fundamental groupoids recalled
in §7.0. Parametrized transport: the dependence of covariant transport on the edge is recorded by the maps
`Hom_C(C, D) × E_C → E_D`, which refine `hTr_{E/C}` to a functor of `hKan`-enriched categories (§7.3). Oriented fiber
products, the fibrations `Fun(Δ[1], C) → C` and cocartesian direct images (§7.4). Minimal inner fibrations, the
existence of minimal models and, through them, the smallness of total spaces and of ∞-categories of sections (§7.5).
Notation is that of Layers 3 and 4.

### 7.0 Prerequisites: singular simplicial sets and fundamental groupoids

**7.0.1.** For a topological space `S`, the homotopy category `h Sing(S)` of the singular simplicial set
(`SSet.HomotopyCategory` of `TopCat.toSSet.obj S`) is isomorphic to Mathlib's `FundamentalGroupoid S` by Part
InfinityCategoryFoundations §2.0.2 (Kerodon, Exercise 1.3.6.2, tag 00HF). The isomorphism is the identity on
objects (points of `S`), carries the class of a singular 1-simplex `γ : |Δ[1]| → S` to the homotopy class of the
path `γ` relative to its endpoints, and is natural in `S` for continuous maps. This layer uses it in §7.2.6 and
§7.2.7; it is cited, not a target.

*Needs:* Part InfinityCategoryFoundations §2.0.2 (tag 00HF); Mathlib `FundamentalGroupoid`, `TopCat.toSSet`,
`SSet.HomotopyCategory`.

### 7.1 Categories of elements as left covering maps

The category of elements is Mathlib's. For `F : C ⥤ Type w`, Kerodon's `∫_C F` (Construction 5.2.6.1, tag 01Q8) is
`CategoryTheory.Functor.Elements F`, with objects pairs `(C, x)`, `x ∈ F(C)`, a morphism `(C, x) → (C′, x′)` being
a morphism `f : C → C′` with `F(f)(x) = x′`, and with forgetful functor `CategoryTheory.Functor.Elements.π F`.
For `F : Cᵒᵖ ⥤ Type w`, Kerodon's `∫^C F` (Variant 5.2.6.2, tag 01Q9) is the opposite category `(F.Elements)ᵒᵖ`
with forgetful functor `(Functor.Elements.π F).leftOp` to `C`, which is Tau Ceti's
`CategoryTheory.Functor.Elements.πOp F`: a morphism `(C, x) → (C′, x′)` is a morphism `f : C → C′` with
`F(f)(x′) = x`; the isomorphism of Kerodon, Remark 5.2.6.3 (tag 01QA) is then the definition. Functoriality in
`F` is `CategoryTheory.NatTrans.mapElements` and `CategoryTheory.Functor.elementsFunctor`. For a presheaf `F`,
`(F.Elements)ᵒᵖ` is equivalent over `C` to the comma category of the Yoneda embedding over `F` by
`CategoryTheory.Functor.Elements.costructuredArrowYonedaEquivalence` (Kerodon, Remark 5.2.6.7, tag 01QE).

**7.1.1.** Prove that the category of elements is the pullback of pointed sets (Kerodon, Remark 5.2.6.6, tag 01QD;
Example 5.2.6.5, tag 01QC). For `F : C ⥤ Type u`, the square formed by `F.Elements → Pointed`, `(C, x) ↦ (F(C),
x)`, the forgetful functors `Functor.Elements.π F` and `Pointed ⥤ Type u`, and `F` is a strict pullback square of
categories: for every category `T`, functors `T ⥤ F.Elements` correspond bijectively to pairs of functors `T ⥤ C`
and `T ⥤ Pointed` with equal composites to `Type u`. Consequently the square of nerves is a pullback of simplicial
sets. API: for the corepresentable functor `h^X = Hom_C(X, −)`, the category `(h^X).Elements` is isomorphic over
`C` to the coslice category `Under X`, and for the representable presheaf `h_X` the category `(h_X.Elements)ᵒᵖ` is
isomorphic over `C` to `Over X` (tag 01QC).

*Needs:* Mathlib `CategoryTheory.Functor.Elements`, `CategoryTheory.Functor.Elements.π`,
`Pointed`, `CategoryTheory.Under`, `CategoryTheory.Over`, `CategoryTheory.nerve`.

**7.1.2.** Prove that the forgetful functor of a category of elements is a left covering functor (Kerodon, Remark
5.2.6.9, tag 01QP). For `F : C ⥤ Type u`, the functor `Functor.Elements.π F : F.Elements ⥤ C` is a left covering
functor: for every object `(C, x)` and morphism `f : C → C′` of `C` there is a unique morphism of `F.Elements` with
source `(C, x)` lying over `f`. Hence `nerve(F.Elements) → nerve(C)` is a left covering map of simplicial sets,
whose homotopy transport representation (§3.3.5), transported along `h(nerve C) ≅ C`, is canonically isomorphic to
`F`. Dually, for `F : Cᵒᵖ ⥤ Type u`, the functor `Functor.Elements.πOp F : (F.Elements)ᵒᵖ ⥤ C` is a right
covering functor; this dual form is in Tau Ceti: `πOp F` is fibered in groupoids
(`Functor.Elements.isFiberedInGroupoids_πOp`), so every morphism of `C` lifts with prescribed target, and its
fibers are discrete (`Functor.Elements.isDiscrete_fiber_πOp`), so the lift is unique. The route for the covariant
form: directly from the definition of morphisms of `F.Elements`, or from §7.1.1 and stability of left covering
functors under pullback (Part InfinityCategoryFoundations §4.1, tags 01QL, 01QN); the nerve statement is tag 022W.

*Needs:* §3.3.5, §7.1.1; Part InfinityCategoryFoundations §4.1 (tags 01QH, 01QL, 01QN), §5.3 (tag 022W); Tau Ceti
`CategoryTheory.Functor.Elements.πOp`, `CategoryTheory.Functor.Elements.isFiberedInGroupoids_πOp`,
`CategoryTheory.Functor.Elements.isDiscrete_fiber_πOp`.

**7.1.3.** Prove that the category of elements is a fully faithful functor to categories over `C` (Kerodon, Prop.
5.2.6.8, tag 01QF). Let `C` be a category. (1) The functor `(C ⥤ Type u) ⥤ Cat_{/C}`, `F ↦ (F.Elements, π F)`,
obtained from `CategoryTheory.Functor.elementsFunctor` and `CategoryTheory.NatTrans.mapElements_comp_π`, is fully
faithful: every functor `T : F.Elements ⥤ G.Elements` with `T ⋙ π G = π F` is `NatTrans.mapElements φ` for a unique
natural transformation `φ : F ⟶ G`. (2) The functor `(Cᵒᵖ ⥤ Type u) ⥤ Cat_{/C}`, `F ↦ ((F.Elements)ᵒᵖ, πOp F)`,
is fully faithful; this is in Tau Ceti as `CategoryTheory.NatTrans.basedMapElementsEquiv : (F ⟶ G) ≃
(basedCategory F ⥤ᵇ basedCategory G)`, a based functor being a functor strictly over `C`, and only (1) is a
target. The statement is formulated for `C` of arbitrary size with `Cat_{/C}` replaced by
the corresponding hom-sets of functors strictly over `C`. The route: `φ_C(x)` is the second component of `T(C, x)`;
naturality is the image under `T` of the morphism `(C, x) → (D, F(u) x)` lying over `u`.

*Needs:* Mathlib `CategoryTheory.Functor.elementsFunctor`, `CategoryTheory.NatTrans.mapElements`,
`CategoryTheory.NatTrans.mapElements_comp_π`, `CategoryTheory.Cat`, `CategoryTheory.Over`; Tau Ceti
`CategoryTheory.Functor.Elements.basedCategory`, `CategoryTheory.NatTrans.basedMapElementsEquiv`.

### 7.2 Classification of left covering maps and covering spaces

**7.2.1.** Prove that a left covering map is the category of elements of its transport representation (Kerodon,
Prop. 5.2.7.2, tag 027V). Let `U : E → C` be a left covering map and `hTr_{E/C} : hC → Set` the functor of §3.3.5.
There is a canonical isomorphism of simplicial sets over `C`, `E ≅ C ×_{nerve(hC)} nerve((hTr_{E/C}).Elements)`,
where `C → nerve(hC)` is the unit of `CategoryTheory.nerveAdjunction`; it is natural in `E` for maps of left
covering maps over `C`. The route: a vertex `X` of `E` is an element of `hTr_{E/C}(U X)`; this defines a functor
`hE → Pointed` over `hTr_{E/C}`, hence by §7.1.1 a map `V : E → C ×_{nerve(hC)} nerve((hTr_{E/C}).Elements)` over
`C`. Source and target are left covering maps over `C` (§7.1.2 and stability under pullback), so `V` is a left
covering map (Part InfinityCategoryFoundations §5.3, tag 022U); `V` is bijective on vertices, hence an isomorphism
(tag 022Z).

*Needs:* §3.3.5, §7.1.1, §7.1.2; Mathlib `CategoryTheory.nerveAdjunction`; Part InfinityCategoryFoundations §5.3
(tags 022U, 022V, 022Z).

**7.2.2.** Prove the classification of left covering maps (Kerodon, Cor. 5.2.7.3, tag 027W). Let `C` be a
simplicial set and `LCov_C` the full subcategory of `Over C` (in `SSet.{u}`) on the left covering maps. Then
`(U : E → C) ↦ hTr_{E/C}` is an equivalence of categories `LCov_C ≃ Fun(hC, Set)`, with quasi-inverse
`F ↦ C ×_{nerve(hC)} nerve(F.Elements)`. Dually, right covering maps over `C` are classified by `Fun((hC)ᵒᵖ, Set)`. The
route: §7.2.1 gives the isomorphism of one composite with the identity; the other composite is the identity up to
natural isomorphism by §7.1.2 and base change (§3.3.5, §3.3.4).

*Needs:* §3.3.5, §7.1.2, §7.2.1.

**7.2.3.** Prove the characterizations of left covering maps (Kerodon, Cor. 5.2.7.4, tag 027X). For a map `U : E →
C` of simplicial sets the following are equivalent: (1) `U` is a pullback, along the unit `C → nerve(hC)`, of
`nerve(V)` for a left covering functor `V : D ⥤ hC`; (2) for every category `C′` and map `nerve(C′) → C`, the fiber
product `nerve(C′) ×_C E` is isomorphic to the nerve of a category `E′` and the projection `E′ ⥤ C′` is a left
covering functor; (3) the same for `C′ = [n]`, that is, for every simplex `Δ[n] → C`; (4) `U` is a left covering
map. The route: (1) ⇒ (2) by stability of left covering functors under pullback (Part InfinityCategoryFoundations
§4.1, tag 01QN), (2) ⇒ (3) is a special case, (3) ⇒ (4) by tags 022V and 022W, (4) ⇒ (1) by §7.2.1 and §7.1.2.

*Needs:* §7.1.2, §7.2.1; Part InfinityCategoryFoundations §4.1 (tags 01QH, 01QN), §5.3 (tags 022V, 022W).

**7.2.4.** Prove the classification of left covering functors (Kerodon, Cor. 5.2.7.5, tag 01R0). Let `C` be a
category. The fully faithful functor `F ↦ (F.Elements, π F)` of §7.1.3(1) has as essential image the left covering
functors `U : E ⥤ C`, and the functor of §7.1.3(2) has as essential image the right covering functors: for every
left covering functor `U : E ⥤ C` there is a functor `F : C ⥤ Type u`, unique up to unique isomorphism, with an
isomorphism of categories `E ≅ F.Elements` over `C`. The route: apply §7.2.2 to `nerve(C)`, using `h(nerve C) ≅ C`
(`CategoryTheory.nerveFunctorCompHoFunctorIso`) and that left covering maps over `nerve(C)` are nerves of left
covering functors (tag 022W); directly, `F(C)` is the set of objects of the fiber of `U` over `C`.

*Needs:* §7.1.2, §7.1.3, §7.2.2; Mathlib `CategoryTheory.nerveFunctorCompHoFunctorIso`; Part
InfinityCategoryFoundations §5.3 (tag 022W).

**7.2.5.** Prove the classification of covering maps of a Kan complex (Kerodon, Cor. 5.2.7.6, tag 027Z). Let `C` be
a Kan complex, with fundamental groupoid `π_{≤1}(C) = hC`. Then `(U : E → C) ↦ hTr_{E/C}` is an equivalence from
the category of covering maps `E → C` (the full subcategory of `Over C` on the covering maps of Part
InfinityCategoryFoundations §1.1, tag 021A) to `Fun(π_{≤1}(C), Set)`. The route: over a Kan complex the covering
maps are exactly the left covering maps (Part InfinityCategoryFoundations §7.2, tag 0237); apply §7.2.2.

*Needs:* §7.2.2; Part InfinityCategoryFoundations §1.1 (tag 021A), §7.2 (tag 0237).

**7.2.6.** Prove that the singular simplicial set carries covering maps to covering maps, compatibly with monodromy
(Kerodon, Example 5.2.0.5, tag 027T). Let `p : X → S` be a covering map of topological spaces (`IsCoveringMap p`).
Then `Sing(p) : Sing(X) → Sing(S)` is a covering map of simplicial sets, the fiber of `Sing(p)` over a point `s` is
the discrete simplicial set on `p⁻¹(s)`, and under the equivalence `h Sing(S) ≃ FundamentalGroupoid S` of §7.0.1
the transport representation `hTr_{Sing(X)/Sing(S)}` of §3.3.5 corresponds to the monodromy functor of `p`: the
transport function along a singular 1-simplex `γ` is `IsCoveringMap.monodromy` of the class of the path `γ`. The
identification is natural in maps of covering spaces over `S`, so the composite of `Sing` with `hTr` is isomorphic
to Tau Ceti's `TauCeti.CoveringSpace.monodromyFunctor`. The route: `|Δ[n]|` is simply connected and locally path
connected, so every lifting problem of `{i} ⊆ Δ[n]` against `Sing(p)` is, by adjunction, a lifting problem of a
point in `|Δ[n]|` against `p`, uniquely solvable by `IsCoveringMap.existsUnique_continuousMap_lifts`; transport
along `γ` is the endpoint of the lifted path, which is the definition of `IsCoveringMap.monodromy`.

*Needs:* §7.0.1, §3.3.5; Mathlib `IsCoveringMap`, `IsCoveringMap.monodromy`,
`IsCoveringMap.existsUnique_continuousMap_lifts`, `TopCat.toSSet`; Tau Ceti `TauCeti.CoveringSpace`,
`TauCeti.CoveringSpace.monodromyFunctor`; Part InfinityCategoryFoundations §1.1 (tag 021A).

**7.2.7.** Prove the fundamental theorem of covering space theory in its simplicial form (Kerodon, Thm 5.2.7.1, tag
027R). Let `S` be a locally path connected and semilocally simply connected topological space
(`LocallyPathConnectedSpace S`, `SemilocallySimplyConnectedSpace S`). (a) The functor `X ↦ Sing(X)` is an equivalence
from the category `TauCeti.CoveringSpace S` of covering maps `X → S` to the category of covering maps of simplicial
sets `E → Sing(S)`. (b) The monodromy functor `X ↦ hTr_{X/S}` is an equivalence from covering maps `X → S` to
`Fun(π_{≤1}(S), Set)`. Statement (b) is Tau Ceti's
`TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`. The route for (a): by §7.2.6 the composite of
`Sing` with the equivalence of §7.2.5 for the Kan complex `Sing(S)` is isomorphic, through §7.0.1, to the equivalence
(b); by two-out-of-three for equivalences of categories `Sing` is an equivalence.

*Needs:* §7.0.1, §7.2.5, §7.2.6; Tau Ceti `TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`,
`TauCeti.SemilocallySimplyConnectedSpace`; Mathlib `LocallyPathConnectedSpace`, `FundamentalGroupoid`.

### 7.3 Parametrized transport and the `hKan`-enriched transport representation

For vertices `C`, `D` of a simplicial set `C`, the morphism space `Hom_C(C, D)` is the simplicial set `{C} ×_C
Fun(Δ[1], C) ×_C {D}` (Part InfinityCategoryFoundations §10.1); its inclusion into `Fun(Δ[1], C)` corresponds to a
map `Hom_C(C, D) × Δ[1] → C`. The transport functors `f_!` of §3.1 depend functorially on the edge `f`, viewed as a
vertex of `Hom_C(C, D)`.

**7.3.1.** Define parametrized covariant transport (Kerodon, Def. 5.2.8.1, tag 02RM). Let `U : E → C` be a
cocartesian fibration and `C`, `D` vertices of `C`. A map `F : Hom_C(C, D) × E_C → E_D` is given by parametrized
covariant transport when there is a map `F̃ : (Hom_C(C, D) × E_C) × Δ[1] → E` such that: (1) `U ∘ F̃` is the
composite of the projection to `Hom_C(C, D) × Δ[1]` with the canonical map `Hom_C(C, D) × Δ[1] → C`; (2) the
restriction of `F̃` to the end `0` is the projection to `E_C` followed by the inclusion `E_C ⊆ E`, and its
restriction to the end `1` is `F`; (3) for every vertex `(f, X)` the edge `F̃|_{{(f, X)} × Δ[1]}` is
`U`-cocartesian. Such an `F̃` is a witness; it is a `U`-cocartesian lift, in the sense of §3.1.4, of a homotopy
parametrized by `K = Hom_C(C, D) × E_C`. API:
- for every edge `f : C → D` the restriction `F|_{{f} × E_C} : E_C → E_D` is given by covariant transport along `f`
  (§3.1.3), so `F` is a diagram `Hom_C(C, D) → Fun(E_C, E_D)` carrying `f` to a functor `f_!` (Kerodon, Remark
  5.2.8.2, tag 02RN);
- for the forgetful functor `Pointed ⥤ Type u`, whose nerve is a left covering map with fibers the sets `X` (§7.1),
  the evaluation map `Hom(X, Y) × X → Y`, `(f, x) ↦ f(x)`, is given by parametrized covariant transport (Kerodon,
  Example 5.2.8.3, tag 02RP).

*Needs:* §3.1.3, §3.1.4, §7.1.1; Tau Ceti `SSet.fiber`; Part InfinityCategoryFoundations §10.1 (tag 01J5).

**7.3.2.** Prove existence and uniqueness of parametrized covariant transport (Kerodon, Prop. 5.2.8.4, tag 02RQ).
Let `U : E → C` be a cocartesian fibration and `C`, `D` vertices of `C`. There is a map `F : Hom_C(C, D) × E_C →
E_D` given by parametrized covariant transport, and a map `F′` with the same source and target is given by
parametrized covariant transport if and only if it is isomorphic to `F` as an object of the ∞-category
`Fun(Hom_C(C, D) × E_C, E_D)`. The route: §3.1.5 with `K = Hom_C(C, D) × E_C`, `H₀` the projection to `E_C` and
`H̄` the map of condition (1); the ∞-category of maps `K → E` over the constant map at `D` is `Fun(K, E_D)`.

*Needs:* §3.1.5, §7.3.1.

**7.3.3.** Prove that parametrized transport is functorial in the fibration (Kerodon, Remark 5.2.8.5, tag 02RR).
Let `G : E → E′` be a map over `Ḡ : C → C′` between cocartesian fibrations `U`, `U′` which carries `U`-cocartesian
edges to `U′`-cocartesian edges, let `C`, `D` be vertices of `C` with images `C′`, `D′`, `φ : Hom_C(C, D) → Hom_{C′}(C′, D′)`
the induced map, and `F`, `F′` maps given by parametrized covariant transport for `U`, `U′`. Then
`G_D ∘ F` and `F′ ∘ (φ × G_C)` are isomorphic as objects of `Fun(Hom_C(C, D) × E_C, E′_{D′})`. The route: both are
ends of `U′`-cocartesian lifts of the same homotopy with the same initial value; apply the uniqueness clause of
§3.1.5.

*Needs:* §3.1.5, §7.3.2.

**7.3.4.** Define parametrized contravariant transport (Kerodon, Variant 5.2.8.6, tag 02RS). Let `U : E → C` be a
cartesian fibration and `C`, `D` vertices of `C`. A map `F : Hom_C(C, D) × E_D → E_C` is given by parametrized
contravariant transport when there is a map `(Hom_C(C, D) × E_D) × Δ[1] → E` over the canonical map to `C` whose
restriction to the end `1` is the projection to `E_D`, whose restriction to the end `0` is `F`, and which carries
every edge `{(f, Y)} × Δ[1]` to a `U`-cartesian edge. Such maps exist and are unique up to isomorphism in
`Fun(Hom_C(C, D) × E_D, E_C)`; they restrict to contravariant transport functors `f^*` (§3.1.8); they are
functorial as in §7.3.3. The route: §7.3.1 to §7.3.3 for `Uᵒᵖ`, using `Hom_{Cᵒᵖ}(D, C) ≅ Hom_C(C, D)ᵒᵖ` and the
fact that `Fᵒᵖ` determines `F`; equivalently the cartesian form of §3.1.5.

*Needs:* §3.1.5, §3.1.8, §7.3.1, §7.3.2, §7.3.3.

**7.3.5.** Prove that the composition law is parametrized transport (Kerodon, Prop. 5.2.8.7, tag 02GT). Let `C` be
an ∞-category with objects `C`, `D`, `E`. The fiber over `D` of the left fibration `{C} ×⃗_C C → C` is `Hom_C(C,
D)`, and the fiber over `D` of the right fibration `C ×⃗_C {E} → C` is `Hom_C(D, E)` (Part
InfinityCategoryFoundations §10.3, tag 01KQ). The composition law `∘ : Hom_C(D, E) × Hom_C(C, D) → Hom_C(C, E)`
(Part InfinityCategoryFoundations §10.4, tag 01PQ), a morphism of `hKan`, is represented by a map given by
parametrized covariant transport for `{C} ×⃗_C C → C`, and by a map given by parametrized contravariant transport
for `C ×⃗_C {E} → C`. The route (Kerodon's): a section of the trivial Kan fibration `Hom_C(C, D, E) → Hom_C(D, E) ×
Hom_C(C, D)` gives a map `Hom_C(D, E) × Hom_C(C, D) × Δ[1] → {C} ×⃗_C C` by restricting 2-simplices along the
degeneracy `Δ[1] × Δ[1] → Δ[2]`, `(i, j) ↦ i(1 + j)`; it is a witness since every edge of the total space of a left
fibration is cocartesian (§1.3.9).

*Needs:* §1.3.9, §7.3.1, §7.3.2, §7.3.4; Part InfinityCategoryFoundations §10.3 (tag 01KQ), §10.4 (tags
01PG, 01PQ).

**7.3.6.** Prove that parametrized transport is compatible with composition (Kerodon, Prop. 5.2.8.8, tag 02GU). Let
`U : E → C` be a cocartesian fibration of ∞-categories, `C`, `D`, `E` objects of `C`, and `F : Hom_C(C, D) × E_C →
E_D`, `G : Hom_C(D, E) × E_D → E_E`, `H : Hom_C(C, E) × E_C → E_E` maps given by parametrized covariant transport.
Then the two morphisms `Hom_C(D, E) × Hom_C(C, D) × E_C → E_E` of `hQCat` given by `G ∘ (id × F)` and by `H ∘ (∘ ×
id)`, with `∘` the composition law of `C`, are equal. The route (Kerodon's): over `K = Hom_C(C, D, E) × E_C` both
composites are ends of `U`-cocartesian lifts of homotopies `K × Δ[1] → C` along the long edge with the same initial
value (the first by composing two cocartesian lifts, using that cocartesian edges are closed under composition,
§1.3.7); conclude by §3.1.5 and the fact that `Hom_C(C, D, E) → Hom_C(D, E) × Hom_C(C, D)` is a trivial Kan
fibration.

*Needs:* §1.3.7, §3.1.5, §7.3.2; Part InfinityCategoryFoundations §10.4 (tags 01PG, 01PK, 01PQ).

**7.3.7.** Construct the `hKan`-enriched category `hQCat` (the enrichment used in Kerodon, Construction 5.2.8.9,
tag 02GW). Its objects are the ∞-categories in `SSet.{u}`; the morphism object from `A` to `B` is the Kan complex
`Fun(A, B)^≃` regarded as an object of `hKan`; composition and units are the classes of the maps induced on cores
by composition of functors and by the identities. This is a category enriched over `hKan` with its cartesian
monoidal structure (Part InfinityCategoryFoundations §1.1, tag 00TY), realized as Mathlib's `EnrichedCategory`; it
is obtained from Tau Ceti's simplicial category `SSet.CatInftyΔ` of ∞-categories with cores of function complexes
by applying the product-preserving functor from Kan complexes to `hKan`. API: the underlying ordinary category,
with morphism sets `π₀(Fun(A, B)^≃)`, is `hQCat` (Part InfinityCategoryFoundations §7.9, tag 01DR); the full
enriched subcategory on the Kan complexes is `hKan` with its self-enrichment by `Fun(X, Y)`; a morphism `K → Fun(A,
B)^≃` of `hKan` is the same as an isomorphism class of objects of `Fun(K × A, B)` when `K` is a Kan complex; the
automorphism `A ↦ Aᵒᵖ` is enriched.

*Needs:* Tau Ceti `SSet.CatInftyΔ`, `SSet.CoreEnriched`, `SSet.core`; Mathlib
`CategoryTheory.EnrichedCategory`; Part InfinityCategoryFoundations §1.1 (tag 00TY), §7.9 (tag 01DR).

**7.3.8.** Construct the enriched homotopy transport representation (Kerodon, Construction 5.2.8.9, tag 02GW). Let
`U : E → C` be a cocartesian fibration of ∞-categories, and regard `hC` as an `hKan`-enriched category with
morphism objects `Hom_C(C, D)` (Part InfinityCategoryFoundations §10.4, tag 01PV). There is a unique
`hKan`-enriched functor `hTr_{E/C} : hC → hQCat` with `hTr_{E/C}(C) = E_C` and whose map on morphism objects
`Hom_C(C, D) → Fun(E_C, E_D)^≃` is the class of the diagram determined by parametrized covariant transport
(§7.3.2). API:
- its underlying functor of ordinary categories is the homotopy transport representation of §3.3.2;
- if `U` is a left fibration it takes values in the enriched subcategory `hKan` (Kerodon, Variant 5.2.8.11, tag 02RW).
  The route: units by §3.1.3 (transport along a degenerate edge is the identity; Kerodon, Example 5.2.2.5, tag 019P),
  composition by §7.3.6; the diagram `Hom_C(C, D) → Fun(E_C, E_D)` lands in the core because `Hom_C(C, D)` is a Kan
  complex.

*Needs:* §3.1.3, §3.3.2, §7.3.2, §7.3.6, §7.3.7; Part InfinityCategoryFoundations §10.4 (tag 01PV).

**7.3.9.** Prove functoriality and base change for the enriched representation (Kerodon, Remark 5.2.8.10, tag
02RU). Let `G : E → E′` be a functor over `Ḡ : C → C′` between cocartesian fibrations of ∞-categories which carries
`U`-cocartesian morphisms to `U′`-cocartesian morphisms. Then the classes of the functors `G_C : E_C → E′_{Ḡ(C)}`
form an `hKan`-enriched natural transformation from `hTr_{E/C}` to `hTr_{E′/C′} ∘ hḠ`; it is an isomorphism of
enriched functors when the square is a pullback. The route: §7.3.3.

*Needs:* §7.3.3, §7.3.8.

**7.3.10.** Construct the enriched homotopy transport representation of a cartesian fibration (Kerodon, Variant
5.2.8.12, tag 02GX). Let `U : E → C` be a cartesian fibration of ∞-categories. There is a unique `hKan`-enriched
functor `hTr_{E/C} : (hC)ᵒᵖ → hQCat` with `hTr_{E/C}(C) = E_C` and whose map on morphism objects
`Hom_C(C, D) → Fun(E_D, E_C)^≃` is given by parametrized contravariant transport (§7.3.4). Its underlying functor is that of
§3.3.6; it takes values in `hKan` when `U` is a right fibration; it corresponds to the enriched representation of
`Uᵒᵖ` under `A ↦ Aᵒᵖ`. The route: §7.3.8 for `Uᵒᵖ`.

*Needs:* §3.3.6, §7.3.4, §7.3.7, §7.3.8.

**7.3.11.** Prove that corepresentable and representable enriched functors are transport representations (Kerodon,
Example 5.2.8.13, tag 02GY). Let `C` be an ∞-category. For every object `C` the corepresentable `hKan`-enriched
functor `D ↦ Hom_C(C, D)` on `hC` is the enriched homotopy transport representation of the left fibration `{C} ×⃗_C
C → C`, and for every object `D` the representable `hKan`-enriched functor `C ↦ Hom_C(C, D)` on `(hC)ᵒᵖ` is that of
the right fibration `C ×⃗_C {D} → C`. The route: §7.3.5.

*Needs:* §7.3.5, §7.3.8, §7.3.10.

### 7.4 Oriented fiber products, path fibrations and cocartesian direct images

For morphisms `F₀ : C₀ → C` and `F₁ : C₁ → C` the oriented fiber product `C₀ ×⃗_C C₁` is
`C₀ ×_{Fun({0}, C)} Fun(Δ[1], C) ×_{Fun({1}, C)} C₁` (Part InfinityCategoryFoundations §10.3, tag 01KF).

**7.4.1.** Prove the criterion for cocartesian edges of arrow objects (Kerodon, Lemma 5.3.7.1, tag 0475). Let `U :
C → D` be an inner fibration, `e` an edge of `Fun(Δ[1], C)` and `V : Fun(Δ[1], C) = C ×⃗_C C → C ×⃗_D C` the map
induced by `U`. If `ev₀(e)` is `U`-cocartesian then `e` is `V`-cocartesian, and if `ev₁(e)` is `U`-cartesian then
`e` is `V`-cartesian. The route (Kerodon's): a lifting problem for `Λ[n, 0] ⊆ Δ[n]` against `V` is a lifting
problem against `U` for the inclusion into `Δ[n] × Δ[1]` of the union of `Λ[n, 0] × Δ[1]` and `Δ[n] × ∂Δ[1]`,
solved simplex by simplex along the standard filtration of the prism, the last step being a horn `Λ[n + 1, 0]`
whose initial edge is `ev₀(e)` (§1.1.2).

*Needs:* §1.1.2; Part InfinityCategoryFoundations §10.3 (tag 01KF).

**7.4.2.** Prove that oriented fiber products of cocartesian fibrations are cocartesian fibrations (Kerodon, Prop.
5.3.7.2, tag 0477). Consider cocartesian fibrations `U₀ : C₀ → D₀`, `U : C → D`, `U₁ : C₁ → D₁` and morphisms `F₀ :
C₀ → C`, `F₁ : C₁ → C` over `G₀ : D₀ → D`, `G₁ : D₁ → D`, such that `F₀` carries `U₀`-cocartesian edges to
`U`-cocartesian edges. Then `V : C₀ ×⃗_C C₁ → D₀ ×⃗_D D₁` is a cocartesian fibration, and an edge is
`V`-cocartesian if and only if its images in `C₀` and `C₁` are `U₀`-cocartesian and `U₁`-cocartesian. Dually for
cartesian fibrations, with the hypothesis on `F₁`. The route (Kerodon's): `V` is an inner fibration (Part
InfinityCategoryFoundations §5.2, tag 01BT); edges with cocartesian components are `V`-cocartesian by §7.4.1, base
change and composition (§1.1.1); lifts are built from cocartesian lifts in `C₀`, `C₁` and a filler in `C`; the
converse by §1.2.9 and §1.2.4.

*Needs:* §1.1.1, §1.2.4, §1.2.7, §1.2.9, §7.4.1; Part InfinityCategoryFoundations §5.2 (tag 01BT), §10.3 (tag
01KF).

**7.4.3.** Prove that the projections of an oriented fiber product are fibrations (Kerodon, Cor. 5.3.7.3, tag 0478;
Ex. 5.3.7.6, tag 01UU; HTT, Cor. 2.4.7.12, p. 143). Let `F₀ : C₀ → C` and `F₁ : C₁ → C` be morphisms of simplicial
sets with projections `π : C₀ ×⃗_C C₁ → C₀` and `π′ : C₀ ×⃗_C C₁ → C₁`. (1) If `C₀` and `C` are ∞-categories, `π′`
is a cocartesian fibration, and an edge `e` is `π′`-cocartesian if and only if `π(e)` is an isomorphism of `C₀`.
(2) If `C₁` and `C` are ∞-categories, `π` is a cartesian fibration, and `e` is `π`-cartesian if and only if `π′(e)`
is an isomorphism of `C₁`. In particular for an ∞-category `C`, `ev₁ : Fun(Δ[1], C) → C` is a cocartesian fibration
and `ev₀ : Fun(Δ[1], C) → C` is a cartesian fibration. The route: §7.4.2 with `D₀ = D = Δ[0]`, `D₁ = C₁` and `U₁ =
id`.

*Needs:* §1.1.3, §7.4.2.

**7.4.4.** Prove that restriction from a cone is a cocartesian fibration (Kerodon, Cor. 5.3.7.4, tag 06MA; Cor.
5.3.7.5, tag 02VW). Let `U : E → C` be a cocartesian fibration of ∞-categories and `K` a simplicial set. Then
`V : Fun(K^◁, E) → Fun(K, E) ×_{Fun(K, C)} Fun(K^◁, C)` is a cocartesian fibration, and a morphism of `Fun(K^◁, E)` is
`V`-cocartesian if and only if its value at the cone point is `U`-cocartesian. In particular for an ∞-category `C`,
restriction `Fun(K^◁, C) → Fun(K, C)` is a cocartesian fibration whose cocartesian morphisms are those with
invertible value at the cone point, and `Fun(K^▷, C) → Fun(K, C)` is a cartesian fibration whose cartesian
morphisms are those with invertible value at the cone point. The route (Kerodon's): the blunt join `Δ[0] ⋄ K` gives
`Fun(Δ[0] ⋄ K, E) ≅ E ×⃗_{Fun(K, E)} Fun(K, E)` (Part InfinityCategoryFoundations §10.3, tag 05YH), to which §7.4.2
applies with §1.4.4; transfer along the categorical equivalence `Δ[0] ⋄ K → K^◁` using §2.2.3 and Part
InfinityCategoryFoundations §7.2 (tag 01F1), §8.2 (tag 01HJ).

*Needs:* §1.1.3, §2.2.3, §1.4.4, §7.4.2; Part InfinityCategoryFoundations §7.2 (tags 01F1, 01H7), §8.2 (tag 01HJ),
§10.2 (tag 01HR), §10.3 (tag 05YH).

**7.4.5.** Prove that covariant transport for the path fibration is composition (Kerodon, Prop. 5.3.7.7, tag 05PK).
Let `C` be an ∞-category and `f : X → Y` a morphism. The square formed by the composition functor `C_{/X} → C_{/Y}`
(Part InfinityCategoryFoundations §5.6, tag 04Q4), the slice diagonal equivalences `C_{/X} → C ×⃗_C {X}` and
`C_{/Y} → C ×⃗_C {Y}` (Part InfinityCategoryFoundations §10.3, tag 02VT), and the covariant transport functor
`f_! : C ×⃗_C {X} → C ×⃗_C {Y}` of the cocartesian fibration `ev₁ : Fun(Δ[1], C) → C` commutes up to isomorphism. The
route (Kerodon's): both functors are obtained by inverting a trivial Kan fibration, `C_{/f} → C_{/X}` and its
analogue for `Fun(Δ[1], C) ×⃗_{Fun(Δ[1], C)} {f}`, and the diagonal maps compare the two spans.

*Needs:* §3.1.3, §3.1.6, §7.4.3; Tau Ceti `SSet.slice.rlp_map_of_leftAnodyneExtensions`; Part
InfinityCategoryFoundations §5.6 (tag 04Q4), §10.3 (tag 02VT).

**7.4.6.** Define direct images and cocartesian direct images (Kerodon, Not. 5.3.7.9, tag 02UH; Rem. 5.3.7.10, tag
02UJ). Let `U : D → C` and `V : E → D` be morphisms of simplicial sets. The direct image is
`Res_{D/C}(E) = C ×_{Fun(D/C, D)} Fun(D/C, E)`, the fiber product along the section of `Fun(D/C, D) → C` classifying `id_D`; its
vertices are pairs `(C, F)` with `F : D_C → E_C` a section of `V_C`. API: for every `C′ → C` there is a natural
isomorphism `Fun_{/C}(C′, Res_{D/C}(E)) ≅ Fun_{/D}(C′ ×_C D, E)`; the fiber over `C` is `Fun_{/D_C}(D_C, E_C)`. If
`V` is a cocartesian fibration, `Res^{CCart}_{D/C}(E)` is the full simplicial subset spanned by the pairs `(C, F)`
with `F` carrying every edge of `D_C` to a `V_C`-cocartesian edge; its fiber over `C` is
`Fun^{CCart}_{/D_C}(D_C, E_C)` (§4.1.2).

*Needs:* §4.1.2; Part InfinityCategoryFoundations §8.3 (tags 046N, 02TP).

**7.4.7.** Prove that direct images are cocartesian fibrations (Kerodon, Prop. 5.3.7.11, tag 02UK). Let `V : E → D`
be a cocartesian fibration and `U : D → C` a cartesian fibration of simplicial sets. Then: (1) `π : Res_{D/C}(E) → C`
is a cocartesian fibration; (2) if `e : X → Y` is `π`-cocartesian and `X` lies in `Res^{CCart}_{D/C}(E)`, so
does `Y`; (3) `π` restricts to a cocartesian fibration `Res^{CCart}_{D/C}(E) → C`; (4) an edge of
`Res^{CCart}_{D/C}(E)` is cocartesian for the restriction if and only if it is `π`-cocartesian. The route
(Kerodon's): (1) is the dual of §6.1.5 applied to `Fun(D/C, E) → Fun(D/C, D)` and base change; (2) from the
description of cocartesian edges in §6.1.5 and §1.2.4; (3), (4) from §1.3.12.

*Needs:* §1.2.4, §1.3.3, §1.3.12, §6.1.5, §7.4.6.

**7.4.8.** Prove the universal property of cocartesian direct images (Kerodon, Prop. 5.3.7.12, tag 02UL). Let `V :
E → D` be a cocartesian fibration, `U : D → C` a cartesian fibration and `W : C′ → C` a cocartesian fibration of
simplicial sets. Then the isomorphism `Fun_{/C}(C′, Res_{D/C}(E)) ≅ Fun_{/D}(C′ ×_C D, E)` of §7.4.6 restricts to
an isomorphism `Fun^{CCart}_{/C}(C′, Res^{CCart}_{D/C}(E)) ≅ Fun^{CCart}_{/D}(C′ ×_C D, E)`. The route (Kerodon's):
compare vertices using the description of cocartesian edges in §7.4.7 and the two-out-of-three property §1.3.7.

*Needs:* §1.3.7, §4.1.2, §7.4.6, §7.4.7.

**7.4.9.** Prove the universal property of the oriented fiber product `C ×⃗_D D` (Kerodon, Thm 5.3.7.8, tag 037Z). Let
`F : C → D` be a functor of ∞-categories, `π : C ×⃗_D D → D` the projection to the second factor and
`δ : C → C ×⃗_D D` the diagonal. For every cocartesian fibration `U : E → D`, precomposition with `δ` is a trivial Kan
fibration `Fun^{CCart}_{/D}(C ×⃗_D D, E) → Fun_{/D}(C, E)`. The route (Kerodon's): the map is an isofibration (§1.3.5;
Part InfinityCategoryFoundations §7.10, tag 02VQ), so it suffices to show that it is an equivalence (Part
InfinityCategoryFoundations §7.6, tag 01G7). Write `C ×⃗_D D = C ×_D Fun(Δ[1], D)` with `ev₀ : Fun(Δ[1], D) → D` a
cartesian fibration (§7.4.3); by §7.4.8 the source is `Fun^{CCart}_{/D}(…)` into a cocartesian direct image, which
reduces the claim, by §2.3.10 and §7.4.7, to the fibers: for each object `D`, evaluation at `id_D` is a trivial Kan
fibration from cocartesian maps out of the left fibration `{D} ×⃗_D D → D` to the fiber `E_D` (§4.1.8, `id_D` being
initial; Part InfinityCategoryFoundations §11.3, tag 02J2).

*Needs:* §1.3.5, §2.3.10, §4.1.8, §7.4.3, §7.4.7, §7.4.8; Part InfinityCategoryFoundations §7.6 (tag 01G7), §7.10 (tag
02VQ), §10.3 (tags 01KF, 01KQ), §11.3 (tag 02J2).

### 7.5 Minimal inner fibrations and minimal models

**7.5.1.** Define minimal inner fibrations (Kerodon, Def. 5.3.8.1, tag 05PN; HTT, Def. 2.3.3.1, p. 101). An inner
fibration `U : E → C` of simplicial sets is minimal when for every simplex `σ : Δ[n] → C` the fiber product `E_σ =
Δ[n] ×_C E` is a minimal ∞-category (Part InfinityCategoryFoundations §8.1, tag 03T2). API:
- an inner fibration of ∞-categories with minimal source is minimal (Kerodon, Ex. 5.3.8.2, tag 05PP); an ∞-category
  `E` over `Δ[n]` is a minimal inner fibration if and only if `E` is minimal, in particular `E` is minimal if and
  only if `E → Δ[0]` is (Kerodon, Ex. 5.3.8.3, tag 05PQ);
- pullbacks of minimal inner fibrations are minimal, and the converse holds for pullback along a surjective
  morphism (Kerodon, Rem. 5.3.8.4, tag 05PR);
- HTT's condition: `U` is minimal if and only if two simplices `σ, σ′ : Δ[n] → E` with the same boundary and the
  same image in `C`, which are isomorphic relative to `∂Δ[n]` in `Fun_{/C}(Δ[n], E)` (Part
  InfinityCategoryFoundations §8.1, tag 0575), are equal;
- minimal inner fibrations are not closed under composition (Kerodon, Warning 5.3.8.5, tag 05PS; see Examples).

*Needs:* Tau Ceti `SSet.ihomOver`; Part InfinityCategoryFoundations §8.1 (tags 0575, 03T2, 03T6, 03T7).

**7.5.2.** Prove that equivalences of minimal fibrations are isomorphisms (Kerodon, Rem. 5.3.8.6, tag 05PT). Let `F
: E′ → E` be a morphism over `C` between minimal inner fibrations. Then `F` is an equivalence of inner fibrations
over `C` if and only if it is an isomorphism of simplicial sets. The route: §2.3.4 (4) reduces to simplices of `C`,
where equivalences of minimal ∞-categories are isomorphisms (Part InfinityCategoryFoundations §8.1, tag 03TC).

*Needs:* §2.3.4, §7.5.1; Part InfinityCategoryFoundations §8.1 (tag 03TC).

**7.5.3.** Prove that weighted nerves of minimal ∞-categories are minimal (Kerodon, Prop. 5.3.8.7, tag 05PU; Cor.
5.3.8.8, tag 05PV). Let `F : C ⥤ SSet` be a diagram such that every `F(C)` is a minimal ∞-category. Then `N^F(C) →
N(C)` is a minimal inner fibration, and if `C` is a partially ordered set, `N^F(C)` is a minimal ∞-category. The
route (Kerodon's): for a partially ordered set, two simplices `(σ, τ)`, `(σ′, τ′)` isomorphic relative to the
boundary have `σ = σ′`, and the isomorphism restricts to one between `τ_n` and `τ′_n` in `F(C_n)` relative to the
boundary, so they agree by §4.2.14; the general case by base change to simplices (§4.2.11).

*Needs:* §4.2.11, §4.2.14, §4.2.16, §7.5.1; Part InfinityCategoryFoundations §8.1 (tags 0575, 03T2).

**7.5.4.** Prove the structure of minimal cocartesian fibrations over a simplex (Kerodon, Cor. 5.3.8.9, tag 05PW).
For a cocartesian fibration of ∞-categories `U : E → Δ[n]` the following are equivalent: (1) `E` is minimal; (2)
`U` is a minimal inner fibration; (3) `E` is isomorphic to `N^F([n])` for a diagram `F : [n] ⥤ SSet` of minimal
∞-categories. The route (Kerodon's): (1) ⇔ (2) is §7.5.1 and (3) ⇒ (1) is §7.5.3. For (1) ⇒ (3) build `F` by
induction on `n` from the fibers and transport functors, using that `E` is equivalent over `Δ[n]` to a weighted
nerve (§4.3.12), that the diagram can be chosen with minimal values (Part InfinityCategoryFoundations §8.1, tag
03TF), and §7.5.2.

*Needs:* §4.3.12, §7.5.1, §7.5.2, §7.5.3; Part InfinityCategoryFoundations §8.1 (tags 03TC, 03TF).

**7.5.5.** Prove the local triviality of minimal Kan fibrations (Kerodon, Cor. 5.3.8.10, tag 05PX). A Kan fibration
`U : E → C` is minimal if and only if for every simplex `σ : Δ[n] → C` the fiber product `E_σ` is isomorphic over
`Δ[n]` to `Δ[n] × X` for a minimal Kan complex `X`. The route (Kerodon's): "if" by §7.5.3 for a constant diagram.
"Only if": by §7.5.4, `E_σ ≅ N^F([n])` with `F` a diagram of minimal Kan complexes whose transition maps are
homotopy equivalences (§4.2.19, §3.3.7), hence isomorphisms (Part InfinityCategoryFoundations §8.1, tag 03TC), so
`F` is isomorphic to a constant diagram.

*Needs:* §3.3.7, §4.2.19, §7.5.3, §7.5.4; Part InfinityCategoryFoundations §8.1 (tags 03T9, 03TC).

**7.5.6.** Prove the existence of minimal models (Kerodon, Prop. 5.3.8.11, tag 05PY; HTT, Prop. 2.3.3.8, p. 103).
Let `U : E → C` be an inner fibration of simplicial sets. Then there is a simplicial subset `E₀ ⊆ E` such that
`U|_{E₀} : E₀ → C` is a minimal inner fibration and the inclusion `E₀ ⊆ E` is an equivalence of inner fibrations
over `C`. Consequently for every `T → C` the inclusion `E₀ ×_C T ⊆ E ×_C T` is a categorical equivalence. The route
(Kerodon's): choose, by induction on `n`, a set of representatives of the nondegenerate `n`-simplices of `E` with
boundary in `E₀` modulo isomorphism relative to the boundary over `C`; the resulting `E₀` is minimal over every
simplex, and a retraction `E → E₀` over `C` with an isomorphism to the identity is built skeleton by skeleton
(Zorn's lemma on partially defined retractions), using Part InfinityCategoryFoundations §7.2 (tag 01NY) over
simplices; compare with the absolute case, Part InfinityCategoryFoundations §8.1 (tags 03T9, 03TF).

*Needs:* §2.3.1, §2.3.2, §7.5.1; Part InfinityCategoryFoundations §7.2 (tag 01NY), §8.1 (tags 0575, 03T9, 03TF).

**7.5.7.** Prove the uniqueness of minimal models (Kerodon, Rem. 5.3.8.12, tag 05PZ). In the situation of §7.5.6,
if `E₁ ⊆ E` is another simplicial subset with the two properties, then `E₀` and `E₁` are isomorphic over `C`; more
precisely the restriction to `E₀` of a homotopy inverse `E → E₁` of the inclusion is an isomorphism `E₀ ≅ E₁` over
`C`. The route: §2.3.1 (two out of three) and §7.5.2.

*Needs:* §2.3.1, §7.5.2, §7.5.6.

**7.5.8.** Prove the smallness of total spaces (Kerodon, Prop. 4.9.8.10, tag 05PE). Let `λ` be an uncountable
cardinal with cofinality `κ = cf(λ)` and `U : E → C` an inner fibration of simplicial sets. If `C` is `κ`-small and
`U` is essentially `λ`-small (Part InfinityCategoryFoundations §14.4, tag 047B), then `E` is essentially `λ`-small.
The route (Kerodon's): by §7.5.6 and §2.3.2 one may assume `U` minimal; then every `E_σ` is a minimal ∞-category
which is essentially `λ`-small, hence `λ`-small (Part InfinityCategoryFoundations §14.2, tag 06T4), and a
simplicial set over a `κ`-small base with `λ`-small pullbacks to simplices is `λ`-small (Part
InfinityCategoryFoundations §14.1, tag 05P6).

*Needs:* §2.3.2, §7.5.1, §7.5.6; Part InfinityCategoryFoundations §14.1 (tag 05P6), §14.2 (tag 06T4), §14.4 (tag
047B).

**7.5.9.** Prove the smallness of ∞-categories of sections (Kerodon, Variant 4.9.8.11, tag 05PF). Let `λ` be an
uncountable cardinal with exponential cofinality `κ = ecf(λ)` (Part InfinityCategoryFoundations §14.0, tag 03RT) and
`U : E → C` an inner fibration of simplicial sets. If `C` is `κ`-small and `U` is essentially `λ`-small, then the
∞-category of sections `Fun_{/C}(C, E)` is essentially `λ`-small. The route (Kerodon's): replace `U` by a minimal
model (§7.5.6), which changes `Fun_{/C}(C, E)` by an equivalence (§2.3.4); then `E` is `λ`-small as in §7.5.8,
`Fun(C, E)` is `λ`-small (Part InfinityCategoryFoundations §14.1, tag 03SG) and so is its simplicial subset
`Fun_{/C}(C, E)`.

*Needs:* §2.3.4, §7.5.6, §7.5.8; Part InfinityCategoryFoundations §14.0 (tag 03RT), §14.1 (tag 03SG).

### Examples

- For a simplicial set `X`, regarded as a functor `SimplexCategoryᵒᵖ ⥤ Type u`, the contravariant category of
  elements `(X.Elements)ᵒᵖ` is the category of simplices of `X`, whose objects are pairs `([n], σ ∈ X_n)` (Kerodon,
  Example 5.2.6.4, tag 01QB). For a representable presheaf `h_X` on a category `C` it is `Over X`, not its opposite
  (Kerodon, Example 5.2.6.5, tag 01QC).
- For a covering map `X → S` of topological spaces, the homotopy transport representation of `Sing(X) → Sing(S)` is
  the monodromy functor on the fundamental groupoid of `S` (Kerodon, Example 5.2.0.5, tag 027T; §7.2.6).
- For `C = N({0 < 1, 0 < 1′})`, `ev₀ : Fun(Δ[1], C) → C` is a cartesian fibration and not a cocartesian
  fibration.
- The covering map from the nerve of the contractible groupoid on `ℤ/2` to the nerve of the group `ℤ/2` is a
  minimal Kan fibration, and its target is a minimal Kan complex, but its source is not minimal: minimal inner
  fibrations are not closed under composition (Kerodon, Warning 5.3.8.5, tag 05PS).

### Dependencies

The layer uses Mathlib's categories of elements, covering maps, fundamental groupoid, `TopCat.toSSet` and enriched
categories, and Tau Ceti's classification of covering spaces by monodromy, `SSet.CatInftyΔ`, `SSet.CoreEnriched`,
`SSet.ihomOver` and `SSet.slice.rlp_map_of_leftAnodyneExtensions`. From this Part it uses cartesian edges and
fibrations and exponentiation (§1.1 to §1.4), the fiberwise equivalence theorem and equivalences over a base (§2.2,
§2.3), covariant transport and the homotopy transport representation (§3.1, §3.3), transport representations, the
weighted nerve and the classification over `N(C)` (§4.1, §4.2, §4.3) and relative exponentials (§6.1). From Part
InfinityCategoryFoundations it uses Kan complexes, covering maps and `hKan` (§1.1), the comparison of `h Sing(S)` with
the fundamental groupoid (§2.0.2), covering functors (§4.1), inner, left and right fibrations, covering maps and
slices (§5.2, §5.3, §5.6), natural isomorphisms, the Joyal model structure, `hQCat` and further properties of
isofibrations (§7.2, §7.6, §7.9, §7.10), minimal ∞-categories, categorical squares and relative exponentiation (§8.1,
§8.2, §8.3), morphism spaces, the blunt join, oriented fiber products and the composition law (§10.1, §10.2, §10.3,
§10.4), initial objects (§11.3), and exponential cofinality, small and essentially small simplicial sets and size
conditions on inner fibrations (§14.0, §14.1, §14.2, §14.4).

## Downstream consumers

- GeneralizedCohomology §2.11, in its paragraph on the quasicategorical statements of InfinityCategoryTheory, cites
  the morphism-space criterion for cartesian edges (§1.2.1), the fiberwise equivalence theorem (§2.2.3), base change
  and composition of cartesian fibrations (§1.3.3, §1.3.11), the marked anodyne extensions (§5.2.2 to §5.2.7), the
  cocartesian and cartesian model structures over every marked base (§5.3.1, §5.3.2), the base `Δ[0]` with the
  comparison to the Joyal model structure (§5.5.2) and the simplicial enrichment (§5.4.5).
- Part Straightening uses:
  - cartesian and cocartesian edges and fibrations, locally cartesian edges and exponentiation (§1.1 to §1.4),
    locally cartesian fibrations, fiberwise equivalence and equivalences over a base (§2.1 to §2.3), covariant
    transport and the homotopy transport representation (§3.1, §3.3), and categories of elements, covering maps and
    parametrized transport (§7.1 to §7.3);
  - strict transport, the weighted nerve, the classification over a category and relative exponentials (§4.1, §4.2,
    §4.3, §6.1); Part Straightening §5.1.3 cites the comparison of the weighted nerve with the nerve of the
    Grothendieck construction (§4.2.17 (a)); its classification of cocartesian fibrations over an arbitrary base
    generalizes §4.3.12, and its construction of `QC` uses the enriched transport representation of §7.3;
  - for the universal cocartesian fibration, marked simplicial sets and their local cartesian closedness (§5.1,
    §5.1.4), marked left fibrations and the pushout-products of marked left anodyne maps with monomorphisms (§5.2,
    §5.2.4), the cocartesian model structure over a marked base and its mapping objects (§5.3, §5.4), the pullback
    of cellular marked right anodyne extensions (§6.2.2) and the extension of equivalences (§6.2.6);
  - the extension of cocartesian fibrations along monic categorical equivalences (§6.3.1), cited in Part
    Straightening §6.2.3, §6.8.2 and §6.9.6;
  - the isofibration statement (§6.3.3), cited in Part Straightening §6.2.4 and §7.1.13;
  - exponentiability, the comparison of equivalences and the extension of morphisms (§6.3.4, §6.3.5, §6.3.7), cited
    in Part Straightening §6.4.2.
- Parts AdjunctionsAndLocalizations, LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable of the
  family are planned. They use covariant and contravariant transport (§3.1, §3.3), relative joins (§3.2), homotopy
  colimits of simplicial sets and weighted nerves (§4.2, §4.3), relative exponentials (§6.1), path fibrations and
  cocartesian direct images (§7.4), minimal fibrations (§7.5) and the model structures of §5.3.

## Scope and ownership

This roadmap owns cartesian and cocartesian edges and fibrations of simplicial sets and their transport, the
classification of cocartesian fibrations over the nerve of a category by diagrams of ∞-categories, the theory of
marked simplicial sets and of the cocartesian and cartesian model structures, and the extension, isofibration,
exponentiability, equivalence and smallness statements for cocartesian fibrations over an arbitrary simplicial set
(§6.3; Kerodon, Prop. 5.6.7.2, tag 029E; Cor. 5.6.7.5, tag 029G; Cor. 5.6.7.6, tag 029H), which it proves from the
model structure.

The following is in the libraries and is used through the supplier contracts below, not specified
again:
- cartesian and cocartesian edges and fibrations (`SSet.Edge.IsCartesian`, `SSet.Edge.IsCoCartesian`,
  `SSet.CartesianFibration`, `SSet.CoCartesianFibration`), with stability under isomorphisms, base change and
  composition, the horn criterion in both directions, the criterion by right-pinched morphism spaces, the
  comparison with strongly cocartesian morphisms of categories, and the uniqueness of cocartesian lifts;
- the witness structure `SSet.CoCartesianTransport` for covariant transport, with base change and uniqueness;
- maps over a base `SSet.ihomOver`, maps preserving cocartesian edges `SSet.coCartesianFunctors`, cocartesian
  sections `SSet.coCartesianSections`;
- marked simplicial sets `TauCeti.MarkedSSet` with `flat`, `sharp`, their adjunctions, limits, colimits,
  products, the absolute mapping simplicial sets, and HTT's marked anodyne morphisms
  `MarkedSSet.markedAnodyneExtensions`;
- the classification of covering spaces by monodromy,
  `TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`.

Boundary with GeneralizedCohomology. GeneralizedCohomology §2.11, in its units "Unmarked straightening and the
categorical model" and "Marked fibrations and Kan extensions", plans some statements of this roadmap as steps
towards straightening. They are stated here as follows, each with how it differs from GeneralizedCohomology §2.11:
- the morphism-space criterion for cartesian edges (§1.2.1) and the fiberwise equivalence theorem (§2.2.3): the
  same statements, for inner fibrations and isofibrations of ∞-categories, with the morphism spaces and homotopy
  pullback squares of Part InfinityCategoryFoundations;
- base change and composition of cartesian fibrations with the description of their cartesian edges (§1.3.3,
  §1.3.11): the fibration clauses are Tau Ceti's and are cited, the targets here are the clauses on cartesian
  edges;
- the cocartesian and cartesian model structures (§5.3.1, §5.3.2): constructed over every marked base `B⁺`, not
  only over `S^♯`, as instances of the cylinder theorem of ModelCategoryTheory, Part CylinderModelStructures, with
  the cofibrations, fibrant objects, fibrations between fibrant objects and weak equivalences stated;
- the marked anodyne extensions (§5.2.2 to §5.2.7): both handednesses, defined from the cylinder `(Δ[1])^♯ × −`
  and identified with Tau Ceti's `MarkedSSet.markedAnodyneExtensions` for the right-handed one;
- the base `Δ[0]` and the comparison with the Joyal model structure (§5.5.2): the Joyal model structure is that of
  Part InfinityCategoryFoundations §7.6.1 and is not constructed here;
- the simplicial enrichment (§5.4.5): the same statement, `K ↦ K^♯ × −` over the Kan–Quillen structure.
Straightening, rigidification and the comparison with simplicial categories are not stated here.

Boundaries with the other Parts of the family:
- Part InfinityCategoryFoundations owns Kan complexes, inner, left and right fibrations, joins and slices,
  isomorphisms and isofibrations, the Joyal model structure, equivalences, the covariant and contravariant
  model structures, morphism spaces, truncations, fully faithful functors and size conditions, including the
  homotopy coherent nerve and `hKan`. The smallness of total spaces and of ∞-categories of sections of inner
  fibrations (§7.5.8, §7.5.9) is owned here.
- Part Straightening owns ∞-bicategories, `QC`, the classification of cocartesian fibrations over an arbitrary base
  and the universal cocartesian fibration. The comparison of the weighted nerve with the nerve of the Grothendieck
  construction (§4.2.17 (a)) is owned here and cited by Part Straightening §5.1.3. Part Straightening cites §6.3.1,
  §6.3.3, §6.3.4, §6.3.5 and §6.3.7 of this roadmap, and Part Straightening §6.3 owns the extension of morphisms of
  cocartesian fibrations over `Δ[n]` along the outer horns `Λ[n, 0]` and `Λ[n, n]`, under the hypothesis that the
  restriction of one of the two fibrations over the edge `0 → 1` (respectively `n − 1 → n`) is also a cartesian
  fibration with the same cartesian and cocartesian edges (Cisinski–Nguyen, Thm 2.9 and Thm 2.11).
- The following statements are outside this roadmap and belong to planned Parts of the family: that locally
  cartesian edges of a cocartesian fibration are cartesian (Kerodon, Lemma 6.2.5.6, tag 05Q8), which is not used
  here, to Part AdjunctionsAndLocalizations; relative exponentials along arbitrary exponentiable fibrations (Kerodon
  §7.3.7) and the description of the homotopy colimit for the Joyal model structure as a localization of
  `holim→(F)` (Kerodon §7.5), to Part LimitsAndKanExtensions.
- The ModelCategoryTheory family owns the small object argument, Quillen functors, homotopy colimit cocones,
  projective model structures, the diagonal of the simplicial replacement, the theorem producing a model structure
  from an exact cylinder and a class of anodyne extensions, and the Kan–Quillen model structure.

## Exact supplier contracts

### From Mathlib

- `SSet.Quasicategory`, `SSet.KanComplex`, `SSet.InnerFibration`, `SSet.quasicategory_of_innerFibration`,
  `SSet.innerAnodyneExtensions`, `SSet.Subcomplex`, `SSet.Edge`, `SSet.Edge.map`, `SSet.Edge.mk'`,
  `SSet.Edge.CompStruct`, `SSet.rlp_monomorphisms`, `CategoryTheory.IsPullback`. Check: `SSet.Edge x y` is an
  edge from `x` to `y`, with `x` its face `δ 1`.
- `CategoryTheory.nerve`, `CategoryTheory.nerveMap`, `nerve.edgeMk`, `SSet.hoFunctor`, `SSet.HomotopyCategory`,
  `SSet.HomotopyCategory.homMk`, `SSet.Truncated.HomotopyCategory.lift`,
  `CategoryTheory.nerveAdjunction`, `CategoryTheory.nerveFunctorCompHoFunctorIso`
  (`Mathlib/AlgebraicTopology/SimplicialSet/Nerve.lean`, `HomotopyCat.lean`, `NerveAdjunction.lean`). Check:
  `nerve C : SSet.{max u v}` for `C : Type u` with `Category.{v} C`.
- `CategoryTheory.Functor.IsStronglyCartesian`, `IsStronglyCocartesian`, `Functor.IsFibered`, `Functor.Fiber`,
  `Functor.IsHomLift` (`Mathlib/CategoryTheory/FiberedCategory/`). Check: `IsStronglyCartesian` is Kerodon's
  `U`-cartesian; there is no class for cofibered functors.
- `CategoryTheory.Functor.Elements`, `Functor.Elements.π`, `CategoryTheory.Functor.elementsFunctor`,
  `CategoryTheory.NatTrans.mapElements`, `NatTrans.mapElements_comp_π`, `CategoryTheory.Grothendieck`,
  `Grothendieck.forget`, `CategoryTheory.Cat`, `Pointed`, `CategoryTheory.Under`,
  `CategoryTheory.Over`, `CategoryTheory.Under.mapFunctor`, `CategoryTheory.WithTerminal`,
  `CategoryTheory.Functor.Elements.costructuredArrowYonedaEquivalence`. Check: a morphism of `F.Elements` from `(C,
  x)` to `(C′, x′)` is `f : C ⟶ C′` with `F.map f x = x′`.
- `CategoryTheory.SimplicialCategory`, `CategoryTheory.EnrichedCategory`.
- `IsCoveringMap`, `IsCoveringMap.monodromy`, `IsCoveringMap.existsUnique_continuousMap_lifts`,
  `FundamentalGroupoid`, `LocallyPathConnectedSpace`, `TopCat.toSSet`
  (`Mathlib/AlgebraicTopology/SingularSet.lean`).
- `SSet.fibration_pullbackObjObjπ` (`Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/PushoutProduct.lean`;
  Kerodon, Cor. 3.1.3.2, tag 00TL, for `A = ∅`).
- `SSet.opFunctor`, `SSet.opEquivalence` (`Mathlib/AlgebraicTopology/SimplicialSet/Op.lean`);
  `CategoryTheory.ULiftHom`, `CategoryTheory.ULiftHom.equiv`, `CategoryTheory.uliftFunctor`.
- `HomotopicalAlgebra.ModelCategory` with its slice structure and Whitehead's theorem for fibrant and cofibrant
  objects; `HasSmallObjectArgument`, `MorphismProperty.llp`, `MorphismProperty.rlp`, `IsLocallyPresentable`,
  `IsCardinalPresentable`; `MorphismProperty.llp_rlp_of_hasSmallObjectArgument`
  (`Mathlib/CategoryTheory/SmallObject/Basic.lean`), used in §6.3.1. Check: for a set `I` with
  `HasSmallObjectArgument`, `I.rlp.llp` is the class of retracts, in the category of arrows, of transfinite
  composites of pushouts of coproducts of maps of `I`.
- `CategoryTheory.Adjunction.isCardinalLocallyPresentable`, `CategoryTheory.Functor.IsCardinalAccessible`
  (`Mathlib/CategoryTheory/Presentable/Adjunction.lean`, `Basic.lean`), used in §5.1.3. Check: for an adjunction
  `F ⊣ G` with `G : D ⥤ C` fully faithful and `κ`-accessible, `κ` regular, `D` is locally `κ`-presentable when `C`
  is; for `κ = ℵ₀` (`Cardinal.fact_isRegular_aleph0`), `κ`-accessible means preserving filtered colimits.
- The instances of `IsCardinalLocallyPresentable` for `Type u` and, for an essentially small category `C` and a
  locally `κ`-presentable `A` with pullbacks, for `C ⥤ A` (`Mathlib/CategoryTheory/Presentable/Type.lean`,
  `Presheaf.lean`), used at `κ = ℵ₀` in §5.1.3.
- `CategoryTheory.Limits.pushout.desc` and the inclusions `SSet.ι₀`, `SSet.ι₁ : X ⟶ X ⊗ Δ[1]` at the vertices `0`
  and `1` (`Mathlib/AlgebraicTopology/SimplicialSet/Monoidal.lean`), used for the comparison maps out of mapping
  cylinders in §3.2.14 and §3.2.15.

### From Tau Ceti

All paths are under `TauCeti/AlgebraicTopology/` unless they start with `TauCeti/`.

- `SimplicialSet/Join/StdSimplex.lean`, `SimplicialSet/AnodyneExtensions/LeftRight/Join.lean`:
  `SSet.join.preimage_unionJoin_horn_boundary` (Kerodon, tag 018N),
  `SSet.join.leftAnodyneExtensions_map_id_stdSimplex_zero` (Kerodon, tag 0196).
- `SimplicialSet/WeaklyContractible.lean`: `SSet.evalAt`, `SSet.constMaps`. Check:
  `SSet.evalAt x Z : (ihom K).obj Z ⟶ Z` is evaluation at the vertex `x` of `K`.
- `SimplicialSet/AnodyneExtensions/LeftRight/PushoutProduct.lean`, `Quasicategory/Slice.lean`:
  `SSet.leftFibration_pullbackObjObjπ`, `SSet.rightFibration_pullbackObjObjπ` (Kerodon, tag 00TP),
  `SSet.slice.rlp_map_of_leftAnodyneExtensions`, `SSet.coslice.rlp_map_of_rightAnodyneExtensions` (Kerodon, tag
  018L). Check: `leftFibration_pullbackObjObjπ` says that for a monomorphism `i` and a left fibration `p` the map
  `Fun(B, X) ⟶ Fun(A, X) ×_{Fun(A, S)} Fun(B, S)` is a left fibration.
- `Quasicategory/Cartesian/Basic.lean`: `SSet.Edge.IsCartesian`, `SSet.Edge.isCartesian_iff`,
  `SSet.Edge.IsCartesian.of_edge_eq`, `SSet.Edge.isCartesian_of_isIso`, `SSet.Edge.IsCartesian.of_isPullback`,
  `SSet.Edge.IsCartesian.comp`, `SSet.CartesianFibration`, `SSet.CartesianFibration.of_isIso`,
  `SSet.CartesianFibration.of_isPullback`, `SSet.CartesianFibration.comp`. Checks: `IsCartesian` is the slice
  condition and carries no inner fibration hypothesis; `CartesianFibration` extends `InnerFibration` and asks for
  lifts with prescribed target.
- `Quasicategory/CoCartesian/Basic.lean`: `SSet.Edge.IsCoCartesian`,
  `SSet.Edge.isCoCartesian_iff_isCartesian_opEquiv`, `SSet.CoCartesianFibration`,
  `SSet.CoCartesianFibration.of_isIso`, `SSet.CoCartesianFibration.of_isPullback`, `SSet.CoCartesianFibration.comp`;
  `SSet.CoCartesianTransport` with its field `SSet.CoCartesianTransport.homotopy` and `SSet.CoCartesianTransport.ext`,
  `SSet.CoCartesianTransport.ofEdgeEq`, `SSet.CoCartesianTransport.piFunctor`, `SSet.CoCartesianTransport.ofIsIso`.
  Checks: `IsCoCartesian f p` is `(opEquiv f).IsCartesian (opFunctor.map p)`; in `CoCartesianTransport` the homotopy
  is a map `fiber p s ⊗ Δ[1] ⟶ X` and its edges `{x} × Δ[1]` are required to be cocartesian, not locally cocartesian.
- `Quasicategory/Cartesian/HornCriterion.lean`, `Quasicategory/EquivalenceCartesian.lean`,
  `Quasicategory/CoCartesian/HornFilling.lean`: `SSet.Edge.isCartesian_of_hornFilling_last`,
  `SSet.Edge.isCoCartesian_of_hornFilling_zero`, `SSet.Edge.IsCartesian.exists_lift_horn_last`,
  `SSet.Edge.IsCoCartesian.exists_lift_horn_zero`, `SSet.Edge.isEquivalence_iff_isCartesian`,
  `SSet.Edge.isEquivalence_iff_isCoCartesian`, `SSet.Edge.isCartesian_of_kanComplex`,
  `SSet.Edge.isEquivalence_of_kanComplex` (`Quasicategory/Core.lean`),
  `SSet.prodStdSimplex.exists_lift_unionProd_horn_zero`, `SSet.exists_lift_ihomOver_pre_horn_zero`,
  `SSet.exists_lift_tensor_horn_zero`. Checks: an edge of `Δ[n]` from `a` to `b > a` is not cartesian over a
  point (`SSet.stdSimplex.not_isCartesian_of_lt`); over a terminal base an edge of a nerve is cartesian if and
  only if it is an isomorphism (`CategoryTheory.nerve.isCartesian_edgeMk_iff`).
- `Quasicategory/Cartesian/MappingSpace.lean`:
  `SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison`,
  `SSet.Edge.isCoCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison`,
  `SSet.Edge.isCartesian_iff_forall_rlp_relativeComparison`. Check: the criterion uses right-pinched morphism spaces.
- `Quasicategory/CoCartesian/Uniqueness.lean`, `BaseChange.lean`, `Nerve.lean`, `Functors.lean`, `Sections.lean`:
  `SSet.Edge.IsCoCartesian.exists_compStruct`, `SSet.Edge.IsCoCartesian.isEquivalence_of_compStruct`,
  `SSet.Edge.IsCoCartesian.exists_isEquivalence`, `SSet.CoCartesianTransport.exists_isEquivalence`,
  `SSet.CoCartesianTransport.baseChange`, `CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian`,
  `CategoryTheory.nerve.isStronglyCocartesian_of_isCoCartesian_edgeMk`,
  `CategoryTheory.nerve.coCartesianFibration_nerveMap_iff`, `SSet.coCartesianFunctors`,
  `SSet.coCartesianFunctors.comp`, `SSet.coCartesianFunctors.id`, `SSet.coCartesianSections`. Check:
  `coCartesianFunctors p q` is a subcomplex of `ihomOver q p`, with the source fibration as first argument.
- `SimplicialSet/Fiber.lean`, `Slice/Basic.lean`, `Coslice.lean`, `InternalHom/Basic.lean`, `Join/Basic.lean`,
  `CoherentIso.lean`: `SSet.fiber`, `SSet.fiber.map`, `SSet.fiber.isoOfIsPullback`, `SSet.slice`,
  `SSet.slice.restrictionMap`, `SSet.slice.homEquiv`, `SSet.coslice`, `SSet.ihomOver`, `SSet.coherentSections`,
  `SSet.join`, `SSet.join.π`, `SSet.join.inl`, `SSet.join.inr`, `SSet.join.map`, `SSet.join.homEquiv`,
  `SSet.coherentIso`. Checks: `fiber q y` is a subcomplex of the source; `ihomOver p f` is the fiber
  over `f` of postcomposition with `p`.
- `SimplicialSet/AnodyneExtensions/LeftRight/Basic.lean`, `Quasicategory/Core.lean`,
  `Quasicategory/CategoricalFibration.lean`, `Quasicategory/CatInfty.lean`, `Quasicategory/FullSubcategory.lean`:
  `SSet.LeftFibration`, `SSet.RightFibration`, `SSet.leftAnodyneExtensions`, `SSet.Edge.IsEquivalence`, `SSet.core`,
  `SSet.CategoricalFibration`, `SSet.CatInftyΔ`, `SSet.CoreEnriched`, `SSet.fullEnhancedSubcategory`,
  `SSet.fiber.kanComplex_of_rightFibration`. Check: `SSet.CategoricalFibration` is an inner fibration lifting
  isomorphisms with prescribed source.
- `SimplicialSet/Nerve/`: `CategoryTheory.nerve.opIso`, `nerve.cosliceIso`, `nerve.fiberIso`, `nerve.kanComplex`,
  `nerve.kanComplex_iff`.
- `SimplicialSet/Marked/Basic.lean`, `Limits.lean`, `Anodyne.lean`, `MappingSpace.lean`: `TauCeti.MarkedSSet`,
  `MarkedSSet.forget`, `MarkedSSet.flat`, `MarkedSSet.sharp`, `MarkedSSet.ofEdges`, `MarkedSSet.isoMk`,
  `MarkedSSet.flatForgetAdj`, `MarkedSSet.forgetSharpAdj`, `MarkedSSet.flatToSharp`, `MarkedSSet.limitCone`,
  `MarkedSSet.colimitCocone`, `MarkedSSet.mem_marked_iff_of_isLimit`, `MarkedSSet.mem_marked_iff_of_isColimit`,
  `MarkedSSet.instCartesianMonoidalCategory`, `MarkedSSet.mem_tensorObj_marked_iff`,
  `MarkedSSet.markedAnodyneGenerators`, `MarkedSSet.markedAnodyneExtensions`, `MarkedSSet.lastEdgeHornι`,
  `MarkedSSet.markedAnodyneExtensions.flat_map`, `MarkedSSet.rlp_markedAnodyneExtensions_toUnit_sharp_obj`,
  `MarkedSSet.isEquivalence_of_mem_marked`, `MarkedSSet.mapFlat`, `MarkedSSet.mapSharp`,
  `MarkedSSet.mapSharpToMapFlat`, `MarkedSSet.mono_mapSharpToMapFlat_app`, `MarkedSSet.mapFlat.objEquiv`,
  `MarkedSSet.mapSharp.objEquiv`, `MarkedSSet.markedAnodyneExtensions_eq_llp_rlp`,
  `MarkedSSet.innerFibration_hom_of_rlp_markedAnodyneExtensions`, `MarkedSSet.mem_marked_of_compStruct`,
  `MarkedSSet.map_mem_marked_of_kanComplex`, `MarkedSSet.spineMarkedToSharp`. Checks: `flat ⊣ forget ⊣ sharp`;
  an edge of a product is marked exactly when both components are; the generators of `markedAnodyneExtensions`
  are those of HTT, Def. 3.1.1.1, with last horns and last edges, so the class is the right-handed one; `mapFlat`
  and `mapSharp` are absolute, not relative to a base.
- `TauCeti/Topology/Covering/` and `TauCeti/AlgebraicTopology/UniversalCover/Classification/Components.lean`:
  `TauCeti.CoveringSpace`, `TauCeti.CoveringSpace.monodromyFunctor`,
  `TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`;
  `TauCeti/AlgebraicTopology/SemilocallySimplyConnected/Basic.lean`: `TauCeti.SemilocallySimplyConnectedSpace`.
- `Quasicategory/PointwiseEquivalence.lean`, `Quasicategory/HomotopyCategory.lean`:
  `SSet.Edge.isEquivalence_iff_forall_isEquivalence_map_evalAt`,
  `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`.
- `Quasicategory/MappingSpace/Basic.lean`, `Quasicategory/LeftMappingSpace.lean`,
  `Quasicategory/RightMappingSpace.lean`, `Quasicategory/MappingSpace/RelativePostcomposition.lean`:
  `SSet.mappingSpace`, `SSet.leftMappingSpace`, `SSet.rightMappingSpaceOver`,
  `SSet.rightMappingSpace.postcompSpace.relativeComparison`.
- `SimplicialSet/Op.lean`, `SimplicialSet/Join/Op.lean`: `SSet.Edge.opEquiv`, the opposite isomorphism of joins.
- `SimplicialSet/WeakHomotopyEquivalence.lean`: `SSet.IsWeakHomotopyEquivalence.of_comp_of_comp`, two out of six
  for weak homotopy equivalences (Kerodon, Rem. 3.1.7.16, tag 00UD).
- `TauCeti/CategoryTheory/FiberedCategory/Opposite.lean`, `TauCeti/CategoryTheory/FiberedCategory/Elements.lean`:
  `CategoryTheory.Functor.isStronglyCartesian_op_iff`, `CategoryTheory.Functor.Elements.πOp`,
  `CategoryTheory.Functor.Elements.isFiberedInGroupoids_πOp`,
  `CategoryTheory.Functor.Elements.isDiscrete_fiber_πOp`, `CategoryTheory.Functor.Elements.basedCategory`,
  `CategoryTheory.NatTrans.basedMapElementsEquiv`. Check: `πOp F` is `(Functor.Elements.π F).leftOp`.

### From ModelCategoryTheory

The family is [ModelCategoryTheory](../../ModelCategoryTheory/README.md); a citation `Part P §X.Y.Z` is the
statement with that label in its Part `P`.

- Part WeakFactorizationSystems §2.1.1, §2.1.2: the small object argument and the factorizations it produces.
- Part AccessibleLimits §7.1.4: presheaf categories are locally presentable.
- Part ModelCategories §1.1.1 (Ken Brown's lemma), §2.1.1, §2.1.3, §2.1.4 (Quillen adjunctions, derived
  adjunctions, the criterion through fibrations between fibrant objects), §2.2.1 (Quillen equivalences, the unit
  and counit criterion), §3.1.1 (homotopy colimit cocones), §6.1.2, §6.1.3 (projective model structures and
  their generators), §6.2.6 (functor tensor products).
- Part CylinderModelStructures §1.1.1, §1.1.4 (exact cylinders), §1.1.5 (the cylinder induced on a slice),
  §1.2.1, §1.2.3 (left and right anodyne classes, the class generated by a set), §1.2.4 (the anodyne class induced
  on a slice), §1.3.4 (deformation retracts), §2.1.2–§2.1.4, §2.2.1, §2.2.2 (the model structure
  of a homotopical structure), §2.2.4 (the left Quillen criterion, with an arbitrary model category as target),
  §3.1.1 (slices), §3.2.2 (final maps), §3.3.2 (pullbacks of deformation retracts).
- Part KanQuillen §1.2.1: the Kan–Quillen model structure; §3.5.3: the diagonal of the simplicial replacement of a
  diagram is invariant under levelwise weak homotopy equivalences and computes its homotopy colimit (§4.2.5,
  §4.2.10).
- Part MonoidalModelCategories §3.1.1, §5.1.1: enriched model categories, simplicial sets as a monoidal model
  category.

### From InfinityCategoryFoundations

From Part InfinityCategoryFoundations of this family, by section, with the Kerodon tags of the statements used, or by
label for statements without a Kerodon tag; each use in the text quotes the tags or labels it needs:
- §1.1, §1.2: Kan fibrations, covering maps and `hKan` with its cartesian monoidal structure (§1.1, tags 00TH,
  00TY, 021A), contractible fibers and the fiberwise criterion for homotopy equivalences of Kan
  fibrations (§1.2, tags 00X1, 00XC).
- §2.0.2: the isomorphism between `h Sing(S)` and `FundamentalGroupoid S` (tag 00HF).
- §2.1, §2.2: homotopy pullback squares of Kan complexes (§2.1, tags 010L, 010Q, 0110, 0111) and homotopy
  pushout squares (§2.2, tag 032K).
- §4.1: fibrations in groupoids (tag 0157) and covering functors (tags 01QH, 01QL, 01QN).
- §5.1, §5.2: inner fibrations and subcategories (§5.1, tags 01BJ, 01BL, 01CU), inner anodyne maps, the
  factorization of a map into an inner anodyne map and an inner fibration, pushout-products and exponentiation for
  inner fibrations (§5.2, tags 00J8, 01BP, 01BQ, 01BT, 01BV, 01GS).
- §5.3, §5.4: left and right fibrations, left covering maps and covering maps (§5.3, tags 014L, 022N, 022U, 022V,
  022W, 022X, 022Z, 0230), left and right anodyne maps, their generators and the factorization into a right anodyne
  map and a right fibration (§5.4, tags 00TE, 0150, 0153, 0154, 0231, 032V). Exponentiation for left and right
  fibrations (Kerodon, Prop. 4.2.5.1, tag 00TP) is Tau Ceti's `SSet.leftFibration_pullbackObjObjπ` and
  `SSet.rightFibration_pullbackObjObjπ`, which that Part's §5.4 uses through its supplier contracts.
- §5.5, §5.6: joins (§5.5, tags 016Y, 0234, 02QU), slices and coslices of ∞-categories and of left and right
  fibrations (§5.6, tags 01BZ, 01NS, 01NT, 0235, 02LJ, 04Q4). That restriction of slices along left anodyne maps, and
  of coslices along right anodyne maps, is a trivial Kan fibration over an ∞-category (Kerodon, Cor. 4.3.6.14, tag
  018L) is Tau Ceti's `SSet.slice.rlp_map_of_leftAnodyneExtensions` and
  `SSet.coslice.rlp_map_of_rightAnodyneExtensions`.
- §7.1, §7.2: isomorphisms and isofibrations of ∞-categories (§7.1, tags 019D, 019E, 019F, 01ES, 01EV, 01EX,
  01GV, 01GW, 01H0, 01NU), cores, natural isomorphisms and exponentiation for isofibrations (§7.2, tags 01DK,
  01EZ, 01F1, 01F3, 01H4, 01H7, 01NV, 01NX, 01NY, 0237, 023A).
- §7.4 to §7.7, by label: the interval `J` (§7.4.1); the cylinder `J × −` (§7.4.2); the class of categorical anodyne
  extensions, its generators and its pushout-product property (§7.4.3, §7.4.4, §7.4.5); Joyal's theorem that the
  J-fibrations to an ∞-category are the isofibrations of ∞-categories (§7.5.1; Cisinski, Rem. 3.3.4, Prop. 3.3.5, Thm
  3.5.11); the Joyal model structure, whose cofibrations are the monomorphisms, weak equivalences the categorical
  equivalences and fibrations the isofibrations of simplicial sets, and which is left proper (§7.6.1, §7.6.3;
  Cisinski, Thm 3.6.1); that categorical anodyne extensions are monomorphisms and categorical equivalences, and that a
  monomorphism into an ∞-category is a categorical anodyne extension if and only if it is a categorical equivalence
  (§7.6.2); the characterization of the categorical equivalences as the smallest class with the two-out-of-three
  property containing the inner anodyne maps and the trivial Kan fibrations (§7.6.5; Cisinski, Prop. 3.6.2); the
  pushout-product property, which makes the Joyal model structure cartesian (§7.7.2; Cisinski, Cor.
  3.6.4).
- §7.3, §7.6, §7.7, §7.9, §7.10, by tag: equivalences, categorical equivalences and isofibrations of simplicial sets
  (§7.3, tags 01DY, 01E8, 01EE, 01FV, 01FW, 01G0, 01G1); the Joyal model structure, its left properness and the
  extension and lifting properties of monic categorical equivalences (§7.6, tags 01EJ, 01FS, 01FX, 01G7, 01HE);
  function complexes (§7.7, tags 01G3, 01G5, 01G6); `hQCat` and the invariants of equivalences of ∞-categories
  (§7.9, tags 01DR, 01E6, 01HC, 032X); further properties of categorical equivalences and isofibrations (§7.10,
  tags 02VQ, 033Z).
- §8.1 to §8.3: minimal ∞-categories (§8.1, tags 0575, 03T2, 03T6, 03T7, 03T9, 03TC, 03TF), categorical pullback
  and pushout squares (§8.2, tags 01F7, 01FA, 01FB, 01FC, 01FF, 01FJ, 01HJ, 01HK, 033V, 0340, 0345), isofibrant
  diagrams and relative exponentiation (§8.3, tags 0238, 02TP, 02TX, 0347, 034R, 046N, 046Q).
- §9.1, §9.2, §9.4, §9.5, §9.6, by label: the contravariant and covariant model structures over a simplicial set,
  with the monomorphisms as cofibrations and the right, respectively left, fibrations as fibrant objects, in which
  a cofibration with fibrant codomain is a weak equivalence if and only if it is right, respectively left, anodyne
  (§9.1.4, §9.1.5; Cisinski, Thm 4.1.5, Thm 4.4.14); over `Δ[0]` they are the Kan–Quillen model structure (§9.1.7;
  Cisinski, 4.1.6); their weak equivalences are detected by mapping spaces into fibrant objects (§9.2.2; Cisinski,
  Thm 4.1.16), and between fibrant objects on fibers (§9.2.3); pushforward along any map is left Quillen and
  preserves weak equivalences (§9.4.1; Cisinski, Prop. 4.4.17); pullback along a right fibration preserves left
  anodyne maps (§9.4.4; Cisinski, Prop. 4.4.11); for a categorical equivalence `f`, `f_! ⊣ f^*` is a Quillen
  equivalence (§9.5.4; Cisinski, Thm 5.2.14); left and right fibrations are isofibrations of simplicial sets
  (§9.5.6; Cisinski, Cor. 5.3.3); categorical equivalences over a base are contravariant and covariant equivalences
  (§9.6.1; Cisinski, Prop. 5.3.1).
- §10.1 to §10.4: morphism spaces and relative morphism spaces (§10.1, tags 01J5, 01P2, 01P8), the blunt join and
  categorical mapping cylinders (§10.2, tags 01HR, 01HW, 01HZ), oriented fiber products and the slice diagonal
  (§10.3, tags 01KF, 01KQ, 01KU, 02VT, 05YH), pinched morphism spaces and the composition law (§10.4, tags 01KX,
  01L2, 01L5, 01PG, 01PK, 01PL, 01PQ, 01PT, 01PV, 01TP).
- §11.1, §11.3, §11.4, §13.1: truncated morphisms of Kan complexes (§11.1, tag 0562), initial and final objects
  (§11.3, tags 02J2, 02J5), locally truncated ∞-categories (§11.4, tags 0584, 0587), `(n, 1)`-categories (§13.1,
  tag 057M).
- §12.1 to §12.3, §13.2, §13.3: essential surjectivity, fullness and faithfulness (§12.1, tag 01PE), `n`-full and
  `n`-faithful functors (§12.2, tags 05AN, 05AX, 05BD, 06SP), recognition of equivalences (§12.3, tags 01HG,
  01JX), `n`-categorical fibrations (§13.2, tag 05BL), detection of categorical equivalences on simplices and
  their stability under filtered colimits (§13.3, tags 01HH, 023D).
- §14.0 to §14.2, §14.4: exponential cofinality (§14.0, tag 03RT), small simplicial sets (§14.1, tags 03S2, 03SG,
  05P6), essentially small simplicial sets and minimal ∞-categories (§14.2, tags 03SJ, 03SK, 03TH, 06T4), and size
  conditions on inner fibrations (§14.4, tags 047B, 047E, 047G, 05PC, 05PD).

## References

- **Kerodon.** Jacob Lurie, *Kerodon*, [kerodon.net](https://kerodon.net), PDF of 2026-06-25. Statement numbers
  are those of that PDF; every citation also carries the stable four-character tag, which resolves at
  `kerodon.net/tag/<tag>` and does not change when the numbering does. Used: the introduction of chapter 5 and
  §5.1, §5.2, §5.3 in full; §5.6.7 (tags 029E, 029F, 02LR, 029G, 029H, 03TX, 029K); Prop. 4.9.8.10 (tag 05PE) and
  Variant 4.9.8.11 (tag 05PF); chapters 3 and 4 through Part InfinityCategoryFoundations.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press,
  2009; author's PDF of 9 April 2017. Pages are the printed ones. Used: §2.4.1–§2.4.4 and §2.4.7 (cartesian
  fibrations), §2.3.3 (minimal fibrations), §3.1 (marked simplicial sets and the cartesian model structure),
  §3.2.2 and §3.2.5 (mapping simplices and the relative nerve), §3.3.1 (base change).
- **Cisinski.** Denis-Charles Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in
  Advanced Mathematics 180, Cambridge University Press, 2019. Used: §2.4 (model structures from cylinders), §3.6
  (the Joyal model structure), §4.1, §4.4, §4.6, §5.2, §5.3 (the covariant and contravariant model structures).
- **Nguyen.** Hoang Kim Nguyen, *Covariant & contravariant homotopy theories*, arXiv:1908.06879. Used: §2, §3
  (the general theorem) and §4.2 (marked simplicial sets, Thm 4.29, Prop. 4.37, Thm 4.45, Cor. 4.46).
- **Nguyen C.** Hoang Kim Nguyen, *A note on coCartesian fibrations*, arXiv:2210.07753. Used: Prop. 2.12,
  Thm 3.2, Cor. 3.3, Cor. 3.4, Thm 4.9.
- **Cisinski–Nguyen.** Denis-Charles Cisinski and Hoang Kim Nguyen, *The universal coCartesian fibration*,
  arXiv:2210.08945. Used: §1 and §2 (Thm 1.11, Lemma 1.13, Thm 1.14, Lemma 2.3, Thm 2.4, Cor. 2.5, Prop. 2.7).
- **Heuts–Moerdijk.** Gijs Heuts and Ieke Moerdijk, *Left fibrations and homotopy colimits*, arXiv:1308.0704,
  version 5, whose numbering is used. Used: Thm C (§4.3.15 (a)).
