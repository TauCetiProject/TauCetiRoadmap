# Roadmap: presentable n-categories

**Summary.** Fix a regular cardinal κ. An ∞-category is κ-compactly generated when it has all small colimits
and is generated under them by a small set of κ-compact objects; a functor between such ∞-categories is
κ-good when it preserves small colimits and κ-compact objects. The ∞-category `Pr^L_κ` of κ-compactly
generated ∞-categories and κ-good functors is, unlike the ∞-category of all presentable ∞-categories, locally
small, and it is itself κ-compactly generated. This roadmap develops that fact into a theory of presentable
(∞, n)-categories that needs no enlargement of the universe and no model of (∞, n)-categories: `0Pr = Ani`,
`1Pr = Pr^L_κ`, and `(n+1)Pr` is the ∞-category of κ-compactly generated ∞-categories with an action of `nPr`.
Higher morphisms are read off from the enrichment of each object of `nPr` over `(n−1)Pr`. Every statement is
for a fixed regular cardinal κ unless it says otherwise, and a statement that needs κ uncountable or a successor
cardinal says so.

The headline theorems are these.

- *Categories of categories that contain themselves.* For every regular cardinal κ, `Pr^L_κ` is κ-compactly
  generated, and with Lurie's tensor product it is a commutative algebra in itself. If κ is a successor
  cardinal, `Pr^L_κ` is moreover a κ-compact object of itself.
- *Module categories.* Let C be a symmetric monoidal κ-compactly generated ∞-category whose tensor product
  preserves small colimits in each variable and carries pairs of κ-compact objects to κ-compact objects, and
  whose unit is κ-compact. Then `A ↦ Mod_A(C)` is a fully faithful functor from commutative algebras in C to
  commutative algebras in C-linear κ-compactly generated ∞-categories; it preserves small colimits and
  κ-compact objects, and its right adjoint sends D to the endomorphisms of its unit. Consequently the tower
  `0Pr → 1Pr → 2Pr → ⋯` has fully faithful embeddings `CAlg(nPr) → CAlg((n+1)Pr)`, each a κ-good functor.
- *Ambidexterity.* Let n ≥ 3 and M an object of `nPr`. If a 1-morphism F of M has a right adjoint whose unit
  and counit have right adjoints in the endomorphism presentable (n−1)-categories, then that right adjoint is
  also left adjoint to F.
- *Size.* Aoki's presentable n-categories, the colimit over all regular κ, agree with Stefanich's
  universe-enlarged definition for every enlargement; and the ∞-category of presentable 2-categories has a
  cospan without a pullback, so Stefanich's conjecture that presentable n-categories have all small limits
  fails for n = 2, although each fixed-κ ∞-category `2Pr_κ` has all small limits.

The roadmap builds on EnhancedDerivedSheaves, which supplies presentable ∞-categories and κ-compact objects,
the ∞-categories `PrL` and `PrR`, the tensor product of presentable ∞-categories, operadic algebras and
modules, the adjoint functor theorem and the Barr–Beck–Lurie theorem; on GeneralizedCohomology, which supplies
the ∞-category `Cat∞`, κ-filtered Ind-completion and relative adjunctions; and on Mathlib's bicategories, in
which adjoint morphisms are stated. RationalAnalyticPrismatization and AnalyticStacks state, for the cardinal
each of them fixes, the cases they need of the objects built here: module categories, the embedding
`A ↦ Mod_A(V)`, the tower and adjoints in it. The next section is a guide to the layers.

## How to read the build

Layer 0 defines κ-compactly generated ∞-categories, `Pr^L_κ` and `Pr^R_κ`, and change of cardinal.
Layer 1 proves Gabriel–Ulmer duality and computes limits and colimits in `Pr^L_κ`. Layer 2 builds the
tensor product and internal Hom and proves that `Pr^L_κ` is κ-compactly generated, and κ-compact in
itself for successor κ. Layer 3 treats algebras, modules and the enrichment of a C-linear ∞-category
over C. Layer 4 is the module-category embedding `A ↦ Mod_A(C)`. Layer 5 is the tower `nPr`. Layer 6
treats dualizable objects, full faithfulness on them, self-duality of module categories and the stable
case. Layer 7 builds the homotopy bicategories of an object of `nPr` and adjoint 1-morphisms; Layer 8
proves the ambidexterity criterion. Layer 9 compares with Aoki's and Stefanich's definitions without a
fixed cardinal and proves that presentable 2-categories lack a pullback. Layers 0–2 are the first categorical
level and Layers 3–5 build the tower on it. Layer 6 rests on Layers 0–5, Layers 7–8 on Layers 2–5, and Layer 9 on
Layers 0–6, so the homotopy bicategories and the comparisons without a fixed cardinal can be built independently.

## Conventions

**Higher categories.** "∞-category" means a quasicategory in Mathlib's sense (`SSet.Quasicategory`), as in
EnhancedDerivedSheaves (Conventions); "anima" means a Kan complex, and `Ani` is the ∞-category of small
anima (Tau Ceti `SSet.spaces`); `Cat∞` is the ∞-category of small ∞-categories (Tau Ceti
`SSet.catInfty`). Mapping anima are right mapping spaces, equivalences are categorical equivalences, and
`C^≃` is the core. Limits, colimits, κ-filtered colimits (Tau Ceti `SSet.IsCardinalFiltered`,
`SSet.HasCardinalFilteredColimits`) and adjunctions are the ∞-categorical ones of EnhancedDerivedSheaves
§§E0.4, E0.8 and E3.2. No model of (∞, n)-categories for n ≥ 2 is introduced: an object of `nPr` is an
∞-category with extra structure, and its higher morphisms are the objects and morphisms of its internal
Homs (Gest Remark 1.16, p. 12; Remark 3.15, p. 28).

**Universes and sizes.** Fix a universe u. "Small" means u-small. A large ∞-category is a quasicategory
in universe u + 1 that is locally small (Tau Ceti `SSet.IsLocallySmall`). κ is an infinite regular
cardinal of universe u (Mathlib `Cardinal.IsRegular`); a simplicial set is κ-small when it has fewer than
κ nondegenerate simplices. κ-compact objects, κ-accessible and presentable ∞-categories are those of
EnhancedDerivedSheaves §E0.8, and `PrL`, `PrR` those of §E5:presentability.2, which live one universe
higher. `PrL` is not locally small (`Map_{PrL}(Ani, C) ≃ C^≃`), while `Pr^L_κ` is
(`Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃`; Gest Remark 2.8, p. 18). `Pr^L_κ` is defined as a subcategory of `PrL`
(§0.2) and is equivalent, by Gabriel–Ulmer duality (§1.2), to a large ∞-category `Rex_κ` of small
∞-categories; every statement in which `Pr^L_κ` occurs as an object (of itself, of `CAlg(Pr^L_κ)`, of the
tower) is about this large model. No statement mixes `PrL` and `Pr^L_κ` except through the forgetful
functor of §0.2. Layer 9 also uses ∞-categories of universe u + 1 that are not locally small, such as *PrL*, which
are not called large (§9.1), and a second universe v > u (§9.2).

**The cardinal.** The statements hold for every regular κ, including `κ = ℵ₀`, except where a hypothesis
says otherwise. For `κ = ℵ₀` the small side of Gabriel–Ulmer duality consists of idempotent complete
∞-categories; for `κ > ℵ₀` idempotent completeness follows from the existence of κ-small colimits (Gest
footnote 9, p. 19; HTT Remark 5.5.7.9, printed p. 504). Uncountable κ is assumed where κ-small limits in
`Pr^L_κ` and `PrL` must agree (§1.3), where the internal Homs of `Pr^L_κ` and `PrL` are compared (§2.3), and
wherever a relative tensor product or a free commutative algebra must remain κ-compact, both being
countable colimits (§§3.2–3.3, 6.3, 6.4); κ is a successor cardinal where `Pr^L_κ` must be κ-compact in
itself (§§2.4, 5.5). The source's "countably presented", "countable" and "ℵ₁-compact" are read as
"κ-presented", "κ-small" and "κ-compact" (Gest, paragraph after Theorem 7.1, p. 60); κ = ℵ₁ is one
instance.

**κ-good functors.** A functor between κ-compactly generated ∞-categories is κ-good when it preserves small
colimits and κ-compact objects; equivalently (EnhancedDerivedSheaves §E5:presentability.3,
*rightAdjoint_preservesKappaFiltered_iff*) its right adjoint preserves κ-filtered colimits (HA Notation
5.3.2.8, p. 900).

**Indexing of the tower.** An object of `nPr` is a presentable (∞, n)-category; `0Pr = Ani`, `1Pr = Pr^L_κ`,
and `nPr` is the unit object of `(n+1)Pr` (Gest Definition 1.15, p. 12). For M an object of `nPr`, n ≥ 1,
and objects X, Y of the ∞-category M, the internal Hom `Hom_M(X, Y)` is an object of `(n−1)Pr` (§3.5); for
n = 1 it is the mapping anima. For n ≥ 2 the mapping anima `Map_M(X, Y)` of the underlying ∞-category of M
is the core of the κ-compact part of `Hom_M(X, Y)`, so adjunctions "in M" are stated in the homotopy
bicategories of Layer 7, never in the underlying ∞-category, whose 2-morphisms are all invertible. In Layers
5–8, `nPr` is the tower for the fixed κ, also written `nPr_κ` where cardinals are compared (§5.4); in Layer 9,
`nPr` without subscript is the colimit over all regular κ (§9.1).

**Bicategories.** Bicategories, pseudofunctors and adjunctions are Mathlib's `CategoryTheory.Bicategory`,
`CategoryTheory.Pseudofunctor` and `CategoryTheory.Bicategory.Adjunction`. Composition of 1-cells is
written in diagrammatic order, `f ≫ g` meaning first f; an adjunction `f ⊣ g` for `f : a ⟶ b` has unit
`𝟙 a ⟶ f ≫ g` and counit `g ≫ f ⟶ 𝟙 b`, so f is the left adjoint. Witness: in Mathlib's homotopy
bicategory of quasicategories `SSet.QCat.bicategory`, for `p : Δ[1] → Δ[0]` and `t₁ : Δ[0] → Δ[1]` the
inclusion of the vertex 1, `p ⊣ t₁` holds, its unit `𝟙 ⟶ p ≫ t₁` being the transformation from the
identity of `Δ[1]` to the constant functor at 1 (which exists since `i ≤ 1`), while `p ⊣ t₀` fails for the vertex
0, since a unit would need `1 ≤ 0`; instead `t₀ ⊣ p` holds, its unit being the identity of `Δ[0]` and its counit
`p ≫ t₀ ⟶ 𝟙` the transformation from the constant functor at 0 to the identity of `Δ[1]` (which exists since
`0 ≤ i`).

**Two ambidexterities.** The ambidexterity criterion of Layer 8 concerns a single 1-morphism of an object of
`nPr`, n ≥ 3, whose unit and counit have adjoints. It is distinct from the ambidexterity of limits and
colimits along adjointable diagrams in presentable n-categories (Ste20 Proposition 5.5.10), which this
roadmap does not state.

**Sources and locators.** Gest is Scholze's lecture notes *Geometry and higher category theory* (author
copy of February 2026; printed page equals PDF page). HTT is Lurie's *Higher Topos Theory* (author PDF of
9 April 2017; locators give printed pages, which run 18 behind the PDF pages) and HA his *Higher Algebra*
(author PDF of 18 September 2017; printed page equals PDF page). Aok25 is Aoki, *Higher presentable
categories and limits* (arXiv:2510.13503v1), Ste20 Stefanich, *Presentable (∞, n)-categories*
(arXiv:2011.03035v1), and Ara26 Arakawa, *On the equivalence of two approaches to multiplicative homotopy
theories* (arXiv:2603.23018v2). Italic identifiers such as *PrL* name targets of other roadmaps.

**Formal statements.** No headline theorem is statable at the pinned libraries, and
[Suggested.lean](Suggested.lean) states none. The pins have quasicategories, their colimit predicates,
cardinal-filtered colimits, `Cat∞`, anima, symmetric monoidal ∞-categories and ∞-operads, and bicategories with
their adjunctions; they have no κ-compact objects, no `Ind_κ`, no presentable ∞-categories, no commutative algebras
or module ∞-categories in an ∞-category, and no homotopy bicategory of an enriched ∞-category. The first three are
the objects of EnhancedDerivedSheaves and GeneralizedCohomology that this roadmap consumes, and are not defined here
for the sake of a statement.

## Layer 0: κ-compactly generated ∞-categories and κ-good functors

This layer fixes the objects and morphisms of `Pr^L_κ` and its right-adjoint mirror, and compares cardinals
at the first categorical level. It uses EnhancedDerivedSheaves §§E0.8, E3.2 and E5:presentability.1–.3.

### 0.1 κ-compactly generated ∞-categories

Call a large ∞-category C κ-compactly generated when it is presentable and κ-accessible in the sense of
EnhancedDerivedSheaves §E0.8 (*IsPresentable*, *IsKappaAccessible*) (HTT Definition 5.5.7.1, printed p. 501).
Prove that the following are equivalent: C is κ-compactly generated; C has small colimits and is generated
under small colimits by a small set of κ-compact objects (Gest Definition 2.2(3), p. 17); C has small
colimits, its full subcategory `C^κ` of κ-compact objects is essentially small, and the colimit functor
`Ind_κ(C^κ) → C` (GeneralizedCohomology §2.11) is an equivalence (Gest Theorem 2.4, p. 17).

- `C^κ` is closed under κ-small colimits and retracts in C (HTT Corollary 5.3.4.15 and Remark 5.3.4.16,
  printed p. 401).
- Every object of C is the κ-filtered colimit of the κ-small colimits of a diagram in a generating set
  (Gest proof of Theorem 2.4, pp. 17–18).
- If C is κ-compactly generated and λ ≥ κ is regular, C is λ-compactly generated, and every λ-compact object
  is a retract of a λ-small colimit of κ-compact objects (Aok25 Lemma 4.11, by the decomposition of a diagram
  into its small subdiagrams in the proof of HTT Corollary 4.2.3.11, printed p. 253).
- A κ-compactly generated C has all small limits (EnhancedDerivedSheaves §E3.2,
  *representable_iff_preservesLimits*).

*Needs:* EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*),
§E3.2, §E5:presentability.1 (*compactObjects*); GeneralizedCohomology §2.11 (`Ind_κ` and its universal
property).

**Checks.**

- `Ani` is κ-compactly generated for every κ, generated by the point, which is ω-compact
  (EnhancedDerivedSheaves §E0.8, Checks).
- In `Ani` the discrete anima ℕ is κ-compact exactly for `κ > ℵ₀`: it is the filtered union of its finite
  subsets, through none of which its identity factors, and for uncountable κ it is a κ-small coproduct of
  points.
- The definition asks for colimits only, and limits come from the small generating set: the ∞-category
  freely generated under small colimits by a proper class of objects is locally small and cocomplete but
  lacks small limits (Aok25 Example 1.1), and it is κ-compactly generated for no κ.

### 0.2 The ∞-category of κ-compactly generated ∞-categories

Define `Pr^L_κ` as the subcategory of *PrL* (EnhancedDerivedSheaves §E5:presentability.2) whose objects are
the κ-compactly generated ∞-categories and whose morphisms are the κ-good functors (Gest Definition 2.7,
p. 18; HTT Notation 5.5.7.7, printed p. 503; HA Notation 5.3.2.8, p. 900). κ-good functors contain the
identities and equivalences and are closed under composition, so this is a subcategory.

- Each mapping anima of `Pr^L_κ` is a union of path components of the corresponding mapping anima of *PrL*;
  the forgetful functor `Pr^L_κ → PrL` is faithful and not full.
- `Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃`, and more generally `Map_{Pr^L_κ}(C, D)` is the core of the ∞-category of
  functors `C^κ → D^κ` preserving κ-small colimits; so `Pr^L_κ` is locally small (Gest Remark 2.8, p. 18).
- A colimit-preserving functor between κ-compactly generated ∞-categories is κ-good if and only if its right
  adjoint preserves κ-filtered colimits (EnhancedDerivedSheaves §E5:presentability.3,
  *rightAdjoint_preservesKappaFiltered_iff*).

*Needs:* §0.1; EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *presentableLeftFunctors*),
§E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*); GeneralizedCohomology §2.11 (the
universal property of `Ind_κ`, for the mapping-anima formula).

**Checks.**

- *PrL* is not locally small: `Map_{PrL}(Ani, Ani) ≃ Ani^≃`, the core of all small anima, is not essentially
  small, while `Map_{Pr^L_κ}(Ani, Ani)` is the core of the κ-compact anima, which is essentially small.
- For an infinite set A, the functor `X ↦ X × A` on `Ani` preserves colimits, so it is a morphism of *PrL*;
  it sends the point to the discrete anima A, which is not ω-compact, so it is not a morphism of
  `Pr^L_{ℵ₀}`; it is a morphism of `Pr^L_κ` for `κ > |A|`. A definition with all colimit-preserving functors
  as morphisms would accept it at `ℵ₀`.

### 0.3 Right adjoints

Define `Pr^R_κ` as the subcategory of *PrR* whose objects are the κ-compactly generated ∞-categories and
whose morphisms are the functors that preserve small limits and κ-filtered colimits (HTT Definition 5.5.7.5,
printed p. 503). Prove that passing to adjoints restricts the equivalence `PrL ≃ (PrR)^op` of
EnhancedDerivedSheaves §E5:presentability.2 to an equivalence `Pr^L_κ ≃ (Pr^R_κ)^op` (HTT Proposition
5.5.7.2, printed p. 501, and Notation 5.5.7.7, printed p. 503; Gest Corollary 3.2, p. 21). Such a functor is
accessible, so it is a morphism of *PrR*; its left adjoint is κ-good by §0.2.

