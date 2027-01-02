# Roadmap: Hopf algebra braidings, ribbon structures and doubles

**Summary.** This roadmap connects algebraic R-matrices with braidings on
representation categories. A quasitriangular Hopf algebra gives a braiding;
a compatible ribbon element gives a ribbon structure. For a finite-dimensional
Hopf algebra, its Drinfeld double has a factorizable R-matrix and its finite
representation category is braided equivalent to the centre of the original
representation category. None of these assertions assumes semisimplicity.

QuantumGroups supplies finite Hopf-module tensor products and duals;
HopfologicalAlgebra supplies finite Hopf structure results;
NonsymmetricTannakaReconstruction §5.4 supplies general Yetter–Drinfeld modules. NonsymmetricTannakaReconstruction supplies the finite reconstruction
used to compare the coordinate double with the categorical one. The results
feed QuasiHopfAlgebrasAndTwists and GenericQuantumGroupTensorCategories.
Layer 0 fixes representation and duality comparisons, Layer 1 develops
R-matrices and their categorical dictionary, Layer 2 develops ribbon
structures, and Layer 3 constructs and compares doubles. The independent
Layer 4 specializes the native enveloping-algebra dictionary to Lie
representation categories, without making the earlier targets wait for it.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

- Let `k` be a field. Use Mathlib's `Bialgebra`, `HopfAlgebra`, tensor products
  and algebra homomorphisms. Finite-dimensionality is stated on each result
  that needs it; the basic R-matrix theory does not require it.
- `Rep_fd(H)` means finite-dimensional left modules. For arbitrary `H`,
  rigidity uses a bijective antipode. Finite-dimensional Hopf algebras have
  a bijective antipode by the HopfologicalAlgebra supplier.
- Write `R = Σ a_i ⊗ b_i`. The convention is
  `Δᵒᵖ(h)=R Δ(h) R⁻¹`, `(Δ⊗id)R=R₁₃R₂₃`, and
  `(id⊗Δ)R=R₁₃R₁₂`. The braiding is `τ ∘ R`, namely
  `x⊗y ↦ Σ b_i y ⊗ a_i x`.
- A half-braiding in Mathlib's centre has direction `Z⊗X → X⊗Z`.
  EGNO's centre uses `X⊗Z → Z⊗X`. Every centre comparison must state the
  inversion and the induced braiding/opposite comparisons explicitly.
  Put `e_{X,Z}=γ_{Z,X}⁻¹`. The monoidal inversion comparison sends
  EGNO's `c_{Z,W}=e_{Z,W}` to `γ_{W,Z}⁻¹`, the reverse of the
  Mathlib-centre braiding `γ_{Z,W}`.
- The Drinfeld element is `u=Σ S(b_i)a_i`. A ribbon element is an invertible
  central `v` with `ε(v)=1`, `S(v)=v`,
  `Δ(v)=(v⊗v)(R₂₁R)⁻¹` and `v²=uS(u)`. Its categorical twist is the action
  of `v⁻¹`, not `v`.
- Define factorizability by invertibility of the linear Drinfeld map
  `H* → H`, `f ↦ (id⊗f)(R₂₁R)`. This is a finite-dimensional definition.
  Do not identify it with a categorical nondegeneracy theorem without
  a comparison proof and its hypotheses.

## Layer 0: representations and finite dual comparisons

### 0.1 Underlying tensor and rigid categories

Consume QuantumGroups §8.5 and the `TauCeti.FiniteHopfModuleCat`
subcategory and monoidal forgetful API. Consume the all-module tensor
structure of HopfologicalAlgebra §2.1. State only the extra exact
`k`-linear and rigid comparison refinements between these existing models. Preserve
associators, unitors and both duals under these comparisons. Separate
bialgebra monoidality from antipode-dependent rigidity; no braiding is
assumed here. Reuse existing Hopf-algebra/category equivalences rather than
introducing incompatible carriers. *Needs:* existing modules, monoidal
functors and the two named suppliers. Source: [EGNO] §§5.2–5.3.

### 0.2 Pairings and opposite structures

