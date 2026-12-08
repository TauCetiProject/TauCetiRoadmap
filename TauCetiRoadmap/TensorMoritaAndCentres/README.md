# Roadmap: tensor Morita equivalence and braided centres

**Summary.** Two finite tensor categories are categorically Morita equivalent
exactly when their Drinfeld centres are equivalent as braided tensor categories.
This roadmap builds the module-functor and bimodule infrastructure, the dual
category and double-centralizer theorem, and the two directions of that criterion.
It includes relative tensor products with a balanced universal property, so
Morita equivalence has an explicit composition law.

FiniteTensorAndExactModuleCategories supplies exact module categories and
algebra reconstruction. Existing centre and bimodule APIs supply the underlying
structures; the finite, nonsemisimple central induction and algebra comparisons
are specified here. PivotalSpherical supplies fusion specializations, not the
general nonsemisimple proof. Layers 0–1 establish bimodules and duality, Layer 2
establishes Morita composition, and Layer 3 connects it to braided centres.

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

Reuse the balanced coequalizer `Bimod.tensorBimod` and the existing
`Bimod.monBicategory` infrastructure. In particular, `Monoidal/Bimod.lean`
already supplies `Bimod.monoidalCategory` for `Bimod R R`, together with
representative formulas for whiskering, associators and unitors. Derive its
coequalizer and tensor-colimit-preservation hypotheses from the finite
abelian rigid setting; do not demand arbitrary coproducts in a finite
category. Supply the right-module comparison, mixed-algebra action
interfaces and any universal-property/coherence bridges not already
provided by that bicategory. No opposite
algebra or `A ⊗ B^op` model is assumed in an unbraided category.
*Needs:* exact tensoring, coequalizers and algebra modules from
FiniteTensorAndExactModuleCategories; [EGNO] §§7.8 and 7.11.

### 0.2 The module-functor/bimodule equivalence

Prove the equivalence between right-exact module functors and bimodules,
on objects and natural transformations. Evaluation on the free generator
and the presentation of any module give the inverse. Prove that composition
corresponds to relative algebra tensor product, respecting the reversed
order when interpreted as an endofunctor tensor category.
For exact module categories, use the supplier theorem that additive module
functors are exact. *Needs:* 0.1 and algebra reconstruction;
[EGNO] Proposition 7.11.1 and §§7.11.3–7.11.6.

## Layer 1: dual categories and double centralizers

### 1.1 The dual tensor category

Give `Fun_C(M,M)` its finite abelian, linear and monoidal structures.
Construct rigid duals as adjoint module functors, with evaluation/coevaluation
from adjunctions. Prove it is a finite multitensor category and its unit
is simple iff `M` is indecomposable. *Needs:* Layer 0 and module adjoints
from FiniteTensorAndExactModuleCategories; [EGNO] §7.12.

### 1.2 The double-dual comparison

Construct the action of `C*_M` on `M`, prove its exactness, and define the
canonical monoidal functor `C → (C*_M)*_M`. Prove it is a tensor equivalence
for faithful `M`. Faithfulness means each simple summand of the unit of a
multitensor category acts nontrivially; for a tensor category and nonzero
exact `M`, establish the condition rather than assuming it silently.
Include the regular-module and algebra-bimodule comparisons.
*Needs:* 1.1 and reconstruction; [EGNO] Theorem 7.12.11 and preceding lemmas.

## Layer 2: Morita equivalence and composition

### 2.1 Relative module-category tensor products

For compatible finite exact bimodule categories, construct `M ⊠_C N`
and its universal balanced right-exact functor. Specify the equivalence
between right-exact functors out and balanced right-exact functors from
`M × N`, including transformations. Establish existence through finite
algebra models and the ordinary finite Deligne product, and prove the
remaining left/right actions, associativity equivalences and coherence.
Build the general finite Deligne product through finite algebra models;
the existing split semisimple construction is only its special case.
Use the realization `M ≃ A-Mod(C)`, `N ≃ Mod-B(C)` and
`M ⊠_C N ≃ A-Mod-B(C)`. Prove the induced functoriality on right-exact
module functors and preservation of exactness when both input functors are
exact. For remaining bimodule actions, compare with the balanced bimodule
universal property. A functor-category model must incorporate the opposite
module category and its duality-twisted actions as in [DSPS] Remark 3.5;
do not identify it with an untwisted `Fun_C(M,N)`.
*Needs:* Layer 0, finite-category algebra models; [DSPS] Theorem 3.3,
Remarks 3.5 and 3.7. [EGNO] §7.16 supplies Morita invariants, not this
balanced-product existence theorem.

### 2.2 Morita witnesses and the module 2-equivalence

