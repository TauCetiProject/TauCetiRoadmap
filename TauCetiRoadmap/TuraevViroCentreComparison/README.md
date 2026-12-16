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
centre and modular identities. Layer 0 assembles the finite coend and
anomaly-free surgery functor; Layer 1 constructs decorated state sums
and the genus projector comparison; Layer 2 proves the torus and surgery
formulas; Layer 3 proves the functor isomorphism and consequences.

## Conventions

- Work over an algebraically closed field k of characteristic zero,
  with a k-linear split spherical fusion category C, finite-dimensional
  Hom spaces and a scalar simple tensor unit. Write I for simple
  representatives of C and J for those of Z(C), d_i for spherical
  trace dimensions and D = Σ_{i∈I} d_i². Retain D ≠ 0 explicitly.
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
ℋ ≅ ⊕_{a∈J} a* ⊗ a. Construct also [TV] (23)'s model

Uℋ ≅ ⊕_{i,j∈I} i* ⊗ j* ⊗ i ⊗ j,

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

Extend the supplier's oriented bordism category to 𝒢_Z: a morphism
Σ₀ → Σ₁ is an actual collared 3-bordism with a framed Z(C)-colored
ribbon graph in its interior, modulo parametrization-preserving
orientation-preserving homeomorphism and colored ribbon isotopy.
Coupons are genuine morphisms between the specified signed tensor
words. Define gluing, identity cylinders and disjoint union, and prove
the symmetric monoidal category laws. The undecorated bordism category
is included by taking empty graphs.

Construct the centre surgery functor τ_Z : 𝒢_Z → ModuleCat k,
with finite-dimensional values. Its genus-g model is

τ_Z(Σ_g) ≅ Hom_Z(𝟙, ℋ^⊗g)
          ≅ ⊕_{a₁,…,a_g∈J} Hom_Z(𝟙,a₁*⊗a₁⊗⋯⊗a_g*⊗a_g).

Construct bordism maps from actual surgery/handle presentations with
coupons, prove their presentation independence, identity, composition,
duality and symmetric monoidal laws. Retain the rank D normalization
of §0.1 in every presentation. Show explicitly that the anomaly factor
Δ₊/D = Δ₋/D = 1 removes the Maslov/Lagrangian dependence, so this
functor descends to ordinary oriented graph bordisms. General modular
categories with nontrivial anomaly are not given this descent.

Prove nondegeneracy: vectors of graph-decorated fillings ∅ → Σ span
τ_Z(Σ). Prove that the closed value agrees with the supplier's
weight-zero surgery invariant, including graphs and empty graphs.
The already specified closed-link invariant is not itself a functor
on bordisms and does not supply these laws.

Source: [TV] §11.1, §§13.3, 13.6 and the genus formula before
Lemma 15.1; these restate the relevant RT construction from [Tu].

*Needs:* §0.1; TuraevViroStateSum §2.1;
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

For simple link colors a, retain twist roots ν_a² = θ_a,
half-integral pre-twists n_a and the signed skeleton-edge corrections
ε_x ∈ {−1,0,1}. Define the source normalization

TV_C(M,L) = D^(−b(P)) (∏_a ν_a^(2n_a))
  Σ_c (∏_r d_{c(r)}^Euler(r)) Contr_d(c),

where Contr_d includes ν_a^ε_x at the appropriate vertices. Prove
2n_a + Σ_{x on a} ε_x is even, so changing ν_a to −ν_a has no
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
sum to ⊕_{𝐢,𝐣} V_𝐢,𝐣 = Hom_C(𝟙,(Uℋ)^⊗g).
Define κ on block (𝐢,𝐣) by the scalar ∏_r d_{j_r}, prove it is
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
D⁻¹ S_{ba}. Use the actual modular S matrix and §1.2's torus
dimension equality to prove that (y_a)_{a∈J} is a basis.

Let w be the vector of V = −(S¹×D²), with the meridian/longitude
parametrization of [TV] §13.2. Prove

w = D⁻¹ Σ_{a∈J} d_a y_a.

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

TV_C(M,K) = D^(−N−1) Σ_{a₁,…,a_N∈J}
  (∏_r d_{a_r}) F_Z(K ∪ L_(a₁,…,a_N)) = τ_Z(M,K).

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

Source: [TV] §13.6, Theorem 11.2, the Introduction's modular
specialization and §11.2. The explicit ribbon/rank compatibility
above is retained instead of using a convention-free centre equivalence.

