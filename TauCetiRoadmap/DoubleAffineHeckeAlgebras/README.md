# Roadmap: type-A double affine Hecke algebras and Macdonald comparison

**Summary.** Construct generic GL_N DAHA, its Laurent polynomial representation
and PBW basis, commuting Y-operators, nonsymmetric eigenfunctions and their
symmetrization to the supplied Macdonald P-functions. Prove evaluation duality,
closed product formulas and the Ram–Yip expansion with explicit normalization.

## Conventions

The presentation, Y-commutation and PBW targets use a commutative base ring
with units q,t. The eigenfunction and product formulas use `K=ℚ(q,v)`,
q,v algebraically independent and `t=v²`. Finite T_i have eigenvalues t,-1;
Macdonald 2003 uses the normalized generator `U_i=v⁻¹T_i`, with
eigenvalues `v,-v⁻¹`. The supplied P-functions are base-changed along
`ℚ(q,t)→ℚ(q,v)`, `t↦v²`.
N≥2 for the cyclic T-presentation; N=1 is the quantum torus treated separately.
Weights are Z^N for GL_N. This roadmap does not claim all root data, unequal
parameters, roots of unity, positive-characteristic or analytic-unitary DAHA.

## Layer 1: presentation, polynomial action and PBW

### 1.1 The cyclic presentation

Start with AffineHeckePolynomialRepresentations' X,T generators and adjoin a unit π such that

`πX_iπ⁻¹=X_(i+1)` (i<N), `πX_Nπ^{-1}=q^{-1}X_1`,
`πT_iπ^{-1}=T_(i+1)` (i<N-1), `π²T_(N-1)π^{-2}=T_1`.

Construct the initial algebra and prove equivalence with the extended double
affine braid quotient. Retain GL_N's central lattice direction when adapting
Macdonald's root-data presentation. For N=2 the last relation is π²T_1=T_1π²;
do not silently interpret an empty cyclic list as imposing T_1=1.
(Macdonald2003 §§3.4–3.5,4.7; the cyclic GL_N translation is owned here.)
*Needs:* AffineHeckePolynomialRepresentations §§1.1–1.2, its normalization and lattice adapters.

### 1.2 Laurent polynomial representation and commuting Y's

Use the supplied Demazure–Lusztig T-action, and
`(πf)(x_1,…,x_N)=f(x_2,…,x_N,q^{-1}x_1)`.
Set `ω=π⁻¹`, and for prose indices 1≤i≤N define

`Y_i=t^{i-N} T_i⋯T_(N-1) ω T_1^{-1}⋯T_(i-1)^{-1}`.

The native `CyclicData` records the generator relations and `Y` the
normalized element. Prove `Y_commute`, distant commutation and `Y_i(1)=t^(1-i)`.
`Y_cross` checks `T_i⁻¹Y_iT_i⁻¹=t⁻¹Y_(i+1)` directly from the definition;
the nontrivial relation-dependent target is Y-commutation. Prove faithfulness and the actual PBW basis X^λT_wY^μ.
The powers of t are part of the convention, not optional scalar normalizations.
(Macdonald2003 §§4.6–4.7, especially (4.7.4)–(4.7.5), after the explicit
cyclic and lattice adapters.) *Needs:* §1.1; AffineHeckePolynomialRepresentations §1.3.

### Examples

For N=1, Yf(x)=f(qx) and YX=qXY. This GL_1 quantum torus is not root type A_1.
For N=2, `Y_1=t⁻¹T_1ω` and `Y_2=ωT_1⁻¹`; `Y_1(1)=1`, `Y_2(1)=t⁻¹`.
The operator `t^{r(N-1)}e_r(Y)` on symmetric polynomials equals D_N^r;
at N=2,r=2 its value on 1 is t. Rank-one root A_1 has a different lattice
and is compared only through a stated adapter, not by reusing the GL_1 example.

## Layer 2: nonsymmetric eigenfunctions and the symmetric comparison

### 2.1 Orders, intertwiners and E_a

