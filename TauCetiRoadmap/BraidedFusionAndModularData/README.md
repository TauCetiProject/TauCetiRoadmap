# Roadmap: braided fusion categories and modular data

**Summary.** This roadmap develops centralizers in braided fusion categories,
the Müger centre, and the equivalence between trivial transparent centre,
factorizability and invertibility of the modular S-matrix. For modular
categories it proves the S-matrix square identity, Verlinde formula, Gauss-sum
relations and the resulting projective action of the modular group.

Layers 0 and the pivot-free part of 1.2 work over any algebraically
closed field `k` of characteristic zero. Trace/matrix Layers 1.1, 2 and §§3.1–3.2 work over `ℂ`;
§3.3 proves the pre-modular fusion-character and transparent-centre
criteria, followed by the modular matrix identities over general `k`,
without a square-root normalization. Braided fusion categories need not start with a
pivotal structure; the modular-data layers explicitly assume a spherical
structure and its ribbon twist. PivotalSpherical supplies traces, dimensions,
ribbon compatibility and the fusion centre. Existing braided and centre APIs
are reused. TensorMoritaAndCentres supplies broader centre comparisons but
is not needed to derive Verlinde from a modular category. Layers 0–1 build
centralizers and S-data; Layers 2–3 prove modular identities and the centre
example, followed by Gauss sums and the projective modular-group action.

The final layer extends the finite categorical centralizer and tensor-decomposition theorems to nonsemisimple braided tensor categories. It uses native relative centres and constructs topologizing subcategories, the required finite comparisons and FP-dimension formulas, and double centralizers, then proves nondegenerate ribbon factorization and finite prime decomposition. It uses finite-category and Morita suppliers without assuming an S-matrix criterion remains valid outside fusion categories.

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
Give the braided Deligne product and the induced braided functor from
two centralizing braided images as explicit targets, not presumed APIs.
*Needs:* 0.1, FiniteTensorAndExactModuleCategories §0.4 for the
finite Deligne product and PivotalSpherical §6.4 for its fusion comparison;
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

## Layer 5: finite nonsemisimple centralizers and decomposition

This layer works over an algebraically closed field of arbitrary characteristic with finite braided tensor categories, without semisimplicity or a pivotal structure unless specified. Nondegenerate here means the transparent centre consists of finite sums of the unit. Compare with the fusion predicates above; a finite nondegenerate ribbon category is not called a fusion category. The internal-coend Hopf-pairing and weak-factorizability equivalences are outside this layer; the categorical factorization and transparent-centre comparison needed below are proved here.

### 5.1 Topologizing finite subcategories and centralizers

Construct full replete subcategories closed under finite sums and subquotients, with induced finite abelian structures and exact fully faithful inclusions. Construct the right adjoint by largest subobjects lying in the subcategory and the left adjoint by the dual quotient argument; prove existence from finite length, not arbitrary infinite coproducts. With tensor and both dual closure obtain finite tensor subcategories. For a set of objects construct its Müger centralizer, prove subquotient, tensor and both dual closure and finiteness, and define the transparent centre. Prove symmetry of centralization and its intersection/join identities. Compare with §0.1 on fusion categories; closure under extensions is not inserted into the definition of topologizing.
Source: S Definition 4.3, Lemma 4.4; LW (4.1), Lemma 4.2.
*Needs:* FiniteTensorAndExactModuleCategories §§0.1–0.3; Mathlib full subcategories, abelian subobjects and braided rigid categories.

### 5.2 Relative centres, adjoints and their finite dimensions

