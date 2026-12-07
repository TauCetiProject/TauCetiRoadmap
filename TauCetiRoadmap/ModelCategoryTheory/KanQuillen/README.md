# Roadmap: the Kan–Quillen model structure

**Summary.** This roadmap builds the Kan–Quillen model structure on simplicial sets — cofibrations the
monomorphisms, fibrations the Kan fibrations, weak equivalences the weak homotopy equivalences — and the
homotopy theory of Kan complexes around it, with no topological input.

It builds on Parts ModelCategories, ReedyCategories and CylinderModelStructures, and on the anodyne extensions,
factorizations, homotopy groups and long exact sequence already in Mathlib and Tau Ceti.

- **The model structure (Layer 1).** Existence, as the model structure of the cylinder `Δ[1] ⊗ −` and the
  anodyne extensions; products; diagonals of bisimplicial sets.
- **`Ex^∞` (Layer 2).** Subdivision, Kan's `Ex^∞`, right properness, and the identification of all
  fibrations with the Kan fibrations.
- **Homotopy groups (Layer 3).** Change of basepoint, Whitehead's theorem, filtered colimits, the
  simplexwise criterion for weak equivalences, categories of simplices, Quillen's Theorem A and homotopy
  colimits by simplicial replacement.
- **Connectivity (Layer 4).** Connective maps and their lifting characterization; connectivity of
  diagonals of bisimplicial sets; hypercovers.
- **Postnikov towers and Eilenberg–MacLane complexes (Layer 5).**

**Headline theorems.**
- The Kan–Quillen model structure exists, is combinatorial with generating cofibrations the boundary
  inclusions, is left proper, and its fibrant objects are the Kan complexes (§1.2).
- It is right proper, its fibrations are exactly the Kan fibrations and its trivial cofibrations exactly the
  anodyne extensions (§2.3).
- A map of Kan complexes is a weak homotopy equivalence exactly when it induces a bijection on `π₀` and
  isomorphisms on all homotopy groups at all basepoints (§3.2).
- A map whose pullback along every simplex is weakly contractible is a weak homotopy equivalence (§3.4).
- A map of bisimplicial sets that is a weak homotopy equivalence in simplicial degrees at most `n` has an
  `n`-connective diagonal, and the diagonal of a hypercover of a Kan complex is weakly equivalent to it
  (§4.4).

## How to read the build

Layer 1 checks that the anodyne extensions form the smallest class that is anodyne on both sides for the
cylinder `− ⊗ Δ[1]`, and reads the Kan–Quillen model structure off Part CylinderModelStructures; at
this stage fibrations are identified with Kan fibrations only between Kan complexes. Layer 2 constructs
`Ex^∞`, a fibrant replacement that preserves Kan fibrations and finite limits, deduces right properness,
and from it the identification of all fibrations and trivial cofibrations. Layer 3 completes the theory of
homotopy groups and proves the three statements that need them. Layer 4 is the theory of connectivity,
with its application to diagonals of bisimplicial sets and to hypercovers. Layer 5 is the theory of
truncation.

## Conventions