Consume the Hopf structure on the finite linear dual. Prove the required
evaluation, dual-basis and naturality identities, including independence
of the coevaluation tensor from the chosen basis. Provide opposite-algebra
and opposite-coalgebra adapters, with the correct `S⁻¹` where needed.
The adapter cannot replace `H*cop` by `H*` in a double. *Needs:* 0.1,
finite-dimensional linear duality and the existing finite-dual Hopf API.
Source: [EGNO] §5.2 and Proposition 7.14.3.

## Layer 1: quasitriangular and coquasitriangular structures

### 1.1 R-matrices and their API

Define an R-matrix (`RMat` in `Suggested.lean`) as a unit of `H⊗H`
satisfying the three displayed identities. Prove the counit identities, antipode inverse formulas,
Yang–Baxter equation, and transport along Hopf isomorphisms. Construct
the braiding on all left modules, and its restriction to finite modules.
Prove naturality, both hexagons, the inverse formula and compatibility
with the forgetful tensor functor. Triangular means `R₂₁R=1`; prove it
is equivalent to symmetry on all modules; for finite-dimensional `H`,
the same equivalence holds on finite modules. For arbitrary `H`, restriction
to finite modules supplies only the forward implication. The R-matrix
`(R₂₁)⁻¹` gives the reversed braiding. *Needs:* 0.1 and tensor algebra
leg-placement maps. Source: [EGNO] Definition 8.3.1, Remark 8.3.2 and Example 8.3.4;
[Kassel] Chapter VIII.

### 1.2 Recovering an R-matrix

For the category of all left modules, recover `R` from the braiding on
the regular module by evaluation at `1⊗1`, and prove that naturality
forces the formula on all modules. Establish inverse constructions,
not only an existence result. If `H` is finite-dimensional, prove the
same dictionary for `Rep_fd(H)`, since the regular module is then an
object of that category. The native `exists_equiv_rMat_braidedCategory`
selects an equivalence with the pure-tensor formula `Σ b_i y ⊗ a_i x`,
rather than just an unspecified bijection. Its signature takes `k` and `H`
in one universe; the general carriers allow independent
universes. Do not apply this argument to only finite
modules over an infinite-dimensional algebra: their braiding can come
from a completed R-matrix. *Needs:* 1.1. Source: [EGNO] §8.3.

### 1.3 Finite-dual comparison with coquasitriangular structures

Consume the convolution-invertible R-form, its multiplication identities
and the braided reconstruction dictionary of NonsymmetricTannakaReconstruction
Layer 3. Supply left `H`-comodules ↔ right `H^cop`-comodules by flipping
the coaction, with the corresponding R-form argument flip. Finite left
`H`-modules instead identify directly with right `H*`-comodules; their
R-form is `r(f,g)=(f⊗g)(R)`. State these distinct comparisons separately.
For left comodules, use the
corrected braiding `x⊗y ↦ R(y₋₁,x₋₁)y₀⊗x₀`. Prove its naturality,
hexagons and inverse, and the corresponding cotriangular/symmetric
criterion. For finite-dimensional `H`, prove the dual dictionary with
quasitriangular structures, preserving the stated coaction and tensor
conventions. Include morphisms, base extension and comparison with
finite duals. *Needs:* 0.2, 1.1, comodule tensor products and
NonsymmetricTannakaReconstruction Layer 3. Source: [EGNO]
§8.3, including the corrections to Examples 8.3.20–22.

## Layer 2: Drinfeld elements and ribbon representations

### 2.1 The Drinfeld element and pivotal action

Define `RMat.u` and prove invertibility of `u` and
`S²(h)=u h u⁻¹` (`RMat.antipode_sq`), and separately the coproduct
identity for `u`. Identify its action with the categorical Drinfeld morphism
through the concrete module duals. For a ribbon element `v`, prove
`g=u v⁻¹` is grouplike and implements `S²`. Consume the associated
pivotal structure of QuantumGroups §8.5 and
`TauCeti.FiniteHopfModuleCat.unitEvalNatIso` and
`TauCeti.FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`;
prove the new identification with the Drinfeld element and twist here. Include the naturality and monoidality comparisons;
an inner square of the antipode alone is not a pivotal structure.
*Needs:* 1.1, rigid module comparisons and the existing Drinfeld-morphism
and pivotal-category API. Source: [Kassel] Chapter XIV; [EGNO] §§8.9–8.11.