*Needs:* §0.2; EnhancedDerivedSheaves §E5:presentability.2 (*PrR*, `PrL ≃ PrRᵒᵖ`), §E5:presentability.3;
§E3.2 (*adjointFunctorTheorem*).

**Checks.**

- The forgetful functor from abelian groups to sets preserves filtered colimits and limits, so it is a
  morphism of `Pr^R_{ℵ₀}`, and its left adjoint, the free abelian group functor, sends finite sets to
  finitely generated free groups, which are compact.
- For the derived category of ℤ, the right adjoint `∏_ℕ` of `− ⊗ ⊕_ℕ ℤ` does not preserve filtered colimits,
  and correspondingly `⊕_ℕ ℤ` is not compact: neither functor is a morphism of `Pr^R_{ℵ₀}`, respectively
  `Pr^L_{ℵ₀}`, although both are morphisms of *PrR*, respectively *PrL*.

### 0.4 Change of cardinal at the first level

Prove that for regular cardinals κ ≤ λ, every κ-compactly generated ∞-category is λ-compactly generated and
every κ-good functor is λ-good, so that `Pr^L_κ ⊆ Pr^L_λ` is a subcategory, not full in general (Aok25
Definition 1.2 and Lemma 4.11). Prove that *PrL* is the union of these subcategories: every presentable C
lies in some `Pr^L_κ`, and every colimit-preserving functor between two such lies in `Pr^L_λ` for some
λ ≥ κ (Gest, discussion before Fact 1.14, p. 11; HTT Proposition 5.5.7.2 with EnhancedDerivedSheaves §E3.2,
an accessible right adjoint preserving λ-filtered colimits for some λ).

*Needs:* §§0.1–0.2; EnhancedDerivedSheaves §E0.8 (*IsAccessibleFunctor*), §E3.2.

**Checks.**

- The inclusion `Pr^L_{ℵ₀} ⊆ Pr^L_{ℵ₁}` is not full: `X ↦ X × ℕ` on `Ani` is ℵ₁-good and not ℵ₀-good (§0.2).
- At higher levels change of cardinal is a base change and not an inclusion (§5.4); §2.5 shows that the
  inclusion `Pr^L_κ ⊆ Pr^L_λ` nevertheless preserves μ-compact objects for κ ≤ λ ≤ μ.

### Examples

- `Ani`, `Sp` and `D(R)` for a ring R are compactly generated, hence objects of every `Pr^L_κ`.
- `Fun(S^op, Ani)` for a small ∞-category S is compactly generated by the representables, hence an object of
  every `Pr^L_κ`; a functor `F : S → T` induces the κ-good left Kan extension `Fun(S^op, Ani) → Fun(T^op, Ani)`
  for every κ.

### Dependencies

EnhancedDerivedSheaves §§E0.8, E3.2, E5:presentability.1–.3; GeneralizedCohomology §2.11; Tau Ceti
`SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`; Mathlib
`Cardinal.IsRegular`.

## Layer 1: Gabriel–Ulmer duality, limits and colimits

This layer identifies `Pr^L_κ` with an ∞-category of small ∞-categories and computes its limits and
colimits. Limits are computed on κ-compact objects; colimits are limits along right adjoints.

### 1.1 Small ∞-categories with κ-small colimits

Define `Rex_κ` as the subcategory of `Cat∞` whose objects are the small ∞-categories that admit κ-small
colimits and are idempotent complete (EnhancedDerivedSheaves §E5:abstract.4, *idemCompletion*), and whose
morphisms are the functors preserving κ-small colimits; for `κ > ℵ₀` idempotent completeness follows from
the colimits (HA Remark 5.3.2.10, p. 900; HTT Remark 5.5.7.9, printed p. 504). Prove the following about the
forgetful functor `G : Rex_κ → Cat∞`.

- G is conservative and preserves small limits: a limit in `Cat∞` of objects of `Rex_κ` along functors
  preserving κ-small colimits has κ-small colimits computed termwise (Gest proof of Proposition 3.3, p. 22).
- G preserves κ-filtered colimits: a κ-small diagram in a κ-filtered colimit in `Cat∞` factors through a
  stage (HTT Proposition 5.5.7.11 and its proof, printed pp. 504–505); for `κ = ℵ₀`, a filtered colimit of idempotent complete
  ∞-categories is idempotent complete (HTT Corollary 4.4.5.21, printed p. 310; Aok25 proof of Proposition
  2.3).
- G has a left adjoint F, sending S to the κ-compact objects of `Fun(S^op, Ani)`, and G is monadic (Aok25
  Proposition 2.7; Gest proof of Theorem 2.9, p. 19).
- Let `Idem` be the walking idempotent, the nerve of the category with one object and one non-identity morphism
  e with `e ∘ e = e` (HTT Definition 4.4.5.2, printed p. 304). An ∞-category is idempotent complete if and only if
  every diagram indexed by `Idem` has a colimit (HTT Corollary 4.4.5.15, printed p. 308), and such a colimit is
  preserved by every functor, every extension of an idempotent to a retraction diagram being a colimit diagram
  (HTT Proposition 4.4.5.12 and Corollary 4.4.5.14, printed pp. 307–308). A split augmented simplicial object of
  an ∞-category is a colimit diagram, and every functor carries it to a split, hence colimit, diagram (HA Remarks
  4.7.2.3 and 4.7.2.4, pp. 677–678).

*Proof route.* For monadicity apply the Barr–Beck–Lurie theorem: G is conservative, and a G-split simplicial
object of `Rex_κ` has a split geometric realization in `Cat∞`, which every functor `Fun(I, −)` preserves,
being an absolute colimit (the last bullet); applying this to I and `I^▷` for κ-small I gives κ-small colimits in
the realization and their preservation. At `κ = ℵ₀`, where `Rex_{ℵ₀}` also asks for idempotent completeness, apply
it in the same way to `Idem` and `Idem^▷`, using the characterization of idempotent completeness above.

*Needs:* EnhancedDerivedSheaves §E0.5 (`Cat∞`), §E5:abstract.4 (*idemCompletion*), §E5:abstract.5
(*barrBeckLurie*), §E0.8; GeneralizedCohomology §2.11 (`Cat∞` has small colimits and is generated by
`Δ[0]` and `Δ[1]`), EnhancedDerivedSheaves §E0.9 (κ-small simplicial sets are κ-compact in `Cat∞`, which is
compactly generated by `Δ[1]`); HTT Corollary 4.4.5.15 with Proposition 4.4.5.12, and HA Remarks 4.7.2.3–4.7.2.4,
as stated in this section.

**Checks.**

- The nerve of finite sets has finite colimits and is idempotent complete, so it is an object of `Rex_{ℵ₀}`;
  the nerve of finite nonempty sets has no initial object and is not.
- G does not preserve coproducts: `Δ[0]` corresponds to the zero ∞-category of `Pr^L_{ℵ₀}`, whose coproduct
  with itself is `0 × 0 = 0`, so the coproduct of two copies of `Δ[0]` in `Rex_{ℵ₀}` is `Δ[0]`, while in `Cat∞`
  it is the discrete ∞-category on two objects, which has no initial object.

### 1.2 Gabriel–Ulmer duality

Prove that `C ↦ C^κ` is an equivalence `Pr^L_κ → Rex_κ`, with inverse `Ind_κ` (GeneralizedCohomology §2.11),
for every regular κ (HTT Propositions 5.5.7.8 and 5.5.7.10, printed pp. 503–504; HA Lemma 5.3.2.9(1),
p. 900; Ara26 Corollary B.6; Gest proof of Theorem 2.9 and its footnote 9, p. 19). Both directions are
functors and the unit and counit are natural equivalences.

- For an idempotent complete small A with κ-small colimits, the Yoneda functor identifies A with the
  κ-compact objects of `Ind_κ(A)` (HTT Lemma 5.4.2.4, printed p. 424); for `κ = ω` this is
  EnhancedDerivedSheaves §E5:presentability.1 (*indCompactComparison*).
- Restriction to κ-compact objects is an equivalence from the ∞-category of κ-good functors `C → D` onto the
  ∞-category of functors `C^κ → D^κ` preserving κ-small colimits (HA proof of Lemma 5.3.2.9, pp. 900–901).

*Needs:* §§0.1–0.2, §1.1; GeneralizedCohomology §2.11 (`Ind_κ`, universal property, compact-representable
comparison); EnhancedDerivedSheaves §E5:presentability.1 (*indCompactComparison*), §E5:abstract.4
(*idemCompletion*).

**Checks.**

- `Ani^κ` corresponds to `Ani`, and `Fun(S^op, Ani)` to the idempotent completion of the closure of the
  representables under κ-small colimits.
- At `κ = ℵ₀` idempotent completeness cannot be dropped: the finite spectra of even Euler characteristic form
  a small stable ∞-category C′ with finite colimits whose inclusion into all finite spectra is not an
  equivalence, yet induces an equivalence on `Ind`, since every finite X is a retract of `X ⊕ ΣX ∈ C′`
  (GeneralizedCohomology §2.11, Checks); without idempotent completeness `Ind_{ℵ₀}` is not conservative.

### 1.3 Limits in `Pr^L_κ`

Prove that `Pr^L_κ` has small limits, preserved by `(−)^κ : Pr^L_κ → Rex_κ → Cat∞` (Gest Proposition 3.3,
p. 21). For uncountable κ prove that the inclusion `Pr^L_κ → PrL` preserves and creates κ-small limits: a
κ-small product of κ-compactly generated ∞-categories is κ-compactly generated with κ-compact objects those
with κ-compact coordinates, and a pullback `D ×_C E` of κ-good functors is κ-compactly generated with
κ-good projections and κ-compact objects `D^κ ×_{C^κ} E^κ` (Ste20 Lemma 5.5.5; Aok25 Propositions 3.1–3.2;
Gest Proposition 3.3 and its proof, pp. 21–22). The bound `max(ℵ₁, κ)` for pullbacks is optimal (Aok25
Remark 3.3).

*Proof route.* For pullbacks: the comma diagram of slices of κ-compact objects over the images of an object
of `D ×_C E` is cartesian with κ-filtered corners, and its projections are cofinal by the cofinality lemma
for κ-filtered ∞-categories along functors preserving κ-small colimits (HTT Lemma 5.4.6.5, printed p. 446,
with `τ = κ` and the second cardinal `ℵ₀`), which this section states and proves.

*Needs:* §§1.1–1.2; EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*), §E0.4 (*IsFinal*,
*isFinal_iff_colimit*).

**Checks.**

- The empty limit is `Δ[0]`, the zero ∞-category, in both `Pr^L_κ` and *PrL*.
- For a κ-small set I, the product of the `Ani` indexed by I in `Pr^L_κ` is `∏_I Ani`, with the point at one
  coordinate and `∅` at the others as κ-compact generators.

### 1.4 Colimits in `Pr^L_κ`

Prove that `Pr^L_κ` has small colimits and that the inclusion into *PrL* preserves them; the colimit of a
small diagram `K → Pr^L_κ` is the limit in large ∞-categories of the diagram `Kᵒᵖ → Pr^R_κ` of right
adjoints, which preserve κ-filtered colimits (HTT Theorem 5.5.3.18, printed p. 472, Proposition 5.5.7.6,
printed p. 503, and Corollary 5.5.3.4, printed p. 467; HA Lemma 5.3.2.9(3), p. 900; Gest Theorem 3.4,
p. 23). This is the case n = 1 of the colimits of the tower in §5.3.

*Needs:* §§0.3, 1.2; EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit_right*).

**Checks.**

- Let `C_n = ∏_{i<n} Ani`, with the κ-good fully faithful functors `C_n → C_{n+1}` extending by `∅`. The
  colimit in `Pr^L_κ` is the limit along the restrictions, `∏_{i ∈ ℕ} Ani`; the union in `Cat∞` consists of
  the sequences that are eventually `∅`, which misses `(∗)_{i ∈ ℕ}` and has no terminal object. A
  sequential colimit along fully faithful morphisms of `Pr^L_κ` is not their union.

### 1.5 Products and coproducts

Prove that the coproduct in `Pr^L_κ` of a set-indexed family `(C_i)` is the naive product `∏_i C_i`, with the
κ-good inclusions extending by initial objects, and that the product in `Pr^L_κ` is `Ind_κ(∏_i C_i^κ)`; the
comparison functor from the product in `Pr^L_κ` to the naive product is an equivalence when `|I| < κ`
(Gest Example 3.5 (1κ) and (2κ), p. 23). So `Pr^L_κ` is κ-semiadditive, and finite products and coproducts
agree for every κ.

*Needs:* §§1.3–1.4.

**Checks.**

- For a set I with `|I| ≥ κ`, the object `(∗)_{i ∈ I}` of `∏_I Ani` has κ-compact coordinates, so it lies in
  `∏_I Ani^κ`, but it is not κ-compact in `∏_I Ani`: it is the κ-filtered colimit of the objects with `∗` on a
  κ-small `J ⊆ I` and `∅` elsewhere, and maps into those are empty for `J ≠ I`. So the comparison
  `Ind_κ(∏_I Ani^κ) → ∏_I Ani` is not fully faithful, and product and coproduct differ.
- `Ani ⊔ Ani = Ani × Ani` in `Pr^L_κ` for every κ: the two inclusions `x ↦ (x, ∅)` and `x ↦ (∅, x)` are
  κ-good.

### Examples

- The coproduct in `Pr^L_κ` of the `Ani` indexed by a set I is `Fun(I, Ani)`. It is κ-compact in `Pr^L_κ`
  exactly when `|I| < κ`: for `|I| < κ` it is a κ-small coproduct of the κ-compact unit (§2.2); for `|I| ≥ κ`
  it is the κ-filtered colimit of the coproducts over the κ-small `J ⊆ I`, and a factorization of its identity
  through one of them would send the point at an index outside J to an object supported on J.
- `Rex_{ℵ₀}` contains the finite spectra, corresponding to `Sp`, and the perfect complexes over a ring R,
  corresponding to `D(R)`.

### Dependencies

Layer 0; EnhancedDerivedSheaves §§E0.4, E0.5, E0.8, E0.9, E5:abstract.4–.5, E5:presentability.1–.2;
GeneralizedCohomology §2.11.

## Layer 2: Tensor product, internal Hom, and `Pr^L_κ` inside itself

This layer makes `Pr^L_κ` a closed symmetric monoidal κ-compactly generated ∞-category and locates it inside
itself.

### 2.1 `Pr^L_κ` is κ-compactly generated

Prove that for every regular κ the large ∞-category `Rex_κ`, equivalently `Pr^L_κ`, is κ-compactly generated,
generated under small colimits by `F(Δ[1])` (Aok25 Proposition 2.3; Gest Theorem 2.9 and Fact 1.14, pp. 12,
19; HA Lemma 5.3.2.9(2), p. 900, for presentability). Thus `Pr^L_κ` is an object of `Pr^L_κ`.

*Proof route.* `Rex_κ` has small colimits by §1.4 transported along §1.2, and is locally small. It is
generated under colimits by free objects, every object being the geometric realization of its monadic bar
resolution (§1.1). F preserves κ-compact objects because G preserves κ-filtered colimits (§1.1,
EnhancedDerivedSheaves §E5:presentability.3), and `Cat∞` is generated by the compact `Δ[1]`.

*Needs:* §§1.1–1.2, 1.4; EnhancedDerivedSheaves §§E0.9, E5:presentability.3.

**Checks.**

- The free object `F(Δ[0])` is `Ani^κ`, the Gabriel–Ulmer image of the unit `Ani`; for `κ = ℵ₀` it consists
  of the retracts of finite anima. `Map_{Rex_κ}(F(Δ[0]), D) ≃ D^≃`, so `Ani` corepresents the core of the
  κ-compact part, as in §0.2.

### 2.2 The symmetric monoidal structure

Prove that for every regular κ, `Pr^L_κ` with Lurie's tensor product is a symmetric monoidal subcategory of
*PrL* with *presentableTensor* (EnhancedDerivedSheaves §E5:presentability.2), with unit `Ani`: the tensor
product of κ-compactly generated C and D is κ-compactly generated, its κ-compact objects are generated
under κ-small colimits and retracts by the `c ⊠ d` with c, d κ-compact, the functor `C × D → C ⊗ D`
preserves κ-compact objects, and the tensor product preserves small colimits separately in each variable
(HA Lemma 5.3.2.11(1)–(4), p. 901; Gest Definition/Proposition 3.6, p. 25). Prove that `Ind_κ` is a symmetric
monoidal equivalence from `Rex_κ`, with the tensor product of idempotent complete small ∞-categories with
κ-small colimits that represents functors preserving κ-small colimits separately in each variable
(followed, for `κ = ℵ₀`, by idempotent completion), onto `Pr^L_κ` (HA Lemma 5.3.2.11(3); Ara26 Theorem B.8).
For uncountable κ, prove that `(−)^κ` identifies `CAlg(Pr^L_κ)` with the ∞-category of essentially small
symmetric monoidal ∞-categories with κ-small colimits preserved separately in each variable by the tensor
product, and functors preserving both (Ara26 Corollaries B.10–B.11). Conclude that `Pr^L_κ` is an object of
`CAlg(Pr^L_κ)`: the free functor F of §1.1 is symmetric monoidal for the cartesian product of `Cat∞`, which
is compactly generated by `Δ[1]` with `Δ[1] × Δ[1]` compact (Aok25 Proposition 2.3 and Lemma 2.4).

