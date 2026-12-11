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
| Plethysm, line-element substitutions and plethystic exponential | SymmetricFunctions §§4.3–4.5 |
| QSym and fundamental functions | SymmetricFunctions §§5.1–5.3 |
| Stable monic Macdonald P, skew/Cauchy and parameter involution | MacdonaldPolynomials §§1.2,2.1–2.2 |
| Closed Macdonald Pieri and stable Hall norm | DoubleAffineHeckeAlgebras §3.2 |
| Compositions, finite functions, permutations, multivariate polynomials | Mathlib |

Use the same graded ring Λ over F=Q(q,t), with algebraically independent q,t,
and its finite-alphabet specializations. Do not rebuild generic symmetric
functions, QSym, Hopf theory, or affine Hecke/DAHA foundations. Construct the
specialized Dyck-path operators here. The construction suppliers are MacdonaldPolynomials and
DoubleAffineHeckeAlgebras, one-way; their existing
Macdonald-to-DAHA merge order is retained. DAHAQuantumInvariants owns the
knot and geometric-operator comparisons and is not an input to this theorem.

## Conventions

Write n(μ)=Σ_i(i−1)μ_i. Define the rational-field integral normalization
J_μ=c_μ(q,t)P_μ, where c_μ=∏_(s∈μ)(1−q^a(s)t^(l(s)+1)), and

`Htilde_μ[X;q,t]=t^n(μ) J_μ[X/(1−t⁻¹);q,t⁻¹]`.

Prove this is a basis from the supplied P basis, nonzero hook factors and the
invertible power-sum alphabet substitution. Defining this basis over F does
not require polynomial integrality or Haiman positivity. Use the usual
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

## Layer 1: finite parking carriers and stable characteristic functions

### 1.1 Dyck paths, attacks and touch compositions

Encode a path from (0,0) to (n,n) above the diagonal by its area sequence
(a₁,…,a_n), with a₁=0 and 0≤a_(j+1)≤a_j+1. Prove the reconstruction
bijection with North/East words, the coarea x_j=j−a_j and area=Σ_j a_j.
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
Their three theorems are unproved targets: symmetry and the size-one/two
convention checks, not a native statement of the full shuffle theorem.

### 1.2 Dyck-attack characteristic functions

Construct the characteristic functions of complete and partial paths from
CM §3 and §4.2, with fixed initial labels for partial paths.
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
the super-alphabet adapter needed for Propositions3.4–3.5. Consume the supplied
Gessel expansion, Schur/Pieri and plethysm; extend only these characteristic
functions to finite positive/negative alphabets. HHL arXivmath/0409538v1
Proposition4.2 (p.9) has its proof input in HHLRU arXivmath/0310424v2,
Proposition2.4.2/Corollary2.4.3 (pp.5–6): standardize super tableaux with
opposite tie rules for negative labels, then extend linearly from the Schur
basis. For the cancellation, specify the smallest repeated attacking absolute
label, the last participating endpoint v, and the last u attacking v; flip
u's sign. Prove that this choice is invariant, changes p+inv by zero and
changes sign, with nonattacking words as its fixed points. This is the
specific HHL Lemma5.1/CM p.13 adapter, not an assumption of a new QSym API.