### 2.2 The ribbon dictionary

On all left modules construct the balanced twist from a central unit
`v` satisfying `ε(v)=1` and `Δ(v)=(v⊗v)(R₂₁R)⁻¹`, with twist the
action of `v⁻¹`. Recover this central unit from a natural balanced twist
by evaluation on the regular module and prove inverse constructions.
All modules are not asserted rigid, so this is a balanced dictionary.

For finite-dimensional `H`, `Rep_fd(H)` is rigid and contains the regular
module. Prove that dual compatibility is equivalent to `S(v)=v`, giving
the ribbon dictionary on finite modules. Prove `v²=uS(u)` and `ε(v)=1`
as consequences where redundant, not independent existence assumptions.
For infinite-dimensional quasitriangular `H`, a ribbon element
gives a ribbon structure on `Rep_fd(H)` (its antipode is bijective by 2.1); no converse from just finite
modules is claimed. Give separate left/right traces through the pivot `g`,
then compare the supplied pivotal/ribbon APIs.
*Needs:* 2.1 and the finite rigid comparisons of 0.1.
Source: [EGNO] Definition 8.11.1, Proposition 8.11.2 with corrected inverse
of `v`; [Kassel] Chapter XIV.

## Layer 3: the finite Drinfeld double

### 3.1 Categorical and coordinate constructions

For finite-dimensional `H` over any field `k`, first construct the
coordinate algebra on `H⊗H*cop` with multiplication [EGNO] (7.47),
prove its associativity, Hopf structure, factor injections and cross
relation (7.46). Identify its finite modules with `Z(Rep_fd(H))` by the
regular-module half-braiding construction: evaluating at `1⊗z` gives
the `H*cop`-action, and `H`-linearity gives the cross relation (7.46).
This finite-dimensional
coordinate algebra supplies finiteness of the centre over the same `k`.
Prove exactness of `Z(Rep_fd(H)) → Rep_fd(H)` directly: kernels and
cokernels of central morphisms inherit their half-braidings because tensoring
is exact in both variables. These constructions supply the hypotheses of
finite reconstruction without an algebraically closed-field restriction.

Use the exact faithful composite
`Z(Rep_fd(H)) → Rep_fd(H) → Vec_fd(k)` and finite Hopf reconstruction
to construct its endomorphism Hopf algebra. Compare it with the coordinate
`D(H)` through the equivalence preserving the forgetful functor. The
TensorMoritaAndCentres §3.1 finite-centre construction supplies the separate
general comparison when `k` is algebraically closed.
Implement the opposite/inversion
adapters required by the half-braiding convention, and record their
effect on multiplication, coproduct, antipode and canonical R-matrix.
The inversion comparison is tensor but reverses the braiding: if `R_E`
is the R-matrix for the EGNO-centre presentation, the corresponding
Mathlib-centre R-matrix on the same Hopf algebra is `(R_E)₂₁⁻¹`.
Prove this equality on regular modules; do not assert the inversion
comparison is braided with the unchanged `R_E`.
Prove the cross-relation universal property, injectivity of both factors,
the vector-space factorization and `dim D(H)=(dim H)²`. A basis-dependent
presentation must be compared with the basis-independent construction.
*Needs:* 0.2, 1.2 and NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4
for finite Hopf reconstruction; TensorMoritaAndCentres §3.1 only for the
algebraically closed-field comparison. Source: [EGNO] Definition 7.14.5,
Proposition 7.14.6, Exercise 7.14.7 and Proposition 7.14.8.

### 3.2 Braided equivalence and factorizability

Recover the canonical R-matrix from the centre braiding by 1.2, identify
its coordinate coevaluation expression through 3.1, and prove
`Rep_fd(D(H)) ≃ Z(Rep_fd(H))` as braided monoidal categories. Compare
with the general left-left Yetter–Drinfeld model of
NonsymmetricTannakaReconstruction §5.4, whose braiding is
`v⊗w ↦ v₋₁⋅w⊗v₀`, transporting its
action/coaction convention explicitly. Prove that the Drinfeld map of
`D(H)` is bijective by its coordinate formula. No semisimplicity or
ribbon element is needed for this result; do not assert every double
has a ribbon element. *Needs:* 1.2, 3.1, the existing centre braiding and
NonsymmetricTannakaReconstruction §5.4.
Source: [EGNO] §§7.14–7.15, Proposition 8.3.8 and
Exercise 8.6.4(i) for factorizability; [Kassel] Chapter IX.

