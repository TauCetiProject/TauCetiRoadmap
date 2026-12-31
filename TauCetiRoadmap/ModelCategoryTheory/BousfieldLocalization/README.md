# Roadmap: left Bousfield localization and presentations of combinatorial model categories

**Summary.** This roadmap constructs the left Bousfield localization of a simplicial model category at a
set of maps, and proves that every combinatorial model category is Quillen equivalent to a localization
of a category of simplicial presheaves.

It builds on Parts AccessibleLimits, WeakFactorizationSystems, ModelCategories, ReedyCategories,
KanQuillen, MonoidalModelCategories and EnrichedHomotopyTheory, and on the roadmap EnrichedCategories.

- **Local objects (Layer 1).** Local objects and local equivalences in a simplicial model category.
- **Localization (Layer 2).** Existence, universal property and classification of left Bousfield
  localizations.
- **Presentations (Layer 3).** Cosimplicial resolutions, the universal property of simplicial presheaves,
  and Dugger's theorem.

**Headline theorems.**
- For a left proper combinatorial simplicial model category and a small set `S` of cofibrations, the
  cofibrations and the `S`-local equivalences form a left proper combinatorial simplicial model structure
  whose fibrant objects are the fibrant `S`-local objects (§2.1).
- Every combinatorial model category is Quillen equivalent to a left Bousfield localization of the
  projective model structure on simplicial presheaves on a small category, hence to a left proper
  combinatorial simplicial model category (§3.3).

## How to read the build

Layer 1 defines local objects and local equivalences through derived mapping spaces and gives the lifting
criterion that turns locality into a right lifting property. Layer 2 builds the localized model structure
by Smith's theorem and proves the statements that make it usable. Layer 3 shows that a functor from a small
category to a model category extends, up to homotopy uniquely, to a left Quillen functor from simplicial
presheaves, and that for a combinatorial model category a suitable such functor becomes a Quillen
equivalence after localizing.

## Conventions

Locators such as (HTT, Prop. A.3.7.3) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§2.1.1` here and `Part BousfieldLocalization
§2.1.1` elsewhere, is one target.

- **The ambient category.** `A` is a simplicial model category in the sense of Part MonoidalModelCategories
  §3.1.1, with mapping spaces `Map(X, Y)`; `T` denotes a class of maps of `A` at which one localizes. The
  derived mapping space `RMap(X, Y)` is `Map(QX, RY)` for a cofibrant replacement `QX` and a fibrant
  replacement `RY`, an object of the homotopy category of simplicial sets. Simplicial sets carry the
  Kan–Quillen structure of Part KanQuillen, whose weak equivalences are Tau Ceti's
  `SSet.IsWeakHomotopyEquivalence` (see the supplier contracts).
  Check: for `A` simplicial sets, `RMap(X, Y)` is the internal hom into a Kan replacement of `Y`.
- **Local.** An object `Z` is *`T`-local* when `RMap(Y, Z) ⟶ RMap(X, Z)` is an isomorphism for every map
  `X ⟶ Y` of `T`; a map `f` is a *`T`-local equivalence* when `RMap(f, Z)` is an isomorphism for every
  `T`-local `Z`. `T`-local objects need not be fibrant.
  Check: for `T` empty every object is local and the local equivalences are the weak equivalences. For `A`
  simplicial sets, `n ≥ 1` and `T` the single map `∂Δ[n + 1] ⟶ Δ[0]`, a Kan complex `Z` is local exactly when
  `π m Z z` is trivial for all `m ≥ n` and all vertices `z`.
- **Lean names.** The proposed library names are `HomotopicalAlgebra.IsLocalObject` and
  `HomotopicalAlgebra.localEquivalences`, kept apart from Mathlib's `isLocal`; no library declares them.
  `Suggested.lean`, in the namespace `TauCetiRoadmap.ModelCategoryTheory.BousfieldLocalization`, states
  §2.1.2 with `IsFibrantLocalObject` (the fibrant `T`-local simplicial sets, that is, the `T`-local Kan
  complexes) and `localEquivalences`; §2.1.1 with `mapSpace`, `mapSpaceMap` (the mapping spaces, right
  adjoint to the action), `IsFibrantLocal` and `IsLeftProperModel`, for a simplicial model category in the
  form `IsModelCategoryOver` of Part MonoidalModelCategories §3.1.1, with `IsLeftQuillenBifunctor` (Part
  ModelCategories §2.4.1); and §3.3.3 and the first clause of §3.3.4 with `IsCombinatorialModel` (Part
  ModelCategories §4.1.1; the three classes are restated in the form of Part MonoidalModelCategories),
  `IsQuillenEquivalence` (Part ModelCategories §2.2.1), `projectiveCofibrations` and
  `levelwiseWeakEquivalences` (§3.2.1); the second clause of §3.3.4 asks the left adjoint to be
  Mathlib's `Functor.LeftLinear` for the actions of simplicial sets.
- **Localization of a model structure.** A model structure `A'` on the category underlying `A` is a
  *localization* of `A` when it has the same cofibrations and more weak equivalences. Its identity functor
  from `A` is then left Quillen. (HTT, §A.3.7.)
  Check: for sets, the injective–surjective structure is not a localization of the trivial one: the
  cofibrations differ.

