# Roadmap: quantum circuits, compilation and fault tolerance

**Summary.** Build finite quantum-channel and circuit semantics, quantitative
composition and gate compilation, then concatenated-code fault tolerance
for precisely specified local noise. The library starts from native
finite-dimensional Hilbert spaces, CP/Kraus maps and static quantum codes;
its consumers include anyon computation and other concrete gate models.
A correctable subspace is not itself an encoding circuit or threshold.
Headlines: the Solovay–Kitaev bound, words of length
O((1 + log(1/ε))^(log 5/log(3/2))) approximating every element of SU(d)
from a finite inverse-closed dense instruction set; and the threshold
theorem, a positive η₀ such that every circuit is simulated with
polylogarithmic overhead under local noise of strength η ≤ η₀. In particular,
it supplies the conditional fault-tolerant braid simulation of
TopologicalQuantumComputationAndBraidUniversality under its local-noise hypothesis.

It builds on QuantumFoundations and CStarAlgebras (states, instruments,
CP maps), OperatorIdeals and TraceInequalitiesAndQuantumEntropy (the trace
norm and its contraction), QuantumErrorCorrection (static codes) and
SatisfiabilityComplexity (polynomial time), and it feeds
TopologicalQuantumComputationAndBraidUniversality. Layer 0 builds
registers, channels, the diamond norm and qudit CSS codes; Layer 1
circuits and error accumulation; Layer 2 gate compilation; Layer 3
polynomial computation codes and the threshold.

## Conventions

A register indexed by a finite set R has Hilbert space ⊗_(r∈R)ℂ²,
transported through explicit reindexing isometries. Finite qudit registers
use ℂ^p with the same tensor API; the polynomial codes of Layer 3 use a
prime p. Empty registers are
ℂ. Density matrices are positive with trace one. Channels are linear CP
trace-preserving maps; instruments have CP trace-nonincreasing outcomes
whose sum is a channel. Unitary gates act by X↦UXU†. Trace distance uses
one half of the trace norm; diamond distance here is the full norm, so
factors of two are converted explicitly. Total variation distance between
outcome distributions is the full ℓ¹ distance, as in Aharonov–Kitaev–Nisan
§5.1. Operator norms are on native Hilbert
continuous maps, not entrywise Matrix norms. No garbage-valued conditional
state at probability zero is used.

## Layer 0: finite registers, channels and norms

### 0.1 Registers, tensor/reindexing and initialized ancillas

Construct register Hilbert spaces, basis strings, tensor splitting and
reindexing with inverse/naturality laws. Define isometric code embeddings
and their range projections. Construct initialized density states,
partial trace, adjoining |0⟩ and discarding a register, with positivity,
trace and tensor laws. Mixed-state ancillas and purification are included;
no cloning map is assumed. The partial trace is QuantumFoundations §6.1's,
transported through the basis/tensor adapter.

*Needs:* QuantumFoundations §6.1; Mathlib PiTensorProduct, TensorProduct, EuclideanSpace and LinearIsometryEquiv.

### 0.2 Channels, finite instruments and circuit primitives

Build finite CP/trace-preserving maps and their Kraus representations,
composition and tensor laws, unitary channels, preparation and discard.
Construct finite instruments, outcome-register channels and classical
controlled operations; prove probabilities sum to one, Lüders formulas,
postselection when probability is positive, and coarse-graining. A
recorded instrument is a linear channel before branch normalization.

*Needs:* §0.1; CStarAlgebras §4.1, §4.3; QuantumFoundations §2.1, §2.3.

### 0.3 The diamond norm and uniform error controls

