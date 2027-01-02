# Roadmap: the Turaev–Viro and ribbon-centre TQFT comparison

**Summary.** Construct the comparison between the state-sum TQFT of a
spherical fusion category C and the surgery TQFT of its ribbon centre
Z(C). The target is a natural monoidal isomorphism on actual oriented
3-bordisms, also allowing centre-colored ribbon graphs disjoint from
the boundary. Closed-manifold equality is a consequence, rather than
a substitute for the surface and bordism comparisons.

TuraevViroStateSum supplies the geometric bordism category, skeleton
contractions and cylinder-image state spaces. ReshetikhinTuraevSurgeryInvariants
supplies framed surgery, Kirby moves and normalized closed-link invariants.
PivotalSpherical and BraidedFusionAndModularData supply the native ribbon
centre and modular identities. ModularFunctorsAndAnomalyReconstruction supplies the surgery functor and
its anomaly-free descent. Layer 0 assembles the finite coend and specializes
that functor to the centre; Layer 1 constructs decorated state sums
and the genus projector comparison; Layer 2 proves the torus and surgery
formulas; Layer 3 proves the functor isomorphism and consequences.

## Conventions

- Work over an algebraically closed field k of characteristic zero,
  with a k-linear split spherical fusion category C, finite-dimensional
  Hom spaces and a scalar simple tensor unit. Write I for simple
  representatives of C and J for those of Z(C), d_i for spherical
  trace dimensions and D = Σ(i∈I) d_i². Retain D ≠ 0 explicitly.
  The positive-characteristic/ring versions in [TV] are outside this
  charter's supplier scope.
- Use Z(C)'s inherited pivotal and ribbon structures. The centre has
  global dimension D² and Gauss sums Δ₊ = Δ₋ = D. The distinguished
  surgery rank is D, not an arbitrary square root of D². No positive
  real square root or pseudo-unitary structure on C is required.
- Use actual compact oriented PL 3-manifolds, collared boundary
  parametrizations and the supplier's smooth comparison. Surface
  orientation uses the outward-normal-first convention. Colored ribbon
  graphs include coupons labeled by centre morphisms, and are disjoint
  from boundary surfaces. Punctured surfaces and boundary coupons
  are not included.
- F_Z is ordinary ribbon evaluation in Z(C). τ_Z denotes the
  weight-zero surgery normalization with rank D. Thus τ_Z(S³) = D⁻¹;
  the WRT normalization with WRT(S³) = 1 is not used for equality
  with TV_C. Write ℋ for the coend object in Z(C), and Uℋ for its
  underlying object in C, keeping them distinct.
- A projector means p² = p. It need not satisfy p² = id. Surface
  state spaces are the images of the cylinder projectors, not the
  unprojected multiplicity sums. A genus calculation alone is not
  the construction of a natural transformation.

## Layer 0: the algebra and surgery functor

### 0.1 The finite centre coend and its scalar normalization

Reuse the native centre, its inherited pivotal/ribbon structures and
the supplier's induction/forgetful comparisons. Assemble centre fusion
and modularity over the stated field, including the actual S-matrix
criterion; prove Δ₊ = Δ₋ = D for its inherited twist. This centre
Gauss value is an additional comparison, not the statement that every
modular category has trivial anomaly.

Construct the coend ℋ = ∫^A A* ⊗ A in Z(C), with its dinatural
maps and universal property. The split-simple model is
ℋ ≅ ⊕(a∈J) a* ⊗ a. Construct also [TV] (23)'s model

Uℋ ≅ ⊕(i,j∈I) i* ⊗ j* ⊗ i ⊗ j,

including its half-braiding and the isomorphism in the centre. An
underlying-object decomposition alone does not specify ℋ. Build the
finite centralizer/monad comparisons needed by [TV] §§14.2–14.6,
using native monads and coends and explicitly typed pivotal formulas;
no general Hopf-monad theory is required beyond those comparisons.
Prove independence of simple representatives and partitions.

