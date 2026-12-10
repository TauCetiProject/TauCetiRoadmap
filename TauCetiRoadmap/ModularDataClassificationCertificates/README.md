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
The minus sign in ζ₄^(−α) is essential: equation (16) has the conjugate
ζ₄ phase and agrees with equation (39); equation (17) prints the conflicting
positive phase. Do not attribute that conflict to both equations (16) and (17).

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
antecedent needs its source dictionary. These remain source-qualification
gates, not permission to replace full admissibility by a weaker predicate.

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
symmetric form and the constituent-membership hypothesis. The separate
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

### 3.3 Unrestricted numerical coverage for 1 ≤ r ≤ 12 — stronger target, unproved

Fix r:ℕ with 1≤r≤12, use labels Fin r, and specify a finite family L_r of
exact raw rank-r inputs. The parameterized target is

`∀r, 1≤r → r≤12 → ∀a:NumericalInput r,
 FullAdmissible a ↔ ∃b∈L_r, RawEquivalent a b`.

Verify membership and pairwise raw inequivalence separately for each L_r.
The notation uses the **same complete numerical FullAdmissible contract**;
it does not define a replacement predicate. Preserve the original r1/r2
numerical statements of §3.1, r3–11's categorical exhaustive direction of
§3.2, and rank12's additional ExceptionalFree restriction. This stronger
unrestricted numerical family is **a target to prove**, not a consequence of
those restricted results, Appendix G membership, or a bounded search.

Retain real nonzero dimensions, including negative dimensions, a fixed complex
embedding, the distinguished unit, inverse-twist balancing, and simultaneous
raw relabeling. Do not impose MTC realization, positivity of the unit row,
exclusion of lifted levels 5, 7 or 14, or equivalence by Galois conjugation or
change of linear lift. Numerical unitarity already required by the source
matrix conditions is different from categorical realization.

The proof requires complete admissibility carriers; exact conductor and
all-twelve-lift coverage; complete congruence-model coverage; treatment of the
continuous basis parameters; independently proved finite integer fusion
bounds; exact solution and exclusion certificates for every branch; and raw
orbit coverage. Each is an independent **OPEN provider**, as specified below.
A candidate list may be delivered and checked before completeness is proved.
Neither that check nor a generic finite-list composition proves the missing
bounds, model completeness, continuous-parameter reduction or exclusions.

*Needs:* §§1.1–1.2 and 2.1 under their numerical contracts, together with the
new providers below. Section 2.2 applies only in its positive integral branch;
its categorical exclusions are not numerical providers for this target.
*Sources:* Ng–Rowell–Wen v2, Proposition II.1 (all items 1–10), Proposition
II.4 (all items 1–13), Definition II.5/(41), §III, §VI and Appendix G; the
restrictions of the public theorem and §3.2 remain explicit.

The rank-specific boundaries are:

| Rank | Original public-roadmap scope retained | New numerical completeness obligation |
| --- | --- | --- |
| r=1 | §3.1's normalized raw core statement is the single rank-one datum; the core exponent parameter need not be its exact order. | Full admissibility membership still requires every II.1/II.4 clause. The stronger FullAdmissible iff is obtained only after that verification and the exact-order adapter. |
| r=2 | §3.1's eight raw members retain dimension signs/spin embeddings; its numerical core-plus-integer-fusion-plus-balancing statement is independent of categorical realization. | Full membership of every retained member and Full→core/fusion/balancing must be proved. No `sorry` headline is treated as a proof receipt. |
| 3≤r≤11 | §3.2 gives numerical membership/inequivalence targets and a separate exhaustive direction with MTC realization and its listed categorical inputs. | For every such r, independently supply K_r, all twelve levels, complete rank-r model tuples, continuous gauge coverage, B_(r,branch), exact exclusions and L_r raw orbit coverage. T0–T7 remain OPEN at each rank; no categorical case exclusion is imported. |
| r=12 | §3.2 additionally assumes ExceptionalFree on all twelve lifts, besides the same realized/categorical restrictions. | T0–T7 cover every numerical branch, including n_α=5,7,14; neither MTC realization nor ExceptionalFree is added to the stronger target. |

