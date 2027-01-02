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

## Conventions and ownership boundary

- A semisimplification `S : C ⥤ C̄` is the monoidal quotient by the tensor
  ideal `N(C)` of negligible morphisms. Its simple objects are the images of
  nonzero-dimensional indecomposables under the hypotheses of
  `QuantumGroupsAtRootsOfUnity` §9.1.
- In this roadmap, a tensor functor has the exactness convention of EGNO. The
  semisimplification functor itself is monoidal but in general not exact, so
  it must not be silently used as a tensor functor in this narrower sense.
- A splitting of `S:C⥤C̄` is an additive (`k`-linear) monoidal functor
  `S*:C̄⥤C` with a monoidal natural isomorphism `S* ⋙ S ≅ 𝟭 C̄`; `⋙` means apply the left
  functor first. The reverse composite `S ⋙ S*` is an endofunctor of `C`
  and need not be its identity. A representative-preserving splitting also
  has `S*(S(X))≅X` for each nonzero-dimensional indecomposable `X`;
  this extra property is required by §2.2 and is not inferred from a section.
- The categorical radical `rad(C)(X,Y)` is the intersection of the Jacobson
  radical of `End(X⊕Y)` with `Hom_C(X,Y)`; it is the morphism ideal
  `TauCeti.jacobsonRadicalIdeal` of RepresentationTheory/ArtinAlgebras §0.6.
  Equality `N(C)=rad(C)` is stronger than the assertion that negligible
  objects vanish in the quotient.
- Every assertion involving a categorical dimension uses the chosen pivotal
  or spherical structure. A group action must preserve that structure before
  traces can be averaged.
- `TensorGroupActionsAndEquivariantization` owns the construction of `C^L`;
  `FiniteTensorAndExactModuleCategories` owns standard finite tensor-category
  adjoints. This roadmap owns their interaction with negligible morphisms.

## Layer 0: quotient descent and splitting interfaces

### 0.1 Preservation of a tensor ideal

For monoidal preadditive categories `C,D`, tensor ideals `I,J`, and an
additive strong monoidal functor `F:C⥤D`, define `PreservesMonoidalIdeal F I J` by

`f∈I(X,Y) ⇒ F(f)∈J(FX,FY)`.

Prove stability under identity functors, composition and monoidal natural
isomorphism. Construct the descended monoidal functor `C/I ⥤ D/J`, prove the
commuting square with the quotient functors, and state its uniqueness among
functors with that square. Do not infer ideal preservation merely from
mapping negligible objects to negligible objects: negligible morphisms need
not be exactly the morphisms factoring through negligible objects.

The descended functor and its commuting square are a corollary of pinned
declarations: the lift of an additive functor through a morphism ideal
(`TauCeti.MorphismIdeal.lift`, `CategoryTheory.Functor.kerIdeal`,
`TauCeti.MorphismIdeal.quotientFunctor_map_eq_zero_iff`) and the monoidal
structure of that lift (`CategoryTheory.Quotient.liftMonoidal`). The uniqueness
statement and the stability under monoidal natural isomorphism are this
section's own.

*Needs:* Tau Ceti `MonoidalIdeal`, `MonoidalQuotient` and
`toMonoidalQuotient`, `TauCeti.MorphismIdeal.lift`,
`CategoryTheory.Functor.kerIdeal` and `CategoryTheory.Quotient.liftMonoidal`;
`QuantumGroupsAtRootsOfUnity` §9.1.

Source: [EO] §§2.1, 3.2--3.3.

### 0.2 Monoidal splittings

Define a monoidal splitting of `S:C⥤C̄` to be an additive (`k`-linear)
monoidal functor `S*:C̄⥤C` and a monoidal natural isomorphism `S*⋙S≅Id_C̄`.
Additivity is part of the definition: it is used in the reverse implication of
§2.2, and it does not follow from monoidality (`X ↦ X⊗X` on a symmetric
category is monoidal and not additive). The sections of [AK] 12.1.1 and 13.2.1
are functors of `K`-linear categories, so §2.1 provides it. Separate a section
from an equivalence: `S*` need not make `C` semisimple and the reverse
composite need not be the identity. Prove transport under monoidal
equivalences of source and target.

*Needs:* 0.1 and Mathlib monoidal functors and monoidal natural isomorphisms.

Source: [EO] §3.1.

## Layer 1: André--Kahn splitting and reductive envelopes

