# Roadmap: DAHA quantum invariants of torus knots and iterated cables

Construct DAHA torus-knot evaluations and their stable type-A refinements,
then prove their colored Jones/HOMFLY comparisons through explicit skein
and cabling formulas. The geometric branch constructs the Hilbert-scheme
representation needed for the refined tableau formulas. General affine
Hecke and p-adic representation theory are consumed foundations, not new
targets of this roadmap.

## Conventions and existing owners

Use generic characteristic-zero parameters, initially `K=ℂ(q,t)`, with
specified extensions when fractional powers are required. Retain a separate
quantum-group parameter and prove its comparison. Specialization uses
regular integral/rational coefficient models, not a field map that identifies
the algebraically independent q and t.
DoubleAffineHeckeAlgebras supplies the cyclic GL_N presentation, normalized
Y operators, polynomial action and finite Hecke symmetrizer, but does not
define the spherical corner. MacdonaldPolynomials supplies the stable monic
P basis and principal evaluations, but does not own the q,t integral J form;
SchurWeyl §§7.5–7.9 supplies the stable symmetric-function ring.
Sections 1.1–1.2 construct the corner and q,t integral form here. Keep GL_N's determinant direction. Root type A_(N−1)
and spherical sl₂ require separate lattice/central-character adapters;
the GL_1 quantum torus is not the sl₂ DAHA.

DiagrammaticCoherence §§7–8 supplies framed tangles, ribbon evaluation,
closure and scalar normalization. GenericQuantumGroupTensorCategories
§§1.1–1.2 supplies the type-A quantum module model, braiding, twist and
quantum dimensions. Construct the torus skein quotient, cabling operators
and their DAHA comparison here; do not duplicate general tangle isotopy
or quantum-group reconstruction. TensorProductAlgebrasAndKnotHomology
§§8–9 owns its categorified tangle functors and homology comparisons.

For Cherednik's convention, a determinant-one matrix has first column
`(r,s)`, with gcd(r,s)=1; r,s can be negative or zero. For Gorsky–Neguț
and Samuelson the relevant column is the second. Right multiplication by
`[[0,1],[-1,0]]` converts the first column into the second. Prove the
corresponding Fourier/operator and parameter comparison separately;
the matrix identity alone does not identify their invariants.

GeometricTopology §§4.6,4.8.1,4.11 owns oriented HOMFLY polynomials,
colored cabling and the torus-knot/satellite geometry. Consume
`TauCeti.torusKnot` and its mirror/reversal declarations in
TauCeti/KnotTheory/TorusKnot.lean, and `TauCeti.MarkovBraid.homfly`,
`homfly_skein` and `TauCeti.KnotTheory.homflySpecialization` in
TauCeti/KnotTheory/Homfly/. The uncolored closed torus formula remains
GeometricTopology §4.11's theorem; the new targets below are colored RT,
DAHA/skein and parameter/framing comparisons.

Keep blackboard framing, zero-framing correction, reduced division by
the colored unknot and monomial normalization as separate operations.
Denominator nonvanishing and specialization regularity accompany every
division. Generic rational functions are not called integral polynomials
without a proved normalization/integrality theorem.

## Headline theorem targets

1. For positive coprime r,s, N≥2 and the partition/highest-weight dictionary
   of §2.3, the reduced type-A DAHA evaluation at k=1 equals the zero-framed
   colored RT torus invariant at z=Q^(−1/2), with the valuation-defined
   Q-power in §2.3 and nonzero quantum-dimension denominator.
2. For primitive algebraic cable sequences with every m_i>0, the exact
   v^A s^B specialization in §2.3 equals Q_λ-colored HOMFLY of the actual
   marked satellite K_alg. For ℓ(λ)≤N the same stable invariant at u=t^N
   equals the monomial-normalized finite DAHA evaluation there.
3. For Samuelson's zero-framed topological cable sequence and positive
   integer color, the spherical/sign-module evaluation at t_Sam=−q_Sam²
   equals the colored Jones evaluation with Theorem 5.8's explicit unknot
   and square-root conventions (§2.3).
