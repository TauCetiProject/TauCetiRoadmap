# Roadmap: reconstruction of G₂ tensor categories

**Summary.** A non-symmetric split semisimple complex ribbon category
with the marked G₂ representation ring is reconstructed as the native
generic quantum category, with squared quantum parameter not a root of
unity. For the finite quantum fusion rings at positive level other than
three and six, the reconstruction gives the corresponding negligible
tilting quotient. This roadmap constructs the native path representations,
compatible endomorphism algebras and full tensor functors that establish
these comparisons. It also classifies the small levels k=−2,−1,0,3,6
explicitly. The four-object level includes equal-factor Fibonacci products
and therefore does not satisfy blanket braid surjectivity.

The main suppliers are QuantumGroupsAtRootsOfUnity for actual generic
and finite quantum categories; CubicBraidAlgebrasAndPathRigidity for
cubic quotients, exceptional B₄ modules and AB₂ matrix rigidity;
SpidersAndWebs for graph
presentations; BraidedFusionAndModularData for centralizers and product
decomposition; PivotalSpherical for norms and Deligne products;
PresentationsOfMonoidalCategories for the F- and R-symbol models of
the rank-two categories; and BMWAlgebras for the BMW algebra of the
rank-three extension. Each comparison uses their native objects and
maps.

Layer 0 constructs based rings and coherent power/Karoubi models;
Layer 1 constructs quantum categories and channel data. Layer 2 proves
braid/path rigidity, Layer 3 reconstructs the generic and regular finite
families, Layer 4 constructs all exceptional levels, and Layer 5 gives
the graph comparisons and ordinary, braided and ribbon marking criteria.

## Conventions

Work with split semisimple categories whose objects are finite direct
sums of simples and whose Hom spaces are finite-dimensional over ℂ.
For infinite type G₂ the simple-label set is infinite; this is not a
fusion category. A marked type includes the based-ring identification,
not just the number of simple objects. Ribbon structure is part of the
hypotheses. “Non-symmetric” means the double braiding is not everywhere
the identity; it does not assert distinct eigenvalues on every block.

Use the native type-G₂ root datum with simple roots
α₁=e₁−e₂, α₂=−e₁+2e₂−e₃ and fundamental weights
Λ₁=e₁−e₃, Λ₂=e₁+e₂−2e₃.
The weight aΛ₁+bΛ₂, a,b≥0, has source coordinates
(μ₁,μ₂,−μ₁−μ₂) with μ₁=a+b, μ₂=b.
Thus μ₁≥μ₂≥0. The source's displayed μᵢ≥0 alone omits the
dominant-chamber condition.

Write V for the simple of weight Λ₁, when that weight belongs to the
label set. The level ranges over the integers k≥−2, the range
[G] §1.5 fixes; every statement below about a finite level is made
within it, and the small levels the Summary lists, −2,−1,0,3,6, are
all of its finite exceptional ones. The label-set formulas below
return a set at k≤−3 as well — the empty set at k=−3, {0,Λ₁} at
k=−4 and {0} at k=−5 — but a label set without a seven-dimensional
V is not a marked G₂ type in the sense fixed above, and no layer
below claims those levels. At k=−3 and k=−5 the weight Λ₁ does not
survive. At k=−4 the surviving pair {0,Λ₁} is the same label set as
at k=3, so the label set alone does not exclude it; what does is the
range k≥−2 of [G] §1.5 and the multiplication, V⊗V=1 at k=−4
against V⊗V=1+V at k=3, so that at k=−4 the ring is that of ℤ/2
and not a Fibonacci-type ring. The level k=0, where V is absent, is
inside that range and is treated in §4.4. The
finite label sets are
3(a+2b)≤k for 3|k, and 2a+3b≤k+6 otherwise.
At k=0 the category is Vec and V is absent.
Use q for the quantum parameter and Q=q²; finite Q has order k+12.
Generic Q is not a root of unity. Record all braiding conventions
before matching the eigenvalues Q,−1,−Q⁻³,Q⁻⁶ on the respective
2Λ₁,Λ₂,Λ₁,0 channels when they exist. This is the channel order
of [G], Proposition 3.9; the seven-dimensional V channel has
eigenvalue −Q⁻³, not −1.

Use the native braid generators with source indices shifted by one.
A change of path basis is an explicit invertible diagonal matrix.
Transposition uses word reversal as in the cubic supplier.
Natural isomorphism of functors is distinct from literal equality of
arbitrary choices of object splittings.

## Layer 0: Marked rings and tensor powers

### 0.1 Root datum, labels and based rings

*Needs:* QuantumGroupsAtRootsOfUnity §§0.1–0.4, 3.3, 9.5.

Instantiate the native G₂ root datum and weight lattice, prove the
coordinate equivalence above, and construct its dominant and finite
alcove label sets. Construct the generic representation based ring
and each finite fusion based ring with actual structure constants.
Use the Kac–Walton formula, including affine reflections and singular
weights; simple deletion is used only where the short-fundamental
formula proves it valid.

Give the seven-weight short-fundamental rule: six short-root corners
and, away from a=0, the centre. State the finite wall adjustments
explicitly. Construct marked equivalences of these rings, rather than
declaring a category “of type G₂” from a dimension polynomial.
The general semisimple and finite hypotheses are separate.

