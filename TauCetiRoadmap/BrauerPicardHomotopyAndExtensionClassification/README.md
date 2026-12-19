# Roadmap: Brauer–Picard homotopy and extension classification

**Summary.** Construct the Brauer–Picard classifying 3-type of a fusion
category over an algebraically closed field of characteristic zero.
Identify its homotopy groups with the Brauer–Picard group, invertible
central objects and the multiplicative field group, and identify its
Whitehead quadratic operation with central self-braiding. For a finite
group, classify extensions with a chosen neutral-component equivalence
by based homotopy classes of maps from its classifying space. Prove that
skeletal lifting obstructions, choices and changes are precisely the
existing algebraic product/associator obstructions and torsors. Construct
the parallel Picard classification of faithful braided crossed extensions
and the two-type classification of tensor actions.

FusionExtensionsAndBrauerPicard supplies invertible bimodules, centre
transport and the algebraic O₃/O₄ calculations. TensorMoritaAndCentres
supplies actual balanced tensor products, equivalences and their
coherence. HigherGroupoidClassifyingSpaces supplies the geometric nerve
and its homotopy and mapping comparisons; ClassifyingSpaces and
CohomologyOfGroups supply the native bar and coefficient comparisons.

Layer 0 constructs the concrete monoidal bigroupoids. Layer 1 constructs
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

Equip invertible C-bimodule categories with their native hom-categories
of equivalences and invertible module natural transformations. Construct
balanced tensor as a pseudofunctor, the regular bimodule as unit, balanced
associator/unitors and their invertible modifications. Prove all the
monoidal-bicategory axioms of the generic supplier, including its
pentagonator and unit coherence, by the balanced universal property and
its uniqueness on functors and transformations. Opposite bimodules give
tensor quasi-inverses; inverses of equivalences give 1-cell inverses.
Use fixed universes and coherent small models throughout. This constructs
BrPic₂(C), rather than just its group of equivalence classes.

*Needs:* TauCetiRoadmap.FusionExtensionsAndBrauerPicard §0.1;
TauCetiRoadmap.TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§0.1–0.2.

### 0.2 Unit endomorphisms and scalar automorphisms

Use the actual monoidal equivalence between endofunctors of the regular
bimodule and Z(C). Restrict to equivalences/invertible central objects,
retaining natural transformations. Identify automorphisms of the
identity bimodule equivalence with kˣ by evaluating the central unit
and using End(1)=k. Prove multiplicativity, independence of representatives
and compatibility with coherent conjugation by invertible bimodules.
Identify the braiding on unit endomorphisms supplied by tensor
interchange with the native braiding of Z(C), with the fixed orientation.

*Needs:* §0.1; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§0.2,
1.1; TauCetiRoadmap.TensorMoritaAndCentres §3.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.3.

### 0.3 Picard and autoequivalence variants

Construct the monoidal bigroupoid Pic₂(B) of invertible modules over
braided B and its coherent comparison to BrPic₂(B); the right module
action is induced by the stated braiding convention. Identify its unit
endomorphism groupoid with the invertible objects of B. Construct
Eq₁(C), EqBr₁(B) under composition and the categorical 2-group Out₂(C)
of quasi-trivial bimodules, those whose underlying left module is
regular. Construct the coherent map Eq₁(C)→Out₂(C) using twisted
regular bimodules. Record its effect on units and transformations.
No equivalence Pic(B)≅Aut_br(B) is asserted without nondegeneracy.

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
corresponding centre/coefficient comparisons. Source: ENO Proposition 7.1.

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

*Needs:* §1.1; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§1.4,
2.2; TauCetiRoadmap.ClassifyingSpaces §2.3;
TauCetiRoadmap.CohomologyOfGroups §§1.1, 6.1.

### 1.3 Whitehead half-square and central braiding

Under §1.1's π₂/π₃ identifications, prove
W([Z])=c_Z,Z∈kˣ for invertible central Z, and
[Z,Y]=c_Z,Y c_Y,Z. Here Z⊗Z is simple, so its self-braiding is a
scalar via the specified End(Z⊗Z)=k identification. Prove independence
of representatives and scalar identifications, W(−x)=W(x),
W(nx)=W(x)^(n²), and multiplicative polarization
W(x+y)/(W(x)W(y))=[x,y]. Apply the same statement to Pic₂(B), with
Inv(B) and its braiding. Source: ENO Proposition 7.6 and its final remark.

*Needs:* §§0.2–0.3, 1.1;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.3;
TauCetiRoadmap.BraidedFusionAndModularData §§0.1–0.2.

### 1.4 The Picard, outer and autoequivalence homotopy groups

Construct the actual nerve spaces of §0.3 and prove:
BPic₂(B) has π₁=Pic(B), π₂=Inv(B), π₃=kˣ and no higher groups;
BOut₂(C) has π₁=Out(C), π₂=Inv(Z(C)), π₃=kˣ and no higher groups;
BEq₁(C) has π₁=Eq(C), π₂=Aut⊗(Id_C) and no groups in degrees ≥3;
BEqBr₁(B) has π₁=EqBr(B), π₂=Aut⊗(Id_B) and no groups in degrees ≥3.
Record their coefficient actions and the actual maps between these
spaces. Source: ENO Propositions 7.2–7.5; Proposition 7.2(iv)'s printed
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

