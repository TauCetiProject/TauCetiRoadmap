# General SL_N-type tensor reconstruction

## Summary

Classify semisimple rigid complex-linear tensor categories with the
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

## Conventions and ownership

Fix N≥2. C is essentially small, additive, idempotent complete,
semisimple, rigid and complex-linear, with finite-dimensional Hom
spaces, simple unit and finite decompositions of every object. The
simple classes can be infinite. A marking is an isomorphism of based
semirings K₀⁺(C)≅K₀⁺(Rep(SL_N)) and its specified fundamental object X.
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
is δ^N=λ=q^{N(N−1)}, not λ=1. Keep δ distinct from the
Jordans determinant scalar of SUTypeUnitaryReconstruction.

GenericQuantumGroupTensorCategories owns generic modules, their
highest-weight comparisons and the new complex type-A determinant
model in §0.3. TypeAHeckeAlgebras owns native algebras, trace radicals
and finite-colour operators. This roadmap owns reconstruction from an
arbitrary category. SUTypeUnitaryReconstruction owns the C*-specialization;
TypeAFusionReconstruction owns truncated fusion rings; FiniteTypeAVOARealization
owns finite VOA realization. None substitutes for this general scope.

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

*Needs:* SchurWeyl §8.1; QuantumGroupsAtRootsOfUnity §§1.8, 3.3;
GenericQuantumGroupTensorCategories §§0.2–0.3;
Mathlib finite supports, root data and monoidal categories.

### 0.2 Tensor words, splittings and degree-support laws

Construct specified parenthesized tensor powers, finite direct sums
and idempotent corners with their comparison maps. From the marking
prove Hom(X^m,X^n)=0 unless m≡n mod N and construct the unit
summand of X^N. Give all simple isotypic projectors and their natural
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
in [J] §5 and [PR]'s final section.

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
tensor powers is constructed without an input braiding on C.

The source's final-section introductory expression for its generator
must be compared with the explicit relation and operator in §3;
it is not copied as a native-generator formula.

*Needs:* §§0.2, 1.1; TypeAHeckeAlgebras §1.1;
Mathlib complex algebraic closure and algebra homomorphisms.

### 1.3 Algebraic left inverses, statistics and commutants

Construct compatible algebraic left inverses using the specified
rigid pairings and determinant arrows; prove their normalization,
module laws and tensor-padding formulas. Extract the statistics
parameter and compare the preferred positive-height-N convention
with the complex finite-colour representation. Use native Ocneanu
trace uniqueness and multiplication-pairing radicals, not tr(h†h).
Prove equality of the actual kernels and surjectivity onto End(X^n)
in every degree, including all simple multiplicity blocks. Supply the
algebraic nondegeneracy needed to compare those kernels. [PR]'s
discussion of quasiequivalence and [KW]'s commutant theorem are the
source targets; a C*-trace argument does not prove them here.

*Needs:* §§0.2, 1.2; GenericQuantumGroupTensorCategories §0.3;
TypeAHeckeAlgebras §§1.2–1.3, 2.1–2.2, 2.4;
Mathlib trace pairings and finite-dimensional algebra modules.

### 1.4 Exclude nontrivial roots using infinite branching

Prove that the extracted preferred κ is not a nontrivial root of
unity. Compare finite Hecke blocks, trace radicals and Young branching
with the arbitrarily high tensor powers demanded by the infinite
SL_N marking. Do not infer the exclusion from positivity. Normalize
the square-root choice so the concrete q model is generic or q=1,
and construct the comparison for any alternate allowed choice.
Quantum factorials are invertible on the generic fibre; at q=1 use
their classical integer values, not a quotient with denominator q−1.

*Needs:* §§0.1, 1.2–1.3; TypeAHeckeAlgebras §§1.2–1.4, 2.2;
Mathlib roots of unity and finite branching combinatorics.

## Layer 2: determinant and mixed-degree morphisms

### 2.1 Exterior idempotents and determinant normalization

Identify the native normalized height-r antisymmetrizers with the
exterior-channel projectors for r≤N, and prove the height-(N+1)
kernel relation. Construct ν,π with πν=1 and νπ=η(E_N), retaining
all quantum factorials and source letter reversals. Compute tensor
padding, cups/caps and the algebraic contraction formulas in the
concrete model using bases and dual bases. A dual-basis contraction
does not introduce a Hermitian adjoint. Compare ν rescaling with π's
inverse rescaling and prove all invariant composites unchanged.

