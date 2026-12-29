# Roadmap: unstable motivic homotopy theory

**Summary.** This roadmap constructs the unstable motivic homotopy categories `H(S)` and `H•(S)` of
Morel and Voevodsky as homotopy categories of model structures on simplicial presheaves, and proves
their basic theorems. The headline results are: the Nisnevich-local and `𝔸¹`-local projective model
structures on simplicial presheaves and on simplicial radditive presheaves, with their fibrant
objects described by the Brown–Gersten property and `𝔸¹`-invariance (§§1.1, 1.2, 2.1); the homotopy
purity theorem `X/(X − Z) ≅ Th(N_{X,Z})` in `H•(S)` for a closed immersion of smooth `S`-schemes
(§3.2); the comparison of the étale classifying space `B_ét G` with its geometric model `B_gm G`,
with the lens space model of `B_gm μ_ℓ` (§§4.2, 4.3); and, over a perfect field, the
representability of motivic cohomology by motivic Eilenberg–MacLane spaces, the two suspension
isomorphisms and the Thom isomorphism (§§5.2, 5.3, 5.4).

The neighbouring roadmaps are **ModelCategoryTheory** (projective model structures on diagram
categories, Quillen functors, properness, combinatorial model categories, left Bousfield
localization), **GeneralizedCohomology** (the Kan–Quillen model structure on simplicial sets),
**SchemeAndStackFoundations** (the Nisnevich topology, elementary distinguished squares,
cohomological dimension and the Brown–Gersten vanishing theorem), and **MotivesAndAlgebraicCycles**
(finite correspondences, presheaves with transfers, `DM_eff` and motivic cohomology of smooth
schemes).

Layer 0 is homotopical algebra on a small category: the projective model structure on simplicial
presheaves, cofibrant replacement by split objects, radditive presheaves, `Δ̄`-closed classes and
the left Bousfield localizations of these categories. Layer 1 localizes at the Nisnevich topology
and Layer 2 at the affine line; these two layers define `H(S)` and `H•(S)` and give the tools for
computing in them. Layer 3 treats Thom spaces, purity and blow-ups, Layer 4 classifying spaces, and
Layer 5 the motivic cohomology of motivic spaces.

## Conventions

- **Simplicial presheaves.** For a small category `C`, a *simplicial presheaf* on `C` is a functor
  `Cᵒᵖ ⥤ SSet`; the category of these is written `sPSh(C)`. A presheaf of sets is regarded as a
  simplicial presheaf that is discrete in the simplicial direction, and an object `c` of `C` as the
  representable presheaf `h_c`. Simplicial presheaves are the same thing as simplicial objects in
  `Cᵒᵖ ⥤ Type`, and both descriptions are used; the comparison is an isomorphism of categories
  (currying), not a new structure.
- **Size.** Model structures are stated for a small category `C`. The categories of schemes below
  are essentially small (schemes of finite type over a fixed Noetherian base), and every statement
  about them is made for a chosen small category equivalent to them; no statement depends on the
  choice, because an equivalence `C ≃ C′` induces an equivalence `sPSh(C) ≃ sPSh(C′)` preserving the
  three classes of maps.
- **Schemes.** `S` is a Noetherian scheme of finite Krull dimension. `Sm/S` is the category of
  smooth `S`-schemes of finite type. For a field `k`, `Sch/k` is the category of separated
  `k`-schemes of finite type, `Sm/k` its full subcategory of smooth schemes and `Norm/k` its full
  subcategory of normal schemes. An *admissible category of schemes* is one of `Sm/S`, `Sch/k`,
  `Sm/k`, `Norm/k`. Each has finite coproducts (disjoint unions), is closed under étale maps into
  its objects, and has fibre products `U ×_X V` whenever `V → X` is étale; these are the only
  closure properties Layers 1 and 2 use, apart from products with `𝔸¹`, which hold as well.
- **Motivic spaces.** A *motivic space* over `S` is a simplicial presheaf on `Sm/S`; a *pointed*
  motivic space is one with a map from the terminal presheaf. Nothing is assumed to be a sheaf:
  §1.3 shows that sheaves, radditive presheaves and arbitrary presheaves give Quillen equivalent
  model categories, so `H(S)` here is equivalent to the category Morel and Voevodsky construct from
  simplicial sheaves.
- **Model structure vocabulary.** Model categories, weak equivalences, fibrations and cofibrations
  are Mathlib's `HomotopicalAlgebra.ModelCategory`, `weakEquivalences`, `fibrations`,
  `cofibrations`. The *projective* structure on a functor category has objectwise weak equivalences
  and fibrations. A model structure obtained by left Bousfield localization keeps the cofibrations
  and enlarges the weak equivalences; its fibrant objects are called *local*. The words global,
  Nisnevich-local and `𝔸¹`-local name the three successive model structures of Layers 0, 1 and 2.
- **Spheres.** `S¹_s` is the constant simplicial presheaf `Δ[1]/∂Δ[1]`, `S¹_t` is `𝔾_m` pointed
  by `1`, and `T = 𝔸¹/(𝔸¹ − 0)`. Motivic cohomology is bigraded as `H^{p,q}`, with `p` the degree
  and `q` the weight, so that `S¹_s` shifts `(p, q)` by `(1, 0)`, `S¹_t` by `(1, 1)` and `T` by
  `(2, 1)`.
- **Quotients.** For a monomorphism `A → X` of presheaves, `X/A` is the pointed presheaf pushout of
  `∗ ← A → X`; `X/∅ = X_+` is `X` with a disjoint base point.
- **Sources.** Morel and Voevodsky's paper restarts its numbering in each section, so its results
  are cited as, for example, "Morel–Voevodsky §3.2, Theorem 2.23"; they work with simplicial
  sheaves and the injective model structure, and a citation of them for a statement about
  presheaves refers to the corresponding statement for sheaves, to which §1.3 and §2.1 reduce.
  Results of Haesemeyer and Weibel are cited by the numbers of the authors' version of 27 June
  2018; their Chapter 12 treats `Sch/k`, `Sm/k` and `Norm/k` over a field, and a citation of it for
  an admissible category includes `Sm/S`, where the same proof applies because it uses only the
  closure properties listed under **Schemes** and the finite Krull dimension of the objects.
- **Homes.** The model-categorical material of Layer 0 belongs under
  `TauCeti/AlgebraicTopology/ModelCategory/SimplicialPresheaf/`, and Layers 1 to 5 under
  `TauCeti/AlgebraicGeometry/MotivicHomotopy/`.

## Layer 0: Simplicial presheaves

Throughout this layer `C` is a small category; from §0.3 on it has finite coproducts.

### 0.1 The projective model structure

A map `f : X → Y` in `sPSh(C)` is a *global weak equivalence* if `f(c) : X(c) → Y(c)` is a weak
homotopy equivalence of simplicial sets for every `c`, a *projective fibration* if every `f(c)` is a
Kan fibration, and a *projective cofibration* if it has the left lifting property against the maps
that are both.

Targets.

1. *Existence.* These classes are a model structure on `sPSh(C)`, the projective model structure.
   It is the projective structure of ModelCategoryTheory on functors from `Cᵒᵖ` to the Kan–Quillen
   model category, so this target is an instance of that theorem and adds no construction.
2. *Tensor and mapping space.* The mapping space `Map(X, Y)`, with
   `Map(X, Y)_n = Hom(X ⊠ Δ[n], Y)`, is Mathlib's
   `CategoryTheory.Enriched.FunctorCategory.enrichedHom SSet X Y`, the end over `c` of the internal
   homs `Hom(X(c), Y(c))`; it is also the hom object of Mathlib's simplicial category structure on
   simplicial objects of `Cᵒᵖ ⥤ Type`. For a simplicial presheaf `X` and a simplicial set `K`,
   define `X ⊠ K` by `(X ⊠ K)(c) = X(c) × K` and the cotensor `Y^K` with `Y^K(c) = Hom(K, Y(c))`
   (internal hom of simplicial sets). Prove the two-variable adjunction
   `Hom(X ⊠ K, Y) ≅ Hom(K, Map(X, Y)) ≅ Hom(X, Y^K)` and the enriched Yoneda isomorphism
   `Map(h_c, Y) ≅ Y(c)`, natural in `c` and `Y`.
3. *Generators.* The sets
   `I_C = {h_c ⊠ ∂Δ[n] → h_c ⊠ Δ[n]}` and `J_C = {h_c ⊠ Λ[n, k] → h_c ⊠ Δ[n]}`, over all objects `c`
   and all `n` and horns, generate the cofibrations and the trivial cofibrations: a map is a trivial
   projective fibration if and only if it has the right lifting property against `I_C`, and a
   projective fibration if and only if it has it against `J_C`. This is immediate from target 2 and
   the corresponding statement for simplicial sets. The sources and targets of these maps are
   finitely presentable objects, so the model structure is combinatorial.
4. *Simplicial model structure.* For a projective cofibration `i : A → B` and a cofibration
   `j : K → L` of simplicial sets, the pushout-product
   `A ⊠ L ⊔_{A ⊠ K} B ⊠ K → B ⊠ L` is a projective cofibration, and is a global weak equivalence if
   `i` or `j` is a weak equivalence. Equivalently `Map(B, X) → Map(A, X) ×_{Map(A, Y)} Map(B, Y)`
   is a Kan fibration for a projective fibration `X → Y`, trivial if `i` or `X → Y` is trivial.
5. *Properness.* The projective model structure is left and right proper.
6. *Shape of cofibrations.* Every projective cofibration is a monomorphism, and is objectwise a
   cofibration of simplicial sets. Representable presheaves and arbitrary coproducts of
   representables are projectively cofibrant.
7. *Functoriality.* A functor `f : C → C′` of small categories gives the adjunction `f^* ⊣ f_*`
   between `sPSh(C)` and `sPSh(C′)`, where `f_*` is precomposition with `f` and `f^*` is left Kan
   extension, so `f^*(h_c) = h_{f(c)}`. It is a Quillen adjunction; `f_*` preserves all global weak
   equivalences, so it is its own right derived functor. If `f` is fully faithful then `f^*` is
   fully faithful, and so is its left derived functor `Ho(sPSh(C)) → Ho(sPSh(C′))`, with right
   adjoint `f_*` (Haesemeyer–Weibel, Lemma 12.3).
8. *Pointed version.* The category `sPSh•(C)` of pointed simplicial presheaves has the model
   structure in which a map is a weak equivalence, fibration or cofibration when its underlying map
   is. It is proper, simplicial with tensor `X ∧ K_+`, and generated by `(I_C)_+` and `(J_C)_+`.
   Adding a disjoint base point is left Quillen and left adjoint to forgetting the base point.
9. *Homotopy pullbacks.* A commutative square of simplicial presheaves is a *global homotopy
   pullback* if it is one objectwise. For a projectively fibrant `F` and a pushout square
   `A → B`, `A → A′`, `B → B′`, `A′ → B′` in which `A → B` is a projective cofibration between
   projectively cofibrant objects, the square of mapping spaces `Map(−, F)` is a homotopy pullback
   of simplicial sets: it is a pullback and `Map(B, F) → Map(A, F)` is a Kan fibration. Its
   corners are Kan complexes when `A′` is also projectively cofibrant.

*Needs:* ModelCategories §6.1, ModelCategories §6.2, ModelCategories §3.2, ModelCategories §3.3,
ModelCategories §4.1; GeneralizedCohomology §2.1, GeneralizedCohomology §2.12; Mathlib
`HomotopicalAlgebra.ModelCategory`, `HomotopicalAlgebra.weakEquivalences`,
`CategoryTheory.MorphismProperty.functorCategory`, `SSet.modelCategoryQuillen.I`,
`SSet.modelCategoryQuillen.J`, `CategoryTheory.Functor.lan`,
`CategoryTheory.Enriched.FunctorCategory.enrichedHom`; Tau Ceti
`SSet.modelCategoryQuillen.weakEquivalence_iff`.

**Checks.**

- For `C` the terminal category the structure is the Kan–Quillen structure, and `I_C`, `J_C` are the
  boundary inclusions and horn inclusions.
- For `C` the one-object category of a group `G`, `sPSh(C)` is the category of simplicial sets with
  a right `G`-action, the projective fibrations and weak equivalences are those of the underlying
  simplicial sets, and a `G`-simplicial set is cofibrant exactly when `G` acts freely on its
  simplices. For `G ≠ 1` the terminal object is therefore not cofibrant, so `∅ → pt` is a
  monomorphism that is not a projective cofibration: the converse of target 6 fails.
- For the same `C`, `Map(h, h)` for the unique representable `h` is the discrete simplicial set
  `G`, in agreement with `Map(h_c, Y) ≅ Y(c)`.
- For the inclusion `f : {0} → {0 → 1}` of the source object, `f^*` sends a simplicial set `K` to
  the presheaf with value `K` at `0` and the empty simplicial set at `1`, and `f_*` evaluates at
  `0`; the unit `K → f_* f^* K` is an isomorphism, as full faithfulness requires.

### 0.2 Split simplicial presheaves and cofibrant replacement

Let `C^∐` be the full subcategory of `Cᵒᵖ ⥤ Type` on coproducts of representables. A simplicial
object `X` of `C^∐` is *split* if it has a splitting in the sense of Mathlib's
`SimplicialObject.Splitting` whose non-degenerate parts `N_n` are again in `C^∐`: the maps
`∐_{[n] ↠ [m]} N_m → X_n` are isomorphisms.

Targets.

1. Every split simplicial object of `C^∐` is projectively cofibrant (Haesemeyer–Weibel, Theorem
   12.5). The proof builds lifts against a trivial projective fibration one skeleton at a time,
   using that a map out of `N_{n+1}` is a family of simplices of the target.
2. For a simplicial set `K` and `c` in `C`, `h_c ⊠ K` is split, with `N_n` the coproduct of copies
   of `h_c` over the non-degenerate `n`-simplices of `K`; more generally `X ⊠ K` is split for split
   `X`. Hence these objects are projectively cofibrant.
3. *The resolution `L_*`.* Let `ι : C^δ → C` be the inclusion of the discrete category on the
   objects of `C`. Restriction along `ι` followed by left Kan extension along `ι` is a comonad `L`
   on presheaves, with `L(F) = ∐_{c} ∐_{F(c)} h_c`. For a presheaf `F`, `L_* F` is the associated
   simplicial resolution, with
   `L_n F = ∐_{c_0 → ⋯ → c_n} ∐_{F(c_n)} h_{c_0}`, the first coproduct over the `n`-simplices of the
   nerve of `C`. For a simplicial presheaf `F`, `L_* F` is the diagonal of the bisimplicial
   presheaf `(m, n) ↦ L_m(F_n)`. In both cases `L_* F` is a split simplicial object of `C^∐`
   (Haesemeyer–Weibel, Construction 12.7).
4. The augmentation `L_* F → F` is a global weak equivalence for every simplicial presheaf `F`, so
   `L_*` is a functorial projectively cofibrant replacement. The proof for a presheaf of sets is the
   extra degeneracy of a comonadic resolution after restriction along `ι`, and restriction along
   `ι` detects global weak equivalences; the simplicial case follows because the diagonal of a
   map of bisimplicial sets that is a weak equivalence in each row is a weak equivalence
   (KanQuillen §1.4.3).
5. `L_n` commutes with coproducts and with filtered colimits, both being computed objectwise in
   presheaves. For a monomorphism `F_1 → F_2` of pointed presheaves with quotient `F_3`, the map
   `L_* F_1 → L_* F_2` is termwise the inclusion of a summand, and
   `L_* F_2 / L_* F_1 ≅ L_* F_3 / L_* pt` (Haesemeyer–Weibel, Lemmas 12.9 and 12.10, Remark
   12.19.1).
6. Every projective cofibration is a retract of a map `A → B` such that each `A_n → B_n` is the
   inclusion of a summand whose complement is a coproduct of representables (Haesemeyer–Weibel,
   Corollary 12.13).

*Needs:* §0.1; KanQuillen §1.4.3; Mathlib `SimplicialObject.Splitting`,
`CategoryTheory.nerve`, `CategoryTheory.Comonad`.

**Checks.**

- For the terminal presheaf, `(L_* pt)(c)` is the nerve of the category of objects under `c`, which
  has the initial object `id_c` and is contractible, as target 4 requires.
- For `C` the one-object category of a group `G`, `L_* pt` is the simplicial set `EG` with its free
  action: `L_n pt` is `G^{n+1}` as a `G`-set, a coproduct of `|G|^n` copies of the representable.
- A representable `h_c` is split with `N_0 = h_c` and `N_n = ∅` for `n > 0`; the map `L_* h_c → h_c`
  is a simplicial homotopy equivalence, and it is not an isomorphism when some non-identity
  morphism of `C` has target `c`, since `L_0 h_c = ∐_{c_0 → c} h_{c_0}`.

### 0.3 Radditive presheaves

`C` has finite coproducts. A presheaf of sets `F` on `C` is *radditive* if `F(∅)` is a point and
`F(a ⨿ b) → F(a) × F(b)` is a bijection for all `a`, `b`; equivalently `F : Cᵒᵖ ⥤ Type` preserves
finite products, which is Mathlib's `Limits.PreservesFiniteProducts`. The full subcategory is
`rad(C)`. A simplicial presheaf is radditive if each `F_n` is, and `s·rad(C)` is the category of
these.

