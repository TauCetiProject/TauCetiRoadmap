# Roadmap: low-rank modular-data classification

**Summary.** Prove numerical Verlinde associativity, the twelve linear
SL₂(ℤ) lift relations from the numerical core, the separate level/Galois
conditions needed for classification, the integral squared-Egyptian-
fraction reduction, and classification by simultaneous relabeling. Concrete
classification targets are rank one, the eight rank-two raw data below, and
numerical membership/inequivalence checks for the rank 3–12 lists of
Ng–Rowell–Wen. Higher-rank exhaustiveness is conditional on realization
by a modular tensor category and the categorical inputs named in §3.2.
The rank-twelve target also retains its exceptional-level hypothesis.
Numerical admissibility alone does not give higher-rank exhaustiveness.
Section 3.3 adds the explicit finite order bound for ranks one through twelve,
finite raw fibres of each fusion key, total finiteness conditional on the
fusion bound derived by §3.3.5 from SubspaceTheorem §8.2 and the owned
arithmetic adapters, and finite-list bookkeeping for specified complete
branches. Section 3.3.5 retains those unproved adapters and the separate
effective-enumeration requirements. Section 3.4 records the joint eight-part
completion contract across classification, principal parts, finite equality,
all-degree arithmetic and orbit bookkeeping, with each source limitation and
acceptance gate kept explicit.

## Conventions

Use raw S with unit 0, S₀₀=θ₀=1, real nonzero dᵢ=S₀ᵢ, D²=Σdᵢ²>0,
T=diag(θ), an involution i↦i* fixing 0, and Cᵢⱼ=δᵢ,ⱼ*.
Require S symmetric, SS†=D²I, S²=D²C, and (ST)³=p⁺S²,
where p±=Σdᵢ²θᵢ^(±1). Raw order N=ord(T), projective order, and the
level n=ord(ρ(t)) of a normalized linear lift are distinct notions.

Nᵢⱼᵏ=D⁻²Σₗ SₗᵢSₗⱼconj(Sₗₖ)/dₗ. The source's balancing is
Sᵢⱼ=ΣₖNᵢⱼᵏ(θᵢθⱼ/θₖ)dₖ. Raw equivalence is simultaneous relabeling
by σ fixing 0: S′_(σi,σj)=Sᵢⱼ, θ′_(σi)=θᵢ, and (σi)*′=σ(i*).
Fix the complex cyclotomic embedding. Galois conjugation and a change of linear
lift are not included in this equivalence.

## Layer 1: numerical data and admissibility

### 1.1 Cyclotomic arithmetic

For N>0 and a primitive root ζ, evaluation identifies ℚ[X]/(Φ_N) with
ℚ(ζ); zero evaluation is equivalent to divisibility by Φ_N. Conjugation
is ζ↦ζ⁻¹. A denominator represented by p is invertible exactly when
its residue is nonzero. Use Mathlib `CyclotomicField N ℚ`, polynomial
division, `Polynomial.cyclotomic_eq_minpoly_rat` and `minpoly.dvd_iff`.
These are arithmetic suppliers rather than new headline targets.

*Needs:* Mathlib cyclotomic fields, primitive roots, embeddings and matrices.
Source: Ng–Rowell–Wen v2, Proposition II.1 items 4,6–7.

#### Raw squared-dimension and Galois denominator adapters

Bind the native squared dimension `Σ_j d_j conj(d_j)` to II.1(3).
The equality with `Σ_j d_j²` consumes the actual real-dimension condition.
For an exact normalized lift and the same distinguished unit u, II.4(12)
requires the entire u-row to be all real or all imaginary, with every entry
nonzero. Its ratios d_j=s_uj/s_uu are therefore real and nonzero, d_u=1,
and the supplied unit-ratio integrality places them in O_N⊂Q_N, with raw
N=ord(T). This does not place the normalized s entries or D itself in Q_N.

Using exact field representatives define δ_N=Σ_j d_j² in Q_N. Its fixed
complex embedding is the raw D², positive and at least 1; closure of O_N
under sums and products gives δ_N∈O_N. Every raw-field automorphism σ is
injective, hence σ(δ_N), σ(d_j) and their products are nonzero. Prove exact
inverse/Galois transport for the existing Verlinde and indicator denominators.
No extra guarded admissibility condition is needed for these nonzero values.
The literal distinct-conjugate norm is not an ambient-field norm with repeated
factors. Transport involving D or normalized entries requires its own field
extension and embedding adapters; raw N is not replaced by a lift level.

With the additional unitary lift condition, the same row gives
`D²=1/|s_uu|²`. It is `1/s_uu²` in the real case and `−1/s_uu²` in the
imaginary case. Rank-one raw S=T=1, D=1 with normalized s_uu=−i tests the
necessary minus sign. Nonzero ratios σ(δ_N)/δ_N are field units; integrality
of a quotient and its inverse, hence being an O_N unit, require separate
proofs. Positive sums of integral real squares alone do not supply them.

*Needs:* exact raw reconstruction, whole-row phase, raw O_N witnesses,
field embeddings and automorphism injectivity. Source: II.1(3–4,6–9),
II.4(1,12–13). These are proposed arithmetic adapters, not completed native
proofs, positivity of every d_j, or categorical-realization criteria.

### 1.2 Admissibility and numerical fusion

Define the proposed predicate NRWAdmissible by **all ten items of Proposition II.1**, adopting:

- Symmetric S; diagonal unitary T of exact order N with θ₀=1.
- S₀₀=1, real nonzero dimensions, positive D, SS†=D²I, S²=D²C,
  C²=I and Tr(C)>0.
- Cyclotomic-integral entries in ℚ(ζ_N); all Sᵢⱼ/dⱼ algebraic integers;
  some column has all ratios real and ≥1.
- p⁺/p⁻ a root of unity, p⁺=D exp(2πic/8) for c∈ℚ,
  and (ST)³=p⁺S².
- Cyclotomic integrality of D, D⁵/N and D/dᵢ.
- Prime divisors of N equal those of norm(D²) and norm(D); those of
  norm(D/dᵢ) are a subset. Here norm is the product of the distinct
  Galois conjugates, as in II.1 footnote4.
- Nonnegative integer Verlinde coefficients with Nᵢⱼ⁰=Cᵢⱼ.
- For m>0, νₘ(i)=D⁻²ΣⱼₖNⱼₖⁱ dⱼθⱼᵐ conj(dₖθₖᵐ) a cyclotomic integer
  with conductor dividing m and N; ν₁(i)=δᵢ₀; ν₂(i)=0 for i≠i*
  and ±1 otherwise.
- The inverse-twist balancing identity above.

These bullets group source matrix clauses; the definition is the conjunction
of **items 1–10**, stronger than native `CoreConditions`. The physical
central-charge equations (9)–(12) following the proposition are excluded:
(9), (10) and (12) are conjectures or observations; (11) is a cited result
not used here. Classification also uses
the lift/Galois predicate of §2.1:
the proposed predicate FullAdmissible is NRWAdmissible ∧ LiftConditions.
This is a numerical predicate; it does not imply categorical realization.

Prove spectral diagonalization gives associativity and the unit rule under
exactly S₀₀=1, symmetric S, dₗ≠0 and SS†=D²I. Both associativity sides
reduce to D⁻²ΣₗSₗᵢSₗⱼSₗₖconj(Sₗₘ)/dₗ²; integer witnesses give the
unital fusion rule. Twists and a twist-order parameter are unnecessary.
Prove raw relabeling is an equivalence relation.

*Needs:* 1.1, Mathlib matrices/sums. Source: Proposition II.1 items 1–10.
Native: `NumericalInput`, `dimensions`, `dimensionSquared`, `gaussPlus`,
`chargeMatrix`, `verlinde`, `CoreConditions`, `SourceBalancing`,
`SpectralConditions`, `verlinde_associative`, `RawEquivalent`,
`rawEquivalent_equivalence`. Full admissibility needs number-field norms,
indicator/conductor and lift/Galois carriers beyond the native core.

### 1.3 Categorical convention comparison

For categorical data with the same real dimensions, integer fusion coefficients
and unitary twists θ, **assume the categorical balancing identity**
S_cat,ij=θ_i⁻¹θ_j⁻¹Σ_k N_ij^k θ_k d_k
(EGNO Proposition 8.13.8, for a pre-modular category). Under this explicit
hypothesis and §1.2's inverse-twist balancing, prove S_raw=conj(S_cat), where S_cat is the trace-of-double-
braiding matrix. Its convention uses T_cat=diag(θ⁻¹); T_raw=diag(θ).
Conjugating its τ⁻ relation gives (S_raw T_raw)³=p⁺S_raw².
This is conditional on those categorical inputs and does not imply realization.

*Needs:* 1.2; BraidedFusionAndModularData §1.1 for trace S and
§§2.2,3.1–3.2 for Verlinde, Gauss sums and the projective relation;
PivotalSpherical Layer 10 for the ribbon twist. Categorical balancing is
an explicit hypothesis, not a theorem attributed to those supplier sections.
Sources: II.1 item 10; EGNO Proposition 8.13.8.

**Check.** For ℤ/3, ω=exp(2πi/3), Sᵢⱼ=ω^(ij), θ=(1,ω,ω),
i*=−i. Then S₁₁=ω, p⁺=1+2ω=i√3, Verlinde is the group law, and
(ST)³=p⁺S². Keeping S and inverting θ fails this relation; categorical
S₁₁=ω². The semion has real S and does not distinguish the two S conventions.

## Layer 2: classification reductions

### 2.1 Linear lifts, Galois symmetry and levels

For a datum satisfying CoreConditions, positive D with D²=dimensionSquared
and c∈ℚ with
p⁺=D exp(2πic/8), define, for α=0,…,11,
ρ_α(s)=ζ₄^(−α)S/D,
ρ_α(t)=ζ₁₂^α exp(−2πic/24)T.
Prove ρ_α(s)²=(−1)^α C, ρ_α(s)⁴=I and
(ρ_α(s)ρ_α(t))³=ρ_α(s)²; hence the supplied SL₂(ℤ) presentation
constructs a linear representation. Native: `lift_relations`.
For T of finite order `N=ord(T)>0`, prove unitarity, symmetry and
`N|ord(ρ_α(t))`, using T₀₀=1 for the last divisibility. CoreConditions
alone allows an arbitrary twist exponent and does not give this divisibility.
In Ng–Rowell–Wen v2, equations (16), (17) and (39) agree on the phase
ζ₄^(−α): (16) and (17) carry the conjugate fourth-root phase, and
p⁺=D exp(2πic/8) reduces the normalization in (17) to 1/D.

Define the proposed predicate LiftConditions by existence of these twelve
lifts satisfying **all items 1–13 of Proposition II.4**. Beyond the derived
representation relations above, finite level, congruence-kernel containment,
N|n|12N, cyclotomic entry/column restrictions, signed-permutation Galois
identities and their specified level-dependent exponents are hypotheses.
They are not claimed consequences of NRWAdmissible. The Cauchy prime
restriction is likewise already an assumed clause of NRWAdmissible.

Keep the raw twist order N separate from each lifted order n_α. In II.4(2)
the cyclotomic field/conductor restriction uses n_α; II.4(12)'s unit ratios
lie in O_N and its arbitrary-entry ratios in Q_N, and II.4(13)'s indicator
conductor divides both its positive index m and raw N. Field membership is
not algebraic integrality of normalized s entries. The unit index is shared
by all ratios and fusion outputs, has nonzero entries throughout its row,
and that entire row is either all real or all imaginary, not independently
chosen entry by entry. The II.4(3) decomposition quantifier must address the
source's implicit nonzero-summand convention; II.4(9)'s conditional integral
antecedent needs its source dictionary. The full predicate retains all these
clauses; the representation identities alone do not imply them.

Prove the following parameterized symmetric-sum lemma. For any finite level
n>0, any finite-dimensional unitary representation ρ of SL₂(ℤ/n), and every
finite family of irreducible unitary models supplied in symmetric form (s symmetric,
t diagonal), assume each irreducible constituent of ρ is equivalent to a
member of that family. Construct a unitary U with ρ=U ρ_isum U† on both
generators, where ρ_isum is an orthogonal direct sum of those models.
Use complete reducibility, preservation of symmetric bases under direct sums
(Ng–Wang–Wilson Remark2.2(ii)), and polar decomposition of the intertwiner.
Neither rank≤12 nor FullAdmissible is needed for this lemma; its intended
use is the lifts in §3.2. No symmetric basis is inferred merely from
complete reducibility, and no classification of all irreducibles is used.

Keep the construction of particular models as a separate target. For a
prime p, λ>0 and the admissible parameters of Ng–Wang–Wilson §§4.1–4.4,
construct their standard, special (p=2 only) and unary (odd p only)
prime-power Weil subspace models
and orthonormal t-eigenbases fixed by the specified antilinear involution,
using Lemma2.9, Proposition3.2 and Propositions4.9–4.11. As part of this
construction, prove that every selected span is preserved by s and t and is
a unitary subrepresentation; prove the irreducibility required by the §3.2
constituent identifications for the selected models. These are owned targets,
not supplied consequences of the basis-symmetrization lemmas. Ng–Wang–Wilson cites
Nobs–Wolfart Hauptsatz 1 (its Theorem 4.7) for the standard models, §6 for
the special models and Satz 8 for unary λ≥2. Those results are not inputs
here: the corresponding statements are the owned targets above. Prove preservation
under the CRT tensor products and direct sums used here. The §3.2 candidate
data must supply finite tuples of prime, exponent, model type and parameters,
then verify the identifications of its irreducible constituents with these
models or their specified tensor products. The table-to-tuple translation
and these application-specific identifications remain targets; no already
enumerated family is claimed. This model construction is separate from the
lemma whose input models are already symmetric, and consumes no §3.2
list-completeness theorem.