Construct the §2.4 bijection from (area,dinv) to (bounce,area') and its lift
to words. Prove the weight, monomial and touch-composition comparisons
of Propositions 2.2–2.4, retaining the source's transformed touch statistic.
Complete the size-inductive inverse suggested in Remark2.3; its proof sketch
is not itself an already-implemented bijection.
The operator proof after §2.4 uses the transformed model; it must be
transported back to the original parking definition before the endpoint.

*Needs:* §1.1 and the existing completion/QSym foundations;
SymmetricFunctions §§2.2,5.1,5.3 and SchurWeyl §7.5 for the supplied
skew Schur, Gessel and Pieri inputs. Sources: CM §§2.4–3, Propositions3.2,
3.5,3.7, Theorem4.4 and Corollary4.6; HHL §§4–5 and HHLRU §2.4.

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
of V_k: T_i has degree0, multiplication by y_i degree2, and d_± degree1.
This gives finite pieces and bounds for all normal-form inductions.

Prove the Dyck path algebra relations of Definition 5.1 with
`(T_i−1)(T_i+q)=0`; construct its action and the normal-form isomorphism
Ae₀≃⊕_k V_k of Theorem5.2, via Lemmas5.3–5.6. State every relation at
its source/target vertex: y_i commutes with d_- for 1≤i<k, while
T_i commutes with d_- only for 1≤i<k−1.
Own the finite normal-form spanning reduction and decreasing-tail
straightening; lexicographic improvement terminates inside each fixed path
grade, not by an unbounded lexicographic assertion.

For independence, the images are (−1)^m y^a B_λ^CM(1), with λ a partition.
Establish this specialized creation basis before using it. CM p.30 identifies
it with a normalized Hall–Littlewood basis. An alternative elementary route
is to form its finite degree-n matrix in the supplied elementary basis:
the B products have polynomial coefficients in q, and at q=1 the creation
rule gives B_r^CM F=(−1)^r e_r F. Thus this matrix specializes to a signed
identity and has nonzero determinant over Q(q,t). Only this finite creation
matrix is specialized at q=1, not the path algebra's q−1 denominators.
The straightening and d_-^2 relation use HMZ Proposition3.2/Corollary3.4;
prove the conversion from their B,C normalizations. HMZ Proposition 3.5
requires m+n>0; in particular B₀C_m=qC_mB₀ is used only for m>0.

*Needs:* §1.2 and the supplied Λ/plethysm/finite polynomial APIs.
Sources: CM §§4–5; HMZ arXiv:1008.0828v2 §3.

### 2.2 Well-founded partial-path recursion

For a composition α of length k, construct N_α∈V_k by CM (4.17):
N_empty=1, N_(1,α)=d_+N_α; for a>1 use its commutator formula summing
compositions β of a−1 and applying lowering powers to N_(α,β).
Every recursive input has total size |(a,α)|−1. Prove termination and
uniqueness by total-size induction even though its number of parts changes.
Prove D_α=d_-^k N_α, including the weight/touch transport of §1.2.

*Needs:* §§1.2,2.1. Source: CM Theorem 4.11, pp. 24–25 and the partial-path
proof leading to it; the displayed recursion alone is not the parking theorem.

### 2.3 Conjugate action and semilinear involution

Construct d_+^* by CM (6.2), cyclically shifting the added y variable with
its specified t factor. Prove Theorem 6.1 and the relations of (6.3), then
the enlarged path-algebra action of Theorem7.3. Formalize its cyclic kernel
as the left submodule J of Atilde e₀ generated by
`(d_+^* d_+^m−d_+^(m+1))e₀`, m≥0, and prove
`V_*≅Atilde e₀/J` as left modules. The source's word "ideal" must not be
implemented as a two-sided annihilator of the whole representation:
`(d_+^*−d_+)e₁=(q−1)(t−1)y₁` on V₀, although the same difference kills1.
Use the bounded path grading and Lemma5.6 for the cyclic-kernel proof.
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
signed conversion and the cyclicity/uniqueness step required by CM p.38.
The precise cyclicity input is GHT Theorem2.1 (pp.21–22): each homogeneous
P of degree n>0 has P=D₁* A+e₁B with A,B of degree n−1. Over F,
M=(1−q)(1−t) is nonzero; the source bounds denominators by M^(n−1).
Its proof is descending induction on the largest elementary-basis part,
followed by parameter inversion for D₁*. Therefore 1 is cyclic in the
linear span of words in e₁,D₁*, and the two commutations plus value on1
identify the operators by degree induction. Scalar linearity is essential;
this does not claim each symmetric function is a single operator word.
GHT's Theorem 1.2 eigenoperator proof is in §4, pp. 40–43: its finite
Macdonald difference operator is converted to a plethystic expression, then
transported to the modified basis. Own this conversion using the supplied
Macdonald eigenoperator and hook normalization. The final normalized Schur
coefficient cites Macdonald Ch. VI, p. 362, Example 2; that separate book
input must be proved separately from defining an invertible rational basis.
Example2 was checked in the supplied second-edition textbook: for the
one-row coefficient, the constant term of its product is t^n(μ).

*Needs:* §2.1, the modified basis above, and DoubleAffineHeckeAlgebras §3.2
for the supplied Pieri input. Sources: CM §§6–7, HMZ Propositions3.5/5.2,
and GHT §1, Theorem2.1/its pp.21–22 proof, and §4 Theorem4.2/the proof
of Theorem1.2. These are new specialized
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

## Checks and boundaries

For n=2, the two touch types give
D_(1,1)=m_(2)+(1+q)m_(1,1) and D_(2)=t m_(1,1), hence
D_total=s_(2)+(q+t)s_(1,1). In zero letters the positive-degree sum is
zero; at n=0 the empty path/word gives 1. These finite checks do not prove
shuffle or generic coefficient positivity in the Schur basis.

The geometric equality with the Frobenius character of diagonal
coinvariants requires Haiman's separate comparison and vanishing theorems;
this roadmap does not assume they are implemented. Keep that geometric
interpretation separate from the combinatorial shuffle endpoint above.
Haiman arXivmath/0010246v2 Theorem1 (§3.8, p.19) proves normality,
Cohen–Macaulayness and the Gorenstein property of the isospectral Hilbert
scheme; Theorem3 (§4.1, p.25) supplies polygraph-coordinate-ring freeness.
Theorem2 (§3.9, p.23) obtains the n! theorem and the modified-Macdonald
fiber-character/positivity conclusion. This does not by itself supply the
additional diagonal-coinvariant comparison/vanishing result. A geometric
extension must construct the universal plane-points family, isospectral
fiber product, rank-n! pushforward bundle and its bigraded S_n fibers,
then prove the explicit Frobenius/Htilde normalization adapter. Consume
SchemeAndStackFoundations §4.14 for general Hilbert/Quot representability
rather than duplicate it; that roadmap statement is not an implemented
plane-points construction. None of these geometric targets is a prerequisite
for Layers1–3 or for defining the rational Htilde basis.

The separate diagonal-coinvariant comparison is Haiman
arXivmath/0201148v1. For H_n=Hilb^n(C²), n≥1, its zero Hilbert–Chow fibre
Z_n, the rank-n tautological bundle B and rank-n! bundle P, Theorems2.1–2.2
give higher-cohomology vanishing for P⊗B^⊗l, l≥0. The respective global
sections are R(n,l) and R(n,l)/mR(n,l), where R(n,l) is the polygraph ring
and m is the homogeneous maximal ideal of the diagonal S_n invariant ring.
At l=0 the latter is the diagonal coinvariant ring. Theorem3.10 and
Proposition3.11 identify its bigraded Frobenius series with nabla_0 e_n;
the displayed eigenvalue is unsigned and matches this roadmap's normalization.
Diagonal harmonics agree with that quotient as bigraded S_n modules;
their ring structures are not identified by this comparison.

This vanishing proof uses the genuine BKR derived equivalence in
Theorem5.1/Corollary5.2, with its Hilbert–Chow smallness criterion and
Phi=RΓ(P⊗−). Proposition5.3 requires the specified natural identification
Phi(B^⊗l)=R(n,l), not an arbitrary equality of graded dimensions.
Propositions5.4–5.5 retain the sign-equivariant canonical-bundle twist in
the inverse functor. Proposition2.4 supplies the zero-fibre Koszul resolution.
For the character calculation, Proposition3.3 uses localized torus-equivariant
coherent K-theory pushforward along the proper Hilbert–Chow map; H_n itself
is nonprojective. Ordinary scheme K-theory alone does not provide that
localization. These are separate geometric implementation obligations;
none is used as an input to the combinatorial shuffle proof above.

The full §5 argument also needs polygraph freeness and its strengthened
finite-resolution consequences (Theorem5.6/Corollaries5.7–5.9), the
split-support product comparison of Proposition5.10, and the finite-complex
support criterion of the new intersection theorem, Theorem5.11. The mapping
cone has locally free length n. Split-support induction leaves a closed locus
of codimension n−1, which is insufficient for that criterion. Lemmas5.12–5.13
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
operators. In arXivmath/0407516v2, Hypothesis3.12 excludes half-integers and
specified exceptional rationals; the explicit forward-shift algebra B(c)
additionally uses Hypothesis6.2, c not in Q_(≤−1). Theorem6.4 (p.26) gives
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

## Sources, read limits and credits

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
  §1, Theorem2.1 (pp.21–22), and §4, especially Theorem4.2 and
  the proof of Theorem1.2, pp.40–43.
- J. Haglund, M. Haiman and N. Loehr, *A combinatorial formula for
  Macdonald polynomials*, [arXivmath/0409538v1](https://arxiv.org/abs/math/0409538v1),
  Proposition4.2, Lemma5.1 and the cited two-letter Lemma10.2.
- J. Haglund, M. Haiman, N. Loehr, J. B. Remmel and A. Ulyanov,
  *A combinatorial formula for the character of the diagonal coinvariants*,
  [arXivmath/0310424v2](https://arxiv.org/abs/math/0310424v2),
  Proposition2.4.2/Corollary2.4.3, pp.5–6. Its shuffle assertion is historical
  Conjecture3.1.2, not a proved replacement for CM Theorem7.5.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,
  Ch. VI, for the supplier's P/J normalization, Pieri and Hall norm.
- M. Haiman, *Hilbert schemes, polygraphs and the Macdonald positivity
  conjecture*, [arXivmath/0010246v2](https://arxiv.org/abs/math/0010246v2),
  Theorems1–3 at §§3.8,3.9,4.1, pp.19,23,25; geometric boundary only.
- M. Haiman, *Vanishing theorems and character formulas for the Hilbert
  scheme of points in the plane*,
  [arXivmath/0201148v1](https://arxiv.org/abs/math/0201148v1),
  Theorems2.1–2.2, Proposition2.4, Propositions3.3–3.4,
  Theorem3.10/Proposition3.11 and §5, including
  Theorems5.1/5.6/5.11, Corollaries5.2/5.7–5.9,
  Propositions5.3–5.5/5.10 and Lemmas5.12–5.13;
  separate diagonal-coinvariant comparison.
- I. Gordon and J. T. Stafford, *Rational Cherednik algebras and Hilbert
  schemes*, [arXivmath/0407516v2](https://arxiv.org/abs/math/0407516v2),
  §§3.12–3.14 and §§6.1–6.4, pp.14–15,25–26; separate direction only.

Focused statements and local proofs were checked in the papers above;
no complete-paper or full-book audit is claimed. Haiman was checked only
at the displayed theorem sections; the second Haiman paper's indicated
statement, zero-fibre implication, localization, character derivation and
derived-comparison passages were also read in its primary TeX.
The second paper's complete §5 vanishing argument was also read, together
with the U_x coordinate definitions used there. No independent verification
of every geometric/algebraic reduction, the earlier paper's full polygraph
proof, or the BKR, cell-decomposition and new-intersection primary proofs
is claimed. Gordon–Stafford was checked only at the parameter and comparison
sections above. GHT §4
pp. 38–44 and the HMZ creation-operator definitions/proofs were read;
Macdonald Ch. VI, p. 362, Example2 was also checked in the supplied
textbook. The remaining CM §§3–7 local proofs were read in this follow-up;
HHL and HHLRU were checked only at the indicated adapter sections. Source
reading does not implement the operators or verify all algebra reductions:
the symmetry/corner identities, typed left-module kernel, bounded normal
forms, semilinear transports and GHT degree-induction adapters remain owned
formal proof obligations. No full HHL/HHLRU-paper audit is claimed. Native and README targets are unproved;
no current OD/CI success is claimed for this draft.

Authorship: **Jin-Cheng Guu**. Original roadmap campaign drafting assistance:
**sol 6.1**. The cited textbooks and papers supply the mathematics and retain
their authors' credit; this follow-up does not mislabel its runtime model.