Targets.

1. Representable presheaves are radditive, the Yoneda embedding `C → rad(C)` preserves finite
   coproducts, and `rad(C)` is closed in presheaves under limits, filtered colimits and reflexive
   coequalizers, since each of these commutes with finite products of sets (Haesemeyer–Weibel,
   Examples 12.14.1 and 12.14.4, Lemma 12.16).
2. The inclusion `rad(C) → (Cᵒᵖ ⥤ Type)` has a left adjoint `F ↦ F^rad`, so `rad(C)` is complete
   and cocomplete. The functor `(−)^rad` is the identity on radditive presheaves and sends the
   presheaf coproduct `h_a ⨿ h_b` to `h_{a ⨿ b}` (Haesemeyer–Weibel, Proposition 12.17, Corollary
   12.18).
3. *Connected objects.* Suppose `C_0 ⊂ C` is a full subcategory such that every object of `C` is a
   finite coproduct of objects of `C_0` and, for `c` in `C_0`,
   `Hom(c, a) ⨿ Hom(c, b) → Hom(c, a ⨿ b)` is bijective and `Hom(c, ∅)` is empty. Then restriction
   is an equivalence `rad(C) ≃ (C_0ᵒᵖ ⥤ Type)`. This applies to every admissible category of
   schemes with `C_0` the nonempty connected schemes (Haesemeyer–Weibel, Example 12.14.3).
4. *Additive case.* If `C` is additive, `rad(C)` is the category of additive functors
   `Cᵒᵖ → Ab`. In particular presheaves with transfers are the radditive presheaves on finite
   correspondences (Haesemeyer–Weibel, Lemma 12.21, Example 12.21.1).
5. *Pointed case.* If `C` has a terminal object and `C_+` is the category of pointed objects of the
   form `c ⨿ pt`, with base-point preserving maps, then `rad(C_+)` is equivalent to the category of
   pointed objects of `rad(C)` (Haesemeyer–Weibel, Lemma 12.20).
6. *Ind-objects.* `C^ind ⊂ rad(C)` is the full subcategory of filtered colimits of representables.
   The functor `L^res(F) = (L_* F)^rad` takes values in simplicial objects of `C^ind`, with
   `L^res_n F = ∐_{c_0 → ⋯ → c_n} ∐_{F(c_n)} h_{c_0}` where the coproducts are now taken in
   `rad(C)`, and it commutes with filtered colimits (Haesemeyer–Weibel, Definition 12.15,
   Construction 12.19).
7. *Model structure.* The classes of maps in `s·rad(C)` that are global weak equivalences and
   projective fibrations of underlying simplicial presheaves, with cofibrations defined by lifting,
   are a model structure, generated by `I_C^rad = {h_c ⊗ ∂Δ[n] → h_c ⊗ Δ[n]}` and `J_C^rad`
   (Haesemeyer–Weibel, Lemma 12.24). It is simplicial, with tensor `X ⊗ K = (X ⊠ K)^rad`; right
   proper, because limits, fibrations and weak equivalences are objectwise; and combinatorial,
   because `rad(C)` is locally finitely presentable, being a reflective subcategory of presheaves
   closed under filtered colimits (targets 1 and 2), and the representables are finitely
   presentable in it. The adjunction `(−)^rad ⊣ incl` is a Quillen adjunction from the projective
   structure of §0.1, and `L^res(F) → F` is a functorial cofibrant replacement in `s·rad(C)`
   (Haesemeyer–Weibel, Lemma 12.25). The existence proof is Quillen's theorem on simplicial
   objects in a category with a set of small projective generators, here the representables, for
   which `Hom(h_c, X) = X(c)` (Quillen, Homotopical Algebra, Chapter II §4); the model structure
   is equally the one induced along the adjunction from §0.1.
8. *Left properness.* Under the hypothesis of target 3 the equivalence `s·rad(C) ≃ sPSh(C_0)`
   identifies the model structure of target 7 with the projective structure of §0.1, so it is left
   proper (Haesemeyer–Weibel, Remark 12.24.2). If `C` is additive it is left proper: the
   cofibrations are the monomorphisms with termwise projective cokernel, and the pushout of a weak
   equivalence along such a map is one by the five lemma on homotopy groups (for presheaves with
   transfers, Haesemeyer–Weibel, Example 12.24.1). No left properness is claimed for a general
   `C`.
9. *Functoriality.* If `f : C → C′` preserves finite coproducts, then `f_*` preserves radditive
   presheaves and has the left adjoint `f^rad = (f^* −)^rad`, which agrees with `f^*` on
   representables and commutes with coproducts, filtered colimits and reflexive coequalizers;
   `f^rad ⊣ f_*` is a Quillen adjunction (Haesemeyer–Weibel, Lemmas 12.22 and 12.27).

*Needs:* §§0.1, 0.2; ModelCategories §5.1, ModelCategories §2.1; Mathlib
`CategoryTheory.Limits.PreservesFiniteProducts`, `CategoryTheory.Reflective`,
`CategoryTheory.IsFiltered`.

**Checks.**

- For `C` the category of finite sets, `rad(C)` is equivalent to the category of sets by evaluation
  at a one-point set, and `C_0` consists of the one-point sets (Haesemeyer–Weibel, Example
  12.14.2).
- The presheaf coproduct `h_a ⨿ h_b` is not radditive when `C` has an object `c` admitting maps to
  both `a` and `b`: its value at `c ⨿ c` has `2·|Hom(c, a)|·|Hom(c, b)|` fewer elements than the
  square of its value at `c`, the missing pairs being those with one component in each summand.
  Its reflection `h_{a ⨿ b}` contains them.
- The constant presheaf with value a two-point set is not radditive, since its value at `∅` is not
  a point; a radditive presheaf on schemes has `F(X ⨿ Y) = F(X) × F(Y)` and `F(∅) = pt`, which is
  the sheaf condition for the covering of `X ⨿ Y` by `X` and `Y` and for the empty covering of `∅`.

### 0.4 Δ̄-closed classes

Let `E` be a category with small colimits. A class `𝓔` of morphisms of simplicial objects of `E` is
*`Δ̄`-closed* if

1. it contains the simplicial homotopy equivalences;
2. it has the two-out-of-three property;
3. for a map `f : A → B` of bisimplicial objects of `E` whose rows `f_{•, j}` all lie in `𝓔`, the
   diagonal of `f` lies in `𝓔`;
4. it is closed under finite coproducts and under filtered colimits.

An intersection of `Δ̄`-closed classes is `Δ̄`-closed, so every class of morphisms has a
`Δ̄`-closure (Haesemeyer–Weibel, Definition 12.29 and Remark 12.29.1). A class is *weakly `Δ̄`-closed* if it satisfies
conditions 1, 2 and 3 and is closed under filtered colimits; this is the notion that Voevodsky calls
`Δ̄`-closed (Simplicial radditive functors, Definitions 2.2 and 2.18). Closure under finite
coproducts is the one condition that does not pass to preimages under a functor that fails to
preserve finite coproducts, and targets 2 and 6 separate the two notions for that reason.

Targets.

1. The weak homotopy equivalences of simplicial sets are the smallest `Δ̄`-closed class of maps of
   simplicial sets (Haesemeyer–Weibel, Example 12.29.2). That they satisfy condition 3 is the
   diagonal lemma of KanQuillen §1.4.3.
2. *Preimages.* Let `Φ : E → E′` be a functor commuting with filtered colimits, applied termwise to
   simplicial objects. If `𝓔′` is weakly `Δ̄`-closed for `E′`, then the class of `f` with `Φ(f)` in
   `𝓔′` is weakly `Δ̄`-closed, because `Φ` preserves simplicial homotopies, diagonals of
   bisimplicial objects and filtered colimits. If `Φ` also preserves finite coproducts and `𝓔′` is
   `Δ̄`-closed, the preimage is `Δ̄`-closed. (Haesemeyer–Weibel, Theorem 12.30, states the second
   conclusion for every `Φ` commuting with filtered colimits; its proof gives the first. The
   symmetric power functors of MotivicSteenrodOperations §5.3 do not preserve finite coproducts,
   and that section uses the first conclusion together with target 6.)
3. The global weak equivalences between simplicial objects of `C^ind` are the smallest `Δ̄`-closed
   class of morphisms of simplicial objects of `C^ind` (Haesemeyer–Weibel, Theorem 12.31). In
   particular the maps of `J_C^rad` lie in every `Δ̄`-closed class.
4. If `f : C → C′` preserves finite coproducts, then `f^rad` maps simplicial objects of `C^ind` to
   simplicial objects of `C′^ind` and preserves global weak equivalences between them
   (Haesemeyer–Weibel, Corollary 12.33). More generally, every functor `Φ : C^ind → C′^ind` that
   commutes with filtered colimits preserves global weak equivalences between simplicial objects,
   with no hypothesis on coproducts: the class of `f` with `Φ(f)` a global weak equivalence is
   weakly `Δ̄`-closed by target 2, and target 6 with `𝓢` empty applies.
5. *Homotopy pushouts.* For a diagram `B ← A → A′` of simplicial objects of `C^ind` in which
   `A → B` is termwise the inclusion of a summand, the pushout is a homotopy pushout, and the class
   of global weak equivalences is closed under pushout along such maps (Haesemeyer–Weibel, Lemma
   12.35, Proposition 12.36 and Corollary 12.37).
6. *Weakly `Δ̄`-closed classes.* Let `𝓢` be a class of morphisms of simplicial objects of `C^ind`
   and `𝓔` a weakly `Δ̄`-closed class of such morphisms. If `f ⨿ id_{h_c}` lies in `𝓔` for every
   `f` in `𝓢` and every object `c` of `C`, then `𝓔` contains the `Δ̄`-closure of `𝓢`. For `𝓢`
   empty: every weakly `Δ̄`-closed class of morphisms of simplicial objects of `C^ind` contains the
   global weak equivalences between them (Voevodsky, Simplicial radditive functors, Proposition
   2.21 for the first statement and Theorem 3.21 for the second; compare target 3). Proof: let `𝓔₀` be the smallest weakly `Δ̄`-closed class containing
   the maps `f ⨿ id_{h_c}`; it suffices to show that `𝓔₀` is closed under finite coproducts, for
   then it is `Δ̄`-closed and contains `𝓢` (take `c = ∅`). Since
   `f ⨿ g = (id ⨿ g) ∘ (f ⨿ id)`, it suffices that `f ⨿ id_X ∈ 𝓔₀` for `f ∈ 𝓔₀` and every
   simplicial object `X` of `C^ind`. This map is the diagonal of the bisimplicial map whose rows
   are `f ⨿ id_{X_i}`, each `X_i` is a filtered colimit of representables, and `− ⨿ Y` commutes
   with filtered colimits, so it suffices that `f ⨿ id_{h_c} ∈ 𝓔₀` for `c` in `C`. By target 2
   the class of `f` with `f ⨿ id_{h_c} ∈ 𝓔₀` is weakly `Δ̄`-closed, and it contains the generators
   of `𝓔₀` because `h_{c′} ⨿ h_c = h_{c′ ⨿ c}` in `rad(C)`.

*Needs:* §§0.2, 0.3; KanQuillen §1.4.3; Mathlib `CategoryTheory.SimplicialObject`,
`CategoryTheory.IsFiltered`.

**Checks.**

- The class of isomorphisms satisfies conditions 2, 3 and 4 and fails condition 1: for simplicial
  sets, `Δ[1] → Δ[0]` is a simplicial homotopy equivalence that is not an isomorphism.
- The class of all morphisms is `Δ̄`-closed, so `Δ̄`-closures exist.
- For `C` the category of finite sets, where simplicial objects of `C^ind` are simplicial sets, let
  `Φ(K) = K × K`. It commutes with filtered colimits and not with finite coproducts:
  `Φ(K ⨿ L) = Φ(K) ⨿ (K × L) ⨿ (L × K) ⨿ Φ(L)`. The preimage of the weak equivalences under `Φ`
  is weakly `Δ̄`-closed by target 2, and target 6 with `𝓢` empty shows that it contains all weak
  equivalences, as it must.
- Target 1 uses condition 4 for a sequential colimit: the fibrant replacement `K → K^{(∞)}` built
  by attaching horns is a sequential colimit of pushouts of coproducts of the simplicial homotopy
  equivalences `Λ[n, k] → Δ[n]`, and a weak equivalence of Kan complexes is a simplicial homotopy
  equivalence.

### 0.5 Left Bousfield localization

Let `M` be one of the simplicial model categories `sPSh(C)`, `sPSh•(C)`, `s·rad(C)` and let `Σ` be a
set of maps of `M`. An object `Z` is *`Σ`-local* if it is fibrant and
`Map(B′, Z) → Map(A′, Z)` is a weak equivalence for every `A → B` in `Σ`, where `A′ → B′` is a
cofibrant replacement of the map. A map `f : X → Y` is a *`Σ`-local equivalence* if
`Map(Y′, Z) → Map(X′, Z)` is a weak equivalence for every `Σ`-local `Z` and a cofibrant replacement
`X′ → Y′` of `f`. These are the fibrant local objects and the local equivalences of
BousfieldLocalization §1.1.1 in `M`. This section applies the left Bousfield localization of
BousfieldLocalization §2.1.1 to the three categories `M`, whose hypotheses are verified in Layer 0,
and adds targets 5 and 6, which are special to them.

Targets.

1. *Existence.* If `M` is left proper, there is a model structure `L_Σ M` on the category `M` whose
   cofibrations are those of `M`, whose weak equivalences are the `Σ`-local equivalences and whose
   fibrant objects are the `Σ`-local objects. It is left proper, simplicial and combinatorial, and
   the identity `M → L_Σ M` is left Quillen. This is BousfieldLocalization §§2.1.1 and 2.1.3 for
   a set of cofibrations between cofibrant objects with the same local objects and local
   equivalences as `Σ` (BousfieldLocalization §1.1.1), so this target is an instance of that
   theorem and adds no construction: `M` is combinatorial and simplicial by §0.1 targets 3, 4 and 8
   and §0.3 target 7, and left proper for `sPSh(C)` and `sPSh•(C)` always (§0.1 targets 5 and 8)
   and for `s·rad(C)` in the two cases of §0.3 target 8. (Barwick, On (enriched) left Bousfield
   localizations of model categories, arXiv:0708.2067v2, Theorem 2.11, for left proper
   combinatorial model categories; Lurie, Higher Topos Theory, §A.3.7, for the simplicial case.
   Haesemeyer–Weibel, Theorem 12.39, quote Hirschhorn's theorem, which is stated for left proper
   cellular model categories.)
2. *Universal property.* A Quillen adjunction `F ⊣ G` from `M` to a model category `N` with small
   colimits is a Quillen adjunction from `L_Σ M` if and only if the left derived functor of `F`
   inverts the maps of `Σ` (BousfieldLocalization §2.2.1). In particular a Quillen adjunction
   `F ⊣ G` between `M` and `M′` with `F(Σ) ⊂ Σ′` up to cofibrant replacement is a Quillen
   adjunction `L_Σ M ⇄ L_{Σ′} M′`, by the first statement applied to the composite of `F` with the
   left Quillen identity `M′ → L_{Σ′} M′`.
3. *Horns.* Assume the maps `A → B` of `Σ` are cofibrations between cofibrant objects. Let `Λ(Σ)`
   be the set of pushout-products
   `A ⊗ Δ[n] ⊔_{A ⊗ ∂Δ[n]} B ⊗ ∂Δ[n] → B ⊗ Δ[n]`, where `⊗` is the simplicial tensor of `M`, equal
   to `⊠` for presheaves and to `(− ⊠ −)^rad` for radditive presheaves. An object is `Σ`-local if
   and only if it has the right lifting property against `J ∪ Λ(Σ)`, where `J` generates the
   trivial cofibrations of `M` (BousfieldLocalization §1.1.3 for `Λ(Σ)`), and every object `X` has
   a functorial `Σ`-local replacement `X → L_Σ X` that is a relative `J ∪ Λ(Σ)`-cell complex, by
   the small object argument (WeakFactorizationSystems §2.1.1 and Mathlib's
   `CategoryTheory.SmallObject.relativeCellComplexιObj`) (Haesemeyer–Weibel, Theorem 12.41,
   stated for left proper cellular `M`, and Remark 12.41.1; the proof uses only that the maps of
   `Σ` are cofibrations between cofibrant objects of a simplicial model category).
4. *Local equivalences between local objects.* A `Σ`-local equivalence between `Σ`-local objects is
   a weak equivalence of `M` (BousfieldLocalization §1.1.1). When `M` is left proper and `Σ` is as
   in target 3, `f` is a `Σ`-local equivalence if and only if `L_Σ f` is a weak equivalence of `M`:
   the maps of `J ∪ Λ(Σ)` are cofibrations and `Σ`-local equivalences
   (BousfieldLocalization §1.1.2), so `X → L_Σ X` is a trivial cofibration of `L_Σ M`, and
   two-out-of-three applies.