For an actual selected Φ-fixed t-eigenbasis, normalize within equal t phases
using a real positive-definite Gram matrix, or the existing complex
Gram–Schmidt process. Φ antiisometry makes the relevant inner products real;
unitarity makes different t phases orthogonal. Real projection coefficients
and real inverse-norm scaling therefore preserve Φ-fixedness and each
original t phase, including repeated phases. Prove independence and exact
spanning before using this route. In Lemma2.9 use the actual source operator
Φ(x)=overline(Ux), with U unitary commuting with the ambient symmetric
representation. The normalized basis map to the actual subspace is an
isometry; the raw change-of-basis matrix need not be Euclidean-unitary.
Mathlib's `InnerProductSpace.gramSchmidtNormed_orthonormal`,
`span_gramSchmidtNormed_range` and `span_gramSchmidt` supply the general
normalization and span statements; the Φ/t preservation and actual-model
adapters remain targets. This does not replace subspace preservation,
irreducibility or complete-family identification.

For the unary λ≥2 route, define the actual old embedding by
`Eδ_x=p^(−1/2)Σ_(a mod p)δ_(px+a p^(λ−1))` from level p^(λ−2).
Prove representative independence, disjoint fibres, E†E=I and compatibility
with negation and coordinate conjugation. The λ=2 old carrier is the trivial
one-dimensional level1 plus space; its minus space is0, not a level-p model.
Define the new sign carrier as `V_λ^ε∩(image E)^⊥`.

Use NWW equation(3.2)'s actual source generator representatives, with
`Γ_λ=Σ_(x mod p^λ)e(r x²/p^λ)` and s Fourier coefficient Γ_λ/p^λ.
Exact finite-character orthogonality gives Γ_λ=pΓ_(λ−2), including Γ_0=1,
and |Γ_λ|²=p^λ. Prove s_λ E=E s_(λ−2) and t_λ E=E t_(λ−2)
for these representatives; source unitarity then preserves the actual new
orthogonal carrier. Independently selected linear lifts still require their
exact scalar/twist comparison. A T intertwiner alone is insufficient.

For the displayed unary index sets in NWW §4.4, prove the full Gram matrix
in this actual new carrier. The primitive f family has norm1; each interior
h and displayed boundary h/√2 has norm²4. Construct the normalized family
by retaining f and dividing every interior and boundary vector by2.
Finite-character sums prove orthogonality, zero old-fibre averages and
Φ/t compatibility. With N=p^λ and n=p^(λ−2), the counts are
`(N−N/p)/2`, `(n−1)(p−1)/2` and `(p−1)/2`; their sum `(N−n)/2`
is the dimension of each new sign carrier. Prove that the resulting
orthonormal family is an actual basis; the interior is empty when n=1.
This supplies a concrete basis construction target, while the selected-model
identification, Satz4/Satz8 irreducibility/uniqueness and linear-lift
comparison remain independent owned obligations. Native finite-coordinate
and basis-transport proofs are still required.

Ng–Wang–Wilson Theorem2.10 proves the stronger symmetrizability of every
finite-dimensional congruence representation. That general result is source
context, not the target proved by the restricted route here. Its proof uses
the classification of every prime-power irreducible in Nobs–Wolfart,
Hauptsatz2, via Proposition2.11/§4.5, as well as the general product-group
irreducible tensor-factorization theorem. Those general classification inputs
are outside this restricted target and are not silently assumed available.
The source uses `s_source=s⁻¹`; inverting a symmetric matrix preserves symmetry
and leaves the diagonal t-matrix unchanged. Obtain the unitary intertwiner
from equivalence of unitary representations by polar decomposition. Every
reconstructed solution must still satisfy FullAdmissible. The forward
implication from an MTC to all lift/Galois clauses requires additional
categorical theorems and is not supplied by the projective relation alone.

*Needs:* 1.1–1.2; BraidedFusionAndModularData §3.2 for the SL₂(ℤ)
presentation. This section owns the level, reduction to SL₂(ℤ/n), cyclotomic
Galois actions and diagonal Galois matrices D_ρ(σ), under LiftConditions.
The parameterized symmetric-sum lemma needs a finite family of unitary models already in
symmetric form and the constituent-membership hypothesis.

The separate
prime-power model/basis and CRT constructions are owned here; §3.2 supplies
and verifies the finite application tuples before using the lemma.
Source: Proposition II.4 items 1–13, equations (16)–(17)/(39),
Definition II.5 and equation (41); §III describes the search strategy.
The symmetric-basis and conjugation comparisons are owned proof targets.
Additional source: Ng–Wang–Wilson, arXiv2203.15701v1, Definition2.1
and Remark2.2(ii) (p.2), Theorem2.10 and Proposition2.11 (p.5),
Lemma2.9, Proposition3.2
and Propositions4.9–4.11 (pp.4,6,10–12). These locators refer to v1.

### 2.2 Integral dimension types

For an integral half-Frobenius fusion ring with positive dimensions dᵢ,
d₀=1, D²=Σdᵢ² and dᵢ²|D², write D²=q s², q squarefree, s>0.
Then dᵢ|s, sᵢ=s/dᵢ∈ℕ₊, sᵢ|s and q=Σᵢ1/sᵢ².
Sort s₁≥⋯≥s_r, so s₁=s. Removing the k denominators equal to 1
gives q−k=Σ_remaining1/sᵢ²≤(r−k)/4. Conversely adjoining k unit
terms recovers the original identity. The bound q≤r/4 requires excluding
unit denominators.

For a nonpointed integral fusion ring, with dᵢ>1, let
Zᵢ={j≠0 | N_(i,i*)^j≠0} and gᵢ=gcd{dⱼ | j∈Zᵢ}.
Prove dᵢ²≡1 mod gᵢ and gcd(dᵢ,gᵢ)=1 (Lemma5.3).
For a nontrivial perfect integral fusion ring (the unit is its only
one-dimensional basis element), for i≠0 let Z′ᵢ={j≠0 | dⱼ<dᵢ²}.
Prove gcd{dⱼ | j∈Z′ᵢ}=1, hence gcd(d₁,…,d_(r−1))=1
(Proposition5.4). These are ring-level type restrictions.

Proposition5.2 excludes nontrivial perfect integral **fusion categories**
over ℂ of global FP dimension p^a q^b. It is not a general fusion-ring
exclusion: the source gives a perfect ring of dimension143 as a counterexample,
and leaves the 1-Frobenius extension open. Do not use it to exclude numerical
rings without proving its required categorical or restricted-class hypothesis.
The source's 10628 ring count through rank12 is a source count, not a
classification theorem target inferred from these criteria alone.

The numerical positive-integral branch verifies members of the source lists.
Its exhaustive direction is restricted as in §3.2 to data of an MTC and
the explicit categorical conditions used there. The numerical FullAdmissible
predicate by itself does not license categorical exclusions.
The classification scope here is ranks1–12. The rank13 results of the
second paper provide provenance for its reductions and are not an added
classification target of this roadmap.

*Needs:* 1.2, positive integral dimensions, fusion rules, divisibility and
rational inequalities. Source: Alekseyev–Bruns–Palcoux–Petrov v10,
§4 Proposition 4.1, §5 Lemma 5.3 and Propositions 5.2, 5.4;
§§1,7 for the count. Sections 6.1–6.3 describe the Normaliz solver.

## Layer 3: concrete classification statements

### 3.1 Ranks one and two

Rank one is a boundary sanity check: every normalized raw datum satisfying
CoreConditions is S=T=C=(1), and conversely it satisfies the core for every N.

Rank two: the numerical core for some N>0, nonnegative integer Verlinde
witnesses and SourceBalancing suffice for exact membership in the following
eight-element set. Prove this iff statement without lift/Galois or categorical
assumptions. Separately verify each member is FullAdmissible. All have
S=[[1,d],[d,−1]], θ=(1,exp(2πih)), C=I:

| d | h |
|---|---|
| 1 | 1/4, 3/4 |
| (1+√5)/2 | 2/5, 3/5 |
| (1−√5)/2 | 1/5, 4/5 |
| −1 | 1/4, 3/4 |

Each h is a separate member. Positive dimensions keep only the first two
rows. Raw equivalence does not identify members by changing dimension signs.

Native: `rankOneDatum`, `rank_one_classification`, `rankTwoDatum`,
`rankTwoMembers`, `rank_two_classification`.

*Needs:* 1.2 for the core eight-member classification, §2.1 only for
full-admissibility verification. Source: Appendix G §1, pp. 208–209,
(1,1)–(3,2).

### 3.2 Ranks three through twelve

For r=3,…,11 let L_r contain all members (iGO,iMD) of Appendix G's
section labelled Rank r, including nonunitary/Galois members. Use exact
algebraic S and dimensions, rational spins exponentiated by exp(2πi·),
and duality from S²/D²; floating `df` values are not definitions.
Prove each member FullAdmissible and distinct members raw-inequivalent.
The **exhaustive direction** is a separate conditional target: a rank-r
FullAdmissible datum that is the raw data of an MTC, with the categorical
inputs below, is raw-equivalent to a member. Do not infer this from numerical
II.1/II.4 alone.
Use Appendix G's numerical list, not Appendix F's positive/unitary list
or Table I's topological-order summary.

At rank12 define ExceptionalFree by **none of the twelve lifted levels**
being 5,7 or14. Filter Appendix G's Rank12 list by the same predicate.
Membership and inequivalence are numerical; the exhaustive direction has
FullAdmissible, ExceptionalFree, MTC realization and the same categorical
inputs as the lower ranks. This deliberately restricted statement
does not substitute raw N for a lifted level. Unrestricted rank12
classification additionally needs exclusion of unlisted admissible solutions
in those level branches; the source's bounded search is insufficient.

For the integral exhaustive branch, **assume the categorical inputs used
by §VI**, in addition to the MTC itself: equal-dimension universal-grading
components with C₀=C_ad=C_C(C_pt); centralizer dimension equality of
Lemma VI.1; the modularization and fermion/boson consequences of
Proposition VI.2; Lemma VI.3 (a symmetric pointed category of dimension
2^k, k≥2, contains a nontrivial order-two boson), Lemma VI.4
(the singleton-dimension centralization criterion); and solvability/nontrivial
invertibles for dimensions p^a q^b. Twists must also satisfy the
Anderson–Moore–Vafa congruences (152)–(153). These are additional necessary
inputs on the realized class, not consequences claimed of FullAdmissible.
The rank-seven dimension-16 case [1,1,1,1],[2],[2],[2] is excluded by a
categorical central-boson contradiction (§VI.B.1), not by a numerical
admissibility computation. Prove all §VI.B/Table VII unrealizable-case exclusions from the listed
general categorical inputs; none of those individual exclusions is assumed.
For rank eight, the dimension-36 pattern [1,2,2,3],[1,2,2,3]
has a trivial component with no nontrivial invertible objects. Use
Proposition VI.2(a) to prove that component modular, of dimension 18,
then use the assumed p^a q^b solvability/nontrivial-invertible theorem
to contradict its sole invertible object. The source invokes [91] for
the final small-rank exclusion; this roadmap owns the stated alternative
argument. For every remaining VI.B case spell out the condensation,
centralizer-dimension or central-boson contradiction rather than treating
a short source pointer as a completed proof.
The conditional exhaustive theorem still assumes the explicitly listed
general categorical inputs; it does not assume the case exclusions it is
meant to establish. The computer search alone is not their proof.

*Needs:* 1.2,2.1, exact Appendix G families and completeness/inequivalence
reductions; 2.2 for integral subcases; an MTC realization and the explicit
categorical inputs above for exhaustiveness. BraidedFusionAndModularData
§§1.1,2.2,3.1–3.2 supplies only the named trace/Verlinde/Gauss/projective
interfaces, not all the additional categorical exclusions.
Sources: v2 abstract and §I.C; §§III,VI.A–VI.C, equations (152)–(153),
Lemmas VI.1, VI.3–VI.4, Proposition VI.2, §VI.B/Table VII;
Appendix G §§2–11 (Rank 3–Rank 12).

### 3.3 Effective order bounds and conditional full numerical coverage

Fix 1≤r≤12. FullAdmissible means exactly the numerical conditions of
§§1.2, 2.1, with all twelve lifts and the original source quantifiers.
RawEquivalent is simultaneous permutation fixing the distinguished unit.
Neither categorical realization, positive dimensions, ExceptionalFree,
Galois equivalence nor a change of lift is added to this predicate.

#### 3.3.1 An explicit uniform order bound

For every 1≤r≤12 set
`C=2^6·3^3·5^2·7·11·13·17·19·23=321253732800`.
For each rank-r lift with exact diagonal translation order n>0, consume
its factorization through SL₂(ℤ/n) in II.4(1). The target is `n|C`.
It requires no categorical realization, positive dimensions or classification
of irreducible representations.