### 1.1 Tannakian splitting in characteristic zero

Let `C=Rep_k(G)` for an affine proalgebraic group over an algebraically closed
field `k` of characteristic zero. The semisimplification of QuantumGroupsAtRootsOfUnity
§9.1 needs indecomposables with residue field `k`; this fails over `ℚ`, where the
two-dimensional irreducible representation of `ℤ/3` has endomorphism ring `ℚ(ζ₃)`. Prove that its semisimplification functor admits a splitting `S*` which
is a surjective symmetric tensor functor, sends the image of each
indecomposable back to that indecomposable, and satisfies `S*⋙S≅Id` with the
formal composition convention of §0.2.

Record two negative controls. In positive characteristic, the splitting can
fail because `Ver_p` has nonintegral Frobenius--Perron dimensions. For
`Rep(GL(n|1))`, a symmetric splitting can fail because a nonzero negligible
exterior power is killed by semisimplification.

The monoidal section is §2.1 applied to `Rep_k(G)`, where `N = rad` because
dimensions are positive integers.

*Needs:* 0.2, 2.1, 4.5; TannakianCategories §§1.2, 2.2;
NonsymmetricTannakaReconstruction §§1.1, 2.1–2.3;
QuantumGroupsAtRootsOfUnity §9.1.

Source: [EO] Theorem 3.1 and
Remark 3.9(1); [AK] Theorems 1–2.

**Check.** For `char k=p≥5`, `Ver_p` has nonintegral Frobenius–Perron
dimensions and supplies the positive-characteristic obstruction.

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

*Needs:* 1.1; TannakianCategories §§1.2, 2.2.

Source: [EO]
Definition 3.2, Theorem 3.3, Corollary 3.7 and Definition 3.8; [AK]
Theorems 3--4.

### 1.3 The additive group adapter

Over `ℂ`, identify the semisimplification of `Rep(G_a)` with `Rep(SL₂)` by sending
unipotent Jordan blocks to the corresponding simple `SL₂`-modules. Show that
the reductive-envelope factorization specializes to the group-level
Jacobson--Morozov homomorphism and its centralizer-conjugacy uniqueness.

This section is an adapter only. It consumes the group-level theorem from
`NilpotentOrbits` §2.1 and does not schedule a second proof of
Jacobson--Morozov or of the classification of nilpotent orbits.

For the group-level adapter over `ℂ`, consume the integration of the
`sl₂`-triple to `SL₂→G` from NilpotentOrbits §2.1. This section owns
only the finite exponential/logarithm comparison between the prescribed
unipotent element and the nilpotent element, and proves that their
centralizers agree; it does not schedule the integration theorem again. Retain the connected-centralizer
conjugacy hypothesis of NilpotentOrbits §2.1; the broader envelope uniqueness
is the distinct conclusion of §1.2.

*Needs:* 1.2; NilpotentOrbits §2.1 (complex connected-group triple form);
QuantumGroupsAtRootsOfUnity §10.5 (characteristic-zero `SL₂` representations).

Source: [EO] Example 3.5 and Proposition 3.6.

## Layer 2: general splitting criteria

### 2.1 Negligible ideal versus categorical radical

Let `k` be an algebraically closed field and `C` a `k`-linear, Hom-finite,
idempotent-complete additive rigid pivotal category with `End(𝟙)=k`, as in
[AK] Théorème 2(b) of the introduction. Assume the hypotheses of
QuantumGroupsAtRootsOfUnity §9.1:
Krull–Schmidt decompositions, local endomorphism rings of indecomposables
with residue field `k`, vanishing left trace on nilpotent endomorphisms, and
`leftDim X=0 ↔ rightDim X=0` for indecomposable `X`.
With precisely these hypotheses, prove that if `N(C)=rad(C)`, equivalently if there is no nonzero
indecomposable object of dimension zero, then the semisimplification functor
has a representative-preserving monoidal splitting. Record the section's
identity-on-objects construction in [AK] Theorem 13.2.1, so the isomorphism
`S*(S(X))≅X` is an explicit part of the conclusion, not a consequence of
being merely a section.

Keep the equality of morphism ideals explicit. It cannot be replaced by the
weaker assertion that every zero-dimensional object becomes zero. This section
owns only the comparison `N(C)=rad(C)` under the zero-dimension hypothesis:
compare the characterization of negligible morphisms of [EO] Lemma 2.2 with the
matrix description of the radical in RepresentationTheory/ArtinAlgebras §0.6.