4. For positive coprime n,m, the geometric matrix coefficient of §3.2 in
   GN's normalization (39)–(40) equals the regularized standard-tableau sum
   of Theorem 1.1. Explicitly, with χ_i=q^a′ t^(−l′),
   S(i)=⌊im/n⌋−⌊(i−1)m/n⌋, γ̃=(t−1)(q−1)/(q−t) and
   g̃_μ=∏_(x∈μ)(1−q^a t^(l+1))(1−q^(−a−1)t^(−l)), the sum is
   Σ_(μ⊢n) γ̃^n/g̃_μ Σ_(T∈SYT(μ))
   [∏_i χ_i^S(i)(1−uχ_i)(qχ_i−t)]/[∏_(i<n)(1−qχ_(i+1)/(tχ_i))]
   ·∏_(i<j)[(χ_j−qχ_i)(tχ_j−χ_i)]/[(χ_j−χ_i)(tχ_j−qχ_i)].
   Formal-residue regularization and cancellation precede box substitution;
   zero denominators are not inverted. The correspondence interpretation
   uses the derived/virtual model of §3.1 or its explicit classical hypothesis.

## Layer 1: torus operators and normalized DAHA evaluation

### 1.1 Matrix slopes and the spherical action

Consume Mathlib `IsCoprime.exists_SL2_col` for primitive-column completion
(with column 0 or 1 as required), and prove the stabilizer description for
two completions. `same_column_stabilizer` is its arithmetic sanity check.

In the supplier's normalization (T_i−t)(T_i+1)=0, set
W_N(t)=Σ_(w∈S_N)t^ℓ(w) and e=W_N(t)⁻¹Σ_w T_w, assuming W_N(t)≠0.
Prove e²=e, T_i e=eT_i=t e and define the spherical algebra eH_Ne,
whose unit is e. This uses DoubleAffineHeckeAlgebras §2.2's symmetrizer,
not an already-supplied corner. For t=v² the source normalized generators
are v⁻¹T_i. Prove τ_± fix the finite generators and e, hence preserve
eH_Ne; no square-root or finite-Hecke normalization is omitted.
Construct the elementary DAHA automorphisms and their inverses on the
supplied presentation. Check the braid/central relations and whether a
central action is trivial on the specified spherical corner or only inner
on the full algebra. Construct the resulting action at the level actually
needed for the invariant, rather than assuming an honest SL₂ action on
every full DAHA model.

For a symmetric color P_λ, prove that the slope stabilizer fixes the
appropriate X- or Y-polynomial. Combine this with the central/lift check
to prove independence of the chosen completion. Translate normalized Y
and evaluation points from the supplier to each source's conventions.
Source: Cherednik 1111.6195v10 §2.1 and 1406.3959v1 Theorem 1.2;
Schiffmann–Vasserot 0802.4001v1 §2.2/Theorem 3.1 for spherical slope
operators and the SL₂-compatible finite projection; Gorsky–Neguț §2.4,
Definition/Proposition 2.5 assembles the invariant. Its independence
references [14],[61] are not treated as proofs printed there;
Samuelson Definition 5.5 and Lemma 5.6. *Needs:*
DoubleAffineHeckeAlgebras §§1.1–1.2, 2.2, 3.1; native integral matrices.

### 1.2 Evaluation and polynomiality

In the root-data convention define
`JD_(r,s)(b)=ev(γ̃_(r,s)(P_b))/P_b(q^(-ρ_k))`.
Define ev by the polynomial representation acting on 1 followed by the
supplied evaluation point. Prove the generic color denominator nonzero,
completion/lift independence and regularity of the relevant normalized
specializations. Construct the reduced/hat normalization only after
proving the required minimum monomials and integral Laurent support.