References: [G], Definitions 1.2 and 1.4, §§1.1–1.5;
[Q], native highest-weight and Kac–Walton suppliers.

### 0.2 Path algebras and categorical decomposition maps

*Needs:* §0.1; CubicBraidAlgebrasAndPathRigidity §5.1.

The braid action on every Hom(Y,V⊗ⁿ), the algebra map into
End(V⊗ⁿ) and the two-step path spaces built from actual
decomposition maps are constructed once, in
CubicBraidAlgebrasAndPathRigidity §5.1, and are consumed here.
This section constructs what goes beyond them: for a marked category
and actual splitting maps of V⊗ⁿ, the path sets, the endpoint
multiplicity spaces and the matrix-algebra equivalences with
End(V⊗ⁿ); restriction by removal of the final edge and compatibility
of inclusions; and paths, endpoint objects, projections, inclusions
and changes of splitting as actual data.

Prove that the local matrix blocks of the supplied braid actions have
common path entries outside the relevant two-step segment. Construct
full-twist scalar maps from the ribbon structure, with the native
associators and unitors.
Do not infer compatible path bases from character dimensions alone.

References: [P], §§1.1–1.6; [G], Eq. (1.9), p. 5 and §1.8, p. 9.

### 0.3 Coherent power categories and envelopes

*Needs:* §0.2; TemperleyLieb §§7.1, 8.1.

Construct the category whose objects are tensor powers and whose
morphisms are the actual Hom spaces, and its additive/Karoubi envelope.
Prove the evaluation functor to a V-generated semisimple category is
fully faithful and essentially surjective, with its monoidal structure.

For compatible endomorphism-algebra isomorphisms, retain the tensor
embeddings, unit embeddings into powers two and three and their
normalized retractions. Build the full-Hom comparison through corners
and duality. First construct it canonically on split idempotents; then
give the natural isomorphisms relating different splitting choices.
An independently chosen isomorphism for every End(V⊗ⁿ) is insufficient.

References: [P], §4.11; [G], §§6.2–6.3.

## Layer 1: Native quantum and low-level models

### 1.1 Generic and finite quantum categories

*Needs:* §0.1;
QuantumGroupsAtRootsOfUnity §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5.

The categories are QuantumGroupsAtRootsOfUnity's, instantiated at the
G₂ root datum of §0.1 and consumed rather than constructed again:
`Rep_q(G)` of its §1.1 with the braiding and ribbon structure of
§§2.2, 2.3 at generic q, and the semisimplified tilting quotient
C(G,q) of its §9.2, with the fusion hypotheses of §9.4, at the finite
levels. Construct here their marked simple families and prove
agreement of their based rings with §0.1. Retain the distinction
between the nonsemisimple tilting category and its negligible
quotient.

Construct the native seven-dimensional highest-weight module, when
non-negligible, its duality maps and the decomposition of its square.
All comparisons below use this module and its actual braiding;
they do not substitute an abstract category declared to be equivalent.

References: [G], §§1.1, 1.5;
[Q] §§1.1, 2.2, 2.3, 3.1–3.4, 8.1–8.4, 9.1–9.5, as in the *Needs:* line.

### 1.2 Four channels, dimensions and parameter extraction

*Needs:* §§0.2, 1.1;
CubicBraidAlgebrasAndPathRigidity §5.1;
PivotalSpherical §§6.1, 6.2.

The marking of the four channels of V² and the calculation of their
braiding and twist scalars for a proposed G₂ reconstruction are
CubicBraidAlgebrasAndPathRigidity §5.1, and are consumed here rather
than constructed again. Compute from them the braiding and full-twist
scalars of the four square channels
and the quantum dimensions from [G] Eq. (1.7). Prove every nonzero
simple has nonzero squared norm in the stated split characteristic-zero
setting. Match the native transpose, pivotal rotation and trivalent
normalization independently.

For an abstract non-symmetric generic or regular finite category,
derive the allowed eigenvalues and Q from the marked channels, rather
than assuming them from the quantum example. Prove the generic
non-root-of-unity conclusion from the infinite fusion rules.
Small levels with missing or repeated channels are handled in Layer 4.

References: [G], Proposition 1.6, Theorem 4.1;
[P], §3.3 and Theorem 3.3.

### 1.3 Explicit small-level fusion-ring comparisons

*Needs:* §§0.1, 1.1;
QuantumGroupsAtRootsOfUnity §§10.1, 10.2.

Construct the following based-ring identifications with the even-label
SL₂ quantum quotient. Here ℓ is the order of the SL₂ parameter squared,
and the listed integers are highest weights, not classical dimensions.

- k=−1: G₂ labels 0,Λ₁,2Λ₁,Λ₂,Λ₁+Λ₂ map to 0,6,4,2,8 at ℓ=11.
- k=3: 0,Λ₁ map to 0,2 at ℓ=5.
- k=6: 0,Λ₁,2Λ₁,Λ₂ map to 0,4,2,6 at ℓ=9.
- k=0: the one-object based ring is that of Vec.

Verify multiplication by V entry by entry, then prove the full based-ring
comparison. Powers 1,V,… have change-of-basis determinants −1,1,−1
in the first three cases, so the generator comparison determines all
products. At k=−2 this determinant is zero; its full ring is specified
separately in §4.2, not inferred from V adjacency.