*Needs:* 0.2; QuantumGroupsAtRootsOfUnity §9.1;
RepresentationTheory/ArtinAlgebras §§0.2–0.3 and 0.6 (Krull–Schmidt
decompositions, uniqueness, and the radical ideal `TauCeti.jacobsonRadicalIdeal`
with `TauCeti.mem_jacobsonRadical_iff_not_isIso` and
`TauCeti.mem_jacobsonRadical_iff_forall_not_isIso`).

Source: [EO] Theorem 3.10
and Lemma 2.2; [AK] Theorems 12.1.1 and 13.2.1.

### 2.2 Closure criterion for nonzero-dimensional indecomposables

For `C` with exactly the hypotheses of §2.1, prove the equivalence between:

1. every indecomposable summand of the tensor product of two
   nonzero-dimensional indecomposables again has nonzero dimension;
2. the semisimplification functor admits a representative-preserving monoidal
   splitting: `S* ⋙ S ≅ 𝟭 C̄` monoidally and `S*(S(X))≅X` for every
   indecomposable `X` with `leftDim X≠0`.

For (1) ⇒ (2), take the full additive subcategory generated by the
nonzero-dimensional indecomposables. Condition (1) makes it monoidal, its
negligible ideal is its radical, and §2.1 gives the representative-preserving
section; compare its quotient with `C̄` and include it into `C`.
For (2) ⇒ (1), decompose `X⊗Y≅T_good⊕T_bad` by Krull–Schmidt, with every
summand of `T_good` nonzero-dimensional and every summand of `T_bad`
zero-dimensional. The quotient kills `T_bad`. Applying the section, which is
additive, and its representative-preservation witnesses gives `X⊗Y≅T_good`. Cancellation
then forces `T_bad` to be zero. A plain monoidal section does not supply
these witnesses, and no equivalence for that weaker notion is asserted.

*Needs:* 2.1; QuantumGroupsAtRootsOfUnity §9.1; RepresentationTheory/ArtinAlgebras §§0.2–0.3.

Source: [EO] Corollary 3.11, with the representative-preservation used in
its reverse proof made explicit; [AK] Theorem 13.2.1 through §2.1.

### 2.3 Universal cosemisimple Hopf envelope

Let `H` be a Hopf algebra over an algebraically closed field `k` whose squared
antipode is conjugation by a character, giving a pivotal structure on
finite-dimensional `H`-comodules, and assume that no nonzero indecomposable
comodule has vanishing left or right dimension. Both are needed: condition (2)
of [EO] Theorem 2.6 can fail for comodules over an infinite-dimensional Hopf
algebra ([EO] Remark 2.9(1)), so §2.1 applies only under this assumption.
Construct a cosemisimple Hopf algebra `H̄` and a surjection `s:H̄→H`, and
identify `Corep(H̄)` with the semisimplification of `Corep(H)`. Prove that
every Hopf algebra map `H'→H` from a cosemisimple Hopf algebra factors through
`s`, and that the factorization is unique in the form of §1.2: the induced
tensor functor `Corep(H')⥤Corep(H̄)` is determined up to monoidal isomorphism
(it is `S` composed with the functor induced by `H'→H`), and `(H̄,s)` up to the
corresponding conjugacy. The factorizing map itself is not unique: for
`H=O(G_a)` over `ℂ`, `H̄=O(SL₂)` by §1.3, and for `H'=O(SL₂)` both the identity
and `Ad(u)*` with `u` upper unipotent factor `s`. [EO] Proposition 3.12 states
unique factorization; that is corrected here.

The map `s:H̄→H` induces `Corep(H̄)⥤Corep(H)` by corestriction,
`ρ↦(id⊗s)∘ρ`, and this covariant functor is the splitting. The
semisimplification functor goes the other way and is not induced by a
Hopf-algebra map. Construct the pivotal structure from the specified
character and squared-antipode identity in this section; do not import
representation-category variance into the comodule carrier.

*Needs:* 1.2, 2.1, 4.5; NonsymmetricTannakaReconstruction §§0.1–0.2, 1.1–1.2,
2.1–2.4 (finite-dimensional comodules, reconstruction and duals).

Source: [EO]
Proposition 3.12, with the uniqueness corrected as above.

## Layer 3: finite-group equivariantization

### 3.1 Descent of a spherical group action