Locators such as (Cisinski, Thm 3.1.29) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§2.3.2` here and `Part KanQuillen §2.3.2`
elsewhere, is one target.

Simplicial sets are Mathlib's `SSet.{u}` with `Δ[n]`, `∂Δ[n]`, `Λ[n, i]`; `K ⊗ L` is the product and
`(ihom K).obj X` the internal hom. A homotopy between `f, g : X ⟶ Y` is Mathlib's `SSet.Homotopy f g`, a map
`X ⊗ Δ[1] ⟶ Y`.

- **Cofibrations, fibrations, anodyne extensions.** Cofibrations are the monomorphisms; fibrations are the
  Kan fibrations, the maps with the right lifting property against all horn inclusions `Λ[n, i] ⊆ Δ[n]`,
  `n ≥ 1`, `0 ≤ i ≤ n` (Mathlib's scoped classes in `SSet.modelCategoryQuillen`); the anodyne extensions are
  `SSet.anodyneExtensions`, the left lifting class of the Kan fibrations.
  Check: `∂Δ[1] ⊆ Δ[1]` lifts against every horn with `n ≥ 2` and is not a Kan fibration; `Δ[1]` is not a Kan
  complex, the horn `Λ[2, 0] ⟶ Δ[1]` with vertices `0, 1, 0` having no filler; `{0} ⊆ Δ[1]` is anodyne and
  `∂Δ[1] ⊆ Δ[1]` is not.
- **Weak homotopy equivalences.** `f : X ⟶ Y` is one when precomposition with `f` is a bijection
  `π₀ Fun(Y, Z) ⟶ π₀ Fun(X, Z)` for every Kan complex `Z` (Kerodon, Def. 3.1.7.12; Tau Ceti
  `SSet.IsWeakHomotopyEquivalence`).
  Check: `∂Δ[1] ⟶ Δ[0]` is not one: for `Z = Δ[0] ⊔ Δ[0]` the two sets have two and four elements.
- **The cylinder.** The functorial cylinder is `X ↦ X ⊗ Δ[1]` with ends Mathlib's `ι₀`, `ι₁`. The comparison
  with Part CylinderModelStructures, written there with `I X`, is through this functor; `∂₁` is `ι₁`.
  Check: the homotopy `Δ[0] ⊗ Δ[1] ⟶ Δ[1]` given by the identity goes from the vertex 0 to the vertex 1.
- **Homotopy groups.** `π n X x` is Tau Ceti's `SSet.KanComplex.π n X x`. The product `[p] · [q]` is the class
  of the face `d_n` of an `(n + 1)`-simplex whose faces `d_{n−1}`, `d_{n+1}` are `q`, `p` and whose other
  faces are constant.
  Check: in the nerve of a group `G`, `g ↦ [g]` is an anti-isomorphism from `G` to `π 1`.
- **Fibers.** The fiber of `p : E ⟶ B` over a vertex `b` is Tau Ceti's `SSet.fiber p b`.
- **Connectivity and truncation.** A Kan complex is `n`-connective, `n ≥ 0`, when it is non-empty and
  `π m X x` is trivial for `m < n` and all `x`; it is `n`-truncated when `π m X x` is trivial for `m > n`. A
  simplicial set is `n`-connective when `Ex^∞` of it is. (Kerodon, Def. 3.5.1.1, Def. 3.5.7.1.)
  Check: `K(A, n)` for `A ≠ 0` is `n`-connective, `n`-truncated and not `(n + 1)`-connective; `∂Δ[2]` is
  1-connective and not 2-connective, although every loop in it is degenerate.
- **Bisimplicial sets and diagonals.** A bisimplicial set is a simplicial object `X` in simplicial sets;
  `X_k` is the simplicial set in *outer* degree `k` and `X_{k,l}` its set of `l`-simplices. The diagonal
  `[n] ↦ X_{n,n}` is Tau Ceti's `CategoryTheory.SimplicialObject.diag`. "Levelwise" refers to the outer
  degree. The *transpose* exchanges the two degrees and has the same diagonal.
  Check: for `X_k = Δ[1]` for all `k`, constant in the outer direction, the diagonal is `Δ[1]`; the wrong
  formula `[n] ↦ X_{n,0}` would give the discrete simplicial set on the two vertices. For the external
  product `([k], [l]) ↦ Δ[p]_k × Δ[q]_l` the diagonal is `Δ[p] ⊗ Δ[q]`.
- **Last-vertex map.** `Ex X` has `n`-simplices the maps `sd Δ[n] ⟶ X`; the comparison `X ⟶ Ex X` is induced
  by Tau Ceti's `SSet.lastVertex : sd ⟶ 𝟭`.
  Check: at `Δ[1]` it sends the non-degenerate edge to the zigzag `0 → 1 ← 1`.

## Layer 1: The model structure

### 1.1 The homotopical structure

**1.1.1.** Prove: `X ↦ X ⊗ Δ[1]` is an exact cylinder for (monomorphisms, trivial fibrations) on simplicial
sets. (Cisinski, Ex. 2.4.10.)

*Needs:* Part CylinderModelStructures §1.1.4.

**1.1.2.** Prove: the class generated by the inclusions of `∂Δ[n] ⊗ Δ[1] ∪ Δ[n] ⊗ {1}` in `Δ[n] ⊗ Δ[1]`,
`n ≥ 0`, is the class generated by the horn inclusions `Λ[n, k] ⊆ Δ[n]` with `n ≥ 1`, `0 < k ≤ n`; with
`{0}` and `0 ≤ k < n` likewise. (Cisinski, Lemma 3.1.3.)

*Proof route.* Cisinski's: each horn inclusion is a retract of one of the first kind, and each map of the
first kind is a composite of pushouts of horns along the filtration of the prism by shuffles.

**1.1.3.** Prove: `SSet.anodyneExtensions` is a class of right and of left anodyne extensions for the
cylinder of §1.1.1, and is the smallest class that is both. (Cisinski, Prop. 3.1.2.)

*Needs:* §1.1.2; Mathlib `SSet.anodyneExtensions_pushoutObjObjι`; Part CylinderModelStructures §1.2.3.

### 1.2 Existence

**1.2.1.** Construct `SSet.modelCategoryKanQuillen : ModelCategory SSet`, the model structure of Part
CylinderModelStructures §2.2.1 for the structure of §1.1.3. Prove: its cofibrations are the monomorphisms;
its weak equivalences are `SSet.IsWeakHomotopyEquivalence`; its fibrant objects are the Kan complexes; a map
between Kan complexes is a fibration exactly when it is a Kan fibration; anodyne extensions are trivial
cofibrations and every fibration is a Kan fibration. (Cisinski, Thm 3.1.8, Def. 3.1.9.)

*Proof route.* The right fibrant objects are the Kan complexes by §1.1.3; homotopy classes of maps into a
Kan complex `Z` for the cylinder are the elements of `π₀ Fun(−, Z)`.

*Needs:* §1.1.3; Part CylinderModelStructures §2.2.1, §2.2.2.

**1.2.2.** Prove: the Kan–Quillen model structure is combinatorial with generating cofibrations the boundary
inclusions, every object is cofibrant, and it is left proper.

*Needs:* §1.2.1; Tau Ceti `llp_rlp_I`; Part ModelCategories §3.3.2, §4.1.1.

**1.2.3.** Prove: a map between Kan complexes is a weak homotopy equivalence exactly when it is a homotopy
equivalence, and the homotopy category of the Kan–Quillen structure is equivalent to the category of Kan
complexes and homotopy classes of maps.

*Needs:* §1.2.1; Part CylinderModelStructures §2.2.3.

### 1.3 Products and components

**1.3.1.** Prove: weak homotopy equivalences are stable under finite products, and for every simplicial set
`K` the functor `K ⊗ −` is left Quillen. (Cisinski, Cors 3.1.4, 3.1.10.)

*Needs:* §1.2.1; Part CylinderModelStructures §2.2.4.

**1.3.2.** Prove: `π₀` sends weak homotopy equivalences to bijections and commutes with finite products.
(Cisinski, Prop. 3.1.31.)

*Needs:* §1.2.1.

### 1.4 Realizations along the simplex category and diagonals

**1.4.1.** Prove: for a cosimplicial object `A` of a presheaf category, the colimit-preserving extension
`A_!` from simplicial sets preserves monomorphisms exactly when `A₀ ⊔ A₀ ⟶ A₁` is a monomorphism. (Cisinski,
Prop. 3.1.13.)

*Needs:* Mathlib `SSet.relativeCellComplexOfMono`.

**1.4.2.** Prove: let `A`, `B` be cosimplicial objects of a model category with small colimits such that
`A_!`, `B_!` send monomorphisms to cofibrations, and `A ⟶ B` a levelwise weak equivalence. Then
`A_! X ⟶ B_! X` is a weak equivalence for every simplicial set `X`. (Cisinski, Prop. 3.1.14.)

*Proof route.* The class of `X` for which the conclusion holds contains the simplices and is closed under
coproducts, pushouts along monomorphisms and sequential colimits of monomorphisms, by the gluing lemma;
conclude by the skeletal filtration.

*Needs:* Part ModelCategories §3.2.5, §3.2.6; Mathlib `SSet.skeleton`.

**1.4.3.** Prove: a map of bisimplicial sets that is a weak homotopy equivalence in each simplicial degree
induces a weak homotopy equivalence of diagonals. (Cisinski, Thm 3.1.16.)

*Proof route.* Cisinski's: the model structure of Part CylinderModelStructures on bisimplicial sets for the
cylinder `(Δ[0] ⊠ Δ[1]) × −` and the anodyne class generated by the maps `Δ[m] ⊠ Λ[n, k] ⟶ Δ[m] ⊠ Δ[n]`; 
levelwise weak equivalences are weak equivalences of that structure by §1.4.2, and the diagonal is left
Quillen by Part CylinderModelStructures §2.2.4.

*Needs:* §1.4.2; Part CylinderModelStructures §1.1.4, §1.4.1, §1.4.3, §2.2.1, §2.2.4; Tau Ceti
`SimplicialObject.diag`.

**Checks.**

- §1.2.1 does not yet say that a Kan fibration is a fibration: for a Kan fibration with target not a Kan
  complex this is §2.3.2.
- `∂Δ[2] ⟶ Δ[0]` is not a weak homotopy equivalence, while every horn `Λ[n, k] ⟶ Δ[0]` is.

### Dependencies

Parts ModelCategories, CylinderModelStructures.

## Layer 2: Subdivision and `Ex^∞`

### 2.1 Subdivision and `Ex`

**2.1.1.** Prove: `sd` preserves monomorphisms and anodyne extensions, so `sd ⊣ ex` is a Quillen adjunction
for the Kan–Quillen structure and `ex` preserves Kan fibrations and Kan complexes. (Cisinski,
Prop. 3.1.18.)

*Needs:* §1.4.1; Part CylinderModelStructures §3.2.3; Part ModelCategories §2.1.1.

**2.1.2.** Prove: the last-vertex map `sd X ⟶ X` is a weak homotopy equivalence. (Cisinski, Prop. 3.1.19.)

*Needs:* §1.4.2; Tau Ceti `SSet.lastVertex`.

**2.1.3.** Define the comparison `ρ : 𝟭 ⟶ ex`, adjoint to the last-vertex map. Prove: `ρ_X` is a monomorphism,
bijective on vertices, and a weak homotopy equivalence; `ex` preserves and detects weak homotopy
equivalences. (Cisinski, Lemma 3.1.20, Prop. 3.1.21.)

*Proof route.* Cisinski's: the bisimplicial set of maps `Δ[m] ⊗ sd Δ[n] ⟶ X` and §1.4.3 applied twice.

*Needs:* §1.4.3, §2.1.1, §2.1.2.

### 2.2 `Ex^∞`

**2.2.1.** Define `SSet.exInfty` as the sequential colimit of the iterates of `ex` along `ρ`, with
`SSet.toExInfty : 𝟭 ⟶ exInfty`. Prove: `exInfty` preserves finite limits, filtered colimits, monomorphisms,
Kan fibrations and trivial fibrations, and Kan fibrations and trivial fibrations are stable under filtered
colimits. (Cisinski, 3.1.22, Prop. 3.1.23, Lemma 3.1.24.)

*Needs:* §2.1.1; Mathlib `SSet.sdExAdjunction`, `Presentable.lean`.

**2.2.2.** Prove: `exInfty.obj X` is a Kan complex for every `X`. (Cisinski, Lemmas 3.1.25, 3.1.26,
Thm 3.1.27; Kerodon, Prop. 3.3.6.7.)

*Needs:* §2.2.1; Mathlib `SSet.stdSimplex.sdIso`.

**2.2.3.** Prove: `toExInfty.app X` is a monomorphism and a weak homotopy equivalence, hence a trivial
cofibration; a map `f` is a weak homotopy equivalence exactly when `exInfty.map f` is a homotopy
equivalence. (Cisinski, 3.1.22; Kerodon, Prop. 3.3.6.9.)

*Needs:* §2.1.3, §2.2.2, §1.2.3; Part ModelCategories §3.2.6.

### 2.3 Right properness and the fibrations

**2.3.1.** Prove: the Kan–Quillen model structure is right proper: the pullback of a weak homotopy
equivalence along a Kan fibration is one. (Cisinski, Cor. 3.1.28.)

*Proof route.* Apply `exInfty`, which preserves the pullback and the fibration, to reduce to a pullback of
Kan complexes along a fibration of §1.2.1, where the dual of Part ModelCategories §3.3.2 applies.

*Needs:* §2.2.1–§2.2.3, §1.2.1; Part ModelCategories §3.3.2.

**2.3.2.** Prove: a map is a fibration of the Kan–Quillen structure exactly when it is a Kan fibration, and a
trivial cofibration exactly when it is an anodyne extension. Equivalently: a Kan fibration is a trivial
fibration exactly when it is a weak homotopy equivalence, and a monomorphism is anodyne exactly when it is a
weak homotopy equivalence. (Cisinski, Thm 3.1.29; Kerodon, Prop. 3.3.7.6, Cor. 3.3.7.7.)

*Proof route.* Cisinski's: by the retract argument it suffices that a Kan fibration `p` that is a weak
equivalence is a trivial fibration; by §2.3.1 and base change to simplices one may take the target `Δ[n]`;
the inclusion of the fiber over the vertex 0 is a deformation retract, hence anodyne, and the fiber is a
contractible Kan complex; conclude with the two-out-of-three property of final maps.

*Needs:* §2.3.1; Part CylinderModelStructures §2.1.3, §3.2.2–§3.2.4, §3.3.2; Tau Ceti
`rlp_monomorphisms_iff_isWeakHomotopyEquivalence`.

**2.3.3.** Prove: a Kan fibration is a weak homotopy equivalence exactly when its fibers over all vertices
are weakly contractible.

*Needs:* §2.3.1, §2.3.2; Tau Ceti `SSet.fiber`, `SSet.IsWeaklyContractible`.

**Checks.**

- `ρ` at `Δ[1]` is not an isomorphism: `Ex Δ[1]` has the non-degenerate edge `0 → 1 ← 1`.
- `∂Δ[2]` is not a Kan complex and all its loops are degenerate, while `exInfty.obj (∂Δ[2])` has `π 1`
  isomorphic to `ℤ`.
- Right properness fails for pullbacks along maps that are not fibrations: the pullback of the weak
  homotopy equivalence `{0} ⊆ Δ[1]` along `{1} ⊆ Δ[1]` is `∅ ⟶ Δ[0]`.

### Dependencies

Layer 1; Parts ModelCategories, CylinderModelStructures.

## Layer 3: Homotopy groups

### 3.1 Abelian groups, change of basepoint, the end of the long exact sequence

**3.1.1.** Prove: for a Kan complex `X`, `π n X x` is abelian for `n ≥ 2`. (Kerodon,
Props 3.2.3.8–3.2.3.9.)

*Needs:* Tau Ceti `π.mul_mk_eq_iff`.

**3.1.2.** Construct, for a Kan complex `X` and an edge `e` from `x` to `y`, the change-of-basepoint bijection
`π n X x ≃ π n X y`, a group isomorphism for `n ≥ 1`, through the trivial fibration `Fun(Δ[1], X) ⟶ X`.
Prove: it depends only on the class of `e` in the fundamental groupoid, is functorial in `e`, and is natural
in `X`. (Kerodon, Constr. 3.2.2.17–Prop. 3.2.2.19.)

*Needs:* Tau Ceti `rlp_monomorphisms_pre_app`; Mathlib `SSet.FundamentalGroupoid`.

**3.1.3.** Prove: for `x` a vertex of a Kan complex `X`, the automorphism group of `x` in
`SSet.FundamentalGroupoid X` is anti-isomorphic to `π 1 X x`, naturally. (Kerodon, Prop. 3.2.2.14.)

**3.1.4.** Prove: homotopic maps of Kan complexes induce maps on homotopy groups that agree up to change of
basepoint; a homotopy equivalence induces bijections on `π₀` and on every `π n` at every vertex.

*Needs:* §3.1.2.

**3.1.5.** Construct, for a Kan fibration `p : E ⟶ B` of Kan complexes and a vertex `e` over `b`, the action of
`π 1 B b` on `π₀` of the fiber. Prove: two components of the fiber have the same image in `π₀ E` exactly when
they are in one orbit, and the stabilizer of the component of `e` is the image of `π 1 E e`. (Kerodon,
Constr. 3.2.5.5, Thm 3.2.6.1.)

*Needs:* Tau Ceti `HomotopySequence.δ`, `map_fiber_ι_eq_one_iff`.

### 3.2 Whitehead's theorem

**3.2.1.** Define: a map `f` of Kan complexes is a *π-isomorphism* when `π₀ f` is bijective and
`π n X x ⟶ π n Y (f x)` is bijective for all `n ≥ 1` and all vertices `x`. Prove: π-isomorphisms have two out
of three and are stable under retracts, and it suffices to test one vertex in each component. (Kerodon,
Thm 3.2.7.1.)

*Needs:* §3.1.2, §3.1.4.

**3.2.2.** Prove: a Kan fibration between Kan complexes is a trivial fibration exactly when it is a
π-isomorphism. (Kerodon, Prop. 3.2.7.2.)

*Needs:* §3.1.5; Tau Ceti `δ_eq_one_iff`, `map_fiber_ι_eq_one_iff`, `map_eq_one_iff`,
`SSet.rlp_monomorphisms_iff`.

**3.2.3.** Prove Whitehead's theorem: a map of Kan complexes is a weak homotopy equivalence exactly when it
is a π-isomorphism; a map of simplicial sets is a weak homotopy equivalence exactly when `exInfty` of it is
a π-isomorphism. (Kerodon, Thm 3.2.7.1; Cisinski, Cor. 3.8.14.)

*Needs:* §3.2.2, §2.2.3; Tau Ceti `isWeakFactorizationSystem_anodyneExtensions`,
`rlp_monomorphisms_iff_isWeakHomotopyEquivalence`.

### 3.3 Filtered colimits

**3.3.1.** Prove: `π₀` and the homotopy groups of Kan complexes commute with filtered colimits of Kan
complexes, and a filtered colimit of Kan complexes is a Kan complex.

*Needs:* Mathlib `SSet/Presentable.lean`.

**3.3.2.** Prove: weak homotopy equivalences are stable under filtered colimits in the arrow category.
(Cisinski, proof of Cor. 3.9.8; Kerodon, Prop. 3.2.8.3.)

*Needs:* §2.2.1, §3.2.3, §3.3.1.

### 3.4 The simplexwise criterion

**3.4.1.** Prove: if `p : X ⟶ S` is a map such that for every simplex `Δ[k] ⟶ S` the pullback `Δ[k] ×_S X` is
weakly contractible, then `p` is a weak homotopy equivalence. More generally, a map `X ⟶ Y` over `S` whose
pullback along every simplex of `S` is a weak homotopy equivalence is one. (Kerodon, Prop. 3.4.2.16,
Cor. 3.4.2.17.)

*Proof route.* The class of maps `T ⟶ S` along which the pullback of the given map is a weak homotopy
equivalence contains the simplices and is closed under coproducts, pushouts along monomorphisms and
sequential colimits of monomorphisms, since pullback along a map of simplicial sets preserves colimits and
monomorphisms; conclude by the skeletal filtration of `S`.

*Needs:* §1.2.2; Part ModelCategories §3.2.5, §3.2.6; Mathlib `SSet.skeleton`.

**3.4.2.** Prove: a natural transformation between functors induces a homotopy between the maps of nerves; a
functor with an adjoint induces a weak homotopy equivalence of nerves; the nerve of a category with an
initial or a terminal object is weakly contractible. (Kerodon, Ex. 3.1.5.7, Prop. 3.1.7.9.)

*Needs:* Mathlib `CategoryTheory.nerve`; Tau Ceti `IsWeakHomotopyEquivalence.of_homotopy`.

### 3.5 Categories of simplices, Theorem A and homotopy colimits

**3.5.1.** Prove: for a simplicial set `K`, with `Δ ↓ K` its category of simplices, the last-vertex map from
the nerve of `Δ ↓ K` to `K` is a weak homotopy equivalence, natural in `K`. (Hirschhorn, §18.9.)

*Proof route.* The functor sending `K` to the nerve of `Δ ↓ K` preserves colimits and monomorphisms, and
`Δ ↓ Δ[n]` has a terminal object; so the class of `K` for which the map is a weak homotopy equivalence
contains the simplices and is closed under coproducts, pushouts along monomorphisms and sequential colimits
of monomorphisms.

*Needs:* §3.4.2; Part CylinderModelStructures §1.4.4; Part ModelCategories §3.2.5, §3.2.6.

**3.5.2.** Prove Quillen's Theorem A: a functor `u : C ⥤ D` between small categories such that for every
object `d` the nerve of the comma category `u ↓ d` is weakly contractible induces a weak homotopy
equivalence of nerves; likewise with the comma categories `d ↓ u`. (Quillen, *Higher algebraic K-theory I*,
Theorem A.)

*Proof route.* Quillen's: the bisimplicial set of pairs of a chain in `C` and a chain in `D` starting at the
image of its last object maps to the nerve of `C` and to the nerve of `D`; in one direction the components
are nerves of categories with an initial object, in the other the nerves of the comma categories; apply
§1.4.3 twice.

*Needs:* §1.4.3, §3.4.2.

**3.5.3.** Prove: for a small category `J` and a diagram `F : J ⥤ SSet`, the diagonal of the simplicial
replacement of `F`, the bisimplicial set whose outer degree `n` is the coproduct of `F(j₀)` over chains
`j₀ ⟶ ⋯ ⟶ j_n`, with its natural cocone, exhibits a homotopy colimit of `F` for the Kan–Quillen structure.
In particular the nerve of `J` exhibits the homotopy colimit of the constant diagram at a point.
(Bousfield–Kan, XII.5.2; Hirschhorn, §18.9.)

*Proof route.* Both the homotopy colimit and the diagonal of the simplicial replacement send levelwise weak
equivalences to weak equivalences, by §1.4.3; for a projectively cofibrant `F` the map from the diagonal to
the colimit of `F` is a weak equivalence, by reduction along the generating projective cofibrations to the
diagrams `J(j, −) · K`, for which the simplicial replacement is the product of `K` with the nerve of `j ↓ J`.

*Needs:* §1.4.3, §3.4.2; Part ModelCategories §3.1.4, §3.2.5, §3.2.6, §6.1.3, §6.2.2.

**Checks.**

- For `K = Δ[0]` the category of simplices is the simplex category, whose nerve is weakly contractible, as
  §3.5.1 requires.
- In §3.5.2 the hypothesis on one object does not suffice: for the inclusion of an object into a discrete
  category on two objects one comma category is a point and the other is empty.
- The hypothesis of §3.4.1 concerns all simplices and not only vertices: the inclusion `∂Δ[1] ⊆ Δ[1]` has a
  one-point fiber over each vertex and is not a weak homotopy equivalence; its pullback along the
  non-degenerate edge is `∂Δ[1]`.
- A π-isomorphism requires bijectivity on `π₀`: the inclusion of a point in the discrete simplicial set on
  two points induces isomorphisms on all homotopy groups at its basepoint.

### Dependencies

Layers 1, 2.

## Layer 4: Connectivity

### 4.1 Connective objects and maps

**4.1.1.** Define `SSet.IsConnective (n : ℤ) X` as in the Conventions, with every simplicial set
`n`-connective for `n < 0`. Prove: it is invariant under weak homotopy equivalence, monotone in `n`, stable
under finite products, and for a Kan complex agrees with the condition on its own homotopy groups.
(Kerodon, Def. 3.5.1.1, Rem. 3.5.1.2.)

*Needs:* §2.2.2, §3.2.3.

**4.1.2.** Define: a map `f : X ⟶ Y` is `n`-connective when, for a factorization of `exInfty.map f` as an
anodyne extension followed by a Kan fibration, the fibers of the fibration over all vertices are
`n`-connective. Prove: this does not depend on the factorization; it is invariant under weak homotopy
equivalence of maps; for composable `f`, `g`: if both are `n`-connective so is `f ≫ g`; if `f ≫ g` is
`n`-connective and `f` is `(n − 1)`-connective then `g` is `n`-connective; if `f ≫ g` is `n`-connective and
`g` is `(n + 1)`-connective then `f` is `n`-connective; and a map is a weak homotopy equivalence exactly
when it is `n`-connective for all `n`. (Kerodon, Def. 3.5.1.13,
Props 3.5.1.15, 3.5.1.19, 3.5.1.22, 3.5.1.28.)

*Needs:* §4.1.1, §2.3.3; Tau Ceti long exact sequence.

### 4.2 The lifting characterization

**4.2.1.** Prove: for a Kan fibration `p` the following are equivalent: `p` is `n`-connective; its fibers over
all vertices are `n`-connective; `p` has the right lifting property against every monomorphism `A ⟶ B` with
`B` of dimension at most `n`; `p` has the right lifting property against `∂Δ[m] ⊆ Δ[m]` for `m ≤ n`.
(Kerodon, Prop. 3.5.2.1.)

*Needs:* §4.1.2; Mathlib `SSet.relativeCellComplexOfMono`.

**4.2.2.** Prove: a monomorphism `A ⟶ B` such that every non-degenerate simplex of `B` outside the image of
`A` has dimension greater than `n` is `n`-connective.

*Needs:* §4.2.1.

### 4.3 Homotopy pushouts

**4.3.1.** Prove: in a homotopy cocartesian square of simplicial sets, if one map is `n`-connective so is the
parallel one. (Kerodon, Cor. 3.5.2.7.)

*Needs:* §4.2.1, §4.2.2; Part ModelCategories §3.2.3, §3.2.4.

### 4.4 Diagonals of bisimplicial sets and hypercovers

**4.4.1.** Prove: the diagonal functor from bisimplicial sets to simplicial sets preserves colimits and
monomorphisms, and for a bisimplicial set `X` and `n ≥ 0` the map from the diagonal of the `n`-skeleton of
`X` in the outer direction to the diagonal of `X` is a monomorphism all of whose new non-degenerate
simplices have dimension greater than `n`; hence it is `n`-connective.

*Proof route.* The outer skeletal filtration presents `sk_{k−1} X ⟶ sk_k X` as a pushout of the
pushout-product of the latching map `L_k X ⟶ X_k`, a monomorphism, with `∂Δ[k] ⊆ Δ[k]` in the outer
direction; its diagonal is the pushout-product in simplicial sets, whose non-degenerate simplices outside
the source have dimension at least `k`.

*Needs:* §4.2.2; Part ReedyCategories §3.2.1, §4.1.5; Tau Ceti `SimplicialObject.diag`; Mathlib
`SSet.relativeCellComplexOfMono`.

**4.4.2.** Prove: the `n`-skeleton in the outer direction sends maps of bisimplicial sets that are weak
homotopy equivalences in outer degrees at most `n` to levelwise weak homotopy equivalences.

*Proof route.* Every bisimplicial set is Reedy cofibrant for the Kan–Quillen structure, and the left
adjoint of restriction to degrees at most `n` is left Quillen for the Reedy structures.

*Needs:* §1.2.1; Part ReedyCategories §4.1.3, §4.1.5, §4.2.3.

**4.4.3.** Prove: a map `f` of bisimplicial sets whose components `f_k` are weak homotopy equivalences for
`k ≤ n` has an `n`-connective diagonal. (HTT, Lemma 6.5.3.10, in the case of spaces to which its proof
reduces; used in the proof of Higher Algebra, Lemma 1.3.3.10.)

*Proof route.* In the square formed by the diagonals of `sk_n X ⟶ X`, `sk_n Y ⟶ Y`, `sk_n f` and `f`, the
first two are `n`-connective by §4.4.1 and the third is a weak homotopy equivalence by §4.4.2 and §1.4.3;
conclude by the composition and cancellation properties of §4.1.2.

*Needs:* §1.4.3, §4.1.2, §4.4.1, §4.4.2.

**4.4.4.** Prove: let `U_• ⟶ X` be an augmented simplicial object in Kan complexes whose matching maps
`U_n ⟶ M_n(U)`, with `M_0(U) = X`, are Kan fibrations that are surjective on `π₀`. Then the map from the
diagonal of `U_•` to `X` is a weak homotopy equivalence. For `X = Δ[0]` the hypothesis implies that `U_•` satisfies
Tau Ceti's `CategoryTheory.SimplicialObject.IsHypercover` as a simplicial object of simplicial sets. (HTT, Lemma 6.5.3.11 with
Rem. 6.5.4.7, in the case of spaces; used in the proof of HTT, Lemma 5.5.8.13.)

*Proof route.* A Kan fibration surjective on `π₀` is surjective on vertices, hence on `k`-simplices for
every `k`, lifting a vertex and extending along `{0} ⊆ Δ[k]`. So for each `k` the augmented simplicial set
`n ↦ U_{n,k}` over the set `X_k` has surjective matching maps and is a trivial fibration onto the constant
simplicial set at `X_k`. These are the components of the transpose of `U_•`, mapping to the transpose of the
constant bisimplicial set at `X`; apply §1.4.3 to the transposes.

*Needs:* §1.4.3; Tau Ceti `SimplicialObject.matchingMap`, `SSet.rlp_monomorphisms_iff`.

**Checks.**

- `∂Δ[n] ⊆ Δ[n]` is `(n − 1)`-connective and not `n`-connective; `Δ[n]/∂Δ[n]` is `n`-connective.
- A 0-connective map is one that is surjective on `π₀`: `Δ[0] ⟶ Δ[0] ⊔ Δ[0]` is `(−1)`-connective only.
- In §4.4.3 the bound is sharp: for `Y_k` the discrete simplicial set on the `k`-simplices of `Δ[n + 1]` and
  `X` its outer `n`-skeleton, the inclusion is an isomorphism in outer degrees at most `n` and its diagonal
  is `∂Δ[n + 1] ⊆ Δ[n + 1]`, which is `n`-connective and not `(n + 1)`-connective.
- The Čech nerve of a trivial Kan fibration `U ⟶ X` of Kan complexes satisfies the hypotheses of §4.4.4: its
  matching map in degree 0 is `U ⟶ X` and the higher ones are isomorphisms.

### Dependencies

Layers 1–3; Part ReedyCategories.

## Layer 5: Truncation, Postnikov towers and Eilenberg–MacLane complexes

### 5.1 Truncation and Postnikov sections

**5.1.1.** Define `SSet.IsTruncated (n : ℤ) X`: for a Kan complex, `π m X x` is trivial for all `m > n` and all
vertices `x`, with the convention that for `n < 0` this means that `X` is empty or weakly contractible; for
an arbitrary simplicial set, the condition on `exInfty.obj X`. Prove: invariance under weak homotopy
equivalence, monotonicity in `n`, stability under products and under passage to fibers of Kan fibrations
between truncated Kan complexes. (Kerodon, Def. 3.5.7.1, Prop. 3.5.7.9.)

*Needs:* §2.2.2, §3.2.3.

**5.1.2.** Define the Postnikov section `SSet.postnikovSection n X`, the image of `X` in its `n`-coskeleton
after identifying simplices with equal `n`-skeleta, as a functor of `X` with a natural map from `X`. Prove:
for a Kan complex `X` it is an `n`-truncated Kan complex, `X ⟶ postnikovSection n X` is a Kan fibration
inducing isomorphisms on `π m` for `m ≤ n`, and it commutes with products. (May, §8; Goerss–Jardine,
§VI.2; Kerodon, §3.5.7.)

*Needs:* §5.1.1; Mathlib `SSet.coskAdj`.

**5.1.3.** Prove: every map from a Kan complex `X` to an `n`-truncated Kan complex factors through
`postnikovSection n X`, uniquely up to homotopy.

*Needs:* §5.1.2, §4.2.1.

### 5.2 The Postnikov tower

**5.2.1.** Prove: the maps `postnikovSection (n + 1) X ⟶ postnikovSection n X` are Kan fibrations, natural in
`X`, with fibers whose homotopy groups vanish outside degree `n + 1`; and `X` is the limit of the tower.
(May, §8; Goerss–Jardine, §VI.2.)

*Needs:* §5.1.2; Tau Ceti long exact sequence.

**5.2.2.** Prove: for a tower of Kan fibrations of Kan complexes in which the map on `π m` is an isomorphism
from stage `n + 1` to stage `n` for `m ≤ n`, the limit is a Kan complex and its `π m` maps isomorphically to
that of stage `n` for `m ≤ n`. (Goerss–Jardine, §VI.2.)

*Needs:* §3.2.2; Tau Ceti long exact sequence.

### 5.3 Eilenberg–MacLane complexes

**5.3.1.** Define, for an abelian group `A` and `n ≥ 0`, `SSet.eilenbergMacLane A n`, the simplicial set
underlying the simplicial abelian group corresponding to `A` in degree `n` under Dold–Kan, as a functor of
`A` with its basepoint; for a group `G`, `K(G, 1)` is the nerve of `G`; for a set `S`, `K(S, 0)` is the
constant simplicial set. Prove: the nerve of an abelian group `A` is isomorphic to `eilenbergMacLane A 1`.
(Kerodon, Constr. 2.5.6.9.)

*Needs:* Mathlib `DoldKan.equivalence`; Tau Ceti `SSet.kanComplex_of_group`.

**5.3.2.** Construct an isomorphism `π n (eilenbergMacLane A n) ≃ A`, natural in `A`, and prove that the other
homotopy groups are trivial. (Kerodon, Constr. 2.5.6.9, Ex. 3.2.2.22.)

*Needs:* §5.3.1; Tau Ceti `ChainComplex.doldKanPiAddEquivHomology`.

**5.3.3.** Prove: for `n ≥ 1`, maps `X ⟶ eilenbergMacLane A n` correspond to normalized `n`-cocycles of `X`
with coefficients in `A`, and homotopy classes to cohomology classes. (May, §23.)

*Needs:* §5.3.1; Mathlib `DoldKan.equivalence`.

**5.3.4.** Prove: an `n`-connective Kan complex with basepoint, `n ≥ 1`, contains the subcomplex of simplices
whose `(n − 1)`-skeleton is at the basepoint, which is a Kan complex and whose inclusion is a weak homotopy
equivalence. (May, §8; Kerodon, Props 3.5.2.9–3.5.2.10.)

*Needs:* §4.2.1, §3.2.3.

**5.3.5.** Prove: a pointed Kan complex `X` that is `n`-connective and `n`-truncated, `n ≥ 1`, is homotopy
equivalent to `K(π n X x, n)` by an equivalence inducing the identity on `π n` through §5.3.2, with the
nerve of `π 1 X x` for `n = 1`; conversely `K(G, n)` is `n`-connective and `n`-truncated. A Kan complex `X` is
0-truncated exactly when the map `X ⟶ K(π₀ X, 0)` is a homotopy equivalence. (Kerodon, Prop. 3.5.7.19.)

*Needs:* §5.3.2–§5.3.4, §5.1.3.

**5.3.6.** Prove: the fiber of `postnikovSection (n + 1) X ⟶ postnikovSection n X` over a vertex in the
component of `x` is homotopy equivalent to `K(π (n + 1) X x, n + 1)`. (May, §8.)

*Needs:* §5.2.1, §5.3.5.

**5.3.7.** Define the pointed mapping complex of pointed simplicial sets. Prove: for `n ≥ 1` and abelian
groups `A`, `B` (groups for `n = 1`), the pointed mapping complex from `K(A, n)` to `K(B, n)` is a Kan
complex whose `π₀` is the set of homomorphisms `A ⟶ B`, through §5.3.2, and whose components are weakly
contractible. (May, §23.)

*Needs:* §5.3.2, §5.3.3.

**Checks.**

- The nerve of the symmetric group on three letters is 1-truncated and not 0-truncated; `Δ[0] ⊔ N(ℤ)` is not
  0-truncated although its homotopy groups at one of its components vanish.
- `K(ℤ, 2)` is 2-connective in the indexing of the Conventions, which is "simply connected" classically.

### Dependencies

Layers 1–4.

## Downstream consumers

Part MonoidalModelCategories uses §1.2.1, §1.2.2, §1.3.1, §1.3.2, §1.4.3, §2.3.1, §2.3.2 and §3.3.2. Parts
EnrichedHomotopyTheory and BousfieldLocalization use the same statements through it.
GeneralizedCohomology (G2, item 1) uses §1.2.1 and §2.3.2.

## Scope and ownership

- **Weak equivalences.** The weak equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`. The model
  structure is a term of `ModelCategory SSet`, not an instance. No statement of this roadmap involves
  geometric realization: the equivalence of `SSet.IsWeakHomotopyEquivalence` with the realization weak
  equivalences of `TauCeti/AlgebraicTopology/SimplicialSet/WeakEquivalence.lean` is owned by
  GeneralizedCohomology (G2, item 1), which takes the model structure from this roadmap.
