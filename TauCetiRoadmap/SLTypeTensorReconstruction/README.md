# Roadmap: general SL_N-type tensor reconstruction

**Summary.** Classify semisimple rigid complex-linear tensor categories with the
infinite based semiring of finite-dimensional SL_N representations,
without assuming a C*-structure, a pivotal structure or an input
braiding. Construct the actual Hecke actions, determinant arrows and
all mixed tensor-word morphisms, then a full tensor equivalence with
a cyclic associator twist of the generic or classical SL_N model.
Include parameter transport, changes of marking and ordinary braiding.

The main reconstruction theorem is Kazhdan–Wenzl, as restated in
Neshveyev–Yamashita [NY] and Pinzari–Roberts [PR]. The latter's general
vector-space calculation corrects the determinant-block scalar.
The infinite representation semiring is not the finite Verlinde ring.
An isomorphism of rings or tensor-power End algebras alone is not the
required tensor equivalence.

Layer 0 builds the marking and tensor words; Layer 1 extracts the
Hecke action and its kernels; Layer 2 constructs determinant transport,
cyclic twists and mixed Hom spaces; Layer 3 reconstructs the category
and its braidings; Layer 4 compares conventions and unitary models.

## Conventions

Fix N≥2. C is essentially small, additive, idempotent complete,
semisimple, rigid and complex-linear, with finite-dimensional Hom
spaces, simple unit and finite decompositions of every object. The
simple classes can be infinite. A marking is an isomorphism of based
semirings K₀⁺(C)≅K₀⁺(Rep(SL_N)) and its specified fundamental object X.
Use `TauCeti.SplitK0.simpleBasis` and `TauCeti.fusionCoeff` from
`TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`, with the
duality of `TauCeti/CategoryTheory/Semisimple/Rigid.lean`, for the
positive cone and simple basis of K₀. The model marking against its
dominant weights and actual tensor-multiplicity spaces is built in §0.1.
Keep actual simple representatives and inclusion/retraction maps;
isomorphic tensor words are not definitionally equal.

Use the native TypeAHeckeAlgebras convention T_i²=(q−q⁻¹)T_i+1,
q≠0, and write κ=q², g_i=qT_i. Thus (g_i−κ)(g_i+1)=0.
The exterior-channel idempotent p has g_i=κ−(κ+1)p_i.
Pinzari–Roberts instead uses h_i²=(1−κ)h_i+κ, with
h_i=κg_i⁻¹=qT_i⁻¹=1−(κ+1)p_i in the compared model.
Declare and prove that adapter, including eigenvalues and word order.
No positivity is used to select q. Treat q=1 classically; for the
generic model q has infinite multiplicative order.

Choose ν:1→X^N and π:X^N→1 with πν=1. They are not adjoints.
The preferred Hecke action fixes a statistics convention as in [PR].
Define δ using the preferred source h-word, after its typed convention
comparison: (π⊗id_X)η(h_N⋯h_1)(id_X⊗ν)=δ id_X.
Let λ=(π⊗π)η(h-block-crossing)(ν⊗ν). The actual corrected relation
is δ^N=λ=q^(N(N−1)), not λ=1. Keep δ distinct from
Jordans's determinant scalar of SUTypeUnitaryReconstruction.

## Layer 0: marked infinite tensor data

### 0.1 The SL_N based semiring and concrete models

Construct the based semiring from dominant type-A weights, finite
supports and tensor multiplicities; compare partitions modulo full
height-N columns with highest-weight labels. Build the marking API,
fundamental object, exterior-power labels, dual and central degree in
ℤ/Nℤ. Prove closure, finite support, units, associativity and the
duality comparisons. Compare it with both the classical q=1 model
and generic models, using actual tensor multiplicity spaces. Every
simple is a retract of some positive tensor power of X. This statement
includes the determinant removal needed for duals.