## Layer 1: Local objects and local equivalences

### 1.1 Definitions

**1.1.1.** Define, in a simplicial model category `A`, `T`-local objects and `T`-local equivalences as in
the Conventions. Prove: both notions depend only on the image of `T` in the homotopy category of arrows, so
every small set `T` of maps has the same local objects and local equivalences as a small set of
cofibrations between cofibrant objects (each map `X ⟶ Y` replaced by a cofibration `X' ⟶ Y'` from a
cofibrant replacement `X' ⟶ X` followed by a trivial fibration `Y' ⟶ Y`); local objects are closed under
weak equivalence; weak equivalences are local equivalences; local equivalences have two out of three and
are stable under retracts; a local equivalence between local objects is a weak equivalence. (HTT, §A.3.7,
the definitions before Lemma A.3.7.1; the construction at the start of the proof of Lemma A.3.7.1 for the
replacement.)

*Needs:* Part MonoidalModelCategories §3.2.1, §5.1.2.

**1.1.2.** Prove: for a left proper simplicial model category, a cofibration `i : X ⟶ Y` is a `T`-local
equivalence exactly when `Map(Y, Z) ⟶ Map(X, Z)` is a trivial Kan fibration for every fibrant `T`-local
`Z`. (HTT, Lemma A.3.7.1.)

*Needs:* §1.1.1; Part KanQuillen §2.3.2; Part ModelCategories §3.3.1; Part MonoidalModelCategories §3.1.2
(the simplicial model category `Under X`).

**1.1.3.** Prove: in a simplicial model category, for `T` a set of cofibrations between cofibrant objects,
a fibrant object `Z` is `T`-local exactly when `Z ⟶ ∗` has the right lifting property against the
pushout-products of the maps of `T` with the boundary inclusions `∂Δ[n] ⊆ Δ[n]`. (HTT, proof of
Prop. A.3.7.3, first step, for cofibrations between cofibrant objects.)

*Needs:* §1.1.1; Part KanQuillen §2.3.2; Part MonoidalModelCategories §3.1.1.

**1.1.4.** Prove: a simplicial adjunction `F ⊣ G` between simplicial model categories with left proper target
is a Quillen adjunction exactly when `F` preserves cofibrations and `G` preserves fibrant objects. (HTT,
Cor. A.3.7.2.)

*Needs:* §1.1.2; Part ModelCategories §2.1.1; Part MonoidalModelCategories §3.3.1.

**1.1.5.** Prove: let `A` be a simplicial model category, `F ⊣ G` a Quillen adjunction from `A` to a model
category `B` with small colimits, and `t : Y ⟶ Y'` a map between cofibrant objects of `A` whose image under
the left derived functor of `F` is an isomorphism. Then `F(K ⊙ t)` is a weak equivalence for every
simplicial set `K`, and `G X` is `{t}`-local for every fibrant object `X` of `B`. (Proved here from its
*Needs:*; for a simplicial adjunction it is the step (2) ⇒ (3) of the proof of HTT, Prop. A.3.7.9.)