Let a finite group `L` act on a spherical tensor category `C` by functors
preserving its spherical structure. Prove that the action preserves
negligible morphisms and descends to `C̄`. This section constructs the
coherent action on the quotient. Construction of the comparison functor
`overline(C^L)⥤C̄^L` is in §3.2 under `|L|≠0` in `k`.

Track the spherical-preservation witness; a merely monoidal action need not
preserve the trace pairing.

*Needs:* 0.1; QuantumGroupsAtRootsOfUnity §9.1;
TensorGroupActionsAndEquivariantization §1.1; Tau Ceti spherical traces.

Source: [EO]
§3.2, between Lemma 3.14 and Proposition 3.15.

### 3.2 Semisimplification commutes with equivariantization

With the action of §3.1, work over an algebraically closed coefficient
field `k`, retaining the standing field hypothesis of [EO] §2.2 and
TensorGroupActionsAndEquivariantization §1.2, and assume `|L|≠0` in `k`.
Construct the comparison `overline(C^L)⥤C̄^L`. Prove it is a tensor equivalence. The proof must use the Reynolds average
`|L|⁻¹ Σ_(γ∈L) γ(h)` to detect negligibility after forgetting equivariance,
then classify simples by an orbit representative, its stabilizer and an
irreducible projective representation for the stabilizer's cocycle.
For the general semisimple quotient, adapt the finite-orbit classification
of TensorGroupActionsAndEquivariantization §1.2, retaining its cocycle;
no finiteness of the entire set of simple objects is inferred.

Prove the needed twisted Maschke and projective-dimension nonvanishing
lemmas here under the invertible group-order assumption, using the finite
stabilizer and its scalar cocycle; ordinary representations cannot replace
projective ones. The invertibility of `|L|` is used both in averaging and
in these stabilizer lemmas.

**Check.** For the trivial action of `L=ℤ/p` on `Vec_k`, `char k=p≥5`,
the regular representation has negligible identity in `Rep_k(L)` but its
underlying identity on `k^p` is not negligible in `Vec_k`. Thus the
comparison is not scheduled without the order hypothesis.

*Needs:* 3.1, 4.5; QuantumGroupsAtRootsOfUnity §9.1;
TensorGroupActionsAndEquivariantization §§1.1–1.2;
CohomologyOfGroups Layer 6; RepresentationTheory/InductionRestriction Layer 7.

Source: [EO] Proposition 3.15.

### 3.3 Group-extension corollary

For a finite group `G`, a normal subgroup `N` and `L=G/N`, consume the
coherent `L`-action on `Rep_k(N)` and tensor equivalence
`Rep_k(G)≃Rep_k(N)^L` from TensorGroupActionsAndEquivariantization §1.1b.
When `|L|≠0` in `k`, deduce

`overline(Rep_k(G)) ≃ overline(Rep_k(N))^L`.

Do not replace the equivariantization by representations of a semidirect
product unless the extension is actually split.

*Needs:* 3.2; TensorGroupActionsAndEquivariantization §1.1b.

Source: [EO] Lemma 3.14 and Corollary
3.16.

## Layer 4: surjective tensor functors

### 4.1 Index and a dimension-scaling right adjoint

Let `F:C⥤D` be a surjective tensor functor between finite spherical tensor
categories over an algebraically closed field `k`, as in [EO] §§2.2 and 3.3, and
`I:D⥤C` its right adjoint. Define the index
`d=dim(I(𝟙))`. Say that `I` is dimension-scaling when
`dim(I(V))=d·dim(V)` for every `V`.

Construct the functorial projection-formula isomorphism
`I(F(Y))≅I(𝟙)⊗Y`. If `d≠0` and `I` is dimension-scaling, deduce
`dim_D(F(Y))=dim_C(Y)` from
`d·dim_D(F(Y))=dim_C(I(F(Y)))=d·dim_C(Y)`. Keep the chosen right
adjoint in the data: an arbitrary numerical scalar without the adjunction
does not imply the projection formula.

*Needs:* FiniteTensorAndExactModuleCategories §§0.3, 0.5; Tau Ceti pivotal
dimensions.

Source: [EO] Definitions 3.18--3.19 and Proposition 3.20(i).

### 4.2 Trace scaling and preservation of negligible morphisms