At the pinned Tau Ceti source, `TauCeti.tensorMultiplicity b lam mu nu`
in `TauCeti/Algebra/Lie/HighestWeight/Tensor.lean` takes weights in
`Module.Dual K H`, for a finite-dimensional Lie algebra with
nondegenerate Killing form, a Cartan subalgebra and a triangularizable
Cartan action over a characteristic-zero field. It is the dimension of
the Lie-module Hom from the irreducible quotient of weight nu into
the tensor product of the quotients of weights lam and mu. The
dominant-integral character identity additionally assumes algebraic
closure. Specializing this construction to the type-A model does not
by itself identify the arbitrary category C's simple classes with
those weights. Section 0.1 must construct that based-semiring marking,
finite-support and model comparison, rather than treating the native
Lie multiplicity as C's fusion coefficient. Once those carriers and
laws are supplied, the native Hecke carrier and algebra homomorphisms
can express §1.2's action and §1.4's surjection; the extraction and
surjectivity remain conclusions to prove, not fields of the marking.

*Needs:* SchurWeyl §8.1; QuantumGroupsAtRootsOfUnity §§1.8, 3.3;
GenericQuantumGroupTensorCategories §§0.2–0.3;
Tau Ceti `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff`;
Mathlib finite supports, root data and monoidal categories.

### 0.2 Tensor words, splittings and degree-support laws

Construct specified parenthesized tensor powers, finite direct sums
and idempotent corners with their comparison maps. From the marking
prove Hom(X^m,X^n)=0 unless m≡n mod N and construct the unit
summand of X^N, with specified `ν:1→X^N`, `π:X^N→1` and `πν=1`.
Give all simple isotypic projectors and their natural
finite matrix-block descriptions. Prove independence under changes
of representatives and bases, and coherent tensor padding. Include
degree zero and the N=2 self-dual fundamental object.

*Needs:* §0.1; Mathlib finite-dimensional linear maps, matrix algebras,
idempotent completion and monoidal coherence.

## Layer 1: general complex Hecke extraction

### 1.1 Two idempotents and the nonzero three-strand scalar

Construct p∈End(X²) onto the exterior-square simple using its actual
inclusion and retraction. In the multiplicity-two block of X³ prove
p₁p₂p₁−γp₁=p₂p₁p₂−γp₂. Establish γ≠0 by the determinant
and rigidity argument for the infinite SL_N semiring; it is a theorem
here, not an assumed Prop field. Treat N=2's missing exterior-cube
block explicitly. The complementary symmetric channel must not be
mistaken for the exterior channel. No self-adjointness or positive
range argument is available. Source: [KW] Proposition 4.2 as discussed
in [J] §5, and [PR] §8, printed p. 20.

*Needs:* §§0.1–0.2; Mathlib finite matrix blocks, scalar multiplication
and rigid tensor-category duality.

### 1.2 Parameter extraction and the actual native tower action

Solve γ=κ/(1+κ)² over ℂ. Prove κ≠0, κ≠−1 and the reciprocal
root comparison, then choose a square root q of κ. Construct
η_n:H_n(q)→End(X^n) by T_i↦q⁻¹(κ−(κ+1)p_i).
Prove the quadratic, adjacent braid and distant commutation relations,
unit/tower maps and tensor juxtaposition. Construct h_i=qT_i⁻¹ and
prove its reversed-sign quadratic relation and source operator formula.
Transport each source
idempotent and generator convention explicitly. The action on positive
tensor powers is constructed without an input braiding on C. The
choice of κ is [J] Notation 5.3, printed p. 16, and the action is
[J] Corollary 5.6, relations (5.5)–(5.7), printed p. 17, following
[KW] §4 and Proposition 4.2. The star-preserving conclusion in that
C*-specialization is separate from the algebraic action constructed here.

[PR] §8's first paragraph, printed p. 20, writes `qa−(I−a)`,
at its parameter `q=κ`, with `a` projecting to the exterior channel;
[J] Notation 5.1 and Lemma 5.2, printed p. 16, use `a` for that same
exterior projection. Rename it p here. The negative
`(I−p)−κp` satisfies [PR] §3's `h²=(1−κ)h+κ`. Translate the
idempotent, inverse generator and parameter explicitly rather than
copying that misprint as the native T.

*Needs:* §§0.2, 1.1; TypeAHeckeAlgebras §1.1;
Mathlib complex algebraic closure and algebra homomorphisms.

### 1.3 Algebraic left inverses and statistics

