# Roadmap: Krull-Schmidt categories and Auslander-Reiten theory of Artin algebras

**Summary.** An **Artin algebra** is an algebra `A` over a commutative Artinian ring `R` that is
finitely generated as an `R`-module. Finite-dimensional algebras over a field are the case `R = k`,
while `ℤ/p²ℤ` is an Artin algebra that is not an algebra over a field. This roadmap develops the
Auslander-Reiten theory of `mod A`, the finitely generated left `A`-modules, stating its
categorical results for general preadditive, additive or exact categories.

The basic objects are **Krull-Schmidt categories**, in which every object is a finite direct sum of
objects with local endomorphism rings, uniquely up to reordering and isomorphism. Every
idempotent-complete `R`-linear category with finite biproducts and finitely generated
Hom-modules is Krull-Schmidt, and so is `mod A`.

The first main theorem concerns almost-split sequences. A short exact sequence with
indecomposable end terms is **almost split** exactly when its class is nonzero but dies under
pushout along every map out of its first term that is not a split monomorphism. Every
indecomposable `M` in `mod A` that is not projective ends such a sequence `0 → τ M → Y → M → 0`,
unique up to isomorphism, and every indecomposable that is not injective starts one. Here
`τ M = D_R (Tr M)` is the transpose of a minimal projective presentation followed by the Matlis
dual `D_R`.

The roadmap obtains this from a theorem on exact categories, additive categories with a
distinguished class of short exact sequences. If such a category is Krull-Schmidt and `R`-linear,
with finitely generated Hom-modules and every `Ext¹` of finite length over `R`, almost-split
sequences end at every indecomposable non-projective object and start at every indecomposable
non-injective one exactly when it has an Auslander-Reiten duality. This is an equivalence `τ` of
two quotient categories with natural isomorphisms `Ext¹(Z, X) ≅ D_R Hom(X, τ Z)`, morphisms taken
in the quotient.

The second group of theorems concerns **representation-finite** algebras, with finitely many
isomorphism classes of indecomposable modules. These classes are the vertices of the Auslander-Reiten
quiver, whose arrows record the irreducible maps between them. **Auslander's theorem**: if
`A` is connected (`0` and `1` are its only central idempotents) and the modules in one connected
component of its quiver have bounded length, then that component is the whole quiver and `A` is
representation-finite. The roadmap also proves the first Brauer-Thrall conjecture: if all
indecomposables have bounded length, `A` is representation-finite.

The third main theorem, the **Auslander correspondence**, starts from an **additive generator** of
`mod A`: a module `M` of which every finitely generated module is a direct summand of a finite sum
of copies. One exists exactly when `A` is representation-finite. The dominant dimension of an Artin
algebra counts the initial terms of its minimal injective coresolution that are projective, and an
**Auslander algebra** is an Artin algebra of global dimension at most two and dominant dimension at
least two. For an additive generator `M`, `End_A(M)` is an Auslander algebra, and every Auslander
algebra arises in this way up to `R`-algebra isomorphism. On Morita classes this is a bijection from
representation-finite Artin `R`-algebras onto Auslander algebras over `R`. For `B = k[ε]/(ε²)`,
`End_B(B ⊕ k)` is a five-dimensional Auslander algebra.

It is the additive-generator case of the **Morita-Tachikawa correspondence**, in which `M` need
only have every indecomposable projective and every indecomposable injective module as a direct
summand. Then `End_A(M)` has dominant dimension at least two, and every
such Artin algebra arises in this way.

Tau Ceti already has Auslander-Reiten theory for finite-dimensional algebras over a field, used by
[Quiver representations](../QuiverRepresentations/README.md); it is the case `R = k` of Layers 3
to 5, whose general constructions replace it. Layer 2 extends to Artin algebras the local Matlis
duality of *Derived and module algebra*. Exact structures come from *Grothendieck groups and Euler
forms*, and stable categories from *Stable, periodic and curved categories*. Downstream, *Zigzag,
preprojective, and Ginzburg algebras* uses the translate and the Nakayama functor.

Layers 0 to 2 build Krull-Schmidt categories, finitely presented functors and Matlis duality.
Layer 3 proves the existence theorem for exact categories, and Layer 4 applies it to `mod A`.
Layer 5 builds the valued quiver, Layer 6 proves the finiteness theorems, and Layer 7 treats
global and dominant dimension and the two correspondences.

## How to read the build