The trace norm ‖X‖₁ = Σᵢ σᵢ(X) of an operator between finite registers is
the finite Schatten norm at p = 1 of OperatorIdeals OI-B47–OI-B52; on
matrices it is Tau Ceti's `TauCeti.matrixLpGauge 1`, with
`TauCeti.matrixLpGauge_eq_singularValues_sum`, the triangle inequality
`TauCeti.matrixLpGauge_add_le` and the duality
`TauCeti.exists_norm_le_one_and_trace_mul_eq_matrixLpGauge_one`. The
contraction ‖ΦX‖₁ ≤ ‖X‖₁ for Hermitian X and positive trace-preserving Φ is
TraceInequalitiesAndQuantumEntropy §3.2. This section owns the diamond
norm. For a superoperator T : L(N) → L(M) between finite registers define
‖T‖♦ as the supremum of ‖(T ⊗ id_(L(G)))X‖₁/‖X‖₁ over X ≠ 0, with an
ancilla G of dimension dim N. Prove (Aharonov–Kitaev–Nisan §5.3,
Definition 8 and Lemma 12, parts 1–6): every ancilla of dimension at least
dim N gives the same value; ‖Tρ‖₁ ≤ ‖T‖♦‖ρ‖₁; ‖TR‖♦ ≤ ‖T‖♦‖R‖♦;
‖T ⊗ R‖♦ = ‖T‖♦‖R‖♦; ‖T‖♦ = 1 for every channel, including channels that
change the dimension; and ‖V·V† − W·W†‖♦ ≤ 2‖V − W‖ for operators V, W of
operator norm at most 1, in particular ‖Ad U − Ad V‖♦ ≤ 2‖U − V‖ for
unitaries. For density matrices ρ, σ and a finite measurement with outcome
distributions p, q, prove Σⱼ|pⱼ − qⱼ| ≤ ‖ρ − σ‖₁, with equality for some
projective measurement (Aharonov–Kitaev–Nisan §5.2, Lemma 11). Leakage:
if W : N → M is an isometry whose range lies in the range of a projection
P and U : N → M satisfies ‖U − W‖ ≤ ε, then ‖(1 − P)Uψ‖ ≤ ε for every unit
vector ψ ∈ N, since (1 − P)Uψ = (1 − P)(U − W)ψ.

*Needs:* §0.1, §0.2; OperatorIdeals OI-B47–OI-B52; TraceInequalitiesAndQuantumEntropy §3.2; Tau Ceti `TauCeti.matrixLpGauge`, `TauCeti.matrixLpGauge_eq_singularValues_sum`, `TauCeti.matrixLpGauge_add_le`, `TauCeti.exists_norm_le_one_and_trace_mul_eq_matrixLpGauge_one`; Mathlib ContinuousLinearMap and TensorProduct.

### 0.4 Qudit Pauli errors and CSS codes over 𝔽_p

QuantumErrorCorrection works with qubit Pauli operators and binary codes
only, so the qudit theory used in Layer 3 is stated here. Let p be prime,
w = exp(2πi/p), B|a⟩ = |a + 1 mod p⟩ and P|a⟩ = wᵃ|a⟩ on ℂ^p, and W the
Fourier transform |a⟩ ↦ p^(−1/2) Σ_b w^(ab)|b⟩. Prove (Aharonov–Ben-Or
§3.4, (3.19)–(3.21)):

- the p² operators B^c P^(c′) form an orthonormal basis of the p×p
  matrices for (U,V) = p⁻¹ tr(UV†), with W P^c W⁻¹ = B^(−c) and
  W B^c W⁻¹ = P^c. The sign in the first identity corrects (3.21);
  at p = 3 the shift is inverted, whereas at p = 2 the two shifts agree;
- a recovery map that corrects and detects every tensor product of such
  operators supported on at most t of m positions corrects every error
  channel acting on at most t positions (their Theorem 1, generalized in
  §3.4);
