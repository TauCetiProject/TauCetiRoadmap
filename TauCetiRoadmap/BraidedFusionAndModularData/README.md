# Roadmap: braided fusion categories and modular data

**Summary.** This roadmap develops centralizers in braided fusion categories,
the Müger centre, and the equivalence between trivial transparent centre,
factorizability and invertibility of the modular S-matrix. For modular
categories it proves the S-matrix square identity, Verlinde formula, Gauss-sum
relations and the resulting projective action of the modular group. For an
arbitrary fusion category, §4.7 proves the cyclotomic character-value theorem
for its Grothendieck ring by passing through its centre.

Layer 0, the pivot-free part of 1.2 and §1.5 work over any algebraically
closed field `k` of characteristic zero; §1.5 identifies the invertible objects of a
nondegenerate braided fusion category with the tensor automorphisms of its identity functor,
so that such a category with no nontrivial invertible object has at most one pivotal
structure, and that one is spherical. Trace/matrix Layers 1.1, 2 and §§3.1–3.2 work over `ℂ`;
§3.3 proves the pre-modular fusion-character and transparent-centre
criteria, followed by the modular matrix identities over general `k`,
without a square-root normalization. Braided fusion categories need not start with a
pivotal structure; the modular-data layers explicitly assume a spherical
structure and its ribbon twist. PivotalSpherical supplies traces, dimensions,
ribbon compatibility and the fusion centre. Existing braided and centre APIs
are reused. TensorMoritaAndCentres supplies broader centre comparisons but
is not needed to derive Verlinde from a modular category. Layers 0–1 build
centralizers, S-data and the invertible-object results of §1.5; Layers 2–3
prove modular identities and the centre
example, followed by Gauss sums and the projective modular-group action. Layer 4 proves finite-order twists and projective character estimates: its pivot-free assertions are over algebraically closed characteristic-zero fields, and its positive spherical S-entry assertions are over ℂ.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

- Write L²(X)=ᘁ(ᘁX) for the double left dual, with its specified tensorator.
  This is Mathlib's handedness, where prefix `ᘁX` is the left dual and postfix
  `Xᘁ` the right dual, so `Xᘁᘁ` is the double right dual used by
  PivotalSpherical; §4.3 transports the right Drinfeld isomorphism to L².
- Use the existing fusion, braided, pivotal and spherical APIs. A fusion
  subcategory is full and replete, closed under tensor, duals, finite sums
  and direct summands, and contains the unit.
- `X,Y` centralize each other iff the double braiding on `X ⊗ Y` is the
  identity. With Lean composition order this is
  `β_(X,Y).hom ≫ β_(Y,X).hom = 𝟙 (X ⊗ Y)`.
- For spherical braided `C`, use the unnormalized matrix
  `S_ij = trace(β_(S_i,S_j).hom ≫ β_(S_j,S_i).hom)`, read as a complex
  scalar via `End(𝟙) ≃ ℂ`, and
  `d_i = dim(S_i)`. Thus `S_0i = d_i`, not `d_i / sqrt(dim C)`.
- `E_ij` is one iff `S_i ≅ S_jᘁ`, and zero otherwise.
  `T_ii = θ_i⁻¹`, following [EGNO] §8.16. This fixes which Gauss sum occurs
  in `(ST)^3`; using `θ_i` would change that convention.

## Layer 0: fusion subcategories and centralizers

### 0.1 Centralizer structure

For a full fusion subcategory `D`, construct `D'` with the natural inclusion,
and prove closure under tensor, duals, finite sums and direct summands.
Give the inherited abelian, linear, rigid and fusion structures. Prove
that centralization is symmetric, centralizers reverse inclusion, and
`D ⊆ D''`, including the comparison of intersections and full subcategories. Construct
the transparent centre `C'`, its symmetric braiding and the canonical
finite-vector-space embedding. Prove its characterization by transparent
simple classes. *Needs:* existing braided/rigid and split simple-family APIs;
[EGNO] Definition 8.20.1 and the statement in §8.20 that D′ is
a fusion subcategory; closure and inherited-structure proofs are targets here.

### 0.2 The central tensor functor

Construct the braided functor `C ⊠ C^revBraided → Z(C)` using the two
half-braidings. Here `revBraided` has braiding
`β^rev_(X,Y) = (β_(Y,X))⁻¹` on the same tensor category; neither arrows nor
tensor order are reversed. Supply tensorators,
half-braiding coherence and full-faithfulness comparison with `C'`.
Give the braided Deligne product and the induced braided functor from
two centralizing braided images as explicit targets, not presumed APIs.
*Needs:* 0.1, FiniteTensorAndExactModuleCategories §0.4 for the
finite Deligne product and PivotalSpherical §6.4 for its fusion comparison;
[EGNO] §§8.6 and 8.20. Construct centre dimension/finiteness inputs used
in its equivalence proof through the cited PivotalSpherical contracts.

### 0.3 Projective centralizer structure

For simple X,Y define projective centralization by double braiding being λ·id_(X⊗Y) for a nonzero scalar λ. Prove symmetry and uniqueness of λ, its multiplication on tensor products, inversion under duality and compatibility with simple summands. Define the projective centralizer of a fusion subcategory by testing all its simple objects. Prove that it is a fusion subcategory and that the projective centralizer of D equals (D_ad)′. Consume the commutator subcategory generated by the simple X with X⊗Xᘁ in D, together with its unit, dual and multiplication closure and the two elementary adjoint/commutator inclusions, from BasedRingsAndFusionGradings §§3.2 and 3.4, which construct them for a commutative fusion ring and transfer them through the simple basis to braided fusion categories; do not restate that construction here. The braided projective-centralizer identification above is this roadmap's own result. Ordinary and projective centralization agree when the scalars are one; they are different notions.

*Needs:* §0.1; BasedRingsAndFusionGradings §§3.2 and 3.4 for the commutator subcategory, its closure and the adjoint/commutator inclusions; Tau Ceti categorical adjoint and universal grading, native braided and scalar Hom APIs.

**Check.** In a pointed braided category every pair of simples projectively centralizes; the ordinary centralizer still detects bicharacter value one.

Source: [EGNO] §8.22; [DGNO] Lemma 3.15, Definitions 3.18–3.19 and Propositions 3.22 and 3.25.

## Layer 1: S-data and nondegeneracy

### 1.1 Trace and fusion identities

Under a spherical structure, construct `S`, prove symmetry, duality and
unit-row formulas, and show independence of simple representatives.
Establish the multiplicative character identities
`h_j(i)=S_ij/d_j`, using `TauCeti.leftDim_ne_zero_of_surjective` for the
simple-dimension nonvanishing stated by PivotalSpherical §6.1 and the
fusion-coefficient relation. Distinguish the ordinary trace-pairing
nondegeneracy from invertibility of this matrix.
*Needs:* Layer 0, PivotalSpherical §6.1, existing spherical traces and split Grothendieck ring;
[EGNO] §§8.13–8.14.

