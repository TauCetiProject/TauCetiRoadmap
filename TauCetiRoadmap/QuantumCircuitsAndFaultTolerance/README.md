# Roadmap: quantum circuits, compilation and fault tolerance

**Summary.** Build finite quantum-channel and circuit semantics, quantitative
composition and gate compilation, then concatenated-code fault tolerance
for precisely specified local noise. The library starts from native
finite-dimensional Hilbert spaces, CP/Kraus maps and static quantum codes;
its consumers include anyon computation and other concrete gate models.
A correctable subspace is not itself an encoding circuit or threshold.

## Conventions

A register indexed by a finite set R has Hilbert space ⊗_(r∈R)ℂ²,
transported through explicit reindexing isometries. Finite qudit registers
use ℂ^p with the same tensor API; the concrete threshold code uses p=17.
Empty registers are
ℂ. Density matrices are positive with trace one. Channels are linear CP
trace-preserving maps; instruments have CP trace-nonincreasing outcomes
whose sum is a channel. Unitary gates act by X↦UXU†. Trace distance uses
one half of the trace norm; diamond distance here is the full norm, so
convert factors of two explicitly. Operator norms are on native Hilbert
continuous maps, not entrywise Matrix norms. No garbage-valued conditional
state at probability zero is used.

## Layer 0: finite registers, channels and norms

### 0.1 Registers, tensor/reindexing and initialized ancillas

Construct register Hilbert spaces, basis strings, tensor splitting and
reindexing with inverse/naturality laws. Define isometric code embeddings
and their range projections. Construct initialized density states,
partial trace, adjoining |0⟩ and discarding a register, with positivity,
trace and tensor laws. Mixed-state ancillas and purification are included;
no cloning map is assumed. Use existing native partial traces through an
explicit basis/tensor adapter.

*Needs:* QuantumFoundations §6.1; Mathlib PiTensorProduct, TensorProduct, EuclideanSpace and LinearIsometryEquiv.

### 0.2 Channels, finite instruments and circuit primitives

Build finite CP/trace-preserving maps and their Kraus representations,
composition and tensor laws, unitary channels, preparation and discard.
Construct finite instruments, outcome-register channels and classical
controlled operations; prove probabilities sum to one, Lüders formulas,
postselection when probability is positive, and coarse-graining. A
recorded instrument is a linear channel before branch normalization.

*Needs:* §0.1; CStarAlgebras §4.1, §4.3; QuantumFoundations §2.1, §2.3.

### 0.3 Trace norm, diamond norm and uniform error controls

Construct the Schatten trace norm from singular values and the completely
bounded trace/diamond norm for finite register superoperators. Prove the
ancilla dimension stabilization, tensor multiplicativity,
submultiplicativity and norm one for channels, including changing input
and output dimensions. Prove trace-distance contraction, classical total
variation bounds, purification controls and
‖Ad U−Ad V‖diamond≤2‖U−V‖operator. Prove a projection leakage bound
‖(1−P)Uψ‖²≤ε² when the ideal isometry's image lies in P and its
operator difference from U is at most ε. Retain arbitrary reference
systems in the statement. Construct these finite norm facts here rather
than treating a norm satisfying the desired axioms as a missing supplier.

*Needs:* §0.1, §0.2; Mathlib finite-dimensional spectral theory, singular values through positive square roots, ContinuousLinearMap and tensor products.

## Layer 1: circuits and compositional semantics

### 1.1 Finite adaptive circuits and location semantics

Define a circuit with finite live registers, layers of disjoint bounded
locations, signed unitary instructions, preparations, measurements,
classical controls and discard. Include identity/idling locations.
Construct its outcome-register channel by composition, tensor and
reindexing, with concatenation, disjoint parallelization, renaming and
branch-forgetting laws. Keep classical measurement history and quantum
state distinct. Define qubit count, depth, gates and locations, including
input/output and preparation costs.

*Needs:* §0.1, §0.2; Mathlib finite directed acyclic graphs or an explicit finite layer list.

### 1.2 Telescoping channel errors and instrument leakage

Prove an s-location replacement bound by the sum of the diamond errors,
including adaptive classical controls and a reference system. Prove the
corresponding output total variation bound. Analyze a successful
instrument as an unnormalized CP map; convert its error to a normalized
state bound only with an explicit lower probability bound. Construct
flagged erasure/replacement channels and bound the combination of small
channel error and rare loss. No probability distribution is assigned to
a nonpositive general fault-path expansion.

*Needs:* §0.2, §0.3, §1.1.

### 1.3 Circuit families and bounded-error computation