Define the q,t integral Macdonald form
J_λ(q,t)=h_λ(q,t)P_λ(q,t),
h_λ=∏_(x∈λ)(1−q^a(x)t^(l(x)+1)).
Prove every monomial coefficient of J_λ lies in ℤ[q,t]. This is owned here:
Knop, *Integrality of two variable Kostka functions*, Theorems 6.1–6.2
and their nonsymmetric/symmetrization proof give the integral Hall–Littlewood
basis expansion; construct the Hall–Littlewood monomial-integrality adapter
needed to pass to the displayed coefficient claim. Jack c_λP_λ is a different
specialization, not this input. Define h′_λ=∏_(x∈λ)(1−q^(a(x)+1)t^l(x))
for the stable evaluation vector and its nonzero generic denominators.

For type-A iterated links use these integral J colors and the selected component
or least-common-multiple normalization of Cherednik–Danilenko. Prove its
integrality and isotopy symmetries with their stated hypotheses. Retain the graph
reductions with r=1, the initial slope transposition when the second graph
is empty, simultaneous mirror/conjugation, and the equal path-parity
condition of (4.31). Color exchange requires (4.32); it is not unconditional.
The least-common-multiple/min normalization has no asserted general
quantum-invariant interpretation (the discussion after (4.35)). Keep
unreduced outputs rational where the source does: Morton–Samuelson
Remark 7.19 does not assert generic polynomiality in their skein
normalization. Source: Cherednik 1111.6195v10 (2.1);
Cherednik 1406.3959v1 Theorem 1.2 proves the torus polynomiality/evaluation
inputs; Cherednik–Danilenko 1408.4348v2 §2 Theorem 2.1, (2.13),
and §2 Theorem 2.2 give the iterated definition/symmetries.
Cherednik–Danilenko 1509.08351v3 Theorems 4.2–4.3 and 5.1
assemble the link extension: 4.3 omits proof details and 5.1 has a sketch
(§5.2), so the omitted extension arguments are explicit proof work here,
not proofs claimed available at those locators.
*Needs:* 1.1, supplied principal evaluation; the q,t integral form,
denominator and support proofs constructed here.

## Layer 2: stable type-A invariants and skein comparisons

### 2.1 Stabilization and normalization adapters

Following Gorsky–Neguț, define the scalar
I_(n,m)^(λ,N)(q,t)=ev_N(P_(n,m)^(λ,N)·1)∈K
from their second-column spherical operator. Construct the degreewise
stable symmetric-function representation and evaluation vector v(u),
with `u=t^N`. The stable ring is the degreewise bounded inverse limit;
arbitrary inverse-limit series require its explicitly specified completion.
Prove the rescaling of the vertical operators in (20), compatibility
with setting x_N=0 and the finite/stable evaluation identity (19)/(23).
Construct the central character of the elliptic Hall action; the suppressed
central factor in their §3.3 is not discarded in an algebra presentation.

Prove stabilization and uniqueness for all sufficiently large N. The
native `stable_specializations_unique` gives the distinct-point polynomial
uniqueness ingredient; one numerical rank does not prove existence or
completeness. In Cherednik–Danilenko notation `a=−t^(m+1)`, while
Gorsky–Neguț and Morton–Samuelson use `u=t^N`; identify N=m+1 and
a=−u with the color and monomial factors retained. Source:
Gorsky–Neguț Proposition 3.1 and §3.4; Cherednik–Danilenko Theorem 5.1;
Morton–Samuelson Theorem 7.4 and Remark 7.5.
The underlying stable/finite algebra maps are Schiffmann–Vasserot
0802.4001v1 Theorem 3.1, Proposition 4.1 and Theorem 4.6; the polynomial
representation and exact vertical renormalizations are 0905.2555v3
Lemma 1.3, the discussion before Proposition 1.4 and Proposition 1.4.
Construct the required central quotient and parameter inversions from these
primary maps, not solely from GN's references.
*Needs:* 1.1–1.2, SchurWeyl's stable ring and the supplied Macdonald basis.

### 2.2 Torus HOMFLY skein and the elliptic Hall algebra

