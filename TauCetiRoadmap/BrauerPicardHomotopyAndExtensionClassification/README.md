# Roadmap: Brauer–Picard homotopy and extension classification

**Summary.** Construct the Brauer–Picard classifying 3-type of a fusion
category over an algebraically closed field of characteristic zero.
Identify its homotopy groups with the Brauer–Picard group, invertible
central objects and the multiplicative field group, and identify its
Whitehead quadratic operation with central self-braiding. For a finite
group, classify extensions with a chosen neutral-component equivalence
by based homotopy classes of maps from its classifying space. Prove that
the skeletal lifting obstructions are the existing algebraic O₃ and O₄
classes. For fixed c, admissible products modulo fixed-component gauge
form an H²(G,Inv(Z(C))) torsor when O₃(c)=1 and are empty otherwise.
For fixed c, admissible product system M and identified lower lift,
coherent associators modulo fixed-product gauge form an H³(G,kˣ)
torsor when O₄(c,M)=1 and are empty otherwise. Construct the parallel
Picard classification of
faithful braided crossed extensions and the two-type classification of
tensor actions.

FusionExtensionsAndBrauerPicard supplies the Brauer–Picard and Picard
categorical 2-groups, their unit-endomorphism identifications, centre
transport, extension assembly and extraction, change of marking, the
crossed braiding and the algebraic O₃/O₄ calculations; this roadmap adds
their monoidal-bigroupoid coherence and classifying spaces.
TensorMoritaAndCentres supplies actual balanced tensor products, equivalences and their
coherence. HigherGroupoidClassifyingSpaces supplies the geometric nerve
and its homotopy and mapping comparisons; ClassifyingSpaces and
CohomologyOfGroups supply the native bar and coefficient comparisons.

Layer 0 gives the concrete categorical 2-groups their monoidal-bigroupoid
coherence. Layer 1 constructs
and calculates their classifying spaces. Layer 2 assembles extensions
from skeletal maps and compares both obstruction theories. Layer 3
applies the same machinery to actions, quasi-trivial and braided crossed
extensions and explicit controls.

## Conventions

Fix an algebraically closed field k with characteristic zero. Categories
are finite semisimple rigid k-linear tensor categories with simple unit;
module categories and all functors/transformations are finite semisimple
and k-linear. G is finite for extension assembly and crossed-extension
classification. The action-classification target allows any small
discrete G. There is no extension theorem for arbitrary nonsemisimple
finite tensor categories in this roadmap.

Write BrPic₂(C) for the categorical 2-group whose objects are invertible
C-bimodule categories, 1-cells are bimodule equivalences and 2-cells are
invertible module natural transformations. Its delooping BBrPic₂(C) is
a connected 3-type; BrPic(C) means the group of equivalence classes of
its objects. Pic₂(B) is the corresponding group for invertible modules
over braided B. Eq₁(C) and EqBr₁(B) instead have tensor/braided
autoequivalences as objects and tensor natural isomorphisms as arrows;
their deloopings are 2-types, with π₂=Aut⊗(Id), not Inv(Z(C)).
All these names distinguish objects of different categorical dimension.

A marked extension is a faithful G-graded fusion category E together
with a chosen tensor equivalence i:C≃E_e. Its equivalence is a graded
tensor equivalence F:E≃E′ with a specified tensor natural isomorphism
F_e∘i≅i′. G and its labels are fixed. Maps of classifying spaces and
homotopies in this classification preserve the distinguished vertex.
An unmarked extension forgets i, and requires a separate quotient by
neutral-component tensor autoequivalences. Free homotopy instead permits
all loops in BBrPic₂(C), hence all Morita autoequivalences; these are
not silently identified with tensor autoequivalences. ENO Section 7.4
writes homotopy classes without this Lean-level distinction: prove the
marked version and both change-of-marking formulas explicitly.

