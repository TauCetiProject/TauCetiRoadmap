# Roadmap: the functor of points

**Summary.** Develop algebraic geometry intrinsically in functor-of-points language, starting
from commutative algebras, localizations, tensor products and sheaves on the affine test
category. All native definitions and their foundational proofs stand independently of the
locally ringed space theory. Build fibred categories and stacks, open and closed subfunctors,
locally representable functors, modules and descent, infinitesimal and valuative theory, and
moduli examples. Prove comparison theorems with Mathlib's and Tau Ceti's LRS-schemes throughout.
The bridge to the ringed space definition is the equivalence between FOP schemes and
LRS-schemes over `Spec R`; the equivalence is a theorem, not the definition
of the functorial objects or a prerequisite for their development.

**Place in Tau Ceti.** Core suppliers are commutative algebra and general category, topology
and sheaf theory. Existing LRS-scheme theories, including quasi-coherent sheaves, formal
smoothness and descent in SchemeAndStackFoundations, supply comparison targets only. The
ring case compares with SemiringSchemes; FlagVarieties and SchubertGeometry work with the
same Grassmannian examples. The generic theory of schemes over a site with a class of basic
open immersions remains SemiringSchemes §4.1; this roadmap develops the commutative-ring case.

**The layers.** Layer 0 builds the algebraic affine sites; Layer 1 fibred categories,
pseudofunctors, descent and stacks; Layer 2 modules, algebras, pointwise finiteness, vector
bundles, relative spectra and algebraic descent; Layer 3 open and closed subfunctors and
intrinsic FOP-scheme theory; Layer 4 the comparisons with the ringed space definition;
Layer 5 the infinitesimal theory; Layer 6 valuative criteria; Layer 7 moduli examples.

## How to read the build

The native dependency chain starts with §0.1 and Layer 1. Layer 2 develops modules and
algebras over arbitrary functors using only those foundations. Layer 3 defines open and
closed subfunctors, FOP schemes, closure and gluing, underlying spaces and geometric
properties, general LFT/LFP morphisms with their filtered-colimit characterization, and
the geometric consequences of module and algebra theory. Layers 5–7 extend
that intrinsic FOP framework. The absolute FOP category is also defined in §3.3.

Layer 4 consists entirely of LRS comparisons: the points functor, equivalence of sheaf
categories, immersions, equivalence of schemes, absolute comparison, presheaves on all
LRS-schemes and quasi-coherent sheaves. Neither Layer 3 nor any other native definition or
foundational proof depends on Layer 4. Within other layers, any explicitly labelled LRS
comparisons are separate developments with their own inputs. Native core modules import
only scheme-independent algebraic, categorical, topological and sheaf APIs; comparison
modules import the native core and LRS APIs. This dependency direction also applies to
suppliers from other roadmaps. `*Needs:*` lists native inputs;
`*Comparison needs:*` lists additional inputs for comparison statements.

Difficulty is marked **[easy]** (a few hundred lines, direct from the supplier API),
**[medium]** (requires a gluing or descent argument), **[hard]** (a multi-file development).

## Conventions

**Terminology.** An **LRS-scheme** is a scheme in the locally ringed space sense: a locally
ringed space locally isomorphic to the prime spectrum of a commutative ring with its structure
sheaf. Mathlib represents LRS-schemes by `AlgebraicGeometry.Scheme`. We use “LRS-scheme” in
prose; Lean identifiers such as `Scheme`, `Scheme.Spec` and `IsOpenImmersion` are unchanged.

A **FOP scheme over `R`** is a Zariski sheaf on the algebraic affine site `Aff_R` admitting
a Zariski-jointly surjective family of open subfunctors, each represented by an `R`-algebra
(§3.3). An affine FOP scheme is a functor isomorphic to some `h_A`. Morphisms of FOP schemes
are natural transformations of their underlying functors. The Lean carrier
is `TauCeti.FunctorOfPoints.LocallyRepresentable R`; “FOP scheme” names this independently
defined object, not an LRS-scheme together with a points functor. Use “FOP scheme” for the
functorial notion and “LRS-scheme” for the locally ringed space notion throughout the prose.

**Design principles.**

1. **Independent definitions and proofs.** Native objects, topologies, geometric predicates
   and constructions use algebras, categories, presheaves and sheaves directly, with
   scheme-independent Mathlib and Tau Ceti objects as suppliers. `Scheme`, `algSpec`,
   LRS-scheme morphism classes and the equivalence of §4.4 belong to comparisons. The carrier of
   a FOP scheme is the locally representable sheaf itself; Mathlib's `Scheme` remains
   the carrier of the LRS-scheme side of a comparison.
2. **Comparison is a separate theorem.** Preserve the comparisons with LRS-schemes, including
   compatibility with the actual points functor, morphisms, pullback and other constructions.
   Prove the native result from its native definitions before identifying it with the LRS
   result. Comparison functors whose arguments are LRS-schemes naturally use LRS theory;
   no native definition or foundational proof depends on those functors. Layer 1 also compares
   the fibred-category and pseudofunctor descriptions using Mathlib's categorical carriers.

3. **Work over a base ring `R` throughout.** Test objects are `CommAlgCat.{u} R`, with
   `R : Type u` a commutative ring. LRS-schemes over `R` are objects of
   `Over (Spec (CommRingCat.of R))`, which is the codomain of Mathlib's `algSpec`. The absolute
   case uses `R = ULift.{u} ℤ`, with the algebraic transport of §3.3 and the separate
   LRS comparison of §4.5; absolute
   statements are transported from this relative case. At universe zero this recovers the
   usual base `ℤ`.
4. **Universes.** Rings, algebras and LRS-schemes live in one universe `u`. Presheaves are
   `(CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u`: the points `Spec A ⟶ X` of an LRS-scheme `X : Scheme.{u}` form
   a `Type u`. Tau Ceti's `TauCeti.CommAlgCat.pointsSheaf` lifts its values to `Type (u + 1)`
   to meet fppf quotient sheaves; the comparison `pointsFunctor X ⋙ uliftFunctor ≅
   (pointsSheaf X).obj` is a Layer 4 comparison target. The absolute base of §3.3 additionally
   uses `ULift.{u} ℤ`. The site `(CommAlgCat.{u} R)ᵒᵖ` is large; constructions that need small index categories (Kan
   extensions, sheafification) are either avoided by explicit formulas (the extension from
   affines to all LRS-schemes uses the small poset of affine opens of an LRS-scheme) or stated with
   the cardinality hypotheses Mathlib requires.
Presheaf notation is on the affine site `Aff_R := (CommAlgCat R)ᵒᵖ`: a
   presheaf has type `Aff_Rᵒᵖ ⥤ Type u`. Thus its evaluation at the algebra `A` is
   `F.obj (op (op A))`, and an algebra map `φ` acts by `F.map φ.op.op`.
5. **Pinned sign and direction conventions.** `A[ε]` is Mathlib's `DualNumber A`, and
   `π_A : A[ε] → A` is `TrivSqZeroExt.fstHom` (`ε ↦ 0`). `ℙⁿ` uses the *quotient* convention:
   an `A`-point is a surjection `Aⁿ⁺¹ ↠ L` onto a projective `A`-module of rank one, up to
   isomorphism of `L`; equivalently a direct summand `N ⊆ Aⁿ⁺¹` with projective rank-one
   quotient, which is Mathlib's `Module.Grassmannian` with `k = 1`. This agrees with
   AlgebraicModuliForArithmeticGeometry §1.1 and Mathlib's `G(k, M; R)`
   (quotients of rank `k`).
6. **Use Mathlib's vocabulary.** Subfunctors are `CategoryTheory.Subfunctor` (or monomorphisms
   of presheaves where the API is better); representability is `Functor.RepresentableBy` and
   `Functor.IsRepresentable`; relative representability is `Functor.relativelyRepresentable`
   and `MorphismProperty.presheaf`; sheaves are `Sheaf J (Type u)`.

**Stack conventions.** A prestack means a category-valued pseudofunctor satisfying descent
of morphisms; a stack also has effective descent of objects. Fibres need not be groupoids.
For `C = Aff_R`, use pseudofunctors on `Cᵒᵖ`, equivalently covariant pseudofunctors on test
algebras. Keep the base, fibre-object and fibre-hom universes explicit; no smallness of the
whole affine site or existence of stackification is assumed.

**Naming.** Generic categorical additions extend the corresponding Mathlib namespaces.
Names displayed below for new targets are proposed interfaces, not assertions that those
declarations already exist in Mathlib, Tau Ceti or `Suggested.lean`.
New declarations go in namespace `TauCeti.CommAlgCat` for site-level material,
`TauCeti.FunctorOfPoints` for predicates on presheaves, and in the namespace of the compared
Mathlib object for comparison theorems (for example `AlgebraicGeometry.IsOpenImmersion.…`).
Files go under `TauCeti/AlgebraicGeometry/FunctorOfPoints/`, with LRS-dependent material in
comparison modules whose imports point toward the native theory. For native objects write
`h_A := yoneda.obj (op A)`; here `h_A(B) = (A →ₐ[R] B)`. An unqualified affine functor in a core
statement means `h_A`; `Spec A` in an LRS comparison means Mathlib's prime spectrum LRS-scheme.
In native valuative and moduli examples, `Spec A` abbreviates the algebraic functor `h_A`,
with the same scheme-independent carrier and imports.

## Layer 0: algebraic affine sites

### 0.1 Algebraic affine sites **[medium]**

Work on `Aff_R := (CommAlgCat.{u} R)ᵒᵖ`, independently of `algSpec`. Its representable functor
`h_A` has `h_A(B) = (A →ₐ[R] B)` by Yoneda.

**Zariski definition.** Define `TauCeti.CommAlgCat.zariskiTopology R` to be the Grothendieck
topology generated by the following finite families, written in the direction of algebras:

`A → A[1/f_i]`, with `Ideal.span (Set.range f) = ⊤`.

Write `principalLocalizationMap` for the localization arrow and `zariskiPrecoverage` for
these generating families. Define the topology by `Precoverage.toGrothendieck`. The arrows
in `Aff_R` go toward `op A`. Verify base change and composition of these covering
families using localization and tensor products. Prove that a sieve covers iff it contains
such a principal-localization family; the empty family covers the zero algebra.

**Flat-epimorphism description.** Define the alternative covering families algebraically:
finite families `A → B_i` of flat ring epimorphisms of finite presentation such that
`A → ∏ B_i` is faithfully flat. Prove by algebraic localization and refinement that these
generate exactly the same topology. Epimorphism means categorical epimorphism of commutative
rings, not surjectivity. Finite presentation is part of this description. The equality is
proved by algebraic localization and refinement; LRS open immersions are compared in §4.1.