Define finite classical descriptions, uniform circuit families,
classical basis input, output measurement and bounded-error acceptance.
Define polynomial resource bounds and the resulting circuit-model BQP
language class. Prove error amplification by independent copies and a
majority output, explicit padding with spare |0⟩ qubits, and invariance
under a compiler with polynomial classical/resource overhead and a
specified accumulated error. Separate this class from arbitrary
nonuniform Hilbert-space existential maps.

*Needs:* §1.1, §1.2; Mathlib Computability.TuringMachine and finite probability/binomial bounds.

## Layer 2: inverse-closed gate compilation

### 2.1 Instruction sets, nets and approximate words

For fixed d and a finite inverse-closed set in SU(d), construct signed
words, evaluation, inverse/reversal and lengths. Assume its generated
subgroup dense in SU(d). Compactness gives a fixed sufficiently fine
finite ε₀-net made of words; prove the finite maximum base length.
The constants depend on this instruction set and d. Extend to finite
products SU(d₁)×⋯×SU(d_m), using the maximum operator metric and component
commutators, with actual generators jointly dense in the product.
Individual factor density is not the hypothesis.

*Needs:* Mathlib unitary/special-unitary matrices, compactness, finite products and continuous operator norms; RepresentationTheory.LieGroups §0.4, §2.3.

### 2.2 Balanced commutators and the recursive word theorem

For small U near identity in SU(d) obtain its small traceless Hermitian
logarithm H with U=exp(iH). Construct Hermitian F,G with [F,G]=−iH and
norms ≤C_d√‖H‖. The group commutator of exp(iF),exp(iG) has logarithm
−[F,G] to second order and approximates U to order ‖H‖^(3/2).
Prove the perturbed-commutator cancellation estimate and inverse-word
error. Construct recursion with ε_(n+1)≤Cε_n^(3/2), l_(n+1)≤5l_n;
choose ε₀ with C²ε₀<1 and solve the recurrences. Obtain length
O((1+log(1/ε))^(log 5/log(3/2))) for fixed d/instructions, with explicit
constants and the small-accuracy range. The source's [F,G]=iH combined
with this commutator convention would approximate exp(−iH); fix the
sign. Use a safe verified dimension constant for the balanced construction,
not an unverified optimization of a displayed square-root estimate.

*Needs:* §2.1; Mathlib matrix exponential, spectral theory and normed-algebra series.

### 2.3 Effective compiler and finite arithmetic precision

Specify polynomial-time computable gate entries and target approximations
with certified rational error bounds, a supplied
finite base net, and certified finite-precision implementations of logs,
Hermitian diagonalization and balanced commutators. Propagate rounding
through each recursion with rational error budgets and prove termination
at requested positive rational ε. Provide a polynomial bit-cost bound
in log(1/ε), allowing a larger exponent than arithmetic-operation counts.
Track a compressed expression DAG separately from an expanded output
word: the latter costs at least its length to emit. The source's
O(log^2.71(1/ε)) arithmetic/DAG count is not an expanded-word or bit
runtime theorem; its omitted precision analysis is a construction target
here. Preserve finite-entry representation hypotheses throughout.

*Needs:* §2.1, §2.2; Mathlib Computability.TuringMachine, rational arithmetic and finite algorithm encodings.

### 2.4 Gate-set transfer and global compilation

Prove arbitrary finite-register unitaries can be decomposed into local
one/two-qubit operations, with explicit count; a dense two-qubit set then
simulates any fixed finite universal gate set. Incorporate swaps and a
specified routing graph with proven resource overhead. Compile circuits
with per-location error ε/max(1,v) and telescope. For constant target
accuracy δ, keep a finite bound S(δ) on the block word length; this is the
bound used by the threshold transfer, distinct from arbitrarily small
algorithmic accuracy.

*Needs:* §1.1–1.3, §2.3; Mathlib finite-dimensional linear algebra and tensor products.

## Layer 3: concatenated-code fault tolerance

### 3.1 Computation codes and verified elementary procedures

Construct the degree-4 polynomial computation code on 13 qupits over
𝔽₁₇, with evaluation points 1,…,13 and logical basis indexed by f(0).
Normalize the sum over the 17⁴ polynomials with the specified constant
term. Build the qudit CSS/Pauli and Knill–Laflamme adapter from actual
finite-field evaluation maps; prove correction of two errors. The
degree-8 intermediate code still corrects two errors. Construct literal
circuits for generalized NOT, CNOT, nonzero multiplication, phase,
Fourier, Toffoli, swap, preparation and discard; include the source
degree-reduction and encoded correction gadgets. Prove universality,
encoding/decoding, correction of arbitrary inputs into the code, and
spread l=1 for the source polynomial route. Calculate a finite rectangle
location bound A from those circuits, with d_err=2 and k=2. Source CSS
gadgets have spread at most four: do not substitute a one-error binary
code and claim the same threshold proof applies. Embed a 17-level system
in five qubits, extend each fixed gate unitarily on the unused complement,
and prove the initialized/decoded channel adapter; this connects the
qudit computation code to qubit instruction-set transfer. A static
distance theorem does not provide these circuit/spread contracts.