For a,b∈Z^N of the same total degree, let w_a be the shortest permutation
with w_a(a^+)=a, where a^+ is decreasing. Define b≺a when b^+<a^+ in
dominance, or when b^+=a^+ and w_b>w_a in Bruhat order. Different total
degrees are incomparable. Prove the negative-weight/inverse-lattice adapter
to Macdonald2003 (2.7.5), whose source weights are -a; the finite-order direction
here is explicit rather than inferred from a name. Define

`l'_a(i)=#{j<i:a_j≥a_i}+#{j>i:a_j>a_i}`.

Construct the monic triangular eigenfunction E_a with
`Y_iE_a=q^{a_i}t^{-l'_a(i)}E_a`. Prove the rank-one and cyclic intertwiner
recurrences and uniqueness. Explicitly, if `a_i<a_(i+1)`, set
`y_j(a)=q^(a_j)t^(-l'_a(j))` and prove

`t E_(s_i a)=(T_i+(1-t)/(1-y_(i+1)(a)/y_i(a))) E_a`,
`E_(a_2,…,a_N,a_1+1)=q^(-a_1)x_N ω(E_a)`.

Prove the first denominator is nonzero for generic q,t; no positivity or
analytic convergence is assumed for these rational recurrences.
For a=0 the eigenvalues are `t^(1-i)`. At N=2,
`E_(0,1)=x_2`, `E_(1,0)=x_1+q(t-1)/(qt-1)x_2`; these fix the order,
the q-shift and the Y normalization simultaneously. The cyclic scalar and
source-order adapters remain owned proof obligations. (Macdonald2003 (2.7.5),
§§5.2,5.4,5.6.) *Needs:* §§1.1–1.2; native `CoxeterSystem.BruhatLE`
and its subword/lifting API; the affine-order and source-weight adapters
constructed here. The co-leg for compositions agrees with the diagram
co-leg on decreasing partitions.

### 2.2 Symmetrizers and P_λ

Prove the finite Hecke symmetrizer projects to symmetric Laurent polynomials,
consume `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` and
`parabolicEigenSum_q_mul_self`, and identify the normalized
symmetrization of E_λ with MacdonaldPolynomials §1.2's P_λ. Establish the
operator comparison `D_N^r=t^{r(N-1)}e_r(Y)` on the symmetric subspace before
using eigenvalue uniqueness. Shift negative dominant weights by a determinant
power, recording its q-eigenvalue. (Macdonald2003 §§5.3–5.5,5.7.)
Under `T_i=vU_i`, the native weighted sum is `Σ_w T_w` and its
quasi-idempotence scalar is `Σ_w t^ℓ(w)`, nonzero generically. Own the
symmetric-image and polynomial-eigenfunction comparison, rather than another
construction of the finite symmetrizer. *Needs:* §2.1; MacdonaldPolynomials
§§1.1–1.2; TypeAHeckeAlgebras symmetrizer and its native declarations.

## Layer 3: evaluation duality and product formulas

### 3.1 Anti-duality and normalized evaluation

Prove the anti-isomorphism `φ(X_i)=Y_i⁻¹, φ(Y_i)=X_i⁻¹, φ(T_i)=T_i`,
fixing q,t, by checking the defining relations. Construct the evaluation
pairing at `X_i=t^(i-1)` and prove its compatibility with φ. Derive normalized
evaluation symmetry in the inverse points `(q^{-μ_i}t^{i-1})_i`; translate,
using simultaneous q,t inversion from MacdonaldPolynomials §2.1 and homogeneity,
to the usual points `(q^{μ_i}t^{N-i})_i`. Explicitly, for partitions λ,μ of
length≤N and `x_ν=(q^(ν_i)t^(N-i))_i`,

`P_λ(x_μ)/P_λ(x_0)=P_μ(x_λ)/P_μ(x_0)`.

Prove the generic denominators nonzero before forming these ratios.
(Macdonald2003 §3.5,§4.7 duality,§5.3 evaluation; Macdonald1995 VI.6.)
*Needs:* §§1.2,2.2; MacdonaldPolynomials §2.1.

### 3.2 Principal evaluation, Pieri and stable Hall norms

With a,l the arm and leg lengths, `a'=j-1`, `l'=i-1` and `n(λ)=Σ_i(i-1)λ_i`,
prove