**fpqc and fppf definitions.** Define `fpqcTopology R` algebraically from finite families of
flat maps `A → B_i` with `A → ∏ B_i` faithfully flat (`fpqcPrecoverage`). Define
`fppfTopologyAlgebraic R` from such families with each `B_i` finitely presented over `A`
(`fppfPrecoverageAlgebraic`). This name distinguishes the algebraic definition from
Tau Ceti's existing `fppfTopology`; the bare phrase fppf topology
in a core statement always means the algebraic definition. Prove that these are covering bases,
that `zariskiTopology R ≤ fppfTopologyAlgebraic R ≤ fpqcTopology R` (`affineTopology_le`),
and that a finite family can be replaced for descent by its product together with the
finite-product decomposition. This is
the algebraic affine form of the fpqc covers of
[Stacks 022A](https://stacks.math.columbia.edu/tag/022A).

Prove subcanonicity directly from localization and faithfully flat descent of algebra maps.
State `generate_away_mem_zariskiTopology`, `exists_away_of_mem_zariskiTopology` and
`generate_faithfullyFlat_mem_fpqcTopology` as the corresponding covering lemmas. State the
Zariski sheaf condition as the equalizer condition for every generating localization cover,
including the empty one. State the fpqc sheaf condition using preservation of finite products
and the equalizers `F(A) → F(B) ⇉ F(B ⊗_A B)` for faithfully flat `A → B`.
*Needs:* Mathlib localization, tensor products and pushouts of commutative algebras, ideal
spans, flatness, faithful flatness, finite presentation, ring epimorphisms, and general
`Precoverage`, `GrothendieckTopology`, `Sheaf` and Yoneda APIs. No LRS-scheme input.

**Checks.**
- `R × R` is Zariski-covered by its two factors, by localizing at `(1, 0)` and `(0, 1)`.
- The empty family covers the zero algebra.
- `ℤ → ℚ` is flat but not faithfully flat and is not an fpqc cover.
- `{ℤ → ℤ[1/p], ℤ → ℤ_(p)}` is an fpqc cover by flat ring epimorphisms, but not a Zariski
  cover. The second map is not of finite presentation; this tests that hypothesis above.

## Layer 1: fibred categories, pseudofunctors and stacks

Develop the categorical language over a category `C`, then specialize to the affine test
category `Aff_R := (CommAlgCat R)ᵒᵖ` with the topologies of §0.1. Use Mathlib's existing
fibred-category and pseudofunctor definitions. A stack here may have categories as fibres;
a stack in groupoids is the special case with groupoid fibres. Algebraic stacks are outside
this layer's scope.

### 1.1 Fibred categories and cartesian pullback **[medium]**

For a functor `p : E ⥤ C`, use Mathlib's cartesian morphisms, fibres and
`Functor.IsFibered`. Develop the pullback functors supplied by a choice of cartesian lifts,
their identity and composition isomorphisms, and the coherence laws. Prove independence of
these choices up to coherent isomorphism, and the factorization of a morphism as a vertical
morphism followed by a cartesian morphism. Include cartesian functors over `C` and natural
transformations over the identity of `C`
([Stacks, Fibred categories, 02XJ](https://stacks.math.columbia.edu/tag/02XJ)).
*Needs:* Mathlib `CategoryTheory/FiberedCategory/{Cartesian,Fiber,Fibered,HasFibers}.lean`.

### 1.2 Pseudofunctors and the Grothendieck construction **[hard]**

Use category-valued pseudofunctors on `Cᵒᵖ`, with pseudonatural transformations and
modifications. Compare them with fibred categories, cartesian functors and transformations
using Mathlib's `Pseudofunctor.CoGrothendieck`: its projection is fibred and its fibre over
`U` is equivalent to the value at `U`. In the other direction a choice of cartesian lifts
gives a pseudofunctor. Prove the constructions inverse up to coherent equivalence over `C`,
including compatibility on morphisms and transformations
([Stacks 02XJ](https://stacks.math.columbia.edu/tag/02XJ)).
*Needs:* §1.1; Mathlib `CategoryTheory/Bicategory/Grothendieck.lean`,
`CategoryTheory/FiberedCategory/Grothendieck.lean` and the pseudofunctor and strong-transformation APIs.

### 1.3 Groupoid fibres and set-valued functors **[medium]**

Among fibred categories, characterize those fibred in groupoids by invertibility of vertical
morphisms, and compare them with groupoid-valued pseudofunctors
([Stacks, Categories fibred in groupoids, 003S](https://stacks.math.columbia.edu/tag/003S)).
For a presheaf of sets `F`, give its category of elements over `C` and identify its fibres
with the discrete categories on `F(U)`. Identify natural transformations with the corresponding
cartesian functors. Prove that the associated discrete-valued pseudofunctor is a stack for
`J` iff `F` is a `J`-sheaf
([Stacks, Stacks in setoids, 042Y](https://stacks.math.columbia.edu/tag/042Y)).
*Needs:* §§1.1–1.2; Mathlib `Discrete`, `Groupoid`, `Sheaf` and `Pseudofunctor.IsStack`.

**Checks.**
- For the representable presheaf `yoneda.obj U`, its category of elements is equivalent over
  `C` to `Over U`; the fibre over `V` is discrete on `V ⟶ U`.
- The groupoid of one-dimensional vector spaces over a field has nontrivial automorphisms
  when the field has more than two elements; passing to isomorphism classes loses them.

### 1.4 Descent data, prestacks and stacks **[hard]**

For a covering family, compare Mathlib's category of descent data with the description by
local objects and isomorphisms on overlaps satisfying the cocycle condition; use the latter
when `C` has the required pullbacks. Compare this with descent in the associated fibred
category ([Stacks, Descent data in fibred categories, 02ZC](https://stacks.math.columbia.edu/tag/02ZC)).
Use `Pseudofunctor.IsPrestack` for descent of morphisms and `Pseudofunctor.IsStack` for
that property together with effective descent of objects. Identify these conditions with
full faithfulness and equivalence, respectively, of the functor from a fibre to its descent
category. Establish compatibility with equivalences of pseudofunctors and the fibred-category
comparison ([Stacks, Definition of a stack, 026F](https://stacks.math.columbia.edu/tag/026F)).
**General comparison with coalgebras.** Let `C` be any category with pullbacks and let
`F : Pseudofunctor (LocallyDiscrete Cᵒᵖ) (Bicategory.Adj Cat)` be a pseudofunctor to
adjunctions. Write `f^* ⊣ f_*` for its adjunction at `f`, and `F_left` for the underlying
category-valued pseudofunctor. For every pullback square

```text
P  --q--> Y
|        |
p        g
|        |
v        v
X  --f--> S
```

construct `descentBaseChangeMap`, the canonical mate `f^* g_* → p_* q^*` of the
pseudofunctorial identification `p^* f^* ≅ q^* g^*`. Define `HasPullbackBaseChange F`
by invertibility of these canonical maps for all pullback squares; an arbitrary chosen
isomorphism between these functors is not a substitute for the canonical mate.

Under this hypothesis, for every indexed family `f_i : X_i → S`, define the particular
comparison functor

`descentToCoalgebra F hBC f : F_left.DescentData f ⥤ F.DescentDataAsCoalgebra f`.

It retains every local object `D_i` and every component map of a morphism. For a pair
`i, j`, take the chosen pullback `P = X_i ×_S X_j` with projections `p, q`. Transpose the
overlap map `p^* D_i → q^* D_j` under `p^* ⊣ p_*`, obtaining
`D_i → p_* q^* D_j`, and compose with the inverse canonical base-change map to obtain
`D_i → f_i^* (f_j)_* D_j` (`descentCoalgebraHom`). Prove the normalization, coassociativity
and morphism-compatibility laws for these explicitly prescribed maps, and use them to
define the comparison functor. The supporting laws are `descentCoalgebraHom_counit`,
`descentCoalgebraHom_coassoc` and `descentCoalgebraHom_naturality`. Its compatibility with
forgetting to families is identity on both objects and morphisms, recorded by
`descentToCoalgebra_obj_obj` and `descentToCoalgebra_map_hom`.

Prove `descentToCoalgebra_isEquivalence` for this defined functor. Construct its inverse
by the reverse adjoint transposition and prove the unit and counit identities, compatibility
with pullback, and compatibility with refinement of families. Define the particular
natural transformation `descentComparison` from the canonical functor `F(S) → DescentData f`
followed by `descentToCoalgebra` to `F.toDescentDataAsCoalgebra f`. Its components are the
identity on the local objects `f_i^* M` (`descentComparisonAppIso`); their compatibility
with the coactions is the unit identity `descentCoalgebraHom_ofObj`. Naturality and
invertibility (`descentComparison_isIso`) then hold by construction, giving a natural
isomorphism between the two functors rather than requiring equality of functors. The
substantive compatibility proof target is the unit identity.
For a singleton family, Mathlib's `DescentDataAsCoalgebra.coalgebraEquivalence` and
`toDescentDataAsCoalgebraCompCoalgebraEquivalenceFunctorIso` then identify this composite
with Beck's particular comonad comparison functor. Thus effectivity is deduced from Beck
for the canonical descent functor, rather than from an abstract equivalence of categories.
This categorical comparison needs neither faithful flatness nor conservativity; those
enter the effectiveness argument using Beck in §2.3.

This is a general categorical target, with modules as an application in §2.3. Its supplier
interfaces are Mathlib's
[`DescentDataAsCoalgebra`](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/CategoryTheory/Sites/Descent/DescentDataAsCoalgebra.lean)
and [`Bicategory.mateEquiv`](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/CategoryTheory/Bicategory/Adjunction/Mate.lean).
The ordinary-descent comparison itself is a target of this section.
*Needs:* §§1.1–1.2; Mathlib `CategoryTheory/Sites/Descent/{DescentData,IsPrestack,IsStack}.lean`,
`DescentDataAsCoalgebra`, `Bicategory.Adj`, `Bicategory.Adj.forget₁`,
`Bicategory.mateEquiv` (`CategoryTheory/Bicategory/Adjunction/Mate.lean`), pullbacks and
pseudofunctor coherence.

### 1.5 The affine test sites and the module pseudofunctor **[medium]**

Specialize the preceding comparisons to the Zariski, fppf and fpqc sites of §0.1. Describe
explicit descent data on localization covers and faithfully flat covers using the standard
families there. For an algebra map `A → B`, the map of test objects is `Spec B → Spec A`,
so pseudofunctorial pullback goes from the fibre at `A` to the fibre at `B`.
Define `moduleFamily` by restricting Mathlib's module pseudofunctor to the affine test
category; it is the running category-valued example. Its fibre is
`ModuleCat A` and pullback is extension of scalars. Its coherent composition isomorphism is
`D ⊗_B (B ⊗_A M) ≅ D ⊗_A M`. The fpqc stack theorem for this example is proved in §2.3
by algebraic faithfully flat descent; it is not an input to this layer.
*Needs:* §§0.1, 1.1–1.4; Mathlib `CommRingCat.moduleCatExtendScalarsPseudofunctor` and
`ModuleCat.extendScalars`.

## Layer 2: modules, quasi-coherent sheaves and descent

A quasi-coherent module on a functor `F` assigns an `A`-module to each `A`-point,
compatibly with base change. Construct its category and prove descent using algebraic module
theory and Layer 1's stack language. Treat finite generation and finite presentation for
modules and algebras, and distinguish module-finite algebras from finite-type algebras.
This layer uses only Layers 0–1. Native geometric consequences belong to §3.7;
comparisons with LRS quasi-coherent sheaves belong to §4.7.

### 2.1 Modules over a functor **[medium]**

The point-indexed module definition is [Strickland §2.6, Definition 2.42](https://arxiv.org/pdf/math/0011121).

```lean
structure TauCeti.FunctorOfPoints.Module (F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) where
  obj : ∀ {A : CommAlgCat.{u} R}, F.obj (op (op A)) → ModuleCat.{u} A
  baseChange : ∀ {A B : CommAlgCat.{u} R} (φ : A ⟶ B) (x : F.obj (op (op A))),
    (ModuleCat.extendScalars φ.hom.toRingHom).obj (obj x) ≅ obj (F.map φ.op.op x)
  baseChange_id : …   -- along `𝟙 A`, the unitor of `extendScalars`
  baseChange_comp : … -- along `φ ≫ ψ`, the cocycle with `extendScalars` composition
```

with morphisms the families of `A`-linear maps commuting with `baseChange`. Pin this concrete
form as the carrier. Prove `moduleEquivStrongTrans`: it is equivalent to the category of strong
transformations from `F` (viewed as a pseudofunctor to discrete categories) to Mathlib's
`CommRingCat.moduleCatExtendScalarsPseudofunctor` restricted to `CommAlgCat R`, equivalently
to cartesian sections of the module fibred category pulled back to the category of elements
of `F` (§§1.2–1.3). Use these comparisons with Mathlib's bicategorical API.
Supply: `Module.structureSheaf F` (`obj x = A`); pullback
`Module.pullback (α : F ⟶ G) : Module G ⥤ Module F` (precomposition), with `pullbackId`,
`pullbackComp`; the additive structure with pointwise cokernels (extension of scalars is
right exact; kernels are not pointwise); symmetric monoidal structure via pointwise tensor
products; global sections `Γ(F, M)`, defined
explicitly as the families `(s_x ∈ M_x)_x` indexed by all points `x` and compatible with
`baseChange`, a module over `Γ(F, 𝒪)` in `Type (u + 1)` (no limit over the large category of
points is taken). The later native geometric consequences are recorded in §3.7;
no locally representable functor or underlying topological space is needed here.
*Needs:* §§0.1, 1.2–1.3; Mathlib `ModuleCat.extendScalars`,
`CommRingCat.moduleCatExtendScalarsPseudofunctor`.

### 2.2 The affine case **[easy]**

`moduleCorepresentableEquiv (B : CommAlgCat R) : Module (yoneda.obj (op B)) ≌ ModuleCat B`,
evaluation at the universal point `𝟙 B`, with inverse `N ↦ (x ↦ A ⊗_{B,x} N)`. Monoidal and
compatible with pullback along `B → B'` (extension of scalars).
The affine equivalence is [Strickland Proposition 2.47](https://arxiv.org/pdf/math/0011121).
*Needs:* §2.1; Mathlib `ModuleCat.extendScalars`, `TensorProduct`.

### 2.3 fpqc invariance: descent in presheaf form **[hard]**

Prove `Module.isEquivalence_pullback_of_isLocallyBijective`: if `α : F ⟶ G` is an
fpqc-local isomorphism (both fpqc-locally surjective and fpqc-locally injective in the
sense of Mathlib's `Presheaf.IsLocallySurjective` and `IsLocallyInjective` for
`fpqcTopology R`), then `Module.pullback α` is an equivalence.
This is the presheaf form of fpqc descent for quasi-coherent modules
([Stacks Proposition 35.5.2, 023T](https://stacks.math.columbia.edu/tag/023T)).
Use the following algebraic and categorical proof route.

1. **Reuse Beck's comonadicity theorem and its existing module application.** For faithfully
   flat `f : A →+* B`, extension and restriction of scalars give an adjunction
   `L := B ⊗_A - ⊣ U`. The category `ModuleCat A` has equalizers; flatness makes `L` preserve
   finite limits, and faithful flatness makes it reflect isomorphisms. Mathlib already
   packages this application as `comonadicExtendScalars` in
   `Mathlib/Algebra/Category/ModuleCat/Descent.lean`. It invokes
   `Comonad.comonadicOfHasPreservesFSplitEqualizersOfReflectsIsomorphisms` from
   `Mathlib/CategoryTheory/Monad/Comonadicity.lean`. Reuse it to obtain
   `ModuleCat A ≌ Coalgebra (L U)`. This supplies the affine effectiveness theorem directly
   from algebra and category theory.
2. **Identify the comonad explicitly.** On a `B`-module `N`, its value is `B ⊗_A N`, the
   counit is `b ⊗ n ↦ b n`, and the comultiplication is `b ⊗ n ↦ b ⊗ 1 ⊗ n`. Thus a coalgebra
   is a `B`-linear coaction `ρ : N → B ⊗_A N` satisfying the counit and coassociativity laws.
   Record the inverse descent construction as the equalizer in `A`-modules
   `M = {n ∈ N | ρ(n) = 1 ⊗ n}`, with its canonical isomorphism `B ⊗_A M ≅ N` supplied by
   the comonadic equivalence.
3. **Apply the general comparison of §1.4.** Lift `moduleFamily` to a pseudofunctor to
   adjunctions using extension and restriction of scalars and their coherent adjunctions.
   Prove its canonical Beck–Chevalley maps invertible by the tensor-product base-change
   isomorphisms. Apply §1.4's defined comparison functor, its equivalence theorem and
   its compatibility with the canonical descent and singleton Beck functors to
   identify ordinary module descent data with coalgebras for `B ⊗_A -`. In particular,
   identify the isomorphism between the two pullbacks over `B ⊗_A B` and its cocycle over
   the triple tensor product with the coaction and its laws. This is the module instance
   of the general theorem, not a second proof of that comparison.
4. **Deduce the stack and presheaf statements.** With the ordinary descent category now
   identified, use the algebraic covering bases of §0.1 and finite-product decomposition
   to prove `moduleCatExtendScalarsPseudofunctor_isStack` for the algebraic fpqc topology.
   Deduce the pullback equivalence above from this stack property and §2.1's description
   by cartesian sections. No LRS quasi-coherent-sheaf theorem is a proof input.

*Needs:* §§0.1, 1.4–1.5, 2.1–2.2; Mathlib `extendRestrictScalarsAdj`,
`comonadicExtendScalars`, `Comonad.comonadicOfHasPreservesFSplitEqualizersOfReflectsIsomorphisms`,
`DescentDataAsCoalgebra.coalgebraEquivalence`, `Pseudofunctor.DescentData`,
`CategoryTheory/Sites/Descent/DescentDataPrime.lean`, tensor-product base-change isomorphisms,
`Presheaf.IsLocallySurjective` and `Presheaf.IsLocallyInjective`. The coalgebra/ordinary-descent
comparison is supplied by the general target of §1.4 and its module instance in step 3.
The theorem `moduleCatExtendScalarsPseudofunctor_isStack` states
`(moduleFamily R).IsStack (fpqcTopology R)` using Mathlib's existing pseudofunctor and stack
carriers; it is independent of the new point-indexed category `Module F`. The generic
comparison and algebraic module descent are shared scheme-independent APIs for other
applications, including LRS module descent.

**Checks.**
- For `ℝ → ℂ`, a `ℂ`-vector space with a semilinear involution descends to a real form; the
  descent datum is the involution.
- For the fpqc cover `ℤ → ℤ[1/2] × ℤ_(2)`, descent data live over
  `ℤ[1/2] ⊗ ℤ_(2) = ℚ`. The inclusion `2ℤ → ℤ` becomes an isomorphism over `ℤ[1/2]`
  but not over `ℤ_(2)`; descent must detect that it is not an isomorphism.
- `ℤ → ℚ` is flat but not faithfully flat; `ℤ/2` and `0` have the same restriction, so the
  pullback functor is not faithful.

### 2.4 Finite generation and presentation of modules **[medium]**

For `M : Module F`, define finite generation and finite presentation intrinsically by
requiring, for every test algebra `A` and point `x ∈ F(A)`, that `M_x` satisfy
`Module.Finite A M_x` or `Module.FinitePresentation A M_x`, respectively. Use the proposed
names `Module.IsFiniteType M` and `Module.IsFinitePresentation M`. At a test point these
mean a surjection from a finite free module, or an exact presentation
`A^m → A^n → M_x → 0` with `m`, `n` finite. They are local finiteness conditions on `F`;
they do not assert generation by finitely many global sections.

Prove the following without LRS-scheme input:

- Under §2.2, the two conditions are exactly finite generation and finite presentation of
  the module over the representing algebra; evaluation at the universal point suffices.
- They are stable under arbitrary base change and pullback. They can be tested after a
  finite principal-localization cover, and descend along faithfully flat ring maps, by the
  algebraic arguments of [Stacks 00EO](https://stacks.math.columbia.edu/tag/00EO) and
  [08XB](https://stacks.math.columbia.edu/tag/08XB). Thus they can be checked after an
  fpqc-locally surjective cover of `F`. Restrict §2.3's descent equivalences to modules
  satisfying either condition.
- Finite presentation implies finite generation. Prove stability under finite direct sums
  and tensor products, and under extensions in pointwise exact sequences, for both conditions.
  Finite generation is preserved by
  quotients, and cokernels of morphisms between finitely presented modules are finitely
  presented. No Noetherian hypothesis belongs in either definition or in the base-change
  and descent statements; the later Noetherian consequences belong to §3.7.

*Needs:* §§0.1, 2.1–2.2, 2.3; Mathlib `Module.Finite`,
`Module.FinitePresentation`, finite free presentations, localization, tensor products and
algebraic faithfully flat descent of finiteness properties.

**Checks.**
- For `A = k[x_i | i ∈ ℕ]` and `I = (x_i | i ∈ ℕ)`, the module `A/I` is cyclic and hence
  finitely generated, but not finitely presented because `I` is not finitely generated.
- The module `⊕_{i ∈ ℕ} k` over a nonzero field `k` is not finitely generated; a
  faithfully flat field extension does not make it finitely generated.
- A finite projective module is finitely presented, connecting this section with §2.5.

### 2.5 Vector bundles and line bundles **[medium]**

`Module.IsFiniteLocallyFree M :≡ ∀ x, Module.Finite A (M x) ∧ Module.Projective A (M x)`.
Define rank on the prime spectrum of each fibre algebra, compatibly with base change.
Prove tensor-invertible modules are exactly the pointwise finite projective families of rank one.
Relate finite locally free modules to finitely presented, pointwise flat modules. These
conditions and proofs use modules, localization and descent directly. Local constancy on
the underlying space of a FOP scheme is treated natively in §3.7.
The algebraic finite-projective/finitely-presented-flat equivalence is
[Stacks Lemma 10.78.2, 00NX](https://stacks.math.columbia.edu/tag/00NX).
*Needs:* §§2.1–2.2, 2.3–2.4; Mathlib finite projective modules and tensor products.

### 2.6 Quasi-coherent algebras and affine morphisms **[hard]**

Commutative algebra objects of `Module F` are quasi-coherent algebras over `F`. Define an
affine morphism `IsAffineHom (α : G ⟶ F)` by requiring every pullback along `h_A ⟶ F` to be
represented by an algebra. This definition uses relative representability, not open or
closed subfunctors. Construct relative spectrum directly: for `𝒜` over `F`, its value on
`A` consists of `x ∈ F(A)` and an `A`-algebra map `𝒜_x →ₐ[A] A`, with functoriality from
base change. Prove
`relativeSpecEquiv : (CommMon (Module F))ᵒᵖ ≌ {α : Over F // IsAffineHom α}`,
compatibly with pullback, by the universal points of these representing algebras.
Deduce fpqc descent for affine morphisms from §2.3, also for arbitrary presheaf bases.
The relation to closed subfunctors and geometric finiteness is developed after those notions
are defined; LRS relative spectra are compared in §4.7.
The relative-spectrum functor and base-change universal property in the LRS comparison
are [Stacks §27.4, 01LQ](https://stacks.math.columbia.edu/tag/01LQ); the native construction
here uses the explicit pointwise formula above for arbitrary functor bases.
*Needs:* §§0.1, 2.1–2.2, 2.3; commutative algebra objects, algebra homomorphisms, Yoneda,
`Functor.relativelyRepresentable` and general presheaf limits. No open-subfunctor or
LRS-scheme input.

**Checks.**
- For `F = ∗`, `Module F ≌ ModuleCat R`, and the affine morphisms to `F` are exactly the
  functors `h_A` of `R`-algebras.

### 2.7 Finiteness conditions for algebras and affine morphisms **[medium]**

For a quasi-coherent commutative algebra `𝒜` over `F` (§2.6), define the following pointwise
conditions for every test algebra `A` and `x ∈ F(A)`:

| Condition on `𝒜` | Algebraic condition on `𝒜_x` over `A` |
|---|---|
| Finite type as an algebra | `Algebra.FiniteType A 𝒜_x`: finitely many algebra generators |
| Finite presentation as an algebra | `Algebra.FinitePresentation A 𝒜_x`: finitely many algebra generators and relations |
| Finite as a module | `Module.Finite A 𝒜_x`: finitely many generators of the underlying module |

Use Mathlib's algebraic definitions, as in
[Stacks 00F2](https://stacks.math.columbia.edu/tag/00F2). Finite type as an algebra and finite
as a module are different predicates. Also record finite presentation of the underlying
module as the condition of §2.4, separately from finite presentation as an algebra.

Prove that each of these conditions reduces, under the affine equivalence, to the stated
condition on an ordinary algebra. Establish stability under arbitrary base change and
pullback, Zariski locality and faithfully flat descent. Use algebraic descent of module
finiteness for the underlying-module conditions, and
[Stacks 05N4](https://stacks.math.columbia.edu/tag/05N4) for the algebra conditions. Deduce
fpqc locality on `F` and restrict the descent equivalences of §2.6 accordingly. Prove finite
presentation as an algebra implies finite type, and finiteness as a module implies finite
type as an algebra. No Noetherian hypothesis is imposed in these definitions or descent
statements; the later locally Noetherian consequences belong to §3.7.

The native dictionary with geometric finiteness conditions is developed in §3.7,
after those conditions are defined. Here keep the algebraic and underlying-module
predicates distinct without using locally representable functors or geometric morphism
properties.
*Needs:* §§0.1, 2.2, 2.3–2.4, 2.6; Mathlib `Algebra.FiniteType`,
`Algebra.FinitePresentation`, `Module.Finite`, `Module.FinitePresentation`, polynomial
presentations, quotients and algebraic faithfully flat descent.

**Checks.**
- For nonzero `A`, `A[t]` is finitely presented as an `A`-algebra but not finite as an
  `A`-module.
- For `A = k[x_i | i ∈ ℕ]` and `I = (x_i | i ∈ ℕ)`, `A/I` is module-finite and a finite-type
  `A`-algebra, but is neither finitely presented as an `A`-module nor as an `A`-algebra.
- `A[t]/(t^n)` for `n ≥ 1` is finite free as an `A`-module with basis
  `1, t, …, t^(n-1)`, and finitely presented as an `A`-algebra.

## Layer 3: open and closed subfunctors and FOP schemes

Fix a presheaf `F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u` and a subfunctor `G : Subfunctor F`.
For `A`, an ideal `I ⊆ A`, and `φ : A ⟶ B`, write `φ_* I` for the ideal of `B` generated by
`φ(I)`.

### 3.1 The affine subfunctors `V(I)` and `D(I)` **[easy]**

```lean
def TauCeti.FunctorOfPoints.closedSubfunctor (A : CommAlgCat.{u} R) (I : Ideal A) :
    Subfunctor (yoneda.obj (op A)) -- B ↦ {φ : A ⟶ B | ∀ a ∈ I, φ a = 0}
def TauCeti.FunctorOfPoints.openSubfunctor (A : CommAlgCat.{u} R) (I : Ideal A) :
    Subfunctor (yoneda.obj (op A)) -- B ↦ {φ : A ⟶ B | Ideal.map φ I = ⊤}
```

stated on `(CommAlgCat R)ᵒᵖ` through `yoneda.obj (op A)`. Prove:

- `closedSubfunctor_iso`: `V(I)` is represented by `A ⧸ I`, by the universal property of
  the quotient ring, compatibly with its inclusion into `h_A`.
- For `I = (f)`, `D(I)` is represented by `A[1/f]`, by the universal property of localization.
  For arbitrary `I`, cover `D(I)` by the principal subfunctors `D(f)` for `f ∈ I`.
- Lattice laws: `V(I) ⊓ V(J) = V(I ⊔ J)`; the presheaf union `V(I) ∪ V(J)` is contained in
  `V(I ⊓ J) ⊆ V(I * J)` and is in general not closed, even after Zariski sheafification, and
  the join of `V(I)` and `V(J)` among closed subfunctors is `V(I ⊓ J)`; `D(I) ⊓ D(J) = D(I * J)`, `D(I ⊔ J)` is the Zariski-sheaf union of
  `D(I)` and `D(J)`, `D(⊤) = ⊤`, `V(⊤) = ⊥` on nonzero `B`, `D(I) = D(J)` iff
  `I.radical = J.radical` (`openSubfunctor_eq_iff`), whereas `V(I) = V(J)` iff `I = J`
  (`closedSubfunctor_eq_iff`).
- Base change: for `ψ : A ⟶ A'`, the pullback of `V(I)` (resp. `D(I)`) along
  `yoneda.map ψ.op` is `V(ψ_* I)` (resp. `D(ψ_* I)`).

For the affine functorial open and closed constructions, see
[Strickland §2.3](https://arxiv.org/pdf/math/0011121).
*Needs:* §0.1; Mathlib `Ideal.map`, radicals, quotients and localization.
**Checks.**
- On `k[x, y]`, the quotient point `k[x,y] → k[x,y]/(xy)` lies in `V(xy)` but in neither
  `V(x)` nor `V(y)`, and not Zariski-locally either: after localizing at the origin neither
  `x` nor `y` becomes zero. The join among closed subfunctors is the scheme-theoretic union; the pointwise union need not be closed.
- `D(x) = D(x²)` but `V(x) ≠ V(x²)` on `k[x]`: open subfunctors see radicals, closed ones do
  not.
- `D(I)` for `I = (2, x) ⊆ ℤ[x]` is not representable by an algebra; prove this from the
  algebraic gluing of sections,
  independently of LRS-schemes. It is covered by `D(2)` and `D(x)`.

### 3.2 Open and closed subfunctors of a general functor **[easy]**

```lean
def TauCeti.FunctorOfPoints.IsOpenSubfunctor {F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u}
    (G : Subfunctor F) : Prop :=
  ∀ (A : CommAlgCat.{u} R) (x : F.obj (op (op A))), ∃ I : Ideal A,
    ∀ (B : CommAlgCat.{u} R) (φ : A ⟶ B), F.map φ.op.op x ∈ G.obj (op (op B)) ↔ Ideal.map φ.hom.toRingHom I = ⊤
def TauCeti.FunctorOfPoints.IsClosedSubfunctor … -- same with `∀ a ∈ I, φ a = 0`
```

(Demazure–Gabriel I.1.3.6, I.2.4.1; Jantzen I.1.7, I.1.12). Prove from the algebraic
formulas that these conditions are stable under pullback, finite intersections and composition;
that open and closed subfunctors of a Zariski sheaf are sheaves; and that the Zariski-sheaf
union of open subfunctors is open. An open immersion of functors is a componentwise injective
map whose image is an open subfunctor; define closed immersions analogously. Define a family
of open subfunctors to be Zariski-jointly surjective when every point belongs to its members
after a principal-localization cover of its test algebra. This is `JointlySurjectiveZariski`.
The definition uses only the algebraic Zariski topology,
including its empty cover at the zero algebra.

The pullback of an open subfunctor to `h_A` is `D(I)`, which need not be representable by an
algebra. Its definition is the algebraic `D(I)` pullback condition. Relative representability
in the affine site describes the closed case: its pullbacks are the functors `h_(A/I)` with their
quotient maps. The comparison of the open case with Mathlib's `IsOpenImmersion.presheaf` on
all LRS-schemes belongs to §4.3.
*Needs:* §§0.1, 3.1; Mathlib `Subfunctor`, general sheaf APIs and
`Functor.relativelyRepresentable` for the closed case. No LRS-scheme input.

**Checks.**
- For nonzero `R`, the subfunctor `A ↦ Aˣ` of `A ↦ A` is open (`I = (t)` at the universal point); the subfunctor
  `A ↦ {0}` is closed; the subfunctor `A ↦ nilradical A` is neither (it is not of the form
  `V(I)` or `D(I)` at the universal point `t`).
- For the algebraic idempotent functor `F = h_(R × R)`, the component subfunctors with
  values `0` and `1` are open and closed; their union covers after Zariski sheafification.

### 3.3 FOP schemes: locally representable functors **[easy]**

Define FOP schemes over `R` intrinsically as follows. A functor `F` is a FOP scheme when
it is a sheaf for §0.1's algebraically defined Zariski topology and has an open affine cover
in the sense of §3.2. Neither the definition nor the category of these objects uses LRS
schemes or their points functor.

```lean
/-- `F` is a Zariski sheaf with an open cover by representable subfunctors. -/
structure TauCeti.FunctorOfPoints.IsLocallyRepresentable
    (F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) : Prop where
  isSheaf : Presheaf.IsSheaf (CommAlgCat.zariskiTopology R) F
  exists_cover : ∃ (ι : Type u) (U : ι → Subfunctor F),
    (∀ i, IsOpenSubfunctor (U i)) ∧ (∀ i, (U i).toFunctor.IsRepresentable) ∧
      JointlySurjectiveZariski U
```

with `JointlySurjectiveZariski` the algebraic covering condition of §3.2. The representable
pieces are the functors `h_A` of `R`-algebras; no LRS-scheme is used. This is
Demazure–Gabriel I.1.3.11 and Eisenbud–Harris Theorem VI-14. Define the full subcategory

```lean
abbrev TauCeti.FunctorOfPoints.LocallyRepresentable (R : Type u) [CommRing R] :=
  ObjectProperty.FullSubcategory fun F : Sheaf (CommAlgCat.zariskiTopology R) (Type u) =>
    IsLocallyRepresentable F.obj
```
*Needs:* §§0.1, 3.2; Mathlib `Presheaf.IsSheaf`, `Functor.IsRepresentable`,
`ObjectProperty.FullSubcategory`.

This full subcategory is the category of FOP schemes over `R`. Its morphisms are natural
transformations, its affine charts are `h_A`, and its identity and composition are inherited
from the functor category. The predicate `IsLocallyRepresentable` and the bundled category
`LocallyRepresentable R` thus supply both ways of using the term. Develop scheme theory
on these objects directly: fibre products, gluing, underlying spaces, local rings, geometric
morphism properties, modules and infinitesimal and valuative constructions are intrinsic.
The LRS equivalence of §4.4 compares two independently defined theories and is not used to
supply a FOP-scheme construction or its foundational proof.

**Absolute FOP schemes.** Construct the algebraic equivalence
`CommAlgCat.intEquiv : CommAlgCat.{u} (ULift.{u} ℤ) ≌ CommRingCat.{u}` and transport the
algebraic Zariski topology to `CommRingCat.{u}ᵒᵖ`. Define `LocallyRepresentableAbsolute` by
transporting the relative FOP-scheme category at `ULift.{u} ℤ`; no terminal LRS-scheme is used.
This gives the absolute FOP theory without duplicating the definition above.
*Needs:* §0.1 and the algebraic equivalence of the absolute test categories.

### 3.4 Closed subfunctors and quotient algebras **[medium]**

Combine §3.2 with the relative spectrum equivalence of §2.6: closed immersions are precisely
the affine morphisms whose algebra is a quotient of `𝒪`. Prove their algebras are finite as
modules. The quotient algebra is of finite presentation iff the defining ideal is locally
finitely generated, using §2.4 and the algebraic quotient criterion. The identification
with geometric finite-presentation morphisms follows in §3.7.
For affine closed subfunctors and their quotient algebras, see
[Strickland §2.3](https://arxiv.org/pdf/math/0011121); the geometric comparison is §4.3.
*Needs:* §§2.4, 2.6–2.7, 3.1–3.2; quotient algebras and ideals. No LRS-scheme input.

### 3.5 Native closure properties and topological realization **[hard]**

**Functorial constructions.**
Prove directly, using affine charts, localization covers and sheaf gluing, that FOP schemes
are closed under fibre products, open and closed subfunctors,
disjoint unions and Zariski gluing. Prove every `h_A` locally representable. Construct base
change along `R → R'` on test algebras. Use the algebraic construction of affine fibre products
by tensor products. These closure proofs use affine algebra and sheaf gluing. Name
the affine case `isLocallyRepresentable_of_isRepresentable` and the fibre-product case
`isLocallyRepresentable_pullback`.

**Functorial geometric properties.** Define a FOP scheme to be quasi-compact when every
open affine cover has a finite subcover; prove equivalence with admitting a finite affine
open cover, using the algebraic quasi-compactness of affine spectra. Define a morphism to
be quasi-compact when its pullback along every affine open chart of the target has
quasi-compact source. Prove equivalence with testing every map from an affine functor.
Define locally Noetherian by Noetherian affine charts, separatedness by the diagonal being
a closed immersion, and quasi-separatedness by quasi-compactness of the diagonal. Prove
independence of charts and the criterion for quasi-separatedness by intersections of
affine source charts over a common affine target chart. Prove
quasi-compactness, quasi-separatedness and separatedness stable under arbitrary base change
and composition. These definitions use functors and affine algebra before an underlying
space is constructed.

**Associated spaces and local algebra.** For a FOP scheme `F`, glue the spaces
`PrimeSpectrum A` of an affine open atlas along the open overlaps of §3.2, refining overlaps
by principal affine charts where necessary. Construct the overlap identifications from
localization and Yoneda, and verify their cocycle condition. Prove independence of the
atlas, functoriality of the resulting space `|F|`, and an order isomorphism between open
subfunctors of `F` and open subsets of `|F|`. Identify the preceding quasi-compactness
definitions with topological quasi-compactness and quasi-compact inverse images of
quasi-compact open sets. At a point represented by a prime `p` of a chart algebra `A`,
define its local ring as `A_p` and its residue field as `κ(p)`; prove the canonical
identifications on changing charts and their compatibility with morphisms. This uses
prime spectra as topological spaces and localization of rings, without constructing an
LRS structure sheaf or passing through the equivalence of §4.4.

Define universal closedness by closedness of the underlying map after every base change
of FOP schemes. The finiteness conditions on general morphisms and properness are defined
in §3.6. All these are native definitions. Comparison of the associated spaces, local rings,
residue fields and geometric properties with their LRS counterparts belongs to §4.4.
For prime spectra and the functorial/nonaffine descriptions, see
[Strickland §§2.4, 3](https://arxiv.org/pdf/math/0011121). The LRS gluing comparison is
[Stacks §26.14, 01JA](https://stacks.math.columbia.edu/tag/01JA).
*Needs:* §§0.1, 3.1–3.2, 3.3; Mathlib commutative algebra, tensor products, prime spectra,
topological gluing and general sheaf APIs. No LRS-scheme input.

**Checks.**
- `A ↦ {idempotents of A}` is `h_(R × R)`, the sheaf coproduct of two copies of `h_R`.
- The presheaf quotient `A ↦ Aˣ / μ₂(A)` maps injectively to the square units. The unit `2`
  over `ℚ` enters this image after `ℚ → ℚ(√2)`, so matching quotient classes need not descend.
  Its fppf sheafification is `𝔾_m`.
- The presheaf `A ↦ {projective rank-one A-modules}/≅` has terminal Zariski sheafification.

### 3.6 Locally finite type and locally finitely presented morphisms **[hard]**

Treat arbitrary morphisms `f : F ⟶ G` of FOP schemes; neither source nor target nor `f`
is required to be affine. Define locally of finite type (LFT) and locally of finite
presentation (LFP) by affine charts. Explicitly, for every `h_A ⟶ G`, require an open affine
cover of `F ×_G h_A` by functors `h_(B_j)` with the maps `A → B_j` of finite type or finite
presentation, respectively. The cover need not be finite. Prove equivalence with checking
suitable affine open atlases on source and target, and independence of the charts.

Establish locality on source and target, stability under composition and arbitrary base
change, and agreement with the usual algebraic conditions for an affine morphism. Define
finite type as LFT plus quasi-compactness; define finite presentation as LFP plus
quasi-compactness and quasi-separatedness. Define proper as separated, finite type and
universally closed, using §3.5. None of these definitions uses an LRS carrier.

**Filtered-colimit characterization.** Define a relative filtered-colimit predicate on an
arbitrary natural transformation `α : F ⟶ G` of functors of test algebras. For every small
filtered diagram `(A_i)` of `R`-algebras whose colimit `A` is in the chosen universe, require
the canonical map of sets

`colim_i F(A_i) → F(A) ×_{G(A)} colim_i G(A_i)`

to be bijective. Equivalently the naturality square, with the colimits in the left column
and evaluations at `A` in the right column, is cartesian. Prove equivalence with requiring
that every base change `F ×_G h_B`, viewed as a functor of `B`-algebras, preserve filtered
colimits. This is a relative condition: it is not the requirement that `F` and `G` both
preserve filtered colimits.

Prove that for morphisms of FOP schemes this predicate is equivalent to the affine-chart
LFP definition, including nonaffine morphisms. In particular, for `F → h_R` it becomes the
bijection `colim_i F(A_i) ≅ F(colim_i A_i)`. The affine starting point is that an `A`-algebra
`B` is finitely presented iff `Hom_(A-alg)(B, -)` preserves filtered colimits. Extend this
algebraic characterization to FOP schemes by principal-localization refinements, finite
algebraic data and sheaf gluing. Prove both existence at some stage and equality at a later
stage. The standard LRS comparison statements are
[Stacks Proposition 32.6.1, 01ZC](https://stacks.math.columbia.edu/tag/01ZC) and the relative formulation
[049I](https://stacks.math.columbia.edu/tag/049I). The native argument uses the affine
algebraic criterion and gluing as its proof inputs.
*Needs:* §§0.1, 2.7, 3.2–3.3, 3.5; algebraic finite type and finite presentation,
filtered colimits of algebras and sets, their universal properties, localization and
finite gluing. No LRS-scheme input.

**Checks.**
- An infinite disjoint union of copies of `h_R`, with `R` nonzero, is LFP over `h_R` but
  not quasi-compact and hence not of finite presentation. The colimit criterion detects LFP.
- For `B = R[t_i | i ∈ ℕ]` and `R` nonzero, `h_B → h_R` is not LFP. The identity of `h_B`
  is LFP and satisfies the relative cartesian-square criterion, even though `h_B` does not
  preserve filtered colimits of `R`-algebras. This tests the relative formulation.
- On affines, a point of `h_B(colim_i A_i)` for finitely presented `B` is determined by
  finitely many generators and relations at some stage, with equality witnessed eventually.

### 3.7 Geometric consequences of module and algebra theory **[hard]**

For locally representable functors, deduce the following from the earlier intrinsic module
and algebra theory, using the affine charts and underlying spaces of §§3.3, 3.5:

- Construct kernels and the abelian category structure by Zariski descent from affine charts;
  localization is flat, so the local kernels glue. Kernels are not generally pointwise on
  all test algebras. Apply §2.4's finiteness results to extensions in this abelian category.
- Compute global sections as the limit over a small affine atlas and affine refinements of
  its overlaps, and prove independence of those choices.
- Test module and algebra finiteness conditions on an affine open atlas. Over a locally
  Noetherian functor, finite-type and finitely presented modules coincide, as do finite-type
  and finitely presented algebras. Prove local constancy of vector-bundle rank on the native
  underlying space.
- Prove that a FOP scheme locally of finite type over a locally Noetherian FOP scheme is
  locally Noetherian, by the algebraic Hilbert basis theorem on affine charts.
- Under §2.6's relative spectrum equivalence, finite-type algebras correspond to affine
  morphisms of finite type, and finitely presented algebras to affine morphisms of finite
  presentation, using the geometric definitions in §3.6. Define a finite morphism to be an
  affine morphism whose algebra is finite as a module on affine test objects. Prove the
  equivalence with the pointwise module-finiteness predicate of §2.7.
- For a closed immersion, use §3.4 to prove finite presentation of the morphism iff its
  defining ideal is locally finitely generated.

These native statements use no LRS-scheme theory.
The corresponding quasi-coherent-sheaf statements are described in
[Stacks §26.24, 01LA](https://stacks.math.columbia.edu/tag/01LA); the native statements
here follow from module theory on affine charts and descent.
*Needs:* §§2.1–2.7, 3.3–3.6; algebraic localization, descent and Noetherian algebra.

## Layer 4: the bridge to the ringed space definition

### 4.1 The LRS points functor **[easy]**

**LRS comparison.** This functor is not used to define the affine sites or native objects.

```lean
noncomputable def TauCeti.CommAlgCat.pointsFunctor :
    Over (Spec (CommRingCat.of R)) ⥤ ((CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) :=
  yoneda ⋙ (Functor.whiskeringLeft _ _ _).obj (algSpec (CommRingCat.of R)).op
```

`(pointsFunctor X).obj (op (op A))` is `algSpec A ⟶ X`, the morphisms `Spec A ⟶ X` over `Spec R`.
Compare flat epimorphisms of finite presentation with affine open immersions
([Stacks 025G](https://stacks.math.columbia.edu/tag/025G)); this comparison is not an input
to §0.1. First prove that the algebraic topologies of §0.1 equal the topologies induced along `algSpec`
from Mathlib's Zariski, fppf and fpqc topologies. For fppf, also prove equality with Tau Ceti's
existing `fppfTopology`. These equalities, `isContinuous_algSpec` and `isCoverDense_algSpec`
are comparison theorems. Name the topology equalities `zariskiTopology_eq_induced`,
`fpqcTopology_eq_induced` and `fppfTopologyAlgebraic_eq`, respectively, for the Zariski,
fpqc and existing affine fppf comparisons. Prove: each `pointsFunctor X` is a sheaf for `zariskiTopology`,
`fppfTopologyAlgebraic` and
`fpqcTopology` (from subcanonicity of Mathlib's topologies and `isContinuous_algSpec`);
`pointsFunctorUliftIso : pointsFunctor X ⋙ uliftFunctor ≅ (pointsSheaf X).obj`, which is
`Iso.refl` by Tau Ceti's `pointsSheaf_obj`;
`pointsFunctor_full`, `pointsFunctor_faithful` (a morphism of LRS-schemes over `Spec R` is
determined by, and can be glued from, its restrictions to affine opens; Mathlib
`Scheme.Cover`, `Scheme.Hom.ext` on covers); `pointsFunctor` preserves limits (limits in
`Over (Spec R)` go to pointwise limits). For `X = algSpec B`, `pointsFunctor (algSpec B) ≅
yoneda.obj (op B)` naturally in `B`, so `(pointsFunctor (algSpec B)).obj (op (op A)) ≃ (B →ₐ[R] A)`
(`pointsFunctorAlgSpecIso`); its pointwise equivalence is Tau Ceti's existing
`algSpecHomEquivAlgHom` (`AlgebraicGeometry/Scheme/SpecOver.lean`). For a commutative Hopf algebra `H`,
compose with `HopfAlgebra.pointsPresheaf` to identify the type-valued points of `Spec H` with
the carrier of Tau Ceti's convolution points (`pointsFunctorHopfIso`).

The comparison between LRS-schemes and their functors on rings is described in
[Strickland §3](https://arxiv.org/pdf/math/0011121).
*Needs:* §0.1; Mathlib `algSpec`, `Over`, `yoneda`; Tau Ceti `pointsSheaf`,
`HopfAlgebra.pointsPresheaf`.

**Checks.**
- `(pointsFunctor (𝔸(Fin n; Spec R))).obj (op (op A)) ≃ (Fin n → A)` naturally (Mathlib
  `AffineSpace.homOverEquiv`).
- The empty LRS-scheme has no points over any nonzero `A`, and one point over the zero algebra.
- For `X = Spec R ⊔ Spec R`, `X(A)` is the set of idempotents of `A`, not a two-element set:
  if `R ≠ 0` has no nontrivial idempotents, `X(R × R)` has four elements, while `X(0)` has
  one.

### 4.2 Restriction to affines is an equivalence of sheaf categories **[medium]**

**LRS comparison.** These equivalences are not used in native definitions or proofs.

Let `ι_R := algSpec (CommRingCat.of R)`. Prove

```lean
noncomputable def TauCeti.CommAlgCat.zariskiSheafEquiv (R : Type u) [CommRing R] :
    Sheaf (Scheme.zariskiTopology.over (Spec (CommRingCat.of R))) (Type u) ≌
      Sheaf (zariskiTopology R) (Type u)
```

whose functor is restriction along `ι_R` (Mathlib's `Functor.sheafPushforwardContinuous`)
and whose inverse sends `F` to `X ↦ lim_{U ∈ X.affineOpens} F(Γ(X, U))`, the limit taken over the
small poset of affine opens of `X`. State the same for `fpqcTopology` and `fppfTopologyAlgebraic`
(`fpqcSheafEquiv`, `fppfSheafEquiv`). The explicit inverse above is the construction: its
limits use the small affine-open index category, rather than all structured arrows of the
large affine site. Prove that `zariskiSheafEquiv.functor` applied to the
Yoneda sheaf of `X` is `pointsFunctor X` (`zariskiSheafEquiv_yoneda`).
The dense-subsite comparison framework is
[Mathlib `CategoryTheory/Sites/DenseSubsite/SheafEquiv.lean`](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/CategoryTheory/Sites/DenseSubsite/SheafEquiv.lean).
Here the small affine-open inverse supplies the required construction at the stated universes.
*Needs:* §§0.1, 4.1; Mathlib `Functor.sheafPushforwardContinuous`, `Scheme.affineOpens`.

**Checks.**
- The image of the Yoneda sheaf of `𝔸¹_R` has `A`-points `A`, and that of the open subscheme
  `𝔾_m ⊆ 𝔸¹_R` has `A`-points `Aˣ`.
- For `X` non-quasi-compact (an infinite disjoint union of `Spec R` with `R` nonzero), the limit formula is an
  infinite product and agrees with `X ⟶ X'` computed in `Scheme`.

### 4.3 The dictionary with Mathlib immersions **[medium]**

**LRS comparison.** Native open/closed immersions and covering families are already defined
in §3.2. Compare open immersions after the passage to presheaves on LRS-schemes of §4.2.
When passing from sheaves over `Spec R` to all LRS-schemes, use the total sheaf
`T ↦ Σ (g : T ⟶ Spec R), F̃(Over.mk g)` with its projection to `yoneda.obj (Spec R)`;
this retains the structure morphism over the base.

For `X : Over (Spec R)`:

- `opensEquivOpenSubfunctor : X.left.Opens ≃o {G : Subfunctor (pointsFunctor X) // IsOpenSubfunctor G}`,
  `U ↦ (x ↦ x factors through U)`. The order isomorphism sends unions to Zariski-sheaf unions.
- `idealSheafEquivClosedSubfunctor : X.left.IdealSheafData ≃o
  {G : Subfunctor (pointsFunctor X) // IsClosedSubfunctor G}ᵒᵈ`,
  `I ↦ (x ↦ x factors through I.subschemeι)`.
- `IsOpenImmersion.iff_pointsFunctor`: for `f : Y ⟶ X` over `Spec R`, `f` is an open immersion
  iff `pointsFunctor.map f` is componentwise injective with image an open subfunctor; the same for
  `IsClosedImmersion` and closed subfunctors (`IsClosedImmersion.iff_pointsFunctor`). In an
  isomorphism formulation, the composite
  of the isomorphism with the subfunctor inclusion must equal `pointsFunctor.map f`;
  an abstract isomorphism of its source with a subfunctor is insufficient.
- **Open covers.** A family `U : ι → X.left.Opens` covers `X` iff the corresponding open
  subfunctors are *Zariski-jointly surjective*: for every `x ∈ X(A)` there is a standard
  cover `A ⟶ A_{f j}` such that each restriction of `x` lies in some `U i`
  (`iSup_eq_top_iff_jointlySurjective`). Over a field-valued point this is pointwise
  surjectivity; over a general `A` it is not (check below).

For the functorial open/closed descriptions and their scheme comparison, see
[Strickland §§2.3, 3](https://arxiv.org/pdf/math/0011121).
*Needs:* §§3.1–3.2, 4.1–4.2; Mathlib `Scheme.Opens`, `IdealSheafData`, `IsOpenImmersion`,
`IsClosedImmersion`; Tau Ceti `Immersion` (`Morphisms/`).

**Checks.**
- `ℙ¹` is covered by the charts `U₀, U₁` (§7.3). For `A = k[x]`, the `A`-point given by the
  quotient `A² ↠ A`, `e₀ ↦ x`, `e₁ ↦ 1 − x` lies in neither `U₀(A)` nor `U₁(A)`, since neither
  `x` nor `1 − x` is a unit; its restrictions to `A_x` and `A_{1−x}`, which cover `A`, lie in
  `U₀` and `U₁`. Pointwise surjectivity on `A`-points fails; Zariski-local surjectivity holds.
- The closed subfunctor of `𝔸¹` given by `V(t²)` is not reduced and differs from `V(t)`;
  the dictionary is with ideal sheaves, not closed subsets.

**Affine comparison formulas.** Identify `V(I)` with the LRS quotient closed immersion and
`D(I)` with the open subset complementary to `PrimeSpectrum.zeroLocus I`.
*Comparison needs:* §4.1; Mathlib `PrimeSpectrum.zeroLocus`, `Scheme.Opens` and
`IsClosedImmersion.spec_of_surjective` for the identification with the corresponding open
and closed LRS-subschemes. These identifications are separate theorems.


### 4.4 LRS-schemes and FOP schemes are equivalent **[medium]**

**LRS comparison.** This equivalence is not used to construct native objects or establish
their closure properties.

```lean
noncomputable def TauCeti.FunctorOfPoints.schemeEquiv (R : Type u) [CommRing R] :
    Over (Spec (CommRingCat.of R)) ≌ LocallyRepresentable R
```

whose functor is `pointsFunctor` (with §4.1's sheaf property and
`pointsFunctor_isLocallyRepresentable`) and whose inverse assigns a
representing LRS-scheme. Proof: full faithfulness is §4.1. Essential surjectivity: transport `F`
along `zariskiSheafEquiv.inverse` (§4.2) to a Zariski sheaf on `Over (Spec R)`, pass to all
LRS-schemes using the total-sheaf construction of §4.3, retaining its projection to
`yoneda.obj (Spec R)`. Check that the open representable subfunctors give morphisms satisfying
`IsOpenImmersion.presheaf` (§4.3) that are jointly locally surjective
(§4.3), and apply `Scheme.LocalRepresentability.isRepresentable`
([Stacks Lemma 26.15.4, 01JJ](https://stacks.math.columbia.edu/tag/01JJ)). Record
`schemeEquiv_functor_obj`, `schemeEquiv_inverse_obj_iso`, and the characterization
`isLocallyRepresentable_iff : IsLocallyRepresentable F ↔ ∃ X, Nonempty (pointsFunctor X ≅ F)`.
*Needs:* §§3.2–3.3, 4.1–4.3; Mathlib `LocalRepresentability.isRepresentable`.

**LRS comparison.** Under §4.4, identify fibre products, open/closed subfunctors, gluing,
disjoint unions, base change, underlying spaces, local rings, residue fields and the morphism
properties above with their LRS counterparts. Identify the open-subfunctor correspondence
of §3.5 with §4.3's dictionary. Affine functors correspond exactly to affine LRS-schemes.
*Comparison needs:* §§3.5–3.6, 4.1, 4.3 and the equivalence above; Mathlib LRS-scheme limits, morphism properties and `IsAffine`.


### 4.5 The absolute comparison and `CommRingCat` **[easy]**

**LRS comparison.** Use the absolute FOP category defined in §3.3. Construct
`overSpecIntEquiv : Over (Spec (CommRingCat.of (ULift.{u} ℤ))) ≌ Scheme.{u}`
from Mathlib's `specULiftZIsTerminal`, and compose with the relative comparison of §4.4:

```lean
noncomputable def TauCeti.FunctorOfPoints.schemeEquivAbsolute :
    Scheme.{u} ≌ LocallyRepresentableAbsolute
```

The absolute FOP category and its topology already exist independently; the terminal-object
argument is needed only for this LRS comparison.
The terminal-spectrum supplier is
[Mathlib `AlgebraicGeometry/Limits.lean`, `specULiftZIsTerminal`](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/AlgebraicGeometry/Limits.lean).
*Needs:* §§3.3, 4.4; Mathlib `specULiftZIsTerminal` and LRS slice-category equivalences.

### 4.6 Comparison with presheaves on all LRS-schemes **[easy]**

**LRS comparison.**

Tau Ceti's algebraic spaces are presheaves on `Scheme.{u}` (`SchemePresheaf`). Prove that
restriction along `Scheme.Spec` composed with §4.5 sends `yoneda.obj X` to the absolute points
functor of `X`, and that a Zariski sheaf `F` on `Scheme.{u}` is representable iff its
restriction to affine test objects is locally representable. This is the statement that
lets results proved on `(CommRingCat)ᵒᵖ` be read on `SchemePresheaf`.
The representability input is
[Stacks Lemma 26.15.4, 01JJ](https://stacks.math.columbia.edu/tag/01JJ), through the
equivalences of §§4.2, 4.4–4.5.
*Needs:* §§4.2, 4.4, 4.5; Tau Ceti `SchemePresheaf` (`AlgebraicGeometry/AlgebraicSpace/Basic.lean`);
Mathlib `Scheme.Spec`.

### 4.7 Comparison with quasi-coherent sheaves **[hard]**

**LRS comparison.** This is not a proof input for §2.3.

For `X : Over (Spec R)`, construct the equivalence between point-indexed modules and
quasi-coherent sheaves ([Strickland §3, Proposition 3.3](https://arxiv.org/pdf/math/0011121)):

```lean
noncomputable def TauCeti.FunctorOfPoints.moduleEquivQuasicoherent (X : Over (Spec (CommRingCat.of R))) :
    Module (pointsFunctor X) ≌ TauCeti.AlgebraicGeometry.QuasicoherentSheaf X.left
```

Inverse direction: `E ↦ (x ↦ Γ(Spec A, x^* E))`, with
`baseChange` from `tildeFunctorCompPullbackIso` and `QuasicoherentSheaf.pullbackComp`.
Forward direction: restrict to the affine opens of `X` (each an `A`-point), apply §2.2 there
to get `tilde` modules, and glue with Tau Ceti's `Modules/Gluing.lean`. Prove compatibility
with pullback along morphisms of LRS-schemes, with tensor products, and with `𝒪`, and
`moduleEquivQuasicoherent_bigPresheaf`: the affine restriction of the big-site module
construction of SchemeAndStackFoundations §2.9 recovers the presheaf of §2.1.
Construct the natural comparison as part of this target, using that supplier once.
No big-site module API absent from the pin is assumed to exist in Tau Ceti. The big-site
comparison uses SchemeAndStackFoundations §2.9's `bigSheaf_fullyFaithful`; no separate
big-site structure sheaf carrier is introduced here.
*Needs:* §§2.1–2.2, 4.1; Mathlib `tildeEquiv`; Tau Ceti `QuasicoherentSheaf`,
`Modules/Quasicoherent/Affine.lean`, `Modules/Gluing.lean`;
SchemeAndStackFoundations §2.9 for the big-site comparison.

**Further LRS comparisons.** Identify the native descent equivalences with scheme-level
fpqc descent, including SchemeAndStackFoundations §1.1's `qcoh_fpqc_descent`. Identify
finite-type and finitely presented modules with quasi-coherent sheaves locally of finite
type and locally of finite presentation, and finite locally free modules with the traditional
vector bundles. Compare the group of classes of invertible modules with `LineBundleClass`.
Compare relative spectra, pullback and affine descent with
`CategoryTheory.CommMon.relativeSpec`, `TauCeti.AlgebraicGeometry.relativeSpec` and
`TauCeti.DescentDatum.exists_isAffine_baseChange_hom_isIso`. These comparisons use the already
constructed native objects; they do not supply the native definitions or descent proofs.
*Comparison needs:* the native module, algebra and finiteness sections; Mathlib
`SheafOfModules.IsLocallyFree`, Tau Ceti `LineBundleClass`, LRS relative spectra and affine
descent, SchemeAndStackFoundations §1.1, and AlgebraicVectorBundles (Scope and ownership
and Exact supplier contracts).

**Geometric LRS comparisons.** Under §4.4 and the module equivalence above, identify the geometric module consequences with the
traditional quasi-coherent-sheaf results, and identify the algebra finiteness dictionary with
finite, finite-type and finitely presented affine LRS morphisms. Preserve the distinction
between finite generation as an algebra and finiteness as a module, and between local
finiteness and generation by global sections.
*Comparison needs:* §§3.7, 4.4 and the module equivalence above; LRS morphism predicates
and their affine algebra criteria.


## Layer 5: The infinitesimal theory

### 5.1 Tangent spaces via dual numbers **[medium]**

For a presheaf `F`, `A : CommAlgCat R` and `x : F(A)`, define

```lean
def TauCeti.FunctorOfPoints.tangentSpace (F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u)
    {A : CommAlgCat.{u} R} (x : F.obj (op (op A))) : Type u :=
  {v : F.obj (op (op (CommAlgCat.of R (DualNumber A)))) // F.map (fstHom A).op.op v = x}
```

and the differential `tangentMap (α : F ⟶ G) x : tangentSpace F x → tangentSpace G (α.app _ x)`
with functoriality. Prove:

- **Affine case.** For `F = yoneda.obj (op B)`, `x : B →ₐ[R] A`,
  `tangentSpace F x ≃ Derivation R B A` with `A` a `B`-module through `x`
  (`tangentSpaceCorepresentableEquiv`); hence ≃ `(Ω[B⁄R] →ₗ[B] A)` by Mathlib's
  `KaehlerDifferential` universal property. Use the equivalence to define the `A`-module
  structure in the affine case.
- **Intrinsic module structure.** Call a Zariski sheaf `F` *infinitesimally linear*
  (`IsInfinitesimallyLinear F`) if for every `A` and all finite free `A`-modules `M`, `N`, it
  sends the square `A ⊕ (M × N) = (A ⊕ M) ×_A (A ⊕ N)` of trivial square-zero extensions
  (Mathlib's `TrivSqZeroExt`) to a pullback. Writing `A[ε₁, ε₂] = A ⊕ A²`, define addition on
  `tangentSpace F x` via `A[ε₁, ε₂] → A[ε], εᵢ ↦ ε` and scalar action via `ε ↦ aε`; prove these
  give an `A`-module, functorial in `x`. Prove every locally representable `F` is
  infinitesimally linear directly: reduce along an affine open atlas to the affine
  calculation using square-zero extensions. Principal opens lift across nilpotent quotients,
  so the local computations glue using only affine algebra and the native open-subfunctor API.
  Prove the two module structures agree on representables.
- **LRS comparison: sheaf of differentials.** For `X : Over (Spec R)` and `x : Spec A ⟶ X` over `R`,
  `tangentSpace (pointsFunctor X) x ≃ₗ[A] (x^* Ω_{X/R}) ⟶ 𝒪` on `Spec A`, i.e.
  `Hom_A(Γ(Spec A, x^* Ω_{X/R}), A)` (`tangentSpaceEquivDifferentials`), using Tau Ceti's
  sheaf of differentials and `tildeEquiv`.
- **LRS comparison: Zariski tangent space.** For `R = k` a field, `X` any LRS-scheme over `k` and `x` a `k`-rational
  point, `tangentSpace (pointsFunctor X) x ≃ₗ[k] Module.Dual k (CotangentSpace (X.presheaf.stalk x))`
  (`tangentSpaceEquivZariski`; [Stacks Lemma 33.16.5, 0B2E](https://stacks.math.columbia.edu/tag/0B2E)).
*Needs:* §§0.1, 3.2, 3.3, 3.5; Mathlib `DualNumber`, `TrivSqZeroExt`, `Derivation`,
`KaehlerDifferential` and localization.
*Comparison needs:* §§4.1, 4.4, 4.7; Mathlib `CotangentSpace`, `tildeEquiv` and Tau Ceti
`Modules/Differentials/`.

**Checks.**
- `T_0 𝔸¹_k = k`, `T_1 𝔾_m = k`, and `T_1 μ_p = k` over `𝔽_p` while `μ_p(k) = {1}` for a
  reduced `k`; this must agree with ReductiveGroups Layer 2's checks.
- At the origin of the cusp `V(y² − x³)`, the tangent space is `k²`, bigger than the dimension.
- For `x` an `A`-point of `𝔸ⁿ`, `T_x = Aⁿ` with the obvious module structure.
- `T_x` of a closed subfunctor `V(I) ⊆ 𝔸ⁿ` at `x` is the kernel of the Jacobian of generators
  of `I` evaluated at `x`.
- Associativity of the addition uses the case `M = A²`, `N = A` of infinitesimal linearity,
  `A[ε₁, ε₂, ε₃] = A[ε₁, ε₂] ×_A A[ε₃]`; the two-fold square `A[ε] ×_A A[ε]` over a varying
  base does not give it, since over `A' = A[ε₃]` the square `A'[ε] ×_{A'} A'[ε]` has
  `ε₁ε₃ ≠ 0`.

### 5.2 The tangent-bundle functor **[medium]**

Define `tangentFunctor F : A ↦ F(A[ε])` over `F` via `π_A`, directly by precomposition on
test algebras. Prove its fibre is §5.1's tangent space and compute it for affine space.
For locally representable `F`, prove local representability of `tangentFunctor F` by the
algebraic tangent construction on affine charts and localization, independently of LRS-schemes.
**LRS comparison.** For `X` over `Spec R`, prove
`tangentFunctor (pointsFunctor X) ≅ pointsFunctor (T X)` over `pointsFunctor X`, where
`T X = Spec_X Sym(Ω_{X/R})` is Tau Ceti's relative spectrum of the symmetric algebra of the
sheaf of differentials (`tangentBundleIso`). For `X = 𝔸ⁿ_R`, `T X ≅ 𝔸²ⁿ_R`.
The LRS relative-spectrum construction for a symmetric algebra is described in
[Stacks §27.6, 01M1](https://stacks.math.columbia.edu/tag/01M1).
*Needs:* §§3.3, 3.5, 5.1 and the algebraic dual-number functor.
*Comparison needs:* §§4.1, 4.7; Tau Ceti `RelativeSpec/SymmetricAlgebra/`, `Modules/Differentials/`.

### 5.3 Formal smoothness, formal étaleness and formal unramifiedness **[medium]**

For a test algebra `A` and ideal `I`, let `quotientMap A I` be the quotient-algebra arrow.
For a morphism of presheaves `α : F ⟶ G`, define directly
`liftingMap α A I : F(A) → F(A/I) ×_{G(A/I)} G(A)`. Define formal smoothness, formal
unramifiedness and formal étaleness of `α` by surjectivity, injectivity and bijectivity,
respectively, for all square-zero ideals `I ⊆ A`, with native predicates `FormallySmooth`,
`FormallyUnramified` and `FormallyEtale`. The absolute definitions use `G = h_R`.
Prove stability under composition and base change and equivalence with testing all nilpotent
ideals, by induction. For `h_B → h_A` identify these with the corresponding algebraic
formal-morphism properties. Prove formal étaleness equivalent to formal smoothness together
with formal unramifiedness (`formallyEtale_iff`). For FOP schemes establish Zariski
locality, using affine algebra and module gluing on the affine test objects to glue local lifts where required. The
finiteness-enhanced properties are treated in §5.4. No LRS-scheme class is a definition or
proof input.
*Needs:* §§0.1, 3.2, 3.3, 3.5; quotient rings, nilpotent ideals, localization and Mathlib's
algebraic formally smooth, formally unramified and formally étale APIs; §§2.1–2.3 for
module gluing in the native locality argument.

**LRS comparison.** For a morphism `f : X ⟶ Y` of LRS-schemes, prove
`formallySmooth_iff_points`, `formallyUnramified_iff_points`, `formallyEtale_iff_points`, and
their nilpotent variants by applying the native predicates
to `pointsFunctor.map f`. The lifting definitions are the affine forms of
[Stacks 02H0](https://stacks.math.columbia.edu/tag/02H0) and
[02HG](https://stacks.math.columbia.edu/tag/02HG).
*Comparison needs:* §4.1; SchemeAndStackFoundations §4.1 for the LRS smooth/étale classes
and Tau Ceti `Morphisms/Thickening.lean`; Mathlib's LRS `FormallyUnramified`.

**Checks.**
- `𝔸ⁿ_R → Spec R` is formally smooth: lifting `n` coordinates through `A → A/I`.
- `Spec k → 𝔸¹_k` (origin) is formally unramified, not formally smooth: the `k[ε]`-point
  `t ↦ ε` of `𝔸¹` over the origin mod `ε` does not lift.
- `Spec k[t]/(t²) → Spec k` fails injectivity at `A = k[ε]`: `t ↦ 0` and `t ↦ ε` agree mod `ε`.
- `μ₂ → Spec 𝔽₂` is not formally smooth: with `A = 𝔽₂[u]/(u⁴)` and `I = (u²)`, so
  `I² = 0`, the point `1 + u` of `μ₂(A/I)` has no lift, since every lift `1 + u + cu² + du³`
  squares to `1 + u² ≠ 1` in `A`.

### 5.4 Smooth, étale and unramified morphisms **[hard]**

For a morphism of FOP schemes, define the three properties intrinsically using §§3.6, 5.3:

| Property | Defining conditions |
|---|---|
| Smooth | Formally smooth and locally of finite presentation |
| Étale | Formally étale and locally of finite presentation |
| Unramified | Formally unramified and locally of finite type |

Use local finite type, not local finite presentation, for unramifiedness. No Noetherian or
global quasi-compactness hypothesis belongs in these definitions. Combining the LFP
filtered-colimit criterion with formal lifting also gives a completely functorial
characterization of smoothness and étaleness. In particular use the relative, cartesian-square
criterion of §3.6 for a morphism, not absolute preservation by its source alone.

Prove equivalence with the corresponding algebraic definitions on affine charts and
independence of the charts, by commutative algebra, localization and native gluing. The
pointwise lifting-to-chart comparison is a theorem, not an invocation of the LRS theory.
Establish stability under composition and arbitrary base change, Zariski locality on source
and target, and the equivalence of étaleness with smoothness plus unramifiedness. Cover
nonaffine FOP morphisms as well as morphisms of affine functors. The standard LRS comparison
criteria are [Stacks 02H6](https://stacks.math.columbia.edu/tag/02H6) (smooth),
[02HM](https://stacks.math.columbia.edu/tag/02HM) (étale), and
[02H7](https://stacks.math.columbia.edu/tag/02H7) (unramified); they are not native proof inputs.
*Needs:* §§2.1–2.3, 3.2–3.3, 3.5–3.6, 5.3; algebraic smooth, étale and unramified ring maps,
finite type and finite presentation, localization and native module gluing.

**LRS comparison.** Prove `smooth_iff_points`, `etale_iff_points` and `unramified_iff_points`
identifying these predicates on `pointsFunctor.map f` with the corresponding LRS morphism
classes, preserving the distinction between the two finiteness hypotheses.
*Comparison needs:* §§4.1, 4.4, 5.3's formal comparisons; Mathlib's LRS smooth, étale,
unramified and local-finiteness predicates, and SchemeAndStackFoundations §4.1 for the
formal-smoothness/étaleness comparisons where needed.

**Checks.**
- `𝔸¹_R → h_R` is smooth and is not étale when `R` is nonzero.
- Each localization map `h_(A[1/f]) → h_A` is étale.
- The origin `h_k → 𝔸¹_k` is unramified but not smooth or étale.
- Over `R = ℤ`, `h_ℚ → h_ℤ` is formally étale but not LFP, hence not étale. This tests the added
  finiteness condition.

## Layer 6: valuative criteria in points form

### 6.1 The lifting map **[hard]**

For a morphism `α : F ⟶ G` of presheaves, a valuation `R`-algebra `V` and its fraction
field `K`, define directly `valuativeMap α V K : F(V) → F(K) ×_{G(K)} G(V)`. The signature
may use the canonical `FractionRing V` and its `fractionMap V`; prove compatibility with
any chosen fraction field. Define the
existence, uniqueness and combined valuative predicates by surjectivity, injectivity and
bijectivity of these maps. Prove the native valuative criteria for the geometric properties
of FOP schemes defined in §§3.5–3.6, with the following hypotheses:

- For a quasi-compact morphism, universal closedness iff every valuative map is surjective
  ([Stacks 01KF](https://stacks.math.columbia.edu/tag/01KF)).
- Separatedness implies injectivity of every valuative map without an additional
  hypothesis ([01KZ](https://stacks.math.columbia.edu/tag/01KZ)); for a quasi-separated
  morphism the converse holds ([01L0](https://stacks.math.columbia.edu/tag/01L0)).
- For a finite-type, quasi-separated morphism, properness iff every valuative map is
  bijective ([0BX5](https://stacks.math.columbia.edu/tag/0BX5)). Proper morphisms satisfy
  this lifting property without a separately imposed quasi-separatedness assumption.

The citations specify the comparison statements and hypotheses. Prove the native criteria
using affine charts, prime spectra, localization, valuation rings and sheaf gluing as the
native proof inputs. The locally Noetherian DVR criteria in §6.2
have their own stated hypotheses.
*Needs:* §§0.1, 3.2, 3.3, 3.5–3.6; Mathlib valuation rings, fraction fields, prime spectra and
commutative algebra.

**LRS comparison.** For `α = pointsFunctor.map f`, identify these predicates with Mathlib's
`ValuativeCriterion.Existence`, `ValuativeCriterion.Uniqueness` and `ValuativeCriterion`
(`valuativeExistence_iff_points` for existence), and
compare the native criteria with Mathlib's universal-closedness, separatedness and properness
criteria (Stacks 01KF, 01KZ, 01L0, 0BX5).
*Comparison needs:* §4.1; Mathlib LRS `ValuativeCriterion.lean` and Tau Ceti
`ValuativeCommSq.hasLift_of_specMap_comp`.

### 6.2 Discrete valuation rings suffice over a Noetherian base **[hard]**

First prove `universallyClosed_iff_isClosedMap_affineSpace`: a quasi-compact morphism
`f : F ⟶ G` of locally representable functors is universally closed iff the base change `𝔸ⁿ_G ×_G F → 𝔸ⁿ_G` is closed
for every `n` ([Stacks Lemma 32.14.2, 05JX](https://stacks.math.columbia.edu/tag/05JX)).

Let the native target `G` be locally Noetherian. For `f` of finite type, `f` is universally closed iff
`valuativeMap f V K` is surjective for every discrete valuation ring `V`
(`universallyClosed_iff_dvr`; [Stacks Lemma 32.15.4, 05JY](https://stacks.math.columbia.edu/tag/05JY));
it is proper iff these maps are bijective ([Lemma 32.15.3, 0208](https://stacks.math.columbia.edu/tag/0208);
EGA II, Théorème 7.3.8). For `f` locally of finite type, it is separated iff these maps
are injective ([Lemma 32.15.2, 0207](https://stacks.math.columbia.edu/tag/0207)).

Proof of the existence statement, following 05JY: the forward direction is §6.1. Conversely, by
05JX it suffices that each base change `f_n : 𝔸ⁿ_G ×_G F → 𝔸ⁿ_G` is closed; `f_n` is of finite
type over the locally Noetherian functor `𝔸ⁿ_G`, and it inherits surjectivity of the
discrete-valuation-ring lifting maps from `f`. For a closed subset `Z` of the source, `f_n(Z)` is
locally constructible by a native Chevalley theorem proved from the algebraic constructible
image theorem on affine charts (include this as a target here), so it is
closed once it is stable under specialization. Given `f_n(z') ⇝ y` with `z' ∈ Z`, a discrete
valuation ring with fraction field `κ(z')` dominating the local ring of `y` on the closure of
`f_n(z')` exists by [Stacks Lemma 10.119.13, 00PH](https://stacks.math.columbia.edu/tag/00PH),
and a lift of the resulting square gives a point of `Z` over `y`. The separated statement
applies the existence statement to the diagonal of `f`, a quasi-compact immersion into a
locally Noetherian functor; the proper statement combines the two.
*Needs:* §§3.5–3.6, 6.1; algebraic affine-space functors, prime spectra, constructible image
results for ring maps, `ValuationRing`, `IsDiscreteValuationRing` and Noetherian local rings.
The native affine-space criterion and Chevalley theorem are targets here; the proofs follow
the cited arguments on affine charts without using LRS-scheme theorems.
State the LRS versions separately as `lrs_universallyClosed_iff_isClosedMap_affineSpace`
and `lrs_universallyClosed_iff_dvr`; the names without `lrs_` above denote the native FOP
criteria. These LRS targets are compared with the native statements under §4.4.
*Comparison needs:* §§4.1, 4.4; Mathlib `universallyClosed_eq_universallySpecializing` and
`Scheme.Hom.isLocallyConstructible_image` for comparisons with the LRS statements.

**Checks.**
- `𝔸¹_ℤ → Spec ℤ` fails existence at `V = ℤ_(p)`, `K = ℚ`, the `ℚ`-point `1/p`.
- `ℙ¹` satisfies existence: `[a : b]` with `a, b ∈ K` rescales to coprime `V`-coordinates.
- The line with doubled origin fails uniqueness at `k[[t]] ⊂ k((t))`.

## Layer 7: moduli-flavoured representability

Each section defines the functor on `(CommAlgCat R)ᵒᵖ`, proves it is a Zariski sheaf, exhibits
an open cover by affine algebra functors (so §3.3 applies), independently of §4.4.
Then compare with the corresponding LRS-scheme in Mathlib or Tau Ceti. Native examples and
computations use the algebraic chart constructions and sheaf gluing as their proof inputs.

### 7.1 Affine space **[easy]**

`affineSpaceFunctor n : A ↦ (n → A)`; `affineSpaceFunctorIso :
pointsFunctor (𝔸(n; Spec R)) ≅ affineSpaceFunctor n` from Mathlib's `AffineSpace.homOverEquiv`.
The coordinate hyperplanes and their complements are the closed and open subfunctors
`V(Tᵢ)`, `D(Tᵢ)`.
The LRS affine-space construction is
[Stacks §27.5, 01LZ](https://stacks.math.columbia.edu/tag/01LZ).
*Needs:* §§0.1, 3.1, 3.3; polynomial rings and their universal property.
*Comparison needs:* §4.1; Mathlib `AffineSpace.homOverEquiv`.

### 7.2 Grassmannians **[medium]**

Use Mathlib's `Module.Grassmannian.functor R M k` (rank-`k` projective quotients of `A ⊗[R] M`)
for any `R`-module `M` in the chosen universe. Finite generation of `M` is not required for
the sheaf property or local representability. Prove that it is a Zariski sheaf
(`Module.Grassmannian.isSheaf_functor`; the gluing content is Tau Ceti's
`exists_map_eq_of_isLocalized_span`); that each algebraic Grassmannian chart (indexed by a choice of `k` elements of `M` whose images span the
quotient) has as its locus an open subfunctor `D(chartLocus)`, using the ideal-valued
algebraic chart locus (a scalar determinant description requires trivializing the quotient),
represented by the algebraic chart algebra (`chartLocus_isOpenSubfunctor`, `chartLocus_isRepresentable`); that the chart loci are
Zariski-jointly surjective (`iSup_chartLocus_tmul_eq_top`); hence
`Module.Grassmannian.isLocallyRepresentable`. Reuse the scheme-independent chart and
localization proofs; the existing LRS representing scheme is not a native proof input.
**LRS comparison:** prove that `schemeEquiv.inverse` of it is
isomorphic over `Spec R` to Tau Ceti's `Module.Grassmannian.scheme R M k`, compatibly with
`schemeHomEquiv` (`grassmannianSchemeIso`). For a local ring `A` and `M = Rⁿ`, give the
explicit description of `G(k, Aⁿ; A)` as `k × n` matrices with a unit `k × k` minor
(equivalently, defining a surjection `Aⁿ → Aᵏ`) modulo `GL_k(A)` acting on the left
(`grassmannian_local_equiv`). For `M` free of rank `n` and `0 < k < n` the representability is
[Stacks Lemma 27.22.1, 089T](https://stacks.math.columbia.edu/tag/089T), where Stacks'
`G(n − k, n)` parametrizes quotients of rank `k`. Relative Grassmannians of locally free sheaves are
ModularCurves §0.7 and SchemeAndStackFoundations §4.14; coherent Grassmannians and Plücker
are AlgebraicModuliForArithmeticGeometry §1.3.
*Needs:* §§0.1, 3.2, 3.3; Mathlib `Module.Grassmannian.functor`; algebraic chart algebras,
Tau Ceti `RingTheory/Grassmannian/Chart/Locus.lean` and
`exists_map_eq_of_isLocalized_span` (`RingTheory/Grassmannian/Localization.lean`).
*Comparison needs:* §§4.1, 4.4; Tau Ceti `Module.Grassmannian.scheme` and `schemeHomEquiv`.

**Checks.**
- Over `A = ℤ_(p)` with `k = n = 1`, `G(1, A; A)` is one point. The `1 × 1` matrix `(p)` has
  rank one over the fraction field but no unit minor, and defines no point: full rank over a
  local ring that is not a field does not give a surjection.
- For a nonzero base ring, rank-one quotients of `⊕_{i ∈ ℕ} R` give a FOP scheme whose
  standard affine cover has no finite subcover. This tests local representability without
  finite generation or quasi-compactness.

### 7.3 Projective space **[medium]**

Define `projectiveSpaceFunctor R n := Module.Grassmannian.functor R (Fin (n + 1) → R) 1`, pinned
to the quotient convention. Prove:

- the description of `A`-points as surjections `Aⁿ⁺¹ ↠ L` onto projective rank-one modules up
  to isomorphism of `L` ([Stacks Lemma 27.13.1, 01NE](https://stacks.math.columbia.edu/tag/01NE)), and as `A`-submodules `N ⊆ Aⁿ⁺¹` that are direct summands with
  rank-one quotient (`projectiveSpace_points_equiv_quotient`);
- for `A` local, `ℙⁿ(A) ≃ {v : Fin (n+1) → A | v unimodular} / Aˣ`
  (`projectiveSpace_local_equiv`); for `A` a field, the usual lines;
- the standard opens `Uᵢ = {e_i ↦ generator of L}` are open subfunctors represented by `𝔸ⁿ`
  (`projectiveSpace_chart_iso`; [Stacks Lemma 27.13.3, 01NG](https://stacks.math.columbia.edu/tag/01NG)), Zariski-jointly surjective, so `ℙⁿ_R` is locally
  representable. **LRS comparison:** its representing LRS-scheme is `Module.Grassmannian.scheme R (Fin (n+1) → R) 1`;
- **LRS comparison:** the comparison with Mathlib's `Proj` of `MvPolynomial (Fin (n+1)) R` with its standard
  grading is AlgebraicModuliForArithmeticGeometry §1.1 (`projectiveBundle` with `E = 𝒪ⁿ⁺¹`
  and `rankOneGrassmannComparison`); state here the composite isomorphism
  `projectiveSpaceProjIso : schemeEquiv.inverse (ℙⁿ_R) ≅ Proj (MvPolynomial (Fin (n+1)) R)` over
  `Spec R` as a corollary of that comparison, together with the statement that it carries `Uᵢ`
  to `D₊(Xᵢ)`;
- the tautological quotient is the module `x ↦ L_x` of §2.5; record it and its comparison
  with `𝒪(1)` from AlgebraicModuliForArithmeticGeometry §1.1 as an LRS comparison;
- the valuative criterion in points form for `ℙⁿ_R → Spec R` (via Layer 6 and the local
  description), giving a points-level proof of properness to compare with
  `Module.Grassmannian.isProper_toSpec`.
*Needs:* §§2.1, 2.5–2.6, 6.1, 7.2; polynomial rings, projective modules and algebraic charts.
*Comparison needs:* §§4.1, 4.4; Mathlib `Proj`, Tau Ceti `Module.Grassmannian.isProper_toSpec`
and AlgebraicModuliForArithmeticGeometry §1.1 for `projectiveSpaceProjIso` and `𝒪(1)`.

**Checks.**
- `ℙ⁰ = Spec R`; `ℙⁿ(0) = {∗}`.
- Over `A = ℤ[√−5]`, the ideal `(2, 1 + √−5)` is a non-free projective rank-one module that is
  a quotient of `A²`; the corresponding `A`-point of `ℙ¹` is not given by a unimodular vector,
  so the local description cannot be used for non-local `A`.
- `ℙ¹(k[ε]) ⊃` the fibre over `[1 : 0]` is `T_{[1:0]} ℙ¹ ≅ k`, matching §5.1.
- For the native projective-space functor `F = ℙ¹`, the module `x ↦ L_x` is not isomorphic to `𝒪` (no global
  generator), but becomes so on each chart.
- Over `ℙ¹_R` with universal quotient `L` (§2.5), the relative spectrum of `Sym(L)` has as
  `A`-points a point `R² ⊗ A ↠ L_x` together with a linear form `L_x → A`; composing gives a
  map to `𝔸²_R`, and this map is the blow-up of `𝔸²_R` at the origin (an isomorphism away from
  the zero section).

### 7.4 Weil restriction of functors **[medium]**

For `B` a finite projective `A`-algebra (`A`, `B` commutative `R`-algebras with `B` over `A`)
and `F` a presheaf on the affine site `(CommAlgCat B)ᵒᵖ`, define
`weilRestriction B F : (CommAlgCat A)ᵒᵖᵒᵖ ⥤ Type u`, `T ↦ F(B ⊗_A T)`. Prove:
it preserves Zariski and fpqc sheaves; for `F = yoneda.obj (op C)` it is represented by Tau
Ceti's `TauCeti.Algebra.WeilRestriction A B C` (`weilRestrictionCorepresentableIso`, from
`homEquiv`); it sends closed subfunctors to closed subfunctors, compared with
`Scheme.IdealSheafData.weilRestriction` and `weilRestriction_le_ker_iff`; it sends open
subfunctors to open subfunctors by the ideal describing the complement of the image of a
closed subset under the finite map of prime spectra of `T → B ⊗_A T`; prove this using finite
algebra, independently of LRS-schemes. Representability of the Weil restriction of an LRS-scheme in
general (quasi-projective or "every finite set of points in a fibre lies in an affine open",
Bosch–Lütkebohmert–Raynaud 7.6/4) is AlgebraicModuliForArithmeticGeometry §3.4 and is not
restated here.
For the restriction-of-scalars functor and base change, see
[Stacks §97.11, 05Y8](https://stacks.math.columbia.edu/tag/05Y8).
*Needs:* §§0.1, 3.2; tensor products, finite projective algebras, prime spectra, and Tau Ceti's
algebraic `TauCeti.Algebra.WeilRestriction` and its `homEquiv`.
*Comparison needs:* §4.1; `Scheme.IdealSheafData.weilRestriction` and `weilRestriction_le_ker_iff`.

**Checks.**
- The Weil restriction of `𝔾_m` along `ℝ → ℂ` has `ℝ`-points `ℂˣ`.
- Along `A → A[ε]`, the Weil restriction of `𝔸¹` is `𝔸²` (write `t = t₀ + t₁ε`), and that of
  the open subfunctor `D(t)` is `D(t₀)`, since `t₀ + t₁ε` is a unit iff `t₀` is.

## Downstream consumers

The ring-case comparisons connect with SemiringSchemes §§4.1, 5.3. FlagVarieties and
SchubertGeometry work with the same Grassmannian examples; this does not assert a
dependency on this roadmap. Their existing LRS constructions remain comparison targets.

## Scope and ownership

**This roadmap owns** the independent affine-functor theory and its categorical foundations,
together with comparison theorems to LRS-scheme theory:

- the algebraically generated Zariski, fppf and fpqc topologies on `(CommAlgCat R)ᵒᵖ`, their
  covering families, subcanonicity and sheaf criteria, without LRS-scheme input (Layer 0);
- the fibred-category and pseudofunctor comparisons, groupoid and discrete special cases,
  the general ordinary-descent/coalgebra comparison under Beck–Chevalley, and the descent
  and stack interfaces over those affine sites (Layer 1), using Mathlib's categorical foundations;
- modules over a functor (compatible families of `A`-modules indexed by points), their
  fpqc invariance in presheaf form, finite generation and finite presentation for modules and algebras with base change and descent,
  and the equivalence between quasi-coherent algebras over a functor and affine morphisms to it
  (Layer 2);
- open and closed subfunctors `D(I)`, `V(I)`, their quotient-algebra description, FOP schemes
  as locally representable sheaves, their absolute category, native closure and gluing,
  underlying spaces and geometric properties, and the geometric consequences of module and
  algebra finiteness, general LFT/LFP morphisms and the relative filtered-colimit criterion
  (Layer 3);
- the LRS points functor and its full faithfulness, comparison of the affine sites and sheaf
  categories, the immersion dictionary, the relative and absolute equivalences between FOP
  schemes and LRS-schemes, and comparisons for quasi-coherent sheaves, module and algebra
  finiteness, relative spectra and geometric morphism properties (Layer 4);
- tangent spaces via `A[ε]`, the tangent FOP scheme, formal smoothness, formal étaleness
  and formal unramifiedness, and smooth, étale and unramified morphisms with the respective
  local finiteness conditions, affine-chart criteria and LRS comparisons (Layer 5);
- the points form of Mathlib's valuative criteria, and the discrete-valuation-ring
  refinement for morphisms of finite type over a locally Noetherian base (Layer 6);
- affine space, projective space and Grassmannians as functors on `(CommAlgCat R)ᵒᵖ`, with
  their Zariski-sheaf property, chart subfunctors and comparison with their representing
  LRS-schemes; the Weil restriction functor of a presheaf along a finite locally free algebra and
  its action on open and closed subfunctors (Layer 7).

**Existing theories used for comparison.** The LRS objects below retain their existing
owners and carriers. They are comparison targets, not suppliers of native definitions or
proofs. Scheme-independent categorical and algebraic objects in these lists remain core
suppliers where explicitly identified.

- *LRS-schemes, morphism classes, open and closed immersions, ideal sheaves, the big Zariski,
  étale, fppf and fpqc topologies on `Scheme`, `LocalRepresentability.isRepresentable`,
  valuative criteria, sheaves of modules, `tildeEquiv`, `comonadicExtendScalars`, descent
  data and `Pseudofunctor.IsStack`, the Grassmannian functor `Module.Grassmannian.functor`*:
  Mathlib (supplier contracts below).
- *Quasi-coherent sheaves `QuasicoherentSheaf X`, the pseudofunctor `Descent.qcohPseudofunctor`
  and the module pseudofunctor, affine and
  fpqc effective descent of affine morphisms, first-order thickenings, the Grassmannian LRS-scheme `Module.Grassmannian.scheme`,
  the closed Weil restriction
  `IdealSheafData.weilRestriction`, relative spectra and symmetric algebras, sheaves of
  differentials, the fppf affine site and `pointsSheaf`, the Hopf-algebra points functors*:
  Tau Ceti (supplier contracts below).
- *fpqc descent of quasi-coherent modules on LRS-schemes as a stack (`qcoh_fpqc_descent`),
  `smooth_iff_formallySmooth`, `etale_iff_formallyEtale`, the torsor of infinitesimal lifts,
  algebraic spaces and algebraic stacks, the big-site sheaves `𝔾_a`, `𝔾_m`, `μ_n`, deformation
  functors and Schlessinger's theorem, Hilbert and Quot schemes and the relative Grassmannian
  over a Noetherian base*: [SchemeAndStackFoundations](../SchemeAndStackFoundations/README.md)
  §§1.1, 1.3–1.22, 2.9, 4.1–4.6, 4.14.
- *Projective bundles `P(E)` with the quotient convention, `rankOneGrassmannComparison`,
  coherent Grassmannians and Plücker embeddings, relative Hom and Weil restriction over a
  general base*:
  [AlgebraicModuliForArithmeticGeometry](../AlgebraicModuliForArithmeticGeometry/README.md)
  §§1.1, 1.3, 3.4.
- *The relative Grassmannian of a finite locally free module and Weil restriction along finite
  locally free sources*: [ModularCurves](../ModularCurves/README.md) §§0.6–0.7.
- *Locally free sheaves, rank, determinant*:
  [AlgebraicVectorBundles](../AlgebraicVectorBundles/README.md), Scope and ownership and
  Exact supplier contracts.

**Cross-references, not dependencies.**
[ReductiveGroups](../ReductiveGroups/README.md) keeps three synchronized models of an affine
group (Hopf algebras, group objects over `Spec k`, the functor of points) and owns the Lie
algebra of an affine group scheme in the LRS sense (its Layer 2) and the comodule description of
representations (its Layer 1). This roadmap's Layer 5 supplies the tangent space of an
arbitrary functor and arbitrary LRS-scheme; the identification of `T_e G` with the counit-derivation
Lie algebra stays in ReductiveGroups Layer 2. Nothing here depends on ReductiveGroups, and
ReductiveGroups needs nothing from here. Where both mention `𝔾_a`, `𝔾_m`, `μ_p` the checks
must agree.

**Outside this roadmap.** Algebraic spaces, algebraic stacks, their atlases and geometric
representability conditions, and their quasi-coherent modules (SchemeAndStackFoundations
Layer 1); formal schemes and formal moduli; derived and spectral
functors of points; representability theorems of Artin type; representability of Hilbert and
Quot functors (SchemeAndStackFoundations §4.14). Derived quasi-coherent complexes on
space-valued or animated prestacks are QuasicoherentSheavesOnPrestacks (Scope and ownership);
the ordinary module families of Layer 2 are distinct from them. The generic theory of open
subfunctors and schemes over a site with a class of basic open immersions (Toën–Vaquié) is
owned by SemiringSchemes §4.1; this roadmap states the commutative-ring case only.

## Exact supplier contracts

### From Mathlib

**Native theory.**

- Commutative rings and algebras, localization, quotients, ideals and radicals, tensor products,
  flatness, faithful flatness, finite presentation and ring epimorphisms: §0.1 and Layer 3.
- `PrimeSpectrum` as a topological space, prime ideals, constructible subsets, valuation rings,
  fraction fields and Noetherian commutative algebra: §§3.5, 6.1–6.2. LRS structure sheaves are
  not core suppliers.
- `GrothendieckTopology`, `Precoverage`, `Sheaf`, `Subfunctor`, `yoneda`, algebra categories,
  general limits and sheaf gluing: §§0.1, 3.1–3.2, 3.3, 3.5.
- `CategoryTheory/FiberedCategory/{Cartesian,Fiber,Fibered,HasFibers,Grothendieck}.lean` and
  `CategoryTheory/Bicategory/Grothendieck.lean`: Layer 1's fibred-category comparisons.
- `CategoryTheory/Sites/Descent/{DescentData,IsPrestack,IsStack}.lean`:
  `Pseudofunctor.DescentData`, `Pseudofunctor.toDescentData`, `Pseudofunctor.IsPrestack` and
  `Pseudofunctor.IsStack`, for Layers 1 and 2.
- `ModuleCat`, `ModuleCat.extendScalars`, `extendRestrictScalarsAdj`,
  `CommRingCat.moduleCatExtendScalarsPseudofunctor`, finite projective modules and tensor
  products: native module theory in Layer 2.
- `CategoryTheory/Monad/Comonadicity.lean` and
  `Algebra/Category/ModuleCat/Descent.lean`: Beck's comonadicity theorem and the existing
  `comonadicExtendScalars` application to faithfully flat ring maps (§2.3).
- `CategoryTheory/Sites/Descent/DescentDataAsCoalgebra.lean` supplies
  `DescentDataAsCoalgebra.coalgebraEquivalence` for singleton coalgebra-style descent data;
  `DescentDataPrime.lean` supplies the ordinary chosen-pullback presentation. The required
  equivalence between coalgebras and ordinary descent data, compatible with the comparison
  functors, is the general §1.4 target, instantiated for modules in §2.3.
- `Module.Finite`, `Module.FinitePresentation`, `Algebra.FiniteType` and
  `Algebra.FinitePresentation`, with algebraic base-change, locality and descent results:
  §§2.4, 2.7. The finite-presentation definition uses the existing Mathlib module and algebra
  APIs; the functor-level predicates quantify over points.
- `DualNumber`, `TrivSqZeroExt`, `Derivation`, `KaehlerDifferential` and algebraic formal
  smoothness, unramifiedness, étaleness and their finite-type/presentation criteria: Layer 5.
- Filtered colimits of commutative algebras and sets and algebraic finite-presentation
  characterizations by preservation of filtered colimits of algebra homomorphism sets: §3.6.
- `Module.Grassmannian.functor`, polynomial rings, projective modules and algebraic chart
  computations: Layer 7. Existing LRS representing schemes are comparison targets only.

**LRS comparisons.**

- `algSpec`, `Scheme.Spec`, `Scheme.zariskiTopology`, `Scheme.fppfTopology`,
  `Scheme.fpqcTopology` and `Scheme.affineOpens`: §§4.1–4.2.
  Equality with the native algebraic topologies is a comparison theorem.
- `IsOpenImmersion`, `IsClosedImmersion`, `Scheme.IdealSheafData` and
  `Scheme.LocalRepresentability.isRepresentable`: §§4.3–4.4.
- LRS limits, `specULiftZIsTerminal`, `tildeEquiv`, `CotangentSpace`, and the existing LRS
  formal-morphism, smooth/étale/unramified, finiteness and valuative classes: Layer 4 and
  the comparison paragraphs of Layers 5–6.
- `AffineSpace.homOverEquiv` and `Proj`: Layer 7 comparisons.

### From Tau Ceti

**Native theory.**

- Algebraic Grassmannian chart loci and localization/gluing results in
  `RingTheory/Grassmannian/`, including `exists_map_eq_of_isLocalized_span`: §7.2.
- The algebraic `TauCeti.Algebra.WeilRestriction` and its `homEquiv`: §7.4.
- Scheme-independent Hopf-algebra points APIs may be reused in the affine examples.

**LRS comparisons.**

- The existing affine `fppfTopology`, `pointsSheaf`, `pointsSheaf_obj` and
  `algSpecHomEquivAlgHom` (`AlgebraicGeometry/Scheme/SpecOver.lean`): §§4.1–4.2.
- Quasi-coherent sheaves, `LineBundleClass`, relative spectra and symmetric algebras,
  affine descent and sheaves of differentials: §4.7 and the Layer 5 comparisons.
- Grassmannian LRS-schemes, `schemeHomEquiv` and `Module.Grassmannian.isProper_toSpec`:
  §§7.2–7.3; `Scheme.IdealSheafData.weilRestriction` and `weilRestriction_le_ker_iff`: §7.4.

### From TauCetiRoadmap.SchemeAndStackFoundations

All the following are LRS comparison suppliers.

- §4.1: the formal smoothness and formal étaleness of LRS morphisms and the corresponding
  formal criteria, compared in §5.3, and the smooth/étale criteria compared in §5.4.
- §1.1: `qcoh_fpqc_descent`, compared in §4.7 with the independently proved algebraic descent
  theorem of §2.3; it is not the proof of that theorem.
- §2.9: the big-site module construction and `bigSheaf_fullyFaithful`, compared in §4.7.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §1.1: projective bundles, `rankOneGrassmannComparison` and `𝒪(1)`, compared in §7.3.

### From TauCetiRoadmap.AlgebraicVectorBundles

- Scope and ownership and Exact supplier contracts: traditional locally free sheaves and
  rank, compared in §4.7. Native finite locally free modules are defined pointwise in §2.5
  using finite projective modules.

## References

- The Stacks Project, [01ZC](https://stacks.math.columbia.edu/tag/01ZC) (LFP and the
  functor-of-points colimit criterion), [049I](https://stacks.math.columbia.edu/tag/049I)
  (relative cartesian-square criterion), [02H6](https://stacks.math.columbia.edu/tag/02H6)
  (smoothness), [02HM](https://stacks.math.columbia.edu/tag/02HM) (étaleness), and
  [02H7](https://stacks.math.columbia.edu/tag/02H7) (unramifiedness and local finite type).
- The Stacks Project, [00F2](https://stacks.math.columbia.edu/tag/00F2) (finite type and finite
  presentation of algebras), [00EO](https://stacks.math.columbia.edu/tag/00EO) (Zariski locality
  of module and algebra finiteness), [08XB](https://stacks.math.columbia.edu/tag/08XB) (descent
  of module finiteness), and [05N4](https://stacks.math.columbia.edu/tag/05N4) (faithfully flat
  descent of algebra finiteness).
- The Stacks Project, [02XJ](https://stacks.math.columbia.edu/tag/02XJ) (fibred categories),
  [003S](https://stacks.math.columbia.edu/tag/003S) (categories fibred in groupoids),
  [02ZC](https://stacks.math.columbia.edu/tag/02ZC) (descent data),
  [026F](https://stacks.math.columbia.edu/tag/026F) (stacks) and
  [042Y](https://stacks.math.columbia.edu/tag/042Y) (sheaves as stacks in discrete categories).
- M. Demazure and P. Gabriel, *Groupes algébriques, Tome I*, Masson / North-Holland (1970),
  Chapitre I (§1: functors, open and closed subfunctors, local representability, I.1.3.11;
  §2: schemes, quasi-coherent modules on functors, I.2.5; §4: infinitesimal theory).
- J. C. Jantzen, *Representations of Algebraic Groups*, 2nd ed., AMS (2003), Part I,
  Chapter 1 (§§1.1–1.13: `k`-functors, open and closed subfunctors, schemes as functors) and
  Chapter 2 (§§2.8–2.11: modules over a `k`-functor and their comparison with quasi-coherent
  sheaves).
- D. Eisenbud and J. Harris, *The Geometry of Schemes*, GTM 197, Springer (2000), Chapter VI
  (VI.1: the functor of points, open subfunctors and Theorem VI-14; VI.1.3 tangent spaces via
  `k[ε]`; VI.2: Grassmannians, Hilbert schemes).
- J. S. Milne, *Algebraic Groups*, Cambridge University Press (2017), Chapter 1 and
  Appendix A (functors of points of affine schemes, Yoneda, faithfully flat descent).
- N. P. Strickland, *Formal schemes and formal groups*, in *Homotopy invariant algebraic
  structures*, Contemp. Math. 239 (1999), §2.1 (schemes as functors), §2.3 (subschemes),
  §2.4 (prime spectra and geometric points), §§2.6–2.7 (modules and faithfully flat descent,
  especially Definition 2.42 and Proposition 2.47), §3 (non-affine schemes and Proposition 3.3).
- B. Toën and M. Vaquié, *Au-dessous de Spec ℤ*, J. K-Theory 3 (2009) (relative schemes over
  a symmetric monoidal category; cited only for the out-of-scope semiring extension).
- A. Grothendieck, *EGA II*, Publ. Math. IHÉS 8 (1961), §7.3 (valuative criteria, 7.3.8).
- S. Bosch, W. Lütkebohmert, M. Raynaud, *Néron Models*, Springer (1990), §7.6 (Weil
  restriction).
- The Stacks Project, [025G](https://stacks.math.columbia.edu/tag/025G) (flat monomorphisms
  locally of finite presentation and open immersions, used for comparison),
  [022A](https://stacks.math.columbia.edu/tag/022A) (fpqc covering families),
  [01JJ](https://stacks.math.columbia.edu/tag/01JJ) (representability from an open cover), and
  [023T](https://stacks.math.columbia.edu/tag/023T) (descent of quasi-coherent modules).
- The Stacks Project, [01KF](https://stacks.math.columbia.edu/tag/01KF),
  [01KZ](https://stacks.math.columbia.edu/tag/01KZ), [01L0](https://stacks.math.columbia.edu/tag/01L0)
  and [0BX5](https://stacks.math.columbia.edu/tag/0BX5) (general valuative criteria);
  [05JX](https://stacks.math.columbia.edu/tag/05JX) (the affine-space criterion),
  [05JY](https://stacks.math.columbia.edu/tag/05JY), [0207](https://stacks.math.columbia.edu/tag/0207)
  and [0208](https://stacks.math.columbia.edu/tag/0208) (Noetherian DVR criteria), and
  [00PH](https://stacks.math.columbia.edu/tag/00PH) (dominating discrete valuation rings).
- The Stacks Project, [0B2E](https://stacks.math.columbia.edu/tag/0B2E) (Zariski tangent spaces),
  [02H0](https://stacks.math.columbia.edu/tag/02H0) and
  [02HG](https://stacks.math.columbia.edu/tag/02HG) (formal smoothness and formal étaleness),
  [089T](https://stacks.math.columbia.edu/tag/089T) (Grassmannian representability), and
  [01NE](https://stacks.math.columbia.edu/tag/01NE), [01NG](https://stacks.math.columbia.edu/tag/01NG)
  (projective-space points and affine charts).

- The Stacks Project, [00NX](https://stacks.math.columbia.edu/tag/00NX) (finite projective
  modules), [01LQ](https://stacks.math.columbia.edu/tag/01LQ) (relative spectrum as a functor),
  [01JA](https://stacks.math.columbia.edu/tag/01JA) (the LRS gluing comparison),
  [01LA](https://stacks.math.columbia.edu/tag/01LA) (quasi-coherent module operations),
  [01M1](https://stacks.math.columbia.edu/tag/01M1) (symmetric-algebra spectra),
  [01LZ](https://stacks.math.columbia.edu/tag/01LZ) (affine space), and
  [05Y8](https://stacks.math.columbia.edu/tag/05Y8) (restriction of scalars).