### 1.2 Transparent centre and factorizability

Over algebraically closed characteristic-zero `k`, without a pivotal
assumption, prove that `C' ≃ Vec_k` iff the functor
in 0.2 is a braided equivalence. Prove its full faithfulness under the trivial-centre hypothesis by comparing
the intersection of the two central images with `C'`, then use the
Frobenius–Perron dimension equality to prove it is an equivalence.
Own the fully faithful equal-FP-dimension tensor-functor criterion
([EGNO] Proposition 6.3.3), and consume the product identity from
FiniteTensorAndExactModuleCategories §0.5. The pivot-free criterion
is [DGNO] Proposition 3.7, at this general base-field scope.
This needs `FPdim Z(C)=FPdim(C)²` with the actual hypotheses of [EGNO]
Theorem 7.16.6; a pivotal global-dimension formula is not its substitute.
Consume PivotalSpherical §11.6 for this centre FP-dimension supplier;
its canonical-centre and non-pivotal hypotheses must match.

For spherical `C` over `ℂ`, prove equivalence with invertibility of `S` using the
centralizer/rank argument, including the necessary simple-character
comparison. *Needs:* 0.1–0.2 and 1.1; [EGNO] Theorem 8.20.7 and
Proposition 8.20.12. The former already gives the S-matrix/nondegeneracy criterion;
Proposition 8.20.12 supplies the factorizability equivalence. The transparent-centre criterion is not
inferred from nondegeneracy of a pivotal trace pairing.

### 1.3 Braidings as sections of the centre

For any monoidal category `C`, with the centre and half-braidings of Mathlib's
`CategoryTheory.Center`, prove that braidings on `C` correspond bijectively to monoidal functors
`s : C ⥤ Center C` with `s ⋙ Center.forget C = 𝟭 C` as monoidal functors, unit and tensor comparison
maps included. The braiding `β` gives `X ↦ (X, β_(X,-))`, and `s` gives the braiding whose component
at `(X,Y)` is the half-braiding of `s(X)` at `Y`. One hexagon is the half-braiding axiom, the other
is monoidality of `s`, and the two naturality conditions are naturality of the half-braiding and
functoriality of `s`. The section of the reversed braiding is `X ↦ (X, (β_(-,X))⁻¹)`. When `C` is a
braided fusion category as in 0.2, the two sections are the restrictions of the functor of 0.2 to
its two factors. No linearity, semisimplicity or field is assumed for the bijection. The bijection
and its proof are an unwinding of the definition of the centre in [EGNO] §§7.13 and 8.5.

*Needs:* 0.2; Mathlib `CategoryTheory.Center`, `CategoryTheory.Center.ofBraided`,
`CategoryTheory.reverseBraiding`.

**Checks.**

- For the category with one object and one morphism there is one braiding and one section.
- For `Vec_ℂ(C₂)` with the trivial associator, the centre has four simple objects, two over each
  grade. There are two sections, for the symmetric braiding and the super braiding.
- Equality with the identity, not only an isomorphism to it, is needed for a bijection. Let `η` be a
  natural automorphism of the identity functor of `C` that is not monoidal. Changing the unit and
  tensor comparison maps of a section by `η` gives a different monoidal functor, isomorphic to the
  section, with the same half-braidings.

### 1.4 Categories with exactly two braidings

Let `k` be algebraically closed of characteristic zero, and let `C` be a braided fusion category
over `k` whose transparent centre is trivial and which is not equivalent to `Vec_k`. Suppose that
`X ⊗ Y` is not simple for any two simple objects `X`, `Y` that are not isomorphic to the unit. Prove
that the underlying monoidal category of `C` has exactly two braidings, the given one and its
reverse. They are counted as structures on this monoidal category, not up to equivalence. No pivotal
structure is used. The unit is simple, so the hypothesis excludes every nontrivial invertible object
`X`, for which `X ⊗ Xᘁ` is the unit.

This is the case of one prime factor of [Nik19] Corollary 4.8: the hypothesis on products excludes
nontrivial invertible objects and nontrivial factorizations of `C`. The following proof does not use
the prime factorization. By 1.2 the functor of 0.2 is an equivalence, so every simple object of
`Z(C)` is the image of some `A ⊠ B` with `A`, `B` simple, and it lies over `A ⊗ B`. For a section
`s` as in 1.3 and `X` simple, `s(X)` is simple, because a decomposition of it would decompose `X`.
Hence `s(X)` comes from `X ⊠ 𝟙` or from `𝟙 ⊠ X`. An isomorphism in `Z(C)` between two half-braidings
on the same simple `X` is a scalar, so the half-braidings are equal, and `s(X)` is `(X, β_(X,-))` or
`(X, (β_(-,X))⁻¹)`. If `X` and `Y` are not isomorphic to the unit, `s(X)` is of the first kind and
`s(Y)` of the second, then `s(X ⊗ Y)` is the image of `X ⊠ Y` and simple. Since `s` is faithful and
additive, `X ⊗ Y` is simple, against the hypothesis. So `s` is of one kind on all simples, and by
naturality on all objects. The two braidings are different, since otherwise `C` is symmetric, hence
equal to its transparent centre.

*Needs:* 0.1–0.2, 1.2–1.3.

**Checks.**

- The Fibonacci category over `ℂ` satisfies the hypotheses, because `τ ⊗ τ = 𝟙 ⊕ τ`. Its two
  braidings have twists `exp(±4πi/5)` on `τ`, for the spherical structure with positive dimensions.
- The condition on products is needed. In the Deligne product of two Fibonacci categories
  `(τ ⊠ 𝟙) ⊗ (𝟙 ⊠ τ)` is simple, the transparent centre is trivial, and reversing the braiding in
  either factor gives four different braidings.
- Nondegeneracy is needed for the reverse to be different. In `Rep(A₅)` over `ℂ`, with simple
  dimensions `1, 3, 3, 4, 5`, no product of two nontrivial simples is simple, and the standard
  braiding equals its reverse.
- `Vec_k` has one braiding.

### 1.5 Invertible objects, the identity functor and pivotal structures

Let k be algebraically closed of characteristic zero. No pivotal structure, positivity or
S-matrix is assumed in this section, except where a pivotal structure is the subject of a statement.
Write Aut_⊗(id_C) for the group of monoidal natural automorphisms of the identity functor, and
Inv(C) for the group of isomorphism classes of invertible objects.

**Half-braidings on the unit.** For a fusion category C over k, prove that a ↦ (𝟙, a), using
the unitors to read a as a half-braiding on 𝟙, is an injective group homomorphism from
Aut_⊗(id_C) to Inv(Z(C)). Prove that its image is the kernel of the map Inv(Z(C)) → Inv(C) induced
by the forgetful functor ([EGNO] Exercise 9.2.5, stated there for the invertible subobjects of
the induction of 𝟙 to Z(C)).