`P_λ(1,t,…,t^{N-1})=t^{n(λ)}∏_{s∈λ}(1-q^{a'(s)}t^{N-l'(s)})/(1-q^{a(s)}t^{l(s)+1})`.

Derive `e_r P_μ=Σ_λ ψ'_(λ/μ)P_λ`, summing over vertical r-strips, with
`ψ'_(λ/μ)=∏_(s∈C_(λ/μ)\R_(λ/μ)) b_λ(s)/b_μ(s)`, where C and R are,
respectively, the columns and rows intersecting λ\μ. The local ratio is
`b_λ(s)=(1-q^{a(s)}t^{l(s)+1})/(1-q^{a(s)+1}t^{l(s)})`, with the
convention b_λ(s)=1 outside λ. Use
the supplied stable Hall form and the q,t involution to prove

`⟨P_λ,P_λ⟩_(q,t)=H_λ`,
`H_λ=∏_(s∈λ)(1-q^(a(s)+1)t^l(s))/(1-q^a(s)t^(l(s)+1))`.

The proof uses the free-parameter evaluation
`ε_(u,t)(p_r)=(1-u^r)/(1-t^r)` and, for degree d,
`ε_(u,t)ω_(t,q)(f)=(-q)^(-d)ε_(u,q⁻¹)(f)`.
Apply this to `P_(λ')(t,q)` using the supplied involution and simultaneous
parameter inversion. With `Q_λ=b_λP_λ`, it gives
`b_λ ε_(u,t)P_λ(q,t)=(-q)^(-|λ|)ε_(u,q⁻¹)P_(λ')(t⁻¹,q⁻¹)`.
Substitute the proved evaluation product, compare rational functions in u,
and obtain `b_λ=H_λ⁻¹=∏_(s∈λ)b_λ(s)`, distinguishing the scalar
b_λ from each local factor b_λ(s). All divisions require generic nonzero witnesses.
This specifies the stable Hall-norm proof without an undefined nonsymmetric
form or an assumed finite/stable norm identification.

Macdonald 1995 VI.6 (6.11), reformulated as (6.11′), gives the principal
specialization; (6.17) is the free-u evaluation used above. Formula (6.19)
is the stable Hall b-factor and (6.24) is Pieri. The finite constant-term
norm of Macdonald 2003 is not an input to this proof. Sources: Macdonald
1995 VI.6, printed pp. 335–341; Macdonald 2003 §§5.3–5.5 for the finite
DAHA evaluation comparisons. *Needs:* §§2.2,3.1; MacdonaldPolynomials
§§1.2,2.1–2.2. These formulas are downstream of that roadmap's basis and
Jack construction.

### 3.3 Alcove walks

Work with the extended affine action on compositions generated by swaps
and `r(a)=(a_2,…,a_N,a_1+1)`. For a, choose the minimal-length element
`w_a=g s_(i_1)…s_(i_ℓ)` sending zero to a, with g of length zero; its
stabilizer coset is the finite symmetric group. Construct walks following
this word, beginning at the alcove of g. Use Ram–Yip’s periodic orientation
(2.20) in the source root coordinates: for a positive finite coroot γ,
the positive side of `H_(γ,j)` is `⟨x,γ⟩>j`, transported in parallel
from the wall through zero. A fold is positive when the walk remains on
that side, and negative on the other. Transport the root-coordinate map
with the GL_N adapter below; do not orient walls using composition labels.
Each step crosses its wall or folds on one of these specified sides.
The endpoint has translation weight `wt(p)` and finite direction `φ(p)`.