The source's SO(3)₁₁ phrase is replaced by the explicit ℓ=11 model.
Its SO(3)₇ model uses ℓ=9 and four even labels. These two printed
subscripts must not be treated as the same parameter convention.

References: [G], §1.5, Lemma 1.5; [R], §3.2; [Q], §10.1.

## Layer 2: Braid generation and rigidity

### 2.1 Three- and four-strand endpoint modules

*Needs:* §§0.2, 1.2;
CubicBraidAlgebrasAndPathRigidity §§2.1, 2.2, 4.1–4.3, 5.1.

Construct the actual B₃ and B₄ endpoint modules, their restriction
families and central scalars. Determine the eight-dimensional module
at Λ₁+Λ₂ only when its weight exists and its multiplicity is eight.
Match its regular/simple constituents using the complete exceptional
table and genuine transpose choices.

Prove the three-strand generation statement for generic type and for
regular finite levels k≥1 with k≠3,6. At each step state which
eigenvalue collision is ruled out by which actual weight or block.
A fusion-rule definition and non-symmetry alone do not justify the
four-object k=−2 case; it is excluded from this theorem.

References: [G], Lemma 1.5, §§3–4;
[B], Theorem 4.7.

### 2.2 All-strand matrix generation with boundary cases

*Needs:* §§0.2, 2.1;
CubicBraidAlgebrasAndPathRigidity §§3.1, 3.2, 5.1.

Construct the two-step AB₂ blocks, their distinct full-twist weights,
rank-one eigenprojections and every required denominator inequality.
Prove full matrix generation endpoint by endpoint by induction,
including dominant walls and finite alcove boundaries.

For generic type and the regular finite levels of §2.1, prove that
the algebra map ℂ[Bₙ]→End(V⊗ⁿ) is surjective for every n.
Build the small-dimensional and repeated-eigenvalue cases separately
where the Cauchy formula is unavailable. The finite proof verifies
each specialized condition; it does not import the earlier generic
path-rigidity theorem unchanged.

References: [G], Definition 5.7, Lemmas 5.8–5.9, Theorem 5.10,
restricted as above; [P], §4.

### 2.3 Compatible path rigidity

*Needs:* §§0.2, 1.2, 2.2;
CubicBraidAlgebrasAndPathRigidity §§0.2, 3.2, 4.3.

Construct isomorphisms of the abstract and quantum endpoint modules,
then algebra isomorphisms of all End(V⊗ⁿ).
Prove compatibility with restriction and tensor embeddings.
Use diagonal gauges to match the small blocks, and braid relations
to determine the remaining four-eigenvalue block.

The generic theorem retains the three assumptions of [P] §4.1:
generic eigenvalues, irreducible B₃ endpoint modules and compatible
ribbon full twists. Derive them from the category before applying it.
Prove the finite analogue with its boundary cases and exceptional
specializations, rather than treating [P]'s root-of-unity remark as a
proved extension.

References: [P], §§4.1–4.10; [G], Theorem 6.1, Remark 6.2.

## Layer 3: Full reconstruction

### 3.1 Full tensor functor and equivalence

*Needs:* §§0.3, 2.3.

Construct the full-Hom functor and its tensorator from the compatible
power-algebra maps, normalized unit embeddings and duality.
Prove identity, composition, linearity, tensor compatibility and
coherence. Prove full faithfulness and essential surjectivity by the
marked simple families. Compare choices by a monoidal natural
isomorphism with explicit components.

Match the braiding and ribbon structure using the generator maps.
The source's formula F(f) through chosen corners is used only after
the source/target gauges and common tensor powers have been supplied.
Arbitrary target splittings need not give literal equality of functors.

References: [G], Eq. (6.1), Lemma 6.3, Theorem 6.4;
[P], §4.11.

### 3.2 Generic ribbon reconstruction

*Needs:* §§1.1, 1.2, 2.1–2.3, 3.1.

For every marked non-symmetric semisimple ribbon category of infinite
G₂ type, construct a non-root-of-unity Q and a ribbon tensor
equivalence with the native quantum representation category.
Prove the eigenvalue and braid-generation hypotheses from the category;
do not retain B₃ surjectivity as an unexplained extra assumption.

Construct the inverse direction from the quantum category and verify
all marking and finiteness conditions. State exactly which scalar
choices of q and native braiding root give the same Q model.

References: [G], Theorem 6.4(a);
[P], Theorem 4.14, with its B₃ hypothesis supplied here.

### 3.3 Regular finite ribbon reconstruction

*Needs:* §§1.1, 1.2, 2.1–2.3, 3.1.

For k≥1, k≠3,6, construct a primitive (k+12)-th root Q and a
ribbon equivalence with the native negligible tilting quotient.
Prove the converse and preserve the complete finite marked fusion ring.
Supply the ordinary tensor equivalence as the forgetful consequence.

The classification covers all such marked non-symmetric ribbon
realizations, not only ones declared in advance to have the quantum
braid image. Levels −2,−1,0,3,6 are the separate Layer 4 theorems.
The full nonsemisimple tilting comparison is distinct from this quotient
reconstruction and is not inferred from it.

References: [G], Theorem 6.4(b), with the corrected small-level separation.

## Layer 4: All small-level realizations

### 4.1 Rank-two models, braidings and ribbon structures