**Double braiding with an invertible object.** For a braided fusion category C and an invertible
object Y, the double braiding on Y ⊗ X has the form id_Y ⊗ α(Y)_X for a unique automorphism
α(Y)_X of X. Prove that α(Y) is a monoidal natural automorphism of id_C, that it depends only on the
isomorphism class of Y, and that α : Inv(C) → Aut_⊗(id_C) is a group homomorphism whose kernel
consists of the transparent invertible classes ([DGNO] Lemma 3.31(i)–(ii); the kernel is the
first step of the proof of (iii)).

**The nondegenerate case.** If C′ ≃ Vec_k, prove that α is an isomorphism ([DGNO]
Lemma 3.31(iii)). Injectivity is the preceding kernel computation. For surjectivity, take
a ∈ Aut_⊗(id_C). By 1.2 the invertible object (𝟙, a) of Z(C) is the image of a simple object Y ⊠ Z of
C ⊠ C^revBraided. Forgetting the half-braiding gives Y ⊗ Z ≅ 𝟙, so Y and Z are inverse invertible
objects. Take half-braidings in the direction A ⊗ X → X ⊗ A, as in Mathlib's `HalfBraiding`, so that
0.2 uses β_(Y,X) on Y and β^rev_(Z,X) = (β_(X,Z))⁻¹ on Z. By naturality of β at Y ⊗ Z ≅ 𝟙, the
half-braiding on Y ⊗ Z is the inverse of the double braiding with Z, so a = α(Z)⁻¹ = α(Y).
Combine α with `TauCeti.monoidalAutCharacterEquiv` to obtain a perfect pairing between Inv(C) and
the universal grading group of C, with values in kˣ ([DGNO] §3.3.4, pairing (47); [EGNO] (8.96)).

**Pivotal structures.** By `TauCeti.PivotalCategory.instTorsor`, the pivotal structures on a fusion
category form an empty set or a torsor under Aut_⊗(id_C) ([EGNO] Exercise 4.7.16). Deduce that a nondegenerate
braided fusion category that admits a pivotal structure has exactly |Inv(C)| of them, and that a
nondegenerate braided fusion category with no nontrivial invertible object has at most one.

For a pivotal structure j on a fusion category C, let s_j = j ≫ jᘁᘁ ≫ (radfordIso C)⁻¹ be the
monoidal automorphism of id_C from PivotalSpherical §6.7. Use the trace characterization
there to prove that on a simple object it is the ratio of the two dimensions, and hence that j is
spherical iff s_j = id. Deduce that if Aut_⊗(id_C) is trivial, then C has at most one pivotal
structure and any pivotal structure on C is spherical. This applies when C is nondegenerate
braided with no nontrivial invertible object, where the structure is also ribbon, and when C
is any fusion category such that Z(C) has no nontrivial invertible object.

All hypotheses here concern only the braided monoidal category. They do not include
pseudo-unitarity, or that dimensions of simple objects are positive.

*Needs:* 0.1–0.2, 1.2; PivotalSpherical §§6.1, 6.7, 10.1; FiniteTensorAndExactModuleCategories §0.4;
Mathlib `CategoryTheory.Center`; Tau Ceti `TauCeti.PivotalCategory.instTorsor`,
`TauCeti.monoidalAutCharacterEquiv` and `TauCeti.universalGradingGroup`.

**Checks.**

- The Yang–Lee and Fibonacci braided categories have no nontrivial invertible object, so
  each has a unique pivotal structure. Over ℂ, the nontrivial simple object of Yang–Lee has
  dimension (1−√5)/2 < 0 in it.
- An Ising braided category has invertible classes 𝟙 and ψ, and exactly two pivotal structures.
  Both are spherical, and they give the third simple object the dimensions √2 and −√2.
- For Rep(C₂) with its symmetric braiding, α is trivial although Inv and Aut_⊗(id) both have
  order two. Nondegeneracy cannot be dropped.
- Vec_k has trivial Aut_⊗(id) and one pivotal structure.

## Layer 2: modular identities

### 2.1 The square identity and inverse

For modular `C`, prove `S² = dim(C) E` and the resulting inverse matrix.
Prove the required character orthogonality and nonzero dimension before
dividing by it. *Needs:* 1.1–1.2, split Grothendieck-ring character theory,
PivotalSpherical nonvanishing; [EGNO] Proposition 8.14.2.

### 2.2 Verlinde and fusion diagonalization

For modular `C` and simples `Y,Z,W`, prove
`N_YZ^W = dim(C)⁻¹ * Σ_X (S_XY * S_XZ * S_X,Wᘁ / d_X)`.
Prove the corresponding simultaneous diagonalization of fusion matrices.
For the convention with row `Z`, column `W` equal to `N_YZ^W`, the column
vector indexed by `Z` with entries `S_XZ` is an eigenvector with eigenvalue
`S_XY/d_X`. State the transposed convention separately instead of leaving
the eigenvector orientation unspecified. In the displayed definition preceding
[EGNO] Corollary 8.14.5, `N^Z=(N_XY^Z)` fixes the output label and is not
the multiplication-by-`Y` matrix used here.
*Needs:* 2.1 and the fusion identities of 1.1;
[EGNO] Corollaries 8.14.4–8.14.5.

### 2.3 The modular centre

For a fusion category over an algebraically closed field of characteristic
zero, prove its Drinfeld centre is factorizable ([EGNO] Proposition 8.6.3),
using the dual description of the centre and Morita centre transport from
TensorMoritaAndCentres §§3.1–3.2. By 1.2 its transparent centre is trivial.
For a spherical fusion category over `ℂ`, prove the Drinfeld centre with
its inherited spherical structure is modular, with dimension the square
of that of `C`.
Use the existing pivotal dimension-square theorem only under its real
pivotal hypotheses. *Needs:* 1.2, TensorMoritaAndCentres §§3.1–3.2 and
PivotalSpherical §§11.3–11.5;
[EGNO] Corollaries 8.20.13–8.20.14. This is not a claim that an arbitrary
fusion category itself is modular.

## Layer 3: Gauss sums and the modular-group action

### 3.1 Gauss sums

For modular `C`, define `τ± = Σ_i θ_i^±1 d_i²`, prove `τ+ τ- = dim(C)` and nonvanishing,
and prove that reversing the braiding exchanges `τ+` and `τ-`. Before normalization,
consume `TauCeti.endAlgEquivOfSimple_globalDim` and
`TauCeti.globalDim_ne_zero` to obtain strict positivity of `dim(C)`
as a real scalar over `ℂ`. Nonvanishing
alone does not select a positive real square root. Then fix that square
root when normalizing `S`. *Needs:* Layer 2, the stated positivity
supplier and ribbon
balancing; [EGNO] §8.15, especially Proposition 8.15.4.

### 3.2 Projective modular action