Inv(Z(C)) is the abelian group of isomorphism classes of tensor-invertible
central objects, not the collection of all objects or a mere existence
predicate. Cochains with values in kˣ use multiplication and identity 1;
when used as local systems over ℤ use Additive kˣ. Coefficients π₂ carry
the conjugation action through c:G→BrPic(C). The π₁-action on kˣ is
trivial because all bimodule equivalences and transformations are
k-linear. Pin the group/bar ordered-edge convention and the native
Kan-to-cubical opposite-group adapter.

## Layer 0: concrete categorical groups

### 0.1 The coherent Brauer–Picard bigroupoid

BrPic₂(C) is the categorical 2-group of invertible C-bimodule
categories constructed in FusionExtensionsAndBrauerPicard §0.2, with
the inverses of its §0.1. That section asks for the 2-group and its
truncations; the monoidal-bicategory coherence data are stated here.
Prove that BrPic₂(C) satisfies the monoidal-bigroupoid axioms of
HigherGroupoidClassifyingSpaces §0.1: balanced tensor as a
pseudofunctor, the regular bimodule as unit, the balanced associator and
unitors as pseudonatural equivalences, and the pentagonator and unit
modifications with their axioms, all by the balanced universal property
of TensorMoritaAndCentres §2.1 and its uniqueness on functors and
transformations. Prove that it is a bicategorical group in the sense of
HigherGroupoidClassifyingSpaces §0.2, with tensor quasi-inverses the
inverses of FusionExtensionsAndBrauerPicard §0.1. Use fixed universes
and coherent small models throughout. Source: ENO Definition 4.1 and
§4.1 (pp. 22–24 of arXiv v2).

*Needs:* TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§0.1–0.2;
TauCetiRoadmap.TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§0.1–0.2.

### 0.2 Unit endomorphisms and scalar automorphisms

FusionExtensionsAndBrauerPicard §0.2 identifies the bimodule
autoequivalences of the regular bimodule with invertible central objects
and the automorphisms of the identity bimodule equivalence with kˣ,
naturally under conjugation. Prove that these identifications are
compatible with the unit comparisons of the monoidal-bigroupoid
structure of §0.1, so that they compute the unit-endomorphism groupoid
of HigherGroupoidClassifyingSpaces §1.3. Identify the braiding on unit
endomorphisms supplied by tensor interchange (HigherGroupoidClassifyingSpaces
§2.3) with the native braiding of Z(C) of TensorMoritaAndCentres §3.1,
with the fixed orientation. Source: the proof of ENO Proposition 7.1
(p. 35) and the paragraph after Proposition 7.6 (pp. 36–37).

*Needs:* §0.1; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §0.2;
TauCetiRoadmap.TensorMoritaAndCentres §3.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.3.

### 0.3 Picard and autoequivalence variants

Pic₂(B) is the Picard categorical 2-group of invertible modules over
braided B, with its comparison to BrPic₂(B), constructed in
FusionExtensionsAndBrauerPicard §0.3. Prove, as in §0.1, that it is a
bicategorical group and that the comparison is a monoidal homomorphism
of HigherGroupoidClassifyingSpaces §0.1, and identify its unit
endomorphism groupoid with the invertible objects of B. Construct the
categorical groups Eq₁(C) and EqBr₁(B) of tensor, respectively braided,
autoequivalences under composition, the full categorical 2-subgroup
Out₂(C) of BrPic₂(C) on the quasi-trivial bimodules, those whose
underlying left module is regular, and the coherent map Eq₁(C)→Out₂(C)
by twisted regular bimodules, regarding the categorical groups as
bicategorical groups by HigherGroupoidClassifyingSpaces §0.2. Record its
effect on units and transformations. No equivalence Pic(B)≅Aut_br(B) is
asserted without nondegeneracy. Source: ENO §§4.3–4.6 and Remark 4.14
(pp. 25–26), §5.5 (p. 32) for the map from Eq to Out, and Remark 7.11.