*Proof route.* `K ⊙ Y` and `K ⊙ Y'` are cofibrant. For `K = Δ[n]`, `Δ[n] ⊙ Y ⟶ Y` is a weak equivalence
between cofibrant objects, since `− ⊙ Y` is left Quillen, so `F(Δ[n] ⊙ t)` is a weak equivalence by K.
Brown's lemma and two out of three. Build `K` by induction on dimension, attaching nondegenerate simplices
one at a time: `F` preserves the pushouts along the cofibrations `∂Δ[n] ⊙ Y ⟶ Δ[n] ⊙ Y` and the
transfinite composites, so the gluing lemma and its transfinite form give the induction step. Then, for
every simplicial set `K`, maps `K ⟶ Map(Y, G X)` in the homotopy category of simplicial sets are the
components of `Map(K ⊙ Y, G X)`, that is, the maps `K ⊙ Y ⟶ G X` in the homotopy category of `A`, that is,
the maps `F(K ⊙ Y) ⟶ X` in the homotopy category of `B`, naturally in `Y`; so `Map(Y', G X) ⟶ Map(Y, G X)`
is an isomorphism in the homotopy category of simplicial sets.

*Needs:* §1.1.1; Part ModelCategories §1.1.1, §1.1.4, §2.1.3, §2.4.1, §3.2.6, §3.3.5; Part
MonoidalModelCategories §3.1.1, §5.1.2; EnrichedCategories §4.2.1.

### Dependencies

Parts ModelCategories, KanQuillen, MonoidalModelCategories; EnrichedCategories.

## Layer 2: Left Bousfield localization

### 2.1 Existence

**2.1.1.** Prove: for a left proper combinatorial simplicial model category `A` and a small set `T` of
cofibrations, there is a model structure `T⁻¹A` on the same category with cofibrations those of `A` and
weak equivalences the `T`-local equivalences; it is combinatorial, simplicial and left proper, and its
fibrant objects are the fibrant `T`-local objects of `A`. (HTT, Prop. A.3.7.3.)

*Proof route.* HTT's, after a first reduction: replace `T` by a small set of cofibrations between cofibrant
objects with the same local objects and local equivalences (§1.1.1). Then enlarge `T` by the
pushout-products of §1.1.3 and a set of generating trivial cofibrations; the small object argument gives an
accessible functor `L` with a natural local equivalence `X ⟶ L X` to a fibrant local object, and a map is a
local equivalence exactly when `L` of it is a weak equivalence (§1.1.1); so the local equivalences are
accessible and accessibly embedded, and satisfy the solution-set condition; the cofibrations that are
local equivalences are stable under pushout and transfinite composition by §1.1.2; apply Smith's theorem.
The pushout-product of a monomorphism of simplicial sets with a cofibration that is a local equivalence is
again a cofibration and a local equivalence, by §1.1.2 applied to the adjoint lifting problem, so `T⁻¹A`
is simplicial. Left properness: factor a local equivalence as a
cofibration, which is then a local equivalence, followed by a trivial fibration of `A`, and use the left
properness of `A`.

*Needs:* §1.1.1, §1.1.2, §1.1.3; Part ModelCategories §3.3.1, §4.1.1, §4.1.3, §4.2.1, §4.2.2; Part
WeakFactorizationSystems §2.1.2, §2.1.3; Part AccessibleLimits §6.2.1.

**2.1.2.** Prove: for `A` simplicial sets with the Kan–Quillen structure and `T` a small set of
monomorphisms, §2.1.1 holds with local objects and local equivalences tested on internal homs. (HTT,
Prop. A.3.7.3, for `A` simplicial sets.)

*Needs:* §2.1.1; Part KanQuillen §1.2.1, §1.2.2; Part MonoidalModelCategories §5.1.1.

