# Roadmap: finite tensor categories and exact module categories

**Summary.** This roadmap builds the finite, not necessarily semisimple,
module-category infrastructure of tensor categories. Over an algebraically
closed field, an exact module category is one in which a projective object
of the acting tensor category sends every object to a projective object.
Its internal Homs are representable, and a suitable generator identifies
it with right modules over its internal endomorphism algebra. The development
also treats finite module categories that are not exact, with the explicit
hypotheses needed for reconstruction.

PivotalSpherical supplies split semisimple examples and the canonical-algebra
instance; this roadmap supplies the general reconstruction used by tensor
Morita theory. Existing algebra-object module and monoidal-action APIs are
reused with comparison theorems. No braiding, fibre functor, nonzero global
dimension or pivotal structure is assumed. Layers 0–1 establish finite
categories and actions; Layers 2–3 establish exactness and reconstruction.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. The draft and revisions were AI-assisted; this
attribution does not claim independent expert review.

## Conventions

- Work over an algebraically closed field `k`, with arbitrary characteristic.
  A finite category is essentially small, abelian and `k`-linear, has finite
  length and finite-dimensional Hom spaces, finitely many simple classes,
  and enough projectives. These properties are expressed through existing
  instances and predicates when available.
- A finite tensor category adds a rigid monoidal structure, bilinear tensor
  product and a simple unit. Tensoring in either variable is exact.
- Module categories are finite abelian `k`-linear categories with an additive,
  bilinear left action, exact in the `C` variable, and its associator/unit
  coherence, following [EGNO] Definition 7.3.1. Exactness in the module
  variable follows from rigid adjunctions and is proved in 1.1. A finite
  action initially assumed only right exact in `C` is compared with this
  convention in 3.3, after reconstruction, using [DSPS] Corollary 2.26. Exactness of the module category
  is the additional projectivity condition.
- Internal Hom uses `Hom_C(X, [m,n]) ≃ Hom_M(X ⋅ m,n)`.
  Algebra modules in reconstruction are right modules; their left-module
  implementation uses the algebra `A` in the monoidal opposite `Cᴹᵒᵖ`: its
  left modules encode right `A`-modules. This comparison also transports the
  action. An opposite multiplication in `C` would require a braiding. For
  ordinary finite-dimensional algebras in 0.1, the usual opposite algebra
  is available.

**Comparison with the source category conventions.**

Use native `Preadditive`, zero-object and finite-biproduct APIs for the
additive categories in [EGNO] Definition 1.2.1. Its three clauses have
separate roles: A1 gives the abelian Hom groups and biadditive
composition, A2 gives a zero object, and A3 gives specified projections
and inclusions with `p₁i₁=id`, `p₂i₂=id` and
`i₁p₁+i₂p₂=id`. In Mathlib's diagrammatic order the total equation is
`p₁ ≫ i₁ + p₂ ≫ i₂ = 𝟙`.
The two cross composites vanish as consequences of these three
equations and biadditivity; derive them before constructing the native
`BinaryBicone`, which records them explicitly. Its total equation then
uses `CategoryTheory.Limits.hasBinaryBiproduct_of_total`. Conversely, native `biprod` supplies
the source projections, inclusions and total equation. Preserve all
three source clauses in this comparison: `Preadditive` by itself does
not supply A2 or A3. Chosen biproduct objects and their maps are compared
by their universal isomorphisms rather than identified definitionally.

For [EGNO] Definition 1.3.1 compare its shared-image kernel/cokernel
decomposition with native `Abelian`. The native class uses normal
monomorphisms/epimorphisms, finite products, kernels and cokernels.
`Abelian.coimage f=cokernel(kernel.ι f)` and
`Abelian.image f=kernel(cokernel.π f)` have the native isomorphism
`Abelian.coimageIsoImage f`; transport the cokernel map across it to
obtain the book's common intermediate I and both universal properties.
Conversely, a source common-image decomposition makes the canonical
coimage-image comparison invertible, and the native constructor
`Abelian.ofCoimageImageComparisonIsIso` supplies the class. Retain the
factorization equation and natural comparison maps; a bare object
isomorphism does not encode the source's full decomposition. The
normal-morphism constructor and common-image definition are equivalent
presentations, not identical field lists.

