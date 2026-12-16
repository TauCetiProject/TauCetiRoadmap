# Roadmap: polynomial G₂ skein recognition and deformations

**Summary.** Build the one-colour G₂ pivotal skein categories G₂(R,x) over every
commutative ring and every x∈R, with finite bases of non-elliptic webs.
Recognize their marked generators from the specified planar graph bases through
five boundary points, using one invertible pentagon coefficient and no division
by the square coefficient. Classify marked infinitesimal pivotal deformations
by the polynomial parameter x, and construct finite-order and coherent formal
versions. Over the generic field, compare the completed category with the
native quantum-group category, explicitly relating the parameters x, Q and v.

SpidersAndWebs supplies linear presentations, the universal-coefficient basis
argument and the one-colour polynomial model. DeligneSkeinRecognitionAndDeformations
supplies marked trivalent evaluation, integral rescaling and nilpotent lifting;
these are shared infrastructure, not Deligne-specific hypotheses.
TemperleyLieb supplies additive/Karoubi envelopes and their extension API.
Tau Ceti supplies pivotal duals and rotation. Layers 0–1 build the usable
polynomial model and recognition; Layer 2 handles deformations and completion;
Layer 3 constructs the generic representation comparison.

## Conventions

R is an arbitrary commutative ring. The zero ring is allowed in diagram
constructions; claims of unique numerical ranks require a nontrivial ring.
Finite-free means each Hom module is finite free, not a finite set of objects.
Objects of the raw skein category are natural numbers, representing powers of
a marked self-dual generator X. Additive and idempotent completion is a
different category.

Use native Category, MonoidalCategory, Preadditive, Linear, RigidCategory
and TauCeti.PivotalCategory. Right duals are primary: a symmetric self-duality
s:X≅X* satisfies s*∘p_X=s. The rotationally invariant vertex is
τ:X⊗X→X. Include actual associators and unitors when bending or composing
diagrams. Composition f∘g is g ≫ f in Lean.

Boundary flags are counterclockwise. At four flags 0,1,2,3, A is the
pairing {0,3}|{1,2}, B is {0,1}|{2,3}, I is the two-vertex tree with
cherries {0,1} and {2,3}, and H is its positive quarter-turn.
At five flags in ℤ/5, Tᵢ is the trivalent tree whose central vertex has
leaf i and whose two cherries are {i+1,i+2} and {i+3,i+4}.
Fᵢ is the disjoint union of the arc {i,i+1} and the trivalent tree
on the other three flags. Indices are cyclic; all five diagrams in each
family are distinct relative-boundary isotopy classes.

The polynomial parameter is x. Kuperberg's Laurent parameter is Q, with
x=Q+Q⁻¹. The native Drinfeld–Jimbo parameter is v with Q=v².
Thus x=v²+v⁻². Do not identify all three parameters by a shared name q.
The generic comparison uses ℂ(t), Q=t⁶ and v=t³, matching
SpidersAndWebs §7.3.

A marked pivotal functor has an isomorphism on generators and preserves
s and τ. A deformation retains a specified equivalence after reduction.
Rescaling is permitted in a deformation equivalence only when its units
reduce to 1. An ordinary equivalence need not preserve the old marking.

## Layer 0: the polynomial model and small diagrams

### 0.1 Native one-colour presentation and evaluation

Adopt SpidersAndWebs §7.4 as the raw category G₂(R,x), with its actual
graph quotient, native structures, coefficient extension and specified bases.
Expose the generating object, symmetric self-duality, vertex and their
evaluation equations. Provide extensionality of pivotal functors out of
the presentation, comparison of box spaces Hom(Xⁿ,𝟙) with general Hom
spaces by bending, and compatibility with scalar extension.

Use these polynomial coefficients, in the boundary convention above:
circle d=x⁵+x⁴−5x³−4x²+6x+3; lollipop 0;
bigon −(x+1)(x²−2); triangle x²−1;
square −x(I+H)+(x+1)(A+B);
pentagon Σᵢ Tᵢ−Σᵢ Fᵢ.
Relations hold inside every planar diagram context. Cups, caps, vertex
rotation and isotopy are those of the pivotal presentation, not extra
scalar equations.

For an R-linear marked trivalent category C, construct evaluation from
the free presentation and its factorization through G₂(R,x) precisely
when these local relations hold. Generation means the free evaluation
is full, not just that every object is a power of X.
Construct identities, composition, change of marking, and the natural
isomorphisms required to compare these factorizations.

