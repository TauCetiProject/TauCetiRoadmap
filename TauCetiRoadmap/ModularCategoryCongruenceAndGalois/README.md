# Roadmap: congruence and Galois laws for modular categories

**Summary.** For every ordinary lift ρ of an actual modular category, prove
its exact level n = ord(ρ(t)), with N | n | 12N; prove that all matrix
entries lie in its embedded cyclotomic field ℚ(ζₙ); and prove that the
square Galois action is conjugation by a signed permutation in the same
categorical simple-label basis.
For an automorphism γ of k, it also describes the conjugate category, whose modular
data are the images under γ, and, over ℂ, the sign relating γ(√(dim C)) to the positive
square root for the conjugate.
This supplies the general theorem used by quantum and finite-group
specializations. Exact matrix certificates and abstract admissible modular
data retain their separate owners: an abstract matrix datum is not thereby
realized by a modular category.

## Conventions

Let k be an algebraically closed field of characteristic zero. Let A be a
braided spherical fusion category over k with nonsingular modular S-matrix,
finite nonempty simple-class set I, and unit class 0. Use actual pivotal
traces, dual classes, braiding and ribbon twist, rather than an independently
supplied pair of matrices. No unitarity or positivity of every simple
dimension is assumed. The complex positive square root of global dimension
is a separate normalization option, not a hypothesis over general k.

Use the Dong–Lin–Ng conventions

    S_D[i,j] = ptr(c_(V_j,V_i*) ∘ c_(V_i*,V_j))
    Θ[i,j] = δ_(i,j) θ_j
    C[i,j] = δ_(i,j*)
    p± = Σ_i d_i² θ_i^±1.

The trace is on the actual tensor product in the displayed double braiding.
Let N be the uniform Frobenius–Schur exponent: the least positive n
such that ν_n(V) = d(V) for every object V. Use the existing
`TauCeti.frobeniusSchurIndicator` for these ordinary higher indicators.
Existence, equivalence with the individual-exponent formulation and
N = ord(Θ) are targets of §0.3, with N ≥ 1. The definition follows
[NS10] §5 after Corollary 5.6, not a finite truncation of indicators.
Let Γ(L) be the kernel of reduction SL₂(ℤ) → SL₂(ℤ/Lℤ).
The least such L for a representation kernel is its congruence level.
Write the generators as s = [[0,-1],[1,0]], t = [[1,1],[0,1]].

Define the actual projective action β_D : SL₂(ℤ) → PGL(k^I) by
β_D(s) = [S_D] and β_D(t) = [Θ], using the generator relations of §0.1.
A modular representation is any ordinary lift ρ of β_D. Put s_ρ = ρ(s), t_ρ = ρ(t), and n = ord(t_ρ).
Keep N and n distinct. A finite-image representation of SL₂(ℤ), or a pair
of finite-order generators satisfying its presentation, is not an input
substitute for the modular-category realization.

## Layer 0: actual matrix and normalization comparisons

### 0.1 From the existing braided modular data

Consume BraidedFusionAndModularData §3.3 for the actual S-matrix,
character, Verlinde, nonvanishing and Gauss-sum identities over every
algebraically closed characteristic-zero k, without a square root.
PivotalSpherical §§2.1, 6.9 and 10.1 supply the actual spherical trace,
nonvanishing and ribbon compatibility under their stated hypotheses.
These generic categorical identities retain those owners. Here prove
the convention adapter on their actual categorical data.
Identify the same simple objects, dimensions, Gauss sums and charge
conjugation. Its inverse-twist T convention must be converted explicitly:
prove Θ = T⁻¹ and the first-index dual permutation relating S_D to its
trace matrix: S_D = C S, Θ = T⁻¹. If β_B(s) = [S] and
β_B(t) = [T] is the supplier’s projective action, prove
β_D = β_B ∘ ι, where ι(g) = jgj⁻¹ and j = diag(1,−1). Thus
ι(s) = s⁻¹ and ι(t) = t⁻¹. Prove Γ(L) is stable under ι and
the diagonal quotient word of Layer 4 is fixed by ι modulo n.
Use S² = dim(A) C to identify [C S] = [S⁻¹]. Prove the resulting
ordered matrix identities

    (S_D Θ)³ = p+ S_D²,
    S_D² = p+ p- C,
    p+ p- = dim(A) ≠ 0.

