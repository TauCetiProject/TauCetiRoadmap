# Roadmap: straightening and the classification of fibrations

**Summary.** This roadmap classifies cocartesian and cartesian fibrations of simplicial sets by functors into an
∞-category of small ∞-categories, and builds that ∞-category in two ways that it then compares.

The first construction goes through ∞-bicategories: simplicial sets in which every pair of composable edges has a
composite witnessed by a thin 2-simplex, every degenerate 2-simplex is thin, and outer horns whose outermost
2-dimensional face is degenerate can be filled. The homotopy coherent nerve of a simplicial category whose morphism
simplicial sets are ∞-categories is an ∞-bicategory, and its thin 2-simplices are exactly those whose 2-cell is an
isomorphism; the pith of an ∞-bicategory, the largest simplicial subset all of whose 2-simplices are thin, is an
∞-category, over which the piths of coslices are cocartesian fibrations. Applied to the simplicial category of small
∞-categories and functor ∞-categories, this gives the ∞-category `QC` of small ∞-categories and a cocartesian
fibration `V : QC_Obj → QC` whose fiber over an ∞-category `C` is equivalent to `C` and whose transport recovers the
functors between ∞-categories. The simplicial set of elements `∫_C F` of a morphism `F : C → QC` is the pullback of
`V` along `F`.

The headline theorems are these.
- The universality theorem: for every simplicial set `C`, the construction `F ↦ ∫_C F` is a bijection from
  isomorphism classes of functors `C → QC` to equivalence classes of cocartesian fibrations over `C` whose fibers over
  the simplices of `C` are essentially small; the space of witnesses of a given fibration as such a pullback is
  contractible. Left fibrations with essentially small fibers are classified in the same way by functors into the
  ∞-category `𝒮` of spaces, and cartesian fibrations with essentially small fibers by functors `Cᵒᵖ → QC`.
- For a locally Kan simplicial category and an object `X` such that precomposition with every morphism out of `X`
  is a Kan fibration, the homotopy coherent nerve of the coslice under `X` is equivalent to the coslice of the
  homotopy coherent nerve.
- Grothendieck's theorem: a functor between ordinary categories is a cocartesian fibration with small fibers if
  and only if it is isomorphic, over its target, to the category of elements of a pseudofunctor into small
  categories. For a small category `I`, every functor from the nerve of `I` to `QC` is isomorphic to the homotopy
  coherent nerve of a strictly commutative diagram of ∞-categories indexed by `I`. Every object of a locally small
  ∞-category corepresents a functor into `𝒮`, unique up to isomorphism.
- The simplicial set `𝒬` whose simplices are small cocartesian fibrations over standard simplices is an
  ∞-category, and every cocartesian fibration with small fibers is, strictly, a pullback of the universal one
  over `𝒬`; equivalences of such fibrations are the isomorphisms of `𝒬` (univalence), the morphism spaces of
  `Fun(A, 𝒬)` are the spaces of cocartesian functors (directed univalence), and `𝒬` is equivalent to `QC`
  compatibly with the universal fibrations.
- For an ∞-category `C`, the twisted arrow ∞-category `Tw(C) → Cᵒᵖ × C` is a left fibration, and the opposition
  functor `σ : QC → QC`, sending `C` to an ∞-category equivalent to `Cᵒᵖ`, is an involution which is isomorphic to
  the identity on spaces.

The roadmap builds on InfinityCategoryFoundations, which supplies the homotopy coherent nerve, the Duskin nerve and
thin 2-simplices, Kan complexes and `𝒮`, morphism spaces and the recognition of equivalences of ∞-categories; on
CartesianFibrations, which supplies cartesian and cocartesian edges and fibrations, covariant transport and the
enriched homotopy transport representation, the weighted nerve, the cocartesian model structure on marked
simplicial sets and the extension properties of cocartesian fibrations, and which records that the extension of
morphisms of cocartesian fibrations along outer horns is proved here; and on the ModelCategoryTheory family, for
the Kan–Quillen model structure, simplicial model categories and the small object argument. GeneralizedCohomology
cites the classification of fibrations by functors into `QC` and the comparison of `QC` with its ∞-category of
∞-categories, and builds marked straightening and the equivalence of ∞-categories of fibrations natural in the
base.

The layers:
- **Layer 1: ∞-bicategories.** ∞-bicategories, interior fibrations, slices and the local thinness criterion, the
  pith, functors of ∞-bicategories, and piths of slices as cartesian and cocartesian fibrations.
- **Layer 2: homotopy coherent nerves of categories enriched in ∞-categories.** They are ∞-bicategories whose thin
  2-simplices are those given by isomorphisms, and the transport of a coslice is the corepresented functor.
- **Layer 3: `QC` and `V`.** `QC`, its morphism spaces and its full subcategories of bounded size, the
  ∞-bicategory of ∞-categories, the cocartesian fibration `V`, and the ∞-categories of pointed spaces and of
  ∞-categories with a chosen object.
- **Layer 4: the universality theorem.** Simplicial sets of elements, covariant transport representations,
  transport witnesses, and the classification of cocartesian and left fibrations.
- **Layer 5: comparisons and consequences.** Categories of elements and Grothendieck's theorem, slice and coslice
  simplicial categories, set-valued functors, rectification, corepresentable functors, and sizes and truncations
  in `QC`.
- **Layer 6: the universal cocartesian fibration.** `𝒬`, univalence, the Grothendieck construction on homotopy
  categories, directed univalence, the universal left fibration and the equivalence `𝒬 ≃ QC`.
- **Layer 7: twisted arrows, the opposition functor and contravariant transport**, and the classification of
  cartesian fibrations.

## How to read the build

The headline targets are:
- The homotopy coherent nerve of a simplicial category whose morphism simplicial sets are ∞-categories is an
  ∞-bicategory, and its thin 2-simplices are those given by isomorphisms (Kerodon, Thm 5.4.8.1, tag 01YL;
  Prop. 5.4.8.7, tag 01YS): §2.1.4, §2.1.6. The pith of an ∞-bicategory is an ∞-category (Kerodon,
  Prop. 5.4.5.6, tag 01XG): §1.3.4.
- `V : QC_Obj → QC` is a cocartesian fibration whose fiber over `C` is equivalent to `C`, and its enriched
  homotopy transport representation is inverse to `hQCat ≅ hQC` (Kerodon, Prop. 5.5.5.11, tag 0213;
  Rem. 5.5.5.13, tag 02S4; Prop. 5.5.5.14, tag 02S5): §3.2.2, §3.2.3, §3.2.4.
- The universality theorem: for every simplicial set `C`, `F ↦ ∫_C F` is a bijection from isomorphism classes of
  objects of `Fun(C, QC)` to equivalence classes of essentially small cocartesian fibrations over `C` (Kerodon,
  Thm 5.6.0.2, tag 028K; Cisinski–Nguyen, Cor. 6.7; HTT, Thm 3.2.0.1, p. 169, in cartesian form), in the sharper
  form that transport witnesses form a contractible Kan complex (Kerodon, Thm 5.6.8.3, tag 02SC): §4.3.11,
  §4.3.7. Left fibrations are classified by `𝒮` (Kerodon, Cor. 5.6.0.6, tag 028T; HTT, Thm 2.2.1.2, p. 74, for
  right fibrations): §4.3.12.
- The coslice comparison `N^hc(C_{X/}) → N^hc(C)_{X/}` is an equivalence under a fibrancy hypothesis (Kerodon,
  Thm 5.5.1.21, tag 01ZS): §5.2.9. Grothendieck's theorem on fibered categories and rectification of diagrams
  of ∞-categories (Kerodon, Cor. 5.6.5.21, tag 01SU; Cor. 5.6.5.18, tag 0387): §5.5.7, §5.6.1. Existence
  and uniqueness of corepresentable functors (Kerodon, Thm 5.6.6.13, tag 038J): §5.7.9.
- `𝒬` is an ∞-category and `q_univ : 𝒬_• → 𝒬` is a universal cocartesian fibration with small fibers, strictly:
  every cocartesian fibration with small fibers is a pullback of it (Cisinski–Nguyen, Thm 3.8, Prop. 3.5, 3.4):
  §6.2.3, §6.2.2. Univalence and directed univalence (Thm 6.3, Thm 7.6): §6.6.2, §6.7.4.
- The Grothendieck construction `h Fun(A, 𝒬) → hcoCart(A)` is an equivalence of `hKan`-enriched categories,
  natural in `A` (Cisinski–Nguyen, Prop. 7.2, Cor. 7.3): §6.7.1 to §6.7.3. `𝒬 ≃ QC`, compatibly with the
  universal fibrations: §6.9.3.
- `Tw(C) → Cᵒᵖ × C` is a left fibration for an ∞-category `C` (Kerodon, Prop. 8.1.1.11, tag 03JQ): §7.1.9. The
  opposition functor `σ : QC → QC` is an involution with `σ(C) ≃ Cᵒᵖ` and `σ|_𝒮 ≅ id` (Kerodon, Prop. 8.6.7.7, tag
  04FF; Prop. 8.6.7.9, tag 04FH; Prop. 8.6.7.11, tag 04FK): §7.2.7, §7.2.8, §7.2.10.
- Essentially small cartesian fibrations over `C` are classified by isomorphism classes of functors
  `Cᵒᵖ → QC` (Kerodon, Prop. 8.6.8.3, tag 05WF; HTT, Thm 3.2.0.1, p. 169): §7.3.3.

Layers 1 and 2 are the theory of ∞-bicategories that the construction of `V` needs: slices are interior
fibrations, the pith is an ∞-category over which slices become cartesian or cocartesian fibrations, and `N^hc` of a
simplicial category enriched in ∞-categories is an ∞-bicategory whose coslice transport is the corepresented
functor. Layer 3 applies this to `𝐐𝐂𝐚𝐭`: `QC_Obj` is the pith of the coslice of `𝐐𝐂` under `Δ[0]`, and
`V : QC_Obj → QC` is a cocartesian fibration with fibers `C`. Layer 4 pulls `V` back along maps `C → QC` and proves
that every essentially small cocartesian fibration arises in this way, uniquely: §4.1 (elements), §4.2 (transport
representations: the definition and what can be proved directly), §4.3 (transport witnesses, the
universality theorem). Layer 5 proves the comparisons with classical constructions, which use only Layers 1 to 3 or
the simplicial set of elements, and the consequences of the universality theorem: Grothendieck's theorem,
rectification and corepresentable functors. Layer 6 is independent of Layers 1 to 5 until its last section: §6.1 to
§6.8 construct `𝒬` and prove the classification theorems of Cisinski and Nguyen from the cocartesian model
structure, and §6.9 identifies `𝒬` with `QC`. Layer 7 uses Layers 3 to 5: §7.1 is elementary simplicial
combinatorics, §7.2 builds the opposition functor, and §7.3 transports the results of Layer 4 to cartesian
fibrations.

The sections numbered `L.0` hold prerequisites: bicategories, the full faithfulness of the Duskin nerve, path
bicategories, strict bicategories and the homotopy bicategory of a simplicial category (§1.0); the isomorphism
between simplicial sets and their conjugate (§3.0); and simplicial natural transformations between homotopy
coherent nerves (§7.0).

## Conventions

Locators such as (Kerodon, Prop. 5.6.2.2, tag 026K) refer to the editions listed under
[References](#references): the number is that of the Kerodon PDF of 2026-06-25 and the four-character tag is
stable. Every statement to prove, define or construct carries a label `L.S.N` (layer, section, position); a
labelled statement is one target, cited as `§4.2.1` inside this Part and as `Part Straightening §4.2.1`
elsewhere.

Terminology is Kerodon's: ∞-category (`SSet.Quasicategory`), isomorphism of an ∞-category (Tau Ceti
`SSet.Edge.IsEquivalence`), isofibration, `U`-cocartesian edge, weighted nerve, homotopy coherent nerve.

Each convention comes with a witness.

- **Homotopy coherent nerve.** `N^hc(C)` is Kerodon's: a 2-simplex with edges `d₂ = f`, `d₀ = g`, `d₁ = h` is an
  edge of `Hom_C(X, Z)` from `g ∘ f` to `h`. Mathlib's `CategoryTheory.SimplicialNerve C` is `N^hc` of the
  conjugate simplicial category. Witness: in `N^hc(𝐐𝐂𝐚𝐭)` there is exactly one 2-simplex with `d₂` the vertex
  `0 : Δ[0] → Δ[1]`, `d₀ = id` and `d₁` the vertex `1`, and none with `0` and `1` exchanged. Second witness: the
  edge `0 : Δ[0] → Δ[1]` of `QC` has exactly two lifts to `QC_Obj` with source `(Δ[0], pt)`, and the fiber of
  `QC_Obj → QC` over `C` is equivalent to `C`, not to `Cᵒᵖ`.
- **Duskin nerve.** A 2-simplex of `N^D(B)` with `d₂ = f`, `d₀ = g`, `d₁ = h` is a 2-morphism `f ≫ g ⟶ h`
  (strictly unitary lax functors). Witness: in `N^D(Cat)` a 2-simplex is a natural transformation `F ⋙ G ⟶ H`.
- **Thin 2-simplices and degeneracy.** The distinguished face of `Λ[n, i]` is `{i − 1 < i < i + 1}`;
  left-degenerate means `s₀` of an edge. Witness: axiom (3) of §1.1.1 concerns `Λ[n, 0]` with face `{0 < 1 < n}`
  left-degenerate, so the edge `{0 < 1}` is degenerate.
- **Pinched morphism spaces.** `Hom^L_C(X, Y) = C_{X/} ×_C {Y}`, `Hom^R_C(X, Y) = {X} ×_C C_{/Y}`. Witness: an
  `n`-simplex of `Hom^R` is an `(n + 1)`-simplex constant at `X` on the vertices `0, …, n`.
- **Sizes.** Objects of `Kan`, `QCat`, `𝐐𝐂𝐚𝐭` are simplicial sets in `SSet.{u}`; `𝒮`, `QC`, `𝐐𝐂`, `QC_Obj`, `𝒬`,
  `𝒬_•` are in `SSet.{u+1}`; bases and total spaces of fibrations are in `SSet.{u+1}` or in a larger universe.
  Witness: `QC.{u}` is a vertex of `QC.{u+1}` only, and `V : QC_Obj → QC` is itself an essentially small
  cocartesian fibration to which §4.3.11 applies.
- **Bold letters.** `𝐐𝐂𝐚𝐭`, `𝐐𝐂`, `𝐐𝐂_Obj` (Unicode bold) are the simplicial category with `Hom = Fun(C, D)`, its
  homotopy coherent nerve and its coslice; `QCat`, `QC`, `QC_Obj` have cores `Fun(C, D)^≃` and thin 2-simplices
  only. Mathlib's `SSet.QCat` is `𝐐𝐂𝐚𝐭`; Tau Ceti's `SSet.CatInftyΔ` is `QCat`. Witness: the 2-simplex
  `(0, id, 1, μ)` of `𝐐𝐂`, `μ` the nondegenerate edge of `Δ[1]`, is not in `QC`.
- **Elements.** An edge `(C, X) → (D, Y)` of `∫_C F` is a pair `(f, u : F(f)(X) → Y)`; `∫_C F` is covariant and
  `∫^C F` contravariant. Mathlib's `Pseudofunctor.mapComp` is the inverse of Kerodon's `μ_{g,f}`. Witness:
  `θ_E : E → ∫_{Δ[0]} E` sends an edge `X → Y` to an edge `X → Y`.
- **Marked simplicial sets.** `A♭`, `A♯`, `X♮` (cocartesian edges marked); marked left anodyne maps contain
  `{0}♯ → (Δ[1])♯`. Witness: `{0}♯ → (Δ[1])♯` lifts against every marked left fibration and `{1}♯ → (Δ[1])♯` does
  not.
- **The universe `𝒰`.** An `n`-simplex of `𝒰` is a functor `(Δ_{/[n]})ᵒᵖ ⥤ Type u`, so that restriction along
  `[m] → [n]` is strictly functorial. "Small fibers" means that the fibers over simplices are `Small.{u}`.
  Witness: `V : QC_Obj → QC` has small fibers although its simplices live in `Type (u+1)`.
- **Direction in `𝒬`.** An edge of `𝒬` from `X` to `Y` is a cocartesian fibration over `Δ[1]` with fibers `X`,
  `Y`; its transport is a functor `X → Y`. Witness: `{1} ⊆ Δ[1]` is an edge from `∅` to `Δ[0]`, and there is no
  edge from `Δ[0]` to `∅`.
- **Twisted arrows.** `Tw(C) → Cᵒᵖ × C` is a left fibration, source first; an `n`-simplex of `Tw(C)` is a
  `(2n+1)`-simplex of `C` with vertices `X_n, …, X_0, Y_0, …, Y_n`. Witness: `Tw(Δ[1]) ≅ Λ[2, 2]`; with the
  convention of HA (`TwArr(C) → C × Cᵒᵖ` a right fibration) it would be `Λ[2, 0]`.
- **Contravariant transport.** `Tr_{E/C}` of a cartesian fibration has values the fibers `E_c`. Witness: over
  `Δ[0]`, `E = Λ[2, 2]` gives `Λ[2, 2]`, which is not equivalent to its opposite `Λ[2, 0]`.

## Layer 1: ∞-bicategories, their slices and the pith

This layer develops ∞-bicategories as far as Layers 2 and 3 need them to construct the cocartesian fibration
`V : QC_Obj → QC`. Its targets are: the projections of slices and coslices of an ∞-bicategory are interior
fibrations (§1.2.2), so that its pinched morphism spaces are ∞-categories (§1.2.5); a 2-simplex is thin if and only
if it is a cartesian edge of a slice (the local thinness criterion, §1.2.8); the pith, the largest simplicial subset
all of whose 2-simplices are thin, is an ∞-category (§1.3.4); a morphism of ∞-bicategories that carries enough
witnesses of composition to thin 2-simplices is a functor (§1.4.8), and interior fibrations are functors compatible
with piths (§1.4.9); and the piths of slices and coslices are cartesian and cocartesian fibrations over the pith
(§1.5.1, §1.5.2). Layer 2 uses the local thinness criterion and the criterion for functors to identify the thin
2-simplices of a homotopy coherent nerve, and Layer 3 obtains `V` as the pith of a coslice (§1.2.2, §1.2.4, §1.3.4,
§1.4.9, §1.5.1, §1.5.2).

The dependency chain fixes the order of the sections. §1.1 defines ∞-bicategories (§1.1.1) and interior fibrations
(§1.1.4), the replacement for inner fibrations over an ∞-bicategory, and proves that interior fibrations reflect
thin 2-simplices (§1.1.6) and have ∞-bicategories as sources (§1.1.7). §1.2 proves the lifting property of
restriction maps between slices (§1.2.1), from which follow the interior fibrations of slices (§1.2.2), lifts with
thin components (§1.2.7) and the local thinness criterion (§1.2.8, §1.2.9). §1.3 constructs the pith (§1.3.1),
proves that it is an ∞-category from the inner exchange property of thin 2-simplices (§1.3.3), defines isomorphisms
of an ∞-bicategory (§1.3.6), and deduces from §1.2.9 that slices restricted to the pith are cartesian fibrations
(§1.3.8). §1.4 uses §1.3.8 to prove the four-out-of-five property of thin 2-simplices (§1.4.5), with the
two-out-of-six property of isomorphisms (§1.4.2), and from them the minimality of the class of thin 2-simplices
(§1.4.6), which gives the criterion for functors (§1.4.8) and its consequence for interior fibrations (§1.4.9). §1.5
combines §1.3.8 with §1.4.9 to describe the piths of slices (§1.5.1, §1.5.2). §1.0 adds to the Duskin nerve and the
homotopy coherent nerve of Part InfinityCategoryFoundations the full faithfulness of the Duskin nerve and the
detection of pseudofunctors by thin 2-simplices, used for functors of ∞-bicategories (§1.4.7) and in §5.5; the path
bicategory, the simplicial category of a strict bicategory, the comparison of its homotopy coherent nerve with its
Duskin nerve, and the homotopy bicategory of a simplicial category, used in §2.1.6, §3.1.5 and §3.1.9.

The remaining items complete the basic theory of these objects and are cited by no later target: that ∞-categories
are ∞-bicategories (§1.1.2) and that interior fibrations compose (§1.1.8); the reformulation of the outer horn
axioms through slices (§1.2.3); the fibrations induced on pinched morphism spaces (§1.2.6) and the identification of
the pinched morphism spaces of the pith with cores (§1.3.7); the minimality of the class of isomorphisms of an
∞-category (§1.4.3); and the interior fibrations between slices given by restriction (§1.5.3).

Throughout, an isomorphism of an ∞-category is an edge satisfying Tau Ceti's `SSet.Edge.IsEquivalence`, the
opposite of a simplicial set is Mathlib's `SSet.op`, and slices and coslices `C_{/f}`, `C_{f/}` are Tau Ceti's
`SSet.slice` and `SSet.coslice`. A 2-simplex σ of a simplicial set is left-degenerate when σ = s₀(d₁σ) and
right-degenerate when σ = s₁(d₁σ). For a simplex τ : Δ[n] → C and vertices i₀ ≤ … ≤ i_k of Δ[n], the restriction of
τ to the k-simplex with these vertices is written τ|{i₀ < … < i_k}.

### 1.0 Bicategories, Duskin nerves and strict bicategories

Bicategories, lax functors, pseudofunctors and strict bicategories are Mathlib's `CategoryTheory.Bicategory`,
`CategoryTheory.LaxFunctor`, `CategoryTheory.Pseudofunctor` and `CategoryTheory.Bicategory.Strict`; Kerodon's
strictly unital lax functors are Mathlib's `CategoryTheory.StrictlyUnitaryLaxFunctor`, Kerodon's functors of
bicategories are Mathlib's pseudofunctors, Kerodon's 2-categories (bicategories in which every 2-morphism is
invertible; Kerodon, Def. 2.2.8.5, tag 009Q) are the bicategories satisfying Mathlib's
`CategoryTheory.Bicategory.IsLocallyGroupoid`, and the pith of a bicategory (Kerodon, Constr. 2.2.8.9, tag 00AL) is
Mathlib's `CategoryTheory.Bicategory.Pith`. Composition of 1-morphisms is written in Mathlib's diagrammatic order
`f ≫ g`; whiskerings are `η ▷ g` and `f ◁ θ`.

The Duskin nerve N^D(B) of a bicategory B and its basic theory are those of Part InfinityCategoryFoundations §4.3: the
construction and its functoriality in strictly unitary lax functors (Kerodon, Constr. 2.3.1.1, tag 009U; Rem. 2.3.1.6,
tag 009Z); the description of an n-simplex by objects X_i, 1-morphisms `f_{ij}` : X_i ⟶ X_j for i < j and 2-morphisms
`μ_{ijk}` : `f_{ij} ≫ f_{jk} ⟶ f_{ik}` for i < j < k subject to the cocycle equation
`(μ_{ijk} ▷ f_{kl}) ≫ μ_{ikl} = (α_ f_{ij} f_{jk} f_{kl}).hom ≫ (f_{ij} ◁ μ_{jkl}) ≫ μ_{ijl}` for i < j < k < l (Prop.
2.3.1.9, tag 00A2), with its low-dimensional cases (Ex. 2.3.1.13, tag 00A6; Ex. 2.3.1.14, tag 00A7; Ex. 2.3.1.15, tag
00A8): a 2-simplex with faces d₂ = f, d₀ = g, d₁ = h is a 2-morphism μ : f ≫ g ⟶ h; the bijectivity of restriction to
∂Δ[n] for n ≥ 4 and its injectivity for n = 3 (Cor. 2.3.1.10, tag 00A3); the identifications N^D(`LocallyDiscrete C`)
≅ `nerve C` (Ex. 2.3.1.3, tag 009W) and N^D(Bᵒᵖ) ≅ N^D(B)ᵒᵖ (Rem. 2.3.1.4, tag 009X); the definition of thin
2-simplices of a simplicial set (Def. 2.3.2.3, tag 00AD; Ex. 2.3.2.4, tag 00AE): a 2-simplex σ of X is thin if for
every n ≥ 3, every 0 < i < n and every map f₀ : Λ[n, i] → X whose restriction to the face {i − 1 < i < i + 1} equals
σ, the map f₀ extends to an n-simplex of X; the theorem that the 2-simplex of N^D(B) given by γ : f ≫ g ⟶ h is thin if
and only if γ is invertible (Thm 2.3.2.5, tag 00AF); Duskin's theorem that N^D(B) is an ∞-category if and only if B is
locally a groupoid (Thm 2.3.2.1, tag 00AC); and the identification of the homotopy category of N^D(B) with Tau Ceti's
`TauCeti.CategoryTheory.Bicategory.Truncation B` for such B (Rem. 2.3.2.6, tag 00AG). The homotopy coherent nerve
N^hc(C) of a simplicial category in Kerodon's orientation, the conjugate simplicial category C^c, the simplicial path
categories Path[n] and Path[S] with the adjunction Path ⊣ N^hc, the description of the simplicial categories Path[Λ[n,
i]] and Path[∂Δ[n]] through cubes, the comparison map from the nerve of the underlying category and the isomorphism
N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ are those of Part InfinityCategoryFoundations §1.0 (Kerodon, Ex. 2.4.2.12, tag 00KE; Not.
2.4.3.1, tag 00KN; Def. 2.4.3.5, tag 00KS; Rem. 2.4.3.8, tag 00KV; Not. 2.4.4.2, tag 00L2; Cor. 2.4.4.4, tag 00L4; Thm
2.4.4.10, tag 00LA; Not. 2.4.5.5, tag 00LN; Prop. 2.4.5.8, tag 00LR; Cor. 2.4.5.10, tag 00LT; Prop. 2.4.6.9, tag 00M4;
Prop. 2.4.6.10, tag 00M5; Prop. 2.4.6.12, tag 00M7; Cor. 2.4.6.13, tag 00M8). In that orientation a 2-simplex of
N^hc(C) with edges d₂ = f : X → Y, d₀ = g : Y → Z, d₁ = h : X → Z is an edge of Hom_C(X, Z) from g ∘ f to h. Beyond
these, this section proves the properties of thin 2-simplices that Layer 1 uses (§1.0.1) and the full faithfulness of
the Duskin nerve, constructs the path bicategory, the simplicial category of a strict bicategory and the homotopy
bicategory of a simplicial category, and compares the homotopy coherent nerve of a strict bicategory with its Duskin
nerve.

**1.0.1.** Prove the basic properties of thin 2-simplices that Part InfinityCategoryFoundations §4.3 does not state
(the definition of thinness, its invariance under isomorphisms of simplicial sets and under passage to opposites, and
the case of ∞-categories are Part InfinityCategoryFoundations §4.3, tag 00AD). Let X and Y be simplicial sets. Then: a
2-simplex of a product X × Y whose two components are thin is thin; every degenerate 2-simplex of a Duskin nerve
N^D(B) is thin (Kerodon, Cor. 2.3.2.7, tag 00AH); and if the 2-simplex σ of N^D(B) is given by an invertible
2-morphism, then every map Λ[n, l] → N^D(B) with n ≥ 3 and 0 < l < n whose restriction to {l − 1 < l < l + 1} is σ
extends uniquely to an n-simplex (Kerodon, Prop. 2.3.3.1, tag 00AR). The route: the statement on products is formal (a
horn in X × Y is a pair of horns, filled componentwise); degenerate 2-simplices of N^D(B) are given by unitors, which
are invertible; uniqueness for n ≥ 5 is the coskeletality statement (tag 00A3) with Tau Ceti's
`SSet.existsUnique_horn_extension_of_isCoskeletal`, for n = 3 the missing 2-morphism is the unique solution of the
cocycle equation, γ being invertible, and for n = 4 the missing 3-simplex is unique by injectivity of restriction to
the boundary.

*Needs:* Part InfinityCategoryFoundations §4.3 (tags 00AD, 00AE, 00AF, 00A2, 00A3); Mathlib `SSet.horn`; Tau Ceti
`SSet.existsUnique_horn_extension_of_isCoskeletal` (`TauCeti/AlgebraicTopology/SimplicialSet/Coskeletal.lean`).

**1.0.2.** Prove that the Duskin nerve is fully faithful (Kerodon, Thm 2.3.4.1, tag 00AU). For bicategories B and
B′, the map F ↦ N^D(F) is a bijection from the strictly unitary lax functors B → B′ to the maps of simplicial sets
N^D(B) → N^D(B′). The route: Kerodon §2.3.4. A map φ of simplicial sets determines F on objects and 1-morphisms by
its action on vertices and edges; a 2-morphism γ : f ⟶ f′ is encoded by the 2-simplex with faces (f, 𝟙, f′) and
2-morphism `(ρ_ f).hom ≫ γ`, which defines `F.map₂`; the composition constraint `F.mapComp f g` is the image of the
2-simplex given by the identity of f ≫ g; the lax functor axioms are read off from the images of 3-simplices by
Part InfinityCategoryFoundations §4.3 (tag 00A2); injectivity and N^D(F) = φ follow from Part
InfinityCategoryFoundations §4.3 (tag 00A3).

*Needs:* Part InfinityCategoryFoundations §4.3 (tags 009U, 00A2, 00A3); Mathlib `StrictlyUnitaryLaxFunctor.mk'`.

**1.0.3.** Prove that pseudofunctors are detected by thin 2-simplices (Kerodon, Cor. 2.3.2.8, tag 00AJ; Cor.
2.3.4.5, tag 00AX). Let F : B → B′ be a strictly unitary lax functor of bicategories. Then every `F.mapComp f g` is
invertible (F underlies a `StrictlyUnitaryPseudofunctor`) if and only if N^D(F) carries thin 2-simplices of N^D(B)
to thin 2-simplices of N^D(B′). Consequently N^D restricts to a bijection between strictly unitary pseudofunctors B
→ B′ and maps N^D(B) → N^D(B′) preserving thin 2-simplices. The route: by Part InfinityCategoryFoundations §4.3
(tag 00AF), N^D(F) carries the 2-simplex of an isomorphism γ : f ≫ g ⟶ h to the 2-simplex of `F.mapComp f g ≫
F.map₂ γ`, which is invertible for all γ if and only if `F.mapComp f g` is; combine with §1.0.2.

*Needs:* §1.0.2; Part InfinityCategoryFoundations §4.3 (tag 00AF); Mathlib `StrictlyUnitaryPseudofunctor`,
`StrictlyUnitaryPseudofunctor.toStrictlyUnitaryLaxFunctor`.

**1.0.4.** Construct the path bicategory of a partially ordered set and prove its universal property (Kerodon,
Constr. 2.3.5.1, tag 00BA; Constr. 2.3.5.4, tag 00BC; Thm 2.3.5.6, tag 00BE; Cor. 2.3.5.7, tag 00BF). For a
partially ordered set Q, Path₂[Q] is the strict bicategory with objects the elements of Q, with category of
1-morphisms from x to y the set of finite chains S ⊆ Q with least element x and greatest element y, ordered by
reverse inclusion (one 2-morphism S ⟶ T exactly when T ⊆ S), with identity {x} and composition given by union. The
lax functor T_Q : `LocallyDiscrete Q` → Path₂[Q] is the identity on objects, sends x ≤ y to {x, y} and has
composition constraint the 2-morphism {x, y, z} ⟶ {x, z}; it is strictly unitary. For every strict bicategory C,
composition with T_Q is a bijection from the strict functors Path₂[Q] → C (pseudofunctors whose structure
isomorphisms are identities, Mathlib `StrictPseudofunctor`) to the strictly unitary lax functors `LocallyDiscrete
Q` → C. Consequently, for a strict bicategory C, the n-simplices of N^D(C) are the strict functors Path₂[Fin (n +
1)] → C, naturally in n. API: for a linear order J in which intervals are finite, the category of 1-morphisms of
Path₂[J] from i to j is the opposite of Mathlib's category `SimplicialThickening.Path i j`, compatibly with
composition (Kerodon, Rem. 2.3.5.2, tag 00JL); the unique strict functor Path₂[Q] → `LocallyDiscrete Q` that is the
identity on objects is a retraction of T_Q (Kerodon, Rem. 2.3.5.3, tag 00BB; Rem. 2.3.5.5, tag 00BD). The route:
Kerodon's proof of Thm 2.3.5.6: a strictly unitary lax functor F extends to chains by F⁺({x₀ < … < x_m}) = F(x₀ ≤
x₁) ≫ … ≫ F(`x_{m−1}` ≤ x_m), with 2-morphisms obtained from the composition constraints of F, well defined by the
associativity axiom.

*Needs:* Mathlib `Bicategory.Strict`, `StrictPseudofunctor`, `SimplicialThickening.Path`,
`StrictlyUnitaryLaxFunctor`.

**1.0.5.** Construct the simplicial category of a strict bicategory (Kerodon, Ex. 2.4.2.8, tag 00KA; Rem. 2.4.2.9,
tag 00KB). For a strict bicategory C, the simplicial category C_Δ has the objects of C, morphism simplicial sets
`Hom_{C_Δ}(X, Y)` = `nerve (X ⟶ Y)`, and composition and identities induced by those of C through the
product-preserving functor `nerve`. Its underlying ordinary category is the underlying category of C, and strict
functors C → C′ of strict bicategories correspond bijectively to simplicial functors C_Δ → C′_Δ. API: C_Δ is
locally Kan if and only if C is locally a groupoid (Kerodon, Rem. 2.4.2.11, tag 00KD); for an ordinary category
regarded as a locally discrete strict bicategory, C_Δ is the constant simplicial category (Kerodon, Rem. 2.4.2.10,
tag 00KC); the conjugate simplicial category of C_Δ, with morphism simplicial sets `(nerve (X ⟶ Y)).op`, is the
simplicial category of the conjugate strict bicategory, with categories of 1-morphisms `(X ⟶ Y)ᵒᵖ` (Kerodon, Ex.
2.4.2.12, tag 00KE; Rem. 2.4.2.14, tag 00KG).

*Needs:* Mathlib `nerve`, `Bicategory.Strict`, `CategoryTheory.SimplicialCategory`, `EnrichedFunctor`,
`CatEnriched`.

**1.0.6.** Prove the comparison of the homotopy coherent nerve of a strict bicategory with its Duskin nerve
(Kerodon, Ex. 2.4.3.11, tag 00KY; Ex. 2.4.3.12, tag 00KZ). For a strict bicategory C there is an isomorphism of
simplicial sets N^hc(C_Δ) ≅ N^D(C), natural in strict functors, which is the identity on vertices and edges and
which carries the 2-simplex of N^hc(C_Δ) given by an edge μ : f ≫ g → h of `nerve (X ⟶ Z)` to the 2-simplex of
N^D(C) given by the 2-morphism μ. For a locally discrete C it is the canonical comparison of `nerve C` with N^hc of
the constant simplicial category. The route: an n-simplex of N^hc(C_Δ) is a simplicial functor Path[Fin (n + 1)] →
C_Δ, where the simplicial path category Path[Fin (n + 1)] is (Path₂[Fin (n + 1)])_Δ; by §1.0.5 these are the strict
functors Path₂[Fin (n + 1)] → C, and by §1.0.4 these are the n-simplices of N^D(C). API: the orientation is
Kerodon's, in which the morphism simplicial sets of Path[Fin (n + 1)] are nerves of posets of chains ordered by
reverse inclusion; Mathlib's `SimplicialNerve`, built from `SimplicialThickening` with chains ordered by inclusion,
is N^hc of the conjugate simplicial category, so that `SimplicialNerve` of the conjugate of C_Δ is isomorphic to
N^D(C), and `SimplicialNerve` of C_Δ is isomorphic to the Duskin nerve of the conjugate strict bicategory.

*Needs:* §1.0.4, §1.0.5; Part InfinityCategoryFoundations §4.3 (tag 009U), §1.0 (tags 00KS, 00KN).

**1.0.7.** Construct the homotopy bicategory of a simplicial category (Kerodon, Constr. 2.4.6.16, tag 02BJ; Rem.
2.4.6.19, tag 02BM). For a simplicial category C, h₂C is the strict bicategory with the objects of C, with category of
1-morphisms from X to Y the homotopy category `hoFunctor.obj (Hom_C(X, Y))`, and with composition induced by that of C
through the monoidal structure of `SSet.hoFunctor`. The unit maps Hom_C(X, Y) → `nerve (hoFunctor.obj (Hom_C(X, Y)))`
form a simplicial functor U : C → (h₂C)_Δ which is the identity on objects; it is natural in simplicial functors. API:
the underlying category of h₂C is the underlying category of C (Kerodon, Rem. 2.4.6.17, tag 02BK); when every Hom_C(X,
Y) is an ∞-category, a 2-morphism of h₂C represented by an edge μ is invertible if and only if μ is an isomorphism of
Hom_C(X, Y); for C = `SSet.QCat` with its simplicial enrichment, h₂C is Mathlib's `SSet.QCat.strictBicategory`; for C
= Tau Ceti's `SSet.SpacesΔ`, h₂C is isomorphic to the homotopy 2-category h₂Kan of Part InfinityCategoryFoundations
§1.1.18, by the identity on objects and on 1-morphisms and, on categories of morphisms, by the isomorphisms between
the homotopy category and the fundamental groupoid of the Kan complex `Fun(X, Y)` (Part InfinityCategoryFoundations
§2.0.2); these are the identity on vertices and send the class of an edge to the class of the same edge, so they are
compatible with the product comparisons and with composition.

*Needs:* §1.0.5; Part InfinityCategoryFoundations §1.1.18 (tag 02BQ), §2.0.2 (tag 0052); Mathlib `SSet.hoFunctor`,
`SSet.hoFunctor.monoidal`, `nerveAdjunction`, `SSet.QCat.strictBicategory`; Tau Ceti `SSet.SpacesΔ`,
`SSet.Edge.IsEquivalence.isIso_homotopyCategoryHomMk`.

### 1.1 ∞-bicategories and the maps that reflect thin 2-simplices

This section defines ∞-bicategories and interior fibrations, compares them with ∞-categories, Duskin nerves and
inner fibrations, and proves the two properties of interior fibrations that the rest of the layer uses: they reflect
thin 2-simplices (§1.1.6) and their sources are ∞-bicategories (§1.1.7).

**1.1.1.** Define ∞-bicategories (Kerodon, Def. 5.4.1.1, tag 01W9; HTT, Convention 1.1.1.5, p. 5, uses the word for
the informal notion of (∞,2)-category). A simplicial set C is an ∞-bicategory if: (1) every map Λ[2, 1] → C extends to
a thin 2-simplex of C (Part InfinityCategoryFoundations §4.3 (tag 00AD)); (2) every degenerate 2-simplex of C is thin;
(3) for every n ≥ 3, every map σ₀ : Λ[n, 0] → C whose restriction σ₀|{0 < 1 < n} is left-degenerate extends to an
n-simplex of C; (4) for every n ≥ 3, every map σ₀ : Λ[n, n] → C whose restriction σ₀|{0 < n − 1 < n} is
right-degenerate extends to an n-simplex of C. The definition is a `Prop`-valued class on `SSet.{u}`. Vertices of an
∞-bicategory are called objects and edges morphisms; a 2-simplex σ witnesses h as a composition of f and g if σ is
thin with d₂σ = f, d₀σ = g and d₁σ = h (Kerodon, Rem. 5.4.1.3, tag 01WB). API:
- C is an ∞-bicategory if and only if `C.op` is (Kerodon, Rem. 5.4.1.4, tag 01WC); under the passage to opposites
  axioms (3) and (4) are exchanged;
- a simplicial set isomorphic to an ∞-bicategory is an ∞-bicategory; a product of two ∞-bicategories is an
  ∞-bicategory, and a 2-simplex of the product with thin components is thin; `Δ[0]` is an ∞-bicategory;
- by axiom (1), every pair of composable morphisms f : X → Y, g : Y → Z has a composition h together with a
  witnessing 2-simplex;
- when C is an ∞-category, a 2-simplex witnesses a composition in this sense if and only if it does so in the sense
  of ∞-categories (Mathlib `SSet.Edge.CompStruct`); when C = N^D(B), a 2-simplex witnesses a composition if and
  only if its 2-morphism f ≫ g ⟶ h is invertible (Part InfinityCategoryFoundations §4.3 (tag 00AF)).

In `Suggested.lean`: the class `IsInfinityBicategory`, with `IsThin`, a local copy of the definition of thin
2-simplices of Part InfinityCategoryFoundations §4.3 (tag 00AD), which that Part's `Suggested.lean` does not
prototype.

*Needs:* Part InfinityCategoryFoundations §4.3 (tag 00AD); Mathlib `SSet.horn`, `SSet.op`.

**1.1.2.** Prove that every ∞-category is an ∞-bicategory (Kerodon, Prop. 5.4.1.2, tag 01WA). The route: every
2-simplex of an ∞-category is thin (Part InfinityCategoryFoundations §4.3 (tag 00AD)), which gives (1) and (2); in
(3) and (4) the edge σ₀|{0 < 1}, respectively σ₀|{n − 1 < n}, is degenerate, hence an isomorphism, and the horn is
filled by Joyal's theorem on outer horns (Tau Ceti `SSet.Quasicategory.hornFilling_zero`,
`SSet.Quasicategory.hornFilling_last`).

In `Suggested.lean`: the theorem `isInfinityBicategory_of_quasicategory`, with the instance of
`IsInfinityBicategory` for every `SSet.Quasicategory` derived from it.

*Needs:* §1.1.1; Part InfinityCategoryFoundations §4.3 (tag 00AD), §7.1 (tag 019F); Tau Ceti
`SSet.Quasicategory.hornFilling_zero`, `SSet.Quasicategory.hornFilling_last`
(`TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.lean`).

**1.1.3.** Prove that the Duskin nerve of a bicategory is an ∞-bicategory (Kerodon, Prop. 5.4.1.5, tag 01WD). For
every bicategory B, the simplicial set N^D(B) is an ∞-bicategory. The route: (1) the horn (f, g) is filled by the
identity 2-morphism of f ≫ g, which is thin by Part InfinityCategoryFoundations §4.3 (tag 00AF); (2) is §1.0.1 (tag
00AH). For (4): if n ≥ 5 use Part InfinityCategoryFoundations §4.3 (tag 00A3); if n = 3, the hypothesis says that
f₂₃ = 𝟙 and μ₀₂₃ is a unitor, and the equation of Part InfinityCategoryFoundations §4.3 (tag 00A2) has a unique
solution μ₀₁₂ because μ₀₂₃ is invertible and whiskering with an identity 1-morphism is an equivalence of categories;
if n = 4, the equation for the missing face {0 < 1 < 2 < 3} follows from the four equations carried by the horn, the
pentagon identity, the invertibility of μ₀₃₄ and the faithfulness of whiskering with the identity f₃₄. (3) follows
by applying (4) to Bᵒᵖ with N^D(Bᵒᵖ) ≅ N^D(B)ᵒᵖ (Part InfinityCategoryFoundations §4.3, tag 009X).

*Needs:* §1.0.1, §1.1.1; Part InfinityCategoryFoundations §4.3 (tags 009U, 009X, 00A2, 00A3, 00AF).

**1.1.4.** Define interior fibrations (Kerodon, Def. 5.4.2.1, tag 01WG). Let D be an ∞-bicategory. A morphism of
simplicial sets q : C → D is an interior fibration if: (a) every lifting problem of Λ[n, i] ⊆ Δ[n] against q given by
σ₀ : Λ[n, i] → C and σ̄ : Δ[n] → D has a solution, provided that 0 < i < n and σ̄|{i − 1 < i < i + 1} is a thin
2-simplex of D; (b) for every vertex X of C, the degenerate edge at X is q-cartesian and q-cocartesian. API:
- q is an interior fibration if and only if `q.op` is (Kerodon, Rem. 5.4.2.3, tag 01WJ);
- interior fibrations are stable under pullback along morphisms F : D′ → D of ∞-bicategories that carry thin
  2-simplices to thin 2-simplices (Kerodon, Rem. 5.4.2.4, tag 01WK);
- for every object X of D, the fiber of an interior fibration over X is an ∞-category (Kerodon, Rem. 5.4.2.5, tag
  01WL);
- isomorphisms of simplicial sets onto an ∞-bicategory are interior fibrations; the identity is one.

*Needs:* §1.1.1; Part CartesianFibrations §1.1 (tag 01T5).

**1.1.5.** Prove that over an ∞-category interior fibrations are inner fibrations (Kerodon, Ex. 5.4.2.2, tag 01WH).
Let D be an ∞-category and q : C → D a morphism of simplicial sets. Then q is an interior fibration if and only if
q is an inner fibration (Mathlib `SSet.InnerFibration`); in this case C is an ∞-category. The route: every
2-simplex of D is thin, so (a) is the inner fibration condition; for an inner fibration of ∞-categories every
degenerate edge is cartesian and cocartesian by Part CartesianFibrations §1.1 (tag 01TC).

*Needs:* §1.1.4; Part InfinityCategoryFoundations §4.3 (tag 00AD); Part CartesianFibrations §1.1 (tag 01TC).

**1.1.6.** Prove that interior fibrations reflect thin 2-simplices (Kerodon, Lemma 5.4.2.6, tag 01WM). Let D be an
∞-bicategory, q : C → D an interior fibration and σ a 2-simplex of C. If q(σ) is thin in D, then σ is thin in C.
The route: given τ₀ : Λ[n, i] → C through σ, extend q ∘ τ₀ to Δ[n] by thinness of q(σ), then lift by condition (a)
of §1.1.4.

*Needs:* §1.1.4; Part InfinityCategoryFoundations §4.3 (tag 00AD).

**1.1.7.** Prove that the source of an interior fibration is an ∞-bicategory (Kerodon, Prop. 5.4.2.8, tag 01WP).
Let D be an ∞-bicategory and q : C → D an interior fibration. Then C is an ∞-bicategory. The route:
(1) compose the images in D by a thin 2-simplex, lift it by §1.1.4(a), and apply §1.1.6; (2) by §1.1.6, since q
carries degenerate 2-simplices to degenerate ones; (3) extend q ∘ τ₀ in D, then lift using that the degenerate edge
τ₀|{0 < 1} is q-cocartesian; (4) is (3) for `q.op`.

*Needs:* §1.1.1, §1.1.4, §1.1.6.

**1.1.8.** Prove that interior fibrations compose (Kerodon, Prop. 5.4.2.9, tag 01WQ). Let F : C → D and G : D → E
be interior fibrations, with E (hence D and C) an ∞-bicategory. Then G ∘ F is an interior fibration. The route:
solve each of the three kinds of lifting problem (inner horn with thin image in E, Λ[n, 0] with degenerate initial
edge, Λ[n, n] with degenerate final edge) first against G and then against F; in the inner case the lift to D has
thin {i − 1 < i < i + 1}-face by §1.1.6.

*Needs:* §1.1.4, §1.1.6, §1.1.7.

### 1.2 Lifting along slices, pinched morphism spaces and thinness through cartesian edges

This section proves that slices and coslices of an ∞-bicategory are interior fibrations over it (§1.2.2) and
∞-bicategories (§1.2.4), that its pinched morphism spaces are ∞-categories (§1.2.5), and the local thinness
criterion (§1.2.8) with its form for arbitrary slices (§1.2.9). All of these rest on the lifting property of
restriction maps between slices (§1.2.1). Layer 3 uses §1.2.2 and §1.2.4 for `𝐐𝐂_Obj`, §1.2.5 for the
morphism spaces of `𝐐𝐂`, and Layer 2 uses §1.2.8.

**1.2.1.** Prove the lifting property of restriction maps between slices (Kerodon, Prop. 5.4.3.8, tag 01X1). Let f :
K → C be a morphism of simplicial sets, K₀ ⊆ K a simplicial subset, f₀ = f|K₀, and consider a lifting problem of
Λ[m, i] ⊆ Δ[m] against the restriction map `C_{/f} → C_{/f₀}`, given by σ₀ : `Λ[m, i] → C_{/f}` and σ̄ :
`Δ[m] → C_{/f₀}`, with m ≥ 2. A solution exists in each of the following cases: (a) C is an ∞-bicategory, i = 0, and
the edge σ₀|{0 < 1} of `C_{/f}` is degenerate; (b) 0 < i < m and the image in C of the 2-simplex σ̄|{i − 1 < i < i +
1} of `C_{/f₀}` is thin; (c) i = m and, for every vertex x of K, the 2-simplex (σ₀|{m − 1 < m})_x of C is thin.
Dually, for the restriction map `C_{f/} → C_{f₀/}`: a solution exists if C is an ∞-bicategory, i = m and σ₀|{m − 1 <
m} is degenerate; if 0 < i < m and the image of σ̄|{i − 1 < i < i + 1} in C is thin; if i = 0 and (σ₀|{0 < 1})_x is
thin for every vertex x of K. The route: Kerodon's proof. The problem is an extension problem along (Λ[m, i] ⋆ K) ∪
(Δ[m] ⋆ K₀) ⊆ Δ[m] ⋆ K; this inclusion is a transfinite composition of pushouts of the inclusions (Λ[m, i] ⋆ Δ[n]) ∪
(Δ[m] ⋆ ∂Δ[n]) ⊆ Δ[m] ⋆ Δ[n], indexed by the nondegenerate simplices of K not in K₀ (the skeletal filtration, in place
of Kerodon's use of Zorn's lemma), and each of these is the horn inclusion Λ[m + 1 + n, i] ⊆ Δ[m + 1 + n] by Tau Ceti
`SSet.join.preimage_unionJoin_horn_boundary` (Kerodon, tag 018N). For 0 < i ≤ m the face {i − 1 < i < i + 1} of that
horn is thin by (b) or (c); for i = 0 the face {0 < 1 < m + 1 + n} is left-degenerate and axiom (3) applies. The
coslice statement is the slice statement for `C.op`.

*Needs:* §1.1.1; Part InfinityCategoryFoundations §4.3 (tag 00AD); Tau Ceti
`SSet.join.preimage_unionJoin_horn_boundary`, `SSet.slice`, `SSet.slice.homEquiv`, `SSet.coslice`,
`SSet.coslice.opSliceIso`; Mathlib `SSet.Subcomplex` and the skeletal filtration of a pair.

**1.2.2.** Prove that slice projections are interior fibrations (Kerodon, Prop. 5.4.3.1, tag 01WU). Let C be an
∞-bicategory and f : K → C a morphism of simplicial sets. Then the projections `C_{f/} → C` and `C_{/f} → C` are
interior fibrations. The route: §1.2.1 with K₀ = ∅; for the Λ[m, m]-problems with degenerate final edge, each
2-simplex (σ₀|{m − 1 < m})_x is left-degenerate, hence thin by axiom (2), so case (c) applies.

*Needs:* §1.1.1, §1.1.4, §1.2.1.

**1.2.3.** Prove the reformulation of the outer horn axioms through slices (Kerodon, Rem. 5.4.3.3, tag 01WW). Let C
be a simplicial set. Axiom (3) of §1.1.1 holds for C if and only if, for every vertex X of C, every degenerate edge
of `C_{/X}` is cocartesian for the projection `C_{/X} → C`. Axiom (4) holds if and only if, for every vertex X,
every degenerate edge of `C_{X/}` is cartesian for the projection `C_{X/} → C`. The route: a lifting problem of Λ[n,
0] ⊆ Δ[n] against `C_{/X} → C` whose initial edge is degenerate is an extension problem for a map Λ[n + 1, 0] → C
whose face {0 < 1 < n + 1} is left-degenerate, and conversely (Tau Ceti
`SSet.join.preimage_unionJoin_horn_boundary`, tag 018N, with K = Δ[0]).

*Needs:* §1.1.1; Tau Ceti `SSet.join.preimage_unionJoin_horn_boundary`; Part CartesianFibrations §1.1 (tag 01T5).

**1.2.4.** Prove that slices of ∞-bicategories are ∞-bicategories (Kerodon, Cor. 5.4.3.4, tag 01WX). Let C be an
∞-bicategory and f : K → C a morphism of simplicial sets. Then `C_{f/}` and `C_{/f}` are ∞-bicategories. The route:
§1.2.2 and §1.1.7.

*Needs:* §1.1.7, §1.2.2.

**1.2.5.** Prove that the pinched morphism spaces of an ∞-bicategory are ∞-categories (Kerodon, Cor. 5.4.3.5, tag
01WY). Let C be an ∞-bicategory with objects X and Y. Then Hom^L_C(X, Y) and Hom^R_C(X, Y) are ∞-categories. The
route: they are fibers of the interior fibrations `C_{X/} → C` and `C_{/Y} → C` (§1.2.2, §1.1.4).

*Needs:* §1.1.4, §1.2.2; Part InfinityCategoryFoundations §10.4 (tag 01KX).

**1.2.6.** Prove that interior fibrations induce fibrations of pinched morphism spaces (Kerodon, Prop. 5.4.2.10, tag
01WR; HTT, Lemma 2.4.4.1, p. 130). Let F : C → D be an interior fibration of ∞-bicategories and let X, Y be objects of
C. Then: (1) the induced map of left-pinched morphism spaces Hom^L_C(X, Y) → Hom^L_D(F X, F Y) is a right fibration;
(2) the induced map of right-pinched morphism spaces Hom^R_C(X, Y) → Hom^R_D(F X, F Y) is a left fibration; (3) if D
is an ∞-category, so that F is an inner fibration of ∞-categories, both maps are Kan fibrations. Here
`Hom^L_C(X, Y) = C_{X/} ×_C {Y}` and `Hom^R_C(X, Y) = {X} ×_C C_{/Y}` are the pinched morphism spaces of Part
InfinityCategoryFoundations §10.4 (tag 01KX), Tau Ceti `SSet.leftMappingSpace` and `SSet.rightMappingSpace`. The
route: a lifting problem of Λ[n, i] ⊆ Δ[n] against the map in (2) with 0 ≤ i < n is a lifting problem of Λ[n + 1, i] ⊆
Δ[n + 1] against F whose restriction to {0 < … < n} is constant at X; for i = 0 the initial edge is degenerate, hence
F-cocartesian, and for 0 < i < n the face {i − 1 < i < i + 1} maps to a degenerate, hence thin, 2-simplex of D. (1) is
(2) for `F.op`. (3) follows since the targets are Kan complexes (Part InfinityCategoryFoundations §10.4, tag 01L0) and
a left or right fibration over a Kan complex is a Kan fibration (Part InfinityCategoryFoundations §7.2, tag 01NV).

*Needs:* §1.1.1, §1.1.4, §1.1.5; Part InfinityCategoryFoundations §10.4 (tags 01KX, 01L0), §7.2 (tag 01NV); Tau
Ceti `SSet.leftMappingSpace`, `SSet.rightMappingSpace`.

**1.2.7.** Prove the existence of lifts with thin components (Kerodon, Prop. 5.4.3.11, tag 01X5; Prop. 5.4.3.9, tag
01X3; Rem. 5.4.3.10, tag 01X4). Let C be an ∞-bicategory, f : K → C a morphism of simplicial sets, K₀ ⊆ K a
simplicial subset, f₀ = f|K₀ and q : `C_{/f} → C_{/f₀}` the restriction map. Let Y be a vertex of `C_{/f}` and let ū
be an edge of `C_{/f₀}` with target q(Y) such that ū_x is a thin 2-simplex of C for every vertex x of K₀. Then there
is an edge u of `C_{/f}` with target Y and q(u) = ū such that u_x is thin for every vertex x of K. In particular (K₀
= ∅): for the projection q : `C_{/f} → C`, every vertex Y of `C_{/f}` and every edge ū : X → q(Y) of C, there is a
lift u of ū with target Y such that u_z is thin for every vertex z of K; such a lift is q-cartesian. Dually for
coslices: an edge of `C_{f₀/}` with source the image of a vertex Y of `C_{f/}` and with thin components lifts to an
edge of `C_{f/}` with source Y and thin components, and such lifts over C are cocartesian. The route: by the
skeletal filtration as in §1.2.1, reduce to K = Δ[n], K₀ = ∂Δ[n], where the problem is to extend a map Λ[n + 2, 1] →
C; for n > 0 the face {0 < 1 < 2} is thin by hypothesis, and for n = 0 axiom (1) gives a thin filler. Cartesianness
is case (c) of §1.2.1.

*Needs:* §1.1.1, §1.2.1; Tau Ceti `SSet.join.preimage_unionJoin_horn_boundary` (tag 018N).

**1.2.8.** Prove the local thinness criterion (Kerodon, Thm 5.4.4.1, tag 01X8). Let C be an ∞-bicategory and σ a
2-simplex of C with vertices X, Y, Z. Let q : `C_{/Z} → C` and q′ : `C_{X/} → C` be the projections, and regard σ as
an edge of `C_{/Z}` (from d₁σ to d₀σ, lying over d₂σ) and as an edge of `C_{X/}` (from d₂σ to d₁σ, lying over d₀σ).
The following are equivalent: (1) σ is thin; (2) σ is q-cartesian as an edge of `C_{/Z}`; (3) σ is locally q-cartesian
as an edge of `C_{/Z}`; (4) σ is q′-cocartesian as an edge of `C_{X/}`; (5) σ is locally q′-cocartesian as an edge of
`C_{X/}`. The route: Kerodon's proof. (1) ⇒ (2) is case (c) of §1.2.1 with K = Δ[0]; (2) ⇒ (3) is Part
CartesianFibrations §1.2 (tag 01U0). For (3) ⇒ (1), prove by induction on n ≥ 3 that every locally q-cartesian σ has
the extension property (1_n) of Part InfinityCategoryFoundations §4.3 (tag 00AD) for horns Λ[n, i] of dimension n.
Choose a thin σ′ with the same d₀ and d₂ (axiom (1)); both σ and σ′ are cartesian edges, over the nondegenerate edge,
of the inner fibration `Δ[1] ×_C C_{/Z} → Δ[1]` (§1.2.2, §1.1.4, §1.1.5), so by uniqueness of locally cartesian lifts
(Part CartesianFibrations §1.2, tag 01U5) there is a 3-simplex ρ of C with d₀ρ = σ, d₁ρ = σ′, d₃ρ left-degenerate and
d₂ρ = σ″ an isomorphism of the ∞-category Hom^R_C(X, Z), hence locally q-cartesian (Part CartesianFibrations §1.2, tag
01U3) and subject to the inductive hypothesis. Given μ₀ : Λ[n, i] → C through σ, build an (n + 1)-simplex ν of C whose
(i − 1)-st face restricts to μ₀ on the horn, whose face {i − 1 < i < i + 1 < i + 2} is ρ and whose faces {j < i − 1 <
i} and {i − 1 < i < j} are degenerate, by extending successively over the simplicial subsets K₀ ⊊ K₁ ⊊ K₂ ⊊ K₃ ⊊ K₄ ⊊
Δ[n + 1] of Kerodon's proof; each step fills horns whose relevant face is degenerate, is σ′, or is σ″ in dimension <
n. (1) ⇔ (4) ⇔ (5) is the same statement for `C.op`.

*Needs:* §1.1.1, §1.1.4, §1.1.5, §1.2.1, §1.2.2, §1.2.5; Part InfinityCategoryFoundations §4.3 (tag 00AD); Part
CartesianFibrations §1.1 (tag 01T5), §1.2 (tags 01TX, 01U0, 01U3, 01U5).

**1.2.9.** Prove the characterization of cartesian edges of slices (Kerodon, Cor. 5.4.4.2, tag 01X9). Let C be an
∞-bicategory, f : K → C a morphism of simplicial sets and u an edge of `C_{/f}`; let q : `C_{/f} → C` be the
projection. The following are equivalent: (1) for every vertex z of K, the 2-simplex u_z of C is thin; (2) u is
q-cartesian; (3) u is locally q-cartesian. Dually, for an edge v of `C_{f/}` and the projection q′ : `C_{f/} → C`:
v_x is thin for every vertex x of K if and only if v is q′-cocartesian, if and only if v is locally q′-cocartesian.
The route: (1) ⇒ (2) is case (c) of §1.2.1. For (3) ⇒ (1), fix z, put Z = f(z), and factor q as `C_{/f} → C_{/Z} → C`;
by §1.2.8 it suffices that the image of u in `C_{/Z}` be locally cartesian. Lift q(u) to an edge u′ with thin
components and the same target (§1.2.7); in the ∞-category `Δ[1] ×_C C_{/f}` the edges u and u′ are cartesian over
the nondegenerate edge, so they differ by an isomorphism v of the fiber `{X} ×_C C_{/f}` (Part CartesianFibrations
§1.2, tag 01U5); the image of v in `{X} ×_C C_{/Z}` is an isomorphism, the image of u′ is locally cartesian by
§1.2.8, hence so is the image of u.

*Needs:* §1.2.1, §1.2.2, §1.2.7, §1.2.8; Part CartesianFibrations §1.2 (tags 01U0, 01U5).

### 1.3 The pith, isomorphisms and slices over the pith

This section constructs the pith of an ∞-bicategory and proves that it is an ∞-category (§1.3.4), defines the
isomorphisms of an ∞-bicategory (§1.3.6), and proves that slices and coslices restricted to the pith are cartesian
and cocartesian fibrations whose cartesian edges are those with thin components (§1.3.8), the input of the
four-out-of-five property (§1.4.5) and of the description of piths of slices (§1.5.1).

**1.3.1.** Construct the pith (Kerodon, Constr. 5.4.5.1, tag 01XB). For an ∞-bicategory C, Pith(C) ⊆ C is the
simplicial subset (`SSet.Subcomplex`) of those simplices σ : Δ[n] → C that carry every 2-simplex of Δ[n] to a thin
2-simplex of C. API:
- a simplex belongs to Pith(C) as soon as it carries every nondegenerate 2-simplex of Δ[n] to a thin 2-simplex; in
  particular Pith(C) contains every vertex and every edge of C, and a 2-simplex of C belongs to Pith(C) if and only
  if it is thin (Kerodon, Rem. 5.4.5.2, tag 01XC);
- Pith(C) is the largest simplicial subset of C all of whose 2-simplices are thin in C (Kerodon, Rem. 5.4.5.3, tag
  01XD);
- Pith(C) = C if and only if C is an ∞-category (Kerodon, Ex. 5.4.5.5, tag 01XF, with Part
  InfinityCategoryFoundations §4.3 (tag 00AD) and axiom (1) for the converse);
- Pith(`C.op`) = Pith(C)`.op` as simplicial subsets of `C.op`; an isomorphism C ≅ C′ of simplicial sets restricts
  to an isomorphism Pith(C) ≅ Pith(C′).

In `Suggested.lean`: `pith`, defined for every simplicial set by the same condition.

*Needs:* §1.1.1; Part InfinityCategoryFoundations §4.3 (tag 00AD); Mathlib `SSet.Subcomplex`.

**1.3.2.** Define the inner exchange property (Kerodon, Def. 5.4.5.7, tag 01XH). A collection T of 2-simplices of a
simplicial set C has the inner exchange property if for every 3-simplex σ of C such that σ|{0 < 1 < 2} and σ|{1 < 2
< 3} belong to T, the face σ|{0 < 1 < 3} belongs to T if and only if σ|{0 < 2 < 3} does. API: T has the inner
exchange property in C if and only if T, regarded as a collection of 2-simplices of `C.op`, has it (Kerodon, Rem.
5.4.5.8, tag 01XJ); if F : C → D is a morphism of simplicial sets and T is a collection of 2-simplices of D with
the inner exchange property, then F⁻¹(T) has it (Kerodon, Rem. 5.4.5.9, tag 01XK).

*Needs:* Mathlib `SSet`.

**1.3.3.** Prove the inner exchange property of thin 2-simplices (Kerodon, Prop. 5.4.5.10, tag 01XL). In an
∞-bicategory C the collection of thin 2-simplices has the inner exchange property. The route: let σ be a 3-simplex
with σ|{0 < 1 < 2} and σ|{1 < 2 < 3} thin and let Z = σ(3). The pullback `E = Δ[2] ×_C C_{/Z}` of the interior
fibration `C_{/Z} → C` along the thin 2-simplex σ|{0 < 1 < 2} is an inner fibration over Δ[2] (§1.2.2, §1.1.4,
§1.1.5), and σ is a 2-simplex of E over the nondegenerate 2-simplex, with edges f, g, h corresponding to σ|{0 < 1 <
3}, σ|{1 < 2 < 3}, σ|{0 < 2 < 3}. By §1.2.8, g is cartesian; by the two-out-of-three property of cartesian edges
(Part CartesianFibrations §1.2, tag 01TS) f is cartesian if and only if h is; for edges of E over Δ[2], cartesian
and locally cartesian agree with the corresponding property in `C_{/Z}` over C by base change (Part
CartesianFibrations §1.1, tag 01TD; §1.2, tag 01U1), and §1.2.8 translates back to thinness.

*Needs:* §1.1.4, §1.1.5, §1.2.2, §1.2.8, §1.3.2; Part CartesianFibrations §1.1 (tag 01TD), §1.2 (tags 01TS, 01U1).

**1.3.4.** Prove that the pith is an ∞-category (Kerodon, Prop. 5.4.5.6, tag 01XG). For an ∞-bicategory C, the
simplicial set Pith(C) is an ∞-category. The route: a horn Λ[2, 1] → Pith(C) is filled by a thin 2-simplex (axiom
(1)); for n ≥ 3 a horn Λ[n, i] → Pith(C), 0 < i < n, extends to an n-simplex of C because its face {i − 1 < i < i +
1} is thin; for n ≥ 4 the horn contains the 2-skeleton, and for n = 3 the remaining 2-dimensional face is thin by
§1.3.3.

In `Suggested.lean`: the theorem `quasicategory_pith`, with the instance of `SSet.Quasicategory (pith C)` for
`IsInfinityBicategory C` derived from it.

*Needs:* §1.1.1, §1.3.1, §1.3.3.

**1.3.5.** Prove that the pith of a Duskin nerve is the Duskin nerve of the pith (Kerodon, Ex. 5.4.5.4, tag 01XE;
Rem. 2.3.2.10, tag 00AP). For a bicategory B, the inclusion pseudofunctor `Bicategory.Pith.inclusion` from
`Bicategory.Pith B` to B is strictly unitary and induces an isomorphism of simplicial sets N^D(`Bicategory.Pith B`)
≅ Pith(N^D(B)). The route: by Part InfinityCategoryFoundations §4.3 (tag 00A2) an n-simplex of N^D(B) lies in the
image if and only if all its 2-morphisms `μ_{ijk}` are invertible, which by Part InfinityCategoryFoundations §4.3
(tag 00AF) is membership in the pith.

*Needs:* §1.1.3, §1.3.1; Part InfinityCategoryFoundations §4.3 (tags 00A2, 00AF); Mathlib `Bicategory.Pith`,
`Bicategory.Pith.inclusion`.

**1.3.6.** Define isomorphisms in an ∞-bicategory (Kerodon, Def. 5.4.5.12, tag 047R). A morphism f : X → Y of an
∞-bicategory C is an isomorphism if it is an isomorphism of the ∞-category Pith(C) (`SSet.Edge.IsEquivalence` for
the corresponding edge of Pith(C)); objects X, Y are isomorphic if there is an isomorphism between them.
Explicitly, f is an isomorphism if and only if there are a morphism g : Y → X and thin 2-simplices witnessing the
degenerate edges at X and at Y as compositions of f and g and of g and f. API: for an ∞-category this is the usual
notion; degenerate edges are isomorphisms; isomorphisms in C and in `C.op` correspond; a 1-morphism f of a
bicategory B is an isomorphism of N^D(B) if and only if it is the 1-morphism of an equivalence in B (Mathlib
`Bicategory.Equivalence`), by §1.3.5 and Part InfinityCategoryFoundations §4.3 (tag 00AC) (Kerodon, Def. 2.2.8.17,
tag 02B1).

*Needs:* §1.3.1, §1.3.4, §1.3.5; Tau Ceti `SSet.Edge.IsEquivalence`; Mathlib `Bicategory.Equivalence`.

**1.3.7.** Prove that the pinched morphism spaces of the pith are the cores (Kerodon, Prop. 5.4.5.13, tag 01XN).
Let C be an ∞-bicategory with objects X, Y. The inclusion Pith(C) ⊆ C induces isomorphisms of simplicial sets
`Hom^L_{Pith(C)}(X, Y) ≅ Hom^L_C(X, Y)^≃` and `Hom^R_{Pith(C)}(X, Y) ≅ Hom^R_C(X, Y)^≃` onto the cores (Tau Ceti
`SSet.core`) of the ∞-categories of §1.2.5. The route: an n-simplex of Hom^R_C(X, Y) is an (n + 1)-simplex τ of C
constant at X on its first n + 1 vertices; its 2-dimensional faces are degenerate, or lie in the constant face, or
are cones on edges of the n-simplex, and the latter are thin if and only if the corresponding edge of Hom^R_C(X, Y)
is an isomorphism: a 2-simplex with degenerate d₂ is locally cartesian in `C_{/Y}` if and only if it is an
isomorphism in the fiber (§1.2.8 and Part CartesianFibrations §1.2, tag 01U3).

*Needs:* §1.2.5, §1.2.8, §1.3.1; Part CartesianFibrations §1.2 (tag 01U3); Part InfinityCategoryFoundations §7.2
(tag 01D0); Tau Ceti `SSet.core`.

**1.3.8.** Prove that slices restricted to the pith are cartesian fibrations (Kerodon, Prop. 5.4.5.14, tag 01XP).
Let C be an ∞-bicategory and f : K → C a morphism of simplicial sets. Then:
(1) the projection π : `C_{/f} ×_C Pith(C) → Pith(C)` is a cartesian fibration of ∞-categories, and an edge u of
`C_{/f} ×_C Pith(C)` is π-cartesian if and only if u_z is a thin 2-simplex of C for every vertex z of K;
(2) the projection π′ : `C_{f/} ×_C Pith(C) → Pith(C)` is a cocartesian fibration of ∞-categories, and an edge v is
π′-cocartesian if and only if v_x is thin for every vertex x of K. The route: the inclusion Pith(C) ⊆ C carries
thin 2-simplices to thin 2-simplices, so π is an interior fibration over an ∞-category (§1.2.2, §1.1.4), hence an
inner fibration (§1.1.5). Edges with thin components are cartesian for `C_{/f} → C` (§1.2.9), hence π-cartesian by
base change (Part CartesianFibrations §1.1, tag 01TD); π-cartesian edges are locally cartesian for `C_{/f} → C`,
hence have thin components (§1.2.9); lifts with thin components exist by §1.2.7. (2) is (1) for `C.op`.

*Needs:* §1.1.4, §1.1.5, §1.2.2, §1.2.7, §1.2.9, §1.3.1, §1.3.4; Part CartesianFibrations §1.1 (tag 01TD), §1.3
(tag 01UA); Tau Ceti `SSet.CartesianFibration`, `SSet.CoCartesianFibration`.

### 1.4 Minimality of thin 2-simplices and the criterion for functors

This section defines functors of ∞-bicategories (§1.4.7) and proves the criterion that a morphism is a functor as
soon as it carries one witness of each composition to a thin 2-simplex (§1.4.8), with its consequence that interior
fibrations are functors and are compatible with piths (§1.4.9). The criterion rests on the minimality of the class
of thin 2-simplices (§1.4.6), which uses the inner exchange property (§1.3.3) and the four-out-of-five property
(§1.4.5); the latter is proved from the two-out-of-six property of isomorphisms (§1.4.2). Layer 2 uses §1.4.8 for
simplicial functors and Layer 3 uses §1.4.9 for `V`.

**1.4.1.** Define the two-out-of-six property (Kerodon, Def. 5.4.6.1, tag 01XR). A collection W of edges of a
simplicial set C has the two-out-of-six property if for every 3-simplex σ of C such that σ|{0 < 2} and σ|{1 < 3}
belong to W, the edges σ|{0 < 1}, σ|{1 < 2}, σ|{2 < 3} and σ|{0 < 3} belong to W. API: if W has the two-out-of-six
property, then for every 2-simplex of C, if two of its three faces belong to W so does the third (Kerodon, Exercise
5.4.6.2, tag 01XS; apply the definition to the three degeneracies of the 2-simplex); the inverse image of such a W
under a morphism of simplicial sets has the two-out-of-six property (Kerodon, Rem. 5.4.6.4, tag 01XU); W has the
property in C if and only if it has it in `C.op`.

*Needs:* Mathlib `SSet`.

**1.4.2.** Prove the two-out-of-six property of isomorphisms (Kerodon, Prop. 5.4.6.5, tag 0051). In an ∞-category C
the collection of isomorphisms has the two-out-of-six property. The route: an edge is an isomorphism if and only if
its class in the homotopy category is (Tau Ceti `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`), and
isomorphisms of an ordinary category satisfy two-out-of-six: if g ∘ f and h ∘ g are invertible then g has a left
and a right inverse.

*Needs:* §1.4.1; Tau Ceti `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`.

**1.4.3.** Prove the minimality of the class of isomorphisms (Kerodon, Prop. 5.4.6.6, tag 01XV). Let C be an
∞-category and W a collection of edges with the two-out-of-six property containing every degenerate edge. Then W
contains every isomorphism of C. The route: for an isomorphism f with homotopy inverse g, fill the horn Λ[3, 2]
given by witnesses of g ∘ f = id and f ∘ g = id and the degenerate 2-simplex s₀(f) to a 3-simplex with edges {0 <
2} and {1 < 3} degenerate and {0 < 1} equal to f.

*Needs:* §1.4.1; Mathlib `SSet.Edge.InvStruct`.

**1.4.4.** Define the four-out-of-five property (Kerodon, Def. 5.4.6.8, tag 01XX). A collection T of 2-simplices of
a simplicial set C has the four-out-of-five property if for every 4-simplex σ of C such that σ|{0 < 1 < 3}, σ|{0 <
2 < 4}, σ|{1 < 2 < 3} and σ|{2 < 3 < 4} belong to T, the face σ|{0 < 3 < 4} belongs to T. API: the inverse image of
such a T under a morphism of simplicial sets has the four-out-of-five property (Kerodon, Rem. 5.4.6.10, tag 01XZ).
The property is not self-dual: the corresponding property of T in `C.op` has hypotheses on the faces {1 < 3 < 4},
{0 < 2 < 4}, {1 < 2 < 3}, {0 < 1 < 2} and conclusion on {0 < 1 < 4} (Kerodon, Warning 5.4.6.9, tag 01XY).

*Needs:* Mathlib `SSet`.

**1.4.5.** Prove the four-out-of-five property of thin 2-simplices (Kerodon, Prop. 5.4.6.11, tag 01Y0). In an
∞-bicategory C the collection of thin 2-simplices has the four-out-of-five property, and so does its image in
`C.op`: for a 4-simplex σ, if σ|{0 < 1 < 3}, σ|{0 < 2 < 4}, σ|{1 < 2 < 3}, σ|{2 < 3 < 4} are thin then σ|{0 < 3 < 4}
is thin, and if σ|{1 < 3 < 4}, σ|{0 < 2 < 4}, σ|{1 < 2 < 3}, σ|{0 < 1 < 2} are thin then σ|{0 < 1 < 4} is thin. The
route: Kerodon's proof. Put X = σ(0) and let π : `E = C_{X/} ×_C Pith(C) → Pith(C)` be the cocartesian fibration of
§1.3.8. The edges σ|{0 < i} are objects Y_i of the fibers E_i over σ(i), and the 2-simplices σ|{0 < i < j} are
morphisms `f_{j,i}` : Y_i → Y_j of E. Covariant transport functors F_i : `E_{i−1} → E_i` along the edges σ|{i − 1 <
i} of Pith(C) (Part CartesianFibrations §3.1, tag 019N) factor `f_{i,i−1}` as a cocartesian edge followed by a
morphism g_i : F_i(`Y_{i−1}`) → Y_i of E_i. By §1.3.8 the claim is that `f_{4,3}` is π-cocartesian, equivalently
that g₄ is an isomorphism (Part CartesianFibrations §1.2, tag 01U5). Apply two-out-of-six in the homotopy category
of E₄ (§1.4.2) to the chain F₄F₃(g₂), F₄(g₃), g₄: the composite of the first two is an isomorphism because σ|{1 < 2
< 3} and σ|{0 < 1 < 3} are thin (the 3-simplex σ|{0 < 1 < 2 < 3} gives `f_{3,2} ∘ f_{2,1} = f_{3,1}`, and `f_{3,1}`
is cocartesian), and the composite of the last two because σ|{2 < 3 < 4} and σ|{0 < 2 < 4} are thin. The second
statement is the first for `C.op`.

*Needs:* §1.2.8, §1.3.1, §1.3.4, §1.3.8, §1.4.2, §1.4.4; Part CartesianFibrations §1.2 (tags 01TS, 01U5),
§3.1 (tag 019N).

**1.4.6.** Prove the minimality of the class of thin 2-simplices (Kerodon, Prop. 5.4.6.14, tag 01Y3). Let C be an
∞-bicategory and T a collection of 2-simplices of C such that: (1) every degenerate 2-simplex belongs to T;
(2) for every pair of composable morphisms f, g there is a thin 2-simplex σ in T with d₂σ = f and d₀σ = g; (3) T
has the inner exchange property; (4) T has the four-out-of-five property. Then every thin 2-simplex of C belongs to
T. The route: let σ be thin with faces f, g, h and choose σ′ ∈ T thin with faces f, g, h′. In the ∞-category
`E = Δ[1] ×_C C_{X/}` (pullback along g; §1.2.2, §1.1.5) both are cocartesian edges out of the same object (§1.2.8),
so they are isomorphic as objects of the coslice of E (Part CartesianFibrations §1.2, tag 01U5); a 2-simplex of that
coslice with a degenerate edge gives a 4-simplex τ of C with τ|{0 < 1 < 3} = σ′, with τ|{0 < 2 < 4}, τ|{1 < 2 < 3},
τ|{1 < 3 < 4}, τ|{2 < 3 < 4} right-degenerate and τ|{0 < 1 < 4} = σ. By (4), τ|{0 < 3 < 4} ∈ T, and by (3) applied
to τ|{0 < 1 < 3 < 4}, σ ∈ T.

*Needs:* §1.1.5, §1.2.2, §1.2.8, §1.3.2, §1.4.4; Part CartesianFibrations §1.2 (tag 01U5).

**1.4.7.** Define functors of ∞-bicategories (Kerodon, Def. 5.4.7.1, tag 01Y5). Let C and D be ∞-bicategories. A
functor from C to D is a morphism of simplicial sets F : C → D that carries thin 2-simplices of C to thin
2-simplices of D; this is a predicate on morphisms `C ⟶ D`. API:
- identities are functors and functors compose; isomorphisms of simplicial sets are functors; F is a functor if and
  only if `F.op` is;
- if D is an ∞-category, every morphism of simplicial sets C → D is a functor; for ∞-categories C and D the
  functors are all morphisms of simplicial sets (Kerodon, Ex. 5.4.7.2, tag 01Y6);
- F is a functor if and only if it carries Pith(C) into Pith(D); in that case Pith(F) : Pith(C) → Pith(D) is a
  functor of ∞-categories, and Pith is functorial for functors of ∞-bicategories (Kerodon, Rem. 5.4.7.4, tag 01Y8);
- a functor carries isomorphisms (§1.3.6) to isomorphisms (Kerodon, Rem. 5.4.7.5, tag 047S);
- if C is an ∞-category, every functor C → D factors uniquely through Pith(D), so that the inclusion induces a
  bijection between morphisms of simplicial sets C → Pith(D) and functors C → D; with §1.3.4 this characterizes
  Pith(D) up to unique isomorphism (Kerodon, Rem. 5.4.7.6, tag 01Y9);
- for bicategories B and B′, the functors N^D(B) → N^D(B′) are the maps N^D(F) for F a strictly unitary
  pseudofunctor, and the morphisms of simplicial sets are the maps N^D(F) for F a strictly unitary lax functor
  (§1.0.2, §1.0.3; Kerodon, Ex. 5.4.7.3, tag 01Y7; Rem. 5.4.7.7, tag 01YA);
- the vertices of the simplicial set `Fun(C, D)` are all morphisms of simplicial sets, not only the functors
  (Kerodon, Warning 5.4.7.8, tag 01YB).

*Needs:* §1.0.2, §1.0.3, §1.1.1, §1.3.1, §1.3.4, §1.3.6; Part InfinityCategoryFoundations §4.3 (tag 00AD).

**1.4.8.** Prove the criterion for functors (Kerodon, Prop. 5.4.7.9, tag 01YC). Let C and D be ∞-bicategories and F
: C → D a morphism of simplicial sets. Then F is a functor if and only if for every pair of composable morphisms f
: X → Y, g : Y → Z of C there is a thin 2-simplex σ of C with d₂σ = f and d₀σ = g such that F(σ) is thin in D. The
route: apply §1.4.6 to the collection T of 2-simplices σ of C with F(σ) thin; T contains the degenerate 2-simplices
by axiom (2) for D, and has the inner exchange and four-out-of-five properties as an inverse image (§1.3.2, §1.3.3,
§1.4.4, §1.4.5).

*Needs:* §1.3.2, §1.3.3, §1.4.4, §1.4.5, §1.4.6, §1.4.7.

**1.4.9.** Prove that interior fibrations are functors and are compatible with piths (Kerodon, Prop. 5.4.7.10, tag
01YD; Rem. 5.4.2.7, tag 01WN). Let F : C → D be an interior fibration of ∞-bicategories. Then:
(1) F is a functor; with §1.1.6, a 2-simplex σ of C is thin if and only if F(σ) is thin;
(2) the square formed by the inclusions Pith(C) ⊆ C, Pith(D) ⊆ D, F and Pith(F) is a pullback square;
(3) Pith(F) : Pith(C) → Pith(D) is an inner fibration of ∞-categories. The route: (1) by §1.4.8: compose F(f), F(g)
by a thin 2-simplex of D, lift it by §1.1.4(a); the lift is thin by §1.1.6. (2) by §1.1.6 applied to the
2-dimensional faces of a simplex. (3) Pith(F) is a pullback of F along the functor Pith(D) ⊆ D, hence an interior
fibration over an ∞-category (§1.1.4, §1.1.5).

*Needs:* §1.1.4, §1.1.5, §1.1.6, §1.3.1, §1.3.4, §1.4.7, §1.4.8.

### 1.5 Piths of slices as cartesian fibrations

This section describes the pith of a slice of an ∞-bicategory as a cartesian fibration over the pith (§1.5.1),
with its fibers, the pinched morphism spaces, and the left and right fibrations of the slices of the pith (§1.5.2).
Layer 2 applies §1.5.1 to the coslices of a homotopy coherent nerve, and Layer 3 obtains from §1.5.1 and §1.5.2 the
cocartesian fibration `V` and its cocartesian edges.

**1.5.1.** Prove that the piths of slices are cartesian fibrations over the pith (Kerodon, Cor. 5.4.7.11, tag 01YE).
Let C be an ∞-bicategory, f : K → C a morphism of simplicial sets, and q : `C_{/f} → C`, q′ : `C_{f/} → C` the
projections. Then: (1) Pith(q) : Pith(`C_{/f}`) → Pith(C) is a cartesian fibration of ∞-categories, and an edge u of
Pith(`C_{/f}`) is Pith(q)-cartesian if and only if u_z is thin in C for every vertex z of K; (2) Pith(q′) :
Pith(`C_{f/}`) → Pith(C) is a cocartesian fibration of ∞-categories, and an edge v is Pith(q′)-cocartesian if and only
if v_x is thin in C for every vertex x of K. Moreover `Pith(C_{/f}) = C_{/f} ×_C Pith(C)` and
`Pith(C_{f/}) = C_{f/} ×_C Pith(C)`; in particular the fiber of Pith(q′) over an object Y, for K = Δ[0] with image X,
is Hom^L_C(X, Y), and the fiber of Pith(q) over X, for K = Δ[0] with image Y, is Hom^R_C(X, Y). The route: §1.2.2,
§1.4.9(2) and §1.3.8.

*Needs:* §1.2.2, §1.2.4, §1.3.8, §1.4.9.

**1.5.2.** Prove the description of the pith of a slice over an object (Kerodon, Cor. 5.4.7.12, tag 01YF; Rem.
5.4.7.13, tag 01YG). Let C be an ∞-bicategory, Z an object and π : `C_{/Z} → C` the projection. Then: (1) Pith(π) :
Pith(`C_{/Z}`) → Pith(C) is a cartesian fibration of ∞-categories; (2) an edge of Pith(`C_{/Z}`) is Pith(π)-cartesian
if and only if the corresponding 2-simplex of C is thin, and then it is π-cartesian as an edge of `C_{/Z}`; (3) the
inclusion Pith(C) ⊆ C induces an isomorphism from `Pith(C)_{/Z}` onto the simplicial subset of Pith(`C_{/Z}`) of those
simplices all of whose edges are Pith(π)-cartesian; under it the right fibration `Pith(C)_{/Z} → Pith(C)` (Part
InfinityCategoryFoundations §5.6, tag 018F) is the underlying right fibration of the cartesian fibration Pith(π) (Part
CartesianFibrations §1.3, tag 01UN). Dually for `C_{Z/} → C`, cocartesian fibrations and left fibrations. The route:
(1), (2) are §1.5.1 with K = Δ[0] together with §1.2.8; (3) an n-simplex of `C_{/Z}` is an (n + 1)-simplex of C with
last vertex Z, it lies in Pith(`C_{/Z}`) with all edges cartesian exactly when all its 2-dimensional faces in C are
thin.

*Needs:* §1.2.8, §1.3.1, §1.5.1; Part InfinityCategoryFoundations §5.6 (tag 018F); Part CartesianFibrations §1.3
(tag 01UN).

**1.5.3.** Prove that restriction maps between slices are interior fibrations (Kerodon, Cor. 5.4.7.14, tag 01YH).
Let C be an ∞-bicategory, f : K → C a morphism of simplicial sets, K₀ ⊆ K a simplicial subset and f₀ = f|K₀. Then
the restriction maps `C_{f/} → C_{f₀/}` and `C_{/f} → C_{/f₀}` are interior fibrations of ∞-bicategories. The route:
the targets are ∞-bicategories by §1.2.4. The outer horn conditions are cases (a) and (c) of §1.2.1 (a degenerate
edge has left-degenerate, hence thin, components). For an inner horn whose face {i − 1 < i < i + 1} is thin in
`C_{/f₀}`, its image in C is thin because the interior fibration `C_{/f₀} → C` is a functor (§1.2.2, §1.4.9), so
case (b) of §1.2.1 applies.

*Needs:* §1.1.4, §1.2.1, §1.2.2, §1.2.4, §1.4.9.

### Examples

- For a bicategory B with a non-invertible 2-morphism γ : f ⟶ f′, the 2-simplex of N^D(B) with faces (f, 𝟙, f′)
  given by `(ρ_ f).hom ≫ γ` is not thin, N^D(B) is an ∞-bicategory and not an ∞-category, and the slice projections
  `N^D(B)_{/Z} → N^D(B)` are interior fibrations which are in general not inner fibrations (Kerodon, Warning
  5.4.3.2, tag 01WV).
- For objects X, Y of an ∞-bicategory C, the simplicial set Hom_C(X, Y) = {X} ×_C Fun(Δ[1], C) ×_C {Y} is in
  general not an ∞-category, while the pinched spaces Hom^L_C(X, Y) and Hom^R_C(X, Y) are (§1.2.5; Kerodon, Warning
  5.4.3.6, tag 01WZ).
- In N^D(B) the inner exchange property of §1.3.3 reads: in the cocycle equation of a 3-simplex with μ₀₁₂ and μ₁₂₃
  invertible, μ₀₂₃ is invertible if and only if μ₀₁₃ is (Kerodon, Rem. 5.4.5.11, tag 01XM).
- In the nerve of a category the identity morphisms have the two-out-of-three property and do not contain all
  isomorphisms, so §1.4.3 fails with two-out-of-six replaced by two-out-of-three (Kerodon, Warning 5.4.6.7, tag
  01XW).
- For a strict bicategory B and a 4-simplex of N^D(B) the four-out-of-five property is the two-out-of-six property
  of isomorphisms in the category X₀ ⟶ X₄ (Kerodon, Ex. 5.4.6.13, tag 01Y2); the five 2-dimensional faces not named
  in §1.4.5 need not be thin (Warning 5.4.6.12, tag 01Y1).
- For K₀ ⊆ K the map Pith(`C_{/f}`) → Pith(`C_{/f₀}`) induced by the interior fibration of §1.5.3 is in general not
  a cartesian fibration (Kerodon, Warning 5.4.7.15, tag 01YJ).
- An isomorphism of Duskin nerves need not come from a strict functor: strictness of a strictly unitary
  pseudofunctor is not a property of the map of Duskin nerves (Kerodon, Warning 2.3.2.9, tag 00AK), and the Duskin
  nerves of a bicategory and of its conjugate are unrelated (Warning 2.3.1.5, tag 009Y).

### Dependencies

The layer uses Mathlib's strict bicategories, strictly unitary lax functors, strictly unitary and strict
pseudofunctors, equivalences in bicategories, `Bicategory.Pith`, the simplicial thickening, simplicial and enriched
categories, the nerve and the homotopy category functor with its monoidal structure and adjunction,
`SSet.QCat.strictBicategory`, horns, opposites, subcomplexes and `SSet.Edge.InvStruct`; and Tau Ceti's slices and
coslices with the join of a horn and a boundary, outer horn filling in ∞-categories, isomorphisms of ∞-categories and
their detection in the homotopy category, cores, pinched morphism spaces, cartesian and cocartesian fibrations, the
simplicial category `SSet.SpacesΔ` and the horn-extension lemma for coskeletal simplicial sets. From Part
InfinityCategoryFoundations it uses the homotopy coherent nerve and path categories (§1.0), the homotopy 2-category
h₂Kan (§1.1.18), the homotopy category of a Kan complex as its fundamental groupoid (§2.0.2), the Duskin nerve and
thin 2-simplices (§4.3), slices of ∞-categories (§5.6), Joyal's theorem on outer horns (§7.1), cores and left and
right fibrations over Kan complexes (§7.2) and pinched morphism spaces (§10.4); from Part CartesianFibrations
cartesian, locally cartesian and cocartesian edges and cartesian fibrations (§1.1, §1.2, §1.3) and covariant transport
(§3.1). No model structure is used.

## Layer 2: Homotopy coherent nerves of categories enriched in ∞-categories

This layer studies the homotopy coherent nerve `N^hc(C)` of a simplicial category `C` whose morphism simplicial
sets are ∞-categories, the case `C = 𝐐𝐂𝐚𝐭` of Layer 3. Its targets are: `N^hc(C)` is an ∞-bicategory (§2.1.4)
whose thin 2-simplices are those whose 2-morphism is an isomorphism (§2.1.6); its pith is the homotopy coherent
nerve of the core `C^≃` (§2.1.8); and the homotopy transport of the cocartesian fibration of piths of coslices
`Pith(N^hc(C)_{X/}) → Pith(N^hc(C))` is the `hKan`-enriched functor corepresented by `X` (§2.2.2), which Layer 3
applies to compute the enriched homotopy transport of `V` (§3.2.4).

The chain fixes the order. The sufficient condition for thinness (§2.1.1) and the extension criterion for the last
outer horn (§2.1.3, from §2.1.2) give §2.1.4. With §2.1.4, §2.1.1 and the criterion for functors (§1.4.8),
simplicial functors induce functors of ∞-bicategories (§2.1.5); applied to the simplicial functor into the
homotopy bicategory (§1.0.7) and combined with the comparison of §1.0.6, this gives the converse of §2.1.1, that is
§2.1.6. The core (§2.1.7) and §2.1.6 give §2.1.8. §2.2 then uses §2.1.8 and §1.5.1 to see the coslice projection as
a cocartesian fibration over `N^hc(C^≃)`, and §2.1.6 with the local thinness criterion (§1.2.8) to identify its
cocartesian edges in the proof of §2.2.2.

### 2.1 The homotopy coherent nerve as an ∞-bicategory and its thin 2-simplices

Throughout this section C is a simplicial category in which every morphism simplicial set Hom_C(X, Y) is an
∞-category. A 2-simplex of N^hc(C) is written (f, g, h, μ), with f : X → Y, g : Y → Z, h : X → Z morphisms of C and
μ an edge of Hom_C(X, Z) from g ∘ f to h (§1.0). For a finite set I the cube ◻^I is the simplicial set (Δ[1])^I,
and ∂◻^I, ⊓^I_i, ⊔^I_i are its boundary and its hollow cubes, the boundary with the interior of the face x_i = 1,
respectively x_i = 0, removed (Kerodon, Not. 2.4.5.5, tag 00LN).

**2.1.1.** Prove the sufficient condition for thinness in a homotopy coherent nerve (Kerodon, Prop. 5.4.8.2, tag
01YM; Ex. 5.4.8.3, tag 01YN). Let σ = (f, g, h, μ) be a 2-simplex of N^hc(C). If μ is an isomorphism of the
∞-category Hom_C(X, Z), then σ is thin. In particular the comparison map `nerve C₀ → N^hc(C)` from the nerve of the
underlying category C₀ (Kerodon, Rem. 2.4.3.8, tag 00KV) carries every 2-simplex to a thin 2-simplex, and every
degenerate 2-simplex of N^hc(C) is thin. The route: let 0 < i < n, n ≥ 3, and let τ₀ : Λ[n, i] → N^hc(C) have face
{i − 1 < i < i + 1} equal to σ; τ₀ is a simplicial functor Path[Λ[n, i]] → C. By the description of Path[Λ[n, i]] ⊆
Path[n] (tag 00LR) and of extensions (tag 00LT), extending τ₀ to Δ[n] amounts to extending a map λ₀ : ⊓^I_i →
Hom_C(τ₀(0), τ₀(n)) to the cube ◻^I, I = {1, …, n − 1}. Writing `◻^I = Δ[1] × ◻^{I∖{i}}`, the map λ₀ is defined on
`Δ[1] × ∂◻^{I∖{i}}` ∪ `{0} × ◻^{I∖{i}}`, and its restriction to the edge Δ[1] × {v}, v the initial vertex, is the
image of μ under composition with fixed morphisms on both sides, hence an isomorphism; the extension exists by Part
InfinityCategoryFoundations §7.2 (tag 01NX).

*Needs:* Part InfinityCategoryFoundations §1.0 (tags 00KS, 00KV, 00LN, 00LR, 00LT), §4.3 (tag 00AD), §7.2 (tag
01NX); Tau Ceti `TauCeti.HornThickening`, `TauCeti.hornPaths`, `HornThickening.exists_extension`
(`TauCeti/AlgebraicTopology/SimplicialNerve/HornThickening/Basic.lean`), `SimplicialNerve.fromNerve`.

**2.1.2.** Prove the description of the path category of the last outer horn (Kerodon, Prop. 5.4.8.4, tag 01YP). Let
n ≥ 2 and let F : Path[Λ[n, n]] → Path[Δ[n]] be induced by the horn inclusion. Then F is bijective on objects; for
(i, j) different from (0, n − 1) and (0, n) it induces an isomorphism on Hom(i, j); on Hom(0, n − 1) it is a
monomorphism with image the boundary `∂◻^{n−2}` of the cube `Hom_{Path[n]}(0, n − 1) ≅ ◻^{{1, …, n−2}}`; on Hom(0,
n) it is a monomorphism with image the hollow cube `⊔^{n−1}_{n−1} ⊆ Hom_{Path[n]}(0, n) ≅ ◻^{{1, …, n−1}}`, the
boundary with the interior of the face `x_{n−1}` = 0 removed. The dual statement for Λ[n, 0] follows from the
isomorphism Path[S.op] ≅ Path[S]ᵒᵖ. The route: Kerodon's proof, from the description of Path[S] in each simplicial
degree as the path category of a quiver of nondegenerate simplices (Thm 2.4.4.10, tag 00LA).

*Needs:* Part InfinityCategoryFoundations §1.0 (tags 00L2, 00LA, 00LN).

**2.1.3.** Prove the extension criterion for the last outer horn (Kerodon, Cor. 5.4.8.5, tag 01YQ). Let n ≥ 2 and
let σ₀ : Λ[n, n] → N^hc(C) correspond to a simplicial functor F : Path[Λ[n, n]] → C, with induced map λ₀ :
`⊔^{n−1}_{n−1} → Hom_C(F(0), F(n))` (§2.1.2). Suppose that F carries the edge {n − 1 < n} to an isomorphism of the
underlying category of C. Then restriction is a bijection from the n-simplices σ of N^hc(C) with σ|Λ[n, n] = σ₀ to
the maps λ : `◻^{n−1} → Hom_C(F(0), F(n))` with `λ|⊔^{n−1}_{n−1} = λ₀`. This statement holds for every simplicial
category C. The route: Kerodon's proof, by two applications of the extension criterion along ∂Δ[m] → Δ[m] (Cor.
2.4.6.13, tag 00M8): composition with the isomorphism F(n − 1) → F(n) identifies the datum on Hom(0, n − 1) with
the face `x_{n−1}` = 0 of the cube.

*Needs:* §2.1.2; Part InfinityCategoryFoundations §1.0 (tags 00M7, 00M8).

**2.1.4.** Prove that the homotopy coherent nerve N^hc(C) is an ∞-bicategory (Kerodon, Thm 5.4.8.1, tag 01YL; HTT,
Rem. 1.1.4.3, p. 18, states the heuristic). The route: axiom (1) of §1.1.1 holds because (f, g) is filled by the
2-simplex (f, g, g ∘ f, id), which is thin by §2.1.1; axiom (2) is §2.1.1. For axiom (4), let σ₀ : Λ[n, n] →
N^hc(C), n ≥ 3, have right-degenerate face {0 < n − 1 < n}; then the edge {n − 1 < n} is an identity, and by §2.1.3
it suffices to extend λ₀ : `⊔^{n−1}_{n−1} → Hom_C(F(0), F(n))` to the cube. Writing the cube as `◻^{n−2} × Δ[1]`, λ₀
is defined on `∂◻^{n−2} × Δ[1]` ∪ `◻^{n−2} × {1}`, and its restriction to {v} × Δ[1], v the final vertex of
`◻^{n−2}`, is a degenerate edge by the hypothesis on the face {0 < n − 1 < n}; the extension exists by Part
InfinityCategoryFoundations §7.2 (tag 01NX) in its dual form. Axiom (3) follows from axiom (4) for the simplicial
category Cᵒᵖ, whose morphism simplicial sets are those of C, and N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ.

In `Suggested.lean`: the theorem `isInfinityBicategory_simplicialNerve`, with the instance of
`IsInfinityBicategory (SimplicialNerve C)` derived from it; Mathlib's `SimplicialNerve C` is
`N^hc` of the conjugate `C^c`, whose morphism simplicial sets are ∞-categories exactly when those of `C` are, so the
instance for all such `C` is equivalent to the theorem for all such `C`.

*Needs:* §1.1.1, §2.1.1, §2.1.3; Part InfinityCategoryFoundations §1.0 (tag 00KS), §7.2 (tag 01NX).

**2.1.5.** Prove that simplicial functors induce functors of ∞-bicategories (Kerodon, Prop. 5.4.8.6, tag 01YR). Let
F : C → D be a simplicial functor between simplicial categories whose morphism simplicial sets are ∞-categories.
Then N^hc(F) : N^hc(C) → N^hc(D) carries thin 2-simplices to thin 2-simplices. The route: by §1.4.8 it suffices to
find, for composable f and g, one thin 2-simplex with these outer edges whose image is thin; (f, g, g ∘ f, id) lies
in the image of the nerve of the underlying category, so it and its image are thin by §2.1.1.

*Needs:* §1.4.8, §2.1.1, §2.1.4.

**2.1.6.** Prove the characterization of thin 2-simplices of a homotopy coherent nerve (Kerodon, Prop. 5.4.8.7, tag
01YS). A 2-simplex (f, g, h, μ) of N^hc(C) is thin if and only if μ is an isomorphism of the ∞-category Hom_C(X,
Z). The route: one direction is §2.1.1. For the other apply §2.1.5 to the simplicial functor U : C → (h₂C)_Δ of
§1.0.7 and identify N^hc((h₂C)_Δ) with N^D(h₂C) by §1.0.6: the image of the 2-simplex is the one given by the class
of μ, a 2-morphism of h₂C, which is invertible when the 2-simplex is thin (Part InfinityCategoryFoundations §4.3,
tag 00AF); an edge of an ∞-category whose class in the homotopy category is invertible is an isomorphism.

*Needs:* §1.0.5, §1.0.6, §1.0.7, §2.1.1, §2.1.5; Part InfinityCategoryFoundations §4.3 (tag 00AF); Tau Ceti
`SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`.

**2.1.7.** Construct the core C^≃ of a simplicial category C whose morphism simplicial sets are ∞-categories (Kerodon,
Cor. 5.4.8.8, tag 01YT, where it is the subcategory C′; the API is proved here): the simplicial subcategory with the
objects of C and `Hom_{C^≃}(X, Y) = Hom_C(X, Y)^≃` (Tau Ceti `SSet.core`). API: composition restricts, since the core
is functorial and commutes with products (`SSet.core.map`, `SSet.core_tensor`); C^≃ is locally Kan; C^≃ = C when C is
locally Kan; a simplicial functor from a locally Kan simplicial category to C factors uniquely through C^≃; a
simplicial functor C → D induces C^≃ → D^≃; the homotopy category h(C^≃) has the objects of C and the isomorphism
classes of morphisms; (C^≃)ᵒᵖ = (Cᵒᵖ)^≃ and (C^≃)^c = (C^c)^≃. For C = 𝐐𝐂𝐚𝐭 this is Tau Ceti's `SSet.CoreEnriched`
construction, and C^≃ = QCat.

*Needs:* Tau Ceti `SSet.core`, `SSet.core.map`, `SSet.core_tensor`, `SSet.core.kanComplex`, `SSet.CoreEnriched`
(`TauCeti/AlgebraicTopology/Quasicategory/Core.lean`, `CatInfty.lean`).

**2.1.8.** Prove that the pith of a homotopy coherent nerve is the homotopy coherent nerve of the core (Kerodon,
Cor. 5.4.8.8, tag 01YT). The inclusion C^≃ ⊆ C induces an isomorphism of simplicial sets N^hc(C^≃) ≅ Pith(N^hc(C)).
The route: N^hc(C^≃) → N^hc(C) is a monomorphism; an n-simplex σ : Path[n] → C factors through C^≃ exactly when it
carries every edge of every cube `Hom_{Path[n]}(i, j)` to an isomorphism, and since these edges are composites of
images of the edges {i, j, k} → {i, k}, this holds exactly when every 2-dimensional face of σ is thin, by §2.1.6.

*Needs:* §1.3.1, §2.1.4, §2.1.6, §2.1.7.

### 2.2 Coslice transport and the corepresented functor

For an object X of a simplicial category C as in §2.1, the coslice projection U : `N^hc(C)_{X/} → N^hc(C)` restricts
to a cocartesian fibration of ∞-categories Pith(U) : Pith(`N^hc(C)_{X/}`) → Pith(N^hc(C)) ≅ N^hc(C^≃) (§1.5.1,
§2.1.8), whose fiber over Y is the left-pinched morphism space `Hom^L_{N^hc(C)}(X, Y)`. This section identifies its
transport with the functor corepresented by X.

**2.2.1.** Construct the hKan-enriched functor corepresented by an object (Kerodon, §5.4.9, before Thm 5.4.9.2, tag
02RZ; the API is proved here). Let C be a simplicial category whose morphism simplicial sets are ∞-categories, and X
an object. The functor Hom_C(X, −) : h(C^≃) → hQCat sends Y to the ∞-category Hom_C(X, Y) and is given on morphism
spaces by the class of the map Hom_C(Y, Z)^≃ → Fun(Hom_C(X, Y), Hom_C(X, Z))^≃ adjoint to the composition law of C;
here hQCat is the homotopy category of QCat with its hKan-enrichment (Part InfinityCategoryFoundations §7.9, tag
01DR), and h(C^≃) is hKan-enriched with morphism objects Hom_C(Y, Z)^≃. API: it is an hKan-enriched functor, natural
in simplicial functors C → D; when C is locally Kan it takes values in hKan and its underlying functor is Y ↦ Hom_C(X,
Y) : hC → hKan.

*Needs:* §2.1.7; Part InfinityCategoryFoundations §7.9 (tag 01DR); Tau Ceti `TauCeti.SimplicialHomotopyCategory`.

**2.2.2.** Prove the comparison of homotopy transport representations (Kerodon, Thm 5.4.9.2, tag 02RZ). Let C be a
simplicial category whose morphism simplicial sets are ∞-categories and X an object. Let hTr be the enriched
homotopy transport representation of the cocartesian fibration Pith(U) (Part CartesianFibrations §7.3, tag 02GW),
and let Φ : h(C^≃) ≅ hPith(N^hc(C)) be the isomorphism of hKan-enriched categories obtained from §2.1.8 and Part
InfinityCategoryFoundations §10.5 (tag 02LP). Then hTr ∘ Φ is isomorphic, as an hKan-enriched functor h(C^≃) →
hQCat, to the functor Hom_C(X, −) of §2.2.1, the isomorphism at Y being the class of the comparison equivalence
`θ_{X,Y}` : `Hom_C(X, Y) → Hom^L_{N^hc(C)}(X, Y)` (Part InfinityCategoryFoundations §10.5, tags 01LD, 01LG). The
route: Kerodon's proof. For objects Y, Z construct H : `Δ[1] × Hom_C(X, Y) × Hom_C(Y, Z)^≃ → N^hc(C)_{X/}`, sending
an n-simplex to the simplicial functor Path[{e} ⋆ [n]] → C assembled from the composition law; H covers the edge map
Δ[1] × Hom_C(Y, Z)^≃ → N^hc(C^≃), restricts to `θ_{X,Y}` and `θ_{X,Z} ∘ (composition)` on the two ends, and carries
each edge Δ[1] × {(f, g)} to a thin 2-simplex of N^hc(C) by §2.1.6, hence to a Pith(U)-cocartesian edge (§1.5.1,
§1.2.8); so H exhibits parametrized covariant transport (Part CartesianFibrations §7.3, tag 02RM), which gives both
the naturality and the compatibility with the enrichment.

*Needs:* §1.2.8, §1.5.1, §2.1.6, §2.1.8, §2.2.1; Part InfinityCategoryFoundations §10.5 (tags 01LD, 01LG, 02LP); Part
CartesianFibrations §7.3 (tags 02RM, 02GW).

**2.2.3.** Prove the locally Kan case (Kerodon, Prop. 5.4.9.1, tag 02RY). Let C be a locally Kan simplicial
category and X an object. Then U : `N^hc(C)_{X/} → N^hc(C)` is a left fibration of ∞-categories, and its homotopy
transport representation hN^hc(C) → hKan, composed with the isomorphism hC ≅ hN^hc(C) (Kerodon, Prop. 2.4.6.9, tag
00M4), is isomorphic to Y ↦ Hom_C(X, Y), compatibly with the hKan-enrichments. The route: §2.2.2 with C^≃ = C and
Pith(N^hc(C)) = N^hc(C).

*Needs:* §2.2.2; Part InfinityCategoryFoundations §1.0 (tag 00M4), §5.6 (tag 018F); Part CartesianFibrations §7.3
(tag 02GY).

### Examples

- N^hc(𝐐𝐂𝐚𝐭) is an ∞-bicategory which is not an ∞-category: the 2-simplex (0, id, 1, μ) with 0, 1 : Δ[0] → Δ[1] and
  μ the nondegenerate edge of Fun(Δ[0], Δ[1]) = Δ[1] is not thin by §2.1.6.

### Dependencies

The layer uses Tau Ceti's horn thickening of the homotopy coherent nerve and its comparison map from the nerve, the
detection of isomorphisms of ∞-categories in the homotopy category, cores and simplicial homotopy categories. From
Part InfinityCategoryFoundations it uses the homotopy coherent nerve, its path categories and the extension criteria
(§1.0), thin 2-simplices of Duskin nerves (§4.3), slices of ∞-categories (§5.6), the isomorphism extension property of
inner fibrations (§7.2), `hQCat` (§7.9) and the morphism spaces of homotopy coherent nerves (§10.5); from Part
CartesianFibrations parametrized transport and the enriched homotopy transport representation (§7.3); from Layer 1
§1.0.5 to §1.0.7, §1.1.1, §1.2.8, §1.3.1, §1.4.8 and §1.5.1. No model structure is used.

## Layer 3: The ∞-category QC and the cocartesian fibration V

This layer constructs the cocartesian fibration `V : QC_Obj → QC` that Layer 4 pulls back to classify cocartesian
fibrations. Its targets are: `QC` is an ∞-category whose homotopy category is `hQCat` as an `hKan`-enriched category
(§3.1.1, §3.1.2), and its isomorphisms are the equivalences of ∞-categories (§3.1.3); `V` is a cocartesian fibration
of ∞-categories (§3.2.2) whose fiber over `C` is equivalent to `C` (§3.2.3) and whose enriched homotopy transport
representation is inverse to `hQCat ≅ hQC` (§3.2.4); and the `V`-cocartesian edges span the left fibration
`QC_* → QC`, with `𝒮_* → 𝒮` as its restriction to Kan complexes (§3.2.7), which Layer 4 uses to recognise cocartesian
edges of simplicial sets of elements. §3.0 identifies the simplicial categories `Kan`, `QCat`, `𝐐𝐂𝐚𝐭` with their
conjugates, which relates `QC` and `𝒮` to Tau Ceti's `SSet.catInfty` and `SSet.spaces`; §3.1.5 and §3.1.9 compare `QC`
and `𝐐𝐂` with categories through the isomorphism `N(Fun(C, D)) ≅ Fun(N(C), N(D))` of Part InfinityCategoryFoundations
§1.0.10. §3.1 constructs `QC` and the ∞-bicategory `𝐐𝐂 = N^hc(𝐐𝐂𝐚𝐭)`, whose pith is `QC`, with their morphism spaces,
comparisons with categories and full subcategories of bounded size. §3.2 obtains `V` by applying Layers 1 and 2 to the
coslice of `𝐐𝐂` under `Δ[0]`, and treats the coslices `𝒮_*` and `QC_*`.

Notation. `Kan` is the simplicial category of Kan complexes in `SSet.{u}` with morphism objects `Fun(X, Y)` (Tau
Ceti `SSet.SpacesΔ`). `QCat` is the simplicial category of ∞-categories in `SSet.{u}` with morphism objects the
cores `Fun(C, D)^≃` (Tau Ceti `SSet.CatInftyΔ`). `𝐐𝐂𝐚𝐭` is the simplicial category of ∞-categories in `SSet.{u}`
with morphism objects `Fun(C, D)`; it is Mathlib's `SSet.QCat` with the `SSet`-enrichment it has as a full
subcategory of `SSet` (so the Mathlib name `QCat` denotes Kerodon's `𝐐𝐂𝐚𝐭`, and Tau Ceti's `CatInftyΔ` denotes
Kerodon's `QCat`). `𝒮 = N^hc(Kan)`, `QC = N^hc(QCat)`, `𝐐𝐂 = N^hc(𝐐𝐂𝐚𝐭)`.

Sizes. Objects of `Kan`, `QCat`, `𝐐𝐂𝐚𝐭` are simplicial sets in `SSet.{u}` ("small"); the simplicial sets `𝒮`, `QC`,
`𝐐𝐂`, `𝒮_*`, `QC_*`, `𝐐𝐂_Obj`, `QC_Obj` are terms of `SSet.{u + 1}` (Kerodon, Warning 5.5.0.1, tag 01YW). Witness:
`Δ[0] : SSet.{u}` is a vertex of `QC.{u}`, while `QC.{u}` is a vertex of `QC.{u + 1}` and of no `QC.{v}` with `v ≤
u`; `QC.{u}` is locally `u`-small and not essentially `u`-small (§5.8.1), in the sense of Part
InfinityCategoryFoundations §14.2 and §14.3.

### 3.0 Conjugate simplicial categories and the homotopy coherent nerve

Simplicial categories are Mathlib's `CategoryTheory.SimplicialCategory` (enriched ordinary categories over `SSet`),
simplicial functors are `CategoryTheory.EnrichedFunctor SSet C D`, the opposite simplicial category is
`CategoryTheory.EnrichedCategory.opposite`, the homotopy category `hC` of a simplicial category is Tau Ceti's
`TauCeti.SimplicialHomotopyCategory C`, and full simplicial subcategories are `ObjectProperty.FullSubcategory` with
the enrichment of `CategoryTheory.ObjectProperty.FullSubcategory.eHom_eq`. A simplicial category is locally Kan
when all its morphism objects are Kan complexes (Kerodon, Def. 2.4.1.8, tag 00JY).

The conjugate `C^c` of a simplicial category (Kerodon, Ex. 2.4.2.12, tag 00KE; Rem. 2.4.2.13, tag 00KF; Rem. 2.4.2.15,
tag 00KH), the homotopy coherent nerve `N^hc(C)` in Kerodon's orientation with its functoriality and its
low-dimensional simplices (Not. 2.4.3.1, tag 00KN; Def. 2.4.3.5, tag 00KS; Rem. 2.4.3.6, tag 00KT; Rem. 2.4.3.7, tag
00KU; Rem. 2.4.3.8, tag 00KV; Ex. 2.4.3.9, tag 00KW; Ex. 2.4.3.10, tag 00KX; Prop. 2.4.6.10, tag 00M5), the theorem
that `N^hc(C)` is an ∞-category for locally Kan `C` (Thm 2.4.5.1, tag 00LJ), the isomorphism `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`,
the compatibility of `N^hc` with full simplicial subcategories, and the constant simplicial category on an ordinary
category with `N(C) ≅ N^hc(C)` (Ex. 2.4.2.4, tag 00K6; Rem. 2.4.2.6, tag 00K8; Ex. 2.4.3.12, tag 00KZ) are those of
Part InfinityCategoryFoundations §1.0: `N^hc(C)` is `CategoryTheory.SimplicialNerve (C^c)`, and a 2-simplex of
`N^hc(C)` with edges `d_2 = f`, `d_0 = g`, `d_1 = h` is an edge of `Hom_C(X, Z)` from `g ∘ f` to `h`. Convention
witness: in `N^hc(𝐐𝐂𝐚𝐭)` there is exactly one 2-simplex with `d_2` the vertex `0 : Δ[0] → Δ[1]`, `d_0 = id_{Δ[1]}` and
`d_1` the vertex `1 : Δ[0] → Δ[1]`, and none with the roles of the two vertices exchanged; in `SimplicialNerve 𝐐𝐂𝐚𝐭`
the two counts are exchanged.

This section proves the fact that the comparisons of §3.1 need: the passage to opposites identifies the simplicial
category of simplicial sets with its conjugate (§3.0.1).

**3.0.1.** Prove that `X ↦ Xᵒᵖ` is an isomorphism of simplicial categories from `SSet.{u}` (with morphism objects
`Fun(X, Y)`) to its conjugate (no locator; proved here from its *Needs:* items): there are isomorphisms
`Fun(X, Y)ᵒᵖ ≅ Fun(Xᵒᵖ, Yᵒᵖ)`, natural in `X` and `Y` and compatible with identities and composition, which on
vertices send a map `f` to `fᵒᵖ`. It restricts to isomorphisms `Kan ≅ Kan^c` and `𝐐𝐂𝐚𝐭 ≅ 𝐐𝐂𝐚𝐭^c`, and, since
`(Kᵒᵖ)^≃ = (K^≃)ᵒᵖ` (Tau Ceti `SSet.op_core`), to an isomorphism `QCat ≅ QCat^c`. Consequently there are isomorphisms
of simplicial sets `N^hc(K) ≅ SimplicialNerve K` for `K` one of `Kan`, `QCat`, `𝐐𝐂𝐚𝐭`, acting on vertices by
`X ↦ Xᵒᵖ`; in particular Tau Ceti's `SSet.spaces` is isomorphic to `𝒮` and `SSet.catInfty` is isomorphic to `QC`, by
isomorphisms that are not the identity on vertices. The route: `SSet.opFunctor` preserves products and `Δ[n]ᵒᵖ ≅ Δ[n]`
by `i ↦ n − i`, so an `n`-simplex `Δ[n] × X → Y` of `Fun(X, Y)` goes to an `n`-simplex `Δ[n] ≅ Δ[n]ᵒᵖ`,
`Δ[n]ᵒᵖ × Xᵒᵖ → Yᵒᵖ` of `Fun(Xᵒᵖ, Yᵒᵖ)`, and the reversal of `Δ[n]` reverses the face and degeneracy operators, which
is the passage to `Fun(X, Y)ᵒᵖ`; then `SimplicialNerve K = N^hc(K^c) ≅ N^hc(K)` (Part InfinityCategoryFoundations
§1.0, tag 00KS).

*Needs:* Part InfinityCategoryFoundations §1.0 (tags 00KE, 00KS); Mathlib `SSet.opFunctor`, `SSet.Quasicategory`,
`SSet.KanComplex`; Tau Ceti `SSet.SpacesΔ`, `SSet.spaces`, `SSet.CatInftyΔ`, `SSet.catInfty`, `SSet.op_core`.

### 3.1 The ∞-category QC and the ∞-bicategory 𝐐𝐂

This section constructs the ∞-category `QC = N^hc(QCat)` (§3.1.1) and proves that its morphism spaces are the
cores `Fun(C, D)^≃` up to homotopy equivalence, so that `hQC ≅ hQCat` (§3.1.2) and its isomorphisms are the
equivalences of ∞-categories (§3.1.3); it places `𝒮` (§3.1.4), the nerves of categories (§3.1.5) and the
∞-categories of bounded size (§3.1.6) inside `QC`. It then constructs the ∞-bicategory `𝐐𝐂 = N^hc(𝐐𝐂𝐚𝐭)` with
`Pith(𝐐𝐂) = QC` (§3.1.7), whose left-pinched morphism spaces are the functor ∞-categories (§3.1.8); §3.2 applies
Layer 1 to its coslice under `Δ[0]`.

**3.1.1.** Define the simplicial category `QCat` and the ∞-category of ∞-categories `QC = N^hc(QCat)` (Kerodon,
Constr. 5.5.3.1, tag 0209): the objects of `QCat` are the ∞-categories in `SSet.{u}`, `Hom_QCat(C, D) = Fun(C,
D)^≃`, with composition restricted from `Fun(D, E) × Fun(C, D) → Fun(C, E)`; `QCat` is Tau Ceti's `SSet.CatInftyΔ`,
and `QC : SSet.{u + 1}`. API: `QCat` is locally Kan and `QC` is an ∞-category (Kerodon, Prop. 5.5.3.3, tag 020B);
vertices of `QC` are ∞-categories, edges are functors, and a 2-simplex with edges `F : C → D`, `G : D → E`, `H : C
→ E` is an isomorphism `μ : G ∘ F → H` of `Fun(C, E)` (Rem. 5.5.3.4, tag 020C); `QC` is isomorphic to Tau Ceti's
`SSet.catInfty` by the isomorphism of §3.0.1, which sends `C` to `Cᵒᵖ`; the construction `C ↦ Cᵒᵖ` is not a
simplicial functor `QCat → QCat`, since `Fun(Cᵒᵖ, Dᵒᵖ) ≅ Fun(C, D)ᵒᵖ` reverses natural isomorphisms.

*Needs:* §3.0.1; Part InfinityCategoryFoundations §1.0 (tags 00KS, 00LJ, 00KX); Tau Ceti `SSet.CatInftyΔ`,
`SSet.catInfty`, `SSet.catInfty.quasicategory`, `SSet.CoreEnriched`
(`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`).

**3.1.2.** Construct the comparison of morphism spaces (Kerodon, Rem. 5.5.3.5, tag 020F; Rem. 5.5.3.6, tag 020D):
for ∞-categories `C`, `D` in `SSet.{u}` the map `φ : Fun(C, D)^≃ → Hom_QC(C, D)` from the morphism object of `QCat`
to the morphism space of the ∞-category `QC` (Part InfinityCategoryFoundations §10.5, tag 01LF), and prove that it
is a homotopy equivalence of Kan complexes and that these maps assemble to an isomorphism of `hKan`-enriched
categories `Φ : hQCat ≅ hQC` which is the identity on objects. Here `hQCat` is the homotopy category of
∞-categories (Part InfinityCategoryFoundations §7.9, tag 01DR): its morphisms from `C` to `D` are the isomorphism
classes of functors. The route: Part InfinityCategoryFoundations §1.0 (tag 00M4) and §10.5 (tag 02LP) for the
locally Kan simplicial category `QCat`.

*Needs:* §3.1.1; Part InfinityCategoryFoundations §1.0 (tag 00M4), §7.9 (tag 01DR), §10.5 (tags 01LE, 01LF, 02LP).

**3.1.3.** Prove (Kerodon, Rem. 5.5.3.7, tag 020E): a functor `F : C → D` between ∞-categories in `SSet.{u}` is an
equivalence of ∞-categories (Part InfinityCategoryFoundations §7.3, tag 01DY; Tau Ceti
`SSet.QCat.IsCategoricalEquivalence`) if and only if it is an isomorphism of the ∞-category `QC`. The route: both
say that the class of `F` is invertible in `hQCat ≅ hQC` (§3.1.2).

*Needs:* §3.1.2; Part InfinityCategoryFoundations §7.3 (tag 01DY); Tau Ceti `SSet.Edge.IsEquivalence`.

**3.1.4.** Prove (Kerodon, Rem. 5.5.3.8, tag 020G; Rem. 5.5.3.9, tag 05Q1): (a) `Kan` is a full simplicial
subcategory of `QCat`, and `𝒮` is the full subcategory of `QC` spanned by the Kan complexes; it is replete; (b) the
core is a simplicial functor `QCat → Kan`, `C ↦ C^≃`, acting on morphism objects by `Fun(C, D)^≃ → Fun(C^≃, D^≃)`,
and induces a functor of ∞-categories `(−)^≃ : QC → 𝒮` whose restriction to `𝒮` is the identity. The route: for Kan
complexes `Fun(X, Y)` is a Kan complex (`SSet.core_eq_top`); repleteness by §3.1.3, an ∞-category equivalent to a
Kan complex being a Kan complex; (b) by functoriality of the core (`SSet.coreFunctor`, `SSet.core_tensor`).

*Needs:* §3.1.1, §3.1.3; Part InfinityCategoryFoundations §1.1 (tag 00TZ); Tau Ceti `SSet.core_eq_top`,
`SSet.coreFunctor`, `SSet.core_tensor`, `SSet.SpacesΔ.toCatInftyΔ`, `SSet.spacesToCatInfty`,
`SSet.spacesIsoFullSubcategory`, `SimplicialNerve.fullSubcategoryIso`.

**3.1.5.** Construct the comparison with categories (Kerodon, Rem. 5.5.3.10, tag 020H). Let `Cat` be the strict
bicategory of categories in `Type u` and `Pith(Cat)` its pith. The nerve is a simplicial functor `Pith(Cat)_Δ → QCat`,
`C ↦ N(C)`, which is an isomorphism on morphism objects, `N(Fun(C, D)^≃) ≅ Fun(N(C), N(D))^≃`; it induces a functor of
∞-categories `N^D(Pith(Cat)) → QC` which is bijective on the simplices with given vertices `N(C_0), …, N(C_n)`, hence
fully faithful, with essential image the ∞-categories equivalent to nerves of categories. The route: the isomorphism
on morphism objects is the core form of Part InfinityCategoryFoundations §1.0.10, compatible with composition, and the
identification of `N^hc(Pith(Cat)_Δ)` with `N^D(Pith(Cat))` is §1.0.6.

*Needs:* §1.0.5, §1.0.6, §3.1.1; Part InfinityCategoryFoundations §1.0.10, §4.3 (tag 009U); Mathlib
`CategoryTheory.Cat`, `Bicategory.Pith`, `nerve`; Tau Ceti `CategoryTheory.Core.nerveIso`.

**3.1.6.** Define the ∞-categories of ∞-categories and of spaces of bounded size (Kerodon, Variant 5.5.3.11, tag
03UT; Rem. 5.5.3.12, tag 03UU; Variant 5.5.3.13, tag 03UV). For an uncountable cardinal `κ : Cardinal.{u}`,
`QC_{<κ} ⊆ QC` and `𝒮_{<κ} ⊆ 𝒮` are the full subcategories spanned by the `κ`-small ∞-categories and Kan complexes
(Part InfinityCategoryFoundations §14.1); for an infinite `κ`, `QC_{≤κ} = QC_{<κ⁺}` and `𝒮_{≤κ} = 𝒮_{<κ⁺}`. For
universes `u ≤ v`, the universe lift `SSet.uliftFunctor` induces a simplicial functor `QCat.{u} → QCat.{v}` which is
an isomorphism on morphism objects up to the universe lift, and a fully faithful functor `QC.{u} → QC.{v}` whose
essential image consists of the essentially `u`-small ∞-categories; it carries `𝒮.{u}` into `𝒮.{v}` and `QC_{<κ}`
onto a full subcategory equivalent to `QC_{<κ'}`, `κ'` the lift of `κ`. API: `𝒮_{<κ} = 𝒮 ∩ QC_{<κ}`; the replete
closure of `QC_{<κ}` in `QC` is the full subcategory spanned by the essentially `κ`-small ∞-categories, by §3.1.3
and Part InfinityCategoryFoundations §14.2 (tags 03SJ, 03SK).

*Needs:* §3.1.1, §3.1.2, §3.1.3, §3.1.4; Part InfinityCategoryFoundations §12.4 (tag 01Q1), §14.1 (tag 03SA),
§14.2 (tags 03SJ, 03SK); Mathlib `SSet.uliftFunctor`, `Cardinal.lift`.

**3.1.7.** Define the simplicial category `𝐐𝐂𝐚𝐭` and the ∞-bicategory of ∞-categories `𝐐𝐂 = N^hc(𝐐𝐂𝐚𝐭)` (Kerodon,
Constr. 5.5.4.1, tag 020K): `𝐐𝐂𝐚𝐭` is the full simplicial subcategory of `SSet.{u}` spanned by the ∞-categories,
`Hom_𝐐𝐂𝐚𝐭(C, D) = Fun(C, D)`; it is Mathlib's `SSet.QCat` with the enrichment of a full subcategory of `SSet`. API:
`𝐐𝐂 : SSet.{u + 1}` is an ∞-bicategory (Kerodon, Prop. 5.5.4.2, tag 020L, by §2.1.4); vertices are ∞-categories,
edges are functors, a 2-simplex with edges `F`, `G`, `H` is a natural transformation `μ : G ∘ F → H`, and it is
thin if and only if `μ` is an isomorphism of `Fun(C, E)` (Rem. 5.5.4.3, tag 020M, by §2.1.6); the core of `𝐐𝐂𝐚𝐭`
(§2.1.7) is `QCat`, and the inclusion `QCat ⊆ 𝐐𝐂𝐚𝐭` induces a functor of ∞-bicategories `QC → 𝐐𝐂` which is an
isomorphism `QC ≅ Pith(𝐐𝐂)` (Rem. 5.5.4.4, tag 020N, by §2.1.8); `𝒮` is the full simplicial subset of `𝐐𝐂` spanned
by the Kan complexes (Rem. 5.5.4.6, tag 020Q); for an uncountable cardinal `κ` the full simplicial subset `𝐐𝐂_{<κ}`
spanned by the `κ`-small ∞-categories is an ∞-bicategory with pith `QC_{<κ}` (Variant 5.5.4.9, tag 03UX); `𝐐𝐂` is
isomorphic to `SimplicialNerve SSet.QCat` by §3.0.1.

*Needs:* §2.1.4, §2.1.6, §2.1.7, §2.1.8, §3.0.1, §3.1.1, §3.1.6; Mathlib `SSet.QCat`, `SSet.QCat.strictBicategory`
(`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`).

**3.1.8.** Prove (Kerodon, Rem. 5.5.4.5, tag 020P): for ∞-categories `C`, `D` in `SSet.{u}` the comparison map `θ :
Fun(C, D) = Hom_𝐐𝐂𝐚𝐭(C, D) → Hom^L_𝐐𝐂(C, D)` of Part InfinityCategoryFoundations §10.5 (tag 01LD) is an equivalence
of ∞-categories, bijective on vertices and edges. The route: Part InfinityCategoryFoundations §10.5 (tag 01LG), the
form of the comparison theorem for simplicial categories whose morphism objects are ∞-categories; the target is an
∞-category by §1.2.5.

*Needs:* §1.2.5, §3.1.7; Part InfinityCategoryFoundations §10.5 (tags 01LD, 01LG).

**3.1.9.** Construct the comparisons with the bicategory of categories (Kerodon, Rem. 5.5.4.7, tag 020R; Rem. 5.5.4.8,
tag 025K). (a) The nerve induces a simplicial functor `Cat_Δ → 𝐐𝐂𝐚𝐭` which is an isomorphism on morphism objects,
`N(Fun(C, D)) ≅ Fun(N(C), N(D))` (Part InfinityCategoryFoundations §1.0.10), and a functor of ∞-bicategories
`N^D(Cat) ≅ N^hc(Cat_Δ) → 𝐐𝐂` which is bijective on the simplices with given vertices `N(C_0), …, N(C_n)`. (b) The
maps `Fun(C, D) → Fun(C, N(hD)) ≅ N(Fun(hC, hD))`, the isomorphism being the general form of Part
InfinityCategoryFoundations §1.0.10, are compatible with composition and define a simplicial functor `𝐐𝐂𝐚𝐭 → Cat_Δ`,
`C ↦ hC`, hence a functor of ∞-bicategories `𝐐𝐂 → N^D(Cat)`, whose composite with (a) is isomorphic to the identity of
`N^D(Cat)` through the counit `h N(C) ≅ C`. On piths it gives `QC → N^D(Pith(Cat))`. This functor is the nerve of the
unit `U : 𝐐𝐂𝐚𝐭 → (h₂𝐐𝐂𝐚𝐭)_Δ` of §1.0.7 followed by the strict functor `h₂𝐐𝐂𝐚𝐭 → Cat` given by
`SSet.QCat.strictBicategory`.

*Needs:* §1.0.5, §1.0.6, §1.0.7, §2.1.5, §3.1.7; Part InfinityCategoryFoundations §1.0.10; Mathlib `SSet.hoFunctor`,
`nerveAdjunction`, `SSet.QCat.strictBicategory`.

### 3.2 The cocartesian fibration V : QC_Obj → QC and pointed objects

This section constructs `V : QC_Obj → QC` as the pith of the coslice projection `𝐐𝐂_{Δ[0]/} → 𝐐𝐂` (§3.2.1) and
proves that it is a cocartesian fibration of ∞-categories (§3.2.2) with fibers equivalent to the ∞-categories `C`
(§3.2.3) and enriched homotopy transport representation inverse to `hQCat ≅ hQC` (§3.2.4). It then defines the
∞-categories `𝒮_*` and `QC_*` of objects with a distinguished point (§3.2.5, §3.2.6) and identifies `QC_* → QC`
with the left fibration of `V`-cocartesian edges (§3.2.7).

The simplicial category `Kan` and the ∞-category `𝒮 = N^hc(Kan)` are those of Part InfinityCategoryFoundations §1.1
(Kerodon, Constr. 3.1.6.1, tag 00TZ), with the description of its low-dimensional simplices (Rem. 3.1.6.3, tag
01YZ) and the isomorphism of `hKan`-enriched categories `hKan ≅ h𝒮` (Rem. 3.1.6.4, tag 00U0).

**3.2.1.** Define `𝐐𝐂_Obj = 𝐐𝐂_{Δ[0]/}`, the coslice of the ∞-bicategory `𝐐𝐂` under the vertex `Δ[0]`, with its
projection `Ṽ : 𝐐𝐂_Obj → 𝐐𝐂`, and `QC_Obj = Pith(𝐐𝐂_Obj)` (Kerodon, Constr. 5.5.5.8, tag 0210; Def. 5.5.5.10, tag
0212). API: `𝐐𝐂_Obj` is an ∞-bicategory and `Ṽ` is an interior fibration (Kerodon, Prop. 5.5.5.9, tag 0211), by §1.2.2
and §1.2.4; vertices of `𝐐𝐂_Obj` are pairs `(C, c)`; edges from `(C, c)` to `(D, d)` are pairs `(F, α)` with `α : F(c)
→ d` an arbitrary morphism of `D`; a 2-simplex with boundary `(F, α)`, `(G, β)`, `(H, γ)` is a natural transformation
`μ : G ∘ F → H` together with a map `Δ[1] × Δ[1] → E` whose boundary is the square with sides `μ(c) : G(F(c)) → H(c)`,
`γ`, `G(α)` and `β`; it is thin, equivalently it lies in `QC_Obj`, if and only if `μ` is an isomorphism (Kerodon, Ex.
5.5.5.17, tag 0216), by §1.4.9 and §2.1.6; `QC_Obj → 𝐐𝐂_Obj` is bijective on simplices of dimension `≤ 1`.

*Needs:* §1.2.2, §1.2.4, §1.3.1, §1.4.9, §2.1.6, §3.1.7; Tau Ceti `SSet.coslice`.

**3.2.2.** Prove (Kerodon, Prop. 5.5.5.11, tag 0213): (1) `QC_Obj` is an ∞-category; (2) `Ṽ` restricts to a functor
`V : QC_Obj → Pith(𝐐𝐂) = QC`; (3) the square formed by `V`, `Ṽ` and the inclusions `QC_Obj ⊆ 𝐐𝐂_Obj`, `QC ⊆ 𝐐𝐂` is
a pullback square of simplicial sets; (4) `V` is a cocartesian fibration of ∞-categories. The route: (1) by §1.3.4;
(2), (3) by §1.4.9; (4) by §1.5.1.

*Needs:* §1.3.4, §1.4.9, §1.5.1, §3.1.7, §3.2.1.

**3.2.3.** Construct the fiber comparison (Kerodon, Rem. 5.5.5.13, tag 02S4): for an ∞-category `C` in `SSet.{u}`
the map `θ_C : C = Hom_𝐐𝐂𝐚𝐭(Δ[0], C) → Hom^L_𝐐𝐂(Δ[0], C) = {C} ×_QC QC_Obj`, and prove that it is an equivalence of
∞-categories, bijective on simplices of dimension `≤ 1`, natural in `C` for functors. The route: §3.1.8 for the
pair `(Δ[0], C)` and the fiber identification of §1.5.1. Convention witness: the edge `0 : Δ[0] → Δ[1]` of `QC` has
exactly two lifts to `QC_Obj` with source `(Δ[0], pt)`, with targets `(Δ[1], 0)` and `(Δ[1], 1)`; with the other
orientation of the homotopy coherent nerve there is one, and the fiber over `C` would be `Cᵒᵖ`.

*Needs:* §1.5.1, §3.1.8, §3.2.2.

**3.2.4.** Prove (Kerodon, Prop. 5.5.5.14, tag 02S5; Rem. 5.5.5.15, tag 02S6): the enriched homotopy transport
representation `hTr_{QC_Obj/QC} : hQC → hQCat` of the cocartesian fibration `V` (Part CartesianFibrations §7.3, tag
02GW) is inverse, up to isomorphism of `hKan`-enriched functors, to the isomorphism `Φ : hQCat ≅ hQC` of §3.1.2;
the isomorphism from the identity of `hQCat` to `hTr_{QC_Obj/QC} ∘ Φ` is given at `C` by the class of `θ_C`. In
particular `hTr_{QC_Obj/QC}` is an equivalence of `hKan`-enriched categories. The route: §2.2.2 for the simplicial
category `𝐐𝐂𝐚𝐭` and the object `Δ[0]`, with `Hom_𝐐𝐂𝐚𝐭(Δ[0], C) = C` and core `QCat`.

*Needs:* §2.2.2, §3.1.2, §3.2.2, §3.2.3; Part CartesianFibrations §7.3 (tag 02GW).

**3.2.5.** Define the ∞-category of pointed spaces `𝒮_* = 𝒮_{Δ[0]/}`, the coslice of `𝒮` under the vertex `Δ[0]`
(Kerodon, Constr. 5.5.2.1, tag 01ZW), with its projection `𝒮_* → 𝒮`. API: `𝒮_*` is an ∞-category and `𝒮_* → 𝒮` is a
left fibration (Kerodon, Prop. 5.5.2.2, tag 01ZX; Tau Ceti `SSet.coslice.quasicategory`,
`SSet.coslice.leftFibration_π`); the vertices of `𝒮_*` are the pointed Kan complexes `(X, x)`, `x` a vertex of `X`
(Ex. 5.5.2.3, tag 01ZY); the edges from `(X, x)` to `(Y, y)` are the pairs `(f, h)` with `f : X → Y` a map and `h`
an edge of `Y` from `f(x)` to `y` (Ex. 5.5.2.4, tag 01ZZ); `(Δ[0], pt)` is an initial object.

*Needs:* Part InfinityCategoryFoundations §1.0 (tags 00KS, 00KX), §1.1 (tags 00TZ, 01YZ); Tau Ceti `SSet.coslice`,
`SSet.coslice.π`, `SSet.coslice.quasicategory`, `SSet.coslice.leftFibration_π`
(`TauCeti/AlgebraicTopology/Quasicategory/Slice.lean`).

**3.2.6.** Define `QC_* = QC_{Δ[0]/}`, the coslice of `QC` under the vertex `Δ[0]` (Kerodon, Constr. 5.5.5.1, tag
020T), with its projection to `QC`. API: `QC_*` is an ∞-category and `QC_* → QC` is a left fibration (Kerodon,
Prop. 5.5.5.2, tag 020U); vertices are the pairs `(C, c)` with `C` an ∞-category in `SSet.{u}` and `c` an object of
`C`; edges from `(C, c)` to `(D, d)` are the pairs `(F, α)` with `F : C → D` a functor and `α : F(c) → d` an
isomorphism of `D` (Ex. 5.5.5.3, tag 020V); the inclusion `𝒮 ⊆ QC` induces an isomorphism of `𝒮_*` onto the full
subcategory of `QC_*` spanned by the `(C, c)` with `C` a Kan complex, and `𝒮_* = 𝒮 ×_QC QC_*` (Rem. 5.5.5.5, tag
020X). The objects of `QC_*` are not called pointed ∞-categories.

*Needs:* §3.2.5, §3.1.1, §3.1.4; Tau Ceti `SSet.coslice`, `SSet.coslice.quasicategory`,
`SSet.coslice.leftFibration_π`.

**3.2.7.** Prove the description of the cocartesian edges of `V` (Kerodon, Ex. 5.5.5.12, tag 0214; Rem. 5.5.5.16,
tag 0215). The inclusion `QC ⊆ 𝐐𝐂` induces a functor `ι : QC_* → QC_Obj` which is bijective on vertices and a
monomorphism. For an edge `(F, α)` of `QC_Obj` the following are equivalent: it lies in the image of `ι`; `α` is an
isomorphism of `D`; it is `V`-cocartesian. The functor `ι` is an isomorphism of `QC_*` onto the simplicial subset
of `QC_Obj` of simplices all of whose edges are `V`-cocartesian, so that `QC_* → QC` is the underlying left
fibration of `V` (Part CartesianFibrations §1.3, tag 01UN); consequently `𝒮_* ≅ 𝒮 ×_QC QC_Obj`. The route: §1.5.2
in its coslice form and §2.1.6; over a Kan complex every edge of the fiber is an isomorphism.

*Needs:* §1.5.2, §2.1.6, §3.2.6, §3.2.2; Part CartesianFibrations §1.3 (tag 01UN).

### Examples

- In `𝐐𝐂` the 2-simplex `(0, id, 1, μ)` with `0, 1 : Δ[0] → Δ[1]` is not thin; `𝐐𝐂` is not an ∞-category and `QC ⊊
  𝐐𝐂` in dimension 2.
- `ι : QC_* → QC_Obj` is not full: the edge `(id, e)` from `(Δ[1], 0)` to `(Δ[1], 1)` of `QC_Obj`, `e` the
  nondegenerate edge, is not in `QC_*`; and `θ_C : C → {C} ×_QC QC_Obj` is not an isomorphism in dimension 2.

### Dependencies

The layer uses Mathlib's opposites of simplicial sets, Kan complexes and ∞-categories, `SSet.QCat` with its strict
bicategory, the bicategory `Cat` and its pith, the nerve and its adjunction with the homotopy category functor, the
universe lift and `Cardinal.lift`; and Tau Ceti's `SSet.SpacesΔ`, `SSet.CatInftyΔ`, `SSet.spaces`, `SSet.catInfty` and
their comparison, cores and the core of a nerve, isomorphisms of ∞-categories, coslices and the full subcategory
isomorphism of the homotopy coherent nerve. From Part InfinityCategoryFoundations it uses the homotopy coherent nerve,
conjugate simplicial categories and the isomorphism `N(Fun(C, D)) ≅ Fun(N(C), N(D))` (§1.0, with §1.0.10), Kan
complexes and `𝒮` (§1.1), the Duskin nerve (§4.3), equivalences of ∞-categories (§7.3), `hQCat` (§7.9), the morphism
spaces of homotopy coherent nerves (§10.5), Dwyer–Kan equivalences (§12.4) and small and essentially small simplicial
sets (§14.1, §14.2); from Part CartesianFibrations the underlying left fibration of a cocartesian fibration (§1.3) and
the enriched homotopy transport representation (§7.3); from Layers 1 and 2 §1.0, §1.2, §1.3, §1.4, §1.5, §2.1 and
§2.2. No model structure is used.

## Layer 4: Elements, covariant transport representations and the universality theorem

This layer classifies cocartesian fibrations by functors into `QC`. Its targets are the universality theorem
(§4.3.11): for every simplicial set `C`, `F ↦ (∫_C F → C)` is a bijection from isomorphism classes of objects of
`Fun(C, QC)` to equivalence classes of essentially small cocartesian fibrations over `C`, in the sharper form that
the space of transport witnesses is contractible (§4.3.7); the classification of left fibrations by `𝒮`-valued
functors (§4.3.12); and the covariant transport representation `Tr_{E/C}` of a cocartesian fibration (§4.3.13),
which inverts the bijection. The three sections are what these targets need. §4.1 constructs the simplicial set of
elements `∫_C F = C ×_QC QC_Obj` of a morphism `F : C → QC`, the pullback of `V`, and proves the properties of its
projection that the classification uses: it is a cocartesian fibration with fiber over `c` equivalent to `F(c)`,
its homotopy transport representation is `hF`, and for diagrams of ∞-categories indexed by a category it is
equivalent to the weighted nerve. §4.2 defines covariant transport representations and proves what follows from
the definition: the criterion for witnesses, invariance, base change and the examples. §4.3 proves the
contractibility of the space of transport witnesses and deduces the classification theorems.

The layer rests on Layer 3 for `𝒮`, `𝒮_*`, `QC`, the ∞-bicategory `𝐐𝐂`, `𝐐𝐂_Obj`, `QC_Obj` and the cocartesian
fibration `V : QC_Obj → QC` with its enriched homotopy transport representation, on Layer 1 for interior
fibrations, and on Part CartesianFibrations for cocartesian fibrations, equivalences of inner fibrations over a
base, covariant transport, the weighted nerve and strict transport. Sizes are those of Layer 3: `QC` is the
homotopy coherent nerve of the simplicial category `QCat` of ∞-categories in `SSet.{u}`, so `QC`, `QC_Obj` and
`N^hc(Set_Δ)` are simplicial sets in `SSet.{u+1}`; the bases `C` and total spaces `E` of this layer are arbitrary
simplicial sets in `SSet.{u+1}`, and "small" means `u`-small. More generally, for every universe `w` the statements
of this layer hold for simplicial sets `C`, `E` in `SSet.{max (u+1) w}`, with `QC`, `QC_Obj` and `V` replaced by
their images under `SSet.uliftFunctor`; no proof uses a bound on the size of `C`. An inner fibration `U : E → C` is
essentially small when `Δ[n] ×_C E` is essentially small for every simplex `Δ[n] → C` (Part
InfinityCategoryFoundations §14.4, tag 047C); for a cocartesian fibration this holds as soon as every fiber is
essentially small (Part CartesianFibrations §2.1, tag 05DV, applied over `Δ[n]`).

### 4.1 The simplicial set of elements of a QC-valued functor and the weighted nerve

This section constructs the simplicial set of elements `∫_C F` of a morphism `F : C → QC` (§4.1.1) and proves that
its projection is an essentially small cocartesian fibration (§4.1.2) whose cocartesian edges (§4.1.3) and fibers
(§4.1.4) are those of `F`, whose enriched homotopy transport representation is `hF` (§4.1.10, §4.1.11), and which
depends only on the isomorphism class of `F` (§4.1.9); these are the inputs of §4.2 and of the universality theorem.
For a diagram `F : C ⥤ SSet` of ∞-categories, §4.1.12 and §4.1.13 compare `∫_{N(C)} N^hc(F)` with the weighted
nerve `N^F(C)`, which gives the covariant transport representations of §4.2.4 and §4.2.5.

`Set_Δ` denotes the simplicial category of simplicial sets in `SSet.{u}` with mapping objects `Fun(A, B)`, and
`N^hc(Set_Δ)` its homotopy coherent nerve; `𝒮 ⊆ QC ⊆ 𝐐𝐂 ⊆ N^hc(Set_Δ)` are the simplicial subsets of §3.1 (tags
0209, 020K), and `N^hc(Set_Δ)_{Δ[0]/}` is the coslice under the vertex `Δ[0]`. By §3.2 (tags 0210,
0212, 0213) the simplicial sets `𝐐𝐂_Obj` and `QC_Obj` are the inverse images of `𝐐𝐂` and `QC` in
`N^hc(Set_Δ)_{Δ[0]/}`, and `V : QC_Obj → QC` is a cocartesian fibration of ∞-categories.

For a category `C` and a functor `F : C ⥤ SSet.{u}`, `N^F(C) → N(C)` is the weighted nerve (Part
CartesianFibrations §4.2, tag 025X), and `N^hc(F) : N(C) → N^hc(Set_Δ)` is the homotopy coherent nerve of `F`,
where `C` is regarded as a simplicial category with constant mapping objects. When `F` takes values in
∞-categories, `N^hc(F)` factors through `QC`.

**4.1.1.** Define, for a simplicial set `C` and a morphism `F : C → N^hc(Set_Δ)`, the simplicial set of elements
`∫_C F = C ×_{N^hc(Set_Δ)} N^hc(Set_Δ)_{Δ[0]/}` with its projection map `U : ∫_C F → C` (Kerodon, Def. 5.6.2.1, tag
026J). When `F` factors through `QC` this is `C ×_QC QC_Obj`. API:
- Simplices. An `n`-simplex of `∫_C F` over `σ : Δ[n] → C` is a simplicial functor `Path[{x} ⋆ [n]] → Set_Δ`
  sending `x` to `Δ[0]` and restricting to `F ∘ σ` on `Path[n]`; equivalently a family of morphisms
  `Hom_{Path[{x} ⋆ [n]]}(x, m) → F(σ(m))`, `0 ≤ m ≤ n`, natural for the action of `Path[n]`.
- Vertices are pairs `(C, X)` with `C` a vertex of `C` and `X` a vertex of `F(C)`, and `U(C, X) = C` (Kerodon,
  Example 5.6.2.12, tag 026V).
- Edges from `(C, X)` to `(D, Y)` are pairs `(f, u)` with `f : C → D` an edge of `C` and `u : F(f)(X) → Y` an edge
  of `F(D)`, and `U(f, u) = f`; the edge is degenerate exactly when `f` and `u` are (Kerodon, Example 5.6.2.13, tag
  026W).
- 2-simplices. For a triangle `∂Δ[2] → ∫_C F` with edges `(f, u) : (C, X) → (D, Y)`, `(g, v) : (D, Y) → (E, Z)`,
  `(h, w) : (C, X) → (E, Z)`, the fillings are the pairs `(μ, θ)` of a 2-simplex of `C` with boundary `(g, h, f)`,
  whose image under `F` is an edge `μ : F(g) ∘ F(f) → F(h)` of `Fun(F(C), F(E))`, and a morphism `θ : Δ[1] × Δ[1] →
  F(E)` with boundary the square with top `μ(X) : F(g)(F(f)(X)) → F(h)(X)`, left side `F(g)(u)`, right side `w` and
  bottom `v : F(g)(Y) → Z` (Kerodon, Example 5.6.2.16, tag 026Z).
- Base change. For `G : C' → C` there is a canonical isomorphism `∫_{C'} (F ∘ G) ≅ C' ×_C ∫_C F` over `C'`,
  compatible with composition of base changes (Kerodon, Remark 5.6.2.18, tag 0271). In particular `C ↦ ∫_C F|_C`
  sends colimits of simplicial sets over a fixed base to colimits.
- Products. For `F, F' : C → N^hc(Set_Δ)` and the pointwise product `F × F'` there is a canonical isomorphism `∫_C
  (F × F') ≅ ∫_C F ×_C ∫_C F'` over `C`.
- Strict functoriality. For a simplicial category `𝒜`, simplicial functors `G, G' : 𝒜 → Set_Δ` and a simplicial
  natural transformation `α : G → G'`, composition with `α` defines a morphism
  `∫_{N^hc(𝒜)} N^hc(G) → ∫_{N^hc(𝒜)} N^hc(G')` over `N^hc(𝒜)`, given on vertices by `(A, x) ↦ (A, α_A(x))` and
  functorial in `α`.

*Needs:* §3.2 (tags 0210, 0216, 0214); Part InfinityCategoryFoundations §1.0 (tag 00KS); Mathlib
`CategoryTheory.SimplicialNerve`; Tau Ceti `SSet.coslice`.

**4.1.2.** Prove (Kerodon, Prop. 5.6.2.2, tag 026K; Cor. 5.6.2.3, tag 026L; Def. 5.6.2.4, tag 026M): for every
morphism of simplicial sets `F : C → QC` the projection `U : ∫_C F → C` is a cocartesian fibration of simplicial
sets, and it is essentially small. If `C` is an ∞-category then `∫_C F` is an ∞-category, the ∞-category of
elements of `F`. The route: `U` is the pullback of `V : QC_Obj → QC` along `F`, and cocartesian fibrations are
stable under pullback; it is essentially small because its fiber over a vertex `c` is the fiber of `V` over `F(c)`,
which is equivalent to the small ∞-category `F(c)` (§3.2, tag 02S4).

*Needs:* §4.1.1; §3.2 (tags 0213, 02S4); Part CartesianFibrations §1.3 (tag 01UA), §2.1 (tag 05DV).

**4.1.3.** Prove (Kerodon, Remark 5.6.2.14, tag 026X): for `F : C → QC`, an edge `(f, u) : (C, X) → (D, Y)` of `∫_C
F` is `U`-cocartesian if and only if `u : F(f)(X) → Y` is an isomorphism of the ∞-category `F(D)`. The route: the
edge is cocartesian if and only if its image in `QC_Obj` is `V`-cocartesian, because `∫_C F → C` is a pullback of
the cocartesian fibration `V`; conclude by the description of the `V`-cocartesian edges of `QC_Obj` in §3.2 (tag
0214).

*Needs:* §4.1.1, §4.1.2; §3.2 (tag 0214); Part CartesianFibrations §1.3 (tag 01UA).

**4.1.4.** Construct the fiber comparison (Kerodon, Example 5.6.2.17, tag 0270; Example 5.6.2.19, tag 0272). (a) For a
simplicial set `E` in `SSet.{u}`, regarded as a morphism `Δ[0] → N^hc(Set_Δ)`, the simplicial set `∫_{Δ[0]} E` is the
left-pinched morphism space `Hom^L_{N^hc(Set_Δ)}(Δ[0], E)`, and the comparison morphism of Part
InfinityCategoryFoundations §10.5 (tag 01LD) for the simplicial category `Set_Δ` is a morphism
`θ_E : E = Fun(Δ[0], E) → ∫_{Δ[0]} E`, natural in `E` for the strict functoriality of §4.1.1 (the last item of its
API). It is a monomorphism, bijective on simplices of dimension `≤ 1`, and it is an equivalence of ∞-categories when
`E` is an ∞-category. A 2-simplex of `∫_{Δ[0]} E` is a morphism `ρ : Δ[1] × Δ[1] → E` whose restriction to
`Δ[1] × {0}` is degenerate, and it lies in the image of `θ_E` exactly when the triangle of `ρ` containing that
degenerate edge is left-degenerate. (b) For `F : C → QC` and a vertex `C`, base change gives an isomorphism
`{C} ×_C ∫_C F ≅ Hom^L_{QC}(Δ[0], F(C))`, and `θ_{F(C)}` becomes an equivalence of ∞-categories
`θ_C : F(C) → {C} ×_C ∫_C F`, given on vertices by `X ↦ (C, X)` and on edges by `u ↦ (id_C, u)`. The route: for (a),
unwind §4.1.1; the equivalence is Part InfinityCategoryFoundations §10.5 (tag 01LG) applied to the simplicial category
`Set_Δ` and its objects `Δ[0]` and `E`, as in §3.2 (tag 02S4).

*Needs:* §4.1.1, §3.2 (tag 02S4); Part InfinityCategoryFoundations §10.4 (tag 01KX), §10.5 (tags 01LD, 01LG).

**4.1.5.** Prove (Kerodon, Example 5.6.2.9, tag 026S): for a morphism `F : C → 𝒮` the simplicial set `∫_C F` is the
fiber product `C ×_𝒮 𝒮_*`, where `𝒮_* → 𝒮` is the ∞-category of pointed spaces, and the projection `∫_C F → C` is a
left fibration of simplicial sets whose fiber over `C` is homotopy equivalent to the Kan complex `F(C)` by `θ_C`.
The route: `𝒮_*` is the inverse image of `𝒮` in `N^hc(Set_Δ)_{Δ[0]/}` and `𝒮_* → 𝒮` is a left fibration by §3.2 (tags
01ZW, 01ZX).

*Needs:* §4.1.1, §4.1.4; §3.2 (tags 01ZW, 01ZX).

**4.1.6.** Prove (Kerodon, Example 5.6.2.10, tag 026T): for a morphism `F : C → 𝐐𝐂` the simplicial set `∫_C F` is
`C ×_{𝐐𝐂} 𝐐𝐂_Obj`; if `C` is an ∞-bicategory and `F` is a functor of ∞-bicategories, then `∫_C F → C` is an
interior fibration and `∫_C F` is an ∞-bicategory. The route: `𝐐𝐂_Obj → 𝐐𝐂` is an interior fibration (§3.2, tag
0211) and interior fibrations pull back along functors of ∞-bicategories (§1.1.4, tag 01WK); the source of an interior
fibration over an ∞-bicategory is an ∞-bicategory (§1.1.7). The hypothesis that `F`
is a functor cannot be dropped: there is a morphism `F : Δ[2] → 𝐐𝐂` for which `∫_{Δ[2]} F` is not an ∞-bicategory
(Kerodon, Warning 5.6.2.11, tag 026U).

*Needs:* §1.1.4 (tag 01WK), §1.1.7, §4.1.1; §3.1 (tag 020K), §3.2 (tags 0210, 0211).

**4.1.7.** Prove (Kerodon, Remark 5.6.2.15, tag 05Q2): let `F : C → QC` and let `F^≃ : C → 𝒮` be the composite of
`F` with the core functor `QC → 𝒮`, `D ↦ D^≃` (§3.1, tag 05Q1). The inclusions `F(C)^≃ ⊆ F(C)` induce a
monomorphism `∫_C F^≃ → ∫_C F` over `C` whose image is the simplicial subset of those simplices all of whose edges
are `U`-cocartesian. Hence `∫_C F^≃ → C` is the underlying left fibration of the cocartesian fibration `U` (Part
CartesianFibrations §1.3, tag 01UN). The route: strict functoriality of §4.1.1 for the simplicial natural
transformation `D^≃ ⊆ D` on `QCat`, and §4.1.3 on edges; a simplex of `∫_C F` lies in the image as soon as its
edges do, by the description of simplices in §4.1.1 and because a simplex of an ∞-category lies in the core when
its edges are isomorphisms.

*Needs:* §4.1.1, §4.1.3; §3.1 (tag 05Q1); Part CartesianFibrations §1.3 (tag 01UN).

**4.1.8.** Construct (Kerodon, Example 5.6.2.20, tag 05Q3), for `F : C → QC` and a simplicial set `K` in
`SSet.{u}`, the diagram `F^K : C → QC` obtained by composing `F` with the homotopy coherent nerve of the simplicial
functor `QCat → QCat`, `D ↦ Fun(K, D)`, and a morphism `T : ∫_C F^K → C ×_{Fun(K, C)} Fun(K, ∫_C F)` over `C`,
where `C → Fun(K, C)` is the diagonal; and prove that `T` is an equivalence of cocartesian fibrations over `C`
whose restriction to the fiber over `C` corresponds, under `θ_C` for `F^K` and `Fun(K, θ_C)` for `F`, to the
identity of `Fun(K, F(C))`. The route: `T` is adjoint to the composite `K × ∫_C F^K → ∫_C K_C ×_C ∫_C F^K ≅ ∫_C
(K_C × F^K) → ∫_C F`, where `K_C` is the constant diagram at `K`, the first map is `θ_K` pulled back to `C`
(§4.1.4), the isomorphism is the product formula of §4.1.1 and the last map is induced by the evaluation
transformation `K × Fun(K, D) → D`. Both sides are cocartesian fibrations over `C` (Part CartesianFibrations §1.4,
tag 01VG, for the target), `T` preserves cocartesian edges by §4.1.3, and it is a fiberwise equivalence, so Part
CartesianFibrations §2.3 (tag 028B) applies.

*Needs:* §4.1.1 to §4.1.4; Part CartesianFibrations §2.3 (tags 0281, 028B), §1.4 (tag 01VG).

**4.1.9.** Prove (Kerodon, Prop. 5.6.2.21, tag 02S7): if `F, F' : C → QC` are isomorphic as objects of the
∞-category `Fun(C, QC)`, then `∫_C F → C` and `∫_C F' → C` are equivalent as cocartesian fibrations over `C` in the
sense of Part CartesianFibrations §2.3 (tag 0281). The route: apply the homotopy invariance of pullbacks of a
cocartesian fibration of ∞-categories (Part CartesianFibrations §2.3, tag 028E) to `V : QC_Obj → QC`.

*Needs:* §4.1.2, §3.2 (tag 0213); Part CartesianFibrations §2.3 (tags 0281, 028E).

**4.1.10.** Prove (Kerodon, Prop. 5.6.2.22, tag 02S8): let `F : C → QC` be a functor of ∞-categories, `E = ∫_C F`
and `hTr_{E/C} : hC → hQC` the enriched homotopy transport representation of the cocartesian fibration `U : E → C`
(Part CartesianFibrations §7.3, tag 02GW), where `hC` and `hQC ≅ hQCat` carry their `hKan`-enrichment. Then the
equivalences `θ_C : F(C) → {C} ×_C ∫_C F = hTr_{E/C}(C)` of §4.1.4 are the components of an isomorphism of
`hKan`-enriched functors `θ : hF → hTr_{E/C}`. The route: by the functoriality of enriched homotopy transport under
pullback (Part CartesianFibrations §7.3, tag 02RU) and base change for `∫` reduce to `C = QC`, `F = id`, where the
statement is §3.2 (tag 02S5).

*Needs:* §4.1.2, §4.1.4, §3.2 (tags 02S5, 02S6); Part CartesianFibrations §7.3 (tags 02GW, 02RU); Part
InfinityCategoryFoundations §10.4 (tag 01PV).

**4.1.11.** Prove (Kerodon, Cor. 5.6.2.23, tag 027K; Cor. 5.6.2.24, tag 027L): let `F : C → QC` be a morphism of
simplicial sets and `E = ∫_C F`. (a) For every edge `f : C → D` of `C` and every functor `f_! : {C} ×_C E → {D} ×_C
E` given by covariant transport along `f`, the square formed by `F(f)`, `f_!`, `θ_C` and `θ_D` commutes in the
homotopy category `hQCat`: `[θ_D] ∘ [F(f)] = [f_!] ∘ [θ_C]`. (b) The maps `θ_C` are the components of an
isomorphism `hF ≅ hTr_{E/C}` in the functor category `Fun(hC, hQCat)`, where `hTr_{E/C}` is the homotopy transport
representation (Part CartesianFibrations §3.3, tag 019U). The route: (a) reduces by base change to `C = Δ[1]`,
where it is §4.1.10; (b) is (a) for all edges.

*Needs:* §4.1.10; Part CartesianFibrations §3.1 (tag 019N), §3.3 (tag 019U).

**4.1.12.** Construct the comparison map `θ : N^F(C) → ∫_{N(C)} N^hc(F)` over `N(C)` (Kerodon, Construction 5.6.4.1,
tag 027A; Remark 5.6.4.6, tag 027G). An `n`-simplex of `N^F(C)` is a chain `C_0 → ⋯ → C_n` with simplices
`σ_j : Δ[j] → F(C_j)`, `0 ≤ j ≤ n`, compatible with the inclusions `Δ[j-1] ⊆ Δ[j]` and the maps `F(C_{j-1}) → F(C_j)`;
`θ` sends it to the simplicial functor `Path[{x} ⋆ [n]] → Set_Δ` which is `Δ[0]` at `x`, is `F` composed with
`Path[n] → [n] → C` on `Path[n]`, and on `Hom(x, m)` is the composite of `ρ_m : Hom_{Path[{x} ⋆ [n]]}(x, m) → Δ[m]`,
the nerve of the map of posets `S ↦ min(S ∖ {x})`, with `σ_m`. API: `θ` is natural in `F` and compatible with base
change along functors `C' → C`; it is the identity on vertices `(C, X)` and on edges `(f, u)`, so bijective in
dimensions `≤ 1` (Kerodon, Example 5.6.4.2, tag 027C; Example 5.6.4.3, tag 027D); it is a monomorphism (Kerodon,
Exercise 5.6.4.5, tag 027F); on the fiber over `C` it is, under `F(C) ≅ {C} ×_{N(C)} N^F(C)` and §4.1.4, the
comparison map `θ_{F(C)} : F(C) → Hom^L_{N^hc(Set_Δ)}(Δ[0], F(C))` (Kerodon, Example 5.6.4.7, tag 027H); it is not
surjective on 2-simplices in general, already for `C = [0]` (Kerodon, Warning 5.6.4.4, tag 027E; Warning 5.6.2.7,
tag 026Q).

*Needs:* §4.1.1, §4.1.4; Part CartesianFibrations §4.2 (tags 025X, 0267, 0268, 0263); Part
InfinityCategoryFoundations §10.5 (tag 01LD).

**4.1.13.** Prove (Kerodon, Prop. 5.6.4.8, tag 027J): let `F : C ⥤ SSet.{u}` take values in ∞-categories, with
projections `U : N^F(C) → N(C)` and `U' : ∫_{N(C)} N^hc(F) → N(C)`. Then (1) for each object `C` the map of fibers
`θ_C` is an equivalence of ∞-categories; (2) an edge `e` of `N^F(C)` is `U`-cocartesian if and only if `θ(e)` is
`U'`-cocartesian; (3) `θ` is an equivalence of ∞-categories, and an equivalence of cocartesian fibrations over
`N(C)`. The route: (1) from the fiber description in §4.1.12 and §4.1.4; (2) from the edge description and the
characterizations of cocartesian edges (§4.1.3, and Part CartesianFibrations §4.2, tag 046Y);
(3) from (1), (2) and the fiberwise criterion for equivalences of cocartesian fibrations (Part CartesianFibrations
§2.2, tag 023M).

*Needs:* §4.1.12, §4.1.2, §4.1.3, §4.1.4; Part CartesianFibrations §2.2 (tag 023M), §4.2 (tag 046Y).

### 4.2 Covariant transport representations

Throughout, `V : QC_Obj → QC` is the cocartesian fibration of §3.2 (tag 0213).

**4.2.1.** Define (Kerodon, Def. 5.6.5.1, tag 028V): let `U : E → C` be a cocartesian fibration of simplicial sets.
A commutative square formed by `U`, `V`, a morphism `F : C → QC` and a morphism `F̃ : E → QC_Obj` (so `V ∘ F̃ = F ∘
U`) witnesses `F` as a covariant transport representation of `U` if the induced morphism `E → C ×_QC QC_Obj = ∫_C
F` is an equivalence of cocartesian fibrations over `C` (Part CartesianFibrations §2.3, tag 0281). A morphism `F :
C → QC` is a covariant transport representation of `U` if such a square exists; equivalently, if `U` is equivalent
to `∫_C F → C` as a cocartesian fibration over `C`. API:
- Base change: if `(F, F̃)` witnesses `F` for `U` and `G : C' → C` is a morphism, then `(F ∘ G, F̃ ∘ pr)` witnesses
  `F ∘ G` for `C' ×_C E → C'`.
- Invariance: if `U` and `U'` are equivalent cocartesian fibrations over `C`, they have the same covariant
  transport representations; if `F` and `F'` are isomorphic in `Fun(C, QC)`, then `F` is a covariant transport
  representation of `U` if and only if `F'` is (Kerodon, Remark 5.6.5.11, tag 0292), by §4.1.9.
- The identity of `∫_C F` witnesses `F` as a covariant transport representation of `∫_C F → C`; in particular the
  identity of `QC` is a covariant transport representation of `V`.
- A fibration with a covariant transport representation is essentially small (Kerodon, Warning 5.6.0.3, tag 027Q).

*Needs:* §4.1.1, §4.1.2, §4.1.9; Part CartesianFibrations §2.3 (tag 0281); Part InfinityCategoryFoundations §14.4
(tag 047C).

**4.2.2.** Prove (Kerodon, Remark 5.6.5.3, tag 028X; Remark 5.6.5.2, tag 028W): a square `(F, F̃)` as in §4.2.1
witnesses `F` as a covariant transport representation of `U` if and only if (a) for every vertex `C` the map of
fibers `F̃_C : E_C → {C} ×_C ∫_C F = {F(C)} ×_QC QC_Obj` is an equivalence of ∞-categories, and (b) `F̃` carries
`U`-cocartesian edges of `E` to `V`-cocartesian edges of `QC_Obj`. Condition (b) may be replaced by (b′): for every
vertex `X` of `E` and every edge `e : U(X) → Y` of `C` there is a `U`-cocartesian edge `ẽ : X → Ỹ` over `e` with
`F̃(ẽ)` a `V`-cocartesian edge. If `C` is an ∞-category, the square is a witness if and only if `E → ∫_C F` is an
equivalence of ∞-categories. The route: the fiberwise criterion for equivalences of cocartesian fibrations over a
simplicial set (Part CartesianFibrations §2.3, tag 028B), its variant with (b′) (Part CartesianFibrations §2.2, tag
023S), and the comparison of equivalences over an ∞-category with categorical equivalences (Part
CartesianFibrations §2.3, tag 0285).

*Needs:* §4.2.1; Part CartesianFibrations §2.2 (tag 023S), §2.3 (tags 0285, 028B).

**4.2.3.** Prove (Kerodon, Example 5.6.5.5, tag 0290): let `E` be an ∞-category in `SSet.{u}`, regarded as a vertex
`F : Δ[0] → QC`. The equivalence `θ_E : E → ∫_{Δ[0]} F` of §4.1.4 witnesses `F` as a covariant transport
representation of `E → Δ[0]`. For an arbitrary ∞-category `E'` in `SSet.{u+1}`, a vertex `D` of `QC` is a covariant
transport representation of `E' → Δ[0]` if and only if `D` is equivalent to `E'`; one exists if and only if `E'` is
essentially small.

*Needs:* §4.2.1, §4.1.4; Part InfinityCategoryFoundations §14.2 (tag 03SM).

**4.2.4.** Prove (Kerodon, Example 5.6.5.6, tag 0385; HTT, Prop. 3.2.5.21, p. 204): for a category `C` and a
functor `F : C ⥤ SSet.{u}` with values in ∞-categories, the comparison map `θ : N^F(C) → ∫_{N(C)} N^hc(F)` of
§4.1.12 exhibits `N^hc(F) : N(C) → QC` as a covariant transport representation of the weighted nerve `N^F(C) →
N(C)`. This is §4.1.13 (3).

*Needs:* §4.2.1, §4.1.13.

**4.2.5.** Prove (Kerodon, Example 5.6.5.7, tag 0386): let `C` be a category whose nerve `N(C)` lies in `SSet.{u}`,
`U : E → N(C)` a cocartesian fibration of ∞-categories with `E` in `SSet.{u}`, and `sTr_{E/C} : C ⥤ SSet.{u}` its
strict transport representation (Part CartesianFibrations §4.1, tag 035J). Then `N^hc(sTr_{E/C}) : N(C) → QC` is a
covariant transport representation of `U`, with `N(C)` and `E` regarded in `SSet.{u+1}` through `SSet.uliftFunctor`.
The route: `U` is equivalent over `N(C)` to the weighted nerve of `sTr_{E/C}` (Part CartesianFibrations §4.3, tag
037P), which is equivalent to `∫_{N(C)} N^hc(sTr_{E/C})` by §4.2.4.

*Needs:* §4.2.4; Part CartesianFibrations §4.1 (tag 035J), §4.3 (tag 037P); Mathlib `SSet.uliftFunctor`.

**4.2.6.** Prove (Kerodon, Example 5.6.5.8, tag 05Q4): let `U : E → C` be a cocartesian fibration of simplicial
sets and `U_0 : E_0 → C` its underlying left fibration, where `E_0 ⊆ E` consists of the simplices all of whose
edges are `U`-cocartesian (Part CartesianFibrations §1.3, tag 01UN). If `F : C → QC` is a covariant transport
representation of `U`, then `F^≃ : C → 𝒮 ⊆ QC` is a covariant transport representation of `U_0`. The route: an
equivalence of cocartesian fibrations `E → ∫_C F` restricts to an equivalence of the underlying left fibrations,
and the underlying left fibration of `∫_C F` is `∫_C F^≃` by §4.1.7.

*Needs:* §4.2.1, §4.1.7; Part CartesianFibrations §1.3 (tag 01UN), §2.3 (tag 028C).

**4.2.7.** Prove (Kerodon, Example 5.6.5.9, tag 05Q5): let `U : E → C` be a cocartesian fibration of simplicial
sets, `K` a simplicial set in `SSet.{u}`, and `U' : E' = C ×_{Fun(K, C)} Fun(K, E) → C` the pullback of `Fun(K, E)
→ Fun(K, C)` along the diagonal. If `F : C → QC` is a covariant transport representation of `U`, then `F^K = Fun(K,
−) ∘ F` is a covariant transport representation of `U'`. The route: `Fun(K, −)` followed by pullback preserves
equivalences of cocartesian fibrations over `C`, and the case `E = ∫_C F` is §4.1.8.

*Needs:* §4.2.1, §4.1.8; Part CartesianFibrations §1.4 (tag 01VG).

**4.2.8.** Prove (Kerodon, Remark 5.6.5.10, tag 0291): let `U : E → C` be a cocartesian fibration of simplicial
sets, `F : C → QC` a morphism and `α : E → ∫_C F` an equivalence of cocartesian fibrations over `C`. Then the
equivalences `E_C → {C} ×_C ∫_C F ← F(C)` given by `α` and `θ_C` define an isomorphism `hTr_{E/C} ≅ hF` in `Fun(hC,
hQCat)`; if `C` is an ∞-category this is an isomorphism of `hKan`-enriched functors. Consequently a functor `G : hC
→ hQCat` is isomorphic to the homotopy transport representation of an essentially small cocartesian fibration over
`C` if `G ≅ hF` for some `F : C → QC`. The route: equivalent cocartesian fibrations have isomorphic (enriched)
homotopy transport representations (Part CartesianFibrations §7.3, tag 02RR), and §4.1.10, §4.1.11.

*Needs:* §4.1.10, §4.1.11; Part CartesianFibrations §3.3 (tag 019U), §7.3 (tags 02GW, 02RR).

**4.2.9.** Prove (no locator; proved here from its *Needs:* items): for a cocartesian fibration `U : E → C` and
morphisms `F_0, F_1 : C → QC` with witnesses `F̃_0, F̃_1`, the pair `(F_0, F_1)` on `∂Δ[1] × C` with `(F̃_0, F̃_1)` on
`∂Δ[1] × E` witnesses a covariant transport representation of `id × U : ∂Δ[1] × E → ∂Δ[1] × C`; more generally for a
family of cocartesian fibrations `U_i : E_i → C_i` with witnesses `(F_i, F̃_i)`, the coproduct `(∐ F_i, ∐ F̃_i)`
witnesses a covariant transport representation of `∐ U_i`, and conversely. The route: the criterion of §4.2.2 is
checked on vertices and edges.

*Needs:* §4.2.2.

### 4.3 Transport witnesses and the universality theorem

This section proves that for an essentially small cocartesian fibration `U : E → C` the simplicial set `TW(E/C)` of
transport witnesses is a contractible Kan complex (§4.3.7), by restriction along simplicial subsets of `C`
(§4.3.1 to §4.3.4) from the cases `C = Δ[1]` (§4.3.5) and `C = Δ[0]` (§4.3.6), and deduces the relative
universality theorem (§4.3.8), the uniqueness of covariant transport representations (§4.3.9, §4.3.10), the
universality theorem (§4.3.11), the classification of left fibrations by `𝒮` (§4.3.12) and the covariant transport
representation `Tr_{E/C}` (§4.3.13).

**4.3.1.** Define the simplicial set of transport witnesses (Kerodon, Notation 5.6.8.1, tag 02SA; Notation 5.6.8.9,
tag 02SJ). Let `U : E → C` be a cocartesian fibration of simplicial sets and
`M(E/C) = Fun(C, QC) ×_{Fun(E, QC)} Fun(E, QC_Obj)`, the fiber product of composition with `U` and composition with
`V`. `TW(E/C) ⊆ M(E/C)` is the simplicial subset whose `n`-simplices are the pairs
`(F : Δ[n] × C → QC, F̃ : Δ[n] × E → QC_Obj)` witnessing `F` as a covariant transport representation of
`id × U : Δ[n] × E → Δ[n] × C` (§4.2.1). API: the vertices of `TW(E/C)` are the witnesses of §4.2.1; a morphism
`f : C_0 → C` with `E_0 = C_0 ×_C E` induces a restriction map `f^* : TW(E/C) → TW(E_0/C_0)`, functorially in `f`, by
the base change clause of §4.2.1; the functor `C_0 ↦ TW(E_0/C_0)` from `(SSet_{/C})ᵒᵖ` carries colimits to limits,
since the conditions of §4.2.2 are tested on vertices and edges; for `C = ∅`, `TW = Δ[0]`; for an ∞-category `E` and
`C = Δ[0]`, the fiber of `TW(E/Δ[0]) → QC` over a vertex `E'` is the full subcategory `Equiv(E, {E'} ×_QC QC_Obj)` of
`Fun(E, {E'} ×_QC QC_Obj)^≃` spanned by the equivalences of ∞-categories (Kerodon, Ex. 5.6.8.2, tag 02SB).

*Needs:* §4.2.1, §4.2.2; §3.2 (tag 0213).

**4.3.2.** Prove (Kerodon, Lemma 5.6.8.5, tag 02SE): let `U : E → C` be a cocartesian fibration, `(F, F̃)` a
commutative square as in §4.2.1, `j : C_0 → C` an inner anodyne map and `E_0 = C_0 ×_C E`. If the restriction
`(F|_{C_0}, F̃|_{E_0})` witnesses `F|_{C_0}` as a covariant transport representation of `E_0 → C_0`, then `(F, F̃)`
witnesses `F` as a covariant transport representation of `U`. The route: the class of maps `A → B` for which the
conclusion holds after every map `B → C` is weakly saturated, so reduce to `Λ[n, i] ⊆ Δ[n]`, `0 < i < n`. Condition
(a) of §4.2.2 holds because the horn contains all vertices. For (b), the only edge of `Δ[n]` not in the horn is `0
→ 2` when `n = 2`; a `U`-cocartesian edge over it is a composite of cocartesian edges over `0 → 1` and `1 → 2`, and
cocartesian edges are closed under composition (Part CartesianFibrations §1.2, tag 01TS) in `QC_Obj`.

*Needs:* §4.2.2; Part CartesianFibrations §1.2 (tag 01TS), §1.3 (tag 01UA); Part InfinityCategoryFoundations §5.2
(inner anodyne maps as the weakly saturated class generated by the inner horn inclusions).

**4.3.3.** Prove (Kerodon, Lemma 5.6.8.6, tag 02SF; Lemma 5.6.8.7, tag 02SG; Rem. 5.6.8.8, tag 02SH): let `U : E → C`
be a cocartesian fibration of simplicial sets. Then `M(E/C)` is an ∞-category, `TW(E/C)` is a replete subcategory of
it and a Kan complex; equivalently `TW(E/C)` is the union of the connected components of the Kan complex
`Fun(C, QC)^≃ ×_{Fun(E, QC)^≃} Fun(E, QC_Obj)^≃` containing a witness. The route: Kerodon's proof. `M(E/C)` is an
∞-category because `Fun(E, QC_Obj) → Fun(E, QC)` is an isofibration, `V` being an isofibration (Part
CartesianFibrations §1.3, tag 01UG), `Fun(E, −)` preserves isofibrations (Part InfinityCategoryFoundations §7.7, tag
01G3) and isofibrations of ∞-categories are stable under pullback (Part InfinityCategoryFoundations §7.2, tag 01H4).
An `n`-simplex of `M` lies in `TW` if and only if its vertices do, given that its edges are isomorphisms; for an
isomorphism `u` of `M` with source in `TW`, condition (b) of §4.2.2 follows from the closure properties of
`V`-cocartesian edges (isomorphisms are cocartesian; Part CartesianFibrations §1.1 (tag 01TB), §1.2 (tag 01TS)), and
condition (a) at the target from the compatibility of the fiber functors with covariant transport along the
isomorphisms `u_c` of `QC` (Part CartesianFibrations §3.3, §7.3, tag 02RR). Every edge of `TW(E/C)` is an isomorphism
of `M`: by §4.2.8 the functor `[1] × hC → hQCat` it induces is isomorphic to `hTr_{E/C}` composed with the projection,
so the components of `F` are isomorphisms of `QC`, the components of `F̃` are `V`-cocartesian lifts of isomorphisms,
hence isomorphisms, and the pointwise criterion applies (Part InfinityCategoryFoundations §7.2, tag 01DK), together
with the description of the isomorphisms of a fiber product along an isofibration (Part InfinityCategoryFoundations
§7.2, tag 01H4, part (3)).

*Needs:* §4.2.2, §4.2.8, §4.3.1; Part CartesianFibrations §1.1 (tag 01TB), §1.2 (tag 01TS), §1.3 (tag 01UG), §3.3
(tag 019U), §7.3 (tag 02RR); Part InfinityCategoryFoundations §7.1 (tag 01EW), §7.2 (tags 01DK, 01H4), §7.7
(tag 01G3).

**4.3.4.** Prove (Kerodon, Lemma 5.6.8.10, tag 02SK): let `U : E → C` be a cocartesian fibration of simplicial sets,
`C_0 ⊆ C` a simplicial subset and `E_0 = C_0 ×_C E`. Then (1) the restriction map `θ : TW(E/C) → TW(E_0/C_0)` is a Kan
fibration between Kan complexes; (2) if `C_0 ⊆ C` is inner anodyne, `θ` is a trivial Kan fibration. The route: (1)
`M(E/C) → M(E_0/C_0)` is a composite of pullbacks of the isofibrations
`Fun(E, QC_Obj) → Fun(E_0, QC_Obj) ×_{Fun(E_0, QC)} Fun(E, QC)` and `Fun(C, QC) → Fun(C_0, QC)` (Part
InfinityCategoryFoundations §7.7, tag 01G3, and §7.2, tag 01F3); `TW(E/C)` is a replete subcategory of
`TW(E_0/C_0) ×_{M(E_0/C_0)} M(E/C)`, and an isofibration between Kan complexes is a Kan fibration (Part
InfinityCategoryFoundations §7.2, tag 01NV). (2) If `C_0 ⊆ C` is inner anodyne then `E_0 ⊆ E` is a categorical
equivalence (Part CartesianFibrations §6.1, tag 02RK), so both maps above are trivial Kan fibrations (Part
InfinityCategoryFoundations §7.7, tags 01G3, 01G6), and by §4.3.2 the square of `TW` and `M` is a pullback.

*Needs:* §4.3.1, §4.3.2, §4.3.3; Part CartesianFibrations §1.3 (tag 01UG), §6.1 (tag 02RK); Part
InfinityCategoryFoundations §7.2 (tags 01F3, 01NV), §7.7 (tags 01G3, 01G6).

**4.3.5.** Prove (Kerodon, Lemma 5.6.9.1, tag 02SN): let `U : E → Δ[1]` be a cocartesian fibration with fibers
`E_0`, `E_1`. Then the restriction map `θ : TW(E/Δ[1]) → TW(E_0 ⊔ E_1/∂Δ[1])` is a trivial Kan fibration. The
route: Kerodon's proof. `θ` is a Kan fibration by §4.3.4, so it suffices that it is a homotopy equivalence on the
part lying over each pair of vertices `(D_0, D_1)` of `QC` (the fiberwise criterion, Part
InfinityCategoryFoundations §1.2, tag 00XC); write `E'_i = {D_i} ×_QC QC_Obj`. Let `B` be the Kan
complex of pairs `(e, ẽ)` with `e ∈ Hom_QC(D_0, D_1)` and `ẽ : Δ[1] × E_0 → QC_Obj` over `e` carrying each edge
`Δ[1] × {x}` to a `V`-cocartesian edge and restricting to an equivalence `E_0 → E'_0`. Restriction to `{0} × E_0`
and projection give a trivial Kan fibration `B → Equiv(E_0, E'_0) × Hom_QC(D_0, D_1)` (Part CartesianFibrations
§1.4, tag 01VG), and restriction to `{1} × E_0` composed with a section is, for fixed `F : E_0 ≃ E'_0`,
parametrized covariant transport `Hom_QC(D_0, D_1) → Fun(E'_0, E'_1)^≃` of `V` followed by precomposition with `F`,
a homotopy equivalence by §3.2.4; hence `B → Equiv(E_0, E'_0) × Fun(E_0, E'_1)^≃` is a trivial Kan fibration.
Choosing covariant transport `h : Δ[1] × E_0 → E` along the edge of `Δ[1]` (Part CartesianFibrations §3.1), the map
`(Δ[1] × E_0) ⊔_{{1} × E_0} E_1 → E` is a categorical equivalence, so restriction along it identifies, up to
homotopy equivalence, the part of `TW(E/Δ[1])` over `(D_0, D_1)` with the pullback of `B` along `Equiv(E_1, E'_1) →
Fun(E_0, E'_1)^≃`, by §4.2.2.

*Needs:* §4.2.2, §4.3.1, §4.3.4; §3.2 (tag 02S5); Part CartesianFibrations §1.4 (tags 01VG, 01VK), §3.1 (tags 023T,
019N), §7.3 (tag 02RM); Part InfinityCategoryFoundations §1.2 (tag 00XC), §2.1 (homotopy pullback squares), §7.2
(cores of functor ∞-categories); ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2.

**4.3.6.** Prove (Kerodon, Lemma 5.6.9.2, tag 02SR): for an essentially small ∞-category `E`, the simplicial set
`TW(E/Δ[0])` is a contractible Kan complex. The route: it is a Kan complex by §4.3.3 and nonempty by §4.2.3. The
diagonal `TW(E/Δ[0]) → TW(E/Δ[0]) × TW(E/Δ[0]) = TW(E ⊔ E/∂Δ[1])` factors as the map `TW(E/Δ[0]) → TW(Δ[1] ×
E/Δ[1])` induced by the projection `Δ[1] → Δ[0]`, which is a homotopy equivalence because `TW(Δ[1] × E/Δ[1])` is
the Kan complex of paths in `TW(E/Δ[0])`, followed by the restriction map, which is a trivial Kan fibration by
§4.3.5. A nonempty Kan complex whose diagonal is a homotopy equivalence is contractible (Part
InfinityCategoryFoundations §3.1, tag 04HB).

*Needs:* §4.2.3, §4.3.1, §4.3.3, §4.3.5; Part InfinityCategoryFoundations §3.1 (tag 04HB).

**4.3.7.** Prove that the space of transport witnesses is contractible (Kerodon, Thm 5.6.8.3, tag 02SC): for every
essentially small cocartesian fibration of simplicial sets `U : E → C`, with `C` in an arbitrary universe at least
`u + 1`, the simplicial set `TW(E/C)` is a contractible Kan complex. The route: Kerodon's proof. Write
`X(C_0) = TW(C_0 ×_C E/C_0)`. `X(C)` is the limit of the tower of Kan fibrations `X(sk_k C)` (§4.3.1, §4.3.4);
`X(∅) = Δ[0]`. It suffices that each `X(sk_k C) → X(sk_{k−1} C)` is a trivial Kan fibration: then so is the map from
the limit of the tower to `X(∅)`, since a lifting problem of `∂Δ[m] ⊆ Δ[m]` against it is solved by choosing lifts
`Δ[m] → X(sk_k C)` successively in `k`, each extending the previous one, and these assemble to a map into the limit.
`X(sk_k C) → X(sk_{k−1} C)` is a pullback of a product of maps `X(Δ[k]) → X(∂Δ[k])`, Kan fibrations between Kan
complexes whose target is contractible by induction on `k`, applied to `∂Δ[k]`; such a Kan fibration is trivial as
soon as `X(Δ[k])` is contractible, being then a weak homotopy equivalence. `X(Δ[k])` is contractible: for `k = 0`
this is §4.3.6; for `k = 1` it follows from §4.3.5; for `k ≥ 2` the map `X(Δ[k]) → X(Λ[k, 1])` is a trivial Kan
fibration by §4.3.4, and `X(Λ[k, 1])` is contractible by the induction.

*Needs:* §4.3.1, §4.3.4, §4.3.5, §4.3.6; ModelCategoryTheory, Part KanQuillen §2.3.2; Mathlib `SSet.skeleton`.

**4.3.8.** Prove the relative universality theorem (Kerodon, Thm 5.6.5.12, tag 0293; Cor. 5.6.5.13, tag 0294): let
`U : E → C` be an essentially small cocartesian fibration of simplicial sets, `C_0 ⊆ C` a simplicial subset,
`E_0 = C_0 ×_C E` and `U_0 = U|_{E_0}`. Every square `(F_0 : C_0 → QC, F̃_0 : E_0 → QC_Obj)` witnessing `F_0` as a
covariant transport representation of `U_0` extends to a square `(F : C → QC, F̃ : E → QC_Obj)` witnessing `F` as a
covariant transport representation of `U`, with `F|_{C_0} = F_0` and `F̃|_{E_0} = F̃_0`. In particular every
covariant transport representation of `U_0` is the restriction of a covariant transport representation of `U`. The
route: `TW(E/C)` and `TW(E_0/C_0)` are contractible Kan complexes (§4.3.7), so the restriction map `TW(E/C) →
TW(E_0/C_0)`, a Kan fibration by §4.3.4, is a weak homotopy equivalence and hence a trivial Kan fibration;
surjectivity on vertices is the statement.

*Needs:* §4.3.1, §4.3.4, §4.3.7; ModelCategoryTheory, Part KanQuillen §2.3.2.

**4.3.9.** Prove (Kerodon, Cor. 5.6.5.14, tag 0295): let `Q ⊆ QC` be a full subcategory and `U : E → C` a
cocartesian fibration of simplicial sets such that every fiber `E_C` is equivalent to an ∞-category belonging to
`Q`. Then `U` has a covariant transport representation `F : C → Q ⊆ QC`; and `F` may be chosen with prescribed
values `F(C) ∈ Q`, each equivalent to `E_C`, on vertices. The route: the chosen values define `F' : sk_0(C) → Q`, a
covariant transport representation of `sk_0(C) ×_C E → sk_0(C)` by §4.2.3 and §4.2.9; extend by §4.3.8; a morphism
to `QC` with vertices in `Q` factors through `Q`.

*Needs:* §4.2.3, §4.2.9, §4.3.8.

**4.3.10.** Prove (Kerodon, Cor. 5.6.5.15, tag 0296): any two covariant transport representations `F_0, F_1 : C →
QC` of a cocartesian fibration `U : E → C` are isomorphic as objects of `Fun(C, QC)`. The route: by §4.2.9 and
§4.3.8 the map `(F_0, F_1)` on `∂Δ[1] × C` extends to a covariant transport representation `F : Δ[1] × C → QC` of
`id × U`, an edge `u : F_0 → F_1` of `Fun(C, QC)`. By §4.2.8 each `[u_C]` is isomorphic in the arrow category of
`hQCat` to covariant transport along a degenerate edge, that is to an identity, so `u_C` is an isomorphism of `QC`
for every vertex `C`, and `u` is an isomorphism by the pointwise criterion (Part InfinityCategoryFoundations §7.2,
tag 01DK).

*Needs:* §4.2.8, §4.2.9, §4.3.8; Part InfinityCategoryFoundations §7.2 (tag 01DK); Part CartesianFibrations §7.3
(tag 02RR).

**4.3.11.** Prove the universality theorem (Kerodon, Thm 5.6.0.2, tag 028K; HTT, Thm 3.2.0.1, p. 169, in cartesian
form; Cisinski–Nguyen, Cor. 6.7 and Thm 8.13, for `𝒬` in place of `QC`): for every simplicial set `C`, in an arbitrary
universe at least `u + 1`, the construction `F ↦ (∫_C F → C)` induces a bijection from `π_0(Fun(C, QC)^≃)`, the set
of isomorphism classes of objects of `Fun(C, QC)`, to the set of equivalence classes of essentially small
cocartesian fibrations `U : E → C`. Equivalently: every essentially small cocartesian fibration over `C` has a
covariant transport representation, unique up to isomorphism in `Fun(C, QC)`; so `V : QC_Obj → QC` is universal
among essentially small cocartesian fibrations (Kerodon, Remark 5.6.0.4, tag 028M). The bijection is natural in `C`:
for `G : C' → C` it intertwines `F ↦ F ∘ G` with pullback along `G`. The route: well defined by §4.1.9 and §4.1.2;
surjective by §4.3.8 with `C_0 = ∅`; injective by §4.3.10 and the invariance and identity items of the API of §4.2.1;
natural by base change in §4.1.1. The hypothesis of essential smallness cannot be omitted (tag 027Q), and `C` need
not be an ∞-category (Kerodon, Remark 5.6.0.9, tag 0383). The form for `𝒬` is §6.6.4, which §6.9.3 relates to this
one.

*Needs:* §4.1.2, §4.1.9, §4.2.1, §4.3.8, §4.3.10.

**4.3.12.** Prove (Kerodon, Cor. 5.6.0.6, tag 028T; HTT, Thm 2.2.1.2, p. 74, for right fibrations, whose opposites
are the left fibrations): for every simplicial set `C` the construction `F ↦ (∫_C F → C)`
induces a bijection from `π_0(Fun(C, 𝒮)^≃)` to the set of equivalence classes of essentially small left fibrations
`U : E → C`, where two left fibrations over `C` are equivalent when they are equivalent as inner fibrations over
`C`. The route: `∫_C F → C` is a left fibration for `F : C → 𝒮` (§4.1.5); a left fibration is a cocartesian
fibration with Kan complexes as fibers (Part CartesianFibrations §1.3, tag 01UM), so by §4.3.9 with `Q = 𝒮` it has
a covariant transport representation with values in `𝒮`; uniqueness by §4.3.10, since `𝒮` is a full subcategory of
`QC` and `Fun(C, 𝒮)` a full subcategory of `Fun(C, QC)`.

*Needs:* §4.1.5, §4.3.9, §4.3.10; Part CartesianFibrations §1.3 (tag 01UM).

**4.3.13.** Define the covariant transport representation `Tr_{E/C} : C → QC` of an essentially small cocartesian
fibration `U : E → C` of simplicial sets as a chosen covariant transport representation of `U`, together with a
chosen witness `E → QC_Obj`; its isomorphism class `[Tr_{E/C}] ∈ π_0(Fun(C, QC)^≃)` depends only on the equivalence
class of `U` (Kerodon, Notation 5.6.5.16, tag 019S; Remark 5.6.0.8, tag 0382). API: `E ≃ ∫_C Tr_{E/C}` over `C`;
`Tr_{E/C}(C) ≃ E_C` for every vertex and `hTr_{E/C} ≅ h(Tr_{E/C})` (§4.2.8), so `Tr_{E/C}` refines the homotopy
transport representation; `Tr_{(∫_C F)/C} ≅ F`; `Tr_{(C' ×_C E)/C'} ≅ Tr_{E/C} ∘ G` for `G : C' → C`; `Tr` of the
underlying left fibration is `(Tr_{E/C})^≃` (§4.2.6) and `Tr` of `C ×_{Fun(K, C)} Fun(K, E)` is `(Tr_{E/C})^K`
(§4.2.7); if `U` is a left fibration, `Tr_{E/C}` is chosen with values in `𝒮`; a functor `G : hC → hQCat` is
isomorphic to the homotopy transport representation of an essentially small cocartesian fibration over `C` if and
only if it is isomorphic to `hF` for some `F : C → QC` (Kerodon, Remark 5.6.5.17, tag 0297).

*Needs:* §4.2.6, §4.2.7, §4.2.8, §4.3.9, §4.3.10, §4.3.11.

### Examples

- For an ∞-category `E`, `θ_E : E → ∫_{Δ[0]} E` is an equivalence which is bijective on simplices of dimension `≤
  1` and not an isomorphism in general (Kerodon, Ex. 5.6.2.17, tag 0270); likewise the comparison with the weighted
  nerve is not surjective on 2-simplices (Warning 5.6.4.4, tag 027E).
- For a morphism `F : Δ[2] → 𝐐𝐂` which is not a functor of ∞-bicategories, `∫_{Δ[2]} F` need not be an ∞-bicategory
  (Kerodon, Warning 5.6.2.11, tag 026U).
- A cocartesian fibration `E → Δ[0]` with `E` not essentially small has no covariant transport representation
  (Kerodon, Warning 5.6.0.3, tag 027Q).
- The involution `E ↦ Eᵒᵖ` does not preserve the simplicial structure of `QCat` and so induces no involution of `QC`
  (Kerodon, Warning 5.6.2.6, tag 026P); hence for `F : Cᵒᵖ → QC` the classical formula `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ` of
  §5.1.1, with `Fᵒᵖ` the valuewise opposite, has no direct analogue. Layer 7 supplies the opposition functor
  `σ : QC → QC` (§7.2) and uses `(∫_{Cᵒᵖ} (σ ∘ F))ᵒᵖ` (§7.3.3).
- Over `C = Δ[1]`, `F ↦ ∫ F` is a bijection from equivalence classes of functors between small ∞-categories
  (isomorphism classes of objects of `Fun(Δ[1], QC)`) to equivalence classes of essentially small cocartesian
  fibrations over `Δ[1]` (§4.3.11).

### Dependencies

The layer uses Mathlib's `SimplicialNerve` and skeleta, and Tau Ceti's coslices. From ModelCategoryTheory it uses
the Kan–Quillen model structure (Part KanQuillen §1.2.1, §2.3.2) in §4.3. From Part InfinityCategoryFoundations it
uses the homotopy coherent nerve (§1.0), the fiberwise criterion for homotopy equivalences (§1.2), homotopy pullback
squares of Kan complexes (§2.1), the absolute diagonal criterion (§3.1), inner anodyne maps (§5.2), isofibrations
and cores (§7.1, §7.2), the exponentiation of isofibrations (§7.7), pinched morphism spaces and the `hKan`-enriched
homotopy category (§10.4), the morphism spaces of homotopy coherent nerves (§10.5) and size conditions (§14.2,
§14.4); from Part CartesianFibrations cartesian edges, cartesian fibrations and exponentiation (§1.1 to §1.4),
locally cartesian fibrations and equivalences over a base (§2.1, §2.2, §2.3), covariant transport and the homotopy
transport representation (§3.1, §3.3), strict transport and the weighted nerve (§4.1, §4.2, §4.3), relative
exponentials (§6.1) and the enriched homotopy transport representation (§7.3); from this Part interior fibrations
(§1.1), `QC` and `𝐐𝐂` (§3.1) and `V` (§3.2).

## Layer 5: Coslice comparisons, Grothendieck's theorem, rectification and corepresentable functors

This layer compares the constructions of Layers 3 and 4 with classical ones and derives the consequences of the
universality theorem. Its targets are: the coslice comparison `N^hc(C_{X/}) → N^hc(C)_{X/}` is an equivalence of
∞-categories when precomposition with every morphism out of `X` is a Kan fibration (§5.2.9); Grothendieck's
theorem, that a functor of categories with small fibers is a cocartesian fibration exactly when it is the category
of elements of a pseudofunctor (§5.5.7); the rectification of diagrams of ∞-categories indexed by a category
(§5.6.1); and the existence and uniqueness of the functor corepresented by an object of a locally small ∞-category
(§5.7.9).

Four sections are comparisons that use only Layers 1 to 3. §5.1 treats categories of elements of `Cat`-valued
pseudofunctors with Mathlib's Grothendieck constructions and uses no earlier section of this Part. §5.2 builds the
slice and coslice simplicial categories and proves §5.2.9. §5.3 applies §5.2.9 to pointed Kan complexes and to `QC_*`,
with §2.2.3, §3.2.5 and §3.2.6. §5.8 treats sizes, truncated morphisms, monomorphisms and truncated objects of `QC`,
from §3.1.2 and §3.1.6. The other four sections rest on Layer 4. §5.4 identifies the simplicial set of elements of a
set-valued functor (§4.1.1) and its transport representation (§4.2.1). §5.5 compares `∫_C F` with the category of
elements (§4.1.1, §4.1.2) and proves Grothendieck's theorem from the relative universality theorem (§4.3.8, in
§5.5.6). §5.6 deduces rectification from the universality theorem (§4.3.11), the weighted nerve (§4.2.4) and the
simplices of `∫_C F` (§4.1.1). §5.7 defines corepresentable functors and obtains §5.7.9 from the classification of
left fibrations (§4.3.12, §4.3.10) and from §4.2.1 and §4.2.8 (in §5.7.8). Within the layer, §5.3 uses §5.2, §5.4 uses
§5.3, and §5.5 uses §5.1 and §5.4.

### 5.1 Categories of elements of Cat-valued pseudofunctors

Kerodon's bicategory `Cat` of small categories (tag 007M) is Mathlib's bicategory `CategoryTheory.Cat`, and a
functor of bicategories `F : C → Cat` out of an ordinary category `C` (Kerodon, Def. 2.2.4.5, tag 008K) is a
pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat`. Kerodon's composition constraint `μ_{g,f} : F(g) ∘ F(f) ≅ F(g ∘ f)`
is the inverse of Mathlib's `F.mapComp f g : F.map (f ≫ g) ≅ F.map f ≫ F.map g`, and Kerodon's identity constraint
`ε_C : id ≅ F(id_C)` is the inverse of `F.mapId`. The category of elements `∫_C F` (Kerodon, Def. 5.6.1.1, tag
025N; Prop. 5.6.1.3, tag 01R3) is Mathlib's `CategoryTheory.Pseudofunctor.Grothendieck F`: its objects are pairs
`(C, X)` with `X ∈ F(C)`, a morphism `(C, X) → (D, Y)` is a pair `(f, u)` with `f : C → D` and `u : F(f)(X) → Y` in
`F(D)`, and the composite of `(f, u)` and `(g, v)` is `(g ∘ f, v ∘ F(g)(u) ∘ μ_{g,f}(X)⁻¹)`. The contravariant
category of elements `∫^C F` of `F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat` (Kerodon, Def. 5.6.1.5, tag 025P), in which a
morphism `(C, X) → (D, Y)` is a pair `(f, u)` with `u : X → F(f)(Y)` in `F(C)`, is
`CategoryTheory.Pseudofunctor.CoGrothendieck F`. The forgetful functors `∫_C F → C` and `∫^C F → C` (Kerodon,
Notation 5.6.1.12, tag 01RA) are `Pseudofunctor.Grothendieck.forget F` and `Pseudofunctor.CoGrothendieck.forget F`.
For a strict functor `F : C ⥤ Cat` Mathlib also has `CategoryTheory.Grothendieck F`, and for `F : C ⥤ Type` the
category `F.Elements` (Kerodon, Construction 5.2.6.1, tag 01Q8). The targets of this section are the opposite of a
pseudofunctor, the comparisons of Mathlib's categories of elements, pointed categories, the fibers and base change
of categories of elements, and their cocartesian morphisms and fibrations, which §5.5 uses.

**5.1.1.** Construct, for a pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat`, the pseudofunctor `Fᵒᵖ : LocallyDiscrete
(Cᵒᵖ)ᵒᵖ ⥤ᵖ Cat`, `C ↦ F(C)ᵒᵖ`, `f ↦ F(f)ᵒᵖ`, whose constraints are the opposites of the inverses of those of `F`,
and an isomorphism of categories `∫^{Cᵒᵖ} Fᵒᵖ ≅ (∫_C F)ᵒᵖ` over `Cᵒᵖ`, which is the identity on pairs `(C, X)` and
sends `(f, u)` to `(f, u)` (Kerodon, Remark 5.6.1.7, tag 01R5). Here the left side is
`Pseudofunctor.CoGrothendieck` over the category `Cᵒᵖ` and the right side is the opposite of
`Pseudofunctor.Grothendieck F`. API: the dual isomorphism `∫_{Cᵒᵖ} Gᵒᵖ ≅ (∫^C G)ᵒᵖ` for `G : LocallyDiscrete Cᵒᵖ ⥤ᵖ
Cat`; both are compatible with `Pseudofunctor.Grothendieck.map` and `Pseudofunctor.CoGrothendieck.map`.

*Needs:* Mathlib `CategoryTheory.Pseudofunctor.Grothendieck`, `CategoryTheory.Pseudofunctor.CoGrothendieck`,
`CategoryTheory.Cat`, `CategoryTheory.LocallyDiscrete`.

**5.1.2.** Construct the comparisons of the three categories of elements in Mathlib (Kerodon, Example 5.6.1.8, tag
01R6). (a) For a functor `F : C ⥤ Cat`, an isomorphism of categories over `C` between `CategoryTheory.Grothendieck
F` and `Pseudofunctor.Grothendieck F.toPseudofunctor'`, the identity on objects and on pairs `(f, u)`, compatible
with `Grothendieck.map` and `Grothendieck.pre`. (b) For a functor `F : C ⥤ Type`, an isomorphism of categories over
`C` between `F.Elements` and `Pseudofunctor.Grothendieck (F ⋙ typeToCat).toPseudofunctor'`, sending `(C, x)` to
`(C, x)`; a morphism `(C, x) → (D, y)` of the right side exists and is unique exactly when `F(f)(x) = y`. (c) For
`F : Cᵒᵖ ⥤ Type`, the isomorphism of `Pseudofunctor.CoGrothendieck (F ⋙ typeToCat).toPseudofunctor'` with the
category of elements of the contravariant functor `F` (Kerodon, Variant 5.2.6.2, tag 01Q9), which is
`F.Elementsᵒᵖ`.

*Needs:* Mathlib `CategoryTheory.Grothendieck`, `CategoryTheory.Functor.Elements`, `CategoryTheory.typeToCat`,
`CategoryTheory.Functor.toPseudofunctor'`, `CategoryTheory.Grothendieck.grothendieckTypeToCat`.

**5.1.3.** Prove that the comparison of the weighted nerve with the nerve of the category of elements is explicit and
unique (no locator; proved here from Part CartesianFibrations §4.2.17 (a), whose locator is Kerodon, Example 5.6.1.9).
For a functor `F : C ⥤ Cat` with `F' = F ⋙ nerveFunctor : C ⥤ SSet`, the isomorphism of simplicial sets
`N^{F'}(C) ≅ N(∫_C F)` over `N(C)` given by Part CartesianFibrations §4.2.17 (a), from the weighted nerve of `F'`
(Part CartesianFibrations §4.2, tag 025X), composed with the identification of `CategoryTheory.Grothendieck F` with
`∫_C F` of §5.1.2 (a), is `(C, X) ↦ (C, X)` on vertices and `(f, u) ↦ (f, u)` on edges, and it is the only map of
simplicial sets `N^{F'}(C) → N(∫_C F)` with these values. The route: the values are read off from the comparison of
simplices in the route of Part CartesianFibrations §4.2.17 (a), in which an `n`-simplex of either side over
`C_0 → ⋯ → C_n` is given by objects `X_j ∈ F(C_j)` and morphisms `F(C_{j-1} → C_j)(X_{j-1}) → X_j`; uniqueness holds
because an `n`-simplex of a nerve is determined by its edges `{j − 1 < j}`, so a map into a nerve is determined by its
values on vertices and edges.

*Needs:* §5.1.2; Part CartesianFibrations §4.2 (tag 025X), §4.2.17 (tag 0260); Mathlib `CategoryTheory.nerve`,
`CategoryTheory.nerveFunctor`.

**5.1.4.** Define the category `Cat_*^lax` of pointed categories and lax pointed functors as `∫_Cat I`, where `I`
is the identity pseudofunctor of `Cat` restricted to the underlying 1-category of `Cat`, that is
`CategoryTheory.Grothendieck (𝟭 Cat)` (Kerodon, Example 5.6.1.10, tag 01R7): objects are pairs `(C, X)` with `X ∈
C`, a morphism `(C, X) → (D, Y)` is a pair `(G, u)` of a functor `G : C ⥤ D` and a morphism `u : G(X) → Y` of `D`,
and `(H, v) ∘ (G, u) = (H ∘ G, v ∘ H(u))`. API: the forgetful functor `Cat_*^lax → Cat`; for every functor `F : C ⥤
Cat` the square with vertices `∫_C F`, `Cat_*^lax`, `C`, `Cat` is a pullback of categories, strictly on objects and
morphisms (Kerodon, Example 5.6.1.15, tag 01RC); the wide subcategory on the morphisms with `u` an isomorphism is
the category of pointed categories and pointed functors up to specified isomorphism.

*Needs:* Mathlib `CategoryTheory.Grothendieck`, `CategoryTheory.Grothendieck.pre`.

**5.1.5.** Prove (Kerodon, Example 5.6.1.11, tag 0384): for a category `C` and the functor `F : C ⥤ Cat`, `C ↦ C_{/C}`
(`CategoryTheory.Over C`, with `f ↦ Over.map f`), there is an isomorphism of categories `∫_C F ≅ Fun([1], C)`
(`CategoryTheory.Arrow C`) over `C`, where `Arrow C → C` is evaluation at the target; it sends `(C, X → C)` to the
arrow `X → C`. API: the dual statement `∫^C (C ↦ C_{C/}) ≅ Arrow C` over evaluation at the source.

*Needs:* §5.1.2; Mathlib `CategoryTheory.Over`, `CategoryTheory.Over.map`, `CategoryTheory.Arrow`.

**5.1.6.** Construct, for a pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat` and an object `C`, the isomorphism of
categories `ι_C : F(C) ≅ {C} ×_C ∫_C F` onto the fiber of the forgetful functor (`CategoryTheory.Functor.Fiber
(Grothendieck.forget F) C`), sending `X` to `(C, X)` and `u : X → Y` to `(id_C, u ∘ ε_C(X)⁻¹)`, where `ε_C(X)⁻¹ :
F(id_C)(X) → X` is the component of `F.mapId` (Kerodon, Remark 5.6.1.13, tag 025R). API: the contravariant form
`F(C) ≅ {C} ×_C ∫^C F`, which refines Mathlib's `HasFibers (CoGrothendieck.forget F)` instance to an isomorphism of
categories; naturality in `F` for `Grothendieck.map`.

*Needs:* Mathlib `CategoryTheory.Functor.Fiber`, `CategoryTheory.Pseudofunctor.Grothendieck.forget`.

**5.1.7.** Prove (Kerodon, Remark 5.6.1.14, tag 01RB): for a functor `V : D ⥤ C` and a pseudofunctor `F :
LocallyDiscrete C ⥤ᵖ Cat`, the functor `∫_D (F ∘ V) → ∫_C F`, `(D, X) ↦ (V(D), X)`, `(f, u) ↦ (V(f), u)`, together
with the forgetful functors, is a pullback square of categories: it induces an isomorphism of categories from `∫_D
(F ∘ V)` to the strict fiber product `D ×_C ∫_C F`. The same holds for `F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat`, `∫^D (F ∘
Vᵒᵖ)` and `∫^C F`. API: compatibility with composition of base changes and with the fiber isomorphisms of §5.1.6.

*Needs:* Mathlib `CategoryTheory.Functor.toPseudofunctor`, `CategoryTheory.Pseudofunctor.comp`.

**5.1.8.** Prove (Kerodon, Prop. 5.6.1.16, tag 025S): for a pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat` with
forgetful functor `U : ∫_C F → C`, a morphism `(f, u) : (C, X) → (D, Y)` of `∫_C F` is `U`-cocartesian (Kerodon,
Def. 5.0.0.1, tag 01RF; Mathlib's `Functor.IsStronglyCocartesian U f (f, u)`) if and only if `u : F(f)(X) → Y` is
an isomorphism of `F(D)`. The dual statement is Tau Ceti's
`CategoryTheory.Pseudofunctor.CoGrothendieck.isStronglyCartesian_iff_isIso_fiber`: a morphism `(f, u)` of `∫^C F`
is strongly cartesian over `f` for `∫^C F → C` (`Functor.IsStronglyCartesian`) if and only if `u : X → F(f)(Y)`
is an isomorphism. The route: if `u` is invertible, a morphism `(g ∘ f, w)` factors uniquely through `(f, u)`
because `μ_{g,f}(X)⁻¹` and `F(g)(u)` are invertible; conversely factor `(f, u)` as `(f, id)` followed by `ι_D(u)`
and use that `(f, id)` is cocartesian, so `ι_D(u)` is an isomorphism of the fiber and §5.1.6 applies.

*Needs:* §5.1.6; Mathlib `CategoryTheory.Functor.IsStronglyCocartesian`, `CategoryTheory.Functor.IsStronglyCartesian`.

**5.1.9.** Prove (Kerodon, Cor. 5.6.1.17, tag 025T): for `F : LocallyDiscrete C ⥤ᵖ Cat` the forgetful functor `∫_C
F → C` is a cocartesian fibration of categories: every morphism `f : C → D` and object `(C, X)` admit the
`U`-cocartesian lift `(f, id) : (C, X) → (D, F(f)(X))`; consequently `N(∫_C F) → N(C)` is a cocartesian fibration
of simplicial sets. For `F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat` the forgetful functor `∫^C F → C` is a cartesian fibration
of categories; this half is Mathlib's instance `IsFibered (CoGrothendieck.forget F)`. API: the fibers of `∫_C F →
C` are small when `F` takes values in small categories.

The passage to nerves is Part CartesianFibrations §1.3 (tag 01UB).

*Needs:* §5.1.8; Part CartesianFibrations §1.3 (tag 01UB).

**5.1.10.** Prove (Kerodon, Remark 5.6.1.19, tag 025V): for `F : LocallyDiscrete C ⥤ᵖ Cat` and `f : C → D`, the
family of `U`-cocartesian morphisms `(f, id) : (C, X) → (D, F(f)(X))` is a natural transformation `ι_C → ι_D ∘
F(f)` of functors `F(C) → ∫_C F` lying over `f`; hence under the isomorphisms `ι_C`, `ι_D` of §5.1.6 the functor
`F(f)` is a covariant transport functor `f_!` along `f` for the cocartesian fibration `∫_C F → C` (Part
CartesianFibrations §3.1, tags 023T, 019N), and the composition constraints of `F` are the canonical isomorphisms
`g_! ∘ f_! ≅ (g ∘ f)_!`.

*Needs:* §5.1.6, §5.1.8, §5.1.9; Part CartesianFibrations §3.1 (tags 023T, 019N).

### 5.2 Slice and coslice simplicial categories

For an object `X` of a simplicial category `C` there are two ways to form objects under `X`: the simplicial
category `C_{X/}`, whose morphisms are strictly commuting triangles, and the coslice `N^hc(C)_{X/}` of the
simplicial set `N^hc(C)`, whose edges are triangles commuting up to a specified homotopy. This section builds the
comparison and proves that it is an equivalence under a fibrancy hypothesis. Slices and coslices of simplicial sets
are Tau Ceti's `SSet.slice`, `SSet.coslice` with projections `SSet.slice.π`, `SSet.coslice.π`; cones are `SSet.join
K Δ[0]` and `SSet.join Δ[0] K`.

**5.2.1.** Define the slice simplicial category `C_{/X}` of a simplicial category `C` over an object `X` (Kerodon,
Constr. 5.5.1.1, tag 01Z6; Exerc. 5.5.1.2, tag 01Z7). Objects are pairs `(C, f)` with `C` an object of `C` and `f`
a vertex of `Hom_C(C, X)`. The morphism object `Hom_{C_{/X}}((C, f), (D, g))` is the simplicial subset of `Hom_C(C,
D)` consisting of the simplices `σ` whose image under postcomposition with `g`, `Hom_C(C, D) → Hom_C(C, X)`, is the
degenerate simplex on `f`; that is, the fiber over `f` of postcomposition with `g`. Identities and composition are
restricted from `C`, and the definition includes the verification that they restrict and are unital and
associative. API: the forgetful simplicial functor `C_{/X} → C`, `(C, f) ↦ C`, which is a monomorphism on morphism
objects; the underlying ordinary category of `C_{/X}` is the slice category (`CategoryTheory.Over`) of the
underlying category of `C` over `X` (Kerodon, Rem. 5.5.1.5, tag 01ZA); `Hom_{C_{/X}}((C, f), (X, id_X)) ≅ Δ[0]`;
for the constant simplicial category on an ordinary category the slice is the constant simplicial category on the
ordinary slice (Kerodon, Rem. 5.5.1.6, tag 01ZB); `(C^c)_{/X} = (C_{/X})^c`; a simplicial functor `F : C → D`
induces `C_{/X} → D_{/F(X)}`, functorially, and a full simplicial subcategory `C' ⊆ C` containing `X` gives the
full simplicial subcategory `C'_{/X} ⊆ C_{/X}` on the objects `(C, f)` with `C ∈ C'`; if postcomposition with `g`
is a Kan fibration (an isofibration of ∞-categories) and `Hom_C(C, D)` is a Kan complex (an ∞-category), then
`Hom_{C_{/X}}((C, f), (D, g))` is a Kan complex (an ∞-category); the comparison functor `h(C_{/X}) → (hC)_{/X}`,
`(C, f) ↦ (C, [f])`, exists and is in general not an equivalence (Kerodon, Warn. 5.5.1.7, tag 01ZC).

*Needs:* Mathlib `CategoryTheory.SimplicialCategory`, `CategoryTheory.Over`, `SSet.Subcomplex`; Tau Ceti
`TauCeti.SimplicialHomotopyCategory`; Part InfinityCategoryFoundations §1.0 (tags 00KE, 00K6, 00KZ).

**5.2.2.** Define the coslice simplicial category `C_{X/}` of a simplicial category `C` under an object `X`
(Kerodon, Var. 5.5.1.3, tag 01Z8; Exerc. 5.5.1.2, tag 01Z7). Objects are pairs `(C, f)` with `f` a vertex of
`Hom_C(X, C)`; `Hom_{C_{X/}}((C, f), (D, g))` is the fiber over `g` of precomposition with `f`, `Hom_C(C, D) →
Hom_C(X, D)`; identities and composition are restricted from `C`. API: there is an isomorphism of simplicial
categories `(C_{X/})ᵒᵖ ≅ (Cᵒᵖ)_{/X}`, the identity on objects and on morphism objects (Kerodon, Rem. 5.5.1.4, tag
01Z9), through which every item of the API of §5.2.1 is stated for coslices: the forgetful simplicial functor
`C_{X/} → C`, the underlying category `CategoryTheory.Under` (tag 01ZA), the case of a constant simplicial category
(tag 01ZB), `Hom_{C_{X/}}((X, id_X), (D, g)) ≅ Δ[0]`, conjugates, functoriality, full simplicial subcategories, the
fibrancy criterion (with precomposition with `f` in place of postcomposition with `g`) and the comparison
`h(C_{X/}) → (hC)_{X/}`.

*Needs:* §5.2.1; Mathlib `CategoryTheory.Under`, `CategoryTheory.EnrichedCategory.opposite`.

**5.2.3.** Define the left cone `C^◁` and the right cone `C^▷` of a simplicial category `C` (Kerodon, Not. 5.5.1.8,
tag 01ZD; Var. 5.5.1.9, tag 01ZE). The objects of `C^▷` are the objects of `C` and one further object, the cone
point `∞`; `Hom_{C^▷}(C, D) = Hom_C(C, D)` for `C, D ∈ C`, `Hom_{C^▷}(C, ∞) = Δ[0]` for every object `C` of `C^▷`,
and `Hom_{C^▷}(∞, D) = ∅` for `D ∈ C`; composition is that of `C` on objects of `C` and is otherwise the unique
possible map. `C^◁` is defined in the same way with a cone point `−∞` such that `Hom_{C^◁}(−∞, C) = Δ[0]` for every
object `C` and `Hom_{C^◁}(C, −∞) = ∅` for `C ∈ C`. API: the inclusions `C → C^◁`, `C → C^▷` are simplicial functors
inducing isomorphisms on morphism objects; `(C^◁)ᵒᵖ ≅ (Cᵒᵖ)^▷` (Kerodon, Rem. 5.5.1.10, tag 01ZF); the underlying
ordinary category of a cone is the cone of the underlying category, and the cone of a constant simplicial category
is constant (Kerodon, Rem. 5.5.1.11, tag 01ZG; Rem. 5.5.1.12, tag 01ZH); `h(C^◁) ≅ (hC)^◁` and `h(C^▷) ≅ (hC)^▷`
(Kerodon, Rem. 5.5.1.13, tag 01ZJ); `(C^c)^▷ = (C^▷)^c`; a simplicial functor `F : C → D` induces `F^◁ : C^◁ → D^◁`
and `F^▷ : C^▷ → D^▷` preserving cone points, functorially; a simplicial functor `C^▷ → D` is the same as a
simplicial functor `G : C → D`, an object `Y` of `D` and a family of vertices `f_C ∈ Hom_D(G(C), Y)` such that
postcomposition with `f_D` carries the image of `Hom_C(C, D) → Hom_D(G(C), G(D))` to the vertex `f_C`.

*Needs:* Mathlib `CategoryTheory.SimplicialCategory`; Part InfinityCategoryFoundations §1.0 (tags 00KE, 00K6,
00KZ); cones of ordinary categories from Part InfinityCategoryFoundations §4.2 (tag 0165).

**5.2.4.** Prove that for every simplicial category `C` there are isomorphisms of simplicial sets `N^hc(C^◁) ≅ Δ[0]
⋆ N^hc(C)` and `N^hc(C^▷) ≅ N^hc(C) ⋆ Δ[0]`, natural in `C`, uniquely determined by the requirements that they
restrict to the identity on `N^hc(C)` and preserve the cone points (Kerodon, Rem. 5.5.1.14, tag 01ZK). The route,
for the right cone: for a simplicial functor `F : Path[n] → C^▷` the set of `i` with `F(i) = ∞` is an upper segment
`{k + 1, …, n}`, because `Hom_{C^▷}(∞, D) = ∅` for `D ∈ C`; `F` restricts to a simplicial functor `Path[k] → C` and
is determined by it, because every morphism object with target `∞` is `Δ[0]`. This matches the description of an
`n`-simplex of `K ⋆ Δ[0]` as a `k`-simplex of `K` for some `−1 ≤ k ≤ n` (Tau Ceti `SSet.join`). The left cone
follows from Part InfinityCategoryFoundations §1.0 (the isomorphism `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`) and `(C^◁)ᵒᵖ ≅
(Cᵒᵖ)^▷`.

*Needs:* §5.2.3; Part InfinityCategoryFoundations §1.0 (tag 00KS, and the isomorphism `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`); Tau
Ceti `SSet.join` (`TauCeti/AlgebraicTopology/SimplicialSet/Join/Basic.lean`),
`TauCeti/AlgebraicTopology/SimplicialSet/Join/Op.lean`.

**5.2.5.** Construct the right cone contraction functor `V : (C_{/Y})^▷ → C` and the left cone contraction functor
`V' : (C_{X/})^◁ → C` for objects `X`, `Y` of a simplicial category `C` (Kerodon, Constr. 5.5.1.15, tag 01ZL). `V`
sends `(C, f)` to `C` and the cone point to `Y`; on `Hom((C, f), (D, g))` it is the inclusion into `Hom_C(C, D)`;
on `Hom((C, f), ∞) = Δ[0]` it is the vertex `f` of `Hom_C(C, Y)`. `V'` sends `(C, f)` to `C` and the cone point to
`X`, is the inclusion on `Hom((C, f), (D, g))`, and is the vertex `f` of `Hom_C(X, C)` on `Hom(−∞, (C, f)) = Δ[0]`.
API: `V` and `V'` restrict to the forgetful functors on `C_{/Y}` and `C_{X/}`; `V'` for `C` corresponds to `V` for
`Cᵒᵖ` under the isomorphisms of §5.2.2 and §5.2.3; both are natural in `C`.

*Needs:* §5.2.1, §5.2.2, §5.2.3.

**5.2.6.** Prove the universal property of the slice and coslice simplicial categories (Kerodon, Prop. 5.5.1.16,
tag 01ZM): for simplicial categories `C`, `D` and an object `Y` of `C`, the map `F ↦ V ∘ F^▷` is a bijection from
the simplicial functors `F : D → C_{/Y}` to the simplicial functors `G : D^▷ → C` carrying the cone point to `Y`;
for an object `X` of `C`, the map `F ↦ V' ∘ F^◁` is a bijection from the simplicial functors `D → C_{X/}` to the
simplicial functors `D^◁ → C` carrying the cone point to `X`. The route: given `G`, the functor `F` sends `D` to
`(G(D), f_D)` with `f_D` the image of `Δ[0] = Hom_{D^▷}(D, ∞)`, and is `G` on morphism objects; the description of
simplicial functors out of a cone in §5.2.3 shows that this lands in `C_{/Y}` and is the unique preimage.

*Needs:* §5.2.3, §5.2.5.

**5.2.7.** Construct the slice comparison morphism `c : N^hc(C_{/X}) → N^hc(C)_{/X}` and the coslice comparison
morphism `c' : N^hc(C_{X/}) → N^hc(C)_{X/}` for an object `X` of a simplicial category `C` (Kerodon, Constr. 5.5.1.17,
tag 01ZN): `c` corresponds, under the universal property of the slice of a simplicial set (Tau Ceti
`SSet.slice.homEquiv`), to the composite `N^hc(C_{/X}) ⋆ Δ[0] ≅ N^hc((C_{/X})^▷) → N^hc(C)` of the isomorphism of
§5.2.4 with `N^hc(V)`, which carries the cone point to `X`; `c'` is obtained in the same way from `V'` and
`SSet.coslice.homEquiv`. API: `c` and `c'` commute with the projections to `N^hc(C)` (the forgetful functor on one
side, `SSet.slice.π` and `SSet.coslice.π` on the other); they are natural in `C` and restrict to full simplicial
subcategories; `c'` for `C` is identified with the opposite of `c` for `Cᵒᵖ` under Part InfinityCategoryFoundations
§1.0 (the isomorphism `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`), the isomorphism `(C_{X/})ᵒᵖ ≅ (Cᵒᵖ)_{/X}` of §5.2.2 and Tau Ceti
`SSet.coslice.opSliceIso`; `c` and `c'` are bijective on vertices, both sides having the pairs `(C, f)` as vertices
(Kerodon, Warn. 5.5.1.19, tag 01ZQ); an edge of `N^hc(C)_{X/}` from `(C, f)` to `(D, g)` is a pair `(h, μ)` of a
morphism `h : C → D` and an edge `μ` of `Hom_C(X, D)` from `h ∘ f` to `g`, an edge of `N^hc(C)_{/X}` from `(C, f)` to
`(D, g)` is a pair `(h, μ)` with `μ` an edge of `Hom_C(C, X)` from `g ∘ h` to `f`, and in both cases the edge lies in
the image of the comparison morphism if and only if `μ` is degenerate (tag 01ZQ); `c` and `c'` are monomorphisms
(Kerodon, Exerc. 5.5.1.20, tag 01ZR), by the injectivity in §5.2.6 applied to `D = Path[n]`; for the constant
simplicial category on an ordinary category, `c` and `c'` are the isomorphisms `N(C_{/X}) ≅ N(C)_{/X}` and
`N(C_{X/}) ≅ N(C)_{X/}` (Kerodon, Ex. 5.5.1.18, tag 01ZP; Tau Ceti `CategoryTheory.nerve.cosliceIso`).

*Needs:* §5.2.2, §5.2.4, §5.2.5, §5.2.6; Part InfinityCategoryFoundations §1.0 (tags 00KS, 00K6, 00KZ, and the
isomorphism `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ`); Tau Ceti `SSet.slice`, `SSet.coslice`, `SSet.slice.homEquiv`,
`SSet.coslice.homEquiv`, `SSet.coslice.opSliceIso`, `CategoryTheory.nerve.cosliceIso`; Part
InfinityCategoryFoundations §5.5 (tag 0183).

**5.2.8.** Prove (Kerodon, Prop. 5.5.1.22, tag 01ZT): let `C` be a locally Kan simplicial category, `X` an object of
`C`, and `E` a full simplicial subcategory of `C_{X/}` such that for every pair of objects `(Y, f)`, `(Z, g)` of `E`
precomposition with `f`, `Hom_C(Y, Z) → Hom_C(X, Z)`, is a Kan fibration. Then `N^hc(E)` is an ∞-category and the
restriction `N^hc(E) → N^hc(C)_{X/}` of the coslice comparison morphism is a fully faithful functor of ∞-categories.
Dually, if `E` is a full simplicial subcategory of `C_{/X}` such that for every pair of objects `(Y, f)`, `(Z, g)`
of `E` postcomposition with `g`, `Hom_C(Y, Z) → Hom_C(Y, X)`, is a Kan fibration, then `N^hc(E)` is an ∞-category
and `N^hc(E) → N^hc(C)_{/X}` is fully faithful. The route (Kerodon's proof): the morphism objects of `E` are fibers
of Kan fibrations between Kan complexes, so `N^hc(E)` is an ∞-category by Part InfinityCategoryFoundations §1.0 (tag
00KS). Fix `(Y, f)`, `(Z, g)` in `E`. By Part InfinityCategoryFoundations §10.4 (tag 01L5) it suffices to show that
`c'` induces a homotopy equivalence `ρ` of left-pinched morphism spaces. Let `Q` be the fiber over `Z` of
`N^hc(C)_{f/} → N^hc(C)`, where `f` is regarded as an edge. Restriction to the target of `f` is a trivial Kan
fibration `π : Q → Hom^L_{N^hc(C)}(Y, Z)` (Tau Ceti `SSet.coslice.rlp_restrictionMap`, tag 01C1, and
`SSet.coslice.rlp_map_of_rightAnodyneExtensions`), and restriction to the source is a left fibration
`π' : Q → Hom^L_{N^hc(C)}(X, Z)` with Kan target, hence a Kan fibration (Part InfinityCategoryFoundations §7.2, tag
01NV). Extending the simplicial functor `Path[{y} ⋆ [n]] → C` attached to an `n`-simplex `σ` of `Hom_C(Y, Z)` by the
comparison construction of Part InfinityCategoryFoundations §10.5 (tag 01LD) to `Path[{x} ⋆ {y} ⋆ [n]]`, by sending
`x` to `X` and using precomposition with `f`, defines `λ : Hom_C(Y, Z) → Q` with `π ∘ λ = θ_{Y,Z}`, so `λ` is a
homotopy equivalence by Part InfinityCategoryFoundations §10.5 (tag 01LE). The squares expressing
`Hom_E((Y, f), (Z, g))` as the fiber of precomposition with `f` over `g`, and `Hom^L_{N^hc(C)_{X/}}((Y, f), (Z, g))`
as the fiber of `π'` over `g`, are pullbacks along Kan fibrations, hence homotopy pullback squares; the maps `λ`,
`θ_{X,Z}` and the identity of `{g}` between them are homotopy equivalences, so `ρ ∘ θ` is a homotopy equivalence (Part
InfinityCategoryFoundations §2.1, tags 010U, 0111), and `θ` is one, so `ρ` is one. The dual statement follows from
the first applied to `Cᵒᵖ`, using §5.2.2, the compatibility of `c` and `c'` in §5.2.7 and the isomorphism
`N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ` of Part InfinityCategoryFoundations §1.0. Fully faithful functors are those of Part
InfinityCategoryFoundations §12.1 (tag 01JH); Tau Ceti's `SSet.IsFullyFaithful` is stated with right-pinched
morphism spaces (`SSet.rightMappingSpace`), and the left-pinched morphism space is `SSet.leftMappingSpace` with
`SSet.leftMappingSpace.cosliceFiberIso`.

*Needs:* §5.2.2, §5.2.7; Part InfinityCategoryFoundations §1.0 (tag 00KS, and the isomorphism `N^hc(Cᵒᵖ) ≅
N^hc(C)ᵒᵖ`), §2.1 (tags 010U, 0111), §7.2 (tag 01NV), §10.4 (tags 01KX, 01L0, 01L5), §10.5
(tags 01LD, 01LE), §12.1 (tag 01JH); Tau Ceti `SSet.leftMappingSpace`, `SSet.coslice.leftFibration_map`,
`SSet.coslice.rlp_restrictionMap`, `SSet.coslice.rlp_map_of_rightAnodyneExtensions`.

**5.2.9.** Prove (Kerodon, Thm 5.5.1.21, tag 01ZS): let `C` be a locally Kan simplicial category and `X` an object
of `C` such that for every morphism `f : X → Y` and every object `Z` precomposition with `f`,
`Hom_C(Y, Z) → Hom_C(X, Z)`, is a Kan fibration. Then the coslice comparison morphism
`c' : N^hc(C_{X/}) → N^hc(C)_{X/}` is an equivalence of ∞-categories. Dually, if for every morphism `g : Z → X` and
every object `Y` postcomposition with `g`, `Hom_C(Y, Z) → Hom_C(Y, X)`, is a Kan fibration, then the slice comparison
morphism `c : N^hc(C_{/X}) → N^hc(C)_{/X}` is an equivalence of ∞-categories. The route: §5.2.8 with `E` the whole
coslice (slice) simplicial category gives full faithfulness; `c'` and `c` are bijective on vertices (§5.2.7), hence
essentially surjective; conclude by Part InfinityCategoryFoundations §12.3 (tag 01JX).

*Needs:* §5.2.7, §5.2.8; Part InfinityCategoryFoundations §7.3 (tag 01DY), §12.1 (tag 01JQ), §12.3 (tag 01JX).

**5.2.10.** Prove (HTT, Lemma 6.1.3.13, p. 549; Kerodon, Ex. 5.5.1.23, tag 05Q0): let `A` be a simplicial model
category (ModelCategoryTheory, Part MonoidalModelCategories §3.1.1), `A°` its full simplicial subcategory of
fibrant-cofibrant objects, `Z` an object of `A°`, and `(A_{/Z})°` the full simplicial subcategory of the slice
simplicial category `A_{/Z}` (§5.2.1) spanned by the pairs `(Y, f)` with `Y` cofibrant and `f : Y → Z` a fibration.
Then the restriction `N^hc((A_{/Z})°) → N^hc(A°)_{/Z}` of the slice comparison morphism of `A°` is an equivalence of
∞-categories. In the case of `SSet.{u}` with the Kan–Quillen model structure (ModelCategoryTheory, Part KanQuillen
§1.2.1) and `X` a Kan complex, `(A_{/X})°` is the full simplicial subcategory `KFib(X)` of `Kan_{/X}` spanned by the
Kan fibrations `Y → X`, and the statement is that `N^hc(KFib(X)) → 𝒮_{/X}` is an equivalence of ∞-categories. The
route: `A°` is locally Kan, and for objects `(Y, f)`, `(W, g)` of `(A_{/Z})°` postcomposition with the fibration `g`,
`Hom_A(Y, W) → Hom_A(Y, Z)`, is a Kan fibration because `Y` is cofibrant (the pullback-power axiom of a simplicial
model category; for `SSet`, Mathlib's `SSet.fibration_pullbackObjObjπ`, Kerodon, Cor. 3.1.3.2, tag 00TL, as recorded
in Part InfinityCategoryFoundations §1.1); so the dual form of §5.2.8 gives full faithfulness. For essential
surjectivity, a vertex of `N^hc(A°)_{/Z}` is a morphism `f : Y → Z` with `Y` fibrant-cofibrant; factor `f` as a
trivial cofibration `e : Y → Y'` followed by a fibration `f' : Y' → Z` (for `SSet`, Part InfinityCategoryFoundations
§1.1, tag 00UV); then `(Y', f')` lies in `(A_{/Z})°`, `e` is a weak equivalence between fibrant-cofibrant objects,
hence a simplicial homotopy equivalence and so an isomorphism of `hA° ≅ hN^hc(A°)` (Part InfinityCategoryFoundations
§1.0, tag 00M4), that is of `N^hc(A°)`, and the strictly commuting triangle is an edge of `N^hc(A°)_{/Z}` from
`(Y, f)` to `(Y', f')` lying over `e`; it is an isomorphism because the right fibration `N^hc(A°)_{/Z} → N^hc(A°)` is
conservative (Part InfinityCategoryFoundations §7.1, tag 019K). Conclude by Part InfinityCategoryFoundations §12.3
(tag 01JX).

*Needs:* §5.2.1, §5.2.7, §5.2.8; ModelCategoryTheory, Part MonoidalModelCategories §3.1.1, §5.1.4 (simplicial model
categories: fibrant-cofibrant objects form a locally Kan simplicial category, the pullback-power axiom, weak
equivalences between fibrant-cofibrant objects are simplicial homotopy equivalences); ModelCategoryTheory, Part
KanQuillen §1.2.1, §2.3.2; Part InfinityCategoryFoundations §1.0 (tag 00M4), §1.1 (tags 00UV, 00TZ), §7.1 (tag
019K), §12.3 (tag 01JX); Mathlib `SSet.fibration_pullbackObjObjπ` (Kerodon, tag 00TL); Tau Ceti
`SSet.slice.rightFibration_map`, `SSet.coslice.leftFibration_map` (tag 018K), `SSet.slice.rightFibration_π`.

### 5.3 Coslice comparisons for pointed spaces and pointed ∞-categories

This section applies the coslice comparison theorem (§5.2.9) to the simplicial categories of pointed Kan complexes
and of ∞-categories with a chosen object. It identifies the fibers and the enriched homotopy transport of the left
fibration `𝒮_* → 𝒮` (§5.3.1, §5.3.2), proves that `N^hc(Kan_*) → 𝒮_*` and `N^hc(QCat_*) → QC_*` are equivalences of
∞-categories (§5.3.4, §5.3.7), and deduces from the first the full embeddings of pointed sets and of groups into
`𝒮_*` (§5.3.5) and the comparison with pointed topological spaces (§5.3.6). §5.4 uses §5.3.5 for set-valued functors.

**5.3.1.** Construct the fiber comparison (Kerodon, Rem. 5.5.2.5, tag 02S1): for a Kan complex `X` the map `θ_X :
X = Hom_Kan(Δ[0], X) → Hom^L_𝒮(Δ[0], X) = {X} ×_𝒮 𝒮_*` of Part InfinityCategoryFoundations §10.5 (tag 01LD), and
prove that it is a homotopy equivalence of Kan complexes, bijective on vertices and edges, natural in `X` for maps
of Kan complexes. The route: Part InfinityCategoryFoundations §10.5 (tag 01LE).

*Needs:* §3.2.5; Part InfinityCategoryFoundations §10.5 (tags 01LD, 01LE).

**5.3.2.** Prove (Kerodon, Prop. 5.5.2.6, tag 02S2; Rem. 5.5.2.7, tag 02S3): the enriched homotopy transport
representation `hTr_{𝒮_*/𝒮} : h𝒮 → hKan` of the left fibration `𝒮_* → 𝒮` (Part CartesianFibrations §7.3, tag 02RW)
is inverse, up to isomorphism of `hKan`-enriched functors, to the isomorphism `hKan ≅ h𝒮`; the isomorphism from the
identity of `hKan` to the composite `hKan ≅ h𝒮 → hKan` is given at `X` by the class of `θ_X`. In particular
`hTr_{𝒮_*/𝒮}` is an equivalence of `hKan`-enriched categories. The route: §2.2.3 for the locally Kan simplicial
category `Kan` and the object `Δ[0]`, with `Hom_Kan(Δ[0], X) = X`.

*Needs:* §3.2.5, §5.3.1, §2.2.3; Part InfinityCategoryFoundations §1.1 (tag 00U0); Part CartesianFibrations §7.3
(tag 02RW).

**5.3.3.** Define the simplicial category `Kan_*` of pointed Kan complexes as the coslice simplicial category
`Kan_{Δ[0]/}` of §5.2.2 (Kerodon, §5.5.2, before Prop. 5.5.2.8, tag 0200; the API is proved here): objects are pointed
Kan complexes (Part InfinityCategoryFoundations §1.2, tag 00V5) and
`Hom_{Kan_*}((X, x), (Y, y)) = Fun(X, Y) ×_{Fun({x}, Y)} {y}`. API: `Kan_*` is locally Kan; it is isomorphic, as a
simplicial category, to the full simplicial subcategory of Tau Ceti's `TauCeti.PointedSSet` (with
`TauCeti.PointedSSet.enrichedCategory`) spanned by the pointed Kan complexes; its homotopy category is the homotopy
category `hKan_*` of pointed Kan complexes (Part InfinityCategoryFoundations §1.2, tag 00VE).

*Needs:* §5.2.2; Mathlib `SSet.fibration_pullbackObjObjπ` (Kerodon, Cor. 3.1.3.3, tag 00TM); Part
InfinityCategoryFoundations §1.2 (tags 00V5, 00VE); Tau Ceti `TauCeti.PointedSSet`, `TauCeti.PointedSSet.basedMaps`,
`TauCeti.PointedSSet.enrichedCategory` (`TauCeti/AlgebraicTopology/SimplicialSet/Pointed/`).

**5.3.4.** Prove (Kerodon, Prop. 5.5.2.8, tag 0200; Warning 5.5.2.9, tag 0201; Cor. 5.5.2.10, tag 0202): the coslice
comparison functor `N^hc(Kan_*) → 𝒮_*` of §5.2.7 is an equivalence of ∞-categories; it is bijective on vertices; an
edge `(f, h)` of `𝒮_*` lies in its image if and only if `h` is degenerate; and it induces an isomorphism of homotopy
categories `hKan_* ≅ h𝒮_*`. The route: §5.2.9, whose hypothesis holds because restriction `Fun(Y, Z) → Fun(X, Z)`
along any map of Kan complexes `X = Δ[0] → Y` is a Kan fibration (Mathlib's `SSet.fibration_pullbackObjObjπ`, Kerodon,
Cor. 3.1.3.3, tag 00TM, as recorded in Part InfinityCategoryFoundations §1.1); for the homotopy categories use
`h N^hc(Kan_*) ≅ hKan_*` (Part InfinityCategoryFoundations §1.0, tag 00M4) and bijectivity on vertices.

*Needs:* §5.2.7, §5.2.9, §3.2.5, §5.3.3; Part InfinityCategoryFoundations §1.0 (tag 00M4); Mathlib
`SSet.fibration_pullbackObjObjπ` (Kerodon, Cor. 3.1.3.3, tag 00TM).

**5.3.5.** Prove (Kerodon, Ex. 5.5.2.12, tag 0204; Prop. 5.5.2.13, tag 0205): (a) the functor `N(Set_*) → 𝒮_*`
sending a pointed set to the constant pointed simplicial set, composed from the simplicial functor from the constant
simplicial category on pointed sets to `Kan_*` and the functor of §5.3.4, is fully faithful, and it is an
isomorphism onto the full subcategory spanned by the `(X, x)` with `X` constant, so that its essential image
consists of the `(X, x)` with `X` homotopy discrete; (b) the functor `N(Group) → 𝒮_*`, `G ↦ (B G, pt)`, with `B G`
the nerve of the one-object category of `G`, is fully faithful. The route: by §5.3.4 and Part
InfinityCategoryFoundations §12.4 (tag 01Q1) it suffices that the simplicial functors to `Kan_*` induce homotopy
equivalences on morphism objects; for (a) `Hom_{Kan_*}` between constant simplicial sets is the constant simplicial
set of pointed maps (Part InfinityCategoryFoundations §1.1, tag 01Z2); for (b) `Hom_{Kan_*}(B G, B H)` is the nerve
of the category of functors `BG ⥤ BH` with natural transformations whose component is the identity, which is
discrete with objects the group homomorphisms `G → H` (Part InfinityCategoryFoundations §1.0.10, tag 0062).

*Needs:* §5.3.3, §5.3.4; Part InfinityCategoryFoundations §1.0.10, §1.0 (tag 00KZ), §1.1 (tag 01Z2), §12.4 (tag
01Q1); Mathlib `CategoryTheory.nerve`, `CategoryTheory.SingleObj`.

**5.3.6.** Construct the comparison with pointed topological spaces (Kerodon, Rem. 5.5.2.14, tag 0206). Let `Top_*`
be the simplicial category of pointed topological spaces, with `n`-simplices of `Hom_{Top_*}((X, x), (Y, y))` the
continuous maps `|Δ[n]| × X → Y` constant at `y` on `|Δ[n]| × {x}`. Geometric realization is a simplicial functor
`Kan_* → Top_*`, and the induced functor `N^hc(Kan_*) → N^hc(Top_*)` is fully faithful; composing with a homotopy
inverse of §5.3.4 gives a fully faithful functor `𝒮_* → N^hc(Top_*)`. The route: `Hom_{Top_*}` is the fiber of the
evaluation Kan fibration `Hom_Top(|X|, |Y|) → Sing |Y|` over `y`, `Hom_{Kan_*}` the fiber of `Fun(X, Y) → Y`, and
the comparison of total spaces and of bases are homotopy equivalences (Part InfinityCategoryFoundations §6.2, tag
0149), hence so is the map of fibers; conclude by Part InfinityCategoryFoundations §12.4 (tag 01Q1). API: a pointed
space in the essential image has the homotopy type of a CW complex, since `|X|` has (Kerodon, Exerc. 5.5.2.15, tag
0207, characterizes the essential image).

*Needs:* §5.3.3, §5.3.4; Part InfinityCategoryFoundations §6.2 (tag 0149), §12.4 (tag 01Q1), §2.1 (tag 010U).

**5.3.7.** Prove (Kerodon, Prop. 5.5.5.6, tag 020Y; Warning 5.5.5.7, tag 020Z): let `QCat_* = QCat_{Δ[0]/}` be the
coslice simplicial category of §5.2.2. The coslice comparison functor `N^hc(QCat_*) → QC_*` of §5.2.7 is an
equivalence of ∞-categories; it is bijective on vertices, and an edge `(F, α)` of `QC_*` lies in its image if and
only if `α` is degenerate. The route: §5.2.9; the hypothesis holds because for an object `c` of `C` the restriction
`Fun(C, D) → Fun({c}, D)` is an isofibration (Part InfinityCategoryFoundations §7.2, tag 01F3), so it induces a Kan
fibration on cores (Part InfinityCategoryFoundations §7.2, tag 01EZ).

*Needs:* §5.2.2, §5.2.7, §5.2.9, §3.2.6; Part InfinityCategoryFoundations §7.2 (tags 01EZ, 01F3).

### 5.4 Set-valued functors

`N(Set) ⊆ N^hc(Set_Δ)` is the nerve of the category of sets in `Type u`, each set regarded as a constant
simplicial set; the notation is that of §4.1.

**5.4.1.** Prove (Kerodon, Example 5.6.2.8, tag 026R): let `N(Set) ⊆ N^hc(Set_Δ)` be the nerve of the category of
sets in `Type u`, embedded by regarding a set as a constant simplicial set. For `F : C → N(Set)`, corresponding to
a functor `hF : hC → Set`, there is a canonical isomorphism of simplicial sets `∫_C F ≅ C ×_{N(hC)} N(∫_{hC} hF)`
over `C`, where `∫_{hC} hF` is `hF.Elements`; in particular `∫_C F → C` is a left covering map. The route: the
coslice `N^hc(Set_Δ)_{Δ[0]/}` restricts over `N(Set)` to the nerve of the category of pointed sets (§5.3.5, tag 0204),
and `N(Set_*) → N(Set)` is the nerve of the category of elements of the identity functor (Part CartesianFibrations
§7.1, tag 01QD).

*Needs:* §4.1.1, §5.3.5 (tag 0204); Part CartesianFibrations §7.1 (tags 01Q8, 01QD); Part
InfinityCategoryFoundations §5.3 (tag 022N); Mathlib `SSet.hoFunctor`, `CategoryTheory.Functor.Elements`.

**5.4.2.** Prove (Kerodon, Example 5.6.5.4, tag 028Z): let `U : E → C` be a left covering map of simplicial sets
with small fibers and let `Tr_{E/C} : C → N(Set) ⊆ QC` be the morphism corresponding to its homotopy transport
representation `hTr_{E/C} : hC → Set` (Part CartesianFibrations §3.3, tag 0358). Then there is a canonical
isomorphism of simplicial sets `E ≅ ∫_C Tr_{E/C}` over `C`, which exhibits `Tr_{E/C}` as a covariant transport
representation of `U`. The route: §5.4.1 and Part CartesianFibrations §7.2 (tag 027V).

*Needs:* §4.2.1, §5.4.1; Part CartesianFibrations §3.3 (tag 0358), §7.2 (tag 027V).

### 5.5 Comparison with the Grothendieck construction and Grothendieck's theorem

For an ordinary category `C` and a functor of ∞-categories `F : N(C) → QC`, composition with the functor `𝐐𝐂 →
N^D(Cat)`, `D ↦ hD` (§3.1, tag 025K), and the classification of maps into a Duskin nerve (§1.0.3, tag 00AX) give a
strictly unitary pseudofunctor `hF : LocallyDiscrete C ⥤ᵖ Cat` with `hF(C) = h(F(C))`, whose composition constraints
are the homotopy classes of the natural isomorphisms `F(g) ∘ F(f) → F(g ∘ f)` attached by `F` to the 2-simplices of
`N(C)`. In the other direction a strictly unitary pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat` has a Duskin nerve
`N^D(F) : N(C) → N^D(Pith(Cat)) ⊆ QC`, `C ↦ N(F(C))` (§3.1, tag 020H), and `h N^D(F) ≅ F`, through the counit `h
N(D) ≅ D`.

**5.5.1.** Prove (Kerodon, Prop. 5.6.3.1, tag 0274): for a category `C` and a functor of ∞-categories `F : N(C) → QC`
there is a unique functor of ∞-categories `T : ∫_{N(C)} F → N(∫_C hF)` over `N(C)` which is the identity on vertices
`(C, X)` and sends an edge `(f, u)` to `(f, [u])`, where `[u]` is the homotopy class of `u` in `h(F(D))`; and `T`
exhibits `∫_C hF` as the homotopy category of `∫_{N(C)} F`, so that it induces an isomorphism of categories
`h(∫_{N(C)} F) ≅ ∫_C hF`. The route: a map to a nerve is determined by its effect on edges and exists when
degenerate edges go to identities (strict unitality of `hF`) and every 2-simplex goes to a commutative triangle,
which is read off from the square `θ` of §4.1.1. `T` is bijective on objects and surjective on morphisms; if `(f,
u)` and `(f, u')` have the same image, a homotopy `Δ[1] × Δ[1] → F(D)` from `u` to `u'` gives by §4.1.1 a 2-simplex
of `∫_{N(C)} F` which is a homotopy between them.

*Needs:* §1.0.3 (tag 00AX), §3.1 (tag 025K), §4.1.1, §4.1.2, §5.1; Part InfinityCategoryFoundations §4.3 (tag
009U); Mathlib `SSet.hoFunctor`.

**5.5.2.** Prove (Kerodon, Prop. 5.6.3.2, tag 0275): for a simplicial set `C` and a morphism `F : C → N(Set)`,
corresponding to `hF : hC → Set`, the isomorphism `∫_C F ≅ C ×_{N(hC)} N(∫_{hC} hF)` of §5.4.1 induces an
isomorphism of categories `h(∫_C F) ≅ ∫_{hC} hF`. The route: factor `C → N(hC)` as an inner anodyne map `C → C'`
followed by an inner fibration (small object argument), extend `F` to `C'`, and use that `∫_C F → ∫_{C'} F'` is a
categorical equivalence bijective on vertices (Part CartesianFibrations §6.1, tag 025H) to reduce to `C` an
∞-category. Then `∫_C F → N(∫_{hC} hF)` is bijective on vertices and on morphism spaces is a pullback of `Hom_C(X,
Y) → π_0 Hom_C(X, Y)`, whose fibers are connected.

*Needs:* §5.4.1; Part CartesianFibrations §6.1 (tag 025H); Part InfinityCategoryFoundations §5.2 (tag 01BP);
ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2.

**5.5.3.** Prove (Kerodon, Cor. 5.6.3.3, tag 027Y): a morphism of simplicial sets `U : E → C` is a left covering
map (Part InfinityCategoryFoundations §5.3, tag 022N) if and only if (1) the functor `hU : hE → hC` is a left
covering functor (tag 01QH), that is a discrete opfibration, and (2) the square formed by `U`, `N(hU)` and the
units `E → N(hE)`, `C → N(hC)` is a pullback. The route: sufficiency by Part InfinityCategoryFoundations §5.3 (tags
022V, 022W); for necessity write `E ≅ ∫_C F` with `F : C → N(Set)` (Part CartesianFibrations §7.2, tag 027X) and
apply §5.5.2 and §5.4.1. The dual statement for right covering maps follows by passing to opposites.

*Needs:* §5.5.2, §5.4.1; Part InfinityCategoryFoundations §4.1 (tag 01QH), §5.3 (tags 022N, 022V, 022W); Part
CartesianFibrations §7.1 (tag 01QP), §7.2 (tag 027X).

**5.5.4.** Prove (Kerodon, Prop. 5.6.3.4, tag 0276; Remark 5.6.2.5, tag 026N): for a category `C` and a strictly
unitary pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat`, the comparison map `T : ∫_{N(C)} N^D(F) → N(∫_C F)` of §5.5.1
is an isomorphism of simplicial sets. The route: by §5.5.1 it suffices that `∫_{N(C)} N^D(F)` is the nerve of a
category, that is that `∫_{N(C)} N^D(F) → N(C)` has unique lifts against inner horns (Part
InfinityCategoryFoundations §5.3, tag 022G). For `Λ[2, 1]` the lift is the unique `w` with `w ∘ μ(X) = v ∘ F(g)(u)`.
For `n ≥ 3` existence holds by §4.1.2 and uniqueness because the lifting problem is a problem of extending `Λ[n+1,
i+1] → N^D(Cat)` to `Δ[n+1]` (Tau Ceti `SSet.join.preimage_unionJoin_horn_boundary`, tag 018N), and a simplex of a
Duskin nerve is determined by its 2-skeleton (Part InfinityCategoryFoundations §4.3, tag 00A2).

*Needs:* §3.1 (tags 020H, 020R), §4.1.2, §5.5.1; Part InfinityCategoryFoundations §5.3 (tag 022G), §4.3 (tags
009U, 00A2); Tau Ceti `SSet.join.preimage_unionJoin_horn_boundary`.

**5.5.5.** Prove (Kerodon, Cor. 5.6.3.5, tag 0278): if `F : C → QC` factors through the full subcategory
`N^D(Pith(Cat)) ⊆ QC` of nerves of small categories, then `∫_C F → C` is an inner covering map of simplicial sets
(Part InfinityCategoryFoundations §5.3, tag 0227). The route: inner covering maps are detected on simplices of the
base (tag 022H), and over `Δ[n]` the claim is §5.5.4 together with tag 022G. In the language of Part
InfinityCategoryFoundations §13.2 (tag 05BP) the fibration is 1-categorical. For `n ≥ 2` the corresponding
statement fails: if every `F(C)` is an `n`-category the fibration `∫_C F → C` need not be `n`-categorical, although
it is `(n+1)`-faithful when `C` is an ∞-category (Kerodon, Warning 5.6.3.6, tag 05DZ; Part CartesianFibrations
§2.1, tag 05DW).

*Needs:* §5.5.4; Part InfinityCategoryFoundations §5.3 (tags 0227, 022G, 022H), §13.2 (tag 05BP); Part
CartesianFibrations §2.1 (tag 05DW).

**5.5.6.** Prove (Kerodon, Prop. 5.6.5.20, tag 029A): for a morphism of simplicial sets `U : E → C` the following
are equivalent: (1) `U` is an inner covering map and a cocartesian fibration, and every fiber of `U` is small; (2)
there are a morphism `F : C → N^D(Pith(Cat)) ⊆ QC` and an isomorphism `E ≅ ∫_C F` of simplicial sets over `C`. The
route: (2) ⇒ (1) by §5.5.5 and §4.1.2. For (1) ⇒ (2) each fiber is the nerve of a small category `F_0(C)`; this
defines `F_0` on `sk_0(C)` with an isomorphism `G_0 : sk_0(C) ×_C E ≅ ∫ F_0` by §5.5.4; extend by §4.3.8 to `F` and
an equivalence `G : E → ∫_C F` of cocartesian fibrations, where `F` lands in the full subcategory `N^D(Pith(Cat))`.
Over each simplex `Δ[n] → C` both sides are nerves of categories and `G` is an equivalence of categories bijective
on objects, hence an isomorphism.

*Needs:* §5.5.4, §5.5.5, §4.1.2, §4.3.8; Part InfinityCategoryFoundations §5.3 (tags 0227, 0229, 022G); Part
CartesianFibrations §2.3 (tag 0287).

**5.5.7.** Prove Grothendieck's theorem (Kerodon, Cor. 5.6.5.21, tag 01SU; Remark 5.6.1.18, tag 025U): for a
functor `U : E ⥤ C` between categories the following are equivalent: (1) `U` is a cocartesian fibration of
categories and every fiber of `U` is a small category; (2) there are a pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat`
and an isomorphism of categories `∫_C F ≅ E` whose composite with `U` is the forgetful functor. The pseudofunctor
may be taken strictly unitary. The dual statement holds for cartesian fibrations and `∫^C F` with `F :
LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat`, by §5.1.1. The route: (2) ⇒ (1) is §5.1.9. For (1) ⇒ (2), `N(U)` is a cocartesian
fibration and an inner covering map, so §5.5.6 gives `F' : N(C) → N^D(Pith(Cat))` and `∫_{N(C)} F' ≅ N(E)`;
`F' = N^D(F)` for a unique strictly unitary pseudofunctor `F` (§1.0.2, §1.0.3; tags 00AU, 00AX), and
`∫_{N(C)} N^D(F) ≅ N(∫_C F)` by §5.5.4; the nerve is fully faithful.

Most of the cartesian form is in the libraries. For `U` fibered with a cleavage `L` (Tau Ceti
`CategoryTheory.Functor.IsPreFibered.cleavage`), Tau Ceti's `CategoryTheory.Functor.Cleavage.pseudofunctor` sends `S`
to the fiber of `U` over `S`, and `CategoryTheory.Functor.Cleavage.fromCoGrothendieck` is a functor from `∫^C` of
that pseudofunctor to `E` which is an equivalence of categories (its `IsEquivalence` instance) and whose composite
with `U` is the forgetful functor (`CategoryTheory.Functor.Cleavage.fromCoGrothendieck_comp_eq_forget`); conversely
`∫^C F → C` is fibered by Mathlib's instance `IsFibered (CoGrothendieck.forget F)`. The cartesian form of this target
adds two things: the isomorphism in place of the equivalence, which holds because an object of `∫^C` of the
pseudofunctor of `L` is a pair `(S, X)` with `U(X) = S`, so that `fromCoGrothendieck` is bijective on objects as well
as fully faithful; and the invariance of `IsFibered` under an isomorphism over `C`. The cocartesian form stated above
follows from the cartesian one through §5.1.1 and Tau Ceti's opposite duality
`CategoryTheory.Functor.IsFibered.op_iff_exists_isStronglyCocartesian`: `U.op` is fibered if and only if every
morphism `U(X) → D` of `C` has a strongly cocartesian lift with source `X`.

In `Suggested.lean`: the cartesian form, with Mathlib's `Functor.IsFibered` and `Pseudofunctor.CoGrothendieck`, as
`isFibered_iff_exists_coGrothendieck`; the isomorphism over `C` is a pair of mutually inverse functors `G`, `H`
with `G ⋙ U = Pseudofunctor.CoGrothendieck.forget F`, and the smallness of the fibers is built into the universes.
The cartesian form is the one prototyped because Mathlib has a class for it, `Functor.IsFibered`; the cocartesian
form is stated, as in §5.1.9, by the existence of strongly cocartesian lifts (`Functor.IsStronglyCocartesian`).

*Needs:* §1.0.2, §1.0.3, §5.1.1, §5.1.9, §5.5.4, §5.5.6; Part CartesianFibrations §1.3 (tag 01UB); Part
InfinityCategoryFoundations §5.3 (tag 022G); Tau Ceti `CategoryTheory.Functor.IsPreFibered.cleavage`,
`CategoryTheory.Functor.Cleavage.pseudofunctor`, `CategoryTheory.Functor.Cleavage.fromCoGrothendieck`,
`CategoryTheory.Functor.Cleavage.fromCoGrothendieck_comp_eq_forget`,
`CategoryTheory.Functor.IsFibered.op_iff_exists_isStronglyCocartesian`.

**5.5.8.** Prove (Kerodon, Cor. 5.6.5.22, tag 01SZ; HTT, Example 2.1.1.2, p. 56): for a functor `U : E ⥤ C`
between categories the following are equivalent: (1) `U` is an opfibration in groupoids (tag 015A) and every fiber
of `U` is a small groupoid; (2) there are a pseudofunctor `F : LocallyDiscrete C ⥤ᵖ Cat` with values in groupoids
and an isomorphism of categories `∫_C F ≅ E` over `C`. The route: §5.5.7 and the fact that a functor is an
opfibration in groupoids if and only if it is a cocartesian fibration whose fibers are groupoids (Kerodon, Exercise
5.0.0.6, tag 023F), which follows from §5.1.8. For the dual statement, about fibrations in groupoids and `∫^C F`,
Tau Ceti has the two facts it needs beyond §5.5.7: a fibered `U` with a cleavage `L` is fibered in groupoids
(Tau Ceti's `CategoryTheory.Functor.IsFiberedInGroupoids`) if and only if the pseudofunctor of `L` takes groupoid
values (`CategoryTheory.Functor.Cleavage.isFiberedInGroupoids_iff_isGroupoid_pseudofunctor_obj`), and `∫^C F → C`
is fibered in groupoids when every `F(S)` is a groupoid
(`CategoryTheory.Pseudofunctor.CoGrothendieck.isFiberedInGroupoids_forget`). This target adds the cocartesian form
and, as §5.5.7 does, the isomorphism in place of the equivalence.

*Needs:* §5.5.7, §5.1.8; Part InfinityCategoryFoundations §4.1 (tag 015A).

### 5.6 Rectification of diagrams of ∞-categories

This section proves that every functor from the nerve of a small category to `QC` comes from a strictly commutative
diagram of ∞-categories, by comparing the universality theorem (§4.3.11) with the classification of cocartesian
fibrations over the nerve of a category by the weighted nerve.

**5.6.1.** Prove the rectification theorem (Kerodon, Cor. 5.6.5.18, tag 0387; Remark 5.6.5.19, tag 0388): for a small
category `C`, so that `N(C)` lies in `SSet.{u}`, the homotopy coherent nerve `G ↦ N^hc(G)` induces a bijection from
the set of functors `C ⥤ SSet.{u}` with values in ∞-categories, modulo the equivalence relation generated by levelwise
categorical equivalences, to the set of isomorphism classes of objects of `Fun(N(C), QC)`. In particular every
`F : N(C) → QC` is isomorphic to `N^hc(G)` for a strictly commutative diagram `G`. The route: by §4.2.4 the map
`G ↦ [N^hc(G)]` is the composite of three maps: the bijection `G ↦ N^G(C)` onto equivalence classes of cocartesian
fibrations `E → N(C)` with `E` in `SSet.{u}` (Part CartesianFibrations §4.3, tag 037P); the map induced by
`SSet.uliftFunctor` to equivalence classes of essentially small cocartesian fibrations over `N(C)` in `SSet.{u+1}`;
and the inverse of the bijection of §4.3.11. The middle map is injective because `SSet.uliftFunctor` is fully faithful
and preserves finite products, so that it preserves and reflects equivalences over `N(C)`. It is surjective because,
by §4.3.11, every essentially small cocartesian fibration over `N(C)` is equivalent to `∫_{N(C)} F → N(C)` for some
`F : N(C) → QC`, and by the description of simplices in §4.1.1 the simplices of `∫_{N(C)} F` over an `n`-simplex `σ`
of `N(C)` are families of maps from the finite simplicial sets `Hom_{Path[{x} ⋆ [n]]}(x, m)` to the simplicial sets
`F(σ(m))` of `SSet.{u}`; so every set of simplices of `∫_{N(C)} F` is `u`-small, and replacing each by its `Shrink`
gives a simplicial set in `SSet.{u}` over `N(C)` whose image under `SSet.uliftFunctor` is isomorphic to `∫_{N(C)} F`
over `N(C)`.

*Needs:* §4.1.1, §4.2.4, §4.3.11; Part CartesianFibrations §4.3 (tag 037P); Mathlib `SSet.uliftFunctor`, `Shrink`.

### 5.7 Corepresentable functors and corepresented left fibrations

For Kan complexes `A`, `B` in `SSet.{u}` the comparison map `Fun(A, B) → Hom_𝒮(A, B)` is a homotopy equivalence
(Part InfinityCategoryFoundations §10.5, tag 06QR). For a functor of ∞-categories `F : C → 𝒮` and objects `X`, `Y`
of `C`, a vertex `x` of `F(X)` therefore determines a morphism of `hKan`

  ev_x : Hom_C(X, Y) → Hom_𝒮(F(X), F(Y)) ≅ Fun(F(X), F(Y)) → F(Y),

the last map being evaluation at `x`. This section studies the functors for which these maps are isomorphisms. The
existence and uniqueness of the functor corepresented by an object of a locally small ∞-category is §5.7.9.

**5.7.1.** Define corepresentable functors (Kerodon, Def. 5.6.6.1, tag 038A). Let `C` be an ∞-category, `X` an
object, `F : C → 𝒮` a functor and `x` a vertex of the Kan complex `F(X)`. The vertex `x` exhibits `F` as
corepresented by `X` if for every object `Y` of `C` the morphism `ev_x : Hom_C(X, Y) → F(Y)` is an isomorphism of
`hKan`. `F` is corepresentable by `X` if such an `x` exists, and corepresentable if it is corepresentable by some
object. API:
- the condition on `x` depends only on the connected component of `x` in `F(X)` (Kerodon, Rem. 5.6.6.3, tag 038C);
- for a morphism `α : F → G` of `Fun(C, 𝒮)` and `x ∈ F(X)`, any two of the following imply the third: `x` exhibits
  `F` as corepresented by `X`; `α_X(x)` exhibits `G` as corepresented by `X`; `α` is an isomorphism. In particular
  corepresentability by `X` is invariant under isomorphism of functors (Rem. 5.6.6.4, tag 038D);
- for a functor `U : D → C`, an object `Y` of `D` and `η ∈ F(U(Y))`: if `U` is fully faithful and `η` exhibits `F`
  as corepresented by `U(Y)`, then `η` exhibits `F ∘ U` as corepresented by `Y`; if `U` is an equivalence the
  converse holds, and `F` is corepresentable if and only if `F ∘ U` is (Rem. 5.6.6.5, tag 03LN);
- for a morphism `u : X → Y` of `C` and `x ∈ F(X)` with image `y = F(u)(x)`, any two of the following imply the
  third: `x` exhibits `F` as corepresented by `X`; `y` exhibits `F` as corepresented by `Y`; `u` is an isomorphism
  (Rem. 5.6.6.6, tag 038E);
- if `F` is corepresentable by `X`, then `F` is corepresentable by `Y` if and only if `Y` is isomorphic to `X`
  (Rem. 5.6.6.7, tag 038F);
- if `x` exhibits `F` as corepresented by `X`, then evaluation at `[x]` is a bijection `Hom_{hC}(X, Y) → π_0(F(Y))`,
  natural in `Y`, so the functor `π_0 ∘ hF : hC ⥤ Type` is corepresentable by `X` in the sense of
  `CategoryTheory.Functor.IsCorepresentable` (Rem. 5.6.6.8, tag 02FS).

*Needs:* §3.2 (tag 01ZW); Part InfinityCategoryFoundations §1.1 (tag 00TZ), §10.1 (tag 01J5), §10.5 (tags 01LE,
06QR), §12.1 (tag 01JH); Mathlib `CategoryTheory.Functor.IsCorepresentable`.

**5.7.2.** Define representable functors (Kerodon, Variant 5.6.6.2, tag 038B). For an ∞-category `C`, an object `X`
and a functor `F : Cᵒᵖ → 𝒮`, a vertex `x` of `F(X)` exhibits `F` as represented by `X` if it exhibits `F` as
corepresented by the object `X` of `Cᵒᵖ`; `F` is representable by `X`, respectively representable, accordingly. The
API of §5.7.1 holds for representable functors with `Hom_C(Y, X)` in place of `Hom_C(X, Y)`.

*Needs:* §5.7.1; Mathlib `SSet.op`; Part InfinityCategoryFoundations §10.1.

**5.7.3.** Define corepresentable `hKan`-enriched functors (Kerodon, Def. 5.6.6.10, tag 02FR). Let `𝒜` be an
`hKan`-enriched category, `X` an object and `F : 𝒜 → hKan` an `hKan`-enriched functor. A vertex `x` of `F(X)`
exhibits `F` as corepresented by `X` if for every object `Y` the composite `Hom_𝒜(X, Y) × {x} → Hom_𝒜(X, Y) × F(X)
→ F(Y)` is an isomorphism of `hKan`; `F` is corepresentable by `X`, or corepresentable, accordingly, and an
enriched functor `𝒜ᵒᵖ → hKan` is representable by `X` if it is corepresentable by `X` as an object of `𝒜ᵒᵖ`. API:
`F` is corepresentable by `X` if and only if `F` is isomorphic, as an `hKan`-enriched functor, to `Y ↦ Hom_𝒜(X, Y)`
(Kerodon, Rem. 5.6.6.12, tag 02FT). The route for the API, the enriched Yoneda lemma in this case, proved here: the
maps `ev_x : Hom_𝒜(X, Y) → F(Y)` of the definition form an `hKan`-enriched natural transformation `Hom_𝒜(X, −) → F`,
by the compatibility of `F` with composition and identities; an enriched natural transformation whose components
are isomorphisms of `hKan` is an isomorphism of enriched functors, its inverse being formed componentwise; conversely,
for an isomorphism `α : Hom_𝒜(X, −) ≅ F`, a vertex `x` in the connected component of `F(X)` to which `α_X` carries
the component of `id_X` satisfies `ev_x = α_Y`, by the naturality of `α` and the unit axioms.

*Needs:* Part InfinityCategoryFoundations §1.1 (`hKan` and its cartesian monoidal structure); Mathlib
`CategoryTheory.EnrichedCategory`, `CategoryTheory.EnrichedFunctor`.

**5.7.4.** Prove (Kerodon, Rem. 5.6.6.11, tag 038H): let `F : C → 𝒮` be a functor of ∞-categories and `hF : hC → h𝒮
≅ hKan` the induced functor of `hKan`-enriched homotopy categories (Part InfinityCategoryFoundations §10.4, tag
01PV). A vertex `x ∈ F(X)` exhibits `F` as corepresented by `X` in the sense of §5.7.1 if and only if it exhibits
`hF` as corepresented by `X` in the sense of §5.7.3; hence `F` is corepresentable (by `X`) if and only if `hF` is.
Consequently there is a well-defined map from isomorphism classes of corepresentable functors `C → 𝒮` to
isomorphism classes of objects of `C`.

*Needs:* §5.7.1, §5.7.3; Part InfinityCategoryFoundations §10.4 (tag 01PV), §1.1 (tag 00U0).

**5.7.5.** Prove (Kerodon, Prop. 5.6.6.17, tag 038P; Rem. 5.6.6.18, tag 038Q): let `C` be a locally Kan simplicial
category with morphism objects in `SSet.{u}`, `X` an object, and `F : N^hc(C) → N^hc(Kan) = 𝒮` the homotopy
coherent nerve of the simplicial functor `Y ↦ Hom_C(X, Y)`. Then the vertex `id_X` of `F(X) = Hom_C(X, X)` exhibits
`F` as corepresented by `X`. The route: in the commutative square formed by `Hom_C(X, Y) → Fun(Hom_C(X, X),
Hom_C(X, Y))` and the comparison maps `θ` for `C` and for `Kan` (Part InfinityCategoryFoundations §10.5, tag 01LD),
both comparison maps are homotopy equivalences (tag 01LE), and evaluation at `id_X` composed with the top map is
the identity of `Hom_C(X, Y)`.

*Needs:* §5.7.1; Part InfinityCategoryFoundations §1.0 (tag 00KS), §10.5 (tags 01LD, 01LE).

**5.7.6.** Prove (Kerodon, Prop. 5.6.6.19, tag 038R): let `U : D → C` be a left fibration of ∞-categories and `X̃`
an object of `D` with image `X = U(X̃)`. The following are equivalent: (1) there is an equivalence `F : C_{X/} → D`
of left fibrations over `C` with `F(id_X) = X̃`; (2) `X̃` is an initial object of `D`; (3) for every left fibration
`V : E → C`, evaluation at `X̃` is a trivial Kan fibration `Fun_{/C}(D, E) → {X} ×_C E`; (4) for every left
fibration `V : E → C`, evaluation at `X̃` induces a bijection `π_0(Fun_{/C}(D, E)) → π_0({X} ×_C E)`. The route:
(1) ⇒ (2) since `id_X` is initial in `C_{X/}` and equivalences preserve initial objects (Part
InfinityCategoryFoundations §11.3, tags 02J2, 02HS); (2) ⇒ (3) since the inclusion of an initial object is left
anodyne (Part InfinityCategoryFoundations §11.3, tag 02J5) and left anodyne maps have the lifting property of Part
InfinityCategoryFoundations §5.4 (tag 0154); (4) ⇒ (1): (3) for `C_{X/}` gives `F` over `C` with `F(id_X) = X̃`,
and comparing the bijections of (4) for `D` and for `C_{X/}` shows that `F` induces bijections
`π_0 Fun_{/C}(D, E) → π_0 Fun_{/C}(C_{X/}, E)` for all `E`, hence is an equivalence of left fibrations.

*Needs:* Part InfinityCategoryFoundations §5.4 (tag 0154), §5.6 (tag 018F), §11.3 (tags 02H7, 02HS, 02J2, 02J5);
Part CartesianFibrations §2.3 (tags 0281, 0285); Tau Ceti `SSet.IsInitialVertex`, `SSet.coslice.leftFibration_π`.

**5.7.7.** Prove (Kerodon, Cor. 5.6.6.20, tag 03J6): let `U : D → C`, `V : E → C` be left fibrations of
∞-categories, `F : D → E` a functor with `V ∘ F = U`, and `X̃` an initial object of `D`. Then `F` is an equivalence
of ∞-categories if and only if `F(X̃)` is an initial object of `E`. The route: §5.7.6 applied to `D` and to `E`
produces `G : E → D` over `C` with `G ∘ F` and `F ∘ G` isomorphic to the identities in `Fun_{/C}`.

*Needs:* §5.7.6; Part InfinityCategoryFoundations §11.3 (tag 02HS).

**5.7.8.** Prove (Kerodon, Prop. 5.6.6.21, tag 02J8): let `U : D → C` be an essentially small left fibration of
∞-categories and `X` an object of `C`. (1) An object `X̃` of `D` over `X` is initial if and only if for every
object `Y` of `C` the composite `Hom_C(X, Y) → Fun(D_X, D_Y) → D_Y` of parametrized covariant transport (Part
CartesianFibrations §7.3, tag 02RM) and evaluation at `X̃` is a homotopy equivalence. (2) `X̃` is initial if and
only if it exhibits the `hKan`-enriched homotopy transport representation `hTr_{D/C} : hC → hKan` (Part
CartesianFibrations §7.3, tag 02GX) as corepresented by `X`. (3) `hTr_{D/C}` is corepresentable by `X` if and only
if `D` has an initial object over `X`. (4) If `Tr : C → 𝒮` is a covariant transport representation of `U` (§4.2.1),
then `Tr` is corepresentable by `X` if and only if `D` has an initial object over `X`. The route: by §5.7.6 choose
`F : C_{X/} → D` over `C` with `F(id_X) = X̃`; `X̃` is initial if and only if `F` is an equivalence of left
fibrations, that is a fiberwise homotopy equivalence (Part CartesianFibrations §2.3, tag 028C), and `F_Y :
Hom^L_C(X, Y) → D_Y` is homotopic to the composite in (1) (Part CartesianFibrations §7.3, tags 02RR, 02GT);
(2) restates (1); (4) follows from (3), §4.2.8 and §5.7.4.

*Needs:* §4.2.1, §4.2.8, §5.7.3, §5.7.4, §5.7.6; Part CartesianFibrations §2.3 (tag 028C), §7.3 (tags 02RM, 02RR,
02GT, 02GX); Part InfinityCategoryFoundations §10.3 (tag 01KF), §11.3 (tag 02J2).

**5.7.9.** Prove the existence and uniqueness of corepresentable functors (Kerodon, Thm 5.6.6.13, tag 038J; Ex.
5.6.0.7, tag 0381; Notation 5.6.6.14, tag 038L): let `C` be a locally small ∞-category and `X` an object. Then there
is a functor `h^X : C → 𝒮` corepresentable by `X`, and any two such functors are isomorphic in `Fun(C, 𝒮)`; `h^X` is
a covariant transport representation of the left fibration `C_{X/} → C`, and a functor `F : C → 𝒮` is
corepresentable by `X` if and only if `∫_C F` is equivalent to `C_{X/}` as a left fibration over `C`. Dually every
object `Y` has a representable functor `h_Y : Cᵒᵖ → 𝒮`, unique up to isomorphism. Hence `F ↦ X` is a bijection from
isomorphism classes of corepresentable functors `C → 𝒮` to isomorphism classes of objects of `C`. API: there are
isomorphisms `h^X(Y) ≅ Hom_C(X, Y) ≅ h_Y(X)` in `hKan`, natural in `X` and `Y` as `hKan`-enriched functors on `hCᵒᵖ
× hC`; so the enriched functor `Hom_C(X, −) : hC → hKan` lifts to a functor of ∞-categories, uniquely up to
isomorphism (Kerodon, Rem. 5.6.6.15, tag 038M); the promotion of `(X, Y) ↦ Hom_C(X, Y)` to a functor `Cᵒᵖ × C → 𝒮`
is outside this roadmap (Kerodon, Rem. 5.6.6.16, tag 038N; see Scope and ownership). The route: `C_{X/} → C` is a
left fibration whose fibers `Hom^L_C(X, Y)` are essentially small, with initial object `id_X`; by §4.3.12 it has a
covariant transport representation `h^X : C → 𝒮`, corepresentable by `X` by §5.7.8 (4). If `F` is corepresentable by
`X`, then `∫_C F` has an initial object over `X` by §5.7.8 (4), so it is equivalent to `C_{X/}` by §5.7.6, and `F ≅
h^X` by §4.3.10.

*Needs:* §5.7.1, §5.7.2, §5.7.3, §5.7.6, §5.7.8, §4.3.10, §4.3.12; Part InfinityCategoryFoundations §5.6 (tag 018F),
§10.4 (tag 01KX), §11.3 (tag 02J2), §14.3.

### 5.8 Sizes and truncations in QC

This section computes the sizes of `QC` and of its full subcategories of bounded size (§5.8.1), and characterizes
the truncated morphisms (§5.8.2), in particular the monomorphisms (§5.8.3), and the truncated objects (§5.8.4) of
`QC` in terms of functors and ∞-categories, from the morphism spaces of `QC` (§3.1.2).

**5.8.1.** Prove (Kerodon, Rem. 5.5.3.14, tag 03UW): let `κ ≤ λ` be regular cardinals with `λ` of exponential
cofinality `≥ κ` (Part InfinityCategoryFoundations §14.0, tag 03RT). Then `QC_{<κ}` and `𝒮_{<κ}` are locally
`λ`-small, and if `κ < λ` they are essentially `λ`-small. In particular `QC.{u}` is locally `u`-small as an object
of `SSet.{u + 1}` (Tau Ceti `SSet.IsLocallySmall`) and is not essentially `u`-small: the discrete simplicial sets
of cardinality `α`, `α : Cardinal.{u}`, are pairwise non-isomorphic vertices. The route: §3.1.2 with Part
InfinityCategoryFoundations §14.2 (tag 03ST) and §14.1 (tag 0614).

*Needs:* §3.1.2, §3.1.6; Part InfinityCategoryFoundations §14.0 (tag 03RT), §14.1 (tag 0614), §14.2 (tag 03ST),
§14.3; Tau Ceti `SSet.IsLocallySmall`.

**5.8.2.** Prove the characterization of truncated morphisms of `QC` (Kerodon, Prop. 5.5.3.15, tag 06T5). Let `F :
C → D` be a functor between ∞-categories in `SSet.{u}` and `n ≥ −2` an integer. The following are equivalent: (1)
`F` is an `n`-truncated morphism of the ∞-category `QC` (Part InfinityCategoryFoundations §11.2, tag 05F9); (2) for
every ∞-category `K` in `SSet.{u}` the map `Fun(K, C)^≃ → Fun(K, D)^≃` is an `n`-truncated morphism of Kan
complexes; (3) the same for every simplicial set `K` in `SSet.{u}`; (4) the map `Fun(Δ[1], C)^≃ → Fun(Δ[1], D)^≃`
is `n`-truncated; (5) the map `C^≃ → D^≃` is `n`-truncated and for all objects `X`, `Y` of `C` the map `Hom_C(X, Y)
→ Hom_D(F(X), F(Y))` is `n`-truncated. The route: Kerodon's proof. (1) ⇔ (2) by §3.1.2; (3) ⇒ (2) ⇒ (4) are clear.
For (4) ⇒ (3) replace `F` by an isofibration (the factorization of the Joyal model structure, Part
InfinityCategoryFoundations §7.6), so that `Fun(K, C)^≃ → Fun(K, D)^≃` is a Kan fibration, and show that the
fiber `T(L)` over `q|L` is `n`-truncated for every `L → K`: `T` carries colimits to limits and monomorphisms to Kan
fibrations, so the class of such `L` is closed under coproducts, pushouts along monomorphisms and retracts,
contains `Δ[1]` by (4), hence `Δ[0]`, hence the spines and, the spine inclusions being inner anodyne, all
simplices; conclude by skeletal induction and the stability of `n`-truncated Kan complexes under limits of towers
of Kan fibrations (Part InfinityCategoryFoundations §11.1). (4) ⇔ (5) by comparing the fibers of `Fun(Δ[1], C)^≃ →
Fun(∂Δ[1], C)^≃` over those for `D`.

*Needs:* §3.1.2; Part InfinityCategoryFoundations §3.3, §11.1 (truncated Kan complexes and morphisms, fiberwise
criterion, homotopy pullbacks, towers), §5.0 (spines), §7.2 (tags 01EZ, 01DK, 01F3, 01NX), §7.6 (the factorization
of the Joyal model structure), §10.1 (tag 01J5), §11.2 (tag 05F9).

**5.8.3.** Prove (Kerodon, Cor. 5.5.3.16, tag 06T6; Cor. 5.5.3.17, tag 04W6): for a functor `F : C → D` between
∞-categories in `SSet.{u}` the following are equivalent: (1) `F` is a monomorphism of the ∞-category `QC` (a
`(−1)`-truncated morphism); (2) for all objects `X`, `Y` of `C`, `F` induces a homotopy equivalence from `Hom_C(X,
Y)` onto a union of connected components of `Hom_D(F(X), F(Y))` containing every isomorphism from `F(X)` to `F(Y)`;
(3) `F` induces an equivalence from `C` onto a replete subcategory `D_0 ⊆ D`. In particular every fully faithful
functor is a monomorphism of `QC`. The route: §5.8.2 for `n = −1`; for the last statement take `D_0` the essential
image and use Part InfinityCategoryFoundations §12.3 (tag 01JX).

*Needs:* §5.8.2; Part InfinityCategoryFoundations §11.2, §12.1 (tag 01JH), §12.3 (tag 01JX).

**5.8.4.** Prove the characterization of truncated objects of `QC` (Kerodon, Cor. 5.5.3.19, tag 06T7; Rem.
5.5.3.20, tag 05EV; Cor. 5.5.3.21, tag 05EW; Ex. 5.5.3.23, tag 05F3). Let `C` be an ∞-category in `SSet.{u}` and
`n` an integer. Then `C` is an `n`-truncated object of `QC` (Part InfinityCategoryFoundations §11.2, tag 05EC) if
and only if `C` is locally `n`-truncated (Part InfinityCategoryFoundations §11.4, tag 0584) and `C^≃` is an
`n`-truncated Kan complex; for `n ≥ −1` this holds if and only if every `Hom_C(X, Y)` is `n`-truncated and its
summand of isomorphisms is `(n − 1)`-truncated. Consequently an `n`-truncated object is locally `n`-truncated, and
for `n ≥ −1` a locally `(n − 1)`-truncated ∞-category is an `n`-truncated object. `C` is a discrete object of `QC`
(Part InfinityCategoryFoundations §11.3, tag 05EY) if and only if `C` is equivalent to the nerve of a category in
which every automorphism group is trivial. The route: §5.8.2 for `D = Δ[0]`; the reformulation by Part
InfinityCategoryFoundations §11.1 (tag 056J); the discrete case by Part InfinityCategoryFoundations §11.3 (tag
06RE).

*Needs:* §5.8.2; Part InfinityCategoryFoundations §11.1 (tag 056J), §11.2 (tag 05EC), §11.3 (tags 05EY, 06RE), §11.4
(tag 0584).

### Examples

- The coslice comparison `N^hc(Kan_*) → 𝒮_*` is not an isomorphism: the edge `(id, h)` of `𝒮_*` from `(Δ[1], 0)` to
  `(Δ[1], 1)`, `h` the nondegenerate edge, is not in its image (Kerodon, Warning 5.5.2.9, tag 0201; Warning
  5.5.1.19, tag 01ZQ).
- The forgetful functor `N^hc(Kan_*) → 𝒮` is not a left fibration: a horn `Λ[2, 0]` given by pointed maps `f : (X,
  x) → (Y, y)`, `h : (X, x) → (Z, z)` over a 2-simplex `(f, g, h, μ)` of `𝒮` has a filler only if `μ(x)` is
  degenerate (Kerodon, Warning 5.5.2.11, tag 0203).
- `N(Set_*) → 𝒮_*` is fully faithful with essential image the homotopy discrete pointed spaces (§5.3.5).
- A subcategory inclusion need not be a monomorphism of `QC`: for a category `D`, `sk_0 N(D) ⊆ N(D)` is a
  monomorphism of `QC` if and only if every isomorphism of `D` is an identity (Kerodon, Warning 5.5.3.18, tag
  04W7).
- `B G` for a nontrivial group `G` is locally discrete (locally 0-truncated) and is not a discrete object of `QC`;
  it is a 1-truncated object. The nerve of the category with two objects and two parallel non-identity arrows is a
  discrete object which is not locally `(−1)`-truncated. So neither implication of §5.8.4 is reversible (Kerodon,
  Warning 5.5.3.22, tag 05EX).
- For a group `G` acting on a group `N`, regarded as a functor `F : BG ⥤ Cat` with value `BN`, the category of
  elements `∫_{BG} F` is `B(G ⋉ N)`; every extension of `G` by `N` arises from a pseudofunctor in this way
  (Kerodon, Ex. 5.6.1.4, tag 06T8).
- For the identity pseudofunctor of `Cat`, `∫_Cat` is the category `Cat_*^lax` of §5.1.4, whose morphisms `(C, X) →
  (D, Y)` are pairs `(F, u : F(X) → Y)` (Kerodon, Ex. 5.6.1.10, tag 01R7); `QC_Obj` is its analogue.
- For an ∞-category `C` and an object `X`, the functor `Y ↦ π_0 Hom_C(X, Y)`, `C → N(Set) ⊆ 𝒮`, has `π_0`-shadow
  corepresentable by `X` and is not corepresentable unless the spaces `Hom_C(X, Y)` are discrete (Kerodon, Warning
  5.6.6.9, tag 038G).

### Dependencies

The layer uses Mathlib's Grothendieck constructions, strongly cartesian and cocartesian morphisms, fibers, categories
of elements, slices, arrows, simplicial and enriched categories, corepresentable functors, the nerve, the homotopy
category functor, subcomplexes, opposites of simplicial sets and `SSet.fibration_pullbackObjObjπ`; and Tau Ceti's
slices, coslices and joins with their fibration properties, pinched morphism spaces, pointed simplicial sets,
simplicial homotopy categories, initial vertices and locally small simplicial sets. From ModelCategoryTheory it uses
the small object argument (Part WeakFactorizationSystems §2.1.1, §2.1.2) in §5.5, and Part KanQuillen §1.2.1, §2.3.2
with Part MonoidalModelCategories §3.1.1, §5.1.4 in §5.2. From Part InfinityCategoryFoundations it uses the homotopy
coherent nerve (§1.0), Kan complexes, `hKan` and pointed Kan complexes (§1.1, §1.2), homotopy pullback squares (§2.1),
truncated Kan complexes and morphisms (§3.3, §11.1), fibrations in groupoids, covering functors, joins of categories
and the Duskin nerve (§4.1, §4.2, §4.3), spines, inner anodyne maps, left and right fibrations, covering maps, left
anodyne maps, joins and slices (§5.0, §5.2, §5.3, §5.4, §5.5, §5.6), weak homotopy equivalences (§6.2), isofibrations,
cores and equivalences (§7.1, §7.2, §7.3) with the factorization of the Joyal model structure (§7.6), morphism spaces
(§10.1, §10.3, §10.4, §10.5), truncated, initial and discrete objects (§11.2, §11.3, §11.4), essentially surjective,
fully faithful and Dwyer–Kan equivalent functors (§12.1, §12.3, §12.4), categorically connective functors (§13.2) and
size conditions (§14.0, §14.1, §14.2, §14.3); from Part CartesianFibrations the underlying left fibration of a
cocartesian fibration (§1.3), locally cartesian fibrations and equivalences over a base (§2.1, §2.3), covariant
transport and the homotopy transport representation (§3.1, §3.3), the weighted nerve and its classification (§4.2,
§4.3), relative exponentials (§6.1), categories of elements, left covering maps and parametrized transport (§7.1,
§7.2, §7.3); from this Part the Duskin nerve and strict bicategories (§1.0), the locally Kan case of coslice transport
(§2.2), `QC`, `𝒮` and their coslices (§3.1, §3.2) and the simplicial set of elements, transport representations and
the universality theorem (§4.1, §4.2, §4.3).

## Layer 6: The universal cocartesian fibration 𝒬

This layer builds the simplicial set `𝒬` of small cocartesian fibrations and the universal cocartesian fibration
`q_univ : 𝒬_• → 𝒬` over it by the tautological construction of Cisinski and Nguyen, which adapts the treatment of
the universal left fibration in Cisinski's book. No homotopy coherent nerve enters the construction. The order is:
maps with small fibers and the universe `𝒰` of all of them (§6.1); `𝒬`, the theorem that it is an ∞-category and
that every cocartesian fibration with small fibers is a pullback of `q_univ` (§6.2); the extension of morphisms of
cocartesian fibrations along outer horns (§6.3), which the classifier of morphisms of cocartesian fibrations needs
(§6.4); the homotopy category of cocartesian fibrations over a base and the Grothendieck construction on it (§6.5);
univalence (§6.6); the computation of the morphism spaces of `Fun(A, 𝒬)` and directed univalence (§6.7); the
groupoidal case, with the universal left fibration (§6.8); the comparison of `𝒬` with the ∞-category `QC` of Layer 3
and of classifying maps with the transport representations of Layer 4 (§6.9). The classification is natural in the
base `A` at the level of the `hKan`-enriched homotopy categories (§6.7.1 to §6.7.3, §6.9.5). The equivalence of
∞-categories between `Fun(A, 𝒬)` and the ∞-category of cocartesian fibrations over `A`, natural in `A`
(Cisinski–Nguyen, Thm 8.13, Thm 8.16), its forms for cartesian, left and right fibrations, and the existence of
small colimits in `𝒬` (Cisinski–Nguyen, Cor. 7.4) are outside this roadmap: for `Cat∞` the equivalence natural in
the base is GeneralizedCohomology §2.11 (see Scope and ownership).

The layer rests on Part CartesianFibrations for marked simplicial sets and the cocartesian model structure over a
marked base (§5.1 to §5.4), the pullback of cellular marked right anodyne extensions and the extension of equivalences
(§6.2.2, §6.2.6) and the extension properties of cocartesian fibrations (§6.3); on Layers 3 and 4 of this Part (`QC`,
`QC_Obj → QC`, the universality theorem, transport representations) in §6.9 only; and on Part
InfinityCategoryFoundations (isofibrations, the Joyal model structure, the covariant model structure, morphism spaces,
fully faithful functors).

Sizes. Simplicial sets live in `SSet.{w}` for a universe `w ≥ u`; "small" means `u`-small.

Part CartesianFibrations §6.2 and §6.3 state the following, cited here by their numbers in Cisinski–Nguyen or Nguyen.
Thm 4.45 of Nguyen (Part CartesianFibrations §6.2.2): the pullback of a cellular marked right anodyne extension along
a marked left fibration is marked right anodyne, and dually. Thm 2.4 (Part CartesianFibrations §6.2.6): for a
monomorphism `i : K → L`, a cocartesian fibration `Y₁ → L` with restriction `Y₀ → K`, and an equivalence of
cocartesian fibrations `w₀ : X₀ → Y₀` over `K`, there are a cocartesian fibration `X₁ → L`, an equivalence
`w₁ : X₁ → Y₁` over `L` and an isomorphism `X₀ ≅ K ×_L X₁` identifying `w₀` with the restriction of `w₁`; if `X₀ → K`
and `Y₁ → L` have small fibers, so has `X₁ → L`. Cor. 2.5 (with Rem. 3.6; Kerodon, Prop. 5.6.7.2, tag 029E; Part
CartesianFibrations §6.3.1): for a monomorphism `i : K → L` which is a categorical equivalence, every cocartesian
fibration `X → K` is isomorphic over `K` to `K ×_L Y` for a cocartesian fibration `Y → L`, which has small fibers if
`X → K` has. Prop. 2.7 (Part CartesianFibrations §6.3.7): for such `i` and cocartesian fibrations `X → L`, `Y → L`,
every morphism of cocartesian fibrations `X_K → Y_K` over `K` extends to a morphism of cocartesian fibrations `X → Y`
over `L`. Cocartesian fibrations of simplicial sets are isofibrations and are exponentiable, and their equivalences
are the categorical equivalences (Kerodon, Cor. 5.6.7.5, tag 029G; Cor. 5.6.7.6, tag 029H; Cor. 5.6.7.8, tag 029K;
Part CartesianFibrations §6.3.3, §6.3.4, §6.3.5).

### 6.1 Maps with small fibers and the universe 𝒰

This section defines maps with small fibers and the universe `𝒰` that classifies them, and proves the
classification property (§6.1.3), the extension of classifying maps along monomorphisms (§6.1.4) and the locality
of classes of fibrations (§6.1.5), from which §6.2 cuts out `𝒬`.

**6.1.1.** Define maps with small fibers (Cisinski–Nguyen, 2.1; Cisinski, Def. 5.2.5). A map `p : X → A` in
`SSet.{w}` has small fibers if for every `n` and every simplex `σ : Δ[n] → A` the simplicial set `Δ[n] ×_A X` is
isomorphic to a simplicial set in `SSet.{u}`; equivalently, for every `n` and every `σ ∈ A_n` the fiber of `X_n →
A_n` over `σ` is a `u`-small set (`Small.{u}`). A map of marked simplicial sets has small fibers if its underlying
map has. API: stability under base change and composition; a map with small fibers over a `u`-small base has
`u`-small total space; a map in `SSet.{u}` has small fibers; the class is closed under retracts and under
`SSet.uliftFunctor`; a cocartesian fibration with small fibers is essentially small in the sense of Part
InfinityCategoryFoundations §14.4 (tag 047C).

*Needs:* Part InfinityCategoryFoundations §14.4 (tag 047C); Mathlib `Small`, `Shrink`, `SSet.uliftFunctor`.

**6.1.2.** Define the universe `𝒰` and `π : 𝒰_• → 𝒰` (Cisinski, Def. 5.2.3; Cisinski–Nguyen, 3.2). `𝒰 : SSet.{u+1}`
has as `n`-simplices the functors `(Δ_{/[n]})ᵒᵖ ⥤ Type u`, where `Δ_{/[n]}` is the category of simplices of `Δ[n]`;
a map `[m] → [n]` acts by restriction along `Δ_{/[m]} → Δ_{/[n]}`. Under the equivalence between presheaves on
`Δ_{/[n]}` and simplicial sets over `Δ[n]` an `n`-simplex is a map `X → Δ[n]` with `X : SSet.{u}`, with strictly
functorial pullbacks; this replaces the chosen pullback squares of Cisinski's definition. `𝒰_•` has as
`n`-simplices the pairs `(P, s)` with `P ∈ 𝒰_n` and `s ∈ P(id_{[n]})`; `π` forgets `s`. API: the vertices of `𝒰`
are the simplicial sets in `SSet.{u}`; for `P ∈ 𝒰_n`, the pullback of `π` along `P : Δ[n] → 𝒰` is the total space
of `P`; `π` has small fibers.

*Needs:* Mathlib `CategoryTheory.overEquivPresheafCostructuredArrow`, `CategoryTheory.Functor.Elements`.

**6.1.3.** Prove the classification property (Cisinski, Prop. 5.2.4, Def. 5.2.5). For `f : X → Y` in `SSet.{u+1}`,
the maps `F : Y → 𝒰` together with an isomorphism `X ≅ Y ×_𝒰 𝒰_•` over `Y` correspond to the presheaves
`P : (Δ_{/Y})ᵒᵖ ⥤ Type u` on the category of simplices of `Y` together with an isomorphism between `P` (lifted to
`Type (u+1)`) and the presheaf of fibers of `f`. Say that `F` classifies `f`. Consequently `f` is classified by some
`F` if and only if `f` has small fibers (take `P = Shrink ∘ fibers`).

*Needs:* §6.1.1, §6.1.2.

**6.1.4.** Prove the extension of classifying maps along monomorphisms (Cisinski, Cor. 5.2.6; the property required
in Cisinski–Nguyen, 3.2). Let `i : A → A′` be a monomorphism, `f′ : X′ → A′` a map with small fibers, `f = i^* f′`,
and `F : A → 𝒰` a map classifying `f`. Then there is `F′ : A′ → 𝒰` classifying `f′` with `F′ ∘ i = F`, compatibly
with the isomorphisms to the pullbacks. The route: define the presheaf on `Δ_{/A′}` by the given one on simplices
of `A` and by `Shrink` of the fiber elsewhere (excluded middle), transporting the restriction maps through the
isomorphisms with the fibers.

*Needs:* §6.1.3.

**6.1.5.** Prove locality of fibration classes (Cisinski, Prop. 5.2.7; proof of Cisinski–Nguyen, Prop. 3.5). A map
`p : X → Y` is an inner fibration, a left fibration, a right fibration, a Kan fibration, or a cocartesian fibration
if and only if `Δ[n] ×_Y X → Δ[n]` is one for every simplex `Δ[n] → Y`. The route: the first four are right lifting
properties against maps with representable codomain; for cocartesian fibrations use that an edge `e` of `X` is
`p`-cocartesian if and only if it is cocartesian for the base change of `p` to every simplex `Δ[n] → Y` whose edge
`Δ^{0,1}` is `p(e)` (the defining lifting problems have codomain `Δ[n]`), and that cocartesian lifts of an edge
exist over `Δ[1]`.

*Needs:* Part CartesianFibrations §1.1, §1.3.

### 6.2 The simplicial set 𝒬 and the map q_univ

This section defines `𝒬` and `q_univ` (§6.2.1) and proves that `q_univ` is universal among cocartesian fibrations
with small fibers (§6.2.2), that `𝒬` is an ∞-category (§6.2.3), and that a map into `𝒬` lands in its core exactly
when the fibration it classifies is also cartesian with the same cartesian and cocartesian edges (§6.2.6).

**6.2.1.** Define `𝒬` and `q_univ : 𝒬_• → 𝒬` (Cisinski–Nguyen, Def. 3.3). `𝒬 ⊆ 𝒰` is the simplicial subset of those
`n`-simplices whose associated map `X → Δ[n]` is a cocartesian fibration, and `q_univ` is the pullback of `π`. API:
the vertices of `𝒬` are the ∞-categories in `SSet.{u}`; `𝒬 : SSet.{u+1}`; a map `F : A → 𝒰` factors through `𝒬` if
and only if the map it classifies is a cocartesian fibration (§6.1.5).

*Needs:* §6.1.2, §6.1.5.

**6.2.2.** Prove (Cisinski–Nguyen, Prop. 3.5, 3.4). The map `q_univ` is a cocartesian fibration with small fibers,
and for `A : SSet.{u+1}` a map `p : X → A` is a cocartesian fibration with small fibers if and only if there is `F
: A → 𝒬` and an isomorphism `X ≅ A ×_𝒬 𝒬_•` over `A`. Moreover classifying maps extend along monomorphisms as in
§6.1.4. The route: §6.1.3, §6.1.4, §6.1.5.

*Needs:* §6.1.3–§6.1.5, §6.2.1.

**6.2.3.** Prove that `𝒬` is an ∞-category (Cisinski–Nguyen, Thm 3.8). The route: a map `Λ[n, k] → 𝒬`, `0 < k < n`,
classifies a cocartesian fibration `X → Λ[n, k]` with small fibers; it is isomorphic over `Λ[n, k]` to the
restriction of a cocartesian fibration `Y → Δ[n]` with small fibers by Cisinski–Nguyen Cor. 2.5, and the
classifying map extends by §6.2.2.

*Needs:* §6.2.2; Part CartesianFibrations §6.3.1 (Cisinski–Nguyen, Cor. 2.5).

**6.2.4.** Prove (Cisinski–Nguyen, Rem. 3.6). The map `q_univ` is an isofibration of ∞-categories, and `𝒬_•` is an
∞-category. The route: cocartesian fibrations are isofibrations (Kerodon, Cor. 5.6.7.5, tag 029G; Part
CartesianFibrations §6.3.3).

*Needs:* §6.2.2, §6.2.3; Part CartesianFibrations §6.3.3 (tag 029G).

**6.2.5.** Define the universe-lifting map `𝒬.{u} → 𝒬.{v}` for `u ≤ v` (Cisinski–Nguyen, 8.5: `Cat_κ ⊆ Cat_λ`): a
classifying map `ℓ` of the image of `q_univ.{u}` under `SSet.uliftFunctor` in `SSet.{v+1}`, which has `v`-small
fibers. API: on vertices `ℓ` is `X ↦ ULift X` up to the isomorphism chosen by `Shrink`; for a cocartesian fibration
with `u`-small fibers classified by `F`, its universe lift is classified by `ℓ ∘ F`.

*Needs:* §6.1.1, §6.2.2.

**6.2.6.** Prove the characterization of classifying maps into the core (Cisinski–Nguyen, Prop. 3.11). Let `p : X →
A` be a cocartesian fibration with small fibers, classified by `F`. Then `F` carries every edge of `A` to an
isomorphism of `𝒬` (for `A` an ∞-category: factors through `𝒬^≃`) if and only if `p` is also a cartesian fibration
and an edge of `X` is `p`-cocartesian if and only if it is `p`-cartesian; over `A = Δ[1]` both hold if and only if
the covariant transport functor `X_0 → X_1` is an equivalence of ∞-categories. The route: both conditions are tested
on the edges of `A` (§6.1.5 and its dual), so let `A = Δ[1]`. If the classifying map extends to the nerve `J` of the
free isomorphism, `X` is a pullback of a cocartesian fibration over the Kan complex `J`, where an edge is
cocartesian if and only if it is an isomorphism, if and only if it is cartesian (Part CartesianFibrations §1.1, tag
023H), and cartesian lifts exist. Conversely, factor `X♮ → J♯` as a marked left anodyne map followed by a marked
left fibration `Y♮ → J♯`; the map `X → Y_{Δ[1]}` is an equivalence on the fibers over `0` and `1`. Over `1`: `{1}♯ →
(Δ[1])♯` and `{1}♯ → J♯` are marked right anodyne, so their base changes along the marked left fibrations `X♮ →
(Δ[1])♯` and `Y♮ → J♯` are marked right anodyne (Nguyen, Thm 4.45). Over `0`: `{0}♯ → (Δ[1])♯` and `{0}♯ → J♯` are
marked left anodyne, and the same two maps are marked right fibrations, `X♮ → (Δ[1])♯` by the hypothesis on `p` and
`Y♮ → J♯` because `J` is a Kan complex, so the dual of Nguyen's Thm 4.45 applies. In both cases the inclusions of
the fibers into `X♮` and `Y♮` are equivalences of the cocartesian model structure over the point, and so is `X♮ →
Y♮`, being marked left anodyne; hence so is the map of fibers. By Cisinski–Nguyen Thm 2.4, `X ≅ Δ[1] ×_J Z` for a
cocartesian fibration `Z → J` with small fibers, and `F` extends to `J` by §6.2.2; edges of `J` are isomorphisms.

*Needs:* §6.1.5, §6.2.2; Part CartesianFibrations §1.1 (tag 023H), §3.1 (tag 019N), §6.2.6 (Cisinski–Nguyen, Thm
2.4), §6.2.2 (Nguyen, Thm 4.45).

### 6.3 Extending morphisms of cocartesian fibrations along outer horns

The two outer horn statements are stated here in the form in which §6.4.5 uses them: the hypothesis that cartesian
and cocartesian edges agree is imposed on one of the two fibrations only, and includes the existence of cartesian
lifts.

**6.3.1.** Prove the extension of morphisms along the left outer horn (Cisinski–Nguyen, Thm 2.9). Let `n ≥ 1` and
let `X → Δ[n]`, `Y → Δ[n]` be cocartesian fibrations such that the restriction `X_{Δ^{0,1}} → Δ^{0,1}` over the
edge `0 → 1` is also a cartesian fibration, an edge of `X_{Δ^{0,1}}` being cartesian if and only if it is
cocartesian. Then every morphism of cocartesian fibrations `f₀ : X_{Λ[n,0]} → Y_{Λ[n,0]}` over `Λ[n, 0]` extends to
a morphism of cocartesian fibrations `X → Y` over `Δ[n]`. No condition is imposed on `Y`. The route: the proof of
the paper. Let `(Δ[n])⁺` and `(Λ[n, 0])⁺` have the edge `0 → 1` marked, and mark in `X` and `Y` the cocartesian
edges lying over marked edges. An edge of `X` over `0 → 1` which is cartesian for `X_{Δ^{0,1}}` is cartesian for
`X → Δ[n]`, because a simplex of `Δ[n]` whose last edge is `0 → 1` lies in `Δ^{0,1}`; so `X⁺ → (Δ[n])⁺` is a marked
right fibration, and `Y⁺ → (Δ[n])⁺` is a marked left fibration. The inclusion `(Λ[n, 0])⁺ → (Δ[n])⁺` is a cellular
marked left anodyne extension, so its base change `X⁺_{Λ[n,0]} → X⁺` is marked left anodyne (Nguyen, Thm 4.45;
Cisinski–Nguyen, Lemma 1.13, in dual form), and `f₀` extends to a map of marked simplicial sets `F : X⁺ → Y⁺` over
`(Δ[n])⁺`. `F` preserves cocartesian edges: for `n ≠ 2` every edge of `Δ[n]` is marked or lies in the horn; for
`n = 2` let `f` be a cocartesian edge of `X` over `1 → 2`, choose a cartesian edge `c` over `0 → 1` with target the
source of `f` and a 2-simplex with edges `c`, `f` and composite `h`; `c` and `h` are cocartesian, so `F(c)` and
`F(h)` are cocartesian, hence so is `F(f)` (Part CartesianFibrations §1.2, tag 01TS).

*Needs:* Part CartesianFibrations §1.1 (tag 01TB), §1.2 (tag 01TS), §1.3 (tag 01UA), §5.2 (marked left and right
fibrations over a marked base, Cisinski–Nguyen, Def. 1.8, Rem. 1.9, Rem. 1.10), §6.2.2 (Nguyen, Thm 4.45).

**6.3.2.** Prove the extension of morphisms along the right outer horn (Cisinski–Nguyen, Thm 2.11). Let `n ≥ 1` and
let `X → Δ[n]`, `Y → Δ[n]` be cocartesian fibrations such that the restriction `Y_{Δ^{n−1,n}} → Δ^{n−1,n}` is also
a cartesian fibration, an edge of `Y_{Δ^{n−1,n}}` being cartesian if and only if it is cocartesian. Then every
morphism of cocartesian fibrations `f₀ : X_{Λ[n,n]} → Y_{Λ[n,n]}` over `Λ[n, n]` extends to a morphism of
cocartesian fibrations `X → Y` over `Δ[n]`. No condition is imposed on `X`. The route: the proof of the paper. Mark
the edge `n − 1 → n` in `Δ[n]` and `Λ[n, n]` and the cocartesian edges over marked edges in `X` and `Y`. `X⁺ →
(Δ[n])⁺` is a marked left fibration, `(Λ[n, n])⁺ → (Δ[n])⁺` is a cellular marked right anodyne extension, so
`X⁺_{Λ[n,n]} → X⁺` is marked right anodyne (Nguyen, Thm 4.45; Cisinski–Nguyen, Lemma 1.13). `Y⁺ → (Δ[n])⁺` is a
marked right fibration: a marked edge `g : y → z` over `n − 1 → n` is cartesian for `Y_{Δ^{n−1,n}}`, and it is
cartesian for `Y → Δ[n]` by the argument of Kerodon, Lemma 6.2.5.6 (tag 05Q8), which uses only Part
CartesianFibrations §1.1 and §1.2: by the criterion through morphism spaces (tag 01TQ) it suffices that `[g] ∘ − :
Hom_Y(x, y) → Hom_Y(x, z)` is an isomorphism of `hKan` for every `x` over `i ≤ n − 1`; choosing a cocartesian edge
`x → x′` with `x′` over `n − 1`, precomposition identifies this map with the one for `x′` (tag 01TQ in its
cocartesian form), which is an isomorphism because `g` is cartesian over `Δ^{n−1,n}`. So `f₀` extends to `F : X⁺ →
Y⁺`. `F` preserves cocartesian edges: for `n = 2` let `g` be a cocartesian edge of `X` over `0 → 1`, `c` a
cocartesian edge over `1 → 2` from its target and `h` their composite; `F(c)` is marked and `F(h)` is cocartesian.
Factor `F(g)` as a cocartesian edge `g′` over `0 → 1` followed by an edge `v` of the fiber `Y_1`. Then `F(c) ∘ v`
is cocartesian (tag 01TS), hence cartesian, and `F(c)` is cartesian, so `v` is cartesian (tag 01TS) and therefore
an isomorphism (tag 01TB); so `F(g)` is cocartesian.

*Needs:* Part CartesianFibrations §1.1 (tags 01TB, 01TE), §1.2 (tags 01TQ, 01TS), §1.3 (tag 01UA), §5.2
(Cisinski–Nguyen, Def. 1.8, Rem. 1.9, Rem. 1.10), §6.2.2 (Nguyen, Thm 4.45).

### 6.4 Classifiers of morphisms and of equivalences

This section constructs, for a cocartesian fibration over `B × B`, the fibrations `Hom_{B×B}(E⁰, E¹)` and
`Eq_{B×B}(E⁰, E¹)` classifying morphisms and equivalences between its two restrictions (§6.4.3), proves that the
first is a bifibration in the sense of §6.4.4 (§6.4.5), using the outer horn extensions of §6.3, and defines the
universal classifiers over `𝒬 × 𝒬` (§6.4.6).

**6.4.1.** Define the relative internal hom and its marked part (Cisinski–Nguyen, 4.1, Def. 4.2, 4.3). For maps of
marked simplicial sets `X⁺ → A⁺` and `Y⁺ → A⁺`, `Hom⁺_{A⁺}(X⁺, Y⁺) → A⁺` is the internal hom of the slice: maps
`K⁺ → Hom⁺_{A⁺}(X⁺, Y⁺)` are pairs of `f : K⁺ → A⁺` and a map `f^*X⁺ → f^*Y⁺` over `K⁺`. `Hom♯_{A⁺}(X⁺, Y⁺)` is the
simplicial set whose simplices are the maps `(Δ[n])♯ → Hom⁺_{A⁺}(X⁺, Y⁺)`. For cocartesian fibrations `X → A`,
`Y → A`, a map `K → Hom♯_{A♯}(X♮, Y♮)` is a pair of `f : K → A` and a morphism of cocartesian fibrations `f^*X → f^*Y`
over `K`. `Eq♯_{A♯}(X♮, Y♮)` is the simplicial subset of those simplices for which `f^*X → f^*Y` is an equivalence
of cocartesian fibrations. API: compatibility with base change in `A`; identity section and composition maps over
`A`; for left fibrations `X`, `Y` the simplicial set `Hom♯_{A♯}(X♯, Y♯)` is the internal hom `Hom_A(X, Y)` of
Cisinski 5.3.7 and `Eq♯` is `Eq_A(X, Y)` of Cisinski 5.3.10.

*Needs:* Part CartesianFibrations §5.1.4 (marked simplicial sets are locally cartesian closed).

**6.4.2.** Prove (Cisinski–Nguyen, Prop. 4.4; Cisinski, Prop. 5.3.8, Prop. 5.3.11). For cocartesian fibrations `X → A`
and `Y → A`, the maps `Hom♯_{A♯}(X♮, Y♮) → A` and `Eq♯_{A♯}(X♮, Y♮) → A` have the right lifting property against the
monomorphisms which are categorical equivalences; when `A` is an ∞-category they are isofibrations of ∞-categories.
The route: a lifting problem against such a map `K → L` is the extension problem of Cisinski–Nguyen Prop. 2.7; for
`Eq♯`, the extension of an equivalence is an equivalence because `X_K → X_L` and `Y_K → Y_L` are categorical
equivalences (Kerodon, Cor. 5.6.7.6, tag 029H) and equivalences of cocartesian fibrations are the categorical
equivalences over the base (Kerodon, Cor. 5.6.7.8, tag 029K).

*Needs:* §6.4.1; Part CartesianFibrations §6.3.7 (Cisinski–Nguyen, Prop. 2.7), §6.3.4 (tag 029H), §6.3.5 (tag 029K);
Part InfinityCategoryFoundations §7.3 (isofibrations of simplicial sets and their agreement with isofibrations of
∞-categories over an ∞-category, tags 01FV, 01FW).

**6.4.3.** Define `Hom_{B×B}(E⁰, E¹)` and `Eq_{B×B}(E⁰, E¹)` (Cisinski–Nguyen, 4.5, Def. 4.6). For a cocartesian
fibration `p : E → B`, let `E⁰, E¹ → B × B` be the pullbacks of `p` along the two projections, and put
`Hom_{B×B}(E⁰, E¹) = Hom♯_{(B×B)♯}((E⁰)♮, (E¹)♮)`, `Eq_{B×B}(E⁰, E¹) = Eq♯_{(B×B)♯}((E⁰)♮, (E¹)♮)`, with structure
map `(s, t)` to `B × B`. A map `K → Hom_{B×B}(E⁰, E¹)` is a triple of `a, b : K → B` and a morphism of cocartesian
fibrations `a^*E → b^*E` over `K`. API: the identity section `B → Eq_{B×B}(E⁰, E¹)` over the diagonal; base change
along `B′ → B`.

*Needs:* §6.4.1.

**6.4.4.** Define bifibrations (Cisinski–Nguyen, 4.7; HTT, Def. 2.4.7.2, p. 139, with the two factors in the other
order). A map `X → A × B` is a bifibration if it is an inner fibration, has the right lifting property against
`Λ[n, 0] ⊆ Δ[n]`, `n ≥ 1`, for squares whose edge `Δ^{0,1}` is degenerate in `A`, and against `Λ[n, n] ⊆ Δ[n]`,
`n ≥ 1`, for squares whose edge `Δ^{n−1,n}` is degenerate in `B`. API: stability under base change along
`A′ × B′ → A × B`; `X → A × B` is a bifibration if and only if `Xᵒᵖ → Bᵒᵖ × Aᵒᵖ` is; the fiber over a vertex `a` is a
left fibration `X_a → B`, the fiber over `b` is a right fibration `X_b → A`, and the fibers over vertices `(a, b)` are
Kan complexes; for an ∞-category `C` the map `Fun(Δ[1], C) → C × C` given by source and target is a bifibration
(HTT, Cor. 2.4.7.11, p. 143); if `A` and `B` are ∞-categories and `P : X → Y` is a map over `A × B` between
bifibrations which is a homotopy equivalence on the fiber over every vertex `(a, b)`, then `P` is a categorical
equivalence (HTT, Prop. 2.4.7.6, p. 140). The route for the last statement: the composite `X → A` is a cartesian
fibration, an edge whose image in `B` is degenerate being cartesian with lifts given by the second lifting
property; `P` carries such edges to such edges; on the fiber over `a`, `P` is a map of left fibrations over `B`
which is a fiberwise homotopy equivalence, hence an equivalence of ∞-categories; conclude by the fiberwise
criterion for cartesian fibrations. For `Fun(Δ[1], C)`: the lifting problems are those of `C_{a/} → C` and
`C_{/b} → C` up to the comparison between slices and oriented fiber products.

*Needs:* Part CartesianFibrations §1.3 (tags 01UA, 01UM), §2.2 (tag 023S), §2.3 (tags 0285, 028B, 028C); Part
InfinityCategoryFoundations §5.6 (tag 018F), §10.3 (tag 01KF; the comparison of slices with oriented fiber products,
tags 02GH, 01KU).

**6.4.5.** Prove (Cisinski–Nguyen, Thm 4.8). For a cocartesian fibration `p : E → B`, the map
`(s, t) : Hom_{B×B}(E⁰, E¹) → B × B` is a bifibration, and it has the right lifting property against the monomorphisms
which are categorical equivalences. The route: the last statement and the inner fibration property are §6.4.2. A
lifting problem for `Λ[n, 0] ⊆ Δ[n]` over `(f, g) : Δ[n] → B × B` is the problem of extending a morphism of
cocartesian fibrations `(f^*E)_{Λ[n,0]} → (g^*E)_{Λ[n,0]}` over `Λ[n, 0]` to one over `Δ[n]`. If `f` carries `Δ^{0,1}`
to a degenerate edge at `b`, then `(f^*E)_{Δ^{0,1}} ≅ E_b × Δ[1]`, which is a cartesian and cocartesian fibration over
`Δ[1]` in which an edge `(e, 0 → 1)` is cartesian if and only if `e` is an isomorphism of `E_b`, if and only if it
is cocartesian; so §6.3.1 applies with `X = f^*E` and `Y = g^*E`. Likewise, for `Λ[n, n] ⊆ Δ[n]` with `g`
degenerate on `Δ^{n−1,n}`, §6.3.2 applies with `X = f^*E` and `Y = g^*E`.

*Needs:* §6.3.1, §6.3.2, §6.4.2, §6.4.3, §6.4.4; Part CartesianFibrations §1.1 (tag 01TB).

**6.4.6.** Define the universal morphism classifier and the universal equivalence classifier (Cisinski–Nguyen, 4.9,
Cor. 4.10; Cisinski, 5.3.12): `Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹) → 𝒬 × 𝒬` and `Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹) → 𝒬 × 𝒬`, the case
`p = q_univ` of §6.4.3. Prove: maps `A → Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)` correspond to triples of classifying maps
`F, G : A → 𝒬` and a morphism of cocartesian fibrations `F^*𝒬_• → G^*𝒬_•` over `A`; likewise for `Eq` and
equivalences; `(s, t)` is a bifibration and an isofibration; for every cocartesian fibration `p : E → B` with small
fibers classified by `F`, `Hom_{B×B}(E⁰, E¹)` is the pullback of the universal morphism classifier along `F × F`
(Cisinski–Nguyen, 7.8).

*Needs:* §6.4.3, §6.4.5.

### 6.5 The homotopy category of cocartesian fibrations over a base

This section defines the Kan complexes `Map♯_A(X, Y)` of morphisms of cocartesian fibrations (§6.5.1), transport
along an edge of `Fun(A, 𝒬)` (§6.5.2), the homotopy category `hcoCart(A)` (§6.5.5), and the Grothendieck
construction `Gr_A : h Fun(A, 𝒬) → hcoCart(A)` (§6.5.6), which §6.7.1 proves to be an equivalence.

**6.5.1.** Define the simplicial sets of morphisms of cocartesian fibrations (Cisinski–Nguyen, 5.1–5.3; Cisinski,
Lemma 5.3.18, 5.3.19). For cocartesian fibrations `X → A`, `Y → A`, `Map♯_A(X, Y)` is the simplicial set whose
`n`-simplices are the maps `(Δ[n])♯ × X♮ → Y♮` over `A♯`; it is the core of the ∞-category `Fun^{CCart}_{/A}(X, Y)`
of cocartesian functors (Part CartesianFibrations §4.1, tag 02T1; Tau Ceti `SSet.coCartesianFunctors`), hence a Kan
complex. `Equiv♯_A(X, Y)` is the union of the components of the equivalences. Prove: if `F, G : A → 𝒬` classify
`X, Y`, then `Map♯_A(X, Y)` is the fiber over `(F, G)` of `Fun(A, Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)) → Fun(A, 𝒬) × Fun(A, 𝒬)` and
`Equiv♯_A(X, Y)` the fiber of `Fun(A, Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹))`; for every simplicial set `K`,
`Fun(K, Map♯_A(X, Y)) ≅ Map♯_{K×A}(K × X, K × Y)`; composition maps `Map♯_A(X, Y) × Map♯_A(Y, Z) → Map♯_A(X, Z)` are
strictly associative and unital.

*Needs:* §6.4.6; Tau Ceti `MarkedSSet.mapSharp`, `SSet.coCartesianFunctors`.

**6.5.2.** Construct the transport morphism of a cocartesian fibration over `Δ[1] × A` (Cisinski–Nguyen, 5.5;
Cisinski, 5.3.14). Let `W → Δ[1] × A` be a cocartesian fibration with fibers `W₀, W₁ → A` over the endpoints. A
transport of `W` is a map `φ : (Δ[1])♯ × W₀♮ → W♮` over `(Δ[1] × A)♯` restricting to the inclusion on `{0} × W₀`;
it exists because `{0} × W₀♮ → (Δ[1])♯ × W₀♮` is marked left anodyne, and its restriction `φ₁ : W₀ → W₁` is a
morphism of cocartesian fibrations over `A`. Prove (Cisinski–Nguyen, Prop. 5.6; Cisinski, Prop. 5.3.15): any two
transports are homotopic relative to `{0} × W₀` over `Δ[1] × A`, so the class of `φ₁` in `π₀ Map♯_A(W₀, W₁)`
depends only on `W`; `φ₁` is an equivalence of cocartesian fibrations if and only if the classifying map
`Δ[1] → Fun(A, 𝒬)` of `W` is an isomorphism (Cisinski, Prop. 5.3.16), by the pointwise criterion for isomorphisms
of `Fun(A, 𝒬)`, §6.2.6 applied to `W_{Δ[1]×{a}}`, and the fiberwise criterion for equivalences of cocartesian
fibrations.

*Needs:* §6.2.3, §6.2.6, §6.5.1; Part CartesianFibrations §2.3 (tag 028B), §5.2; Part InfinityCategoryFoundations
§7.2 (tag 01DK).

**6.5.3.** Construct the comparison map (Cisinski–Nguyen, (5.2), 5.7; Cisinski, 5.3.17). Applying §6.5.2 to the
cocartesian fibration over `Δ[1] × Fun(Δ[1], 𝒬)` classified by evaluation gives a map
`Fun(Δ[1], 𝒬) → Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)` over `𝒬 × 𝒬`, well defined up to homotopy over `𝒬 × 𝒬` (Cisinski–Nguyen, Prop.
5.6), which restricts to a map from the simplicial subset `Isom(𝒬) ⊆ Fun(Δ[1], 𝒬)` of isomorphisms to
`Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)`, the square being a pullback (Cisinski, (5.3.17.3)). Taking `Fun(A, −)` and fibers over
`(F, G)` gives, for cocartesian fibrations `X, Y` over `A` classified by `F, G`, a commutative square of Kan complexes
with horizontal maps `Hom_{Fun(A,𝒬)}(F, G) → Map♯_A(X, Y)` and `Hom_{Fun(A,𝒬)^≃}(F, G) → Equiv♯_A(X, Y)`, natural in
`A`.

*Needs:* §6.5.1, §6.5.2; Part InfinityCategoryFoundations §10.1.

**6.5.4.** Construct the weighted nerve of a diagram of cocartesian fibrations (the functor `λ` of Cisinski–Nguyen,
5.4, for the nerve of a category). Let `I` be a category and `T : I ⥤ coCart′(A)` a functor to the category of
cocartesian fibrations over `A` and their morphisms. `N^T(I)` is the weighted nerve (Part CartesianFibrations §4.2,
tag 025X) of the underlying diagram of simplicial sets: its `n`-simplices are the pairs of a chain `i₀ → … → i_n`
in `I` and maps `τ_k : Δ[k] → T(i_k)`, `0 ≤ k ≤ n`, with `T(i_k → i_l) ∘ τ_k = τ_l|Δ^{0..k}`; it maps to `N(I) × A`
by the chain and the image of `τ_n` in `A`. Prove: `N^T(I) → N(I) × A` is a cocartesian fibration, an edge `(τ₀,
τ₁)` being cocartesian if and only if `τ₁` is a cocartesian edge of `T(i₁) → A`; its restriction over `{i} × A` is
`T(i)`; for `I = [1]` and `T = (f : X → Y)` the map `(Δ[1])♯ × X♮ → N^f([1])♮` sending `(α, x)` to the simplex with
`τ_k = x|Δ^{0..k}` for `α(k) = 0` and `τ_k = f(x|Δ^{0..k})` for `α(k) = 1` is a transport in the sense of §6.5.2,
with restriction `f`; the construction is compatible with restriction along functors `J ⥤ I` and with base change
in `A`; `N^T(I)` has small fibers if every `T(i)` has. The route: a horn `Λ[n, k] → N^T(I)`, `k < n`, over an
`n`-simplex of `N(I) × A` contains the face opposite to `n`, so it amounts to a horn in `T(i_n)`, which is filled
in the inner fibration `T(i_n) → A`, for `k = 0` using that the transition maps preserve cocartesian edges.

*Needs:* Part CartesianFibrations §1.1, §1.3 (tag 01UA), §4.2 (tags 025X, 0263).

**6.5.5.** Define the homotopy category of cocartesian fibrations (Cisinski–Nguyen, 1.12, 5.8). `hcoCart(A)` has as
objects the cocartesian fibrations over `A` with small fibers and as morphisms `π₀ Map♯_A(X, Y)`; it is the full
subcategory, on fibrant objects with small fibers, of the homotopy category of the cocartesian model structure over
`A♯`. API: base change functors `f^* : hcoCart(A) → hcoCart(B)`; the `hKan`-enriched refinement with morphism
objects `Map♯_A(X, Y)`.

*Needs:* §6.5.1; Part CartesianFibrations §5.3, §5.4.

**6.5.6.** Construct the Grothendieck construction on homotopy categories (Cisinski–Nguyen, Prop. 5.9): the functor
`Gr_A : h Fun(A, 𝒬) → hcoCart(A)` sending `F` to `F^*𝒬_•` and the class of `α : F → G` to the class of the
transport `φ₁` of the fibration classified by `α` (§6.5.2). The route for functoriality: for a 2-simplex `W → Δ[2]
× A` the composite of transports over `0 → 1` and `1 → 2` is a transport over `0 → 2` because cocartesian edges
compose, and transports are unique up to homotopy. API: naturality in `A`; on morphism sets `Gr_A` is `π₀` of the
comparison map of §6.5.3.

*Needs:* §6.5.2, §6.5.3, §6.5.5.

### 6.6 Equivalences of fibrations as isomorphisms of 𝒬

This section proves univalence: the identity section of the universal equivalence classifier is a categorical
equivalence (§6.6.2), so that the spaces of isomorphisms in `Fun(A, 𝒬)` are the spaces of equivalences of the
classified fibrations (§6.6.3), and pulling back `q_univ` classifies cocartesian fibrations with small fibers up to
equivalence (§6.6.4).

**6.6.1.** Prove (Cisinski–Nguyen, Prop. 6.2; Cisinski, proof of Prop. 5.3.13). The target map
`t : Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹) → 𝒬` is a trivial Kan fibration; so is the source map. The route: a lifting problem against
a monomorphism `K → L` is exactly the extension problem of Part CartesianFibrations §6.2.6 (Cisinski–Nguyen, Thm 2.4)
with small fibers, together with §6.2.2 for the classifying maps; the source map is an isofibration of ∞-categories
(§6.4.6) with a section, the identity section, which is a categorical equivalence because it is also a section of `t`;
so the source map is a categorical equivalence and an isofibration, hence a trivial Kan fibration (Part
InfinityCategoryFoundations §7.6, tag 01G7).

*Needs:* §6.2.2, §6.4.6; Part CartesianFibrations §6.2.6 (Cisinski–Nguyen, Thm 2.4); Part
InfinityCategoryFoundations §7.6 (tag 01G7).

**6.6.2.** Prove univalence (Cisinski–Nguyen, Thm 6.3; Cisinski, Prop. 5.3.13). The identity section
`𝒬 → Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)` is a monomorphism and a categorical equivalence, so that `𝒬 → Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹) → 𝒬 × 𝒬`
is a path object of `𝒬` in the Joyal model structure. The route: it is a section of the trivial fibration `t`; `(s,
t)` is an isofibration by §6.4.6.

*Needs:* §6.6.1.

**6.6.3.** Prove (Cisinski–Nguyen, Prop. 6.5, Cor. 6.6; Cisinski, Prop. 5.3.20). For every simplicial set `A` the
map `Fun(A, Isom(𝒬)) → Fun(A, Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹))` of §6.5.3 is a categorical equivalence, and for cocartesian
fibrations `X, Y` over `A` classified by `F, G` the map `Hom_{Fun(A,𝒬)^≃}(F, G) → Equiv♯_A(X, Y)` is a homotopy
equivalence of Kan complexes. The route: both targets map to `Fun(A, 𝒬)` by trivial Kan fibrations (Part
InfinityCategoryFoundations §7.2, tag 02BY, for `Isom`; §6.6.1), so the map is an equivalence between isofibrations
over `Fun(A, 𝒬) × Fun(A, 𝒬)` and induces equivalences on fibers.

*Needs:* §6.5.3, §6.6.1; Part InfinityCategoryFoundations §7.2 (tag 02BY), §10.1 (morphism spaces as fibers of
`Fun(Δ[1], C) → C × C`).

**6.6.4.** Prove the classification up to equivalence (Cisinski–Nguyen, Cor. 6.7; Cisinski, Cor. 5.3.21). For every
`A : SSet.{u+1}`, pulling back `q_univ` induces a bijection from `π₀(Fun(A, 𝒬)^≃)` to the set of equivalence
classes of cocartesian fibrations over `A` with small fibers; `Gr_A` restricts to an equivalence of the maximal
subgroupoids. API (Cisinski, Rem. 5.3.22): a commutative square from `p : X → A` to `q_univ` over `G : A → 𝒬` whose
comparison `X → G^*𝒬_•` is an equivalence of cocartesian fibrations determines an isomorphism between `G` and any
classifying map of `p`, unique up to homotopy.

*Needs:* §6.2.2, §6.6.3.

### 6.7 Morphism spaces of Fun(A, 𝒬)

This section proves that the Grothendieck construction of §6.5.6 is an equivalence of `hKan`-enriched
categories (§6.7.1 to §6.7.3) and directed univalence (§6.7.4), and characterizes the directed univalent
cocartesian fibrations (§6.7.5 to §6.7.7); it ends with the full faithfulness of universe lifting (§6.7.8).

**6.7.1.** Prove that the Grothendieck construction is an equivalence (Cisinski–Nguyen, Prop. 7.2). For every `A :
SSet.{u+1}`, `Gr_A : h Fun(A, 𝒬) → hcoCart(A)` is an equivalence of categories, naturally in `A`. The route.
Essentially surjective by §6.2.2. Full: a morphism `f : X → Y` is the transport of `N^f([1]) → Δ[1] × A` (§6.5.4),
whose classifying map may be chosen to restrict to given classifying maps of `X` and `Y` (§6.2.2). Faithful, in
three steps. (a) For a cocartesian fibration `W → Δ[1] × A` there is a map `r : W → W₁` over `A` which is the
identity on `W₁`, preserves cocartesian edges and restricts on `W₀` to a transport `φ₁`: lift in the square with
left side the marked left anodyne map `{0} × W♮ ∪ (Δ[1])♯ × W₁♮ → (Δ[1])♯ × W♮` and right side `W♮ → (Δ[1] × A)♯`,
over the map `(s, w) ↦ (max(s, α(w)), σ(w))`, and restrict to `{1} × W`. The map `W → N^{φ₁}([1])`, `w ↦ (τ_k)`
with `τ_k = w|Δ^{0..k}` if `α(k) = 0` and `τ_k = r(w|Δ^{0..k})` if `α(k) = 1`, is a morphism of cocartesian
fibrations over `Δ[1] × A` which is the identity over `∂Δ[1] × A`, hence an equivalence.
(b) If `W`, `W′` over `Δ[1] × A` agree over `∂Δ[1] × A` and are related by an equivalence which is the identity
there, their classifying maps `c, c′`, chosen equal on `∂Δ[1] × A`, define the same morphism of `h Fun(A, 𝒬)`: the
equivalence is an edge `e` of `Fun(A, Eq_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹))` over `(c, c′)` whose endpoints lie in the image of the
identity section `ι`; `Fun(A, ι)` is an equivalence of ∞-categories (§6.6.2), so the class of `e` is the image of
the class of an edge `c₀` of `Fun(A, 𝒬)`, and applying the source and target maps, both left inverse to `ι`, gives
`[c] = [c₀] = [c′]`. (c) If `f, g : X → Y` are joined by an edge `(Δ[1])♯ × X♮ → Y♮` of `Map♯_A(X, Y)`, then §6.5.4
for the corresponding morphism `Δ[1] × X → Δ[1] × Y` over `Δ[1] × A` gives a cocartesian fibration over `Δ[1] ×
Δ[1] × A` whose classifying map is a homotopy relative to the endpoints between classifying maps of `N^f([1])` and
`N^g([1])`. Hence two edges of `Fun(A, 𝒬)` with homotopic transports are homotopic.

*Needs:* §6.2.2, §6.5.2, §6.5.4, §6.5.6, §6.6.1, §6.6.2; Part CartesianFibrations §2.3 (tag 028B), §5.2.4
(pushout-products of marked left anodyne maps with monomorphisms).

**6.7.2.** Prove the computation of morphism spaces (Cisinski–Nguyen, Cor. 7.3). For cocartesian fibrations `X, Y`
over `A` with small fibers classified by `F, G`, the comparison map `Hom_{Fun(A,𝒬)}(F, G) → Map♯_A(X, Y)` of §6.5.3
is a homotopy equivalence of Kan complexes. The route: for every simplicial set `K`,
`Fun(K, Hom_{Fun(A,𝒬)}(F, G)) ≅ Hom_{Fun(K×A,𝒬)}(F_K, G_K)` and `Fun(K, Map♯_A(X, Y)) ≅ Map♯_{K×A}(K × X, K × Y)`
(§6.5.1); §6.7.1 over `K × A` shows that the map induces a bijection on `π₀ Fun(K, −)` for all `K`.

*Needs:* §6.5.1, §6.5.3, §6.7.1.

**6.7.3.** Prove the enriched form (Cisinski–Nguyen, Rem. 8.14). The maps of §6.7.2 are compatible in `hKan` with
the composition laws (Part InfinityCategoryFoundations §10.4, tag 01PQ, on the left; composition of maps on the
right), so `Gr_A` refines to an equivalence of `hKan`-enriched categories from the enriched homotopy category of
`Fun(A, 𝒬)` (tag 01PV) to the `hKan`-enriched `hcoCart(A)`, naturally in `A`. The route: by the Yoneda lemma in
`hKan` it suffices to check compatibility after `π₀ Fun(K, −)` for Kan complexes `K`, where it is the functoriality
of `Gr_{K×A}`.

*Needs:* §6.5.6, §6.7.2; Part InfinityCategoryFoundations §10.4 (tags 01PQ, 01PV).

**6.7.4.** Prove directed univalence (Cisinski–Nguyen, Thm 7.6). The comparison map
`Fun(Δ[1], 𝒬) → Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹)` of §6.5.3 is an equivalence of ∞-categories over `𝒬 × 𝒬`. The route: both sides
are bifibrations over `𝒬 × 𝒬` (§6.4.4, §6.4.6); on fibers over `(X, Y)` the map is that of §6.7.2 for `A = Δ[0]`;
conclude by the fiberwise criterion of §6.4.4.

*Needs:* §6.4.4, §6.4.6, §6.7.2.

**6.7.5.** Define directed univalent cocartesian fibrations (Cisinski–Nguyen, 7.8, Def. 7.9). For a cocartesian
fibration `p : E → B` of ∞-categories with small fibers classified by `F`, the comparison map
`Fun(Δ[1], B) → Hom_{B×B}(E⁰, E¹)` over `B × B` is the map induced by `Fun(Δ[1], F)`, the map of §6.5.3 and the
pullback square of §6.4.6; `p` is directed univalent if it is an equivalence of ∞-categories. API: on fibers over
`(a, b)` the comparison map is the parametrized covariant transport `Hom_B(a, b) → Fun(E_a, E_b)^≃` of Part
CartesianFibrations §7.3 (tag 02RM) up to homotopy.

*Needs:* §6.4.6, §6.5.3; Part CartesianFibrations §7.3.

**6.7.6.** Prove (Cisinski–Nguyen, Thm 7.10). A cocartesian fibration `p : E → B` of ∞-categories with small fibers
is directed univalent if and only if its classifying functor `B → 𝒬` is fully faithful. The route: the comparison
map is a map of bifibrations over `B × B`, so it is an equivalence if and only if it is one on fibers; on the fiber
over `(a, b)` it factors the map `Hom_B(a, b) → Hom_𝒬(Fa, Fb)` through the equivalence of §6.7.4; two-out-of-three.

*Needs:* §6.4.4, §6.7.4, §6.7.5; Part InfinityCategoryFoundations §10.1 (morphism spaces), §12.1 (fully faithful
functors, tag 01JH).

**6.7.7.** Prove the parametrized form of Cisinski–Nguyen, Thm 7.10 (proved here from its *Needs:* items). Let `B`
be an ∞-category, `A` a simplicial set and `E → B × A` a cocartesian fibration with small fibers, classified by
`c : B → Fun(A, 𝒬)`. Then `c` is fully faithful if and only if for all vertices `b, b′` of `B` the composite of
`Hom_B(b, b′) → Hom_{Fun(A,𝒬)}(c b, c b′)` with the equivalence of §6.7.2 is a homotopy equivalence onto
`Map♯_A(E_b, E_{b′})`. The route: the fiber `E_b → A` is classified by `c b`; `c` is fully faithful if and only if
every `Hom_B(b, b′) → Hom_{Fun(A,𝒬)}(c b, c b′)` is a homotopy equivalence (Part InfinityCategoryFoundations §12.1,
tag 01JH); compose with the homotopy equivalence of §6.7.2 and use two out of three.

*Needs:* §6.7.2; Part InfinityCategoryFoundations §12.1 (tag 01JH).

**6.7.8.** Prove that universe lifting is fully faithful (Cisinski–Nguyen, 8.5). For `u ≤ v` the map `ℓ : 𝒬.{u} →
𝒬.{v}` of §6.2.5 is fully faithful, with essential image the ∞-categories in `SSet.{v}` equivalent to a `u`-small
one. The route: the comparison map of §6.7.5 depends, up to homotopy over `B × B`, only on the fibration, by the
uniqueness of transports (§6.5.2); for the universe lift of `q_univ.{u}` it is therefore the universe lift of the
comparison map of `q_univ.{u}`, an equivalence by §6.7.4; apply §6.7.6 in the universe `v`.

*Needs:* §6.2.5, §6.5.2, §6.7.4, §6.7.5, §6.7.6.

### 6.8 The universal left fibration

This section restricts the preceding results to left fibrations: the universal left fibration over `𝒬_Kan`
(§6.8.1), the extension of left fibrations along monic categorical equivalences (§6.8.2), the characterization of
the Kan fibrations among left fibrations by their classifying maps (§6.8.3), and the groupoidal forms of univalence
and directed univalence (§6.8.4, §6.8.5).

**6.8.1.** Define `𝒬_Kan` and the universal left fibration `p_univ : 𝒬_{Kan,•} → 𝒬_Kan` (Cisinski, Def. 5.2.3, Cor.
5.2.8; Cisinski–Nguyen, 3.9). `𝒬_Kan ⊆ 𝒬` is the simplicial subset of the simplices whose associated map `X → Δ[n]`
is a left fibration, and `p_univ` is the restriction of `q_univ`. Prove: `𝒬_Kan` is the full subcategory of `𝒬`
spanned by the small Kan complexes (a cocartesian fibration is a left fibration if and only if its fibers are Kan
complexes, Part CartesianFibrations §1.3); `p_univ` is a left fibration; a map with small fibers is a left
fibration if and only if it is classified by a map to `𝒬_Kan`; `𝒬_Kan` is an ∞-category (Cisinski, Thm 5.2.10);
`(𝒬_Kan)ᵒᵖ` classifies right fibrations with small fibers after passing to opposites.

*Needs:* §6.2.1–§6.2.3; Part CartesianFibrations §1.3.

**6.8.2.** Prove (Cisinski, Cor. 5.2.11). Let `i : K → L` be a monomorphism and a categorical equivalence. Every
left fibration `X → K` with small fibers is isomorphic over `K` to `K ×_L Y` for a left fibration `Y → L` with
small fibers; dually for right fibrations. The route: Cisinski–Nguyen Cor. 2.5 gives a cocartesian fibration `Y →
L` with small fibers; reduce to `L` an ∞-category by an inner anodyne map, which is bijective on vertices; then
every vertex of `L` is isomorphic to one in the image of `K`, so every fiber of `Y` is equivalent to a fiber of
`X`, a Kan complex, and `Y → L` is a left fibration (Part CartesianFibrations §1.3, tag 01UM).

*Needs:* §6.8.1; Part CartesianFibrations §1.3 (tag 01UM), §3.1, §6.3.1 (Cisinski–Nguyen, Cor. 2.5).

**6.8.3.** Prove (Cisinski, Prop. 5.2.13; Cisinski–Nguyen, 3.9). A left fibration `p : X → A` with small fibers,
classified by `F`, is a Kan fibration if and only if `F` carries every edge to an isomorphism; the restriction of
`p_univ` over the core `(𝒬_Kan)^≃` is a Kan fibration which classifies Kan fibrations with small fibers. The route:
§6.2.6, since every edge of `X` is cocartesian, and a left fibration which is a cartesian fibration all of whose
edges are cartesian is a right fibration (Part CartesianFibrations §1.3, tag 01UM), hence, being also a left
fibration, a Kan fibration (Part InfinityCategoryFoundations §5.3, tag 014L).

*Needs:* §6.2.6, §6.8.1; Part CartesianFibrations §1.3 (tag 01UM); Part InfinityCategoryFoundations §5.3 (a morphism
is a Kan fibration if and only if it is a left and a right fibration, tag 014L).

**6.8.4.** Prove the groupoidal forms of §6.6 and §6.7 (Cisinski, Prop. 5.3.13, Lemma 5.3.18, Prop. 5.3.20, Cor.
5.3.21, Rem. 5.3.22; Cisinski–Nguyen, Rem. 7.7). For left fibrations `X, Y` over `A` with small fibers classified
by `F, G : A → 𝒬_Kan`: `Map♯_A(X, Y)` is the Kan complex `Map_A(X, Y)` of maps over `A`; the identity section of
`Eq_{𝒬_Kan×𝒬_Kan} → 𝒬_Kan × 𝒬_Kan`, the restriction of the universal equivalence classifier, is a monomorphism and
a categorical equivalence; `Hom_{Fun(A,𝒬_Kan)}(F, G) → Map_A(X, Y)` is a homotopy equivalence; pulling back
`p_univ` induces a bijection from `π₀(Fun(A, 𝒬_Kan)^≃)` to the set of isomorphism classes of left fibrations with
small fibers in the homotopy category of the covariant model structure over `A`; `h Fun(A, 𝒬_Kan)` is equivalent,
as an `hKan`-enriched category and naturally in `A`, to the full subcategory of that homotopy category on such
objects. The route: restrict §6.6.1–§6.6.4 and §6.7.1–§6.7.3 to the full subcategory `𝒬_Kan`, using that a
cocartesian fibration equivalent to a left fibration is a left fibration and that the weak equivalences between
left fibrations in the covariant model structure are the fiberwise homotopy equivalences (Part
InfinityCategoryFoundations §9.1, §9.2). The invariance of the covariant and contravariant model structures under
categorical equivalences of the base (Cisinski, Thm 5.2.14) and the finality of categorical equivalences (Cisinski,
Prop. 5.3.1, Cor. 5.3.2) are Part InfinityCategoryFoundations §9.5.

*Needs:* §6.6.1–§6.6.4, §6.7.1–§6.7.3, §6.8.1; Part InfinityCategoryFoundations §9.1 (the covariant model
structure), §9.2 (the fiberwise criterion for covariant equivalences between left fibrations), §9.5.

**6.8.5.** Prove (Cisinski–Nguyen, Cor. 7.12, Rem. 7.7). The universal left fibration `p_univ` is directed
univalent, and its classifying map is the fully faithful inclusion `𝒬_Kan ⊆ 𝒬`; equivalently
`Fun(Δ[1], 𝒬_Kan) → Hom_{𝒬_Kan×𝒬_Kan}` is an equivalence over `𝒬_Kan × 𝒬_Kan`. The route: §6.7.6 for the inclusion of
the full subcategory `𝒬_Kan`, which classifies `p_univ`.

*Needs:* §6.7.6, §6.8.1; Part InfinityCategoryFoundations §12.1 (tag 01JH).

### 6.9 Comparison of 𝒬 with QC

This section compares the two constructions: covariant transport representations of `q_univ` and the
classifying map of `QC_Obj → QC` give mutually inverse equivalences `𝒬 ≃ QC` compatible with the universal
fibrations (§6.9.3), under which classifying maps correspond to transport representations (§6.9.4); it also
transfers the morphism-space form of the classification to `QC` (§6.9.5) and proves the cartesian duals (§6.9.6).

**6.9.1.** Prove that elements fibrations have small fibers (no locator; proved here from its *Needs:* items). For
every `F : C → QC`, `C : SSet.{u+1}`, the projection `∫_C F → C` of §4.1 (tag 026J) has small fibers in the sense of
§6.1.1; in particular `V : QC_Obj → QC` has small fibers. Consequently every essentially small cocartesian fibration
over `C` is equivalent, as a cocartesian fibration over `C`, to one with small fibers. The route: a simplex of `∫_C F`
over `σ : Δ[n] → C` is an extension of the simplicial functor `Path[n] → 𝐐𝐂𝐚𝐭` given by `F ∘ σ` to the cone, which
amounts to maps from cubes to the simplicial sets `F(σ(i))` of `SSet.{u}`; the second statement by the universality
theorem (§4.3, tag 028K).

*Needs:* §6.1.1; §3.2 (tags 0210, 0212), §4.1 (tag 026J), §4.3 (tag 028K); Part InfinityCategoryFoundations §1.0
(tag 00KS).

**6.9.2.** Construct the comparison functors (no locator; constructed here from its *Needs:* items). `Ψ : 𝒬 → QC` is a
covariant transport representation of `q_univ` (§4.2, tag 028V; §4.3, tag 019S), which exists because `q_univ` is
essentially small; `Φ : QC → 𝒬` is a classifying map of `V : QC_Obj → QC` (§6.2.2, §6.9.1). Both `𝒬` and `QC` are
simplicial sets in `SSet.{u+1}`, the size of base allowed in §4.3.

*Needs:* §6.1.1, §6.2.2, §6.9.1; §4.2 (tag 028V), §4.3 (tags 028K, 019S).

**6.9.3.** Prove that `Ψ` and `Φ` are mutually inverse equivalences of ∞-categories, under which the universal
cocartesian fibrations correspond: `Ψ^*QC_Obj` is equivalent to `𝒬_•` over `𝒬` and `Φ^*𝒬_• ≅ QC_Obj` over `QC`
(Cisinski–Nguyen, Rem. 8.14, for the equivalence `𝒬 ≃ QC`; the correspondence of the universal fibrations is
proved here from its *Needs:* items). The route: for every simplicial set `K` in `SSet.{u+1}`, `π₀(Fun(K, 𝒬)^≃)` and
`π₀(Fun(K, QC)^≃)` are both in bijection with the set of equivalence classes of cocartesian fibrations over `K`
with small fibers (§6.6.4; §4.3, tag 028K, with §6.9.1); since `Ψ^*QC_Obj = ∫_𝒬 Ψ` is equivalent to `𝒬_•` and
`Φ^*𝒬_• ≅ QC_Obj`, composition with `Ψ`, respectively `Φ`, corresponds to the identity of that set; taking `K = QC`
and `K = 𝒬` shows that `Ψ ∘ Φ` and `Φ ∘ Ψ` are isomorphic to the identities.

*Needs:* §6.6.4, §6.9.1, §6.9.2; §4.1 (tag 02S7), §4.3 (tags 028K, 0296).

**6.9.4.** Prove the comparison of classifying maps and transport representations (no locator; proved here from
its *Needs:* items). For a cocartesian fibration `U : E → C` with small fibers classified by `F : C → 𝒬`, `Ψ ∘ F` is a
covariant transport representation of `U`: `Tr_{E/C} ≅ Ψ ∘ F` in `Fun(C, QC)`. `Ψ` restricts to an equivalence
`𝒬_Kan → 𝒮` under which `p_univ` corresponds to the left fibration `𝒮_* → 𝒮` of §3.2 (tag 01ZX). The route: `U` is a
pullback of `q_univ` along `F` (§6.2.2) and `Ψ` is a covariant transport representation of `q_univ` (§6.9.2), so the
base change item of §4.2.1 gives the first clause. For the second, `𝒬_Kan` is spanned by the small Kan complexes
(§6.8.1), which `Ψ` carries to vertices of `𝒮`, and §6.9.3 makes the restriction fully faithful and essentially
surjective onto `𝒮`; `p_univ` is the restriction of `q_univ` and `𝒮_* → 𝒮` is equivalent over `𝒮` to the restriction
of `V` (§3.2, tag 0215), so the correspondence of universal fibrations of §6.9.3 restricts.

*Needs:* §6.2.2, §6.8.1, §6.9.2, §6.9.3; §3.2 (tag 01ZX), §3.1.4, §3.2 (tag 0215), §4.2.1, §4.3 (tag 019S).

**6.9.5.** Prove the morphism-space form of the classification for `QC` (no locator; proved here from its *Needs:*
items). For `F, G : C → QC`, `Hom_{Fun(C,QC)}(F, G)` is homotopy equivalent to the core of
`Fun^{CCart}_{/C}(∫_C F, ∫_C G)`, compatibly with composition in `hKan` and naturally in `C`; on `π₀` it carries the
class of an edge `Δ[1] → Fun(C, QC)` which is a covariant transport representation of a cocartesian fibration
`W → Δ[1] × C` to the class of the transport `φ₁ : W₀ → W₁` of `W` (§6.5.2); a functor `B → Fun(C, QC)` is fully
faithful under the criterion of §6.7.7. The route: transport `Ψ` to `𝒬` by §6.9.3 and §6.9.4 and apply §6.7.2, §6.7.3;
on `π₀` this is the description of `Gr_C` (§6.5.6).

*Needs:* §6.5.6, §6.7.2, §6.7.3, §6.9.3, §6.9.4.

**6.9.6.** Prove the cartesian duals (no locator; proved here from its *Needs:* items). A map `U : E → C` with small
fibers is a cartesian fibration if and only if `Uᵒᵖ : Eᵒᵖ → Cᵒᵖ` is classified by a map `Cᵒᵖ → 𝒬`; the statements
§6.2.2, §6.6.4 and §6.7.1–§6.7.3 and the extension statement Cisinski–Nguyen Cor. 2.5 hold for cartesian fibrations
over `C` with `Fun(Cᵒᵖ, 𝒬)` in place of `Fun(C, 𝒬)`, the classifying functor taking the value `(E_c)ᵒᵖ` at `c`. The
classifying functor with value `E_c` is the subject of Layer 7. The route: `Uᵒᵖ` is a cocartesian fibration (Part
CartesianFibrations §1.3, tag 01UD) whose fiber over `c` is `(E_c)ᵒᵖ`; apply the cited statements to it, passing to
opposites preserving pullbacks, small fibers, monomorphisms and categorical equivalences.

*Needs:* §6.2.2, §6.6.4, §6.7.1–§6.7.3; Part CartesianFibrations §1.3 (tag 01UD), §6.3.1 (Cisinski–Nguyen, Cor.
2.5).

### Examples

- The vertices of `𝒬.{u}` are the ∞-categories `X : SSet.{u}`; `𝒬.{u}` lies in `SSet.{u+1}` and its set of vertices
  is not `u`-small (the discrete simplicial sets on the types of `Type u` are distinct vertices).
- The fiber of `q_univ` over the vertex `X` is `X`. An edge of `𝒬` from `X` to `Y` is a cocartesian fibration `W →
  Δ[1]` with fibers `X` and `Y`; its transport is a functor `X → Y`, and every functor `f` arises from the weighted
  nerve `N^f([1])` (§6.5.4). Direction witness: `{1} ⊆ Δ[1]` is a cocartesian fibration and defines an edge of `𝒬`
  from `∅` to `Δ[0]`, while `{0} ⊆ Δ[1]` is not a cocartesian fibration, and `𝒬` has no edge from `Δ[0]` to `∅`.
- An edge of `𝒬` is an isomorphism if and only if its transport functor is an equivalence of ∞-categories (§6.2.6);
  the edge from `∅` to `Δ[0]` is not.
- For `n = 2`, `X = Δ^{1,2}` and `Y = Δ^{1,2} ⊔ Δ[0]`, with the extra point over `2`, are cocartesian fibrations
  over `Δ[2]` whose restrictions over `Δ^{0,1}` have the same cartesian and cocartesian edges and are not cartesian
  fibrations; the morphism `X → Y` over `Λ[2, 0]` sending `2` to the extra point does not extend. So the existence
  of cartesian lifts cannot be dropped in §6.3.1.
- The inclusion `{n} ⊆ Δ[n]` is a left fibration and not a Kan fibration for `n > 0` (compare Cisinski, Rem.
  5.3.4): its classifying map `Δ[n] → 𝒬_Kan` carries the edge `n − 1 → n` to the non-invertible edge from `∅` to
  `Δ[0]` (§6.8.3).
- The projection `A × X → A` for a small ∞-category `X` is classified by the constant map at `X`, which factors
  through `𝒬^≃`.
- The path fibration `Fun(Δ[1], B) → B × B` is a bifibration (§6.4.4) and is not a left or a right fibration unless
  `B` is a Kan complex.

### Dependencies

The layer uses Mathlib's `Small`, `Shrink`, the universe lift, categories of elements and the equivalence between
presheaves over a slice and presheaves over a category of elements; and Tau Ceti's `MarkedSSet.mapSharp` and the
∞-categories of cocartesian functors. From Part InfinityCategoryFoundations it uses the homotopy coherent nerve
(§1.0), Kan fibrations as left and right fibrations (§5.3), slices of ∞-categories (§5.6), `Isom` (§7.2),
isofibrations of simplicial sets (§7.3), the Joyal model structure (§7.6), the covariant model structure, its weak
equivalences and its invariance (§9.1, §9.2, §9.5), morphism spaces, oriented fiber products and the composition law
(§10.1, §10.3, §10.4), fully faithful functors (§12.1) and essentially small inner fibrations (§14.4). From Part
CartesianFibrations it uses cartesian edges and cartesian fibrations (§1.1, §1.2, §1.3), equivalences over a base
(§2.2, §2.3), covariant transport (§3.1), the weighted nerve (§4.2), marked simplicial sets and the cocartesian model
structure (§5.1 to §5.4), the pullback of cellular marked right anodyne extensions and the extension of equivalences
(§6.2.2, §6.2.6), the extension properties of cocartesian fibrations (§6.3.1, §6.3.3, §6.3.4, §6.3.5, §6.3.7) and
parametrized transport (§7.3). From this Part it uses §3.1, §3.2, §4.1, §4.2 and §4.3, in §6.9 only.

## Layer 7: Twisted arrows, the opposition functor and contravariant transport

This layer turns the classification of cocartesian fibrations of Layer 4 into a classification of cartesian
fibrations. Its targets are: for an ∞-category `C`, the projection `(λ₋, λ₊) : Tw(C) → Cᵒᵖ × C` of twisted arrows is
a left fibration (§7.1.9); the opposition functor `σ : QC → QC` is given on objects by `C ↦ Cᵒᵖ` (§7.2.7), is an
involution (§7.2.8) and is isomorphic to the identity on `𝒮` (§7.2.10); and essentially small cartesian fibrations
over a simplicial set `C` are classified by functors `Cᵒᵖ → QC` up to isomorphism (§7.3.3), with the universal
cartesian fibration over `QCᵒᵖ` (§7.3.4) and the classification of right fibrations by functors `Cᵒᵖ → 𝒮` (§7.3.5).

The sections form a chain. §7.0.1 makes a simplicial natural transformation induce a natural transformation of
homotopy coherent nerves, which §7.2.6, §7.2.8 and §7.2.10 use. §7.1 defines the twisted arrows of a simplicial set
(§7.1.2, §7.1.3) and proves that their projection is a left fibration (§7.1.9, from the relative form §7.1.8), so
that `Tw(C)` is an ∞-category (§7.1.10), is a Kan complex when `C` is one (§7.1.11), and then has trivial Kan
fibrations as projections (§7.1.15, from §7.1.14). §7.2 uses these to replace a locally Kan simplicial category `E`
by the simplicial category `E^≍`, which maps to both `E` and its conjugate and is a model for `E` (§7.2.2, from
§7.1.11 and §7.1.15); applied to `QCat` (§7.2.4, §7.2.5) it yields `σ` (§7.2.6) and its three properties. §7.3
defines the contravariant transport representation of an essentially small cartesian fibration `U : E → C` as
`σ ∘ Tr_{Eᵒᵖ/Cᵒᵖ}` (§7.3.1, from §7.2.6 to §7.2.8 and §4.1 to §4.3) and transfers the universality theorem along
`σ` (§7.3.3 to §7.3.5); the case of right fibrations also uses §7.2.10 and the corepresentable functors of §5.7.

Every route in this layer uses only EnrichedCategories §1.1.1, Parts InfinityCategoryFoundations and
CartesianFibrations and Layers 3 to 5 of this Part. Cospans, couplings, conjugate and dual fibrations are outside this
roadmap. The equivalences of ∞-categories `Fun(Cᵒᵖ, QC) ≃ Cart(C)` and `Fun(Cᵒᵖ, 𝒮) ≃ RFib(C)`, natural in `C`, are
outside this roadmap: for `Cat∞` and spaces they are GeneralizedCohomology §2.11 (see Scope and ownership).

### 7.0 Simplicial natural transformations and homotopy coherent nerves

Simplicial categories are categories enriched over `SSet` (`CategoryTheory.SimplicialCategory`,
`CategoryTheory.EnrichedFunctor SSet C D` for simplicial functors, `CenterUnitGradedNatTrans SSet F G`, that is
`CategoryTheory.GradedNatTrans (𝟙_ (Center SSet)) F G` (EnrichedCategories §1.1.1), for simplicial natural
transformations `F ⟶ G`). Mathlib's `CategoryTheory.EnrichedNatTrans F G` is the
underlying ordinary natural transformation; passing to it is injective but not surjective, since `Δ[0]` does not
separate simplicial sets. The homotopy coherent nerve `N^hc` in Kerodon's orientation, the conjugate `E^c` of a
simplicial category `E` with `Hom_{E^c}(X, Y) = Hom_E(X, Y)ᵒᵖ`, its functoriality, the fact that `E^c` is locally
Kan if and only if `E` is, the adjunction `Path ⊣ N^hc` and the identification of `N^hc` of a constant simplicial
category with the nerve are those of Part InfinityCategoryFoundations §1.0 (Kerodon, Ex. 2.4.2.12, tag 00KE; Rem.
2.4.2.13, tag 00KF; Rem. 2.4.2.15, tag 00KH; Def. 2.4.3.5, tag 00KS; Rem. 2.4.3.6, tag 00KT; Rem. 2.4.3.8, tag
00KV; Ex. 2.4.3.12, tag 00KZ; Cor. 2.4.4.4, tag 00L4). Mathlib's `CategoryTheory.SimplicialNerve E`, which is the
simplicial nerve of HTT (HTT, Def. 1.1.5.5, p. 22), is `N^hc(E^c)`. A simplicial functor `F` is a weak equivalence
of simplicial categories (`CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`) if and only if `F^c` is, since
`Xᵒᵖ` is a Kan complex homotopy equivalent to `Yᵒᵖ` exactly when `X` is to `Y`.

**7.0.1.** Construct the natural transformation of homotopy coherent nerves induced by a simplicial natural
transformation (Kerodon, Cor. 2.4.4.4, tag 00L4; Ex. 2.4.3.12, tag 00KZ). Let `F, G : E → E'` be simplicial
functors and `α : F → G` a simplicial natural transformation: a family of vertices `α_X ∈ Hom_{E'}(FX, GX)`,
such that for all `X, Y` the two composites `Hom_E(X, Y) → Hom_{E'}(FX, GY)` (apply `G` and precompose with
`α_X`; apply `F` and postcompose with `α_Y`) agree. Then `α` is the same datum as a simplicial functor `H_α : [1] ×
E → E'` restricting to `F` on `{0} × E` and to `G` on `{1} × E`, where `[1]` is the constant simplicial category on
the poset `{0 < 1}`. Since `N^hc` is a right adjoint it preserves products, and `N^hc([1]) = Δ[1]`; define `N^hc(α)
: Δ[1] × N^hc(E) → N^hc(E')` as `N^hc(H_α)`. It is a morphism from `N^hc(F)` to `N^hc(G)` in `Fun(N^hc(E),
N^hc(E'))` whose value at an object `X` is the edge `α_X`. API: `N^hc(α)` is compatible with whiskering by
simplicial functors on either side; `N^hc(id_F)` is the degenerate edge at `N^hc(F)`. Prove: if `E'` is locally Kan
and every `α_X` is an isomorphism of the ∞-category `N^hc(E')` (in particular if `α` is a simplicial natural
isomorphism, or if `E'` is a full simplicial subcategory of `QCat` and every `α_X` is an equivalence of
∞-categories), then `N^hc(α)` is an isomorphism of `Fun(N^hc(E), N^hc(E'))`. The route: a natural transformation
between diagrams in an ∞-category that is an isomorphism at each vertex is an isomorphism of the functor ∞-category
(Kerodon, Thm 4.4.4.4, tag 01DK).

*Needs:* Mathlib `CategoryTheory.GradedNatTrans`, `CategoryTheory.Center`; EnrichedCategories §1.1.1; Part
InfinityCategoryFoundations §1.0 (tags 00KS, 00KZ, 00L4, 00LJ), §7.2 (tag 01DK).

### 7.1 The left fibration of twisted arrows

The twisted arrow construction is defined for ordinary categories and for simplicial sets, and the two agree under
the nerve. All statements are for arbitrary simplicial sets unless an ∞-category is required. The join is
`SSet.join`, the opposite is `SSet.opFunctor`, and `Δ[n]ᵒᵖ ≅ Δ[n]` is `SSet.stdSimplex.opIso`.

**7.1.1.** Define the twisted arrow category `Tw(C)` of a category `C` (Kerodon, Constr. 8.1.0.1, tag 00AZ). An
object of `Tw(C)` is a morphism `f : X → Y` of `C`. A morphism from `f : X → Y` to `f' : X' → Y'` is a pair `(u :
X' → X, v : Y → Y')` with `f' = v ∘ f ∘ u`; the composite of `(u, v) : f → f'` and `(u', v') : f' → f''` is `(u ∘
u', v' ∘ v)`. API: the forgetful functor `λ : Tw(C) → Cᵒᵖ × C`, `(f : X → Y) ↦ (X, Y)`, is a left covering functor,
that is a discrete opfibration (Kerodon, Rem. 8.1.0.2, tag 00B1); `Tw(C)` is isomorphic over `Cᵒᵖ × C` to the
category of elements `(CategoryTheory.Functor.hom C).Elements` of the functor `Hom_C : Cᵒᵖ × C → Set` (Kerodon,
Rem. 8.1.0.3, tag 03JC); for an object `X`, the fiber `{X} ×_{Cᵒᵖ} Tw(C)` is the coslice category `C_{X/}` and the
fiber `Tw(C) ×_C {X}` is the opposite of the slice category `C_{/X}` (Kerodon, Rem. 8.1.0.6, tag 03JE); `Tw` is a
functor `Cat → Cat` commuting with `λ`; `Tw(Cᵒᵖ) ≅ Tw(C)` by `(f : X → Y) ↦ (fᵒᵖ : Y → X)`, exchanging the two
components of `λ`; for a partially ordered set `Q`, `Tw(Q) ≅ {(p, q) ∈ Qᵒᵖ × Q : p ≤ q}` (Kerodon, Ex. 8.1.0.5, tag
00B2).

*Needs:* Mathlib `CategoryTheory.Functor.hom`, `CategoryTheory.Functor.Elements`; Part InfinityCategoryFoundations
§4.1 (left covering functors, tag 01QH).

**7.1.2.** Define the simplicial set of twisted arrows `Tw(C)` of a simplicial set `C` (Kerodon, Constr. 8.1.1.1,
tag 03JG). For a finite nonempty linearly ordered set `J`, `Tw(C)(J) = Hom_{SSet}(N(Jᵒᵖ ⋆ J), C)`, where `Jᵒᵖ ⋆ J`
is the ordinal sum in which every element of `Jᵒᵖ` precedes every element of `J`; functoriality in `J` is by
precomposition. API: for each `n`, the unique isomorphism `N([n]ᵒᵖ ⋆ [n]) ≅ Δ[2n+1]` (sending `iᵒᵖ` to `n − i` and
`i` to `n + 1 + i`) identifies `n`-simplices of `Tw(C)` with `(2n+1)`-simplices of `C`, and under this
identification `d_i(σ) = d_{n−i} d_{n+1+i}(σ)` and `s_i(σ) = s_{n−i} s_{n+1+i}(σ)` for `0 ≤ i ≤ n` (Kerodon, Rem.
8.1.1.2, tag 03JH); in particular vertices of `Tw(C)` are edges `f : X → Y` of `C`, and an `n`-simplex is a
`(2n+1)`-simplex with vertices `X_n, …, X_0, Y_0, …, Y_n` in this order (Kerodon, Rem. 8.1.1.3, tag 03JJ); `C ↦
Tw(C)` is a functor `SSet ⥤ SSet` preserving all limits and all colimits, hence monomorphisms, finite products
`Tw(A × B) ≅ Tw(A) × Tw(B)`, and filtered unions (Kerodon, Rem. 8.1.1.4, tag 00B3); for simplicial sets `D, D'` the
composite `Tw(D) × Tw(Fun(D, D')) ≅ Tw(D × Fun(D, D')) → Tw(D')`, induced by evaluation, defines a comparison map
`Tw(Fun(D, D')) → Fun(Tw(D), Tw(D'))`, natural in `D` and `D'` and compatible with composition of functors; if `C`
is `κ`-small for an uncountable cardinal `κ`, then `Tw(C)` is `κ`-small (Kerodon, Rem. 8.1.1.5, tag 03Y5).

In `Suggested.lean`: `Tw`, as precomposition with the functor `twistedJoin : SimplexCategory ⥤ SimplexCategory`,
`[n] ↦ [n]ᵒᵖ ⋆ [n] = [2n + 1]`. Its action on morphisms is `twFun`, which sends `f : [a] → [b]` to the map
`[2a + 1] → [2b + 1]` acting by `b − f(a − i)` on `[a]ᵒᵖ` and by `f` on `[a]`; the proved helpers `twFun_val`,
`twFun_monotone`, `twFun_id` and `twFun_comp` give its values, its monotonicity and its functoriality.

*Needs:* Mathlib `SSet.stdSimplex`; Tau Ceti `SSet.join`, `SSet.join.stdSimplexIso`; Part
InfinityCategoryFoundations §14.1 (`κ`-small simplicial sets, tag 03SA).

**7.1.3.** Define the projection maps `λ₋ : Tw(C) → Cᵒᵖ` and `λ₊ : Tw(C) → C` (Kerodon, Notation 8.1.1.6, tag
03JK). For an `n`-simplex `σ : N([n]ᵒᵖ ⋆ [n]) → C` of `Tw(C)`, `λ₊(σ)` is the restriction of `σ` along `Δ[n] =
N([n]) ↪ N([n]ᵒᵖ ⋆ [n])`, and `λ₋(σ)` is the `n`-simplex of `Cᵒᵖ` corresponding to the restriction of `σ` along
`Δ[n]ᵒᵖ = N([n]ᵒᵖ) ↪ N([n]ᵒᵖ ⋆ [n])`. API: on vertices `λ₋(f : X → Y) = X` and `λ₊(f : X → Y) = Y`; in terms of
`(2n+1)`-simplices, `λ₊` is the face on the vertices `n+1, …, 2n+1` and `λ₋` is the face on the vertices `0, …, n`
read in `Cᵒᵖ`; `λ₋` and `λ₊` are natural in `C` and compatible with the product isomorphism of §7.1.2; `λ = (λ₋,
λ₊) : Tw(C) → Cᵒᵖ × C` denotes the combined projection; the comparison map `Tw(Fun(D, D')) → Fun(Tw(D), Tw(D'))` of
§7.1.2 lies over `Fun(D, D') → Fun(Tw(D), D')` (precomposition with `λ₊`) and over `Fun(D, D')ᵒᵖ ≅ Fun(Dᵒᵖ, D'ᵒᵖ) →
Fun(Tw(D), D'ᵒᵖ)` (precomposition with `λ₋`).

In `Suggested.lean`: `Tw.lamMinus` and `Tw.lamPlus`, obtained by whiskering `C` with the natural inclusions
`iotaMinus : SimplexCategory.rev ⟶ twistedJoin` of `[n]ᵒᵖ` and `iotaPlus : 𝟭 SimplexCategory ⟶ twistedJoin` of
`[n]`.

*Needs:* §7.1.2; Mathlib `SSet.opFunctor`; Tau Ceti `SSet.join.inl`, `SSet.join.inr`.

**7.1.4.** Construct the duality isomorphism `ι_C : Tw(C) ≅ Tw(Cᵒᵖ)` (Kerodon, Rem. 8.1.1.7, tag 03JL). It is given
on `n`-simplices by precomposition with the unique isomorphism `N([n]ᵒᵖ ⋆ [n])ᵒᵖ ≅ N([n]ᵒᵖ ⋆ [n])`; under the
identification of §7.1.2 it sends a `(2n+1)`-simplex of `C` to the same simplex read in `Cᵒᵖ`. API: `λ₊ ∘ ι_C = λ₋`
as maps `Tw(C) → Cᵒᵖ`, and `λ₋ ∘ ι_C` corresponds to `λ₊` under `(Cᵒᵖ)ᵒᵖ ≅ C`; `ι` is natural in `C`, compatible
with products, and `ι_{Cᵒᵖ} ∘ ι_C` is the map induced by `(Cᵒᵖ)ᵒᵖ ≅ C`; on vertices `ι_C(f : X → Y) = (fᵒᵖ : Y →
X)`.

*Needs:* §7.1.2, §7.1.3; Mathlib `SSet.stdSimplex.opIso`, `SSet.opFunctorCompOpFunctorIso`; Tau Ceti
`SSet.join.opIso`.

**7.1.5.** Prove the description of slices of twisted arrows (Kerodon, Exercise 8.1.1.8, tag 03JM). Let `C` be a
simplicial set and `f : X → Y` an edge of `C`, regarded as a vertex of `Tw(C)`. Then there is a canonical
isomorphism of simplicial sets `Tw(C)_{/f} ≅ Tw(C_{X/ /Y})`, where `C_{X/ /Y} = (C_{X/})_{/Y} ≅ (C_{/Y})_{X/}` is
formed using `f`. The isomorphism is compatible with the projections to `Tw(C)`. The route: an `n`-simplex of
either side is a `(2n+3)`-simplex of `C` whose edge on the vertices `0` and `2n+3` is `f`: on the left through
`Δ[n] ⋆ Δ[0] = Δ[n+1]` and §7.1.2, the cone point giving the vertices `0` and `2n+3`; on the right through `Δ[0] ⋆
Δ[2n+1] ⋆ Δ[0] = Δ[2n+3]`. The face and degeneracy formulas of §7.1.2 match.

*Needs:* §7.1.2; Part InfinityCategoryFoundations §5.5 (slices and coslices), §10.3 (the simplicial set `C_{X/ /Y}`,
tags 04HZ, 01NR).

**7.1.6.** Construct the tautological map `T : C → Tw(Cᵒᵖ ⋆ C)` and prove its universal property over linearly
ordered sets (Kerodon, Warning 8.1.1.9, tag 03LW). `T` sends an `n`-simplex `σ : Δ[n] → C` to the `n`-simplex `σᵒᵖ
⋆ σ : N([n]ᵒᵖ ⋆ [n]) → Cᵒᵖ ⋆ C` of `Tw(Cᵒᵖ ⋆ C)`. For simplicial sets `C, D`, the comparison map `Hom(Cᵒᵖ ⋆ C, D) →
Hom(C, Tw(D))`, `g ↦ Tw(g) ∘ T`, is natural in `C` and `D`; it is a bijection when `C` is isomorphic to the nerve
of a linearly ordered set. The route: for `C = Δ[n]` the bijection is the definition of `Tw(D)`; for the nerve of
an arbitrary linearly ordered set `Q`, write `Q` as the filtered union of its finite subsets and use that `K ↦ Kᵒᵖ
⋆ K` and `Hom(−, Tw(D))` turn this filtered colimit into a limit; the empty case is immediate.

*Needs:* §7.1.2; Part InfinityCategoryFoundations §5.5 (the join commutes with filtered colimits in each variable);
Tau Ceti `SSet.join.map`, `SSet.join.opIso`.

**7.1.7.** Prove that twisted arrows commute with the nerve (Kerodon, Prop. 8.1.1.10, tag 03JN). For a category `C`
there is a unique isomorphism of simplicial sets `T : N(Tw(C)) ≅ Tw(N(C))` such that (1) `T` carries each object
`f` of `Tw(C)` to the vertex `f` of `Tw(N(C))`, and (2) `λ ∘ T` is the nerve of the forgetful functor `Tw(C) → Cᵒᵖ
× C` of §7.1.1 followed by `N(Cᵒᵖ × C) ≅ N(C)ᵒᵖ × N(C)`. `T` is natural in `C` and compatible with the duality
isomorphisms of §7.1.1 and §7.1.4. The route: an `n`-simplex of `N(Tw(C))` is a chain `f_0 → f_1 → ⋯ → f_n` with
`f_i = v_i ∘ f_{i−1} ∘ u_i`; send it to the `(2n+1)`-simplex `X_n → ⋯ → X_0 → Y_0 → ⋯ → Y_n` of `N(C)` given by the
`u_i`, `f_0`, and the `v_i`. This is bijective because the `f_i` are recovered inductively. Uniqueness: `T⁻¹ ∘ T'`
is an endofunctor of `Tw(C)` fixing objects and commuting with the faithful functor `λ`.

*Needs:* §7.1.1–§7.1.3; Mathlib `CategoryTheory.nerve`.

**7.1.8.** Prove the relative left fibration property of twisted arrows (Kerodon, Prop. 8.1.1.15, tag 03JT). Let
`U : C → D` be an inner fibration of simplicial sets. Then the map `Tw(C) → (Cᵒᵖ × C) ×_{(Dᵒᵖ × D)} Tw(D)` induced by
`λ` and `Tw(U)` is a left fibration. The route: for `0 < i ≤ n`, a lifting problem for `Λ[n, n−i] ⊆ Δ[n]` is a
lifting problem for `U` against `K₀ ⊆ Δ[2n+1]`, where `K₀` is the union of the faces `σ_S` over the subsets `S ⊆
[2n+1]` that are contained in `{0, …, n}`, or contained in `{n+1, …, 2n+1}`, or disjoint from `{j, 2n+1−j}` for
some `0 ≤ j ≤ n`, `j ≠ i`. The inclusion `K₀ ⊆ Δ[2n+1]` is inner anodyne: adjoin the remaining faces `σ_S` that are
primary (`S ∩ {0, …, i−1} = ∅` and `2n+1−i ∈ S`) or secondary (`S ∩ {0, …, i−1} ≠ ∅` and `i ∈ S`) in order of
increasing cardinality, primary before secondary at equal cardinality; each step is a pushout of an inner horn
inclusion, missing the face opposite `2n+1−i` in the primary case and opposite `i` in the secondary case (Kerodon,
proof of Prop. 8.1.1.15, with Lemma 3.1.2.11, tag 03X4).

*Needs:* §7.1.2, §7.1.3; Part InfinityCategoryFoundations §5.1, §5.2 (inner anodyne maps); Mathlib
`SSet.InnerFibration`, `SSet.innerHornInclusions`; Tau Ceti `SSet.LeftFibration`.

**7.1.9.** Prove that the projection of twisted arrows is a left fibration (Kerodon, Prop. 8.1.1.11, tag 03JQ; HA,
Prop. 5.2.1.3, p. 805, in the opposite convention). Let `C` be an ∞-category. Then `λ = (λ₋, λ₊) : Tw(C) → Cᵒᵖ × C`
is a left fibration. The route: §7.1.8 for the inner fibration `C → Δ[0]`, since `Tw(Δ[0]) = Δ[0]`.

In `Suggested.lean`: the theorem `Tw.leftFibration_prodLift`, with the instance of `SSet.LeftFibration` for
`Limits.prod.lift (Tw.lamMinus C) (Tw.lamPlus C)` derived from it.

*Needs:* §7.1.8.

**7.1.10.** Prove that the twisted arrows of an ∞-category form an ∞-category (Kerodon, Cor. 8.1.1.12, tag 03JR).
If `C` is an ∞-category, then `Tw(C)` is an ∞-category, called the twisted arrow ∞-category of `C`; a morphism of
`Tw(C)` is an isomorphism if and only if its images under `λ₋` and `λ₊` are isomorphisms. The route: §7.1.9; the
source of an inner fibration over an ∞-category is an ∞-category, and left fibrations are conservative.

In `Suggested.lean`: the theorem `Tw.quasicategory`, with the instance of `SSet.Quasicategory (Tw.obj C)`
derived from it.

*Needs:* §7.1.9; Part InfinityCategoryFoundations §5.1 (tag 01BJ), §7.1 (left fibrations are conservative, tag
019K).

**7.1.11.** Prove that the twisted arrows of a Kan complex form a Kan complex (Kerodon, Cor. 8.1.1.13, tag 048H).
If `C` is a Kan complex, then `λ : Tw(C) → Cᵒᵖ × C` is a Kan fibration and `Tw(C)` is a Kan complex. The route:
§7.1.9 and the fact that a left fibration over a Kan complex is a Kan fibration.

*Needs:* §7.1.9; Part InfinityCategoryFoundations §7.2 (tag 01NV).

**7.1.12.** Prove that the two projections of twisted arrows are cocartesian fibrations (Kerodon, Cor. 8.1.1.14,
tag 03JS). Let `C` be an ∞-category. Then `λ₋ : Tw(C) → Cᵒᵖ` and `λ₊ : Tw(C) → C` are cocartesian fibrations. A
morphism `e` of `Tw(C)` is `λ₋`-cocartesian if and only if `λ₊(e)` is an isomorphism of `C`, and `λ₊`-cocartesian
if and only if `λ₋(e)` is an isomorphism of `Cᵒᵖ`. The route: the projections `Cᵒᵖ × C → Cᵒᵖ` and `Cᵒᵖ × C → C` are
cocartesian fibrations whose cocartesian edges are those with invertible second, respectively first, component
(base change of `C → Δ[0]` and `Cᵒᵖ → Δ[0]`); compose with the left fibration `λ` of §7.1.9, every edge of whose
source is `λ`-cocartesian.

In `Suggested.lean`: the theorems `Tw.coCartesianFibration_lamMinus` and `Tw.coCartesianFibration_lamPlus`, with
the instances of `SSet.CoCartesianFibration` for `Tw.lamMinus C` and `Tw.lamPlus C` derived from them.

*Needs:* §7.1.9; Part CartesianFibrations §1.1 (tag 01T8), §1.3 (tags 01UF, 01UL, 01UM); Tau Ceti
`SSet.CoCartesianFibration`.

**7.1.13.** Prove that `Tw` preserves inner fibrations and isofibrations (Kerodon, Cor. 8.1.1.16, tag 06BW). Let `U
: C → D` be an inner fibration of simplicial sets. Then `Tw(U) : Tw(C) → Tw(D)` is an inner fibration. If `U` is an
isofibration of simplicial sets, then `Tw(U)` is an isofibration. The route: `Tw(U)` is the composite of the left
fibration of §7.1.8 with a base change of `Uᵒᵖ × U`; left fibrations are inner fibrations and isofibrations, and
both classes are stable under opposites, products, base change and composition.

*Needs:* §7.1.8; Part InfinityCategoryFoundations §5.3 (tag 01GU), §7.3 (isofibrations of simplicial sets, tags
01FV, 01G1, 01G2); Part CartesianFibrations §6.3.3 (left fibrations of simplicial sets are isofibrations, tag
029G).

The remaining two statements of this section, on the fibers of `λ₊` and `λ₋` over a Kan complex, are what §7.2 uses
about twisted arrows beyond §7.1.12.

**7.1.14.** Prove that isomorphisms are initial objects in the fibers of twisted arrows (Kerodon, Prop. 8.1.2.1,
tag 03JW). Let `C` be an ∞-category and `f : X → Y` an isomorphism of `C`. Then `f` is an initial object of the
∞-category `{X} ×_{Cᵒᵖ} Tw(C)`, and an initial object of the ∞-category `Tw(C) ×_C {Y}`. The route: by the
boundary-filling criterion for initial objects it suffices to extend every `∂Δ[n] → {X} ×_{Cᵒᵖ} Tw(C)` with vertex
`0` equal to `f`. Such a map is a map `K₀ → C`, where `K₀ ⊆ Δ[2n+1]` is the union of the faces `σ_S` with `S ⊆ {0,
…, n}` or `S ∩ {i, 2n+1−i} = ∅` for some `0 ≤ i ≤ n`, constant with value `X` on `{0, …, n}` and equal to `f` on
the edge `{n, n+1}`. Adjoin the faces `σ_S` that contain both `i` and `2n+1−i` for the largest `i` with `2n+1−i ∈
S`, ordered by this `i` and then by cardinality; each step is a pushout of a horn `Λ[d, k]` that is inner, or is
`Λ[d, 0]` with `d ≥ 2` and first edge `id_X` or `f`, which is fillable because that edge is an isomorphism
(Kerodon, proof of Prop. 8.1.2.1; Thm 4.4.2.6, tag 019F). The second assertion follows from the first applied to
`fᵒᵖ` in `Cᵒᵖ` through the duality isomorphism of §7.1.4.

*Needs:* §7.1.2–§7.1.4, §7.1.9; Part InfinityCategoryFoundations §7.1 (tag 019F), §11.3 (tags 02H7, 06R1); Tau Ceti
`SSet.IsInitialVertex`.

**7.1.15.** Prove that the projections of the twisted arrows of a Kan complex are trivial Kan fibrations (Kerodon,
Cor. 8.1.2.3, tag 048J). Let `C` be a Kan complex. Then `λ₋ : Tw(C) → Cᵒᵖ` and `λ₊ : Tw(C) → C` are trivial Kan
fibrations. Consequently `C`, `Tw(C)` and `Cᵒᵖ` are homotopy equivalent, by a zigzag natural in `C`. The route:
both maps are Kan fibrations by §7.1.11; each fiber is a Kan complex with an initial object, the identity (every
edge of `C` is an isomorphism, §7.1.14), hence contractible; a Kan fibration with contractible fibers is a trivial
Kan fibration.

In `Suggested.lean`: `Tw.lamPlus_rlp_monomorphisms` and `Tw.lamMinus_rlp_monomorphisms`.

*Needs:* §7.1.11, §7.1.14; Part InfinityCategoryFoundations §11.3 (tag 02HJ), §1.3 (tag 00ZP).

### 7.2 The involution σ of QC and its restriction to spaces

`QCat` is the simplicial category of ∞-categories in `SSet.{u}` with `Hom_{QCat}(C, D) = Fun(C, D)^≃`, `Kan` its
full simplicial subcategory of Kan complexes, `QC = N^hc(QCat)` and `𝒮 = N^hc(Kan)` (§3.1, tags 0209, 020G; the
library's `SSet.CatInftyΔ` and `SSet.SpacesΔ`; `SSet.catInfty` and `SSet.spaces` are isomorphic to `QC` and `𝒮` by
§3.0.1). The assignment `C ↦ Cᵒᵖ` is an automorphism of the ordinary category underlying `QCat` but reverses
morphism spaces: `Fun(Cᵒᵖ, Dᵒᵖ)^≃ ≅ (Fun(C, D)^≃)ᵒᵖ`. Twisted arrows repair this.

**7.2.1.** Define the simplicial category `E^≍` of a simplicial category `E` and the simplicial functor `π : E^≍ → E`
(Kerodon, Notation 8.6.7.1, tag 04F9). The objects of `E^≍` are those of `E`; `Hom_{E^≍}(X, Y) = Tw(Hom_E(X, Y))`;
composition and identities are obtained by applying `Tw` to those of `E`, using that `Tw` preserves finite products
(§7.1.2). The functor `π` is the identity on objects and `λ₊ : Tw(Hom_E(X, Y)) → Hom_E(X, Y)` on morphism spaces. API:
`E ↦ E^≍` is functorial for simplicial functors, `π` is natural, and `(−)^≍` preserves full simplicial subcategories;
vertices of `Hom_{E^≍}(X, Y)` are edges of `Hom_E(X, Y)`; the underlying ordinary category `E°` of `E`, regarded as a
constant simplicial category, maps to `E^≍` by the simplicial functor `ι` that is the identity on objects and sends a
morphism `F` to the degenerate edge `id_F`, and `π ∘ ι` is the inclusion `E° → E`.

*Needs:* §7.1.2, §7.1.3; Mathlib `CategoryTheory.SimplicialCategory`.

**7.2.2.** Prove that `E^≍` is a model for `E` (Kerodon, Prop. 8.6.7.2, tag 04FA). Let `E` be a locally Kan
simplicial category. Then (1) `E^≍` is locally Kan; (2) `π : E^≍ → E` is a weak equivalence of simplicial
categories, and moreover each map `Hom_{E^≍}(X, Y) → Hom_E(X, Y)` is a trivial Kan fibration; (3) `N^hc(π) :
N^hc(E^≍) → N^hc(E)` is an equivalence of ∞-categories. The route: (1) is §7.1.11; (2) is §7.1.15, `π` being the
identity on objects; (3) follows from (2) because the homotopy coherent nerve carries weak equivalences of locally
Kan simplicial categories to equivalences of ∞-categories.

*Needs:* §7.1.11, §7.1.15, §7.2.1; Part InfinityCategoryFoundations §12.4 (tags 01Q0, 01Q1); Tau Ceti
`CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`.

**7.2.3.** Construct the comparison of a locally Kan simplicial category with its conjugate (Kerodon, Rem. 8.6.7.3,
tag 04FB). For a simplicial category `E`, the duality isomorphisms `ι : Tw(Hom_E(X, Y)) ≅ Tw(Hom_E(X, Y)ᵒᵖ)` of
§7.1.4 define an isomorphism of simplicial categories `E^≍ ≅ (E^c)^≍`, the identity on objects; composing with `π`
for `E^c` gives a simplicial functor `π^c : E^≍ → E^c`, the identity on objects and `λ₋` on morphism spaces. Prove:
if `E` is locally Kan, then `π^c` is a weak equivalence of simplicial categories, so that `N^hc(E) ← N^hc(E^≍) →
N^hc(E^c)` is a zigzag of equivalences of ∞-categories, natural in `E` for simplicial functors. In particular
Mathlib's `CategoryTheory.SimplicialNerve E = N^hc(E^c)` of a locally Kan simplicial category is canonically
equivalent to `N^hc(E)`. The route: §7.2.2 for `E^c`, which is locally Kan (Part InfinityCategoryFoundations §1.0,
tag 00KH).

*Needs:* §7.1.4, §7.2.1, §7.2.2; Part InfinityCategoryFoundations §1.0 (tags 00KE, 00KH, 00KT).

**7.2.4.** Define the simplicial category `QCat^≍` and the simplicial set `QC^≍ = N^hc(QCat^≍)` (Kerodon, Constr.
8.6.7.4, tag 04FC). The objects of `QCat^≍` are the ∞-categories in `SSet.{u}`, and
`Hom_{QCat^≍}(C, D) = Tw(Fun(C, D)^≃)`: a vertex is an isomorphism `u : F → G` of functors `C → D`. `Kan^≍` is the
full simplicial subcategory on Kan complexes and `𝒮^≍ = N^hc(Kan^≍) ⊆ QC^≍`. API: the simplicial functors
`π : QCat^≍ → QCat` and `ι : QCat° → QCat^≍` of §7.2.1; `N(QCat°) → QC^≍ → QC` is the comparison of the nerve of the
ordinary category of ∞-categories with `QC`.

*Needs:* §7.2.1; §3.1 (tags 0209, 020G).

**7.2.5.** Prove that `QC^≍` is a model for `QC` (Kerodon, Prop. 8.6.7.5, tag 04FD). The simplicial set `QC^≍` is
an ∞-category, and `π : QC^≍ → QC` is an equivalence of ∞-categories; it restricts to an equivalence `𝒮^≍ → 𝒮`. The
route: §7.2.2 for the locally Kan simplicial categories `QCat` and `Kan`.

*Needs:* §7.2.2, §7.2.4.

**7.2.6.** Construct the opposition functor `σ : QC → QC` (Kerodon, Constr. 8.6.7.6, tag 04FE). First, the
simplicial functor `σ̃ : QCat^≍ → QCat^≍` is `C ↦ Cᵒᵖ` on objects and, on morphism spaces, the composite `Tw(Fun(C,
D)^≃) ≅ Tw((Fun(C, D)^≃)ᵒᵖ) ≅ Tw(Fun(Cᵒᵖ, Dᵒᵖ)^≃)` of the duality isomorphism of §7.1.4 with `Tw` of the canonical
isomorphism `(Fun(C, D)^≃)ᵒᵖ ≅ Fun(Cᵒᵖ, Dᵒᵖ)^≃`; on vertices it sends `u : F → G` to `uᵒᵖ : Gᵒᵖ → Fᵒᵖ`. It
satisfies `π ∘ σ̃ = π^c` followed by the isomorphism `QCat^c ≅ QCat`, `C ↦ Cᵒᵖ`; that is, `π ∘ σ̃` is `C ↦ Cᵒᵖ` on
objects and `λ₋` on morphism spaces. The composite `σ̃ ∘ σ̃` is isomorphic to the identity by the simplicial
natural isomorphism with components `(Cᵒᵖ)ᵒᵖ ≅ C`. Then `σ : QC → QC` is a functor equipped with an isomorphism `σ
∘ π ≅ π ∘ N^hc(σ̃)` in `Fun(QC^≍, QC)`; explicitly `σ = π ∘ N^hc(σ̃) ∘ π⁻¹` for a homotopy inverse `π⁻¹` of `π`.
Prove: such a functor exists and any two are isomorphic in `Fun(QC, QC)`. The route: `π` is an equivalence
(§7.2.5), so precomposition with `π` is an equivalence `Fun(QC, QC) → Fun(QC^≍, QC)`.

*Needs:* §7.0.1, §7.1.4, §7.2.4, §7.2.5; Part InfinityCategoryFoundations §7.3 (tag 01DY), §7.9 (tag 01HA);
Mathlib `SSet.opFunctorCompOpFunctorIso`; Tau Ceti `SSet.core.opIso`.

**7.2.7.** Prove that the opposition functor is given by `C ↦ Cᵒᵖ` (Kerodon, Prop. 8.6.7.7, tag 04FF; Rem. 8.6.7.8,
tag 04FG). Let `σ₀ : QCat° → QCat°` be the automorphism `C ↦ Cᵒᵖ`, `F ↦ Fᵒᵖ` of the ordinary category of
∞-categories, and `j : N(QCat°) → QC` the comparison map. Then `σ ∘ j` and `j ∘ N(σ₀)` are isomorphic in
`Fun(N(QCat°), QC)`. Consequently: for every ∞-category `C` in `SSet.{u}`, `σ(C)` is isomorphic to `Cᵒᵖ` in `QC`,
that is equivalent to `Cᵒᵖ` as an ∞-category; under the identification `hQC ≅ hQCat`, the functor `hσ` is
isomorphic to the automorphism `C ↦ Cᵒᵖ`, `[F] ↦ [Fᵒᵖ]` of `hQCat`; `σ(C)` is a Kan complex up to equivalence if
and only if `C` is, and is essentially `κ`-small if and only if `C` is, so that `σ` preserves the full
subcategories `𝒮` and `QC_{<κ}` up to isomorphism. The route: `j = π ∘ N^hc(ι)` and `σ̃ ∘ ι = ι ∘ σ₀` strictly, so
`σ ∘ π ∘ N^hc(ι) ≅ π ∘ N^hc(σ̃) ∘ N^hc(ι) = π ∘ N^hc(ι) ∘ N(σ₀)`.

*Needs:* §7.2.4, §7.2.6; §3.1 (tags 020D, 03UT); Part InfinityCategoryFoundations §1.0 (nerve and homotopy coherent
nerve, tags 00KV, 00KZ).

**7.2.8.** Prove that the opposition functor is an involution (Kerodon, Prop. 8.6.7.9, tag 04FH). The composite
`σ ∘ σ` is isomorphic to `id_{QC}` in `Fun(QC, QC)`. In particular `σ` is an equivalence of ∞-categories, and for
every simplicial set `K` postcomposition `σ_* : Fun(K, QC) → Fun(K, QC)` is an equivalence with `σ_* ∘ σ_* ≅ id`,
inducing an involution of `π₀(Fun(K, QC)^≃)`. The route: `σ ∘ σ ∘ π ≅ π ∘ N^hc(σ̃ ∘ σ̃) ≅ π` by §7.2.6 and §7.0.1,
and `π` is an equivalence.

*Needs:* §7.2.5, §7.2.6, §7.0.1.

**7.2.9.** Construct the twisted arrow simplicial functor `τ : QCat^≍ → QCat` with its two projections (the
simplicial functor `τ` in Kerodon, proof of Prop. 8.6.7.12, tag 04FL; the proposition itself is
outside this roadmap). On objects `τ(D) = Tw(D)`, an ∞-category by §7.1.10. On morphism spaces `τ` is the
restriction `Tw(Fun(D, D')^≃) → Fun(Tw(D), Tw(D'))^≃` of the comparison map of §7.1.2, which lands in the core
because its source is a Kan complex (§7.1.11). The maps `λ₊ : Tw(D) → D` form a simplicial natural transformation
`λ₊ : τ → π`, and the maps `λ₋ : Tw(D) → Dᵒᵖ` form a simplicial natural transformation `λ₋ : τ → π ∘ σ̃`. API: `τ`
restricts to `Kan^≍ → Kan`; `N^hc(λ₊)` and `N^hc(λ₋)` are natural transformations of functors `QC^≍ → QC` by
§7.0.1, whose values at `D` are the functors `λ₊` and `λ₋`.

*Needs:* §7.1.2, §7.1.3, §7.1.10, §7.1.11, §7.2.4, §7.2.6, §7.0.1.

**7.2.10.** Prove that the opposition functor restricts to the identity on spaces (Kerodon, Prop. 8.6.7.11, tag
04FK). Let `i : 𝒮 → QC` be the inclusion. Then `σ ∘ i` is isomorphic to `i` in `Fun(𝒮, QC)`; equivalently, `σ`
restricts to a functor `𝒮 → 𝒮` isomorphic to the identity. In particular every Kan complex `X` is homotopy
equivalent to `Xᵒᵖ`, naturally in `X` as an isomorphism of functors `𝒮 → 𝒮`. The route: on `Kan^≍` the components
of `λ₊ : τ → π` and `λ₋ : τ → π ∘ σ̃` are trivial Kan fibrations (§7.1.15), so by §7.0.1 the restrictions of `π`
and of `π ∘ N^hc(σ̃)` to `𝒮^≍` are both isomorphic to `N^hc(τ)`, hence to each other; with `σ ∘ π ≅ π ∘ N^hc(σ̃)`
this gives `σ ∘ i ∘ π|_{𝒮^≍} ≅ i ∘ π|_{𝒮^≍}`, and `π|_{𝒮^≍} : 𝒮^≍ → 𝒮` is an equivalence (§7.2.5), so
precomposition with it reflects isomorphism of functors.

*Needs:* §7.1.15, §7.2.5, §7.2.6, §7.2.9, §7.0.1; Part InfinityCategoryFoundations §7.9 (tag 01HA).

### 7.3 Cartesian fibrations classified by functors Cᵒᵖ → QC

A cartesian fibration `U : E → C` of simplicial sets is essentially small if `Δ[n] ×_C E` is an essentially small
∞-category for every simplex of `C` (Part InfinityCategoryFoundations §14.4, tag 047C). `U` is a cartesian
fibration if and only if `Uᵒᵖ : Eᵒᵖ → Cᵒᵖ` is a cocartesian fibration (Part CartesianFibrations §1.3, tag 01UD),
and `U` is essentially small if and only if `Uᵒᵖ` is. For a diagram `G : K → QC`, `∫_K G → K` is the cocartesian
fibration of elements, the pullback of `V : QC_Obj → QC` along `G` (§4.1, tags 026J, 026K), and `Tr_{E/K} : K → QC`
is the covariant transport representation of an essentially small cocartesian fibration `E → K` (§4.2, tag 028V;
§4.3, tag 019S).

**7.3.1.** Define the contravariant transport representation of a cartesian fibration (Kerodon, Def. 8.6.8.1, tag
019V; Notation 8.6.8.5, tag 05WH; Rem. 8.6.8.7, tag 05WK). Let `U : E → C` be a cartesian fibration of simplicial
sets. A diagram `F : Cᵒᵖ → QC` is a contravariant transport representation of `U` if `σ ∘ F` is a covariant
transport representation of the cocartesian fibration `Uᵒᵖ : Eᵒᵖ → Cᵒᵖ`. If `U` is essentially small, `Tr_{E/C}`
denotes `σ ∘ Tr_{Eᵒᵖ/Cᵒᵖ}`, an object of `Fun(Cᵒᵖ, QC)` defined up to isomorphism. Kerodon defines contravariant
transport representations through cartesian conjugates and records that the two definitions agree (Kerodon, Rem.
8.6.8.7, tag 05WK); that comparison is outside this roadmap (Scope and ownership). API:
- existence and uniqueness: an essentially small cartesian fibration has a contravariant transport representation,
  any two are isomorphic in `Fun(Cᵒᵖ, QC)`, and a diagram isomorphic to a contravariant transport representation of
  `U` is one; `F` is a contravariant transport representation of `U` if and only if `F ≅ σ ∘ Tr_{Eᵒᵖ/Cᵒᵖ}`;
- equivalence invariance: cartesian fibrations over `C` that are equivalent as inner fibrations over `C` have the
  same contravariant transport representations;
- fibers: for every vertex `c` of `C`, the ∞-category `Tr_{E/C}(c)` is equivalent to the fiber `E_c` (Kerodon, Rem.
  8.6.8.2, tag 05WE);
- base change: for `g : C' → C` and `E' = C' ×_C E`, `Tr_{E'/C'} ≅ Tr_{E/C} ∘ gᵒᵖ`;
- over a point: for an essentially small ∞-category `E`, the contravariant transport representation of `E → Δ[0]`
  is the object of `QC` given by any small ∞-category equivalent to `E`;
- duality: for an essentially small cocartesian fibration `W : D → K`, the covariant transport representation of `W`
  and the contravariant transport representation of the cartesian fibration `Wᵒᵖ : Dᵒᵖ → Kᵒᵖ` are related by
  `Tr_{Dᵒᵖ/Kᵒᵖ} ≅ σ ∘ Tr_{D/K}` as diagrams `K → QC`. The route for the API: the corresponding statements for
  covariant transport representations (§4.1, tags 0272, 0271, 02S7; §4.2, tags 0292, 0290; §4.3, tags 0295, 0296), the
  fact that `σ` is an equivalence with `σ ∘ σ ≅ id` (§7.2.8), and `σ(D) ≃ Dᵒᵖ` (§7.2.7).

*Needs:* §4.1 (tags 0271, 0272, 02S7), §4.2 (tags 0290, 0292), §4.3 (tags 0295, 0296), §7.2.6–§7.2.8; Part
CartesianFibrations §1.3 (tag 01UD), §2.3 (tag 0281); Part InfinityCategoryFoundations §14.4 (tag 047C).

**7.3.2.** Prove that the contravariant transport representation refines the homotopy transport representation
(Kerodon, Cor. 8.6.8.12, tag 05WN). Let `U : E → C` be an essentially small cartesian fibration of simplicial sets
with contravariant transport representation `Tr_{E/C} : Cᵒᵖ → QC`. Then the induced functor `hCᵒᵖ → hQC ≅ hQCat` is
isomorphic to the homotopy transport representation `hTr_{E/C}`, which sends a vertex `c` to `E_c` and an edge
`e : c → c'` to the isomorphism class of the contravariant transport functor `e^* : E_{c'} → E_c`. The route: the
covariant transport representation of `Uᵒᵖ` induces `hTr_{Eᵒᵖ/Cᵒᵖ}` on homotopy categories (§4.2, tag 0291);
covariant transport along `eᵒᵖ` for `Uᵒᵖ` is `(e^*)ᵒᵖ`; and `hσ` is `[F] ↦ [Fᵒᵖ]` (§7.2.7).

*Needs:* §7.3.1, §7.2.7; §4.2 (tag 0291); Part CartesianFibrations §3.3 (homotopy transport representations, tags
019U, 019Z).

**7.3.3.** Prove the classification of cartesian fibrations (Kerodon, Prop. 8.6.8.3, tag 05WF; Variant 8.6.8.4, tag
05WG; HTT, Thm 3.2.0.1, p. 169). Let `C` be a simplicial set. For `F : Cᵒᵖ → QC` let `∫^C F → C` denote the opposite
of the cocartesian fibration `∫_{Cᵒᵖ} (σ ∘ F) → Cᵒᵖ`; it is an essentially small cartesian fibration with
contravariant transport representation `F`. The construction `F ↦ (∫^C F → C)` induces a bijection from
`π₀(Fun(Cᵒᵖ, QC)^≃)` to the set of equivalence classes of essentially small cartesian fibrations over `C`, with
inverse `U ↦ [Tr_{E/C}]`. For every uncountable cardinal `κ` it restricts to a bijection between isomorphism classes
of diagrams `Cᵒᵖ → QC_{<κ}` and equivalence classes of essentially `κ`-small cartesian fibrations over `C`. The route:
compose the bijection `U ↦ Uᵒᵖ` between equivalence classes of cartesian fibrations over `C` and of cocartesian
fibrations over `Cᵒᵖ`, the universality theorem for `Cᵒᵖ` (§4.3, tag 028K, with tag 0295 for the `κ`-small variant),
and the involution of `π₀(Fun(Cᵒᵖ, QC)^≃)` induced by `σ` (§7.2.8, §7.2.7).

*Needs:* §7.3.1, §7.2.7, §7.2.8; §4.3 (tags 028K, 0295, 0296); §3.1 (tag 03UT).

**7.3.4.** Construct the universal cartesian fibration `V^† : QC_Obj^† → QCᵒᵖ` and prove its universality (no locator;
proved here from its *Needs:* items). Let `QC_Obj^† = (QC ×_{σ, QC} QC_Obj)ᵒᵖ`, the opposite of the pullback of the
universal cocartesian fibration `V : QC_Obj → QC` (§3.2, tag 0213) along `σ`, with `V^†` the opposite of the
projection to `QC`. Then: `V^†` is a cartesian fibration; its fiber over an ∞-category `C` is equivalent to `C`; its
contravariant transport representation is `id : (QCᵒᵖ)ᵒᵖ = QC → QC`; for every simplicial set `C` and every
`F : Cᵒᵖ → QC`, `∫^C F = C ×_{QCᵒᵖ} QC_Obj^†` along `Fᵒᵖ : C → QCᵒᵖ`; and for every essentially small cartesian
fibration `U : E → C` there is a diagram `F : Cᵒᵖ → QC`, unique up to isomorphism, with `E` equivalent to
`C ×_{QCᵒᵖ} QC_Obj^†` as a cartesian fibration over `C`. The cartesian fibration `Vᵒᵖ : QC_Objᵒᵖ → QCᵒᵖ` is also
universal in this sense, with fiber over `C` equivalent to `Cᵒᵖ`, the classifying map of `U` being `(Tr_{Eᵒᵖ/Cᵒᵖ})ᵒᵖ`.
The route: §7.3.3 and base change (§7.3.1); the fiber of `V` over `σ(C)` is equivalent to `σ(C) ≃ Cᵒᵖ` (§3.2, tag
02S4; §7.2.7).

*Needs:* §7.3.1, §7.3.3; §3.2 (tags 0213, 02S4); §4.1 (tag 0271).

**7.3.5.** Prove the classification of right fibrations (Kerodon, Rem. 8.6.8.8, tag 06MW; Rem. 8.6.8.9, tag 06MX;
the bijection is the form on isomorphism classes of HTT, Thm 2.2.1.2, p. 74, and Cisinski, Thm 5.4.5). Let `U : E →
C` be an essentially small cartesian fibration of simplicial sets. Then `U` is a right fibration if and only if
`Tr_{E/C}` is isomorphic to a diagram with values in `𝒮 ⊆ QC`. In that case `Tr_{E/C}` is isomorphic to the
covariant transport representation `Tr_{Eᵒᵖ/Cᵒᵖ} : Cᵒᵖ → 𝒮` of the left fibration `Uᵒᵖ`. The construction
`F ↦ (∫_{Cᵒᵖ} F)ᵒᵖ` induces a bijection from `π₀(Fun(Cᵒᵖ, 𝒮)^≃)` to the set of equivalence classes of essentially
small right fibrations over `C`. If `C` is an ∞-category and `U` a right fibration, then `Tr_{E/C} : Cᵒᵖ → 𝒮` is
representable by an object `c` of `C` if and only if `c` lifts to a final object of `E`. The route: a cartesian
fibration is a right fibration if and only if its fibers are Kan complexes; fibers of `U` are the values of
`Tr_{E/C}` (§7.3.1); `σ ∘ i ≅ i` on `𝒮` (§7.2.10); the classification of left fibrations over `Cᵒᵖ` and the
criterion for corepresentability of the transport representation of a left fibration.

*Needs:* §7.3.1, §7.3.3, §7.2.10, §4.3 (tags 028T, 0295), §5.7 (tags 038B, 02J8); Part CartesianFibrations §1.3
(tag 01UM).

**7.3.6.** Prove the comparison with the classical Grothendieck construction (Kerodon, Ex. 8.6.8.10, tag 05WL). Let
`C` be a category and `F : Cᵒᵖ → Cat` a functor to the category of small categories. Let `∫^C F` be the category
whose objects are pairs `(c, x)` with `x ∈ F(c)` and whose morphisms `(d, y) → (c, x)` are pairs `(f : d → c, y →
F(f)(x))`. Then `N(∫^C F) → N(C)` is a cartesian fibration whose contravariant transport representation is the
composite `N(C)ᵒᵖ ≅ N(Cᵒᵖ) → N(QCat°) → QC` induced by `c ↦ N(F(c))`. The route: `∫^C F` is the opposite of the
cocartesian category of elements of `c ↦ F(c)ᵒᵖ` over `Cᵒᵖ`, whose nerve has covariant transport representation `c
↦ N(F(c))ᵒᵖ` (§5.5, tag 0276; §4.2, tag 0385); conclude with §7.2.7.

*Needs:* §7.3.1, §7.2.7; §5.1 (tag 025T), §5.5 (tag 0276), §4.2 (tag 0385).

### Examples

- `Tw(Δ[0]) = Δ[0]`, and `Tw(Δ[1])` is the nerve of `{(0,0), (0,1), (1,1)}` with `(0,0) ≤ (0,1) ≥ (1,1)`, that is
  `Tw(Δ[1]) ≅ Λ[2, 2]`: the vertex `0 → 1` is final and receives one edge from each of `id_0` and `id_1`. In
  general `Tw(Δ[n])` is the nerve of `{(i, j) ∈ [n]ᵒᵖ × [n] : i ≤ j}` (Kerodon, Ex. 8.1.0.5, tag 00B2, with
  §7.1.7).
- The arrow category `Fun([1], C)` has the same objects as `Tw(C)` but different morphisms: commutative squares
  with both horizontal maps in the same direction (Kerodon, Warning 8.1.0.4, tag 03JD). For `C = [1]` the arrow
  category is the chain `id_0 → (0 → 1) → id_1`, while `Tw([1])` is the cospan above.
- For a group `G` regarded as a category with one object, `Tw(BG)` has object set `G` and a unique morphism `g → v
  g u` for each `(u, v)`; it is the action groupoid of `Gᵒᵖ × G` on `G`, equivalent to `BG`, in accordance with
  §7.1.15.
- The comparison map `Hom(Cᵒᵖ ⋆ C, D) → Hom(C, Tw(D))` of §7.1.6 is not bijective for `C = Δ[0] ⊔ Δ[0]` and `D =
  Δ[1]`: the source has 7 elements and the target 9 (Kerodon, Warning 8.1.1.9, tag 03LW).
- The projection `λ₊ : Tw(Δ[1]) → Δ[1]` is a cocartesian fibration but not a trivial Kan fibration and not a left
  fibration: its fiber over `1` is `Δ[1]`. So §7.1.15 fails for ∞-categories that are not Kan complexes.
- The opposition functor is not isomorphic to the identity of `QC`: the two functors `Δ[0] → Δ[1]` are exchanged by
  `[F] ↦ [Fᵒᵖ]` under `Δ[1]ᵒᵖ ≅ Δ[1]`, and no automorphism of `Δ[1]` in `hQCat` exchanges them. On `𝒮` it is
  isomorphic to the identity (§7.2.10).
- Over `C = Δ[0]`, the cartesian fibration `E → Δ[0]` has contravariant transport representation `E`, not `Eᵒᵖ`;
  for `E = Λ[2, 2]` these are not equivalent.
- For an ∞-category `C` and an object `X`, the right fibration `C_{/X} → C` has a final object over `X`, so its
  contravariant transport representation `Cᵒᵖ → 𝒮` is representable by `X` (§7.3.5).
- For a cartesian fibration `E → Δ[1]`, the contravariant transport representation is the edge `E_1 → E_0` of `QC`
  given by the contravariant transport functor (§7.3.2).

### Dependencies

The layer uses Mathlib's simplicial categories and graded natural transformations, the hom functor and categories of
elements, the nerve, standard simplices, opposites of simplicial sets and inner fibrations; and Tau Ceti's joins and
their opposites, cores, left and cocartesian fibrations, initial vertices and Dwyer–Kan equivalences. From
EnrichedCategories it uses the simplicial natural transformations (§1.1.1). From Part InfinityCategoryFoundations it
uses the homotopy coherent nerve (§1.0), Kan fibrations with contractible fibers (§1.3), left covering functors
(§4.1), inner fibrations, inner anodyne maps, left fibrations and joins and slices (§5.1, §5.2, §5.3, §5.5), Joyal's
theorem on outer horns, conservativity, cores, the pointwise criterion, equivalences, isofibrations of simplicial
sets and `hQCat` (§7.1, §7.2, §7.3, §7.9), the simplicial sets `C_{X/ /Y}` (§10.3), initial objects (§11.3),
Dwyer–Kan equivalences (§12.4) and size conditions (§14.1, §14.4). From Part CartesianFibrations it uses cartesian
edges and cartesian fibrations (§1.1, §1.3), equivalences of inner fibrations over a base (§2.3), homotopy
transport representations (§3.3) and the isofibrations of §6.3.3. From this Part it uses §3.1 and §3.2 (`QC`, `𝒮`,
`QC_Obj`), §4.1, §4.2 and §4.3 (elements, covariant transport representations, the universality theorem), §5.1,
§5.5 and §5.7 (categories of elements, the Grothendieck construction, corepresentable functors).

## Downstream consumers

- GeneralizedCohomology §2.11, in its paragraph on the quasicategorical statements of InfinityCategoryTheory, cites
  the classification of cocartesian, left and cartesian fibrations by functors to `QC` (§4.3.11, §4.3.12, §7.3.3)
  and the isomorphism `QC ≅ SSet.catInfty`, acting by `C ↦ Cᵒᵖ` on vertices (§3.0.1).
- Part CartesianFibrations §6.3 mentions, without using, the extension of morphisms of cocartesian fibrations along
  the outer horns proved here (§6.3.1, §6.3.2).
- Part InfinityCategoryFoundations §1.0 and §1.1 mention, without using, the simplicial category of a strict
  bicategory (§1.0.5), the homotopy bicategory of a simplicial category (§1.0.7) and the isomorphism of simplicial
  categories `X ↦ Xᵒᵖ` from `SSet` to its conjugate with the isomorphism `QC ≅ SSet.catInfty` (§3.0.1).
- The planned Part AdjunctionsAndLocalizations of the family uses `QC`, covariant transport
  representations and the classification of cocartesian and cartesian fibrations (§4.2, §4.3, §7.3) for adjunctions
  between ∞-categories.
- The planned Part LimitsAndKanExtensions uses `𝒮`, `QC`, `∫_C F` and the transport representations
  (§3.1, §3.2, §4.1 to §4.3) for limits and colimits of spaces and of ∞-categories, with §6.7, §6.9 and §7.2 for the
  equivalence `Fun(A, QC) ≃ coCart(A)` natural in `A`.
- The planned Part YonedaEmbedding uses twisted arrows (§7.1), the opposition functor (§7.2),
  corepresentable functors (§5.7) and contravariant transport (§7.3).
- The planned Part AccessibleAndPresentable uses `QC_{<κ}` and `𝒮_{<κ}` (§3.1.6, §5.8.1).

## Scope and ownership

This roadmap is the third Part of the InfinityCategoryTheory family. It consumes Mathlib, Tau Ceti, the
ModelCategoryTheory family, EnrichedCategories and the Parts InfinityCategoryFoundations and CartesianFibrations.

Supplied by the libraries and cited, not specified again: bicategories, lax functors, strictly unitary lax
functors and pseudofunctors, `Bicategory.Pith` and the Grothendieck constructions of pseudofunctors (Mathlib);
slices, coslices and joins of simplicial sets, cores, pinched morphism spaces, cocartesian and cartesian
fibrations, the simplicial categories `SSet.SpacesΔ` and `SSet.CatInftyΔ`, marked simplicial sets and their
mapping spaces, pointed simplicial sets, cleavages of fibered categories with their pseudofunctors and the
equivalence of a fibered category with `∫^C` of that pseudofunctor, the strongly cartesian morphisms of `∫^C F`,
and categories fibered in groupoids (Tau Ceti).

Boundaries with other Parts:

- Part InfinityCategoryFoundations owns the homotopy coherent nerve `N^hc` in Kerodon's orientation, the conjugate of
  a simplicial category, `Path[S]` and the adjunction `Path ⊣ N^hc` (its §1.0), the isomorphism
  `N(Fun(C, D)) ≅ Fun(N(C), N(D))` (its §1.0.10), the ∞-category `𝒮` and `hKan` (its §1.1), the Duskin nerve, thin
  2-simplices with their invariance under isomorphisms and opposites, thin 2-simplices of a Duskin nerve and Duskin's
  theorem (its §4.3), the Joyal, covariant and contravariant model structures with their invariance under categorical
  equivalences (its §7.6, §9.1 and §9.5), morphism spaces and the comparison `Hom_C(X, Y) → Hom^L_{N^hc(C)}(X, Y)`
  (its §10.1 and §10.5).
- Part CartesianFibrations owns cartesian and cocartesian edges and fibrations, covariant transport and the enriched
  homotopy transport representation, the weighted nerve and strict transport, the comparison of the weighted nerve
  with the nerve of the Grothendieck construction (its §4.2.17 (a), which §5.1.3 cites), marked simplicial sets with
  the cocartesian model structure, base change and the extension of equivalences (its §6.2), and the extension
  properties of cocartesian fibrations over an arbitrary simplicial set (its §6.3), which it proves from the model
  structure. Of these this Part cites: in §6.2.3, §6.8.2 and §6.9.6, the extension of cocartesian fibrations along
  monic categorical equivalences (Part CartesianFibrations §6.3.1, tag 029E); in §6.2.4 and §7.1.13, that cocartesian
  fibrations are isofibrations (Part CartesianFibrations §6.3.3, tag 029G); in §6.4.2, that they are exponentiable,
  that their equivalences are the categorical equivalences, and the extension of their morphisms along monic
  categorical equivalences (Part CartesianFibrations §6.3.4 (tag 029H), §6.3.5 (tag 029K), §6.3.7). It cites no other
  statement of Part CartesianFibrations §6.3.

Boundary with GeneralizedCohomology §2.11. Its units "Marked fibrations and Kan extensions" and "Coherent
model diagrams and stable enhancements" plan marked straightening over a simplicial set `S`, a Quillen equivalence
between the cocartesian model structure over `S` and projective diagrams `𝔠[S] → MarkedSSet`, and from it the
equivalence of ∞-categories between cocartesian fibrations over `S` and `Fun(S, Cat∞)`, natural under pullback,
with the identification of right fibrations with `Fun(Sᵒᵖ, Spaces)`. This roadmap does not restate these. It owns
Kerodon's model `QC = N^hc(QCat)` with the explicit cocartesian fibration `V : QC_Obj → QC` (Layer 3); the
classification of cocartesian, left, cartesian and right fibrations on isomorphism classes of objects of
`Fun(C, QC)` and `Fun(Cᵒᵖ, QC)`, proved from transport witnesses without marked straightening (§4.3.11,
§4.3.12, §7.3.3, §7.3.5); and `𝒬` with univalence and directed univalence, whose classification is natural
in the base at the level of `hKan`-enriched homotopy categories (Layer 6). The two models of the ∞-category of
∞-categories are compared by §3.0.1: `QC` is isomorphic to Tau Ceti's `SSet.catInfty`, the coherent nerve of
small quasicategories with their core functor spaces, which is the `Cat∞` of GeneralizedCohomology §2.11, by an
isomorphism acting by `C ↦ Cᵒᵖ` on vertices. Where an equivalence of ∞-categories of fibrations natural in the base
is meant, the reference is GeneralizedCohomology §2.11.

Boundary with EnhancedDerivedSheaves §E0.5. That section plans, for a locally `u`-small quasicategory `C` (Tau Ceti's
`SSet.IsLocallySmall`) and an object `x`, the coherent representable `Map_C(x, −)` as a functor into its `Spaces_u`,
with value at `y` equivalent to `Map_C(x, y)` naturally in `y`, built from the space-valued straightening and Yoneda
theorem of GeneralizedCohomology §2.11; this roadmap does not restate that target for `Spaces_u`. §5.7.9 is the
corresponding statement for Kerodon's `𝒮`, which §3.0.1 relates to Tau Ceti's `SSet.spaces`, with corepresentability
in the sense of §5.7.1. Beyond existence it states the uniqueness of `h^X` up to isomorphism in `Fun(C, 𝒮)` and the
characterization of corepresentable functors by `C_{X/}` and initial objects (§5.7.6, §5.7.8), and it is proved from
the classification of left fibrations (§4.3.12) without marked straightening.

Statements outside this roadmap. The equivalences of ∞-categories `Fun(A, QC) ≃ coCart(A)` and
`Fun(Cᵒᵖ, QC) ≃ Cart(C)` natural in the base, their forms for left and right fibrations, and the existence of small
colimits in `𝒬` (Cisinski–Nguyen, Thm 8.13, Thm 8.16, Cor. 7.4) are, for `Cat∞`, those of GeneralizedCohomology §2.11;
their forms for `QC` and `𝒬` are planned for Part LimitsAndKanExtensions of this family (the functorial form of
straightening). Cospans, couplings, conjugate and dual fibrations, Hom-functors and the twisted arrow constructions
beyond §7.1 are planned for Part YonedaEmbedding. Three statements this roadmap mentions without using them in
any *Needs:* line are outside it, and their subjects are among those the family index assigns to that planned Part:
the agreement of §7.3.1 with Kerodon's definition of contravariant transport representations through cartesian
conjugates (Kerodon, Rem. 8.6.8.7, tag 05WK), on which the attribution of §7.3.3 to Kerodon's Prop. 8.6.8.3 rests;
Kerodon's Prop. 8.6.7.12 (tag 04FL), whose simplicial functor `τ` is §7.2.9; and the promotion of morphism spaces to a
functor `Cᵒᵖ × C → 𝒮` (Kerodon, Rem. 5.6.6.16, tag 038N). No target here depends on them.

## Exact supplier contracts

### From Mathlib

Paths are relative to the Mathlib repository at the pin.

- `CategoryTheory.Bicategory`, `CategoryTheory.LaxFunctor` (`Mathlib/CategoryTheory/Bicategory/Functor/Lax.lean`),
  `CategoryTheory.StrictlyUnitaryLaxFunctor`, `StrictlyUnitaryLaxFunctor.mk'`, `.id`, `.comp`,
  `StrictlyUnitaryPseudofunctor`, `StrictlyUnitaryPseudofunctor.toStrictlyUnitaryLaxFunctor`
  (`…/Bicategory/Functor/StrictlyUnitary.lean`), `StrictPseudofunctor`
  (`…/Bicategory/Functor/StrictPseudofunctor.lean`), `LocallyDiscrete`, `Functor.toPseudofunctor`
  (`…/Bicategory/LocallyDiscrete.lean`, `…/Bicategory/Functor/LocallyDiscrete.lean`), `Bicategory.Strict`.
  **Check:** `LaxFunctor.mapComp f g : map f ≫ map g ⟶ map (f ≫ g)`.
- `Bicategory.IsLocallyGroupoid`, `Bicategory.Pith`, `Bicategory.Pith.inclusion`
  (`Mathlib/CategoryTheory/Bicategory/LocallyGroupoid.lean`). **Check:** `Pith B` has the objects and 1-morphisms
  of `B` and the invertible 2-morphisms.
- `CategoryTheory.SimplicialThickening`, `SimplicialThickening.Path`, `CategoryTheory.SimplicialNerve`
  (`Mathlib/AlgebraicTopology/SimplicialNerve.lean`). **Check:** `Path i j` is ordered by inclusion of subsets, so
  a 2-simplex of `SimplicialNerve C` carries an edge `h → g ∘ f`. **Check:** `SimplicialNerve C : SSet.{max u v}`.
- `SSet.QCat`, `SSet.QCat.strictBicategory` (`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`).
  **Check:** as a simplicial category its morphism objects are `Fun(C, D)`, not cores.
- `SSet.op`, `SSet.opFunctor`, `SSet.opFunctorCompOpFunctorIso` (`Mathlib/AlgebraicTopology/SimplicialSet/Op.lean`).
  **Check:** `opFunctor ⋙ opFunctor ≅ 𝟭` is an isomorphism, not an equality.
- `SSet.hoFunctor`, `SSet.hoFunctor.monoidal`, `nerveAdjunction`, `CategoryTheory.nerve`, `SSet.horn`,
  `SSet.Quasicategory`, `SSet.InnerFibration`, `SSet.innerHornInclusions`, `SSet.uliftFunctor`;
  `SSet.fibration_pullbackObjObjπ` and its instances for `(ihom X).map p` and `(MonoidalClosed.pre i).app X`
  (`Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/PushoutProduct.lean`; Kerodon, Cor. 3.1.3.2, tag 00TL;
  Cor. 3.1.3.3, tag 00TM).
- `CategoryTheory.Pseudofunctor.Grothendieck`, `Grothendieck.forget`, `Grothendieck.map`,
  `CategoryTheory.Pseudofunctor.CoGrothendieck`, `CoGrothendieck.forget`
  (`Mathlib/CategoryTheory/Bicategory/Grothendieck.lean`). **Check:** a morphism `X ⟶ Y` of `F.Grothendieck` has
  `fiber : (F.map base.toLoc).toFunctor.obj X.fiber ⟶ Y.fiber`. **Check:** in `CoGrothendieck`,
  `fiber : X.fiber ⟶ (F.map base.op.toLoc).toFunctor.obj Y.fiber`.
- `CategoryTheory.Functor.IsStronglyCocartesian`, `IsStronglyCartesian`, `Functor.IsFibered`
  (`Mathlib/CategoryTheory/FiberedCategory/`, `…/FiberedCategory/Fibered.lean` for `Functor.IsFibered`),
  `CategoryTheory.Grothendieck`, `Functor.Elements`. **Check:** Kerodon's cocartesian morphisms of categories are the
  strongly cocartesian ones; Mathlib has no class for cocartesian fibrations of categories, so §5.1.9 is stated by
  existence of lifts.
- `CategoryTheory.SimplicialCategory`, `CategoryTheory.EnrichedCategory`, `CategoryTheory.EnrichedFunctor`,
  `CategoryTheory.GradedNatTrans`, `CategoryTheory.Center` (`Mathlib/CategoryTheory/Enriched/Basic.lean`,
  `…/Monoidal/Center.lean`), `CategoryTheory.EnrichedCategory.opposite`,
  `CategoryTheory.overEquivPresheafCostructuredArrow`, `Small`, `Shrink`. **Check:** the simplicial natural
  transformations `F ⟶ G` are `GradedNatTrans (𝟙_ (Center SSet)) F G`, named `CenterUnitGradedNatTrans SSet F G` by
  EnrichedCategories §1.1.1; Mathlib's `EnrichedNatTrans F G` is a natural transformation `F.forget ⟶ G.forget` of the
  underlying ordinary functors, natural only on vertices of the morphism simplicial sets.
- Basic carriers used in *Needs:* lines: `CategoryTheory.Over`, `CategoryTheory.Over.map`, `CategoryTheory.Under`
  (`Mathlib/CategoryTheory/Comma/Over/Basic.lean`), `CategoryTheory.SingleObj`, `CategoryTheory.typeToCat`
  (`Mathlib/CategoryTheory/Category/Cat.lean`), `CategoryTheory.Grothendieck.grothendieckTypeToCat`
  (`Mathlib/CategoryTheory/Grothendieck.lean`), `CategoryTheory.Functor.IsCorepresentable`
  (`Mathlib/CategoryTheory/Yoneda.lean`), `CategoryTheory.nerveFunctor`, `SSet.KanComplex`
  (`Mathlib/AlgebraicTopology/SimplicialSet/KanComplex.lean`), `SSet.Subcomplex`, `SSet.skeleton`,
  `SSet.Edge.InvStruct` (`Mathlib/AlgebraicTopology/SimplicialSet/CompStruct.lean`), `SSet.stdSimplex`,
  `SSet.stdSimplex.opIso` (`Mathlib/AlgebraicTopology/SimplicialSet/StdSimplex.lean`), `Cardinal.lift`,
  `CategoryTheory.Cat`, `CategoryTheory.Arrow` (`Mathlib/CategoryTheory/Comma/Arrow.lean`),
  `CategoryTheory.Functor.hom` (`Mathlib/CategoryTheory/Functor/Hom.lean`), `CategoryTheory.Functor.Fiber`
  (`Mathlib/CategoryTheory/FiberedCategory/Fiber.lean`), `CategoryTheory.Grothendieck.pre`,
  `CategoryTheory.Functor.toPseudofunctor'`, `CategoryTheory.Pseudofunctor.comp`
  (`Mathlib/CategoryTheory/Bicategory/Functor/Pseudofunctor.lean`), `CategoryTheory.Bicategory.Equivalence`
  (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), `CategoryTheory.CatEnriched`
  (`Mathlib/CategoryTheory/Bicategory/CatEnriched.lean`).

### From Tau Ceti

Paths are relative to `TauCeti/` in the Tau Ceti repository.

- `SSet.join.preimage_unionJoin_horn_boundary` (Kerodon, tag 018N;
  `AlgebraicTopology/SimplicialSet/Join/StdSimplex.lean`); `SSet.slice.rightFibration_map`,
  `SSet.coslice.leftFibration_map` (tag 018K), `SSet.coslice.rlp_restrictionMap` (tag 01C1)
  (`AlgebraicTopology/Quasicategory/Slice.lean`,
  `AlgebraicTopology/SimplicialSet/AnodyneExtensions/LeftRight/Slice.lean`).
- `SSet.slice`, `SSet.slice.π`, `SSet.slice.homEquiv`, `SSet.coslice`, `SSet.coslice.π`, `SSet.coslice.homEquiv`,
  `SSet.coslice.opSliceIso` (`AlgebraicTopology/SimplicialSet/Slice/Basic.lean`, `…/SimplicialSet/Coslice.lean`); `SSet.join`,
  `SSet.join.stdSimplexIso`, `SSet.join.opIso` (`…/SimplicialSet/Join/`). **Check:** `slice.homEquiv : (X ⟶ slice
  p) ≃ {τ : join X K ⟶ C // join.inr X K ≫ τ = p}`.
- `SSet.slice.rightFibration_π`, `SSet.coslice.leftFibration_π`, `SSet.coslice.leftFibration_map`,
  `SSet.coslice.quasicategory`, `SSet.coslice.rlp_map_of_rightAnodyneExtensions`
  (`AlgebraicTopology/Quasicategory/Slice.lean`).
- `SSet.Quasicategory.hornFilling_zero`, `hornFilling_last` (`AlgebraicTopology/Quasicategory/OuterHorn/Basic.lean`);
  `SSet.Edge.IsEquivalence`, `SSet.core`, `SSet.core.map`, `SSet.coreFunctor`, `SSet.core_tensor`,
  `SSet.core.kanComplex`, `SSet.op_core`, `SSet.core.opIso` (`…/Quasicategory/Core.lean`); `SSet.leftMappingSpace`,
  `SSet.rightMappingSpace`, `SSet.IsFullyFaithful`; `SSet.IsInitialVertex` (`…/Quasicategory/InitialVertex.lean`);
  `SSet.IsLocallySmall`.
- `SSet.existsUnique_horn_extension_of_isCoskeletal` (`AlgebraicTopology/SimplicialSet/Coskeletal.lean`).
  **Check:** the hypothesis is `k + 2 ≤ m`, so for a 3-coskeletal simplicial set it applies to horns of dimension
  at least 5.
- `SSet.CoCartesianFibration` (`…/Quasicategory/CoCartesian/Basic.lean`), `SSet.coCartesianFunctors`
  (`…/CoCartesian/Functors.lean`), `SSet.CartesianFibration` (`…/Quasicategory/Cartesian/Basic.lean`),
  `SSet.LeftFibration` (`…/SimplicialSet/AnodyneExtensions/LeftRight/Basic.lean`).
  **Check:** the core of `SSet.coCartesianFunctors p q` is `Map♯_A(X, Y)` of §6.5.1.
- `SSet.SpacesΔ`, `SSet.spaces`, `SSet.CatInftyΔ`, `SSet.catInfty`, `SSet.catInfty.quasicategory`,
  `SSet.CoreEnriched`, `SSet.spacesToCatInfty` (`…/Quasicategory/Spaces/`, `…/Quasicategory/CatInfty.lean`).
  **Check:** `SSet.catInfty = SimplicialNerve CatInftyΔ` is isomorphic to `QC` by `C ↦ Cᵒᵖ` on vertices (§3.0.1),
  not by the identity.
- `SimplicialNerve.fromNerve`, `SimplicialNerve.fullSubcategoryIso`
  (`AlgebraicTopology/SimplicialNerve/`); `TauCeti.HornThickening`, `TauCeti.hornPaths`,
  `HornThickening.exists_extension` (`…/SimplicialNerve/HornThickening/Basic.lean`; inner horns only);
  `TauCeti.SimplicialHomotopyCategory` (`AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean`);
  `EnrichedFunctor.IsDwyerKanEquivalence` (`…/SimplicialCategory/DwyerKan.lean`).
- `MarkedSSet`, `MarkedSSet.mapSharp` (`AlgebraicTopology/SimplicialSet/Marked/`). **Check:** `(mapSharp X).obj Y`
  has `n`-simplices the marked maps `Δ[n]^♯ ⊗ X ⟶ Y`.
- `TauCeti.PointedSSet`, `TauCeti.PointedSSet.enrichedCategory` (`AlgebraicTopology/SimplicialSet/Pointed/`);
  `CategoryTheory.Core.nerveIso` (`AlgebraicTopology/Quasicategory/Core.lean`).
- `CategoryTheory.Functor.Cleavage`, `CategoryTheory.Functor.IsPreFibered.cleavage`
  (`CategoryTheory/FiberedCategory/Cleavage.lean`); `CategoryTheory.Functor.Cleavage.pseudofunctor`,
  `CategoryTheory.Functor.Cleavage.isFiberedInGroupoids_iff_isGroupoid_pseudofunctor_obj`
  (`…/FiberedCategory/Pseudofunctor.lean`); `CategoryTheory.Functor.Cleavage.fromCoGrothendieck` with its
  `IsEquivalence` instance, `CategoryTheory.Functor.Cleavage.fromCoGrothendieck_comp_eq_forget`
  (`…/FiberedCategory/CoGrothendieck/Basic.lean`);
  `CategoryTheory.Pseudofunctor.CoGrothendieck.isStronglyCartesian_iff_isIso_fiber`
  (`…/FiberedCategory/CoGrothendieck/Map.lean`); `CategoryTheory.Functor.IsFiberedInGroupoids`
  (`…/FiberedCategory/Fibered/InGroupoids.lean`),
  `CategoryTheory.Pseudofunctor.CoGrothendieck.isFiberedInGroupoids_forget` (`…/FiberedCategory/Grothendieck.lean`);
  `CategoryTheory.Functor.IsFibered.op_iff_exists_isStronglyCocartesian` (`…/FiberedCategory/Opposite.lean`). Used in
  §5.1.8, §5.5.7 and §5.5.8.
- Not in either library: the Duskin nerve, ∞-bicategories, the conjugate of a simplicial category, slice and
  coslice simplicial categories, the weighted nerve, twisted arrows.
- Further declarations used in *Needs:* lines: `CategoryTheory.nerve.cosliceIso`
  (`TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Coslice.lean`),
  `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`, `SSet.Edge.IsEquivalence.isIso_homotopyCategoryHomMk`
  (`TauCeti/AlgebraicTopology/Quasicategory/HomotopyCategory.lean`), `SSet.core_eq_top`
  (`TauCeti/AlgebraicTopology/Quasicategory/Core.lean`), `SSet.join.inl`, `SSet.join.inr`, `SSet.join.map`
  (`TauCeti/AlgebraicTopology/SimplicialSet/Join/Basic.lean`), `SSet.SpacesΔ.toCatInftyΔ`,
  `SSet.spacesIsoFullSubcategory` (`TauCeti/AlgebraicTopology/Quasicategory/Spaces/CatInfty.lean`),
  `TauCeti.PointedSSet.basedMaps` (`TauCeti/AlgebraicTopology/SimplicialSet/Pointed/Closed.lean`).

### From ModelCategoryTheory

The family is [ModelCategoryTheory](../../ModelCategoryTheory/README.md); a citation `Part P §X.Y.Z` is the
statement with that label in its Part `P`.

- Part WeakFactorizationSystems §2.1.1, §2.1.2: the small object argument, for the factorizations of §5.5.2.
- Part KanQuillen §1.2.1, §2.3.2: the Kan–Quillen model structure; a Kan fibration which is a weak homotopy
  equivalence is a trivial Kan fibration (§4.3.5, §4.3.7, §4.3.8, §5.2.10).
- Part MonoidalModelCategories §3.1.1, §5.1.4: simplicial model categories and the pullback-power axiom;
  fibrant-cofibrant objects form a locally Kan simplicial category, and weak equivalences between them are
  simplicial homotopy equivalences (§5.2.10).

### From EnrichedCategories

The roadmap is [EnrichedCategories](../../EnrichedCategories/README.md); a citation `EnrichedCategories §X.Y.Z` is
the statement with that label in it.

- EnrichedCategories §1.1.1: `CenterUnitGradedNatTrans V F G`, the `V`-natural transformations, used for `V = SSet`
  (§7.0).

### From InfinityCategoryFoundations

The Part is [InfinityCategoryFoundations](../InfinityCategoryFoundations/README.md); a citation
`Part InfinityCategoryFoundations §X.Y.Z` is the statement with that label in it.

- §1.0: `N^hc`, the conjugate `C^c`, `Path[n]`, `Path[S]`, `Path ⊣ N^hc`, the isomorphism
  `N(Fun(C, D)) ≅ Fun(N(C), N(D))` (§1.0.10; tags 0062, 0064), the path categories of horns and boundaries,
  `hC ≅ hN^hc(C)`, `N^hc(Cᵒᵖ) ≅ N^hc(C)ᵒᵖ` (Kerodon tags 00KE, 00KF, 00KH, 00KN, 00KS, 00KT, 00KU, 00KV, 00KW, 00KX,
  00KZ, 00K6, 00K8, 00L2, 00L4, 00LA, 00LJ, 00LN, 00LR, 00LT, 00M4, 00M5, 00M7, 00M8). §1.1: Kan complexes, `𝒮`,
  `hKan` and its cartesian monoidal structure, the homotopy 2-category h₂Kan (§1.1.18) (tags 00TZ, 00U0, 00UV, 01YZ,
  01Z2, 02BQ). §1.2: pointed Kan complexes and the fiberwise criterion for homotopy equivalences (tags 00V5, 00VE,
  00XC). §1.3: Kan fibrations with contractible fibers (tag 00ZP).
- Layers 2 and 3: §2.0.2 (the homotopy category of a Kan complex as its fundamental groupoid; tag 0052), §2.1
  (homotopy pullback squares; tags 010U, 0111), §3.1 (the absolute diagonal criterion; tag 04HB), §3.3 (truncated Kan
  complexes).
- Layer 4: §4.1 (fibrations in groupoids and covering functors; tags 015A, 01QH), §4.2 (joins of categories; tag
  0165), §4.3 (the Duskin nerve, thin 2-simplices and Duskin's theorem; tags 009U, 009W, 009X, 009Z, 00A2, 00A3, 00A6,
  00A7, 00A8, 00AC, 00AD, 00AE, 00AF, 00AG).
- Layer 5: §5.0 (spines), §5.1 (inner fibrations; tag 01BJ), §5.2 (inner anodyne maps; tag 01BP), §5.3 (left and right
  fibrations, Kan fibrations as left and right fibrations, covering maps; tags 014L, 01GU, 0227, 0229, 022G, 022H,
  022N, 022V, 022W), §5.4 (left anodyne maps; tag 0154), §5.5 (joins and slices of simplicial sets; tag 0183), §5.6
  (slices of ∞-categories; tag 018F).
- §6.2 (weak homotopy equivalences; tag 0149).
- Layer 7: §7.1 (Joyal's theorem on outer horns, conservativity of left and right fibrations; tags 019F, 019K, 01EW),
  §7.2 (cores, the pointwise criterion, isofibrations of ∞-categories and their pullbacks, fibrations over a Kan
  complex, `Isom`; tags 01D0, 01DK, 01EZ, 01F3, 01H4, 01NV, 01NX, 02BY), §7.3 (equivalences of ∞-categories,
  isofibrations of simplicial sets; tags 01DY, 01FV, 01FW, 01G1, 01G2), §7.6 (the Joyal model structure; tag 01G7),
  §7.7 (exponentiation of isofibrations; tags 01G3, 01G6), §7.9 (`hQCat`; tags 01DR, 01HA).
- Layer 9: the covariant and contravariant model structures (§9.1), the fiberwise criterion for their weak
  equivalences (§9.2), and their invariance under categorical equivalence (§9.5: Cisinski, Thm 5.2.14, Prop. 5.3.1).
- Layer 10: §10.1 (morphism spaces; tag 01J5), §10.3 (oriented fiber products and the slice diagonal; tags 01KF, 01NR,
  04HZ, 02GH, 01KU), §10.4 (pinched morphism spaces, the composition law and the `hKan`-enriched homotopy category;
  tags 01KX, 01L0, 01L5, 01PQ, 01PV), §10.5 (morphism spaces of homotopy coherent nerves; tags 01LD, 01LE, 01LF, 01LG,
  02LP, 06QR).
- Layers 11 to 14: §11.1 (truncated morphisms of Kan complexes; tag 056J), §11.2 (truncated objects and morphisms;
  tags 05EC, 05F9), §11.3 (initial, final and discrete objects; tags 02H7, 02HJ, 02HS, 02J2, 02J5, 05EY, 06R1, 06RE),
  §11.4 (locally truncated ∞-categories; tag 0584); §12.1 (essentially surjective and fully faithful functors; tags
  01JQ, 01JH), §12.3 (recognition of equivalences; tag 01JX), §12.4 (Dwyer–Kan equivalences; tags 01Q0, 01Q1); §13.2
  (`n`-categorical inner fibrations; tag 05BP); §14.0 (tag 03RT), §14.1 (small simplicial sets; tags 03SA, 0614),
  §14.2 (essentially small simplicial sets; tags 03SJ, 03SK, 03SM, 03ST), §14.3 (local smallness), §14.4 (essentially
  small inner fibrations; tag 047C).

### From CartesianFibrations

The Part is [CartesianFibrations](../CartesianFibrations/README.md); a citation
`Part CartesianFibrations §X.Y.Z` is the statement with that label in it.

- Layers 1 and 2: §1.1 to §1.4 (cartesian and cocartesian edges of arbitrary morphisms of simplicial sets, locally
  cartesian edges, cartesian fibrations, exponentiation; tags 01T5, 01T8, 01TB, 01TC, 01TD, 01TE, 023H, 01TQ, 01TS,
  01TX, 01U0, 01U1, 01U3, 01U5, 01UA, 01UB, 01UD, 01UF, 01UG, 01UL, 01UM, 01UN, 01VG, 01VK), §2.1 to §2.3 (locally
  cartesian fibrations, fiberwise equivalences, equivalences over a base; tags 05DV, 05DW, 023M, 023S, 0281, 0285,
  0287, 028B, 028C, 028E).
- Layers 3 and 4: §3.1 (covariant transport; tags 019N, 023T), §3.3 (the homotopy transport representation; tags 019U,
  019Z, 0358), §4.1 (strict transport and cocartesian functors; tags 035J, 02T1), §4.2 (the weighted nerve and its
  comparison with the Grothendieck construction, §4.2.17 (a); tags 025X, 0260, 0263, 0267, 0268, 046Y), §4.3 (tag
  037P).
- Layer 5: §5.1 (marked simplicial sets and their local cartesian closedness, §5.1.4), §5.2 (marked left anodyne maps,
  marked left and right fibrations over a marked base, pushout-products of marked left anodyne maps with
  monomorphisms, §5.2.4), §5.3 (the cocartesian model structure over a marked base), §5.4 (its mapping spaces and
  equivalences).
- Layer 6: §6.1 (relative exponentials; tags 025H, 02RK), §6.2.2 (Nguyen, Thm 4.45), §6.2.6 (Cisinski–Nguyen, Thm
  2.4), §6.3.1 (Cisinski–Nguyen, Cor. 2.5, tag 029E), §6.3.3 (tag 029G), §6.3.4 (tag 029H), §6.3.5 (tag 029K), §6.3.7
  (Cisinski–Nguyen, Prop. 2.7); Scope and ownership lists the sections of this Part that cite each of them.
- Layer 7: §7.1 (categories of elements as left covering maps; tags 01Q8, 01QD, 01QP), §7.2 (classification of left
  covering maps; tags 027V, 027X), §7.3 (parametrized transport and the enriched homotopy transport representation;
  tags 02GT, 02GW, 02GX, 02GY, 02RM, 02RR, 02RU, 02RW).

## References

- **Kerodon.** Jacob Lurie, *Kerodon*, [kerodon.net](https://kerodon.net), PDF of 2026-06-25. A locator gives the
  number in that PDF and the stable four-character tag, as in (Kerodon, Thm 5.6.0.2, tag 028K); the tag resolves
  at `kerodon.net/tag/028K`. Sections used: §2.2.8, §2.3, §2.4 (prerequisites), §5.4, §5.5, §5.6, §8.1.0, §8.1.1,
  Prop. 8.1.2.1, Cor. 8.1.2.3, §8.6.7 through Prop. 8.6.7.11 with the simplicial functor of the proof of
  Prop. 8.6.7.12, and the statements of §8.6.8 restated in §7.3; Lemma 6.2.5.6 (tag 05Q8) for its proof.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press,
  2009; author's PDF of 9 April 2017. Pages are the printed pages. Used for locators: Convention 1.1.1.5, p. 5;
  Rem. 1.1.4.3, p. 18; Def. 1.1.5.5, p. 22; Ex. 2.1.1.2, p. 56; Thm 2.2.1.2, p. 74; Def. 2.4.7.2, p. 139;
  Lemma 2.4.4.1, p. 130; Prop. 2.4.7.6, p. 140; Cor. 2.4.7.11, p. 143; Thm 3.2.0.1, p. 169;
  Prop. 3.2.5.21, p. 204; Lemma 6.1.3.13, p. 549.
- **HA.** Jacob Lurie, *Higher Algebra*, author's PDF of 18 September 2017. Prop. 5.2.1.3, p. 805 (twisted
  arrows).
- **Cisinski.** Denis-Charles Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in
  Advanced Mathematics 180, Cambridge University Press, 2019. §5.2 and §5.3 (the universal left fibration,
  Def. 5.2.3 through Rem. 5.3.22); Thm 5.4.5.
- **Cisinski–Nguyen.** Denis-Charles Cisinski and Hoang Kim Nguyen, *The universal coCartesian fibration*,
  arXiv:2210.08945. §1 to §7; Thm 8.13, Rem. 8.14 and Thm 8.16.
- **Nguyen.** Hoang Kim Nguyen, *Covariant & contravariant homotopy theories*, arXiv:1908.06879. Thm 4.45, through
  Part CartesianFibrations §6.2.2.