# Roadmap: Macdonald operators and parking-function shuffle identities

Construct the modified Macdonald basis and its diagonal operator on the existing
stable symmetric-function ring, then prove the compositional shuffle theorem
and its ordinary parking-function specialization. The proof is the combinatorial
operator route of Carlsson–Mellit, with the required primary operator inputs.
The HHL formula for an individual modified Macdonald polynomial is a different
statement; a parking sum here describes a diagonal operator applied to a
creation-operator expression, not an individual basis polynomial.

## Foundations and ownership

| Input | Existing owner consumed |
| --- | --- |
| Stable ring, Schur basis, elementary/complete/power sums, Hall form | RepresentationTheory/SchurWeyl §7.5 |
| Stable monomial basis and completion | SymmetricFunctions §§1.1,1.4 |
| Rational power-sum presentation and algebra-map extensionality | RepresentationTheory/SchurWeyl §7.5 |
| Complete/elementary identities and degreewise exponential | SymmetricFunctions §§1.4,4.3–4.5, with the explicit substitutions below |
| Integral Macdonald form J and its hook factor | DAHAQuantumInvariants §1.2; only the definition is consumed, read over F; the hook factor is proved nonzero here |
| QSym and fundamental functions | SymmetricFunctions §§5.1–5.3 |
| Stable monic Macdonald P, skew/Cauchy and parameter involution | MacdonaldPolynomials §§1.2,2.1–2.2 |
| Closed Macdonald Pieri and stable Hall norm | DoubleAffineHeckeAlgebras §3.2 |
| Compositions, finite functions, permutations, multivariate polynomials | Mathlib |

Use the same graded ring Λ over F=Q(q,t), with algebraically independent q,t,
and its finite-alphabet specializations. The DAHA §3.2 formulas are stated
over Q(q,v), with t=v². Prove the injective base change Q(q,t)→Q(q,v);
the Pieri coefficients ψ′ and hook norm b_λ lie in Q(q,t), so their formulas
descend to F. Do not rebuild generic symmetric
functions, QSym, Hopf theory, or affine Hecke/DAHA foundations. Construct the
specialized Dyck-path operators here. The construction suppliers are MacdonaldPolynomials and
DoubleAffineHeckeAlgebras, one-way; their existing
Macdonald-to-DAHA merge order is retained. DAHAQuantumInvariants §1.2
supplies the integral-form definition; its knot and geometric-operator
comparisons are not inputs to this theorem. The modified Htilde basis and
its explicit alphabet adapter are owned here; the modified-Macdonald adapter
mentioned in DAHAQuantumInvariants §3.2 does not define this basis.

## Conventions

Write n(μ)=Σ_i(i−1)μ_i. Use J_μ of DAHAQuantumInvariants §1.2;
its h_μ is written c_μ here. Consume only J_μ=c_μP_μ, read over F,
not its polynomial-integrality theorem. Prove c_μ≠0 in F here: each factor
1−q^a t^(l+1) is nonzero because l+1≥1 and q,t are algebraically
independent; their finite product is nonzero. Define the modified basis by

`Htilde_μ[X;q,t]=t^n(μ) J_μ[X/(1−t⁻¹);q,t⁻¹]`.

Prove this is a basis from the supplied P basis, nonzero hook factors and the
invertible power-sum alphabet substitution. Defining this basis over F does
not require polynomial integrality or Haiman positivity.

**Exact meaning of brackets.** Use SchurWeyl §7.5's rational presentation
Λ_F≃F[p₁,p₂,…], with deg p_k=k for k≥1. Every bracket here is the
unique F-algebra map defined by its displayed images of these generators;
coefficients of the outer symmetric function are fixed. No λ-ring structure
on F or F[z^(±1)] is assumed. Use these images:

| Alphabet | Image of p_k, k≥1 |
| --- | --- |
| X/(1−t⁻¹) | p_k/(1−t^(−k)) |
| X/(q−1) | p_k/(q^k−1) |
| X+(q⁻¹−1)/z | p_k+(q^(−k)−1)z^(−k) |
| X−(q−1)/z | p_k−(q^k−1)z^(−k) |
| X+M/z | p_k+(1−q^k)(1−t^k)z^(−k) |
| X−Mtilde/z | p_k−(1−q^(−k))(1−t^(−k))z^(−k) |
| −X | −p_k |
| zX; −zX | z^k p_k; −z^k p_k |