*Needs:* §1.1; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.1;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§2.1–2.2, 3.1.

### 2.2 Assembly and marked classification

Assemble E=⊕_g M_g with the actual homogeneous tensor product and
associator from §2.1. Prove finite semisimplicity, simple neutral unit,
k-linearity, faithfulness and rigidity; construct duals in M_(g⁻¹) with
evaluation/coevaluation from invertible components and prove their
triangle identities. Give the marking C≃E_e. Conversely extract
these data from a marked G-extension and prove both inverse comparisons
on objects, graded equivalences and transformations. Deduce a natural
bijection between marked-extension equivalence classes and based
homotopy classes [BG,BBrPic₂(C)]_*; transport the source bar to native
Tau Ceti BG. Source: ENO Theorem 6.1 and Theorem 7.7, with the marking
convention made explicit rather than suppressed.

*Needs:* §2.1; TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§2.1,
3.1–3.2; TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.1;
TauCetiRoadmap.TensorMoritaAndCentres §§0.2, 1.1–1.2, 2.1.

### 2.3 O₃ and product torsors as skeletal lifts

For a fixed c compare the boundary class of each 3-simplex of BG with
the central autoequivalence defect of the two product functors.
Prove equality of the normalized cocycles, not just equivalence of their
vanishing predicates. Modification by a 2-cochain χ changes the defect
by +dχ under the additive local-system convention; prove that this
matches the algebraic formula through the stated class/action adapter.
Identify pullback c*κ₃ with O₃(c), and the permitted systems of products,
modulo their specified equivalences, with the H²(G,π₂) torsor.
A zero cohomology class allows modification of a 2-skeleton; it does
not claim the originally fixed product system already admits α.

*Needs:* §§1.2, 2.1–2.2;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §2.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.AlgebraicTopology §8.9;
TauCetiRoadmap.CohomologyOfGroups §§1.1, 6.1.

### 2.4 O₄, associator torsors and change of products

For a chosen admissible product system M, compare the oriented boundary
of each 4-simplex with the scalar pentagon defect. Identify pullback
of κ₄ along the chosen lower lift with O₄(c,M). Modification of α by
a normalized 3-cochain θ changes the multiplicative defect by dθ.
Prove the H³(G,kˣ) torsor comparison with the lower lift and its
identifications fixed. Give explicit equivalence/change-of-data maps
rather than choosing a distinguished point in a torsor. Compare the
quadratic change of O₄ under H²(G,π₂) with the Pontryagin–Whitehead
operation and central braiding; its polarization is the Whitehead
bracket paired with cup product. Source: ENO Sections 7.5, 8.5–8.7,
Proposition 8.15. Prove the full commuting diagram with the algebraic
classification, including coefficients, sign conventions and twists.

*Needs:* §§1.2–1.3, 2.3;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§3.1–3.3;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.AlgebraicTopology §8.9;
TauCetiRoadmap.CohomologyOfGroups §§1.1, 4.1–4.4, 6.1.

### 2.5 Change of marking and free homotopy

Construct the action of tensor autoequivalences of C on marked extension
classes by changing i, and identify it on based maps using the induced
map Eq(C)→BrPic(C), including its higher coherence. Prove that forgetting
the marking gives exactly its orbit set. Separately prove the general
based-to-free homotopy orbit formula using the full π₁=BrPic(C) action.
Describe this latter relation on extension data as Morita conjugation
of components. Do not identify the two quotients unless their acting
images and actions have been proved equal in the particular example.

*Needs:* §§0.3, 2.2; TauCetiRoadmap.HigherGroupoidClassifyingSpaces
§§1.4, 2.1; Tau Ceti basepoint transport and homotopyGroupMulAction.

**Checks.** For G=1 the marked-extension set is a singleton. Relabeling
G is not an allowed equivalence. A family of conjugate c maps need
not become equal in the marked classification; free homotopy forgets
that distinction through a separately specified action.

## Layer 3: actions, crossed extensions and concrete comparisons

### 3.1 Tensor and braided actions

Construct the normalized correspondence of action functors F_g,
η_g,h:F_gF_h≅F_gh and their unit/pentagon equations with based
maps BG→BEq₁(C), or BG→BEqBr₁(B) in the braided case. Identify
fixed-category action isomorphisms, preserving the identity underlying
category functor, with based homotopies. Prove the obstruction in
H³(G,Aut⊗(Id)) and its H² torsor for fixed homomorphism into Eq/EqBr.
Conjugating by an arbitrary tensor autoequivalence is a separate
quotient, matching free homotopy. Source: ENO Proposition 7.8 and
Corollary 7.9, with precisely these equivalence conventions.

