# Roadmap: SU(d)-type unitary reconstruction

**Summary.** Classify rigid C*-tensor categories whose fusion semiring is
that of the compact group SU(d), for d≥2. These categories have infinitely
many simple isomorphism classes, although each object is a finite sum of
simples. The reconstruction parameters are a real deformation μ∈(0,1] and
a d-th root of unity ω; the category is unitarily monoidally equivalent to
the associator twist Rep(SU_μ(d))^(ω⁻¹). The development constructs the
Hecke action, categorical Markov trace, determinant morphism and full Hom
comparison that make this equivalence, and determines when a braiding
exists. It also proves a recognition theorem from explicit generating
relations and supplies compact quantum-group realizations of the twists.

CategoricalOperatorAlgebras supplies C*-categories and unitary tensor
duality. TypeAHeckeAlgebras supplies the native Hecke tower, traces and
positive quotients; GenericQuantumGroupTensorCategories supplies generic
type-1 module models; QuantumGroups supplies unitary corepresentations and
Tannaka reconstruction. The layers fix the models and parameters, recover
Hecke actions and trace kernels, construct the determinant phase and full
Hom equivalence, then prove braiding, recognition and realization.

## Conventions

Work over ℂ. A C*-tensor category means the native complex-linear monoidal
category equipped with CategoricalOperatorAlgebras CA1a/CA2a's dagger,
Banach Hom norms and unitary structural maps, with simple unit, native
rigid pairings, finite orthogonal sums and splittings of projections. It is
essentially small and semisimple with finite-dimensional Hom spaces.
Do not assume finitely many simple classes or call it a fusion category.
The isomorphism of fusion semirings is data; its chosen fundamental object
corresponds to the defining d-dimensional representation. Unitary tensor
functors preserve the dagger and have unitary tensorators. A braiding need
not be unitary.

Use intrinsic categorical traces from standard conjugate solutions;
ordinary Hilbert dimensions are different from these dimensions. Fix
right-associated tensor powers and insert native associators/unitors in
all displayed tensor-word formulas. Strictification, when used in a proof,
comes with a unitary monoidal comparison; it is not a new native carrier.

Keep the three parameters distinct: μ is the deformation parameter,
Q=μ² is Jordans' Hecke parameter, and ω is the determinant phase. The
native algebra is H_n(μ)=TauCeti.TypeAHeckeAlgebra ℂ μ n, with
T_i²=(μ−μ⁻¹)T_i+1. Put g_i=μT_i, so (g_i−Q)(g_i+1)=0, and
a_i=(Q−g_i)/(1+Q). Scalar division here acts on the endomorphism algebra;
it is not division of morphisms. For the categorical reconstruction the
root of unity used in the associator is ζ=ω⁻¹, not ω.

For a positive real x write [r]_x=1+x+⋯+x^(r−1), with [0]_x!=1.
All [r]_Q and [r]_(1/Q) for r≥1 are positive, including Q=1. The
antisymmetrizer is
B_r=∑_(σ∈S_r)(−Q)^(−length σ)g_σ and F_r=B_r/[r]_(1/Q)!.
Keep B_r distinct from its projection F_r.

## Layer 0: native analytic and quantum models

### 0.1 SU(d) fusion rules, grading and tensor generation

Construct the based fusion semiring of the semisimple C*-category, with
finite object decompositions and their multiplicity Hom spaces. Compare
its additive completion with native SplitK0 without replacing a based
semiring isomorphism by an unmarked ring isomorphism. Use the ordinary
SU(d) highest-weight/fundamental representation model, indexed by
partitions λ₁≥⋯≥λ_(d−1)≥0, to specify SU(d)-type. Transfer the finite
tensor multiplicities, the fundamental object X, the exterior labels and
the conjugate X_(1^(d−1)). Prove every simple occurs in a tensor power of
X, and every object is a summand of a finite sum of tensor powers.

Construct the degree |λ| modulo d and show tensor respects it. Prove
Hom(X^m,X^n)=0 when m≢n mod d. The semiring sum is [U⊕V], not the
misprinted [V⊕V] of [J] §2. Supply actual projection splittings and
unitary transports of chosen simple representatives, with finite Hom
dimensions. Do not change the infinite label set into a finite cutoff.