A uniform theorem may discharge several ranks only if its quantified coverage
is proved. A completed r12 candidate check or a small-rank boundary does not
discharge any r3–11 provider. Conversely this extension does not weaken or
replace the existing r1/r2 numerical source statements. All implementation
claims remain source-only/UNRUN unless their own kernel receipts are supplied.

#### Complete carriers, branches and raw equivalence

FullAdmissible is the existing proposed NRWAdmissible ∧ LiftConditions contract of §1.2. Its implementation must retain every literal Proposition II.1(1–10) and II.4(1–13) clause and original quantifier, rather than substituting CoreConditions or a tested prefix. Exact embedding, twist order, nonzero dimensions, all-twelve lifted levels, indicator/Galois quantifiers and raw-relabel invariance remain explicit implementation and source-qualification gates. The raw equivalence remains simultaneous permutation fixing the distinguished unit; Galois conjugation, a new lift, arbitrary unitary basis changes and tensor decomposition do not enlarge that equivalence without a separate stated theorem. Reducible representations and repeated translation eigenvalues must be included in model/gauge coverage, and any tensor/direct-sum reduction must preserve the original admissibility and reconstruct every raw member.

#### Independent numerical providers and dependency order

All interfaces in this table are proposed and **OPEN**. The supplier column gives mathematical ownership; the existing roadmap retains its canonical scope.

| Target | Required provider and quantified conclusion | Direct supplier scope |
| --- | --- | --- |
| T0 — full source contract | Implement the original numerical carrier with literal II.1(1–10) and II.4(1–13) fields; prove the exact embedding/order/norm/indicator adapters and raw-relabel invariance. Record unresolved source quantifiers rather than defining a substitute. | §§1.1–1.2: literal numerical admissibility and raw relabeling. |
| T1 — finite conductor and twelve-level coverage | For every 1≤r≤12, supply finite K_r of exact raw conductors and finite twelve-level tuple set Levels_r, with a theorem that every rank-r FullAdmissible input has its actual N and entire `(n_α)_α` in those sets. A proved bound on N for each r (or a proved uniform bound over this rank range) is one sufficient route. Include every admissible branch with any n_α=5,7,14. | §2.1: conductor and the entire twelve-level family. |
| T2 — complete congruence models | For every r and covered n, supply finite exact irreducible models needed in dimensions ≤r; prove every constituent of every covered rank-r ρ_α is represented, with dimension-weighted multiplicities summing to r. Prove the applicable prime-power, CRT, tensor-product and symmetric-basis identifications. | §2.1: complete prime-power/CRT and congruence models. |
| T3 — continuous gauge coverage | For each r, every covered model tuple, every α:Fin12 and every possible distinguished unit-row choice u:Fin r in model coordinates, supply exact parameter spaces and maps to rank-r raw inputs covering every compatible unitary intertwiner/basis U. Keep all repeated t-eigenspace rotations, unit choices and normalization constraints; none is replaced by one chosen model unit. Establish any finite reduction of these parameters by an exact theorem, after the required independent bounds; a grid is not coverage. | §2.1 and exact raw-data reconstruction: compatible bases and unit choices. |
| T4 — finite integer fusion bounds | For each rank-r covered branch give explicit finite B_(r,branch) and prove `0≤N_ij^k≤B_(r,branch)` for every FullAdmissible raw input in that branch, for all i,j,k. Prove any needed D/height/separation bound independently. No positivity of the raw d_i is added. | §2.2 only where its hypotheses hold; independent numerical bounds otherwise. |
| T5 — exact branch solutions and exclusions | For every r, give complete bounded integer enumeration, exact reconstruction/solution coverage for S/θ/dual, and a contradiction certificate for every excluded rank-r branch. Certify all admissibility items, with a proved finite reduction of any universal source clauses. Every unresolved or unsearched branch remains OPEN. | Exact bounded enumeration and kernel-checkable branch certificates. |
| T6 — raw orbit coverage and inequivalence | For every r, supply entrywise exact Fin r permutation witnesses fixing 0; prove every accepted rank-r raw solution is covered by L_r and selected representatives are pairwise raw-inequivalent. Keep Galois/sign members separately unless a literal raw relabel witness exists. | Exact raw permutation action and independent orbit certificates. |
| T7 — finite-list iff | For every 1≤r≤12, combine the rank-r coverage proofs and member certificates into `FullAdmissible a ↔ ∃ b∈L_r, RawEquivalent a b`. Reverse direction uses certified membership and raw-relabel invariance; forward direction requires every earlier coverage/exclusion provider. | This section: assembly from all earlier numerical coverage providers. |

