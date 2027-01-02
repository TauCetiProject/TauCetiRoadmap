# Roadmap: tensor Morita equivalence and braided centres

**Summary.** Two finite tensor categories are categorically Morita equivalent
exactly when their Drinfeld centres are equivalent as braided tensor categories.
This roadmap builds the module-functor and bimodule infrastructure, the dual
category and double-centralizer theorem, and the two directions of that criterion.
It includes relative tensor products with a balanced universal property, so
Morita equivalence has an explicit composition law. It also constructs the
two induction functors of a braided action, duality for tensor functors on
faithful exact modules, and the algebraic-integer index theorem for a full
finite tensor subcategory.

FiniteTensorAndExactModuleCategories supplies exact module categories and
algebra reconstruction. Existing centre and bimodule APIs supply the underlying
structures; the finite, nonsemisimple central induction and algebra comparisons
are specified here. PivotalSpherical supplies fusion specializations, not the
general nonsemisimple proof. Layers 0–1 establish bimodules, duality and
braided induction; Layer 2 establishes Morita composition and tensor-functor
duality; Layer 3 connects these to braided centres and proves categorical
Lagrange. Layer 4 specifies regular, opposite-dual, unit-block and
projective-representation module examples, and their explicit
simple-object/coinduced-cocycle comparisons.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted; aided by Muse Spark and Codex.

## Conventions

Work over an algebraically closed field of arbitrary characteristic, with
finite tensor categories and finite exact module categories. Include
indecomposability and nonzeroness where needed. For a left `C`-module `M`,
`C*_M = Fun_C(M,M)` has ordinary composition as tensor product; the regular
case is `C*_C ≃ C^rev`. Thus the Morita witness for `C,D` is
`D^rev ≃ C*_M`. `rev` reverses tensor order, not arrows.
Algebra reconstruction uses right modules. Functors from right `A`-modules
to right `B`-modules are represented by `(A,B)`-bimodules via `- ⊗_A V`.

Mathlib's `CategoryTheory.endofunctorMonoidalCategory` instead tensors
F,G as F⋙G, which acts by G(F(X)). The source composition convention
above is its `MonoidalOpposite`, reversing tensor order while keeping
natural-transformation arrows. Use this native comparison explicitly;
an ordinary category equivalence alone does not compare the two tensor
orders. For left algebra modules the source functor is V⊗_A−; for the
right-module convention it is −⊗_A V. Retain these sides throughout.

## Layer 0: tensoring over algebras and module functors

### 0.1 Relative algebra tensor products

Reuse the balanced coequalizer `Bimod.tensorBimod` and
`Bimod.monBicategory` from `Mathlib/CategoryTheory/Monoidal/Bimod.lean`.
`TauCeti/CategoryTheory/Monoidal/Bimod.lean` supplies
`Bimod.monoidalCategory` for `Bimod R R`. Use the existing formulas
for whiskering, associators and unitors. Derive its
coequalizer and tensor-colimit-preservation hypotheses from the finite
abelian rigid setting; do not demand arbitrary coproducts in a finite
category. Supply the right-module comparison, mixed-algebra action
interfaces and any universal-property/coherence bridges not already
provided by that bicategory. No opposite
algebra or `A ⊗ B^op` model is assumed in an unbraided category.
*Needs:* FiniteTensorAndExactModuleCategories §§0.2, 1.2 for exact
tensoring and algebra modules; coequalizers from the abelian structure
(Mathlib `CategoryTheory.Abelian.hasCoequalizers`); [EGNO] §§7.8 and 7.11.

### 0.2 The module-functor/bimodule equivalence

Prove the equivalence between right-exact module functors and bimodules,
on objects and natural transformations. Evaluation on the free generator
and the presentation of any module give the inverse. Prove that composition
corresponds to relative algebra tensor product, respecting the reversed
order when interpreted as an endofunctor tensor category.
For exact module categories, use the supplier theorem that additive module
functors are exact. *Needs:* 0.1 and
FiniteTensorAndExactModuleCategories §§3.2, 2.2 for reconstruction
and exactness of module functors;
[EGNO] Proposition 7.11.1, Lemma 7.11.3 through Proposition 7.11.6.

### 0.3 Ordinary Eilenberg–Watts and the source endofunctor tensor

For a finite-dimensional k-algebra A, consume the finite Eilenberg–Watts
equivalence of FiniteTensorAndExactModuleCategories §0.3, specialized
to B=A: V is sent to V⊗_A−, and the inverse is evaluation at A with
its right A-action. Its finite-presentation comparison and natural
transformations are supplied there. Prove here that this equivalence
is monoidal for source composition F∘G by the relative tensor
associator and unit.
Do not assume A is semisimple or that these endofunctors are exact.
Construct the full right-exact linear endofunctor subcategory and its
monoidal closure; its objects retain the actual functor and its properties.