*Needs:* §0.1; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§0.1–0.3;
TauCetiRoadmap.TensorMoritaAndCentres §2.1;
TauCetiRoadmap.TensorGroupActionsAndEquivariantization §0.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§0.1–0.2, 1.4.

## Layer 1: classifying spaces and their invariants

### 1.1 The actual Brauer–Picard 3-type

Apply the generic geometric nerve to BrPic₂(C), realize it and compare
its explicit degree 0–4 simplices with ENO Section 7.1. Prove
π₁BBrPic₂(C)≅BrPic(C), π₂BBrPic₂(C)≅Inv(Z(C)),
π₃BBrPic₂(C)≅kˣ, and πₙ=0 for n≥4. These are group isomorphisms
induced by the actual nerve and unit-endomorphism maps of Layer 0.
Construct coherent transport along a Morita equivalence C≃_Mor D,
inducing a based homotopy equivalence of their deloopings and the
corresponding centre/coefficient comparisons. Source: ENO Proposition 7.1
(p. 35).

*Needs:* §§0.1–0.2; TauCetiRoadmap.HigherGroupoidClassifyingSpaces
§§1.1–1.4; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §1.1.

### 1.2 Coefficient monodromy and Postnikov classes

Identify the π₁-action on π₂ with the centre transport along a bimodule
and on π₃ with the trivial action. For c:G→BrPic(C) construct the
actual pulled-back native local system with fibre Inv(Z(C)). Identify
its cellular/bar cochains and cohomology with the corresponding G-module
cochains and Hⁿ(G,Inv(Z(C))). Construct the finite Postnikov maps
P₃→P₂→P₁=BBrPic(C), κ₃∈H³(P₁;π₂) and
κ₄∈H⁴(P₂;kˣ), with their specified coefficient transports.
The second class is on P₂ and depends on the lower lift upon pullback;
it is not a single H⁴(BrPic(C),kˣ) class encoding every extension.
Cohomology with these coefficients is Mathlib's `groupCohomology`. These
statements are this roadmap's, derived from the cited sections of
HigherGroupoidClassifyingSpaces and ClassifyingSpaces; the shape of the
two classes is that of Cegarra–Heredia §5.7.

*Needs:* §1.1; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§1.4,
2.2; TauCetiRoadmap.ClassifyingSpaces §2.3;
TauCetiRoadmap.CohomologyOfGroups §6.1.

### 1.3 Whitehead half-square and central braiding

Under §1.1's π₂/π₃ identifications, prove
W([Z])=c_Z,Z∈kˣ for invertible central Z, and
[Z,Y]=c_Z,Y c_Y,Z. Here Z⊗Z is simple, so its self-braiding is a
scalar via the specified End(Z⊗Z)=k identification. Prove independence
of representatives and scalar identifications. The invertible objects of
Z(C) form a pointed braided category with q(Z)=c_Z,Z, so
ConcreteFusionCategories §2.1 supplies q(−a)=q(a) and
q(a+b)/(q(a)q(b))=c(a,b)c(b,a); W(−x)=W(x), W(nx)=W(x)^(n²) and
W(x+y)/(W(x)W(y))=[x,y] follow and are not proved again. Apply the same
statement to Pic₂(B), with Inv(B) and its braiding. Source: ENO
Proposition 7.6 (p. 36) and the paragraph after it (p. 37).

*Needs:* §§0.2–0.3, 1.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.3;
TauCetiRoadmap.ConcreteFusionCategories §2.1.

### 1.4 The Picard, outer and autoequivalence homotopy groups