- **Already in the library, cited and not planned.** Mathlib: Kan complexes and Kan fibrations, anodyne
  extensions with the pushout-product theorem, the subdivision adjunction, `π₀`, the fundamental groupoid,
  skeleta and the cell structure of monomorphisms, coskeleta, the Dold–Kan correspondence. Tau Ceti: the two
  weak factorization systems with functorial factorizations; the homotopy groups of a Kan complex with
  their group structure; the long exact sequence of a Kan fibration with its connecting homomorphism; weak
  homotopy equivalences with two out of three and their characterization between Kan complexes; anodyne
  extensions are weak homotopy equivalences; the identification of trivial fibrations and of anodyne
  extensions among Kan fibrations and monomorphisms *with Kan target*; the last-vertex map; fibers; simplicial
  groups are Kan; the homotopy groups of a simplicial abelian group.
- **Not here.** The simplicial monoidal structure of the model category (Part MonoidalModelCategories §5.1);
  model structures on other presheaf categories; left and right fibrations.

## Exact supplier contracts

### From Mathlib

- `AlgebraicTopology/SimplicialSet/CategoryWithFibrations.lean`: `SSet.modelCategoryQuillen.I`, `J`, the
  scoped cofibrations and fibrations, `SSet.rlp_monomorphisms`. `KanComplex.lean`: `SSet.KanComplex`.