*Needs:* §§0.2, 1.1–1.2, 2.1–2.2;
TensorMoritaAndCentres §§3.1–3.2;
BraidedFusionAndModularData §§0.2, 1.2;
PivotalSpherical §6.4; Mathlib natural isomorphisms, monoidal functors,
linear duality, finite-dimensionality and complex conjugation.

## Scope and ownership

This roadmap owns the finite centre-coend comparison, the anomaly-free
centre surgery functor on graph bordisms, decorated state sums, weighted
genus intertwining, the torus filling-vector calculation and the resulting
TQFT isomorphism. Generic centre fusion/ribbon and modular identities
retain their supplier owners; their use does not identify categorical
dimensions with FP dimensions. Generic geometric bordisms, ungraded
state sums and closed surgery invariants retain theirs.

It supplies the centre comparison in EGNO §8.27.9. The general modular
RT theory with nontrivial anomaly, modular functors on punctured
surfaces, fully extended theories, higher-codimension defects, surgery
HQFTs and the graded-centre HQFT comparison are outside this charter.
The positive-characteristic extension of [TV]'s main theorem and the
commutative-ring version of Lemma 15.1 are also not supplied here.

## Exact supplier contracts

- TuraevViroStateSum §§0.1–0.2, 1.1–1.2 supplies realized skeletons,
  cyclic tensors and ungraded invariant descent; §§2.1–2.3 supplies
  actual oriented bordisms, normalized relative contractions,
  cylinder-image state spaces and the ordinary TQFT. Decorated graphs
  and the centre comparison are constructed here. This is proposed
  PR #6681, head 708c8cc42d922539c6517a198f0089c15a2340ea.
- ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1
  supplies ribbon evaluation with weighted colors, integral framed
  surgery/relative Kirby moves and the WRT/weight-zero normalization
  dictionary. It supplies no surface state spaces or bordism functor.
  This is proposed PR #6675, head b1a974b9eb74c5b6776e8e9f4c813d098abb4b38.
- BraidedFusionAndModularData §§2.3, 3.3 supplies the centre
  factorization/modularity and general-field S/Gauss identities;
  §§0.2, 1.2 the canonical factorizability comparison; §2.1 the
  S inverse. The centre Gauss value Δ₊ = Δ₋ = D is proved here.
  These are proposed #6418's sections, head ce8b216e4afcb516f99a7cec51b52a4ef38ec6f5.
- PivotalSpherical §§2.1, 3.1–3.4 supplies scalar traces and
  split-simple pairings; §§11.1–11.5 induction/forgetful, averaging,
  centre finiteness/dimension and inherited ribbon structure, under
  their characteristic-zero hypotheses. §6.4 supplies the product
  comparison. TensorMoritaAndCentres §§3.1–3.2 supplies centre/Morita
  transport, not automatic ribbon compatibility for every witness.
- DiagrammaticCoherence §§7.1, 8.1–8.2 supplies actual framed
  ribbon tangles, typed coupon interpretation, closure and mirror
  formulas. GeometricTopology §§1.1, 1.3, 5.2, 11.2–11.3 supplies
  collars/gluing, surgery topology and PL/smooth comparisons.
- Use Mathlib's native monads, coends, biproducts, linear maps,
  ranges, finite-dimensionality and monoidal natural isomorphisms,
  and Tau Ceti's native `Center`, `Center.forget`, inherited pivotal,
  spherical, ribbon and scalar-simple interfaces. No abstract Prop
  carrier stands in for a surface, graph or bordism construction.

## References

- [TV] Turaev and Virelizier, [*On two approaches to 3-dimensional
  TQFTs*](https://arxiv.org/abs/1006.3501), arXiv v5, 24 June 2013.
  Locators refer to this version. Selected actual HTML mathematical
  statements and proof excerpts were inspected; diagram-only formulas
  are typed-composition targets, not independently verified picture
  transcriptions. The source treats more general base rings/fields
  than the present characteristic-zero supplier scope.
- [Tu] Turaev, *Quantum Invariants of Knots and 3-Manifolds*,
  de Gruyter Studies in Mathematics 18, 1994, Chapters III–IV.
  The relevant RT genus/nondegeneracy/comparison statements are used
  as restated in [TV]; the original book is not claimed independently
  inspected for this contribution.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS 2015,
  §8.27.9, for modular functors and RT invariants as applications.

Prepared aided by Muse Spark and Codex.