For the direct-sum monoidal example [EGNO] 2.3.2 reuse
`CategoryTheory.monoidalOfHasFiniteCoproducts`, its coproduct associator/unitors and the
native product/coproduct `CategoryTheory.Limits.biprodIso`. Compare the chosen initial unit
with the zero object and the tensor with the chosen biproduct; this
supplies the additive source example through existing structures.
The cartesian tensor on structured-set categories instead comes from
`CartesianMonoidalCategory.ofHasFiniteProducts`.

## Layer 0: finite categories and tensor exactness

The native interfaces in `Suggested.lean` are `IsFiniteLinear`,
`IsFiniteLinearAction` and `IsExactModule`, corresponding respectively to
the finite-category, exact-in-each-variable action, and projective-action
conditions above. The README is the roadmap; the Lean file gives target
statements for 2.1, 2.2, 3.1 and 3.3 and names the missing carriers for the
remaining headline constructions.

### 0.1 Finite algebra models: supplier comparisons

For each simple representative `S_i`, choose a projective object with an
epimorphism `E_i→S_i`, using enough projectives. Prove by finite-length
induction that `P=⊕_i E_i` is a projective generator, before using
projective covers. Consume the ordinary progenerator equivalence of
ArtinAlgebras §1.3 and supply its `k`-linear refinement and restriction
to finite-dimensional modules through `Hom(P,-)`. Identify the action
by precomposition, the multiplication on `End(P)` and the
opposite-algebra conversion to its left-module implementation. Prove
finite-dimensionality of the algebra and compatibility with the supplied
unit/counit, finite length and projectivity.

Obtain covers and envelopes through this finite algebra model. Reuse
`TauCeti.exists_isProjectiveCover_of_finite` and
`TauCeti.exists_projectiveCover` for the finite algebra, and
`TauCeti.IsEssentialEpi.exists_iso` /
`TauCeti.IsEssentialMono.exists_iso` for uniqueness. Prove that the
linear equivalence preserves and reflects essential epimorphisms from
projectives and essential monomorphisms into injectives. Restrict covers
to finite-dimensional modules using a finite-free lift and its split
retract. Obtain finite hulls by opposite-algebra duality and transport
along the finite model, consuming ArtinAlgebras §2.3. From here onward,
`P_i→S_i` denotes a projective cover, hence an essential epimorphism from
an indecomposable projective, and never an arbitrary choice `E_i→S_i`.

*Needs:* abelian categories, projectives, finite biproducts, linear Hom,
finite-dimensional modules; ArtinAlgebras §§1.3, 2.3 and the named
projective-cover APIs. Source: [EGNO] §1.8; [DSPS] Proposition 1.4.

### 0.2 Tensor and duality

Prove exactness of left/right tensoring from rigid adjunctions, preservation
of projectives when tensoring a projective with an arbitrary object, and
the finite-tensor-category projective/injective comparison. Specify duality
as a contravariant equivalence and its effect on projectives/injectives;
it is not a covariant exact endofunctor. *Needs:* 0.1 and existing rigid
adjunctions. Source: [EGNO] Propositions 4.2.1, 4.2.12 and 6.1.3.

### 0.3 Representable functors and adjoints

Prove the finite Eilenberg–Watts theorem here: an additive `k`-linear
functor between finite-dimensional left module categories `A-mod → B-mod`
for finite-dimensional `k`-algebras `A,B`
is right exact iff it is naturally isomorphic to `V ⊗_A -` for a finite
`(B,A)`-bimodule `V`. Construct the bimodule as `F(A)` and prove the
comparison by finite free presentations, including transformations.
NoncommutativeFlatness §0.10 supplies only the ordinary Morita
characterization for equivalences, not this right-exact-functor theorem.