## Layer 4: elementary Lie-representation comparisons

### 4.1 Native Lie modules and enveloping modules, in both sizes

For a field `k` and any Lie algebra `L`, use native
`TauCeti.LieModuleCat k L` and `TauCeti.FGLieModuleCat k L` for all
representations and finite-dimensional representations respectively.
Objects carry their actual Lie action and morphisms are native Lie-module
homomorphisms. Construct the k-linear equivalence of the all category with
`TauCeti.HopfModuleCat k (UniversalEnvelopingAlgebra k L)`, whose underlying
category is `ModuleCat (UniversalEnvelopingAlgebra k L)`, and its restriction to
`TauCeti.FiniteHopfModuleCat k (UniversalEnvelopingAlgebra k L)`. State every
monoidal comparison on these Hopf-module carriers, whose tensor is over `k`
through the coproduct (`TauCeti/Algebra/Category/HopfModuleCat/Monoidal.lean`).
Do not use the bare `ModuleCat (UniversalEnvelopingAlgebra k L)` for it: for
abelian `L`, `U(L)` is a `CommRing`
(`TauCeti.UniversalEnvelopingAlgebra.instCommRing`) and instance search then
finds Mathlib's tensor over `U(L)`. For `L=kx` acting on `k` by 1 and by 2
that tensor is `k[t]/(t−1,t−2)=0`, while the Lie tensor is `k` with `x`
acting by 3.
Finiteness here is over `k`, not finite generation over `U(L)` or finite
dimension of `U(L)` or `L`. Use universe-compatible carriers and the
existing finite-basis shrink comparisons if a change of universe is needed.

Use `TauCeti.UniversalEnvelopingAlgebra.asModule`, its scalar-tower
comparison, and the inverse Lie action through `ι`. Bundle the existing
`lieModuleHomEquiv` and `lieModuleEquivEquivLinearEquiv` into the functors,
unit and counit; keep the actual identity-on-vector/function comparisons
and prove the functor laws. The universal property, not injectivity of
`ι`, suffices: do not introduce PBW, characteristic-zero, semisimplicity
or finite-dimensional-L hypotheses. Reuse the submodule order isomorphism
and the existing irreducibility/simple-module dictionary. Obtain abelian
categories and exact faithful forgetful functors from the module comparison,
including kernels/cokernels in the finite-dimensional restriction.

The `k`-linear, symmetric monoidal and finite rigid structure on the
native Lie-category carriers is owned by LieHighestWeight §6.3: the
diagonal Lie action `x·(v⊗w)=(x·v)⊗w+v⊗(x·w)`, the unit with zero Lie
action and the flip symmetry. This section consumes that structure and
does not construct a second one on `TauCeti.LieModuleCat` or
`TauCeti.FGLieModuleCat`; the tensor, unit and symmetry used by the
LieHighestWeight representation ring are the same. The native enveloping
Hopf algebra has `Δ(ιx)=ιx⊗1+1⊗ιx`, `ε(ιx)=0`, `S(ιx)=−ιx`; reuse
`tensorAction_eq_representation` and the Hopf-module tensor suppliers to
make the equivalences strong monoidal, with their actual tensorator and
unit formulas. Cocommutativity of `U(L)`
(`TauCeti.UniversalEnvelopingAlgebra.instIsCocomm`) makes the flip a
`U(L)`-module map; construct that braiding on the Hopf-module carriers and
prove the equivalences send the §6.3 symmetry to it. This is different from
commutativity of a coordinate Hopf algebra in a rational-comodule comparison.

On finite-dimensional objects compare the duals of LieHighestWeight §6.3,
with the native dual Lie action `(x·φ)(v)=−φ(x·v)`, with the Hopf-module
duals through `representation_dual`; compare evaluation, coevaluation and
double dual. The enveloping antipode is involutive, hence bijective
(`UniversalEnvelopingAlgebra.antipode_antipode` and `antipode_bijective`),
without assuming `U(L)` finite-dimensional. The finite-dimensional category is rigid with
simple unit and finite-dimensional Hom; this alone does not make it a
finite tensor category or fusion category. The all-object category is not
declared rigid.