Set `U_i=v⁻¹T_i`, `Ŷ_i=v^(N-1)Y_i`, and use the reversed root sequence
`β_k=s_(i_ℓ)…s_(i_(k+1))(α_(i_k))`. For
`β_k=-γ_k+j_kδ`, define
`c_k=ev_0(Ŷ^(-β_k))=q^(j_k)t^⟨γ_k,ρ⟩`,
where `ρ_i=(N+1-2i)/2`; the root difference makes the t-exponent integral.
The affine-q and root-orientation comparison with the composition action
is a construction here and must be verified before applying this expression.
The parameter adapter to the source is `q_RY=q⁻¹`, `t_RY=t⁻¹`,
`v_RY=v⁻¹`, and `c_k^RY=c_k⁻¹`; retain the source fold signs. Prove
the corresponding polynomial-representation and Y/root-coordinate
intertwining, rather than identifying source generators by their names.
Indeed `v_RY⁻¹(1-t_RY)/(1-c_k^RY)=v⁻¹(1-t)c_k/(1-c_k)`,
whereas multiplying this by `c_k^RY` gives `v⁻¹(1-t)/(1-c_k)`.
For crossings the multiplier is one; positive and negative folds therefore
have respective multipliers
`v⁻¹(1-t)c_k/(1-c_k)` and `v⁻¹(1-t)/(1-c_k)`.
Prove nonzero denominators and the expansion

`E_a=C_a⁻¹Σ_p x^(wt(p))v^(-ℓ(φ(p))) ∏_(k∈f⁺(p)) v⁻¹(1-t)c_k/(1-c_k) ∏_(k∈f⁻(p)) v⁻¹(1-t)/(1-c_k)`.

Here `C_a` is the coefficient of `x^a` in the displayed finite sum; prove it
is the nonzero monomial `v^(-ℓ(m_a))` for the finite direction of the minimal
coset representative. This monic normalization is essential: Ram–Yip's
Theorem 3.1 has leading coefficient `t_RY^(ℓ(m_a)/2)`,
which becomes `v^(-ℓ(m_a))` under this parameter adapter. For a dominant λ,
the symmetric formula is explicitly
`P_λ=[m_λ](𝒮_tE_λ)⁻¹ Σ_w T_w(Σ_p weight(p)/C_λ)`,
where `𝒮_t=Σ_w T_w` and the notation means divide the whole polynomial
by its `m_λ` coefficient. Prove this coefficient is nonzero via §2.2.

The source assumes an irreducible finite-Weyl action, which the GL_N lattice
`ℤ^N` does not satisfy. Prove the extension here: project each weight to
`a°=a-(Σ_i a_i)/N·1` in the type-A weight space, retain its central degree,
and preserve the compatibility of that degree with the root-weight class
modulo N. Central translations cross no root walls but contribute the
corresponding determinant monomial and q-character. Prove the local
intertwiner expansion on this extended lattice directly, and show it descends
from the root-weight/central cover to the original Laurent ring. This avoids
applying an irreducible-root theorem to the unreduced GL_N action.

Check N=2 in the transported **source** fold signs. For a=(1,0),
`w_a=r s_0=s_1 r`, `c_1=qt` and `C_a=1`. The crossing ends at
translation (1,0) with finite direction id and contributes x₁. The
positive fold ends at r, with weight (0,1) and finite direction s₁;
its endpoint factor is v⁻¹ and its multiplier is
`v⁻¹(1-t)qt/(1-qt)`, so it contributes `q(1-t)/(1-qt)x₂`.
This is §2.1’s E-function.

For a=(2,0), `w_a=r²s_1s_0`, `(c_1,c_2)=(q²t,qt)` and `C_a=1`.
The four walks have the following weights after normalization:

| Steps | Endpoint | Weight; finite direction | Contribution |
|---|---|---|---|
| cross, cross | r²s₁s₀ | (2,0); id | x₁² |
| positive fold, cross | r²s₀ | (0,2); s₁ | q²(1-t)/(1-q²t) x₂² |
| cross, positive fold | r²s₁ | (1,1); s₁ | q(1-t)/(1-qt) x₁x₂ |
| positive fold, negative fold | r² | (1,1); id | q²(1-t)²/((1-q²t)(1-qt)) x₁x₂ |

The last two coefficients add to `q(1+q)(1-t)/(1-q²t)`. Thus the
walk sum gives `E_(2,0)=x₁²+q(1+q)(1-t)/(1-q²t)x₁x₂
+q²(1-t)/(1-q²t)x₂²`, also obtained independently by §2.1’s
cyclic and rank-one recurrences. Prove the coordinate/intertwiner adapter
and the general walk expansion; these low-rank identities are normalization
checks, not their proof. Also check determinant shifts and N=1’s separate torus. Source: Ram–Yip,
arXiv:0803.1146v1, Theorem 2.2 (intertwiner product), Theorem 3.1
(nonsymmetric sum), Theorem 3.4 (symmetric sum), and Remark 3.2
(nonmonic normalization). Yip's 2010 thesis, Chapter 2, is supplementary
exposition. *Needs:* §§1.1,2.1–2.2; the GL_N lattice, root orientation and
normalization adapters constructed in this subsection.

