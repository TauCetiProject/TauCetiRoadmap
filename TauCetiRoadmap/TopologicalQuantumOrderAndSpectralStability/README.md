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

Construct periodic cubic blocks, embedded proper blocks, collars, distances
and diameter using the actual site geometry. Prove overlap, enlargement,
covering and counting estimates uniformly in lattice size, with all
wraparound and small-size exceptions explicit. Insert local observables
with native support inclusions. Reuse inclusion_inclusion, commute_inclusion_inclusion,
partialTrace, partialTrace_inclusion, expectation, expectation_expectation
and Matrix.PosSemidef.quantumSpinPartialTrace from the native QuantumSpin
local algebra. Develop the new norm contraction of expectations, cube
geometry/counting and finite-volume bounded-dimension tensor comparisons. Treat heterogeneous local spaces through
a fixed bounded-dimension tensor model and give the constant-dimension
QuantumSpin adapter.

*Needs:* TauCetiRoadmap.OperatorAlgebraDynamics D9.Core;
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

Source: BHM v1 Lemma 2.1, §2.3, p.10, and §2.4, p.11;
BPT v1 Corollary 1 and its cube-enlargement argument, p.3, Lemma 1
(Disentangling), p.4, and Lemma 2 (Union), p.5.

## Layer 2: local decompositions and relative bounds

### 2.1 Decaying decompositions with retained support data

Use D9.LiebRobinson's supported (J,μ,α)-decaying decomposition data,
with the periodic cubes and support adapter of §0.1. Develop finite
range, sums, collar enlargement, support truncation and the volume-bound
remainder. Prove conversion between per-block bounds and weighted per-site
bounds with the actual dimension-dependent counting constants. Track
losses of decay rate and polynomial powers; representations of the same
operator are not identified without a comparison theorem. An extensive
operator can have small local strength and large global norm.

*Needs:* §0.1; TauCetiRoadmap.OperatorAlgebraDynamics D9.LiebRobinson;
Mathlib finite sums, norm inequalities and exponential functions.

Source: BHM v1 Definitions 4.1–4.2 and Lemmas 4.2–4.3, pp.18–20.

### 2.2 Local commutators and second-order conjugation

Apply D9.SecondOrder to actual anti-Hermitian supported S and to
H₀,W,V satisfying the displayed local-strength hypotheses. Verify its chosen-support, overlap,
local-strength and collar hypotheses using §2.1; carry its actual remainder
terms and finite-volume boundary error into §3.4. In dimension two use
α,β≥6 and K≤c₁(μ), yielding order JK² r exp(−μr/2); retain all losses
in the flow recurrence. The generic commutator/exponential construction
and second-order theorem have their sole owner in D9.SecondOrder; this
section owns the Hamiltonian-flow application and support adapter.

*Needs:* §2.1; TauCetiRoadmap.OperatorAlgebraDynamics D9.LiebRobinson,
D9.SecondOrder; Mathlib commutators and operator exponentials.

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
commutation outside its block. Prove the actual recursion, convergence,
strength bounds and dependence on W,V. This is not inversion of H₀ on
its whole space, where it has a kernel.

*Needs:* §§0.2, 1.1, 2.1–2.2, 3.1;
Mathlib restricted linear inverses, convergent series and operator norms.

Source: BHM v1 Lemma 5.1, Propositions 5.1–5.2, (5.4) and (5.11)–(5.19),
pp.23–28.

### 3.3 Resetting supports and transformed block-diagonal terms

Construct the local decomposition of [S,H₀+W]+V with each term
block-diagonal relative to P, including the source local/global reset
comparison, boundary remainder and collar enlargement. Prove its strength,
polynomial/decay-rate conversion and finite-volume norm bounds. Verify
that repeated support changes preserve the actual operator sum and its
support assertions; this is the bridge used at every flow step.

*Needs:* §§1.1, 2.1–2.2, 3.2;
Mathlib finite sums and norm-convergent series.

Source: BHM v1 Corollary 5.1, p.29, and Lemmas 4.2–4.3, pp.19–20.

### 3.4 Multiscale Hamiltonian flow