The model category of a system of F-symbols, with graded finite sets
as objects and grade-wise matrices as morphisms, its monoidal
structure, the extraction of F-symbols from a category with a split
simple family and the equivalence with the model, the classification
up to relabeling and gauge, braidings from R-symbols and their
extraction, and the standard duals of the simples are
PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2
and 5.1–5.2. At the pins the model and the extraction are
`TauCeti.FSymbols.Model` and `TauCeti.FusionBasis.existsUnique_fSymbols`.
They are consumed here and not constructed again; this section states
what is special to rank two in that roadmap's conventions.

Over any field, prove that for the fusion rules X²=1+X the F-symbols are,
up to gauge,
exactly those whose only nontrivial block, for three copies of X with
output X, is Ostrik's matrix [[a,1],[a,−a]] with a²+a=1.
`exists_rankTwo_fSymbols` states existence and
`rankTwo_fSymbols_invariants` states the converse in terms of the
diagonal entries a,−a and the off-diagonal product a. The Fibonacci
entry of the supplier's Conventions is the transpose [[a,a],[1,−a]]
with a=φ⁻¹. Its matching invariants give the same gauge class.
Over an algebraically closed field of characteristic zero, the two roots
are distinct Galois conjugates and give distinct gauge classes by §3.2
of that roadmap. In characteristic 5 they coalesce at a=2, so no
two-class conclusion is asserted there.

Construct Fibonacci and Yang–Lee, their allowed braidings, canonical
ribbon structures and dimensions φ and 1−φ.
In the chosen F basis, write the R-symbols of PresentationsOfMonoidalCategories
§4.1 as r₁=λ² and r_X=λ, with
λ²+aλ+1=0. Prove the hexagons and the converse, and derive
λ⁴−λ³+λ²−λ+1=0. The four primitive tenth roots give the
two braidings on each of the two associator models. In this convention
the R-symbols give the inverse braiding, so the braiding eigenvalues
are λ⁻² on the 1 channel and λ⁻¹ on the X channel. Balancing gives
1=θ_X²λ⁻⁴ and θ_X=θ_X²λ⁻² on these respective channels, hence θ_X=λ².

Prove rank-two nonpointed braided categories are nondegenerate,
and prove completeness of these rank-two choices.
The pointed rank-two case and nonexistence of X²=1+nX for n≥2
are included as boundary controls of the normal-form theorem.
For an arbitrary rank-two fusion realization construct the canonical
algebra 1⊠1⊕X⊠X in C⊠C^op, its bimodule/centre comparison and
the four centre simple objects of [O] Lemmas 2.1–2.2. Construct the
braiding through the forgetful equivalence on each rank-two centre
factor. Use the resulting modularity, Gauss sums and finite-order
twist theorem for the n≥2 contradiction; do not assume the original
category was braided merely because its based ring is commutative.
In the Gauss-sum calculation the correct relation is
θ+θ⁻¹=−n d, obtained from d²=1+n d and
(1+θd²)(1+θ⁻¹d²)=1+d². The fetched [O] Theorem 2.1 proof
prints the opposite sign; its absolute-value contradiction survives,
but that sign must not be used in the ribbon models.

*Needs:* §1.3;
QuantumGroupsAtRootsOfUnity §§10.1, 10.2;
PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2,
5.1, 5.2;
PivotalSpherical §§6.1, 6.2;
TensorMoritaAndCentres §§0.2, 1.1, 3.1;
BraidedFusionAndModularData §§2.3, 3.1, 3.3.

*Check:* For a=φ⁻¹ and `λ=exp(3πi/5)`, the twist of X is
`θ_X=exp(6πi/5)=exp(−4πi/5)`. The inverse braiding gives the inverse twist.

References: [O], §§2.1–2.5.

### 4.2 Four-object products and corrected k=−2 classification

*Needs:* §§0.1, 1.1, 4.1;
CubicBraidAlgebrasAndPathRigidity §5.2;
BraidedFusionAndModularData §§0.1, 0.2, 3.4;
PivotalSpherical §§6.1, 6.2, 6.4.

The k=−2 based ring on 1,V,A,B,
A²=1+A, B²=1+B, AB=V,
VA=V+B, VB=V+A, V²=1+V+A+B,
the category Fib⊠Fib with V=X⊠X realizing it, the failure of
ℂ[B₂]→End(V²) to be surjective and the value
Dim(Fib⊠Fib)=(1+φ²)²=5+5φ are constructed in
CubicBraidAlgebrasAndPathRigidity §5.2 and are consumed here. This
section goes beyond them in classifying every realization.
For any ribbon realization, construct its rank-two subcategory
generated by A and prove it nondegenerate. Use the native centralizer
decomposition, identify its rank-two centralizer as the B subcategory
and construct the marked Deligne-product equivalence.
Do not assume B centralizes A merely from the multiplication table.

Classify the products of the two rank-two factor models, including
equal factors, with their actual braiding/ribbon choices and possible
exchange of A,B. Construct all examples and the comparison maps.
The braiding, twist and squared norms of each product are the
componentwise ones on the Deligne model of PivotalSpherical §6.4,
transported to the braided Deligne product by
BraidedFusionAndModularData §0.2; they are consumed, not constructed
here.
For Fib⊠Fib the failure of the B₂ map to generate End(V²) and the
value 5+5φ are the cubic supplier's §5.2 and are cited, not proved
again. For the quantum quotients prove their squared-norm global
dimension is 5, and deduce from 5 ≠ 5+5φ that they are not the
equal-factor product.
Construct the quantum-product comparison itself; numerical dimension
agreement alone does not identify the mixed model.