- `AnodyneExtensions/`: `SSet.anodyneExtensions`, `SSet.anodyneExtensions_pushoutObjObjι`,
  `SSet.fibration_pullbackObjObjπ`, the Kan complex structure on internal homs into a Kan complex.
- `Subdivision.lean`: `SSet.sd`, `SSet.ex`, `SSet.sdExAdjunction`, `SSet.stdSimplex.sdIso`.
- `PiZero.lean`: `SSet.π₀`. `FundamentalGroupoid/`: `SSet.FundamentalGroupoid`. `Homotopy.lean`:
  `SSet.Homotopy`. `Skeleton.lean`: `SSet.skeleton`, `SSet.relativeCellComplexOfMono`. `Degenerate.lean`:
  the uniqueness of the non-degenerate representative of a simplex. `Coskeletal.lean`: `SSet.cosk`,
  `SSet.coskAdj`. `Monomorphisms.lean`: stability of monomorphisms under colimits. `Presentable.lean`.
- `AlgebraicTopology/DoldKan/`: `CategoryTheory.Abelian.DoldKan.equivalence`.
- `CategoryTheory/Presentable/Presheaf.lean`: `SSet` is locally presentable.

### From Tau Ceti

- `SimplicialSet/Factorization.lean`: `SSet.modelCategoryQuillen.hasSmallObjectArgument_I`, `llp_rlp_I`,
  `isWeakFactorizationSystem_monomorphisms`, `isWeakFactorizationSystem_anodyneExtensions`,
  `SSet.anodyneExtensions_le_monomorphisms`.
