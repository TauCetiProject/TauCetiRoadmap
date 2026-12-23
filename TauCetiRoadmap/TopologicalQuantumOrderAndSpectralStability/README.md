# Roadmap: topological quantum order and spectral stability

**Summary.** Prove stability under small local perturbations for
frustration-free commuting quantum-spin Hamiltonians satisfying both local
indistinguishability and local/global ground-space consistency. Construct
the local block-diagonalization and multiscale Hamiltonian flow, prove the
uniform spectral-band theorem, and transport the isolated low-energy band
and its logical operators by exact quasi-local spectral flow. Apply the
theory to the toric code by proving its actual consistency conditions.

OperatorAlgebraDynamics supplies the native local spin algebras and gains
the generic Lieb–Robinson and spectral-flow constructions;
QuantumErrorCorrection supplies the stabilizer/code API; and
FiniteGroupLatticeAnyons supplies the toric-code and local/ribbon operators.
Layers 0–1 define geometric locality and the two topological-order
conditions. Layer 2 develops local decompositions and relative bounds,
Layer 3 proves spectral stability by local Hamiltonian flow, and Layer 4
transports the isolated band and logical algebra. Layer 5 proves the actual
toric-code specialization and the counterexamples separating the hypotheses.

## Conventions

A site carries a finite-dimensional Hilbert space, using native finite
spin algebras and unital support inclusions. The finite-volume space is the
actual tensor product over sites, and an observable on a region is inserted
with TauCeti.QuantumSpin.inclusion. Use its C*-operator norm, or the
corresponding continuous operator on the Euclidean Hilbert space, not the
entrywise supremum norm of a bare matrix. Disjoint supports commute.

The source proof is on square periodic lattices (ℤ/Lℤ)². The theorem and
local calculus are specified for fixed dimension D≥1 using periodic cubic
lattices, with the two-dimensional calculation as the explicit source
model. State the dimension-dependent counting changes in every estimate.
Lattice sizes and local Hilbert dimensions form a family with a fixed local
dimension bound. TQO length L* is at least cL for fixed c>0 and sufficiently
large L; blocks with a one-site collar must remain proper contractible
blocks. Quantify these restrictions rather than treating the full torus
as a small cube. Constants are independent of L; every estimate lists its
dependence on dimension, decay and the fixed TQO scale.

An unperturbed term G_A is positive and self-adjoint, commuting with the
other terms, with G_A²≥G_A. Its kernel projector is P_A and Q_A=1−P_A;
these are projectors even when G_A is not. Frustration freeness means the
global common kernel is nonzero. The projector Hamiltonian ΣQ_A has
integer spectrum; a general ΣG_A need not. Perturbations are self-adjoint.
Local interaction strength is a size-independent bound on their terms,
not the global norm of the sum, which can grow with volume.

Use real spectra of actual self-adjoint operators. An overall scalar
energy shift is explicit. The isolated ground band after perturbation
can split: transport preserves the whole band and its rank, not a claim
that all its vectors remain exact lowest-energy eigenvectors.

For spectral flow use the physical-frequency transform
F̂(ω)=∫F(t)exp(iωt)dt, explicitly related to Mathlib's −2π convention.
Take a purely imaginary odd filter with F̂(ω)=−1/ω outside the required
gap. A_s=∫F(t)exp(iH_st)H′_s exp(−iH_st)dt is anti-Hermitian and
U′_s=A_sU_s, U_0=1. Equivalently G_s=−iA_s is Hermitian and U′_s=iG_sU_s.
The source's inconsistent Hermitian description and i signs are checked
through actual off-diagonal matrix elements, not copied into a definition.
Exact filters have faster-than-every-power tails; exponential decay is not
assumed.

## Layer 0: finite geometry and local Hamiltonians

### 0.1 Cubic blocks, collars and native supports