References: [O], §2.5; [D], Theorem 3.13;
[R], §3.2; [G], Definition 1.4 with its small-level claim corrected.

### 4.3 Even-label recognition through a rank-three extension

*Needs:* §§0.3, 1.3; QuantumGroupsAtRootsOfUnity §§10.1, 10.2;
PivotalSpherical §6.4; CubicBraidAlgebrasAndPathRigidity §0.1;
BMWAlgebras §1.1.

For the even-label fusion rings at ℓ=9 and ℓ=11, construct the
product of an abstract category with Rep(C₂) and the marked generator
W=X₂⊠ε. Prove the complete rank-three orthogonal labeling and
tensor rules, including the determinant object ε and its transparent
bosonic braiding. Do not identify SO(3) directly with the full O(3)
category of [T].

The Birman–Murakami–Wenzl algebra BW_n(S), with its presentation,
universal property, map from `TauCeti.BraidGroup n`, base change and
tower maps, is BMWAlgebras §1.1, and is consumed here at
λ=r⁻¹, z=q_B−q_B⁻¹ and δ=1+(r−r⁻¹)/(q_B−q_B⁻¹), the value its ring
Λ forces. This section defines only its quotient at these parameters.
Identify [T]'s algebra D_n(r,q_B), given by the braid relations,
EᵢTᵢ=r⁻¹Eᵢ, EᵢTᵢ₋₁^±¹Eᵢ=r^±¹Eᵢ and Eᵢ defined by
Tᵢ−Tᵢ⁻¹=(q_B−q_B⁻¹)(1−Eᵢ), with BW_n(S) at these parameters over a
ring in which q_B−q_B⁻¹ is invertible, with Tᵢ=gᵢ and Eᵢ=eᵢ; that
comparison of presentations is a target here.
Construct the Markov trace, trace-radical quotient,
permissible Young-diagram basis and tensor embeddings for the exact
rank-three finite cutoff. Match q_B with the native even-label quantum
parameter, and derive the admissible parameter locus from the complete
labeling, determinant braiding and trace data. Repeated/exceptional
parameters are checked separately rather than divided away.

Prove the full-Hom equivalence by the corrected diagonal reconstruction
in [T], then restrict to the determinant's prescribed even sector to
obtain the actual even-label category. Match every marking and
braiding through this restriction; arbitrary O(3) families must not be
identified with this fixed extension. Prove completeness and construct
all admissible models, not just a fusion-table comparison.

The erratum replaces Θ by Θ⁻¹ in Lemma 4.4(b) and restricts the
last paragraph of §4 and Corollary 4.9 to Θ=±1. Establish that
condition for this rank-three extension before rescaling. Retain the
actual unit embeddings and normalized retractions of Theorem 4.8.

References: [T], §§4, 6–9, in particular the algebra D_n(r,q) of
§7.2 with its relations (R1), (R2) and (D), and the appended erratum.

### 4.4 The remaining levels −1,0,3,6

*Needs:* §§1.3, 4.1, 4.3;
QuantumGroupsAtRootsOfUnity §§10.1, 10.2;
TemperleyLieb §§7.5, 8.1.

Throughout this section the abstract category is ribbon, as in the
Conventions, and an ordinary recognition theorem is the
classification up to tensor equivalence obtained by forgetting the
braiding. Its use of [T] Theorem 4.8 is the case that [T]'s erratum,
Remark 0.2, covers: the diagonal category is that of a ribbon
category.

At k=0 construct the ribbon equivalence with Vec.
At k=3 use the complete rank-two theorem.
At k=−1 and k=6 use the explicitly marked ℓ=11 and ℓ=9
even-label models from §1.3, and prove their ordinary tensor and
ribbon recognition theorems through §4.3's rank-three extension.
Include every admissible parameter and every permitted
braiding, with explicit comparison functors and marking conventions.

The equivalence is proved on full Hom spaces and completed through
the additive/Karoubi envelope. A matching adjacency matrix or dimension
polynomial alone does not prove categorical recognition.
Verify the level/root-order notation before applying any SO(3)
classification statement from the sources.

References: [G], Lemma 1.5, with the corrected parameter convention;
[R], §3.2; [Q] §§10.1, 10.2, as in the *Needs:* line.

## Layer 5: Graph and parameter comparisons

### 5.1 Trivalent graph reconstruction and negligible ideals

*Needs:* §§1.2, 3.1–3.3, 4.1–4.4;
SpidersAndWebs §§7.1–7.3;
G2PolynomialRecognitionAndDeformations §§0.1, 1.1, 1.2, 3.1.

Construct the trivalent generator, cup and cap from the actual category,
prove the graph relations and compare the evaluation functor on all Hom
spaces. Match transpose and pivotal rotation, including every scalar
normalization, with the native quantum construction.

For generic type prove the completed spider equivalence.
For each finite reconstructed category identify the kernel as the
negligible tensor ideal and prove the completed quotient comparison.
Treat the small-level equal-factor products separately where a blanket
single-parameter quantum-spider recognition theorem is unavailable;
retain their actual product graph presentations from the rank-two
models. Do not assert [G] Corollary 6.7 for them unchanged.

