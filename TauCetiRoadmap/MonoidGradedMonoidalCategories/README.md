# Roadmap: monoid-graded monoidal categories

**Summary.** Grading by a monoid, rather than a group, gives monoidal
categories with noninvertible homogeneous objects and noninvertible monoidal
endomorphisms of the identity. This roadmap builds these examples on Mathlib's
existing graded-object convolution, proves grading-pushforward and scalar
transformation classifications, and compares unnormalized cocycle presentations
with the normalized rigid group-graded model. Its headline contracts classify all monoidal identity endomorphisms by S→*k,
characterize invertible ones by nonzero scalar values, and normalize arbitrary
3-cocycles with explicit unitors. The monoid pushforward extends EGNO’s
group case without making every degree invertible. The finite-total normalized
carrier and its automorphisms and duals are consumed from TauCeti.

## Conventions

`k` is a field and `S, T` are small multiplicative monoids, with no
commutativity or finiteness assumption. All tensor products are over `k`.
Use native `CategoryTheory.GradedObject (Additive S) (ModuleCat k)` for the
category `Vec_S`; the additive wrapper changes notation, not multiplication
order. Hom spaces consist of all degree-preserving linear maps. Components
and underlying vector spaces can have arbitrary dimension. Convolution is
`(V ⊗ W)_s = ⊕_{ab=s} V_a ⊗ W_b`; its unit is `k` in degree `1` and zero
elsewhere. The associator sends `(v_a ⊗ w_b) ⊗ z_c` to
`v_a ⊗ (w_b ⊗ z_c)`. Use chosen native coproducts, their inclusions and
universal comparison isomorphisms rather than literal equality of sums.

Use `TauCeti.VecTwisted k S` at the trivial normalized cocycle as
`Vec_S^fd`. It means finite **total** dimension `dim_k(⊕_s V_s)`, equivalently
finite support and finite-dimensional components. It does not mean merely
finite-dimensional components. A strong monoidal functor has tensorator
`F(V) ⊗ F(W) → F(V ⊗ W)` and unit map `k → F(k)`. A monoidal natural
transformation need not have invertible components.

For scalar skeletal categories, `A` is a multiplicative abelian group. This
is the multiplicative notation for EGNO's abelian group of endomorphisms.
For cocycles, `G` is a group, `ω : G³ → kˣ`, with trivial coefficient
action, and the associator acts by `ω(g,h,l)`. Write
`d b(g,h,l) = b(h,l)b(g,hl)/(b(gh,l)b(g,h))` for a 2-cochain `b`.

## Layer 0: native graded vector spaces

### 0.1 Convolution and homogeneous components

Source: EGNO Example 2.3.6, p.27.

Reuse the native graded category, `GradedObject.map`, `single`, and
`GradedObject.Monoidal` convolution and coherence. Mathlib supplies the convolution monoidal instance for `ModuleCat k`
under `ModuleCat.Monoidal.Closed`, `Monoidal.Limits.Preserves` and
`DecidableEq S`; this is the native instance, not a new construction. Establish the component formula above,
summand-inclusion naturality, tensor-map formula, associator and unit
component formulas, and extensionality by homogeneous summands. Define
`δ_s = single(s)(k)` and give natural isomorphisms
`δ_s ⊗ δ_t ≅ δ_{st}` and `δ_1 ≅ 𝟙`. Include the coproduct presentation
of any graded object by its homogeneous components, and linearity,
abelian structure and degreewise kernels/cokernels. These are native
instance/comparison targets, not a second graded-object category.

*Needs:* Mathlib `CategoryTheory.GradedObject`,
`CategoryTheory.GradedObject.map`, `CategoryTheory.GradedObject.single`,
`CategoryTheory.GradedObject.Monoidal.tensorObj`,
`CategoryTheory.GradedObject.Monoidal.ιTensorObj`,
`CategoryTheory.GradedObject.Monoidal.tensorObjDesc`, `ModuleCat` tensor
product and coproducts.