For r≥1, construct `φ_r:End(X^r)→End(X^(r−1))` by
`φ_r(f)=(π⊗id_(X^(r−1)))(id_(X^(N−1))⊗f)(ν⊗id_(X^(r−1)))`,
with associators and the unit-summand arrows of §0.2. Prove
`φ_r(id_X⊗a)=a`, its two-sided module law and
`φ_(r+s)(f⊗g)=φ_r(f)⊗g`. For
`L_n(f)=(id_(X^n)⊗π)f(id_(X^n)⊗ν)` from `End(X^(n+N))`
to `End(X^n)`, prove
`L_n(a⊗νπ)=a` for `a∈End(X^n)`, and the module/tensor laws.
Section 2.1 subsequently identifies `νπ=η_N(E_N)` and gives the
Hecke corner-padding formula; that identification is not an input here.
Extract the statistics
parameter and compare the preferred positive-height-N convention
with the complex finite-colour representation. At this stage compare
only generator and word conventions: the infinite-order commutant and
normalized exterior projectors of GenericQuantumGroupTensorCategories
§0.3 are not inputs before §1.4 excludes nontrivial roots. Use native Ocneanu
trace uniqueness and multiplication-pairing radicals, not tr(h†h).
Construct the induced multiplication pairings and their radicals;
full kernel identification and surjectivity are conclusions of §1.4,
after root exclusion, not inputs to it. [PR]'s
discussion of quasiequivalence (§8, p. 21) and [KW] Theorem 4.1,
as located by [J] Theorem 5.10 and its proof (p. 18), are the
source targets. The trace values are attributed there to [KW]
Proposition 3.1. The algebraic left-inverse formula is also given in
[PR] Proposition 8.2's proof, printed p. 22; its module laws here
follow from `πν=1` without the proposition's involution hypothesis.
A C*-trace argument does not prove the abstract kernel comparison.

*Needs:* §§0.2, 1.2;
TypeAHeckeAlgebras §§1.2–1.3, 2.1–2.2, 2.4;
Mathlib trace pairings and finite-dimensional algebra modules.

### 1.4 Exclude nontrivial roots and identify full commutants

Prove that the extracted preferred κ is not a nontrivial root of
unity. Compare finite Hecke blocks, trace radicals and Young branching
with the arbitrarily high tensor powers demanded by the infinite
SL_N marking. Before exclusion, prove the needed specialized
trace-radical and branching bounds; do not use generic split-block
dimension formulas at a root of unity, or assume the full abstract
kernel identification or surjectivity. Do not infer the exclusion from
positivity. Normalize
the square-root choice so the concrete q model is generic or q=1,
and construct the comparison for any alternate allowed choice.
Quantum factorials are invertible on the generic fibre; at q=1 use
their classical integer values, not a quotient with denominator q−1.
The exclusion is attributed to [KW] Theorem 4.1 by [J] Theorem 5.10
and its proof, p. 18, rather than established by the positive argument
in that C*-specialization.

First establish the trace value and root exclusion by the infinite
branching comparison, without assuming that η_n is onto End(X^n).
Then compare the native trace-radical quotient on all simple blocks
with the marked multiplicity blocks of X^n. Prove equality of the
actual kernels and surjectivity onto End(X^n) in every degree,
including the algebraic nondegeneracy needed for the kernel comparison.
For the concrete model at general complex infinite-order q, consume
GenericQuantumGroupTensorCategories §0.3's full tensor commutant,
excluded Young-block kernel and both mixed-Hom presentations, and
use its separate classical q=1 comparison. This section compares the
supplied concrete commutant with the abstract category. Identify the
actual generator/module
maps and compare all simple blocks in the same tensor degree.

*Needs:* §§0.1, 1.2–1.3; TypeAHeckeAlgebras §§1.2–1.4, 2.2;
GenericQuantumGroupTensorCategories §0.3;
Mathlib roots of unity and finite branching combinatorics.

## Layer 2: determinant and mixed-degree morphisms

### 2.1 Exterior idempotents and determinant normalization

