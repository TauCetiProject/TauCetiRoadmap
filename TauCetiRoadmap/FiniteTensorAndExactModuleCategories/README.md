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
  Algebra modules in reconstruction are right modules. Do not identify them
  with left modules without a proved comparison.

## Layer 0: finite categories and tensor exactness

### 0.1 Finite algebra models: supplier comparisons

For each simple representative `S_i`, choose a projective object with an
epimorphism `P_i → S_i`, using enough projectives. Prove the finite sum
`P=⊕ P_i` is a projective generator by finite-length induction; this step
must not assume projective covers. Consume ArtinAlgebras §1.3 for the ordinary progenerator equivalence.
For a projective generator `P`, supply its `k`-linear refinement and the
finite-dimensional-module restriction through `Hom(P,-)`, with its
action by precomposition; do not rebuild the underlying additive equivalence. Specify the
multiplication and the opposite-algebra comparison to the source's left-module
convention; the word `End` must not conceal a reversed multiplication.
Prove finite-dimensionality of that algebra and compatibility of the
refined equivalence with the supplied unit/counit identities, finite
length and projectivity.
Reuse ordinary algebra/module Morita APIs; this is not tensor Morita.
ArtinAlgebras §1.3 supplies the ordinary progenerator model. Match its
right-End convention with the opposite-algebra left-module implementation,
and prove the finite-dimensional and linear refinements.

*Needs:* abelian categories, projectives, finite biproducts, linear Hom and
finite-dimensional module categories. Then obtain projective covers and
injective hulls through the finite algebra model and prove their transport
and uniqueness. Reuse `TauCeti.HasProjectiveCover`,
`TauCeti.IsEssentialEpi.exists_iso`, `Functor.hasProjectiveCover_obj_iff`,
and `TauCeti.IsEssentialMono.exists_iso` rather than redefining covers,
uniqueness or equivalence transport. These APIs do not by themselves
prove that every object of a finite category has a cover or envelope;
reuse landed `TauCeti.exists_isProjectiveCover_of_finite` and
`TauCeti.exists_projectiveCover` for the finite algebra. Consume ArtinAlgebras §2.3 for the finite
projective/injective duality and finite hulls. Supply only the required
restriction and categorical/action comparisons not already provided there.
For the cover restriction, the finite-free lift, essential epi and split
retract give the finite-dimensionality proof if needed. The finite-hull
route is duality applied to opposite-algebra projective covers; it does
not require unrestricted injective-envelope existence. Source: [EGNO] §1.8; [DSPS] Proposition 1.4;
ArtinAlgebras §§1.3 and 2.3.


### 0.2 Tensor and duality

Prove exactness of left/right tensoring from rigid adjunctions, preservation
of projectives when tensoring a projective with an arbitrary object, and
the finite-tensor-category projective/injective comparison. Specify duality
as a contravariant equivalence and its effect on projectives/injectives;
it is not a covariant exact endofunctor. *Needs:* 0.1 and existing rigid
adjunctions. Source: [EGNO] §6.1.

### 0.3 Representable functors and adjoints

Consume the ordinary Eilenberg–Watts and linear-enrichment suppliers of
NoncommutativeFlatness §0.10, and prove their finite-category specialization
and the required restriction/extension comparisons. Then prove that an additive
linear left-exact functor to finite-dimensional vector spaces is represented
by an object. Include the opposite-category form used for contravariant
internal-Hom representability. Prove that right-exact linear functors between
finite categories have right adjoints and left-exact ones have left adjoints;
exact functors have both. State representability as `F ≅ Hom_C(V,-)`;
a transformation `Hom_C(V,-) → Hom_C(W,-)` corresponds to `W → V`,
not `V → W`. For `Cᵒᵖ`, translate this to `Hom_C(-,V)` explicitly.
Build the naturality, unit/counit and triangle APIs.
*Needs:* 0.1, finite algebra modules; [EGNO] Proposition 1.8.10 and Corollary
1.8.11; [DSPS] §1. These are finite-category statements, not an appeal to
an unrestricted adjoint-functor theorem.
Use NoncommutativeFlatness §0.10 for the full ordinary module-category
comparison, with its stated colimit and linearity hypotheses; justify
the finite-module restriction or colimit-preserving extension explicitly.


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