*Needs:* §§2.1, 1.2; EnhancedDerivedSheaves §E0.9 (`Δ[1] × Δ[1]` compact in `Cat∞`), §E5:presentability.2
(*presentableTensor*, *presentableTensorUniversal*), §E5:abstract.1–.2; GeneralizedCohomology §2.11 (monoidal Ind
by Day convolution).

**Checks.**

- `Fun(S^op, Ani) ⊗ D ≃ Fun(S^op, D)` (Gest Example 3.7(1), p. 25); for S and T discrete with three points,
  `Ani^S ⊗ Ani^T = Ani^9`, whereas their product and coproduct in `Pr^L_κ` are `Ani^6`, so the tensor product
  is not the product.
- `Sp ⊗ Sp ≃ Sp` (EnhancedDerivedSheaves §E5:presentability.2, Checks).
- The unit `Ani` is κ-compact in `Pr^L_κ` for every κ, including `ℵ₀`: `Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃`, and
  κ-filtered colimits in `Pr^L_κ` are computed on κ-compact objects in `Cat∞` (§1.1).

### 2.3 The internal Hom

Prove that `Pr^L_κ` is closed, with internal Hom from C to D the κ-compactly generated
`Ind_κ Fun^{κ-rex}(C^κ, D^κ)`, where `Fun^{κ-rex}` consists of the functors preserving κ-small colimits
(Gest Proposition 3.8, p. 26). Prove that `Fun^L(C, D)`, the internal Hom of *PrL*, receives a comparison
functor from it, and that for uncountable κ the comparison is an equivalence when C is κ-compact in
`Pr^L_κ` (Gest Proposition 3.8 and its proof, the proposition being stated there without the restriction to
uncountable κ, which the second Check shows is needed). For every regular κ it is an equivalence for `C = Fun(N(A), Ani)`
with A a finite poset (HTT Proposition 5.3.5.15, printed p. 410).

*Proof route.* The internal Hom is the Gabriel–Ulmer dual of the functor ∞-category in `Rex_κ` (§§1.2,
2.2). For the comparison, write a κ-compact C as a retract of a κ-small colimit of the `Fun(Δ[n], Ani)`; both
internal Homs turn this colimit into a κ-small limit, which agrees in `Pr^L_κ` and *PrL* for uncountable κ
(§1.3), and on the generators the comparison is HTT Proposition 5.3.5.15.

*Needs:* §§1.2–1.3, 2.1–2.2; EnhancedDerivedSheaves §E5:presentability.7 (the internal Hom `Fun^L` of *PrL*).

**Checks.**

- For a set I with `|I| ≥ κ`, C the coproduct of I copies of `Ani` and `D = Ani`: the internal Hom of
  `Pr^L_κ` is the product in `Pr^L_κ` of the `Hom(Ani, Ani) = Ani`, that is `Ind_κ(∏_I Ani^κ)`, while
  `Fun^L(C, Ani) = ∏_I Ani`; by §1.5 they differ. Here C is not κ-compact.
- At `κ = ℵ₀` the comparison fails for a compact C. `C = Fun(Bℕ, Ani)`, anima with an endomorphism, is
  compact in `Pr^L_{ℵ₀}` since Bℕ, the pushout of `Δ[1] ← ∂Δ[1] → Δ[0]`, is compact in `Cat∞`. The free
  ℕ-anima on a point is compact in `Fun^L(C, Ani) ≃ Fun(Bℕ, Ani)`, but it is not a retract of an anima with an
  endomorphism with finite underlying anima, having infinitely many path components; so
  `Ind Fun(Bℕ, Ani^{ℵ₀}) → Fun(Bℕ, Ani)` is not an equivalence. The uncountability in the comparison is
  needed.

### 2.4 When `Pr^L_κ` is κ-compact in itself

Prove that if κ is a successor cardinal, `Pr^L_κ` is a κ-compact object of `Pr^L_κ`, equivalently
`Rex_κ^κ` is a κ-compact object of `Rex_κ` (Gest Proposition 2.11 and Corollary 2.12, pp. 19–20). Prove that if
κ is uncountable and a limit cardinal (weakly inaccessible), `Pr^L_κ` is the colimit in `Pr^L_κ` of the
κ-filtered diagram of the `Pr^L_λ`, λ < κ regular, is a retract of none of them, and is not κ-compact (Gest
sketch of Proposition 2.11, p. 20). The case `κ = ℵ₀` is not stated (Scope and ownership). Gest gives only a
sketch of proof; the following statements, which this section proves, carry the argument.

- *Localizations.* For every regular κ, if E is κ-compact in `Pr^L_κ` and W is a set of fewer than κ morphisms
  between κ-compact objects of E, the full subcategory `L_W E` of W-local objects (EnhancedDerivedSheaves §E3.2,
  *accessibleLocalization*) is κ-compactly generated, the localization `E → L_W E` is κ-good, and `L_W E` is
  κ-compact in `Pr^L_κ`.
- *`Cat∞`.* For uncountable κ, `Cat∞` is κ-compact in `Pr^L_κ`.
- *Colimit shapes.* For uncountable κ and a set 𝒦 of fewer than κ simplicial sets, each κ-small, let `Cat∞(𝒦)` be
  the subcategory of `Cat∞` of the ∞-categories admitting colimits indexed by every K in 𝒦 and the functors
  preserving them (HA Definition 4.8.1.1, p. 707). Then `Cat∞(𝒦)` is κ-compactly generated and κ-compact in
  `Pr^L_κ`.
- *Smaller cardinals.* For uncountable κ, `Pr^L_λ` is κ-compact in `Pr^L_κ` for every regular λ < κ, and for
  `λ = κ` when κ is a successor cardinal.
- *Limit cardinals.* If κ is weakly inaccessible, every κ-compact object of `Pr^L_κ` is, for some regular λ < κ,
  κ-compact in `Pr^L_λ`, and every κ-good functor between two such objects is λ′-good for some regular λ′ < κ.

*Proof route.* Localizations: `L_W E` is the pushout in `Pr^L_κ` of `⊔_W Ani ← ⊔_W Fun(Δ[1], Ani) → E`, the right
map classifying the morphisms of W and the left one induced by `Δ[1] → Δ[0]`, since the pullback of the right
adjoints, computed in large ∞-categories (§1.4), consists of the x with `Map(b, x) → Map(a, x)` an equivalence for
each `a → b` in W; `Ani` and `Fun(Δ[1], Ani)` are the free objects on `Δ[0]` and `Δ[1]` (§1.1), κ-compact since
these are compact in `Cat∞` (EnhancedDerivedSheaves §E0.9) and F preserves κ-compact objects (§2.1), and a κ-small
colimit of κ-compact objects is κ-compact (§0.1).

`Cat∞`: by its complete Segal presentation (EnhancedDerivedSheaves §E0.9; HA Proposition A.7.10 and Remark A.7.11,
p. 1440; Aok25 proof of Lemma 2.4), `Cat∞` is `L_W Fun(N(Δ)^op, Ani)` for W the spine inclusions and the
completeness map, countably many maps between ℵ₁-compact presheaves, and `Fun(N(Δ)^op, Ani)` is the free object on
`N(Δ)`, which has countably many nondegenerate simplices. So `Cat∞` is presented by the `Δ[n]` and countably many
relations.

Colimit shapes: a marked ∞-category is a pair `(D, (S_K)_{K ∈ 𝒦})` with `S_K` a union of path components of
`Map(K^▷, D)`, its marked cocones. With the functors carrying marked cocones to marked cocones they form the
pullback of `(Map(K^▷, −))_K : Cat∞ → ∏_𝒦 Ani` and of the target functor `∏_𝒦 Mono(Ani) → ∏_𝒦 Ani`, where
`Mono(Ani) ⊆ Fun(Δ[1], Ani)` is the ∞-category of monomorphisms `S → X` of anima, the objects local for the single
map that asks `S → S ×_X S` to be an equivalence. Both functors preserve small limits and κ-filtered colimits
(EnhancedDerivedSheaves §E0.9 for `K^▷`), so the pullback is a κ-small colimit in `Pr^L_κ` of κ-compact objects
(§§1.4–1.5). `Cat∞(𝒦)` is its localization at two maps between κ-compact objects for each K: one asking that every
K-indexed diagram have a contractible anima of marked extensions, and one asking that for every marked cocone s
the restriction `D_{s/} → D_{s|K/}` be an equivalence, that is, that s be a colimit diagram (HTT Definition
1.2.13.4 and Remark 1.2.13.5, printed p. 47). In a local object the marked cocones are exactly the colimit
cocones, so its morphisms are the functors preserving K-indexed colimits.

Smaller cardinals: an ∞-category has λ-small colimits exactly when it has an initial object, pushouts and
coproducts of μ objects for every cardinal μ < λ, and a functor preserves λ-small colimits exactly when it preserves
these (HTT Propositions 4.4.2.6 and 4.4.2.7, printed pp. 296–297); for `λ = ν⁺` the coproducts of ν objects
suffice, smaller ones being padded with the initial object. So `Rex_λ` is `Cat∞(𝒦)` for 𝒦 made of the empty
simplicial set, the walking span `Λ²₀` and the discrete sets of the cardinalities μ < λ (of cardinality ν alone when
`λ = ν⁺`), with `Idem` added when `λ = ℵ₀` (§1.1): fewer than κ simplicial sets, each κ-small. As `Pr^L_λ ≃ Rex_λ`
(§1.2), this gives the fourth statement, and for `κ = ν⁺` and `𝒦 = {∅, Λ²₀, ν}` the first statement of the
section.

Limit cardinals: a κ-compact C in `Pr^L_κ` is a retract of the colimit X of a κ-small diagram of copies of
`Fun(Δ[1], Ani)` (§§0.1, 2.1). Each of its fewer than κ edges is a κ-good functor, determined by the images of the
two compact generators; each image is a retract of a ν-small colimit of compact objects for some ν < κ, hence
μ-compact for a regular μ < κ, κ being a limit cardinal. By regularity one regular λ < κ bounds all of them, and the
diagram factors through the subcategory `Pr^L_λ`, whose colimits are those of `Pr^L_κ` (§2.5). So X lies in
`Pr^L_λ`, is κ-compact there and is λ-compactly generated by fewer than κ objects; the same count makes every
κ-good functor from X to an object of `Pr^L_λ`, in particular the idempotent of the retract, λ′-good for some
regular λ′ < κ, and the idempotent splits in `Pr^L_{λ′}`, which has all small colimits (§§1.1, 1.4). The
statements for a limit cardinal κ follow. Since κ-filtered colimits in `Rex_κ` are computed in `Cat∞` as filtered
colimits of quasicategories, with the colimits of the mapping anima as mapping anima (§1.1; HTT Proposition
5.5.7.11 and its proof), and the mapping anima of `Pr^L_λ` are unions of path components of those of `Pr^L_κ`
(§§0.2, 0.4), the last statement makes `(Pr^L_κ)^κ` the colimit in `Rex_κ` of the `(Pr^L_λ)^κ`, which by §1.2 is
the colimit statement. If `Pr^L_κ` were κ-compact, its identity would factor through the inclusion of some
`Pr^L_λ`, λ < κ, and every κ-compactly generated ∞-category would be λ-compactly generated; but `Pr^L_{λ⁺}`,
λ⁺ < κ, is κ-compactly generated (§§0.4, 2.1) and its only λ-compact object is the zero ∞-category (§2.5). Each
`Pr^L_λ`, λ < κ, being κ-compact, a retract of one would be κ-compact as well.

*Needs:* §§0.1–0.2, 0.4, 1.1–1.2, 1.4–1.5, 2.1, 2.5; EnhancedDerivedSheaves §E0.9 (κ-small simplicial sets are
κ-compact in `Cat∞`; the complete Segal presentation of `Cat∞`), §E3.2 (*accessibleLocalization*); HTT Propositions
4.4.2.6 and 4.4.2.7 as stated in this section.

**Checks.**

- For `κ = ℵ₁ = ℵ₀⁺`, the three shapes are the empty set, the walking span and a countable set: an
  ∞-category with an initial object, pushouts and countable coproducts has all countable colimits.
- `Cat∞(𝒦)` is not a full subcategory of `Cat∞`: for `𝒦 = {∅}`, the inclusion of `Δ[0]` as the vertex 1 of `Δ[1]`
  is a functor between ∞-categories with initial objects that does not preserve them. Local objects of `Cat∞`
  without marked cocones would form a full subcategory, a different ∞-category; the marked cocones make the
  functors preserving the colimits exactly the morphisms between local objects.
- For κ weakly inaccessible and a regular λ < κ, `Pr^L_{λ⁺}` is an object of `Pr^L_κ` that is not λ-compactly
  generated, its only λ-compact object being the zero ∞-category (§2.5); so the inclusion `Pr^L_λ ⊆ Pr^L_κ` is not
  essentially surjective, which is why the identity of `Pr^L_κ` factors through no `Pr^L_λ`.
- For an uncountable limit cardinal κ, the colimit of the `Pr^L_λ` over regular λ < κ is indexed by a poset
  of cardinality κ, which is κ-filtered by regularity but not κ-small.

### 2.5 Compact objects under change of cardinal

Prove that for regular κ ≤ λ ≤ μ the inclusion `Pr^L_κ ⊆ Pr^L_λ` is symmetric monoidal, preserves small
colimits, and preserves μ-compact objects (Aok25 Remark 2.9 and Definition 1.2). Prove that for κ < λ the
only object of `Pr^L_λ` that is κ-compact is the zero ∞-category (Aok25 Proposition 2.12).

*Proof route.* For the second statement: for a set I of cardinality κ the coproduct `⊕_I C` in *PrL* is also
the product in `Pr^L_λ` (§1.5, `κ < λ`), giving a diagonal `C → ⊕_I C` in `Pr^L_λ`; κ-compactness factors it
through `⊕_{I₀} C` with `|I₀| < κ`, which forces `C = 0`.

*Needs:* §§0.4, 1.4–1.5, 2.1–2.2.

**Checks.**

- `Ani` is κ-compact in `Pr^L_κ` and λ-compact in `Pr^L_λ` (§2.2), but for κ < λ it is not κ-compact in
  `Pr^L_λ`, by the second statement: the inclusion preserves μ-compactness only for μ ≥ λ.
- The zero ∞-category is κ-compact in every `Pr^L_λ`, being the initial object.

### Examples

- `Pr^L_{ℵ₁}` is ℵ₁-compactly generated, a commutative algebra in itself, and ℵ₁-compact in itself.
- `Fun(BG, Ani) ⊗ Sp ≃ Fun(BG, Sp)` for a group G, and `Sp ⊗ D(R) ≃ D(R)` for a ring R.

### Dependencies

Layers 0–1; EnhancedDerivedSheaves §§E0.9, E3.2, E5:abstract.1–.2, E5:presentability.2–.3, E5:presentability.7;
GeneralizedCohomology §2.11.

## Layer 3: Algebras and modules in κ-compactly generated symmetric monoidal ∞-categories

Throughout, C is a commutative algebra in `Pr^L_κ`: a presentably symmetric monoidal ∞-category
(EnhancedDerivedSheaves §E5:abstract.2) that is κ-compactly generated, whose tensor product preserves
κ-compact objects and whose unit is κ-compact (Gest p. 26; §2.2). Algebras, commutative algebras and
modules are those of EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *leftModuleObjects*,
*moduleObjects*).

### 3.1 Choosing the cardinal

Prove that every presentably symmetric monoidal ∞-category C lies in `CAlg(Pr^L_κ)` for some uncountable
regular κ, chosen so that moreover, for every algebra A of C, `RMod_A(C)` is κ-compactly generated and the
action `C × RMod_A(C) → RMod_A(C)` preserves κ-compact objects (HA Lemma 5.3.2.12, p. 902). If C lies in
`CAlg(Pr^L_κ)`, it lies in `CAlg(Pr^L_λ)` for every regular λ ≥ κ (§2.5).

*Needs:* §§0.1, 2.2, 2.5; EnhancedDerivedSheaves §E5:abstract.2, §E5:presentability.6 (for the second Check
only).

**Checks.**

- For a commutative ring R, `D(R)` lies in `CAlg(Pr^L_{ℵ₀})`: R is compact and the derived tensor product of
  perfect complexes is perfect.
- `Fun(BC_p, Sp)` with the pointwise smash product is compactly generated but does not lie in
  `CAlg(Pr^L_{ℵ₀})`: its unit, the sphere with trivial action, is not compact, since homotopy fixed points do
  not commute with the sum `⊕_n Σ^n Hℤ/p` (equal to the product, the summands being in distinct degrees):
  `π_0` of the fixed points of the sum is `∏_n H^n(BC_p; ℤ/p) = ∏_ℕ ℤ/p`, while the sum of the fixed points
  has `π_0 = ⊕_ℕ ℤ/p`. It lies in `CAlg(Pr^L_{ℵ₁})`, homotopy fixed points of `C_p` being a countable limit,
  which commutes with ℵ₁-filtered colimits in `Sp` (EnhancedDerivedSheaves §E5:presentability.6).

### 3.2 Module ∞-categories and base change

