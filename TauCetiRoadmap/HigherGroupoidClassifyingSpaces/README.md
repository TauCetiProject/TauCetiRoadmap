# Roadmap: higher-groupoid classifying spaces

**Summary.** Construct the geometric nerve and classifying space of a
monoidal bigroupoid in which all objects are tensor-invertible. Prove that
this is a connected homotopy 3-type and calculate its three homotopy
groups from objects, equivalences of the unit, and automorphisms of the
identity equivalence. Develop based maps, local coefficient actions,
finite Postnikov stages and the Whitehead quadratic operation needed to
classify fusion-category extensions.

AlgebraicTopology supplies actual simplicial realization, homotopy groups,
Eilenberg–Mac Lane spaces and twisted cellular obstruction theory.
StableHomotopyKTheory supplies the ordinary groupoid nerve and its bar
comparison; ClassifyingSpaces supplies native group classifying spaces
and group-cohomology comparisons. The Brauer–Picard homotopy roadmap uses
these constructions with its concrete bimodule bigroupoids.

Layers 0 and 1 construct coherence, the nerve, its Kan fillers and actual
homotopy groups. Layer 2 develops maps, finite Postnikov stages and the
Whitehead operation. These are reusable generic constructions, not
structures assuming the desired homotopy groups as fields.

## Conventions

A bicategorical group means a monoidal bigroupoid: its hom-categories are
groupoids, every 1-cell is an equivalence, and every object has a left and
right tensor quasi-inverse. In ENO terminology this is a categorical
2-group; its one-object suspension is a 3-groupoid. An ordinary
categorical group only yields a 2-type. Do not identify either with a
strict 3-group whose associativity/interchange would erase genuine data.

Use Mathlib Bicategory, functors, natural isomorphisms, SSet and
SSet.toTop for the corresponding existing notions. Build the missing
monoidal-bicategory structure as actual data and equations on a native
bicategory. Objects and all cell levels are small in specified universes;
ULift transports are coherent. No arbitrary collection of all large
categories is asserted small. Realizations are Hausdorff CW spaces with
the compactly generated product convention of AlgebraicTopology.

The geometric nerve has oriented edges Fᵢⱼ:Fⱼ→Fᵢ in the suspension.
For a monoidal bigroupoid a triangle is a 1-cell xᵢⱼ⊗xⱼₖ→xᵢₖ,
a tetrahedron is a 2-cell between its two associated triangle products,
and each four-simplex imposes the five-tetrahedron coherence equation.
Units and degeneracies include unitors. Fix composition orders before
comparing native Kan and cubical products: the supplied degree-one
comparison lands in the opposite fundamental group. A monoid-equivalence
adapter, not an unsupported identification of products, handles this.

## Layer 0: monoidal bigroupoids and unitary representations

### 0.1 Coherent tensor on a native bicategory

Construct a tensor pseudofunctor, its identity/composition comparison
2-isomorphisms, unit object, associator and unitors as pseudonatural
equivalences, invertible pentagonator and unit modifications. State and
prove the pseudofunctor, pseudonaturality, modification and monoidal
bicategory axioms with all whiskerings, including coherence on five
objects and the unit coherence. Define monoidal homomorphisms,
transformations and modifications and their identities/composition.
Use the one-object suspension tricategory to pin this complete data:
its hom-bicategory is the input, horizontal composition is tensor and
its associativity/unit coherence is exactly the stated modifications.
Construct the suspension and inverse extraction with comparisons.
Sources: Cegarra–Heredia Sections 1 and 3.6, monoidal suspension and
tricategory conventions; ENO Section 2.2. This is an explicit definition target, not
permission to omit pentagonator axioms behind an empty Prop field.

*Needs:* Mathlib CategoryTheory.Bicategory, pseudofunctors, groupoids and
natural isomorphisms; Tau Ceti native bicategorical composition APIs.

### 0.2 Invertibility, transport and normalization