Use the periodic cube and collar constructions, uniform counting and
norm-contractive localization of D9.LiebRobinson. Prove that the TQO
blocks and their one-site collars are embedded proper blocks at the
chosen scale. With corner x and side r satisfying 1≤r and r+2<L, the
collared block has corner x−1 and side r+2. Use the lift of this box to
ℤᴰ to handle wraparound. The scale r≤cL with c≤1/4 and L≥4 in §3.5
ensures r+2<L. The `cube` and `fullTerm` in
Suggested.lean instantiate the geometry and native support inclusion
used in the finite-volume prototype.

Reuse `inclusion_inclusion`, `commute_inclusion_inclusion`, `partialTrace`,
`partialTrace_inclusion`, `expectation`, `expectation_expectation` and
`Matrix.PosSemidef.quantumSpinPartialTrace` from the native QuantumSpin
local algebra. Prove the finite-volume bounded-dimension tensor
comparisons. Treat heterogeneous local spaces through a fixed
bounded-dimension tensor model and give the constant-dimension
QuantumSpin adapter.

*Needs:* TauCetiRoadmap.OperatorAlgebraDynamics §§D9.Core and D9.LiebRobinson;
Mathlib finite sets, ZMod, finite-dimensional Hilbert spaces and distances;
Tau Ceti QuantumSpin support inclusions and partial traces.

### 0.2 Commuting positive terms and local ground projectors

For commuting G_A as in Conventions construct H₀=ΣG_A, the kernel
projectors, P_B=∏_(A⊆B)P_A and P=∏_A P_A. Prove the common-kernel,
support, inclusion, commutation and spectral-gap statements from actual
functional calculus. Establish simultaneous spectral decomposition,
H₀≥ΣQ_A and the constant gap above its zero subspace. Give the
projector-Hamiltonian specialization and coarse-graining into elementary
cubes. A local term is not silently assumed idempotent.

*Needs:* §0.1; Mathlib finite-dimensional self-adjoint spectral calculus,
positive operators and orthogonal projections.

Source: BHM v1 §2.1, (2.1)–(2.3), pp.7–8.

## Layer 1: the two topological-order conditions

### 1.1 TQO-1 and TQO-2 with their complete local API

Define TQO-1 at scale L*: for every proper contractible block A of allowed
size and every supported O_A, PO_AP=cP for a complex c. Define TQO-2:
for its one-layer collar B, the reduced positive operators obtained from
P and P_B on A have equal kernels. Use unnormalized partial traces of
projectors; the requirement is equal supports, not equality of density
operators. Prove choice independence, support/range equivalence, scalar
uniqueness when P≠0, stability under smaller allowed blocks, the quantum
code/erasure comparison and the source consequence O_AP=0⇒O_AP_B=0.
TQO-1 and TQO-2 are independent hypotheses.

*Needs:* §§0.1–0.2; TauCetiRoadmap.QuantumErrorCorrection §§2.1–2.2;
Mathlib positive matrices, kernels, ranges and partial traces.

Source: BHM v1 §2.2 and Corollary 2.1, pp.8–9.

### 1.2 Stabilizer criterion and separation controls

For a local stabilizer Hamiltonian distinguish the subgroup generated by
local generators inside B from all stabilizers whose support lies in B.
Prove TQO-2 is equivalent to every stabilizer supported in A being generated
by the specified generators in its collar B, using the actual reduced
stabilizer projectors. For arbitrary qudit sites define the distance of a nonzero code projector
P as the least cardinality of a site support A admitting O_A with
PO_AP not scalar on P, using QuantumErrorCorrection §2.1 detectability.
If every supported operator is detectable, take distance +∞. Prove that
any proper cube with r^D<d is detectable and satisfies TQO-1. Compare
this site-weight distance with QuantumErrorCorrection §2.3's Pauli-weight
distance for qubit sites, explicitly counting qubits in a coarse-grained
site rather than identifying the two weights.