Here M=(1−q)(1−t) and Mtilde=(1−q⁻¹)(1−t⁻¹). For every other
finite alphabet expression, a letter q^a t^b y^γ z^δ contributes
q^(ak)t^(bk)y^(kγ)z^(kδ); alphabet addition/subtraction adds/subtracts
these contributions, and alphabet products multiply them. A formal
geometric alphabet 1/(1−u), for a monomial u, contributes 1/(1−u^k)
where that denominator is a unit in the specified target. An integer
multiplicity is kept as a multiplicity, not raised to the k-th power.
For instance p_k[X+y_i]=p_k+y_i^k. The targets for operator substitutions
are Λ_F[y₁,…,y_l,z^(±1)], or the explicitly localized/degreewise-completed
rings needed by the displayed denominator or exponential. In particular,
1−t^(−k) and q^k−1 are nonzero in F; the inverse modified-basis
substitution sends p_k to (1−t^(−k))p_k.

Prove existence, uniqueness, composition and finite-alphabet compatibility
from that polynomial presentation. Extend each map degreewise to the
completion only where the required coefficient is a finite sum. The
coefficient inversion q↦q⁻¹,t↦t⁻¹ is a separate semilinear operation;
the t-only inversion in J_μ[⋯;q,t⁻¹] fixes q and is distinct from it.
It does not change the rule that a bracket fixes the outer F coefficients.
Exp[zX]=Σ_m z^m h_m[X] and Exp[−zX]=Σ_m(−z)^m e_m[X].
These complete/elementary identities use SymmetricFunctions, with the
explicit generator maps above. GHT Introduction (I.1), printed pp. 1–2,
and Carlsson–Mellit §2.1, p. 3, give this power-sum interpretation over
Q(q,t). GHT §1 (1.8), printed p. 9, instead defines D_k and D_k*;
its following displayed substitution explains their power-sum reading.

Prove the modified-basis transpose/parameter identity
`Htilde_μ[X;q,t]=Htilde_(μ′)[X;t,q]`. Transport the supplied P/Q duality
through both integral hook factors c_μ and c′_μ, and the invertible plethystic
change of alphabet; the rational-basis definition alone is not this theorem.
*Needs:* MacdonaldPolynomials §2.1 and DoubleAffineHeckeAlgebras §3.2,
with the injective coefficient descent above.

Use the usual
unsigned operator `nabla_0 Htilde_μ=q^n(μ')t^n(μ) Htilde_μ`.

For direct comparison with Carlsson–Mellit (CM), put
`nabla_CM=(-1)^n nabla_0` on degree n and

`C_r^CM F=-q^(1−r)[z^r] F[X+(q⁻¹−1)/z] Exp[zX]`.

Here Exp[A]=Σ_m h_m[A], evaluated in the degreewise completion.
`C_r^CM=(-1)^r C_r^HMZ` for the conventional Haglund–Morse–Zabrocki
operators. Negative-alphabet plethysm F[−X] sends p_i to −p_i; it is not
coordinate negation. On degree n it equals (-1)^n times the standard
Schur-transpose involution. The coefficient bar inverts q,t. Keep these three
operations distinct throughout the semilinear proof.

For α=(α₁,…,α_l), define
`C_α^CM=C_(α₁)^CM ∘ … ∘ C_(α_l)^CM`, so the rightmost operator acts
on 1 first. Read the original touch parts from the lower left to the upper
right. Define `D_α` to be the sum of `t^area q^dinv X^w` over precisely
those original paths with touch composition α and their decreasing-label
parking words. For the empty composition the sole empty path/word gives 1.
The transformed touch statistic of CM §2.4 must be transported to this
definition; it does not reverse α. CM §2.1 and HMZ §3 define this C order;
HMZ applies its B family in the opposite order.

## Layer 1: finite parking carriers and stable characteristic functions

### 1.1 Dyck paths, attacks and touch compositions

Encode a path from (0,0) to (n,n) above the diagonal by its area sequence
(a₁,…,a_n), with a₁=0 and 0≤a_(j+1)≤a_j+1. Prove the reconstruction
bijection with Mathlib `DyckWord` of semilength n, identifying North/East
with its U/D steps and prefix condition; own only this area-sequence adapter.
Prove the coarea x_j=j−a_j and area=Σ_j a_j.
The zero positions split n into the touch composition, including the empty
composition at n=0. Consume Mathlib compositions; own this path adapter.