5. *Fibrations.* A map between `Σ`-local objects is a fibration of `L_Σ M` if and only if it is a
   fibration of `M`.
6. *`Δ̄`-closure.* In `s·rad(C)`, when the localization exists, the `Σ`-local equivalences between
   simplicial objects of `C^ind` form a `Δ̄`-closed class, provided the domains and codomains of
   the maps of `Σ` are simplicial objects of `C^ind` (Haesemeyer–Weibel, Theorem 12.47). Simplicial
   homotopy equivalences and two-out-of-three are immediate, and finite coproducts follow from
   `Map(X ⨿ Y, Z) = Map(X, Z) × Map(Y, Z)` after cofibrant replacement by `L^res`, which commutes
   with coproducts. For filtered colimits, global weak equivalences are closed under filtered
   colimits, so the diagrams may be replaced by projectively cofibrant ones, and `Map(−, Z)`
   converts the colimit of such a diagram into the limit of a fibrant diagram of simplicial sets.
   For diagonals, apply `L^res` to the columns and then the wrapping functor of Haesemeyer–Weibel,
   Definition 12.46, to the rows; this changes the diagonals by global weak equivalences (§0.4
   target 3) and makes the bisimplicial objects split in the row direction with cofibrant columns.
   The diagonal is then the sequential colimit of the diagonals of the row skeleta, each obtained
   from the previous one by a pushout of cofibrant objects along a cofibration built from the
   non-degenerate part of one column tensored with `∂Δ[n] → Δ[n]`, and induction on the skeleton
   gives the claim.
7. *Homotopy category.* `Ho(L_Σ M)` is the full subcategory of `Ho(M)` on the `Σ`-local objects,
   and the localization functor is left adjoint to the inclusion (BousfieldLocalization §2.2.3);
   this is a Bousfield localization in the sense of Mathlib's `ObjectProperty.isLocal` and
   `MorphismProperty.isLocal`.

*Needs:* §§0.1, 0.3, 0.4; BousfieldLocalization §§1.1.1, 1.1.2, 1.1.3, 2.1.1, 2.1.3,
2.2.1 and 2.2.3; WeakFactorizationSystems §2.1.1; ModelCategories §4.1, ModelCategories §3.3,
ModelCategories §2.1, ModelCategories §2.2; Mathlib
`CategoryTheory.SmallObject.relativeCellComplexιObj`, `CategoryTheory.ObjectProperty.isLocal`,
`CategoryTheory.MorphismProperty.IsStableUnderTransfiniteComposition`.

**Checks.**

- For `Σ` empty, `L_Σ M = M`. For `Σ = {∅ → h_c}` for all `c` in `sPSh(C)`, the local objects are
  the projectively fibrant `Z` with every `Z(c)` contractible, every map is a local equivalence and
  the homotopy category is trivial.
- For `C` the category `{0 → 1}` and `Σ = {h_0 → h_1}`, the local objects are the projectively
  fibrant presheaves for which `Z(1) → Z(0)` is a weak equivalence, and `Ho(L_Σ M)` is equivalent
  to the homotopy category of simplicial sets by evaluation at `1`.
- Target 5 fails for maps between objects that are not local: with the same `Σ`, the projective
  fibration from a fibrant `Z` with `Z(1) = ∅` and `Z(0) = pt` to the terminal presheaf is not a
  local fibration, since `Z` is not local although the terminal presheaf is.

### Examples

For the one-object category of a group `G`, Layer 0 gives the model category of `G`-simplicial
sets with underlying weak equivalences, with `EG` as cofibrant replacement of the point and
`Map(EG, Z)` the homotopy fixed points of a fibrant `Z`. For finite sets, radditive presheaves are
sets.

### Dependencies

ModelCategoryTheory, Part ModelCategories, for diagram model structures, induced structures and
properness, Part BousfieldLocalization for left Bousfield localization, Part
WeakFactorizationSystems for the small object argument and Part KanQuillen for diagonals of
bisimplicial sets; GeneralizedCohomology for the Kan–Quillen structure and its properness;
Mathlib's model category classes, mapping spaces, simplicial objects and splittings. No other
layer.

## Layer 1: The Nisnevich-local theory

Throughout this layer `C` is an admissible category of schemes. An *elementary distinguished
square* `Q` in `C` is a cartesian square with corners `W = U ×_X V`, `V`, `U`, `X` in which
`j : U → X` is an open immersion, `p : V → X` is étale and `p` induces an isomorphism
`p⁻¹(X − U)_red → (X − U)_red`. Haesemeyer and Weibel call these upper distinguished squares.

### 1.1 Local weak equivalences and the Nisnevich-local model structure

For a simplicial presheaf `X` on `C`, `π_0(X)` is the Nisnevich sheaf associated with
`U ↦ π_0(X(U))`, and for `U` in `C`, `x ∈ X_0(U)` and `n ≥ 1`, `π_n(X, x)` is the Nisnevich sheaf
on `C/U` associated with `(V → U) ↦ π_n(|X(V)|, x|_V)`. A map `f : X → Y` is a *Nisnevich-local
weak equivalence* if `π_0(f)` is an isomorphism and `π_n(X, x) → π_n(Y, f(x))` is an isomorphism for
all `U`, `x` and `n ≥ 1`.

For an elementary distinguished square `Q`, let `K_Q` be the homotopy pushout of
`h_U ← h_W → h_V`, namely the pushout of `h_U ← h_W → h_W ⊠ Δ[1] ← h_W → h_V` along the two
endpoints, and `s_Q : K_Q → h_X` the canonical map. Let `Σ_Nis` be the set of all `s_Q` together
with the map `e : ∅ → h_∅` from the empty presheaf to the presheaf represented by the empty scheme.

Targets.

1. *Definition.* The Nisnevich-local model structure `sPSh(C)_Nis` is the left Bousfield
   localization of the projective structure at `Σ_Nis`; likewise `sPSh•(C)_Nis` at `(Σ_Nis)_+`, and
   `s·rad(C)_Nis` at the image of the `s_Q` under `(−)^rad`. In the radditive case `e^rad` is an
   isomorphism, so only the squares are inverted. Each is left proper, simplicial and
   combinatorial. The pointed category `sPSh•(C)` is the category of pointed objects of `sPSh(C)`;
   Haesemeyer and Weibel localize `Δ^op Pshv(C)` and `Δ^op rad(C)` at the maps `K_Q → V` alone
   (Proposition 12.54) and define the pointed structure by localizing at all Nisnevich-local weak
   equivalences (Definition 12.49); the map `e` is added here because the condition at `∅` in
   §1.2 does not follow from the squares, by the first Check of §1.2.
2. *Stalks.* A map `f` is a Nisnevich-local weak equivalence if and only if, for every `X` in `C`
   and every point `x` of `X`, the map of stalks `f(Spec O^h_{X,x})` is a weak equivalence of
   simplicial sets, where the stalk of a presheaf is the filtered colimit over Nisnevich
   neighbourhoods of `x` (Morel–Voevodsky §3.1, Lemma 1.11 and the discussion of points before it).
3. *The squares are local weak equivalences.* An elementary distinguished square is a pushout
   square of Nisnevich sheaves in which `h_W → h_V` is a monomorphism, and `V/W → X/U` is an
   isomorphism of pointed Nisnevich sheaves (Morel–Voevodsky §3.1, Lemma 1.6). Hence `s_Q` is a
   Nisnevich-local weak equivalence, and so is `e`.
4. *Functoriality in the category.* The inclusion `i : Sm/k → Norm/k` gives Quillen adjunctions
   `i^* ⊣ i_*` between the Nisnevich-local structures on simplicial presheaves and on simplicial
   radditive presheaves, and `(−)^rad ⊣ incl` is a Quillen adjunction
   `sPSh(C)_Nis ⇄ s·rad(C)_Nis` (Haesemeyer–Weibel, Theorem 12.56 and the display after Remark
   12.50.2; for radditive presheaves `i^* ⊣ i_*` comes from Lemma 12.27 and §0.5 target 2).

The identification of the weak equivalences of these model structures with the Nisnevich-local
weak equivalences is §1.2 target 6; it uses the Brown–Gersten theorem.