Construct the actual nerve spaces of §0.3 and prove:
BPic₂(B) has π₁=Pic(B), π₂=Inv(B), π₃=kˣ and no higher groups;
BOut₂(C) has π₁=Out(C), π₂=Inv(Z(C)), π₃=kˣ and no higher groups;
BEq₁(C) has π₁=Eq(C), π₂=Aut⊗(Id_C) and no groups in degrees ≥3;
BEqBr₁(B) has π₁=EqBr(B), π₂=Aut⊗(Id_B) and no groups in degrees ≥3.
Record their coefficient actions and the actual maps between these
spaces. Source: ENO Propositions 7.2–7.5 (pp. 35–36); Proposition 7.2(iv)'s printed
Pic label is interpreted as the Out space of its hypothesis, and
Corollary 7.9(i)'s Eq(B) as Eq(C). These are explicit source typos, not
new mathematical hypotheses.

*Needs:* §§0.2–0.3, 1.1–1.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§1.3–1.4;
TauCetiRoadmap.StableHomotopyKTheory §§1.33–1.34.

## Layer 2: faithful extensions and obstruction comparison

### 2.1 Extension data from the skeleton of BG

For finite G construct the normalized correspondence between simplicial
maps BG→N(BrPic₂(C)) and invertible bimodules M_g,
M_e=C, product equivalences m_g,h:M_g⊠_C M_h≃M_gh,
and associator transformations α_g,h,l satisfying the pentagon and
unit equations. The 2-skeleton imposes the group homomorphism on
classes, the 3-skeleton carries α and the 4-skeleton imposes its
pentagon. Above degree 4 extensions are unique by coskeletality.
Retain all representatives, comparison 1-cells and 2-cells; quotient
only by the coherent transformations corresponding to based homotopy.
Source: ENO Theorem 7.7 and Steps 1–5 of its proof (pp. 37–38).

*Needs:* §1.1; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.1;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§2.1–2.2, 3.1.

### 2.2 Assembly and marked classification

FusionExtensionsAndBrauerPicard §§2.1 and 3.1 assemble E=⊕_g M_g
from component, product and associator data, with its unit constraints,
rigidity and neutral identification, and §3.2 extracts (c,M,α) from a
marked G-extension. Prove that, composed with §2.1's correspondence,
this assembly and extraction are inverse on objects, graded equivalences
and transformations, the latter corresponding to based homotopies.
Deduce a natural bijection between marked-extension equivalence classes
and based homotopy classes [BG,BBrPic₂(C)]_*; transport the source bar
to native Tau Ceti BG. Source: ENO Theorem 6.1 (p. 32) and Theorem 7.7
(p. 37), with the marking convention made explicit rather than
suppressed.

*Needs:* §2.1; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§2.1,
3.1–3.2; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.1;
TauCetiRoadmap.TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1.

### 2.3 O₃ and product torsors as skeletal lifts

For a fixed c compare the boundary class of each 3-simplex of BG with
the central autoequivalence defect of the two product functors.
Prove equality of the normalized cocycles, not just equivalence of their
vanishing predicates. Modification by a 2-cochain χ changes the defect
by +dχ under the additive local-system convention. For the
orientation of ENO §8.4, postcomposing the products by a central
2-cochain L changes the algebraic defect by (dL)⁻¹. In the additive
comparison use χ=−L for that change of products. Prove the comparison
using the same boundary orientation and the action adapter of §1.2.
Identify the pullback along Bc of κ₃ with O₃(c). With c and the
components fixed, admissible product systems modulo fixed-component
gauge form an H²(G,π₂) torsor when O₃(c)=1 and are empty otherwise.
Here π₂=Inv(Z(C)) has the action pulled back along c from §1.2.
Differences of admissible products are normalized 2-cocycles, and
fixed-component gauge changes a difference by a 2-coboundary.
Vanishing allows the 2-skeleton to be modified to admit associativity
isomorphisms. A given 2-skeleton admits them when its obstruction
cochain is already trivial.
Source: ENO §7.5 (pp. 38–39) with Theorems 8.4 and 8.5 (pp. 45–46).

*Needs:* §§1.2, 2.1–2.2;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §2.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.AlgebraicTopology §8.9;
TauCetiRoadmap.CohomologyOfGroups §6.1.