Do not change the supplier's conventions or infer an ordinary lift from
its projective generator equations alone. The finite order of the twist
and its identification with the Frobenius–Schur exponent are proved in 0.3,
after constructing the indicators and center comparisons. They are not
inputs obtained from a congruence theorem.
Source: [DLN] §1.3, printed pp. 2128–2129, equations (1-3), (1-4) and (1-6).

*Needs:* BraidedFusionAndModularData §3.3; PivotalSpherical §§2.1, 6.9, 10.1;
Tau Ceti `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`;
Mathlib `Matrix.ProjGenLinGroup`, `CongruenceSubgroup.Gamma`.

### 0.2 All ordinary lifts

For every sixth root ζ of p+/p-, construct the lift

    ρ_ζ(s) = (ζ³/p+) S_D,
    ρ_ζ(t) = Θ/ζ.

For every twelfth root x of unity, set
ρ_ζ,x(s) = x⁻³ρ_ζ(s), ρ_ζ,x(t) = xρ_ζ(t).
Prove the generator relations and that every ordinary lift is of this
form. Prove the character comparison, including ρ(s)² = x⁶C.
The choices need not be unique; existence and coverage are the targets.
When p+ = p-, prove the anomaly-free canonical lift is ζ = 1,
ρ(s) = S_D/p+ and ρ(t) = Θ, with p+ nonzero and (p+)² = dim(A).
No positive square root is selected over general k.
Source: [DLN] §§1.2–1.3, equations (1-2), (1-7), (1-8).

*Needs:* §0.1; Mathlib roots of unity and algebraic closedness;
Tau Ceti `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`.

### 0.3 Indicator foundations before congruence

For an actual spherical fusion category C over k, consume
PivotalSpherical §§6.9, 10.1 and 11.1–11.5 under their stated hypotheses
for nonvanishing, the finite semisimple center, its canonical spherical/ribbon
structure and coherent forgetful adjunction. These generic constructions
retain that owner. Prove here the actual simple-label, trace and normalization
comparisons and the needed general-k center modularity, using [Müger]
Theorem 1.2, printed pp. 160–161. Retain its spherical, semisimple,
finite-simple and nonzero-global-dimension hypotheses, and prove
that dim Z(C) = dim(C)² and p±(Z(C)) = dim(C). The complex
modularity supplier is only its complex specialization. Neither a bare
braided equivalence nor the source's omitted naturality checks supply the
required convention or ribbon/adjunction comparison.

Construct Vᵐ for every integer m using the actual duality and unit maps,
and the operators E_(m,l) on Hom_C(X,Vᵐ) for X in Z(C). Their indicators
are ordinary linear traces on these finite Hom spaces. Prove

    E_(m,k+l) = E_(m,k) E_(m,l) if kl ≥ 0 or m ≠ 0,
    E_(m,m+l)(f) = E_(m,l)(f) ∘ θ_X⁻¹ if m ≠ 0.

When m ≠ 0, prove invertibility and E_(m,mN) = id if θ_Xᴺ = id;
the positive period is |m|N. Do not assign inverse or mixed-sign power
laws to m = 0. Transport the construction through pivotal-preserving
strictification, and retain the actual negative-power dual comparisons.

Build the canonical center modular action from its matrix relations and
prove indicator equivariance for every integer pair, before using any
congruence-kernel conclusion. Prove existence of a common finite
Frobenius–Schur exponent, compare the common exponent with the source's
individual minima, and prove

    FSexp(C) = ord(θ_Z(C)) = FSexp(Z(C)),
    FSexp(A) = ord(Θ_A) for modular A.

Use the actual center simple-pair/ribbon comparison for the second line.
Prove center indicators and normalized center S entries lie in the actual
embedded Q_N. Period |m|N alone gives a potentially larger field; it does
not prove Q_N-rationality. Construct the finite-field restriction/extension
maps used by trace-of-powers arguments, without embedding all of k into ℂ.
This is the foundational cyclotomic construction used by 1 and 3, not the
all-lift congruence result of 2 or an assumption of the Galois theorem of 4.