### 0.2 Finite total dimension

Consume `TauCeti.VecTwisted k S` at the trivial normalized cocycle:
`objects_isMonoidal` and `instMonoidalCategory` supply closure under the
unit and convolution; `delta`, `deltaHom` and
`bijective_algebraMap_delta` supply homogeneous lines and their scalar maps.
TauCeti’s native `HasFiniteSupport` supplies closure under subobjects,
quotients and finite products. Prove the equivalence of its finite-support,
finite-projective component predicate with finite total dimension over k,
the finite-sum classification by δ_s and the total-dimension formulas.
Construct the comparison with the all-graded category and its full faithful
linear strong monoidal inclusion; the carrier is not rebuilt.
No finite cardinality of S is needed. For `S = Multiplicative ℕ`, one copy
of k in every degree has finite-dimensional components but infinite total
dimension.

*Needs:* §0.1; Mathlib `CategoryTheory.ObjectProperty.FullSubcategory`,
`FiniteDimensional`, `Module.finrank`, direct sums and finite support.

## Layer 1: scalar skeletal models

### 1.1 The category C_S(A)

Source: EGNO Example 2.3.6, p.27.

Construct objects `δ_s`, with Hom equal to a copy of `A` when the labels
agree and empty otherwise. A morphism can be represented by a label
equality and its scalar. Identity is `1`, composition is scalar
multiplication, tensor multiplies object labels in their given order and
multiplies scalars. Prove category laws, tensor interchange, strict
associativity and unit comparison, and all basic Hom/isomorphism formulas.
The scalar interchange uses commutativity of `A`, not commutativity of `S`.
Every arrow is invertible; δ_s is tensor-invertible precisely when s is a unit.
Define the functor induced by a monoid map on labels and a group map on
scalars and prove its strong monoidal structure and composition formulas.

*Needs:* Mathlib `CategoryTheory.Category`,
`CategoryTheory.MonoidalCategory`, `MonoidHom`, `CommGroup`.

### 1.2 Comparison with graded lines

Source: EGNO Example 2.3.6, p.27.

For `A = kˣ`, construct the fully faithful strong monoidal functor from
`C_S(kˣ)` to the category with objects `δ_s` and **only their invertible
graded linear maps**. Its scalar is the actual scalar multiplication
map, with tensorator the canonical `k ⊗ k ≅ k`. The composite into
`Vec_S` is faithful, but is not full: the zero endomorphism of `δ_s` is
not in the image of `kˣ`. Include isomorphism naturality, the explicit
Hom bijections to invertible maps, and the forgetful functor to the full
graded-line subcategory. Do not replace its Hom with Mathlib's
`Discrete S`, whose endomorphisms contain no such scalar data.

*Needs:* §§0.1, 1.1; Mathlib `CategoryTheory.Core`.

## Layer 2: changes of grading and transformations

### 2.1 Pushforward along a monoid homomorphism

Source: EGNO Example 2.5.2, p.32, for groups; the monoid case is an extension here.

For `f : S →* T`, reuse `GradedObject.map` to construct
`f_! : Vec_S → Vec_T`, with `(f_! V)_t = ⊕_{f(s)=t} V_s`.
Build a strong monoidal tensorator using the actual canonical bijection
between indices `(s,r)` and `((f(s),f(r)),s,r)` with their multiplication
constraints; prove its formulas on each tensor summand, inverse,
naturality, unit and associator coherence. Supply `f_!(δ_s) ≅ δ_{f(s)}`,
canonical identity/composition comparisons and their coherence. Restrict
to finite total dimension: consume `CategoryTheory.GradedObject.HasFiniteSupport.mapObj` for
the finite image of support, even when fibres of f are infinite. Consume `CategoryTheory.GradedObject.totalLaxMonoidal` for the lax half
of the direct-sum functor and prove its strong comparison for this field case.

