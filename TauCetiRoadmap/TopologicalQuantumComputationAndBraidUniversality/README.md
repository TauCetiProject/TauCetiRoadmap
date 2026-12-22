# Roadmap: topological quantum computation and braid universality

**Summary.** Construct the mathematical CS5 anyon computer: finite fusion
Hilbert spaces of the unitary SU(2) level-3 theory, their unitary braid
actions, the three-puncture qubits and fusion environment, simultaneous
six-strand gate compilation, charge measurement, leakage and fresh-ancilla
operations. Headlines: the closure of the image of the six-strand braid
group in its 5- and 8-dimensional sectors contains SU(5)×SU(8); every
quantum circuit is simulated by braids, charge measurements and readout to
any accuracy with polylogarithmic overhead; and under a stated local-noise
hypothesis on the compiled circuit the simulation is fault tolerant with a
positive threshold.

It builds on TemperleyLieb, TemperleyLiebOperatorAlgebras and
QuantumGroupModularData (the level-3 quotient, its unitary structure,
braiding and modular data), ModularFunctorsAndAnomalyReconstruction (the
unitary modular functor of a modular category), RepresentationTheory.LieGroups
(the compact two-eigenvalue theorem and closed subdirect products) and
QuantumCircuitsAndFaultTolerance (channels, compilation and thresholds).
Layer 0 builds the level-3 category, the disk spaces and the braid
action; Layer 1 proves density; Layer 2 builds the encoding and compiler;
Layer 3 the instruments; Layer 4 the circuit model and its noise
hypothesis.

## Conventions

CS5 is the SU(2) level-3 theory with labels 0, 1, 2, 3 and elementary
punctures labelled 1; the 5 is the denominator of the root of unity, not
the level. Fix A = i·e^(πi/10), so that A² = −e^(πi/5), q = A⁴ = e^(2πi/5)
and δ = −A² − A⁻² = 2cos(π/5). The positive unitary theory is used, not a
Galois conjugate with indefinite forms. For a triple (a,b,c),
admissibility means an even sum, all triangle inequalities, and
a+b+c ≤ 6. Tensor products are complex Hilbert tensor products; finite
fusion sums are orthogonal.

The library's crossing is A + A⁻¹E with E² = δE (Tau Ceti
`TauCeti.TemperleyLieb.jones`). With the projection e = E/δ it equals
A⁻³(q(1 − e) − e), that is A⁻³ times the Jones generator q − (1 + q)e of
Freedman–Larsen–Wang (FLW00, (15)), whose eigenvalues are q and −1.
Statements about eigenvalue ratios and closures below refer to the Jones
generator; the scalar A⁻³ is recorded where it matters.

Approximation statements use the operator norm of continuous linear maps
on finite-dimensional Hilbert spaces; matrix formulas are converted through
an orthonormal basis. Composition acts on vectors from right to left. A
braid word contains signed generators; its length counts letters including
inverses, before reduction. Asymptotic constants depend on the instruction
set and the local dimensions, not on the number of encoded qubits.

## Layer 0: fusion Hilbert spaces and the Jones convention

### 0.1 The unitary modular category at level 3 and its disk spaces

The quotient of TemperleyLieb §7.5 at δ = 2cos(π/5) (quantum order 5) has
simple objects X₀, …, X₃ with the A₄ fusion rules, and
TemperleyLiebOperatorAlgebras §§3.1–3.4 gives its dagger, positive Hom
forms and unitary fusion rules. Prove that the Kauffman braiding and twist
θ₁ = −A³ of TemperleyLieb §3.5 at the A of the Conventions descend to this
quotient, that the braiding is unitary for the dagger, and that the
quotient is a unitary modular category: its S matrix is invertible, by the
comparison of QuantumGroupsAtRootsOfUnity §10.2 with the type-A1 formulas
of QuantumGroupModularData §4.3 at k = 3, ℓ = 5, with TemperleyLieb's
q = −A² = e^(πi/5) equal to that roadmap's q = exp(πi/ℓ).