For codes defined by mutually commuting projectors supported in cubes of
side w, prove the BPT cleaning/disentangling and union argument: every
proper cube M whose internal/external boundary layer of thickness w has
fewer than d sites is correctable, hence satisfies TQO-1. Use the recovery
criterion and the separate external-boundary correctability hypothesis
of the Disentangling Lemma in the enlargement induction. In two dimensions
|∂M|≤c_geo wR (R≥w) gives L*≥d/(c_geo w), with integer rounding and
proper-block restrictions; in D≥2 the sufficient condition is
c_geo(D)wR^(D−1)<d. In D=1 the boundary count is O(w), so there is no
division by D−1 or linear-in-d claim. This bound applies to commuting
projector codes, not just stabilizer codes.

Construct the source's modified toric Hamiltonian with TQO-1 but
failed TQO-2 and unstable gap, and its TQO-2-only control. Rank-one global
P makes TQO-1 automatic; it does not by itself prove local consistency.

*Needs:* §1.1; TauCetiRoadmap.QuantumErrorCorrection §§1.1–1.4, 2.1–2.3, 3.1–3.3;
Mathlib finite group averages and matrix projections.

**Check.** In the ordinary toric code the four plaquettes of a 2×2 patch
generate their boundary operator: each internal edge occurs twice and
each boundary edge once. In the modified model take an even number of
plaquettes and a proper collar away from the selected plaquette p*. The
local plaquette-pair generators have even plaquette parity, and the
global relation using all plaquettes also has even parity. Local star
generators contribute only X factors. A single plaquette in A is thus
a global stabilizer outside the subgroup generated in the collar.

Source: BHM v1 Lemma 2.1, §2.3, p.10, and §2.4, p.11;
BPT v1 Corollary 1 and its cube-enlargement argument, p.3, Lemma 1
(Disentangling), p.4, and Lemma 2 (Union), p.5.

## Layer 2: local decompositions and relative bounds

### 2.1 Decaying decompositions with retained support data

Use D9.LiebRobinson's supported (J,μ,α)-decaying decompositions and
its restriction, sums, collar enlargement and per-site conversion
estimates. Apply the proper-collar criterion of §0.1 to the retained
labels. For an integer cutoff c_tail L≤L* and L*+2<L, split the chosen sum
at L*, with c_tail>0 independent of L. For the scale c of §3.5 use
L*=⌊cL⌋ and c_tail=c/2 once L≥2/c.
Retain every label at r>L* in the error, including all labels at r=L.
Isometric inclusions and the Lᴰ corner labels at each scale give

    ‖O_tail‖ ≤ J Lᴰ Σ_(L*<r≤L) r^(−α) exp(−μr)
             ≤ J L^(D+1+max(0,−α)) exp(−μc_tail L).

Use this finite-sum bound when the flow rate varies. The α=0 bound
has volume factor L^(D+1), while α=−1 costs one further factor of L.

For a degree increment a>0 and 0<ε<1, apply Lemma 4.2 to
(J,μ,β)-decay with J>0 and μ>J^(ε/a). The same terms have
(cₐ J^(1−ε), μ−J^(ε/a), β+a)-decay, with cₐ=sup_(t≥0)t^a exp(−t).
The J=0 decomposition is zero. Apply Lemma 4.3 to the retained terms
using the one-site collar of §0.1. Reindex each (r,x) as (r+2,x−1) and
include its operator as the identity on the added layer. This preserves
the operator sum and costs at most 3^max(α,0) exp(2μ) in strength at
the same decay rate and degree α. A term that cannot be padded as a
proper block is carried in the error when properness is required.
If a step needs its padded labels to satisfy r+2≤L*, use the pre-padding
cutoff L*−2 and account for its discarded terms by the same tail bound.
With L*=⌊cL⌋, L≥6/c still allows c_tail=c/2 for that cutoff. For the raw
flow cutoff use the labels of the raw decompositions, including any
collar enlargement already used to construct them.

*Needs:* §0.1; TauCetiRoadmap.OperatorAlgebraDynamics D9.LiebRobinson;
Mathlib finite sums, norm inequalities and exponential functions.

Source: BHM v1 §4.1, p.18, for the cutoff; Definitions 4.1–4.2
and Lemmas 4.2–4.3, pp.18–20, for decay and padding; (4.26), p.21,
for application to the two raw tails.