Use CM's decreasing word labels: w_j>w_(j+1) when x_j=x_(j+1).
Ordered attack pairs are j<j' with a_j=a_j', or j'<j with a_j'=a_j+1;
dinv counts those attacks with w_j>w_j'. Labels may repeat outside the
strict vertical condition. Work first with labels in {1,…,m}; the generating
polynomial is the finite sum of t^area q^dinv ∏_j X_(w_j).
Prove its specialization at X_(m+1)=0 equals the m-letter polynomial and its
homogeneous degree is n. The sequence defines a bounded-degree stable
power series; symmetry gives its comparison with the supplied Λ carrier.
A finite-alphabet label reversal and the symmetry/stability comparison
convert to conventional increasing vertical labels; do not reverse the
unbounded positive integers without defining a map.

Sources: CM §2.2, pp. 4–5. The native `DyckArea`, `wordParking`, `attack`,
`area`, `wordDinv` and `parkingPolynomial` use these finite carriers.
The native `parkingPolynomial_isSymmetric`, `parkingPolynomial_one`,
`parkingPolynomial_two` and `parkingPolynomial_qt_symm` are unproved
targets. The first is characteristic-function symmetry, the next two are
finite convention checks, and the last is Layer 3’s q,t-symmetry consequence.
They do not state the full operator shuffle theorem.

### 1.2 Dyck-attack characteristic functions

Construct the characteristic functions of complete paths from CM §3.
The restricted partial-path word sums and their normalization are defined
in §2.1a.
Prove adjacent-variable symmetry by restricting a word sum to the positions
of two adjacent labels and fixing every other label. Their outside attack
contribution is constant. For the resulting interval-closed attack set R,
choose a maximal edge (a,b) and put R'=R\{(a,b)}, S=[k]\{a,b}.
Prove the finite two-letter recurrence

`χ(R,k)−χ(R',k)=(q−1)q^(b−a−1) X₁X₂ χ(R'_S,k−2)`.

The q power comes from the b−a−1 intermediate positions, independently of
their two labels. The displayed recurrence in CM p. 11 omits this factor;
its preceding inversion count gives the corrected exponent. Induct on the
number of edges, with the empty-edge product as base. This proves symmetry
without importing general LLT theory. Prove coefficientwise stability.
Consume QSym only for its existing fundamental
basis; own the standardization and inverse-descent adapter when using it.
No general LLT family, Schur positivity or k-Schur theory is silently supplied.

For corner weights, construct χ(π,wt) by CM (3.4). Prove (3.6) by splitting
words according to w_i>w_j at the chosen corner. Recursion on the number of
weights different from 1 gives symmetry; flipping the selected corner makes
its weight 1 and creates no new nonunit weight. In F the denominator q−1
is a unit. Use the finite word sum for q=1; do not specialize the rational
recursion before clearing denominators. The zero-corner choice is exactly
the transported parking condition, not the unrestricted χ(π,1).

Own the Dyck-word standardization/inverse-descent comparison in (3.2), and
the super-alphabet adapter needed for Propositions 3.4–3.5. Consume the supplied
Gessel expansion, Schur/Pieri and plethysm; extend only these characteristic
functions to finite positive/negative alphabets. HHL arXiv:math/0409538v1
Proposition 4.2 (p. 9) has its proof input in HHLRU arXiv:math/0310424v2,
Proposition 2.4.2/Corollary 2.4.3 (pp. 5–6): standardize super tableaux with
opposite tie rules for negative labels, then extend linearly from the Schur
basis. For the cancellation, specify the smallest repeated attacking absolute
label, the last participating endpoint v, and the last u attacking v; flip
u's sign. Prove that this choice is invariant, changes p+inv by zero and
changes sign, with nonattacking words as its fixed points. This is the
specific HHL Lemma 5.1/CM p. 13 adapter, not an assumption of a new QSym API.