For centre objects A,B, construct the D⁻¹-weighted averaging map on
Hom_C(UA,UB), prove it is idempotent and its image is precisely
Hom_Z(A,B). Derive it from the actual half-braidings and induction
adjunctions; the scalar identity in PivotalSpherical 11.2 alone is not
an unnamed projector formula.

Source: [TV] Lemma 10.2, Theorem 10.3, §§14.1–14.6, (20)–(23).

*Needs:* PivotalSpherical §§2.1, 3.1–3.4, 11.1–11.5;
BraidedFusionAndModularData §§2.3, 3.3;
Mathlib coends, finite biproducts and monads; Tau Ceti's native
centre, pivotal, spherical, ribbon and scalar-simple interfaces.

**Checks.** C = Vec_k gives ℋ = 𝟙 and D = 1. For C = Rep_k(S₃),
D = 6, while dim Z(C) = 36. Averaging a nontrivial permutation
representation gives a proper idempotent, not an involution. No
full-rank identity map is substituted for the centre Hom projector.
For C = Vec_k(S₃), the unit-degree part of Uℋ is indexed by the
18 commuting pairs; simultaneous conjugation has 8 orbits. Prove
that the centre projector has rank 8, matching the 8 simple classes
of Z(C), rather than keeping all 18 unprojected torus coordinates.

### 0.2 Anomaly-free centre surgery on geometric graph bordisms

Use the ordinary ribbon-graph bordism category and surgery functor of
ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4. Those sections own
relative surgery with coupons, presentation independence, identity,
composition, duality, symmetric monoidal laws and descent when κ = 1.
Specialize their modular category to Z(C) and their chosen rank to D.
Prove that §0.1's Gauss values give κ = Δ₊/D = D/Δ₋ = 1, and apply their
descent. This constructs the specified τ_Z without a second surgery functor.

Identify that supplier's unpunctured ordinary graph category with 𝒢_Z:
a morphism Σ₀ → Σ₁ is a collared oriented 3-bordism with an interior framed
Z(C)-colored ribbon graph and typed coupons, modulo boundary-parametrization-
preserving oriented homeomorphism and colored ribbon isotopy. Construct the
PL/smooth adapter using the geometric supplier; prove compatibility with
collars, gluing, identity cylinders, disjoint union and the inclusion of the
undecorated category from TuraevViroStateSum §2.1. Restrict to graphs disjoint
from the boundary, rather than introducing marked boundary points.

Identify the specialized supplier's genus-g handle module with

    τ_Z(Σ_g) ≅ Hom_Z(𝟙, ℋ^⊗g)
             ≅ ⊕(a₁,…,a_g∈J) Hom_Z(𝟙,a₁*⊗a₁⊗⋯⊗a_g*⊗a_g).

Give the typed duality/braiding adapter from its handle factors a⊗a* to
the a*⊗a factors of §0.1's coend. Include g = 0 and disconnected surfaces.
Retain the rank D in every closed value, so τ_Z(S³) = D⁻¹. Compare the
closed graph value with ReshetikhinTuraevSurgeryInvariants §2.1's
weight-zero normalization.

Prove nondegeneracy for this restriction: graph-decorated fillings ∅ → Σ
span τ_Z(Σ). Realize each handle-module summand by a standard handlebody
with a coupon labeled by its actual Hom vector; the graph stays in the
interior when boundary labels are empty. The handlebody formula sends that
filling to the chosen vector. Transport along the genus identification and
use tensor products for disconnected surfaces. Merely knowing a closed
invariant or a dimension does not establish this spanning statement.

Source: [Tu] IV.1.4, pp. 155–156, for handle modules; IV.1.8–1.9,
pp. 159–161, and IV.2.1.3, p. 162, for maps and filling generation;
IV.6.6, p. 202, and IV.9.2.1, p. 215, for extended and weighted TQFTs.
The anomaly-free specialization uses the supplier's κ convention, not
[Tu] IV.8's tensor product with a mirror, which is a different construction.
[TV] §11.1, §13.6 and the genus formula before Lemma 15.1 identify the
centre application.