For modular C, prove (ST)^3=τ₋S² and S⁴=dim(C)²I, using the inverse-twist convention. The presentation is SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩ ([EGNO] (8.63)). Its native realization `TauCeti.ModularGroup.slPresentation` uses generators s and r=st, sent to `ModularGroup.S` and `TauCeti.ModularGroup.R`, with relations s⁴=1 and s²=r³; `TauCeti.ModularGroup.slLift` is its universal property. Use this existing presentation to construct the homomorphism to the projective linear group of ℂ^(SimpleClasses C), with s↦S/sqrt(dim C) and t↦T. Verify the two presentation relations on these projective matrix classes. A projective representation need not factor through PSL₂ because the dual permutation need not be scalar; no canonical linear lift or congruence-kernel theorem is asserted.

Compare the central extension `1 → {±1} → SL₂(ℤ) → PSL₂(ℤ) → 1` of this presentation with the FuchsianOrbifolds Layer 2 quotient. Under r=st, quotienting by the centre ⟨s²⟩ changes `⟨s,r | s⁴=1, s²=r³⟩` to `⟨s,r | s²=1, r³=1⟩`, the presentation there. Keep this group-presentation comparison separate from the projective representation: the latter need not kill the centre.

Source: [EGNO] Theorem 8.16.1 and presentation (8.63).

*Needs:* §3.1; `TauCeti.ModularGroup.slPresentation` and `TauCeti.ModularGroup.slLift`; FuchsianOrbifolds Layer 2 for the quotient comparison only; the projectivization of the matrix action constructed here.

### 3.3 Modular identities over algebraically closed characteristic-zero fields

Let `k` be algebraically closed of characteristic zero, and let `C` be a
`k`-linear braided spherical fusion category with simple tensor unit,
finite-dimensional Hom spaces, scalar simple endomorphism algebras and a
finite nonempty set `I` of simple classes. Use PivotalSpherical's actual
pivotal trace and the ribbon twist furnished by its §10.1. Define `S`,
`d_i`, `E` and `T=diag(θ_i⁻¹)` by the same categorical formulas as in
Conventions, read through `End(𝟙_C) ≃ₐ[k] k`. Before assuming modularity,
prove independence of representatives, `S_ij=S_ji`, `S_0j=d_j`, `d_j≠0`,
and the fusion-character identity

    Σ_b N_ij^b S_ba = S_ia S_ja / d_a.

These statements hold for a pre-modular (braided spherical fusion)
category over `k`; they do not assume invertibility of `S`.
Here [EGNO] (8.49), Proposition 8.13.11(i), printed pp. 225–226,
identify each `χ_a(v_i)=S_ia/d_a` as a unital algebra character.
The basis/actual Hom-multiplicity comparison belongs to this target.

Also prove, over the same `k`, that `S` is invertible if and only if
the tensor unit is the only transparent simple class, equivalently
`C′ ≃ Vec_k`. Consume the transparent-centre and simple-class
characterization of §0.1. Prove the rank/centralizer comparison of
[EGNO] Theorem 8.20.7, printed pp. 241–243, and compare its normalized
matrix with the spherical `S`: `s̃_ij=S_ij/(d_i d_j)`. The nonzero
`d_i` make the two diagonal changes of basis invertible, so the rank
criterion applies to this actual `S`. This is the general-field
transparency target tested by `GeneralField.sMatrix_det_ne_zero_iff`;
`GeneralField.verlinde_diagonalization` tests the preceding pre-modular
fusion-character identity. Neither criterion is deduced from a trace
pairing or from an unrelated numerical matrix.

For the remaining modular identities, assume this actual `S` is
invertible. No unitarity, ordered scalar field, positivity of simple
dimensions, or chosen square root is an input.

Prove `D=Σ_i d_i²=dim(C)≠0`. For the split fusion algebra `K_k(C)`
with basis `v_i`, use the pre-modular unital characters
`χ_a(v_i)=S_ia/d_a` established above. Prove these characters are pairwise
distinct and every `k`-algebra homomorphism `K_k(C)→k` is exactly one
`χ_a`. This is an exhaustive character comparison in the actual basis,
not an eigenvalue claim for an unrelated numerical matrix.

Let `N_ij^k=dim_k Hom(V_k,V_i⊗V_j)` be the actual fusion multiplicity,
and `N_i` have row `j`, column `k` equal to `N_ij^k`. Prove

    S² = D E,
    N_i · (S_ja)_j = (S_ia/d_a) (S_ja)_j,
    N_ij^k = D⁻¹ Σ_a S_ia S_ja S_(k*,a) / d_a.

The Hom-multiplicity dictionary with the split Grothendieck ring is part
of the proof. State the transposed multiplication convention separately.
Inversion follows from `S⁻¹=D⁻¹ E S` and duality. For the actual
Gauss sums `τ±=Σ_i θ_i^±1 d_i²`, prove

    τ+ τ- = D ≠ 0,
    (S T)³ = τ- S²,
    S⁴ = D² I.

Prove the resulting projective modular action over `k`, with
`s↦[S]`, `t↦[T]`, using the pinned modular-group presentation.
This constructs the general-field projective action without importing the
complex positive-square-root construction of §3.1. The center modularity
and congruence theorems are separate consumers, not assumptions of these
identities. This section retains ownership of all these general-field
matrix and fusion-character statements; ModularCategoryCongruenceAndGalois
owns the dual-first-index/forward-twist adapter and its congruence results.

Sources: [EGNO] §§8.13–8.16 and Theorem 8.20.7, especially (8.49),
Proposition 8.13.11(i), Proposition 8.14.2,
Corollaries 8.14.4–8.14.5, Proposition 8.15.4 and Theorem 8.16.1.
Construct the algebraic character and balancing proofs over `k`; do not
transport all of `k` into `ℂ` or infer an exhaustive character theorem
from invertibility of an arbitrary pair of matrices.

*Needs:* this roadmap §0.1 for transparent-centre structure and simple
classes; PivotalSpherical §§2.1, 6.9, 10.1; Mathlib finite matrices,
`card_algHom_le_finrank` for the exhaustive character comparison;
Tau Ceti actual spherical traces, `TauCeti.leftDim_ne_zero_of_surjective`
with nonzero simple objects and surjective scalar endomorphism maps,
`TauCeti.globalDim_ne_zero`, the split Grothendieck ring, and
`TauCeti.ModularGroup.slPresentation` / `TauCeti.ModularGroup.slLift` in
`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`.

### 3.4 Modular identities over fields that split the category

Let `k` be any field of characteristic zero, and let `C` be a `k`-linear braided spherical fusion
category with simple unit, finite-dimensional Hom spaces and finitely many simple classes, such that
`k → End(X)` is bijective for every simple `X`. Prove all statements of §3.3 for `C`, with the same
`S`, `d_i`, `E`, `D`, `T = diag(θ_i⁻¹)` and `τ±`, all of them over `k`. In particular:

