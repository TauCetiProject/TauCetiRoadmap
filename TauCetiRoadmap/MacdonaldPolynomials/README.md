# Roadmap: Macdonald polynomials and their Jack degeneration

**Summary.** Construct the two-parameter symmetric functions P_λ and Q_λ,
their commuting finite-variable difference operators, stable Cauchy kernel,
skew functions and specializations. Construct Jack functions independently of
DAHA, and compare their coefficients with the Macdonald degeneration. The
closed arm/leg evaluation and norm formulas, DAHA eigenfunctions and alcove-walk
formulas belong to DoubleAffineHeckePolynomialRepresentations, downstream of this roadmap.

## Conventions

Work first over F = Q(q,t), with q,t algebraically independent. Every specialization
is made only after proving regularity at the proposed parameter value. Partitions
are native `Nat.Partition` / `YoungDiagram` data, dominance compares partitions of
the same size, and finite-variable polynomials use `MvPolynomial (Fin N) F`.
The stable graded ring Λ_F, monomial and power-sum bases, specialization to N
variables and degreewise completion are supplied by SchurWeyl §§7.5–7.9 and
SymmetricFunctions §§1.1–1.5. These future stable carriers are not fabricated
as already implemented Lean declarations.

Set z_λ = ∏_r r^{m_r(λ)} m_r(λ)!. The deformed Hall form is bilinear, not
Hermitian: ⟨p_λ,p_μ⟩_{q,t} = δ_{λμ} z_λ ∏_i (1-q^{λ_i})/(1-t^{λ_i}).
P_λ is monic in m_λ and has only strictly dominance-lower terms; Q_λ=b_λP_λ,
where b_λ=⟨P_λ,P_λ⟩^{-1}. This definition does not assume the hook-product
formula. For 0<q,t<1 the real form is positive definite. The finite Cauchy-induced
form used to prove self-adjointness is distinguished from the stable Hall form
and from the DAHA constant-term form.

## Layer 1: finite operators and the stable orthogonal basis

### 1.1 Rational expressions preserve symmetric polynomials

For I⊆{1,…,N}, let τ_I substitute qx_i for x_i when i∈I. Define

`D_N^r = t^{r(r-1)/2} Σ_{|I|=r} (∏_{i∈I,j∉I} (t x_i-x_j)/(x_i-x_j)) τ_I`.

For 0≤r≤N prove cancellation of the apparent diagonal poles, preservation of
symmetry and degree, and the dominance-triangular expansion on m_λ. The diagonal
is `e_r(q^{λ_1}t^{N-1}, …, q^{λ_N})`. For r>N the empty sum is zero; D_N^0=id.
Use the alternant formula and the supplied Schur-to-monomial transition, rather
than evaluating the rational summands separately at x_i=x_j. (Macdonald VI.3,
(3.1)–(3.10), pp315–317.) *Needs:* SymmetricFunctions §§1.1–1.3;
SchurWeyl §§7.3–7.5, §7.9; native polynomial/fraction-field carriers.

### 1.2 Existence, dominance and compatibility

Prove the self-adjoint kernel identity of VI.3 (3.11)–(3.12), then construct the
unique monic dominance-triangular, Hall-orthogonal stable basis P_λ. Positivity
at 0<q,t<1 proves the rational Gram determinants are nonzero, but Gram–Schmidt
in an arbitrary linear extension alone does not prove dominance support: retain
the triangular difference-operator argument. Prove specialization to N variables
is zero for ℓ(λ)>N and is the simultaneous eigenfunction otherwise; prove the
D_N^r commute on symmetric polynomials. Stable orthogonality must be established
using the kernel/stability argument, not by silently equating the finite and
stable forms. (VI.3–4, (4.7)–(4.13), pp321–324.) *Needs:* §1.1;
SymmetricFunctions §1.5; SchurWeyl §7.5.

### Examples

P_(1)=p_1, P_(1,1)=e_2, and
`P_(2)=m_(2)+((1-t)(1+q)/(1-qt))m_(1,1)`.
For N=1, D_1^1 f(x)=f(qx). For N=2, D_2^2=t τ_{1,2}; in particular
D_2^2(1)=t. These detect the missing prefactor and reversed q-shift.

## Layer 2: Cauchy duality, skew functions and parameter specializations

### 2.1 Cauchy kernel and the q,t involution

Prove in the degreewise completion

`Σ_λ P_λ(X)Q_λ(Y)=exp(Σ_{r≥1} ((1-t^r)/(1-q^r))p_r(X)p_r(Y)/r)`.