For each unit u modulo n, diag(u,u⁻¹) conjugates the standard translation
to its u² power. Hence t and t^(u²) have the same eigenvalue multiset.
For p^e exactly dividing n, exact matrix order n supplies an eigenvalue
whose p-primary order is p^e: n is the lcm of the entry orders; no one
entry need have primitive order n. CRT lifts any unit modulo p^e to a unit
modulo n that is 1 at every other prime-power factor. Its distinct square
units give distinct p-primary parts of that eigenvalue, all appearing in
the spectrum. Thus the square-unit subgroup at p^e has size at most r≤12.
Equivalently, the same spectral permutation follows from the literal
signed-permutation Galois identity (29), with its exact cyclotomic action.

For odd p that subgroup has size p^(e−1)(p−1)/2; for 2^e its size is
1 at e=1,2,3 and 2^(e−3) for e≥3. The full prime-power possibilities are:

| Prime p | Maximum e in p^e dividing n |
| --- | --- |
| 2 | 6 |
| 3 | 3 |
| 5 | 2 |
| 7,11,13,17,19,23 | 1 |

No other odd prime can occur because p−1≤24. These bounds imply n|C,
including n=1,2,4. Define the explicit finite set
```text
K_ord = {2^a 3^b 5^c ∏_{p∈{7,11,13,17,19,23}} p^(ε_p)
     | 0≤a≤6, 0≤b≤3, 0≤c≤2, ε_p∈{0,1}}.
```
Unique prime factorization gives exactly 5376 elements, all positive.
Every FullAdmissible input has raw order N∈K_ord and every n_α∈K_ord, since
N|n_α. The finite twelve-level family consists of tuples in K_ord^12 satisfying
N|n_α|12N for each α. Levels 5,7,14 are retained. This is an effective
uniform bound, not an assertion that every divisor occurs or that the
Appendix G search uses this cutoff.

*Needs:* §2.1's actual congruence factorization and exact-order adapters;
finite-order diagonalization, CRT unit lifting, the diagonal conjugation
identity, primitive local eigenvalue existence and the square-unit
cardinalities. Source: II.4(1), equations (14)–(15),(24)–(29). The
prime-power bound is the elementary derived theorem above. The argument
also applies with r in place of 12 in the square-unit inequality.

**Refinement by an additive orbit budget.** For an actual rank-r linear
representation of SL₂(ℤ/n) with exact translation order n, partition its
distinct eigenvalues into square-unit orbits. For each p^e exactly dividing n
whose local square-unit cardinality c_p(e)>1, assign one orbit containing an
eigenvalue with primitive p^e-primary part. Eigenvalue order is constant on
an orbit, so a representative is simultaneously primitive at all its assigned
primes. Independent CRT choices give at least the product of their c_p(e)
elements in that orbit. For factors at least 2, product≥sum. Summing over
the orbit partition therefore proves
`Σ_{p^e || n, c_p(e)>1} c_p(e)≤r`.
Cardinality-one factors must not be charged; no globally primitive eigenvalue
is assumed. Multiplicities leave the number of distinct eigenvalues at most r.

For d|C let cost(d) be this sum and define
`K_r^budget={d>0 : d|C and cost(d)≤r}`. This is a necessary level superset.
Divisibility makes cost nonincreasing, so the actual N|n_α adapter puts raw N
in the same rank-r set. Every lift must satisfy the condition separately.
The proposed finite-arithmetic targets are:

| r | cardinality of K_r^budget | largest member |
| --- | ---: | ---: |
| 1 | 8 | 24 |
| 2 | 18 | 120 |
| 3 | 30 | 168 |
| 4 | 34 | 240 |
| 5 | 57 | 840 |
| 6 | 71 | 840 |
| 7 | 87 | 1680 |
| 8 | 124 | 2520 |
| 9 | 155 | 3360 |
| 10 | 196 | 9240 |
| 11 | 263 | 10920 |
| 12 | 298 | 18480 |

The rank-twelve maximum is 2^4·3·5·7·11 with cost 12. No member of
these necessary level sets is asserted to occur. In rank one the budget
retains 8 and 24, while the scalar S/T presentation forces exact order to
divide 12. The table does not assert irreducible-model completeness or
identify a complete modular-data list. Levels 5,7,14 remain.

*Needs:* the preceding exact-order/congruence and prime-cardinality suppliers,
orbit partition, assigned primitive parts, CRT injection and the integer
product/sum lemma. Each table entry is a finite arithmetic target. The complete
model identifications of §3.3.2 are independent of the level bound.

#### 3.3.2 Complete model and compatible-basis hypotheses

For each n∈K_ord specify a finite family of exact unitary irreducible models
of SL₂(ℤ/n), in symmetric s/diagonal t bases, together with the theorem
that every constituent of each considered rank-r lift is equivalent to a
member. Multiplicity tuples have dimension-weighted sum r and are finite.
The conditional symmetric-sum lemma of §2.1 then supplies an actual unitary
intertwiner for each such lift. The finite model family and its complete
identification theorem are inputs here; §2.1's selected Weil models are not
silently asserted to classify every irreducible representation.

A source construction of this separate complete-family premise must include
Nobs–Wolfart Hauptsatz2 (printed493) and the complete §9 tables
(printed521–525), not just the selected models of §2.1. Hauptsatz2 retains18
p=2 exceptions to binary-Weil occurrence, expressed as tensor products of
binary-Weil constituents. The starred table counts by exact level exponent
and degree are (2,3,1), (3,6,1), (4,6,2), (4,12,2), (5,12,4), (6,12,8),
where each tuple is (exponent,degree,count). They sum to18; rank≤12 alone
excludes none. Prove the full parameter dictionary, actual tensor models,
irreducibility, inequivalence and character/conjugacy count comparison used
by the source to establish completeness. A checked set of models alone does
not prove that every constituent is captured. This is a separate construction
obligation, not a new input silently added to the restricted §2.1 target.

The starred models also require the following explicit source dictionary;
counts alone do not specify actual representation objects. Use the source
` s₀=((0,1),(-1,0)) ` and ` t=((1,1),(0,1)) `, with one-dimensional
characters C₂(s₀)=C₂(t)=−1 and C₃(s₀)=i, C₃(t)=−i
(printed521–522). C₃(s₀⁻¹)=−i, so retain the inverse-generator adapter
when comparing to the canonical s. The twists are actual tensor factors,
not replacements of the quadratic parameter r.

| Exact level | Source starred model | Parameter restrictions | Degree / count |
|---|---|---|---|
|4|C₂⊗R₂⁰(1,3)₁|fixed r=1,t=3; indicated selected constituent|3 /1|
|8|C₃⊗R₃⁰(1,3,χ₁)₁|χ₁=1; fixed r=1,t=3|6 /1|
|16|C₂⊗R₄²(r,3,χ)|r∈{1,3}, χ≠1; no constituent subscript on this factor|6 /2|
|16|N₃(χ)₊⊗R₄⁰(1,7,ψ)₊|χ primitive, χ²=1; ψ(α)=−1, ψ(−1)=1|12 /2|
|32|C₃⊗R₅²(r,1,χ)₁|r∈{1,3}; χ=χ₁ or χ_α, with χ_α(α)=1 and χ_α(−1)=−1|12 /4|
|64|C₂⊗R₆⁴(r,t,χ₁)₁|r∈{1,3,5,7}, t∈{1,3}, χ₁=1|12 /8|

These are the literal starred rows of printed522–525. At level64 the
printed shared count16 combines eight starred and eight neighboring
nonstarred models; it is not sixteen exceptions. The level8 t=3/t=7
selected factors are source-equivalent and must not be counted twice.
The superscript on R, exact level exponent, character and selected-constituent
subscript are different parameters. Prove the actual norm-one group and
source element α, the constrained χ/ψ enumeration, the indicated plus or
selected subspaces, and the one-dimensional tensor twists on those same
carriers. In particular, the level16 degree12 count2 does not prove uniqueness
of ψ or enumerate the primitive involutive χ by itself.

For the constrained characters, use the source norm-one groups of
§2 (printed494–496). The N₃ group is C₆×C₂: choose ζ of order6 and
α_N of order2. Primitive involutive χ has χ(α_N)=−1 and χ(ζ)=±1,
so there are two character choices. For R₄⁰(1,7), the group is
⟨−1⟩×⟨α_R⟩ with both generators of order2; the displayed ψ values
therefore determine one character. For R₄²(r,3), the group is ⟨−1⟩
of order2, so χ≠1 is unique. For R₅²(r,1), the group is
⟨−1⟩×⟨α₅⟩ with both generators of order2, and nonprimitive means
χ(α₅)=1; the two choices χ(−1)=±1 yield χ₁ and χ_α.
With the displayed r choices these yield the level16 counts2 and2 and
level32 count4 without inferring character existence from the table count.
Prove the actual norm-one group decompositions and primitive-character
criterion before transporting these character counts to representation
models. The α symbols belong to their respective groups and must not be
identified across factors or with alternate character names without a map.

The native dictionary must prove canonical representative coverage and
inequivalence, retaining the nonprimitive-character changes and exponent
restrictions in source equations(13)–(15), printed513. Generator-spectrum
comparisons in §7 (printed514–515) and the table count comparison have
separate hypotheses; a primitive-character irreducibility theorem does not
by itself certify the nonprimitive selected factors or starred tensor
products. These remain construction targets supporting the complete-family
premise above, not a claim of completed modular-data enumeration.

For an actual irreducible complex representation of exact local level p^λ
and degree≤12, the §9 degree tables give the following necessary level set:
`{2,4,8,16,32,64,3,9,27,5,25,7,11,13,17,19,23}`, with the trivial level1
case separate. For odd p at λ=1 the minimum table degree is (p−1)/2;
for λ>1 every row is at least (p²−1)p^(λ−2)/2. For p=2 and λ>5 every row,
including the exceptional branch, is at least3·2^(λ−4). Thus exponent6
must be retained, while exponent≥7 is excluded. Exact level means the least
local exponent, rather than an arbitrary larger ring used for inflation.
These are necessary bounds, not assertions that every candidate occurs or
satisfies full modular-data admissibility.

To transport these bounds to a rank≤12 linear congruence representation,
prove same-carrier complete reducibility, CRT irreducible tensor
factorization, the local-factor dimension bound and the exact kernel
intersection/max-exponent identity. Only after these interfaces does its
level divide the existing C=321253732800 of §3.3.1. Finite image alone is
not a congruence hypothesis; projective data still needs its exact linear
lift. This source route neither proves the raw finite-list classification
nor replaces §3.3.5's fusion bound and effective-enumeration obligations.


**CRT tensor factors and the same-carrier local-level bound.**
Consume the implemented two-factor representation theorems:
`Representation.isIrreducible_externalTensor` in
`TauCeti/RepresentationTheory/Tensor/External.lean`, and
`Representation.exists_isIrreducible_nonempty_equiv_externalTensor` with
`Representation.nonempty_equiv_externalTensor_iff` in
`TauCeti/RepresentationTheory/Irreducible/ExternalTensor.lean`.
Over ℂ, they give simplicity, existence and uniqueness up to equivalence
of the finite-dimensional irreducible factors of an actual product
representation. Existence requires an algebraically closed field and a
finite-dimensional input; simplicity requires an algebraically closed field and the first factor finite-dimensional.
The equivalence criterion itself requires neither finite groups nor algebraic
closedness. Do not reprove these by a norm-one or character-count route.
The conjugacy-class product equivalence is `ConjClasses.prodEquiv` in
`TauCeti/Algebra/Group/Conj/Prod.lean`; the character-pairing product law
is `TauCeti.ClassFunction.characterPairing_externalProduct`.
This roadmap owns iteration over the finite set of prime factors, including
the empty and singleton products, and the explicit intertwiners between
these native representations and the chosen model carriers.

Start the global bound with an actual finite-level factorization of the
chosen linear representation, not just finite image or finite T-order.
For N≠0, `Matrix.SpecialLinearGroup.zmodEquivPi` and
`Matrix.SpecialLinearGroup.zmodEquivPi_apply` in
`TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/ZMod/Basic.lean` supply
the specified prime-power CRT and identify every component with reduction.
Use them at matrix index `Fin 2`; the prime-power group equivalence and
its projection formula are existing proofs, not targets to rebuild.
Transport the actual representation through this equivalence, use finite
Maschke decomposition and iterate the two-factor tensor theorems. Prove
the resulting same-carrier decomposition and dimension comparison with
the chosen models. Each nonzero local tensor factor has dimension at
most that of its constituent, hence at most the original rank. Only then
apply the complete-family local degree bounds; retain the independent
model-completeness and source degree hypotheses.

For a local group element g, all other coordinates are identity. Nonzero
remaining tensor-carrier vectors and a functional taking value1 prove
W(g)⊗id=id iff W(g)=id. Thus the restricted representation kernel equals
the local-factor representation kernel. Direct-sum kernel intersection
and the actual reduction/descent theorem
then give the local exact exponent as the maximum of the constituent
exponents. Do not replace this with a claim that arbitrary tensor scalars
cannot cancel. Treat zero carriers, empty decompositions and exponent0
separately; the latter is trivial level1, outside the positive-exponent
tables. The constructed local descents and actual CRT transport give a
factorization at N′=∏p p^(ν_p), with N′ dividing C=321253732800.
An arbitrary original inflated level N need not divide C. These same-carrier/model comparisons, finite-product iteration,
dimension, kernel, maximum and descent proofs remain native targets;
compatible symmetric bases, projective-to-linear lifts and the full raw
numerical classification remain separate.