*Needs:* §§0.1, 0.3, 0.4, 0.5; SchemeAndStackFoundations §2.12, SchemeAndStackFoundations §2.13,
SchemeAndStackFoundations §2.14, SchemeAndStackFoundations §0.12; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.nisnevichTopology`,
`TauCeti.AlgebraicGeometry.Scheme.ElementaryDistinguishedSquare`; Mathlib `AlgebraicGeometry.Smooth`,
`AlgebraicGeometry.Etale`, `AlgebraicGeometry.IsOpenImmersion`.

**Checks.**

- A Zariski covering of `X` by two opens `U`, `V` is an elementary distinguished square with
  `W = U ∩ V`; `K_Q → X` is then the usual homotopy pushout presentation of a union.
- For `X = U ⨿ V`, `W` is empty and `K_Q` is the presheaf pushout of `h_U ← h_∅ → h_V` thickened by
  a cylinder on `h_∅`. Inverting `s_Q` alone does not make the presheaf coproduct `h_U ⨿ h_V`
  equivalent to `h_X`; inverting `e` as well does, and this is why `e` belongs to `Σ_Nis`.
- Over a field of characteristic not `2`, let `X = 𝔸¹ − 0`, `U = X − {1}` and let
  `p : V → X` be `t ↦ t²` on `V = 𝔸¹ − {0, −1}`. The fibre of the squaring map over `1` is
  `{1, −1}`, and removing `−1` leaves one point with the same residue field, so this is an
  elementary distinguished square with `W = 𝔸¹ − {0, 1, −1}`. With `V = 𝔸¹ − 0` it is not one.
- A local weak equivalence need not be a global one: the map from the presheaf `h_U ⨿ h_V` to
  `h_{U ⨿ V}` is an isomorphism on stalks and is not surjective on sections over `U ⨿ V` when both
  are non-empty.

### 1.2 The Brown–Gersten property and fibrant objects

A simplicial presheaf `F` on `C` has the *Brown–Gersten property* if `F(∅)` is weakly contractible
and, for every elementary distinguished square, the square of simplicial sets with corners `F(X)`,
`F(U)`, `F(V)`, `F(W)` is a homotopy pullback.

Targets.

1. *Fibrant objects.* A simplicial presheaf is fibrant in `sPSh(C)_Nis` if and only if it is
   projectively fibrant and has the Brown–Gersten property (Haesemeyer–Weibel, Lemma 12.50,
   following Blander, where the condition at `∅` is left implicit; the Brown–Gersten property for
   simplicial presheaves, relative to a class of schemes, is Morel–Voevodsky §3.1, Definition
   1.13). The proof is §0.1 targets 2 and
   9 and §0.5 target 1: `Map(K_Q, F)` is the homotopy pullback of `F(U) → F(W) ← F(V)`,
   `Map(h_X, F) = F(X)`, and `Map(∅, F) → Map(h_∅, F)` is `F(∅) → pt`.
2. *Invariance.* The Brown–Gersten property is invariant under global weak equivalence, and a
   simplicial Nisnevich sheaf whose restriction maps along open immersions are Kan fibrations has it
   (Morel–Voevodsky §3.1, Remarks 1.14 and 1.15).
3. *Brown–Gersten theorem.* A Nisnevich-local weak equivalence between simplicial presheaves with
   the Brown–Gersten property is a global weak equivalence (Morel–Voevodsky §3.1, Lemma 1.18). The
   proof applies the vanishing lemma for Brown–Gersten families of functors on the small Nisnevich
   site of each `X` in `C`, which is an induction on the Krull dimension of `X`
   (Morel–Voevodsky §3.1, Lemma 1.17), to the homotopy groups of the homotopy fibres.
4. *Descent spectral sequence.* For a Nisnevich-local fibrant `F` pointed by `x ∈ F_0(X)` there is
   a convergent spectral sequence
   `E_2^{p,q} = H^p_Nis(X, π_q(F, x)) ⇒ π_{q−p}(F(X), x)`, with `E_2^{p,q} = 0` for `p > dim X`.
   It is the spectral sequence of the tower of fibrations obtained by evaluating at `X` a fibrant
   model of the Postnikov tower of `F`, whose `n`-th fibre over `x` has the one homotopy sheaf
   `π_n(F, x)`, in degree `n`, and has `H^{n−i}_Nis(X, π_n(F, x))` as `π_i` of its sections over
   `X`; the tower converges to `F(X)` because every object of `C` has Nisnevich cohomological
   dimension at most its Krull dimension (Morel–Voevodsky §2.1, Definitions 1.29 and 1.31,
   Propositions 1.26 and 1.36, Theorems 1.34 and 1.37).
   As for every tower of fibrations, `E_2^{p,q}` is defined for `0 ≤ p ≤ q`, the terms with
   `q − p = 0` are pointed sets, those with `q − p = 1` are groups, and `E_2^{1,1}` is the
   non-abelian `H¹` of the sheaf of groups `π_1(F, x)`.
5. *Mayer–Vietoris.* For a Nisnevich-local fibrant pointed `F` and an elementary distinguished
   square there is a long exact sequence
   `⋯ → π_{n+1} F(W) → π_n F(X) → π_n F(U) × π_n F(V) → π_n F(W) → ⋯`, ending with an exact sequence
   of pointed sets at `π_0`. It is the long exact sequence of homotopy groups of the homotopy
   pullback square of target 1.
6. *Identification of the weak equivalences.* The weak equivalences of `sPSh(C)_Nis`,
   `sPSh•(C)_Nis` and `s·rad(C)_Nis` are exactly the Nisnevich-local weak equivalences
   (Haesemeyer–Weibel, Lemma 12.50 and Proposition 12.54, for `Sch/k`, `Sm/k`, `Norm/k`; Blander,
   Local projective model structures on simplicial presheaves, for a general site). The proof has
   two halves. The Nisnevich-local weak equivalences that are projective cofibrations are closed
   under pushout and transfinite composition, because stalks commute with colimits, also in
   `rad(C)` since `(−)^rad` is sheafification for a topology coarser than the Nisnevich topology,
   and the trivial cofibrations of simplicial sets are so closed; the maps of `J ∪ Λ(Σ_Nis)` are among
   them by §1.1 target 3; so by §0.5 target 3 the localization map `X → L_Σ X` is a
   Nisnevich-local weak equivalence, and by §0.5 target 4 a `Σ_Nis`-local equivalence `f` is one
   because `L_Σ f` is a global weak equivalence. Conversely, for a Nisnevich-local weak
   equivalence `f`, the map `L_Σ f` is a Nisnevich-local weak equivalence between objects with
   the Brown–Gersten property (target 1), hence a global weak equivalence by target 3, and `f` is
   a `Σ_Nis`-local equivalence by §0.5 target 4.
7. *`Δ̄`-closure.* The Nisnevich-local weak equivalences between simplicial objects of `C^ind` are
   the smallest `Δ̄`-closed class containing the maps `s_Q^rad` (Haesemeyer–Weibel, Theorem 12.55;
   Voevodsky, Simplicial radditive functors, Theorem 3.51, which states that the local
   equivalences between simplicial objects of `C^ind` for a set `𝓢` are the smallest weakly
   `Δ̄`-closed class containing the maps `f ⨿ id_{h_c}` for `f` in `𝓢` and `c` in `C`). The proof is §0.5 target 6 for one
   inclusion. For the other, let `𝓔` be the `Δ̄`-closure of the `s_Q^rad`. It contains the
   cofibrations `K_Q → cyl(s_Q)` by two-out-of-three, and then the localization maps `X → L X` of
   §0.5 target 3 for this set of cofibrations, with `X` a simplicial object of `C^ind`: each stage
   of the small object argument is a pushout, along a termwise inclusion of a summand, of a
   coproduct of horns, the horns lie in `𝓔`, and `𝓔` is closed under such pushouts and under
   sequential colimits (Haesemeyer–Weibel, Lemma 12.42, Proposition 12.43 and Example 12.44; that `L X` is again a
   simplicial object of `C^ind` is shown in the last paragraph of the proof of Proposition 12.54). For a Nisnevich-local weak equivalence
   `f`, the map `L f` is a global weak equivalence by target 6, so it lies in `𝓔` by §0.4 target
   3, and `f` lies in `𝓔` by two-out-of-three. Consequences:
   - `i^rad` for `i : Sm/k → Norm/k` preserves Nisnevich-local weak equivalences between
     simplicial objects of `(Sm/k)^ind` (Haesemeyer–Weibel, Application 12.55.1).
   - A weakly `Δ̄`-closed class of maps of simplicial objects of `C^ind` that contains the maps
     `s_Q^rad` for all elementary distinguished squares `Q` contains every Nisnevich-local weak
     equivalence between such objects. Proof: for a square `Q` and `c` in `C`, adding `c` as a
     disjoint summand to the four corners gives an elementary distinguished square `Q ⨿ c`, and
     `K_{Q ⨿ c}^rad = K_Q^rad ⨿ (h_c ⊗ Δ[1])`, so `s_{Q ⨿ c}^rad` is the composite of
     `id ⨿ (h_c ⊗ Δ[1] → h_c)`, a simplicial homotopy equivalence, with `s_Q^rad ⨿ id_{h_c}`.
     Hence the class contains every `s_Q^rad ⨿ id_{h_c}`, and §0.4 target 6 applies.

*Needs:* §§0.1, 0.4, 0.5, 1.1; SchemeAndStackFoundations §2.13, SchemeAndStackFoundations §2.14;
GeneralizedCohomology §2.1.

**Checks.**

- A constant simplicial presheaf with value a Kan complex `K` converts every elementary
  distinguished square into a homotopy pullback, all four maps being identities, and is
  projectively fibrant. It is Nisnevich-local only if `K` is contractible, because its value at
  `∅` is `K`: the condition at `∅` is not implied by the condition on squares.
- For a sheaf of abelian groups `A` and `n ≥ 0`, the simplicial presheaf `U ↦ K(Γ(U, I^•), n)` built
  from an injective resolution by Dold–Kan has the Brown–Gersten property, and target 5 is the
  Mayer–Vietoris sequence of Nisnevich cohomology.
- The bound `p ≤ dim X` in target 4 is sharp for `X = ℙ¹` and `F` an Eilenberg–MacLane object
  `K(𝔾_m, n)` with `n ≥ 1`: `E_2^{1,n} = H¹(ℙ¹, 𝔾_m) = ℤ`.

### 1.3 Sheaves, points and the simplicial homotopy category

Targets.

1. *Sheaves.* The category `sShv(C)` of simplicial Nisnevich sheaves has a model structure whose
   weak equivalences are the Nisnevich-local weak equivalences and whose fibrations are the maps
   that are fibrations in `sPSh(C)_Nis`. Sheafification and inclusion are Quillen equivalences
   `sPSh(C)_Nis ⇄ s·rad(C)_Nis ⇄ sShv(C)`, in the pointed and unpointed cases (Haesemeyer–Weibel,
   Theorem 12.56).
2. *Injective structure.* `sShv(C)` also has the model structure of Joyal and Jardine used by Morel
   and Voevodsky, with the monomorphisms as cofibrations and the same weak equivalences
   (Morel–Voevodsky §2.1, Theorem 1.4). The identity is a Quillen equivalence from the structure of
   target 1 to it (Haesemeyer–Weibel, Lemma 12.58).
3. *The simplicial homotopy category.* `H_s(C)` is the homotopy category of `sPSh(C)_Nis` and
   `H_{s,•}(C)` that of `sPSh•(C)_Nis`. By targets 1 and 2 they are equivalent to the homotopy
   categories of simplicial sheaves of Morel–Voevodsky §2.1.
4. *Representability of cohomology.* For a Nisnevich sheaf of abelian groups `A`, `n ≥ 0` and `U`
   in `C`, `Hom_{H_s(C)}(U, K(A, n)) ≅ H^n_Nis(U, A)`, where `K(A, n)` is the Dold–Kan image of
   `A[n]`; more generally for a cochain complex `A^•` of sheaves,
   `Hom_{H_s(C)}(U, Γ(A^•[n])) ≅ ℍ^n_Nis(U, A^•)` with `Γ` the Dold–Kan functor applied to the
   good truncation (Morel–Voevodsky §2.1, Proposition 1.26).
5. *Sheaves with transfers.* For a field `k`, the simplicial presheaves with transfers on `Sm/k`
   carry the model structure of §0.3 targets 7 and 8, its Nisnevich localization exists, and the
   homotopy category of the latter is equivalent, by sheafification and the Dold–Kan
   correspondence, to the full subcategory of the derived category of Nisnevich sheaves with
   transfers on complexes with vanishing cohomology in positive degrees (Haesemeyer–Weibel, Theorem
   12.60).
6. *Cofibre sequences.* In `H_{s,•}(C)` a monomorphism `A → X` of pointed simplicial presheaves
   gives a cofibre sequence `A → X → X/A → S¹_s ∧ A`, and every elementary distinguished square
   gives an isomorphism `V/W ≅ X/U`.

*Needs:* §§0.3, 0.5, 1.1, 1.2; ModelCategories §2.2; SchemeAndStackFoundations §2.14;
MotivesAndAlgebraicCycles §4.2, MotivesAndAlgebraicCycles §4.3; Mathlib
`CategoryTheory.Sheaf`, `CategoryTheory.presheafToSheaf`,
`CategoryTheory.Abelian.DoldKan.equivalence`.

**Checks.**

- `Hom_{H_s}(U, K(A, 0)) = A(U)` for a sheaf `A`, while for the presheaf `A_0` of constant functions
  with values in an abelian group the same formula gives the locally constant functions, since
  `K(A_0, 0)` is not local.
- `Hom_{H_s(Sm/S)}(U, K(𝔾_m, 1)) = Pic(U)` by target 4 and Hilbert's Theorem 90 in the form
  `H¹_Nis(U, 𝔾_m) = Pic(U)`.
- The identity functor from the injective to the projective structure on sheaves is right Quillen
  and not left Quillen: every simplicial sheaf is injectively cofibrant, while a projectively
  cofibrant one is constrained by §0.2 target 6.

### Examples

A smooth scheme covered by two opens is the homotopy pushout of the opens over their intersection
in `H_s(Sm/S)`. For the square of the third check of §1.1 the quotient
`(𝔸¹ − {0, −1})/(𝔸¹ − {0, 1, −1})` is isomorphic to `(𝔸¹ − 0)/(𝔸¹ − {0, 1})` as a pointed sheaf.

### Dependencies

Layer 0; SchemeAndStackFoundations for the Nisnevich topology, distinguished squares, points and
cohomological dimension; MotivesAndAlgebraicCycles for presheaves and sheaves with transfers in
§1.3 target 5.

## Layer 2: 𝔸¹-localization

`C` is an admissible category of schemes.

### 2.1 𝔸¹-local objects and the 𝔸¹-local model structure; H(S)

Let `Σ_𝔸¹` be the set of projections `h_{X × 𝔸¹} → h_X` for `X` in `C`.

Targets.

1. *Definition.* The `𝔸¹`-local model structure `sPSh(C)_𝔸¹` is the left Bousfield localization of
   the projective structure at `Σ_Nis ∪ Σ_𝔸¹`, equivalently of `sPSh(C)_Nis` at `Σ_𝔸¹`. The same
   definition gives `sPSh•(C)_𝔸¹` and `s·rad(C)_𝔸¹`. Its weak equivalences are the
   *`𝔸¹`-weak equivalences*. Define `H(C)` as the homotopy category of `sPSh(C)_𝔸¹` and
   `H(S) = H(Sm/S)` (Haesemeyer–Weibel, Definitions 12.62 and 12.63).
2. *Fibrant objects.* A simplicial presheaf is fibrant in `sPSh(C)_𝔸¹` if and only if it is
   projectively fibrant, has the Brown–Gersten property, and `F(X) → F(X × 𝔸¹)` is a weak
   equivalence for every `X`. A Nisnevich-local fibrant `F` is `𝔸¹`-local if and only if
   `Hom_{H_s}(Y, F) → Hom_{H_s}(Y × 𝔸¹, F)` is bijective for every simplicial presheaf `Y`
   (Morel–Voevodsky §3.2, Definition 2.1).
3. *Comparison.* Sheafification and inclusion are Quillen equivalences
   `sPSh(C)_𝔸¹ ⇄ s·rad(C)_𝔸¹ ⇄ sShv(C)_𝔸¹`, and the projective and injective `𝔸¹`-local structures
   on sheaves are Quillen equivalent (Haesemeyer–Weibel, Lemma 12.64). Hence `H(S)` is equivalent
   to the category of Morel–Voevodsky §3.2, which is the localization of `H_s(Sm/S)` at the
   `𝔸¹`-weak equivalences, with the `𝔸¹`-local objects as a reflective subcategory
   (Morel–Voevodsky §2.3, Theorem 3.2). The same holds for the pointed structures, so `H•(S)` is
   equivalent to the localization of pointed simplicial Nisnevich sheaves on `Sm/S` at the
   `𝔸¹`-weak equivalences: `C` has a terminal object `t`, and `h_t` is a radditive sheaf, terminal
   and cofibrant in each of these structures (§0.1 target 6, and the left Quillen functors
   `(−)^rad` and sheafification fix it), so a cofibrant pointed object is cofibrant,
   sheafification keeps the base point, and the criterion for a Quillen equivalence passes to
   pointed objects.
4. *Properness.* `sPSh(C)_𝔸¹` is left proper. The injective `𝔸¹`-local structure on simplicial
   sheaves on `Sm/S` is left and right proper (Morel–Voevodsky §2.3, Theorem 3.2).
5. *First `𝔸¹`-weak equivalences.* A vector bundle `E → X` is an `𝔸¹`-weak equivalence, and so is
   a Zariski-locally trivial torsor under a vector bundle (Morel–Voevodsky §3.2, Examples 2.2 and
   2.3). If `f, g : X → Y` are joined by a map `X × 𝔸¹ → Y` they are equal in `H(C)`, and a strict
   `𝔸¹`-homotopy equivalence is an `𝔸¹`-weak equivalence (Morel–Voevodsky §2.3, Lemma 3.6).
6. *Rigid schemes.* If `X` in `C` satisfies `Hom(U × 𝔸¹, X) = Hom(U, X)` for all `U`, then `h_X` is
   `𝔸¹`-local and `Hom_{H(C)}(U, X) = Hom_C(U, X)` (Morel–Voevodsky §3.2, Example 2.4, which
   names, over an integral base, the smooth `X → S` whose fibres are smooth curves of genus at
   least `1` or the affine line minus a point). The hypothesis holds for `𝔾_m` over a reduced
   base, because the units of `A[t]` are the units of `A` when `A` is reduced.
7. *`Δ̄`-closure.* The `𝔸¹`-weak equivalences between simplicial objects of `C^ind` are the
   smallest `Δ̄`-closed class containing the Nisnevich-local weak equivalences and the projections
   `X × 𝔸¹ → X` (Haesemeyer–Weibel, Lemma 12.65 and Theorem 12.66). The proof is that of §1.2
   target 7, with the zero sections `X → X × 𝔸¹` added to the set of cofibrations. Consequences:
   - A weakly `Δ̄`-closed class of maps of simplicial objects of `C^ind` contains every
     `𝔸¹`-weak equivalence between such objects as soon as it contains the maps `s_Q^rad` for all
     elementary distinguished squares and the maps `(X × 𝔸¹) ⨿ c → X ⨿ c` for all `X` and `c` in
     `C`, the empty scheme being allowed for `c`. Proof: by the second consequence of §1.2
     target 7 it contains the Nisnevich-local weak equivalences, in particular their coproducts
     with identity maps, so §0.4 target 6 applies to the class `𝓢` of Nisnevich-local weak
     equivalences and projections.
   - The left derived functor of `i^*` for `i : Sm/k → Norm/k` is a fully faithful functor
     `H•(Sm/k) → H•(Norm/k)` with a right adjoint (Haesemeyer–Weibel, Corollary 12.67).

*Needs:* §§0.1, 0.3, 0.4, 0.5, 1.1, 1.2, 1.3; SchemeAndStackFoundations §§2.3 and 2.6 (torsor
classes in `H¹`, and the vanishing of higher quasi-coherent cohomology on affine schemes, which
makes a torsor under a vector bundle over an affine base trivial); Tau Ceti
`TauCeti.AlgebraicGeometry.totalSpaceScheme`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`; Mathlib
`AlgebraicGeometry.AffineSpace`.

**Checks.**

- `𝔸ⁿ → pt` is an `𝔸¹`-weak equivalence, by the homotopy `(t, x) ↦ t x`.
- `𝔾_m` is not `𝔸¹`-contractible over a non-zero reduced base: by target 6,
  `Hom_{H(S)}(𝔾_m, 𝔾_m) = O(𝔾_{m,S})^×`, which contains the distinct units `1` and `t`. Testing on
  `S` instead fails over `S = Spec 𝔽₂`, where `Hom_{H(S)}(S, 𝔾_m) = 𝔽₂^×` is a point.
- `ℙ¹` is not `𝔸¹`-rigid, since the inclusion `𝔸¹ → ℙ¹` is a map from `Spec k × 𝔸¹` that is not
  constant; target 6 does not apply to it.
- Target 4 asserts right properness only for the injective structure on sheaves on `Sm/S`.

### 2.2 The singular functor and 𝔸¹-homotopies

Let `Δ^n_𝔸 = Spec ℤ[t_0, …, t_n]/(Σ t_i − 1)`, a cosimplicial scheme with `Δ^n_𝔸 ≅ 𝔸ⁿ`. For a
simplicial presheaf `X`, `Sing_*(X)` is the diagonal of `(m, n) ↦ X_m(− × Δ^n_𝔸)`.

Targets.

1. `Sing_*` commutes with limits and colimits, since `Sing_*(X)_n(U) = X(U × Δⁿ)`, and the natural
   map `X → Sing_*(X)` is a monomorphism and an `𝔸¹`-weak equivalence (Morel–Voevodsky §2.3,
   Corollary 3.8, and the construction of `Sing_*` preceding Proposition 3.4).
2. `Sing_*` sends `𝔸¹`-homotopic maps to simplicially homotopic maps, so it sends strict
   `𝔸¹`-homotopy equivalences to simplicial homotopy equivalences, and `Sing_*(X × 𝔸¹) → Sing_*(X)`
   is a global weak equivalence (Morel–Voevodsky §2.3, Proposition 3.4 and Corollary 3.5).
3. *Explicit localization.* Let `Ex` be a functorial Nisnevich-local fibrant replacement. The
   functor `Ex ∘ (Ex ∘ Sing_*)^{ℕ} ∘ Ex`, with the middle term the sequential colimit of iterates,
   takes values in `𝔸¹`-local objects on `Sm/S`, and the map from the identity to it is an
   `𝔸¹`-weak equivalence (Morel–Voevodsky §3.2, Lemma 2.6 and the construction before it).
4. *Sections of the localization.* For `U` in `Sm/S`, `Hom_{H(S)}(U, X)` is `π_0` of the value at
   `U` of the functor of target 3, and two maps `U → X` joined by a chain of `𝔸¹`-homotopies have
   the same image in it.
5. *Homotopy sheaves.* For a pointed motivic space `X`, `π_0^{𝔸¹}(X)` is the Nisnevich sheaf
   associated with `U ↦ Hom_{H(S)}(U, X)` and `π_n^{𝔸¹}(X)` the sheaf associated with
   `U ↦ Hom_{H•(S)}(S^n_s ∧ U_+, X)`. A map of `𝔸¹`-local objects is an `𝔸¹`-weak equivalence if
   and only if it is a Nisnevich-local weak equivalence. The map `π_0(X) → π_0^{𝔸¹}(X)` of
   Nisnevich sheaves is an epimorphism (Morel–Voevodsky §2.3, Corollary 3.22).

*Needs:* §§1.1, 1.2, 2.1.

**Checks.**

- `Sing_*(𝔸¹)(U)` is the simplicial abelian group `n ↦ O(U × Δ^n_𝔸)`, whose normalized complex is
  contractible by the homotopy `f ↦ t f`; so `Sing_*(𝔸¹) → pt` is a global weak equivalence.
- `Sing_*(𝔾_m)(U)` for reduced `U` is the constant simplicial set `O(U)^×`, since
  `O(U × 𝔸ⁿ)^× = O(U)^×`.
- For the constant presheaf with value a set `E`, `Sing_*` is the identity.

### 2.3 Pointed spaces, smash products and spheres; H•(S)

Targets.

1. *Definition.* `H•(C)` is the homotopy category of `sPSh•(C)_𝔸¹` and `H•(S) = H•(Sm/S)`. The
   functor `X ↦ X_+` induces `H(S) → H•(S)`, left adjoint to forgetting the base point.
2. *Smash product.* For pointed simplicial presheaves the smash product is
   `X ∧ Y = (X × Y)/(X ∨ Y)`, computed objectwise. It preserves `𝔸¹`-weak equivalences in each
   variable on `Sm/S`, so it descends to a symmetric monoidal structure on `H•(S)` with unit
   `S⁰ = S_+`, and `(X × Y)_+ = X_+ ∧ Y_+` (Morel–Voevodsky §3.2, Lemma 2.13). Internal function
   objects `Hom_•(X, −)` are right adjoint to `X ∧ −`, and for cofibrant `X` this adjunction is
   Quillen for the `𝔸¹`-local structure.
3. *Suspension and loops.* `Σ_s X = S¹_s ∧ X`, `Σ_t X = S¹_t ∧ X`, `Σ_T X = T ∧ X`, with right
   adjoints `Ω_s`, `Ω_t`, `Ω_T` on `H•(S)`. `Hom_{H•(S)}(Σ_s X, Y)` is a group, abelian on double
   suspensions.
4. *Cofibre sequences.* A map `f : X → Y` of pointed simplicial presheaves has a cone `C(f)` and a
   sequence `X → Y → C(f) → Σ_s X → Σ_s Y → ⋯` inducing long exact sequences of pointed sets and
   groups on `Hom_{H•(S)}(−, Z)`. For a monomorphism, `C(f) → Y/X` is a global weak equivalence.