**2.1.3.** Define: a model structure `A'` on the category underlying a model category `A` is a *localization*
of `A` when it has the same cofibrations and its weak equivalences contain those of `A`. Prove: the identity
functor is left Quillen from `A` to `A'`; every fibrant object of `A'` is fibrant in `A`; two localizations of
`A` with the same fibrant objects coincide; and `T⁻¹A` is a localization of `A`. (HTT, §A.3.7.)

*Needs:* §2.1.1; Part ModelCategories §2.1.1, §2.3.2.

### 2.2 Universal property and classification

**2.2.1.** Prove: let `A`, `T` be as in §2.1.1 and `F ⊣ G` a Quillen adjunction from `A` to any model
category `B` with small colimits. Then `F ⊣ G` is a Quillen adjunction from `T⁻¹A` to `B` exactly when the
left derived functor of `F` sends the maps of `T` to isomorphisms. If moreover `B` is a left proper
simplicial model category and the adjunction is simplicial, this holds exactly when `G` sends fibrant
objects of `B` to fibrant objects of `T⁻¹A`. (HTT, Prop. A.3.7.9, for a simplicial adjunction between left
proper combinatorial simplicial model categories; the case of an arbitrary `B` is proved here from its
*Needs:*.)

*Proof route.* If the adjunction is Quillen from `T⁻¹A`, the left derived functor of `F` factors through the
homotopy category of `T⁻¹A`, both being computed by `F` on cofibrant objects, which `A` and `T⁻¹A` share; the
maps of `T` are local equivalences. Conversely, take `T` between cofibrant objects (§1.1.1); by §1.1.5, `G`
sends fibrant objects of `B` to fibrant `T`-local objects, the fibrant objects of `T⁻¹A`. A fibration `p` of
`A` between fibrant objects of `T⁻¹A` is a fibration of `T⁻¹A`: factor `p` in `T⁻¹A` as a trivial
cofibration `j` followed by a fibration `q`; `j` is a local equivalence between local objects, hence a weak
equivalence of `A` (§1.1.1), so `p` has a lift against `j` and is a retract of `q`. Hence `G` preserves
fibrations between fibrant objects, and the adjunction is Quillen by Part ModelCategories §2.1.4. The last
sentence is §1.1.4.

*Needs:* §1.1.1, §1.1.4, §1.1.5, §2.1.1; Part ModelCategories §2.1.3, §2.1.4.

**2.2.2.** Prove: every combinatorial localization `A'` of a left proper combinatorial simplicial model
category `A` is `T⁻¹A` for a small set `T` of cofibrations, and `T⁻¹A = T'⁻¹A` exactly when the `T`-local
and `T'`-local objects of the homotopy category coincide. Hence, for a Quillen adjunction `F ⊣ G` from `A`
to a model category `B` with small colimits, `F ⊣ G` is a Quillen adjunction from `A'` exactly when the left
derived functor of `F` sends the weak equivalences of `A'` to isomorphisms. (HTT, Props A.3.7.4, A.3.7.9.)

*Needs:* §1.1.2, §2.1.1, §2.1.3, §2.2.1.

**2.2.3.** Prove: the homotopy category of `T⁻¹A` is equivalent to the full subcategory of the homotopy
category of `A` on the `T`-local objects, and the derived functor of the identity `A ⥤ T⁻¹A` is left adjoint
to its inclusion. (Proved here from its *Needs:*.)

*Proof route.* The right derived functor of the identity `T⁻¹A ⥤ A` sends an object to a fibrant replacement
in `T⁻¹A`, which is local; it is fully faithful because for cofibrant `Y` and fibrant local `Z` the maps
`Y ⟶ Z` in either homotopy category are the components of `Map(Y, Z)`; its essential image is the local
objects, which are closed under weak equivalence (§1.1.1).

*Needs:* §1.1.1, §2.1.1; Part ModelCategories §2.1.3; Part MonoidalModelCategories §5.1.2.

**Checks.**

