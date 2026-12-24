# Roadmap: higher-groupoid classifying spaces

**Summary.** This roadmap supplies
BrauerPicardHomotopyAndExtensionClassification, which classifies
extensions of a fusion category graded by a finite group G by based
homotopy classes of maps from BG to the Brauer–Picard classifying
3-type, with obstructions O₃ and O₄. Construct the geometric nerve and
classifying space of a bicategorical group, a monoidal bigroupoid in
which every object is tensor-invertible. The headline theorems: the nerve is a 4-coskeletal
Kan complex with one vertex, and its realization BB is a connected
homotopy 3-type with π₁BB the group of equivalence classes of objects,
π₂BB the group of isomorphism classes of autoequivalences of the unit
object and π₃BB the group of automorphisms of the identity 1-cell of the
unit; for a discrete group G, based homotopy classes of maps BG→BB
correspond to coherent G-labelled data in B; the Postnikov stages of BB
have k-invariants in H³(Bπ₁;π₂) and H⁴(P₂BB;π₃) with local
coefficients, and lifts along a stage over a fixed lower map are either
absent or a torsor under the corresponding twisted cohomology group; and
precomposition with the Hopf map is a quadratic operation π₂BB→π₃BB
whose polarization is the Whitehead bracket and which equals the
self-braiding of autoequivalences of the unit.

AlgebraicTopology supplies simplicial realization, homotopy groups,
Eilenberg–Mac Lane spaces and twisted cellular obstruction theory.
StableHomotopyKTheory supplies the ordinary groupoid nerve, its bar
comparison and Postnikov sections; ClassifyingSpaces supplies native
group classifying spaces and group-cohomology comparisons. FourManifolds
supplies the Hopf invariant, the Hopf class η and the Whitehead product
on π₂. The Brauer–Picard homotopy roadmap applies these constructions to
its concrete bimodule bigroupoids.

Layers 0 and 1 construct coherence, the nerve, its Kan fillers and actual
homotopy groups. Layer 2 develops maps, finite Postnikov stages and the
Whitehead operation. These are reusable generic constructions, not
structures assuming the desired homotopy groups as fields.

## Conventions

A monoidal bigroupoid is a monoidal bicategory whose hom-categories are
groupoids and whose 1-cells are all equivalences; objects need not be
tensor-invertible. A bicategorical group is a monoidal bigroupoid in
which every object has a left and right tensor quasi-inverse. In ENO terminology this is a categorical
2-group; its one-object suspension is a 3-groupoid. An ordinary
categorical group only yields a 2-type. Do not identify either with a
strict 3-group whose associativity/interchange would erase genuine data.

Use Mathlib's `CategoryTheory.Bicategory`, `CategoryTheory.Pseudofunctor`,
natural isomorphisms, `SSet` and `SSet.toTop` for the corresponding
existing notions. Build the missing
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
Sources: Cegarra–Heredia §4.6, the monoidal bicategory
(B,⊗,I,a,l,r,π,μ,λ,ρ) as the one-object tricategory Σ(B,⊗), with §4.7
for the suspension of a braided monoidal category; ENO §2.2. This is an
explicit definition target, not permission to omit pentagonator axioms
behind an empty Prop field.

*Needs:* Mathlib `CategoryTheory.Bicategory`,
`CategoryTheory.Pseudofunctor`, groupoids and natural isomorphisms; Tau
Ceti native bicategorical composition APIs.

### 0.2 Invertibility, transport and normalization

Define tensor quasi-inverses and adjoint equivalence data for 1-cells.
Prove stability under tensor, composition and coherent conjugation;
construct opposite equivalences and comparison maps. On a bicategorical
group prove both tensor translations are biequivalences. Normalize
unit data by a monoidal biequivalence, retaining its tensor comparison,
unit comparison and modifications, and prove independence of chosen
quasi-inverses up to the specified invertible higher comparisons.
Call a monoidal homomorphism H=(H,χ,ι,…) between bicategorical groups
normalized when H(I)=I′, ι is an identity, H(r•_x)∘χ_(x,I)=r′•_(Hx) and
H(l_x)∘χ_(I,x)=l′_(Hx) for every object x, and its unit modifications
are the canonical coherence cells. These are exactly the equations under
which the push-forward of Cegarra–Heredia Lemma 2.6.1(i) sends unitary
representations of §0.3 to unitary ones. Prove that every monoidal
homomorphism between bicategorical groups is connected by a specified
invertible monoidal transformation to a normalized one, and that this
replacement is unique up to a specified invertible modification.