Prove for every regular κ: for an algebra A of C, `LMod_A(C)` is κ-compactly generated, the free functor
`C → LMod_A(C)` is κ-good, the forgetful functor preserves small limits and colimits, and the κ-compact
modules are the retracts of κ-small colimits of free modules on κ-compact objects (Aok25 Lemma 2.1; HA
Corollary 4.2.3.7, p. 529; HA Lemma 5.3.2.12(3), p. 902). For A commutative, `Mod_A(C)` (*moduleObjects*) is
an object of `CAlg(Pr^L_κ)` and `C → Mod_A(C)` is a symmetric monoidal κ-good functor (Aok25 Lemma 2.2). For
a map `A → B` of commutative algebras of C, extension of scalars `− ⊗_A B : Mod_A(C) → Mod_B(C)` is
symmetric monoidal and κ-good, and its right adjoint, restriction, preserves small colimits and is linear over
`Mod_A(C)` (Gest proof of Proposition 4.1, p. 30); restriction is κ-good when B is κ-compact as an A-module.

Prove for uncountable κ: if A is κ-compact in C, an A-module is κ-compact in `LMod_A(C)` if and only if its
underlying object is κ-compact in C (Gest proof of Proposition 4.1, p. 30, and the discussion of countable
colimits, p. 26).

*Proof route.* For the last statement, the forgetful functor is κ-good because its right adjoint
`Hom_C(A, −)` preserves κ-filtered colimits when A is κ-compact; conversely an A-module M is the geometric
realization of its bar resolution by the free modules `A^{⊗(k+1)} ⊗ M`, a countable colimit of κ-compact
modules.

*Needs:* §§2.2, 3.1; EnhancedDerivedSheaves §E5:abstract.2 (*leftModuleObjects*, *moduleObjects*,
*extensionScalars*, *moduleUnit*); GeneralizedCohomology §2.11 (relative adjunctions: the right adjoint of a
linear functor is lax linear).

**Checks.**

- `Mod_1(C) ≃ C`, and extension along the identity is the identity (EnhancedDerivedSheaves §E5:abstract.2,
  Checks).
- For a field k, the dual numbers `A = k[ε]/ε²` are compact in `D(k)`, and the module k has compact
  underlying object, but k is not compact in `D(A)`, having no finite resolution by free A-modules; it is
  ℵ₁-compact there. The uncountability in the last statement is needed.
- For `C = D(k)` and `A = k[x]`, restriction `D(k[x]) → D(k)` sends k[x] to `⊕_ℕ k`, which is not compact,
  so it is not ℵ₀-good; it is ℵ₁-good.

### 3.3 Commutative algebras

Prove that for every regular κ, `CAlg(C)` and `Alg(C)` are κ-compactly generated: they are presentable (HA
Corollary 3.2.3.5, pp. 366–367), their forgetful functors to C are conservative and preserve sifted colimits,
in particular κ-filtered ones (HA Proposition 3.2.3.1, p. 365), so the free functors are κ-good and the
κ-compact algebras are the retracts of κ-small colimits of free algebras on κ-compact objects. Coproducts in
`CAlg(C)` are tensor products (HA Proposition 3.2.4.7, p. 371). In particular `CAlg(Pr^L_κ)` is κ-compactly
generated. Prove for uncountable κ that a commutative (or associative) algebra
is κ-compact in `CAlg(C)` (in `Alg(C)`) if and only if its underlying object is κ-compact in C (Gest proof of
Proposition 4.1, p. 30: countable presentation as a commutative algebra, as an associative algebra and as a
module agree).

*Proof route.* For the last statement, with F the free and U the forgetful functor: the free algebra on a
κ-compact X, `⊕_n (X^{⊗n})_{hΣ_n}` in the commutative and `⊕_n X^{⊗n}` in the associative case, is a countable
colimit of κ-compact objects. Every algebra A is the geometric realization of its free resolution
`F(UF)^k U A`, U being conservative and preserving the realization of this U-split simplicial object (§1.1,
last bullet); when UA is κ-compact this is a countable colimit of κ-compact free algebras. Conversely a κ-small
colimit of algebras `A_i` is the realization of the free algebras on the colimits in C of the `(UF)^k U A_i`, F
preserving colimits, so its underlying object is a countable colimit of κ-compact objects when every `U A_i` is
κ-compact. The argument does not use coproducts, which are tensor products in `CAlg(C)` only.

*Needs:* §§1.1, 3.1–3.2; EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*,
*algebraForget*).

**Checks.**

- `CAlg(Ani)` is the ∞-category of commutative monoids in anima; for sets it recovers commutative monoids
  (EnhancedDerivedSheaves §E5:abstract.2, Checks).
- The free commutative algebra on the sphere is compact in `CAlg(Sp)`, but its underlying spectrum
  `⊕_n Σ^∞_+ BΣ_n` is not compact in `Sp` (infinitely many summands with `π_0 = ℤ`); it is ℵ₁-compact. At
  `κ = ℵ₀` κ-compactness of an algebra does not imply that of its underlying object.
- In `CAlg(D(ℚ))`, `ℚ[t] ⊔ ℚ[t] = ℚ[t₁, t₂]`, the tensor product; in `Alg(D(ℚ))` the coproduct is the free algebra
  `ℚ⟨t₁, t₂⟩` on two generators, which is not commutative, so coproducts are tensor products in `CAlg` only. The
  underlying object of `ℚ⟨t₁, t₂⟩` has countable dimension, so it is ℵ₁-compact in `D(ℚ)`, as the last statement
  predicts.

### 3.4 Linear κ-compactly generated ∞-categories

Prove that `Mod_C(Pr^L_κ)`, with the relative tensor product `⊗_C` and unit C, is an object of
`CAlg(Pr^L_κ)` (Gest Definition 3.9, p. 27; §3.2 applied to `Pr^L_κ`, an object of `CAlg(Pr^L_κ)` by §2.2,
and its commutative algebra C). Prove that for a commutative algebra A of C, forgetting the module structure
is an equivalence `CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}`, compatibly with modules, `Mod_B(Mod_A(C)) ≃ Mod_B(C)` for
`A → B` (HA Corollaries 3.4.1.7 and 3.4.1.9, p. 402); applied to `Pr^L_κ` this gives
`Mod_A(C) ∈ CAlg(Pr^L_κ)_{C/} ≃ CAlg(Mod_C(Pr^L_κ))` (Gest p. 26). Prove that the forgetful functor
`Mod_C(Pr^L_κ) → Mod_C(PrL)` is faithful and symmetric monoidal for the relative tensor products, and that the
module base change `M ⊗_C RMod_A(C) ≃ RMod_A(M)` of EnhancedDerivedSheaves §E5:presentability.2
(*categoricalModuleBaseChange*) holds in `Mod_C(Pr^L_κ)`. Prove that `Mod_C(Pr^L_κ)` is closed, with internal Hom
from M to N the κ-filtered completion of the C-linear functors `M^κ → N^κ` preserving κ-small colimits, and that
for uncountable κ and M κ-compact in `Mod_C(Pr^L_κ)` it is the ∞-category of C-linear colimit-preserving functors,
by the argument of §2.3 with the generators `C ⊗ Fun(Δ[n], Ani)` (Gest Proposition 3.8, p. 26).

*Needs:* §§2.2, 3.2; EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*,
*categoricalModuleBaseChange*), §E5:abstract.2.

**Checks.**

- `Mod_Ani(Pr^L_κ) ≃ Pr^L_κ`, `Ani` being the unit.
- `Mod_C(Pr^L_κ)` is not a full subcategory of `Mod_C(PrL)`: for `C = Ani` it is `Pr^L_κ ⊆ PrL`, which omits
  `X ↦ X × A` for `|A| ≥ κ` (§0.2).

### 3.5 The enrichment of a linear ∞-category

For D in `Mod_C(Pr^L_κ)` and an object X of D, the functor `− ⊗ X : C → D` preserves colimits, so it has a
right adjoint `Hom_D(X, −) : D → C` (EnhancedDerivedSheaves §E3.2, *adjointFunctorTheorem*), with
`Map_C(V, Hom_D(X, Y)) ≃ Map_D(V ⊗ X, Y)` naturally (Gest Remark 3.10, p. 27). Construct the evaluation
`Hom_D(X, Y) ⊗ X → Y`, composition `Hom_D(Y, Z) ⊗ Hom_D(X, Y) → Hom_D(X, Z)` and unit `1 → Hom_D(X, X)`, with
associativity and unit equivalences satisfying the pentagon and triangle identities up to homotopy, and the
algebra `End_D(X) = Hom_D(X, X)` of C acting on `Hom_D(X, Y)` (HA Proposition 4.2.1.33, p. 511; HA Theorem
4.8.5.11, p. 749). Only this structure, which Layer 7 uses, is built; enriched ∞-categories in general are
outside this roadmap.

- A morphism `Φ : D → D′` of `Mod_C(PrL)` (C-linear and colimit-preserving, not necessarily κ-good) induces maps
  `Hom_D(X, Y) → Hom_{D′}(ΦX, ΦY)` compatible with composition and units.
- For `D, D′` in `Mod_C(Pr^L_κ)` there are maps `Hom_D(X, Y) ⊗ Hom_{D′}(X′, Y′) → Hom_{D ⊗_C D′}(X ⊠ X′, Y ⊠ Y′)`
  compatible with composition.
- If X is κ-compact in D, `Hom_D(X, −)` preserves κ-filtered colimits, since `V ⊗ X` is κ-compact for κ-compact
  V.
- If D is a commutative algebra of `Mod_C(Pr^L_κ)`, `End_D(1)` is a commutative algebra of C (HA Remark
  4.8.5.12, p. 750).

*Needs:* §3.4; EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*), §E5:abstract.2 (*operadicAlgebras*,
*leftModuleObjects*).

**Checks.**

- For `C = Ani`, `Hom_D(X, Y)` is the mapping anima `Map_D(X, Y)` (Aok25 Example 1.11).
- For `D = C`, `Hom_C` is the internal Hom of C; for `C = D = Pr^L_κ` it is the internal Hom of §2.3, not
  `Fun^L`.
- For `D = Mod_A(C)` and `X = A`, `Hom_D(A, Y)` is the underlying object of Y, and `End_D(A) = A`.

### Examples

- For a field k, `D(k)`-linear κ-compactly generated ∞-categories form `Mod_{D(k)}(Pr^L_κ)`; for D among them,
  `Hom_D(X, Y)` is the k-linear derived mapping object.
- `CAlg(Mod_{D(k)}(Pr^L_κ)) ≃ CAlg(Pr^L_κ)_{D(k)/}` contains `D(R) = Mod_R(D(k))` for every commutative
  k-algebra R.

### Dependencies

Layers 0–2; EnhancedDerivedSheaves §§E3.2, E5:abstract.2, E5:presentability.2, E5:presentability.6;
GeneralizedCohomology §2.11.

## Layer 4: Module categories of commutative algebras

### 4.1 The module-category embedding

Let C be presentably symmetric monoidal. Prove that `A ↦ Mod_A(C)` is a fully faithful functor
`CAlg(C) → CAlg(Mod_C(PrL)) ≃ CAlg(PrL)_{C/}` whose right adjoint sends `C → D` to `End_D(1)`, and that a
symmetric monoidal colimit-preserving `F : C → D` lies in its essential image if and only if its right adjoint
G preserves geometric realizations, is conservative, and satisfies the projection formula
`c ⊗ G(d) ≃ G(F(c) ⊗ d)` (HA Corollary 4.8.5.21, pp. 754–755, with all small simplicial sets as K; HA
Theorem 4.8.5.11 and Remark 4.8.5.12, pp. 749–750).

Prove that if C lies in `CAlg(Pr^L_κ)`, the functor takes values in `CAlg(Mod_C(Pr^L_κ))`, is fully faithful
there, and is a morphism of `Pr^L_κ`: it preserves small colimits and κ-compact objects, equivalently
`D ↦ End_D(1)` preserves κ-filtered colimits (Gest Theorem 3.11, p. 27; Aok25 Lemma 2.11). In particular it
preserves coproducts, `Mod_{A ⊗ B}(C) ≃ Mod_A(C) ⊗_C Mod_B(C)` and `Mod_1(C) ≃ C`. It is natural in C: for a
morphism `φ : C → C′` of `CAlg(Pr^L_κ)`, `C′ ⊗_C Mod_A(C) ≃ Mod_{φ(A)}(C′)` (*categoricalModuleBaseChange*).

*Proof route.* For the κ-version: `CAlg(Mod_C(Pr^L_κ))` is a non-full subcategory of `CAlg(Mod_C(PrL))`,
but every map `A → B` induces the κ-good extension of scalars (§3.2), so the mapping anima agree on the
image. For the right adjoint, for κ-compact V in C, `Map_C(V, End_D(1)) ≃ Map_D(V ⊗ 1, 1)` with V ⊗ 1 and 1
κ-compact in D, and κ-filtered colimits in `Mod_C(Pr^L_κ)` are computed on κ-compact objects in `Cat∞`
(§§1.1, 3.5).

*Needs:* §§1.1, 3.2–3.5; EnhancedDerivedSheaves §E5:abstract.2 (*moduleObjects*), §E5:presentability.2
(*categoricalModuleBaseChange*).

**Checks.**

- The endomorphisms of the unit of `Mod_{D(k)}(1Pr)` are `D(k)`; those of the unit of `1Pr` are `Ani`
  (`Fun^{κ-rex}(Ani^κ, Ani^κ) ≃ Ani^κ`). Taking `1Pr` in place of `Mod_{D(k)}(1Pr)`, that is omitting the
  `D(k)`-linearity, would give `Ani`, not `D(k)`.
- Aoki states the functor as "a morphism of `CAlg(Pr^L_κ)`" and forms the colimit of the tower there (Aok25
  Lemma 2.11 and Remark 2.10); this cannot be meant literally: the coproduct tensor product of `CAlg(D(ℚ))` does
  not preserve colimits in each variable, since `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` is a polynomial ring in three variables
  while `(ℚ[t] ⊗ ℚ[t]) ⊔ (ℚ[t] ⊗ ℚ[t])` has four, and `ℚ[t] ⊗ ℚ = ℚ[t]` is not initial; so `CAlg(C)` is not a
  commutative algebra of `Pr^L_κ` for it. The embedding is a morphism of `Pr^L_κ` preserving coproducts.
- For the polynomial rings `R_m = ℤ[x_1, …, x_m]`, the colimit of the `D(R_m)` along extension of scalars is
  `D(ℤ[x_1, x_2, …])`; the module ℤ on which every `x_i` acts by 0 is extended from no `D(R_m)`, so the
  colimit is larger than the union of the images.

### 4.2 Relative tensor products of module categories

Prove that for a commutative algebra A of C and commutative A-algebras B and B′,
`Mod_B(C) ⊗_{Mod_A(C)} Mod_{B′}(C) ≃ Mod_{B ⊗_A B′}(C)`, naturally in `(B, B′)`, as commutative algebras of
`Mod_C(Pr^L_κ)` (Gest Example 3.12, p. 27): it is the image under §4.1 of the pushout `B ⊔_A B′ = B ⊗_A B′`
(HA Proposition 3.2.4.7, p. 371, in `CAlg(Mod_A(C))`, with §3.4). It agrees with *categoricalModuleBaseChange*
for `M = Mod_B(C)` over `Mod_A(C)`.

*Needs:* §§3.4, 4.1; EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*).

**Checks.**

- For a field k and `B = B′ = k[x]` over `A = k`, the relative tensor product is `D(k[x, y])`, whose unit has
  endomorphism ring `k[x, y]`; the product `D(k[x]) × D(k[x]) = D(k[x] × k[x])` has `k[x] × k[x]` instead.
- For `B′ = A` both sides are `Mod_B(C)`, and for `B = B′ = A` both are `Mod_A(C)`.

### Examples

- For commutative rings `A → B`, `B′`, `D(B) ⊗_{D(A)} D(B′) ≃ D(B ⊗^L_A B′)` (Gest Example 3.12).
- `Mod_{Sp}(Pr^L_κ)` is the image of `Sp` under the embedding for `C = Pr^L_κ`, and `End` of its unit is `Sp`.

### Dependencies

Layers 1–3; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2.

## Layer 5: The tower of presentable n-categories

### 5.1 The tower

For every regular κ define `0Pr = Ani`, `1Pr = Pr^L_κ` and inductively `(n+1)Pr = Mod_{nPr}(1Pr)` (Gest
Definition 1.15, p. 12, and the paragraph after Example 3.12, p. 27; Aok25 Definition 1.2). Prove by
induction that each `nPr` is a commutative algebra of `1Pr` (§§2.2, 3.2), and construct the maps
`(n−1)Pr → nPr` of `CAlg(1Pr)`: `Ani → 1Pr` is the unit of the commutative algebra `1Pr`, sending an anima S to
`Fun(S, Ani)`, and `nPr → (n+1)Pr` is obtained from `(n−1)Pr → nPr` by `Mod_{(−)}(1Pr)` (Gest Remark 4.3, p. 31).
These functors are symmetric monoidal and κ-good. For n ≥ 1 the right adjoint of `nPr → (n+1)Pr` is the
forgetful functor `(n+1)Pr → nPr`, restriction of scalars (§3.2), so an object of `nPr` is also one of `kPr` for
1 ≤ k ≤ n; the right adjoint of `Ani → 1Pr` is `C ↦ Map_{1Pr}(Ani, C) ≃ (C^κ)^≃` (§0.2), which is not forgetful
(Gest Remark 4.3 does not except this map).

- `nPr` is the unit object of `(n+1)Pr`, and `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}` (§3.4).
- `CAlg(nPr)` is κ-compactly generated, by §3.3 with `C = nPr`.
- For n ≥ 1, `nPr` regarded as a commutative algebra of `(n+1)Pr` has `End_{nPr}(1) ≃ (n−1)Pr` (§4.1 at the unit;
  Gest Definition 6.1, p. 47).
