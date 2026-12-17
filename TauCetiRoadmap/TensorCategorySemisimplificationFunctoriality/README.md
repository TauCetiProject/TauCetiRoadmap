# Roadmap: functoriality and splittings of tensor-category semisimplification

**Summary.** The quotient by negligible morphisms turns many nonsemisimple
pivotal tensor categories into semisimple ones, but the quotient functor is
generally not exact and semisimplification is not automatically functorial.
This roadmap develops the additional structure isolated by Etingof--Ostrik:
splittings and reductive envelopes, compatibility with finite-group
equivariantization, and descent along surjective tensor functors whose right
adjoints scale dimensions. It ends with the restriction functor for
involutive finite-dimensional Hopf algebras.

The construction of the negligible ideal and the general semisimplicity
theorem are not repeated. `QuantumGroupsAtRootsOfUnity` §9.1 already owns
them, with `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient` and the pivotal
trace. This roadmap begins with the extra hypotheses that make the quotient
split or commute with other tensor-categorical operations.

**Authorship and sources.** Jin-Cheng Guu (`jcguu95@gmail.com`) selected this
scope from Etingof--Ostrik's development following the standard EGNO
interfaces. The roadmap was developed from the sources listed below, aided by
Muse Spark and Codex.

## Conventions and ownership boundary

- A semisimplification `S : C ⥤ C̄` is the monoidal quotient by the tensor
  ideal `N(C)` of negligible morphisms. Its simple objects are the images of
  nonzero-dimensional indecomposables under the hypotheses of
  `QuantumGroupsAtRootsOfUnity` §9.1.
- In this roadmap, a tensor functor has the exactness convention of EGNO. The
  semisimplification functor itself is monoidal but in general not exact, so
  it must not be silently used as a tensor functor in this narrower sense.
- A splitting of `S` is a monoidal functor `S* : C̄ ⥤ C` with
  `S ⋙ S*` interpreted in diagrammatic order as the identity on `C̄`.
  Formal statements use ordinary functor composition and spell out the order.
- The categorical radical `rad(C)(X,Y)` is the intersection of the Jacobson
  radical of `End(X⊕Y)` with `Hom_C(X,Y)`. Equality `N(C)=rad(C)` is stronger
  than the assertion that negligible objects vanish in the quotient.
- Every assertion involving a categorical dimension uses the chosen pivotal
  or spherical structure. A group action must preserve that structure before
  traces can be averaged.
- `TensorGroupActionsAndEquivariantization` owns the construction of `C^L`;
  `FiniteTensorAndExactModuleCategories` owns standard finite tensor-category
  adjoints. This roadmap owns their interaction with negligible morphisms.

## Layer 0: quotient descent and splitting interfaces

### 0.1 Preservation of a tensor ideal

For monoidal preadditive categories `C,D`, tensor ideals `I,J`, and a monoidal
functor `F:C⥤D`, define `PreservesMonoidalIdeal F I J` by

`f∈I(X,Y) ⇒ F(f)∈J(FX,FY)`.

Prove stability under identity functors, composition and monoidal natural
isomorphism. Construct the descended monoidal functor `C/I ⥤ D/J`, prove the
commuting square with the quotient functors, and state its uniqueness among
functors with that square. Do not infer ideal preservation merely from
mapping negligible objects to negligible objects: negligible morphisms need
not be exactly the morphisms factoring through negligible objects.

*Needs:* Tau Ceti `MonoidalIdeal`, `MonoidalQuotient` and
`toMonoidalQuotient`; `QuantumGroupsAtRootsOfUnity` §9.1. Source: [EO] §§2.1,
3.2--3.3.

### 0.2 Monoidal splittings

Define a monoidal splitting of `S:C⥤C̄` to be a monoidal functor
`S*:C̄⥤C` and a monoidal natural isomorphism `S*⋙S≅Id_C̄`. Separate a section
from an equivalence: `S*` need not make `C` semisimple and the reverse
composite need not be the identity. Prove transport under monoidal
equivalences of source and target.

*Needs:* 0.1 and Mathlib monoidal functors and monoidal natural isomorphisms.
Source: [EO] §3.1.

## Layer 1: André--Kahn splitting and reductive envelopes

### 1.1 Tannakian splitting in characteristic zero

Let `C=Rep_k(G)` for an affine proalgebraic group over a characteristic-zero
field. Prove that its semisimplification functor admits a splitting `S*` which
is a surjective symmetric tensor functor, sends the image of each
indecomposable back to that indecomposable, and satisfies `S*⋙S≅Id` with the
formal composition convention of §0.2.