*Needs:* SpidersAndWebs §§0.1–0.3, 7.4;
DeligneSkeinRecognitionAndDeformations §§0.1–0.2;
Mathlib linear categories and monoidal functors.

Source: [SS] §3, polynomial G₂ definition; [K] §4, rank-two graph conventions.

### 0.2 Specified small-box bases

Name the bases at 0 through 5 boundary points:
{empty diagram}, empty family, {bent identity},
{bent vertex}, {H,I,A,B}, {T₀,…,T₄,F₀,…,F₄}.
Derive them from the non-elliptic basis theorem by identifying the
relative-boundary isotopy classes, not from their cardinalities.
The respective sizes are 1,0,1,1,4,10.
Give coefficient linear equivalences, rotation matrices and bending maps.
Prove cyclic rotation permutes the two five-box families separately,
and positive quarter-turn interchanges H,I and A,B.

Construct the same specified-basis interface for a target marked
trivalent category. Its data include the actual diagrams and a Basis,
not just Module.finrank or an assertion of a dimension.
Use uniqueness of coordinates to extract square and pentagon coefficients
and show rotation invariance forces
square=−a(I+H)+b(A+B),
pentagon=e₁ΣᵢTᵢ+e₂ΣᵢFᵢ.
The symbols a,b,e₁,e₂ belong to R; only e₁ is assumed invertible
in the recognition theorem.

*Needs:* §0.1; Mathlib Basis, Finsupp and finite linear equivalences;
Tau Ceti pivotal rotation.

Source: [SS] §3, hypotheses of the G₂ recognition theorem.

## Layer 1: division-free recognition

### 1.1 Overlap equations and normalization

Construct local pairs of adjacent faces with cyclic boundary labels.
Reduce each in both orders, expand in the named four- and five-box bases,
and prove coefficient equalities. Build the overlap-to-equation map;
scalar identities alone are not a substitute for diagram comparisons.

Use integral rescaling to normalize e₁ to 1. Solve the resulting
coefficient system over an arbitrary commutative ring without inverting
the square coefficient or assuming a field. In Kuperberg's older
coefficient names A₀,B₀,C₀,D₁,D₂,E₁,E₂, recover
E₁=1, E₂=−1, D₁=−x, D₂=x+1,
C₀=x²−1, B₀=−(x+1)(x²−2) and A₀=d(x).
The circle can be recovered division-free from
B₀C₀=2E₁B₀+2E₂+A₀E₂+E₁C₀:
A₀=2B₀−2+C₀−B₀C₀.

Derive each required overlap equality from its graph, including the
pentagon signs. For example E₂D₁=E₁D₂+E₁E₂ holds.
Do not introduce E₂=E₁²: it contradicts the normalized coefficients.
Check the graph expansions rather than accepting an inconsistent
text equation as an axiom. The conclusion is exactly the local
polynomial relations in §0.1 after the normalized change of marking.

*Needs:* §§0.1–0.2;
DeligneSkeinRecognitionAndDeformations §0.2;
SpidersAndWebs §7.4; Mathlib commutative-ring algebra.

Source: [SS] §3, recognition proof and its division-free circle formula;
[K0], adjacent-face coefficient calculation; [SW] §7, corrected pentagon signs.

### 1.2 Recognition functor

Let (C,X,s,τ) be an R-linear marked trivalent category whose box
spaces through five points have the specified graph bases of §0.2.
If e₁ is a unit, construct the full R-linear strong pivotal functor
G₂(R,e₁⁻¹a) → (C,X,e₁⁻¹s,e₁⁻¹τ)
with its actual generator comparison and defining equations.

The functor follows from the overlap equations, rescaling and the
presentation universal property. Prove fullness using trivalent
generation. Do not assert faithfulness or an equivalence from
the small-box hypotheses alone.
Provide naturality under coefficient extension, preservation of
markings, uniqueness with the chosen generator data and compatibility
with additive/Karoubi extension when the target has those completions.

*Needs:* §§0.1–0.2, 1.1;
TemperleyLieb §§7.1, 8.1; Mathlib monoidal functors.

Source: [SS] §3, G₂ recognition theorem.

## Layer 2: deformations and completion

### 2.1 Infinitesimal pivotal deformations