5. *Spheres.* There are canonical isomorphisms in `H•(S)`: `S¹_s ∧ S¹_t ≅ T`, `(ℙ¹, ∞) ≅ T`,
   `ℙⁿ/ℙ^{n−1} ≅ T^{∧n}`, `𝔸ⁿ/(𝔸ⁿ − 0) ≅ T^{∧n}` and
   `𝔸ⁿ − 0 ≅ (S¹_s)^{∧(n−1)} ∧ (S¹_t)^{∧n}`, the last pointed by `(1, …, 1)`
   (Morel–Voevodsky §3.2, Lemma 2.15, Corollary 2.18, and Proposition 2.17(2) with Definition 2.16
   for `𝔸ⁿ/(𝔸ⁿ − 0) = Th(Oⁿ)`; Example 2.20 states the last isomorphism without proof). Proof of
   the last: `𝔸ⁿ − 0` is covered by the opens `(𝔸^{n−1} − 0) × 𝔸¹` and `𝔸^{n−1} × 𝔾_m`, with
   intersection `(𝔸^{n−1} − 0) × 𝔾_m`, so by §1.1 target 3 (a Zariski square is an elementary
   distinguished square) and `𝔸¹`-invariance it is the homotopy
   pushout of `𝔸^{n−1} − 0 ← (𝔸^{n−1} − 0) × 𝔾_m → 𝔾_m`, the join, which is
   `Σ_s((𝔸^{n−1} − 0) ∧ 𝔾_m)`; induct on `n`. Write
   `S^{p,q} = (S¹_s)^{∧(p−q)} ∧ (S¹_t)^{∧q}` for `p ≥ q ≥ 0`, so `T ≅ S^{2,1}`.
6. *Pointed and unpointed maps.* For pointed `Y` and unpointed `X`,
   `Hom_{H•(S)}(X_+, Y) = Hom_{H(S)}(X, Y)`.

*Needs:* §§0.1, 1.1, 2.1, 2.2; Mathlib `CategoryTheory.MonoidalCategory`,
`AlgebraicGeometry.AffineSpace`.

**Checks.**

- `ℙ¹` is covered by two copies of `𝔸¹` with intersection `𝔾_m`; the homotopy pushout of
  `pt ← 𝔾_m → pt` is `S¹_s ∧ 𝔾_m`, giving `(ℙ¹, ∞) ≅ S¹_s ∧ S¹_t`. The two circles are different
  objects over every field: by §2.1 target 6, `Hom_{H(k)}(U, S¹_t) = O(U)^×`, so `π_0^{𝔸¹}(S¹_t)`
  is the sheaf `𝔾_m`, whose sections over `𝔾_m` contain `1 ≠ t`, while `π_0^{𝔸¹}(S¹_s)` is a point
  because `π_0(S¹_s)` is (§2.2 target 5). Testing on `Spec k` alone fails over `𝔽₂`, where
  `k^× = 1`.
- `𝔸¹ − 0 = S¹_t = S^{1,1}` is the case `n = 1` of the last formula of target 5, and for `n = 2`
  the formula gives `𝔸² − 0 ≅ S^{3,2}`.
- Objectwise smash product with a fixed pointed simplicial presheaf preserves global weak
  equivalences, because every pointed simplicial set is cofibrant; this is why target 2 has no
  cofibrancy hypothesis.

### 2.4 Change of base

Let `f : S′ → S` be a morphism of Noetherian schemes of finite Krull dimension.

Targets.

1. *Pullback.* Base change `X ↦ X ×_S S′` is a functor `Sm/S → Sm/S′` preserving finite
   coproducts, elementary distinguished squares and products with `𝔸¹`. The adjunction `f^* ⊣ f_*`
   of §0.1 target 7 is a Quillen adjunction for the Nisnevich-local and the `𝔸¹`-local structures,
   giving `Lf^* ⊣ Rf_*` between `H(S)` and `H(S′)` and between the pointed categories, with
   `Lf^*(X) = X ×_S S′` on smooth schemes and `Lf^*` symmetric monoidal on `H•`. The Quillen
   property is §0.5 target 2, the left adjoint carrying `Σ_Nis ∪ Σ_𝔸¹` for `S` into the same set
   for `S′`; the adjunction on `𝔸¹`-homotopy categories is Morel–Voevodsky §3.2, Proposition 2.8.
2. *Smooth maps.* If `f` is smooth, composition with `f` is a functor `Sm/S′ → Sm/S`, and it
   induces `f_# ⊣ f^*` with `f_#(X → S′) = (X → S)`. The functor `f^*` is restriction along this
   functor, preserves `𝔸¹`-weak equivalences and `𝔸¹`-local objects, and `Lf_# ⊣ f^*` on homotopy
   categories. The projection formula `f_#(X ×_S′ f^* Y) ≅ f_# X × Y` holds
   (Morel–Voevodsky §3.1, Proposition 1.23, and §3.2, Proposition 2.9).
3. *Étale maps.* If `f` is étale, `f_#` preserves Nisnevich-local weak equivalences
   (Morel–Voevodsky §3.1, Proposition 1.26).
4. *Finite maps.* If `f` is finite, `f_*` preserves Nisnevich-local weak equivalences of sheaves
   and `𝔸¹`-weak equivalences (Morel–Voevodsky §3.1, Proposition 1.27, and §3.2, Proposition 2.12).
5. *Gluing.* For a closed immersion `i : Z → S` with open complement `j : U → S` and a simplicial
   sheaf `X` on `Sm/S`, the square with corners `j_# j^* X`, `X`, `U`, `i_* Li^* X` is homotopy
   cocartesian in the `𝔸¹`-local structure (Morel–Voevodsky §3.2, Theorem 2.21).
6. *Field extensions.* For a field extension `k′/k`, base change `H•(k) → H•(k′)`
   commutes with smash products and sends `X_+` to `(X_{k′})_+`; if `k′/k` is finite separable, it
   has the left adjoint `f_#`.

*Needs:* §§0.1, 0.5, 2.1, 2.3; ModelCategories §2.1.

**Checks.**

- For an open immersion `j : U → S`, `j^* j_# X = X` for `X` over `U`, so `Lj_#` is fully faithful.
- In target 5 the pushout of `U ← j_# j^* X → X` for a smooth `S`-scheme `X` is
  `X ⨿_{X_U} U`, so the statement is `X ⨿_{X_U} U ≅ i_*(X_Z)`. For `Z = ∅` both sides are the
  terminal object `U = S`; for `X = S` both sides are the terminal object for every `Z`.
- In target 2, `f_#` does not preserve the terminal object: `f_#(S′) = S′` as an `S`-scheme. It
  is a left adjoint and not a right adjoint in general.

### Examples

`H•(k)` contains the spheres `S^{p,q}` for `p ≥ q ≥ 0`, with `ℙ¹ ≅ S^{2,1}`, `𝔾_m = S^{1,1}` and
`𝔸ⁿ − 0 ≅ S^{2n−1,n}`. The projection `𝔸ⁿ_X → X` and every vector bundle are isomorphisms in
`H(S)`.

### Dependencies

Layers 0 and 1; SchemeAndStackFoundations for torsor classes and quasi-coherent cohomology of affine
schemes, which make torsors under vector bundles trivial over affine bases.

## Layer 3: Thom spaces and purity

`S` is a Noetherian scheme of finite Krull dimension and all schemes are in `Sm/S`.

### 3.1 Thom spaces

For a vector bundle `E → X` with zero section `z`, the *Thom space* is the pointed sheaf
`Th(E) = E/(E − z(X))` (Morel–Voevodsky §3.2, Definition 2.16).

Targets.

1. *Functoriality.* A map of vector bundles `E′ → E` over `f : X′ → X` that is fibrewise injective
   induces `Th(E′) → Th(E)`; for `E′ = f^* E` this is the pullback map.
2. *Products.* `Th(E_1 × E_2) ≅ Th(E_1) ∧ Th(E_2)` as pointed sheaves for bundles `E_i → X_i`, and
   `Th(O^n_X) ≅ T^{∧n} ∧ X_+` (Morel–Voevodsky §3.2, Proposition 2.17, parts 1 and 2). In
   particular `Th(E ⊕ O) ≅ T ∧ Th(E)`.
3. *Projective model.* The map `ℙ(E ⊕ O)/ℙ(E) → Th(E)`, where `ℙ(E) → ℙ(E ⊕ O)` is the hyperplane
   at infinity, is an `𝔸¹`-weak equivalence (Morel–Voevodsky §3.2, Proposition 2.17, part 3). Hence
   `ℙⁿ/ℙ^{n−1} ≅ T^{∧n}` (Morel–Voevodsky §3.2, Corollary 2.18).
4. *Cofibre sequence.* `(E − z(X))_+ → E_+ → Th(E)` is a cofibre sequence, and `E_+ ≅ X_+` in
   `H•(S)`, so there is a cofibre sequence `(E − z(X))_+ → X_+ → Th(E)`.
5. *Diagonal.* The map `E → X × E` induces the *Thom diagonal* `Th(E) → X_+ ∧ Th(E)`, which is
   coassociative and counital.
6. *Excision.* For an open `U ⊂ X` containing a closed `Z`, `U/(U − Z) → X/(X − Z)` is an
   isomorphism of pointed Nisnevich sheaves; for an étale `p : V → X` inducing an isomorphism
   `p⁻¹(Z) → Z`, `V/(V − p⁻¹ Z) → X/(X − Z)` is an isomorphism of pointed Nisnevich sheaves
   (§1.1 target 3).

*Needs:* §§1.1, 1.3, 2.1, 2.3; SchemeAndStackFoundations §5.4.

**Checks.**

- The rank zero bundle has `Th(E) = X_+`, since `E − z(X)` is empty.
- `Th(O_{pt}) = 𝔸¹/(𝔸¹ − 0) = T`. The total space of `O(1)` on `ℙⁿ` is `ℙ^{n+1}` minus a point,
  with zero section a hyperplane `H`, so by target 6
  `Th(O(1)) ≅ ℙ^{n+1}/(ℙ^{n+1} − H) = ℙ^{n+1}/𝔸^{n+1}`, which is isomorphic to `ℙ^{n+1}` in
  `H•(S)` because `𝔸^{n+1}` is contractible.
- Target 2 with `X_1 = X_2 = pt` gives `T^{∧m} ∧ T^{∧n} ≅ T^{∧(m+n)}`.

### 3.2 Homotopy purity

Targets.

1. *Purity.* For a closed immersion `i : Z → X` in `Sm/S` with normal bundle `N_{X,Z} → Z`, there
   is a canonical isomorphism `X/(X − Z) ≅ Th(N_{X,Z})` in `H•(S)` (Morel–Voevodsky §3.2, Theorem
   2.23).
2. *Deformation space.* The isomorphism is the zig-zag of the two fibres of the deformation to the
   normal cone: with `B` the blow-up of `X × 𝔸¹` along `Z × 0` and
   `D = B − (strict transform of X × 0)`, the inclusions of the fibres over `1` and `0` give maps
   `X/(X − Z) → D/(D − Z × 𝔸¹) ← N_{X,Z}/(N_{X,Z} − Z)`, and both are `𝔸¹`-weak equivalences
   (Morel–Voevodsky §3.2, Proposition 2.24). Morel and Voevodsky state this with `B` in place of
   `D`; the two quotients are isomorphic pointed sheaves by §3.1 target 6, because `D` is an open
   neighbourhood of `Z × 𝔸¹` in `B`. The proof reduces by excision (§3.1 target 6) and an étale
   map to `𝔸^d_Z`-coordinates to the case of the zero section of a trivial bundle, where both
   maps are explicit (Morel–Voevodsky §3.2, Lemmas 2.25 to 2.28).
3. *Naturality.* The isomorphism is natural for cartesian squares of closed pairs
   `(X′, Z′) → (X, Z)` with `Z′ = Z ×_X X′` and `N_{X′,Z′} = f^* N_{X,Z}` (transversal pullback),
   and compatible with products of closed pairs through §3.1 target 2, by the functoriality of the
   deformation space of target 2 for such squares.
4. *Zero section.* For the zero section of a vector bundle `E → Z` the purity isomorphism
   `E/(E − Z) ≅ Th(N_{E,Z}) = Th(E)` is the identity: the deformation space of target 2 is then
   `E × 𝔸¹`, and the inclusions of its fibres over `0` and `1` are `𝔸¹`-homotopic.
5. *Gysin cofibre sequence.* There is a cofibre sequence `(X − Z)_+ → X_+ → Th(N_{X,Z})` in
   `H•(S)`, with connecting map `Th(N_{X,Z}) → S¹_s ∧ (X − Z)_+`: the cofibre sequence of the
   monomorphism `X − Z → X` (§2.3 target 4) with target 1.

*Needs:* §§2.1, 2.3, 2.4, 3.1; SchemeAndStackFoundations §5.5, SchemeAndStackFoundations §2.13.

**Checks.**

- For a rational point of a smooth `k`-scheme of dimension `d`, `X/(X − x) ≅ T^{∧d}`; for `X = ℙ^d`
  and the complement `ℙ^d − x`, which retracts by an `𝔸¹`-weak equivalence onto `ℙ^{d−1}`, this
  recovers `ℙ^d/ℙ^{d−1} ≅ T^{∧d}`.
- For `Z = X` the normal bundle has rank zero and both sides are `X_+`.
- The proof uses an étale map to affine space that is not a Zariski-local isomorphism: the
  excision isomorphism of §3.1 target 6 for an étale neighbourhood is an isomorphism of Nisnevich
  sheaves and not of Zariski sheaves.
- For a smooth divisor `Z ⊂ X` with trivial normal bundle, target 5 reads
  `(X − Z)_+ → X_+ → T ∧ Z_+`.

### 3.3 Blow-ups and excision

Targets.

1. *Blow-up square.* For a closed immersion `i : Z → X` in `Sm/S`, the blow-up `p : X_Z → X` with
   exceptional divisor `p⁻¹(Z) = ℙ(N_{X,Z})` and `U = X − Z`, the square of simplicial sheaves
   with corners `p⁻¹(Z)`, `X_Z/U`, `Z`, `X/U` is homotopy cocartesian in the `𝔸¹`-local structure:
   `(X_Z/U) ⨿_{p⁻¹(Z)} Z → X/U` is an `𝔸¹`-weak equivalence (Morel–Voevodsky §3.2, Proposition
   2.29).
2. *Suspended form.* The square of pointed simplicial sheaves with corners `Σ_s p⁻¹(Z)_+`,
   `Σ_s (X_Z)_+`, `Σ_s Z_+`, `Σ_s X_+` is homotopy cocartesian (Morel–Voevodsky §3.2, Remark 2.30).
   No claim is made about the unsuspended square of schemes, which Morel and Voevodsky leave open.
3. *Thom space of the tautological bundle.* For a vector bundle `E → Z`, with `O(−1)` the
   tautological line bundle on `ℙ(E)`, the blow-up of `E` along its zero section is the total space
   of `O(−1)`, and target 1 gives a homotopy cocartesian square with corners `ℙ(E)`,
   `Th(O(−1))`, `Z`, `Th(E)`, where `ℙ(E) → Th(O(−1))` and `Z → Th(E)` are the zero sections.
4. *Triples.* For a closed immersion `Y ⊂ X` of smooth schemes and a closed subset `Z ⊂ Y`, the
   sequence `(X − Z)/(X − Y) → X/(X − Y) → X/(X − Z)` is a cofibre sequence of pointed sheaves, and
   by §3.2 its first map is isomorphic in `H•(S)` to
   `Th(N_{X,Y}|_{Y − Z}) → Th(N_{X,Y})`.

*Needs:* §§2.3, 3.1, 3.2; SchemeAndStackFoundations §5.5.

**Checks.**

- For `Z` a divisor the blow-up is an isomorphism and the square of target 1 is trivially
  cocartesian.
- For `X = 𝔸ⁿ`, `Z = 0`: `p⁻¹(Z) = ℙ^{n−1}`, `X_Z` is the total space of `O(−1)` on `ℙ^{n−1}`, and
  the square has corners `ℙ^{n−1}`, `Th(O(−1))`, `pt`, `T^{∧n}`. For `n = 1` it is the square
  `pt`, `T`, `pt`, `T` with identity horizontal comparison.

### Examples

For a hyperplane `ℙ^{n−1} ⊂ ℙⁿ` purity gives `ℙⁿ/(ℙⁿ − ℙ^{n−1}) ≅ Th(O(1))`, and since
`ℙⁿ − ℙ^{n−1} = 𝔸ⁿ` is contractible, `ℙⁿ ≅ Th(O(1)_{ℙ^{n−1}})` in `H•(S)`.

### Dependencies

Layers 1 and 2; SchemeAndStackFoundations for projective bundles, normal bundles, blow-ups and the
deformation to the normal cone.

## Layer 4: Classifying spaces

`S` is a Noetherian scheme of finite Krull dimension.

### 4.1 Simplicial classifying spaces and torsors

