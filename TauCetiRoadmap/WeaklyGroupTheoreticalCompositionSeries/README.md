# Roadmap: composition series of weakly group-theoretical fusion categories

**Summary.** This roadmap constructs central and composition series for weakly
group-theoretical fusion categories over an algebraically closed field of
characteristic zero.  A central step is recorded in the Drinfeld centre by a
Tannakian subcategory `Rep(G)` whose de-equivariantized Müger centralizer is
the centre of the preceding category.  The factors of a composition series
are finite simple groups.  Natale's Jordan–Hölder theorem proves that their
isomorphism classes, with multiplicity, and the length of the series are
independent of the chosen series and are Morita invariants.

The roadmap then computes these invariants for extensions and
equivariantizations, nilpotent semisimple Hopf algebras, group-theoretical
categories, Drinfeld centres and twisted doubles.  It consumes the existing
group Jordan–Hölder implementation and the categorical suppliers listed
below.  It does not reprove group composition theory, the classification of
weakly group-theoretical cores, or braid-image property F.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication.  The roadmap was developed with **Muse Spark and
Codex**, using the primary paper cited in References and the named EGNO
suppliers.  This attribution does not claim independent expert review.

## Conventions and supplier boundary

- Work over an algebraically closed field `k` of characteristic zero.  Fusion
  categories are finite split semisimple rigid `k`-linear monoidal categories
  with simple tensor unit.
- A `G`-extension carries a specified faithful grading and an identified
  neutral component.  An equivariantization carries the coherent finite-group
  action.  These witnesses are data, not consequences of equality of
  Frobenius–Perron dimensions.
- A fusion category is nilpotent when it admits a finite tower of faithful
  group extensions from `Vect`.  It is weakly group-theoretical when it is
  Morita equivalent to a nilpotent fusion category, and solvable when the
  nilpotent witness can use cyclic groups of prime order.  The predicates and
  their closure properties are supplied by `FusionArithmeticAndLifting`
  §§0.1–0.2 proposed in PR #6418; this roadmap does not redefine them.
- For a braided fusion category `B` and a Tannakian subcategory
  `E ≃ Rep(G)`, write `E′` for the Müger centralizer and `(E′)_G` for its
  de-equivariantization.  A statement that `(E′)_G ≃ Z(D)` includes an actual
  braided equivalence.
- `ExactSequencesOfTensorCategories` in PR #6942 supplies normal tensor
  functors and tensor kernels.  Publication is gated on that carrier whenever
  a restriction of the canonical de-equivariantization functor is asserted
  normal.  No second normality predicate is introduced here.
- Tau Ceti already provides `TauCeti.GroupCompositionSeries`, its factor
  multiset `Multiset IsoClass`, `factors_eq`, `compositionFactors` and
  `compositionLength`.  `Suggested.lean` packages exactly this output shape
  as a reusable factor profile and proves the group specialization.

## Layer 0: nilpotent and central series

### 0.1 Extension series, refinements and composition series

For a nilpotent fusion category `C`, define an extension series to be a
finite tower

`Vect = C₀ ⊂ C₁ ⊂ ⋯ ⊂ Cₙ = C`

in which `Cᵢ` is a specified faithful `Gᵢ`-extension of `Cᵢ₋₁`.  Retain the
finite groups `Gᵢ` as the factors.  Define a refinement by an order-preserving
embedding of the old tower into a longer tower, with every inserted step
again carrying its extension witness.  A composition series has no proper
refinement.

Prove that the series is a composition series exactly when every `Gᵢ` is a
simple group.  Refine each finite factor group by its native group composition
series and prove existence of a categorical composition series.  The proof
must use the correspondence between intermediate extension subcategories and
normal subgroups; equality of FP dimensions alone does not construct the
intermediate categories.

*Needs:* FusionExtensionsAndBrauerPicard §2.1; ConcreteFusionCategories
§§0.1, 4.1; Tau Ceti `TauCeti.GroupCompositionSeries` and
`TauCeti.GroupCompositionSeries.extension`.  Source: [Natale] Definition 3.1,
Lemma 3.2, Remark 3.3 and Example 3.4.

### 0.2 Central series in Drinfeld centres