Define tensor quasi-inverses and adjoint equivalence data for 1-cells.
Prove stability under tensor, composition and coherent conjugation;
construct opposite equivalences and comparison maps. On a monoidal
bigroupoid prove both tensor translations are biequivalences. Normalize
unit data by a monoidal biequivalence, retaining its tensor comparison,
unit comparison and modifications, and prove independence of chosen
quasi-inverses up to the specified invertible higher comparisons.
Produce the ordinary group case with discrete hom-categories and the
one-object/one-1-cell case from an abelian group of 2-automorphisms.

*Needs:* §0.1; Mathlib equivalences, groupoids and group inverses.

### 0.3 Unitary representations of finite ordinals

For each [n], define the unitary representations into the suspension,
with vertices, edges, triangles and tetrahedra and Cegarra–Heredia
Section 1.1 CR1/CR2 coherence. Normalization makes identity arrows go to
identity cells and forces their comparison cells to be the stated unit
comparisons; it does not make general associators identities. Define
restriction along every monotone map, including repeated indices, and
prove functoriality. Export complete degree 0–4 descriptions. In degree
4 two pastings of the five tetrahedral 2-cells agree, with the input
pentagonator; it is a constraint, not a free new 3-cell.

*Needs:* §§0.1–0.2; Mathlib SimplexCategory and finite ordered sets.

## Layer 1: geometric nerve and homotopy groups

### 1.1 The actual geometric nerve

Define N(B) as the native simplicial set of §0.3 representations.
Prove all face/degeneracy identities and functoriality for normalized
monoidal homomorphisms. Prove its reduced one-vertex property and
4-coskeletality: a compatible boundary in degree 4 has at most one filler,
and every compatible full boundary in degree at least 5 has a unique
filler. Degree-4 existence is the coherence constraint. Compare with
Cegarra–Heredia geometric nerve and ENO Section 7.1's representative
model using explicit coherent representative choices and maps, not by
quotienting every cell level independently.

*Needs:* §0.3; Mathlib SSet, boundaries, skeleton and coskeleton.

### 1.2 Kan fillers and the 3-type property

For a bicategorical group construct all horns of N(B). Dimensions 1–3
use tensor inverses, inverse 1-equivalences and inverse 2-cells, with
the whiskering comparisons of §0.2; dimension 4 uses the missing
coherence face; higher dimensions use §1.1. Prove the native Kan
instance and πₙ(N(B),*)=0 for n≥4. Do not deduce this merely from the
word 4-coskeletal: the low-dimensional uniqueness and coherence are
part of the truncation proof. For the ordinary discrete group example,
compare N(B) with the group bar nerve, preserving its ordered edge.
Source: Cegarra–Heredia Section 4, bicategorical groups and homotopy
3-types; ENO Section 7.1.

*Needs:* §§0.2, 1.1; Tau Ceti SSet.KanComplex.π and horn APIs;
TauCetiRoadmap.StableHomotopyKTheory §§1.32–1.33.

### 1.3 Geometric realization and normalized π₁–π₃

Define BB=|N(B)| with its distinguished vertex and supplied CW structure.
Compare Kan and realized homotopy groups through the native realization
unit. Construct group isomorphisms π₁BB≅π₀(B),
π₂BB≅{equivalence classes of 1-autoequivalences of the unit}, and
π₃BB≅Aut₂(id_unit). The first multiplication is tensor, the second is
composition, and the third is vertical composition. Prove the last two
groups abelian by coherent Eckmann–Hilton. Prove connectedness and
vanishing of realized πₙ for n≥4. Record the ordered-edge/opposite-group
adapter on π₁. Transport all maps and comparisons along monoidal
biequivalences, which induce based homotopy equivalences.

*Needs:* §§1.1–1.2; TauCetiRoadmap.AlgebraicTopology §§4.7, 8.2, 8.5;
TauCetiRoadmap.AlgebraicTopology §8.8c;
Mathlib FundamentalGroup and HomotopyGroup.