- for linear codes {0} ⊂ C₂ ⊂ C₁ ⊂ 𝔽_p^m such that C₁ and C₂^⊥ correct t
  errors, the states |S_a⟩ = p^(−dim C₂/2) Σ_(w∈C₂) |a + w⟩, a ∈ C₁/C₂, span
  a code of dimension p^(dim C₁ − dim C₂) in (ℂ^p)^⊗m that corrects t
  errors, with the recovery that corrects with respect to C₁, applies W
  in every position, corrects with respect to C₂^⊥ and applies W⁻¹
  (their Theorem 2 with (3.9), generalized in §3.4).
Here C₂^⊥ is the orthogonal complement for the standard dot product on 𝔽_p^m.

*Needs:* §0.2; QuantumErrorCorrection §2.1, §2.2; Mathlib `ZMod`, `Submodule` and `Submodule.dualAnnihilator`.

## Layer 1: circuits and compositional semantics

### 1.1 Finite adaptive circuits and location semantics

Define a circuit as a finite list of layers of disjoint bounded
locations on finite live registers, with signed unitary instructions
(letters in the instruction set and their inverses),
preparations, measurements, classical controls and discard. Every qubit
not acted on in a layer occupies an identity (idling) location, as in
Aharonov–Ben-Or §2.7, Definition 6; the directed-acyclic-graph circuits of
their §2.6, Definitions 3–4, are the layered circuits obtained from a
topological sort. Construct the outcome-register channel by composition,
tensor and reindexing, with concatenation, disjoint parallelization,
renaming and branch-forgetting laws. Keep classical measurement history
and quantum state distinct. Define qubit count, depth, gates and
locations, including input/output and preparation costs.

*Needs:* §0.1, §0.2; Mathlib List.

### 1.2 Telescoping channel errors and instrument leakage

Prove that replacing s locations of a circuit changes its outcome channel
by at most the sum of the s diamond errors, including adaptive classical
controls and a reference system (Aharonov–Kitaev–Nisan §5.4, Lemma 13 and
Theorem 4). Prove the corresponding output total variation bound. Analyze
a successful instrument as an unnormalized CP map; a normalized state bound
follows only with an explicit lower bound on its probability. Construct
flagged erasure/replacement channels and bound the combination of small
channel error and rare loss. A general fault-path expansion has terms that
are not positive maps, so it carries no probability distribution.

*Needs:* §0.2, §0.3, §1.1.

**Checks.**

- One step of the telescoping: AB − CD = A(B − D) + (A − C)D, so
  ‖AB − CD‖ ≤ ‖B − D‖ + ‖A − C‖ when ‖A‖, ‖D‖ ≤ 1. Without the norm bounds
  it fails: A = C = 2·id, B = id, D = 0 gives ‖AB − CD‖ = 2 > 1 = ‖B − D‖.

### 1.3 Circuit families and bounded-error computation

Define finite classical descriptions of circuits, uniform circuit
families, classical basis input, output measurement and bounded-error
acceptance, following Watrous §IV.1 (Definition 2 and the class BQP(a,b)):
a family {Qₙ} is uniform when `IsPolyTime` of SatisfiabilityComplexity
§4.1 holds for the map from 1ⁿ to an encoding of Qₙ. Define polynomial
resource bounds and the circuit-model class BQP = BQP(2/3, 1/3). Prove
error reduction: for polynomial-time computable a, b with a(n) − b(n) ≥
1/p(n) and polynomially bounded q ≥ 2, BQP(a,b) = BQP(1 − 2^(−q), 2^(−q))
(Watrous, Proposition 3), by a majority vote over independent copies and
Hoeffding's inequality. Prove explicit padding with spare |0⟩ qubits,
and invariance of the class under a compiler whose classical part is
`IsPolyTime`, whose resource overhead is polynomial and whose accumulated
error is at most a fixed constant below (a − b)/2. A nonuniform family of
Hilbert-space maps is not in this class by definition.

*Needs:* §1.1, §1.2; SatisfiabilityComplexity §4.1; Mathlib `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`.

## Layer 2: inverse-closed gate compilation

### 2.1 Instruction sets, nets and approximate words