- `S_ij = S_ji`, `S_0j = d_j ≠ 0`, the fusion-character identity, and `D ≠ 0`, for every pre-modular
  `C`;
- `S` is invertible if and only if the unit is the only transparent simple class;
- for invertible `S`: the characters `v_i ↦ S_ia/d_a` are pairwise distinct and are all the
  `k`-algebra maps `K_k(C) → k`, `S² = D E`, the Verlinde formula with `D⁻¹`, `τ+ τ- = D`,
  `(S T)³ = τ- S²`, `S⁴ = D² I`, and the projective action of `SL₂(ℤ)` over `k`.

No square root of `D` is chosen or needed.

Proof by extension of scalars to an algebraic closure `K` of `k`. A normalized fusion basis presents
`C` by F- and R-symbols over `k`. Their images over `K` present a braided spherical fusion category
`C_K` with the same fusion rules, and `S`, `d` and `θ` of `C_K` are the images of those of `C`. A
simple is transparent in `C` if and only if it is in `C_K`. Apply §3.3 to `C_K`. The identities,
nonvanishing and invertibility pass back because `k → K` is injective, and a `k`-algebra map
`K_k(C) → k` extends to `K_K(C_K) → K`.

Prove also the version of 1.4 over `k`: if in addition the unit is the only transparent simple
class, `C` is not equivalent to `Vec_k`, and no product of two simples not isomorphic to the unit is
simple, then the monoidal category `C` has exactly two braidings. By 1.4 the image over `K` of a
braiding of `C` is the given braiding of `C_K` or its reverse, and reversal commutes with base
change. Two braidings of `C` with the same image over `K` have the same R-symbols, so they are
equal. The given braiding and its reverse differ over `k` because they differ over `K`.

The condition on `k` concerns `C` only. It does not pass to `Z(C)`, so §§1.2 and 2.3 are not
asserted over such `k`.

*Needs:* 1.4, 3.3; `TauCeti.globalDim_ne_zero`, applied to `C_K`, for `D ≠ 0` when `S` is not
invertible; PresentationsOfMonoidalCategories §§0.2, 2.2–2.4, 4.1–4.2, 4.5, 5.2–5.3, 6.1–6.3,
7.1–7.2.

**Checks.**

- For the Fibonacci category over `ℚ(ζ)`, `ζ` a primitive fifth root of unity, `φ = −ζ² − ζ³` and
  `S = [[1, φ], [φ, −1]]`, so `S² = (1 + φ²) I`. The field `ℚ(ζ)` contains no square root of
  `1 + φ² = √5 φ`, with `√5 = 2φ − 1`: since `(ζ − ζ⁻¹)² = −(1 + φ²)`, it would contain a square
  root of `−1`, and `ℚ(ζ)` has only the roots of unity `±ζ^j`.
- For pointed `C₃` over `ℚ(z)`, `z` a primitive cube root of unity, with `F = 1`,
  `R^{ab}_{a+b} = z^{ab}` and all `d_a = 1`, `S_ab = z^(−2ab)` and `θ_a = z^(−a²)`. With
  `T = diag(θ_a⁻¹)` one has `(S T)³ = τ- S²`; with `diag(θ_a)` the cube is `τ+ D I`.
- The splitting condition is needed. `Rep(C₃)` over `ℚ` has a two-dimensional simple object `V` with
  endomorphism field `ℚ(z)`. With `N_ij^k = dim_ℚ Hom(V_k, V_i ⊗ V_j)` one has
  `N_VV^𝟙 = N_VV^V = 2`, and `S_ab = d_a d_b`. At `i = j = V` and `a = 𝟙` the fusion-character
  identity would read `2·1 + 2·2 = 2·2`.
- `Vec(C₃)` over `ℚ` satisfies the condition, and its centre does not: a half-braiding on a graded
  line is given by a character of `C₃`, and the two nontrivial characters need `z`.

## Layer 4: finite-order twists and projective character estimates

### 4.1 Vafa finite-order theorem

For a ribbon fusion category over an algebraically closed characteristic-zero field, prove that every simple twist is a root of unity, with one positive integer N such that θ_X^N=id_X for all simple X. No nondegeneracy or positive spherical assumption is imposed. Derive the Vafa relations from associativity, braiding and ribbon equations, prove the integer-relation rank statement and deduce the common exponent. The acceptance target over that field is `GeneralField.twist_pow_eq_one`, stated for the inverse-twist diagonal `GeneralField.tMatrix`; the complex `twist_pow_eq_one` is its specialization and is not a substitute for it.

Source: [EGNO] Theorem 8.18.1 and Corollary 8.18.2(i); Vafa, Toward classification of conformal theories, Physics Letters B 206 (1988).

*Needs:* Tau Ceti ribbon, associator, simple-family and fusion-multiplicity APIs; Mathlib integer matrices and roots of unity; PivotalSpherical §10.1 for the spherical/ribbon comparison.

**Finite-level refinement.**

Let C be a ribbon fusion category over an algebraically closed
characteristic-zero field k, with finite simple family (V_i), unit label 0,
dual-label involution, twist scalars θ_i∈kˣ and
actual fusion multiplicities N_ij^r=dim Hom(V_r,V_i⊗V_j).
No invertibility of S, positivity of ribbon dimensions or unitary
structure is assumed. Prove that all θ_i are roots of unity.

Construct the three-strand braid operators on Hom(V_l,V_i⊗V_j⊗V_k),
with the associator comparisons and the simple-channel decompositions.
Take determinants of the full-twist/balancing identities to prove the
Vafa equations. Writing m=Σ_r N_ij^r N_rk^l, they are

(θ_i θ_j θ_k θ_l)^m =
∏_r θ_r^(N_ij^r N_rk^l + N_ik^r N_rj^l + N_jk^r N_ri^l).

Include zero multiplicities, θ_0=1 and θ_(i*)=θ_i. The multiplicity
formulas are those of the actual category; an arbitrary numerical
matrix is not a substitute for its fusion rules.

Form the integer exponent matrix with rows e_0, e_i−e_(i*) and
the displayed Vafa equations. Prove that these rows span the full
rational label space. Follow the categorical-dimension weighting and
three finite sums in the proof of [EGNO] Corollary 8.18.2(i), including
the required nonvanishing of dim(C) and duality identities; that proof does
not use a positive eigenvector. An alternative direct integer-rank proof
must be identified as a variant and proved against the actual fusion ring,
rather than attributed to the [EGNO] argument or assumed as nonsingularity.
Choose a full-rank square minor with nonzero integer determinant Δ.
Its adjugate gives θ_i^|Δ|=1 for every i. This produces a common
positive integer exponent from the finite coefficients; no assertion
that |Δ| is the smallest exponent is made. Show invariance of the
finite-order conclusion under relabeling and braided ribbon equivalence.