### 2.4 O₄, associator torsors and change of products

For a chosen admissible product system M, compare the oriented boundary
of each 4-simplex with the scalar pentagon defect. Identify pullback
of κ₄ along the chosen lower lift with O₄(c,M). Modification of α by
a normalized 3-cochain θ changes the multiplicative defect by dθ.
With c, M and the identified lower lift fixed, prove that coherent
associators modulo the fixed-product gauge of
FusionExtensionsAndBrauerPicard §3.2 form an H³(G,kˣ) torsor when
O₄(c,M)=1 and are empty otherwise. The scalar action is trivial,
and the torsor action is multiplication by a normalized 3-cocycle,
with coboundaries giving gauge. The comparison fixes the lower data,
including the choices of identification. Give explicit
equivalence/change-of-data maps. Compare the
quadratic change of O₄ under H²(G,π₂) with the Pontryagin–Whitehead
operation and central braiding; its polarization is the Whitehead
bracket paired with cup product. Source: ENO §§7.5, 8.5–8.7,
Theorem 8.9 (p. 48) and Proposition 8.15. Prove the full commuting
diagram with the algebraic
classification, including coefficients, sign conventions and twists.

*Needs:* §§1.2–1.3, 2.3;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§3.1–3.3;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.AlgebraicTopology §8.9;
TauCetiRoadmap.CohomologyOfGroups §§4.1–4.4, 6.1.

### 2.4a The basepoint-track action on based homotopy classes

For a CW complex X with a distinguished 0-cell x₀ and path-connected
Y with basepoint y, define the basepoint-track action of π₁(Y,y) on
[X,Y]_*. For a loop γ at y and a based map f, extend f on
X×{0} and γ on {x₀}×I to a homotopy H:X×I→Y using the homotopy
extension property. Set [γ]·[f]=[H(−,1)]. Use relative homotopy
extension over the square of homotopy parameters to show that a
based homotopy of starting maps or an endpoint-fixed homotopy of
tracks induces a based homotopy of the endpoints. Prescribe the two
chosen extensions on the side edges, the starting homotopy on the
bottom edge and the family of tracks on {x₀}×I², then extend to
X×I² by homotopy extension: a homeomorphism of the square takes
its bottom edge onto the union of its bottom and side edges. This
also proves independence of the chosen extension. With the native multiplication
convention p * q = q.trans p, concatenating extensions gives a left
action. When X is a based
sphere, its definition agrees with `TauCeti.homotopyGroupMulAction`
by the pinned sphere transport correspondence.

Prove that forgetting the basepoint induces a bijection from the
orbit set to [X,Y]. Every map can be moved to a based map by extending
a path from its value at x₀ to y. A free homotopy between based maps
has a loop as its track at x₀, and conversely an extension of a loop
gives such a homotopy.

Hatcher, *Algebraic Topology*, Proposition 0.16 (p. 15) supplies
homotopy extension; Propositions 4A.1–4A.2 (p. 422) give the action
and orbit bijection. Hatcher uses a right action with paths multiplied
in traversal order. Here the native reversed path product gives the
left action with the same forward track. This general topology target
uses the CW cofibration theory of AlgebraicTopology §4.5.

*Needs:* TauCetiRoadmap.AlgebraicTopology §4.5.

### 2.5 Change of marking and free homotopy

Use §2.4a for X=BG and Y=BBrPic₂(C). For an invertible bimodule L representing a loop under the ordered-edge
adapter of HigherGroupoidClassifyingSpaces §1.3, through the
isomorphism of §1.1, the track square on each edge gives
c′(g)=[L] c(g) [L]⁻¹ in the native group convention.
On coherent data use M′_g=L⊠_C M_g⊠_C L⁻¹. Transport m_g,h using
the contraction L⁻¹⊠_C L≃C between the two factors, and transport
α by the same conjugation using the balanced associators and unitors.
Compare this conjugated data with the endpoint of transport by using
the coherent equivalences L⊠_C M_g≃M′_g⊠_C L on the edges of the
homotopy. Verify their compatibility on products and associators.
Show that the centre transport along L intertwines the two actions
on Inv(Z(C)) pulled back along c and c′, and that scalar transport
is the identity.