*Needs:* §0.1; TuraevViroStateSum §2.1;
ModularFunctorsAndAnomalyReconstruction §§2.2–2.3, 3.1–3.4;
ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1;
DiagrammaticCoherence §§7.1, 8.1–8.2;
GeometricTopology §§1.1, 1.3, 5.2, 11.2–11.3;
Mathlib symmetric monoidal functors, linear maps and finite direct sums.

## Layer 1: decorated state sums and all genera

### 1.1 Centre-colored links, coupons and the graph state-sum functor

Extend the supplier's skeleton tensor contraction to diagrams of
framed centre-colored links. The over-passing strand carries its
half-braiding against the underlying under-strand color; ordinary C
is not assumed braided. A diagram edge with adjacent region colors
i,j and signed underlying link color A^ε has cyclic space
Hom_C(𝟙,i* ⊗ A^ε ⊗ j), with the corresponding dual space on its
opposite. Crossings and edge-intersection vertices are typed local
half-braiding/pivotal tensors.

Before descending a state sum to a pair (M,L), prove the following
presentation and completeness statements for every fixed realized
s-skeleton P of M. Every interior framed oriented link, and every interior
framed ribbon graph with typed coupons, has an enriched diagram on P,
avoiding the skeleton vertices, transverse to its edges and with only
transverse double crossings in its regions. Record the normal line bundle
and the corresponding integral or half-integral pre-twist on each component.
For coupon graphs retain coupon order, signed boundary words and the bands'
framing data, not only the underlying immersed graph.

Prove that two enriched link diagrams present isotopic framed oriented
links precisely when a finite sequence of Ω₁,…,Ω₈ and their inverses,
with oriented strands, and ambient isotopies in P relates them. Define
all variants of Ω₆ and Ω₇ and their orientation conditions, as well as
their inverses. Use [TV] §12.2, Figure 9's direction: Ω₁ decreases
pre-twist by 1, Ω₄ increases it by ½, and the other six leave it unchanged.
[Tu] IX.3.1, pp. 405–408, uses a depicted Ω₄ decreasing it by ½;
construct the local inverse/orientation adapter before transferring its
completeness statement. Invariance under one directed local template is
not yet invariance under framed isotopy.

For coupon graphs use [Tu] IX.8.2, pp. 432–433, and [T93] §7c–7d,
pp. 153–156: every framed graph has an enriched diagram, and the
corresponding graph moves give completeness for isotopy. Construct the
adapter from a framed vertex disk to a typed coupon, preserving its cyclic
order and signed words. Realize all induced graph moves by strand moves
away from coupons, coupon passage over/under a strand and across a
skeleton edge, planar coupon isotopy and the required duality/rotation
adapters. Prove preservation of labels under those adapters rather than
identifying an uncolored fat-graph isotopy with a typed coupon isotopy. Develop this here from DiagrammaticCoherence §7.1's framed planar
coupon calculus and general position on P: move a finite family of small
coupon balls onto regions, then put the connecting bands in normal position.
For an isotopy, keep those balls disjoint and perturb the one-parameter
projection to isolated events; away from coupon balls classify the events
by Ω₁–Ω₈, and at a ball classify them by the stated coupon passages and
planar coupon moves. Prove the event classification and framing transport,
including endpoints fixed on coupon boundaries. Finally transport across
relative skeleton moves using the undecorated supplier's skeleton calculus
and the decorated local contractions specified here. Skeleton completeness
without a graph does not supply diagram completeness on a fixed skeleton.

Source: [Tu] IX.3.1, pp. 405–408, for links and IX.8.2, pp. 432–433,
for framed graphs; [T93] §7c–7d, pp. 153–156, for presentation and
the elementary-isotopy proof route. DiagrammaticCoherence §7.1 supplies the planar coupon calculus, while
[TV] §13.6 supplies the decorated state-sum coupon tensors. The general-
position and coupon-event comparison above are construction targets of
this section; the uncolored framed-graph theorem alone does not
identify a coupon's signed tensor words or transport its morphism label.