Deduce that a left-exact additive linear functor from a finite category
to finite vector spaces is `Hom_C(V,-)`. A transformation
`Hom_C(V,-) → Hom_C(W,-)` corresponds to `W→V`. On `Cᵒᵖ` obtain
`Hom_C(-,V)` explicitly. Right-exact linear functors between finite
categories have right adjoints; left-exact ones have left adjoints;
exact ones have both. Give naturality, units, counits and triangles.
*Needs:* 0.1 and finite free presentations. Source: [EGNO] Proposition
1.8.10, Corollary 1.8.11; [DSPS] §1. No unrestricted adjoint-functor
existence theorem is used.

### 0.4 Finite Deligne products

For finite linear abelian categories `C,D`, construct `C ⊠ D` through
finite algebra models and its universal property for right-exact bilinear
functors, including natural transformations and equivalence independence.
For finite tensor categories give the product its componentwise monoidal
structure, rigid duals and simple unit. Prove it is a finite tensor category;
its simples are `S_i ⊠ T_j`, its projective covers are `P_i ⊠ Q_j`, where
`P_i→S_i` and `Q_j→T_j` are the projective covers of 0.1, and
its Grothendieck ring is the tensor product of the two Grothendieck rings.
Compare with the split semisimple product of PivotalSpherical §6.4.
*Needs:* 0.1–0.3, rigid tensor exactness. Source: [EGNO] Definition 1.11.1
and Proposition 1.11.2 for the product/universal property, Proposition 4.6.1
and Corollary 4.6.2 for its monoidal structure. The simple/cover bases and
the ring comparison are finite-algebra deductions owned here, using the
split simple models of [EGNO] Proposition 1.8.4 and Definitions 1.8.5–6
and the product of their finite algebra models. The dimension-product
identity is the regular-cover calculation in 0.5, using [EGNO] Definitions
6.1.6–7. Relative balanced module products remain in
TensorMoritaAndCentres, which consumes this ordinary product.

### 0.5 Finite tensor Frobenius–Perron theory

Starting from `TauCeti.AbelianK0`, supply the simple-class basis with
Jordan–Hölder multiplicities, the ring multiplication from exact tensoring,
and the positive dimension character, its uniqueness, exact-sequence
additivity, multiplicativity, duality and strict positivity on nonzero objects.
A monomorphism of equal FP dimension is an isomorphism. Construct
the split Grothendieck group `K₀(proj C)` of projective objects, with
direct-sum relations and its projective-cover basis. Exact tensoring gives
left and right actions of the ordinary Grothendieck ring on this group.
Give their actual integer matrices. Write `N_ij^l=[S_i⊗S_j:S_l]`.
Let `d(j)` index the dual with coevaluation `𝟙→S_j⊗S_d(j)` and
evaluation `S_d(j)⊗S_j→𝟙`, and `e(j)` index the dual with
coevaluation `𝟙→S_e(j)⊗S_j` and evaluation `S_j⊗S_e(j)→𝟙`.
Prove `P_i⊗S_j ≅ ⊕_l N_(l,d(j))^i P_l` and
`S_j⊗P_i ≅ ⊕_l N_(e(j),l)^i P_l`, using the rigid adjunctions
and `dim_k Hom(P_i,S_l)=δ_il`. Construct the Cartan comparison
`K₀(proj C)→Gr(C)`, `[P_i]↦Σ_l[P_i:S_l][S_l]`, and prove that it
intertwines both actions. No involutivity of `d` or equality `d=e` is
assumed in this nonsemisimple setting. These formulas are the projective
action calculation of [EO] Proposition 2.2 (= [EGNO] Proposition 6.1.2),
taken with `Z=S_j` (arXiv:math/0301027).
In `K₀(proj C) ⊗_ℤ ℝ`, define
`R_C = Σ_i FPdim(S_i)[P_i]`, where `P_i` is the projective cover of `S_i`
from 0.1, and prove
`[X] R_C = FPdim(X) R_C = R_C [X]`, with
`FPdim(C) = Σ_i FPdim(S_i) FPdim(P_i)`.
The sum of squares is only the semisimple specialization. Compare with
`TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.frobeniusPerronDim`
and PivotalSpherical Layer 6, without imposing fusion-ring unit
multiplicities on a nonsemisimple Grothendieck ring. Prove
`FPdim(C ⊠ D) = FPdim(C) FPdim(D)` using 0.4's simples and covers.
For an exact `k`-linear strong monoidal functor `F:C→D`, define
surjectivity by requiring **every object** of `D` to be a subquotient of
some `F(X)` ([EGNO] Definition 1.8.3 with the corrections-list entry for
p. 9; the uncorrected simple-only condition is insufficient). For such a
surjective functor, first prove preservation of projectives ([EGNO]
Theorem 6.1.16), then the identity
`F(R_C) = FPdim(C)/FPdim(D) · R_D` in the real projective Grothendieck
module ([EGNO] Theorem 6.2.1). Finally, for its right adjoint `I`, prove
`FPdim(I(X)) = FPdim(C)/FPdim(D) · FPdim(X)` ([EGNO] Lemma 6.2.4).
*Needs:* 0.1–0.4, Jordan–Hölder and the existing nonnegative-ring/Perron
API and the projective-preservation/regular-image steps of this section.
Source: [EGNO] §§3.3, 4.5, Definitions 6.1.6–7, Proposition 6.1.11,
Theorems 6.1.16 and 6.2.1, and Lemma 6.2.4. This shared
foundation has no dependency on a fibre functor or a centre theorem.