For arbitrary objects X,Y, decompose X⊗Y into simple channels. Balancing
makes the double braiding c_(Y,X)∘c_(X,Y) act on each channel by
θ_r/(θ_iθ_j) for simple X=V_i,Y=V_j. Thus the same exponent kills all
double braidings, including mixed colors; extend by direct sums.
For an arbitrary braided fusion category over k use PivotalSpherical
§6.8's finite braided spherical pivotalization and faithful braided
forgetful functor. Lift simple colors, use the conclusion upstairs,
and descend equality of the actual maps. This does not put a pivotal
structure on the original category.

Construct the boundary-full-twist identities on colored multiplicity
spaces: in a simple-output channel the full twist of an input block
is its twist divided by the product of its input twists. The common
exponent therefore works in every tensor arity and for every boundary
Dehn twist, not merely for a chosen arity. It does not
make the full braid image finite.

**Checks.** The trivial ribbon category has exponent 1. In Fibonacci
fusion rules the (τ,τ,τ;τ) equation is θ_τ^8=θ_τ^3, hence θ_τ^5=1.
Pointed ribbon categories reduce the equation to the quadratic identity
q(i)q(j)q(k)q(i+j+k)=q(i+j)q(i+k)q(j+k). Symmetric categories remain
in scope although S is singular; Vafa's theorem must not require modularity.


*Needs for this refinement:* PivotalSpherical §§2.1, 6.8; actual finite
simple families, fusion Hom decompositions, nonvanishing global dimension
and braided spherical forgetting. The exponent matrix and its
categorical-dimension full-rank proof are targets here.

### 4.2 Centralizer dimensions and projective character criteria

For nondegenerate braided fusion C prove D″=D and FPdim(D)FPdim(D′)=FPdim(C). For general braided fusion C in characteristic zero prove FPdim(D)FPdim(D′)=FPdim(C)FPdim(D∩C′). Prove the adjoint/commutator centralizer identities with their double-centralizer hypotheses, and derive the symmetric and Lagrangian dimension consequences.

*Needs:* §§0.1–0.3, 1.2; FiniteTensorAndExactModuleCategories §0.5, for these pivot-free dimension formulas.

Over ℂ prove that a weakly integral fusion category is pseudo-unitary (EGNO Proposition 9.6.5 and Corollary 9.6.6). Use PivotalSpherical §6.3 for its canonical spherical structure with positive simple dimensions d_X=FPdim(X). In this structure prove |s_XY|=d_Xd_Y iff the double braiding on X⊗Y is a nonzero scalar. For integral braided fusion C and simples with coprime integer FP dimensions prove the dichotomy: X,Y projectively centralize or s_XY=0. Construct the cyclotomic/algebraic-integer estimates; if a centre or sphericalization is used, prove the required comparison and descent.

Source: [EGNO] Theorems 8.21.1 and 8.21.5, Corollary 8.21.7, Lemma 8.22.1, Propositions 8.22.5–8.22.6, Corollary 8.22.7 and Lemma 9.15.1; [DGNO] Theorems 3.10 and 3.14 and Propositions 3.22 and 3.25.

*Needs:* the preceding centralizer formulas; §§1.1–1.2, 2.1–2.3, 4.1; PivotalSpherical §§6.3, 6.8–6.9, for the positive spherical character estimates and coprime dichotomy.

**Check.** In Z(Rep(S₃)), X=(e,ρ) for the two-dimensional irreducible ρ and Y=(τ,1) on the transposition class have FP dimensions 2 and 3. Their S-entry is zero because χ_ρ(τ)=0; they do not projectively centralize.

### 4.3 Normalized S-data without a pivotal structure

For a braided fusion category choose a natural isomorphism ψ_X:X→L²(X), not assumed monoidal, with unit normalization. Construct the positive and negative double-dual traces Tr₊ and Tr₋ and nonzero simple dimensions d₊(X),d₋(X). Define the mixed partial trace and
s̃_XY=(Tr₋⊗Tr₊)(c_(Y,X)c_(X,Y))/(d₋(X)d₊(Y)).
Prove independence of ψ by its scalar change on simple classes, independence of representatives, and the comparison with the spherical S-matrix. Use `TauCeti.drinfeldNatIso` for the right double dual and transport through left/right cancellation to the chosen left double-dual functor L²; construct and extend simple choices to the whole category rather than assuming a pivotal structure exists.

Let F_YZ:Y⊗Z→L²(Y⊗Z) be the double-dual tensorator applied to ψ_Y⊗ψ_Z, and a_YZ=ψ_(Y⊗Z)⁻¹F_YZ. Define T^W_YZ as the trace of g↦a_YZ g on Hom(W,Y⊗Z). Prove the transformation factor α_Yα_Z/α_W under ψ↦ψα and define
Ñ^W_YZ=d₊(W)T^W_YZ/(d₊(Y)d₊(Z)).
Prove ψ-independence, vanishing outside ordinary fusion support, existence of choices giving integer T, and T=N under a spherical monoidal ψ. Prove the generalized Verlinde identity s̃_XY s̃_XZ=Σ_W Ñ^W_YZ s̃_XW. Compare invertibility of this normalized matrix with the native trivial-transparent-centre definition and the spherical modular criterion.

For the integer-T choices use the canonical spherical pivotalization, choose one lift of each simple, and identify T with the difference of the multiplicities of its two signed lifts in each tensor product. This supplies the argument that EGNO Remark 8.19.4 asserts without proof.

Source: [EGNO] Definitions 8.19.1–8.19.2, Remark 8.19.4 and Lemma 8.19.5, equations (8.67)–(8.72), and the nondegeneracy criterion of §8.20.

*Needs:* §§0.1, 1.2; PivotalSpherical §§6.1, 6.8–6.9 for double-dual traces, simple squared norms and canonical spherical pivotalization; Tau Ceti Drinfeld isomorphisms, left/right dual cancellation, finite Hom spaces and partial traces; Mathlib matrix and linear trace APIs.

**Check.** A natural ψ that is not monoidal need not have T=N. Normalization makes S̃ invariant without silently asserting a pivotal or spherical structure.


### 4.4 Positive modular adjoint/commutator comparison

Work over ℂ with a pseudounitary modular fusion category, using its canonical spherical structure d_X=FPdim(X)>0 and the actual unnormalized S-matrix. Prove |S_XY|≤d_Xd_Y and Re(d_Xd_Y−S_XY)≥0 with equality iff S_XY=d_Xd_Y. Use the finite-order twists of 4.1, ribbon balancing and positive fusion multiplicities; do not apply the equality argument to arbitrary spherical dimensions. Through §3.3's unital fusion characters prove that X centralizes every constituent of Y⊗Y* iff |S_XY|=d_Xd_Y. In the converse use the positive weighted real-part sum, with the actual fusion-character factor 1/d_X retained.