For simple link colors a, retain twist roots ν_a² = θ_a,
half-integral pre-twists n_a and the signed skeleton-edge corrections
ε_x ∈ {−1,0,1}. Define the source normalization

TV_C(M,L) = D^(−b(P)) (∏(a) ν_a^(2n_a))
  Σ(c) (∏(r) d(c(r))^Euler(r)) Contr_d(c),

where Contr_d includes ν_a^ε_x at the appropriate vertices. Prove
2n_a + Σ(x on a) ε_x is even, so changing ν_a to −ν_a has no
effect. Prove invariance under the enriched-diagram local moves,
relative skeleton moves and orientation/partition choices. Replace
picture-only move descriptions by actual typed local templates;
include framing changes and half-braiding naturality.

Construct the extension to trivial components using θ_a^f d_a,
then to arbitrary colors by split-simple linearity. Extend further
to coupons, with their actual centre morphisms and sliding/naturality
relations. Construct the resulting graph TQFT TV_C on §0.2's 𝒢_Z,
using the supplier's relative contraction and cylinder-image interfaces.
Prove compatibility with the original undecorated TQFT.

Prove TV_C(M,L) = TV_C(M) F_Z(L′) when L lies in a ball and L′
is its orientation-preserving image in S³. In particular,
TV_C(S³,L) = D⁻¹ F_Z(L). Do not multiply independent values for
links that are not contained in a separating ball.

Source: [TV] §§12.1–12.6, Lemmas 12.1–12.2, Theorem 12.3,
Lemma 12.4, (16)–(17), §§13.4 and 13.6.

*Needs:* §§0.1–0.2; TuraevViroStateSum §§0.1–0.2, 1.1–1.2,
2.1–2.3; DiagrammaticCoherence §§7.1, 8.1–8.2;
PivotalSpherical §§2.1, 3.1–3.4; Mathlib finite sums and contractions.

**Check.** A zero-framed trivial simple-colored component contributes
d_a; framing f contributes θ_a^f d_a. Ignoring the pre-twist and
edge-root corrections generally changes the link invariant.

### 1.2 The weighted genus projector comparison

For a connected closed surface Σ_g, use a realized one-vertex,
4g-valent skeleton whose complement is a disk, with its full signed
cyclic order. Define the color-block spaces

V_𝐢,𝐣 = Hom_C(𝟙,i₁*⊗j₁*⊗i₁⊗j₁⊗⋯⊗i_g*⊗j_g*⊗i_g⊗j_g).

Construct the cone isomorphism t from the unprojected multiplicity
sum to ⊕(𝐢,𝐣) V_𝐢,𝐣 = Hom_C(𝟙,(Uℋ)^⊗g).
Define κ on block (𝐢,𝐣) by the scalar ∏(r) d(jᵣ), prove it is
invertible and compute the cylinder p on that same skeleton. With
π the centre-Hom projector of §0.1, prove the actual intertwining

(κt) p (κt)⁻¹ = π.

Use this identity to construct the linear equivalence of projector
images and hence TV_C(Σ_g) ≅ Hom_Z(𝟙,ℋ^⊗g), including the
genus-zero sphere case. Prove the dimension equality with τ_Z(Σ_g).
Do not omit κ or infer the range comparison solely from dimensions.
The image transport uses the displayed map κt, not an arbitrary
linear equivalence between equidimensional spaces.

Source: [TV] Lemma 15.1 and (23)–(25). The word “involutive” in
the proof is read as the required projector identity π² = π;
Lemma 10.2 identifies its image and does not assert π² = id.

*Needs:* §0.1; TuraevViroStateSum §§0.1, 2.1–2.3;
PivotalSpherical §§3.1–3.4; Mathlib finite biproducts, linear
equivalences, ranges and finite-dimensionality.

## Layer 2: the canonical torus vector and surgery equality