Construct the specializations used as inputs elsewhere. A discrete group
gives the bicategorical group with discrete hom-categories. An abelian
group A of 2-automorphisms gives the one-object, one-1-cell case.
A categorical group, a Mathlib monoidal groupoid in which every object
has a tensor inverse, gives the bicategorical group whose only 2-cells
are identities (ENO §2.2: a categorical (n−1)-group is a categorical
n-group with identity n-morphisms; Cegarra–Heredia §4.6, a monoidal
category regarded as a bicategory with identity 2-cells). A braided
categorical group gives the one-object bicategorical group whose
1-cells are its objects, with tensor of 1-cells induced by the braiding
(Cegarra–Heredia §4.7). Prove that these constructions are functorial
in monoidal, respectively braided monoidal, functors.

*Needs:* §0.1; Mathlib equivalences, groupoids, group inverses,
`CategoryTheory.MonoidalCategory` and `CategoryTheory.BraidedCategory`.

### 0.3 Unitary representations of finite ordinals

For each [n], define the unitary representations into the suspension,
with vertices, edges, triangles and tetrahedra and the coherence
conditions (CR1) and (CR2) of Cegarra–Heredia Definition 2.1.1 (§2.1),
unitary in the sense F_(a,1)=r• and F_(1,a)=l on identity arrows, with
the convention r•_I=l_I of Cegarra–Heredia §1.2;
their (CR3)–(CR5) for transformations are in §2.3. Normalization makes
identity arrows go to identity cells and forces their comparison cells
to be the stated unit comparisons; it does not make general associators
identities. Define restriction along every monotone map, including
repeated indices, and prove functoriality. Export complete degree 0–4
descriptions. In degree 4 two pastings of the five tetrahedral 2-cells
agree, with the input pentagonator; it is a constraint, not a free new
3-cell.

*Needs:* §§0.1–0.2; Mathlib `SimplexCategory` and finite ordered sets.

## Layer 1: geometric nerve and homotopy groups

### 1.1 The actual geometric nerve

Define N(B) as the native simplicial set of §0.3 representations.
Prove all face/degeneracy identities. Prove that a normalized monoidal
homomorphism induces a simplicial map by push-forward of unitary
representations, that the identity induces the identity, and that for
composable normalized H and H′ a specified simplicial homotopy relative
to the vertex joins N(H′)∘N(H) and N(H′H), built from the composition
constraint of H′ (Cegarra–Heredia Lemma 2.6.1(ii)). Strict
functoriality is not claimed: the two composites differ by that
constraint and an associator. Prove that an invertible monoidal transformation
between normalized homomorphisms induces a simplicial homotopy between
the induced maps of nerves, relative to the single vertex. Prove its
reduced one-vertex property and 4-coskeletality: a compatible boundary
in degree 4 has at most one filler, and every compatible full boundary
in degree at least 5 has a unique filler. Degree-4 existence is the
coherence constraint. Compare with the Cegarra–Heredia geometric nerve
(Definition 5.1.1, with the coskeletality statement after it, and §5.6
for monoidal bicategories) and ENO §7.1's representative model using
explicit coherent representative choices and maps, not by quotienting
every cell level independently.

*Needs:* §0.3; Mathlib `SSet`, boundaries, skeleton and coskeleton.

### 1.2 Kan fillers and the 3-type property

For a bicategorical group construct all horns of N(B). Dimensions 1–3
use tensor inverses, inverse 1-equivalences and inverse 2-cells, with
the whiskering comparisons of §0.2; dimension 4 uses the missing
coherence face; dimension 5 uses that the five given coherence
equations imply the sixth, the 2-cells being invertible; dimensions at
least 6 use the unique fillers of §1.1. Prove the native Kan
instance and πₙ(N(B),*)=0 for n≥4. Do not deduce this merely from the
word 4-coskeletal: the low-dimensional uniqueness and coherence are
part of the truncation proof. For the ordinary discrete group example,
compare N(B) with the group bar nerve, preserving its ordered edge.
Source: Cegarra–Heredia §5.7, where the geometric nerve of a monoidal
bicategory is a 4-coskeletal reduced Kan complex exactly for
bicategorical groups; ENO §7.1.