Compare change of marking from FusionExtensionsAndBrauerPicard §3.2,
with the labels of G fixed, with restriction of this action along
Eq(C)→Out(C)⊂BrPic(C) from §0.3. Use i↦i∘F⁻¹ for the left action of
a tensor autoequivalence F. For L the regular bimodule with right
action twisted by F, L⊠_C M_g⊠_C L⁻¹ is M_g with both C-actions
precomposed by F⁻¹, as prescribed by this change of marking.
Verify compatibility on the full coherent data and identify
extensions with the marking forgotten with the orbits of the image of
Eq(C). The full BrPic(C) orbit set classifies the free homotopy
classes and uses Morita conjugation. The two formulas are the
roadmap's marked and free refinements of ENO §7.4 (Theorem 7.7, p. 37).

*Needs:* §§0.3, 1.1–1.2, 2.1–2.2, 2.4a;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§1.1, 3.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§1.3, 2.1.

**Checks.** For G=1 the marked-extension set is a singleton. Relabeling
G is not an allowed equivalence. For X=Y=BS₃, the identity and its
conjugate by a noncentral element induce different homomorphisms on
π₁ and represent distinct based classes in the same orbit. The
induced homomorphism checks the direction of transport by choosing
a 3-cycle and a transposition it moves.

## Layer 3: actions, crossed extensions and concrete comparisons

### 3.1 Tensor and braided actions

Construct the normalized correspondence of action functors F_g,
η_g,h:F_gF_h≅F_gh and their unit and associativity (2-cocycle) equations with based
maps BG→BEq₁(C), or BG→BEqBr₁(B) in the braided case. Identify
fixed-category action isomorphisms, preserving the identity underlying
category functor, with based homotopies. For a fixed homomorphism
c into Eq or EqBr, use the action on Aut⊗(Id) induced by c. Prove
that the classes form an H²(G,Aut⊗(Id)) torsor when the obstruction
O₃(c)∈H³(G,Aut⊗(Id)) vanishes and are empty otherwise. Apply the
basepoint-track action of §2.4a to the corresponding action 2-type.
Conjugating by an arbitrary tensor autoequivalence is a separate
quotient, matching free homotopy. Source: ENO Proposition 7.8 and
Corollary 7.9 (p. 39), with precisely these equivalence conventions.

*Needs:* §§0.3, 1.4, 2.4a; TauCetiRoadmap.HigherGroupoidClassifyingSpaces
§§2.1–2.2; TauCetiRoadmap.TensorGroupActionsAndEquivariantization
§§0.1–0.2; TauCetiRoadmap.CohomologyOfGroups §6.1.

### 3.2 Quasi-trivial extensions and semidirect products

For finite G restrict §2.2 to components containing invertible objects,
proving equivalence to quasi-triviality as C-module categories and to
the factorization through BOut₂(C). Prove that factorization through
BEq₁(C) produces exactly the semidirect product Vec_G⋉C for the
action reconstructed in §3.1, with its marking. State the actual
coherent factorization and homotopy, not just subgroup membership of
c:G→BrPic(C). Source: ENO §7.7, Proposition 7.10 and Remark 7.11 (p. 40).

*Needs:* §§0.3, 1.4, 2.2, 3.1;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §4.2.

### 3.3 Faithful braided G-crossed extensions