*Needs:* CategoricalOperatorAlgebras §§CA1a, CA2a; Mathlib native
linear categories, finite biproducts and Karoubi completion; Tau Ceti
`TauCeti.SplitK0`; SchurWeyl §§8.1–8.3 for the classical
fundamental model; GenericQuantumGroupTensorCategories §0.2.

Sources: [J] §2, SU(d)-type definition and tensor-power multiplicity lemma;
[FH] §15 for the classical highest-weight and tensor rules. The classical
fundamental/partition comparison is an explicit target here on the supplied
representation model, including the μ=1 case.

### 0.2 The quantum Hilbert model and its native Hecke comparison

On V=ℂ^d with ordered orthonormal basis e_i construct the self-adjoint
operator g on V⊗V by
g(e_i⊗e_j)=(Q−1)e_i⊗e_j+μe_j⊗e_i for i<j,
g(e_i⊗e_i)=Qe_i⊗e_i, and g(e_i⊗e_j)=μe_j⊗e_i for i>j.
Prove the quadratic and braid relations and distant commutation.
Compare this action with μ times the native Jimbo action by the unitary
letter reversal e_i↦e_(d−1−i) on every tensor factor. The native Jimbo
correction occurs for i>j; [J]'s occurs for i<j. An identity comparison
would be wrong.

Construct the determinant vector
S=∑_(σ∈S_d)(−μ)^(−length σ)e_(σ(d))⊗⋯⊗e_(σ(1)),
its normalized isometry s=S/√([d]_(1/Q)!), and their typed tensor maps.
Prove S†S=[d]_(1/Q)!, SS†=η(B_d), ss†=η(F_d), and the cup/Hecke
relations of [J] §4, retaining all scalar factors. Construct the
finite-dimensional Hilbert-space tensor model whose morphisms are generated by g, S and their
daggers under linear combinations, composition and tensor, then sums and subobjects,
its rigid pairings and standard dimensions, and the unitary equivalence
with the compact real form of the supplied type-A quantum module model.
Build the compact real form, positive invariant inner products and
coefficient Hopf *-algebra comparison as targets here for rank d−1;
QuantumGroups' rank-one example does not supply them for all d.
At μ=1 compare with ordinary SU(d) representations separately.

*Needs:* §0.1; CategoricalOperatorAlgebras §§CA1a, CA2a;
TypeAHeckeAlgebras §§1.1–1.3, 2.4;
GenericQuantumGroupTensorCategories §§0.1–0.2;
QuantumGroups §§2.1–2.2, 3.1–3.3, 4.1–4.2;
Mathlib finite-dimensional inner-product and tensor-product APIs;
Tau Ceti `TauCeti.KnotTheory.jimboGenerator`.

Sources: [J] §4, its defining T/S formulas and explicit computations;
[NY] §§1.1, 2.1 and 4.1. The norm is the square root of [d]_(1/Q)!;
the line after [J]'s norm-square computation omits this square root.

## Layer 1: extracting the Hecke action

### 1.1 The exterior projection and Hecke parameter

For an arbitrary SU(d)-type C*-category use the projection a onto the
exterior-square simple in X⊗X. Prove the three-strand relation
a₁a₂a₁−γa₁=a₂a₁a₂−γa₂ for a nonzero scalar γ. Extract μ∈(0,1]
and γ=Q/(1+Q)². Give the μ↔μ⁻¹ normalization and the proof that
positivity and the infinite SU(d) tensor rules exclude the other
unit-circle/finite-root regimes. Construct the native tower action
θ:H_n(μ)→End(X^n) by g_i↦Q−(1+Q)a_i, or equivalently
T_i↦μ⁻¹(Q−(1+Q)a_i). Prove dagger compatibility, all generator
relations and tensor/tower naturality.

*Needs:* §§0.1–0.2; TypeAHeckeAlgebras §§1.1, 3.6–3.7;
CategoricalOperatorAlgebras §CA2a; Mathlib scalar actions on endomorphisms.

