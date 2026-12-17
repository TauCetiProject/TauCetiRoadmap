# Roadmap: monoid-graded monoidal categories

**Summary.** Grading by a monoid, rather than a group, gives monoidal
categories with noninvertible homogeneous objects and noninvertible monoidal
endomorphisms of the identity. This roadmap builds these examples on Mathlib's
existing graded-object convolution, proves grading-pushforward and scalar
transformation classifications, and compares unnormalized cocycle presentations
with the normalized rigid group-graded model. It supplies the generality of
EGNO Examples 2.3.6, 2.3.8–2.3.10, 2.5.2 and 2.5.6 without turning every monoid
into a group or every monoidal transformation into an isomorphism.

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

`Vec_S^fd` means finite **total** dimension `dim_k(⊕_s V_s)`, equivalently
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

Reuse the native graded category, `GradedObject.map`, `single`, and
`GradedObject.Monoidal` convolution and coherence. Supply the actual
coproduct-existence and tensor-preservation instances for `ModuleCat k`
for arbitrary small index types. Establish the component formula above,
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

Build the full subcategory `Vec_S^fd` using finite total dimension of the
direct sum. Prove its finite-support/finite-component characterization,
closure under unit, convolution, finite sums, kernels and cokernels, and
the resulting full faithful k-linear strong monoidal inclusion into
`Vec_S`. Each object is a finite sum of `δ_s`, with multiplicity
`dim_k V_s`; the `δ_s` are pairwise nonisomorphic simple objects. Tensor
dimension is the product of total dimensions. No finite cardinality of
`S` is needed. Give the explicit warning example `S = Multiplicative ℕ`
with one copy of `k` in every degree: every component is finite-dimensional
but total dimension is infinite.

*Needs:* §0.1; Mathlib `CategoryTheory.FullSubcategory`,
`FiniteDimensional`, `Module.finrank`, direct sums and finite support.

## Layer 1: scalar skeletal models

### 1.1 The category C_S(A)

Construct objects `δ_s`, with Hom equal to a copy of `A` when the labels
agree and empty otherwise. A morphism can be represented by a label
equality and its scalar. Identity is `1`, composition is scalar
multiplication, tensor multiplies object labels in their given order and
multiplies scalars. Prove category laws, tensor interchange, strict
associativity and unit comparison, and all basic Hom/isomorphism formulas.
The scalar interchange uses commutativity of `A`, not commutativity of `S`.
Every arrow is invertible, but not every object is tensor-invertible.
Define the functor induced by a monoid map on labels and a group map on
scalars and prove its strong monoidal structure and composition formulas.

*Needs:* Mathlib `CategoryTheory.Category`,
`CategoryTheory.MonoidalCategory`, `MonoidHom`, `CommGroup`.

### 1.2 Comparison with graded lines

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

For `f : S →* T`, reuse `GradedObject.map` to construct
`f_! : Vec_S → Vec_T`, with `(f_! V)_t = ⊕_{f(s)=t} V_s`.
Build a strong monoidal tensorator using the actual canonical bijection
between indices `(s,r)` and `((f(s),f(r)),s,r)` with their multiplication
constraints; prove its formulas on each tensor summand, inverse,
naturality, unit and associator coherence. Supply `f_!(δ_s) ≅ δ_{f(s)}`,
canonical identity/composition comparisons and their coherence. Restrict
to finite total dimension: the image of finite support is finite even
when fibres of `f` are infinite. The map to the trivial monoid gives
the ordinary forgetful/direct-sum tensor functor.

*Needs:* §§0.1–0.2; Mathlib `CategoryTheory.GradedObject.map`,
`CategoryTheory.GradedObject.mapObj`, coproduct comparison isomorphisms.

### 2.2 All monoidal endomorphisms of the identity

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
component on `δ_1` (degree one in additive notation) is zero.

### 2.3 Invertibility and the group boundary