For a disk with n label-1 punctures and outer label a, H_n^a is the Hom
space from X_a to X₁^⊗n with its orthonormal path basis (§0.2). Relate it
by natural isometries to the disk space of the unitary modular functor that
ModularFunctorsAndAnomalyReconstruction constructs from this category, with
the puncture, boundary and label adapters. Prove the zero- and unit-label
formulas, the sewing decomposition V(X ∪_γ Y) = ⊕_l V(X,l) ⊗ V(Y,l) along a
curve γ (FLW00, (2) and (12)), and compatibility with gluing and changes of
basis. FLW00 §3 (printed pp. 14–15) describes the same unitary structure
through positive Hermitian forms on the three-punctured spheres.

*Needs:* TemperleyLieb §3.5, §7.5; TemperleyLiebOperatorAlgebras §1.4, §3.1–3.4; QuantumGroupsAtRootsOfUnity §10.2; QuantumGroupModularData §4.3; ModularFunctorsAndAnomalyReconstruction §0.1, §1.1, §2.1, §2.4–2.5, §4.3; Mathlib `InnerProductSpace` and `LinearIsometryEquiv`.

**Checks.**

- The crossing A + A⁻¹E has eigenvalues A and A + A⁻¹δ = −A⁻³, both of
  modulus one, so it is unitary; their ratio −A⁻⁴ = −q⁻¹ has order 10. The
  same formula with E² = (A² + A⁻²)E would give the eigenvalue 2A + A⁻³, of
  modulus about 2.50.
- The normalized S matrix sMat_ab = √(2/5)·sin((a+1)(b+1)π/5), a, b = 0, …, 3,
  is symmetric with sMat² = I; its first row is approximately
  (0.3717, 0.6015, 0.6015, 0.3717), proportional to the dimensions
  1, δ, δ, 1.

### 0.2 Paths, dimensions and six-strand orthogonal summands

The path basis of H_n^a is indexed by Tau Ceti's walks
`SimpleGraph.EndpointWalk (pathGraph 4) 0 n a` from label 0 that change the
label by ±1 within {0, 1, 2, 3}; their number satisfies
`SimpleGraph.card_endpointWalk_zero` and `SimpleGraph.card_endpointWalk_succ`,
and TemperleyLiebOperatorAlgebras §1.4 owns the path model on A₄. Prove that
sewing two three-puncture disks splits H₆⁰ as a four-dimensional (1,1)
summand plus a one-dimensional (3,3) summand, and H₆² as a four-dimensional
(1,1) summand plus two-dimensional (1,3) and (3,1) summands (FLW00,
printed pp. 5–6, after (7)); construct these embeddings and their
orthogonal projections.

*Needs:* §0.1; TemperleyLiebOperatorAlgebras §1.4; Tau Ceti `SimpleGraph.EndpointWalk`, `SimpleGraph.card_endpointWalk_succ`; Mathlib `OrthonormalBasis`.

**Checks.**

- The walk counts give dim H₃¹ = 2, dim H₃³ = 1, dim H₆⁰ = 5 and
  dim H₆² = 8 (FLW00, (4)); the summands above have dimensions 4 + 1 and
  4 + 2 + 2.
- At generic q the Hecke module of shape [4,2] has dimension 9, the number
  of standard tableaux; at this root one tableau is not admissible and the
  sector has dimension 8 (FLW00, printed p. 16).

### 0.3 The unitary braid action and its eigenvalue data

The braid group B_n acts on ⊕_a H_n^a through `TauCeti.TemperleyLieb.jones`
followed by the path representation `TauCeti.TemperleyLieb.pathAlgebraRep`
on `pathGraph 4` with weights `TauCeti.TemperleyLieb.discretePathWeight 5`
and its blocks `TauCeti.TemperleyLieb.PathAlgebra.blockAt`; the
star-compatible version is `TauCeti.TemperleyLieb.pathAlgebraStarRep`, the
identification of the Jones quotient at δ = 2cos(π/5) with the path algebra
is `TauCeti.TemperleyLieb.IsMarkovTrace.discreteQuotientEquiv`, and the
comparison with the braid homomorphism of the type-A Hecke algebra is
`TauCeti.TypeAHeckeAlgebra.toTemperleyLieb_braidHom`, up to the scalar
A^(exponent sum). Prove: the image of every braid is unitary when |A| = 1;
the generators act locally for the sewing decompositions of §0.2; the Jones
generator ρ(σ_i) = q − (1+q)e_i has the two eigenvalues −1 and q
(FLW00, (15) and Theorem 3.1(iii)), with multiplicities (2, 3) on H₆⁰ and
(3, 5) on H₆² (Theorem 3.1(iv) and the matrices of printed p. 16); the
sectors H₆⁰ and H₆² are the Jones sectors [3,3] and [4,2] (Theorem 3.2(1));
and det ρ⁰(σ_i) = q³, det ρ²(σ_i) = −q⁵ = −1.