Use Mathlib's monoidal opposite of the endofunctor category to express
source composition, with object formula F(G(X)) and tensor transformation
formula α_(G(X)) followed by F'(β_X). Give unitors, associator and the
left-tensoring strong monoidal functor. Reuse
`CategoryTheory.MonoidalCategory.selfLeftAction`,
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.curriedActionMop`
and its proved
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.curriedActionMopMonoidal`
instance, together with
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.actionOfMonoidalFunctorToEndofunctorMop`
for the inverse action comparison.
The generic regular action and the source-ordered action/endofunctor
construction already exist in Mathlib; the component and algebra-module
comparisons here use them, rather than rebuilding their monoidal data.
For a strong monoidal `F : C → D`, obtain the action on `D` by composing
`F` with this native source-ordered left-tensoring functor and applying
the native inverse action construction. Record the explicit action
`X⊲Y = F(X)⊗Y`, associativity map
`(μ_F(X,X')⁻¹ ⊗ id_Y)` followed by `α_(F(X),F(X'),Y)`, and unit map
`(ε_F⁻¹ ⊗ id_Y)` followed by `λ_Y`. This is the regular-action
restriction in EGNO Examples 7.4.1/7.4.7 and Exercise 7.4.8; its general
carrier and coherence are already native and need no finiteness hypothesis.
Specialize to the native monoidal inclusion `FGModuleCat k → ModuleCat k`
to obtain the finite-dimensional-vector action on all vector spaces of
EGNO Example 7.4.13. Use `ModuleCat.isFG` and the native full monoidal
subcategory inclusion; only the acting vector space is finite-dimensional.
The target category contains arbitrary-dimensional vector spaces and is
not declared a finite category. Its tensor and unit/associator maps are
the native module tensor and canonical vector-space comparisons.
Compare the right-module version
of §0.2 with this left-module version, including both opposite algebra
and tensor-order transports. The equivalence of module categories and
the equivalence of endofunctor tensor categories are distinct comparisons.

For all modules over a unital k-algebra, use k-linear right-exact functors
commuting with filtered colimits. Prove these preserve all colimits by
the finite-sum/cokernel and filtered-union reductions, and establish the
same tensor equivalence. Construct the preadditive-module
Eilenberg–Watts equivalence and inverse tensor comparisons on the native
preadditive module/bimodule carriers. Specialize to the one-object
preadditive category of A and supply the k-linear and left/right-module
adapters. Construct the comparison and inverse tensor maps where the
module/bimodule APIs do not already provide them.
Compare their restriction with the finite-dimensional equivalence from
FiniteTensorAndExactModuleCategories §0.3, without requiring arbitrary
colimits in that finite category.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §0.3 for finite
Eilenberg–Watts; Mathlib `ModuleCat`, linear/additive functors, finite
presentations, right-exactness, filtered colimits, `MonoidalOpposite`
and `CategoryTheory.endofunctorMonoidalCategory`,
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.curriedActionMop`,
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.curriedActionMopMonoidal`
and
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.actionOfMonoidalFunctorToEndofunctorMop`;
Tau Ceti native preadditive module/bimodule tensor and Yoneda APIs.

Source: EGNO Examples 2.3.12 and 2.5.3, Proposition 2.5.4, Remark 2.5.5.

**Checks.** Tensoring by A/(ε) over A = k[ε]/(ε²) is right exact but
not exact. On left modules, F_V∘F_W sends X to V⊗_A(W⊗_A X);
the native F_V⋙F_W sends X to W⊗_A(V⊗_A X). Noncommuting matrix-
idempotent bimodules distinguish these orders. The all-module statement
retains filtered-colimit preservation; it is not inferred from right
exactness alone on an infinite module category.

## Layer 1: dual categories and double centralizers

### 1.1 The dual tensor category

Give `Fun_C(M,M)` its finite abelian, linear and monoidal structures.
Construct rigid duals as adjoint module functors, with evaluation/coevaluation
from adjunctions. Prove it is a finite multitensor category and its unit
is simple iff `M` is indecomposable. *Needs:* Layer 0 and module adjoints
from FiniteTensorAndExactModuleCategories §§0.3, 2.2; [EGNO] §7.12.

### 1.2 The double-dual comparison

Construct the action of `C*_M` on `M`, prove its exactness, and define the
canonical monoidal functor `C → (C*_M)*_M`. Prove it is a tensor equivalence
for faithful `M`. Faithfulness means each simple summand of the unit of a
multitensor category acts nontrivially; for a tensor category and nonzero
exact `M`, establish the condition rather than assuming it silently.
Include the regular-module and algebra-bimodule comparisons.
*Needs:* 1.1 and FiniteTensorAndExactModuleCategories §3.2
for reconstruction; [EGNO] Theorem 7.12.11 and preceding lemmas.

### 1.3 Braided actions and the two induction functors

Let C be a braided finite tensor category and M a nonzero finite exact
left C-module category. Construct the two strong monoidal functors
α⁺,α⁻:C→Fun_C(M,M). Both send X to the endofunctor X⊲−. Write
m_(X,Y,N):(X⊗Y)⊲N≅X⊲(Y⊲N) for the module associator. Their module-functor
comparison from X⊲(Y⊲N) to Y⊲(X⊲N) is respectively
m_(X,Y,N)⁻¹, followed by c_(X,Y)⊲id_N or c_(Y,X)⁻¹⊲id_N, followed by
m_(Y,X,N). The tensorator α(X)∘α(Y)→α(X⊗Y) has components m_(X,Y,N)⁻¹.
Give the unit comparison, maps on morphisms and monoidal naturality; prove
the module-functor axioms and tensorator pentagon/triangle from the module
and braided hexagons. These constructions do not require M invertible or
C nondegenerate.

Construct the corresponding right action and its commuting left/right
constraints. Compare the two conventions through the explicit strong
monoidal identity-on-objects functor C^rev→C with tensorator
c_(X,Y):X⊗Y→Y⊗X. Here rev reverses tensor order, not arrows. Relate the
induction functors and bimodule action to EGNO (8.20), Proposition 8.7.1 and
Remark 8.7.2 by their component maps and unit/tensor comparisons, rather than
identifying the notation alone. For the regular module, identify the dual
with C^rev and compute both functors under this comparison. The equivalence
criterion for invertible braided modules remains the consumer's theorem.

*Needs:* §1.1; FiniteTensorAndExactModuleCategories §§1.1, 2.2;
Mathlib `BraidedCategory` and `Functor.Monoidal`.

**Checks.** For C=Vec, the two comparisons coincide. For a nonsymmetric
braiding the maps c_(X,Y) and c_(Y,X)⁻¹ need not coincide; their ratio detects
double braiding. A noninvertible exact module still has both functors, so
equivalence is not part of their definition.


## Layer 2: Morita equivalence and composition

### 2.1 Relative module-category tensor products

