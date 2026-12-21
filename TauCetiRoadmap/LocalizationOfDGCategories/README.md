# Roadmap: localization of DG algebras and DG categories

**Summary.** Inverting elements is as basic in homological algebra as in commutative algebra, but
for a differential graded algebra `A` the naive recipe fails twice: the elements one wants to
invert are cohomology classes rather than elements of `A`, and the ring of fractions of a
noncommutative ring exists only under an Ore condition. This roadmap builds the homotopy-invariant
answer and its categorical relatives. Its objects are the derived localization `L_S A` of a DG
algebra at a set `S` of homogeneous cohomology classes, in the sense of Braun, Chuang and Lazarev;
the localization of a DG category at a set of morphisms, in the sense of Toën; and the
localization `C_S` of a DG category at a multiplicative set of homogeneous elements of the graded
centre of its triangulated hull, of any degree, including bigraded categories and elements of
nonzero degree.
Around these it builds the graded Ore localization, the homotopy theory of DG algebras and DG
categories that the universal properties need, the localization of DG modules, and the
two-sided bar constructions with which localization is compared to derived tensor products.

The first headline theorem is that of Braun, Chuang and Lazarev. For every DG algebra `A` over a
commutative ring `k` and every set `S` of homogeneous cohomology classes, there is a map
`A → L_S A`, unique in the homotopy category of DG algebras under `A`, which is initial among maps
`A → B` sending every class of `S` to a unit of the cohomology algebra `H(B)`. It is computed by
the derived free product `A ∗^L_{k⟨S⟩} k⟨S, S⁻¹⟩`, it is a homological epimorphism, and
restriction identifies the derived category of `L_S A` with the full subcategory of `D(A)` of
`S`-local modules, those on whose cohomology every `s ∈ S` acts bijectively. Localization of
modules is smashing: it is `M ↦ M ⊗^L_A L_S A`, its kernel is the localizing subcategory generated
by the cones of the `s ∈ S`, and `D(L_S A)` is the Verdier quotient of `D(A)` by that kernel. If
`S` is an Ore set in `H(A)`, for instance a set of graded-central classes, then
`H(L_S A) ≅ S⁻¹ H(A)`; for a non-Ore set the cohomology of `L_S A` is in general not a ring of
fractions.