*Needs:* §0.1, §0.2; TypeAHeckeAlgebras §1.1, §1.4; Tau Ceti `TauCeti.TemperleyLieb.jones`, `TauCeti.TemperleyLieb.pathAlgebraRep`, `TauCeti.TemperleyLieb.pathAlgebraStarRep`, `TauCeti.TemperleyLieb.PathAlgebra.blockAt`, `TauCeti.TemperleyLieb.IsMarkovTrace.discreteQuotientEquiv`, `TauCeti.TypeAHeckeAlgebra.toTemperleyLieb_braidHom`.

**Checks.**

- (q − (1+q)e)(q̄ − (1+q̄)e) = 1 for a self-adjoint projection e and |q| = 1
  (FLW00, printed p. 13); the quadratic relation (ρ(σ_i) + 1)(ρ(σ_i) − q) = 0.
- The library generator A + A⁻¹E has determinant A⁻¹⁵q³ on H₆⁰ and
  −A⁻²⁴ on H₆², the Jones determinants times A⁻³ to the dimension.

## Layer 1: closed braid images

### 1.1 Irreducibility and infinite projective image

Let G_a be the closure of the image of B₆ on H₆^a, a ∈ {0, 2}, under the
Jones generators. Verify the hypotheses of RepresentationTheory.LieGroups
§7.13 for (G_a, H₆^a): the sectors are irreducible (FLW00, Theorem 3.1(i));
the generators form one conjugacy class that topologically generates G_a
and act with the two eigenvalues −1, q, whose ratio −q⁻¹ has order 10; and
G_a/Z(G_a) is infinite, hence of positive dimension. For the last point,
restrict to B₃ acting on the two-dimensional [2,1] block contained in each
six-strand sector (the branching rule of TemperleyLiebOperatorAlgebras
§1.4): there the images of σ₁, σ₂ in PU(2) ≅ SO(3) are conjugate,
noncommuting rotations of order 10, and SatoTateGroups §6.2 leaves no
finite subgroup of SO(3) containing them, since the tetrahedral,
octahedral and icosahedral groups have no element of order 10 and in the
cyclic and dihedral groups the elements of order 10 commute.

*Needs:* §0.3; RepresentationTheory.LieGroups §7.13; SatoTateGroups §6.2; TemperleyLiebOperatorAlgebras §1.4.

### 1.2 SU(5) and SU(8) density

Prove that the connected derived group of G₀ is SU(5) and that of G₂ is
SU(8). By §1.1 and RepresentationTheory.LieGroups §7.13, H₆^a is an
irreducible module of the universal cover G₁ of [G_a⁰, G_a⁰] with one of the
highest weights listed there, and a generator σ_i factors as g₀z with g₀ in
G_a⁰ and z central, so g₀ has the eigenvalue multiplicities of σ_i and
eigenvalue ratio −q⁻¹. Prove the exclusions special to these dimensions:

- dimension 5: the only pairs of the list are (A₄, ϖ₁) and (A₄, ϖ₄), since
  C(l+1, i) = 5 forces l = 4, i ∈ {1, 4}, and 2^l, 2l, 2^(l−1) are never 5;
- dimension 8: the pairs are (A₇, ϖ₁), (A₇, ϖ₇), (B₃, ϖ₃), (C₄, ϖ₁),
  (D₄, ϖ₁), (D₄, ϖ₃), (D₄, ϖ₄); in the last five the weights are stable
  under negation, so an element with exactly two eigenvalues of ratio ≠ ±1
  has eigenvalues a, a⁻¹ with multiplicities (4, 4), and the multiplicities
  (3, 5) of §0.3 force type A₇.

Since H₆^a is faithful for G_a, the derived images are SU(5) and SU(8).
FLW00 reaches the same conclusion (Theorem 4.1, Claims 1–5) through the
list of all low-dimensional irreducible representations.