*Needs:* the named native external-tensor, conjugacy-class product and
character-pairing suppliers; `Matrix.SpecialLinearGroup.zmodEquivPi` and
`Matrix.SpecialLinearGroup.zmodEquivPi_apply`; finite Maschke decomposition
and the complete local-model degree bounds.

For the binary factors, construct the source quadratic-module dictionary
of PartI Sätze3–4 (printed474–475), independently of representation
classification. Its inputs are a finite A_λ=ℤ/p^λ module, Q:M→ℚ/ℤ
with Q(−x)=Q(x), nondegenerate bilinear polarization, exact denominator
p^λ, and dim_(𝔽_p)(M/pM)=2. Binary means two minimal generators;
it does not require M=A_λ². After dividing by p^λ, the source forms are:

|Prime|Carrier|Q polynomial and parameters|
|---|---|---|
|odd p|A_λ²|xy, or x²−u y², with u a nonsquare unit, λ≥1|
|odd p|A_λ⊕A_(λ−σ)|r(x²+p^σ t y²), λ≥2, 1≤σ≤λ−1; r,t unit square-class representatives|
|p=2|A_λ²|xy, or x²+xy+y², λ≥1|
|p=2|A_(λ−1)⊕A_(λ−σ−1)|r(x²+2^σ t y²), λ≥2, 0≤σ≤λ−2; r,t odd|

At fixed p=2, λ and σ, the exact parameter quotient requires
`t₂≡t₁ mod min(8,2^(λ−σ))` and the following r condition:
for σ=0, r₂≡r₁ or r₁t₁ mod4; for σ=1, r₂≡r₁ or
r₁+2r₁t₁ mod8; for σ=2, r₂≡r₁ mod4; for σ≥3, r₂≡r₁ mod8.
Prove normal-form existence and this quadratic-isometry iff with actual
mixed-carrier maps. Equations(15)–(18), printed477–478, use
β∈2^σ A_(λ−1), γ∈A_(λ−σ−1) and the source determinant-unit
conditions, rather than unrestricted free-module GL₂. The Q denominator
exponent and the exact level of a selected representation are separate.

Preserve the actual Weil generator constants of PartI Satz2
(printed467–468). Put `S_Q(a)=|M|^(−1/2)Σ_x e(−aQ(x))` and
`Λ_Q(a)=S_Q(a)/S_Q(1)` for units a. On actual finite complex L²
functions, the upper-unipotent action is e(bQ(x))f(x), the diagonal-unit
action is Λ_Q(a)f(ax), and source s₀ acts by
`S_Q(−1)|M|^(−1/2)Σ_y e(B(x,y))f(y)`.
Prove the phase/nonzero identities and Λ_Q multiplicativity giving the
linear representation; the source binary normal forms satisfy condition(5),
while the cyclic p=2 case of Lemma2 (printed473) does not.
For an actual Q-preserving isomorphism φ, construct the unitary map
δ_x↦δ_(φx) and prove all source-generator intertwinings, including
Gauss constants. Transport full Aut(M,Q) by conjugation, but separately
prove that the designated norm-one/commuting subgroup is carried to the
chosen target subgroup and that characters match. Full Aut transport alone
is insufficient. The primitive-character representation converse of PartII
Hauptsatz1/Satz6 retains its own exceptional-parameter hypotheses; it does
not identify every nonprimitive, involutive or starred model.

PartI §3/Lemma3 (printed480–481) supplies a second selected-space
construction. For an isotropic A_λ-submodule H, prove
`M₁=H^⊥/H`, Q₁([x])=Q(x), nondegeneracy and
`|M|=|H|²|M₁|`. Equation(20) gives S_Q(a)=S_Q₁(a) for every unit a,
using exact coset character cancellation; hence the Λ constants match.
Construct `E_Hδ_[x]=|H|^(−1/2)Σ_h δ_(x+h)`, x∈H^⊥,
and prove representative independence, isometry and all source-generator
intertwining. Its image is the functions supported on H^⊥ and constant
on H cosets. The source unnormalized pullback is an algebraic isomorphism;
the normalized E_H is the unitary embedding. An arbitrary H does not give
a λ−2 old model or a specified irreducible orthogonal complement.

The other §3 construction uses an actual finite abelian Q-preserving U
and all complex characters: `V_χ={f:f(ux)=χ(u)f(x)}`.
Prove each invariant character space and the complete direct sum, allowing
zero or reducible summands. The exact projector
`P_χf(x)=|U|⁻¹Σ_u χ(u)⁻¹f(ux)` requires complete character
parameterization and orthogonality, not just a tested list. Quadratic
orthogonal direct sums give tensor products of Weil representations
(printed479–480), a different construction from this invariant direct sum.
Actual norm-one groups, quotient/cardinality maps, specific H and selected
spaces, linear-lift conventions, irreducibility and complete-family
identifications remain native targets. These interfaces support §2.1's
selected models where applicable and the separate complete-family premise;
they do not replace the raw numerical classification obligations.

**Existing count-to-coverage supplier and explicit-model consumer.**
For a finite group G and an actual finite family of pairwise inequivalent
irreducible complex representations (V_i), the hypothesis
`|I|=#ConjClasses(G)` invokes the implemented
`TauCeti.ClassFunction.exists_nonempty_equiv`: every actual irreducible
representation is equivalent to a family member. In
`TauCeti/RepresentationTheory/CharacterTable/Completeness.lean`,
`TauCeti.ClassFunction.basisOfIrreducibleCharacters` already supplies the
character basis; quotient descent, class-function dimension and its pairing
argument are not new targets here. These statements require a finite group,
an algebraically closed field and invertible group cardinality, all satisfied
over ℂ. At the FDRep isomorphism-class level, the alternative
`TauCeti.SimpleFDRepClasses.bijective_of_injective_of_card_conjClasses_le`
in `TauCeti/RepresentationTheory/CharacterTable/SimpleModuleCount.lean`
consumes an injection and `#ConjClasses(G)≤|I|` under semisimplicity of
the group algebra; it does not require algebraic closedness.

This roadmap owns the actual explicit-model family, its finite parameter
quotient, independently proved irreducibility and pairwise inequivalence,
the cumulative count, and the Representation/FDRep carrier comparison
needed to apply the existing supplier. Character theory does not establish
those model hypotheses automatically and does not prove raw modular-data
admissibility.

*Needs:* §2.1 and the selected-model/exact-level constructions of §3.3.2;
the named CharacterTable completeness and simple-class suppliers, with
their stated hypotheses; the native Representation/FDRep comparison.

The independent count source is A. Nobs, *Die irreduziblen Darstellungen
der Gruppen SL₂(ℤₚ), insbesondere SL₂(ℤ₂). I*, Comment. Math. Helv.51
(1976),465–489, §4/Satz5 (printed488). For SL₂(ℤ/p^λ), its cumulative
conjugacy-class count is `p^λ+4(p^λ−1)/(p−1)` for odd p and λ≥1;
for p=2 it is3 at λ=1,10 at λ=2, and `23·2^(λ−2)−16` at λ≥3.
The source proves this from Lemmas6/9: determinant-one conjugacy normal
forms, the norm-form equivalence criterion and norm-image coset counts
in Tables1–3. Prove these finite-ring enumeration and count adapters;
the displayed source formulas alone are not Lean suppliers.

For G_λ, count the entire family of exact-level models at exponents
μ≤λ inflated along actual surjective reduction maps, including the
trivial exponent0 model. Consume
`MonoidHom.isIrreducible_comp_surjective_iff` for preservation/reflection
of irreducibility and
`Representation.IntertwiningMap.resLinearEquivOfSurjective` for the
same-carrier intertwining equivalence under inflation, together with
`Representation.nonempty_equiv_comp_iff_of_surjective` for
`ρ∘r ≃ σ∘r` if and only if `ρ ≃ σ`. Prove the
remaining exact-level consumer: models of different exact levels cannot
be equivalent. Then compare the cumulative distinct family count with
Satz5. To interpret class-count differences as numbers of all irreducibles,
consume the existing irreducible-character basis and complete-family
suppliers named below, together with the explicit-model comparison.
The generic finite-group count theorem is not a new proof target; the
finite-ring class counts and model-family counts remain owned here. Under these group/representation adapters, consecutive differences
give exact-level counts p+3 at exponent1 and `p^λ+3p^(λ−1)` at λ≥2
for odd p; for p=2 they give2,7,20 at exponents1,2,3 and
`23·2^(λ−3)` at λ≥4. In particular3/10 are cumulative small-level
counts; 46/92/184 at exponents4/5/6 count all exact-level irreducibles,
not just the starred exceptions. Maschke's actual invariant-complement
and semisimple-representation interfaces then support decomposition of
a considered finite-dimensional lift, retaining the nonzero
cardinality-cast hypothesis.

Keep this dependency graph acyclic. PartII printed515 derives some
identities(12),(13),(16), and the small-level(13)–(15), after a
completeness argument. Do not use those coverage-dependent derivations
to obtain the canonical parameter count required for the same coverage
proof. Supply independent explicit intertwiners before that count, or
use a family/count construction independent of the identities and derive
them after coverage. The source quadratic-module classification,
primitive/nonprimitive conditions, small-level tensor exceptions and
actual symmetric-basis transport remain separate obligations. Character
coverage does not imply full numerical modular-data admissibility or
the specified raw-list equivalence of §3.3.4.

Compatible intertwiners retain all repeated t-eigenspace rotations and every
possible unit-coordinate choice. A branch parameter space may be continuous.
For fixed model matrices s,t and a compatible basis U, set s′=UsU† and
t′=UtU†, with t′ diagonal in the specified basis. Select a unit coordinate u
with s′_uu≠0 and relabel it to 0. Reconstruct the raw matrix as s′/s′_uu
and twists as t′_jj/t′_uu, with the same relabeling. Include the dual
permutation and every source normalization condition. Prove the reconstruction
identity for each actual input; test full admissibility separately for a
reconstructed parameter. No arbitrary unitary basis change is a raw equivalence.

*Needs:* §2.1's conditional symmetric-sum lemma and exact selected-model
identifications when applicable; finite-dimensional unitary equivalence,
exact unit coordinate and raw normalization. A theorem identifying complete
models for every n∈K_ord is a separate premise, not supplied by the restricted
Weil construction or by conductor finiteness.



**Existing irreducible-count suppliers and exact-level partition.**
`TauCeti.ClassFunction.exists_basis_ofCharacter` supplies an actual
irreducible family indexed by `ConjClasses G` whose characters form a
basis. `TauCeti.ClassFunction.basisOfIrreducibleCharacters` supplies the
basis of any pairwise inequivalent family of the same cardinality, and
`TauCeti.ClassFunction.exists_equiv_nonempty_equiv` identifies two such
families by an index equivalence and representation intertwiners. All
three are implemented in
`TauCeti/RepresentationTheory/CharacterTable/Completeness.lean` under
the finite-group, algebraically closed field and invertible-cardinality
hypotheses. Together with the earlier count-to-coverage theorem they
supply the generic `#Irr(G)=#ConjClasses(G)` step over ℂ. Do not rebuild
the regular-module, central-element or character-spanning proofs here.
The remaining consumer identifies the chosen SL₂ models with these
native representations/classes and proves the exact-level partition.

For an actual surjective reduction r:G_λ→G_μ, consume
`Representation.IntertwiningMap.resLinearEquivOfSurjective` and
`resLinearEquivOfSurjective_apply` from
`TauCeti/RepresentationTheory/Intertwining.lean`: these identify
intertwiners of ρ,σ with those of ρ∘r,σ∘r on the same linear maps,
over a commutative semiring. The same file supplies
`Representation.nonempty_equiv_comp_iff_of_surjective`: for surjective r,
`Nonempty (Equiv (ρ.comp r) (σ.comp r)) ↔ Nonempty (Equiv ρ σ)`.
Reuse this preservation/reflection of representation equivalence on the
same underlying linear isomorphisms. Consume
`MonoidHom.resSubrepresentationOrderIso` from
`TauCeti/RepresentationTheory/Subrepresentation.lean`, with its range
hypothesis supplied by surjectivity; it identifies invariant-subspace
lattices and keeps the underlying submodule. Over the field ℂ,
`MonoidHom.isIrreducible_comp_surjective_iff` preserves and reflects
irreducibility. The semisimplicity counterpart is
`MonoidHom.isSemisimpleRepresentation_comp_surjective_iff` in
`TauCeti/RepresentationTheory/Subrepresentation/Semisimple.lean`.

For ker(r)⊆ker(ρ_λ), supply the corresponding trivial-kernel-action
instance and consume `Representation.ofSurjective` from
`TauCeti/RepresentationTheory/Quotient.lean`, with
`ofSurjective_apply` and `ofSurjective_comp`. These give the descended
representation on the same carrier and recover ρ_λ by composition;
uniqueness follows from the application identity and surjectivity.
The remaining target here proves that conjugation by an intertwining
linear equivalence preserves this factorization predicate. The least
factorization exponent, exact-level partition and cross-level
inequivalence below are consumer targets, not supplied by these APIs.