For a presheaf of groups `G` on `Sm/S`, `BG` is the simplicial presheaf `n ↦ G^n` (the nerve) and
`EG` is `n ↦ G^{n+1}` with the diagonal action, so `EG/G = BG`. For a presheaf `F` with a
`G`-action, `B(F, G) = (EG × F)/G`.

Targets.

1. *Torsors.* For a Nisnevich sheaf of groups `G` and a simplicial presheaf `X`, let `P(X, G)` be
   the set of isomorphism classes of principal `G`-bundles over `X`: sheaves `E → aX` over the
   sheafification with a free `G`-action whose quotient is `aX`. Then
   `P(X, G) → Hom_{H_s(Sm/S)}(X, BG)` is a bijection, natural in `X`; for a smooth scheme `U`,
   `Hom_{H_s}(U, BG) = H¹_Nis(U, G)` (Morel–Voevodsky §4.1, Propositions 1.15 and 1.16).
2. *Loop space.* `Hom_{H_{s,•}}(S¹_s ∧ U_+, BG) = G(U)`, and
   `Hom_{H_{s,•}}(S^n_s ∧ U_+, BG)` is trivial for `n ≥ 2` (Morel–Voevodsky §4.1, Proposition
   1.16).
3. *The étale classifying space.* Let `π : (Sm/S)_ét → (Sm/S)_Nis` be the change of topology. For
   an étale sheaf of groups `G`, `B_ét G` is the Nisnevich-local object `Rπ_* π^* BG`: the
   restriction of an étale-local fibrant replacement of `BG`. Then
   `Hom_{H_s}(U, B_ét G) = H¹_ét(U, G)`, and the map `BG → B_ét G` is an isomorphism in `H_s` if and
   only if `H¹_ét(Spec O^h_{X,x}, G)` is trivial for all smooth `X` and points `x`
   (Morel–Voevodsky §4.1, Lemma 1.18).
4. *Models from free actions.* Let `G` be an étale sheaf of groups and `F` an étale sheaf with a
   free `G`-action. Let `E(F)` be the simplicial sheaf `n ↦ F^{n+1}` with the diagonal action and
   `B(F, G)_ét = (E(F)/G)_ét` the quotient in étale sheaves; there is a map
   `B(F, G)_ét → B_ét G` in `H_s`, classifying the étale principal `G`-bundle `E(F)`, and it is a
   monomorphism there. It is an isomorphism in `H_s` if and only if, for every smooth `X` and
   every étale principal `G`-bundle `E → X`, the map `((E × F)/G)_ét → X` is an epimorphism of
   Nisnevich sheaves (Morel–Voevodsky §4.1, Lemma 1.19 and Proposition 1.20).
5. *Functoriality.* A homomorphism `G → H` induces `BG → BH` and `B_ét G → B_ét H`; for a closed
   subgroup these correspond to extension of structure group of torsors.

*Needs:* §§1.1, 1.2, 1.3; SchemeAndStackFoundations §1.15, SchemeAndStackFoundations §2.3,
SchemeAndStackFoundations §2.14.

**Checks.**

- For `G = 𝔾_m` or `GL_n`, Hilbert's Theorem 90 makes `BG → B_ét G` an isomorphism in `H_s`.
- For `G = μ_ℓ` with `ℓ` invertible on `S = Spec k`, `H¹_ét(k, μ_ℓ) = k^×/k^{×ℓ}` while
  `H¹_Nis(k, μ_ℓ)` is trivial, so `Bμ_ℓ → B_ét μ_ℓ` is not an isomorphism when `k^× ≠ k^{×ℓ}`.
- For the trivial group both classifying spaces are a point.

### 4.2 Étale and geometric classifying spaces

An *admissible gadget* over a smooth `X` is a sequence of vector bundles `V_i → X`, open subschemes
`U_i ⊂ V_i` and monomorphisms `f_i : U_i → U_{i+1}` over `X` such that every point of `X` with
values in a field lifts to some `U_i`, and for every `i` there is `j > i` such that `U_i → U_j`
factors as `U_i → V_i² − Z_i² → U_j` with first map `v ↦ (0, v)`, where `Z_i = V_i − U_i` and
`Z_i² = Z_i × Z_i ⊂ V_i²` (Morel–Voevodsky §4.2, Definition 2.1). `U_∞` is the colimit of the sheaves
`U_i`.

Targets.

1. *Contractibility.* For an admissible gadget over `X`, `U_∞ → X` is an `𝔸¹`-weak equivalence
   (Morel–Voevodsky §4.2, Proposition 2.3). The proof shows `Sing_*(U_∞)` has contractible sections
   over henselian local schemes by lifting maps from `∂Δ^n_𝔸` using condition 2.
2. *Nice actions.* A *nice action* of an étale sheaf of groups `G` on an admissible gadget over
   `S` is a compatible family of linear actions on the `V_i` preserving the `U_i`, free on the
   `U_i`, with the factorizations of the definition equivariant, and such that for every smooth
   `X` and every étale `G`-torsor `E → X` some `(U_i × E)/G → X` is a Nisnevich epimorphism. For
   such an action there is a canonical isomorphism `(U_∞/G)_ét ≅ B_ét G` in `H(S)`
   (Morel–Voevodsky §4.2, Definition 2.4 and Proposition 2.6).
3. *The geometric classifying space.* Let `G` be a finite étale group scheme over `S`, or one of
   `GL_n`, `𝔾_m`, `μ_ℓ` with `ℓ` invertible on `S`, with a closed embedding `ρ : G → GL_n`. Let
   `U_m ⊂ 𝔸^{nm}` be the open subscheme on which the diagonal action of `G` on `(𝔸ⁿ)^m` is free,
   `V_m = U_m/G` the quotient, a smooth `S`-scheme, and
   `B_gm(G, ρ) = colim_m V_m` with respect to the closed embeddings induced by
   `𝔸^{nm} × 0 → 𝔸^{n(m+1)}`. The `U_m` form an admissible gadget (Morel–Voevodsky §4.2, Example
   2.2), and the action of `G` on it is nice. Freeness holds by construction. For the third
   condition, let `E → X` be an étale `G`-torsor over a henselian local `X` with closed point
   `x`; the twist `W = (E × 𝔸ⁿ)/G` is a vector bundle on `X`, `(E × U_m)/G` is open in `W^m`, and
   a section of `W^m` over `X` with values in this open set exists as soon as one exists over
   `x`. For `GL_n`, `𝔾_m` and `μ_ℓ` in their tautological representations the open set is the set
   of spanning `m`-tuples, respectively of non-zero vectors. For any `ρ`, an `m`-tuple spanning
   `𝔸ⁿ` has stabilizer `ker ρ = 1`, so the open set contains the `m`-tuples spanning the fibre of
   `W`; it has a rational point for `m ≥ n`. For a finite étale `G` of order
   `g`, the complement is, over a separable closure of `κ(x)`, a union of at most `g` subspaces
   `L^m` with `L ⊂ 𝔸ⁿ` a proper linear subspace, so over a residue field with `q` elements it
   has at most `g q^{(n−1)m}` rational points and the open set has a rational point when
   `2^m > g`; over an infinite residue field every non-empty open of affine space has one.
   Hence `B_gm(G, ρ) ≅ B_ét G` in `H(S)` by target 2; in particular `B_gm G` does not depend on
   `ρ` up to canonical isomorphism in `H(S)` (Morel–Voevodsky §4.2, Remark 2.7).
4. *Other models.* More generally, for a faithful representation `G → GL(W)` on a vector bundle
   and `G`-invariant opens `U_i ⊂ W^i` with free action satisfying the conditions of target 2,
   `colim U_i/G ≅ B_ét G` in `H(S)`; any two such models are canonically isomorphic in `H(S)`.
5. *`𝔸¹`-locality.* If `G` is a finite étale group scheme over `S` of order prime to the residue
   characteristics of `S`, then `B_ét G` is `𝔸¹`-local, so
   `Hom_{H(S)}(U, B_ét G) = H¹_ét(U, G)`, `Hom_{H•(S)}(S¹_s ∧ U_+, B_ét G) = G(U)` and the higher
   groups vanish (Morel–Voevodsky §4.3, Proposition 3.1 and Corollary 3.2).
6. *Products and subgroups.* `B_gm(G × H) ≅ B_gm G × B_gm H` in `H(S)`. For a closed subgroup
   `H ⊂ G` of the kind in target 3 and a model `U_∞/G`, the sheaf `U_∞/H` is a model of `B_gm H`
   and `U_∞/H → U_∞/G` is the map `B_gm H → B_gm G`; for a finite group `G` it is a finite étale
   cover of degree `[G : H]` at each finite stage.

*Needs:* §§2.1, 2.2, 4.1; SchemeAndStackFoundations §1.17, SchemeAndStackFoundations §1.15.

**Checks.**

- For the trivial group, `U_m = 𝔸^{nm}` and `B_gm` is the colimit of affine spaces, which is
  contractible, as target 1 says of the gadget `U_i = V_i = 𝔸^{ni}`.
- For `G = 𝔾_m` acting on `𝔸¹` by scalars, `U_m = 𝔸^m − 0` and `V_m = ℙ^{m−1}`, so
  `B_gm 𝔾_m = ℙ^∞`.
- Over a field, condition 2 of an admissible gadget fails for the constant sequence
  `U_i = 𝔸¹ − 0 ⊂ V_i = 𝔸¹`: every map `𝔸² − 0 → 𝔾_m` is constant, so the identity of `𝔾_m` does
  not factor through `𝔸² − 0`. Indeed the colimit `𝔾_m` is not contractible.
- Target 5 needs the order hypothesis: for `G = ℤ/p` over a field of characteristic `p`,
  `H¹_ét(𝔸¹, ℤ/p) ≠ H¹_ét(k, ℤ/p)` by Artin–Schreier theory, so `B_ét ℤ/p` is not `𝔸¹`-local.

### 4.3 Examples: ℙ^∞, lens spaces B_gm μ_ℓ, Grassmannians, B_gm Σ_n

Targets.

1. *Infinite projective space.* `ℙ^∞ = colim ℙ^m ≅ B_gm 𝔾_m ≅ B𝔾_m` in `H(S)`. If `S` is regular,
   `B𝔾_m` is `𝔸¹`-local and for smooth `U`: `Hom_{H(S)}(U, ℙ^∞) = Pic(U)`,
   `Hom_{H•(S)}(S¹_s ∧ U_+, ℙ^∞) = O(U)^×`, and `Hom_{H•(S)}(S^n_s ∧ U_+, ℙ^∞)` is trivial for
   `n ≥ 2` (Morel–Voevodsky §4.3, Proposition 3.7 with `n = 1` for the isomorphism and Proposition
   3.8 for the values).
2. *Grassmannians.* `Gr(n, ∞) = colim_m Gr(n, m)` satisfies `BGL_n ≅ B_ét GL_n ≅ Gr(n, ∞)` in
   `H(S)` (Morel–Voevodsky §4.3, Proposition 3.7). The model is that of §4.2 target 4 with
   `U_m` the scheme of injective linear maps `𝔸ⁿ → 𝔸^m`. The tautological bundle on `Gr(n, ∞)` is
   the colimit of the tautological bundles, and its Thom space is the colimit of their Thom
   spaces.
3. *Lens spaces.* Let `ℓ` be invertible on `S` and let `μ_ℓ` act on `𝔸¹` by scalars. Then
   `U_m = 𝔸^m − 0` and `V_m = (𝔸^m − 0)/μ_ℓ` is the complement of the zero section in the total
   space of the line bundle `O(−ℓ)` on `ℙ^{m−1}`, so
   `B_gm μ_ℓ = O(−ℓ)_{ℙ^∞} − z(ℙ^∞)`, the colimit of these complements (Voevodsky, Reduced power
   operations, Lemma 6.3). The identification is induced by the `ℓ`-th power map
   `O(−1) − z → O(−ℓ) − z`, a `μ_ℓ`-torsor.
4. *Lens space cofibre sequence.* There is a cofibre sequence
   `(B_gm μ_ℓ)_+ → ℙ^∞_+ → Th(O(−ℓ)_{ℙ^∞})` in `H•(S)`, the colimit of the sequences of §3.1 target
   4; the first map is `B_gm μ_ℓ → B_gm 𝔾_m` induced by `μ_ℓ ⊂ 𝔾_m` (Voevodsky, Reduced power
   operations, the sequence after Lemma 6.4).
5. *Symmetric groups.* For the permutation representation of `Σ_n` on `𝔸ⁿ`, `U_m ⊂ (𝔸^m)^n` is the
   open subscheme of `n`-tuples of pairwise distinct points of `𝔸^m`, and
   `B_gm Σ_n = colim_m U_m/Σ_n` is the colimit of the schemes of unordered `n`-tuples of distinct
   points of `𝔸^m`. For a subgroup `G ⊂ Σ_n`, `colim U_m/G` is a model of
   `B_gm G`. For `n = ℓ` prime and `ℓ` invertible, with a primitive `ℓ`-th root of unity in `O(S)`,
   the cyclic subgroup `ℤ/ℓ ≅ μ_ℓ ⊂ Σ_ℓ` gives a map `B_gm μ_ℓ → B_gm Σ_ℓ` which is, at each
   finite stage, finite étale of degree `(ℓ − 1)!`.
6. *Group cohomology classes.* For a finite group `G` of order invertible on `S` and smooth `U`,
   maps `U → B_gm G` in `H(S)` are the isomorphism classes of étale `G`-torsors over `U`
   (§4.2 target 5), and the universal torsor is `U_∞ → U_∞/G`.

*Needs:* §§2.3, 3.1, 4.1, 4.2; SchemeAndStackFoundations §5.4, SchemeAndStackFoundations §1.15,
SchemeAndStackFoundations §4.14 (the Grassmannians `Gr(n, m)`); Tau Ceti
`TauCeti.AlgebraicGeometry.totalSpaceScheme` (total spaces of `O(−ℓ)` and of the tautological
bundles), `Module.Grassmannian.scheme`.

**Checks.**

- For `ℓ = 1` the group is trivial and target 3 gives `O(−1) − z = 𝔸^∞ − 0`, which is contractible
  by §4.2 target 1; target 4 then reads `S⁰ → ℙ^∞_+ → Th(O(−1))`, so `Th(O(−1)_{ℙ^∞}) ≅ ℙ^∞`.
- For `m = 1`, `V_1 = 𝔾_m/μ_ℓ ≅ 𝔾_m` by the `ℓ`-th power map, in agreement with `O(−ℓ)` on a point.
- For `n = 2`, `Σ_2 = μ_2` when `2` is invertible, and the model of target 5 for the sign
  representation agrees with the lens space model of target 3 by §4.2 target 4; the permutation
  representation is the sum of the trivial and the sign representations.
- Target 1 over a non-regular base is not asserted: `Pic` is not `𝔸¹`-invariant there.

### Examples

`B_gm μ_2` over a field of characteristic not `2` is the colimit of `(𝔸^m − 0)/±1`, and
`Hom_{H(k)}(Spec k, B_gm μ_2) = k^×/k^{×2}`.

### Dependencies

Layers 1, 2 and 3; SchemeAndStackFoundations for torsors, quotients by free actions, projective
bundles and Grassmannians.

## Layer 5: Motivic cohomology of motivic spaces

`k` is a perfect field and `R` a commutative ring. `DM` is the triangulated category
`DM_eff(k, R)` of MotivesAndAlgebraicCycles, with Tate objects `R(q)` for `q ≥ 0`. In this layer
motivic spaces over `k` are simplicial presheaves on `Sm/k`, the separated smooth `k`-schemes of
finite type, which is the category `Sm k` on which MotivesAndAlgebraicCycles builds presheaves with
transfers, and `H(k)`, `H•(k)` are `H(Sm/k)`, `H•(Sm/k)`. Restriction along `Sm/k ⊂ Sm/Spec k`
identifies them with `H(Spec k)` and `H•(Spec k)`: every smooth `k`-scheme of finite type has a
Zariski cover by affine schemes whose finite intersections are separated, so Nisnevich-local and
`𝔸¹`-local objects are determined by their values on `Sm/k`.

### 5.1 The motive of a motivic space

Targets.

1. *Free presheaves with transfers.* The functor `R_tr : Sm/k → PST(k, R)` preserves finite
   coproducts, so by §0.3 targets 4 and 9 it extends to an adjunction `R_tr ⊣ u` between
   `s·rad(Sm/k)` and simplicial presheaves with transfers, where `u` forgets transfers. It is a
   Quillen adjunction for the global, Nisnevich-local and `𝔸¹`-local structures, and `R_tr`
   preserves global weak equivalences between simplicial objects of `(Sm/k)^ind`
   (Haesemeyer–Weibel, Example 12.28 for the adjunction, Remark 12.69.3 for the local structures,
   and Corollary 12.33 with Example 12.33.1 for the preservation).
2. *The motive.* For a simplicial presheaf `X` on `Sm/k`, `M(X)` is the image in `DM` of the
   normalized chain complex of `R_tr(L^res X)`. For pointed `X`, the reduced motive `M̃(X)` is the
   image of the cokernel of `R_tr(L^res pt) → R_tr(L^res X)`, so `M(X) = M̃(X) ⊕ R` and
   `M̃(X_+) = M(X)`. For a smooth scheme this is the motive of MotivesAndAlgebraicCycles.