*Needs:* §§0.2, 1.1; Tau Ceti `SSet.KanComplex.π` and horn APIs;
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
biequivalences: a monoidal homomorphism induces a based map of
realizations through its normalized replacement of §0.2, independent
of the replacement up to based homotopy by §1.1, and a monoidal
biequivalence induces a based homotopy equivalence. Source:
Cegarra–Heredia §5.7 for the three groups and their operations, and
Theorems 4.2.2–4.2.4 with Theorems 5.3.1 and 5.6.1 for the functoriality
and homotopy invariance of the classifying space; ENO §7.1 for the
general pattern of the homotopy groups.

*Needs:* §§0.2, 1.1–1.2; TauCetiRoadmap.AlgebraicTopology §§4.7, 8.2, 8.5;
TauCetiRoadmap.AlgebraicTopology §8.8c;
Mathlib `FundamentalGroup` and `HomotopyGroup`.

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
`TauCeti.LocalCoefficientSystem ℤ`, with the coefficient group written
additively.

For a categorical group C, regarded as a bicategorical group by §0.2,
prove that π₃ of its realization vanishes, so that it is a 2-type with
π₁ the group of isomorphism classes of objects of C, π₂ the group of
automorphisms of the unit object and π₁ acting on π₂ by conjugation,
and that its categorical-group truncation is equivalent to C by a
specified monoidal equivalence. Prove naturality in monoidal functors.
Source: ENO §2.2 and §7.1.

*Needs:* §§0.2, 1.3; TauCetiRoadmap.ClassifyingSpaces §§1.1–1.3, 2.3;
Tau Ceti `TauCeti.homotopyGroupMulAction`, basepoint transport and
local systems.

## Layer 2: based mapping, Postnikov and the Whitehead operation

### 2.1 Maps from a group bar and relative homotopies

For a discrete group G, extract from a simplicial map BG→N(B) the
objects b_g, multiplication equivalences m_g,h and associating 2-cells,
with normalized units and the five-face equation. Construct the inverse
simplicial map from exactly these coherent data. Build the corresponding
comparison of transformations with simplicial homotopies relative to
the single vertex, allowing finite concatenations of elementary
simplicial homotopies; compare their quotient with based continuous
homotopy classes |BG|→BB. Prove naturality in group homomorphisms and,
up to the based homotopies of §1.1, in normalized monoidal homomorphisms. A continuous map is not literally a
simplicial map: use the Kan/realization comparison on mapping classes
from the realized cofibrant simplicial source, and transport the bar
source to the supplied native BG. Source: ENO Theorem 7.7 and Steps 1–5
of its proof in §7.4, where simplicial maps from BG into the Kan model of
§7.1 are read off skeleton by skeleton.

*Needs:* §§0.3, 1.2–1.4; TauCetiRoadmap.StableHomotopyKTheory §§1.3,
1.10, 1.30, 1.32; TauCetiRoadmap.AlgebraicTopology §§4.7, 8.2;
Mathlib simplicial homotopies and `ContinuousMap.Homotopy`.

### 2.2 Finite Postnikov stages with local systems

For BB construct actual two-stage and three-stage Postnikov maps
BB→P₂BB→P₁BB=Bπ₁BB, as Kan simplicial truncations and their realized
Serre-fibration replacements. Prove that BB→P₂BB→P₁BB are Postnikov
sections in the sense of StableHomotopyKTheory §3.18 (isomorphisms on πᵢ
for i at most the stage and vanishing above it, with compatible bonding
maps); what this section adds is the explicit simplicial model and the
k-invariants with local coefficients. Prove the retained homotopy groups
and fibres K(π₂,2), K(π₃,3). The first k-invariant k₃ is a class of
H³(Bπ₁;π₂) with its π₁-action; the second k₄ is a class of H⁴(P₂;π₃)
with its transported action, not generally a class on Bπ₁ alone.
Construct their cellular representatives, and compare pullback lifting
obstructions and difference cochains with AlgebraicTopology §8.9's
twisted obstruction target.