For compatible finite bimodule categories, construct `M ⊠_C N`
and its universal balanced right-exact functor. Specify the equivalence
between right-exact functors out and balanced right-exact functors from
`M × N`, including transformations. Establish existence through finite
algebra models and the ordinary finite Deligne product, and prove the
remaining left/right actions, associativity equivalences and coherence.
Consume the finite Deligne product, including its monoidal/rigid
finite-tensor structure, from FiniteTensorAndExactModuleCategories §0.4;
relative balanced products remain the target here.
Use the realization `M ≃ A-Mod(C)`, `N ≃ Mod-B(C)` and
`M ⊠_C N ≃ A-Mod-B(C)`. Prove the induced functoriality on right-exact
module functors and preservation of exactness when both input functors are
exact. For remaining bimodule actions, compare with the balanced bimodule
universal property. A functor-category model must incorporate the opposite
module category and its duality-twisted actions as in [DSPS] Remark 3.5;
do not identify it with an untwisted `Fun_C(M,N)`.
*Needs:* Layer 0, FiniteTensorAndExactModuleCategories §§0.1, 0.4; [DSPS] Theorem 3.3,
Remarks 3.5 and 3.7. [EGNO] §7.16 supplies Morita invariants, not this
balanced-product existence theorem.

### 2.2 Morita witnesses and the module 2-equivalence

Define Morita equivalence using an exact indecomposable module category
and the dual tensor equivalence. Prove reflexivity, symmetry and transitivity
with explicitly constructed witnesses. Construct inverse bimodule witnesses
and their relative-product equivalences to the regular bimodule categories,
then use them to prove composition of Morita witnesses; do not silently
assume every relative product is exact or indecomposable. For a faithful
exact module `M` over a finite multitensor category `C`, prove the
2-equivalence `N ↦ Fun_C(M,N)` from finite exact left `C`-modules
to finite exact left `(C*_M)^rev`-modules. The dual acts by
precomposition, with the reversed-composition adapter giving the stated
left action. Include module functors, transformations and the inverse.
With `D^rev ≃ C*_M` this is an equivalence to exact left `D`-modules.
Relate it to composition by 2.1. Source: [EGNO] Theorem 7.12.16. Keep tensor equivalence
and braided equivalence as different conclusions.
*Needs:* Layer 0, §§1.1–1.2, 2.1; [EGNO] Definition 7.12.17 and §7.12.

### 2.3 Exact pairs and duality of tensor functors

Take finite multitensor categories C,D, a tensor functor F:C→D and a finite
nonzero D-module category M faithful and exact both over D and over C
by restriction along F. Construct F*:D*_M→C*_M by restriction of module
constraints, including naturality, unit/composition maps, transformations,
composition of tensor functors and transport along module equivalences.
Keep the duals as multitensor categories. Extend the double-centralizer
and module 2-equivalence of §§1.2 and 2.2 to faithful exact multitensor
actions using the unit-block decomposition and finite algebra models.
Prove that the dual exact pair satisfies the same faithfulness and
exactness conditions and that F** identifies with F in the resulting
natural tensor square. These are the exact-pair constructions of EGNO
Definitions 7.17.1–7.17.3, with their actual multitensor inputs.

For the dominance/full-faithfulness exchange in this section require C,D
to be tensor categories and M to be indecomposable over C. Prove
F dominant ⇔ F* fully faithful and F fully faithful ⇔ F* dominant.
Use the subquotient notion of dominance, and compare the images and
their FP dimensions by EGNO Corollaries 6.3.5–6.3.6, as in Theorem 7.17.4.
This is the case proved there; §2.4 supplies the general multitensor
extension as a separate target, rather than attributing it to this proof.

For an indecomposable finite multitensor E, consume the unit-block
construction of FiniteTensorAndExactModuleCategories §0.6: the simple
unit summands 𝟙_i and their decomposition maps, semisimplicity of
End(𝟙), orthogonality, the blocks E_ij of objects isomorphic to
𝟙_i⊗X⊗𝟙_j, the finite tensor structure on E_ii, and the
indecomposability/nonvanishing criterion. Prove here that each E_ij
is exact as an E_ii-E_jj bimodule category: use the supplied block tensor
products and the ambient associator and unitors to construct its left
and right actions and commuting constraint, with their coherence.
Nonzeroness follows from the supplied criterion.
Use the faithful exact column module E⊗𝟙_i, compute its dual as E_ii^rev,
and apply the module 2-equivalence to the column E⊗𝟙_j and its image
E_ij. Construct E_jj^rev≃(E_ii)*_(E_ij) and the two balanced inverse
comparisons with E_ji (Proposition 7.17.5). This route does not apply
the restricted exchange theorem to the diagonal inclusion in E.

*Needs:* §§1.1–1.2, 2.2, 3.1 for the dual FP-dimension equality;
FiniteTensorAndExactModuleCategories
§§0.1, 0.3, 0.5–0.6, 2.1–2.2, 3.2.

**Checks.** F=id gives the identity dual. The regular module retains
C*_C≃C^rev. Rep_k(G)→Vec_k in characteristic zero is dominant and
not fully faithful for nontrivial G; its dual has the exchanged property.
For E=Mat_n(Vec_k) the unit has n summands, every block is Vec_k,
and each column has tensor dual Vec_k with the stated reversal.

### 2.4 The general multitensor exchange

For the exact pairs of §2.3, without assuming simple units or
indecomposability over C, prove the two exchange equivalences
F dominant ⇔ F* fully faithful and F fully faithful ⇔ F* dominant.
This is the extension asserted in EGNO §7.17 before Definition 7.17.3;
the target includes its missing argument.

If F is dominant, prove a C-module transformation between D-module
endofunctors is D-linear: propagate its action square from F(X) to
each subquotient of F(X), using exactness of the action and module
functors. This proves full faithfulness of restriction.

For fully faithful F, construct the right adjoint to restriction between
the finite categories of module endofunctors using their finite algebra
and bimodule presentations. Prove its counit F*R(T)→T onto each C-module
endofunctor is epic. Give the proof on unit blocks and internal Homs:
a fully faithful F identifies the source and target unit summands,
the induced diagonal tensor functors are fully faithful, and the
finite projective presentations of action-compatible transformations
identify the counit image on every off-diagonal module-functor block.
Prove the block assembly and action compatibility, not only an
ordinary functor-category induction. This establishes that every
C-module endofunctor is a quotient of a restricted D-module endofunctor,
hence dominance of F*. The finite adjoint and epic-counit construction
are explicit targets of this section.

