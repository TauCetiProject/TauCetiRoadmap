# Roadmap: Macdonald polynomials and their Jack degeneration

**Summary.** Construct the two-parameter symmetric functions `P_λ` and `Q_λ`,
their commuting finite-variable difference operators, stable Cauchy kernel,
skew functions and specializations. Construct Jack functions independently of
DAHA, and compare their coefficients with the Macdonald degeneration. The
closed arm/leg evaluation and norm formulas, DAHA eigenfunctions and alcove-walk
formulas belong to DoubleAffineHeckeAlgebras, downstream of this roadmap.

## Conventions

Work first over `F = Q(q,t)`, with q,t algebraically independent. Every specialization
is made only after proving regularity at the proposed parameter value. Partitions
are native `Nat.Partition` / `YoungDiagram` data, dominance compares partitions of
the same size, and finite-variable polynomials use `MvPolynomial (Fin N) F`.
The stable graded ring `Λ_F`, monomial and power-sum bases, specialization to N
variables and degreewise completion are supplied by SchurWeyl §§7.5–7.9 and
SymmetricFunctions §§1.1–1.5. The stable P, Q, Cauchy and Jack constructions are targets here;
their ambient ring is the supplied stable symmetric-function ring.

Set `z_λ = ∏_r r^{m_r(λ)} m_r(λ)!`. The deformed Hall form is bilinear,
not Hermitian: `⟨p_λ,p_μ⟩_{q,t} = δ_{λμ} z_λ ∏_i (1-q^{λ_i})/(1-t^{λ_i})`.
`P_λ` is monic in `m_λ` and has only strictly dominance-lower terms;
`Q_λ = b_λ P_λ`, where `b_λ = ⟨P_λ,P_λ⟩_{q,t}^{-1}`.
This definition does not assume the hook-product
formula. For 0<q,t<1 the real form is positive definite. The finite Cauchy-induced
form used to prove self-adjointness is distinguished from the stable Hall form
and from the DAHA constant-term form.

## Layer 1: finite operators and the stable orthogonal basis

### 1.1 Rational expressions preserve symmetric polynomials

For I⊆{1,…,N}, let `τ_I` substitute `qx_i` for `x_i` when i∈I. Define

`D_N^r = t^{r(r-1)/2} Σ_{|I|=r} (∏_{i∈I,j∉I} (t x_i-x_j)/(x_i-x_j)) τ_I`.

For 0≤r≤N prove cancellation of the apparent diagonal poles, preservation of
symmetry and degree, and the dominance-triangular expansion on `m_λ`. The diagonal
is `e_r(q^{λ_1}t^{N-1}, …, q^{λ_N})`. For r>N the empty sum is zero; `D_N^0`=id.
Use the alternant formula and the supplied Schur-to-monomial transition, rather
than evaluating the rational summands separately at `x_i`=`x_j`. (Macdonald VI.3,
(3.1)–(3.10), pp315–317.) The native names are `coordinate`, `shift`,
`coefficient`, `difference` and `difference_preserves` on `PolynomialSpace` / `RatFun`.
Prove also that every coefficient of `D_N^r` `m_λ` lies in ℤ[q,t]. Thus pole
cancellation specializes to every q,t in every field; after generic
commutation in §1.2, polynomial identities extend commutation to the same
generality. *Needs:* SymmetricFunctions §§1.1–1.3;
SchurWeyl §§7.3–7.5, §7.9; native polynomial/fraction-field carriers.

### 1.2 Existence, dominance and compatibility

Prove the self-adjoint kernel identity of VI.3 (3.11)–(3.12), then construct the
unique monic dominance-triangular, Hall-orthogonal stable basis `P_λ`. Positivity
at 0<q,t<1 proves the rational Gram determinants are nonzero, but Gram–Schmidt
in an arbitrary linear extension alone does not prove dominance support: retain
the triangular difference-operator argument. Prove specialization to N variables
is zero for ℓ(λ)>N and is the simultaneous eigenfunction otherwise; prove the
`D_N^r` commute on symmetric polynomials. Stable orthogonality must be established
using the kernel/stability argument, not by silently equating the finite and
stable forms. The finite target is `exists_unique_macdonald`: over a field with
algebraically independent q,t over ℚ and ℓ(λ)≤N, there is a unique monic
dominance-triangular joint eigenpolynomial. Its coefficients use native
`MvPolynomial.msymm` and `Nat.Partition.Dominates`; it does not assume the
stable ring. The commuting target is `difference_commutes`.
(VI.3–4, (4.7)–(4.13), pp321–324 for construction and duality;
VI.4 (4.15)–(4.16), pp324–325 for joint eigenvalues and commutation.) *Needs:* §1.1;
SymmetricFunctions §1.5; SchurWeyl §7.5.