- `SimplicialSet/WeakHomotopyEquivalence.lean`: `SSet.IsWeakHomotopyEquivalence`,
  `isWeakHomotopyEquivalence_iff_homotopy`, `IsWeakHomotopyEquivalence.of_precomp`, `of_postcomp`,
  `of_homotopy`, `isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`,
  `isWeaklyContractible_iff_isWeakHomotopyEquivalence`. `WeaklyContractible.lean`:
  `SSet.IsWeaklyContractible`.
- `SimplicialSet/AnodyneExtensions/WeakHomotopyEquivalence.lean`:
  `SSet.anodyneExtensions.isWeakHomotopyEquivalence`, `SSet.rlp_monomorphisms_pre_app`.
  `AnodyneExtensions/Cylinder.lean`: `SSet.anodyneExtensions_ι₀`, `SSet.anodyneExtensions_ι₁`.
- `SimplicialSet/WeakHomotopyEquivalence/TrivialFibration.lean`:
  `SSet.isWeakHomotopyEquivalence_of_rlp_monomorphisms`,
  `SSet.rlp_monomorphisms_iff_isWeakHomotopyEquivalence` (Kan fibrations with Kan target),
  `SSet.anodyneExtensions_iff_isWeakHomotopyEquivalence` (monomorphisms with Kan target).