Apply these two implications to F* and use §2.3's double-dual square
to obtain their converses. Compare the conclusion with the
indecomposable tensor case and with the diagonal-component Morita
equivalences, with no simplicity assumption on a unit hidden in
an FP-dimension argument.

*Needs:* §2.3; FiniteTensorAndExactModuleCategories §§0.1, 0.3,
2.1–2.2, 3.1–3.2.

**Check.** The diagonal functor Vec→Vec⊕Vec is dominant and not fully
faithful. On M=Vec⊕Vec its dual is the fully faithful diagonal-block
inclusion Vec⊕Vec→Mat₂(Vec), which is not dominant. This tests
both the nonsimple unit and the C-decomposable module.

## Layer 3: the braided-centre criterion

### 3.1 Finite centres and the canonical central algebra

Construct the finite abelian and rigid centre through the dual of the regular
`C ⊠ C^rev` action, proving this action is exact. Supply the comparison
with the existing half-braiding category, exactness and dominance of the
forgetful functor `F`, and its right adjoint `R`. Dominance is the subquotient
condition of [EGNO], not essential surjectivity.

Construct `A=R(𝟙)` as a commutative algebra in `Z(C)` and the right `A`-action
on `R(X)`. Prove `R(X) ⊗_A R(Y) ≅ R(X ⊗ Y)` and the unit comparison,
then the tensor equivalence `C ≃ RightMod_Z(C)(A)`. The ordinary lax map
`R(X) ⊗ R(Y) → R(X ⊗ Y)` need not be an isomorphism: it becomes the tensor
comparison after passage to the balanced product over `A`.
Use FiniteTensorAndExactModuleCategories §§0.4–0.5 for finite Deligne
tensor structure, simples/projective covers and general FP theory.
First compute `FPdim R(𝟙)=FPdim(C)` by [EGNO] Proposition 7.16.5(ii).
Then use dominance and the adjoint dimension formula of Lemma 6.2.4
to prove `FPdim Z(C)=FPdim(C)²` (Theorem 7.16.6). Deduce Morita-dual
FP invariance by Corollary 7.16.7 and Theorem 7.16.1, in this order.
Here `FPdim(C)=Σ_i FPdim(S_i) FPdim(P_i)`, not the sum of squares
unless `C` is semisimple. These supply 3.3's Lagrangian comparison.
Prove exactness of the `Z(C)`-module structure on `C` and the reconstruction
hypotheses, with the projection formula and dominance argument used in the
proof. Supply finite ends/coends or a finite-algebra-model realization of
the adjunction. The fusion simple-object sum does not construct it in the
nonsemisimple case. *Needs:* Layer 0, §§1.1–1.2, 2.1–2.2,
FiniteTensorAndExactModuleCategories §§0.4–0.5, 3.1–3.2;
[EGNO] §§7.13, 7.16, Proposition 8.8.8 and Lemmas 8.12.1–8.12.2.

### 3.2 Centre transport along a Morita witness

Construct the braided equivalence `Z(C) ≃ Z(D)` from a Morita witness,
including half-braidings and compatibility with composition of witnesses.
Use the module action on `M`; do not infer equivalence merely from equal
centre dimensions. *Needs:* 2.2, 3.1 and existing Drinfeld-centre APIs;
[EGNO] Proposition 8.5.3 and Exercise 8.5.2, equation (8.16),
with the tensor-opposite/braiding-reverse comparisons made explicit.

### 3.3 Recovering a Morita witness from a braided equivalence

Supply two-sided ideals, quotient algebra objects and maximal proper
ideal quotients for a nonzero algebra in a finite tensor category. Prove
that a simple algebra object is exact, and that an indecomposable
commutative exact algebra in a braided finite tensor category is simple.
The former is the finite-tensor simple-algebra theorem of [CSZ], not an
ordinary semisimplicity assertion. Supply the projective-Kleisli
comparison between categorical ideals of free projective modules and
two-sided ideal objects, its stability under tensoring, and the radical
criterion of [CSZ] §§2–7. Prove exactness iff the categorical radical
vanishes, equivalently absence of nonzero nilpotent ideals, and compare
the decomposition into simple algebra objects. This supplies the
simple-algebra implication in characteristic-independent finite tensor
categories, rather than importing the ordinary ring radical argument.
Compare algebra exactness with
projective exactness of its module category through internal Homs.

Given a braided equivalence `a : Z(C) ≃ Z(D)`, transport the canonical
central algebra of `D` to `L` in `Z(C)`. It is an indecomposable
commutative exact Lagrangian algebra: `FPdim(L)²=FPdim Z(C)`
in the factorizable braided finite tensor category, as in [OU] §5.5. After forgetting to `C`, choose a
maximal two-sided ideal of `F(L)` and put `Δ=F(L)/I`. By the preceding
simple-algebra theorem, `Δ` is an indecomposable exact algebra in `C`.
Construct the central functor `F_Δ : Z(C) → Bimod_C(Δ)` and its right
adjoint `I_Δ`, through the Morita comparison of 3.2.

The quotient map supplies an algebra map `F_Δ(L) → 1`; take its adjoint
to construct `L → I_Δ(1)`. Prove it is an algebra map and a monomorphism
using simplicity of `L`. Prove the canonical algebra `I_Δ(1)` is
Lagrangian and both algebras have the same FP dimension, then prove the
monomorphism is an isomorphism. Apply the canonical-central-algebra
reconstruction of 3.1 to obtain the tensor equivalence with `D`, stating
the right-module and reversed-composition adapters explicitly. Construct
the Morita witness whose dual is `D^rev`, including its quasi-inverse,
tensorator and unit.

Do not deduce exactness of the forgotten `C`-module by restriction from
an exact `C ⊠ C^rev` action: that implication is false in general.
The simple-quotient argument supplies the exact algebra actually needed.
*Needs:* 2.2, 3.1–3.2, the two-sided ideals and quotients defined in
this section, FiniteTensorAndExactModuleCategories §§0.5, 3.1–3.2;
[CSZ] Theorem 7.1; [OU] Proposition 5.6(2), Theorem 5.13,
Corollary 5.14; [EGNO] Corollary 7.16.2 and Remark 7.16.3.