For the native generators, use A_r, D_r, E_r as in
GenericQuantumGroupTensorCategories §0.3; recall their formulas:

    A_r=Σ_(w∈S_r) (−q⁻¹)^ℓ(w) T_w,
    D_r=Σ_(w∈S_r) q^(−2ℓ(w))=[r]!_(q⁻²),
    E_r=D_r⁻¹ A_r.

Use `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` at −q⁻¹ on
the full parabolic subgroup, including its quasi-idempotent formula.
Section 1.4 makes D_r≠0; at q=1 use D_r=r! over ℂ.
In particular E_2=(1−q⁻¹T_1)/(1+q⁻²) is the exterior p of
the conventions. Identify E_r with the exterior-channel projector for
r≤N and prove the strand-image kernel relation for E_(N+1).
Identify §0.2's ν,π with `νπ=η(E_N)`, retaining all quantum
factorials and source letter reversals. Let `W_X=im η_(N−1)(E_(N−1))`.
Restrict π to `W_X⊗X→1` and `X⊗W_X→1`, construct their inverse
coevaluations `1→X⊗W_X` and `1→W_X⊗X`, and prove both snake
identities for each pair. Compare these with the actual exterior image
W of GenericQuantumGroupTensorCategories §0.3; the whole tensor
power `V^(N−1)` is not the dual. Derive
`L_n(η_n(x)⊗η_N(E_N))=η_n(x)` from §1.3's padding formula.
No Hermitian adjoint is introduced. Compare ν rescaling with π's inverse rescaling and prove
all invariant composites unchanged.

*Needs:* §§0.2, 1.3–1.4; GenericQuantumGroupTensorCategories §0.3;
Tau Ceti `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`;
Mathlib dual bases and finite tensor products.

### 2.2 The corrected block scalar and phase relation

Construct the N-by-N block crossing from the actual Hecke generators
and prove it preserves the determinant line. Take the model value of λ
from GenericQuantumGroupTensorCategories §0.3 and transport it through the full
commutant comparison: λ=q^(N(N−1)). Prove δ≠0 and δ^N=λ by
the typed determinant transport equations. If a scalar normalization
z with z^(N²)=λ is used, track the N² crossings and δ/z^N;
do not declare the unnormalized δ an N-th root of unity. Put
w=δ/q^(N−1), prove w^N=1 and compare the source cyclic phase
ζ=w⁻¹. Source: [PR], §8, (8.1) and Lemma 8.1, printed pp. 20–21,
and its preceding normalization argument; [NY], introduction, p. 1
and footnote 1. These report the correction of [KW] Proposition 5.1
and p. 135. NY's footnote points to [PR] §7 in its later version;
the v2 cited here has §8 and the explicit Lemma 8.1.

*Needs:* §§1.3–1.4, 2.1; GenericQuantumGroupTensorCategories §0.3;
Mathlib scalar powers, roots and tensor coherence.

### 2.3 Full cyclic associator twists and gauge maps

On the central degree define `φ_ζ(a,b,c)=ζ^(carry_N(a,b)·c)`,
with carry_N(a,b)=⌊(a+b)/N⌋−⌊a/N⌋−⌊b/N⌋. Compare integer
lifts and prove that this supplies `TauCeti.GradedObject.TwistingCocycle`
on ℤ/Nℤ. SUTypeUnitaryReconstruction §2.1 states the same cocycle
laws in its dagger setting; keep the present central-degree model
comparison and use those laws rather than another cyclic cocycle theory.
Present all finite sums and retracts of the supplied model as graded
objects by central degree. Apply
`TauCeti.TwistedGradedObject.instMonoidalCategory` from
`TauCeti/CategoryTheory/GradedObject/Twisted/Basic.lean` for the
monoidal structure and its pentagon/unit laws. Supply the finite
central-degree coproduct and tensor-coherence hypotheses of that API
from finite biproducts of C, and compare with the model's tensor
product. Use `TauCeti.GradedObject.TwistingCocycle.Gauge`, its
`TauCeti.GradedObject.TwistingCocycle.Gauge.equivalence` and
`TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃` from
`TauCeti/CategoryTheory/GradedObject/Twisted/Equivalence.lean` for
the cochain gauge equivalences. Prove that the model comparison is
monoidal, construct both duals and prove rigidity of this twist.
Compute its change of δ on determinant transport, with the inverse
phase convention. TemperleyLieb §8.3 is the N=2, ζ=−1 comparison;
PivotalSpherical §8.1 supplies the Vec^ω_G and coboundary-gauge
special case. Scalar cocycles on positive powers alone do not give
this graded presentation of the entire model category.