Construct the framed HOMFLY skein of T²×[0,1] and its annular/solid-torus
module over a coefficient localization where `s^d−s^(-d)` is invertible
for every positive d. Curves decorated by power sums define P_x for
nonzero integral x. Prove global switching/smoothing
`[P_x,P_y]=(s^det(x,y)−s^(-det(x,y)))P_(x+y)`, including the zero
determinant case, taking P_0=0 when needed in this displayed identity. Prove the resulting
presentation and the annular module action, with colors and orientations
recorded. Generic finite Hecke symmetrizers are supplied, not rebuilt.

Construct the source's fixed-central-character elliptic Hall presentation
and prove its `q=t=s^(-2)` specialization is the torus skein algebra.
Use `w_x=(q^(d(x)/2)−q^(-d(x)/2))u_x` and verify both graded and
SL₂ comparisons. Prove the regular specialization of θ_x/α₁ by the
limiting coefficient calculation; substituting into a 0/0 expression is
not a valid proof. Source: Morton–Samuelson Theorems 1–2, §4 module
formulas, Lemma 5.4 and Theorem 5.6. *Needs:* 1.1, native lattice
determinants; DiagrammaticCoherence's framed geometry; the new skein,
Hall and coefficient-localization constructions. The Hall quotient used
here and the central extension acting on Hilbert-scheme K-theory are
compared on the required positive/slope operators with their central
characters; they are not silently identified as full algebras.

### 2.3 Colored torus knots and iterated cabling

For a marked oriented companion K let λ₀ be its preferred longitude and M
its meridian. Define Cab_(m,n)(K) as the GeometricTopology §4.11 satellite
with primitive pattern mλ₀+nM in its marked solid torus. For m>0 the
one-step unknot satellite is the main torus model T(m,n), compared to
`TauCeti.torusKnot m n h` and the braid closure δ_m^n. This is the knot
on the right-hand side of every colored comparison below.

Morton–Samuelson Definition 7.1 uses a **framed** longitude λ_fr. If
λ_fr=λ₀+fM, its algebraic cable mλ_fr+nM has topological slope
(m,n+mf). Prove this marked-satellite conversion and record the resulting
torus-parallel framing by its linking number with a push-off. For sequences
(m_i,n_i) assume gcd(m_i,n_i)=1 and m_i>0 at every step. Start with the
zero-framed unknot and recursively use each intermediate framed longitude;
K_alg is this actual iterated satellite, not the zero-framed sequence.
Samuelson Definition 5.1 instead resets to λ₀ at each step. The two sequences
are compared by the slope/framing dictionary, not silently identified.

Define J^H_λ(K_alg)=ev_H(Γ^H_(m₁,n₁)∘⋯∘Γ^H_(m_k,n_k)(s_λ)),
with Q_λ annular decoration and the geometric cabling equality of
Morton–Samuelson Proposition 7.12. Define J^E and J^N by that paper's
Definitions 7.15 and 7.18; J^N requires ℓ(λ)≤N. These are unreduced
rational functions. Their respective colored-unknot evaluations must be
nonzero before reduced division.

Write d=|λ|, d_i=d∏_(j>i)m_j and D=d∏_j m_j. Prove the exact
Morton–Samuelson first specialization with fully stated factors:
J^H_λ(K_alg;v,s)=v^A s^B J^E_λ(q=t=s^(−2),u=v²),
A=Σ_i n_i d_i−D, B=Σ_i(1−m_i)d_i−D.
Indeed (7.7)/(7.11) gives the operator factor
∏_i[v^n_i s^(1−m_i)]^d_i, and direct hook evaluation gives
ev_E(s_μ)=(vs)^|μ| ev_H(s_μ). The proof is the identities
Σ a=Σ a′ and Σ l=Σ l′ in a partition. The evaluation display in the
source's proof of (7.10), p.36, prints v s^(−|μ|), which fails already
for μ=(1); use the corrected hook ratio above rather than copying it.
Framing changes are applied with the supplied ribbon/annular twist before
zero-framed reduced comparison. Morton–Samuelson's Definition 7.3 explicitly
leaves its standard-unframed adjustment as a monomial; the marked framing
and twist dictionary are additional owned comparison work here.

