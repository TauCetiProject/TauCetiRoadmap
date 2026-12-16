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
Lagrange.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

Work over an algebraically closed field of arbitrary characteristic, with
finite tensor categories and finite exact module categories. Include
indecomposability and nonzeroness where needed. For a left `C`-module `M`,
`C*_M = Fun_C(M,M)` has ordinary composition as tensor product; the regular
case is `C*_C ≃ C^rev`. Thus the Morita witness for `C,D` is
`D^rev ≃ C*_M`. `rev` reverses tensor order, not arrows.
Algebra reconstruction uses right modules. Functors from right `A`-modules
to right `B`-modules are represented by `(A,B)`-bimodules via `- ⊗_A V`.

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

Take finite tensor categories C,D, a tensor functor F:C→D and a finite
nonzero D-module category M which is faithful and exact both over D and
over C by restriction along F. Keep both exactness assumptions explicit.
Construct the dual tensor functor F*:D*_M→C*_M by forgetting part of the
module-functor structure: a D-module endofunctor and its natural
transformations become C-module ones through F. Give the induced module
constraint, its naturality, unit/composition comparisons and functoriality
in composable tensor functors and module equivalences. The duals may be
multitensor categories when M is decomposable.

Prove dualizing twice recovers F through the canonical double-dual
equivalences of §1.2, including the resulting natural tensor square. Prove
that F is dominant exactly when F* is fully faithful, and F is fully
faithful exactly when F* is dominant. Dominance is the subquotient condition
of the finite-tensor supplier, not essential surjectivity. These are the
exact-pair and dual exact-pair constructions of EGNO Definitions 7.17.1–7.17.3
and Theorem 7.17.4, with the stated faithful-module generality.

For an indecomposable finite multitensor category E with
𝟙=⊕_i𝟙_i its decomposition into simple unit summands, define E_ij as the
full category of objects isomorphic to 𝟙_i⊗X⊗𝟙_j. Prove each E_ii is a
finite tensor category and each E_ij is a nonzero exact E_ii-E_jj bimodule
category. Construct the tensor equivalence E_jj^rev≃(E_ii)*_(E_ij), and
the balanced inverse comparisons E_ij⊠_(E_jj)E_ji≃E_ii and
E_ji⊠_(E_ii)E_ij≃E_jj. These give the diagonal-component Morita
witnesses of EGNO Proposition 7.17.5. State unit summands as objects with
their decomposition maps, not as scalar labels alone.

*Needs:* §§1.1–1.2, 2.2; FiniteTensorAndExactModuleCategories §§0.1, 0.3,
0.5, 2.1–2.2, 3.2.

**Checks.** F=id gives the identity dual functor. The regular module
comparison retains the reversal C*_C≃C^rev. Forgetful Rep_k(G)→Vec_k over
an algebraically closed characteristic-zero field is dominant but not
fully faithful for nontrivial G; its dual has the exchanged property.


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
In particular, restriction of the regular D-module along C⊂D is not assumed
exact. Establish the algebraic-integrality step on the resulting component
dimension ratios, and then transport it to the displayed ratio through
the Morita dimension comparison.

For weakly integral C,D deduce that this ratio is a positive integer,
using rational algebraic integers. For C=Vec_H⊂Vec_G it is [G:H], recovering
ordinary Lagrange. Include the scalar and unit comparisons of the inclusion;
an equality of abstract Grothendieck rings is not a subcategory witness.

*Needs:* §§2.3, 3.1 for the Morita dimension comparison;
FiniteTensorAndExactModuleCategories §§0.1, 0.5, 2.1, 3.2.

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

## Scope and ownership

This roadmap owns module-functor/bimodule comparisons, dual tensor categories,
relative module tensor products, categorical Morita and the braided-centre
criterion, general braided-action induction, exact-pair tensor-functor
duality and the finite-tensor Lagrange index. It does not own Picard/Brauer–Picard group computations,
classification of extensions, G-crossed categories or Witt groups.

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.5 supply finite algebra models, Deligne products and general
FP dimensions; §§1.1–1.2, 2.1–2.2, 3.1–3.2 supply projective exactness,
internal Homs, algebra reconstruction and module adjoints for Layers 0–3 here. Match the
right-module and reversed-composition conventions explicitly.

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

## References

[EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
Mathematical Surveys and Monographs 205, AMS, 2015, §§7.11–7.12, 7.16,
8.5 and 8.12, especially Theorems 7.12.11, 7.12.16, 7.17.4, 7.17.6, Proposition 8.7.1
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