*Needs:* §§0.1–0.2; Mathlib `CategoryTheory.GradedObject.map`,
`CategoryTheory.GradedObject.mapObj`, coproduct comparison isomorphisms.

### 2.2 All monoidal endomorphisms of the identity

Source: EGNO Example 2.5.6, p.33. Native acceptance forms are
`diagonalNat_monoidal` and `monoidalNat_character`. The first now has a
completed native proof, using the coproduct summand inclusions and pure
tensors for its tensor equation. The full classification remains a target.

Classify **endomorphisms**, not just automorphisms:
`End_⊗(Id_{Vec_S}) ≅ (S →* k)` as multiplicative monoids.
The forward map evaluates on each homogeneous line; the inverse acts
on `V_s` as multiplication by `χ(s)`. Prove component formulas,
naturality, unit and tensor conditions, uniqueness, and compatibility
with composition and identity. Naturality with the maps `k → V_s`
determined by vectors proves scalar action on arbitrary-dimensional
components. Give the same classification for `Vec_S^fd`, and prove
restriction identifies the two monoids. The scalars lie in the
multiplicative monoid of `k`, so zero values are permitted.

*Needs:* §§0.1–0.2; Mathlib `CategoryTheory.NatTrans`,
`CategoryTheory.NatTrans.IsMonoidal`, `MonoidHom`.

Check: for `S = Multiplicative ℕ`, `χ(0)=1` and `χ(n)=0` for `n>0`
give the degree-zero projection, a monoidal transformation whose
component on the line in additive degree one is zero; the unit line is
in additive degree zero. `degreeZeroCharacter_positive` is a sanity check.


`diagonalNat_isIso_iff` is now proved on all-graded modules: a scalar
character gives an invertible natural transformation exactly when every
value is nonzero. The inverse multiplies each degree by the inverse scalar.
The converse tests the constant graded object ULift(k), so the stated
module universe is max u v when the coefficient field lives in u.
`diagonalNat_isIso_group` proves every group-grading character is invertible;
`degreeZeroCharacter_not_isIso` gives the positive-degree projection counterexample.
Three admitted character-classification/duality/pushforward signatures remain.

### 2.3 Invertibility and the group boundary

Source: EGNO Example 2.10.14; Remark 2.6.2, p.34.
Acceptance forms: `diagonalNat_isIso_iff` and `homogeneousLine_hasRightDual_iff`.

The transformation of §2.2 is an isomorphism iff every `χ(s)` is
nonzero. For the finite-total carrier consume
`TauCeti.VecTwisted.monoidalAutCharacterEquiv`; prove restriction of the
all-graded automorphisms identifies it with this supplied subgroup, for a group `G`, every map `G →* k` has
nonzero values, and all these transformations are invertible.
Prove that `δ_s` has a left and right dual iff `s` is a unit of `S`;
when `s` is a unit, give its dual, evaluation, coevaluation and triangle
identities. For group grading, consume `VecTwisted.rigidCategory` and
`VecTwisted.rightDual_obj` for finite-total duals
`(V*)_g = (V_{g⁻¹})*`; prove the comparison with the untwisted carrier. No rigidity assertion is made for all
arbitrary-dimensional graded vector spaces. Relate the group automorphism
classification to the untwisted case of PivotalSpherical §8.2.

*Needs:* §§0.1–0.2, 2.2; PivotalSpherical §8.2; TauCeti
`VecTwisted.monoidalAutCharacterEquiv`, `rigidCategory`, `rightDual_obj`;
Mathlib rigid-category duals,
`IsUnit`, `Units`, finite-dimensional vector-space duality.

## Layer 3: cocycle presentations with their unitors

### 3.1 Unnormalized cocycles and explicit normalization

Source: EGNO Example 2.3.8 and Exercise 2.3.9, p.28;
equations(2.30)–(2.31), p.33, and Remark 2.6.3, p.34.
The middle-unit normalization is `normalization_middle_unit`.