**Checks.** A discrete group has π₁=G and π₂=π₃=0. For one object,
only its identity 1-cell and abelian 2-automorphisms A, the realization
has π₃=A and π₁=π₂=0, and compares to K(A,3). A 2-type model cannot
pass this second test when A≠0.

### 1.4 Fundamental-group actions and lower truncations

Construct conjugation of 1-autoequivalences of the unit and of their
2-automorphisms by a tensor-invertible object, with unit/associator
comparisons. Prove that these induce the native π₁-actions on π₂ and
π₃ under §1.3. Quotient top-dimensional isomorphic cells to construct
categorical-group and ordinary-group truncations. Their realized maps
induce the identity on the retained π-groups and erase only higher
groups. Identify the ordinary truncation with Bπ₁ and prove naturality.
Define the resulting local coefficient systems on BB as native
LocalCoefficientSystem ℤ, with the coefficient group written additively.

*Needs:* §§0.2, 1.3; TauCetiRoadmap.ClassifyingSpaces §§1.1–1.3, 2.3;
Tau Ceti homotopyGroupMulAction, basepoint transport and local systems.

## Layer 2: based mapping, Postnikov and the Whitehead operation

### 2.1 Maps from a group bar and relative homotopies

For a discrete group G, extract from a simplicial map BG→N(B) the
objects b_g, multiplication equivalences m_g,h and associating 2-cells,
with normalized units and the five-face equation. Construct the inverse
simplicial map from exactly these coherent data. Build the corresponding
comparison of transformations with simplicial homotopies relative to
the single vertex, allowing finite concatenations of elementary
simplicial homotopies; compare their quotient with based continuous
homotopy classes |BG|→BB. Prove naturality in group homomorphisms and
normalized monoidal homomorphisms. A continuous map is not literally a
simplicial map: use the Kan/realization comparison on mapping classes
from the realized cofibrant simplicial source, and transport the bar
source to the supplied native BG.

*Needs:* §§0.3, 1.2–1.4; TauCetiRoadmap.StableHomotopyKTheory §§1.3,
1.10, 1.30, 1.32; TauCetiRoadmap.AlgebraicTopology §§4.7, 8.2;
Mathlib simplicial homotopies and ContinuousMap.Homotopy.

### 2.2 Finite Postnikov stages with local systems

For BB construct actual two-stage and three-stage Postnikov maps
BB→P₂BB→P₁BB=Bπ₁BB, as Kan simplicial truncations and their realized
Serre-fibration replacements. Prove the retained homotopy groups and
fibres K(π₂,2), K(π₃,3). The first k-invariant is a class of
H³(Bπ₁;π₂) with its π₁-action; the second is a class of H⁴(P₂;π₃)
with its transported action, not generally a class on Bπ₁ alone.
Construct their cellular representatives, and compare pullback lifting
obstructions and difference cochains with AlgebraicTopology's existing
twisted obstruction target. For a fixed lower lift, identify relative
lift classes as torsors over the corresponding relative H² and H³,
with normalized coboundary equivalences. Keep the chosen lower lift
and its homotopies fixed when asserting a torsor; quotienting by all
self-homotopies of that lift can produce an orbit set instead.

*Needs:* §§1.3–1.4, 2.1; TauCetiRoadmap.AlgebraicTopology §§5.5,
8.8c, 8.9, 8.10; TauCetiRoadmap.StableHomotopyKTheory §§2.3–2.5;
TauCetiRoadmap.ClassifyingSpaces §2.3.

### 2.3 Double loops, braiding and the Hopf quadratic operation