### 2.1 Torus filling vectors, Hopf pairing and the Kirby coefficients

Fix product orientations of T² = S¹×S¹ and U = D²×S¹.
The a-colored zero-framed core of U gives a vector y_a in
A = TV_C(T²). Pair it against the Hopf-link exterior with its
other component colored b and prove the resulting scalar is
D⁻¹ S(b,a). Use the actual modular S matrix and §1.2's torus
dimension equality to prove that (yₐ)(a∈J) is a basis.

Let w be the vector of V = −(S¹×D²), with the meridian/longitude
parametrization of [TV] §13.2. Prove

w = D⁻¹ Σ(a∈J) d_a y_a.

Derive its coefficients from the twisted Hopf-link surgery equations,
including the twist scalars, rather than declaring the Kirby color
to be the solid-torus vector. Prove the actual orientation and framing
comparisons between U, V and their boundary torus.

Source: [TV] §§13.1–13.4, Lemma 13.3.

*Needs:* §§0.1–0.2, 1.1–1.2;
BraidedFusionAndModularData §§2.1, 3.3;
ReshetikhinTuraevSurgeryInvariants §§0.2, 1.1;
Mathlib bases, finite-dimensional linear maps and matrix invertibility.

### 2.2 Closed graph values and the weight-zero surgery identity

For a framed surgery link L with N components and an interior
centre-colored graph K in its exterior E_L, construct the actual
gluing of N solid tori to E_L with the specified meridian/longitude
maps. Prove the filling-vector surgery formula for any graph TQFT
with a chosen torus basis; it is functoriality applied to w^⊗N.

Apply it to §2.1's basis and §1.1's S³ evaluation to prove

TV_C(M,K) = D^(−N−1) Σ(a₁,…,a_N∈J)
  (∏(r) d(aᵣ)) F_Z(K ∪ L(a₁,…,a_N)) = τ_Z(M,K).

Prove the coupon version and compatibility with isotopy, dual colors
and empty K. Relate this exact formula to the supplier's anomaly-free
weight-zero normalization using Δ₊ = Δ₋ = D. In particular,
TV_C(M) = τ_Z(M) for every closed oriented M.

