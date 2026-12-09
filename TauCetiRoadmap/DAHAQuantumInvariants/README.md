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
P basis. DoubleAffineHeckeAlgebras §3.2 owns principal evaluation and
stable Hall norms; neither supplier owns the q,t integral J form;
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
`TauCeti.MarkovBraid.homfly_skein` and `TauCeti.KnotTheory.homflySpecialization` in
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
   integer color, the symmetrized standard-polynomial-module evaluation at
   t_std=−q_Sam² (equivalently the sign module at t_sign=1)
   equals the colored Jones evaluation with Theorem 5.8's explicit unknot
   and square-root conventions (§2.3).
4. For positive coprime n,m, the geometric matrix coefficient of §3.2 in
   the dual-tautological convention specified there equals the corrected
   decreasing-tableau sum, which differs from the printed GN Theorem
   1.1/(39)–(41) by the character/duality correction of §3.2.
   Explicitly, with χ_i=q^a′ t^(−l′),
   S(i)=⌊im/n⌋−⌊(i−1)m/n⌋, γ̃=(t−1)(q−1)/(q−t) and
   g̃_μ=∏_(x∈μ)(1−q^a t^(l+1))(1−q^(−a−1)t^(−l)), the sum is
   Σ_(μ⊢n) γ̃^n/g̃_μ Σ_(T∈SYT(μ))
   [∏_i χ_i^S(i)(1−u/χ_i)(qχ_i−t)]/[∏_(i<n)(1−qχ_(i+1)/(tχ_i))]
   ·∏_(i<j)[(χ_j−qχ_i)(tχ_j−χ_i)]/[(χ_j−χ_i)(tχ_j−qχ_i)].
   SYT here means labels decrease to the right and upward (GN §4.4);
   χ₁ is the last box added. Prove that each displayed denominator is
   nonzero over ℚ(q,t) for these tableaux before division. The correspondence interpretation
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
DoubleAffineHeckeAlgebras §§1.1–1.2, 2.2, 3.1–3.2; native integral matrices.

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
*Needs:* 1.1; DoubleAffineHeckeAlgebras §3.2 principal/free-u evaluation
and stable Hall norm; the q,t integral form,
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
*Needs:* 1.1–1.2; SchurWeyl's stable ring, MacdonaldPolynomials' P basis
and DoubleAffineHeckeAlgebras §3.2 evaluation/Hall norm for v(u).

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

Construct the quantum Schur–Weyl/cabling bridge here. Consume
TypeAHeckeAlgebras §1.2 split semisimplicity and Specht blocks, §1.7
characters and §2.4's `TauCeti.TypeAHeckeAlgebra.jimbo` and
`TauCeti.KnotTheory.jimboWeightedTrace`. Its §4.7 owns tensor-power complete
reducibility and the fundamental checked-R algebra/quantum-group commutant
equality over ℂ at real Q>0, Q≠1, using QuantumEnvelopingAlgebras' module
model. The version here uses `K_z=ℚ(s)`, `z=s^N`, with s indeterminate,
and GenericQuantumGroupTensorCategories' fundamental module. For a real
positive transcendental Q, define `ι:K_z↪ℂ` by `s↦Q^(−1/(2N))`,
so `ι(z)=Q^(−1/2)`. Use the §4.7 fibre `Q_T=Q⁻¹`, whose
Drinfeld–Jimbo parameter is `√Q_T=ι(z)`. Prove the module isomorphism
`F:ℂ⊗_(K_z,ι)V_gen(ω₁)≅V_QEA(ω₁;√Q_T)` in the specified
normalized weight bases, intertwining E_i,F_i,K_y and the supplied coproduct.
Prove `(F⊗F)∘(ι(s)c_gen) = T_Jimbo∘(F⊗F)`, where `T_Jimbo` is the
native generator at `q=√Q_T`, with eigenvalues `q` and `−q⁻¹`, namely
`Q^(−1/2)` and `−Q^(1/2)`. The scaled checked-R generator `√Q_T T_Jimbo`
instead has eigenvalues `Q_T` and `−1`. Retain the basis-order normalization
of §4.7 and extend the native-generator comparison to tensor powers. The reciprocal Q_T is explicit: this does not identify the
z=Q^(−1/2) module with the §4.7 fibre at Q itself.
For generic z, identify the normalized Hecke
generator with z^(1/N) times the supplied checked braiding
(Lin–Zheng (4.6)–(4.7)), retaining the fractional-power extension.
Prove the commuting-action decomposition
V^(⊗d) ≅ ⊕_(μ⊢d, ℓ(μ)≤N) S^μ ⊗ V_μ and the Hecke-image/quantum-group
commutant identification (4.9)–(4.10). Choose a minimal primitive
idempotent p_λ in the λ matrix block and prove im(p_λ) ≅ V_λ (4.11);
a central block idempotent instead has Specht multiplicity.
Prove naturality of the block crossings and full twist on these images
(Lemmas 3.2–3.3), hence the cabling-projection trace rule (3.12)–(3.13).
The generic-parameter comparison, minimal-idempotent identification,
block naturality and cabling-projection trace rule are owned here;
the generic quantum-group supplier does not supply this bridge.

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