For fixed d, an instruction set is a finite inverse-closed subset of SU(d)
generating a dense subgroup (Dawson–Nielsen §2, the definition of an
instruction set). Construct signed words, evaluation, inverse/reversal and
lengths. Compactness gives, for every ε₀ > 0, a finite ε₀-net of SU(d)
made of words; prove the finite maximum base length l₀(ε₀). The constants
depend on the instruction set and d.

*Needs:* RepresentationTheory.LieGroups §0.4, §2.3; Mathlib `Matrix.specialUnitaryGroup`, `IsCompact` and continuous operator norms.

### 2.2 Balanced commutators and the recursive word theorem

For U ∈ SU(d) near the identity take the traceless Hermitian logarithm H
with U = exp(iH). Construct Hermitian F, G with [F,G] = −iH and
‖F‖, ‖G‖ ≤ C_d√‖H‖ (Dawson–Nielsen §5.2, Lemma 2, eqs. (24)–(25), applied
to −H). The group commutator exp(iF)exp(iG)exp(−iF)exp(−iG) is within
c₁δ³ of exp(−[F,G]) when ‖F‖, ‖G‖ < δ (Lemma 3, eq. (32)); with this sign
convention exp(−[F,G]) = exp(iH) = U, so the commutator approximates U to
order ‖H‖^(3/2). Prove the perturbed-commutator estimate (§4.2, Lemma 1,
eq. (14)) and the inverse-word error. Construct the recursion with
ε_(n+1) ≤ cε_n^(3/2) and l_(n+1) ≤ 5l_n (eqs. (1)–(2)); for ε₀ with
c²ε₀ < 1 solve the recurrences (eq. (4)). Obtain words of length at most
C(1 + log(1/ε))^(log 5/log(3/2)) for 0 < ε < 1, with C depending only on d
and the instruction set (eq. (8) and §5.1). The constant C_d is the one
proved in Lemma 2. This bound is `solovay_kitaev`.

*Needs:* §2.1; Mathlib `NormedSpace.exp`, `Matrix.IsHermitian` and the spectral theorem for Hermitian matrices.

**Checks.**

- For d = 2, F = tσ_x, G = tσ_y: [F,G] = 2it²σ_z, and the group commutator
  of exp(iF), exp(iG) differs from exp(−[F,G]) = exp(−2it²σ_z) by O(t³) but
  from exp([F,G]) by about 4t²; so H = i[F,G], that is [F,G] = −iH. With
  Dawson–Nielsen's [F,G] = iH the commutator approximates exp(−iH) = U⁻¹.

### 2.3 Componentwise compilation on finite products

For finite products SU(d₁)×⋯×SU(d_m), with the maximum of the component
operator norms and a finite inverse-closed set of tuples whose generated
subgroup is dense in the product (density of each projection is a weaker
hypothesis), prove the conclusion of §2.2 with the same exponent. Proof
route: the ε₀-net of §2.1 for the product; Lemma 2 of §2.2 applied to each
traceless block of a block-diagonal H; Lemma 3 of §2.2 applies verbatim to
block-diagonal Hermitian matrices, hence the recursion of §2.2 runs in the
product. Constants depend on (d₁,…,d_m) and the instruction set.

*Needs:* §2.1, §2.2.

### 2.4 Gate-set transfer and global compilation

A gate set G on k ≥ 2 qudits is universal in the phase-insensitive sense
when G together with all scalar unitaries generates a dense subgroup of U(p^k)
(Aharonov–Ben-Or §6.1, Definition 14). Prove that every unitary on n qubits
is a product of O(n³4ⁿ) two-qubit gates (Barenco et al. §8), and that
the gates of G, extended to m > k qudits, together with all scalar
unitaries generate a dense subgroup of U(p^m) (their Theorem 7, with
Definition 14’s phase convention). Without the scalars the conclusion is
projective density, not density in the full unitary group. Incorporate swaps and a specified
routing graph with proven resource overhead. Compile circuits with
per-location error ε/max(1,v) and telescope with §1.2. For a constant
target accuracy δ, the finite bound S(δ) on the block word length is the
quantity used by the threshold transfer of §3.4.