For A=ℂ[h]/(h²), construct the groupoid of finite-free marked
pivotal deformations of raw G₂(ℂ,x), with fixed reduction equivalence.
Lift the graph bases in every Hom space by nilpotent finite-projective
lifting. This supplies the small-box bases and e₁′≡1 mod h.
Set x′=(e₁′)⁻¹a′, so x′≡x mod h.
Recognition gives the actual marked pivotal equivalence, after the
rescaling by (e₁′)⁻¹, with G₂(A,x′).

Prove full faithfulness by the maps on the lifted finite bases in
every Hom space, not by small-box ranks or a bare nonemptiness claim.
Prove essential surjectivity from powers of the generator and the
specified marking. Retain the reduction natural isomorphism and verify
that the rescaling reduces to 1.
This is existence of a parameter representative for each deformation;
do not infer that distinct x′ give nonisomorphic unmarked categories.

*Needs:* §§0.1–0.2, 1.2;
DeligneSkeinRecognitionAndDeformations §0.3;
Mathlib quotient rings, finite bases and categorical equivalences.

Source: [SS] §3, infinitesimal deformation corollary and proof.

### 2.2 Finite-order and coherent formal families

For Aₙ=ℂ[h]/(hⁿ⁺¹), construct the corresponding finite-free
marked deformation groupoids and their reduction functors.
Apply the same nilpotent lifting and recognition argument to build
a parameter xₙ reducing to x and a marked equivalence with G₂(Aₙ,xₙ).
Prove compatibility under every quotient Aₙ→Aₘ with m≤n.

A formal family is a compatible tower with fixed finite Hom bases,
chosen transition comparisons and coherence under composition.
Construct its h-adically complete inverse-limit category over ℂ[[h]],
including Hom modules, composition, tensor, unit, duals and marking.
Compatible coefficient coordinates produce a parameter x(h) and
a compatible tower of equivalences; construct the induced completed
pivotal equivalence. Arbitrary unrelated finite-order equivalences
do not constitute a formal classification.

*Needs:* §§0.1–0.2, 1.2, 2.1;
DeligneSkeinRecognitionAndDeformations §§0.3, 4.2;
Mathlib power-series, inverse-limit and finite-module APIs.

Source: the nilpotent argument of [SS] §3;
the coherent tower is an explicit construction target.

### 2.3 Additive and idempotent deformation transport

Construct the marked deformation comparison for finite direct sums
and idempotent corners of the raw category. Lift idempotents and their
splittings across the nilpotent coefficient ideals, and give the actual
Hom-corner maps, tensor of idempotents and reduction comparisons.
Extend the equivalences of §§2.1–2.2 by the supplier's monoidal envelope
universal property. Prove compatibility with scalar extension and the
formal transition maps; distinguish this completed pivotal deformation
statement from classification of abelian or ribbon deformations.

*Needs:* §§2.1–2.2;
TemperleyLieb §§7.1, 8.1;
DeligneSkeinRecognitionAndDeformations §0.3;
Mathlib Karoubi and finite biproduct APIs.

Source: EGNO Proposition 9.1.1 and [SS] §2.2, idempotent lifting.

## Layer 3: the generic quantum-group comparison

### 3.1 Parameter and marking bridge

Over K=ℂ(t), set Q=t⁶, v=t³ and x=Q+Q⁻¹.
Construct the one-colour diagram functor into the full subcategory
generated by the seven-dimensional fundamental module in native Repᵥ(G₂).
Use the two-colour spider comparison and prove every fundamental module
needed by it is a retract of powers of the first generator.
Prove full faithfulness on the one-colour Hom spaces and extend to
the additive/Karoubi equivalence with the native type-1 category.

Construct explicit self-duality and vertex intertwiners. Verify their
normalization gives every coefficient in §0.1, including the negative
bigon, rather than citing a circle dimension as the entire comparison.
The circle is
Q⁵+Q⁴+Q+1+Q⁻¹+Q⁻⁴+Q⁻⁵
=v¹⁰+v⁸+v²+1+v⁻²+v⁻⁸+v⁻¹⁰.
For comparison with [MW] §6.4, construct the tensor-order, transpose
and cyclic-rotation identifications of its two vertex maps, including
the relevant braiding/permutation maps and unit rescalings. A positive
transpose bigon need not be the pivotal-rotation bigon. Agreement of
the circle does not identify these markings or their triangle coefficients.
Transport the native braiding through the completed equivalence and
state its crossing maps in the polynomial diagram basis.

*Needs:* §§0.1–0.2;
SpidersAndWebs §§7.3–7.4;
QuantumGroupsAtRootsOfUnity §§1.1, 3.2;
TemperleyLieb §§7.1, 8.1;
Tau Ceti pivotal functors and native quantum representations.