### 3.4 Categorical Lagrange theorem

For a full finite tensor subcategory C⊂D, prove that FPdim(D)/FPdim(C) is
an algebraic integer (EGNO Theorem 7.17.6). State finiteness, fullness,
closure under subquotients and duals, and the inherited tensor structure.
FPdim is the general finite-tensor dimension
Σ_i FPdim(S_i) FPdim(P_i); do not replace it by a sum of squares in the
nonsemisimple case. Supply the exact-module and diagonal-component
comparisons required by the duality proof, proving their exactness and
faithfulness from the finite algebra models and projective-action criterion.
Use the inclusion C⊠D^rev→D⊠D^rev acting on D, and prove its exactness
over both categories. The right regular factor supplies projectivity;
restriction of the regular D-module to C alone is not assumed exact.
Apply EGNO Corollary 6.2.2 to the resulting surjective tensor functor
for algebraic integrality, then transport the ratio by Morita dimensions.

For weakly integral C,D deduce that this ratio is a positive integer,
using rational algebraic integers. For C=Vec_H⊂Vec_G it is [G:H], recovering
ordinary Lagrange. Include the scalar and unit comparisons of the inclusion;
an equality of abstract Grothendieck rings is not a subcategory witness.

*Needs:* §§2.3, 3.1 for the Morita dimension comparison;
FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5, 2.1, 3.2.

**Checks.** Vec⊂Fibonacci has ratio (5+√5)/2, an algebraic integer and not
an integer; general finite tensor categories do not have an integer index.
Vec⊂Rep_k(G) in characteristic dividing |G| detects the invalid assertion
that restriction of the regular module is exact: the Vec-projective unit
acts as identity on nonprojective objects of Rep_k(G).


## Checks

- The regular module gives `C*_C ≃ C^rev`, detecting an incorrect tensor order.
- Finite-dimensional `Vec_k` gives the ordinary balanced tensor product;
  for `A=k[ε]/(ε²)`, `dim(A⊗_A A)=2`, whereas `dim(A⊗_k A)=4`.
- The zero module category is excluded from a Morita witness for a nonzero
  tensor category.
- For `C=D=Rep(G)` in characteristic zero, the forgotten algebra is
  `kG` under conjugation; its simple quotient blocks are `End(V)`, and
  `Bimod_C(End(V)) ≃ Rep(G)`. For `C=Rep(G)`, `D=Vec_G`, the forgotten function
  algebra is already a simple algebra object under the regular action.

## Layer 4: regular, opposite-dual and block bimodule examples

### 4.1 The regular left-right action through the Deligne product

For a finite multitensor category C, first construct the componentwise
monoidal structure and rigid duals on the finite Deligne product
`C⊠C^rev`, extending the tensor bifunctor and coherence from
decomposable objects through its finite universal property. Prove the
unit is `𝟙_C⊠𝟙_C`, retaining all its summands; no simple-unit
hypothesis is imposed. This is the multitensor case of [EGNO]
Proposition 4.6.1, p. 73, and is owned here.
FiniteTensorAndExactModuleCategories
§0.4 supplies the underlying finite abelian Deligne product and its
finite-tensor monoidal specialization, not this multitensor construction.
Then construct the action of `C⊠C^rev` on C with decomposable object formula
`(X⊠Y)⊲Z=(X⊗Z)⊗Y` and morphism formula `(f⊗h)⊗g`.
Here `C^rev` keeps arrows and reverses tensor order, so
`(X⊠Y)⊗(X'⊠Y')=(X⊗X')⊠(Y'⊗Y)`.
Extend the trilinear exact functor through the finite Deligne universal
property, and construct the action constraints on the full product, not
only its decomposable objects. Compare this with the source's injective
⊠-decomposable resolution construction: give the presentation comparison,
independence of resolution and naturality. Prove the needed exactness in
the finite rigid setting; do not assume semisimplicity or that every
object of the product is itself decomposable.

On decomposables the module associator has source
`((X⊗X')⊗Z)⊗(Y'⊗Y)` and target
`(X⊗((X'⊗Z)⊗Y'))⊗Y`. Give it by rebracketing the five factors
in this order, using C's associators; neither a braiding nor an exchange
of Y and Y' is allowed. The unit map on `(𝟙⊗Z)⊗𝟙` is the
left unitor tensored with `id_𝟙`, followed by the right unitor.
Prove the pentagon and unit equations first on decomposables and then
on the full Deligne product using the same presentation comparison.
Identify the separate left and right regular actions and their commuting
constraint. This is the category-level counterpart of an algebra acting
on itself on both sides, not an identification of C with an algebra.
*Needs:* §0.3 for the native action/endofunctor construction;
FiniteTensorAndExactModuleCategories §§0.2, 0.4, 1.1 for rigid exact
tensoring, the underlying finite Deligne product and module coherence;
[EGNO] Proposition 4.6.1, p. 73, and Example 7.4.2, p. 136.

**Checks.** For pointed labels in a noncommutative finite group the action
is `(x,y)·z=xzy`; the product label must be `(xx',y'y)`.
Choose noncommuting y,y' to refute the unreversed second product.
For C=Vec the construction is the usual left-right vector tensoring.
For C=Vec⊕Vec the unit of C⊠C^rev has four simple summands,
so the multitensor construction cannot use a simple-unit conclusion.
The general product need not be semisimple, even when a decomposable
formula makes its coherence easy to display.

### 4.2 The opposite-dual of a bimodule category

Let M be a `(C,D)`-bimodule category with rigid C,D. Construct the
`(D,C)`-bimodule structure on its opposite category `M∨=M^op`.
Fix the dual choices by their evaluation maps: write `D_post(X)` for
an object with evaluation `X⊗D_post(X)→𝟙`, and `D_pre(X)` for an
object with evaluation `D_pre(X)⊗X→𝟙`, with their coevaluations and
triangle identities. In Mathlib these are `leftDual X` and
`rightDual X`, respectively. These names must be compared with the
postfix/prefix stars in [EGNO] Remark 7.1.5, rather than equating
left/right terminology without checking the evaluation direction.