### 2.2 Local commutators and second-order conjugation

Use the first-order commutator decomposition and the second-order
conjugation remainder from D9.SecondOrder as separate inputs. Apply the
commutator decomposition to [S,V] in §3.4, with both input degrees
at least 4 in dimension two. It preserves μ and gives strength
cKJ. For [S⁽ⁱ⁾,W] in §§3.2–3.3, use its asymmetric two-dimensional
case, since the degree β of S⁽ⁱ⁾ may be 2 and the degree α of W is
at least β+4. Take the padded placement from D9.SecondOrder and
verify the outside-term commutations required for the local reset.

For the remainder apply D9.SecondOrder to anti-Hermitian supported S and
to H₀,W,V with its local-strength hypotheses. Verify the chosen supports
and collars with the geometry and decompositions of §§0.1, 2.1. In
dimension two the remainder uses α,β≥6 and K≤c₁(μ), with a bound of
order JK² r exp(−μr/2). Carry these losses and the finite-volume error
into §3.4. D9.SecondOrder owns both generic results. This section owns
their Hamiltonian-flow application.

*Needs:* §2.1; TauCetiRoadmap.OperatorAlgebraDynamics §§D9.LiebRobinson and D9.SecondOrder;
Mathlib commutators and operator exponentials.

Source: BHM v1 Lemma 4.1, pp.18–19; Lemmas 6.1–6.2, p.30.

### 2.3 Relative boundedness and the actual spectrum estimate

For self-adjoint H₀≥0 and W, with 0≤b<1 and
‖Wψ‖≤b‖H₀ψ‖ for all ψ, prove W²≤b²H₀² and the source spectral inclusion
spec(H₀+W)⊆⋃_(λ∈spec H₀)[λ(1−b),λ(1+b)]. Prove its bounded-error version
with an explicit scalar energy shift and norm remainder. Use actual
finite-dimensional spectra and nonzero eigenvectors; do not infer a
uniform global norm bound on W from this hypothesis. Give kernel and
band-separation consequences with explicit inequalities.

*Needs:* §0.2; Mathlib self-adjoint spectral decomposition, positive operators,
norm bounds and real intervals.

Source: BHM v1 (3.1) and Lemma 3.1, p.12.

## Layer 3: local block diagonalization and spectral stability

### 3.1 Locally block-diagonal perturbations

For a decaying decomposition whose terms commute with P, use TQO-1 to
subtract the scalar action on P. Apply TQO-2 and the local ground-projector
API to prove the stronger local annihilation needed to bound excitation
configurations. Construct the source relative bound uniformly in L by
counting occupied excitation boxes and their interaction supports. Prove
the full block-diagonal spectral-stability consequence from §2.3, keeping
the chosen decomposition and local strength in the hypotheses.

*Needs:* §§1.1, 2.1, 2.3; Mathlib orthogonal decompositions and positive operators.

Source: BHM v1 Lemma 3.2 and Corollaries 3.1–3.2, pp.13–16.

### 3.2 Linearized local inverse and anti-Hermitian correction

Construct the inverse of H₀(A) on the orthogonal complement of its local
kernel and the source off-diagonal map E_A on a supported operator.
Prove its norm bound and anti-Hermitian correction properties from the
unit local gap. Solve Q([S,H₀+W]+V)P=0 by the source convergent recursive
local construction, with each S term off-diagonal and with the stated
commutation outside its block. In dimension two use β≥2, α≥β+4, and c₂J_d<1. Prove the
recursive strength bound K≤c₁J/(1−c₂J_d), using the padded
commutator placement of §2.2 and verifying the outside-term
commutations. After the idle-layer padding of §2.1, start V and S⁽¹⁾
with labels of side at least 3, as in (5.10) and (5.16). Preserve this
minimum side in the recursion (5.19) and (5.22): the supplied padded
commutator has output side min(p+q,L), with p≥3, q≥1 and L≥4.
Thus Proposition 5.2's required p≥2 holds at every step. Carry
improper or over-cutoff outputs in the retained error of §2.1;
do not replace this support induction by an assumed commutator bound.
Track the changed counting hypotheses in fixed D. This is not inversion of H₀ on
its whole space, where it has a kernel.