### 0.6 Units, multitensor blocks and unit extensions

For a locally finite k-linear abelian rigid monoidal category with bilinear tensor product, prove the unit is semisimple. Decompose it into finitely many pairwise nonisomorphic simples `𝟙_i`, prove `𝟙_i⊗𝟙_j=0` for i≠j and `𝟙_i⊗𝟙_i≅𝟙_i`, and construct the orthogonal unit idempotents. For finite multitensor categories construct `C_ij=𝟙_i⊗C⊗𝟙_j`, their abelian direct-sum decomposition, tensor products `C_ij⊗C_jl→C_il` and duality `C_ij↔C_ji`. Each diagonal block `C_ii` is a finite tensor category with unit `𝟙_i`. Unmatched-middle products vanish; matched-middle products of nonzero objects are nonzero. Prove `C_ij≠0` is an equivalence relation on unit indices, its classes give the indecomposable multitensor summands, and C is indecomposable iff every `C_ij` is nonzero.

For a finite tensor category in characteristic zero prove `Ext¹_C(𝟙,𝟙)=0`, as splitting of every `0→𝟙→E→𝟙→0`, and compare with the native Ext group.

Source: [EGNO] Theorems 4.3.1, 4.3.8 and 4.4.1; Remark 4.3.4 and Exercises 4.3.3, 4.3.6 and 4.3.11(1) for the block statements.

*Needs:* Mathlib abelian, linear, Simple, biproduct and RigidCategory APIs; §§0.1–0.2 for finite projectives and tensor exactness.

**Check.** In `Vec_k⊕Vec_k`, the unit summand `(k,0)` is not a sum of copies of `(k,k)`. In `Rep_k(C_p)` in characteristic p the unit has a nontrivial self-extension.

## Layer 1: module actions and module functors

### 1.1 Actions and equivalences

Construct additive linear module functors and module natural transformations,
identity/composition, and transport of actions along equivalences. Include
whiskering and coherence, not just underlying functors. Prove exactness
in the module variable by the left/right action adjunctions. Prove the regular
action is exact in each variable. *Needs:* 0.2 and existing monoidal actions.
Source: [EGNO] §§7.1–7.2.

### 1.2 Algebra-object modules

For an algebra object `A`, construct finite right `A`-modules, their abelian
and linear structures, free/forgetful adjunction and induced left `C`-action.
Prove that every module admits a presentation `Y ⊗ A → X ⊗ A → N → 0`.
Comparison with existing left-module code must preserve the action and
adjunction. *Needs:* 0.1–0.2, 1.1. Source: [EGNO] §7.8.

## Layer 2: exact module categories

### 2.1 Projectivity and components