Record two negative controls. In positive characteristic, the splitting can
fail because `Ver_p` has nonintegral Frobenius--Perron dimensions. For
`Rep(GL(n|1))`, a symmetric splitting can fail because a nonzero negligible
exterior power is killed by semisimplification.

*Needs:* 0.2; `TannakaReconstruction`, `NonsymmetricTannakaReconstruction` and
the general semisimplification supplier. Source: [EO] Theorem 3.1 and Remark
3.3; [AK] Theorems 1--2.

### 1.2 The reductive envelope

From the fibre functor composed with `S*`, reconstruct a reductive affine
proalgebraic group `Ḡ` and an inclusion `ψ_G:G→Ḡ`, well-defined up to
conjugation. Prove the universal property: every homomorphism from `G` to a
reductive proalgebraic group `L` factors through `ψ_G`, uniquely up to
conjugation by elements centralizing the image of `G`.

For a faithful finite-dimensional representation `V`, prove that the tensor
subcategory generated by `V̄` is `Rep(G_V)` for a reductive algebraic subgroup
`G_V≤GL(V)` containing `G`. Package `G_V` as the finite-type reductive envelope
inside `GL(V)` and prove independence from the chosen splitting up to the
stated conjugacy.

*Needs:* 1.1 and characteristic-zero Tannakian reconstruction. Source: [EO]
Definition 3.2, Theorem 3.3, Corollary 3.7 and Definition 3.8; [AK]
Theorems 3--4.

### 1.3 The additive group adapter

Identify the semisimplification of `Rep(G_a)` with `Rep(SL₂)` by sending
unipotent Jordan blocks to the corresponding simple `SL₂`-modules. Show that
the reductive-envelope factorization specializes to the group-level
Jacobson--Morozov homomorphism and its centralizer-conjugacy uniqueness.

This section is an adapter only. It consumes the group-level theorem from
`NilpotentOrbits` §2.1 and does not schedule a second proof of
Jacobson--Morozov or of the classification of nilpotent orbits.

*Needs:* 1.2; `NilpotentOrbits` §2.1; finite-dimensional `sl₂` representation
theory. Source: [EO] Example 3.5 and Proposition 3.6.

## Layer 2: general splitting criteria

### 2.1 Negligible ideal versus categorical radical

For a Karoubian pivotal category satisfying the general semisimplification
hypotheses, prove that if `N(C)=rad(C)`, equivalently if there is no nonzero
indecomposable object of dimension zero, then the semisimplification functor
has a monoidal splitting.

Keep the equality of morphism ideals explicit. It cannot be replaced by the
weaker assertion that every zero-dimensional object becomes zero.

*Needs:* 0.2; `QuantumGroupsAtRootsOfUnity` §9.1; Artin-algebra Jacobson
radicals and Krull--Schmidt decompositions. Source: [EO] Theorem 3.10; [AK]
Theorems 12.1.1 and 13.2.1.

### 2.2 Closure criterion for nonzero-dimensional indecomposables

Prove the equivalence between:

1. every indecomposable summand of the tensor product of two
   nonzero-dimensional indecomposables again has nonzero dimension;
2. the semisimplification functor admits a monoidal splitting.

For the reverse implication, retain the Krull--Schmidt contradiction: if
`X⊗Y≅Z⊕T` with nonzero negligible indecomposable `Z`, applying a splitting to
the equality after semisimplification would force `T≅Z⊕T`.

*Needs:* 2.1 and cancellation from Krull--Schmidt theory. Source: [EO]
Corollary 3.11.

### 2.3 Universal cosemisimple Hopf envelope

Let `H` be a Hopf algebra whose squared antipode is conjugation by a character,
giving a pivotal structure on finite-dimensional `H`-comodules, and assume
there are no nonzero zero-dimensional indecomposable comodules. Construct a
cosemisimple Hopf algebra `H̄` and a surjection `H̄→H` universal among maps
from cosemisimple Hopf algebras. Identify `Corep(H̄)` with the
semisimplification of `Corep(H)`.

The direction is essential: a tensor functor on corepresentation categories
is contravariant in the Hopf-algebra map. *Needs:* 2.1;
`NonsymmetricTannakaReconstruction`; Hopf corepresentations and pivotal
structures. Source: [EO] Proposition 3.12.

## Layer 3: finite-group equivariantization

### 3.1 Descent of a spherical group action

Let a finite group `L` act on a spherical tensor category `C` by functors
preserving its spherical structure. Prove that the action preserves
negligible morphisms and descends to `C̄`. Construct the comparison functor

`overline(C^L) ⥤ C̄^L`.