Calibrate S³ to D⁻¹, S¹×S² to 1, and connected sum to
TV_C(M#N) = D TV_C(M) TV_C(N). Retain the geometric relative
surgery theorem: moving K into the exterior and keeping it through
Kirby moves is part of the proof.

Source: [TV] Lemmas 13.1–13.2, §13.5, (18), Theorem 11.1,
and the coupon extension in §13.6.

*Needs:* §§0.1–0.2, 1.1, 2.1;
ReshetikhinTuraevSurgeryInvariants §§0.2, 1.2, 2.1;
TuraevViroStateSum §§2.1–2.3; geometric boundary gluing and finite sums.

**Check.** For C = Rep_k(S₃), both S³ values are 1/6, not 1
or 1/36. Choosing the other square root −D changes the surgery
S³ value; it is not the rank in this comparison.

## Layer 3: the natural monoidal comparison

### 3.1 Filling relations, functor isomorphism and controlled consequences

Prove the graph-TQFT comparison criterion used in [TV] §13.6:
equal closed decorated values and equal finite dimensions on each
closed surface, together with nondegenerate filling generation for
one functor, imply a natural monoidal isomorphism. Construct the
map using actual filling vectors, prove independence of their linear
relations via pairings with oppositely oriented fillings, and use
dimension equality for bijectivity. Prove naturality for all graph
bordisms, compatibility with the tensor unit, disjoint union and
orientation duality. Include disconnected surfaces.

Make the linear-relations step explicit. For each functor form the span
α(Σ) of filling vectors and its quotient β(Σ) by the radical of the
pairing with α(−Σ). Equality of closed graph values gives the canonical
isomorphism between the two β spaces, by [Tu] III.3.5. Nondegeneracy of
one functor identifies its β with its whole state space. The assumed equal
finite dimensions then forces the other span and radical quotient to be
the whole state space as well. Only after this step define the comparison
on literal filling vectors and prove naturality by gluing fillings to
bordisms, as in [Tu] III.3.6. Thus no unproved nondegeneracy of TV_C is
smuggled into independence of filling relations. Keep the field and
finite-dimensional hypotheses explicit; [Tu] III.3.7's characteristic-zero
criterion is compatible with Conventions, not an arbitrary-ring theorem.

Apply §§0.2, 1.2 and 2.2 to construct TV_C ≅ τ_Z on 𝒢_Z.
Restrict to the original oriented bordism category and recover
[TV] Theorem 11.2. For mapping cylinders prove that the components
intertwine the actual mapping-class representations. This is not a
claim that these representations have finite image.

For two such categories with a ribbon equivalence of their inherited
centres that preserves the distinguished rank, transport the surgery
functor and deduce an isomorphism of state-sum TQFTs. When a centre
equivalence is supplied only as a braided equivalence, its ribbon/rank
compatibility is a separate premise to prove. Do not infer it from
the word “Morita”.

For modular C, compare the inherited ribbon centre with C ⊠ C^rev
and prove TV_C(M) = τ_C(M) τ_C(−M) with compatible ranks and
orientations: choose r² = D and use the same rank r for C and its
mirror, so their product rank is D. Over ℂ with unitary structure,
choose the positive rank and prove the corresponding conjugation
compatibility to obtain |τ_C(M)|². No such
absolute-square formula is asserted for an arbitrary spherical C.

Prove multiplicativity of the weight-zero surgery invariant under the
Deligne product, including the product rank and anomaly factors, in this
section before deriving the modular formula. The closed-surgery supplier
provides the normalization and mirror formula, not this multiplicativity.

Source: [Tu] III.3.1–3.7, pp. 132–135, particularly Lemma 3.5 and
Theorem 3.7; [TV] §13.6, Theorem 11.2, the Introduction's modular
specialization and §11.2. The explicit ribbon/rank compatibility
above is retained instead of using a convention-free centre equivalence.

*Needs:* §§0.2, 1.1–1.2, 2.1–2.2;
ReshetikhinTuraevSurgeryInvariants §§1.2, 2.1;
TensorMoritaAndCentres §§3.1–3.2;
BraidedFusionAndModularData §§0.2, 1.2;
PivotalSpherical §6.4; Mathlib natural isomorphisms, monoidal functors,
linear duality, finite-dimensionality and complex conjugation.

## Scope and ownership

This roadmap owns the finite centre-coend comparison, the anomaly-free
specialization of the supplied surgery functor, decorated state sums, weighted
genus intertwining, the torus filling-vector calculation and the resulting
TQFT isomorphism. Generic centre fusion/ribbon and modular identities
retain their supplier owners; their use does not identify categorical
dimensions with FP dimensions. ModularFunctorsAndAnomalyReconstruction
owns the surgery functor and its
anomaly-free descent; this roadmap owns only its centre specialization,
genus identification and filling-generation comparison. Generic geometric
bordisms, ungraded state sums and closed surgery invariants retain theirs.

It supplies the centre comparison in EGNO §8.27.9. The general modular
RT theory with nontrivial anomaly, modular functors on punctured
surfaces, fully extended theories, higher-codimension defects, surgery
HQFTs and the graded-centre HQFT comparison are outside this charter.
The positive-characteristic extension of [TV]'s main theorem and the
commutative-ring version of Lemma 15.1 are also not supplied here.

## Exact supplier contracts

### From TuraevViroStateSum

§§0.1–0.2, 1.1–1.2 supplies realized skeletons, cyclic tensors and
ungraded invariant descent; §§2.1–2.3 supplies actual oriented bordisms,
normalized relative contractions, cylinder-image state spaces and the
ordinary TQFT. Decorated diagrams, their isotopy comparison and the centre
comparison are constructed here.

### From ReshetikhinTuraevSurgeryInvariants

§§0.1–0.2, 1.1–1.2, 2.1 supplies ribbon evaluation with weighted colors,
integral framed surgery/relative Kirby moves and the WRT/weight-zero
normalization dictionary. It supplies no surface state spaces or bordism
functor. §§1.2, 2.1 provides the mirror statement and τ_C normalization
used by §3.1; Deligne-product multiplicativity is proved here.

### From ModularFunctorsAndAnomalyReconstruction

§§2.2–2.3, 3.1–3.4 supplies actual handle modules, relative ribbon-graph
surgery, graph bordisms, the surgery functor and anomaly-free descent.
This roadmap specializes these constructions to the centre, identifies
its genus spaces, proves filling generation for the unpunctured restriction
and proves the TV comparison.

### From BraidedFusionAndModularData

§§2.3, 3.3 supplies centre factorization/modularity and general-field
S/Gauss identities; §§0.2, 1.2 supplies canonical factorizability comparison;
§2.1 supplies the S inverse. The centre Gauss value Δ₊ = Δ₋ = D is proved here.

### From PivotalSpherical and TensorMoritaAndCentres

PivotalSpherical §§2.1, 3.1–3.4 supplies scalar traces and split-simple
pairings; §§11.1–11.5 supplies induction/forgetful, averaging, centre
finiteness/dimension and inherited ribbon structure, under its
characteristic-zero hypotheses. §6.4 supplies the product comparison.
TensorMoritaAndCentres §§3.1–3.2 supplies centre/Morita transport, not
automatic ribbon compatibility for every witness.

### From DiagrammaticCoherence and GeometricTopology

DiagrammaticCoherence §§7.1, 8.1–8.2 supplies actual framed ribbon tangles,
typed coupon interpretation, closure and mirror formulas. Its planar
completeness is adapted to diagrams on a skeleton in §1.1 here.
GeometricTopology §§1.1, 1.3, 5.2, 11.2–11.3 supplies collars/gluing,
surgery topology and PL/smooth comparisons.

### From Mathlib and Tau Ceti

Use Mathlib's native monads, coends, biproducts, linear maps, ranges,
finite-dimensionality and monoidal natural isomorphisms, and Tau Ceti's
native `Center`, `Center.forget`, inherited pivotal, spherical, ribbon and
scalar-simple interfaces. No abstract Prop carrier stands in for a surface,
graph or bordism construction.

## References

- [TV] Turaev and Virelizier, [*On two approaches to 3-dimensional
  TQFTs*](https://arxiv.org/abs/1006.3501), arXiv:1006.3501v5,
  24 June 2013. The main comparison is Theorems 11.1–11.2; enriched
  diagrams and decorated state sums are §§12.2–12.6 and 13.6; the
  weighted genus-projector calculation is Lemma 15.1. This source also
  treats fields and rings beyond the characteristic-zero supplier scope.
- [Tu] Turaev, *Quantum Invariants of Knots and 3-Manifolds*,
  de Gruyter Studies in Mathematics 18, second revised edition, 2010,
  ISBN 978-3-11-022183-1. III.3, pp. 132–135: filling generation and
  isomorphism criteria; IV.1.4, pp. 155–156: handle modules; IV.1.8–1.9,
  pp. 159–161, and IV.2.1.3, p. 162: surgery maps and nondegeneracy;
  IV.6.6, p. 202, and IV.9.2.1, p. 215: extended and weighted TQFTs;
  IX.3.1, pp. 405–408, and IX.8.2, pp. 432–433: enriched link/graph
  diagrams and their complete moves.
- [T93] Turaev, *Quantum invariants of links and 3-valent graphs in
  3-manifolds*, Publications mathématiques de l'IHÉS 77 (1993),
  pp. 121–171; §7c–7d, pp. 153–156, gives enriched graph presentation,
  move completeness and its elementary-isotopy proof route.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS 2015,
  §8.27.9, for modular functors and RT invariants as applications.

Prepared aided by Muse Spark and Codex.