### Examples

`P_(1)=p_1`, `P_(1,1)=e_2`, and
`P_(2)=m_(2)+((1-t)(1+q)/(1-qt))m_(1,1)`.
For N=1, `D_1^1 f(x)=f(qx)`. For N=2, `D_2^2=t τ_{1,2}`; in particular
`D_2^2(1)=t`. Also `D_2^1(x_1+x_2)=(qt+1)(x_1+x_2)`;
replacing the numerator by `(x_i-tx_j)` would instead give `(q+t)(x_1+x_2)`.
These check the prefactor, q-shift and numerator orientation.

## Layer 2: Cauchy duality, skew functions and parameter specializations

### 2.1 Cauchy kernel and the q,t involution

Prove in the degreewise completion

`Σ_λ P_λ(X)Q_λ(Y)=exp(Σ_{r≥1} ((1-t^r)/(1-q^r))p_r(X)p_r(Y)/r)`.

Define the kernel by this exponential in the degreewise completion.
Its q-Pochhammer product representation requires a further q-adic completion
(for example embedding ℚ(q,t) in ℚ(t)((q))); it is not an infinite
coefficient sum in ℚ(q,t). Define
`ω_{q,t}(p_r)=(-1)^{r-1}(1-q^r)/(1-t^r)p_r`,
and prove `ω_{q,t}P_λ(q,t)=Q_{λ'}(t,q)`. Prove simultaneous inversion
`P_λ(q^{-1},t^{-1})=P_λ(q,t)`, using that the Hall form on degree d is scaled
by `(t/q)^d`. (VI.2, VI.4–5.) *Needs:* §1.2; SymmetricFunctions §§1.4–1.5,
§2.1; SchurWeyl §7.5 involution and grading.

### 2.2 Skew functions without a positivity claim

Define `P_{λ/μ}`,`Q_{λ/μ}` by the adjoints of multiplication in the dual P,Q bases.
Prove alphabet-addition, skew Cauchy and branching identities, retaining the
normalizing b-factors. Structure coefficients are rational functions over F;
no assertion that they are ordinary Littlewood–Richardson integers is made.
(VI.7, (7.1)–(7.9).) *Needs:* §§1.2,2.1; SymmetricFunctions §2.1 adjoints,
SchurWeyl §7.7 coproduct.

### 2.3 Schur and Hall–Littlewood boundaries

Prove regularity and `P_λ(X;q,q)=s_λ(X)`. For `ℓ(λ)≤N`, prove the finite-variable
comparison `P_λ(x_1,…,x_N;0,t)=P_λ^HL(x_1,…,x_N;t)` with the monic polynomial
of SmoothRepresentationsOfLocalGroups §SR.4.3, whose symmetrized expression
uses its normalizer `v_λ(t)`. This supplier constructs the finite P-polynomial;
it supplies neither a stable Hall–Littlewood ring nor a Q-polynomial.

The finite Q-comparison belongs here: prove regularity at q=0 of this
roadmap's normalization and
`Q_λ(x_1,…,x_N;0,t)=b_λ(0,t) P_λ^HL(x_1,…,x_N;t)`, computing `b_λ(0,t)` from
this roadmap's specialized Hall form. Do not assume a supplied Hall–Littlewood
Q or the closed hook-product value of b: its closed value is downstream in
DoubleAffineHeckeAlgebras §3.2. HallAlgebraOfFiniteAbelianPGroups does not
supply a Hall-algebra/Hall–Littlewood comparison for these functions.

Prove the regular t=1 specialization `P_λ(X;q,1)=m_λ(X)` using the operator
comparison. The generic scalar form has poles at t=1 and degenerates at q=1;
regular polynomial limits require separate proofs at these boundaries.
(Macdonald VI.4 (4.14), printed p324; Chapter III (2.1), (2.6), (4.9) for
consumed finite Hall–Littlewood normalization.) *Needs:* §1.2;
SmoothRepresentationsOfLocalGroups §SR.4.3, and this roadmap's Hall form.
General symmetric-polynomial generators and binary forms remain with
SymmetricFunctions and SymmetricPolynomialsAndBinaryForms.

## Layer 3: Jack functions and an algebraic degeneration