*Needs:* §0.3, §1.1; RepresentationTheory.LieGroups §7.13.

### 1.3 Joint density and a finite special-unitary instruction set

For ρ = ρ⁰ ⊕ ρ² prove that the closure of ρ(B₆) contains SU(5)×SU(8)
(FLW00, Theorem 4.1): the derived group of the identity component of the
closure is a closed subgroup of SU(5)×SU(8) projecting onto both factors by
§1.2, hence the product by the finite-product statement of
RepresentationTheory.LieGroups §7.14. Let Γ be the kernel of the exponent
sum modulo 10. The determinants of §0.3 place ρ(Γ) in SU(5)×SU(8); since Γ
has finite index in B₆, the finite-index statement of LieGroups §7.14 gives that the
closure of ρ(Γ) is SU(5)×SU(8). Construct a finite symmetric Schreier
generating set of Γ and its finite instruction set in SU(5)×SU(8),
retaining the braid length of each generator.
`jones_joint_density` states the density for the blocks `jonesBlock` of the
library's Jones image, which differ from ρ by the scalar A^(−3e(b)).

*Needs:* §0.3, §1.2; RepresentationTheory.LieGroups §7.14; Mathlib `Subgroup.closure_mul_image_eq_top'`, `Subgroup.exists_finset_card_le_mul` and `ArtinGroup.exponentSum`.

**Checks.**

- The diagonal in SU(2)×SU(2) projects onto both factors and is not the
  product, so density of the two sector images separately does not give
  joint density.
- On Γ the determinant characters q^(3e(b)) and (−1)^(e(b)) are trivial;
  on σ₁ they are q³ and −1.

## Layer 2: encoded registers and simultaneous gate compilation

### 2.1 Three-puncture qubits and the fusion environment

For even k choose disjoint three-puncture disks D₁, …, D_k with outer label
1 inside a disk with 3k punctures and outer label 0, and disks D_ij ⊃ D_i ∪ D_j
(FLW00, printed p. 4). Construct E_k = (ℂ²)^⊗k, with ℂ² = H₃¹ for each D_i,
and the complementary fusion Hilbert space A_k by sewing. For every unit
vector v ∈ A_k construct the isometry i_v : E_k → H_(3k)^0, x ↦ x ⊗ v
followed by the orthogonal sewing inclusion (FLW00, (5)). Prove
inner-product preservation, the projection onto its range, and
compatibility with operations supported in one or two disks. A_k is nonzero
for even k. Keep the larger encoded sector E_k ⊗ A_k for mixed or entangled
ancillas.

*Needs:* §0.1, §0.2; QuantumFoundations §6.1; QuantumCircuitsAndFaultTolerance §0.1.

### 2.2 The two-sector target and ancilla phases

For a two-qubit unitary g define the targets g ⊕ I₁ on H₆⁰ and g ⊕ I₄ on
H₆² through the isometries of §0.2, each normalized by a unit scalar to
determinant one. Apply joint density to one braid word, not separate words
for the two sectors. Prove that the sector phases ω₀, ω₂ act on the fusion
environment and leave the logical gate g common to both components:
writing v = α₀ ⊗ β₀ + α₂ ⊗ β₂ along ∂D_ij, the braid sends s ⊗ v to
(g ⊗ id)s ⊗ v′ with v′ = ω₀α₀ ⊗ β₀ + ω₂α₂ ⊗ β₂ (FLW00, (6)–(9)). Construct
v ↦ v′ and its mixed-state extension. State the full-register
approximation relative to g ⊗ V_env; the subspace i_v(E_k) is not exactly
invariant under the approximating braid.

*Needs:* §0.2, §1.3, §2.1; QuantumCircuitsAndFaultTolerance §0.1, §0.2.

### 2.3 Simultaneous compilation and word-length bounds

Apply QuantumCircuitsAndFaultTolerance §2.3 to SU(5)×SU(8) with the finite
instruction set of §1.3, the maximum operator metric and componentwise
balanced commutators. Produce one braid with the sum of the two target
errors at most ε and length at most C(1 + log(1/ε))^c for 0 < ε < 1,
translated through the fixed braid length of the Schreier generators;
deduce a polynomial bound in 1/ε after enlarging constants. The statement is
the existence of a braid of length at most this bound; FLW00, Theorem 2.1,
(10)–(11), states the length condition as l ≤ C·ε⁻², which shorter braids
also satisfy.