*Needs:* §§0.1–0.2, 2.1–2.2;
TauCetiRoadmap.SUTypeUnitaryReconstruction §2.1; TemperleyLieb §8.3;
PivotalSpherical §8.1; Tau Ceti `TauCeti.GradedObject.TwistingCocycle`,
`TauCeti.TwistedGradedObject.instMonoidalCategory`,
`TauCeti.GradedObject.TwistingCocycle.Gauge.equivalence`,
`TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`;
Mathlib finite cyclic groups.

### 2.4 Mixed Hom spaces and determinant-word reduction

For m≡n mod N pad both words to a common degree with determinant
insertions and retractions. Describe the full Hom space by actual
Hecke corners and prove independence of the padding. Give the
relations that move determinant arrows across Hecke words and
reduce insertion/removal pairs. Prove spanning, linear independence,
composition and tensor-product compatibility, including cups/caps
and zero-degree maps. Do not replace π by ν†. This construction
extends the End comparison of §1.4 to every mixed Hom. [J] Theorem 6.7
with Lemma 6.8, printed p. 21, gives this reduction in its unitary
setting and points to [KW] §2 and Proposition 2.2 b). [PR] §8,
p. 21, fixes its Hecke convention using
[KW] Proposition 3.1 and the corollary to Lemma 4.7.

*Needs:* §§0.2, 1.3–1.4, 2.1–2.3;
Mathlib idempotent corners, finite matrices and tensor coherence.

## Layer 3: full reconstruction and braidings

### 3.1 The full faithful tensor equivalence

Construct the functor from marked tensor words of C to the model
Rep(SL_q(N))^ζ using §2.4's actual Hom comparison. Prove identity,
composition, complex linearity, tensorator, unit and associativity
diagrams. Extend through finite sums and Karoubi completion and
prove full faithfulness and essential surjectivity by the marked simple
family. Compare both duals and the original inclusions/retractions.
Every object is a finite sum even though there are infinitely many
simple classes. No C*-completion or finite-fusion reconstruction is used. The general
classification is the corrected restatement in [NY], introduction p. 1;
[J] Theorem 7.7, printed p. 24, states the unitary classification.

*Needs:* §§0.1–0.2, 1.3–1.4, 2.3–2.4;
GenericQuantumGroupTensorCategories §§0.1–0.3;
Mathlib additive and monoidal equivalences.

### 3.2 The general classification and actual parameter comparisons

State the classification of all C in the conventions, with actual
q,ζ and the tensor equivalence of §3.1. Construct every allowed
model and prove that it has the given based semiring. Express the
preferred source parameters (κ,δ) with κ^(N(N−1)/2)=δ^N,
and prove the simultaneous-inversion adapter using the actual
source Hecke/statistics convention. Compare equivalences and
markings before identifying parameter pairs. Do not apply an
unproved positive-real normalization to arbitrary complex q.
The parameter assertion follows the explicit restatement in [NY];
the original [KW] classification is the reconstruction source, located
through [NY]'s introduction, [J] Theorem 7.7 (p. 24) and [PR] §8,
Lemma 8.1 (p. 21), with their separate algebraic/unitary hypotheses.

*Needs:* §§0.1, 1.2–1.4, 2.2–2.3, 3.1;
Tau Ceti `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff`;
Mathlib monoidal equivalences.

### 3.3 Ordinary braiding and the squared cyclic obstruction

For the concrete twisted model prove existence of a braiding iff
ζ²=1. Construct the allowed quasi-R operators and both hexagons,
including the N-even ζ=−1 case. For necessity compare an assumed
quasi-R matrix with the untwisted one, construct its invariant cochain
F and derive the coboundary Φ₃₂₁Φ. Identify this class with ζ²
and use the actual parameter-distinction theorem of §3.2. Transport
the resulting braiding to C through §3.1. Extend the calculation to
generic complex q on the supplied modules and handle q=1 separately;
[NY] Remark 4.4 gives the compact-case argument and its classification
prerequisite. A fibre functor does not imply a braiding.