*Needs:* §§0.2, 1.1, 2.1–2.2, 3.1;
Mathlib restricted linear inverses, convergent series and operator norms.

Source: BHM v1 Lemma 5.1, Propositions 5.1–5.2, (5.4) and (5.11)–(5.19),
pp.23–28.

### 3.3 Resetting supports and transformed block-diagonal terms

For V of (J,μ,β)-decay, locally block-diagonal W of (J_d,μ,α)-decay,
and S chosen by §3.2, take β≥2, α≥β+4 and cJ_d<1 in dimension two.
Construct the supported decomposition of W̃=[S,H₀+W]+V with Hermitian
terms satisfying (1−P)W̃_(r,A)P=0. Establish (J̃_d,μ,0)-decay with
J̃_d≤cJ/(1−cJ_d), for a volume-independent c and with the scalar
normalizations and padding costs included.

Start with the compression of V_(r,A) to the diagonal blocks of P_A.
For each later term, use the supplied decomposition of [S⁽ⁱ⁾,W]
from §2.2 and compress its local term D_(r,A) to
P_A D_(r,A)P_A+(1−P_A)D_(r,A)(1−P_A). Use §3.2's outside-term
commutations to obtain block diagonality relative to global P.
The compression has norm at most ‖D_(r,A)‖. Sum the strengths
controlled by Kᵢ from the recursive S⁽ⁱ⁾ to obtain the stated bound.
In the fixed-D extension, track the recursive counting hypotheses
of §3.2 and use the fixed-D commutator contract of §2.2. Apply the
cutoff and degree reset only when preparing the next flow step.

*Needs:* §§1.1, 2.1–2.2, 3.2;
Mathlib finite sums and norm-convergent series.

Source: BHM v1 Corollary 5.1 and (5.34)–(5.44), pp.28–29.

### 3.4 Multiscale Hamiltonian flow

Construct the finite sequence of actual unitary conjugations sending
H₀+V, up to explicit scalar shifts, to H₀+W(n)+V(n)+E(n). Start with
W(0)=0, V(0) the admissible part of V and E(0) its discarded tail.
Prove the source coupled recurrences for local strengths J(n),J_d(n), decay μ(n)
and global remainder ‖E(n)‖, including the reset and second-order terms.
Choose the positive slack exponent and stopping scale explicitly; μ loses
approximately a factor two per step and cannot be kept fixed, and the
slack cannot be set to zero. Use an actual recurrence θ=2(1−ε)<2
and a positive decay lower bound b^n with b<1/2. Choose small ε and the
decay slack so log θ/(log θ−log b)>3/8, then balance θ^n against Lb^n;
do not replace θ by 2 or μ(n) by μ2^(−n) as exact equalities. Prove threshold and termination estimates
uniformly in L. Carry both raw tails into the unitarily transported
error. For a raw term family of degree −1 in D=2, retain its r factor
in the tail bound of §2.1. Track any dependence of the supplier
constants on the running rate μ(n) in the stopping estimate. Derive a
stated polynomial-volume times
exp(−c₂L^(3/8)) bound in the source model, with all constants and
scale hypotheses explicit, and the fixed-dimensional counting extension.

*Needs:* §§2.1–2.2, 3.1–3.3;
Mathlib finite induction, real powers, exponential estimates and unitary composition.

Source: BHM v1 (4.2)–(4.6), pp.16–18; (4.17)–(4.20), p.20;
(4.26)–(4.29), pp.21–22.

### 3.5 Full spectral-band theorem and ground-band rank