## Koornwinder comparison boundary

Sahi's six-parameter construction uses the nonreduced root datum
`(C_N∨,C_N)`. Its polynomial family connects the present type-A scope to
van Diejen's classical-root degeneration results, as cited in Sahi's
Introduction, pp. 267–268. The rank-one family recovers the Askey–Wilson
parameters. Transporting an algebra requires separate root/weight-lattice
and parameter maps; polynomial limits alone do not supply such an algebra
comparison or a statement for exceptional root data.

Ion–Sahi's uniform construction gives generic Hecke algebras indexed by
three families of double-affine diagrams (2017, Definition 11.1), with
root-system parameter specializations in Table 5. Theorem 11.3 identifies
the double-dot C_N family with a specialization of the triple-dot C_N
family. This is a diagram-dependent construction; it does not state that
all DAHAs are quotients of one fixed type-A algebra. Extended lattices and
the semisimple/central parts of reductive data retain their separate
comparisons (§§11.4–11.7). Such specializations require parameter-ring
forms before base change and localization at surviving denominators;
identifying independent parameters is not a map out of their full
rational-function field. These comparisons delimit the sources here;
the targets of this roadmap remain the GL_N family.

## Ownership and dependencies

Incoming: AffineHeckePolynomialRepresentations §§1.1–1.3 and MacdonaldPolynomials §§1–2.
Outgoing: later representation-theoretic Macdonald trace formulas may consume
this comparison, but quantum-group reconstruction is not a supplier here.
No finite Gelfand/zonal theorem is used. All-root-data and unequal-parameter
versions require new root/lattice adapters; they are not implied by this GL_N
family.

## References

- S. Sahi, *Nonsymmetric Koornwinder polynomials and duality*,
  Annals of Mathematics 150 (1999), 267–282, arXiv:q-alg/9710032v2,
  Introduction pp. 267–268 and §3 for the six-parameter DAHA.

- B. Ion and S. Sahi, *Double affine Hecke algebras and congruence groups*,
  arXiv:1506.06417v4 (2017), Introduction and §11, especially Definition 11.1,
  Theorem 11.3 and Table 5, printed pp. 71–76. The diagram/parameter
  comparisons are source boundaries, not additional all-root-data targets.

- I. G. Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials*, CUP 2003,
  §§3.4–3.5,4.6–4.7,5.2–5.8, printed pp. 45–48, 77–84, 97–136.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., 1995,
  VI.6, especially (6.11), (6.11′), (6.17)–(6.19) and (6.24).
- A. Ram and M. Yip, *A combinatorial formula for Macdonald polynomials*,
  arXiv:0803.1146v1 (2008); its normalization is
  translated by explicit inverse parameters and fold signs in §3.3.
- M. Yip, *Combinatorics of Macdonald Polynomials*, Wisconsin–Madison PhD
  dissertation, 2010, supplemental exposition, not the Ram–Yip paper.

## Native target signatures

The README specifies the constructions. `CyclicData`, `Y`, `Y_commute` and
`Y_cross` give the generator input and normalized Y targets on native algebras.
PBW needs the affine quotient and its transport from
AffineHeckePolynomialRepresentations §§1.1–1.2. The faithful action and E_a
need that supplier's Laurent action (§1.3). Symmetrization to P_λ, evaluation,
principal evaluation, Pieri and Hall norm need the P-basis and difference
operators planned by MacdonaldPolynomials §§1.1–1.2. The alcove sum needs
those E-functions and the walk/root-sequence carriers constructed in §3.3.
Goals marked `sorry` are unproved specifications.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. Original roadmap campaign:
**sol 6.1** assistance. Mathematical sources: **the textbooks and papers
cited in References**, with results attributed to their authors.