Construct the §2.4 bijection from (area,dinv) to (bounce,area') and its lift
to words. Prove the weight, monomial and touch-composition comparisons
of Propositions 2.2–2.4, retaining the source's transformed touch statistic.
Complete the size-inductive inverse suggested in Remark 2.3; its proof sketch
is not itself an already-implemented bijection.
The operator proof after §2.4 uses the transformed model; it must be
transported back to the original parking definition before the endpoint.

*Needs:* §1.1 and the existing completion/QSym foundations;
SymmetricFunctions §§2.2,5.1,5.3 and SchurWeyl §7.5 for the supplied
skew Schur, Gessel and Pieri inputs. Sources: CM §§2.4–3, Propositions 3.2,
3.5,3.7; HHL §§4–5 and HHLRU §2.4.

## Layer 2: the specialized operator representation

### 2.1 Creation, raising and lowering operators

Construct B_r^CM from
`[z^r] F[X−(q−1)/z] Exp[−zX]`, and C_r^CM as above, with their
finite coefficient formulas and degree shift r. Use V_k=Λ[y₁,…,y_k].
Construct T_i, d_+:V_k→V_(k+1) and d_-:V_k→V_(k−1) by CM
(4.1)–(4.2); prove divided-difference polynomial cancellation and all
coefficient-extraction bounds. No operator acts on an undefined completion.
The Δ/Δ* numerators vanish at equal variables, proving divisibility before
forming a polynomial operator. For d_-, a y_k^r coefficient contributes
−h_(r+1)[−X]; only finitely many nonnegative r occur. Prove both the
ordinary-degree shifts and the path grading G=2D+k on a degree-D element
of V_k: T_i has degree 0, multiplication by y_i degree 2, and d_± degree 1.
This gives finite pieces and bounds for all normal-form inductions.

Prove the Dyck path algebra relations of Definition 5.1 with
`(T_i−1)(T_i+q)=0`; construct its action and the normal-form isomorphism
Ae₀≃⊕_k V_k of Theorem 5.2, via Lemmas 5.3–5.6. State every relation at
its source/target vertex: y_i commutes with d_- for 1≤i<k, while
T_i commutes with d_- only for 1≤i<k−1.
Own the finite normal-form spanning reduction and decreasing-tail
straightening; lexicographic improvement terminates inside each fixed path
grade, not by an unbounded lexicographic assertion.

For independence, the images are (−1)^m y^a B_λ^CM(1), with λ a partition.
Establish this specialized creation basis before using it. CM p. 30 identifies
it with a normalized Hall–Littlewood basis. An alternative elementary route
is to form its finite degree-n matrix in the supplied elementary basis:
the B products have polynomial coefficients in q, and at q=1 the creation
rule gives B_r^CM F=(−1)^r e_r F. Thus this matrix specializes to a signed
identity and has nonzero determinant over Q(q,t). Only this finite creation
matrix is specialized at q=1, not the path algebra's q−1 denominators.
The straightening and d_-^2 relation use HMZ Proposition 3.2/Corollary 3.4;
prove the conversion from their B,C normalizations. HMZ Proposition 3.5
requires m+n>0; in particular B₀C_m=qC_mB₀ is used only for m>0.

*Needs:* §1.2 and the supplied Λ/plethysm/finite polynomial APIs.
Sources: CM §§4–5; HMZ arXiv:1008.0828v2 §3.

### 2.1a Normalized partial characteristic functions and step transport

For a partial path π∈D_k and special-label order σ, define the restricted
word characteristic χ′_σ of CM (4.3), then the normalized element of V_k
by (4.5):

`χ_σ(π)[X]=(q−1)^|π| χ′_σ(π)[X/(q−1)]/(y₁⋯y_k)`,
`χ_k(π)=χ_Id_k(π)`.

Prove that the y product divides the restricted sum, so this is polynomial
in y, and that χ₀(π)=χ(π). Prove both identities of (4.6):
`χ_(k+1)(Eπ)=d_+χ_k(π)` and `χ_(k−1)(Nπ)=d_-χ_k(π)`
(the latter only for k≥1), with the exact special-label swap rule of
Proposition 4.8: for special m, when m+1 is nonspecial or
σ⁻¹(m)<σ⁻¹(m+1), χ′_(τ_mσ)=Δ_(z_m,z_(m+1))χ′_σ.
Transport that rule through the normalization, keeping Δ distinct from T.
For complete paths obtain Theorem 4.4’s operator word, indexed by the
East/North steps from lower left to upper right and applied rightmost first.
For the zero-corner characteristic obtain Corollary 4.6: each corner is
replaced by `(q−1)⁻¹[d_-,d_+]`, with ordinary d_- and d_+ at the other
North and East steps. Prove this corner rule using §1.2’s weighted identity.

*Needs:* §§1.2,2.1. Sources: CM §§4.2–4.5, (4.3)–(4.6),
Theorem 4.4, Corollary 4.6 and Proposition 4.8.

### 2.2 Well-founded partial-path recursion

For a composition α of length k, construct N_α∈V_k by CM (4.17):
N_empty=1, N_(1,α)=d_+N_α; for a>1 use its commutator formula summing
compositions β of a−1 and applying lowering powers to N_(α,β).
Every recursive input has total size |(a,α)|−1. Prove termination and
uniqueness by total-size induction even though its number of parts changes.
Prove D_α=d_-^k N_α, including the weight/touch transport of §1.2.

*Needs:* §§1.2,2.1,2.1a. Source: CM Theorem 4.11, pp. 24–25;
§2.1a supplies the partial-characteristic and corner theorems needed to
identify the recursion with the actual parking sum.

### 2.3 Conjugate action and semilinear involution

Construct d_+^* by CM (6.2), cyclically shifting the added y variable with
its specified t factor. Prove Theorem 6.1 and the relations of (6.3), then
the enlarged path-algebra action of Theorem 7.3. Formalize its cyclic kernel
as the left submodule J of Atilde e₀ generated by
`(d_+^* d_+^m−d_+^(m+1))e₀`, m≥0, and prove
`V_*≅Atilde e₀/J` as left modules. The source's word "ideal" must not be
implemented as a two-sided annihilator of the whole representation:
`(d_+^*−d_+)(e_1[X])=(q−1)(t−1)y₁` on V₀, applied to the
symmetric function e_1 rather than a vertex idempotent; the same difference
kills 1.
Use the bounded path grading and Lemma 5.6 for the cyclic-kernel proof.
Show J is preserved by the generator-swapping semilinear involution:
modulo J, `(d_+^*)^m e₀=d_+^m e₀`; this also kills the swapped generators.
The quotient is a cyclic left module. Establish the anti-linear
q,t-inverting involution of
Theorem 7.4, including N(1)=1, N d_-=d_-N and
N(y^α)=q^(|α|−k)N_α, with y^α=∏_i y_i^(α_i−1).
The scalar in N(q^(|α|−k)y^α) is inverted by anti-linearity.

Prove N|_(V₀)=nabla_CM composed with negative-alphabet coefficient
conjugation, using the modified-basis/Pieri adapters and the actual operator
commutations. Garsia–Haiman–Tesler (GHT) (I.7)–(I.8), (1.10),
Propositions 1.4–1.5 supply the classical definitions/commutations; prove the
signed conversion and the cyclicity/uniqueness step required by CM p. 38.
Precisely, GHT (1.8)–(1.10) has
`D₁F=[z]F[X+M/z] Exp[−zX]` and
`D₁*F=[z]F[X−Mtilde/z] Exp[zX]`, where
`M=(1−q)(1−t)` and `Mtilde=(1−q⁻¹)(1−t⁻¹)`.
These are exactly CM p. 37’s D₁ and D₁*: neither is rescaled or negated.
Prove `D₁=−d_-d_+*`, `e₁=d_-d_+` and
`barω D₁=D₁* barω`, where barω includes coefficient inversion and
negative-alphabet plethysm. GHT’s unsigned nabla_0 and CM’s
`nabla_CM=(-1)^degree nabla_0` are different: the required degree-raising
commutations are `nabla_CM e₁=D₁ nabla_CM` and
`nabla_CM D₁*=−e₁ nabla_CM`; keep those signs in the uniqueness induction.
The precise cyclicity input is GHT Theorem 2.1 (pp. 21–22): each homogeneous
P of degree n>0 has P=D₁* A+e₁B with A,B of degree n−1. Over F,
M=(1−q)(1−t) is nonzero; the source bounds denominators by M^(n−1).
Its proof is descending induction on the largest elementary-basis part,
followed by parameter inversion for D₁*. Therefore 1 is cyclic in the
linear span of words in e₁,D₁*, and the two commutations plus value on 1
identify the operators by degree induction. Scalar linearity is essential;
this does not claim each symmetric function is a single operator word.
GHT's Theorem 1.2 eigenoperator proof is in §4, pp. 40–43: its finite
Macdonald difference operator is converted to a plethystic expression, then
transported to the modified basis. Own this conversion using the supplied
Macdonald eigenoperator and hook normalization. The final normalized Schur
coefficient cites Macdonald Ch. VI, p. 362, Example 2; that separate book
input must be proved separately from defining an invertible rational basis.
For |μ|=n>0, Example 2 states that K_((r+1,1^s),μ)(q,t) is the
coefficient of u^s in
`∏_(i,j∈μ,(i,j)≠(1,1)) (t^(i−1)+q^(j−1)u)`.
Taking s=0 gives `K_((n),μ)(q,t)=t^n(μ)`. Under the stated plethystic
normalization this becomes
`[s_(n)]Htilde_μ=t^n(μ)K_((n),μ)(q,t⁻¹)=1`.
This is the coefficient used with GHT Theorem 1.2 (1.12) to normalize the
D₀ eigenfunction in the eigenoperator-to-modified-basis adapter, not a
coefficient assertion about P_μ. Treat μ=empty separately as Htilde_empty=1.

*Needs:* §§2.1,2.2, the modified basis above, MacdonaldPolynomials
§§1.1–1.2 for the finite difference operators and their joint eigenvalues,
and DoubleAffineHeckeAlgebras §3.2 for the supplied Pieri input. Sources: CM §§6–7, HMZ Propositions 3.5/5.2,
and GHT §1, Theorem 2.1/its pp. 21–22 proof, and §4 Theorem 4.2/the proof
of Theorem 1.2. These are new specialized
operator obligations, not generic DAHA homomorphisms.

## Layer 3: compositional and ordinary shuffle

Use §§2.2–2.3 to prove, for every composition α of n,

`nabla_CM C_α^CM(1)=D_α(X;q,t)`.

This is CM Theorem 7.5. With the conventional operators it is equivalently
`nabla_0 C_α^HMZ(1)=D_α`. HMZ Proposition 5.2 proves
Σ_(α composition of n) C_α^HMZ(1)=e_n, including n=0; its CM version
has the factor (-1)^n. Sum the compositional equality to obtain

`nabla_0 e_n=Σ_(|π|=n) Σ_(w parking on π) t^area(π) q^dinv(π,w) X^w`.

CM v3 (2.2) retains an extra (-1)^n under its signed definitions and is
inconsistent with Intro (1.2)/Theorem 7.5. Use the latter endpoint, with
both operator signs explicitly transported. At n=1, C₁^CM(1)=−h₁ and
nabla_CM(h₁)=−h₁; the correct parking sum is h₁, not −h₁.

Prove symmetry in q,t for the total sum using the modified-Macdonald
transpose/parameter symmetry and e_n, rather than a claimed combinatorial
bijection. Construct any specialization q=t=1 on the polynomial parking
side before using it on rational operator coefficients.

*Needs:* §§2.2,2.3, the modified-basis transpose/parameter theorem in
Conventions, and HMZ Proposition 5.2.

## Checks and boundaries

For n=2, the two touch types give
D_(1,1)=m_(2)+(1+q)m_(1,1) and D_(2)=t m_(1,1), hence
D_total=s_(2)+(q+t)s_(1,1). In zero letters the positive-degree sum is
zero; at n=0 the empty path/word gives 1. These finite checks do not prove
shuffle or generic coefficient positivity in the Schur basis.

At n=3 the area sequences (0,0,1) and (0,1,0) have original touch
compositions (1,2) and (2,1), respectively. Direct finite word sums give
`D_(1,2)=t s_(2,1)+qt s_(1,1,1)` and
`D_(2,1)=qt s_(2,1)+q²t s_(1,1,1)`. With u=q⁻¹, coefficient extraction
gives `C₁^CM C₂^CM(1)=u²s_(2,1)+u³s_(3)` and
`C₂^CM C₁^CM(1)=u s_(2,1)+u²s_(3)`. These nonpalindromic checks
distinguish the creation orders; the n=2 checks cannot. The full
modified-basis operator comparison is still the Layer 3 theorem.

The geometric equality with the Frobenius character of diagonal
coinvariants requires Haiman's separate comparison and vanishing theorems;
this roadmap does not assume they are implemented. Keep that geometric
interpretation separate from the combinatorial shuffle endpoint above.
Haiman arXiv:math/0010246v2 Theorem 1 (§3.8, p. 19) proves normality,
Cohen–Macaulayness and the Gorenstein property of the isospectral Hilbert
scheme; Theorem 3 (§4.1, p. 25) supplies polygraph-coordinate-ring freeness.
Theorem 2 (§3.9, p. 23) obtains the n! theorem and the modified-Macdonald
fiber-character/positivity conclusion. This does not by itself supply the
additional diagonal-coinvariant comparison/vanishing result. A geometric
extension must construct the universal plane-points family, isospectral
fiber product, rank-n! pushforward bundle and its bigraded S_n fibers,
then prove the explicit Frobenius/Htilde normalization adapter. Consume
SchemeAndStackFoundations §4.14 for general Hilbert/Quot representability
rather than duplicate it; that roadmap statement is not an implemented
plane-points construction. None of these geometric targets is a prerequisite
for Layers 1–3 or for defining the rational Htilde basis.

The separate diagonal-coinvariant comparison is Haiman
arXiv:math/0201148v1. For H_n=Hilb^n(C²), n≥1, its zero Hilbert–Chow fibre
Z_n, the rank-n tautological bundle B and rank-n! bundle P, Theorems 2.1–2.2
give higher-cohomology vanishing for P⊗B^⊗l, l≥0. The respective global
sections are R(n,l) and R(n,l)/mR(n,l), where R(n,l) is the polygraph ring
and m is the homogeneous maximal ideal of the diagonal S_n invariant ring.
At l=0 the latter is the diagonal coinvariant ring. Theorem 3.10 and
Proposition 3.11 identify its bigraded Frobenius series with nabla_0 e_n;
the displayed eigenvalue is unsigned and matches this roadmap's normalization.
Diagonal harmonics agree with that quotient as bigraded S_n modules;
their ring structures are not identified by this comparison.

This vanishing proof uses the genuine BKR derived equivalence in
Theorem 5.1/Corollary 5.2, with its Hilbert–Chow smallness criterion and
Phi=RΓ(P⊗−). Proposition 5.3 requires the specified natural identification
Phi(B^⊗l)=R(n,l), not an arbitrary equality of graded dimensions.
Propositions 5.4–5.5 retain the sign-equivariant canonical-bundle twist in
the inverse functor. Proposition 2.4 supplies the zero-fibre Koszul resolution.
For the character calculation, Proposition 3.3 uses localized torus-equivariant
coherent K-theory pushforward along the proper Hilbert–Chow map; H_n itself
is nonprojective. Ordinary scheme K-theory alone does not provide that
localization. These are separate geometric implementation obligations;
none is used as an input to the combinatorial shuffle proof above.

The full §5 argument also needs polygraph freeness and its strengthened
finite-resolution consequences (Theorem 5.6/Corollaries 5.7–5.9), the
split-support product comparison of Proposition 5.10, and the finite-complex
support criterion of the new intersection theorem, Theorem 5.11. The mapping
cone has locally free length n. Split-support induction leaves a closed locus
of codimension n−1, which is insufficient for that criterion. Lemmas 5.12–5.13
enlarge the exactness locus by the two cyclic charts U_x,U_y, giving complement
of codimension at least n+1. Empty small-rank complements require their own
boundary interpretation. On U_x the Koszul computation uses the coordinate
automorphism form of polygraph freeness; the alternating-module comparison
uses explicit Vandermonde annihilator identities and the line-bundle twist,
not unrestricted inversion of the Vandermonde polynomial. Consume qualified
generic derived, resolution and support suppliers rather than reconstruct
them as parking operators. These are geometric proof dependencies, not
implemented consequences of generic Hilbert representability.

Gordon–Stafford's rational-Cherednik/Hilbert-scheme comparison is a further
geometric direction, not a supplied generic-DAHA interpretation of these
operators. In arXiv:math/0407516v2, Hypothesis 3.12 excludes half-integers and
specified exceptional rationals; the explicit forward-shift algebra B(c)
additionally uses Hypothesis 6.2, c not in Q_(≤−1). Theorem 6.4 (p. 26) gives
U_c-mod ≃ B-qgr and ogr B-qgr ≃ Coh(Hilb(n)), preserving the filtration
and associated-graded distinction. Its following corollary permits alternative
B′/B″ with different parameter scopes; it does not extend the same forward
B(c) to every parameter. Their Hilb(n) is centered over h⊕h*/S_n,
dim h=n−1. A rational-Cherednik construction, PBW, parameter-sensitive
shift bimodules and qgr comparison would have to be owned separately;
DoubleAffineHeckeAlgebras does not already provide them. No geometric or
rational-Cherednik dependency is added to this combinatorial roadmap.

Rational shuffle, Delta conjectures, affine Springer fibers, knot homology
and DAHA quantum invariant identities require separate statements and
parameter adapters.
CM Remark 7.2/p. 36 explicitly gives an extra cross-relation term preventing
the proposed finite-rank positive-DAHA map to e_k Atilde e_k. Its suggested
partially symmetrized stable repair is not proved there and is not a target
silently identified with the operator representation above.

## Sources and credits

- E. Carlsson and A. Mellit, *A proof of the shuffle conjecture*,
  [arXiv:1508.06239v3](https://arxiv.org/abs/1508.06239v3),
  §§2–7 and Theorems 4.11,5.2,6.1,7.3–7.5.
- J. Haglund, J. Morse and M. Zabrocki, *A compositional shuffle conjecture
  specifying touch points of the Dyck path*,
  [arXiv:1008.0828v2](https://arxiv.org/abs/1008.0828v2),
  Propositions 3.2/3.5/5.2 and Corollary 3.4; conjectures stay historical.
- A. M. Garsia, M. Haiman and G. Tesler, *Explicit Plethystic Formulas for
  Macdonald q,t-Kostka Coefficients*, SLC B42m,
  [public PDF](https://www.mat.univie.ac.at/~slc/wpapers/s42garsia.pdf),
  §1, Theorem 2.1 (pp. 21–22), and §4, especially Theorem 4.2 and
  the proof of Theorem 1.2, pp. 40–43.
- J. Haglund, M. Haiman and N. Loehr, *A combinatorial formula for
  Macdonald polynomials*, [arXiv:math/0409538v1](https://arxiv.org/abs/math/0409538v1),
  Proposition 4.2, Lemma 5.1 and the cited two-letter Lemma 10.2.
- J. Haglund, M. Haiman, N. Loehr, J. B. Remmel and A. Ulyanov,
  *A combinatorial formula for the character of the diagonal coinvariants*,
  [arXiv:math/0310424v2](https://arxiv.org/abs/math/0310424v2),
  Proposition 2.4.2/Corollary 2.4.3, pp. 5–6. Its shuffle assertion is historical
  Conjecture 3.1.2, not a proved replacement for CM Theorem 7.5.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,
  Ch. VI, for the supplier's P/J normalization, Pieri and Hall norm.
- M. Haiman, *Hilbert schemes, polygraphs and the Macdonald positivity
  conjecture*, [arXiv:math/0010246v2](https://arxiv.org/abs/math/0010246v2),
  Theorems 1–3 at §§3.8,3.9,4.1, pp. 19,23,25; geometric boundary only.
- M. Haiman, *Vanishing theorems and character formulas for the Hilbert
  scheme of points in the plane*,
  [arXiv:math/0201148v1](https://arxiv.org/abs/math/0201148v1),
  Theorems 2.1–2.2, Proposition 2.4, Propositions 3.3–3.4,
  Theorem 3.10/Proposition 3.11 and §5, including
  Theorems 5.1/5.6/5.11, Corollaries 5.2/5.7–5.9,
  Propositions 5.3–5.5/5.10 and Lemmas 5.12–5.13;
  separate diagonal-coinvariant comparison.
- I. Gordon and J. T. Stafford, *Rational Cherednik algebras and Hilbert
  schemes*, [arXiv:math/0407516v2](https://arxiv.org/abs/math/0407516v2),
  §§3.12–3.14 and §§6.1–6.4, pp. 14–15,25–26; separate direction only.

Authorship: **Jin-Cheng Guu**, with original roadmap drafting assistance
from **sol 6.1**. The cited textbooks and papers supply the mathematics
and retain their authors’ credit.