*Needs:* §§2.3, 3.1–3.2; GenericQuantumGroupTensorCategories §§1.1, 2.2;
Mathlib braided monoidal coherence and group cochains.

## Layer 4: source adapters, markings and known specializations

### 4.1 Native and source determinant adapters

Give an explicit table and proven maps for native T, g=qT,
exterior p, complementary `1−p`, preferred statistics, δ and the
Jordans scalar τ_J. Include the opposite quadratic convention h,
its inverse braid words and the associated determinant contractions.
Transport coproduct/flip and generator-word
reversal in the concrete models before comparing invariants.
Derive the scalar comparison from those actual maps, including the
cyclic phase, rather than identify τ_J with δ or assume that multiplying
by κ compares every twisted model. The untwisted source model has
τ_J=q^(N+1) and δ=q^(N−1).
Distinguish inversion of parameters, complementation of idempotents
and dualization of the marked object: each has its own map.
Prove every adapter commutes with determinant insertion, tensor
padding and the reconstruction equivalence.

*Needs:* §§1.2–1.3, 2.1–2.4, 3.1–3.2;
TauCetiRoadmap.SUTypeUnitaryReconstruction §§0.2, 2.1;
Mathlib algebra and monoidal equivalences.

### 4.2 The unitary specialization and compact realizations

For C with a specified C*-structure compare the general construction
with SUTypeUnitaryReconstruction's normalized q>0 model, standard
duals and actual unitary tensor equivalence. Compare the compact
realizations via their chosen fibre functors and central cochains,
retaining Θ(τ)=∏ τ_i^(−i). For ζ≠±1 the realized category
admits no braiding (§3.3). Do not extend its positivity or compact group
construction to every complex parameter. The full unitary classification
and realization remain owned by the cited roadmap; this section
proves compatibility of the two reconstructions.

*Needs:* §§3.1–3.3, 4.1; TauCetiRoadmap.SUTypeUnitaryReconstruction §§2.1–2.2, 3.1, 4.1;
Mathlib monoidal natural isomorphisms and group cochains.

### 4.3 Marking changes and functorial invariant API

Construct transport of the marking and all choices through a given
complex-linear tensor equivalence. Compare changing X to its dual
and the type-A diagram automorphism on weights, degrees and cyclic
cochains. Prove independence from simple bases and determinant
scaling. Expose the resulting parameter comparisons as actual tensor
functors and monoidal natural isomorphisms, with composition and
inverse laws; avoid a numerical lookup table without witness maps.

*Needs:* §§0.1–0.2, 2.2–2.4, 3.1–3.2, 4.1;
Mathlib root-datum automorphisms and monoidal natural isomorphisms.

## Checks

The `inverse_generator_quadratic` (§§1.2, 4.1) and
`normalized_determinant_phase` (§2.2) interfaces in `Suggested.lean`
are sanity checks of the algebraic convention adapter, not the Hecke
extraction or reconstruction theorems.

- At q=1 the determinant-block scalar is 1; at N=2,q=2 it is 4,
  so declaring the unnormalized δ a second root of unity fails.
- For N=3,q=2,w=1, κ=4, δ=4 and δ³=κ³=64.
- A non-self-adjoint idempotent still has a complementary channel;
  positivity cannot be used to prove γ≠0 in the general category.
- At N=2 the exterior cube is absent; the determinant and degree
  formulas still retain the self-dual fundamental object.
- q=1 is handled by classical factorials and Schur–Weyl; setting
  q=1 in a displayed expression containing (q−1)⁻¹ is invalid.
- An End-algebra isomorphism without mixed determinant arrows is
  insufficient for a full tensor equivalence.
- A primitive third cyclic phase has a compact realization but no
  ordinary braiding in the compact specialization.

## Scope and ownership