For the finite spherical tensor categories, surjective tensor functor and
chosen right adjoint of §4.1, explicitly assume `d≠0` and that `I` is
dimension-scaling. Prove `Tr_C(I(h))=d·Tr_D(h)` for every endomorphism
`h:V→V` by generalized-eigenobject decomposition and nilpotence. Use the projection formula to show that `I(F(f))` is
negligible whenever `f` is, and use `d≠0` to conclude that `F(f)` is
negligible. Apply §0.1 to construct the descended tensor functor
`F̄:C̄⥤D̄`.

The conclusion is about every negligible morphism, not only negligible
endomorphisms or zero-dimensional objects.

**Check.** Over a field of characteristic not 2, in `Vec_(ℤ/2)` with standard
spherical structure on `C` and the
sign-twisted structure on `D`, `F=I=Id` has index one but is not
dimension-scaling. The odd line has dimensions `1` and `−1`; neither
dimension nor trace preservation follows from the nonzero index alone.

*Needs:* 0.1, 4.1 and 4.5 (trace vanishing for nilpotents);
QuantumGroupsAtRootsOfUnity §9.1; FiniteTensorAndExactModuleCategories §§0.3, 0.5.

Source: [EO] Proposition 3.20(ii), Lemma 3.21 and
Corollary 3.22.

### 4.3 Restriction along an involutive Hopf subalgebra

Let `K≤H` be finite-dimensional involutive Hopf algebras over an algebraically
closed field. Give `Rep(H)` and `Rep(K)` their ordinary spherical structures.
First prove the Nichols–Zoeller freeness theorem as a target owned here:
for a finite-dimensional Hopf algebra `H` over a field `k` and a Hopf
subalgebra `K`, both the left and right `K`-modules `H` are free, of a
finite rank `d` satisfying `dim_k(H)=d·dim_k(K)`.
Source: [NZ], main freeness theorem, pp. 381–385; [EO] immediately before
Corollary 3.23. No involutivity is needed for this freeness input.
Then identify the
right adjoint of restriction with coinduction and prove it scales dimensions
by `d`. If `d≠0` in the field, deduce a tensor functor

`overline(Rep(H)) ⥤ overline(Rep(K))`.

State separately that restriction is surjective in the tensor-category sense;
it is not generally essentially surjective on underlying module categories.
*Needs:* 4.2, 4.4; Tau Ceti `Subalgebra.IsHopfSubalgebra`; FiniteTensorAndExactModuleCategories
§§0.3, 0.5; NonsymmetricTannakaReconstruction §1.3 (finite dual comparison).

Source: [EO] Corollary 3.23.

### 4.4 Representation categories of finite-dimensional Hopf algebras