*Needs:* §1.3, §2.2; QuantumCircuitsAndFaultTolerance §2.1–2.3.

### 2.4 One-qubit gates and global circuit compilation

Construct one-qubit gates by compiling g ⊗ I as a two-qubit operation with
a spare initialized qubit. Compile an s-gate circuit with per-gate
precision ε/max(1, s). Implement swaps and routing through explicitly
chosen local braids and count their cost; distant pairs are not free.
Prove the accumulated operator/channel error and keep the ancilla phase
updates of §2.2 at every stage. State size and depth bounds with the
geometry and routing; no constant depth is claimed for nonlocal circuits.

*Needs:* §2.1–2.3; QuantumCircuitsAndFaultTolerance §1.1, §1.2, §2.4.

## Layer 3: measurement, leakage and reset

### 3.1 Charge instruments and computational readout

Construct the orthogonal projectors of a curve's sewing decomposition, its
finite PVM and Lüders instrument, with outcome probabilities and
nonselective channel. The model of Layer 4 takes as primitives the label
measurements H_γ of the boundary curves ∂D_i and ∂D_ij of the
constant-size disks and the readout σ_z^i in a fixed basis of each D_i
(FLW00, (12) and printed pp. 7–8). Prove that compatible charge and
readout measurements commute and identify the classical-output
distribution. No efficiency statement is made for curves of unbounded
length.

*Needs:* §0.1, §2.1; QuantumFoundations §2.1, §2.3; QuantumCircuitsAndFaultTolerance §0.2, §1.1.

### 3.2 Quantitative leakage and successful decoding

For an operation on two disks within ε in operator norm of the ideal
encoded operation, prove that the probability of a label other than 1 on
∂D_i or ∂D_j is at most ε² on normalized inputs, uniformly with an
arbitrary reference system, by the leakage bound of
QuantumCircuitsAndFaultTolerance §0.3 for the product of the two commuting
label-1 projections (FLW00, printed p. 7: probability 1 − O(ε²)).
Success means outer labels 1 on both computational disks. Bound the trace
distance of the unnormalized successful instrument from the ideal
operation by Cε; a conditioned state is normalized only when its
probability is positive. A successful branch need not be a pure tensor
s′ ⊗ v, so the logical state is the reduced density operator, and logical
states can become correlated with the environment. A label-3 branch is the
loss of a two-dimensional logical factor (FLW00, proof of Theorem 2.2).

*Needs:* §2.2, §2.3, §3.1; QuantumCircuitsAndFaultTolerance §0.2, §0.3, §1.2.

### 3.3 Erasure flags, fresh ancillas and entropy removal

Construct the flagged loss channel: discard the failed disk, insert a
freshly prepared label-1 triple, and account for the resulting fusion
environment. A maximally mixed replacement (FLW00, printed p. 7) is not a
clean ancilla; the model of Layer 4 takes preparation of |0⟩ on a fresh
label-1 triple as a primitive (the "fresh ancilli" hypothesis of FLW00,
printed p. 8). Prove the reset and preparation channel laws and constant
local resource bounds. Unitaries and a supply of maximally mixed qubits
alone produce no pure qubit.

*Needs:* §2.1, §3.1, §3.2; QuantumCircuitsAndFaultTolerance §0.1, §0.2, §1.1.

## Layer 4: the circuit model and its noise hypothesis

### 4.1 The CS5 circuit model and noiseless universality

Define the model by its register and fusion spaces, local braid
primitives, the charge and Z instruments of §3.1, the preparation of §3.3,
discard and routing operations, with stated uniform resource costs. Prove
simulation of a fixed finite universal qubit gate set and of the classical
output distribution to arbitrary accuracy, with the compiler bounds and
leakage accounted for, and deduce simulation of uniform bounded-error
polynomial-size circuit families with polynomial overhead (FLW00,
Theorem 2.3, whose success probability "≥ 6" is a misprint for a constant
below one). The cardinality of a fusion Hilbert space is not an
input/output model.