The q-Pochhammer product is interpreted coefficientwise, not as an assumed
analytic infinite product. Define ω_{q,t}(p_r)=(-1)^{r-1}(1-q^r)/(1-t^r)p_r,
and prove ω_{q,t}P_λ(q,t)=Q_{λ'}(t,q). Prove simultaneous inversion
P_λ(q^{-1},t^{-1})=P_λ(q,t), using that the Hall form on degree d is scaled
by (t/q)^d. (VI.2, VI.4–5.) *Needs:* §1.2; SymmetricFunctions §§1.4–1.5,
§2.1; SchurWeyl §7.5 involution and grading.

### 2.2 Skew functions without a positivity claim

Define P_{λ/μ},Q_{λ/μ} by the adjoints of multiplication in the dual P,Q bases.
Prove alphabet-addition, skew Cauchy and branching identities, retaining the
normalizing b-factors. Structure coefficients are rational functions over F;
no assertion that they are ordinary Littlewood–Richardson integers is made.
(VI.7, (7.1)–(7.9).) *Needs:* §§1.2,2.1; SymmetricFunctions §2.1 adjoints,
SchurWeyl §7.7 coproduct.

### 2.3 Schur and Hall–Littlewood boundaries

Prove regularity and P_λ(X;q,q)=s_λ(X); at q=0 compare P,Q with the already
owned Hall–Littlewood functions, with the same monic normalization. The
Hall–Littlewood construction and finite-field Hall algebra formulas remain with
SmoothRepresentationsOfLocalGroups and HallAlgebraOfFiniteAbelianPGroups
(open #3344); this roadmap owns only the q=0 comparison. Prove the t=1
specialization P_λ=m_λ after establishing regularity. Do not substitute q=1
directly into the generic scalar-product formula. (VI.4, specializations;
III.2 for the consumed Hall–Littlewood normalization.) *Needs:* §1.2 and the
Hall–Littlewood supplier. General symmetric-polynomial generators, fundamental
theorem and binary forms remain with main SymmetricFunctions / open #4778.

## Layer 3: Jack functions and an algebraic degeneration

### 3.1 An independent Jack construction

Over Q(α) use ⟨p_λ,p_μ⟩_α=δ_{λμ}z_λα^{ℓ(λ)}. Construct the monic,
dominance-triangular orthogonal P_λ^(α) directly from the symmetric Jack
differential operators (the Sekiguchi family), proving their triangularity,
self-adjointness and stable compatibility. Do not define them by a limit whose
existence still depends on the downstream DAHA norm or Pieri theorem. Set
`J_λ^(α)=c_λ(α)P_λ^(α)`, with
`c_λ(α)=∏_{s∈λ}(α a(s)+l(s)+1)`; this is the integral normalization, not a
claim of coefficient positivity. For real α>0 prove regularity and positivity.
(Macdonald VI.3 Example3, VI.4 Examples2–3, pp319–320,326–327,
and VI.10, pp379–380; Stanley, *Some combinatorial properties of Jack
symmetric functions*, Theorem1.1, pp77–78, for the normalization statement.)
*Needs:* §1.1's dominance/alternant adapters; stable ring and Hall-form suppliers.

### 3.2 Degeneration as formal series

Substitute q=exp(αh),t=exp(h) in Q(α)((h)). Prove every coefficient of P_λ
has a finite h→0 limit and equals P_λ^(α), by comparison of the triangular
operator families and orthogonal forms. For power sums the ratio
(1-exp(rαh))/(1-exp(rh)) tends to α. Specify a degreewise formal limit;
neither a branch of t^α nor an analytic choice is required. Derive the α=1
Schur comparison and α=2 compatibility supplied to FiniteGelfandPairsAndZonalPolynomials.
(VI.10, (10.1)–(10.14), including the independent construction pointer on
p380.) *Needs:* §§1.2,3.1; formal-series coefficients. Unlike the textbook's
tableau/Pieri route, this operator-limit comparison does not use DAHA §3.2.

### Examples

`P_(2)^(α)=m_(2)+(2/(α+1))m_(1,1)`;
`J_(2)^(α)=p_1²+αp_2`, `J_(1,1)^(α)=p_1²-p_2`.
The denominators are regular at α=2 but may fail at negative rational α.

## Ownership and dependency order

Incoming: SchurWeyl and SymmetricFunctions; the q=0 comparison additionally
consumes the Hall–Littlewood owner. Outgoing: DAHA consumes §§1–2; finite
Gelfand/zonal functions consume §3. No theorem or example here uses either
consumer as a proof supplier. Closed principal evaluation, hook norm products,
DAHA nonsymmetric E-functions and Ram–Yip alcove walks are owned downstream.
Modified Macdonald positivity/Haiman's theorem is outside this first roadmap;
1995 conjectural statements are not presented as proved by the textbook.

## References

- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford,
  1995, Chapter VI §§1–5,7,10; VI.3 Example3 and VI.4 Examples2–3 for
  the independent Jack route. Printed pages315–327 and376–387 have been
  distinguished from PDF page numbers. The owner's copy and the second-edition
  cover/contents were inspected.
- R. P. Stanley, *Some combinatorial properties of Jack symmetric functions*,
  Advances in Mathematics 77 (1989), 76–115, Theorem1.1. Stanley explicitly
  cites the fundamental existence theorem rather than proving it there; its
  proof route here is the displayed Macdonald differential-operator exercises.

## Supplier baseline and native statements

Roadmap suppliers were read at main commit `ee5214c45779e73a3a2f136fbff00bdb3e4561f0`. The elaboration baseline is
different: TauCetiRoadmap `0898bafcac6cb467e8f9775b52a8e06bd8201d92`, TauCeti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`, Mathlib
`1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Lean 4.36.0-rc2.
An accepted roadmap target is not automatically an implemented declaration.
`Suggested.lean` gives actual definitions and statable goals on native carriers;
goals with `sorry` are specifications, not proved results. Elaboration is checked
on OD only, with the exact receipt recorded in the PR description.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. This supplements the owner's
roadmap campaign originally drafted with **sol 6.1**; this supplement was prepared
with AI assistance and checked against the textbooks and papers listed below.
The sol 6.1 credit describes the campaign's recorded drafting provenance; it is
not an assertion about the runtime model of every subsequent revision. Mathematical
results are attributed to the textbook and paper authors.