With compatible reductions and separately defined trivial G₀, each
irreducible of G_λ has a unique least factorization exponent μ≤λ.
Prove the disjoint isomorphism-class partition into all exact-μ irreducibles
inflated to G_λ. Consequently the generic count theorem named above
makes k_λ−k_(λ−1) the exact-level count. For a specified finite model
family, prove exact exponents and pairwise inequivalence independently;
only then use all μ≤λ inflated models and their cumulative count to
invoke the earlier count-to-coverage theorem. This latter route can use
the conjugacy count directly without first classifying all irreducibles.
The trivial exponent0, all ordinary and starred small-level models,
selected-carrier maps and the native class-count/model-count proofs remain
explicit. These interfaces do not prove numerical modular-data membership
or the specified raw-list equivalence.

*Needs:* the existing CharacterTable completeness suppliers and
finite Maschke theory; the named surjective SL₂ reduction suppliers below;
actual model carriers and the separately proved finite-ring counts.

**Finite SL₂ generation, reduction and actual linear Weil construction.**
Nobs, Part I, pp.466–470, Sätze1–2, supplies the finite-ring
presentation and the operator criterion for G_λ=SL₂(ℤ/p^λℤ), λ≥1.
Use actual matrices u(b)=[[1,b],[0,1]], h(a)=diag(a,a⁻¹) for a unit,
and w=[[0,1],[-1,0]]=S⁻¹. The six relations are u-additivity,
h-multiplicativity, h(a)u(b)=u(a²b)h(a), h(a)w=wh(a⁻¹),
w²=h(−1), and w u(a) w=u(−a⁻¹)w u(−a)h(−a) for a unit.
Their presentation universal property remains a native target; checking
matrix relations or only the integer S/T relations does not establish it.

A direct generation target uses the local-ring fact that a or c is a unit
for g=[[a,b],[c,d]] with ad−bc=1. If c is a unit, then
 g=u(ac⁻¹)h(−c⁻¹)w u(dc⁻¹);
if a is a unit, then g=l(ca⁻¹)h(a)u(ba⁻¹), where
l(t)=w u(−t)w⁻¹. The identity
u(a)l(−a⁻¹)u(a)=h(a)w reduces these words to u(b) and w.
Prove the local-unit lemma and these actual matrix identities if this
generation route is used for Nobs's presentation or the Weil construction.
It is not needed to reprove reduction surjectivity: for μ≤λ, μ≥1,
`Matrix.SpecialLinearGroup.map_zmod_castHom_surjective` directly supplies
surjectivity of G_λ→G_μ from the divisor `p^μ∣p^λ`.
`Matrix.SpecialLinearGroup.map_intCast_zmod_surjective` in
`TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Basic.lean` supplies
SL₂(ℤ)→G_λ. Both hold for every finite matrix index; neither requires
a local-ring generation proof from this roadmap. The reduction maps and
their compositions use `ZMod.castHom`, `ZMod.castHom_comp`,
`Matrix.SpecialLinearGroup.map` and
`Matrix.SpecialLinearGroup.map_comp_map`. The field-only
`SL2.transvection_induction` is not a prime-power presentation supplier.

For the actual finite quadratic module, require the bounded target
Q(M)⊆p^(−λ)ℤ/ℤ. It makes phases independent of integer lifts of ring
residues, including after isotropic quotient. With the existing source
constants G_Q(a)=Σ_x e(−aQ(x)), S_Q(a)=G_Q(a)/√|M|,
finite-character cancellation gives |G_Q(a)|²=|M| for every unit a:
expand with x=y+z and cancel the nontrivial characters
 y↦e(−aB(y,z)) for z≠0. Thus S_Q(1)≠0 and |Λ_Q(a)|=1.
The actual Fourier matrix F_B(x,y)=e(B(x,y))/√|M| satisfies
F_B†F_B=I by the same cancellation. These identities prove unitarity
of the source u/h/w operators on the finite ℓ² carrier. They do not
replace Λ_Q(a₁a₂)=Λ_Q(a₁)Λ_Q(a₂): Satz2 requires that condition
and all six operator relations to obtain an actual linear G_λ
representation. An arbitrary finite A_λ-module alone does not bound Q;
for example Q(1)=1/4 on ℤ/2ℤ does not define a lift-independent
unit-residue Gauss phase at λ=1.

Construct ρ_λ on the actual finite group before pulling it back along
r_λ:SL₂(ℤ)→G_λ. The principal kernel Γ(p^λ)=ker(r_λ) then lies
in ker(ρ_λ∘r_λ) by composition. The same argument applies to an
actual invariant selected carrier. Descent to G_μ needs the surjective
reduction and containment of its kernel in ker(ρ_λ); the selected
minimal exact level is a further theorem, not the ambient Q denominator.
Keep the λ=1/trivial-exponent endpoint separate from Part I's λ>1
adjacent-kernel statement. Native presentation, local-ring generation,
finite sums, all operator relations, selected invariance and exact-level
comparisons remain explicit obligations. None assumes model completeness
or the final numerical classification.

*Needs:* the implemented `Matrix.SpecialLinearGroup.zmodEquivPi`,
`Matrix.SpecialLinearGroup.zmodEquivPi_apply`,
`Matrix.SpecialLinearGroup.map_zmod_castHom_surjective` and
`Matrix.SpecialLinearGroup.map_intCast_zmod_surjective`; Nobs Part I
Sätze1–2 for the remaining presentation and operator targets; finite
quadratic-module, Fourier/character-sum and actual selected-carrier inputs.

#### 3.3.3 Finite raw fibres of bounded fusion keys

Fix rank 1≤r≤12 and an integer H≥0. For this counting statement assume
that every FullAdmissible rank-r input satisfies N_ij^k≤H; §3.3.5 derives
such a bound using SubspaceTheorem §8.2 after its owned adapters are proved.
Each input's fusion key belongs to the finite set `{0,…,H}^{(Fin r)^3}`.
Bounds from §2.2 require its positive integral hypotheses and do not give this H for negative numerical dimensions.

For each fixed key, the spectral conditions of §1.2 and the Verlinde identity
determine finitely many raw S matrices. Put N_i=(N_ij^k)_(j,k). The row
w_m=(S_mk)_k satisfies
`Σ_k N_ij^k S_mk = (S_mi/d_m) S_mj`.
Indeed substitute Verlinde and use symmetry and SS†=D²I; the inner sum is
the (m,l) entry of SS†. The r independent rows form a joint eigenbasis.
Thus the joint eigenvalue tuples λ^(m)=(S_mi/d_m)_i belong to a fixed set
of at most r tuples determined by the fusion key. Since d_0=S_00=1 and
S is symmetric, d_m=λ^(0)_m and S_mi=λ^(0)_m λ^(m)_i. Choosing the tuple
for each labeled row gives at most r^r S matrices; not every choice satisfies
the source identities. Nonzero d_m also gives D²=Σ_m |d_m|²>0, so S²=D²C
determines the dual permutation uniquely.

Write C_ord for §3.3.1's uniform order constant, distinct from charge
conjugation C. The exact raw twist order divides C_ord, and θ_0=1. There
are at most C_ord^(r−1) twist tuples. Hence each fixed fusion key has at most
r^r C_ord^(r−1) FullAdmissible raw inputs, and the specified fusion bound gives
at most (H+1)^(r³) r^r C_ord^(r−1) such inputs in total. These are finiteness
and cardinality targets, not a computation of the surviving list. Rank one
is included; rank zero is outside the distinguished-unit input domain.

A uniform fusion bound H is supplied by the §3.3.5 reduction after its
owned arithmetic adapters and the SubspaceTheorem §8.2 supplier are proved. A compatible
basis parameter space in §3.3.2 may be continuous, but its FullAdmissible raw
image for a fixed key is finite. No complete-model classification is needed
for this finite-fibre argument. The native
`finite_s_matrices_of_fusion_key` states the S-matrix part under only
SpectralConditions and an exact integer key; only the twist count and
§3.3.4 finite-list equivalence need the full predicate.

*Needs:* §1.2's nonzero dimensions, symmetry and normalized orthogonality;
Verlinde, simultaneous eigenvalue tuples and the reconstruction above;
S²=D²C and §3.3.1's raw-order divisibility. H is a hypothesis of the
total-count statement; the per-key fibre argument needs no H. Only the
unconditional total-count corollary additionally consumes the bound derived
in §3.3.5 after its arithmetic adapters and supplier theorem are proved.

#### 3.3.4 Finite-branch classification bookkeeping

Fix a finite branch index set I, parameter spaces X_i, reconstruction maps
f_i:X_i→NumericalInput r, and finite subsets Z_i⊆X_i. Define the finite
raw list, rather than leaving it unspecified, by
`L={f_i(z) | i∈I, z∈Z_i}`.
The target quantifies over **every** such specified collection and assumes:

1. For every FullAdmissible a there exist i and x∈X_i with
   RawEquivalent a (f_i(x)); this is full branch coverage.
2. For every i and x with FullAdmissible(f_i(x)), there is z∈Z_i with
   RawEquivalent (f_i(x)) (f_i(z)); this is exact raw-fiber reduction.
3. Every f_i(z), z∈Z_i, is FullAdmissible; membership is independent.
4. FullAdmissible is invariant under the stated raw permutation equivalence;
   this is a separate target to prove for every literal source clause.

Then prove the precise theorem
`∀a, FullAdmissible a ↔ ∃b∈L, RawEquivalent a b`.
The forward implication uses 1, invariance, 2 and transitivity; the reverse
uses 3 and invariance. To obtain a classification without duplicates,
separately select one member of each orbit and prove pairwise raw inequivalence.
This is a bookkeeping lemma assembling independently proved branch statements.
Its hypotheses do not replace the substantive targets: full relabeling
invariance, the uniform fusion bound, finite raw fibres and exact membership.
Given the fusion bound H, §3.3.3 supplies one finite parameter space of all
FullAdmissible raw inputs, the identity reconstruction and Z=X; coverage and
raw-fibre reduction then hold. This proves abstract finiteness, not a specified
published table or an effective reconstruction of every member. For 3≤r≤12
the remaining implementation obligations are the fixed-field and
norm-to-ideal-support adapters of §3.3.5, consuming the unit-equation
supplier SubspaceTheorem §8.2. The fusion bound H follows after these
are proved; comparison with an explicit list remains separate.

Exclusions are mathematical statements: a specified branch has no
FullAdmissible reconstructed input; omitted parameters are raw-equivalent
to retained ones or not FullAdmissible; each retained point satisfies every
literal source clause. Universal indicator or Galois conditions must follow
for all source indices, not just from a tested prefix. No data format or
checking procedure is part of these statements.

For rank one take §3.1's single raw member; for rank two take its specified
eight raw members. Full membership and the Full→core/fusion/balancing
adapters give the corresponding full-predicate iff once proved. For ranks
three through eleven, §3.2's published categorical exhaustive direction
retains realization and its stated categorical inputs. Rank twelve also
retains its all-twelve-lift ExceptionalFree hypothesis. For every rank in
1≤r≤12, the conditional theorem above applies to complete numerical branches
without either restriction; it does not claim that Appendix G supplies the
necessary finite Z_i or unrestricted numerical completeness.

The dependencies are full numerical contracts → explicit finite order sets;
complete selected model hypotheses → compatible-basis branch coverage;
spectral reconstruction plus explicit order bounds → finite raw fibres;
the total count of §3.3.3 under its hypothesis H, plus the §3.3.5 bound
→ unconditional total finiteness;
exact branch reduction and member identification → specified finite Z_i;
full member soundness plus raw invariance → the finite-list iff.
An infinite parameter space alone is no obstruction, because different
parameters can have the same raw image. For a fixed fusion key, §3.3.3 bounds the number of raw images. Without a
uniform fusion bound, that argument does not bound all keys simultaneously.

*Needs:* §§1.1–1.2 raw relabeling/invariance; §3.3.1's finite order sets,
§3.3.2's exact branch-coverage hypotheses and the total count of §3.3.3
under its hypothesis H when used; §3.3.5 supplies H for the unconditional corollary. All raw-fiber reduction and membership assumptions must be
proved for the specified branches. Sources: II.1, II.4, Definition II.5/(41)
and §III for the numerical contracts/reconstruction, §3.1 for the fixed
small-rank lists, and §3.2 for the qualified Appendix G classification.

#### 3.3.5 Fixed-field S-unit reduction for a numerical fusion bound

Fix rank r≥1, one number field K with a specified complex embedding, and a
finite set P of nonzero prime ideals of O_K. Consider normalized numerical
inputs whose symmetric raw S entries lie in K, whose d_i=S_0i are real and
nonzero with d_0=1, and which satisfy SS†=δI and S²=δC for their original
involutive dual permutation, where δ=Σ_i d_i². Supply exact nonnegative integer
Verlinde witnesses. Assume the prime-ideal support of δ lies in P. These
hypotheses are numerical contracts; no categorical realization, positivity of
individual d_i or Frobenius–Perron dimension is imposed.

The target is abstract uniform finiteness of the fusion coefficients, and
hence of raw inputs once §3.3.3 is proved. The argument separates its arithmetic
and numerical ingredients as follows.

Each χ_m(i)=S_mi/d_m is an eigenvalue of the corresponding integer fusion matrix N_i
by the Verlinde contraction of §3.3.3. Its characteristic polynomial is monic
over ℤ, so χ_m(i) is integral over ℤ; in particular d_i=χ_0(i) is integral.
Symmetry, SS†=δI and S²=δC give conjugate S=SC. Hence
`f_m=Σ_i χ_m(i)χ_m(i*)=δ/d_m²` is an algebraic integer in K.
No conjugation automorphism of all of K is assumed: the displayed raw-matrix
identity supplies the needed conjugate entries. Also δ=Σ_i d_i² is integral.