The second is the fraction theorem for central denominators (Benson, Iyengar and Krause, with
Drinfeld's Verdier comparison). Let `C` be a small DG category and `S` a multiplicative set of
homogeneous elements of the graded centre of the homotopy category `H⁰(pretr C)` of its
pretriangulated envelope, that is, natural transformations `s : 𝟭 ⟶ ⟦n⟧` of that triangulated
category; on the objects of `C` they restrict to families `s_X ∈ H^n End(X)` commuting with all
morphisms of `H*(C)` up to the Koszul sign. Let `C_S` be the DG category with the objects of `C`
obtained by killing the cones of all `s_X` for `X` in `C`.
Then `H* Hom_{C_S}(X, Y) ≅ S⁻¹ H* Hom_C(X, Y)`, the action of `s` through the source and through
the target giving the same fractions, and the derived extension of a module along `C → C_S`
takes fractions on cohomology: `H*(M ⊗^L_C C_S)(X) ≅ S⁻¹ H*M(X)`. For `S` of bidegree zero,
`C_S` is Toën's localization of `C` at the morphisms `s_X`; elements of nonzero degree, in the
cohomological or an internal grading, are inverted through the shift closure. An odd-degree
central element squares to zero when `2` is invertible, so inverting it kills the category.

The third is the comparison of Toën's localization with Drinfeld's quotient. For a set `S` of
closed degree-zero morphisms of `C`, the localization `L_S C` is quasi-equivalent to the full DG
subcategory, on the objects of `C`, of the Drinfeld quotient of the pretriangulated envelope by
the cones of `S`; the homotopy category of its pretriangulated envelope is the Verdier quotient by
those cones, and its derived category is that of the `S`-local `C`-modules.

The fourth is formality and rigidity for a chosen grading (Schnürer and Canonaco–Stellari for
formality; Genovese, Lowen and Van den Bergh for rigidity in the ungraded case, which the shear
regrading by the δ-degree extends). Let `C` be a DG category on which an
abelian group `Γ` acts, with a weight: a homomorphism `w : Γ → ℤ` and integers `ω(X)` on the
objects with `ω(X⟨γ⟩) = ω(X) + w(γ)`, defining the degree `δ = n + ω(Y) − ω(X)` of a morphism
`X → Y` of cohomological degree `n`. For a bigraded category with homological degree `h`, quantum
degree `q` and `ω` the quantum shift of the objects, this is the diagonal grading `δ = h + q`. If
the Hom cohomology of `C` is concentrated in δ-degree `0`, then over every commutative ring `C` is
formal: truncation gives a zigzag of quasi-equivalences between `C` and its cohomology category.
Under the same hypothesis, the transformation complexes, computed as product-totalized derived
ends, between functors out of `C` into Homs without negative δ-cohomology have no negative
δ-cohomology and have the natural transformations of cohomology functors in δ-degree `0`; so such
functors and transformations are determined by their cohomology. Transformation complexes, formed
over the derived enveloping category `C ⊗^L Cᵒᵖ`, are invariant under Morita equivalence, so they are
computed on generators.

[DGAInfinity](../DGAInfinity/README.md) supplies the DG algebras, categories and modules, derived
module categories and derived tensor products, pretriangulated envelopes, perfect modules,
derived Morita theory and Drinfeld quotients that every layer uses. Mathlib's Ore localization,
its localization of categories at a class of morphisms and its Verdier localization `trW`, with
Tau Ceti's Verdier-localization lemmas, carry the algebraic and triangulated sides.
DGAndStableInfinityCategories owns the projective model structure on complexes of `k`-modules,
Tabuada's model structure on DG categories with `Hqe` as its homotopy category, and Toën's
description of morphisms in `Hqe` (its §§1.1, 1.3 and 5.1), which Layer 1 cites.
ModelCategoryTheory Part ModelCategories supplies the transfer theorem, Quillen adjunctions
between under-categories, left properness and homotopy pushouts behind the model structure on DG
algebras and the derived under-categories of Layer 1. The InfinityCategoryTheory family (Parts AdjunctionsAndLocalizations and StableInfinityCategories)
holds the ∞-categorical localizations and Verdier quotients, which this
roadmap does not use and with which it is not compared.

Layer 0 is graded Ore localization and graded centres. Layer 1 is the homotopy theory of DG
algebras and DG categories: model structures, `Ho(dgAlg)`, `Hqe`, derived under-categories and
quasi-functors. Layer 2 constructs the derived localization of DG algebras and computes its
cohomology. Layer 3 localizes DG modules. Layer 4 localizes DG categories at sets of morphisms and
compares with Drinfeld and Verdier quotients. Layer 5 is localization at central Hom-cohomology
denominators, bigraded and in nonzero degree, with fractions on Hom cohomology and on modules.
Layer 6 is two-sided bar constructions, derived coends and base change along localizations, then
derived ends and transformation complexes, their Morita invariance, and the formality and rigidity
of categories whose Hom cohomology sits in a single degree of a chosen grading. The worked examples
close the specification.

## Conventions

1. **Ground ring and DG objects.** `k` is a commutative ring. DG algebras, DG categories, DG
   modules and bimodules, their signs, Hom complexes and composition order are those of
   DGAInfinity, Conventions 3–7 and Layer 1: Tau Ceti's `TauCeti.IsDGAlgebra`,
   `TauCeti.DGCategory`, `TauCeti.IsDGRightModule`. Gradings are cohomological, by `ℤ`, with
   differentials of degree `+1`. Right modules are primary (DGAInfinity Convention 4); a left
   `A`-module is a right `Aᵒᵖ`-module, with Tau Ceti's graded opposite.
2. **Translating the sources.** Braun–Chuang–Lazarev (BCL) work with chain complexes and left
   modules. A homological degree `n` is the cohomological degree `−n`; their `Σ` is our shift
   `⟦1⟧` up to that regrading; their left modules are our right modules over the graded opposite.
   Every statement below is in our conventions, and the translation of each cited statement is
   part of its target. Since `(L_S A)ᵒᵖ ≃ L_S(Aᵒᵖ)` (§2.1), the side on which a cited result is
   stated never restricts the result.
3. **Ore sets and fractions.** An Ore set is Mathlib's `OreLocalization.OreSet`: a submonoid `S`
   of a monoid `R` with `u r = v s` solvable for every `r ∈ R`, `s ∈ S` (some `u ∈ S`, `v ∈ R`)
   and with `r₁ s = r₂ s` implying `s' r₁ = s' r₂` for some `s' ∈ S`. Its ring of fractions is
   Mathlib's `OreLocalization S R`, whose element `r /ₒ s` stands for `s⁻¹ r`. BCL's right Ore
   sets (BCL, Definition 5.12) are Mathlib's Ore sets in `Rᵐᵒᵖ`. "Ore set" without qualification
   means Mathlib's.
4. **Homogeneous classes.** The elements inverted are homogeneous cohomology classes, never
   cocycles. A choice of representing cocycles enters only constructions (§2.1) and the results
   never depend on it.
5. **Graded centres.** For a graded `k`-linear category `G` (for instance the cohomology category
   `H*(C)` of a DG category, with `G^n(X, Y) = H^n Hom_C(X, Y)`), a homogeneous central element of
   degree `n` is a family `s = (s_X ∈ G^n(X, X))` with `s_Y ∘ f = (−1)^{n|f|} f ∘ s_X` for every
   homogeneous `f : X → Y`, in Keller's composition order; they form the graded centre `Z*(G)`,
   which is graded commutative. For a triangulated category `T`, an element of degree `n` of the
   graded centre `Z*(T)` is a natural transformation `s : 𝟭 ⟶ ⟦n⟧` with
   `s_{X⟦1⟧} = (−1)^n (s_X)⟦1⟧` (Benson–Iyengar–Krause, Section 4). In degree zero, without the
   sign condition, this is Mathlib's `CategoryTheory.CatCenter`. Signs are `Int.negOnePow`.
6. **Multiplicative sets of central elements.** A denominator set is a submonoid `S` of the
   multiplicative monoid of `Z*(G)` (or of `Z*(T)`, or of `H(A)` in Layers 2–3) consisting of
   homogeneous elements. `S⁻¹ M` for a graded module `M` over `G` (a family of graded modules
   with a compatible action) is computed objectwise with Mathlib's Ore localization of modules,
   `OreLocalization S M`, after §0.2 shows that `S` is Ore.
7. **Bigraded categories.** For an abelian group `Γ`, a `Γ`-graded DG category is a DG category
   `C` with a strict action of `Γ` by DG automorphisms `X ↦ X⟨γ⟩` (`⟨0⟩ = id`,
   `⟨γ⟩⟨δ⟩ = ⟨γ + δ⟩`). A `Γ`-equivariant DG functor commutes with the actions,
   `U(f⟨γ⟩) = U(f)⟨γ⟩`. A `Γ`-graded bimodule over `Γ`-graded DG categories is a bimodule `M`
   with isomorphisms `M(a⟨γ⟩, b⟨γ⟩) ≅ M(a, b)` compatible with the actions of both categories,
   the identity for `γ = 0` and composing along addition in `Γ`; its morphisms commute with these
   isomorphisms, and its derived category is formed as in §1.4. A `Γ`-equivariant quasi-functor,
   or graded functor `F` into `D`, is one whose bimodule (`D(−, F−)` for a functor) carries this
   structure, which for a functor amounts to natural isomorphisms `F(a⟨γ⟩) ≅ F(a)⟨γ⟩`, the
   identity for `γ = 0` and composing along addition; isomorphisms of such quasi-functors are those
   of that derived category, and of such functors the natural isomorphisms compatible with these
   structures. The bigraded cohomology of `C` is `H^{n,γ}(X, Y) = H^n Hom_C(X, Y⟨γ⟩)`, with
   composition through the action. Koszul signs use the cohomological degree `n` only; a source
   whose signs use a total degree is translated once, through a named regrading. A central
   element of bidegree `(n, γ)` is a family `s_X ∈ H^{n,γ}(X, X)` with `s_{X⟨δ⟩} = s_X⟨δ⟩` and
   `s_Y ∘ f = (−1)^{n|f|} f⟨γ⟩ ∘ s_X` for `f` of cohomological degree `|f|`. A **weight** is a
   homomorphism `w : Γ → ℤ` together with integers `ω(X)` on the objects with
   `ω(X⟨γ⟩) = ω(X) + w(γ)`; such `ω` exist exactly when `w` vanishes on the stabilizer of every
   object, and are then fixed by arbitrary values on one object of each orbit. The **δ-degree** of
   a morphism `X → Z` of cohomological degree `n` is `n + ω(Z) − ω(X)`, which is `n + w(γ)` in
   `Hom(X, Y⟨γ⟩)` when `ω(Y) = ω(X)`. It is used only in §§6.7–6.8, only to state vanishing and
   truncation, and never in signs.
8. **Homotopical flatness.** A complex `P` of `k`-modules is homotopically flat when `P ⊗_k E` is
   acyclic for every acyclic `E`; a DG category is homotopically flat when all its Hom complexes
   are (Drinfeld, 3.3). Over a field every complex is homotopically flat. Statements that compute
   Hom complexes by explicit tensor formulas carry this hypothesis or pass to a homotopically flat
   replacement (§1.3); statements about derived categories of modules do not need it. Derived
   categories of bimodules over the strict `Cᵒᵖ ⊗ C` are not invariant under quasi-equivalence
   without it (§6.6, Checks), so quasi-functors (§1.4) are formed over `C ⊗^L Dᵒᵖ` and derived
   ends (§6.5) over `C ⊗^L Cᵒᵖ`, that is, after a homotopically flat replacement.
9. **Homotopy categories of DG algebras and DG categories.** `Ho(dgAlg)` is the localization of
   the category of unital DG `k`-algebras at the quasi-isomorphisms, and `Hqe` that of the
   category of small DG categories and DG functors at the quasi-equivalences
   (`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`), both as Mathlib localizations
   (`CategoryTheory.Functor.IsLocalization`). The model structures of Layer 1 exhibit them with
   small Hom sets.
10. **Derived tensor products and coends.** For a right `C`-module `M` and a left `C`-module `N`,
    `M ⊗^L_C N` is DGAInfinity's derived tensor product (§5.1 there), the derived coend
    `∫^X M(X) ⊗ N(X)`. `M_S` denotes `M ⊗^L_C C_S` (or `M ⊗^L_A L_S A`).
11. **Size.** DG algebras and DG categories are small in a fixed universe, with DGAInfinity's
    universe policy (Convention 3 there); categories of modules are large. Verdier quotients are
    Mathlib localizations at `ObjectProperty.trW`, and are formed for essentially small
    triangulated categories or with the locally small hypotheses Mathlib's localization requires.
12. **Names.** Library declarations are written with their full names. The headline statements in
    [Suggested.lean](Suggested.lean) are in the namespace `TauCetiRoadmap.LocalizationOfDGCategories`.

## Layer 0: graded Ore localization and graded centres

Stenström, Chapter II, and Năstăsescu–Van Oystaeyen, Chapter 8, supply Ore localization and its
graded form; BCL, Section 5.2, supplies the graded right Ore condition used for DG algebras;
Benson–Iyengar–Krause, Section 4, supplies central actions on triangulated categories.

### 0.1 Graded Ore localization

Let `A` be a `ℤ`-graded ring (Mathlib `GradedRing 𝒜`, or a `GradedAlgebra` over `k`) and `S` an
Ore set of homogeneous elements. Define the grading of `OreLocalization S A` in which `s⁻¹ a`, for
homogeneous `a` of degree `m` and `s` of degree `p`, has degree `m − p`, and prove that it is a
ring grading. Prove the universal property among graded ring maps: a degree-preserving ring map
`A → B` sending `S` to units factors uniquely through `S⁻¹ A`, and the factorization preserves
degrees. Do the same for graded left modules, with `OreLocalization S M` graded in the same way,
and for a `ℤ × Γ`-grading (Convention 7). Prove that `S⁻¹ A` is flat as a right `A`-module, being
the filtered colimit of the free right modules `s⁻¹ A`, and that `S⁻¹ A ⊗_A M ≅ S⁻¹ M` for graded
left modules `M`, with Mathlib's `OreLocalization S M` on the right. Prove the mirror statements
for a right Ore set (Mathlib's Ore set in `Aᵐᵒᵖ`): the ring of fractions `A S⁻¹` is flat as a left
`A`-module and `M ⊗_A A S⁻¹ ≅ M S⁻¹` for right modules `M`. When `S` is both left and right Ore,
the two rings of fractions are canonically isomorphic.
In [Suggested.lean](Suggested.lean) the degree-`n` part is
`TauCetiRoadmap.LocalizationOfDGCategories.oreLocalizationGrading`, the additive subgroup generated
by the fractions of degree `n`, and
`TauCetiRoadmap.LocalizationOfDGCategories.isInternal_oreLocalizationGrading` states that, for a
`GradedRing` and an Ore set of homogeneous elements, these parts form an internal direct sum and a
graded monoid.
*Needs:* Mathlib `OreLocalization.OreSet`, `OreLocalization`, `OreLocalization.oreDiv`,
`GradedRing`, `GradedAlgebra`, `Module.Flat`.

- For `A` commutative, the degree-zero part of `S⁻¹ A` is Mathlib's `HomogeneousLocalization 𝒜 S`,
  and for `S` of degree zero each graded piece of `S⁻¹ A` is the localization of the corresponding
  piece of `A`, extending Tau Ceti's `GradedRingHom.exists_mem_mul_eq_of_isLocalization`.

**Checks.**
- For `A = k[t]` with `|t| = 2` and `S = {tⁿ}`, `S⁻¹ A = k[t, t⁻¹]` has `k·tʲ` in degree `2j` for
  every `j ∈ ℤ` and degree-zero part `k`; a grading by `deg a` alone, ignoring `deg s`, would put
  `t⁻¹` in degree zero.
- For `k ≠ 0`, `B = k⟨s, t⟩/(st − 1)` in degree zero and `S = {sⁿ}`, `S` is not a right Ore set: `s(1 − ts)
  = 0` while `(1 − ts)sᵐ ≠ 0` for all `m` (BCL, Example 5.18). A definition of Ore set dropping
  the cancellation condition would accept it, and the flatness statement above would fail: for
  `B' = B ∗_k k⟨y⟩ = k⟨s, t, y⟩/(st − 1)` and the same `S`, which again satisfies the Ore
  condition but not cancellation, the ring `B'[S⁻¹] ≅ k⟨s, s⁻¹, y⟩` obtained by inverting `s` is
  flat as neither a left nor a right `B'`-module (BCL, Example 5.18).

### 0.2 Graded-central denominators

A homogeneous element `s` of degree `n` is graded central when `s a = (−1)^{nm} a s` for every
homogeneous `a` of degree `m`. Prove that a submonoid of homogeneous graded-central elements is a
left and a right Ore set, that the two rings of fractions coincide, and that `S⁻¹ M ≅ M S⁻¹` for
every graded bimodule on which `S` acts graded-centrally. Prove that for `A` graded commutative
and `S` of even degree, `S⁻¹ A` is graded commutative. Prove that a graded-central element of odd
degree squares to zero when `2` is invertible in `A`, so that inverting it gives the zero ring.
In [Suggested.lean](Suggested.lean) graded centrality is
`TauCetiRoadmap.LocalizationOfDGCategories.IsGradedCentral`, and
`TauCetiRoadmap.LocalizationOfDGCategories.nonempty_oreSet_of_isGradedCentral` states, for a
`GradedRing`, that a submonoid of graded-central elements is an Ore set in Mathlib's sense.
*Needs:* §0.1.

**Checks.**
- For `A = Λ(t)` with `|t| = 1` over `ℚ`, `t` is graded central, `{1, t, t², …}` contains `0`, and
  `S⁻¹ A = 0`. For the polynomial ring `ℚ[t]` with `|t| = 1`, `t` commutes with everything but is
  not graded central (that would need `t·t = −t·t`), and `S⁻¹ A = ℚ[t, t⁻¹] ≠ 0`: the vanishing
  theorem uses the signed condition, not plain centrality.
- For `A = k[x, y]` in degree zero and `S = {xⁿ}`, the left and right rings of fractions are both
  `k[x, x⁻¹, y]`.

### 0.3 Graded centres of categories

Define the graded centre `Z*(G)` of a graded `k`-linear category (Convention 5) as a graded
commutative `k`-algebra, its action on every graded Hom module `G(X, Y)` through the source and
through the target, and prove that the two actions agree up to the sign `(−1)^{n|f|}`. Define
`Z*(T)` for a triangulated category, prove that its degree-zero part is a subring of Mathlib's
`CatCenter T` (the elements commuting with the shift), and that `Z*(T)` acts on the graded Hom
modules `Hom^*_T(X, Y) = ⨁_n Hom_T(X, Y⟦n⟧)` compatibly with composition. For a DG category `C`,
construct its graded cohomology category `H*(C)`: the objects of `C`, the `k`-module
`H^n Hom_C(X, Y)` in degree `n`, and the composition induced by that of `C`, well defined on
classes by the Leibniz rule, whose degree-zero part is `H⁰(C)` (`TauCeti.DGHomotopyCategory`). For
`C` and the homotopy category `H⁰(pretr C)` of its pretriangulated envelope (DGAInfinity §5.4),
construct the restriction from `Z*(H⁰(pretr C))` to `Z*(H*(C))`. Layer 5 takes its denominators
in `Z*(H⁰(pretr C))`, where they act on every object of the hull, not only on those of `C`. Give the `Γ`-graded versions of
Convention 7.
*Needs:* §0.2; Mathlib `CategoryTheory.CatCenter`; DGAInfinity §§1.2, 5.4; Tau Ceti
`TauCeti.DGHomotopyCategory`.

**Checks.**
- For `C` the one-object DG category of a graded commutative algebra `A` with zero differential,
  `Z*(H*(C))` contains `A` acting by multiplication; for `A = k[x, y]/(xy)` with `|x| = |y| = 0`,
  `x` acts centrally on `Hom(A, A)` and its source and target actions agree.

### 0.4 Localization of graded Hom modules

For a graded category `G`, a denominator set `S ⊆ Z*(G)` and objects `X`, `Y`, define
`S⁻¹ G(X, Y)` and the composition `S⁻¹ G(Y, Z) ⊗ S⁻¹ G(X, Y) → S⁻¹ G(X, Z)`, and prove that this
is a graded category `S⁻¹ G` with the same objects, with a functor `G → S⁻¹ G` universal among
graded functors inverting every `s_X`. The degree-zero part of `S⁻¹ G` is Balmer's category
`S⁻¹ K` (Balmer, Construction 3.5).
*Needs:* §§0.2–0.3.

### Examples

For `A = k[t]` with `t` of bidegree `(−2, 2)` in `ℤ × ℤ`, `S⁻¹ A = k[t, t⁻¹]` has `k·tʲ` in bidegree
`(−2j, 2j)`, and its bidegree-`(0, 0)` part is `k`.

### Dependencies

Mathlib Ore localization, graded rings, `HomogeneousLocalization`, `CatCenter`; Tau Ceti
`GradedRingHom.exists_mem_mul_eq_of_isLocalization`; DGAInfinity §5.4.

## Layer 1: homotopy theory of DG algebras and DG categories

Schwede–Shipley, Theorem 4.1(3), supplies the transfer of the projective model structure to DG
algebras; BCL, Section 2, the derived under-categories and derived free products. The projective
model structure on complexes (Hovey, Theorem 2.3.11, as cited in BCL, Section 2), Tabuada's model
structure on DG categories with its basic properties (Toën, Section 2), and Toën's description of
`Hqe` by quasi-representable bimodules (Toën, Section 4) are owned by DGAndStableInfinityCategories
(§§1.1, 1.3 and 5.1 there); §§1.1, 1.3 and 1.4 here cite them.

### 1.1 The projective model structure on complexes of `k`-modules

The projective model structure on `CochainComplex (ModuleCat k) ℤ`: weak equivalences the
quasi-isomorphisms, fibrations the degreewise surjections, cofibrantly generated by the inclusions
of the spheres into the disks, and combinatorial; cofibrant complexes are degreewise projective and
homotopically flat (Hovey, Theorem 2.3.11 and Section 2.3). This roadmap uses it as a scoped
instance of Mathlib's `HomotopicalAlgebra.ModelCategory`, chosen from the existence statement
there.

Owned by DGAndStableInfinityCategories §1.1, with the homotopical flatness of cofibrant complexes
in its §1.2.

*Needs:* DGAndStableInfinityCategories §1.1; DGAndStableInfinityCategories §1.2; Mathlib
`HomotopicalAlgebra.ModelCategory`.

### 1.2 The model category of DG algebras

Bundle unital DG `k`-algebras and their maps (`TauCeti.IsDGAlgebra`, `TauCeti.DGAlgHom`) as a
category `DGAlg k`, construct its limits and colimits, in particular free DG algebras `k⟨S⟩` on a
graded set of cocycles, free products `B ∗_A C` (pushouts), and the algebras `k⟨S, S⁻¹⟩`. Transfer
the projective model structure along the free–forgetful adjunction (ModelCategoryTheory Part
ModelCategories §§5.1–5.2; Schwede–Shipley, Theorem 4.1(3)): weak equivalences quasi-isomorphisms
(maps whose `TauCeti.DGAlgHom.cohomologyMap` is bijective), fibrations surjections. Prove that
cofibrant DG algebras are homotopically flat over `k` (BCL, Definition 2.12 and the sentence after
it), that `Ho(dgAlg)` of Convention 9 is the homotopy category of this model structure, and that
`H` descends to a functor from `Ho(dgAlg)` to graded algebras.

Define the derived under-category `A ↓^L dgAlg` as the homotopy category of the under-category of
a cofibrant replacement of `A` (Mathlib's `HomotopicalAlgebra.ModelCategory.under`), prove its
independence of the replacement and that a quasi-isomorphism `A → A'` induces an equivalence
(BCL, Section 2, Definition 2.1; ModelCategoryTheory Part ModelCategories §§2.1–2.2 and 3.3).
Define the derived free product `B ∗^L_A C` and prove that it is the homotopy pushout
(ModelCategoryTheory Part ModelCategories §3.2). Define left proper DG algebras (BCL, Definition
2.5) and prove that every DG algebra homotopically flat over `k` is left proper (BCL, Theorem
2.14), so that for such `A` the under-category `A ↓ dgAlg` itself has homotopy category
`A ↓^L dgAlg` (BCL, Proposition 2.6).
*Needs:* §1.1; ModelCategoryTheory Part ModelCategories §§2.1–2.2, 3.2–3.3, 5.1–5.2; Mathlib
`HomotopicalAlgebra.ModelCategory.under`; Tau Ceti `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgHom`,
`TauCeti.DGAlgHom.cohomologyMap`.

**Checks.**
- For `k = ℤ`, `ℤ/2 ∗_ℤ ℤ/2 = ℤ/2`, while `ℤ/2 ∗^L_ℤ ℤ/2` has nonzero cohomology in degree `−1`
  (the class of `Tor₁(ℤ/2, ℤ/2)`), so the strict free product of non-flat algebras is not the
  homotopy pushout.

### 1.3 The model category of DG categories

Tabuada's model structure on the category `DGCat k` of small DG categories and DG functors: weak
equivalences the quasi-equivalences, fibrations the DG functors that are degreewise surjective on
Hom complexes and lift isomorphisms of `H⁰` (Toën, Definition 2.1(4)). Every object is fibrant,
there is a cofibrant replacement which is the identity on objects, and cofibrant DG categories have
cofibrant, hence homotopically flat, Hom complexes (Toën, Proposition 2.3). Its homotopy category is
`Hqe` of Convention 9.

Owned by DGAndStableInfinityCategories §1.3, with `Hqe` as its homotopy category in its §5.1.

On top of it, deduce that `Hqe` has small Hom sets and that every DG category has a homotopically
flat replacement with the same objects (Drinfeld, Lemma 13.5, and 3.5), and construct the derived
tensor product `C ⊗^L D = Q(C) ⊗ D`, for `Q(C) → C` the cofibrant replacement which is the
identity on objects, with Tau Ceti's tensor product of DG categories
(`TauCeti.tensorEnrichedCategory`).
*Needs:* DGAndStableInfinityCategories §1.3; DGAndStableInfinityCategories §5.1; §1.1; Tau Ceti
`TauCeti.DGCategory`, `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`,
`TauCeti.tensorEnrichedCategory`; DGAInfinity §1.2.

### 1.4 Quasi-functors and morphisms in `Hqe`

Toën's description of `Hqe`: for small DG categories `C` and `D`, morphisms `C → D` in `Hqe`
correspond bijectively to isomorphism classes of right quasi-representable objects of the derived
category of `C ⊗^L Dᵒᵖ`-modules (Toën, Definition 4.1 and Corollary 4.8; Drinfeld, 14.16.1). This
is `π₀` of Toën's description of the mapping spaces `Map_{Hqe_∞}(C, D)`.

Owned by DGAndStableInfinityCategories §5.1.

Deduce that morphisms from the unit DG category to `C` correspond to isomorphism classes of
objects of `H⁰(C)` (Toën, Corollary 4.9). Define the category of quasi-functors `T(C, D)` as the
full subcategory of right quasi-representable bimodules in DGAInfinity's derived category of
bimodules, with composition by derived tensor product, and prove that a morphism in `Hqe` induces
a functor `H⁰(C) → H⁰(D)` well defined up to isomorphism, and a triangulated functor
`D(D) → D(C)` of restriction with a left adjoint.
*Needs:* DGAndStableInfinityCategories §5.1; §1.3; DGAInfinity §§1.3, 5.1, 6.3.

### Examples

For the one-object DG category of a DG algebra `A`, `Hqe(k, A)` is the set of isomorphism classes
of `H⁰(A)`-objects, a single point; morphisms of DG algebras `A → B` give morphisms in `Hqe`, but
two DG algebra maps conjugate by a unit of `H⁰(B)` give the same morphism in `Hqe`, so `Hqe` of
one-object categories is not `Ho(dgAlg)`.

### Dependencies

Mathlib model categories and localization; DGAndStableInfinityCategories §§1.1–1.3 and 5.1;
ModelCategoryTheory Part ModelCategories §§2.1–2.2, 3.2–3.3 and 5.1–5.2; DGAInfinity Layers 1, 5
and 6; Tau Ceti as named in the sections.

## Layer 2: derived localization of DG algebras

BCL, Sections 3–6, supplies every statement of this layer; Dwyer, *Noncommutative localization in
homotopy theory*, the ungraded precursor.

### 2.1 Definition, existence and invariance

Let `S ⊆ H(A)` be a set of homogeneous classes. A DG algebra `f : A → B` under `A` is
`S`-inverting when every `f_*(s)` is a unit of `H(B)` (BCL, Definition 3.1). Define the derived
localization `L_S A` as the initial `S`-inverting object of `A ↓^L dgAlg` (BCL, Definition 3.3),
and prove that it exists and is computed by the derived free product
`L_S A ≃ A ∗^L_{k⟨S⟩} k⟨S, S⁻¹⟩` for any choice of representing cocycles (BCL, Lemma 3.9 and
Theorem 3.10), independently of the choice. Prove that a quasi-isomorphism `A → A'` induces a
quasi-isomorphism `L_S A → L_S A'` (BCL, Proposition 3.5), that `L_S` commutes with graded
opposites, `L_S(Aᵒᵖ) ≃ (L_S A)ᵒᵖ`, and that `L_S A` depends only on the set `Ŝ` of classes that
become invertible in `H(L_S A)`.
*Needs:* §§1.2, 0.1.

**Checks.**
- For `A = k[x]` in degree zero and `S = {x}`, `L_S A ≃ k[x, x⁻¹]`, concentrated in degree zero.
- For `A = Λ(t)`, `|t| = 1`, with zero differential and `S = {t}`, `L_S A ≃ 0`: in `H(L_S A)` the
  image of `t` is a unit with square zero, which forces `1 = 0`.

### 2.2 Explicit models

For a single class `s` of degree `n` with representing cocycle, construct BCL's cofibrant
`k⟨s⟩`-algebra `Q` with generators `s`, `t` and `h^n_m` and its differential (BCL, Section 3.3),
prove that `Q → k⟨s, s⁻¹⟩` is a quasi-isomorphism (BCL, Proposition 3.20), and deduce that for `A`
homotopically flat over `k` the strict free product `A ∗_{k⟨s⟩} Q` computes `L_s A` (BCL, Remark
3.11). Do the same for a set `S`, with one copy of `Q` per element.
*Needs:* §§1.2, 2.1.

### 2.3 Non-derived localization

For a set `S` of homogeneous cocycles of `A`, define the strict localization `A[S⁻¹]` as the
initial DG algebra under `A` in which every element of `S` is invertible (BCL, Definitions 3.12
and 3.13), prove `A[S⁻¹] ≅ A ∗_{k⟨S⟩} k⟨S, S⁻¹⟩` (BCL, Proposition 3.15), and construct the
canonical map `L_S A → A[S⁻¹]`. For `A` with zero differential, prove BCL's criterion: the
following are equivalent, `A[S⁻¹] ⊗^L_A A[S⁻¹] → A[S⁻¹] ⊗_A A[S⁻¹]` is a quasi-isomorphism,
`A[S⁻¹] ⊗^L_A A[S⁻¹] → A[S⁻¹]` is one, and `L_S A → A[S⁻¹]` is one (BCL, Theorem 4.18).
*Needs:* §§2.1, 1.2; DGAInfinity §5.1.

### 2.4 Homotopy and homological epimorphisms

Prove that `L_S A ∗^L_A L_S A ≃ L_S A` through either inclusion, so that `A → L_S A` is an
epimorphism in `Ho(dgAlg)` under `A` (BCL, Proposition 3.17), that a DG algebra under `A` is
`S`-inverting exactly when it is `S`-local as a right `A`-module (BCL, Proposition 4.3, translated
by Convention 2), and that `L_S A ⊗^L_A L_S A → L_S A` is a quasi-isomorphism of bimodules, so
that `A → L_S A` is a homological epimorphism (§6.3).
*Needs:* §§2.1, 3.1; DGAInfinity §5.1.

### 2.5 The cohomology of a derived localization

Prove: `L_S(H(A)) ≃ H(A)[S⁻¹]` exactly when `H(A) → H(A)[S⁻¹]` is a homological epimorphism, and
then `H(L_S A) ≅ H(A)[S⁻¹]` (BCL, Theorem 5.1); this holds when `H(A)[S⁻¹]` is flat as a left or a
right `H(A)`-module (BCL, Corollary 5.2), in particular when `S` is an Ore set or a right Ore set in
`H(A)` (BCL, Proposition 5.14(1) with Remark 5.17), where `H(A)[S⁻¹]` is the ring of fractions of
§0.1, and when `S` consists of graded-central classes, where
`H(L_S A) ≅ H(A) ⊗_{k[S]} k[S, S⁻¹]` (BCL, Theorem 5.3, with §0.2). For a single class `s`,
prove that `{1, s, s², …}` is a right Ore set in `H(A)` exactly when
`L_s A ≃ A ⊗_{k⟨s⟩} k⟨s, s⁻¹⟩` as `A`-modules (BCL, Corollary 5.16). For `A` concentrated in
nonpositive cohomological degrees and `S ⊆ H⁰(A)`, prove
`H⁰(L_S A) ≅ H⁰(A)[S⁻¹] ≅ H⁰(A) ∗_{k⟨S⟩} k⟨S, S⁻¹⟩` (BCL, Theorem 5.8, translated by Convention
2). For `S ⊆ H⁰(A)` and `S' ⊆ H⁰(B)`, prove `L_{S ⊗ 1 ∪ 1 ⊗ S'}(A ⊗ B) ≃ L_S A ⊗ L_{S'} B`
(BCL, Proposition 6.1), for `A`, `B` homotopically flat over `k`.
*Needs:* §§0.1–0.2, 2.1–2.4, 3.1.

**Checks.**
- For `k ≠ 0`, the free algebra `A = k⟨x, y⟩` in degree zero and `S = {x}`, `A` is cofibrant, so
  `H(L_S A) = A ∗_{k[x]} k[x, x⁻¹]` (BCL, Corollary 3.24), concentrated in degree zero; it contains
  `y x⁻¹ y`, which is not of the form `x⁻ⁿ a` with `a ∈ A` (reduced words of the free product are
  unique), so `H(L_S A)` is not a ring of left fractions. Correspondingly `S` is not an Ore set:
  `xᵐ y = v x` has no solution, every word of `v x` ending in `x`.
- For `A = k[x]` and `S = {x}`, the criterion holds: `k[x, x⁻¹]` is flat over `k[x]`, and
  `H(L_S A) = k[x, x⁻¹]`.

### Examples

For an idempotent `e ∈ H⁰(A)`, define the derived quotient `A/^L AeA` as the initial object of
`A ↓^L dgAlg` among those in which `e` maps to zero, and prove `A/^L AeA ≃ L_{1−e} A` (BCL,
Definition 9.1 and Proposition 9.2), so that derived quotients by idempotents are derived
localizations. For `A = k × k` and `e = (1, 0)`, both are `k`, the second factor.

### Dependencies

Layers 0–1; DGAInfinity §5.1; BCL.

## Layer 3: localization of DG modules

BCL, Sections 4 and 7, supplies the module theory; Neeman, *The connection between the K-theory
localization theorem of Thomason, Trobaugh and Yao and the smashing subcategories of Bousfield and
Ravenel*, Theorem 2.1, the comparison on compact objects; Krause, *Localization theory for
triangulated categories*, the Bousfield-localization vocabulary.

### 3.1 Local modules and module localization

A right DG `A`-module `M` is `S`-local when right multiplication by every `s ∈ S` is bijective on
`H(M)` (BCL, Definition 4.2, translated). A localization of `M` is an `S`-local `Y` with a map
`M → Y` inducing quasi-isomorphisms `RHom_A(Y, N) → RHom_A(M, N)` for all `S`-local `N` (BCL,
Definition 4.4). Prove that `M → M ⊗^L_A L_S A` is a localization of `M` (BCL, Proposition 4.14),
that restriction along `A → L_S A` is fully faithful from `D(L_S A)` to `D(A)` with essential
image the `S`-local modules (BCL, Corollaries 4.15 and 4.29), and that the localization of `A` as a
module is `L_S A` (BCL, Theorem 4.26 and Corollary 4.27). The `S`-local modules form a
triangulated subcategory closed under products, coproducts and retracts.
*Needs:* §2.1; DGAInfinity §5.1; Tau Ceti `TauCeti.DGRightModuleCat.restrictScalars`,
`TauCeti.DGRightModuleCat.extendScalars`, `TauCeti.DGRightModuleCat.extendRestrictScalarsAdj`.

**Checks.**
- For `k ≠ 0`, `A = k[x]` and `S = {x}`, the module `k[x]/(x)` is not local and its localization is zero;
  `k[x, x⁻¹]` is local. A definition of local by injectivity of `x` alone would accept
  `k[x]`, which is not local.

### 3.2 Bousfield and Verdier descriptions

Let `A/s` be the cone of left multiplication by `s`, a right `A`-module map `A⟦−|s|⟧ → A`
(BCL, Section 7, after Corollary 7.5). Prove that `M` is `S`-local exactly when
`RHom_A(A/s, M) ≃ 0` for every `s ∈ S`; that the `S`-torsion modules (BCL, Definition 7.1) form
the localizing subcategory generated by the `A/s`, Tau Ceti's
`CategoryTheory.ObjectProperty.localizingClosure` of `{A/s}`; that every `M` sits in a
distinguished triangle `Γ_S M → M → M ⊗^L_A L_S A → ` with `Γ_S M` torsion (BCL, Proposition
7.2); and that `D(A) → D(L_S A)` is a Verdier localization at the torsion subcategory, a Mathlib
`Functor.IsLocalization` for `ObjectProperty.trW` of the localizing closure, with kernel exactly
that closure (Tau Ceti `CategoryTheory.ObjectProperty.TrWLocalization.isZero_obj_iff`). State the
localization as a Bousfield localization: the functor `M ↦ M ⊗^L_A L_S A` is left adjoint to the
inclusion of local modules and inverts exactly Mathlib's `ObjectProperty.isLocal` of the local
modules.
*Needs:* §3.1; Mathlib `ObjectProperty.trW`, `ObjectProperty.isLocal`,
`CategoryTheory.Functor.IsLocalization`; Tau Ceti
`CategoryTheory.ObjectProperty.localizingClosure`,
`CategoryTheory.ObjectProperty.TrWLocalization.isZero_obj_iff`; DGAInfinity §5.1.

### 3.3 Compact objects and the localization sequence

Prove that `Perf(A)/thick⟨A/s : s ∈ S⟩ → Perf(L_S A)` is fully faithful with every object of the
target a direct summand of an object of its image (Neeman, Theorem 2.1, with BCL, Theorem 7.3),
the Verdier quotient being Mathlib's localization at `trW` and `Perf` DGAInfinity's §5.5. For
finite `S`, with `A/S = ⨁_{s ∈ S} A/s`, prove that the torsion subcategory is equivalent to
`D(RHom_A(A/S, A/S))` (BCL, Proposition 7.6), through DGAInfinity's compact-generator theorem.
*Needs:* §3.2; DGAInfinity §§5.5, 6.4.

### 3.4 Telescopes

For a countable Ore set `S` in `H(A)`, choose homogeneous classes `y_1, y_2, …` such that
`y_n ⋯ y_1 ∈ S` for every `n ≥ 1`, and for every `m ≥ 1` and `s ∈ S` there are `n ≥ m` and
`v ∈ H(A)` with `y_n ⋯ y_m = v s`. Prove that such a sequence exists and that
`L_S A ≃ hocolim(A → A⟦|y_1|⟧ → A⟦|y_1| + |y_2|⟧ → …)` in `D(A)` along left
multiplication by representing cocycles (BCL, Proposition 5.14(2)(a–b), arXiv v3, p. 31,
translated to Convention 3). Conversely, for any set `S` of homogeneous classes and a sequence
of homogeneous `y_i ∈ Ŝ`, where `Ŝ` is the set of classes inverted by `L_S A`, if this telescope
is `S`-local, then it is `L_S A` and the multiplicative set generated by the reversed initial
products `y_n ⋯ y_1` is Ore (BCL, Proposition 5.15). For graded-central `S`, prove
`H(M ⊗^L_A L_S A) ≅ S⁻¹ H(M)` for every right module `M`.
*Needs:* §§2.5, 3.1; DGAInfinity §5.1.

**Checks.**
- For a field `F`, let `A = F × F`, `e = (1, 0)`, `S = {1, e}`, `y_1 = e` and `y_i = 1` for
  `i ≥ 2`. Every initial product is `e` and is divisible by every element of `S`, but no tail
  starting at `m = 2` is divisible by `e`. The telescope has `H⁰ = A`, since its tail is constant,
  whereas `H⁰(L_S A) = eA ≅ F`; multiplication by `e` kills the telescope's second summand.

### Examples

For `A = ℤ` and `S = {p}`, the localization of complexes of abelian groups is
`M ↦ M ⊗ ℤ[1/p]`, the torsion modules are the complexes with `p`-power torsion cohomology, and
`ℤ/p` generates them.

### Dependencies

Layer 2; DGAInfinity §§5.1, 5.5, 6.4; Mathlib and Tau Ceti Verdier localization.

## Layer 4: localization of DG categories at sets of morphisms

Toën, Section 8.2, supplies the localization of DG categories and quotients; Drinfeld, Sections 1,
3, 4 and 9, the DG quotient, its Verdier comparison and the description of its module categories;
Tabuada the model structure in which the homotopy pushout is formed.

### 4.1 Toën's localization

Let `S` be a set of morphisms of `H⁰(C)`. Construct `L_S C` as the homotopy pushout, in the model
structure of §1.3, of `∐_{f ∈ S} I_k → C` along `∐_{f ∈ S} I_k → ∐_{f ∈ S} k`, where `I_k` is the
DG category with two objects freely generated by one closed arrow of degree zero (Toën, proof of
Corollary 8.7). Prove the universal property in `Hqe`: for every small DG category `D`, the map
`Hqe(L_S C, D) → Hqe(C, D)` is injective, with image the morphisms whose induced functor on `H⁰`
sends `S` to isomorphisms (the `π₀` form of Toën, Corollary 8.7). Prove the quasi-functor form:
restriction `T(L_S C, D) → T(C, D)` is fully faithful with essential image the quasi-functors
sending `S` to isomorphisms (the `H⁰` form of Toën, Corollary 8.8). Prove that Drinfeld's DG
category `K` with two objects, freely generated by a closed arrow `f` of degree zero, a closed
arrow `g` of degree zero back, homotopies `α₁`, `α₂` of degree `−1` from `gf` and `fg` to the
identities, and one homotopy `u` of degree `−2` between `fα₁` and `α₂f` (Drinfeld, 3.7.1), is a
cofibrant model of the free isomorphism (Drinfeld, 3.7.3), and that replacing `k` by `K` gives the
same `L_S C`. For a set `{X_i}` of objects of a DG category with a zero object in `H⁰`, define
Toën's quotient `C/⟨X_i⟩ = L_{X_i → 0} C`.
*Needs:* §§1.3–1.4; ModelCategoryTheory Part ModelCategories §3.2.

**Checks.**
- For `C = I_k` and `S` its arrow, `L_S C` is quasi-equivalent to `k`. If `S` consists of
  isomorphisms of `H⁰(C)`, then `C → L_S C` is a quasi-equivalence. The strict pushout of the same
  diagram, which merges the source and target of each `f ∈ S` and sets `f` equal to the identity,
  fails this when `k ≠ 0`: for the one-object category of `k[x, x⁻¹]` in degree zero and `S = {x}` it imposes
  `x = 1`, so that its endomorphism algebra is `k[x, x⁻¹]/(x − 1) ≅ k`, while `L_S C ≃ C` keeps
  `k[x, x⁻¹]`.

### 4.2 Modules over `L_S C`

A right `C`-module `M` is `S`-local when `M(f)` is a quasi-isomorphism for every `f ∈ S`. Prove
that restriction along `C → L_S C` is fully faithful from `D(L_S C)` to `D(C)` with essential image
the `S`-local modules, that `C → L_S C` is a homological epimorphism (§6.3), and that the left
adjoint `M ↦ M ⊗^L_C L_S C` is the localization of modules, smashing, with kernel the localizing
subcategory generated by the cones of `h_f : h_X → h_Y` for `f : X → Y` in `S`. The route for the
first statement: Toën's universal property in quasi-functor form (Toën, Corollary 8.8, for `Cᵒᵖ`
and in a larger universe) with target the DG category of cofibrant complexes, whose
quasi-functors from `Cᵒᵖ` are the right `C`-modules (Toën, Theorem 7.2(1) and Corollary 7.6),
taken on `H⁰`; by the Yoneda lemma the `S`-local modules are the right orthogonal of the compact
objects `Cone(h_f)`, which gives the kernel.
*Needs:* §4.1; §3.2's form for categories; DGAInfinity §§1.3, 5.1.

### 4.3 Comparison with Drinfeld quotients

Let `pretr C` be DGAInfinity's pretriangulated envelope (§5.4 there) and `B_S` its full DG
subcategory on the cones of the elements of `S`. Prove that the composite
`C → pretr C → pretr C / B_S`, with Drinfeld's quotient (DGAInfinity §7.1, after homotopically
flat replacement unless Drinfeld's condition (3.3) or (3.4) holds), sends `S` to isomorphisms, and
that the induced morphism from `L_S C` to the full DG subcategory of `pretr C / B_S` on the
objects of `C` is a quasi-equivalence. The route: both module categories are the `S`-local
modules (§4.2 and Drinfeld, Proposition 4.6(ii)), compatibly with the representables, and the Hom
complexes are the values of the localized representables. For `C` pretriangulated, deduce that
`L_S C` is quasi-equivalent to `C / B_S` itself, and that Toën's quotient `C/⟨X_i⟩` is
quasi-equivalent to Drinfeld's quotient by the full DG subcategory on the `X_i`.
*Needs:* §§4.1–4.2; DGAInfinity §§5.4, 7.1–7.2.

### 4.4 Verdier comparison

Prove that `H⁰(pretr(L_S C))` is equivalent, as a triangulated category under `H⁰(pretr C)`, to
the Verdier quotient of `H⁰(pretr C)` by the triangulated subcategory generated by the cones of
`S`, with no idempotent completion (DGAInfinity §7.2 with §4.3), and that the induced functor on
idempotent completions identifies `Perf(L_S C)` with the idempotent completion of that quotient.
*Needs:* §4.3; DGAInfinity §§5.5, 7.2; Mathlib `ObjectProperty.trW`,
`CategoryTheory.Idempotents.Karoubi`.

### 4.5 One-object categories

For a DG algebra `A` and `S ⊆ H⁰(A)`, prove that the endomorphism DG algebra of the object of
`L_S(BA)`, where `BA` is the one-object DG category (`TauCeti.DGSingleObj`), is quasi-isomorphic to
the derived localization `L_S A` of Layer 2. The route: both have derived categories equivalent to
the `S`-local `A`-modules, the object corresponding to the localization of `A`, which is `L_S A`
(BCL, Corollary 4.27; §§3.1, 4.2), and DGAInfinity's derived Morita theorem (§6.4 there)
identifies the endomorphism algebras of that compact generator. For `S` containing classes of
nonzero degree, the comparison is §5.5.
*Needs:* §§3.1, 4.2; DGAInfinity §6.4; Tau Ceti `TauCeti.DGSingleObj`, `TauCeti.DGEnd`.

### Examples

Over a field `k`, for the `k`-linear category `C` of the quiver `1 → 2` (degree zero) and `S` its arrow `a`,
`L_S C` is quasi-equivalent to the linear category of two isomorphic objects, Morita equivalent
to `k`. Write `Dᵇ(fd kQ)` and `Dᵇ(fd k)` for the bounded derived categories of finite-dimensional
right modules. In `H⁰(pretr C) ≃ Dᵇ(fd kQ)`, the cone of `h_a : h_1 → h_2`, a nonzero map between the two
indecomposable projectives, is the simple module at vertex `2`, the target of `a` (in the
right-module convention `h_1` is itself the simple projective at vertex `1`); the Verdier
quotient by it is `Dᵇ(fd k)`, and the comparison of §4.3 holds on the two objects.

### Dependencies

Layers 1–3; DGAInfinity §§1.3, 5.1, 5.4–5.5, 6.4, 7.1–7.2; ModelCategoryTheory Part
ModelCategories §3.2.

## Layer 5: localization at central Hom-cohomology denominators

Balmer, *Spectra, spectra, spectra*, Theorem 3.6, Proposition 3.7 and Lemma 3.8, supplies the
fraction theorem for tensor triangulated categories, whose proof uses only the central action;
Benson–Iyengar–Krause, *A local-global principle for small triangulated categories*, Lemma 3.5,
supplies it for an essentially small triangulated category with a central action of a graded
commutative ring, denominators of any degree and cones taken on a set of objects whose thick
closure is the whole category; Drinfeld, Theorem 3.4, carries it to DG quotients;
Hovey–Palmieri–Strickland, Theorem 3.3.7 (as cited in Balmer, Construction 3.5), and
Benson–Iyengar–Krause, *Local cohomology and support for triangulated categories*, Section 4,
give the compactly generated forms; BCL, Theorem 5.3, the one-object DG case.

### 5.1 Central localization of triangulated categories

Let `T` be a triangulated category and `S ⊆ Z*(T)` a denominator set (Conventions 5–6). Let `J_S` be
the objects `Z` with `s_Z = 0` for some `s ∈ S`. Prove: every `s ∈ S` satisfies `s² = 0` on the cone
of `s_X`, for every `X`; `J_S` is a thick triangulated subcategory and is the thick closure of the
cones of the `s_X` (Balmer, Proposition 3.7, without the tensor product; Benson–Iyengar–Krause 2015,
Lemma 3.5); a morphism `u : X' → X` has its cone in `J_S` exactly when there are `s ∈ S` of some
degree `d` and `l, m` with `l ∘ u = s_{X'}` and `u ∘ m = s_X` (Balmer, Lemma 3.8); and the Verdier
localization `L : T → T/J_S` satisfies `Hom^*_{T/J_S}(LX, LY) ≅ S⁻¹ Hom^*_T(X, Y)` naturally, with
the localization functor of §0.4 as the comparison, so that `T/J_S` is equivalent to `S⁻¹ T`
(Balmer, Theorem 3.6; Benson–Iyengar–Krause 2015, Lemma 3.5). In degree zero this says: every
morphism `LX → LY` becomes, after precomposition with `L(s_X)` for some `s ∈ S`, the image of a
morphism `X → Y`, and `L f = 0` exactly when `f ∘ s_X = 0` for some `s ∈ S`.
[Suggested.lean](Suggested.lean) states this degree-zero case, for `S` a submonoid of Mathlib's
`CategoryTheory.CatCenter T` whose elements commute with `⟦1⟧`: `J_S` is
`TauCetiRoadmap.LocalizationOfDGCategories.torsion`, the cones of the `s_X` are
`TauCetiRoadmap.LocalizationOfDGCategories.cones`, the square-zero statement is
`TauCetiRoadmap.LocalizationOfDGCategories.mul_app_eq_zero_of_distTriang`, the thick closure is
`TauCetiRoadmap.LocalizationOfDGCategories.triangEnvelope_cones_eq_torsion` with
`TauCetiRoadmap.LocalizationOfDGCategories.isTriangulated_torsion`, and the fractions are
`TauCetiRoadmap.LocalizationOfDGCategories.exists_map_app_comp_eq_map`,
`TauCetiRoadmap.LocalizationOfDGCategories.map_eq_zero_iff` and
`TauCetiRoadmap.LocalizationOfDGCategories.isIso_map_app`.

Prove the form with cones on generators, needed for DG categories (Benson–Iyengar–Krause 2015,
Lemma 3.5): if `T` is essentially small, `S ⊆ Z*(T)` is a denominator set and `𝒢` is a set of
objects of `T` whose thick closure is `T`, then `J_S` is the thick closure of the cones of the
`s_X` for `X ∈ 𝒢` and `s ∈ S`, so that for all objects `X`, `Y` of `T`,
`Hom^*_{T/J}(LX, LY) ≅ S⁻¹ Hom^*_T(X, Y)` for `J` that thick closure. The route: by the long exact
sequence of the cone of `s_X` and centrality, `S⁻¹ Hom^*_T(X, Y)` vanishes when `X` or `Y` lies in
`J`, so the fraction calculus of Tau Ceti's
`CategoryTheory.ObjectProperty.TrWLocalization.exists_map_comp_eq_map` and
`CategoryTheory.ObjectProperty.TrWLocalization.exists_comp_eq_zero_of_map_eq_zero` applies
with the family `δ = (s_X)_{s ∈ S}`, and `S` acts invertibly on the Homs of `T/J` because every
`s_Y` with `Y ∈ 𝒢` becomes invertible there, its cone lying in `J`, and `𝒢` generates. Prove that
passing to idempotent completions changes no Hom group, so that the idempotent completion of `T/J`
has the same fractions.
*Needs:* §§0.2–0.4; Mathlib `ObjectProperty.trW`, `ObjectProperty.triangEnvelope`,
`CategoryTheory.CatCenter`, `CategoryTheory.Idempotents.Karoubi`; Tau Ceti
`CategoryTheory.ObjectProperty.TrWLocalization.exists_map_comp_eq_map`,
`CategoryTheory.ObjectProperty.TrWLocalization.exists_comp_eq_zero_of_map_eq_zero`.

**Checks.**
- For `T` the perfect complexes of abelian groups and `S` the integers prime to a prime `p`,
  acting by multiplication in degree zero, `T/J_S` has `Hom(ℤ, ℤ) = ℤ_(p)`,
  `Hom(ℤ/p, ℤ/p) = ℤ/p` and `ℤ/q ≅ 0` for primes `q ≠ p`. Taking all nonzero integers instead
  gives `Hom(ℤ, ℤ) = ℚ` and `ℤ/p ≅ 0`, and the degree-one group `Hom(ℤ/p, ℤ/p⟦1⟧) = ℤ/p`
  survives only in the first localization.

### 5.2 The central localization of a DG category

Let `C` be a small DG category and `S ⊆ Z*(H⁰(pretr C))` a denominator set (Conventions 5–6),
equivalently the image of a multiplicative set of homogeneous elements of a graded commutative
ring acting centrally on the triangulated category `H⁰(pretr C)`; its elements restrict to
elements of `Z*(H*(C))` (§0.3). Let `B_S ⊆ pretr C` be the
full DG subcategory on the cones of the closed maps `s_X : X → X⟦n⟧`, for `X` in `C`, representing
`s ∈ S` of degree `n` (objects of the shift closure, Tau Ceti `TauCeti.DGShiftClosure`), and define
`C_S` as the full DG subcategory, on the objects of `C`, of the Drinfeld quotient `pretr C / B_S`
(homotopically flat replacement unless Drinfeld's (3.3) or (3.4) holds). Prove that `C_S` is
independent of the representing cocycles up to quasi-equivalence, and the fraction theorem
`H^* Hom_{C_S}(X, Y) ≅ S⁻¹ H^* Hom_C(X, Y)` for `X`, `Y` in `C`, with the source and target actions
giving the same fractions: this is Benson–Iyengar–Krause 2015, Lemma 3.5 (§5.1, cones on
generators) for `T = H⁰(pretr C)`, whose thick closure of the objects of `C` is all of `T`, with
Drinfeld, Theorem 3.4 (DGAInfinity §7.2) identifying `H⁰(pretr C / B_S)` with the Verdier
quotient. Prove the universal
property: `C → C_S` is, in `Hqe`, initial among morphisms to DG categories `D` such that the image
of every `s_X` is invertible in `H*(D)`; equivalently `C_S` is the restriction to the objects of
`C` of Toën's `L_{S'}` of the shift closure, `S' = {s_X}` (§4.1). For `S` of degree zero, `C_S` is
quasi-equivalent to `L_{S'} C` itself.
*Needs:* §§4.1–4.4, 5.1; DGAInfinity §§5.2, 5.4, 7.1–7.2; Tau Ceti `TauCeti.DGShiftClosure`,
`TauCeti.DGTwistedObject.oneSided`.

**Checks.**
- For `k ≠ 0` and `C` with one object and `End = k[t]` with `|t| = −2` and zero differential, `S = {tⁿ}`
  (multiplication by `t`, of even degree in a graded commutative algebra, is a natural
  transformation `𝟭 ⟶ ⟦−2⟧` of `D(k[t])`, which contains `H⁰(pretr C)`, so `t` lies in
  `Z*(H⁰(pretr C))`): `H^* End_{C_S} = k[t, t⁻¹]`, nonzero in every even degree and zero in odd
  degrees; the Toën localization at the degree-zero members of `S` inverts only `1` and leaves
  `C` unchanged.

### 5.3 Modules, Kan extensions and fractions

A right `C`-module `M` is `S`-local when `H(M(s_X))`, the action of `s_X` on `H^*M(X)`, is
bijective for every `X` and `s ∈ S`. Prove that restriction `D(C_S) → D(C)` is fully faithful
with essential image the `S`-local modules, and that the derived extension (left Kan extension)
`M ↦ M ⊗^L_C C_S`, the derived coend `∫^X M(X) ⊗ C_S(−, X)` of Convention 10, satisfies
`H^*(M ⊗^L_C C_S)(X) ≅ S⁻¹ H^*M(X)`. The route: `S⁻¹ H^* C(X, −)` is a filtered colimit of
representable graded left modules, hence flat over `H^*(C)`, so the Künneth comparison
`H^*(M ⊗^L_C N) ≅ H^*M ⊗_{H^*C} H^*N` holds for the left module `N = C_S(X, −)` (with §5.2).
For a single central `s`, identify `M ⊗^L_C C_S` with the telescope of `M` along `s`. Prove that
the right Kan extension `RHom_C(C_S, M)` is `M` on local modules.
*Needs:* §5.2; §6.1; DGAInfinity §§1.3, 5.1.

**Checks.**
- For `C = k[x]` in degree zero, `S = {xⁿ}` and `M = k[x]/(x²)`, the extension is zero and
  `S⁻¹ H(M) = 0`; for `M = k[x]`, it is `k[x, x⁻¹]`.

### 5.4 Bigraded categories and denominators of nonzero degree

For a `Γ`-graded DG category (Convention 7), the action of `Γ` extends to `pretr C`, and a central
element of bidegree `(n, γ)` of `T = H⁰(pretr C)` is a natural transformation `s : 𝟭 ⟶ ⟦n⟧⟨γ⟩`
with `s_{X⟦1⟧} = (−1)^n (s_X)⟦1⟧` and `s_{X⟨δ⟩} = s_X⟨δ⟩`; it restricts to a central element of the
bigraded cohomology of `C` (Convention 7). For a denominator set `S` of such elements, define
`C_S` as in §5.2 with the cones of `s_X : X → X⟦n⟧⟨γ⟩` for `X` in `C`, prove that the `Γ`-action
descends to `C_S`, and prove the bigraded fraction theorem
`H^{*,*} Hom_{C_S}(X, Y) ≅ S⁻¹ H^{*,*} Hom_C(X, Y)` by the argument of Benson–Iyengar–Krause 2015,
Lemma 3.5, run with the bigraded Hom modules `⨁_{n, γ} Hom_T(X, Y⟦n⟧⟨γ⟩)` in place of the graded
ones, and Drinfeld, Theorem 3.4, as in §5.2; prove the module statements of §5.3 in bidegrees, and
the vanishing for elements of odd cohomological degree when `2` is invertible (§0.2). Prove that
the bidegree-`(0, 0)` part of `H^{*,*} Hom_{C_S}(X, Y)` is the degree-zero part of the bigraded
localization, and that localizing first at the bidegree-zero elements of `S` and then at the rest
gives `C_S`.
*Needs:* §§0.1–0.2, 5.2–5.3.

**Checks.**
- For `k ≠ 0`, let `C` have objects `X⟨γ⟩`, `γ ∈ ℤ`, with `Hom(X⟨γ⟩, X⟨δ⟩)` the part of internal degree
  `δ − γ` of `k[t]`, where `t` has bidegree `(−2, 2)`, zero differential, `Γ = ℤ` acting by
  `X⟨γ⟩⟨δ⟩ = X⟨γ + δ⟩`, and `S = {tⁿ}`; multiplication by `t` is a natural transformation
  `𝟭 ⟶ ⟦−2⟧⟨2⟩` of the derived category of graded `k[t]`-modules, which contains `H⁰(pretr C)`,
  so `t` is central of bidegree `(−2, 2)` there. Then `H^{0,0} Hom_{C_S}(X, X) = k`,
  `H^{−2j,2j} Hom_{C_S}(X, X) = k·tʲ` for all `j ∈ ℤ`, and all other bidegrees vanish. On a
  category with one object Convention 7 makes `H^{n,γ}` independent of `γ`, so the internal
  degree needs the objects `X⟨γ⟩`. A localization at bidegree-zero denominators only (Toën's
  localization at degree-zero morphisms) cannot invert `t`, and treating `t` as degree zero by
  forgetting the bigrading would wrongly make `H^{0,0}` equal to `k[t, t⁻¹]`.

### 5.5 One-object categories

For a DG algebra `A` and a denominator set `S ⊆ Z*(H⁰(pretr BA))` as in §5.2, whose restrictions
to `H(A)` are graded-central classes, prove that the endomorphism DG algebra of the object of
`(BA)_S` is quasi-isomorphic to `L_S A`, so that its cohomology is `H(A) ⊗_{k[S]} k[S, S⁻¹]` (BCL,
Theorem 5.3), consistently with §5.2.
*Needs:* §§2.5, 4.5, 5.2.

### Examples

Let `C` be the `k`-linear category, in degree zero, with two objects `X`, `Y`,
`End(X) = End(Y) = k[s]`, `Hom(X, Y) = k[s]/(s)` and `Hom(Y, X) = 0`, and let `s` act on
`End(X)` and `End(Y)` by the polynomial generator and on `Hom(X, Y)` by zero. The element `s` is
central in the ring `⨁ Hom` of `C`, so it acts centrally on its derived category, which contains
`H⁰(pretr C)` (Benson–Iyengar–Krause 2015, Example 3.1(2) and Remark 3.2), and `S = {sⁿ}` is a
denominator set of §5.2. Then `H^*Hom_{C_S}(X, Y) = 0` while `H^*End_{C_S}(X) = k[s, s⁻¹]`: the
fractions are computed module by module, and the source and target actions agree because `s` is
central.

### Dependencies

Layers 0, 2 and 4; DGAInfinity §§5.2, 5.4, 7.1–7.2; Mathlib and Tau Ceti Verdier localization.

## Layer 6: bar constructions, derived coends and ends, base change, formality and rigidity

Drinfeld, 1.3.1, 1.6.3 and 3.6, supplies the coend description of Hom complexes in quotients and
the compatibility of quotients with tensor products; Pauksztello and Nicolás–Saorín supply
homological epimorphisms of DG algebras and categories; Toën, Theorem 6.1, supplies the internal
Hom of `Hqe` that the transformation complexes of §6.5 model, and Keller's *Derived invariance of
higher structures on the Hochschild complex* the Morita invariance that §6.6 extends to arbitrary
coefficients. Schnürer, *Equivariant sheaves on flag varieties*, §2.2, Propositions 4 and 5,
Riche–Soergel–Williamson, Lemma 5.5.1, and Canonaco–Stellari, Lemma 4.5, supply the truncation
formality of §6.7; Genovese–Lowen–Van den Bergh, Proposition 2.5.1, Lemma 2.5.5 and Proposition
3.4.4, the rigidity of §6.8 in the ungraded case, and Riche–Soergel–Williamson, §1.5, the shear
regrading that carries it to the δ-grading.

### 6.1 Two-sided bar constructions

For a DG category `C`, a right `C`-module `M` and a left `C`-module `N`, define the two-sided bar
construction `B(M, C, N)`: the direct-sum totalization of
`⨁_{n ≥ 0} ⨁_{X_0, …, X_n} M(X_n) ⊗ sC(X_{n−1}, X_n) ⊗ ⋯ ⊗ sC(X_0, X_1) ⊗ N(X_0)` with the bar
differential, its signs fixed by the suspension of DGAInfinity Convention 8, and its augmentation
to the coend `M ⊗_C N`. Extend it to bimodules, so that `B(M, C, N)` is a `(D, E)`-bimodule for a
`(D, C)`-bimodule `M` and a `(C, E)`-bimodule `N`. Prove that `B(C, C, N) → N` is a
quasi-isomorphism (the bar resolution) over every commutative ring `k`: objectwise, the extra
degeneracy induced by the identities is a contracting homotopy of the augmented complex. When `C` is
concentrated in degree `0` (a `k`-linear category) with `k`-flat Hom modules and the unit
`k → C(X, X)` split for every `X`, identify it with the counit bar resolution of
EnhancedDerivedSheaves E5:abstract.6 (its fourth Check, stated there for right modules and
`B(N, C, C)`, applied to `Cᵒᵖ`, whose right modules are the left `C`-modules) for the adjunction
between left `C`-modules and families of complexes indexed by the objects of `C` (restriction,
with left adjoint `P ↦ ⊕_X C(X, −) ⊗ P(X)`): the normalized form of `B(C, C, N)` is
then the realization whose layers are `F dⁿ G(N)[n]`, with the reduced Hom complexes
`C(X, X)/k·id` in the inner slots. Prove that
`B(M, C, N)` computes DGAInfinity's derived tensor
product `M ⊗^L_C N` when `C` is homotopically flat over `k` and `M` or `N` is objectwise
homotopically flat (Drinfeld, 1.3.1 and 3.6(i)), and the associativity
`B(B(M, C, N), D, P) ≃ B(M, C, B(N, D, P))` in derived categories. For one-object categories,
identify `B(M, A, N)` with DGAInfinity's bar tensor product restricted to DG algebras
(DGAInfinity §2.4).
*Needs:* DGAInfinity Convention 8, §§1.3, 2.4, 5.1; EnhancedDerivedSheaves E5:abstract.6 (for the
identification under flatness only).

**Checks.**
- For `k ≠ 0` and `C = k[x]` in degree zero, `B(C, C, C)` is the two-sided bar resolution of `k[x]` and is
  quasi-isomorphic to `k[x]`; the plain tensor product `k[x] ⊗_k k[x] = k[x, y]` is not.
- For `k = ℤ` and `C` the one-object category of `ℤ[ε]/(ε²)` in degree zero, flat over `ℤ`, with
  `M = N = ℤ` the augmentation module, `B(M, C, N)` has cohomology `ℤ` in every degree `≤ 0`
  (the groups `Tor_n^{ℤ[ε]/(ε²)}(ℤ, ℤ)`), while the coend `ℤ ⊗_C ℤ = ℤ` lives in degree zero only.

### 6.2 Hom complexes of quotients as coends

For a full DG subcategory `B ⊆ C`, prove Drinfeld's formula: `Hom_{C/B}(X, Y)` is isomorphic in
`D(k)` to `Cone(h_Y ⊗^L_B h̃_X → Hom_C(X, Y))`, with `h_Y = Hom(−, Y)|_B` and
`h̃_X = Hom(X, −)|_B` (Drinfeld, 1.3.1), naturally in `X` and `Y` as bimodules when `C` is
homotopically flat (Drinfeld, 1.3.2), and that under (3.3) or (3.4) the bar construction of §6.1
gives Drinfeld's explicit quotient model (Drinfeld, 3.6(i)). Deduce the coend description of the
Hom complexes of `L_S C` (§4.3) and of `C_S` (§5.2).
*Needs:* §6.1; DGAInfinity §7.1; §§4.3, 5.2.

### 6.3 Homological epimorphisms

A DG functor `F : C → D` is a homological epimorphism when the multiplication
`D ⊗^L_C D → D` is an isomorphism in the derived category of `D`-bimodules. Prove that this holds
exactly when restriction `D(D) → D(C)` is fully faithful (Pauksztello, Theorem 3.9, for DG
algebras; Nicolás–Saorín, Section 4 of arXiv:0801.0500, the Lemma opening it and the definition
after it, for DG categories), and that then the essential image is the modules `M` with
`M ⊗^L_C D ≃ M`. Prove that `A → L_S A`, `C → L_S C`, `C → C_S` and Drinfeld's quotient
functors are homological epimorphisms (§§2.4, 4.2, 5.3; Drinfeld, Proposition 4.6(ii)).
*Needs:* §§2.4, 4.2, 5.3, 6.1; DGAInfinity §§5.1, 7.1.

### 6.4 Base change and compatibility with tensor products

Let `F : C → D` be a homological epimorphism. Prove: for a right `D`-module `M` and a left
`D`-module `N`, `M ⊗^L_C N ≃ M ⊗^L_D N` (restriction along `F` understood), and the same for
bimodules over a third category, so that localization commutes with derived tensor products of
bimodules: for `S`-local bimodules the derived tensor over `C` equals that over the localization.
Prove the compatibility of quotients and localizations with tensor products of DG categories: for
`K` homotopically flat, `(C/B) ⊗ K` is a quotient of `C ⊗ K` modulo `B ⊗ K` (Drinfeld,
Proposition 1.6.3); `L_S C ⊗^L D ≃ L_{S ⊗ 1}(C ⊗^L D)` in `Hqe`, with `S ⊗ 1 = {f ⊗ 1_Y}`; and for
`S` as in §5.2 such that `S ⊗ 1` again acts through the graded centre of
`H⁰(pretr(C ⊗^L D))`, `C_S ⊗^L D ≃ (C ⊗^L D)_{S ⊗ 1}`.
*Needs:* §§6.1–6.3, 4.1–4.3, 5.2; DGAInfinity §5.1.

**Checks.**
- For `k ≠ 0`, `C = k[x]`, `D = k[x, x⁻¹]` and `M = N = k[x]/(x)`, `M ⊗^L_C D` and `D ⊗^L_C N` vanish,
  while `M ⊗^L_C N` has cohomology `k` in degrees `−1` and `0`: base change is a statement about
  `D`-modules, not an isomorphism `M ⊗^L_C N ≃ (M ⊗^L_C D) ⊗^L_D (D ⊗^L_C N)` for all `M`,
  `N`.
- Over `k = ℤ` and for a prime `p`, let `C` be the one-object category of the endomorphism DG
  algebra `A` of `ℤ --p--> ℤ` in degrees `−1, 0`, with `H*(A) = 𝔽_p[ε]/(ε²)` and `ε` of degree
  `1` graded central, and `D` that of `ℤ/p`. Then `H*(C ⊗^L D)` is `A/p`, the endomorphism
  algebra of `𝔽_p ⊕ 𝔽_p⟦1⟧` with zero differential, in which `(ε ⊗ 1)ψ + ψ(ε ⊗ 1)` is a nonzero
  multiple of `1` for a generator `ψ` of degree `−1`: `ε ⊗ 1` is not graded central even in
  `H*(C ⊗^L D)`, so the centrality of `S ⊗ 1` is a hypothesis over a general `k`.

### 6.5 Derived ends and transformation complexes

For a small DG category `C` and a `C`-bimodule `M` (a `(C, C)`-bimodule in the sense of
DGAInfinity §1.3, written `M(a, b)`, contravariant in `a` and covariant in `b`, so that `Hom_C` is
one), define the **product-totalized end**

```text
End^Π(C, M) = ∏_{s ≥ 0} ∏_{a_0, …, a_s} Hom_k(sC(a_{s−1}, a_s) ⊗ ⋯ ⊗ sC(a_0, a_1), M(a_0, a_s)),
```

the **product** totalization, with the Hochschild differential (the internal differentials, the
actions of `C` on `M` at the two ends and composition of adjacent arguments), its signs fixed by
the suspension of DGAInfinity Convention 8, together with the inclusion of the strict end
`∫_a M(a, a)` (families `m_a ∈ M(a, a)` with `f m_a = ± m_b f`) as the subcomplex of the column
`s = 0` on which the component of the differential into the column `s = 1` vanishes. Prove that
`End^Π(C, M)` is the complex of bimodule maps `Hom_{C-C}(B(C, C, C), M)` out of the bar
resolution of §6.1, so that, when the Hom complexes of `C` are cofibrant over `k` (for instance
over a field), it computes `RHom(C, M)` in DGAInfinity's derived category of `C`-bimodules (§5.1
there). For an arbitrary `C`, the **derived end** `∫^R_a M(a, a)` is this `RHom` formed over
`C ⊗^L Cᵒᵖ` (Convention 8): `RHom(C̃, M)` for a cofibrant replacement `C̃ → C` that is the
identity on objects (§1.3), whose Hom complexes are cofibrant, with `M` restricted to `C̃`,
modelled by `End^Π(C̃, M)`. Prove that it is independent of the replacement and is `RHom(C, M)`
when `C` is homotopically flat; and prove the duality with §6.1: for a right `C`-module `M` and a
left `C`-module `N`, `Hom_k(B(M, C, N), E)` is `End^Π` of the `C`-bimodule
`(a, b) ↦ Hom_k(M(b) ⊗ N(a), E)`, so that derived ends of `Hom_k(−, E)` are the duals of derived
coends. For `M = C` this is DGAInfinity §8.1's full Hochschild cochain complex in classical
indexing.

For DG functors `U, V : C → C′`, the **transformation complex** `Nat^R(U, V)` is the derived end
of the bimodule `C′(U−, V−)`, modelled by `End^Π(C, C′(U−, V−))` when the Hom complexes of `C` are
cofibrant. For such `C`, prove that the cup product
`(φ ⌣ ψ)(f_s, …, f_1) = Σ_i ± φ(f_s, …, f_{i+1}) ∘ ψ(f_i, …, f_1)` makes DG functors `C → C′` with
these complexes a DG category `Fun^R(C, C′)`, strictly associative and unital, receiving the DG
category of DG functors and DG natural transformations (`TauCeti.DGFunctor.instDGCategory`,
`TauCeti.DGNatTrans`) by a DG functor that is the identity on objects. Prove that, for `C` with
cofibrant Hom complexes, `Nat^R(U, V)` is quasi-isomorphic to the Hom complex between the right
quasi-representable bimodules of `U` and `V` in the DG enhancement of §1.4's category of
quasi-functors (Toën, Theorem 6.1, the internal Hom of `Hqe`), compatibly with composition on
cohomology, so that `H⁰ Fun^R(C, C′)` is the full subcategory of quasi-functors represented by DG
functors, and all of `T(C, C′)` when `C` is cofibrant (§1.3). For a `Γ`-graded `C` and
`Γ`-equivariant `U`, `V` (Convention 7), the derived ends of the bimodules `M⟨γ⟩ = M(−, −⟨γ⟩)`
for `M = C′(U−, V−)`, `γ ∈ Γ`, are the `Γ`-graded complexes `Nat^R(U, V⟨γ⟩)`.
*Needs:* §§1.3–1.4, 6.1; DGAInfinity Convention 8, §§1.2–1.3, 5.1, 8.1; Tau Ceti
`TauCeti.DGFunctor.instDGCategory`, `TauCeti.DGNatTrans`.

**Checks.**
- For `k ≠ 0`, the one-object category of `k[x]` in degree zero and `M = C`, `End^Π(C, C)` has cohomology
  `HH⁰ = k[x]` (the centre) and `HH¹ = k[x] ∂_x` (the derivations), and nothing else. The strict
  end is `k[x]` in degree zero only, so it misses `HH¹`, which is the first-order deformation
  group of the identity functor.

### 6.6 Morita invariance of transformation complexes

Let `F : C → D` be a quasi-fully faithful DG functor that is a derived Morita equivalence
(DGAInfinity §6.3): for instance the inclusion
of a set of objects whose closure under shifts, cones and retracts is `D`, such as `C` inside its
pretriangulated envelope or its perfect hull (DGAInfinity §§5.4–5.5). Prove that, for `C` and `D`
homotopically flat, restriction along `F ⊗ Fᵒᵖ` is an equivalence of derived categories of
bimodules carrying the diagonal `D` to `C`; for arbitrary `C` and `D` this applies to a lift of `F`
to cofibrant replacements that are the identity on objects (§1.3), again quasi-fully faithful and a
derived Morita equivalence. Hence, over every commutative ring `k`, for every `D`-bimodule `M` the
restriction of derived ends (§6.5)

```text
∫^R_D M → ∫^R_C M(F−, F−)
```

is a quasi-isomorphism, given by restriction of cochains `End^Π(D, M) → End^Π(C, M(F−, F−))` when
both categories have cofibrant Hom complexes. In particular, for DG functors `U, V : D → C′`, restriction
`Nat^R(U, V) → Nat^R(U F, V F)` is a quasi-isomorphism, so transformations between functors on a
perfect hull are computed on generators in every degree, and `Fun^R(D, C′) → Fun^R(C, C′)` is
quasi-fully faithful. The case `M = D` is DGAInfinity §8.1's Morita invariance of the full
Hochschild cochain complex (Keller, *Derived invariance of higher structures on the Hochschild
complex*; Toën, Section 8.1), which is cited and not reproved; the general coefficient is proved
here by the same argument.
*Needs:* §§1.3, 6.5; DGAInfinity §§5.1, 5.4–5.5, 6.3, 8.1.

**Checks.**
- The inclusion of the one-object category of `k` into the `k`-linear category with objects `k`
  and `k²` (Homs the matrix spaces) is quasi-fully faithful and a Morita equivalence, and both
  sides have `End^Π(−, diagonal)` with cohomology `k` in degree zero, as DGAInfinity §8.1's Check
  for `k` and `M₂(k)` requires. For `k ≠ 0`, the bimodule `k²` between the one-object categories of `k` and
  `M₂(k)` is a Morita equivalence that is not induced by a quasi-fully faithful DG functor in either
  direction (the unital map `k → M₂(k)` is not full); the
  theorem is stated for restriction along a DG functor, and passes to such bimodules through the
  two-object category, into which both include.
- *Flatness of the enveloping category.* Over `k = ℤ`, a cofibrant DG algebra `A` with a
  quasi-isomorphism `A → ℤ/2` gives a quasi-equivalence of one-object categories; take
  `M = ℤ/2`. Over the strict `(ℤ/2)ᵒᵖ ⊗ ℤ/2 = ℤ/2`, `RHom(ℤ/2, ℤ/2)` is `ℤ/2` in degree `0`,
  while over `Aᵒᵖ ⊗ A`, which computes `ℤ/2 ⊗^L ℤ/2` with cohomology `𝔽₂[e]/(e²)`, `|e| = −1`,
  `RHom(A, ℤ/2)` has cohomology `𝔽₂[u]`, `|u| = 2`. So `RHom` over the strict enveloping category
  of a category that is not homotopically flat is not invariant; the derived end of §6.5 is
  `𝔽₂[u]` on both sides.

### 6.7 Formality of categories with cohomology in a single degree

Fix a `Γ`-graded DG category `C` with a weight `(w, ω)` (Convention 7): the **δ-degree** of a
morphism `X → Z` of cohomological degree `n` is `δ = n + ω(Z) − ω(X)`. The differential raises
`δ` by one, composition adds it and the action of `Γ` preserves it; for a bigraded category with
homological degree `h`, internal degree `q` and `ω` the internal shift of the objects this is the
diagonal grading `δ = h + q`, and for `Γ = 0` and `ω = 0` it is the cohomological degree. Write
`H^{δ=m}(X, Z) = H^{m + ω(X) − ω(Z)} Hom(X, Z)`, and `H^{δ=0} C` for the category with the objects
of `C`, the Homs `H^{δ=0}(X, Z)` and the induced action of `Γ`.

Prove, over every commutative ring `k` and with no flatness hypothesis: if the Hom cohomology of
`C` is concentrated in δ-degree `0`, that is `H^n Hom(X, Z) = 0` whenever `n ≠ ω(X) − ω(Z)`,
then `C` is **formal**: the zigzag of `Γ`-equivariant DG functors, the identity on objects,

```text
C ← τ^{δ≤0} C → H^{δ=0} C
```

consists of quasi-equivalences, where `τ^{δ≤0} C(X, Z)` is the part of δ-degree `< 0` plus the
δ-degree-`0` cocycles (the standard truncation of `Hom(X, Z)` at the degree `ω(X) − ω(Z)`), a DG
subcategory because composition adds δ-degrees and the product of a cocycle with a cocycle is a
cocycle, and the second functor kills δ-degree `< 0` and the δ-degree-`0` coboundaries, a DG ideal
because `d(x) z = d(x z)` for a cocycle `z` of δ-degree `0`. The target `H^{δ=0} C` has zero
differential, its Hom from `X` to `Z` sitting in the single cohomological degree `ω(X) − ω(Z)`; for
`Γ = 0` and `ω = 0` it is `H⁰(C)` with Homs in degree zero. More generally, if the Hom
cohomology of `C` vanishes in δ-degrees `< 0`, the same truncation gives a quasi-equivalence
`τ^{δ≤0} C → H^{δ=0} C` and a DG functor `τ^{δ≤0} C → C`, the identity on objects, inducing the
inclusion of the δ-degree-`0` part on cohomology. Schnürer, §2.2, Proposition 5, proves the first
statement over every commutative ring, by the same truncation zigzag, for `Γ = ℤ` acting freely
with finitely many orbits (a DG algebra with an extra `ℤ`-grading, finitely many orthogonal
idempotents `e_α` of weights `n_α ∈ ℤ`, and `H(e_α R e_β)` pure of weight `n_α − n_β`), with
Koszul signs from the cohomological degree as in Convention 7; his Proposition 4 and
Riche–Soergel–Williamson, Lemma 5.5.1 (which they attribute to Deligne), are the case of one orbit.
Canonaco–Stellari, Lemma 4.5, proves the one-sided statement for `Γ = 0` and `ω = 0`: stated
there for the category of the proof of their Theorem 4.2, its proof uses only the vanishing of
negative cohomology. The statements for arbitrary sets of objects and arbitrary `(Γ, w)`, and the
one-sided statement with a weight, are the same argument. For one-object categories this is the
statement
that a DG algebra with cohomology concentrated in degree `0` is quasi-isomorphic, through
`τ^{≤0} A`, to `H⁰(A)`; over a field it is also DGAInfinity's formality
(`TauCeti.AInfinityAlgebra.IsFormal`, §3.1), because a minimal `A∞` algebra concentrated in
degree `0` has `m_n = 0` for `n ≠ 2` (DGAInfinity §3.5, Checks), and that route is cited and not
repeated; the truncation zigzag is the form needed over a general `k`, for categories and for the
δ-grading. [Suggested.lean](Suggested.lean) states the theorem without the action of `Γ`, which
its hypothesis does not involve, as
`TauCetiRoadmap.LocalizationOfDGCategories.exists_quasiEquivalence_zigzag_of_isZero_homology`: a
zigzag of two quasi-equivalences joins `C` to a DG category with integers on its objects, agreeing
with `ω` along the zigzag, whose Hom complexes vanish outside the degrees these integers
prescribe; the `Γ`-equivariance of the zigzag and its being the identity on objects are stated in
the README only, the pins having no group actions on DG categories.
*Needs:* Convention 7; DGAInfinity §§1.2, 3.1, 3.5; Tau Ceti `TauCeti.DGCategory`,
`TauCeti.dgHomComplex`, `TauCeti.DGFullSubcategory`,
`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.

**Checks.**
- *A general base.* Over `k = ℤ`, the DG algebra `ℤ[ε]/(ε²)` with `|ε| = −1` and `dε = 2` has
  cohomology `ℤ/2` in degree `0` only, and the zigzag is the single quasi-isomorphism
  `ℤ[ε]/(ε²) → ℤ/2`. Its cohomology is not projective over `ℤ`, so no contraction onto cohomology
  and no minimal model in DGAInfinity's sense is available, while the truncation argument applies.
- *The δ-grading is needed.* The `ℤ`-graded category of §5.4's Check, with `t` of bidegree
  `(−2, 2)`, `w = id` and `ω(X⟨a⟩) = a`, has `Hom(X⟨a⟩, X⟨b⟩) = k·tʲ` in cohomological degree
  `a − b = −2j` when `b − a = 2j ≥ 0`, and zero otherwise, so its cohomology is concentrated in
  δ-degree `0` while its cohomological degrees `−2j` are unbounded below. Every `ℤ`-graded DG
  category with this cohomology and weight is formal by the theorem, though no statement about
  cohomology concentrated in one cohomological degree applies.
- *The weight lives on objects.* In the same category, a degree read off a morphism and `γ` alone,
  `n + w(γ)` for a morphism in `Hom(X, Y⟨γ⟩)`, is not well defined: `id_X` lies in
  `Hom(X, (X⟨−1⟩)⟨1⟩)` and would get degree `1`, `t ∈ Hom(X, X⟨2⟩) = Hom(X, (X⟨1⟩)⟨1⟩)` degree
  `−1`. Asking all Hom cohomology to sit in that degree `0` would demand `H⁰ End(X) = 0`, false
  here; in any category with a weight `w ≠ 0` it would make every object zero in `H⁰(C)`.
- *Concentration is needed.* The Heisenberg algebra `Λ(a, b, c)`, `dc = ab`, has cohomology in
  several degrees and a nonvanishing triple Massey product (DGAInfinity Layer 8, Examples), so it is
  not formal.

### 6.8 Rigidity of transformation complexes and of functors

Keep the weight `(w, ω)` of §6.7, and let `C` be a `Γ`-graded DG category whose Hom cohomology is
concentrated in δ-degree `0`, over any commutative ring `k`. For a `Γ`-graded `C`-bimodule `M`, an
element of `M(a, b)` of cohomological degree `n` has δ-degree `n + ω(b) − ω(a)`, and
`H^{δ=0} M(a, b)` is `H^{ω(a) − ω(b)} M(a, b)`; an element of cohomological degree `n` of the
derived end of `M⟨γ⟩ = M(−, −⟨γ⟩)`, whose cochains of arity zero are families `m_a ∈ M(a, a⟨γ⟩)`,
has δ-degree `n + w(γ)`. Prove the **rigidity lemma**: for every `Γ`-graded `C`-bimodule `M` with
`H^n M(a, b) = 0` whenever `n < ω(a) − ω(b)`, the derived ends `∫^R M⟨γ⟩` of §6.5, `γ ∈ Γ`, have no
cohomology in negative δ-degree, and the δ-degree-`0` cohomology of `∫^R M⟨γ⟩` is the group of
families `(m_a ∈ H^{δ=0} M(a, a⟨γ⟩))_a` natural with respect to `H^{δ=0} C`. Route: by §6.7 the
inclusion `τ^{δ≤0} C → C` is a quasi-equivalence, the identity on objects; compose it with a
cofibrant replacement `C̃ → τ^{δ≤0} C`, the identity on objects, whose Homs lie in δ-degrees `≤ 0`
(§1.3, attaching free generators of δ-degree `≤ 0` only, which suffices because `τ^{δ≤0} C` has no
cohomology in positive δ-degree). So `∫^R M⟨γ⟩` is `End^Π(C̃, M⟨γ⟩)` with `M⟨γ⟩` restricted to `C̃`
(§6.5). As its cohomology vanishes in negative δ-degrees, `M⟨γ⟩` may be replaced by its quotient by
the part of negative δ-degree and the coboundaries of δ-degree `0`: this is a sub-bimodule, because
`C̃` is zero in δ-degree `1`, so that its elements of δ-degree `0` are cocycles, and the quotient is
zero in negative δ-degrees. Filter `End^Π` by the number `s` of arguments: the column `s` takes `s`
arguments of δ-degree `≤ −1` (after suspension), so in δ-degree `n` it meets the bimodule only in
δ-degrees `≤ n − s`, and it vanishes for `n < s`. So nothing contributes in negative δ-degree, and
in δ-degree `0` only the column `s = 0` contributes, through the kernel of the first differential,
which is naturality with respect to the δ-degree-`0` elements of `C̃`, that is, with respect to
`H^{δ=0} C`. Positive δ-degrees are Hochschild-type groups, which do not vanish in general (§6.5's
Check) and are not claimed to.

Deduce, for `C` as above and a `Γ`-graded DG category `C′`:

1. *Transformations.* For `Γ`-equivariant DG functors `U, V : C → C′` with
   `H^n C′(U a, V b) = 0` whenever `n < ω(a) − ω(b)`, the complexes `Nat^R(U, V⟨γ⟩)`, the derived
   ends of `M⟨γ⟩` for `M(a, b) = C′(U a, V b)`, have no negative δ-cohomology, and
   `H^{δ=0} Nat^R(U, V⟨γ⟩)` is the group of natural transformations, of cohomological degree
   `−w(γ)`, from `H^* U` to `H^* V⟨γ⟩` restricted to `H^{δ=0} C`. So every such natural
   transformation lifts to a closed δ-degree-`0` element of `Nat^R(U, V⟨γ⟩)`, any two lifts differ
   by a coboundary, and the lifts of a fixed transformation form, under the Dold–Kan
   correspondence applied to `τ^{δ≤0} Nat^R(U, V⟨γ⟩)`, a contractible space.
2. *Functors.* Let `C′_{≥0} ⊆ C′` be a full DG subcategory stable under `Γ`, with a weight `ω′` for
   the same `w` such that `H^n C′_{≥0}(x, y) = 0` whenever `n < ω′(x) − ω′(y)`. Then `H^{δ=0}`
   gives a bijection from isomorphism classes of `Γ`-equivariant quasi-functors `C → C′_{≥0}` that
   preserve weights (sending every `a` to an object isomorphic in `H⁰(C′_{≥0})` to one of weight
   `ω(a)`) to isomorphism classes of weight-preserving `Γ`-equivariant graded `k`-linear functors
   `H^{δ=0} C → H^{δ=0} C′_{≥0}`; the DG category of such quasi-functors (§6.5) has no negative
   δ-cohomology, and its δ-degree-`0` cohomology category is equivalent to the category of those
   functors and their natural transformations. Existence: compose
   the given functor with `H^{δ=0} C ≃ C` (§6.7), the quasi-equivalence
   `τ^{δ≤0} C′_{≥0} ≃ H^{δ=0} C′_{≥0}` (§6.7) and the inclusion `τ^{δ≤0} C′_{≥0} → C′_{≥0}`;
   uniqueness: by item 1 an isomorphism on `H^{δ=0}` lifts to a closed transformation that is an
   objectwise isomorphism in `H⁰(C′)`, hence an isomorphism of quasi-functors.

For `Γ = 0` and `ω = 0` these statements are in Genovese–Lowen–Van den Bergh, over a commutative
ring and up to homotopically flat replacement: Proposition 2.5.1 identifies `H⁰` of the DG category
of quasi-functors from a category with cohomology in nonpositive degrees into one with cohomology
in degree `0` with the category of functors between their `H⁰`; Lemma 2.5.5 shows that replacing
the target `B` by `τ^{≤0} B` does not change the nonpositive truncation of that DG category of
quasi-functors; Proposition 3.4.4 combines the two. For a target without negative cohomology,
where `τ^{≤0} B` is quasi-equivalent to `H⁰(B)`, they give item 2, and item 1 when the full
subcategory of `C′` on the objects `U a`, `V b` has no negative cohomology; the rigidity lemma
above needs the vanishing only on the Homs `C′(U a, V b)`. The δ-graded form is obtained from this
case by the shear regrading of Riche–Soergel–Williamson, §1.5, which regrades `Hom(X, Z)` by the
δ-degree, the cohomological degree shifted by `ω(Z) − ω(X)`. Since Convention 7 takes Koszul
signs from the cohomological degree, the regraded Homs with the same differential and composition
satisfy the Leibniz rule for a composite `g ∘ f`, `g : Y → Z`, only with the sign of its second
term off by `(−1)^{ω(Z) − ω(Y)}`; the routine adjustment multiplies the differential of `Hom(X, Z)`
by `(−1)^{ω(Z)}` and the action of `γ` on a morphism of δ-degree `m` by `(−1)^{w(γ) m}`. This gives
a `Γ`-graded DG category `C^δ` with the same objects and composition, weight `0` and
`H^m Hom_{C^δ}(X, Z) = H^{δ=m}(X, Z)`; the same adjustment of bimodules, derived ends and
quasi-functors identifies those of `C^δ` with those of `C`, regraded, and carries the
`Γ`-equivariance along.

*Needs:* §§1.3, 6.5–6.7; Convention 7; DGAInfinity §§1.2, 1.3.

**Checks.**
- *The hypothesis on the target is needed.* For `k ≠ 0`, `C` the one-object category of `k` and `M = k⟦1⟧`
  (cohomology in degree `−1`), `∫^R M = k⟦1⟧` has cohomology in degree `−1`: transformations of
  negative degree exist as soon as the target has negative cohomology.
- *Only the δ-grading is rigid in the bigraded example.* For the category of §6.7's second Check
  and `M = C`, the cohomological degrees of the complexes `Nat^R(id, id⟨γ⟩)` are unbounded below
  (`Nat^R(id, id⟨2j⟩)` contains `tʲ` in degree `−2j`, of δ-degree `0`), while their cohomology sits
  in δ-degrees `≥ 0`; rigidity in the cohomological grading fails and holds in the δ-grading.
- *Item 2 needs `C′_{≥0}`.* For `k ≠ 0`, `C = k` and `C′` the one-object category of `k[u]`, `|u| = −2`, zero
  differential, the quasi-functors `k → C′` are the objects of `H⁰(C′)`, but the endomorphisms of
  the unique one in `H^*` contain `u` in degree `−2`, so `Fun^R(k, C′)` has negative cohomology and
  is not determined by `H⁰` up to contractible choice.

## Worked examples

1. **Laurent polynomials.** For `A = k[x]` in degree zero and `S = {x}`: `L_S A = k[x, x⁻¹]`
   (§2.1), the local modules are the complexes on whose cohomology `x` is bijective (§3.1), the
   torsion modules are generated by `k[x]/(x)` (§3.2), and for the one-object category `C = Bk[x]`,
   `C_S = Bk[x, x⁻¹]` with `H^* Hom = k[x, x⁻¹]` (§5.2).
2. **A non-Ore localization.** For `k ≠ 0`, `A = k⟨x, y⟩` and `S = {x}`, `H(L_S A)` is the free product
   `A ∗_{k[x]} k[x, x⁻¹]`, not a ring of fractions (§2.5).
3. **Odd central denominators.** For `A = Λ(t)`, `|t| = 1`, over `ℚ`: `L_t A ≃ 0`, and for any DG
   category over a ring in which `2` is invertible, with `t` of odd degree in the graded centre of
   `H⁰(pretr C)`, `C_t` has zero Hom cohomology (§§0.2, 5.4). Over `𝔽₂` the one-object category
   of the commutative algebra `𝔽₂[t]`, `|t| = 1`, has `t` central in `H⁰(pretr C)`, by
   multiplication, and `C_t` with Hom cohomology `𝔽₂[t, t⁻¹]`.
4. **Nonzero bidegree.** For the `ℤ`-graded DG category of the Check of §5.4, with objects `X⟨γ⟩`
   and `t` of bidegree `(−2, 2)`, the central localization has `H^{0,0} = k` and
   `H^{−2j,2j} = k·tʲ` on `X` (§5.4), and a module on whose cohomology `t` acts by zero has zero
   left Kan extension (§5.3).
5. **A quiver.** Over a field `k`, let `C` be the linear category of the quiver `1 → 2`. For its
   arrow, the homotopy categories of the pretriangulated envelopes of Toën's localization and
   Drinfeld's quotient by the cone identify with the Verdier quotient of
   `H⁰(pretr C) ≃ Dᵇ(fd kQ)` by the simple module at vertex `2`, which is the cone of the arrow,
   equivalent to `Dᵇ(fd k)`; these are bounded derived categories of finite-dimensional right
   modules (§§4.3–4.4).
6. **Formality in the diagonal grading.** For the `ℤ`-graded category of the Check of §5.4 with
   weight `w = id` and `ω(X⟨a⟩) = a`, every `ℤ`-graded DG category with that bigraded cohomology
   and weight is formal (§6.7),
   and the transformation complexes between functors out of it into categories without negative
   δ-cohomology are concentrated in δ-degrees `≥ 0`, with the natural transformations of
   cohomology functors in δ-degree `0` (§6.8).

## Scope and ownership

**This roadmap owns** the graded Ore localization and its universal property, graded-central
Ore sets, graded centres of graded and triangulated categories, and the localization of graded Hom
modules (Layer 0); the model category of DG algebras, derived under-categories, derived free
products, left properness of homotopically flat DG algebras, `Ho(dgAlg)` with small Homs, the
derived tensor product of DG categories, and the category of quasi-functors (Layer 1); derived
localization
of DG algebras and the computation of its cohomology (Layer 2); localization of DG modules, its
Bousfield and Verdier descriptions, the localization sequence on compact objects and telescopes
(Layer 3); Toën's localization of DG categories and its comparison with Drinfeld and Verdier
quotients (Layer 4); central localization of triangulated and DG categories, bigraded and in
nonzero degree, with fractions on Hom cohomology and on modules (Layer 5); two-sided bar
constructions over DG categories, the coend description of quotient Homs, homological
epimorphisms and base change, product-totalized derived ends and transformation complexes with
their Morita invariance, and the truncation formality and rigidity of DG categories whose Hom
cohomology is concentrated in one degree of a weight grading (Layer 6).

The general counit bar resolution of an adjunction, with which the bar resolution of §6.1 is
identified for `k`-linear categories with flat Hom modules and split units, belongs to EnhancedDerivedSheaves
E5:abstract.6.

**What is already in the library.** Mathlib supplies Ore localization of monoids, rings and modules,
homogeneous localization, the centre of a category, localization of categories at a class of
morphisms, Verdier localization `trW`, triangulated closures, Bousfield-local morphisms, model
categories with transport, over-categories and under-categories, and idempotent completion. Tau Ceti
supplies DG algebras, modules and categories with restriction, extension and quasi-isomorphisms,
quasi-equivalences, the shift closure and twisted complexes, Verdier-localization lemmas
(`CategoryTheory.ObjectProperty.trW_isInvertedBy_iff`, the approximation lemmas, the kernel of a
Verdier quotient by a thick subcategory), localizing closures, and the graded localization lemma
`GradedRingHom.exists_mem_mul_eq_of_isLocalization`. The layers use these by name.

**Owned elsewhere.**

- *DG foundations*: DG algebras, categories, modules and bimodules, derived module categories and
  derived tensor products, pretriangulated envelopes, perfect modules, derived Morita theory,
  Drinfeld's DG quotient with its universal property and the Verdier comparison
  `C^tr/B^tr ≃ (C/B)^tr`, and the `K₀` sequence of a quotient: DGAInfinity Layers 1, 5, 6 and 7.
  This roadmap uses them and builds localizations on top; it does not rebuild DG quotients.
- *General model-category theory*: transferred model structures, Quillen adjunctions and
  equivalences, among them those between under-categories, properness and homotopy pushouts
  (ModelCategoryTheory Part ModelCategories).
- *Model structures on complexes and DG categories, and `Hqe`*: the projective model structure on
  complexes of `k`-modules, Tabuada's model structure on small DG categories with `Hqe` as its
  homotopy category, and Toën's description of morphisms in `Hqe` by right quasi-representable
  bimodules, as `π₀` of the mapping spaces of `Hqe_∞`: DGAndStableInfinityCategories §§1.1, 1.3
  and 5.1, cited in §§1.1, 1.3 and 1.4 here. The same roadmap owns the Morita model structure on
  small DG categories, whose homotopy category is the localization `Hmo` at the derived Morita
  equivalences (its §1.5), and the ∞-categories `Hqe_∞` and `Hmo_∞`; this roadmap uses neither
  beyond the `π₀` statement of §1.4.
- *∞-categorical localization and Verdier quotients of stable ∞-categories*, and the comparison
  of dg nerves with them: the InfinityCategoryTheory family, Parts
  AdjunctionsAndLocalizations (§2.4) and StableInfinityCategories (§6.3), with the dg nerve of
  Part DerivedInfinityCategories. This roadmap stays at the DG level and makes no comparison with
  those localizations.
- *Formality of `A∞` algebras and Morita invariance of Hochschild cochains*: minimality,
  formality and intrinsic formality (`TauCeti.AInfinityAlgebra.IsFormal`,
  `TauCeti.AInfinityAlgebra.IsIntrinsicallyFormal`), Kadeishvili's theorem and the Hochschild
  obstruction criterion are DGAInfinity §§3.1, 3.4 and 8.4; the Morita invariance of the full
  Hochschild cochain complex is DGAInfinity §8.1. §6.7 adds the truncation formality over a
  general `k`, for categories and for a weight grading, and §6.6 the Morita invariance of derived
  ends with arbitrary bimodule coefficients.
- *Hochschild cohomology*: DGAInfinity Layer 8. Layer 5 takes elements of the graded centre of
  `H⁰(pretr C)`, or a graded commutative ring acting centrally on it, as given, and constructs no
  map from Hochschild cohomology.
- *Topological applications of derived localization* (group completion, the plus construction):
  not claimed here.

## Exact supplier contracts

### From Mathlib

- `OreLocalization.OreSet`, `OreLocalization`, `OreLocalization.oreDiv` (notation `r /ₒ s`), the
  ring and module structures on `OreLocalization` (`Mathlib/RingTheory/OreLocalization/Ring.lean`),
  `HomogeneousLocalization`, `GradedRing`, `GradedAlgebra`, `Module.Flat`, `Int.negOnePow`.
- `CategoryTheory.CatCenter` with `CatCenter.app`, `CatCenter.smul_eq`, `CatCenter.smul_eq'` and
  `CatCenter.localization` (`Mathlib/CategoryTheory/Center/`).
- `CategoryTheory.Functor.IsLocalization`, `MorphismProperty.Localization`,
  `CategoryTheory.LocalizerMorphism`, `MorphismProperty.HasLeftCalculusOfFractions`.
- `ObjectProperty.trW`, `ObjectProperty.IsTriangulated`, `ObjectProperty.triangEnvelope`,
  `ObjectProperty.IsStableUnderRetracts`, `ObjectProperty.isLocal`
  (`Mathlib/CategoryTheory/Localization/Bousfield.lean`), `CategoryTheory.Pretriangulated`,
  `CategoryTheory.IsTriangulated`, `CategoryTheory.Idempotents.Karoubi`.
- `HomotopicalAlgebra.ModelCategory`, `HomotopicalAlgebra.ModelCategory.under`
  (`Mathlib/AlgebraicTopology/ModelCategory/Over.lean`), `HomologicalComplex.monoidalCategory`,
  `CochainComplex`, `ModuleCat`.

### From Tau Ceti

Paths are under `TauCeti/`.

- DG algebras (`Algebra/Homology/DG/Algebra/`): `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgHom`,
  `TauCeti.IsDGAlgebra.Cohomology`, `TauCeti.DGAlgHom.cohomologyMap`, `TauCeti.isDGAlgebra_zero`,
  `TauCeti.isDGAlgebra_gradedTensorGrading`.
- DG modules (`Algebra/Homology/DG/Module/Right/`): `TauCeti.IsDGRightModule`,
  `TauCeti.DGRightModuleCat`, `TauCeti.DGRightModuleCat.quasiIsos`,
  `TauCeti.DGRightModuleCat.restrictScalars`, `TauCeti.DGRightModuleCat.extendScalars`,
  `TauCeti.DGRightModuleCat.extendRestrictScalarsAdj`.
- DG categories (`CategoryTheory/DG/`): `TauCeti.DGCategory`, `TauCeti.dgHomComplex`,
  `TauCeti.DGHomotopyCategory`, `TauCeti.DGFullSubcategory`, `TauCeti.DGSingleObj`,
  `TauCeti.DGEnd`, `TauCeti.dgYoneda`, `TauCeti.dgRepresentable`, `TauCeti.DGShiftClosure`,
  `TauCeti.DGTwistedObject`, `TauCeti.DGTwistedObject.oneSided`, `TauCeti.DGNatTrans`,
  `TauCeti.DGFunctor.instDGCategory`;
  `CategoryTheory.EnrichedFunctor.IsQuasiFullyFaithful`,
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence` (`CategoryTheory/DG/QuasiEquivalence.lean`);
  `TauCeti.tensorEnrichedCategory` (`CategoryTheory/Enriched/TensorProduct.lean`).
- Verdier localization (`CategoryTheory/Triangulated/`): `CategoryTheory.ObjectProperty.trW_isInvertedBy_iff`,
  `CategoryTheory.ObjectProperty.TrWLocalization.isZero_obj_iff`,
  `CategoryTheory.ObjectProperty.TrWLocalization.exists_map_comp_eq_map`,
  `CategoryTheory.ObjectProperty.TrWLocalization.exists_comp_eq_zero_of_map_eq_zero`,
  `CategoryTheory.ObjectProperty.trWLocalizerMorphismOfLE`,
  `CategoryTheory.ObjectProperty.localizingClosure`.
- Graded rings (`RingTheory/GradedAlgebra/Localization.lean`):
  `GradedRingHom.exists_mem_mul_eq_of_isLocalization`.

### From DGAInfinity

Conventions 3–8 (universes, handedness, signs, shift, composition order, suspension); §3.1
(minimality and formality, `TauCeti.AInfinityAlgebra.IsFormal`), §3.5 (its Check that a minimal
`A∞` algebra concentrated in degree zero has only `m₂`), for §6.7; §8.1 (the full Hochschild
cochain complex and its Morita invariance), for §§6.5–6.6; Layer 8 Examples (the Heisenberg
algebra is not formal), for §6.7's Check; §1.2 (DG
categories, `H⁰`, tensor products), §1.3 (modules and bimodules over DG categories, restriction
and extension), §2.4 (the bar tensor product of bimodules), §5.1 (derived categories `D(A)`,
`D(C)`, derived extension, the derived tensor product and derived Hom), §5.2 (shift closure and
twisted objects), §5.4 (the pretriangulated envelope), §5.5 (`Perf` and compact objects), §6.3
(derived Morita equivalences), §6.4 (compact generators and the derived Morita theorem), §7.1 (DG
quotients, Drinfeld's model and its universal property), §7.2 (the Verdier comparison, with the
homotopical flatness alternatives), Layer 8 (Hochschild cohomology, named under Scope only).

### From DGAndStableInfinityCategories

§1.1 (the projective model structure on `CochainComplex (ModuleCat k) ℤ`: quasi-isomorphisms,
degreewise surjections, cofibrantly generated by the sphere-into-disk inclusions, combinatorial,
cofibrant complexes degreewise projective), §1.2 (cofibrant complexes are K-flat), §1.3 (Tabuada's
Dwyer–Kan model structure on small DG categories: quasi-equivalences, every object fibrant,
cofibrant replacements that are the identity on objects, cofibrant DG categories with cofibrant Hom
complexes), §5.1 (`Hqe` as the homotopy category of `Hqe_∞`, and Toën's description of
`Map_{Hqe_∞}(C, D)` by right quasi-representable `C ⊗^L Dᵒᵖ`-modules, whose `π₀` is used in §1.4).

### From ModelCategoryTheory, Part ModelCategories

§2.1 (Quillen adjunctions, among them pushout along a map `X → X'` from `Under X` to `Under X'`
for Mathlib's `HomotopicalAlgebra.ModelCategory.under`), §2.2 (Quillen equivalences), §3.2
(homotopy cocartesian squares and their invariance under weak equivalence), §3.3 (left properness,
and pushouts along cofibrations of weak equivalences between cofibrant objects), §5.1 (right-induced
model structures along a right adjoint), §5.2 (the path-object criterion).

### From EnhancedDerivedSheaves

E5:abstract.6 (the counit bar resolution of an adjunction, its layers `F dⁿ G[n]` in the stable case
and its dg form through the dg nerve), for the identification in §6.1 of the bar resolution with
the counit bar resolution when `C` is a `k`-linear category with flat Hom modules and split units.

### From InfinityCategoryTheory

Cited only in Scope and ownership, to draw the boundary: Part AdjunctionsAndLocalizations §2.4
(localization of an ∞-category at a class of morphisms) and Part StableInfinityCategories §6.3
(Verdier quotients of stable ∞-categories). No target here depends on them.

## References

- C. Braun, J. Chuang and A. Lazarev, *Derived localisation of algebras and modules*, Adv. Math.
  **328** (2018), 555–622, arXiv:1505.01146.
- B. Toën, *The homotopy theory of dg-categories and derived Morita theory*, Invent. Math. **167**
  (2007), 615–667, arXiv:math/0408337.
- G. Tabuada, *Une structure de catégorie de modèles de Quillen sur la catégorie des
  dg-catégories*, C. R. Acad. Sci. Paris **340** (2005), 15–19.
- V. Drinfeld, *DG quotients of DG categories*, J. Algebra **272** (2004), 643–691,
  arXiv:math/0210114.
- B. Keller, *Derived invariance of higher structures on the Hochschild complex*, preprint (2003).
- P. Balmer, *Spectra, spectra, spectra – tensor triangular spectra versus Zariski spectra of
  endomorphism rings*, Algebr. Geom. Topol. **10** (2010), 1521–1563.
- D. Benson, S. Iyengar and H. Krause, *Local cohomology and support for triangulated
  categories*, Ann. Sci. École Norm. Sup. (4) **41** (2008), 573–619.
- D. Benson, S. B. Iyengar and H. Krause, *A local-global principle for small triangulated
  categories*, Math. Proc. Cambridge Philos. Soc. **158** (2015), 451–476, arXiv:1305.1668.
- O. M. Schnürer, *Equivariant sheaves on flag varieties*, Math. Z. **267** (2011), 27–80,
  arXiv:0809.4785.
- S. Riche, W. Soergel and G. Williamson, *Modular Koszul duality*, Compos. Math. **150** (2014),
  273–332, arXiv:1209.3760.
- A. Canonaco and P. Stellari, *A tour about existence and uniqueness of dg enhancements and
  lifts*, J. Geom. Phys. **122** (2017), 28–52, arXiv:1605.00490.
- F. Genovese, W. Lowen and M. Van den Bergh, *t-structures on dg-categories and derived
  deformations*, preprint (2022), arXiv:2212.12564.
- M. Hovey, J. Palmieri and N. Strickland, *Axiomatic stable homotopy theory*, Mem. Amer. Math.
  Soc. **128** (1997), no. 610.
- H. Krause, *Localization theory for triangulated categories*, in *Triangulated categories*,
  London Math. Soc. Lecture Note Ser. **375**, Cambridge Univ. Press (2010), 161–235.
- A. Neeman, *The connection between the K-theory localization theorem of Thomason, Trobaugh and
  Yao and the smashing subcategories of Bousfield and Ravenel*, Ann. Sci. École Norm. Sup. (4)
  **25** (1992), 547–566.
- W. G. Dwyer, *Noncommutative localization in homotopy theory*, in *Non-commutative localization
  in algebra and topology*, London Math. Soc. Lecture Note Ser. **330** (2006), 24–39.
- D. Pauksztello, *Homological epimorphisms of differential graded algebras*, Comm. Algebra
  **37** (2009), 2337–2350, arXiv:0705.0118.
- P. Nicolás and M. Saorín, *Parametrizing recollement data for triangulated categories*, J.
  Algebra **322** (2009), 1220–1250, arXiv:0801.0500.
- M. Hovey, *Model categories*, Mathematical Surveys and Monographs **63**, Amer. Math. Soc.
  (1999).
- S. Schwede and B. Shipley, *Algebras and modules in monoidal model categories*, Proc. London
  Math. Soc. (3) **80** (2000), 491–511.
- B. Stenström, *Rings of quotients*, Grundlehren der mathematischen Wissenschaften **217**,
  Springer (1975).
- C. Năstăsescu and F. Van Oystaeyen, *Methods of graded rings*, Lecture Notes in Math. **1836**,
  Springer (2004).