Fix D≥1, a local dimension bound d, μ>0, a TQO-scale fraction 0<c≤1/4,
and a uniform elementary-term norm bound g. For all L≥L₀, nonempty local
bases S with |S|≤d, the commuting positive-gap family G_x of §0.2 with
‖G_x‖≤g, and perturbation terms ‖V_(r,x)‖≤J exp(−μr), prove
size-independent J₀>0, c₁,c₂>0 and C,p≥0
such that for J≤J₀ and L≥L₀, after a scalar energy shift,

    spec(H₀+V) ⊆ ⋃_(k∈spec H₀)
      [k(1−c₁J)−δ(L), k(1+c₁J)+δ(L)],
    δ(L)≤C L^p exp(−c₂L^(3/8)).

The constants J₀,c₁,c₂,C,p,L₀ depend only on D,d,μ,c,g and the fixed
geometry, independent of L,S,G,V and J. The `spectral_band` prototype
states the periodic-cube hypotheses and
uses `IsLocalGroundProjector` for the full and collared ground projectors,
`IsLocallyIndistinguishable` for TQO-1, and `ReducedKernelsAgree` for
TQO-2. The source writes out the D=2 proof. Use D9's fixed-D locality
estimates and track their losses through §§2.1–3.4. For the projector
specialization k is integral; for general positive G_A the theorem uses
the actual spectrum.
For the same shift E and radius δ(L), prove that exactly rank(P)
eigenvalues of H₀+V, counted with multiplicity, lie in [E−δ(L), E+δ(L)]
when 2δ(L)<1−c₁J. Every remaining eigenvalue is at least
E+1−c₁J−δ(L). Prove this count using the final block-diagonal model in
§3.4: its scalar-normalized ground block is zero on P, and §2.3 applied on its
complement gives gap at least 1−c₁J. Control the ordered
eigenvalues across the norm-bounded remainder and carry the shift E
through the unitary conjugations. Apply the same estimates to H₀+sV,
0≤s≤1, with strength sJ and the same bound δ(L).
The ground band has width at most 2δ(L) and gap at least
1−c₁J−2δ(L) to the remaining spectrum. For any fixed excited band specify
the stronger smallness/separation inequality before transporting it;
large excited bands can overlap. Retain both TQO hypotheses, the
constant-scale collar restrictions, and the scalar energy shift.

*Needs:* §§2.3, 3.1, 3.4;
Mathlib ordered Hermitian eigenvalues, norm perturbation bounds,
finite-dimensional projections and real intervals.

Source: BHM v1 Theorem 1 and its ground-band discussion, pp.5–6;
the scalar-normalized model and norm error in §4.3, (4.29)–(4.31),
p.22. The multiplicity assertion follows from the ordered-eigenvalue
comparison with that model. For general positive terms use the actual
unperturbed spectrum.

## Layer 4: exact spectral flow and logical operators

### 4.1 Isolated-band transport with the corrected generator

Apply D9.SpectralFlow's unitary and transport identity to H_s=H₀+sV,
0≤s≤1, and the full isolated band of §3.5. Supply continuous window
endpoints and a uniform positive separation γ using that section's
smallness inequality; verify the C¹ hypothesis. Deduce the rank of this
band equals the unperturbed ground rank, independent of changes of
window endpoints within the same gap. Apply the supplier's path
composition to the permitted interpolation segments. No individual
ground eigenvector basis or inverse of the zero-energy H₀ is chosen.
The general derivative and ordered-unitary construction belongs to
D9.SpectralFlow; this section owns these band-specific hypotheses.

*Needs:* §3.5; TauCetiRoadmap.OperatorAlgebraDynamics D9.SpectralFlow;
Mathlib linear equivalences and orthogonal projections.

**Check.** For Hₛ=diag(0,g)+sX with g>0 inside the regime where
F̂(±g)=−1/(±g), the generator at zero has entries A₀₁=1/g and
A₁₀=−1/g. Thus [A,P] for P=diag(1,0) has both off-diagonal entries
−1/g, agreeing with the derivative of the low-energy projector.

Source: BHM v1 (7.2)–(7.8) and Lemma 7.1, pp.34–35; the original
i/Hermitian inconsistency is resolved by the typed derivative identity.