Sources: [NS10] Definition 2.1, Lemmas 2.5 and 2.7, Theorem 5.4,
Corollary 5.6 and Proposition 5.7, including the intervening paragraph
extending the exponent/twist proof to algebraically closed characteristic-zero k;
[NS07] Theorems 5.5 and 7.7 are originally over ℂ;
[NSa] Theorem 5.1; [ENO] Proposition 2.9 and Remark 3.1;
[Müger] Theorem 1.2 (printed pp. 160–161), Theorem 3.16, Corollary 5.6,
  Theorem 7.10 and Proposition 8.1.

*Needs:* §0.1; PivotalSpherical §§2.1, 6.9, 10.1, 11.1–11.5;
BraidedFusionAndModularData §§0.2, 1.2;
Mathlib finite-dimensional linear traces, tensor products and cyclotomic fields;
Tau Ceti `TauCeti.frobeniusSchurIndicator`.

## Layer 1: the projective congruence theorem

Consume 0.3's independently constructed indicators, center action,
exponent and cyclotomic comparisons. Prove that the kernel of β_D, the actual
projective modular representation is a congruence subgroup of exact level N. This includes
containment of Γ(N) and the minimality argument, not only finite image.
Source: [NS10] Theorem 6.8; [DLN] §1.3 and the proof of Theorem II(i).
The canonical center congruence theorem is a separate intermediate target;
[NS10] Theorem 7.1 is used later for all-lift rationality and finite image.

For Γ(N)-invariance of indicators, construct the right-row equivalence
relation on all integer pairs. Prove its stability and the two properties
used by [SZ] §1.3: translation by the N-th unipotent power, and
(m,l) equivalent to (m,kl) when k ≡ 1 mod N and the gcd is preserved.
Supply the right-row/left-column adapter; transpose is not a group
homomorphism. The orbit criterion says Γ(N)-orbits lie within each such
relation's classes, not that an arbitrary relation equals the orbit partition.
Handle the zero row and nonprimitive gcd reduction. For N = 1, prove the
degree-one/unit-simple and actual canonical-center comparison; for N = 2,
prove normalClosure(t²) = Γ(2) in SL₂(ℤ), including its central −I.
Neither boundary may be replaced by the source's N > 2 arithmetic branch.

Prove the correctly typed multiplication bridge of [NS10] Lemma 6.6:
V = K_k(A), W = K_k(Z(A)), φ : V ⊗ V → W is the actual equivariant
simple-pair map, and μ : V ⊗ V → V is Grothendieck multiplication.
Use the form B([U_i],[U_j]) = δ_ij and the Hom-multiplicity indicators
on W to prove (gz)(g̃z′) = zz′ on V. The printed statement's undeclared
K_k(Z(C)) is not the carrier of ρ_A. Apply the bridge separately to the
canonical center with its unit invariance and exponent normalization;
then use the center tensor comparison and a nonzero contraction scalar
for the general projective statement. The indicators are those of [NS10]
§2, with equivariance in Theorem 5.4 and the summary [DLN] Theorem 5.1. Prove minimality for every positive
L with Γ(L) in the respective kernel, by the actual translation/twist order.

*Needs:* §§0.1, 0.3; Mathlib integer gcd, finite Chinese remainder theorem,
tensor products and finite-dimensional bilinear forms.

## Layer 2: congruence kernels of every linear lift

For an arbitrary positive-dimensional projective representation of SL₂(ℤ)
whose kernel has exact congruence level L, prove every ordinary lift has
congruence level m satisfying L | m | 12L. Consume
RepresentationTheory/InductionRestriction §7.2 for normalized factor sets,
the class of a projective action and its vanishing/linearization criterion:
`TauCeti.IsProjectiveRep`, `TauCeti.IsProjectiveRep.cohomologyClass`,
`TauCeti.IsProjectiveRep.cohomologyClass_eq_zero_iff`,
`TauCeti.IsProjectiveRep.exists_monoidHom_of_cohomologyClass_eq_zero` and
`MonoidHom.exists_isProjectiveRep_toPGL_eq`. Preserve its chosen-basis
and nonzero/faithful-scalar-action hypotheses for the intrinsic PGL class.
Consume CohomologyOfGroups §6.4 for inflation. Here prove that the
class of the composite under finite reduction is the inflation of the
same class, and the specialized level and multiplier comparisons.
The essential arithmetic input is the specified Schur-multiplier theorem
for SL₂(ℤ/Lℤ): its second cohomology is trivial unless 4 | L, and the
reduction from level 2L kills the inflation obstruction. The full
multiplier input is [Beyl] Theorem 3.9; the 2-primary inflation
vanishing is [Beyl] Corollary 3.10. [DLN] Theorem 2.1 supplies
the reduction to the 2-primary computation, not a replacement proof
of those two multiplier statements. Handle L = 1
separately from the source's multiplier theorem stated for L > 1.