Construct the fundamental groupoid of Ω²BB with its braided monoidal
structure by explicit interchange paths and their hexagon homotopies.
Compare it with the groupoid of autoequivalences of the unit in B;
composition and interchange supply its braiding. Fix an oriented Hopf
map η:S³→S² of Hopf invariant +1, and prove that precomposition with
η gives W:π₂BB→π₃BB, satisfying W(nx)=n²W(x) and
W(x+y)−W(x)−W(y)=[x,y]. Normalize the Whitehead bracket by the
oriented attaching map of the top cell of S²×S². Prove that W is the
self-braiding automorphism under the unit-endomorphism comparison. Source:
ENO Section 7.3, Proposition 7.6 and its double-loop argument. This
comparison includes the actual Hopf orientation, not a choice of an
unspecified generator of π₃S².

*Needs:* §§1.3–1.4; TauCetiRoadmap.AlgebraicTopology §§4.9, 8.1,
8.2, 8.6; Mathlib path homotopies and products.

**Checks.** W(−x)=W(x), whereas an additive replacement generally
fails. Its polarization is bilinear and symmetric in degree two.
For the normalized Hopf generator on S², W(n)=n² and [1,1]=2;
S² itself is not asserted a 3-type.

## Worked examples

The discrete group, K(A,3) and ordinary categorical-group cases are
constructed in the layers, with actual realization maps. A braided
categorical group gives a simply connected 3-type by double suspension;
its quadratic self-braiding is retained even when its polarization is
trivial. Prove this specialization using the same nerve and unit
endomorphism comparison, not a separate declaration of homotopy groups.

## Scope and ownership

This roadmap owns monoidal bigroupoid coherence, its geometric nerve,
3-type and mapping comparisons, the finite non-simple Postnikov bridge
and its Whitehead comparison. It consumes, rather than respecifies,
ordinary group nerves, the categorical-group invariants and crossed-module
classification of GrCategoriesAndCrossedModules, CW realization, Eilenberg–Mac Lane spaces and
cellular twisted obstruction theory. It does not classify all higher
n-groupoids, construct arbitrary spectra or a general field theory.
Fusion-specific coefficient identifications and extension assembly
belong to BrauerPicardHomotopyAndExtensionClassification.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Consume native Bicategory/hom-category structure, groupoids, functors,
SimplexCategory, SSet, horn/boundary and simplicial mapping APIs. Consume
native Kan π, realization unit and Kan/cubical comparison, fundamental
and cubical homotopy groups, relative homotopy, basepoint transport,
homotopyGroupMulAction and LocalCoefficientSystem ℤ. Missing monoidal
bicategory and nerve coherence is constructed in Layer 0, not assumed.

### From TauCetiRoadmap.AlgebraicTopology

Sections 4.7 and 4.9 provide realization CW structure and compactly
generated products; 5.5 provides relative-CW Serre homotopy lifting;
8.1–8.2, 8.5–8.6 supply homotopy and orientation comparisons;
8.8c supplies functorial abelian K(A,n), 8.9 twisted obstruction,
difference and realization cochains, and 8.10 representability.

### From TauCetiRoadmap.StableHomotopyKTheory

Sections 1.3, 1.10, 1.30, 1.32–1.33 supply ordinary bar nerves,
realization, transformation homotopies and comparison with native BG.
Sections 2.3–2.5 supply realized fibration replacements, homotopy fibres
and their long exact sequences. Its principal/abelian Postnikov target
is not substituted for the nontrivial-action target here.

### From TauCetiRoadmap.ClassifyingSpaces

Sections 1.1–1.3 and 2.3 supply actual native group classifying spaces,
pointed comparisons, monodromy systems and group/twisted-cohomology
comparisons, including the coefficient transport maps.

## References

- A. M. Cegarra and B. A. Heredia, *Geometric Realizations of Tricategories*,
  arXiv:1203.3664v2, Sections 1, 3.6–3.7 and 4: unitary representations CR1–CR5,
  the geometric nerve, monoidal suspensions and bicategorical groups.
- P. Etingof, D. Nikshych and V. Ostrik, *Fusion categories and homotopy
  theory*, arXiv:0909.3140v2, Sections 2.2 and 7.1–7.3.