For a weakly group-theoretical fusion category `C`, define a central series
to consist of fusion categories `Vect = C₀, C₁, …, Cₙ = C` and, for every
step, a Tannakian subcategory `Eᵢ ≃ Rep(Gᵢ)` of `Z(Cᵢ)` together with a
braided equivalence

`(Eᵢ′)_{Gᵢ} ≃ Z(Cᵢ₋₁)`.

Its length is `n` and its factors are the specified finite groups `Gᵢ`.
Define equivalence of two central series by a bijection between their steps
and group isomorphisms between the matched factors.  Define a composition
series by requiring every factor group to be simple.  Keep factor
isomorphisms, rather than cardinalities, in the interface: nonisomorphic
simple groups may have the same order.

*Needs:* TensorMoritaAndCentres §§3.1–3.3;
TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2;
BraidedFusionAndModularData §0.1.  Source: [Natale] Definition 3.5.

### 0.3 Comparison with nilpotent series

From a nilpotent extension series construct the corresponding central series
using the braided-centre characterization of categorical Morita equivalence.
Prove that the factor groups agree step by step and that a nilpotent series is
a composition series exactly when the induced central series is one.  This
identifies the new definition with §0.1 on its overlap and proves existence
for every weakly group-theoretical category after transport along a Morita
witness.

*Needs:* §§0.1–0.2; TensorMoritaAndCentres §§2.2, 3.2–3.3;
FusionExtensionsAndBrauerPicard §1.1.  Source: [Natale] Remark 3.6 and the
characterization recalled immediately before Definition 3.5.

## Layer 1: de-equivariantization exchange lemmas

### 1.1 Restriction away from the kernel

Let `E ≃ Rep(G)` be Tannakian in a braided fusion category `B`, and let
`F : B ⥤ B_G` be the canonical de-equivariantization functor.  For a fusion
subcategory `D` with `D ∩ E = Vect`, prove that `F|D` is a tensor equivalence
onto its image.  If the image lies in the neutral component `(B_G)ₑ`, prove
`D ⊂ E′` and that the restricted equivalence is braided.

The proof must invoke normality and the actual tensor kernel of `F`; a
dimension count or faithfulness alone does not establish fullness.  The
normality carrier is consumed from PR #6942 after it lands.

*Needs:* TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2;
BraidedFusionAndModularData §0.1.  Source: [Natale] Proposition 4.2 and
Lemma 2.3.

### 1.2 Prime Tannakian exchange

Let `E ≃ Rep(G)` and `K ≃ Rep(L)` be Tannakian subcategories of prime
dimension in a braided fusion category `B`.  Under `E ∩ K = Vect` and
`K ∩ E′ = Vect`, construct a braided equivalence between the two neutral
de-equivariantizations `B_G⁰ ≃ B_L⁰`.  Retain the embeddings and the induced
regular algebras; an abstract equality of dimensions is not the conclusion.

*Needs:* §1.1; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2;
BraidedFusionAndModularData §0.1.  Source: [Natale] Lemma 4.1.

### 1.3 Nested Tannakian de-equivariantization

Suppose `E ≃ Rep(G)` is contained in `J ≃ Rep(G₁)` inside a braided fusion
category, with `G = G₁/L`.  Construct the induced Tannakian subcategory
`J_G ≃ Rep(L)` in the de-equivariantized centralizer and prove the iterated
comparison

`B_{G₁}⁰ ≃ (B_G⁰)_L⁰`.

Record all crossed actions and braided equivalences.  This is the categorical
analogue of passing through a normal subgroup and supplies the refinement
step needed by Jordan–Hölder.

*Needs:* TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2;
FusionExtensionsAndBrauerPicard §4.1.  Source: [Natale] Lemma 4.3.

### 1.4 Minimal stable subcategories of a crossed category

For a `G`-crossed braided fusion category and a nontrivial `G`-stable fusion
subcategory containing no proper nontrivial fusion subcategory, prove that it
is either contained in the neutral component or is pointed of prime dimension.
In the second case identify its invertible group with a normal subgroup of
`G`.  Construct the supporting faithful grading; do not infer pointedness
merely from integrality.