| Layer | Construction | Principal outputs |
| --- | --- | --- |
| [0](#layer-0-krull-schmidt-categories) | Krull-Schmidt categories | Local endomorphism rings, uniqueness, recognition over Artinian rings, additive generators, the radical ideal |
| [1](#layer-1-finitely-presented-functors) | Finitely presented functors | `mod C`, the Freyd-Auslander criterion, `mod (proj A)`, projective dimension two, projective covers |
| [2](#layer-2-matlis-duality-over-a-commutative-artinian-ring) | Matlis duality | `E_R`, `D_R`, the duality for Artin algebras, the Nakayama functor, injective hulls |
| [3](#layer-3-ext-and-almost-split-conflations-in-exact-categories) | Exact categories | `Ext¹`, Ext-trivial ideals, almost-split conflations, Auslander-Reiten duality, existence |
| [4](#layer-4-auslander-reiten-theory-of-artin-algebras) | Artin algebras | `τ`, the Auslander-Reiten formulas, almost-split sequences, source and sink maps |
| [5](#layer-5-the-valued-auslander-reiten-quiver) | The valued quiver | Irreducible-morphism bimodules, valuations, the mesh, multiplicities |
| [6](#layer-6-finiteness-theorems) | Finiteness | Harada-Sai, nilpotence of the radical, Auslander's theorem, Brauer-Thrall I, `rad^∞` |
| [7](#layer-7-morita-theory-global-and-dominant-dimension-and-the-correspondences) | Dimensions and correspondences | Projectivization, Morita theory, `gl.dim`, `dom.dim`, Morita-Tachikawa, Auslander |

Layers 0, 1 and 2 are independent, except that the projective covers of Layer 1 use Layer 0. Layer 3
needs Layer 0 for Krull-Schmidt, Layer 1 for the functorial picture and Layer 2 for `D_R`. Layer 4
needs Layers 2 and 3. Layer 5 needs Layers 0 and 4. Layer 6 needs Layers 4 and 5; its Harada-Sai
lemma needs only Layer 0. Layer 7 needs Layer 0 for additive generators, Layer 1 for
projectivization and the bound on projective dimension, and Layer 2 for injective hulls and
projective-injectives.

A name in parentheses marked "in `Suggested.lean`" is a declaration of that file. The other
targets are specified in prose; their Lean names are for the implementer to choose.

## Conventions

1. `R` is a commutative Artinian ring. An **Artin `R`-algebra** is `[Ring A] [Algebra R A]
   [Module.Finite R A]`. Modules are left modules, and `mod A` is `FGModuleCat A`. A **generator**
   (**cogenerator**) of `mod A` is a separator (coseparator) of `FGModuleCat A`, Mathlib's
   `CategoryTheory.IsSeparator` (`CategoryTheory.IsCoseparator`). No statement assumes
   `[IsAlgClosed k]`.
2. A category `C` is **Hom-finite over `R`** when it is `R`-linear (`Linear R C`) and every
   `X ⟶ Y` is a finitely generated `R`-module. Where only endomorphisms are used, the hypothesis is
   stated for `X ⟶ X` alone.
3. A **Krull-Schmidt category** is a preadditive category with finite biproducts in which every
   object is isomorphic to a finite biproduct of objects with local endomorphism rings. The zero
   object is the empty biproduct. An **additive generator** of a preadditive category `C` with
   finite biproducts is an object `G` with `add G = C`: every object is a direct summand of a finite
   biproduct of copies of `G`. In a Krull-Schmidt category this says that every indecomposable
   object is a direct summand of `G` (0.5). "Direct summand" is Mathlib's `Retract`.
4. For an additive category `C`, a **finitely presented functor** is an additive functor
   `F : Cᵒᵖ ⥤ AddCommGrpCat` with an exact sequence `(-, X) → (-, Y) → F → 0` of representable
   functors (`preadditiveYoneda`); `mod C` is the full subcategory they form. For `X` with local
   endomorphism ring, `S_X = (-, X) / rad(-, X)` is the **simple functor** at `X`.
5. An **exact category** is a Tau Ceti `ExactStructure E` on an additive category; conflations,
   inflations and deflations are Tau Ceti's. Relative projectives and injectives and the stable
   categories are also Tau Ceti's (`TauCeti.ExactStructure.isProjective`,
   `TauCeti.ExactStructure.isInjective`, `TauCeti.ExactStructure.ProjectiveStableCategory`,
   `TauCeti.ExactStructure.InjectiveStableCategory`).
6. `J(R)` is the Jacobson radical of `R`, `E_R` is an injective hull of `R ⧸ J(R)`, and
   `D_R = Hom_R(-, E_R)` is the **Matlis dual**. For a field, `E_k = k` and `D_k = Hom_k(-, k)`.
7. `Ext¹_E(Z, X)` is the group of classes of conflations `X ↪ Y ↠ Z` under the Baer sum. For the
   abelian exact structure on an abelian category it is Mathlib's `CategoryTheory.Abelian.Ext Z X 1`.
8. For `Γ = Module.End A M`, multiplication is composition, so `Hom_A(X, M)` is a left `Γ`-module by
   composition after, and `Hom_A(M, X)` is a right `Γ`-module by composition before.
9. **Morita equivalence** of Artin algebras means an `R`-linear equivalence `mod A ≌ mod B`; Layer 7
   identifies it with Mathlib's `IsMoritaEquivalent R A B`. Statements about isomorphism classes of
   indecomposable objects use Mathlib's `Skeleton`.
10. The radical `rad` of a preadditive category is Tau Ceti's `TauCeti.jacobsonRadical`: `f : X ⟶ Y`
    lies in `rad(X, Y)` when `𝟙 - g ≫ f` is invertible for every `g : Y ⟶ X`. Its powers are
    those of the morphism ideal `TauCeti.jacobsonRadicalIdeal`.

**Sources and locators.** Citations use the keys of the section "Sources and locators" at the end,
which lists, for each work, the statements used and where they are. Pages are printed pages: [ARS]
and [ASS] in the printed books, [Au55], [HS] and [LZ] in the journals, and the arXiv papers in the
versions listed there. A section given without a number means that the statement is in the running
text of that section. A locator that has not been read in the source says so.

## Layer 0: Krull-Schmidt categories

### 0.1 Local endomorphism rings and indecomposables

Both directions are supplied by Tau Ceti and are not targets here. In a preadditive category with
binary biproducts, an object whose endomorphism ring is local is indecomposable
(`TauCeti.indecomposable_of_isLocalRing_end`). Conversely, **Fitting's lemma**
(`TauCeti.isLocalRing_end_of_indecomposable`): in an idempotent-complete category with binary
biproducts that is linear over a commutative Artinian ring `R`, an indecomposable object `X` with
`X ⟶ X` finitely generated over `R` has local endomorphism ring.

The hypotheses of Fitting's lemma are needed. `ℤ` is an indecomposable `ℤ`-module whose endomorphism
ring `ℤ` is not local, and `ℤ` is not Artinian. Without idempotent completeness the conclusion
fails: in the full subcategory of free modules over `k × k`, the object `k × k` has no proper
nonzero summand in the subcategory, so it is indecomposable there, but its endomorphism ring
`k × k` is not local.

### 0.2 Krull-Schmidt categories

**The class** (`IsKrullSchmidt`, in `Suggested.lean`). A preadditive category with finite
biproducts is Krull-Schmidt when every object is isomorphic to a finite biproduct of objects with
local endomorphism rings.

API:

- the class is invariant under equivalence of categories;
- an object of a Krull-Schmidt category is indecomposable exactly when its endomorphism ring is
  local (`indecomposable_iff_isLocalRing_end`, in `Suggested.lean`);
- a Krull-Schmidt category is idempotent complete (`isIdempotentComplete_of_isKrullSchmidt`, in
  `Suggested.lean`; [Kr, proof of Cor. 4.4, p. 10], from Prop. 2.3, p. 3, and Cor. 4.3, p. 9);
- an additive category is Krull-Schmidt exactly when its idempotents split and its endomorphism
  rings are semiperfect ([Kr, Cor. 4.4, p. 9]).

**Checks.**

- The zero object is the empty biproduct (`n = 0`), so the category with one object and one
  morphism is Krull-Schmidt.
- `mod (ℤ/4ℤ)` is Krull-Schmidt, with indecomposables `ℤ/2ℤ` (length 1) and `ℤ/4ℤ` (length 2).
- Finitely generated abelian groups do not form a Krull-Schmidt category: `ℤ` is indecomposable and
  `End ℤ = ℤ` is not local.

*Needs:* Tau Ceti `TauCeti.indecomposable_of_injective_of_isLocalRing`; Mathlib
`CategoryTheory.IsIdempotentComplete`,
`CategoryTheory.Equivalence`.

### 0.3 Uniqueness of decompositions

**Uniqueness** (`exists_equiv_iso_of_iso_biproduct`, in `Suggested.lean`). If `⨁ i, X i ≅ ⨁ j, Y j`
with all `End (X i)` and `End (Y j)` local, there is a bijection `σ` of the index types with
`X i ≅ Y (σ i)`. The proof is the exchange argument in the category ([Kr, Thm. 4.2 and Cor. 4.3, p. 9]),
generalizing the module statement `TauCeti.exists_equiv_iso_of_iso_biproduct`, which becomes its
case `ModuleCat`.

**Checks.**

- With empty index types, the statement is the uniqueness of the empty decomposition of `0`.
- In `mod (ℤ/4ℤ)`, `ℤ/2ℤ ⊞ ℤ/4ℤ` and `ℤ/4ℤ ⊞ ℤ/4ℤ` are not isomorphic, since their summands do not
  match.
- Without local endomorphism rings uniqueness fails: over `ℤ[√-5]`, the ideal
  `I = (2, 1 + √-5)` is an indecomposable non-free projective module with `I ⊕ I ≅ R ⊕ R`, since
  `I²` is principal (Steinitz).

*Needs:* 0.2's `IsKrullSchmidt`; Tau Ceti `TauCeti.exists_equiv_iso_of_iso_biproduct` as the module
case to be derived.

### 0.4 Recognition over a commutative Artinian ring

**Summand decomposition**. In a preadditive category
that is Hom-finite over a commutative Artinian ring `R` (for endomorphisms), every object `X` has
finitely many idempotent endomorphisms `e i`, pairwise orthogonal, with `∑ i, e i = 𝟙 X`, whose
corners `e i ≫ End X ≫ e i` are local rings. The proof decomposes `1` in the Artin `R`-algebra
`End X` into primitive orthogonal idempotents; no idempotent completeness is needed. For a
semiperfect ring this is [Kr, Prop. 4.1(2)]; that the Artin `R`-algebra `End X` is semiperfect is
not located in a read source. In an idempotent-complete category, Tau Ceti's
`TauCeti.exists_isLocalRing_end_sum_comp_eq_id` gives the form by morphisms `a j : X ⟶ W j` and
`b j : W j ⟶ X` with local `End (W j)` and `∑ j, a j ≫ b j = 𝟙 X`; the target here is the form by
idempotents, without that hypothesis.

**Checks.**

- For `X = 0` the family is empty.
- In `mod (ℤ/4ℤ)`, `X = ℤ/2ℤ ⊞ ℤ/4ℤ` gets two idempotents, the projections onto the two summands.
- In an abstractly presented category, the one-object category with endomorphism ring `k × k`, the
  identity is `(1, 0) + (0, 1)` with local corners `k`, although the object has no splitting there.

*Needs:* Mathlib `IsArtinianRing`, `Module.Finite`, `IsLocalRing`; Tau Ceti
`TauCeti.jacobsonRadical_self_eq_jacobson`, `TauCeti.exists_isLocalRing_end_sum_comp_eq_id`.

**Recognition** (`isKrullSchmidt_of_module_finite`, in `Suggested.lean`). An idempotent-complete
category with finite biproducts that is Hom-finite over a commutative Artinian ring is
Krull-Schmidt. The category is arbitrary, not a category of modules: idempotent completeness turns
the summand decomposition into a biproduct decomposition. Equivalently, by [Kr, Cor. 4.4, p. 9]
(split idempotents and semiperfect endomorphism rings), since the endomorphism ring of each object
is an Artin `R`-algebra and hence semiperfect; for a complete local Noetherian base this is the
remark of [En, §3.2, p. 14].

**Checks.**

- `mod (ℤ/4ℤ)` is recognized, with indecomposables of lengths 1 and 2.
- Let `C₁` be the one-object category with endomorphism ring `k × k`. Its additive hull
  `CategoryTheory.Mat_ C₁` has finite biproducts but does not split `(1, 0)`; the Karoubi envelope
  `CategoryTheory.Idempotents.Karoubi (Mat_ C₁)` is an abstract idempotent-complete category with
  finite biproducts, not presented as a category of modules, and is recognized. Its objects are
  classified by pairs `(m, n)` of natural numbers, biproducts add the pairs, and the indecomposables
  are `(1, 0)` and `(0, 1)`. The Karoubi envelope of `C₁` alone, with objects `(0, 0)`, `(1, 0)`,
  `(0, 1)`, `(1, 1)`, has no biproduct of `(1, 0)` with itself and does not meet the hypotheses.
- The full subcategory of free modules over `k × k` is Hom-finite over `k` but not idempotent
  complete, and is not Krull-Schmidt (0.1).

*Needs:* 0.4's summand decomposition; Tau Ceti's Fitting lemma
`TauCeti.isLocalRing_end_of_indecomposable` (0.1); 0.2's `IsKrullSchmidt`; Mathlib
`CategoryTheory.IsIdempotentComplete`.

### 0.5 Closure, instances and additive generators

**Closure.** A full subcategory of a Krull-Schmidt category that is closed under isomorphisms,
finite biproducts and direct summands is Krull-Schmidt. This is immediate from the definition: the
summands of a decomposition lie in the subcategory, and fullness keeps their endomorphism rings. No
source is cited for it.

**Checks.**

- For an Artin algebra `B`, the additive closure `add B` of the regular module, the finitely
  generated projective modules, is Krull-Schmidt.
- The full subcategory of free modules over `k × k` is closed under isomorphisms and finite
  biproducts but not under direct summands (`k × {0}` is a summand of `k × k` and is not free), and
  it is not Krull-Schmidt (0.1).
- The full subcategory `{0}` is closed under all three operations and is Krull-Schmidt, with only
  the empty decomposition.

*Needs:* 0.2's `IsKrullSchmidt`; Mathlib `CategoryTheory.ObjectProperty.FullSubcategory`,
`CategoryTheory.Retract`.

**Instances.** `mod A` for an Artin algebra `A`, finite-length
modules over an arbitrary ring, and pointwise finite-dimensional representations of a finite quiver
are Krull-Schmidt; the module and quiver cases recover `TauCeti.exists_indecomposable_iso_biproduct`
and `TauCeti.QuiverRep.exists_equiv_iso_of_iso_biproduct`.

**Additive generators** (`IsAdditiveGenerator`, in `Suggested.lean`). In a preadditive category
`C` with finite biproducts, an object `G` with `add G = C`: every object is a direct summand of a
finite biproduct of copies of `G`. Here `add G` is the class of retracts of the finite biproducts
`Gⁿ`, and `Suggested.lean` states `add G = C` in this unfolded form. In a
Krull-Schmidt category this is equivalent to every indecomposable object being a direct summand of
`G` (`isAdditiveGenerator_iff_forall_indecomposable`, in `Suggested.lean`): every object is a finite
biproduct of indecomposables, and an indecomposable direct summand of a biproduct of copies of `G`
has a local endomorphism ring, so by uniqueness of decompositions (0.3; [Kr, Thm. 4.2, p. 9]) it
is isomorphic to a summand in a decomposition of `G`. Outside Krull-Schmidt categories the
indecomposable form is not the right notion (see the checks). API: additive generators are
invariant under isomorphism and under adding direct summands; a Krull-Schmidt category has an
additive generator exactly when it has finitely many isomorphism classes of indecomposable
objects, and the sum of one indecomposable from each class is one (by uniqueness, 0.3; [Kr, Thm.
4.2, p. 9]); an equivalence of categories carries additive generators to additive generators.
Layer 7 uses the predicate in `mod A`, as `IsAdditiveGenerator (C := FGModuleCat A) M`.

**Checks.**

- `ℤ/2ℤ ⊞ ℤ/4ℤ` is an additive generator of `mod (ℤ/4ℤ)`.
- For a semisimple Artin algebra, the sum of the simple modules, one of each class, is an additive
  generator.
- `mod` of the Kronecker algebra over a field has infinitely many indecomposables up to isomorphism
  and no additive generator.
- In `ModuleCat k`, all vector spaces over a field, which is not Krull-Schmidt, every
  indecomposable object is isomorphic to `k`, so `k` satisfies the indecomposable form; but `k` is
  not an additive generator, since an infinite-dimensional space is not a direct summand of `kⁿ`.

*Needs:* 0.2's `IsKrullSchmidt`, 0.3's uniqueness, 0.4's `isKrullSchmidt_of_module_finite`; Mathlib
`Skeleton`, `CategoryTheory.Retract`, `CategoryTheory.Limits.biproduct`; Tau Ceti
`TauCeti.exists_indecomposable_iso_biproduct`.

### 0.6 The radical as a morphism ideal

**The radical ideal.** The subgroups `TauCeti.jacobsonRadical X Y` form Tau Ceti's morphism ideal
`TauCeti.jacobsonRadicalIdeal C`, the radical of the category. Its `n`-th power, the ideal generated
by `n`-fold composites of radical maps, is the power in the monoid `TauCeti.MorphismIdeal C`, and
its square agrees with `TauCeti.jacobsonRadicalSq` (`TauCeti.jacobsonRadicalIdeal_sq_hom`). API:

- the matrix description: for decompositions `X ≅ ⨁ i, X i` and `Y ≅ ⨁ j, Y j` into objects with
  local endomorphism rings, `f ∈ rad(X, Y)` exactly when no component `X i ⟶ Y j` of `f` is an
  isomorphism (from `TauCeti.mem_jacobsonRadical_iff_not_isIso`, applied to each component);
- an equivalence of categories carries the radical and its powers to those of the target.

Between objects with local endomorphism rings, in a category with binary biproducts, the
irreducible morphisms are the maps in `rad \ rad²`; this is
`TauCeti.isIrreducibleMorphism_iff_mem_jacobsonRadical_and_notMem_jacobsonRadicalSq`, which needs
both endpoint hypotheses.

**Checks.**

- In `mod k`, the radical is zero.
- For `B = k[ε]/(ε²)`, the radical of the category `mod B` has `rad² ≠ 0` and `rad³ = 0`: the
  composite `B → k → B` is multiplication by `ε`, a nonzero element of `rad²(B, B)`, while every
  composite of three non-isomorphisms between `k` and `B` vanishes.
- By contrast the ring radical of `End_B(B) ≅ B` is `(ε)`, whose square is zero: the categorical
  `rad²(B, B)` is not the square of the ring radical of `End_B(B)`.
- The endpoint hypotheses of the irreducibility criterion are needed: with `S = k` and `i : S → B`
  sending `1` to `ε`, the map `(i, 0) : S ⊞ S → B` lies in `rad \ rad²` (as `rad²(S, B) = 0`), but
  it factors as `S ⊞ S → S → B`, through the first projection, which is not a split monomorphism,
  followed by `i`, which is not a split epimorphism, and `End(S ⊞ S) = Mat₂(k)` is not local.
  For `i` itself both endpoint rings are local, and the criterion shows that `i` is irreducible.

*Needs:* Tau Ceti `TauCeti.jacobsonRadical`, `TauCeti.jacobsonRadicalSq`,
`TauCeti.jacobsonRadicalIdeal`, `TauCeti.mem_jacobsonRadical_iff_not_isIso`,
`TauCeti.MorphismIdeal`; 0.3's uniqueness.

### Examples

`mod (ℤ/4ℤ)` and `mod (k[ε]/(ε²))` run through the whole layer: two indecomposables each, an
additive generator, and a radical with `rad³ = 0`. The one-object category on `k × k` and its Karoubi
envelope separate the summand decomposition from the Krull-Schmidt property.

### Dependencies

Mathlib category theory and Artinian rings; Tau Ceti's radical, morphism ideals and module
Krull-Schmidt theorem.

## Layer 1: finitely presented functors

### 1.1 The category `mod C`

**Finitely presented functors** (`IsFinitelyPresentedFunctor`, in `Suggested.lean`). For an
additive category `C`, the finitely presented functors (Convention 4) form a full subcategory
`mod C` of the additive functors `Cᵒᵖ ⥤ AddCommGrpCat`, closed under cokernels and extensions; the
representable functors `(-, X)` are projective in it, and every object has a presentation by
representables, by the Yoneda lemma for `CategoryTheory.preadditiveYoneda`. A **finitely generated**
functor is a quotient of a representable functor. API: finitely presented functors are closed under
isomorphism, finite biproducts and cokernels; a finitely generated functor has a surjection from a
single representable functor, since `C` has finite biproducts. The definition of `mod C` is
recalled in [INP, §4.1]; the closure properties are not located in a read source.

**Checks.**

- Every representable functor `(-, X)` is finitely presented, with `X = 0` in the presentation.
- The zero functor is finitely presented.
- For `C = mod k`, the restriction of `(-, K)` to finite-dimensional spaces, for an
  infinite-dimensional `k`-space `K`, is not finitely generated: every map from a representable
  functor lands in `(-, K')` for a finite-dimensional `K' ⊆ K`.

*Needs:* Mathlib `CategoryTheory.preadditiveYoneda`, `ShortComplex.Exact`, `AddCommGrpCat`.

### 1.2 The Freyd-Auslander criterion

**Criterion** (`hasWeakKernels_iff_isFinitelyPresentedFunctor_kernel`, in `Suggested.lean`).
`mod C` is abelian, with kernels computed in the functor category, exactly when `C` has weak
kernels (`HasWeakKernels C`) (Auslander, *Coherent functors*; Freyd). The statement with this
attribution is recalled in [INP, p. 20]; the numbered locator in *Coherent functors* has not been
read.
Abelian categories have weak kernels, and so do pretriangulated ones (Mathlib).

**Checks.**

- For `C = mod A` with `A` an Artin algebra, `C` is abelian, so `mod C` is abelian.
- For the category of finitely generated free modules over a Noetherian ring, weak kernels exist,
  given by a finite free module mapping onto the kernel.
- For `A = k[x, y₁, y₂, …]/(x yᵢ)ᵢ`, the annihilator of `x` is not finitely generated, so
  multiplication by `x` on `A` has no weak kernel among finitely generated projective modules, and
  `mod (proj A)` is not abelian.

*Needs:* 1.1's `IsFinitelyPresentedFunctor`; Mathlib `CategoryTheory.Limits.HasWeakKernels`.

### 1.3 Finitely presented modules and abelian categories with enough projectives

**Rings**. For a ring `A` and the category `proj A` of finitely
generated projective `A`-modules, evaluation at `A` identifies `mod (proj A)` with the finitely
presented `A`-modules. So the finitely presented `A`-modules form an abelian category exactly when
`proj A` has weak kernels, which the classical literature calls left coherence of `A`. The
evaluation equivalence is the Yoneda description of `mod (proj A)`; the coherence condition is
Chase's ([Ch, Thm. 2.1, p. 460]), which supplies only the coherence statement, not the
equivalences.

**Abelian categories with enough projectives**. For an abelian category `C`
with enough projectives, restriction to the projectives is an equivalence `C ≌ mod (proj C)`. When
`C` has a **progenerator** `P` (a projective object of which every object is a quotient of a finite
sum of copies), `proj C = add P`, and `Hom(P, -)` is an equivalence from `C` to the finitely
presented right `End P`-modules. The equivalence `proj C = add P ≃ proj (End P)` is [Kr, Prop. 2.3,
p. 3], since an abelian category has split idempotents. The equivalence `C ≌ mod (proj C)` is the
Yoneda argument of 1.1 applied to projective presentations; it is not located in a read source.
For a progenerator `P` every object is a cokernel of a map in `add P`, so the equivalence
`Hom(P, -)` onto the finitely presented right `End P`-modules is [Kr, proof of Prop. 3.10, p. 8].

**Checks.**

- For `C = mod A` and `P = A`, `End_A(A) ≅ Aᵐᵒᵖ`, and right `Aᵐᵒᵖ`-modules are left `A`-modules.
- For `P = A ⊕ A`, `End P` is `Mat₂(A)ᵐᵒᵖ`, and the equivalence is the matrix Morita equivalence.
- For `A = k`, every finitely presented functor on `proj k` is representable.

*Needs:* 1.2's criterion; Mathlib `CategoryTheory.Projective`, `CategoryTheory.EnoughProjectives`,
`Module.End`.

### 1.4 Projective dimension at most two

**Kernels**. For an idempotent-complete additive
category `C` with weak kernels, every object of `mod C` has projective dimension at most two exactly
when `C` has kernels. If `g : Y → Z` has a kernel `X`, the presentation `(-, Y) → (-, Z) → F → 0`
extends to `0 → (-, X) → (-, Y) → (-, Z) → F → 0`; conversely the kernel of `(-, Y) → (-, Z)` is
then projective, hence representable because idempotents split, and represents a kernel of `g`.

**Checks.**

- For an abelian `C`, every finitely presented functor has projective dimension at most two.
- For `C = proj ℤ`, kernels exist (subgroups of finitely generated free groups are free), so the
  bound holds.
- For `C = proj B` with `B = k[ε]/(ε²)`, weak kernels exist but multiplication by `ε` on `B` has no
  kernel in `proj B` (its kernel `εB ≅ k` is not projective), and the cokernel of
  `(-, ε) : (-, B) → (-, B)` has infinite projective dimension.

*Needs:* 1.2's criterion; Mathlib `CategoryTheory.HasProjectiveDimensionLE`,
`CategoryTheory.IsIdempotentComplete`.

### 1.5 Projective covers

**Projective covers of functors**. A projective
cover of a finitely generated functor `F` is an epimorphism `p : (-, P) → F` that is right minimal:
every endomorphism `φ` of `P` with `(-, φ) ≫ p = p` is an isomorphism. It is stated in the category
of additive functors, so it needs no abelian structure on `mod C` and applies to finitely generated
functors that are not finitely presented. If `C` is Krull-Schmidt, every finitely generated functor
has a projective cover, since the endomorphism rings are semiperfect ([Kr, §3, Cor. 3.5, p. 6, and
Prop. 3.10, p. 7, for covers and their uniqueness; Prop. 4.1, p. 8, for semiperfect rings]); for
`X` with local endomorphism ring,
`(-, X) → S_X` is a projective cover.

**Checks.**

- The zero functor has the projective cover `(-, 0) → 0`.
- For `B = k[ε]/(ε²)` in `mod B`, the cover `(-, B) → S_B` evaluates at `B` to `B → k` with kernel
  `εB`, and at `S = k` to `k → 0`; an endomorphism of `B` fixing the quotient has residue 1 and is
  invertible, so the cover is right minimal.
- For `C = proj ℤ`, which is not Krull-Schmidt, the cokernel of `(-, 2) : (-, ℤ) → (-, ℤ)` has no
  projective cover, as `ℤ/2ℤ` has none over `ℤ`.

*Needs:* 0.2's `IsKrullSchmidt`; 1.1's finitely generated functors; Tau Ceti
`TauCeti.jacobsonRadical`.

### Examples

For `C = mod (ℤ/4ℤ)`, `mod C` is abelian of global dimension at most two, and its simple functors
`S_{ℤ/2ℤ}` and `S_{ℤ/4ℤ}` have projective covers `(-, ℤ/2ℤ)` and `(-, ℤ/4ℤ)`.

### Dependencies

Layer 0 (projective covers); Mathlib's preadditive Yoneda embedding and weak kernels.

## Layer 2: Matlis duality over a commutative Artinian ring

### 2.1 The injective cogenerator

**Local factors.** A commutative Artinian ring is the finite product of the local Artinian rings
`R ⧸ 𝔪 ^ n` over its maximal ideals `𝔪`, for `n` with `nilradical R ^ n = ⊥`
(`IsArtinianRing.quotNilradicalPowEquivPi`). Modules over `R` split accordingly.

**`E_R`** (`exists_isInjectiveEnvelope_quotient_jacobson`, in `Suggested.lean`). An injective hull
of `R ⧸ J(R)`, assembled from the hulls `E(R ⧸ 𝔪)` of the local factors. Hulls exist by Tau Ceti's
`TauCeti.exists_isInjectiveEnvelope` and are unique by
`TauCeti.IsInjectiveEnvelope.exists_linearEquiv`. `E_R` has finite length, and every simple
`R`-module embeds in it.

**Checks.**

- For a field, `E_k = k`.
- For `R = ℤ/p²ℤ`, `E_R = R`, since `R` is self-injective.
- For `R = k[x, y]/(x, y)²`, `E_R` has length 3 and is not isomorphic to `R`, whose socle has
  dimension 2.

*Needs:* Mathlib `IsArtinianRing.quotNilradicalPowEquivPi`,
`IsFiniteLength`; Tau Ceti `TauCeti.IsInjectiveEnvelope`, `TauCeti.exists_isInjectiveEnvelope`,
`TauCeti.IsInjectiveEnvelope.length_linearMap`.

### 2.2 The duality

**Matlis duality** (`bijective_applyₗ_of_isInjectiveEnvelope`, in `Suggested.lean`). `D_R M = M →ₗ[R] E_R` is an exact contravariant `R`-linear functor that preserves
finite length and composition length, and the evaluation `M → D_R (D_R M)` is an isomorphism for
every `R`-module of finite length ([ARS, Thm. II.3.1, p. 37]; for Artin algebras, Thm. II.3.3,
p. 38). So `D_R` is an
anti-equivalence of the finite-length `R`-modules with themselves. Over a local factor `Rᵢ` these
are Tau Ceti's `TauCeti.IsInjectiveEnvelope.length_linearMap` and
`TauCeti.IsInjectiveEnvelope.bijective_applyₗ`; the target is the passage to `R = ∏ Rᵢ` (2.1).

**Checks.**

- Over `R = ℤ/p²ℤ`, `D_R (ℤ/pℤ) ≅ ℤ/pℤ` and `D_R R ≅ R`.
- For `R = k[x, y]/(x, y)²`, `D_R R = E_R` has length 3 like `R`, but is not isomorphic to `R`: `R`
  has a two-dimensional socle and `E_R` a simple one, so `R` is not self-injective. And
  `D_R (R ⧸ J(R)) ≅ R ⧸ J(R)`.
- Over a field, an infinite-dimensional space is not reflexive, so the finite-length hypothesis is
  needed.

*Needs:* 2.1's `E_R`; Mathlib `LinearMap.applyₗ`, `Module.length`; Tau Ceti
`TauCeti.IsInjectiveEnvelope.bijective_applyₗ`, `TauCeti.IsInjectiveEnvelope.length_linearMap`.

### 2.3 Artin algebras

**Duality for Artin algebras**. For an Artin `R`-algebra `A`, `D_R` exchanges
finitely generated left `A`-modules and finitely generated right `A`-modules, an anti-equivalence
between `mod A` and `mod Aᵐᵒᵖ`; it exchanges projectives and injectives, and `D_R A` is an injective
cogenerator of `mod A`.

**The Nakayama functor**. `ν = D_R ∘ Hom_A(-, A)` ([ARS, Prop. II.4.3, p. 41, for the duality
`Hom_A(-, A)` on projectives, and Prop. II.4.6, p. 42, for injective envelopes]) is an equivalence from
finitely generated projective to finitely generated injective `A`-modules, sending the projective
cover of a simple module to its injective hull.

**Injective hulls**. Every finitely generated `A`-module `M` has a
finitely generated injective hull, `D_R` of a projective cover of the right module `D_R M`
(`TauCeti.exists_projectiveCover`, `TauCeti.IsInjectiveEnvelope`), and hence a minimal injective
coresolution by finitely generated injective modules.

**Checks.**

- For `A = ℤ/p²ℤ`, `ν A ≅ A`, and `A` is injective in `mod A`.
- For `A = k[ε]/(ε²)`, `A` is self-injective, `ν A ≅ A`, and the injective hull of `k` is `A`.
- For the upper triangular algebra `T₂(k)`, `ν` sends the simple projective module to the
  projective-injective module of length 2, and the injective hull of the simple projective module
  is that module.

*Needs:* 2.2's duality; Tau Ceti `TauCeti.exists_projectiveCover`, `TauCeti.IsInjectiveEnvelope`;
Mathlib `MulOpposite`.

### Examples

`ℤ/p²ℤ` and `k[ε]/(ε²)` are self-injective, with `E_R = R` in the first case; `k[x, y]/(x, y)²`
shows that `E_R` need not be `R`.

### Dependencies

Tau Ceti's local Matlis duality, injective hulls and projective covers.

## Layer 3: `Ext¹` and almost-split conflations in exact categories

### 3.1 `Ext¹` of an exact category

**`Ext¹`**. Classes of conflations `X ↪ Y ↠ Z` up to
isomorphism of conflations fixing `X` and `Z`, an abelian group under the Baer sum, contravariant in
`Z` and covariant in `X` by pullback and pushout, and an `R`-module when the category is `R`-linear
(Yoneda). The zero class is the class of the split conflation. For the abelian exact structure on an
abelian category it agrees with Mathlib's `CategoryTheory.Abelian.Ext Z X 1`, through the comparison
`CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`.

**The long exact sequences.** For a conflation `X ↪ Y ↠ Z` and an object `W`, the sequences
`0 → Hom(W, X) → Hom(W, Y) → Hom(W, Z) → Ext¹(W, X) → Ext¹(W, Y) → Ext¹(W, Z)` and
`0 → Hom(Z, W) → Hom(Y, W) → Hom(X, W) → Ext¹(Z, W) → Ext¹(Y, W) → Ext¹(X, W)` are exact. An
exact category is extriangulated, with `Ext¹` as its bifunctor ([INP, Example 1.14], which refers
to Nakaoka-Palu for the details, not read here), and these sequences are [INP, Fact 1.20(1)–(3)],
except for exactness at the first nonzero term, which holds because inflations are monomorphisms
and deflations are epimorphisms.

**Checks.**

- For the split exact structure, `Ext¹ = 0`.
- For the abelian structure on finite abelian groups, `Ext¹(ℤ/2ℤ, ℤ/2ℤ)` has two elements: the split
  class and the class of `0 → ℤ/2ℤ → ℤ/4ℤ → ℤ/2ℤ → 0`.
- Over `ℤ/4ℤ`, the same sequence gives a nonzero class in `Ext¹(ℤ/2ℤ, ℤ/2ℤ)`, which is again `ℤ/2ℤ`.

*Needs:* Tau Ceti `TauCeti.ExactStructure`,
`CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`; Mathlib `CategoryTheory.Abelian.Ext`.

### 3.2 Ext-trivial ideals

**Projectively and injectively trivial morphisms**. `𝒫_E(X, Y)` consists of the `f : X → Y` with
`Ext¹_E(f, W) = 0 : Ext¹_E(Y, W) → Ext¹_E(X, W)` for every `W`, and `ℐ_E(X, Y)` of the `f` with
`Ext¹_E(W, f) = 0` for every `W` ([INP, Def. 1.21, p. 8, and Rem. 1.22, p. 9]; [En, §A.2,
p. 24]; [LZ, §2, p. 170]). Both are
morphism ideals (`TauCeti.MorphismIdeal`), with quotients `E/𝒫` and `E/ℐ`. A morphism factoring
through a relative projective lies in `𝒫_E`, and `𝒫_E` is exactly the ideal of such morphisms when
`E` has enough relative projectives, so that `E/𝒫` is then the projective stable category; dually
for `ℐ_E`.

**Checks.**

- For the split exact structure every morphism is projectively and injectively trivial, so
  `E/𝒫 = E/ℐ = 0`.
- For `mod A` with its abelian structure, `𝒫` is the ideal of maps factoring through projectives,
  and `E/𝒫` is `TauCeti.ExactStructure.ProjectiveStableCategory`.
- In the category of finite abelian groups, which has no nonzero projectives, the identity of
  `ℤ/pℤ` is not projectively trivial, since `Ext¹(ℤ/pℤ, ℤ/pℤ) ≠ 0`.

*Needs:* 3.1's `Ext¹`; Tau Ceti `TauCeti.ExactStructure.isProjective`,
`TauCeti.ExactStructure.isInjective`, `TauCeti.MorphismIdeal`,
`TauCeti.ExactStructure.ProjectiveStableCategory`.

### 3.3 Almost-split conflations

**Almost-split conflations**. A conflation `S`
with `ShortComplex.IsAlmostSplit S`. Its end terms have local endomorphism rings and are
indecomposable in any preadditive category with binary biproducts (Tau Ceti
`TauCeti.IsLeftAlmostSplit.isLocalRing_end`, `TauCeti.IsRightAlmostSplit.isLocalRing_end`,
`TauCeti.IsLeftAlmostSplit.indecomposable`, `TauCeti.IsRightAlmostSplit.indecomposable`). In a
balanced preadditive category an almost-split sequence is determined by its right-hand end
(`CategoryTheory.ShortComplex.IsAlmostSplit.nonempty_iso`); the target is the same uniqueness, at
either end, for conflations of an exact category, which need not be balanced. The route: for
composable `f : A ⟶ B` and `g : B ⟶ C` such that `Hom(B, A) → Hom(B, B) → Hom(B, C)` is exact, for
instance when `f` is a weak kernel of `g`, `g` is right minimal exactly when `f` lies in the radical
`TauCeti.jacobsonRadical A B` ([ABM, 2.5, Lemma, p. 25], for weak kernels in a Krull-Schmidt
category; [JK, Lemma 1.1], stated for `mod Λ`, with a proof valid in any additive category), and
dually for left minimality. The inflation of an almost-split conflation is a kernel of its deflation
and lies in the radical, since it is not a split monomorphism and its source has a local
endomorphism ring. So the deflations of two almost-split conflations ending at `Z` are right
minimal, hence isomorphic over `Z` by Tau Ceti's `TauCeti.IsRightAlmostSplit.exists_iso_of_minimal`,
and their kernels, the inflations, are then isomorphic; dually at the left end ([INP, Prop.
2.6(1)–(2)], for extriangulated categories).

**The extension-class criterion**. A conflation with
indecomposable end terms is almost split exactly when its class is nonzero and is killed by pushout
along every morphism out of its first term that is not a split monomorphism. For the abelian
structure the condition is Tau Ceti's
`CategoryTheory.ShortComplex.ShortExact.isLeftAlmostSplit_f_iff_extClass`, through Mathlib's
`extClass`, and the abelian case is derived from it. The source is
[INP, Thm. 2.9 and Prop. 2.10, p. 12], specialized to exact categories, whose end terms with local
endomorphism rings are the endo-local objects there.

**Endpoint radicals and the almost-split class.** Let `δ` be the class of an almost-split
conflation `L ↪ E ↠ M` in an exact category. In the Yoneda `Ext¹(M, L)` of 3.1, show that the
classes killed by pushout along every element of the Jacobson radical of `End(L)` are exactly
the pushforwards of `δ` by endomorphisms of `L`. Dually, the classes killed by pullback along
every element of the Jacobson radical of `End(M)` are exactly the pullbacks of `δ` by
endomorphisms of `M`.
Deduce both equalities from almost-split factorization and the local endomorphism rings of the
end terms (see [INP, Prop. 2.14(2), p. 14]).

**Abelian specialization.** For the abelian exact structure, Yoneda extension classes are in
bijection with derived `Ext¹` whenever it is defined
([Stacks, Lemma 13.27.5](https://stacks.math.columbia.edu/tag/06XU)).
By `extClass_naturality`, pushout and pullback correspond to postcomposition and precomposition,
respectively, with `Ext.mk₀` of the endpoint map. Prove both equalities
for Mathlib's derived `Ext¹` in an abelian category with enough projectives by choosing a
projective presentation of `M` and using naturality of the extension class.

**Checks.**

- `0 → ℤ/2ℤ → ℤ/4ℤ → ℤ/2ℤ → 0` is almost split in `mod (ℤ/4ℤ)`.
- `0 → k → k[ε]/(ε²) → k → 0` is almost split in `mod (k[ε]/(ε²))`.
- A split conflation is never almost split, since its class is zero.

*Needs:* 3.1's `Ext¹`; 0.2's `IsKrullSchmidt`; Tau Ceti `ShortComplex.IsAlmostSplit`,
`TauCeti.IsLeftAlmostSplit`, `TauCeti.IsRightAlmostSplit`,
`CategoryTheory.ShortComplex.ShortExact.isLeftAlmostSplit_f_iff_extClass`; for the uniqueness, Tau
Ceti `TauCeti.jacobsonRadical`, `TauCeti.IsLeftAlmostSplit.isLocalRing_end`,
`TauCeti.IsRightAlmostSplit.isLocalRing_end`, `TauCeti.mem_jacobsonRadical_iff_not_isSplitMono`,
`TauCeti.mem_jacobsonRadical_iff_not_isSplitEpi`,
`TauCeti.IsRightAlmostSplit.exists_iso_of_minimal`. For the abelian specialization, use Tau Ceti
`CategoryTheory.ShortComplex.ShortExact.exists_extClass_eq` and Mathlib
`CategoryTheory.ShortComplex.ShortExact.extClass_naturality`.

### 3.4 The functorial picture

**Right almost-split maps as projective covers** ([En, Prop. A.2, p. 23], for parts (1) to (3)
below; [ASS, Thm. IV.6.11, pp. 152–153], over a field, for the minimal projective resolution).
Let `E` be a Krull-Schmidt exact category and `Z` indecomposable. A morphism `g : Y → Z` is right
almost split exactly when the image of `(-, g) : (-, Y) → (-, Z)` is `rad(-, Z)`, so that
`(-, Y) → (-, Z) → S_Z → 0` is a projective presentation of `S_Z`, and `g` is minimal right almost
split exactly when `(-, Y) ↠ rad(-, Z)` is a projective cover in the sense of 1.5. The functor
`rad(-, Z)` is finitely generated when `S_Z` is finitely presented, but need not be finitely
presented when `E` lacks weak kernels. So `Z` ends a right almost-split morphism exactly when `S_Z`
is finitely presented, and a finitely presented functor is simple exactly when it is `S_Z` for an
indecomposable `Z` with `S_Z` finitely presented. A conflation `X ↪ Y ↠ Z` with `Z` non-projective is
almost split exactly when `0 → (-, X) → (-, Y) → (-, Z) → S_Z → 0` is a minimal projective
resolution of `S_Z`.

**Checks.**

- For `ℤ/4ℤ`, the almost-split sequence ending at `ℤ/2ℤ` is the minimal projective resolution of
  the simple functor at `ℤ/2ℤ`.
- For a projective indecomposable `P` in `mod A`, the inclusion of its radical is right almost
  split, and `(-, rad P) → rad(-, P)` is a projective cover.
- The identity of `Z` is not right almost split: its image is all of `(-, Z)`, not `rad(-, Z)`.

*Needs:* 1.5's projective covers; 3.3's almost-split conflations; 0.6's radical.

### 3.5 Auslander-Reiten duality and existence

**Auslander-Reiten duality**. For an exact category that is
Hom-finite over `R`, Krull-Schmidt, and with every `Ext¹` of finite length over `R`, an
Auslander-Reiten duality is an equivalence `τ : E/𝒫 ≌ E/ℐ` together with isomorphisms
`Ext¹_E(Z, X) ≅ D_R ((E/ℐ)(X, τ Z))` natural in `X` and `Z`.

**Existence**. For such a category the following
are equivalent: (a) there is an almost-split conflation ending at every indecomposable object that is
not projective, and one starting at every indecomposable object that is not injective; (b) there is
an Auslander-Reiten duality. Then the almost-split conflation ending at `Z` is `τ Z ↪ Y ↠ Z`, and `τ`
is a bijection from the isomorphism classes of indecomposable non-projective objects to those of
indecomposable non-injective objects. The sources differ in their base. Over a field, for
extriangulated categories and without enough projectives or injectives, this is [INP, Thm. 3.6]
(Def. 3.4 for the duality, Prop. 3.7 for the one-sided form, all p. 16). Over a commutative Noetherian complete
local ring, in particular a local Artinian ring, [En, Prop. A.5, p. 24] proves the objectwise equivalence
(an almost-split conflation ends at `Z` exactly when `D Ext¹(Z, -)` is representable), and [En, Thm.
A.9, p. 25] the global one under enough projectives and injectives. For abelian categories over a
commutative Artinian ring it is [LZ, Thm. 1.1, p. 169]. The target is proved over a local
Artinian ring by assembling [En, Prop. A.5] objectwise as in the proof of [INP, Thm. 3.6], with
`D_R` for the duality over a field. For a general commutative Artinian `R = ∏ Rᵢ` (2.1), the central
idempotents of `R` split an `R`-linear exact category into a finite product of `Rᵢ`-linear exact
categories, `D_R` is the product of the `D_{Rᵢ}`, and the theorem follows factorwise.

**Checks.**

- For `mod A` with `A` an Artin algebra, (b) holds (Layer 4), so almost-split sequences exist.
- For the split exact structure on a Krull-Schmidt category, every object is projective and
  injective, so (a) holds vacuously and `τ` is the functor between zero categories.
- For `R = k × k` and `E = mod (k × k)`, the category is the product of two copies of `mod k`, and
  the factorwise statement is the field case on each copy.

*Needs:* 3.2's Ext-trivial ideals; 3.3's almost-split conflations; 2.2's duality; 2.1's local
factors.

### Examples

`mod (ℤ/4ℤ)` with its abelian structure has the single almost-split sequence ending at `ℤ/2ℤ`; the
split exact structure on any Krull-Schmidt category has none.

### Dependencies

Layers 0, 1 and 2; Tau Ceti's exact structures, relative projectives and injectives, stable
categories and Baer sum (see "From Tau Ceti").

## Layer 4: Auslander-Reiten theory of Artin algebras

### 4.1 The translate

**`τ` and `τ⁻`**. For a finitely
generated module `M` over an Artin `R`-algebra, take a minimal projective presentation (projective
covers exist over Artinian rings, `TauCeti.exists_projectiveCover`), its transpose `Tr M`
(`TauCeti.AuslanderReitenTranspose`), and set `τ M = D_R (Tr M)` and `τ⁻ M = Tr (D_R M)`. Over
every ring Tau Ceti supplies the transpose half: `Tr M` does not depend on the minimal presentation
(`TauCeti.IsMinimalProjectivePresentation.nonempty_linearEquiv_auslanderReitenTranspose`), vanishes
exactly when `M` is projective
(`TauCeti.IsMinimalProjectivePresentation.subsingleton_auslanderReitenTranspose_iff_projective`), is
projective only when it is zero
(`TauCeti.IsSuperfluous.projective_auslanderReitenTranspose_iff_subsingleton`), and is
indecomposable when `M` is indecomposable of finite length and not projective
(`TauCeti.FiniteProjectivePresentation.isIndecomposableModule_auslanderReitenTranspose_iff`). The
target is the passage through `D_R` (2.2, 2.3): `τ M` is finitely generated and independent of the
presentation, `τ M = 0` exactly when `M` is projective, for indecomposable non-projective `M` it is
indecomposable and not injective, and `τ⁻ (τ M) ≅ M` ([ARS, Prop. IV.1.10(f), p. 107]). Over a
field, `TauCeti.AuslanderReitenTranslate`, the translate of a module `ModuleCat.arTranslate` and the
quiver translate `TauCeti.arTranslate` are this construction with `R = k`, and Tau Ceti supplies the
field case of the statements above.
Functorially, `τ = D_R ∘ Tr` is the composite of the stable transpose
(`TauCeti.stableTransposeEquivalence`) and the Matlis dual on stable categories, a functor from
finitely presented modules modulo projectives to modules modulo injectives; the statements above
concern its value computed from a minimal presentation.

**Checks.**

- For `A = ℤ/p²ℤ`, `τ (ℤ/pℤ) ≅ ℤ/pℤ`.
- `τ A = 0`.
- For `T₂(k)`, `τ` sends the simple non-projective module to the simple projective module.

*Needs:* 2.2's duality; Tau Ceti `TauCeti.AuslanderReitenTranspose`, `TauCeti.exists_projectiveCover`,
`ModuleCat.arTranslate`,
`TauCeti.IsMinimalProjectivePresentation.nonempty_linearEquiv_auslanderReitenTranspose`,
`TauCeti.IsMinimalProjectivePresentation.subsingleton_auslanderReitenTranspose_iff_projective`,
`TauCeti.IsSuperfluous.projective_auslanderReitenTranspose_iff_subsingleton`,
`TauCeti.FiniteProjectivePresentation.isIndecomposableModule_auslanderReitenTranspose_iff`.

### 4.2 The stable equivalence and the Auslander-Reiten formulas

**Stable equivalence**. `D_R` induces an
anti-equivalence between the projective stable category of `mod Aᵐᵒᵖ` and the injective stable
category of `mod A`. Composed with `TauCeti.stableTransposeEquivalence` it gives the equivalence
`τ : E/[P] ≌ E/[I]` for the abelian exact structure `E` on `mod A`.

**The defect formula.** Let `Λ` be an algebra over a commutative ring `k`, `I` an injective
`k`-module, `D = Hom_k(-, I)`, and `δ : 0 → A → B → C → 0` a short exact sequence of `Λ`-modules.
Define `δ_* = Coker(Hom(B, -) → Hom(A, -))` and `δ^* = Coker(Hom(-, B) → Hom(-, C))`. For finitely
presented `X`, `D δ^*(X) ≅ δ_*(D Tr X)`, naturally in `δ` and `X`; the right side does not depend on
the presentation, since `δ_*` vanishes on injectives ([Au78, Thm. III.4.1], with Krause's proof
[Kr03, Theorem]).

**Checks.**

- For `T₂(k)` and `δ : 0 → S₁ → P₂ → S₂ → 0`, at `X = S₂` both sides are `k` (`τ S₂ = S₁`).
- For the same `δ`, at `X = S₁` both sides are `0`.
- The swapped formula `D δ_*(X) ≅ δ^*(D Tr X)` gives `k` against `0` at `X = S₁`, so it fails.
- For split `δ` both defects vanish.

**The Auslander-Reiten formulas**. For finitely generated `M` and `N`, natural isomorphisms
`Ext¹_A(M, N) ≅ D_R (Hom_A(N, τ M) modulo maps factoring through injectives)` and
`Ext¹_A(M, N) ≅ D_R (Hom_A(τ⁻ N, M) modulo maps factoring through projectives)`. Over a field these
are [ASS, Thm. IV.2.13, pp. 117–118]. For Artin algebras, [ARS, Props. IV.4.5 and IV.4.6, p. 131]
prove the equalities of lengths, and the functorial isomorphisms are stated at the end of [ARS,
§IV.4, p. 132] without proof; the
target is the natural isomorphism. It is derived from the defect formula with `k = R` and
`I = E_R`. Taking `B` injective gives `D Ext¹(X, A) ≅ Hom(A, D Tr X)` modulo injectives, which
becomes the first formula by reflexivity of the finite-length module `Ext¹` (2.2); taking `B`
projective gives the second ([Kr03, Corollaries]). Over a field the first formula is Tau Ceti's
`LinearMap.auslanderReitenExtEquiv`, natural in `N` by
`LinearMap.auslanderReitenExtEquiv_naturality`. With the stable equivalence, the first
makes `τ` an Auslander-Reiten duality for `mod A`, whose Ext-trivial quotients are the two stable
categories (3.2).

**Checks.**

- For `M` projective both sides vanish.
- For `A = ℤ/p²ℤ` and `M = N = ℤ/pℤ`, both sides have length 1.
- For `A = k` (semisimple), every module is projective and injective, and both sides vanish.

*Needs:* 4.1's translate; 3.1's exact sequences; 2.2's duality; 3.2's Ext-trivial ideals; 3.5's
definition of duality; Tau Ceti `TauCeti.stableTransposeEquivalence`,
`TauCeti.ExactStructure.ProjectiveStableCategory`, `LinearMap.auslanderReitenExtEquiv`;
Tau Ceti `TauCeti.ExactStructure.InjectiveStableCategory`.

### 4.3 Almost-split sequences, source and sink maps

**Almost-split sequences** (`exists_isAlmostSplit`, in `Suggested.lean`). For every indecomposable
non-projective finitely generated module `M` there is an almost-split sequence `0 → τ M → Y → M → 0`
in `mod A`, unique up to isomorphism (`CategoryTheory.ShortComplex.IsAlmostSplit.nonempty_iso`,
`mod A` being abelian), and dually, for every indecomposable non-injective finitely generated
module `M`, an almost-split sequence `0 → M → Y → τ⁻ M → 0` in `mod A`
(`exists_isAlmostSplit_of_not_injective`, in `Suggested.lean`) ([ARS, Thm. V.1.15, p. 145]); this
is 3.5 applied to `mod A`. Equivalently, every simple contravariant functor on `mod A` is finitely
presented, and dually. Over a field the existence theorems are Tau Ceti's
`ModuleCat.exists_isAlmostSplit_arTranslate` and `ModuleCat.exists_isAlmostSplit_of_not_injective`,
their case `R = k`, both of which QuiverRepresentations 6E consumes.

**Source and sink maps**. Every indecomposable finitely
generated module `M` has a minimal right almost-split map `Y → M` (for `M` projective, the inclusion
of its radical) and a minimal left almost-split map `M → Y'` (for `M` injective, the quotient by its
socle). A map `h : X → M` with `X ≠ 0` is irreducible exactly when there is `h' : X' → M` such that
`(h, h') : X ⊕ X' → M` is minimal right almost split. For non-projective `M` it is equivalent to
`CategoryTheory.ShortComplex.IsAlmostSplit.isIrreducibleMorphism_iff_exists_isSplitMono`, applied
to the almost-split sequence ending at `M`. The existence of source and sink maps and the criterion
are not located in a read source.

**Checks.**

- For `ℤ/p²ℤ`, the almost-split sequence ending at `ℤ/pℤ` is `0 → ℤ/pℤ → ℤ/p²ℤ → ℤ/pℤ → 0`.
- For `T₂(k)`, the almost-split sequence has the projective-injective module as middle term.
- The sink map of the projective `ℤ/p²ℤ` over `ℤ/p²ℤ` is the inclusion `pℤ/p²ℤ → ℤ/p²ℤ`.

*Needs:* 3.5's existence; 4.2's formulas; 3.4's functorial picture; Tau Ceti
`TauCeti.IsIrreducibleMorphism`, `ModuleCat.exists_isAlmostSplit_arTranslate`,
`ModuleCat.exists_isAlmostSplit_of_not_injective`.

### Examples

`ℤ/p²ℤ`, `k[ε]/(ε²)` and `T₂(k)` are representation-finite with explicit almost-split sequences;
`ℤ/p²ℤ` is not an algebra over a field, and the first two are local.

### Dependencies

Layers 2 and 3; Tau Ceti's transpose and its stable equivalence.

## Layer 5: the valued Auslander-Reiten quiver

### 5.1 Irreducible-morphism bimodules and valuations

**`Irr(M, N)`**. The carrier is Tau Ceti's `TauCeti.irreducibleMorphismSpace k M N`, the quotient
`rad(M, N) / rad²(M, N)` for a `k`-linear category, with its class map
`TauCeti.irreducibleMorphismMk` and universal property `TauCeti.irreducibleMorphismLift`; for an
unenriched preadditive category take `k = ℤ`. Composition makes it a bimodule over the residue
rings `F_N = End N / rad (End N)` (acting by composition after) and `F_M = End M / rad (End M)`
(acting by composition before, as a module over the residue ring of `(End M)ᵐᵒᵖ`), which are
division rings when `M` and `N` have local endomorphism rings: Tau Ceti's
`TauCeti.instModuleResiduePostcomp`, `TauCeti.instModuleResiduePrecomp` and
`TauCeti.instSMulCommClassResidue`. For indecomposable finitely generated modules over an Artin
algebra it is finite-dimensional over each, and its two dimensions form the **valuation**
`(a_{MN}, b_{MN})`, with `a_{MN}` the dimension over `F_N` and `b_{MN}` over `F_M`
([INP, Def. 3.11(2)], whose `(d_{MN}, d'_{MN})` is `(b_{MN}, a_{MN})` here).

**Checks.**

- For `ℤ/p²ℤ`, both arrows between `ℤ/pℤ` and `ℤ/p²ℤ` have valuation `(1, 1)`.
- For the `ℝ`-algebra `A` of upper triangular `2 × 2` matrices with diagonal entries in `ℝ` and `ℂ`
  and corner entry in `ℂ`, for an irreducible map between two of its indecomposables the carrier
  has real dimension 2 and the residue actions give the dimensions `(1, 2)`; the successive valuations along
  the almost-split sequence are `(1, 2)` and `(2, 1)`, and the middle term has multiplicity 1;
  reversing the two dimensions would predict 2.
- Over an algebraically closed field the valuations are `(n, n)` with `n = dim_k Irr(M, N)`.

*Needs:* 0.6's radical; Tau Ceti `TauCeti.irreducibleMorphismSpace`, `TauCeti.irreducibleMorphismMk`,
`TauCeti.irreducibleMorphismLift`, `TauCeti.jacobsonRadicalSq`, `TauCeti.instModuleResiduePostcomp`,
`TauCeti.instModuleResiduePrecomp`, `TauCeti.instSMulCommClassResidue`.

### 5.2 Valued translation quivers

**Valued translation quivers**. A quiver whose arrows carry
pairs of positive integers, with a partial injection `τ` on vertices such that for every vertex `z`
in the domain of `τ` and every vertex `w`, there is an arrow `τ z → w` exactly when there is an arrow
`w → z`, and the valuation of `τ z → w` is that of `w → z` with the two entries exchanged ([ARS,
§VII.1], with Prop. VII.1.5, p. 231, for the valuation under `τ`).

API: valued translation quivers are transported along isomorphisms of valued quivers compatible
with the translations; the opposite quiver, with the inverse partial translation and the two entries
of each valuation exchanged, is again a valued translation quiver.

**Checks.**

- The quiver with one vertex, no arrows and empty `τ` is a valued translation quiver.
- The opposite of the two-arrow quiver with valuations `(1, 2)` and `(2, 1)` carries the valuations
  `(2, 1)` and `(1, 2)`, and is a valued translation quiver for the inverse translation.
- The two-vertex quiver of `ℤ/p²ℤ` with `τ [ℤ/pℤ] = [ℤ/pℤ]` and both valuations `(1, 1)` is one.
- Giving the translated arrow the same valuation `(1, 2)` as the original arrow, instead of
  `(2, 1)`, violates the condition.

*Needs:* Mathlib `Quiver`.

### 5.3 The valued Auslander-Reiten quiver

**The quiver**. Vertices the isomorphism classes of indecomposable
finitely generated `A`-modules, an arrow `[M] → [N]` exactly when `Irr(M, N) ≠ 0`, labelled by its
valuation, with `τ` defined exactly on the non-projective vertices.

**Multiplicities**. In the almost-split sequence
`0 → τ Z → Y → Z → 0`, the number of copies of an indecomposable `W` among the summands of `Y` equals
`b_{WZ}`, and also equals `a_{τZ,W}` ([ARS, Prop. VII.1.3, p. 230]).

**The mesh.** The valued Auslander-Reiten quiver is a valued translation quiver.

**Over a field.** For `A` over a field `k`, `dim_k Irr(M, N) = b_{MN} · dim_k F_M`; this recovers the
arrow counts `TauCeti.IrreducibleMorphismQuiver.card_arrows` of the pinned quiver of irreducible
morphisms. When `F_M = F_N = k`, the valuation is `(n, n)` with `n = dim_k Irr(M, N)`.

**Checks.**

- For `ℤ/p²ℤ`, the quiver has the two arrows `[ℤ/pℤ] → [ℤ/p²ℤ]` and `[ℤ/p²ℤ] → [ℤ/pℤ]`.
- For `T₂(k)` it is the mesh with three vertices and two arrows.
- For the real-complex triangular algebra of 5.1 it has an arrow whose valuation is not of the form
  `(n, n)`.

*Needs:* 5.1's valuations; 5.2's valued translation quivers; 4.3's almost-split sequences; Tau Ceti
`CategoryTheory.ShortComplex.IsAlmostSplit.rightRadicalQuotientEquiv` and
`CategoryTheory.ShortComplex.IsAlmostSplit.leftRadicalQuotientEquiv`
(`Hom(W, Y) / rad(W, Y) ≅ Irr(W, Z)` and its dual), from which the multiplicities are read off.

### Examples

The real-complex triangular algebra is the test case for valuations that are not symmetric.

### Dependencies

Layers 0 and 4.

## Layer 6: finiteness theorems

### 6.1 Representation-finite Artin algebras and the Harada-Sai lemma

**Representation-finite** (supplied). Tau Ceti's `TauCeti.IsRepresentationFinite A`: `mod A` has
finitely many isomorphism classes of indecomposable objects (`Skeleton` of the full subcategory of
finitely generated indecomposable modules is finite; `TauCeti.isRepresentationFinite_iff`).

**The Harada-Sai lemma** (`chainComp_eq_zero_of_length_le`, in `Suggested.lean`, with the auxiliary
`chainComp`). Let `M₀, …, Mₙ` be indecomposable modules of length at most `b`, and
`fᵢ : Mᵢ₋₁ ⟶ Mᵢ` non-isomorphisms. If `n ≥ 2 ^ b - 1`, then `fₙ ∘ ⋯ ∘ f₁ = 0` ([ARS, Cor. VI.1.3,
p. 193], with the technical bound in Lemma VI.1.2, p. 192; [ASS, Lemma IV.5.2, pp. 139–140], with
Example IV.5.3, p. 141, showing that the bound is best possible). [HS, Lemma 12, p. 339] proves
only that some composite vanishes. Consequently, if `A` is representation-finite
and every indecomposable has length at most `b`, then
the `(2 ^ b - 1)`-th power of the radical ideal of `mod A` (0.6) is zero. That some power is zero
is Tau Ceti's `TauCeti.IsRepresentationFinite.exists_jacobsonRadicalIdeal_pow_eq_bot`; the target
is the bound `2 ^ b - 1`.

**Checks.**

- For `b = 1`, a single non-isomorphism between simple modules is zero.
- For `B = k[ε]/(ε²)`, with `b = 2`, the chain `B → k → B` of two non-isomorphisms has nonzero
  composite `ε`, while every chain of `3 = 2² - 1` non-isomorphisms between `k` and `B` is zero.
- For the Kronecker algebra the lengths are unbounded, and no power of the radical of `mod A` is
  zero.

*Needs:* 0.6's radical ideal; Mathlib `Module.length`, `CategoryTheory.Indecomposable`; Tau Ceti
`TauCeti.IsRepresentationFinite`.

### 6.2 Auslander's theorem and the first Brauer-Thrall conjecture

**Auslander's theorem**. Let `A` be
connected (`0` and `1` are its only central idempotents) and let `𝒞` be a weakly connected component
of the valued Auslander-Reiten quiver of `A` (Mathlib's `Quiver.WeaklyConnectedComponent`). If the lengths of the modules in
`𝒞` are bounded, then `𝒞` is the whole quiver, and `A` is representation-finite ([ARS, Thm.
VI.1.4, p. 193]; Auslander, *Representation theory of Artin algebras II*). The unions of
components are the classes of finitely generated indecomposable modules that are closed under
isomorphism and under irreducible maps in both directions; in this form the theorem is
`forall_mem_and_isRepresentationFinite_of_length_le`, in `Suggested.lean`.

**The first Brauer-Thrall conjecture** (`isRepresentationFinite_of_length_le`, in `Suggested.lean`). If the
lengths of the indecomposable finitely generated `A`-modules are bounded, then `A` is
representation-finite (Roiter; [ARS, Cor. VI.1.5, p. 194]).

**The infinite radical** (`isRepresentationFinite_iff_forall_mem_jacobsonRadicalIdeal_pow`, in
`Suggested.lean`). `rad^∞` is the intersection of the powers of the radical ideal of `mod A` (0.6),
and `A` is representation-finite exactly when `rad^∞` is zero (Auslander, *Representation theory of
Artin algebras II*). The forward direction follows from
`TauCeti.IsRepresentationFinite.exists_jacobsonRadicalIdeal_pow_eq_bot`.

**Connectedness.** For a connected representation-finite `A`, the valued Auslander-Reiten quiver is
weakly connected.

**Checks.**

- For `ℤ/p²ℤ`, the quiver is one component of bounded length, and the algebra is
  representation-finite.
- For `k × k`, which is not connected, the quiver has two components.
- For the Kronecker algebra, the preprojective component has unbounded lengths and is not the whole
  quiver, and `rad^∞ ≠ ⊥`.

*Needs:* 6.1's Harada-Sai lemma; 5.3's valued quiver; 4.3's almost-split sequences; Mathlib
`Quiver.WeaklyConnectedComponent`.

### Examples

`k[ε]/(ε²)` realizes the Harada-Sai bound for `b = 2` exactly; the Kronecker algebra is the
representation-infinite control.

### Dependencies

Layers 0, 4 and 5.

## Layer 7: Morita theory, global and dominant dimension, and the correspondences

### 7.1 Projectivization and Morita theory

**Projectivization**. For a finitely generated `A`-module `M` with
`Γ = Module.End A M`, `Hom_A(M, -)` is an equivalence from `add M` (direct summands of finite sums of
copies of `M`) to the finitely generated projective right `Γ`-modules, and `Hom_A(-, M)` is an
anti-equivalence from `add M` to the finitely generated projective left `Γ`-modules; both send `M` to
`Γ` ([ARS, Prop. II.2.1, p. 33]). With 1.3, `mod (add M)` is the category of finitely presented
right `Γ`-modules. `Γ` is an Artin `R`-algebra, with Mathlib's scoped `ModuleCat.Algebra` instances.

**The double centralizer**. If `M` is a generator of `mod A`, the
action map `A → Module.End Γ M` is a ring isomorphism.

**Morita theory for Artin algebras**.
For a finitely generated projective generator `P` of `mod A`, 1.3 gives `mod A ≌` the finitely
presented right `Module.End A P`-modules, and `IsMoritaEquivalent R A (Module.End A P)ᵐᵒᵖ` follows
from Mathlib's `IsMoritaEquivalent.matrix` and Tau Ceti's `IsIdempotentElem.isMoritaEquivalent_corner`,
since `(Module.End A P)ᵐᵒᵖ ≅ e Matₙ(A) e` for a full idempotent `e`. Hence an `R`-linear equivalence
`mod A ≌ mod B` exists exactly when `IsMoritaEquivalent R A B`; one direction restricts the
equivalence of module categories (`CategoryTheory.Equivalence.finiteModulesEquivalence`). A Morita
equivalence of Artin algebras preserves projectives, injectives, projective-injectives,
indecomposables, minimal injective coresolutions, generator-cogenerators and additive generators;
so it preserves representation-finiteness, global dimension and dominant dimension.

**Checks.**

- For `M = A`, `Γ ≅ Aᵐᵒᵖ`, and the double centralizer is the identity of `A`.
- For `P = Aⁿ`, `Module.End A P ≅ Matₙ(A)ᵐᵒᵖ`, and the Morita equivalence is `IsMoritaEquivalent.matrix`.
- `k` and `k × k` are not Morita equivalent: `mod k` has one indecomposable up to isomorphism and
  `mod (k × k)` has two.

*Needs:* 1.3's progenerators; 0.5's additive generators; Mathlib `IsMoritaEquivalent`; Tau Ceti
`IsIdempotentElem.isMoritaEquivalent_corner`, `CategoryTheory.Equivalence.finiteModulesEquivalence`.

### 7.2 Global dimension

**Global dimension of a ring** (supplied). For an arbitrary ring `A`, the left global dimension is
Tau Ceti's `TauCeti.globalDimension A`, the supremum of the projective dimensions (Mathlib's
`CategoryTheory.projectiveDimension` in `ModuleCat A`) of all left `A`-modules, with the criteria
`TauCeti.globalDimension_le_iff`, `TauCeti.globalDimension_le_iff_hasProjectiveDimensionLE` and
`TauCeti.globalDimension_le_tfae`; the right global dimension is `TauCeti.globalDimension Aᵐᵒᵖ`. On
a commutative ring it is the same supremum as PurityOfBranchLocus §0.3's
`TauCetiRoadmap.PurityOfBranchLocus.globalDimension`. The targets of this subsection are the
comparison of left and right global dimension and the formula for semiprimary rings.

**Auslander's theorems.** For an arbitrary ring, the cyclic modules `A ⧸ I` bound the left global
dimension: Tau Ceti's `TauCeti.globalDimension_le_tfae`, from
`ModuleCat.hasProjectiveDimensionLE_of_quotients` ([Au55, Thm. 1, p. 68]); with
`TauCeti.globalDimension_eq_bot_iff` it gives the global dimension as the supremum over the cyclic
modules, and over the finitely generated ones; for a ring that is left and right Noetherian the
left and right global dimensions agree (`globalDimension_mulOpposite`, in `Suggested.lean`;
[Au55, Cor. 5, p. 70], from Thm. 4); and for a semiprimary ring, in particular an Artin algebra,
both equal the projective dimension of `A ⧸ J(A)`
(`globalDimension_eq_projectiveDimension_quotient`, in `Suggested.lean`; [Au55, Cor. 11(b) and
Cor. 9, p. 73]). For Artin algebras the global dimension is written `gl.dim`.

**Checks.**

- The zero ring has global dimension `⊥` (`TauCeti.globalDimension_eq_bot_iff`), since a zero
  object has projective dimension `⊥`; both sides of each formula above are `⊥` there.
- A field has global dimension `0`; over `ℤ` the cyclic module `ℤ/2ℤ` has projective dimension 1,
  which realizes both the cyclic and the finitely generated supremum `1`.
- For `B = k[ε]/(ε²)`, `B ⧸ J(B) = k` has the periodic resolution `⋯ → B → B → k → 0` by
  multiplication by `ε`, so its projective dimension, and the global dimension of `B`, is
  infinite.

*Needs:* Mathlib `CategoryTheory.projectiveDimension`, `IsNoetherianRing`, `IsSemiprimaryRing`; Tau
Ceti `TauCeti.globalDimension`, `TauCeti.globalDimension_le_tfae`.

### 7.3 Dominant dimension

**Dominant dimension** (`HasProjectiveInjectiveCoresolution` and `dominantDimension`, in
`Suggested.lean`). For a ring `Γ` and `n : ℕ`, `Γ` has a **projective-injective coresolution with
`n` terms** when there is an exact sequence `0 → Γ → I⁰ → ⋯ → Iⁿ⁻¹` of left `Γ`-modules, exact at
`Γ` and at `I⁰, …, Iⁿ⁻²`, with every `Iⁱ` finitely generated, projective and injective. In Lean the
sequence is a `CategoryTheory.ComposableArrows (ModuleCat Γ) (n + 1)` satisfying
`ComposableArrows.Exact`, with a zero object in position 0 and the regular module in position 1, so
that exactness at `Γ` says that `Γ → I⁰` is a monomorphism. For `n = 0` the sequence is `0 → Γ`,
and the condition always holds. The **dominant dimension** `dom.dim Γ = dominantDimension Γ` is the
supremum in `ℕ∞` of the `n` for which it holds. The definition is stated for any ring, of left
modules, as `TauCeti.globalDimension` is, with no assumptions it does not use, but it is the
dominant dimension only for Artin algebras (the third item below). For other rings the established
notion asks the terms of the minimal injective coresolution to be flat rather than projective
([Ho, p. 275], for any ring); the two numbers already differ for `ℤ` (see the checks), and the flat
version is out of scope (see "Scope and ownership"). Xi keeps the name *dominant dimension* for the
projective version over Artin algebras and calls the flat version, following Hoshino, the
*flat-dominant dimension* ([Xi, §1]). The first two items below hold for any ring and the others
are for Artin algebras. API:

- truncation: dropping the last term of a coresolution with `n + 1` terms leaves one with `n`
  terms, so `n ≤ dom.dim Γ` exactly when `Γ` has a projective-injective coresolution with `n`
  terms;
- `dom.dim Γ ≥ 2` exactly when there is an injective copresentation `0 → Γ → I⁰ → I¹` by finitely
  generated projective-injective modules, over any ring, by truncation and the case `n = 2`;
- **the minimal injective coresolution**: for an Artin algebra `Γ` with minimal injective
  coresolution `0 → Γ → E⁰ → E¹ → ⋯` of the left regular module (2.3), `n ≤ dom.dim Γ` exactly when
  `E⁰, …, Eⁿ⁻¹` are projective, so `dominantDimension Γ` is the dominant dimension of [ARS, §VI.5,
  p. 211]. The terms `Eⁱ` are finitely generated (2.3), so the truncated minimal coresolution is a
  witness when its first `n` terms are projective. Conversely, the minimal coresolution is a
  termwise direct summand of any injective coresolution `0 → Γ → I⁰ → ⋯ → Iⁿ⁻¹`, by induction on
  cosyzygies: an injective module containing `M` contains an injective hull of `M` as a direct
  summand, so if the `i`-th cosyzygy of `I` is the `i`-th cosyzygy of `E` plus an injective module,
  then `Iⁱ` is `Eⁱ` plus an injective module, and the `(i + 1)`-st cosyzygies are again related in
  this way; and direct summands of projective-injective modules are projective-injective. The
  minimal version does not depend on the chosen minimal coresolution, since minimal injective
  coresolutions are unique up to isomorphism (uniqueness of injective hulls,
  `TauCeti.IsInjectiveEnvelope.exists_linearEquiv`);
- dominant dimension is invariant under Morita equivalence (7.1);
- **left-right symmetry** (`dominantDimension_mulOpposite`, in `Suggested.lean`): for an Artin
  algebra, `dominantDimension Γᵐᵒᵖ = dominantDimension Γ`. Hoshino proves this for the flat version
  over left and right Noetherian rings, in the form that `dom.dim ≥ n` holds on the left exactly
  when it holds on the right, for every `n ≥ 1` ([Ho, Theorem, p. 275]); for Artinian rings he
  notes that his definition agrees with Tachikawa's and that the theorem was already established by
  Tachikawa ([Ho, p. 275], citing Tachikawa, *Quasi-Frobenius Rings and Generalizations*). The
  value `0` is symmetric because the statement covers every `n ≥ 1`.

The first three items are not located in a read source.

**Checks.**

- For `T₂(k)` the copresentation condition fails, so `dominantDimension T₂(k) < 2`, and for
  `End_B(B ⊕ S)` with `B = k[ε]/(ε²)` and `S = k` it holds.
- `B = k[ε]/(ε²)` is self-injective, so `0 → B → B → 0 → 0 → ⋯`, with the zero module as a
  finitely generated projective-injective module, gives coresolutions with any number of terms, and
  `dominantDimension B = ⊤`; the same holds for every left self-injective ring, and for the zero
  ring.
- `dominantDimension ℤ = 0`: a nonzero finitely generated projective `ℤ`-module is free and so not
  divisible, hence not injective, so the only finitely generated projective-injective `ℤ`-module is
  `0`, and `ℤ → 0` is not a monomorphism. In the flat version the minimal injective coresolution
  `0 → ℤ → ℚ → ℚ/ℤ → 0` has `ℚ` flat and `ℚ/ℤ` not flat, giving `1`. So the two notions differ
  outside Artin algebras ([Xi, §1]).
- For the path algebra of `• → •` (that is, `T₂(k)`), the dominant dimension is 1: the injective
  hull of the simple projective module is projective-injective, and its cokernel, the other simple
  module, is injective but not projective.
- For `B = k[ε]/(ε²)`, `End_B(B ⊕ k)` has dominant dimension 2.

*Needs:* 2.3's minimal injective coresolutions; Mathlib `CategoryTheory.ComposableArrows`,
`CategoryTheory.ComposableArrows.Exact`, `CategoryTheory.Projective`, `CategoryTheory.Injective`.

### 7.4 The Morita-Tachikawa correspondence

**Generator-cogenerators** (`IsGeneratorCogenerator`, in `Suggested.lean`). An object `M` of
`mod A` that is a generator and a cogenerator of `mod A`, that is, a separator and a coseparator of
`FGModuleCat A` (`CategoryTheory.IsSeparator`, `CategoryTheory.IsCoseparator`). API:

- over any ring, `M` is a generator of `mod A` exactly when `A ∈ add M`, with `add M` the
  additive closure of 0.5 in `FGModuleCat A`, that is, `A` is a direct summand of a finite
  biproduct of copies of `M` (`isSeparator_iff_exists_retract`, in `Suggested.lean`, which states
  the unfolding `∃ n, Nonempty (Retract (FGModuleCat.of A A) (⨁ fun _ : Fin n ↦ M))`): for a
  separator, the quotient map from `A` onto `A` modulo the trace of `M` is a morphism of `mod A`
  that kills every map `M ⟶ A`, so it is zero; then finitely many maps `M ⟶ A` have images
  summing to `A`, and the resulting surjection `Mⁿ ⟶ A` splits; conversely every finitely
  generated module is a quotient of some `Aᵐ`;
- for an Artin algebra, `M` is a cogenerator of `mod A` exactly when `D_R A ∈ add M` (the same
  additive closure): a coseparator `M` of the finite-length category `mod A` admits an embedding
  of every object into some `Mⁿ`, which splits for the injective object `D_R A`; conversely every
  finitely generated module embeds into a finite sum of copies of `D_R A` (2.3);
- for an Artin algebra, `M` is a generator-cogenerator exactly when every indecomposable projective
  and every indecomposable injective object of `mod A` is a direct summand of `M`
  (`isGeneratorCogenerator_iff_forall_indecomposable`, in `Suggested.lean`), from the two previous
  items, the Krull-Schmidt property of `mod A` (0.5) and the finitely generated injective hulls of
  2.3;
- the predicate is invariant under isomorphism and under adding direct summands, and an `R`-linear
  equivalence `mod A ≌ mod A'` carries generator-cogenerators to generator-cogenerators.

These characterizations are not located in a read source.

**Checks.**

- For `B = k[ε]/(ε²)` and its simple module `S`, `B` and `B ⊕ S` are generator-cogenerators.
- `S` is not a generator: finite sums of copies of `S` are semisimple, and `B` is not, so
  `B ∉ add S`.
- For any Artin algebra, `A ⊕ D_R A` is a generator-cogenerator.
- The Artin hypothesis of the indecomposable description is needed. `mod ℤ` has no nonzero
  injective object: a nonzero finitely generated abelian group has a direct summand `ℤ` or `ℤ/pᵏℤ`
  with `k ≥ 1`, which would be injective too, but the monomorphisms `2 : ℤ ⟶ ℤ` and
  `ℤ/pᵏℤ ⟶ ℤ/p²ᵏℤ` do not split. So every indecomposable projective and every indecomposable
  injective object of `mod ℤ` is a direct summand of `ℤ`. But `ℤ` is not a cogenerator of `mod ℤ`:
  every map `ℤ/2ℤ ⟶ ℤ` is zero.

*Needs:* 0.5's Krull-Schmidt property of `mod A`; 2.3's duality for Artin algebras and injective
hulls; Mathlib `CategoryTheory.IsSeparator`, `CategoryTheory.IsCoseparator`,
`CategoryTheory.Retract`.

**Endomorphism algebras.** For `M` in `mod A`, `Module.End A M` (in Lean `Module.End A M.obj`, for
`M : FGModuleCat A`) is an `R`-algebra through Mathlib's scoped `ModuleCat.Algebra` instances, and
every isomorphism of endomorphism rings in this subsection and the next is an `R`-algebra
isomorphism. A ring isomorphism does not suffice: for `R = k × k` acting on `A = A' = k` through
the two projections, both endomorphism rings are `k`, but no `R`-linear equivalence exists, since
`(1, 0)` acts as the identity on one category and as zero on the other.

**Forward** (`two_le_dominantDimension_end`, in `Suggested.lean`). If `M` is a generator-cogenerator
of `mod A`, then `dom.dim (Module.End A M) ≥ 2`.

**Converse** (`exists_algEquiv_end_of_two_le_dominantDimension`, in `Suggested.lean`). For an Artin
algebra `Γ` with `dom.dim Γ ≥ 2`, let `Q` be the sum of the indecomposable projective-injective left
`Γ`-modules, one of each isomorphism class, and `B = Module.End Γ Q`; then `Q` is a
generator-cogenerator of `mod B`, and the action map `Γ → Module.End B Q` is an `R`-algebra
isomorphism.

**The correspondence** (`exists_linear_equivalence_of_algEquiv_end`, in `Suggested.lean`). Pairs
`(A, M)` with `M` a generator-cogenerator of `mod A` are identified when an `R`-linear equivalence
`mod A ≌ mod A'` carries `M` itself to an object isomorphic to `M'`. The constructions
`(A, M) ↦ Module.End A M` and `Γ ↦ (Module.End Γ Q, Q)` are inverse bijections between these
classes and the `R`-algebra isomorphism classes of Artin algebras of dominant dimension at least
two: an equivalence carrying `M` to `M'` induces an isomorphism of endomorphism algebras, the
converse gives surjectivity, and two generator-cogenerators with isomorphic endomorphism algebras
are related by an `R`-linear equivalence carrying one to the other. Over a field this is [Mü, Thm.
2, p. 401]; over a commutative Artinian ring the same argument runs with `D_R` in place of
`Hom_k(-, k)`, and this general case is this roadmap's own deduction from 2.3 and 7.1. Identifying
pairs only up to `add M`, which forgets multiplicities, would not be compatible with isomorphism
classes of endomorphism algebras.

**Checks.**

- `(k, k)` and `(k, k²)` are different classes of pairs, with endomorphism algebras `k` and
  `Mat₂(k)` of dimensions 1 and 4, although `add k = add k² = mod k`.
- `(k, k)` and `(Mat₂(k), k²)` are the same class: the Morita equivalence `mod k ≌ mod Mat₂(k)`
  carries `k` to the simple module `k²`, and both endomorphism algebras are `k`.
- For a self-injective `A`, `M = A` is a generator-cogenerator, and `Γ ≅ Aᵐᵒᵖ` has infinite
  dominant dimension; `T₂(k)` has dominant dimension 1, so it is not the endomorphism algebra of a
  generator-cogenerator.

*Needs:* 7.1's projectivization and double centralizer; 7.3's dominant dimension; 2.3's
injective hulls.

### 7.5 The Auslander correspondence

**Auslander algebras** (`IsAuslanderAlgebra`, in `Suggested.lean`). An Artin algebra `Γ` is an
**Auslander algebra** when `gl.dim Γ ≤ 2 ≤ dom.dim Γ` ([ARS, §VI.5, p. 209], where `dom.dim Γ ≥ 2`
is written as the projectivity of the first two terms of the minimal injective coresolution). The
Lean predicate is `TauCeti.globalDimension Γ ≤ 2 ∧ 2 ≤ dominantDimension Γ`, stated for any ring
like `dominantDimension` (7.3), and it is the notion of [ARS] only for Artin algebras.

**Forward** (`isAuslanderAlgebra_end`, in `Suggested.lean`; `IsAdditiveGenerator`, in
`Suggested.lean`). If `M` is an additive generator of `mod A` (0.5, in `FGModuleCat A`; it exists
exactly when `A` is representation-finite), that is, `add M = mod A`, then `Γ = Module.End A M` is
an Auslander algebra. The finitely presented right `Γ`-modules form `mod (mod A)` and have
projective dimension at most two (1.4); so the right global dimension of `Γ` is at most two, and so
is its left global dimension (7.2), `TauCeti.globalDimension Γ ≤ 2`. An additive generator is a
generator-cogenerator, so `dom.dim Γ ≥ 2` (7.4). ([ARS, Prop. VI.5.4(a), p. 213], for nonsemisimple
`A`, where both dimensions are exactly `2`; for semisimple `A`, `Γ` is semisimple, of global
dimension `0` or `⊥`, and of dominant dimension `⊤`.)

**Converse** (`exists_isAdditiveGenerator_algEquiv_end`, in `Suggested.lean`). If `Γ` is an
Auslander algebra, the generator-cogenerator `Q` of 7.4 is an additive generator of `mod B`, and
`Γ ≅ Module.End B Q` as `R`-algebras ([ARS, Prop. VI.5.6, p. 214]).

**Morita classes** (`isMoritaEquivalent_end_iff`, in `Suggested.lean`). For additive generators
`M` of `mod A` and `M'` of `mod A'`, `IsMoritaEquivalent R (Module.End A M) (Module.End A' M')`
holds exactly when `IsMoritaEquivalent R A A'`. For `←`, an `R`-linear equivalence `mod A ≌ mod A'`
(7.1) carries `M` to an additive generator `N` of `mod A'`, with `Module.End A M ≅ Module.End A' N`;
and `add N = add M' = mod A'`, so projectivization (7.1) identifies the finitely generated
projective modules over `Module.End A' N` and `Module.End A' M'` with `add N = add M'`, and the two
rings are Morita equivalent (7.1). In particular the Morita class of `Module.End A M` does not
depend on the additive generator `M`. For `→`, a Morita equivalence of `Γ = Module.End A M` and
`Γ' = Module.End A' M'` matches their projective-injective modules, so the rings
`Module.End Γ Q` and `Module.End Γ' Q'` of 7.4 are Morita equivalent; up to opposite rings they are
Morita equivalent to `A` and `A'` ([ARS, Prop. VI.5.4(b), p. 213]), and Morita equivalence of Artin
algebras passes to opposite rings through the duality `D` of Layer 2; hence `A` and `A'` are Morita
equivalent.

[ARS] write `Γ_M = End_A(M)ᵒᵖ` where this README and `Suggested.lean` use `Module.End A M`. The two
differ by passing to opposite rings, which preserves Auslander algebras by the left-right symmetry
of global dimension (7.2, `globalDimension_mulOpposite`) and of dominant dimension (7.3,
`dominantDimension_mulOpposite`), and preserves Morita equivalence as above.

**The bijection** (`exists_equiv_quotient_moritaSetoid`, on `moritaSetoid`, in `Suggested.lean`).
Bundle Artin `R`-algebras in `Type u` as `AlgCat R` with `Module.Finite R`, and let `moritaSetoid`
be Morita equivalence over `R`, an equivalence relation by Mathlib's `IsMoritaEquivalent.refl`,
`IsMoritaEquivalent.symm` and `IsMoritaEquivalent.trans`. Then `A ↦ Module.End A M`, for an
additive generator `M` of `mod A`, induces a bijection from the Morita classes of
representation-finite Artin `R`-algebras onto the Morita classes of Auslander algebras that are
Artin `R`-algebras ([ARS, §VI.5, p. 209]; Auslander, *Representation dimension of Artin
algebras*). [ARS, Thm. VI.5.7, p. 215] states it for nonsemisimple algebras on both sides, where
both dimensions of `Γ` are exactly `2`. The semisimple classes correspond to each other separately:
for semisimple `A`, `Module.End A M` is semisimple, and a semisimple Artin algebra is an Auslander
algebra, of dominant dimension `⊤`, which arises as `Module.End A M` with `A` semisimple; the zero
algebra corresponds to itself. It is well defined and injective by `isMoritaEquivalent_end_iff`,
surjective by the converse, and lands in Auslander algebras by the forward direction. The Lean
statement asks for an `Equiv` of the two quotients that sends the class of `A` to the class of `Γ`
whenever `Γ ≅ Module.End A M` for an additive generator `M`; as every representation-finite Artin
algebra has an additive generator (0.5), this determines the `Equiv`. At the level of pairs, the
Morita-Tachikawa bijection of 7.4 restricts to a bijection between pairs `(A, M)` with `M` an
additive generator, up to `R`-linear equivalences carrying `M` to `M'`, and `R`-algebra
isomorphism classes of Auslander algebras.

**Checks.**

- For `B = k[ε]/(ε²)` and `M = B ⊕ k`, `End_B(M)` has dimension 5 over `k`, global dimension 2 and
  dominant dimension 2, and the converse reconstructs `B`.
- `B` itself has infinite dominant dimension but infinite global dimension, so dominant dimension
  alone does not give the conclusion.
- For a nonzero semisimple `A` and an additive generator `M`, `Module.End A M` is semisimple, of
  global dimension 0; for `A = M = 0` it is the zero algebra, of global dimension `⊥`. Over
  `Mat₂(k) = End_k(k²)` every module has projective dimension at most 0: `pd(k²) = 0`, and the zero
  module has `pd(0) = ⊥`.
- For `A = k`, the additive generators `k` and `k ⊕ k` give `k` and `Mat₂(k)`, which are Morita
  equivalent, as `isMoritaEquivalent_end_iff` requires; the bijection sends the class of `k` to the
  class of `k`.

*Needs:* 7.4's correspondence; 1.4's projective dimension bound; 0.5's additive generators; 7.1's
Morita theory and projectivization; 7.2's global dimension and 7.3's dominant dimension, with their
left-right symmetry; Mathlib `AlgCat`, `IsMoritaEquivalent` with `IsMoritaEquivalent.refl`,
`IsMoritaEquivalent.symm` and `IsMoritaEquivalent.trans`, and `Quotient`; 2.3's duality for Artin
algebras; Tau Ceti `TauCeti.IsRepresentationFinite` (6.1).

### Examples

`End_B(B ⊕ k)` for `B = k[ε]/(ε²)`, of dimension 5, and `End_A(ℤ/p²ℤ ⊕ ℤ/pℤ)` for `A = ℤ/p²ℤ`, are
Auslander algebras, with global dimension 2 and dominant dimension 2. For the zero algebra every
module is zero, and the global dimension is `⊥`.

### Dependencies

Layers 0 (the Krull-Schmidt property of `mod A` and its additive generators, 0.5), 1 and 2.

## Downstream consumers

- [Zigzag, preprojective, and Ginzburg algebras](../../ZigzagPreprojective/README.md), §4.2: the
  translate of 4.1 and the Nakayama functor of 2.3, for the hereditary path algebra `kQ`.

## Sources and locators

- [ABM] I. Assem, A. Beligiannis, N. Marmaridis, *Right triangulated categories with right
  semi-equivalences*, in: Algebras and Modules II (Geiranger, 1996), CMS Conf. Proc. 24, Amer. Math.
  Soc., Providence, RI, 1998, 17–37. 2.5, Lemma, p. 25 (right minimality and the radical).
- [ARS] M. Auslander, I. Reiten, S. O. Smalø, *Representation Theory of Artin Algebras*, Cambridge
  Studies in Advanced Mathematics 36, Cambridge University Press (1995). Prop. II.2.1 and Thm. II.2.2,
  p. 33 (projectivization; indecomposables and local endomorphism rings); Thm. II.3.1, p. 37, and
  Thm. II.3.3, p. 38 (duality); Prop. II.4.3, p. 41, and Prop. II.4.6, p. 42 (`Hom(-, Λ)` on
  projectives; injective envelopes); Prop. IV.1.10(f), p. 107 (`τ` as a bijection with inverse
  `Tr D`); Props. IV.4.5 and IV.4.6, p. 131, and the closing remark of §IV.4, p. 132
  (Auslander-Reiten formulas as equalities of lengths); Thm. V.1.15, p. 145 (existence of
  almost-split sequences); Lemma VI.1.2, p. 192, and Cor. VI.1.3, p. 193 (Harada-Sai); Thm. VI.1.4,
  p. 193 (Auslander's theorem); Cor. VI.1.5, p. 194 (Brauer-Thrall I); dominant dimension, §VI.5,
  p. 211; Prop. VI.5.4, p. 213, Prop. VI.5.6, p. 214, and Thm. VI.5.7, p. 215 (Auslander
  correspondence); Prop. VII.1.3, p. 230, and Prop. VII.1.5, p. 231 (multiplicities and valuations).
- [ASS] I. Assem, D. Simson, A. Skowroński, *Elements of the Representation Theory of Associative
  Algebras*, Vol. 1, London Mathematical Society Student Texts 65, Cambridge University Press (2006).
  Thm. IV.2.13, pp. 117–118 (Auslander-Reiten formulas over a field); Lemma IV.5.2, pp. 139–140, and
  Example IV.5.3, p. 141 (Harada-Sai bound and its sharpness); Thm. IV.6.11, pp. 152–153
  (almost-split sequences as minimal projective resolutions of simple functors).
- [Au55] M. Auslander, *On the dimension of modules and algebras III. Global dimension*, Nagoya Math.
  J. 9 (1955), 67–77. Thm. 1, p. 68 (cyclic modules); Thm. 4 and Cor. 5, p. 70 (left and right
  Noetherian rings); Cor. 9 and Cor. 11, p. 73 (semiprimary rings; Cor. 11(b) is `pd (Λ/N)`).
- M. Auslander, *Coherent functors*, Proceedings of the Conference on Categorical Algebra (La Jolla,
  1965), Springer (1966), 189–231. The criterion for `mod C` to be abelian; not read here, and cited
  through [INP, p. 20].
- M. Auslander, *Representation dimension of Artin algebras*, Queen Mary College Mathematics Notes,
  London (1971). The Auslander correspondence; not read here.
- M. Auslander, *Representation theory of Artin algebras II*, Comm. Algebra 1 (1974), 269–310. The
  infinite radical and components of bounded length; not read here.
- [Au78] M. Auslander, *Functors determined by objects*, in: Representation Theory of Algebras
  (Philadelphia, 1976), Lecture Notes in Pure and Appl. Math. 37, Marcel Dekker (1978), 1–244.
  Thm. III.4.1 (the defect formula); this locator is taken from [Kr03] and has not been read here.
- [Ch] S. U. Chase, *Direct products of modules*, Trans. Amer. Math. Soc. 97 (1960), 457–473.
  Thm. 2.1, p. 460 (coherence); this locator has not been read here.
- [En] H. Enomoto, *Classifications of exact structures and Cohen-Macaulay-finite algebras*, Adv.
  Math. 335 (2018), 838–877, arXiv:1705.02163v4. §3.2, p. 14 (Hom-noetherian idempotent-complete
  categories are Krull-Schmidt); Prop. A.2, p. 23 (simple functors, right almost-split maps,
  finite presentation of `S_Z`); §A.2 and Prop. A.5, p. 24 (Ext-trivial morphisms; objectwise
  existence); Lemma A.8 and Thm. A.9, p. 25 (global existence). The base is a commutative Noetherian
  complete local ring.
- P. Freyd, *Representations in abelian categories*, Proceedings of the Conference on Categorical
  Algebra (La Jolla, 1965), Springer (1966), 95–120. Finitely presented functors and weak kernels;
  not read here.
- [HS] M. Harada, Y. Sai, *On categories of indecomposable modules I*, Osaka J. Math. 7 (1970),
  323–344. Lemmas 11 and 12, p. 339 (eventual vanishing of composites, without the bound `2^b - 1`).
- [Ho] M. Hoshino, *On dominant dimension of Noetherian rings*, Osaka J. Math. 26 (1989), 275–280.
  p. 275: the flat version of dominant dimension, for any ring; the Theorem (left-right symmetry for
  left and right Noetherian rings); and the agreement with Tachikawa's dominant dimension for
  Artinian rings.
- [INP] O. Iyama, H. Nakaoka, Y. Palu, *Auslander-Reiten theory in extriangulated categories*,
  arXiv:1805.03776v3. Example 1.14 (exact categories are extriangulated); Fact 1.20(1)–(3) (the long
  exact sequences); Def. 1.21, p. 8, and Rem. 1.22, p. 9 (the ideals `𝒫` and `ℐ`); Prop. 2.6(1)–(2)
  (uniqueness of almost-split extensions); Thm. 2.9 and Prop. 2.10, p. 12 (almost-split extensions
  through left and right almost-split maps); Prop. 2.14(2), p. 14 (factorization of the almost-split
  class through a nonzero extension with a common endpoint); Def. 3.4, Thm. 3.6 and Prop. 3.7,
  p. 16 (duality and existence over a field); Def. 3.11(2) (the valuation of the Auslander-Reiten
  quiver); §4.1 (the definition of `mod`), with the abelian criterion for `mod`, attributed to
  Auslander, on p. 20.
- [JK] G. Jasso, S. Kvamme, *An introduction to higher Auslander-Reiten theory*, Bull. Lond. Math.
  Soc. 51 (2019), 1–24, arXiv:1610.05458v2. Lemma 1.1 (right minimality and the radical).
- [Kr] H. Krause, *Krull-Schmidt categories and projective covers*, Expo. Math. 33 (2015), 535–549,
  arXiv:1410.2822v1. Prop. 2.3 and Rem. 2.4, p. 3 (`add X ≃ proj End(X)` under split idempotents;
  idempotent completion);
  Cor. 3.5, p. 6, and Prop. 3.10, p. 7 (projective covers), with the proof of Prop. 3.10 on p. 8
  (`Hom(P, -)` onto finitely presented `End(P)`-modules); Prop. 4.1, p. 8 (semiperfect rings), with
  Prop. 4.1(2) the decomposition of the ring into summands with local endomorphism rings;
  Thm. 4.2, Cor. 4.3 and Cor. 4.4, p. 9, with the proof of Cor. 4.4 on p. 10 (uniqueness, exchange,
  and the characterization of Krull-Schmidt categories).
- [Kr03] H. Krause, *A short proof for Auslander's defect formula*, Linear Algebra Appl. 365 (2003),
  267–270; Theorem (the defect formula), Lemma (`D(A ⊗ Y) ≅ Hom(A, DY)`), and the two Corollaries
  (the Auslander-Reiten formulas).
- [LZ] H. Lenzing, R. Zuazua, *Auslander-Reiten duality for abelian categories*, Bol. Soc. Mat.
  Mexicana (3) 10 (2004), 169–177. Thm. 1.1, p. 169 (existence for abelian categories over a
  commutative Artinian ring); §2, p. 170 (projectively and injectively trivial morphisms).
- E. Matlis, *Injective modules over Noetherian rings*, Pacific J. Math. 8 (1958), 511–528. Matlis
  duality; supplied through Tau Ceti's `TauCeti.IsInjectiveEnvelope.bijective_applyₗ`.
- [Mü] B. J. Müller, *The classification of algebras by dominant dimension*, Canad. J. Math. 20
  (1968), 398–409. Thm. 2, p. 401 (the Morita-Tachikawa correspondence over a field); this locator
  has not been read here.
- A. V. Roiter, *Unboundedness of the dimensions of the indecomposable representations of an algebra
  which has infinitely many indecomposable representations*, Izv. Akad. Nauk SSSR Ser. Mat. 32
  (1968), 1275–1282. Brauer-Thrall I; used through [ARS, Cor. VI.1.5].
- [Stacks] The Stacks Project, *Derived Categories*, §13.27,
  [Lemma 13.27.5, Tag 06XU](https://stacks.math.columbia.edu/tag/06XU)
  (bijection between Yoneda extension classes and derived `Ext¹`).
- H. Tachikawa, *Quasi-Frobenius Rings and Generalizations*, Lecture Notes in Mathematics 351,
  Springer (1973). Dominant dimension and the Morita-Tachikawa correspondence; not read here.
- [Xi] C. Xi, *Frobenius bimodules and flat-dominant dimensions*, arXiv:1903.07921v1. §1: dominant
  dimension of Artin algebras, the flat-dominant dimension of an arbitrary ring following Hoshino,
  their agreement for Artin algebras, and the example `ℤ`, of dominant dimension `0` and
  flat-dominant dimension `1`.
- N. Yoneda, *On Ext and exact sequences*, J. Fac. Sci. Univ. Tokyo Sect. I 8 (1960), 507–576.
  `Ext¹` by classes of extensions; not read here.

## Scope and ownership

This roadmap owns:

- Krull-Schmidt categories in general: the local-endomorphism-ring characterization of
  indecomposables, idempotent completeness, uniqueness of decompositions, the recognition theorem for
  Hom-finite categories over a commutative Artinian ring with its summand decomposition by
  idempotents, closure properties, additive generators with their description by indecomposables,
  and the matrix description of Tau Ceti's radical ideal (Layer 0);
- finitely presented functors on an additive category, the Freyd-Auslander criterion, the
  comparison with finitely presented modules, projective dimension at most two, and projective
  covers of finitely generated functors (Layer 1);
- the passage from Matlis duality over local rings to commutative Artinian rings and to Artin
  algebras, with the Nakayama functor and finitely generated injective hulls (Layer 2);
- the `Ext¹` of an exact category, its long exact sequences, the Ext-trivial morphism ideals,
  almost-split conflations with their extension-class criterion and functorial description,
  Auslander-Reiten duality, and the existence theorem for almost-split conflations (Layer 3);
- the translate, the defect formula, the Auslander-Reiten formulas, almost-split sequences, and
  source and sink maps for Artin algebras (Layer 4);
- valuations of Tau Ceti's irreducible-morphism bimodules, valued translation quivers and the valued
  Auslander-Reiten quiver (Layer 5);
- the Harada-Sai lemma with its bound on the nilpotency of the radical, Auslander's theorem, the
  first Brauer-Thrall conjecture and the infinite radical (Layer 6);
- projectivization, Morita theory for Artin algebras, Auslander's theorems on the global dimension
  of noncommutative rings, generators and cogenerators of `mod A`, dominant dimension, and the
  Morita-Tachikawa and Auslander correspondences (Layer 7).

The generality is fixed: the base is a commutative Artinian ring `R`, never only a field, and the
categorical results are stated for arbitrary preadditive, additive or exact categories, never only
for categories of modules. The boundaries are as follows.

- **[Quiver representations](../QuiverRepresentations/README.md), Layer 6** (sublayers 6A-6F)
  consumes Tau Ceti's Auslander-Reiten theory for a finite-dimensional algebra over a field: the
  translate, duality, almost-split sequences and quiver of irreducible morphisms listed under
  "From Tau Ceti". These pinned field-case declarations are the case `R = k`, with `E_k = k`, of
  Layers 3 to 5 here. Layers 0 and 3 to 5 state the same theory for Artin algebras and for exact
  categories, and the general constructions **replace** the field ones: where a definitional
  identification is unavailable, the field declarations are derived from the general ones through
  a comparison isomorphism. No parallel construction is kept. The arrow counts of the pinned quiver
  of irreducible morphisms are recovered from the valued quiver of Layer 5 here.
- **[Derived and module algebra](../../DerivedModuleAlgebra/README.md), §1.M.2** owns Matlis duality
  over a Noetherian local ring, including existence of the injective hull `E(κ)` of the residue
  field. Layer 2 here consumes the parts of it that Tau Ceti pins (see "From Tau Ceti") for the
  local factors of a commutative Artinian ring and owns only the passage to Artinian rings that are
  not local and to Artin algebras.
- **[Grothendieck groups and Euler forms](../../GrothendieckEulerForms/README.md)** owns exact
  structures and conflation-exact functors. **[Stable, periodic and curved
  categories](../../StablePeriodicCurved/README.md), Layer 0**, owns relative projectives and
  injectives, enough of them, Frobenius exact categories and the stable category as the quotient by
  the factoring ideal. Their objects used here are declarations at the pinned Tau Ceti (see "From
  Tau Ceti"), which this roadmap consumes; it owns `Ext¹`, almost-split conflations,
  Auslander-Reiten duality, and the Ext-trivial ideals `𝒫_E` and `ℐ_E` that duality needs for exact
  categories without enough projectives or injectives, compared there with the factoring ideals.
- **[Purity of the branch locus](../../PurityOfBranchLocus/README.md), §0.3** owns the global
  dimension of a commutative ring (`TauCetiRoadmap.PurityOfBranchLocus.globalDimension`) with its
  localization bounds. Tau Ceti's `TauCeti.globalDimension` is the global dimension of an arbitrary
  ring, of left modules, with its finite-module and cyclic-module criteria for `≤ n`; on a
  commutative ring the two are the same supremum. Layer 7 here owns only the comparison of left and
  right global dimension, and the formula for semiprimary rings; no result of §0.3 is used here.
- **[Enhanced derived sheaves](../../EnhancedDerivedSheaves/README.md)** bounds projective
  dimensions over regular commutative rings. It is not consumed here.
- The generic comparison, in an abelian category with `HasExt`, between the Baer sum of extensions
  and addition of Mathlib's extension classes is Tau Ceti's
  `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`. Layer 3 here reuses it and owns only
  the exact-category `Ext¹` and its comparison with that construction.
- Outside this roadmap: Auslander-Reiten triangles, Serre functors, derived categories and
  extriangulated categories; tilting and τ-tilting theory; covering theory; modules that are not
  finitely generated, except in the definitions of global dimension and of Morita equivalence; a
  theory of functors that are not finitely presented (the category of all additive functors appears
  only as the ambient category of `mod C`, of the simple functors `S_Z` and of the radical functors
  `rad(-, Z)`), Grothendieck categories, purity, Auslander's formula,
  Krull-Gabriel dimension, and the description of whole components of the Auslander-Reiten quiver
  through functors; coherent rings as a ring-theoretic notion (they enter only through the
  Freyd-Auslander criterion of Layer 1); and dominant dimension of rings other than Artin algebras,
  where the terms of the minimal injective coresolution are asked to be flat rather than projective
  (Hoshino). For Artin algebras the two conditions agree; for other rings the flat version needs
  flatness over noncommutative rings, which Mathlib does not have (`Module.Flat` is stated over
  commutative rings).

Suggested homes in Tau Ceti are `TauCeti/CategoryTheory/KrullSchmidt/`,
`TauCeti/CategoryTheory/FinitelyPresentedFunctor/`, `TauCeti/CategoryTheory/Exact/` (for `Ext¹` and
almost-split conflations), `TauCeti/RingTheory/Matlis/`, and
`TauCeti/RepresentationTheory/ArtinAlgebra/`.

## Exact supplier contracts

The baseline is Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e` and Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`.

### From Mathlib

- Categories: `CategoryTheory.Preadditive`, `CategoryTheory.Linear`,
  `CategoryTheory.Limits.HasFiniteBiproducts`, `CategoryTheory.Indecomposable`,
  `CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi`,
  `CategoryTheory.Retract`, `CategoryTheory.Skeleton`, `CategoryTheory.ObjectProperty.FullSubcategory`,
  `CategoryTheory.Limits.HasWeakKernels`, `CategoryTheory.preadditiveYoneda`, `AddCommGrpCat`,
  `CategoryTheory.IsSeparator`, `CategoryTheory.IsCoseparator`.
- Homological algebra: `CategoryTheory.ShortComplex` with `ShortComplex.Exact` and
  `ShortComplex.ShortExact`, `CategoryTheory.ComposableArrows` with `ComposableArrows.Exact`,
  `CategoryTheory.Abelian.Ext` with `ShortComplex.ShortExact.extClass`,
  `CategoryTheory.Projective`, `CategoryTheory.Injective`, `CategoryTheory.EnoughProjectives`,
  `CategoryTheory.EnoughInjectives`, `CategoryTheory.projectiveDimension`,
  `CategoryTheory.HasProjectiveDimensionLE`, `CategoryTheory.HasProjectiveDimensionLT`.
- Modules and rings: `ModuleCat`, `FGModuleCat` (with finite biproducts from its finite colimits,
  `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteCoproducts`), `Module.Finite`,
  `Module.End`, `IsLocalRing`, `Ring.jacobson`, `IsArtinianRing` with
  `IsArtinianRing.quotNilradicalPowEquivPi`, `IsNoetherianRing`, `IsSemiprimaryRing`,
  `IsFiniteLength`, `Module.length`, `MulOpposite`, `LinearMap.applyₗ`, the scoped
  `ModuleCat.Algebra` instances.
- Morita theory: `MoritaEquivalence`, `IsMoritaEquivalent` and `IsMoritaEquivalent.matrix`.
- Quivers: `Quiver`, `Quiver.WeaklyConnectedComponent`.

### From Tau Ceti

- Almost-split maps and sequences in an arbitrary category: `TauCeti.IsLeftAlmostSplit`,
  `TauCeti.IsRightAlmostSplit` with `TauCeti.IsLeftAlmostSplit.isLocalRing_end`,
  `TauCeti.IsRightAlmostSplit.isLocalRing_end`, `TauCeti.IsLeftAlmostSplit.indecomposable` and
  `TauCeti.IsRightAlmostSplit.indecomposable` (`TauCeti.CategoryTheory.AlmostSplit.Basic`), the
  isomorphism of two right minimal right almost-split maps
  `TauCeti.IsRightAlmostSplit.exists_iso_of_minimal` (`TauCeti.CategoryTheory.AlmostSplit.Minimal`),
  and `ShortComplex.IsAlmostSplit` (`TauCeti.CategoryTheory.AlmostSplit.Sequence`). In a balanced
  preadditive category: uniqueness `CategoryTheory.ShortComplex.IsAlmostSplit.nonempty_iso`
  (`TauCeti.CategoryTheory.AlmostSplit.Uniqueness`), the irreducible maps into the right-hand end
  `CategoryTheory.ShortComplex.IsAlmostSplit.isIrreducibleMorphism_iff_exists_isSplitMono`
  (`TauCeti.CategoryTheory.AlmostSplit.Components`), and
  `CategoryTheory.ShortComplex.IsAlmostSplit.rightRadicalQuotientEquiv` and
  `CategoryTheory.ShortComplex.IsAlmostSplit.leftRadicalQuotientEquiv`
  (`TauCeti.CategoryTheory.AlmostSplit.RadicalQuotient`), the last three for end terms with local
  endomorphism rings.
- Irreducible morphisms: `TauCeti.IsIrreducibleMorphism` (`TauCeti.CategoryTheory.IrreducibleMorphism`).
- Indecomposables and local endomorphism rings:
  `TauCeti.indecomposable_of_injective_of_isLocalRing`,
  `TauCeti.indecomposable_of_isLocalRing_end` and Fitting's lemma
  `TauCeti.isLocalRing_end_of_indecomposable` (`TauCeti.CategoryTheory.Preadditive.Indecomposable`).
- Summands of sums of objects with local endomorphism rings, in an idempotent-complete linear
  category over a commutative Artinian ring: `TauCeti.exists_isLocalRing_end_sum_comp_eq_id`
  (`TauCeti.CategoryTheory.Preadditive.KrullSchmidt`).
- The space of irreducible morphisms: `TauCeti.irreducibleMorphismSpace k X Y`, the quotient
  `rad(X, Y) / rad²(X, Y)` for a `k`-linear category, with its `AddCommGroup` and `Module k`
  instances, `TauCeti.irreducibleMorphismMk`, `TauCeti.irreducibleMorphismMk_eq_zero_iff`,
  `TauCeti.irreducibleMorphismLift` and `TauCeti.irreducibleMorphismSpaceCongr`
  (`TauCeti.CategoryTheory.Preadditive.Radical.Quotient`).
- The bimodule structure on the space of irreducible morphisms over the residue rings of the two
  endomorphism rings: `TauCeti.instModuleResiduePostcomp`, `TauCeti.instModuleResiduePrecomp` and
  `TauCeti.instSMulCommClassResidue` (`TauCeti.CategoryTheory.Preadditive.Radical.Bimodule`).
- The radical: `TauCeti.jacobsonRadical` and `TauCeti.jacobsonRadicalSq` (additive subgroups of
  each Hom group), the radical ideal `TauCeti.jacobsonRadicalIdeal` with
  `TauCeti.jacobsonRadicalIdeal_sq_hom`, `TauCeti.mem_jacobsonRadical_iff_not_isIso` for objects
  with local endomorphism rings, `TauCeti.mem_jacobsonRadical_iff_not_isSplitMono` and
  `TauCeti.mem_jacobsonRadical_iff_not_isSplitEpi` for a source, resp. target, with local
  endomorphism ring, `TauCeti.jacobsonRadical_self_eq_jacobson`, and
  `TauCeti.isIrreducibleMorphism_iff_mem_jacobsonRadical_and_notMem_jacobsonRadicalSq`
  (`TauCeti.CategoryTheory.Preadditive.Radical.Basic`).
- Morphism ideals and their quotients: `TauCeti.MorphismIdeal`, `TauCeti.MorphismIdeal.Quotient`
  (`TauCeti.CategoryTheory.Preadditive.MorphismIdeal.Basic`), with products and powers from the
  monoid `TauCeti.MorphismIdeal.instMonoid`
  (`TauCeti.CategoryTheory.Preadditive.MorphismIdeal.Mul`).
- Krull-Schmidt for modules of finite length: `TauCeti.exists_indecomposable_iso_biproduct` and
  `TauCeti.exists_equiv_iso_of_iso_biproduct` (`TauCeti.Algebra.Category.ModuleCat.KrullSchmidt`);
  for pointwise finite-dimensional quiver representations,
  `TauCeti.QuiverRep.exists_equiv_iso_of_iso_biproduct`
  (`TauCeti.RepresentationTheory.Quiver.Representation.KrullSchmidt`).
- Exact structures: `TauCeti.ExactStructure` (`TauCeti.CategoryTheory.Exact.Abelian` and the modules
  it imports), with the projective stable category `TauCeti.ExactStructure.ProjectiveStableCategory`
  (`TauCeti.CategoryTheory.Exact.Stable.Basic`).
- Relative projectives and injectives `TauCeti.ExactStructure.isProjective`,
  `TauCeti.ExactStructure.isInjective` with `TauCeti.ExactStructure.EnoughProjectives` and
  `TauCeti.ExactStructure.EnoughInjectives` (`TauCeti.CategoryTheory.Exact.Projective`,
  `TauCeti.CategoryTheory.Exact.Injective`); `TauCeti.ExactStructure.IsFrobenius`
  (`TauCeti.CategoryTheory.Exact.Frobenius`); conflation-exact functors
  `TauCeti.ExactStructure.IsConflationExact` (`TauCeti.CategoryTheory.Exact.Functor`); the abelian
  exact structure `TauCeti.ExactStructure.abelian` (`TauCeti.CategoryTheory.Exact.Abelian`); the
  injective stable category `TauCeti.ExactStructure.InjectiveStableCategory`
  (`TauCeti.CategoryTheory.Exact.Stable.Injective`); the Baer sum
  `CategoryTheory.ShortComplex.baerSum` with
  `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`
  (`TauCeti.Algebra.Homology.Ext.BaerSum`).
- Injective hulls: `TauCeti.IsInjectiveEnvelope` and `TauCeti.IsInjectiveEnvelope.exists_linearEquiv`
  (`TauCeti.Algebra.Module.Injective.Envelope.Basic`), and their existence
  `TauCeti.exists_isInjectiveEnvelope` (`TauCeti.Algebra.Module.Injective.Envelope.Existence`).
- Matlis duality for modules of finite length over a local ring:
  `TauCeti.IsInjectiveEnvelope.bijective_applyₗ` and `TauCeti.IsInjectiveEnvelope.length_linearMap`
  (`TauCeti.RingTheory.MatlisDuality.FiniteLength`).
- The extension-class criterion for left almost-split maps in an abelian category:
  `CategoryTheory.ShortComplex.ShortExact.isLeftAlmostSplit_f_iff_extClass`
  (`TauCeti.CategoryTheory.AlmostSplit.Ext`).
- Projective covers over Artinian rings: `TauCeti.exists_projectiveCover`
  (`TauCeti.Algebra.Module.ProjectiveCover.ModuleCat`).
- The transpose over an arbitrary ring and its stable equivalence: `TauCeti.AuslanderReitenTranspose`
  with `TauCeti.IsMinimalProjectivePresentation.nonempty_linearEquiv_auslanderReitenTranspose` and
  `TauCeti.IsMinimalProjectivePresentation.subsingleton_auslanderReitenTranspose_iff_projective`
  (`TauCeti.Algebra.Module.AuslanderReiten.Transpose`),
  `TauCeti.IsSuperfluous.projective_auslanderReitenTranspose_iff_subsingleton`
  (`TauCeti.Algebra.Module.AuslanderReiten.ProjectiveSummand`),
  `TauCeti.FiniteProjectivePresentation.isIndecomposableModule_auslanderReitenTranspose_iff`
  (`TauCeti.Algebra.Module.AuslanderReiten.Indecomposable`), and
  `TauCeti.stableTransposeEquivalence` (`TauCeti.Algebra.Module.AuslanderReiten.Equivalence`).
- The translate of a presentation over a field, `TauCeti.AuslanderReitenTranslate`
  (`TauCeti.Algebra.Module.AuslanderReiten.Translate`), and of a quiver representation,
  `TauCeti.arTranslate` (`TauCeti.RepresentationTheory.Quiver.Representation.Translate`).
- Auslander-Reiten theory over a field: the translate of a module `ModuleCat.arTranslate`
  (`TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Translate`), Auslander-Reiten duality
  `LinearMap.auslanderReitenExtEquiv` with its naturality
  `LinearMap.auslanderReitenExtEquiv_naturality`
  (`TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Basic`), and the existence of almost-split
  sequences `ModuleCat.exists_isAlmostSplit_arTranslate` and its dual
  `ModuleCat.exists_isAlmostSplit_of_not_injective`
  (`TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Sequence`).
- The quiver of irreducible morphisms over a division ring `TauCeti.IrreducibleMorphismQuiver` with
  `TauCeti.IrreducibleMorphismQuiver.card_arrows`
  (`TauCeti.CategoryTheory.Preadditive.Radical.IrreducibleMorphismQuiver.Basic`); for a
  finite-dimensional algebra, its translation `ModuleCat.arTranslation`
  (`TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Quiver`) and the mesh count
  `ModuleCat.card_arrows_eq_card_arrows_of_translate_eq_some`
  (`TauCeti.Algebra.Category.ModuleCat.AuslanderReiten.Mesh`).
- Representation-finite rings: `TauCeti.IsRepresentationFinite` and
  `TauCeti.isRepresentationFinite_iff` (`TauCeti.Algebra.Category.ModuleCat.RepresentationFinite`),
  and nilpotence of the radical of `mod A` for a representation-finite Artin algebra,
  `TauCeti.IsRepresentationFinite.exists_jacobsonRadicalIdeal_pow_eq_bot`
  (`TauCeti.Algebra.Category.FGModuleCat.RepresentationFinite`).
- Morita theory: `IsIdempotentElem.isMoritaEquivalent_corner` (`TauCeti.RingTheory.Morita.Corner.Basic`),
  `CategoryTheory.Equivalence.finiteModulesEquivalence` and
  `CategoryTheory.Equivalence.finiteProjectiveModulesEquivalence`
  (`TauCeti.Algebra.Category.ModuleCat.CartanMap.Morita`).
- Global dimension of an arbitrary ring, of left modules: `TauCeti.globalDimension`,
  `TauCeti.globalDimension_le_iff`, `TauCeti.globalDimension_le_iff_hasProjectiveDimensionLE`,
  `TauCeti.globalDimension_le_tfae` (finite and cyclic criteria for `≤ n`),
  `TauCeti.globalDimension_eq_bot_iff` and `Submonoid.globalDimension_localization_le`
  (`TauCeti.RingTheory.GlobalDimension`).
- `ModuleCat.hasProjectiveDimensionLE_of_quotients`
  (`TauCeti.Algebra.Category.ModuleCat.Projective.Dimension`).

### From other roadmaps

None.