Sources: [J] §5, projection relation, parameter extraction and root-of-unity
exclusion. The positive trace classification is consumed with its separate
real and unit-circle hypotheses, not as a classification of all complex q.

### 1.2 Standard traces, kernels and full endomorphism algebras

Use the standard conjugate solutions to construct normalized traces on
End(X^n). Show their pullbacks along θ are compatible positive Markov
traces and compute tr(g₁)=Q^d/[d]_Q. In the native T convention this
is tr(T₁)=μ^d/(μ^(d−1)+μ^(d−3)+⋯+μ^(1−d)). Compare with the
native Jimbo weighted trace after letter reversal. The ordinary normalized
matrix trace is not substituted for this categorical trace at μ≠1.

Prove ker θ={h:tr(h†h)=0}, identify it with the kernel in 0.2's
quantum model, and prove θ is surjective onto End(X^n) for every n.
Use the supplied Hecke matrix-block decomposition, branching and finite
trace radicals; matching kernels alone does not prove surjectivity.
Construct the resulting compatible *-algebra isomorphisms between the
endomorphism algebras. For n>d identify the kernel as the ideal generated
by B_(d+1), with the normalization/generator comparison stated.
Treat Q=1 by the group-algebra and classical Schur–Weyl case; positive
quantum factorials do not vanish there.

*Needs:* §§0.1–0.2 and 1.1; TypeAHeckeAlgebras §§1.1–1.3, 2.1–2.2,
2.4, 3.1, 3.6; CategoricalOperatorAlgebras §CA2a.

Sources: [J] §5, categorical Markov trace and the Kazhdan–Wenzl
endomorphism/kernel theorem as restated there; [J]'s following kernel remark.

## Layer 2: determinant phase and reconstruction

### 2.1 Exterior powers, determinant phase and cyclic twists

For 1≤r≤d identify θ(F_r) with the projection onto the exterior-power
simple inside X^r, and for r=d with νν† for a determinant isometry
ν:1→X^d. Use intersections of projection ranges or the Hecke minimal
idempotent/trace comparison of 1.2; do not assume adjacent exterior
projections commute or that their product is their intersection projector.
The inclusion is X_(1^r)⊂X^r, reversing the printed inclusion in [J] §7.

Define τ_J by the typed composite
(ν†⊗id_X) θ(g_d⋯g₁) (id_X⊗ν)=τ_J id_X.
Prove independence of the determinant isometry, the full determinant
transport equation, and τ_J=ωμ^(d+1) with ω^d=1. Construct cyclic
associator twists using φ_ζ(a,b,c)=ζ^(carry_d(a,b)c), with
carry_d(a,b)=⌊(a+b)/d⌋−⌊a/d⌋−⌊b/d⌋, and prove representative
independence, pentagon and unit laws. Extend the twist from tensor powers
to finite sums and subobjects using the degree grading. Compute
τ_J(C^ζ)=ζ⁻¹τ_J(C). This formula fixes which phase enters reconstruction.
Compare the conventions in [NY]'s introduction and [PR]'s explicit
Hecke operator: h_i²=(1−Q)h_i+Q and h_i=μT_i⁻¹, whereas
the native g_i=μT_i satisfies g_i²=(Q−1)g_i+Q. Construct
the source determinant contractions and compare their word order,
coherence and cyclic phase with τ_J. In the untwisted model their
scalar is μ^(d−1), whereas τ_J=μ^(d+1). Prove the full
twisted comparison on actual maps; a factor Q alone is not a
replacement for the inverse-generator and cyclic-phase adapters.

*Needs:* §§0.1–0.2 and 1.1–1.2; TypeAHeckeAlgebras §§1.1–1.3, 2.2;
CategoricalOperatorAlgebras §§CA1a, CA2a;
Mathlib native group cochains and coboundaries;
Mathlib natural isomorphisms and monoidal coherence.

Sources: [J] §§2, 6–7, cyclic twist, determinant and phase formulas;
[NY] §4.2 and Appendix A. The missing deformation factor in the original
KW phase formula is not carried into this convention.