Track the spherical-preservation witness; a merely monoidal action need not
preserve the trace pairing. *Needs:* 0.1;
`TensorGroupActionsAndEquivariantization`; the spherical trace. Source: [EO]
§3.2 before Lemma 3.14.

### 3.2 Semisimplification commutes with equivariantization

Assume `|L|≠0` in the coefficient field. Prove that the comparison of §3.1 is
a tensor equivalence. The proof must use the Reynolds average
`|L|⁻¹ Σ_(γ∈L) γ(h)` to detect negligibility after forgetting equivariance,
then classify simples by an orbit representative, its stabilizer and an
irreducible stabilizer representation.

The invertibility of `|L|` is not optional: it is used both in averaging and
to keep the stabilizer representation's dimension nonzero. *Needs:* 3.1;
finite-group Maschke theory. Source: [EO] Proposition 3.15.

### 3.3 Group-extension corollary

For an exact sequence `1→N→G→L→1`, construct the natural `L`-action on
`Rep_k(N)` and the equivalence `Rep_k(N)^L≃Rep_k(G)`. When `|L|≠0` in `k`,
deduce

`overline(Rep_k(G)) ≃ overline(Rep_k(N))^L`.

Do not replace the equivariantization by representations of a semidirect
product unless the extension is actually split. *Needs:* 3.2 and the group
extension/equivariantization interface. Source: [EO] Lemma 3.14 and Corollary
3.16.

## Layer 4: surjective tensor functors

### 4.1 Index and a dimension-scaling right adjoint

Let `F:C⥤D` be a surjective tensor functor between finite spherical tensor
categories and `I:D⥤C` its right adjoint. Define the index
`d=dim(I(𝟙))`. Say that `I` is dimension-scaling when
`dim(I(V))=d·dim(V)` for every `V`.

Construct the functorial projection-formula isomorphism
`I(F(Y))≅I(𝟙)⊗Y`. If `d≠0`, deduce `dim(F(Y))=dim(Y)`. Keep the chosen right
adjoint in the data: an arbitrary numerical scalar without the adjunction
does not imply the projection formula. *Needs:* finite tensor-category
adjoints from `FiniteTensorAndExactModuleCategories`; pivotal dimensions.
Source: [EO] Definitions 3.18--3.19 and Proposition 3.20(i).

### 4.2 Trace scaling and preservation of negligible morphisms

Under §4.1, prove `Tr(I(h))=d·Tr(h)` by generalized-eigenobject decomposition
and nilpotence. Use the projection formula to show that `I(F(f))` is
negligible whenever `f` is, and use `d≠0` to conclude that `F(f)` is
negligible. Apply §0.1 to construct the descended tensor functor
`F̄:C̄⥤D̄`.

The conclusion is about every negligible morphism, not only negligible
endomorphisms or zero-dimensional objects. *Needs:* 0.1 and 4.1; categorical
trace of nilpotents. Source: [EO] Proposition 3.20(ii), Lemma 3.21 and
Corollary 3.22.

### 4.3 Restriction along an involutive Hopf subalgebra

Let `K≤H` be finite-dimensional involutive Hopf algebras over an algebraically
closed field. Give `Rep(H)` and `Rep(K)` their ordinary spherical structures.
By Nichols--Zoeller, write `H` as a free `K`-module of rank `d`; identify the
right adjoint of restriction with coinduction and prove it scales dimensions
by `d`. If `d≠0` in the field, deduce a tensor functor

`overline(Rep(H)) ⥤ overline(Rep(K))`.

State separately that restriction is surjective in the tensor-category sense;
it is not generally essentially surjective on underlying module categories.
*Needs:* 4.2; Nichols--Zoeller freeness; finite Hopf module categories. Source:
[EO] Corollary 3.23.

## Dependency order and completion criterion

The critical path is 0.1 → 4.2 → 4.3. The independent splitting path is
0.2 → 1.1 → 1.2 and 2.1 → 2.3. The equivariantization path is 3.1 → 3.2 →
3.3. The roadmap is complete only when the comparison equivalences and
descended functors are constructed on the native quotient categories, not
merely asserted on Grothendieck rings or on isomorphism classes of objects.

## References

- **[EO]** P. Etingof and V. Ostrik, *On Semisimplification of Tensor
  Categories*, arXiv:1801.04409v4, especially §§2.1--2.3 and 3.1--3.3.
- **[AK]** Y. André and B. Kahn, *Nilpotence, radicaux et structures
  monoïdales*, Rend. Sem. Mat. Univ. Padova 108 (2002), as cited with exact
  theorem numbers by [EO] §3.1.
- **[EGNO]** P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor
  Categories*, especially §§4.15 and 6.1--6.3 for equivariantization, finite
  tensor categories and surjective tensor functors.