Define exactness by `Projective P → Projective (P ⋅ m)` for every `m`.
Prove invariance under module equivalence, enough projectives via the
projective cover of the unit, and projective iff injective. Construct the
finite decomposition into indecomposable module components using the
relation generated by simple subquotients of action objects. *Needs:* 0–1;
[EGNO] Definition 7.5.1, Lemmas 7.6.1–3 and Proposition 7.6.7.

### 2.2 Exactness of module functors

An additive module functor with exact source is exact. Prove this with all
linearity/action hypotheses, using projective action objects to split
sequences. Construct module structures on adjoints between finite exact
module categories and the adjunction unit/counit as module transformations.
*Needs:* 2.1, finite-category adjoint existence from 0.3; [EGNO]
Proposition 7.6.9 and §7.12. No action-functor exactness is substituted
for the module-category projectivity condition.

## Layer 3: internal Homs and reconstruction

### 3.1 Representability and internal end

Prove representability of the contravariant functor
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
exact-module internal-Hom conclusions use Layer 2; the core
representability used in 3.2 does not. The rigid action adjunctions used
here must also be stated for the weaker right-exact-in-`C` action data,
without using 3.3. [EGNO] opening of §7.9, Definition 7.9.2
and §§7.9.4–7.9.7. Remark 7.9.1 concerns the ind-object extension; it is
not a proposition establishing the finite-case representability.

### 3.2 Reconstruction with its two hypotheses

For an object `m`, assume `[m,-]` is right exact and every `n` is a quotient
of `X ⋅ m` for some `X`. Prove the module equivalence
`M ≌ RightMod_C([m,m])`, full faithfulness, essential surjectivity and the
module compatibility of its unit/counit. Establish the hypotheses for a
projective generator in any finite module category and for a module generator
in an exact one. *Needs:* 1.2 and the core representability/composition
part of 3.1. Only the exact-module generator specialization uses Layer 2.
[EGNO] Theorem 7.10.1 and Corollary 7.10.5.
The generator condition must not disappear when exactness is assumed.
Prove the conditional reconstruction and the projective-generator case
also for finite action data only right exact in `C`, using rigidity for
action adjoints and preservation of projectives. The stronger exact-module
hypothesis is used only for the separate exact-module generator case.
See [DSPS] Theorem 2.24 and Lemma 2.25 for this weaker-input construction.

### 3.3 Comparing the action conventions

For finite module action data right exact in `C`, prove the action is
actually exact in both variables by identifying the category with algebra
modules through 3.2. This is [DSPS] Corollary 2.26. Compare the resulting
module categories and functors with the convention in [EGNO] Definition
7.3.1. *Needs:* 3.1–3.2 and rigid action adjunctions from 1.1.
Do not use this comparison as a premise of the weaker-input reconstruction
that proves it.

## Checks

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

Section 0.10 supplies ordinary Morita/Eilenberg–Watts and its linear
enrichment. Restriction to finite modules and extension from a right-exact
finite-category functor must be justified; an additive colimit-preserving
functor on full ModCat is a different input.

### From Mathlib and Tau Ceti

Reuse abelian/projective/linear, finite biproduct and module APIs.
`Projective/Cover.lean`, `Injective/Envelope.lean` and their abelian
extensions supply essentiality, uniqueness and transport.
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
Mathematical Surveys and Monographs 205, AMS, 2015, §§1.8, 6.1, 7.1–7.2,
7.5–7.6 and 7.8–7.10.
[EO] P. Etingof and V. Ostrik, *Finite tensor categories*,
[arXiv:math/0301027](https://arxiv.org/abs/math/0301027).

[DSPS] C. L. Douglas, C. Schommer-Pries and N. Snyder, *The balanced tensor
product of module categories*, [arXiv:1406.4204v3](https://arxiv.org/abs/1406.4204v3),
§§1–2, especially Proposition 1.4, Theorem 2.18 and Corollary 2.26.