### 2.2 Full Hom reconstruction and marked classification

Construct the full Hom-space equivalence, not just endomorphism-ring
isomorphisms. For m≡n mod d pad maps X^m→X^n with ν and ν† to a
common End(X^p). Identify their images as the corners cut out by the two
determinant projections, and prove independence of p, compatibility with
composition, dagger, tensor and further padding. For other degrees both
Hom spaces are zero by 0.1. Extend to finite orthogonal sums and
projection splittings through their universal properties.

Use 2.1's phase to untwist C by ω, reconstruct the untwisted quantum
model, then obtain the unitary monoidal equivalence
C≃Rep(SU_μ(d))^(ω⁻¹). Retain the actual tensorator, fundamental-object
comparison, determinant isometry comparison and natural dagger data.
Prove classification of marked categories by (μ,ω), and compare changes
of simple representatives and of determinant phase. Compare the alternative
fundamental generator with its conjugate, including the Dynkin involution
and its induced action on cyclic H³; do not infer parameter independence
merely from an abstract fusion-ring isomorphism.

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1;
CategoricalOperatorAlgebras §§CA1a, CA2a;
Mathlib fully faithful functors, equivalences, Karoubi, finite biproducts,
`Functor.Monoidal` and `NatTrans.IsMonoidal`.

Sources: [J] §6, full corner/padding construction and characterization,
§7 classification and conjugate-generator comparison; [NY] §4.2.

## Layer 3: braiding and recognition

### 3.1 Braiding existence and the unitary distinction

When ω=±1 choose δ with δ^d=(ωμ^(d+1))⁻¹ and construct block
crossings c_(X^m,X^n)=δ^(mn)θ(g_(σ_(m,n))). Prove hexagons and
naturality for all Hom spaces, including determinant insertion/removal,
and extend to sums and subobjects. Prove a braiding exists only if
ω²=1, using the invariant R-matrix comparison and the cyclic twist
class in [NY] Remark 4.4. The ω=−1 case requires even d.

This is existence of an ordinary braiding. At μ<1 the fundamental
crossing has two eigenvalues of different absolute values, so it is not
unitary; a scalar cannot make both unitary. At μ=1 prove the constructed
crossing is unitary and identify its unitary extensions. Do not assert
that all braidings have been classified by this construction.

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1–2.2;
GenericQuantumGroupTensorCategories §1.1 for the supplied generic braiding;
Mathlib `BraidedCategory` and naturality/hexagon APIs;
Mathlib native group cochains for the cyclic cocycle-class comparison.

Sources: [J] §6 braiding proposition, §7 classification;
[NY] Remark 4.4, including the necessity argument. Its R-matrix is
invertible, not assumed unitary.

### 3.2 Recognition from explicit projection and determinant relations

In a C*-tensor category take X, a∈End(X²), ν:1→X^d,
μ∈(0,1] and ω^d=1. Require all six relations:
a=a†=a²; the three-strand relation of 1.1 with γ=Q/(1+Q)²;
ν†ν=1; νν†=θ(F_d);
(ν†⊗id)(id⊗ν)=ω(−μ)^(−(d−1))[d]_(1/Q)⁻¹ id;
θ(g_d⋯g₁)(id⊗ν)=ωμ^(d+1)(ν⊗id).
Construct θ from the first two relations; the last three are typed using
that action and native tensor coherence.

Form the C*-tensor subcategory with morphisms generated by a, ν, their
daggers and identities under linear combinations, composition and tensor,
then close under finite orthogonal sums and projection splittings. It is
not the full ambient subcategory on those objects. Prove this generated
category is SU(d)-type by proving the trace/kernel equality, surjectivity,
Hom degree restriction and actual conjugate equations. Construct the
faithful unitary monoidal functor from
Rep(SU_μ(d))^(ω⁻¹) to the ambient category, taking the defining object
to X, g to Q−(1+Q)a and S to √([d]_(1/Q)!)ν. Prove uniqueness
up to the unitary monoidal natural comparison fixing these data.
The functor is fully faithful into the generated category, and faithful
into the ambient category; ambient fullness is not a conclusion.
Neither unitarity nor these Hom comparisons follows just from the fusion
rules. This uses the twist and norm conventions of 0.2
and 2.1; the displayed source theorem's ^ω and √([d]_Q!)ν are
inconsistent with those conventions and are corrected here.

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1–2.2;
CategoricalOperatorAlgebras §§CA1a, CA2a;
TypeAHeckeAlgebras §§1.1, 2.1–2.2;
Mathlib native monoidal functors, subcategories and projection splittings.