For d in D and c in C, give the object formulas
`d⊲m^op=(m⊳D_post(d))^op` and
`m^op⊳c=(D_pre(c)⊲m)^op`.
For morphisms use the native dual mates and opposite arrows; the maps
in c,d are covariant after both reversals. Obtain each associator from
the corresponding original action associator and the reversed tensor
comparison `D_post(d⊗d')≅D_post(d')⊗D_post(d)` or
`D_pre(c⊗c')≅D_pre(c')⊗D_pre(c)`.
Explicitly compare sources and targets before taking opposites, which
reverses the direction of each constraint. Obtain the commuting
constraint from the original one between
`(D_pre(c)⊲m)⊳D_post(d)` and
`D_pre(c)⊲(m⊳D_post(d))`, and the units from the chosen dual-unit
comparisons and original action units. Prove both action pentagons,
unit equations and the mixed coherence square on these actual maps.
Do not insert a pivotal identification or identify a repeated dual
with the original action without an additional comparison.
*Needs:* FiniteTensorAndExactModuleCategories §§0.2, 1.1 for duals and
module coherence; Mathlib `CategoryTheory.Opposite`, rigid dual mates,
`leftDualTensorIso` and `rightDualTensorIso`; [EGNO] Remark 7.1.5,
Exercise 7.4.4, pp. 132, 136.

**Checks.** In a pointed rigid category both dual labels are inverse
labels, so the combined action on the regular opposite carrier is
`(d,c)·m=c⁻¹md⁻¹`. Check both successive actions and their commuting
square with noncommutative labels. This checks the tensor and side order,
not the general dual-mate naturality proof. Left and right duals need
not agree in a general nonpivotal rigid category.

### 4.3 Restricted actions on the multitensor blocks

For the unit decomposition `𝟙=⊕_i 𝟙_i` of a finite multitensor
category, use the native/full-subcategory block models
`C_ij=𝟙_i⊗C⊗𝟙_j` with their support comparisons. Restrict tensoring
to `C_ii×C_ij→C_ij` and `C_ij×C_jj→C_ij`.
The two diagonal units are `𝟙_i` and `𝟙_j`, not the full unit of C.
Construct their unit isomorphisms from the support comparisons and the
ambient unit decomposition; restrict the ambient associator for both
actions and for the commuting constraint. Prove that these restrictions
are natural and satisfy the two pentagons, units and mixed square.

Compare the block inclusion with the regular left-right action on C,
and give its action compatibility maps, retaining the different units.
Keep zero off-diagonal blocks when C is decomposable; do not assume
nonzeroness or an invertible bimodule merely to construct these actions.
The nonzero/exact/inverse-bimodule conclusions in §2.3 remain stronger
results with their own hypotheses and proofs.
*Needs:* §4.1; FiniteTensorAndExactModuleCategories §§0.2, 0.6, 1.1
for exact tensoring, unit/block decomposition and actions; [EGNO]
Example 7.4.5, p. 136, and Remark 4.3.4.

**Checks.** In `Mat_n(Vec)`, a simple matrix-unit label `(i,j)` tensors
with `(k,l)` to `(i,l)` if `j=k` and to zero otherwise. The left/right
units on block `(i,j)` are `(i,i)` and `(j,j)`; check that using the
wrong diagonal unit annihilates the block. In `Vec⊕Vec` the two
cross blocks are zero, so construction of a bimodule action alone must
not assert indecomposability, nonzeroness or Morita invertibility.

### 4.4 The projective subgroup representation action

For a finite group G, a subgroup L and a normalized multiplicative
2-cocycle ψ on L, use the native twisted group algebra `k_ψ[L]` and
its finite-dimensional module category to model `Rep_ψ(L)`. Consume the
native dictionary with factor-set representations; ψ is specified data,
including on the zero module. An ordinary representation W of G acts
on N by `Res_L^G(W)⊗N`, with L-operator
`ρ_W(l)⊗ρ_N(l)`. Reuse native `TauCeti.IsProjectiveRep.tensorProduct`
with factor sets 1 and ψ, and `TauCeti.IsProjectiveRep.comp` for restriction:
they already give product
`ψ(l,l') (ρ_W(ll')⊗ρ_N(ll'))`. Supply the category-level tensor morphisms,
vector associator and unit constraints. The ordinary restriction
functor's native carrier is `Rep.resFunctor`; explicitly package its
strong monoidal tensor/unit comparisons instead of assuming that an
ordinary restriction signature already includes them.

Prove this is an exact module category over `Rep_k(G)` for all ψ,
without assuming `Rep_k(G)` or `Rep_ψ(L)` semisimple. Restriction
preserves projectives since k[G] is free over k[L]. For a projective
restricted module, reduce its tensor action to the regular module and
construct the twisted-free comparison
`e_l⊗v ↦ e_l⊗ρ_N(l)⁻¹(v)` from the ordinary regular module tensored
with N to `k_ψ[L]⊗N_underlying`. Check its inverse and L-action,
then pass to direct summands. There is no division by |G| or |L|.
Semisimple indecomposable examples are a specialization, not the
hypothesis needed for the action construction. The semisimple
classification in characteristic zero is owned by ConcreteFusionCategories.
The exact classification of [EGNO] Corollary 7.12.20 in general
characteristic is outside this roadmap. Section 4.5 provides cochain
comparisons on a specified transitive G-set. No Hopf structure on the
twisted group algebra is required.
*Needs:* §0.3 for restriction of actions and tensor comparisons;
FiniteTensorAndExactModuleCategories §§1.1, 2.1 for module coherence
and projectivity; InductionRestriction §§7.2–7.3 for the
factor-set/twisted-algebra dictionary; Tau Ceti
`TauCeti.IsProjectiveRep.tensorProduct` and `TauCeti.IsProjectiveRep.comp`
for tensor product and restriction; Mathlib `Rep.resFunctor`;
[EGNO] Example 7.4.9 and Corollary 7.12.20, pp. 136–137, 158.