Define Morita equivalence using an exact indecomposable module category
and the dual tensor equivalence. Prove reflexivity, symmetry and transitivity
with explicitly constructed witnesses. Construct inverse bimodule witnesses
and their relative-product equivalences to the regular bimodule categories,
then use them to prove composition of Morita witnesses; do not silently
assume every relative product is exact or indecomposable. Prove the module 2-equivalence of
[EGNO] Theorem 7.12.16, including functors, transformations and the inverse
comparison, and relate it to composition by 2.1. Keep tensor equivalence
and braided equivalence as different conclusions.
*Needs:* Layers 0–1, 2.1; [EGNO] Definition 7.12.17 and §7.12.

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
Using the projective-weighted finite-tensor Frobenius–Perron theory of
TensorFibreFunctorsAndReconstruction §0.1, prove the Morita-dual and
Deligne-product FP-dimension identities of [EGNO] §7.16. Deduce
`FPdim Z(C)=FPdim(C)²` and `FPdim R(𝟙)=FPdim(C)` in the general
finite tensor case. The latter is not a sum over simple objects unless
`C` is semisimple. These supply the Lagrangian dimension comparison
in 3.3; the fusion formula of PivotalSpherical is its specialization.
Prove exactness of the `Z(C)`-module structure on `C` and the reconstruction
hypotheses, with the projection formula and dominance argument used in the
proof. Supply finite ends/coends or a finite-algebra-model realization of
the adjunction. The fusion simple-object sum does not construct it in the
nonsemisimple case. *Needs:* Layers 0–2, internal Homs and reconstruction;
[EGNO] §§7.13, 7.16, Proposition 8.8.8 and Lemmas 8.12.1–8.12.2.

### 3.2 Centre transport along a Morita witness

Construct the braided equivalence `Z(C) ≃ Z(D)` from a Morita witness,
including half-braidings and compatibility with composition of witnesses.
Use the module action on `M`; do not infer equivalence merely from equal
centre dimensions. *Needs:* 2.2, 3.1 and existing Drinfeld-centre APIs;
[EGNO] Proposition 8.5.3.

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
commutative exact Lagrangian algebra. After forgetting to `C`, choose a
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
*Needs:* 2.2, 3.1–3.2, finite algebra-object ideals and exact-module
reconstruction; [CSZ] Theorem 7.1 and [OU] Theorem 5.13, Corollary 5.14.

## Checks

- The regular module gives `C*_C ≃ C^rev`, detecting an incorrect tensor order.
- Finite-dimensional `Vec_k` gives the ordinary balanced tensor product;
  relative tensor over `k[ε]/(ε²)` must not be replaced by tensor over `k`.
- The zero module category is excluded from a Morita witness for a nonzero
  tensor category.
- For `Rep(G)`, the canonical central algebra may acquire multiple algebra
  components after forgetting; the reverse proof must retain that decomposition.

## Scope and ownership

This roadmap owns module-functor/bimodule comparisons, dual tensor categories,
relative module tensor products, categorical Morita and the braided-centre
criterion. It does not own Picard/Brauer–Picard group computations,
classification of extensions, G-crossed categories or Witt groups.

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Finite algebra models, projective exactness, internal Homs, algebra
reconstruction and module adjoints supply Layers 0–3 here. Match the
right-module and reversed-composition conventions explicitly.

### From Mathlib and Tau Ceti

`Bimod.monBicategory` and `Monoidal/Bimod.lean` supply the equal-algebra
monoidal bimodule structure under coequalizer/tensor-preservation hypotheses.
Layer 0 reuses it and supplies mixed-algebra/right-module comparisons.
`Mod/Bimodule.lean` has a braided commutative-algebra embedding, not the
general module-functor equivalence of 0.2. `Preadditive/ModCat/Morita.lean`
concerns additive functor categories, not tensor-category Morita witnesses.
Existing centre APIs supply half-braidings and monoidal/rigid structure.

### From PivotalSpherical

The fusion centre is a specialization of the general construction in 3.1.
`Center/Induction/Adjunction.lean` supplies `Center.forgetInductionAdjunction`
in the rigid split finite semisimple setting without a pivotal or
simple-unit assumption. Compare to that specialization; it does not
construct the general nonsemisimple adjunction.

### From OcneanuRigidity

Semisimple module rigidity/finiteness and relative-centre deformation are
owned there. This roadmap supplies general exact module duality, balanced
module products and Morita/centre comparisons.

## References

[EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
Mathematical Surveys and Monographs 205, AMS, 2015, §§7.11–7.12, 7.16,
8.5 and 8.12, especially Theorems 7.12.11, 7.12.16 and 8.12.3.

[DSPS] C. L. Douglas, C. Schommer-Pries and N. Snyder, *The balanced tensor
product of module categories*, [arXiv:1406.4204v3](https://arxiv.org/abs/1406.4204v3),
Theorem 3.3 and Remarks 3.5–3.7.

- [CSZ] K. Coulembier, M. Stroiński, T. Zorman, *Simple algebras and exact
  module categories*, arXiv:2501.06629, the simple-algebra exactness theorem.
- [OU] V. Ostrik, A. Utiralova, *A non-semisimple Witt class*,
  arXiv:2602.10519, §5.5, Theorem 5.13, Corollary 5.14 and Remark 5.15.