References: [G], §§6.4–6.6, with corrected finite scope;
[K], §§5–6, Theorems 5.1 and 5.3 and the G₂ non-elliptic web count of
Theorem 6.10; [S], §§2–3, polynomial G₂ recognition.

### 5.2 Markings and ordinary versus ribbon comparison

*Needs:* §§0.1, 1.2, 3.2, 3.3, 4.2, 4.4, 5.1.

Construct the comparison maps for parameter inversion, braiding
reversal, quantum scalar/root choices and changes of simple marking.
Prove which preserve only the tensor category, which preserve the
braiding and which preserve the ribbon structure.
Give explicit invariants and complete equivalence criteria in each
classification family, based on the normalized graph and channel data.
For generic and regular finite marked families, prove the braided
criterion Q=Q′ using the 2Λ₁ channel and the converse comparison
functor. Prove the ordinary tensor criterion
Q+Q⁻¹=Q′+Q′⁻¹, equivalently Q′=Q or Q⁻¹, through the
normalized trivalent invariant and negligible-ideal comparison.
Both criteria are for equivalences that preserve the marking: they
classify the marked categories, and an equivalence is free to carry
the marked generator to another simple object. Their source is
[G3], Lemma 6.7, whose hypothesis is that the fusion ring admits no
nontrivial automorphism.

For the generic family, prove that its based representation ring has
trivial automorphism group and deduce that its marked and unmarked
classifications agree. Use the stable tensor multiplicities to recover
the classical dimensions, then use the uniqueness of the simple objects
of dimensions 7 and 14 to fix both fundamental generators
([G3], proof of Theorem 6.9, p. 37).

Determine the automorphism group of the finite marked fusion ring at
each level, and settle the unmarked classification where it is not
trivial. For 3|k the ring is the affine G₂ fusion ring at level k/3,
and [Gn], Theorem 3.G2, gives nontrivial automorphisms only at
affine levels 3 and 4, that is k=9 and k=12. At k=9, where Q is a
primitive 21st root, the fusion ring on
0,Λ₁,Λ₂,Λ₁+Λ₂,2Λ₁,3Λ₁ has the order-three automorphism
Λ₁→Λ₂→3Λ₁→Λ₁; prove the resulting identifications
C(Q) ≃ C(Q⁻⁵) ≃ C(Q⁴), obtained by taking the simple object of
weight Λ₂ as the generator and reading its braiding eigenvalue on the
2Λ₁ channel, so that the twelve primitive 21st roots give two
monoidal classes and not six ([G3], Lemma 6.8 and Theorem 6.9). At
k=12 prove that the order-two automorphism Λ₁↔2Λ₂, Λ₂↔4Λ₁ lifts to a
braided autoequivalence and gives no new identification.

For 3∤k no cited source determines the automorphism group: [Gn]
covers only the affine rings, and the proof of [G3] Theorem 6.9,
which attributes "only k=9 and k=12" to it, does not apply at these
levels. Recomputed from the root datum by the Kac–Walton formula, the
group is trivial at every 3∤k with −2 ≤ k ≤ 30 except four levels,
each with an automorphism of order two: k=−2, the exchange of the two
Fibonacci factors of §4.2; k=1, Λ₁↔2Λ₁+Λ₂; k=2, Λ₁↔4Λ₁,
Λ₂↔2Λ₂, 2Λ₁+Λ₂↔3Λ₁; and k=4, Λ₁↔3Λ₂, 2Λ₁↔2Λ₂,
Λ₁+Λ₂↔3Λ₁+Λ₂. That computation is a check, not a proof. Prove as a
target of this section, which no cited source proves, that the group
is trivial for every 3∤k with k≥5. One route: an automorphism
preserves Frobenius–Perron dimensions; the finite ring is a quotient
of the generic ring of §0.1, which is generated by V and the simple
object of weight Λ₂; and V⊗V=1+V+[Λ₂]+[2Λ₁] at every k≥1 other
than 3. So it suffices to prove that V is the only simple object of
dimension FPdim(V) and that FPdim[Λ₂] ≠ FPdim[2Λ₁]. Both hold at
every 3∤k with 5 ≤ k ≤ 30 in the computation above; the general
level needs an estimate of the kind [Gn] Proposition 4.1 proves for
the affine rings. The FP dimensions at 3∤k are in general not the
quantum dimensions at Q=exp(2πi/(k+12)): at k=4 the simple object of
weight 3Λ₂ has quantum dimension about −0.0824 there.