**Checks.** ψ=1 gives the ordinary restriction action. For the Pauli
factor set on C₂×C₂, tensor an ordinary representation with the
2-dimensional projective one and check that the factor set is still ψ,
not ψ² or ψ⁻¹. In characteristic p, `G=L=C_p` and ψ=1 gives the
regular action on a nonsemisimple representation category; the unit
module need not be projective, although the module category is exact.

### 4.5 Cochain associators on a specified transitive G-set

Fix a finite transitive left G-set X, a base point with stabilizer L,
and an identification X≅G/L. This section starts with these data;
it does not classify indecomposable module categories or recover their
stabilizers. On the semisimple category with simple labels X, construct
a module category over the untwisted pointed category `Vec_G` (ω=1),
with action by the permutations F_g and scalar module associators
`m_(g,h,z):(gh)⊲z→g⊲(h⊲z)`; the weak-action compositor
`F_g F_h→F_(gh)` is the inverse of this map.

Let `A=Fun(X,kˣ)` with `(g·f)(b)=f(g⁻¹b)`.
On the specified simple coordinates define
`Ψ(g,h,b)=m_(g,h,h⁻¹g⁻¹b)`. Prove that the module pentagon is
`Ψ(gh,t,b)Ψ(g,h,b)=Ψ(g,ht,b)Ψ(h,t,g⁻¹b)`.
Compare A with the native coinduced trivial L-module, using coset
inversion where required by its left/right function convention. Apply
native Shapiro in degree 2 to the additive ℤ-module `Additive(kˣ)`;
units are not a k-vector space. On normalized cocycles the restriction
is `ψ(l,l')=Ψ(l,l',L)`. Give the cochain comparison and gauge maps.

For explicit reconstruction choose representatives r(b) with r(L)=e
and define `a(g,b)=r(gb)⁻¹ g r(b)∈L`. From ψ reconstruct
`Ψ(g,h,b)=ψ(a(g,g⁻¹b),a(h,h⁻¹g⁻¹b))` and
`m_(g,h,z)=Ψ(g,h,ghz)`.
Prove the cocycle equation and the gauge formulas for changing
representatives or changing ψ by a coboundary. Extend the prescribed
simple-coordinate maps by finite direct sums to obtain their actual
natural constraints. This is a cochain realization for given data,
not an exhaustion theorem, a module-equivalence classification or a
comparison with ConcreteFusionCategories' algebra model. Those
classification targets remain with that consumer roadmap, which can
use these cochain formulas in its existing direction of supply.
*Needs:* CohomologyOfGroups §§1.4, 6.1 for Shapiro and normalized cochains;
Mathlib `groupCohomology.coindIso` with integral coefficients;
[EGNO] Example 7.4.10 and Remark 7.4.12, p. 137.

**Checks.** L=G gives a one-simple coordinate set and the original factor
set; L=1 gives the free transitive coordinate set and a trivial H² class.
For a nonnormal C₂ subgroup of S₃, check the representative formula
and pentagon at all three cosets. A wrong unshifted associator or the
forward compositor changes the cochain. The fixed coordinate set has
|G:L| elements; this is not the number of irreducible projective
L-representations in §4.4.

### 4.6 Vector-space actions and fibre functors

For a finite tensor category C over k, construct the equivalence between
finite linear C-module structures on `Vec_fd(k)` and k-linear exact
strong monoidal functors `F:C→Vec_fd(k)`. Fix the underlying vector-space
category and include the natural constraint comparisons. Use §0.3 at
A=k to identify the ordinary k-linear right-exact endofunctor category,
with source composition, with Vec_fd by `V↦V⊗−` and evaluation at k.
This endofunctor category has no C-module constraints imposed on its
objects. It is distinct from `Fun_C(Vec_fd,Vec_fd)`, the dual category
of a specified C-action.

Given the action, set `F(X)=X⊲k`. Eilenberg–Watts gives natural
`τ_(X,V):X⊲V≅F(X)⊗V`. Its inverse, followed by the inverse module
associator at k, gives the tensorator
`F(X)⊗F(Y)→X⊲(Y⊲k)→(X⊗Y)⊲k=F(X⊗Y)`.
The inverse action unit gives `k→F(𝟙)`.
Prove all naturality, monoidal pentagon and unit diagrams and compare
these maps with §0.3's native source-ordered action construction.
Exactness in X gives exactness of F. Prove faithfulness from the simple
unit and rigidity: an exact strong monoidal functor with nonzero unit
cannot kill a nonzero object, and its preservation of images then
reflects nonzero morphisms. There is no semisimplicity assumption on C.

Conversely, F gives `X⊲V=F(X)⊗V`, with the inverse tensorator in
the action associator and inverse unit followed by the vector unitor.
Tensoring vector spaces is exact, and every finite vector space is
projective, so this is an exact finite module category. Construct the
mutually inverse natural comparisons on actions and fibre functors.
On the fixed underlying Vec carrier, identity-underlying module
constraints correspond to monoidal natural isomorphisms of F. Compare
arbitrary k-linear autoequivalences using their one-dimensional
Eilenberg–Watts factor and its cancellation maps rather than assuming
that every equivalence is literally the identity functor.

Give the all-dimensional version using colimit-preserving k-linear
endofunctors and all vector spaces. A strong monoidal F from rigid C
still has finite-dimensional F(X), since it preserves dualizable objects.
The all-dimensional target is not a finite module category; do not
apply finite Morita conclusions to that target without restricting it.
*Needs:* §0.3; FiniteTensorAndExactModuleCategories §§0.2, 1.1 for
rigid exactness and the linear action convention; Mathlib
`FGModuleCat`, `ModuleCat`, rigid duality and images;
EGNO Example 7.4.6, p. 136, and the finite-vector action in 7.4.13.