### 4.2 Quasi-locality of spectral flow in both directions

Verify D9.LiebRobinson's uniform per-site hypotheses for the chosen
decompositions of H₀ and V using its cube-count conversion and the
supported decompositions retained in §2.1. For the ℓ¹ lattice metric,
choose a spatial rate 0<ν<μ/D. A site belongs to at most rᴰ labelled
r-cubes, each of volume at most rᴰ and diameter at most D(r−1), so
for the chosen interactions Φ₀ and Ψ representing H₀ and V prove

    N_ν(Φ₀) ≤ 4ᴰ g exp(νD),
    N_ν(Ψ) ≤ J Σ_(r≥1) r^(2D) exp(νD(r−1)−μr) =: J_LR.

The series converges since νD<μ, uniformly in L, including the r=L
labels. Subadditivity gives N_ν(Φ₀+sΨ)≤4ᴰg exp(νD)+J_LR and
N_ν(Ψ)≤J_LR for all s∈[0,1]. Apply D9.SpectralFlow at rate ν, not
by identifying the cube decay rate with the spatial one. The upper
local-norm bound on G_A is an additional family hypothesis and does
not follow from G_A²≥G_A.
Apply D9.SpectralFlow's forward/inverse quasi-locality and supported
generator approximants with these constants. Express the resulting
superpolynomial function and region/cardinality factors in the lattice
model, uniformly in L and s. This section owns the TQO-family verification
and specialization; the generic quasi-locality theorem has sole owner
D9.SpectralFlow. Exact-filter tails are not promoted to exponential ones.

*Needs:* §§2.1, 4.1; TauCetiRoadmap.OperatorAlgebraDynamics §§D9.LiebRobinson and D9.SpectralFlow;
Mathlib Bochner integrals, commutator norms and decay estimates.

Source: BHM v1 (7.12)–(7.17) and Lemma 7.2, p.37.

### 4.3 Dressed logical algebra and isolated excitation bands

For actual logical/ribbon operators O_i construct O_i(s)=U_sO_iU_s†.
Prove products, adjoints, exact commutation/anticommutation, compressed
band action and expectation values are transported. Combine §4.2 with
conditional expectations to produce quasi-local supported approximants
with explicit errors. Transport an isolated excitation band only when
its separation assumption from §3.5 holds, proving the source defect-
creation relation using its actual spectral projector. These statements
do not assert every split ground-band vector is an exact ground state or
give a stochastic threshold or a universal gate set.

*Needs:* §§4.1–4.2; Mathlib unitary conjugation, operator algebras and projections.

Source: BHM v1 (7.9)–(7.11), p.36.

## Layer 5: actual toric-code application

### 5.1 Prove toric consistency and apply stability

Use the actual C₂ toric model and CSS comparison of
FiniteGroupLatticeAnyons, with edge-to-site coarse-graining explicit.
Prove both TQO conditions on contractible squares with collars from the
actual stabilizer groups and cellular chain complex: every supported
stabilizer in A is generated in B, and nontrivial logical cycles require
macroscopic length. Track the allowed scale and small torus exceptions.
Apply §3.5 and Layer 4 to the actual ground band and electric/magnetic
ribbons, retaining their intersection anticommutation and quasi-local
approximations. Compare the projector versus affine energy normalization
before stating the gap. Reproduce §1.2's failure-of-consistency control.
No hypothesis is discharged by saying the excitations are anyons; the
source explicitly identifies that general anyon argument as informal.

*Needs:* §§1.2, 3.5, 4.1–4.3;
TauCetiRoadmap.FiniteGroupLatticeAnyons §§0.1–0.2, 1.1–1.2, 2.2, 4.2;
TauCetiRoadmap.QuantumErrorCorrection §§3.1–3.3, 4.1–4.2;
Mathlib cellular cycles, finite stabilizer groups and Pauli operators.

Source: BHM v1 §§2.3–2.4, pp.10–11; Kitaev v1 §1, pp.2–6,
(1)–(4), for the finite toric model.