At every prime outside P, v(δ)=0, while v(d_m²) and v(f_m) are nonnegative.
The identity δ=d_m² f_m forces both valuations to be zero. Thus
`x_m=d_m²/δ` is a P-unit. This uses integral ideal valuations; the prime support
of the norm of an arbitrary fractional element cannot replace that hypothesis.
For a literal NRW Cauchy norm clause, the separate adapter must first prove
integrality and identify its norm with the field norm up to the positive power
[K:ℚ(δ)]. The fixed K and P must cover every allowed input, not one candidate.
For FullAdmissible data with 1≤r≤12, use C_ord, the order constant of
§3.3.1, as in §3.3.3. Take K=ℚ(ζ_C_ord)
and P the finite set of its prime ideals lying
above the rational primes 2,3,5,7,11,13,17,19,23. The exact raw order N
divides C_ord, so ℚ(ζ_N) embeds into K and the literal §1.2 entry-integrality
clause puts S in its ring of integers. The literal norm-prime clause for
δ and the relative norm power under this extension put its ideal support
in P after the norm-to-ideal-support adapter is proved. Construct the
embedding and finiteness of P here; they are uniform over the whole class,
not separately chosen for each datum. This supplies the fixed-field choice;
it does not bypass the integral norm/ideal comparison.

Each x_m is positive real in the chosen complex embedding, and Σ_m x_m=1.
For the native route consume SubspaceTheorem §8.2's
`finite_setOf_sum_unit_eq_one` with `ι=Fin r`, coefficients all 1,
and `x : Fin r → Kˣ` whose coordinates belong to
`(P : Set (HeightOneSpectrum (𝓞 K))).unit K`.
The sum is 1; every nonempty subsum is positive under the embedding,
so `TauCeti.IsNondegenerateSolution` holds. This gives a finite set X
of positive ordered affine tuples on the same number-field and prime-ideal
carriers. It needs no added coordinate −1 or projective scaling argument.
Evertse's Theorem 1 is the primary mathematical source; its proper
projective formulation is an alternative source comparison, not an extra
native supplier constructed here. SubspaceTheorem §8.2 states the affine
unit-equation theorem; its proof remains an obligation of that supplier.
Since d_0=1,
δ=1/x_0 and d_i²=x_i/x_0; each real nonzero d_i has only its two sign choices.
Thus the actual real dimension tuples belong to a finite set B.

For any such actual tuple, row orthogonality gives |S_li|≤√δ. The exact
Verlinde triangle bound yields
`|N_ij^k|≤√δ Σ_l 1/|d_l|=Σ_l 1/√x_l`.
For nonempty finite X take H to be the ceiling of the maximum of this last
expression; for empty X take H=0. This supplies an abstract integer bound
uniform over the specified numerical class. Equivalently the purely spectral
target `fusion_bound_of_finite_dimensions` consumes a finite set B of real
dimension tuples and derives ∃H bounding all integer Verlinde witnesses.
It does not assume the final raw-data classification among its premises.
The native `fusion_bound_of_prime_support` states the whole fixed-field
reduction with integral δ and support outside P, consuming the unit-equation
supplier; no full norm/indicator/Galois carrier is needed for that signature.

The S-unit route consumes SubspaceTheorem §8.2 for nondegenerate affine
unit-equation finiteness. This roadmap still owns fixed-field/whole-class
adapters, formal-codegree integrality, ideal-support transport and the exact
normalized finite-image construction. These statements do not make
H a computed cutoff. To obtain an effective specified enumeration, supply a
complete exact positive tuple list or a proved height/coordinate bound,
certified ideal/unit enumeration, and the covering/stopping theorem. A bound
on the number of solutions alone provides neither their heights nor an
exhaustive stopping rule. Full member soundness, raw-orbit representatives and
comparison with the specified published lists remain separate targets.

*Needs:* §§1.1–1.2,2.1,3.3.1 and the Verlinde contraction of §3.3.3,
not its H-hypothesis total-count conclusion; integer fusion-matrix eigenvalues and
formal codegrees; existing number-field/ring-of-integers/prime-ideal arithmetic;
`Set.unit` and `Set.unitEquivUnitsInteger` in
Mathlib/RingTheory/DedekindDomain/SInteger.lean and the multiplicative
HeightOneSpectrum valuations in DedekindDomain/AdicValuation/Valuation.lean;
these supply carriers and valuation identities. SubspaceTheorem §8.2
supplies `finite_setOf_sum_unit_eq_one` with the native
`TauCeti.IsNondegenerateSolution` predicate. This roadmap owns fixed-field
and norm-to-ideal-support adapters and the finite-dimension spectral target.
Sources: J.-H. Evertse, *On sums of S-units and linear recurrences*, Compositio
Math.53(2)(1984),225–244, Theorem1 with c=1,d=0; Bruillard–Ng–Rowell–Wang,
*Rank-finiteness for modular categories*, arXiv:1310.7050v3, §3.2/Theorem3.19,
Algorithm4.1, Proposition4.3 and Question4.6. BNRW's categorical rank-finiteness
theorem is not an unrestricted numerical classification theorem or an explicit
height bound. This numerical conditional reduction retains all its stated
hypotheses; the native number-field adapters are owned here and unit-equation
finiteness is owned by SubspaceTheorem §8.2.

#### 3.3.6 A separate categorical order and congruence-image bound

**Statement and hypotheses.** For the modular data of a modular category over
ℂ of rank 1≤r≤12, Bruillard–Ng–Rowell–Wang, arXiv:1310.7050v3,
Proposition 3.15 (p.17), gives
`N=ord(T)≤2^(2r/3+8)·3^(2r/3)≤2^16·3^8=429981696`.
For a chosen normalized lift satisfying Ng–Rowell–Wen v2,
Proposition II.4(1), retain its separate congruence level
`N∣n∣12N`, hence `0<n≤5159780352`. This categorical order bound is an
additional branch; it does not replace §3.3.1's independently owned raw-order
divisibility statement or establish the categorical inputs for arbitrary
`FullAdmissible` raw data.

**Finite-group statement.** Let Γ and H be groups, n>0, and let
q:Γ→SL₂(ℤ/n), ρ:Γ→H and ρₙ:SL₂(ℤ/n)→H be homomorphisms with
ρ(γ)=ρₙ(q(γ)) for every γ. Then the native range of ρ is finite and
`|range(ρ)|≤n⁴`. The original group Γ and the target H may be infinite;
surjectivity of q is unnecessary. If q is surjective, additionally prove
`range(ρ)=range(ρₙ)`. Retain the native quotient by any normal subgroup of
SL₂(ℤ/n), whose cardinality has the same bound. At n=1 the source, every
such range and every such quotient have exactly one element.

**Proof and native interfaces.** For any finite commutative ring R, forgetting
the determinant-one proof injects SL₂(R) into the functions
`Fin 2→Fin 2→R`. Their cardinality is `|R|⁴`. For R=ℤ/n, positivity of n
supplies the finite n-element carrier. The native range restriction of ρₙ
is surjective, so its range is finite with cardinality at most n⁴.
Pointwise factorization gives `range(ρ)⊆range(ρₙ)`; inclusion of these
native subtype carriers is injective and transfers finiteness and the bound.
Surjectivity of q supplies the reverse inclusion when equality of ranges
is needed. The native quotient map is surjective and gives the quotient
case. At level one, the bound is1 and each group carrier contains its
identity, giving equality. Use the existing finite-carrier injection and
surjection cardinality lemmas; introduce no new representation or quotient
notion.

**Uniform and enumeration interfaces.** If n≤L, the same representation has
`|range(ρ)|≤L⁴`. In the categorical branch above take L=5159780352 and
`B=L⁴`. For an independently defined predicate P on retained raw data A,
supply congruence factorization for each a and `P(a)→n(a)≤L`; the resulting
bound is the group-order input for that same a's image. This input indexes
the bounded group-isomorphism family, while an isomorphism-coverage proof
must identify a group model in the family with each admissible datum's
actual image. It does not supply the finite raw parameter sets.

For each group index C, give its retained parameter carrier X_C, a finite
subset Z_C and a reconstruction map f_C:X_C→A. Use the original raw
setoid, not a new equivalence relation. Require coverage of admissible
images by the group family, reduction of every admissible datum to some
f_C(z) with z∈Z_C, soundness `P(f_C(z))`, and invariance of P under that
setoid. The union of the f_C(Z_C) is then finite and classifies P up to
raw equivalence. Selecting one member of each equivalence class in this
union produces a finite pairwise inequivalent set Q such that
`P(a)↔∃!c∈Q, a∼c`. This is uniqueness of the selected representative;
it asserts no uniqueness of a relabeling witness. None of coverage,
reduction, soundness or invariance follows from the cardinality bound.

**Owner, dependencies and acceptance.** The modular-order owner supplies the
categorical raw-order adapter and the exact chosen lift. The representation
and group-family owners supply the positive-level carrier, pointwise
factorization, cardinality comparison and isomorphism coverage. The raw
classification owner supplies X_C, Z_C, f_C, reduction, soundness and the
original equivalence invariance. Acceptance requires the finite-range,
level-one, quotient and uniform bounds on the same retained raw datum and
representation, followed by the finite-union and unique-representative
statements with all reconstruction inputs explicitly verified. No feasible
enumeration of all groups up to B is asserted.

This only supplies finite group indices. For every chosen group-isomorphism
witness, complete raw reconstruction still needs every allowed representation,
embedding, multiplicity and basis parameter. Repeated translation eigenspaces,
all twelve twists and full Galois orbits remain; those transformations are not
raw relabeling. A finite level or a finite list of cyclotomic fields does not
bound their infinitely many coordinates. Finite retained parameter sets,
full reduction and soundness, and the rank-twelve exceptional branches remain
separate obligations of §§3.3.2–3.3.5 and row 7 below.

BNRW Theorem 3.19 (pp.17–18) gives projective S-unit finiteness only with
nonzero coordinates and no proper nonempty vanishing subsum. Its proof of
categorical rank-finiteness fixes scale using the unit dimension and uses
positive squared dimensions. Those hypotheses need their own exact raw-data
adapters. Remark 4.2 (p.20) explicitly does not give effective determination
or counting of all modular categories of a fixed rank; Algorithm 4.1 is not
a completed finite candidate generator or a numerical fusion-height bound.

### 3.4 Cross-roadmap eight-obligation completion contract

The following ledger fixes the eight logically distinct obligations used by a
certified rank-at-most-twelve classification.  It is a specification of the
complete theorem boundary, not a claim that the presently named native or
prose suppliers have all been proved.  Each acceptance clause is independent:
a green finite computation, a passing documentation build, or a proof of a
different row does not discharge it.

1. **Classification scope and exhaustive boundary.**
   **Statement.**  Rank one has the single normalized raw member and rank two
   has exactly the eight raw members of §3.1.  For ranks three through eleven,
   the Appendix G list is exhaustive only for a `FullAdmissible` datum realized
   by a modular tensor category and satisfying every categorical input listed
   in §3.2.  Rank twelve additionally assumes `ExceptionalFree`, meaning that
   none of the twelve lifted levels is 5, 7 or 14.  Unrestricted numerical
   rank-twelve exhaustiveness is not asserted.
   **Sources and assumptions.**  Ng–Rowell–Wen v2, Proposition II.1,
   Proposition II.4, Definition II.5, §III and Appendix G, together with the
   categorical inputs explicitly itemized in §3.2. The separate BNRW
   categorical order bound and conditional finite congruence-image comparison
   in §3.3.6 do not supply raw reconstruction or a stopping theorem.
   Numerical admissibility,
   finite search, MTC realization and the categorical hypotheses remain
   separate assumptions.
   **Owner and dependencies.**  This roadmap §§1.1–3.2 owns the raw predicate,
   lift convention, membership and conditional exhaustive theorem;
   BraidedFusionAndModularData owns only its named categorical suppliers.
   **Acceptance.**  Produce exact member proofs and pairwise raw-inequivalence
   proofs, plus one forward theorem whose type retains all realization,
   categorical and exceptional-level hypotheses.  No finite search log or
   Appendix table readback substitutes for that theorem.

2. **Exponent and pole bounds.**
   **Statement.**  Every actual function admitted to a bounded comparison must
   carry a fixed cusp, translation eigenbasis, exponent lift and componentwise
   integer bounds `N_i` such that every coefficient below `−N_i` vanishes.
   These data must be transported exactly under a gauge, cusp or basis change.
   Rank, finite translation order and a fixed representation do not supply a
   uniform pole bound: the family `J^m` is the scalar weight-zero control.
   **Sources and assumptions.**  VectorValuedModularFunctions §§2.1–2.2 fixes
   actual exponents and their integer-lift transport;
   PrincipalPartsOfVectorValuedModularForms §§1.1,4.1 fixes the bounded actual
   space.  Gannon 2013 §2 and §3.2 supplies the exponent-dependent
   principal-part conventions, not a uniform bound for an arbitrary family.
   **Owner and dependencies.**  The consumer defining `Allowed` owns its
   no-loss bounds; the two vector-valued roadmaps own the coefficient and gauge
   dictionaries.
   **Acceptance.**  Prove the all-object vanishing statement in the selected
   coordinates and every required transport equivalence.  A sampled prefix,
   asymptotic estimate or input-by-input bound is insufficient for a uniform
   family claim.