At k=1, 2 and 4, use the argument of [G3] Lemma 6.8 to test whether
the computed ring automorphism is realised by a braided equivalence.
Let X be the image of V and ν the image of 2Λ₁, and
write c_λ=(λ,λ+2ρ). By [G] Proposition 1.6 the braiding of X⊗X acts
on ν by ±Q^((c_ν−2c_X)/4), which is ±Q at k=1 (ν=2Λ₁, c_X=64),
±Q⁻¹ at k=2 (ν=2Λ₁, c_X=72) and ±Q⁹=∓Q at k=4 (ν=2Λ₂, c_X=108).
The sign is fixed by requiring that the quantum dimension of X at Q,
[G] Eq. (1.7), equal that of V at Q′, with Q′ a primitive (k+12)th
root: Q′=Q, Q⁻¹ and Q⁹=−Q respectively, with
common values about 0.5647, 1.1099 and −0.0824 at Q=exp(2πi/(k+12)).
Since the category re-marked by X satisfies the hypotheses of §3.3,
prove: at k=1 a braided autoequivalence of C(Q), and no new
identification; at k=2 a braided equivalence C(Q)≃C(Q⁻¹), so the six
primitive 14th roots give three monoidal classes, as before, but
three braided classes rather than six; at k=4 a braided equivalence
C(Q)≃C(−Q), so the eight primitive 16th roots give two monoidal
classes and four braided ones. The k=4 identification contradicts
[G3] Theorem 6.9 as printed. With these, prove for every level whose
automorphism group is trivial that the marked and unmarked
classifications agree.

Establish uniqueness of the pivotal structure from the trivial
universal grading before using this invariant for an ordinary functor.
Two pivotal structures differ by a monoidal automorphism of the
identity functor, so this step is the pinned Tau Ceti classification
`TauCeti.monoidalAutCharacterEquiv`
(`TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean`),
which identifies `Aut (LaxMonoidalFunctor.of (𝟭 C))` with the
characters of `TauCeti.universalGradingGroup C`, applied to the
grading group computed from the marked fusion ring; at the levels
where that group is trivial the character group is trivial and the
pivotal structure is unique. Compute the universal grading group of
each marked ring here rather than asserting its triviality. The
hypotheses of that declaration (an abelian `k`-linear monoidal
category over an algebraically closed field, `IsFiniteSemisimpleCategory`,
finite-dimensional endomorphisms of simple objects and a simple unit)
do not require finitely many simple classes, so it applies to the
generic family as well as to the finite levels.

Enumerate the small-level factor permutations separately. A Galois
conjugate quantum parameter is not automatically an equivalent
category. Equal squared norms are only an obstruction test; the
criterion uses the actual functors and their coherence.
The symmetric infinite-type question is outside these non-symmetric
reconstruction theorems and is not claimed settled.
For k=−2, give the three unmarked ordinary products and four ordered
marked products of the two associator models. With the four braided
rank-two models, give the sixteen ordered marked ribbon products and
ten unmarked products, identifying only the factor exchanges supplied
by actual equivalences. Use the complete factor classification to
prove that no additional identifications occur.

References: [G3], Lemmas 6.7 and 6.8 and Theorem 6.9, in that
version's numbering, with the corrections above at 3∤k; [G],
Proposition 1.6 and Eq. (1.7); [Gn], Definition 2.1, Theorem 3.G2
and Proposition 4.1; [P], §4.11; [O], §2.5, the two distinct rank-two
categories.

## Exact supplier contracts

### From CubicBraidAlgebrasAndPathRigidity

Sections 2.1–2.3 consume §§0.1, 0.2, 2.1, 2.2, 3.1, 3.2, 4.1–4.3 and 5.1
for the cubic quotients, the exceptional B₄ table and the AB₂ blockwise
matrix-generation criteria. Section 5.1 there owns the braid action on
every Hom(Y,V⊗ⁿ), the algebra map into End(V⊗ⁿ), the two-step path
spaces, and the marking of the four channels of V² with their braiding
and twist scalars; §§0.2 and 1.2 here consume those and are not a second
construction of them. Section 5.2 there owns the k=−2 based ring, the
category Fib⊠Fib with V=X⊠X, the failure of ℂ[B₂]→End(V²) to be
surjective and Dim(Fib⊠Fib)=5+5φ; §4.2 here consumes those and adds the
classification of every realization.

### From QuantumGroupsAtRootsOfUnity

Sections 0.1–0.4, 9.1–9.5 supply the level-ℓ pairing, the alcove, the
quantum Weyl dimension and the Kac–Walton formula; §§1.1, 2.2, 2.3,
3.1–3.4, 8.1–8.4 supply `Rep_q(G)`, its braiding and ribbon structure,
simplicity, tensor multiplicities and the tilting classification; §§10.1,
10.2 supply the SL₂ and Temperley–Lieb models the small levels compare
with. The G₂ root datum, label sets and based rings are built here in
§0.1 on top of them.

### From PivotalSpherical, BraidedFusionAndModularData and TensorMoritaAndCentres

PivotalSpherical §§6.1, 6.2 supply squared norms and their
characteristic-zero nonvanishing, and §6.4 the Deligne product used for
the rank-two factor products, with its componentwise braiding, twist
and squared norms; §4.2 consumes those and does not construct them.
BraidedFusionAndModularData §§0.1, 0.2
supply transparent centres and the braided Deligne functor, §3.4 the
nondegenerate-subcategory factorization that §4.2 applies to the
rank-two subcategory generated by A, and §§2.3, 3.1, 3.3 the modular
data and Gauss sums used in §4.1. TensorMoritaAndCentres §§0.2, 1.1, 3.1
supply the dual tensor category and the finite centre for the canonical
algebra of §4.1.

### From PresentationsOfMonoidalCategories