State the lifting classification with its data. Let (X,x₀) be a pointed
CW complex, n∈{2,3} with P₃BB=BB, and f:X→Pₙ₋₁BB a based map. Write f*πₙ for the local system of §1.4 pulled back along f. The
set of lifts of f to PₙBB, up to homotopy over f and relative to x₀, is
empty when f*kₙ₊₁≠0 in Hⁿ⁺¹(X,x₀;f*πₙ). When f*kₙ₊₁=0 a lift exists,
and for any chosen lift g the difference class d(g,−) is a bijection
from this set onto Hⁿ(X,x₀;f*πₙ), making it a torsor under that group
by the normalized difference-cochain construction. Keep f and its homotopies fixed when asserting a torsor;
quotienting by all self-homotopies of f can produce an orbit set
instead. This classification is this roadmap's target, derived from
AlgebraicTopology §8.9 applied to the fibration PₙBB→Pₙ₋₁BB, whose fibre
K(πₙ,n) has a single nonzero homotopy group: the obstruction cocycle of
§8.9 is identified with the cellular representative of f*kₙ₊₁, and the
difference cochains of §8.9 on X and on X×[0,1] relative to
X×{0,1}∪{x₀}×[0,1] give transitivity and freeness. Source for the shape of
the k-invariants: Cegarra–Heredia §5.7, the minimal complex
K(π₃,3)×_t(K(π₂,2)×_h K(π₁,1)) with h∈Z³(π₁,π₂) and
t∈Z⁴(K(π₂,2)×_h K(π₁,1),π₃).

*Needs:* §§1.3–1.4, 2.1; TauCetiRoadmap.AlgebraicTopology §§5.5,
8.8c, 8.9, 8.10; TauCetiRoadmap.StableHomotopyKTheory §§2.3–2.5, 3.18;
TauCetiRoadmap.ClassifyingSpaces §2.3.

**Checks.** Take π₁=π₂=ℤ/m with m≥2, trivial action and k₃ a generator
of H³(Bℤ/m;ℤ/m)=ℤ/m. The identity of Bπ₁=P₁ has no lift to P₂, and the
empty set is not a torsor under H²(Bℤ/m;ℤ/m)=ℤ/m; with k₃=0 the lifts
of the identity form a torsor under ℤ/m.

### 2.3 Double loops, braiding and the Hopf quadratic operation

Construct the fundamental groupoid of Ω²BB with its braided monoidal
structure by explicit interchange paths and their hexagon homotopies.
Compare it with the groupoid of autoequivalences of the unit in B;
composition and interchange supply its braiding. Take the Hopf
invariant `TauCeti.hopfInvariant`, the class η∈π₃(S²) with H(η)=+1 and
the Whitehead product [α,β] of α,β∈π₂, normalized by the top-cell
attaching map of the product-oriented S²×S², from FourManifolds §2.2,
with η the class of AlgebraicTopology §8.16's Hopf projection. For an
arbitrary pointed space X define W:π₂X→π₃X as precomposition with η,
and prove W(nx)=n²W(x) and W(x+y)−W(x)−W(y)=[x,y]. For X=BB prove that
W is the self-braiding automorphism under the unit-endomorphism
comparison. For the bicategorical group of a braided categorical group
(§0.2), prove that π₁=0, that π₂ and π₃ are the groups of isomorphism
classes of objects and of automorphisms of the unit, and that W is its
self-braiding c_x,x, retained even when the polarization is trivial.
Source: ENO §7.3, Proposition 7.6 and its double-loop argument.

*Needs:* §§0.2, 1.3–1.4; FourManifolds §2.2;
TauCetiRoadmap.AlgebraicTopology §§4.9, 8.1, 8.2, 8.6, 8.16; Mathlib path
homotopies and products.

**Checks.** W(−x)=W(x), whereas an additive replacement generally
fails. Its polarization is bilinear and symmetric in degree two.
For the Hopf generator on S², W(n)=n²η and [ι,ι]=2η;
S² itself is not asserted a 3-type. For the braided categorical group
with objects ℤ/2, unit automorphisms {±1} and c_1,1=−1, W(1)=−1 while
[1,1]=c_1,1·c_1,1=1, so the quadratic operation is detected where its
polarization vanishes.

## Worked examples

The discrete group and K(A,3) cases are the Checks of §1.3. The ordinary
categorical-group case is the bicategorical group with identity 2-cells
of §0.2, and §1.4 proves its realization is a 2-type with the expected
π₁, π₂ and action. A braided categorical group gives a simply connected
3-type through the one-object bicategorical group of §0.2; §2.3 computes
its homotopy groups and identifies its quadratic operation with the
self-braiding, using the same nerve and unit-endomorphism comparison,
not a separate declaration of homotopy groups.

