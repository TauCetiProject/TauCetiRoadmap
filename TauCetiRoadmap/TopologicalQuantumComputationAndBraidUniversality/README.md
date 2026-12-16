# Roadmap: topological quantum computation and braid universality

**Summary.** Construct the mathematical CS5 anyon computer: finite fusion
Hilbert spaces, their unitary braid actions, the actual three-puncture
qubits and fusion environment, simultaneous six-strand gate compilation,
charge measurement, leakage and fresh-ancilla operations. Prove universality
and the fault-tolerant classical-output simulation for the explicitly
specified operational/local-noise model. An abstract braided category, a
dense braid image and a perturbatively stable Hamiltonian are different
inputs; none supplies a laboratory measurement or noise assumption.

## Conventions and build

CS5 means the SU(2) level-3 theory with q=exp(2πi/5), labels 0,1,2,3,
and elementary punctures labelled 1. The word “5” is the denominator of
the root, not level 5. The positive unitary theory is used, not a Galois
conjugate with indefinite forms. For a triple (a,b,c), admissibility means
an even sum, all triangle inequalities, and a+b+c≤6. Tensor products are
complex Hilbert tensor products; finite fusion sums are orthogonal.

Use native Mathlib linear maps, LinearIsometryEquiv, finite-dimensional
Hilbert spaces and continuous operators. The norm in every approximation
statement is their operator norm; a bare Matrix norm may be entrywise and
is not the intended norm. Matrix formulas are converted through an
orthonormal basis. Composition acts on vectors from right to left. A braid
word contains signed generators; its length counts letters including
inverses, before reduction. All asymptotic constants fix the instruction
set and local dimensions, not the number of encoded qubits.

Layer 0 builds the categorical/coordinate bridge; Layer 1 proves density;
Layer 2 builds the encoding and compiler; Layer 3 builds the actual
instruments; Layer 4 connects these to an explicit circuit/noise model.
The generic circuit/threshold and compact Lie suppliers are specified in
the same contribution. The physical measurement/preparation/noise
conditions in Layer 4 are assumptions of a model, not claims about every
realization of the category.

## Layer 0: fusion Hilbert spaces and the Jones convention

### 0.1 The positive CS5 theory and labelled surfaces

Construct the unitary level-3 quotient, its four simple labels and fusion
rules from the positive Temperley–Lieb path model at δ=2cos(π/5). Fix
unitary trivalent bases, evaluation/coevaluation and ribbon phases. For a
punctured disk with n label-1 punctures and outer label a construct H_n^a
as the fusion Hom space and its orthogonal path basis. Relate it to the
unitary modular-functor disk space by actual natural isometries; build the
puncture, boundary and label adapters, not an equality of carrier names.
Prove zero/unit label and sewing formulas, compatibility with gluing and
basis changes. No general modular-functor uniqueness theorem is needed
for the coordinate construction.

*Needs:* TemperleyLiebOperatorAlgebras §1.1–1.4, §3.1–3.4; TauCetiRoadmap.ModularFunctorsAndAnomalyReconstruction §0.1, §0.2, §2.1, §2.2; Mathlib finite-dimensional inner-product spaces.

### 0.2 Paths, dimensions and six-strand orthogonal summands

Paths start at label 0 and each puncture changes the current label by ±1
within {0,1,2,3}. Construct the finite type of paths, endpoint recursion,
its orthonormal basis and rank formula. Check dim H_3^1=2, dim H_3^3=1,
dim H_6^0=5 and dim H_6^2=8. Sewing two three-puncture disks splits H_6^0
as a four-dimensional (1,1) computational summand plus the one-dimensional
(3,3) summand; H_6^2 has a four-dimensional (1,1) summand and two
2-dimensional (1,3)/(3,1) summands. Construct these embeddings and their
orthogonal projections. The generic nine-dimensional Young module is not
this eight-dimensional admissible root-of-unity quotient.

*Needs:* §0.1; Mathlib Fin, finite sums, orthonormal bases and Module.finrank.

### 0.3 Unitary braid action and the native Hecke adapter

Construct generators on the path bases by local recoupling; prove the
braid/distant relations, unitarity, sewing locality and the unitary
representation H_n^a. Relate it to the actual native type-A Hecke algebra
and its braidHom using ρ(σ_i)=qI−(1+q)e_i, with e_i the orthogonal Jones
projection. Its eigenvalues are −1 and q; record every scalar or inverse
needed to compare a categorical ribbon generator. Prove the 5- and
8-dimensional sectors correspond to the admissible [3,3] and [4,2]
modules. Compute determinant characters from multiplicities (2,3) and
(3,5): det ρ⁰(σ_i)=q³ and det ρ²(σ_i)=−1.