- Localizing simplicial sets at the monomorphism `∂Δ[n + 2] ⊆ Δ[n + 2]`: the fibrant local objects are the
  Kan complexes whose homotopy groups vanish above degree `n`, and on Kan complexes the localization functor
  is the Postnikov section of Part KanQuillen §5.1.2 up to weak equivalence. Off Kan complexes the two differ:
  for `n = 0` the Postnikov section of `∂Δ[2]` is `∂Δ[2]`, its simplices being determined by their
  vertices, while its localization is contractible.
- For `T` empty, `T⁻¹A` is `A`.

### Dependencies

Layer 1; Parts ModelCategories, WeakFactorizationSystems, AccessibleLimits, KanQuillen,
MonoidalModelCategories.

## Layer 3: Presentations

### 3.1 Cosimplicial resolutions

**3.1.1.** Define, for a model category `M` with small limits, colimits and functorial factorizations and a
functor `γ : C ⥤ M` from a small category, a *cosimplicial resolution* of `γ`: a functor `Γ : C ⥤ (Δ ⥤ M)`
with a natural weak equivalence from `Γ(c)` to the constant cosimplicial object at `γ(c)`, each `Γ(c)` being
Reedy cofibrant. Prove: one exists, and any two are connected by a zigzag of natural levelwise weak
equivalences between cosimplicial resolutions of `γ`. (Dugger, *Universal homotopy theories*, Def. 3.2;
the proof of Prop. 2.3 for existence and connectedness.)

*Needs:* Part ReedyCategories §4.1.3.

**3.1.2.** Prove: for a simplicial model category `M` and `γ` with cofibrant values, `c ↦ (n ↦ Δ[n] ⊙ γ(c))`
is a cosimplicial resolution of `γ`. (Dugger, *Universal homotopy theories*, the paragraph on `X ⊗ Δ*`
before Def. 3.1 and the remark after Def. 3.2.)

*Needs:* §3.1.1; Part MonoidalModelCategories §3.1.1, §5.2.1.

### 3.2 Universality of simplicial presheaves

**3.2.1.** Define `U C`, the category of simplicial presheaves on a small category `C` with the projective
model structure: weak equivalences the levelwise weak homotopy equivalences, cofibrations the maps with the
left lifting property against the levelwise trivial Kan fibrations. Prove: it is a left proper combinatorial
simplicial model category, and the representable presheaves, regarded as discrete, are cofibrant. (Dugger,
*Universal homotopy theories*, §2.)

*Needs:* Part ModelCategories §6.1.2, §6.1.3, §6.1.4; Part EnrichedHomotopyTheory §5.1.1; Part
MonoidalModelCategories §5.1.1; Part KanQuillen §1.2.2.

**3.2.2.** Prove: for a cosimplicial resolution `Γ` of `γ : C ⥤ M`, the functor `U C ⥤ M` sending `X` to the
coend over `C × Δ` of `X(c)_n · Γ(c)(n)` is left Quillen, and its composite with the Yoneda embedding is
`Γ(−)(0)`, with the natural weak equivalence `Γ(−)(0) ⟶ γ` of the resolution. Any two left Quillen functors
`U C ⥤ M` equipped with natural weak equivalences from their composites with the Yoneda embedding to `γ`
are connected by a zigzag of natural transformations that are weak equivalences at cofibrant objects.
(Dugger, *Universal homotopy theories*, Prop. 3.4 and §9.5 for the coend formula, Prop. 2.3 for
uniqueness; Dugger, *Combinatorial model categories have presentations*, proof of Cor. 4.3(ii), for the
weak equivalences at cofibrant objects.)