FusionExtensionsAndBrauerPicard §4.1 classifies faithful braided
G-crossed extensions of braided B, in the sense of
TensorGroupActionsAndEquivariantization §3.1, by lifts of G to Pic₂(B),
constructing the crossed braiding and coherent action from a lift and
the inverse extraction. For finite G compare that classification with
based classes: prove the bijection of marked faithful braided G-crossed
extensions with [BG,BPic₂(B)]_* through §§2.1–2.2 applied to Pic₂(B),
with the action g(E_h)=E_ghg⁻¹ and the crossed braiding
c_X,Y:X⊗Y≃g(Y)⊗X for X∈E_g read off from the comparison of left and
right multiplication functors on a based map. Compare the O₃/O₄ of
FusionExtensionsAndBrauerPicard §4.1 with the skeletal lifting
obstructions of §§2.3–2.4. Do not infer this extra data merely from the
grading or from Pic-group elements. Source: ENO Theorem 7.12 and
equation (39) in its proof (p. 41).

*Needs:* §§0.3, 1.4, 2.1–2.4;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §4.1;
TauCetiRoadmap.TensorGroupActionsAndEquivariantization §§0.1–0.2, 3.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§2.1–2.2.

### 3.4 Pointed and trivial-component controls

For C=Vec_k identify BrPic(C)=1, Inv(Z(C))=1 and the actual
BBrPic₂(C)≃K(kˣ,3). Construct marked G-extensions Vec_G^ω and
identify their classes with H³(G,kˣ), using their literal associators
ω(g,h,l) and normalized coboundary gauge changes. This construction
must recover α's pentagon, not merely count classes.

For finite abelian A and C=Vec_A identify π₂=A⊕A*, the hyperbolic
self-braiding q(a,χ)=χ(a), and π₁=O(A⊕A*,q), with its actual action
on π₂. For A=ℤ/2, calculate q on the four elements: 1 on (0,0),
(1,0),(0,χ), and −1 on (1,χ) for the nontrivial character. Its
polarization is χ(b)ψ(a). These checks distinguish the quadratic
operation from its bilinearization and from a zero operation. Compare
quasi-trivial Vec_N extensions with the group-extension/3-cocycle
specialization of ENO Section 9.1, including the chosen neutral marking.
The literal associators ω and their gauge changes are Tau Ceti's
`TauCeti.groupCohomology.IsMulCocycle₃` and
`TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`.

*Needs:* §§1.1–1.3, 2.2–2.4, 3.2;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§1.2, 4.2;
TauCetiRoadmap.ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.CohomologyOfGroups §6.1.

## Downstream consumers

This supplies the actual homotopy classification and coefficient maps
behind algebraic fusion-extension calculations. Graded HQFT charters
can consume particular coherent G-extension data, but this roadmap does
not derive a field theory, classify all HQFTs or replace the graded
centre and surgery/state-sum constructions. Its Picard/Whitehead API
also supplies examples of nontrivial connected 3-types in topology.

## Scope and ownership

FusionExtensionsAndBrauerPicard owns the Brauer–Picard and Picard
categorical 2-groups, their unit-endomorphism and centre identifications,
the product/associator obstructions, extension assembly and extraction,
change of marking and the braided G-crossed classification. This roadmap
owns the monoidal-bigroupoid coherence of those 2-groups, the
categorical groups Eq₁, EqBr₁ and Out₂ with their maps, their actual
classifying spaces and the comparison with skeletal maps, homotopy and
Postnikov invariants. The generic coherent
nerve and its homotopy theory belong to HigherGroupoidClassifyingSpaces;
ordinary group cohomology and native CW topology retain their suppliers.
No unknown conjecture from EGNO is asserted solved, and no general
nonsemisimple tensor-category classification is included.

## Exact supplier contracts

### From TauCetiRoadmap.FusionExtensionsAndBrauerPicard

Sections 0.1–0.3 provide invertibility, the Brauer–Picard and Picard
categorical 2-groups, regular-bimodule endomorphisms and the Picard
comparison; 1.1–1.2 provide centre transport and pointed metric
coordinates; 2.1–2.2 and 3.1–3.3 provide the normalized O₃/O₄, the
fixed-component H² torsor when O₃(c)=1 and the fixed-product H³
torsor when O₃(c)=O₄(c,M)=1, extension assembly and extraction,
change of marking and quadratic change of O₄; 4.1–4.2 provide the braided G-crossed
classification with its crossed braiding and quasi-trivial examples. Retain its conjugation and balanced-product
conventions when proving literal cochain equality.