For a fusion full K⊆C identify the full semisimple category of X satisfying |S_XY|=d_Xd_Y for every simple Y∈K with (K')^co and (K_ad)'. Construct equality of embedded subcategories, not merely an equality of numeric ranks. Use BasedRingsAndFusionGradings 3.4 for the commutator's closure and the simple-basis comparison; verify the actual double-braiding predicate and both directions of centralization. This refines 4.2's generic adjoint/commutator target under the source's explicit positive modular hypotheses.

Source: [GN] Lemmas 6.5–6.6 and Proposition 6.7. The original source's dual-first-index S convention is transported to the native convention; the fusion-character identity is derived from §3.3, not an uncorrected printed Verlinde formula.
*Needs:* §§0.1, 1.1–1.2, 3.3, 4.1–4.2; BasedRingsAndFusionGradings §3.4; PivotalSpherical §§6.3, 10.1; Mathlib complex norms, real parts and finite positive sums.

### 4.5 Modular central series and nilpotent symmetric terms

For the positive modular category of 4.4 define C^(0)=C, C^(n+1)=(C^(n))_ad, C_(0)=Vec and C_(n+1)=(C_(n))^co using the existing adjoint and the based-ring lower series. Prove (C^(n))'=C_(n) for every n by the explicit 4.4 identity and C'=Vec. Deduce C_ad=(C_pt)' by double centralization, and combine with the endpoint comparison to prove that a nilpotent category of class c has symmetric C^(n) whenever 2n≥c. For n≤c use C^(c−n)⊆C_(n); for n>c first prove C^(n)=Vec, avoiding natural-number subtraction outside its induction range.

For a nilpotent braided fusion category over ℂ, derive integer FPdim from the successive finite universal gradings and their neutral adjoint components, terminating at Vec. Apply 4.2's weak-integrality/pseudounitarity theorem to supply the canonical positive structure when the category is modular; do not impose an unrelated prechosen spherical structure. Use the least endpoint for class, with Vec of class zero; no class is assigned to a nonnilpotent category by an unguarded least-number definition.

Source: [GN] Theorem 6.8, Corollaries 6.9–6.10, Theorem 4.16 and Remark 4.7(6). EGNO §4.14 supplies the categorical nilpotence/universal-grading convention.
*Needs:* §§0.1, 4.2, 4.4; BasedRingsAndFusionGradings §§3.1–3.2, 3.4; PivotalSpherical §6.3; Mathlib finite orders, natural induction and endpoint minima.

**Checks.** Vec has class zero. A nontrivial pointed modular category has class one: C_ad=Vec and C_pt=C. For Rep(D(G)), the ordinary group-specific formulas and class comparison belong to FiniteGroupDoubleSubcategories, rather than being assumptions of the modular induction here.

### 4.6 Universal grading and invertible monodromy characters

For the pseudounitary modular category over ℂ of 4.4, §1.5 already supplies the canonical group isomorphism α : G(C) = Inv(C) ≃ Aut_⊗(Id_C) from the double braiding with an invertible object, and its perfect pairing with the universal grading group; consume them and do not construct a second isomorphism. Prove that the scalar of α(Y) on a simple X is S_XY/(d_Xd_Y). Derive the formula from the actual double braiding and the trace definition of the S-matrix, extend it through finite simple decompositions, and check it against the unit and product laws of α.

Conversely, a tensor automorphism Φ has root-of-unity simple scalars Φ_X from the finite universal grading, and the rule [X]↦Φ_Xd_X is a unital fusion-ring character. Prove that the unique S-column selected by §3.3's exhaustive character theorem is the column of the invertible object α⁻¹(Φ). Equivalently, an S-column with |S_XY|=d_Xd_Y for all X is the column of an invertible object: the actual S-column squared norm is D=FPdim(C), hence d_Y²=1, and positivity plus the dimension-one/basis-inverse theorem gives Y invertible. Establish the needed conjugate-duality and normalized S-unitarity identities from the actual positive ribbon S-data; a unitary category structure or dagger is not assumed.

Through the universal-grading character description `TauCeti.monoidalAutCharacterEquiv`, identify Aut_⊗(Id_C)≃U(C)∨, where the dual is the finite group of complex-valued unit characters. Prove that the perfect pairing of §1.5 between G(C) and U(C) sends (Y, degree of X) to S_XY/(d_Xd_Y). Hence the resulting U(C)≃G(C)∨ sends the degree of X to the character Y↦S_XY/(d_Xd_Y), independently of representatives and compatibly with tensor degrees. Keep U(C), G(C), their dual groups and their specified isomorphisms distinct; no noncanonical identification with the dual is silently chosen.

Source: [GN] Lemmas 6.1–6.2, Theorem 6.3 and equations (16)–(17). The source's dual-first-index S convention is transported to the actual native monodromy character here. This scope retains positive modular hypotheses for the column-norm proof.
*Needs:* §§0.1, 1.1–1.2, 1.5, 3.3, 4.1, 4.4; BasedRingsAndFusionGradings §§1.2, 3.2; PivotalSpherical §6.3; Mathlib finite abelian characters and biduality; Tau Ceti universal gradings, monoidal natural automorphisms and `TauCeti.monoidalAutCharacterEquiv`.

**Checks.** The semion category has G=U=C₂, with nontrivial monodromy character -1. For Rep(D(S₃)) both groups have order two, consistent with its adjoint dimension 18 and total dimension 36. Symmetric Rep(C₂) has invertible objects but trivial monodromy characters, so modular nondegeneracy is essential. S-unitarity here does not assert unitarizability of the category.

### 4.7 Cyclotomic character values

For a fusion category C over an algebraically closed characteristic-zero field k and a finite-dimensional irreducible representation ρ of `TauCeti.SplitK0 C`, prove that one root of unity ξ∈k suffices for every character value Tr(ρ([X])) to lie in ℤ[ξ] (`cyclotomic_character_values`). Use BasedRingsAndFusionGradings §§4.1–4.2 for semisimplicity after scalar extension, irreducible characters and formal codegrees.

First prove the cyclotomic S-matrix input over k: for every modular category
there is a root of unity ξ∈k such that every S_XY lies in ℚ(ξ) inside k.
[EGNO] Theorem 8.14.7 states this over ℂ; carrying out the same proof over k
is a target here. Derive this from §3.3's exhaustive description of
fusion-algebra characters over k and the abelian-extension argument using
`TauCeti.ClassFieldTheory.kroneckerWeber`; finite-order twists alone do not
supply cyclotomic dimensions or S-entries. For the centre of the spherical
pivotalization, obtain factorizability from §2.3, trivial transparency from
§1.2 and invertibility of its k-valued S-matrix from §3.3, rather than using
the complex-only statement in the second paragraph of §2.3.

Construct the irreducible-character/centre-induction comparison and apply
this cyclotomic S-matrix result. Prove descent to the original Grothendieck
ring, including the two-to-one simple-lift map and its tensor/trace
comparison. The statement does not require C itself to be braided or
pivotal; the centre supplies the modular data, and descent removes the
auxiliary pivotalization. This section owns existence of some ξ with no
specified level. ModularCategoryCongruenceAndGalois Layer 3 owns the stronger
level-dependent statement for entries of its modular lifts and consumes
§3.3, so it is not a supplier here.

Source: [EGNO] Theorems 8.14.7 and 9.3.11.

*Needs:* §§1.2, 2.3 (first paragraph), 3.3;
BasedRingsAndFusionGradings §§4.1–4.2; PivotalSpherical §§6.8, 11.1–11.5;
`TauCeti.ClassFieldTheory.kroneckerWeber`.

## Checks

- Symmetric `Rep(C₂)` has `τ+τ-=4` but dimension `2`; its S matrix
  is singular. The modular Gauss-product claim must not apply to it.
- Super vector spaces with the sign twist have zero Gauss sums despite
  nonzero global dimension; they are another nonmodular control.
- For nondegenerate pointed `C₃`, `S²=3E` with `E` swapping the two
  nontrivial classes, detecting an incorrect identity permutation.


- `Vec_ℂ`: `S=(1)`, `T=(1)`, `dim=1`, Gauss sums both one.
- `Rep(C₂)` with its symmetric braiding is spherical with nondegenerate
  ordinary trace pairing, but `S` has all entries one and is singular.
- For the centre of `Vec(C₂)`, the four simple classes have dimension one,
  `dim=4` and `S²=4I`; omitting the dual permutation is detected by examples
  with non-self-dual simples.
- For the semion ribbon category, `S=[[1,1],[1,-1]]` and twist `θ=(1,i)`.
  With `T=diag(1,-i)`, the relation uses `τ-=1-i`, not `τ+=1+i`.

## Scope and ownership

This roadmap owns centralizers, Müger transparency, factorizability in the
fusion case and modular matrix identities. It does not own quantum-group
construction, RT/Turaev–Viro TQFT, G-crossed extensions, Witt-group
classification, nonsemisimple factorizability or congruence results.

## Exact supplier contracts

### From PivotalSpherical

Squared norms, characteristic-zero nonvanishing, ribbon compatibility and
centre fusion/global-dimension statements are used under their specified
hypotheses. Sections 6.1 and 6.7 supply the double-dual traces and the Radford
isomorphism used in 1.5. Section 11.6 supplies the pivot-free fusion centre FP-dimension
square for 1.2; 11.4's squared-norm/categorical formula is different.
The FP formula uses the induction and positive-character comparisons
of 11.1/11.6, independently of module-dual FP invariance.

### From FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres

FiniteTensorAndExactModuleCategories §§0.4–0.5 supplies finite monoidal
Deligne products and their FP-dimension formula. TensorMoritaAndCentres
§§3.1–3.2 supplies the finite centre and braided Morita comparison.
The braided Deligne refinement and the equal-FP-dimension fully faithful
equivalence criterion are constructed in 0.2 and 1.2 here.

### From Mathlib and Tau Ceti

`TauCeti.frobeniusPerronGlobalDim`, `TauCeti.frobeniusPerronDim_tensorObj`
and `TauCeti.SplitK0.frobeniusPerronChar` supply FP characters/dimensions,
tensor multiplicativity, duality, positivity and FP global dimension
without a pivotal assumption. PivotalSpherical 11.1 supplies the forgetful/induction adjunction for
rigid split finite semisimple categories without pivotality.
`TauCeti.norm_leftDim_le_frobeniusPerronDim`,
`TauCeti.norm_rightDim_le_frobeniusPerronDim` and
`TauCeti.norm_globalDim_le_frobeniusPerronGlobalDim` supply pivotal norm
bounds. `TauCeti.exists_leftTrace_comp_ne_zero` and
`TauCeti.forall_leftTrace_comp_eq_zero_iff` supply trace-pairing results.
These are separate from the centre FP square, Müger transparency and
S-matrix invertibility. Use the actual matrix,
trace, finite simple-family and group-presentation APIs.
`TauCeti.leftDim_ne_zero_of_surjective` in
`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean` realizes at the
pinned library the simple-dimension nonvanishing stated by
PivotalSpherical §6.1 and used in §1.1.
`TauCeti.ModularGroup.slPresentation` and `TauCeti.ModularGroup.slLift`
supply the presentation and universal property used in §3.2.
`TauCeti.monoidalAutCharacterEquiv` supplies the native comparison
`Aut_⊗(Id_C) ≃ U(C)∨` used in §4.6. The cyclotomic S-matrix argument of
§4.7 consumes `TauCeti.ClassFieldTheory.kroneckerWeber` from
`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.lean`.

### From FuchsianOrbifolds

Layer 2 supplies the presentation of `PSL₂(ℤ)` obtained from the modular
triangle. Section 3.2 owns the comparison of the pinned SL₂(ℤ)
presentation and its central extension with that quotient. It reuses
`TauCeti.ModularGroup.slPresentation` and `TauCeti.ModularGroup.slLift`
for the SL₂(ℤ) side rather than reconstructing their presentation proof.

### From PresentationsOfMonoidalCategories

F/R models supply examples and coordinate comparisons. Abstract modular
matrix identities do not require its entire reconstruction theorem.
Section 3.4 uses extraction, reconstruction, base change of the data and the formulas for the twist
and the S-matrix to extend scalars from `k` to an algebraic closure.

### Relation to VertexOperatorAlgebrasAndTensorCategories

That roadmap owns Huang's analytic/genus-one S and Verlinde proof before
VOA rigidity, and the normalized categorical Hopf-link comparison. Here
the category is already rigid and modular: abstract identities cannot
replace that pre-rigidity analytic argument, nor identify normalized and
unnormalized S. General tensor Morita is not a premise of the abstract
Verlinde argument.

## References

[EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
Mathematical Surveys and Monographs 205, AMS, 2015, §§8.6, 8.13–8.22,
9.3 and 9.15, especially Theorems 8.14.7, 8.16.1 and 9.3.11,
Proposition 8.14.2, Corollary 8.14.4 and Proposition 8.20.12.

- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik,
  *On braided fusion categories I*, arXiv:0906.0620, Proposition 3.7 and §3
  for the pivot-free general characteristic-zero criterion, and Lemma 3.31
  for invertible objects and tensor automorphisms of the identity.
- [Nik19] D. Nikshych, *Classifying braidings on fusion categories*, in
  *Tensor Categories and Hopf Algebras*, Contemporary Mathematics 728,
  AMS, 2019, 155–167, arXiv:1801.06125, Corollary 4.8.

- Vafa, *Toward classification of conformal theories*, Physics Letters B 206 (1988).

- [GN] S. Gelaki and D. Nikshych, *Nilpotent fusion categories*,
  arXiv:math/0610726v2, §§4, 6.1–6.2.