3. **Allowed-space parameterization.**
   **Statement.**  For the bounded space `W_N=P_λ⁻¹(Q_N)`, use the actual image
   `R_N=range(P_λ)∩Q_N` and kernel `K=ker(P_λ)`.  After choosing actual bases
   and lifts, every `F∈W_N` has unique coordinates
   `F=Σ_a z_a X_a+Σ_b t_b H_b`; every displayed combination lies in `W_N`.
   The range may be proper and the kernel may be nonzero.
   **Sources and assumptions.**  PrincipalPartsOfVectorValuedModularForms
   §§2.1,4.1 and Gannon 2013 Theorem 3.2(a),(b), with that source's stated
   sketch/in-preparation limitation retained.  The independently qualified
   congruence or finite-index specializations may replace the general
   finite-kernel input.
   **Owner and dependencies.**  PrincipalPartsOfVectorValuedModularForms owns
   the actual principal map, finite kernel, bounded exact sequence and lifts;
   native finite-dimensional linear algebra owns only the abstract basis
   manipulations.
   **Acceptance.**  Verify the exact sequence, actual lifts, both directions of
   the coordinate identity and uniqueness.  Coordinates over `ℂ` do not become
   a finite integer catalogue without a separately proved lattice and bounds.

4. **Finite data imply complete equality.**
   **Statement.**  Equality follows from a finite key only inside one qualified
   branch: an injective principal/augmented key on the same bounded actual
   space; the unit-circle direct cutoff of
   PrincipalPartsOfVectorValuedModularForms §4.2a; the scalar Sturm interval of
   VectorValuedModularFunctions §§4.1–4.2 after kernel containment and all-cusp
   pole clearing; or full initial jets for two actual solutions of the same
   exact regular ODE.  Matching an unqualified Fourier prefix is not enough.
   **Sources and assumptions.**  Gannon 2013 §3.2 and §3.5 provide source
   context for principal coordinates; the Sturm branch uses the native
   finite-index Sturm theorem with the exact subgroup width; the direct cutoff
   is the deduction stated in PrincipalPartsOfVectorValuedModularForms §2.1d.
   **Owner and dependencies.**  The corresponding vector-valued roadmap owns
   each injectivity theorem; CertifiedModularFunctionComputation consumes it
   and does not infer it from collocation.
   **Acceptance.**  The theorem type must quantify over two actual members,
   retain the common representation, gauge, pole and membership hypotheses,
   and conclude equality on all of the upper half-plane.  Repeated eigenvalues,
   zero components and linear value relations must follow the degenerate-case
   rules of PrincipalPartsOfVectorValuedModularForms §4.2.

5. **All-coefficient integrality.**
   **Statement.**  In one fixed actual coordinate system prove
   `∀i,n, ∃z:ℤ, c_i(n)=(z:ℂ)`.  Valid sufficient routes are membership in an
   all-degree integer coefficient module, stabilized products of integer
   formal units followed by the exact same-object analytic bridge, or an exact
   recurrence with denominator clearing, all-index divisibility and separately
   integral resonant data.
   **Sources and assumptions.**  CertifiedModularFunctionComputation
   §§4.1–4.2,4.6 and the native power-series coefficient/unit APIs named there.
   This is an elementary arithmetic target; no public Gannon result is cited
   as an automatic integrality theorem for arbitrary candidates.
   **Owner and dependencies.**  CertifiedModularFunctionComputation owns the
   arithmetic induction and formal-to-actual transport; any lattice, product,
   recurrence and divisibility provider retains its own hypotheses.
   **Acceptance.**  Kernel-check every degree, including initial and resonant
   indices, and identify the formal realization with the same actual function.
   Integer-looking enclosures or any fixed finite prefix do not qualify.

6. **All-coefficient nonnegativity.**
   **Statement.**  In the same fixed coordinates prove reality and
   `0≤Re(c_i(n))` for every component and degree.  A sufficient certificate is
   an exact finite prefix together with an effective cutoff and, for every
   later degree, a real grouped main term and whole-tail error satisfying
   `|c_i(n)−M_i(n)|≤E_i(n)≤M_i(n)`, with explicit zero or next-scale treatment
   of every cancellation class.
   **Sources and assumptions.**  CertifiedModularFunctionComputation §4.7.
   Its Bessel/Rademacher subbranches retain their precise multiplier,
   convergence and effective-constant hypotheses.  Whalen's convergence and
   Kloosterman estimates do not identify an arbitrary selected function or
   furnish the required certified constants automatically.
   **Owner and dependencies.**  The exact coefficient-expansion provider owns
   the main term and tail; CertifiedModularFunctionComputation owns the final
   real-order deduction.  Integrality is independent and is combined only
   afterwards to obtain natural-number witnesses.
   **Acceptance.**  Verify the prefix and the quantified whole-tail theorem,
   including the cutoff boundary and exceptional sets.  Plots, implicit
   asymptotics and finitely many large-degree checks are not evidence for this
   row.

7. **Candidate-enumeration completeness.**
   **Statement.**  For specified finite branch data `(I,X_i,f_i,Z_i)`, prove
   the four hypotheses of §3.3.4: branch coverage, exact raw-fibre reduction,
   member soundness and invariance of `FullAdmissible`; then derive the finite
   list iff.  Abstract total finiteness additionally needs the uniform fusion
   bound supplied by §3.3.5.  An effective enumeration further needs explicit
   height or coordinate bounds, certified ideal/unit enumeration and a stopping
   theorem.
   **Sources and assumptions.**  This roadmap §§3.3.1–3.3.5; Evertse Theorem 1
   and SubspaceTheorem §8.2 for nondegenerate affine S-unit finiteness; BNRW
   Theorem 3.19 and Algorithm 4.1 for rank-finiteness context.  A bound on the
   number of solutions is not an effective list.
   **Owner and dependencies.**  This roadmap owns fixed-field transport,
   formal-codegree integrality, ideal-support transport, the spectral fusion
   bound and branch assembly.  SubspaceTheorem owns its S-unit theorem.
   **Acceptance.**  Supply exact finite carriers and a no-loss/stopping proof,
   then check every retained member and every excluded branch.  A solver's
   termination or a list matching a published count is insufficient without
   these proofs.

8. **Equivalence, duplicates and degeneracies.**
   **Statement.**  Quotient only by `RawEquivalent`: simultaneous relabeling
   fixing the unit and transporting S, T and duality.  Do not quotient by
   Galois conjugation, a different linear lift, a direct-sum decomposition or
   a basis change unless a separate theorem explicitly enlarges the relation.
   Choose one representative per raw orbit and prove pairwise inequivalence.
   Preserve repeated translation eigenvalues, zero components or spaces,
   proper principal images, nonzero kernels, resonant recurrence freedoms and
   empty coordinate intervals exactly as specified in
   PrincipalPartsOfVectorValuedModularForms §4.2.
   **Sources and assumptions.**  Ng–Rowell–Wen Definition II.5/equation (41)
   for the raw convention; this roadmap §§1.2,3.3.4 and
   PrincipalPartsOfVectorValuedModularForms §4.2 for the degeneracies.
   **Owner and dependencies.**  This roadmap owns raw-equivalence invariance
   and orbit bookkeeping; each analytic or recurrence owner transports its own
   degenerate carriers.
   **Acceptance.**  Prove equivalence-relation laws, predicate invariance,
   orbit coverage and pairwise inequivalence, and exercise each applicable
   boundary case without dividing by a zero coordinate or silently deleting a
   kernel/free parameter.

The global completion theorem may compose these rows only in the forward DAG:
actual classified input → bounded actual space and exact coordinates →
qualified finite key and same-function reconstruction → all-degree arithmetic
predicates → no-loss finite candidate list modulo raw equivalence.  No reverse
edge from a surviving finite key, a formal series, or an accepted external
certificate establishes actual modularity, categorical realization or one of
the omitted all-index obligations.

*Needs:* This roadmap §§1.1–3.3; VectorValuedModularFunctions §§2.1–2.2,
4.1–4.2; PrincipalPartsOfVectorValuedModularForms §§1.1,2.1,4.1–4.3; and
CertifiedModularFunctionComputation §§4.1–4.2,4.6–4.8.  This ledger records
their joint acceptance boundary and does not transfer ownership among them.

### 3.4.1 Same actual cusp function and complete coefficient transport

This interface separates the formal-series, analytic-function and finite-data
steps in rows 4–6. It does not assume that a formal Euler product is a specified
modular function.

**Complete-sum uniqueness.** Fix a positive real cusp width w and put
q_w(τ)=exp(2πiτ/w) on the upper half-plane. Let a,b:ℕ→ℂ. Suppose that,
eventually as Im τ→∞, both complete series Σₙ aₙq_w(τ)ⁿ and
Σₙ bₙq_w(τ)ⁿ have the same `HasSum` value F(τ). Then aₙ=bₙ for every n.
The premises are complete sums, not agreement of truncations. No modularity
assumption or separate analyticity assumption on F is needed for this implication.

To prove it, choose one point where both sums exist, with nonzero q-value z₀.
The convergent-series terms aₙz₀ⁿ and bₙz₀ⁿ are bounded. Geometric comparison
therefore gives absolute convergence of both power series on every smaller disk
|z|<|z₀|. Their analytic sums A and B exist near zero. For every Y>0,
q_w maps Im τ>Y onto 0<|z|<exp(−2πY/w): for an argument θ of z, take
τ=wθ/(2π)−iw log|z|/(2π). The eventual complete sums identify A and B on a
punctured neighborhood of zero. Continuity supplies equality at zero, and Taylor
coefficient uniqueness gives aₙ=bₙ at every index. Constructing A and B uses only
the two complete-sum hypotheses, not the desired coefficient equality.

**Finite poles and a specified exponent.** Fix the same w and a specified
λ∈ℂ, and let a,b:ℤ→ℂ vanish below −K, for K∈ℕ. Suppose the reindexed
complete Laurent sums with terms aₙq_w(τ)ⁿ and bₙq_w(τ)ⁿ both represent
exp(−2πiλτ/w)F(τ) on a cusp tail. Multiplication by q_w(τ)ᴷ gives two
nonnegative-index complete sums with coefficients a(m−K) and b(m−K) and the
same value. Complete-sum uniqueness proves equality for n≥−K; the supplied
zero statements prove it for n<−K. Different lower bounds may be replaced by
their maximum after proving zero padding and the required sum reindexing.
The exponential gauge is a function on the upper half-plane, so complex λ does
not require a fractional-power branch on the punctured q-disk.

Equal raw indices are justified only with matched conventions. Replacing λ by
λ+s for s∈ℤ changes the dictionary to a′ₙ=aₙ₊ₛ. Replacing w by tw for a
positive integer t gives q_w=q_twᵗ; if the new exponent is tλ−s, the new
coefficients are bₜₙ₊ₛ=aₙ and zero off that residue class. For instance 1+q_w
has a nonzero coefficient at index one at width w and at index two at width 2w.
The zero function does not determine an exponent. Changes of basis and component
mixing require their explicit matrix and compatible exponent conventions.

**The actual-function supplier.** To transport the natural coefficients of a
formal series P to an independently specified target F, establish each of these
obligations on the same coordinate and cusp tail:

1. Bind every coefficient of P to the signed dictionary after the chosen pole
   shift, including degree zero and all coefficients below the lower bound.
2. Establish a positive evaluation radius and the eventual strict q-disk
   condition, or supply the complete `HasSum` directly. A formal inverse identity
   does not imply convergence: coefficients n! have zero radius despite natural
   coefficients and coherent finite truncations.
3. Prove that the actual evaluation of P equals
   q_wᴷexp(−2πiλτ/w)F. Convergence of a product or series does not identify it
   with the target function. Defining the target to be that evaluation does not
   prove a claim about an independently specified F.
4. Establish the complete Laurent expansion of F after that same pole and gauge
   clearing, with its actual periodicity, holomorphy and cusp hypotheses.
5. If finite data are used to obtain the function identity, supply membership in
   the same allowed space, complete coefficient separation and a qualified finite
   key before using finite-prefix agreement as the actual-function identity in
   step 3. The key may itself consume an independently established actual Laurent
   interpretation; this does not permit a reverse dependence on the identity to be proved.
6. Apply complete-sum uniqueness and transfer the all-index formal witnesses
   along the resulting equality. Integrality and nonnegativity remain distinct
   obligations when the formal supplier is not a natural-series image.

A finite-dimensional allowed space with an injective complete coefficient map
has some finite separating key: descending finite-dimensional kernels stabilize
at their common zero kernel. A prefix covering a finite separating subcollection
then determines the actual function. A computable numerical cutoff needs a
separate effective certificate. Dimension alone gives no uniform prefix bound,
as the one-dimensional spaces spanned by q_wᴺ demonstrate. For any fixed prefix,
0 and q_wᴸ agree below L but are different convergent functions. The variants
½q_wᴸ and −q_wᴸ also prevent finite-prefix claims of all-coefficient
integrality and nonnegativity.