*Needs:* §0.2, §1.1, §2.4; QuantumErrorCorrection §2.1–2.3, §3.1–3.3, §4.1, §4.2.

### 3.2 Recursive simulations, sparse faults and sufficient thresholds

Define concatenation levels, blocks, rectangles, sparse fault patterns
and the decoded logical comparison. Prove that sparse faults keep errors
correctable using the actual spread bound. For independent probabilistic
faults derive the bad-rectangle recurrence from at least k+1 bad children.
For general local channel noise expand as signed linear fault-path terms
and bound their norms; those terms are not themselves channels. Use a
positive sufficient η satisfying 2ηA≤1 and
e·binom(A,k+1)(2η)^(k+1)<2η, and choose δ>0 for a strict exponent
improvement. Derive a safe closed-form smaller threshold by taking the
appropriate k-th root; do not copy the source's displayed
(1/2)e^(−k)binom(A,k+1)^(−k) as an algebraic solution of that inequality.
For B=binom(A,k+1)>0 a concrete safe choice is
η₀=(1/4)min(1/A,(eB)^(−1/k)), with positive A and k; prove its
sufficient inequalities. The source formula may be a conservative
sufficient bound, so no contradiction follows merely because it is not
the boundary root. Give the good and bad operator bounds and their
global v-rectangle sum.

*Needs:* §0.3, §1.2, §3.1; Mathlib finite sums, binomial coefficients and elementary real inequalities.

### 3.3 Local-channel threshold and uniform resource bounds

Assume each layer's noise is the tensor of bounded-location channels,
each diamond-close to identity by η, with time dependence and arbitrary
local faults allowed. No unbounded spatial/environmental correlation is
in this hypothesis. Include idling, preparation, measurement and discard
in the location model. Prove a positive threshold and an r-level
simulation whose additional classical output error is at most ε, using
the good/bad decomposition. Bound space, time and gate overhead by
polylog(v/ε) after replacing the logarithm argument by a positive guarded
quantity. Prove the probabilistic version with its own independent fault
hypothesis. Threshold constants fix code, spread and gadgets, not the
size of the target circuit. Arbitrarily correlated rare faults are not
covered by an independent-fault theorem.

*Needs:* §1.1–1.3, §3.2.

### 3.4 Universal gate-set transfer and operational consumers

Compile each code gate to a fixed block of S(δ) instructions from another
finite universal inverse-closed set, with clean preparation and discard
available. Choose δ and η with S(δ)η+δ<η_code; prove a positive transferred
threshold without relying on an unattained maximum over δ. Transfer the
logical success and polylog overhead statements. Give a theorem for a
concrete operational model supplying uniformly local channel errors and
primitives, with its actual compiler and routing constants. A dense group
representation or a static spectral gap alone does not meet that contract.

*Needs:* §1.2, §2.4, §3.3.

## Scope and ownership

This charter owns finite channel/circuit semantics, diamond-norm controls,
inverse-closed gate compilation with certified precision, concrete
fault-tolerant computation codes and the local-noise threshold.
QuantumErrorCorrection retains static codes, their detection/correction
and distance bounds. CStarAlgebras owns generic CP/Kraus and operator-space
theory; QuantumFoundations owns Hilbert/instrument postulates and tensor
state theory. Their actual finite adapters are built here. General
non-Markovian/environment-correlated thresholds, an optimal threshold
number, universal hardware claims and thermal lifetimes are outside this
specified local-channel model.

## References

- D. Aharonov and M. Ben-Or, arXiv:quant-ph/9906129: Sections 2–9,
  computation-code gadgets, sparse fault paths, general local noise and
  transfer with preparation/discard. Exponential-correlation and geometric
  threshold extensions have different contracts and are not asserted here.
- C. Dawson and M. Nielsen, arXiv:quant-ph/0505030, version 2 source:
  finite inverse-closed gates, balanced commutators, recursive length and
  arithmetic costs. The finite-precision bit analysis is explicitly part
  of the target rather than a claim that the article proves it.