Source: [K] §§4–6, generic spider comparison;
[MW] §6.4, circle and vertex normalization.

## Scope and ownership

SpidersAndWebs owns universal presentation base change and the arbitrary-ring
one-colour web basis, including the new §§0.5 and 7.4.
This roadmap owns small-box coordinate APIs, division-free G₂ recognition,
marked pivotal deformations and their completed generic representation bridge.
DeligneSkeinRecognitionAndDeformations owns the shared marked trivalent,
rescaling and nilpotent-lifting infrastructure. Its Sₜ relations and
recognition theorem are not duplicated.

The root-of-unity equivalence with the entire Lusztig tilting category
is outside this roadmap. A semisimple quotient of a spider by negligible
morphisms is a different target from that tilting equivalence.
A non-symmetric ribbon structure and the specified fusion rules are
extra reconstruction hypotheses; they are absent from general pivotal
deformations. Even those hypotheses alone do not give blanket braid
surjectivity at every small level: for k=−2, Fib⊠Fib has the G₂,k
fusion rules, but the two mixed simple channels of (X⊠X)² have the
same braiding scalar. The B₂ group-algebra image cannot separate
them, so it is not the full four-dimensional endomorphism algebra.
Finite reconstruction requires the actual small-level exceptions
and does not supply the entire Lusztig tilting comparison here.
Likewise the differential of v↦v²+v⁻² vanishes at v⁴=1:
pivotal variation of x is not automatically ribbon variation of v.

## Exact supplier contracts

- **SpidersAndWebs §§0.1–0.3, 0.5, 7.1–7.4:** actual graph presentations,
  generated tensor ideals, universal coefficient comparison, localized
  confluence, generic fundamental Hom comparison, polynomial one-colour bases.
- **DeligneSkeinRecognitionAndDeformations §§0.1–0.3, 4.2:** marked trivalent
  evaluation and functor data, integral rescaling, nilpotent basis and
  idempotent lifting, coherent formal category construction.
- **TemperleyLieb §§7.1, 8.1:** additive/Karoubi envelopes, their monoidal extension
  and uniqueness properties.
- **QuantumGroupsAtRootsOfUnity §§1.1, 3.2:** native type-1 representation
  categories and generic quantum representations used by SpidersAndWebs.
- **Mathlib/Tau Ceti:** linear categories, Basis and Finsupp, quotient/tensor
  modules, power series, Karoubi envelopes, pivotal duals and rotation.
  Use the pinned native definitions; building the named bridges remains
  work in the consuming sections.

## References

- [SS] N. Snyder and B. Spencer, [*Skein theory and deformations*,
  arXiv:2609.19329v1](https://arxiv.org/abs/2609.19329v1), §2.1–2.2
  and §3: polynomial G₂, specified bases, recognition and deformation.
- [K] G. Kuperberg, [*Spiders for rank 2 Lie algebras*,
  arXiv:q-alg/9712003](https://arxiv.org/abs/q-alg/9712003), §4,
  Theorems 5.1, 5.3 and 6.10; Comm. Math. Phys. 180 (1996), 109–151.
- [K0] G. Kuperberg, [*The quantum G₂ link invariant*,
  arXiv:math/9201302](https://arxiv.org/abs/math/9201302),
  adjacent-face coefficient calculations. The fetched TeX snapshot contains
  the inconsistent equation discussed in §1.1; derive graph identities.
- [SW] A. Sikora and B. Westbury, [*Confluence theory for graphs*,
  arXiv:math/0609832](https://arxiv.org/abs/math/0609832),
  §§2–3, Definition 7.1 and Theorem 7.2.
- [MW] L. Martirosyan and H. Wenzl,
  [*Reconstruction of tensor categories of type G₂*,
  arXiv:2510.09922v1](https://arxiv.org/html/2510.09922v1),
  §§6.4–6.6 for graph/representation normalization. The blanket finite
  reconstruction assertion is not used: the k=−2 counterexample above
  already prevents all-n braid surjectivity in Theorem 5.10.
- E. C. Rowell, [*Unitarizability of premodular categories*,
  arXiv:0710.1621v3](https://arxiv.org/abs/0710.1621v3), §3.2:
  the ℓ=10 G₂ fusion rules agree with a product of two Fibonacci
  even-label SL₂ categories.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik,
  *Tensor Categories*, AMS 2015, Proposition 9.1.1.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