3. *Invariance.* `M` and `M̃` send `𝔸¹`-weak equivalences to isomorphisms and so factor through
   `H(k)` and `H•(k)`; they send cofibre sequences to distinguished triangles and coproducts to
   direct sums.
4. *Homotopy category with transfers.* The homotopy category of the `𝔸¹`-local structure on
   simplicial presheaves with transfers is equivalent, by sheafification and the Dold–Kan
   correspondence, to the full subcategory of `DM` on the objects represented by `𝔸¹`-local
   complexes of Nisnevich sheaves with transfers whose cohomology sheaves vanish in positive
   cohomological degrees (Haesemeyer–Weibel, Corollary 12.69).
5. *Suspensions.* `M̃(S¹_s ∧ X) ≅ M̃(X)[1]`, `M̃(S¹_t ∧ X) ≅ M̃(X)(1)[1]` and
   `M̃(T ∧ X) ≅ M̃(X)(1)[2]`; in particular `M̃(S^{p,q}) = R(q)[p]`.
6. *Products.* For pointed simplicial presheaves `X`, `Y`, `M̃(X ∧ Y) ≅ M̃(X) ⊗ M̃(Y)`,
   compatibly with the associativity and symmetry constraints.
7. *Thom spaces and purity.* For a closed immersion `Z → X` of smooth schemes of codimension `c`,
   `M̃(X/(X − Z))` is the relative motive of MotivesAndAlgebraicCycles and the purity isomorphism
   of §3.2 induces its isomorphism `M̃(X/(X − Z)) ≅ M(Z)(c)[2c]`.

*Needs:* §§0.3, 0.4, 1.3, 2.1, 2.3, 3.2; MotivesAndAlgebraicCycles §4.1,
MotivesAndAlgebraicCycles §4.2, MotivesAndAlgebraicCycles §4.3, MotivesAndAlgebraicCycles §4.4,
MotivesAndAlgebraicCycles §4.5, MotivesAndAlgebraicCycles §4.6, MotivesAndAlgebraicCycles §4.12,
MotivesAndAlgebraicCycles §4.13; Mathlib `CategoryTheory.Abelian.DoldKan.equivalence`.

**Checks.**

- `M̃(S⁰) = R`, `M̃(𝔾_m, 1) = R(1)[1]` and `M̃(ℙ¹, ∞) = R(1)[2]`, consistent with
  `(ℙ¹, ∞) ≅ S¹_s ∧ 𝔾_m`.
- For a finite group `G` regarded as a constant group scheme, with `BG` the simplicial
  classifying space, `M(BG)` is `M(Spec k)` tensored with the complex computing the homology of
  `G` with coefficients in `R`, since `BG` is in each degree a finite disjoint union of copies of
  `Spec k`.
- `R_tr` does not preserve global weak equivalences of arbitrary simplicial presheaves; target 2
  uses the resolution `L^res` for that reason.

### 5.2 Eilenberg–MacLane spaces and representability of motivic cohomology

Targets.

1. *Definition.* For `p ≥ q ≥ 0`, the motivic Eilenberg–MacLane space `K(R(q), p)` is the pointed
   simplicial sheaf `u Γ(R(q)[p])`, where `R(q)[p]` is represented by the complex
   `C_* R_tr(𝔾_m^{∧q})[p − q]` concentrated in non-negative homological degrees, `Γ` is the
   Dold–Kan functor and `u` forgets transfers (Haesemeyer–Weibel, §13.1). It is a simplicial sheaf
   of `R`-modules, so a commutative group object.
2. *Locality.* A Nisnevich-local fibrant replacement of `K(R(q), p)` is `𝔸¹`-local
   (Haesemeyer–Weibel, Remark 12.69.2, with Corollary 12.69). This uses that the cohomology
   sheaves of `R(q)` are strictly homotopy invariant over the perfect field `k`. The presheaf
   `K(R(q), p)` itself does not have the Brown–Gersten property in general.
3. *Representability.* For a smooth `k`-scheme `X` and `p ≥ q ≥ 0`,
   `Hom_{H•(k)}(X_+, K(R(q), p)) ≅ H^{p,q}(X, R)`, the motivic cohomology of
   MotivesAndAlgebraicCycles, naturally in `X` (Haesemeyer–Weibel, Example 12.69.1; Voevodsky,
   Reduced power operations, §2).
4. *Reduced motivic cohomology.* For a pointed simplicial presheaf `X` and integers `p`, `q` with
   `q ≥ 0`, define `H̃^{p,q}(X, R) = Hom_DM(M̃(X), R(q)[p])`, and `H^{p,q}(X, R) = H̃^{p,q}(X_+, R)`
   for unpointed `X`. For `p ≥ q` there is a natural isomorphism
   `H̃^{p,q}(X, R) ≅ Hom_{H•(k)}(X, K(R(q), p))` (Haesemeyer–Weibel, Example 12.69.1; their
   Definition 13.1 takes the right-hand side as the definition). The proof is the derived
   adjunction of §5.1 target 1 with §5.1 target 4.
5. *Loop spaces.* `Ω_s K(R(q), p + 1) ≅ K(R(q), p)` in `H•(k)` for `p ≥ q`, and
   `Ω_t K(R(q + 1), p + 1) ≅ K(R(q), p)`; the first is `u(M[1]) ≅ B(uM)` (Haesemeyer–Weibel, the
   paragraph after (12.70)) and the second is the cancellation theorem.
6. *The model `K_n`.* The sheaf `K_{n,R} = u(R_tr(𝔸ⁿ)/R_tr(𝔸ⁿ − 0))`, pointed by zero, maps to
   `K(R(n), 2n)` by an `𝔸¹`-weak equivalence, compatibly with the products
   `K_{m,R} ∧ K_{n,R} → K_{m+n,R}` induced by `𝔸^m × 𝔸ⁿ = 𝔸^{m+n}` (Voevodsky, Reduced power
   operations, Theorem 2.1).
7. *Weight one.* `K(ℤ(1), 2) ≅ ℙ^∞` and `K(ℤ(1), 1) ≅ 𝔾_m` in `H•(k)` (Haesemeyer–Weibel,
   Examples 13.2.1 and 13.2.2).
8. *Operations.* The natural transformations `H̃^{p,q}(−, R) → H̃^{p′,q′}(−, R′)` of functors on
   `H•(k)`, for `p ≥ q`, are in bijection with `H̃^{p′,q′}(K(R(q), p), R′)` (Haesemeyer–Weibel,
   Lemma 13.2).

*Needs:* §§1.2, 1.3, 2.1, 2.3, 4.3, 5.1; MotivesAndAlgebraicCycles §4.4,
MotivesAndAlgebraicCycles §4.5, MotivesAndAlgebraicCycles §4.6, MotivesAndAlgebraicCycles §4.9;
Mathlib `CategoryTheory.Abelian.DoldKan.equivalence`.

**Checks.**

- `K(R(0), 0)` is the constant sheaf `R`, and target 3 gives `H^{0,0}(X, R) = R^{π_0(X)}`.
- `Hom_{H•(k)}(X_+, 𝔾_m) = O(X)^× = H^{1,1}(X, ℤ)` and
  `Hom_{H•(k)}(X_+, ℙ^∞) = Pic(X) = H^{2,1}(X, ℤ)`, in agreement with §2.1 target 6 and §4.3 target
  1 and with the weight one computation of MotivesAndAlgebraicCycles.
- The restriction `p ≥ q` in target 1 is necessary for a space-level statement: `R(q)[p]` with
  `p < q` is not represented by a connective complex, and `H^{p,q}` for `p < q` is seen only after
  `S¹_s`-suspension, as `H̃^{p+n,q}(S^n_s ∧ X_+)` with `n ≥ q − p` (§5.3 target 3). Suspension by
  `S¹_t` does not help, since it raises `p` and `q` together.

### 5.3 Reduced cohomology, cofibre sequences and suspension isomorphisms

Targets.

1. *Long exact sequences.* A cofibre sequence `X → Y → Z` of pointed simplicial presheaves gives
   a long exact sequence
   `⋯ → H̃^{p,q}(Z) → H̃^{p,q}(Y) → H̃^{p,q}(X) → H̃^{p+1,q}(Z) → ⋯`. An elementary distinguished
   square gives a Mayer–Vietoris sequence, and `H̃^{*,*}(⋁ X_i) = ∏ H̃^{*,*}(X_i)`.
2. *Products.* The pairings `R(q) ⊗ R(q′) → R(q + q′)` and §5.1 target 6 give external products
   `H̃^{p,q}(X) ⊗ H̃^{p′,q′}(Y) → H̃^{p+p′,q+q′}(X ∧ Y)`. With the diagonal they make
   `H̃^{*,*}(X, R)` an associative ring without unit and `H^{*,*}(X, R)` a unital one, graded
   commutative with respect to the first grading: `ab = (−1)^{pp′} ba`. `H̃^{*,*}(X, R)` is a
   module over `H^{*,*}(k, R)` (Voevodsky, Reduced power operations, Theorem 2.2 and Corollary
   2.3).
3. *Suspension isomorphisms.* Let `σ_s ∈ H̃^{1,0}(S¹_s, ℤ)` and `σ_t ∈ H̃^{1,1}(S¹_t, ℤ)` be the
   canonical generators, the second being the class of the coordinate function of `𝔾_m`. External
   product with them gives isomorphisms
   `H̃^{p,q}(X, R) → H̃^{p+1,q}(S¹_s ∧ X, R)` and `H̃^{p,q}(X, R) → H̃^{p+1,q+1}(S¹_t ∧ X, R)` for
   every pointed simplicial presheaf `X` and all `p` and `q ≥ 0` (Voevodsky, Reduced power
   operations, Theorem 2.4). The first is §5.1 target 5; the second is §5.1 target 5 with the
   cancellation theorem `Hom_DM(A(1), B(1)) = Hom_DM(A, B)`. Their composite is the `T`-suspension
   isomorphism `H̃^{p,q}(X) ≅ H̃^{p+2,q+1}(T ∧ X)`.
4. *Vanishing.* For a smooth scheme `X`, `H^{p,q}(X, R) = 0` when `p > q + dim X` or `p > 2q`. For
   a smooth `X` and a closed subscheme `Z` everywhere of codimension at least `c`,
   `H̃^{p,q}(X/(X − Z), R) = 0` for `q < c` (Voevodsky, Reduced power operations, Lemma 3.6).
5. *Bistable operations.* A family of natural transformations
   `H̃^{p,q}(−, R) → H̃^{p+a,q+b}(−, R′)`, for all `p`, `q`, commuting with both suspension
   isomorphisms is determined by, and can be constructed from, its components with `p ≥ q` large;
   the precise statement is the bijection of Voevodsky, Reduced power operations, Proposition 2.7.
6. *Change of coefficients and base.* A ring map `R → R′` and an extension of perfect fields
   induce maps of reduced cohomology compatible with products and suspension isomorphisms, and a
   short exact sequence of coefficient modules gives a Bockstein long exact sequence.
7. *Sequential colimits.* For a sequence `X_0 → X_1 → ⋯` of maps of pointed simplicial presheaves
   on `Sm/k` with colimit `X_∞`, and integers `p`, `q` with `q ≥ 0`, there is a natural short exact
   sequence `0 → lim¹_m H̃^{p−1,q}(X_m, R) → H̃^{p,q}(X_∞, R) → lim_m H̃^{p,q}(X_m, R) → 0`. In
   particular `H̃^{p,q}(X_∞, R) = lim_m H̃^{p,q}(X_m, R)` when the restriction maps
   `H̃^{p−1,q}(X_{m+1}, R) → H̃^{p−1,q}(X_m, R)` are surjective (Voevodsky, Reduced power
   operations, Corollary 6.2 and its proof). A sequential colimit of simplicial sets is a homotopy
   colimit, so by §5.1 target 3 `M̃(X_∞)` is the cone of the map `⊕ M̃(X_m) → ⊕ M̃(X_m)` that is
   the identity minus the transition maps, and `Hom_DM(−, R(q)[p])` turns this triangle into the
   sequence; surjective restriction maps make the `lim¹` term vanish.

*Needs:* §§2.3, 5.1, 5.2; MotivesAndAlgebraicCycles §4.4, MotivesAndAlgebraicCycles §4.6,
MotivesAndAlgebraicCycles §4.9, MotivesAndAlgebraicCycles §4.12.

**Checks.**

- `H̃^{p,q}(S^{a,b}, R) = H^{p−a,q−b}(k, R)`; in particular `H̃^{2,1}(ℙ¹, ℤ) = H^{0,0}(k, ℤ) = ℤ` and
  `H̃^{1,1}(𝔾_m, ℤ) = ℤ`, generated by `σ_t`.
- `H^{1,1}(𝔾_m, ℤ) = k^× ⊕ ℤ = O(𝔾_m)^×`, the unreduced group, splits as `H^{1,1}(k) ⊕ H̃^{1,1}`.
- Graded commutativity involves only `p`: for `a, b ∈ H^{1,1}(k, ℤ) = k^×` the products in
  `H^{2,2}(k, ℤ)` satisfy `ab = −ba`, matching the relation `{a, b} = −{b, a}` of Milnor K-theory.

### 5.4 The Thom isomorphism and Chern classes

`X` is a smooth `k`-scheme and coefficients are in `ℤ` unless stated; all statements hold with
coefficients `R` by change of coefficients.

Targets.

1. *First Chern class.* For a line bundle `L` on `X`, `c_1(L) ∈ H^{2,1}(X, ℤ)` is its class under
   `Pic(X) ≅ H^{2,1}(X, ℤ)`, equivalently the pullback of the universal class along the classifying
   map `X → ℙ^∞ ≅ K(ℤ(1), 2)`. It is additive: `c_1(L ⊗ L′) = c_1(L) + c_1(L′)`.
2. *Projective bundle theorem.* For a vector bundle `E` of rank `d` on `X` and
   `σ = c_1(O(−1)) ∈ H^{2,1}(ℙ(E), ℤ)`, the classes `1, σ, …, σ^{d−1}` are a basis of
   `H^{*,*}(ℙ(E), ℤ)` as a module over `H^{*,*}(X, ℤ)` (Voevodsky, Reduced power operations,
   Theorem 4.1). Consequently `H^{*,*}(ℙ^∞ × X) = H^{*,*}(X)[[σ]]` in the bigraded sense: in each
   bidegree only finitely many powers of `σ` contribute. The passage to the colimit
   `ℙ^∞ × X = colim_m ℙ^m × X` is §5.3 target 7, whose `lim¹` term vanishes because the restriction
   maps `H^{*,*}(ℙ^{m+1} × X) → H^{*,*}(ℙ^m × X)` send `σ` to `σ` and are therefore surjective.
3. *Chern classes.* There are unique classes `c_i(E) ∈ H^{2i,i}(X, ℤ)`, natural in `X`, with
   `c_0 = 1`, `c_1` of a line bundle as in target 1, `c_i(E) = 0` for `i` above the rank, and the
   Whitney formula `c(E) = c(E′) c(E″)` for short exact sequences. Existence is Grothendieck's
   construction from target 2; uniqueness is the splitting principle, also from target 2.
4. *Thom class.* For `E` of rank `d` there is a unique class `t_E ∈ H̃^{2d,d}(Th(E), ℤ)` whose
   image under `ℙ(E ⊕ O)_+ → ℙ(E ⊕ O)/ℙ(E) ≅ Th(E)` has the form
   `(−σ)^d + Σ_{i<d} a_i σ^i` with `a_i ∈ H^{2(d−i),d−i}(X)`. It is natural for pullback,
   multiplicative, `t_{E × E′} = t_E ∧ t_{E′}` under §3.1 target 2, and for the trivial bundle of
   rank `d` it is the `d`-fold `T`-suspension of `1` (Voevodsky, Reduced power operations, §4,
   Lemma 4.2). Consequently its pullback along a closed point `Spec κ(x) → X`, a morphism of
   smooth `k`-schemes because `k` is perfect, is the suspension class of
   `H̃^{2d,d}(T^{∧d} ∧ Spec κ(x)_+, ℤ)`. For connected `X`, a class of `H̃^{2d,d}(Th(E), ℤ)` whose
   restriction to a non-empty open subset of `X` trivializing `E` is the suspension class equals
   `t_E` (Voevodsky, Reduced power operations, Corollary 4.4, stated there with the generic
   point): by target 5 the class is `a · t_E` with `a ∈ H^{0,0}(X, ℤ) = ℤ`, and `a` is detected
   on any non-empty open subset.
5. *Thom isomorphism.* For every pointed simplicial presheaf `F`, the map `a ↦ a · t_E`, defined
   through the Thom diagonal of §3.1 target 5, is an isomorphism
   `H̃^{*,*}(F ∧ X_+) → H̃^{*+2d,*+d}(F ∧ Th(E))` (Voevodsky, Reduced power operations, Proposition
   4.3).