Sections 1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2, 5.1 and 5.2 supply the model
category of a system of F-symbols and its monoidal structure, extraction
of F-symbols from a split simple family and the equivalence with the
model, classification up to relabeling and gauge, braidings from
R-symbols and their extraction, and the standard duals; at the pins
these are realized in part by `TauCeti.FSymbols`, `TauCeti.FSymbols.Model`
and `TauCeti.FusionBasis.existsUnique_fSymbols`. Section 4.1 here
consumes them and adds only the rank-two solutions a²+a=1, the four
braidings, completeness and Ostrik's nonexistence for n≥2.

### From BMWAlgebras

Section 1.1 supplies the algebra BW_n(S) with its presentation, universal
property, map from `TauCeti.BraidGroup n`, base change and tower maps.
Section 4.3 here consumes it at λ=r⁻¹, z=q_B−q_B⁻¹,
δ=1+(r−r⁻¹)/(q_B−q_B⁻¹), and adds the comparison with [T]'s
presentation, the Markov trace, the trace-radical quotient, the
rank-three cutoff and the comparison with the even-label category.

### From SpidersAndWebs, TemperleyLieb and Tau Ceti

SpidersAndWebs §§7.1–7.3 supply the combinatorial rank-two spiders and
Kuperberg's theorem for G₂, consumed by §5.1; TemperleyLieb §§7.1, 7.5,
8.1 supply the Karoubi envelope and the rank-one models. From the pinned
Tau Ceti, §5.2 consumes `TauCeti.universalGradingGroup` and the
classification `TauCeti.monoidalAutCharacterEquiv` of monoidal
automorphisms of the identity functor by characters of that group.

## References

- [G] L. Martirosyan and H. Wenzl,
  [*Reconstruction of tensor categories of type G₂*,
  arXiv:2510.09922v1](https://arxiv.org/html/2510.09922v1).
  Every locator written `[G]` is this version. The blanket k=−2
  braid-generation and reconstruction assertions are corrected in
  Layer 4; the current version v3 makes the same two corrections in
  print, restricting the reconstruction theorem to k≥1, k≠3,6 and
  stating for k=−2 only that the fusion rules are those of a product
  of two Fibonacci-type categories, and it renumbers, so a reader
  holding v3 should use `[G3]` below rather than these numbers.
- [G3] The same paper in its current version,
  [arXiv:2510.09922v3](https://arxiv.org/abs/2510.09922v3). Its
  numbering is independent of `[G]`: the surjectivity theorem is 5.5,
  the reconstruction theorem 6.6, the spider corollary 6.12, and the
  equivalence criteria of §5.2 here are its Lemmas 6.7 and 6.8 with
  Theorem 6.9 (pp. 36–37). The proof of Theorem 6.9 attributes the
  absence of automorphisms outside k=9, 12 to [Gn], which covers only
  3|k; §5.2 here records the automorphisms at k=1, 2, 4 and the
  resulting identification at k=4 that the printed theorem omits.
- [Gn] T. Gannon,
  [*The automorphisms of affine fusion rings*,
  arXiv:math/0002044v1](https://arxiv.org/abs/math/0002044v1),
  Adv. Math. 165 (2002), 165–193; Definition 2.1, §3.9 with
  Theorem 3.G2 (p. 15), and Proposition 4.1(g2). Its affine level is
  k/3 in the notation here. Its Λ₂ is our short fundamental weight Λ₁,
  and its Λ₁ is our long fundamental weight Λ₂.
- [P] L. Martirosyan and H. Wenzl,
  [*Braid Rigidity for Path Algebras*,
  arXiv:2001.11440v1](https://arxiv.org/abs/2001.11440v1).
- [B] L. Martirosyan and H. Wenzl,
  [*Simple B₄ representations associated to cyclotomic Hecke algebras*,
  arXiv:2510.09928v1](https://arxiv.org/html/2510.09928v1).
- [D] V. Drinfeld, S. Gelaki, D. Nikshych and V. Ostrik,
  [*On braided fusion categories I*,
  arXiv:0906.0620v3](https://arxiv.org/abs/0906.0620v3), Theorems 3.13–3.14;
  braided fusion categories in characteristic zero, with no pivotal
  hypothesis.
- [O] V. Ostrik, [*Fusion categories of rank 2*,
  arXiv:math/0203255](https://arxiv.org/abs/math/0203255).
- [R] E. C. Rowell, [*Unitarizability of premodular categories*,
  arXiv:0710.1621v3](https://arxiv.org/abs/0710.1621v3), §3.2.
- [T] I. Tuba and H. Wenzl,
  [*On braided tensor categories of type BCD*,
  arXiv:math/0301142v3](https://arxiv.org/abs/math/0301142v3),
  including the appended erratum; its O(3) recognition is used only
  through the explicit rank-three extension of §4.3.
- [K] G. Kuperberg, [*Spiders for rank 2 Lie algebras*,
  arXiv:q-alg/9712003](https://arxiv.org/abs/q-alg/9712003).
- [S] N. Snyder and B. Spencer, [*Skein theory and deformations*,
  arXiv:2609.19329v1](https://arxiv.org/abs/2609.19329v1), §§2–3.
- [Q] QuantumGroupsAtRootsOfUnity: §§0.1–0.4, 1.1, 2.2, 2.3, 3.1–3.4,
  8.1–8.4, 9.1–9.5, 10.1, 10.2, as named section by section in the
  `*Needs:*` lines above.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