*Needs:* §§0.2, 1.3–1.4; GenericQuantumGroupTensorCategories §0.3;
TypeAHeckeAlgebras §§1.2–1.3, 2.4;
Mathlib dual bases and finite tensor products.

### 2.2 The corrected block scalar and phase relation

Construct the N-by-N block crossing from the actual Hecke generators
and prove it preserves the determinant line. Compute λ in the
concrete vector-space model and transport it through the full
commutant comparison: λ=q^{N(N−1)}. Prove δ≠0 and δ^N=λ by
the typed determinant transport equations. If a scalar normalization
z with z^(N²)=λ is used, track the N² crossings and δ/z^N;
do not declare the unnormalized δ an N-th root of unity. Put
w=δ/q^(N−1), prove w^N=1 and compare the source cyclic phase
ζ=w⁻¹. Source: [PR], final-section Lemma 8.1 and its preceding
normalization argument; [NY], introduction.

*Needs:* §§1.3–1.4, 2.1; Mathlib scalar powers, roots and tensor coherence.

### 2.3 Full cyclic associator twists and gauge maps

On the central degree define φ_ζ(a,b,c)=ζ^{carry_N(a,b)c}, with
carry_N(a,b)=⌊(a+b)/N⌋−⌊a/N⌋−⌊b/N⌋. Prove independence
of lifts, normalized cocycle, pentagon and unit equations. Construct
the twisted category on all finite sums and retracts with its actual
tensor, associator, dual evaluations and rigidity. Prove the cochain
gauge equivalence and compute the change of δ on determinant
transport, fixing the inverse phase convention. Scalar cocycles on
positive powers alone do not define the whole category.

*Needs:* §§0.1–0.2, 2.1–2.2; CohomologyOfGroups §6.1;
Mathlib finite cyclic groups and monoidal coherence.

### 2.4 Mixed Hom spaces and determinant-word reduction

For m≡n mod N pad both words to a common degree with determinant
insertions and retractions. Describe the full Hom space by actual
Hecke corners and prove independence of the padding. Give the
relations that move determinant arrows across Hecke words and
reduce insertion/removal pairs. Prove spanning, linear independence,
composition and tensor-product compatibility, including cups/caps
and zero-degree maps. Do not replace π by ν†. This construction
extends the End comparison of §1.3 to every mixed Hom.

*Needs:* §§0.2, 1.3, 2.1–2.3;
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
simple classes. No C*-completion or finite-fusion reconstruction is used.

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
the original [KW] classification is the reconstruction source.

*Needs:* §§1.2–1.4, 2.2–2.3, 3.1;
Mathlib based semiring isomorphisms and monoidal equivalences.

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
exterior p, complementary a, preferred statistics, δ and the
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
retaining Θ(τ)=∏ τ_i^(−i). For ζ≠±1 the compact realization
can be unbraided. Do not extend its positivity or compact group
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

## References

- [KW] Kazhdan–Wenzl, *Reconstructing monoidal categories*,
  *I. M. Gelfand Seminar*, Adv. Soviet Math. 16, Part 2 (1993),
  111–136. General Hecke extraction, commutant and reconstruction theorem.
- [NY] Neshveyev–Yamashita,
  [*Twisting the q-deformations of compact semisimple Lie groups*](https://arxiv.org/abs/1305.6949v2),
  introduction, §4.2 and Remark 4.4. Preferred complex parameter
  restatement, inverse-sign realization and braiding obstruction.
- [PR] Pinzari–Roberts,
  [*A rigidity result for extensions of braided tensor C*-categories derived from compact matrix quantum groups*](https://arxiv.org/abs/1007.4480v2),
  final section *On the characterization of Rep(S_μU(d))*: general
  determinant normalization, printed Lemma 8.1 and dual-basis calculation;
  the subsequent star-category relations have separate hypotheses.
- [J] Jordans, *A classification of SU(d)-type C*-tensor categories*,
  arXiv:1404.4204, §§5–7, for the idempotent convention and comparison.
- EGNO, *Tensor Categories*, AMS 2015, §8.27.5.

Prepared aided by Muse Spark and Codex.