*Needs:* §§0.3, 1.4; TauCetiRoadmap.HigherGroupoidClassifyingSpaces
§§2.1–2.2; TauCetiRoadmap.TensorGroupActionsAndEquivariantization
§§0.1–0.2; TauCetiRoadmap.CohomologyOfGroups §§1.1, 6.1.

### 3.2 Quasi-trivial extensions and semidirect products

For finite G restrict §2.2 to components containing invertible objects,
proving equivalence to quasi-triviality as C-module categories and to
the factorization through BOut₂(C). Prove that factorization through
BEq₁(C) produces exactly the semidirect product Vec_G⋉C for the
action reconstructed in §3.1, with its marking. State the actual
coherent factorization and homotopy, not just subgroup membership of
c:G→BrPic(C). Source: ENO Section 7.7 and its remark.

*Needs:* §§0.3, 1.4, 2.2, 3.1;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §4.2.

### 3.3 Faithful braided G-crossed extensions

For braided B and finite G construct the bijection of marked faithful
braided G-crossed extensions with based classes BG→BPic₂(B).
Build the G-action on components, g(E_h)=E_ghg⁻¹, from the comparison
of left and right multiplication functors and its natural transformations.
Build c_X,Y:X⊗Y≃g(Y)⊗X for homogeneous X∈E_g; prove both crossed
hexagons, equivariance and all action/unit coherence. Conversely recover
the invertible B-module products and their coherence. Compare its O₃/O₄
with the existing algebraic crossed-extension calculation. Do not infer
this extra data merely from the grading or from Pic-group elements.
Source: ENO Theorem 7.12 and formula defGact.

*Needs:* §§0.3, 1.4, 2.1–2.4;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §4.1;
TauCetiRoadmap.TensorGroupActionsAndEquivariantization §§0.1–0.2;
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

*Needs:* §§1.1–1.3, 2.2–2.4, 3.2;
TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§1.2, 4.2;
TauCetiRoadmap.ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2;
TauCetiRoadmap.HigherGroupoidClassifyingSpaces §2.2;
TauCetiRoadmap.CohomologyOfGroups §§1.1, 6.1.

## Downstream consumers

This supplies the actual homotopy classification and coefficient maps
behind algebraic fusion-extension calculations. Graded HQFT charters
can consume particular coherent G-extension data, but this roadmap does
not derive a field theory, classify all HQFTs or replace the graded
centre and surgery/state-sum constructions. Its Picard/Whitehead API
also supplies examples of nontrivial connected 3-types in topology.

## Scope and ownership

The algebraic BrPic, centre-isomorphism, product/associator obstruction,
and G-crossed targets remain in FusionExtensionsAndBrauerPicard. This
roadmap owns their actual classifying spaces and the comparison with
skeletal maps, homotopy and Postnikov invariants. The generic coherent
nerve and its homotopy theory belong to HigherGroupoidClassifyingSpaces;
ordinary group cohomology and native CW topology retain their suppliers.
No unknown conjecture from EGNO is asserted solved, and no general
nonsemisimple tensor-category classification is included.

## Exact supplier contracts

### From TauCetiRoadmap.FusionExtensionsAndBrauerPicard

Sections 0.1–0.3 provide invertibility, regular-bimodule endomorphisms
and Picard comparison; 1.1–1.2 provide centre transport and pointed
metric coordinates; 2.1–2.2 and 3.1–3.3 provide the normalized O₃/O₄,
H²/H³ torsors and quadratic change of O₄; 4.1–4.2 provide crossed and
quasi-trivial examples. Retain its conjugation and balanced-product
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
Whitehead comparisons. None is assumed implemented by an ordinary
classifying group or a cohomology-valued record.

### From the other native suppliers

ClassifyingSpaces 2.3 and CohomologyOfGroups 1.1, 4.1–4.4 and 6.1 supply native
local systems and their bar/cohomology comparisons. ConcreteFusionCategories
0.1–0.2 and 1.1–1.3 supply pointed categories and normalized cocycles.
TensorGroupActionsAndEquivariantization 0.1–0.2 supplies actual tensor
actions. BraidedFusionAndModularData 0.1–0.2 supplies braiding and scalar
endomorphism comparisons. AlgebraicTopology 8.9 supplies twisted
obstruction/difference cochains with fixed-skeleton and modified-skeleton
criteria distinguished; no duplicate untwisted substitute is introduced.

## References

- P. Etingof, D. Nikshych and V. Ostrik, *Fusion categories and homotopy
  theory*, arXiv:0909.3140v2: Sections 2.1–2.3, 4.1–4.6, Theorem 6.1,
  Sections 7.1–7.9 and 8.3–8.7, Proposition 8.15 and Section 9.1.
- A. M. Cegarra and B. A. Heredia, *Geometric Realizations of Tricategories*,
  arXiv:1203.3664v2, Sections 1 and 4, the geometric nerve and
  bicategorical-group 3-type comparisons.
- EGNO, *Tensor Categories*, AMS 2015, Section 8.27.4: motivation for
  homotopy-theoretic applications. The theorem-level sources above,
  not the topical subsection heading, specify the targets.