**Checks.** C=Vec_fd gives the usual tensor action and identity fibre
functor. For C=Rep_k(G), the forgetful fibre functor gives the vector
module; in characteristic zero its C-module endofunctor category has
one simple per g∈G, with the Vec_G tensor/reversal comparison of §2.2.
For a nontrivial G this category is not Vec, although the ordinary
right-exact linear endofunctor category of Vec_fd is Vec. Thus a
subscript on End changes the mathematical object and cannot be erased
by the ordinary Eilenberg–Watts equivalence.

## Scope and ownership

This roadmap owns module-functor/bimodule comparisons, dual tensor categories,
relative module tensor products, categorical Morita and the braided-centre
criterion, general braided-action induction, exact-pair tensor-functor
duality and the finite-tensor Lagrange index. Section 0.3 owns the
source-composition monoidal Eilenberg–Watts comparison, its all-module
extension and the action adapters, consuming the finite equivalence from
FiniteTensorAndExactModuleCategories §0.3. Layer 4 owns the multitensor
Deligne action, source-correct opposite-dual, restricted block actions,
projective subgroup actions and cochain comparisons on prescribed G-sets.
Section 4.6 owns the action/fibre-functor correspondence for finite tensor
categories; ConcreteFusionCategories §3.3 is its fusion specialization.
Pointed module classification belongs to ConcreteFusionCategories; it
consumes this roadmap and supplies no prerequisite here.
It does not own Picard/Brauer–Picard group computations,
classification of extensions, G-crossed categories or Witt groups.

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.5 supply finite algebra models, Deligne products and general
FP dimensions; §§1.1–1.2, 2.1–2.2, 3.1–3.2 supply projective exactness,
internal Homs, algebra reconstruction and module adjoints for Layers 0–3 here.
Section 0.3 owns the finite Eilenberg–Watts equivalence consumed by
§0.3 here. Section 0.6 owns the unit-block decomposition consumed by
§2.3 and Layer 4. Section 0.4 supplies the underlying finite Deligne
product; §4.1 here constructs its multitensor monoidal/rigid extension.
Match right-module and reversed-composition conventions explicitly.

### From InductionRestriction

Sections 7.2–7.3 supply the projective factor-set/twisted-algebra
dictionary. The native `TauCeti.IsProjectiveRep.tensorProduct` and
`TauCeti.IsProjectiveRep.comp` supply the tensor product and restriction
used by §4.4.
The category-level action, its monoidal constraints and exactness are here.

### From CohomologyOfGroups

Sections 1.4 and 6.1 supply normalized cochains and Shapiro used by §4.5.
The shifted scalar formula and representative-level reconstruction on a
given transitive G-set are here; no pointed classification is duplicated.

### Supplied to ConcreteFusionCategories

That roadmap consumes §§0.1–0.2 and 2.2–3.2 here and owns the
semisimple pointed-module classification in characteristic zero. Its
§3.3 states the fusion case of the fibre-functor correspondence of
§4.6. It is a consumer, not a *Needs* supplier of this roadmap.

### From Mathlib and Tau Ceti

`Mathlib/CategoryTheory/Monoidal/Bimod.lean` supplies
`Bimod.tensorBimod` and `Bimod.monBicategory`;
`TauCeti/CategoryTheory/Monoidal/Bimod.lean` supplies
`Bimod.monoidalCategory` for equal-algebra bimodules under coequalizer
and tensor-preservation hypotheses. Layer 0 adds mixed-algebra/right-module
comparisons. `TauCeti/CategoryTheory/Monoidal/Mod/Bimodule.lean`
gives the braided commutative-algebra embedding, not the general
module-functor equivalence. CategoryTheory centre APIs give half-braidings
and the ambient monoidal/rigid structure. PivotalSpherical §6.4 is the
split semisimple Deligne product owner.

### From PivotalSpherical

Sections 6.4 and 11.1 supply the split semisimple Deligne product
and forgetful/induction adjunction. The fusion centre is a specialization
of 3.1; these targets do not construct a nonsemisimple adjunction.

### From OcneanuRigidity

Semisimple module rigidity/finiteness and relative-centre deformation are
owned there. This roadmap supplies general exact module duality, balanced
module products and Morita/centre comparisons.

## Suggested native convention checks

`Suggested.lean` exposes `SourceEndofunctors`, `tensoringLeftSource`,
`sourceEndTensor_obj`, `sourceEndTensorHom_app`,
`tensoringLeftSourceMonoidal`, `actionThroughTensorFunctor` and
`finiteVectorAction`. The two component equalities are proved native
convention checks, not headline theorem targets. These aliases connect
§0.3 and Layer 4 with the existing source-ordered action APIs. The
monoidal Eilenberg–Watts comparison, finite exact duality and Layer 4
category equivalences require the assembled carriers described above;
these checks do not assert those unavailable equivalences.

## References

[EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
Mathematical Surveys and Monographs 205, AMS, 2015, Remark 7.1.5,
Proposition 4.6.1, Examples 7.4.2, 7.4.5–7.4.6, 7.4.9–7.4.10
and 7.4.13, Exercises 7.4.4 and 7.4.8, Remark 7.4.12,
§§7.11–7.12, 7.16–7.17,
8.5, 8.7 and 8.12, especially Theorems 7.12.11, 7.12.16, 7.17.4, 7.17.6, Proposition 8.7.1
and Theorem 8.12.3.

[DSPS] C. L. Douglas, C. Schommer-Pries and N. Snyder, *The balanced tensor
product of module categories*, [arXiv:1406.4204v3](https://arxiv.org/abs/1406.4204v3),
Theorem 3.3 and Remarks 3.5–3.7.

[CSZ] K. Coulembier, M. Stroiński, T. Zorman, *Simple algebras and exact
module categories*, [arXiv:2501.06629](https://arxiv.org/abs/2501.06629),
Theorem 7.1.

[OU] V. Ostrik, A. Utiralova, *A non-semisimple Witt class*,
[arXiv:2602.10519v2](https://arxiv.org/abs/2602.10519v2), §5.5,
Theorem 5.13, Corollary 5.14 and Remark 5.15.