For a tensor full S⊆C use the native relative centre of the inclusion S→C with half-braidings against S. Apply OcneanuRigidity §1.9 for the rigid structure and construct the restriction Z(C)→Z(S;C). Compare it with the dual of S⊠C^rev acting on C by (X,Y)⋅m=X⊗m⊗Y. Prove that action is exact because projective Y makes X⊗m⊗Y projective, even though projective X in S need not remain projective in C. Deduce finiteness, FPdim Z(S;C)=FPdim(S)FPdim(C) and dominance of restriction by the fully faithful inclusion and its dual. Construct the finite relative central coends Z_S(V)=∫^X∈S X*⊗V⊗X through finite Deligne/Eilenberg–Watts and the largest-subobject adjoint, their universal maps and central Hopf-monad/free-module comparison. Prove FPdim Z_S(1)=FPdim(S), also for ∫^X∈S X⊠X in C^op⊠C, using the actual adjoint dimension formula. These coends supply the dimension proof below; no arbitrary coends in a finite category are assumed to exist.
Source: S Lemmas 2.2, 2.3, 4.5, 4.6, 4.7; the dominance of restriction is the dual of the fully faithful inclusion, [EGNO] Theorem 7.17.4 (dualization exchanges injective and surjective exact pairs).
*Needs:* §5.1; OcneanuRigidity §1.9; FiniteTensorAndExactModuleCategories §§0.3–0.5, 2.1–2.2; TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1; Mathlib ends, coends and monoidal natural transformations.

### 5.3 Intersections, generated images and FP dimension

For tensor full A,B⊆C whose tensor-product functor is strong monoidal, define A∨B as the subquotient-closed image of A⊠B→C and construct its finite tensor structure. Prove FPdim(A∨B)FPdim(A∩B)=FPdim(A)FPdim(B). Use F:A^(op,rev)⊠B→A∨B, X⊠Y↦X*⊗Y, its right adjoint and the finite Eilenberg–Watts/relative-coend identification R(1)≃∫^X∈A∩B X⊠X. Prove all dual/opposite conversions and the adjoint dimension ratio. An object in the generated image is a subquotient of F(X), not necessarily isomorphic to F(X); use dominance rather than asserting essential surjectivity from the definition of image.
Source: S Lemma 4.8, (4.2) and its proof.
*Needs:* §§5.1–5.2; FiniteTensorAndExactModuleCategories §§0.3–0.5; Mathlib finite tensor/dual functors.

### 5.4 Categorical factorization and the transparent centre

Construct the exact braided strong monoidal functor C⊠C̄→Z(C), (V,W)↦V⊗W, with half-braiding (c_(V,X)⊗id)(id⊗c_(X,W)⁻¹). Here C̄ uses the source's reversed tensor product/inverse braiding; prove its conversion to the existing same-tensor reverse-braiding convention explicitly. Identify its two fully faithful images C_+,C_- and their intersection with C'. Apply 5.3 and FPdim Z(C)=FPdim(C)² to prove the functor is an equivalence iff C'≃Vect_fd(k). Supply the finite dominant-equal-FPdim equivalence argument and the fact FPdim(C')=1 iff C'≃Vect_fd(k). This is the finite categorical factorizability theorem, independent of an S-matrix on simple classes.
Source: S (3.10), (3.11), (4.3), (4.4), Theorem 4.2; the equal-FPdim equivalence step is [EGNO] Proposition 6.3.4.
*Needs:* §§5.1–5.3; FiniteTensorAndExactModuleCategories §§0.4–0.5; TensorMoritaAndCentres §3.1; Mathlib monoidal centres and braided functors.

### 5.5 Double centralizers and their FP dimension