The explicit normalization cochain has completed Lean proofs for all three
unit slots. `cochainDifferential_cocycle` proves its differential is a
three-cocycle; `cochain_change_preserves_cocycle` proves multiplying the
original cocycle by that differential preserves its equation.
`normalization_all_units` combines the first, middle and last unit slots.
These scalar identities leave the categorical tensorator/unit coherence
and the remaining classification/duality/pushforward signatures as targets.


For a group `G` and a not necessarily normalized `ω : G³ → kˣ`
satisfying
`ω(h,l,m)ω(g,hl,m)ω(g,h,l) = ω(gh,l,m)ω(g,h,lm)`,
Consume `TauCeti.TwistedGradedObject` and its monoidal instance for
normalized data, and `TauCeti.VecTwisted` for its finite-total restriction.
Extend the all-graded presentation to unnormalized ω on the same native
convolution with associator multiplied by ω(g,h,l).
The left unitor in degree `g` is multiplication by `ω(1,1,g)⁻¹`;
the right unitor is multiplication by `ω(g,1,1)`. Prove naturality,
pentagon, triangle, their equality at the unit and all summand formulas.
In particular prove `ω(1,1,1)=1` and
`ω(g,1,h)=ω(g,1,1)ω(1,1,h)`. Do not silently set these unitors to `1`.

Give an explicit 2-cochain `b` with
`b(1,h)=ω(1,1,h)⁻¹`, `b(g,1)=ω(g,1,1)` and `b(g,h)=1` otherwise.
The overlap at `(1,1)` agrees. Prove `ω' = ω · d b` is normalized.
For normalized data consume `TauCeti.GradedObject.TwistingCocycle.Gauge`,
`Gauge.equivalence` and `Gauge.functorMonoidal`. Extend this comparison
to the unnormalized source and target with tensorator b(g,h)⁻¹ and unit
scalar1 for the explicit normalizing cochain, and prove its equations.
More generally, the same formula transports any `ω' = ω · d b`,
with unit scalar `b(1,1)`, checking the unnormalized source and target
unitors. Prove composition of gauge transports and action on Hom spaces.

*Needs:* §§0.1–0.2; CohomologyOfGroups §6.1;
Mathlib `CategoryTheory.MonoidalCategory`,
`CategoryTheory.Functor.Monoidal`, `Units`.

### 3.2 Comparison with the normalized rigid owner

Identify the normalized finite-total model of §3.1 with the already
supplied `TauCeti.VecTwisted k G c` of PivotalSpherical §8.1; it is the
same carrier, not a second equivalence target. Preserve each component,
scalar, summand inclusion, associator and dual. Use that owner's
normalized cocycle equivalence and finite-projective duality, rather
than redeveloping its pivotal/spherical structures. The common carrier
has the supplied object/morphism, tensorator, unit and normalized-dual
formulas. The unnormalized equivalence of §3.1 gives the additional rigid
interpretation, without another normalized-category comparison.

*Needs:* §§0.2, 3.1; PivotalSpherical §8.1.

## Worked examples

1. `Multiplicative ℕ`: degree-zero projection, nondualizable degree-one
   line, and an object with infinite total dimension but finite components.
2. The homomorphism `ℤ → C₂`: infinite fibres preserve finite total
   dimension; the degrees `−1` and `1` both push to the odd component.
3. Over `F₁₀₁`, on `C₂={e,a}`, choose
   `c(e,e)=2`, `c(e,a)=3`, `c(a,e)=5`, `c(a,a)=7` and `ω=d c`.
   The degree-`a` unitors are `2/3` and `2/5`, and
   `ω(a,e,a)=3/5`. The explicit normalized transport uses the inverse
   2-cochain tensorator. Verify all pentagons, triangles and gauge
   identities; using identity unitors or the opposite tensorator fails.

## Downstream consumers