**Principal-part interpretation and the boundary coefficient.** Use the inclusive
convention P_λ(F)=Σₙ≤₀aₙqⁿ. For a lower bound −K, coefficient m of the
reversed principal polynomial is a₋ₘ for 0≤m≤K, which is coefficient K−m
of the nonnegative-index cleared series. In particular m=0 uses coefficient K,
not coefficient K−1. The zero statements cover n<−K and m>K.

Finite support of a total formal Laurent construction does not prove that it
is the expansion of the actual function. That interpretation still requires the
analytic supplier above. After interpretation, the kernel of the inclusive
principal map is the shifted holomorphic space in gauge λ+1: its new coefficients
are a′ₙ=aₙ₊₁, so the absence of negative indices is exactly the vanishing of the
old indices n≤0. Reconstruction exists only for principal data in the actual
image. A nonempty fibre is a translate of the kernel; uniqueness is equivalent
to the kernel being zero. The image may be proper and the kernel nonzero, and
neither case may be discarded by a finite-key comparison.

**Ownership, dependencies and acceptance.** The analytic owners retain the
complete-sum, periodicity, meromorphy, actual principal-map and image/kernel
proofs. The natural-series owner retains its all-index formal dictionary. This
roadmap owns their consumer interface and the noncircular dependency order.
Consume VectorValuedModularFunctions §§2.1–2.2,4.1–4.2,
PrincipalPartsOfVectorValuedModularForms §§1.1,2.1,4.1–4.3 and
CertifiedModularFunctionComputation §§4.1–4.2,4.6–4.8 with their exact hypotheses.
The named native common-sum, Laurent and principal-part interfaces require their
own source-bound kernel/type/body/axiom and genuine lint receipts before they
count as verified proof deliveries. The argument and supplier specification here
do not claim such receipts. Acceptance additionally exercises unequal gauges and
widths, zero input, the inclusive boundary and nonzero kernels, and never infers
actual modularity from a formal prefix or from a successful CI run.

## Ownership, references and credits

Mathlib supplies cyclotomic fields and finite matrices. SubspaceTheorem §8.2
states nondegenerate affine unit-equation finiteness, with its proof obligation
retained.
The pinned Tau Ceti supplies the named generic CharacterTable
completeness, external-tensor, SL₂ CRT/reduction and surjective
inflation/descent theorems of §3.3.2. Consume these rather than duplicate
their proofs; the explicit model/same-carrier, finite-product iteration,
kernel/exact-level and raw classification adapters retain their ownership.
MetaplecticAutomorphicForms §4.7 owns the quadratic-phase and Fourier
operators on ℂ[D] for an even lattice's discriminant module, as an
Mp₂(ℤ) representation obtained from its adelic construction. Its ω_L
has T-phase exp(−2πiq), while the conjugate ρ_L has exp(2πiq);
the Fourier operator also retains the specified Weil phase. This
roadmap owns the finite-group SL₂(ℤ/p^λ) presentation on the selected
quadratic modules, Nobs's linearity criterion and exact-level statements;
the metaplectic construction supplies neither finite-level factorization
nor that criterion. A comparison on a discriminant module requires the
same quadratic/bilinear normalization and an explicit T-phase sign
adapter; it is not inferred from the two operator names.
This roadmap owns
numerical admissibility, raw equivalence, linear lifts and numerical
classification reductions under their stated hypotheses. BraidedFusionAndModularData
supplies the specific trace/Verlinde/Gauss/projective interfaces in one direction;
generic categorical theorems retain their existing owners.

- A. Nobs, *Die irreduziblen Darstellungen der Gruppen
  SL₂(ℤₚ), insbesondere SL₂(ℤ₂). I*, Comment. Math. Helv. 51
  (1976), 465–489; Sätze1–2 (pp.466–470), Sätze3–4
  (pp.474–475), §3/Lemma3 (pp.480–481) and §4/Satz5 (p.488).
  These source locators specify the finite-ring/model targets; the generic
  CharacterTable, external-tensor, CRT and reduction proofs are existing
  TauCeti suppliers.
- A. Nobs and J. Wolfart, *Die irreduziblen Darstellungen der Gruppen
  SL₂(ℤₚ), insbesondere SL₂(ℤ₂). II*, Comment. Math. Helv. 51(4)
  (1976), 491–526, as cited in Ng–Wang–Wilson reference [22].
  The model statements are owned targets, not implemented suppliers.
- Ng–Rowell–Wen, *Classification of modular data up to rank 12*,
  [arXiv:2308.09670v2](https://arxiv.org/abs/2308.09670v2),
  II.1, II.4, Definition II.5/(41), §VI and Appendix G.
- Alekseyev–Bruns–Palcoux–Petrov, *Classification of integral modular data
  up to rank 13*, [arXiv:2302.01613v10](https://arxiv.org/abs/2302.01613v10),
  §§4–7.

- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*
  (2015), Proposition 8.13.8 for the categorical balancing convention.

- Siu-Hung Ng, Yilong Wang and Samuel Wilson, *On symmetric representations of
  SL₂(ℤ)*, Proceedings of the American Mathematical Society (2023),
  [DOI10.1090/proc/16205](https://doi.org/10.1090/proc/16205), with the
  explicit construction locators above taken from
  [arXiv2203.15701v1](https://arxiv.org/abs/2203.15701v1).

- J.-H. Evertse, *On sums of S-units and linear recurrences*, Compositio
  Mathematica 53(2) (1984),225–244,
  [Theorem1](https://www.numdam.org/item/CM_1984__53_2_225_0/).
- P. Bruillard, S.-H. Ng, E.C. Rowell and Z. Wang, *Rank-finiteness for modular
  categories*, J. Amer. Math. Soc.29(3)(2016),857–881; source locators above
  use [arXiv:1310.7050v3](https://arxiv.org/abs/1310.7050v3), §3.2/Theorem3.19
  and §4.1. The categorical theorem retains its categorical hypotheses.

Authorship: Jin-Cheng Guu, with sol 6.1 assistance for the original roadmap
campaign. Mathematical sources: the papers and textbook above.

### 3.4.2 A finite-kernel supplier from actual shifted injectivity

This is a conditional consumer of the principal-map owner's analytic work.
It does not assume finite-dimensionality in order to prove it, and it does not
identify a formal or fitted series with an actual modular form.

**Statement and assumptions.** Fix an admissible multiplier (ρ,w), diagonal T,
and a specified exponent λ with exp(2πiλ)=T. Let W be the same space of actual
forms holomorphic throughout the upper half-plane and meromorphic at the cusp.
Use q=exp(2πiτ), the complete λ-gauged Laurent coefficients aₙ(F)∈ℂᵈ,
and the inclusive actual principal map P_λ extracting n≤0. The coefficient
maps must be linear and refer to that same actual function. Supply an integer
S≥0 such that P_(λ+S·I) is injective on W, together with the complete gauge
shift aₘ^(λ+S)(F)=aₘ₊ₛ^λ(F). Then

J:ker P_λ→(ℂᵈ)ˢ,  F↦(a₁(F),…,aₛ(F))

is linear and injective. Consequently ker P_λ is finite-dimensional and
dim ker P_λ≤dS. At S=0 the conclusion is ker P_λ=0. No principal-image
surjectivity, reconstruction existence or cokernel conclusion follows here.

**Proof.** If F∈ker P_λ and J(F)=0, then aₙ^λ(F)=0 for n≤0 and for
1≤n≤S. For every m≤0, the shifted coefficient aₘ^(λ+S)(F)=aₘ₊ₛ^λ(F)
therefore vanishes. Thus the actual P_(λ+S·I)(F)=0, and its supplied
injectivity gives F=0. Apply this argument to F−G to prove injectivity of J.
The injection into (ℂᵈ)ˢ gives finite-dimensionality and the dimension bound.
The algebraic deduction uses only linearity and finite coefficient separation;
it cannot establish the analytic shifted-injectivity premise.

**Source and limitation.** Gannon, arXiv:1310.4458, Definitions2.1–2.2
(pp.5–6), equation(23) (p.10), and Theorem3.2 (p.11) use this actual space,
any diagonal exponent, and the inclusive principal map. Theorem3.2(a)
asserts finite-dimensional kernel and cokernel for every exponent; (b) asserts
that bijective exponents exist. Finite image, unitarity and irreducibility
are not extra hypotheses of that assertion. Page12 explicitly gives a sketch
and refers to [6] for the complete proof; [6] on p.37 is Bántay–Gannon,
“in preparation”. The high-real-part injectivity step in this version supplies
neither a numerical threshold nor a complete high-decay proof. Lemma3.2's
finite-dimensionality is derived from Theorem3.2 and is not an independent
way to discharge the shifted-injectivity premise. The source statement,
its proof availability, and a native proof remain separate statuses.

**Owner, dependencies and acceptance.** PrincipalPartsOfVectorValuedModularForms
retains ownership of the actual W and principal maps, linear coefficient
interpretation, full gauge shift and analytic injectivity at a supplied S.
This roadmap owns the generic truncation connection; native finite-dimensional
algebra owns its injection-to-dimension deduction. Verify those four suppliers
independently on the same W, exponent and coordinate before applying J. In
particular, deriving shifted injectivity from a finite kernel that is already
assumed would make this route circular. Check every inclusive coefficient,
including degree zero, and preserve S=0, d=0 in the abstract algebra, and any
nonzero-kernel case. The actual admissible source has positive rank d.
Record source statement, analytic proof, native proof, public delivery and
upstream acceptance separately. A conditional dS is not an effective uniform
bound in rank, a finite candidate catalogue, or a proof of row7. Once the
actual suppliers are proved, this route can feed row3's bounded exact sequence
and row4's coefficient separation without replacing either owner.


### 3.4.3 From finite reconstruction branches to final raw equivalence

**From bounded group indices to exact raw representatives.** Fix the declared validity predicate P and its original raw equivalence relation ∼, using one unit-fixed simultaneous relabeling of S, T and duality over the fixed coefficient embedding. Suppose every P-admissible datum has an associated finite group of order at most B, and supply raw reconstruction transport along the group isomorphism to its representative in the finite bounded-group family I_B. For every C∈I_B, supply a reconstruction map f_C:X_C→A and an actual finite retained set Z_C⊆X_C. Require coverage, reduction of every admissible reconstructed object to some f_C(z) with z∈Z_C, soundness of all retained images, and invariance of P under ∼. Then the literal finite raw list L is obtained from the finite union ⋃C f_C(Z_C), removing only literal duplicate raw values, and satisfies P(a)↔∃b∈L, a∼b.

The canonical owner separately supplies Q⊆L, normalization b∼canon(b) with canon(b)∈Q for every b∈L, and pairwise raw inequivalence in Q. These inputs give P(a)↔∃!c∈Q, a∼c and, for a,b∈L, canon(a)=canon(b)↔a∼b. For arbitrary valid inputs, selecting their unique Q-representatives likewise gives equal representatives exactly when the inputs are raw equivalent; identifying this selection with a particular canonical implementation additionally requires that implementation's normalization contract on those inputs. Uniqueness concerns the representative, not the relabeling witness. Empty families or empty retained fibres are permitted only with the same coverage/reduction obligations; when all branches are empty, those obligations force P to be empty.

The finite group family, finite retained raw fibres, reconstruction coverage and canonical contracts are distinct suppliers. The conditional join does not establish the actual fibres, a uniform effective bound, a stopping algorithm or unrestricted raw modular-data classification. It does not identify Galois conjugates, gauge changes, alternative lifts or independent S/T relabelings. In the public rank-at-most-twelve scope, ranks three through eleven retain the MTC-realization and categorical hypotheses of §3.2; rank twelve additionally retains ExceptionalFree for all twelve lifted levels, excluding 5, 7 and 14. This condition is not a bound or exclusion on raw ord(T), and Appendix G's nonunitary and Galois members remain in the declared list.

**Proof of the conditional join.** Finite union and finite images make L finite. Coverage, reconstruction transport and retained-fibre reduction give the forward classification implication; retained-image soundness and invariance of P give the converse. For valid a, choose b∈L with a∼b and normalize b to c∈Q. Transitivity gives a∼c. If c′∈Q also represents a, symmetry and transitivity give c∼c′; pairwise inequivalence in Q forces c=c′. For a,b∈L, normalization and transitivity show that equal canonical values imply a∼b. Conversely a∼b makes canon(a) and canon(b) equivalent, so their membership in Q forces equality. The same argument applies to the unique selected Q-representatives of arbitrary valid inputs, without identifying that selection with an unverified implementation.

**Sources, owners and acceptance.** The finite index supplier is the bounded finite-group family API in Tau Ceti #61729 at 46b833273c88683a7f4864bf44809ab15e811aef; the general classification interface is #61682 at 407a0eda8021b4dfc15a80a3c45bf334643fd92f. The roadmap owns this conditional composition. Existing order-bound, reconstruction, categorical-realization and canonical proof owners retain their suppliers. Unassigned finite-fibre implementation and arbitrary-input normalization are concrete claimable tasks, requiring their full stated predicates and actual coefficient embedding. Acceptance requires exact source bindings, all defining-module owned types and bodies checked without open expressions or extra axioms, and the actual retained-fibre/normalization certificates linked to the kernel. The native composition consumer has passed an OD audit of 96 owned declarations and 90 bodies across five defining modules, using only propext, Classical.choice and Quot.sound, plus genuine pinned e925 producer and combined consumer lint. That evidence verifies the conditional algebraic composition; it does not discharge the listed mathematical suppliers, establish complete modular-data enumeration, or imply upstream acceptance.