6. *Euler class.* The Euler class `e(E) ∈ H^{2d,d}(X, ℤ)` is the restriction of `t_E` along the
   zero section `X_+ → Th(E)`. Then `e(L) = c_1(L)` for a line bundle,
   `e(E ⊕ E′) = e(E) e(E′)` (Voevodsky, Reduced power operations, Lemmas 4.5 and 4.6), and
   `e(E) = c_d(E)`. The last follows from the first two: pull back to the flag bundle, where the
   map on cohomology is injective by target 2 and `E` has a filtration with line bundle
   quotients, then to a torsor under a vector bundle over the flag bundle on which the
   filtration splits, which is an `𝔸¹`-weak equivalence by §2.1 target 5.
7. *Gysin sequence.* For a smooth closed `Z ⊂ X` of codimension `c`, purity (§3.2) and target 5
   give the long exact sequence
   `⋯ → H^{p−2c,q−c}(Z) → H^{p,q}(X) → H^{p,q}(X − Z) → H^{p−2c+1,q−c}(Z) → ⋯`, and the composite
   `H^{p−2c,q−c}(Z) → H^{p,q}(X) → H^{p,q}(Z)` is multiplication by `e(N_{X,Z})`. The sequence
   agrees with the one induced by the Gysin triangle of MotivesAndAlgebraicCycles.
8. *Sphere bundle sequence.* For `E` of rank `d`, the cofibre sequence of §3.1 target 4 and target
   5 give `⋯ → H^{p−2d,q−d}(X) → H^{p,q}(X) → H^{p,q}(E − z(X)) → ⋯` with first map multiplication
   by `e(E)`. For `E = O(−ℓ)` on `ℙ^∞` the cofibre sequence of §4.3 target 4 gives the same
   sequence, because `H^{*,*}(ℙ^∞)` and `H̃^{*,*}(Th(O(−ℓ)_{ℙ^∞}))` are the limits of the
   corresponding groups for the `ℙ^m` (§5.3 target 7, the restriction maps being surjective by
   target 2 and the Thom isomorphism); it computes the additive structure of
   `H^{*,*}(B_gm μ_ℓ, R)` from multiplication by `ℓσ` on `H^{*,*}(k, R)[[σ]]`.

*Needs:* §§3.1, 3.2, 4.3, 5.1, 5.2, 5.3; MotivesAndAlgebraicCycles §4.12,
MotivesAndAlgebraicCycles §4.13; SchemeAndStackFoundations §5.4.

**Checks.**

- For the trivial bundle of rank `d`, `Th(E) = T^{∧d} ∧ X_+`, `t_E` is the suspension class and
  target 5 is the `d`-fold `T`-suspension isomorphism; `e(E) = 0` for `d ≥ 1`, in agreement with
  `c_d(O^d) = 0`.
- On `ℙⁿ` the class `σ = c_1(O(−1))` satisfies `σ^{n+1} = 0` and `σⁿ ≠ 0`, and
  `H^{*,*}(ℙⁿ) = H^{*,*}(k)[σ]/(σ^{n+1})`.
- With coefficients `ℤ/ℓ`, multiplication by `ℓσ` is zero, so target 8 gives short exact sequences
  and `H^{*,*}(B_gm μ_ℓ, ℤ/ℓ)` is free over `H^{*,*}(k, ℤ/ℓ)[[σ]]` on two generators, of bidegrees
  `(0, 0)` and `(1, 1)`. With coefficients `ℤ`, `H^{2i,i}(B_gm μ_ℓ, ℤ) = ℤ/ℓ` for `i ≥ 1`, because
  `H^{2i,i}(ℙ^∞, ℤ) = ℤ σ^i` and `H^{2i−1,i−1}(ℙ^∞, ℤ) = 0`.
- For a rank zero bundle `t_E = 1` and `e(E) = 1`.

### Examples

`H^{*,*}(ℙ^∞, R) = H^{*,*}(k, R)[[σ]]` with `σ` in bidegree `(2, 1)`;
`H̃^{*,*}(Th(E)) ≅ H^{*−2d,*−d}(X)` for every rank `d` bundle; for a smooth hypersurface `Z ⊂ ℙⁿ`
of degree `m` the Gysin composite `H^{p,q}(Z) → H^{p+2,q+1}(ℙⁿ) → H^{p+2,q+1}(Z)` is multiplication
by `c_1(O(m)|_Z) = −m σ|_Z`.

### Dependencies

Layers 0 to 4; MotivesAndAlgebraicCycles for finite correspondences, presheaves with transfers,
Tate complexes, strict homotopy invariance, `DM_eff`, cancellation, projective bundles and Gysin
triangles.

## Downstream consumers

The MotivicSteenrodOperations roadmap constructs the reduced power operations from the lens space
model and symmetric group models of §4.3, the Thom isomorphism and Euler classes of §5.4, the
suspension isomorphisms of §5.3 and the Eilenberg–MacLane spaces of §5.2, and uses the radditive
presheaves on normal schemes and the `Δ̄`-closed and weakly `Δ̄`-closed classes of §§0.3, 0.4,
1.2 and 2.1 to prove that symmetric powers preserve `𝔸¹`-weak equivalences.

## Scope and ownership

This roadmap owns: the projective model structure on simplicial presheaves as an instance of the
diagram structure, with its simplicial structure, split objects and the resolution `L_*`; radditive
presheaves and their model structure; `Δ̄`-closed classes; the left Bousfield localizations of these
model categories at a set of maps, with their fibrations between local objects and the `Δ̄`-closure
of their local equivalences; the Nisnevich-local and `𝔸¹`-local model structures on
simplicial presheaves, radditive presheaves and sheaves over the admissible categories of schemes,
and the categories `H_s`, `H(S)`, `H•(S)`; the singular functor; smash products and motivic spheres;
base change functors; Thom spaces, homotopy purity and the blow-up square; simplicial, étale and
geometric classifying spaces with the models of §4.3; the motive of a motivic space, motivic
Eilenberg–MacLane spaces, reduced motivic cohomology of pointed motivic spaces with its products,
suspension isomorphisms, Thom isomorphism, Chern and Euler classes.

The following belong elsewhere.

- Model structures on general diagram categories, induced model structures, Quillen functors,
  properness and Smith's theorem: ModelCategoryTheory.
- Left Bousfield localization of a left proper combinatorial simplicial model category, with its
  local objects and local equivalences, its universal property and its homotopy category:
  ModelCategoryTheory, Part BousfieldLocalization. §0.5 applies it. The diagonal lemma for
  bisimplicial sets: ModelCategoryTheory, Part KanQuillen §1.4.3.
- Already in the library: the mapping space `Map(X, Y)` of simplicial presheaves, Mathlib's
  `CategoryTheory.Enriched.FunctorCategory.enrichedHom`.
- The ∞-categories of motivic spaces `H(S)` and `H•(S)` of MotivicHomotopyAndCobordismDictionary
  §§3.2 and 3.3, with the spheres, Thom spaces, infinite Grassmannians, `𝔸¹`-homotopy sheaves and
  `𝔸¹`-rigid schemes of its Layers 4 and 5: MotivicHomotopyAndCobordismDictionary. This roadmap
  owns the model-categorical construction of Layers 0 to 2 and the homotopy categories it gives,
  the form MotivicSteenrodOperations needs for its radditive presheaves and `Δ̄`-closed classes.
  The statements both roadmaps make (§2.1 target 6, §2.2 target 5, §2.3 target 5, §2.4, §3.1
  targets 2 and 3, §4.3 targets 1 and 2 here) are stated here in their model-categorical form and
  proved from Layers 1 and 2; the two forms are compared through Robalo's theorem, which a Check
  of MotivicHomotopyAndCobordismDictionary §3.2 cites.
- The Kan–Quillen model structure and its properness: GeneralizedCohomology.
- The Nisnevich topology, distinguished squares, henselian points, cohomological dimension:
  SchemeAndStackFoundations.
- Finite correspondences, presheaves with transfers, the Suslin complex, `DM_eff`, the cancellation
  theorem, motivic cohomology of smooth schemes and its comparison with Chow groups:
  MotivesAndAlgebraicCycles.
- Representability of algebraic K-theory by `ℤ × Gr` and operations on K-theory:
  SchemeKTheoryOperations. Its §6.9 constructs, over a regular Noetherian separated base `S` of
  finite Krull dimension, the pointed `𝔸¹`-homotopy category and the infinite Grassmannian `Gr`
  itself, takes nothing from this roadmap, and owns that construction over such a base. Its
  category, the localization of pointed simplicial Nisnevich sheaves on `Sm/S` at the `𝔸¹`-weak
  equivalences, is equivalent to `H•(S)` of §2.3 by §2.1 target 3, and its `Gr` is the colimit
  over `n` of the Grassmannians `Gr(n, ∞)` of §4.3 target 2. This roadmap states the
  construction for every Noetherian `S` of finite Krull dimension, and for simplicial presheaves
  and radditive presheaves, which §6.9 does not.
- Cohomology operations, the motivic Steenrod algebra and symmetric powers of motives:
  MotivicSteenrodOperations.
- Stable motivic homotopy theory, `ℙ¹`-spectra and the six operations are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory`, `weakEquivalences`, `fibrations`, `cofibrations`,
  `MorphismProperty.functorCategory`: the vocabulary in which every model structure here is stated.
- `SSet.modelCategoryQuillen.I`, `SSet.modelCategoryQuillen.J` and the fibrations and cofibrations
  of simplicial sets they generate.
- `CategoryTheory.Enriched.FunctorCategory.enrichedHom SSet X Y`, the mapping space `Map(X, Y)`
  of §0.1 target 2, and the simplicial category structure on `SimplicialObject D`.
- `SimplicialObject.Splitting`, `CategoryTheory.nerve`,
  `CategoryTheory.Abelian.DoldKan.equivalence`.
- `Limits.PreservesFiniteProducts` as the definition of a radditive presheaf.
- `ObjectProperty.isLocal`, `MorphismProperty.isLocal` and the Bousfield localization vocabulary of
  `Mathlib/CategoryTheory/Localization/Bousfield.lean` for §0.5 target 7.
- `CategoryTheory.SmallObject.relativeCellComplexιObj`: the left map of the factorization of the
  small object argument is a relative cell complex, for §0.5 target 3.
- `AlgebraicGeometry.Smooth`, `Etale`, `IsOpenImmersion`, `AffineSpace`, and
  `MorphismProperty.Over` for the category `Sm/S`.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.Scheme.IsNisnevichCovering`, `nisnevichTopology`,
  `ElementaryDistinguishedSquare` with its Zariski and pullback constructions.
- `SSet.modelCategoryQuillen.weakEquivalence_iff` and the weak equivalences of simplicial sets it
  describes.
- `TauCeti.AlgebraicGeometry.totalSpaceScheme`, the total space `Spec_X (Sym E^∨)` of a finite
  locally free sheaf `E`, used for vector bundles in §§2.1 and 4.3;
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, the vanishing of
  higher cohomology of a quasi-coherent sheaf on an affine scheme, used in §2.1;
  `Module.Grassmannian.scheme`, the Grassmannian scheme, used in §4.3.

### From TauCetiRoadmap.ModelCategoryTheory, Part ModelCategories

- §6.1: the projective model structure on `D ⥤ M` for an accessible model category `M`, its
  generators `D(d, −) · i` and inherited properness. §6.2: the Quillen adjunction of left Kan
  extension and restriction.
- §5.1: induced model structures along an adjunction, used for radditive presheaves.
- §4.1: combinatorial model categories, used for §§0.1 and 0.5.
- §§2.1, 2.2, 3.2, 3.3: Quillen adjunctions and equivalences, homotopy cocartesian squares,
  properness.

### From TauCetiRoadmap.ModelCategoryTheory, Part BousfieldLocalization

- §1.1.1: local objects and local equivalences in a simplicial model category, unchanged when a set
  of maps is replaced by cofibrations between cofibrant objects, and a local equivalence between
  local objects is a weak equivalence. §1.1.2: for a left proper simplicial model category, a
  cofibration is a local equivalence exactly when it induces trivial Kan fibrations of mapping
  spaces into the fibrant local objects. §1.1.3: a fibrant object is local exactly when it has the
  right lifting property against the pushout-products of the maps of the set with the boundary
  inclusions.
- §2.1.1: for a left proper combinatorial simplicial model category and a small set of cofibrations,
  the localized model structure, with the same cofibrations, the local equivalences as weak
  equivalences and the fibrant local objects as fibrant objects, combinatorial, simplicial and left
  proper. §2.1.3: its identity functor from the original structure is left Quillen. §2.2.1: a
  Quillen adjunction out of the original structure is one out of the localization exactly when its
  left derived functor inverts the set. §2.2.3: the homotopy category of the localization is the
  full subcategory of local objects, reflective in the original homotopy category.
- Used for §0.5 targets 1 to 4 and 7, and through them in Layers 1 and 2.

### From TauCetiRoadmap.ModelCategoryTheory, Part WeakFactorizationSystems

- §2.1.1: a small set of maps in a locally presentable category admits the small object argument,
  so that Mathlib's `CategoryTheory.SmallObject.relativeCellComplexιObj` makes the left map of its
  factorization a relative cell complex; used for the local replacement of §0.5 target 3.

### From TauCetiRoadmap.ModelCategoryTheory, Part KanQuillen

- §1.4.3: a map of bisimplicial sets that is a weak homotopy equivalence in each simplicial degree
  induces a weak homotopy equivalence of diagonals, used for §0.2 target 4 and §0.4 target 1.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.1: the Kan–Quillen model structure on `SSet` and the pointed version. §2.12: its properness.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §2.12, §2.13, §2.14: Nisnevich coverings, elementary distinguished squares with the sheaf
  criterion, Nisnevich points, cohomological dimension at most the Krull dimension, and the
  Brown–Gersten vanishing statement. §0.12: henselization.
- §1.15, §2.3, §1.17: torsors, their classes in `H¹`, and quotients by free actions.
- §5.4, §5.5: projective bundles, normal bundles and deformation to the normal cone. §2.6: the
  vanishing of higher quasi-coherent cohomology on affine schemes, through Tau Ceti's
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, used with §2.3 for
  the triviality of torsors under vector bundles over affine bases. §4.14: the Grassmannians
  `Gr(n, m)`.

### From TauCetiRoadmap.MotivesAndAlgebraicCycles

- §§4.1 to 4.3: finite correspondences, `PST k R`, `Rtr`, Nisnevich sheaves with transfers.
- §§4.4 to 4.6: Suslin complexes, `R(q)`, motivic cohomology `H^{p,q}(X, R)`, strict homotopy
  invariance over a perfect field, `DM_eff(k, R)` and `M(X)`.
- §4.9: cancellation. §4.12: projective bundle formula. §4.13: Gysin triangles and purity for
  motives.

## References

- F. Morel and V. Voevodsky, *`𝔸¹`-homotopy theory of schemes*, Publ. Math. IHÉS 90 (1999),
  45–143. Cited by section and by the result number within the section.
- C. Haesemeyer and C. Weibel, *The Norm Residue Theorem in Motivic Cohomology*, Annals of
  Mathematics Studies 200, Princeton University Press, 2019. Chapter 12 and §13.1; numbers are
  those of the authors' version of 27 June 2018.
- V. Voevodsky, *Reduced power operations in motivic cohomology*, Publ. Math. IHÉS 98 (2003),
  1–57; arXiv:math/0107109. Sections 2, 3, 4 and 6; numbers are those of the arXiv version.
- V. Voevodsky, *Simplicial radditive functors*, J. K-Theory 5 (2010), 201–244; arXiv:0805.4434.
  The source of §§0.3 and 0.4, cited through Haesemeyer–Weibel's Chapter 12 except for
  Definitions 2.2 and 2.18, Proposition 2.21, Corollary 2.22 and Theorem 3.51, whose numbers are
  those of the arXiv version.
- C. Barwick, *On left and right model categories and left and right Bousfield localizations*,
  Homology Homotopy Appl. 12 (2010), 245–320; arXiv:0708.2067. Theorem 2.11 of version 2 of the
  arXiv text, which is titled *On (enriched) left Bousfield localizations of model categories*.
- J. Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press,
  2009. Appendix A.3.7.
- B. Blander, *Local projective model structures on simplicial presheaves*, K-Theory 24 (2001),
  283–301.
- P. Hirschhorn, *Model Categories and Their Localizations*, Mathematical Surveys and Monographs
  99, American Mathematical Society, 2003. Chapters 3, 4, 11 and 12.
- D. Quillen, *Homotopical Algebra*, Lecture Notes in Mathematics 43, Springer, 1967. Chapter II
  §4.
- J. F. Jardine, *Simplicial presheaves*, J. Pure Appl. Algebra 47 (1987), 35–87.
- K. S. Brown and S. M. Gersten, *Algebraic K-theory as generalized sheaf cohomology*, Lecture
  Notes in Mathematics 341, Springer, 1973, 266–292.
- C. Mazza, V. Voevodsky and C. Weibel, *Lecture Notes on Motivic Cohomology*, Clay Mathematics
  Monographs 2, American Mathematical Society, 2006.