*Proof route.* Dugger's: the right adjoint sends `W` to the simplicial presheaf `c ↦ (n ↦ M(Γ(c)(n), W))`
(Dugger, *Universal homotopy theories*, (9.5.1)). It preserves trivial fibrations because each `Γ(c)` is
Reedy cofibrant, so that the copower against it sends monomorphisms of simplicial sets to cofibrations
(Part ReedyCategories §4.2.1 (i)); it preserves fibrations because each `Γ(c)` is moreover homotopically
constant, so that `M(Γ(c), −)` sends fibrations to Kan fibrations (Dugger, *Universal homotopy theories*,
§9.5, proof of Prop. 3.4, citing Hovey). For uniqueness, a left Quillen functor `L'` as in the statement is
the functor of the cosimplicial resolution `c ↦ (n ↦ L'(y c ⊗ Δ[n]))` of `γ` (Dugger, *Universal homotopy
theories*, Prop. 3.4); two cosimplicial resolutions of `γ` are connected by a zigzag of maps of
resolutions (§3.1.1), and a map of resolutions induces a natural transformation that is a weak equivalence
at cofibrant objects (Dugger, *Combinatorial model categories have presentations*, proof of
Cor. 4.3(ii)).

*Needs:* §3.1.1, §3.2.1; Part ReedyCategories §4.2.1 (i); Part ModelCategories §1.1.1, §3.2.6, §3.3.5.

**Checks.**

- Uniqueness holds only at cofibrant objects. For `C` the one-object category of `G = ℤ/2`, `M` simplicial
  sets and `γ` the point, `Γ(n) = Δ[n]` with trivial action gives `X ↦ X/G`; `Γ''(n)`, the quotient of
  `Δ[n] × EG` collapsing `{v} × EG` to a point for each vertex `v`, is another cosimplicial resolution, and
  on `Δ[1]` with trivial action, which is not cofibrant, the two functors give `Δ[1]` and the unreduced
  suspension of `BG`, whose `H₂` is `ℤ/2`.

### 3.3 Dugger's theorem

**3.3.1.** Prove: for a combinatorial model category `M` there are arbitrarily large regular cardinals `λ`
such that `λ`-filtered colimits of weak equivalences are weak equivalences, so that `λ`-filtered colimit
cocones exhibit homotopy colimits; for `C` a small full subcategory of cofibrant `λ`-presentable objects
containing a representative of each of their isomorphism classes and every object `X` of `M`, the
tautological cocone on `C ↓ X ⥤ C ⥤ M` with point `X` exhibits `X` as a homotopy colimit (Part
ModelCategories §3.1.1), that is, the canonical map `hocolim (C ↓ X) ⟶ X` is a weak equivalence; and the
functorial factorizations of Part ModelCategories §4.1.2 send maps between `λ`-presentable objects to maps
through `λ`-presentable objects. (Dugger, *Combinatorial model categories have presentations*, Props 2.3,
7.3 for the first clause, Prop. 4.7(ii) for the second, Prop. 2.3(iii), Prop. 7.2 for the third.)

*Needs:* Part ModelCategories §3.1.1, §3.1.4, §4.1.2, §4.1.3, §6.2.2.

**3.3.2.** Prove: let `M` be a combinatorial model category and `λ` a cardinal as in §3.3.1, in one of two
situations:
- (simplicial case) `M` is a simplicial model category, `C` is as in §3.3.1, `γ` is the inclusion and `Γ`
  the cosimplicial resolution of §3.1.2;
- (general case) `C` is a small full subcategory of the Reedy cofibrant cosimplicial objects `A` of `M`
  whose coface and codegeneracy maps are weak equivalences and whose levels `A(n)` are `λ`-presentable,
  containing a representative of each of their isomorphism classes; `γ` sends `A` to `A(0)`, and `Γ` is
  the inclusion, a cosimplicial resolution of `γ` through the maps `A(n) ⟶ A(0)`; this case uses the
  third clause of §3.3.1 (Dugger, *Combinatorial model categories have presentations*, §6.2).

Then for `L ⊣ R` the Quillen adjunction of §3.2.2 the derived counit `L(Q(R X)) ⟶ X` is a weak equivalence
for every fibrant `X`, with `Q` a cofibrant replacement in `U C`. (Dugger, *Combinatorial model categories
have presentations*, Cor. 4.4 with Props 4.2, 4.6 for both cases; Props 3.3, 4.7 and §5 for the simplicial
case; §6.2, Lemmas 6.3, 6.4 for the general case.)