Prove that the twelfth-root characters are trivial on Γ(12), using
Γ(12) ≤ SL₂(ℤ)′ ([Beyl] Lemma 1.13 as cited by [DLN]). Consume the
existing native normal-congruence level comparison rather than rebuilding
[DLN] Lemma A.1: `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem`
in `TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.lean`
requires a normal subgroup containing Tᴺ and Γ(ν), with ν ≠ 0.
Together with `Subgroup.strictLevel_dvd_iff_of_normal` in
`TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/StrictLevel.lean`
and `CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_iff_strictLevel_dvd`,
it identifies the exact congruence level with the quotient translation order.
Keep normality and the positive existing congruence level; do not replace
strict level by the level after adjoining the center. The categorical
application and the specialized multiplier proof remain targets here.
Apply the result to Layer 1
to obtain, for every modular representation of A,

    Γ(n) ≤ ker(ρ),  ker(ρ) has exact level n,  N | n | 12N.

Source: [DLN] Theorem 2.1, Lemma 2.2, Theorem 2.3, Lemma A.1 and
Theorem II(i), printed pp. 2131–2134 and the appendix.
Consume existing group cohomology, inflation, finite reduction and
presentation carriers. The specialized multiplier computation and lift
comparison are owned here; the general cohomology theory is not rebuilt.

*Needs:* §§0.1–0.2; Layer 1; RepresentationTheory/InductionRestriction §7.2;
CohomologyOfGroups §6.4; Mathlib congruence subgroups and roots of unity;
Tau Ceti `TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.lean`
and `TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/StrictLevel.lean`;
Tau Ceti `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`.

## Layer 3: rationality in the actual lifted cyclotomic field

For every lift, choose a primitive n-th root ζ_n in k and the actual
embedded field K_n = ℚ(ζ_n). Prove every entry of ρ(γ), for every γ,
lies in K_n. Preserve the simple-class basis used by the category.
A conjugate representation in an arbitrary unrelated basis need not have
the same entrywise field statement. Prove compatibility with the
twelfth-root character comparison and each lift's own n.
Source: [NS10] Theorem 7.1; [DLN] Theorem II(ii).
Finite level and eigenvalues alone do not supply this rationality proof.

*Needs:* §§0.2–0.3; Mathlib cyclotomic intermediate fields, primitive
roots and finite Galois restriction/extension maps.

## Layer 4: signed permutations and the square Galois action

For every σ in Gal(K_n/ℚ), prove

    G_σ = σ(s_ρ) s_ρ⁻¹ is a signed permutation matrix,
    σ²(ρ(γ)) = G_σ ρ(γ) G_σ⁻¹  for every γ in SL₂(ℤ).

Here σ² is composition of field automorphisms, not entrywise squaring.
With G_σ[i,j] = ε_σ(i) δ_(σ̂(i),j), prove
σ²(t_ρ[i,i]) = t_ρ[σ̂(i),σ̂(i)]. Construct the permutation and signs on
the same simple labels. For a relatively prime to n and ab ≡ 1 mod n,
prove the exact formula, with σ_a(ζ_n) = ζ_n^a,

    G_(σ_a) = t_ρ^a s_ρ t_ρ^b s_ρ t_ρ^a s_ρ⁻¹.

Prove independence of the integer representative b and the corresponding
group-element comparison in the finite quotient. Use BraidedFusionAndModularData §3.3 for the general-k
Verlinde eigenvalue and exhaustive fusion-character comparison in the
same simple basis, through the adapter of §0.1. Prove
the generalized-indicator technical lemma, rather than assume it from
an approximate matrix calculation. Source: [DLN] Theorem II(iii)–(iv),
§4, Lemma 4.2 and its proof in §5.