*Needs:* §0.1; HopfologicalAlgebra §2.1; QuantumGroups §8.5;
LieHighestWeight §6.3;
Tau Ceti `LieModuleCat`, `FGLieModuleCat`, the enveloping `Module`,
`HopfAlgebra`, `TensorProduct` and `Dual` APIs; Mathlib Lie modules,
module categories, linear maps and finite-dimensional duality.

**Checks.** For a one-dimensional abelian `L=kx`, an object is a vector space
with an arbitrary endomorphism `N`, with `x` acting as `N` and intertwiners
commuting with `N`. Transport along the existing
`TauCeti.UniversalEnvelopingAlgebra.polynomialEquiv : k[t] ≃ₐ[k] U(L)`,
which sends `t` to `ιx`, and identify the tensor generator
`N⊗id+id⊗N`, unit generator `0` and dual generator `−Nᵀ`.
For `k=ℚ`, the one-dimensional actions `N=λ` give infinitely many
pairwise nonisomorphic simples. The two-dimensional nonzero nilpotent
Jordan action is a nonsplit extension of the trivial representation by
itself. Thus finite-dimensional Lie representations need not form a
finite tensor category and need not be semisimple.

### 4.2 Restriction, forgetting and the rational integration boundary

For every Lie algebra map `f:L→L′`, construct restriction on both native
Lie categories, with action `x·v=f(x)·v`. Compare it with restriction
of scalars along the native enveloping algebra map `U(f):U(L)→U(L′)`;
give its formula on `ι`, on intertwiners, and on tensor/unit objects.
Prove the identity/composition comparisons and that restriction is exact,
faithful and strong symmetric monoidal. It preserves finite dimension.
Compare forgetting to all vector spaces and to finite-dimensional vector
spaces with the regular module restriction along `k→U(L)`, and prove
compatibility with the all/finite inclusions and the equivalences of §4.1.
Forgetting the algebra action is not by itself this monoidal comparison:
the tensor on `U(L)`-modules here is over `k` via the Hopf coproduct.

For the abelian one-dimensional example, restriction along `x↦cx`
sends `N` to `cN`, including `c=0`.

*Remark, not a target of this or any other roadmap here.* In characteristic
zero, finite-dimensional rational `G_a` representations, as comodules over
`k[t]`, correspond to nilpotent `N` with action `exp(tN)`; `N=id` is a Lie
representation that does not integrate, since `exp(t)` is not a polynomial.
This marks the boundary of any such comparison; it is not an equivalence
between all Lie representations and all rational representations, and the
Lie-module/enveloping equivalence does not use integration.

*Needs:* §4.1; Tau Ceti enveloping `Functoriality`, `Abelian`,
`Polynomial`, native action pullback and module restriction; Mathlib
polynomial algebra and Lie module maps. The rational-integration remark
above is not a need.

**Checks.** `f=id` and `c=0` give identity and trivial actions; restriction
commutes with `N⊗id+id⊗N` and `−Nᵀ`. An intertwiner is unchanged as a
linear map, so restriction is always faithful. Along a surjective `f` it is
full: along `kx→0` it sends a vector space to itself with `N=0`, and every
linear map is an intertwiner. Along the injective `0→kx`, the forgetful
functor, it is not full: on `k²` with the nilpotent Jordan block the
intertwiners are the 2-dimensional commutant `{a·id+b·N}`, while the linear
maps form all of `M₂(k)`.

## Worked examples

- The cocommutative group algebra has `R=1⊗1`; its finite modules have
  their ordinary symmetric tensor product.
- For `k[C₂]` in characteristic different from two, compare the ordinary
  R-matrix with the super R-matrix of [EGNO] Example 8.3.6. They yield
  different symmetry data on the same underlying module category. For
  the super R-matrix, `u=g`. The choice `v=1` gives pivot `g`, odd
  dimension `−1` and twist `1`; `v=g` gives pivot `1`, odd dimension
  `1` and twist `−1`, detecting the inverse-twist/pivot distinction.