*Needs:* §3.1.1, §3.1.2, §3.2.2, §3.3.1; Part ModelCategories §3.1.1, §3.1.4, §4.1.2, §6.2.2.

**3.3.3.** Prove: in either situation of §3.3.2 there is a small set `T` of cofibrations between cofibrant
objects of `U C` such that `L ⊣ R` is a Quillen equivalence between `T⁻¹(U C)` and `M`. Dugger's set of maps
is replaced by such a set with the same local objects as in §1.1.1. (Dugger, *Combinatorial model
categories have presentations*, Def. 3.1, Prop. 3.2, Thm 1.1.)

*Needs:* §1.1.1, §2.1.1, §2.2.1, §3.2.1, §3.3.1, §3.3.2; Part ModelCategories §2.2.1, §4.1.2; Part
AccessibleLimits §7.1.2.

**3.3.4.** Prove: every combinatorial model category is Quillen equivalent to a left proper combinatorial
simplicial model category; if it is itself simplicial the Quillen equivalence of §3.3.3 in the simplicial
case of §3.3.2 is a simplicial Quillen adjunction. (Dugger, *Combinatorial model categories have
presentations*, Cor. 1.2; the proof of HTT, Prop. A.3.7.6.)

*Needs:* §2.1.1, §3.1.2, §3.2.1, §3.3.3; Part MonoidalModelCategories §3.3.1; EnrichedCategories §4.2.2,
§6.2.2.

**Checks.**

- For `M` simplicial sets with the Kan–Quillen structure, `C` the terminal category and `γ` the point, the
  resolution of §3.1.2 is `n ↦ Δ[n]`, `U C` is simplicial sets, and the functor of §3.2.2 is isomorphic to
  the identity.
- In §3.1.1 the degree 0 part `Γ(c)(0)` is cofibrant and weakly equivalent to `γ(c)`, and the coface maps
  `Γ(c)(0) ⟶ Γ(c)(n)` are weak equivalences.
- The second clause of §3.3.1 is about homotopy colimits, not colimits: for `M` the simplicial sets with an
  action of `G = ℤ/2` and the projective structure, the cofibrant objects have free action, a filtered
  colimit of free `G`-sets is free, so the point with trivial action is not a filtered colimit of cofibrant
  objects.

### Dependencies

Layers 1, 2; Parts ModelCategories, AccessibleLimits, ReedyCategories, KanQuillen, MonoidalModelCategories,
EnrichedHomotopyTheory; EnrichedCategories.

## Downstream consumers

None in the ModelCategoryTheory family.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's orthogonality classes `MorphismProperty.isLocal`
and `ObjectProperty.isLocal` for ordinary categories and the reflectivity of small-orthogonality classes in
locally presentable categories (`MorphismProperty.isRightAdjoint_ι_isLocal`). These are the 1-categorical
notions; the notions of this roadmap are homotopical and carry different names.