*Needs:* §0.1, §0.2; TypeAHeckeAlgebras §1.1, §1.4, §3.1, §3.2; TemperleyLiebOperatorAlgebras §1.4.

**Checks.** Count the four path dimensions without floating-point rank;
check the generator's quadratic relation and determinant in both sectors;
check every sign against the scalar ribbon adapter.

## Layer 1: actual closed braid images

### 1.1 Irreducibility, infinite projective image and connected restriction

Prove irreducibility of the two admissible six-strand sectors from the
path tower and positive quotient. Prove the projective images are infinite
by restricting to the noncommuting two-dimensional three-strand block.
Its projective generator eigenvalue ratio −q has order 10; the finite
PU(2) subgroup classification and noncommutation exclude cyclic/dihedral
and tetrahedral/octahedral/icosahedral alternatives. Construct the actual
restriction/intertwining maps in each six-strand sector. Positive-dimensional image
modulo the centre is necessary: an arbitrary infinite scalar subgroup is
not a density witness. Apply the compact two-eigenvalue reduction to the
closed images. Build the cyclic-block eigenvalue lemma and the
normalizer/commutant reduction used to establish irreducibility on the
connected derived group.

*Needs:* §0.3; RepresentationTheory.CompactGroups §2.1–2.3; RepresentationTheory.LieGroups §7.13.

### 1.2 SU(5) and SU(8) density with multiplicity exclusions

Identify the connected derived images as SU(5) and SU(8). Supply the
low-dimensional highest-weight exclusions: the 5-dimensional SU(2) and
symplectic alternatives, and the 8-dimensional SU(2), SU(3), Spin,
symplectic and product alternatives. Reciprocal eigenvalue and
multiplicity restrictions exclude the symplectic/orthogonal candidates;
the 8-dimensional multiplicities are 3 and 5, not 4 and 4. Record the
sixth-power reduction explicitly: original eigenvalue ratio −q becomes
q after the sixth power at this root; preservation of distinctness and
multiplicities must be proved, not presumed for arbitrary powers.

*Needs:* §1.1; RepresentationTheory.LieGroups §7.13; RepresentationTheory.LieHighestWeight §6.2.

### 1.3 Joint density and a finite special-unitary instruction set

For ρ=ρ⁰⊕ρ² prove the closure contains SU(5)×SU(8), using the closed
subdirect-product theorem and the nonisomorphic simple adjoint quotients.
Independent surjectivity of two projections does not by itself prove
joint density; the diagonal subgroup is the control. Let Γ be the kernel
of braid exponent sum modulo 10. The determinant calculation places
ρ(Γ) in SU(5)×SU(8). Prove that its closure is the whole product, since
Γ has finite index and the joint identity component is this connected
product. Construct a finite symmetric Schreier generating set of Γ and
its finite instruction matrices, retaining the fixed braid-letter cost.

*Needs:* §0.3, §1.2; RepresentationTheory.LieGroups §7.14; Mathlib Subgroup, topological closure and group homomorphisms.

**Checks.** The diagonal in SU(2)×SU(2) is a proper subdirect product;
finite determinant characters disappear on Γ; six powers of −q do not
mean the original generator already had ratio q.

## Layer 2: encoded registers and simultaneous gate compilation

### 2.1 Three-puncture qubits and the fusion environment

For even k choose disjoint three-puncture disks with outer label 1 inside
a disk with 3k punctures and outer label 0. Construct E_k=(ℂ²)⊗k and the
complementary fusion Hilbert space A_k by sewing. For every unit vector
v∈A_k construct the isometry i_v:E_k→H_(3k)^0, x↦x⊗v followed by the
orthogonal sewing inclusion. Prove inner-product preservation, the
projection onto its range, and compatibility with operations supported
in one or two disks. Require v to be normalized and A_k nonzero; do not
use an arbitrary vector as an injective/isometric encoding. Keep the
larger encoded sector E_k⊗A_k available for mixed or entangled ancillas.

*Needs:* §0.1, §0.2; QuantumFoundations §6.1; QuantumCircuitsAndFaultTolerance §0.1.

### 2.2 The actual two-sector target and ancilla phases