For the second specialization of Theorem 7.4, prove
𝒩_(q,t)(J^E_λ(u=t^N))=𝒩_(q,t)(J^N_λ), for ℓ(λ)≤N,
using its finite/stable graded maps and the exact source parameter adapter.
After clearing the specified fractional parameter powers, for a nonzero
rational f define 𝒩_(x,y)(f)=x^(−a)y^(−b)f, where
a=ord_(x=0)(f) over ℚ(y) and b=ord_(y=0) of its leading x-coefficient.
Thus the removed exponents are explicitly computable valuations, not free
“•” parameters. State regularity/nonzero output and the generic colored
unknot division where used. This compares source unreduced models; it does
not assert general polynomiality or categorical realization.

Own the missing colored RT input for torus knots. Let N≥2, r,s>0 coprime,
λ_N=0, ℓ(λ)≤N−1, and b=Σ_(i=1)^(N−1)(λ_i−λ_(i+1))ω_i. For
Q indeterminate, set z=Q^(−1/2), let V_λ be the supplied U_z(sl_N)
module. Derive its ribbon twist
θ_(V_λ)=z^(κ_λ+N|λ|−|λ|²/N) and quantum dimension from the supplied
weight/ribbon model (Lin–Zheng (4.16),(4.18)); these normalization adapters
are part of the owned RT input. Let RT_red be the zero-framed RT evaluation
of T(r,s) divided
by its nonzero quantum dimension. Prove the **closed RT torus formula**:
RT_red=Q^(srκ_λ/2+Ns(r−1)|λ|/2)
·[Σ_(μ⊢r|λ|)c_(λ,r)^μ Q^(−sκ_μ/(2r))s_μ(Q^((1−N)/2),…,Q^((N−1)/2))]
 /s_λ(Q^((1−N)/2),…,Q^((N−1)/2)),
where κ_μ=2Σ_(x∈μ)(a′(x)−l′(x)) and
s_λ(x₁^r,x₂^r,…)=Σ_μ c_(λ,r)^μ s_μ(x).
Lin–Zheng math/0601267v1 §2 (2.12), Definition 4.4 (4.23),
Theorem 4.3 and Theorem 5.1 with Lemmas 5.2–5.3 give the proof: cabling
projection, full-twist scalar, Hecke characters and Adams coefficients.
For a knot there is no intercomponent linking correction in (4.23).
This is a new colored RT target consuming the supplied module/ribbon model;
the λ=(1) uncolored topological comparison consumes GeometricTopology §4.11.

At type A_(N−1), k=1 (t=Q), prove the headline equality
JD_(r,s)(b;Q,Q)=Q^δ RT_red(T(r,s),V_λ;Q^(−1/2)),
δ=ord_Q(JD_(r,s)(b;Q,Q))−ord_Q(RT_red), in the specified common
fractional-power field (for example ℚ(Q^(1/(2rN)))). The order is the
lowest exponent of a nonzero rational function; both orders are calculated
from the DAHA evaluation and the closed RT sum above. Equivalently their
one-variable monomial-normalized reduced forms agree. This states a
specific valuation-defined power, not an unspecified equivalence.
Cherednik 1111.6195v10 Proposition 2.3 supplies only the k_ν∈{0,1}
evaluation (2.8); its following paragraph identifies it with Lin–Zheng
Theorem 5.1/Stevan (5.4) without details. Own that algebraic identification
here, with the weight, q inversion and normalization just stated. A blanket
all-root or all-knot coincidence is not an endpoint.

For sl₂ separately construct Samuelson's spherical/sign-module and
modified Kauffman-skein model, its cabling maps and evaluation. Prove
Theorem 5.8 at `t_Sam=−q_Sam²`. His Remark 4.3 gives
`q_Cher^(1/2)=q_Sam²`, `t_Cher^(1/2)=t_Sam`, color b=n−1 and
unknot value `(-1)^(n−1)(q_Sam^(2n)−q_Sam^(-2n))/(q_Sam²−q_Sam^(-2))`.
The square-root/sign and framing adapters are proof obligations; this
specialization is not literally t=q in the supplier's GL_N notation.