- `SimplicialSet/TrivialFibration.lean`: `SSet.rlp_monomorphisms_iff`,
  `SSet.bijective_mapπ₀_of_rlp_monomorphisms`.
- `SimplicialSet/KanComplex/HomotopyGroup.lean`: `SSet.KanComplex.π`, `π.map`, `π.mapHom`, `π.zeroEquiv`,
  `π.mul_mk_eq_iff`, the group structure in positive degrees. `KanComplex/HomotopySequence.lean`:
  `HomotopySequence.δ`, `δHom`, `δ_eq_one_iff`, `map_fiber_ι_eq_one_iff`, `map_eq_one_iff`.
- `SimplicialSet/Fiber.lean`: `SSet.fiber`. `SimplicialSet/Subdivision.lean`: `SSet.lastVertex`.
- `SimplicialSet/KanComplex/SimplicialGroup/`: `SSet.kanComplex_of_group`. `DoldKan/HomotopyGroups.lean`:
  `ChainComplex.doldKanPiAddEquivHomology`.
- `SimplicialObject/Bisimplicial.lean`: `CategoryTheory.SimplicialObject.diag`.
  `SimplicialObject/Matching.lean`: `CategoryTheory.SimplicialObject.matchingMap`.
  `SimplicialObject/Hypercover.lean`: `CategoryTheory.SimplicialObject.IsHypercover`.