## Scope and ownership

This roadmap owns the full TQO conditions, local block-diagonalization,
Hamiltonian flow, uniform band theorem and toric stability application.
OperatorAlgebraDynamics owns generic spin locality/Lieb–Robinson,
commutator closure for decaying decompositions, second-order conjugation
and exact finite-volume spectral flow. The
finite-group lattice roadmap retains its finite gauge/ribbon/protected-
state construction and QuantumErrorCorrection its general code theory.

Nonabelian quantum-double TQO conditions must be proved from their actual
model before using this theorem; no general physical-model classification
or all-anyon hypothesis is asserted here. Thermodynamic ground-state phase
classification, thermal memory lifetime, stochastic fault-tolerance
thresholds and braid-gate universality are outside scope. Spectral stability
and exact quasi-local band transport are specific mathematical results,
not those broader physical claims.

## Exact supplier contracts

### From OperatorAlgebraDynamics

Use D9.Core for native local spin algebras, support inclusions, partial traces,
finite-volume Hamiltonians/dynamics and interaction comparison. Use
D9.LiebRobinson, D9.SecondOrder and D9.SpectralFlow for the actual
finite-volume locality, commutator decomposition and nonlinear conjugation
remainder, and exact isolated-band unitary, respectively. D9.LiebRobinson
supplies the periodic cube and collar geometry, decomposition decay class
and weighted per-site estimates. Its interval-only cardinality-norm
comparison is not assumed for cubic interactions.

### From QuantumErrorCorrection and FiniteGroupLatticeAnyons

Use the code/stabilizer/CSS statements and actual C₂ finite lattice model.
This roadmap proves the local/global consistency and geometric macroscopic-
code bounds needed for stability; they are not supplied by a categorical
braid comparison or by the word topological.

### From Mathlib and Tau Ceti

Use `TauCeti.Analysis.CStarAlgebra.QuantumSpin.LocalAlgebra` and the
native declarations `TauCeti.QuantumSpin.inclusion_inclusion`,
`commute_inclusion_inclusion`, `partialTrace`, `partialTrace_inclusion`,
`expectation`, `expectation_expectation` and
`Matrix.PosSemidef.quantumSpinPartialTrace`. Use Mathlib's
`Unitary.conjStarAlgAut` for dressed operators; its product/commutation
identities are sanity checks. Use native finite-dimensional Hilbert operators,
C*-matrix norms, positive
and self-adjoint spectral calculus, partial traces, finite sums, convergent
series, Bochner integrals, Schwartz Fourier theory, smooth cutoffs and
linear operator ODEs. The exact filter and ordered unitary are explicitly
constructed in D9.SpectralFlow, with the −2π frequency adapter and the
correct Hermitian generator. No private spectral or support carrier is
introduced in place of these APIs.

## References

- Bravyi, Hastings and Michalakis (BHM), [Topological quantum order:
  stability under local perturbations](https://arxiv.org/abs/1001.0344v1),
  fixed arXiv v1, with printed theorem/equation/page locators above.
  TQO-2 is equality of reduced kernels. With the positive-frequency
  transform, the filtered A is anti-Hermitian, the source's D=iA is
  Hermitian, and the corrected transport is U′=AU (equivalently U′=−iDU).
- Bravyi, Poulin and Terhal (BPT), [Tradeoffs for reliable quantum information
  storage in 2D systems](https://arxiv.org/abs/0909.5200v1), Corollary 1
  and Figure 2, pp.3–4; Lemma 1, p.4; Lemma 2, p.5.
- Kitaev, [Fault-tolerant quantum computation by anyons](https://arxiv.org/abs/quant-ph/9707021v1), §1, pp.2–6, (1)–(4): finite
  toric stabilizers, logical cycles and the commuting Hamiltonian; use
  FiniteGroupLatticeAnyons for its actual construction.
- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS 2015,
  §8.27.13, p.274, motivates the anyon application. This is a stability extension,
  not a claim that EGNO states the displayed band theorem.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