*Needs:* 1.1–2.2; GeometricTopology §§4.6,4.8.1,4.11; the TauCeti
TorusKnot/Homfly declarations above; GenericQuantumGroupTensorCategories
§§1.1–1.2 for V_λ, quantum dimension, twist and the cabling projection;
DiagrammaticCoherence §§7–8 for framed closure/ribbon evaluation. The new
closed colored RT formula, marked framing dictionary and DAHA evaluation
identification are owned here. Lin–Zheng supplies the RT proof source;
Morton–Samuelson supplies the annular Q_λ route. The general identification
of all Q_λ-decorated links with RT is not assumed as an unstated supplier.
Presentation independence retains the actual cabling/isotopy symmetries.

## Layer 3: Hilbert-scheme representation and refined formulas

### 3.1 Equivariant K-theory and geometric operators

Consume the Hilbert/Quot representability and universal-family framework
of SchemeAndStackFoundations §4.14, retaining its projectivity/flatness
hypotheses. Construct Hilb_d(ℂ²) as the open locus of the projective
compactification representing length-d subschemes supported in ℂ²; prove
its universal quotient, smoothness and tautological rank-d bundle. Construct
the two-dimensional torus action and partition-indexed fixed points. Construct the required equivariant coherent K₀/G₀, localization
in torus characters, fixed-point Euler factors and proper correspondence
push/pull maps. SchemeKTheoryOperations supplies ordinary scheme
K-theory/perfect-complex functoriality under its stated hypotheses;
equivariant localization and Hilbert/flag schemes are new obligations
here. EllipticKTheory of curves does not supply the elliptic Hall algebra.

Build the flag Hilbert correspondences and their line bundles **in the
derived/virtual model** of Neguț 1209.4242v4 §3.10: iterative DG
projectivizations of complexes (3.9)–(3.10), with the virtual coherent
structure class and the pushforward rule of Lemma 3.13. Neguț
Conjecture 3.3 (expected dimension/local complete intersection of the
classical flag scheme) is unproved there; Theorem 3.9's classical
projectivization statement is conditional on it. Do not claim that classical
identification unconditionally. Any classical endpoint explicitly assumes
Conjecture 3.3; the derived correspondence endpoint avoids that assumption. Prove
the actual class/correspondence formula for the operator, including its
normalizing constant; the flag Hilbert scheme is not merely an iteration
of Nakajima correspondences with an unchanged fundamental class.
Prove the representation and its comparison with the completed
Macdonald representation, with its central character and grading.
Source: Gorsky–Neguț §4.1–4.4, Theorems 4.1–4.2 and (31)–(37)
assemble results whose primary proofs are elsewhere. For the action use
Feigin–Tsymbaliuk 0904.1679v2 Theorem 3.5 (proof §4), Theorem 5.1
and §6.4 Lemma 6.5/Theorem 6.6 for the normalized Macdonald basis;
Schiffmann–Vasserot 0905.2555v3 Theorem 3.1 (proof §4) gives the
convolution/EHA isomorphism with central charge c=(1,q^(1/2)t^(1/2))
in its parameters and coefficients (3.7)–(3.8). Prove the parameter inversion
and central-character adapter to this roadmap's convention. The
Feigin–Tsymbaliuk proof writes F∘G=G*F, so check the opposite-algebra
operator-order adapter rather than discarding it.
For the flag correspondence use Neguț §3.10, Lemma 3.13, Theorem 4.10
and its full proof (4.16) onward: x_m^± corresponds to
X^±_(m(z_k,…,z₁)·(z₁⋯z_k)^(rε)); rank r=1 for Hilbert schemes.
Theorem 4.7 quotes the action; it is not the proof source for the flag formula.
Haiman's *Combinatorics, symmetric functions, and Hilbert schemes*
§5.4 Proposition 5.4.1, Lemma 5.4.5 and Proposition 5.4.6 gives the
fiber/character/Euler adapters; for its quoted n! input use the primary
*Hilbert schemes, polygraphs, and the Macdonald positivity conjecture*,
math/0010246v1 §3.8 Theorem 1 and §4 Theorem 2 (polygraph freeness).
These geometric results are new proof obligations, not supplied scheme
K-theory lemmas. The alternative quantum-differential comparison quoted
by GN comes from Okounkov–Pandharipande 0906.3587v1 Theorem 4 (31),
proof §4; that comparison is not needed to define the action via the
Feigin–Tsymbaliuk/Schiffmann–Vasserot route.
*Needs:* 2.1, scheme/perfect-complex foundations and the equivariant
geometric constructions just specified. This branch requires substantial
new infrastructure; it is not a claim that all tools already exist.