The transformation of §2.2 is an isomorphism iff every `χ(s)` is
nonzero. Identify its automorphism subgroup with `S →* kˣ` by the
explicit lift and inverse; for a group `G`, every map `G →* k` has
nonzero values, and all these transformations are invertible.
Prove that `δ_s` has a left and right dual iff `s` is a unit of `S`;
when `s` is a unit, give its dual, evaluation, coevaluation and triangle
identities. For group grading, construct duals of every finite-total
object by `(V*)_g = (V_{g⁻¹})*`. No rigidity assertion is made for all
arbitrary-dimensional graded vector spaces. Relate the group automorphism
classification to the untwisted case of PivotalSpherical §8.2.

*Needs:* §§0.1–0.2, 2.2; Mathlib rigid-category duals,
`IsUnit`, `Units`, finite-dimensional vector-space duality.

## Layer 3: cocycle presentations with their unitors

### 3.1 Unnormalized cocycles and explicit normalization

For a group `G` and a not necessarily normalized `ω : G³ → kˣ`
satisfying
`ω(h,l,m)ω(g,hl,m)ω(g,h,l) = ω(gh,l,m)ω(g,h,lm)`,
construct the all-graded and finite-total twisted categories using the
same native convolution and associator multiplied by `ω(g,h,l)`.
The left unitor in degree `g` is multiplication by `ω(1,1,g)⁻¹`;
the right unitor is multiplication by `ω(g,1,1)`. Prove naturality,
pentagon, triangle, their equality at the unit and all summand formulas.
In particular prove `ω(1,1,1)=1` and
`ω(g,1,h)=ω(g,1,1)ω(1,1,h)`. Do not silently set these unitors to `1`.

Give an explicit 2-cochain `b` with
`b(1,h)=ω(1,1,h)⁻¹`, `b(g,1)=ω(g,1,1)` and `b(g,h)=1` otherwise.
The overlap at `(1,1)` agrees. Prove `ω' = ω · d b` is normalized.
Construct the identity-on-underlying-grading strong monoidal equivalence
from the `ω` category to the `ω'` category with tensorator `b(g,h)⁻¹`
and unit scalar `1`, including all coherence and inverse formulas.
More generally, the same formula transports any `ω' = ω · d b`,
with unit scalar `b(1,1)`, checking the unnormalized source and target
unitors. Prove composition of gauge transports and action on Hom spaces.

*Needs:* §§0.1–0.2; CohomologyOfGroups §6.1;
Mathlib `CategoryTheory.MonoidalCategory`,
`CategoryTheory.Functor.Monoidal`, `Units`.

### 3.2 Comparison with the normalized rigid owner

Compare the finite-total normalized `k`-linear group-graded model of
§3.1 with PivotalSpherical §8.1 at `R=k`, preserving each component,
scalar, summand inclusion, associator and dual. Use that owner's
normalized cocycle equivalence and finite-projective duality, rather
than redeveloping its pivotal/spherical structures. Establish the
comparison as a k-linear strong monoidal equivalence and record its
object/morphism, tensorator, unit and normalization formulas. With
§3.1 this gives the rigid interpretation of the unnormalized examples.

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

This roadmap owns the monoid/general-size graded category comparisons,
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
coproduct/preservation assumptions. The module-category instances and
comparisons required to instantiate those assumptions are targets in
§0.1. Full subcategories, finite dimension, tensor duals and monoidal
natural transformations are used in their native forms.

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
spaces. §3.2 proves the actual comparison to this model; no new pivotal
or spherical owner is introduced.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: Examples 2.3.6, 2.3.8–2.3.10, 2.5.2 and 2.5.6;
  Proposition 2.6.1 for group-cocycle equivalences.
- [MacLane] S. Mac Lane, *Categories for the Working Mathematician*,
  second edition, Springer, 1998, Chapter VII, monoidal categories.
- Native Mathlib sources: `CategoryTheory/GradedObject.lean`,
  `CategoryTheory/GradedObject/{Single,Monoidal}.lean`, and
  `Algebra/Category/ModuleCat/Monoidal/Basic.lean`.