### 3.1 An independent Jack construction

Over `Q(α)` use `⟨p_λ,p_μ⟩_α = δ_{λμ} z_λ α^{ℓ(λ)}`. Construct the monic,
dominance-triangular orthogonal `P_λ^(α)` directly from the symmetric Jack
differential operators (the Sekiguchi family), proving their triangularity,
self-adjointness and stable compatibility. Do not define them by a limit whose
existence still depends on the downstream DAHA norm or Pieri theorem. Set
`J_λ^(α)=c_λ(α)P_λ^(α)`, with
`c_λ(α)=∏_{s∈λ}(α a(s)+l(s)+1)`; this is the integral normalization, not a
claim of coefficient positivity. For real α>0 prove that coefficients of `P_λ^(α)` have no poles
and that the α-Hall form is positive definite.
(Macdonald VI.3 Example3, VI.4 Examples2–3, pp319–320,326–327,
and VI.10, pp379–380; Stanley, *Some combinatorial properties of Jack
symmetric functions*, Theorem1.1, printed pp77–78 for the normalization by
the coefficient n! of `m_(1^n)`; Theorem5.6, printed p97 for the leading
coefficient `c_λ(α)` and hence `J_λ^(α)=c_λ(α)P_λ^(α)`.)
*Needs:* §1.1's dominance/alternant adapters; SchurWeyl §§7.5,7.9 for
the stable ring and power-sum presentation over ℚ(α); the α-Hall form is
defined in this subsection.

### 3.2 Degeneration as formal series

Substitute `q=exp(αh), t=exp(h)` in `Q(α)((h))`. Prove every coefficient of `P_λ`
has a finite h→0 limit and equals `P_λ^(α)`, by comparison of the triangular
operator families and orthogonal forms. For power sums the ratio
(1-exp(rαh))/(1-exp(rh)) tends to α. Specify a degreewise formal limit;
neither a branch of `t^α` nor an analytic choice is required. Derive the α=1
Schur comparison and α=2 compatibility supplied to FiniteGelfandPairsAndZonalPolynomials.
(VI.10, (10.1)–(10.14), including the independent construction pointer on
p380.) *Needs:* §§1.2,3.1; SchurWeyl §7.5 for the stable Schur basis; Mathlib `PowerSeries` and `LaurentSeries` for the
formal-series coefficients. Unlike the textbook's
tableau/Pieri route, this operator-limit comparison does not use DoubleAffineHeckeAlgebras §3.2.

### Examples

`P_(2)^(α)=m_(2)+(2/(α+1))m_(1,1)`;
`J_(2)^(α)=p_1²+αp_2`, `J_(1,1)^(α)=p_1²-p_2`.
The denominators are regular at α=2 but may fail at negative rational α.

## Ownership and dependency order

Incoming: SchurWeyl and SymmetricFunctions; the q=0 comparison additionally
consumes the Hall–Littlewood owner. Outgoing: DoubleAffineHeckeAlgebras consumes §§1–2; finite
Gelfand/zonal functions consume §3. No theorem or example here uses either
consumer as a proof supplier. Closed principal evaluation, hook norm products,
DAHA nonsymmetric E-functions and Ram–Yip alcove walks are owned downstream.
Modified Macdonald positivity/Haiman's theorem is outside this first roadmap;
1995 conjectural statements are not presented as proved by the textbook.

## References

- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford,
  1995, Chapter VI §§1–5,7,10; VI.3 Example3 and VI.4 Examples2–3 for
  the independent Jack route. Printed pages315–327 and376–387;
  VI.4 (4.15)–(4.16), pp324–325 for commutation.
- R. P. Stanley, *Some combinatorial properties of Jack symmetric functions*,
  Advances in Mathematics 77 (1989), 76–115, Theorem1.1 (pp77–78) and
  Theorem5.6 (p97). Stanley explicitly
  cites the fundamental existence theorem rather than proving it there; its
  proof route here is the displayed Macdonald differential-operator exercises.

## Native statements

`PolynomialSpace` and `RatFun` are the finite native carriers. The README's
operator targets correspond to `difference_preserves` and `difference_commutes`;
§1.2 corresponds to `exists_unique_macdonald`. The stable P, Q, Cauchy and Jack
constructions belong to this roadmap but need the stable ring supplied by
SchurWeyl §7.5; they are not implemented declarations at the pins.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**.
Original drafting assistance: **sol 6.1**.
Mathematical sources: **the cited textbooks and papers**.