*Needs:* TensorGroupActionsAndEquivariantization §§3.1–3.2;
FusionExtensionsAndBrauerPicard §§2.1, 4.1.  Source: [Natale] Lemma 2.4 and
Proposition 2.5.

## Layer 2: categorical Jordan–Hölder

### 2.1 Common refinement step

Given the final Tannakian factors `Rep(G)` and `Rep(L)` of two central
composition series of the same category, split into the source's three cases:
the subcategories coincide; their exchanged images are pointed of prime
dimension; or they centralize one another and generate `Rep(G × L)`.
Use §§1.1–1.4 to construct the smaller common central term in each case.
Every induction decreases the actual series length.

*Needs:* §§0.2–0.3, 1.1–1.4; BraidedFusionAndModularData §0.1.
Source: the proof of [Natale] Theorem 4.4.

### 2.2 Jordan–Hölder theorem

Prove that any two composition series of a weakly group-theoretical fusion
category have equal length and equivalent factor families: there is a
bijection of steps and a group isomorphism for every matched pair.  Package
the result as a `FactorProfile` whose factors are a `Multiset IsoClass` and
whose cardinality is the length.  This profile is independent of all choices
and invariant under tensor equivalence and categorical Morita equivalence.

The conclusion is not an ordered list and not merely a multiset of group
orders.  `Suggested.lean` checks the exact profile interface against Tau
Ceti's native group Jordan–Hölder factors.

*Needs:* §2.1; TensorMoritaAndCentres §§2.2, 3.2–3.3; Tau Ceti
`TauCeti.GroupCompositionSeries.factors_eq`.  Source: [Natale] Theorem 4.4
and the opening of §5.

### 2.3 Length and solvability

Define `compositionFactors C` and `compositionLength C` from §2.2.  Prove
that a weakly group-theoretical category is solvable exactly when every
composition factor is a cyclic group of prime order.  Prove additivity of
length under concatenation of central steps and invariance under opposite
categories.

*Needs:* §§0.3, 2.2 and the solvable predicate from
`FusionArithmeticAndLifting` §0.2 after PR #6418 lands.  Source: [Natale] §5,
paragraphs preceding §5.1.

## Layer 3: computations and comparisons

### 3.1 Extensions and equivariantizations

If `C` is a `G`-extension or `G`-equivariantization of a
weakly group-theoretical category `D`, prove that the factor profile of `C`
is the multiset sum of the native group composition factors of `G` and the
factor profile of `D`.  Deduce

`compositionLength C = compositionLength G + compositionLength D`.

For equivariantization, construct the crossed-product category and its Morita
witness; do not identify extension and equivariantization directly.

*Needs:* §§2.2–2.3; TensorGroupActionsAndEquivariantization §§1.1, 1.3;
FusionExtensionsAndBrauerPicard §4.2; Tau Ceti group composition-factor
addition.  Source: [Natale] Corollary 5.1.

### 3.2 Nilpotent Hopf and group-theoretical examples

For a nilpotent semisimple Hopf algebra `H`, compare the categorical factors
of `Rep(H)` with the dual group algebras arising as Hopf composition factors.
For a finite group `G`, prove that `Vec_G^ω`, `Rep(G)` and every
group-theoretical category Morita equivalent to `Vec_G^ω` have exactly the
group composition factors of `G`.

For a bicrossed-product Hopf algebra, compute the categorical factors from
the matched-pair group.  Include the source's symmetric-group family showing
that Hopf-algebra composition factors and categorical composition factors
can differ, even in length.  This negative control prevents an invalid
identification of the two theories.

*Needs:* §§2.2, 3.1; ConcreteFusionCategories §§0.1, 4.1;
TensorFibreFunctorsAndReconstruction §4.2.  Source: [Natale] Corollaries
5.2–5.3 and Example 5.4.

### 3.3 Centres and twisted doubles

Prove that the factor profile of the Deligne product is the multiset sum of
the two profiles.  Since `Z(C)` is Morita equivalent to `C ⊠ Cᵒᵖ`, deduce that
every factor of `C` occurs twice in `Z(C)` and that

`compositionLength (Z(C)) = 2 · compositionLength C`.