- For M an object of `nPr`, n ≥ 1, the internal Hom `Hom_M(X, Y)` of §3.5 is an object of `(n−1)Pr`.

*Needs:* §§0.2, 2.2, 3.2–3.5, 4.1.

**Checks.**

- `Mod_Ani(1Pr) = 1Pr`, consistent with `1Pr = Mod_{0Pr}(1Pr)`.
- `Mod_V(1Pr)` is an object of `2Pr` for every commutative algebra V of `1Pr`, for instance `V = Sp` or `D(k)`.
- For `M = 1Pr` as an object of `2Pr`, `Hom_{1Pr}(C, D)` is the internal Hom of §2.3, whose κ-compact objects
  are the κ-good functors; its other objects are not functors in general (§2.3, Checks).

### 5.2 The embeddings

Prove that for n ≥ 0, `C ↦ Mod_C(nPr)` is a fully faithful functor `CAlg(nPr) → CAlg((n+1)Pr)`, with right
adjoint `End(1)`, and a morphism of `Pr^L_κ` (§4.1 with `C = nPr`); for `n = 0` it sends a commutative monoid M
in anima to the ∞-category of anima with an action of M (Gest Definition 6.1 and its footnote 17, p. 47;
Aok25 Remark 2.10).

*Needs:* §§4.1, 5.1.

**Checks.**

- For the discrete group ℤ as a commutative monoid in anima, `Mod_ℤ(Ani) = Fun(Bℤ, Ani)`, whose unit is the
  free ℤ-anima ℤ, with endomorphisms ℤ.
- `CAlg(Ani) → CAlg(1Pr)` is not essentially surjective: `Sp` is stable, while in every `Mod_M(Ani)` the
  initial object `∅` and the terminal object `∗` differ.

### 5.3 Sequential colimits along the tower

Prove that the sequence `CAlg(Ani) → CAlg(1Pr) → CAlg(2Pr) → ⋯` of §5.2 has a colimit in `Pr^L_κ`, the limit
in large ∞-categories along the right adjoints `End(1)` (§1.4), whose objects are the sequences
`(A_0, A_1, …)` with `A_n ∈ CAlg(nPr)` and equivalences `A_n ≃ End_{A_{n+1}}(1)` (Gest Definition 3.13 and
Remark 3.14, p. 28; Definition 6.1, p. 47; Aok25 Remark 2.10). Each embedding preserves small colimits and
sends pushouts of commutative algebras to relative tensor products (§4.2), and each `CAlg(nPr)` maps to the colimit
fully faithfully, by the functor `A_n ↦ (…, A_n, Mod_{A_n}(nPr), …)`, left adjoint to the projection `A ↦ A_n`.
This colimit is the ∞-category `StRing` of Stefanich rings of RationalAnalyticPrismatization §0.1; this section gives
its existence and its description by sequences for every regular κ (§§1.4, 5.2).

*Needs:* §§1.4, 4.2, 5.2.

**Checks.**

- The image of the initial object `∗` of `CAlg(Ani)` is the sequence `(∗, Ani, 1Pr, 2Pr, …)`.
- The terminal sequence is `(∗, 0, 0, …)`, with 0 the zero ∞-category: `End_0(1) = 0` for n ≥ 1 and the
  endomorphism anima of the unit of 0 is `∗`.

### 5.4 Change of cardinal along the tower

For regular κ ≤ λ define `nPr_κ → nPr_λ` as the identity for `n = 0`, the inclusion of §0.4 for `n = 1`, and
inductively `M ↦ nPr_λ ⊗_{nPr_κ} M`, base change along the map `nPr_κ → nPr_λ` of `CAlg(Pr^L_λ)` (Aok25
Definition 1.2 and Example 4.5). Prove that these functors are symmetric monoidal and colimit-preserving,
compatible with the maps and embeddings of §§5.1–5.2, and preserve μ-compact objects for κ ≤ λ ≤ μ (Aok25
Remark 2.9). Prove that for every object M of `2Pr_κ` the functor `M → Pr^L_λ ⊗_{Pr^L_κ} M`, `m ↦ Ani ⊠ m`, is
dominant: its image generates the target under small colimits, `Pr^L_λ` being generated under colimits by
`Fun(Δ[1], Ani)`, which comes from `Pr^L_κ` (§2.1; Aok25 Example 4.5). In particular the image of `2Pr_κ → 2Pr_λ`
generates `2Pr_λ` under colimits, `2Pr_λ` being generated by the free modules `Pr^L_λ ⊗ Fun(Δ[1], Ani)` (§§2.1, 3.2).

*Needs:* §§0.4, 2.1, 2.5, 3.2, 4.1, 5.1–5.2.

**Checks.**

- For n ≥ 2 the functor does not send an object to the same ∞-category: it sends the unit `1Pr_κ` of `2Pr_κ`
  to `1Pr_λ`, which differs from `1Pr_κ` as an ∞-category when κ < λ, so it is not induced by the inclusion
  `Pr^L_κ ⊆ Pr^L_λ` of §0.4.
- For `n = 1` it is that inclusion, and for `n = 0` the identity of `Ani`.

### 5.5 κ-compact objects along the tower

Prove for uncountable κ that if `nPr` is a κ-compact object of `1Pr`, then `((n+1)Pr)^κ` is the ∞-category
`Mod_{nPr}((1Pr)^κ)` of modules in the small symmetric monoidal ∞-category `(1Pr)^κ`, and
`(n+1)Pr ≃ Ind_κ(Mod_{nPr}((1Pr)^κ))` (§3.2). For a successor cardinal κ, `0Pr` and `1Pr` are κ-compact in
`1Pr` (§§2.2, 2.4), so this applies for `n = 0, 1`. In the notation of Gest Remark 3.16 (p. 28), with
`1Rex^κ_κ = Rex_κ^κ` and `(n+1)Rex^κ_κ = Mod_{nRex^κ_κ}(Rex_κ^κ)`, this is `(nPr)^κ ≃ nRex^κ_κ` and
`nPr ≃ Ind_κ(nRex^κ_κ)` for n = 1, 2; the remark's printed `(nPr^L_κ)^κ = Ind_κ(nRex^κ_κ)` is read this way.
Whether `nPr` is κ-compact in `1Pr` for n ≥ 2 is not asserted (Scope and ownership).

*Needs:* §§1.2, 2.2, 2.4, 3.2, 5.1.

**Checks.**

- For `n = 0` the statement is `(1Pr)^κ = Mod_{Ani}((1Pr)^κ)`.
- The κ-compactness hypothesis on the algebra cannot be dropped: for `C = D(k)`, κ = ℵ₁ and
  `A = k[x_i : i ∈ I]` with `|I| ≥ ℵ₁`, A is ℵ₁-compact as the unit of `Mod_A(C)` but its underlying vector
  space, of dimension `|I|`, is not ℵ₁-compact in `D(k)`.

### Examples

- `2Pr` contains `Mod_{D(k)}(1Pr)`, the k-linear κ-compactly generated ∞-categories, and `Mod_{Sp}(1Pr)`;
  `CAlg(2Pr) ≃ CAlg(1Pr)_{1Pr/}` (§3.4).
- The image of `D(k) ∈ CAlg(1Pr)` in the colimit of §5.3 is `(…, D(k), Mod_{D(k)}(1Pr), Mod_{Mod_{D(k)}(1Pr)}(2Pr), …)`.

### Dependencies

Layers 0–4.

## Layer 6: Dualizable objects

### 6.1 Dualizable objects of a symmetric monoidal ∞-category

Let C be a symmetric monoidal ∞-category, a coCartesian fibration `C^⊗ → N(Fin_*)` with the Segal condition
(EnhancedDerivedSheaves §E5:abstract.1; Tau Ceti `SSet.SymmetricMonoidal`) whose fibre over `⟨1⟩` is C. Prove that
the homotopy category hC (Mathlib `SSet.hoFunctor`) is a symmetric monoidal category (Mathlib
`CategoryTheory.MonoidalCategory` and `CategoryTheory.SymmetricCategory`): its tensor product is induced by the
coCartesian transport `C_⟨2⟩ → C` from the fibre over `⟨2⟩` along the active map `⟨2⟩ → ⟨1⟩` (Tau Ceti
`SSet.CoCartesianTransport`), composed in the homotopy category with an inverse of the Segal equivalence
`C_⟨2⟩ → C × C` (Tau Ceti `SSet.CoCartesianTransport.piFunctor`, a categorical equivalence by
`SSet.IsSegal.isCategoricalEquivalence_piFunctor`) and with `h(C × C) ≃ hC × hC`; its unit is the transport along
`⟨0⟩ → ⟨1⟩` of an object of the fibre over `⟨0⟩`, which is contractible; its associator and unitors are the classes
of the comparison equivalences between composites of transports along two factorizations of one map of `Fin_*`, and
its symmetry is the class of the comparison between the transport along `⟨2⟩ → ⟨1⟩` and its composite with the
transport along the swap of `⟨2⟩`, which lies over the same map; like the tensor product, these comparisons are read
on powers of C through the Segal equivalence `C_⟨n⟩ → Cⁿ` of their source fibre (HA Remark 2.1.2.20, p. 183; Remark
4.1.1.12, p. 457). Prove that another choice of transports gives an
isomorphic structure, through a symmetric
monoidal structure on the identity functor of hC, and that a symmetric monoidal functor (Tau Ceti
`SSet.SymmetricMonoidalFunctor`) induces on homotopy categories a braided monoidal functor (Mathlib
`CategoryTheory.Functor.Braided`), compatibly with identities and composites.

*Proof route.* Two transports along one edge of `N(Fin_*)` are related by an equivalence under the coCartesian
edges that is unique up to homotopy, and a composite of transports is a transport along the composite edge; so the
comparison isomorphisms in hC between composites of transports along one map of `Fin_*` are unique, and the
pentagon, triangle and hexagon identities and the symmetry identity are equalities between such comparisons.
The equivalence `h(C × C) ≃ hC × hC` holds because `SSet.hoFunctor` is monoidal for the cartesian products, and
the Segal equivalences are invertible in the homotopy category because a categorical equivalence induces an
equivalence of homotopy categories (`SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`).

Call an object X of C dualizable if there are an object `X^∨` and a map `e : X^∨ ⊗ X → 1` that extend to a duality
datum in hC: a map `c : 1 → X ⊗ X^∨` for which both triangle composites are homotopic to identities, that is, an
exact pairing of X and `X^∨` in the symmetric monoidal category hC in the sense of Mathlib's
`CategoryTheory.ExactPairing`, with coevaluation c and evaluation e (HA Definition 4.6.1.7, Lemma 4.6.1.6 and
Remark 4.6.1.12, pp. 617–620). Prove that this holds if and only if, for every object A, `A ⊗ X^∨` with `id ⊗ e`
is an exponential of A by X, `Map(D, A ⊗ X^∨) ≃ Map(D ⊗ X, A)` (HA Lemma 4.6.1.6); that the anima of duality data
maps by a trivial fibration onto the core of the dualizable objects, so a dual is unique up to contractible choice
(HA Lemma 4.6.1.10); that symmetric monoidal functors preserve dualizable objects and duals; and that the unit is
dualizable and dualizable objects are closed under ⊗. This is the definition and its basic API only (Scope and
ownership).

- If C is presentably symmetric monoidal with κ-compact unit, every dualizable object is κ-compact:
  `Map(X, −) ≃ Map(1, X^∨ ⊗ −)`.

*Needs:* EnhancedDerivedSheaves §E5:abstract.1; Tau Ceti `SSet.SymmetricMonoidal`, `SSet.CoCartesianTransport`,
`SSet.CoCartesianTransport.piFunctor`, `SSet.IsSegal.isCategoricalEquivalence_piFunctor`,
`SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`, `SSet.SymmetricMonoidalFunctor`; Mathlib
`SSet.hoFunctor` with its monoidal structure for cartesian products,
`CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.Functor.Braided`,
`CategoryTheory.ExactPairing`.

**Checks.**

- In `D(k)` the dualizable objects are the perfect complexes; `⊕_ℕ k` is not dualizable.
- In `Ani` with the cartesian product only the point is dualizable: given `c = (c₁, c₂)`, the first triangle
  composite is the constant map at `c₁`, which is the identity only for a contractible X.
- In `Pr^L_κ`, `Ani^S` for a set S with `|S| < κ` is self-dual, with evaluation `F ↦ ⊔_s F(s, s)` and
  coevaluation the indicator of the diagonal; for `|S| ≥ κ` it is dualizable in *PrL* but not in `Pr^L_κ`,
  not being κ-compact (§1.5, Examples).

### 6.2 Full faithfulness on dualizable objects

Let `F : C → D` be a symmetric monoidal functor of symmetric monoidal ∞-categories with a right adjoint G, such
that the unit `1_C → G(F(1_C)) ≃ G(1_D)` is an equivalence. Prove that for every object X and every dualizable
object Y of C, `Map_C(X, Y) → Map_D(FX, FY)` is an equivalence. Prove that if moreover C and D lie in `Pr^L_κ`
and F is κ-good, the same holds for every Y in the closure of the dualizable objects under κ-filtered colimits
(Gest Lemma 6.3 and its proof, p. 49).

*Proof route.* For Y dualizable, `Map_D(FX, FY) ≃ Map_D(F(X ⊗ Y^∨), 1) ≃ Map_C(X ⊗ Y^∨, G(1)) ≃ Map_C(X, Y)`,
so the unit `Y → GFY` is an equivalence. G preserves κ-filtered colimits (§0.2), so the unit is an
equivalence on κ-filtered colimits of dualizable objects, and `Map(FX, FY) ≃ Map(X, GFY)`.

*Needs:* §§0.2, 6.1.

**Checks.**

- The unit hypothesis is needed: for `Sp → Mod_{𝕊[1/p]}(Sp)`, `G(1) = 𝕊[1/p]`, and on the dualizable sphere
  `π_0` of the endomorphisms goes from ℤ to `ℤ[1/p]`.
- For F an equivalence the hypothesis holds and the conclusion is full faithfulness everywhere.

### 6.3 Self-duality of module categories

Let V be a commutative algebra of `Pr^L_κ` and R a commutative algebra of V. Prove that `Mod_R(V)` is self-dual
in `Mod_V(PrL)`, with evaluation `Mod_R(V) ⊗_V Mod_R(V) ≃ Mod_{R ⊗ R}(V) → Mod_R(V) → V`, extension along the
multiplication followed by restriction to V, and coevaluation `V → Mod_R(V) → Mod_{R ⊗ R}(V)`, extension followed
by restriction along the multiplication (HA Remark 4.8.4.8, p. 737, with all small simplicial sets as K; Gest
proof of Corollary 4.7, pp. 32–33). Prove that for uncountable κ and R κ-compact in `CAlg(V)`, equivalently in
V (§3.3), these maps are κ-good, so that `Mod_R(V)` is self-dual in `Mod_V(Pr^L_κ)` (Gest Corollary 4.7, p. 32,
for κ-presented maps of E∞-algebras). Prove that for every R, `Mod_R(V)` is the κ-filtered colimit in
`Mod_V(Pr^L_κ)` of the `Mod_{R_i}(V)` over the κ-compact `R_i → R` (§§3.3, 4.1), hence, for uncountable κ, a
κ-filtered colimit of dualizable objects.

*Proof route.* κ-goodness: extension of scalars is κ-good (§3.2); restriction `Mod_R(V) → V` is κ-good since R
is κ-compact in V; restriction along `R ⊗ R → R` is κ-good since R is κ-compact as an `R ⊗ R`-algebra (the
fibre of `Map(R, −) → Map(R ⊗ R, −)` commutes with κ-filtered colimits), hence as an `R ⊗ R`-module (§3.3).

*Needs:* §§3.2–3.4, 4.1, 6.1; EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*).

**Checks.**

- For `R = 1`, `Mod_1(V) = V`, and evaluation and coevaluation are the identity of V.
- For a semiadditive V (a stable V, or `V = 1Pr`, §1.5) and `R = 1 × 1 = 1 ⊕ 1`, `Mod_R(V) = V × V`, the idempotents
  of R splitting every module, and the evaluation `V^4 → V × V → V` is `(a_ij) ↦ a_11 ⊕ a_22`, the diagonal pairing, as
  for `Ani^S` in §6.1; for `V = D(k)` this is `D(k × k) = D(k) × D(k)`. Semiadditivity is needed: for `V = Ani` with
  the cartesian product, `1 × 1 = ∗ × ∗ = ∗` is the unit, so `Mod_R(Ani) = Ani`, not `Ani × Ani`.
- For `κ = ℵ₀`, `V = D(k)` and `R = k[x]`, the last step of the evaluation, restriction `D(k[x]) → D(k)`, is not
  ℵ₀-good (§3.2, Checks), so the datum does not lie in `Mod_V(Pr^L_{ℵ₀})`; for `κ = ℵ₁` it does.

### 6.4 Stable κ-compactly generated ∞-categories

Let `Pr^L_{κ,st}` be the full subcategory of `Pr^L_κ` on the stable ∞-categories. Prove that `Sp` is a
commutative algebra of `Pr^L_κ` for every κ, that `Mod_{Sp}(Pr^L_κ) → Pr^L_κ` is fully faithful with essential
image `Pr^L_{κ,st}`, so that `Pr^L_{κ,st}` is a commutative algebra of `2Pr` (§5.1), and that `Pr^L_{κ,st}`,
with the tensor product and unit `Sp`, is a symmetric monoidal subcategory of the stable presentable
∞-categories of EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*) (HA Proposition 4.8.2.18,
p. 722, restricted to κ-good functors). Prove for uncountable κ that an object C of `Pr^L_{κ,st}` is dualizable in
`Pr^L_{κ,st}` if and only if it is dualizable as a presentable stable ∞-category (EnhancedDerivedSheaves
§E5:presentability.4, *IsDualizablePresentable*) and κ-compact in `Pr^L_{κ,st}` (Gest Theorem 4.19, (ii) ⇔ (iii),
and its proof, p. 38).