Define exactness (`IsExactModule` in `Suggested.lean`) by
`Projective P → Projective (P ⋅ m)` for every `m`.
Prove invariance under module equivalence, the epimorphism `P₀ ⋅ m → m` from a projective object via the
projective cover `P₀` of the unit, and projective iff injective (`projective_iff_injective`). Construct the
finite decomposition into indecomposable module components using the
relation generated by simple subquotients of action objects. *Needs:* 0–1;
[EGNO] Definition 7.5.1, Lemmas 7.6.1, 7.6.3, Corollary 7.6.4 and Proposition 7.6.7.

### 2.2 Exactness of module functors

An additive module functor with exact source is exact
(`module_functor_exact` in `Suggested.lean`). Prove this with all
linearity/action hypotheses, using projective action objects to split
sequences. Construct module structures on adjoints between finite exact
module categories and the adjunction unit/counit as module transformations.
*Needs:* 2.1, finite-category adjoint existence from 0.3; [EGNO]
Proposition 7.6.9 and §7.12. No action-functor exactness is substituted
for the module-category projectivity condition.

## Layer 3: internal Homs and reconstruction

### 3.1 Representability and internal end

The native representability target is `internalHom_representable` in
`Suggested.lean`. Prove representability of the contravariant functor
`X ↦ Hom_M(X ⋅ m,n)`, including its linear naturality, by applying the
finite-category representability theorem of 0.3 to `Cᵒᵖ`. This construction
only needs the action to be right exact in `C` and is stated with that
weaker hypothesis as well. It is a finite, left-exact functor argument,
not representability of every functor. Construct evaluation, composition, unit, associativity,
functoriality and the internal-end algebra `[m,m]`. Derive action/internal-Hom
comparisons from rigidity. For exact `M`, prove the internal-Hom exactness
statements of [EGNO] §7.9. Compare the algebra-module instance with the
existing equalizer-based internal Hom rather than rebuilding it.
*Needs:* 0.3 and the finite linear action interfaces of Layer 1 for
representability, evaluation and composition. Only the additional
exact-module internal-Hom conclusions use Layer 2.

The core
representability used in 3.2 does not use Layer 2. The rigid action adjunctions used
here must also be stated for the weaker right-exact-in-`C` action data,
without using 3.3. [EGNO] opening of §7.9, Definition 7.9.2
and Lemma 7.9.4 through Proposition 7.9.7. Remark 7.9.1 concerns the ind-object extension; it is
not a proposition establishing the finite-case representability.

### 3.2 Reconstruction with its two hypotheses

For an object `m`, assume `[m,-]` is right exact and every `n` is a quotient
of `X ⋅ m` for some `X`. Prove the module equivalence
`M ≌ RightMod_C([m,m])`, full faithfulness, essential surjectivity and the
module compatibility of its unit/counit. Establish the hypotheses for a
projective generator in any finite module category and for a module generator
in an exact one. Here a module generator means that every simple is
a subquotient of some `X ⋅ m`; prove this is equivalent, under exactness,
to every object being a quotient of some `X ⋅ m`. *Needs:* 1.2 and the core representability/composition
part of 3.1. Only the exact-module generator specialization uses Layer 2.
[EGNO] Theorem 7.10.1 and Corollary 7.10.5.
The generator condition must not disappear when exactness is assumed.
Prove the conditional reconstruction and the projective-generator case
also for finite action data only right exact in `C`, using rigidity for
action adjoints and preservation of projectives. The stronger exact-module
hypothesis is used only for the separate exact-module generator case.
See [DSPS] Theorem 2.24 and Lemma 2.25 for this weaker-input construction.

### 3.3 Comparing the action conventions

The native target is `action_exact_of_rightExact` in `Suggested.lean`. For finite module action data right exact in `C`, prove the action is
actually exact in both variables by identifying the category with algebra
modules through 3.2. This is [DSPS] Corollary 2.26. Compare the resulting
module categories and functors with the convention in [EGNO] Definition
7.3.1. *Needs:* 3.1–3.2 and rigid action adjunctions from 1.1.
Do not use this comparison as a premise of the weaker-input reconstruction
that proves it.