- Over ℂ take `H=ℂ^C₃` and `R(a,b)=ζ^(ab)`,
  `ζ=exp(2πi/3)`. On degree a, `u(a)=ζ^(-a²)` and choose
  `v=u`, so the pivot is `1` and the twist is `v⁻¹(a)=ζ^(a²)`.
  At a=1 these are distinct scalars; this separates v from v⁻¹
  and pins `pivot=u v⁻¹` without relying on an involution.
- For nonabelian finite `G`, `k^G` has no R-matrix: the product of simple
  graded objects is not commutative on isomorphism classes.
- Construct `D(kG)` as the conjugation crossed product and match its
  graded-equivariant representation model. Its dimension is `|G|²` and
  it has the ribbon element given by its Drinfeld element in every
  characteristic. Do not infer fusion when the characteristic divides
  `|G|`.
- A cotriangular bicharacter satisfies `R(a,b)R(b,a)=1`, not merely
  `R(a,b)=R(b,a)`.

## Scope and ownership

This roadmap owns the R-matrix/ribbon dictionaries, their comparison with
existing categorical structures, and the finite double/centre dictionary.
Layer 4 also owns the elementary native Lie-category/enveloping-module
comparison and its restriction/forgetful compatibility; it reuses rather
than reproves the existing enveloping action, Hopf, tensor and dual APIs.
The `k`-linear, symmetric monoidal and finite rigid structure on
`TauCeti.LieModuleCat` and `TauCeti.FGLieModuleCat` itself is owned by
RepresentationTheory/LieHighestWeight §6.3, for every Lie algebra over every
field; Layer 4 consumes it and only compares it with the enveloping
Hopf-module structure. LieHighestWeight does not consume this roadmap, so
the edge runs one way. Faithful finite-dimensional representation
constructions belong to RepresentationTheory/AdoIwasawa, highest-weight and
complete-reducibility theorems to RepresentationTheory/LieHighestWeight, and
rational affine group representations to TannakianCategories; the rational
`G_a` comparison of §4.2 is a remark, not a target. Earlier layers do not
consume Layer 4.
It does not own Hopf integrals, Frobenius theory, basic Hopf-module tensor
products, Nichols algebras or bosonization. HopfologicalAlgebra Layers 1–3
and 7 supply those algebraic constructions; QuantumGroups §8.5 supplies
the existing finite-module tensor and pivotal structures.
General quasi-Hopf twisting and quasi-R-matrices belong to
QuasiHopfAlgebrasAndTwists. Completed R-matrices for generic quantum groups
belong to QuantumGroupsAtRootsOfUnity. GenericQuantumGroupTensorCategories
is a downstream consumer for model and coefficient comparisons; the all-module recovery
theorem here does not turn such completions into elements of `U_q⊗U_q`.
Weak Hopf reconstruction belongs to TensorFibreFunctorsAndReconstruction.
Categorical centralizers and modular-data theorems belong to
BraidedFusionAndModularData.

## Exact supplier contracts

### From Mathlib

Use `HopfAlgebra`, `Bialgebra`, tensor products, convolution, finite duality,
`ModuleCat`, monoidal/rigid/braided categories, monoidal functors and
`Center`. Adopt the carrier/category equivalences between algebraic Hopf
algebras and Hopf objects in modules; required adapters preserve the
chosen multiplication and antipode conventions.

### From QuantumGroups

Section 8.5 supplies `TauCeti.FiniteHopfModuleCat`, its tensor product over `k`,
unit via the counit and duals using `S` and `S⁻¹`. The ordinary finite-module subcategory and monoidal forgetful functor
already occur in these APIs and HopfologicalAlgebra §2.1; Layer 0 adds
only exact-linear and dual-preserving comparison refinements.

### From HopfologicalAlgebra

Layer 1 supplies antipode bijectivity for finite-dimensional Hopf algebras;
Layer 2 supplies all-module monoidality and its finite restriction;
Layer 3 supplies finite-dual comparisons. Its §7.3 only supplies
diagonal bicharacter-graded Yetter–Drinfeld examples, not general Hopf
Yetter–Drinfeld modules; the general owner is
NonsymmetricTannakaReconstruction §5.4.

### From Tau Ceti