For sl₂ separately construct Samuelson's standard polynomial representation,
its symmetrization and the right-module structure twisted by the
anti-automorphism φ (Definition 5.7/Remark 5.2), and its modified
Kauffman-skein/cabling comparison. Theorem 5.8 specializes this standard
parameter to t_std=−q_Sam². Keep the sign-polynomial model separate:
Theorem 4.9/Lemma 4.12 identify its Jones specialization at t_sign=1
with the standard model via t_std=−q_Sam² t_sign^(−1).
Thus the sign-module parameter in this endpoint is 1, not −q_Sam².
Remark 4.3 gives q_Cher^(1/2)=q_Sam² and t_Cher^(1/2)=t_std for
the standard convention, color b=n−1 and unknot value
`(-1)^(n−1)(q_Sam^(2n)−q_Sam^(-2n))/(q_Sam²−q_Sam^(-2))`.
Prove the square-root/sign, anti-automorphism and preferred-framing
adapters; this specialization is not literally t=q in the GL_N supplier.

*Needs:* 1.1–2.2; GeometricTopology §§4.6,4.8.1,4.11; the TauCeti
TorusKnot/Homfly declarations above; GenericQuantumGroupTensorCategories
§§1.1–1.2 for V_λ, quantum dimension, braiding and twist;
TypeAHeckeAlgebras §§1.2,1.7,2.4 for finite Hecke blocks, characters
and Jimbo action/trace, and §4.7 for the real-parameter fundamental
tensor-power decomposition and commutant equality;
QuantumEnvelopingAlgebras Layer 1 and §2.3 for the comparison's fundamental
module, Hopf structure and weight model; the generic-parameter
quantum Schur–Weyl comparison and cabling projection
bridge above;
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

Fix the modified-Macdonald/plethystic adapter and a tautological bundle T
whose fixed-point characters in this convention are χ_x=q^a′ t^(−l′).
Use the **dual** exterior class Λ_dual(u)=Σ_i(−u)^i[Λ^i(T^∨)];
its restriction is exactly ∏_(x∈μ)(1−u/χ_x). Derive this restriction from
the torus linearization; distinguish coordinate dilations, their pullback
on functions and the dual-bundle character inversion. With the bilinear
localized K-pairing, define the matrix coefficient of the correspondences
of §3.1 against this class and prove its decreasing-tableau localization
formula in headline 4. Prove generic denominator nonvanishing using the
Young-diagram partial order and algebraic independence of q,t.
GN §4.4 labels decrease right and up: the ordered line-bundle indices in
(34)/(37) must be reversed relative to the order of box addition.

The printed Theorem 1.1 and (39)/(41) use (1−uχ), not (1−u/χ).
That printed formula, even with decreasing labels, fails the unknot
comparison below. This roadmap therefore does not copy (39) as the DAHA
matrix-coefficient identity. It owns the full duality/parameter dictionary:
identify Λ_dual and the chosen geometric pairing with the DAHA evaluation
vector v(u), deriving any contragredient/operator reversal and normalization
rather than assuming that dualizing the bundle leaves the operator unchanged.
Prove the resulting comparison with §2.1 and the parameter change
P̃_(n,m)^λ(u,q,t)=(-q)^(-n|λ|)P_(n,m)^λ(u,q,t^(-1)) of (40) in the
matched convention. The exterior-character calculation proves the displayed
local factor; finite knot checks do not prove this general comparison.
Sources are GN (24)/(30)/(34)/(37)–(41), the primary geometric action
proofs of §3.1 and the supplier's free-u evaluation/Hall norm.

Prove the reduced transposed-color duality of §4.5 with its monomial
factor in this same matched convention. The ordinary-flag interpretation
retains §3.1's explicit conjectural dimension hypothesis; the chosen
DG/virtual endpoint does not assume a classical flag identification.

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
- For N=2, λ=(1), (r,s)=(2,3), the closed zero-framed reduced RT sum
  gives Q+Q³−Q⁴. This fixes the q inversion and twist convention.
- For one cabling step (m,n)=(1,0) and λ=(1), A=B=−1 and
  ev_H(s₁)=(vs)^(−1)ev_E(s₁).
- Write P_nm for the corrected decreasing-tableau expression in headline 4.
  With the dual exterior factor it obeys
  P₂₁=−qP₁₁, P₃₁=q²P₁₁, P₂₃=−q^(−1)P₃₂ and
  P₃₄=−q^(−1)P₄₃; P₂₃/P₁₁=−q(q+t^(−1)−u).
  Keeping the printed (1−uχ) instead gives
  P₂₁/P₁₁=q(uqt+u−t)/t=−q+uq(qt+1)/t, which depends on u for an unknot.
  Ordinary increasing labels also kill terms already in degree two.
  These are convention checks, not proofs of the general DAHA comparison.
- Low-degree stable specializations detect omitted central rescalings and
  q/t inversions. Finite checks do not prove stabilization.

## Native targets and ownership

Suggested.lean uses native integral matrices, determinants and polynomials
only for the stabilizer and stable specialization sanity checks. Primitive
completion consumes Mathlib's existing lemma.
Complete spherical-action, skein, completed-representation and equivariant
K-theory carriers are constructed by the stated layers; they are not
presumed existing declarations at a library pin. All native `sorry` goals
are unproved specifications.

The spherical/evaluation constructions consume DoubleAffineHeckeAlgebras and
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

Authorship: **Jin-Cheng Guu**. Original drafting assistance: **sol 6.1**.
The textbooks and papers
listed above are the mathematical sources; results retain their original authors' credit.