For twisted doubles, prove that a braided equivalence
`Rep(D^ω(G)) ≃ Rep(D^η(L))` forces `G` and `L` to have the same composition
factors with multiplicity and the same length.  State this as a necessary
condition only; no converse is asserted.

*Needs:* §§2.2–2.3; PivotalSpherical §§6.4, 11.1–11.4;
TensorMoritaAndCentres §§3.1–3.3; HopfBraidingAndDoubles for twisted-double
representation categories.  Source: [Natale] Corollaries 5.5–5.6.

## Checks

- For `Vec_G^ω`, a categorical composition series induced from a group
  composition series has the same `Multiset IsoClass` under every refinement.
- For a solvable category every factor is cyclic of prime order, but the
  ordered sequence of primes is not canonical.
- `Rep(G)` and `Vec_G` have the same factor profile although they need not be
  tensor equivalent; this checks Morita rather than tensor invariance.
- The Drinfeld centre doubles multiplicities and length, not the isomorphism
  class of the category itself.
- The bicrossed-product example of §3.2 keeps Hopf and categorical factors
  distinct.

## Scope and ownership

- **Owned here.** Nilpotent extension-series refinements; central series of
  weakly group-theoretical fusion categories; the exchange lemmas needed for
  their refinements; categorical Jordan–Hölder uniqueness; the resulting
  factor profile, length and the applications in Layer 3.
- **Consumed.** Group composition series and group Jordan–Hölder from Tau
  Ceti; weakly-group-theoretical predicates and closure from PR #6418; normal
  tensor functors from PR #6942; actions, de-equivariantization, Morita
  centres, crossed extensions and group-theoretical models from their named
  roadmaps.
- **Not owned.** The core classification or braid-image property F for weakly
  group-theoretical braided categories (BraidedFusionWittAndCores §4.3 and
  intention #6699); general exact-sequence classification; Hopf-algebra
  Jordan–Hölder beyond the comparisons in §3.2.
- **Excluded.** A Jordan–Hölder theorem for arbitrary fusion categories or
  arbitrary finite tensor categories.  The primary theorem is specifically
  for weakly group-theoretical fusion categories.

## Exact supplier contracts

- Tau Ceti `TauCeti.GroupCompositionSeries`, `jordan_holder`, `factors`,
  `factors_eq`, `compositionFactors`, `compositionLength`, `factors_add` and
  `IsoClass` supply group-factor classes with multiplicity.
- `TensorGroupActionsAndEquivariantization` §§1.1, 1.3, 2.1–2.2 and 3.1–3.2
  supply coherent actions, crossed products, equivariantization,
  de-equivariantization and braided crossed structures.
- `TensorMoritaAndCentres` §§2.2 and 3.1–3.3 supply Morita witnesses and
  braided transport of Drinfeld centres.
- `ConcreteFusionCategories` §§0.1 and 4.1 supplies pointed and
  group-theoretical categories with actual Morita witnesses.
- `FusionExtensionsAndBrauerPicard` §§2.1 and 4.1–4.2 supplies faithful
  extension components, crossed extensions and crossed products.
- PR #6418 supplies the weakly-group-theoretical, nilpotent and solvable
  predicates with closure witnesses; PR #6942 supplies normal tensor
  functors and their tensor kernels.  These are publication dependencies,
  not definitions duplicated here.

## References

- [Natale] Sonia Natale, [*A Jordan–Hölder theorem for weakly
  group-theoretical fusion categories*](https://arxiv.org/abs/1506.00250v2),
  arXiv:1506.00250v2 (2015), especially §§2.3–5.  Primary extracted-text
  witness: Internet Archive document
  `https://archive.org/stream/arxiv-1506.00250/1506.00250_djvu.txt`, MASE
  document `2117347539693945640`, 1,265 lines.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS, 2015,
  §§4.14, 7.12, 8.20 and 9.6–9.8.
- Etingof, Nikshych and Ostrik, *Weakly group-theoretical and solvable fusion
  categories*, Advances in Mathematics 226 (2011), 176–205.
- Gelaki and Nikshych, *Nilpotent fusion categories*, Advances in Mathematics
  217 (2008), 1053–1071.