This supplies elementary monoid-graded examples and change-of-grading
functors before imposing a group, rigidity, finite simple set, or
semisimplicity on a tensor-category application. The normalized group
comparison connects to the existing pointed pivotal owner. Noninvertible
monoidal transformations supply a regression test for definitions that
incorrectly require every transformation to be an equivalence.

## Scope and ownership

This roadmap consumes TauCeti’s finite-support carrier, automorphism
classification, group-graded duals and normalized gauge changes. It owns
the additional monoid/general-size graded category comparisons,
scalar skeletal model with trivial coefficient action, grading pushforward,
identity endomorphism classification and unnormalized-unit bridge.
Mathlib owns the underlying graded convolution and reindexing APIs.
PivotalSpherical owns normalized rigid group-graded categories and their
pivotal/spherical/indicator theory. ConcreteFusionCategories owns finite
pointed fusion models, tensor/fibre functor and module-category
classifications. General Gr-category coefficient actions and geometric
tangles are outside this roadmap. No assertion of finite-category or
fusion-category structure is made for an infinite set of degrees.

## Exact supplier contracts

### From Mathlib

`GradedObject` provides the degreewise category and evaluation;
`GradedObject.single` supplies homogeneous objects;
`GradedObject.map` and `mapObj` are coproduct pushforward for a map of
indices. `GradedObject.Monoidal` supplies ordered convolution, summand
inclusions, tensor morphisms, associators and unitors under its stated
coproduct/preservation assumptions. The ModuleCat preservation instances are supplied by the imports
listed in §0.1; the component and homogeneous-line comparisons remain targets. Full subcategories, finite dimension, tensor duals and monoidal
natural transformations are used in their native forms.

### From TauCeti

`VecTwisted` is the finite-support finite-projective monoid-graded carrier;
its `objects_isMonoidal`, `instMonoidalCategory`, `delta`, `deltaHom` and
`bijective_algebraMap_delta` supply the tensor closure and homogeneous maps.
`VecTwisted.monoidalAutCharacterEquiv` supplies finite-total automorphisms,
and `rigidCategory` and `rightDual_obj` supply group-graded duals.
`TwistedGradedObject.instMonoidalCategory` and
`GradedObject.TwistingCocycle.Gauge.equivalence`/`functorMonoidal` supply
normalized cocycle changes. `GradedObject.HasFiniteSupport.mapObj` and
`GradedObject.totalLaxMonoidal` supply the support image and lax total functor.
The all-graded endomorphisms allowing zero values, dualizable-line criterion,
strong pushforward comparison and unnormalized unit/cochain extension are
this roadmap’s additional targets.

### From CohomologyOfGroups

§6.1 supplies normalized inhomogeneous group cochains and the natural
quasi-isomorphism from their inclusion into all cochains. Use the trivial
action on `kˣ` and its multiplicative translation. The explicit degree-three
normalization cochain and monoidal tensorator/unit formulas are proved
in §3.1, not inferred as unspecified data from a cohomology-class equality.

### From PivotalSpherical

§8.1 supplies normalized group-graded finitely supported finite-projective
modules, the twisted associator, their duals and normalized cocycle
equivalences. At `R=k` its objects are exactly finite-total graded vector
spaces. §3.2 identifies the already shared normalized carrier, and §3.1
provides the unnormalized extension. §8.2 supplies the normalized
automorphism-character comparison consumed in §2.3.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: Examples2.3.6,2.3.8,2.5.2,2.5.6,2.10.14; Exercise2.3.9,
  Remark2.3.10 and Remarks2.6.2–2.6.3;
  Proposition 2.6.1 for group-cocycle equivalences.
- [MacLane] S. Mac Lane, *Categories for the Working Mathematician*,
  second edition, Springer, 1998, Chapter VII, monoidal categories.
- Native Mathlib sources: `CategoryTheory/GradedObject.lean`,
  `CategoryTheory/GradedObject/{Single,Monoidal}.lean`, and
  `Algebra/Category/ModuleCat/Monoidal/Basic.lean`.