### 3.2 Refined tableau formula and duality

Construct the modified-Macdonald/plethystic adapter and the exterior
tautological class `Λ(u)=Σ_i(-u)^i[Λ^i T]`. Prove the matrix-coefficient
identity (39), including the change
`P̃_(n,m)^λ(u,q,t)=(-q)^(-n|λ|)P_(n,m)^λ(u,q,t^(-1))` in (40).
Derive the uncolored standard-Young-tableau sum of Theorem 1.1 and
the colored matrix-coefficient algorithm from (37)–(41), checking
diagram orientation, box weights and floors. Apparent poles in tableau
terms require cancellation or a proved formal-residue regularization
before substituting box weights; an identically zero denominator is not
inverted. Compare the regularized sum with the ordered residue formula
of §4.6 rather than declaring every displayed factor nonzero.
Prove the reduced transposed-color duality of §4.5 with its monomial
factor. The tableau and duality statements are the paper's theorem
endpoints, while the ordinary-flag interpretation retains the conjectural
dimension issue stated in §3.1; §2.5's earlier conjectural formulations
are not themselves used as proof sources.

Parking/Dyck interpretations require separate shuffle/combinatorial
theorems and q/t adapters. Gorsky–Neguț's §6 conjectures are not
unconditionally promoted from the tableau formula. The identification
with Khovanov–Rozansky homology or plane-curve Hilbert-series invariants
requires separately checked comparison theorems and is beyond this
roadmap's claimed endpoints. *Needs:* 3.1 and supplied stable Macdonald
bases; new modified normalization and tableaux/plethystic adapters.

## Checks and boundaries

- Primitive slopes (1,0), (0,1), (2,3) and negative mirrors detect column,
  inverse and orientation conventions. Complete matrices and their
  stabilizer differences are checked before invariant calculations.
- The colored unknot distinguishes reduced value 1 from the unreduced
  quantum dimension; a framing twist contributes the supplied twist scalar.
- Reversing the order of two cabling maps is not assumed harmless.
  Trefoil and its (2,5)/(2,−5) cables provide Samuelson's framing checks.
- Low-degree stable specializations and tableaux detect omitted central
  rescalings and q/t inversions. Finite checks do not prove stabilization.

## Native targets and ownership

Suggested.lean uses native integral matrices, determinants and polynomials
only for the stabilizer and stable specialization sanity checks. Primitive
completion consumes Mathlib's existing lemma.
Complete spherical-action, skein, completed-representation and equivariant
K-theory carriers are constructed by the stated layers; they are not
presumed existing declarations at a library pin. All native `sorry` goals
are specifications. No theorem proof or full geometric implementation is
claimed by the roadmap.

The hard open suppliers are DoubleAffineHeckeAlgebras and
GenericQuantumGroupTensorCategories. The Macdonald and affine-polynomial
inputs arrive through the former's existing one-direction dependencies.
GeometricTopology owns torus knots, satellites and uncolored polynomial
geometry; general RT/coherence, scheme K-theory and SchurWeyl's stable
symmetric functions retain their main owners. MacdonaldPolynomials supplies
P, while this roadmap owns q,t J-integrality and the spherical corner. Homology and broad parking/shuffle comparisons
retain their separate owners and do not create reverse dependencies.

## References and authorship

- I. Cherednik, *Jones polynomials of torus knots via DAHA*,
  arXiv:1111.6195v10, §§2.1/2.4, Proposition 2.3 and the following
  comparison paragraph (details omitted there).