*Needs:* §§1.1–1.3, §2.2, §2.3; Mathlib TensorProduct and `Matrix.unitaryGroup`.

## Layer 3: concatenated-code fault tolerance

### 3.1 Polynomial computation codes and verified elementary procedures

Fix a degree d ≥ 2, the length m = 3d + 1, a prime p > m and the
evaluation points 1, …, m ∈ 𝔽_p. The polynomial code (Aharonov–Ben-Or
§3.5, (3.22)–(3.23)) has logical basis |S_a⟩, a ∈ 𝔽_p, the normalized sum
of |f(1), …, f(m)⟩ over the p^d polynomials f of degree at most d with
f(0) = a. Prove that it is the CSS code of §0.4 for the evaluation codes
C₁ ⊃ C₂ and that it corrects min(⌊(m − d − 1)/2⌋, ⌊d/2⌋) = ⌊d/2⌋ errors
(their Theorem 3); the code of degree 2d on the same points, reached by
pointwise products, corrects min(⌊(m − 2d − 1)/2⌋, d) = ⌊d/2⌋ errors
(§5, opening). Construct literal procedures for the gate set G₂ of §5.1
(generalized NOT, CNOT, swap, multiplication by c ≠ 0, generalized phase,
Fourier transform with 0 < r < p, generalized Toffoli) together with
encoding, decoding, error correction projecting every input into the
code, degree reduction (§5.3) and encoded error correction (§5.4), and
prove that one fault in a procedure affects at most one qudit of each block
(Theorem 5), so the spread is l = 1 (Definition 16). Prove that G₂ with
phase factors is dense in U(p³) for p > 3 (Theorem 9). Conclude that the
code is a quantum computation code (Definition 15) correcting d_err = ⌊d/2⌋
errors with l ≤ d_err ((7.1)), and set k = ⌊d_err/l⌋ = ⌊d/2⌋. Calculate a
finite integer rectangle location bound A ≥ k+1 from those procedures,
increasing the bound if necessary. The CSS gadgets of
§4 have spread at most four (Theorem 4), so that theorem verifies (7.1)
for those procedures only when the code corrects at least four errors.
The qubit realization and its noise comparison are stated in §3.5.

*Needs:* §0.4, §1.1, §2.4; QuantumErrorCorrection §2.1, §2.2.

**Checks.**

- (d, m, p) = (4, 13, 17): 17⁴ polynomials per logical value; the code
  corrects min(4, 2) = 2 errors and the degree-8 code min(2, 4) = 2;
  k = 2; and 17 ≤ 32 = 2⁵ for the five-qubit embedding.
- (d, m, p) = (2, 7, 11): d_err = 1 = l, so (7.1) holds with k = 1.

### 3.2 Recursive simulations, sparse faults and sufficient thresholds