For a two-qubit unitary g define targets g⊕I₁ on H_6^0 and g⊕I₄ on H_6^2
through the actual isometries of §0.2. Normalize each entire target by a
unit scalar to determinant one. Apply joint density to one braid word,
not separate words for the two sectors. Prove that sectorwise scalar
phases act on the fusion environment and leave the logical gate g
common to both components. Construct the resulting unitary change
v↦v′, including its mixed-state extension. State the full-register
approximation relative to g⊗V_env: the fixed subspace i_v(E_k) is not
exactly invariant, and an arbitrary sector phase cannot be discarded
without proving this factorization.

*Needs:* §0.2, §1.3, §2.1; QuantumCircuitsAndFaultTolerance §0.1, §0.2.

### 2.3 Effective simultaneous compiler and word-length bounds

Apply the inverse-closed compiler to SU(5)×SU(8), using componentwise
balanced commutators and the maximum operator metric. Produce one braid
with the sum of the two target errors ≤ε. Prove a polylogarithmic bound
C(1+log(1/ε))^c for 0<ε<ε₀, translated through the fixed Schreier-word
cost; deduce a polynomial bound after enlarging constants. Separate the
mathematical finite-word theorem from a finite-precision effective
compiler. Do not use the 2000 source's displayed condition l≤Cε⁻² as
if it guaranteed success for every shorter l; the target is existence of
a word with a stated upper bound on its length. Establish the classical
input encoding, precision budget and runtime via the generic supplier.

*Needs:* §1.3, §2.2; QuantumCircuitsAndFaultTolerance §2.1–2.3.

### 2.4 One-qubit gates and global circuit compilation

Construct one-qubit gates by the three-strand representation or by
compiling g⊗I as a two-qubit operation using a spare initialized qubit.
Compile an s-gate circuit with a per-gate precision ε/s after replacing
s by max(1,s). Include swaps/routing through explicitly chosen local
braids and track their cost, rather than treating arbitrary distant
pairs as free. Prove the accumulated operator/channel error and retain
ancilla phase updates at every stage. State size/depth bounds with the
geometry and routing assumptions; no constant depth for arbitrary
nonlocal circuits is claimed.

*Needs:* §2.1–2.3; QuantumCircuitsAndFaultTolerance §1.1, §1.2, §2.4.

## Layer 3: measurement, leakage and reset

### 3.1 Charge instruments and computational readout

Construct the orthogonal projectors of a curve's sewing decomposition,
its finite PVM and Lüders instrument, with outcome probabilities and
nonselective channel. For the constant-size disk boundaries used by the
protocol, declare physical charge measurement as an operational input.
Construct logical Z readout in the fixed qubit bases; it is additional
measurement data, not supplied by braiding alone. Prove compatible
charge/readout measurements commute where asserted and identify the
classical-output distribution. Do not assert efficient measurement of
an arbitrary long curve from a finite-dimensional PVM's existence.

*Needs:* §0.1, §2.1; QuantumFoundations §2.1, §2.3; QuantumCircuitsAndFaultTolerance §0.2, §1.1.

### 3.2 Quantitative leakage and successful decoding

For an approximate two-disk operation within ε of the ideal encoded
operation, prove leakage probability ≤ε² on normalized inputs, uniformly
with an arbitrary reference system. Define success as outer labels 1
on both computational disks. Bound the trace/diamond distance of the
unnormalized successful instrument from the ideal operation by Cε;
only normalize a conditioned state when its probability is positive.
A successful branch need not be a pure tensor s′⊗v: use the logical
reduced density operator. Different logical states can become correlated
with the environment after approximation. Treat a label-3 branch as
loss of a two-dimensional logical factor, not a phase error.

*Needs:* §2.2, §2.3, §3.1; QuantumCircuitsAndFaultTolerance §0.2, §0.3, §1.2.

### 3.3 Erasure flags, fresh ancillas and entropy removal

Construct the flagged loss channel, discard the failed physical disk,
insert a freshly prepared label-1 triple, and account for the resulting
fusion environment. Distinguish a maximally mixed replacement from a
known |0⟩ preparation: only the latter gives a clean ancilla. Specify
charge/readout measurement and correction or another explicit cooling
primitive that prepares |0⟩ with a uniform error bound. Prove the
reset/preparation channel laws and constant local resource bounds under
the given hardware primitives. No fresh pure qubit is obtained from
unitaries and a closed maximally mixed supply alone.