Construct the finite sequence of actual unitary conjugations sending
H₀+V, up to explicit scalar shifts, to H₀+W(n)+V(n)+E(n). Prove the
source coupled recurrences for local strengths J(n),J_d(n), decay μ(n)
and global remainder ‖E(n)‖, including the reset and second-order terms.
Choose the positive slack exponent and stopping scale explicitly; μ loses
approximately a factor two per step and cannot be kept fixed, and the
slack cannot be set to zero. Use an actual recurrence θ=2(1−ε)<2
and a positive decay lower bound b^n with b<1/2. Choose small ε and the
decay slack so log θ/(log θ−log b)>3/8, then balance θ^n against Lb^n;
do not replace θ by 2 or μ(n) by μ2^(−n) as exact equalities. Prove threshold and termination estimates
uniformly in L. Derive a stated polynomial-volume times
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
geometry, never on L,S,G,V or J. The prototype states the native periodic-
cube, full/collared ground-projector and both TQO hypotheses explicitly.
The source writes out the D=2 proof; constructing and tracking the fixed-D
counting extension is part of §§2.1–3.4, not a claim that that proof is in
the paper. For projectors k is integral; for general positive G_A it need not be.
Prove the isolated low-energy band has the rank of P along H₀+sV,
0≤s≤1, when the explicit separation inequality holds. Give the gap above
that whole band and its width ≤2δ(L). For any fixed excited band specify
the stronger smallness/separation inequality before transporting it;
large excited bands can overlap. Retain both TQO hypotheses, the
constant-scale collar restrictions, and the scalar energy shift.

*Needs:* §§2.3, 3.1, 3.4;
Mathlib spectral continuity, finite-dimensional projections and real intervals.

Source: BHM v1 Theorem 1, p.5, and proof §4.3, pp.20–22; its proof's general positive-term convention is
separate from the introduction's integer projector spectrum.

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

Source: BHM v1 (7.2)–(7.7) and Lemma 7.1, pp.34–35; the original
i/Hermitian inconsistency is resolved by the typed derivative identity.

### 4.2 Quasi-locality of spectral flow in both directions

Verify D9.LiebRobinson's uniform per-site hypotheses for the chosen
decompositions of H₀ and V by the cube-count conversion in §2.1, with
N_μ(H₀)≤a and N_μ(V)≤J_LR. The upper local-norm bound on G_A is
an additional family hypothesis and does not follow from G_A²≥G_A.
Apply D9.SpectralFlow's forward/inverse quasi-locality and supported
generator approximants with these constants. Express the resulting
superpolynomial function and region/cardinality factors in the lattice
model, uniformly in L and s. This section owns the TQO-family verification
and specialization; the generic quasi-locality theorem has sole owner
D9.SpectralFlow. Exact-filter tails are not promoted to exponential ones.

*Needs:* §§2.1, 4.1; TauCetiRoadmap.OperatorAlgebraDynamics
D9.LiebRobinson, D9.SpectralFlow;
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
second-order conjugation and exact finite-volume spectral flow. The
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
finite-volume locality, nonlinear conjugation remainder and exact isolated-
band unitary. D9.LiebRobinson defines the decomposition decay class and spatial per-site
norm independently of this consumer. Its interval-only cardinality-norm
comparison is not assumed for cubic interactions.

### From QuantumErrorCorrection and FiniteGroupLatticeAnyons

Use the code/stabilizer/CSS statements and actual C₂ finite lattice model.
This roadmap proves the local/global consistency and geometric macroscopic-
code bounds needed for stability; they are not supplied by a categorical
braid comparison or by the word topological.

### From Mathlib and Tau Ceti

Use TauCeti.Analysis.CStarAlgebra.QuantumSpin.LocalAlgebra:
TauCeti.QuantumSpin.inclusion_inclusion, commute_inclusion_inclusion,
partialTrace, partialTrace_inclusion, expectation, expectation_expectation
and Matrix.PosSemidef.quantumSpinPartialTrace. Use Mathlib's
Unitary.conjStarAlgAut for dressed operators; its product/commutation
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