- E. Gorsky and A. Neguț, *Refined knot invariants and Hilbert schemes*,
  arXiv:1304.3328v3, Theorem 1.1, §§2.4–2.5, 3–4.
- H. Morton and P. Samuelson, *The HOMFLYPT skein algebra of the torus
  and the elliptic Hall algebra*, arXiv:1410.0859v2, Theorems 1–4,
  5.6/7.4 and Remark 7.19.
- P. Samuelson, *Iterated torus knots and double affine Hecke algebras*,
  arXiv:1408.0483v4, Remark 4.3, Definitions 5.5/5.7 and Theorem 5.8.
- I. Cherednik and I. Danilenko, *DAHA approach to iterated torus links*,
  arXiv:1509.08351v3, Theorems 4.2–4.3/5.1 and §5.4.

- X.-S. Lin and H. Zheng, *On Hecke algebras and colored HOMFLY polynomials*,
  arXiv:math/0601267v1, §2 (2.12), §4 Theorem 4.3/Definition 4.4,
  §5 Theorem 5.1 and Lemmas 5.2–5.3.
- S. Stevan, *Chern–Simons invariants of torus links*, arXiv:1003.2861v2,
  (5.4); comparison provenance in Cherednik's paragraph. The RT proof
  route used here is Lin–Zheng, not an asserted proof read in Stevan.
- F. Knop, *Integrality of two variable Kostka functions*, J. reine angew.
  Math. 482 (1997), 177–189, Theorems 6.1–6.2,
  [author PDF](https://math.fau.de/download/algebra/knop/papers/papers/kostka_rev2.pdf).
- O. Schiffmann and E. Vasserot, *The elliptic Hall algebra, Cherednik
  Hecke algebras and Macdonald polynomials*, arXiv:0802.4001v1,
  §2.2/Theorem 3.1, Proposition 4.1 and Theorem 4.6.
- O. Schiffmann and E. Vasserot, *The elliptic Hall algebra and the
  K-theory of the Hilbert scheme of A²*, arXiv:0905.2555v3,
  Lemma 1.3, Proposition 1.4, Theorem 3.1 and proof §4.
- B. Feigin and A. Tsymbaliuk, *Equivariant K-theory of Hilbert schemes
  via shuffle algebra*, arXiv:0904.1679v2, Theorems 3.5/5.1,
  §6.4 Lemma 6.5 and Theorem 6.6.
- A. Neguț, *Moduli of flags of sheaves and their K-theory*,
  arXiv:1209.4242v4, Conjecture 3.3, Theorem 3.9, §3.10,
  Lemma 3.13, Theorem 4.10 and proof (4.16) onward, §5.3.
- M. Haiman, *Combinatorics, symmetric functions, and Hilbert schemes*,
  Current Developments in Mathematics 2002, 39–111, §5.4
  Proposition 5.4.1, Lemma 5.4.5 and Proposition 5.4.6,
  [author PDF](https://math.berkeley.edu/~mhaiman/ftp/cdm/cdm.pdf).
- M. Haiman, *Hilbert schemes, polygraphs, and the Macdonald positivity
  conjecture*, arXiv:math/0010246v1, §3.8 Theorem 1 and §4 Theorem 2.
- A. Okounkov and R. Pandharipande, *The quantum differential equation
  of the Hilbert scheme of points in the plane*, arXiv:0906.3587v1,
  Theorem 4 (31), proof §4; an alternative comparison, not an input to
  the chosen algebraic/convolution action route.
- I. Cherednik, *DAHA-Jones polynomials of torus knots*,
  arXiv:1406.3959v1, Theorem 1.2 and proof.
- I. Cherednik and I. Danilenko, *DAHA and iterated torus knots*,
  arXiv:1408.4348v2, §2 Theorems 2.1–2.2, (2.13), and the following
  superpolynomial theorem also numbered 2.1. Its all-root quantum-group
  coincidence is conjectural; the RT endpoint here is type-A torus knots.

Authorship: **Jin-Cheng Guu, sol 6.1, and the textbooks/papers credited above**.
Mathematical results retain their original authors' source credit.