## Scope and ownership

This roadmap owns weak monoidal bicategory and monoidal bigroupoid
coherence on an arbitrary native bicategory, the geometric nerve, the
3-type and mapping comparisons, the finite non-simple Postnikov bridge
and its Whitehead comparison. It consumes, rather than respecifies,
ordinary group nerves, CW realization, Eilenberg–Mac Lane spaces,
Postnikov sections, cellular twisted obstruction theory, and the Hopf
invariant and Whitehead product on π₂ of FourManifolds §2.2. Categorical
groups enter as Mathlib monoidal groupoids through §0.2; no Gr-category
cohomological classification is used. Foams Layer 3 owns semistrict
monoidal 2-categories, Gray monoids on a `Bicategory.Strict`; the weak
monoidal bicategories of §0.1, on an arbitrary bicategory, are a
different object owned here. It does not classify all higher
n-groupoids, construct arbitrary spectra or a general field theory.
Fusion-specific coefficient identifications and extension assembly
belong to BrauerPicardHomotopyAndExtensionClassification.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Consume native `CategoryTheory.Bicategory`, `CategoryTheory.Pseudofunctor`,
hom-category structure, groupoids, functors, `SimplexCategory`, `SSet`,
horn/boundary and simplicial mapping APIs. Consume native Kan
`SSet.KanComplex.π`, realization unit and Kan/cubical comparison,
fundamental and cubical homotopy groups, relative homotopy, basepoint
transport, `TauCeti.homotopyGroupMulAction`,
`TauCeti.LocalCoefficientSystem ℤ` and the Hopf invariant
`TauCeti.hopfInvariant`. Missing monoidal bicategory and nerve
coherence is constructed in Layer 0, not assumed.

### From TauCetiRoadmap.AlgebraicTopology

Sections 4.7 and 4.9 provide realization CW structure and compactly
generated products; 5.5 provides relative-CW Serre homotopy lifting;
8.1–8.2, 8.5–8.6 supply homotopy and orientation comparisons;
8.8c supplies functorial abelian K(A,n), 8.9 twisted obstruction,
difference and realization cochains, 8.10 representability, and 8.16
the Hopf projection S³→S².

### From TauCetiRoadmap.StableHomotopyKTheory

Sections 1.3, 1.10, 1.30, 1.32–1.33 supply ordinary bar nerves,
realization, transformation homotopies and comparison with native BG.
Sections 2.3–2.5 supply realized fibration replacements, homotopy fibres
and their long exact sequences. Section 3.18 supplies Postnikov sections
of a connected CW complex and their bonding maps; its principal/abelian
setting is not substituted for the nontrivial-action k-invariants here.

### From TauCetiRoadmap.ClassifyingSpaces

Sections 1.1–1.3 and 2.3 supply actual native group classifying spaces,
pointed comparisons, monodromy systems and group/twisted-cohomology
comparisons, including the coefficient transport maps.

### From FourManifolds

Section 2.2 supplies the Hopf invariant H(f) of a map S³→S² by the cup
square in its mapping cone, the class η of AlgebraicTopology §8.16's
Hopf projection with H(η)=+1, the Whitehead product on π₂ normalized by
the top-cell attaching map of the product-oriented S²×S², and the
relation [ι,ι]=2η.

## References

- A. M. Cegarra and B. A. Heredia, *Geometric Realizations of Tricategories*,
  arXiv:1203.3664v2, published as *Comparing geometric realizations of
  tricategories*, Algebr. Geom. Topol. 14 (2014), 1997–2064, numbered as
  in arXiv v2, Sections 2, 4.6–4.7 and 5: unitary representations
  with (CR1)–(CR5) (Definition 2.1.1, §2.3), functoriality and homotopy
  invariance of the classifying space (Theorems 4.2.2–4.2.4), monoidal
  and braided suspensions (§§4.6–4.7), the geometric nerve (Definition
  5.1.1, Theorems 5.3.1 and 5.6.1) and bicategorical groups (§5.7).
- P. Etingof, D. Nikshych and V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273; numbered as in
  arXiv:0909.3140v2, Sections 2.2 and 7.1–7.4 (Theorem 7.7 and
  Proposition 7.6).