## Checks

- For the regular left action, `[m,n]=n⊗m*`; its evaluation places m
  on the right. The reversed tensor order requires an additional braiding
  and is not an internal-Hom convention in a general tensor category.


- In `Rep(C₂)` with characteristic different from two, projective covers
  give `R_C=1+s` and `FPdim(C)=2`. Replacing the unit cover by the
  arbitrary projective surjection `1⊕s→1` produces `1+2s`, which is not
  an FP eigenvector and gives the wrong dimension 3.
- In characteristic two, the trivial-object functor
  `Vec_k→Rep(C₂)` reaches the only simple but is not surjective in the
  corrected subquotient-of-every-object sense: its images are semisimple
  and cannot have the nonsemisimple projective cover as a subquotient.
- Over `Vec_k`, a finite module category is exact iff it is semisimple.
- Finite modules over `k[ε]/(ε²)` provide a nonexact `Vec_k`-module category:
  the unit acts as the identity, but the one-dimensional simple is not projective.
- The regular module category of a finite tensor category is exact, including
  the nonsemisimple case; exact does not mean every object is projective.
- In `Vec_k`, choosing `m=0` cannot reconstruct the nonzero category.

## Scope and ownership

This roadmap owns the finite linear/tensor/module comparisons not already
supplied by ArtinAlgebras §§1.3, 2.3 and NoncommutativeFlatness §0.10,
general exact module categories, internal Homs and reconstruction. It does
not own fusion F-symbol classification, relative tensor products of module
categories, tensor Morita equivalence or the general Radford theorem.

## Exact supplier contracts

### From ArtinAlgebras

Sections 1.3 and 2.3 supply the additive progenerator model, finite
module duality, projective/injective comparisons and finite hulls.
This roadmap supplies the finite-linear and module-action comparisons,
not duplicate ordinary proofs.

### From NoncommutativeFlatness

Section 0.10 supplies the ordinary Morita characterization and its
linear refinement; the finite Eilenberg–Watts theorem is owned by 0.3 here. Restriction to finite modules and extension from a right-exact
finite-category functor must be justified; an additive colimit-preserving
functor on full ModCat is a different input.

### From Mathlib and Tau Ceti

Reuse abelian/projective/linear, finite biproduct and module APIs.
`TauCeti.IsEssentialEpi.exists_iso` and
`TauCeti.IsEssentialMono.exists_iso` supply uniqueness. Equivalence
transport of covers and envelopes is a target of 0.1, not an existing
abelian-extension API.
`Monoidal/Action/Exact.lean` supplies restricted-action exactness, not the
projective-action condition defining an exact module category.
`Monoidal/Mod/InternalHom.lean` supplies algebra-module internal Homs;
3.1 supplies general representability and its comparison.

### From PivotalSpherical

Section 6.5 supplies a fusion instance of the canonical algebra and
reconstruction. The general finite-category argument here does not
assume characteristic-zero global-dimension nonvanishing.

## References

[EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
Mathematical Surveys and Monographs 205, AMS, 2015, Definitions 1.2.1
and 1.3.1, Example 2.3.2, §§1.8, 1.11, 3.3,
4.2–4.6, 6.1–6.2, 7.1–7.3, 7.5–7.6, 7.8–7.10 and 7.12, with
[the authors’ corrections dated November 8, 2026](https://math.mit.edu/~etingof/EGNOcorr.pdf),
especially the p. 9 correction to Definition 1.8.3.

[DSPS] C. L. Douglas, C. Schommer-Pries and N. Snyder, *The balanced tensor
product of module categories*, [arXiv:1406.4204v3](https://arxiv.org/abs/1406.4204v3),
§§1–2, especially Proposition 1.4, Theorem 2.18 and Corollary 2.26.

[EO] P. Etingof and V. Ostrik, *Finite tensor categories*,
[arXiv:math/0301027](https://arxiv.org/abs/math/0301027), Proposition 2.2 in
§2.2 (= [EGNO] Proposition 6.1.2).