*Needs:* §2.1, §3.1, §3.2; QuantumCircuitsAndFaultTolerance §0.1, §0.2, §1.1.

## Layer 4: the operational theorem and its noise contract

### 4.1 An explicit anyon computer and noiseless universality

Define the model by its register/fusion spaces, local braid primitives,
constant-size charge and Z instruments, initialized ancilla stream,
discard and routing operations, with stated uniform resource costs.
Prove simulation of a specified finite universal qubit gate set and
classical output distribution to arbitrary accuracy, with the compiler
bounds and leakage accounted for. Deduce polynomial-overhead simulation
of bounded-error polynomial-size circuit families. Use explicit uniform
classical descriptions; the cardinality of a fusion Hilbert space alone
is not an algorithmic input/output model.

*Needs:* §2.4, §3.1–3.3; QuantumCircuitsAndFaultTolerance §1.1–1.3, §2.4.

### 4.2 Local-noise bridge and fault-tolerant simulation

State a uniform local-channel hypothesis: at each circuit layer the
noise/reset/readout operations factor over the layer's disjoint bounded
locations, with diamond distance at most η from the corresponding ideal
local channels, including idling, preparation and discard. It must hold
on all inputs with arbitrary references; an expected error on one
prepared pure state is insufficient. Supply an operational realization
lemma deriving this contract from the per-location braid/instrument
bounds plus independent reset and the stated environmental locality
assumptions. The general fusion environment can carry memory, so do not
infer the local factorization solely from joint braid density or a gap.
Under this contract apply the concatenated-code theorem to obtain a
positive threshold and polylogarithmic circuit overhead. Retain the
constant compilation block cost and choose η small enough that
S(δ)η+δ is below the supplier threshold. For classical bounded-error
outputs allow the supplier error to be added to the ideal failure
probability and amplify to the chosen 3/4 success convention. No universal
laboratory threshold value is asserted.

*Needs:* §3.2, §3.3, §4.1; QuantumCircuitsAndFaultTolerance §3.1–3.4.

### 4.3 Controls and the physical/categorical boundary

Package the positive CS5 example with its 5/8 sector control. Compare
Ising's finite braid image: braiding alone cannot approximate every qubit
unitary, although extra measured/nonbraiding resources can change the
model. State the actual hypotheses needed to combine a stable finite
lattice model with this computation protocol; an abstract category is not
identified with its excitations without a proved model comparison.
Neither thermal lifetimes, general gapped-phase classification nor a
universal theorem for every nonabelian anyon is a consequence here.

*Needs:* §1.3, §4.1, §4.2; TemperleyLiebOperatorAlgebras §1.7.

## Scope and ownership

This roadmap owns the CS5 category/coordinate bridge, actual encoded
anyon computation, simultaneous braid compiler and operational
fault-tolerance application. QuantumCircuitsAndFaultTolerance owns
channels, circuit semantics, generic compiler/error bounds and thresholds.
QuantumErrorCorrection owns static stabilizer/CSS codes and correction;
TemperleyLiebOperatorAlgebras owns the positive quotient and unitary
fusion category; TypeAHeckeAlgebras owns the native Hecke tower and
braidHom. ModularFunctorsAndAnomalyReconstruction owns general sewing.
FiniteGroupLatticeAnyons and TopologicalQuantumOrderAndSpectralStability
own finite lattice realizations and perturbative bands, respectively;
they are not premises of the abstract CS5 universality theorem.

## References

- M. Freedman, M. Larsen and Z. Wang, *A modular functor which is universal
  for quantum computation*, arXiv:quant-ph/0001108v2: Section 2,
  equations (2.1)–(2.18), the encoding, sector phases and leakage/readout;
  Sections 3–4, the [3,3]/[4,2] representations and joint density.
- M. Freedman, M. Larsen and Z. Wang, *The two-eigenvalue problem and
  density of Jones representation of braid groups*, arXiv:math/0103200v1:
  Sections 1–4 and the r=5 induction. The general-root classification is
  outside this CS5 charter.
- D. Aharonov and M. Ben-Or, *Fault-tolerant quantum computation with
  constant error*, arXiv:quant-ph/9906129: Sections 2, 7–9. The actual
  local-noise and fresh-ancilla assumptions are retained.
- C. Dawson and M. Nielsen, *The Solovay–Kitaev algorithm*,
  arXiv:quant-ph/0505030, version 2 source: inverse-closed instructions,
  balanced commutators, recursion and its explicitly untreated bit cost.