Define concatenation levels, blocks, rectangles, sparse fault patterns and
the decoded logical comparison (Aharonov–Ben-Or §§7.2–7.4, Definitions
17–18). Prove that (r,k)-sparse fault paths with kl ≤ d_err keep the error
(r,d_err)-sparse (Lemma 8). For independent probabilistic faults derive
the bad-rectangle recurrence from at least k+1 bad children under the
threshold condition binom(A,k+1)η^(k+1) < η (Definition 19, Lemma 10). For
general local channel noise expand into fault-path terms E′ = E − (1 − η)I
with ‖E′‖♦ ≤ 2η ((8.2)–(8.3)); these terms are not channels. Under the
condition e·binom(A,k+1)(2η)^(k+1) < 2η ((8.5)) together with 2ηA ≤ 1, and
δ > 0 with e·binom(A,k+1)(2η)^(k+1) < (2η)^(1+δ) ((8.9)), prove the good
and bad operator bounds (8.8) and the global v-rectangle bound (8.11)
(Lemma 11). With A ≥ k+1, B = binom(A,k+1) ≥ 1, prove that
η₀ = (1/4)min(1/A, (eB)^(−1/k)) satisfies 2η₀A ≤ 1/2 and
eB(2η₀)^k ≤ 2^(−k) < 1, hence (8.5). The source value
η′_c = (1/2)e^(−k)B^(−k) of (8.6) has every η < η′_c satisfying
(8.5) when eB ≥ 1. For k ≥ 2 it is strictly below the root
(1/2)(eB)^(−1/k); for k = 1 it equals that root, and the endpoint
does not satisfy the strict inequality. Sections 3.3–3.4 use η₀ instead,
so their constants remain uniform for 0 < η ≤ η₀; η = 0 is the ideal
simulation and needs no strict fault-path inequality.

*Needs:* §0.3, §1.2, §3.1; Mathlib `Nat.choose`, `Real.exp` and `Finset.sum`.

**Checks.**

- With 2η₀ ≤ (1/2)(eB)^(−1/k): eB(2η₀)^(k+1) ≤ 2^(−k)·2η₀ < 2η₀, and
  2η₀A ≤ 1/2.

### 3.3 Local-channel threshold and uniform resource bounds

Assume each layer's noise is the tensor product, over the locations of the
layer, of channels each within η of the identity in diamond norm, with
time dependence and arbitrary local faults allowed (Aharonov–Ben-Or §2.8,
(2.3)–(2.4)). Locations include idling, preparation, measurement and
discard. Prove the threshold theorem for general noise: for a computation
code as in §3.1, use η₀ > 0 from §3.2. Prove that there are
constants c₀ ≥ 1 and c₁, c₂, c₃ > 0, independent of ε, such that for every
ε > 0 a circuit with n inputs, t time steps, s gates and v locations
computing f with error ε′ is simulated, for 0 ≤ η ≤ η₀, by a circuit on
at most c₀n·log₂^(c₁)(max(2, v/ε)) qudits, with at most
c₀t·log₂^(c₂)(max(2, v/ε)) time steps and
c₀s·log₂^(c₃)(max(2, v/ε)) gates, whose output error is at most ε + ε′
(Lemma 12, Theorem 11 and its proof, (8.16)–(8.17)). Prove the probabilistic version under its
independent-fault hypothesis (Theorem 10). Threshold constants depend on
the code, the spread and the procedures, not on the target circuit. Noise
correlated across locations or carried by an environment between layers
is not of the form (2.3).

*Needs:* §0.3, §§1.1–1.3, §3.2.

### 3.4 Universal gate-set transfer

Let G′′ be a finite inverse-closed instruction set, universal in the
phase-insensitive sense of §2.4, containing
preparation of |0⟩ and discard (Aharonov–Ben-Or §9, opening). Compile each
gate of the computation code to a block of S(δ) instructions of G′′ within
δ (§2.4). For δ < η₀ and η with S(δ)η + δ < η₀, the compiled circuit
satisfies the hypothesis of §3.3 with error rate S(δ)η + δ (Definition 23,
(9.1)); prove the transferred threshold theorem (Theorem 12) for one fixed
δ₀, without using a maximum over δ. A gate model whose noisy primitives
satisfy the hypothesis of §3.3 for the compiled circuit inherits the
conclusion; density of a braid or group representation, or a spectral gap,
does not by itself give that hypothesis.

*Needs:* §1.2, §2.4, §3.3.

**Checks.**

- For S = S(δ₀) > 0 and 0 ≤ δ₀ < η₀, every η with 0 ≤ η < (η₀ − δ₀)/S
  gives Sη + δ₀ < η₀, so the transferred threshold is positive for this
  one δ₀.