This roadmap owns reconstruction from an arbitrary marked semisimple
rigid complex-linear category, its SL_N central-degree presentation,
specific cyclic-cocycle and determinant adapters, mixed Hom comparison,
parameter transport and braiding criterion. It consumes the monoidal
and gauge infrastructure for twisted graded objects.
GenericQuantumGroupTensorCategories supplies the generic modules,
highest-weight comparisons and type-A model of §0.3.
TypeAHeckeAlgebras supplies native algebras, trace radicals and
finite-colour operators. SUTypeUnitaryReconstruction owns the full
C*-classification and compact realizations; §4.2 here compares the
entire unitary construction with the general reconstruction.
TypeAFusionReconstruction owns truncated fusion rings and
FiniteTypeAVOARealization owns finite VOA realization.

## Exact supplier contracts

### From GenericQuantumGroupTensorCategories

Sections 0.1–0.3 give the actual generic/classical type-A carriers,
tensor multiplicities and determinant arrows. Section 0.3 proves the
concrete type-A commutant and excluded Young-block kernel over every
field at infinite-order q, together with both mixed Hom presentations
and the classical complex q=1 comparison. It includes its own
concrete Hecke parabolic Young-rule target; TypeAHeckeAlgebras §1.3
is only a single-box branching supplier. Sections 1.3–1.4 here own the
abstract-category trace/kernel comparison on every multiplicity block.
Sections 1.1 and 2.2 give the untwisted locally finite
R action and its representative-function interpretation used in §3.3.

### From TypeAHeckeAlgebras and SchurWeyl

TypeAHeckeAlgebras §§1.1–1.4, 2.1–2.2 and 2.4 supply the native
Hecke tower, finite blocks, trace comparisons and finite-colour action.
SchurWeyl §8.1 supplies the characteristic-zero classical decomposition.
The native `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` and its quasi-idempotence give A_r;
GenericQuantumGroupTensorCategories §0.3 supplies the model exterior
normalization and determinant arrows. This roadmap compares them
with the abstract category's projectors and determinant transport.

### From SUTypeUnitaryReconstruction

Section 2.1 is the dagger counterpart of the cyclic cocycle and
its determinant phase. Sections 0.2, 2.1–2.2, 3.1 and 4.1 supply
all unitary models, Hom reconstruction, braiding comparison and
compact realizations used in §§4.1–4.2. Their positivity hypotheses
remain part of that specialization.

### From twisted graded objects and their specializations

Tau Ceti's `TwistingCocycle`, `TwistedGradedObject` and `Gauge`
supply the associator, monoidal laws and cochain equivalences.
Section 2.3 provides only the SL_N central-degree application,
rigidity and determinant transport. TemperleyLieb §8.3 supplies the
N=2 sign-twist comparison; PivotalSpherical §8.1 supplies the
finitely supported Vec^ω_G comparison.

## References

- [KW] Kazhdan–Wenzl, *Reconstructing monoidal categories*,
  *I. M. Gelfand Seminar*, Adv. Soviet Math. 16, Part 2 (1993),
  111–136. General Hecke extraction, commutant and reconstruction theorem.
  Its locators here are quoted from [J], [PR] and [NY]; the original
  volume has not been independently read.
- [NY] Neshveyev–Yamashita,
  [*Twisting the q-deformations of compact semisimple Lie groups*](https://arxiv.org/abs/1305.6949v2),
  introduction, §4.2 and Remark 4.4. Preferred complex parameter
  restatement, inverse-sign realization and braiding obstruction.
- [PR] Pinzari–Roberts,
  [*A rigidity result for extensions of braided tensor C*-categories derived from compact matrix quantum groups*](https://arxiv.org/abs/1007.4480v2),
  §8, *On the characterization of Rep(S_μU(d))*: (8.1),
  Lemma 8.1, printed pp. 20–21, and the dual-basis calculation;
  the subsequent star-category relations have separate hypotheses.
- [J] Jordans, *A classification of SU(d)-type C*-tensor categories*,
  [arXiv:1404.4204v2](https://arxiv.org/abs/1404.4204v2), §§5–7, especially Theorem 5.10 and its proof,
  printed p. 18, for the idempotent convention, KW locators and
  C*-comparison. Its positive trace argument is not the general proof.
