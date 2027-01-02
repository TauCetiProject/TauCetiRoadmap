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

Source: [SS] Definition 3.1, polynomial G₂ definition; [K] §4, rank-two
graph conventions.

**Checks.**

- Substituting the bridge of the Conventions, `x = Q + Q⁻¹`, into the
  polynomial coefficients returns Kuperberg's Laurent ones exactly, as
  identities in `ℤ[Q, Q⁻¹]`: the circle becomes
  `Q⁵+Q⁴+Q+1+Q⁻¹+Q⁻⁴+Q⁻⁵` (the value used in §3.1), the bigon becomes
  `−(Q³+Q²+Q+Q⁻¹+Q⁻²+Q⁻³)` and the triangle becomes `Q²+1+Q⁻²`. The
  bigon is negative, so a comparison that only matches the circle does
  not fix the vertex normalization.
- At `Q = 1`, equivalently `v = 1` and `x = 2`, the circle is `7`, the
  bigon `−6`, the triangle `3` and the square `−2(I+H)+3(A+B)`. The `7`
  is the dimension of the fundamental G₂-module, which is the numerical
  control on the whole coefficient system.
- None of these coefficients is invertible for every `R` and `x`: the
  triangle `x²−1` vanishes at `x = ±1` and the bigon at `x = −1`, which
  is why the recognition theorem of §1.2 may assume only that `e₁` is a
  unit and must avoid dividing by the square coefficient.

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

Source: [SS] Proposition 3.2 and Theorem 5, the specified bases and the
hypotheses of the G₂ recognition theorem.

**Checks.**

- The two five-box families are each a single free orbit of the cyclic
  rotation of order `5`: `Tᵢ ↦ Tᵢ₊₁` and `Fᵢ ↦ Fᵢ₊₁`, with no `Tᵢ`
  equal to any `Fⱼ` (the forests are disconnected). The rotation-invariant
  subspace of the ten-dimensional five-box space is therefore exactly
  two-dimensional, spanned by `ΣᵢTᵢ` and `ΣᵢFᵢ`, which is what forces the
  shape `pentagon = e₁ΣᵢTᵢ + e₂ΣᵢFᵢ` and makes `e₁, e₂` well defined.
- The four-box space is four-dimensional and the quarter-turn has the two
  orbits `{I, H}` and `{A, B}`, so its invariant subspace is spanned by
  `I+H` and `A+B` and the shape `square = −a(I+H) + b(A+B)` likewise has
  well-defined `a, b`.
- The box space at one boundary point is `0`, not one-dimensional: the
  lollipop relation kills the only diagram, so the size list is
  `1,0,1,1,4,10` and not `1,1,1,1,4,10`.

## Layer 1: division-free recognition

### 1.1 Overlap equations and normalization

Construct local pairs of adjacent faces with cyclic boundary labels.
Reduce each in both orders, expand in the named four- and five-box bases,
and prove coefficient equalities. Build the overlap-to-equation map;
scalar identities alone are not a substitute for diagram comparisons.

Use integral rescaling to normalize e₁ to 1. Solve the resulting
coefficient system over an arbitrary commutative ring without inverting
the square coefficient or assuming a field. Write the seven coefficients
of [K0] as A₀,B₀,C₀,D₁,D₂,E₁,E₂. These capitals are this roadmap's
renaming of Kuperberg's a,b,c,d₁,d₂,e₁,e₂ ([K0] Theorem 1.1 and §2.3),
introduced because the lower-case a,b of §0.2 are the square
coefficients of [SS] (a=−d₁, b=d₂) and not Kuperberg's circle and
bigon. With that renaming, recover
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

Source: [SS] Theorem 5, recognition proof and its division-free circle
formula; [K0] §2.3, adjacent-face coefficient calculation;
[SW] Definition 7.1, corrected pentagon signs.

**Checks.** These are identities in `ℤ[x]`, so they hold in every `R`
after the normalization `E₁ = 1`; `circle_division_free` in
`Suggested.lean` is the first of them.

- `2B₀ − 2 + C₀ − B₀C₀` expands to `x⁵+x⁴−5x³−4x²+6x+3`, which is the
  circle `A₀` of §0.1. The recovery therefore uses no division and in
  particular never inverts `D₁` or `D₂`.
- The overlap equality `E₂D₁ = E₁D₂ + E₁E₂` holds at the recovered
  values: both sides are `x`.
- `E₂ = E₁²` fails at them: `E₁² = 1` and `E₂ = −1`, which differ in
  every ring where `2 ≠ 0`. This is the inconsistency of [K0] §2.3, and
  is why the equations are derived from graph overlaps here.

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

Source: [SS] Theorem 5, G₂ recognition theorem.

**Checks.**

- The normalization keeps the square coefficient: `e₁ · (e₁⁻¹ a) = a`
  for a unit `e₁`, so the target parameter `e₁⁻¹a` determines `a` and
  the functor's source `G₂(R, e₁⁻¹a)` is not a loss of information.
  This is `recognitionParameter_mul` in `Suggested.lean`.
- The hypotheses constrain only the box spaces through five boundary
  points, so they cannot see a morphism that the target kills at six or
  more. That is why §1.2 claims fullness and not faithfulness, and why
  the faithfulness of §2.1 is proved from lifted bases in *every* Hom
  space instead.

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
This tower construction is the pivotal one and is carried out here: it
differs from the inverse-limit category of
DeligneSkeinRecognitionAndDeformations §4.2, which is built for ribbon
towers of Sₜ deformations and carries a braiding, whereas a finite-order
deformation of G₂(ℂ,x) is pivotal with no chosen braiding. Nothing of
§4.2 is used; only the nilpotent lifting of §0.3 is imported.
Compatible coefficient coordinates produce a parameter x(h) and
a compatible tower of equivalences; construct the induced completed
pivotal equivalence. Arbitrary unrelated finite-order equivalences
do not constitute a formal classification.