The unnormalized twist Θ does not satisfy the same square Galois law
for every modular category. Retain [DLN] Example 4.6 and Proposition 4.7:
the additional unnormalized law is tied to the anomaly being a fourth
root of unity. Do not drop the lift's scalar normalization.

*Needs:* Layers 0–3; BraidedFusionAndModularData §3.3;
Mathlib finite Galois groups, matrix inverses and signed permutation matrices.

## Layer 5: exported comparisons

Export the actual finite-quotient representation, the exact level, embedded
cyclotomic entry witnesses, signed permutations and the square-action law
to ModularRepresentationCertificates. QuasiHopfAlgebrasAndTwists and
QuantumGroupModularData retain ownership of their categorical and
normalization specializations as downstream applications, rather than
construction suppliers. This roadmap supplies the general theorem.
ModularDataClassificationCertificates §2.1 owns its twelve-lift bookkeeping.
An application there must independently match a genuine categorical datum
and check its remaining admissibility clauses. These four conclusions
do not prove every item of its LiftConditions for an arbitrary abstract
datum, a bound on all possible ranks, or completeness of an enumeration.

*Needs:* Layers 0–4.

## Layer 6: Galois conjugates of modular categories

Here γ is an automorphism of the whole field k, and C^γ is the conjugate category of
PivotalSpherical §12.1: the same braided monoidal category with a : k acting by γ⁻¹(a).
Layers 3–4 act on the entries of matrices attached to one category. This layer
constructs the categories whose matrices are the conjugated ones. By the Tau Ceti theorem
`AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, every automorphism of
ℚ(ζₙ) ⊆ k is the restriction of some such γ.

### 6.1 Conjugate modular data

Let A be a braided spherical fusion category over k. Give A^γ the same braiding and
spherical structure. Prove, for the same simple labels,

    S_D(A^γ) = γ(S_D(A)),   Θ(A^γ) = γ(Θ(A)),   C(A^γ) = C(A),
    d_i(A^γ) = γ(d_i(A)),   p±(A^γ) = γ(p±(A)),

entrywise, and the same for the S and inverse-twist T of BraidedFusionAndModularData §3.3.
Deduce that A^γ is modular iff A is, that the uniform Frobenius–Schur exponents
agree, and that β_(A^γ) is the composite of β_A with the map induced by γ on PGL(k^I).
If ρ is an ordinary lift of β_A, then γ∘ρ, formed entrywise, is an ordinary lift
of β_(A^γ) with ord(γ(t_ρ)) = ord(t_ρ).

*Needs:* §§0.1–0.3; PivotalSpherical §§12.1–12.3; BraidedFusionAndModularData §3.3.

**Check.** For the semion category, with θ = (1, i), and γ(i) = −i, the conjugate has θ = (1, −i)
and the same S-matrix.

### 6.2 Centralizers, algebras and centre relations

For a braided fusion category C over k, with no pivotal structure assumed, prove that
the centralizer of a fusion subcategory of C is its centralizer in C^γ, and that the
transparent objects agree. Hence C is nondegenerate iff C^γ is. By PivotalSpherical §12.1,
(C^rev)^γ ≃ (C^γ)^rev. Make the equivalence of PivotalSpherical §12.5 braided for braided C and D.

For fusion categories C, D and A, with C and D braided, prove that a k-linear braided equivalence
C ⊠ D^rev ≃ Z(A) induces a k-linear braided equivalence C^γ ⊠ (D^γ)^rev ≃ Z(A^γ). In particular C is
k-linearly braided equivalent to a Drinfeld centre iff C^γ is.

An algebra object B of C is one of C^γ, with the same multiplication and unit.
Commutativity, a bimodule section of the multiplication, and dim Hom(𝟙, B) agree in the two
categories. The category of right B-modules in C^γ is the conjugate of that in C, compatibly with
free modules and the forgetful functor. For k = ℂ and B commutative, prove this for the full
subcategory of local modules, as a braided monoidal category.

*Needs:* PivotalSpherical §§12.1–12.2, 12.5–12.6; BraidedFusionAndModularData §§0.1–0.2, 1.2;
TensorGroupActionsAndEquivariantization §0.3; Mathlib `CategoryTheory.MonObj` and
`CategoryTheory.IsCommMonObj`.

### 6.3 The dimension signature and the central charge

Let k = ℂ. For a fusion category C write dim C for the global dimension of
PivotalSpherical §6.2. By PivotalSpherical §6.9, applied to the inclusion of the algebraic closure
of ℚ in ℂ, dim C is a real number at least 1, with no pivotal structure assumed. Write √(dim C) for
the positive square root. Since dim(C^γ) = γ(dim C) is again positive, define ε_γ(C) ∈ {1, −1} by

    γ(√(dim C)) = ε_γ(C) √(dim C^γ).

For fusion categories C and D over a field, prove dim(C ⊠ D) = dim C · dim D for the Deligne
product of PivotalSpherical §6.4: up to isomorphism its simple objects are the X ⊠ Y with X simple
in C and Y simple in D, and |X ⊠ Y|² = |X|² · |Y|² for the squared norms of PivotalSpherical §6.1,
computed with a_X ⊠ a_Y : X ⊠ Y ≅ X** ⊠ Y**. This product formula belongs with
PivotalSpherical Layer 6, which defines the global dimension and the Deligne product. Prove that
ε_γ(C) depends only on the ℂ-linear
monoidal equivalence class of C, that ε_(δγ)(C) = ε_δ(C^γ) ε_γ(C), and that
ε_γ(C ⊠ D) = ε_γ(C) ε_γ(D). Prove ε_γ(Z(A)) = 1 for every fusion category A: here
√(dim Z(A)) = dim A, and γ(dim A) = dim(A^γ) is positive. Deduce that a ℂ-linear braided
equivalence C ⊠ D^rev ≃ Z(A) implies ε_γ(C) = ε_γ(D).

For modular C over ℂ, define its multiplicative central charge ξ(C) = p₊(C)/√(dim C), for the given
spherical structure. With the same spherical structure on C^γ, prove

    ξ(C^γ) = ε_γ(C) γ(ξ(C)).

For this, apply γ to p₊(C) = ξ(C) √(dim C) and use §6.1.

Source: [NRWZ] Definition 3.1, Lemma 3.3 and Theorem 3.5 for E = Vec. The central charge formula is
the identity γ(p₊)/|γ(p₊)| = ε_γ(C) γ(ξ(C)) in the proof of their Theorem 4.1, read in C^γ. Their
statement of that theorem concerns the higher Gauss sums of C itself.

*Needs:* §6.1; PivotalSpherical §§6.1–6.2, 6.4, 6.9, 11.4, 12.3, 12.5–12.6;
BraidedFusionAndModularData §3.1.

**Checks.**

- For the semion category, dim = 2 and ξ = ζ₈ with ζ₈ = e^(2πi/8). If γ(ζ₈) = ζ₈³, then
  γ(√2) = −√2, so ε_γ = −1 and ξ(C^γ) = −ζ₈³ = ζ₈⁻¹. This is the central charge of the conjugate,
  whose nontrivial twist is −i. Omitting the sign gives the wrong value ζ₈³.
- An Ising category has dim = 4, so ε_γ = 1 for every γ, although γ may change the sign of √2.
- Let C be the Fibonacci category with dim C = (5+√5)/2, so √(dim C) = 2cos(π/10), and let
  γ(ζ₂₀) = ζ₂₀³ with ζ₂₀ = e^(2πi/20). Then γ(2cos(π/10)) = 2cos(3π/10) = √(dim C^γ), so
  ε_γ(C) = 1, while γ(2cos(3π/10)) = −2cos(π/10) = −√(dim (C^γ)^γ), so ε_γ(C^γ) = −1. The
  identity functor C → C^γ is a monoidal equivalence that is not ℂ-linear, so the invariance of
  ε_γ fails without ℂ-linearity.

### 6.4 Comparison with the square Galois action

Let A be modular, ρ an ordinary lift of β_A, n = ord(t_ρ), and σ the restriction of γ to K_n. By
Layer 4, γ²∘ρ = G_σ ρ G_σ⁻¹. Combine this with §6.1: the lifts γ²∘ρ of β_(A^(γ²)) and ρ of β_A are
conjugate by a signed permutation of the common simple labels. State this comparison for matrices
only. It does not give a k-linear braided equivalence between A^(γ²) and A.

*Needs:* §6.1; Layers 3–4.

**Check.** Let A be the Fibonacci category over ℂ with θ_τ = e^(4πi/5), and take the lift with
t_ρ = diag(e^(−7πi/30), e^(17πi/30)) in the order (𝟙, τ), so n = 60. For γ(ζ₆₀) = ζ₆₀⁷, the map γ²
sends ζ₆₀ to ζ₆₀⁴⁹ and exchanges the two entries of t_ρ, with G_σ = [[0, 1], [−1, 0]] up to sign.
It fixes √5, so A^(γ²) has the same dimensions as A, but its nontrivial twist is e^(−4πi/5).
Since A has only one pivotal structure, ℂ-linear braided equivalences preserve twists, and A^(γ²)
is not ℂ-linearly braided equivalent to A. The identity functor A^(γ²) → A is a braided
equivalence, but it is not ℂ-linear: it sends θ_τ to the same morphism, read as e^(4πi/5) in A.

## Scope and ownership

This roadmap owns the modular-category convention adapter, generalized
indicators and congruence/Galois proofs. BraidedFusionAndModularData §3.3
owns the general-field modular-matrix identities. PivotalSpherical owns
generic trace, fusion-center and adjunction constructions, and the conjugate
of a category along a field automorphism; Layer 6 here owns its modular
data, its compatibility with centralizers and local modules, and the
dimension signature. Finite matrix
certificates, abstract admissible modular data and categorical quantum
specializations retain their separate owners. Analytic modular forms,
VVMF reconstruction and numerical enumeration are outside this scope.

Dependency order: §0.1 → §0.2; §0.1 → §0.3; §0.3 → Layer 1;
§0.2 + Layer 1 → Layer 2; §§0.2–0.3 → Layer 3;
Layers 0–3 + the §5 indicator lemma → Layer 4; Layers 0–4 → Layer 5;
§§0.1–0.3 → §6.1 → §6.3; §6.1 + Layers 3–4 → §6.4. Section 6.2 needs no earlier layer.
The center action, exponent and center-rationality constructions precede
the congruence conclusion, which supplies none of its own premises.
Quantum, quasi-Hopf and abstract classification targets are downstream
consumers, not construction prerequisites.

## Exact supplier contracts

### From PivotalSpherical and BraidedFusionAndModularData

PivotalSpherical §§2.1, 6.9, 10.1 and 11.1–11.5 supply actual traces,
nonvanishing, ribbon compatibility, coherent forgetful adjunction and the
finite spherical center under their stated hypotheses. Its §§12.1–12.3 and
12.5–12.6 supply conjugate categories to Layer 6. Its §§6.1–6.2, 6.4, 6.9 and
11.4 supply to §6.3 the squared norms, the pivot-free global dimension, the
Deligne product, the bound dim C ≥ 1 over ℂ and dim Z(A) = (dim A)².
BraidedFusionAndModularData
§3.3 supplies the general-field matrix, character, Verlinde and Gauss-sum
identities. Its §§0.2 and 1.2 supply central tensor functors and the
pivot-free factorizability comparison. Its §0.1 supplies the centralizers and
transparent centre used in §6.2, and its §3.1 the Gauss sums p± with
p₊p₋ = dim C used in §6.3. The general-k center modularity,
actual label/ribbon comparisons and indicators in §0.3 are constructed here.

### From RepresentationTheory/InductionRestriction and CohomologyOfGroups

RepresentationTheory/InductionRestriction §7.2 supplies projective factor
sets, their class and vanishing/linearization criterion, with its finite
basis and nonzero/faithfulness requirements. CohomologyOfGroups §6.4
supplies inflation. Layer 2 constructs the reduction/inflation compatibility,
specialized SL₂ multipliers and level bookkeeping, without duplicating those
generic classes or their lifting criterion.

### From TensorGroupActionsAndEquivariantization

TensorGroupActionsAndEquivariantization §0.3 supplies, for a commutative
algebra object of a ℂ-linear semisimple braided monoidal category with simple
unit, its right modules, its local modules and the braided monoidal structure
on local modules, which §6.2 carries to the conjugate category.

### From Mathlib and Tau Ceti

The pinned `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`
and Mathlib `CongruenceSubgroup.Gamma` supply the general-field generator
presentation and finite reduction carriers. Mathlib supplies cyclotomic
fields, primitive roots, finite Galois automorphisms and exact matrices;
Layers 3–4 construct their actual embeddings and entry witnesses in the
categorical simple basis. `TauCeti.frobeniusSchurIndicator` supplies the
ordinary higher indicator used in the uniform exponent definition.
The pinned Wohlfahrt and StrictLevel files supply the normal-congruence
level comparison used in Layer 2, with the normality and nonzero-level
hypotheses above. ModularRepresentationCertificates §§1.1–1.2 and
4.1–4.2 receive the complex specialization as downstream consumers in
Layer 5; they do not supply the general-k categorical construction.
Mathlib `CategoryTheory.MonObj` and `CategoryTheory.IsCommMonObj` supply the
algebra objects of §6.2 and their commutativity. The Tau Ceti theorem
`AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, in
`TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`, says that for fields
F ⊆ K ⊆ Ω with K normal over F and Ω algebraically closed, every automorphism
of K over F is the restriction of one of Ω; Layer 6 applies it to
ℚ ⊆ ℚ(ζₙ) ⊆ k.