Sources: [J] §7 embedding theorem and its three reduction lemmas. Norm
and phase corrections are forced by preserving S†S and τ_J, respectively.

## Layer 4: realization by compact quantum groups

### 4.1 Twisted unitary fiber functors and compact realizations

For each μ∈(0,1], ζ^d=1 construct a unitary fiber functor on the
specified cyclic twist, using the lift of its central 3-cocycle to a
2-cochain on the weight lattice. Construct the coherent tensorator,
preservation of determinant maps and dagger, and the Hopf *-algebra and
compact completion through QuantumGroups' Tannaka construction.
Construct the central-extension realization SU_μ^t(d), where
t=(t₁,…,t_(d−1)) are central d-th roots with
ζ=∏_i t_i^(−i), and prove the representation-category comparison
with its forgetful functor. The lift is not an ordinary 2-cocycle before
its coboundary is taken; discarding that coboundary changes the associator.

Prove every ζ is attained, and compare the choices of lift and central
tuple through their explicit gauge equivalences. This is existence of
realizations, not classification of all compact quantum groups or all
fiber functors with these fusion rules. State the full matrix coefficient
presentation, including the modified determinant relation and star,
using [NY] Proposition 4.3 and its native generator maps.

*Needs:* §§0.1–0.2 and 2.1–2.2; QuantumGroups §§4.1–4.2, 6.1–6.3;
Mathlib native group cochains for the weight lattice;
Mathlib Hopf star-algebra, finite group actions and tensor-functor APIs.

Sources: [NY] §§1.2, 2.1–2.3, Proposition 4.1 and Proposition 4.3.
Analytic crossed-product/K-theory and primitive-spectrum consequences are
outside this charter.

## Worked controls

- At d=2, μ=1/2, the unequal-letter g-block is
  [[−3/4,1/2],[1/2,0]], with eigenvalues 1/4 and −1; the exterior
  projection is [[4/5,−2/5],[−2/5,1/5]]. It squares to itself.
  The letter-reversed native Jimbo block times μ equals this g-block.
- In this model S=e₂⊗e₁−2e₁⊗e₂, so S†S=5, while [2]_Q!=5/4.
  A dagger functor taking S to √(5/4)ν cannot preserve its squared norm.
  The determinant transport scalar is μ³=1/8, not a root of unity.
- At Q=1 on the six permutations of three distinct letters, adjacent
  exterior projections (1−s₁)/2 and (1−s₂)/2 do not commute; their
  product is not idempotent. Their common range is the exterior cube.
- For d=3 and a primitive third root ω, ω≠ω⁻¹. The two determinant
  phases distinguish the associator twist from its inverse. Such a
  category exists by 4.1 and has no braiding by 3.1.
- At μ=1 the tensor generator has Hilbert dimension d; at μ<1 its
  intrinsic dimension is μ^(d−1)+μ^(d−3)+⋯+μ^(1−d)>d. A faithful
  unitary fiber functor does not identify these dimensions.
- At μ=1 in finite-dimensional Hilbert spaces, X=ℂ^d with the usual
  exterior projection and determinant satisfies the recognition relations.
  Its ambient End(X) is M_d(ℂ), whereas its generated category has
  End(X)=ℂ. Taking a full ambient subcategory would destroy the conclusion.

## Scope and ownership

This charter covers the infinite SU(d) fusion-semiring C*-classification,
its specified ordinary braiding existence, recognition and existence of
compact realizations. The general nonunitary complex Kazhdan–Wenzl
classification remains a different mathematical scope. Finite Verlinde
fusion rules belong to TypeAFusionReconstruction; positive Hecke trace
classification belongs to TypeAHeckeAlgebras. Do not substitute either
finite fusion or a C* specialization for the general nonunitary question.