### From TauCetiRoadmap.ModelCategoryTheory, Part ModelCategories

§2.1.1 (Quillen adjunctions), §2.2.1 (Quillen equivalences), §3.1.4 (homotopy colimits), §3.2.2–§3.2.6
(homotopy cocartesian squares, gluing lemma, sequential colimits), §3.3.1, §3.3.2 (properness), §4.1.1
(combinatorial model categories), §6.1.3, §6.2.2 (projective structures, homotopy colimits).

### From TauCetiRoadmap.ModelCategoryTheory, Part ReedyCategories

§3.2.1 (latching and matching objects), §4.1.3 (the Reedy model structure for a strict Reedy category),
§4.1.5 (skeleta), §4.2.3 (simplicial objects of a presheaf category).

### From TauCetiRoadmap.ModelCategoryTheory, Part CylinderModelStructures

§1.1.3, §1.1.4 (presheaf categories), §1.2.3 (smallest anodyne class), §1.4.1, §1.4.3, §1.4.4
(Eilenberg–Zilber categories), §2.1.3, §2.1.4, §2.2.1–§2.2.4 (the
model structure), §3.1.1, §3.2.2–§3.2.4 (slices and final maps), §3.3.2.

## References

- **Cisinski.** Denis-Charles Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in
  Advanced Mathematics 180, Cambridge University Press, 2019,
  [author's PDF](https://cisinski.app.uni-regensburg.de/CatLR.pdf). Ex. 2.4.10; §3.1: Prop. 3.1.2,
  Lemma 3.1.3, Cor. 3.1.4, Thm 3.1.8, Def. 3.1.9, Cor. 3.1.10, Props 3.1.13, 3.1.14, Thm 3.1.16,
  Props 3.1.18, 3.1.19, Lemma 3.1.20, Prop. 3.1.21, 3.1.22, Prop. 3.1.23, Lemmas 3.1.24–3.1.26, Thm 3.1.27,
  Cor. 3.1.28, Thm 3.1.29, Prop. 3.1.31; Cor. 3.8.14; proof of Cor. 3.9.8.
- **Kerodon.** Jacob Lurie, *Kerodon*, an online resource for homotopy-coherent mathematics,
  [kerodon.net](https://kerodon.net). Def. 3.1.7.12; Ex. 3.1.5.7, Prop. 3.1.7.9; §3.2 (homotopy groups,
  Thm 3.2.6.1, Thm 3.2.7.1, Prop. 3.2.7.2, Prop. 3.2.8.3); §3.3 (Props 3.3.6.7, 3.3.6.9, 3.3.7.6,
  Cor. 3.3.7.7); §3.4 (Prop. 3.4.2.16, Cor. 3.4.2.17); §3.5 (Def. 3.5.1.1, Def. 3.5.1.13, Prop. 3.5.2.1,
  Cor. 3.5.2.7, Def. 3.5.7.1, Prop. 3.5.7.19); Constr. 2.5.6.9. Cited by locator.
- **Quillen.** Daniel Quillen, *Higher algebraic K-theory I*, Lecture Notes in Math. 341, Springer, 1973.
  Theorem A; cited by locator only.
- **Bousfield–Kan.** A. K. Bousfield and D. M. Kan, *Homotopy Limits, Completions and Localizations*,
  Lecture Notes in Math. 304, Springer, 1972. XII.5.2; cited by locator only.
- **Hirschhorn.** Philip S. Hirschhorn, *Model Categories and Their Localizations*, Mathematical Surveys and
  Monographs 99, American Mathematical Society, 2003. §18.9; cited by locator only.
- **Goerss–Jardine.** Paul G. Goerss and John F. Jardine, *Simplicial Homotopy Theory*, Progress in
  Mathematics 174, Birkhäuser, 1999. §VI.2. Cited by locator only.
- **May.** J. Peter May, *Simplicial Objects in Algebraic Topology*, University of Chicago Press, 1967.
  §8, §23. Cited by locator only.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Lemmas 6.5.3.10,
  6.5.3.11, Rem. 6.5.4.7, and the proof of Lemma 5.5.8.13, for the statements of §4.4 in the case of spaces.
- **Higher Algebra.** Jacob Lurie, *Higher Algebra*, author's PDF, version of 18 September 2017,
  [math.ias.edu/~lurie/papers/HA.pdf](https://www.math.ias.edu/~lurie/papers/HA.pdf). Lemma 1.3.3.10.
- **Nguyen.** Hoang Kim Nguyen, *Covariant & Contravariant Homotopy Theories*,
  [arXiv:1908.06879](https://arxiv.org/abs/1908.06879). Lemma 4.3, through Part CylinderModelStructures.
