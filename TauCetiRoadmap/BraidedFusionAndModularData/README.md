# Roadmap: braided fusion categories and modular data

**Summary.** This roadmap develops centralizers in braided fusion categories,
the Müger centre, and the equivalence between trivial transparent centre,
factorizability and invertibility of the modular S-matrix. For modular
categories it proves the S-matrix square identity, Verlinde formula, Gauss-sum
relations and the resulting projective action of the modular group.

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
example, followed by Gauss sums and the projective modular-group action.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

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
Consume the braiding on the split semisimple Deligne model from
PivotalSpherical §6.4, transport it to the finite Deligne product of
FiniteTensorAndExactModuleCategories §0.4, and construct the induced
braided functor from two centralizing braided images. These functors and
transport comparisons are targets here.
*Needs:* 0.1, FiniteTensorAndExactModuleCategories §0.4 for the
finite Deligne product and PivotalSpherical §6.4 for its fusion comparison and the braiding on the
split semisimple model;
[EGNO] §§8.6 and 8.20. Construct centre dimension/finiteness inputs used
in its equivalence proof through the cited PivotalSpherical contracts.

## Layer 1: S-data and nondegeneracy

### 1.1 Trace and fusion identities

Under a spherical structure, construct `S`, prove symmetry, duality and
unit-row formulas, and show independence of simple representatives.
Establish the multiplicative character identities
`h_j(i)=S_ij/d_j`, consuming `TauCeti.leftDim_ne_zero_of_surjective` for nonvanishing and the
fusion-coefficient relation. Distinguish the ordinary trace-pairing
nondegeneracy from invertibility of this matrix.
*Needs:* Layer 0, existing spherical traces and split Grothendieck ring;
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

For modular `C`, prove `(ST)^3 = τ- S²` and `S⁴ = dim(C)² I`, using the inverse-twist
convention above. Construct the projective `SL₂(ℤ)` representation through
its presentation, with `s ↦ S/sqrt(dim C)` and `t ↦ T`.
Do not assert a canonical linear lift or congruence-kernel theorem.
*Needs:* 3.1; `TauCeti.ModularGroup.slPresentation` and
`TauCeti.ModularGroup.slLift`; [EGNO] Theorem 8.16.1.
Construct the homomorphism to the projective linear group of
`ℂ^(SimpleClasses C)` and prove its categorical generators satisfy the
relations `SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩` of [EGNO] (8.63).
Consume the existing presentation, with the second presented generator
`r=st`; compare its central extension with the FuchsianOrbifolds Layer 2
PSL₂ quotient. A projective representation need not factor through
PSL₂ since the dual permutation need not be scalar.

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
PivotalSpherical §6.4 supplies the braiding on the split semisimple
Deligne model. Its transport to the finite Deligne product and the
centralizing-image functors are constructed in 0.2; the equal-FP-dimension
fully faithful equivalence criterion is constructed in 1.2.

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

### From FuchsianOrbifolds

Layer 2 supplies the presentation of `PSL₂(ℤ)` obtained from the modular
triangle. Section 3.2 consumes the pinned `SL₂(ℤ)` presentation and owns
its categorical-generator action and the comparison with that quotient.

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
Mathematical Surveys and Monographs 205, AMS, 2015, §§8.6, 8.13–8.16,
8.19–8.20, especially Proposition 8.14.2, Corollary 8.14.4,
Theorem 8.16.1 and Proposition 8.20.12.

- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik,
  *On braided fusion categories I*, arXiv:0906.0620, Proposition 3.7
  for the pivot-free general characteristic-zero criterion, and Lemma 3.31
  for invertible objects and tensor automorphisms of the identity.
- [Nik19] D. Nikshych, *Classifying braidings on fusion categories*, in
  *Tensor Categories and Hopf Algebras*, Contemporary Mathematics 728,
  AMS, 2019, 155–167, arXiv:1801.06125, Corollary 4.8.