Layer 4 uses `TauCeti.LieModuleCat` and `TauCeti.FGLieModuleCat`
(`TauCeti/Algebra/Category/LieModuleCat/Basic.lean`), which already
have native morphisms, isomorphism comparisons and biproducts; their
`k`-linear and symmetric monoidal structure is LieHighestWeight §6.3, and
Layer 4 adds the abelian structure and the enveloping comparison rather
than assuming these follow merely from that carrier. Reuse
`TauCeti.UniversalEnvelopingAlgebra.asModule`, `isScalarTower_asModule`,
`asLieRingModule`, `asLieModule`, `lieModuleHomEquiv`,
`lieModuleEquivEquivLinearEquiv` and the submodule dictionary
(`TauCeti/Algebra/Lie/UniversalEnveloping/Module.lean`), the existing
Hopf instance (`HopfAlgebra.lean`), `tensorAction_eq_representation`
(`TensorProduct.lean`) and `representation_dual` (`Dual.lean`).
`Functoriality.lean` supplies the enveloping-map comparison. `Abelian.lean`
supplies commutativity of `U(L)` for abelian `L`
(`TauCeti.UniversalEnvelopingAlgebra.instCommRing`) and
`symmetricAlgebraEquiv`; the one-variable identification `k[t] ≃ₐ[k] U(L)`
is `TauCeti.UniversalEnvelopingAlgebra.polynomialEquiv` (`Polynomial.lean`).
The dual and symmetry use `UniversalEnvelopingAlgebra.antipode_antipode`
and `antipode_bijective` (`Antipode.lean`) and the cocommutativity instance
`TauCeti.UniversalEnvelopingAlgebra.instIsCocomm` (`Bialgebra.lean`); the
Hopf-module carriers and their coproduct tensor are `TauCeti.HopfModuleCat`
(`TauCeti/Algebra/Category/HopfModuleCat/Monoidal.lean`) and
`TauCeti.FiniteHopfModuleCat`. These unbundled theorems are suppliers, not
substitutes for functor laws or monoidal coherence.

Reuse `TauCeti.ConvolutionDual.instHopfAlgebra`, existing comodule and
finite-module carriers, centre/half-braiding structures, and the pivotal,
Drinfeld-morphism and ribbon-category APIs. None supplies an algebraic
R-matrix or a double merely by having the categorical definition.

### From TensorMoritaAndCentres

Section 3.1 supplies the general finite-centre comparison when `k` is
algebraically closed. Over an arbitrary field, the coordinate module model
and exact-tensor kernel/cokernel construction of 3.1 here supply finiteness
and exactness directly. Neither comparison assumes semisimplicity.

### From NonsymmetricTannakaReconstruction

Sections 1.3 and 2.1–2.4 supply finite exact faithful strong-monoidal
reconstruction, the Hopf structure on the finite dual endomorphism algebra,
and a tensor equivalence preserving the fibre functor. Layer 3 supplies
the R-form and coquasitriangular/braided reconstruction dictionary;
§1.3 here adds only the finite-dual and left/right-coaction adapters.
This supplier does not depend on Layer 3 here.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  Mathematical Surveys and Monographs 205, AMS, 2015, §§5.2–5.3,
  7.14–7.15, 8.3 and 8.9–8.11; with the authors' corrections dated
  November 8, 2026.
- [EGNO] Example 2.3.5, for the all/finite Lie-representation examples
  in Layer 4; Example 5.5.1, for the tensor equivalence between
  `U(𝔤)`-modules and Lie representations; Example 2.10.13, for rigidity of
  the finite-dimensional category with the dual action `−ρ(a)*`.
  J. E. Humphreys, *Introduction to Lie Algebras and Representation
  Theory*, Graduate Texts in Mathematics 9, Springer, 1972, §17, for the
  enveloping-module dictionary.
- [Kassel] C. Kassel, *Quantum Groups*, Graduate Texts in Mathematics 155,
  Springer, 1995, Theorem VIII.2.4, Propositions VIII.3.1 and VIII.4.1,
  Definition IX.4.1, Lemma IX.4.2, Theorem IX.4.4 and Propositions
  XIV.6.2–XIV.6.4. Kassel uses the factor order `(H^op)* ⊗ H`;
  the coordinate model here follows EGNO (7.47) on `H ⊗ H*cop`,
  with the comparison adapters of 3.1.