QuantumGroups §8.5 already owns the category of finite-dimensional modules
over a Hopf algebra `H` over a field `k`, and the pinned Tau Ceti has it as
`TauCeti.FiniteHopfModuleCat k H`: its monoidal `k`-linear structure, its
duals (`rigidCategory`, for bijective antipode), the pivotal structure
`pivotalCategory` of a grouplike `g` with `S²(a)=g a g⁻¹`, and the traces
`leftDim_eq_smul`, `rightDim_eq_smul` (`leftDim M=Tr_M(g⁻¹)`,
`rightDim M=Tr_M(g)`, the library's convention used throughout this roadmap)
and `sphericalCategory_iff`. This section uses that carrier and adds only what
neither has.

Over any field `k`, for finite-dimensional `H`, prove that for involutive `H`
(`S²=id`, `g=1`) the pivotal structure is spherical with the ordinary
dimensions, projected to `k`, from `sphericalCategory_iff` at `g=1`. For a
Hopf subalgebra `K≤H` containing `g`, give `Rep(K)` the pivotal structure of
the same `g` (which satisfies `gxg⁻¹=S²(x)` on `K`), and prove that
restriction `Rep(H)⥤Rep(K)` is an exact monoidal functor preserving these
pivotal structures, with right adjoint `V ↦ Hom_K(H,V)`. The hypothesis
`g∈K` is needed: for `H=ℂ[C₂]` with generator `u`, `g=u` and `K=ℂ·1`, the
sign module has dimension `-1` in `Rep(H)` and `1` in `Rep(K)=Vec`. The use in
§4.3, involutive `H` with `g=1`, satisfies it. Over an algebraically closed
`k`, prove that `Rep(H)` is a finite tensor category in the sense of
FiniteTensorAndExactModuleCategories.

*Needs:* QuantumGroups §8.5; FiniteTensorAndExactModuleCategories §§0.1, 0.3;
Tau Ceti `TauCeti.FiniteHopfModuleCat` and `Subalgebra.IsHopfSubalgebra`.

Source: [EO] Remark 2.9(1) and the paragraph before Corollary 3.23.

### 4.5 Traces of nilpotent endomorphisms

In an abelian rigid pivotal category over `k` with exact tensor product,
prove that the left trace of a nilpotent endomorphism vanishes, by additivity of
the trace on exact sequences applied to the kernel filtration of the
endomorphism. Deduce that a `k`-linear category with `End(𝟙)=k` admitting a pivotal
monoidal functor to a nonzero such category satisfies the nilpotent-trace hypothesis of
QuantumGroupsAtRootsOfUnity §9.1. This supplies that hypothesis for `Rep(H)`
(§4.4), `Rep_k(G)`, `Corep(H)` and `C^L` before §9.1 is applied to them in
§§1.1, 2.3, 3.2, 4.2 and 4.3.

*Needs:* Tau Ceti pivotal traces.

Source: [EO] Remark 2.9(2), citing [EGNO] Proposition 4.7.5.

## Dependency order and completion criterion

The critical path is 0.1, 4.1 and 4.5 → 4.2 → 4.3, with 4.4 → 4.3. The
splitting path is 0.2 → 2.1 → 1.1 → 1.2 → 2.3, with 2.1 → 2.2. The equivariantization path is 3.1 → 3.2 →
3.3. The roadmap is complete only when the comparison equivalences and
descended functors are constructed on the native quotient categories, not
merely asserted on Grothendieck rings or on isomorphism classes of objects.

## Exact prerequisite contracts

- QuantumGroupsAtRootsOfUnity §9.1 supplies the negligible tensor ideal,
  native quotient and split-simple correspondence; vanishing of traces of
  nilpotents is a hypothesis there, supplied here by §4.5.
- RepresentationTheory/ArtinAlgebras §§0.2–0.3 supply Krull–Schmidt
  decomposition, uniqueness and cancellation, and §0.6 the radical ideal
  `TauCeti.jacobsonRadicalIdeal` with its matrix description. §2.1 here owns
  only the comparison `N(C)=rad(C)` and §2.2 its good-summand adapter.
- TannakianCategories §§1.2, 2.2 supply symmetric reconstruction;
  NonsymmetricTannakaReconstruction §§0.1–0.2, 1.1–1.2, 2.1–2.4 supply
  comodule carriers, coends, reconstruction and duals, and §1.3 the finite case
  `C ≃ End(ω)-mod` used in §4.3.
- TensorGroupActionsAndEquivariantization §§1.1, 1.1b, 1.2 supply coherent
  actions, the finite-extension equivalence and projective stabilizer data.
  §3.2 here owns the averaging and twisted-stabilizer lemmas needed by the comparison.
- CohomologyOfGroups Layer 6 supplies group cochains and factor sets, and
  RepresentationTheory/InductionRestriction Layer 7 projective representations
  and twisted group algebras, for the stabilizer cocycles of §3.2.
- FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5 supply the progenerator
  model of a finite category and chosen adjoints. QuantumGroups §8.5 owns `Rep(H)`
  with its tensor, dual and pivotal structures (Tau Ceti
  `TauCeti.FiniteHopfModuleCat`); §4.4 here owns its finiteness, restriction to
  a Hopf subalgebra and coinduction, and §4.3 Nichols–Zoeller freeness.
- The complex unipotent/logarithm adapter in §1.3 consumes the triple form
  of NilpotentOrbits §2.1 and the `SL₂` representation comparison of
  QuantumGroupsAtRootsOfUnity §10.5.

## References

- **[EO]** P. Etingof and V. Ostrik, *On Semisimplification of Tensor
  Categories*, arXiv:1801.04409v4, especially §§2.1--2.3 and 3.1--3.3.
- **[AK]** Y. André and B. Kahn, *Nilpotence, radicaux et structures
  monoïdales*, Rend. Sem. Mat. Univ. Padova 108 (2002), as cited with exact
  theorem numbers by [EO] §3.1.
- **[EGNO]** P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor
  Categories*, especially §§4.15 and 6.1--6.3 for equivariantization, finite
  tensor categories and surjective tensor functors.

- **[NZ]** W. Nichols and M. B. Zoeller, *A Hopf algebra freeness theorem*,
  Amer. J. Math. 111 (1989), 381–385.