Not in this roadmap: right Bousfield localization; localization of model categories that are not
simplicial; localization of enriched categories.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory`, `HomotopicalAlgebra.trivialCofibrations`; `SimplicialCategory`;
  `SSet.KanComplex`; `MonoidalClosed.pre`; `Adjunction.homEquiv`.
- `MorphismProperty.IsSmall`, `llp`, `rlp`, `MorphismProperty.functorCategory`,
  `MorphismProperty.inverseImage`; `IsLocallyPresentable`.
- `Limits.coend`.
- `MonoidalCategory.MonoidalLeftAction` with `curriedAction`, `actionLeft`, `actionRight`;
  `Functor.LeftLinear`; `Functor.IsLeftAdjoint`, `Functor.rightAdjoint`, `Adjunction.ofIsLeftAdjoint`,
  `conjugateEquiv`.
- `CategoryTheory/ObjectProperty/Local.lean`: `MorphismProperty.isLocal`;
  `CategoryTheory/Localization/Bousfield.lean`: `ObjectProperty.isLocal`;
  `CategoryTheory/Presentable/OrthogonalReflection.lean`: `MorphismProperty.isRightAdjoint_ι_isLocal`; named
  here only to be distinguished.

### From Tau Ceti

At the pinned revision, under `TauCeti/AlgebraicTopology/SimplicialSet/`:

- `WeakHomotopyEquivalence.lean`: `SSet.IsWeakHomotopyEquivalence` (Conventions), used through Part
  KanQuillen.

### From TauCetiRoadmap.EnrichedCategories

§4.2.1 (tensors and cotensors), §4.2.2 (comparison maps and enriched adjoints), §6.2.2 (free
cocompletion).

### From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits

§6.2.1 (preimages of accessibly embedded subcategories), §7.1.2 (right adjoints between locally presentable
categories are accessible).

### From TauCetiRoadmap.ModelCategoryTheory, Part WeakFactorizationSystems

§2.1.2, §2.1.3 (the small object argument and its accessible functorial factorization).

### From TauCetiRoadmap.ModelCategoryTheory, Part ModelCategories

§1.1.1, §1.1.4 (K. Brown's lemma, weak equivalences detected in the homotopy category), §2.1.1, §2.1.3,
§2.1.4, §2.2.1 (Quillen adjunctions and equivalences), §2.3.2 (uniqueness of a model structure), §2.4.1
(left Quillen bifunctors), §3.1.1, §3.1.4 (homotopy colimits), §3.2.6 (transfinite form of the gluing
lemma), §3.3.1 (properness), §3.3.5 (gluing lemma), §4.1.1–§4.1.3, §4.2.1, §4.2.2 (combinatorial model
categories, Smith's theorem), §6.1.2–§6.1.4, §6.2.2 (projective structures, homotopy colimits).

### From TauCetiRoadmap.ModelCategoryTheory, Part ReedyCategories

§4.1.3 (the Reedy model structure), §4.2.1 (i) (weighted colimits: the copower against a Reedy cofibrant
cosimplicial object).

### From TauCetiRoadmap.ModelCategoryTheory, Part KanQuillen

§1.2.1, §1.2.2 (the Kan–Quillen model structure, combinatorial and left proper), §2.3.2 (its fibrations and
trivial fibrations); §5.1.2 (Postnikov sections) in a Check of Layer 2.

### From TauCetiRoadmap.ModelCategoryTheory, Part MonoidalModelCategories

§3.1.1, §3.1.2 (simplicial model categories), §3.2.1 (derived mapping objects), §3.3.1 (enriched Quillen
adjunctions), §5.1.1, §5.1.2 (simplicial sets, mapping spaces), §5.2.1 (realization of cosimplicial
objects).

### From TauCetiRoadmap.ModelCategoryTheory, Part EnrichedHomotopyTheory

§5.1.1 (projective structures on enriched diagram categories).

## References

- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). §A.3.7: Lemma A.3.7.1,
  Cor. A.3.7.2, Props A.3.7.3, A.3.7.4, A.3.7.9, and the proofs of Lemma A.3.7.1 and of Props A.3.7.3,
  A.3.7.6, A.3.7.9.
- **Dugger I.** Daniel Dugger, *Universal homotopy theories*, Adv. Math. 164 (2001), 144–176,
  [arXiv:math/0007070](https://arxiv.org/abs/math/0007070). §2, Prop. 2.3 and its proof, the paragraph on
  `X ⊗ Δ*` before Def. 3.1, Def. 3.2 and the remark after it, Prop. 3.4, §9.5 with (9.5.1) and the proof of
  Prop. 3.4. Cited by locator. Locators refer to the arXiv version.
- **Dugger II.** Daniel Dugger, *Combinatorial model categories have presentations*, Adv. Math. 164 (2001),
  177–201, [arXiv:math/0007068](https://arxiv.org/abs/math/0007068). Thm 1.1, Cor. 1.2, Prop. 2.3, Def. 3.1,
  Props 3.2, 3.3, 4.2, the proof of Cor. 4.3(ii), Cor. 4.4, Props 4.6, 4.7, §5, §6.2 with Lemmas 6.3, 6.4,
  Props 7.2, 7.3. Cited by locator. Locators refer to the arXiv version.