For a tensor full E⊆D prove FPdim(E)FPdim(E')=FPdim(D)FPdim(E∩D') and E''=E∨D'. First prove the nondegenerate-D case by the relative-centre restriction, two images from 5.4 and 5.3. Then prove the general case by embedding D in its nondegenerate centre, comparing the relative centralizers and both intersection/join dimensions; construct the centre's nondegenerate factorization from its regular bimodule description rather than assuming the theorem being proved. In particular nondegenerate D gives E''=E and FPdim(E')=FPdim(D)/FPdim(E). Inclusion plus equal FP dimension is converted to an actual equivalence of finite categories.
Suggested.lean states the nondegenerate case `D″ = D` as `Layer5.centralizer_centralizer`, with `Layer5.centralizer` and `Layer5.IsTensorFull`.
Source: S Theorem 4.9, (4.5), (4.6), with both cases of its proof; the factorizability of the centre used in the general case is [EGNO] Proposition 8.6.3.
*Needs:* §§5.1–5.4; TensorMoritaAndCentres §§1.1–1.2, 3.1–3.2; FiniteTensorAndExactModuleCategories §0.5.

### 5.6 Nondegenerate centralizers and ribbon factorization

For nondegenerate D and topologizing tensor full E, prove the intrinsic transparent centres of E' and E are equivalent by identifying both with E∩E' using 5.5. Thus the relative centralizer is nondegenerate iff E is. For a chosen ribbon D construct the inherited ribbon structures on E and E'; twists are morphisms of these full subcategories. If E is nondegenerate, construct the braided tensor equivalence E⊠E'≃D from tensoring, prove dominance and equal FP dimension, and compare its twist so it is ribbon. The given E is not assumed semisimple.
Source: LW Lemma 2.9, Theorem 4.3, Theorem 4.17 and their proofs; the equal-FPdim equivalence step is [EGNO] Proposition 6.3.4.
*Needs:* §§5.1, 5.3–5.5; FiniteTensorAndExactModuleCategories §§0.4–0.5; Tau Ceti `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory`; Mathlib braided functors and equivalences.

### 5.7 Finite prime ribbon decomposition

Define prime finite nondegenerate ribbon categories by every topologizing nondegenerate tensor full subcategory being either Vect_fd(k) or the whole category. Prove every such category is a finite Deligne product of prime categories by repeatedly applying 5.6 to a proper nontrivial subcategory. Prove termination: every nontrivial finite tensor category has FP dimension at least 2 from its projective-weighted regular object (including the one-simple nonsemisimple case); each split has two factors of dimension at least 2. Bound the number of nontrivial leaves by 2^r≤FPdim(D). Treat Vect_fd(k) as the empty product. No uniqueness of the prime factors is claimed. This is tensor-factor primality, not prime numeric FP dimension.
Source: LW Definition 4.19, Corollary 4.20; the termination estimate is proved here.
*Needs:* §§5.5–5.6; FiniteTensorAndExactModuleCategories §0.5; Mathlib finite products and real inequalities.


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
classification or congruence results. Layer 5 owns finite nonsemisimple categorical factorizability, centralizers and ribbon tensor decomposition; the internal-coend Hopf-pairing/weak-factorizability equivalences remain separate.

## Exact supplier contracts

### From PivotalSpherical

Squared norms, characteristic-zero nonvanishing, ribbon compatibility and
centre fusion/global-dimension statements are used under their specified
hypotheses. Section 11.6 supplies the pivot-free fusion centre FP-dimension
square for 1.2; 11.4's squared-norm/categorical formula is different.
The FP formula uses the induction and positive-character comparisons
of 11.1/11.6, independently of module-dual FP invariance.

### From FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres

FiniteTensorAndExactModuleCategories §§0.4–0.5 supplies finite monoidal
Deligne products and their FP-dimension formula. TensorMoritaAndCentres
§§3.1–3.2 supplies the finite centre and braided Morita comparison.
The braided Deligne refinement and the equal-FP-dimension fully faithful
equivalence criterion are constructed in 0.2 and 1.2 here. Layer 5 also
uses FiniteTensorAndExactModuleCategories §§0.3–0.5 for finite abelian
models, adjoints, projective-weighted FP dimension and Deligne products,
and TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1–3.2 for exact
module categories, their duals and the regular bimodule centre. The
finite relative-centre restrictions, comparisons and coends, topologizing
subcategories, and centralizer dimension and decomposition theorems are
constructed in 5.1–5.7 here; they are not assumed from the fusion S-matrix
results.

### From OcneanuRigidity

Section 1.9 supplies the inherited left and right duals, evaluations and
coevaluations on the native relative centre of a rigid inclusion. Section
5.2 here retains the finite comparison, restriction, coends and
FP-dimension results.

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
  for the pivot-free general characteristic-zero criterion.


- [S] K. Shimizu, *Non-degeneracy conditions for braided finite tensor categories*, arXiv:1602.06534v2, §4, especially the relative-coend/FP-dimension construction, Lemmas 2.2–2.3 and 4.4–4.8, Theorems 4.2 and 4.9, Definition 4.3.
- [LW] R. Laugwitz and C. Walton, *Constructing non-semisimple modular categories with relative monoidal centers*, arXiv:2010.11872v2, Lemma 2.9, (4.1), Lemma 4.2, Theorems 4.3 and 4.17, Definition 4.19, Corollary 4.20. Layer 5 treats finite transparent-centre nondegeneracy with a chosen ribbon structure; it does not supply the separate distinguished-object square-root condition for ribbon structures on an arbitrary centre.