T1 is a genuinely stronger completeness obligation, not a declared consequence
of `N|n|12N`. A fixed cyclotomic field is infinite and does not itself bound
coefficient height. A normalized unitary matrix does not by itself bound the
raw scale D or ratios with a nonzero denominator approaching zero. T2 does
not dispose of T3; repeated eigenspaces have continuous basis parameters.
T4 cannot use an assumed finished L_r as its own bound proof.

The exact raw reconstruction in T5 must recover S, twists and dual. Fusion
coefficients, dimension types or a shorter key alone need a proved reconstruction
and coverage theorem; a bounded fusion-key list is not a raw-data list.
A continuous parameter component obstructs a finite raw list only if its
raw image contains infinitely many distinct RawEquivalent classes. Prove that
property before reporting such an obstruction. A central phase on U can leave
both conjugated generator matrices unchanged, and different U may give the
same raw datum or a single raw orbit. Parameter redundancy is not an infinite
numerical family. Retain every compatible parameter component until exact
image/orbit coverage is proved; do not discard it merely because it is continuous.

Proposed proof order: T0 → T1 → T2 → structural T3 parameterization;
that parameterization with independently proved dimension/height bounds → T4;
T3's parameter space and T4's fusion bounds → exact T5 solution/exclusion;
T5 → T6 → T7. The finite gauge reduction belongs to the exact solution stage;
the initial structural parameterization does not assume a finished finite list.
No unrestricted completeness or categorical case exclusion is an input to its
own proof. Appendix G is a source of exact candidate data for r≥3; T7 may require
additional rank-r numerical members if they survive the complete checks.
No assertion that Appendix G already supplies the unrestricted L_r is made.


#### Exact certificates and verification boundary

An exact candidate certificate must identify its raw input and complex
embedding, cyclotomic/algebraic coordinates, denominator nonzero witnesses,
exact N, D and phase, integer Verlinde witnesses, the complete twelve-lift
packet, and witnesses for every literal admissibility clause. A finite
indicator/Galois test requires its own theorem reducing the source universal
quantifiers; testing a prefix is insufficient.

Separate global certificates must identify the covered conductor/model/gauge
branches, bounds, enumeration coverage, exact exclusions and raw orbit cover.
An independent checker should have a kernel-proved contract of the form
`checkCandidate(cert)=true → FullAdmissible(cert.input)`; complete-list soundness
additionally consumes the global coverage certificates. Candidate checker
soundness alone does not prove global completeness. These are proposed
`checker_sound` interfaces, not existing declarations.

External computation may produce exact candidate, bound, exclusion and orbit certificates. Their consequences require kernel-proved checker_sound and kernel-checkable acceptance terms; native_decide is prohibited by TauCeti policy. A candidate check, a conditional composition theorem or a hosted build does not discharge numerical completeness. Before asserting finite raw-list feasibility, prove the finite reduction of raw equivalence classes: a continuous parameter space alone is not an obstruction, but infinitely many pairwise raw-inequivalent admissible images would be. Any such obstruction must be stated explicitly, without dropping branches or strengthening FullAdmissible.

## Ownership, references and credits

Mathlib supplies cyclotomic fields and finite matrices. This roadmap owns
numerical admissibility, raw equivalence, linear lifts and numerical
classification reductions under their stated hypotheses. BraidedFusionAndModularData
supplies the specific trace/Verlinde/Gauss/projective interfaces in one direction;
generic categorical theorems retain their existing owners.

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

Authorship: Jin-Cheng Guu, with sol 6.1 assistance for the original roadmap
campaign. Mathematical sources: the papers and textbook above.