### 3.5 Qubit realization and local-noise comparison

For a prime p choose b = ⌈log₂ p⌉, so p ≤ 2^b, and embed ℂ^p isometrically
in b qubits. Extend each fixed qudit gate unitarily on the orthogonal
complement. Define the compression channel by projection onto ℂ^p, with
the complementary branch reset to |0⟩. Prove that compression composed
with the embedding is the identity channel, and that for every local
channel E with ‖E − id‖♦ ≤ η, its compressed channel has the same bound:
‖C ∘ E ∘ ι − id‖♦ ≤ ‖C‖♦‖E − id‖♦‖ι‖♦ ≤ η. Apply this separately at each
location to preserve the tensor-product local-noise hypothesis of §3.3.
This realizes the code of §3.1 using qubit instructions without putting a
noise-model dependency into the construction of that code.

*Needs:* §0.3, §1.1, §3.1, §3.3.

**Check.** For p = 17, b = 5, and 17 ≤ 2⁵; the same construction applies to
all primes in the degree-d family, including p > 31.

## Scope and ownership

This roadmap owns finite channel/circuit semantics, the diamond norm,
inverse-closed gate compilation, the qudit Pauli and CSS theory over 𝔽_p
with the polynomial computation codes, and the local-noise threshold.
QuantumErrorCorrection owns the static qubit codes, their
detection/correction and distance bounds. OperatorIdeals and Tau Ceti own
the trace norm, and TraceInequalitiesAndQuantumEntropy its contraction
under positive trace-preserving maps. CStarAlgebras owns generic CP/Kraus
and operator-space theory; QuantumFoundations owns Hilbert/instrument
postulates and tensor state theory; SatisfiabilityComplexity owns
polynomial-time computability. The finite-register adapters to these are
built here. Bit complexity of compilers, non-Markovian or
environment-correlated thresholds, optimal threshold values and thermal
lifetimes are outside this roadmap.

## References

- D. Aharonov and M. Ben-Or, *Fault-tolerant quantum computation with
  constant error rate*, arXiv:quant-ph/9906129v1 (the only arXiv version),
  cited by the section, equation, definition and theorem numbers of the
  arXiv PDF: §§2.6–§2.8 (Definitions 3–6, (2.3)–(2.4)), §§3.2–§3.5
  ((3.9), (3.19)–(3.23), Theorems 1–3), §4.4 (Theorem 4), §5 (Theorem 5, §5.3,
  §5.4), §6.1 (Theorem 7), §6.3 (Theorem 9), §7 (Definitions 15–19, (7.1),
  Lemmas 8 and 10, Theorem 10), §8 (Definition 21, (8.2)–(8.17), Lemmas 11–12,
  Theorem 11), §9 (Definition 23, Theorem 12).
- C. Dawson and M. Nielsen, *The Solovay–Kitaev algorithm*,
  arXiv:quant-ph/0505030v2: §2 (instruction sets), eqs. (1)–(8), §4.2
  (Lemma 1), §5.1 and §5.2 (Lemmas 2–3, eqs. (24)–(32)). Lemma 2 states
  [F,G] = iH, which with Lemma 3 approximates exp(−iH); §2.2 uses −H.
  The article ignores the precision of arithmetic (end of §3).
- D. Aharonov, A. Kitaev and N. Nisan, *Quantum circuits with mixed
  states*, arXiv:quant-ph/9806029v1: §§5.1–§5.4, Definition 8, Lemmas 11–13,
  Theorem 4.
- J. Watrous, *Quantum computational complexity*, arXiv:0804.3401v1:
  §IV.1 (Definition 2, BQP(a,b)) and §IV.2 (Proposition 3).
- A. Barenco et al., *Elementary gates for quantum computation*,
  arXiv:quant-ph/9503016v1: §8, the Θ(n³4ⁿ) two-bit-gate decomposition.