*Proof route.* Only if: the inclusion into presentable stable ∞-categories is symmetric monoidal, and the unit
`Sp` is κ-compact, so a dualizable object is κ-compact (§6.1). If: by §3.4 for the commutative algebra `Sp`,
the internal Hom of `Pr^L_{κ,st} = Mod_{Sp}(Pr^L_κ)` out of the κ-compact C is the ∞-category of `Sp`-linear
colimit-preserving functors, which are all colimit-preserving functors between stable ∞-categories
(EnhancedDerivedSheaves §E5:presentability.8). So the dual `Fun^L(C, Sp)` is the internal Hom from C to `Sp`, the
evaluation is its counit, and the coevaluation classifies `id_C`, which is κ-good and so a κ-compact object of the
internal Hom `Fun^L(C, C)`; the triangle identities hold in *PrL*, and the mapping anima of `Pr^L_κ` are unions of
components of those of *PrL* (§0.2).

*Needs:* §§0.2, 3.2, 3.4, 5.1, 6.1; EnhancedDerivedSheaves §E5:presentability.2 (*spectra*,
*presentableTensor*), §E5:presentability.4 (*IsDualizablePresentable*), §E5:presentability.8 (`Sp` as an idempotent
commutative algebra of *PrL*).

**Checks.**

- For a set I with `|I| ≥ κ`, `∏_I Sp` is compactly generated, hence dualizable as a presentable stable
  ∞-category; it is the coproduct of I copies of `Sp` in `Pr^L_{κ,st}`, the κ-filtered colimit of the `∏_J Sp`,
  `J ⊆ I` κ-small, along extension by zero, and a factorization of its identity through one of them would kill
  the generators outside J. So it is not κ-compact, hence not dualizable in `Pr^L_{κ,st}`.
- For `|I| < κ`, `∏_I Sp` is dualizable in `Pr^L_{κ,st}`, self-dual as in §6.1.
- The unit `Sp` is dualizable, and for uncountable κ, `D(ℚ) = Mod_{Hℚ}(Sp)` is self-dual in `Pr^L_{κ,st}`
  (§6.3 with `V = Sp`), Hℚ being the countable colimit `colim(𝕊 →2 𝕊 →3 𝕊 → ⋯)` of compact spectra.

### Examples

- For a field k and uncountable κ, `D(k[x])` is self-dual in `Mod_{D(k)}(1Pr)` (§6.3 with `V = D(k)` and
  `R = k[x] = ⊕_ℕ k`, a countable colimit of the unit): the instance n = 1 of Gest Corollary 4.7.
- `D(k[x])` is not self-dual in `Mod_{D(k)}(Pr^L_{ℵ₀})` by this datum (§6.3, Checks).

### Dependencies

Layers 0–5; EnhancedDerivedSheaves §§E5:abstract.1, E5:presentability.2, E5:presentability.4, E5:presentability.8; Tau Ceti
`SSet.SymmetricMonoidal`, `SSet.CoCartesianTransport`, `SSet.SymmetricMonoidalFunctor`; Mathlib `SSet.hoFunctor`,
`CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.Functor.Braided`,
`CategoryTheory.ExactPairing`.

## Layer 7: Homotopy bicategories and adjoint 1-morphisms

Throughout, n ≥ 2 and M is an object of `nPr`, so that for objects X, Y of M the internal Hom `Hom_M(X, Y)` is
an object of `(n−1)Pr` (§§3.5, 5.1), with composition and units as in §3.5.

### 7.1 The homotopy bicategories `h₂M` and `h₂^κM`

Construct a bicategory `h₂M` (Mathlib `CategoryTheory.Bicategory`) with:

- objects the objects of the ∞-category M;
- 1-cells `X ⟶ Y` the objects of the ∞-category `Hom_M(X, Y)`;
- 2-cells `f ⟶ g`: for n = 2 the morphisms of the homotopy category of `Hom_M(X, Y)`, that is
  `π_0 Map_{Hom_M(X, Y)}(f, g)`; for n ≥ 3 the equivalence classes of objects of `Hom_{Hom_M(X, Y)}(f, g)`, an
  object of `(n−2)Pr`;
- vertical composition from the homotopy category (n = 2), respectively from the composition of the
  `(n−2)Pr`-enrichment of `Hom_M(X, Y)` (n ≥ 3); horizontal composition, identities, associators and unitors
  from the composition, units and their associativity and unit equivalences (§3.5).

Construct its sub-bicategory `h₂^κM` with the same objects, the κ-compact objects of `Hom_M(X, Y)` as 1-cells,
and as 2-cells all those of `h₂M` for n = 2 and, for n ≥ 3, the classes of κ-compact objects of
`Hom_{Hom_M(X, Y)}(f, g)`. Prove that κ-compact 1-cells and 2-cells contain the identities and are closed under
composition, the composition morphisms being κ-good and `E × E′ → E ⊗ E′` preserving κ-compact objects (§2.2).
Prove that for every n ≥ 2 the 2-cells `f ⟶ g` of `h₂^κM` are exactly `π_0 Map_{Hom_M(X, Y)}(f, g)`, the mapping
anima of an object E of `(n−1)Pr` being the cores of the κ-compact parts of its internal Homs; so `h₂^κM` is the
homotopy bicategory of the ∞-categories `Hom_M(X, Y)^κ` of morphisms of M (Gest Definition 4.2 and footnote 10,
p. 30; Remark 4.3, p. 31; Proposition 4.1, pp. 29–30). Prove that the two bicategories depend on the chosen
representatives of the internal Homs only up to biequivalence (Tau Ceti `TauCeti.Biequivalence`).

A 1-cell F of M has a right (left) adjoint in M when it has one in `h₂M`, an adjunction being Mathlib's
`CategoryTheory.Bicategory.Adjunction`; it has a κ-good right (left) adjoint when it has one in `h₂^κM`.

*Needs:* §§2.2, 3.5, 5.1; Mathlib `CategoryTheory.Bicategory`, `CategoryTheory.Bicategory.Adjunction`; Tau Ceti
`TauCeti.Biequivalence`.

**Checks.**

- For `M = 1Pr` (n = 2) the 1-cells of `h₂^κM` from C to D are the κ-good functors, and the 1-cells of `h₂M` the
  objects of `Ind_κ Fun^{κ-rex}(C^κ, D^κ)`, which are not all colimit-preserving functors (§2.3, Checks).
- `h₂^κM` is locally full in `h₂M` for n = 2 and not for n ≥ 3: for `M = 2Pr` (n = 3), X = Y = `1Pr` and
  `f = g` the identity, the 2-cells of `h₂M` are the classes of all objects of `Hom_{1Pr}(Ani, Ani) = Ani`,
  those of `h₂^κM` the classes of κ-compact anima.

### 7.2 Functoriality

Prove that a morphism `Φ : M → M′` of `nPr` induces pseudofunctors `h₂M → h₂M′` and `h₂^κM → h₂^κM′`
(Mathlib `CategoryTheory.Pseudofunctor`), from the maps `Hom_M(X, Y) → Hom_{M′}(ΦX, ΦY)` of §3.5, compatibly
with composition of morphisms of `nPr`; and that the forgetful functor `nPr → kPr`, k ≤ n, k ≥ 2, of §5.1 induces
a pseudofunctor `h₂^κ` of M regarded in `nPr` to `h₂^κ` of M regarded in `kPr` that is the identity on objects
and 1-cells (Gest Remark 4.3, p. 31). Prove that for n ≥ 3 and a 1-cell F of `h₂M`, whiskering by F induces
pseudofunctors `h₂(Hom_M(W, X)) → h₂(Hom_M(W, Y))` and `h₂(Hom_M(Y, Z)) → h₂(Hom_M(X, Z))` of the homotopy
bicategories of these objects of `(n−1)Pr`, F acting as a colimit-preserving `(n−2)Pr`-linear functor (§3.5,
first bullet), and that they restrict to `h₂^κ` when F is κ-compact.

*Needs:* §§3.4–3.5, 5.1, 7.1; Mathlib `CategoryTheory.Pseudofunctor`.

**Checks.**

- The identity morphism of M induces the identity pseudofunctor, and whiskering by an identity 1-cell is
  isomorphic to the identity pseudofunctor.
- Whiskering depends on F. For `M = 2Pr` (n = 3) and `W = X = Y = 1Pr`, the unit of `2Pr`, `Hom_M(1Pr, 1Pr) ≃ 1Pr`,
  so a 1-cell F is an object C of `1Pr`, and whiskering by it is `D ↦ C ⊗ D` on the objects of `h₂(1Pr)`. For
  `C = Fun(S, Ani)` with S a set of two points it sends `Ani` to `Ani × Ani` and the identity 1-cell of `Ani` to
  that of `Ani × Ani`; for `C = 0` it is constant at 0 and sends every 1-cell to the identity of 0. A construction
  that ignores F, which passes the first Check, fails this one.

### 7.3 Adjunctions in the two bicategories

Prove that if F and G are κ-compact 1-cells and `F ⊣ G` in `h₂M`, the unit and counit are 2-cells of `h₂^κM`;
hence a κ-compact F has a right adjoint in `h₂^κM` if and only if it has a right adjoint in `h₂M` whose 1-cell is
κ-compact, and likewise for left adjoints. This comparison of the two bicategories is not stated in the sources; it
is what lets an adjunction with κ-good 1-cells, in the sense of Gest Definition 4.2, be read in either of them.

*Proof route.* For n = 2 the sub-bicategory is locally full. For n ≥ 3, the functor `α ↦ (εF)∘(Fα)` from
`Hom_{End_M(X)}(id, GF)` to `Hom_{Hom_M(X, Y)}(F, F)` is an equivalence of ∞-categories, with inverse
`β ↦ (Gβ)∘η`, by the triangle identities and the naturality of the composition of §3.5; it sends the unit η to
`id_F`, which is κ-compact, being the image of the unit object under the κ-good unit morphism, and equivalences
preserve κ-compact objects. The counit is treated in the same way.

*Needs:* §§3.5, 7.1–7.2.

**Checks.**

- An adjunction in `h₂^κM` is one in `h₂M` through the inclusion pseudofunctor; for `M = 1Pr` the converse
  concerns only the 1-cells, since the 2-cells agree.

### 7.4 Adjoints of linear functors

Let V be a commutative algebra of `1Pr` and `M = Mod_V(1Pr)`, an object of `2Pr`. Prove that the κ-compact
objects of `Hom_M(X, Y)` are the V-linear κ-good functors `X → Y`, its morphisms between them the V-linear
natural transformations, and its general objects the κ-filtered formal colimits of these, which map to V-linear
colimit-preserving functors by a functor that is an equivalence when κ is uncountable and X is κ-compact in
`Mod_V(Pr^L_κ)` (§3.4). Prove that a 1-cell F of `h₂^κM` has a right adjoint in `h₂^κM` if and only if
the right adjoint G of its underlying functor preserves small colimits and κ-compact objects and the canonical
lax V-linear structure on G (GeneralizedCohomology §2.11, relative adjunctions; HA Corollary 7.3.2.7, p. 1292) is
strict (Gest Proposition 4.1, pp. 29–30, and the proof of Proposition 6.2, p. 48; Ste20 Definition 5.5.2). Prove
that if V is generated under colimits by dualizable objects, the strictness is automatic (Ste20 Proposition
5.5.3(ii)). For `V = Ani`, prove that `h₂^κ(1Pr)` is biequivalent (Tau Ceti `TauCeti.Biequivalence`) to the
locally full sub-bicategory of Mathlib's `SSet.QCat.bicategory` (taken in universe u + 1) on the κ-compactly
generated ∞-categories and κ-good functors, so that its adjunctions are the adjunctions of ∞-categories in which
both functors are κ-good.

*Proof route.* An adjunction in `h₂^κM` maps under the forgetful pseudofunctor to an adjunction of underlying
functors; by uniqueness of adjoints the V-linear structure of the right adjoint 1-cell is the canonical lax one,
which is therefore strict. Conversely, the relative adjunction over the operad of modules makes unit and counit
V-linear and the triangle identities hold V-linearly.

*Needs:* §§2.3, 3.4–3.5, 5.1, 7.1–7.2; GeneralizedCohomology §2.11 (relative adjunctions); Mathlib
`SSet.QCat.bicategory`; Tau Ceti `TauCeti.Biequivalence`.

**Checks.**

- For `V = D(ℤ)` and `F = − ⊗ ℤ[T] : D(ℤ) → D(ℤ[T])`, the right adjoint is restriction, colimit-preserving and
  `D(ℤ)`-linear; it sends `ℤ[T]` to `⊕_ℕ ℤ`, so F has a κ-good right adjoint for uncountable κ and none for
  `κ = ℵ₀`.
- `V = Sp` is generated by the dualizable sphere, so every exact functor between stable κ-compactly generated
  ∞-categories whose right adjoint preserves colimits and κ-compact objects has a right adjoint in
  `h₂^κ(Mod_{Sp}(1Pr))`.
- On `Fun(Δ[1], Ani)`, evaluation at 1 (the colimit) is left adjoint to the constant functor, which is left
  adjoint to evaluation at 0 (the limit); the three functors preserve colimits and compact objects, so both
  adjunctions lie in `h₂^κ(1Pr)` for every κ. They are the images under `Fun(−, Ani)` of the adjunctions
  `p ⊣ t₁` and `t₀ ⊣ p` of the Conventions, the order of adjoints being reversed.

### Examples

- For a field k, `M = Mod_{D(k)}(1Pr)` has as 1-cells of `h₂^κM` the k-linear κ-good functors and as 2-cells the
  homotopy classes of k-linear natural transformations; `D(k) → D(k[x])` has a κ-good right adjoint for uncountable
  κ.
- For `M = 1Pr`, `h₂^κM` is biequivalent to the homotopy bicategory of κ-compactly generated ∞-categories and
  κ-good functors (§7.4).

### Dependencies

Layers 2–5; GeneralizedCohomology §2.11; Mathlib `CategoryTheory.Bicategory`,
`CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor`, `SSet.QCat.bicategory`; Tau Ceti
`TauCeti.Biequivalence`.

## Layer 8: The ambidexterity criterion

Throughout, n ≥ 3 and M is an object of `nPr`; for an object X, `End_M(X) = Hom_M(X, X)` is an object of
`(n−1)Pr` with n − 1 ≥ 2, so `h₂(End_M(X))` and `h₂^κ(End_M(X))` are defined (§7.1). A 2-cell of M between
1-cells `X ⟶ Y` is a 1-cell of `h₂(Hom_M(X, Y))`, and vertical composition of 2-cells is composition of 1-cells
there.

### 8.1 Right adjoints of 2-cells