*Needs:* §2.4, §3.1–3.3; QuantumCircuitsAndFaultTolerance §1.1–1.3, §2.4.

### 4.2 Fault-tolerant simulation under a local-noise hypothesis

Hypothesis: the circuit of §4.1 obtained from the r-level simulations of
QuantumCircuitsAndFaultTolerance §3.2, with each logical gate
compiled by §2.3 and followed by the charge measurements and flagged
replacement of §§3.2–3.3, satisfies the noise hypothesis of
QuantumCircuitsAndFaultTolerance §3.3 on the encoded qubits: at each layer
the noise is a tensor product over the layer's locations of channels each
within η in diamond norm of the ideal location channel, including idling,
preparation, measurement and discard, on all inputs and with arbitrary
references. Under it, prove a positive threshold and polylogarithmic
overhead by QuantumCircuitsAndFaultTolerance §3.4, with η chosen so that
S(δ₀)η + δ₀ is below the threshold of §3.3 there, and for bounded-error
classical outputs add the supplier's error to the ideal failure
probability and amplify to success probability 3/4.

The per-gate bounds of §2.3 and §3.2 do not imply this hypothesis. The
label 0 or 2 on ∂D_ij is a direct-summand index of the environment A_k,
not a tensor factor; it is shared by every pair involving disk i or j and
persists between layers, so the error of one gate is an operator on
E_i ⊗ E_j ⊗ A_k and not a channel on two qubits tensored with the identity.
FLW00, Theorem 2.2 and its proof (printed pp. 9–10), appeal to the error
model of Aharonov–Ben-Or without treating the environment. No realization
of the hypothesis by braiding, joint density or a spectral gap is part of
this section.

*Needs:* §3.2, §3.3, §4.1; QuantumCircuitsAndFaultTolerance §3.1–3.4.

## Scope and ownership

This roadmap owns the CS5 disk spaces and their coordinate bridge, the
verification of the density hypotheses for the CS5 sectors with the
dimension-5 and dimension-8 exclusions, the encoded anyon computation, the
simultaneous braid compiler and the conditional fault-tolerance theorem.
QuantumCircuitsAndFaultTolerance owns channels, circuit semantics, generic
compilation and thresholds; QuantumErrorCorrection owns static codes;
TemperleyLieb and TemperleyLiebOperatorAlgebras own the level-3 quotient,
its braiding and unitary fusion structure; QuantumGroupModularData owns the
type-A1 modular data; TypeAHeckeAlgebras owns the Hecke tower and its braid
homomorphism; ModularFunctorsAndAnomalyReconstruction owns general sewing;
RepresentationTheory.LieGroups owns the compact two-eigenvalue theorem and
closed subdirect products; SatoTateGroups owns the finite subgroups of
SO(3). Finite lattice realizations of the category and perturbative
stability of gapped Hamiltonians are outside this roadmap and are not
premises of its theorems.

## References

- M. Freedman, M. Larsen and Z. Wang, *A modular functor which is universal
  for quantum computation*, arXiv:quant-ph/0001108v2 (FLW00), cited by the
  consecutive equation numbers and printed pages of that version: Section 2,
  (1)–(12) and Theorems 2.1–2.3 (encoding, sector phases, leakage, readout
  and fresh ancillas); Section 3, (13)–(15) and Theorems 3.1–3.2 (the Jones
  representation and its sectors); Section 4, Theorem 4.1 with Claims 1–5
  (joint density).
- M. Freedman, M. Larsen and Z. Wang, *The two-eigenvalue problem and
  density of Jones representation of braid groups*, arXiv:math/0103200v1:
  Theorems 1.1, 1.4–1.6 and Lemmas 1.2–1.3, through
  RepresentationTheory.LieGroups §7.13.
- D. Aharonov and M. Ben-Or, *Fault-tolerant quantum computation with
  constant error rate*, arXiv:quant-ph/9906129v1: §2.8, (2.3)–(2.4), and
  §§8–9, through QuantumCircuitsAndFaultTolerance §§3.3–3.4.
- C. Dawson and M. Nielsen, *The Solovay–Kitaev algorithm*,
  arXiv:quant-ph/0505030v2, through QuantumCircuitsAndFaultTolerance
  §§2.2–2.3.