[Suggested.lean](Suggested.lean) gives the native Hecke parameter and
projection signatures. Analytic categories, standard traces and quantum
modules are supplied on their native carriers; determinant padding,
cyclic twist, unitary reconstruction and fiber-functor comparisons are
explicit construction targets above, not unspecified Prop inputs.
The specification and admitted signatures are not completed Lean proofs.

## Exact supplier contracts

### From CategoricalOperatorAlgebras

CA1a supplies the native dagger C*-category, Hom norms, automatic
isometry, finite orthogonal sums and projection/Karoubi completion;
CA2a supplies standard conjugates, traces, unitary dual functors and
unitary monoidal functors. The present infinite simple-class scope
does not use finite fusion uniqueness results to assert a unique unitary
dual functor; use the balanced standard solutions for the chosen traces.

### From TypeAHeckeAlgebras

Sections 1.1–1.3 supply the native μ-normalized algebra, its generator
laws, bases, split blocks and branching; 2.1–2.2 supply Ocneanu traces
and radicals; 2.4 supplies the native finite-color Jimbo trace;
3.1 and 3.6–3.7 supply the two star regimes and positivity criteria.
The exterior projection acts through g=μT and the explicit letter
reversal. The categorical trace/kernel and full Hom comparisons are
targets here. Native generator and braid word order are preserved.

### From GenericQuantumGroupTensorCategories and QuantumGroups

GenericQuantumGroupTensorCategories §§0.1–0.2 supplies type-A generic
type-1 algebra/module carriers and highest weights. The μ=1 classical
model is constructed in 0.1–0.2 separately. QuantumGroups §§2.1–2.2,
3.1–3.3 and 4.1–4.2 supplies unitary corepresentations, Hopf star core,
compact-type positivity and completion; §§6.1–6.3 supplies the Tannaka
construction with the actual fiber functor. The rank d−1 compact-real-form
and determinant model comparisons are targets in 0.2, not inferred from
its rank-one SU_μ(2) example.

### From cohomology and classical representation theory

Mathlib supplies native group cochains and coboundaries for the
central cyclic/lattice twists. Classical Schur–Weyl supplies fundamental
tensor decompositions, Young combinatorics and the μ=1 commutant;
0.1 constructs its precise SU(d) semiring/partition comparison. Use native
group/representation, based-ring and monoidal APIs throughout.

## References

- [J] B. Jordans, *A classification of SU(d)-type C*-tensor categories*,
  arXiv:1404.4204, source TeX: §§2–7; the abstract page identifies the
  latest version as v2. Main source; its exact displayed
  formulas and source labels are retained in the source receipt. The
  semiring sum, norm, exterior inclusion, projection-proof shortcut and
  embedding phase/norm corrections are identified above.
- [NY] S. Neshveyev and M. Yamashita, *Twisting the q-deformations of
  compact semisimple Lie groups*, arXiv:1305.6949v2,
  [HTML](https://arxiv.org/html/1305.6949v2), §§1–2, §4.2,
  Propositions 4.1/4.3 and Remark 4.4. The v1 HTML does not contain
  Remark 4.4; use v2 for the braiding necessity argument.
- [KW] D. Kazhdan and H. Wenzl, *Reconstructing monoidal categories*,
  in *I. M. Gelfand Seminar*, Advances in Soviet Mathematics 16,
  Part 2 (1993), 111–136. Consumed through [J]'s restated Hecke/kernel
  and reconstruction results; the original volume was not independently
  inspected for this charter.
- [PR] C. Pinzari and J. E. Roberts, *A rigidity result for extensions
  of braided tensor C*-categories derived from compact matrix quantum
  groups*, arXiv:1007.4480v2, §3's opposite quadratic convention and
  its final section's determinant normalization and printed Lemma 8.1.
- [FH] W. Fulton and J. Harris, *Representation Theory*, §15;
  classical source consumed through the supplied representation interfaces.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik,
  *Tensor Categories*, AMS 2015, §8.27.5, the categorification application.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