### From TauCetiRoadmap.TensorMoritaAndCentres

Sections 0.2, 1.1–1.2 and 2.1 supply the native finite semisimple modules,
balanced product functor/transformation universal property, associator,
unitors and their coherence; 3.1 supplies regular bimodule endofunctors
and the actual centre equivalence.

### From TauCetiRoadmap.HigherGroupoidClassifyingSpaces

Layer 0 supplies coherent monoidal bigroupoids and unitary representations;
1.1–1.4 supply geometric nerves, Kan fillers, realized π₁–π₃, actions
and truncations; 2.1–2.3 supply based mapping, finite Postnikov and
Whitehead comparisons. Section 2.4a of this roadmap supplies the action
on based map classes. None is assumed implemented by an ordinary
classifying group or a cohomology-valued record.

### From the other native suppliers

ClassifyingSpaces 2.3 and CohomologyOfGroups 4.1–4.4 and 6.1 supply native
local systems, cup products and normalized cochains; cohomology with a
G-module is Mathlib's `groupCohomology`. ConcreteFusionCategories
0.1–0.2 and 1.1–1.3 supply pointed categories and normalized cocycles,
and 2.1 the quadratic form q(a)=c(a,a) of a pointed braided category
with q(−a)=q(a) and its polarization c(a,b)c(b,a).
TensorGroupActionsAndEquivariantization 0.1–0.2 supplies actual tensor
actions and 3.1 braided G-crossed categories with their crossed
hexagons. AlgebraicTopology 4.5 supplies homotopy extension for
the basepoint pair in §2.4a and 8.9 supplies twisted
obstruction/difference cochains with fixed-skeleton and modified-skeleton
criteria distinguished; no duplicate untwisted substitute is introduced.

### From Mathlib and Tau Ceti

Mathlib `groupCohomology` supplies cohomology with G-module coefficients.
Tau Ceti `TauCeti.groupCohomology.IsMulCocycle₃` and
`TauCeti.groupCohomology.IsMulCoboundary₃.isMulCocycle₃` supply
multiplicative 3-cocycles and the cocycle property of coboundaries;
`TauCeti.GradedObject.TwistingCocycle` and
`TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`
supply the twisted associator of Vec_G^ω and its gauge criterion.
`TauCeti.homotopyGroupMulAction` and basepoint transport supply the
actions on homotopy groups, including the sphere specialization of
§2.4a.

## References

- P. Etingof, D. Nikshych and V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273; numbered as in
  arXiv:0909.3140v2, Sections 2.1–2.3, 4.1–4.6, 5.5, Theorem 6.1,
  Sections 7.1–7.8 and 8.3–8.7, Proposition 8.15 and Section 9.1.
- A. M. Cegarra and B. A. Heredia, *Geometric Realizations of Tricategories*,
  arXiv:1203.3664v2, published as *Comparing geometric realizations of
  tricategories*, Algebr. Geom. Topol. 14 (2014), 1997–2064, numbered as
  in arXiv v2: the geometric nerve (§5.1, Definition 5.1.1), its
  comparison with the classifying space (Theorems 5.3.1 and 5.6.1) and
  bicategorical groups with their π₁, π₂, π₃ and Postnikov data (§5.7).
- A. Hatcher, *Algebraic Topology*, Cambridge University Press, 2002,
  Proposition 0.16 (p. 15) and Propositions 4A.1–4A.2 (p. 422).
- EGNO, *Tensor Categories*, AMS 2015, Section 8.27.4: motivation for
  homotopy-theoretic applications. The theorem-level sources above,
  not the topical subsection heading, specify the targets.