Prove that, in `h₂(Hom_M(X, Y))`, if 2-cells `α : f ⟶ g` and `β : g ⟶ h` have right adjoints, so does their
vertical composite, with right adjoint the composite of the right adjoints in the opposite order (Mathlib
`CategoryTheory.Bicategory.Adjunction.comp`; Gest, proof of Proposition 4.4, p. 31, which uses that passing to
right adjoints is compatible with composition); that right adjoints are unique up to unique invertible 2-cell of
`h₂(Hom_M(X, Y))` and the right adjoint of an identity 2-cell is the identity; and that whiskering by a 1-cell
carries adjunctions of 2-cells to adjunctions (§7.2 with Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`).
The same holds in `h₂^κ` for κ-compact cells.

*Needs:* §7.2; Mathlib `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor`.

### 8.2 The criterion

Let `F : X ⟶ Y` be a 1-cell of `h₂M`. Prove that the following are equivalent (Gest Proposition 4.4 and Remark
4.5, p. 31, stated there for an (∞, 3)-category):

- (i) F has a right adjoint `F^R`, with unit `η : 𝟙 X ⟶ F ≫ F^R` and counit `ε : F^R ≫ F ⟶ 𝟙 Y`, such that η has a
  right adjoint in `h₂(End_M(X))` and ε has a right adjoint in `h₂(End_M(Y))`;
- (ii) F has a left adjoint `F^L`, with unit `η′ : 𝟙 Y ⟶ F^L ≫ F` and counit `ε′ : F ≫ F^L ⟶ 𝟙 X`, such that η′ and ε′
  have left adjoints.

Under (i), `F^R ⊣ F` with unit `ε^R : 𝟙 Y ⟶ F^R ≫ F` and counit `η^R : F ≫ F^R ⟶ 𝟙 X`, giving a canonical
identification `F^L ≅ F^R`. Prove the dual form: F has a right adjoint whose unit and counit have left adjoints if
and only if F has a left adjoint whose unit and counit have right adjoints, again with `F^L ≅ F^R`. Prove the same
statements in `h₂^κM`, with adjoints in the `h₂^κ(End_M(−))`.

*Proof route.* Take `ε^R` and `η^R` as unit and counit. The triangle identities of `(η, ε)`, read as
isomorphisms between composites of whiskered 2-cells in `h₂(Hom_M(X, Y))` and `h₂(Hom_M(Y, X))`, become under
passage to right adjoints (§8.1) the triangle identities of `(ε^R, η^R)`; and `η^R`, `ε^R` have the left adjoints
η, ε, giving (ii). The converse is the mirror argument with left adjoints.

*Needs:* §§7.1–7.3, 8.1.

**Checks.**

- The identity 1-cell: `η = ε = id`, whose adjoints are identities, so `𝟙 X` is its own two-sided adjoint.
- Let V be a commutative algebra of `1Pr`, `X = Mod_V(1Pr)` the unit of `M = Mod_X(2Pr)` (an object of `3Pr`),
  and `F : X ⟶ X × X` the diagonal, with right adjoint the sum; M is semiadditive, its forgetful functor to
  `Pr^L_κ` preserving finite products and coproducts (§1.5). Under `End_M(X) ≃ X` the unit η is the diagonal
  `V → V × V`. Under `End_M(X × X) ≃ X^{2×2}`, the matrix of the values on the two summands, `F^R ≫ F` is the
  matrix with V in every entry and `𝟙` the matrix with V on the diagonal and 0 off it, so the entries of ε are
  the identities of V and the functors `V → 0`. If V is stable these have the colimit-preserving V-linear right
  adjoints `(a, b) ↦ a ⊕ b`, the identities and `0 → V` picking the zero object, so (i) holds and the sum is also
  left adjoint to F (Gest Corollary 4.6, p. 32, for the fold map). If `V = Ani`, the right adjoint
  `(a, b) ↦ a × b` of the diagonal does not preserve coproducts and the right adjoint `0 → Ani` of `Ani → 0`
  picks the terminal anima and does not preserve the initial object, so (i) fails, while the left adjoints
  `(a, b) ↦ a ⊔ b` and `0 → Ani` picking ∅ exist and the dual form applies. The two forms cannot be mixed.
- For a field k and `F = − ⊗ k[x] : D(k) → D(k[x])` in `M = Mod_{D(k)}(1Pr)`, an object of `2Pr` (n = 2), F has a
  κ-good right adjoint for uncountable κ (§7.4) and no left adjoint, since it does not preserve the product
  `∏_ℕ k`; the criterion does not apply at n = 2, where η is a morphism of the ∞-category `End_M(D(k)) = D(k)`
  and no adjoints of it are defined.

### Examples

- For a field k and uncountable κ, `F = Mod_{(−)}(1Pr)` applied to `k → k[x]`, `Mod_{D(k)}(1Pr) → Mod_{D(k[x])}(1Pr)`
  in `M = Mod_{Mod_{D(k)}(1Pr)}(2Pr)`, satisfies (i): η corresponds to `D(k) → D(k[x])`, which has the κ-good
  `D(k)`-linear right adjoint restriction and no left adjoint, and ε to `D(k[x, y]) → D(k[x])`, which has a right
  adjoint (Gest Corollary 4.6 and its proof, p. 32). So F is ambidextrous by (i), and the dual form does not
  apply.

### Dependencies

Layer 7; Mathlib `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor`.

## Layer 9: Presentable n-categories without a fixed cardinal

### 9.1 Aoki's presentable n-categories

Define `nPr` without subscript as the colimit of the `nPr_κ` over the large poset of small regular cardinals,
along the functors of §5.4, formed in the ∞-category of all ∞-categories of universe u + 1, which need not be
locally small (Aok25 Definition 1.2). Prove that for n = 1 it is *PrL*, the union of the `Pr^L_κ` (§0.4), which is
not locally small (Conventions), and that it is also the colimit of the `(nPr_κ)^κ` (Aok25 Remark 2.9). Every object
of `nPr` comes from some `nPr_κ`.

*Needs:* §§0.4, 5.4; GeneralizedCohomology §2.11 (colimits in `Cat∞`, taken in universe u + 1).

**Checks.**

- Each `nPr_κ` has all small limits, being κ-compactly generated (§0.1); the failure of limits in §9.4 is a
  feature of the colimit over κ, not of any fixed κ (Aok25 Remark 1.14).
- For n = 0 the colimit is constant at `Ani`.

### 9.2 Stefanich's definition

Fix universes u < v, and let K be the cardinal of the u-small sets (Mathlib `Cardinal.univ`), a regular cardinal
of universe v. Let `REX_K` be the ∞-category of the ∞-categories of universe v that admit u-small colimits, with the
functors preserving them; no local smallness is asked (Ste20 Notation 5.1.1; Aok25 §2.3). For a small regular κ let
`REX_κ` be defined in the same way with κ-small colimits, its objects idempotent complete for `κ = ℵ₀` as in §1.1.
Both are large ∞-categories relative to the universe v (Conventions, with v in place of u), and compact generation
and `IND_K` are taken relative to v. Prove that `REX_K` is K-compactly generated and that its K-compact objects are the
presentable ∞-categories, `(REX_K)^K ≃ PrL` and `REX_K ≃ IND_K(PrL)` (Ste20 Proposition 5.1.4; Aok25 Proposition
2.15). Define Stefanich's presentable n-categories as `(Mod^pr)^n(Ani)`, where `Mod^pr` sends a commutative
algebra C of `REX_K` to the K-compact objects of `Mod_C(REX_K)` (Ste20 Definitions 1.1.1 and 5.2.2; Aok25
Definition 2.17). Prove that there is a canonical equivalence from `nPr` (§9.1) to Stefanich's, so that the latter
does not depend on the enlargement (Aok25 Theorem A, proved as Theorem 2.18).

*Proof route.* By induction on n, using that for a small regular κ and an algebra C of `Rex_κ`,
`IND_K(LMod_C(Rex_κ)) ≃ LMod_C(REX_κ)` (Aok25 Lemma 2.19, from §3.2), and that for a compatible family `C(κ)` of
algebras of `Pr^L_κ` with colimit C in `REX_K`, the colimit of the `LMod_{C(κ)}(Pr^L_κ)` is the K-compact part of
`LMod_C(REX_K)` (Aok25 Lemma 2.20), which reduces to the statement for `REX_K` above.

*Needs:* §§0.1, 1.2, 2.1, 2.5, 3.2, 3.4, 9.1; Mathlib `Cardinal.univ`; EnhancedDerivedSheaves §E5:presentability.2
(for the second Check only).

**Checks.**

- For n = 1 both sides are *PrL*.
- The ∞-category of presentable ∞-categories of universe v is not `IND_K(PrL)`: by the argument of §2.5, applied
  in universe v with K in the role of κ, its only K-compact object is the zero ∞-category (Aok25, remark before
  Proposition 2.15); Stefanich's definition uses `REX_K`. That ∞-category is not `Pr^L_λ` for one λ, so the statement of
  §2.5 does not apply; but in it the coproduct and the product of a v-small family are both the naive product
  (EnhancedDerivedSheaves §E5:presentability.2, *presentable_limit*, *presentable_limit_right*), so for `|I| = K`
  the diagonal `C → ⊕_I C` exists, and a K-compact C factors it through fewer than K summands, forcing `C = 0`.
- Local smallness cannot be asked of the objects of `REX_K`. Let G be a free group on a set of cardinality K and
  take the constant `BG`-diagram at `Ani`. In `REX_K` its colimit is the closure of the representable under u-small
  colimits in `Fun(BG, ANI)`, with `ANI` the anima of universe v; it corepresents objects with a G-action, and the
  representable has endomorphisms G, which is not u-small. Among locally small ∞-categories with small colimits the
  diagram has no colimit: in a locally small colimit the universal object with G-action has a u-small group of
  automorphism classes, so some `g ≠ 1` acts by a map homotopic to the identity, while a finite quotient
  `φ : G → Q` with `φ(g) ≠ 1` (free groups are residually finite) and the regular Q-anima in `Fun(BQ, Ani)`, with G
  acting by right multiplication through φ, give an object on which g does not act trivially.

### 9.3 Dominant morphisms and their complexity

For A an object of `Rex_κ` and a replete full subcategory S of A, let `T_κ(S)` be the full subcategory of pushouts
of spans of κ-small coproducts of objects of S, and define `T^α_κ(S)` by transfinite recursion, taking unions at
limit ordinals (Aok25 Definition 4.1). Prove that functors preserving κ-small colimits, the morphisms of `Rex_κ`,
carry `T^α_κ(S)` into `T^α_κ` of the essential image of S (Aok25 Lemma 4.2) and that `T^κ_κ(S) = T^α_κ(S)` for α
≥ κ is the closure of S under κ-small colimits (Aok25 Lemma 4.3). Call a morphism of *PrL* dominant when its image
generates the target under colimits (Aok25 Definition 4.4). Prove: every morphism of *PrL* factors uniquely as a
dominant morphism followed by a fully faithful one (Aok25 Lemma 4.6); a κ-good `F : C → D` is dominant if and only
if every κ-compact object of D is a retract of an object of `T^κ_κ(F(C^κ))` (Aok25 Lemma 4.7); a morphism of stable
presentable ∞-categories is dominant if and only if its cofibre in *PrL* is zero (Aok25 Lemma 4.8). For uncountable
κ and a κ-good F between stable κ-compactly generated ∞-categories with zero cofibre, its complexity `c_κ(F)` is
the least α with `T^α_κ(F(C^κ)) = D^κ` (Aok25 Definition 4.9); prove `c_λ(F) ≤ c_κ(F) + ω + 2` for `ℵ₀ < κ ≤ λ`
(Aok25 Proposition 4.10, with §0.1 for Aok25 Lemma 4.11). For ordinals μ and α, call a functor `E : μ^op → Sp`
α-nilpotent when `E(β + α) → E(β)` is zero for every ordinal β with `β + α < μ` (Aok25 Example 4.13); 0-nilpotent
means zero, and a γ-nilpotent E is γ′-nilpotent for every γ′ ≥ γ. For an ordinal ρ, let
`F_ρ : Fun(ρ^δ, Sp) → Fun(ρ^op, Sp)` be the colimit-preserving functor sending the generator at `α < ρ` to
`X(α) = cofib(colim_{β<α} Y(β) → Y(α))`, with ρ^δ the discrete set ρ and Y the Yoneda embedding of the ordinal ρ:
`Y(α)` is 𝕊 at the β ≤ α, with identity transition maps, and 0 elsewhere, and `X(α)` is 𝕊 at α and 0 elsewhere.
`F_ρ` has zero cofibre, each `Y(α)` being built from the `X(β)`, β ≤ α, by extensions and colimits. For a regular λ,
`F_ρ` is λ-good if and only if `ρ ≤ λ`: for `α < λ` the colimit defining `X(α)` is λ-small, while for `ρ > λ` the
object `X(λ)` is not λ-compact (Checks). Prove that for every ordinal ρ, every regular λ ≥ ρ and every ordinal α,
every object of `T^α_λ(F_ρ(C_ρ^λ))`, with `C_ρ = Fun(ρ^δ, Sp)`, is `2^α`-nilpotent (ordinal exponentiation), by
induction on α: the objects of `F_ρ(C_ρ^λ)` are sums of the `E ⊗ X(β)` with E a spectrum, whose transition maps are
zero, so they are 1-nilpotent; a sum of γ-nilpotent objects is γ-nilpotent, a cofibre of a map of γ-nilpotent
objects is `γ·2`-nilpotent, and `2^α·2 = 2^{α+1}`; at a limit ordinal α, a `2^{α′}`-nilpotent object with `α′ < α` is
`2^α`-nilpotent. For a regular κ let `F = F_κ : C → D`, with `C = Fun(κ^δ, Sp)` and `D = Fun(κ^op, Sp)`. Prove
`c_λ(F) ≥ κ` for uncountable λ ≥ κ: `Y(β)` is γ-nilpotent exactly for γ > β, so for α < κ the compact object
`Y(2^α)`, where `2^α < κ`, is not `2^α`-nilpotent and so not in `T^α_λ(F(C^λ))` (Aok25 Example 4.13, whose
witness, the constant diagram `Y(0)`, is the 1-nilpotent `X(0)` and is replaced here by `Y(2^α)`). Prove that for
ordinals ρ, γ and α with `δ + α < ρ` for every
`δ < ρ` (for instance an infinite cardinal ρ and `α < ρ`), the functor
`Fun(ρ^op, Sp) ⊕ Fun(γ^op, Sp) → Fun((ρ + γ)^op, Sp)` given by left Kan extension along `ρ ⊆ ρ + γ` and right Kan
extension along the final segment restricts to an equivalence on α-nilpotent objects (Aok25 Lemma 4.17, stated there
for an infinite cardinal; its proof uses only that an α-nilpotent `E : ρ^op → Sp` has zero limit, which holds when
ρ is closed under adding α, E being then zero as a pro-object).

*Needs:* §§0.1, 1.2, 1.5, 6.4; EnhancedDerivedSheaves §E3.1 (Kan extensions), §E0.4 (stability).

**Checks.**

- `T^0_κ(S) = S`, and for S all of A, which has κ-small colimits, `T^1_κ(S) = S`.
- The identity of a stable C is dominant with complexity 0; the inclusion of the zero ∞-category into a nonzero
  stable C is not dominant, its cofibre being C.
- At α = 0 the bound reads 1-nilpotent (`2^0 = 1`): `T^0_λ(F(C^λ)) = F(C^λ)` is made of diagrams with zero
  transition maps, among them `X(0) = Y(0) ≠ 0`, so a bound `2·α`, 0-nilpotent and hence zero, would be false.
  `Y(1)`, which is 𝕊 at 0 and 1 with identity transition, is not 1-nilpotent and so not in `T^0_λ(F(C^λ))`, while
  `Y(0)` is 1-nilpotent and lies there: the witness is `Y(2^α)`, not `Y(0)`.
- For a regular λ and `ρ > λ`, for instance the ordinal `ρ = λ + λ` of cardinality λ, `F_ρ` is not λ-good: in
  `Fun(ρ^op, Sp)`, `Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))`, which is 0 for each `E = Y(j)`, `j < λ`, the values
  of `Y(j)` above j being 0, and is `Σ^{-1}𝕊` for their λ-filtered colimit, which is 𝕊 on `[0, λ)` with identity
  transition maps and 0 at λ. A size count alone, `|λ + λ| = λ`, does not make `F_{λ+λ}` λ-good.

### 9.4 Presentable 2-categories without a pullback

For uncountable κ, `Fun(Δ[1], Pr^L_{κ,st}) ≃ Fun(Δ[1], Ani) ⊗ Pr^L_{κ,st}` is an object of `2Pr_κ` (§§2.2, 6.4), and
the cofibre `cofib : Fun(Δ[1], Pr^L_{κ,st}) → Pr^L_{κ,st}`, a pushout in `Pr^L_{κ,st}`, is a morphism of `2Pr_κ`.
Let `Dom_κ` be its fibre over 0, a pullback in `2Pr_κ` computed in *PrL* (§1.3), whose objects are the dominant
κ-good functors (Aok25 Definition 4.15). Prove that
for `μ ≥ λ > κ > ℵ₀` the functor `Pr^L_μ ⊗_{Pr^L_κ} Dom_κ → Pr^L_μ ⊗_{Pr^L_λ} Dom_λ` is not dominant, so that
`2Pr_κ → 2Pr_λ` does not preserve pullbacks (Aok25 Proposition 4.16). Prove that in `2Pr` (§9.1) the cospan
`Fun(Δ[1], Pr^L_st) → Pr^L_st ← 0` has no pullback (Aok25 Theorem 4.14). Consequently Stefanich's conjecture that
presentable n-categories have small limits (Ste20 Conjecture 5.5.1) fails for n = 2, for Aoki's and, by §9.2, for
Stefanich's presentable 2-categories (Aok25 Theorem B).

*Proof route.* Aoki's, with another auxiliary ordinal. It suffices to show that the images of `Dom_κ` and `Dom_λ`
in `Dom_μ` generate different subcategories under colimits, by the dominance of §5.4 (Aok25 Example 4.5). Take an
ordinal ρ of cardinality κ with `δ + 2^{κ+ω+2} < ρ` for every `δ < ρ`, for instance `ρ = 2^{κ+ω+2}·ω`. The
identification `(ρ + ρ)^δ = ρ^δ ⊔ ρ^δ` and the functor of Lemma 4.17 for `(ρ, ρ)` form a morphism
`F_ρ ⊕ F_ρ → F_{ρ+ρ}` (§9.3). Its functors are κ⁺-good, every `α < ρ + ρ` having cardinality at most κ, so it is a
morphism of `Dom_{κ⁺}`, hence of `Dom_λ`; it is not an equivalence, the representable `Y(ρ)` not lying in the image
of the functor of Lemma 4.17. For F in `Dom_κ`, maps out of its image in `Dom_μ` see only the `T^α_μ` with
`α ≤ κ + ω + 2` (Lemma 4.3 and Proposition 4.10), whose objects are `2^α`-nilpotent, and there the functor of
Lemma 4.17 for ρ is an equivalence; so they do not distinguish the source and target of the morphism. Aoki takes λ
in place of ρ, but `F_{λ+λ}` is not λ-good (§9.3, Checks), so his morphism does not lie in `Dom_λ`. For the
pullback in `2Pr`: if the cospan had a pullback L, with values `L(κ)` in `2Pr_κ` for large κ, there would be an
increasing sequence of regular cardinals `κ_0 ≤ κ_1 ≤ ⋯` and morphisms `Dom_{κ_n} → L(κ_{n+1}) → Dom_{κ_{n+1}}`
composing to the change-of-cardinal maps, and a second such sequence `λ_0 < λ_1 ≤ ⋯` starting at
`λ_0 = (sup_n κ_n)⁺`. With `λ_∞ = (sup_n λ_n)⁺`, the colimits over n of the base changes to `2Pr_{λ_∞}` of the
`Dom_{κ_n}` and of the `Dom_{λ_n}` are both `L(λ_∞)`, to which every `L(κ_n)` and `L(λ_n)` base changes, and the
comparison between them is induced by the change-of-cardinal maps, which factor through `Dom_{λ_0}`. So the image of
`Dom_{λ_0}` in `Dom_{λ_∞}` generates under colimits that of every `Dom_{λ_n}` (§5.4), against the non-dominance for
`λ_0 < λ_1 ≤ λ_∞`
(Aok25 proof of Theorem 4.14).

*Needs:* §§1.3, 2.2, 5.4, 6.4, 9.1, 9.3.

**Checks.**

- `Dom_κ` contains the identity of every stable κ-compactly generated C and the zero functor `0 → 0`, and not
  `0 → C` for `C ≠ 0`.
- In each `2Pr_κ` the same cospan has a pullback, `Dom_κ` itself (§9.1, Checks); the obstruction is to choosing
  these compatibly in κ.

### Examples

- `Pr^L_{ℵ₁,st}` and `Fun(Δ[1], Pr^L_{ℵ₁,st})` are objects of `2Pr_{ℵ₁}`, and `Dom_{ℵ₁}` is the fibre product of
  `Fun(Δ[1], Pr^L_{ℵ₁,st})` and the zero ∞-category 0 over `Pr^L_{ℵ₁,st}`, along `cofib` and `0 → Pr^L_{ℵ₁,st}`.

### Dependencies

Layers 0–6; EnhancedDerivedSheaves §§E0.4, E3.1, E5:presentability.2; GeneralizedCohomology §2.11; Mathlib
`Cardinal.univ`.

## Scope and ownership

This roadmap owns, for a fixed regular cardinal κ: κ-compactly generated ∞-categories, `Pr^L_κ`, `Pr^R_κ` and
change of cardinal (Layer 0); Gabriel–Ulmer duality and limits and colimits in `Pr^L_κ` (Layer 1); the tensor
product, internal Hom and self-membership of `Pr^L_κ` (Layer 2); algebras, modules and enrichment over a
commutative algebra of `Pr^L_κ` (Layer 3); the module-category embedding (Layer 4); the tower `nPr` (Layer 5);
the symmetric monoidal homotopy category and the dualizable objects of a symmetric monoidal ∞-category, and the
results of Layer 6; the homotopy bicategories of
objects of `nPr` and the ambidexterity criterion (Layers 7–8); and the comparisons of Layer 9.

Coincidences and deferrals:

- PresentableInfinityCategories, §§5.3–5.5 and 5.8, plans `Pr^L_κ`, `Pr^R_κ`, the equivalence `Cat∞(K) ≃ Pr^L_κ`, the
  presentability of `Pr^L_κ` and limits in `Pr^R_κ`, without the tensor product. These coincide with §§0.2–0.3,
  1.1–1.2, 1.4 and 2.1 above, which are stated on EnhancedDerivedSheaves' carriers; its §6.7.1 plans the complete
  Segal presentation of `Cat∞` that EnhancedDerivedSheaves §E0.9 states. It is not a supplier of this roadmap.
- AccessibleInfinityCategories, §§3.1.3–3.1.4, plans the characterization of κ-compact objects of `Cat∞` by κ-small
  simplicial sets and the compactness of finite simplicial sets in `Cat∞`, and its §8.4 defines the subcategories
  `Cat∞(𝒦)` that §2.4 above defines for its own use. This roadmap takes the first statement from
  EnhancedDerivedSheaves §E0.9, stated there on its own carriers; AccessibleInfinityCategories is not a supplier.
- EnhancedDerivedSheaves §E5:presentability.1 (*indCompactComparison*) is the case κ = ω of the first bullet of
  §1.2. Its §E5:presentability.4 owns dualizable, compactly assembled and rigid presentable stable ∞-categories;
  §6.4 above compares with it and does not restate it. The presentability of the ∞-category of dualizable
  presentable stable ∞-categories and strongly continuous functors, and the equivalence of κ-compactness there with
  dualizability in `Pr^L_{κ,st}` (Gest Theorem 4.19 (i), due to Efimov and Ramzi), are not part of this roadmap;
  RefinedTraceMethods §4.1 develops dualizable presentable stable ∞-categories in the relative setting.
  EnhancedDerivedSheaves §E5:abstract.4 (*stableMonoidal_homotopyCategory*) makes the homotopy category of a stable
  ∞-category with a tensor product exact in each variable symmetric monoidal and compatible with the triangulation;
  §6.1 above states the symmetric monoidal homotopy category of every symmetric monoidal ∞-category, without a
  triangulation, and does not use the stable case.
- RationalAnalyticPrismatization, in its Conventions and Layer 0, states or uses, for the uncountable cardinal κ that
  roadmap fixes, results that the layers above prove for every regular κ, or for every uncountable κ where a section
  says so; its §0.4 states for an arbitrary (∞, 3)-category the ambidexterity criterion that §8.2 proves for
  objects of `nPr`, n ≥ 3:

| RationalAnalyticPrismatization | Gest | Here | Relation |
| --- | --- | --- | --- |
| §0.1, `Pr^L_κ` | Definition 2.7, p. 18 | §0.2 | every regular κ; change of cardinal in §§0.4, 5.4 |
| §0.1, `C ↦ C^κ`, `Ind_κ` | proof of Theorem 2.9, p. 19 | §1.2 | every regular κ, idempotent complete at `ℵ₀`; multiplicative form in §2.2 |
| §0.1, `Pr^L_κ` κ-presentable and symmetric monoidal | Theorem 2.9, p. 19; Definition/Proposition 3.6, p. 25 | §§2.1–2.2 | the symmetric monoidal structure is Definition/Proposition 3.6 |
| §0.1, `A ↦ Mod_A(C)`, right adjoint `End(1)` | Theorem 3.11, p. 27 | §4.1 | with "a morphism of `Pr^L_κ`" made precise |
| §0.1, the tower and its embeddings | paragraph after Example 3.12, p. 27 | §§5.1–5.3 | with colimit preservation |
| §0.1, law citing Example 3.12 | Example 3.12, p. 27 | §4.2 | every regular κ |
| §0.1, Checks | Remark 2.8, p. 18 | Checks of §§0.2, 4.1, 4.2 | the same checks |
| §0.2, proof route through Lemma 6.3 | Lemma 6.3, p. 49 | §§6.2–6.3 | Lemma 6.3 is full faithfulness on dualizable objects; dualizability of module categories is §6.3 |
| §0.4, ambidexterity criterion | Proposition 4.4, p. 31 | §8.2 | for objects of `nPr`, n ≥ 3 |
| Conventions, "Gestalten" | paragraph after Theorem 7.1, p. 60 | Conventions | every regular κ |

- QuasicoherentSheavesOnPrestacks §1.2 constructs `A ↦ Mod_A` from connective commutative algebras of `D(ℤ)` to
  presentably symmetric monoidal stable ∞-categories, and its §1.5 states that dualizability is detected in limits
  of symmetric monoidal ∞-categories (HA Proposition 4.6.1.11). §4.1 above is the general embedding for every
  commutative algebra of `Pr^L_κ`, with its full faithfulness and κ-goodness, and restricts to that functor; §6.1
  defines dualizable objects, which that roadmap uses, and does not restate the detection in limits. Neither
  roadmap consumes the other.
- AnalyticStacks §0.7 builds the bicategory of kernels as a Mathlib bicategory; §7.1 above follows the same
  practice for a different object and does not use it. AnalyticStacks §§7.2–7.3 state for their κ cases of
  §§3.3–3.5, 4.1 and 7.4 (Roadmaps that state cases of these results, below).
- Not part of this roadmap: the (∞, n)-category realizing an object of `nPr` (Ste20 Theorem 1.1.2 and Corollary
  1.1.4), and limits, colimits and adjunctions in `nPr` as (∞, n+1)-categorical statements, including the
  passage to adjoints and the ambidexterity of limits and colimits along adjointable diagrams (Ste20 Theorem 1.3.3
  and Proposition 5.5.10); these need a model of (∞, n)-categories or enriched ∞-categories. For the same reason
  Aoki's Theorem C (through Ste20 Proposition 5.5.10, Aok25 Lemma 4.19) and Theorem D (through Heine's comparison of
  presentable and enriched ∞-categories, Aok25 Theorem 3.4) are not part of it, nor is the ambidexterity criterion
  in an arbitrary (∞, 3)-category. Stefanich rings, Gestalten and their maps, and the categories `nPr_A` of an
  E∞-ring, are the subject of RationalAnalyticPrismatization Layer 0; Gest Corollaries 4.6–4.7 appear here only as
  instances in Checks and Examples.
- Not stated: whether `Pr^L_{ℵ₀}` is a compact object of itself (Gest Proposition 2.11 leaves this case to an
  argument it does not give), and whether `nPr` is κ-compact in `1Pr` for n ≥ 2, on which the finitary description
  of Gest Remark 3.16 for all n rests (§5.5 states it under that hypothesis).

**Roadmaps that state cases of these results.** Neither consumes this roadmap.

- **RationalAnalyticPrismatization**, Layer 0, states for its uncountable κ the results it uses, and the sections
  above prove them for every regular κ, or for every uncountable κ where a section says so: its §0.1 (the
  ∞-category `Pr^L_κ`, Gabriel–Ulmer duality, the symmetric
  monoidal structure, `A ↦ Mod_A(C)`, the tower and the ∞-category `StRing`) is Layers 0–5, `StRing` being the
  colimit of §5.3, whose name and further theory are that roadmap's; the proof route of its §0.2 uses the full
  faithfulness of Gest Lemma 6.3 and the dualizability of module categories, which are §§6.2 and 6.3; the adjoints of
  its §0.3 are those of §7.4; its §0.4 states the ambidexterity criterion for an arbitrary (∞, 3)-category, and
  §8.2 proves it for objects of `nPr`, n ≥ 3, the case to which its proof route applies it. Its Stefanich rings,
  Gestalten and
  their n-affine, n-prim and n-proper maps rest on the colimit of §5.3, on §§6.2–6.3 for the full faithfulness of
  `CAlg(A_n) → CAlg(A_{n+1})`, and on Layers 7–8 for adjoints and ambidexterity.
- **AnalyticStacks**, §§7.2–7.3, states for its fixed κ the cases it uses, and the sections above prove them:
  `Pr_(D,S)`, which is `Mod_{D(S)}(Pr^L_κ)`, and `CAlg(Pr_(D,S))` are §§3.4 and 3.3; `1Aff_V` through
  `A ↦ Mod_A(V)` is §4.1; the `Pr^L`-enrichment by internal Homs and "adjoint in `Pr_X`" are §§3.5 and 7.4.

## Exact supplier contracts

### From Mathlib

- `SSet.Quasicategory`: ∞-categories, as in EnhancedDerivedSheaves.
- `CategoryTheory.Bicategory`, `CategoryTheory.Pseudofunctor`, `CategoryTheory.Bicategory.Adjunction` (with
  `CategoryTheory.Bicategory.Adjunction.comp`) and `CategoryTheory.Pseudofunctor.mapAdjunction`: the carriers of
  Layers 7–8, in Mathlib's diagrammatic composition order (Conventions).
- `SSet.QCat.bicategory`: the homotopy bicategory of quasicategories, compared with `h₂^κ(1Pr)` in §7.4.
- `SSet.hoFunctor`, monoidal for the cartesian products, so that `h(C × C) ≃ hC × hC`, and
  `CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory` and `CategoryTheory.Functor.Braided`: the
  symmetric monoidal homotopy category of §6.1 and the functors induced on it.
- `CategoryTheory.ExactPairing`: exact pairings in a monoidal category, the duality data of §6.1 read in the
  homotopy category.
- `Cardinal.IsRegular` and `Cardinal.univ`: regular cardinals and the cardinal of a universe (§9.2).

### From Tau Ceti

- `SSet.spaces` and `SSet.catInfty`: the ∞-categories `Ani` and `Cat∞`.
- `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`,
  `SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`: local smallness, κ-filtered simplicial sets
  and colimits, as used by EnhancedDerivedSheaves §E0.8.
- `SSet.SymmetricMonoidal`, `SSet.CoCartesianTransport`, `SSet.SymmetricMonoidalFunctor` and `SSet.InfinityOperad`:
  symmetric monoidal ∞-categories, coCartesian transports, symmetric monoidal functors and ∞-operads (§6.1).
- `SSet.CoCartesianTransport.piFunctor`, `SSet.IsSegal.isCategoricalEquivalence_piFunctor` and
  `SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory`: the Segal map of a choice of transports, a
  categorical equivalence under the Segal condition, and the equivalence of homotopy categories it induces (§6.1).
- `TauCeti.Biequivalence`: biequivalences of bicategories (§7.1).

### From TauCetiRoadmap.EnhancedDerivedSheaves

- §E0.4 (*IsFinal*, *isFinal_iff_colimit*; stability), §E0.5 (`Cat∞`, `Spaces`), §E0.8 (*HasKappaFilteredColimits*,
  *IsKappaCompact*, *IsKappaAccessible*, *IsAccessibleFunctor*, *IsPresentable*), §E3.1 (Kan extensions), §E3.2
  (*representable_iff_preservesLimits*, *adjointFunctorTheorem*, *IsLocalObject*, *accessibleLocalization*):
  presentable ∞-categories and their basic theory, with the accessible localization at a small set of morphisms.
- §E5:abstract.1–.2 (symmetric monoidal ∞-categories, *operadicAlgebras*, *commutativeAlgebras*, *algebraForget*,
  *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*), §E5:abstract.4 (*idemCompletion*),
  §E5:abstract.5 (*barrBeckLurie*).
- §E5:presentability.1 (*compactObjects*, *indCompactComparison*), §E5:presentability.2 (*PrL*, *PrR*,
  `PrL ≃ PrRᵒᵖ`, *presentableLeftFunctors*, *presentable_limit*, *presentable_limit_right*, *spectra*,
  *presentableTensor*, *presentableTensorUniversal*, *categoricalModuleBaseChange*), §E5:presentability.3
  (*rightAdjoint_preservesKappaFiltered_iff*), §E5:presentability.4 (*IsDualizablePresentable*),
  §E5:presentability.6 (*kappaFiltered_limit_interchange_spectra*).
- §E0.9 (*catInfty_kappaCompact*, *catInfty_compactlyGenerated*, *catInfty_completeSegal*): for every regular κ, an
  ∞-category categorically equivalent to a κ-small simplicial set is a κ-compact object of `Cat∞`, so finite
  simplicial sets such as `Δ[n]`, `Λ²₀` and `Δ[1] × Δ[1]` are compact, and `Cat∞` is compactly generated by `Δ[1]`
  (HTT Proposition 5.4.1.2, printed p. 419, for uncountable κ); and the functor `C ↦ ([n] ↦ Map(Δ[n], C))` from
  `Cat∞` to `Fun(N(Δ)^op, Ani)` is fully faithful, preserves filtered colimits, and has as essential image the
  complete Segal anima, the presheaves local for the spine inclusions and the completeness map (HA Proposition
  A.7.10 and Remark A.7.11, p. 1440). Used in §§1.1, 2.1, 2.2 and 2.4.
- §E5:presentability.7 (*presentableInternalHom*): for presentable C and D, `Fun^L(C, D)` is presentable and is
  the internal Hom of *PrL*, `Fun^L(E ⊗ C, D) ≃ Fun^L(E, Fun^L(C, D))` naturally (HTT Proposition 5.5.3.8, printed
  p. 468; HA Remark 4.8.1.18 and the proof of Proposition 4.8.1.17, p. 714; Remark 4.8.1.24, p. 715). Used in §2.3.
- §E5:presentability.8 (*spectraIdempotent*, *spectraModules_equiv_stable*): `C ⊗ Sp` is the stabilization of a
  presentable C, `Sp` is an idempotent commutative algebra of *PrL*, and the forgetful functor from `Sp`-modules in
  *PrL* to *PrL* is fully faithful with essential image the stable presentable ∞-categories (HA Proposition 4.8.2.18,
  p. 722; Example 4.8.1.23, p. 715). Used in §6.4.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.11: the ∞-category `Cat∞` with small colimits, generated by `Δ[0]` and `Δ[1]`; space-valued presheaves and
  `Ind_κ` with its universal property and the compact-representable comparison; monoidal Ind by Day convolution;
  relative adjunctions over a simplicial base, so that the right adjoint of a symmetric monoidal or linear functor
  is lax symmetric monoidal or lax linear; nested universes.

## References

- **Gest:** P. Scholze, [*Geometry and higher category theory*](https://people.mpim-bonn.mpg.de/scholze/Gestalten.pdf),
  lecture notes on joint work with G. Stefanich, author copy, February 2026.
- **Aok25:** K. Aoki, [*Higher presentable categories and limits*](https://arxiv.org/abs/2510.13503),
  arXiv:2510.13503v1, 2025.
- **Ste20:** G. Stefanich, [*Presentable (∞, n)-categories*](https://arxiv.org/abs/2011.03035), arXiv:2011.03035v1,
  2020.
- **Ara26:** K. Arakawa, [*On the equivalence of two approaches to multiplicative homotopy
  theories*](https://arxiv.org/abs/2603.23018), arXiv:2603.23018v2, 2026.
- **HA:** J. Lurie, [*Higher Algebra*](https://www.math.ias.edu/~lurie/papers/HA.pdf), author version of
  18 September 2017.
- **HTT:** J. Lurie, [*Higher Topos Theory*](https://www.math.ias.edu/~lurie/papers/HTT.pdf), author version of
  9 April 2017; Annals of Mathematics Studies 170, Princeton University Press, 2009.