*Needs:* §§0.1–0.2, 1.2, 2.1;
DeligneSkeinRecognitionAndDeformations §0.3;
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

Source: [IRT] Proposition 9.1.1 (= Proposition 7.3 of arXiv:0901.0827),
idempotent lifting modulo a nilpotent ideal, uniquely up to conjugation
by 1+I, as cited by [SS] §2.2.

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
surjectivity at every small level. Here k is [MW]'s level index, so
that the squared quantum parameter is a primitive (k+12)-th root of
unity. At k=−2, the product of one braided Fibonacci category with
itself has the G₂,k fusion rules for V=X⊠X, and the two mixed simple
channels of V² have the same braiding scalar. For braided Fibonacci
categories A and B, let r_A, r_B be the braiding eigenvalues on the τ
channel of τ⊗τ, so that the unit channel carries r_A², r_B². The four
channels 1⊠1, τ⊠1, 1⊠τ, τ⊠τ of V² then carry r_A²r_B², r_Ar_B²,
r_A²r_B and r_Ar_B, and the two mixed ones agree exactly when
r_A=r_B, that is for the self-product. There the B₂ group-algebra
image cannot separate them, so it is not the full four-dimensional
endomorphism algebra. For the product of the two Galois-conjugate
Fibonacci categories, r_A=e^(3πi/5) and r_B=e^(πi/5), the four scalars
are e^(8πi/5), −1, e^(7πi/5) and e^(4πi/5): all distinct, and B₂ does
generate. Finite reconstruction therefore requires the actual
small-level exceptions and does not supply the entire Lusztig tilting
comparison here.
Likewise the differential of v↦v²+v⁻² vanishes at v⁴=1:
pivotal variation of x is not automatically ribbon variation of v.

## Exact supplier contracts

- **SpidersAndWebs §§0.1–0.3, 0.5, 7.1–7.4:** actual graph presentations,
  generated tensor ideals, universal coefficient comparison, localized
  confluence, generic fundamental Hom comparison, polynomial one-colour bases.
- **DeligneSkeinRecognitionAndDeformations §§0.1–0.3:** marked trivalent
  evaluation and functor data, integral rescaling, nilpotent basis and
  idempotent lifting. Its §4.2 is *not* a supplier here: that section builds
  the inverse-limit category for ribbon towers of Sₜ deformations, and the
  pivotal braiding-free tower of §2.2 is constructed in this roadmap.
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
  arXiv:2609.19329v1](https://arxiv.org/abs/2609.19329v1): Lemma 2.2
  (trivalent generation), Definition 2.6 and Lemma 2.7 (rescaling),
  Definition 2.8 (marking), Definition 3.1 (the polynomial G₂
  presentation), Proposition 3.2 (the non-elliptic basis), Theorem 5
  (recognition), Corollary 3.5 and Remark 3.6 (the deformation
  corollary). There is no journal version; v1 is what was read.
- [K] G. Kuperberg, [*Spiders for rank 2 Lie algebras*,
  arXiv:q-alg/9712003](https://arxiv.org/abs/q-alg/9712003), §4,
  Theorems 5.1, 5.3 and 6.10; Comm. Math. Phys. 180 (1996), 109–151.
- [K0] G. Kuperberg, [*The quantum G₂ link invariant*,
  arXiv:math/9201302](https://arxiv.org/abs/math/9201302), §2.3:
  the adjacent-face coefficient equations. The arXiv version's second
  two-pentagon equation of §2.3 is the inconsistent one discussed in
  §1.1; derive the graph identities instead of quoting it.
- [SW] A. Sikora and B. Westbury, [*Confluence theory for graphs*,
  arXiv:math/0609832](https://arxiv.org/abs/math/0609832),
  §§2–3, Definition 7.1 and Theorem 7.2.
- [MW] L. Martirosyan and H. Wenzl,
  [*Reconstruction of tensor categories of type G₂*,
  arXiv:2510.09922v1](https://arxiv.org/abs/2510.09922v1),
  §§6.4–6.6 for graph/representation normalization. Citations here are to
  v1, and v3 changes both points this roadmap raises: the vertex bigon of
  §6.4 becomes −[3](q⁴+q⁻⁴) in §6.6, matching Kuperberg's sign, and the
  all-n braid surjectivity of Theorem 5.10 becomes Theorem 5.5 with the
  hypothesis k ≥ 1. The blanket finite reconstruction assertion is not
  used here in either version: the k=−2 counterexample above is what
  prevents all-n braid surjectivity as v1 Theorem 5.10 states it.
- E. C. Rowell, [*Unitarizability of premodular categories*,
  arXiv:0710.1621v3](https://arxiv.org/abs/0710.1621v3), §3.2:
  the ℓ=10 G₂ fusion rules agree with a product of two Fibonacci
  even-label SL₂ categories.
- [IRT] P. Etingof, O. Golberg, S. Hensel, T. Liu, A. Schwendner, D. Vaintrob
  and E. Yudovina, *Introduction to Representation Theory*, AMS Student
  Mathematical Library 59 (2011), Proposition 9.1.1; the same statement is
  Proposition 7.3 of [arXiv:0901.0827](https://arxiv.org/abs/0901.0827).
  This, not Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, is the
  book [SS] §2.2 cites for idempotent lifting: Proposition 9.1.1 of
  *Tensor Categories* is about Hochschild cohomology of separable algebras
  and says nothing about idempotents.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