## References

- [DLN] C. Dong, X. Lin and S.-H. Ng, *Congruence property in conformal
  field theory*, Algebra & Number Theory 9 (2015), 2121–2166,
  [published paper](https://msp.org/ant/2015/9-9/ant-v9-n9-p03-s.pdf),
  Theorem II, §§1.2–1.4, 2, 4–5 and Appendix A.
- [Beyl] F. R. Beyl, *The Schur multiplicator of SL(2, ℤ/mℤ) and the
  congruence subgroup property*, Mathematische Zeitschrift 191 (1986),
  23–42, [DOI](https://doi.org/10.1007/BF01163607), Theorem 3.9,
  Corollary 3.10 and Lemma 1.13, with these locators as cited by [DLN].
- [NS10] S.-H. Ng and P. Schauenburg, *Congruence subgroups and
  generalized Frobenius–Schur indicators*, Communications in Mathematical
  Physics 300 (2010), 1–46, Theorems 6.7–6.8 and 7.1.
- [NS07] S.-H. Ng and P. Schauenburg, *Frobenius–Schur indicators and
  exponents of spherical categories*, Advances in Mathematics 211 (2007),
  34–71, Theorem 7.7.

- [NSa] S.-H. Ng and P. Schauenburg, *Higher Frobenius–Schur indicators for
  pivotal categories*, [author version](https://arxiv.org/abs/math/0503167v2),
  31 December 2005, Theorem 5.1 and the pivotal transport comparisons.
- [ENO] P. Etingof, D. Nikshych and V. Ostrik, *On fusion categories*,
  [author version](https://arxiv.org/abs/math/0203060v11), 28 April 2017,
  Proposition 2.9, Remark 3.1 and Appendix 10. This version is not asserted
  to have identical pagination to the 2005 journal article.
- [Müger] M. Müger, *From subfactors to categories and topology II: The
  quantum double of tensor categories and subfactors*, Journal of Pure and
  Applied Algebra 180 (2003), 159–219,
  [published paper](https://www.math.ru.nl/~mueger/PDF/10.pdf),
  Theorem 1.2 (printed pp. 160–161), Theorem 3.16, Corollary 5.6,
  Theorem 7.10 and Proposition 8.1.
- [NRWZ] S.-H. Ng, E. C. Rowell, Y. Wang and Q. Zhang, *Higher central
  charges and Witt groups*, Advances in Mathematics 404 (2022), 108388,
  [author version](https://arxiv.org/abs/2002.03570v3), Definition 3.1,
  Lemma 3.3 and Theorems 3.5 and 4.1.
- [SZ] Y. Sommerhäuser and Y. Zhu, *Hopf algebras and congruence subgroups*,
  [author version](https://arxiv.org/abs/0710.0705v2), 6 February 2008,
  the orbit theorem in §1.3 and its §1.2/§1.3 arithmetic inputs.

**Authorship.** The scope was selected by **Jin-Cheng Guu**. The original
roadmap was developed with **sol 6.1**, using the cited textbooks and
papers as mathematical sources; their authors retain credit.
